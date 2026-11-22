/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */

#ifndef _VIN_VIDEO_SPECIAL_H_
#define _VIN_VIDEO_SPECIAL_H_

#include <linux/videodev2.h>
#include "vin_video.h"
//#include "../vin/vin-video/vin_video.h"
//#include "rt_common.h"
//enum {
//	/* encpp_ctrl */
//    /* ref to enum encpp_ctrl_id in [sunxi_isp.h] */
//	RT_CTRL_ENCPP_EN = 0, /* ISP_CTRL_ENCPP_EN */
//	RT_CTRL_ENCPP_STATIC_CFG,
//	RT_CTRL_ENCPP_DYNAMIC_CFG,
//	RT_CTRL_ENCODER_3DNR_CFG,
//	RT_CTRL_ENCODER_2DNR_CFG,
//	RT_CTRL_ENCPP_AE_STATS,
//	RT_CTRL_ENCPP_AE_ENV_LV,
//	RT_CTRL_ENCPP_AE_WEIGHT_LUM,
//};

#if IS_ENABLED(CONFIG_ISP_SERVER_MELIS)
//#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
//#define ISP_CTRL_ENCPP_EN ISP_CTRL_ENCPP_ISPBE_ENABLE
//#else
//#endif
int vin_open_special(int id);
int vin_s_input_special(int id, int i);
int vin_s_parm_special(int id, void *priv, struct v4l2_streamparm *parms);
int vin_close_special(int id);
int vin_s_fmt_special(int id, struct v4l2_format *f);
int vin_g_fmt_special(int id, struct v4l2_format *f);
int vin_dqbuffer_special(int id, struct vin_buffer **buf);
int vin_qbuffer_special(int id, struct vin_buffer *buf);

struct device *vin_get_dev(int id);
int vin_rt_dqbuffer_special(int id, struct vin_buffer **buf);
int vin_rt_qbuffer_special(int id, struct vin_buffer *buf);

int vin_streamon_special(int id, enum v4l2_buf_type i);
int vin_streamoff_special(int id, enum v4l2_buf_type i);
int vin_get_encpp_cfg(int id, unsigned char ctrl_id, void *value);
void vin_register_buffer_done_callback(int id, void *func);
int vin_isp_get_lv_special(int id, int mode_flag);
void vin_server_reset_special(int id, int mode_flag, int ir_on, int ir_flash_on);
int vin_get_isp_reg(int id, int act_flag, char *save_path);
int vin_s_ctrl_special(int id, unsigned int ctrl_id, int val);
int vin_isp_get_exp_gain_special(int id, struct sensor_exp_gain *exp_gain);
unsigned int vin_isp_get_exp_time_special(int id, unsigned int exp_us);
int vin_isp_get_hist_special(int id, unsigned int *hist);
int vin_isp_set_attr_cfg(int id, unsigned int ctrl_id, int value);
int vin_s_fmt_overlay_special(int id, struct v4l2_format *f);
int vin_overlay_special(int id, unsigned int on);
int vin_set_isp_attr_cfg_special(int id, void *value);
int vin_get_isp_attr_cfg_special(int id, void *value);
int vin_set_ve_online_cfg_special(int id, struct csi_ve_online_cfg *cfg);
void vin_get_sensor_name_special(int id, char *name);
void vin_get_sensor_resolution_special(int id, struct sensor_resolution *sensor_resolution);
void vin_sensor_fps_change_callback(int id, void *func);

void vin_register_tdmbuffer_done_callback(int id, void *func);
void vin_return_tdmbuffer_special(int id, struct vin_isp_tdm_event_status *status);
void vin_get_tdm_data_special(int id, struct vin_isp_tdm_data *data);
int vin_set_tdm_rxbuf_cnt_special(int id, unsigned int *count);
void vin_tunning_ctrl_special(int id, void *value);
int vin_get_sensor_reserve_addr(int id, SENSOR_ISP_CONFIG_S *sensor_isp_cfg);
int vin_set_tdm_drop_frame_special(int id, unsigned int *drop_frame_num);
int vin_force_reset_buffer(int video_id);
int vin_set_lowpw_cfg_special(int id, struct sensor_lowpw_cfg *cfg);
int vin_get_sensor_info_special(int id, struct sensor_config *sensor_cfg);
int vin_set_bk_buf_ready_special(int id);
int vin_get_isp_sei_info_special(int id, void *value);

int vin_s_dma_merge_mode_special(int id, int merge_mode);
int vin_set_tdm_lbc_mode_special(int id, enum tdm_lbc_mode lbc_mode);
int vin_set_buffer_mode_special(int id, unsigned char mode);
int vin_get_d3d_buf_size_special(int id, int *d3d_size);
int vin_set_notuse_d3d_buf_special(int id, int notuse_en);
int vin_set_dma_overlay_special(int id, void *value);
int vin_set_sclaer_resolution_special(int id, void *value);
int vidioc_vin_first_ptn_config_special(int id, struct vin_pattern_config *ptn);
int vin_set_tdm_speeddn_cfg_special(int id, struct tdm_speeddn_cfg *cfg);
int vidioc_vin_next_ptn_config_special(int id, struct vin_pattern_config *ptn);
int vin_set_ispbe_info_embed_special(int id, unsigned int ispbe_info_embed_en);
int vin_set_aiisp_mode_special(int id, struct tdm_aiisp_cfg *aiisp_cfg);
int vin_get_aiisp_information_special(int id, struct tdm_aiisp_inform *aiisp_inform);
int vin_aiisp_switch_special(int id, enum aiisp_switch_dir *aiisp_dir);
int vin_set_hdr_frame_special(int id, int en, int *ev_change, int lth);
int vin_get_merge_lbc_offset_special(int id, unsigned int *offset);
int vin_get_hdr_exif_special(int id, int idx, int *exp, int *gain, int *ev);
int vin_set_buf_with_flags_special(int id, unsigned char flags);
int vin_set_video_bit_width_special(int id, struct set_video_width *video_bit_width);
int vin_set_sensor_preroll_special(int id, struct sensor_preroll_cfg *preroll_cfg);
int vin_get_sensor_is_preroll_active_special(int id, bool *is_preroll_active);
int vin_set_online_mode_special(int id, unsigned char en);
#else

