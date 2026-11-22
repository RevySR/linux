// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
//#define DEBUG
#include <linux/dma-buf.h>
#include <linux/dma-mapping.h>
#include <linux/dma-map-ops.h>
#include <linux/cma.h>
#include <linux/err.h>
#include <linux/highmem.h>
#include <linux/mm.h>
#include <linux/module.h>
#include <linux/scatterlist.h>
#include <linux/slab.h>
#include <linux/sched/signal.h>
#include <linux/genalloc.h>
#include <linux/platform_device.h>
#include <linux/of_address.h>
#include <asm/page.h>
#include <sunxi-smc.h>
#include <sunxi-log.h>
#include <sunxi-common.h>
#include <sunxi-drm-heap.h>
#include <uapi/security/sunxi-drm-heap.h>
#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)
#include <linux/tee_drv.h>
#include <asm/cacheflush.h>
#include <linux/printk.h>

#include "linux/gfp.h"
#include "linux/kernel.h"
#include "linux/page_ref.h"
#endif /* CONFIG_AW_DRM_DYNAMIC_BITMAP */

/*
 * google gonna use these source in GKI 2.0 (suppose
 * to lunch in 2021), so these source may encounter
 * namespace conflict in less than one year, just
 * include them with all function static, so no conflict
 * with other sources
 * 							--ouyangkun 2020.09.12
 */
#include "third-party/heap.c"
#include "third-party/heap-helpers.c"

#define DRM_HEAP_DEV_NAME	"sunxi_drm_heap"

#if (LINUX_VERSION_CODE < KERNEL_VERSION(6, 13, 0))
MODULE_IMPORT_NS(DMA_BUF);
#else
MODULE_IMPORT_NS("DMA_BUF");
#endif

static struct sunxi_drm_info sunxi_drm_info;  /* FIXME: Lock this variable */
static struct gen_pool *drm_pool;  /* NULL means module is not ready (Load failed or to be loaded) */

#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)
static struct sunxi_drm_bitmap_info drm_bitmap_info;
unsigned long total_malloc_size, total_malloc_count;

/* Physical memory block size per bit in the SMC bitmap */
#define SMC_BMP_SIZE_PER_BIT	(drm_bitmap_info.bitmap_granule_kB * 1024)
/* Calculate the number of pages corresponding to each bit */
#define SMC_BMP_PAGES_PER_BIT	(SMC_BMP_SIZE_PER_BIT / PAGE_SIZE)

#endif // CONFIG_AW_DRM_DYNAMIC_BITMAP
static bool is_region_setup;  /* Default to false */
static DEFINE_MUTEX(drm_region_mutex);


#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_REGION)

#define CMA_ALLOC_TEST		0
#define DEAL_EXTRA_MEM		1

/* Type of 'chip' */
struct sunxi_drm_heap {
	struct resource res;
	struct page *pages;
	int pages_count;
};

static struct platform_device *g_pdev;  /* NULL means un-probed */

/* A copy of kernel (un-exported) function `dma_alloc_from_contiguous()` */
static struct page *__dma_alloc_from_contiguous(struct device *dev, size_t count,
						unsigned int align, bool no_warn)
{
	if (align > CONFIG_CMA_ALIGNMENT)
		align = CONFIG_CMA_ALIGNMENT;

	return cma_alloc(dev_get_cma_area(dev), count, align, no_warn);
}

/* A copy of kernel (un-exported) function `dma_release_from_contiguous()` */
static bool __dma_release_from_contiguous(struct device *dev, struct page *pages,
					  int count)
{
	return cma_release(dev_get_cma_area(dev), pages, count);
}

#if CMA_ALLOC_TEST
static unsigned long test_dma_allocation(struct device *dev, size_t size)
{
	struct page *pages;
	int pages_count = ALIGN(size, PAGE_SIZE) >> PAGE_SHIFT;
	int page_order = get_order(size);

	sunxi_debug(dev, "size = 0x%zx, pages_count = %d, page_order = %d\n",
			size, pages_count, page_order);
	pages = __dma_alloc_from_contiguous(dev, pages_count, page_order, false);
	if (!pages) {
		sunxi_err(NULL, "Failed to allocate %zu bytes\n", size);
		return 0;
	}

	sunxi_debug(NULL, "Successfully allocated 0x%zx bytes\n", size);
	__dma_release_from_contiguous(dev, pages, pages_count);
	return size;
}
#endif

static bool sunxi_drm_region_is_relaxed(void)
{
	int err;
	bool is_drm_enabled;
	bool is_pool_free;
	struct device *dev = &g_pdev->dev;

	if (!drm_pool) {
		sunxi_err(NULL, "Module is not ready\n");
		return false;
	}

	/* Make sure the memory is not in use */
	is_pool_free = (gen_pool_avail(drm_pool) == gen_pool_size(drm_pool));
	if (!is_pool_free) {
		sunxi_err(dev, "DRM pool is still in use\n");
		return false;
	}

	/* Make sure the memory is non-secure */
	err = sunxi_drm_query(&is_drm_enabled, NULL, NULL);
	if (err || is_drm_enabled) {
		sunxi_err(dev, "Cannot setup DRM Region due to DRM protection. err = %d\n", err);
		return false;
	}

	return true;
}

