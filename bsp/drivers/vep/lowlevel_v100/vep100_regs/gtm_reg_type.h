// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __GTM_REG_TYPE_H__
#define __GTM_REG_TYPE_H__

typedef union {
	__u32 dwval;
	struct {
		__u32	en : 1;	//bit0
		__u32	res0 : 3;	//bit1~3
		__u32	gtm_en : 1;	//bit4
		__u32	res1 : 27;	//bit5~31

	} bits;
} CDC_CTRL_REG;


typedef union {
	__u32 dwval;
	struct {
		__u32	cdc_width : 13;	//bit0~12
		__u32	res0 : 3;	//bit
		__u32	cdc_height : 13;	//bit16~28
		__u32	res1 : 3;	//bit

	} bits;
} CDC_SIZE_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	update : 1;	//bit0
		__u32	res : 31;	//bit1~31
	} bits;
} CDC_UPDATE_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int constant : 10;	   // Default: 0x0;
		unsigned int res0 : 22;     // Default: ;
	} bits;
} CSC_CONST_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int coeff : 20;	   // Default: 0x0;
		unsigned int res0 : 12;     // Default: ;
	} bits;
} CSC_COEFF_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	coeff : 30;	//bit0~29
		__u32	res : 2;	//bit30~31
	} bits;
} LUT_COEF_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	dynamic_en : 1;	//bit0
		__u32	res : 31;	//bit1~31
	} bits;
} GTM_DYNAMIC_EN_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	hl_th : 10;	//bit0~9
		__u32	res : 22;	//bit10~31
	} bits;
} GTM_HL_TH_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	hl_val : 32;	//bit0~31
	} bits;
} GTM_HL_VAL_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	hl_ratio : 8;	//bit0~7
		__u32	res : 8;	//bit8~15
		__u32	th_low_pct : 8;	//bit16~23
		__u32	th_hig_pct : 8;	//bit24~31

	} bits;
} GTM_HL_RATIO_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	src_nit_low : 14;	//bit0~13
		__u32	res0 : 2;	//bit14~15
		__u32	src_nit_hig : 14;	//bit16~29
		__u32	res1 : 2;	//bit30~31

	} bits;
} GTM_SRC_NIT_RANGE_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	src_max_nit : 14;	//bit0~13
		__u32	res0 : 2;	//bit14~15
		__u32	max_nit_idx : 8;	//bit16~23
		__u32	res1 : 8;	//bit24~31

	} bits;
} GTM_SRC_MAX_NIT_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	fraction_bit : 4;	//bit0~3
		__u32	res : 28;	//bit4~31
	} bits;
} GTM_GAMUT_FRACTION_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	gamut_coef : 16;	//bit0~15
		__u32	res : 16;	//bit16~31
	} bits;
} GTM_GAMUT_COEF_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	low_curve_value : 10;	//bit0~9
		__u32	res0 : 6;	//bit10~15
		__u32	hig_curve_value : 10;	//bit16~25
		__u32	res1 : 6;	//bit26~31
	} bits;
} GTM_CURVE_REG;

#endif
