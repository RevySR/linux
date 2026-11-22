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
#ifndef __DISPLAY_DATA_TYPE_H__
#define __DISPLAY_DATA_TYPE_H__
#include <linux/types.h>
#include "dp_hal_datatype.h"

#ifndef NULL
	#ifdef __cplusplus
		#define NULL (0)
	#else
		#define NULL ((void *)0)
	#endif
#endif

typedef enum _HalTColorSpace {
	kHalColorSpace_BT601,
	kHalColorSpace_BT709,
	kHalColorSpace_BT2020_NCLYCC,
	kHalColorSpace_BT2020_CLYCC,
	kHalColorSpace_xvYCC,
	kHalColorSpace_RGB,
	kHalColorSpace_Max,
} THalColorSpace;

typedef enum {
	kHalColorFormat_YUV420_888,
	kHalColorFormat_YUV420_1088,
	kHalColorFormat_YUV420_101010,
	kHalColorFormat_YUV420_121212,

	kHalColorFormat_YUV422_888,
	kHalColorFormat_YUV422_1088,
	kHalColorFormat_YUV422_101010,
	kHalColorFormat_YUV422_121212,

	kHalColorFormat_YUV444_888,
	kHalColorFormat_YUV444_101010,
	kHalColorFormat_YUV444_121212,

	kHalColorFormat_RGB_888,
	kHalColorFormat_RGB_101010,
	kHalColorFormat_RGB_121212,
	kHalColorFormat_RGB_565,

	kHalColorFormat_Max,
} THalColorFormat;

typedef enum _THalHdrScheme {
	kHalHdrScheme_Sdr,
	kHalHdrScheme_Hdr10,
	kHalHdrScheme_Hdr10Plus,
	kHalHdrScheme_Sl_Hdr1,
	kHalHdrScheme_Sl_Hdr2,
	kHalHdrScheme_Hlg,
	kHalHdrScheme_DbVision,
	kHalHdrScheme_Max,
} THalHdrScheme;

/*
 * for WCE
 * */
#define MAX_WINDOW_SIZE_H (1920 * 16)
#define MAX_WINDOW_SIZE_V (1080 * 16)

typedef struct _THalWin {
	s32 h_start;
	u32 h_size;
	s32 v_start;
	u32 v_size;
} THalWin;

typedef enum {
	kHalDisplayAspectRatio_Auto,          // AFD, PAR, AR, WSS
	kHalDisplayAspectRatio_KeepSourceAr,  // display aspect ratio remains the same as source
	kHalDisplayAspectRatio_Full,
	kHalDisplayAspectRatio_16_9,
	kHalDisplayAspectRatio_4_3,
	kHalDisplayAspectRatio_Zoom,
	kHalDisplayAspectRatio_Max,
} THalDisplayAspectRatio;

typedef enum _THalDisplayMirrorMode {
	kHalDisplayMirrorMode_Disable,
	kHalDisplayMirrorMode_H,
	kHalDisplayMirrorMode_V,
	kHalDisplayMirrorMode_HV,
	kHalDisplayMirrorMode_Max,
} THalDisplayMirrorMode;

typedef struct  // PAR
{
	u16 wPar_X;  /**< par x */
	u16 wPar_Y;  /**< par y */
	u32 dwHSize; /**< Format Display HSize */
	u32 dwVSize; /**< Format Display VSize */
} TPARParameter;

typedef enum {
	EQ_AUTO,   /**< Auto eq */
	EQ_LOW,    /**< Low eq */
	EQ_MIDDLE, /**< Middle eq */
	EQ_HIGN,   /**< High eq */
	EQ_STRONG, /**< Strong eq */
} HdmiEq_t;

typedef enum tagHDMI_INFORMAT {
	HDMI_IN_RGB444,      /**< HDMI in format, RGB444 */
	HDMI_IN_YUV444,      /**< HDMI in format, YUV444 */
	HDMI_IN_YUV422,      /**< HDMI in format, YUV422 */
	DVI_IN_RGB444,       /**< HDMI in format, RGB444 */
	HDMI_IN_YUV420,      /**< HDMI in format, YUV422 */
	NONE_VIDEO_IN_FORMAT /**< None video in format */
} HDMI_INFORMAT;