static int sunxi_drm_region_setup_dynamic(void)
{
	struct device *dev;
	struct sunxi_drm_heap *chip;
	size_t size;
	int pages_count;
	int page_order;
	struct page *pages;
	unsigned long cma_paddr;
	u64 t;
	bool ok;
	__maybe_unused int extra_pages_count;
	__maybe_unused size_t extra_size;

	if (!g_pdev) {
		sunxi_debug(NULL, "g_pdev is NULL\n");
		return 0;
	}
	dev = &g_pdev->dev;
	chip = platform_get_drvdata(g_pdev);
	BUG_ON(!dev);
	BUG_ON(!chip);

	sunxi_info(dev, "Setup Dynamic-DRM-Region: Begin\n");

	ok = sunxi_drm_region_is_relaxed();
	if (!ok)
		return -EBUSY;

#if CMA_ALLOC_TEST
	size_t alloc_size = PAGE_SIZE;
	while (test_dma_allocation(dev, alloc_size))
		alloc_size *= 2;
#endif

	/* Alloc from CMA heap */
	size = resource_size(&chip->res);
	pages_count = ALIGN(size, PAGE_SIZE) >> PAGE_SHIFT;
	page_order = 0;

	sunxi_info(dev, "Allocate from CMA: Begin: size = 0x%zx\n", size);
	(void)get_elapsed_time_ms();  /* Init the time meter */
	pages = __dma_alloc_from_contiguous(dev, pages_count, page_order, 0);
	if (!pages) {
		sunxi_err(dev, "__dma_alloc_from_contiguous() failed\n");
		return -ENOMEM;
	}
	t = get_elapsed_time_ms();
	cma_paddr = page_to_phys(pages);
	sunxi_info(dev, "Allocate from CMA: Done: phys_addr = 0x%lx. Cost %llu ms\n",
		   cma_paddr, t);

	BUG_ON(cma_paddr != chip->res.start);
	BUG_ON(cma_paddr > sunxi_drm_info.drm_base);  /* i.e: BUG_ON(extra_size < 0); */

	chip->pages = pages;
	chip->pages_count = pages_count;

#if DEAL_EXTRA_MEM
	extra_size = sunxi_drm_info.drm_base - chip->res.start;
	extra_pages_count = ALIGN(extra_size, PAGE_SIZE) >> PAGE_SHIFT;
	sunxi_debug(dev, "extra_size = 0x%zx\n", extra_size);
	BUG_ON(ALIGN(extra_size, PAGE_SIZE) != extra_size);  /* WARN_ON() and continue is also OK */

	if (extra_size == 0)
		goto end;

	sunxi_info(dev, "Release extra_size 0x%zx\n", extra_size);
	ok = __dma_release_from_contiguous(dev, chip->pages, extra_pages_count);
	if (!ok) {
		sunxi_err(dev, "%s(): __dma_release_from_contiguous() failed: extra_size = 0x%zx\n",
				__func__, extra_size);
		goto err0;  /* WARN_ON() and continue is also OK */
	}
	chip->pages = pfn_to_page(__phys_to_pfn(chip->res.start + extra_size));  /* sunxi_drm_info.drm_base */
	BUG_ON(page_to_phys(chip->pages) != (chip->res.start + extra_size));  /* Just for debugging */
	chip->pages_count = pages_count - extra_pages_count;
end:
#endif

	sunxi_debug(dev, "DRM pages count = 0x%x\n", chip->pages_count);
	sunxi_info(dev, "Setup Dynamic-DRM-Region: Done\n");
	return 0;

#if DEAL_EXTRA_MEM
err0:
	ok = __dma_release_from_contiguous(dev, chip->pages, chip->pages_count);
	if (!ok) {
		sunxi_err(dev, "%s(): __dma_release_from_contiguous() failed\n", __func__);
	}

	return -ENOMEM;
#endif
}

static void sunxi_drm_region_destroy_dynamic(void)
{
	struct device *dev;
	struct sunxi_drm_heap *chip;
	unsigned long cma_paddr;
	u64 t;
	bool ok;

	if (!g_pdev) {
		sunxi_debug(NULL, "g_pdev is NULL\n");
		return;
	}
	dev = &g_pdev->dev;
	chip = platform_get_drvdata(g_pdev);
	BUG_ON(!dev);
	BUG_ON(!chip);

	sunxi_info(dev, "Destroy Dynamic-DRM-Region: Begin\n");

	ok = sunxi_drm_region_is_relaxed();
	if (!ok)
		return;

	/* Free DRM pool to CMA heap */
	cma_paddr = page_to_phys(chip->pages);
	sunxi_info(dev, "Put back to CMA: phys_addr = 0x%lx: Begin\n", cma_paddr);
	(void)get_elapsed_time_ms();  /* Init the time meter */
	ok = __dma_release_from_contiguous(dev, chip->pages, chip->pages_count);
	if (!ok) {
		sunxi_err(dev, "__dma_release_from_contiguous() failed\n");
		return;
	}
	t = get_elapsed_time_ms();  /* Init the time meter */
	sunxi_info(dev, "Put back to CMA: phys_addr = 0x%lx: Done. Cost %llu ms\n", cma_paddr, t);

	sunxi_info(dev, "Destroy Dynamic-DRM-Region: Done\n");
}

#endif  /* CONFIG_AW_DRM_DYNAMIC_REGION */

