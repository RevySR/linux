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
#include "sunxi_hdmirx_define.h"
#include "sunxi_hdmirx_core_portctx.h"
#include "sunxi_hdmirx_core_packet.h"
#include "../hardware/sunxi_hdmirx_hw.h"

// calculate CEA861 checksum and compare against DataByte[0]. Data size in HeaderByte[2]
// over all packet header + payload sum should be 0.
// 0 is correct
bool packet_core_check_infoframe_checksum(const ThdmiRxPacket *pPacket)
{
	unsigned int i, checksum = 0;

	for (i = 0; i < 3; i++) {
		checksum += pPacket->HeaderByte[i];
	}
	for (i = 0; i <= (unsigned int)(pPacket->HeaderByte[2] & 0x1F); i++) {
		checksum += pPacket->PacketByte[i];
	}
	return ((checksum & 0xFF) == 0) ? true : false;
}

bool packet_core_parse_avi(const ThdmiRxPacket *pPacket, ThdmiRxAVIInfoFrame *pAVIInfoFrame)
{
	u32 Type, Version, Length, S, R, Y, A, M, C, Q, EC, VIC, PR, CN, YQ, Range, Top, Bottom, Left, Right;
	bool B0, B1, SC0, SC1, ITC;

	CHECK_POINTER(pPacket, false);
	CHECK_POINTER(pAVIInfoFrame, false);

	// Parse header
	Type = pPacket->HeaderByte[0];

	if ((eHdmiRxPacketType)Type != ThdmiRxPacketType_AVI) {
		hdmirx_err("Not an AVIInfoFrame!\n");
		return false;
	}

	Version = pPacket->HeaderByte[1];
	Length = pPacket->HeaderByte[2] & 0x1F;

	if (Length < 13) {
		hdmirx_err("AVIInfoFrame Length is Wrong!\n");
		return false;
	}

	// Parse fields
	Y = (pPacket->PacketByte[1] >> 5) & 0x07;
	A = (pPacket->PacketByte[1] & 0x10) ? true : false;
	R = (pPacket->PacketByte[2] & 0x0F);
	B0 = (pPacket->PacketByte[1] & 0x04) ? true : false;
	B1 = (pPacket->PacketByte[1] & 0x08) ? true : false;
	S = pPacket->PacketByte[1] & 0x03;
	C = (pPacket->PacketByte[2] >> 6) & 0x03;
	M = (pPacket->PacketByte[2] >> 4) & 0x03;
	SC0 = (pPacket->PacketByte[3] & 0x01) ? true : false;
	SC1 = (pPacket->PacketByte[3] & 0x02) ? true : false;

	if (Version >= 2) {
		Q = (pPacket->PacketByte[3] >> 2) & 0x03;
		EC = (pPacket->PacketByte[3] >> 4) & 0x07;
		ITC = (pPacket->PacketByte[3] & 0x80) ? true : false;
		VIC = pPacket->PacketByte[4] & 0xFF;
		PR = pPacket->PacketByte[5] & 0x0F;
		CN = (pPacket->PacketByte[5] >> 4) & 0x03;
		YQ = (pPacket->PacketByte[5] >> 6) & 0x03;
	} else {
		Q = 0;
		EC = 0;
		ITC = 0;
		VIC = 0;
		PR = 0;
		CN = 0;
		YQ = 0;
	}

	Top = (pPacket->PacketByte[7] << 8) | pPacket->PacketByte[6];
	Bottom = (pPacket->PacketByte[9] << 8) | pPacket->PacketByte[8];
	Left = (pPacket->PacketByte[11] << 8) | pPacket->PacketByte[10];
	Right = (pPacket->PacketByte[13] << 8) | pPacket->PacketByte[12];

	// Debug info
	pack_info("	  +-----------------------------------------------+");
	pack_info("	| 2016 AVI Info Frame, Type 0x%02X Version 0x%02X Len %2u |", Type, Version, Length);
	pack_info("	  +-----+-----+-----+-----+-----+-----+-----+-----+\n");
	pack_info("	 |	 Y=%d (%s) Q=%x\n", Y,
		(Y == 0) ? " RGB " : (Y == 1) ? "4:2:2" : (Y == 2) ? "4:4:4" : (Y == 3) ? "4:2:0"
																					: (Y == 6) ? " IDO "
																							:  // Further defined by interface organisation
																						"invld",
		Q);
	pack_info("	  +-----+-----+-----+-----+-----+-----+-----+-----+\n");

	// Convert fields to Sigma Designs types
	if (pAVIInfoFrame != NULL) {
		memset(pAVIInfoFrame, 0, sizeof(ThdmiRxAVIInfoFrame));
		pAVIInfoFrame->Version = Version;
		pAVIInfoFrame->VIC = VIC;
		pAVIInfoFrame->PixelRepetition = PR;
		pAVIInfoFrame->AFDStyle = (pPacket->PacketByte[2] & 0x0F);

		switch (M) {
		case 1:
			pAVIInfoFrame->AspectCode = kVideoAspectCode_4_3;
			break;
		case 2:
			pAVIInfoFrame->AspectCode = kVideoAspectCode_16_9;
			break;
		default:
			pAVIInfoFrame->AspectCode = kVideoAspectCode_4_3;
			break;
		}

		// Color Space
		pAVIInfoFrame->ColorSpace.Model = hdmiRx_ColorFmt_RESERVED;
		pAVIInfoFrame->ColorSpace.Range = hdmiRx_RESERVED;
		pAVIInfoFrame->ColorSpace.ColorMatrix = hdmiRx_ColorMatrix_NotIndicated;

		switch (C) {
		case 1:
			pAVIInfoFrame->ColorSpace.ColorMatrix = hdmiRx_ColorMatrix_BT601;
			break;
		case 2:
			pAVIInfoFrame->ColorSpace.ColorMatrix = hdmiRx_ColorMatrix_BT709;
			break;
		case 3:
			switch (EC) {
			case 1:
				pAVIInfoFrame->ColorSpace.ColorMatrix = hdmiRx_ColorMatrix_BT709;
				break;
			case 0:
			case 2:
			case 3:
				pAVIInfoFrame->ColorSpace.ColorMatrix = hdmiRx_ColorMatrix_BT601;
				break;
			case 5:
				pAVIInfoFrame->ColorSpace.ColorMatrix = hdmiRx_ColorMatrix_BT2020_C;
				break;
			case 6:
				pAVIInfoFrame->ColorSpace.ColorMatrix = hdmiRx_ColorMatrix_BT2020_NC;
				break;
			default:
				break;
			}
		default:
			break;
		}
		pack_info("AVI Packet: C=0x%x EC=0x%x\n", C, EC);

		// check RGB/YUV Q range
		if (Y == 0) {  // RGB
			Range = Q;
		} else {  // YUV
			Range = YQ + 1;
		}

		switch (Range) {
		case 0:
			pAVIInfoFrame->ColorSpace.Range = hdmiRx_Depends_On_Video_Format;
			break;
		case 1:
			pAVIInfoFrame->ColorSpace.Range = hdmiRx_LIMITED_RANGE;
			break;
		case 2:
			pAVIInfoFrame->ColorSpace.Range = hdmiRx_FULL_RANGE;
			break;
		default:
			pAVIInfoFrame->ColorSpace.Range = hdmiRx_RESERVED;
			break;
		}
		switch (Y) {
		case 0:
			pAVIInfoFrame->ColorSpace.Model = hdmiRx_ColorFmt_RGB;
			break;
		case 3:
			pAVIInfoFrame->ColorSpace.Model = hdmiRx_ColorFmt_YUV420;
			break;
		case 1:
			pAVIInfoFrame->ColorSpace.Model = hdmiRx_ColorFmt_YUV422;
			break;
		case 2:
			pAVIInfoFrame->ColorSpace.Model = hdmiRx_ColorFmt_YUV444;
			break;
		}

		pAVIInfoFrame->ITContent = ITC;
		pAVIInfoFrame->ITContentType = (eHdmiRxITContentType)CN;
	}

	return packet_core_check_infoframe_checksum(pPacket);
}

