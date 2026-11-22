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
#include <linux/slab.h>
#include "sunxi_hdmirx_core_event.h"
#include "../sunxi_hdmirx_define.h"
#include "../sunxi_hdmirx_drv.h"

#if (HDMIRX_PORT_NEEDREMAP)
	static bool isRemap;
#endif

static u32 HPD_TimeInterval = HPD_VALID_INTERVAL;

struct THDMIRx_Event *core_event[HDMI_PORT_NUM];

struct THDMIRx_Event *event_core_get_event(u8 PortID)
{
	if (PortID > HDMI_PORT_NUM)
		return NULL;
	return core_event[PortID - 1];
}

void event_queue_init(u8 PortID)
{
	int ret;
	struct THDMIRx_Event *mcore_event;

	mcore_event = event_core_get_event(PortID);
	if (mcore_event == NULL)
		return;

	mcore_event->pEventQueue = kzalloc(sizeof(struct kfifo), GFP_KERNEL);
	if (!mcore_event->pEventQueue) {
		hdmirx_err("%s:  alloc pEventQueue memory failed!!!\n", __func__);
	}

	ret = kfifo_alloc(mcore_event->pEventQueue, sizeof(HDMIRxEvent_t) * 128, GFP_KERNEL);
	if (ret != 0) {
		hdmirx_err("%s:  Failed to alloc pEventQueue.\n", __func__);
	}
}

void event_queue_deinit(u8 PortID)
{
	struct THDMIRx_Event *mcore_event;

	mcore_event = event_core_get_event(PortID);
	if (mcore_event == NULL)
		return;

	//kfifo_free(mcore_event->pEventQueue);
	kfree(mcore_event->pEventQueue);
}

bool event_queue_push(u8 PortID, HDMIRxEvent_t *pEvent)
{
	struct THDMIRx_Event *mcore_event;

	mcore_event = event_core_get_event(PortID);
	if (mcore_event == NULL)
		return false;

	if (kfifo_is_full(mcore_event->pEventQueue) == 0) {
		if (kfifo_in(mcore_event->pEventQueue, pEvent, sizeof(HDMIRxEvent_t)) != sizeof(HDMIRxEvent_t)) {
			hdmirx_err("%s:  kfifo_in data is error.\n", __func__);
			return false;
		}
		return true;
	}
	event_info("%s:  pEventQueue is full.\n", __func__);
	return false;
}

bool event_queue_pop(u8 PortID, HDMIRxEvent_t *pEvent)
{
	struct THDMIRx_Event *mcore_event;

	mcore_event = event_core_get_event(PortID);
	if (mcore_event == NULL)
		return false;

	if (kfifo_is_empty(mcore_event->pEventQueue) == 0) {
		if (kfifo_out(mcore_event->pEventQueue, pEvent, sizeof(HDMIRxEvent_t)) != sizeof(HDMIRxEvent_t)) {
			hdmirx_err("%s:  kfifo_out data is error.\n", __func__);
			return false;
		}
		return true;
	}
	//hdmirx_inf("%s:  pEventQueue is empty.\n", __func__);
	return false;
}

void event_queue_flush(u8 PortID)
{
	struct THDMIRx_Event *mcore_event;

	mcore_event = event_core_get_event(PortID);
	if (mcore_event == NULL)
		return;

	kfifo_reset(mcore_event->pEventQueue);
}

void event_core_send_event(HDMIRxEvent_t event)
{
	struct THDMIRx_Event *mcore_event;

	mcore_event = event_core_get_event(event.PortID);
	if (mcore_event == NULL)
		return;

	mcore_event->EventQueueLock = true;
	event_queue_push(event.PortID, &event);
	mcore_event->EventQueueLock = false;
}

void event_core_set_remap(bool enable)
{
	isRemap = enable;
}

void event_core_set_hpd_time_interval(u32 val)
{
	event_info("%s: SetHPDTimeInterval from %d to %d\n", __func__, HPD_TimeInterval, val);
	HPD_TimeInterval = val;
}

void event_core_hpd_switch_state(u8 PortID, HPDState_e new_state)
{
	struct THDMIRx_Event *mcore_event;

	mcore_event = event_core_get_event(PortID);
	if (mcore_event == NULL)
		return;

	if (HPDState_CMD_TimeInterval == new_state) {
		mcore_event->HPDHandle.tick = get_current_tick();
	} else if (HPDState_Idle == new_state) {
		// clear ctx
		// memset(&HPDHandle,0,sizeof(HPDHandle_t));
	}

	mcore_event->HPDHandle.HPDState = new_state;
}

