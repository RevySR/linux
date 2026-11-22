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

#include <linux/io.h>
#include <linux/delay.h>
#include <linux/sysfs.h>

#include "dwqp_dev.h"
#include "dwqp_mc.h"
#include "dwqp_fc.h"

typedef union iec {
	u32 frequency;
	unsigned char sample_size;
} iec_t;

typedef struct iec_sampling_freq {
	iec_t iec;
	unsigned char value;
} iec_params_t;

#define ISRC_PACKET_SIZE 		16

#define MANUAL			0
#define AUTO			1

#define CHECKSUM_OFFSET		4
#define PB0_OFFSET		4
#define PB1_OFFSET		5
#define PB9_OFFSET		13
#define PB25_OFFSET		29

#define CHSTATUS0_COPYRIGHT_OFFSET		2
#define CHSTATUS0_PCMMODE_OFFSET		3
#define CHSTATUS0_CATEGORY_OFFSET		8
#define CHSTATUS1_SAMP_FREQ_OFFSET		0
#define CHSTATUS1_CLK_ACCURACY_OFFSET	4
#define CHSTATUS1_WORD_LEN_OFFSET		8
#define CHSTATUS1_ORIG_FREQ_OFFSET		12
#define CHSTATUS1_CGMSA_OFFSET			16

#define DWQP_EMP_HB0_DATA	(0x7F)

enum _dwqp_vtem_mask_e {
	eDWQP_PB0_MASK_SYNC = BIT(1),
	eDWQP_PB0_MASK_VFR  = BIT(2),
	eDWQP_PB0_MASK_AFR  = BIT(3),
	eDWQP_PB0_MASK_DS_TYPE = GENMASK(5, 4),
	eDWQP_PB0_MASK_END = BIT(6),
	eDWQP_PB0_MASK_NEW = BIT(7),

	eDWQP_PB7_MASK_VRR_EN = BIT(0),
	eDWQP_PB7_MASK_M_CONST = BIT(1),
	eDWQP_PB7_MASK_VRR_QMS = BIT(2),
	eDWQP_PB7_MASK_FVA_FACTOR_M1 = GENMASK(7, 4),

	eDWQP_MD2_BRR_H = GENMASK(1, 0),
	eDWQP_MD2_MASK_RB = BIT(2),
};

enum _dwqp_emp_data_offset_e {
	eDWQP_VTEM_HB0 = 0,
	eDWQP_VTEM_HB1,
	eDWQP_VTEM_HB2,
	eDWQP_VTEM_PB0 = 4,
	eDWQP_VTEM_PB1,
	eDWQP_VTEM_PB2,
	eDWQP_VTEM_PB3,
	eDWQP_VTEM_PB4,
	eDWQP_VTEM_PB5,
	eDWQP_VTEM_PB6,
	eDWQP_VTEM_PB7, /* MD0 */
	eDWQP_VTEM_PB8,
	eDWQP_VTEM_PB9,
	eDWQP_VTEM_PB10,
};

enum _dwqp_packet_type_e {
	edwqp_fc_type_NULL = 0,
	eDWQP_FC_TYPE_ACR,
	eDWQP_FC_TYPE_AUDS,
	eDWQP_FC_TYPE_GCP,
	eDWQP_FC_TYPE_ACP,
	eDWQP_FC_TYPE_ISRC1,
	eDWQP_FC_TYPE_ISRC2,
	eDWQP_FC_TYPE_GMD,
	eDWQP_FC_TYPE_AMD,
	eDWQP_FC_TYPE_VTEM,
	eDWQP_FC_TYPE_CVTEM,
	eDWQP_FC_TYPE_EXTMEM,
	eDWQP_FC_TYPE_VSI,
	eDWQP_FC_TYPE_AVI,
	eDWQP_FC_TYPE_SPDI,
	eDWQP_FC_TYPE_AUDI,
	eDWQP_FC_TYPE_MSI,
	eDWQP_FC_TYPE_DRMI,
	eDWQP_FC_TYPE_GHDMI1,
	eDWQP_FC_TYPE_GHDMI2,
};

static iec_params_t iec_original_sampling_freq_values[] = {
	{{.frequency =  44100}, 0xF},
	{{.frequency =  88200}, 0x7},
	{{.frequency =  22050}, 0xB},
	{{.frequency = 176400}, 0x3},
	{{.frequency =  48000}, 0xD},
	{{.frequency =  96000}, 0x5},
	{{.frequency =  24000}, 0x9},
	{{.frequency = 192000}, 0x1},
	{{.frequency =   8000}, 0x6},
	{{.frequency =  11025}, 0xA},
	{{.frequency =  12000}, 0x2},
	{{.frequency =  32000}, 0xC},
	{{.frequency =  16000}, 0x8},
	{{.frequency = 0},      0x0}
};

static iec_params_t iec_sampling_freq_values[] = {
	{{.frequency =  22050}, 0x4},
	{{.frequency =  44100}, 0x0},
	{{.frequency =  88200}, 0x8},
	{{.frequency = 176400}, 0xC},
	{{.frequency =  24000}, 0x6},
	{{.frequency =  48000}, 0x2},
	{{.frequency =  96000}, 0xA},
	{{.frequency =  192000}, 0xE},
	{{.frequency =  32000}, 0x3},
	{{.frequency = 768000}, 0x9},
	{{.frequency = 0},      0x0}
};

static iec_params_t iec_word_length[] = {
	{{.sample_size = 16}, 0x2},
	{{.sample_size = 17}, 0xC},
	{{.sample_size = 18}, 0x4},
	{{.sample_size = 19}, 0x8},
	{{.sample_size = 20}, 0x3},
	{{.sample_size = 21}, 0xD},
	{{.sample_size = 22}, 0x5},
	{{.sample_size = 23}, 0x9},
	{{.sample_size = 24}, 0xB},
	{{.sample_size = 0},  0x0}
};

