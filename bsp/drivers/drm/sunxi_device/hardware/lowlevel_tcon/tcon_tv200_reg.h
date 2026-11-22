/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs display driver.
 *
 * Copyright (C) 2016 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */

#ifndef __TCON_TV200_REG_H__
#define __TCON_TV200_REG_H__

#include <linux/types.h>

/*
 * detail information of registers
 */

union tcon_tv_gctl_reg_t {
	u32 dwval;
	struct {
		u32 timing_mode_sel:1;
		u32 res0:3;
		u32 pixel_mode:2;
		u32 res1:25;
		u32 frm_sync_mode_en:1;
	} bits;
};

union tcon_tv_gint0_reg_t {
	u32 dwval;
	struct {
		u32 tcon_irq_flag:16;
		u32 tcon_irq_en:16;
	} bits;
};

union tcon_tv_gint1_reg_t {
	u32 dwval;
	struct {
		u32 tv_line_int_num_0:16;
		u32 tv_line_int_num_1:16;
	} bits;
};

union tcon_tv_gint2_reg_t {
	u32 dwval;
	struct {
		u32 tv_line_int_num_2:12;
		u32 tv_line_int_num_3:12;
	} bits;
};

union tcon_tv_src_ctl_reg_t {
	u32 dwval;
	struct {
		u32 vdbist_mode:1;
		u32 src_sel:2;
		u32 res0:29;
	} bits;
};

union tcon_tv_ctl_reg_t {
	u32 dwval;
	struct {
		u32 res0:4;
		u32 start_delay:16;
		u32 res1:11;
		u32 tcon_tv_en:1;
	} bits;
};

union tcon_tv_basic1_reg_t {
	u32 dwval;
	struct {
#if (IS_ENABLED(CONFIG_ARCH_SUN60IW2)) || IS_ENABLED(CONFIG_ARCH_SUN65IW1) \
	|| IS_ENABLED(CONFIG_ARCH_SUN55IW7)
		u32 vt:17;
		u32 res0:14;
		u32 vic39:1;
#else
		u32 ls_yo:12;
		u32 res0:4;
		u32 ls_xo:12;
		u32 res1:4;
#endif
	} bits;
};

union tcon_tv_basic2_reg_t {
	u32 dwval;
	struct {
		u32 yo:15;
		u32 res0:1;
		u32 xo:15;
		u32 res1:1;
	} bits;
};

union tcon_tv_basic3_reg_t {
	u32 dwval;
	struct {
		u32 hbp:15;
		u32 res0:1;
		u32 ht:16;
	} bits;
};

union tcon_tv_basic4_reg_t {
	u32 dwval;
	struct {
		u32 vbp:15;
		u32 res0:17;
	} bits;
};

union tcon_tv_basic5_reg_t {
	u32 dwval;
	struct {
		u32 vspw:12;
		u32 res0:4;
		u32 hspw:12;
		u32 res1:4;
	} bits;
};

union tcon_tv_ps_sync_reg_t {
	u32 dwval;
	struct {
		u32 sync_y:16;
		u32 sync_x:16;
	} bits;
};

union tcon_tv_io_pol_reg_t {
	u32 dwval;
	struct {
		u32 data_inv:24;
		u32 io0_inv:1;
		u32 io1_inv:1;
		u32 io2_inv:1;
		u32 io3_inv:1;
		u32 res0:4;
	} bits;
};

union tcon_tv_io_tri_reg_t {
	u32 dwval;
	struct {
		u32 data_output_tri_en:24;
		u32 io0_output_tri_en:1;
		u32 io1_output_tri_en:1;
		u32 io2_output_tri_en:1;
		u32 io3_output_tri_en:1;
		u32 res0:4;
	} bits;
};