static int sunxi_drm_region_setup(struct device *dev)
{
	int err;
	__maybe_unused bool is_pool_free;

	sunxi_debug(dev, "BEGIN\n");

	if (is_region_setup) {
		sunxi_debug(dev, "DRM region already setup\n");
		return 0;
	}

#if (1 == 0)  /* TODO: use `#if !IS_ENABLED(CONFIG_AW_DRM_SUPPORT_DE_OFFLINE)` instead */
	/*
	 * In DE offline mode, DRM mem could have been allocated already in kernel, before `ioctl()`.
	 * So we should not check `is_pool_free` here.
	 */

	/* Make sure the drm_pool is not in use */
	is_pool_free = (gen_pool_avail(drm_pool) == gen_pool_size(drm_pool));
	if (!is_pool_free) {
		sunxi_err(dev, "Cannot setup DRM pool as it is still in use\n");
		return -EBUSY;
	}
#endif

#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_REGION)
	/* Alloc dynamic region */
	err = sunxi_drm_region_setup_dynamic();
	if (err)
		return -ENOMEM;
#endif

	sunxi_debug(dev, "DRM TEEC INIT\n");
	err = sunxi_drm_teec_init(dev, 0, 0);
	if (err) {
		sunxi_err(dev, "%s(): DRM TEEC INIT failed\n", __func__);
		goto err0;
	}

	is_region_setup = true;
	sunxi_debug(dev, "DONE\n");
	return 0;

err0:
#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_REGION)
	sunxi_drm_teec_exit(dev, 0, 0);
	sunxi_drm_region_destroy_dynamic();
#endif
	return err;
}

static void sunxi_drm_region_destroy(struct device *dev)
{
	int err;
	size_t avail_size, total_size;
	bool is_pool_free;

	sunxi_debug(dev, "BEGIN\n");

	if (!is_region_setup) {
		sunxi_debug(dev, "DRM region is not setup\n");
		return;
	}

	/* Make sure the drm_pool is not in use */
	avail_size = gen_pool_avail(drm_pool);
	total_size = gen_pool_size(drm_pool);
	is_pool_free = (avail_size == total_size);
	if (!is_pool_free) {
		sunxi_debug(dev, "Cannot destory DRM pool: 0x%zx bytes in use\n", total_size - avail_size);
		return;
	}

	/* Make the memory non-secure */
	sunxi_debug(dev, "DRM TEEC EXIT\n");
	err = sunxi_drm_teec_exit(dev, 0, 0);
	if (err) {
		sunxi_err(dev, "%s(): DRM TEEC EXIT failed\n", __func__);
		return;
	}

#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_REGION)
	/* Free dynamic region */
	sunxi_drm_region_destroy_dynamic();
#endif

	is_region_setup = false;
	sunxi_debug(dev, "DONE\n");
}

static int sunxi_drm_region_setup_locked(struct device *dev)
{
	int err;
	mutex_lock(&drm_region_mutex);
	err = sunxi_drm_region_setup(dev);
	mutex_unlock(&drm_region_mutex);
	return err;
}

static void sunxi_drm_region_destroy_locked(struct device *dev)
{
	mutex_lock(&drm_region_mutex);
	sunxi_drm_region_destroy(dev);
	mutex_unlock(&drm_region_mutex);
}

/* Kernel API */
struct sunxi_drm_mem *sunxi_drm_mem_alloc(size_t size)
{
#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_REGION) || IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)
	sunxi_err(NULL, "%s() is not supported\n", __func__);
	return NULL;
#else  /* !CONFIG_AW_DRM_DYNAMIC_REGION */
	struct sunxi_drm_mem *mem;
	pgoff_t pagecount;
	unsigned long xaddr;
	phys_addr_t paddr;

	if (!drm_pool) {
		sunxi_err(NULL, "Module is not ready for mem_alloc\n");
		goto err0;
	}

	mem = kzalloc(sizeof(*mem), GFP_KERNEL);
	if (!mem) {
		sunxi_err(NULL, "kzalloc(*mem) failed. size = 0x%zx\n", size);
		goto err0;
	}

	/*
	 * Allocations from all heaps have to begin
	 * and end on page boundaries.
	 */
	size = PAGE_ALIGN(size);
	if (!size) {
		sunxi_err(NULL, "size 0x%zx is not page aligned\n", size);
		goto err1;
	}
	pagecount = size / PAGE_SIZE;

	// TODO: Use 'gen_pool_dma_alloc()' instead of 'gen_pool_alloc() + gen_pool_virt_to_phys()' for optimization?
	/* @xaddr is the virt start addr on TA's view  */
	xaddr = gen_pool_alloc(drm_pool, pagecount * PAGE_SIZE);
	if (!xaddr) {
		sunxi_err(NULL, "%s(): gen_pool_alloc failed. Need 0x%zx bytes, avail 0x%zx bytes\n",
				__func__, size, gen_pool_avail(drm_pool));
		goto err1;
	}

	paddr = gen_pool_virt_to_phys(drm_pool, xaddr);

	mem->paddr = paddr;
	mem->size = size;
	mem->xaddr = xaddr;

	sunxi_debug(NULL, "paddr = %pa, size = 0x%zx\n", &mem->paddr, mem->size);
	return mem;
/*
err2:
	gen_pool_free(drm_pool, (unsigned long)mem->xaddr, mem->size);
*/
err1:
	kfree(mem);
err0:
	return NULL;
#endif  /* CONFIG_AW_DRM_DYNAMIC_REGION */
}
EXPORT_SYMBOL_GPL(sunxi_drm_mem_alloc);

/* Kernel API */
void sunxi_drm_mem_free(const struct sunxi_drm_mem *mem)
{
#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_REGION) || IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)
	sunxi_err(NULL, "%s() is not supported\n", __func__);
#else  /* !CONFIG_AW_DRM_DYNAMIC_REGION */
	if (!drm_pool) {
		sunxi_err(NULL, "Module is not ready for mem_free\n");
		return;
	}

	sunxi_debug(NULL, " paddr = %pa, size = 0x%zx\n", &mem->paddr, mem->size);

	gen_pool_free(drm_pool, (unsigned long)mem->xaddr, mem->size);
	kfree(mem);
#endif  /* CONFIG_AW_DRM_DYNAMIC_REGION */
}
EXPORT_SYMBOL_GPL(sunxi_drm_mem_free);

