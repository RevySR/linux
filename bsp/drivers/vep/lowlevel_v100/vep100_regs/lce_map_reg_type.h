// SPDX-License-Identifier: GPL-2.0-or-later
#pragma once
#ifndef __LCE_MAP_REG_TYPE_H
#define __LCE_MAP_REG_TYPE_H

typedef union {
	__u32 dwval;
	struct {
		__u32	lce_map_en : 1;	  //bit0
		__u32	res0 : 7;	    //bit1~7
		__u32	demo : 1;	  //bit0
		__u32	res1 : 23;	  //bit0
	} bits;
} LCE_MAP_CTRL_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	skin_en : 1;	  //bit0~8
		__u32	res0 : 15;	  //bit0~8
		__u32	skin_thr : 10;	    //bit1~32
		__u32	res1 : 6;	    //bit1~32
	} bits;
} LCE_MAP_SKIN_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	LCE_STAT_RADDR_LOW : 32;	  //bit0~8
	} bits;
} LCE_MAP_RADDR_LOW_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	LCE_STAT_RADDR_HIGH : 32;	  //bit0~8
	} bits;
} LCE_MAP_RADDR_HIGH_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int coeff : 20;	   // Default: 0x0;
		unsigned int res0 : 12;     // Default: ;
	} bits;
} LCE_CSC_COEFF_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int constant : 10;	   // Default: 0x0;
		unsigned int res0 : 22;     // Default: ;
	} bits;
} LCE_CSC_CONST_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int LCE_DEMO_HORZ_START : 13;
		unsigned int res0 : 3;
		unsigned int LCE_DEMO_HORZ_END : 13;
		unsigned int res1 : 3;
	} bits;
} LCE_DEMO_HORZ_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int LCE_DEMO_VERT_START : 13;
		unsigned int res0 : 3;
		unsigned int LCE_DEMO_VERT_END : 13;
		unsigned int res1 : 3;
	} bits;
} LCE_DEMO_VERT_REG;

#endif
