/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
#include <linux/module.h>
#include <linux/version.h>
#include <linux/init.h>
#include <linux/kernel.h>
#include <linux/of.h>
#include <linux/sysfs.h>
#include <linux/kobject.h>
#include <linux/slab.h>
#include <linux/device.h>
#include <linux/kdev_t.h>
#include <linux/fs.h>

/* Platform-specific dram parameter mapping
 * Different Allwinner SoCs have different dram_para layout:
 *
 * sun50iw15p1:
 *   - dram_para00: DDR clock (MHz)
 *   - dram_para01: DDR type (2=DDR2, 3=DDR3, etc.)
 *   - dram_para07: bus width encoding (0=32bit, 1=16bit)
 *
 * sun252iw1p1:
 *   - dram_para00: DDR clock (MHz)
 *   - dram_para01: DDR type (2=DDR2, 3=DDR3, etc.)
 *   - dram_para04: bus width encoding (2=16bit, 3=32bit)
 */

enum sunxi_platform_type {
	PLATFORM_UNKNOWN = 0,
	PLATFORM_SUN50IW15P1,
	PLATFORM_SUN252IW1P1,
};

struct dram_param_mapping {
	enum sunxi_platform_type platform;
	const char *compatible;
	int width_para_index;    /* which dram_para index for bus width */
	u32 width_16bit_code;    /* encoding value for 16-bit */
	u32 width_32bit_code;    /* encoding value for 32-bit */
	u32 width_mask;          /* mask to apply before comparison */
};

/* Platform detection and parameter mapping table */
static const struct dram_param_mapping platform_table[] = {
	{
		.platform = PLATFORM_SUN50IW15P1,
		.compatible = "allwinner,sun50iw15p1",
		.width_para_index = 7,   /* dram_para07: 0=32bit, 1=16bit */
		.width_16bit_code = 1,
		.width_32bit_code = 0,
		.width_mask = 0x0F,
	},
	{
		.platform = PLATFORM_SUN252IW1P1,
		.compatible = "allwinner,sun252iw1p1",
		.width_para_index = 4,   /* dram_para04: 2=16bit, 3=32bit */
		.width_16bit_code = 2,
		.width_32bit_code = 3,
		.width_mask = 0x07,
	},
	{ /* sentinel */ }
};

static u32 dram_clk;
static u32 dram_type;
static u32 dram_width;
static u32 dram_bandwidth;
static u32 dram_size_mb;
static char dram_clk_str[11];
static char dram_type_str[11];
static char dram_width_str[5];
static char dram_bandwidth_str[11];
static char dram_size_str[11];

static enum sunxi_platform_type current_platform = PLATFORM_UNKNOWN;
static const struct dram_param_mapping *current_mapping;

static struct device *dram_info_device;
static struct class *dram_info_class;
static dev_t dram_dev;

static ssize_t dram_clk_show(struct device *dev, struct device_attribute *attr,
								 char *buf)
{
	return sprintf(buf, "%s MHz\n", dram_clk_str);
}

static struct device_attribute dev_attr_dram_clk = __ATTR(dram_clk, 0444, dram_clk_show, NULL);

static ssize_t dram_type_show(struct device *dev, struct device_attribute *attr,
								  char *buf)
{
	return sprintf(buf, "%s\n", dram_type_str);
}

static struct device_attribute dev_attr_dram_type = __ATTR(dram_type, 0444, dram_type_show, NULL);

static ssize_t dram_width_show(struct device *dev, struct device_attribute *attr,
								   char *buf)
{
	return sprintf(buf, "%s bit\n", dram_width_str);
}

static struct device_attribute dev_attr_dram_width =
	__ATTR(dram_width, 0444, dram_width_show, NULL);

static ssize_t dram_bandwidth_show(struct device *dev, struct device_attribute *attr,
								   char *buf)
{
	return sprintf(buf, "%s MB\n", dram_bandwidth_str);
}