/* Kernel API */
void sunxi_drm_info_get(struct sunxi_drm_info *info)
{
	if (!drm_pool) {
		sunxi_err(NULL, "Module is not ready for info_get\n");
		memset(info, 0, sizeof(*info));
		return;
	}

	/* Update 'avail_size' whenever a caller accesses 'sunxi_drm_info' */
	sunxi_drm_info.avail_size = gen_pool_avail(drm_pool);
	*info = sunxi_drm_info;
}
EXPORT_SYMBOL_GPL(sunxi_drm_info_get);

/* Kernel API */
int sunxi_drm_copy_from_unsafe(phys_addr_t dst, phys_addr_t src, size_t size)
{
	return smccc_sunxi_drm_copy_from_unsafe(dst, src, size);
}
EXPORT_SYMBOL_GPL(sunxi_drm_copy_from_unsafe);

/* Kernel API */
int sunxi_drm_master_enable_by_type(uint32_t master_types)
{
	return smccc_sunxi_drm_master_enable_by_type(master_types, true);
}
EXPORT_SYMBOL_GPL(sunxi_drm_master_enable_by_type);

/* Kernel API */
int sunxi_drm_master_disable_by_type(uint32_t master_types)
{
	return smccc_sunxi_drm_master_enable_by_type(master_types, false);
}
EXPORT_SYMBOL_GPL(sunxi_drm_master_disable_by_type);

/* Kernel API */
int sunxi_drm_query(bool *is_drm_enabled, uint32_t *enabled_master_types, uint32_t *avail_master_types)
{
	return smccc_sunxi_drm_query(is_drm_enabled, enabled_master_types, avail_master_types);
}
EXPORT_SYMBOL_GPL(sunxi_drm_query);

#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)

/* Global variable to control test_nonsec_cpu_access */
static bool bitmap_test_en;

/* Function to get the current state of test_nonsec_cpu_access */
bool sunxi_drm_bitmap_is_test_enabled(void)
{
	return bitmap_test_en;
}
EXPORT_SYMBOL_GPL(sunxi_drm_bitmap_is_test_enabled);

/* Function to set the state of test_nonsec_cpu_access */
void sunxi_drm_bitmap_enable_test(bool enabled)
{
	bitmap_test_en = enabled;
}
EXPORT_SYMBOL_GPL(sunxi_drm_bitmap_enable_test);

static bool memequ(const void *data, uint8_t value, uint32_t size)
{
	const uint8_t *_data = data;
	uint32_t i;

	for (i = 0; i < size; i++) {
		if (_data[i] != value) {
			sunxi_err(NULL, "data[%d] = 0x%x, not equals to 0x%x\n", i, _data[i], value);
			return false;
		}
	}

	return true;
}

static void test_nonsec_cpu_access(struct heap_helper_buffer *hb, bool is_nonsecure)
{
	bool ok;
	void *__va;
	phys_addr_t __pa;
	pgoff_t pg;
	static u8 val;

	/* Only execute test if enabled */
	if (!bitmap_test_en) {
		sunxi_debug(NULL, "test_nonsec_cpu_access is disabled, skipping test\n");
		return;
	}

	val++;

	// Test: Non-sec CPU access These pages

	sunxi_info(NULL, "TEST Non-sec CPU access: pagecount = 0x%lx\n", hb->pagecount);

	__va = vmap(hb->pages, hb->pagecount, VM_MAP/* | VM_DMA_COHERENT*/, PAGE_KERNEL);
	BUG_ON(!__va);

	memset(__va, val, hb->pagecount * PAGE_SIZE);
/*
	flush_kernel_vmap_range(__va, hb->pagecount * PAGE_SIZE);
	invalidate_kernel_vmap_range(__va, hb->pagecount * PAGE_SIZE);

	arch_dma_cache_wback_inv(page_to_phys(hb->pages[0]), PAGE_SIZE);

	dma_sync_single_for_device(g_pdev->dev, page_to_phys(hb->pages[0]), PAGE_SIZE, DMA_TO_DEVICE);
	dma_sync_single_for_cpu   (g_pdev->dev, page_to_phys(hb->pages[0]), PAGE_SIZE, DMA_FROM_DEVICE);
*/

	for (pg = 0; pg < hb->pagecount; pg++) {
		__pa = page_to_phys(hb->pages[pg]);
		arch_sync_dma_for_device(__pa, PAGE_SIZE, DMA_TO_DEVICE);
		arch_sync_dma_for_cpu   (__pa, PAGE_SIZE, DMA_FROM_DEVICE);
	}

	print_hex_dump(KERN_WARNING, NULL, DUMP_PREFIX_OFFSET, 16, 1, __va, PAGE_SIZE / 16, true);

	/* current memory is secure or not */
	if (is_nonsecure) {
		ok = memequ(__va, val, hb->pagecount * PAGE_SIZE);
		if (!ok) {
			sunxi_err(NULL, "TEST Non-sec CPU access failed: should == 0x%x\n", val);
			BUG();
		}
	} else {
		ok = memequ(__va, 0, hb->pagecount * PAGE_SIZE);
		if (!ok) {
			sunxi_err(NULL, "TEST Non-sec CPU access failed: should == 0\n");
			BUG();
		}
	}

	vunmap(__va);
}

