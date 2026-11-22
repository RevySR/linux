// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2023 - 2025 Allwinner Technology Co.,Ltd. All rights reserved.
* Copyright (c) 2025 zhangyuanjing@allwinnertech.com
*/

#include <linux/device.h>
#include <linux/io.h>
#include <linux/of.h>
#include <linux/of_address.h>
#include <linux/platform_device.h>
#include <linux/types.h>
#include <linux/slab.h>
#include <linux/string.h>

#include <sunxi-log.h>

#include "platform.h"

/* Magic number for MMC speed delay configuration */
#define MMC_UPDATA_SDLY_FROM_BOOT_MAGIC 0x07215b6c

/* MMC speed delay configuration structure */
typedef struct {
	u32 magic;
	u32 mmc_no;
	/* Sample point delay configurations */
	u32 sdc_tm4_sm0_freq0;
	u32 sdc_tm4_sm0_freq1;
	u32 sdc_tm4_sm1_freq0;
	u32 sdc_tm4_sm1_freq1;
	u32 sdc_tm4_sm2_freq0;
	u32 sdc_tm4_sm2_freq1;
	u32 sdc_tm4_sm3_freq0;
	u32 sdc_tm4_sm3_freq1;
	u32 sdc_tm4_sm4_freq0;
	u32 sdc_tm4_sm4_freq1;
	u32 sdc_tm4_sm4_freq0_cmd;
	u32 sdc_tm4_sm4_freq1_cmd;

	/* Speed mode capabilities */
	u32 max_hs200;
	u32 max_hs400;
	u32 max_hsddr;
	u32 min_max_frequency;

	/* Clear flags for speed modes */
	u8 clear_hs200;
	u8 clear_hs400;
	u8 clear_hsddr;

	/* Null flags for speed modes */
	u8 null_hs200;
	u8 null_hs400;
	u8 null_hsddr;
} __attribute__((__packed__)) mmc_sdly_config_t;

/* Global variable to store MMC configuration */
static mmc_sdly_config_t *g_mmc_config;

/**
* parse_mmc_sdly_config - Parse MMC speed delay configuration from mapped memory
* @dev: Fastboot info device structure
* @addr: Virtual address of the mapped memory region
* @size: Size of the mapped memory region
*
* This function parses the MMC speed delay configuration from the mapped memory region.
*
* Return: 0 on success, negative error code on failure
*/
static int parse_mmc_sdly_config(struct fastboot_info_dev *dev, void __iomem *addr, size_t size)
{
	if (!addr) {
		sunxi_err(dev->dev, "Invalid address for MMC configuration parsing");
		return -EINVAL;
	}

	/* Check if the memory region is large enough for the MMC configuration */
	if (size < sizeof(mmc_sdly_config_t)) {
		sunxi_warn(dev->dev, "Memory region too small for MMC configuration");
		sunxi_warn(dev->dev, "Expected at least %zu bytes, got %zu bytes", sizeof(mmc_sdly_config_t), size);
		return -EINVAL;
	}

	/* Copy the MMC configuration from the mapped memory */
	memcpy_fromio(g_mmc_config, addr, sizeof(mmc_sdly_config_t));

	/* Verify the magic number */
	if (g_mmc_config->magic != MMC_UPDATA_SDLY_FROM_BOOT_MAGIC) {
		sunxi_warn(dev->dev, "MMC configuration magic number mismatch");
		sunxi_warn(dev->dev, "Expected 0x%08x, got 0x%08x", MMC_UPDATA_SDLY_FROM_BOOT_MAGIC,
			   g_mmc_config->magic);
		return -EINVAL;
	}

	/* Log the parsed MMC configuration */
	sunxi_debug(dev->dev, "MMC configuration parsed successfully");
	sunxi_debug(dev->dev, "MMC number: %d", g_mmc_config->mmc_no);
	sunxi_debug(dev->dev, "Max HS200: %d, HS400: %d, HSDDR: %d", g_mmc_config->max_hs200, g_mmc_config->max_hs400,
		    g_mmc_config->max_hsddr);
	sunxi_debug(dev->dev, "Min max frequency: %d Hz", g_mmc_config->min_max_frequency);

	/* Log clear flags */
	sunxi_debug(dev->dev, "Clear flags - HS200: %d, HS400: %d, HSDDR: %d", g_mmc_config->clear_hs200,
		    g_mmc_config->clear_hs400, g_mmc_config->clear_hsddr);

	/* Log null flags */
	sunxi_debug(dev->dev, "Null flags - HS200: %d, HS400: %d, HSDDR: %d", g_mmc_config->null_hs200,
		    g_mmc_config->null_hs400, g_mmc_config->null_hsddr);

	/* Log sample point delay configurations */
	sunxi_debug(dev->dev, "Sample point delays:");
	sunxi_debug(dev->dev, "SM0: freq0=0x%08x, freq1=0x%08x", g_mmc_config->sdc_tm4_sm0_freq0,
		    g_mmc_config->sdc_tm4_sm0_freq1);
	sunxi_debug(dev->dev, "SM1: freq0=0x%08x, freq1=0x%08x", g_mmc_config->sdc_tm4_sm1_freq0,
		    g_mmc_config->sdc_tm4_sm1_freq1);
	sunxi_debug(dev->dev, "SM2: freq0=0x%08x, freq1=0x%08x", g_mmc_config->sdc_tm4_sm2_freq0,
		    g_mmc_config->sdc_tm4_sm2_freq1);
	sunxi_debug(dev->dev, "SM3: freq0=0x%08x, freq1=0x%08x", g_mmc_config->sdc_tm4_sm3_freq0,
		    g_mmc_config->sdc_tm4_sm3_freq1);
	sunxi_debug(dev->dev, "SM4: freq0=0x%08x, freq1=0x%08x, cmd_freq0=0x%08x, cmd_freq1=0x%08x",
		    g_mmc_config->sdc_tm4_sm4_freq0, g_mmc_config->sdc_tm4_sm4_freq1,
		    g_mmc_config->sdc_tm4_sm4_freq0_cmd, g_mmc_config->sdc_tm4_sm4_freq1_cmd);

	return 0;
}

