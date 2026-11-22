/* SPDX-License-Identifier: GPL-2.0-or-later */
/*******************************************************************************
 * Allwinner SoCs Hdmi2.1 Driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#ifndef _DWQP_DEV_H_
#define _DWQP_DEV_H_

#include <drm/drm_print.h>
#include <linux/i2c.h>
#include "../shdmi_base.h"
#include "../shdmi_edid.h"

#define SHDMI_FRL_MAX_LANES         (4)
#define SHDMI_VIC_SPEC_MAX          (219)
#define SHDMI_VIC_NON_STANDARD_MIN  (300)

/*******************************************************************************
 * @desc: dwqp hdcp enum type define
 ******************************************************************************/
/**
 * @desc: HDCP state enumeration
 * - eDWQP_HDCP_DISABLED: HDCP feature is disabled
 * - eDWQP_HDCP_ING     : HDCP authentication in progress
 * - eDWQP_HDCP_FAILED  : HDCP authentication failed
 * - eDWQP_HDCP_SUCCESS : HDCP authentication successful
 */
enum dwqp_hdcp_state_e{
	eDWQP_HDCP_DISABLED = 0,
	eDWQP_HDCP_ING      = 1,
	eDWQP_HDCP_FAILED   = 2,
	eDWQP_HDCP_SUCCESS  = 3,
};

/**
 * @desc: HDCP version type enumeration
 * - eDWQP_HDCP_TYPE_NULL  : Invalid HDCP type
 * - eDWQP_HDCP_TYPE_HDCP1x: HDCP 1.x version
 * - eDWQP_HDCP_TYPE_HDCP2x: HDCP 2.x version
 */
enum dwqp_hdcp_type_e {
	eDWQP_HDCP_TYPE_NULL   = -1,
	eDWQP_HDCP_TYPE_HDCP1x = 0,
	eDWQP_HDCP_TYPE_HDCP2x = 1,
};

/**
 * @desc: HDCP path enumeration
 * - eDWQP_HDCP_PATH_NULL  : Invalid HDCP path
 * - eDWQP_HDCP_PATH_HDCP1x: HDCP 1.x authentication path
 * - eDWQP_HDCP_PATH_HDCP2x: HDCP 2.x authentication path
 */
enum dwqp_hdcp_path_e {
	eDWQP_HDCP_PATH_NULL   = -1,
	eDWQP_HDCP_PATH_HDCP1x = 0,
	eDWQP_HDCP_PATH_HDCP2x = 1,
};

/*******************************************************************************
 * @desc: dwqp audio enum type define
 ******************************************************************************/
/**
 * @desc: Audio interface type enumeration
 * - eDWQP_AUD_PA      : Pulse Audio interface
 * - eDWQP_AUD_I2S     : I2S audio interface
 * - eDWQP_AUD_SPDIF   : SPDIF audio interface
 * - eDWQP_AUD_INTF_MAX: Maximum audio interface type
 */
enum dwqp_aud_interface_e {
	eDWQP_AUD_PA    = 0,
	eDWQP_AUD_I2S   = 1,
	eDWQP_AUD_SPDIF = 2,
	eDWQP_AUD_INTF_MAX
};

/**
 * @desc: Audio packet type enumeration
 * - eDWQP_AUD_TYPE_ASP  : Audio Sample Packet (L-PCM and IEC 61937 compressed formats)
 * - eDWQP_AUD_TYPE_OBA  : One Bit Audio Sample Packet
 * - eDWQP_AUD_TYPE_DST  : DST Audio Packet
 * - eDWQP_AUD_TYPE_HBR  : High Bitrate (HBR) Audio Stream Packet(IEC 61937)
 * - eDWQP_AUD_TYPE_MSASP: Multi-Stream Audio Sample Packet (L-PCM and IEC 61937 compressed formats)
 * - eDWQP_AUD_TYPE_MSOBA: One-Bit Multi-Stream Audio Sample Packet
 * - eDWQP_AUD_TYPE_3DASP: 3D Audio Sample Packet (L-PCM format only)
 * - eDWQP_AUD_TYPE_3DOBA: One Bit 3D Audio Sample Packet
 */
enum dwqp_aud_packet_type_e {
	eDWQP_AUD_TYPE_ASP = 0,
	eDWQP_AUD_TYPE_OBA = 1,
	eDWQP_AUD_TYPE_DST = 2,
	eDWQP_AUD_TYPE_HBR = 3,
	eDWQP_AUD_TYPE_MSASP = 4,
	eDWQP_AUD_TYPE_MSOBA = 5,
	eDWQP_AUD_TYPE_3DASP = 6,
	eDWQP_AUD_TYPE_3DOBA = 7,
};

/**
 * @desc: Audio coding type enumeration
 * - eDWQP_AUD_CODING_STREAM            : Audio stream format
 * - eDWQP_AUD_CODING_LPCM              : Linear PCM uncompressed audio
 * - eDWQP_AUD_CODING_AC3               : AC3 audio format
 * - eDWQP_AUD_CODING_MPEG1             : MPEG-1 audio format
 * - eDWQP_AUD_CODING_MP3               : MP3 audio format
 * - eDWQP_AUD_CODING_MPEG2             : MPEG-2 audio format
 * - eDWQP_AUD_CODING_AAC               : AAC audio format
 * - eDWQP_AUD_CODING_DTS               : DTS audio format
 * - eDWQP_AUD_CODING_ATRAC             : ATRAC audio format
 * - eDWQP_AUD_CODING_ONE_BIT_AUDIO     : One-bit audio format
 * - eDWQP_AUD_CODING_DOLBY_DIGITAL_PLUS: Dolby Digital Plus (Enhanced AC3)
 * - eDWQP_AUD_CODING_DTS_HD            : DTS-HD audio format
 * - eDWQP_AUD_CODING_MAT               : Dolby TrueHD audio format (MAT)
 * - eDWQP_AUD_CODING_DST               : DST audio format
 * - eDWQP_AUD_CODING_WMAPRO            : WMA Pro audio format
 * - eDWQP_AUD_CODING_EXT               : Extended audio coding type
 */
