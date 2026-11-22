/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * isp_comm.h for all v4l2 subdev manage
 *
 * Copyright (c) 2022 by Allwinnertech Co., Ltd.  http://www.allwinnertech.com
 *
 * Authors:  Ma YiFei <zhaowei@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */

#ifndef __BSP__ISP__COMM__H
#define __BSP__ISP__COMM__H
#include "../../isp_type.h"
#define USE_ENCPP

#define ISP_REG_TBL_LENGTH_33 33
#define ISP_REG_TBL_LENGTH_32 32
#define ISP_REG_TBL_LENGTH_17 17
#define ISP_REG_TBL_LENGTH_16 16
#define ISP_SHARP_RT_TBL_SIZE 128

#define ISP_WDR_TBL_SIZE 24
#define ISP_PFPN_TBL_SIZE 8
#define ISP_PLTM_LM_TBL_SIZE 128
#define ISP_PLTM_GTM_TBL_SIZE 4096
#define ISP_SHARP_RT_TBL_SIZE 128
#define ISP_CFPN_GAIN_CORR_TBL_SIZE 4096

#define ISP61X_CEM_TBL0_SIZE 0x1700
#define ISP61X_CEM_TBL1_SIZE 0x1440
#define ISP61X_CEM_TBL2_SIZE 0x1200
#define ISP61X_CEM_TBL3_SIZE 0x1200
#define ISP_CEM_MEM_SIZE (ISP61X_CEM_TBL0_SIZE + ISP61X_CEM_TBL1_SIZE + ISP61X_CEM_TBL2_SIZE + ISP61X_CEM_TBL3_SIZE)

#define ISP_WDR_SPLIT_CFG_MAX 21
#define ISP_WDR_COMM_CFG_MAX 13
#define ISP_SHARP_MAX 67
#define ENCPP_SHARP_MAX 47
#define ENCPP_LDCI_MAX 11
#define ENCPP_TOP_MAX 5
#define ENCODER_DENOISE_MAX 11
#define ISP_DENOISE_MAX 29
#define ISP_BLC_MAX 4
#define ISP_DPC_MAX 12
#define ISP_PLTM_DYNAMIC_MAX 14
#define ISP_CEM_MAX 5
#define ISP_TDF_MAX 46
#define ISP_EXP_CFG_MAX 19
#define ISP_GTM_HEQ_MAX 12
#define ISP_LCA_MAX 13
#define ISP_WDR_CFG_MAX 28
#define ISP_CFA_MAX 7
#define ISP_AWB_MAX 2
#define ISP_NRP_MAX 2
#define ISP_AF_MAX 3
#define ISP_DPC_COMM_MAX 10
#define ISP_RAW_CH_MAX 4

#define ISP_LSC_TEMP_NUM 6
#define ISP_MSC_TEMP_NUM 6
#define ISP_LSC_TBL_LENGTH (3*256)
#define ISP_MSC_TBL_LENGTH (3*484)
#define ISP_MSC_TBL_LUT_SIZE 11
#define ISP_GAMMA_TRIGGER_POINTS 5
#define ISP_GAMMA_TBL_LENGTH (3*1024)
#define ISP_CCM_TEMP_NUM 3
#define ISP_LCA_COMM_MAX 7
#define ISP_GCA_MAX 5
#define ISP_PLTM_MAX 26
#define ISP_SHARP_COMM_MAX 36
#define ISP_DENOISE_COMM_MAX 25
#define ISP_TDF_COMM_MAX 51
#define ENCPP_TOP_COMM_MAX 6
#define ENCPP_SHARP_COMM_MAX 28
#define ENCPP_LDCI_COMM_MAX 13
#define ISP_NRP_COMM_MAX 5
#define TEMP_COMP_MAX 14

#define ISP_MSC_TBL_SIZE 484
#define ISP_AE_ROW 18
#define ISP_AE_COL 24

#define ISP_HIST_NUM 256

#define ISP_AWB_ROW	24
#define ISP_AWB_COL	32

#define ISP_D3D_K_ROW 24
#define ISP_D3D_K_COL 32

#define ISP_MOT_TEX_ROW 24
#define ISP_MOT_TEX_COL 32

struct isp_rgb2rgb_gain_offset {
	HW_S16 matrix[3][3];
	HW_S16 offset[3];
};

