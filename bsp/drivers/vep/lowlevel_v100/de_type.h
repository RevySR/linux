// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef __DE_TYPE_H
#define __DE_TYPE_H

#include <linux/types.h>

#define FILENAMEMAX 300
#define ALL_PASSED (enum VEP_HW_FLAG)0

enum SCALPS {
	/* rgb */
	ARGB = 0,
	BGRA,
	AYUV = 0,
	VUYA,
	/* for uv combined */
	/* UVUV=0, VUVU, */
	VUVU = 0,
	UVUV,
	UYVY = 0,
	YUYV,
	VYUY,
	YVYU,
	/* rgb565 */
	RGB565 = 0,
	BGR565,
	ARGB4444 = 0,
	BGRA4444,
	ARGB1555 = 0,
	BGRA5551
};

enum SCALINMODE {
	PLANAR = 0,
	INTERLEAVED,
	UVCOMBINED,
	PLANARMB = 4,
	UVCOMBINEDMB = 6,
	UVCOMBINEDMB2 = 7 /* 128x32 */
};

enum SCALINFMT {
	INYUV444 = 0,
	INYUV422,
	INYUV420,
	INYUV411,
	INRGB565,
	INRGB888,
	INARGB4444,
	INARGB1555,
	/* INCSIRGB, */ /* =4, */
};

enum SCALOUTFMT {
	OUTPRGB888 = 0,
	OUTI0RGB888,
	OUTI1RGB888,
	OUTPYUV444 = 4,
	OUTPYUV420,
	OUTPYUV422,
	OUTPYUV411,
	OUTPUVCYUV420 = 13,
	OUTPUVCYUV422,
	OUTPUVCYUV411,
};

enum IMAGETYPE {
	IMAGEYUV420 = 0,
	IMAGEYUV422 = 2,
	IMAGEYUV411,
	IMAGEFLAG,
	IMAGERGB888,
	IMAGERGB16BIT,
	IMAGECSIRGB,
	IMAGEYUV444,
	IMAGEMV,
	IMAGEYUV420P10BE,
	IMAGEYUV444P10BE,
	IMAGEBMP = 20,
	IMAGEFILEBMP = 21,
	IMAGEBLKLDR16,
	IMAGEGRAD8,
	IMAGESTATWB,
};

enum SCALSRAMMAP {
	MODENORMAL,
	MODE4096,
	MODE2560,
};

typedef struct MD_MV_SNR_MEMINFO {
	__u32 addr;  /* hardware address */
	int len; /* all len are in bytes */
	__u8 *data;  /* software address */
	__u32 addr_hi;
} __md_me_snr_meminfo;

typedef struct MEMINFO {
	__u32 addr0;  /* hardware address */
	__u32 addr1;
	__u32 addr2;
	__s32 len0; /* all len are in bytes */
	__s32 len1;
	__s32 len2;
	__u8 *data0;  /* software address */
	__u8 *data1;
	__u8 *data2;
	__u8 *data3;
	__bool diupdate; /* added for deinterlace for test */
	__u32 addr0_hi;
	__u32 addr1_hi;
	__u32 addr2_hi;
} __meminfo;

/**
 * defeinfo
 */
