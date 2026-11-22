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
#include "sunxi_hdmirx_core_portctx.h"
#include "sunxi_hdmirx_core_datapath.h"
#include "../sunxi_hdmirx_define.h"

struct HDMIRx_PortContext *core_portCtx[HDMI_PORT_NUM];

struct HDMIRx_PortContext *portctx_core_get_portctx(u8 PortID)
{
	if (PortID > HDMI_PORT_NUM)
		return NULL;
	return core_portCtx[PortID - 1];
}

u32 portctx_core_to_pc_signalid(bool isDVI, u32 cur_signalID)
{
	u32 signalID = cur_signalID;
	if (isDVI) {
		switch (cur_signalID) {
		case AI_SIGNAL_MODE_480P:
			signalID = AI_SIGNAL_MODE_640_480;
			break;

		case AI_SIGNAL_MODE_576P:
			signalID = AI_SIGNAL_MODE_720_576;
			break;

		case AI_SIGNAL_MODE_720P:
			signalID = AI_SIGNAL_MODE_1280_720;
			break;

		case AI_SIGNAL_MODE_1080P:
			signalID = AI_SIGNAL_MODE_1920_1080;
			break;

		default:
			break;
		}
	}

	port_info("%s: Conver signalID,isDVI:%d signal:0x%x\n", __func__, isDVI, signalID);
	return signalID;
}