void event_core_hpd_state_handle(u8 PortID)
{
	struct THDMIRx_Event *mcore_event;

	mcore_event = event_core_get_event(PortID);
	if (mcore_event == NULL)
		return;

	switch (mcore_event->HPDHandle.HPDState) {
		case HPDState_Send_PullDown_CMD: {
			mcore_event->HPDHandle.HPD_CMD = CMD_HOTPLUG_PULLDOWN;
			hdmirx_hw_send_hpd_cmd(mcore_event->HPDHandle.HPD_CMD, PortID);
			if (mcore_event->HPDHandle.HPD_Req)
				event_core_hpd_switch_state(PortID, HPDState_CMD_TimeInterval);
			else
				event_core_hpd_switch_state(PortID, HPDState_Idle);

		} break;

		case HPDState_CMD_TimeInterval: {
			if (compare_tick_count(mcore_event->HPDHandle.tick, HPD_TimeInterval)) {
				event_core_hpd_switch_state(PortID, HPDState_Send_PullUp_CMD);
			}
		} break;

		case HPDState_Send_PullUp_CMD: {
			mcore_event->HPDHandle.HPD_CMD = CMD_HOTPLUG_PULLUP;
			hdmirx_hw_send_hpd_cmd(mcore_event->HPDHandle.HPD_CMD, PortID);
			event_core_hpd_switch_state(PortID, HPDState_Idle);
		} break;

		default: {
			event_core_hpd_switch_state(PortID, HPDState_Idle);
		} break;
	}
}

void event_core_switch_source_handle(u8 PortID, u8 isActive, struct HDMIRx_PortContext *pCtx)
{
	if (!isActive) {
		// switch out

		// hotplug requirment from AW customer CVTE
		event_info("%s: port%d switch source 5V pull down", __func__, PortID);
		// HPD_CMD_Request(port_id, CMD_PULL_DOWN);
		pCtx->PortPathState = PortPathState_LinkConnected;
		pCtx->StateMachineCtx.HdmiRxState = HDMIRX_STATE_SLEEP;
		event_queue_flush(PortID);
	} else {
		// switch in

		// for power saving, enable clk at first when switch source in
		if (pCtx->is5V)
			hdmirx_hw_mvtop_icg_enable(0, true);
	}
}

bool event_core_isr_pre_handle(struct HDMIRx_PortContext *pCtx, HDMIRxEvent_t *pEvent)
{
	struct THDMIRx_Event *mcore_event;
	eHdmiRxMsgID IsrMsg;
	bool ret = true;

	mcore_event = event_core_get_event(pEvent->PortID);
	if (mcore_event == NULL)
		return false;

	pEvent->param = pEvent->param & 0xffff;
	IsrMsg = (eHdmiRxMsgID)pEvent->param;
	switch (IsrMsg) {
	case MSG_HDMIRX_INTR_PKT_DIFF_AI:
	case MSG_HDMIRX_INTR_PKT_DIFF_ACR:
	case MSG_HDMIRX_INTR_PKT_DIFF_ACP:
	case MSG_HDMIRX_INTR_AUDIO_CS_DIFF:
	case MSG_HDMIRX_INTR_AUDIO_PLL_LOCKED:
		// audio packet valid only if port active
		if (!pCtx->isActivePort)
			ret = false;
		break;

	case MSG_HDMIRX_INTR_AUDIO_FIFO_UNDERRUN:
	case MSG_HDMIRX_INTR_AUDIO_FIFO_OVERRUN:
	case MSG_HDMIRX_INTR_AUDIO_CHECKSUM_ERROR:
	case MSG_HDMIRX_INTR_AUDIO_STATUS_BIT_ERROR:
	case MSG_HDMIRX_INTR_AUDIO_NO_ASP:
		// audio isr valid only if port active and signal valid
		if ((!pCtx->isActivePort) || (pCtx->StateMachineCtx.HdmiRxState != HDMIRX_STATE_RUNNING)) {
			ret = false;
		}
		break;

	case MSG_HDMIRX_INTR_DVI_LOCKED:
	case MSG_HDMIRX_INTR_HDMI_LOCKED:
		// this isr should handle after phycdr locked or is invalid
		if (pCtx->StateMachineCtx.HdmiRxState != HDMIRX_STATE_RUNNING) {
			ret = false;
		}
		break;

	default:
		break;
	}

	return ret;
}