bool packet_core_avi_handle(ThdmiRxPacketContext *pPacket)
{
	u8 index = 0;
	bool ret = false;
	index = PACKET_TYPE_TO_INDEX(ThdmiRxPacketType_AVI);
	pack_info("index = %d\n", index);
	ret = hdmirx_hw_packet_read(ThdmiRxPacketType_AVI, &pPacket->packet[index]);
	if (ret) {
		ThdmiRxAVIInfoFrame CurAVIInfoFrame;
		if (packet_core_parse_avi(&pPacket->packet[index], &CurAVIInfoFrame)) {
			if (memcmp(&CurAVIInfoFrame, &pPacket->tAVIInfoFrame, sizeof(ThdmiRxAVIInfoFrame)) != 0) {
				pPacket->tAVIInfoFrame = CurAVIInfoFrame;  // no equal, assign new value
			}
		} else
		ret = false;
	}

	return ret;
}

bool packet_core_get_pixelrepetition(ThdmiRxPacketContext *pCtx)
{
	if (pCtx->tAVIInfoFrame.PixelRepetition) {
		return true;
	}
	return false;
}

u16 packet_core_get_colorformat(ThdmiRxPacketContext *pCtx, u16 CurVideoMode)
{
	u16 fmt = HDMI_IN_RGB444;

	switch (pCtx->tAVIInfoFrame.ColorSpace.Model) {
	case hdmiRx_ColorFmt_YUV422:
		fmt = HDMI_IN_YUV422;
		break;
	case hdmiRx_ColorFmt_YUV444:
		fmt = HDMI_IN_YUV444;
		break;
	case hdmiRx_ColorFmt_YUV420:
		fmt = HDMI_IN_YUV420;
		break;
	case hdmiRx_ColorFmt_RGB:
	default:
		if ((VideoMode_e)CurVideoMode != VIDEO_MODE_DVI) {
			fmt = HDMI_IN_RGB444;
		} else {
			fmt = DVI_IN_RGB444;
		}
		break;
	}
	return fmt;
}