static unsigned char _dwqp_fc_get_checksum(unsigned char *buff)
{
	unsigned char csum = 0;
	size_t i, size;

	size = 4 + buff[2];
	/* compute checksum */
	for (i = 0; i < size; i++)
		csum += buff[i];

	return 256 - csum;
}

static void _dwqp_fc_auto_send(u32 mask)
{
	u32 mask_cfg = mask & PKTSCHED_PKT_CONFIG3_ALL_MASK;
	u32 mask_en  = mask & PKTSCHED_PKT_EN_ALL_MASK;

	dwqp_mask_writel(PKTSCHED_PKT_CONFIG3, mask_cfg, SHDMI_DISABLE);
	dwqp_mask_writel(PKTSCHED_PKT_EN, mask_en, SHDMI_ENABLE);
}

static void _dwqp_fc_manual_send(u32 mask)
{
	u32 mask_cfg  = mask & PKTSCHED_PKT_CONFIG3_ALL_MASK;
	u32 mask_send = mask & PKTSCHED_PKT_SEND_ALL_MASK;
	u32 mask_en  = mask & PKTSCHED_PKT_EN_ALL_MASK;

	if (mask_cfg && mask_send) {
		dwqp_mask_writel(PKTSCHED_PKT_CONFIG3, mask_cfg, SHDMI_ENABLE);
		dwqp_mask_writel(PKTSCHED_PKT_EN, mask_en, SHDMI_ENABLE);
		dwqp_mask_writel(PKTSCHED_PKT_SEND, mask_send, SHDMI_ENABLE);
	}
}

static void _dwqp_fc_send_stop_by_type(enum _dwqp_packet_type_e type)
{
	dwqp_mask_writel(PKTSCHED_PKT_EN, (u32)BIT(type), SHDMI_DISABLE);
}

static void _dwqp_fc_send_start_by_type(enum _dwqp_packet_type_e type, unsigned char mode)
{
	unsigned int mask = BIT(type);

	if (mode == AUTO)
		_dwqp_fc_auto_send(mask);
	else
		_dwqp_fc_manual_send(mask);

	if (type == eDWQP_FC_TYPE_GHDMI1)
		dwqp_mask_writel(PKTSCHED_PKT_CONFIG2, PKTSCHED_PKT_CONFIG2_GHDMI1_RATE_MASK, 1);
	else if (type == eDWQP_FC_TYPE_GHDMI2)
		dwqp_mask_writel(PKTSCHED_PKT_CONFIG2, PKTSCHED_PKT_CONFIG2_GHDMI2_RATE_MASK, 1);
}

static unsigned char _dwqp_fc_aud_get_freq_idx(unsigned int _freq)
{
	switch (_freq) {
	case 32000:
		return 0x1;
	case 44100:
		return 0x2;
	case 48000:
		return 0x3;
	case 88200:
		return 0x4;
	case 96000:
		return 0x5;
	case 176400:
		return 0x6;
	case 192000:
		return 0x7;
	default:
		return 0x0;
	}
}

/**
 * Get iec original value by sampling frequency
 * @param freq: audio sample frequency. unit: hz
*/
static u8 _dwqp_audio_get_iec_origin_val(u32 freq)
{
	int i = 0;
	u8 value = 0x0;

	for (i = 0; iec_original_sampling_freq_values[i].iec.frequency != 0; i++) {
		if (freq == iec_original_sampling_freq_values[i].iec.frequency) {
			value = iec_original_sampling_freq_values[i].value;
			hdmi_trace("dwqp fc audio %dHz get iec original freq: %d\n", freq, value);
			return value;
		}
	}

	hdmi_err("dwqp fc audio freq %d can not get iec original freq.\n", freq);
	return 0x0;
}

/**
 * Get iec value by sampling frequency
 * @param freq: audio sample frequency. unit: hz
*/
static u8 _dwqp_audio_get_iec_val(u32 freq)
{
	int i = 0;
	u8 value = 0x1;

	for (i = 0; iec_sampling_freq_values[i].iec.frequency != 0; i++) {
		if (freq == iec_sampling_freq_values[i].iec.frequency) {
			value = iec_sampling_freq_values[i].value;
			hdmi_trace("dwqp fc audio %dHz get iec freq: %d\n", freq, value);
			return value;
		}
	}

	hdmi_err("dwqp fc audio freq %d can not get iec freq.\n", freq);
	return value;
}

/**
 * Get iec word length value by sampling frequency
 * @param size: audio sample size.
*/
static u8 _dwqp_audio_get_iec_length(u8 size)
{
	int i = 0;
	u8 value = 0x0;

	for (i = 0; iec_word_length[i].iec.sample_size != 0; i++) {
		if (size == iec_word_length[i].iec.sample_size) {
			value = iec_word_length[i].value;
			hdmi_trace("dwqp fc audio size %d get iec size: %d\n", size, value);
			return value;
		}
	}

	hdmi_err("dwqp fc audio size %d can not get iec freq.\n", size);
	return value;
}

static void _dwqp_fc_aud_packet(struct dwqp_audio_s *audio)
{
	unsigned char buff[32] = {0};	// 8 registers of 32bits
	unsigned char i, *ptr;

	buff[0] = 0x84;
	buff[1] = 0x01;
	buff[2] = 10;

	// PB1
	ptr = &buff[PB1_OFFSET];
	*ptr = audio->mChannelCount & 0x7;
	// HDMI Spec specifies that coding type shall always be set to 0

	// PB2
	ptr++;
	// HDMI Spec specifies that sample size shall always be set to 0
	if ((audio->mPacketType == eDWQP_AUD_TYPE_OBA) || (audio->mPacketType == eDWQP_AUD_TYPE_DST))
		*ptr |= _dwqp_fc_aud_get_freq_idx(audio->mSamplingFrequency) << 2;

	// PB3
	// HDMI Spec specifies that extended coding type shall always be set to 0
	ptr++;
	*ptr = 0;

	// PB4
	ptr++;
	*ptr = audio->mChannelAllocation;

	// PB5
	ptr++;
	*ptr = audio->mLFEPlayback & 0x3;
	*ptr |= (audio->mLevelShiftValue & 0xF) << 3;
	*ptr |= (audio->mDownMixInhibitFlag & 0x1) << 7;

	// PB0
	buff[CHECKSUM_OFFSET] = _dwqp_fc_get_checksum(buff);

	dwqp_mask_writel(PKT_AUDI_CONTENTS0,
		PKT_AUDI_CONTENTS_HB1_HB2_ALL_MASK, *((unsigned int *)&buff[0]));

	for (i = 0; i <= (PKT_AUDI_CONTENTS7 - PKT_AUDI_CONTENTS1); i += 4)
		dwqp_mask_writel(PKT_AUDI_CONTENTS1 + i,
			PKT_CONTENTS_DATA_ALL_MASK, *((unsigned int *)&buff[CHECKSUM_OFFSET + i]));
}

