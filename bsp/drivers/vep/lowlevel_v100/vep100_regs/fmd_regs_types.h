// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __FMD_REGS_TYPES_H
#define __FMD_REGS_TYPES_H

/* FMD */
union FMD_FUNC_EN_REG {
	__u32 dwval;
	struct {
		__u32 fmd_en : 1;
		__u32 res1 : 3;
		__u32 itd_en : 1;
		__u32 res2 : 3;
		__u32 vof_en : 1;
		__u32 res3 : 23;
	} bits;
};
union FMD_DIFF_TH0_REG {
	__u32 dwval;
	struct {
		__u32 p1_th : 8;
		__u32 p1_th_u : 8;
		__u32 p2_th : 8;
		__u32 p2_th_u : 8;
	} bits;
};

union FMD_DIFF_TH1_REG {
	__u32 dwval;
	struct {
		__u32 p1_th : 8;
		__u32 p1_th_u : 8;
		__u32 p2_th : 14;
		__u32 res0 : 2;
	} bits;
};

union FMD_FID_HIST_REG {
	__u32 dwval;
	struct {
		__u32 cnt : 30;
		__u32 res0 : 2;
	} bits;
};

union FMD_FRD_HIST_REG {
	__u32 dwval;
	struct {
		__u32 cnt : 30;
		__u32 res0 : 2;
	} bits;
};


union FMD_FEAT_TH0_REG {
	__u32 dwval;
	struct {
		__u32 d_th : 8;
		__u32 highcomb_th : 3;
		__u32 res0 : 5;
		__u32 mincontr : 8;
		__u32 vp_th : 8;
	} bits;
};

union FMD_FEAT_TH1_REG {
	__u32 dwval;
	struct {
		__u32 f_th : 11;
		__u32 res0 : 5;
		__u32 c_th_l : 3;
		__u32 res1 : 5;
		__u32 c_th_h : 3;
		__u32 res2 : 5;
	} bits;
};

union FMD_FEAT_TH2_REG {
	__u32 dwval;
	struct {
		__u32 ccnt_th_l : 5;
		__u32 res0 : 3;
		__u32 ccnt_th_m : 5;
		__u32 res1 : 3;
		__u32 crowcnt_th : 2;
		__u32 res2 : 14;
	} bits;
};

union FMD_MOT_TH_REG {
	__u32 dwval;
	struct {
		__u32 m_th : 8;
		__u32 res0 : 8;
		__u32 mcnt_th : 5;
		__u32 res1 : 3;
		__u32 mrowcnt_th : 2;
		__u32 res2 : 6;
	} bits;
};

union FMD_TEXT_TH_REG {
	__u32 dwval;
	struct {
		__u32 t_th : 8;
		__u32 res0 : 24;
	} bits;
};

union FMD_BLK_TH_REG {
	__u32 dwval;
	struct {
		__u32 blk_video_th : 8;
		__u32 blk_text_th : 8;
		__u32 blk_motion_th : 8;
		__u32 res0 : 8;
	} bits;
};

union FMD_ROW_TH_REG {
	__u32 dwval;
	struct {
		__u32 row_video_th : 8;
		__u32 row_text_th : 8;
		__u32 row_exit_video_th : 8;
		__u32 res0 : 8;
	} bits;
};

union FMD_FIELD_HIST_REG {
	__u32 dwval;
	struct {
		__u32 max_video_num : 8;
		__u32 max_text_num : 8;
		__u32 max_text_pos : 8;
		__u32 text_row_num : 8;
	} bits;
};

union FMD_GLB_SET_REG {
	__u32 dwval;
	struct {
		__u32 blk_size : 1;
		__u32 res : 31;
	} bits;
};

union FMD_BOB_HIST_REG {
	__u32 dwval;
	struct {
		__u32 cnt : 32;
	} bits;

};

/* WINDOW */
union FMD_WIN_HORZ_REG {
	__u32 dwval;
	struct {
		__u32 x0 : 11;
		__u32 res0 : 5;
		__u32 x1 : 11;
		__u32 res1 : 5;
	} bits;
};

union FMD_WIN_VERT_REG {
	__u32 dwval;
	struct {
		__u32 y0 : 11;
		__u32 res0 : 5;
		__u32 y1 : 11;
		__u32 res1 : 5;
	} bits;
};

#endif
