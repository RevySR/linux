// SPDX-License-Identifier: GPL-2.0-or-later
/*
 * Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd
 *
 * This software is licensed under the terms of the GNU General Public
 * License version 2, as published by the Free Software Foundation, and
 * may be copied, distributed, and modified under those terms.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 */

#ifndef _VEP100_REG_H_
#define _VEP100_REG_H_

#include <linux/types.h>
#include "vep100_regs/gtm_reg_type.h"
#include "vep100_regs/lce_stat_type.h"
#include "vep100_regs/md_regs_types.h"
#include "vep100_regs/me_regs_types.h"
#include "vep100_regs/fmd_regs_types.h"
#include "vep100_regs/dlc_stat_type.h"
#include "vep100_regs/tnr_regs_types.h"
#include "vep100_regs/vep_fe_top_regs_types.h"

#include "vep100_regs/dit_regs_types.h"
#include "vep100_regs/snr_regs_types.h"
#include "vep100_regs/asu_regs_types.h"
#include "vep100_regs/cti_regs_types.h"
#include "vep100_regs/ftd_regs_type.h"
#include "vep100_regs/sharp200_regs_types.h"
#include "vep100_regs/lce_map_reg_type.h"
#include "vep100_regs/dlc_map_reg_type.h"
#include "vep100_regs/ftc_regs_type.h"
#include "vep100_regs/vep_be_top_regs_types.h"

#include "vep100_regs/vep_top_regs_types.h"

#define VEP_BASE 0x05400000
#define FE_TOP_OFFSET    0x1000
#define MD_OFFSET   0x2000
#define ME_OFFSET   0x3000
#define TNR_OFFSET   0x4000
#define	DLC_STAT_OFFSET   0x5000
#define FMD_OFFSET   0x6000
#define LCESTAT_OFFSET   0x7000

#define BE_TOP_OFFSET 0x10000
#define DIT_OFFSET 0x11000
#define SNR_OFFSET 0x12000
#define ASU_OFFSET 0x18000
#define CTI_OFFSET 0x19000
#define SHARP_OFFSET 0x1A000
#define LCE_MAP_OFFSET 0x1E000
#define DLC_MAP_OFFSET   0x1B000
#define GTM_OFFSET 0x40000
#define FTD_OFFSET 0x20000
#define FTC_OFFSET 0x30000

#define VEP_MCLK_REG_OFFSET   0x0010
#define VEP_FE_CLK_REG_OFFSET 0x0014
#define VEP_BE_CLK_REG_OFFSET 0x0018
#define VEP_START_REG_OFFSET  0x0020
#define VEP_IRQ_STATUS_OFFSET 0x0030

#define VEP_IRQ_STATE_MASK 0x00110011

struct gtm_reg {
	/* GTM offset to VEP base: 0x40000 */
	CDC_CTRL_REG		ctrl;	    /* 0x0000 */
	CDC_SIZE_REG		cdc_size;	/* 0x0004 */
	u32		            res0[3];    /* 0x08~0x10 */

	CSC_CONST_REG		incscd0;	/* 0x0014 */
	CSC_CONST_REG		incscd1;	/* 0x0018 */
	CSC_CONST_REG		incscd2;	/* 0x001c */
	CSC_COEFF_REG		incscc00;	/* 0x0020 */
	CSC_COEFF_REG		incscc01;	/* 0x0024 */
	CSC_COEFF_REG		incscc02;	/* 0x0028 */
	CSC_CONST_REG		incscc03;	/* 0x002c */
	CSC_COEFF_REG		incscc10;	/* 0x0030 */
	CSC_COEFF_REG		incscc11;	/* 0x0034 */
	CSC_COEFF_REG		incscc12;	/* 0x0038 */
	CSC_CONST_REG		incscc13;	/* 0x003c */
	CSC_COEFF_REG		incscc20;	/* 0x0040 */
	CSC_COEFF_REG		incscc21;	/* 0x0044 */
	CSC_COEFF_REG		incscc22;	/* 0x0048 */
	CSC_CONST_REG		incscc23;	/* 0x004c */

	u32		            res1;		/* 0x0050 */
	CSC_CONST_REG		outcscd0;	/* 0x0054 */
	CSC_CONST_REG		outcscd1;	/* 0x0058 */
	CSC_CONST_REG		outcscd2;	/* 0x005c */
	CSC_COEFF_REG		outcscc00;	/* 0x0060 */
	CSC_COEFF_REG		outcscc01;	/* 0x0064 */
	CSC_COEFF_REG		outcscc02;	/* 0x0068 */
	CSC_CONST_REG		outcscc03;	/* 0x006c */
	CSC_COEFF_REG		outcscc10;	/* 0x0070 */
	CSC_COEFF_REG		outcscc11;	/* 0x0074 */
	CSC_COEFF_REG		outcscc12;	/* 0x0078 */
	CSC_CONST_REG		outcscc13;	/* 0x007c */
	CSC_COEFF_REG		outcscc20;	/* 0x0080 */
	CSC_COEFF_REG		outcscc21;	/* 0x0084 */
	CSC_COEFF_REG		outcscc22;	/* 0x0088 */
	CSC_CONST_REG		outcscc23;	/* 0x008c */

	unsigned int		res2[28];	/* 0x0090~0x00fc */

	GTM_DYNAMIC_EN_REG dynamic_mode;   /* 0x0100 */
	GTM_HL_TH_REG      highlight_th;   /* 0x0104 */
	GTM_HL_VAL_REG     highlight_val;   /* 0x0108 */
	GTM_HL_RATIO_REG   highlight_ratio; /* 0x010c */
	GTM_SRC_NIT_RANGE_REG src_nit_range;/* 0x0110 */
	GTM_SRC_MAX_NIT_REG src_max_nit;    /* 0x0114 */
	GTM_GAMUT_FRACTION_REG fraction_bit;/* 0x0118 */
	GTM_GAMUT_COEF_REG gamut_coef[9];   /* 0x011c~0x013c */

	unsigned int		res3[944];	/* 0x0140~0x0ffc */

	LUT_COEF_REG		lut0[729];	/* 0x1000 */
	unsigned int		res00[39];
	LUT_COEF_REG		lut1[648];	/* 0x1c00 */
	unsigned int		res11[120];
	LUT_COEF_REG		lut2[648];	/* 0x2800 */
	unsigned int		res22[120];
	LUT_COEF_REG		lut3[576];	/* 0x3400 */
	unsigned int		res33[192];
	LUT_COEF_REG		lut4[648];	/* 0x4000 */
	unsigned int		res44[120];
	LUT_COEF_REG		lut5[576];	/* 0x4c00 */
	unsigned int		res55[192];
	LUT_COEF_REG		lut6[576];	/* 0x5800 */
	unsigned int		res66[192];
	LUT_COEF_REG		lut7[512];	/* 0x6400~0x6bfc */

	unsigned int		res77[256];   /* 0x6c00~0x6ffc */

	GTM_CURVE_REG       clipcurve[1024];/* 0x7000~7ffc */

};

