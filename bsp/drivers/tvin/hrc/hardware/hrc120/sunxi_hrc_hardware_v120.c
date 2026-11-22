// SPDX-License-Identifier: GPL-2.0-or-later
/* Copyright(c) 2020 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs HRC Driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */
#include "sunxi_hrc_log.h"
#include <linux/kernel.h>
#include <linux/platform_device.h>
#include <linux/io.h>
#include <linux/delay.h>

#include "sunxi_hrc_platform.h"
#include "sunxi_hrc_table.h"
#include "sunxi_hrc_hardware.h"

#include <linux/bitops.h>

#define HRC_TOP_REG             0x0000
#define HRC_CTRL_REG            0x0004
#define HRC_COUNT_REG           0x0008
#define HRC_READY_REG           0x000C
#define HRC_INT_CTRL_REG        0x0010
#define HRC_INT_STAT_REG        0x0014
#define HRC_FMT_REG             0x0018
#define HRC_SIZE_REG            0x001C
#define HRC_IN_Y_BUF_ADDR_REG   0x0030
#define HRC_IN_C_BUF_ADDR_REG   0x0034
#define HRC_OUT_Y_BUF_LADDR_REG 0x0038
#define HRC_OUT_Y_BUF_HADDR_REG 0x003C
#define HRC_OUT_C_BUF_LADDR_REG 0x0040
#define HRC_OUT_C_BUF_HADDR_REG 0x0044
#define HRC_OUT_BUF_STRIDE_REG  0x0048
#define HRC_RSC_REG             0x0050
#define HRC_CSC_D0_REG          0x0054
#define HRC_CSC_D1_REG          0x0058
#define HRC_CSC_D2_REG          0x005C
#define HRC_CSC_DX_REG(x)       (HRC_CSC_D0_REG + (4 * (x)))
#define HRC_CSC_COEFF_00_REG    0x0060
#define HRC_CSC_COEFF_01_REG    0x0064
#define HRC_CSC_COEFF_02_REG    0x0068
#define HRC_CSC_CONSTANT_03_REG 0x006C
#define HRC_CSC_COEFF_10_REG    0x0070
#define HRC_CSC_COEFF_11_REG    0x0074
#define HRC_CSC_COEFF_12_REG    0x0078
#define HRC_CSC_CONSTANT_13_REG 0x007C
#define HRC_CSC_COEFF_20_REG    0x0080
#define HRC_CSC_COEFF_21_REG    0x0084
#define HRC_CSC_COEFF_22_REG    0x0088
#define HRC_CSC_CONSTANT_23_REG 0x008C
#define HRC_CSC_COEFF_XX_REG(x) (HRC_CSC_COEFF_00_REG + (4 * (x)))
#define HRC_SCALER_Y_SIZE_REG   0x0090
#define HRC_SCALER_Y_HSTEP_REG  0x0094
#define HRC_SCALER_Y_HPHASE_REG 0x00A0
#define HRC_SCALER_C_SIZE_REG   0x00B0
#define HRC_SCALER_C_HSTEP_REG  0x00B4
#define HRC_SCALER_C_HPHASE_REG 0x00C0
#define HRC_VSU_Y_COEFF_0_REG   0x0100
#define HRC_VSU_Y_COEFF_1_REG   0x0200
#define HRC_VSU_C_COEFF_0_REG   0x0400
#define HRC_VSU_C_COEFF_1_REG   0x0500

enum {
	/* HRC_TOP_REG */
	TOP_RESET_MASK            = BIT(28),
	MBUS_CLK_EN_MASK          = BIT(24),
	SRAM_GATE_MODE_MASK       = BIT(4),
	SELF_VSYN_START_MASK      = BIT(0),

	/* HRC_CTRL_REG */
	DITHER_EN_MASK            = BIT(28),
	C_HSCALER_EN_MASK         = BIT(25),
	Y_HSCALER_EN_MASK         = BIT(24),
	C_VSAMPLE_EN_MASK         = BIT(20),
	CSC_EN_MASK               = BIT(16),
	FIELD_ORDER_MASK          = BIT(14),
	FIELD_ORDER_BOTTOM        = 0,
	FIELD_ORDER_TOP           = 1,
	FIELD_INVERSE_MASK        = BIT(13),
	FIELD_MODE_MASK           = BIT(12),
	FIELD_MODE_FRAME          = 0,
	FIELD_MODE_FIELD          = 1,
	DATA_SRC_SEL_MASK         = BIT(8),
	DATA_SRC_HDMI_RX          = 0,
	DATA_SRC_DDR              = 1,
	DSM_EN_MASK               = BIT(4),
	HRC_EN_MASK               = BIT(0),

	/* HRC_COUNT_REG */
	SELF_SYN_LEN_MASK         = GENMASK(31, 16),
	RESET_CYCLE_MASK          = GENMASK(15, 0),

	/* HRC_READY_REG */
	TIMEOUT_CYCLE_MASK        = GENMASK(31, 16),
	REG_RDY_MASK              = BIT(0),

	/* HRC_INT_CTRL_REG */
	UNUSUAL_IRQ_EN_MASK       = BIT(20),
	OVERFLOW_IRQ_EN_MASK      = BIT(16),
	TIMEOUT_IRQ_EN_MASK       = BIT(12),
	WB_FINISH_IRQ_EN_MASK     = BIT(8),
	CFG_FINISH_IRQ_EN_MASK    = BIT(4),
	FRM_IRQ_EN_MASK           = BIT(0),

	/* HRC_INT_STAT_REG */
	FIELD_FLAG_MASK           = BIT(24),
	UNUSUAL_IRQ_MASK          = BIT(20),
	OVERFLOW_IRQ_MASK         = BIT(16),
	TIMEOUT_IRQ_MASK          = BIT(12),
	WB_FINISH_IRQ_MASK        = BIT(8),
	CFG_FINISH_IRQ_MASK       = BIT(4),
	FRM_IRQ_MASK              = BIT(0),

