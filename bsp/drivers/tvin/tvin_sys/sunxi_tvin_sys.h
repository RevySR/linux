/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs TVIN System Driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */

#ifndef _SUNXI_TVIN_SYS_H_
#define _SUNXI_TVIN_SYS_H_

#include "sunxi_tvin_sys_reg.h"
#include <linux/platform_device.h>
#include <sunxi-log.h>

#ifdef tvin_inf
#undef tvin_inf
#endif  /* tvin_inf */
#define tvin_inf(fmt, args...) sunxi_info(NULL, fmt, ##args)

#ifdef tvin_wrn
#undef tvin_wrn
#endif  /* tvin_wrn */
#define tvin_wrn(fmt, args...) sunxi_warn(NULL, fmt, ##args)

#ifdef tvin_err
#undef tvin_err
#endif  /* tvin_err */
#define tvin_err(fmt, args...) sunxi_err(NULL, "[%s:%d] " fmt, __func__, __LINE__, ##args)

#define TVIN_RES_ENABLE 1
#define TVIN_RES_DISABLE 0

int sunxi_tvin_sys_clk_enable(struct platform_device *pdev_tvin_sys_top);
int sunxi_tvin_sys_clk_disable(struct platform_device *pdev_tvin_sys_top);

/* TVIN Module Control */
s32 tvin_sys_hrc_enable(u32 en);
s32 tvin_sys_csi_enable(u32 en);

/* Safe TVIN Module Control with status checking */
int sunxi_tvin_sys_hrc_enable(struct platform_device *pdev_tvin_sys_top, u32 en);
int sunxi_tvin_sys_csi_enable(struct platform_device *pdev_tvin_sys_top, u32 en);

/* Register Base Address Management */
s32 tvin_sys_set_reg_base(u32 sel, uintptr_t base);
uintptr_t tvin_sys_get_reg_base(u32 sel);

#endif
