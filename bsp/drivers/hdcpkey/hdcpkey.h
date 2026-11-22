/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner Sunxi HDCP Key Management Platform Driver Header
 *
 * This header contains definitions and structures for HDCP key management
 * functionality, supporting HDCP 1.4/2.2/2.3 key processing and installation
 * through SBI calls on RISC-V architecture.
 */

#ifndef __HDCPKEY_H__
#define __HDCPKEY_H__

#include <linux/types.h>
#include <uapi/security/sunxi-hdcpkey.h>

/* SBI call ABI. Keep in sync with `opensbi-1.4/lib/sbi/sbi_ecall_sunxi.c` */
struct sbi_call_ctx {
	u64 input_buf;
	u32 input_len;
	u64 output_buf;
	u32 output_len;
};

/* SBI Call ABI. Keep in sync with `opensbi-1.4/include/sbi_utils/ce/sunxi_ce.h` */
struct aes_function_info {
	u32 decrypt;
	u64 key_addr;
	u32 key_len;
	u64 iv_map;
	u64 key_mode;
};

/* HDCP Device Structure */
struct sunxi_hdcpkey_device {
	struct platform_device *pdev;
	struct device *dev;
	struct sbi_call_ctx call_ctx;
	struct aes_function_info aes_info;
	struct miscdevice misc_dev;
};

/* AES Configuration */
#define AES_ENCRYPT	(0)
#define AES_DECRYPT	(1)
#define AES_MODE_ECB	(0)
#define AES_MODE_CBC	(1)
#define AES_KEY_LEN	(128 / 8) /* key len is 128 bit */

/* Security Limits */
#define SEC_BLK_SIZE		4096

#define SUNXI_HDCPKEY_DEV_NAME	"hdcpkey"

#endif /* __HDCPKEY_H__ */
