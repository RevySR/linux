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
#ifndef _THDMIRX_PORT_H_
#define _THDMIRX_PORT_H_
#include "sunxi_hdmirx_system.h"
#include "sunxi_hdmirx_core_portctx.h"
#include "sunxi_hdmirx_core_event.h"
#include "sunxi_hdmirx_core_display.h"
#include "../hdcp14/sunxi_hdmirx_hdcp14.h"
#include "../hdcp22/sunxi_hdmirx_hdcp22.h"
#include "../hardware/sunxi_hdmirx_hw.h"

struct THDMIRx_Port {
	// HDCP
	struct THDMIRx_HDCP14 pHDMIRx_HDCP14;
	struct THDMIRx_HDCP22 pHDMIRx_HDCP22;

	struct HDMIRx_PortContext PortCtx;
	struct THDMIRx_Event pHDMIRxEvent;
	// support from display module
	struct THDMIRx_DisplayModuleCtx *pDisplayModuleCtx;
};

ssize_t port_core_dump_status(char *buf);

PortPathState_e port_core_get_portpathstate(struct THDMIRx_Port *pActivePort);

void port_core_set_portpathstate(struct THDMIRx_Port *pPort, PortPathState_e state);

void port_core_clear_sw_context(struct THDMIRx_Port *pPort);

void port_core_set_is_activeport(struct THDMIRx_Port *pPort, bool isActive);

bool port_core_get_hdcp_task_isactive(struct THDMIRx_Port *pPort);

void port_core_set_hdcp_task_isactive(struct THDMIRx_Port *pPort, bool isActive);

void port_core_get_hdcp14_status(THdcp14Info *pHdcp14Info);

void port_core_set_sm_task_isactive(struct THDMIRx_Port *pPort, bool isActive);

bool port_core_get_sm_task_isactive(struct THDMIRx_Port *pPort);

HdmiRxState_e port_core_get_hdmirx_state(struct THDMIRx_Port *pPort);

void port_core_set_remap(bool enable);

void port_core_set_hpd_time_interval(u32 val);

void port_core_send_hpd_event(struct THDMIRx_Port *pPort);

void port_core_send_switch_source_event(struct THDMIRx_Port *pPort, bool isActive);

void port_core_event_task(u8 PortID);

void port_core_hdcp_task(u8 PortID);

void port_core_statemachine_task(u8 PortID);

void port_core_init(u8 port_id, struct THDMIRx_Port *core, struct THDMIRx_DisplayModuleCtx *_pDisplayModuleCtx);

#endif /* _THDMIRX_PORT_H_ */