int  sunxi_drm_bitmap_get_info(struct sunxi_drm_bitmap_info *info)
{
	if (!info) {
		sunxi_err(NULL, "sunxi_drm_bitmap_get_info: info pointer is NULL\n");
		return -EINVAL;
	}

	*info = drm_bitmap_info;
	return 0;
}

static int sunxi_drm_alloc_pages(struct page **pages, size_t pagecount)
{
	int page_ready;
	struct page *tmp_pages;
	int i;

	if (!pages || (pagecount == 0) || (pagecount % SMC_BMP_PAGES_PER_BIT)) {
		sunxi_err(NULL, "Invalid parameters: pages=%p pagecount=%zu\n", pages, pagecount);
		return -EINVAL;
	}

	//TODO: SMC only support 1G range. So cannot alloc beyond that.
	page_ready = 0;

	/* Allocate for continuous physical memory with SMC_BMP_PAGES_PER_BIT */
	while (pagecount) {
		/* Try to allocate contiguous pages */
		tmp_pages = alloc_pages(GFP_DMA, get_order(SMC_BMP_SIZE_PER_BIT));
		if (tmp_pages == NULL) {
			sunxi_err(NULL, "Out of memory, allocation failed\n");
			break; /* Will return -ENOMEM later */
		}

		/* Assign contiguous pages to the pages array */
		for (i = 0; i < SMC_BMP_PAGES_PER_BIT; i++)
			pages[page_ready++] = tmp_pages + i;
		pagecount -= SMC_BMP_PAGES_PER_BIT;
	}

	if (pagecount) {
		while (page_ready) {
			__free_page(pages[page_ready - 1]);
			page_ready--;
		}
		return -ENOMEM;
	}
	return 0;
}

static void sunxi_drm_free_pages(struct page **pages, size_t pagecount)
{
	size_t i;

	if (!pages || (pagecount == 0) || (pagecount % SMC_BMP_PAGES_PER_BIT)) {
		sunxi_err(NULL, "Invalid parameters: pages=%p pagecount=%zu\n", pages, pagecount);
		return;
	}
	/**
	 * pagecount must be an integer multiple of SMC_BMP_PAGES_PER_BIT,
	 * and the physical memory of SMC_BMP_PAGES_PER_BIT pages must be continuous.
	 */
	for (i = 0; i < pagecount; i += SMC_BMP_PAGES_PER_BIT)
		__free_pages(pages[i], get_order(SMC_BMP_SIZE_PER_BIT));
}

#endif /* CONFIG_AW_DRM_DYNAMIC_BITMAP */

/* dma-buf free callback. This is asynchronous */
static void sunxi_drm_heap_callback_free(struct heap_helper_buffer *hb)
{
	sunxi_debug(NULL, "len = 0x%zx, xaddr = 0x%px\n",
		    hb->size, hb->xaddr);

	(void)get_elapsed_time_ms();  /* Init the time meter */

	/*
	 * No need to check `if (!drm_pool)` here.
	 * `ioctl()` already worked here, means the module is already loaded.
	 */
#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)

#ifdef SUNXI_BMP_PTA
	sunxi_drm_teec_bitmap_destroy((uintptr_t)hb->xaddr);
#else /* SUNXI_BMP_SMCCC */
	sunxi_smc_drm_bitmap_destroy((u32)hb->xaddr);
#endif /* SUNXI_BMP_PTA */
	sunxi_debug(NULL, "Cost %llu ms <Free:#1:smccc_destroy>\n", get_elapsed_time_ms());

	test_nonsec_cpu_access(hb, true);

	/* Free memory according to configured bitmap size mode */
	sunxi_drm_free_pages(hb->pages, hb->pagecount);

	sunxi_debug(NULL, "Cost %llu ms <Free:#2:free_pages>\n", get_elapsed_time_ms());
#endif // CONFIG_AW_DRM_DYNAMIC_BITMAP
	kfree(hb->pages);
	gen_pool_free(drm_pool, (unsigned long)hb->xaddr, hb->size);
	kfree(hb);

	sunxi_debug(NULL, "Cost %llu ms <Free:#3>\n", get_elapsed_time_ms());
	sunxi_drm_region_destroy_locked(NULL);  // EXIT
	sunxi_debug(NULL, "Cost %llu ms <Free:#4:region_destory:End>\n", get_elapsed_time_ms());
}


/* ioctl(DMA_HEAP_IOC_ALLOC) */
/*
 * No need to check `if (!drm_pool)` here.
 * `ioctl()` already worked here, means the module is already loaded.
 */
