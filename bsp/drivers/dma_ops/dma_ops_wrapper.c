// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2023 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * DMA Operations Wrapper Implementation
 *
 * Provides selective override capability for dma_map_ops members.
 * Uses devres mechanism for automatic cleanup.
 *
 * Example Usage:
 *
 * #include <sunxi-dma-ops-wrapper.h>
 *
 * static void *my_dma_alloc(struct device *dev, size_t size,
 *                           dma_addr_t *dma_handle, gfp_t gfp,
 *                           unsigned long attrs)
 * {
 *     // Custom allocation logic
 *     return custom_allocator(dev, size, dma_handle, gfp, attrs);
 * }
 *
 * static void my_dma_free(struct device *dev, size_t size, void *vaddr,
 *                         dma_addr_t dma_handle, unsigned long attrs)
 * {
 *     // Custom free logic
 *     custom_free(dev, size, vaddr, dma_handle, attrs);
 * }
 *
 * static int my_driver_probe(struct platform_device *pdev)
 * {
 *     struct device *dev = &pdev->dev;
 *     int ret;
 *
 *     // Override alloc operation
 *     ret = aw_dma_ops_wrapper_set_alloc(dev, my_dma_alloc);
 *     if (ret)
 *         return ret;
 *
 *     // Override free operation (uses same wrapper)
 *     ret = aw_dma_ops_wrapper_set_free(dev, my_dma_free);
 *     if (ret)
 *         return ret;
 *
 *     // Other initialization...
 *     return 0;
 * }
 *
 * static int my_driver_remove(struct platform_device *pdev)
 * {
 *     // No need to call aw_dma_ops_wrapper_restore()
 *     // devres will automatically restore on device release
 *
 *     // Other cleanup...
 *     return 0;
 * }
 */

#include <linux/module.h>
#include <linux/device.h>
#include <linux/dma-mapping.h>
#include <linux/dma-map-ops.h>
#include <linux/list.h>
#include <linux/mutex.h>
#include <linux/slab.h>
#include <linux/err.h>
#include <linux/version.h>
#include <sunxi-dma-ops-wrapper.h>

/**
 * struct dma_ops_wrapper - DMA operations wrapper
 * @dev: Associated device
 * @original_ops: Original system default dma_ops (read-only reference)
 * @custom_ops: Custom dma_ops copy (modifiable)
 * @node: For global list management
 *
 * Each device has at most one wrapper instance.
 * Uses devres mechanism for automatic cleanup on device release.
 */
struct dma_ops_wrapper {
	struct device *dev;
	const struct dma_map_ops *original_ops;
	struct dma_map_ops custom_ops;
	struct list_head node;
};

/* Global wrapper list and lock */
static LIST_HEAD(wrapper_list);
static DEFINE_MUTEX(wrapper_lock);

/**
 * dma_ops_wrapper_release() - devres release callback
 * @dev: Device being released
 * @res: Wrapper resource
 *
 * Called automatically when device is released.
 * Restores original dma_ops and removes from global list.
 */
static void dma_ops_wrapper_release(struct device *dev, void *res)
{
	struct dma_ops_wrapper *wrapper = res;

	pr_debug("Auto-releasing dma_ops_wrapper for device %s\n",
		 dev_name(dev));

	/* Restore original dma_ops */
	set_dma_ops(dev, wrapper->original_ops);

	/* Remove from global list */
	mutex_lock(&wrapper_lock);
	list_del(&wrapper->node);
	mutex_unlock(&wrapper_lock);

	/* devres framework will free wrapper memory automatically */
}

/**
 * dma_ops_wrapper_find() - Find existing wrapper for device
 * @dev: Device to search for
 *
 * Must be called with wrapper_lock held.
 *
 * Return: Wrapper pointer if found, NULL otherwise
 */
static struct dma_ops_wrapper *dma_ops_wrapper_find(struct device *dev)
{
	struct dma_ops_wrapper *wrapper;

	list_for_each_entry(wrapper, &wrapper_list, node) {
		if (wrapper->dev == dev)
			return wrapper;
	}

	return NULL;
}

/**
 * dma_ops_wrapper_get() - Get or create wrapper for device
 * @dev: Target device
 *
 * If device already has a wrapper, return existing instance.
 * Otherwise, create new wrapper and copy current dma_ops.
 *
 * Return: Wrapper pointer on success, ERR_PTR on failure
 */