	/* HRC_FMT_REG */
	DITHER_MODE_MASK          = GENMASK(23, 20),
	DITHER_QUANTIZATION       = 0,
	DITHER_FLOYD_STEINBERG    = 1,
	DITHER_ORDERED            = 3,
	DITHER_SIERRA_LITE        = 4,
	DITHER_BURKES             = 5,
	OUT_UNCOMPACT_MASK        = BIT(16),
	OUT_COMPACT               = 0,
	OUT_UNCOMPACT             = 1,
	OUT_BIT_DEPTH_MASK        = GENMASK(13, 12),
	OUT_BIT_DEPTH_8           = 0,
	OUT_BIT_DEPTH_10          = 1,
	IN_BIT_DEPTH_MASK         = GENMASK(9, 8),
	IN_BIT_DEPTH_8            = 0,
	IN_BIT_DEPTH_10           = 1,
	IN_BIT_DEPTH_12           = 2,
	OUTPUT_FORMAT_MASK        = GENMASK(5, 4),
	INPUT_FORMAT_MASK         = GENMASK(1, 0),
	FORMAT_RGB                = 0,
	FORMAT_YUV444             = 1,
	FORMAT_YUV422             = 2,
	FORMAT_YUV420             = 3,

	/* HRC_SIZE_REG */
	SRC_HEIGHT_MASK           = GENMASK(27, 16),
	SRC_WIDTH_MASK            = GENMASK(11, 0),

	/* HRC_IN_Y_BUF_ADDR_REG */
	/* HRC_IN_C_BUF_ADDR_REG */

	/* HRC_OUT_Y_BUF_LADDR_REG */
	/* HRC_OUT_Y_BUF_HADDR_REG */
	OUTPUT_Y_BUF_HADDR_MASK   = GENMASK(7, 0),

	/* HRC_OUT_C_BUF_LADDR_REG */
	/* HRC_OUT_C_BUF_HADDR_REG */
	OUTPUT_C_BUF_HADDR_MASK   = GENMASK(7, 0),

	/* HRC_OUT_BUF_STRIDE_REG */
	OUTPUT_C_STRIDE_MASK      = GENMASK(31, 16),
	OUTPUT_Y_STRIDE_MASK      = GENMASK(15, 0),

	/* HRC_RSC_REG */
	RSC_SEED_MASK             = GENMASK(31, 8),
	RSC_EN_MASK               = BIT(0),

	/* HRC_CSC_D0_REG */
	/* HRC_CSC_D1_REG */
	/* HRC_CSC_D2_REG */
	/* X: 0-2 */
	CSC_DX_MASK               = GENMASK(10, 0),

	/* HRC_CSC_COEFF_00_REG, HRC_CSC_COEFF_10_REG, HRC_CSC_COEFF_20_REG */
	/* HRC_CSC_COEFF_01_REG, HRC_CSC_COEFF_11_REG, HRC_CSC_COEFF_21_REG */
	/* HRC_CSC_COEFF_02_REG, HRC_CSC_COEFF_12_REG, HRC_CSC_COEFF_22_REG */
	/* X: 0-2 */
	CSC_CXX_MASK              = GENMASK(16, 0),
	/* HRC_CSC_CONSTANT_03_REG, HRC_CSC_CONSTANT_13_REG, HRC_CSC_CONSTANT_23_REG */
	CSC_CX3_MASK              = GENMASK(10, 0),

	/* HRC_SCALER_Y_SIZE_REG */
	SCALER_Y_OUT_HEIGHT_MASK  = GENMASK(28, 16),
	SCALER_Y_OUT_WIDTH_MASK   = GENMASK(12, 0),

	/* HRC_SCALER_Y_HSTEP_REG */
	SCALER_Y_HSTEP_INT_MASK   = GENMASK(23, 20),
	SCALER_Y_HSTEP_FRAC_MASK  = GENMASK(19, 0),
	SCALER_Y_HSTEP_INT_OFFSET = 20,

	/* HRC_SCALER_Y_HPHASE_REG */
	SCALER_Y_HPHASE_INT_MASK  = GENMASK(23, 20),
	SCALER_Y_HPHASE_FRAC_MASK = GENMASK(19, 0),

	/* HRC_SCALER_C_SIZE_REG */
	SCALER_C_OUT_HEIGHT_MASK  = GENMASK(28, 16),
	SCALER_C_OUT_WIDTH_MASK   = GENMASK(12, 0),

	/* HRC_SCALER_C_HSTEP_REG */
	SCALER_C_HSTEP_INT_MASK   = GENMASK(23, 20),
	SCALER_C_HSTEP_FRAC_MASK  = GENMASK(19, 0),
	SCALER_C_HSTEP_INT_OFFSET = 20,

	/* HRC_SCALER_C_HPHASE_REG */
	SCALER_C_HPHASE_INT_MASK  = GENMASK(23, 20),
	SCALER_C_HPHASE_FRAC_MASK = GENMASK(19, 0),

	/* HRC_VSU_Y_COEFF_0_REG */
	/* HRC_VSU_Y_COEFF_1_REG */
	/* HRC_VSU_C_COEFF_0_REG */
	/* HRC_VSU_C_COEFF_1_REG */
};

struct csc_info {
	enum hrc_color_space in_cs;
	enum hrc_quantization in_quan;
	enum hrc_color_space out_cs;
	enum hrc_quantization out_quan;
	enum csc_table_index index;
};

