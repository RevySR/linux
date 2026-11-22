// SPDX-License-Identifier: GPL-2.0
/*
 * PSRAM DMA Heap Driver for Allwinner V861
 *
 * Provides DMA buffer allocation from external PSRAM memory.
 * PSRAM is initialized by SPL, this driver only manages memory allocation.
 *
 * Copyright (C) 2024 Allwinner Technology CO., Ltd
 */

#include <linux/dma-buf.h>
#include <linux/dma-heap.h>
#include <linux/io.h>
#include <linux/genalloc.h>
#include <linux/debugfs.h>
#include <linux/mm.h>
#include <linux/slab.h>
#include <linux/module.h>
#include <linux/version.h>
#include <linux/platform_device.h>
#include <linux/of.h>
#include <linux/pinctrl/consumer.h>

/*
 * Debug/test features can be enabled via kernel config:
 * CONFIG_AW_DMABUF_HEAPS_PSRAM_DEBUG
 *
 * When enabled, provides:
 *   - alloc_test: Manual allocation test
 *   - free_test: Manual free test
 *   - perf_test: Performance benchmark
 *   - layout: Memory layout visualization
 */

#ifdef CONFIG_AW_DMABUF_HEAPS_PSRAM_DEBUG
#include <linux/ktime.h>
#include <linux/uaccess.h>

#define MAX_TEST_BUFFERS	32

/* Debug/test specific structure - dynamically allocated */
struct psram_heap_debug_priv {
	struct mutex test_lock;		/* Lock for test operations */
	struct test_buffer_info *test_bufs; /* Test buffer slots (dynamic alloc) */
	unsigned int perf_test_size_kb;	/* Performance test buffer size in KB */
	unsigned int perf_test_iterations; /* Performance test iterations */
};

struct test_buffer_info {
	void *vaddr;
	phys_addr_t paddr;
	size_t size;
	bool in_use;
};

static struct psram_heap_debug_priv *psram_heap_debug_alloc(void)
{
	struct psram_heap_debug_priv *dpriv;

	dpriv = kzalloc(sizeof(*dpriv), GFP_KERNEL);
	if (!dpriv)
		return NULL;

	dpriv->test_bufs = kzalloc(sizeof(struct test_buffer_info) * MAX_TEST_BUFFERS,
				   GFP_KERNEL);
	if (!dpriv->test_bufs) {
		kfree(dpriv);
		return NULL;
	}

	mutex_init(&dpriv->test_lock);
	return dpriv;
}

static void psram_heap_debug_free(struct psram_heap_debug_priv *dpriv)
{
	if (!dpriv)
		return;

	/* Free any remaining test buffers */
	if (dpriv->test_bufs) {
		kfree(dpriv->test_bufs);
	}

	kfree(dpriv);
}
#endif /* CONFIG_AW_DMABUF_HEAPS_PSRAM_DEBUG */

/* Core driver structure - always present */
struct psram_heap_priv {
	struct dma_heap *heap;
	struct gen_pool *pool;
	void *vaddr_base;		/* PSRAM virtual address base */
	phys_addr_t paddr_base;		/* PSRAM physical address base */
	size_t size;			/* PSRAM total size */
	struct pinctrl *pctrl;		/* Pinctrl for PSRAM IO */
#ifdef CONFIG_AW_DMABUF_HEAPS_PSRAM_DEBUG
	struct psram_heap_debug_priv *dpriv; /* Debug/test private data */
#endif
};

struct psram_heap_buffer_priv {
	struct mutex lock;
	struct list_head attachments;

	unsigned long len;
	unsigned long num_pages;
	struct psram_heap_priv *heap;
	void *vaddr;
	phys_addr_t dma_addr;
	int vmap_cnt;
};

struct psram_heap_attachment {
	struct list_head head;
	struct sg_table table;

	struct device *dev;
	bool mapped;
};

static int psram_heap_attach(struct dma_buf *buf,
			      struct dma_buf_attachment *attachment)
{
	struct psram_heap_buffer_priv *priv = buf->priv;
	struct psram_heap_attachment *a;
	struct sg_table *table;
	int ret;

	a = kzalloc(sizeof(*a), GFP_KERNEL);
	if (!a)
		return -ENOMEM;
	INIT_LIST_HEAD(&a->head);
	a->dev = attachment->dev;
	attachment->priv = a;

	table = &a->table;
	ret = sg_alloc_table(table, 1, GFP_KERNEL);
	if (ret)
		goto err_cleanup_attach;

	sg_set_page(table->sgl, phys_to_page(priv->dma_addr), priv->len, 0);
	mutex_lock(&priv->lock);
	list_add(&a->head, &priv->attachments);
	mutex_unlock(&priv->lock);

	return 0;

err_cleanup_attach:
	kfree(a);
	return ret;
}