static struct dma_ops_wrapper *dma_ops_wrapper_get(struct device *dev)
{
	struct dma_ops_wrapper *wrapper;

	if (!dev)
		return ERR_PTR(-EINVAL);

	mutex_lock(&wrapper_lock);

	/* Check if wrapper already exists */
	wrapper = dma_ops_wrapper_find(dev);
	if (wrapper) {
		mutex_unlock(&wrapper_lock);
		return wrapper;
	}

	mutex_unlock(&wrapper_lock);

	/* Create new wrapper using devres allocation */
	wrapper = devres_alloc(dma_ops_wrapper_release,
			       sizeof(*wrapper), GFP_KERNEL);
	if (!wrapper)
		return ERR_PTR(-ENOMEM);

	wrapper->dev = dev;
	wrapper->original_ops = get_dma_ops(dev);

	/* Copy original ops to custom_ops */
	if (wrapper->original_ops)
		memcpy(&wrapper->custom_ops, wrapper->original_ops,
		       sizeof(struct dma_map_ops));

	/* Set device to use custom ops */
	set_dma_ops(dev, &wrapper->custom_ops);

	/* Add to devres system - automatic cleanup on device release */
	devres_add(dev, wrapper);

	/* Add to global list */
	mutex_lock(&wrapper_lock);
	list_add(&wrapper->node, &wrapper_list);
	mutex_unlock(&wrapper_lock);

	pr_debug("Created dma_ops_wrapper for device %s\n", dev_name(dev));

	return wrapper;
}

/*
 * Core memory operations
 */

int aw_dma_ops_wrapper_set_alloc(struct device *dev,
	void *(*custom_alloc)(struct device *, size_t, dma_addr_t *,
			      gfp_t, unsigned long))
{
	struct dma_ops_wrapper *wrapper;

	if (!dev || !custom_alloc)
		return -EINVAL;

	wrapper = dma_ops_wrapper_get(dev);
	if (IS_ERR(wrapper))
		return PTR_ERR(wrapper);

	wrapper->custom_ops.alloc = custom_alloc;

	return 0;
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_set_alloc);

int aw_dma_ops_wrapper_set_free(struct device *dev,
	void (*custom_free)(struct device *, size_t, void *,
			    dma_addr_t, unsigned long))
{
	struct dma_ops_wrapper *wrapper;

	if (!dev || !custom_free)
		return -EINVAL;

	wrapper = dma_ops_wrapper_get(dev);
	if (IS_ERR(wrapper))
		return PTR_ERR(wrapper);

	wrapper->custom_ops.free = custom_free;

	return 0;
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_set_free);

int aw_dma_ops_wrapper_set_mmap(struct device *dev,
	int (*custom_mmap)(struct device *, struct vm_area_struct *,
			   void *, dma_addr_t, size_t, unsigned long))
{
	struct dma_ops_wrapper *wrapper;

	if (!dev || !custom_mmap)
		return -EINVAL;

	wrapper = dma_ops_wrapper_get(dev);
	if (IS_ERR(wrapper))
		return PTR_ERR(wrapper);

	wrapper->custom_ops.mmap = custom_mmap;

	return 0;
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_set_mmap);

/*
 * Page mapping operations
 */

int aw_dma_ops_wrapper_set_map_page(struct device *dev,
	dma_addr_t (*custom_map_page)(struct device *, struct page *,
				      unsigned long, size_t,
				      enum dma_data_direction, unsigned long))
{
	struct dma_ops_wrapper *wrapper;

	if (!dev || !custom_map_page)
		return -EINVAL;

	wrapper = dma_ops_wrapper_get(dev);
	if (IS_ERR(wrapper))
		return PTR_ERR(wrapper);

	wrapper->custom_ops.map_page = custom_map_page;

	return 0;
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_set_map_page);

int aw_dma_ops_wrapper_set_unmap_page(struct device *dev,
	void (*custom_unmap_page)(struct device *, dma_addr_t, size_t,
				  enum dma_data_direction, unsigned long))
{
	struct dma_ops_wrapper *wrapper;

	if (!dev || !custom_unmap_page)
		return -EINVAL;

	wrapper = dma_ops_wrapper_get(dev);
	if (IS_ERR(wrapper))
		return PTR_ERR(wrapper);

	wrapper->custom_ops.unmap_page = custom_unmap_page;

	return 0;
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_set_unmap_page);

int aw_dma_ops_wrapper_set_map_sg(struct device *dev,
	int (*custom_map_sg)(struct device *, struct scatterlist *, int,
			     enum dma_data_direction, unsigned long))
{
	struct dma_ops_wrapper *wrapper;

