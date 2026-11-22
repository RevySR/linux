// SPDX-License-Identifier: GPL-2.0-or-later
#pragma once
#ifndef __FTD_REGS_TYPE_H
#define __FTD_REGS_TYPE_H

typedef union {
	__u32 dwval;
	struct {
		__u32 en : 1;	//bit0
		__u32 res0 : 31;	//bit1~3
	} bits;
} FTD_CDC_CTRL_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int constant : 10;	   // Default: 0x0;
		unsigned int res0 : 22;     // Default: ;
	} bits;
} FTD_CSC_CONST_REG;

typedef union {
	unsigned int dwval;
	struct {
		unsigned int coeff : 20;	   // Default: 0x0;
		unsigned int res0 : 12;     // Default: ;
	} bits;
} FTD_CSC_COEFF_REG;

typedef union {
	__u32 dwval;
	struct {
		__u32 coeff : 30;	//bit0~29
		__u32 res : 2;	//bit30~31
	} bits;
} FTD_LUT_COEF_REG;

#endif