static struct csc_info csc_info_tables[] = {
	{
		HRC_CS_BT601, HRC_QUANTIZATION_FULL,
		HRC_CS_BT601, HRC_QUANTIZATION_LIMIT,
		CSC_FULL_RGB_601_LIMIT_YUV_601
	}, {
		HRC_CS_BT709, HRC_QUANTIZATION_FULL,
		HRC_CS_BT709, HRC_QUANTIZATION_LIMIT,
		CSC_FULL_RGB_709_LIMIT_YUV_709
	}, {
		HRC_CS_BT2020, HRC_QUANTIZATION_FULL,
		HRC_CS_BT2020, HRC_QUANTIZATION_LIMIT,
		CSC_FULL_RGB_2020_LIMIT_YUV_2020
	}, {
		HRC_CS_BT601, HRC_QUANTIZATION_LIMIT,
		HRC_CS_BT601, HRC_QUANTIZATION_LIMIT,
		CSC_LIMIT_RGB_601_LIMIT_YUV_601
	}, {
		HRC_CS_BT709, HRC_QUANTIZATION_LIMIT,
		HRC_CS_BT709, HRC_QUANTIZATION_LIMIT,
		CSC_LIMIT_RGB_709_LIMIT_YUV_709
	}, {
		HRC_CS_BT2020, HRC_QUANTIZATION_LIMIT,
		HRC_CS_BT2020, HRC_QUANTIZATION_LIMIT,
		CSC_LIMIT_RGB_2020_LIMIT_YUV_2020
	}, {
		HRC_CS_BT601, HRC_QUANTIZATION_FULL,
		HRC_CS_BT601, HRC_QUANTIZATION_FULL,
		CSC_FULL_RGB_601_FULL_YUV_601
	}, {
		HRC_CS_BT709, HRC_QUANTIZATION_FULL,
		HRC_CS_BT709, HRC_QUANTIZATION_FULL,
		CSC_FULL_RGB_709_FULL_YUV_709
	}, {
		HRC_CS_BT2020, HRC_QUANTIZATION_FULL,
		HRC_CS_BT2020, HRC_QUANTIZATION_FULL,
		CSC_FULL_RGB_2020_FULL_YUV_2020
	},
};

int hrc_hw_v120_enable(struct hrc_hw_handle *hrc_hdl)
{
	hrc_write_mask(hrc_hdl, HRC_TOP_REG, TOP_RESET_MASK, 0);
	hrc_write_mask(hrc_hdl, HRC_TOP_REG, SRAM_GATE_MODE_MASK, 0);
	hrc_write_mask(hrc_hdl, HRC_TOP_REG, MBUS_CLK_EN_MASK, 1);

	hrc_hdl->irq_mask =
		  /* FRM_IRQ_EN_MASK        | */
		  CFG_FINISH_IRQ_EN_MASK | WB_FINISH_IRQ_EN_MASK | TIMEOUT_IRQ_EN_MASK |
		  OVERFLOW_IRQ_EN_MASK   | UNUSUAL_IRQ_EN_MASK;

	hrc_write(hrc_hdl, HRC_INT_CTRL_REG, hrc_hdl->irq_mask);
	hrc_write(hrc_hdl, HRC_INT_STAT_REG, 0xFFFFFFFF);

	hrc_write_mask(hrc_hdl, HRC_CTRL_REG, HRC_EN_MASK, 1);

	return 0;
}

int hrc_hw_v120_disable(struct hrc_hw_handle *hrc_hdl)
{
	hrc_write_mask(hrc_hdl, HRC_CTRL_REG, HRC_EN_MASK, 0);
	hrc_write(hrc_hdl, HRC_INT_CTRL_REG, 0);
	hrc_write(hrc_hdl, HRC_INT_STAT_REG, 0xFFFFFFFF);
	hrc_write_mask(hrc_hdl, HRC_TOP_REG, TOP_RESET_MASK, 1);
	return 0;
}

int hrc_hw_v120_reset(struct hrc_hw_handle *hrc_hdl)
{
	hrc_write_mask(hrc_hdl, HRC_TOP_REG, TOP_RESET_MASK, 1);
	hrc_write_mask(hrc_hdl, HRC_TOP_REG, TOP_RESET_MASK, 0);
	usleep_range(2000, 2001);
	return 0;
}

int hrc_hw_v120_commit(struct hrc_hw_handle *hrc_hdl)
{
	hrc_write_mask(hrc_hdl, HRC_READY_REG, REG_RDY_MASK, 1);

	/* for ddr debug: raise self vsync */
	if (hrc_read_mask(hrc_hdl, HRC_CTRL_REG, DATA_SRC_SEL_MASK) == DATA_SRC_DDR)
		hrc_write_mask(hrc_hdl, HRC_TOP_REG, SELF_VSYN_START_MASK, 1);

	return 0;
}

int hrc_hw_v120_get_irq_state(struct hrc_hw_handle *hrc_hdl, u32 *state)
{
	u32 val = hrc_read(hrc_hdl, HRC_INT_STAT_REG);

	*state = 0;

	if (val & FRM_IRQ_MASK && hrc_hdl->irq_mask & FRM_IRQ_EN_MASK)
		*state |= HRC_IRQ_FRAME_VSYNC;

	if (val & CFG_FINISH_IRQ_MASK && hrc_hdl->irq_mask & CFG_FINISH_IRQ_EN_MASK)
		*state |= HRC_IRQ_CFG_FINISH;

	if (val & WB_FINISH_IRQ_MASK && hrc_hdl->irq_mask & WB_FINISH_IRQ_EN_MASK)
		*state |= HRC_IRQ_WB_FINISH;

	if (val & TIMEOUT_IRQ_MASK && hrc_hdl->irq_mask & TIMEOUT_IRQ_EN_MASK)
		*state |= HRC_IRQ_TIMEOUT;

	if (val & OVERFLOW_IRQ_MASK && hrc_hdl->irq_mask & OVERFLOW_IRQ_EN_MASK)
		*state |= HRC_IRQ_OVERFLOW;

	if (val & UNUSUAL_IRQ_MASK  && hrc_hdl->irq_mask & UNUSUAL_IRQ_EN_MASK)
		*state |= HRC_IRQ_UNUSUAL;

	return 0;
}