typedef struct DEFEINFO {
	/* INPUT */
	__u8   in_ctrl;

	/**
	 * 0: from the interface of image0 to lcd
	 * 1: from the interface of image1 to lcd
	 * 2: from image0
	 * 3: from imgae1
	 */
	__u8   in_port_sel;

	__u8   in_byte_seq;
	__u8   in_scan_mod;
	__u8   in_data_mod;
	__u8   in_data_fmt;
	__u8   in_data_ps;
	__s32  scl_width;
	__s32  scl_height;

	/* DMA */
	__u32  ch0_buf_addr;
	__u32  ch1_buf_addr;
	__u32  ch2_buf_addr;
	__u8   field_loop_mod;
	__u8   field_vld_bit;
	__u8   field_cnt;
	__s32  src_width;
	__s32  src_height;
	__s32  ch0_oft_x;   /* pixel number */
	__s32  ch0_oft_y;

	/* OUTPUT */
	__u8   out_ctrl;
	__u8   out_port_sel;
	__u8   out_byte_seq;
	__u8   out_scan_mod;
	__u8   out_data_fmt;
	__u8   out_data_ps;
	__u8   out_alpha_en;
	__s32  out_width;
	__s32  out_height;
	__u8   lcd_field;   /* LCD current field */

	/* SCLAER */
	__u8   csc_mod;
	__u32  csctab[144];
	__u8   tapoffset_en;
	__u8   verttapsel;
	__u32  smth_mode;

	/* WB */
	__u32  ch3_buf_addr;
	__u32  ch4_buf_addr;
	__u32  ch5_buf_addr;
	__u8   wb_linestride_en;
	__s32  ch3_linestride;
	__s32  ch4_linestride;
	__s32  ch5_linestride;

	/* 3D */
	__u8   trD_en;
	__u8   trD_infmt;
	__u8   trD_outfmt;
	__u8   trD_LRconvert;
	__u8   trD_out_L;
	__u8   trD_out_field_cnt;
	__u8   trD_result_gen;

	/* DIT */
	__u8   di_en;
	__u8   di_mode;
	__u8   di_diagintp_en;
	__u8   di_tempdiff_en;
	__u32  di_pre_luma_addr;
	__u32  di_pre_chroma_addr;
	__u32  di_maf_addr;
	__u32  di_maf_addr_cur;
	__u8   di_loop_en;
	__u32  di_src_bot_first;
	__u32  di_field_cnt;
	__u32  di_rand_par;
	/* diaginterp parameters */
	__u32  diagintp_th0;
	__u32  diagintp_th1;
	__u32  diagintp_th2;
	__u32  diagintp_th3;
	__u32  sad_central_th;
	__u32  ambiguity_th;
	__u32  direct_dither_th;
	/* luma parameters */
	__u32  spatial_th2;
	__u32  spatial_th3;
	__u32  min_luma_th;
	__u32  max_Luma_th;
	__u32  avg_luma_shifter;
	__u32  pixel_static_th; /* PIXEL_STATIC_TH */
	/* chroma parameters */
	__u32  chroma_diff_th; /* CHROMA_DIFF_TH */
	__u32  di_pre_flag_sel; /* pre-flag register sel, 0: reg0xc0, 1:reg0xc4 */

	/* VERIFY and SIM */
	/* addr */
	__u32  simresult0_addr;
	__u32  simresult1_addr;
	__u32  simresult2_addr;
	__u32  simresult3_addr;

	/* file */
	__s8   normalfilename[FILENAMEMAX];
	__s8   difilename[FILENAMEMAX];
	__s8   befilename[FILENAMEMAX];
	/* setting */
	__u8   module_sel;  /* DEFE0/1/2 */
	__u32  wait_frame_cnt;  /* Wait frame count */
	__u8   randsrc_en;
	__u8   randdi_flag_en;
	/* ctrl */
	__u32  initdramen;  /* initial dram when verify */
	__u8   nogensim;
	__u8   noprogram2dram;
	__u8   openinterface;
	/* dump */
	__u8   bmpgen;
	__u32  di_debug;
	__u8   dumpcmpresult;
	__u8   dumpidma;
	__u8   dumpcsc;
	__u8   dumpscal;
	__u8   dumpdir;
	__u8   dumpresult;
	/* lcd */
	__u8   lcd_type;    /* output LCD type */
	__u8   lcd_sel;     /* LCDC0/1 */

	/* be */
	__u8   video_pipe;
	__u8   image_out_sel;   /* 0:lcd  6:fe */
	__u32  disp_xoff;
	__u32  disp_yoff;
	__u32  background;
	__u8   imagelayen;
	__u32  imagesrcaddr;

	/* OTHERS */
	__bool src_sel;

	__u8 alg;
} __defeinfo;

/**
 * scalpara
 */
