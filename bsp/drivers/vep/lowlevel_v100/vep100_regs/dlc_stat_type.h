// SPDX-License-Identifier: GPL-2.0-or-later
#pragma once
#ifndef __DLC_STAT_TYPE_H
#define __DLC_STAT_TYPE_H

typedef union {
	__u32 dwval;
	struct {
		__u32	dlc_en : 1;	  //bit0
		__u32	res0 : 15;	    //bit1~15
		__u32	demo_en : 1;	  //bit0
		__u32	res1 : 15;	    //bit1~15
	} bits;
} DLC_CTRL_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int width : 13;	   // Default: 0x0;
		unsigned int res0 : 3;     // Default: ;
		unsigned int height : 13;	   // Default: 0x0;
		unsigned int res1 : 3;     // Default: ;
	} bits;
} DLC_SIZE_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	color_range : 1;	  //bit0
		__u32	res0 : 31;	    //bit1~32
	} bits;
} IN_COLOR_RANGE_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	hist : 10;
		__u32	res0 : 22;
	} bits;
} DLC_SAT_GAIN_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int LCE_DEMO_HORZ_START : 13;
		unsigned int res0 : 3;
		unsigned int LCE_DEMO_HORZ_END : 13;
		unsigned int res1 : 3;
	} bits;
} DLC_STAT_DEMO_HORZ_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int LCE_DEMO_VERT_START : 13;
		unsigned int res0 : 3;
		unsigned int LCE_DEMO_VERT_END : 13;
		unsigned int res1 : 3;
	} bits;
} DLC_STAT_DEMO_VERT_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32 cnt : 32;
	} bits;
} CUR_PDF_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32 MEAN : 10;
		__u32 res : 22;
	} bits;
} MEAN_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int min_lum : 10;
		unsigned int res0 : 6;
		unsigned int max_lum : 10;
		unsigned int res1 : 6;
	} bits;
} MAXMIN_LUMA_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int full_num : 26;
		unsigned int res0 : 6;
	} bits;
} FULL_RANGE_REG;

#endif
