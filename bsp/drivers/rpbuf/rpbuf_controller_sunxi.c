// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 *
 * (C) Copyright 2020-2025
 * Allwinner Technology Co., Ltd. <www.allwinnertech.com>
 * Junyan Lin <junyanlin@allwinnertech.com>
 *
 * Allwinner RPBuf driver.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 *
 */

#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/platform_device.h>
#include <linux/of.h>
#include <linux/of_reserved_mem.h>
#include <linux/dma-mapping.h>
#include <linux/iommu.h>

#include "rpbuf_internal.h"

#if IS_ENABLED(CONFIG_AW_RPBUF_PERF_TRACE)
#include <linux/amp_timestamp.h>
#endif

#define SUNXI_RPBUF_CONTROLLER_VERSION "1.1.2"


#if defined(CONFIG_AW_RPBUF_CTL_USE_DMA_OPS_WRAPPER)
/******************************************************************************
 * SECTION: Custom DMA Memory Management (Copy this entire section)
 * =============================================================================
 * This section contains reusable code for custom DMA memory management using
 * genalloc pool. Copy everything between the section markers to other drivers.
 *
 *****************************************************************************/
#include <linux/genalloc.h>
#include <sunxi-dma-ops-wrapper.h>
#include <linux/io.h>

/* Custom DMA context structure - embed this in your driver's private data */
struct custom_dma_ctx {
	struct device *dev;
	struct gen_pool *pool;

	/* Memory region info */
	phys_addr_t phys_base;
	void *virt_base;
	size_t total_size;

	/* Statistics (optional) */
	atomic64_t allocated_bytes;
	atomic64_t alloc_count;
	atomic64_t free_count;
};
#endif

struct sunxi_rpbuf_controller_priv {
	int ctrl_id;

#if defined(CONFIG_AW_RPBUF_CTL_USE_DMA_OPS_WRAPPER)
    struct custom_dma_ctx dma_ctx;
#endif
	struct iommu_domain *domain;
};

#if defined(CONFIG_AW_RPBUF_CTL_USE_DMA_OPS_WRAPPER)
/*
 * Custom DMA allocation function
 * Called when dma_alloc_coherent() is invoked on this device
 *
 * NOTE: Adapt dev_get_drvdata() to get your custom_dma_ctx from your driver's
 *       private structure. For example:
 *       struct your_driver_priv *drv_priv = dev_get_drvdata(dev);
 *       struct custom_dma_ctx *ctx = &drv_priv->dma_ctx;
 *
 * @dev: Device structure
 * @size: Requested allocation size
 * @dma_handle: Output DMA/physical address
 * @gfp: GFP allocation flags
 * @attrs: DMA attributes
 *
 * Returns: Virtual address of allocated memory, or NULL on failure
 */
static void *custom_dma_alloc(struct device *dev, size_t size,
			      dma_addr_t *dma_handle, gfp_t gfp,
			      unsigned long attrs)
{
	struct rpbuf_controller *ctrl = dev_get_drvdata(dev);
	struct sunxi_rpbuf_controller_priv *priv = ctrl->priv;
	struct custom_dma_ctx *ctx = &priv->dma_ctx;
	unsigned long vaddr;
	size_t size_aligned;

	if (!ctx || !ctx->pool) {
		dev_err(dev, "Pool not initialized\n");
		return NULL;
	}

	size_aligned = PAGE_ALIGN(size);

	/* Allocate from genalloc pool */
	vaddr = gen_pool_alloc(ctx->pool, size_aligned);
	if (!vaddr) {
		dev_err(dev, "gen_pool_alloc failed: requested=0x%zx, avail=0x%zx\n",
			size_aligned, gen_pool_avail(ctx->pool));
		return NULL;
	}

	/* Convert to physical/DMA address */
	*dma_handle = gen_pool_virt_to_phys(ctx->pool, vaddr);

	/* Update statistics (optional) */
	atomic64_add(size_aligned, &ctx->allocated_bytes);
	atomic64_inc(&ctx->alloc_count);

	pr_debug("%s: allocated 0x%zx bytes at vaddr=0x%lx, dma_addr=0x%llx\n",
		 __func__, size_aligned, vaddr, (u64)*dma_handle);

	return (void *)vaddr;
}

/*
 * Custom DMA free function
 * Called when dma_free_coherent() is invoked on this device
 *
 * NOTE: Adapt dev_get_drvdata() to get your custom_dma_ctx from your driver's
 *       private structure (same as in custom_dma_alloc)
 *
 * @dev: Device structure
 * @size: Size to free (will be page-aligned)
 * @vaddr: Virtual address to free
 * @dma_handle: DMA/physical address (not used in genalloc)
 * @attrs: DMA attributes
 */