static struct device_attribute dev_attr_dram_bandwidth =
	__ATTR(dram_bandwidth, 0444, dram_bandwidth_show, NULL);

static ssize_t dram_size_show(struct device *dev, struct device_attribute *attr,
				       char *buf)
{
	return sprintf(buf, "%s MB\n", dram_size_str);
}

static struct device_attribute dev_attr_dram_size =
	__ATTR(dram_size, 0444, dram_size_show, NULL);

/* Add platform info attribute for debugging */
static ssize_t dram_platform_show(struct device *dev,
			  struct device_attribute *attr, char *buf)
{
	const char *platform_name = "unknown";

	switch (current_platform) {
	case PLATFORM_SUN50IW15P1:
		platform_name = "sun50iw15p1";
		break;
	case PLATFORM_SUN252IW1P1:
		platform_name = "sun252iw1p1";
		break;
	default:
		break;
	}

	return sprintf(buf, "%s\n", platform_name);
}

static struct device_attribute dev_attr_dram_platform =
	__ATTR(dram_platform, 0444, dram_platform_show, NULL);

/* Detect platform by matching compatible string from device tree root */
static int detect_platform(void)
{
	struct device_node *root;
	const char *compatible;
	int i, ret;

	root = of_find_node_by_path("/");
	if (!root) {
		pr_err("Failed to find device tree root\n");
		return -ENODEV;
	}

	ret = of_property_read_string(root, "compatible", &compatible);
	if (ret) {
		pr_err("Failed to read compatible string: %d\n", ret);
		of_node_put(root);
		return ret;
	}

	pr_info("Board compatible: %s\n", compatible);

	/* Match against known platforms using of_machine_is_compatible */
	for (i = 0; platform_table[i].compatible; i++) {
		if (of_machine_is_compatible(platform_table[i].compatible)) {
			current_platform = platform_table[i].platform;
			current_mapping = &platform_table[i];
			pr_info("Detected platform: %s (using dram_para%02d for width)\n",
				platform_table[i].compatible,
				platform_table[i].width_para_index);
			of_node_put(root);
			return 0;
		}
	}

	/* Fallback: try substring match for less precise matching */
	for (i = 0; platform_table[i].compatible; i++) {
		const char *compat_prefix = platform_table[i].compatible;

		/* Extract chip name prefix (e.g., "sun252iw1" from "allwinner,sun252iw1p1") */
		const char *chip_start = strchr(compat_prefix, ',');

		if (chip_start) {
			chip_start++; /* skip comma */
			/* Check if compatible string contains the chip prefix */
			if (strstr(compatible, chip_start)) {
				current_platform = platform_table[i].platform;
				current_mapping = &platform_table[i];
				pr_info("Fallback detected platform by substring: %s\n",
					platform_table[i].compatible);
				of_node_put(root);
				return 0;
			}
		}
	}

	pr_warn("Unknown platform compatible: %s, using default mapping\n", compatible);
	of_node_put(root);

	/* Use sun252iw1p1 as default for new platforms */
	current_mapping = &platform_table[2]; /* sun252iw1p1 entry */
	current_platform = PLATFORM_SUN252IW1P1;

	return 0;
}

/* Get bus width from dram_para based on platform-specific encoding */
static u32 parse_dram_width(u32 raw_value)
{
	u32 masked = raw_value & current_mapping->width_mask;

	if (masked == current_mapping->width_16bit_code)
		return 16;
	else if (masked == current_mapping->width_32bit_code)
		return 32;
	else
		return 0xffff; /* unknown/invalid */
}