bool packet_core_get_hdr10_Plus_status(struct HDMIRx_PacketContext PacketCtx)
{
	return PacketCtx.ctx.tHDR10PlusFrame.bValid;
}

bool packet_core_get_hdr_infoframe(u32 base, u8 *pHdrInfo)
{
	ThdmiRxPacket packet;
	ThdmiRxHDRInfoFrame HDRFrame;

	if (true == hdmirx_hw_packet_readgen1(ThdmiRxPacketType_HDR, &packet)) {
		if (packet_core_parse_hdr(&packet, &HDRFrame)) {
			if (pHdrInfo) {
				memcpy(pHdrInfo, &HDRFrame, HDR_INFOFRAME_LEN);
			}
			return true;
		}
	}
	return false;
}

eHdmiRxEOTF packet_core_get_hdr_eotf(void)
{
	ThdmiRxPacket packet;
	ThdmiRxHDRInfoFrame HDRFrame;

	if (true == hdmirx_hw_packet_readgen1(ThdmiRxPacketType_HDR, &packet)) {
		if (packet_core_parse_hdr(&packet, &HDRFrame)) {
			return (eHdmiRxEOTF)HDRFrame.EOTF;
		}
	}
	return hdmiRx_EOTF_SDR;
}

eHdmiRxColorMatrix packet_core_get_colormatrix(struct HDMIRx_PacketContext PacketCtx)
{
	return PacketCtx.ctx.tAVIInfoFrame.ColorSpace.ColorMatrix;
}

// packet parse
bool packet_core_gcp_hanlde(ThdmiRxPacketContext *pPacket)
{
	// Don't use set_avmute & clear_avmute
	// we could directly read the register
	// Once hw don't provide the register read, we could parse pkt.
	u8 index = 0;
	bool ret = false;
	u32 Type;
	ThdmiRxGCPFrame CurGCPFrame;
	// Check target pointer
	if (pPacket == NULL)
		return false;
	index = PACKET_TYPE_TO_INDEX(ThdmiRxPacketType_GCP);
	ret = hdmirx_hw_packet_read(ThdmiRxPacketType_GCP, &pPacket->packet[index]);
	if (ret) {
		// Parse header
		Type = pPacket->packet[index].HeaderByte[0];
		if ((eHdmiRxPacketType)Type != ThdmiRxPacketType_GCP)
			return false;
		// get gcp info from packet data
		// now not used
		//---------------------------
		if (memcmp(&CurGCPFrame, &pPacket->tGCPFrame, sizeof(ThdmiRxGCPFrame)) != 0) {
			pPacket->tGCPFrame = CurGCPFrame;  // no equal, assign new value
		}
	}

	return ret;
}


