// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __ME_REGS_TYPES_H
#define __ME_REGS_TYPES_H
//#include "../config_para/me_config.h"

union ME_CTRL_REG {
	unsigned int dwval;
	struct {
		unsigned int me_en : 1;    // Default: 0x0;
		unsigned int res0 : 31;    // Default: ;
	} bits;
};

union ME_SCORE_PARA_REG {
	__u32 dwval;
	struct {
		__u32 std_w : 6;
		__u32 res0 : 2;
		__u32 avg_w : 6;
		__u32 res1 : 2;
		__u32 inter_sad_w : 6;
		__u32 res2 : 2;
		__u32 intra_sad_w : 6;
		__u32 res3 : 2;
	} bits;
};

union ME_UPDATE_PARA_REG {
	__u32 dwval;
	struct {
		__u32 update_std_w : 6;
		__u32 res0 : 2;
		__u32 update_avg_w : 6;
		__u32 res1 : 2;
		__u32 time_score_rise : 4;
		__u32 res2 : 4;
		__u32 space_score_rise : 4;
		__u32 left_still_drop : 3;    //yangqinglian
		__u32 res3 : 1;
	} bits;
};

union ME_MV_INFO_REG {
	__u32 dwval;
	struct {
		__u32 max_mv_cnt : 3;
		__u32 res0 : 1;
		__u32 update_mv_th : 5;
		__u32 res1 : 23;
	} bits;
};

#endif