static void psram_heap_detach(struct dma_buf *dmabuf,
			       struct dma_buf_attachment *attachment)
{
	struct psram_heap_buffer_priv *priv = dmabuf->priv;
	struct psram_heap_attachment *a = attachment->priv;

	mutex_lock(&priv->lock);
	list_del(&a->head);
	mutex_unlock(&priv->lock);

	sg_free_table(&a->table);
	kfree(a);
}

static struct sg_table *
psram_heap_map_dma_buf(struct dma_buf_attachment *attachment,
			enum dma_data_direction direction)
{
	struct psram_heap_attachment *a = attachment->priv;
	struct sg_table *table = &a->table;
	int ret;

	ret = dma_map_sgtable(a->dev, table, direction, 0);
	if (ret)
		return ERR_PTR(-ENOMEM);

	a->mapped = true;

	return table;
}

static void psram_heap_unmap_dma_buf(struct dma_buf_attachment *attachment,
				      struct sg_table *table,
				      enum dma_data_direction direction)
{
	struct psram_heap_attachment *a = attachment->priv;

	a->mapped = false;
	dma_unmap_sgtable(a->dev, table, direction, 0);
}

static int
psram_heap_dma_buf_begin_cpu_access(struct dma_buf *dmabuf,
				     enum dma_data_direction direction)
{
	struct psram_heap_buffer_priv *priv = dmabuf->priv;
	struct psram_heap_attachment *a;

	mutex_lock(&priv->lock);

	list_for_each_entry(a, &priv->attachments, head) {
		if (!a->mapped)
			continue;

		dma_sync_sgtable_for_cpu(a->dev, &a->table, direction);
	}

	mutex_unlock(&priv->lock);

	return 0;
}

static int
psram_heap_dma_buf_end_cpu_access(struct dma_buf *dmabuf,
				   enum dma_data_direction direction)
{
	struct psram_heap_buffer_priv *priv = dmabuf->priv;
	struct psram_heap_attachment *a;

	mutex_lock(&priv->lock);

	list_for_each_entry(a, &priv->attachments, head) {
		if (!a->mapped)
			continue;

		dma_sync_sgtable_for_device(a->dev, &a->table, direction);
	}

	mutex_unlock(&priv->lock);

	return 0;
}

static int psram_heap_mmap(struct dma_buf *dmabuf,
			    struct vm_area_struct *vma)
{
	struct psram_heap_buffer_priv *priv = dmabuf->priv;
	struct page *page = phys_to_page(priv->dma_addr);

	return remap_pfn_range(vma, vma->vm_start, page_to_pfn(page),
			       priv->num_pages * PAGE_SIZE, vma->vm_page_prot);
}

#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 18, 0)
static int psram_heap_vmap(struct dma_buf *dmabuf, struct iosys_map *map)
#else
static int psram_heap_vmap(struct dma_buf *dmabuf, struct dma_buf_map *map)
#endif
{
	struct psram_heap_buffer_priv *priv = dmabuf->priv;
	int ret = 0;

	mutex_lock(&priv->lock);
	if (priv->vmap_cnt) {
		priv->vmap_cnt++;
#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 18, 0)
		iosys_map_set_vaddr(map, priv->vaddr);
#else
		dma_buf_map_set_vaddr(map, priv->vaddr);
#endif
		goto out;
	}

	priv->vmap_cnt++;

#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 18, 0)
	iosys_map_set_vaddr(map, priv->vaddr);
#else
	dma_buf_map_set_vaddr(map, priv->vaddr);
#endif

out:
	mutex_unlock(&priv->lock);

	return ret;
}


#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 18, 0)
static void psram_heap_vunmap(struct dma_buf *dmabuf, struct iosys_map *map)
{
	iosys_map_clear(map);
}
#else
static void psram_heap_vunmap(struct dma_buf *dmabuf, struct dma_buf_map *map)
{
	dma_buf_map_clear(map);
}
#endif

static void psram_heap_dma_buf_release(struct dma_buf *buf)
{
	struct psram_heap_buffer_priv *buffer_priv = buf->priv;
	struct psram_heap_priv *heap_priv = buffer_priv->heap;

	gen_pool_free(heap_priv->pool, (unsigned long)buffer_priv->vaddr,
		      buffer_priv->len);
	kfree(buffer_priv);
}

static const struct dma_buf_ops psram_heap_buf_ops = {
	.attach		= psram_heap_attach,
	.detach		= psram_heap_detach,
	.map_dma_buf	= psram_heap_map_dma_buf,
	.unmap_dma_buf	= psram_heap_unmap_dma_buf,
	.begin_cpu_access	= psram_heap_dma_buf_begin_cpu_access,
	.end_cpu_access	= psram_heap_dma_buf_end_cpu_access,
	.mmap		= psram_heap_mmap,
	.vmap           = psram_heap_vmap,
	.vunmap         = psram_heap_vunmap,
	.release	= psram_heap_dma_buf_release,
};

