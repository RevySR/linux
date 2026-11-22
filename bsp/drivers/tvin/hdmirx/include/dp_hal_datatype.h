/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2024 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs hdmirx driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */

#ifndef __DP_HAL_DATATYPE_H__
#define __DP_HAL_DATATYPE_H__
#include <linux/types.h>

typedef enum _dp_hal_src_id_t {
	kDpHalSrcId_Dummy,
	kDpHalSrcId_VidDec,
	kDpHalSrcId_HDMI_1,
	kDpHalSrcId_HDMI_2,
	kDpHalSrcId_HDMI_3,
	kDpHalSrcId_HDMI_4, // To be removed
	kDpHalSrcId_CVBS_1,
	kDpHalSrcId_CVBS_2,
	kDpHalSrcId_CVBS_3,
	kDpHalSrcId_ATV,
	kDpHalSrcId_Max,
} dp_hal_src_id_t;

typedef enum _dp_hal_sig_id_t {
	kDpHalSigId_NONE,
	kDpHalSigId_UNKNOWN,
	kDpHalSigId_PAL50,
	kDpHalSigId_PALM,
	kDpHalSigId_PALCN,
	kDpHalSigId_PAL60,
	kDpHalSigId_NTSCM,
	kDpHalSigId_NT443,
	kDpHalSigId_SECAM,
	kDpHalSigId_240P720,
	kDpHalSigId_240P1440,
	kDpHalSigId_288P720,
	kDpHalSigId_288P1440,
	kDpHalSigId_480I,
	kDpHalSigId_480P,
	kDpHalSigId_480P640,
	kDpHalSigId_576I,
	kDpHalSigId_576P,
	kDpHalSigId_720P,
	kDpHalSigId_1080I,
	kDpHalSigId_1080P,
	kDpHalSigId_1440P2560,
	kDpHalSigId_2160P1920,
	kDpHalSigId_2160P3840,
	kDpHalSigId_2160P4096,
	kDpHalSigId_XGA480I,
	kDpHalSigId_XGA480P,
	kDpHalSigId_XGA576I,
	kDpHalSigId_XGA576P,
	kDpHalSigId_XGA720P,
	kDpHalSigId_XGA1080I,
	kDpHalSigId_XGA1080P,
	kDpHalSigId_XGA640350,
	kDpHalSigId_XGA640400,
	kDpHalSigId_XGA640480,
	kDpHalSigId_XGA720400,
	kDpHalSigId_XGA720576,
	kDpHalSigId_XGA800600,
	kDpHalSigId_XGA832624,
	kDpHalSigId_XGA848480,
	kDpHalSigId_XGA960600,
	kDpHalSigId_XGA1024768,
	kDpHalSigId_XGA1152864,
	kDpHalSigId_XGA1152870,
	kDpHalSigId_XGA1280720,
	kDpHalSigId_XGA1280768,
	kDpHalSigId_XGA1280800,
	kDpHalSigId_XGA1280960,
	kDpHalSigId_XGA12801024,
	kDpHalSigId_XGA1360768,
	kDpHalSigId_XGA13651024,
	kDpHalSigId_XGA1366768,
	kDpHalSigId_XGA14001050,
	kDpHalSigId_XGA1440900,
	kDpHalSigId_XGA16001200,
	kDpHalSigId_XGA16801050,
	kDpHalSigId_XGA17921344,
	kDpHalSigId_XGA18561392,
	kDpHalSigId_XGA19201080,
	kDpHalSigId_XGA19201200,
	kDpHalSigId_XGA19201440,
	kDpHalSigId_XGA25601440,
	kDpHalSigId_XGA38402160,
	kDpHalSigId_XGA40962160,
	kDpHalSigId_Max,
} dp_hal_sig_id_t;

typedef enum {
	kDpHalColorSpace_BT601,
	kDpHalColorSpace_BT709,
	kDpHalColorSpace_BT2020_NCLYCC,
	kDpHalColorSpace_BT2020_CLYCC,
	kDpHalColorSpace_xvYCC,
	kDpHalColorSpace_RGB,
	kDpHalColorSpace_Max,
} dp_hal_color_space_t;

typedef enum {
	kDpHalColorFmt_YUV420_888,
	kDpHalColorFmt_Unused1,
	kDpHalColorFmt_YUV420_101010,
	kDpHalColorFmt_YUV420_121212,
	kDpHalColorFmt_YUV422_888,
	kDpHalColorFmt_Unused2,
	kDpHalColorFmt_YUV422_101010,
	kDpHalColorFmt_YUV422_121212,
	kDpHalColorFmt_YUV444_888,
	kDpHalColorFmt_YUV444_101010,
	kDpHalColorFmt_YUV444_121212,
	kDpHalColorFmt_RGB_888,
	kDpHalColorFmt_RGB_101010,
	kDpHalColorFmt_RGB_121212,
	kDpHalColorFmt_Unused3,
	kDpHalColorFmt_YUV420_101010_P010_Low,
	kDpHalColorFmt_YUV420_101010_P010_High,
kDpHalColorFmt_Max,
} dp_hal_color_fmt_t;

typedef enum {
	kDpHalHdrScheme_Sdr,
	kDpHalHdrScheme_Hdr10,
	kDpHalHdrScheme_Hdr10Plus,
	kDpHalHdrScheme_Sl_Hdr1,
	kDpHalHdrScheme_Sl_Hdr2,
	kDpHalHdrScheme_Hlg,
	kDpHalHdrScheme_DolbyVison,
	kDpHalHdrScheme_DolbyVisonLowLatency,
	kDpHalHdrScheme_Max,
} dp_hal_hdr_scheme_t;

typedef struct _dp_hal_resolution_t {
	u32 h_size;
	u32 v_size;
} dp_hal_resolution_t;

typedef struct _dp_hal_sig_info_t {
	dp_hal_src_id_t      src_id;
	dp_hal_sig_id_t      signal_id;
	u32                frame_rate_x100;
	bool                 b_interlace;
	dp_hal_color_fmt_t   color_format;
	dp_hal_color_space_t color_space;
	dp_hal_hdr_scheme_t  hdr_mode;
	bool                 b_full_range;
	dp_hal_resolution_t  resolution;
	bool                 b_dvi_mode;
	u32                atv_freq_khz;
} dp_hal_sig_info_t;

typedef struct {
	int ai_signal_mode;           // AI_SIGNAL_MODE_*
	dp_hal_sig_id_t dp_hal_sig_id; // kDpHalSigId_*
	const char *description;
} signal_mode_mapping_t;

typedef struct {
	int ai_signal_colorspace;      // AI_SIGNAL_COLORSPACE_*
	dp_hal_color_space_t dp_hal_colorspace;  // kDpHalColorSpace_*
	const char *description;
} colorspace_mapping_t;

#endif
