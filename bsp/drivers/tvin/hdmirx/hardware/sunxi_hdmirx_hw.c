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
#include<linux/timer.h>
#include <linux/sched.h>
#include <linux/delay.h>

#include "sunxi_hdmirx_hw.h"
#include "sunxi_hdmirx_hw_edid.h"
#include "sunxi_hdmirx_ip_reg.h"
#include "sunxi_hdmirx_mv_reg.h"
#include "../sunxi_hdmirx_define.h"
#include "../sunxi_hdmirx_system.h"
#include "../hdcp22/sunxi_hdmirx_hdcp22_protocol.h"
#include "../core/sunxi_hdmirx_core_event.h"
#include "../core/sunxi_hdmirx_core_portctx.h"
#include "../core/sunxi_hdmirx_core_display.h"

//extern int sunxi_arisc_rpm_send(uint8_t type, uint8_t length, const uint8_t *pdata);

// hdmi interrupts request mask
#define HDMI_INT_REQ_MASK (HDMI_MSK_DVI_LOCKED | HDMI_MSK_HDMI_LOCKED | HDMI_MSK_PKT_LOCKED | HDMI_MSK_PHY_UNLOCKED)

// audio interrupts request mask
#define AUDIO_INT_REQ_MASK (AD_MSK_CS_DIFF | AD_MSK_FIFO_UNDERRUN | AD_MSK_FIFO_OVERRUN | AD_MSK_PLL_LOCKED)

// audio error interrupts request mask
#define AUDIO_ERROR_INT_REQ_MASK (ADERR_MSK_CHECK_SUM | ADERR_MSK_STATUS_BIT | ADERR_MSK_NO_ASP)

// packet diff 3 interrupts request mask
#define PACKET_DIFF_INT_REQ_MASK_3 (PKT_DIFF_MSK_VSI_LLC | PKT_DIFF_MSK_GCP | PKT_DIFF_MSK_ACP | PKT_DIFF_MSK_GP2)

// packet diff 4 interrupts request mask
#define PACKET_DIFF_INT_REQ_MASK_4 (PKT_DIFF_MSK_VSI | PKT_DIFF_MSK_SPDI | PKT_DIFF_MSK_AVI | PKT_DIFF_MSK_AI | PKT_DIFF_MSK_ACR)

// HDCP2.2 BCH error interrupts request mask
#define HDCP22_BCH_INT_REQ_MASK (ADERR_MSK_BCH | ADERR_MSK_BCH_HDCP22)

#define SHARE_REGISTER_WITH_MCU 0x19B00008
#define CMD_SEND_MASK _BIT31_
#define CMD_VALUE_MASK 0xFF

#define KEY_READY_TIMEOUT 50

#define MAINLINK_0_EN_MASK (MVPORT_EN_INST_0_OUTPUT | MVPORT_EN_INST_0_INPUT)
#define MAINLINK_1_EN_MASK (MVPORT_EN_INST_1_OUTPUT | MVPORT_EN_INST_1_INPUT)

#define AEC_TAB_HDMI14 0
#define AEC_TAB_HDMI22 1
#define AEC_TAB_CNT 2
#define AEC_DATA_CNT 4
static u32 AEC_DB_TV303[AEC_TAB_CNT][AEC_DATA_CNT] = {
	{0x00, 0x04, 0x36c, 0x2a},     // AEC_TAB_HDMI14
	{0x3a6, 0x3a6, 0x3a6, 0x3a6}  // update hdmi2.0 for union2
};

// Default hdmi port map
static HDMIPortMap_t HDMIPortMap[HDMI_PORT_NUM] = {
	{kSourceId_HDMI_1, HDMI_PORT1, MCU_PORT2},
	{kSourceId_HDMI_2, HDMI_PORT2, MCU_PORT1}
};

static const u8 ICG_PORT_ADDR[4] = {
	MVTOP_ICG_CONTROL_1,
	MVTOP_ICG_CONTROL_4,
	MVTOP_ICG_CONTROL_8,
	MVTOP_ICG_CONTROL_11
};

static bool mb_no_asp_rec;

void hdmirx_hw_set_regbase(uintptr_t reg_base_vs, uintptr_t reg_hdmirx_top)
{
	vs_base = reg_base_vs;
	link_base = reg_base_vs + 0x40000;
	phy_base = reg_base_vs + 0x800;
	audio_pll_base = reg_base_vs + 0x80000;
	vincap_base = reg_base_vs + 0xc0000;
	hdmirx_top = reg_hdmirx_top;
}

void hdmirx_hw_set_hdmirxtop_cfg(void)
{
	hdmirx_writereg_u32(hdmirx_top + HDMIRX_CLOCK_GATING_CTR_REG, 0x00110103);
	hdmirx_writereg_u32(hdmirx_top + HDMIRX_RESET_CTR_REG, 0x00110103);
	hdmirx_writereg_u32(hdmirx_top + HDMIRX_RESET_CTR_REG, 0x0);
	hdmirx_writereg_u32(hdmirx_top + HDMIRX_RESET_CTR_REG, 0x00110103);
	hdmirx_writereg_u32(hdmirx_top + HDMIRX_PHY_CONTROL_REG, 0x440);
	hdmirx_writereg_u32(hdmirx_top + HDMIRX_INTERRUPT_ENABLE_CTR_REG, 0x3);
}

void hdmirx_hw_set_vincap_enable(void)
{
	write_regmask_u32(vincap_base + COMMON_0, REG_VALUE_LOAD_EN, REG_VALUE_LOAD_EN);
	write_regmask_u32(vincap_base + COMMON_0, REG_RSTN_CAP, REG_RSTN_CAP);
	write_regmask_u32(vincap_base + COMMON_0, REG_CLK_EN, REG_CLK_EN);
	write_regmask_u32(vincap_base + DATA_SYNC_6, REG0_FLD_DETECT_EN, REG0_FLD_DETECT_EN);
	write_regmask_u32(vincap_base + DATA_SYNC_6, REG0_FLD_MANUAL_INVERT, REG0_FLD_MANUAL_INVERT);
}

void hdmirx_hw_set_vincap_bybass(bool b_interlace)
{
	video_info("%s:b_interlace = %d\n", __func__, b_interlace);
	if (b_interlace) {
		write_regmask_u32(vincap_base + DATA_SYNC_6, REG0_FLD_BYP_DET, 0);
	} else {
		write_regmask_u32(vincap_base + DATA_SYNC_6, REG0_FLD_BYP_DET, REG0_FLD_BYP_DET);
	}
}

void hdmirx_hw_set_vincap_cfg(TSignalTiming timing)
{
	write_regmask_u32(vincap_base + DATA_SYNC_3, REG0_VW_START, timing.vde_start << 16);
	write_regmask_u32(vincap_base + DATA_SYNC_3, REG0_VW_WIDTH, timing.v_active);
	write_regmask_u32(vincap_base + DATA_SYNC_4, REG0_HW_START, (timing.hde_start - 9) << 16);
	write_regmask_u32(vincap_base + DATA_SYNC_4, REG0_hW_WIDTH, timing.h_active);
	write_regmask_u32(vincap_base + DATA_SYNC_5, REG0_SYNC_GEN, REG0_SYNC_GEN);
	write_regmask_u32(vincap_base + DATA_SYNC_5, REG0_V_START, 7 << 24);
	write_regmask_u32(vincap_base + DATA_SYNC_5, REG0_H_START, 2 << 16);
	write_regmask_u32(vincap_base + DATA_SYNC_5, REG0_V_WIDTH, 2 << 12);
	write_regmask_u32(vincap_base + DATA_SYNC_5, REG0_H_WIDTH, 8 << 8);

	write_regmask_u32(vincap_base + DATA_SYNC_7, REG0_FLD_DETECT_HDE_START, (timing.h_total / 3) <<16);
	write_regmask_u32(vincap_base + DATA_SYNC_7, REG0_FLD_DETECT_HDE_WIDTH, timing.h_total/3);
}

