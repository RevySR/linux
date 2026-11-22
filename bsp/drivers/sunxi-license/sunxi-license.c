// SPDX-License-Identifier: GPL-2.0
/*
 * Copyright (C) 2024 Allwinner Technology Co., Ltd.
 *
 * Author: <author@example.com>
 *
 * sunxi-license driver - License check and secure algorithm driver for Allwinner platforms
 */

#define pr_fmt(fmt) "sunxi-license: " fmt

#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/io.h>
#include <linux/miscdevice.h>
#include <linux/fs.h>
#include <linux/uaccess.h>
#include <linux/slab.h>
#include <asm/sbi.h>
#include <sunxi-sbi.h>
#include "sunxi-license.h"

//#define LIC_DEBUG
//#define LICENSE_DBG(fmt, arg...)	pr_err(fmt, ##arg)
#define LICENSE_DBG(fmt, arg...)	pr_debug(fmt, ##arg)
#define LICENSE_ERR(fmt, arg...)	pr_err(fmt, ##arg)

/* Threshold for using direct register passing vs shared memory */
#define ALGO_DIRECT_DATA_MAX	32

#if defined(LIC_DEBUG)
static void print_hex_16(const char *title, const unsigned char *data, size_t len)
{
    char buf[128];
    int pos = 0;
    size_t i;

    if (title) {
        LICENSE_DBG("%s len=%d\n", title, (int)len);
    }

    for (i = 0; i < len; i++) {
        pos += scnprintf(buf + pos, sizeof(buf) - pos, "0x%02x, ", data[i]);
        if ((i + 1) % 16 == 0) {
            LICENSE_DBG("%s", buf);
            pos = 0;
        }
    }

    if (pos > 0) {
        LICENSE_DBG("%s", buf);
    }
}
#else
#define print_hex_16(title, data, len) do { } while(0)
#endif

EXPORT_SYMBOL(sbi_license_check);
int sbi_license_check(unsigned char *key, uint32_t key_len) {
	struct sbiret ret;
	void *key_buf = NULL;
	phys_addr_t key_phys = 0;
	int err = 0;

	/* Allocate kernel buffer and copy key from input */
	if (key_len > 0 && key) {
		key_buf = kmalloc(key_len, GFP_KERNEL);
		if (!key_buf) {
			LICENSE_ERR("Failed to allocate key buffer\n");
			return -ENOMEM;
		}
		unsigned char *dst = (unsigned char *)key_buf;
		unsigned char *src = (unsigned char *)key;
		for (int i = 0; i < key_len; i++) {
			dst[i] = src[i];
		}
		key_phys = virt_to_phys(key_buf);
	}

	/* Call SBI ecall with key physical address */
	ret = sbi_ecall(SBI_EXT_SUNXI, SBI_EXT_SUNXI_LICENSE_CHECK,
			SUNXI_LICENSE_CHECK, key_phys, key_len, 0, 0, 0);
	if (ret.error) {
		LICENSE_ERR("SBI license check failed: %d\n", (int)ret.error);
		err = sbi_err_map_linux_errno(ret.error);
		goto out_free;
	}

	err = ret.value;
out_free:
	kfree(key_buf);
	return err;
}

/**
 * sbi_call_license_check - Call SBI to perform license check
 * @key: License key buffer pointer (user space address)
 * @key_len: Length of license key in bytes
 *
 * Return: 0 on success, negative error code on failure
 */
static int sbi_call_license_check(unsigned long key, uint32_t key_len)
{
	struct sbiret ret;
	void *key_buf = NULL;
	phys_addr_t key_phys = 0;
	int err = 0;

	/* Allocate kernel buffer and copy key from user space */
	if (key_len > 0 && key != 0) {
		key_buf = kmalloc(key_len, GFP_KERNEL);
		if (!key_buf) {
			LICENSE_ERR("Failed to allocate key buffer\n");
			return -ENOMEM;
		}
		if (copy_from_user(key_buf, (void __user *)key, key_len)) {
			LICENSE_ERR("Failed to copy key from user space\n");
			err = -EFAULT;
			goto out_free;
		}
		print_hex_16("key", key_buf, key_len);
		key_phys = virt_to_phys(key_buf);
	}

	/* Call SBI ecall with key physical address */
	ret = sbi_ecall(SBI_EXT_SUNXI, SBI_EXT_SUNXI_LICENSE_CHECK,
			SUNXI_LICENSE_CHECK, key_phys, key_len, 0, 0, 0);
	if (ret.error) {
		LICENSE_ERR("SBI license check failed: %d\n", (int)ret.error);
		err = sbi_err_map_linux_errno(ret.error);
		goto out_free;
	}

	err = ret.value;
out_free:
	kfree(key_buf);
	return err;
}

