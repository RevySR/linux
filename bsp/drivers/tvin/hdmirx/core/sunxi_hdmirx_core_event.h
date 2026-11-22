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
#ifndef _THDMIRX_EVENT_H_
#define _THDMIRX_EVENT_H_
#include <linux/init.h>
#include <linux/kfifo.h>
#include "sunxi_hdmirx_core_portctx.h"
#include "../hardware/sunxi_hdmirx_hw.h"
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
#include "../hardware/sunxi_hdmirx_hw_edid.h"
#endif
#include "../sunxi_hdmirx_system.h"
#include "../hrc/sunxi_hrc_define.h"

#define HPD_VALID_INTERVAL 200  // default HPD TIME

typedef struct _tagMcuCommParam {
	unsigned int BufLen;
	unsigned char Buffer[128];
} McuCommParam_t;

typedef enum _tagMsg_HDMIToMCUType {
	HDMI_TO_MCU_POWER_MODE = 0x10,
	HDMI_TO_MCU_SET_PARAMETER,
	HDMI_TO_MCU_FACTORY_COMMAND,
	HDMI_TO_MCU_CEC_MESSAGE,
	HDMI_TO_MCU_CEC_SETTING,
	HDMI_TO_MCU_REQUEST_INFORMATION,
	HDMI_TO_MCU_PULL_HDMI_HOTPLUG,
} Msg_HDMIToMCUType;

typedef enum _tagHDMISetParam {
	HDMI_PARAM_CMD_HDMIPortRemap = 0x0,
	HDMI_PARAM_CMD_UpdateEDID = 0x01,
	HDMI_PARAM_CMD_HOTPLUG,
	HDMI_PARAM_CMD_EDIDVersion,
	HDMI_PARAM_CMD_HDMI5VFlag,
	HDMI_PARAM_CMD_DynamicAudioMode,
	HDMI_PARAM_CMD_ResetEDIDModule = 0x20,
} HDMISetParam;

typedef enum _tagHPDState {
	HPDState_Idle,
	HPDState_Send_PullUp_CMD,
	HPDState_CMD_TimeInterval,
	HPDState_Send_PullDown_CMD,
} HPDState_e;

typedef enum _HDMIRxEventType {
	HDMIRxEventType_Invalid = 0,
	HDMIRxEventType_Hotplug,
	HDMIRxEventType_ISREvent,
	HDMIRxEventType_SwitchSource,
	HDMIRxEventType_MV_ConnectLink,
	HDMIRxEventType_MV_DisconnectLink,
	HDMIRxEventType_MV_BgPortScan,
	HDMIRxEventType_Max
} HDMIRxEventType_e;

typedef struct _tagHDMIRxEvent {
	HDMIRxEventType_e type;
	u8 PortID; /* 1 2*/
	u32 param;
} HDMIRxEvent_t;

typedef struct _tagHPDHandle {
	HPDState_e HPDState;
	u32 tick;
	bool HPD_Req;
	u8 HPD_CMD;
	bool is5V;
} HPDHandle_t;

struct THDMIRx_Event {
	struct kfifo *pEventQueue;
	HPDHandle_t HPDHandle;
	bool EventQueueLock;
};

//void HPD_CMD_Request(u8 PortID, u8 cmd);

void event_core_set_remap(bool enable);

void event_core_set_hpd_time_interval(u32 val);

void event_core_send_event(HDMIRxEvent_t event);

void event_core_scan_isr_task(struct HDMIRx_PortContext *pCtx);

void event_core_scan_port_task(struct HDMIRx_PortContext *pCtx);

void event_core_handle_event_task(u8 PortID, struct HDMIRx_PortContext *pCtx);

void event_core_init(u8 port_id, struct THDMIRx_Event *core);

void event_core_deinit(u8 port_id);

#endif /* _THDMIRX_EVENT_H_ */