bool packet_core_vsi_llc_handle(ThdmiRxPacketContext *pPacket)
{
	u8 index = 0;
	bool ret = false;
	index = PACKET_TYPE_TO_INDEX(ThdmiRxPacketType_VSI);
	ret = hdmirx_hw_packet_readgen2(ThdmiRxPacketType_VSI, &pPacket->packet[index]);
	if (ret) {
		ThdmiRxVSIInfoFrame CurVSIInfoFrame;
		// patch added for HDR10+
		if (true != packet_core_parse_vsi_hdr10_plus(&pPacket->packet[index], &pPacket->tHDR10PlusFrame)) {
			pack_info("%s: Not HDR10 Plus!!\n", __func__);
			pPacket->tHDR10PlusFrame.bValid = false;
			if (packet_core_parse_vsi_llc(&pPacket->packet[index], &CurVSIInfoFrame)) {
				if (memcmp(&CurVSIInfoFrame, &pPacket->tVSIInfoFrame, sizeof(ThdmiRxVSIInfoFrame)) != 0) {
					pPacket->tVSIInfoFrame = CurVSIInfoFrame;  // no equal, assign new value
				}
			}
		}
	}

	return ret;
}

bool packet_core_ai_handle(ThdmiRxPacketContext *pPacket)
{
	u8 index = 0;
	bool ret = false;
	u32 Type;
	// Check target pointer
	if (pPacket == NULL)
		return false;
	index = PACKET_TYPE_TO_INDEX(ThdmiRxPacketType_AI);
	ret = hdmirx_hw_packet_read(ThdmiRxPacketType_AI, &pPacket->packet[index]);
	if (ret) {
		// Parse header
		Type = pPacket->packet[index].HeaderByte[0];
		if ((eHdmiRxPacketType)Type != ThdmiRxPacketType_AI)
			return false;
	}

	return ret;
}

bool packet_core_spdi_handle(ThdmiRxPacketContext *pPacket)
{
	u8 index = 0;
	bool ret = false;
	index = PACKET_TYPE_TO_INDEX(ThdmiRxPacketType_SPDI);
	ret = hdmirx_hw_packet_read(ThdmiRxPacketType_SPDI, &pPacket->packet[index]);
	if (ret) {
		u32 Length = pPacket->packet[index].HeaderByte[2] & 0x1F;
		if (Length == 8) {
			return packet_core_parse_syncspdi(&pPacket->packet[index], &(pPacket->tFreeSyncSPDI));
		} else {
			return packet_core_parse_spdi(&pPacket->packet[index]);
		}
	}

	return ret;
}

bool packet_core_parse_syncspdi(const ThdmiRxPacket *pPacket, ThdmiRxFreeSyncSPDI *pFreeSyncInfo)
{
	u32 Type, Version, Length;
	u32 IEEE_OUI = 0;

	CHECK_POINTER(pPacket, false);
	CHECK_POINTER(pFreeSyncInfo, false);

	// Parse header
	Type = pPacket->HeaderByte[0];
	if ((eHdmiRxPacketType)Type != ThdmiRxPacketType_SPDI) {
		pack_info("%s: Not an SPDInfoFrame!\n", __func__);
		return false;
	}

	// check version
	Version = pPacket->HeaderByte[1];
	if (Version != 1) {
		pack_info("%s: Not an AMD VRR SPDInfoFrame!\n", __func__);
		return false;
	}

	// check length
	Length = pPacket->HeaderByte[2] & 0x1F;
	if (Length != 8) {
		pack_info("%s: Not an AMD VRR SPDInfoFrame!\n", __func__);
		return false;
	}

	// check OUI
	IEEE_OUI = (pPacket->PacketByte[3] << 16) | (pPacket->PacketByte[2] << 8) | pPacket->PacketByte[1];
	if (IEEE_OUI != FREESYNC_IEEE_OUI) {
		pack_info("%s: Not an AMD VRR SPDInfoFrame!\n", __func__);
		return false;
	}

	pFreeSyncInfo->bFreeSyncSupported = pPacket->PacketByte[6] & FREESYNC_SUPPORTED ? true : false;
	pFreeSyncInfo->bFreeSyncActive = pPacket->PacketByte[6] & FREESYNC_ACTIVE ? true : false;
	pFreeSyncInfo->bFreeSyncEnabled = pPacket->PacketByte[6] & FREESYNC_ENABLED ? true : false;

	pFreeSyncInfo->min_freq = pPacket->PacketByte[7];
	pFreeSyncInfo->max_freq = pPacket->PacketByte[8];

	return packet_core_check_infoframe_checksum(pPacket);
}

