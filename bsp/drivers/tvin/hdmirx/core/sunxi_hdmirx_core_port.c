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
#include "sunxi_hdmirx_core_port.h"
#include "sunxi_hdmirx_drv.h"

const char *PortPathStateStrings[] = {
	"LinkDisconnect",
	"LinkDisconnecting",
	"LinkConnecting",
	"LinkConnected",
	"VideoOut"
};

const char *HdmiRxStateStrings[] = {
	"HDMIRX_STATE_NONE",
	"HDMIRX_STATE_INIT",
	"HDMIRX_STATE_SLEEP",
	"HDMIRX_STATE_IDLE",
	"HDMIRX_STATE_ACTIVE",
	"HDMIRX_STATE_RUNNING"
};

struct THDMIRx_Port *core_port[HDMI_PORT_NUM];

struct THDMIRx_Port *port_core_get_port(u8 PortID)
{
	if (PortID > HDMI_PORT_NUM)
		return NULL;
	return core_port[PortID - 1];
}

ssize_t port_core_dump_status(char *buf)
{
	ssize_t n = 0;
	int port_id = 0;

	for (port_id = 0; port_id < HDMI_PORT_NUM; port_id++) {
		n += sprintf(buf + n, "port%d\n", port_id);
		n += sprintf(buf + n, "    HDCP_TaskActive              = %d\n", port_core_get_hdcp_task_isactive(core_port[port_id]));
		n += sprintf(buf + n, "    StateMachine_TaskActive      = %d\n", port_core_get_sm_task_isactive(core_port[port_id]));
		n += sprintf(buf + n, "    5VState                      = %d\n", hdmirx_hw_getport_5vstate(port_id + 1));
		n += sprintf(buf + n, "    HpdState                     = %d\n", hdmirx_hw_getport_hpdstate(port_id));
		n += sprintf(buf + n, "    SignalValid                  = %d\n", hdmirx_hw_getport_signal_valid());
		n += sprintf(buf + n, "    PhyCDRLock                   = %d\n", hdmirx_hw_getport_phycdrlock());
		n += sprintf(buf + n, "    PathState                    = %s\n", PortPathStateStrings[port_core_get_portpathstate(core_port[port_id])]);
		n += sprintf(buf + n, "    HdmiRxState                  = %s\n", HdmiRxStateStrings[port_core_get_hdmirx_state(core_port[port_id])]);
	}

	return n;
}

void port_core_clear_sw_context(struct THDMIRx_Port *pPort)
{
	// clear ctx
	portctx_core_context_clear(pPort->PortCtx.PortID);
}

PortPathState_e port_core_get_portpathstate(struct THDMIRx_Port *pActivePort)
{
	return pActivePort->PortCtx.PortPathState;
}

void port_core_set_portpathstate(struct THDMIRx_Port *pPort, PortPathState_e state)
{
	pPort->PortCtx.PortPathState = state;
}

bool port_core_get_is_activeport(struct THDMIRx_Port *pPort)
{
	return pPort->PortCtx.isActivePort;
}

void port_core_set_is_activeport(struct THDMIRx_Port *pPort, bool isActive)
{
	pPort->PortCtx.isActivePort = isActive;
}

bool port_core_get_hdcp_task_isactive(struct THDMIRx_Port *pPort)
{
	return pPort->PortCtx.TaskCtx.HDCP_TaskActive;
}

void port_core_set_hdcp_task_isactive(struct THDMIRx_Port *pPort, bool isActive)
{
	pPort->PortCtx.TaskCtx.HDCP_TaskActive = isActive;
}

void port_core_get_hdcp14_status(THdcp14Info *pHdcp14Info)
{
	hdmirx_hdcp14_get_status(pHdcp14Info);
}

bool port_core_get_sm_task_isactive(struct THDMIRx_Port *pPort)
{
	return pPort->PortCtx.TaskCtx.StateMachine_TaskActive;
}