/**
 * sbi_call_license_get_status - Call SBI to get license status
 *
 * Return: positive status value on success, negative error code on failure
 */
static int sbi_call_license_get_status(void)
{
	struct sbiret ret;

	ret = sbi_ecall(SBI_EXT_SUNXI, SBI_EXT_SUNXI_LICENSE_CHECK,
			SUNXI_LICENSE_GET_STATUS, 0, 0, 0, 0, 0);
	if (ret.error) {
		LICENSE_ERR("SBI license get status failed: %d\n", (int)ret.error);
		return sbi_err_map_linux_errno(ret.error);
	}

	return ret.value;
}

EXPORT_SYMBOL(sbi_algo_exec);
int sbi_algo_exec(uint32_t algo_id, void *input, uint32_t in_len,
	void *output, uint32_t *out_len, uint32_t flags) {
	LICENSE_DBG("sbi_algo_exec %d %d", in_len, *out_len);

	struct sbiret ret;
	void *input_buf = NULL;
	void *output_buf = NULL;
	uint32_t *output_len_ptr = NULL;
	phys_addr_t input_phys = 0;
	phys_addr_t output_phys = 0;
	phys_addr_t output_len_phys = 0;
	uint32_t output_len = *out_len;
	int err = 0;

	/* Allocate kernel buffers and copy from input */
	if (in_len > 0) {
		input_buf = kmalloc(in_len, GFP_KERNEL);
		if (!input_buf) {
			LICENSE_ERR("Failed to allocate input buffer\n");
			return -ENOMEM;
		}
		unsigned char *dst = (unsigned char *)input_buf;
		unsigned char *src = (unsigned char *)input;
		for(int i=0; i<in_len; i++) {
			dst[i] = src[i];
		}
		input_phys = virt_to_phys(input_buf);
	}

	if (output_len > 0) {
		output_buf = kmalloc(output_len, GFP_KERNEL);
		if (!output_buf) {
			LICENSE_ERR("Failed to allocate output buffer\n");
			err = -ENOMEM;
			goto out_free;
		}
		output_phys = virt_to_phys(output_buf);
	}

	/* Allocate a separate buffer for output_len, must pass physical address to SBI */
	output_len_ptr = kmalloc(sizeof(uint32_t), GFP_KERNEL);
	if (!output_len_ptr) {
		LICENSE_ERR("Failed to allocate output_len buffer\n");
		err = -ENOMEM;
		goto out_free;
	}
	*output_len_ptr = output_len;
	output_len_phys = virt_to_phys(output_len_ptr);

	/* Call SBI ecall */
	ret = sbi_ecall(SBI_EXT_SUNXI, SBI_EXT_SUNXI_SECURE_ALGO,
			SUNXI_SECURE_ALGO_EXEC, algo_id,
			input_phys, in_len,
			output_phys, output_len_phys);
	if (ret.error) {
		LICENSE_ERR("SBI secure algo exec failed: %d\n", (int)ret.error);
		err = sbi_err_map_linux_errno(ret.error);

		unsigned char *dst = (unsigned char *)output;
		for(int i=0; i<*out_len; i++) {
			dst[i] = 0;
		}
		*out_len = 0;
		goto out_free;
	}

	/* Copy output to caller */
	output_len = *output_len_ptr;
	if (output_buf && output_len > 0 && output_len <= *out_len) {
		unsigned char *dst = (unsigned char *)output;
		unsigned char *src = (unsigned char *)output_buf;
		for(int i=0; i<output_len; i++) {
			dst[i] = src[i];
		}
		*out_len = output_len;
	}

	if (output_buf) {
		print_hex_16("out", (unsigned char *)output_buf, output_len);
	}

	err = 0;
out_free:
	kfree(input_buf);
	kfree(output_buf);
	kfree(output_len_ptr);
	return err;
}