	if (!dev || !custom_map_sg)
		return -EINVAL;

	wrapper = dma_ops_wrapper_get(dev);
	if (IS_ERR(wrapper))
		return PTR_ERR(wrapper);

	wrapper->custom_ops.map_sg = custom_map_sg;

	return 0;
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_set_map_sg);

int aw_dma_ops_wrapper_set_unmap_sg(struct device *dev,
	void (*custom_unmap_sg)(struct device *, struct scatterlist *, int,
				enum dma_data_direction, unsigned long))
{
	struct dma_ops_wrapper *wrapper;

	if (!dev || !custom_unmap_sg)
		return -EINVAL;

	wrapper = dma_ops_wrapper_get(dev);
	if (IS_ERR(wrapper))
		return PTR_ERR(wrapper);

	wrapper->custom_ops.unmap_sg = custom_unmap_sg;

	return 0;
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_set_unmap_sg);

/*
 * Synchronization operations
 */

int aw_dma_ops_wrapper_set_sync_single_for_cpu(struct device *dev,
	void (*custom_sync)(struct device *, dma_addr_t, size_t,
			    enum dma_data_direction))
{
	struct dma_ops_wrapper *wrapper;

	if (!dev || !custom_sync)
		return -EINVAL;

	wrapper = dma_ops_wrapper_get(dev);
	if (IS_ERR(wrapper))
		return PTR_ERR(wrapper);

	wrapper->custom_ops.sync_single_for_cpu = custom_sync;

	return 0;
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_set_sync_single_for_cpu);

int aw_dma_ops_wrapper_set_sync_single_for_device(struct device *dev,
	void (*custom_sync)(struct device *, dma_addr_t, size_t,
			    enum dma_data_direction))
{
	struct dma_ops_wrapper *wrapper;

	if (!dev || !custom_sync)
		return -EINVAL;

	wrapper = dma_ops_wrapper_get(dev);
	if (IS_ERR(wrapper))
		return PTR_ERR(wrapper);

	wrapper->custom_ops.sync_single_for_device = custom_sync;

	return 0;
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_set_sync_single_for_device);

int aw_dma_ops_wrapper_set_sync_sg_for_cpu(struct device *dev,
	void (*custom_sync)(struct device *, struct scatterlist *, int,
			    enum dma_data_direction))
{
	struct dma_ops_wrapper *wrapper;

	if (!dev || !custom_sync)
		return -EINVAL;

	wrapper = dma_ops_wrapper_get(dev);
	if (IS_ERR(wrapper))
		return PTR_ERR(wrapper);

	wrapper->custom_ops.sync_sg_for_cpu = custom_sync;

	return 0;
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_set_sync_sg_for_cpu);

int aw_dma_ops_wrapper_set_sync_sg_for_device(struct device *dev,
	void (*custom_sync)(struct device *, struct scatterlist *, int,
			    enum dma_data_direction))
{
	struct dma_ops_wrapper *wrapper;

	if (!dev || !custom_sync)
		return -EINVAL;

	wrapper = dma_ops_wrapper_get(dev);
	if (IS_ERR(wrapper))
		return PTR_ERR(wrapper);

	wrapper->custom_ops.sync_sg_for_device = custom_sync;

	return 0;
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_set_sync_sg_for_device);

/*
 * Utility functions
 */

void aw_dma_ops_wrapper_restore(struct device *dev)
{
	struct dma_ops_wrapper *wrapper;
	int found = 0;

	if (!dev)
		return;

	mutex_lock(&wrapper_lock);

	wrapper = dma_ops_wrapper_find(dev);
	if (wrapper)
		found = 1;

	mutex_unlock(&wrapper_lock);

	if (found) {
		/*
		 * Use devres_release to trigger early cleanup.
		 * This calls dma_ops_wrapper_release callback and frees memory.
		 */
		devres_release(dev, dma_ops_wrapper_release, NULL, wrapper);
		pr_debug("Manually restored dma_ops for device %s\n",
			 dev_name(dev));
	}
}
EXPORT_SYMBOL_GPL(aw_dma_ops_wrapper_restore);

MODULE_DESCRIPTION("DMA Operations Wrapper");
MODULE_LICENSE("GPL v2");
MODULE_AUTHOR("Allwinner Technology Co., Ltd.");
MODULE_VERSION("1.0.0");

