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

#include <linux/delay.h>
#include <linux/slab.h>

#include "dwqp_scdc.h"
#include "dwqp_fc.h"
#include "dwqp_hdcp.h"
#include "dwqp_mc.h"
#include "dwqp_avp.h"

#define ALL_FFE_LEVELS		0x03

enum {
	LINK_FAILURE = 0,
	LINK_RETRY   = 1,
	LINK_RESTART = 2,
	LINK_TRAINED = 3,
};

enum opmode_frl_lanes {
	THREE_LANES = 0,
	FOUR_LANES
};

struct _audio_n_s {
	u32 pixel_clock; //1 KHz
	u32 n_8;
	u32 n_10;
	u32 n_12;
	u32 n_16;
};

static char *_link_name[] = {
	"TMDS", "3G3L", "6G3L", "8G4L", "10G4L", "12G4L"
};

static char *_colorformat_name[] = {
	"RGB", "YUV422", "YUV444", "YUV420"
};

static char *_colormetry_name[] = {
	"None", "ITU601", "ITU709"
};

static char *_colormetry_ext_name[] = {
	"xvYCC601", "xvYCC709", "sYCC601", "AdobeYCC601",
	"AdobeRGB", "ITU2020 cYCC", "ITU2020", "DCI-P3"
};

static char *_aud_interface_name[] = {
	"PAI", "I2S", "SPDIF"
};

static char *_aud_packet_name[] = {
	"Audio Sample (L-PCM / Compressed)", "One Bit Audio", "DST Audio", "High BitRate",
	"Multi Stream Audio Sample", "Multi Stream One Bit Audio", "3D Audio Sample", "3D One Bit Audio"
};

static char *_aud_coding_name[] = {
	"ReferToStreamHeader", "LPCM", "DOLBY_DIGITAL (AC3)", "MPEG1", "MP3", "MPEG2", "AAC", "ATRAC",
	"ONE_BIT_AUDIO", "DOLBY_DIGITAL_PLUS (Enhanced AC3)", "DTS_HD", "DOLBY_TRUE_HD (MAT)", "DST", "eDWQP_AUD_CODING_WMAPRO"
};

static char *_aud_coding_ext_name[] = {
	"XCT_NO_DATA", "HE AAC (Obsolete)", "HE AAC v2", "MPEG SURROUND", "MPEG4_HE_AAC", "MPEG4_HE_AAC_V2",
	"MPEG4_AAC_LC", "DRA", "MPEG4_GE_AAC_SURROUND", "MPEG4_AAC_LC_SURROUND", "MPEG_H_3D", "AC4", "eDWQP_AUD_CODING_EXT_LPCM_3D"
};

struct _audio_n_s n_values_32[] = {
/* pixel_clk   n_8    n_10   n_12   n_16 */
	{      0,  4096,  4096,  4096,  4096},
	{  25175,  4576,  9152,  9152,  4576},
	{  25200,  4096,  4096,  4096,  4096},
	{  27000,  4096,  4096,  4096,  4096},
	{  27027,  4096,  8192,  8192,  4096},
	{  54000,  4096,  4096,  4096,  4096},
	{  54054,  4096,  8192,  4096,  4096},
	{  74176, 11648, 11648, 11648, 11648},
	{  74250,  4096,  8192,  4096,  4096},
	{ 148352, 11648, 11648, 11648, 11648},
	{ 148500,  4096,  4096,  4096,  4096},
	{ 296703,  5824,  5824,  5824,  5824},
	{ 297000,  3072,  6144,  4096,  3072},
	{ 300000,  4224,  4224,  4224,  4224},
	{ 593407,  5824,     0,     0,     0},
	{ 594000,  3072,     0,     0,     0},
	{ 600000,  4032,  4032,  4032,  4032},
	{ 800000,  4032,  4032,  4032,  4032},
	{1000000,  3456,  3456,  3456,  3456},
	{1200000,  3072,  3072,  3072,  3072},
	{      0,     0,     0,     0,     0}
};

struct _audio_n_s n_values_44p1[] = {
	{      0,  6272,  6272,  6272,  6272},
	{  25175,  7007, 14014,  7007,  7007},
	{  25200,  6272,  6272,  6272,  6272},
	{  27000,  6272,  6272,  6272,  6272},
	{  27027,  6272, 12544,  6272,  6272},
	{  54000,  6272,  6272,  6272,  6272},
	{  54054,  6272,  6272,  6272,  6272},
	{  74176, 17836, 17836, 17836, 17836},
	{  74250,  6272,  6272,  6272,  6272},
	{ 148352,  8918, 17836, 17836,  8918},
	{ 148500,  6272,  6272,  6272,  6272},
	{ 296703,  4459,  8918,  8918,  4459},
	{ 297000,  4704,  4704,  4704,  4704},
	{ 300000,  5292,  5292,  5292,  5292},
	{ 593407,  8918,     0,     0,     0},
	{ 594000,  9408,     0,     0,     0},
	{ 600000,  5292,  5292,  5292,  5292},
	{ 800000,  3969,  3969,  3969,  3969},
	{1000000,  3969,  3969,  3969,  3969},
	{1200000,  3969,  3969,  3969,  3969},
	{      0,     0,     0,     0,     0}
};

struct _audio_n_s n_values_48[] = {
	{      0,  6144,  6144,  6144,  6144},
	{  25175,  6864,  9152,  9152,  6864},
	{  25200,  6144,  6144,  6144,  6144},
	{  27000,  6144,  6144,  6144,  6144},
	{  27027,  6144,  8192,  8192,  6144},
	{  54000,  6144,  6144,  6144,  6144},
	{  54054,  6144,  8192,  6144,  6144},
	{  74176, 11648, 11648, 11648, 11648},
	{  74250,  6144, 12288,  6144,  6144},
	{ 148352,  5824, 11648, 11648,  5824},
	{ 148500,  6144,  6144,  6144,  6144},
	{ 296703,  5824, 11648,  5824,  5824},
	{ 297000,  5120,  5120,  5120,  5120},
	{ 300000,  5760,  5760,  5760,  5760},
	{ 593407,  5824,     0,     0,     0},
	{ 594000,  6144,     0,     0,     0},
	{ 600000,  6048,  6048,  6048,  6048},
	{ 800000,  6048,  6048,  6048,  6048},
	{1000000,  5184,  5184,  5184,  5184},
	{1200000,  4752,  4752,  4752,  4752},
	{      0,     0,     0,     0,     0}
};

/**
 * @desc: Config is enable flt timeout function
 * @state: 1 - enable flt timeout,
 *         0 - disable flt timeout
 */
static inline void _dwqp_frl_set_flt_timeout(bool state)
{
	dwqp_mask_writel(FLT_CONFIG0, FLT_CONFIG0_NO_TIMEOUT_MASK, state);
}

/**
 * @desc: Config override enable
 * 1. enable all lane link traning pattern override
 * 2. enable all lane txffe setting override
 */
static inline void _dwqp_frl_set_flt_override(void)
{
	dwqp_mask_writel(FLT_CONFIG1, FLT_CONFIG1_LTP_ALL_LANES_OVR_EN_MASK, 0xF);
	dwqp_mask_writel(FLT_CONFIG2, FLT_CONFIG2_TXFFE_ALL_LANES_OVR_EN_MASK, 0xF);
}

/**
 * Config override clear
 * 1. clear all lane link traning pattern override
 * 2. clear all lane txffe setting override
 */
static inline void _dwqp_frl_set_flt_unoverride(void)
{
	dwqp_mask_writel(FLT_CONFIG1, FLT_CONFIG1_LTP_ALL_LANES_OVR_EN_MASK, 0x0);
	dwqp_mask_writel(FLT_CONFIG1, FLT_CONFIG1_LTP_LANE_OVR_VALUE_ALL_MASK, 0x0);

	dwqp_mask_writel(FLT_CONFIG2, FLT_CONFIG2_TXFFE_ALL_LANES_OVR_EN_MASK, 0x0);
	dwqp_mask_writel(FLT_CONFIG2, FLT_CONFIG2_TXFFE_LANE_OVR_VALUE_ALL_MASK, 0x0);
}

/**
 * @desc: calculate ARC N value based on frequency, pixel clock and color depth
 * @freq: audio frequency. Unit: Hz
 * @clock: pixel clock frequency. Unit: KHz
 * @bits: color bit depth
 * @return: calculated ARC N value
 */
