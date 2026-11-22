/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2026 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
* Sunxi Fastboot Info Driver
*
* Copyright (C) 2025 AllWinnertech Ltd.
* Author: zhangyuanjing <zhangyuanjing@allwinnertech>
*
* This program is free software; you can redistribute it and/or modify
* it under the terms of the GNU General Public License version 2 as
* published by the Free Software Foundation.
*
* This program is distributed "as is" WITHOUT ANY WARRANTY of any
* kind, whether express or implied; without even the implied warranty
* of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
* GNU General Public License for more details.
*/

#ifndef __SUNXI_FASTBOOT_INFO_H__
#define __SUNXI_FASTBOOT_INFO_H__

/* External functions */
int fastboot_mmc_property_read_u32(u32 sdc_no, const char *name, u32 *data);

#endif /* __SUNXI_FASTBOOT_INFO_H__ */