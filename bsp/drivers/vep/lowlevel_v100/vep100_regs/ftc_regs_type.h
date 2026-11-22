// SPDX-License-Identifier: GPL-2.0-or-later
#pragma once
#ifndef __FTC_REGS_TYPE_H
#define __FTC_REGS_TYPE_H

typedef union {
	__u32 dwval;
	struct {
		__u32	ftc_en : 1;	  //bit0
		__u32	res0 : 7;	    //bit1~15
		__u32	skin_en : 1;	  //bit0
		__u32	res1 : 7;	    //bit1~15
		__u32	ftc_demo_en : 1;	//bit0
		__u32	res2 : 15;	//bit1~3
	} bits;
} FTC_CDC_CTRL_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int constant : 10;	   // Default: 0x0;
		unsigned int res0 : 22;     // Default: ;
	} bits;
} FTC_CSC_CONST_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int coeff : 20;	   // Default: 0x0;
		unsigned int res0 : 12;     // Default: ;
	} bits;
} FTC_CSC_COEFF_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	coeff : 30;	//bit0~29
		__u32	res : 2;	//bit30~31
	} bits;
} FTC_LUT_COEF_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	skin_thr : 10;	//bit0~29
		__u32	res : 22;	//bit30~31
	} bits;
}  FTC_SKINMAP_THR_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32	state : 13;	//bit0~29
		__u32	res0 : 3;	    //bit30~31
		__u32	end : 13;	//bit0~29
		__u32	res1 : 3;	    //bit30~31
	} bits;
}  FTC_DEMO_REG;

#endif