struct lce_start_reg {
	/* LCE_STAT offset to VEP base: 0x7000 */
	LCE_CTRL_REG lce_stat_ctrl;                           /* 0x0000 */
	LCE_STAT_WADDR_HIGH_REG lce_stat_waddr_high;          /* 0x0004 */
	LCE_STAT_WADDR_LOW_REG lce_stat_waddr_low;            /* 0x0008 */
	LCE_COLOR_RANGE_REG lce_color_range_reg;              /* 0x000C */
	LCE_FILTER_SIGMA_REG lce_filter_sigma;                /* 0x0010 */
	LCE_DETAIL_THR_REG lce_detail_thr;                    /* 0x0014 */
	LCE_BLACK_ENHANCE_REG lce_black_enhance_reg;          /* 0x0018 */
	LCE_WHITE_ENHANCE_REG lce_white_enhance_reg;          /* 0x001C */
	LCE_WORD_BLACK_STRENGTH_REG lce_word_black_strength;  /* 0x0020 */
	LCE_WORD_WHITE_STRENGTH_REG lce_word_white_strength;  /* 0x0024 */
	LCE_PURE_STRENGTH_REG lce_pure_strength;              /* 0x0028 */
	LCE_LUM_GAIN_REG lce_lum_gain;                        /* 0x002C */
	LCE_SAT_GAIN_REG lce_stat_gain;                       /* 0x0030 */
	/* add CSC */
	FTD_CSC_CONST_REG		incscd0;     /* 0x0034 */
	FTD_CSC_CONST_REG		incscd1;     /* 0x0038 */
	FTD_CSC_CONST_REG		incscd2;     /* 0x003C */
	FTD_CSC_COEFF_REG		incscc00;    /* 0x0040 */
	FTD_CSC_COEFF_REG		incscc01;    /* 0x0044 */
	FTD_CSC_COEFF_REG		incscc02;    /* 0x0048 */
	FTD_CSC_CONST_REG		incscc03;    /* 0x004C */
	FTD_CSC_COEFF_REG		incscc10;    /* 0x0050 */
	FTD_CSC_COEFF_REG		incscc11;    /* 0x0054 */
	FTD_CSC_COEFF_REG		incscc12;    /* 0x0058 */
	FTD_CSC_CONST_REG		incscc13;    /* 0x005C */
	FTD_CSC_COEFF_REG		incscc20;    /* 0x0060 */
	FTD_CSC_COEFF_REG		incscc21;    /* 0x0064 */
	FTD_CSC_COEFF_REG		incscc22;    /* 0x0068 */
	FTD_CSC_CONST_REG		incscc23;    /* 0x006C */
};

struct md_reg {
	/* MD offset to DI base: 0x1000 */
	union MD_PARA_REG md_para;                         /* 0x0000 */
	union MD_CONFIDENCE_PARA0_REG md_confidence_para0; /* 0x0004 */
	union MD_CONFIDENCE_PARA1_REG md_confidence_para1; /* 0x0008 */
	union MD_CONFIDENCE_PARA3_REG md_confidence_para2; /* 0x000C */
	union MD_CONFIDENCE_PARA3_REG md_confidence_para3; /* 0x0010*/
	union MD_CONFIDENCE_PARA3_REG md_confidence_para4; /* 0x0014*/
	u32 res[9];                                        /* 0x0018~0x0038*/
	union MD_CNT_REG feather_cnt;                      /* 0x003c*/
	union MD_CNT_REG flag_cnt[4];                      /* 0x0040~0x004c*/
};

struct me_reg {
	/* ME offset to VEP base: 0x3000 */
	union ME_CTRL_REG me_ctrl;
	union ME_SCORE_PARA_REG me_score_para;
	union ME_UPDATE_PARA_REG me_update_para;
	union ME_MV_INFO_REG me_mv_info_para;
};

struct fmd_reg {
	/* FMD offset to VEP base: 0x06000 */
	union FMD_FUNC_EN_REG fmd_func_en;                   /* 0x000 */
	union FMD_DIFF_TH0_REG fmd_diff_th0;                 /* 0x004 */
	union FMD_DIFF_TH1_REG fmd_diff_th1;                 /* 0x008 */
	union FMD_FEAT_TH0_REG fmd_feat_th0;                 /* 0x00C */
	union FMD_FEAT_TH1_REG fmd_feat_th1;				 /* 0x010 */
	union FMD_FEAT_TH2_REG fmd_feat_th2;				 /* 0x014 */
	union FMD_MOT_TH_REG fmd_mot_th;					 /* 0x018 */
	union FMD_TEXT_TH_REG fmd_text_th;                   /* 0x01C */
	union FMD_BLK_TH_REG fmd_blk_th;					 /* 0x020 */
	union FMD_ROW_TH_REG fmd_row_th;					 /* 0x024 */
	union FMD_GLB_SET_REG fmd_glb;					     /* 0x028 */
	u32 res0[13];                                        /* 0x02C~0x05c*/
	union FMD_FID_HIST_REG fmd_fid12;                    /* 0x060 */
	union FMD_FID_HIST_REG fmd_fid23;                    /* 0x064 */
	union FMD_FRD_HIST_REG fmd_frd02;                    /* 0x068 */
	union FMD_FRD_HIST_REG fmd_frd13;                    /* 0x06c */
	union FMD_FIELD_HIST_REG fmd_field_hist0;            /* 0x070 */
	union FMD_FIELD_HIST_REG fmd_field_hist1;            /* 0x074 */
	union FMD_BOB_HIST_REG field03_diff;                 /* 0x078 */
	union FMD_BOB_HIST_REG field12_diff;                 /* 0x07C */
	union FMD_BOB_HIST_REG top_field_diff;               /* 0x080 */
	union FMD_BOB_HIST_REG bot_field_diff;               /* 0x084 */
	union FMD_BOB_HIST_REG intra_frame_diff;             /* 0x088 */
	union FMD_BOB_HIST_REG field30_diff;                 /* 0x08C */
	union FMD_BOB_HIST_REG field21_diff;                 /* 0x090 */
	u32 res1[27];                                        /* 0x094~0x0fc*/
	u32 vofrsb_in_out_reg[128];                          /* 0x100  R/W reg */
};

