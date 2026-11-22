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

#ifndef _DWQP_FC_H_
#define _DWQP_FC_H_


/**
 * Initialize the packets package. Reset local variables.
 * @param dev Device structure
 * @return true when successful
 */
void dwqp_fc_send_stop(void);

/**
 * Stop sending ACR and AUDS packets
 * @param dev Device structure
 */
void dwqp_fc_aud_packet_unsend(void);

/**
 * Start sending ACR and AUDS packets
 * @param dev Device structure
 */
void dwqp_fc_aud_packet_send(void);

/**
 * Config audio packet channel status override value
 * @param audio: audio param
 */
void dwqp_fc_aud_config_channel_status(struct dwqp_audio_s *audio);
/**
 * Configure Audio Infoframe packets.
 * @param dev Device structure
 * @param audio Audio Parameters to set up Audio InfoFrame
 */
void dwqp_fc_aud_config(struct dwqp_audio_s *audio);

/**
 * Configure Audio Metadata packets.
 * @param dev Device structure
 */
void dwqp_fc_amd_config(struct dwqp_audio_s *audio);

/**
 * Configure Audio Content Protection packets.
 * @param type Content protection type (see HDMI1.3a Section 9.3)
 * @param fields  ACP Type Dependent Fields
 * @param length of the ACP fields
 * @param autoSend Send Packets Automatically
 */
void dwqp_fc_acp_config(unsigned char type, const unsigned char *fields,
				    unsigned char length);

/**
 * Configure ISRC 1 & 2 Packets
 * @param dev Device structure
 * @param initStatus Initial status which the packets are sent with (usually starting position)
 * @param codes ISRC codes array
 * @param length of the ISRC codes array
 * @param autoSend Send ISRC Automatically
 * @note Automatic sending does not change status automatically, it does the insertion of the packets in the data
 * islands.
 */
void dwqp_fc_isrc_config(unsigned char initStatus, const unsigned char *codes,
			 unsigned char length);

/**
 * Set status of AVMute in the General Control Packet
 * @param dev Device structure
 * @param Set (true) / Clear (false) the AV Mute
 */
void dwqp_fc_set_avmute(unsigned char enable);

/**
 * Get status of AVMute in the General Control Packet
 * @param dev Device structure
 * @return Set (true) / Clear (false)
 */
unsigned int dwqp_fc_get_avmute(void);

/**
 * Configure Source Product Description, Vendor Specific and Auxiliary
 * Video InfoFrames.
 * @param dev Device structure
 * @param video  Video Parameters to set up AVI InfoFrame (and all
 * other video parameters)
 * @param prod Description of Vendor and Product to set up Vendor
 * Specific InfoFrame and Source Product Description InfoFrame
 * @return true when successful
 */
void dwqp_fc_config(void);

void dwqp_fc_audio_stop(void);

int dwqp_fc_polling(void);

int dwqp_fc_drm_set_frame(struct hdmi_drm_infoframe *frame);
/**
 * @brief Dump infoframe information to buffer
 *
 * This function dumps information about all supported infoframes to a buffer
 * in a formatted string.
 *
 * @param buf Buffer to store the dumped information
 * @return ssize_t Number of bytes written to the buffer
 */
ssize_t dwqp_fc_dump(char *buf);

//Frame Composer Configuration 0 Register
#define FC_CONFIG0					0x00000840
#define FC_CONFIG0_FAPA_START_LOCATION_MASK		BIT(0)
#define FC_CONFIG0_SCRAMBLER_UPC_LINE_MASK		BIT(2)
#define FC_CONFIG0_VIDEO_MEAS_OVR_EN_MASK		BIT(3)
#define FC_CONFIG0_MTW_FREQ_CFG_MASK			GENMASK(5, 4)
#define FC_CONFIG0_EXTCTL_DURATION_MASK			GENMASK(26, 20)
#define FC_CONFIG0_EXTCTL_SPACING_SEL_MASK		GENMASK(31, 28)

//Frame Composer Configuration 1 Register
#define FC_CONFIG1					0x00000844
#define FC_CONFIG1_MAX_PACKETS_ACTIVE_MASK		GENMASK(15, 8)
#define FC_CONFIG1_MAX_PACKETS_BLANK_MASK		GENMASK(31, 20)

//Frame Composer Configuration 3 Register
#define FC_CONFIG3					0x0000084C
#define FC_CONFIG3_HBLANK_OVR_VAL_MASK			GENMASK(31, 16)

//Frame Composer Configuration 4 Register
#define FC_CONFIG4					0x00000850
#define FC_CONFIG4_HTOTAL_OVR_VAL_MASK			GENMASK(31, 16)

//Frame Composer Configuration 6 Register
#define FC_CONFIG6					0x00000858
#define FC_CONFIG6_VBLANK_OVR_VAL_MASK			GENMASK(31, 16)

//Frame Composer Configuration 7 Register
#define FC_CONFIG7					0x0000085C
#define FC_CONFIG7_VTOTAL_OVR_VAL_MASK			GENMASK(31, 16)

//Frame Composer Configuration 8 Register
#define FC_CONFIG8					0x00000860
#define FC_CONFIG8_KEEPOUT_WOO_START_MARGIN_MASK	GENMASK(7, 0)
#define FC_CONFIG8_KEEPOUT_WOO_END_MARGIN_MASK		GENMASK(15, 8)
#define FC_CONFIG8_KEEPOUT_WOO_CFG_MASK			    GENMASK(17, 16)