static u32 _dwqp_audio_get_arc_n(u32 freq, u32 clock, u8 bits)
{
	int i = 0;
	u32 n = 0;
	struct _audio_n_s *n_table = NULL;
	int multiplier_factor = 1;

	if ((freq == 64000) || (freq == 882000) || (freq == 96000))
		multiplier_factor = 2;
	else if ((freq == 128000) || (freq == 176400) || (freq == 192000))
		multiplier_factor = 4;
	else if ((freq == 256000) || (freq == 3528000) || (freq == 384000))
		multiplier_factor = 8;
	else
		multiplier_factor = 1;

	hdmi_trace("dwqp audio multiplier factor is set to %d\n", multiplier_factor);

	if (32000 == (freq / multiplier_factor)) {
		hdmi_trace("dwqp audio search use 32k table\n");
		n_table = n_values_32;
	} else if (44100 == (freq / multiplier_factor)) {
		n_table = n_values_44p1;
		hdmi_trace("dwqp audio search use 44.1k table\n");
	} else if (48000 == (freq / multiplier_factor)) {
		n_table = n_values_48;
		hdmi_trace("dwqp audio search use 48k table\n");
	} else {
		hdmi_err("dwqp audio could not compute n value when freq(%dhz), clock(%dkhz), factor(%d)\n",
			freq / 1000, clock, multiplier_factor);
		return false;
	}

	/* search n value in table by pixel clock and color depth */
	for (i = 0; n_table[i].n_8 != 0; i++) {
		if (clock == n_table[i].pixel_clock) {
			if (bits == eDWQP_COLOR_BIT16)
				n = n_table[i].n_16 * multiplier_factor;
			else if (bits == eDWQP_COLOR_BIT12)
				n = n_table[i].n_12 * multiplier_factor;
			else if (bits == eDWQP_COLOR_BIT10)
				n = n_table[i].n_10 * multiplier_factor;
			else
				n = n_table[i].n_8 * multiplier_factor;
			hdmi_inf("dwqp audio calculate n = %d when clock %dkhz, depth %d\n",
				n, clock, bits);
			return n;
		}
	}

	n = n_table[0].n_8 * multiplier_factor;
	hdmi_inf("dwqp audio check pixel clock mismatch, use default N value = %d", n);
	return n;
}

/**
 * Check audio is basic audio
 * @param: audio param struct
*/
bool _dwqp_audio_is_basic(struct dwqp_audio_s *audio)
{
	u32 freq = audio->mSamplingFrequency;

	if (audio->mCodingType != eDWQP_AUD_CODING_LPCM)
		goto is_false;

	if (audio->mChannelAllocation > 1)
		goto is_false;

	if ((freq == 32000) || (freq == 44100) || (freq == 48000)) {
		hdmi_inf("dwqp audio check is basic.\n");
		return true;
	}

is_false:
	hdmi_err("dwqp audio check is not basic. Type: %d, Channel: %d, Freq: %d\n",
		audio->mCodingType, audio->mChannelAllocation, audio->mSamplingFrequency);
	return false;
}

static int _dwqp_audio_check_valid(struct shdmi_sink_s *sink, struct dwqp_audio_s *audio)
{
	/* TODO ADD */
	return 0;
}

static void _dwqp_audio_off(void)
{
	dwqp_mask_writel(AUDPKT_CONTROL0, AUDPKT_CONTROL0_SAMPLE_FLAT_OVR_EN_MASK, 1);
	dwqp_fc_audio_stop();
}

/**
 * @desc: sunxi hdmi coding type convert to dwqp coding type
 * @shdmi_type: refer <enum shdmi_audio_coding>
 * @return: refer <enum dwqp_aud_coding_type_e>
 */
static enum dwqp_aud_coding_type_e
_dwqp_audio_conver_coding(enum shdmi_audio_coding shdmi_type)
{
	switch (shdmi_type) {
	case eSHDMI_AUDIO_CODING_NULL:
		return eDWQP_AUD_CODING_STREAM;
	case eSHDMI_AUDIO_CODING_PCM:
		return eDWQP_AUD_CODING_LPCM;
	case eSHDMI_AUDIO_CODING_AC3:
		return eDWQP_AUD_CODING_AC3;
	case eSHDMI_AUDIO_CODING_MPEG1:
		return eDWQP_AUD_CODING_MPEG1;
	case eSHDMI_AUDIO_CODING_MP3:
		return eDWQP_AUD_CODING_MP3;
	case eSHDMI_AUDIO_CODING_MPEG2:
		return eDWQP_AUD_CODING_MPEG2;
	case eSHDMI_AUDIO_CODING_AAC:
		return eDWQP_AUD_CODING_AAC;
	case eSHDMI_AUDIO_CODING_DTS:
		return eDWQP_AUD_CODING_DTS;
	case eSHDMI_AUDIO_CODING_ATRAC:
		return eDWQP_AUD_CODING_ATRAC;
	case eSHDMI_AUDIO_CODING_ONE_BIT_AUDIO:
		return eDWQP_AUD_CODING_ONE_BIT_AUDIO;
	case eSHDMI_AUDIO_CODING_DOLBY_DIGITAL_PLUS:
		return eDWQP_AUD_CODING_DOLBY_DIGITAL_PLUS;
	case eSHDMI_AUDIO_CODING_DTS_HD:
		return eDWQP_AUD_CODING_DTS_HD;
	case eSHDMI_AUDIO_CODING_MAT:
		return eDWQP_AUD_CODING_MAT;
	case eSHDMI_AUDIO_CODING_DST:
		return eDWQP_AUD_CODING_DST;
	case eSHDMI_AUDIO_CODING_WMAPRO:
		return eDWQP_AUD_CODING_WMAPRO;
	default:
		hdmi_wrn("dwqp audio check is external coding type\n");
		return eDWQP_AUD_CODING_EXT;
	}
}

/**
 * @desc: sunxi hdmi coding type convert to dwqp external coding type
 * @note: TODO, current default return not data type
 * @shdmi_type: refer <enum shdmi_audio_coding>
 * @return: refer <enum dwqp_aud_coding_type_ext_e>
 */
static enum dwqp_aud_coding_type_ext_e
_dwqp_audio_conver_ext_coding(enum shdmi_audio_coding shdmi_type)
{
	return eDWQP_AUD_CODING_EXT_XCT_NO_DATA;
}

static int _dwqp_audio_param_reset(struct dwqp_audio_s *audio)
{
	if (IS_ERR_OR_NULL(audio)) {
		shdmi_err(audio);
		return -1;
	}

	memset(audio, 0, sizeof(struct dwqp_audio_s));

	audio->mInterfaceType     = eDWQP_AUD_I2S;
	audio->mCodingType        = eDWQP_AUD_CODING_LPCM;
	audio->mExtCodingType     = eDWQP_AUD_CODING_EXT_XCT_NO_DATA;
	audio->mSamplingFrequency = 48000;
	audio->mChannelAllocation = 0;
	audio->mChannelCount      = 2;
	audio->mSampleSize        = 16;
	return 0;
}

int dwqp_audio_set_info(struct shdmi_audio_info info)
{
	struct dwqp_audio_s *audio = dwqp_get_audio();
	int ret = 0;

	ret = _dwqp_audio_param_reset(audio);
	if (ret != 0) {
		hdmi_err("dwqp audio param reset failed\n");
		return -1;
	}

	if (info.intf != eSHDMI_AUDIO_IF_I2S)
		return -1;

	audio->mInterfaceType = eDWQP_AUD_I2S;
	audio->mCodingType        = _dwqp_audio_conver_coding(info.coding);
	if (audio->mCodingType == eDWQP_AUD_CODING_EXT)
		audio->mExtCodingType = _dwqp_audio_conver_ext_coding(info.coding);
	audio->mSamplingFrequency = info.sample_freq;
	audio->mChannelAllocation = info.channel_alloc;
	audio->mChannelCount      = info.channel_num;
	audio->mSampleSize        = info.sample_size;
	return 0;
}