typedef enum {
	AUDIO_44KHZ = 0,         /**< HDMI audio sample rate, 44KHz */
	AUDIO_NOT_INDICATED = 1, /**< HDMI audio sample rate, not indicated */
	AUDIO_48KHZ = 2,         /**< HDMI audio sample rate, 48KHz */
	AUDIO_32KHZ = 3,         /**< HDMI audio sample rate, 32KHz */
	AUDIO_22KHZ = 4,         /**< HDMI audio sample rate, 22KHz */
	AUDIO_24KHZ = 6,         /**< HDMI audio sample rate, 24KHz */
	AUDIO_88KHZ = 8,         /**< HDMI audio sample rate, 88KHz */
	AUDIO_96KHZ = 10,        /**< HDMI audio sample rate, 96KHz */
	AUDIO_176KHZ = 12,       /**< HDMI audio sample rate, 176KHz */
	AUDIO_192KHZ = 14,       /**< HDMI audio sample rate, 192KHz */
} HDMI_FSRATE;

typedef enum {
	HDMI_COLORDEPTH_LEGACY = 0,
	HDMI_COLORDEPTH_24BIT = 1,
	HDMI_COLORDEPTH_30BIT = 2,
	HDMI_COLORDEPTH_36BIT = 3,
	HDMI_COLORDEPTH_48BIT = 4
} HDMI_COLORDEPTH;

typedef struct {
	u8 bHdmiEnable;            /**< HDMI Enable */
	HDMI_INFORMAT eInputFormat;  /**< HDMI Video Format */
	HDMI_FSRATE eFsRate;         /**< HDMI Audio Sample Rate */
	u8 bIsPcm;                 /**< HDMI Audio PCM or Not */
	u32 acpLevel;              /**< HDMI ACP Level */
	HDMI_COLORDEPTH eColorDepth; /**<  HDMI color depth */
} SvpHDMIStatus_t;

struct vbi_buff_info {
	unsigned long buffno; /**< vbi buff no */
	void *p;              /**< vbi buffer */
};

typedef enum _TSourceId {
	kSourceId_Dummy,
	kSourceId_VideoDec,  // DTV/USB/OTT
	kSourceId_Image,
	kSourceId_HDMI_1,
	kSourceId_HDMI_2,
	kSourceId_HDMI_3,
	kSourceId_HDMI_4,
	kSourceId_CVBS_1,
	kSourceId_CVBS_2,
	kSourceId_CVBS_3,
	kSourceId_ATV,
	kSourceId_Max,
} TSourceId;

typedef struct _TColorRgb {
	u32 R;
	u32 G;
	u32 B;
} TColorRgb;

typedef enum _TColorFormat {
	kColorFormat_YUV420_888,
	kColorFormat_YUV420_1088,
	kColorFormat_YUV420_101010,
	kColorFormat_YUV420_121212,

	kColorFormat_YUV422_888,
	kColorFormat_YUV422_1088,
	kColorFormat_YUV422_101010,
	kColorFormat_YUV422_121212,

	kColorFormat_YUV444_888,
	kColorFormat_YUV444_101010,
	kColorFormat_YUV444_121212,

	kColorFormat_RGB_888,
	kColorFormat_RGB_101010,
	kColorFormat_RGB_121212,

	kColorFormat_DETN_ALPHA_1_BIT,
	kColorFormat_YUV420_101010_P010_Low,        // AFBD P010 Low 10bits commponents
	kColorFormat_YUV420_101010_P010_High,       // AFBD P010 High 10bits commponents

	kColorFormat_Max,
} TColorFormat;

typedef enum _TColorSpace {
	kColorSpace_BT601,
	kColorSpace_BT709,
	kColorSpace_BT2020_NCLYCC,
	kColorSpace_BT2020_CLYCC,
	kColorSpace_xvYCC,
	kColorSpace_RGB,
	kColorSpace_Max,
} TColorSpace;

typedef enum _THdrScheme {
	kHdrScheme_Sdr,
	kHdrScheme_Hdr10,
	kHdrScheme_Hdr10Plus,
	kHdrScheme_Hdr10Sgmip,
	kHdrScheme_Sl_Hdr1,
	kHdrScheme_Sl_Hdr2,
	kHdrScheme_Hlg,
	kHdrScheme_DbVision,
	kHdrScheme_DbVisionLowLatency,
	kHdrScheme_Max,
} THdrScheme;