static int dram_info_probe(void)
{
	struct device_node *dram_node;
	int len;
	const __be32 *val;
	char para_name[16];
	int width_para_idx;

	dram_node = of_find_node_by_path("/dram");
	if (!dram_node) {
		pr_err("Failed to find dram node\n");
		return -ENODEV;
	}

	/* dram_para00: DDR clock frequency (MHz) - common across platforms */
	val = of_get_property(dram_node, "dram_para00", &len);
	if (!val) {
		pr_err("Failed to read dram_para00\n");
		of_node_put(dram_node);
		return -EINVAL;
	}
	dram_clk = be32_to_cpup(val);
	sprintf(dram_clk_str, "%d", dram_clk);

	/* dram_para01: DDR type - common across platforms */
	val = of_get_property(dram_node, "dram_para01", &len);
	if (!val) {
		pr_err("Failed to read dram_para01\n");
		of_node_put(dram_node);
		return -EINVAL;
	}
	dram_type = be32_to_cpup(val);
	switch (dram_type) {
	case 2:
		strcpy(dram_type_str, "DDR2");
		break;
	case 3:
		strcpy(dram_type_str, "DDR3");
		break;
	case 4:
		strcpy(dram_type_str, "DDR4");
		break;
	case 5:
		strcpy(dram_type_str, "DDR5");
		break;
	case 6:
		strcpy(dram_type_str, "LPDDR2");
		break;
	case 7:
		strcpy(dram_type_str, "LPDDR3");
		break;
	case 8:
		strcpy(dram_type_str, "LPDDR4");
		break;
	case 9:
		strcpy(dram_type_str, "LPDDR5");
		break;
	default:
		sprintf(dram_type_str, "TYPE%d", dram_type);
		break;
	}

	/* Bus width: platform-specific parameter index */
	width_para_idx = current_mapping->width_para_index;
	snprintf(para_name, sizeof(para_name), "dram_para%02d", width_para_idx);

	val = of_get_property(dram_node, para_name, &len);
	if (!val) {
		pr_err("Failed to read %s\n", para_name);
		of_node_put(dram_node);
		return -EINVAL;
	}

	dram_width = parse_dram_width(be32_to_cpup(val));
	sprintf(dram_width_str, "%d", dram_width);

	/* Calculate bandwidth: clock(MHz) * 2(DDR) * width(bit) / 8 */
	dram_bandwidth = dram_clk * dram_width * 2 / 8;
	sprintf(dram_bandwidth_str, "%d", dram_bandwidth);

	of_node_put(dram_node);

	/* Read DDR physical size from /memory node reg property */
	{
		struct device_node *mem_node;
		const __be32 *reg_val;
		int reg_len;

		mem_node = of_find_node_by_path("/memory");
		if (!mem_node)
			mem_node = of_find_node_by_name(NULL, "memory");
		if (mem_node) {
			reg_val = of_get_property(mem_node, "reg", &reg_len);
			if (reg_val && reg_len >= 16) {
				/* reg: address(8B for #addr-cells=2) + size(8B for #size-cells=2) */
				u64 size = ((u64)be32_to_cpup(reg_val + 2) << 32) |
					   be32_to_cpup(reg_val + 3);
				dram_size_mb = div_u64(size, 1024 * 1024);
			} else if (reg_val && reg_len >= 8) {
				/* reg: address(4B for #addr-cells=1) + size(4B for #size-cells=1) */
				u32 size_hi = be32_to_cpup(reg_val + 0);
				u32 size_lo = be32_to_cpup(reg_val + 1);
				u64 size = ((u64)size_hi << 32) | size_lo;
				dram_size_mb = div_u64(size, 1024 * 1024);
			}
			of_node_put(mem_node);
		}
	}
	sprintf(dram_size_str, "%d", dram_size_mb);

	pr_info("DRAM: %s %dMHz %dbit bandwidth=%dMB/s size=%dMB\n",
		dram_type_str, dram_clk, dram_width, dram_bandwidth, dram_size_mb);

	return 0;
}

/*
 * Initialize the dram info module
 * Returns 0 on success, negative error code on failure
 */