enum dwqp_aud_coding_type_e {
	eDWQP_AUD_CODING_STREAM = 0,
	eDWQP_AUD_CODING_LPCM,
	eDWQP_AUD_CODING_AC3,
	eDWQP_AUD_CODING_MPEG1,
	eDWQP_AUD_CODING_MP3,
	eDWQP_AUD_CODING_MPEG2,
	eDWQP_AUD_CODING_AAC,
	eDWQP_AUD_CODING_DTS,
	eDWQP_AUD_CODING_ATRAC,
	eDWQP_AUD_CODING_ONE_BIT_AUDIO,
	eDWQP_AUD_CODING_DOLBY_DIGITAL_PLUS,
	eDWQP_AUD_CODING_DTS_HD,
	eDWQP_AUD_CODING_MAT,
	eDWQP_AUD_CODING_DST,
	eDWQP_AUD_CODING_WMAPRO,
	eDWQP_AUD_CODING_EXT
};

/**
 * @desc: Extended audio coding type enumeration
 * eDWQP_AUD_CODING_EXT_XCT_NO_DATA          : No extended coding data
 * eDWQP_AUD_CODING_EXT_HE_AAC               : High-Efficiency AAC
 * eDWQP_AUD_CODING_EXT_HE_AAV_V2            : High-Efficiency AAC version 2
 * eDWQP_AUD_CODING_EXT_MPEG_SURROUND        : MPEG Surround audio format
 * eDWQP_AUD_CODING_EXT_MPEG4_HE_AAC         : MPEG-4 High-Efficiency AAC
 * eDWQP_AUD_CODING_EXT_MPEG4_HE_AAC_V2      : MPEG-4 High-Efficiency AAC version 2
 * eDWQP_AUD_CODING_EXT_MPEG4_AAC_LC         : MPEG-4 AAC-LC
 * eDWQP_AUD_CODING_EXT_DRA                  : DRA audio format
 * eDWQP_AUD_CODING_EXT_MPEG4_GE_AAC_SURROUND: MPEG-4 Enhanced AAC Surround
 * eDWQP_AUD_CODING_EXT_XCT_RESERVED         : Reserved extended coding type
 * eDWQP_AUD_CODING_EXT_MPEG4_AAC_LC_SURROUND: MPEG-4 AAC-LC Surround
 * eDWQP_AUD_CODING_EXT_MPEG_H_3D            : MPEG-H 3D Audio format
 * eDWQP_AUD_CODING_EXT_AC4                  : AC4 audio format
 * eDWQP_AUD_CODING_EXT_LPCM_3D              : 3D LPCM audio format
 */
enum dwqp_aud_coding_type_ext_e {
	eDWQP_AUD_CODING_EXT_XCT_NO_DATA = 0,
	eDWQP_AUD_CODING_EXT_HE_AAC,
	eDWQP_AUD_CODING_EXT_HE_AAV_V2,
	eDWQP_AUD_CODING_EXT_MPEG_SURROUND,
	eDWQP_AUD_CODING_EXT_MPEG4_HE_AAC,
	eDWQP_AUD_CODING_EXT_MPEG4_HE_AAC_V2,
	eDWQP_AUD_CODING_EXT_MPEG4_AAC_LC,
	eDWQP_AUD_CODING_EXT_DRA,
	eDWQP_AUD_CODING_EXT_MPEG4_GE_AAC_SURROUND,
	eDWQP_AUD_CODING_EXT_XCT_RESERVED,
	eDWQP_AUD_CODING_EXT_MPEG4_AAC_LC_SURROUND,
	eDWQP_AUD_CODING_EXT_MPEG_H_3D,
	eDWQP_AUD_CODING_EXT_AC4,
	eDWQP_AUD_CODING_EXT_LPCM_3D
};

/**
 * @desc: audio packet supplementary type for hdmi2.0 spec table 8-14
 * - eDWQP_AUD_FOR_RESERVED       : Reserved
 * - eDWQP_AUD_FOR_VIS_IMP_NARR   : Visually impaired narration
 * - eDWQP_AUD_FOR_VIS_IMP_SPOKEN : Visually impaired spoken subtitles
 * - eDWQP_AUD_FOR_HEAR_IMPAIRED  : Hearing impaired audio description
 * - eDWQP_AUD_FOR_ADDITIONAL     : Additional audio description
 */
enum dwqp_aud_suppl_type_e {
	eDWQP_AUD_FOR_RESERVED = 0,
	eDWQP_AUD_FOR_VIS_IMP_NARR,
	eDWQP_AUD_FOR_VIS_IMP_SPOKEN,
	eDWQP_AUD_FOR_HEAR_IMPAIRED,
	eDWQP_AUD_FOR_ADDITIONAL
};

/*******************************************************************************
 * @desc: dwqp video enum type define
 ******************************************************************************/
/**
 * @desc: color bit depth enumeration
 * - eDWQP_COLOR_BIT8  : 8 bits per color component
 * - eDWQP_COLOR_BIT10 : 10 bits per color component
 * - eDWQP_COLOR_BIT12 : 12 bits per color component
 * - eDWQP_COLOR_BIT16 : 16 bits per color component
 */