//Frame Composer Configuration 9 Register
#define FC_CONFIG9					0x00000864
#define FC_CONFIG9_KEEPOUT_REKEY_END_MARGIN_MASK	GENMASK(7, 0)
#define FC_CONFIG9_KEEPOUT_REKEY_CFG_MASK		    GENMASK(9, 8)

//Frame Composer Control 0 Register
#define FC_CONTROL0					0x0000086C
#define FC_CONTROL0_KEEPOUT_HDCP_AUTH_OVR_EN_MASK	BIT(0)
#define FC_CONTROL0_KEEPOUT_HDCP_AUTH_OVR_VAL_MASK	BIT(1)

//Link Configuration 0 Register
#define LINK_CONFIG0					0x00000968
#define LINK_CONFIG0_OPMODE_FRL_MASK			BIT(0)
#define LINK_CONFIG0_OPMODE_DVI_MASK			BIT(4)
#define LINK_CONFIG0_OPMODE_FRL_4LANES_MASK		BIT(8)
#define LINK_CONFIG0_BIT_REVERSE_MASK			BIT(12)
#define LINK_CONFIG0_PHY_WORD_REVERSE_MASK		BIT(16)
#define LINK_CONFIG0_PHY_LANE_CH_REVERSE_MASK	BIT(20)

//TMDS FIFO Configuration 0 Register
#define TMDS_FIFO_CONFIG0				0x00000970
#define TMDS_FIFO_CONFIG0_FIFO_INIT_ON_OVF_MASK		BIT(0)

//TMDS FIFO Control 0 Register
#define TMDS_FIFO_CONTROL0				0x00000974
#define TMDS_FIFO_CONTROL0_FIFO_CLR_MASK		BIT(0)

//FRL Packetizer Configuration 0 Register
#define FRL_PKTZ_CONFIG0				0x00000A40
#define FRL_PKTZ_CONFIG0_FIFO_INIT_ON_OVF_MASK		BIT(0)

//FRL Packetizer Status 1 Register
#define FRL_PKTZ_STATUS1				0x00000A54

//Packet Scheduler Configuration 1 Register
#define PKTSCHED_PKT_CONFIG1				0x00000A9C
#define PKTSCHED_PKT_CONFIG1_AMD_FIELD_FORCE_MASK	    BIT(8)
#define PKTSCHED_PKT_CONFIG1_AUDI_FIELD_FORCE_MASK	    BIT(9)
#define PKTSCHED_PKT_CONFIG1_AMD_BEFORE_NEW_AUDS_MASK	BIT(10)
#define PKTSCHED_PKT_CONFIG1_AUDI_BEFORE_NEW_AUDS_MASK	BIT(11)
#define PKTSCHED_PKT_CONFIG1_AVI_FIELDRATE_MASK		    BIT(12)
#define PKTSCHED_PKT_CONFIG1_DRMI_FIELDRATE_MASK	    BIT(13)
#define PKTSCHED_PKT_CONFIG1_VSI_FIELDRATE_MASK		    BIT(14)
#define PKTSCHED_PKT_CONFIG1_EMPFAPA_NOINTERLEAVE_MASK	BIT(15)

//Packet Scheduler Configuration 2 Register
#define PKTSCHED_PKT_CONFIG2				0x00000AA0
#define PKTSCHED_PKT_CONFIG2_GHDMI1_RATE_MASK		    GENMASK(3, 0)
#define PKTSCHED_PKT_CONFIG2_GHDMI1_UNIT_MASK		    BIT(4)
#define PKTSCHED_PKT_CONFIG2_GHDMI1_PKT_OVR_VAL_MASK	GENMASK(12, 8)
#define PKTSCHED_PKT_CONFIG2_GHDMI2_RATE_MASK		    GENMASK(19, 16)
#define PKTSCHED_PKT_CONFIG2_GHDMI2_UNIT_MASK		    BIT(20)
#define PKTSCHED_PKT_CONFIG2_GHDMI2_PKT_OVR_VAL_MASK	GENMASK(28, 24)

//Packet Scheduler Configuration 3 Register
#define PKTSCHED_PKT_CONFIG3				0x00000AA4
#define PKTSCHED_PKT_CONFIG3_ACP_MASK			BIT(4)
#define PKTSCHED_PKT_CONFIG3_ISCR_MASK			BIT(5)
#define PKTSCHED_PKT_CONFIG3_GMD_MASK			BIT(7)
#define PKTSCHED_PKT_CONFIG3_VSI_MASK			BIT(12)
#define PKTSCHED_PKT_CONFIG3_AVI_MASK			BIT(13)
#define PKTSCHED_PKT_CONFIG3_SPDI_MASK			BIT(14)
#define PKTSCHED_PKT_CONFIG3_AUDI_MASK			BIT(15)
#define PKTSCHED_PKT_CONFIG3_NVI_MASK			BIT(16)
#define PKTSCHED_PKT_CONFIG3_DRMI_MASK			BIT(17)
#define PKTSCHED_PKT_CONFIG3_GHDMI1_MASK		BIT(18)
#define PKTSCHED_PKT_CONFIG3_GHDMI2_MASK		BIT(19)
#define PKTSCHED_PKT_CONFIG3_ALL_MASK			0x000FF0B0

