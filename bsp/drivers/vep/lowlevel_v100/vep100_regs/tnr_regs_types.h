// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __TNR_REGS_TYPES_H
#define __TNR_REGS_TYPES_H

union TNR_STRENGTHS_REG {
	u32 dwval;
	struct {
		u32 TNR_STRENGTH : 2;  //0~1
		u32 res0 : 2;  //2~3
		u32 TNR_LUMA_EN : 1;  //4
		u32 res1 : 3; //bit5~7
		u32 TNR_CHROMA_EN : 1;//bit8
		u32 res2 : 3; //bit9~11
		u32 K_DIFF_BIT : 2;//bit12~13
		u32 res3 : 2;//bit 14~15
		u32 IS_LUMA_LOW : 1; //bit16
		u32 res4 : 3;//bit17~19
		u32 TNR_ADJUST_TH : 6;//bit20~25
		u32 res5 : 5;//bit26~31
		u32 demo_en : 1;
	} bits;
};

union TNR_DARK_RANGE_REG {
	u32 dwval;
	struct {
		u32 TH_DARK_V : 6;
		u32 res2 : 2;
		u32 TH_DARK_U : 6;
		u32 res1 : 2;
		u32 TH_DARK_Y : 6;
		u32 res0 : 10;
	} bits;
};

union TNR_DARK_STRENGTHS_REG {
	u32 dwval;
	struct {
		u32 DARK_PROTECT_STRENGTH_V : 3;
		u32 res2 : 5;
		u32 DARK_PROTECT_STRENGTH_U : 3;
		u32 res1 : 5;
		u32 DARK_PROTECT_STRENGTH_Y : 3;
		u32 res3 : 5;
		u32 PRE_MEAN : 8;
	} bits;
};

union TNR_Y_DARK_FUNC_REG {
	u32 dwval;
	struct {
		u32 STD_SHIFT_Y : 8;
		u32 STD_SLOPE_Y : 8;
		u32 AVG_SHIFT_Y : 8;
		u32 AVG_SLOPE_Y : 8;
	} bits;
};

union TNR_U_DARK_FUNC_REG {
	u32 dwval;
	struct {
		u32 STD_SHIFT_U : 8;
		u32 STD_SLOPE_U : 8;
		u32 AVG_SHIFT_U : 8;
		u32 AVG_SLOPE_U : 8;
	} bits;
};

union TNR_V_DARK_FUNC_REG {
	u32 dwval;
	struct {
		u32 STD_SHIFT_V : 8;
		u32 STD_SLOPE_V : 8;
		u32 AVG_SHIFT_V : 8;
		u32 AVG_SLOPE_V : 8;
	} bits;
};

union TNR_FEATHER_DETECT_REG {
	u32 dwval;
	struct {
		u32 TH_FEATHER3 : 3;
		u32 res2 : 5;
		u32 TH_FEATHER7 : 3;
		u32 res1 : 5;
		u32 TH_STRONG_FEATHER : 8;
		u32 res0 : 8;
	} bits;
};

union TNR_DT_FILTERING_REG {
	u32 dwval;
	struct {
		u32 TH_DT_FILTERED_CLAMP : 4;
		u32 res1 : 12;
		u32 TH_MAX_DT_FILTERED : 7;
		u32 res0 : 9;
	} bits;
};

union TNR_WEIGHTS_LOWERBOUND_REG {
	u32 dwval;
	struct {
		u32 TH_WEIGHTS_DOWN3 : 8;
		u32 TH_WEIGHTS_DOWN2 : 8;
		u32 TH_WEIGHTS_DOWN1 : 8;
		u32 TH_WEIGHTS_DOWN0 : 8;

	} bits;
};

union TNR_ABNORMAL_DETECT_REG {
	u32 dwval;
	struct {
		u32 TH_ABNORMAL_WEIGHT : 3;
		u32 res2 : 5;
		u32 TH_FILMMODE_MOVEMENT : 3;
		u32 res1 : 5;
		u32 TH_MAX_DIFF : 8;
		u32 res0 : 8;
	} bits;
};  //0x0024

union TNR_TH_ACCUMULATION_REG {
	u32 dwval;
	struct {
		u32 TH_SUM_WEIGHTS_V : 2;
		u32 res6 : 2;
		u32 TH_SUM_WEIGHTS_U : 2;
		u32 res5 : 2;
		u32 TH_SUM_WEIGHTS_Y : 2;
		u32 res4 : 6;
		u32 TH_SUM_GAIN_V : 2;
		u32 res3 : 2;
		u32 TH_SUM_GAIN_U : 2;
		u32 res1 : 2;
		u32 TH_SUM_GAIN_Y : 2;
		u32 res0 : 6;
	} bits;
};

//0x50
union TNR_TH_DARK_DITHERING_REG {
	u32 dwval;
	struct {
		u32 TH_RANDOM_DITHER_V : 4;
		u32 res2 : 4;
		u32 TH_RANDOM_DITHER_U : 4;
		u32 res1 : 4;
		u32 TH_RANDOM_DITHER_Y : 4;
		u32 res0 : 12;
	} bits;
};

//0x54
union TNR_RANDOM_FUNC_CONFIG_REG {
	u32 dwval;
	struct {
		u32 RAND_NUM_BITS : 5;
		u32 res3 : 3;
		u32 MOD_BITS : 5;
		u32 res2 : 3;
		u32 RAND_PARA_Q : 4;
		u32 res1 : 4;
		u32 RAND_PARA_P : 4;
		u32 res0 : 4;
	} bits;
};

union TNR_RANDOM_GENERATOR_REG {
	u32 dwval;
	struct {
		u32 RAND_GENERATOR : 32;
	} bits;
};