enum dwqp_color_bits_e {
	eDWQP_COLOR_BIT8  = 8,
	eDWQP_COLOR_BIT10 = 10,
	eDWQP_COLOR_BIT12 = 12,
	eDWQP_COLOR_BIT16 = 16
};

/**
 * @desc: color format enumeration
 * - eDWQP_COLOR_FMT_RGB    : RGB color format
 * - eDWQP_COLOR_FMT_YCC422 : YCC 4:2:2 color format
 * - eDWQP_COLOR_FMT_YCC444 : YCC 4:4:4 color format
 * - eDWQP_COLOR_FMT_YCC420 : YCC 4:2:0 color format
 * - eDWQP_COLOR_FMT_MAX    : Maximum color format index
 */
enum dwqp_color_format_e {
	eDWQP_COLOR_FMT_RGB    = 0,
	eDWQP_COLOR_FMT_YCC422 = 1,
	eDWQP_COLOR_FMT_YCC444 = 2,
	eDWQP_COLOR_FMT_YCC420 = 3,
	eDWQP_COLOR_FMT_MAX
};

/**
 * @desc: colorimetry standard enumeration
 * - eDWQP_CM_NULL   : None
 * - eDWQP_CM_ITU601 : ITU-R BT.601 colorimetry
 * - eDWQP_CM_ITU709 : ITU-R BT.709 colorimetry
 * - eDWQP_CM_EXT    : Extended colorimetry
 */
enum dwqp_color_metry_e {
	eDWQP_CM_NULL   = 0,
	eDWQP_CM_ITU601 = 1,
	eDWQP_CM_ITU709 = 2,
	eDWQP_CM_EXT    = 3
};

/**
 * @desc: extended colorimetry standard enumeration
 * - eDWQP_CM_EXT_XV_YCC601    : xvYCC color space with BT.601
 * - eDWQP_CM_EXT_XV_YCC709    : xvYCC color space with BT.709
 * - eDWQP_CM_EXT_S_YCC601     : sYCC601 color space
 * - eDWQP_CM_EXT_ADOBE_YCC601 : Adobe YCC601 color space
 * - eDWQP_CM_EXT_ADOBE_RGB    : Adobe RGB color space
 * - eDWQP_CM_EXT_BT2020_YCC_C : BT.2020 YCC constant luminance
 * - eDWQP_CM_EXT_BT2020       : BT.2020 RGB color space
 * - eDWQP_CM_EXT_ADDITIONAL   : Additional colorimetry
 */
enum dwqp_color_metry_ext_e {
	eDWQP_CM_EXT_XV_YCC601    = 0,
	eDWQP_CM_EXT_XV_YCC709    = 1,
	eDWQP_CM_EXT_S_YCC601     = 2,
	eDWQP_CM_EXT_ADOBE_YCC601 = 3,
	eDWQP_CM_EXT_ADOBE_RGB    = 4,
	eDWQP_CM_EXT_BT2020_YCC_C = 5,
	eDWQP_CM_EXT_BT2020       = 6,
	eDWQP_CM_EXT_ADDITIONAL   = 7
};

/**
 * @desc: color range type enumeration
 * - eDWQP_RANGE_DEFAULT : Default range
 * - eDWQP_RANGE_LIMIT   : Limited range (16-235 for Y, 16-240 for Cb/Cr)
 * - eDWQP_RANGE_FULL    : Full range (0-255)
 */
enum dwqp_color_range_e {
	eDWQP_RANGE_DEFAULT = 0,
	eDWQP_RANGE_LIMIT   = 1,
	eDWQP_RANGE_FULL    = 2
};

/**
 * @desc: video format enumeration
 * - eDWQP_VIDEO_FMT_NONE : None
 * - eDWQP_VIDEO_FMT_EXT  : Extended video format
 * - eDWQP_VIDEO_FMT_3D   : 3D video format
 */
enum dwqp_video_format_e {
	eDWQP_VIDEO_FMT_NONE = 0,
	eDWQP_VIDEO_FMT_EXT  = 1,
	eDWQP_VIDEO_FMT_3D   = 2,
};

/**
 * @desc: HDMI 3D format enumeration
 * - eDWQP_3DFMT_NULL          : Null/Invalid 3D format
 * - eDWQP_3DFMT_FRAME_PACKING : Frame packing 3D format
 * - eDWQP_3DFMT_FIELD_ALT     : Field alternative 3D format
 * - eDWQP_3DFMT_LINE_ALT      : Line alternative 3D format
 * - eDWQP_3DFMT_SBS_FULL      : Side-by-side full 3D format
 * - eDWQP_3DFMT_LDEPTH        : L + Depth 3D format
 * - eDWQP_3DFMT_LDEPTH_GDEPTH : L + Depth + Graphics + Graphics-Depth 3D format
 * - eDWQP_3DFMT_SBS_HALF      : Side-by-side half 3D format
 */
enum dwqp_hdmi_3dfmt_e {
	eDWQP_3DFMT_NULL          = 0xFF,
	eDWQP_3DFMT_FRAME_PACKING = 0,
	eDWQP_3DFMT_FIELD_ALT     = 1,
	eDWQP_3DFMT_LINE_ALT      = 2,
	eDWQP_3DFMT_SBS_FULL      = 3,
	eDWQP_3DFMT_LDEPTH        = 4,
	eDWQP_3DFMT_LDEPTH_GDEPTH = 6,
	eDWQP_3DFMT_SBS_HALF      = 8
};

/**
 * @desc: HDMI extended 3D format enumeration
 * - eDWQP_3DFMT_EXT_NULL : Null/Invalid extended 3D format
 */
enum dwqp_hdmi_3dfmt_ext_e {
	eDWQP_3DFMT_EXT_NULL = 0,
};