void event_core_isr_handle(struct HDMIRx_PortContext *pCtx, HDMIRxEvent_t *pEvent)
{
	eHdmiRxMsgID IsrMsg = (eHdmiRxMsgID)pEvent->param;
	event_info("%s: port%d is5v:%d handle isr event:0x%x\n", __func__, pCtx->PortID, pCtx->is5V, IsrMsg);
	switch (IsrMsg) {
	case MSG_HDMIRX_INTR_PHY_INT_FREQ_DET:
		// pCtx->videoCtx.Video_DriverCallBack.Video_TMDS_FreqDetect(pCtx->LinkBase,&(pCtx->videoCtx));
		pCtx->videoCtx.TmdsCtx.bFreqDetStart = true;
		break;

	case MSG_HDMIRX_INTR_PHY_UNLOCKED:
		break;

	case MSG_HDMIRX_INTR_DVI_LOCKED:
		hdmirx_video_hw_update_hdmimode(VIDEO_MODE_DVI, &(pCtx->videoCtx));
		break;

	case MSG_HDMIRX_INTR_HDMI_LOCKED:
	case MSG_HDMIRX_INTR_PKT_LOCKED:
		hdmirx_video_hw_update_hdmimode(VIDEO_MODE_HDMI, &(pCtx->videoCtx));
		// After hdmi_locked interrupt comes, always toggle bch_err_cnt_rst to clear bch_cnt to 0. (Natsuko Ibuki solution for BCH50
		// since SX7B)
		HdmiRx_HDCP22_BCH_ErrorCount_Reset();
		break;

	case MSG_HDMIRX_INTR_VTOTAL_CHANGED:
		// enter VRR mode
		//hdmirx_video_hw_set_vrrmode(true);
		event_info("%s: Enter VRR mode!\n", __func__);
		break;

	case MSG_HDMIRX_INTR_PKT_DIFF_GCP:
		if (packet_core_gcp_hanlde(&(pCtx->PacketCtx.ctx))) {
		}
		break;

	case MSG_HDMIRX_INTR_PKT_DIFF_VSI_LLC:
	case MSG_HDMIRX_INTR_PKT_DIFF_GP2:
		if (packet_core_vsi_llc_handle(&(pCtx->PacketCtx.ctx))) {
			pCtx->videoCtx.ctx.bNewDbVisionLowLatencyMode = pCtx->PacketCtx.ctx.tVSIInfoFrame.DbVision_LowLatency;
		}
		break;

	case MSG_HDMIRX_INTR_PKT_DIFF_SPDI:
		if (packet_core_spdi_handle(&(pCtx->PacketCtx.ctx))) {
			if (pCtx->PacketCtx.ctx.tFreeSyncSPDI.bFreeSyncActive || pCtx->PacketCtx.ctx.tFreeSyncSPDI.bFreeSyncEnabled) {
				hdmirx_video_hw_set_vrrmode(true);
				event_info("%s: Enter VRR mode!\n", __func__);
			} else {
				hdmirx_video_hw_set_vrrmode(false);
				event_info("%s: Leave VRR mode!\n", __func__);
			}
		}
		break;

	case MSG_HDMIRX_INTR_PKT_DIFF_AVI: {
		// u8 PixelRepetition = pCtx->PacketCtx.ctx.tAVIInfoFrame.PixelRepetition;
		eHdmiRxColorFmt color_format = pCtx->PacketCtx.ctx.tAVIInfoFrame.ColorSpace.Model;
		if (packet_core_avi_handle(&(pCtx->PacketCtx.ctx))) {
			// if (PixelRepetition != pCtx->PacketCtx.ctx.tAVIInfoFrame.PixelRepetition)
			hdmirx_video_hw_update_pixel_repetition(pCtx->PacketCtx.ctx.tAVIInfoFrame.PixelRepetition);

			if (color_format != pCtx->PacketCtx.ctx.tAVIInfoFrame.ColorSpace.Model)
				hdmirx_video_hw_update_colorspace_model(pCtx->PacketCtx.ctx.tAVIInfoFrame.ColorSpace.Model);
		}
	} break;

	case MSG_HDMIRX_INTR_PKT_DIFF_AI:
		if (packet_core_ai_handle(&(pCtx->PacketCtx.ctx))) {
		}
		break;

	case MSG_HDMIRX_INTR_PKT_DIFF_ACR:
		break;

	case MSG_HDMIRX_INTR_AUDIO_CS_DIFF: {
		struct hrc_from_hdmirx_audio hrc_audio_info;
		hdmirx_audio_hw_get_n_cts(&pCtx->audioCtx);
		hdmirx_audio_hw_get_fs_from_cs(&pCtx->audioCtx);
		event_info("%s: audio param:CTS %d N %d fsrate %d audioPLLfs %d audioType 0x%x\n", __func__, pCtx->audioCtx.ctx.CTS, pCtx->audioCtx.ctx.N, pCtx->audioCtx.ctx.fs,
			pCtx->audioCtx.ctx.audioPLLfs, pCtx->audioCtx.ctx.audioType);
		pCtx->audioCtx.sui32PrevFs = 0;
		pCtx->audioCtx.sui32PrevN = 0;

		hrc_audio_info.PortID = pCtx->PortID;
		hrc_audio_info.fs = pCtx->audioCtx.ctx.fs;
		sunxi_hrc_call_notifiers(AUDIO_FSRATE_CHANGE, &hrc_audio_info);
#if (HDMIRX_USE_APLL)
		hdmirx_audio_hw_set_apll(&pCtx->audioCtx);
#endif
		}
		break;

	case MSG_HDMIRX_INTR_AUDIO_FIFO_UNDERRUN:
	case MSG_HDMIRX_INTR_AUDIO_FIFO_OVERRUN: {
		if (++pCtx->audioCtx.ctx.fifoErrCnt > AUDIO_FIFO_ERR_THRESHOLD) {
			// reset audio processing block
			event_info("%s: audio error(0x%x) !!!!\n", __func__, IsrMsg);
			portctx_core_audio_context_clear(pCtx->PortID);
#if (HDMIRX_USE_APLL)
			hdmirx_audio_hw_reset_audio_block(&pCtx->audioCtx);
#else
			hdmirx_audio_hw_pd_reset();
#endif
			pCtx->audioCtx.ctx.fifoErrCnt = 0;
		}

	} break;

	case MSG_HDMIRX_INTR_AUDIO_PLL_LOCKED:
		// enable i2s out
		hdmirx_audio_hw_i2s_enable_output(true);
		break;

	case MSG_HDMIRX_INTR_AUDIO_CHECKSUM_ERROR:
	case MSG_HDMIRX_INTR_AUDIO_STATUS_BIT_ERROR: {
		if (++pCtx->audioCtx.ctx.audioPktErrCnt > AUDIO_PKT_ERR_THRESHOLD) {
			// reset audio processing block
			event_info("%s: audio error(0x%x) !!!!\n", __func__, IsrMsg);
			portctx_core_audio_context_clear(pCtx->PortID);
#if (HDMIRX_USE_APLL)
			hdmirx_audio_hw_reset_audio_block(&pCtx->audioCtx);
#else
			hdmirx_audio_hw_pd_reset();

			// patch for tv303 projection, some hdmi cable EQ issue
			//hdmirx_hw_fixed_eq_update(0x04);
#endif
			pCtx->audioCtx.ctx.audioPktErrCnt = 0;
		}
	} break;

	case MSG_HDMIRX_INTR_AUDIO_NO_ASP:
		hdmirx_hw_audiofifo_flush();
		sunxi_hrc_call_notifiers(AUDIO_NOASP, &pCtx->PortID);
		break;

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_HDCP22)
	case MSG_HDCPRX_INTR_HDCP22_BCH50_ERROR:
		if (!pCtx->HDCP22_ReAuthTimeOutTick) {
			// reauth req
			HdmiRx_HDCP22_ReAuthReq(true);
			pCtx->HDCP22_ReAuthTimeOutTick = get_current_tick();
		}
		break;
#endif

	case MSG_HDCPRX_INTR_HDCP14_BCH_ERROR:
		if (!pCtx->HDCP14_ReAuthTimeOutTick) {
			// reauth req
			hdmirx_hw_hdcp14_reauth_req(true);
			pCtx->HDCP14_ReAuthTimeOutTick = get_current_tick();
		}
		break;

	default:
		event_info("%s: not support isr event:%d\n", __func__, IsrMsg);
		break;
	}
}