static int parse_other_config(struct fastboot_info_dev *dev, void __iomem *addr, size_t size)
{
	return 0;
}

/**
* sun252iw1_fastboot_info_parse_params - Parse fastboot info parameters for sun252iw1
* @dev: Fastboot info device structure
* @addr: Virtual address of the mapped memory region
* @size: Size of the mapped memory region
*
* This function parses fastboot info parameters from the mapped memory region
* for the sun252iw1 chip by calling separate parsing functions for each parameter type.
*
* Return: 0 on success, negative error code on failure
*/
static int sun252iw1_fastboot_info_parse_params(struct fastboot_info_dev *dev, void __iomem *addr, size_t size)
{
	int ret;

	if (!addr) {
		sunxi_err(dev->dev, "Invalid address for parameter parsing");
		return -EINVAL;
	}

	/* Parse MMC speed delay configuration */
	ret = parse_mmc_sdly_config(dev, addr, size);
	if (ret) {
		sunxi_err(dev->dev, "Failed to parse MMC speed delay configuration");
		return ret;
	}

	/* Parse other parameters (placeholder for future use) */
	ret = parse_other_config(dev, addr, size);
	if (ret) {
		sunxi_err(dev->dev, "Failed to parse other parameters");
		return ret;
	}

	return 0;
}

/**
* sun252iw1_fastboot_info_init - Initialize platform-specific resources for sun252iw1
* @dev: Fastboot info device structure
*
* This function initializes any platform-specific resources needed for the
* fastboot info driver on the sun252iw1 chip.
*
* Return: 0 on success, negative error code on failure
*/
static int sun252iw1_fastboot_info_init(struct fastboot_info_dev *dev)
{
	sunxi_debug(dev->dev, "Initializing sun252iw1 fastboot info platform");

	/* Allocate memory for MMC configuration */
	g_mmc_config = kzalloc(sizeof(mmc_sdly_config_t), GFP_KERNEL);
	if (!g_mmc_config) {
		sunxi_err(dev->dev, "Failed to allocate memory for MMC configuration");
		return -ENOMEM;
	}

	return 0;
}

/**
* sun252iw1_fastboot_info_cleanup - Clean up platform-specific resources for sun252iw1
* @dev: Fastboot info device structure
*
* This function cleans up any platform-specific resources used by the
* fastboot info driver on the sun252iw1 chip.
*/
static void sun252iw1_fastboot_info_cleanup(struct fastboot_info_dev *dev)
{
	sunxi_debug(dev->dev, "Cleaning up sun252iw1 fastboot info platform");

	/* Free memory for MMC configuration */
	if (g_mmc_config) {
		kfree(g_mmc_config);
		g_mmc_config = NULL;
	}
}