void hdmirx_hw_send_hpd_cmd(u8 cmd, u8 PortID)
{
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
	event_info("%s: port%d cmd=%d tick=%d\n", __func__, PortID, cmd, get_current_tick());
	hdmirx_hw_edid_hotplug_handler(cmd, PortID - 1);
#endif

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARISC)
	McuCommParam_t Package;
	memset(&Package, 0, sizeof(McuCommParam_t));
	Package.Buffer[0] = HDMI_TO_MCU_SET_PARAMETER;
	Package.Buffer[1] = HDMI_PARAM_CMD_HOTPLUG;
	Package.Buffer[2] = PortID - 1;
	Package.Buffer[3] = cmd;
	Package.BufLen = 4;
	sunxi_arisc_rpm_send(0, (u8)Package.BufLen, Package.Buffer);
#endif
}

//HDCP1.4
void hdmirx_hw_hdcp14_enable_aksv_isr(void)
{
	if ((hdmirx_readreg_u8(link_base + HDCP_INT_MASK) & HDCP_MASK_AKSV_UPDATED) != HDCP_MASK_AKSV_UPDATED) {
		write_regmask_u8(link_base + HDCP_INT_MASK, HDCP_MASK_AKSV_UPDATED, HDCP_MASK_AKSV_UPDATED);
	}
}

bool hdmirx_hw_hdcp14_loadkey(void)
{
	u32 t0;
	u8 data;

	if (hdmirx_readreg_u8(link_base + HDCP_MEMORY_CONTROL_1) & KEY_READY) {
		hdcp_info("%s: HDCP1.4 key has been loaded!\n", __func__);
		return true;
	}

	hdmirx_writereg_u8(link_base + HDCP_MEMORY_CONTROL_1, LOAD_HDCP_KEY | USE_KSV1);
	t0 = get_current_tick();

	do {
		if (get_current_tick() - t0 > KEY_READY_TIMEOUT) {
			hdmirx_err("%s(), time out!\n", __FUNCTION__);
			return false;
		}
		data = hdmirx_readreg_u8(link_base + HDCP_MEMORY_CONTROL_1);
	} while (!(data & KEY_READY));
	hdcp_info("%s: HDCP1.4 key has been loaded!\n", __func__);

	return true;
}

void hdmirx_hw_hdcp14_reloadkey(void)
{
	write_regmask_u8(link_base + SYSTEM_CONTROL_3, SYSTEM_PD_HKEY, SYSTEM_PD_HKEY);
	write_regmask_u8(link_base + SYSTEM_CONTROL_3, SYSTEM_PD_HKEY, 0);
	hdmirx_writereg_u8(link_base + HDCP_MEMORY_CONTROL_1, LOAD_HDCP_KEY | USE_KSV1);
}

void hdmirx_hw_hdcp14_isr_handle_bylink(u8 PortID, bool *pAuthResult)
{
	u8 val;
	val = hdmirx_readreg_u8(link_base + INTERRUPT_REASON_REGISTER);
	if (!(val & HDCP_INT)) {
		return;
	}

	val = hdmirx_readreg_u8(link_base + HDCP_INTERRUPT_REASON);
	hdmirx_writereg_u8(link_base + HDCP_INTERRUPT_REASON, val);

	// Aksv written by source interrupt
	if (val & HDCP_INT_AKSV_UPDATED) {
		write_regmask_u8(link_base + EDID_ACCESS_CONTROL, SEL_HDCP22_DEFAULT_OFFSET, 0);

		write_regmask_u8(link_base + HDCP22_SELECT, _BIT2_, 0);
		write_regmask_u8(link_base + HDCP22_UPDATE_KEY, HDCP22_AUTHENTICATED, 0);
		// decryption stop interrupt or aksv updated interrupt
		// clear force the RI error bit
		hdmirx_writereg_u8(link_base + HDCP_CONTROL, 0);
		*pAuthResult = true;
		//hdmirx_inf("%s: port%d HDCP1.4 Pass!", __func__, PortID);
	}

	// Decryption stop interrupt
	if (val & HDCP_INT_ENC_DIS) {
		// decryption stop interrupt or aksv updated interrupt
		// clear force the RI error bit
		hdmirx_writereg_u8(link_base + HDCP_CONTROL, 0);
	}
	return;
}

void hdmirx_hw_hdcp14_reauth_req(bool isReAuth)
{
	write_regmask_u8(link_base + HDCP_CONTROL, FORCE_RI_ERR, (isReAuth) ? FORCE_RI_ERR : 0);
}

void hdmirx_hw_hdcp14_get_status(THdcp14Info *pHdcp14Info)
{
	int i = 0;
	u8 data = 0;

	for (i = 0; i < KSVSIZE; i++) {
		pHdcp14Info->aksv[i] = hdmirx_readreg_u8(link_base + AKSV0 + i);
		pHdcp14Info->bksv[i] = hdmirx_readreg_u8(link_base + BKSV0 + i);
	}

	pHdcp14Info->hdcpkey = hdmirx_readreg_u8(link_base + HDCP_MEMORY_CONTROL_1) == 0x45 ? true : false;
	data = hdmirx_readreg_u8(link_base + HDCP_STATUS);
	pHdcp14Info->auth = (data & HDCP_AUTH) == HDCP_AUTH;
}

//HDCP2.2
void hexStringToByteArray(const char *hexString, unsigned char *byteArray)
{
	size_t i;
	size_t byteLen;
	size_t len = strlen(hexString);

	if (len % 2 != 0) {
		return;
	}

	byteLen = len / 2;
	for (i = 0; i < byteLen; ++i) {
		sscanf(hexString + 2 * i, "%2hhx", &byteArray[i]);
	}
}

void HdmiRx_HDCP22_Enable(bool isEnable)
{
	if (isEnable) {
		write_regmask_u8(link_base + HDCP2VERSION, HDCP22_ENABLE, HDCP22_ENABLE);
		hdmirx_writereg_u8(link_base + HDCP_22_Power, HDCP22_CONTROL_RE_RCV);
		write_regmask_u8(link_base + HDCP_22_RX_Message_Control_3, HDCP22_I2CRX_RESET_WPTR | HDCP22_I2CRX_RESET_RPTR,
							HDCP22_I2CRX_RESET_WPTR | HDCP22_I2CRX_RESET_RPTR);
	} else {
		write_regmask_u8(link_base + HDCP2VERSION, HDCP22_ENABLE, ~HDCP22_ENABLE);
		hdmirx_writereg_u8(link_base + HDCP_22_Power, ~HDCP22_CONTROL_RE_RCV);
	}
}

void HdmiRx_HDCP22_ReceiveMsg_ByLink(u8 *pMsg, u32 *pLength)
{
	//hdcp_info("%s: pMsg[0] = %x  pLength = %d\n", __func__, pMsg[0], *pLength);
	unsigned int i = 0;
	u8 Control_1 = 0, Control_2 = 0;
	u32 msgSize = 0;

	if (!(hdmirx_readreg_u8(link_base + HDCP_22_INTERRUPT_REASON) & HDCP22_I2CRX_INT_MESSAGE_RCVED))
		return;

	write_regmask_u8(link_base + HDCP_22_INTERRUPT_REASON, HDCP22_I2CRX_INT_MESSAGE_RCVED, HDCP22_I2CRX_INT_MESSAGE_RCVED);

	Control_1 = hdmirx_readreg_u8(link_base + HDCP_22_RX_Message_Control_1);
	Control_2 = hdmirx_readreg_u8(link_base + HDCP_22_RX_Message_Control_2);

	msgSize = Control_1 | ((Control_2 & HDCP22_I2CRX_LENGTH_8_9) << 8);

	for (i = 0; i < msgSize; i++) {
		pMsg[i] = hdmirx_readreg_u8(link_base + HDCP_22_MESSAGE_UNLOAD_WINDOW);
	}

	write_regmask_u8(link_base + DDC_BUS_CONTROL, CLR_HDCP22_PKT_LEN, CLR_HDCP22_PKT_LEN);
	write_regmask_u8(link_base + DDC_BUS_CONTROL, CLR_HDCP22_PKT_LEN, ~CLR_HDCP22_PKT_LEN);

	write_regmask_u8(link_base + HDCP_22_RX_Message_Control_3, HDCP22_I2CRX_RESET_RPTR, HDCP22_I2CRX_RESET_RPTR);
	*pLength = msgSize;
}