static int __init sunxi_dram_info_init(void)
{
	int ret = 0;

	/* Detect platform first */
	ret = detect_platform();
	if (ret) {
		pr_err("Failed to detect platform\n");
		return ret;
	}

	ret = alloc_chrdev_region(&dram_dev, 0, 1, "dram_info");
	if (ret < 0) {
		pr_err("Failed to allocate chrdev region\n");
		goto err_out;
	}

#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 4, 0)
	dram_info_class = class_create("dram");
#else
	dram_info_class = class_create(THIS_MODULE, "dram");
#endif
	if (IS_ERR(dram_info_class)) {
		ret = PTR_ERR(dram_info_class);
		pr_err("Failed to create class\n");
		goto err_unregister_chrdev;
	}

	dram_info_device = device_create(dram_info_class, NULL, dram_dev, NULL, "dram_info");
	if (IS_ERR(dram_info_device)) {
		ret = PTR_ERR(dram_info_device);
		pr_err("Failed to create the device\n");
		goto err_destroy_class;
	}

	ret = dram_info_probe();
	if (ret) {
		pr_err("Failed to probe dram info\n");
		goto err_destroy_device;
	}

	/* Create device files sequentially with individual error checking */
	ret = device_create_file(dram_info_device, &dev_attr_dram_clk);
	if (ret) {
		pr_err("Failed to create dram_clk device file\n");
		goto err_remove_files;
	}

	ret = device_create_file(dram_info_device, &dev_attr_dram_type);
	if (ret) {
		pr_err("Failed to create dram_type device file\n");
		goto err_remove_files;
	}

	ret = device_create_file(dram_info_device, &dev_attr_dram_width);
	if (ret) {
		pr_err("Failed to create dram_width device file\n");
		goto err_remove_files;
	}

	ret = device_create_file(dram_info_device, &dev_attr_dram_bandwidth);
	if (ret) {
		pr_err("Failed to create dram_bandwidth device file\n");
		goto err_remove_files;
	}

	ret = device_create_file(dram_info_device, &dev_attr_dram_size);
	if (ret) {
		pr_err("Failed to create dram_size device file\n");
		goto err_remove_files;
	}

	ret = device_create_file(dram_info_device, &dev_attr_dram_platform);
	if (ret) {
		pr_err("Failed to create dram_platform device file\n");
		goto err_remove_files;
	}

	pr_info("sunxi_dram_info module loaded\n");
	return 0;

err_remove_files:
	/* Remove files in reverse creation order to maintain consistency */
	device_remove_file(dram_info_device, &dev_attr_dram_platform);
	device_remove_file(dram_info_device, &dev_attr_dram_size);
	device_remove_file(dram_info_device, &dev_attr_dram_bandwidth);
	device_remove_file(dram_info_device, &dev_attr_dram_width);
	device_remove_file(dram_info_device, &dev_attr_dram_type);
	device_remove_file(dram_info_device, &dev_attr_dram_clk);
err_destroy_device:
	device_destroy(dram_info_class, dram_dev);
err_destroy_class:
	class_destroy(dram_info_class);
err_unregister_chrdev:
	unregister_chrdev_region(dram_dev, 1);
err_out:
	return ret;
}

/*
 * Cleanup the dram info module
 */
static void __exit sunxi_dram_info_exit(void)
{
	device_remove_file(dram_info_device, &dev_attr_dram_clk);
	device_remove_file(dram_info_device, &dev_attr_dram_type);
	device_remove_file(dram_info_device, &dev_attr_dram_width);
	device_remove_file(dram_info_device, &dev_attr_dram_bandwidth);
	device_remove_file(dram_info_device, &dev_attr_dram_platform);
	device_destroy(dram_info_class, dram_dev);
	class_destroy(dram_info_class);
	unregister_chrdev_region(dram_dev, 1);
	pr_info("sunxi_dram_info module unloaded\n");
}

module_init(sunxi_dram_info_init);
module_exit(sunxi_dram_info_exit);

MODULE_LICENSE("GPL");
MODULE_AUTHOR("xue fan");
MODULE_DESCRIPTION("Sunxi dram information driver");
MODULE_VERSION("2.0.0");