void dwqp_fc_aud_config_channel_status(struct dwqp_audio_s *audio)
{
	u32 val0 = 0;
	u32 val1 = 0;
	u32 tmp = 0;

	/* config audio packet - channel status override rgister 0 */
	tmp = audio->mIecCategoryCode & 0xFF;
	val0 |= tmp << CHSTATUS0_CATEGORY_OFFSET;

	tmp = audio->mIecPcmMode & 0x7;
	val0 |= tmp << CHSTATUS0_PCMMODE_OFFSET;

	tmp = audio->mIecCopyright ? 0 : 1;
	val0 |= tmp << CHSTATUS0_COPYRIGHT_OFFSET;

	/* config audio packet - channel status override rgister 1 */
	tmp = audio->mIecCgmsA & 0x3;
	val1 |= tmp << CHSTATUS1_CGMSA_OFFSET;

	tmp = _dwqp_audio_get_iec_origin_val(audio->mSamplingFrequency) & 0xF;
	val1 |= tmp << CHSTATUS1_ORIG_FREQ_OFFSET;

	tmp = _dwqp_audio_get_iec_length(audio->mSampleSize) & 0xF;
	val1 |= tmp << CHSTATUS1_WORD_LEN_OFFSET;

	tmp = audio->mIecClockAccuracy & 0x3;
	val1 |= tmp << CHSTATUS1_CLK_ACCURACY_OFFSET;

	tmp = _dwqp_audio_get_iec_val(audio->mSamplingFrequency) & 0xF;
	val1 |= tmp << CHSTATUS1_SAMP_FREQ_OFFSET;

	dwqp_mask_writel(AUDPKT_CHSTATUS_OVR0,
		AUDPKT_CHSTATUS_COMMON_BYTES1_0_OVR_VALUE_MASK, val0);
	dwqp_mask_writel(AUDPKT_CHSTATUS_OVR1,
		AUDPKT_CHSTATUS_COMMON_BYTES6_3_OVR_VALUE_MASK, val1);

	dwqp_mask_writel(AUDPKT_CONTROL0,
		AUDPKT_CONTROL0_CHSTATUS_OVR_EN_MASK, SHDMI_ENABLE);

	hdmi_inf("dwqp audio enable channel status override value0:0x%x, value1:0x%x\n", val0, val1);
}

void dwqp_fc_aud_config(struct dwqp_audio_s *audio)
{
	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_AUDI);

	_dwqp_fc_aud_packet(audio);

	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_AUDI, AUTO);
}

void dwqp_fc_aud_packet_send(void)
{
	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_ACR, AUTO);
	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_AUDS, AUTO);
}

void dwqp_fc_aud_packet_unsend(void)
{
	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_ACR);
	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_AUDS);
}

static void _dwqp_fc_amd_packet_body_filling(unsigned char descrNr, dwqp_amd_desc_t *amd_desc)
{
	uint8_t pb;
	uint32_t mask[4] = {0x000000FF, 0x0000FF00, 0x00FF0000, 0xFF000000};
	uint32_t offset, reg;

#define UPDATE_INDEXES(descrNr, idx) \
	do { \
		offset = ((0x5 * descrNr) + idx) % 4; \
		reg = (((0x5 * descrNr) + idx) / 4) * 4; \
	} while (0)

	UPDATE_INDEXES(descrNr, 0);
	pb = (amd_desc->mMultiviewRightLeft & 0x03);
	dwqp_mask_writel(PKT_AMD_CONTENTS1 + reg, mask[offset], pb);

	UPDATE_INDEXES(descrNr, 1);
	pb |= (amd_desc->mLC_Valid & 0x01);
	pb |= (amd_desc->mSuppl_A_Valid & 0x01);
	pb |= (amd_desc->mSuppl_A_Mixed & 0x01);
	pb |= (amd_desc->mSuppl_A_Type & 0x03);

	dwqp_mask_writel(PKT_AMD_CONTENTS1 + reg, mask[offset], pb);

	if (amd_desc->mLC_Valid == 1) {
		UPDATE_INDEXES(descrNr, 2);
		dwqp_mask_writel(PKT_AMD_CONTENTS1 + reg, mask[offset],
				       amd_desc->mLanguage_Code[0]);
		UPDATE_INDEXES(descrNr, 3);
		dwqp_mask_writel(PKT_AMD_CONTENTS1 + reg, mask[offset],
				       amd_desc->mLanguage_Code[1]);
		UPDATE_INDEXES(descrNr, 4);
		dwqp_mask_writel(PKT_AMD_CONTENTS1 + reg, mask[offset],
				       amd_desc->mLanguage_Code[2]);
	}
#undef UPDATE_INDEXES
}

static void _dwqp_fc_amd_packet_body(dwqp_amd_packet_t *mAudioMetaDataPacket)
{
	unsigned char cnt = 0;
	while (cnt <= (mAudioMetaDataPacket->amd_header.mNumAudioStreams + 1)) {
		_dwqp_fc_amd_packet_body_filling(0, &(mAudioMetaDataPacket->amd_desc[cnt]));
		cnt++;
	}
}

