// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __SHARP200_REGS_TYPES_H
#define __SHARP200_REGS_TYPES_H
//#include "../config_para/sharp200_config.h"

typedef union {
	unsigned int dwval;
	struct {
		unsigned int EN : 1;
		unsigned int res0 : 3;
		unsigned int DRT_SMOOTH_EN : 1;
		unsigned int res1 : 3;
		unsigned int EXTRA_PEAK_ENHANCE_EN : 1;
		unsigned int res2 : 3;
		unsigned int DIAG_ENHANCE_EN : 1;
		unsigned int res3 : 3;
		unsigned int DEMO_EN : 1;
		unsigned int res4 : 3;
		unsigned int DETAIL_THINNING_EN : 1;
		unsigned int res5 : 3;
		unsigned int LOCAL_LIMITING_EN : 1;
		unsigned int res6 : 7;
	} bits;
} SHARP_CTRL_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int WIDTH				:  13;
		unsigned int res0				:  3 ;
		unsigned int HEIGHT             :  13;
		unsigned int res1				:  3 ;
	} bits;
} SHARP_SIZE_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int SHARP_DEMO_HORZ_START : 13;
		unsigned int res0 : 3;
		unsigned int SHARP_DEMO_HORZ_END : 13;
		unsigned int res1 : 3;
	} bits;
} SHARP_DEMO_HORZ_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int SHARP_DEMO_VERT_START : 13;
		unsigned int res0 : 3;
		unsigned int SHARP_DEMO_VERT_END : 13;
		unsigned int res1 : 3;
	} bits;
} SHARP_DEMO_VERT_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int res0 :  8;
		unsigned int CHANGE_TH_UP_SHIFT : 4;
		unsigned int res1 : 12;
		unsigned int CHANGE_TH_UP_BND : 8;
	} bits;
} SHARP_CHANGE_PNT_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int PEAK_DELTA_GAIN : 3;
		unsigned int res0 : 5;

		unsigned int HIGHLAND_DELTA_GAIN : 3;
		unsigned int res1 : 5;

		unsigned int GRAD_CHANGE_TH : 8;
		unsigned int res2 : 8;

	} bits;
} SHARP_FEATURE_MAP_PARAS_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int LUMA_MIN_BOUND_GAIN	:   6 ;
		unsigned int res0					:   2 ;
		unsigned int LUMA_MAX_BOUND_GAIN	:   5 ;
		unsigned int res1					:   15;
		unsigned int SAT_PRESERVE_EN : 1;
		unsigned int res2 : 3;
	} bits;
} SHARP_LUMA_BOUND_GAIN_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int BAND0_GAIN :   6 ;
		unsigned int res0			:   2 ;
		unsigned int BAND1_GAIN : 6;
		unsigned int res1 : 2;
		unsigned int BAND2_GAIN : 6;
		unsigned int res2 : 10;
	} bits;
} SHARP_HPF_BAND_GAIN_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int BAND_COEF0 : 8;
		unsigned int BAND_COEF1 : 8;
		unsigned int BAND_COEF2 : 8;
		unsigned int BAND_COEF3 : 8;
	} bits;
} SHARP_HPF_BAND_COEF_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int LUMA_POS_CURVE_X0 : 8;
		unsigned int LUMA_POS_CURVE_X1 : 8;
		unsigned int LUMA_POS_CURVE_X2 : 8;
		unsigned int LUMA_POS_CURVE_X3 : 8;
	} bits;
} SHARP_LUMA_POS_CURVE_X_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int LUMA_POS_CURVE_Y0 : 8;
		unsigned int LUMA_POS_CURVE_Y1 : 8;
		unsigned int LUMA_POS_CURVE_Y2 : 8;
		unsigned int LUMA_POS_CURVE_Y3 : 8;
	} bits;
} SHARP_LUMA_POS_CURVE_Y_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int LUMA_POS_CURVE_SLOPE0 : 8;
		unsigned int LUMA_POS_CURVE_SLOPE1 : 8;
		unsigned int LUMA_POS_CURVE_SLOPE2 : 8;
		unsigned int res0 : 8;
	} bits;
} SHARP_LUMA_POS_CURVE_SLOPE_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int LUMA_NEG_CURVE_X0 : 8;
		unsigned int LUMA_NEG_CURVE_X1 : 8;
		unsigned int LUMA_NEG_CURVE_X2 : 8;
		unsigned int LUMA_NEG_CURVE_X3 : 8;
	} bits;
} SHARP_LUMA_NEG_CURVE_X_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int LUMA_NEG_CURVE_Y0 : 8;
		unsigned int LUMA_NEG_CURVE_Y1 : 8;
		unsigned int LUMA_NEG_CURVE_Y2 : 8;
		unsigned int LUMA_NEG_CURVE_Y3 : 8;
	} bits;
} SHARP_LUMA_NEG_CURVE_Y_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int LUMA_NEG_CURVE_SLOPE0 : 8;
		unsigned int LUMA_NEG_CURVE_SLOPE1 : 8;
		unsigned int LUMA_NEG_CURVE_SLOPE2 : 8;
		unsigned int res0 : 8;
	} bits;
} SHARP_LUMA_NEG_CURVE_SLOPE_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_POS_CURVE_X0 : 8;
		unsigned int HF_POS_CURVE_X1 : 8;
		unsigned int HF_POS_CURVE_X2 : 8;
		unsigned int HF_POS_CURVE_X3 : 8;
	} bits;
} SHARP_HF_POS_CURVE_X_REG0;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_POS_CURVE_X4 : 8;
		unsigned int HF_POS_CURVE_X5 : 8;
		unsigned int res0 : 16;
	} bits;
} SHARP_HF_POS_CURVE_X_REG1;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_POS_CURVE_Y0 : 8;
		unsigned int HF_POS_CURVE_Y1 : 8;
		unsigned int HF_POS_CURVE_Y2 : 8;
		unsigned int HF_POS_CURVE_Y3 : 8;
	} bits;
} SHARP_HF_POS_CURVE_Y_REG0;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_POS_CURVE_Y4 : 8;
		unsigned int HF_POS_CURVE_Y5 : 8;
		unsigned int res0 : 16;
	} bits;
} SHARP_HF_POS_CURVE_Y_REG1;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_POS_CURVE_SLOPE0 : 8;
		unsigned int HF_POS_CURVE_SLOPE1 : 8;
		unsigned int HF_POS_CURVE_SLOPE2 : 8;
		unsigned int HF_POS_CURVE_SLOPE3 : 8;
	} bits;
} SHARP_HF_POS_CURVE_SLOPE_REG0;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_POS_CURVE_SLOPE4 : 8;
		unsigned int res0 : 24;
	} bits;
} SHARP_HF_POS_CURVE_SLOPE_REG1;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_NEG_CURVE_X0 : 8;
		unsigned int HF_NEG_CURVE_X1 : 8;
		unsigned int HF_NEG_CURVE_X2 : 8;
		unsigned int HF_NEG_CURVE_X3 : 8;
	} bits;
} SHARP_HF_NEG_CURVE_X_REG0;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_NEG_CURVE_X4 : 8;
		unsigned int HF_NEG_CURVE_X5 : 8;
		unsigned int res0 : 16;
	} bits;
} SHARP_HF_NEG_CURVE_X_REG1;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_NEG_CURVE_Y0 : 8;
		unsigned int HF_NEG_CURVE_Y1 : 8;
		unsigned int HF_NEG_CURVE_Y2 : 8;
		unsigned int HF_NEG_CURVE_Y3 : 8;
	} bits;
} SHARP_HF_NEG_CURVE_Y_REG0;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_NEG_CURVE_Y4 : 8;
		unsigned int HF_NEG_CURVE_Y5 : 8;
		unsigned int res0 : 16;
	} bits;
} SHARP_HF_NEG_CURVE_Y_REG1;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_NEG_CURVE_SLOPE0 : 8;
		unsigned int HF_NEG_CURVE_SLOPE1 : 8;
		unsigned int HF_NEG_CURVE_SLOPE2 : 8;
		unsigned int HF_NEG_CURVE_SLOPE3 : 8;
	} bits;
} SHARP_HF_NEG_CURVE_SLOPE_REG0;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_NEG_CURVE_SLOPE4 : 8;
		unsigned int res0 : 24;
	} bits;
} SHARP_HF_NEG_CURVE_SLOPE_REG1;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int HF_GLOBAL_GAIN : 6;
		unsigned int res0 : 26;
	} bits;
} SHARP_HF_GLOBAL_GAIN_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int PEAK_BASIC_WEIGHT : 8;
		unsigned int res0 : 24;
	} bits;
} SHARP_PEAK_BASIC_WEIGHT_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int ADT_LPF_BAND0_COEF0 : 6;
		unsigned int res0 : 2;
		unsigned int ADT_LPF_BAND0_COEF1 : 6;
		unsigned int res1 : 2;
		unsigned int ADT_LPF_BAND0_COEF2 : 6;
		unsigned int res2 : 2;
		unsigned int ADT_LPF_BAND0_COEF3 : 6;
		unsigned int res3 : 2;
	} bits;
} SHARP_ADT_LPF_BAND0_COEF_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int DRT_SMOOTH_CURVE_X0 : 8;
		unsigned int DRT_SMOOTH_CURVE_X1 : 8;
		unsigned int DRT_SMOOTH_CURVE_X2 : 8;
		unsigned int res0 : 8;
	} bits;
} SHARP_DRT_SMOOTH_CURVE_X_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int DRT_SMOOTH_CURVE_Y0 : 8;
		unsigned int DRT_SMOOTH_CURVE_Y1 : 8;
		unsigned int DRT_SMOOTH_CURVE_Y2 : 8;
		unsigned int res0 : 8;
	} bits;
} SHARP_DRT_SMOOTH_CURVE_Y_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int DRT_SMOOTH_CURVE_SLOPE0 : 8;
		unsigned int DRT_SMOOTH_CURVE_SLOPE1 : 8;
		unsigned int res0 : 16;
	} bits;
} SHARP_DRT_SMOOTH_CURVE_SLOPE_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int DARKEN_CHROMA_GAIN : 6;
		unsigned int res0 : 10;
		unsigned int BRIGHTEN_CHROMA_GAIN : 6;
		unsigned int res1 : 10;
	} bits;
} SHARP_CHROMA_COMP_GAIN_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int CC_BRIGHTEN_CURVE_X0 : 8;
		unsigned int CC_BRIGHTEN_CURVE_X1 : 8;
		unsigned int CC_BRIGHTEN_CURVE_X2 : 8;
		unsigned int CC_BRIGHTEN_CURVE_X3 : 8;
	} bits;
} SHARP_CC_BRIGHTEN_CURVE_X_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int CC_BRIGHTEN_CURVE_Y0 : 8;
		unsigned int CC_BRIGHTEN_CURVE_Y1 : 8;
		unsigned int CC_BRIGHTEN_CURVE_Y2 : 8;
		unsigned int CC_BRIGHTEN_CURVE_Y3 : 8;
	} bits;
} SHARP_CC_BRIGHTEN_CURVE_Y_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int CC_BRIGHTEN_CURVE_SLOPE0 : 8;
		unsigned int CC_BRIGHTEN_CURVE_SLOPE1 : 8;
		unsigned int CC_BRIGHTEN_CURVE_SLOPE2 : 8;
		unsigned int res0 : 8;
	} bits;
} SHARP_CC_BRIGHTEN_CURVE_SLOPE_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int CC_DARKEN_CURVE_X0 : 8;
		unsigned int CC_DARKEN_CURVE_X1 : 8;
		unsigned int CC_DARKEN_CURVE_X2 : 8;
		unsigned int CC_DARKEN_CURVE_X3 : 8;
	} bits;
} SHARP_CC_DARKEN_CURVE_X_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int CC_DARKEN_CURVE_Y0 : 8;
		unsigned int CC_DARKEN_CURVE_Y1 : 8;
		unsigned int CC_DARKEN_CURVE_Y2 : 8;
		unsigned int CC_DARKEN_CURVE_Y3 : 8;
	} bits;
} SHARP_CC_DARKEN_CURVE_Y_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int CC_DARKEN_CURVE_SLOPE0 : 8;
		unsigned int CC_DARKEN_CURVE_SLOPE1 : 8;
		unsigned int CC_DARKEN_CURVE_SLOPE2 : 8;
		unsigned int res0 : 8;
	} bits;
} SHARP_CC_DARKEN_CURVE_SLOPE_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int EN : 1;
		unsigned int res0 : 31;
	} bits;
} SHARP_SKIN_CTRL_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int SKIN_CHROMA_STRENGTH : 8;
		unsigned int SKIN_LUMA_STRENGTH : 8;
		unsigned int res0 : 16;
	} bits;
} SHARP_SKIN_STRENGTH_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int CORING_EN : 1;
		unsigned int res0 : 15;
		unsigned int LIMIT_EN : 1;
		unsigned int res1 : 15;
	} bits;
} SHARP_CORING_LIMIT_CTRL_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int BAND_CORING_ZERO : 8;
		unsigned int BAND_CORING_RATIO : 8;
		unsigned int BAND_CORING_THR : 8;
		unsigned int res0 : 8;
	} bits;
} SHARP_CORING_PARA_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int BAND_LIMIT : 8;
		unsigned int BAND_LIMIT_RATIO : 8;
		unsigned int BAND_LIMIT_BOUND : 8;
		unsigned int res0 : 8;
	} bits;
} SHARP_LIMIT_PARA_REG;

#endif