static void custom_dma_free(struct device *dev, size_t size, void *vaddr,
			    dma_addr_t dma_handle, unsigned long attrs)
{
	struct rpbuf_controller *ctrl = dev_get_drvdata(dev);
	struct sunxi_rpbuf_controller_priv *priv = ctrl->priv;
	struct custom_dma_ctx *ctx = &priv->dma_ctx;
	size_t size_aligned;

	if (!ctx || !ctx->pool) {
		dev_err(dev, "Pool not initialized\n");
		return;
	}

	if (!vaddr) {
		dev_warn(dev, "Trying to free NULL pointer\n");
		return;
	}

	size_aligned = PAGE_ALIGN(size);

	/* Free back to genalloc pool */
	gen_pool_free(ctx->pool, (unsigned long)vaddr, size_aligned);

	/* Update statistics (optional) */
	atomic64_sub(size_aligned, &ctx->allocated_bytes);
	atomic64_inc(&ctx->free_count);

	pr_debug("%s: freed 0x%zx bytes at vaddr=%p, dma_addr=0x%llx\n",
		 __func__, size_aligned, vaddr, (u64)dma_handle);
}

/*
 * Initialize custom DMA memory pool from device tree
 *
 * @dev: Device structure
 * @ctx: Custom DMA context structure (embedded in your driver's private data)
 * @custom_alloc: Custom DMA allocation function
 * @custom_free: Custom DMA free function
 *
 * Returns: 0 on success, negative error code on failure
 *
 * This function performs these steps:
 * 1. Initialize the DMA context
 * 2. Parse "memory-region" from device tree
 * 3. Get reserved memory information
 * 4. Release default coherent memory association
 * 5. Create genalloc pool and map memory
 * 6. Register custom DMA operations
 */
static int init_custom_dma_pool(struct device *dev,
				struct custom_dma_ctx *ctx,
				void *(*custom_alloc)(struct device *, size_t, dma_addr_t *, gfp_t, unsigned long),
				void (*custom_free)(struct device *, size_t, void *, dma_addr_t, unsigned long))
{
	struct device_node *mem_node;
	struct reserved_mem *rmem;
	int ret;

	/* Initialize DMA context */
	ctx->dev = dev;

	/* Initialize statistics */
	atomic64_set(&ctx->allocated_bytes, 0);
	atomic64_set(&ctx->alloc_count, 0);
	atomic64_set(&ctx->free_count, 0);

	/*
	 * Step 1: Get reserved memory node from device tree
	 * Parse "memory-region" property to find reserved memory
	 */
	mem_node = of_parse_phandle(dev->of_node, "memory-region", 0);
	if (!mem_node) {
		dev_err(dev, "No memory-region property found\n");
		return -ENODEV;
	}

	/*
	 * Step 2: Lookup reserved memory structure
	 * This gives us the physical base address and size
	 */
	rmem = of_reserved_mem_lookup(mem_node);
	of_node_put(mem_node);
	if (!rmem) {
		dev_err(dev, "Failed to lookup reserved memory\n");
		return -ENODEV;
	}

	/* Store memory region information */
	ctx->phys_base = rmem->base;
	ctx->total_size = rmem->size;

	dev_info(dev, "Reserved memory: phys_base=0x%llx, size=0x%zx (%zu MB)\n",
		 (u64)ctx->phys_base, ctx->total_size, ctx->total_size / SZ_1M);

	/*
	 * Step 3: Initialize and then release coherent_memory
	 * We do this to prevent the default allocator from using this region
	 */
	ret = of_reserved_mem_device_init(dev);
	if (ret == 0) {
		/* Successfully initialized, now release it */
		of_reserved_mem_device_release(dev);
		dev_info(dev, "Released default coherent_memory association\n");
	} else {
		dev_warn(dev, "No default coherent memory to release (ret=%d)\n", ret);
	}

	/*
	 * Step 4: Create genalloc pool to manage the memory
	 */
	ctx->pool = gen_pool_create(PAGE_SHIFT, NUMA_NO_NODE);
	if (!ctx->pool) {
		dev_err(dev, "Failed to create gen_pool\n");
		return -ENOMEM;
	}

	/* Set allocation algorithm - using best-fit to reduce fragmentation */
	gen_pool_set_algo(ctx->pool, gen_pool_best_fit, NULL);

	/* Map the physical memory to virtual address space */
	ctx->virt_base = memremap(ctx->phys_base, ctx->total_size, MEMREMAP_WC);
	if (!ctx->virt_base) {
		dev_err(dev, "Failed to map physical memory\n");
		ret = -ENOMEM;
		goto err_destroy_pool;
	}

	/* Add the memory region to the pool */
	ret = gen_pool_add_virt(ctx->pool, (unsigned long)ctx->virt_base,
				ctx->phys_base, ctx->total_size, NUMA_NO_NODE);
	if (ret) {
		dev_err(dev, "Failed to add memory to pool: %d\n", ret);
		goto err_unmap;
	}

	dev_info(dev, "Created genalloc pool: virt_base=%p, size=0x%zx\n",
		 ctx->virt_base, ctx->total_size);

	/*
	 * Step 5: Override DMA operations using dma_ops_wrapper
	 * Register custom_dma_alloc and custom_dma_free functions
	 */
	ret = aw_dma_ops_wrapper_set_alloc(dev, custom_alloc);
	if (ret) {
		dev_err(dev, "Failed to set custom DMA alloc: %d\n", ret);
		goto err_unmap;
	}

	ret = aw_dma_ops_wrapper_set_free(dev, custom_free);
	if (ret) {
		dev_err(dev, "Failed to set custom DMA free: %d\n", ret);
		goto err_restore_ops;
	}

	dev_info(dev, "DMA ops successfully overridden\n");
	return 0;

err_restore_ops:
	aw_dma_ops_wrapper_restore(dev);
err_unmap:
	memunmap(ctx->virt_base);
err_destroy_pool:
	gen_pool_destroy(ctx->pool);
	return ret;
}
#endif