void HdmiRx_ClearHDCPState(void)
{
	write_regmask_u8(link_base + HDCP22_UPDATE_KEY, HDCP22_AUTHENTICATED, ~HDCP22_AUTHENTICATED);
	hdmirx_writereg_u8(link_base + HDCP22_SELECT, AUTO_SEL_HDCP22);
	write_regmask_u8(link_base + EDID_ACCESS_CONTROL, SEL_HDCP22_DEFAULT_OFFSET, SEL_HDCP22_DEFAULT_OFFSET);
}

void HdmiRx_HDCP22_SessionKeyChanged(unsigned char *key, unsigned char *riv)
{
	int i = 0;
	if (!key || !riv)
		return;

	for (i = 0; i < SESSIONKEY_SIZE; i++) {
		hdmirx_writereg_u8(link_base + HDCP_22_SESSION_KEY_0 + i, *(key + SESSIONKEY_SIZE - 1 - i));
	}
	for (i = 0; i < RIV_SIZE; i++) {
		hdmirx_writereg_u8(link_base + HDCP_22_RANDOM_IV_0 + i, *(riv + RIV_SIZE - 1 - i));
	}
	write_regmask_u8(link_base + HDCP22_UPDATE_KEY, (HDCP22_UPDATE_AES_KEY | HDCP22_UPDATE_RIV),
					(HDCP22_UPDATE_AES_KEY | HDCP22_UPDATE_RIV));

	write_regmask_u8(link_base + HDCP22_UPDATE_KEY, HDCP22_AUTHENTICATED, HDCP22_AUTHENTICATED);
}

void HdmiRx_HDCP22_ResetDDCSendRegister(void)
{
	// reset last I2C state
	write_regmask_u8(link_base + HDCP_22_INTERRUPT_REASON, HDCP22_I2CRX_INT_MESSAGE_SENT, HDCP22_I2CRX_INT_MESSAGE_SENT);
	hdmirx_writereg_u8(link_base + HDCP2RXSTATUS_1, 0);
	write_regmask_u8(link_base + HDCP2RXSTATUS_2, HDCP22_MESSAGE_SIZE, 0);
	write_regmask_u8(link_base + HDCP_22_RX_Message_Control_3, HDCP22_I2CRX_RESET_WPTR, HDCP22_I2CRX_RESET_WPTR);
}

bool HdmiRx_HDCP22_SendMsg_ByLink(u8 *pMsg, u32 size, u32 timeout)
{
	u32 i = 0;
	bool bKsvReadyMsg;
	u8 ulength = size & 0xFF;
	u8 ulengthH = (size >> 8) & 0x3;
	u32 dwtimeticket, dwTimeIDLEticket = 0;
	bool bI2CIDLE = false;
	bool ret = true;

	if (!pMsg)
		return false;
	if (size & 0xFC00) {
		hdmirx_err("Message sent length is too long :%d\n", size);
		return false;
	}

	bKsvReadyMsg = (REP_AUTH_SEND_RXID_LIST == *pMsg) ? true : false;

	if (bKsvReadyMsg)
		write_regmask_u8(link_base + HDCP2RXSTATUS_2, HDCP22_READY, HDCP22_READY);

	for (i = 0; i < size; i++) {
		hdmirx_writereg_u8(link_base + HDCP_22_MESSAGE_LOAD_WINDOW, *(pMsg + i));
	}
	hdmirx_writereg_u8(link_base + HDCP2RXSTATUS_1, ulength);
	write_regmask_u8(link_base + HDCP2RXSTATUS_2, HDCP22_MESSAGE_SIZE, ulengthH);

	dwtimeticket = get_current_tick();

	if (ulengthH != 0) {
		while (1) {
			if ((hdmirx_readreg_u8(link_base + DDC_BUS_CONTROL) & (DDCSDA_IN_MON | DDCSDA_IN_MON)) ==
				(DDCSDA_IN_MON | DDCSDA_IN_MON)) {
				if (!bI2CIDLE) {
					bI2CIDLE = true;
					dwTimeIDLEticket = get_current_tick();
				}
			} else
				bI2CIDLE = false;

			if (bI2CIDLE && compare_tick_count(dwTimeIDLEticket, 1)) {
				write_regmask_u8(link_base + HDCP_22_INTERRUPT_MASK, I2C_SEND_MESSAGE_BYTE_COUNT_READY,
								I2C_SEND_MESSAGE_BYTE_COUNT_READY);
				break;
			}

			if (compare_tick_count(dwtimeticket, 10)) {
				write_regmask_u8(link_base + HDCP_22_INTERRUPT_MASK, I2C_SEND_MESSAGE_BYTE_COUNT_READY,
								I2C_SEND_MESSAGE_BYTE_COUNT_READY);
				ret = false;
				hdmirx_err("time out to wait i2c idle to load data length\n");
				break;
			}
		}

		dwtimeticket = get_current_tick();
		} else
		write_regmask_u8(link_base + HDCP_22_INTERRUPT_MASK, I2C_SEND_MESSAGE_BYTE_COUNT_READY, I2C_SEND_MESSAGE_BYTE_COUNT_READY);

	if (timeout) {
		dwtimeticket = get_current_tick();
		while (1) {
			if (get_current_tick() - dwtimeticket > (u32)timeout) {
				hdmirx_err("Rx Message[%d] length[%d] sent timeout,timevalue=%dms\n", *pMsg, size, timeout);
				ret = false;
				break;
			}

			if ((hdmirx_readreg_u8(link_base + HDCP_22_INTERRUPT_REASON) & HDCP22_I2CRX_INT_MESSAGE_SENT)) {
				write_regmask_u8(link_base + HDCP_22_INTERRUPT_REASON, HDCP22_I2CRX_INT_MESSAGE_SENT, HDCP22_I2CRX_INT_MESSAGE_SENT);
				break;
			}
		}

		hdmirx_writereg_u8(link_base + HDCP2RXSTATUS_1, 0);
		write_regmask_u8(link_base + HDCP2RXSTATUS_2, HDCP22_MESSAGE_SIZE, 0);
		write_regmask_u8(link_base + HDCP_22_RX_Message_Control_3, HDCP22_I2CRX_RESET_WPTR, HDCP22_I2CRX_RESET_WPTR);
	}

	if (bKsvReadyMsg)
		write_regmask_u8(link_base + HDCP2RXSTATUS_2, HDCP22_READY, ~HDCP22_READY);

	return ret;
}

bool HdmiRx_HDCP22_GetSendMsgState(void)
{
	if ((hdmirx_readreg_u8(link_base + HDCP_22_INTERRUPT_REASON) & HDCP22_I2CRX_INT_MESSAGE_SENT)) {
		write_regmask_u8(link_base + HDCP_22_INTERRUPT_REASON, HDCP22_I2CRX_INT_MESSAGE_SENT, HDCP22_I2CRX_INT_MESSAGE_SENT);
		return true;
	}

	return false;
}

void HdmiRx_HDCP22_ReAuthReq(bool isReAuth)
{
	write_regmask_u8(link_base + HDCP2RXSTATUS_2, HDCP22_REAUTH_REQ, (isReAuth) ? HDCP22_REAUTH_REQ : 0);
}

void HdmiRx_HDCP22_BCH_ErrorCount_Reset(void)
{
	write_regmask_u8(link_base + HDCP22_BCH_ERROR_TOLERANCE, BCH_ERR_CNT_RST, BCH_ERR_CNT_RST);
	write_regmask_u8(link_base + HDCP22_BCH_ERROR_TOLERANCE, BCH_ERR_CNT_RST, 0);
}