bool portctx_core_check_timingdiff(u8 PortID, ThdmRxTimingParam *pOldTiming, ThdmRxTimingParam *pNewTiming)
{
	u16 diff;
	bool ret = false;
	struct HDMIRx_PortContext *mportCtx;

	mportCtx = portctx_core_get_portctx(PortID);
	if (mportCtx == NULL)
		return ret;

	// check interlaced
	if (IS_DIFF(pNewTiming->bInterlaced, pOldTiming->bInterlaced)) {
		port_info("%s: bInterlaced is changed from %d to %d\n", __func__, pOldTiming->bInterlaced, pNewTiming->bInterlaced);
		ret = true;
	}

	// check pixel frequency
	if (IS_DIFF(pNewTiming->pixelFreq, pOldTiming->pixelFreq)) {
		diff = pOldTiming->pixelFreq > pNewTiming->pixelFreq ? (pOldTiming->pixelFreq - pNewTiming->pixelFreq) / 1000
														: (pNewTiming->pixelFreq - pOldTiming->pixelFreq) / 1000;
		if (diff > HDMIRX_PIXEL_FREQ_RANGE) {
			port_info("%s: pixel frequency is changed from %d to %d, diff is %d\n", __func__, pOldTiming->pixelFreq, pNewTiming->pixelFreq, diff);
			ret = true;
		}
	}

	// check field frequency
	if (IS_DIFF(pNewTiming->fieldFreq, pOldTiming->fieldFreq)) {
		diff = pOldTiming->fieldFreq > pNewTiming->fieldFreq ? (u16)(pOldTiming->fieldFreq - pNewTiming->fieldFreq)
														: (u16)(pNewTiming->fieldFreq - pOldTiming->fieldFreq);
		if (diff > HDMIRX_FIELD_FREQ_RANGE) {
			port_info("%s: field frequency is changed from %d to %d\n", __func__, pOldTiming->fieldFreq, pNewTiming->fieldFreq);
			ret = true;
		}
	}

	// check h back porch
	if (IS_DIFF(pNewTiming->offsetFirstActiveLine, pOldTiming->offsetFirstActiveLine)) {
		diff = pOldTiming->offsetFirstActiveLine > pNewTiming->offsetFirstActiveLine
					? (pOldTiming->offsetFirstActiveLine - pNewTiming->offsetFirstActiveLine)
					: (pNewTiming->offsetFirstActiveLine - pOldTiming->offsetFirstActiveLine);
		if (diff > HDMIRX_HBACK_PORCH_RANGE) {
			port_info("%s: offsetFirstActiveLine is changed from %d to %d, diff is %d\n", __func__, pOldTiming->offsetFirstActiveLine,
				pNewTiming->offsetFirstActiveLine, diff);
			ret = true;
		}
	}

	// check v total
	if (IS_DIFF(pNewTiming->numTotalFrameLines, pOldTiming->numTotalFrameLines)) {
		diff = pOldTiming->numTotalFrameLines > pNewTiming->numTotalFrameLines
					? (pOldTiming->numTotalFrameLines - pNewTiming->numTotalFrameLines)
					: (pNewTiming->numTotalFrameLines - pOldTiming->numTotalFrameLines);
		if (diff > HDMIRX_VTOTAL_RANGE) {
			port_info("%s: numTotalFrameLines is changed from %d to %d, diff is %d\n", __func__, pOldTiming->numTotalFrameLines,
				pNewTiming->numTotalFrameLines, diff);
			// if enter freesync mode, ignore vtotal diff
			if (!mportCtx->videoCtx.ctx.bVrrMode)
				ret = true;
		}
	}

	// check v active
	if (IS_DIFF(pNewTiming->numActiveLines, pOldTiming->numActiveLines)) {
		diff = pOldTiming->numActiveLines > pNewTiming->numActiveLines ? (pOldTiming->numActiveLines - pNewTiming->numActiveLines)
															: (pNewTiming->numActiveLines - pOldTiming->numActiveLines);
		if (diff > HDMIRX_VACTIVE_RANGE) {
			port_info("%s: numActiveLines is changed from %d to %d, diff is %d\n", __func__, pOldTiming->numActiveLines, pNewTiming->numActiveLines, diff);
			ret = true;
		}
	}

	// check v back porch
	if (IS_DIFF(pNewTiming->offsetFirstActivePixel, pOldTiming->offsetFirstActivePixel)) {
		diff = pOldTiming->offsetFirstActivePixel > pNewTiming->offsetFirstActivePixel
					? (pOldTiming->offsetFirstActivePixel - pNewTiming->offsetFirstActivePixel)
					: (pNewTiming->offsetFirstActivePixel - pOldTiming->offsetFirstActivePixel);
		if (diff > HDMIRX_VBACK_PORCH_RANGE) {
			port_info("%s: offsetFirstActivePixel is changed from %d to %d, diff is %d\n", __func__, pOldTiming->offsetFirstActivePixel,
					pNewTiming->offsetFirstActivePixel, diff);
			ret = true;
		}
	}

	// check h total
	if (IS_DIFF(pNewTiming->numTotalPixelsPerLine, pOldTiming->numTotalPixelsPerLine)) {
		diff = pOldTiming->numTotalPixelsPerLine > pNewTiming->numTotalPixelsPerLine
				? (pOldTiming->numTotalPixelsPerLine - pNewTiming->numTotalPixelsPerLine)
				: (pNewTiming->numTotalPixelsPerLine - pOldTiming->numTotalPixelsPerLine);
		if (diff > HDMIRX_HTOTAL_RANGE) {
			port_info("%s: numTotalPixelsPerLine is changed from %d to %d, diff is %d\n", __func__, pOldTiming->numTotalPixelsPerLine,
				pNewTiming->numTotalPixelsPerLine, diff);
			ret = true;
		}
	}

	// check h active
	if (IS_DIFF(pNewTiming->numActivePixelsPerLine, pOldTiming->numActivePixelsPerLine)) {
		diff = pOldTiming->numActivePixelsPerLine > pNewTiming->numActivePixelsPerLine
					? (pOldTiming->numActivePixelsPerLine - pNewTiming->numActivePixelsPerLine)
					: (pNewTiming->numActivePixelsPerLine - pOldTiming->numActivePixelsPerLine);
		if (diff > HDMIRX_HACTIVE_RANGE) {
			port_info("%s: numActivePixelsPerLine is changed from %d to %d, diff is %d\n", __func__, pOldTiming->numActivePixelsPerLine,
					pNewTiming->numActivePixelsPerLine, diff);
			ret = true;
		}
	}

	return ret;
}

