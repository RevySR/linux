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
#ifndef _AW_HDMIRX_CORE_DISPLAYMODULECTX_H_
#define _AW_HDMIRX_CORE_DISPLAYMODULECTX_H_
#include <linux/types.h>
#include <linux/notifier.h>

#include "include/display_datatype.h"
#include "sunxi_hdmirx_core_portctx.h"
#include "sunxi_hdmirx_core_packet.h"
#include "sunxi_hdmirx_system.h"
#include "../hrc/sunxi_hrc_define.h"

#define V_BACKPORCH_RANGE 0x05
#define V_WIDTH_RANGE 0x02
#define H_WIDTH_RANGE 0x0A
#define HDMI_H_RANGE 0x05
#define HDMI_V_RANGE 0x03
#define HDMI_HW_RANGE 0x05

#define IS_BETWEEN(a, b, sh)      \
	(((a) > (b)) ? (((a) - (b)) <= (sh) ? true : false) : (((b) - (a)) <= (sh) ? true : false))
#define GET_MATCH_LEVEL_LOG_1(_s, _p1)       HDMILOG_1_WITH_CONDITION((index == 0xb), _s, _p1);
#define GET_MATCH_LEVEL_LOG_2(_s, _p1, _p2)  HDMILOG_2_WITH_CONDITION((index == 0xb), _s, _p1, _p2);

typedef struct tagStructTHDMI_ModeList {
	u32          dwSignalID;
	u32          dwRefreshRate;
	u16          wHFreq;
	u16          wVFreq;
	u16          wHActive;
	u16          wVActive;
	u16          wHSyncWidth;
	u16          wVSyncWidth;
	u8           NotCareSyncWidth;
	u8           NotCarePolarity;
	u8           HSyncIsPositive;
	u8           VSyncIsPositive;
	u8           ucPixClk;
	u64          fVFreq;//1hz*1000
	u16          wVSpace;
	u64          fHFreq;//1hz*1000
	u16          wVStart;
	u16          wVBackPorch;
	u8           NotCareVBackPorch;
	u8           NotCarefHFreq;
	u8           NotCarefVFreq;
	u8           Progressive;
	u8           VICInfor;
	u8           bUseActive;
	u8           bSignalEnable;
} StructTHDMI_ModeList;

typedef enum tagHDMI_QRANGE {
	LIMITED_RANGE,
	FULL_RANGE
} HDMI_QRANGE;

struct THDMIRx_DisplayModuleCtx {
	TSourceId m_source_id;
	TColorFormat dwSignalFormat;
	u32 dwSignal;
	u32 dwFrameRate;
	u32 dwQRange;
	u32 dwHdrWorkModeAttr;
	u32 dwHdmiRxOutputChannel;
	u8 m_ucLevelDetection;
	s32 m_blue_screen_handle;

	int HDMIOrDVI;
	bool bEQReset;
	bool m_bForceFullToLimit;

	bool bOutputEnabled[_OUTPUT_MAX_];
	bool m_bDetect5VValid;  // app will set it to control 5v detect
	bool videomute;
	bool audiomute;

	u8 ucModeCnt;
};

int sunxi_hrc_call_notifiers(unsigned long val, void *data);

u32 disp_core_get_signal(void);

HRESULT disp_core_set_signal(u32 _dwSignal, void *pPortContex);

TSignalInfo *disp_core_get_Signal_info(void);

u32 disp_core_get_signal_id_fromdb(u8 index);

u32 disp_core_get_framerate_fromdb(u8 index);

void disp_core_fix_timing(u8 index, void *pHDMIRxTiming);

bool disp_core_detect_signal_bydb(void *pHDMIRxTiming, u8 *pIndex, u32 *pdwSignal);

bool disp_core_check_hdmi_or_dvi(void *pPortContex);

void disp_core_setmute(bool bVideo, bool bAudio);

HRESULT disp_core_enable(EOutputType output, TSourceId source_id);

HRESULT disp_core_disable(EOutputType output);

HRESULT disp_core_after_enable(void);

int disp_core_init(struct THDMIRx_DisplayModuleCtx *core);

#endif /* _AW_HDMIRX_CORE_DISPLAYMODULECTX_H_ */