int dwqp_audio_on(void)
{
	u32 acr_n = 0, clock = 0;
	u8 bits = 0;
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	struct dwqp_audio_s *audio = dwqp_get_audio();
	struct shdmi_sink_s *sink = dwqp_get_sink_cap();

	if (IS_ERR_OR_NULL(audio)) {
		shdmi_err(audio);
		return -1;
	}

	if (audio->mInterfaceType != eDWQP_AUD_I2S)
		return -1;

	dwqp_fc_aud_packet_unsend();

	hdmi_inf("[dwqp audio info]\n");
	hdmi_inf(" - interface type = %s\n", _aud_interface_name[audio->mInterfaceType]);
	hdmi_inf(" - packet type    = %s\n", _aud_packet_name[audio->mPacketType]);
	hdmi_inf(" - coding         = %s\n", (audio->mCodingType == eDWQP_AUD_CODING_EXT) ?
		_aud_coding_ext_name[audio->mExtCodingType] : _aud_coding_name[audio->mCodingType]);
	hdmi_inf(" - frequency      = %uHz\n", audio->mSamplingFrequency);
	hdmi_inf(" - sample size    = %d\n", audio->mSampleSize);
	hdmi_inf(" - channel count  = %d\n", audio->mChannelCount);

	clock = ctrl->link_mode == eDWQP_HDMI_FRL ? ctrl->link_clock : ctrl->pixel_clock;
	bits  = ctrl->link_mode == eDWQP_HDMI_FRL ? eDWQP_COLOR_BIT8 : ctrl->color_bit;
	acr_n = _dwqp_audio_get_arc_n(audio->mSamplingFrequency, clock, bits);

	/* reset audio datapath */
	dwqp_mc_swrst(eDWQP_SWRST_AVP_DATAPATH_PACKET_AUDIO);

	/* configure audio packet type */
	dwqp_mask_writel(AUDIO_INTERFACE_CONFIG0,
		AUDIO_INTERFACE_CONFIG0_AUD_FORMAT_MASK, audio->mPacketType);

	/* config audio interface is i2s. (force) */
	dwqp_mask_writel(AUDIO_INTERFACE_CONFIG0,
		AUDIO_INTERFACE_CONFIG0_INTERFACE_SELECT_MASK, eDWQP_AUD_I2S);

	/* set i2s line data */
	dwqp_mask_writel(AUDIO_INTERFACE_CONFIG0,
		AUDIO_INTERFACE_CONFIG0_I2S_LINES_EN_MASK, GENMASK((audio->mChannelCount / 2), 0));

	/* set i2s bpcuv */
	dwqp_mask_writel(AUDIO_INTERFACE_CONFIG0,
		AUDIO_INTERFACE_CONFIG0_I2S_BPCUV_EN_MASK, audio->mI2SInsertBpcuv ? 1 : 0);

	/* enable audio fifo */
	dwqp_mask_writel(AUDIO_INTERFACE_CONFIG0,
		AUDIO_INTERFACE_CONFIG0_FIFO_INIT_ON_OVF_MASK, 1);

	/* set audio acr n value */
	dwqp_mask_writel(AUDPKT_ACR_CONTROL0,
		AUDPKT_ACR_CONTROL0_ACR_N_VALUE_MASK, acr_n);

	/* configure audio infoframe packets */
	dwqp_fc_aud_config(audio);

	/* Audio Metadata Packets shall be transmitted only with Multistream or 3D audio */
	if ((audio->mPacketType == eDWQP_AUD_TYPE_MSASP) || (audio->mPacketType == eDWQP_AUD_TYPE_MSOBA) ||
		(audio->mPacketType == eDWQP_AUD_TYPE_3DASP) || (audio->mPacketType == eDWQP_AUD_TYPE_3DOBA)) {
		// Configure audio metadata packets
		dwqp_fc_amd_config(audio);
	}

	if (sunxi_sink_support_isrc(sink)) {
		// Type 0 doesn't need any dependent fields 9.3.3 HDMI1.4 spec
		dwqp_fc_acp_config(0, NULL, 0);
		// Configuring without packet info in ISRC
		dwqp_fc_isrc_config(0x01, NULL, 0);
	}

	// Overwrite Channel Status Block data
	if (!audio->mI2SInsertBpcuv) {
		dwqp_fc_aud_config_channel_status(audio);
		hdmi_inf("dwqp audio config channel status packet.\n");
	}

	/* start send ACR and AUDS packets */
	dwqp_fc_aud_packet_send();
	hdmi_inf("dwqp audio config done\n\n");

	return 0;
}

static int _dwqp_video_check_valid(struct shdmi_sink_s *sink, struct dwqp_video_s *video)
{
	/* TODO */
	return 0;
}

u32 dwqp_video_get_pixel_clock(struct dwqp_video_s *video)
{
	u32 pixel_clk = 0;

	if (IS_ERR_OR_NULL(video)) {
		shdmi_err(video);
		return 0;
	}

	pixel_clk = video->mDisplayMode.dtd.mPixelClock;

	if ((video->mHdmiVideoFormat == eDWQP_VIDEO_FMT_3D) &&
			(video->m3dStructure == eDWQP_3DFMT_FRAME_PACKING)) {
		pixel_clk *= 2;
		hdmi_trace("dwqp avp get pixel clk doubled to %uKHz (3D frame packing)\n", pixel_clk);
	}

	if (video->mEncoding == eDWQP_COLOR_FMT_YCC420) {
		pixel_clk /= 2;
		hdmi_trace("dwqp avp get pixel clk halved to %uKHz (YUV420)\n", pixel_clk);
	}

	if (video->mPixelRepetitionInput) {
		pixel_clk *= (video->mPixelRepetitionInput + 1);
		hdmi_trace("dwqp avp get pixel clk scaled to %uKHz (pixel rep: %d)\n",
			pixel_clk, video->mPixelRepetitionInput);
	}

	hdmi_trace("dwqp hdmi get use pixel clock is %uKHz\n", pixel_clk);
	return pixel_clk;
}

u32 dwqp_video_get_link_clock(struct dwqp_video_s *video)
{
	u32 pixel_clk = 0, link_clk = 0;

	if (IS_ERR_OR_NULL(video)) {
		shdmi_err(video);
		return 0;
	}

	if (video->mLink == eDWQP_LINK_MODE_TMDS) {
		pixel_clk = dwqp_video_get_pixel_clock(video);
		if (video->mColorResolution == eDWQP_COLOR_BIT10)
			pixel_clk = pixel_clk * 5 / 4;
		else if (video->mColorResolution == eDWQP_COLOR_BIT12)
			pixel_clk = pixel_clk * 3 / 2;
		else if (video->mColorResolution == eDWQP_COLOR_BIT16)
			pixel_clk = pixel_clk * 2;

		link_clk = pixel_clk * (video->mPixelRepetitionOutput + 1);
		hdmi_inf("dwqp hdmi get tmds link clock: %dKHz, pixel clock: %dKHz. %d-bits\n",
			link_clk, pixel_clk, video->mColorResolution);
		return link_clk;
	}

	if (video->mLink == eDWQP_LINK_MODE_FRL_3G3L)
		link_clk = 300000;
	else if ((video->mLink == eDWQP_LINK_MODE_FRL_6G3L) ||
			(video->mLink == eDWQP_LINK_MODE_FRL_6G4L))
		link_clk = 600000;
	else if (video->mLink == eDWQP_LINK_MODE_FRL_8G4L)
		link_clk = 800000;
	else if (video->mLink == eDWQP_LINK_MODE_FRL_10G4L)
		link_clk = 1000000;
	else if (video->mLink == eDWQP_LINK_MODE_FRL_12G4L)
		link_clk = 1200000;

	hdmi_inf("dwqp hdmi get frl link clock: %dKHz.", link_clk);
	return link_clk;
}

u32 dwqp_video_get_cea_vic(void)
{
	struct dwqp_video_s *video = dwqp_get_video();

	return video->mDisplayMode.dtd.mCode;
}

int dwqp_video_set_color_fmt(enum dwqp_color_format_e fmt)
{
	struct dwqp_video_s *video = dwqp_get_video();

	video->mEncoding = fmt;
	return 0;
}

int dwqp_video_info_update(disp_cfg_t *info)
{
	struct dwqp_video_s *video = dwqp_get_video();

	/* update color format */
	if (info->format == DISP_CSC_TYPE_YUV444)
		video->mEncoding = eDWQP_COLOR_FMT_YCC444;
	else if (info->format == DISP_CSC_TYPE_YUV422)
		video->mEncoding = eDWQP_COLOR_FMT_YCC422;
	else if (info->format == DISP_CSC_TYPE_YUV420)
		video->mEncoding = eDWQP_COLOR_FMT_YCC420;
	else
		video->mEncoding = eDWQP_COLOR_FMT_RGB;

	/* update color bits */
	if (info->bits == DISP_DATA_10BITS)
		video->mColorResolution = eDWQP_COLOR_BIT10;
	else if (info->bits == DISP_DATA_12BITS)
		video->mColorResolution = eDWQP_COLOR_BIT12;
	else if (info->bits == DISP_DATA_16BITS)
		video->mColorResolution = eDWQP_COLOR_BIT16;
	else
		video->mColorResolution = eDWQP_COLOR_BIT8;

	/* update colormetry */
	if (info->cs == DISP_BT2020NC) {
		video->mColorimetry = eDWQP_CM_EXT;
		video->mExtColorimetry = eDWQP_CM_EXT_BT2020;
	} else if (info->cs == DISP_BT709) {
		video->mColorimetry = eDWQP_CM_ITU709;
		video->mExtColorimetry = eDWQP_CM_EXT_XV_YCC601;
	} else {
		video->mColorimetry = eDWQP_CM_ITU601;
		video->mExtColorimetry = eDWQP_CM_EXT_XV_YCC601;
	}

	/* update color range */
	if (info->range == DISP_COLOR_RANGE_0_255)
		video->mRgbQuantizationRange = eDWQP_RANGE_FULL;
	else if (info->range == DISP_COLOR_RANGE_16_235)
		video->mRgbQuantizationRange = eDWQP_RANGE_LIMIT;
	else
		video->mRgbQuantizationRange = eDWQP_RANGE_DEFAULT;

	/* update tmds mode */
	video->mHdmi = (info->dvi_hdmi == DISP_DVI) ?
			eDWQP_TMDS_DVI : eDWQP_TMDS_HDMI;

	if (info->aspect_ratio)
		video->mActiveFormatAspectRatio = info->aspect_ratio;
	else
		video->mActiveFormatAspectRatio = 0x8;

	video->mScanInfo = info->scan;
	return 0;
}