static void _dwqp_fc_amd_packet_header(dwqp_amd_packet_t *mAudioMetaDataPckt)
{
	unsigned int hb1 = 0;
	unsigned int hb2 = 0;

	hb1 = mAudioMetaDataPckt->amd_header.m3dAudio & 0x1;
	dwqp_mask_writel(PKT_AMD_CONTENTS0, PKT_CONTENTS0_HB1_MASK, hb1);

	hb2 = mAudioMetaDataPckt->amd_header.mNumViews & 0x3;
	hb2 |= (mAudioMetaDataPckt->amd_header.mNumAudioStreams & 0x3) << 2;
	dwqp_mask_writel(PKT_AMD_CONTENTS0, PKT_CONTENTS0_HB2_MASK, hb2);
}

static void _dwqp_fc_amd_packet_3D(void)
{
	unsigned char i;

	for (i = 0; i <= (PKT_AMD_CONTENTS7 - PKT_AMD_CONTENTS0); i += 4)
		dwqp_mask_writel(PKT_AMD_CONTENTS0 + i, PKT_CONTENTS_DATA_ALL_MASK, 0x0);
}

static void _dwqp_fc_amd_packet(struct dwqp_audio_s *audio)
{
	if ((audio->mPacketType == eDWQP_AUD_TYPE_MSASP) ||
			(audio->mPacketType == eDWQP_AUD_TYPE_MSOBA)) {
		_dwqp_fc_amd_packet_header(&audio->mAudioMetaDataPacket);
		_dwqp_fc_amd_packet_body(&audio->mAudioMetaDataPacket);
	} else {
		// TODO: Add Audio Metadata support for 3D audio
		_dwqp_fc_amd_packet_3D();
	}
}

/* hdmi2.1: Audio Metadata Packet */
void dwqp_fc_amd_config(struct dwqp_audio_s *audio)
{
	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_AMD);

	_dwqp_fc_amd_packet(audio);

	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_AMD, AUTO);
}

static void _dwqp_fc_acp_packet(unsigned char type, const unsigned char *payload, unsigned char length)
{
	unsigned char buff[32] = {0};	// 8 registers of 32bits
	unsigned char i, *ptr;

	buff[0] = 0x4;
	buff[1] = type;
	buff[2] = 0;

	// PB0++
	ptr = &buff[PB0_OFFSET];
	if (payload && length)
		memcpy(ptr, payload, length);

	dwqp_writel(PKT_ACP_CONTENTS0, *((unsigned int *)&buff[0]));
	for (i = 0; i <= (PKT_ACP_CONTENTS7 - PKT_ACP_CONTENTS1); i += 4)
		dwqp_mask_writel(PKT_ACP_CONTENTS1 + i,
			PKT_CONTENTS_DATA_ALL_MASK, *((unsigned int *)&buff[PB0_OFFSET + i]));
}

void dwqp_fc_acp_config(unsigned char type, const unsigned char *fields, unsigned char length)
{
	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_ACP);

	_dwqp_fc_acp_packet(type, fields, length);

	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_ACP, AUTO);
}

/*
 * Configure the ISRC 2 Packet
 * @param codes
 * @param length
 * @param baseAddr block base address
 */
static void _dwqp_fc_isrc2_packet(const unsigned char *codes, unsigned char length)
{
	unsigned char buff[32] = {0};	// 8 registers of 32bits
	unsigned char i, *ptr;

	buff[0] = 0x6;
	buff[1] = 0;
	buff[2] = 0;

	// PB0++
	ptr = &buff[PB0_OFFSET];
	if (codes && length)
		memcpy(ptr, codes, length);

	dwqp_writel(PKT_ISRC2_CONTENTS0, *((unsigned int *)&buff[0]));
	for (i = 0; i <= (PKT_ISRC2_CONTENTS7 - PKT_ISRC2_CONTENTS1); i += 4)
		dwqp_mask_writel(PKT_ISRC2_CONTENTS1 + i,
			PKT_CONTENTS_DATA_ALL_MASK, *((unsigned int *)&buff[PB0_OFFSET + i]));
}

/*
 * Configure the ISRC 1 Packet
 * @param status
 * 001 - Starting Position
 * 010 - Intermediate Position
 * 100 - Ending Position
 * @param validity: 1 if valid
 * @param isContinued 1 when a subsequent ISRC2 Packet is transmitted
 * @param codes
 * @param length
 * @param baseAddr block base address
 */
static void _dwqp_fc_isrc1_packet(unsigned char status, unsigned char validity,
		     unsigned char isContinued, const unsigned char *codes, unsigned char length)
{
	unsigned char buff[32] = {0};	// 8 registers of 32bits
	unsigned char i, *ptr;

	buff[0] = 0x5;
	buff[1] = status & 0x7;
	buff[1] |= (validity & 0x1) << 6;
	buff[1] |= (isContinued & 0x1) << 7;
	buff[2] = 0;

	// PB0++
	ptr = &buff[PB0_OFFSET];
	if (codes && length)
		memcpy(ptr, codes, length);

	dwqp_writel(PKT_ISRC1_CONTENTS0, *((unsigned int *)&buff[0]));
	for (i = 0; i <= (PKT_ISRC1_CONTENTS7 - PKT_ISRC1_CONTENTS1); i += 4)
		dwqp_mask_writel(PKT_ISRC1_CONTENTS1 + i,
			PKT_CONTENTS_DATA_ALL_MASK, *((unsigned int *)&buff[PB0_OFFSET + i]));
}

void dwqp_fc_isrc_config(unsigned char initStatus, const unsigned char *codes, unsigned char length)
{
	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_ISRC1);
	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_ISRC2);

	if (length > ISRC_PACKET_SIZE) {
		_dwqp_fc_isrc2_packet(codes + ISRC_PACKET_SIZE, length - ISRC_PACKET_SIZE);
		_dwqp_fc_isrc1_packet(initStatus, 1, 1, codes, ISRC_PACKET_SIZE);
		_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_ISRC2, AUTO);
	} else {
		_dwqp_fc_isrc2_packet(NULL, 0);	// Clear ISRC2 packets
		_dwqp_fc_isrc1_packet(initStatus, 1, 0, codes, length);
	}

	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_ISRC1, AUTO);
}