void port_core_set_sm_task_isactive(struct THDMIRx_Port *pPort, bool isActive)
{
	pPort->PortCtx.TaskCtx.StateMachine_TaskActive = isActive;
	port_info("pPort->PortCtx.TaskCtx.StateMachine_TaskActive = %d\n", pPort->PortCtx.TaskCtx.StateMachine_TaskActive);
}

HdmiRxState_e port_core_get_hdmirx_state(struct THDMIRx_Port *pPort)
{
	return pPort->PortCtx.StateMachineCtx.HdmiRxState;
}

void port_core_set_remap(bool enable)
{
	event_core_set_remap(enable);
}

void port_core_set_hpd_time_interval(u32 val)
{
	event_core_set_hpd_time_interval(val);
}

void port_core_send_hpd_event(struct THDMIRx_Port *pPort)
{
	HDMIRxEvent_t event;
	memset(&event, 0, sizeof(HDMIRxEvent_t));
	event.type = HDMIRxEventType_Hotplug;
	event.PortID = pPort->PortCtx.PortID;
	event_core_send_event(event);
	hdmirx_inf("%s: port %d send HPD event\n", __func__, event.PortID);
}

void port_core_send_switch_source_event(struct THDMIRx_Port *pPort, bool isActive)
{
	HDMIRxEvent_t event;
	event.type = HDMIRxEventType_SwitchSource;
	event.PortID = pPort->PortCtx.PortID;
	event.param = isActive;
	event_core_send_event(event);
	hdmirx_inf("%s: port %d send SwitchSource event isActive %d\n", __func__, event.PortID, isActive);
}

bool port_core_timing_monitor_task(struct HDMIRx_PortContext *pCtx, u8 *pSignalIndex, u32 *pSignalID)
{
	struct THDMIRx_Port *mcore_port;
	ThdmRxTimingParam newTiming;

	mcore_port = port_core_get_port(pCtx->PortID);
	if (mcore_port == NULL)
		return false;
	memset(&newTiming, 0, sizeof(ThdmRxTimingParam));
	hdmirx_video_hw_get_timing_param(&newTiming, pCtx);
	if (portctx_core_check_timingdiff(pCtx->PortID, &(pCtx->videoCtx.ctx.tTimingParam), &newTiming)) {
		memcpy(&(pCtx->videoCtx.ctx.tTimingParam), &newTiming, sizeof(ThdmRxTimingParam));
		pCtx->videoCtx.DetectTimingValidTick = get_current_tick();
		//hdmirx_inf("DetectTimingValidTick = %d", pCtx->videoCtx.DetectTimingValidTick);
		disp_core_setmute(true, true);
		/*notify nosignal to the app promptly when timing change to solve
		the problem this from power logo to main interface flasing greeen for RUKU STB*/
		disp_core_set_signal(AI_SIGNAL_MODE_NO_SIGNAL, &(mcore_port->PortCtx));
	} else {
		if (compare_tick_count(pCtx->videoCtx.DetectTimingValidTick, HDMIRX_DETECT_TIMING_TICK)) {
			// signal stable
			//hdmirx_inf("signal stable DetectTimingValidTick = %d", pCtx->videoCtx.DetectTimingValidTick);
			if (0 != pCtx->videoCtx.DetectTimingValidTick) {
				port_info("port%d new timing HActive:0x%x VActive:0x%x bPixelRep:%d\n", pCtx->PortID,
						pCtx->videoCtx.ctx.tTimingParam.numActivePixelsPerLine, pCtx->videoCtx.ctx.tTimingParam.numActiveLines,
						pCtx->videoCtx.ctx.tTimingParam.bpixRep);
				// new timing,find signal ID
				if (disp_core_detect_signal_bydb(&pCtx->videoCtx.ctx.tTimingParam, pSignalIndex, pSignalID) ==
					false) {
					hdmirx_err("%s: This timing cann't match any timing in database!!!\n", __func__);
					pCtx->videoCtx.ctx.wCurVidFormat = NONE_VIDEO_IN_FORMAT;
					pCtx->videoCtx.DetectTimingValidTick = get_current_tick();
					hdmirx_video_hw_toggle_pd_idclk_reset();

					if (++pCtx->videoCtx.DetectTiming_TimeOutCount > HDMIRX_DETECT_TIMING_TIMEOUT_COUNT) {
						pCtx->videoCtx.DetectTiming_TimeOutCount = 0;

						if (AI_SIGNAL_MODE_UNKNOW != disp_core_get_signal()) {
							hdmirx_err("port%d unkonw signal!!!\n", pCtx->PortID);
							disp_core_set_signal(AI_SIGNAL_MODE_UNKNOW, &(mcore_port->PortCtx));
						}

						hdmirx_err("%s: port%d detect timing failed!!\n", __func__, pCtx->PortID);
					}
					return false;
				} else {
					// Some CVTE device change resolution, it always in running mode
					// So need do audio reset when detect valid timing
					hdmirx_audio_hw_pd_reset();
					disp_core_fix_timing(*pSignalIndex, &pCtx->videoCtx.ctx.tTimingParam);
				}

				if ((pCtx->videoCtx.ctx.CurVideoMode != VIDEO_MODE_DVI) &&
					(!packet_core_avi_handle(&pCtx->PacketCtx.ctx))) {
					pCtx->videoCtx.ctx.wCurVidFormat = NONE_VIDEO_IN_FORMAT;
					pCtx->videoCtx.DetectTimingValidTick = get_current_tick();
					hdmirx_err("%s: Can not get valid AVI infoframe!!!!!\n", __func__);
					return false;
				}

				pCtx->videoCtx.DetectTiming_TimeOutCount = 0;
				pCtx->videoCtx.ctx.ucCurSignalIndex = *pSignalIndex;
				port_info("%s: port%d detect new timing,signal ID=0x%x index=%d\n", __func__, pCtx->PortID, *pSignalID, *pSignalIndex);
			} else {
				// still old timing
				*pSignalIndex = pCtx->videoCtx.ctx.ucCurSignalIndex;
				*pSignalID = disp_core_get_signal_id_fromdb(*pSignalIndex);
			}

			pCtx->videoCtx.DetectTimingValidTick = 0;
			return true;
		}
	}

	return false;
}

