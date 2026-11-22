/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2020 frank@allwinnertech.com
 */

#ifndef _CCU_SUN252IW1_H_
#define _CCU_SUN252IW1_H_

#include <dt-bindings/clock/sun252iw1-ccu.h>
#include <dt-bindings/reset/sun252iw1-ccu.h>

#define SUN252IW1_AHB_GATE_EN_REG		(0x0E04)
#define SUN252IW1_AHB_MONITOR_ENABLE		(31)
#define SUN252IW1_SD_MONITOR_ENABLE		(29)

#define SUN252IW1_PLL_PERI0_GATE_EN_REG 	(0x0E08)
#define SUN252IW1_PLL_AUDIO_GATE_EN_REG		(0x0E14)
#define SUN252IW1_PLL_VIDEO_GATE_EN_REG		(0x0E18)
#define SUN252IW1_PLL_CSI_GATE_EN_REG		(0x0E1C)
#define SUN252IW1_PLL_DDR_GATE_EN_REG		(0x0E20)
#define SUN252IW1_PLL_CPU_GATE_EN_REG		(0x0E24)
#define SUN252IW1_PLL_NPU_GATE_EN_REG		(0x0E40)

#define CLK_NUMBER		CLK_MAX_NO

#endif /* _CCU_SUN252IW1_H_ */