struct tnr_reg {
	/* TNR offset to VEP base: 0x4000 */
	union TNR_STRENGTHS_REG TNR_STRENGTHS_REG;  /* 0x0000 */
	union TNR_DARK_RANGE_REG TNR_DARK_RANGE_REG;  /* 0x0004 */
	union TNR_DARK_STRENGTHS_REG TNR_DARK_STRENGTHS_REG;  /* 0x0008 */
	union TNR_Y_DARK_FUNC_REG TNR_Y_DARK_FUNC_REG;  /* 0x000C */
	union TNR_U_DARK_FUNC_REG TNR_U_DARK_FUNC_REG;  /* 0x0010 */
	union TNR_V_DARK_FUNC_REG TNR_V_DARK_FUNC_REG;  /* 0x0014 */
	union TNR_FEATHER_DETECT_REG TNR_FEATHER_DETECT_REG;  /* 0x0018 */
	union TNR_DT_FILTERING_REG TNR_DT_FILTERING_REG;   /* 0x001C */
	union TNR_WEIGHTS_LOWERBOUND_REG TNR_WEIGHTS_LOWERBOUND_REG;  /* 0x0020 */
	union TNR_ABNORMAL_DETECT_REG TNR_ABNORMAL_DETECT_REG;  /* 0x0024 */
	union TNR_TH_ACCUMULATION_REG TNR_TH_ACCUMULATION_REG;  /* 0x0028 */
	__u32 res0[9];  /* 0x02c~0x04c */
	union TNR_TH_DARK_DITHERING_REG TNR_TH_DARK_DITHERING_REG;  /* 0x050 */
	union TNR_RANDOM_FUNC_CONFIG_REG TNR_RANDOM_FUNC_CONFIG_REG;/* 0x054 */
	union TNR_RANDOM_GENERATOR_REG TNR_RANDOM_GENERATOR_REG;/* 0x058 */
	union TNR_MD_RESULT_REG TNR_MD_RESULT_REG;  /* 0x5c */
	union TNR_CROP_HORZ_REG TNR_CROP_HORZ_REG;
	union TNR_CROP_VERT_REG TNR_CROP_VERT_REG;
	union TNR_DEMO_HORZ_REG TNR_DEMO_HORZ_REG;  /* 0x68 */
	union TNR_DEMO_VERT_REG TNR_DEMO_VERT_REG;  /* 0x6c */
	union TNR_STATIC TNR_STATIC;  /* 0x70 */
	union TNR_SPECAIL_TH TNR_SPECAIL_TH;  /* 0x74 */
	union TNR_STATIC_TH TNR_STATIC_TH;  /* 0x78 */
	__u32 res1; /* 0x7c */
	union TNR_K_REG TNR_LUMA_LOW_K_REG[4];  /* 0x080~0x08c */
	union TNR_K_REG TNR_LUMA_HIGH_K_REG[4];  /* 0x090~0x09c */
	union TNR_K_REG TNR_CHROMA_K_REG[4];   /* 0x0a0~0x0ac */
	__u32 res2[20]; /* 0xb0~0xfc */
	union TNR_PIX_REG PIX_Y[16];  /* 0x0100~0x013C */
	union TNR_PIX_REG PIX_U[4];   /* 0x00140~0x014c */
	union TNR_PIX_REG PIX_V[4];   /* 0x00150~0x015C */
	union TNR_CNT_REG CUR_PDF[16];  /* 0x00160~0x019c */
	union TNR_CNT_REG PIX_Y_CNT[64]; /* 0x01A0~0x029C */
	union TNR_CNT_REG DARK_PROTECT_CNT;  /* 0x02a0 */
	union TNR_MEAN_REG TNR_MEAN_REG;  /* 0x02a4 */
	union TNR_SUM_WEIGHTS_Y_REG TNR_SUM_WEIGHTS_Y_REG; /* 0x02a8 */
	union TNR_SUM_WEIGHTS_U_REG TNR_SUM_WEIGHTS_U_REG;  /* 0x02ac */
	union TNR_SUM_WEIGHTS_V_REG TNR_SUM_WEIGHTS_V_REG;  /* 0x02b0 */
	union TNR_SUM_GAIN_Y_REG TNR_SUM_GAIN_Y_REG;    /* 0x02b4 */
	union TNR_SUM_GAIN_U_REG TNR_SUM_GAIN_U_REG;    /* 0x02b8 */
	union TNR_SUM_GAIN_V_REG TNR_SUM_GAIN_V_REG;    /* 0x02bc */
	union TNR_SUM_STILL_OUT_REG TNR_SUM_STILL_OUT_REG;  /* 0x02c0 */
	union TNR_SUM_WEIGHTS_Y_COUNTER_REG TNR_SUM_WEIGHTS_Y_COUNTER_REG; /* 0x02c4 */
	union TNR_SUM_GAIN_Y_COUNTER_REG TNR_SUM_GAIN_Y_COUNTER_REG;  /* 0x02c8 */
};

#define HIST_NUM 32
struct dlc_stat_reg {
	/* DLC_STAT offset to VEP base: 0x5000 */
	DLC_CTRL_REG dlc_ctrl;  /* 0x00 */
	IN_COLOR_RANGE_REG color_range;  /* 0x04 */
	DLC_STAT_DEMO_HORZ_REG dlc_demo_horz;  /* 0x08 */
	DLC_STAT_DEMO_VERT_REG dlc_demo_vert;  /* 0x0C */
	DLC_SAT_GAIN_REG hist[HIST_NUM];  /* 0x10~0x8c */
	CUR_PDF_REG cur_pdf[16]; /* 0x0090~0x0CC */
	MEAN_REG mean_lum;  /* 0x0D0 */
	MAXMIN_LUMA_REG max_min_lum; /* 0x0D4 */
	FULL_RANGE_REG full_num; /* 0x0D8 */
};

struct fe_top_reg {
	/* FE_TOP offset to VEP base: 0x01000 */
	union VEP_FE_SIZE fe_size;                            /* 0x0000 */
	union VEP_FE_FORMAT fe_format;                        /* 0x0004 */
	union VEP_FE_MODE_CTRL fe_mode_ctrl;                  /* 0x0008 */
	unsigned int res0;				      /* 0x000c */
	union VEP_FE_IN_FIELD_PITCH fe_inpitch[3];            /* 0x0010 ~ 0x0018 */
	unsigned int res1;				      /* 0x001c */
	union VEP_FE_OUT_PITCH fe_outpitch[3];                /* 0x0020 ~ 0x0028 */
	unsigned int res2;				      /* 0x002c */
	union VEP_FE_OUT_PITCH fe_flagpitch;                  /* 0x0030 */
	unsigned int res3;                                    /* 0x0034 */
	union VEP_FE_OUT_PITCH fe_mvpitch;                    /* 0x0038 */
	unsigned int res4;				      /* 0x003c */
	union TOP_LADDR_REG fe_tAddr_cur[3];                  /* 0x0040 ~ 0x0048 */
	union VEP_ADDR_EXT3 fe_curtAddrExt;                   /* 0x004C */
	union TOP_LADDR_REG fe_bAddr_cur[3];                  /* 0x0050 ~ 0x0058 */
	union VEP_ADDR_EXT3 fe_curbAddrExt;                   /* 0x005C */
	union TOP_LADDR_REG fe_tAddr_pre[3];                  /* 0x0060 ~ 0x0068 */
	union VEP_ADDR_EXT3 fe_pretAddrExt;                   /* 0x006C */
	union TOP_LADDR_REG fe_bAddr_pre[3];                  /* 0x0070 ~ 0x0078 */
	union VEP_ADDR_EXT3 fe_prebAddrExt;                   /* 0x007C */
	union TOP_LADDR_REG fe_outAddr[3];                    /* 0x0080 ~ 0x0088 */
	union VEP_ADDR_EXT3 fe_outAddrExt;                    /* 0x008c */
	union TOP_LADDR_REG fe_inFlagAddr;                    /* 0x0090 */
	union TOP_LADDR_REG fe_outFlagAddr;                   /* 0x0094 */
	union VEP_FE_FLAG_ADDR_EXT fe_flagAddrExt;            /* 0x0098 */
	unsigned int res5[5];				      /* 0x009c~0x00ac*/
	union TOP_LADDR_REG fe_inMvAddr;                      /* 0x00B0 */
	union TOP_LADDR_REG fe_outMvAddr;                     /* 0x00B4 */
	union VEP_FE_MV_ADDR_EXT fe_MvAddrExt;                /* 0x00B8 */
	unsigned int res6;				      /* 0x00BC */
	union TOP_LADDR_REG stat_wb_laddr;                    /* 0x0C0 */
	union TOP_HADDR_REG stat_wb_haddr;                    /* 0x0C4 */
};

struct dit_reg {
	/* DIT offset to VEP base: 0x11000 */
	union DIT_MODE_REG dit_mode;                        /* 0x000 */
	union DIT_CHROMA_BLEND_PARA_REG dit_blend_para;     /* 0x004 */
	union DIT_INTRA_INTP_REG dit_intra_para;            /* 0x008 */
	union DIT_INTER_INTP_REG dit_inter_para;            /* 0x00C */
	u32 res0[2];                                         /* 0x010-0x014 */
	union DIT_WIN_HORZ_REG dit_demoh;                   /* 0x018 */
	union DIT_WIN_VERT_REG dit_demov;                   /* 0x01C */
	union CHROMA_DIT_PARA_REG dit_chroma_para;          /* 0x020 */
	union MC_CONFIDENCE_PARA_REG mc_para;               /* 0x024 */
	union MC_CONFIDENCE_CORING_REG mc_coring;           /* 0x028 */
	u32 res1;                                           /* 0x02c */
	union DIT_WIN_HORZ_REG mc_demo_hoz;                 /* 0x030 */
	union DIT_WIN_VERT_REG mc_demo_ver;                 /* 0x034 */
	u32 res2[50];                                       /* 0x038~0x0fc */
	u32 dit_invofrsb[128];                              /* 0x0100 */
};