static struct dma_buf *psram_heap_allocate(struct dma_heap *heap,
					     unsigned long len,
					     unsigned long fd_flags,
					     unsigned long heap_flags)
{
	struct psram_heap_priv *heap_priv = dma_heap_get_drvdata(heap);
	struct psram_heap_buffer_priv *buffer_priv;
	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
	size_t size = PAGE_ALIGN(len);
	struct dma_buf *buf;
	phys_addr_t daddr;
	void *vaddr;
	int ret;

	buffer_priv = kzalloc(sizeof(*buffer_priv), GFP_KERNEL);
	if (!buffer_priv)
		return ERR_PTR(-ENOMEM);

	INIT_LIST_HEAD(&buffer_priv->attachments);
	mutex_init(&buffer_priv->lock);

	vaddr = gen_pool_dma_zalloc(heap_priv->pool, size, &daddr);
	if (!vaddr) {
		ret = -ENOMEM;
		goto err_free_buffer_priv;
	}

	buffer_priv->vaddr = vaddr;
	buffer_priv->dma_addr = daddr;
	buffer_priv->heap = heap_priv;
	buffer_priv->len = size;
	buffer_priv->num_pages = size / PAGE_SIZE;

	/* create the dmabuf */
	exp_info.exp_name = dma_heap_get_name(heap);
	exp_info.ops = &psram_heap_buf_ops;
	exp_info.size = buffer_priv->len;
	exp_info.flags = fd_flags;
	exp_info.priv = buffer_priv;

	buf = dma_buf_export(&exp_info);
	if (IS_ERR(buf)) {
		ret = PTR_ERR(buf);
		goto err_free_buffer;
	}

	return buf;

err_free_buffer:
	gen_pool_free(heap_priv->pool, (unsigned long)vaddr, size);
err_free_buffer_priv:
	kfree(buffer_priv);

	return ERR_PTR(ret);
}

static const struct dma_heap_ops psram_heap_ops = {
	.allocate = psram_heap_allocate,
};

#ifdef CONFIG_AW_DMABUF_HEAPS_PSRAM_DEBUG

#define TOTAL_ENTITY_PER_LINE              (20)
#define PSRAM_HEAP_INFO_BUF_LEN            (2048)

static int debug_psram_heap(struct psram_heap_priv *priv, char *buf)
{
	struct gen_pool *pool = NULL;
	struct gen_pool_chunk *chunk;
	unsigned int size, total_bits, bits_per_unit;
	unsigned int i, index, offset, tmp, busy;
	unsigned int busy_cnt = 0, free_cnt = 0, total_cnt;
	unsigned int dump_unit = SZ_128K;
	unsigned char tmp1 = 0x0;
	unsigned char offset1 = 0x0;
	unsigned int line_cnt = 0;
	unsigned int num_per_line_cnt = 0;
	unsigned long start_addr_tmp = 0;
	int len = 0;
	int sum = 0;

	pool = priv->pool;
	rcu_read_lock();

	list_for_each_entry_rcu(chunk, &pool->chunks, next_chunk) {
		size = (unsigned int)(chunk->end_addr + 1 - chunk->start_addr);
		total_bits = size >> (unsigned int)pool->min_alloc_order;
		bits_per_unit = dump_unit >> (unsigned int)pool->min_alloc_order;
		len = sprintf(buf, "\n PSRAM memory layout(0: free, 1: busy, unit: %dKB):\n",
			dump_unit / 1024);
		sum += len;
		total_cnt = (unsigned int)(chunk->end_addr + 1 - chunk->start_addr) / dump_unit;
		busy_cnt = 0;
		free_cnt = 0;
		tmp1 = 0x0;
		offset1 = 0x0;
		line_cnt = 0;
		num_per_line_cnt = 0;
		len = sprintf(buf + sum, "\n 0x%lx: ", chunk->start_addr);
		sum += len;

		for (i = 0, tmp = 0, busy = 0; i < total_bits; i++) {
			index = i / (sizeof(chunk->bits[0]) * 8);
			offset = i & (sizeof(chunk->bits[0]) * 8 - 1);

			if (!busy && (chunk->bits[index] & (1 << offset)))
				busy = 1;

			if (++tmp == bits_per_unit) {
				if (busy) {
					tmp1 |= (0x1 << (offset1 % 8));
					busy_cnt++;
				}

				++offset1;
				if (!(offset1 % 8)) {
					len = sprintf(buf + sum, " %02x", tmp1);
					sum += len;

					++num_per_line_cnt;
					if (!(num_per_line_cnt % TOTAL_ENTITY_PER_LINE)) {
						++line_cnt;
						start_addr_tmp = chunk->start_addr + (TOTAL_ENTITY_PER_LINE * dump_unit * 8 * line_cnt);
						if (start_addr_tmp > chunk->end_addr)
							break;

						len = sprintf(buf + sum, "\n 0x%lx: ", start_addr_tmp);
						sum += len;
						num_per_line_cnt = 0;
					}

					offset1 = 0;
					tmp1 = 0;
				}

				busy = 0;
				tmp = 0;
			}
		}

		free_cnt = total_cnt - busy_cnt;
		len = sprintf(buf + sum, "\n\n PSRAM area start:0x%lx end:0x%lx\n",
			chunk->start_addr, chunk->end_addr + 1);
		sum += len;
		len = sprintf(buf + sum, " PSRAM area Total:%uMB Free:%uKB ~= %uMB\n\n",
			total_cnt * dump_unit / (1024 * 1024),
			free_cnt * dump_unit / 1024,
			free_cnt * dump_unit / (1024 * 1024));
		sum += len;
	}

	rcu_read_unlock();

	return sum;
}