void port_core_audio_monitor_task(struct HDMIRx_PortContext *pCtx)
{
	if (pCtx->isActivePort) {
		portctx_core_audio_monitor(pCtx);
	}
}

void port_core_signal_monitor_task(struct HDMIRx_PortContext *pCtx)
{
	u8 ucNewIndex = 0;
	u32 dwNewSignal = AI_SIGNAL_MODE_UNKNOW;
	bool isTimingStable = port_core_timing_monitor_task(pCtx, &ucNewIndex, &dwNewSignal);
	if (isTimingStable) {
		// detect signal stable
		pCtx->videoCtx.DetectTiming_TimeOutCount = 0;
		portctx_core_signal_monitor(pCtx->PortID, ucNewIndex, dwNewSignal, pCtx);
	} else {
		pCtx->videoCtx.ctx.eVideoState = HDMIRX_VIDEO_STATE_MEASURE;
		pCtx->videoCtx.DetectSignalValidTick = get_current_tick();
	}
}

void port_core_avmute_detect_task(struct HDMIRx_PortContext *pCtx)
{
	struct hrc_from_hdmirx_avmute hrc_avmute_info;
	u8 regVal = hdmirx_hw_get_avmute_state();
	if (hdmirx_readbit(regVal, AVSetMuteBit)) {
		if (!pCtx->bAVMute) {
			hrc_avmute_info.PortID = pCtx->PortID;
			hrc_avmute_info.avmute = true;
			sunxi_hrc_call_notifiers(AVMUTE_CHANGE, &hrc_avmute_info);
			hdmirx_hw_video_enable_output(false);
			hdmirx_hw_audio_enable_output(false);
			pCtx->bAVMute = true;
			pCtx->AVMuteTick = get_current_tick();
			video_info("Set AVMUTE!\n");
		}
		return;
	}

	if (hdmirx_readbit(regVal, AVClrMuteBit)) {
		if (pCtx->bAVMute) {
			hrc_avmute_info.PortID = pCtx->PortID;
			hrc_avmute_info.avmute = false;
			sunxi_hrc_call_notifiers(AVMUTE_CHANGE, &hrc_avmute_info);
			hdmirx_hw_video_enable_output(true);
			hdmirx_hw_audio_enable_output(true);
			pCtx->bAVMute = false;
			pCtx->AVMuteTick = 0;
			video_info("Clear AVMUTE!\n");
		}
		return;
	}

	if (pCtx->bAVMute && pCtx->AVMuteTick) {
		if ((regVal == AVMUTE_VALUE) && compare_tick_count(pCtx->AVMuteTick, AVMUTE_TIMEOUT)) {
			hrc_avmute_info.PortID = pCtx->PortID;
			hrc_avmute_info.avmute = false;
			sunxi_hrc_call_notifiers(AVMUTE_CHANGE, &hrc_avmute_info);
			pCtx->AVMuteTick = 0;
			hdmirx_hw_video_enable_output(true);
			hdmirx_hw_audio_enable_output(true);
			pCtx->bAVMute = false;
			video_info("Clear AVMUTE Due to Timeout!\n");
		}
	}
}

