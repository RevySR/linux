/* SPDX-License-Identifier: GPL-2.0-or-later */
/*******************************************************************************
 * Allwinner SoCs CVBS driver.
 *
 * Copyright (C) 2016 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/
#ifndef __SUNXI_TVE_H_
#define __SUNXI_TVE_H_

#include "lowlevel_tv/tve_base.h"

#define SUNXI_TVE_ENABLE            (0x1)
#define SUNXI_TVE_DISABLE           (0x0)

#define SUNXI_TVE20	BIT(0)
#define SUNXI_TVE21	BIT(1)

enum hpd_status {
	STATUE_CLOSE = 0,
	STATUE_OPEN  = 1,
};

enum stve_standard {
	STVE_STD_PAL     = 0,
	STVE_STD_NTSC    = 1,
	STVE_STD_NTSC_J  = 2,
	STVE_STD_PAL_M   = 3,
	STVE_STD_PAL_N   = 4,
	STVE_STD_SECAM	 = 5,
	STVE_MAX_STD,
};

enum stve_dynamic_range_e {
	STVE_SDR    = 0,
	STVE_HDR10  = 1,
	STVE_HDR10P = 2,
	STVE_HLG    = 3,
	STVE_DV     = 4,
	STVE_MAX_DR,
};

enum sunxi_tve_update_bits {
	SUNXI_TVE_UPDATE_FAORMAT    = (0),
	SUNXI_TVE_UPDATE_BITS       = (1),
	SUNXI_TVE_UPDATE_EOTF       = (2),
	SUNXI_TVE_UPDATE_SPACE      = (3),
	SUNXI_TVE_UPDATE_MODE       = (4),
	SUNXI_TVE_UPDATE_RANGE      = (5),
	SUNXI_TVE_UPDATE_SCAN       = (6),
	SUNXI_TVE_UPDATE_RATIO      = (7),
};

enum sunxi_tve_color_capability {
	STVE_RGB888_8BITS    = 0,
	STVE_YUV444_8BITS    = 1,
	STVE_YUV422_8BITS    = 2,
	STVE_YUV420_8BITS    = 3,
	STVE_RGB888_10BITS   = 4,
	STVE_YUV444_10BITS   = 5,
	STVE_YUV422_10BITS   = 6,
	STVE_YUV420_10BITS   = 7,
	STVE_RGB888_12BITS   = 8,
	STVE_YUV444_12BITS   = 9,
	STVE_YUV422_12BITS   = 10,
	STVE_YUV420_12BITS   = 11,
	STVE_RGB888_16BITS   = 12,
	STVE_YUV444_16BITS   = 13,
	STVE_YUV422_16BITS   = 14,
	STVE_YUV420_16BITS   = 15,
	STVE_MAX_MASK,
};

enum disp_tv_output {
	DISP_TV_NONE    = 0,
	DISP_TV_CVBS    = 1,
	DISP_TV_YPBPR   = 2,
	DISP_TV_SVIDEO  = 4,
	DISP_VGA = 5,
};

enum disp_output_type {
	DISP_OUTPUT_TYPE_NONE = 0,
	DISP_OUTPUT_TYPE_LCD = 1,
	DISP_OUTPUT_TYPE_TV = 2,
	DISP_OUTPUT_TYPE_HDMI = 4,
	DISP_OUTPUT_TYPE_VGA = 8,
	DISP_OUTPUT_TYPE_VDPO = 16,
	DISP_OUTPUT_TYPE_EDP    = 32, /*16 for vdpo*/
	DISP_OUTPUT_TYPE_RTWB    = 64,
};

enum sunxi_tve_plat_id_e {
	eTVE_SUN8IW20P1 = 1,
	eTVE_SUN50IW9P1,
	eTVE_SUN55IW3P1,
	eTVE_SUN55IW7P1,
	eTVE_SUN60IW2P1,
};

struct sunxi_tve_rescal_s {
	unsigned long rescal_ctrl_pa;
	u32 bit_tve_res_sel;
	u32 bit_rescal_mode;
	u32 bit_cal_ana_en;
	u32 bit_cal_en;

	unsigned long res0_ctrl_pa;
	u32 res0_ctrl_bitmask;
};

struct sunxi_tve_plat_s {
	unsigned char version;
	unsigned char use_top_phy;
	unsigned char pixel_mode;
	unsigned char max_linkmode;
	unsigned char tve_ver;
	unsigned char support_vrr;
	/* resistance calibration */
	unsigned char need_res_cal;
	struct sunxi_tve_rescal_s  rescal_regs;
};

struct sunxi_tve_s {
	struct device         *dev;
	struct drm_connector  *connect;

	void __iomem *top_base_addr;
	void __iomem *base_addr;
	uintptr_t top_reg_base;
	uintptr_t reg_base;
	u8 smooth_boot;

	struct sunxi_tve_plat_s    *plat_data;
	struct disp_device_config	 disp_info;

};

static inline bool is_vga_mode(enum disp_tv_mode mode)
{
	if ((mode >= DISP_VGA_MOD_640_480P_60)
		&& (mode < DISP_VGA_MOD_MAX_NUM))
		return true;

	return false;
}

#endif
