/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2023 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * DMA Operations Wrapper - Header File
 *
 * Allows drivers to selectively override specific dma_map_ops members
 * without replacing the entire dma_map_ops structure.
 *
 * Features:
 * - Selective override of DMA operations (alloc, free, mmap, etc.)
 * - Automatic cleanup via devres mechanism
 * - No manual restore required in driver remove function
 * - Multiple set calls use the same wrapper copy
 *
 * Usage Example:
 *   static int my_probe(struct platform_device *pdev)
 *   {
 *       struct device *dev = &pdev->dev;
 *       int ret;
 *
 *       ret = aw_dma_ops_wrapper_set_alloc(dev, my_dma_alloc);
 *       if (ret)
 *           return ret;
 *
 *       ret = aw_dma_ops_wrapper_set_free(dev, my_dma_free);
 *       if (ret)
 *           return ret;
 *
 *       return 0;
 *   }
 *
 *   static int my_remove(struct platform_device *pdev)
 *   {
 *       // No need to call aw_dma_ops_wrapper_restore()
 *       // devres will handle it automatically
 *       return 0;
 *   }
 */

#ifndef __SUNXI_DMA_OPS_WRAPPER_H__
#define __SUNXI_DMA_OPS_WRAPPER_H__

#include <linux/device.h>
#include <linux/dma-mapping.h>
#include <linux/scatterlist.h>

/*
 * Core memory operations
 */

/**
 * aw_dma_ops_wrapper_set_alloc() - Override alloc operation
 * @dev: Target device
 * @custom_alloc: Custom alloc function pointer
 *
 * Automatically creates wrapper if needed. Multiple calls use same wrapper copy.
 *
 * Return: 0 on success, negative error code on failure
 */
int aw_dma_ops_wrapper_set_alloc(struct device *dev,
	void *(*custom_alloc)(struct device *, size_t, dma_addr_t *,
			      gfp_t, unsigned long));

/**
 * aw_dma_ops_wrapper_set_free() - Override free operation
 * @dev: Target device
 * @custom_free: Custom free function pointer
 *
 * Return: 0 on success, negative error code on failure
 */
int aw_dma_ops_wrapper_set_free(struct device *dev,
	void (*custom_free)(struct device *, size_t, void *,
			    dma_addr_t, unsigned long));

/**
 * aw_dma_ops_wrapper_set_mmap() - Override mmap operation
 * @dev: Target device
 * @custom_mmap: Custom mmap function pointer
 *
 * Return: 0 on success, negative error code on failure
 */
int aw_dma_ops_wrapper_set_mmap(struct device *dev,
	int (*custom_mmap)(struct device *, struct vm_area_struct *,
			   void *, dma_addr_t, size_t, unsigned long));

/*
 * Page mapping operations
 */

/**
 * aw_dma_ops_wrapper_set_map_page() - Override map_page operation
 * @dev: Target device
 * @custom_map_page: Custom map_page function pointer
 *
 * Return: 0 on success, negative error code on failure
 */
int aw_dma_ops_wrapper_set_map_page(struct device *dev,
	dma_addr_t (*custom_map_page)(struct device *, struct page *,
				      unsigned long, size_t,
				      enum dma_data_direction, unsigned long));

/**
 * aw_dma_ops_wrapper_set_unmap_page() - Override unmap_page operation
 * @dev: Target device
 * @custom_unmap_page: Custom unmap_page function pointer
 *
 * Return: 0 on success, negative error code on failure
 */
int aw_dma_ops_wrapper_set_unmap_page(struct device *dev,
	void (*custom_unmap_page)(struct device *, dma_addr_t, size_t,
				  enum dma_data_direction, unsigned long));

/**
 * aw_dma_ops_wrapper_set_map_sg() - Override map_sg operation
 * @dev: Target device
 * @custom_map_sg: Custom map_sg function pointer
 *
 * Return: 0 on success, negative error code on failure
 */
int aw_dma_ops_wrapper_set_map_sg(struct device *dev,
	int (*custom_map_sg)(struct device *, struct scatterlist *, int,
			     enum dma_data_direction, unsigned long));

/**
 * aw_dma_ops_wrapper_set_unmap_sg() - Override unmap_sg operation
 * @dev: Target device
 * @custom_unmap_sg: Custom unmap_sg function pointer
 *
 * Return: 0 on success, negative error code on failure
 */
int aw_dma_ops_wrapper_set_unmap_sg(struct device *dev,
	void (*custom_unmap_sg)(struct device *, struct scatterlist *, int,
				enum dma_data_direction, unsigned long));

/*
 * Synchronization operations
 */

/**
 * aw_dma_ops_wrapper_set_sync_single_for_cpu() - Override sync_single_for_cpu
 * @dev: Target device
 * @custom_sync: Custom sync function pointer
 *
 * Return: 0 on success, negative error code on failure
 */
int aw_dma_ops_wrapper_set_sync_single_for_cpu(struct device *dev,
	void (*custom_sync)(struct device *, dma_addr_t, size_t,
			    enum dma_data_direction));

/**
 * aw_dma_ops_wrapper_set_sync_single_for_device() - Override sync_single_for_device
 * @dev: Target device
 * @custom_sync: Custom sync function pointer
 *
 * Return: 0 on success, negative error code on failure
 */
int aw_dma_ops_wrapper_set_sync_single_for_device(struct device *dev,
	void (*custom_sync)(struct device *, dma_addr_t, size_t,
			    enum dma_data_direction));

/**
 * aw_dma_ops_wrapper_set_sync_sg_for_cpu() - Override sync_sg_for_cpu
 * @dev: Target device
 * @custom_sync: Custom sync function pointer
 *
 * Return: 0 on success, negative error code on failure
 */
int aw_dma_ops_wrapper_set_sync_sg_for_cpu(struct device *dev,
	void (*custom_sync)(struct device *, struct scatterlist *, int,
			    enum dma_data_direction));

/**
 * aw_dma_ops_wrapper_set_sync_sg_for_device() - Override sync_sg_for_device
 * @dev: Target device
 * @custom_sync: Custom sync function pointer
 *
 * Return: 0 on success, negative error code on failure
 */
int aw_dma_ops_wrapper_set_sync_sg_for_device(struct device *dev,
	void (*custom_sync)(struct device *, struct scatterlist *, int,
			    enum dma_data_direction));

/*
 * Utility functions
 */

/**
 * aw_dma_ops_wrapper_restore() - Restore original dma_ops (optional)
 * @dev: Target device
 *
 * Manually restore original dma_ops and release wrapper.
 * NOTE: Usually not needed as devres mechanism automatically handles cleanup
 * when device is released. Only call this if you need early restoration.
 */
void aw_dma_ops_wrapper_restore(struct device *dev);

#endif /* __SUNXI_DMA_OPS_WRAPPER_H__ */