void port_core_statemachine_sleep_pre_action(u8 PortID)
{
	struct THDMIRx_Port *mcore_port;
	log_trace1(PortID);

	mcore_port = port_core_get_port(PortID);
	if (mcore_port == NULL)
		return ;

	// driver
	hdmirx_hw_sm_sleep_pre_action();
	if (mcore_port->PortCtx.isActivePort) {
		// audio power down
		hdmirx_audio_hw_power_down_apll();
	}
	// ctx
	//event_queue_flush(PortID);
	// active port send no signal when lost 5V
	if (HDMIRX_STATE_IDLE <= mcore_port->PortCtx.StateMachineCtx.HdmiRxState) {
		if (mcore_port->PortCtx.isActivePort) {
			// send no signal
			disp_core_set_signal(AI_SIGNAL_MODE_NO_SIGNAL, &(mcore_port->PortCtx));
		}
	}
}

void port_core_statemachine_idle_pre_action(u8 PortID)
{
	struct THDMIRx_Port *mcore_port;
	log_trace1(PortID);

	mcore_port = port_core_get_port(PortID);
	if (mcore_port == NULL)
		return ;

	// driver
	hdmirx_hw_sm_idle_pre_action();
	if (mcore_port->PortCtx.isActivePort) {
#if (HDMIRX_USE_APLL)
		hdmirx_audio_hw_power_up_apll();
		hdmirx_audio_hw_reset_apll();
		hdmirx_audio_hw_reset_audio_block(&(mcore_port->PortCtx.audioCtx));
#else
		hdmirx_audio_hw_pd_reset();
#endif
	}
	// ctx

	// init detect
	mcore_port->PortCtx.videoCtx.DetectSignalValidTick = get_current_tick();
	mcore_port->PortCtx.videoCtx.DetectTimingValidTick = get_current_tick();
}

void port_core_statemachine_active_pre_action(u8 PortID)
{
	struct THDMIRx_Port *mcore_port;
	log_trace1(PortID);

	mcore_port = port_core_get_port(PortID);
	if (mcore_port == NULL)
		return ;

	// driver
	hdmirx_hw_sm_active_pre_action();
	// ctx

	// init detect
	mcore_port->PortCtx.videoCtx.DetectSignalValidTick = get_current_tick();
	mcore_port->PortCtx.videoCtx.DetectTimingValidTick = get_current_tick();
}

void port_core_statemachine_running_pre_action(u8 PortID)
{
	struct THDMIRx_Port *mcore_port;
	log_trace1(PortID);

	mcore_port = port_core_get_port(PortID);
	if (mcore_port == NULL)
		return ;

	// driver
	hdmirx_hw_sm_running_pre_action();
	// set AV mute before signal stable
	disp_core_setmute(true, true);
	// ctx
	if (mcore_port->PortCtx.videoCtx.TmdsCtx.bFreqDetStart) {
		mcore_port->PortCtx.videoCtx.TmdsCtx.bFreqDetStart = false;
		hdmirx_video_hw_tmds_freqdetect(&(mcore_port->PortCtx.videoCtx));
	}

	mcore_port->PortCtx.videoCtx.DetectTiming_TimeOutCount = 0;
}

