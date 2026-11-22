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
#include "../sunxi_hdmirx_define.h"
#include "sunxi_hdmirx_hdcp22.h"

struct THDMIRx_HDCP22 *core_hdcp22[HDMI_PORT_NUM];

struct THDMIRx_HDCP22 *HDMIRx_get_pHDCP22(u8 PortID)
{
	if (PortID > HDMI_PORT_NUM - 1)
		return NULL;
	return core_hdcp22[PortID - 1];
}

void HDMIRx_HDCP22_SwitchState(u8 PortID, HDCP22_State_e new_state)
{
	struct THDMIRx_HDCP22 *mcore_hdcp22;

	mcore_hdcp22 = HDMIRx_get_pHDCP22(PortID);
	if (mcore_hdcp22 == NULL)
		return;

	if (new_state == mcore_hdcp22->HDCP22_State)
		return;
	mcore_hdcp22->HDCP22_State = new_state;
	mcore_hdcp22->CurMsgID = (HDCPMsgId_t)new_state;
	if (HDCP22_AKE_Init == new_state) {
		mcore_hdcp22->TickCost = get_current_tick();
		mcore_hdcp22->pPortCtx->isHDCPRunning = false;
	}
	// patch for i2c send drive, reset i2c register here
	switch (mcore_hdcp22->HDCP22_State) {
	case HDCP22_AKE_Init:
	case HDCP22_AKE_No_Stored_Ekm:
	case HDCP22_AKE_Stored_Ekm:
	case HDCP22_LC_Init:
	case HDCP22_SKE_SEND_EKS:
		HdmiRx_HDCP22_ResetDDCSendRegister();
		break;
	default:
		break;
	}
}

void HDMIRx_HDCP22_MsgHandle_Idle(u8 PortID, u32 msg_size)
{
	struct THDMIRx_HDCP22 *mcore_hdcp22;

	mcore_hdcp22 = HDMIRx_get_pHDCP22(PortID);
	if (mcore_hdcp22 == NULL)
		return;

	hdcp_info("MsgHandle_Idle Msg_Buffer[0] = %x\n", mcore_hdcp22->Msg_Buffer[0]);
	if (HDCP22_AKE_Init == mcore_hdcp22->Msg_Buffer[0]) {
		// reset hdcp state when reauth (receive AKE_Init)
		memset(&mcore_hdcp22->m_HDCPContext, 0, sizeof(HDCPContext));
		HdmiRx_ClearHDCPState();
	}
	HDMIRx_HDCP22_SwitchState(PortID, (HDCP22_State_e)mcore_hdcp22->Msg_Buffer[0]);
}

void MsgHandle_AKE_Init(u8 PortID, u32 msg_size)
{
	struct THDMIRx_HDCP22 *mcore_hdcp22;
	HDCP22_ErrorCode_e error_code = HDCP22_NoError;
	log_trace();

	mcore_hdcp22 = HDMIRx_get_pHDCP22(PortID);
	if (mcore_hdcp22 == NULL)
		return;

	error_code = HDCP22_Protocol_ParseMsg_AKE_Init(mcore_hdcp22->Msg_Buffer, msg_size, &mcore_hdcp22->m_HDCPContext);

	if (HDCP22_NoError == error_code) {
		u32 payload_size = 0;
		payload_size = HDCP22_Protocol_PreparePayload_AKE_Send_Cert(mcore_hdcp22->Msg_Buffer, &mcore_hdcp22->m_HDCPContext);
		if (HdmiRx_HDCP22_SendMsg_ByLink(mcore_hdcp22->Msg_Buffer, payload_size, 0)) {
			HDMIRx_HDCP22_SwitchState(PortID, HDCP22_Idle);
		}
	} else
		hdmirx_err("%s: ParseMsg error:%d\n", __func__, error_code);
}