/**
 * @desc: pixel repetition factor enumeration
 * - eDWQP_PIXEL_REP0  : No pixel repetition
 * - eDWQP_PIXEL_REP1  : Repeat each pixel once
 * - eDWQP_PIXEL_REP2  : Repeat each pixel twice
 * - eDWQP_PIXEL_REP3  : Repeat each pixel three times
 * - eDWQP_PIXEL_REP4  : Repeat each pixel four times
 * - eDWQP_PIXEL_REP5  : Repeat each pixel five times
 * - eDWQP_PIXEL_REP6  : Repeat each pixel six times
 * - eDWQP_PIXEL_REP7  : Repeat each pixel seven times
 * - eDWQP_PIXEL_REP8  : Repeat each pixel eight times
 * - eDWQP_PIXEL_REP9  : Repeat each pixel nine times
 * - eDWQP_PIXEL_REP10 : Repeat each pixel ten times
 */
enum dwqp_pixel_rep_e {
	eDWQP_PIXEL_REP0  = 0,
	eDWQP_PIXEL_REP1  = 1,
	eDWQP_PIXEL_REP2  = 2,
	eDWQP_PIXEL_REP3  = 3,
	eDWQP_PIXEL_REP4  = 4,
	eDWQP_PIXEL_REP5  = 5,
	eDWQP_PIXEL_REP6  = 6,
	eDWQP_PIXEL_REP7  = 7,
	eDWQP_PIXEL_REP8  = 8,
	eDWQP_PIXEL_REP9  = 9,
	eDWQP_PIXEL_REP10 = 10
};

/**
 * @desc: TMDS mode enumeration
 * - eDWQP_TMDS_NULL : Null/Invalid TMDS mode
 * - eDWQP_TMDS_DVI  : DVI mode
 * - eDWQP_TMDS_HDMI : HDMI mode
 */
enum dwqp_tmds_mode_e {
	eDWQP_TMDS_NULL = -1,
	eDWQP_TMDS_DVI  = 0,
	eDWQP_TMDS_HDMI = 1
};

/**
 * @desc: HDMI mode enumeration
 * - eDWQP_HDMI_TMDS : tmds signal mode
 * - eDWQP_HDMI_FRL  : frl signal mode
 */
enum dwqp_hdmi_mode_e {
	eDWQP_HDMI_TMDS = 0,
	eDWQP_HDMI_FRL  = 1,
};

/**
 * @desc: link mode enumeration
 * - eDWQP_LINK_MODE_NULL      : Null/Invalid link mode
 * - eDWQP_LINK_MODE_TMDS      : TMDS link mode
 * - eDWQP_LINK_MODE_FRL_3G3L  : FRL 3.0 Gbps with 3 lanes
 * - eDWQP_LINK_MODE_FRL_6G3L  : FRL 6.0 Gbps with 3 lanes
 * - eDWQP_LINK_MODE_FRL_6G4L  : FRL 6.0 Gbps with 4 lanes
 * - eDWQP_LINK_MODE_FRL_8G4L  : FRL 8.1 Gbps with 4 lanes
 * - eDWQP_LINK_MODE_FRL_10G4L : FRL 10.0 Gbps with 4 lanes
 * - eDWQP_LINK_MODE_FRL_12G4L : FRL 12.0 Gbps with 4 lanes
 */
enum dwqp_link_mode_e {
	eDWQP_LINK_MODE_NULL      = -1,
	eDWQP_LINK_MODE_TMDS      = 0,
	eDWQP_LINK_MODE_FRL_3G3L  = 1,
	eDWQP_LINK_MODE_FRL_6G3L  = 2,
	eDWQP_LINK_MODE_FRL_6G4L  = 3,
	eDWQP_LINK_MODE_FRL_8G4L  = 4,
	eDWQP_LINK_MODE_FRL_10G4L = 5,
	eDWQP_LINK_MODE_FRL_12G4L = 6
};

/**
 * @desc: link training mode enumeration
 * - eDWQP_LINK_TRAINING_BY_HW : Hardware-controlled link training
 * - eDWQP_LINK_TRAINING_BY_SW : Software-controlled link training
 */
enum dwqp_link_training_mode_e {
	eDWQP_LINK_TRAINING_BY_HW = 0,
	eDWQP_LINK_TRAINING_BY_SW = 1,
};

/**
 * @desc: frl link ffe mode enumeration
 * - eDWQP_FRL_FFE_MODE_NORMAL     : ffe normal mode
 * - eDWQP_FRL_FFE_MODE_PRESHOOT   : ffe preshoot mode
 * - eDWQP_FRL_FFE_MODE_DEEMPHASIS : ffe deemphasis mode
 * - eDWQP_FRL_FFE_MODE_NOFFE      : no ffe mode
 */
enum ffe_mode_enum {
	eDWQP_FRL_FFE_MODE_NORMAL     = 0x0,
	eDWQP_FRL_FFE_MODE_PRESHOOT   = 0x1,
	eDWQP_FRL_FFE_MODE_DEEMPHASIS = 0x2,
	eDWQP_FRL_FFE_MODE_NOFFE      = 0x4,
};

/*******************************************************************************
 * @desc: dwqp main unint enum type define
 ******************************************************************************/
/**
 * @desc: MU (Master Unit) interrupt source enumeration
 * - eDWQP_MU_INT0  : Master Unit interrupt 0
 * - eDWQP_MU_INT1  : Master Unit interrupt 1
 * - eDWQP_AVP_INT0 : AVP interrupt 0
 * - eDWQP_AVP_INT1 : AVP interrupt 1
 * - eDWQP_AVP_INT2 : AVP interrupt 2
 * - eDWQP_AVP_INT3 : AVP interrupt 3
 * - eDWQP_AVP_INT4 : AVP interrupt 4
 * - eDWQP_AVP_INT5 : AVP interrupt 5
 * - eDWQP_AVP_INT6 : AVP interrupt 6
 * - eDWQP_CEC_INT0 : CEC interrupt 0
 */