// data path
void hdmirx_hw_mac_init(void)
{
	//0x6840000
	// turn off auto colorspace conv to minimize the number of csc in the system
	write_regmask_u8(link_base + VIDEO_CSC_CONTROL, AUTO_CSC_ON, 0);

	// set div number
	write_regmask_u8(link_base + PHY_CONTROL_27, DIV_NUM_MASK, DEFAULT_DIV_NUM);

	// turn on EDR path connection
	write_regmask_u8(link_base + EDR_VDE_HDE_CONFIG_0, EDR_SYNC_OUTPUT_EN | EDR_VIDEO_OUTPUT_EN,
					EDR_SYNC_OUTPUT_EN | EDR_VIDEO_OUTPUT_EN);

	// for 1080P 50HZ signal
	write_regmask_u8(link_base + lol_fil_depth_1, 0xff, 0);
	write_regmask_u8(link_base + lol_fil_depth_2, 0xff, 0);

	// Active edge of VSYNC used for interlace detection.
	write_regmask_u8(link_base + VIDEO_DEBUG_REGISTER, INTL_VEDGE_SEL_R0, 0);

	// set Lock count for hsync/vsync
	hdmirx_writereg_u8(link_base + LOCK_SYNC_NUM_HSYNC, LOCK_SYNC_HSYNC_COUNT);
	hdmirx_writereg_u8(link_base + LOCK_SYNC_NUM_VSYNC, LOCK_SYNC_VSYNC_COUNT);
}

void hdmirx_hw_phy_init(void)
{
	// use Audio PLL as audio clock source
	write_regmask_u8(link_base + PHY_CONTROL_19, SLP_N_RXC, SLP_N_RXC);

#if (HDMIRX_USE_APLL)
	// use external Audio PLL as audio clock source
	write_regmask_u8(link_base + PHY_CONTROL_34, SEL_EXT_A, SEL_EXT_A);
	write_regmask_u8(link_base + HDMIAPLL_PERI_RST_REG, HDMIAPLL_POWERUP, HDMIAPLL_POWERUP);
	write_regmask_u8(phy_base + PHY_CONFIG_1, SEL_PHY_AUDIO_CLK, SEL_PHY_AUDIO_CLK);
#else
	// use RX PHY clock as audio clock source
	write_regmask_u8(link_base + PHY_CONTROL_34, SEL_EXT_A, 0);
	write_regmask_u8(link_base + HDMIAPLL_PERI_RST_REG, HDMIAPLL_POWERUP, 0);
	write_regmask_u8(phy_base + PHY_CONFIG_1, SEL_PHY_AUDIO_CLK, 0);

	// power down APLL
	hdmirx_audio_hw_power_down_apll();

#endif
	// sel_phy_audio_clk
	write_regmask_u8(phy_base + PHY_CONFIG_1, ACLK_EN, 0);

	// don't know why phy0 audio config affect audio detect
	write_regmask_u8(link_base + PHY_CONFIG_1, SEL_PHY_AUDIO_CLK, 0);

	// Enable BOTH_EDGE_5v BOTH_EDGE_SV BOTH_EDGE_LOL
	hdmirx_writereg_u8(link_base + PHY_CONTROL_11, BOTH_EDGE_5V | BOTH_EDGE_SV | BOTH_EDGE_LOL | PLL_RESET);

	// pl_div25_en: PLL VCO clock by 25 divider enable
	write_regmask_u8(phy_base + CTRLA_PHY_RF4, PLL_DIV25_EN, 0);

	write_regmask_u8(phy_base + CTRLA_PHY_RF9, RESERVED, RESERVED);

	// enble frequency detection
	write_regmask_u8(link_base + PHY_CONTROL_27, EN_FREQ_DET, EN_FREQ_DET);

	// enable path,0/1:enable/disable
	write_regmask_u8(link_base + VIDEO_OUTPUT_POWER, SYSTEM_PD_NORMAL_PATH, ~SYSTEM_PD_NORMAL_PATH);
	write_regmask_u8(link_base + VIDEO_OUTPUT_POWER, SYSTEM_PD_420_PATH, SYSTEM_PD_420_PATH);
	write_regmask_u8(link_base + VIDEO_OUTPUT_POWER, SYSTEM_PD_EDR_PATH, ~SYSTEM_PD_EDR_PATH);
	write_regmask_u8(link_base + VIDEO_OUTPUT_POWER, SYSTEM_PD_FULL_REP_PATH, SYSTEM_PD_FULL_REP_PATH);
	write_regmask_u8(link_base + VIDEO_OUTPUT_POWER, SYSTEM_PD_PHY_REP_PATH, SYSTEM_PD_PHY_REP_PATH);

	// default disable short protect
	write_regmask_u8(phy_base + CTRLD_PHY_RBD, SHP_OFF, SHP_OFF);

	hdmirx_writereg_u8(phy_base + 0xfb, 0x0b);
}

void hdmirx_hw_port_select(u8 PortID)
{
	hdmirx_inf("%s: port %d", __func__, PortID);
	// phy port
	write_regmask_u8(phy_base + CTRLA_PHY_RF1, PORTSEL_MASK, PortID << PORTSEL_SHIFT);
	// DDC port
	write_regmask_u8(link_base + DDC_PORT_SELECT, DDC_PORTSEL_MASK, PortID);
}

void hdmirx_hw_phy_set_output_channel(u8 mode)
{
	log_trace1(mode);
	if (OutputChannelMode_Default == mode) {
		write_regmask_u8(link_base + HDMI_20_IN_CTRL, CH2_MASK | CH1_MASK | CH0_MASK, HDMI_CHANNEL_MODE_DEF);
	} else if (OutputChannelMode_EDR_LL == mode) {
		write_regmask_u8(link_base + HDMI_20_IN_CTRL, CH2_MASK | CH1_MASK | CH0_MASK, HDMI_CHANNEL_MODE_EDR_LL);
	}
}

void hdmirx_hw_phy_reset(void)
{
	log_trace();
	write_regmask_u8(link_base + SYSTEM_CONTROL_1, SYSTEM_PD_TMDS | SYSTEM_PD_IDCLK, 0);
	write_regmask_u8(phy_base + PHY_CONFIG_1, RESQ_RESET, 0x0);
	write_regmask_u8(phy_base  + PHY_CONFIG_1, RESQ_RESET, RESQ_RESET);
}

void hdmirx_hw_scdc_reset(void)
{
	log_trace();
	hdmirx_writereg_u8(link_base + SCDC_SOURCE_VERSION, 0);
	write_regmask_u8(link_base + SCDC_UPDATE_0, STATUS_UPDATE | CED_UPDATE | RR_TEST, 0);
	write_regmask_u8(link_base + SCDC_TMDS_CONFIG, TMDS_BIT_CLOCK_RATIO | SCRAMBLINE_ENABLE, 0);
	write_regmask_u8(link_base + SCDC_SCRAMBLE_STATUS, SCRAMBLING_STATUS, 0);
	write_regmask_u8(link_base + SCDC_CONFIG_0, RR_ENABLE, 0);
	write_regmask_u8(link_base + SCDC_STATUS_0, CLOCK_DETECTED | CH0_LOCKED | CH1_LOCKED | CH2_LOCKED, 0);
	hdmirx_writereg_u8(link_base + SCDC_TEST_CONFIG_0, 0);

	//reset EN_SCRAMBLER
	write_regmask_u8(link_base + LFSR_CONTROL_1, EN_SCRAMBLER, 0);
	//reset Rx mode
	//write_regmask_u8(phy_base + CTRLA_PHY_RF3, RX_MODE, 0);
	hdmirx_writereg_u8(phy_base + CTRLA_PHY_RF3, 0);
}