typedef struct SCALPARA {
	/* COMMON */
	/* input */
	__u8 initl;        /* input interlaced fetch */
	__u8 infield;      /* field to fetch 0-even field; 1-odd field */
	__s32 inw0;        /* ch0 input width */
	__s32 inh0;        /* ch0 input height */
	__s32 inw1;        /* ch1/2 input width */
	__s32 inh1;        /* ch1/2 input height */

	/* output */
	__u8 outitl;       /* output interlaced */
	__u8 outfield;     /* output field 0-even field; 1-odd field */
	__s32 outw0;       /* ch0 output width */
	__s32 outh0;       /* ch0 output height */
	__s32 outw1;       /* ch1/2 output width */
	__s32 outh1;       /* ch1/2 output height */
	__u8 alpha_en;  /* ch3 enable */

	/* CSC */
	__s32 csccoeff[3][4];  /* input CSC coefficients */
	/* __u8 csc_sel; */

	__s32 sfh0;        /* ch0 horizontal scaler factor */
	__s32 sfh1;        /* ch1/2 horizontal scaler factor */
	__s32 sfv0;        /* ch0 vertical scaler factor */
	__s32 sfv1;        /* ch1/2 vertical scaler factor */
	__s32 h0phase;     /* ch0 horizontal initial phase */
	__s32 v0phase0;    /* ch0 vertical initial phase 0 */
	__s32 v0phase1;    /* ch0 vertical initial phase 1 */
	__s32 h1phase;     /* ch1/2 horizontal initial phase */
	__s32 v1phase0;    /* ch1/2 vertical initial phase 0 */
	__s32 v1phase1;    /* ch1/2 vertical initial phase 1 */

	__u32 ch0_horz_tab[64];  /* tap0~tap8, new for aw1623 */
	__u32 ch0_vert_tab[32];
	__u32 ch1_horz_tab[64];  /* tap0~tap8, new for aw1623 */
	__u32 ch1_vert_tab[32];
	__u32 ch3_horz_tab[64]; /* for alpha channel new for aw1633 */
	__u32 ch3_vert_tab[32]; /* for alpha channel new for aw1633 */

	/* fir init val */
	__s32 fir_init_val;

	/* alg */
	__u8 alg;

	/* tapoffset */
	__u8 tapoffset_en;   /* tap offset enable */
	__s8 tapoffh0[8];    /* ch0 scaler tap offset array in horizontal direction */
	__s8 tapoffh1[8];    /* ch1 scaler tap offset array in horizontal direction */
	__s8 tapoffv0[8];    /* ch0 scaler tap offset array in vertical direction */
	__s8 tapoffv1[8];    /* ch1 scaler tap offset array in vertical direction */

	/* WINDOW */
	__u8 win_en;        /* window enable */
	__s32 win_left;     /* window top-left x coordinate */
	__s32 win_top;      /* window top-left y coordinate */
	__s32 win_right;    /* window right-bottom x coordinate */
	__s32 win_bottom;   /* window right-bottom y coordinate */

	/* DUMP */
} __scalpara;

/**
 * defepara
 */