/************   encpp and ispbe   *************/
struct encpp_top_config {
	HW_U8 ispbe_out_sel;
	HW_U8 texture_iir_en;
	HW_U8 texture_iir_stren;
	HW_U8 motion_iir_en;
	HW_U8 motion_iir_stren;
	HW_U8 sharp_en;
	HW_U8 ldci_en;
	HW_U8 mot_sens_ratio;
	HW_U8 cnr_ratio;

	HW_U16 gbl_satu_adj_lut[ISP_REG_TBL_LENGTH_16];
};

struct encpp_sharp_config {
	HW_U8 mot_info_intp_en;
	HW_U8 txt_info_intp_en;
	HW_U8 dir_hs_val_cv_en;
	HW_U8 dir_ms_val_cv_en;
	HW_U8 dir_hs_lum_cv_en;
	HW_U8 dir_ms_lum_cv_en;
	HW_U8 ndir_hs_val_cv_en;
	HW_U8 ndir_ms_val_cv_en;
	HW_U8 ndir_hs_lum_cv_en;
	HW_U8 ndir_ms_lum_cv_en;
	HW_U8 val_shift;
	HW_U8 out_sel;
	HW_U8 stat_src;
	HW_U8 hs_aa_ratio;
	HW_U8 hs_at_ratio;
	HW_U16 hs_smth_ratio;
	HW_U8 hsv_satu_slope;
	HW_U16 wht_clip_ratio;
	HW_U16 blk_clip_ratio;
	HW_U8 ss_map_stren;
	HW_U8 ls_fus_ratio;

	HW_U16 dir_hs_dth_edge_th;
	HW_U16 dir_hs_dth_edge_nsr;
	HW_U16 dir_hs_dth_flat_th;
	HW_U16 dir_hs_dth_flat_nsr;
	HW_U16 dir_hs_dth_slope;
	HW_U8 dir_hs_vn_ratio;
	HW_U8 dir_hs_nms_ratio;
	HW_U16 dir_hs_wht_stren;
	HW_U16 dir_hs_blk_stren;
	HW_U16 dir_hs_wht_clip_ratio;
	HW_U16 dir_hs_blk_clip_ratio;
	HW_U8 dir_hs_nms_lw_clip;

	HW_U16 dir_ms_dth_edge_th;
	HW_U16 dir_ms_dth_edge_nsr;
	HW_U16 dir_ms_dth_flat_th;
	HW_U16 dir_ms_dth_flat_nsr;
	HW_U16 dir_ms_dth_slope;
	HW_U8 dir_ms_vn_ratio;
	HW_U8 dir_ms_nms_ratio;
	HW_U16 dir_ms_wht_stren;
	HW_U16 dir_ms_blk_stren;
	HW_U16 dir_ms_wht_clip_ratio;
	HW_U16 dir_ms_blk_clip_ratio;
	HW_U8 dir_ms_nms_lw_clip;

	HW_U8 ndir_hs_edge_th;
	HW_U8 ndir_hs_edge_slope;
	HW_U8 ndir_hs_flat_th;
	HW_U8 ndir_hs_flat_slope;
	HW_U16 ndir_hs_wht_stren;
	HW_U16 ndir_hs_blk_stren;
	HW_U16 ndir_hs_wht_clip;
	HW_U16 ndir_hs_blk_clip;
	HW_U8 ndir_hs_mix_lw_clip;
	HW_U8 ndir_hs_mix_hi_clip;
	HW_U8 ndir_hs_vn_ratio;

	HW_U8 ndir_ms_edge_th;
	HW_U8 ndir_ms_edge_slope;
	HW_U8 ndir_ms_flat_th;
	HW_U8 ndir_ms_flat_slope;
	HW_U16 ndir_ms_wht_stren;
	HW_U16 ndir_ms_blk_stren;
	HW_U16 ndir_ms_wht_clip;
	HW_U16 ndir_ms_blk_clip;
	HW_U8 ndir_ms_mix_lw_clip;
	HW_U8 ndir_ms_mix_hi_clip;
	HW_U8 ndir_ms_vn_ratio;