/**
 * sbi_call_secure_algo_exec - Call SBI to execute secure algorithm
 * @args: Algorithm execution arguments
 *
 * This function uses hybrid mode:
 * - For small data (<= ALGO_DIRECT_DATA_MAX), pass data directly via registers
 * - For large data, pass physical address of kernel buffer
 *
 * Return: 0 on success, negative error code on failure
 */
static int sbi_call_secure_algo_exec(struct sunxi_algo_exec_args *args)
{
	struct sbiret ret;
	void *input_buf = NULL;
	void *output_buf = NULL;
	uint32_t *output_len_ptr = NULL;
	phys_addr_t input_phys = 0;
	phys_addr_t output_phys = 0;
	phys_addr_t output_len_phys = 0;
	uint32_t output_len = args->output_len;
	int err = 0;

	/* Allocate kernel buffers and copy from userspace */
	if (args->input_len > 0) {
		input_buf = kmalloc(args->input_len, GFP_KERNEL);
		if (!input_buf) {
			LICENSE_ERR("Failed to allocate input buffer\n");
			return -ENOMEM;
		}
		if (copy_from_user(input_buf, (void __user *)args->input_ptr,
				   args->input_len)) {
			err = -EFAULT;
			goto out_free;
		}
		input_phys = virt_to_phys(input_buf);
	}

	if (args->output_len > 0) {
		output_buf = kmalloc(args->output_len, GFP_KERNEL);
		if (!output_buf) {
			LICENSE_ERR("Failed to allocate output buffer\n");
			err = -ENOMEM;
			goto out_free;
		}
		output_phys = virt_to_phys(output_buf);
	}

	/* Allocate output_len buffer for SBI physical access */
	output_len_ptr = kmalloc(sizeof(*output_len_ptr), GFP_KERNEL);
	if (!output_len_ptr) {
		LICENSE_ERR("Failed to allocate output_len buffer\n");
		err = -ENOMEM;
		goto out_free;
	}
	*output_len_ptr = output_len;
	output_len_phys = virt_to_phys(output_len_ptr);

	LICENSE_DBG("algo_exec: algo_id=0x%x, input_len=%u, args->output_len=%u output_len=%u\n",
		    args->algo_id, args->input_len, args->output_len, output_len);


	/* Call SBI ecall */
	ret = sbi_ecall(SBI_EXT_SUNXI, SBI_EXT_SUNXI_SECURE_ALGO,
			SUNXI_SECURE_ALGO_EXEC, args->algo_id,
			input_phys, args->input_len,
			output_phys, (unsigned long)output_len_phys);
	if (ret.error) {
		LICENSE_ERR("SBI secure algo exec failed: %d\n", (int)ret.error);
		err = sbi_err_map_linux_errno(ret.error);


		copy_to_user((void __user *)args->output_ptr, output_buf,
				 args->output_len);
		args->output_len = 0;
		goto out_free;
	}

	/* Read output_len from SBI result */
	output_len = *output_len_ptr;

	/* Copy output to userspace */
	if (output_buf && output_len > 0 && output_len <= args->output_len) {
		if (copy_to_user((void __user *)args->output_ptr, output_buf,
				 output_len)) {
			err = -EFAULT;
			goto out_free;
		}
		args->output_len = output_len;
	}

	err = 0;
out_free:
	kfree(input_buf);
	kfree(output_buf);
	kfree(output_len_ptr);
	return err;
}

/**
 * sbi_call_secure_algo_query - Call SBI to query algorithm capability
 * @args: Query arguments
 *
 * Return: 0 on success, negative error code on failure
 */