void MsgHandle_AKE_No_Stored_Ekm(u8 PortID, u32 msg_size)
{
	struct THDMIRx_HDCP22 *mcore_hdcp22;
	HDCP22_ErrorCode_e error_code = HDCP22_NoError;
	log_trace();

	mcore_hdcp22 = HDMIRx_get_pHDCP22(PortID);
	if (mcore_hdcp22 == NULL)
		return;

	error_code = HDCP22_Protocol_ParseMsg_AKE_No_Stored_Ekm(mcore_hdcp22->Msg_Buffer, msg_size, &mcore_hdcp22->m_HDCPContext);
	if (HDCP22_NoError == error_code) {
		u32 payload_size = 0;
		payload_size = HDCP22_Protocol_PreparePayload_AKE_Send_H_Prime(mcore_hdcp22->Msg_Buffer, &mcore_hdcp22->m_HDCPContext);
		if (HdmiRx_HDCP22_SendMsg_ByLink(mcore_hdcp22->Msg_Buffer, payload_size, 0)) {
			mcore_hdcp22->HDCP22_State = HDCP22_AKE_Send_Pairing_Info;
			//hdmirx_err("AKE_Send_H_Prime tick=%d",get_current_tick());
		} else
			hdmirx_err("%s: AKE_Send_H_Prime fail\n", __func__);
	} else
		hdmirx_err("%s: ParseMsg error:%d\n", __func__, error_code);
}

void MsgHandle_AKE_Stored_Ekm(u8 PortID, u32 msg_size)
{
	struct THDMIRx_HDCP22 *mcore_hdcp22;
	HDCP22_ErrorCode_e error_code = HDCP22_NoError;
	log_trace();

	mcore_hdcp22 = HDMIRx_get_pHDCP22(PortID);
	if (mcore_hdcp22 == NULL)
		return;

	error_code = HDCP22_Protocol_ParseMsg_AKE_Stored_Ekm(mcore_hdcp22->Msg_Buffer, msg_size, &mcore_hdcp22->m_HDCPContext);
	if (HDCP22_NoError == error_code) {
		u32 payload_size = 0;
		payload_size = HDCP22_Protocol_PreparePayload_AKE_Send_H_Prime(mcore_hdcp22->Msg_Buffer, &mcore_hdcp22->m_HDCPContext);
		if (HdmiRx_HDCP22_SendMsg_ByLink(mcore_hdcp22->Msg_Buffer, payload_size, 0)) {
			HDMIRx_HDCP22_SwitchState(PortID, HDCP22_Idle);
		}
	} else
		hdmirx_err("%s: ParseMsg error:%d\n", __func__, error_code);
}

void MsgHandle_LC_Init(u8 PortID, u32 msg_size)
{
	struct THDMIRx_HDCP22 *mcore_hdcp22;
	HDCP22_ErrorCode_e error_code = HDCP22_NoError;
	log_trace();

	mcore_hdcp22 = HDMIRx_get_pHDCP22(PortID);
	if (mcore_hdcp22 == NULL)
		return;

	error_code = HDCP22_Protocol_ParseMsg_LC_Init(mcore_hdcp22->Msg_Buffer, msg_size, &mcore_hdcp22->m_HDCPContext);
	if (HDCP22_NoError == error_code) {
		u32 payload_size = 0;
		payload_size = HDCP22_Protocol_PreparePayload_LC_Send_L_Prime(mcore_hdcp22->Msg_Buffer, &mcore_hdcp22->m_HDCPContext);
		if (HdmiRx_HDCP22_SendMsg_ByLink(mcore_hdcp22->Msg_Buffer, payload_size, 0)) {
			HDMIRx_HDCP22_SwitchState(PortID, HDCP22_Idle);
		}
	} else
		hdmirx_err("%s: ParseMsg error:%d\n", __func__, error_code);
}

void MsgHandle_SKE_SEND_EKS(u8 PortID, u32 msg_size)
{
	struct THDMIRx_HDCP22 *mcore_hdcp22;
	log_trace();

	mcore_hdcp22 = HDMIRx_get_pHDCP22(PortID);
	if (mcore_hdcp22 == NULL)
		return;

	if (HDCP22_NoError == HDCP22_Protocol_ParseMsg_SKE_SEND_EKS(mcore_hdcp22->Msg_Buffer, msg_size, &mcore_hdcp22->m_HDCPContext)) {
		// authentic successful
		HdmiRx_HDCP22_SessionKeyChanged(mcore_hdcp22->m_HDCPContext.rx_AESkey, mcore_hdcp22->m_HDCPContext.rx_rivNonce);
		mcore_hdcp22->pPortCtx->isHDCPRunning = true;
		mcore_hdcp22->TickCost = get_current_tick() - mcore_hdcp22->TickCost;
		// hdmirx_err("test AEDKey:0x%x riv:0x%x",m_HDCPContext.rx_AESkey[15],m_HDCPContext.rx_rivNonce[7]);
		hdcp_info("port%d hdcp process cost tick:%d", PortID, mcore_hdcp22->TickCost);
		HDMIRx_HDCP22_SwitchState(PortID, HDCP22_Idle);
	}
}