enum dwqp_mu_int_e {
	eDWQP_MU_INT0 = 1,
	eDWQP_MU_INT1,
	eDWQP_AVP_INT0,
	eDWQP_AVP_INT1,
	eDWQP_AVP_INT2,
	eDWQP_AVP_INT3,
	eDWQP_AVP_INT4,
	eDWQP_AVP_INT5,
	eDWQP_AVP_INT6,
	eDWQP_CEC_INT0,
};

/**
 * @desc: MU (Master Unit) software reset enumeration
 * - eDWQP_SWRST_MASTER                       : Master Unit reset
 * - eDWQP_SWRST_MASTER_NORB                  : Master Unit NORB reset
 * - eDWQP_SWRST_AVP                          : AVP (Audio Video Processor) reset
 * - eDWQP_SWRST_AVP_DATAPATH                 : AVP datapath reset
 * - eDWQP_SWRST_AVP_DATAPATH_VIDEO           : AVP datapath video reset
 * - eDWQP_SWRST_AVP_DATAPATH_HDCPKEY         : AVP datapath HDCP key reset
 * - eDWQP_SWRST_AVP_DATAPATH_PACKET          : AVP datapath packet reset
 * - eDWQP_SWRST_AVP_DATAPATH_PACKET_AUDIO    : AVP datapath audio packet reset
 * - eDWQP_SWRST_AVP_DATAPATH_PACKET_METADATA : AVP datapath metadata packet reset
 * - eDWQP_SWRST_I2CM                         : I2C Master reset
 * - eDWQP_SWRST_CEC                          : CEC reset
 * - eDWQP_SWRST_CEC_CTRL                     : CEC control reset
 * - eDWQP_SWRST_EARRX_DMAC                   : EARX DMAC reset
 * - eDWQP_SWRST_EARRX_CMDC                   : EARX CMDC reset
 */
enum dwqp_mu_swrst_e {
	eDWQP_SWRST_MASTER = 1,
	eDWQP_SWRST_MASTER_NORB,
	eDWQP_SWRST_AVP,
	eDWQP_SWRST_AVP_DATAPATH,
	eDWQP_SWRST_AVP_DATAPATH_VIDEO,
	eDWQP_SWRST_AVP_DATAPATH_HDCPKEY,
	eDWQP_SWRST_AVP_DATAPATH_PACKET,
	eDWQP_SWRST_AVP_DATAPATH_PACKET_AUDIO,
	eDWQP_SWRST_AVP_DATAPATH_PACKET_METADATA,
	eDWQP_SWRST_I2CM,
	eDWQP_SWRST_CEC,
	eDWQP_SWRST_CEC_CTRL,
	eDWQP_SWRST_EARRX_DMAC,
	eDWQP_SWRST_EARRX_CMDC,
};

/**
 * @desc: MU (Master Unit) supported features enumeration
 * - eDWQP_SUPPORT_AVP           : AVP (Audio Video Processor) support
 * - eDWQP_SUPPORT_PIXELRP       : Pixel repetition support
 * - eDWQP_SUPPORT_HDCP14        : HDCP 1.4 support
 * - eDWQP_SUPPORT_HDCP14_DKSET  : HDCP 1.4 DKSET support
 * - eDWQP_SUPPORT_HDCP14_SHACAL : HDCP 1.4 SHACAL support
 * - eDWQP_SUPPORT_FRL           : FRL (Fixed Rate Link) support
 * - eDWQP_SUPPORT_EEMP          : EEMP (Enhanced Electro-Magnetic Performance) support
 * - eDWQP_SUPPORT_VTEM          : VTEM (Video Timing Engine) support
 * - eDWQP_SUPPORT_CVTEM         : CVTEM (Custom Video Timing Engine) support
 * - eDWQP_SUPPORT_AUDIO_3D      : 3D Audio support
 * - eDWQP_SUPPORT_AUDIO_HBR     : High Bit Rate Audio support
 * - eDWQP_SUPPORT_AUDIO_MS      : Multi-Stream Audio support
 * - eDWQP_SUPPORT_AUDIO_UD      : Ultra High Definition Audio support
 * - eDWQP_SUPPORT_EARCRX        : EARCRX (Enhanced Audio Return Channel Receiver) support
 * - eDWQP_SUPPORT_CEC           : CEC (Consumer Electronics Control) support
 */
enum dwqp_mu_support_e {
	eDWQP_SUPPORT_AVP = 1,
	eDWQP_SUPPORT_PIXELRP,
	eDWQP_SUPPORT_HDCP14,
	eDWQP_SUPPORT_HDCP14_DKSET,
	eDWQP_SUPPORT_HDCP14_SHACAL,
	eDWQP_SUPPORT_FRL,
	eDWQP_SUPPORT_EEMP,
	eDWQP_SUPPORT_VTEM,
	eDWQP_SUPPORT_CVTEM,
	eDWQP_SUPPORT_AUDIO_3D,
	eDWQP_SUPPORT_AUDIO_HBR,
	eDWQP_SUPPORT_AUDIO_MS,
	eDWQP_SUPPORT_AUDIO_UD,
	eDWQP_SUPPORT_EARCRX,
	eDWQP_SUPPORT_CEC,
};