static int sbi_call_secure_algo_query(struct sunxi_algo_info_args *args)
{
	struct sbiret ret;
	struct sunxi_algo_info info = {0};

	LICENSE_DBG("algo_query: algo_id=0x%x\n", args->algo_id);

	ret = sbi_ecall(SBI_EXT_SUNXI, SBI_EXT_SUNXI_SECURE_ALGO,
			SUNXI_SECURE_ALGO_QUERY, args->algo_id,
			(unsigned long)&info, 0, 0, 0);
	if (ret.error) {
		LICENSE_ERR("SBI secure algo query failed: %d\n", (int)ret.error);
		return sbi_err_map_linux_errno(ret.error);
	}

	/* Copy info to userspace args */
	args->max_input_len = info.max_input_len;
	args->max_output_len = info.max_output_len;
	args->flags = info.flags;

	return 0;
}

static int sunxi_license_open(struct inode *inode, struct file *file)
{
	LICENSE_DBG("device opened\n");
	return 0;
}

static int sunxi_license_release(struct inode *inode, struct file *file)
{
	LICENSE_DBG("device closed\n");
	return 0;
}

static long sunxi_license_ioctl(struct file *file, unsigned int cmd,
				 unsigned long arg)
{
	int ret;

	switch (cmd) {
	case SUNXI_LICENSE_IOC_CHECK: {
		struct sunxi_license_check_args args;
		if (copy_from_user(&args, (void __user *)arg, sizeof(args))) {
			ret = -EFAULT;
			break;
		}
		ret = sbi_call_license_check(args.key_ptr, args.key_len);
		LICENSE_DBG("license check: %d\n", ret);
		break;
	}
	case SUNXI_LICENSE_IOC_GET_STATUS:
		ret = sbi_call_license_get_status();
		LICENSE_DBG("license status: %d\n", ret);
		break;

	case SUNXI_LICENSE_IOC_ALGO_EXEC: {
		struct sunxi_algo_exec_args args;
		if (copy_from_user(&args, (void __user *)arg, sizeof(args))) {
			ret = -EFAULT;
			break;
		}
		ret = sbi_call_secure_algo_exec(&args);
		if (ret == 0) {
			if (copy_to_user((void __user *)arg, &args, sizeof(args)))
				ret = -EFAULT;
		}
		break;
	}

	case SUNXI_LICENSE_IOC_ALGO_QUERY: {
		struct sunxi_algo_info_args args;
		if (copy_from_user(&args, (void __user *)arg, sizeof(args))) {
			ret = -EFAULT;
			break;
		}
		ret = sbi_call_secure_algo_query(&args);
		if (ret == 0) {
			if (copy_to_user((void __user *)arg, &args, sizeof(args)))
				ret = -EFAULT;
		}
		break;
	}

	default:
		LICENSE_ERR("unknown ioctl cmd: 0x%x\n", cmd);
		ret = -ENOTTY;
		break;
	}

	return ret;
}

static const struct file_operations sunxi_license_fops = {
	.owner		= THIS_MODULE,
	.open		= sunxi_license_open,
	.release	= sunxi_license_release,
	.unlocked_ioctl	= sunxi_license_ioctl,
	.compat_ioctl	= sunxi_license_ioctl,
};

static struct miscdevice sunxi_license_miscdev = {
	.minor	= MISC_DYNAMIC_MINOR,
	.name	= "sunxi-license",
	.fops	= &sunxi_license_fops,
};

static int __init sunxi_license_init(void)
{
	int ret;

	ret = misc_register(&sunxi_license_miscdev);
	if (ret) {
	LICENSE_ERR("failed to register misc device: %d\n", ret);
		return ret;
	}

	LICENSE_DBG("driver initialized, device: /dev/%s\n",
		    sunxi_license_miscdev.name);

    //ret = sbi_call_license_check();
	//LICENSE_DBG("license check: %d\n", ret);

	return 0;
}

static void __exit sunxi_license_exit(void)
{
	misc_deregister(&sunxi_license_miscdev);
	LICENSE_DBG("driver exited\n");
}

module_init(sunxi_license_init);
module_exit(sunxi_license_exit);

MODULE_LICENSE("GPL v2");
MODULE_AUTHOR("Allwinner Technology Co., Ltd.");
MODULE_DESCRIPTION("sunxi license check and secure algorithm driver");
MODULE_VERSION("1.0.0");
