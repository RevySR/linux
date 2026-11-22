/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner Sunxi HDCP Key Management Platform Driver
 *
 * This driver provides independent platform driver for HDCP key management
 * functionality, supporting HDCP 1.4/2.2/2.3 key Encrypt, Decrypt & install
 * through SBI calls on RISC-V architecture.
 */

#define SUNXI_MODNAME "hdcpkey"
#include <sunxi-log.h>
#include <linux/module.h>
#include <linux/platform_device.h>
#include <linux/fs.h>
#include <linux/uaccess.h>
#include <linux/slab.h>
#include <linux/io.h>
#include <linux/of.h>
#include <linux/of_address.h>
#include <linux/err.h>
#include <linux/printk.h>
#include <linux/kernel.h>
#include <linux/device.h>
#include <linux/vmalloc.h>
#include <asm/sbi.h>
#include <linux/version.h>
#include <linux/miscdevice.h>
#include <linux/sysfs.h>
#include <linux/string.h>
#include <sunxi-sbi.h>
#include "hdcpkey.h"

/* Global instances */
static atomic_t sunxi_hdcpkey_dev_opened;

/* Platform device for automatic registration without device tree */
static struct platform_device *sunxi_hdcpkey_pdev;

static void sunxi_hdcp_key_dump(unsigned char *data, uint32_t len)
{
#ifdef DEBUG
	uint32_t i;

	if (!data || len == 0) {
		pr_debug(NULL, "HDCP key data: (null or empty)\n");
		return;
	}

	pr_debug(NULL, "HDCP key data (%u bytes):\n", len);
	for (i = 0; i < len; i++) {
		if (i % 16 == 0)
			pr_debug("%04x: ", i);

		pr_debug("%02x ", data[i]);

		if ((i + 1) % 16 == 0 || i == len - 1) {
			pr_debug("\n");
		}
	}
#endif
}

static int sunxi_hdcpkey_encrypt_validate_params(struct device *dev, struct sunxi_hdcpkey_usr_arg *params)
{
	if (!params->inbuf || !params->outbuf) {
		sunxi_err(dev, "Failed to encrypt hdcpkey, input params are NULL\n");
		return -EINVAL;
	}

	if (!params->insize || !params->outsize) {
		sunxi_err(dev, "Failed to encrypt hdcpkey, input date len are 0\n");
		return -EINVAL;
	}

	if (params->insize > SEC_BLK_SIZE || params->outsize > SEC_BLK_SIZE) {
		sunxi_err(dev, "Failed to encrypt hdcpkey, data len exceeds maximum: insize=%d, outsize=%d\n",
			params->insize, params->outsize);
		return -EINVAL;
	}

	return 0;
}

static int sunxi_hdcpkey_decrypt_validate_params(struct device *dev, struct sunxi_hdcpkey_usr_arg *params)
{

	if (!params->inbuf) {
		sunxi_err(dev, "Failed to decrypt & install hdcpkey, input parameters inbuf are empty\n");
		return -EINVAL;
	}
	if (!params->insize) {
		sunxi_err(dev, "Failed to decrypt & install hdcpkey, input parameters insize are empty\n");
		return -EINVAL;
	}

	if (params->insize > SEC_BLK_SIZE) {
		sunxi_err(dev, "Failed to decrypt & install hdcpkey, data length exceeds maximum: insize=%d\n",
			params->insize);
		return -EINVAL;
	}

	return 0;
}

/**
 * sunxi_hdcpkey_copy_from_user - Safely copy data from user space
 * @src: Double pointer to source data (will be updated to kernel buffer)
 * @size: Size of data to copy
 *
 * Allocates kernel buffer and copies data from user space with validation.
 * Returns 0 on success, negative error code on failure.
 */
static int sunxi_hdcpkey_copy_from_user(struct device *dev, unsigned char **src, unsigned int size)
{
	int err;
	unsigned char *data_buf = NULL;

	if (!src || !*src) {
		sunxi_err(dev, "Failed to copy from user, invalid parameters\n");
		return -EINVAL;
	}

	data_buf = devm_kzalloc(dev, size, GFP_KERNEL);
	if (!data_buf) {
		sunxi_err(dev, "Failed to allocate %u bytes for user copy\n", size);
		return -ENOMEM;
	}

	err = copy_from_user(data_buf, *src, size);
	if (err) {
		sunxi_err(dev, "Failed to copy %u bytes from user, err=%d\n", size, err);
		err = -EFAULT;
		goto err0;
	}

	*src = data_buf;
	return 0;

err0:
	devm_kfree(dev, data_buf);
	return err;
}

