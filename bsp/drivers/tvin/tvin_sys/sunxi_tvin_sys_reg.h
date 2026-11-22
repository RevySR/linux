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

#ifndef _SUNXI_TVIN_SYS_REG_H_
#define _SUNXI_TVIN_SYS_REG_H_

#include <linux/types.h>


/* TVIN System Control Register */
union tvin_tvd_ctrl_reg_t {
	u32 dwval;
	struct {
		u32 tvin_enable:1;
		u32 res0:7;
		u32 tvin_clk_src:2;
		u32 res1:22;
	} bits;
};

/* TVIN Clock Gate Control Register */
union tvin_tvd_dbg_reg_t {
	u32 dwval;
	struct {
		u32 tvin_clk_gate:1;
		u32 res0:15;
		u32 tvin_ahb_gate:1;
		u32 res1:15;
	} bits;
};

/* TVIN Interrupt Status Register */
union tvin_tsdm_ctrl_reg_t {
	u32 dwval;
	struct {
		u32 tvin_frame_done:1;
		u32 res0:7;
		u32 tvin_error:1;
		u32 res1:23;
	} bits;
};

/* TVIN HDMIRX TOP Control Register */
union tvin_hdmirx_top_reg_t {
	u32 dwval;
	struct {
		u32 hrc_mbus_clk_en:1;
		u32 res0:31;
	} bits;
};

/* TVIN VIDEO IN Control Register */
union tvin_video_in_reg_t {
	u32 dwval;
	struct {
		u32 csi_mbus_clk_en:1;
		u32 res0:31;
	} bits;
};

/* TVIN Data Path Control Register */
union tvin_msi_lite0_reg_t {
	u32 dwval;
	struct {
		u32 res0:8;
		u32 tvin_to_disp_en:1;
		u32 res1:23;
	} bits;
};

/* TVIN System Status Register */
union tvin_reg_t {
	u32 dwval;
	struct {
		u32 tvin_busy:1;
		u32 res0:31;
	} bits;
};

/* TVIN System Register Map */
struct __tvin_sys_dev_t {
	/* 0x00 - 0x0c */
	union tvin_tvd_ctrl_reg_t		tvd_ctrl;
	union tvin_tvd_dbg_reg_t		tvd_dbg_ctrl;
	union tvin_tsdm_ctrl_reg_t		tsdm_ctrl;
	union tvin_hdmirx_top_reg_t		hdmirx_top_ctrl;
	/* 0x10 - 0x1c */
	union tvin_video_in_reg_t		video_in_ctrl;
	union tvin_msi_lite0_reg_t		msi_lite0_ctrl;
	union tvin_reg_t				set_reg_0;
	union tvin_reg_t				set_reg_1;
	/* 0x20 - 0x2c */
	/* 0x30 - 0x3c */
	/* 0x40 - 0x4c */
};

#endif /* __SUNXI_TVIN_SYS_TYPE_H_ */