struct snr_reg {
	/* SNR offset to VEP base: 0x12000 */
	union SNR_CTL_REG snr_ctl;                                 /* 0x000 */
	union SNR_WNR_MNR_BLEND_REG wmnr_blend;                    /* 0x004 */
	union SNR_BIGLDR_REG wmnr_bigldr;                          /* 0x008 */
	union SNR_WNR_NOISE_GAIN_REG wnoise_lev_gain;              /* 0x00C */
	union SNR_GRAD_DTL_REG grad_dtl;                           /* 0x010 */
	union XTH83_REG grad44_xth;                                /* 0x014 */
	union YTH43_REG grad44_yth;                                /* 0x018 */
	union GRAD44_SLP_REG grad44_slp;                           /* 0x01C */
	union SNR_BLACK_RANGE_REG black_range;                     /* 0x020 */
	union SNR_BLACK_TH_REG black_th;                           /* 0x024 */
	union SNR_WNR_WEIGHT_REG wnr_tap35;                        /* 0x028 */
	union XTH84_REG wnr_tap3_xth;                              /* 0x02C */
	union YTH44_REG wnr_tap3_yth;                              /* 0x030 */
	union WNR_TAP3_SLP wnr_tap3_slp;                           /* 0x034 */
	union WNR_TAP3_SLP2 wnr_tap3_slp2;                         /* 0x038 */
	union XTH84_REG wnr_tap5_xth;                              /* 0x03C */
	union YTH44_REG wnr_tap5_yth;                              /* 0x040 */
	union WNR_TAP3_SLP wnr_tap5_slp;                           /* 0x044 */
	union WNR_TAP3_SLP2 wnr_tap5_slp2;                         /* 0x048 */
	union XTH84_REG wnr_texture_xth;                           /* 0x04C */
	union YTH54_REG wnr_texture_yth;                           /* 0x050 */
	union SNR_WNR_TEXTURE_SLP_REG wnr_texture_slp;             /* 0x054 */
	union XTHA2_REG wnr_weak_xth01;                            /* 0x058 */
	union XTHA2_REG wnr_weak_xth23;                            /* 0x05C */
	union YTH54_REG wnr_weak_yth;                              /* 0x060 */
	union SNR_WNR_WEAK_SLP_REG wnr_weak_slp;                   /* 0x064 */
	union XTHA3_REG wnr_angle_xth;                             /* 0x068 */
	union YTH43_REG wnr_angle_yth;                             /* 0x06C */
	union SNR_WNR_ANGLE_SLP_REG wnr_angle_slp;                 /* 0x070 */
	u32   res1[5];											   /* 0x074-0x084 */
	union SNR_MNR_TAP5_COEF_REG mnr_tap5_coef;                 /* 0x088 */
	union XTH93_REG mnr_filter5_xth;                           /* 0x08c */
	union YTH43_REG mnr_filter5_yth;                           /* 0x090 */
	union SNR_MNR_FILTER5_SLP_REG mnr_filter5_slp;             /* 0x094 */
	union SNR_MNR_TAP3_COEF_REG mnr_tap3_coef;                 /* 0x098 */
	union XTH93_REG mnr_filter3_xth;                           /* 0x09c */
	union YTH43_REG mnr_filter3_yth;                           /* 0x0a0 */
	union SNR_MNR_FILTER5_SLP_REG mnr_filter3_slp;             /* 0x0a4 */
	union SNR_MNR_GAIN_REG mnr_gain;                           /* 0x0a8 */
	union XTHA3_REG mnr_mos_xth;                               /* 0x0ac */
	union YTH53_REG mnr_mos_yth;                               /* 0x0b0 */
	union SNR_MNR_MOS_SLP_REG mnr_mos_slp;                     /* 0x0b4 */
	union XTH83_REG mnr_locldr_xth;                            /* 0x0b8 */
	union YTH43_REG mnr_locldr_yth;                            /* 0x0bc */
	union SNR_MNR_LOCLDR_SLP_REG mnr_locldr_slp;               /* 0x0c0 */
	union XTH83_REG wmnr_max_gain_uv_xth;                      /* 0x0c4 */
	union YTH43_REG wmnr_max_gain_uv_yth;                      /* 0x0c8 */
	union WMNR_MAX_GAIN_UV_SLP_REG wmnr_max_gain_uv_slp;       /* 0x0cc */
	u32   res2[4];											   /* 0x0d0-0x0dc */
	union SNR_BNR_GRAD_TH_REG bnr_grad_th;                     /* 0x0e0 */
	union SNR_BNR_GRAD_CORING_XTH_REG bnr_grad_coring_xth;     /* 0x0e4 */
	union YTH73_REG bnr_grad_yth;                              /* 0x0e8 */
	union SNR_BNR_GRAD_SLP_REG bnr_grad_slp;                   /* 0x0ec */
	union SNR_BNR_SUM_REG bnr_sum_para;                        /* 0x0f0 */
	union SNR_BNR_LOWBIT_TH_REG1 bnr_lowbit_th;                /* 0x0f4 */
	union SNR_BNR_LOWBIT_TH_REG2 bnr_lowbit_th2;               /* 0x0f8 */
	union XTH83_REG bnr_y2d1_xth;                              /* 0x0fc */
	union XTH83_REG bnr_y2d2_xth;                              /* 0x100 */
	union YTH73_REG bnr_y2d1_yth;                              /* 0x104 */
	union YTH73_REG bnr_y2d2_yth;                              /* 0x108 */
	union SNR_BNR_Y2D1_SLP_REG bnr_y2d1_slp;                   /* 0x10c */
	union SNR_BNR_Y2D2_SLP_REG bnr_y2d2_slp;                   /* 0x110 */
	union XTH84_REG bnr_texture_xth;                           /* 0x114 */
	union YTH84_REG bnr_texture_yth;                           /* 0x118 */
	union SNR_BNR_TEX_GAIN_SLP_REG1 bnr_texture_slp1;          /* 0x11c */
	union SNR_BNR_TEX_GAIN_SLP_REG2 bnr_texture_slp2;          /* 0x120 */
	union XTH84_REG bnr_mfilter_xth;                           /* 0x124 */
	union YTH44_REG bnr_mfilter_yth;                           /* 0x128 */
	union SNR_BNR_MFILTER_SLP_REG bnr_mfilter_slp;             /* 0x12c */
	union XTH84_REG bnr_tfilter_xth;                           /* 0x130 */
	union YTH44_REG bnr_tfilter_yth;                           /* 0x134 */
	union SNR_BNR_TFILTER_SLP_REG bnr_tfilter_slp;             /* 0x138 */
	union SNR_BNR_BLD_REG bnr_blend;                           /* 0x13c */
	union XTH93_REG bnr_uv_xth;                                /* 0x140 */
	union YTH43_REG bnr_uv_yth;                                /* 0x144 */
	union BNR_MAX_GAIN_UV_SLP_REG  bnr_uv_slp;                 /* 0x148 */
	union SNR_BLK_NOISE_REG bnr_noise;                         /* 0x14c */
	u32   res3[2];											   /* 0x150-0x154 */
	union SNR_DEBUG_Y_REG debug_y;                             /* 0x158 */
	union SNR_DEBUG_UV_REG debug_uv;                           /* 0x15c*/
	union SNR_PITCH block16_ldr_pitch;                         /* 0x160*/
	union SNR_LDDR inblk16_ldr_lddr;                           /* 0x164*/
	union SNR_LDDR outblk16_ldr_lddr;                          /* 0x168*/
	union SNR_HDDR blk16_ldr_hddr;                             /* 0x16c*/
	union SNR_PITCH block4_grad_pitch;                         /* 0x170*/
	union SNR_LDDR inblk4_grad_lddr;                           /* 0x174*/
	union SNR_LDDR outblk4_grad_lddr;                          /* 0x178*/
	union SNR_HDDR blk4_grad_hddr;                             /* 0x17c*/