static int sunxi_hdcpkey_encrypt_setup(struct device *dev, unsigned long ioctl_param, struct sunxi_hdcpkey_usr_arg **hdcpkey_sbi_ecall, uint64_t *usr_dst_addr)
{
	int err;
	struct sunxi_hdcpkey_usr_arg *ecall_ptr = NULL;
	unsigned char *user_data = NULL;

	*hdcpkey_sbi_ecall = devm_kzalloc(dev, sizeof(**hdcpkey_sbi_ecall), GFP_KERNEL);
	if (!*hdcpkey_sbi_ecall) {
		sunxi_err(dev, "Failed to allocate memory for hdcpkey encrypt\n");
		return -ENOMEM;
	}

	err = copy_from_user(*hdcpkey_sbi_ecall, (struct sunxi_hdcpkey_usr_arg *)ioctl_param, sizeof(**hdcpkey_sbi_ecall));
	if (err) {
		sunxi_err(dev, "Failed to copy hdcpkey encrypt parameters from user, err=%d\n", err);
		err = -EFAULT;
		goto err0;
	}

	ecall_ptr = *hdcpkey_sbi_ecall;
	*usr_dst_addr = ecall_ptr->outbuf;

	err = sunxi_hdcpkey_encrypt_validate_params(dev, ecall_ptr);
	if (err)
		goto err0;

	user_data = devm_kzalloc(dev, ecall_ptr->insize, GFP_KERNEL);
	if (!user_data) {
		sunxi_err(dev, "Failed to alloc user_data memory\n");
		err = -ENOMEM;
		goto err0;
	}

	err = copy_from_user(user_data, (void __user *)(uintptr_t)ecall_ptr->inbuf, ecall_ptr->insize);
	if (err) {
		sunxi_err(dev, "Failed to copy data from user\n");
		err = -EFAULT;
		goto err1;
	}
	ecall_ptr->inbuf = (uintptr_t)user_data;

	ecall_ptr->outbuf = (uintptr_t)devm_kzalloc(dev, ecall_ptr->outsize, GFP_KERNEL);
	if (!ecall_ptr->outbuf) {
		err = -ENOMEM;
		goto err1;
	}

	return 0;

err1:
	devm_kfree(dev, user_data);
err0:
	devm_kfree(dev, *hdcpkey_sbi_ecall);
	*hdcpkey_sbi_ecall = NULL;
	return err;
}

static int sunxi_hdcpkey_encrypt_destory(struct device *dev, struct sunxi_hdcpkey_usr_arg *hdcpkey_ecall)
{
	if (!hdcpkey_ecall) {
		sunxi_err(NULL, "Failed to destory hdcpkey resources, input is NULL\n");
		return -EINVAL;
	}

	if (hdcpkey_ecall->inbuf) {
		devm_kfree(dev, (void *)(uintptr_t)hdcpkey_ecall->inbuf);
	}

	if (hdcpkey_ecall->outbuf) {
		devm_kfree(dev, (void *)(uintptr_t)hdcpkey_ecall->outbuf);
	}

	devm_kfree(dev, hdcpkey_ecall);

	return 0;
}

/**
 * sunxi_ecall_encrypt_hdcpkey - Encrypt HDCP key via SBI call
 *
 * Executes SBI/SMC call to encrypt HDCP key with AES encryption/decryption.
 * Returns 0 on success, negative error code on failure.
 */
static int sunxi_ecall_encrypt_hdcpkey(struct device *dev, struct sbi_call_ctx *call_ctx_ptr, struct aes_function_info *aes_info_ptr)
{
	struct sbiret ret;
	int err = 0;

	if (!call_ctx_ptr->input_buf || !call_ctx_ptr->output_buf) {
		sunxi_err(dev, "Failed to deal hdcpkey, invalid SBI context\n");
		return -EINVAL;
	}

	sunxi_debug(dev, "deal hdcpkey: input_len=%u, output_len=%u\n",
		call_ctx_ptr->input_len, call_ctx_ptr->output_len);

#if IS_ENABLED(CONFIG_RISCV_SBI)
	ret = sbi_ecall(SBI_EXT_SUNXI, SBI_EXT_SUNXI_DEAL_HDCP_KEY,
			virt_to_phys((volatile void *)call_ctx_ptr), 0,
			virt_to_phys((volatile void *)aes_info_ptr), 0, 0, 0);
	if (ret.error) {
		sunxi_err(dev, "Failed to deal hdcpkey via SBI, error=%d, value=%d\n",
				(int)ret.error, (int)ret.value);
		err = (int)ret.error;
	}

#elif IS_ENABLED(CONFIG_AW_SMC)
	/* TODO: support deal hdcpkey */
	sunxi_err(dev, "Failed to deal hdcpkey via SMC, not support\n");
	err = -EOPNOTSUPP;
#else
#error "Failed to deal hdcpkey, not support\n"
#endif

	sunxi_debug(dev, "deal hdcpkey completed successfully\n");
	return err;
}