static unsigned char _dwqp_fc_gamut_get_seq(void)
{
	unsigned int val = dwqp_mask_readl(PKT_GMD_CONTENTS0, PKT_CONTENTS0_HB2_MASK);
	return (unsigned char)(val & 0xF);
}

static void _dwqp_fc_gamut_packet(const unsigned char *gbdContent, unsigned char length)
{
	unsigned char buff[32] = {0};	// 8 registers of 32bits
	unsigned char i, affected_seq, *ptr;

	affected_seq = (_dwqp_fc_gamut_get_seq() + 1) & 0xF;

	buff[0] = 0xA;
	// Profile P0
	buff[1] = affected_seq | 1 << 7;
	buff[2] = 0;

	// PB0++
	ptr = &buff[PB0_OFFSET];
	if (gbdContent && length)
		memcpy(ptr, gbdContent, length);

	dwqp_writel(PKT_GMD_CONTENTS0, *((unsigned int *)&buff[0]));
	for (i = 0; i <= (PKT_GMD_CONTENTS7 - PKT_GMD_CONTENTS1); i += 4)
		dwqp_mask_writel(PKT_GMD_CONTENTS1 + i,
			PKT_CONTENTS_DATA_ALL_MASK, *((unsigned int *)&buff[PB0_OFFSET + i]));
}

static void _dwqp_fc_gamut_config(struct dwqp_video_s *video)
{
	unsigned char gamut_metadata[28] = {0};
	int gdb_color_space = 0;

	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_GMD);

	if (video->mColorimetry != eDWQP_CM_EXT)
		return;

	if (video->mExtColorimetry == eDWQP_CM_EXT_XV_YCC601)
		gdb_color_space = 1;
	else if (video->mExtColorimetry == eDWQP_CM_EXT_XV_YCC709)
		gdb_color_space = 2;
	else if (video->mExtColorimetry == eDWQP_CM_EXT_S_YCC601)
		gdb_color_space = 3;
	else if (video->mExtColorimetry == eDWQP_CM_EXT_ADOBE_YCC601)
		gdb_color_space = 3;
	else if (video->mExtColorimetry == eDWQP_CM_EXT_ADOBE_RGB)
		gdb_color_space = 3;

	if (video->mColorimetryDataBlock == true) {
		gamut_metadata[0] = (1 << 7) | gdb_color_space;
		_dwqp_fc_gamut_packet(gamut_metadata, (sizeof(gamut_metadata) / sizeof(unsigned char)));
	}

	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_GMD, AUTO);
}

static void _dwqp_fc_spd_packer(void)
{
	unsigned char buff[32] = {0};	// 8 registers of 32bits
	unsigned char i, *ptr;

	buff[0] = 0x83;
	buff[1] = 1;
	buff[2] = 25;

	// PB1 - PB8
	ptr = &buff[PB1_OFFSET];
	memcpy(ptr, "SYNOPSYS", 8);

	// PB9 - PB24
	ptr = &buff[PB9_OFFSET];

	dwqp_mc_get_core_id(ptr);
	*ptr = '-';
	ptr++;

	dwqp_mc_get_ver_type(ptr);
	*ptr = '-';
	ptr++;

	dwqp_mc_get_ver_num(ptr);

	// PB25
	buff[PB25_OFFSET] = 0x9;

	// PB0
	buff[CHECKSUM_OFFSET] = _dwqp_fc_get_checksum(buff);

	dwqp_writel(PKT_SPDI_CONTENTS0, *((unsigned int *)&buff[0]));
	for (i = 0; i <= (PKT_SPDI_CONTENTS7 - PKT_SPDI_CONTENTS1); i += 4)
		dwqp_mask_writel(PKT_SPDI_CONTENTS1 + i,
			PKT_CONTENTS_DATA_ALL_MASK, *((unsigned int *)&buff[PB0_OFFSET + i]));
}

static void _dwqp_fc_spd_config(void)
{
	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_SPDI);

	_dwqp_fc_spd_packer();

	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_SPDI, AUTO);
}

