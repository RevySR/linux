/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner's errcode for watchdog
 *
 * Copyright (c) 2023, wangxinfeng <wangxinfeng@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License for
 * more details.
 *
 */

#ifndef __SUNXI_ERR_WDT_H__
#define __SUNXI_ERR_WDT_H__

enum sunxi_err_wdt_func {
	WDT_IRQ_ERR = 0x0,
};

enum sunxi_err_wdt {
	E_WDT_SWARG_IRQ = E_WDT_SW_ARG_ERR0 | E_USER(WDT_IRQ_ERR),
};

#endif