int dwqp_video_set_vic_format(enum shdmi_video_fmt_e type, u32 code)
{
	struct dwqp_video_s *video = dwqp_get_video();

	video->mHdmiVideoFormat = type;
	video->m3dStructure = 0x0;

	video->mCea_code  = (type == eSHDMI_VIDEO_FMT_EXT) ? 0x0 : code;
	video->mHdmi_code = (type == eSHDMI_VIDEO_FMT_EXT) ? code : 0x0;
	return 0;
}

int dwqp_video_set_packet(u8 flags)
{
	int ret = 0, hdmi_vic = 0;
	u32 cea_vic = dwqp_video_get_cea_vic();

	/* check is 3d flags */
	if (flags) {
		dwqp_video_set_vic_format(eSHDMI_VIDEO_FMT_3D, cea_vic);
		hdmi_inf("dwqp video select vic %d 3d format struct\n", cea_vic);
		return 0;
	}

	hdmi_vic = _ceavic_to_hdmivic(cea_vic);
	if (hdmi_vic > 0) {
		dwqp_video_set_vic_format(eSHDMI_VIDEO_FMT_EXT, hdmi_vic);
		hdmi_inf("dwqp video select vic %d to hdmi vic %d\n", cea_vic, hdmi_vic);
		return 0;
	}

	dwqp_video_set_vic_format(eSHDMI_VIDEO_FMT_NONE, cea_vic);
	hdmi_inf("dwqp video select vic %d use %s vsif\n", cea_vic, ret ? "hdmi20" : "hdmi14");
	return 0;
}

int dwqp_video_filling_timing(struct shdmi_dtd_s *data, u32 rate)
{
	struct dwqp_video_s *video = dwqp_get_video();
	struct shdmi_dtd_s *dtd = &video->mDisplayMode.dtd;

	if (IS_ERR_OR_NULL(video)) {
		shdmi_err(video);
		return -1;
	}

	if (IS_ERR_OR_NULL(dtd)) {
		shdmi_err(dtd);
		return -1;
	}

	memcpy(dtd, data, sizeof(struct shdmi_dtd_s));
	video->mDisplayMode.framerate = rate;

	hdmi_trace("[filling timing]\n");
	hdmi_trace(" - pixel clock: %dKHz, repeat: %d, %s, ratio: %dx%d\n",
		dtd->mPixelClock, dtd->mPixelRepetitionInput,
		dtd->mInterlaced ? "interlaced" : "progressive",
		dtd->mHImageSize, dtd->mVImageSize);
	hdmi_trace(" - vic code: %d, framerate: %dHz\n",
		dtd->mCode, rate);
	hdmi_trace(" - hactive: %4d, hblank: %3d, hfront: %3d, hsync: %2d, hpol: %d\n",
		dtd->mHActive, dtd->mHBlanking, dtd->mHSyncOffset,
		dtd->mHSyncPulseWidth, dtd->mHSyncPolarity);
	hdmi_trace(" - vactive: %4d, vblank: %3d, vfront: %3d, vsync: %2d, vpol: %d\n",
		dtd->mVActive, dtd->mVBlanking, dtd->mVSyncOffset,
		dtd->mVSyncPulseWidth, dtd->mVSyncPolarity);

	return 0;
}

void _dwqp_avp_param_reset(struct dwqp_video_s *video, struct dwqp_audio_s *audio)
{
	audio->mInterfaceType = eDWQP_AUD_I2S;
	audio->mCodingType = eDWQP_AUD_CODING_LPCM;
	audio->mExtCodingType = eDWQP_AUD_CODING_EXT_XCT_NO_DATA;
	audio->mChannelCount = 1;
	audio->mChannelAllocation = 0;
	audio->mSampleSize = 16;
	audio->mSamplingFrequency = 32000;
	audio->mLFEPlayback = 0;
	audio->mLevelShiftValue = 0;
	audio->mDownMixInhibitFlag = 0;
	audio->mIecCopyright = 1;
	audio->mIecCgmsA = 3;
	audio->mIecPcmMode = 0;
	audio->mIecCategoryCode = 0x40;
	audio->mIecSourceNumber = 1;
	audio->mIecClockAccuracy = 0;
	audio->mPacketType = eDWQP_AUD_TYPE_ASP;
	audio->mI2SInsertBpcuv = 0;

	video->mHdmi = eDWQP_TMDS_DVI;
	video->mLink = eDWQP_LINK_MODE_TMDS;
	video->mEncoding = eDWQP_COLOR_FMT_RGB;
	video->mColorResolution = eDWQP_COLOR_BIT8;
	video->mPixelRepetitionInput = 0;
	video->mPixelRepetitionOutput = 0;
	video->mRgbQuantizationRange = 0;
	video->mPixelPackingDefaultPhase = 0;
	video->mColorimetry = eDWQP_CM_NULL;
	video->mScanInfo = 0;
	video->mActiveFormatAspectRatio = 8;
	video->mNonUniformScaling = 0;
	video->mExtColorimetry = 0;
	video->mItContent = 0;
	video->mEndTopBar = 0;
	video->mStartBottomBar = 0;
	video->mEndLeftBar = 0;
	video->mStartRightBar = 0;
	video->mHdmiVideoFormat = eDWQP_VIDEO_FMT_NONE;
	video->m3dStructure = eDWQP_3DFMT_NULL;
	video->m3dExtData = eDWQP_3DFMT_EXT_NULL;
}

static void _dwqp_avp_param_save(void)
{
	struct dwqp_video_s *video = dwqp_get_video();
	struct dwqp_video_s *svideo = dwqp_get_svideo();
	struct dwqp_audio_s *audio = dwqp_get_audio();
	struct dwqp_audio_s *saudio = dwqp_get_saudio();

	memcpy(svideo, video, sizeof(struct dwqp_video_s));
	memcpy(saudio, audio, sizeof(struct dwqp_audio_s));
}

static void _dwqp_avp_link_mode_cfg(void)
{
	struct dwqp_video_s *video = dwqp_get_video();
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	u8 is_dvi = ctrl->tmds_mode == eDWQP_TMDS_DVI ? 1 : 0;
	u8 is_frl = ctrl->link_mode == eDWQP_HDMI_FRL ? 1 : 0;
	u8 is_4lane = video->mLink >= eDWQP_LINK_MODE_FRL_6G4L ? 1 : 0;

	dwqp_mask_writel(LINK_CONFIG0, LINK_CONFIG0_OPMODE_DVI_MASK, is_dvi);
	dwqp_mask_writel(LINK_CONFIG0, LINK_CONFIG0_OPMODE_FRL_MASK, is_frl);
	dwqp_mask_writel(LINK_CONFIG0, LINK_CONFIG0_OPMODE_FRL_4LANES_MASK, is_4lane);

	if (is_frl)
		dwqp_mask_writel(FRL_PKTZ_CONFIG0, FRL_PKTZ_CONFIG0_FIFO_INIT_ON_OVF_MASK, 1);
	else
		dwqp_mask_writel(TMDS_FIFO_CONFIG0, TMDS_FIFO_CONFIG0_FIFO_INIT_ON_OVF_MASK, 1);
	hdmi_inf("dwqp avp config %s %s %d-lanes\n", is_dvi ? "dvi" : "hdmi",
		is_frl ? "frl" : "tmds", is_4lane ? 4 : 3);
}

static u32 _dwqp_avp_check_freq_support(display_mode_t *mode)
{
	unsigned int free_blanks, free_packets, real_hblank;

	/* 74 = 58 + 16
	 * 58 = video preamble (8) + video guard band (2) +
	 *      control min period (4) + keepout (44)
	 * 16 (1 data island) = data island preamble (8) +
	 *                      data island guard band (4) +
	 *                      control min period (4)
	 * */
	real_hblank = mode->dtd.mHBlanking * (mode->dtd.mPixelRepetitionInput + 1);
	free_blanks = ((real_hblank - 74) * mode->dtd.mVActive);

	/* Maximum number of ACR packets per HBlank = 20
	 * Number of pixels per packet = 32
	 * */
	free_packets = (free_blanks / 32) - 20;

	return (unsigned int)(free_packets * (mode->framerate));
}

