/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2026 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 *
 * Copyright (c) 2021-2028 Allwinnertech Co., Ltd.
 * This software is licensed under the terms of the GNU General Public
 * License version 2, as published by the Free Software Foundation, and
 * may be copied, distributed, and modified under those terms.
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 */

/* #define DEBUG */
#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/init.h>
#include <linux/fs.h>
#include <linux/cdev.h>
#include <linux/clk.h>
#include <linux/delay.h>
#include <linux/device.h>
#include <linux/fs.h>
#include <linux/gpio.h>
#include <linux/init.h>
#include <linux/interrupt.h>
#include <linux/kernel.h>
#include <linux/miscdevice.h>
#include <linux/module.h>
#include <linux/of_gpio.h>
#include <linux/pinctrl/consumer.h>
#include <linux/platform_device.h>
#include <linux/pwm.h>
#include <linux/slab.h>
#include <linux/uaccess.h>

#include <sunxi-log.h>
#include "meta_param.h"
#include "../flash_app.h"

#define DRV_NAME "meta_param"
#define DRV_VERSION "1.0.1"

#ifndef SECTOR_SIZE
#define SECTOR_SIZE (512)
#endif

static struct sunxi_meta_param_dev *meta_param_dev;

static int sunxi_meta_param_raw_part_write(loff_t to, size_t len, const uint8_t *buf)
{
	uint8_t *check_data = NULL;
	int ret = 0;

	check_data = kzalloc(len, GFP_KERNEL);
	if (!check_data) {
		sunxi_err(meta_param_dev->device, "failed to allocate memory for check_data\n");
		return -ENOMEM;
	}

	sunxi_debug(meta_param_dev->device, "write data size %zu, to %08llx\n", len, to * SECTOR_SIZE);

	ret = sunxi_rawpart_write(meta_param_dev->rawpart_name, to * SECTOR_SIZE, len, buf);
	if (ret) {
		sunxi_err(meta_param_dev->device, "failed to write data to raw partition\n");
		kfree(check_data);
		return ret;
	}

	ret = sunxi_rawpart_read(meta_param_dev->rawpart_name, to * SECTOR_SIZE, len, check_data);
	if (ret) {
		sunxi_err(meta_param_dev->device, "failed to read data from raw partition\n");
		kfree(check_data);
		return ret;
	}

	if (memcmp(buf, check_data, len) != 0) {
		sunxi_err(meta_param_dev->device, "meta-param: data mismatch: write and read data do not match\n");
		print_hex_dump(KERN_INFO, "orig dump  : ", DUMP_PREFIX_ADDRESS, 16, 1, buf, len, false);
		print_hex_dump(KERN_INFO, "check_data : ", DUMP_PREFIX_ADDRESS, 16, 1, check_data, len, false);
		kfree(check_data);
		return -EIO;
	}

	sunxi_debug(meta_param_dev->device, "data write and read verified successfully\n");

	kfree(check_data);

	return 0;
}

static struct sensor_info_t *get_sensor_info(uint32_t sensor_id)
{
	if (!meta_param_dev || !meta_param_dev->sensor_info) {
		sunxi_err(NULL, "meta_param_dev or sensor_info is NULL\n");
		return NULL;
	}
	return &meta_param_dev->sensor_info[sensor_id];
}