bool portctx_core_signal_monitor(u8 PortID, u8 SignalIndex, u32 SignalID, void *pPortContex)
{
	struct HDMIRx_PortContext *mportCtx;
	u32 dwChangeStatus = 0;
	u8 ucNewIndex = SignalIndex;
	u32 dwNewSignal = SignalID;
	u32 dwNewFrameRate = AI_SIGNAL_FRAMERATE_60;
	u16 wVidColorFmt = NONE_VIDEO_IN_FORMAT;
	bool bVrr = false;
	bool bHDR10Plus = false;
	eHdmiRxEOTF HdrMode = hdmiRx_EOTF_SDR;
	// eHdmiRxColorMatrix wColorMatrix = hdmiRx_ColorMatrix_NotIndicated;
	struct HDMIRx_PortContext *pPortCtx = (struct HDMIRx_PortContext *)pPortContex;
	struct HDMIRx_PacketContext *pPacketContext = &pPortCtx->PacketCtx;

	mportCtx = portctx_core_get_portctx(PortID);
	if (mportCtx == NULL)
		return false;

	// get current signal format and signal index
	if (dwNewSignal != AI_SIGNAL_MODE_UNKNOW) {
		dwNewFrameRate = disp_core_get_framerate_fromdb(ucNewIndex);
		// PATCH:copy this part of code from old hdmirx driver
		if (mportCtx->videoCtx.ctx.CurVideoMode == VIDEO_MODE_DVI) {
			if (dwNewSignal == AI_SIGNAL_MODE_720P) {
				dwNewSignal = AI_SIGNAL_MODE_1280_720;
			} else if (dwNewSignal == AI_SIGNAL_MODE_1080P) {
				dwNewSignal = AI_SIGNAL_MODE_1920_1080;
			} else if (dwNewSignal == AI_SIGNAL_MODE_2160P3840) {
				dwNewSignal = AI_SIGNAL_MODE_3840_2160;
			} else if (dwNewSignal == AI_SIGNAL_MODE_2160P4096) {
				dwNewSignal = AI_SIGNAL_MODE_4096_2160;
			}
		}
		// PATCH END.
	} else {
		dwNewSignal = AI_SIGNAL_MODE_UNKNOW;
		dwNewFrameRate = AI_SIGNAL_FRAMERATE_60;
		mportCtx->videoCtx.ctx.bCurEdrMode = false;
		mportCtx->videoCtx.ctx.bVrrMode = false;
		mportCtx->videoCtx.ctx.bHDR10Plus = false;
		hdmirx_err("Didn't find correct signal index from DB\n");

		// why not set signal here immediate? timing is stable but can not recognize by database.
		if ((AI_SIGNAL_MODE_UNKNOW != mportCtx->videoCtx.ctx.dwCurSignal) && (AI_SIGNAL_MODE_NO_SIGNAL != mportCtx->videoCtx.ctx.dwCurSignal)) {
			mportCtx->videoCtx.ctx.dwCurSignal = dwNewSignal;
			disp_core_set_signal(dwNewSignal, pPortCtx);
			return true;
		}
	}

	// get video color format
	wVidColorFmt = packet_core_get_colorformat(&pPacketContext->ctx, (u16)(mportCtx->videoCtx.ctx.CurVideoMode));
	if (wVidColorFmt == DVI_IN_RGB444) {
		wVidColorFmt = HDMI_IN_RGB444;
	}

	if (IS_DIFF(mportCtx->videoCtx.ctx.wCurVidFormat, wVidColorFmt)) {
		port_info("%s: Video Format changed from %d to %d\n", __func__, mportCtx->videoCtx.ctx.wCurVidFormat, wVidColorFmt);
		dwChangeStatus |= COLOR_FORMAT_DIFF_MASK;
		mportCtx->videoCtx.ctx.wCurVidFormat = wVidColorFmt;
#if HDMRIX_422_PATCH
		if (HDMI_IN_YUV422 == wVidColorFmt) {
			if (!pPortCtx->isPatchRun_422) {
				pPortCtx->isPatchRun_422 = true;
				hdmirx_video_hw_toggle_pd_idclk_reset();
			}
		}
#endif
	}

	// check VRR mode change
	bVrr = (hdmirx_video_hw_get_vrrmode()) ? true : false;
	if (IS_DIFF(mportCtx->videoCtx.ctx.bVrrMode, bVrr)) {
		port_info("%s: VRR mode changed from 0x%x to 0x%x\n", __func__, mportCtx->videoCtx.ctx.bVrrMode, bVrr);
		dwChangeStatus |= VRR_MODE_DIFF_MASK;
		mportCtx->videoCtx.ctx.bVrrMode = bVrr;
	}

	// check HDR10+ mode change
	bHDR10Plus = packet_core_get_hdr10_Plus_status(mportCtx->PacketCtx);
	if (IS_DIFF(mportCtx->videoCtx.ctx.bHDR10Plus, bHDR10Plus)) {
		port_info("%s: HDR10+ mode changed from 0x%x to 0x%x\n", __func__, mportCtx->videoCtx.ctx.bHDR10Plus, bHDR10Plus);
		dwChangeStatus |= HDR10_PLUS_MODE_DIFF_MASK;
		mportCtx->videoCtx.ctx.bHDR10Plus = bHDR10Plus;
	}

	// check signal format change
	if (IS_DIFF(mportCtx->videoCtx.ctx.dwCurSignal, dwNewSignal)) {
		port_info("%s: Signal changed from 0x%x to 0x%x\n", __func__, mportCtx->videoCtx.ctx.dwCurSignal, dwNewSignal);
		dwChangeStatus |= SIGNAL_DIFF_MASK;
		mportCtx->videoCtx.ctx.dwCurSignal = dwNewSignal;
	}

	// check frame rate change
	if (IS_DIFF(mportCtx->videoCtx.ctx.dwCurFrameRate, dwNewFrameRate)) {
		port_info("%s: Frame rate changed from 0x%x to 0x%x\n", __func__, mportCtx->videoCtx.ctx.dwCurFrameRate, dwNewFrameRate);
		dwChangeStatus |= FRAME_RATE_DIFF_MASK;
		mportCtx->videoCtx.ctx.dwCurFrameRate = dwNewFrameRate;
	}

	// check EDR mode change
	if (IS_DIFF(mportCtx->videoCtx.ctx.bCurEdrMode, mportCtx->videoCtx.ctx.bNewEdrMode)) {
		port_info("%s: EDR mode changed from 0x%x to 0x%x\n", __func__, mportCtx->videoCtx.ctx.bCurEdrMode, mportCtx->videoCtx.ctx.bNewEdrMode);
		dwChangeStatus |= EDR_MODE_DIFF_MASK;
		mportCtx->videoCtx.ctx.bCurEdrMode = mportCtx->videoCtx.ctx.bNewEdrMode;
	}

	// get HDR EOTF
	HdrMode = packet_core_get_hdr_eotf();
	if (IS_DIFF(mportCtx->videoCtx.ctx.CurHdrMode, HdrMode)) {
		port_info("%s: HDR Mode changed from %d to %d\n", __func__, mportCtx->videoCtx.ctx.CurHdrMode, HdrMode);
		dwChangeStatus |= HDR_MODE_DIFF_MASK;
		mportCtx->videoCtx.ctx.CurHdrMode = HdrMode;
		// tHdmiRxContext.tVideoCtx.dwLastHdrEventTime = osal_time_get_tick_count();
	}

	// check DbVision LowLatency
	if (IS_DIFF(mportCtx->videoCtx.ctx.bCurDbVisionLowLatencyMode, mportCtx->videoCtx.ctx.bNewDbVisionLowLatencyMode)) {
		port_info("%s: DbVision LowLatency mode changed from 0x%x to 0x%x\n", __func__, mportCtx->videoCtx.ctx.bCurDbVisionLowLatencyMode, mportCtx->videoCtx.ctx.bNewDbVisionLowLatencyMode);
		dwChangeStatus |= DOBLY_LOWLATENCY_DIFF_MASK;
		mportCtx->videoCtx.ctx.bCurDbVisionLowLatencyMode = mportCtx->videoCtx.ctx.bNewDbVisionLowLatencyMode;
	}

	if (dwChangeStatus == HDMIRX_SIGNAL_NO_CHANGE) {
		if (compare_tick_count(mportCtx->videoCtx.DetectSignalValidTick, HDMIRX_DETECT_SIGNAL_TICK)) {
			// signal stable
			if (mportCtx->videoCtx.DetectSignalValidTick) {
#if HDMRIX_422_PATCH
				pPortCtx->isPatchRun_422 = false;
#endif
				// set signal
				mportCtx->videoCtx.ctx.eVideoState = HDMIRX_VIDEO_STATE_STABLE;
				if (pPortCtx->isActivePort) {
					if ((AI_SIGNAL_MODE_UNKNOW != mportCtx->videoCtx.ctx.dwCurSignal) && (AI_SIGNAL_MODE_NO_SIGNAL != mportCtx->videoCtx.ctx.dwCurSignal)) {
						hdmirx_hw_sync_enable_output(true);
						// Enable video output before set signal
						disp_core_setmute(false, true);
						disp_core_set_signal(
							portctx_core_to_pc_signalid((VIDEO_MODE_DVI == mportCtx->videoCtx.ctx.CurVideoMode) ? true : false,
												mportCtx->videoCtx.ctx.dwCurSignal),
						pPortCtx);
						pPortCtx->PortPathState = PortPathState_VideoOut;
						port_info("%s: prot:%d set signal ID:0x%x framerate:0x%x tick=%d\n", __func__, PortID, mportCtx->videoCtx.ctx.dwCurSignal, mportCtx->videoCtx.ctx.dwCurFrameRate,
							get_current_tick());
					}
				}
			}

			mportCtx->videoCtx.DetectSignalValidTick = 0;
		}
	} else {
		mportCtx->videoCtx.ctx.dwLastChangeStatus |= dwChangeStatus;
		mportCtx->videoCtx.ctx.eVideoState = HDMIRX_VIDEO_STATE_UNSTABLE;
		mportCtx->videoCtx.DetectSignalValidTick = get_current_tick();
	}

	return true;
}