	union SNR_DEMO_HORZ_REG demo_hor;                          /* 0x180 */
	union SNR_DEMO_VERT_REG demo_ver;                          /* 0x184 */
	u32   res4[2];											   /* 0x188-0x18C */
	union SNR_WNR_COLOR_GAIN_REG wnr_color_gain[64];           /* 0x190~0x28c*/
	union XTH82_REG skin_xth;                                  /* 0x290*/
	union YTH42_REG skin_yth;                                  /* 0x294*/
	union SKIN_SLP_REG skin_slp;                               /* 0x298*/
	u32   res5;											       /* 0x29C*/

	union SNR_CNT_REG sum_hoz[30];                             /* 0x2a0~0x314*/
	u32   res6[2];											   /* 0x318-0x31C*/
	union SNR_CNT_REG sum_ver[30];                             /* 0x320~0x394*/
	u32   res7[2];											   /* 0x398-0x39C*/
	union SNR_CNT_REG sum_cnt_hoz[30];                         /* 0x3a0~0x414*/
	u32   res8[2];											   /* 0x418-0x41C*/
	union SNR_CNT_REG sum_cnt_ver[30];                         /* 0x420~0x494*/
	u32   res9[2];											   /* 0x498-0x49C*/
	union SNR_CNT_REG bigldr_cnt;                              /* 0x4a0*/
	union SNR_CNT_REG glb_dtl;                                 /* 0x4a4*/
	union SNR_CNT_REG lowbit_pix_cnt;                          /* 0x4a8*/
};

struct asu_reg {
	/* ASU offset to VEP base: 0x18000 */
	ASU_CTRL_REG          ctrl;         /* 0x0000 */
	ASU_SCALING_RATIO_REG scale_ratio;  /* 0x0004 */
	ASU_STATUS_REG	      status;       /* 0x0008 */
	ASU_FIELD_CTRL_REG    field;        /* 0x000c */
	ASU_SCALE_MODE_REG    scalemode;    /* 0x0010 */
	unsigned int          res1[3];  /* 0x0014-1c */
	ASU_DIRECTION_THR_REG dirthr;   /* 0x0020 */
	unsigned int          res2[3];  /* 0x0024-2c */
	ASU_PEAKING_EN_REG    peak_en;  /* 0x0030 */
	ASU_PEAKING_STRENGTH_REG peak_strength; /* 0x0034 */
	ASU_PEAKING_RANGE_LIMIT_REG peak_range_limit; /* 0x0038 */
	ASU_PEAKING_PARAS_REG   peak_paras;  /* 0x003c */
	ASU_OUTSIZE_REG         outsize;     /* 0x0040 */
	unsigned int        res3;       /* 0x0044 */
	ASU_DEMO_HORZ_REG   demo_horz;  /* 0x0048 */
	ASU_DEMO_VERT_REG   demo_vert;  /* 0x004c */
	ASU_INSIZE_REG      ysize;      /* 0x0050 */
	ASU_HSTEP_REG       yhstep; /* 0x0054 */
	ASU_VSTEP_REG       yvstep; /* 0x0058 */
	unsigned int        res4;   /* 0x005c */
	ASU_HPHASE_REG      yhphase; /* 0x0060 */
	ASU_VPHASE0_REG     yvphase0; /* 0x0064 */
	ASU_VPHASE1_REG     yvphase1; /* 0x0068 */
	unsigned int        res5; /* 0x006c */
	ASU_INSIZE_REG      csize; /* 0x0070 */
	ASU_HSTEP_REG       chstep; /* 0x0074 */
	ASU_VSTEP_REG       cvstep; /* 0x0078 */
	unsigned int        res6; /* 0x007c */
	ASU_HPHASE_REG      chphase; /* 0x0080 */
	ASU_VPHASE0_REG     cvphase0; /* 0x0084 */
	ASU_VPHASE1_REG     cvphase1; /* 0x0088 */
	unsigned int        res7[29]; /* 0x008c-0xfc */
	ASU_COEFF_REG       yhcoeff0[32];   /* 0X0100-0x17c */
	unsigned int        res8[32];   /* 0X0180-0x1fc */
	ASU_COEFF_REG       yhcoeff1[32];   /* 0X0200-0x27c */
	unsigned int        res9[32];   /* 0X0280-0x2fc */
	ASU_COEFF_REG       yvcoeff[32];   /* 0X0300-0x37c */
	unsigned int        res10[32];   /* 0x0380-0x3fc */
	ASU_COEFF_REG       chcoeff0[32];   /* 0X0400-0x47c */
	unsigned int        res11[32];   /* 0X0480-0x4fc */
	ASU_COEFF_REG       chcoeff1[32];   /* 0X0500-0x57c */
	unsigned int        res12[32];   /* 0X0580-0x5fc */
	ASU_COEFF_REG       cvcoeff[32];   /* 0X0600-0x67c */
};

struct cti_reg {
	/* CTI offset to VEP base: 0x19000 */
	union CTI_CTRL_REG cti_ctrl;                         /* 0x0000 */
	u32        res1[3];                                  /* 0x0004-0x00C */
	union CTI_DELAY_CTRL_REG cti_delay_ctrl;             /* 0x0010 */
	union CTI_CORING_TH_REG cti_coring;                  /* 0x0014 */
	u32        res2[2];                                  /* 0x0018-0x01C */
	CTI_GAIN_CURVE_X_REG cti_hor_gain_curve_x;           /* 0x0020 */
	CTI_GAIN_CURVE_Y_REG cti_hor_gain_curve_y;           /* 0x0024 */
	CTI_GAIN_CURVE_SLOPE_REG cti_hor_gain_curve_slope;   /* 0x0028 */
	u32        res3;                                     /* 0x002C */
	CTI_GAIN_CURVE_X_REG cti_ver_gain_curve_x;           /* 0x0030 */
	CTI_GAIN_CURVE_Y_REG cti_ver_gain_curve_y;           /* 0x0034 */
	CTI_GAIN_CURVE_SLOPE_REG cti_ver_gain_curve_slope;   /* 0x0038 */
};

