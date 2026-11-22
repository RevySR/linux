// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __CTI_REGS_TYPES_H
#define __CTI_REGS_TYPES_H

union CTI_CTRL_REG {
	unsigned int dwval;
	struct {
		unsigned int cti_en : 1;    // Default: 0x0;
		unsigned int res0 : 3;    // Default: ;
		unsigned int ver_cti_en : 1;    // Default: 0x0;
		unsigned int res1 : 27;    // Default: ;
	} bits;
};

union CTI_DELAY_CTRL_REG {
	__u32 dwval;
	struct {
		__u32 v_delay_en : 1;
		__u32 res0 : 7;
		__u32 v_delay_shift : 5;
		__u32 res1 : 3;
		__u32 u_delay_en : 1;
		__u32 res2 : 7;
		__u32 u_delay_shift : 5;
		__u32 res3 : 3;
	} bits;
};

union CTI_CORING_TH_REG {
	__u32 dwval;
	struct {
		__u32 coring_th : 8;
		__u32 res0 : 24;
	} bits;
};

typedef union {
	unsigned int dwval;
	struct {
		unsigned int GAIN_CURVE_X0 : 8;
		unsigned int GAIN_CURVE_X1 : 8;
		unsigned int GAIN_CURVE_X2 : 8;
		unsigned int res0 : 8;
	} bits;
} CTI_GAIN_CURVE_X_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int GAIN_CURVE_Y0 : 8;
		unsigned int GAIN_CURVE_Y1 : 8;
		unsigned int GAIN_CURVE_Y2 : 8;
		unsigned int res0 : 8;
	} bits;
} CTI_GAIN_CURVE_Y_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int GAIN_CURVE_SLOPE0 : 16;
		unsigned int GAIN_CURVE_SLOPE1 : 16;
	} bits;
} CTI_GAIN_CURVE_SLOPE_REG;

#endif