static int _dwqp_avp_reconfig_check(void)
{
	u32 linkclk;
	int err = 0;
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	struct dwqp_video_s *video = hdmi ? &hdmi->save_cfg.video : NULL;
	struct dwqp_audio_s *audio = hdmi ? &hdmi->save_cfg.audio : NULL;
	struct shdmi_sink_s *sink = dwqp_get_sink_cap();
	struct shdmi_phy_funcs *phy_funcs = hdmi ? hdmi->funcs.phy_funcs : NULL;

	if (IS_ERR_OR_NULL(video) || IS_ERR_OR_NULL(audio) ||
		IS_ERR_OR_NULL(sink) || IS_ERR_OR_NULL(phy_funcs)) {
		shdmi_err(point);
		return -1;
	}

	linkclk = dwqp_video_get_link_clock(video);

	/* dvi siganl check */
	if (video->mHdmi == eDWQP_TMDS_DVI) {
		if ((video->mEncoding != eDWQP_COLOR_FMT_RGB) ||
				(video->mColorResolution != eDWQP_COLOR_BIT8) ||
				(video->mPixelRepetitionInput) ||
				(video->mPixelRepetitionOutput) ||
				(video->mLink != eDWQP_LINK_MODE_TMDS)) {
			hdmi_wrn("dwqp avp check dvi config invalid.\n");
			return 1;
		}
	}

	if (video->mHdmi == eDWQP_TMDS_HDMI) {
		if (!sink->HdmiVsdb.mValid) {
			hdmi_wrn("dwqp avp check sink unsupport hdmi!\n");
			return 1;
		}
	}

	if (video->mLink == eDWQP_LINK_MODE_TMDS) {
		if (linkclk > 594000) {
			return 1;
		}
		if ((audio->mChannelCount >= 2) &&
				(_dwqp_avp_check_freq_support(&video->mDisplayMode) < audio->mSamplingFrequency)) {
			hdmi_err("dwqp avp check video mode unsupport audio %d-ch %dKhz\n",
				audio->mChannelCount, audio->mSamplingFrequency);
			return 1;
		}
	} else {
/*  temp mask
		if ((video->mHdmi == eDWQP_TMDS_HDMI) && sink && sink->support_audio)
			audio_on = 1;
		else
			audio_on = 0;
		//if (validate_frl_uncompressed_capacity(video, audio, audio_on))
		//	err |= 1;
*/
	}

	if (video->mEncoding == eDWQP_COLOR_FMT_YCC422) {
		if (video->mColorResolution != eDWQP_COLOR_BIT12) {
			hdmi_inf("dwqp avp check yuv422 need use bit12\n");
			return 1;
		}
	}

	if (video->mEncoding == eDWQP_COLOR_FMT_RGB) {
		if ((video->mColorimetry == eDWQP_CM_ITU601) || (video->mColorimetry == eDWQP_CM_ITU709)) {
			hdmi_inf("dwqp avp %s is an invalid colorimetry for RGB encoding!\n", _colormetry_name[video->mColorimetry]);
			err |= 1;
		}
		if ((video->mColorimetry == eDWQP_CM_EXT) && (video->mExtColorimetry != eDWQP_CM_EXT_ADOBE_RGB) &&
				(video->mExtColorimetry != eDWQP_CM_EXT_BT2020) && (video->mExtColorimetry != eDWQP_CM_EXT_ADDITIONAL)) {
			hdmi_inf("dwqp avp %s is an invalid colorimetry for RGB encoding!\n", _colormetry_ext_name[video->mExtColorimetry]);
			err |= 1;
		}
	} else if ((video->mExtColorimetry == eDWQP_CM_EXT_ADOBE_RGB) || (video->mExtColorimetry == eDWQP_CM_EXT_ADDITIONAL)) {
		hdmi_inf("dwqp avp %s is an invalid colorimetry for YCC encodings", _colormetry_ext_name[video->mExtColorimetry]);
		err |= 1;
	}

	/* Validate settings with sink capabilities */
	if (_dwqp_audio_check_valid(sink, audio) ||
			_dwqp_video_check_valid(sink, video))
		err |= 1;

	/* Validate settings with source capabilities */
	if (phy_funcs->phy_check_config) {
		if (phy_funcs->phy_check_config() != 0) {
			hdmi_err("dwqp avp phy check config failed!\n");
			err |= 1;
		}
	}
	return err;
}

static int _dwqp_frl_lts3_sw(struct dwqp_hdmi_s *hdmi)
{
	unsigned char test_flag[2] = {}, lane[4], ffe[4] = {}, clear[2] = {};
	bool ready, no_timeout = false;
	int timeout, i;
	u16 upd_flags;
	u16 ffe_mode = eDWQP_FRL_FFE_MODE_NORMAL;
	unsigned char data;
	unsigned char ltp_req[2] = {};

	struct dwqp_video_s *video = dwqp_get_video();
	struct shdmi_phy_funcs *phy_funcs = hdmi->funcs.phy_funcs;

	if (IS_ERR_OR_NULL(video)) {
		shdmi_err(video);
		return LINK_FAILURE;
	}

	if (IS_ERR_OR_NULL(phy_funcs)) {
		shdmi_err(phy_funcs);
		return LINK_FAILURE;
	}


	/* Check SCDC Source Test Configuration Register */
	if (dwqp_scdc_ddc_read_flt_no_timeout(&data)) {
		if (data) {
			hdmi_inf("dwqp frl sw mode set no timeout befor lts:3.\n");
			no_timeout = true;
		}
	}

	if (phy_funcs->phy_set_ffe_mode)
		phy_funcs->phy_set_ffe_mode(ffe_mode);

	if (phy_funcs->phy_get_hpd_status) {
		if (!phy_funcs->phy_get_hpd_status()) {
			hdmi_err("dwqp frl sw mode check not hpd status!\n");
			return LINK_FAILURE;
		}
	}

	_dwqp_frl_set_flt_override();

	// LTS:3
	ready = false;
	timeout = 130;
	while (!ready && timeout) {

		if (!no_timeout)
			timeout--;
		udelay(1500);

		if (!dwqp_scdc_ddc_dw_read_update_flag((u8 *)&upd_flags)) {
			hdmi_err("dwqp frl scdc dw read update flag failed!!!\n");
			continue;
		}

		if (upd_flags & BIT_SOURCE_TEST_UPDATE) {
			hdmi_inf("dwqp frl check scdc source test update bit.\n");

			clear[0] |= BIT_SOURCE_TEST_UPDATE;
			// Check SCDC Source Test Configuration Register
			if (dwqp_scdc_ddc_read_test_config(test_flag)) {
				if (test_flag[0] & BIT_FLT_NO_TIMEOUT) {
					if (!no_timeout) {
						hdmi_inf("dwqp frl scdc read sink not set timeout!\n");
						_dwqp_frl_set_flt_timeout(true);
					}
				} else {
					if (no_timeout) {
						hdmi_inf("dwqp frl scdc read sink set timeout!\n");
						_dwqp_frl_set_flt_timeout(false);
					}
				}

				if (test_flag[0] & BIT_TXFFE_NO_FEE) {
					hdmi_inf("dwqp frl scdc read sink set not ffe.\n");
					if (ffe_mode != eDWQP_FRL_FFE_MODE_NOFFE) {
						ffe_mode = eDWQP_FRL_FFE_MODE_NOFFE;
						if (phy_funcs->phy_set_ffe_mode)
							phy_funcs->phy_set_ffe_mode(ffe_mode);
						hdmi_inf("dwqp frl config hw use no ffe mode\n");
					}
				} else if (test_flag[0] & BIT_TXFFE_DEEMPHASIS) {
					hdmi_inf("dwqp frl scdc read sink set de-emphasis ffe mode.\n");
					if (ffe_mode != eDWQP_FRL_FFE_MODE_DEEMPHASIS) {
						ffe_mode = eDWQP_FRL_FFE_MODE_DEEMPHASIS;
						if (phy_funcs->phy_set_ffe_mode)
							phy_funcs->phy_set_ffe_mode(ffe_mode);
						hdmi_inf("dwqp frl config hw use de-emphasis ffe mode\n");
					}
				} else if (test_flag[0] &  BIT_TXFFE_PRESHOOT) {
					hdmi_inf("dwqp frl scdc read sink set pre-shoot ffe mode.\n");
					if (ffe_mode != eDWQP_FRL_FFE_MODE_PRESHOOT) {
						ffe_mode = eDWQP_FRL_FFE_MODE_PRESHOOT;
						if (phy_funcs->phy_set_ffe_mode)
							phy_funcs->phy_set_ffe_mode(ffe_mode);
						hdmi_inf("dwqp frl config hw use pre-shoot ffe mode\n");
					}
				} else {
					hdmi_inf("dwqp frl scdc read sink not set any mode.\n");
					if (ffe_mode != eDWQP_FRL_FFE_MODE_NORMAL) {
						ffe_mode = eDWQP_FRL_FFE_MODE_NORMAL;
						if (phy_funcs->phy_set_ffe_mode)
							phy_funcs->phy_set_ffe_mode(ffe_mode);
						hdmi_inf("dwqp frl config hw use normal ffe mode\n");
					}
				}
			}
		}

		if (upd_flags & BIT_FLT_UPDATE) {
			clear[0] |= BIT_FLT_UPDATE;

			if (dwqp_scdc_ddc_dw_read_ltp_request(ltp_req)) {
				hdmi_inf("dwqp frl scdc read ltp request: 0x%0x2x 0x%02x\n", ltp_req[0], ltp_req[1]);

				if ((ltp_req[0] == 0x00) && (ltp_req[1] == 0x00)) {
					hdmi_inf("dwqp frl sw mode %s link traning passed!\n", _link_name[video->mLink]);
					ready = true;
				} else if ((ltp_req[0] == 0xFF) && (ltp_req[1] == 0xFF)) {
					hdmi_inf("dwqp frl sw mode %s link traning failed!\n", _link_name[video->mLink]);

					/* stop transmitting patterns */
					_dwqp_frl_set_flt_override();

					video->mLink--;
					if (video->mLink != eDWQP_LINK_MODE_TMDS) {
						hdmi_inf("dwqp frl sw mode: start re-try %s link traning!\n", _link_name[video->mLink]);
						return LINK_RETRY;
					}

					hdmi_err("dwqp frl sw mode not lower than link mode to re-try!!!\n");
					return LINK_FAILURE;
				}  else {
					lane[0] = ltp_req[0] & 0x0F;
					lane[1] = ltp_req[0] & 0xF0;
					lane[2] = ltp_req[1] & 0x0F;
					lane[3] = ltp_req[1] & 0xF0;
					for (i = 0; i < SHDMI_FRL_MAX_LANES; i++) {
						if ((lane[i] == 0xE) && (ffe_mode != eDWQP_FRL_FFE_MODE_NOFFE)) {
							ffe[i]++;
							if (ffe[i] > ALL_FFE_LEVELS)
								ffe[i] = 0;
							dwqp_mask_writel(FLT_CONFIG2, FLT_CONFIG2_TXFFE_LANE0_OVR_VALUE_MASK << (4 * i), ffe[i]);
						} else if ((lane[i] >= 0x1) && (lane[i] <= 0x8)) {
							dwqp_mask_writel(FLT_CONFIG1, FLT_CONFIG1_LTP_LANE0_OVR_VALUE_MASK << (4 * i), lane[i]);
						}
					}
				}
			}
		}

		/* clear update bit */
		if (clear[0]) {
			dwqp_scdc_ddc_dw_clear_update_flags(clear);
			memset(clear, 0, 2);
		}

		if (phy_funcs->phy_get_hpd_status) {
			if (!phy_funcs->phy_get_hpd_status()) {
				hdmi_err("dwqp frl sw mode check not hpd status!\n");
				return LINK_FAILURE;
			}
		}
	}
	if (!timeout) {
		hdmi_inf("dwqp frl %s: Link Training LTS:3 SW Timeout", __func__);
		return LINK_FAILURE;
	}

	_dwqp_frl_set_flt_unoverride();

	timeout = 800;
	while (timeout) {
		timeout--;
		udelay(2000);

		// Check for FRL_Start or FLT_Update
		if (!dwqp_scdc_ddc_dw_read_update_flag((unsigned char *)&upd_flags)) {
			hdmi_err("dwqp frl scdc read update flag failed.\n");
			continue;
		}

		if (upd_flags & BIT_FRL_START) {
			hdmi_inf("dwqp frl link training complete\n");
			clear[0] = BIT_FRL_START;
			clear[1] = 0;
			dwqp_scdc_ddc_dw_clear_update_flags(clear);
			return LINK_TRAINED;
		} else if (upd_flags & BIT_FLT_UPDATE) {
			hdmi_inf("dwqp frl get sink reject current link with FLT_UPDATE\n");
			return LINK_RESTART;
		}

		if (phy_funcs->phy_get_hpd_status) {
			if (!phy_funcs->phy_get_hpd_status()) {
				hdmi_err("dwqp avp sw mode check not hpd status!\n");
				return LINK_FAILURE;
			}
		}
	}
	if (!timeout)
		hdmi_err("dwqp avp sw mode check frl start timeout!!!\n");

	return LINK_FAILURE;
}

