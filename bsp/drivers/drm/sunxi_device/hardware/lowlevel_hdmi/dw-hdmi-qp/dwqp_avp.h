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

#ifndef _DWQP_AVP_H_
#define _DWQP_AVP_H_

#include "dwqp_dev.h"

/**
 * @desc: dwqp audio set audio params api
 * @info: refer <struct shdmi_audio_info>
 * @return: 0 - success;
 *         -1 - failed;
 */
int dwqp_audio_set_info(struct shdmi_audio_info info);
/**
 * @desc: turn on audio functionality
 * @return: 0 for success, negative value for failure
 */
int dwqp_audio_on(void);

/**
 * @desc: get CEA video identification code (VIC)
 * @return: current CEA VIC value
 */
u32 dwqp_video_get_cea_vic(void);

/**
 * @desc: set video color format
 * @fmt: color format enum value
 * @return: 0 for success, negative value for failure
 */
int dwqp_video_set_color_fmt(enum dwqp_color_format_e fmt);

/**
 * @desc: fill timing information based on rate
 * @data: pointer to timing data structure
 * @rate: refresh rate
 * @return: 0 for success, negative value for failure
 */
int dwqp_video_filling_timing(struct shdmi_dtd_s *data, u32 rate);

/**
 * @desc: update video display information
 * @info: display configuration information
 * @return: 0 for success, negative value for failure
 */
int dwqp_video_info_update(disp_cfg_t *info);

/**
 * @desc: set video format by type and code
 * @type: video format type
 * @code: video format code
 * @return: 0 for success, negative value for failure
 */
int dwqp_video_set_vic_format(enum shdmi_video_fmt_e type, u32 code);

/**
 * @desc: set video packet flags
 * @flags: packet configuration flags
 * @return: 0 for success, negative value for failure
 */
int dwqp_video_set_packet(u8 flags);

/**
 * @desc: save AVP parameters
 * @save_cfg: destination to save parameters
 * @mode_cfg: source parameters to save
 */
void dwqp_avp_save_params(struct dwqp_avp_s *save_cfg, struct dwqp_avp_s *mode_cfg);

/**
 * @desc: set AVP to standby mode
 * @full_config: whether to perform full configuration
 * @return: 0 for success, negative value for failure
 */
int dwqp_avp_standby(bool full_config);

/**
 * @desc: configure AVP module
 */
void dwqp_avp_config(void);

/**
 * @desc: apply AVP reconfiguration
 */
void dwqp_avp_reconfig_apply(void);

/**
 * @desc: reconfigure AVP module
 */
void dwqp_avp_reconfig(void);

/**
 * @desc: set audio mute state
 * @cfg: mute configuration (true for mute, false for unmute)
 */
void dwqp_avp_set_mute(bool cfg);

/**
 * @desc: initialize AVP module
 * @return: 0 for success, negative value for failure
 */
int dwqp_avp_init(void);

/**
 * @desc: dump AVP information to buffer
 * @buf: buffer to save dumped information
 * @return: size of dumped information
 */
ssize_t dwqp_avp_dump(char *buf);

/**
 * @desc: get pixel clock frequency
 * @video: video configuration structure
 * @return: pixel clock frequency value
 */
u32 dwqp_video_get_pixel_clock(struct dwqp_video_s *video);

/**
 * @desc: get link clock frequency
 * @video: video configuration structure
 * @return: link clock frequency value
 */
u32 dwqp_video_get_link_clock(struct dwqp_video_s *video);

/**
 * @desc: update HDMI controller params
 */
void dwqp_hdmi_ctrl_update(void);

//FRL Link Training Configuration 0 Register
#define FLT_CONFIG0					0x00000160
#define FLT_CONFIG0_FFE_LEVELS_MASK			GENMASK(7, 0)
#define FLT_CONFIG0_NO_TIMEOUT_MASK			BIT(8)
#define FLT_CONFIG0_TFLT_MASK				GENMASK(16, 12)