//Packet Scheduler Enable Register
#define PKTSCHED_PKT_EN					0x00000AA8
#define PKTSCHED_PKT_EN_NULL_MASK			BIT(0)
#define PKTSCHED_PKT_EN_ACR_MASK			BIT(1)
#define PKTSCHED_PKT_EN_AUDS_MASK			BIT(2)
#define PKTSCHED_PKT_EN_GCP_MASK			BIT(3)
#define PKTSCHED_PKT_EN_ACP_MASK			BIT(4)
#define PKTSCHED_PKT_EN_ISCR1_MASK			BIT(5)
#define PKTSCHED_PKT_EN_ISCR2_MASK			BIT(6)
#define PKTSCHED_PKT_EN_GMD_MASK			BIT(7)
#define PKTSCHED_PKT_EN_AMD_MASK			BIT(8)
#define PKTSCHED_PKT_EN_VTEM_MASK			BIT(9)
#define PKTSCHED_PKT_EN_CVTEM_MASK			BIT(10)
#define PKTSCHED_PKT_EN_EXTMEM_MASK			BIT(11)
#define PKTSCHED_PKT_EN_VSI_MASK			BIT(12)
#define PKTSCHED_PKT_EN_AVI_MASK			BIT(13)
#define PKTSCHED_PKT_EN_SPDI_MASK			BIT(14)
#define PKTSCHED_PKT_EN_AUDI_MASK			BIT(15)
#define PKTSCHED_PKT_EN_NVI_MASK			BIT(16)
#define PKTSCHED_PKT_EN_DRMI_MASK			BIT(17)
#define PKTSCHED_PKT_EN_GHDMI1_MASK			BIT(18)
#define PKTSCHED_PKT_EN_GHDMI2_MASK			BIT(19)
#define PKTSCHED_PKT_EN_ALL_MASK			0x000FFFFF

//Packet Scheduler Control 0 Register
#define PKTSCHED_PKT_CONTROL0				0x00000AAC
#define PKTSCHED_PKT_CONTROL0_GCP_SET_AVMUTE_MASK	BIT(0)
#define PKTSCHED_PKT_CONTROL0_GCP_CLEAR_AVMUTE_MASK	BIT(1)
#define PKTSCHED_PKT_CONTROL0_GCP_AVMUTE_ALL_MASK	GENMASK(1, 0)

//Packet Scheduler Send Request Register
#define PKTSCHED_PKT_SEND				0x00000AB0
#define PKTSCHED_PKT_SEND_ACP_MASK			BIT(4)
#define PKTSCHED_PKT_SEND_ISRC1_MASK		BIT(5)
#define PKTSCHED_PKT_SEND_ISRC2_MASK		BIT(6)
#define PKTSCHED_PKT_SEND_GMD_MASK			BIT(7)
#define PKTSCHED_PKT_SEND_VSI_MASK			BIT(12)
#define PKTSCHED_PKT_SEND_AVI_MASK			BIT(13)
#define PKTSCHED_PKT_SEND_SPDI_MASK			BIT(14)
#define PKTSCHED_PKT_SEND_AUDI_MASK			BIT(15)
#define PKTSCHED_PKT_SEND_NVI_MASK			BIT(16)
#define PKTSCHED_PKT_SEND_DRMI_MASK			BIT(17)
#define PKTSCHED_PKT_SEND_GHDMI1_MASK		BIT(18)
#define PKTSCHED_PKT_SEND_GHDMI2_MASK		BIT(19)
#define PKTSCHED_PKT_SEND_ALL_MASK			0x000FF0F0

//Packet Scheduler Status 0 Register
#define PKTSCHED_PKT_STATUS0				0x00000AB4
#define PKTSCHED_PKT_STATUS0_ACP_MASK			BIT(4)
#define PKTSCHED_PKT_STATUS0_ISRC1_MASK			BIT(5)
#define PKTSCHED_PKT_STATUS0_ISRC2_MASK			BIT(6)
#define PKTSCHED_PKT_STATUS0_GMD_MASK			BIT(7)
#define PKTSCHED_PKT_STATUS0_VSI_MASK			BIT(12)
#define PKTSCHED_PKT_STATUS0_AVI_MASK			BIT(13)
#define PKTSCHED_PKT_STATUS0_SPDI_MASK			BIT(14)
#define PKTSCHED_PKT_STATUS0_AUDI_MASK			BIT(15)
#define PKTSCHED_PKT_STATUS0_NVI_MASK			BIT(16)
#define PKTSCHED_PKT_STATUS0_DRMI_MASK			BIT(17)
#define PKTSCHED_PKT_STATUS0_GHDMI1_MASK		BIT(18)
#define PKTSCHED_PKT_STATUS0_GHDMI2_MASK		BIT(19)

//Packet Scheduler Status 1 Register
#define PKTSCHED_PKT_STATUS1				0x00000AB8
#define PKTSCHED_PKT_STATUS1_GCP_AVMUTE_SENT_STS_MASK	BIT(0)

#define PKT_CONTENTS_DATA_ALL_MASK      GENMASK(31, 0)

//Audio Content Protection Contents 0 Register
#define PKT_ACP_CONTENTS0				0x00000B20
#define PKT_CONTENTS0_HB1_MASK				GENMASK(15, 8)
#define PKT_CONTENTS0_HB2_MASK				GENMASK(23, 16)
#define PKT_CONTENTS0_HB1_HB2_ALL_MASK		GENMASK(23, 8)