static int _dwqp_frl_lts3_hw(struct dwqp_hdmi_s *hdmi)
{
	unsigned char test_flags = 0, curr_ffe = eDWQP_FRL_FFE_MODE_NORMAL;
	bool ready, no_timeout = false;
	u32 flt_status;
	unsigned char upd_flags;
	int timeout;

	struct shdmi_sink_s *pSink = hdmi->sink;
	struct dwqp_video_s *video = dwqp_get_video();
	struct shdmi_phy_funcs *phy_funcs = hdmi->funcs.phy_funcs;

	if (!pSink || !video) {
		hdmi_err("[%s] param is null!!!\n", __func__);
		return LINK_FAILURE;
	}

	if (!dwqp_scdc_ddc_read_flt_no_timeout(&test_flags)) {
		return LINK_FAILURE;
	}

	if (test_flags) {
		hdmi_inf("dwqp frl check NO_TIMEOUT before LTS:3!\n");
		no_timeout = true;
	}

	// Clear any FFE test mode / set it as requested by Sink (TE)  /* lxh:??? TODO */
	if (phy_funcs->phy_set_ffe_mode)
		phy_funcs->phy_set_ffe_mode(curr_ffe);

	_dwqp_frl_set_flt_timeout(no_timeout);

	hdmi_inf("dwqp frl hw mode start link traning lts:3\n");

	// Make sure polling upd flags is enabled in case it wasn't required in previous FLT_Ready check
	dwqp_scdc_config_lts3_start(hdmi);

	// Start FRL Link Training
	dwqp_mask_writel(FLT_CONTROL, FLT_CONTROL_FLT_START_MASK, SHDMI_ENABLE);

	// Wait for controller to get out of LTS:3
	ready = false;
	timeout = 4000;
	while (!ready && timeout) {
		timeout--;
		udelay(2500);

		if (!dwqp_mc_get_update_flags_change()) {
			hdmi_inf("dwqp frl not have upd flag change, goto flt\n");
			goto flt_step;
		}

		if (!dwqp_scdc_hw_get_update_flags()) {
			hdmi_inf("dwqp frl not have test update, goto flt\n");
			goto flt_step;
		}

		// Disable polling to stop LTS:3 and be able to read test configuration
		dwqp_scdc_config_lts3_pause(hdmi);

		// Clear Source Test Update flag
		dwqp_scdc_ddc_clear_source_test_update_flag();

		if (!dwqp_scdc_ddc_read_flt_no_timeout(&test_flags))
			goto lts3_resume;

		if (test_flags) {
			if (!no_timeout) {
				no_timeout = true;
				_dwqp_frl_set_flt_timeout(no_timeout);
				hdmi_inf("dwqp frl enable link timeout.\n");
			}
		} else {
			if (no_timeout) {
				no_timeout = false;
				_dwqp_frl_set_flt_timeout(no_timeout);
				hdmi_inf("dwqp frl disable link timeout.\n");
			}
		}

		if (dwqp_scdc_ddc_read_txffe_no_ffe(&test_flags)) {
			if (test_flags) {
				if (curr_ffe != eDWQP_FRL_FFE_MODE_NOFFE) {
					hdmi_inf("dwqp frl tx ffe set eDWQP_FRL_FFE_MODE_NOFFE!\n");
					curr_ffe = eDWQP_FRL_FFE_MODE_NOFFE;
				}
			} else {
				curr_ffe = eDWQP_FRL_FFE_MODE_NORMAL;
			}
		}
		if (dwqp_scdc_ddc_read_txffe_de_emphasis_only(&test_flags)) {
			if (test_flags) {
				if (curr_ffe != eDWQP_FRL_FFE_MODE_DEEMPHASIS) {
					hdmi_inf("dwqp frl tx ffe set eDWQP_FRL_FFE_MODE_DEEMPHASIS!\n");
					curr_ffe = eDWQP_FRL_FFE_MODE_DEEMPHASIS;
				}
			} else {
				curr_ffe = eDWQP_FRL_FFE_MODE_NORMAL;
			}
		}
		if (dwqp_scdc_ddc_read_txffe_pre_shoot_only(&test_flags)) {
			if (test_flags) {
				if (curr_ffe != eDWQP_FRL_FFE_MODE_PRESHOOT) {
					hdmi_inf("dwqp frl tx ffe set eDWQP_FRL_FFE_MODE_PRESHOOT!\n");
					curr_ffe = eDWQP_FRL_FFE_MODE_PRESHOOT;
				}
			} else {
				curr_ffe = eDWQP_FRL_FFE_MODE_NORMAL;
			}
		}

		if (phy_funcs->phy_set_ffe_mode)
			phy_funcs->phy_set_ffe_mode(curr_ffe);

lts3_resume:
		/* Re-enable polling to resume LTS:3 */
		dwqp_scdc_config_lts3_resume(hdmi);

flt_step:
		flt_status = dwqp_mc_get_flt_state();
		if (flt_status & MU_INT1_FLT_EXIT_TO_LTSP_MASK) {
			hdmi_inf("dwqp frl hw mode %s link traning passed!\n", _link_name[video->mLink]);
			ready = true;
		} else if (flt_status & MU_INT1_FLT_EXIT_TO_LTSL_MASK) {
			hdmi_inf("dwqp frl hw mode %s link traning LTS:3 HW timeout!\n", _link_name[video->mLink]);
			return LINK_FAILURE;
		} else if (flt_status & MU_INT1_FLT_EXIT_TO_LTS4_MASK) {
			hdmi_inf("dwqp frl hw mode %s link traning failed!\n", _link_name[video->mLink]);
			video->mLink--;
			if (video->mLink != eDWQP_LINK_MODE_TMDS) {
				hdmi_inf("dwqp frl hw mode start re-try %s link traning!\n", _link_name[video->mLink]);
				return LINK_RETRY;
			}
			hdmi_err("dwqp frl hw mode not lower than link mode to re-try!!!\n");
			return LINK_FAILURE;
		}
	}

	if (!timeout) {
		hdmi_err("dwqp avp hw mode link training LTS:3 is timeout!!!\n");
		return LINK_FAILURE;
	}

	/* clear flt_update flag */
	dwqp_scdc_ddc_clear_flt_update_flag();

	dwqp_scdc_config_upd_flags_enable(pSink, UPD_FLAGS_CONT);

	/* wait frl_start */
	timeout = 200;
	while (timeout) {
		timeout--;
		udelay(2500);

		if (!dwqp_mc_get_update_flags_change())
			break;

		if (dwqp_scdc_ddc_read_frl_start(&upd_flags)) {
			if (upd_flags) {
				hdmi_inf("dwqp frl hw mode link trainig done!");
				return LINK_TRAINED;
			}
		}
		if (dwqp_scdc_ddc_read_frl_update(&upd_flags)) {
			if (upd_flags) {
				hdmi_inf("dwqp frl hw mode sink set flt_update for reject current link!\n");
				return LINK_RESTART;
			}
		}

		dwqp_scdc_config_upd_flags_resume(hdmi);
	}

	if (!timeout)
		hdmi_err("dwqp frl hw mode check frl start timeout!!!\n");

	dwqp_scdc_config_upd_flags_disable(hdmi);

	return LINK_FAILURE;
}

