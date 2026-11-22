/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2020 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2025 geyoupeng@allwinnertech.com
 */

#ifndef _DT_BINDINGS_CLK_SUN252IW3_R_CCU_H_
#define _DT_BINDINGS_CLK_SUN252IW3_R_CCU_H_

#define CLK_AHBS		0
#define CLK_APBS0		1
#define CLK_APBS1		2
#define CLK_APBS2		3
#define CLK_R_TIMER0		4
#define CLK_R_TIMER1		5
#define CLK_R_TIMER2		6
#define CLK_R_TIMER3		7
#define CLK_BUS_R_TIMER		8
#define CLK_BUS_TWD		9
#define CLK_R_PWM		10
#define CLK_BUS_R_PWM		11
#define CLK_R_SPI		12
#define CLK_BUS_R_SPI		13
#define CLK_BUS_NDMA		14
#define CLK_BUS_R_MBOX		15
#define CLK_BUS_R_UART1		16
#define CLK_BUS_R_UART0		17
#define CLK_BUS_R_TWI2		18
#define CLK_BUS_R_TWI1		19
#define CLK_BUS_R_TWI0		20
#define CLK_BUS_R_PPU		21
#define CLK_BUS_R_TZMA		22
#define CLK_R_IRRX		23
#define CLK_BUS_R_IRRX		24
#define CLK_BUS_R_I2S0		25
#define CLK_BUS_R_ADDA		26
#define CLK_R_MAD		27
#define CLK_BUS_R_MAD		28
#define CLK_BUS_R_LPSD		29
#define CLK_R_ADC		30
#define CLK_R_DAC		31
#define CLK_BUS_R_ADDA_4M	32
#define CLK_R_I2S		33
#define CLK_R_LPSD		34
#define CLK_BUS_R_RTC		35
#define CLK_RISCV_24M		36
#define CLK_BUS_RISCV_CFG	37
#define CLK_BUS_RISCV		38

#define CLK_R_NUMBER		(CLK_BUS_RISCV + 1)

#endif /* _DT_BINDINGS_CLK_SUN252IW3_R_CCU_H_ */