enum dwqp_vrr_type_e {
	eDWQP_VRR_UNKNOW = 0,
	eDWQP_VRR_GAMING = 1,
	eDWQP_VRR_QMS    = 2,
};

/*******************************************************************************
 * @desc: dwqp struct data define
 ******************************************************************************/
typedef struct {
	unsigned int framerate; /* frame rate, ubit: KHz */
	struct shdmi_dtd_s dtd;
} display_mode_t;

/**
 * @desc: audio metadata desc
 * for hdmi2.0 spec table 8-13
 */
typedef struct {
	unsigned char mMultiviewRightLeft;
	unsigned char mLC_Valid;
	unsigned char mSuppl_A_Valid;
	unsigned char mSuppl_A_Mixed;
	unsigned char mLanguage_Code[3];
	enum dwqp_aud_suppl_type_e mSuppl_A_Type;
} dwqp_amd_desc_t;

/**
 * @desc: audio metadata header
 * for hdmi2.0 spec table 8-4
 */
typedef struct {
	unsigned char m3dAudio;
	unsigned char mNumViews;
	unsigned char mNumAudioStreams;
} dwqp_amd_header_t;

typedef struct {
	dwqp_amd_header_t   amd_header;
	dwqp_amd_desc_t     amd_desc[4];
} dwqp_amd_packet_t;

/**
 * For detailed handling of this structure,
 * refer to documentation of the functions
 */
struct dwqp_audio_s {
	enum dwqp_aud_interface_e       mInterfaceType; /* interface type */
	enum dwqp_aud_coding_type_e     mCodingType;    /* coding type */
	enum dwqp_aud_coding_type_ext_e mExtCodingType; /* extend coding type */
	enum dwqp_aud_packet_type_e     mPacketType;    /* packet type */

	int mChannelAllocation;      /* channel allocation */
	unsigned char mChannelCount; /* channel count */

	unsigned char mSampleSize;        /* sample size */
	unsigned int mSamplingFrequency;  /* sampel frequency. unit: Hz */

	unsigned char mLFEPlayback;        /* LFE Playback vaue */
	unsigned char mLevelShiftValue;    /* Level shift value */
	unsigned char mDownMixInhibitFlag; /* Down-mix inhibit flag */

	unsigned char mIecCopyright;     /* IEC copyright */
	unsigned char mIecCgmsA;         /* IEC CGMS-A */
	unsigned char mIecPcmMode;       /* IEC PCM mode */
	unsigned char mIecCategoryCode;  /* IEC category code */
	unsigned char mIecSourceNumber;  /* IEC source number */
	unsigned char mIecClockAccuracy; /* IEC clock accuracy */

	unsigned char mI2SInsertBpcuv;
	dwqp_amd_packet_t mAudioMetaDataPacket;  /* Audio Multistream variables */
};

struct dwqp_video_s {
	enum dwqp_tmds_mode_e     mHdmi;
	enum dwqp_link_mode_e     mLink;
	enum dwqp_color_format_e  mEncoding;
	display_mode_t       mDisplayMode;
	unsigned char    mColorResolution;
	unsigned char    mPixelRepetitionInput;
	unsigned char    mPixelRepetitionOutput;
	unsigned char    mRgbQuantizationRange;
	unsigned char    mPixelPackingDefaultPhase;
	enum dwqp_color_metry_e mColorimetry;
	enum dwqp_color_metry_ext_e mExtColorimetry;
	unsigned char    mScanInfo;
	unsigned char    mActiveFormatAspectRatio;
	unsigned char    mNonUniformScaling;
	unsigned char    mColorimetryDataBlock;
	unsigned char    mItContent;
	unsigned char    mHdmiVideoFormat;
	unsigned char    m3dStructure;
	unsigned char    m3dExtData;
	u16 mEndTopBar;
	u16 mStartBottomBar;
	u16 mEndLeftBar;
	u16 mStartRightBar;
	u32 mHdmi_code;
	u32 mCea_code;
};

struct dwqp_packet_s {
	struct {
		struct hdmi_drm_infoframe frame;
	} drm;
};

struct dwqp_i2cm_s {
	unsigned int fast_speed;
	unsigned int slow_speed;
	bool i2cm_fast_mode;
	bool scdc_fast_mode;

	int     mode;	/* 0: standard mode, 1: fast mode */
	u8		slave_reg;
	bool	is_regaddr;
	bool	is_segment;
	u16     sfrClock;
	u16     ss_low_ckl;
	u16     ss_high_ckl;
};

/**
 * @desc: dwqp hdcp control params
 * @hdcp_state: hdcp1.x or hdcp2.x encryption state.
 * @hdcp_type: hdcp encryption type. refer to (enum dwqp_hdcp_type_e)
 * @hdcp_enable: hdcp encryption control. 1: enable; 0: disable
 */
struct dwqp_hdcp_s {
	int hdcp_state;
	int hdcp_type;
	int hdcp_enable;
	u32 hdcp1x_irq;
};

struct dwqp_avp_s {
	struct dwqp_video_s   video;
	struct dwqp_audio_s   audio;
	struct dwqp_packet_s  packet;
};

struct dwqp_hdmi_ctrl_s {
	unsigned char link_mode; /* 0: tmds; 1: frl */
	unsigned char tmds_mode; /* 0:dvi; 1:hdmi */
	unsigned char audio_on;
	unsigned char color_fmt;
	unsigned char color_bit;
	unsigned int link_clock;
	unsigned int tmds_clock;
	unsigned int pixel_clock;
	unsigned char pixel_rep;
	unsigned char full_cfg;
	unsigned char soft_rst;
	unsigned char link_training_mode;