// enable/disable top icg, used to power saving
void hdmirx_hw_mvtop_icg_enable(u8 port_id, bool isEnable)
{
	uintptr_t ICG_BASE_ADDR;
	log_trace2(port_id, isEnable);

	ICG_BASE_ADDR = link_base + HDCPRX_MV_TOP_BASE_ADDR + ICG_PORT_ADDR[port_id];
	write_regmask_u8(ICG_BASE_ADDR, 0x7F, isEnable ? (0x7F) : 0x0);
	write_regmask_u8(ICG_BASE_ADDR + 1, 0xFF, isEnable ? (0xFF) : 0x0);
	write_regmask_u8(ICG_BASE_ADDR + 2, 0x3F, isEnable ? (0x3F) : 0x0);

	write_regmask_u8(link_base + HDCPRX_MV_TOP_BASE_ADDR + MVTOP_ICG_CONTROL_0, EN_PHY_CLK, isEnable ? (EN_PHY_CLK) : 0x0);

	write_regmask_u8(phy_base + CTRLA_PHY_RF1, BI_STANDBY, isEnable ? (0x0) : BI_STANDBY);
}

void hdmirx_hw_video_enable_output(bool isEnable)
{
	log_trace1(isEnable);
	write_regmask_u8(link_base + VIDEO_OUTPUT_PIN_CONTROL_1, VIDEO_OUTPUT_EN, isEnable);
}

void hdmirx_hw_audio_enable_output(bool isEnable)
{
	log_trace1(isEnable);
	write_regmask_u8(link_base + AUDIO_FORMAT_CONTROL, AUDIO_ENABLE_MASK, isEnable ? AUDIO_ENABLE_MASK : ~AUDIO_ENABLE_MASK);
}

void hdmirx_hw_audiofifo_flush(void)
{
	write_regmask_u8(link_base + AUDIO_FIFO_CONTROL, FIFO_FLUSH, FIFO_FLUSH);
}

u8 hdmirx_hw_get_avmute_state(void)
{
	return hdmirx_readreg_u8(link_base + GENERAL_CONTROL_PACKET_1);
}

void hdmirx_hw_sync_enable_output(bool isEnable)
{
	log_trace1(isEnable);
	write_regmask_u8(link_base + VIDEO_OUTPUT_PIN_CONTROL_1, SYNC_OUTPUT_EN, isEnable ? SYNC_OUTPUT_EN : 0);
}

bool hdmirx_hw_getport_hpdstate(u8 port_id)
{
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
	return hdmirx_hw_edid_get_port_hpdstate(port_id);
#endif

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARISC)
#define EDID_TOP_BASE_ADDRESS (0x072C0000)
	u32 HpdStates;
	void __iomem *reg_addr;
	reg_addr = ioremap(EDID_TOP_BASE_ADDRESS + HDMIRX_HPD_SET_REG, 4);
	HpdStates = hdmirx_readreg_u32(reg_addr);
	iounmap(reg_addr);
	return !((HpdStates >> port_id) & 0x1);
#endif
}

bool hdmirx_hw_getport_5vstate(u8 PortID)
{
	u8 port_status = hdmirx_readreg_u8(link_base + HDMI_5V_STATUS_REG) & 0xF;
	bool b5vPreset = hdmirx_readbit(port_status, PortID);

	return b5vPreset;
}

bool hdmirx_hw_getport_signal_valid(void)
{
	bool bSignalValid = false;

	bSignalValid = (hdmirx_readreg_u8(link_base + SYSTEM_CONTROL_2) & SIGNAL_VALID) ? true : false;
	bSignalValid &= ((hdmirx_readreg_u8(link_base + PHY_PLL_STATE) & PLL_LOCK) ? true : true);

	return bSignalValid;
}

bool hdmirx_hw_getport_phycdrlock(void)
{
	bool bPhyCdrLocked = false;

	bPhyCdrLocked = (hdmirx_readreg_u8(link_base + SYSTEM_CONTROL_2) & PHY_CDR_LOCKED) ? true : false;

	return bPhyCdrLocked;
}

void hdmirx_hw_isr_enable(bool isEnable)
{
	log_trace1(isEnable);
	if (!isEnable) {
		// disable hdmi interrups mask
		hdmirx_writereg_u8(link_base + HDMI_INTERRUPT_MASK, 0);

		// disable hdmi audio interrupts mask
		hdmirx_writereg_u8(link_base + AUDIO_INTERRUPT_MASK, 0);

		// disable hdmi audio error interrupts mask
		write_regmask_u8(link_base + AUDIO_ERROR_INTERRUPT_MASK, AUDIO_ERROR_INT_REQ_MASK, 0);

		// disable packet diff 3 interrups mask
		write_regmask_u8(link_base + PACKET_DIFF_INTERRUPT_MASK_3, PACKET_DIFF_INT_REQ_MASK_3, 0);

		// disable packet diff 4 interrups mask
		write_regmask_u8(link_base + PACKET_DIFF_INTERRUPT_MASK_4, PACKET_DIFF_INT_REQ_MASK_4, 0);

		// disable phy interrupts mask
		write_regmask_u8(link_base + PHY_INTERRUPT_MASK, PHY_MSK_FREQ_DET, 0);

		// HDCP22 BCH error interrupts mask
		write_regmask_u8(link_base + AUDIO_ERROR_INTERRUPT_MASK, HDCP22_BCH_INT_REQ_MASK, 0);
	} else {
		// enable hdmi interrups mask
		write_regmask_u8(link_base + HDMI_INTERRUPT_MASK, HDMI_INT_REQ_MASK, HDMI_INT_REQ_MASK);

		// enable hdmi audio interrupts mask
		write_regmask_u8(link_base + AUDIO_INTERRUPT_MASK, AUDIO_INT_REQ_MASK, AUDIO_INT_REQ_MASK);

		// enable hdmi audio error interrupts mask
		write_regmask_u8(link_base + AUDIO_ERROR_INTERRUPT_MASK, AUDIO_ERROR_INT_REQ_MASK, AUDIO_ERROR_INT_REQ_MASK);

		// enable packet diff 3 interrups mask
		write_regmask_u8(link_base + PACKET_DIFF_INTERRUPT_MASK_3, PACKET_DIFF_INT_REQ_MASK_3, PACKET_DIFF_INT_REQ_MASK_3);

		// enable packet diff 4 interrups mask
		write_regmask_u8(link_base + PACKET_DIFF_INTERRUPT_MASK_4, PACKET_DIFF_INT_REQ_MASK_4, PACKET_DIFF_INT_REQ_MASK_4);

		// enable packet vsi avrived interrups mask
		write_regmask_u8(link_base + PACKET_ARV_INTERRUPT_MASK, PKT_ARV_MSK_VSI, PKT_ARV_MSK_VSI);

		// enable phy interrupts mask
		write_regmask_u8(link_base + PHY_INTERRUPT_MASK, PHY_MSK_FREQ_DET, PHY_MSK_FREQ_DET);

		// HDCP22 BCH error interrupts mask
		write_regmask_u8(link_base + AUDIO_ERROR_INTERRUPT_MASK, HDCP22_BCH_INT_REQ_MASK, HDCP22_BCH_INT_REQ_MASK);
	}
}

void hdmirx_hw_sm_sleep_pre_action(void)
{
	// Clear VRR mode
	write_regmask_u8(link_base + NEW_FORMAT_DET_30, ALLOW_VRR_MODE, 0);

	// reset DDC and HDCP block
	//hdmirx_inf("Set SYSTEM_PD_HDCP SYSTEM_PD_DDC reset!\n");
	write_regmask_u8(link_base + VIDEO_PIXEL_CONVERSION_CONTROL, SYSTEM_PD_HDCP | SYSTEM_PD_DDC | AUTO_PC_ON,
							SYSTEM_PD_HDCP | SYSTEM_PD_DDC | AUTO_PC_ON);

	// disable interrupts
	hdmirx_hw_isr_enable(false);

	// disable AEC
	hdmirx_hw_aec_enable(false);
}

void hdmirx_hw_sm_idle_pre_action(void)
{
	// clear reset DDC and HDCP block
	write_regmask_u8(link_base + VIDEO_PIXEL_CONVERSION_CONTROL, SYSTEM_PD_HDCP | SYSTEM_PD_DDC, 0);

	// reset IDCLK and TMDS CLK
	write_regmask_u8(link_base + SYSTEM_CONTROL_1, SYSTEM_PD_TMDS, SYSTEM_PD_TMDS);

	// enable AEC
	hdmirx_hw_aec_enable(true);
}

