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
#ifndef _THDMIRX_HDCP22_H_
#define _THDMIRX_HDCP22_H_
#include "sunxi_hdmirx_hdcp22_protocol.h"
#include "../sunxi_hdmirx_system.h"
#include "../core/sunxi_hdmirx_core_portctx.h"

typedef enum _tagHDCP22_State {
	HDCP22_Idle = 0,
	HDCP22_AKE_Init = AKE_INIT,
	HDCP22_AKE_Send_Cert = AKE_SEND_CERT,
	HDCP22_AKE_No_Stored_Ekm = AKE_NO_STORED_EKM,
	HDCP22_AKE_Stored_Ekm = AKE_STORED_EKM,
	HDCP22_AKE_Send_H_Prime = AKE_SEND_H_PRIME,
	HDCP22_AKE_Send_Pairing_Info = AKE_SEND_PAIRING_INFO,
	HDCP22_LC_Init = LC_INIT,
	HDCP22_LC_Send_L_Prime = LC_SEND_L_PRIME,
	HDCP22_SKE_SEND_EKS = SKE_SEND_EKS,
	HDCP22_ReAuth = 100,
} HDCP22_State_e;

struct THDMIRx_HDCP22 {
	HDCP22_State_e HDCP22_State;
	HDCPMsgId_t CurMsgID;
	u8 Msg_Buffer[MAX_PACKED_MSG_SIZE];
	u32 TickCost;
	struct HDMIRx_PortContext *pPortCtx;
	HDCPContext m_HDCPContext;
};

void HDMIRx_HDCP22Task(u8 PortID);
void hdmirx_hdcp22_init(u8 port_id, struct THDMIRx_HDCP22 *pHDCP22, struct HDMIRx_PortContext *pCtx);

#endif /* _THDMIRX_HDCP22_H_ */
