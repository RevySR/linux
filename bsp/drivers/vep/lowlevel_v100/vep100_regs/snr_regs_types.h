// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __SNR_REGS_TYPES_H
#define __SNR_REGS_TYPES_H

union SNR_CTL_REG {
	__u32 dwval;
	struct {
		__u32 snr_en : 1;
		__u32 res0 : 3;
		__u32 bnr_en : 1;
		__u32 res1 : 3;
		__u32 wnr_en : 1;
		__u32 res2 : 3;
		__u32 mnr_en : 1;
		__u32 res3 : 3;
		__u32 demo_en : 1;
		__u32 res4 : 3;
		__u32 mnr_grad44_en : 1;
		__u32 res5 : 11;
	} bits;
};

union SNR_WNR_MNR_BLEND_REG {
	__u32 dwval;
	struct {
		__u32 wnr_two_taps_adj_en : 1;
		__u32 res0 : 3;
		__u32 wnr_sel_tap3 : 1;
		__u32 res1 : 3;
		__u32 wnr_texture_protect_en : 1;
		__u32 res2 : 3;
		__u32 wnr_line_detail_protect_en : 1;
		__u32 res3 : 3;
		__u32 wnr_color_protect_en : 1;
		__u32 res4 : 3;
		__u32 mnr_sel_tap3 : 1;
		__u32 res5 : 3;
		__u32 mnr_two_taps_adj_en : 1;
		__u32 res6 : 3;
		__u32 skin_en : 1;
		__u32 res7 : 3;
	} bits;
};

union SNR_BIGLDR_REG {
	__u32 dwval;
	struct {
		__u32 bigldr_th : 10;
		__u32 res0 : 22;
	} bits;
};

union SNR_WNR_NOISE_GAIN_REG {
	__u32 dwval;
	struct {
		__u32 wnr_white_noise_level : 4;
		__u32 res0 : 28;

	} bits;
};

union SNR_GRAD_DTL_REG {
	__u32 dwval;
	struct {
		__u32 grad44_diff_coring : 8;
		__u32 glb_dtl_th : 8;
		__u32 res0 : 16;
	} bits;
};

union XTH83_REG {
	__u32 dwval;
	struct {
		__u32 x0 : 8;
		__u32 x1 : 8;
		__u32 x2 : 8;
		__u32 res0 : 8;
	} bits;
};

union YTH43_REG {
	__u32 dwval;
	struct {
		__u32 y0 : 4;
		__u32 y1 : 4;
		__u32 y2 : 4;
		__u32 res0 : 20;
	} bits;
};

union GRAD44_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 8;
		__u32 res0 : 8;
		__u32 slp1 : 8;
		__u32 res1 : 8;
	} bits;
};

union SNR_BLACK_RANGE_REG {
	__u32 dwval;
	struct {
		__u32 min_y_pos : 8;
		__u32 max_y_pos : 8;
		__u32 min_x_pos : 8;
		__u32 max_x_pos : 8;

	} bits;
};

union SNR_BLACK_TH_REG {
	__u32 dwval;
	struct {
		__u32 max_y_th : 10;
		__u32 res0 : 6;
		__u32 min_y_th : 8;
		__u32 res1 : 8;
	} bits;
};

union SNR_WNR_WEIGHT_REG {
	__u32 dwval;
	struct {
		__u32 tap3_c1 : 2;
		__u32 res0 : 2;
		__u32 tap3_c2 : 2;
		__u32 res1 : 2;
		__u32 tap5_c1 : 2;
		__u32 res2 : 2;
		__u32 tap5_c2 : 2;
		__u32 res3 : 2;
		__u32 tap5_c3 : 2;
		__u32 res4 : 2;
		__u32 tap5_c4 : 2;
		__u32 res5 : 2;
		__u32 tap5_c5 : 2;
		__u32 res6 : 2;
	} bits;
};

union XTH84_REG {
	__u32 dwval;
	struct {
		__u32 x0 : 8;
		__u32 x1 : 8;
		__u32 x2 : 8;
		__u32 x3 : 8;
	} bits;
};

