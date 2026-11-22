/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2020 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2025 geyoupeng@allwinnertech.com
 */

#ifndef _DT_BINDINGS_CLK_SUN60IW3_R_CCU_H_
#define _DT_BINDINGS_CLK_SUN60IW3_R_CCU_H_

#define CLK_R_AHB		0
#define CLK_R_APBS0		1
#define CLK_R_APBS1		2
#define CLK_R_TIMER0		3
#define CLK_R_TIMER1		4
#define CLK_R_TIMER2		5
#define CLK_R_TIMER3		6
#define CLK_R_TIMER		7
#define CLK_R_TWD		8
#define CLK_R_PWM		9
#define CLK_R_BUS_PWM		10
#define CLK_R_SPI		11
#define CLK_R_BUS_SPI		12
#define CLK_R_MBOX		13
#define CLK_R_UART1		14
#define CLK_R_UART0		15
#define CLK_R_TWI2		16
#define CLK_R_TWI1		17
#define CLK_R_TWI0		18
#define CLK_R_PPU_HSI		19
#define CLK_R_PPU_VO1		20
#define CLK_R_PPU_NPU		21
#define CLK_R_PPU_VE		22
#define CLK_R_PPU_VI		23
#define CLK_R_TZMA		24
#define CLK_R_IRRX		25
#define CLK_R_BUS_IRRX		26
#define CLK_RTC			27
#define CLK_RISCV_24M		28
#define CLK_RISCV_CFG		29
#define CLK_RISCV		30
#define CLK_R_CPUCFG		31
#define CLK_VDD_USB2CPUS	32
#define CLK_VDD_SYS2USB		33
#define CLK_VDD_SYS2CPUS	34
#define CLK_VDD_DDR		35
#define CLK_GPIO_AHB_AUTO	36
#define CLK_AHBS_AUTO_CLK	37

#define CLK_R_NUMBER		(CLK_AHBS_AUTO_CLK + 1)

#endif /* _DT_BINDINGS_CLK_SUN60IW3_R_CCU_H_ */
