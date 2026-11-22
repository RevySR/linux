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

#ifndef _WUPIO_SUNXI_PLATFORM_H_
#define _WUPIO_SUNXI_PLATFORM_H_

#include "../wupio-sunxi.h"

extern struct sunxi_wupio_ops sun300iw1_wupio_platform_ops;
extern struct sunxi_wupio_ops sun252iw1_wupio_platform_ops;

static inline void wupio_reg_write(struct sunxi_wupio_dev *dev, u32 reg, u32 val)
{
	writel(val, dev->wupio_base + reg);
}

static inline u32 wupio_reg_read(struct sunxi_wupio_dev *dev, u32 reg)
{
	return readl(dev->wupio_base + reg);
}

#endif /* _WUPIO_SUNXI_PLATFORM_H_ */