union YTH44_REG {
	__u32 dwval;
	struct {
		__u32 y0 : 4;
		__u32 y1 : 4;
		__u32 y2 : 4;
		__u32 y3 : 4;
		__u32 res0 : 16;
	} bits;
};

union WNR_TAP3_SLP {
	__u32 dwval;
	struct {
		__u32 slp0 : 10;
		__u32 res0 : 6;
		__u32 slp1 : 10;
		__u32 res1 : 6;
	} bits;
};

union WNR_TAP3_SLP2 {
	__u32 dwval;
	struct {
		__u32 slp2 : 10;
		__u32 res0 : 22;
	} bits;
};

union SNR_WNR_TEXTURE_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 8;
		__u32 slp1 : 8;
		__u32 slp2 : 8;
		__u32 res0 : 8;
	} bits;
};

union YTH54_REG {
	__u32 dwval;
	struct {
		__u32 y0 : 5;
		__u32 res0 : 3;
		__u32 y1 : 5;
		__u32 res1 : 3;
		__u32 y2 : 5;
		__u32 res2 : 3;
		__u32 y3 : 5;
		__u32 res3 : 3;
	} bits;
};

union XTHA2_REG {
	__u32 dwval;
	struct {
		__u32 x0 : 10;
		__u32 res0 : 6;
		__u32 x1 : 10;
		__u32 res1 : 6;
	} bits;
};

union SNR_WNR_WEAK_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 8;
		__u32 slp1 : 8;
		__u32 slp2 : 9;
		__u32 res1 : 7;
	} bits;
};

union SNR_WNR_ANGLE_SLP_REG{
	__u32 dwval;
	struct {
		__u32 slp0 : 7;
		__u32 res0 : 9;
		__u32 slp1 : 7;
		__u32 res1 : 9;
	} bits;
};

union XTHA3_REG {
	__u32 dwval;
	struct {
		__u32 x0 : 10;
		__u32 x1 : 10;
		__u32 x2 : 10;
		__u32 res0 : 2;
	} bits;
};

union SNR_MNR_TAP5_COEF_REG {
	__u32 dwval;
	struct {
		__u32 c1 : 2;
		__u32 res0 : 2;
		__u32 c2 : 2;
		__u32 res1 : 2;
		__u32 c3 : 2;
		__u32 res2 : 2;
		__u32 c4 : 2;
		__u32 res3 : 2;
		__u32 c5 : 2;
		__u32 res4 : 2;
		__u32 c6 : 2;
		//__u32 c7 : 4;
		__u32 res5 : 10;
	} bits;
};

union XTH93_REG {
	__u32 dwval;
	struct {
		__u32 x0 : 9;
		__u32 x1 : 9;
		__u32 res0 : 2;
		__u32 x2 : 9;
		__u32 res1 : 3;
	} bits;
};

union SNR_MNR_FILTER5_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 11;
		__u32 res0 : 5;
		__u32 slp1 : 11;
		__u32 res1 : 5;
	} bits;
};

union SNR_MNR_TAP3_COEF_REG {
	__u32 dwval;
	struct {
		__u32 c1 : 2;
		__u32 res0 : 2;
		__u32 c2 : 2;
		__u32 res1 : 2;
		//__u32 c3 : 4;
		__u32 res2 : 24;
	} bits;
};

union SNR_MNR_GAIN_REG {
	__u32 dwval;
	struct {
		__u32 mnr_block_noise_gain : 4;
		__u32 res0 : 4;
		__u32 mnr_dtl_ldr_gain : 5;
		__u32 res1 : 3;
		//__u32 detailed_fig_gain : 5;
		__u32 res2 : 11;
	} bits;
};

union YTH53_REG {
	__u32 dwval;
	struct {
		__u32 y0 : 5;
		__u32 res0 : 3;
		__u32 y1 : 5;
		__u32 res1 : 3;
		__u32 y2 : 5;
		__u32 res2 : 11;
	} bits;
};

union SNR_MNR_MOS_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 6;
		__u32 res0 : 10;
		__u32 slp1 : 6;
		__u32 res1 : 10;
	} bits;
};

