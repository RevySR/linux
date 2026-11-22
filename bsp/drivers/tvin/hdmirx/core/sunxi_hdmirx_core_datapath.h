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
#ifndef _THDMIRX_DATAPATH_H_
#define _THDMIRX_DATAPATH_H_
#include "sunxi_hdmirx_system.h"
#include "hardware/sunxi_hdmirx_hw.h"

struct THDMIRx_DataPath {
	bool m_bDetect5VValid;  // app will set it to control 5v detect
	struct THDMIRx_Port *pPortArray[HDMI_PORT_NUM];
};

void datapath_core_set_arcenable(bool bOn);

void datapath_core_set_portarray(struct THDMIRx_Port *pPort);

void datapath_core_connect_ddc_path(struct THDMIRx_Port *pPort);

void datapath_core_connect_link_path(struct THDMIRx_Port *pPort);

void datapath_core_disconnect_link_path(struct THDMIRx_Port *pPort);

void datapath_core_connect_video_out_path(struct THDMIRx_Port *pPort);

void datapath_core_disconnect_video_out_path(struct THDMIRx_Port *pPort);

void datapath_core_connect_audio_out_path(struct THDMIRx_Port *pPort);

void datapath_core_init(struct THDMIRx_DataPath *core);

#endif /* _THDMIRX_DATAPATH_H_ */