static int debug_psram_heap_show(struct seq_file *s, void *unused)
{
	struct psram_heap_priv *priv = s->private;
	char *buf = NULL;
	int sum = 0;

	buf = kzalloc(PSRAM_HEAP_INFO_BUF_LEN, GFP_KERNEL);
	if (!buf) {
		pr_err("PSRAM heap zmalloc failed!\n");
		return -ENOMEM;
	}

	sum = debug_psram_heap(priv, buf);
	if (sum > (PSRAM_HEAP_INFO_BUF_LEN - 1)) {
		pr_err("PSRAM heap info buf overflow!\n");
		kfree(buf);
		return -EINVAL;
	}

	seq_printf(s, buf);
	kfree(buf);

	return 0;
}

static int debug_psram_heap_open(struct inode *inode, struct file *file)
{
	return single_open(file, debug_psram_heap_show, inode->i_private);
}

static const struct file_operations debug_psram_heap_fops = {
	.open = debug_psram_heap_open,
	.read = seq_read,
	.llseek = seq_lseek,
	.release = single_release,
};

/*
 * Allocation Test - Allocate a buffer from PSRAM
 * Usage: echo "size_in_kb" > /sys/kernel/debug/psram_heap/alloc_test
 * Example: echo "64" > alloc_test  (allocate 64KB)
 */
static ssize_t alloc_test_write(struct file *file, const char __user *buf,
				 size_t count, loff_t *ppos)
{
	struct psram_heap_priv *priv = file->private_data;
	struct psram_heap_debug_priv *dpriv = priv->dpriv;
	char kbuf[32];
	unsigned long size_kb;
	size_t size;
	void *vaddr;
	phys_addr_t paddr;
	int i, slot = -1;
	ssize_t ret;

	if (!dpriv)
		return -ENODEV;

	if (count >= sizeof(kbuf))
		return -EINVAL;

	if (copy_from_user(kbuf, buf, count))
		return -EFAULT;

	kbuf[count] = '\0';
	if (kstrtoul(kbuf, 10, &size_kb))
		return -EINVAL;

	size = size_kb * 1024;
	if (size == 0 || size > priv->size)
		return -EINVAL;

	size = PAGE_ALIGN(size);

	mutex_lock(&dpriv->test_lock);

	/* Find free slot */
	for (i = 0; i < MAX_TEST_BUFFERS; i++) {
		if (!dpriv->test_bufs[i].in_use) {
			slot = i;
			break;
		}
	}

	if (slot < 0) {
		pr_err("psram_heap: No free test buffer slots (max %d)\n",
		       MAX_TEST_BUFFERS);
		ret = -ENOSPC;
		goto out_unlock;
	}

	/* Allocate from gen_pool */
	vaddr = gen_pool_dma_zalloc(priv->pool, size, &paddr);
	if (!vaddr) {
		pr_err("psram_heap: Failed to allocate %zu bytes from PSRAM\n",
		       size);
		ret = -ENOMEM;
		goto out_unlock;
	}

	dpriv->test_bufs[slot].vaddr = vaddr;
	dpriv->test_bufs[slot].paddr = paddr;
	dpriv->test_bufs[slot].size = size;
	dpriv->test_bufs[slot].in_use = true;

	pr_info("psram_heap: Allocated slot[%d]: vaddr=0x%p, paddr=%pa, size=%zuKB\n",
		slot, vaddr, &paddr, size / 1024);

	ret = count;

out_unlock:
	mutex_unlock(&dpriv->test_lock);
	return ret;
}

static int alloc_test_open(struct inode *inode, struct file *file)
{
	file->private_data = inode->i_private;
	return 0;
}