int sunxi_meta_param_save_isp_info(loff_t to, size_t len, const uint8_t *buf)
{
	int camera_index = -1;
	struct sensor_info_t *info = NULL;

	sunxi_debug(meta_param_dev->device, "sunxi_meta_param_save_isp_info to %lld, len %zu\n", to, len);

	/* Determine camera index */
	if (to == (ISP0_THRESHOLD_PARAM_OFFSET * SECTOR_SIZE))
		camera_index = 0;
	else if (to == (ISP1_THRESHOLD_PARAM_OFFSET * SECTOR_SIZE))
		camera_index = 1;
	else {
		sunxi_err(meta_param_dev->device, "invalid offset %lld\n", to);
		return -EINVAL;
	}

	/* Check if camera index is within valid range */
	if (camera_index >= meta_param_dev->sensor_count) {
		sunxi_err(meta_param_dev->device, "camera index %d out of range (max: %d)\n", camera_index,
			  meta_param_dev->sensor_count - 1);
		return -EINVAL;
	}

	/* Get current sensor info */
	info = get_sensor_info(camera_index);
	if (!info) {
		sunxi_err(meta_param_dev->device, "get_sensor_info failed\n");
		return -EINVAL;
	}

	/* Release old cached data */
	if (info->isp_cache.isp_data) {
		kfree(info->isp_cache.isp_data);
		info->isp_cache.isp_data = NULL;
		info->isp_cache.isp_len = 0;
	}

	/* Cache new ISP parameter data */
	info->isp_cache.isp_data = kmemdup(buf, len, GFP_KERNEL);
	if (!info->isp_cache.isp_data) {
		sunxi_err(meta_param_dev->device, "kmemdup for ISP cache data failed\n");
		return -ENOMEM;
	}

	/* Set cache information */
	info->isp_cache.isp_len = len;
	info->isp_cache.sensor_id = camera_index;

	sunxi_debug(meta_param_dev->device, "ISP info cached for camera %d, len %zu\n", camera_index, len);
	return 0;
}
EXPORT_SYMBOL_GPL(sunxi_meta_param_save_isp_info);

static int sunxi_meta_param_save_sensor_info(uint32_t sensor_id, size_t len, const uint8_t *buf)
{
	int ret = 0;
	struct sensor_info_t *info = NULL;

	sunxi_debug(meta_param_dev->device, "sunxi_meta_param_save_sensor_info sensor_id %d, len %zu\n", sensor_id,
		    len);

	/* Check if sensor_id is within valid range */
	if (sensor_id >= meta_param_dev->sensor_count) {
		sunxi_err(meta_param_dev->device, "invalid sensor_id %d, max allowed is %d\n", sensor_id,
			  meta_param_dev->sensor_count - 1);
		return -EINVAL;
	}

	/* Check data size */
	if (len > AW_ISP_PARAM_SENSOR_CONFIG_SECTOR_SIZE * SECTOR_SIZE) {
		sunxi_err(meta_param_dev->device, "data size %zu is more than given block %d\n", len,
			  AW_ISP_PARAM_SENSOR_CONFIG_SECTOR_SIZE * SECTOR_SIZE);
		return -EINVAL;
	}

	/* Get current sensor info */
	info = get_sensor_info(sensor_id);
	if (!info) {
		sunxi_err(meta_param_dev->device, "get_sensor_info failed\n");
		return -EINVAL;
	}

	/* Release old cached config data */
	if (info->isp_cache.config_data) {
		kfree(info->isp_cache.config_data);
		info->isp_cache.config_data = NULL;
		info->isp_cache.config_len = 0;
	}

	/* Cache new sensor config data */
	info->isp_cache.config_data = kmemdup(buf, len, GFP_KERNEL);
	if (!info->isp_cache.config_data) {
		sunxi_err(meta_param_dev->device, "kmemdup for sensor config data failed\n");
		return -ENOMEM;
	}

	/* Set cache information */
	info->isp_cache.config_len = len;
	info->isp_cache.sensor_id = sensor_id;

	if (info->isp_cache.config_data && info->isp_cache.isp_data) {
		uint8_t *data_buf = NULL;
		size_t data_size = AW_ISP_PARAM_SENSOR_ALL_SIZE * SECTOR_SIZE;

		data_buf = kzalloc(data_size, GFP_KERNEL);
		if (!data_buf) {
			sunxi_err(meta_param_dev->device, "failed to allocate data buffer\n");
			return -ENOMEM;
		}

		/* Sector 0 ~ Sector 7: config_data */
		memcpy(data_buf, info->isp_cache.config_data, info->isp_cache.config_len);
		/* Sector 7 ~ Sector 8: config_data */
		memcpy(data_buf + SECTOR_SIZE * AW_ISP_PARAM_SENSOR_CONFIG_SECTOR_SIZE, info->isp_cache.isp_data,
		       info->isp_cache.isp_len);

		sunxi_debug(meta_param_dev->device, "merged config_data(%zu) and isp_data(%zu), total len: %zu\n",
			    info->isp_cache.config_len, info->isp_cache.isp_len, data_size);

		ret = sunxi_meta_param_raw_part_write(info->sensor_config_sector, data_size, data_buf);
		kfree(data_buf);
	} else {
		sunxi_warn(meta_param_dev->device, "insufficient cached data for sensor%d, skip save info\n",
			   sensor_id);
	}

	return ret;
}