static void _dwqp_fc_avi_packet(void)
{
	struct dwqp_video_s *video = dwqp_get_video();
	unsigned char buff[32] = {0};	// 8 registers of 32bits
	struct shdmi_dtd_s *dtd = &video->mDisplayMode.dtd;
	unsigned char avi_version, len, pic = 0, i, *ptr;

	if ((video->mColorimetry == eDWQP_CM_EXT) &&
			(video->mExtColorimetry == eDWQP_CM_EXT_ADDITIONAL)) {
		avi_version = 0x4;
		len = 14;
	} else if (dtd->mCode >= 128) {
		avi_version = 0x3;
		len = 13;
	} else {
		avi_version = 0x2;
		len = 13;
	}

	buff[0] = 0x82;
	buff[1] = avi_version;
	buff[2] = len;

	// PB1
	ptr = &buff[PB1_OFFSET];
	*ptr = video->mScanInfo & 0x03;
	if ((video->mEndTopBar != (u16)-1) || (video->mStartBottomBar != (u16)-1))
		*ptr |= 1 << 2;
	if ((video->mEndLeftBar != (u16)-1) || (video->mStartRightBar != (u16)-1))
		*ptr |= 1 << 3;
	if (video->mActiveFormatAspectRatio) {
		pic = (dtd->mHImageSize * 10) % dtd->mVImageSize;
		*ptr |= 1 << 4;
	}
	*ptr |= (video->mEncoding & 0x7) << 5;

	// PB2
	ptr++;
	*ptr = video->mActiveFormatAspectRatio & 0xF;
	if (pic)
		*ptr |= ((pic > 5) ? 2 : 1) << 4;
	*ptr |= (video->mColorimetry & 0x3) << 6;

	// PB3
	ptr++;
	*ptr = video->mNonUniformScaling & 0x3;
	*ptr |= (video->mRgbQuantizationRange & 0x3) << 2;
	*ptr |= (video->mExtColorimetry & 0x7) << 4;
	if (video->mItContent)
		*ptr |= 1 << 7;

	// PB4
	ptr++;
	if (video->mHdmiVideoFormat == eDWQP_VIDEO_FMT_3D) {
		*ptr = (dtd->mCode - SHDMI_VIC_SPEC_MAX);
		hdmi_inf("dwqp fc restore 3d vic code to %d when set avi packet.\n", *ptr);
	} else {
		/* check if non-standard */
		if (dtd->mCode > SHDMI_VIC_NON_STANDARD_MIN) {
			*ptr = 0;
			hdmi_inf("dwqp fc unset non-standard vic %d into avi infoframe!\n", dtd->mCode);
		} else {
			*ptr = dtd->mCode;
			hdmi_inf("dwqp fc set vic %d into avi infoframe\n", dtd->mCode);
		}
	}

	// PB5
	ptr++;
	*ptr = (((video->mPixelRepetitionInput + 1) * (video->mPixelRepetitionOutput + 1) - 1) & 0xF);
	*ptr |= (video->mItContent & 0x3) << 4;
	// TODO: ADD YCC QUANTIZATION RANGE
	//*ptr |= ( & 0x3) << 6;

	// PB6 and PB7
	ptr++;
	*ptr = video->mEndTopBar;

	// PB8 and PB9
	ptr += 2;
	*ptr = video->mStartBottomBar;

	// PB10 and PB11
	ptr += 2;
	*ptr = video->mEndLeftBar;

	// PB12 and PB13
	ptr += 2;
	*ptr = video->mStartRightBar;

	// PB0
	buff[CHECKSUM_OFFSET] = _dwqp_fc_get_checksum(buff);

	dwqp_mask_writel(PKT_AVI_CONTENTS0, PKT_AVI_CONTENTS0_HB1_MASK, buff[1]);
	dwqp_mask_writel(PKT_AVI_CONTENTS0, PKT_AVI_CONTENTS0_HB2_MASK, buff[2]);

	for (i = 0; i <= (PKT_AVI_CONTENTS7 - PKT_AVI_CONTENTS1); i += 4)
		dwqp_mask_writel(PKT_AVI_CONTENTS1 + i,
			PKT_CONTENTS_DATA_ALL_MASK, *((unsigned int *)&buff[PB0_OFFSET + i]));
}

static void _dwqp_fc_avi_config(void)
{
	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_AVI);

	_dwqp_fc_avi_packet();

	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_AVI, AUTO);
	dwqp_mask_writel(PKTSCHED_PKT_CONFIG1,
		PKTSCHED_PKT_CONFIG1_AVI_FIELDRATE_MASK, 0x1);
}

static bool _dwqp_fc_check_video_fmt(struct dwqp_video_s *video)
{
	if ((video->mHdmiVideoFormat < eDWQP_VIDEO_FMT_NONE) ||
			(video->mHdmiVideoFormat >= eSHDMI_VIDEO_FMT_MAX))
		return false;
	return true;
}

static bool _dwqp_fc_check_3d_valid(struct dwqp_video_s *video)
{
	return video->m3dStructure == eDWQP_3DFMT_FRAME_PACKING  ||
			video->m3dStructure == eDWQP_3DFMT_LDEPTH_GDEPTH ||
			video->m3dStructure == eDWQP_3DFMT_SBS_HALF;
}

/*
 * Configure the Vendor Specific Infoframe to be carried out
 * @param info array
 * @param length of the array
 */
static void _dwqp_fc_vsi_packet(unsigned int ieee_code, unsigned char *payload, unsigned char length)
{
	unsigned char buff[32] = {0};	// 8 registers of 32bits
	unsigned char i, *ptr;

	buff[0] = 0x81;
	buff[1] = 0x01;
	buff[2] = (4 + length);	// Checksum + IEEE Identifier + length

	// PB1, PB2 and PB3
	ptr = &buff[PB1_OFFSET];
	*((uint32_t *)ptr) = (uint32_t)ieee_code;

	// PB4++
	ptr += 3;
	if (payload && length)
		memcpy(ptr, payload, length);

	// PB0
	buff[CHECKSUM_OFFSET] = _dwqp_fc_get_checksum(buff);

	dwqp_mask_writel(PKT_VSI_CONTENTS0,
		BIT_PKT_VSI_HEADER_HB1, buff[1]);
	dwqp_mask_writel(PKT_VSI_CONTENTS0,
		BIT_PKT_VSI_HEADER_HB2, buff[2]);

	for (i = 0; i <= (PKT_VSI_CONTENTS7 - PKT_VSI_CONTENTS1); i += 4)
		dwqp_mask_writel(PKT_VSI_CONTENTS1 + i,
			PKT_CONTENTS_DATA_ALL_MASK, *((unsigned int *)&buff[CHECKSUM_OFFSET + i]));
}

