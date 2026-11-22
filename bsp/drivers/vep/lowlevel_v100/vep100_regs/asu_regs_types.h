// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __ASU_REGS_TYPES_H
#define __ASU_REGS_TYPES_H

/**
 * __vsu_reg_t
 */
typedef union {
	unsigned int dwval;
	struct {
		unsigned int y_en : 1;    // Default: 0x0;
		unsigned int res0 : 3;
		unsigned int c_en : 1;    // Default: 0x0;
		unsigned int res1 : 3;
		unsigned int win_en : 1;    // Default: 0x0;
		unsigned int res2 : 23;
	} bits;
} ASU_CTRL_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int hor_scaling_ratio : 4;    // Default: 0x0;
		unsigned int res0 : 12;
		unsigned int ver_scaling_ratio : 4;    // Default: 0x0;
		unsigned int res1 : 12;
	} bits;
} ASU_SCALING_RATIO_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int res0 : 4;
		unsigned int busy : 1;    // Default: 0x0;
		unsigned int res1 : 11;
		unsigned int line_cnt : 12;    // Default: 0x0;
		unsigned int res2 : 4;
	} bits;
} ASU_STATUS_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int vphase_sel_en : 1;    // Default: 0x0;
		unsigned int res0 : 3;
		unsigned int lcd_field_reverse :1;
		unsigned int res1 : 27;
	} bits;
} ASU_FIELD_CTRL_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int width : 13;  // Default: 0x0;
		unsigned int res0 : 3;
		unsigned int height : 13;  // Default: 0x0;
		unsigned int res1 : 3;
	} bits;
} ASU_OUTSIZE_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int width : 13;  // Default: 0x0;
		unsigned int res0 : 3;
		unsigned int height : 13;  // Default: 0x0;
		unsigned int res1 : 3;
	} bits;
} ASU_INSIZE_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int frac : 20;  // Default: 0x0;
		unsigned int integer : 4;   // Default: 0x0;
		unsigned int res0 : 8;
	} bits;
} ASU_HSTEP_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int frac : 20;  // Default: 0x0;
		unsigned int integer : 4;  // Default: 0x0;
		unsigned int res0 : 8;
	} bits;
} ASU_VSTEP_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int frac : 20;  // Default: 0x0;
		unsigned int integer : 4;  // Default: 0x0;
		unsigned int res0 : 8;
	} bits;
} ASU_HPHASE_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int frac : 20;  // Default: 0x0;
		unsigned int integer : 4;  // Default: 0x0;
		unsigned int res0 : 8;
	} bits;
} ASU_VPHASE0_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int frac : 20;  // Default: 0x0;
		unsigned int integer : 4;  // Default: 0x0;
		unsigned int res0 : 8;
	} bits;
} ASU_VPHASE1_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int coef0 : 8;  // Default: 0x0;
		unsigned int coef1 : 8;  // Default: 0x0;
		unsigned int coef2 : 8;  // Default: 0x0;
		unsigned int coef3 : 8;  // Default: 0x0;
	} bits;
} ASU_COEFF_REG;

//
typedef union {
	unsigned int dwval;
	struct {
		unsigned int scale_mode : 2;  // Default: 0x0;
		unsigned int res0 : 14;
		unsigned int lb_mode : 1;  // Default: 0x0;
		unsigned int res1 : 15;
	} bits;
} ASU_SCALE_MODE_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int th_62_63_switch : 8;  // Default: 0x1;
		unsigned int th_sub : 8;  // Default: 0xff;
		unsigned int th_flat : 8;  // Default: 0x0;
		unsigned int res0 : 8;  // Default: 0x0;
	} bits;
} ASU_DIRECTION_THR_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int peaking_en : 1;  // Default: 0x0;
		unsigned int res0 : 15;
		unsigned int cpeaking_en : 1;  // Default: 0x8;
		unsigned int res1 : 14;
		unsigned int local_clamp_en : 1;  // Default: 0x8;
	} bits;
} ASU_PEAKING_EN_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int peaking_strength : 8;  // Default: 0x1;
		unsigned int res0 : 8;  // Default: 0x1;
		unsigned int cpeaking_strength : 8;  // Default: 0x1;
		unsigned int res1 : 8;
	} bits;
} ASU_PEAKING_STRENGTH_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int peaking_range_limit : 10;  // Default: 0x0;
		unsigned int res0 : 6;
		unsigned int cpeaking_range_limit : 10;  // Default: 0x2;
		unsigned int res1 : 6;
	} bits;
} ASU_PEAKING_RANGE_LIMIT_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int chroma_white : 10;  // Default: 0x0;
		unsigned int res0 : 6;
		unsigned int th_strong_edge : 4;  // Default: 0x2;
		unsigned int res1 : 4;
		unsigned int peak_weights_strength : 4;  // Default: 0x2;
		unsigned int res2 : 4;
	} bits;
} ASU_PEAKING_PARAS_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int alpha : 8;  // Default: 0xff;
		unsigned int res0 : 24;
	} bits;
} ASU_GLOBAL_ALPHA_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int crop_left : 13;  // Default: 0x00;
		unsigned int res0 : 3;
		unsigned int crop_right : 13;  // Default: 0x00;
		unsigned int res1 : 3;
	} bits;
} ASU_CROP_HORZ_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int win_left : 13;  // Default: 0x00;
		unsigned int res0 : 3;
		unsigned int win_right : 13;  // Default: 0x00;
		unsigned int res1 : 3;
	} bits;
} ASU_DEMO_HORZ_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int win_top : 13;  // Default: 0x00;
		unsigned int res0 : 3;
		unsigned int win_bot : 13;  // Default: 0x00;
		unsigned int res1 : 3;
	} bits;
} ASU_DEMO_VERT_REG;

#endif