static int meta_param_open(struct inode *inode, struct file *file)
{
	return 0;
}

static int meta_param_close(struct inode *inode, struct file *file)
{
	return 0;
}

static long meta_param_drv_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
{
	void __user *argp = (void __user *)arg;
	int err = 0;

	switch (cmd) {
	case SENSOR_INFO_PARAM_WRITE: {
		struct isp_param_info op_param;
		uint8_t *isp_config = NULL;

		if (copy_from_user(&op_param, (struct isp_param_info *)argp, sizeof(op_param))) {
			sunxi_err(meta_param_dev->device, "copy_from_user failed\n");
			return -EFAULT;
		}

		if (!(void __user *)(uintptr_t)op_param.isp_config) {
			sunxi_err(meta_param_dev->device, "invalid isp_config pointer\n");
			return -EINVAL;
		}

		isp_config = kzalloc(op_param.len, GFP_KERNEL);
		if (IS_ERR(isp_config)) {
			sunxi_err(meta_param_dev->device, "kzalloc failed for isp_config\n");
			return PTR_ERR(isp_config);
		}

		if (copy_from_user(isp_config, (void __user *)(uintptr_t)op_param.isp_config, op_param.len)) {
			sunxi_err(meta_param_dev->device, "copy_from_user for isp_config failed\n");
			kfree(isp_config);
			return -EFAULT;
		}

		sunxi_meta_param_save_sensor_info(op_param.sensor_id, op_param.len, isp_config);

		kfree(isp_config);
		break;
	}
	default:
		sunxi_err(meta_param_dev->device, "unsupported command: 0x%x\n", cmd);
		err = -ENOTTY; /* Command not supported */
		break;
	}
	return err;
}

static struct file_operations meta_param_fops = {
	.owner = THIS_MODULE,
	.open = meta_param_open,
	.release = meta_param_close,
	.unlocked_ioctl = meta_param_drv_ioctl,
#if IS_ENABLED(CONFIG_COMPAT)
	.compat_ioctl = meta_param_drv_ioctl,
#endif
};

static struct miscdevice meta_param_miscdev = {
	.minor = MISC_DYNAMIC_MINOR,
	.name = "meta_param",
	.fops = &meta_param_fops,
};

static void meta_param_free_sensor_info(struct sensor_info_t *sensor_info, int sensor_count)
{
	int i;

	if (!sensor_info) {
		sunxi_debug(meta_param_dev->device, "sensor_info is NULL, nothing to free\n");
		return;
	}

	for (i = 0; i < sensor_count; i++) {
		if (sensor_info[i].isp_cache.isp_data) {
			kfree(sensor_info[i].isp_cache.isp_data);
			sensor_info[i].isp_cache.isp_data = NULL;
			sunxi_debug(meta_param_dev->device, "freed isp_cache data for sensor %d\n", i);
		}
		if (sensor_info[i].isp_cache.config_data) {
			kfree(sensor_info[i].isp_cache.config_data);
			sensor_info[i].isp_cache.config_data = NULL;
			sunxi_debug(meta_param_dev->device, "freed config_cache data for sensor %d\n", i);
		}
	}

	kfree(sensor_info);
	sunxi_debug(meta_param_dev->device, "freed sensor_info array with %d elements\n", sensor_count);
}