int hrc_hw_v120_clr_irq_state(struct hrc_hw_handle *hrc_hdl, u32 state)
{
	u32 val = 0;

	if (!state)
		return 0;

	if (state & HRC_IRQ_FRAME_VSYNC)
		val |= FRM_IRQ_MASK;

	if (state & HRC_IRQ_CFG_FINISH)
		val |= CFG_FINISH_IRQ_MASK;

	if (state & HRC_IRQ_WB_FINISH)
		val |= WB_FINISH_IRQ_MASK;

	if (state & HRC_IRQ_TIMEOUT)
		val |= TIMEOUT_IRQ_MASK;

	if (state & HRC_IRQ_OVERFLOW)
		val |= OVERFLOW_IRQ_MASK;

	if (state & HRC_IRQ_UNUSUAL)
		val |= UNUSUAL_IRQ_MASK;

	hrc_write(hrc_hdl, HRC_INT_STAT_REG, val);

	return 0;
}

static int __hrc_config_csc(struct hrc_hw_handle *hrc_hdl,
			    enum hrc_color_space in_cs,
			    enum hrc_quantization in_quan,
			    enum hrc_color_space out_cs,
			    enum hrc_quantization out_quan)
{
	int i, j;
	int index = 0;

	hrc_dbg("incs: %d outcs: %d inquan: %d outquan: %d\n", in_cs, in_quan, out_cs, out_quan);

	for (i = 0; i < ARRAY_SIZE(csc_info_tables); i++) {
		if (csc_info_tables[i].in_cs == in_cs &&
		    csc_info_tables[i].in_quan == in_quan &&
		    csc_info_tables[i].out_cs == out_cs &&
		    csc_info_tables[i].out_quan == out_quan) {
			index = csc_info_tables[i].index;
			break;
		}
	}
	if (i == ARRAY_SIZE(csc_info_tables)) {
		hrc_err("Can't find csc param index!\n");
		return -EINVAL;
	}

	if (index >= ARRAY_SIZE(hrc_csc_tables)) {
		hrc_err("csc table index %d error!\n", index);
		return -EINVAL;
	}

	hrc_dbg("csc table index: %d\n", index);

	for (i = 0; i < CSC_COEFF_CONST_LEN + CSC_CONSTANT_LEN; i++) {
		if (i < CSC_COEFF_CONST_LEN) {
			if (!((i + 1) % 4))
				hrc_write_mask(hrc_hdl, HRC_CSC_COEFF_XX_REG(i), CSC_CX3_MASK,
					       hrc_csc_tables[index][i]);
			else
				hrc_write_mask(hrc_hdl, HRC_CSC_COEFF_XX_REG(i), CSC_CXX_MASK,
					       hrc_csc_tables[index][i]);
		} else {
			j = i - CSC_COEFF_CONST_LEN;
			hrc_write_mask(hrc_hdl, HRC_CSC_DX_REG(j), CSC_DX_MASK,
				       hrc_csc_tables[index][i]);
		}
	}
	return 0;
}

static int __hrc_clear_csc(struct hrc_hw_handle *hrc_hdl)
{
	int i;
	int j;

	for (i = 0; i < CSC_COEFF_CONST_LEN + CSC_CONSTANT_LEN; i++) {
		if (i < CSC_COEFF_CONST_LEN) {
			if (!((i + 1) % 4))
				hrc_write_mask(hrc_hdl, HRC_CSC_COEFF_XX_REG(i), CSC_CX3_MASK, 0);
			else
				hrc_write_mask(hrc_hdl, HRC_CSC_COEFF_XX_REG(i), CSC_CXX_MASK, 0);
		} else {
			j = i - CSC_COEFF_CONST_LEN;
			hrc_write_mask(hrc_hdl, HRC_CSC_DX_REG(j), CSC_DX_MASK, 0);
		}
	}
	return 0;
}

static u32 __hrc_vsu_calc_fir_coef(u32 step)
{
	u32 pt_coef;
	u32 scale_ratio, int_part, float_part, fir_coef_ofst;

	scale_ratio = step >> (SCALER_Y_HSTEP_INT_OFFSET - 3);  /* Y == C */
	int_part = scale_ratio >> 3;
	float_part = scale_ratio & 0x7;
	if (int_part == 0)
		fir_coef_ofst = VSU_ZOOM0_SIZE;
	else if (int_part == 1)
		fir_coef_ofst = VSU_ZOOM0_SIZE + float_part;
	else if (int_part == 2)
		fir_coef_ofst =
		    VSU_ZOOM0_SIZE + VSU_ZOOM1_SIZE + (float_part >> 1);
	else if (int_part == 3)
		fir_coef_ofst =
		    VSU_ZOOM0_SIZE + VSU_ZOOM1_SIZE + VSU_ZOOM2_SIZE;
	else if (int_part == 4)
		fir_coef_ofst = VSU_ZOOM0_SIZE + VSU_ZOOM1_SIZE +
				VSU_ZOOM2_SIZE + VSU_ZOOM3_SIZE;
	else
		fir_coef_ofst = VSU_ZOOM0_SIZE + VSU_ZOOM1_SIZE +
				VSU_ZOOM2_SIZE + VSU_ZOOM3_SIZE +
				VSU_ZOOM4_SIZE;

	pt_coef = fir_coef_ofst * VSU_PHASE_NUM;

	return pt_coef;
}