//Audio Content Protection Contents 1 Register
#define PKT_ACP_CONTENTS1				0x00000B24

//Audio Content Protection Contents 2 Register
#define PKT_ACP_CONTENTS2				0x00000B28

//Audio Content Protection Contents 3 Register
#define PKT_ACP_CONTENTS3				0x00000B2C

//Audio Content Protection Contents 4 Register
#define PKT_ACP_CONTENTS4				0x00000B30

//Audio Content Protection Contents 5 Register
#define PKT_ACP_CONTENTS5				0x00000B34

//Audio Content Protection Contents 6 Register
#define PKT_ACP_CONTENTS6				0x00000B38

//Audio Content Protection Contents 7 Register
#define PKT_ACP_CONTENTS7				0x00000B3C

//Intl Std Recording Code 1 Contents 0 Register
#define PKT_ISRC1_CONTENTS0				0x00000B40
#define PKT_ISRC1_HB1_HB2_ALL_MASK		GENMASK(23, 8)

//Intl Std Recording Code 1 Contents 1 Register
#define PKT_ISRC1_CONTENTS1				0x00000B44

//Intl Std Recording Code 1 Contents 2 Register
#define PKT_ISRC1_CONTENTS2				0x00000B48

//Intl Std Recording Code 1 Contents 3 Register
#define PKT_ISRC1_CONTENTS3				0x00000B4C

//Intl Std Recording Code 1 Contents 4 Register
#define PKT_ISRC1_CONTENTS4				0x00000B50

//Intl Std Recording Code 1 Contents 5 Register
#define PKT_ISRC1_CONTENTS5				0x00000B54

//Intl Std Recording Code 1 Contents 6 Register
#define PKT_ISRC1_CONTENTS6				0x00000B58

//Intl Std Recording Code 1 Contents 7 Register
#define PKT_ISRC1_CONTENTS7				0x00000B5C

//Intl Std Recording Code 2 Contents 0 Register
#define PKT_ISRC2_CONTENTS0				0x00000B60
#define PKT_ISRC2_HB1_HB2_ALL_MASK          GENMASK(23, 8)

//Intl Std Recording Code 2 Contents 1 Register
#define PKT_ISRC2_CONTENTS1				0x00000B64

//Intl Std Recording Code 2 Contents 2 Register
#define PKT_ISRC2_CONTENTS2				0x00000B68

//Intl Std Recording Code 2 Contents 3 Register
#define PKT_ISRC2_CONTENTS3				0x00000B6C

//Intl Std Recording Code 2 Contents 4 Register
#define PKT_ISRC2_CONTENTS4				0x00000B70

//Intl Std Recording Code 2 Contents 5 Register
#define PKT_ISRC2_CONTENTS5				0x00000B74

//Intl Std Recording Code 2 Contents 6 Register
#define PKT_ISRC2_CONTENTS6				0x00000B78

//Intl Std Recording Code 2 Contents 7 Register
#define PKT_ISRC2_CONTENTS7				0x00000B7C

//Gamut Metadata Contents 0 Register
#define PKT_GMD_CONTENTS0				0x00000B80
#define PKT_GMD_CONTENTS0_HB1_HB2_ALL_MASK  GENMASK(23, 8)

//Gamut Metadata Contents 1 Register
#define PKT_GMD_CONTENTS1				0x00000B84

//Gamut Metadata Contents 2 Register
#define PKT_GMD_CONTENTS2				0x00000B88

//Gamut Metadata Contents 3 Register
#define PKT_GMD_CONTENTS3				0x00000B8C

//Gamut Metadata Contents 4 Register
#define PKT_GMD_CONTENTS4				0x00000B90

//Gamut Metadata Contents 5 Register
#define PKT_GMD_CONTENTS5				0x00000B94

//Gamut Metadata Contents 6 Register
#define PKT_GMD_CONTENTS6				0x00000B98

//Gamut Metadata Contents 7 Register
#define PKT_GMD_CONTENTS7				0x00000B9C

//Audio Metadata Contents 0 Register
#define PKT_AMD_CONTENTS0				0x00000BA0

//Audio Metadata Contents 1 Register
#define PKT_AMD_CONTENTS1				0x00000BA4

//Audio Metadata Contents 2 Register
#define PKT_AMD_CONTENTS2				0x00000BA8

//Audio Metadata Contents 3 Register
#define PKT_AMD_CONTENTS3				0x00000BAC

//Audio Metadata Contents 4 Register
#define PKT_AMD_CONTENTS4				0x00000BB0

//Audio Metadata Contents 5 Register
#define PKT_AMD_CONTENTS5				0x00000BB4

//Audio Metadata Contents 6 Register
#define PKT_AMD_CONTENTS6				0x00000BB8

//Audio Metadata Contents 7 Register
#define PKT_AMD_CONTENTS7				0x00000BBC

//Vendor Specific Infoframe Contents 0 Register
#define PKT_VSI_CONTENTS0			0x00000BC0
#define BIT_PKT_VSI_HEADER_HB1			GENMASK(15, 8)
#define BIT_PKT_VSI_HEADER_HB2			GENMASK(23, 16)
#define BIT_PKT_VSI_HB1_HB2_ALL_MASK     GENMASK(23, 8)

//Vendor Specific Infoframe Contents 1 Register
#define PKT_VSI_CONTENTS1				0x00000BC4

//Vendor Specific Infoframe Contents 2 Register
#define PKT_VSI_CONTENTS2				0x00000BC8

