/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner's errcode for dumpreg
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

 #ifndef __SUNXI_ERR_DUMPREG_H__
 #define __SUNXI_ERR_DUMPREG_H__

enum sunxi_err_dumpreg_func {
	DUMPREG_INVAL_ERR = 0x0,
	DUMPREG_ADDR_ERR,
	DUMPREG_MEM_ERR,
};

enum sunxi_err_dumpreg {
	E_DUMPREG_SWARG_INVAL			= E_DUMPREG_SW_ARG_ERR0 | E_USER(DUMPREG_INVAL_ERR),
	E_DUMPREG_SWARG_ADDR			= E_DUMPREG_SW_ARG_ERR0 | E_USER(DUMPREG_ADDR_ERR),
	E_DUMPREG_SWARG_MEM			= E_DUMPREG_SW_ARG_ERR0 | E_USER(DUMPREG_MEM_ERR),
};

#endif
