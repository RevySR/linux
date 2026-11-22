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
#ifndef _THDMIRX_DRIVER_H_
#define _THDMIRX_DRIVER_H_

#include "../include/display_datatype.h"
#include "../sunxi_hdmirx_system.h"
#include "../core/sunxi_hdmirx_core_packet.h"

// HDCP22 reauth
#define HDCP22_REAUTH_TIMEOUT_TICK_MS (500)
// HDCP14 reauth
#define HDCP14_REAUTH_TIMEOUT_TICK_MS (1000)
#define KSVSIZE   5

// port ID
typedef enum _tagHDMIPortID {
	HDMI_PORT1 = 1,
	HDMI_PORT2,
	HDMI_PORT3,
} HDMIPortID_e;

typedef enum _tagMCUPortID {
	MCU_PORT1 = 0,
	MCU_PORT2,
	MCU_PORT3,
} MCUPortID_e;

typedef struct _tagHDMIPortMap {
	TSourceId display_source_id;
	HDMIPortID_e hdmi_port_id;
	MCUPortID_e mcu_port_id;
} HDMIPortMap_t;

/*
enum _tagHDMI_PORT {
	HDMI1_PORT,
	HDMI2_PORT,
	HDMI3_PORT,
	HDMI_PORT_NUM_MAX,
	HDMI_PORT_INVALID = HDMI_PORT_NUM_MAX,
} HDMI_PORT;
*/
//#define HDMI_PORT_NUM	3

#define HDMI_PORT_NUM HDMI_PORT2

typedef enum _tagLinkBaseID {
	LinkBaseID_0,
	LinkBaseID_1,
	LinkBaseID_2,
	LinkBaseID_3,
	LinkBaseID_Max,
	LinkBaseID_Invalid,
} LinkBaseID_e;

typedef enum _tagOutputChannelPath {
	OutputChannelMode_Default,
	OutputChannelMode_EDR_LL,
} OutputChannelPath_e;

// message type
typedef enum _eHdmiRxMsgID {
	MSG_INVALID = -1,

	// common message
	MSG_HDMIRX_COMMON_BEGIN = 0,
	MSG_HDMIRX_COMMON_SET_SIGNAL = 1,
	MSG_HDMIRX_COMMON_END,

	// hdmi related interrupts
	MSG_HDMIRX_INTR_BEGIN = 0x1000,
	MSG_HDMIRX_INTR_PHY_LOCKED = 0x1001,
	MSG_HDMIRX_INTR_PHY_UNLOCKED = 0x1002,
	MSG_HDMIRX_INTR_DVI_LOCKED = 0x1003,
	MSG_HDMIRX_INTR_HDMI_LOCKED = 0x1004,
	MSG_HDMIRX_INTR_PHY_INT_FREQ_DET = 0x1005,
	MSG_HDMIRX_INTR_VTOTAL_CHANGED = 0x1006,

	// packet related interrupts
	MSG_HDMIRX_INTR_PKT_LOCKED = 0x2000,
	MSG_HDMIRX_INTR_PKT_UNLOCKED = 0x2001,
	MSG_HDMIRX_INTR_PKT_DIFF_VSI_LLC = 0x2002,
	MSG_HDMIRX_INTR_PKT_DIFF_GCP = 0x2003,
	MSG_HDMIRX_INTR_PKT_DIFF_SPDI = 0x2004,
	MSG_HDMIRX_INTR_PKT_DIFF_AVI = 0x2005,
	MSG_HDMIRX_INTR_PKT_DIFF_AI = 0x2006,
	MSG_HDMIRX_INTR_PKT_DIFF_ACR = 0x2007,
	MSG_HDMIRX_INTR_PKT_DIFF_ACP = 0x2008,
	MSG_HDMIRX_INTR_PKT_DIFF_GP2 = 0x2009,

	// audio related interrupts
	MSG_HDMIRX_INTR_AUDIO_CS_DIFF = 0x3000,
	MSG_HDMIRX_INTR_AUDIO_FIFO_UNDERRUN = 0x3001,
	MSG_HDMIRX_INTR_AUDIO_FIFO_OVERRUN = 0x3002,
	MSG_HDMIRX_INTR_AUDIO_CHECKSUM_ERROR = 0x3003,
	MSG_HDMIRX_INTR_AUDIO_STATUS_BIT_ERROR = 0x3004,
	MSG_HDMIRX_INTR_AUDIO_NO_ASP = 0x3005,
	MSG_HDMIRX_INTR_AUDIO_PLL_LOCKED = 0x3006,
	MSG_HDMIRX_INTR_END,

	// HDCP related interrupts
	MSG_HDCPRX_INTR_BEGIN = 0x4000,
	MSG_HDCPRX_INTR_AKSV_UPDATED = 0x4001,
	MSG_HDCPRX_INTR_ENC_STOP = 0x4002,
	MSG_HDCPRX_INTR_HDCP22_BCH50_ERROR = 0x4003,
	MSG_HDCPRX_INTR_HDCP14_BCH_ERROR = 0x4004,
	MSG_HDCPRX_INTR_END,

	// MULTI-VIEW message
	MSG_HDMIRX_MULTIVIEW_BEGIN = 0x5000,
	MSG_HDMIRX_MULTIVIEW_END,

	MSG_MAX,
} eHdmiRxMsgID;