	HW_U16 sharp_hs_value[ISP_REG_TBL_LENGTH_32];
	HW_U16 sharp_ms_value[ISP_REG_TBL_LENGTH_32];
	HW_U16 sharp_hs_lum[ISP_REG_TBL_LENGTH_32];
	HW_U16 sharp_ms_lum[ISP_REG_TBL_LENGTH_32];
	HW_U16 sharp_hsv[46];
	HW_U8 sharp_ls_map_lut[ISP_REG_TBL_LENGTH_32];
	HW_U8 sharp_texture_lut[ISP_REG_TBL_LENGTH_32];
	HW_U8 sharp_ratio_by_mot[ISP_SHARP_RT_TBL_SIZE];
	HW_U8 sharp_ratio_by_tex[ISP_SHARP_RT_TBL_SIZE];
};

struct encpp_ldci_config {
	HW_U8 ldci_mot0_en;
	HW_U8 ldci_mot1_en;
	HW_U8 ldci_txt_en;
	HW_U8 ldci_lum_diff_sup_en;
	HW_U8 ldci_mad_ratio;
	HW_U8 ldci_min_mad;
	HW_U8 ldci_up_slope_dark;
	HW_U8 ldci_up_slope_bright;
	HW_U8 ldci_dw_slope_dark;
	HW_U8 ldci_dw_slope_bright;
	HW_U8 ldci_eq_neg_enhance_stren;
	HW_U8 ldci_eq_pos_enhance_stren;
	HW_U8 ldci_eq_adj_ratio;
	HW_U16 ldci_strength;
	HW_U16 ldci_gain_lower;
	HW_U16 ldci_gain_upper;
	HW_U8 ldci_flt_ratio[6];
	HW_U8 ldci_stat_valid_block_w_num;
	HW_U8 ldci_stat_valid_block_h_num;

	HW_U8 ldci_txt_ratio_lut[ISP_REG_TBL_LENGTH_32];
	HW_U8 ldci_mot_ratio_lut[ISP_REG_TBL_LENGTH_32];
	HW_U8 ldci_lum_diff_lut[ISP_REG_TBL_LENGTH_32];
	HW_U8 ldci_map_pos_lut[ISP_REG_TBL_LENGTH_16];
	HW_U8 ldci_map_neg_lut[ISP_REG_TBL_LENGTH_16];
};

struct encoder_3dnr_config {
	unsigned char enable_3d_fliter;
	unsigned char adjust_pix_level_enable; // adjustment of coef pix level enable
	unsigned char smooth_filter_enable;    //* 3x3 smooth filter enable
	unsigned char max_pix_diff_th;         //* range[0~31]: maximum threshold of pixel difference
	unsigned char max_mad_th;              //* range[0~63]: maximum threshold of mad
	unsigned char max_mv_th;               //* range[0~63]: maximum threshold of motion vector
	unsigned char min_coef;                //* range[0~16]: minimum weight of 3d filter
	unsigned char max_coef;                //* range[0~16]: maximum weight of 3d filter,
};

struct encoder_2dnr_config {
	unsigned char enable_2d_fliter;
	unsigned char filter_strength_uv; //* range[0~255], 0 means close 2d filter, advice: 32
	unsigned char filter_strength_y;  //* range[0~255], 0 means close 2d filter, advice: 32
	unsigned char filter_th_uv;       //* range[0~15], advice: 2
	unsigned char filter_th_y;        //* range[0~15], advice: 2
};

struct encpp_ispbe_config {
	int encpp_ispbe_en;
	struct encpp_top_config encpp_ispbe_top_cfg;
	struct encpp_sharp_config encpp_ispbe_sharp_cfg;
	struct encpp_ldci_config encpp_ispbe_ldci_cfg;
};

struct isp_encpp_cfg_attr_data {
	struct encpp_ispbe_config encpp_ispbe_cfg;
	struct encoder_3dnr_config encoder_3dnr_cfg;
	struct encoder_2dnr_config encoder_2dnr_cfg;
};

#define RPMEG_BUF_LEN 124
#define LIBS_VER_STR_LEN 48
#define ISP_CFG_VER_STR_LEN 48
struct melis_isp_info_node {
	unsigned int exp_val;
	unsigned int exp_time;
	unsigned int gain_val;
	unsigned int total_gain_val;
	unsigned int lum_idx;
	unsigned short awb_color_temp;
	unsigned short awb_rgain;
	unsigned short awb_bgain;
	int contrast_level;
	int brightness_level;
	int sharpness_level;
	int saturation_level;
	int tdf_level;
	int denoise_level;
	int pltmwdr_level;
	int pltmwdr_next_stren;
	unsigned char libs_version[LIBS_VER_STR_LEN];
	char isp_cfg_version[ISP_CFG_VER_STR_LEN];
	unsigned char update_flag;
};