	struct {
		unsigned char vrr_en;
		enum dwqp_vrr_type_e vrr_type;
		unsigned char mconst_en;
		unsigned char fva_factor;
		unsigned char base_vfront;
		unsigned char rb;
		unsigned int base_refresh_rate;
	} vtem;

	struct {
		unsigned int ghdmi2;
		unsigned int ghdmi1;
		unsigned int drmi;
		unsigned int nvi;
		unsigned int audi;
		unsigned int spdi;
		unsigned int avi;
		unsigned int vsi;
		unsigned int emp;
		unsigned int amd;
		unsigned int gmd;
		unsigned int isrc2;
		unsigned int isrc1;
		unsigned int acp;
		unsigned int gcp;
		unsigned int auds;
		unsigned int acr;
	} fc_cnt;
};

struct dwqp_hdmi_s {
	struct device *dev;
	uintptr_t ctrl_addr;
	unsigned int plat_id;
	unsigned char sw_init;

	struct dwqp_hdmi_ctrl_s   ctrl;
	struct dwqp_avp_s         user_cfg;
	struct dwqp_avp_s         save_cfg;

	struct dwqp_hdcp_s    dev_hdcp;
	struct dwqp_i2cm_s    dev_i2c;

	struct shdmi_sink_s    *sink;
	struct shdmi_funcs_s    funcs;
};

/* ddc read hdcp slave address */
#define DDC_HDCP_SLAVE_ADDR		0x3A

/* ddc read edid slave address */
#define DDC_EDID_SLAVE_ADDR		0x50

#define EDID_I2C_SEGMENT_ADDR	0x30
#define EDID_LENGTH				128

/*************************************************************
 * HDCP DDC Offset. Refer to HDCP2.2 Spec (2.14 HDCP Port)
 ************************************************************/
#define HDCP_HDCP14_OFFSER			0x0
#define HDCP_HDCP2VERSION_OFFSET	0x50
#define HDCP_WRITE_MESSAGE_OFFSET	0x60
#define HDCP_RXSTATUS_OFFSET		0x70
	#define BIT_REAUTH_REQ				0x800
	#define BIT_READY					0x400
	#define BIT_MESSAGE_SIZE			0x3FF
#define HDCP_READ_MESSAGE_OFFSET	0x80
#define HDCP_DBG_OFFSET				0xC0

/******************************************************************************************
 * HDCP DDC Offset. Refer to HDMI2.1 Spec (10.4.1 Status and Control Data Channel Structure)
 ********************************************************************************************/
/* sink version */
#define SCDC_SINK_VER_OFFSET			0x01
	#define BIT_SINK_VERSION				0xFF

/* source version */
#define SCDC_SOURCE_VER_OFFSET			0x02
	#define BIT_SOURCE_VERSION				0xFF

/* Update Flags 0 */
#define SCDC_UPDATE_0_OFFSET			0x10
	#define BIT_STATUS_UPDATE				GENMASK(0, 0)
	#define BIT_CED_UPDATE					GENMASK(1, 1)
	#define BIT_RR_TEST						GENMASK(2, 2)
	#define BIT_SOURCE_TEST_UPDATE			GENMASK(3, 3)
	#define BIT_FRL_START					GENMASK(4, 4)
	#define BIT_FLT_UPDATE					GENMASK(5, 5)
	#define BIT_RSED_UPDATE					GENMASK(6, 6)

/* Update Flags 1 */
#define SCDC_UPDATE_1_OFFSET			0x11

/* TMDS Configuration */
#define SCDC_TMDS_CONFIG_OFFSET			0x20
	#define BIT_SCDC_SCRAMBLING_ENABLE		GENMASK(0, 0)
	#define BIT_SCDC_TMDS_BIT_CLOCK_RATIO	GENMASK(1, 1)

/* TMDS Scrambler Status */
#define SCDC_SCRAMBLER_STATUS_OFFSET	0x21
	#define BIT_TMDS_SCRAMBLER_STATUS		GENMASK(0, 0)

/* Sink Configuration 0 */
#define SCDC_SINK_CONFIG_0_OFFSET		0x30
	#define BIT_RR_ENABLE					GENMASK(0, 0)
	#define BIT_FLT_NO_RETRAIN				0x02

/* Sink Configuration 1 */
#define SCDC_SINK_CONFIG_1_OFFSET		0x31
	#define BIT_SCDC_FRL_RATE				GENMASK(3, 0)
	#define BIT_SCDC_FFE_LEVEL				GENMASK(7, 4)

/* Source Test Configuration */
#define SCDC_SOURCE_CONFIG_OFFSET		0x35
	#define BIT_TXFFE_PRESHOOT				GENMASK(1, 1)
	#define BIT_TXFFE_DEEMPHASIS 			GENMASK(2, 2)
	#define BIT_TXFFE_NO_FEE				GENMASK(3, 3)
	#define BIT_TXFEE_ALL_MASK				GENMASK(3, 1)
	#define BIT_FLT_NO_TIMEOUT				GENMASK(5, 5)
	#define BIT_DSC_FRL_MAX					GENMASK(6, 6)
	#define BIT_FRL_MAX						GENMASK(7, 7)

/* Status Flags 0 */
#define SCDC_STATUS_FLAG_0_OFFSET		0x40
	#define SCDC_STATUS_FLAG_0_CLK			GENMASK(0, 0)
	#define SCDC_STATUS_FLAG_0_CH0			GENMASK(1, 1)
	#define SCDC_STATUS_FLAG_0_CH1			GENMASK(2, 2)
	#define SCDC_STATUS_FLAG_0_CH2			GENMASK(3, 3)
	#define SCDC_STATUS_FLAG_0_LANE3		GENMASK(4, 4)
	#define SCDC_STATUS_FLAG_0_FLT_READY	GENMASK(6, 6)
	#define SCDC_STATUS_FLAG_0_DSC_FAIL		GENMASK(7, 7)