void hdmirx_hw_sm_active_pre_action(void)
{
	// Enable interrupts
	hdmirx_hw_isr_enable(true);
}

void hdmirx_hw_sm_running_pre_action(void)
{
	write_regmask_u8(link_base + SYSTEM_CONTROL_1, SYSTEM_PD_TMDS, 0);

	hdmirx_video_hw_toggle_pd_idclk_reset();
}

void hdmirx_hw_set_arc_enable(bool bOn)
{
	log_trace1(bOn);
	//aw1911 USE PHY1
	write_regmask_u8(vs_base + ARC_CONTROL_PHY1, ARC_EN, bOn ? ARC_EN : 0);
}

void hdmirx_hw_reset_hdcp_ddc(void)
{
	// reset DDC and HDCP block, please make sure don't effect hdcp process.
	// It must reset when switch source and hotplug out
	log_trace();
	write_regmask_u8(link_base + VIDEO_PIXEL_CONVERSION_CONTROL, SYSTEM_PD_HDCP | SYSTEM_PD_DDC, SYSTEM_PD_HDCP | SYSTEM_PD_DDC);
	write_regmask_u8(link_base + VIDEO_PIXEL_CONVERSION_CONTROL, SYSTEM_PD_HDCP | SYSTEM_PD_DDC, 0);
}

// MV_LIB EQ
void hdmirx_hw_mv_lib_eq_init(void)
{
	log_trace();
	// MV TOP
	hdmirx_writereg_u8(vs_base + MV_TOP_BASE_ADDR + 0x17, 0x20);
	hdmirx_writereg_u8(vs_base + MV_TOP_BASE_ADDR + 0x1a, 0x20);
	hdmirx_writereg_u8(vs_base + MV_TOP_BASE_ADDR + 0x1c, 0x15);

	// MV LIB Top
	write_regmask_u8(vs_base + LIB_MV_TOP_BASE_ADDR + MVPORT_MULTIVIEW_MUX_CONTROL, MVPORT_EN_INST_0_INPUT, MVPORT_EN_INST_0_INPUT);
	write_regmask_u8(vs_base + LIB_MV_TOP_BASE_ADDR + MVPORT_MULTIVIEW_MUX_CONTROL, MVPORT_EN_INST_0_OUTPUT, MVPORT_EN_INST_0_OUTPUT);
	write_regmask_u8(vs_base + LIB_MV_TOP_BASE_ADDR + MVTOP_ICG_CONTROL_0, EN_PHY_CLK, EN_PHY_CLK);
	write_regmask_u8(vs_base + LIB_MV_TOP_BASE_ADDR + MVTOP_MUX42_MASTER_SELECT, USE_MASTER_SELECT_1 | USE_MASTER_SELECT_0,
						USE_MASTER_SELECT_1 | USE_MASTER_SELECT_0);
	hdmirx_writereg_u8(vs_base + LIB_MV_TOP_BASE_ADDR + 0x15, 0xff);
	hdmirx_writereg_u8(vs_base + LIB_MV_TOP_BASE_ADDR + 0x16, 0xff);
	hdmirx_writereg_u8(vs_base + LIB_MV_TOP_BASE_ADDR + 0x17, 0xff);
}

// EQ
void hdmirx_hw_set_eq_init(u32 *ptmp)
{
	int i;
	for (i = 0; i < AEC_DATA_CNT; i++) {
		AEC_DB_TV303[AEC_TAB_HDMI14][i] = *ptmp;
		ptmp++;
	}
	hdmirx_hw_eq_init();
}

void hdmirx_hw_get_eq_init(u32 *ptmp)
{
	memcpy(ptmp, AEC_DB_TV303[AEC_TAB_HDMI14], AEC_DATA_CNT * sizeof(u32));
}

void hdmirx_hw_eq_init(void)
{
	u8 i;
	log_trace();
	// reset
	write_regmask_u8(phy_base + PHY_CONFIG_1, CPURST_N_RESET, CPURST_N_RESET);
	LOOP_DELAY(6);

	// init AEC block
	write_regmask_u8(phy_base + CTRLD_PHY_RB5, AEC_EN | AEC_MODE | AEC_CYCLE_LENGTH, AEC_MODE | AEC_CYCLE_LENGTH);
	write_regmask_u8(phy_base + CTRLD_PHY_RB4, AEC_USE_AVRGPH | AEC_EDGE_ZERO_REQ | AEC_INSYNC_REQ | AEC_SETTING_SHORT,
						AEC_USE_AVRGPH | AEC_EDGE_ZERO_REQ | AEC_INSYNC_REQ | AEC_SETTING_SHORT);
	write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CTRL, _BIT1_);
	write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_NOP);
	LOOP_DELAY(16);

	// init HDMI1.4 AEC data to register fifo as default
	for (i = 0; i < AEC_DATA_CNT; i++) {
		write_regmask_u8(phy_base + CTRLD_PHY_RB2, AEC_REGADR, (i * 4) << AEC_REGADR_SHIFT);
		hdmirx_writereg_u8(phy_base + CTRLD_PHY_RB3, AEC_DB_TV303[AEC_TAB_HDMI14][i] & 0xFF);
		write_regmask_u8(phy_base + CTRLD_PHY_RB4, AEC_DATA, AEC_DB_TV303[AEC_TAB_HDMI14][i] >> 8);
		write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_WR_REG);
		LOOP_DELAY(16);

		write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_NOP);
		LOOP_DELAY(16);
	}

	// init fixed EQ ...

	// init termination resistor
	write_regmask_u8(phy_base + CTRLD_PHY_RBB, INSYNC_TIMEOUT, INSYNC_TIMEOUT);
	write_regmask_u8(phy_base + CTRLA_PHY_RF2, RT_RCTL | RT_BYP, TERMINATION_RESISTOR_47);

	// select default channel and default AEC
	write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CHSEL, DEFAULT_AEC_CHSEL);
	write_regmask_u8(phy_base + CTRLD_PHY_RB2, AEC_REGADR, 4 << AEC_REGADR_SHIFT);
	write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_NOP);
	write_regmask_u8(phy_base + CTRLD_PHY_RB5, AEC_EN, 0);
	write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_LD_CH_SET);

	// reset termination resistor
	write_regmask_u8(phy_base + CTRLA_PHY_RF2, RT_RESQ, 0);
	write_regmask_u8(phy_base + CTRLA_PHY_RF2, RT_RESQ, RT_RESQ);

	// enable AEC
	write_regmask_u8(phy_base + CTRLD_PHY_RB5, AEC_EN, AEC_EN);

	// only reset the digital part of the PHY
	write_regmask_u8(phy_base + PHY_CONFIG_1, RESQ_RESET, 0);
	LOOP_DELAY(16);
	write_regmask_u8(phy_base + PHY_CONFIG_1, RESQ_RESET, RESQ_RESET);
}

void hdmirx_hw_aec_update(bool b6G)
{
	// see UpdateEQValue
	u32 index = b6G ? AEC_TAB_HDMI22 : AEC_TAB_HDMI14;
	u8 i;
	LOOP_DELAY(6);
	// disable AEC
	write_regmask_u8(link_base + CTRLD_PHY_RB5, AEC_EN, 0);
	write_regmask_u8(link_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_NOP);
	LOOP_DELAY(16);

	// update 1st AEC data
	for (i = 0; i < AEC_DATA_CNT; i++) {
		write_regmask_u8(link_base + CTRLD_PHY_RB2, AEC_REGADR, (i * 4) << AEC_REGADR_SHIFT);
		hdmirx_writereg_u8(link_base + CTRLD_PHY_RB3, AEC_DB_TV303[index][i] & 0xFF);
		write_regmask_u8(link_base + CTRLD_PHY_RB4, AEC_DATA, AEC_DB_TV303[index][i] >> 8);
		write_regmask_u8(link_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_WR_REG);
		LOOP_DELAY(16);

		write_regmask_u8(link_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_NOP);
		LOOP_DELAY(16);
	}

	// enable AEC
	write_regmask_u8(link_base + CTRLD_PHY_RB5, AEC_EN, AEC_EN);
	write_regmask_u8(link_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_NOP);
	LOOP_DELAY(16);

	// manually triggers the AEC
	write_regmask_u8(link_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_TRIG_AEC);
}