static int sunxi_drm_heap_ioctl_allocate(struct dma_heap *heap, unsigned long len,
				   unsigned long fd_flags,
				   unsigned long heap_flags)
{
	struct heap_helper_buffer *hb;
	struct dma_buf *dmabuf;
	int ret = -ENOMEM;
	pgoff_t __maybe_unused pg;
	unsigned long xaddr;
	struct page __maybe_unused *allocated_page;
	uint32_t __maybe_unused *page_info_buffer;
	size_t __maybe_unused page_info_buffer_size;
	size_t __maybe_unused pa_array_count;

	phys_addr_t paddr;
	int err;

	sunxi_debug(NULL, "len = 0x%lx\n", len);
	(void)get_elapsed_time_ms();  /* Init the time meter */

/* TODO: bitmap mode does not need this?  */
/* #if !IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP) */
	err = sunxi_drm_region_setup_locked(NULL);
	if (err)
		return err;
/* #endif */

	sunxi_debug(NULL, "Cost %llu ms <Alloc:#1:region_setup>\n", get_elapsed_time_ms());

	hb = kzalloc(sizeof(*hb), GFP_KERNEL);
	if (!hb) {
		sunxi_err(NULL, "kzalloc() failed\n");
		ret = -ENOMEM;
		goto err_region_destroy;
	}

	init_heap_helper_buffer(hb, sunxi_drm_heap_callback_free);
	hb->heap = heap;
	hb->size = len;

	/* `len` was already rounded-up with PAGE_ALIGN() in `dma_heap_ioctl_allocate()` */
	hb->pagecount = len / PAGE_SIZE;

	/* @xaddr is the virt start addr on TA's view  */
	xaddr = gen_pool_alloc(drm_pool, hb->pagecount * PAGE_SIZE);
	if (!xaddr) {
		sunxi_err(NULL, "%s(): gen_pool_alloc failed. Need 0x%zx bytes, avail 0x%zx bytes\n",
				__func__, (size_t)len, gen_pool_avail(drm_pool));
		ret = -ENOMEM;
		goto err0;
	}

	hb->xaddr = (void *)xaddr;
	paddr = gen_pool_virt_to_phys(drm_pool, xaddr);
	sunxi_debug(NULL, "allocated at 0x%px (phy 0x%pa) with size 0x%zx\n",
	       hb->xaddr,
	       &paddr, hb->size);

	hb->pages = kmalloc_array(hb->pagecount, sizeof(*hb->pages), GFP_KERNEL);
	if (!hb->pages) {
		sunxi_err(NULL, "kmalloc_array() failed: pagecount = 0x%lx\n", hb->pagecount);
		ret = -ENOMEM;
		goto err1;
	}

#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)
	sunxi_debug(NULL, "Cost %llu ms <Alloc:#2>\n", get_elapsed_time_ms());

	/**
	 * Calculate the size of physical address array.
	 * Each array item represents a contiguous memory block
	 */
	pa_array_count = hb->pagecount / SMC_BMP_PAGES_PER_BIT;
	page_info_buffer_size = round_up(pa_array_count * sizeof(uint32_t), PAGE_SIZE); /* SHM page align*/

	if (sunxi_drm_alloc_pages(hb->pages, hb->pagecount)) {
		ret = -ENOMEM;
		goto err0;
	}

	sunxi_debug(NULL, "Cost %llu ms <Alloc:#3:prepare_pages>\n", get_elapsed_time_ms());

	test_nonsec_cpu_access(hb, true);
#ifdef SUNXI_BMP_PTA
	ret = sunxi_drm_teec_bitmap_setup(hb, page_info_buffer_size);
	if (ret < 0) {
		sunxi_err(NULL, "sunxi_drm_teec_bitmap_setup() failed\n");
		goto err2;
	}
#else /* SUNXI_BMP_SMCCC */
	page_info_buffer = kmalloc(page_info_buffer_size, GFP_KERNEL | __GFP_ZERO);
	if (!page_info_buffer) {
		ret = -ENOMEM;
		goto err1;
	}

	sunxi_info(NULL, "hb->pagecount = %ld, pa_array_count = %zu, SMC_BMP_SIZE_PER_BIT = %d\n",
		   hb->pagecount, pa_array_count, SMC_BMP_SIZE_PER_BIT);

	/* Assemble physical address array */
	for (pg = 0; pg < pa_array_count; pg++) {
		/* Physical address of the starting page for each block */
		page_info_buffer[pg] = (uint32_t)page_to_phys(hb->pages[pg * SMC_BMP_PAGES_PER_BIT]);
		sunxi_debug(NULL, "[DYN_DRM_BITMAP] page_info_buffer[%ld] = 0x%x (%dKB block start)\n",
			   pg, page_info_buffer[pg], bitmap_info.bitmap_granule_kB);
	}

	/*different kernel version has different interface about cache*/
#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 10, 0)
	// arch_sync_dma_for_device(virt_to_phys(page_info_buffer), page_info_buffer_size, DMA_TO_DEVICE);
	flush_kernel_vmap_range((void *)page_info_buffer, page_info_buffer_size);
#else
	__flush_dcache_area((void *)page_info_buffer, page_info_buffer_size);
#endif

	sunxi_debug(NULL, "[DYN_DRM_BITMAP] page_info_buffer = %pa, page_info_buffer_size = %zu, pa_array_count = %zu\n",
		   page_info_buffer, page_info_buffer_size, pa_array_count);
	sunxi_debug(NULL, "[DYN_DRM_BITMAP] sunxi_smc_drm_bitmap_setup(bmp_shm_base = 0x%lx, bmp_shm_num_entries = %zu, ta_va = 0x%lx)\n",
		   (long)virt_to_phys(page_info_buffer), pa_array_count, xaddr);
	sunxi_debug(NULL, "Cost %llu ms <Alloc:#4>\n", get_elapsed_time_ms());
	ret = sunxi_smc_drm_bitmap_setup((u32)virt_to_phys(page_info_buffer), (u32)pa_array_count, (u32)xaddr);
	sunxi_debug(NULL, "Cost %llu ms <Alloc:#5:smccc_setup>\n", get_elapsed_time_ms());

	/* `page_info_buffer` was backed up in optee. So we are safe to free it now */
	kfree(page_info_buffer);
#endif /* SUNXI_BMP_PTA */
	page_info_buffer = NULL;
	if (ret) {
		sunxi_err(NULL, "sunxi_smc_drm_bitmap(OPTEE_SMC_SUNXI_DRM__BMP_SETUP) failed\n");
		goto err1;
	}
	test_nonsec_cpu_access(hb, false);

#else   /* !CONFIG_AW_DRM_DYNAMIC_BITMAP */
	allocated_page = phys_to_page(gen_pool_virt_to_phys(drm_pool, xaddr));
	for (pg = 0; pg < hb->pagecount; pg++)
		hb->pages[pg] = &allocated_page[pg];
#endif  /* CONFIG_AW_DRM_DYNAMIC_BITMAP */

	/* create the dmabuf, also attach @hb to dmabuf->priv */
	dmabuf = heap_helper_export_dmabuf(hb, fd_flags);
	if (IS_ERR(dmabuf)) {
		sunxi_err(NULL, "heap_helper_export_dmabuf() failed\n");
		ret = PTR_ERR(dmabuf);
		goto err2;
	}

	hb->dmabuf = dmabuf;

	ret = dma_buf_fd(dmabuf, fd_flags);
	if (ret < 0) {
		sunxi_err(NULL, "dma_buf_fd() failed\n");
		dma_buf_put(dmabuf);
		/* just return, as put will call release and that will free */
		return ret;
	}

#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)
	total_malloc_size += hb->size;
	total_malloc_count += 1;
	sunxi_debug(NULL, "[DYN_DRM_BITMAP] allocate buffer at 0x%p (phy 0x%pa) with size 0x%zx, ttl size:0x%lx, ttl cnt:%lu\n",
			hb->vaddr,
			(void *)page_to_phys(hb->pages[0]),
			hb->size,
			total_malloc_size,
			total_malloc_count);
#endif /* CONFIG_AW_DRM_DYNAMIC_BITMAP */

	sunxi_debug(NULL, "Cost %llu ms <Alloc:#6:End>\n", get_elapsed_time_ms());
	sunxi_debug(NULL, "done\n");
	return ret;

err2:
#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)
	sunxi_drm_free_pages(hb->pages, hb->pagecount);
#endif /* CONFIG_AW_DRM_DYNAMIC_BITMAP */
	kfree(hb->pages);
err1:
	gen_pool_free(drm_pool, (unsigned long)hb->xaddr, hb->size);
err0:
	kfree(hb);
err_region_destroy:
	sunxi_drm_region_destroy_locked(NULL);
	return ret;
}