bool packet_core_parse_spdi(const ThdmiRxPacket *pPacket)
{
	u32 Type, Version, Length, i;
	eHdmiRxSrcDevInfo SourceDeviceInfo;
	u8 Vendor[9], Product[17];
	CHECK_POINTER(pPacket, false);

	// Parse header
	Type = pPacket->HeaderByte[0];

	if ((eHdmiRxPacketType)Type != ThdmiRxPacketType_SPDI) {
		pack_info("%s: Not an SPDInfoFrame!\n", __func__);
		return false;
	}

	Version = pPacket->HeaderByte[1];
	Length = pPacket->HeaderByte[2] & 0x1F;

	if (Length < 25) {
		return false;
	}

	// Parse fields
	for (i = 0; i < 8; i++)
		Vendor[i] = pPacket->PacketByte[i + 1];

	Vendor[8] = '\0';

	for (i = 0; i < 16; i++)
		Product[i] = pPacket->PacketByte[i + 9];

	Product[16] = '\0';
	SourceDeviceInfo = (eHdmiRxSrcDevInfo)pPacket->PacketByte[25];

	// Debug info
	pack_info("%s: +-----------------------------------------------+\n", __func__);
	pack_info("    | SPD Info Frame, Type 0x%02X Version 0x%02X Len %2u |\n", Type, Version, Length);
	pack_info("	 +-----------------------------------------------+\n");
	pack_info("	 | %-8s | %-16s | %-15s |\n", Vendor, Product,
		(SourceDeviceInfo == hdmiRx_SourceDevice_unknown)
			? "unknown"
			: (SourceDeviceInfo == hdmiRx_SourceDevice_DigitalSTB)
					? "Digital STB"
					: (SourceDeviceInfo == hdmiRx_SourceDevice_DVD)
						? "DVD"
						: (SourceDeviceInfo == hdmiRx_SourceDevice_DVHS)
							? "D-VHS"
							: (SourceDeviceInfo == hdmiRx_SourceDevice_HDDVideoRec)
								? "HDD VideoRec"
								: (SourceDeviceInfo == hdmiRx_SourceDevice_DVC)
									? "DVC"
									: (SourceDeviceInfo == hdmiRx_SourceDevice_DSC)
										? "DSC"
										: (SourceDeviceInfo == hdmiRx_SourceDevice_VideoCD)
											? "Video CD"
											: (SourceDeviceInfo == hdmiRx_SourceDevice_Game)
												? "Game"
												: (SourceDeviceInfo == hdmiRx_SourceDevice_PC)
													? "PC"
													: (SourceDeviceInfo == hdmiRx_SourceDevice_BluRay)
														? "Blu-Ray"
														: (SourceDeviceInfo == hdmiRx_SourceDevice_SACD)
															? "SACD"
															: (SourceDeviceInfo == hdmiRx_SourceDevice_HDDVD)
																? "HD-DVD"
																: (SourceDeviceInfo == hdmiRx_SourceDevice_PMP)
																	? "PMP"
																	: "reserved");
	pack_info("	 +-----------------------------------------------+\n");

	return packet_core_check_infoframe_checksum(pPacket);
}

bool packet_core_parse_hdr(const ThdmiRxPacket *pPacket, ThdmiRxHDRInfoFrame *pHDRInfoFrame)
{
	u32 Type, Version, Length;

	CHECK_POINTER(pPacket, false);
	CHECK_POINTER(pHDRInfoFrame, false);

	// Parse header
	Type = pPacket->HeaderByte[0];

	if (Type != (u8)ThdmiRxPacketType_HDR) {
		// log_i("Not an HDRInfoFrame!\n");
		return false;
	}

	Version = pPacket->HeaderByte[1];
	Length = pPacket->HeaderByte[2] & 0x1F;

	if (Length < 26) {
		return false;
	}

	// Convert fields to Sigma Designs types
	memset(pHDRInfoFrame, 0, sizeof(ThdmiRxHDRInfoFrame));
	memcpy(pHDRInfoFrame, &pPacket->PacketByte[1], Length);
	if ((pHDRInfoFrame->EOTF != (u8)hdmiRx_EOTF_SMPTE_ST) && (pHDRInfoFrame->EOTF != (u8)hdmiRx_EOTF_HLG)) {
		return false;
	}

	return packet_core_check_infoframe_checksum(pPacket);
}