static void _dwqp_frl_link_training(void)
{
	unsigned char upd_flags;
	int timeout, ret = 0;
	bool first = true;
	unsigned char ready;
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	struct dwqp_video_s *video = dwqp_get_video();
	struct shdmi_sink_s    *pSink  = hdmi->sink;
	struct shdmi_phy_funcs *phy_funcs = hdmi->funcs.phy_funcs;

	if (!hdmi || !video  || !pSink) {
		hdmi_err("[%s] param is null!!!\n", __func__);
		return;
	}

	/* manually check update flags */
	if (!dwqp_scdc_ddc_read_status_update(&upd_flags)) {
		hdmi_err("dwqp frl link traning read update flag failed!!!\n");
		goto link_failure;
	}

	/* read flt_ready status flag. set 1 by sink */
	if (!dwqp_scdc_ddc_read_flt_ready(&ready)) {
		hdmi_err("dwqp frl link traning read flt_ready flag failed!!!\n");
		ready = false;
		goto link_failure;
	}

	/* handle values of status_update and flt_ready */
	if (ready) {
		if (upd_flags) {
			dwqp_scdc_ddc_clear_status_update();
			hdmi_inf("dwqp avp frl mode clear update clag.");
		} else {
			hdmi_wrn("dwqp avp sink flt_ready is ready but status_update not ready!\n");
		}
	} else {
		if (ctrl->link_training_mode == eDWQP_LINK_TRAINING_BY_HW)
			dwqp_scdc_config_upd_flags_enable(pSink, UPD_FLAGS_CONT);
	}

	timeout = 10;
	while (!ready && timeout) {
		if (ctrl->link_training_mode == eDWQP_LINK_TRAINING_BY_HW) {
			if (dwqp_mc_get_update_flags_change()) {
				if (dwqp_scdc_hw_get_status_update()) {
					if (!dwqp_scdc_ddc_read_flt_ready(&ready))
						ready = false;
				}

				if (!ready) {
					hdmi_inf("dwqp avp link traning hw mode but flt_ready not set!!!\n");
					dwqp_scdc_config_upd_flags_resume(hdmi);
				}
			}
		} else {
			dwqp_scdc_ddc_read_status_update(&upd_flags);
			if (upd_flags) {
				dwqp_scdc_ddc_clear_status_update();
				if (!dwqp_scdc_ddc_read_flt_ready(&ready))
					ready = false;
			}
		}

		timeout--;
		udelay(2000);
	}

	if (!timeout) {
		hdmi_err("dwqp avp link traning check flt_ready timeout!\n");
		dwqp_scdc_config_upd_flags_disable(hdmi);
		goto link_failure;
	}

link_retry:
	hdmi_inf("dwqp avp entry step: link retry!\n");

	/* scdc set frl rate and ffe levels */
	dwqp_scdc_ddc_set_frl_rate(video->mLink);
	dwqp_scdc_ddc_set_ffe_level(ALL_FFE_LEVELS);
	hdmi_trace("dwqp avp frl mode config link rate is %s\n", _link_name[video->mLink]);

	/* config phy. need linkqo clcok.(frl mode) */
	if (phy_funcs->phy_config)
		ret = phy_funcs->phy_config();
	if (ret != 0) {
		hdmi_err("dwqp avp frl mode phy config failed!\n");
		goto link_failure;
	}

	hdmi_inf("dwqp avp frl mode config phy done!\n");
	dwqp_mc_swrst(eDWQP_SWRST_AVP_DATAPATH);
	if (!dwqp_mc_wait_linkqp_clock_lock()) {
		hdmi_err("dwqp avp frl mode check linkqp clock not lock!!!\n");
		goto link_failure;
	}

	/* config hardware ffe level */
	dwqp_mask_writel(FLT_CONFIG0,
		FLT_CONFIG0_FFE_LEVELS_MASK, ALL_FFE_LEVELS);

	/* config hardware work mode */
	_dwqp_avp_link_mode_cfg();

	if (!first)
		dwqp_scdc_ddc_clear_flt_update_flag();
	else
		first = false;

link_start:
	hdmi_inf("dwqp avp entry step: link start!\n");
	if (ctrl->link_training_mode == eDWQP_LINK_TRAINING_BY_HW) {
		ret = _dwqp_frl_lts3_hw(hdmi);
	} else {
		ret = _dwqp_frl_lts3_sw(hdmi);
		_dwqp_frl_set_flt_unoverride();
	}

	if (ret == LINK_RETRY)
		goto link_retry;
	else if (ret == LINK_TRAINED)
		goto link_trained;
	else if (ret == LINK_RESTART)
		goto link_start;

link_failure:
	hdmi_inf("dwqp avp entry step: link fail, fallback tmds mode!\n");

	/* reset to tmds mode */
	dwqp_scdc_ddc_set_frl_rate(eDWQP_LINK_MODE_TMDS);
	/* reset ffe level */
	dwqp_scdc_ddc_set_ffe_level(0x0);

	/* clear flt update bit flag */
	dwqp_scdc_ddc_clear_flt_update_flag();

	if (phy_funcs->phy_disconfig) {
		ret = phy_funcs->phy_disconfig();
		if (ret != 0)
			hdmi_err("dwqp avp frl mode phy disconfig failed!\n");
	}

link_trained:
	if (phy_funcs->phy_set_ffe_mode)
		phy_funcs->phy_set_ffe_mode(eDWQP_FRL_FFE_MODE_NORMAL);
	_dwqp_frl_set_flt_timeout(false);
}

void dwqp_avp_set_mute(bool cfg)
{
	dwqp_fc_set_avmute(cfg);
}

int dwqp_avp_standby(bool full_config)
{
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();

	if (!dwqp_mc_check_support(eDWQP_SUPPORT_AVP)) {
		hdmi_err("dwqp avp hw un-support avp module!!!\n");
		goto exit_falied;
	}

	/* disarm update flags timer */
	dwqp_scdc_config_upd_flags_disable(hdmi);

	/* disable audio */
	_dwqp_audio_off();

	dwqp_fc_send_stop();

	if (!full_config) {
		dwqp_mc_config_datapath(0);
		goto exit;
	}

	/* temp mask for fix i2cm not work
	dwqp_mc_config_all_module(SHDMI_DISABLE);
	*/

exit:
	return 0;
exit_falied:
	return -1;
}

