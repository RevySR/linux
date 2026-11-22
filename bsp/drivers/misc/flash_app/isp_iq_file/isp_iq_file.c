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
#include <linux/gpio.h>
#include <linux/init.h>
#include <linux/interrupt.h>
#include <linux/miscdevice.h>
#include <linux/module.h>
#include <linux/of_gpio.h>
#include <linux/pinctrl/consumer.h>
#include <linux/platform_device.h>
#include <linux/pwm.h>
#include <linux/slab.h>
#include <linux/uaccess.h>
#include <linux/vfs.h>
#include <linux/version.h>

#include <uapi/flash_app/uapi_isp_iq_file.h>

#include "../flash_app.h"

#define DRV_NAME "isp_iq_file"
#define DRV_VERSION "1.0.0"

#ifndef SECTOR_SIZE
#define SECTOR_SIZE (512)
#endif

#define SECTOR_OFFSET (0)
#define SECTOR_SIZE_INDEX (1)

struct sunxi_isp_iq_file_dev {
	struct device *device;

	const char *partition_name;
	uint32_t partition_size;
};

static struct sunxi_isp_iq_file_dev *isp_iq_file_dev;

static int _sunxi_isp_iq_file_raw_part_write(loff_t to, size_t len, const u_char *buf)
{
	u_char *check_data = NULL;
	int ret = 0;

	if (!isp_iq_file_dev || !isp_iq_file_dev->partition_name) {
		pr_err("iq-file: device structure or partition name is invalid\n");
		return -EINVAL;
	}

	if (!buf) {
		pr_err("iq-file: buffer is NULL\n");
		return -EINVAL;
	}

	if (len > isp_iq_file_dev->partition_size * SECTOR_SIZE) {
		pr_err("iq-file: requested size exceeds partition size\n");
		return -EINVAL;
	}

	check_data = kzalloc(len, GFP_KERNEL);
	if (!check_data) {
		pr_err("iq-file: failed to allocate memory for check_data\n");
		return -ENOMEM;
	}

	pr_debug("iq-file: write data size %zu, to %08llx\n", len, to * SECTOR_SIZE);
	pr_debug("iq-file: using partition %s\n", isp_iq_file_dev->partition_name);

	ret = sunxi_rawpart_write(isp_iq_file_dev->partition_name, to * SECTOR_SIZE, len, buf);
	if (ret) {
		pr_err("iq-file: failed to write data to raw partition: %d\n", ret);
		kfree(check_data);
		return ret;
	}

	ret = sunxi_rawpart_read(isp_iq_file_dev->partition_name, to * SECTOR_SIZE, len, check_data);
	if (ret) {
		pr_err("iq-file: failed to read data from raw partition\n");
		kfree(check_data);
		return ret;
	}

	if (memcmp(buf, check_data, len) != 0) {
		pr_err("iq-file: data mismatch: write and read data do not match\n");
		print_hex_dump(KERN_INFO, "orig dump  : ", DUMP_PREFIX_ADDRESS, 16, 1, buf, len, false);
		print_hex_dump(KERN_INFO, "check_data : ", DUMP_PREFIX_ADDRESS, 16, 1, check_data, len, false);
		kfree(check_data);
		return -EIO;
	}

	pr_debug("iq-file: data write and read verified successfully\n");

	kfree(check_data);

	return 0;
}