//FRL Link Training Configuration 1 Register
#define FLT_CONFIG1					0x00000164
#define FLT_CONFIG1_LTP_LANE0_OVR_EN_MASK		BIT(0)
#define FLT_CONFIG1_LTP_LANE1_OVR_EN_MASK		BIT(1)
#define FLT_CONFIG1_LTP_LANE2_OVR_EN_MASK		BIT(2)
#define FLT_CONFIG1_LTP_LANE3_OVR_EN_MASK		BIT(3)
#define FLT_CONFIG1_LTP_ALL_LANES_OVR_EN_MASK		GENMASK(3, 0)
#define FLT_CONFIG1_LTP_LANE0_OVR_VALUE_MASK		GENMASK(7, 4)
#define FLT_CONFIG1_LTP_LANE1_OVR_VALUE_MASK		GENMASK(11, 8)
#define FLT_CONFIG1_LTP_LANE2_OVR_VALUE_MASK		GENMASK(15, 12)
#define FLT_CONFIG1_LTP_LANE3_OVR_VALUE_MASK		GENMASK(19, 16)
#define FLT_CONFIG1_LTP_LANE_OVR_VALUE_ALL_MASK     GENMASK(19, 4)

//FRL Link Training Configuration 2 Register
#define FLT_CONFIG2					0x00000168
#define FLT_CONFIG2_TXFFE_LANE0_OVR_EN_MASK		    BIT(0)
#define FLT_CONFIG2_TXFFE_LANE1_OVR_EN_MASK		    BIT(1)
#define FLT_CONFIG2_TXFFE_LANE2_OVR_EN_MASK		    BIT(2)
#define FLT_CONFIG2_TXFFE_LANE3_OVR_EN_MASK		    BIT(3)
#define FLT_CONFIG2_TXFFE_ALL_LANES_OVR_EN_MASK		GENMASK(3, 0)
#define FLT_CONFIG2_TXFFE_LANE0_OVR_VALUE_MASK		GENMASK(7, 4)
#define FLT_CONFIG2_TXFFE_LANE1_OVR_VALUE_MASK		GENMASK(11, 8)
#define FLT_CONFIG2_TXFFE_LANE2_OVR_VALUE_MASK		GENMASK(15, 12)
#define FLT_CONFIG2_TXFFE_LANE3_OVR_VALUE_MASK		GENMASK(19, 16)
#define FLT_CONFIG2_TXFFE_LANE_OVR_VALUE_ALL_MASK	GENMASK(19, 4)

//FRL Link Training Control Register
#define FLT_CONTROL					0x00000170
#define FLT_CONTROL_FLT_START_MASK			BIT(0)

//Video Interface Configuration 0 Register
#define VIDEO_INTERFACE_CONFIG0				0X00000800
#define VIDEO_INTERFACE_CONFIG0_OVR_EN_MASK		            BIT(0)
#define VIDEO_INTERFACE_CONFIG0_BYTE0_OVR_VAL_MASK	        GENMASK(3, 1)
#define VIDEO_INTERFACE_CONFIG0_BYTE1_OVR_VAL_MASK	        GENMASK(6, 4)
#define VIDEO_INTERFACE_CONFIG0_BYTE2_OVR_VAL_MASK	        GENMASK(9, 7)
#define VIDEO_INTERFACE_CONFIG0_BYTE3_OVR_VAL_MASK	        GENMASK(12, 10)
#define VIDEO_INTERFACE_CONFIG0_BYTE4_OVR_VAL_MASK	        GENMASK(15, 13)
#define VIDEO_INTERFACE_CONFIG0_BYTE5_OVR_VAL_MASK	        GENMASK(18, 16)
#define VIDEO_INTERFACE_CONFIG0_ENDIANNESS_OVR_VAL_MASK	    BIT(19)
#define VIDEO_INTERFACE_CONFIG0_HDMI_CD_OVR_VAL_MASK	    GENMASK(23, 20)
#define VIDEO_INTERFACE_CONFIG0_HDMI_FMT_OVR_VAL_MASK	    GENMASK(26, 24)
#define VIDEO_INTERFACE_CONFIG0_DSC_24bit_OVR_VAL_MASK	    BIT(27)
#define VIDEO_INTERFACE_CONFIG0_DSC_48bit_OVR_VAL_MASK	    BIT(28)

//Video Interface Configuration 1 Register
#define VIDEO_INTERFACE_CONFIG1				0x00000804
#define VIDEO_INTERFACE_CONFIG1_PREP_MASK		        GENMASK(3, 0)

