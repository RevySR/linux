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
#ifndef _THDMIRX_HDCP14_H_
#define _THDMIRX_HDCP14_H_
#include "../sunxi_hdmirx_system.h"
#include "../hardware/sunxi_hdmirx_hw.h"
#include "../core/sunxi_hdmirx_core_portctx.h"

struct THDMIRx_HDCP14 {
	struct HDMIRx_PortContext *pPortCtx;
};

void hdmirx_hdcp14_task(u8 PortID);

void hdmirx_hdcp14_get_status(THdcp14Info *pHdcp14Info);

void hdmirx_hdcp14_init(u8 port_id, struct THDMIRx_HDCP14 *pHDCP14, struct HDMIRx_PortContext *pCtx);

#endif /* _THDMIRX_HDCP14_H_ */
