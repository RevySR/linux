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
#include "sunxi_hdmirx_core_datapath.h"
#include "../sunxi_hdmirx_drv.h"
#include "../sunxi_hdmirx_define.h"

struct THDMIRx_DataPath *core_datapath;

void datapath_core_set_arcenable(bool bOn)
{
	hdmirx_hw_set_arc_enable(bOn);
}

void datapath_core_connect_ddc_path(struct THDMIRx_Port *pPort)
{
	if (PortPathState_VideoOut == port_core_get_portpathstate(pPort))
		return;

	// clear ctx
	port_core_clear_sw_context(pPort);
}

void datapath_core_connect_link_path(struct THDMIRx_Port *pPort)
{
	hdmirx_inf("PortCtx.PortPathState %d\n", port_core_get_portpathstate(pPort));

	if (PortPathState_VideoOut == port_core_get_portpathstate(pPort))
		return;

	port_core_send_switch_source_event(pPort, true);
	// set ddc tmds port select
	hdmirx_inf("%s: DDC and PHY select prot %d\n", __func__, pPort->PortCtx.PortID);
	hdmirx_hw_port_select(pPort->PortCtx.PortID);
	// scdc reset
	hdmirx_hw_scdc_reset();
	hdmirx_hw_phy_reset();
	// hdcp ddc reset
	hdmirx_hw_reset_hdcp_ddc();

	hdmirx_video_hw_toggle_pd_idclk_reset();

	port_core_set_hdcp_task_isactive(pPort, true);
	port_core_set_sm_task_isactive(pPort, true);
	// send HPD
	port_core_send_hpd_event(pPort);
}

void datapath_core_disconnect_link_path(struct THDMIRx_Port *pPort)
{
	port_core_set_hdcp_task_isactive(pPort, false);
	port_core_set_sm_task_isactive(pPort, false);

	port_core_send_switch_source_event(pPort, false);
}

void datapath_core_connect_video_out_path(struct THDMIRx_Port *pPort)
{
	hdmirx_hw_sync_enable_output(true);
	hdmirx_hw_video_enable_output(true);
	if (PortPathState_VideoOut == port_core_get_portpathstate(pPort)) {
		// init detect
		pPort->PortCtx.videoCtx.DetectTimingValidTick = get_current_tick();
		pPort->PortCtx.videoCtx.DetectSignalValidTick = get_current_tick();
	}
}

void datapath_core_disconnect_video_out_path(struct THDMIRx_Port *pPort)
{
	port_core_set_portpathstate(pPort, PortPathState_LinkConnected);
}

void datapath_core_connect_audio_out_path(struct THDMIRx_Port *pPort)
{
	// only one audio pll for four link,so should do audio reset when switch port
	hdmirx_audio_hw_reset_audio_block(&pPort->PortCtx.audioCtx);
}

void datapath_core_set_portarray(struct THDMIRx_Port *pPort)
{
	static u8 port_index;
	if (port_index >= HDMI_PORT_NUM)
		return;
	core_datapath->pPortArray[port_index] = pPort;
	port_index++;
}

void datapath_core_path_init(void)
{
	// MV_LIB init
	hdmirx_hw_mv_lib_eq_init();

	// init all link
	hdmirx_hw_mac_init();
	hdmirx_hw_phy_init();
	hdmirx_hw_eq_init();
}

void datapath_core_init(struct THDMIRx_DataPath *core)
{
	core_datapath = core;
	datapath_core_path_init();
	hdmirx_inf("THDMIRx_DataPath start!!\n");
}

