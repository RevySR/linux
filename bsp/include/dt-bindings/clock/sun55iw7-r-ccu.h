/* SPDX-License-Identifier: GPL-2.0 */

#ifndef _DT_BINDINGS_CLK_SUN55IW7_R_CCU_H_
#define _DT_BINDINGS_CLK_SUN55IW7_R_CCU_H_

#define CLK_AHBS		0
#define CLK_APBS0		1
#define CLK_APBS1		2
#define CLK_S_TIMER0_0		3
#define CLK_S_TIMER0_1		4
#define CLK_S_TIMER0_2		5
#define CLK_BUS_S_TIMER0	6
#define CLK_S_HDMI_RX		7
#define CLK_S_HDMI_RX_32K	8
#define CLK_HDMI_RX_32KFROM24M	9
#define CLK_BUS_TWD		10
#define CLK_S_PWM		11
#define CLK_BUS_S_PWM		12
#define CLK_S_HDMI_TX_CEC	13
#define CLK_S_HDMI_TX_32K	14
#define CLK_HDMI_TX_32KFROM24M	15
#define CLK_BUS_S_UART0		16
#define CLK_BUS_S_TWI1		17
#define CLK_BUS_S_TWI0		18
#define CLK_BUS_PPU_VE		19
#define CLK_BUS_TZMA		20
#define CLK_S_IR_RX		21
#define CLK_BUS_S_IR_RX		22
#define CLK_S_GPADC		23
#define CLK_BUS_S_GPADC		24
#define CLK_BUS_S_THS		25
#define CLK_BUS_RTC		26
#define CLK_CPUS_24M		27
#define CLK_BUS_CPUS_CFG	28
#define CLK_BUS_CPUS_CORE	29
#define CLK_BUS_CPUIDLE		30

#define CLK_R_NUMBER		(CLK_BUS_CPUIDLE + 1)

#endif /* _DT_BINDINGS_CLK_SUN55IW7_R_CCU_H_ */