union tcon_ecc_fifo_reg_t {
	u32 dwval;
	struct {
		u32 ecc_fifo_setting:8;
		u32 ecc_fifo_blank_en:1;
		u32 res0:7;
		u32 ecc_fifo_err_bits:8;
		u32 res1:6;
		u32 ecc_fifo_err_flag:1;
		u32 ecc_fifo_bist_en:1;
	} bits;
};

union tcon_debug_reg_t {
	u32 dwval;
	struct {
		u32 tcon_tv_current_line:16;
		u32 res0:12;
		u32 tcon_tv_field_polarity:1;
		u32 lostwarn:1;
		u32 tcon_tv_fifo_under_flow:1;
		u32 res1:1;
	} bits;
};

union tcon_ceu_ctl_reg_t {
	u32 dwval;
	struct {
		u32 res0:31;
		u32 ceu_en:1;
	} bits;
};

union tcon_ceu_coef_mul_reg_t {
	u32 dwval;
	struct {
		u32 value:13;
		u32 res0:19;
	} bits;
};

union tcon_ceu_coef_add_reg_t {
	u32 dwval;
	struct {
		u32 value:19;
		u32 res0:13;
	} bits;
};

union tcon_ceu_coef_rang_reg_t {
	u32 dwval;
	struct {
		u32 max:8;
		u32 res0:8;
		u32 min:8;
		u32 res1:8;
	} bits;
};


union tcon_safe_period_reg_t {
	u32 dwval;
	struct {
		u32 safe_period_mode:2;
		u32 res0:14;
		u32 safe_period_line_num_max:16;
	} bits;
};

union tcon_safe_period1_reg_t {
	u32 dwval;
	struct {
		u32 safe_period_line_num_min:16;
		u32 res0:16;
	} bits;
};

union tcon_tv_fill_ctl_reg_t {
	u32 dwval;
	struct {
		u32 res0:31;
		u32 tcon_tv_fill_en:1;
	} bits;
};

union tcon_tv_fill_begin_reg_t {
	u32 dwval;
	struct {
		u32 fill_begin:16;
		u32 res0:16;
	} bits;
};

union tcon_tv_fill_end_reg_t {
	u32 dwval;
	struct {
		u32 fill_end:16;
		u32 res0:16;
	} bits;
};

union tcon_tv_fill_data_high1_reg_t {
	u32 dwval;
	struct {
		u32 fill_value1:16;
		u32 fill_value2:16;
	} bits;
};

union tcon_tv_fill_data_high2_reg_t {
	u32 dwval;
	struct {
		u32 fill_value3 :16;
		u32 res         :16;
	} bits;
};

union tcon_tv_reservd_reg_t {
	u32 dwval;
	struct {
		u32 res0;
	} bits;
};

union tcon_tv_fill_data_reg_t {
	u32 dwval;
	struct {
		u32 fill_value:31;
	} bits;
};

union tv_data_io_pol0_reg_t {
	u32 dwval;
	struct {
		u32 g_y_ch_data_inv:16;
		u32 r_cb_ch_data_inv:16;
	} bits;
};

union tv_data_io_pol1_reg_t {
	u32 dwval;
	struct {
		u32 res0:16;
		u32 b_cr_ch_data_inv:16;
	} bits;
};

union tv_data_io_tri0_reg_t {
	u32 dwval;
	struct {
		u32 g_y_ch_data_out_tri_en:16;
		u32 r_cb_ch_data_out_tri_en:16;
	} bits;
};

union tv_data_io_tri1_reg_t {
	u32 dwval;
	struct {
		u32 res0:16;
		u32 b_cr_ch_data_out_tri_en:16;
	} bits;
};

union tv_pixel_depth_mode_reg_t {
	u32 dwval;
	struct {
		u32 pixel_depth : 3;  /* [2:0] */
		u32 res0        : 1;  /* [3:3] */
		u32 ipi_format  : 3;  /* [6:4] */
		u32 res1        : 1;  /* [7:7] */
		u32 field_line  : 16; /* [23:8] */
		u32 res2        : 6;  /* [29:24] */
		u32 field_pol   : 1;  /* [30:30] */
		u32 field_en    : 1;  /* [31:31] */
	} bits;
};