//Vendor Specific Infoframe Contents 3 Register
#define PKT_VSI_CONTENTS3				0x00000BCC

//Vendor Specific Infoframe Contents 4 Register
#define PKT_VSI_CONTENTS4				0x00000BD0

//Vendor Specific Infoframe Contents 5 Register
#define PKT_VSI_CONTENTS5				0x00000BD4

//Vendor Specific Infoframe Contents 6 Register
#define PKT_VSI_CONTENTS6				0x00000BD8

//Vendor Specific Infoframe Contents 7 Register
#define PKT_VSI_CONTENTS7				0x00000BDC

//Auxiliary Video Infoframe Contents 0 Register
#define PKT_AVI_CONTENTS0				0x00000BE0
#define PKT_AVI_CONTENTS0_HB1_MASK				GENMASK(15, 8)
#define PKT_AVI_CONTENTS0_HB2_MASK				GENMASK(23, 16)

//Auxiliary Video Infoframe Contents 1 Register
#define PKT_AVI_CONTENTS1				0x00000BE4

//Auxiliary Video Infoframe Contents 2 Register
#define PKT_AVI_CONTENTS2				0x00000BE8

//Auxiliary Video Infoframe Contents 3 Register
#define PKT_AVI_CONTENTS3				0x00000BEC

//Auxiliary Video Infoframe Contents 4 Register
#define PKT_AVI_CONTENTS4				0x00000BF0

//Auxiliary Video Infoframe Contents 5 Register
#define PKT_AVI_CONTENTS5				0x00000BF4

//Auxiliary Video Infoframe Contents 6 Register
#define PKT_AVI_CONTENTS6				0x00000BF8

//Auxiliary Video Infoframe Contents 7 Register
#define PKT_AVI_CONTENTS7				0x00000BFC

//Source Product Description Infoframe Contents 0 Register
#define PKT_SPDI_CONTENTS0				0x00000C00
#define PKT_SPDI_CONTENTS0_HB1_HB2_ALL_MASK     GENMASK(23, 8)

//Source Product Description Infoframe Contents 1 Register
#define PKT_SPDI_CONTENTS1				0x00000C04

//Source Product Description Infoframe Contents 2 Register
#define PKT_SPDI_CONTENTS2				0x00000C08

//Source Product Description Infoframe Contents 3 Register
#define PKT_SPDI_CONTENTS3				0x00000C0C

//Source Product Description Infoframe Contents 4 Register
#define PKT_SPDI_CONTENTS4				0x00000C10

//Source Product Description Infoframe Contents 5 Register
#define PKT_SPDI_CONTENTS5				0x00000C14

//Source Product Description Infoframe Contents 6 Register
#define PKT_SPDI_CONTENTS6				0x00000C18

//Source Product Description Infoframe Contents 7 Register
#define PKT_SPDI_CONTENTS7				0x00000C1C

//Audio Infoframe Packet Contents 0 Register
#define PKT_AUDI_CONTENTS0				0x00000C20
#define PKT_AUDI_CONTENTS_HB1_HB2_ALL_MASK  GENMASK(23, 8)

//Audio Infoframe Packet Contents 1 Register
#define PKT_AUDI_CONTENTS1				0x00000C24

//Audio Infoframe Packet Contents 2 Register
#define PKT_AUDI_CONTENTS2				0x00000C28

//Audio Infoframe Packet Contents 3 Register
#define PKT_AUDI_CONTENTS3				0x00000C2C

//Audio Infoframe Packet Contents 4 Register
#define PKT_AUDI_CONTENTS4				0x00000C30

//Audio Infoframe Packet Contents 5 Register
#define PKT_AUDI_CONTENTS5				0x00000C34

//Audio Infoframe Packet Contents 6 Register
#define PKT_AUDI_CONTENTS6				0x00000C38

//Audio Infoframe Packet Contents 7 Register
#define PKT_AUDI_CONTENTS7				0x00000C3C

/*******************************************************************************
 * @desc: packet drm infoframe register group
 ******************************************************************************/
#define PKT_DRMI_CONTENTS0				0x00000C60
#define PKT_DRMI_CONTENTS1				0x00000C64
#define PKT_DRMI_CONTENTS2				0x00000C68
#define PKT_DRMI_CONTENTS3				0x00000C6C
#define PKT_DRMI_CONTENTS4				0x00000C70
#define PKT_DRMI_CONTENTS5				0x00000C74
#define PKT_DRMI_CONTENTS6				0x00000C78
#define PKT_DRMI_CONTENTS7				0x00000C7C

//Audio Packetizer Control 0 Register
#define AUDPKT_CONTROL0					0x00000E20
#define AUDPKT_CONTROL0_CHSTATUS_OVR_EN_MASK		        BIT(0)
#define AUDPKT_CONTROL0_USRDATA_OVR_EN_MASK		            BIT(1)
#define AUDPKT_CONTROL0_USRDATA_SPREAD_EN_OVR_VAL_MASK	    BIT(2)
#define AUDPKT_CONTROL0_VBIT_OVR_EN_MASK		            BIT(3)
#define AUDPKT_CONTROL0_DBL_DST_OVR_VALUE_MASK		        BIT(4)
#define AUDPKT_CONTROL0_DBL_DST_EN_MASK			            BIT(5)
#define AUDPKT_CONTROL0_LAYOUT_OVR_VALUE_MASK		        BIT(8)
#define AUDPKT_CONTROL0_LAYOUT_OVR_EN_MASK		            BIT(9)
#define AUDPKT_CONTROL0_PBIT_FORCE_EN_MASK		            BIT(12)
#define AUDPKT_CONTROL0_SAMPLE_PRESENT_OVR_EN_MASK	        BIT(16)
#define AUDPKT_CONTROL0_SAMPLE_FLAT_OVR_EN_MASK		        BIT(20)
#define AUDPKT_CONTROL0_SAMPLE_START_FORCE_EN_MASK	        BIT(24)
#define AUDPKT_CONTROL0_FILLER_3D_MINIMAP_FORCE_EN_MASK	    BIT(28)