/* End of SECTION: Custom DMA Memory Management */

static int sunxi_rpbuf_controller_alloc_payload_memory(struct rpbuf_controller *controller,
						       struct rpbuf_buffer *buffer,
						       void *priv)
{
	struct device *dev = controller->dev;
	struct sunxi_rpbuf_controller_priv *chip = priv;
	void *va;
	dma_addr_t pa;
	int ret;

	va = dma_alloc_coherent(dev, buffer->len, &pa, GFP_KERNEL);
	if (IS_ERR_OR_NULL(va)) {
		dev_err(dev, "dma_alloc_coherent for len %d failed\n", buffer->len);
		ret = -ENOMEM;
		goto err_out;
	}
	dev_dbg(dev, "allocate payload memory: va 0x%pK, pa %pad, len %d\n",
		va, &pa, buffer->len);

	if (chip->domain) {
		// TODO: has iommu
	} else {
		buffer->va = va;
		buffer->pa = (phys_addr_t)pa;
		buffer->da = (u64)pa;
	}

	return 0;

err_out:
	return ret;
}

static void sunxi_rpbuf_controller_free_payload_memory(struct rpbuf_controller *controller,
						       struct rpbuf_buffer *buffer,
						       void *priv)
{
	struct device *dev = controller->dev;
	struct sunxi_rpbuf_controller_priv *chip = priv;
	void *va = NULL;
	dma_addr_t pa = 0;

	if (chip->domain) {
		// TODO: has iommu
	} else {
		va = (void *)buffer->va;
		pa = (dma_addr_t)buffer->pa;
	}

	dev_dbg(dev, "free payload memory: va %pK, pa %pad, len %d\n",
		va, &pa, buffer->len);
	dma_free_coherent(dev, buffer->len, va, pa);
}

static struct rpbuf_controller_ops sunxi_rpbuf_controller_ops = {
	.alloc_payload_memory = sunxi_rpbuf_controller_alloc_payload_memory,
	.free_payload_memory = sunxi_rpbuf_controller_free_payload_memory,
};

