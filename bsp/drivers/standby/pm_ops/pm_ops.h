/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 *
 * Copyright (c) 2025 Allwinner.
 * 2025-10-10 Written by zhangyuanjing (zhangyuanjing@allwinnertech.com).
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 */

#ifndef __PM_OPS_H__
#define __PM_OPS_H__

#include <linux/device.h>

/* PM message type definitions */
enum pm_msg_type {
	PM_SET_DRAM_REFRESH = 0x80,
	PM_SET_SRAM_SUSPEND = 0x81,
	PM_SET_SUPER_STANDBY = 0x82,
	PM_SET_WUPTIMER_MS = 0x83,
	PM_SET_STANDBY_DEBUG = 0x84,
};

/* PM operations structure */
struct pm_ops {
	const char *name; /* Operation name */
	struct class_attribute *attr; /* sysfs attribute */
	int (*init)(void); /* Initialization function */
	void (*exit)(void); /* Exit function */
};

/* Registration and unregistration functions */
int pm_ops_register_all(void);

void pm_ops_unregister_all(void);

#endif /* __PM_OPS_H__ */