/* Status Flags 1 */
#define SCDC_STATUS_FLAG_1_OFFSET		0x41
	#define BIT_LN0_LTP_REQ					GENMASK(3, 0)
	#define BIT_LN1_LTP_REQ					GENMASK(7, 4)

/* Status Flags 2 */
#define SCDC_STATUS_FLAG_2_OFFSET		0x42
	#define BIT_LN2_LTP_REQ					GENMASK(3, 0)
	#define BIT_LN3_LTP_REQ					GENMASK(7, 4)

/* Character Error Detection Lane0 */
#define SCDC_ERR_DET_0_L				0x50
	#define BIT_LANE0_ERROR_CNT_L			GENMASK(7, 0)
#define SCDC_ERR_DET_0_H				0x51
	#define BIT_LANE0_ERROR_CNT_H			GENMASK(6, 0)
	#define BIT_CH0_LN0_VALID				GENMASK(7, 7)

/* Character Error Detection Lane1 */
#define SCDC_ERR_DET_1_L				0x52
	#define BIT_LANE1_ERROR_CNT_L			GENMASK(7, 0)
#define SCDC_ERR_DET_1_H				0x53
	#define BIT_LANE1_ERROR_CNT_H			GENMASK(6, 0)
	#define BIT_CH1_LN1_VALID				GENMASK(7, 7)

/* Character Error Detection Lane2 */
#define SCDC_ERR_DET_2_L				0x54
	#define BIT_LANE2_ERROR_CNT_L			GENMASK(7, 0)
#define SCDC_ERR_DET_2_H				0x55
	#define BIT_LANE2_ERROR_CNT_H			GENMASK(6, 0)
	#define BIT_CH2_LN2_VALID				GENMASK(7, 7)

/* Character Error Detection Checksum */
#define SCDC_ERR_DET_CHKSUM				0x56
	#define BIT_CHECKSUM_ERR_COUNT			GENMASK(7, 0)

/* Character Error Detection Lane3 */
#define SCDC_ERR_DET_3_L				0x57
	#define BIT_LANE3_ERROR_CNT_L			GENMASK(7, 0)
#define SCDC_ERR_DET_3_H				0x58
	#define BIT_LANE3_ERROR_CNT_H			GENMASK(6, 0)
	#define BIT_CH3_LN3_VALID				GENMASK(7, 7)

/* Reed-Solomon Corrections Counter */
#define SCDC_ERR_DET_RS_L				0x59
#define SCDC_ERR_DET_RS_H				0x5A
	#define BIT_RS_C_COUNT					GENMASK(6, 0)
	#define BIT_RS_C_VALID					GENMASK(7, 7)

/* Test Read Request, Read/Write */
#define SCDC_TEST_CFG_0					0xc0
	#define BIT_TEST_READ_REQUEST_DELAY		GENMASK(6, 0)
	#define BIT_TEST_READ_REQUEST			GENMASK(7, 7)

/* Manufacturer IEEE OUI, Third Octet */
#define SCDC_MAN_OUI_3RD				0xD0

/* Manufacturer IEEE OUI, Second Octet */
#define SCDC_MAN_OUI_2ND				0xD1

/* Manufacturer IEEE OUI, First Octet */
#define SCDC_MAN_OUI_1ST				0xD2

/* Device ID: Device_ID_String 0xD3-0xDA*/
/*#define SCDC_DEVICE_ID					0xD3*/

/* Device ID: Hardware Rev */
#define SCDC_DEVICE_ID_HW				0xDB
	#define BIT_HARDWARE_MAJOR_REV			GENMASK(3, 0)
	#define BIT_HARDWARE_MINOR_REV			GENMASK(7, 4)

/* Device ID: Software Major Rev */
#define SCDC_DEVICE_ID_SW_MAJOR			0xDB

/* Device ID: Software Minor Rev */
#define SCDC_DEVICE_ID_SW_MINOR			0xDC

/* ManufacturerSpecific 0xDE - 0xFF */
#define SCDC_MAN_SPECIFIC				0xDE

u32 dwqp_readb(u32 addr);

void dwqp_writeb(u32 addr, u32 data);

u32 dwqp_mask_readb(u32 addr, u32 mask);

void dwqp_mask_writeb(u32 addr, u32 mask, u32 data);

u32 dwqp_readl(u32 addr);

void dwqp_writel(u32 addr, u32 data);

u32 dwqp_mask_readl(u32 addr, u32 mask);

void dwqp_mask_writel(u32 addr, u32 mask, u32 data);

struct dwqp_hdmi_s *dwqp_get_hdmi(void);

struct dwqp_hdmi_ctrl_s *dwqp_get_hdmi_ctrl(void);

struct dwqp_video_s *dwqp_get_video(void);

struct dwqp_video_s *dwqp_get_svideo(void);

struct dwqp_audio_s *dwqp_get_audio(void);

struct dwqp_audio_s *dwqp_get_saudio(void);

struct dwqp_i2cm_s *dwqp_get_i2cm(void);

struct dwqp_hdcp_s *dwqp_get_hdcp(void);

struct dwqp_packet_s *dwqp_get_packet(void);

struct shdmi_sink_s *dwqp_get_sink_cap(void);

void dwqp_hdmi_ctrl_reset(void);

int dwqp_hdmi_on(void);

int dwqp_hdmi_init(void);

struct dwqp_hdmi_s *dwqp_hdmi_create(struct device *dev);

ssize_t dwqp_hdmi_dump(char *buf);

#endif /* _DWQP_DEV_H_ */