static int __hrc_config_vsu_y(struct hrc_hw_handle *hrc_hdl, u32 step)
{
	int i;
	u32 pt_coef;

	hrc_write(hrc_hdl, HRC_SCALER_Y_HSTEP_REG, step);
	/* FIXME */
	hrc_write(hrc_hdl, HRC_SCALER_Y_HPHASE_REG, 0);

	pt_coef = __hrc_vsu_calc_fir_coef(step);
	hrc_dbg("vsu[y] step: %d pt_coef: %d\n", step, pt_coef);

	for (i = 0; i < VSU_PHASE_NUM; i++) {
		if (pt_coef + i >= ARRAY_SIZE(lan3coefftab32_left) ||
		    pt_coef + i >= ARRAY_SIZE(lan3coefftab32_right))
			return -EINVAL;

		hrc_write(hrc_hdl, HRC_VSU_Y_COEFF_0_REG + i * 4,
			  lan3coefftab32_left[pt_coef + i]);
		hrc_write(hrc_hdl, HRC_VSU_Y_COEFF_1_REG + i * 4,
			  lan3coefftab32_right[pt_coef + i]);
	}
	return 0;
}

static int __hrc_clear_vsu_y(struct hrc_hw_handle *hrc_hdl)
{
	int i;

	hrc_write(hrc_hdl, HRC_SCALER_Y_HSTEP_REG, 0);
	hrc_write(hrc_hdl, HRC_SCALER_Y_HPHASE_REG, 0);

	for (i = 0; i < VSU_PHASE_NUM; i++) {
		hrc_write(hrc_hdl, HRC_VSU_Y_COEFF_0_REG + i * 4, 0);
		hrc_write(hrc_hdl, HRC_VSU_Y_COEFF_1_REG + i * 4, 0);
	}
	return 0;
}

static int __hrc_config_vsu_c(struct hrc_hw_handle *hrc_hdl, enum hrc_fmt format, u32 step)
{
	int i;
	u32 pt_coef;

	hrc_write(hrc_hdl, HRC_SCALER_C_HSTEP_REG, step);
	/* FIXME */
	hrc_write(hrc_hdl, HRC_SCALER_C_HPHASE_REG, 0);

	pt_coef = __hrc_vsu_calc_fir_coef(step);
	hrc_dbg("vsu[c] step: %d pt_coef: %d\n", step, pt_coef);

	if (format == HRC_FMT_RGB) {
		for (i = 0; i < VSU_PHASE_NUM; i++) {
			if (pt_coef + i >= ARRAY_SIZE(lan3coefftab32_left) ||
			    pt_coef + i >= ARRAY_SIZE(lan3coefftab32_right))
				return -EINVAL;

			hrc_write(hrc_hdl, HRC_VSU_C_COEFF_0_REG + i * 4,
				  lan3coefftab32_left[pt_coef + i]);
			hrc_write(hrc_hdl, HRC_VSU_C_COEFF_1_REG + i * 4,
				  lan3coefftab32_right[pt_coef + i]);
		}
	} else {
		for (i = 0; i < VSU_PHASE_NUM; i++) {
			if (pt_coef + i >= ARRAY_SIZE(bicubic8coefftab32_left) ||
			    pt_coef + i >= ARRAY_SIZE(bicubic8coefftab32_right))
				return -EINVAL;

			hrc_write(hrc_hdl, HRC_VSU_C_COEFF_0_REG + i * 4,
				  bicubic8coefftab32_left[pt_coef + i]);
			hrc_write(hrc_hdl, HRC_VSU_C_COEFF_1_REG + i * 4,
				  bicubic8coefftab32_right[pt_coef + i]);
		}
	}

	return 0;
}

static int __hrc_clear_vsu_c(struct hrc_hw_handle *hrc_hdl)
{
	int i;

	hrc_write(hrc_hdl, HRC_SCALER_C_HSTEP_REG, 0);
	hrc_write(hrc_hdl, HRC_SCALER_C_HPHASE_REG, 0);
	for (i = 0; i < VSU_PHASE_NUM; i++) {
		hrc_write(hrc_hdl, HRC_VSU_C_COEFF_0_REG + i * 4, 0);
		hrc_write(hrc_hdl, HRC_VSU_C_COEFF_1_REG + i * 4, 0);
	}
	return 0;
}

int hrc_hw_v120_config_param(struct hrc_hw_handle *hrc_hdl,
			     struct hrc_input_param input,
			     struct hrc_output_param output)
{
	int ret;
	u64 step;
	u8 csc_en = 0;
	u8 y_hscaler_en = 0;
	u8 c_hscaler_en = 0;
	u32 input_c_width = 0;
	u32 output_c_width = 0;

