// SPDX-License-Identifier: GPL-2.0-or-later
#pragma once

#ifndef __VEP_BE_TOP_REGS_TYPES_H_
#define __VEP_BE_TOP_REGS_TYPES_H_

union VEP_BE_IN_SIZE {
	__u32 dwval;
	struct {
		__u32 width : 13;
		__u32 res1 : 3;
		__u32 height : 13;
		__u32 res2 : 3;
	} bits;
};

union VEP_BE_OUT_SIZE {
	__u32 dwval;
	struct {
		__u32 width : 13;
		__u32 res1 : 3;
		__u32 height : 13;
		__u32 res2 : 3;
	} bits;
};

union VEP_BE_FORMAT {
	__u32 dwval;
	struct {
		__u32 informat : 2;
		__u32 res1 : 6;
		__u32 inuvseq : 1;
		__u32 res2 : 7;
		__u32 outformat : 4;
		__u32 out_afbc_en : 1;
		__u32 be_afbc_compress_en : 1;
		__u32 res3 : 2;
		__u32 outuvseq : 1;
		__u32 res4 : 7;
	} bits;
};

union VEP_BE_MODE_CTRL {
	__u32 dwval;
	struct {
		__u32 bff : 1;
		__u32 res1 : 15;
		__u32 BE_STAT_ACCESS_MODE : 1;
		__u32 res2 : 15;
	} bits;
};

union VEP_BE_IN_FIELD_PITCH {
	__u32 dwval;
	struct {
		__u32 pitch_pre : 16;
		__u32 pitch_cur : 16;
	} bits;
};

union VEP_BE_OUT_PITCH {
	__u32 dwval;
	struct {
		__u32 pitch : 16;
		__u32 res : 16;
	} bits;
};

union VEP_BE_FLAG_PITCH {
	__u32 dwval;
	struct {
		__u32 pitch : 16;
		__u32 res : 16;
	} bits;
};

union VEP_BE_INFLAG_ADDR_EXT {
	__u32 dwval;
	struct {
		__u32 flag_haddr : 8;
		/* __u32 cflag_haddr : 8; */
		__u32 res : 24;
	} bits;
};

#endif