/**
 * sunxi_ecall_decrypt_hdcpkey - Decrypt data and Write plaintext key to keysram via SBI call
 * @data: Pointer to key data
 * @data_len: Length of key data
 * @hdcpkey: HDCP key type (SUNXI_HDCPKEY_TYPE_14/22/23)
 *
 * Executes SBI/SMC call to decrypt & install HDCP key.
 * Returns 0 on success, negative error code on failure.
 */
static int sunxi_ecall_decrypt_hdcpkey(struct device *dev, void *data, int data_len, int hdcpkey_type)
{
	struct sbiret ret;
	int err = 0;

	if (!data || data_len <= 0) {
		sunxi_err(dev, "Failed to decrypt & install hdcpkey, invalid parameters: data=%p, len=%d\n", data, data_len);
		return -EINVAL;
	}

	if (hdcpkey_type < SUNXI_HDCPKEY_TYPE_14 || hdcpkey_type > SUNXI_HDCPKEY_TYPE_23) {
		sunxi_err(dev, "Failed to decrypt & install hdcpkey, invalid type: %d\n", hdcpkey_type);
		return -EINVAL;
	}

	sunxi_debug(dev, "decrypt & install hdcpkey: type=%d, len=%d\n", hdcpkey_type, data_len);

#if IS_ENABLED(CONFIG_RISCV_SBI)
	ret = sbi_ecall(SBI_EXT_SUNXI, SBI_EXT_SUNXI_INSTALL_HDCP_KEY, hdcpkey_type,
			virt_to_phys(data), data_len, 0, 0, 0);
	if (ret.error) {
		sunxi_err(dev, "Failed to decrypt & install hdcpkey via SBI, error=%d, value=%d\n",
				(int)ret.error, (int)ret.value);
		err = (int)ret.error;
	}
#elif IS_ENABLED(CONFIG_AW_SMC)
	/* TODO: support decrypt & install hdcpkey */
	sunxi_err(dev, "Failed to decrypt & install hdcpkey via SMC, not support\n");
	err = -EOPNOTSUPP;
#else
#error "Failed to decrypt & install hdcpkey, not support\n"
#endif

	sunxi_debug(dev, "SBI decrypt & install hdcpkey completed successfully\n");
	return err;
}

/**
 * sunxi_hdcp_key_encrypt - Process HDCP key (encrypt)
 * @ioctl_param: User space pointer to sunxi_hdcpkey_usr_arg structure
 *
 * Processes HDCP key with AES encryption via SBI call.
 * Returns 0 on success, negative error code on failure.
 */
static long sunxi_hdcp_key_encrypt(struct device *dev, unsigned long ioctl_param)
{
	struct sunxi_hdcpkey_usr_arg *ecall_deal_hdcpkey = NULL;
	int err = 0;
	uint64_t usr_dst_addr;
	struct sbi_call_ctx call_ctx;
	struct aes_function_info aes_info;

	if (!ioctl_param) {
		sunxi_err(dev, "Failed to encrypt hdcpkey, invalid ioctl parameter\n");
		return -EINVAL;
	}

	err = sunxi_hdcpkey_encrypt_setup(dev, ioctl_param, &ecall_deal_hdcpkey, &usr_dst_addr);
	if (err)
		return err;

	memset(&aes_info, 0, sizeof(aes_info));
	aes_info.decrypt = AES_ENCRYPT;
	aes_info.key_len = AES_KEY_LEN;
	aes_info.key_mode = AES_MODE_CBC;

	memset(&call_ctx, 0, sizeof(call_ctx));
	call_ctx.input_buf = virt_to_phys((void *)(uintptr_t)ecall_deal_hdcpkey->inbuf);
	call_ctx.input_len = ecall_deal_hdcpkey->insize;
	call_ctx.output_buf = virt_to_phys((void *)(uintptr_t)ecall_deal_hdcpkey->outbuf);
	call_ctx.output_len = ecall_deal_hdcpkey->outsize;

	sunxi_hdcp_key_dump((unsigned char *)(uintptr_t)ecall_deal_hdcpkey->inbuf, ecall_deal_hdcpkey->insize);
	err = sunxi_ecall_encrypt_hdcpkey(dev, &call_ctx, &aes_info);
	if (err) {
		goto err0;
	}

	err = copy_to_user((void __user *)(uintptr_t)usr_dst_addr, (void *)(uintptr_t)ecall_deal_hdcpkey->outbuf,
			   ecall_deal_hdcpkey->outsize);
	if (err) {
		sunxi_err(dev, "Failed to copy encrypt hdcpkey data to user, err=%d\n", err);
		goto err0;
	}

err0:
	sunxi_hdcpkey_encrypt_destory(dev, ecall_deal_hdcpkey);
	return err;
}