typedef struct tagsensor_isp_config_s {
	int tmp;
} SENSOR_ISP_CONFIG_S;


static inline int vin_open_special(int id)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_s_input_special(int id, int i)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_s_parm_special(int id, void *priv, struct v4l2_streamparm *parms)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_close_special(int id)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_s_fmt_special(int id, struct v4l2_format *f)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_g_fmt_special(int id, struct v4l2_format *f)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_dqbuffer_special(int id, struct vin_buffer **buf)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_qbuffer_special(int id, struct vin_buffer *buf)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_rt_dqbuffer_special(int id, struct vin_buffer **buf)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_rt_qbuffer_special(int id, struct vin_buffer *buf)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_streamon_special(int id, enum v4l2_buf_type i)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_streamoff_special(int id, enum v4l2_buf_type i)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_get_encpp_cfg(int id, unsigned char ctrl_id, void *value)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline void vin_register_buffer_done_callback(int id, void *func)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return ;
}
static inline int vin_isp_get_lv_special(int id, int mode_flag)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline void vin_server_reset_special(int id, int mode_flag, int ir_on, int ir_flash_on)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return ;
}
static inline int vin_get_isp_reg(int id, int act_flag, char *save_path)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_s_ctrl_special(int id, unsigned int ctrl_id, int val)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_isp_get_exp_gain_special(int id, struct sensor_exp_gain *exp_gain)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline unsigned int vin_isp_get_exp_time_special(int id, unsigned int exp_us)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_isp_get_hist_special(int id, unsigned int *hist)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_s_fmt_overlay_special(int id, struct v4l2_format *f)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_overlay_special(int id, unsigned int on)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_set_isp_attr_cfg_special(int id, void *value)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_get_isp_attr_cfg_special(int id, void *value)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_set_ve_online_cfg_special(int id, struct csi_ve_online_cfg *cfg)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline void vin_get_sensor_name_special(int id, char *name)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return ;
}
static inline void vin_get_sensor_resolution_special(int id, struct sensor_resolution *sensor_resolution)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return ;
}
static inline void vin_sensor_fps_change_callback(int id, void *func)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return ;
}

static inline void vin_register_tdmbuffer_done_callback(int id, void *func)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return ;
}
static inline void vin_return_tdmbuffer_special(int id, struct vin_isp_tdm_event_status *status)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return ;
}
static inline void vin_get_tdm_data_special(int id, struct vin_isp_tdm_data *data)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return ;
}
static inline int vin_set_tdm_rxbuf_cnt_special(int id, unsigned int *count)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline void vin_tunning_ctrl_special(int id, void *value)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return ;
}
static inline int vin_get_sensor_reserve_addr(int id, SENSOR_ISP_CONFIG_S *sensor_isp_cfg)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_set_tdm_drop_frame_special(int id, unsigned int *drop_frame_num)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_force_reset_buffer(int video_id)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_set_lowpw_cfg_special(int id, struct sensor_lowpw_cfg *cfg)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_get_sensor_info_special(int id, struct sensor_config *sensor_cfg)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_set_bk_buf_ready_special(int id)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_get_isp_sei_info_special(int id, void *value)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_s_dma_merge_mode_special(int id, int merge_mode)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_set_tdm_lbc_mode_special(int id, enum tdm_lbc_mode lbc_mode)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_set_sclaer_resolution_special(int id, void *value)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_set_dma_overlay_special(int id, void *value)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_set_buffer_mode_special(int id, unsigned char mode)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_get_d3d_buf_size_special(int id, int *d3d_size)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_set_notuse_d3d_buf_special(int id, int notuse_en)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
static inline int vin_set_isp_save_ae_special(int id)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_set_sensor_standby_special(int id, void *value)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_set_ispbe_info_embed_special(int id, unsigned int ispbe_info_embed_en)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_set_aiisp_mode_special(int id, struct tdm_aiisp_cfg *aiisp_cfg)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_get_aiisp_information_special(int id, struct tdm_aiisp_inform *aiisp_inform)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_aiisp_switch_special(int id, enum aiisp_switch_dir *aiisp_dir)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_set_hdr_frame_special(int id, int en, int *ev_change, int lth)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

int vin_get_hdr_exif_special(int id, int idx, int *exp, int *gain, int *ev)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_set_buf_with_flags_special(int id, unsigned char flags)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}

static inline int vin_set_online_mode_special(int id, unsigned char en)
{
	RT_LOGW("error, CONFIG_ISP_SERVER_MELIS not config");
	return 0;
}
#endif

#endif