struct ftd_reg {
	/* FTD offset to VEP base: 0x20000 */
	FTD_CDC_CTRL_REG	ctrl;	        /* 0x0000 */
	u32                     res1[4];	/* 0x0004-0x010 */
	FTD_CSC_CONST_REG	incscd0;	/* 0x0014 */
	FTD_CSC_CONST_REG	incscd1;	/* 0x0018 */
	FTD_CSC_CONST_REG	incscd2;	/* 0x001c */
	FTD_CSC_COEFF_REG	incscc00;	/* 0x0020 */
	FTD_CSC_COEFF_REG	incscc01;	/* 0x0024 */
	FTD_CSC_COEFF_REG	incscc02;	/* 0x0028 */
	FTD_CSC_CONST_REG	incscc03;	/* 0x002c */
	FTD_CSC_COEFF_REG	incscc10;	/* 0x0030 */
	FTD_CSC_COEFF_REG	incscc11;	/* 0x0034 */
	FTD_CSC_COEFF_REG	incscc12;	/* 0x0038 */
	FTD_CSC_CONST_REG	incscc13;	/* 0x003c */
	FTD_CSC_COEFF_REG	incscc20;	/* 0x0040 */
	FTD_CSC_COEFF_REG	incscc21;	/* 0x0044 */
	FTD_CSC_COEFF_REG	incscc22;	/* 0x0048 */
	FTD_CSC_CONST_REG	incscc23;	/* 0x004c */
	u32                     res2[1005];     /* 0x0050-0x0FFC */
	FTD_LUT_COEF_REG	lut0[729];	/* 0x1000 */
	u32                     res3[39];	/* 0x1004-0x1BFC */
	FTD_LUT_COEF_REG	lut1[648];	/* 0x1c00 */
	u32                     res4[120];	/* 0x2624-0x27FC */
	FTD_LUT_COEF_REG	lut2[648];	/* 0x2800 */
	u32                     res5[120];	/* 0x3224-0x33FC */
	FTD_LUT_COEF_REG	lut3[576];	/* 0x3400 */
	u32                     res6[192];	/* 0x3D04-0x3FFC */
	FTD_LUT_COEF_REG	lut4[648];	/* 0x4000 */
	u32                     res7[120];	/* 0x4A24-0x4BFC */
	FTD_LUT_COEF_REG	lut5[576];	/* 0x4c00 */
	u32                     res8[192];	/* 0x5504-0x57FC */
	FTD_LUT_COEF_REG	lut6[576];	/* 0x5800 */
	u32                     res9[192];      /* 0x5824-0x63FC */
	FTD_LUT_COEF_REG	lut7[512];	/* 0x6400~0x6bfc */
};

struct sharp_reg {
	/* SHARP offset to VEP base: 0x1A000 */
	SHARP_CTRL_REG        ctrl;	                      /* 0x0000 */
	SHARP_SIZE_REG sharp_size;	                      /* 0x0004 */
	SHARP_DEMO_HORZ_REG		demo_horz;	      /* 0x0008 */
	SHARP_DEMO_VERT_REG	demo_vert;                    /* 0x000c */
	SHARP_CHANGE_PNT_REG	change_pnt;	              /* 0x0010 */
	SHARP_FEATURE_MAP_PARAS_REG      feature_map_paras;   /* 0x0014 */
	u32                         res0[2];                /* 0x0018-0x001C */
	SHARP_LUMA_BOUND_GAIN_REG	luma_bound_gain;    /* 0x0020 */
	u32                         res1[3];                /* 0x0024-0x002C */
	SHARP_HPF_BAND_GAIN_REG	hor_hpf_band_gain;	        /* 0x0030 */
	SHARP_HPF_BAND_GAIN_REG ver_hpf_band_gain;          /* 0x0034 */
	SHARP_HPF_BAND_GAIN_REG d45_hpf_band_gain;          /* 0x0038 */
	SHARP_HPF_BAND_GAIN_REG d135_hpf_band_gain;         /* 0x003c */
	SHARP_HPF_BAND_COEF_REG		hor_hpf_band0_coefs;	/* 0x0040 */
	SHARP_HPF_BAND_COEF_REG		hor_hpf_band1_coefs;    /* 0x0044 */
	SHARP_HPF_BAND_COEF_REG		hor_hpf_band2_coefs;	/* 0x0048 */
	u32                         res2;                   /* 0x004C */
	SHARP_HPF_BAND_COEF_REG		ver_hpf_band0_coefs;	/* 0x0050 */
	SHARP_HPF_BAND_COEF_REG		ver_hpf_band1_coefs;	/* 0x0054 */
	SHARP_HPF_BAND_COEF_REG		ver_hpf_band2_coefs;	/* 0x0058 */
	u32                         res3;                   /* 0x005C */
	SHARP_HPF_BAND_COEF_REG		d45_hpf_band0_coefs;	/* 0x0060 */
	SHARP_HPF_BAND_COEF_REG		d45_hpf_band1_coefs;	/* 0x0064 */
	SHARP_HPF_BAND_COEF_REG		d45_hpf_band2_coefs;	/* 0x0068 */
	u32                         res4;                   /* 0x006C */
	SHARP_HPF_BAND_COEF_REG		d135_hpf_band0_coefs;	/* 0x0070 */
	SHARP_HPF_BAND_COEF_REG		d135_hpf_band1_coefs;	/* 0x0074 */
	SHARP_HPF_BAND_COEF_REG		d135_hpf_band2_coefs;	/* 0x0078 */
	u32                         res5;                   /* 0x007C */
	SHARP_LUMA_POS_CURVE_X_REG		luma_pos_curve_x;		        /* 0x0080 */
	SHARP_LUMA_POS_CURVE_Y_REG		luma_pos_curve_y;		        /* 0x0084 */
	SHARP_LUMA_POS_CURVE_SLOPE_REG	luma_pos_curve_slope;	        /* 0x0088 */
	u32                         res6;                               /* 0x008C */
	SHARP_LUMA_NEG_CURVE_X_REG		luma_neg_curve_x;		        /* 0x0090 */
	SHARP_LUMA_NEG_CURVE_Y_REG		luma_neg_curve_y;		        /* 0x0094 */
	SHARP_LUMA_NEG_CURVE_SLOPE_REG	luma_neg_curve_slope;	        /* 0x0098 */
	u32                         res7;                               /* 0x009C */
	SHARP_HF_POS_CURVE_X_REG0		hf_pos_curve_x0;		/* 0x00A0 */
	SHARP_HF_POS_CURVE_X_REG1		hf_pos_curve_x1;		/* 0x00A4 */
	SHARP_HF_POS_CURVE_Y_REG0		hf_pos_curve_y0;		/* 0x00A8 */
	SHARP_HF_POS_CURVE_Y_REG1		hf_pos_curve_y1;		/* 0x00AC */
	SHARP_HF_POS_CURVE_SLOPE_REG0	hf_pos_curve_slope0;	/* 0x00B0 */
	SHARP_HF_POS_CURVE_SLOPE_REG1		hf_pos_curve_slope1;		/* 0x00B4 */
	u32                                 res8[2];                    /* 0x00B8-0x00BC */
	SHARP_HF_NEG_CURVE_X_REG0		hf_neg_curve_x0;		/* 0x00C0 */
	SHARP_HF_NEG_CURVE_X_REG1		hf_neg_curve_x1;		/* 0x00C4 */
	SHARP_HF_NEG_CURVE_Y_REG0		hf_neg_curve_y0;		/* 0x00C8 */
	SHARP_HF_NEG_CURVE_Y_REG1		hf_neg_curve_y1;		/* 0x00CC */
	SHARP_HF_NEG_CURVE_SLOPE_REG0		hf_neg_curve_slope0;		/* 0x00D0 */
	SHARP_HF_NEG_CURVE_SLOPE_REG1		hf_neg_curve_slope1;		/* 0x00D4 */
	SHARP_HF_GLOBAL_GAIN_REG            hf_global_gain;             /* 0x00D8 */
	u32                                 res9;                       /* 0x00DC */
	SHARP_PEAK_BASIC_WEIGHT_REG         peak_basic_weight;          /* 0x00E0 */
	u32                                 res10;                      /* 0x00E4 */
	SHARP_ADT_LPF_BAND0_COEF_REG        adt_lpf_band0_coefs;	/* 0x00E8 */
	u32                                 res11;                      /* 0x00EC */
	SHARP_DRT_SMOOTH_CURVE_X_REG        drt_smooth_curve_x;		/* 0x00F0 */
	SHARP_DRT_SMOOTH_CURVE_Y_REG        drt_smooth_curve_y;		/* 0x00F4 */
	SHARP_DRT_SMOOTH_CURVE_SLOPE_REG    drt_smooth_curve_slope;	/* 0x00F8 */
	u32                                 res12;                      /* 0x00FC */
	SHARP_CHROMA_COMP_GAIN_REG          chroma_comp_gain;		/* 0x0100 */
	SHARP_CC_BRIGHTEN_CURVE_X_REG       cc_brighten_curve_x;	/* 0x0104 */
	SHARP_CC_BRIGHTEN_CURVE_Y_REG       cc_brighten_curve_y;		/* 0x0108 */
	SHARP_CC_BRIGHTEN_CURVE_SLOPE_REG   cc_brighten_curve_slope;	/* 0x010c */
	SHARP_CC_DARKEN_CURVE_X_REG         cc_darken_curve_x;		/* 0x0110 */
	SHARP_CC_DARKEN_CURVE_Y_REG         cc_darken_curve_y;		/* 0x0114 */
	SHARP_CC_DARKEN_CURVE_SLOPE_REG     cc_darken_curve_slope;	/* 0x0118 */
	u32                                 res13;                      /* 0x011C */
	SHARP_SKIN_CTRL_REG skin_ctrl;						        /* 0x120 */
	SHARP_SKIN_STRENGTH_REG skin_strength;					        /* 0x124 */
};

