// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __LCE_STAT_TYPE_H
#define __LCE_STAT_TYPE_H

typedef union {
	__u32 dwval;
	struct {
		__u32	lce_en : 1;	  //bit0
		__u32	res0 : 15;	    //bit1~15
		__u32	ai_en : 1;	  //bit0
		__u32	res1 : 15;	    //bit1~15
	} bits;
} LCE_CTRL_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	LCE_STAT_WADDR_HIGH : 8;	  //bit0~8
		__u32	res0 : 24;	    //bit1~32
	} bits;
} LCE_STAT_WADDR_HIGH_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	LCE_STAT_WADDR_LOW : 32;	  //bit0~8
	} bits;
} LCE_STAT_WADDR_LOW_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	input_color_space : 1;	  //bit0
		__u32	res0 : 31;	    //bit1~32
	} bits;
} LCE_COLOR_RANGE_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	filter_z_sigma : 16;	  //bit0
		__u32	filter_xy_sigma : 16;	    //bit1~32
	} bits;
} LCE_FILTER_SIGMA_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	detail_thr : 8;	            //bit0
		__u32	res0 : 24;	                //bit1~32
	} bits;
} LCE_DETAIL_THR_REG;


typedef union {
	__u32 dwval;
	struct {
		__u32	black_gain : 4;	            //bit0
		__u32	black_gamma : 4;	        //bit0
		__u32	black_level : 8;	        //bit0
		__u32	res0 : 16;	                //bit1~32
	} bits;
} LCE_BLACK_ENHANCE_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	white_gain : 4;	            //bit0
		__u32	white_gamma : 4;	        //bit0
		__u32	white_level : 8;	        //bit0
		__u32	res0 : 16;	                //bit1~32
	} bits;
} LCE_WHITE_ENHANCE_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	bnum_thr : 4;	            //bit0
		__u32	res0 : 4;	            //bit0
		__u32	word_black_level: 10;	            //bit0
		__u32	res1 : 6;	            //bit0
		__u32	word_black_gain : 8;	        //bit0
	} bits;
} LCE_WORD_BLACK_STRENGTH_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	wnum_thr : 4;
		__u32	res0 : 4;
		__u32	word_white_level : 10;
		__u32	res1 : 6;
		__u32	word_white_gain : 8;
	} bits;
} LCE_WORD_WHITE_STRENGTH_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	snum_thr : 4;
		__u32	res0 : 4;
		__u32	pure_gain : 8;
		__u32	pure_shift : 3;
		__u32	res1 : 13;
	} bits;
} LCE_PURE_STRENGTH_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	detail_gain : 8;
		__u32	res0 : 8;
		__u32	base_gain : 8;
		__u32	res1 : 8;
	} bits;
} LCE_LUM_GAIN_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	hue_gain : 8;
		__u32	hue_limit_min : 10;
		__u32	res0 : 2;
		__u32	hue_limit_max : 10;
		__u32	res1 : 2;
	} bits;
} LCE_SAT_GAIN_REG;

#endif