bool packet_core_parse_vsi_hdr10_plus(const ThdmiRxPacket *pPacket, ThdmiRx_HDR10PlusInfoFrame *pHdr10PlusInfo)
{
	u8 i = 0;

	// check Type
	if ((eHdmiRxPacketType)pPacket->HeaderByte[0] != ThdmiRxPacketType_VSI) {
		pack_info("pPacket->HeaderByte[0] = 0x%x\n", pPacket->HeaderByte[0]);
		return false;
	}

	// check Sum
	if (!packet_core_check_infoframe_checksum(pPacket)) {
		pack_info("%s: Check sum error!\n", __func__);
		return false;
	}

	// check Version
	if (pPacket->HeaderByte[1] != 1) {
		pack_info("%s: pPacket->HeaderByte[1] = 0x%x!\n", __func__, pPacket->HeaderByte[1]);
		return false;
	}

	// check Length
	if ((u8)(pPacket->HeaderByte[2] & 0x1F) != HDR10_PLUS_VSI_LEN) {
		pack_info("%s: pPacket->HeaderByte[2] = 0x%x!\n", __func__, pPacket->HeaderByte[2]);
		return false;
	}

	// check IEEE
	if (HDR10_PLUS_IEEE_OUI != ((pPacket->PacketByte[3] << 16) | (pPacket->PacketByte[2] << 8) | (pPacket->PacketByte[1]))) {
		pack_info("%s: IEEE = 0x%x\n", __func__, ((pPacket->PacketByte[3] << 16) | (pPacket->PacketByte[2] << 8) | (pPacket->PacketByte[1])));
		return false;
	}

	pHdr10PlusInfo->application_version = (pPacket->PacketByte[4] & (_BIT7_ | _BIT6_)) >> 6;
	pHdr10PlusInfo->targeted_system_display_maximum_luminance = (pPacket->PacketByte[4] & TSDML_MASK) >> 1;
	pHdr10PlusInfo->average_maxrgb = pPacket->PacketByte[5];
	pack_info("%s: pHdr10PlusInfo->application_version = 0x%x\n", __func__, pHdr10PlusInfo->application_version);
	pack_info("%s: pHdr10PlusInfo->targeted_system_display_maximum_luminance = 0x%x\n", __func__, pHdr10PlusInfo->targeted_system_display_maximum_luminance);
	pack_info("%s: pHdr10PlusInfo->average_maxrgb = 0x%x\n", __func__, pHdr10PlusInfo->average_maxrgb);

	for (i = 0; i < DISTRIBUTION_VALUES_CNT; i++) {
		pHdr10PlusInfo->distribution_values[i] = pPacket->PacketByte[6 + i];
		pack_info("%s: pHdr10PlusInfo->distribution_values[%d] = %d\n", __func__, i, pHdr10PlusInfo->distribution_values[i]);
	}

	pHdr10PlusInfo->num_bezier_curve_anchors = (pPacket->PacketByte[15] & NBCA_MASK) >> 4;

	pHdr10PlusInfo->knee_point_x = ((pPacket->PacketByte[15] & KPX_HI_MASK) << 6) | ((pPacket->PacketByte[16] & KPX_LO_MASK) >> 2);

	pHdr10PlusInfo->knee_point_y = ((pPacket->PacketByte[16] & (_BIT1_ | _BIT0_)) << 8) | (pPacket->PacketByte[17]);
	pack_info("%s: pHdr10PlusInfo->num_bezier_curve_anchors = %d\n", __func__, pHdr10PlusInfo->num_bezier_curve_anchors);
	pack_info("%s: pHdr10PlusInfo->knee_point_x = 0x%x\n", __func__, pHdr10PlusInfo->knee_point_x);
	pack_info("%s: pHdr10PlusInfo->knee_point_y = 0x%x\n", __func__, pHdr10PlusInfo->knee_point_y);

	if (pHdr10PlusInfo->num_bezier_curve_anchors > DISTRIBUTION_VALUES_CNT) {
		pHdr10PlusInfo->num_bezier_curve_anchors = DISTRIBUTION_VALUES_CNT;
		pack_info("%s: Warning:invalid num_bezier_curve_anchors(%d)\n", __func__, pHdr10PlusInfo->num_bezier_curve_anchors);
	}

	for (i = 0; i < pHdr10PlusInfo->num_bezier_curve_anchors; i++) {
		pHdr10PlusInfo->bezier_curve_anchors[i] = pPacket->PacketByte[18 + i];
		pack_info("%s: pHdr10PlusInfo->bezier_curve_anchors[%d] = 0x%x\n", __func__, i, pHdr10PlusInfo->bezier_curve_anchors[i]);
	}

	pHdr10PlusInfo->graphics_overlay_flag = (pPacket->PacketByte[27] & _BIT6_) >> 7;
	pHdr10PlusInfo->no_delay_flag = (pPacket->PacketByte[27] & _BIT7_) >> 6;
	pack_info("%s: pHdr10PlusInfo->graphics_overlay_flag = %d\n", __func__, pHdr10PlusInfo->graphics_overlay_flag);
	pack_info("%s: pHdr10PlusInfo->no_delay_flag = %d\n", __func__, pHdr10PlusInfo->no_delay_flag);

	pHdr10PlusInfo->bValid = true;
	return true;
}