//Audio Packetizer Control 1 Register
#define AUDPKT_CONTROL1					0x00000E24
#define AUDPKT_CONTROL1_SAMPLE_PRESET_OVR_VAL_MASK	GENMASK(15, 0)
#define AUDPKT_CONTROL1_SAMPLE_FLAT_OVR_VAL_MASK	GENMASK(31, 16)

//Audio Packetizer ACR Control 0 Register
#define AUDPKT_ACR_CONTROL0				0x00000E40
#define AUDPKT_ACR_CONTROL0_ACR_N_VALUE_MASK		GENMASK(19, 0)
#define AUDPKT_ACR_CONTROL0_PLL4X_OVR_EN_MASK		BIT(24)
#define AUDPKT_ACR_CONTROL0_PLL4X_OVR_VAL_MASK		BIT(25)

//Audio Packetizer ACR Status 0 Register
#define AUDPKT_ACR_STATUS0				0x00000E4C
#define AUDPKT_ACT_STATUS0_CTS_VALUE_MASK		GENMASK(19, 0)

//Audio Packetizer Channel Status Override 0 Register
#define AUDPKT_CHSTATUS_OVR0				0x00000E60
#define AUDPKT_CHSTATUS_COMMON_BYTES1_0_OVR_VALUE_MASK  GENMASK(15, 0)

//Audio Packetizer Channel Status Override 1 Register
#define AUDPKT_CHSTATUS_OVR1				0x00000E64
#define AUDPKT_CHSTATUS_COMMON_BYTES6_3_OVR_VALUE_MASK  GENMASK(31, 0)


/*******************************************************************************
 * @desc: dwqp emp register define
 ******************************************************************************/
#define PKT_EMP_CONFIG0   0x00000CE0
#define EMP_TX_ORDER_MASK                GENMASK(3, 1)
#define EMP_TX_MTW_VIOLATION_EN_MASK     BIT(0)

#define PKT_EMP_CONTROL0    0x00000CEC
#define EMP_EXTMEM_START_ADDR_MASK       GENMASK(31, 0)

#define PKT_EMP_CONTROL1    0x00000CF0
#define EMP_EXTMEM_DATA_LENGTH_MASK      GENMASK(23, 0)

#define PKT_EMP_CONTROL2    0x00000CF4
#define EMP_EXTMEM_THR_PASS_MASK         GENMASK(31, 0)

/* PKT VTEM */
#define PKT_EMP_VTEM_CONTENTS0          0x00000D00
#define PKT_EMP_VTEM_HEADER_HB2_MASK            GENMASK(23, 16)
#define PKT_EMP_VTEM_HEADER_HB1_MASK            GENMASK(15, 8)
#define PKT_EMP_VTEM_CONTENTS1          0x00000D04
#define PKT_EMP_VTEM_BODY_PB1_0_MASK            GENMASK(15, 0)
#define PKT_EMP_VTEM_CONTENTS2          0x00000D08
#define PKT_EMP_VTEM_BODY_PB7_5_MASK            GENMASK(31, 8)
#define PKT_EMP_VTEM_CONTENTS3          0x00000D0C
#define PKT_EMP_VTEM_BODY_PB11_8_MASK           GENMASK(31, 0)
#define PKT_EMP_VTEM_CONTENTS4          0x00000D10
#define PKT_EMP_VTEM_BODY_PB15_12_MASK          GENMASK(31, 0)
#define PKT_EMP_VTEM_CONTENTS5          0x00000D14
#define PKT_EMP_VTEM_BODY_PB19_16_MASK          GENMASK(31, 0)
#define PKT_EMP_VTEM_CONTENTS6          0x00000D18
#define PKT_EMP_VTEM_BODY_PB23_20_MASK          GENMASK(31, 0)
#define PKT_EMP_VTEM_CONTENTS7          0x00000D1C
#define PKT_EMP_VTEM_BODY_PB27_24_MASK          GENMASK(31, 0)