/* ioctl(DMA_HEAP_GET_ADDR) */
static int sunxi_drm_heap_ioctl_phys(struct dma_heap *heap, int dmabuf_fd,
			unsigned int *tee_addr, unsigned int *phy_addr, unsigned int *len)
{
	struct dma_buf *dma_buf;
	struct heap_helper_buffer *helper;

	(void)heap;
	dma_buf = dma_buf_get(dmabuf_fd);
	if (IS_ERR_OR_NULL(dma_buf)) {
		sunxi_err(NULL, "Invalid dmabuf_fd = 0x%x\n", dmabuf_fd);
		return PTR_ERR(dma_buf);
	}

	helper = (struct heap_helper_buffer *)dma_buf->priv;
	*phy_addr = page_to_phys(helper->pages[0]);
#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)
	*tee_addr = (unsigned int)(uintptr_t)helper->xaddr;
#else
	*tee_addr = *phy_addr - sunxi_drm_info.drm_base + sunxi_drm_info.tee_base;
#endif
	*len = helper->size;

	dma_buf_put(dma_buf);
	return 0;
}

/* ioctl() ops */
static const struct dma_heap_ops sunxi_drm_heap_ops = {
	.allocate = sunxi_drm_heap_ioctl_allocate,
	.phys     = sunxi_drm_heap_ioctl_phys,
};

/* probe() and remove() */

static int sunxi_drm_heap_probe(struct platform_device *pdev)
{
#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_REGION)
	struct sunxi_drm_heap *chip;
	struct resource res;
	struct device *dev = &pdev->dev;
	struct device_node *np = dev->of_node;
	struct device_node *np_cma;
	int err = -EINVAL;

	sunxi_debug(dev, "Probe begin\n");

	chip = devm_kzalloc(dev, sizeof(*chip), GFP_KERNEL);
	if (!chip) {
		sunxi_err(dev, "Alloc '*chip' failed\n");
		err = -ENOMEM;
		goto err0;
	}
	platform_set_drvdata(pdev, chip);
	g_pdev = pdev;

	np_cma = of_parse_phandle(np, "memory-region", 0);
	if (!np_cma) {
		sunxi_err(dev, "Missing property 'memory-region'\n");
		err = -ENODEV;
		goto err0;
	}

	/* Read 'reg' from np_cma */
	if (of_address_to_resource(np_cma, 0, &res)) {
		sunxi_err(dev, "Failed to get CMA region address\n");
		err = -EINVAL;
		goto err1;
	}
	of_node_put(np_cma);
	chip->res = res;

	sunxi_info(dev, "Probe done: region start = 0x%zx, size = 0x%zx\n",
		   (size_t)res.start, (size_t)resource_size(&res));
	return 0;

err1:
	of_node_put(np_cma);
err0:
	g_pdev = NULL;  /* NULL means un-probed */
	return err;
#else  /* !CONFIG_AW_DRM_DYNAMIC_REGION */
	struct device *dev = &pdev->dev;
	sunxi_debug(dev, "Probe done\n");
	return 0;
#endif  /* CONFIG_AW_DRM_DYNAMIC_REGION */
}

#if (LINUX_VERSION_CODE < KERNEL_VERSION(6, 10, 0))
static int sunxi_drm_heap_remove(struct platform_device *pdev)
#else
static void sunxi_drm_heap_remove(struct platform_device *pdev)
#endif
{
#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_REGION)
	g_pdev = NULL;
#endif  /* CONFIG_AW_DRM_DYNAMIC_REGION */

#if (LINUX_VERSION_CODE < KERNEL_VERSION(6, 10, 0))
	return 0;
#endif
}