static void _dwqp_fc_vsi_config(void)
{
	struct dwqp_video_s *video = dwqp_get_video();
	unsigned char pb4_6[3] = {0}; //PB4-PB6
	u32 ieee_code = HDMI_IEEE_OUI;
	struct shdmi_sink_s *sink = dwqp_get_sink_cap();

	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_VSI);

	if (!_dwqp_fc_check_video_fmt(video)) {
		hdmi_inf("dwqp fc not config vsif when video format(%d) invalid!\n", video->mHdmiVideoFormat);
		return;
	}

	if ((video->mHdmiVideoFormat == eDWQP_VIDEO_FMT_3D) &&
			_dwqp_fc_check_3d_valid(video)) {
		pb4_6[0] = video->mHdmiVideoFormat << 5;
		pb4_6[1] = video->m3dStructure << 4;
		pb4_6[2] = video->m3dExtData;
		goto vsif_send;
	}

	if (video->mHdmiVideoFormat == eDWQP_VIDEO_FMT_EXT) {
		pb4_6[0] = video->mHdmiVideoFormat << 5;
		pb4_6[1] = video->mHdmi_code;
		pb4_6[2] = 0x0;
		goto vsif_send;
	}

	if (video->mHdmiVideoFormat == eDWQP_VIDEO_FMT_NONE) {
		if (sink->sink_ver == 1) {
			pb4_6[0] = 0x1;
			pb4_6[1] = 0x0;
			pb4_6[2] = 0x0;
			ieee_code = HDMI_FORUM_IEEE_OUI;
			goto vsif_send;
		}
	}

	/* other default send hdmi14 vsif */

vsif_send:
	_dwqp_fc_vsi_packet(ieee_code, pb4_6, sizeof(pb4_6));
	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_VSI, AUTO);
}

static void _dwqp_fc_vtem_config(void)
{
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	u8 buff[32] = {0};
	int i = 0;

	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_VTEM);

	if (!ctrl->vtem.vrr_en && (ctrl->vtem.fva_factor <= 1))
		return;

	buff[eDWQP_VTEM_HB0] = 0x7F; /* HB0 */
	buff[eDWQP_VTEM_HB1] = 0xC0; /* HB1 */
	buff[eDWQP_VTEM_HB2] = 0x00; /* HB2 */

	/* PB0 */
	buff[eDWQP_VTEM_PB0] = 0x0;
	buff[eDWQP_VTEM_PB0] |= (u8)eDWQP_PB0_MASK_NEW;
	buff[eDWQP_VTEM_PB0] |= (u8)eDWQP_PB0_MASK_VFR;
	if (ctrl->vtem.vrr_type == eDWQP_VRR_QMS)
		buff[eDWQP_VTEM_PB0] |= (u8)eDWQP_PB0_MASK_SYNC;

	/* PB6 */
	buff[eDWQP_VTEM_PB6] = 0x04;

	/* PB7 -> MD0 */
	buff[eDWQP_VTEM_PB7] = 0x00;
	if (ctrl->vtem.fva_factor > 0)
		buff[eDWQP_VTEM_PB7] |= (ctrl->vtem.fva_factor - 1) << 4;

	if (ctrl->vtem.vrr_en) {
		if (ctrl->vtem.vrr_type == eDWQP_VRR_QMS)
			buff[eDWQP_VTEM_PB7] |= eDWQP_PB7_MASK_VRR_QMS;
		else
			buff[eDWQP_VTEM_PB7] |= eDWQP_PB7_MASK_VRR_EN;
	}

	/* PB8 -> MD1 */
	if (ctrl->vtem.vrr_en)
		buff[eDWQP_VTEM_PB8] = 0x00; /* TODO, Add Base VFRONT */

	/* PB9 -> MD2 */
	buff[eDWQP_VTEM_PB9] = 0x00; /* TODO, Add BRR And TFR */
	/* PB10 -> MD3 */
	buff[eDWQP_VTEM_PB10] = 0x00; /* TODO, Add BRR */

	for (i = 0; i < 32; i += 4) {
		if (ctrl->vtem.vrr_type == eDWQP_VRR_QMS && (i == 28))
			break;
		hdmi_inf("dwqp fc vtem set data[%d] = 0x%08x\n", (i / 4), *((u32 *)&buff[i]));
		dwqp_writel((PKT_EMP_VTEM_CONTENTS0 + i), *((u32 *)&buff[i]));
	}
	/**
	 * @desc: mask arw write register
	 * dwqp_writel(PKT_EMP_VTEM_CONTENTS0, 0x0000C000);
	 * dwqp_writel(PKT_EMP_VTEM_CONTENTS1, 0x00000084);
	 * dwqp_writel(PKT_EMP_VTEM_CONTENTS2, 0x17040000);
	 */

	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_VTEM, AUTO);
}

static int _dwqp_fc_drm_config(void)
{
	struct dwqp_packet_s *packet = dwqp_get_packet();
	struct hdmi_drm_infoframe *frame = &packet->drm.frame;
	u8 buffer[30];
	int i = 0, ret = 0;
	u32 val = 0;

	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_DRMI);

	memset(buffer, 0x0, sizeof(buffer));

	ret = hdmi_drm_infoframe_check(frame);
	if (ret < 0) {
		hdmi_trace("dwqp fc check not set drm frame\n");
		return 0;
	}

	if (frame->eotf == HDMI_EOTF_TRADITIONAL_GAMMA_SDR)
		return 0;

	ret = hdmi_drm_infoframe_pack(frame, buffer, sizeof(buffer));
	if (ret < 0) {
		hdmi_err("dwqp fc pack frame to buffer failed!\n");
		return -1;
	}

	val = (frame->version << 8) | (frame->length << 16);
	dwqp_writel(PKT_DRMI_CONTENTS0, val);

	for (i = 0; i < frame->length; i++) {
		if ((i % 4) == 0)
			val = buffer[3 + i]; /* buffer[4] start PB0 */
		val |= buffer[3 + i] << ((i % 4) * 8);
		if ((i % 4) == 3 || (i == (frame->length)))
			dwqp_writel(PKT_DRMI_CONTENTS1 + ((i / 4) * 4), val);
	}

	dwqp_mask_writel(PKTSCHED_PKT_CONFIG1, PKTSCHED_PKT_CONFIG1_DRMI_FIELDRATE_MASK, 0x0);
	mdelay(50);
	_dwqp_fc_send_start_by_type(eDWQP_FC_TYPE_DRMI, AUTO);

	hdmi_inf("dwqp fc config drm packet done\n");
	return 0;
}