/**
* sun252iw1_fastboot_mmc_property_read_u32 - Read MMC property value from fastboot info
* @dev: Fastboot info device structure
* @sdc_no: MMC controller number
* @name: Name of the property to read
* @data: Pointer to store the read value
*
* This function reads the specified MMC property value from the fastboot info.
*
* Return: 0 on success, negative error code on failure
*/
static int sun252iw1_fastboot_mmc_property_read_u32(struct fastboot_info_dev *dev, u32 sdc_no, const char *name,
						    u32 *data)
{
	if (!g_mmc_config || !name || !data) {
		sunxi_err(dev->dev, "Invalid parameters for MMC property read");
		return -EINVAL;
	}

	/* Check if the requested MMC number matches the configured one */
	if (sdc_no != g_mmc_config->mmc_no) {
		sunxi_warn(dev->dev, "Requested MMC number %d does not match configured MMC number %d", sdc_no,
			   g_mmc_config->mmc_no);
		return -ENOENT;
	}

	/* Check the property name and return the corresponding value */
	if (strcmp(name, "max_hs200") == 0) {
		*data = g_mmc_config->max_hs200;
	} else if (strcmp(name, "max_hs400") == 0) {
		*data = g_mmc_config->max_hs400;
	} else if (strcmp(name, "max_hsddr") == 0) {
		*data = g_mmc_config->max_hsddr;
	} else if (strcmp(name, "min_max_frequency") == 0) {
		*data = g_mmc_config->min_max_frequency;
	} else if (strcmp(name, "clear_hs200") == 0) {
		*data = g_mmc_config->clear_hs200;
	} else if (strcmp(name, "clear_hs400") == 0) {
		*data = g_mmc_config->clear_hs400;
	} else if (strcmp(name, "clear_hsddr") == 0) {
		*data = g_mmc_config->clear_hsddr;
	} else if (strcmp(name, "null_hs200") == 0) {
		*data = g_mmc_config->null_hs200;
	} else if (strcmp(name, "null_hs400") == 0) {
		*data = g_mmc_config->null_hs400;
	} else if (strcmp(name, "null_hsddr") == 0) {
		*data = g_mmc_config->null_hsddr;
	} else if (strcmp(name, "sdc_tm4_sm0_freq0") == 0) {
		*data = g_mmc_config->sdc_tm4_sm0_freq0;
	} else if (strcmp(name, "sdc_tm4_sm0_freq1") == 0) {
		*data = g_mmc_config->sdc_tm4_sm0_freq1;
	} else if (strcmp(name, "sdc_tm4_sm1_freq0") == 0) {
		*data = g_mmc_config->sdc_tm4_sm1_freq0;
	} else if (strcmp(name, "sdc_tm4_sm1_freq1") == 0) {
		*data = g_mmc_config->sdc_tm4_sm1_freq1;
	} else if (strcmp(name, "sdc_tm4_sm2_freq0") == 0) {
		*data = g_mmc_config->sdc_tm4_sm2_freq0;
	} else if (strcmp(name, "sdc_tm4_sm2_freq1") == 0) {
		*data = g_mmc_config->sdc_tm4_sm2_freq1;
	} else if (strcmp(name, "sdc_tm4_sm3_freq0") == 0) {
		*data = g_mmc_config->sdc_tm4_sm3_freq0;
	} else if (strcmp(name, "sdc_tm4_sm3_freq1") == 0) {
		*data = g_mmc_config->sdc_tm4_sm3_freq1;
	} else if (strcmp(name, "sdc_tm4_sm4_freq0") == 0) {
		*data = g_mmc_config->sdc_tm4_sm4_freq0;
	} else if (strcmp(name, "sdc_tm4_sm4_freq1") == 0) {
		*data = g_mmc_config->sdc_tm4_sm4_freq1;
	} else if (strcmp(name, "sdc_tm4_sm4_freq0_cmd") == 0) {
		*data = g_mmc_config->sdc_tm4_sm4_freq0_cmd;
	} else if (strcmp(name, "sdc_tm4_sm4_freq1_cmd") == 0) {
		*data = g_mmc_config->sdc_tm4_sm4_freq1_cmd;
	} else {
		sunxi_err(dev->dev, "Unknown MMC property: %s", name);
		return -EINVAL;
	}

	sunxi_debug(dev->dev, "Read MMC property %s: 0x%08x", name, *data);
	return 0;
}

/* Platform-specific operations for sun252iw1 */
static struct fastboot_info_platform_ops sun252iw1_fastboot_info_ops = {
	.parse_params = sun252iw1_fastboot_info_parse_params,
	.init = sun252iw1_fastboot_info_init,
	.cleanup = sun252iw1_fastboot_info_cleanup,
	.fastboot_mmc_property_read_u32 = sun252iw1_fastboot_mmc_property_read_u32,
};

/**
* fastboot_info_platform_get_ops - Get platform-specific operations for the current chip
* Return: Pointer to platform operations structure or NULL on failure
*/
struct fastboot_info_platform_ops *fastboot_info_platform_get_ops(void)
{
	return &sun252iw1_fastboot_info_ops;
}