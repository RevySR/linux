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

#include "sunxi_tvin_sys_reg.h"
#include "sunxi_tvin_sys.h"

#define TVIN_SYS_DEVICE_MAX	4

static volatile struct __tvin_sys_dev_t *tvin_sys[TVIN_SYS_DEVICE_MAX];

/**
 * tvin_sys_set_reg_base - Set register base address for TVIN system
 * @sel: device index
 * @base: base address
 *
 * Returns 0 if successful, -1 if index out of range
 */
s32 tvin_sys_set_reg_base(u32 sel, uintptr_t base)
{
	if (sel >= TVIN_SYS_DEVICE_MAX)
		return -1;

	tvin_sys[sel] = (volatile struct __tvin_sys_dev_t *)base;
	return 0;
}

/**
 * tvin_sys_get_reg_base - Get register base address for TVIN system
 * @sel: device index
 *
 * Returns register base address, 0 if index out of range
 */
uintptr_t tvin_sys_get_reg_base(u32 sel)
{
	if (sel >= TVIN_SYS_DEVICE_MAX)
		return 0;

	return (uintptr_t)tvin_sys[sel];
}

/**
 * tvin_sys_hrc_enable - Enable/disable HRC mbus module
 * @sel: device index
 * @en: enable/disable flag
 *
 * Returns 0 if successful
 */
s32 tvin_sys_hrc_enable(u32 en)
{
	tvin_sys[0]->hdmirx_top_ctrl.bits.hrc_mbus_clk_en = en ? 1 : 0;

	return 0;
}

/**
 * tvin_sys_csi_enable - Enable/disable CSI mbus module
 * @sel: device index
 * @en: enable/disable flag
 *
 * Returns 0 if successful
 */
s32 tvin_sys_csi_enable(u32 en)
{
	tvin_sys[0]->video_in_ctrl.bits.csi_mbus_clk_en = en ? 1 : 0;

	return 0;
}
