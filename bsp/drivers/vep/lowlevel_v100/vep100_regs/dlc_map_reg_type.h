// SPDX-License-Identifier: GPL-2.0-or-later
#pragma once
#ifndef __DLC_MAP_REG_TYPE_H
#define __DLC_MAP_REG_TYPE_H

typedef union {
	__u32 dwval;
	struct {
		__u32	dlc_map_en : 1;	  //bit0
		__u32	res0 : 15;	    //bit1~7
		__u32	demo : 1;	  //bit0
		__u32	res1 : 15;	  //bit0
	} bits;
} DLC_MAP_CTRL_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	skin_en : 1;	  //bit0~8
		__u32	res0 : 15;	  //bit0~8
		__u32	skin_thr : 10;	    //bit1~32
		__u32	res1 : 6;	    //bit1~32
	} bits;
} DLC_MAP_SKIN_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32 DLC_DEMO_HORZ_START : 13;
		__u32 res0 : 3;
		__u32 DLC_DEMO_HORZ_END : 13;
		__u32 res1 : 3;
	} bits;
} DLC_DEMO_HORZ_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32 DLC_DEMO_VERT_START : 13;
		__u32 res0 : 3;
		__u32 DLC_DEMO_VERT_END : 13;
		__u32 res1 : 3;
	} bits;
} DLC_DEMO_VERT_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32 TAB_Y : 10;
		__u32 res0 : 22;
	} bits;
} DLC_MAP_TAL;

typedef union {
	__u32 dwval;
	struct {
		__u32	hue_gain : 8;
		__u32	hue_limit_min : 10;
		__u32	res0 : 2;
		__u32	hue_limit_max : 10;
		__u32	res1 : 2;
	} bits;
} DLC_MAP_GAIN_REG;

#endif