static const struct file_operations alloc_test_fops = {
	.open = alloc_test_open,
	.write = alloc_test_write,
	.llseek = default_llseek,
};

/*
 * Release Test - Free a previously allocated test buffer
 * Usage: echo "slot_index" > /sys/kernel/debug/psram_heap/free_test
 * Example: echo "0" > free_test  (free buffer in slot 0)
 */
static ssize_t free_test_write(struct file *file, const char __user *buf,
				size_t count, loff_t *ppos)
{
	struct psram_heap_priv *priv = file->private_data;
	struct psram_heap_debug_priv *dpriv = priv->dpriv;
	char kbuf[32];
	unsigned long slot;
	ssize_t ret;

	if (!dpriv)
		return -ENODEV;

	if (count >= sizeof(kbuf))
		return -EINVAL;

	if (copy_from_user(kbuf, buf, count))
		return -EFAULT;

	kbuf[count] = '\0';
	if (kstrtoul(kbuf, 10, &slot))
		return -EINVAL;

	if (slot >= MAX_TEST_BUFFERS)
		return -EINVAL;

	mutex_lock(&dpriv->test_lock);

	if (!dpriv->test_bufs[slot].in_use) {
		pr_err("psram_heap: Slot[%lu] is not allocated\n", slot);
		ret = -ENOENT;
		goto out_unlock;
	}

	gen_pool_free(priv->pool, (unsigned long)dpriv->test_bufs[slot].vaddr,
		      dpriv->test_bufs[slot].size);

	pr_info("psram_heap: Freed slot[%lu]: vaddr=0x%p, paddr=%pa, size=%zuKB\n",
		slot, dpriv->test_bufs[slot].vaddr, &dpriv->test_bufs[slot].paddr,
		dpriv->test_bufs[slot].size / 1024);

	dpriv->test_bufs[slot].vaddr = NULL;
	dpriv->test_bufs[slot].paddr = 0;
	dpriv->test_bufs[slot].size = 0;
	dpriv->test_bufs[slot].in_use = false;

	ret = count;

out_unlock:
	mutex_unlock(&dpriv->test_lock);
	return ret;
}

static int free_test_open(struct inode *inode, struct file *file)
{
	file->private_data = inode->i_private;
	return 0;
}

static const struct file_operations free_test_fops = {
	.open = free_test_open,
	.write = free_test_write,
	.llseek = default_llseek,
};

/*
 * Performance Test - Measure allocation/read/write/free performance
 *
 * Read: cat /sys/kernel/debug/psram_heap/perf_test
 *       Shows current parameters and runs performance test
 *
 * Write: echo "size_kb iterations" > /sys/kernel/debug/psram_heap/perf_test
 *        echo "1024 10"  -> Test with 1MB buffer, 10 iterations
 *        echo "64 100"   -> Test with 64KB buffer, 100 iterations
 *        echo "reset"    -> Reset to default parameters
 *
 * Default: size_kb=1024 (1MB), iterations=10
 */