typedef enum {
	SPIDF_ARC0 = 0,  // AW choose this path for arc
	SPIDF_IN1,
} ARCTXPath_e;

typedef struct _Edid_state {
	bool bEdidDataReady; // 1: EDID data ready, 0: no EDID data, must download from ARM
	bool bEdidRamReady;  // 1: EDID SRAM ready, 0: EDID SRAM is empty, 1: EDID SRAM is filled with data
	u8 ucEdidHdmi20Setting; // Bit3: HDMI4 use HDMI2.0, Bit2: HDMI3, Bit1: HDMI2, Bit0: HDMI1.
} Edid_state;

typedef struct _THdcp14Info {
	u8 aksv[KSVSIZE];
	u8 bksv[KSVSIZE];
	bool hdcpkey;
	bool auth;
} THdcp14Info;

// base
void hdmirx_hw_set_regbase(uintptr_t reg_base_vs, uintptr_t reg_hdmirx_top);
extern void hdmirx_video_hw_set_regbase(uintptr_t reg_base);
extern void hdmirx_audio_hw_set_regbase(uintptr_t reg_base);

//hpd
extern void hdmirx_hw_send_hpd_cmd(u8 cmd, u8 PortID);
extern u8 HDMIPortMapToMCU(u8 PortID);
extern HDMIPortMap_t *hdmirx_hw_get_portmap(void);
extern bool hdmirx_hw_getport_hpdstate(u8 port_id);

// hdcp1.4
extern void hdmirx_hw_hdcp14_enable_aksv_isr(void);
extern bool hdmirx_hw_hdcp14_loadkey(void);
extern void hdmirx_hw_hdcp14_isr_handle_bylink(u8 port_id, bool *pAuthResult);
extern void hdmirx_hw_hdcp14_reauth_req(bool isReAuth);
extern void hdmirx_hw_hdcp14_reloadkey(void);
extern void hdmirx_hw_hdcp14_get_status(THdcp14Info *pHdcp14Info);

// hdmi2.2
extern void hexStringToByteArray(const char *hexString, unsigned char *byteArray);
extern void HdmiRx_HDCP22_Enable(bool isEnable);
extern void HdmiRx_HDCP22_ReceiveMsg_ByLink(u8 *pMsg, u32 *pLength);
extern bool HdmiRx_HDCP22_SendMsg_ByLink(u8 *pMsg, u32 size, u32 timeout);
extern bool HdmiRx_HDCP22_GetSendMsgState(void);
extern void HdmiRx_HDCP22_SessionKeyChanged(unsigned char *key, unsigned char *riv);
extern void HdmiRx_ClearHDCPState(void);
extern void HdmiRx_HDCP22_ResetDDCSendRegister(void);
extern void HdmiRx_HDCP22_ReAuthReq(bool isReAuth);
extern void HdmiRx_HDCP22_BCH_ErrorCount_Reset(void);

// data path(ddc/tmds)
extern void hdmirx_hw_mac_init(void);
extern void hdmirx_hw_phy_init(void);
extern void hdmirx_hw_port_select(u8 port_id);
extern void hdmirx_hw_phy_set_output_channel(u8 mode);
extern void hdmirx_hw_scdc_reset(void);
extern void hdmirx_hw_phy_reset(void);
extern void hdmirx_hw_video_enable_output(bool isEnable);
extern void hdmirx_hw_audio_enable_output(bool isEnable);
extern void hdmirx_hw_audiofifo_flush(void);
extern u8 hdmirx_hw_get_avmute_state(void);
extern void hdmirx_hw_sync_enable_output(bool isEnable);
extern void hdmirx_hw_mvtop_icg_enable(u8 port_id, bool isEnable);
extern void hdmirx_video_hw_toggle_pd_idclk_reset(void);
extern void hdmirx_hw_set_arc_enable(bool bOn);