// always active in step AKE_No_Stored_Ekm
void MsgHandle_AKE_SEND_PAIRING_INFO(u8 PortID, u32 msg_size)
{
	struct THDMIRx_HDCP22 *mcore_hdcp22;
	u32 payload_size = 0;
	log_trace();

	mcore_hdcp22 = HDMIRx_get_pHDCP22(PortID);
	if (mcore_hdcp22 == NULL)
		return;

	//HDCP22_Protocol_PreparePayload_AKE_Send_Pairing_Info(mcore_hdcp22->Msg_Buffer, &mcore_hdcp22->m_HDCPContext);

	if (HdmiRx_HDCP22_GetSendMsgState()) {
		HdmiRx_HDCP22_ResetDDCSendRegister();
		payload_size = HDCP22_Protocol_PreparePayload_AKE_Send_Pairing_Info(mcore_hdcp22->Msg_Buffer, &mcore_hdcp22->m_HDCPContext);
		if (HdmiRx_HDCP22_SendMsg_ByLink(mcore_hdcp22->Msg_Buffer, payload_size, 0)) {
			HDMIRx_HDCP22_SwitchState(PortID, HDCP22_Idle);
		} else
			hdmirx_err("%s: AKE_Send_Pairing_Info fail\n", __func__);
	}
}

void HDMIRx_HDCP22Task(u8 PortID)
{
	struct THDMIRx_HDCP22 *mcore_hdcp22;
	u32 msg_size;

	mcore_hdcp22 = HDMIRx_get_pHDCP22(PortID);
	if (mcore_hdcp22 == NULL)
		return;

	msg_size = 0;
	HdmiRx_HDCP22_ReceiveMsg_ByLink(mcore_hdcp22->Msg_Buffer, &msg_size);
	if (msg_size == 0) {
		if (HDCP22_AKE_Send_Pairing_Info != mcore_hdcp22->HDCP22_State)
			return;
	} else
		HDMIRx_HDCP22_MsgHandle_Idle(PortID, msg_size);
	//MsgHandle_AKE_Init(PortID, msg_size);
	//MsgHandle_AKE_No_Stored_Ekm(PortID, msg_size);
	//MsgHandle_AKE_SEND_PAIRING_INFO(PortID, msg_size);

	switch (mcore_hdcp22->HDCP22_State) {
	case HDCP22_AKE_Init:
		MsgHandle_AKE_Init(PortID, msg_size);
		break;

	case HDCP22_AKE_No_Stored_Ekm:
		MsgHandle_AKE_No_Stored_Ekm(PortID, msg_size);
		break;

	case HDCP22_AKE_Stored_Ekm:
		MsgHandle_AKE_Stored_Ekm(PortID, msg_size);
		break;

	case HDCP22_LC_Init:
		MsgHandle_LC_Init(PortID, msg_size);
		break;

	case HDCP22_SKE_SEND_EKS:
		MsgHandle_SKE_SEND_EKS(PortID, msg_size);
		break;

	case HDCP22_AKE_Send_Pairing_Info:  // can't receive this msg,but valid when AKE No stored EKM
		MsgHandle_AKE_SEND_PAIRING_INFO(PortID, msg_size);
		break;

	default:
		HDMIRx_HDCP22_SwitchState(PortID, HDCP22_Idle);
		break;
	}
}

void hdmirx_hdcp22_init(u8 port_id, struct THDMIRx_HDCP22 *pHDCP22, struct HDMIRx_PortContext *pCtx)
{
	static bool isLoad;
	core_hdcp22[port_id] = pHDCP22;
	core_hdcp22[port_id]->pPortCtx = pCtx;
	core_hdcp22[port_id]->HDCP22_State = HDCP22_Idle;
	core_hdcp22[port_id]->TickCost = 0;

	if (isLoad)
		return;

	// default disable hdcp2.2, it will enable after load correct key
	HdmiRx_HDCP22_Enable(false);
	if (HdmiRx_HDCP22_ConfigHDCP22Key()) {
		HdmiRx_HDCP22_Enable(true);
		isLoad = true;
	}
}