typedef struct DEFEPARA {
	/* scaler and peaking para */
	__scalpara scalpara;

	__u8   lcd_field;
	__u32  baseaddr;
	__u8   module_en;
	__u8   frame_rst;
	__u8   in_ctrl;
	__u8   out_ctrl;
	__u8   out_port_sel;
	__u8   gbl_rdy_en;
	__u8   wb_en;
	__u8   coef_rdy;
	__u8   reg_rdy;
	__u8   csc_bypass_en;
	/* __s32  fir_init_value;  */ /* added 2012-4-10, for clip error */
	__u16  trig_line;
	__u8   trig_field;
	__u64  ch0_buf_addr;
	__u64  ch1_buf_addr;
	__u64  ch2_buf_addr;
	__u8   field_loop_mod;
	__u8   field_vld_bit;
	__u8   field_cnt;
	__u8   ch0_blk_x0;
	__u8   ch0_blk_y0;
	__u8   ch0_blk_x1;
	__u8   ch1_blk_x0;
	__u8   ch1_blk_y0;
	__u8   ch1_blk_x1;
	__u8   ch2_blk_x0;
	__u8   ch2_blk_y0;
	__u8   ch2_blk_x1;
	__u32  ch0_line_strd;
	__u32  ch1_line_strd;
	__u32  ch2_line_strd;
	__u8   in_byte_seq;
	__u8   in_uvgb_diff_en;
	__u8   in_ayg_diff_en;
	__u8   in_scan_mod;
	__u8   in_data_mod;
	__u8   in_data_fmt;
	__u8   in_data_ps;
	__u64  ch3_buf_addr;
	__u64  ch4_buf_addr;
	__u64  ch5_buf_addr;
	__u8   wb_linestride_en;
	__u32  ch3_linestride;  /* added for aw1623, write back linestride */
	__u32  ch4_linestride;
	__u32  ch5_linestride;
	__u8   out_byte_seq;
	__u8   out_scan_mod;
	__u8   out_data_fmt;
	__u8   out_alpha_en;  /* added 20111010, for alpha channel, */
	__u8   out_data_ps;

	/* __u32  csc_coef[12]; */

	/* added 2010-10-23 for 3d image */
	__u8   trD_en;  /* 0: normal mode, 1: ssf/ssh/li/ci/, 2: top bottom */
	__u8   trD_infmt;
	__u8   trD_outfmt;
	__u8   trd_in_li_en;     /* input line interleaved */
	__u8   trD_colum_mode; /* ouput format , default line interleaved output */
	__u8   trD_out_ss_en;  /* for side by side */
	__u8   trD_out_cb_en;  /* for chequer board */
	__u8   trD_out_ci_en;  /* for colum interleaved */
	__u8   trD_out_tb_en;  /* for top bottom output, */
	/* difference with outinterlace, here the field not control by tv field polarity */
	__u8   trD_out_itl_en;
	/* for hdmi top_bottom 1, and for hdmi top_tottom interlace 3, */
	__u8   trd_out_field_cnt;
	__u64  trD_ch0_buf_addr;
	__u64  trD_ch1_buf_addr;
	__u64  trD_ch2_buf_addr;
	__u8   trD_ch0_blk_x0;
	__u8   trD_ch0_blk_y0;
	__u8   trD_ch0_blk_x1;
	__u8   trD_ch1_blk_x0;
	__u8   trD_ch1_blk_y0;
	__u8   trD_ch1_blk_x1;
	__u8   trD_ch2_blk_x0;
	__u8   trD_ch2_blk_y0;
	__u8   trD_ch2_blk_x1;
	__u32  trD_wb_stride;

	__u8   di_en;
	__u8   di_mode;
	__u8   di_diagintp_en;
	__u8   di_tempdiff_en;
	__u64  di_pre_luma_addr;
	__u64  di_pre_chroma_addr;
	__u64  di_maf_addr;
	__u64  di_maf_addr_cur;
	__u32  di_maf_line_strd;
	__u8   di_flag_out_en;  /* added for deinterlace flag out select */
	__u8   di_pre_flag_sel; /* 0:0xc0, 1:0xc4 */

	/* added 2012-4-11, for 3D deinterlace */
	__u64  trD_di_pre_luma_addr;
	__u64  trD_di_pre_chroma_addr;

	/* diaginterp parameters */
	__u32  di_diagintp_th0;
	__u32  di_diagintp_th1;
	__u32  di_diagintp_th2;
	__u32  di_diagintp_th3;
	__u32  di_sad_central_th;
	__u32  di_ambiguity_th;
	__u32  di_direct_dither_th;
	/* luma parameters */
	__u32  di_spatial_th2;
	__u32  di_spatial_th3;
	__u32  di_min_luma_th;
	__u32  di_max_luma_th;
	__u32  di_avg_luma_shifter;
	__u32  di_pixel_static_th;
	/* chroma */
	__u32 di_chroma_diff_th;

	/* performance parameters */
	__u8   di_luma_burst_len;
	__u8   di_chroma_burst_len;

	__u8 sram_map_sel;
	__u8 verify_outitl_reg;
} __defepara;

#endif