void dwqp_avp_save_params(struct dwqp_avp_s *save_cfg, struct dwqp_avp_s *mode_cfg)
{
	if (IS_ERR_OR_NULL(save_cfg)) {
		shdmi_err(save_cfg);
		return;
	}

	if (IS_ERR_OR_NULL(mode_cfg)) {
		shdmi_err(mode_cfg);
		return;
	}

	memcpy(&save_cfg->video, &mode_cfg->video, sizeof(struct dwqp_video_s));
	memcpy(&save_cfg->audio, &mode_cfg->audio, sizeof(struct dwqp_audio_s));
}

void dwqp_avp_reconfig_apply(void)
{
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	struct dwqp_video_s *video = dwqp_get_video();
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	unsigned char full_cfg = 0;
	int ret = 0;

	ret = dwqp_mc_check_support(eDWQP_SUPPORT_AVP);
	if (!ret) {
		hdmi_err("dwqp avp check avp hw unsupport!\n");
		return;
	}

	if ((video->mLink == eDWQP_LINK_MODE_TMDS) ||
			(video->mLink != hdmi->save_cfg.video.mLink))
		full_cfg = 1;

	_dwqp_avp_param_save();

	dwqp_irq_mute_all();

	if (ctrl->tmds_mode)
		dwqp_avp_set_mute(true);

	ret = dwqp_avp_standby(full_cfg);
	if (ret != 0)
		goto exit;

	ctrl->full_cfg = full_cfg;
	ctrl->soft_rst = true;
	dwqp_avp_config();

exit:
	dwqp_irq_unmute_all();
	hdmi_inf("dwqp avp reconfig done\n\n");
}

void dwqp_avp_reconfig(void)
{
	if (_dwqp_avp_reconfig_check())
		return;
	dwqp_avp_reconfig_apply();
}

void dwqp_avp_config(void)
{
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	struct dwqp_video_s *video = dwqp_get_video();
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	enum dwqp_link_mode_e old_link = eDWQP_LINK_MODE_TMDS;
	struct shdmi_phy_funcs *phy_funcs = hdmi->funcs.phy_funcs;
	int ret = 0;

	hdmi_trace("dwqp avp config start >>>>>>\n");
	dwqp_hdmi_ctrl_update();

	/* full config flow */
	if (ctrl->full_cfg) {
		hdmi_inf("dwqp avp start full config\n");

		/* avp module software reset */
		if (ctrl->soft_rst)
			dwqp_mc_swrst(eDWQP_SWRST_AVP);
		dwqp_mc_config_all_module(SHDMI_ENABLE);

		if (ctrl->link_mode == eDWQP_HDMI_FRL) {
			old_link = video->mLink;
			_dwqp_frl_link_training();
			hdmi_inf("dwqp avp frl link traning done.\n");
		}

		/* Check if we need to recheck the settings in case we have a
		 * different link from the one we desired */
		if (old_link != video->mLink) {
			_dwqp_avp_reconfig_check();
			dwqp_hdmi_ctrl_update();
			hdmi_wrn("dwqp avp check link mode %s switch %s.\n",
					_link_name[old_link], _link_name[video->mLink]);
		}
	}

	if (ctrl->link_mode == eDWQP_HDMI_TMDS) {
		if (phy_funcs && phy_funcs->phy_config) {
			ret = phy_funcs->phy_config();
			if (ret != 0) {
				hdmi_err("dwqp avp tmds phy configure error!!!");
				goto exit;
			}
		}
		_dwqp_avp_link_mode_cfg();
	}
	dwqp_mc_config_datapath(ctrl->link_mode);

	ret = dwqp_mc_wait_avp_clock_lock();
	hdmi_inf("dwqp avp check module status is %s\n\n", ret ? "lock" : "unlock");

	/* desired factor */
	dwqp_mask_writel(VIDEO_INTERFACE_CONFIG1,
		VIDEO_INTERFACE_CONFIG1_PREP_MASK, video->mPixelRepetitionOutput);

	/* enable video fifo */
	dwqp_mask_writel(VIDEO_INTERFACE_CONFIG2,
		VIDEO_INTERFACE_CONFIG2_FIFO_INIT_ON_OVF_MASK, 1);

	/* set gcp phase */
	dwqp_mask_writel(VIDEO_PACKING_CONFIG,
		VIDEO_PACKING_CONFIG_GCP_PHASE_MASK, video->mPixelPackingDefaultPhase);
	/* config hdmi infoframe when hdmi timing */
	if (ctrl->tmds_mode) {
		dwqp_fc_config();
		if (dwqp_audio_on() != 0) {
			hdmi_err("dwqp avp config audio path failed!!!\n");
			goto exit;
		}
	}
	/* check and use prefered scramble,ratio config */
	dwqp_scdc_config();

	dwqp_hdcp_config_init();

	/* clear gcp avmute when hdmi timing */
	if (ctrl->tmds_mode)
		dwqp_avp_set_mute(0);
exit:
	dwqp_irq_unmute_all();
}

int dwqp_avp_init(void)
{
	struct dwqp_video_s *video = dwqp_get_video();
	struct dwqp_audio_s *audio = dwqp_get_audio();

	_dwqp_avp_param_reset(video, audio);
	return 0;
}

ssize_t dwqp_avp_dump(char *buf)
{
	ssize_t n = 0;
	struct dwqp_video_s *video = dwqp_get_video();
	struct dwqp_audio_s *audio = dwqp_get_audio();
	u32 value = 0;
	u32 vtt = dwqp_mask_readl(VM_STATUS5, VM_STATUS5_VTOTAL_MASK);
	u32 htt = dwqp_mask_readl(VM_STATUS2, VM_STATUS2_HTOTAL_MASK);
	u32 clock = dwqp_mask_readl(MU_CMU_VIDQPCLK_FREQ, MU_CMU_VIDQPCLK_FREQ_MASK) * 4000;
	u32 fps = clock / htt * 100 / vtt;

	n += sprintf(buf + n, "\n[dwqp video]\n");
	n += sprintf(buf + n, " |          | tmds | mode |        timing       |    total  | ratio | format | bits | avmute | scramble |\n");
	n += sprintf(buf + n, " |----------+------+------+---------------------+-----------+-------+--------+------+--------+----------|\n");
	n += sprintf(buf + n, " | sw state | %-4s | %-4s | %4dx%4d%s@%3d.00Hz |           | %2d:%2d | %-6s |  %-2d  |        |          |\n",
		video->mHdmi == eDWQP_TMDS_DVI ? "dvi" : "hdmi", _link_name[video->mLink],
		video->mDisplayMode.dtd.mHActive, video->mDisplayMode.dtd.mVActive,
		video->mDisplayMode.dtd.mInterlaced ? "i" : "p", video->mDisplayMode.framerate,
		video->mDisplayMode.dtd.mHImageSize, video->mDisplayMode.dtd.mVImageSize,
		_colorformat_name[video->mEncoding], video->mColorResolution);
	n += sprintf(buf + n, " | hw state | %-4s |      | %4dx%4d%s@%3d.%02dHz | %-4dx%-4d |       |        |      |  %-4s  |   %-4s   |\n",
		dwqp_mask_readl(LINK_CONFIG0, LINK_CONFIG0_OPMODE_DVI_MASK) ? "dvi" : "hdmi",
		dwqp_mask_readl(VM_STATUS2, VM_STATUS2_HACTIVE_MASK),
		dwqp_mask_readl(VM_STATUS5, VM_STATUS5_VACTIVE_MASK),
		dwqp_mask_readl(VM_STATUS6, VM_STATUS6_ILACE_DETECT_MASK) ? "i" : "p",
		fps / 100, fps % 100, htt, vtt,
		dwqp_fc_get_avmute() ? "on" : "off",
		dwqp_scdc_hw_get_scrambler() ? "on" : "off");

	value = dwqp_readl(AUDIO_INTERFACE_CONFIG0);
	n += sprintf(buf + n, "\n[dwqp audio]\n");
	n += sprintf(buf + n, "|  name | i2s | line | bpcuv |  acr_n  | acr_cts |  freq  | size | channel |\n");
	n += sprintf(buf + n, "|-------+-----+------+-------+---------+---------+--------+------+---------|\n");
	n += sprintf(buf + n, "| state |  %s  |  0x%lX |  %3s  | %7d | %7d | %6d |  %2d  |   %2d    |\n",
		(value & AUDIO_INTERFACE_CONFIG0_INTERFACE_SELECT_MASK) == eDWQP_AUD_I2S ? "Y" : "N",
		(value & AUDIO_INTERFACE_CONFIG0_I2S_LINES_EN_MASK),
		(value & AUDIO_INTERFACE_CONFIG0_I2S_BPCUV_EN_MASK) ? "on" : "off",
		dwqp_mask_readl(AUDPKT_ACR_CONTROL0, AUDPKT_ACR_CONTROL0_ACR_N_VALUE_MASK),
		dwqp_mask_readl(AUDPKT_ACR_STATUS0, AUDPKT_ACT_STATUS0_CTS_VALUE_MASK),
		audio->mSamplingFrequency, audio->mSampleSize, audio->mChannelCount);

	return n;
}
