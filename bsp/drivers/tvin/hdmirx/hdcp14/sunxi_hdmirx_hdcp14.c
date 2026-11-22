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
#include "sunxi_hdmirx_hdcp14.h"

struct THDMIRx_HDCP14 *core_hdcp14[HDMI_PORT_NUM];

struct THDMIRx_HDCP14 *hdmirx_hdcp14_phdcp14(u8 PortID)
{
	if (PortID > HDMI_PORT_NUM - 1)
		return NULL;
	return core_hdcp14[PortID - 1];
}

void hdmirx_hdcp14_task(u8 PortID)
{
	struct THDMIRx_HDCP14 *mcore_hdcp14;

	mcore_hdcp14 = hdmirx_hdcp14_phdcp14(PortID);
	if (mcore_hdcp14 == NULL)
		return;

	hdmirx_hw_hdcp14_isr_handle_bylink(PortID, &(mcore_hdcp14->pPortCtx->isHDCPRunning));
}

void hdmirx_hdcp14_get_status(THdcp14Info *pHdcp14Info)
{
	hdmirx_hw_hdcp14_get_status(pHdcp14Info);
}

void hdmirx_hdcp14_init(u8 port_id, struct THDMIRx_HDCP14 *pHDCP14, struct HDMIRx_PortContext *pCtx)
{
	core_hdcp14[port_id] = pHDCP14;
	core_hdcp14[port_id]->pPortCtx = pCtx;
	if (!hdmirx_hw_hdcp14_loadkey()) {
		hdmirx_err("%s: load hdcp1.4 key fail!!!!", __func__);
	}

	hdmirx_hw_hdcp14_enable_aksv_isr();
}