static int meta_param_probe(struct platform_device *pdev)
{
	int ret = 0;
	struct device_node *np = pdev->dev.of_node;
	int i;

	sunxi_info(&pdev->dev, "probe start\n");

	/* Initialize device structure */
	if (!meta_param_dev) {
		meta_param_dev = kzalloc(sizeof(struct sunxi_meta_param_dev), GFP_KERNEL);
		if (!meta_param_dev) {
			sunxi_err(&pdev->dev, "Failed to allocate device structure\n");
			return -ENOMEM;
		}
	}

	/* Assign device pointer to meta_param_dev */
	meta_param_dev->device = &pdev->dev;

	ret = of_property_read_u32(np, "sensor_count", &meta_param_dev->sensor_count);
	if (ret < 0) {
		sunxi_warn(&pdev->dev, "Failed to read sensor_count property, using default 1\n");
		meta_param_dev->sensor_count = 1;
	}

	sunxi_info(&pdev->dev, "sensor_count = %d\n", meta_param_dev->sensor_count);

	/* Allocate sensor_info array */
	meta_param_dev->sensor_info = kcalloc(meta_param_dev->sensor_count, sizeof(struct sensor_info_t), GFP_KERNEL);
	if (!meta_param_dev->sensor_info) {
		sunxi_err(&pdev->dev, "Memory allocation for sensor_info failed\n");
		ret = -ENOMEM;
		goto err_exit;
	}

	/* Initialize each sensor_info */
	for (i = 0; i < meta_param_dev->sensor_count; i++) {
		meta_param_dev->sensor_info[i].sensor_id = i;
		meta_param_dev->sensor_info[i].sensor_isp_sector = 0;
		meta_param_dev->sensor_info[i].sensor_config_sector = 0;
		meta_param_dev->sensor_info[i].isp_cache.isp_data = NULL;
		meta_param_dev->sensor_info[i].isp_cache.isp_len = 0;
		meta_param_dev->sensor_info[i].isp_cache.config_data = NULL;
		meta_param_dev->sensor_info[i].isp_cache.config_len = 0;
		meta_param_dev->sensor_info[i].isp_cache.sensor_id = i;
	}

	/* Read configuration for each sensor */
	for (i = 0; i < meta_param_dev->sensor_count; i++) {
		char sensor_prop[32];
		uint32_t sensor_sector[2];

		snprintf(sensor_prop, sizeof(sensor_prop), "sensor%d", i);

		ret = of_property_read_u32_array(np, sensor_prop, sensor_sector, 2);
		if (ret < 0) {
			sunxi_err(&pdev->dev, "Failed to read %s property\n", sensor_prop);
			goto err_sensor_info;
		}

		/*
		 * Set sensor configuration information
		 * Use macros defined in meta_param.h to allocate sector count
		 * +----------------------------------+
		 * |  Sensor Config (3.5K)            |
		 * +----------------------------------+  = 4K
		 * |  ISP    Config (0.5K)            |
		 * +----------------------------------+
		 */
		meta_param_dev->sensor_info[i].sensor_config_sector = sensor_sector[SECTOR_OFFSET];
		sunxi_info(&pdev->dev, "sensor%d config sector: offset=%d, size=%d\n", i,
			   meta_param_dev->sensor_info[i].sensor_config_sector, AW_ISP_PARAM_SENSOR_CONFIG_SECTOR_SIZE);

		meta_param_dev->sensor_info[i].sensor_isp_sector =
			sensor_sector[SECTOR_OFFSET] + AW_ISP_PARAM_SENSOR_CONFIG_SECTOR_SIZE;
		sunxi_info(&pdev->dev, "sensor%d ISP sector: offset=%d, size=%d\n", i,
			   meta_param_dev->sensor_info[i].sensor_isp_sector, AW_ISP_PARAM_SENSOR_ISP_SECTOR_SIZE);
	}

	ret = of_property_read_string(np, "partition_name", &meta_param_dev->rawpart_name);
	if (ret < 0) {
		sunxi_err(&pdev->dev, "Failed to read partition_name property\n");
		goto err_sensor_info;
	}

	/* register misc device */
	ret = misc_register(&meta_param_miscdev);
	if (0 != ret) {
		sunxi_err(&pdev->dev, "register misc device failed: %d\n", ret);
		goto err_sensor_info;
	}

	sunxi_info(&pdev->dev, "probe success\n");
	return 0;

/* Error handling labels */
err_sensor_info:
	if (meta_param_dev->sensor_info) {
		meta_param_free_sensor_info(meta_param_dev->sensor_info, meta_param_dev->sensor_count);
		meta_param_dev->sensor_info = NULL;
	}
err_exit:
	sunxi_err(&pdev->dev, "probe failed with error %d\n", ret);
	return ret;
}

