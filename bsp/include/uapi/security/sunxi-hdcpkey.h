/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * HDCP Key Userspace API
 *
 */
#ifndef __UAPI_SUNXI_HDCPKEY_H
#define __UAPI_SUNXI_HDCPKEY_H

#include <linux/ioctl.h>
#include <linux/types.h>

/* HDCP Key Types */
#define SUNXI_HDCPKEY_TYPE_14	0 /* Default */
#define SUNXI_HDCPKEY_TYPE_22	1
#define SUNXI_HDCPKEY_TYPE_23	2

/* ioctl args */
struct sunxi_hdcpkey_usr_arg {
	uint64_t inbuf;		/* Pointer to input buffer */
	uint64_t outbuf;	/* Pointer to output buffer. Only for SUNXI_HDCPKEY_CMD_DOWN */
	uint32_t insize;
	uint32_t outsize;
	uint32_t type;		/* For future use. Default is 0 (SUNXI_HDCPKEY_TYPE_14) */
	uint32_t reserved;
	uint64_t ext;		/* Reserved for externsions */
};

/* ioctl commands */
#define SUNXI_HDCPKEY_CMD_DOWN	_IOW('V', 1, struct sunxi_hdcpkey_usr_arg) /* Encrypt & save the key */
#define SUNXI_HDCPKEY_CMD_UP    _IOW('V', 2, struct sunxi_hdcpkey_usr_arg) /* Decrypt & install the key */

#endif /* __UAPI_SUNXI_HDCPKEY_H */