static int perf_test_show(struct seq_file *s, void *unused)
{
	struct psram_heap_priv *priv = s->private;
	struct psram_heap_debug_priv *dpriv = priv->dpriv;
	ktime_t start, end;
	s64 elapsed;
	void *vaddr;
	phys_addr_t paddr;
	unsigned int test_size_kb;
	int iterations;
	int i, j;
	unsigned long total_alloc_us = 0, total_write_us = 0;
	unsigned long total_read_us = 0, total_free_us = 0;
	unsigned int avg_alloc_us, avg_write_us, avg_read_us, avg_free_us;
	unsigned int throughput_kbps;

	if (!dpriv)
		return -ENODEV;

	/* Use configured parameters or defaults */
	test_size_kb = dpriv->perf_test_size_kb ? dpriv->perf_test_size_kb : 1024;
	iterations = dpriv->perf_test_iterations ? dpriv->perf_test_iterations : 10;

	seq_printf(s, "PSRAM Performance Test Parameters:\n");
	seq_printf(s, "  Test size: %u KB (%u MB)\n", test_size_kb, test_size_kb >> 10);
	seq_printf(s, "  Iterations: %d\n", iterations);
	seq_printf(s, "-------------------------------------------\n");
	seq_printf(s, "PSRAM heap info: vaddr_base=0x%p, paddr_base=%pa, total_size=%zuMB\n",
		   priv->vaddr_base, &priv->paddr_base, priv->size >> 20);
	seq_printf(s, "-------------------------------------------\n");

	for (i = 0; i < iterations; i++) {
		/* Allocation performance */
		start = ktime_get();
		vaddr = gen_pool_dma_zalloc(priv->pool, test_size_kb * 1024, &paddr);
		end = ktime_get();
		elapsed = ktime_us_delta(end, start);
		if (elapsed < 0)
			elapsed = 0;

		if (!vaddr) {
			seq_printf(s, "Iteration %d: Allocation failed (size=%uKB, free=%uKB)!\n",
				   i, test_size_kb, gen_pool_avail(priv->pool) >> 10);
			break;
		}
		seq_printf(s, "Iter %d: vaddr=0x%p, paddr=%pa, alloc_time=%lld us\n",
			   i, vaddr, &paddr, elapsed);
		total_alloc_us += (unsigned long)elapsed;

		/* Write performance - fill with pattern */
		start = ktime_get();
		memset(vaddr, 0x5A, test_size_kb * 1024);
		end = ktime_get();
		elapsed = ktime_us_delta(end, start);
		if (elapsed < 0)
			elapsed = 0;
		total_write_us += (unsigned long)elapsed;

		/* Read performance - verify and read buffer */
		if (*(u32 *)vaddr != 0x5A5A5A5A) {
			seq_printf(s, "Iteration %d: Read verification failed! expected=0x5A5A5A5A, actual=0x%x\n",
				   i, *(u32 *)vaddr);
		}
		start = ktime_get();
		for (j = 0; j < test_size_kb * 1024; j += 64) {
			(void)*((volatile u8 *)vaddr + j);
		}
		end = ktime_get();
		elapsed = ktime_us_delta(end, start);
		if (elapsed < 0)
			elapsed = 0;
		total_read_us += (unsigned long)elapsed;

		/* Free performance */
		start = ktime_get();
		gen_pool_free(priv->pool, (unsigned long)vaddr, test_size_kb * 1024);
		end = ktime_get();
		elapsed = ktime_us_delta(end, start);
		if (elapsed < 0)
			elapsed = 0;
		total_free_us += (unsigned long)elapsed;
	}

	if (i == iterations) {
		avg_alloc_us = (unsigned int)(total_alloc_us / iterations);
		avg_write_us = (unsigned int)(total_write_us / iterations);
		avg_read_us = (unsigned int)(total_read_us / iterations);
		avg_free_us = (unsigned int)(total_free_us / iterations);

		seq_printf(s, "-------------------------------------------\n");
		seq_printf(s, "Average Results:\n");
		seq_printf(s, "  Allocation time: %u us\n", avg_alloc_us);
		seq_printf(s, "  Write time:      %u us\n", avg_write_us);
		seq_printf(s, "  Read time:       %u us\n", avg_read_us);
		seq_printf(s, "  Free time:       %u us\n", avg_free_us);

		if (avg_alloc_us > 0) {
			throughput_kbps = test_size_kb * 1000000 / avg_alloc_us;
			seq_printf(s, "  Alloc throughput: %u KB/s (%u MB/s)\n",
				   throughput_kbps, throughput_kbps >> 10);
		}
		if (avg_write_us > 0) {
			throughput_kbps = test_size_kb * 1000000 / avg_write_us;
			seq_printf(s, "  Write bandwidth:  %u KB/s (%u MB/s)\n",
				   throughput_kbps, throughput_kbps >> 10);
		}
		if (avg_read_us > 0) {
			throughput_kbps = test_size_kb * 1000000 / avg_read_us;
			seq_printf(s, "  Read bandwidth:   %u KB/s (%u MB/s)\n",
				   throughput_kbps, throughput_kbps >> 10);
		}
	}

	seq_printf(s, "-------------------------------------------\n");
	seq_printf(s, "PSRAM base: %pa, total: %zuMB, free: %uKB\n",
		   &priv->paddr_base,
		   priv->size >> 20,
		   gen_pool_avail(priv->pool) >> 10);
	seq_printf(s, "\nUsage: echo \"size_kb iterations\" > perf_test\n");
	seq_printf(s, "Example: echo \"64 100\" > perf_test (64KB, 100 iterations)\n");
	seq_printf(s, "Reset:   echo \"reset\" > perf_test\n");

	return 0;
}

/*
 * Write handler for performance test parameters
 * Format: "size_kb iterations" or "reset"
 */