void portctx_core_packet_context_clear(u8 PortID)
{
	struct HDMIRx_PortContext *mportCtx;

	mportCtx = portctx_core_get_portctx(PortID);
	if (mportCtx == NULL)
		return;

	memset(&(mportCtx->PacketCtx.ctx), 0, sizeof(ThdmiRxPacketContext));
}

/***********************************************
Audio Ctx
***********************************************/
void portctx_core_audio_context_clear(u8 PortID)
{
	struct HDMIRx_PortContext *mportCtx;

	mportCtx = portctx_core_get_portctx(PortID);
	if (mportCtx == NULL)
		return;

	memset(&(mportCtx->audioCtx.ctx), 0, sizeof(ThdmiRxAudioContext));
	memset(&(mportCtx->audioCtx.AudioPllDividerParams), 0, sizeof(ThdmiRxAudioPllDividerParams));
	mportCtx->audioCtx.sui32PrevN = 0;
	mportCtx->audioCtx.sui32PrevFs = 0;
}

bool portctx_core_audio_monitor(void *pPortContex)
{
	struct HDMIRx_PortContext *pPortCtx = (struct HDMIRx_PortContext *)pPortContex;
	u8 data;
	// check audio type
	data = hdmirx_audio_hw_get_type();

	if (data != pPortCtx->audioCtx.ctx.audioType) {
		port_info("%s: Audio type changed from 0x%x to 0x%x\n", __func__, pPortCtx->audioCtx.ctx.audioType, data);
		pPortCtx->audioCtx.ctx.audioType = data;
		hdmirx_audio_hw_set_apll(&pPortCtx->audioCtx);

		// patch for HBR support
		hdmirx_audio_hw_hbr_patch(data);
	}

	// update audio fs from APLL
	hdmirx_audio_hw_get_fs_from_apll(&pPortCtx->audioCtx);

	return true;
}