enum melis_isp_info_type {
	EXP_VAL = 0,
	EXP_TIME = 1,
	GAIN_VAL,
	TOTAL_GAIN_VAL,
	LUM_IDX,
	COLOR_TEMP,
	AWB_RGAIN,
	AWB_BGAIN,
	CONTRAST_LEVEL,
	BRIGHTNESS_LEVEL,
	SHARPNESS_LEVEL,
	SATURATION_LEVEL,
	TDNF_LEVEL,
	DENOISE_LEVEL,
	PLTM_LEVEL,
	PLTM_NEXT_STREN,

	LIBS_VER_STR,
	ISP_CFG_VER_STR = ((LIBS_VER_STR_LEN >> 2) + LIBS_VER_STR),
	MELIS_ISP_INFO_MAX = (ISP_CFG_VER_STR + (ISP_CFG_VER_STR_LEN >> 2)),
};

//typedef enum {
//	/*isp_ctrl*/
//	ISP_CTRL_MODULE_EN = 0,
//	ISP_CTRL_DIGITAL_GAIN,
//	ISP_CTRL_PLTMWDR_STR,
//	ISP_CTRL_DN_STR,
//	ISP_CTRL_3DN_STR,
//	ISP_CTRL_HIGH_LIGHT,
//	ISP_CTRL_BACK_LIGHT,
//	ISP_CTRL_WB_MGAIN,
//	ISP_CTRL_AGAIN_DGAIN,
//	ISP_CTRL_COLOR_EFFECT,
//	ISP_CTRL_AE_ROI,
//	ISP_CTRL_AF_METERING,
//	ISP_CTRL_COLOR_TEMP,
//	ISP_CTRL_EV_IDX,
//	ISP_CTRL_MAX_EV_IDX,
//	ISP_CTRL_PLTM_HARDWARE_STR,
//	ISP_CTRL_ISO_LUM_IDX,
//	ISP_CTRL_COLOR_SPACE,
//	ISP_CTRL_VENC2ISP_PARAM,
//	ISP_CTRL_NPU_NR_PARAM,
//	ISP_CTRL_TOTAL_GAIN,
//	ISP_CTRL_AE_EV_LV,
//	ISP_CTRL_AE_EV_LV_ADJ,
//	ISP_CTRL_AE_WEIGHT_LUM,
//	ISP_CTRL_AE_LOCK,
//	ISP_CTRL_AE_FACE_CFG,
//	ISP_CTRL_MIPI_SWITCH,
//	ISP_CTRL_AE_TABLE,
//	ISP_CTRL_AE_STATS,
//	ISP_CTRL_IR_STATUS,
//	ISP_CTRL_IR_AWB_GAIN,
//	ISP_CTRL_READ_BIN_PARAM,
//	ISP_CTRL_AE_ROI_TARGET,
//} hw_isp_ctrl_cfg_ids;

//struct ae_table {
//	unsigned int min_exp;
//	unsigned int max_exp;
//	unsigned int min_gain;
//	unsigned int max_gain;
//	unsigned int min_iris;
//	unsigned int max_iris;
//};

//struct ae_table_info {
//	struct ae_table ae_tbl[10];
//	int length;
//	int ev_step;
//	int shutter_shift;
//};

//typedef enum {
//	/*tunning_ctrl*/
//	ISP_CTRL_GET_SENSOR_CFG = 0,
//	ISP_CTRL_RPBUF_INIT,
//	ISP_CTRL_RPBUF_RELEASE,
//	ISP_CTRL_GET_ISP_PARAM,
//	ISP_CTRL_SET_ISP_PARAM,
//	ISP_CTRL_GET_LOG,
//	ISP_CTRL_GET_3A_STAT,
//} hw_tunning_ctrl_ids;