	/* data_src */
	if (input.data_src == HRC_DATA_SRC_DDR) {
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, DATA_SRC_SEL_MASK, DATA_SRC_DDR);
		hrc_write(hrc_hdl, HRC_IN_Y_BUF_ADDR_REG, input.ddr_addr[0]);
		hrc_write(hrc_hdl, HRC_IN_C_BUF_ADDR_REG, input.ddr_addr[1]);

	} else {
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, DATA_SRC_SEL_MASK, DATA_SRC_HDMI_RX);
	}

	/* count: use defalut value */
	hrc_write_mask(hrc_hdl, HRC_COUNT_REG, RESET_CYCLE_MASK, 0x20);
	hrc_write_mask(hrc_hdl, HRC_COUNT_REG, SELF_SYN_LEN_MASK, 0x20);

	/* field */
	if (input.field_mode == HRC_FIELD_MODE_FIELD)
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, FIELD_MODE_MASK, FIELD_MODE_FIELD);
	else
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, FIELD_MODE_MASK, FIELD_MODE_FRAME);

	hrc_write_mask(hrc_hdl, HRC_CTRL_REG, FIELD_INVERSE_MASK, input.field_inverse);

	if (input.field_order == HRC_FIELD_ORDER_TOP)
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, FIELD_ORDER_MASK, FIELD_ORDER_TOP);
	else
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, FIELD_ORDER_MASK, FIELD_ORDER_BOTTOM);

	/* csc enable/disable */
	if (output.format == HRC_FMT_YUV444_1PLANE) {
		if (input.format == HRC_FMT_YUV444) {
			csc_en = 0;
			hrc_write_mask(hrc_hdl, HRC_CTRL_REG, CSC_EN_MASK, 0);
		} else {
			csc_en = 1;
			hrc_write_mask(hrc_hdl, HRC_CTRL_REG, CSC_EN_MASK, 1);
		}
	} else {
		if (input.format != output.format &&
		    input.format == HRC_FMT_RGB) {
			csc_en = 1;
			hrc_write_mask(hrc_hdl, HRC_CTRL_REG, CSC_EN_MASK, 1);
		} else {
			csc_en = 0;
			hrc_write_mask(hrc_hdl, HRC_CTRL_REG, CSC_EN_MASK, 0);
		}
	}

	/* vsample enable/disable */
	if (input.format != HRC_FMT_YUV420 && output.format == HRC_FMT_YUV420)
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, C_VSAMPLE_EN_MASK, 1);
	else
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, C_VSAMPLE_EN_MASK, 0);

	if (input.width != output.width) {
		y_hscaler_en = 1;
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, Y_HSCALER_EN_MASK, 1);
	} else {
		y_hscaler_en = 0;
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, Y_HSCALER_EN_MASK, 0);
	}

	if (input.height != output.height)
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, DSM_EN_MASK, 1);
	else
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, DSM_EN_MASK, 0);

	/* scaler enable/disable */
	/* RGB/YUV444 -> YUV422/YUV420: width / 2 */
	if ((input.format == HRC_FMT_RGB || input.format == HRC_FMT_YUV444) &&
	    (output.format == HRC_FMT_YUV422 || output.format == HRC_FMT_YUV420)) {
		c_hscaler_en = 1;
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, C_HSCALER_EN_MASK, 1);
	} else {
		c_hscaler_en = 0;
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, C_HSCALER_EN_MASK, 0);
	}

	/* timeout: cycle */
	hrc_write_mask(hrc_hdl, HRC_READY_REG, TIMEOUT_CYCLE_MASK, input.timeout_cycle);

	/* input width and height */
	hrc_write_mask(hrc_hdl, HRC_SIZE_REG, SRC_WIDTH_MASK, input.width - 1);
	hrc_write_mask(hrc_hdl, HRC_SIZE_REG, SRC_HEIGHT_MASK, input.height - 1);

	/* input pixel format */
	if (input.format == HRC_FMT_YUV444)
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, INPUT_FORMAT_MASK, FORMAT_YUV444);
	else if (input.format == HRC_FMT_YUV422)
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, INPUT_FORMAT_MASK, FORMAT_YUV422);
	else if (input.format == HRC_FMT_YUV420)
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, INPUT_FORMAT_MASK, FORMAT_YUV420);
	else
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, INPUT_FORMAT_MASK, FORMAT_RGB);

	/* input bits */
	if (input.depth == HRC_DEPTH_10)
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, IN_BIT_DEPTH_MASK, IN_BIT_DEPTH_10);
	else if (input.depth == HRC_DEPTH_12)
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, IN_BIT_DEPTH_MASK, IN_BIT_DEPTH_12);
	else
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, IN_BIT_DEPTH_MASK, IN_BIT_DEPTH_8);

	/* output bits */
	if (output.depth == HRC_DEPTH_10)
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, OUT_BIT_DEPTH_MASK, OUT_BIT_DEPTH_10);
	else
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, OUT_BIT_DEPTH_MASK, OUT_BIT_DEPTH_8);

	/* 10bit->8bit: use dither */
	if (input.depth > output.depth) {
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, DITHER_EN_MASK, 1);
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, DITHER_MODE_MASK, DITHER_SIERRA_LITE);
	} else {
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, DITHER_EN_MASK, 0);
	}

	/* uncompact: use default value */
	if (input.depth == HRC_DEPTH_10)
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, OUT_UNCOMPACT_MASK, 0);

	/* output width and height (Y channel) */
	hrc_write_mask(hrc_hdl, HRC_SCALER_Y_SIZE_REG, SCALER_Y_OUT_WIDTH_MASK, output.width - 1);
	/* v120 without vscaler! */
	hrc_write_mask(hrc_hdl, HRC_SCALER_Y_SIZE_REG, SCALER_Y_OUT_HEIGHT_MASK, input.height - 1);

	if (input.format == HRC_FMT_RGB || input.format == HRC_FMT_YUV444)
		input_c_width = input.width;
	else
		input_c_width = input.width / 2;

	/* output width and height (C channel) */
	/* RGB/YUV444 -> YUV422/YUV420: width / 2 */
	if ((input.format == HRC_FMT_RGB || input.format == HRC_FMT_YUV444) &&
	    (output.format == HRC_FMT_YUV422 || output.format == HRC_FMT_YUV420))
		output_c_width = output.width / 2;
	else
		output_c_width = output.width;

	/* scaler + YUV422->YUV420  */
	if (y_hscaler_en && (input.format == HRC_FMT_YUV422 && output.format == HRC_FMT_YUV420)) {
		c_hscaler_en = 1;
		hrc_write_mask(hrc_hdl, HRC_CTRL_REG, C_HSCALER_EN_MASK, 1);
		output_c_width = output.width / 2;
	}

	hrc_write_mask(hrc_hdl, HRC_SCALER_C_SIZE_REG, SCALER_C_OUT_WIDTH_MASK, output_c_width - 1);
	/* v120 without vscaler! */
	hrc_write_mask(hrc_hdl, HRC_SCALER_C_SIZE_REG, SCALER_C_OUT_HEIGHT_MASK, input.height - 1);

	/* output pixel format */
	if (output.format == HRC_FMT_YUV444_1PLANE) {
		hrc_write_mask(hrc_hdl, HRC_FMT_REG, OUTPUT_FORMAT_MASK, FORMAT_RGB);
	} else {
		if (output.format == HRC_FMT_YUV444)
			hrc_write_mask(hrc_hdl, HRC_FMT_REG, OUTPUT_FORMAT_MASK, FORMAT_YUV444);
		else if (output.format == HRC_FMT_YUV422)
			hrc_write_mask(hrc_hdl, HRC_FMT_REG, OUTPUT_FORMAT_MASK, FORMAT_YUV422);
		else if (output.format == HRC_FMT_YUV420)
			hrc_write_mask(hrc_hdl, HRC_FMT_REG, OUTPUT_FORMAT_MASK, FORMAT_YUV420);
		else
			hrc_write_mask(hrc_hdl, HRC_FMT_REG, OUTPUT_FORMAT_MASK, FORMAT_RGB);
	}

	/* output stride */
	if (output.format == HRC_FMT_RGB || output.format == HRC_FMT_YUV444_1PLANE) {
		if (output.depth == HRC_DEPTH_8) {
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_Y_STRIDE_MASK, output.width * 3);
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_C_STRIDE_MASK, 0);
		} else if (output.depth == HRC_DEPTH_10) {
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_Y_STRIDE_MASK, output.width * 4);
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_C_STRIDE_MASK, 0);
		}
	} else if (output.format == HRC_FMT_YUV444) {
		if (output.depth == HRC_DEPTH_8) {
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_Y_STRIDE_MASK, output.width);
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_C_STRIDE_MASK, output.width * 2);
		} else if (output.depth == HRC_DEPTH_10) {
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_Y_STRIDE_MASK, output.width * 2);
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_C_STRIDE_MASK, output.width * 4);
		}
	} else {
		if (output.depth == HRC_DEPTH_8) {
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_Y_STRIDE_MASK, output.width);
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_C_STRIDE_MASK, output.width);
		} else if (output.depth == HRC_DEPTH_10) {
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_Y_STRIDE_MASK, output.width * 2);
			hrc_write_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG,
				       OUTPUT_C_STRIDE_MASK, output.width * 2);
		}
	}

	/* random signal control: use default value */
	hrc_write_mask(hrc_hdl, HRC_RSC_REG, RSC_SEED_MASK, 0);
	hrc_write_mask(hrc_hdl, HRC_RSC_REG, RSC_EN_MASK, 0);

	hrc_dbg("csc: %d y_hscaler: %d c_hscaler: %d\n", csc_en, y_hscaler_en, c_hscaler_en);

	/* csc */
	if (csc_en) {
		ret = __hrc_config_csc(hrc_hdl, input.cs, input.quantization,
				       output.cs, output.quantization);
		if (ret)
			return ret;
	} else {
		__hrc_clear_csc(hrc_hdl);
	}

	/* scaler */
	if (y_hscaler_en) {
		step = (u64)input.width << SCALER_Y_HSTEP_INT_OFFSET;
		do_div(step, output.width);
		ret = __hrc_config_vsu_y(hrc_hdl, step);
		if (ret)
			return ret;
	} else {
		__hrc_clear_vsu_y(hrc_hdl);
	}

	if (c_hscaler_en) {
		step = (u64)input_c_width << SCALER_C_HSTEP_INT_OFFSET;
		do_div(step, output_c_width);
		ret = __hrc_config_vsu_c(hrc_hdl, input.format, step);
		if (ret)
			return ret;
	} else {
		__hrc_clear_vsu_c(hrc_hdl);
	}

	return 0;
}