void hdmirx_hw_aec_enable(bool bEnable)
{
	log_trace1(bEnable);
	// enable AEC
	write_regmask_u8(link_base + CTRLD_PHY_RB5, AEC_EN, bEnable ? AEC_EN : 0);
	write_regmask_u8(link_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_NOP);
	LOOP_DELAY(16);

	// manually triggers the AEC
	write_regmask_u8(link_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_TRIG_AEC);
}

// update fixed EQ value
void hdmirx_hw_fixed_eq_update(u16 wEQ)
{
	log_trace1(wEQ);
	write_regmask_u8(phy_base + CTRLD_PHY_RB5, AEC_EN, 0x0);
	LOOP_DELAY(16);
	write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_NOP);
	LOOP_DELAY(16);
	write_regmask_u8(phy_base + CTRLD_PHY_RB2, AEC_REGADR, (6 << AEC_REGADR_SHIFT));
	write_regmask_u8(phy_base + CTRLD_PHY_RB3, 0xFF, wEQ);
	write_regmask_u8(phy_base + CTRLD_PHY_RB4, AEC_DATA, wEQ >> 8);  // high
	write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_WR_REG);
	LOOP_DELAY(16);
	write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_NOP);
	LOOP_DELAY(16);
	write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CHSEL, DEFAULT_AEC_CHSEL);  // use Register 0 for all channel
	write_regmask_u8(phy_base + CTRLD_PHY_RB2, AEC_REGADR, 6 << AEC_REGADR_SHIFT);
	write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_NOP);
	LOOP_DELAY(16);
	write_regmask_u8(phy_base + CTRLD_PHY_RB1, AEC_CMD, AEC_CMD_LD_CH_SET);
	LOOP_DELAY(16);

	if ((hdmirx_readreg_u8(phy_base + 0x01ac) & 0x3C) == 0x18) {
		video_info("%s: All Channel  Write EQ (0x%x) success", __func__, wEQ);
	} else {
		hdmirx_err("%s: All Channel	Write EQ (0x%x) fail", __func__, wEQ);
	}
}

HDMIPortMap_t *hdmirx_hw_get_portmap(void)
{
	return &HDMIPortMap[0];
}

u8 HDMIPortMapToMCU(u8 PortID)
{
	u8 uc = 0x0f;
	u8 i;

	for (i = 0; i < HDMI_PORT_NUM; i++) {
		if (HDMIPortMap[i].hdmi_port_id == PortID) {
			uc = HDMIPortMap[i].mcu_port_id;
			break;
		}
	}
	return uc;
}

u8 hdmirx_hw_disp_get_port_5vstate(void)
{
	return hdmirx_readreg_u8(link_base + HDMI_5V_STATUS_REG) & 0xF;
}

// packet
// packet
bool hdmirx_hw_packet_read(eHdmiRxPacketType type, ThdmiRxPacket *pPacket)
{
	u8 i = 0, len = 0;
	char buf[128];
	char *p = buf;
	write_regmask_u8(link_base + GENERAL_PACKET_READOUT_SELECT, GEN0_PACKET_SELECT, type);

	// read header byte
	for (i = 0; i < HB_SIZE; i++) {
		pPacket->HeaderByte[i] = hdmirx_readreg_u8(link_base + GENERAL_PACKET_READOUT_HB0 + i);
	}

	// dump header byte
	pack_info("------------------------\n");
	pack_info("Packet Type = 0x%x\n", pPacket->HeaderByte[0]);
	pack_info("Version = %d\n", pPacket->HeaderByte[1]);
	pack_info("Length = %d\n", pPacket->HeaderByte[2]);

	// check packet length
	len = pPacket->HeaderByte[2] + 1;
	if (len > PB_SIZE) {
		hdmirx_err("Invalid packet length!\n");
		return false;
	}

	p += sprintf(p, "%s", "data");
	// read packet byte
	for (i = 0; i < len; i++) {
		pPacket->PacketByte[i] = hdmirx_readreg_u8(link_base + GENERAL_PACKET_READOUT_PB0 + i);
		p += sprintf(p, " %02x", pPacket->PacketByte[i]);
	}
	pack_info("%s\n", buf);
	pack_info("------------------------\n");
	return true;
}

bool hdmirx_hw_packet_readgen2(eHdmiRxPacketType type, ThdmiRxPacket *pPacket)
{
	u8 i = 0, len = 0;
	CHECK_POINTER(pPacket, false);

	write_regmask_u8(link_base + GENERAL_PACKET2_SELECT, GEN2_PACKET_SELECT, type);

	// read header byte
	for (i = 0; i < HB_SIZE; i++) {
		pPacket->HeaderByte[i] = hdmirx_readreg_u8(link_base + GENERAL_PACKET2_READOUT_HB0 + i);
	}
	/*
	// dump header byte
	hdmirx_inf("------------------------");
	hdmirx_inf("Packet Type = 0x%x", pPacket->HeaderByte[0]);
	hdmirx_inf("Version = %d", pPacket->HeaderByte[1]);
	hdmirx_inf("Length = %d", pPacket->HeaderByte[2]);
	hdmirx_inf("------------------------");
	*/
	// check packet length
	len = pPacket->HeaderByte[2] + 1;
	if (len > PB_SIZE) {
		hdmirx_err("Invalid packet length!\n");
		return false;
	}

	// read packet byte
	for (i = 0; i < len; i++) {
		pPacket->PacketByte[i] = hdmirx_readreg_u8(link_base + GENERAL_PACKET2_READOUT_PB0 + i);
	}
	return true;
}

bool hdmirx_hw_packet_readgen1(eHdmiRxPacketType type, ThdmiRxPacket *pPacket)
{
	u8 i = 0, len = 0;
	CHECK_POINTER(pPacket, false);

	if (type != hdmirx_readreg_u8(link_base + GENERAL_PACKET1_SELECT)) {
		write_regmask_u8(link_base + GENERAL_PACKET1_SELECT, GEN1_PACKET_SELECT, type);
	}

	// read header byte
	for (i = 0; i < HB_SIZE; i++) {
		pPacket->HeaderByte[i] = hdmirx_readreg_u8(link_base + GENERAL_PACKET1_READOUT_HB0 + i);
	}

	/*
	// dump header byte
	hdmirx_inf("------------------------");
	hdmirx_inf("Packet Type = 0x%x", pPacket->HeaderByte[0]);
	hdmirx_inf("Version = %d", pPacket->HeaderByte[1]);
	hdmirx_inf("Length = %d", pPacket->HeaderByte[2]);
	hdmirx_inf("------------------------");
	*/

	// check packet length
	len = pPacket->HeaderByte[2] + 1;
	if (len > PB_SIZE) {
		hdmirx_err("Invalid packet length!\n");
		return false;
	}

	// read packet byte
	for (i = 0; i < len; i++) {
		pPacket->PacketByte[i] = hdmirx_readreg_u8(link_base + GENERAL_PACKET1_READOUT_PB0 + i);
	}

	return true;
}

static void hdmirx_hw_send_isr_event(eHdmiRxMsgID msg, HDMIRxEvent_t *pEvent)
{
	event_info("%s: eHdmiRxMsgID msg : %x, pEvent type : %d PortID : %d\n", __func__, msg, pEvent->type, pEvent->PortID);
	pEvent->param = msg;
	event_core_send_event(*pEvent);
}

static void hdmirx_hw_scan_isr_phy(HDMIRxEvent_t *pEvent)
{
	u8 val = 0;
	val = hdmirx_readreg_u8(link_base + PHY_INTERRUPT_REASON);
	hdmirx_writereg_u8(link_base + PHY_INTERRUPT_REASON, val);
	// Aksv written by source interrupt
	if (val & PHY_INT_FREQ_DET) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PHY_INT_FREQ_DET, pEvent);
		// disable phy interrupts mask
		write_regmask_u8(link_base + PHY_INTERRUPT_MASK, PHY_MSK_FREQ_DET, 0);
	}
}