void portctx_core_video_context_clear(u8 PortID)
{
	struct HDMIRx_PortContext *mportCtx;

	mportCtx = portctx_core_get_portctx(PortID);
	if (mportCtx == NULL)
		return;

	memset(&(mportCtx->videoCtx.ctx), 0, sizeof(ThdmiRxVideoContext));
	memset(&(mportCtx->videoCtx.TmdsCtx), 0, sizeof(ThdmiRxTmdsCtx));
	memset(&(mportCtx->videoCtx.SCDCContext), 0, sizeof(ThdmiRxSCDCContext));
	mportCtx->videoCtx.DetectTimingValidTick = 0;
	mportCtx->videoCtx.DetectSignalValidTick = 0;
}

void portctx_core_context_clear(u8 PortID)
{
	portctx_core_video_context_clear(PortID);
	portctx_core_audio_context_clear(PortID);
	portctx_core_packet_context_clear(PortID);
}

void portctx_core_context_init(u8 port_id, struct HDMIRx_PortContext *core)
{
	core_portCtx[port_id] = core;
	memset(core_portCtx[port_id], 0, sizeof(struct HDMIRx_PortContext));

	portctx_core_context_clear(port_id + 1);
#if HDMRIX_422_PATCH
	core_portCtx[port_id]->isPatchRun_422 = false;
#endif
}