void port_core_switchstate_pre_action(u8 PortID, HdmiRxState_e new_state)
{
	struct THDMIRx_Port *mcore_port;

	mcore_port = port_core_get_port(PortID);
	if (mcore_port == NULL)
		return ;

	switch (new_state) {
	case HDMIRX_STATE_INIT:
		break;

	case HDMIRX_STATE_SLEEP:
		port_core_statemachine_sleep_pre_action(PortID);
		break;

	case HDMIRX_STATE_IDLE:
		port_core_statemachine_idle_pre_action(PortID);
		break;

	case HDMIRX_STATE_ACTIVE:
		port_core_statemachine_active_pre_action(PortID);
		break;

	case HDMIRX_STATE_RUNNING:
		port_core_statemachine_running_pre_action(PortID);
		break;

	default:
		break;
	}
}

void port_core_switch_state(u8 PortID, HdmiRxState_e new_state)
{
	struct THDMIRx_Port *mcore_port;

	mcore_port = port_core_get_port(PortID);
	if (mcore_port == NULL)
		return ;

	if (mcore_port->PortCtx.StateMachineCtx.HdmiRxState == new_state)
		return;
	//pre action
	port_core_switchstate_pre_action(PortID, new_state);
	port_info("%s port%d SwitchState from %d to %d\n", __func__, mcore_port->PortCtx.PortID, mcore_port->PortCtx.StateMachineCtx.HdmiRxState, new_state);
	mcore_port->PortCtx.StateMachineCtx.HdmiRxState = new_state;
}

void port_core_statemachine_Init(u8 PortID)
{
	port_core_switch_state(PortID, HDMIRX_STATE_SLEEP);
}

void port_core_statemachine_sleep(u8 PortID)
{
	if (hdmirx_hw_getport_5vstate(PortID)) {
		port_core_switch_state(PortID, HDMIRX_STATE_IDLE);
	}
}

void port_core_statemachine_idle(u8 PortID)
{
	if (!hdmirx_hw_getport_5vstate(PortID)) {
		port_core_switch_state(PortID, HDMIRX_STATE_SLEEP);
	} else if (hdmirx_hw_getport_signal_valid()) {
		port_core_switch_state(PortID, HDMIRX_STATE_ACTIVE);
	}
}

void port_core_statemachine_active(u8 PortID)
{
	if (!hdmirx_hw_getport_5vstate(PortID)) {
		port_core_switch_state(PortID, HDMIRX_STATE_SLEEP);
	} else if (!hdmirx_hw_getport_signal_valid()) {
		port_core_switch_state(PortID, HDMIRX_STATE_IDLE);
	} else if (hdmirx_hw_getport_phycdrlock()) {
		port_core_switch_state(PortID, HDMIRX_STATE_RUNNING);
	}
}

void port_core_statemachine_running(u8 PortID)
{
	struct THDMIRx_Port *mcore_port;

	mcore_port = port_core_get_port(PortID);
	if (mcore_port == NULL)
		return ;

	if (!hdmirx_hw_getport_5vstate(PortID)) {
		portctx_core_context_clear(PortID);
		port_core_switch_state(PortID, HDMIRX_STATE_SLEEP);
	} else if (!hdmirx_hw_getport_signal_valid()) {
		portctx_core_context_clear(PortID);
		port_core_switch_state(PortID, HDMIRX_STATE_IDLE);

		hdmirx_wrn("port%d invalid signal!!!\n", PortID);
		disp_core_set_signal(AI_SIGNAL_MODE_NO_SIGNAL, &(mcore_port->PortCtx));

	} else if (!hdmirx_hw_getport_phycdrlock()) {
		portctx_core_context_clear(PortID);
		port_core_switch_state(PortID, HDMIRX_STATE_ACTIVE);
	}

	if (mcore_port->PortCtx.StateMachineCtx.HdmiRxState == HDMIRX_STATE_RUNNING) {
		port_core_avmute_detect_task(&(mcore_port->PortCtx));
		if (!mcore_port->PortCtx.bAVMute) {
			port_core_signal_monitor_task(&(mcore_port->PortCtx));
			port_core_audio_monitor_task(&(mcore_port->PortCtx));
		}
	} else {
		disp_core_setmute(true, true);
	}
}