struct lce_map_reg {
	LCE_MAP_CTRL_REG lce_map_ctrl;        //0x0000
	LCE_MAP_RADDR_HIGH_REG map_high_addr; //0x0004
	LCE_MAP_RADDR_LOW_REG  map_low_addr;  //0x0008
	LCE_MAP_SKIN_REG lce_skin;            //0x000C
	LCE_DEMO_HORZ_REG lce_demo_horz;      //0x0010
	LCE_DEMO_VERT_REG lce_demo_vert;      //0x0014

	// add CSC
	u32                     res0[2];      //0x0018-0x001C
	LCE_CSC_CONST_REG		incscd0;      //0x0020
	LCE_CSC_CONST_REG		incscd1;      //0x0024
	LCE_CSC_CONST_REG		incscd2;      //0x0028
	LCE_CSC_COEFF_REG		incscc00;     //0x002C
	LCE_CSC_COEFF_REG		incscc01;     //0x0030
	LCE_CSC_COEFF_REG		incscc02;     //0x0034
	LCE_CSC_CONST_REG		incscc03;     //0x0038
	LCE_CSC_COEFF_REG		incscc10;     //0x003C
	LCE_CSC_COEFF_REG		incscc11;     //0x0040
	LCE_CSC_COEFF_REG		incscc12;     //0x0044
	LCE_CSC_CONST_REG		incscc13;     //0x0048
	LCE_CSC_COEFF_REG		incscc20;     //0x004C
	LCE_CSC_COEFF_REG		incscc21;     //0x0050
	LCE_CSC_COEFF_REG		incscc22;     //0x0054
	LCE_CSC_CONST_REG		incscc23;     //0x0058

	u32                     res1;         //0x005C
	LCE_CSC_CONST_REG		outcscd0;     //0x0060
	LCE_CSC_CONST_REG		outcscd1;     //0x0064
	LCE_CSC_CONST_REG		outcscd2;     //0x0068
	LCE_CSC_COEFF_REG		outcscc00;    //0x006C
	LCE_CSC_COEFF_REG		outcscc01;    //0x0070
	LCE_CSC_COEFF_REG		outcscc02;    //0x0074
	LCE_CSC_CONST_REG		outcscc03;    //0x0078
	LCE_CSC_COEFF_REG		outcscc10;    //0x007C
	LCE_CSC_COEFF_REG		outcscc11;    //0x0080
	LCE_CSC_COEFF_REG		outcscc12;    //0x0084
	LCE_CSC_CONST_REG		outcscc13;    //0x0088
	LCE_CSC_COEFF_REG		outcscc20;    //0x008C
	LCE_CSC_COEFF_REG		outcscc21;    //0x0090
	LCE_CSC_COEFF_REG		outcscc22;    //0x0094
	LCE_CSC_CONST_REG		outcscc23;    //0x0098
};

struct dlc_map_reg {
	DLC_MAP_CTRL_REG dlc_map_ctrl;  //0x00
	DLC_MAP_GAIN_REG dlc_sat_gain;  //0x04
	DLC_MAP_SKIN_REG dlc_skin;      //0x08
	DLC_DEMO_HORZ_REG dlc_demo_horz;  //0x0C
	DLC_DEMO_VERT_REG dlc_demo_vert;  //0x10
	__u32 res[59];                 //0x14~0xfc
	DLC_MAP_TAL curve[1024];     //0x100

};

struct ftc_reg {
	/* FTC offset to VEP base: 0x28000 */
	FTC_CDC_CTRL_REG		ctrl;	    /* 0x0000 */
	FTC_SKINMAP_THR_REG     skin_thr;   /* 0x0004 */
	FTC_DEMO_REG            demo_horz;  /* 0x0008 */
	FTC_DEMO_REG            demo_vert;  /* 0x000C */
	u32                     res1;       /* 0x0010 */
	FTC_CSC_CONST_REG		incscd0;	/* 0x0014 */
	FTC_CSC_CONST_REG		incscd1;	/* 0x0018 */
	FTC_CSC_CONST_REG		incscd2;	/* 0x001c */
	FTC_CSC_COEFF_REG		incscc00;	/* 0x0020 */
	FTC_CSC_COEFF_REG		incscc01;	/* 0x0024 */
	FTC_CSC_COEFF_REG		incscc02;	/* 0x0028 */
	FTC_CSC_CONST_REG		incscc03;	/* 0x002c */
	FTC_CSC_COEFF_REG		incscc10;	/* 0x0030 */
	FTC_CSC_COEFF_REG		incscc11;	/* 0x0034 */
	FTC_CSC_COEFF_REG		incscc12;	/* 0x0038 */
	FTC_CSC_CONST_REG		incscc13;	/* 0x003c */
	FTC_CSC_COEFF_REG		incscc20;	/* 0x0040 */
	FTC_CSC_COEFF_REG		incscc21;	/* 0x0044 */
	FTC_CSC_COEFF_REG		incscc22;	/* 0x0048 */
	FTC_CSC_CONST_REG		incscc23;	/* 0x004c */
	u32                     res2;       /* 0x0050 */
	FTC_CSC_CONST_REG		outcscd0;	/* 0x0054 */
	FTC_CSC_CONST_REG		outcscd1;	/* 0x0058 */
	FTC_CSC_CONST_REG		outcscd2;	/* 0x005c */
	FTC_CSC_COEFF_REG		outcscc00;	/* 0x0060 */
	FTC_CSC_COEFF_REG		outcscc01;	/* 0x0064 */
	FTC_CSC_COEFF_REG		outcscc02;	/* 0x0068 */
	FTC_CSC_CONST_REG		outcscc03;	/* 0x006c */
	FTC_CSC_COEFF_REG		outcscc10;	/* 0x0070 */
	FTC_CSC_COEFF_REG		outcscc11;	/* 0x0074 */
	FTC_CSC_COEFF_REG		outcscc12;	/* 0x0078 */
	FTC_CSC_CONST_REG		outcscc13;	/* 0x007c */
	FTC_CSC_COEFF_REG		outcscc20;	/* 0x0080 */
	FTC_CSC_COEFF_REG		outcscc21;	/* 0x0084 */
	FTC_CSC_COEFF_REG		outcscc22;	/* 0x0088 */
	FTC_CSC_CONST_REG		outcscc23;	/* 0x008c */
	u32                     res3[988];  /* 0x0090-0x0FFC */
	FTC_LUT_COEF_REG		lut0[729];	/* 0x1000-0x1B60 */
	u32                     res4[39];	/* 0x1B64-0x1BFC */
	FTC_LUT_COEF_REG		lut1[648];	/* 0x1c00 */
	u32                     res5[120];	/* 0x2624-0x27FC */
	FTC_LUT_COEF_REG		lut2[648];	/* 0x2800 */
	u32                     res6[120];	/* 0x3224-0x33FC */
	FTC_LUT_COEF_REG		lut3[576];	/* 0x3400 */
	u32                     res7[192];	/* 0x3D04-0x3FFC */
	FTC_LUT_COEF_REG		lut4[648];	/* 0x4000 */
	u32                     res8[120];	/* 0x4A24-0x4BFC */
	FTC_LUT_COEF_REG		lut5[576];	/* 0x4c00 */
	u32                     res9[192];	/* 0x5504-0x57FC */
	FTC_LUT_COEF_REG		lut6[576];	/* 0x5800 */
	u32                     res10[192];  /* 0x5824-0x63FC */
	FTC_LUT_COEF_REG		lut7[512];	/* 0x6400~0x6bfc */
};

