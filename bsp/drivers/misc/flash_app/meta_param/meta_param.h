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

#ifndef _ISP_PARAM_H_
#define _ISP_PARAM_H_

#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/init.h>
#include <linux/fs.h>
#include <linux/cdev.h>
#include <linux/device.h>
#include <linux/uaccess.h>
#include <linux/ioctl.h>

#include <uapi/flash_app/uapi_meta_param.h>

#define ISP0_THRESHOLD_PARAM_OFFSET CONFIG_ISP0_THRESHOLD_PARAM_OFFSET
#define ISP1_THRESHOLD_PARAM_OFFSET CONFIG_ISP1_THRESHOLD_PARAM_OFFSET

enum {
	AW_ISP_PARAM_ISP = 0x0,
	AW_ISP_PARAM_MAX,
};

#define SECTOR_OFFSET (0)
#define SECTOR_SIZE_INDEX (1)

#define AW_ISP_PARAM_SENSOR_ISP_SECTOR_SIZE (1)
#define AW_ISP_PARAM_SENSOR_CONFIG_SECTOR_SIZE (7)
#define AW_ISP_PARAM_SENSOR_ALL_SIZE (8)

/* ISP parameter cache structure */
struct isp_param_data_cache {
	int sensor_id; /* Corresponding sensor ID */

	uint8_t *isp_data; /* Cached isp data */
	size_t isp_len; /* Data isp length */

	uint8_t *config_data; /* Cached config data */
	size_t config_len; /* Data config length */
};

struct sensor_info_t {
	uint32_t sensor_id;
	uint32_t sensor_config_sector;
	uint32_t sensor_isp_sector;
	struct isp_param_data_cache isp_cache;
};

struct sunxi_meta_param_dev {
	int major;
	dev_t devid;
	struct device *device;

	uint32_t sensor_count;
	struct sensor_info_t *sensor_info;
	const char *rawpart_name;
};

int sunxi_meta_param_save_meta_info(loff_t to, size_t len, const u_char *buf);

#endif