void event_core_hpd_request(u8 PortID)
{
	struct THDMIRx_Event *mcore_event;

	mcore_event = event_core_get_event(PortID);
	if (mcore_event == NULL)
		return;

	if (false == mcore_event->HPDHandle.is5V)
		return;
	mcore_event->HPDHandle.HPD_Req = true;
	mcore_event->HPDHandle.HPDState = HPDState_Send_PullDown_CMD;
	mcore_event->HPDHandle.tick = get_current_tick();
	event_info("%s: port id=%d HDP_Req=%d HPDState=%d tick=%d\n", __func__, PortID, mcore_event->HPDHandle.HPD_Req, mcore_event->HPDHandle.HPDState, mcore_event->HPDHandle.tick);
}

void event_core_scan_port_pathstate(struct HDMIRx_PortContext *pCtx)
{
	if (pCtx->PortPathState == PortPathState_VideoOut) {
		if (pCtx->StateMachineCtx.HdmiRxState != HDMIRX_STATE_RUNNING)
			pCtx->PortPathState = PortPathState_LinkConnected;

		if (pCtx->videoCtx.ctx.eVideoState != HDMIRX_VIDEO_STATE_STABLE)
			pCtx->PortPathState = PortPathState_LinkConnected;
	}
}

void event_core_handle_event_task(u8 PortID, struct HDMIRx_PortContext *pCtx)
{
	struct THDMIRx_Event *mcore_event;

	mcore_event = event_core_get_event(PortID);
	if (mcore_event == NULL)
		return;

	if (!mcore_event->EventQueueLock) {
		HDMIRxEvent_t event;
		HDMIRxEvent_t *pEvent = &event;
		if (!event_queue_pop(PortID, pEvent))
			return;

		event_info("%s: Handle event, port:%d event:%d\n", __func__, pEvent->PortID, pEvent->type);
		switch (pEvent->type) {
			//select port
		case HDMIRxEventType_Hotplug:
			//switch port
			event_core_hpd_request(pEvent->PortID);
			break;

		case HDMIRxEventType_ISREvent:
			if (event_core_isr_pre_handle(pCtx, pEvent))  // handle isr event only if event valid
				event_core_isr_handle(pCtx, pEvent);
			break;

			//select port
		case HDMIRxEventType_SwitchSource:
			event_core_switch_source_handle(pEvent->PortID, pEvent->param, pCtx);
			break;

			//not surport
		case HDMIRxEventType_MV_ConnectLink:
			pCtx->LinkID = (LinkBaseID_e)(pEvent->param & 0xf);
			pCtx->PortPathState = PortPathState_LinkConnecting;  // start connect MV link
			event_info("%s: pCtx->LinkID : %d, pEvent->param : %d\n", __func__, pCtx->LinkID, pEvent->param);
			break;

			//not surport
		case HDMIRxEventType_MV_DisconnectLink:
			pCtx->LinkID = (LinkBaseID_e)(pEvent->param & 0xf);
			// THDMIRx_DataPath::DataPath_CallBack.DataPath_MultiLink_CallBack.MVMode_DisconnectLink(pCtx->HDCPBase
			// ,pCtx->LinkID,pCtx->PortID);
			pCtx->PortPathState = PortPathState_LinkDisconnecting;  // start disconnect MV link
			hdmirx_inf("%s: pCtx->LinkID : %d, pEvent->param : %d\n", __func__, pCtx->LinkID, pEvent->param);
			break;

		case HDMIRxEventType_MV_BgPortScan:
			break;

		default:
			break;
		}
	}
}

