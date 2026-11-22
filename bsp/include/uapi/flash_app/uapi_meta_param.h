/* SPDX-License-Identifier: GPL-2.0-or-later WITH Linux-syscall-note */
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

#ifndef __UAPI_META_PARAM_H__
#define __UAPI_META_PARAM_H__

#if defined(__KERNEL__)
#include <linux/types.h>
#else
#include <fcntl.h>  /* musl: loff_t */
#include <sys/types.h>  /* glibc: loff_t */
#endif

struct isp_param_info {
	int sensor_id;
	size_t len;
	unsigned char *isp_config;
};

/* IOCTL command definitions */
#define META_PARAM_MAGICNUM 'I'
#define SENSOR_INFO_PARAM_WRITE                                                \
	_IOW(META_PARAM_MAGICNUM, 1, struct isp_param_info)

#endif /* __UAPI_META_PARAM_H__ */