static void hdmirx_hw_scan_isr_hdmi(HDMIRxEvent_t *pEvent)
{
	u8 val = 0;
	val = hdmirx_readreg_u8(link_base + HDMI_INTERRUPT_REASON);
	hdmirx_writereg_u8(link_base + HDMI_INTERRUPT_REASON, val);

	if (!(hdmirx_readreg_u8(link_base + NEW_FORMAT_DET_30) & ALLOW_VRR_MODE)) {
		// PHY_UNLOCKED
		if (val & HDMI_REASON_PHY_UNLOCKED) {
			// hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PHY_UNLOCKED,pEvent,pISREventHandle);
		}
	}

	// DVI_LOCKED
	if (val & HDMI_REASON_DVI_LOCKED) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_DVI_LOCKED, pEvent);
	}

	// HDMI_LOCKED
	if (val & HDMI_REASON_HDMI_LOCKED) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_HDMI_LOCKED, pEvent);
	}

	// PACKET_LOCKED
	if (val & HDMI_REASON_PKT_LOCKED) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PKT_LOCKED, pEvent);
	}

	// if(bSX8B){
	// VTOTAL_CHANGED
	if (val & HDMI_REASON_VTOTAL_CHANGED) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_VTOTAL_CHANGED, pEvent);
	}
}

// detect & dispatch all packet interrupts
static void hdmirx_hw_scan_isr_packet(HDMIRxEvent_t *pEvent)
{
	u8 val;

	// diff. interrupts reason 1
	val = hdmirx_readreg_u8(link_base + PACKET_DIFF_INTERRUPT_REASON_1);
	hdmirx_writereg_u8(link_base + PACKET_DIFF_INTERRUPT_REASON_1, val);

	// GCP Packet
	if (val & PKT_DIFF_INT_GCP) {
		//hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PKT_DIFF_GCP,pEvent);
	}

	// VSI_LLC Packet
	if (val & PKT_DIFF_INT_VSI_LLC) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PKT_DIFF_VSI_LLC, pEvent);
	}

	// GP2 diff
	if (val & PKT_DIFF_INT_GP2) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PKT_DIFF_GP2, pEvent);
	}

	// diff. interrupts reason 2
	val = hdmirx_readreg_u8(link_base + PACKET_DIFF_INTERRUPT_REASON_2);
	hdmirx_writereg_u8(link_base + PACKET_DIFF_INTERRUPT_REASON_2, val);

	// VSI Packet
	if (val & PKT_DIFF_INT_VSI) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PKT_DIFF_VSI_LLC, pEvent);
	}

	// SPD Infoframe
	if (val & PKT_DIFF_INT_SPDI) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PKT_DIFF_SPDI, pEvent);
	}

	// AVI Infoframe
	if (val & PKT_DIFF_INT_AVI) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PKT_DIFF_AVI, pEvent);
	}

	// Audio Infoframe
	if (val & PKT_DIFF_INT_AI) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PKT_DIFF_AI, pEvent);
	}

	// Audio Clock Regeneration
	if (val & PKT_DIFF_INT_ACR) {
		// hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PKT_DIFF_ACR,pEvent,pISREventHandle);
	}

	// Audio Content Protection
	if (val & PKT_DIFF_INT_ACP) {
		// hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_PKT_DIFF_ACP,pEvent,pISREventHandle);
	}
}

static void hdmirx_hw_scan_isr_audio(HDMIRxEvent_t *pEvent)
{
	u8 val = 0;
	val = hdmirx_readreg_u8(link_base + AUDIO_INTERRUPT_REASON);
	hdmirx_writereg_u8(link_base + AUDIO_INTERRUPT_REASON, val);

	// Channel status bit change
	if (val & AD_INT_CS_DIFF) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_AUDIO_CS_DIFF, pEvent);
	}

	// Audio FIFO underrun
	if (val & AD_INT_FIFO_UNDERRUN) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_AUDIO_FIFO_UNDERRUN, pEvent);
	}

	// Audio FIFO overrun
	if (val & AD_INT_FIFO_OVERRUN) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_AUDIO_FIFO_OVERRUN, pEvent);
	}

	// Audio locked
	if (val & AD_INT_PLL_LOCKED) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_AUDIO_PLL_LOCKED, pEvent);
	}
}

static void hdmirx_hw_scan_isr_audio_error(HDMIRxEvent_t *pEvent)
{
	u8 val;
	val = hdmirx_readreg_u8(link_base + AUDIO_ERROR_INTERRUPT_REASON);
	write_regmask_u8(link_base + AUDIO_ERROR_INTERRUPT_REASON, AUDIO_ERROR_INT_REQ_MASK, val);

	// Audio Check Sum error
	if (val & ADERR_INT_CHECK_SUM) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_AUDIO_CHECKSUM_ERROR, pEvent);
	}

	// Audio Status Bit error
	if (val & ADERR_INT_STATUS_BIT) {
		hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_AUDIO_STATUS_BIT_ERROR, pEvent);
	}

	// Audio No Asp
	if (val & ADERR_INT_NO_ASP) {
		if (!mb_no_asp_rec) {
			hdmirx_hw_send_isr_event(MSG_HDMIRX_INTR_AUDIO_NO_ASP, pEvent);
			mb_no_asp_rec = true;
		}
	} else {
		if (mb_no_asp_rec) {
			mb_no_asp_rec = false;
		}
	}
}

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_HDCP22)
static void HdmiRx_ScanISR_HDCP22_BCHError(HDMIRxEvent_t *pEvent)
{
	u8 val;
	val = hdmirx_readreg_u8(link_base + AUDIO_ERROR_INTERRUPT_REASON);
	write_regmask_u8(link_base + AUDIO_ERROR_INTERRUPT_REASON, HDCP22_BCH_INT_REQ_MASK, val);

	// BCH50 error
	if (val & ADERR_MSK_BCH_HDCP22) {
		hdmirx_hw_send_isr_event(MSG_HDCPRX_INTR_HDCP22_BCH50_ERROR, pEvent);
	}
}
#endif

static void hdmirx_hw_scan_isr_hdcp14_bch_error(HDMIRxEvent_t *pEvent)
{
	u8 val;
	val = hdmirx_readreg_u8(link_base + HDCP22_UPDATE_KEY);
	if (val & HDCP22_AUTHENTICATED) { // if HDCP22
		return;
	}

	val = hdmirx_readreg_u8(link_base + AUDIO_ERROR_INTERRUPT_REASON);
	write_regmask_u8(link_base + AUDIO_ERROR_INTERRUPT_REASON, ADERR_MSK_BCH, val);

	// BCH error
	if (val & ADERR_MSK_BCH) {
		hdmirx_hw_send_isr_event(MSG_HDCPRX_INTR_HDCP14_BCH_ERROR, pEvent);
	}
}

void hdmirx_hw_scan_isr(u8 PortID)
{
	u8 data = 0;
	HDMIRxEvent_t event;
	event.PortID = PortID;
	event.type = HDMIRxEventType_ISREvent;
	data = hdmirx_readreg_u8(link_base + INTERRUPT_REASON_REGISTER);

	// PHY interrupts
	if (data & PHY_INT) {
		hdmirx_hw_scan_isr_phy(&event);
	}

	// HDMI interrupts
	if (data & HDMI_INT) {
		hdmirx_hw_scan_isr_hdmi(&event);
	}

	// Packet Received interrupts
	if (data & PKT_RCVD_INT) {
		hdmirx_hw_scan_isr_packet(&event);
	}

	// Audio Interrupts
	if (data & AUDIO_INT) {
		hdmirx_hw_scan_isr_audio(&event);
	}

	// Audio Error Interrupts
	if (data & AUDIO_ERR_INT) {
		hdmirx_hw_scan_isr_audio_error(&event);
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_HDCP22)
		HdmiRx_ScanISR_HDCP22_BCHError(&event);
#endif
		hdmirx_hw_scan_isr_hdcp14_bch_error(&event);
	}
}
