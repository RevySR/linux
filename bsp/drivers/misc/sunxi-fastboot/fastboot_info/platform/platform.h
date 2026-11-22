// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2023 - 2025 Allwinner Technology Co.,Ltd. All rights reserved.
* Copyright (c) 2025 zhangyuanjing@allwinnertech.com
*/

#ifndef _FASTBOOT_INFO_PLATFORM_H_
#define _FASTBOOT_INFO_PLATFORM_H_

#include <linux/types.h>
#include <linux/io.h>

struct fastboot_info_dev;

/**
* struct fastboot_info_platform_ops - Platform-specific operations for fastboot info
* @parse_params: Parse fastboot info parameters from mapped memory
* @init: Initialize platform-specific resources
* @cleanup: Clean up platform-specific resources
* @fastboot_mmc_property_read_u32: Read MMC property value from fastboot info
*/
struct fastboot_info_platform_ops {
	int (*parse_params)(struct fastboot_info_dev *dev, void __iomem *addr, size_t size);
	int (*init)(struct fastboot_info_dev *dev);
	void (*cleanup)(struct fastboot_info_dev *dev);
	int (*fastboot_mmc_property_read_u32)(struct fastboot_info_dev *dev, u32 sdc_no, const char *name, u32 *data);
};

struct fastboot_info_dev {
	struct device *dev;
	void __iomem *base_addr;
	struct reserved_mem *fastboot_reserved_mem;
	const struct fastboot_info_platform_ops *ops;
};

/**
* fastboot_info_platform_get_ops - Get platform-specific operations for the current chip
* Return: Pointer to platform operations structure or NULL on failure
*/
struct fastboot_info_platform_ops *fastboot_info_platform_get_ops(void);

#endif /* _FASTBOOT_INFO_PLATFORM_H_ */