bool packet_core_parse_vsi_llc(const ThdmiRxPacket *pPacket, ThdmiRxVSIInfoFrame *pVSIInfoFrame)
{
	u32 n = 0;
	u32 Type, Version, Length, IEEE;
	u32 HDMI_3D_Structure = 0, HDMI_3D_Ext_Data = 0;
	u8 B1, B2, B3;
	u8 Flags;

	CHECK_POINTER(pPacket, false);
	CHECK_POINTER(pVSIInfoFrame, false);
	// Parse header
	Type = pPacket->HeaderByte[0];

	if ((eHdmiRxPacketType)Type != ThdmiRxPacketType_VSI) {
		pack_info("%s: Not an VSI InfoFrame!\n", __func__);
		return false;
	}

	if (!packet_core_check_infoframe_checksum(pPacket)) {
		pack_info("%s: VSI InfoFrame checksum is false!\n", __func__);
		return false;
	}

	Version = pPacket->HeaderByte[1];
	Length = pPacket->HeaderByte[2] & 0x1F;

	if (Length < 4) {
		return false;
	}

	// Parse IEEE ID
	IEEE = 0;
	B1 = pPacket->PacketByte[++n];
	B2 = pPacket->PacketByte[++n];
	B3 = pPacket->PacketByte[++n];
	IEEE = B1 | (B2 << 8) | (B3 << 16);

	if (IEEE != RMEDID_IEEE_OUI_HDMI_DbVisionLowLatency) {
	}

	// Parse fields
	Flags = pPacket->PacketByte[++n];
	if (HDMI_VSI_DOBLY_LOWLATENCY_FORMAT == (Flags & HDMI_VSI_DOBLY_LOWLATENCY_FORMAT_MASK)) {
		pVSIInfoFrame->DbVision_LowLatency = true;
	} else {
		pVSIInfoFrame->DbVision_LowLatency = false;
	}

	pVSIInfoFrame->HDMI_Video_Format = (Flags >> 5) & 0x7;

	switch (pVSIInfoFrame->HDMI_Video_Format) {
	case HDMI_VSI_EXT_FORMAT: {
		if (Length < ++n) {
			pack_info("%s: Insufficient size, missing HDMI VIC\n", __func__);
			return false;
		}

		pVSIInfoFrame->HDMI_VIC = pPacket->PacketByte[n];
		pVSIInfoFrame->b3DOn = false;
	} break;

	case HDMI_VSI_3D_FORMAT: {
		if (Length < ++n) {
			pack_info("%s: Insufficient size, missing HDMI 3D Structure\n", __func__);
			return false;
		}

		HDMI_3D_Structure = (pPacket->PacketByte[n] >> 4) & 0xF;  // 3D_Structure

		if (HDMI_3D_Structure >= 8) {
			if (Length < ++n) {
				pack_info("%s: Insufficient size, missing HDMI 3D ExtData\n", __func__);
				return false;
			}

			HDMI_3D_Ext_Data = (pPacket->PacketByte[n] >> 4) & 0xF;  // 3D_Ext_Data
		}

		pVSIInfoFrame->b3DOn = true;
	} break;

	default:
		pVSIInfoFrame->b3DOn = false;
		break;
	}

	// Debug info
	pack_info("%s:  +------------------------------------------------+\n", __func__);
	pack_info("    | HDMI VSI InfoFrame, Type 0x%02X Ver. 0x%02X Len %2u |\n", Type, Version, Length);
	switch (pVSIInfoFrame->HDMI_Video_Format) {
	case HDMI_VSI_EXT_FORMAT: {  // HDMI_Video_Format = 1: HDMI extended resolution format follows
		pack_info("	 +------------------------------------------------+\n");
		pack_info("    | HDMI_VIC %2d: %s							 |\n", pVSIInfoFrame->HDMI_VIC,
			(pVSIInfoFrame->HDMI_VIC == 1) ? "2160p30" : (pVSIInfoFrame->HDMI_VIC == 2) ? "2160p25" : (pVSIInfoFrame->HDMI_VIC == 3) ? "2160p24" : (pVSIInfoFrame->HDMI_VIC == 4) ? "4K2K24 "
																											: "Unknown");
	} break;
	case HDMI_VSI_3D_FORMAT: {  // HDMI_Video_Format = 2: HDMI 3D format structure follows
		pack_info("	 +------------------------------------------------+\n");
		pack_info("    | 3D_Structure %2d: %s				|\n", HDMI_3D_Structure,
				(HDMI_3D_Structure == 0) ? "FramePacking	  " : (HDMI_3D_Structure == 1)
																		? "FieldAlternative"
																		: (HDMI_3D_Structure == 2)
																				? "LineAlternative "
																				: (HDMI_3D_Structure == 3)
																					? "SideBySideFull  "
																					: (HDMI_3D_Structure == 4)
																						? "L + Depth	   "
																						: (HDMI_3D_Structure == 5)
																							? "L + Graphics	 "
																							: (HDMI_3D_Structure == 6)
																								? "TopAndBottom    "
																								: (HDMI_3D_Structure == 8)
																									? "SideBySideHalf  "
																									: "Unknown		 ");
			// pVSIInfoFrame->_3D_Struct = (e_3D_Struct)HDMI_3D_Structure;

			if (HDMI_3D_Structure >= 8) {
				pack_info("	 | 3D_Ext_Data %2d: %s 			  |\n", HDMI_3D_Ext_Data,
					(HDMI_3D_Ext_Data == 0) ? "Horizontal OL OR" : (HDMI_3D_Ext_Data == 1)
																		? "Horizontal OL ER"
																		: (HDMI_3D_Ext_Data == 2)
																			? "Horizontal EL OR"
																			: (HDMI_3D_Ext_Data == 3)
																				? "Horizontal EL ER"
																				: (HDMI_3D_Ext_Data == 4)
																					? "Quincunx OL OR	"
																					: (HDMI_3D_Ext_Data == 5)
																						? "Quincunx OL ER  "
																						: (HDMI_3D_Ext_Data == 6)
																							? "Quincunx EL OR	"
																							: (HDMI_3D_Ext_Data == 7)
																								? "Quincunx EL ER  "
																								: "Unknown		  ");
				// pVSIInfoFrame->_3D_ExtData = (e_3D_Ext_Data)HDMI_3D_Ext_Data;
			}
		} break;
	}

	/*
	if (HDMI_Video_Format == 2) {  // HDMI_Video_Format = 2: HDMI 3D format structure follows
		*pHDMI_3D_Structure_Mask_Ext_Data = (1 << HDMI_3D_Structure) | (HDMI_3D_Ext_Data << 16);
	} else {
		*pHDMI_3D_Structure_Mask_Ext_Data = 0;
	}
	*/

	pack_info("+------------------------------------------------+\n");

	return true;
}