union  SNR_MNR_LOCLDR_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 8;
		__u32 res0 : 8;
		__u32 slp1 : 8;
		__u32 res1 : 8;
	} bits;
};

union  WMNR_MAX_GAIN_UV_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 8;
		__u32 res0 : 8;
		__u32 slp1 : 8;
		__u32 res1 : 8;
	} bits;
};

union SNR_BNR_GRAD_TH_REG {
	__u32 dwval;
	struct {
		__u32 bnr_y2d1_max_th : 7;
		__u32 res0 : 1;
		__u32 bnr_y1d1_coring : 5;
		__u32 res1 : 3;
		__u32 bnr_contin_th1 : 7;
		__u32 res2 : 1;
		__u32 bnr_contin_th2 : 7;
		__u32 res3 : 1;
	} bits;
};

union SNR_BNR_GRAD_CORING_XTH_REG {
	__u32 dwval;
	struct {
		__u32 bnr_coring_th1 : 4;
		__u32 bnr_coring_th2 : 4;
		__u32 x0 : 7;
		__u32 res0 : 1;
		__u32 x1 : 7;
		__u32 res1 : 1;
		__u32 x2 : 7;
		__u32 res2 : 1;

	} bits;
};

union YTH73_REG {
	__u32 dwval;
	struct {
		__u32 y0 : 7;
		__u32 res0 : 1;
		__u32 y1 : 7;
		__u32 res1 : 1;
		__u32 y2 : 7;
		__u32 res2 : 9;
	} bits;
};

union SNR_BNR_GRAD_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 10;
		__u32 res0 : 6;
		__u32 slp1 : 10;
		__u32 res1 : 6;
	} bits;
};

union SNR_BNR_SUM_REG {
	__u32 dwval;
	struct {
		__u32 bnr_summer_valid_begin : 7;
		__u32 res0 : 9;
		__u32 bnr_summer_valid_end : 7;
		__u32 res1 : 9;
	} bits;
};

union SNR_BNR_LOWBIT_TH_REG1 {
	__u32 dwval;
	struct {
		__u32 bnr_y2d1_lowbit_max_th : 8;
		__u32 bnr_y1d1_lowbit_coring : 4;
		__u32 bnr_lowbit_cnt_th : 3;
		__u32 res0 : 1;
		__u32 bnr_lowbit_min_th : 6;
		__u32 res1 : 2;
		__u32 bnr_lowbit_max_th : 6;
		__u32 res2 : 2;
	} bits;
};

union SNR_BNR_LOWBIT_TH_REG2 {
	__u32 dwval;
	struct {
		__u32 bnr_y2d2_lowbit_max_th : 8;
		__u32 bnr_y1d2_lowbit_coring : 4;
		__u32 res0 : 20;
	} bits;
};

union SNR_BNR_Y2D1_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 15;
		__u32 res0 : 1;
		__u32 slp1 : 15;
		__u32 res1 : 1;
	} bits;
};

union SNR_BNR_Y2D2_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 15;
		__u32 res0 : 1;
		__u32 slp1 : 15;
		__u32 res1 : 1;
	} bits;
};

union YTH84_REG {
	__u32 dwval;
	struct {
		__u32 y0 : 8;
		__u32 y1 : 8;
		__u32 y2 : 8;
		__u32 y3 : 8;
	} bits;
};

union SNR_BNR_TEX_GAIN_SLP_REG1 {
	__u32 dwval;
	struct {
		__u32 slp0 : 10;
		__u32 res0 : 6;
		__u32 slp1 : 10;
		__u32 res1 : 6;
	} bits;
};

union SNR_BNR_TEX_GAIN_SLP_REG2 {
	__u32 dwval;
	struct {
		__u32 slp2 : 10;
		__u32 res0 : 22;
	} bits;
};

union SNR_BNR_MFILTER_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 8;
		__u32 slp1 : 8;
		__u32 slp2 : 8;
		__u32 res0 : 8;

	} bits;
};

