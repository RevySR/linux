// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2023 - 2025 Allwinner Technology Co.,Ltd. All rights reserved.
* Copyright (c) 2025 zhangyuanjing@allwinnertech.com
*/

#include <linux/module.h>
#include <linux/of.h>
#include <linux/of_platform.h>
#include <linux/of_address.h>
#include <linux/of_reserved_mem.h>
#include <linux/io.h>
#include <linux/platform_device.h>
#include <linux/ioport.h>
#include <linux/device.h>
#include <linux/slab.h>
#include <linux/err.h>
#include <linux/types.h>
#include <linux/export.h>

#include <sunxi-log.h>

#include "platform/platform.h"
#define DRIVER_NAME "sunxi-fastboot-info"

/* Global pointer to the fastboot info device */
static struct fastboot_info_dev *g_fastboot_dev;

int fastboot_mmc_property_read_u32(u32 sdc_no, const char *name, u32 *data)
{
	if (!g_fastboot_dev || !g_fastboot_dev->ops || !g_fastboot_dev->ops->fastboot_mmc_property_read_u32) {
		pr_err("Fastboot info device or operation not available");
		return -ENODEV;
	}

	return g_fastboot_dev->ops->fastboot_mmc_property_read_u32(g_fastboot_dev, sdc_no, name, data);
}
EXPORT_SYMBOL_GPL(fastboot_mmc_property_read_u32);

/**
* fastboot_info_parse_dt - Parse device tree for fastboot info configuration
* @pdev: Platform device pointer
* @dev: Fastboot info device structure
*
* This function parses the device tree to extract memory region information
* for the fastboot info driver.
*
* Return: 0 on success, negative error code on failure
*/
static int fastboot_info_parse_dt(struct platform_device *pdev, struct fastboot_info_dev *dev)
{
	struct device_node *np = pdev->dev.of_node;
	struct device_node *mem_node;

	if (!np) {
		sunxi_err(dev->dev, "Device tree node not found");
		return -EINVAL;
	}

	/* Parse memory-region property to get reserved memory */
	mem_node = of_parse_phandle(np, "memory-region", 0);
	if (mem_node) {
		struct reserved_mem *rmem = of_reserved_mem_lookup(mem_node);
		of_node_put(mem_node);
		if (rmem) {
			dev->fastboot_reserved_mem = rmem;
			/* Use ioremap_wc to create a write-combining (non-cached) mapping */
			dev->base_addr = ioremap_wc(rmem->base, rmem->size);
			if (dev->base_addr) {
				sunxi_info(dev->dev, "Memory-region parsed successfully: virtual address=%p",
					   dev->base_addr);
				sunxi_info(dev->dev, "Memory region size=0x%llx", (unsigned long long)rmem->size);
			} else {
				sunxi_err(dev->dev, "Failed to map reserved memory with ioremap_wc");
				return -ENOMEM;
			}
		} else {
			sunxi_err(dev->dev, "Failed to lookup reserved memory region");
			return -EINVAL;
		}
	} else {
		sunxi_err(dev->dev, "Failed to get memory-region phandle");
		return -EINVAL;
	}

	return 0;
}

/**
* fastboot_info_probe - Probe function for fastboot info driver
* @pdev: Platform device pointer
*
* This function is called when the platform driver matches a device.
* It initializes the device, parses the device tree, and maps the memory region.
*
* Return: 0 on success, negative error code on failure
*/
static int fastboot_info_probe(struct platform_device *pdev)
{
	int ret;
	struct fastboot_info_dev *dev;

	dev = devm_kzalloc(&pdev->dev, sizeof(*dev), GFP_KERNEL);
	if (!dev) {
		return -ENOMEM;
	}

	dev->dev = &pdev->dev;
	platform_set_drvdata(pdev, dev);

	/* Get platform-specific operations */
	dev->ops = fastboot_info_platform_get_ops();
	if (!dev->ops) {
		sunxi_err(dev->dev, "Failed to get platform operations");
		return -EINVAL;
	}

	/* Parse device tree */
	ret = fastboot_info_parse_dt(pdev, dev);
	if (ret) {
		return ret;
	}

	/* Initialize platform-specific resources */
	ret = dev->ops->init(dev);
	if (ret) {
		sunxi_err(dev->dev, "Failed to initialize platform");
		iounmap(dev->base_addr);
		return ret;
	}

	/* Parse fastboot info parameters */
	ret = dev->ops->parse_params(dev, dev->base_addr, dev->fastboot_reserved_mem->size);
	if (ret) {
		sunxi_err(dev->dev, "Failed to parse parameters");
		dev->ops->cleanup(dev);
		iounmap(dev->base_addr);
		return ret;
	}

	/* Set global device pointer */
	g_fastboot_dev = dev;

	return 0;
}

/**
* fastboot_info_remove - Remove function for fastboot info driver
* @pdev: Platform device pointer
*
* This function is called when the platform device is removed.
* It cleans up platform-specific resources and unmaps the memory region.
*
* Return: 0 on success, negative error code on failure
*/
static int fastboot_info_remove(struct platform_device *pdev)
{
	struct fastboot_info_dev *dev = platform_get_drvdata(pdev);

	if (dev) {
		/* Clean up platform-specific resources */
		if (dev->ops) {
			dev->ops->cleanup(dev);
		}

		/* Unmap the reserved memory */
		if (dev->base_addr) {
			iounmap(dev->base_addr);
		}

		/* Clear global device pointer if this is the active device */
		if (g_fastboot_dev == dev) {
			g_fastboot_dev = NULL;
		}
	}

	return 0;
}

/**
* fastboot_info_shutdown - Shutdown function for fastboot info driver
* @pdev: Platform device pointer
*
* This function is called when the system is shutting down.
* It performs any necessary cleanup operations.
*/
static void fastboot_info_shutdown(struct platform_device *pdev)
{
	struct fastboot_info_dev *dev = platform_get_drvdata(pdev);

	if (dev && dev->ops) {
		dev->ops->cleanup(dev);
	}
}

static const struct of_device_id fastboot_info_of_match[] = {
	{ .compatible = "allwinner,sunxi-fastboot-info" },
	{ /* sentinel */ },
};
MODULE_DEVICE_TABLE(of, fastboot_info_of_match);

static struct platform_driver fastboot_info_driver = {
	.probe = fastboot_info_probe,
	.remove = fastboot_info_remove,
	.shutdown = fastboot_info_shutdown,
	.driver = {
		.name = DRIVER_NAME,
		.of_match_table = fastboot_info_of_match,
		.owner = THIS_MODULE,
	},
};

static int __init fastboot_info_init(void)
{
	int ret;

	pr_info("Initializing sunxi fastboot info driver");

	ret = platform_driver_register(&fastboot_info_driver);
	if (ret) {
		pr_err("Failed to register fastboot info driver: %d", ret);
		return ret;
	}

	return 0;
}

static void __exit fastboot_info_exit(void)
{
	platform_driver_unregister(&fastboot_info_driver);
}

postcore_initcall(fastboot_info_init);
module_exit(fastboot_info_exit);

MODULE_AUTHOR("zhangyuanjing <zhangyuanjing@allwinnertech.com>");
MODULE_DESCRIPTION("Allwinner Fastboot Info Driver");
MODULE_LICENSE("GPL v2");
MODULE_ALIAS("platform:" DRIVER_NAME);
MODULE_VERSION("1.0.0");
