// SPDX-License-Identifier: GPL-2.0-or-later
#pragma once

#ifndef __VEP_FE_TOP_REGS_TYPES_H_
#define __VEP_FE_TOP_REGS_TYPES_H_

/**
 * __vep_fe_top
 */
union VEP_FE_SIZE {
	__u32 dwval;
	struct {
		__u32 width : 13;
		__u32 res1 : 3;
		__u32 height : 13;
		__u32 res2 : 3;
	} bits;
};

union VEP_FE_FORMAT {
	__u32 dwval;
	struct {
		__u32 fe_cur_in_format : 2;
		__u32 res1 : 6;
		__u32 fe_pre_in_format : 2;
		__u32 res2 : 6;
		__u32 fe_out_format : 2;
		__u32 res3 : 6;
		__u32 UVseq : 1;
		__u32 res4 : 7;
	} bits;
};

union VEP_FE_MODE_CTRL {
	__u32 dwval;
	struct {
		__u32 bff : 1;
		__u32 res0 : 3;
		__u32 CUR_FRM_ONLY_MODE : 1;
		__u32 res1 : 11;
		__u32 FE_STAT_ACCESS_MODE : 1;
		__u32 res2 : 15;
	} bits;
};

union VEP_FE_IN_FIELD_PITCH {
	__u32 dwval;
	struct {
		__u32 pitch_pre : 16;
		__u32 pitch_cur : 16;
	} bits;
};

union VEP_FE_OUT_PITCH {
	__u32 dwval;
	struct {
		__u32 pitch : 16;
		__u32 res : 16;
	} bits;
};

/*
union VEP_ADDR_EXT3 {
	__u32 dwval;
	struct {
		__u32 addr0 : 8;
		__u32 addr1 : 8;
		__u32 addr2 : 8;
		__u32 res : 8;
	} bits;
};
*/

union VEP_FE_FLAG_ADDR_EXT {
	__u32 dwval;
	struct {
		__u32 inflagAddr : 8;
		__u32 outflagAddr : 8;
		__u32 res : 16;
	} bits;
};

union VEP_FE_CFLAG_ADDR_EXT {
	__u32 dwval;
	struct {
		__u32 res0 : 8;
		__u32 outCflagAddr : 8;
		__u32 res1 : 16;
	} bits;
};

union VEP_FE_MV_ADDR_EXT {
	__u32 dwval;
	struct {
		__u32 inMVAddr : 8;
		__u32 outMVAddr : 8;
		__u32 res : 16;
	} bits;
};

#endif