void event_core_scan_isr_task(struct HDMIRx_PortContext *pCtx)
{
	if (PortPathState_LinkConnected <= pCtx->PortPathState) {
		if (pCtx->isActivePort)
			hdmirx_hw_scan_isr(pCtx->PortID);
	}
}

void event_core_scan_port_task(struct HDMIRx_PortContext *pCtx)
{
	struct THDMIRx_Event *mcore_event;
	struct hrc_from_hdmirx_5V hrc_5V_info;

	mcore_event = event_core_get_event(pCtx->PortID);
	if (mcore_event == NULL)
		return;

	memset(&hrc_5V_info, 0, sizeof(hrc_5V_info));

	// scan 5v
	if (mcore_event->HPDHandle.is5V != pCtx->is5V) {
		hrc_5V_info.PortID = pCtx->PortID;
		hrc_5V_info.is5V = pCtx->is5V;
#if (HDMIRX_PORT_NEEDREMAP)
		if (isRemap) {
			mcore_event->HPDHandle.is5V = pCtx->is5V;
			event_info("%s: port%d 5V detect ret:%d !!!!!\n", __func__, pCtx->PortID, mcore_event->HPDHandle.is5V);
			if (mcore_event->HPDHandle.is5V == true) {
				if (pCtx->isActivePort)
					hdmirx_hw_mvtop_icg_enable(0, true);

				// just let MCU handle this HPD, because some CEC issue.
				hdmirx_hw_send_hpd_cmd(CMD_HOTPLUG_RESET, pCtx->PortID);
			} else {
				if (pCtx->isActivePort)
					hdmirx_hw_mvtop_icg_enable(0, false);

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
				//edid modle reset to slove dvi problem
				hdmirx_hw_edid_reset_edid();
				hdmirx_hw_edid_update(HDMI_ALL_PORT_MASK);
#endif

				// cpus need update GPIO state when lost 5V
				hdmirx_hw_send_hpd_cmd(CMD_HOTPLUG_PULLDOWN, pCtx->PortID);
			}
			sunxi_hrc_call_notifiers(HPD_CHANGE, &hrc_5V_info); //call 5V to hrc
		}
#else
		mcore_event->HPDHandle.is5V = pCtx->is5V;
		event_info("port%d 5V detect ret:%d !!!!!\n", pCtx->PortID, mcore_event->HPDHandle.is5V);
		if (mcore_event->HPDHandle.is5V == true) {
			// just let MCU handle this HPD, because some CEC issue.
			hdmirx_hw_send_hpd_cmd(CMD_HOTPLUG_RESET, pCtx->PortID);
		} else {
			// cpus need update GPIO state when lost 5V
			hdmirx_hw_send_hpd_cmd(CMD_HOTPLUG_PULLDOWN, pCtx->PortID);
		}
		sunxi_hrc_call_notifiers(HPD_CHANGE, &hrc_5V_info);
#endif

		if ((pCtx->isActivePort) && (!pCtx->is5V)) {
			// scdc reset
			hdmirx_hw_scdc_reset();
			event_queue_flush(pCtx->PortID);
		}
	}
	// scan HPD event
	event_core_hpd_state_handle(pCtx->PortID);

	// scan scdc state
	if (pCtx->isActivePort)
		hdmirx_video_hw_scdc_detect(&pCtx->videoCtx.SCDCContext);

	// scan port pathstate
	event_core_scan_port_pathstate(pCtx);

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_HDCP22)
	// scan hdcp22 reauth req
	if (pCtx->HDCP22_ReAuthTimeOutTick) {
		if (compare_tick_count(pCtx->HDCP22_ReAuthTimeOutTick, HDCP22_REAUTH_TIMEOUT_TICK_MS)) {
			// reauth timeout
			pCtx->HDCP22_ReAuthTimeOutTick = 0;
			HdmiRx_HDCP22_ReAuthReq(false);
		}
	}
#endif

	// scan hdcp14 reauth req
	if (pCtx->HDCP14_ReAuthTimeOutTick) {
		if (compare_tick_count(pCtx->HDCP14_ReAuthTimeOutTick, HDCP14_REAUTH_TIMEOUT_TICK_MS)) {// reauth timeout
			pCtx->HDCP14_ReAuthTimeOutTick = 0;
			hdmirx_hw_hdcp14_reauth_req(false);
		}
	}
}

void event_core_init(u8 port_id, struct THDMIRx_Event *core)
{
	hdmirx_inf("event_core start!!!\n");
	core_event[port_id] = core;
	memset(&core_event[port_id]->HPDHandle, 0, sizeof(HPDHandle_t));
	event_queue_init(port_id + 1);
	//HDMIRx_Initdelaywork(port_id);
}

void event_core_deinit(u8 port_id)
{
	event_queue_deinit(port_id);
	hdmirx_inf("event_core end!!!\n");
}