union tv_vrr_ctrl_reg_t {
	u32 dwval;
	struct {
		u32 vrr_en   : 1; /* [0:0] */
		u32 res0     : 15;
		u32 jump_cmd : 1; /* [16:16] */
		u32 res1     :15;
	} bits;
};

union tv_vrr_basic_timing0_reg_t {
	u32 dwval;
	struct {
		u32 tv_vtt_min : 17; /* [16:0] */
		u32 res       : 15;
	} bits;
};

union tv_vrr_basic_timing1_reg_t {
	u32 dwval;
	struct {
		u32 tv_vtt_max : 17; /* [16:0] */
		u32 res       : 15;
	} bits;
};

union tv_vrr_basic_timing2_reg_t {
	u32 dwval;
	struct {
		u32 time_for_de : 16; /* [15:0] */
		u32 res         : 15;
	} bits;
};

union tv_vrr_vfront_porch_status_reg_t {
	u32 dwval;
	struct {
		u32 vfront_actual : 16; /* [15:0] */
		u32 res           : 16;
	} bits;
};

struct tcon_tv_reg {
	/* 0x00 - 0x0c */
	union tcon_tv_gctl_reg_t tcon_gctl;
	union tcon_tv_gint0_reg_t tcon_gint0;
	union tcon_tv_gint1_reg_t tcon_gint1;
	union tcon_tv_gint1_reg_t tcon_gint2;
	/* 0x10 - 0x1c */
	union tcon_tv_reservd_reg_t tcon_reg010[12];
	/* 0x40 - 0x4c */
	union tcon_tv_src_ctl_reg_t tcon_tv_src_ctl;
	union tcon_tv_reservd_reg_t tcon_reg044[3];
	/* 0x50 - 0x8c */
	union tcon_tv_reservd_reg_t tcon_reg050[12];
	/* 0x80 - 0x8c */
	union tcon_tv_reservd_reg_t tcon_reg080;
	union tcon_tv_reservd_reg_t tcon_reg084;
	union tcon_tv_io_pol_reg_t tcon_tv_io_pol;
	union tcon_tv_io_tri_reg_t tcon_tv_io_tri;
	/* 0x90 - 0x9c */
	/* regs which is from 0x90 to 0xfb are no longer exist */
	union tcon_tv_ctl_reg_t tcon_tv_ctl;
	union tcon_tv_reservd_reg_t tcon_reg094;
	union tcon_tv_basic1_reg_t tcon_tv_basic1;
	union tcon_tv_basic2_reg_t tcon_tv_basic2;
	/* 0xa0 - 0xac */
	union tcon_tv_basic3_reg_t tcon_tv_basic3;
	union tcon_tv_basic4_reg_t tcon_tv_basic4;
	union tcon_tv_basic5_reg_t tcon_tv_basic5;
	union tcon_tv_reservd_reg_t tcon_reg0ac;
	/* 0xb0 - 0xec */
	union tcon_tv_ps_sync_reg_t tcon_tv_ps_ctl;
	union tcon_tv_reservd_reg_t tcon_reg0b4[15];
	/* 0xf0 - 0xfc */
	union tcon_tv_reservd_reg_t tcon_reg0f0[3];
	union tcon_debug_reg_t tcon_debug;
	/* 0x100 - 0x10c */
	union tcon_ceu_ctl_reg_t tcon_ceu_ctl;
	union tcon_tv_reservd_reg_t tcon_reg104[3];
	/* 0x110 - 0x11c */
	union tcon_ceu_coef_mul_reg_t tcon_ceu_coef_rr;
	union tcon_ceu_coef_mul_reg_t tcon_ceu_coef_rg;
	union tcon_ceu_coef_mul_reg_t tcon_ceu_coef_rb;
	union tcon_ceu_coef_add_reg_t tcon_ceu_coef_rc;
	/* 0x120 - 0x12c */
	union tcon_ceu_coef_mul_reg_t tcon_ceu_coef_gr;
	union tcon_ceu_coef_mul_reg_t tcon_ceu_coef_gg;
	union tcon_ceu_coef_mul_reg_t tcon_ceu_coef_gb;
	union tcon_ceu_coef_add_reg_t tcon_ceu_coef_gc;
	/* 0x130 - 0x13c */
	union tcon_ceu_coef_mul_reg_t tcon_ceu_coef_br;
	union tcon_ceu_coef_mul_reg_t tcon_ceu_coef_bg;
	union tcon_ceu_coef_mul_reg_t tcon_ceu_coef_bb;
	union tcon_ceu_coef_add_reg_t tcon_ceu_coef_bc;
	/* 0x140 - 0x14c */
	union tcon_ceu_coef_rang_reg_t tcon_ceu_coef_rv;
	union tcon_ceu_coef_rang_reg_t tcon_ceu_coef_gv;
	union tcon_ceu_coef_rang_reg_t tcon_ceu_coef_bv;
	union tcon_tv_reservd_reg_t tcon_reg14c;
	/* 0x150 - 0x15c */
	union tcon_tv_reservd_reg_t tcon_reg150[40];
	/* 0x1f0 - 0x1fc */
	union tcon_safe_period_reg_t tcon_volume_ctl;
	union tcon_safe_period1_reg_t tcon_volume_ctl1;
	union tcon_tv_reservd_reg_t tcon_reg1f4[2];
	/* 0x200 - 0x2fc */
	union tcon_tv_reservd_reg_t tcon_reg200[64];
	/* 0x300 - 0x30c */
	union tcon_tv_fill_ctl_reg_t tcon_fill_ctl;
	union tcon_tv_fill_begin_reg_t tcon_fill_start0;
	union tcon_tv_fill_end_reg_t tcon_fill_end0;
	union tcon_tv_fill_data_reg_t tcon_fill_data0;
	/* 0x310 - 0x31c */
	union tcon_tv_fill_begin_reg_t tcon_fill_start1;
	union tcon_tv_fill_end_reg_t tcon_fill_end1;
	union tcon_tv_fill_data_reg_t tcon_fill_data1;
	union tcon_tv_fill_begin_reg_t tcon_fill_start2;
	/* 0x320 - 0x32c */
	union tcon_tv_fill_end_reg_t tcon_fill_end2;
	union tcon_tv_fill_data_reg_t tcon_fill_data2;
	union tcon_tv_fill_data_high1_reg_t tcon_fill_data_high1;
	union tcon_tv_fill_data_high2_reg_t tcon_fill_data_high2;
	/* 0x330 - 0x33C */
	union tv_data_io_pol0_reg_t tv_data_io_pol0;
	union tv_data_io_pol1_reg_t tv_data_io_pol1;
	union tv_data_io_tri0_reg_t tv_data_io_tri0;
	union tv_data_io_tri1_reg_t tv_data_io_tri1;
	/* 0x340 - 0x34C */
	union tv_pixel_depth_mode_reg_t pixel_depth_mode;
	union tcon_tv_reservd_reg_t tcon_reg344[3];
	/* 0x350 - 0x3FC */
	union tcon_tv_reservd_reg_t tcon_reg350[45];
	/* 0x400 - 0x40C */
	union tv_vrr_ctrl_reg_t             tv_vrr_ctrl;
	union tv_vrr_basic_timing0_reg_t    tv_vrr_timing0;
	union tv_vrr_basic_timing1_reg_t    tv_vrr_timing1;
	union tv_vrr_basic_timing2_reg_t    tv_vrr_timing2;
	/* 0x410 - 0x41C */
	union tv_vrr_vfront_porch_status_reg_t  tv_vrr_vfront_status;
	union tcon_tv_reservd_reg_t             tcon_reg414[3];
};

#endif