/* PKT0 CVTEM */
#define PKT0_EMP_CVTEM_CONTENTS0        0x00000D20
#define PKT0_EMP_CVTEM_HEADER_HB2_MASK          GENMASK(23, 16)
#define PKT0_EMP_CVTEM_HEADER_HB1_MASK          GENMASK(15, 8)
#define PKT0_EMP_CVTEM_CONTENTS1        0x00000D24
#define PKT0_EMP_CVTEM_BODY_PB1_0_MASK          GENMASK(15, 0)
#define PKT0_EMP_CVTEM_CONTENTS2        0x00000D28
#define PKT0_EMP_CVTEM_BODY_PB7_5_MASK          GENMASK(31, 8)
#define PKT0_EMP_CVTEM_CONTENTS3        0x00000D2C
#define PKT0_EMP_CVTEM_BODY_PB11_8_MASK         GENMASK(31, 0)
#define PKT0_EMP_CVTEM_CONTENTS4        0x00000D30
#define PKT0_EMP_CVTEM_BODY_PB15_12_MASK        GENMASK(31, 0)
#define PKT0_EMP_CVTEM_CONTENTS5        0x00000D34
#define PKT0_EMP_CVTEM_BODY_PB19_16_MASK        GENMASK(31, 0)
#define PKT0_EMP_CVTEM_CONTENTS6        0x00000D38
#define PKT0_EMP_CVTEM_BODY_PB23_20_MASK        GENMASK(31, 0)
#define PKT0_EMP_CVTEM_CONTENTS7        0x00000D3C
#define PKT0_EMP_CVTEM_BODY_PB27_24_MASK        GENMASK(31, 0)

/* PKT1 CVTEM */
#define PKT1_EMP_CVTEM_CONTENTS0        0x00000D40
#define PKT1_EMP_CVTEM_HEADER_HB2_MASK          GENMASK(23, 16)
#define PKT1_EMP_CVTEM_HEADER_HB1_MASK          GENMASK(15, 8)
#define PKT1_EMP_CVTEM_CONTENTS1        0x00000D44
#define PKT1_EMP_CVTEM_BODY_PB1_0_MASK          GENMASK(15, 0)
#define PKT1_EMP_CVTEM_CONTENTS2        0x00000D48
#define PKT1_EMP_CVTEM_BODY_PB7_5_MASK          GENMASK(31, 8)
#define PKT1_EMP_CVTEM_CONTENTS3        0x00000D4C
#define PKT1_EMP_CVTEM_BODY_PB11_8_MASK         GENMASK(31, 0)
#define PKT1_EMP_CVTEM_CONTENTS4        0x00000D50
#define PKT1_EMP_CVTEM_BODY_PB15_12_MASK        GENMASK(31, 0)
#define PKT1_EMP_CVTEM_CONTENTS5        0x00000D54
#define PKT1_EMP_CVTEM_BODY_PB19_16_MASK        GENMASK(31, 0)
#define PKT1_EMP_CVTEM_CONTENTS6        0x00000D58
#define PKT1_EMP_CVTEM_BODY_PB23_20_MASK        GENMASK(31, 0)
#define PKT1_EMP_CVTEM_CONTENTS7        0x00000D5C
#define PKT1_EMP_CVTEM_BODY_PB27_24_MASK        GENMASK(31, 0)

/* PKT2 CVTEM */
#define PKT2_EMP_CVTEM_CONTENTS0        0x00000D60
#define PKT2_EMP_CVTEM_HEADER_HB2_MASK          GENMASK(23, 16)
#define PKT2_EMP_CVTEM_HEADER_HB1_MASK          GENMASK(15, 8)
#define PKT2_EMP_CVTEM_CONTENTS1        0x00000D64
#define PKT2_EMP_CVTEM_BODY_PB1_0_MASK          GENMASK(15, 0)
#define PKT2_EMP_CVTEM_CONTENTS2        0x00000D68
#define PKT2_EMP_CVTEM_BODY_PB7_5_MASK          GENMASK(31, 8)
#define PKT2_EMP_CVTEM_CONTENTS3        0x00000D6C
#define PKT2_EMP_CVTEM_BODY_PB11_8_MASK         GENMASK(31, 0)
#define PKT2_EMP_CVTEM_CONTENTS4        0x00000D70
#define PKT2_EMP_CVTEM_BODY_PB15_12_MASK        GENMASK(31, 0)
#define PKT2_EMP_CVTEM_CONTENTS5        0x00000D74
#define PKT2_EMP_CVTEM_BODY_PB19_16_MASK        GENMASK(31, 0)
#define PKT2_EMP_CVTEM_CONTENTS6        0x00000D78
#define PKT2_EMP_CVTEM_BODY_PB23_20_MASK        GENMASK(31, 0)
#define PKT2_EMP_CVTEM_CONTENTS7        0x00000D7C
#define PKT2_EMP_CVTEM_BODY_PB27_24_MASK        GENMASK(31, 0)

/* PKT3 CVTEM */
#define PKT3_EMP_CVTEM_CONTENTS0        0x00000D80
#define PKT3_EMP_CVTEM_HEADER_HB2_MASK          GENMASK(23, 16)
#define PKT3_EMP_CVTEM_HEADER_HB1_MASK          GENMASK(15, 8)
#define PKT3_EMP_CVTEM_CONTENTS1        0x00000D84
#define PKT3_EMP_CVTEM_BODY_PB1_0_MASK          GENMASK(15, 0)
#define PKT3_EMP_CVTEM_CONTENTS2        0x00000D88
#define PKT3_EMP_CVTEM_BODY_PB7_5_MASK          GENMASK(31, 8)
#define PKT3_EMP_CVTEM_CONTENTS3        0x00000D8C
#define PKT3_EMP_CVTEM_BODY_PB11_8_MASK         GENMASK(31, 0)
#define PKT3_EMP_CVTEM_CONTENTS4        0x00000D90
#define PKT3_EMP_CVTEM_BODY_PB15_12_MASK        GENMASK(31, 0)
#define PKT3_EMP_CVTEM_CONTENTS5        0x00000D94
#define PKT3_EMP_CVTEM_BODY_PB19_16_MASK        GENMASK(31, 0)
#define PKT3_EMP_CVTEM_CONTENTS6        0x00000D98
#define PKT3_EMP_CVTEM_BODY_PB23_20_MASK        GENMASK(31, 0)
#define PKT3_EMP_CVTEM_CONTENTS7        0x00000D9C
#define PKT3_EMP_CVTEM_BODY_PB27_24_MASK        GENMASK(31, 0)