static int _sunxi_isp_iq_file_write(char *filename, loff_t *offset)
{
	struct file *source_file = NULL;
	ssize_t bytes_read = 0;
	ssize_t file_size = 0;
	char *kernel_buffer = NULL;
	int ret = 0;

	if (!filename || strlen(filename) == 0) {
		pr_err("iq-file: Invalid filename\n");
		return -EINVAL;
	}

	pr_debug("iq-file: Opening file: %s\n", filename);

	source_file = filp_open(filename, O_RDONLY, 0);
	if (IS_ERR(source_file)) {
		pr_err("iq-file: Failed to open file: %ld\n", PTR_ERR(source_file));
		ret = PTR_ERR(source_file);
		goto out;
	}
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
	mm_segment_t old_fs;

	old_fs = get_fs();
	set_fs(KERNEL_DS);
#endif

	file_size = vfs_llseek(source_file, 0, SEEK_END);
	if (file_size < 0) {
		pr_err("iq-file: Failed to get file size: %zd\n", file_size);
		ret = file_size;
		goto out_close;
	}

	if (vfs_llseek(source_file, 0, SEEK_SET) != 0) {
		pr_err("iq-file: Failed to reset file pointer\n");
		ret = -EIO;
		goto out_close;
	}

	pr_debug("iq-file: File size: %zd bytes\n", file_size);

	kernel_buffer = kmalloc(file_size, GFP_KERNEL);
	if (!kernel_buffer) {
		pr_err("iq-file: Failed to allocate memory for kernel buffer\n");
		ret = -ENOMEM;
		goto out_close;
	}

	pr_debug("iq-file: Reading the file content\n");

#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
	loff_t pos = 0;
	bytes_read = vfs_read(source_file, kernel_buffer, file_size, &pos);
#else
	bytes_read = kernel_read(source_file, kernel_buffer, file_size, 0);
#endif
	if (bytes_read < 0) {
		pr_err("iq-file: Failed to read file content: %zd\n", bytes_read);
		ret = bytes_read;
		goto out_free;
	}

	if (offset) {
		*offset = bytes_read;
	}

	pr_debug("iq-file: save file content, read %zd bytes\n", bytes_read);

	ret = _sunxi_isp_iq_file_raw_part_write(0x0, bytes_read, kernel_buffer);

out_free:
	kfree(kernel_buffer);
out_close:
	filp_close(source_file, NULL);
out:
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0)
	set_fs(old_fs);
#endif
	return ret;
}

static int isp_iq_file_open(struct inode *inode, struct file *file)
{
	return 0;
}

static int isp_iq_file_close(struct inode *inode, struct file *file)
{
	return 0;
}

static ssize_t isp_iq_file_write(struct file *file, const char __user *buf, size_t size, loff_t *offset)
{
	char *filename;
	int ret;
	loff_t file_offset = 0;

	if (size > PAGE_SIZE) {
		pr_err("iq-file: Requested size too large\n");
		return -EINVAL;
	}

	filename = kmalloc(size + 1, GFP_KERNEL);
	if (!filename) {
		pr_err("iq-file: Failed to allocate memory for filename\n");
		return -ENOMEM;
	}

	if (copy_from_user(filename, buf, size)) {
		pr_err("iq-file: Failed to copy filename from user space\n");
		kfree(filename);
		return -EFAULT;
	}
	filename[size] = '\0';
	if (size > 0 && filename[size - 1] == '\n') {
		filename[size - 1] = '\0';
	}

	pr_debug("iq-file: Writing file from path: %s\n", filename);
	ret = _sunxi_isp_iq_file_write(filename, &file_offset);

	kfree(filename);

	return ret < 0 ? ret : size;
}

static long isp_iq_file_drv_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
{
	void __user *argp = (void __user *)arg;
	int err = 0;

	switch (cmd) {
	case ISP_PARAM_WRITE_IQ_FILE: {
		struct isp_param_iq_file_write_info info;
		char *file_path = NULL;

		if (copy_from_user(&info, argp, sizeof(info))) {
			pr_err("Failed to copy data from user space\n");
			return -EFAULT;
		}
		if (!info.file_path) {
			pr_debug("file_path is NULL\n");
			return -EINVAL;
		}

		file_path = kmalloc(PAGE_SIZE, GFP_KERNEL);
		if (!file_path) {
			pr_err("Failed to allocate memory for file path\n");
			return -ENOMEM;
		}

		if (copy_from_user(file_path, info.file_path, PAGE_SIZE - 1)) {
			pr_err("Failed to copy file path from user space\n");
			err = -EFAULT;
			goto free_path;
		}
		file_path[PAGE_SIZE - 1] = '\0';

		pr_debug("Received file path: %s\n", file_path);
		err = _sunxi_isp_iq_file_write(file_path, &info.offset);

	free_path:
		kfree(file_path);
		return err;
	}
	default:
		err = -ENOTTY;
		break;
	}
	return err;
}

