// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __DIT_REGS_TYPES_H
#define __DIT_REGS_TYPES_H

/* DIT */
union DIT_MODE_REG {
	__u32 dwval;
	struct {
		__u32 luma_mode : 1;
		__u32 res0 : 3;
		__u32 luma_motion_blend_en : 1;
		__u32 diag_intp_en : 1;
		__u32 res1 : 2;
		__u32 ela_demo_en : 1;
		__u32 field_weave_demo_en : 1;
		__u32 video_blend_demo_en : 1;
		__u32 mcdi_demo_en : 1;
		__u32 res2 : 4;
		__u32 chroma_mode : 1;
		__u32 res3 : 3;
		__u32 chroma_motion_blend_en : 1;
		__u32 res4 : 3;
		__u32 dit_polar : 1;
		__u32 res5 : 1;
		__u32 blksize : 1;
		__u32 res6 : 1;
		__u32 mcdi_en : 1;
		__u32 mcdi_c_en : 1;
		__u32 res7 : 1;
		__u32 dit_en : 1;
	} bits;
};

union DIT_CHROMA_BLEND_PARA_REG {
	__u32 dwval;
	struct {
		__u32 chroma_blend_mode : 4;
		__u32 res0 : 4;
		__u32 chroma_spatial_th : 8;
		__u32 res1 : 12;
		__u32 chroma_pix_static_th : 2;
		__u32 res2 : 2;
	} bits;
};

union DIT_INTRA_INTP_REG {
	__u32 dwval;
	struct {
		__u32 ela_a : 3;
		__u32 ela_en : 1;
		__u32 ela_c : 4;
		__u32 ela_cmax : 8;
		__u32 ela_maxrat : 2;
		__u32 res0 : 2;
		__u32 angle_limit : 5;
		__u32 res1 : 3;
		__u32 angle_const_th : 3;
		__u32 res2 : 1;
	} bits;
};

union DIT_INTER_INTP_REG {
	__u32 dwval;
	struct {
		__u32 field_weave_f1 : 1;
		__u32 video_exist_f1 : 1;
		__u32 field_weave_chroma_f1 : 1;
		__u32 res0 : 1;
		__u32 field_weave_phase_f1 : 2;
		__u32 res1 : 2;
		__u32 luma_cur_fac_f1 : 2;
		__u32 res2 : 2;
		__u32 chroma_cur_fac_f1 : 2;
		__u32 res3 : 2;
		__u32 field_weave_f2 : 1;
		__u32 video_exist_f2 : 1;
		__u32 field_weave_chroma_f2 : 1;
		__u32 res4 : 1;
		__u32 field_weave_phase_f2 : 2;
		__u32 res5 : 2;
		__u32 luma_cur_fac_f2 : 2;
		__u32 res6 : 2;
		__u32 chroma_cur_fac_f2 : 2;
		__u32 res7 : 2;
	} bits;
};

union CHROMA_DIT_PARA_REG {
	__u32 dwval;
	struct {
		__u32 chroma_front_protect_en : 1;
		__u32 res0 : 7;
		__u32 chroma_front_protect_th : 8;
		__u32 chroma_diff_th : 8;
		__u32 chroma_front_protect_factor : 5;
		__u32 res1 : 3;
	} bits;
};

/* WINDOW */
union DIT_WIN_HORZ_REG {
	__u32 dwval;
	struct {
		__u32 x0 : 11;
		__u32 res0 : 5;
		__u32 x1 : 11;
		__u32 res1 : 5;
	} bits;
};

union DIT_WIN_VERT_REG {
	__u32 dwval;
	struct {
		__u32 y0 : 11;
		__u32 res0 : 5;
		__u32 y1 : 11;
		__u32 res1 : 5;
	} bits;
};

union MC_CONFIDENCE_PARA_REG {
	__u32 dwval;
	struct {
		__u32 gain_core_th : 6;
		__u32 res0 : 2;
		__u32 gain_trans_bits : 3;
		__u32 res1 : 5;
		__u32 mc_mv_th_slow : 5;
		__u32 res2 : 3;
		__u32 mc_mv_th_fast : 5;
		__u32 res3 : 3;
	} bits;
};

union MC_CONFIDENCE_CORING_REG {
	__u32 dwval;
	struct {
		__u32 confidence_coring_th : 8;
		__u32 max_mv_cnt : 3;
		__u32 res0 : 21;
	} bits;
};

#endif