void dwqp_fc_config(void)
{
	struct dwqp_video_s *video = dwqp_get_video();

	/* packet vsif infoframe */
	_dwqp_fc_vsi_config();

	/* config gcp avmute */
	dwqp_fc_set_avmute(SHDMI_ENABLE);

	dwqp_mask_writel(PKTSCHED_PKT_EN, PKTSCHED_PKT_EN_GCP_MASK, 0x1);

	/* config avi infoframe */
	_dwqp_fc_avi_config();

	/* config spd infoframe */
	_dwqp_fc_spd_config();

	/* config gamut infoframe */
	_dwqp_fc_gamut_config(video);

	_dwqp_fc_vtem_config();

	_dwqp_fc_drm_config();

	hdmi_inf("dwqp fc config done\n\n");
}

void dwqp_fc_send_stop(void)
{
	dwqp_mask_writel(PKTSCHED_PKT_EN, PKTSCHED_PKT_EN_ALL_MASK, 0x0);
	dwqp_mask_writel(PKTSCHED_PKT_CONFIG2, PKTSCHED_PKT_CONFIG2_GHDMI1_RATE_MASK, 0);
	dwqp_mask_writel(PKTSCHED_PKT_CONFIG2, PKTSCHED_PKT_CONFIG2_GHDMI2_RATE_MASK, 0);
}

void dwqp_fc_audio_stop(void)
{
	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_ISRC1);
	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_ISRC2);

	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_ACP);

	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_AMD);

	_dwqp_fc_send_stop_by_type(eDWQP_FC_TYPE_AUDI);

	dwqp_fc_aud_packet_unsend();
}

void dwqp_fc_set_avmute(unsigned char enable)
{
	dwqp_mask_writel(PKTSCHED_PKT_CONTROL0,
		PKTSCHED_PKT_CONTROL0_GCP_SET_AVMUTE_MASK, (enable) ? 1 : 0);
	dwqp_mask_writel(PKTSCHED_PKT_CONTROL0,
		PKTSCHED_PKT_CONTROL0_GCP_CLEAR_AVMUTE_MASK, (enable) ? 0 : 1);
}

unsigned int dwqp_fc_get_avmute(void)
{
	return dwqp_mask_readl(PKTSCHED_PKT_STATUS1,
				PKTSCHED_PKT_STATUS1_GCP_AVMUTE_SENT_STS_MASK);
}

int dwqp_fc_polling(void)
{
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	u32 value = 0;

	value = dwqp_irq_state_read(eDWQP_AVP_INT2);
	dwqp_irq_clear_all(eDWQP_AVP_INT2, value);

	if (value & AVP_INT2_GHDMI2_SENT_MASK)
		ctrl->fc_cnt.ghdmi2++;
	if (value & AVP_INT2_GHDMI1_SENT_MASK)
		ctrl->fc_cnt.ghdmi1++;
	if (value & AVP_INT2_DRMI_SENT_MASK)
		ctrl->fc_cnt.drmi++;
	if (value & AVP_INT2_NVI_SENT_MASK)
		ctrl->fc_cnt.nvi++;
	if (value & AVP_INT2_AUDI_SENT_MASK)
		ctrl->fc_cnt.audi++;
	if (value & AVP_INT2_SPDI_SENT_MASK)
		ctrl->fc_cnt.spdi++;
	if (value & AVP_INT2_AVI_SENT_MASK)
		ctrl->fc_cnt.avi++;
	if (value & AVP_INT2_VSI_SENT_MASK)
		ctrl->fc_cnt.vsi++;
	if (value & AVP_INT2_EMP_SENT_MASK)
		ctrl->fc_cnt.emp++;
	if (value & AVP_INT2_AMD_SENT_MASK)
		ctrl->fc_cnt.amd++;
	if (value & AVP_INT2_GMD_SENT_MASK)
		ctrl->fc_cnt.gmd++;
	if (value & AVP_INT2_ISRC2_SENT_MASK)
		ctrl->fc_cnt.isrc2++;
	if (value & AVP_INT2_ISRC1_SENT_MASK)
		ctrl->fc_cnt.isrc1++;
	if (value & AVP_INT2_ACP_SENT_MASK)
		ctrl->fc_cnt.acp++;
	if (value & AVP_INT2_GCP_SENT_MASK)
		ctrl->fc_cnt.gcp++;
	if (value & AVP_INT2_AUDS_SENT_MASK)
		ctrl->fc_cnt.auds++;
	if (value & AVP_INT2_ACR_SENT_MASK)
		ctrl->fc_cnt.acr++;

	return 0;
}

int dwqp_fc_drm_set_frame(struct hdmi_drm_infoframe *frame)
{
	struct dwqp_packet_s *packet = dwqp_get_packet();

	if (IS_ERR_OR_NULL(frame)) {
		shdmi_err(frame);
		return -1;
	}

	memcpy(&packet->drm.frame, frame, sizeof(struct hdmi_drm_infoframe));
	return 0;
}

ssize_t dwqp_fc_dump(char *buf)
{
	ssize_t n = 0;
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();

	if (dwqp_readl(PKTSCHED_PKT_EN) == 0)
		return n;

	n += sprintf(buf + n, "\n[dwqp fc]\n");
	n += sprintf(buf + n, "|  name |  AUDI |  ACP  |  AUDS |  ACR  |  VSI  |  SPD  |  AVI  |  GCP  |  EMP  |\n");
	n += sprintf(buf + n, "|-------+-------+-------+-------+-------+-------+-------+-------+-------+-------|\n");
	n += sprintf(buf + n, "| count | %-5d | %-5d | %-5d | %-5d | %-5d | %-5d | %-5d | %-5d | %-5d |\n",
		ctrl->fc_cnt.audi, ctrl->fc_cnt.acp, ctrl->fc_cnt.auds, ctrl->fc_cnt.acr,
		ctrl->fc_cnt.vsi, ctrl->fc_cnt.spdi, ctrl->fc_cnt.avi, ctrl->fc_cnt.gcp,
		ctrl->fc_cnt.emp);
	return n;
}