union TNR_MD_RESULT_REG {
	u32 dwval;
	struct {
		u32 IS_SCENE_CHANGED : 1;
		u32 res1 : 15;
		u32 IS_CONTAIN_BAD_FRAME : 1;
		u32 res0 : 15;
	} bits;
};  //0x5c

union TNR_CROP_HORZ_REG {
	u32 dwval;
	struct {
		u32 TNR_CROP_HORZ_START : 12;
		u32 res1 : 4;
		u32 TNR_CROP_HORZ_END : 12;
		u32 res0 : 4;
	} bits;
};

union TNR_CROP_VERT_REG {
	u32 dwval;
	struct {
		u32 TNR_CROP_VERT_START : 12;
		u32 res1 : 4;
		u32 TNR_CROP_VERT_END : 12;
		u32 res0 : 4;
	} bits;
};

union TNR_DEMO_HORZ_REG {
	u32 dwval;
	struct {
		u32 TNR_DEMO_HORZ_START : 13;
		u32 res1 : 3;
		u32 TNR_DEMO_HORZ_END : 13;
		u32 res0 : 3;
	} bits;
};  //0x68

union TNR_DEMO_VERT_REG {
	u32 dwval;
	struct {
		u32 TNR_DEMO_VERT_START : 13;
		u32 res1 : 3;
		u32 TNR_DEMO_VERT_END : 13;
		u32 res0 : 3;
	} bits;
};  //0x6c

union TNR_STATIC {
	u32 dwval;
	struct {
		u32 IS_STATIC : 1;//bit0
		u32 res0 : 3;//bit1~3
		u32 IS_SPECAIL : 1;//bit4
		u32 res1 : 3;//bit5~7
		u32 PIX_RESET : 1;//bit8
		u32 res2 : 3;//bit9~11
		u32 PIX_UPDATE : 1;//bit12
		u32 res3 : 3;//bit13~15
		u32 PIX_USE : 1;//bit16
		u32 res4 : 3;//bit17~19
		u32 RATHER_STATIC : 1;//bit20
		u32 res5 : 5;//bit21~25
		u32 NOISE_LEVEL : 2;//bit26~27
		u32 WHITE_NOISE_METER : 4;//bit28~31
	} bits;
};  //0x70

union TNR_SPECAIL_TH {
	u32 dwval;
	struct {
		u32 specail_th1 : 3;
		u32 res0 : 1;
		u32 specail_th2 : 3;
		u32 res1 : 1;
		u32 specail_uv_th : 3;
		u32 res2 : 1;
		u32 uv_change_th : 4;
		u32 res3 : 16;

	} bits;
};  //0x74

union TNR_STATIC_TH {
	u32 dwval;
	struct {
		u32 static_th1 : 3;//bit0~2
		u32 res0 : 1;//bit3
		u32 static_th2 : 3;//bit4~6
		u32 res1 : 1;//bit7
		u32 static_uv_th : 3;//bit8~10
		u32 res2 : 1;//bit11
		u32 pix_y_cnt_th : 4;//bit12~15
		u32 pix_uv_th : 3;//bit16~bit18
		u32 res3 : 1;//bit19
		u32 diff_th : 4;//bit20~23
		u32 res4 : 8;//bit24~31

	} bits;
};  //0x78

union TNR_MEAN_REG {
	u32 dwval;
	struct {
		u32 MEAN : 8;
		u32 IS_UV_CHANGE : 1;
		u32 res : 23;
	} bits;
};  //0x02a4


union TNR_SUM_WEIGHTS_Y_REG {
	u32 dwval;
	struct {
		u32 SUM_WEIGHTS_Y : 32;
	} bits;
}; //0x02a8

union TNR_SUM_WEIGHTS_U_REG {
	u32 dwval;
	struct {
		u32 SUM_WEIGHTS_U : 32;
	} bits;
};  //0x02ac

union TNR_SUM_WEIGHTS_V_REG {
	u32 dwval;
	struct {
		u32 SUM_WEIGHTS_V : 32;
	} bits;
};  //0x02b0

union TNR_SUM_GAIN_Y_REG {
	u32 dwval;
	struct {
		u32 SUM_GAIN_Y : 32;
	} bits;
};    //0x02b4

union TNR_SUM_GAIN_U_REG {
	u32 dwval;
	struct {
		u32 SUM_GAIN_U : 32;
	} bits;
};    //0x02b8

union TNR_SUM_GAIN_V_REG {
	u32 dwval;
	struct {
		u32 SUM_GAIN_V : 32;
	} bits;
};    //0x02bc

union TNR_SUM_STILL_OUT_REG {
	u32 dwval;
	struct {
		u32 SUM_STILL_OUT : 32;
	} bits;
};  //0x02c0


union TNR_SUM_WEIGHTS_Y_COUNTER_REG {
	u32 dwval;
	struct {
		u32 SUM_WEIGHTS_Y_COUNTER : 32;
	} bits;
}; //0x02c4

union TNR_SUM_GAIN_Y_COUNTER_REG {
	u32 dwval;
	struct {
		u32 SUM_GAIN_Y_COUNTER : 32;
	} bits;
};  //0x02c8




union TNR_PIX_REG {
	unsigned int dwval;
	struct {
		unsigned int cnt0 : 8;
		unsigned int cnt1 : 8;
		unsigned int cnt2 : 8;
		unsigned int cnt3 : 8;
	} bits;
};

union TNR_K_REG {
	unsigned int dwval;
	struct {
		unsigned int k0 : 8;
		unsigned int k1 : 8;
		unsigned int k2 : 8;
		unsigned int k3 : 8;
	} bits;
};

union TNR_CNT_REG {
	unsigned int dwval;
	struct {
		unsigned int cnt : 32;
	} bits;
};

#endif