//Video Interface Configuration 2 Register
#define VIDEO_INTERFACE_CONFIG2				0x00000808
#define VIDEO_INTERFACE_CONFIG2_FIFO_INIT_ON_OVF_MASK	BIT(0)
#define VIDEO_INTERFACE_CONFIG2_IPI_DESERIALIZER_MASK	BIT(4)

//Video Interface Control Register
#define VIDEO_INTERFACE_CONTROL				0x0000080C
#define VIDEO_INTERFACE_CONTROL_FIFO_CLEAR_MASK		BIT(0)

//Video Interface Status Register
#define VIDEO_INTERFACE_STATUS				0x00000814
#define VIDEO_INTERFACE_STATUS_IPI_FMT_MASK		    GENMASK(3, 0)
#define VIDEO_INTERFACE_STATUS_IPI_CD_MASK		    GENMASK(7, 4)
#define VIDEO_INTERFACE_STATUS_HDMI_CD_MASK		    GENMASK(11, 8)
#define VIDEO_INTERFACE_STATUS_HDMI_FMT_MASK		GENMASK(14, 12)
#define VIDEO_INTERFACE_STATUS_VESA_24bit_MASK		BIT(15)
#define VIDEO_INTERFACE_STATUS_VESA_48bit_MASK		BIT(16)
#define VIDEO_INTERFACE_STATUS_VSYNC_POL_MASK		BIT(17)
#define VIDEO_INTERFACE_STATUS_HSYNC_POL_MASK		BIT(18)

//Video Packing Config Register
#define VIDEO_PACKING_CONFIG				0x0000081C
#define VIDEO_PACKING_CONFIG_GCP_PHASE_MASK		BIT(0)

/*****************************************************************************
 *                                                                           *
 *                         Audio Interface Registers                         *
 *                                                                           *
 *****************************************************************************/
//Audio Interface Configuration 0 Register
#define AUDIO_INTERFACE_CONFIG0						0x00000820
#define AUDIO_INTERFACE_CONFIG0_INTERFACE_SELECT_MASK		            GENMASK(1, 0)
#define AUDIO_INTERFACE_CONFIG0_FIFO_INIT_ON_OVF_MASK		            BIT(2)
#define AUDIO_INTERFACE_CONFIG0_I2S_LINES_EN_MASK			            GENMASK(7, 4)
#define AUDIO_INTERFACE_CONFIG0_I2S_BPCUV_EN_MASK			            BIT(12)
#define AUDIO_INTERFACE_CONFIG0_I2S_BBIT_RIGHT_MASK			            BIT(13)
#define AUDIO_INTERFACE_CONFIG0_SPDIF_LINES_EN_MASK			            GENMASK(19, 16)
#define AUDIO_INTERFACE_CONFIG0_SPDIF_PAIR_SEL_MASK			            GENMASK(21, 20)
#define AUDIO_INTERFACE_CONFIG0_AUD_FORMAT_MASK				            GENMASK(26, 24)
#define AUDIO_INTERFACE_CONFIG0_PAI_FORMAT_OVR_EN_MASK			        BIT(26)
#define AUDIO_INTERFACE_CONFIG0_PAI_DISABLE_SAMPLE_PRESENT_LEFT_MASK	BIT(28)

//Audio Interface Configuration 1 Register
#define AUDIO_INTERFACE_CONFIG1						0x00000824
#define AUDIO_INTERFACE_CONFIG1_PAI_PAIR_LAYOUT_OVR_VAL_MASK		    GENMASK(15, 0)
#define AUDIO_INTERFACE_CONFIG1_PAI_PAIR_LAYOUT_OVR_EN_MASK		        BIT(16)
#define AUDIO_INTERFACE_CONFIG1_PAI_CHANNELSPREAD_DETECT_OVR_VAL_MASK	BIT(18)
#define AUDIO_INTERFACE_CONFIG1_PAI_CHANNELSPREAD_DETECT_OVR_EN_MASK	BIT(19)
#define AUDIO_INTERFACE_CONFIG1_PAI_CHANNELSPREAD_THRESH_OVR_VAL_MASK	GENMASK(27, 20)
#define AUDIO_INTERFACE_CONFIG1_PAI_CHANNELSPREAD_THRESH_OVR_EN_MASK	BIT(28)