struct be_top_reg {
	/* BE_TOP offset to VEP base: 0x10000 */
	union VEP_BE_IN_SIZE be_in_size;                /* 0x0000 */
	union VEP_BE_OUT_SIZE be_out_size;              /* 0x0004 */
	union VEP_BE_FORMAT be_format;                  /* 0x0008 */
	union VEP_BE_MODE_CTRL be_mode_ctrl;            /* 0x000c */
	union VEP_BE_IN_FIELD_PITCH be_inpitch[3];      /* 0x0010 ~ 0x0018 */
	u32 res0;                                       /* 0x001c */
	union VEP_BE_OUT_PITCH be_outpitch[3];          /* 0x0020 ~ 0x0028 */
	u32 res1;                                       /* 0x002c */
	union VEP_BE_FLAG_PITCH be_flagpitch;           /* 0x0030 */
	u32 res2;                                       /* 0x0034 */
	union VEP_BE_FLAG_PITCH be_mvpitch;             /* 0x0038*/
	u32 res3;                                       /* 0x003c */
	union TOP_LADDR_REG be_cur_intAddr[3];          /* 0x0040 ~ 0x0048 */
	union VEP_ADDR_EXT3 be_cur_intAddrExt;          /* 0x004C */
	union TOP_LADDR_REG be_cur_inbAddr[3];          /* 0x0050 ~ 0x0058 */
	union VEP_ADDR_EXT3 be_cur_inbAddrExt;          /* 0x005C */
	union TOP_LADDR_REG be_pre_intAddr[3];          /* 0x0060 ~ 0x0068 */
	union VEP_ADDR_EXT3 be_pre_intAddrExt;          /* 0x006C */
	union TOP_LADDR_REG be_pre_inbAddr[3];          /* 0x0070 ~ 0x0078 */
	union VEP_ADDR_EXT3 be_pre_inbAddrExt;          /* 0x007C */
	union TOP_LADDR_REG be_outAddr[3];              /* 0x0080 ~ 0x0088*/
	union VEP_ADDR_EXT3 be_outAddrExt;              /* 0x008C*/
	union TOP_LADDR_REG be_inFlagAddr;              /* 0x0090*/
	u32 res4;                                       /* 0x0094*/
	union VEP_BE_INFLAG_ADDR_EXT be_flagAddrExt;    /* 0x0098*/
	u32 res5;
	union TOP_LADDR_REG be_inMvAddr;                /* 0x00A0*/
	union VEP_BE_MV_ADDR_EXT be_inMVAddrExt;        /* 0x00A4*/
	u32 res6[2];
	union TOP_LADDR_REG stat_wb_laddr;              /* 0x0B0 */
	union TOP_HADDR_REG stat_wb_haddr;              /* 0x0B4 */
};

struct top_reg {
	/* TOP offset to VEP base: 0x00000 */
	union VEP_IP_VERSION ip_version;                           /* 0x000 */
	__u32 res0;                                                /* 0x004*/
	union VEP_FUNC_VERSION func_version;                       /* 0x008 */
	__u32 res1;                                                /* 0x00c */
	union VEP_MCLK_CTRL mclk_ctrl;                             /* 0x010 */
	union VEP_FE_CLK_CTRL fe_clk;                              /* 0x014 */
	union VEP_BE_CLK_CTRL be_clk;                              /* 0x018 */
	__u32 res2;                                     /* 0x01c */
	union VEP_START start;                          /* 0x020 */
	union VEP_MODE_CTRL mode_ctrl;                  /* 0x024 */
	__u32 res3[2];					/* 0x028~0x02c */
	union VEP_IRQ_STATUS irq_status;                           /* 0x030 */
	union VEP_IRQ_CTRL irq_ctrl;                              /* 0x034 */
	__u32 res4[2];					/* 0x038~0x03c */
	union VEP_FE_STATUS fe_status;                             /* 0x040 */
	union VEP_BE_STATUS be_status;                             /* 0x044 */
	__u32 res5[2];					/* 0x048~0x04c */
	union VEP_RCQ_CTRL fe_rtmx_rcq;                            /* 0x050 */
	union TOP_LADDR_REG fe_rtmx_rcq_header_laddr;              /* 0x054 */
	union TOP_HADDR_REG fe_rtmx_rcq_header_haddr;              /* 0x058 */
	union VEP_RCQ_HEADER_LEN fe_rtmx_rcq_header_len;           /* 0x05C */
	union VEP_RCQ_CTRL be_rtmx_rcq;                            /* 0x060 */
	union TOP_LADDR_REG be_rtmx_rcq_header_laddr;              /* 0x064 */
	union TOP_HADDR_REG be_rtmx_rcq_header_haddr;              /* 0x068 */
	union VEP_RCQ_HEADER_LEN be_rtmx_rcq_header_len;           /* 0x06C */
	/* union TOP_LADDR_REG stat_wb_laddr; */                         /* 0x070 */
	/* union TOP_HADDR_REG stat_wb_haddr;  */                        /* 0x074 */
};

/* register of vep100 */
struct vep_reg {
	struct top_reg *top_reg;

	/* fe domain reg */
	struct fe_top_reg *fe_top_reg;
	struct md_reg *md_reg;
	struct me_reg *me_reg;
	struct tnr_reg *tnr_reg;
	struct dlc_stat_reg *dlc_stat_reg;
	struct fmd_reg *fmd_reg;
	struct lce_start_reg *lce_start_reg;

	/* be domain reg */
	struct be_top_reg *be_top_reg;
	struct dit_reg *dit_reg;
	struct snr_reg *snr_reg;
	/* reversed 20k */
	struct asu_reg *asu_reg;
	struct cti_reg *cti_reg;
	struct sharp_reg *sharp_reg;
	struct dlc_map_reg *dlc_map_reg;
	/* reversed 4k */
	struct lce_map_reg *lce_map_reg;
	/* reeversed 4k */
	/* 3DLut domain reg */
	struct ftd_reg *ftd_reg;
	struct ftc_reg *ftc_reg;
	struct gtm_reg *gtm_reg;
};

/**
 * set reg rcq data
 */
struct rcq_buff {
	s64 rcq_data_laddr; /* <in> rcq data address in hardware */
	int rcq_data_haddr;
	int rcq_data_len; /* <in/out> rcq data counter */
	unsigned int rcq_data_ptr[40000]; /* <in> rcq data buffer pointer */
	int rcq_header_len; /* <in/out> rcq header counter */
	unsigned int rcq_header_ptr[40000]; /* <in> rcq header buffer pointer */
	int rcq_debug_enable;
	int m_reg_cnt;
	int break_cnt;
	s64 previous_add;
	int ThisBlkLen;
	unsigned int data_blk_h8_sh24;
};

#endif /* _VEP100_REG_H_ */