struct isp_ae_log_cfg {
	HW_S32 ae_frame_id;
	HW_U32 ev_sensor_exp_line;
	HW_U32 ev_exposure_time;
	HW_U32 ev_analog_gain;
	HW_U32 ev_digital_gain;
	HW_U32 ev_total_gain;
	HW_U32 ev_idx;
	HW_U32 ev_idx_max;
	HW_U32 ev_lv;
	HW_U32 ev_lv_adj;
	HW_S32 ae_target;
	HW_S32 ae_avg_lum;
	HW_S32 ae_weight_lum;
	HW_S32 ae_delta_exp_idx;
	HW_U32 ev_sensor_exp_line_short;
	HW_U32 ev_exposure_time_short;
	HW_U32 ev_analog_gain_short;
	HW_U32 ev_digital_gain_short;
	HW_U32 ratio_lm;
	HW_U16 ae_mode;
};

struct isp_awb_log_cfg {
	HW_S32 awb_frame_id;
	HW_U16 r_gain;
	HW_U16 gr_gain;
	HW_U16 gb_gain;
	HW_U16 b_gain;
	HW_S32 color_temp_output;
	HW_S32 color_temp_target;
	HW_U16 LightWinNum[10];
	HW_U16 LightTempMean[10];
};

struct isp_af_log_cfg {
	HW_S32 af_frame_id;
	HW_U32 last_code_output;
	HW_U32 real_code_output;
	HW_U32 std_code_output;
};

struct isp_iso_log_cfg {
	HW_U32 gain_idx;
	HW_U32 lum_idx;
	HW_S16 temp_enable;
	HW_S16 temperature;
	HW_S16 temperature_param[TEMP_COMP_MAX];
};

struct isp_pltm_log_cfg {
	HW_U16 pltm_auto_stren;
	HW_U16 pltm_sharp_hs_compensation;
	HW_U16 pltm_sharp_ms_compensation;
	HW_U16 pltm_sharp_ls_compensation;
	HW_U16 pltm_d2d_compensation;
	HW_U16 pltm_d3d_compensation;
	HW_U16 pltm_dark_block_num;
	HW_S32 cur_pic_lum;
	HW_S32 tar_pic_lum;
};

struct isp_log_cfg {
	struct isp_ae_log_cfg ae_log;
	struct isp_awb_log_cfg awb_log;
	struct isp_af_log_cfg af_log;
	struct isp_iso_log_cfg iso_log;
	struct isp_pltm_log_cfg pltm_log;
};

struct isp_ae_stats_s {
	HW_U32 win_pix_n;
	HW_U32 avg[ISP_AE_ROW*ISP_AE_COL];
	HW_U32 avg2[ISP_AE_ROW*ISP_AE_COL];
	HW_U32 hist[ISP_HIST_NUM];
	HW_U32 hist1[ISP_HIST_NUM];
};

struct isp_awb_stats_s {
	HW_U32 awb_avg_r[ISP_AWB_ROW][ISP_AWB_COL];	/*range 0~2048*/
	HW_U32 awb_avg_g[ISP_AWB_ROW][ISP_AWB_COL];
	HW_U32 awb_avg_b[ISP_AWB_ROW][ISP_AWB_COL];
	HW_U32 avg[ISP_AWB_ROW][ISP_AWB_COL];
};

struct isp_d3d_k_stats_s {
	HW_U8 k_stat[ISP_D3D_K_ROW][ISP_D3D_K_COL];
	HW_U8 k_start_avg;
};

struct isp_mot_tex_stats_s {
	HW_U8 d3d_mot_stat[ISP_MOT_TEX_ROW*ISP_MOT_TEX_COL];
	HW_U8 sharp_tex_stat[ISP_MOT_TEX_ROW*ISP_MOT_TEX_COL];
};

//struct tunning_sensor_cfg {
//	unsigned char isp_id;
//	unsigned short sensor_width;
//	unsigned short sensor_height;
//	unsigned short act_fps;
//	unsigned char wdr;
//};

//struct tunning_special_ctrl {
//	unsigned char ir;
//	unsigned char colorspace;
//};

//struct tunning_ctl_data {
//	unsigned short cfg_id;
//	char path[100];
//	struct tunning_sensor_cfg sensor_cfg;
//};

enum set_bin_step {
	SET_BIN_TEST_3A_TUNING = 0,
	SET_BIN_ISO_TRIGER = 1,
	SET_BIN_ISO_OTHER = 2,
	SET_BIN_TUNING_UPDATE = 3,
};

#endif