static struct file_operations isp_iq_file_fops = {
	.owner = THIS_MODULE,
	.open = isp_iq_file_open,
	.release = isp_iq_file_close,
	.write = isp_iq_file_write,
	.unlocked_ioctl = isp_iq_file_drv_ioctl,
#if IS_ENABLED(CONFIG_COMPAT)
	.compat_ioctl = isp_iq_file_drv_ioctl,
#endif
};

static struct miscdevice isp_iq_file_miscdev = {
	.minor = MISC_DYNAMIC_MINOR,
	.name = "isp_iq_file",
	.fops = &isp_iq_file_fops,
};

static int isp_iq_file_probe(struct platform_device *pdev)
{
	int ret = 0;
	struct device_node *np = pdev->dev.of_node;

	if (!isp_iq_file_dev) {
		pr_err("isp_iq_file: device structure is NULL\n");
		return -ENODEV;
	}

	isp_iq_file_dev->device = &pdev->dev;

	ret = of_property_read_u32(np, "partition_size", &isp_iq_file_dev->partition_size);
	if (ret < 0) {
		pr_warn("isp_iq_file: Failed to read partition_size property, using default 1\n");
		isp_iq_file_dev->partition_size = 1;
	}

	ret = of_property_read_string(np, "partition_name", &isp_iq_file_dev->partition_name);
	if (ret < 0) {
		pr_err("isp_iq_file: Failed to read partition_name property\n");
		return ret;
	}

	/* register misc device */
	ret = misc_register(&isp_iq_file_miscdev);
	if (0 != ret) {
		pr_err("isp_iq_file: register device failed!\n");
		return ret;
	}

	return 0;
}

static int isp_iq_file_remove(struct platform_device *pdev)
{
	misc_deregister(&isp_iq_file_miscdev);
	return 0;
}

static const struct of_device_id isp_iq_file[] = {
	{ .compatible = "allwinner,isp-iq-file" },
	{ /* Sentinel */ },
};

static struct platform_driver isp_iq_file_driver = {
	.probe = isp_iq_file_probe,
	.remove = isp_iq_file_remove,
	.driver = {
		.name = DRV_NAME,
		.of_match_table = isp_iq_file,
	},
};

static int __init isp_iq_file_init(void)
{
	int ret = 0;

	if (isp_iq_file_dev) {
		pr_warn("isp_iq_file: device structure already exists, freeing\n");
		kfree(isp_iq_file_dev);
		isp_iq_file_dev = NULL;
	}

	isp_iq_file_dev = kzalloc(sizeof(struct sunxi_isp_iq_file_dev), GFP_KERNEL);
	if (!isp_iq_file_dev) {
		pr_err("isp_iq_file: failed to allocate device structure\n");
		return -ENOMEM;
	}

	ret = platform_driver_register(&isp_iq_file_driver);
	if (ret < 0) {
		pr_err("isp_iq_file: failed to register platform driver\n");
		kfree(isp_iq_file_dev);
		isp_iq_file_dev = NULL;
		return ret;
	}

	pr_info("isp_iq_file: init success.\n");
	return ret;
}

static void __exit isp_iq_file_exit(void)
{
	platform_driver_unregister(&isp_iq_file_driver);
	kfree(isp_iq_file_dev);
	return;
}

module_init(isp_iq_file_init); /* Initialize the module */
module_exit(isp_iq_file_exit); /* Cleanup the module */

MODULE_AUTHOR("zhangyuanjing<zhangyuanjing@allwinnertech.com>");
MODULE_DESCRIPTION("allwinner isp param IQ file driver");
MODULE_LICENSE("GPL");
MODULE_VERSION(DRV_VERSION);