static int sunxi_rpbuf_controller_probe(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;
	struct device_node *np = dev->of_node;
	struct sunxi_rpbuf_controller_priv *chip;
	struct rpbuf_controller *controller;
	struct device_node *rproc_np;
	struct device *rproc;
	struct device_node *tmp_np;
	u32 ctrl_id;
	int ret;

	chip = devm_kzalloc(dev, sizeof(struct sunxi_rpbuf_controller_priv), GFP_KERNEL);
	if (!chip) {
		dev_err(dev, "kzalloc for sunxi_rpbuf_controller_priv failed\n");
		ret = -ENOMEM;
		goto err_out;
	}

#if IS_ENABLED(CONFIG_AW_RPBUF_PERF_TRACE)
	ret = of_amp_ts_get_dev(np, &g_rpbuf_amp_ts_dev);
	if (ret) {
		dev_warn(dev, "get AMP timestamp device failed, rpbuf performance data is invalid!\n");
	}
#endif

	rproc_np = of_parse_phandle(np, "remoteproc", 0);
	if (!rproc_np) {
		dev_err(dev, "no \"remoteproc\" node specified\n");
		ret = -EINVAL;
		goto err_free_controller_priv;
	}

	/* We assume that the remoteproc is always a platform device */
	rproc = bus_find_device_by_of_node(&platform_bus_type, rproc_np);
	if (!rproc) {
		dev_err(dev, "failed to get remoteproc device\n");
		ret = -EINVAL;
		goto err_free_controller_priv;
	}

	if (of_property_read_bool(rproc_np, "iommus")) {
		// TODO:
		dev_dbg(dev, "has iommu\n");

		chip->domain = iommu_domain_alloc(rproc->bus);
		if (!chip->domain) {
			dev_err(dev, "iommu_domain_alloc failed\n");
			ret = -ENODEV;
			goto err_free_controller_priv;
		}
	}

	ret = of_property_read_u32(np, "ctrl_id", &ctrl_id);
	if (ret < 0) {
		dev_err(dev, "no \"ctrl_id\" node specified\n");
		goto err_free_iommu_domain;
	}

	tmp_np = of_parse_phandle(np, "memory-region", 0);
	if (tmp_np) {
#if !defined(CONFIG_AW_RPBUF_CTL_USE_DMA_OPS_WRAPPER)
		ret = of_reserved_mem_device_init(dev);
		if (ret < 0) {
			dev_err(dev, "failed to get reserved memory (ret: %d)\n", ret);
			goto err_free_iommu_domain;
		}
#else
		/* Initialize custom DMA pool from device tree */
		ret = init_custom_dma_pool(dev, &chip->dma_ctx, custom_dma_alloc, custom_dma_free);
		if (ret)
			return ret;
#endif
	}

	controller = rpbuf_create_controller(dev, &sunxi_rpbuf_controller_ops, chip);
	if (!controller) {
		dev_err(dev, "rpbuf_create_controller failed\n");
		ret = -ENOMEM;
		goto err_free_iommu_domain;
	}

	/*
	 * Linux can only be MASTER until we ensure the translation from
	 * buffer->pa to buffer->va is correct.
	 * We use the remoteproc device as rpbuf link token.
	 */
	ret = rpbuf_register_controller(controller, (void *)rproc, RPBUF_ROLE_MASTER);
	if (ret < 0) {
		dev_err(dev, "rpbuf_register_controller failed\n");
		goto err_destroy_controller;
	}

	ret = rpbuf_register_ctrl_dev(dev, ctrl_id, controller);
	if (ret < 0) {
		dev_err(dev, "rpbuf_register_ctrl_dev failed\n");
		goto err_unregister_controller;
	}

	chip->ctrl_id = ctrl_id;

	/*
	 * We must set rpbuf_controller as the device drvdata, to ensure that it
	 * can be found by rpbuf_get_controller_by_of_node().
	 */
	dev_set_drvdata(dev, controller);

	return 0;
err_unregister_controller:
	rpbuf_unregister_controller(controller);
err_destroy_controller:
	rpbuf_destroy_controller(controller);
err_free_iommu_domain:
	if (chip->domain)
		iommu_domain_free(chip->domain);
err_free_controller_priv:
	devm_kfree(dev, chip);
err_out:
	return ret;
}

static int sunxi_rpbuf_controller_remove(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;
	struct rpbuf_controller *controller = dev_get_drvdata(dev);
	struct sunxi_rpbuf_controller_priv *chip = controller->priv;
	int ctrl_id = chip->ctrl_id;
	int ret = 0;

	if (IS_ERR_OR_NULL(controller)) {
		dev_err(dev, "invalid rpbuf_controller ptr\n");
		ret = -EFAULT;
		goto err_out;
	}

	dev_set_drvdata(dev, NULL);

	rpbuf_unregister_ctrl_dev(dev, ctrl_id);
	rpbuf_unregister_controller(controller);
	rpbuf_destroy_controller(controller);

	if (chip->domain)
		iommu_domain_free(chip->domain);

	devm_kfree(dev, chip);

	return 0;
err_out:
	return ret;
}

static const struct of_device_id sunxi_rpbuf_controller_ids[] = {
	{ .compatible = "allwinner,rpbuf-controller" },
	{}
};

static struct platform_driver sunxi_rpbuf_controller_driver = {
	.probe	= sunxi_rpbuf_controller_probe,
	.remove	= sunxi_rpbuf_controller_remove,
	.driver	= {
		.owner = THIS_MODULE,
		.name = "sunxi-rpbuf-controller",
		.of_match_table = sunxi_rpbuf_controller_ids,
	},
};

#ifdef CONFIG_AW_RPROC_FAST_BOOT
static int __init sunxi_rpbuf_init(void)
{
	int ret;

	ret = platform_driver_register(&sunxi_rpbuf_controller_driver);

	return ret;
}

static void __exit sunxi_rpbuf_exit(void)
{
	platform_driver_unregister(&sunxi_rpbuf_controller_driver);
}

core_initcall(sunxi_rpbuf_init);
module_exit(sunxi_rpbuf_exit);
#else
module_platform_driver(sunxi_rpbuf_controller_driver);
#endif

MODULE_DESCRIPTION("Allwinner RPBuf controller driver");
MODULE_AUTHOR("Junyan Lin <junyanlin@allwinnertech.com>");
MODULE_LICENSE("GPL v2");
MODULE_VERSION(SUNXI_RPBUF_CONTROLLER_VERSION);