// statemachine
extern bool hdmirx_hw_getport_5vstate(u8 PortID);
extern bool hdmirx_hw_getport_signal_valid(void);
extern bool hdmirx_hw_getport_phycdrlock(void);
extern void hdmirx_hw_sm_sleep_pre_action(void);
extern void hdmirx_hw_sm_idle_pre_action(void);
extern void hdmirx_hw_sm_active_pre_action(void);
extern void hdmirx_hw_sm_running_pre_action(void);
extern void hdmirx_hw_isr_enable(bool isEnable);

// video
extern bool hdmirx_video_hw_get_vrrmode(void);
extern void hdmirx_video_hw_get_timing_param(void *pTimingData, void *pCtx);
extern bool hdmirx_video_hw_tmds_freqdetect(void *pVideoCtx);
extern void hdmirx_video_hw_update_hdmimode(u8 video_mode, void *pVideoCtx);
extern void hdmirx_video_hw_set_vrrmode(bool isEnterVRR);
extern bool hdmirx_video_hw_is_interlace(void);
extern void hdmirx_video_hw_update_pixel_repetition(u8 PixelRepetition);
extern void hdmirx_video_hw_update_colorspace_model(eHdmiRxColorFmt color_format);
extern void hdmirx_video_hw_scdc_detect(void *pSCDCContex);
extern bool HdmiRx_Video_ScrambleState(u32 scdc_base);
extern void HdmiRx_Video_MVSpecialCase_Cfg(u32 base, bool above3G);

// audio
extern void hdmirx_audio_hw_power_down_apll(void);
extern void hdmirx_audio_hw_power_up_apll(void);
extern bool hdmirx_audio_hw_calculate_divider_settings(void *pAudioCtx, void *pSTRetParams);
extern bool hdmirx_audio_hw_init_apll(void *pAudioContex);
extern bool hdmirx_audio_hw_update_apll(void *pAudioCtx);
extern bool hdmirx_audio_hw_reset_apll(void);
extern bool hdmirx_audio_hw_set_apll(void *pAudioContext);
extern bool hdmirx_audio_hw_get_fs_from_apll(void *pAudioContext);
extern bool hdmirx_audio_hw_get_n_cts(void *pAudioContext);
extern bool hdmirx_audio_hw_get_fs_from_cs(void *pAudioContext);
extern bool hdmirx_audio_hw_reset_audio_block(void *pAudioContext);
extern void hdmirx_audio_hw_hbr_patch(u8 audio_type);
extern u8 hdmirx_audio_hw_get_type(void);
extern void hdmirx_audio_hw_i2s_enable_output(bool isEnable);
extern void hdmirx_audio_hw_pd_reset(void);

// packet
extern bool hdmirx_hw_packet_read(eHdmiRxPacketType type, ThdmiRxPacket *pPacket);
extern bool hdmirx_hw_packet_readgen1(eHdmiRxPacketType type, ThdmiRxPacket *pPacket);
extern bool hdmirx_hw_packet_readgen2(eHdmiRxPacketType type, ThdmiRxPacket *pPacket);

// ISR
extern void hdmirx_hw_scan_isr(u8 PortID);

//hdcp
extern void hdmirx_hw_reset_hdcp_ddc(void);

// EQ
extern void hdmirx_hw_mv_lib_eq_init(void);
extern void hdmirx_hw_set_eq_init(u32 *ptmp);
void hdmirx_hw_get_eq_init(u32 *ptmp);
extern void hdmirx_hw_eq_init(void);
extern void hdmirx_hw_aec_update(bool b6G);
extern void hdmirx_hw_aec_enable(bool bEnable);
extern void hdmirx_hw_fixed_eq_update(u16 wEQ);

// display module
// ----------------  SVP Pages ------------------------------
// TODO: should be removed. use in hdmi
extern u8 DisplayModule_GetAllPort_5VState(void);

//hdmi_top
extern void hdmirx_hw_set_hdmirxtop_cfg(void);

//V_INCAP
extern void hdmirx_hw_set_vincap_enable(void);
extern void hdmirx_hw_set_vincap_bybass(bool b_interlace);
extern void hdmirx_hw_set_vincap_cfg(TSignalTiming timing);

#endif /* _THDMIRX_DRIVER_H_ */