/* PKT4 CVTEM */
#define PKT4_EMP_CVTEM_CONTENTS0        0x00000DA0
#define PKT4_EMP_CVTEM_HEADER_HB2_MASK          GENMASK(23, 16)
#define PKT4_EMP_CVTEM_HEADER_HB1_MASK          GENMASK(15, 8)
#define PKT4_EMP_CVTEM_CONTENTS1        0x00000DA4
#define PKT4_EMP_CVTEM_BODY_PB1_0_MASK          GENMASK(15, 0)
#define PKT4_EMP_CVTEM_CONTENTS2        0x00000DA8
#define PKT4_EMP_CVTEM_BODY_PB7_5_MASK          GENMASK(31, 8)
#define PKT4_EMP_CVTEM_CONTENTS3        0x00000DAC
#define PKT4_EMP_CVTEM_BODY_PB11_8_MASK         GENMASK(31, 0)
#define PKT4_EMP_CVTEM_CONTENTS4        0x00000DB0
#define PKT4_EMP_CVTEM_BODY_PB15_12_MASK        GENMASK(31, 0)
#define PKT4_EMP_CVTEM_CONTENTS5        0x00000DB4
#define PKT4_EMP_CVTEM_BODY_PB19_16_MASK        GENMASK(31, 0)
#define PKT4_EMP_CVTEM_CONTENTS6        0x00000DB8
#define PKT4_EMP_CVTEM_BODY_PB23_20_MASK        GENMASK(31, 0)
#define PKT4_EMP_CVTEM_CONTENTS7        0x00000DBC
#define PKT4_EMP_CVTEM_BODY_PB27_24_MASK        GENMASK(31, 0)

/* PKT5 CVTEM */
#define PKT5_EMP_CVTEM_CONTENTS0        0x00000DC0
#define PKT5_EMP_CVTEM_HEADER_HB2_MASK          GENMASK(23, 16)
#define PKT5_EMP_CVTEM_HEADER_HB1_MASK          GENMASK(15, 8)
#define PKT5_EMP_CVTEM_CONTENTS1        0x00000DC4
#define PKT5_EMP_CVTEM_BODY_PB1_0_MASK          GENMASK(15, 0)
#define PKT5_EMP_CVTEM_CONTENTS2        0x00000DC8
#define PKT5_EMP_CVTEM_BODY_PB7_5_MASK          GENMASK(31, 8)
#define PKT5_EMP_CVTEM_CONTENTS3        0x00000DCC
#define PKT5_EMP_CVTEM_BODY_PB11_8_MASK         GENMASK(31, 0)
#define PKT5_EMP_CVTEM_CONTENTS4        0x00000DD0
#define PKT5_EMP_CVTEM_BODY_PB15_12_MASK        GENMASK(31, 0)
#define PKT5_EMP_CVTEM_CONTENTS5        0x00000DD4
#define PKT5_EMP_CVTEM_BODY_PB19_16_MASK        GENMASK(31, 0)
#define PKT5_EMP_CVTEM_CONTENTS6        0x00000DD8
#define PKT5_EMP_CVTEM_BODY_PB23_20_MASK        GENMASK(31, 0)
#define PKT5_EMP_CVTEM_CONTENTS7        0x00000DDC
#define PKT5_EMP_CVTEM_BODY_PB27_24_MASK        GENMASK(31, 0)

/* PKT VTEM */
#define PKT_EMP_SBTMEM_CONTENTS0          0x00000DE0
#define PKT_EMP_SBTMEM_HEADER_HB2_MASK            GENMASK(23, 16)
#define PKT_EMP_SBTMEM_HEADER_HB1_MASK            GENMASK(15, 8)
#define PKT_EMP_SBTMEM_CONTENTS1          0x00000DE4
#define PKT_EMP_SBTMEM_BODY_PB1_0_MASK            GENMASK(15, 0)
#define PKT_EMP_SBTMEM_CONTENTS2          0x00000DE8
#define PKT_EMP_SBTMEM_BODY_PB7_5_MASK            GENMASK(31, 8)
#define PKT_EMP_SBTMEM_CONTENTS3          0x00000DEC
#define PKT_EMP_SBTMEM_BODY_PB11_8_MASK           GENMASK(31, 0)
#define PKT_EMP_SBTMEM_CONTENTS4          0x00000DF0
#define PKT_EMP_SBTMEM_BODY_PB15_12_MASK          GENMASK(31, 0)
#define PKT_EMP_SBTMEM_CONTENTS5          0x00000DF4
#define PKT_EMP_SBTMEM_BODY_PB19_16_MASK          GENMASK(31, 0)
#define PKT_EMP_SBTMEM_CONTENTS6          0x00000DF8
#define PKT_EMP_SBTMEM_BODY_PB23_20_MASK          GENMASK(31, 0)
#define PKT_EMP_SBTMEM_CONTENTS7          0x00000DFC
#define PKT_EMP_SBTMEM_BODY_PB27_24_MASK          GENMASK(31, 0)

#endif	/* _DWQP_FC_H_ */