/**
 * sunxi_hdcp_key_decrypt - Decrypt & install HDCP key into keysram
 * @ioctl_param: User space pointer to sunxi_hdcpkey_usr_arg structure
 *
 * Decrypt & installInstalls HDCP key via SBI call.
 * Returns 0 on success, negative error code on failure.
 */
static long sunxi_hdcp_key_decrypt(struct device *dev, unsigned long ioctl_param)
{
	struct sunxi_hdcpkey_usr_arg *install_hdcpkey = NULL;
	unsigned char *user_data_ptr = NULL;
	long err = 0;
	int hdcpkey_type = SUNXI_HDCPKEY_TYPE_14; /* TODO: Default to HDCP 1.4, can be extended later */

	if (!ioctl_param) {
		sunxi_err(dev, "Failed to decrypt & install hdcpkey, invalid ioctl parameter\n");
		return -EINVAL;
	}

	install_hdcpkey = devm_kzalloc(dev, sizeof(*install_hdcpkey), GFP_KERNEL);
	if (!install_hdcpkey) {
		sunxi_err(dev, "Failed to allocate memory for hdcpkey decrypt & install\n");
		return -ENOMEM;
	}

	err = copy_from_user(install_hdcpkey, (struct sunxi_hdcpkey_usr_arg *)ioctl_param, sizeof(*install_hdcpkey));
	if (err) {
		sunxi_err(dev, "Failed to copy hdcpkey decrypt & install parameters from user, err=%ld\n", err);
		goto err0;
	}

	err = sunxi_hdcpkey_decrypt_validate_params(dev, install_hdcpkey);
	if (err)
		goto err0;

	user_data_ptr = (unsigned char *)(uintptr_t)install_hdcpkey->inbuf;

	err = sunxi_hdcpkey_copy_from_user(dev, &user_data_ptr, install_hdcpkey->insize);
	if (err)
		goto err0;
	install_hdcpkey->inbuf = (uint64_t)(uintptr_t)user_data_ptr;
	/* Set output parameters (install operation has no output) */
	install_hdcpkey->outbuf = 0;
	install_hdcpkey->outsize = 0;

	sunxi_hdcp_key_dump(user_data_ptr, install_hdcpkey->insize);
	err = sunxi_ecall_decrypt_hdcpkey(dev, user_data_ptr, install_hdcpkey->insize, hdcpkey_type);
	if (err)
		goto err1;

err1:
	devm_kfree(dev, user_data_ptr);
err0:
	devm_kfree(dev, install_hdcpkey);
	return err;
}

/**
 * sunxi_hdcpkey_ioctl - Handle HDCP ioctl commands
 * @file: Pointer to file structure
 * @cmd: IOCTL command
 * @arg: User space argument
 *
 * Handles HDCP key encrypt and decrypt & install commands.
 * Returns 0 on success, negative error code on failure.
 */
static long sunxi_hdcpkey_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
{
	struct miscdevice *misc = file->private_data;
	struct device *dev = misc->this_device;
	long err = 0;

	if (!dev || !arg) {
		sunxi_err(NULL, "Failed to process ioctl, device:%p, argument:%lx\n", dev, arg);
		return -ENODEV;
	}

	switch (cmd) {
	case SUNXI_HDCPKEY_CMD_DOWN:
		sunxi_debug(dev, "Processing HDCP key encrypt request\n");
		err = sunxi_hdcp_key_encrypt(dev, arg);
		break;
	case SUNXI_HDCPKEY_CMD_UP:
		sunxi_debug(dev, "Processing HDCP key decrypt & install request\n");
		err = sunxi_hdcp_key_decrypt(dev, arg);
		break;
	default:
		sunxi_err(dev, "Failed to process ioctl, unknown cmd: 0x%x\n", cmd);
		err = -EINVAL;
		break;
	}

	return err;
}