void port_core_statemachine_task(u8 PortID)
{
	struct THDMIRx_Port *mcore_port;

	mcore_port = port_core_get_port(PortID);
	if (mcore_port == NULL)
		return ;

	if (!mcore_port->PortCtx.TaskCtx.StateMachine_TaskActive)
		return;

	switch (mcore_port->PortCtx.StateMachineCtx.HdmiRxState) {
	case HDMIRX_STATE_INIT:
		port_core_statemachine_Init(PortID);
		break;

	case HDMIRX_STATE_SLEEP:
		port_core_statemachine_sleep(PortID);
		break;

	case HDMIRX_STATE_IDLE:
		port_core_statemachine_idle(PortID);
		break;

	case HDMIRX_STATE_ACTIVE:
		port_core_statemachine_active(PortID);
		break;

	case HDMIRX_STATE_RUNNING:
		port_core_statemachine_running(PortID);
		break;

	default:
		break;
	}
}

void port_core_hdcp_task(u8 PortID)
{
	struct THDMIRx_Port *mcore_port;

	mcore_port = port_core_get_port(PortID);
	if (mcore_port == NULL)
		return ;

	if (!mcore_port->PortCtx.TaskCtx.HDCP_TaskActive)
		return;
	hdmirx_hdcp14_task(PortID);
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_HDCP22)
	HDMIRx_HDCP22Task(PortID);
#endif
}

void port_core_event_task(u8 PortID)
{
	struct THDMIRx_Port *mcore_port;

	mcore_port = port_core_get_port(PortID);
	if (mcore_port == NULL)
		return ;

	event_core_handle_event_task(PortID, &(mcore_port->PortCtx));  // always active,solve pEventQueue

	if (!mcore_port->PortCtx.TaskCtx.Event_TaskActive)
		return;

	mcore_port->PortCtx.is5V = hdmirx_hw_getport_5vstate(PortID);
	//solve interrupt
	event_core_scan_isr_task(&(mcore_port->PortCtx));
	event_core_scan_port_task(&(mcore_port->PortCtx));
}

void port_core_init(u8 port_id, struct THDMIRx_Port *core, struct THDMIRx_DisplayModuleCtx *_pDisplayModuleCtx)
{
	core_port[port_id] = core;
	core_port[port_id]->pDisplayModuleCtx = _pDisplayModuleCtx;

	portctx_core_context_init(port_id, &core_port[port_id]->PortCtx);
	// init port_ctx
	core_port[port_id]->PortCtx.PortID = port_id + 1;
	core_port[port_id]->PortCtx.LinkID = LinkBaseID_0;
	core_port[port_id]->PortCtx.isActivePort = false;
	core_port[port_id]->PortCtx.isHDCPRunning = true;
	core_port[port_id]->PortCtx.TaskCtx.Event_TaskActive = true;
	core_port[port_id]->PortCtx.StateMachineCtx.HdmiRxState = HDMIRX_STATE_INIT;
	core_port[port_id]->PortCtx.TaskCtx.StateMachine_TaskActive = false;
	core_port[port_id]->PortCtx.PortPathState = PortPathState_LinkDisconnect;

	event_core_init(port_id, &core_port[port_id]->pHDMIRxEvent);
	hdmirx_hdcp14_init(port_id, &core_port[port_id]->pHDMIRx_HDCP14, &core_port[port_id]->PortCtx);
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_HDCP22)
	hdmirx_hdcp22_init(port_id, &core_port[port_id]->pHDMIRx_HDCP22, &core_port[port_id]->PortCtx);
#endif
	core_port[port_id]->PortCtx.PortPathState = PortPathState_LinkConnected;
	hdmirx_inf("THDMIRx_Port start!!\n");
}