union SNR_BNR_TFILTER_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 8;
		__u32 slp1 : 8;
		__u32 slp2 : 8;
		__u32 res0 : 8;

	} bits;
};

union SNR_BNR_BLD_REG {
	__u32 dwval;
	struct {
		__u32 bnr_mfilter_sel_tap5 : 1;
		__u32 res0 : 3;
		__u32 bnr_tfilter_sel_tap3 : 1;
		__u32 res1 : 3;
		__u32 bnr_tfilter_motion_blend_en : 1;
		__u32 res2 : 7;
		__u32 bnr_tfilter_motion_blend_gain : 4;
		__u32 bnr_max_distance : 3;
		__u32 res3 : 9;
	} bits;
};

union BNR_MAX_GAIN_UV_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp0 : 6;
		__u32 res0 : 2;
		__u32 slp1 : 6;
		__u32 res1 : 18;
	} bits;
};

union SNR_BLK_NOISE_REG {
	__u32 dwval;
	struct {
		__u32 bnr_blk_lowbit_str : 5;
		__u32 res0 : 3;
		__u32 bnr_blk_size : 4;
		__u32 res1 : 4;
		__u32 bnr_blk_str_y : 5;
		__u32 res2 : 3;
		__u32 bnr_blk_str_uv : 5;
		__u32 res3 : 3;
	} bits;
};

union SNR_DEBUG_Y_REG {
	__u32 dwval;
	struct {
		__u32 wmnr_filter_debug_en : 1;
		__u32 res0 : 3;
		__u32 bnr_filter_debug_en : 1;
		__u32 res1 : 3;
		__u32 wmnr_debug_color_shifter : 5;
		__u32 res2 : 3;
		__u32 bnr_debug_color_shifter : 5;
		__u32 res3 : 3;
		__u32 snr_debug_color_shifter : 5;
		__u32 res4 : 3;
	} bits;
};

union SNR_DEBUG_UV_REG {
	__u32 dwval;
	struct {
		__u32 snr_debug_color_u_value : 10;
		__u32 res0 : 6;
		__u32 snr_debug_color_v_value : 10;
		__u32 res1 : 6;
	} bits;
};

union SNR_PITCH {
	__u32 dwval;
	struct {
		__u32 pitch : 16;
		__u32 res0 : 16;
	} bits;
};

union SNR_LDDR {
	__u32 dwval;
	struct {
		__u32 ddr : 32;
	} bits;
};

union SNR_HDDR {
	__u32 dwval;
	struct {
		__u32 in_hddr : 8;
		__u32 out_hddr : 8;
		__u32 res : 16;
	} bits;
};

union SNR_DEMO_HORZ_REG {
	__u32 dwval;
	struct {
		__u32 demo_horz_start : 13;
		__u32 res0 : 3;
		__u32 demo_horz_end : 13;
		__u32 res1 : 3;
	} bits;
};

union SNR_DEMO_VERT_REG {
	__u32 dwval;
	struct {
		__u32 demo_vert_start : 13;
		__u32 res0 : 3;
		__u32 demo_vert_end : 13;
		__u32 res1 : 3;
	} bits;
};

union SNR_WNR_COLOR_GAIN_REG {
	__u32 dwval;
	struct {
		__u32 gain0 : 8;
		__u32 gain1 : 8;
		__u32 gain2 : 8;
		__u32 gain3 : 8;
	} bits;
};

union XTH82_REG {
	__u32 dwval;
	struct {
		__u32 x0 : 8;
		__u32 x1 : 8;
		__u32 res0 : 16;
	} bits;
};

union YTH42_REG {
	__u32 dwval;
	struct {
		__u32 y0 : 4;
		__u32 res0 : 4;
		__u32 y1 : 4;
		__u32 res1 : 20;
	} bits;
};

union SKIN_SLP_REG {
	__u32 dwval;
	struct {
		__u32 slp : 13;
		__u32 res0 : 19;
	} bits;
};

union SNR_CNT_REG {
	__u32 dwval;
	struct {
		__u32 cnt : 32;
	} bits;
};

#endif