int hrc_hw_v120_refresh_output_address(struct hrc_hw_handle *hrc_hdl,
				       struct hrc_output_param output)
{
	hrc_write(hrc_hdl, HRC_OUT_Y_BUF_LADDR_REG, output.out_addr[0][0]);
	hrc_write_mask(hrc_hdl, HRC_OUT_Y_BUF_HADDR_REG,
		       OUTPUT_Y_BUF_HADDR_MASK, output.out_addr[0][1]);

	hrc_write(hrc_hdl, HRC_OUT_C_BUF_LADDR_REG, output.out_addr[1][0]);
	hrc_write_mask(hrc_hdl, HRC_OUT_C_BUF_HADDR_REG,
		       OUTPUT_C_BUF_HADDR_MASK, output.out_addr[1][1]);
	return 0;
}

int hrc_hw_v120_dump(struct hrc_hw_handle *hrc_hdl, char *buf, int n)
{
	const char * const src_name[] = {"HDMI", "DDR"};
	const char * const field_mode_name[] = {"FRAME", "FIELD"};
	const char * const field_order_name[] = {"BOTTOM", "TOP"};
	const char * const fmt_name[] = {"RGB888", "YUV444", "YUV422", "YUV420"};
	const char * const depth_name[] = {"8BITS", "10BITS", "12BITS"};

#define SHOW_NAME(x, i) ((i) < ARRAY_SIZE(x) ? x[(i)] : "UNKNOWN")
#define SHOW_BOOL(i)	((i) ? "TRUE" : "FALSE")

	n += sprintf(buf + n, "\n[VERSION]\n");
	n += sprintf(buf + n, "  - hw: v120\n");

	n += sprintf(buf + n, "\n[CTRL]\n");
	n += sprintf(buf + n, "  - data_src: %s\n",
		     SHOW_NAME(src_name,
			       hrc_read_mask(hrc_hdl, HRC_CTRL_REG, DATA_SRC_SEL_MASK)));
	n += sprintf(buf + n, "  - field mode: %s inverse: %s order: %s\n",
		     SHOW_NAME(field_mode_name,
			       hrc_read_mask(hrc_hdl, HRC_CTRL_REG, FIELD_MODE_MASK)),
		     SHOW_BOOL(hrc_read_mask(hrc_hdl, HRC_CTRL_REG, FIELD_INVERSE_MASK)),
		     SHOW_NAME(field_order_name,
			       hrc_read_mask(hrc_hdl, HRC_CTRL_REG, FIELD_ORDER_MASK)));
	n += sprintf(buf + n, "  - csc: %d c_vsample: %d y_hscaler: %d c_hscaler: %d\n",
		     hrc_read_mask(hrc_hdl, HRC_CTRL_REG, CSC_EN_MASK),
		     hrc_read_mask(hrc_hdl, HRC_CTRL_REG, C_VSAMPLE_EN_MASK),
		     hrc_read_mask(hrc_hdl, HRC_CTRL_REG, Y_HSCALER_EN_MASK),
		     hrc_read_mask(hrc_hdl, HRC_CTRL_REG, C_HSCALER_EN_MASK));
	n += sprintf(buf + n, "  - reset: %d self_vsync: %d timeout: %d\n",
		     hrc_read_mask(hrc_hdl, HRC_COUNT_REG, RESET_CYCLE_MASK),
		     hrc_read_mask(hrc_hdl, HRC_COUNT_REG, SELF_SYN_LEN_MASK),
		     hrc_read_mask(hrc_hdl, HRC_READY_REG, TIMEOUT_CYCLE_MASK));
	n += sprintf(buf + n, "  - dsm: %d dither: %d dither_mode: %d\n",
		     hrc_read_mask(hrc_hdl, HRC_CTRL_REG, DSM_EN_MASK),
		     hrc_read_mask(hrc_hdl, HRC_CTRL_REG, DITHER_EN_MASK),
		     hrc_read_mask(hrc_hdl, HRC_FMT_REG, DITHER_MODE_MASK));

	n += sprintf(buf + n, "\n[INPUT]\n");
	n += sprintf(buf + n, "  - width: %d height: %d\n",
		     hrc_read_mask(hrc_hdl, HRC_SIZE_REG, SRC_WIDTH_MASK),
		     hrc_read_mask(hrc_hdl, HRC_SIZE_REG, SRC_HEIGHT_MASK));
	n += sprintf(buf + n, "  - format: %s depth: %s\n",
		     SHOW_NAME(fmt_name,
			       hrc_read_mask(hrc_hdl, HRC_FMT_REG, INPUT_FORMAT_MASK)),
		     SHOW_NAME(depth_name,
			       hrc_read_mask(hrc_hdl, HRC_FMT_REG, IN_BIT_DEPTH_MASK)));

	n += sprintf(buf + n, "\n[OUTPUT]\n");
	n += sprintf(buf + n, "  - [Y Channel]:\n");
	n += sprintf(buf + n, "    - width: %d height: %d stride: %d\n",
		     hrc_read_mask(hrc_hdl, HRC_SCALER_Y_SIZE_REG, SCALER_Y_OUT_WIDTH_MASK),
		     hrc_read_mask(hrc_hdl, HRC_SCALER_Y_SIZE_REG, SCALER_Y_OUT_HEIGHT_MASK),
		     hrc_read_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG, OUTPUT_Y_STRIDE_MASK));
	n += sprintf(buf + n, "    - h_step_int: %d h_step_frac: %d\n",
		     hrc_read_mask(hrc_hdl, HRC_SCALER_Y_HSTEP_REG, SCALER_Y_HSTEP_INT_MASK),
		     hrc_read_mask(hrc_hdl, HRC_SCALER_Y_HSTEP_REG, SCALER_Y_HSTEP_FRAC_MASK));
	n += sprintf(buf + n, "    - h_phase_int: %d h_phase_frac: %d\n",
		     hrc_read_mask(hrc_hdl, HRC_SCALER_Y_HPHASE_REG, SCALER_Y_HPHASE_INT_MASK),
		     hrc_read_mask(hrc_hdl, HRC_SCALER_Y_HPHASE_REG, SCALER_Y_HPHASE_FRAC_MASK));
	n += sprintf(buf + n, "  - [C Channel]:\n");
	n += sprintf(buf + n, "    - width: %d height: %d stride: %d\n",
		     hrc_read_mask(hrc_hdl, HRC_SCALER_C_SIZE_REG, SCALER_C_OUT_WIDTH_MASK),
		     hrc_read_mask(hrc_hdl, HRC_SCALER_C_SIZE_REG, SCALER_C_OUT_HEIGHT_MASK),
		     hrc_read_mask(hrc_hdl, HRC_OUT_BUF_STRIDE_REG, OUTPUT_C_STRIDE_MASK));
	n += sprintf(buf + n, "    - h_step_int: %d h_step_frac: %d\n",
		     hrc_read_mask(hrc_hdl, HRC_SCALER_C_HSTEP_REG, SCALER_C_HSTEP_INT_MASK),
		     hrc_read_mask(hrc_hdl, HRC_SCALER_C_HSTEP_REG, SCALER_C_HSTEP_FRAC_MASK));
	n += sprintf(buf + n, "    - h_phase_int: %d h_phase_frac: %d\n",
		     hrc_read_mask(hrc_hdl, HRC_SCALER_C_HPHASE_REG, SCALER_C_HPHASE_INT_MASK),
		     hrc_read_mask(hrc_hdl, HRC_SCALER_C_HPHASE_REG, SCALER_C_HPHASE_FRAC_MASK));
	n += sprintf(buf + n, "  - format: %s depth: %s\n",
		     SHOW_NAME(fmt_name,
			       hrc_read_mask(hrc_hdl, HRC_FMT_REG, OUTPUT_FORMAT_MASK)),
		     SHOW_NAME(depth_name,
			       hrc_read_mask(hrc_hdl, HRC_FMT_REG, OUT_BIT_DEPTH_MASK)));

	return n;
}

bool hrc_hw_v120_check_size(struct hrc_hw_handle *hrc_hdl, u32 input_width, u32 input_height,
			    u32 output_width, u32 output_height)
{
	/* width scale down (2x) */
	if (input_width != output_width && input_width != output_width * 2)
		return false;

	/* height scale down (2x) */
	if (input_height != output_height && input_height != output_height * 2)
		return false;

	return true;
}
