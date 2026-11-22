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
#include "sunxi_hdmirx_system.h"

void write_regmask_u8(uintptr_t addr, u8 mask, u8 data)
{
	u8 temp = 0;

	temp = hdmirx_readreg_u8(addr);
	temp &= ~(mask);
	temp |= (mask & data);
	hdmirx_writereg_u8(addr, temp);
}

void write_regmask_u32(uintptr_t addr, u32 mask, u32 data)
{
	u32 temp = 0;

	temp = hdmirx_readreg_u32(addr);
	temp &= ~(mask);
	temp |= (mask & data);
	hdmirx_writereg_u32(addr, temp);
}
u32 get_regu32_by_regu8(uintptr_t base, u32 dwAddr)
{
	u32 dwVal = 0;
	uintptr_t dwRegAddr = 0;

	dwRegAddr = base + dwAddr;

	dwVal = hdmirx_readreg_u8(dwRegAddr + 3) << 24;
	dwVal |= hdmirx_readreg_u8(dwRegAddr + 2) << 16;
	dwVal |= hdmirx_readreg_u8(dwRegAddr + 1) << 8;
	dwVal |= hdmirx_readreg_u8(dwRegAddr);

	return dwVal;
}

void set_regu8_by_regu32(uintptr_t base, u32 dwAddr, u32 dwValue)
{
	uintptr_t dwBaseAddr = base + dwAddr;

	dwBaseAddr = dwBaseAddr - dwBaseAddr % 4;

	hdmirx_writereg_u8(dwBaseAddr + 3, (dwValue >> 24) & 0xFF);
	hdmirx_writereg_u8(dwBaseAddr + 2, (dwValue >> 16) & 0xFF);
	hdmirx_writereg_u8(dwBaseAddr + 1, (dwValue >> 8) & 0xFF);
	hdmirx_writereg_u8(dwBaseAddr, (dwValue)&0xFF);
}

// System Tick
u32 get_current_tick(void)
{
	ktime_t now_time;
	u32 milliseconds;

	now_time = ktime_get();
	milliseconds = ktime_to_ms(now_time);

	return milliseconds;
}

//wInterval = currenttime - dwOriginalTickCount
int compare_tick_count(u32 dwOriginalTickCount, u32 wInterval)
{
	ktime_t now_time;
	u32 milliseconds;

	now_time = ktime_get();
	// time interval(ms)
	milliseconds = ktime_to_ms(now_time);
	return (milliseconds - dwOriginalTickCount >= wInterval) ? 1 : 0;
}