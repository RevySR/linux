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

#ifndef __PM_PARAM_OPS_H__
#define __PM_PARAM_OPS_H__

#include <linux/device.h>

/* PM operations structure */
struct pm_param_ops {
	const char *name; /* Operation name */
	int (*probe)(struct platform_device *pdev); /* Initialization function */
	int (*send_pm_standby_param)(void); /* send pm param */
	void (*remove)(struct platform_device *pdev); /* Exit function */
};

int pm_send_pm_standby_param(void);

#endif /* __PM_PARAM_OPS_H__ */