static ssize_t perf_test_write(struct file *file, const char __user *buf,
				 size_t count, loff_t *ppos)
{
	struct seq_file *s = file->private_data;
	struct psram_heap_priv *priv = s->private;
	struct psram_heap_debug_priv *dpriv = priv->dpriv;
	char kbuf[64];
	unsigned long size_kb, iterations;
	int ret;

	if (!dpriv)
		return -ENODEV;

	if (count >= sizeof(kbuf))
		return -EINVAL;

	if (copy_from_user(kbuf, buf, count))
		return -EFAULT;

	kbuf[count] = '\0';

	/* Check for reset command */
	if (strncmp(kbuf, "reset", 5) == 0) {
		dpriv->perf_test_size_kb = 0;
		dpriv->perf_test_iterations = 0;
		pr_info("psram_heap: Perf test parameters reset to defaults\n");
		return count;
	}

	/* Parse size_kb and iterations */
	ret = sscanf(kbuf, "%lu %lu", &size_kb, &iterations);
	if (ret < 1) {
		pr_err("psram_heap: Invalid format. Use: \"size_kb iterations\"\n");
		return -EINVAL;
	}

	/* Validate parameters */
	if (size_kb == 0 || size_kb > (priv->size >> 10)) {
		pr_err("psram_heap: Invalid size_kb: %lu (max: %zuKB)\n",
		       size_kb, priv->size >> 10);
		return -EINVAL;
	}

	if (ret == 1) {
		/* Only size specified, use default iterations */
		iterations = 10;
	} else if (iterations == 0 || iterations > 1000) {
		pr_err("psram_heap: Invalid iterations: %lu (max: 1000)\n", iterations);
		return -EINVAL;
	}

	dpriv->perf_test_size_kb = (unsigned int)size_kb;
	dpriv->perf_test_iterations = (unsigned int)iterations;

	pr_info("psram_heap: Perf test configured: size=%uKB, iterations=%u\n",
		dpriv->perf_test_size_kb, dpriv->perf_test_iterations);

	return count;
}

static int perf_test_open(struct inode *inode, struct file *file)
{
	return single_open(file, perf_test_show, inode->i_private);
}

static const struct file_operations perf_test_fops = {
	.open = perf_test_open,
	.read = seq_read,
	.write = perf_test_write,
	.llseek = seq_lseek,
	.release = single_release,
};

static void psram_heap_debug_init(struct psram_heap_priv *priv, struct dentry *debugfs_dir)
{
	priv->dpriv = psram_heap_debug_alloc();
	if (!priv->dpriv) {
		pr_warn("psram_heap: Failed to allocate debug private data\n");
		return;
	}

	if (debugfs_dir) {
		debugfs_create_file("layout", 0400, debugfs_dir,
				    priv, &debug_psram_heap_fops);
		debugfs_create_file("alloc_test", 0200, debugfs_dir,
				    priv, &alloc_test_fops);
		debugfs_create_file("free_test", 0200, debugfs_dir,
				    priv, &free_test_fops);
		debugfs_create_file("perf_test", 0600, debugfs_dir,
				    priv, &perf_test_fops);
	}
}

static void psram_heap_debug_cleanup(struct psram_heap_priv *priv)
{
	struct psram_heap_debug_priv *dpriv = priv->dpriv;
	int i;

	if (!dpriv)
		return;

	/* Free any remaining test buffers */
	mutex_lock(&dpriv->test_lock);
	for (i = 0; i < MAX_TEST_BUFFERS; i++) {
		if (dpriv->test_bufs[i].in_use && dpriv->test_bufs[i].vaddr) {
			gen_pool_free(priv->pool,
				      (unsigned long)dpriv->test_bufs[i].vaddr,
				      dpriv->test_bufs[i].size);
			dpriv->test_bufs[i].in_use = false;
		}
	}
	mutex_unlock(&dpriv->test_lock);

	psram_heap_debug_free(dpriv);
	priv->dpriv = NULL;
}

#else /* !CONFIG_AW_DMABUF_HEAPS_PSRAM_DEBUG */

static inline void psram_heap_debug_init(struct psram_heap_priv *priv,
					 struct dentry *debugfs_dir) {}
static inline void psram_heap_debug_cleanup(struct psram_heap_priv *priv) {}

#endif /* CONFIG_AW_DMABUF_HEAPS_PSRAM_DEBUG */