//Audio Interface Control 0 Register
#define AUDIO_INTERFACE_CONTROL						0x0000082C
#define AUDIO_INTERFACE_CONTROL_FIFO_CLR_MASK				BIT(0)

//Audio Interface Status Register
#define AUDIO_INTERFACE_STATUS						0x00000834
#define AUDIO_INTERFACE_STATUS_PAIR_LAYOUT_MASK				    GENMASK(15, 0)
#define AUDIO_INTERFACE_STATUS_PAI_FORMAT_MASK				    GENMASK(18, 16)
#define AUDIO_INTERFACE_STATUS_PAI_CHANNELSPREAD_DETECTED_MASK	BIT(19)
#define AUDIO_INTERFACE_STATUS_SPDIF_LINE0_LOCK_MASK			BIT(20)
#define AUDIO_INTERFACE_STATUS_SPDIF_LINE1_LOCK_MASK			BIT(21)
#define AUDIO_INTERFACE_STATUS_SPDIF_LINE2_LOCK_MASK			BIT(22)
#define AUDIO_INTERFACE_STATUS_SPDIF_LINE3_LOCK_MASK			BIT(23)

//Video Monitor Config 0 Register
#define VM_CONFIG0					0x00000880
#define VM_CONFIG0_IRQ_HTOTAL_EN_MASK			BIT(0)
#define VM_CONFIG0_IRQ_HFRONT_EN_MASK			BIT(1)
#define VM_CONFIG0_IRQ_HSYNC_EN_MASK			BIT(2)
#define VM_CONFIG0_IRQ_HBACK_EN_MASK			BIT(3)
#define VM_CONFIG0_IRQ_HACTIVE_EN_MASK			BIT(4)
#define VM_CONFIG0_IRQ_VTOTAL_EN_MASK			BIT(5)
#define VM_CONFIG0_IRQ_VFRONT_EN_MASK			BIT(6)
#define VM_CONFIG0_IRQ_VSYNC_EN_MASK			BIT(7)
#define VM_CONFIG0_IRQ_VBACK_EN_MASK			BIT(8)
#define VM_CONFIG0_IRQ_VACTIVE_EN_MASK			BIT(9)

//Video Monitor Statuc 0 Register
#define VM_STATUS0					0x00000884
#define VM_STATUS0_HFRONT_MASK				GENMASK(15, 0)
#define VM_STATUS0_HSYNC_MASK				GENMASK(31, 16)

//Video Monitor Statuc 1 Register
#define VM_STATUS1					0x00000888
#define VM_STATUS1_HBACK_MASK				GENMASK(15, 0)
#define VM_STATUS1_HBLANK_MASK				GENMASK(31, 16)

//Video Monitor Statuc 2 Register
#define VM_STATUS2					0x0000088C
#define VM_STATUS2_HACTIVE_MASK				GENMASK(15, 0)
#define VM_STATUS2_HTOTAL_MASK				GENMASK(31, 16)

//Video Monitor Statuc 3 Register
#define VM_STATUS3					0x00000890
#define VM_STATUS3_VFRONT_MASK				GENMASK(15, 0)
#define VM_STATUS3_VSYNC_MASK				GENMASK(31, 16)

//Video Monitor Statuc 4 Register
#define VM_STATUS4					0x00000894
#define VM_STATUS4_VBACK_MASK				GENMASK(15, 0)
#define VM_STATUS4_VBLANK_MASK				GENMASK(31, 16)

//Video Monitor Statuc 5 Register
#define VM_STATUS5					0x00000898
#define VM_STATUS5_VACTIVE_MASK				GENMASK(15, 0)
#define VM_STATUS5_VTOTAL_MASK				GENMASK(31, 16)

//Video Monitor Statuc 6 Register
#define VM_STATUS6					0x0000089C
#define VM_STATUS6_ALT_DETECT_MASK			BIT(0)
#define VM_STATUS6_ILACE_DETECT_MASK		BIT(1)

#endif /* _DWQP_AVP_H_ */