static int sunxi_hdcpkey_open(struct inode *inode, struct file *file)
{
	int ret = 0;

	/* Only allow one instance */
	ret = atomic_cmpxchg(&sunxi_hdcpkey_dev_opened, 0, 1);
	if (ret)
		return -EBUSY;

	return 0;
}

static int sunxi_hdcpkey_close(struct inode *inode, struct file *file)
{
	atomic_set(&sunxi_hdcpkey_dev_opened, 0);
	return 0;
}

static const struct file_operations sunxi_hdcp_fops = {
	.owner = THIS_MODULE,
	.open = sunxi_hdcpkey_open,
	.release = sunxi_hdcpkey_close,
	.unlocked_ioctl = sunxi_hdcpkey_ioctl,
	.compat_ioctl = sunxi_hdcpkey_ioctl,
};

static int sunxi_hdcpkey_probe(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;
	struct sunxi_hdcpkey_device *hdcpkey_dev;
	int ret;

	sunxi_info(dev, "HDCP driver probe start\n");

	hdcpkey_dev = devm_kzalloc(dev, sizeof(*hdcpkey_dev), GFP_KERNEL);
	if (!hdcpkey_dev)
		return -ENOMEM;

	hdcpkey_dev->pdev = pdev;
	hdcpkey_dev->dev = dev;
	hdcpkey_dev->misc_dev.minor = MISC_DYNAMIC_MINOR;
	hdcpkey_dev->misc_dev.name = SUNXI_HDCPKEY_DEV_NAME;
	hdcpkey_dev->misc_dev.fops = &sunxi_hdcp_fops;

	ret = misc_register(&hdcpkey_dev->misc_dev);
	if (ret) {
		sunxi_err(dev, "Failed to register misc device, ret=%d\n", ret);
		goto err;
	}

	platform_set_drvdata(pdev, hdcpkey_dev);

	sunxi_debug(dev, "HDCP driver probe successfully\n");
	return 0;

err:
	devm_kfree(dev, hdcpkey_dev);
	return ret;
}

static int sunxi_hdcpkey_remove(struct platform_device *pdev)
{
	struct sunxi_hdcpkey_device *hdcpkey_dev = platform_get_drvdata(pdev);

	sunxi_debug(&pdev->dev, "HDCP driver remove start\n");

	if (!hdcpkey_dev)
		return 0;

	misc_deregister(&hdcpkey_dev->misc_dev);
	devm_kfree(&pdev->dev, hdcpkey_dev);

	sunxi_debug(&pdev->dev, "HDCP driver remove completed successfully\n");
	return 0;
}

static struct platform_driver sunxi_hdcpkey_driver = {
	.driver = {
		.name = SUNXI_HDCPKEY_DEV_NAME,
		.owner = THIS_MODULE,
	},
	.probe = sunxi_hdcpkey_probe,
	.remove = sunxi_hdcpkey_remove,
};

static int __init sunxi_hdcpkey_init(void)
{
	int err = 0;

	err = platform_driver_register(&sunxi_hdcpkey_driver);
	if (err) {
		sunxi_err(NULL, "Failed to register sunxi_hdcpkey platform driver: %d\n", err);
		return err;
	}

	/* Create platform device automatically (no device tree needed) */
	sunxi_hdcpkey_pdev = platform_device_register_simple(SUNXI_HDCPKEY_DEV_NAME, -1, NULL, 0);
	if (IS_ERR(sunxi_hdcpkey_pdev)) {
		err = PTR_ERR(sunxi_hdcpkey_pdev);
		sunxi_err(NULL, "Failed to register sunxi_hdcpkey platform device: %d\n", err);
		platform_driver_unregister(&sunxi_hdcpkey_driver);
		return err;
	}

	sunxi_debug(NULL, "Sunxi HDCP Key driver initialized successfully\n");
	return err;
}

static void __exit sunxi_hdcpkey_exit(void)
{
	if (sunxi_hdcpkey_pdev) {
		platform_device_unregister(sunxi_hdcpkey_pdev);
		sunxi_hdcpkey_pdev = NULL;
	}

	platform_driver_unregister(&sunxi_hdcpkey_driver);

	sunxi_debug(NULL, "Sunxi HDCP Key driver exited\n");
}
module_init(sunxi_hdcpkey_init);
module_exit(sunxi_hdcpkey_exit);

MODULE_AUTHOR("zhoujie@allwinnertech.com");
MODULE_DESCRIPTION("Allwinner HDCP Key Driver");
MODULE_VERSION("1.0.1");
MODULE_LICENSE("GPL v2");