static int meta_param_remove(struct platform_device *pdev)
{
	sunxi_debug(&pdev->dev, "meta_param_remove start\n");

	misc_deregister(&meta_param_miscdev);

	/* Release resources in sensor_info array */
	if (meta_param_dev->sensor_info) {
		meta_param_free_sensor_info(meta_param_dev->sensor_info, meta_param_dev->sensor_count);
		meta_param_dev->sensor_info = NULL;
	}

	/* Release device structure */
	if (meta_param_dev) {
		kfree(meta_param_dev);
		meta_param_dev = NULL;
		sunxi_debug(&pdev->dev, "freed device structure\n");
	}

	sunxi_debug(&pdev->dev, "meta_param_remove done\n");
	return 0;
}

static const struct of_device_id meta_param[] = {
	{ .compatible = "allwinner,meta-param" },
	{ /* Sentinel */ },
};

static struct platform_driver meta_param_driver = {
	.probe = meta_param_probe,
	.remove = meta_param_remove,
	.driver = {
		.name = DRV_NAME,
		.of_match_table = meta_param,
	},
};

static int __init meta_param_init(void)
{
	int ret = 0;

	sunxi_debug(NULL, "meta_param_init start\n");

	if (meta_param_dev) {
		/* Release resources in sensor_info array */
		if (meta_param_dev->sensor_info) {
			meta_param_free_sensor_info(meta_param_dev->sensor_info, meta_param_dev->sensor_count);
			meta_param_dev->sensor_info = NULL;
		}

		kfree(meta_param_dev);
		meta_param_dev = NULL;
	}

	meta_param_dev = kzalloc(sizeof(struct sunxi_meta_param_dev), GFP_KERNEL);
	if (!meta_param_dev) {
		sunxi_err(NULL, "kzalloc device structure failed\n");
		return -ENOMEM;
	}

	/* sensor_info array will be dynamically allocated in the probe function */
	meta_param_dev->sensor_info = NULL;

	ret = platform_driver_register(&meta_param_driver);
	if (ret < 0) {
		sunxi_err(NULL, "platform_driver_register failed, ret=%d\n", ret);
		kfree(meta_param_dev);
		meta_param_dev = NULL;
		return ret;
	}

	sunxi_info(NULL, "init success.\n");
	return ret;
}

static void __exit meta_param_exit(void)
{
	sunxi_debug(meta_param_dev->device, "meta_param_exit start\n");

	platform_driver_unregister(&meta_param_driver);

	/* Ensure all resources are released */
	if (meta_param_dev) {
		if (meta_param_dev->sensor_info) {
			meta_param_free_sensor_info(meta_param_dev->sensor_info, meta_param_dev->sensor_count);
			meta_param_dev->sensor_info = NULL;
		}

		kfree(meta_param_dev);
		meta_param_dev = NULL;
		sunxi_debug(meta_param_dev->device, "freed all resources\n");
	}

	sunxi_info(NULL, "exit.\n");
}

module_init(meta_param_init); /* Initialize the module */
module_exit(meta_param_exit); /* Cleanup the module */

MODULE_AUTHOR("zhangyuanjing<zhangyuanjing@allwinnertech.com>");
MODULE_DESCRIPTION("allwinner isp param driver");
MODULE_LICENSE("GPL");
MODULE_VERSION(DRV_VERSION);