static int psram_heap_probe(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;
	struct device_node *np = dev->of_node;
	struct psram_heap_priv *priv;
	struct dma_heap_export_info exp_info = {};
	struct gen_pool *pool;
	void *base;
	struct dentry *debugfs_dir = NULL;
	int ret;
	u64 memory[2];

	priv = kzalloc(sizeof(*priv), GFP_KERNEL);
	if (!priv)
		return -ENOMEM;

	/* Setup pinctrl for PSRAM IO pins
	 * PSRAM uses SDC2 pins on V861 (PC0-PC11)
	 * Device tree should define pinctrl-names and pinctrl-0
	 */
	priv->pctrl = devm_pinctrl_get_select_default(dev);
	if (IS_ERR(priv->pctrl)) {
		dev_warn(dev, "Failed to setup pinctrl for PSRAM IO: %ld\n",
			 PTR_ERR(priv->pctrl));
		/* Pinctrl failure is not fatal - may be configured by bootloader */
		priv->pctrl = NULL;
	} else {
		dev_info(dev, "PSRAM pinctrl configured successfully\n");
	}

	/* Parse memory property: <addr size> in 64-bit format
	 * Format: memory = <addr_high addr_low size_high size_low>
	 * Example: memory = <0x0 0x12000000 0x0 0x200000>;
	 *          addr = 0x12000000, size = 0x200000 (2MB)
	 */
	ret = of_property_read_u64_array(np, "memory", memory, 2);
	if (ret) {
		dev_err(dev, "Failed to parse 'memory' property: %d\n", ret);
		ret = -EINVAL;
		goto err_free_priv;
	}

	priv->paddr_base = memory[0];
	priv->size = memory[1];
	dev_info(dev, "PSRAM memory property: base=%pa, size=%zuMB\n",
		 &priv->paddr_base, priv->size / (1024 * 1024));

	/* Create gen_pool for memory management */
	pool = gen_pool_create(PAGE_SHIFT, NUMA_NO_NODE);
	if (!pool) {
		dev_err(dev, "Failed to create gen_pool\n");
		ret = -ENOMEM;
		goto err_free_priv;
	}
	gen_pool_set_algo(pool, gen_pool_best_fit, NULL);
	priv->pool = pool;

	/* Map PSRAM physical address to virtual address
	 * Use ioremap_wc for external RAM (write-combining for better performance) */
	base = ioremap_wc(priv->paddr_base, priv->size);
	if (!base) {
		dev_err(dev, "Failed to ioremap PSRAM region\n");
		ret = -ENOMEM;
		goto err_destroy_pool;
	}
	priv->vaddr_base = base;
	dev_info(dev, "PSRAM mapped: paddr=%pa -> vaddr=0x%p\n",
		 &priv->paddr_base, base);

	/* Add memory region to gen_pool */
	ret = gen_pool_add_virt(pool, (unsigned long)base, priv->paddr_base,
				priv->size, NUMA_NO_NODE);
	if (ret) {
		dev_err(dev, "Failed to add memory to gen_pool\n");
		goto err_unmap;
	}

	/* Register DMA heap with name "psram-heap" */
	exp_info.name = "psram-heap";
	exp_info.ops = &psram_heap_ops;
	exp_info.priv = priv;

	priv->heap = dma_heap_add(&exp_info);
	if (IS_ERR(priv->heap)) {
		ret = PTR_ERR(priv->heap);
		dev_err(dev, "Failed to add DMA heap: %d\n", ret);
		goto err_pool_free;
	}

	/* Create debugfs directory for memory status */
	debugfs_dir = debugfs_create_dir("psram_heap", NULL);
	if (!debugfs_dir) {
		dev_warn(dev, "Failed to create psram_heap debugfs directory\n");
		/* Non-critical error, continue */
	}

	/* Initialize debug/test features if enabled */
	psram_heap_debug_init(priv, debugfs_dir);

	platform_set_drvdata(pdev, priv);

	dev_info(dev, "PSRAM DMA heap registered successfully\n");
	return 0;

err_pool_free:
	gen_pool_free(pool, (unsigned long)base, priv->size);
err_unmap:
	iounmap(base);
err_destroy_pool:
	gen_pool_destroy(pool);
err_free_priv:
	kfree(priv);
	return ret;
}

static int psram_heap_remove(struct platform_device *pdev)
{
	struct psram_heap_priv *priv = platform_get_drvdata(pdev);

	if (priv) {
		debugfs_remove_recursive(debugfs_lookup("psram_heap", NULL));
		psram_heap_debug_cleanup(priv);
		gen_pool_destroy(priv->pool);
		iounmap(priv->vaddr_base);
		kfree(priv);
	}

	return 0;
}

static const struct of_device_id psram_heap_dt_ids[] = {
	{ .compatible = "allwinner,sunxi-psram-heap" },
	{ /* sentinel */ },
};
MODULE_DEVICE_TABLE(of, psram_heap_dt_ids);

static struct platform_driver psram_heap_driver = {
	.probe = psram_heap_probe,
	.remove = psram_heap_remove,
	.driver = {
		.owner = THIS_MODULE,
		.name = "psram_heap",
		.of_match_table = psram_heap_dt_ids,
	},
};

static int __init psram_heap_init(void)
{
	return platform_driver_register(&psram_heap_driver);
}

static void __exit psram_heap_exit(void)
{
	platform_driver_unregister(&psram_heap_driver);
}

#ifdef CONFIG_AW_FASTBOOT_TURBO
postcore_initcall(psram_heap_init);
#else
subsys_initcall(psram_heap_init);
#endif
module_exit(psram_heap_exit);

MODULE_LICENSE("GPL v2");
MODULE_VERSION("1.0.0");
MODULE_AUTHOR("zhangyuanjing@allwinnertech.com");
MODULE_DESCRIPTION("PSRAM DMA Heap Driver for Allwinner");