typedef enum _TCompressFormat {
	kCompressFormat_PACK = 0,
	kCompressFormat_1D,
	kCompressFormat_2D,
	kCompressFormat_BLOCK_8x2,
	kCompressFormat_BLOCK_16x2,
	kCompressFormat_BLOCK_8x4,
	kCompressFormat_BLOCK_TAIL,
	kCompressFormat_Max,
} TCompressFormat;

typedef enum _TDisplayAspectRatio {
	kDisplayAspectRatio_Auto,          // AFD, PAR, AR, WSS
	kDisplayAspectRatio_KeepSourceAr,  // display aspect ratio remains the same as source
	kDisplayAspectRatio_Full,
	kDisplayAspectRatio_16_9,
	kDisplayAspectRatio_4_3,
	kDisplayAspectRatio_Zoom,
	kDisplayAspectRatio_Max,
} TDisplayAspectRatio;

typedef struct _TWin {
	s32 h_start;
	s32 h_size;
	s32 v_start;
	s32 v_size;
} TWin;

typedef struct _TWinSize {
	s32 h_size;
	s32 v_size;
} TWinSize;

typedef struct _TActiveWin {
	TWin full;
	TWin crop;
} TActiveWin;

typedef struct _TDisplayCfg {
	TActiveWin source;
	TActiveWin destination;
	TDisplayAspectRatio aspect_ratio;
} TDisplayCfg;

typedef enum _TDisplayMirrorMode {
	kDisplayMirrorMode_Disable,
	kDisplayMirrorMode_H,
	kDisplayMirrorMode_V,
	kDisplayMirrorMode_HV,
	kDisplayMirrorMode_Max,
} TDisplayMirrorMode;

typedef struct _TSignalTiming {
	u32 h_total;
	u32 v_total;
	u32 h_active;
	u32 v_active;
	u32 hde_start;      // from HS rising edge to HDE rising edge
	u32 vde_start;      // from VS rising edge to VDE rising edge
} TSignalTiming;

typedef enum _TCanvasAspectCode {
	kCanvasAspectCode_4_3,
	kCanvasAspectCode_16_9,
	kCanvasAspectCode_21_9,
	kCanvasAspectCode_Max,
	kCanvasAspectCode_Invalid,
} TCanvasAspectCode;

typedef enum _TVideoAspectCode {
	kVideoAspectCode_4_3,       // 4:3
	kVideoAspectCode_16_9,      // 16:9
	kVideoAspectCode_221_1,     // 2.21:1
	kVideoAspectCode_Max,
	kVideoAspectCode_Square,    // 1:1
	kVideoAspectCode_Invalid,
} TVideoAspectCode;

typedef enum _TVideoRangeMode {
	kVideoRangeMode_Auto,
	kVideoRangeMode_Limit,
	kVideoRangeMode_Full,
} TVideoRangeMode;

typedef struct _TSignalInfo {
	TSourceId    source_id;
	u32        signal_id;
	u32        frame_rate;
	bool         b_interlace;
	TColorFormat color_format;
	u32        color_space;
	THdrScheme   hdr_scheme;
	u32        *p_hdr_static_metadata;
	u32        *p_hdr_dynamic_metadata;

	bool b_full_range;   // for HDMI, full range / limit range
	bool b_timing_valid;
	TSignalTiming   timing;
	bool b_dvi_mode;
	u32 tmds_clock;
	u8 prmode;
	u32 audio_fs;
	u32 fifoErrCnt;
	u32 audioPktErrCnt;
} TSignalInfo;

/// TODO: should be removed
typedef enum tagEOutputType {
	_OUTPUT_MP_ = 0,
	_OUTPUT_PIP_,
	_OUTPUT_MAX_,
} EOutputType;
/** Main Picture Window */
#define _WT_MP_ (_OUTPUT_MP_)
/** Picture In Picture Window */
#define _WT_PP_ (_OUTPUT_PIP_)

/*
 * TODO: should be removed
 * */
typedef long  HRESULT;
#define SUCCEEDED(Status)         ((HRESULT)(Status)     >= 0)
#define FAILED(Status)            ((HRESULT)(Status)     <  0)
#define E_FAIL                    ((HRESULT)0x80004005L)
#define E_ACCESSDENIED            ((HRESULT)0x80070005L)
#define S_OK                      ((HRESULT)0x00000000L)
#define S_FALSE                   ((HRESULT)0x00000001L)

#endif