static const struct of_device_id sunxi_drm_heap_dt_ids[] = {
	{ .compatible = "allwinner,sunxi-drm-heap-v2" },
	{ /* sentinel */ }
};
MODULE_DEVICE_TABLE(of, sunxi_drm_heap_dt_ids);

static struct platform_driver sunxi_drm_heap_driver = {
	.probe  = sunxi_drm_heap_probe,
	.remove = sunxi_drm_heap_remove,
	.driver = {
		.name = "sunxi-drm-heap-v2",
		.of_match_table	= sunxi_drm_heap_dt_ids,
	},
};

/* init() and exit() */

static __init int sunxi_drm_heap_init(void)
{
	struct dma_heap_export_info exp_info;
	struct dma_heap *heap;
	int ret = 0;

	sunxi_debug(NULL, "Init begin\n");

#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)
	/* Default disable bitmap test */
	sunxi_drm_bitmap_enable_test(false);
#ifdef SUNXI_BMP_PTA
	/* Query bitmap related parameters by teec API */
	ret = sunxi_drm_teec_bitmap_query(&drm_bitmap_info);
	if (ret || !drm_bitmap_info.is_bitmap_enabled) {
		sunxi_err(NULL, "Not support DRM bitmap\n");
		return -1;
	}
#else /* SUNXI_BMP_SMCCC */
	ret = sunxi_smc_drm_bitmap_supported();
	if (ret) {
		sunxi_err(NULL, "Not support DRM bitmap\n");
		return -1;
	}
#endif /* SUNXI_BMP_PTA */
	total_malloc_size = 0;
	total_malloc_count = 0;
#endif  /* CONFIG_AW_DRM_DYNAMIC_BITMAP */

	//TODO: IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP), `drm_base` and `drm_size` is meaning less.
	//	Consider removing them, or call optee_probe_drm_configure() dynamically.
	ret = optee_probe_drm_configure(&sunxi_drm_info.drm_base,
					&sunxi_drm_info.drm_size,
					&sunxi_drm_info.tee_base);
	if (ret) {
		sunxi_err(NULL, "optee_probe_drm_configure() failed\n");
		memset(&sunxi_drm_info, 0, sizeof(sunxi_drm_info));
		return 0; /* compatible with the non-secure + no-optee product */
	}

	drm_pool = gen_pool_create(PAGE_SHIFT, -1);
	if (!drm_pool) {
		sunxi_err(NULL, "gen_pool_create() failed\n");
		return -ENOMEM;
	}

	gen_pool_set_algo(drm_pool, gen_pool_best_fit, NULL);
	ret = gen_pool_add_virt(drm_pool,  /* Add the **whole** DRM region to @drm_pool */
				sunxi_drm_info.tee_base,  /* Virt start addr on TA's view. Allocated by `heap_helper_buffer.xaddr` */
				sunxi_drm_info.drm_base,  /* Phys start addr */
				sunxi_drm_info.drm_size,  /* Size */
				-1);
	if (ret) {
		sunxi_err(NULL, "gen_pool_add_virt() failed\n");
		goto exit;
	}

	/* Setup features */
	sunxi_drm_info.features  = SUNXI_DRM_HEAP_FEATURE_TEEC_INIT_EXIT;
#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_REGION)
	sunxi_drm_info.features |= SUNXI_DRM_HEAP_FEATURE_DYNAMIC_REGION;
#elif IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)
	sunxi_drm_info.features |= SUNXI_DRM_HEAP_FEATURE_DYNAMIC_BITMAP;
#endif

	ret = dma_heap_init();
	if (ret) {
		sunxi_err(NULL, "dma_heap_init() failed\n");
		goto exit;
	}

	exp_info.name = DRM_HEAP_DEV_NAME;
	exp_info.ops = &sunxi_drm_heap_ops;
	exp_info.priv = NULL;

	heap = dma_heap_add(&exp_info);
	if (IS_ERR(heap)) {
		ret = PTR_ERR(heap);
		sunxi_err(NULL, "dma_heap_add() failed\n");
		goto exit;
	}

	ret = platform_driver_register(&sunxi_drm_heap_driver);
	if (ret) {
		sunxi_err(NULL, "platform_driver_register() failed\n");
		goto exit;
	}

	sunxi_info(NULL, "Init done. DRM phys_base = 0x%llx, tee_base = 0x%llx, size = 0x%llx\n",
			sunxi_drm_info.drm_base, sunxi_drm_info.tee_base, sunxi_drm_info.drm_size);
	return 0;

exit:
	gen_pool_destroy(drm_pool);
	drm_pool = NULL;
	memset(&sunxi_drm_info, 0, sizeof(sunxi_drm_info));
	return ret;
}

/* FIXME: After `rmmod && insmod`, error occurs due to `heap.c`. */
static __exit void sunxi_drm_heap_exit(void)
{
	platform_driver_unregister(&sunxi_drm_heap_driver);
	gen_pool_destroy(drm_pool);
	drm_pool = NULL;
	memset(&sunxi_drm_info, 0, sizeof(sunxi_drm_info));
}

module_init(sunxi_drm_heap_init);
module_exit(sunxi_drm_heap_exit);

MODULE_LICENSE("GPL v2");
MODULE_AUTHOR("weidonghui <weidonghui@allwinnertech.com>");
MODULE_AUTHOR("Martin <wuyan@allwinnertech.com>");
MODULE_VERSION("V4.3.4");
MODULE_DESCRIPTION("sunxi DRM heap driver");
