/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 *
 * Copyright (c) 2025 Allwinner.
 * 2025-10-10 Written by zhangyuanjing (zhangyuanjing@allwinnertech.com).
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 */
#include <sunxi-log.h>
#include <sunxi-gpio.h>
#include <linux/delay.h>
#include <linux/err.h>
#include <linux/init.h>
#include <linux/interrupt.h>
#include <linux/io.h>
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/of.h>
#include <linux/of_device.h>
#include <linux/platform_device.h>
#include <linux/types.h>
#include <linux/version.h>
#include <linux/pm_wakeirq.h>
#include <linux/gpio/consumer.h>
#include <linux/of_gpio.h>
#include <asm/sbi.h>

#include "wupio-platform.h"

#define LFCLK 32768
#define MAX_CLK_SEL 14
#define MIN_DEBC_CYCLE 1
#define MAX_DEBC_CYCLE 16

#define RTC_WAKE_IO_EN_REG 0x000
#define RTC_WAKE_IO_DEB_CLK_REG 0x004
#define RTC_WAKE_IO_STA_REG 0x008
#define RTC_WAKE_IO_HOLD_CTRL_REG 0x00C
#define RTC_WAKE_IO_WUP_GEN_REG 0x010
#define RTC_WAKE_IO_DEB_CYCLSE0_REG 0x014
#define RTC_WAKE_IO_DEB_CYCLSE1_REG 0x018

#define WUPIO_DEB_CLK_IO_SEL_SHIFT 0
#define WUPIO_DEB_CLK_SET0_MASK 0xF
#define WUPIO_DEB_CLK_SET0_SHIFT 24
#define WUPIO_DEB_CLK_SET1_MASK 0xF
#define WUPIO_DEB_CLK_SET1_SHIFT 28

#define WUPIO_DEB_CYCLSE0_MASK 0xF
#define WUPIO_DEB_CYCLSE0_SHIFT(wupio_index) ((wupio_index)*4)
#define WUPIO_DEB_CYCLSE1_MASK 0xF
#define WUPIO_DEB_CYCLSE1_SHIFT(wupio_index) ((wupio_index)*4)

#define WUPIO_EDGE_MODE_SHIFT 16
#define WUPIO_EDGE_HOLD_CTRL_SHIFT 0
#define WUPIO_EDGE_WUP_GEN_SHIFT 0
#define WUPIO_EN_SHIFT 0

#define GET_PL_INDEX(gpio_number) (gpio_number - SUNXI_PL_BASE)
static const int wupio_map[] = { 0, 1, 2, 3, 4, 5, 6 };
#define MAX_WAKEIO_COUNT ARRAY_SIZE(wupio_map)

#if IS_ENABLED(CONFIG_AW_WUPIO_SAVE_PININFO)
#define SUNXI_RTC_GPIO_BASE (0x02000540)
#define PIO_NUM_IO_BITS 5

enum {
	WUPIO_SUSPEND_GPIO_CFG0 = 0x00,
	WUPIO_SUSPEND_GPIO_PUL0 = 0x24,
};

static inline uint32_t _port_num(u32 pin)
{
	return pin >> PIO_NUM_IO_BITS;
}

static inline uint32_t _pin_num(u32 pin)
{
	return (pin & ((1 << PIO_NUM_IO_BITS) - 1));
}

static void sunxi_gpio_wupio_set_mux(u32 pin, int cfg)
{
	uint32_t pin_num = _pin_num(pin);
	void __iomem *addr;
	uint32_t val;

	addr = ioremap(SUNXI_RTC_GPIO_BASE + WUPIO_SUSPEND_GPIO_CFG0 + ((pin_num >> 3) << 2), 0x4);
	val = readl(addr);
	val &= ~(0xf << ((pin_num & 0x7) << 2));
	val |= ((cfg & 0xf) << ((pin_num & 0x7) << 2));
	writel(val, addr);

	iounmap(addr);
}

static u32 sunxi_gpio_wupio_get_mux(u32 pin)
{
	uint32_t pin_num = _pin_num(pin);
	void __iomem *addr;
	uint32_t val;
	u32 cfg;

	addr = ioremap(SUNXI_RTC_GPIO_BASE + WUPIO_SUSPEND_GPIO_CFG0 + ((pin_num >> 3) << 2), 0x4);
	val = readl(addr);
	cfg = (val >> ((pin_num & 0x7) << 2)) & 0xf;
	iounmap(addr);
	return cfg;
}

static void sunxi_gpio_wupio_set_pul(u32 pin, u32 pull)
{
	uint32_t pin_num = _pin_num(pin);
	void __iomem *addr;
	uint32_t val;

	addr = ioremap(SUNXI_RTC_GPIO_BASE + WUPIO_SUSPEND_GPIO_PUL0 + ((pin_num >> 4) << 2), 0x4);
	val = readl(addr);
	val &= ~(0x3 << ((pin_num & 0xf) << 1));
	val |= (pull << ((pin_num & 0xf) << 1));
	writel(val, addr);

	iounmap(addr);
}

static u32 sunxi_gpio_wupio_get_pul(u32 pin)
{
	uint32_t pin_num = _pin_num(pin);
	void __iomem *addr;
	uint32_t val;
	u32 pull;

	addr = ioremap(SUNXI_RTC_GPIO_BASE + WUPIO_SUSPEND_GPIO_PUL0 + ((pin_num >> 4) << 2), 0x4);
	val = readl(addr);
	pull = (val >> ((pin_num & 0xf) << 1)) & 0x3;
	iounmap(addr);
	return pull;
}
#endif /* CONFIG_AW_WUPIO_SAVE_PININFO */

static int gpio_num_to_wupio_index(int gpio_number)
{
	int pl_index = GET_PL_INDEX(gpio_number);

	if ((pl_index >= sizeof(wupio_map) / sizeof(wupio_map[0])) || (pl_index < 0))
		return -EINVAL;

	return wupio_map[pl_index];
}

/* Function to calculate Debounce given CLK_SEL and DEBC_CYCLE */
static u32 calculate_debounce(u32 clk_sel, u32 debc_cycles)
{
	/* Equivalent to 2^CLK_SEL */
	u32 freq_div = 1 << clk_sel;
	/* Rounded up division equivalent to LFCLK / freq_div in microseconds */
	u32 cycle = (1000000 + (LFCLK / 2) - 1) / (LFCLK / freq_div);

	return debc_cycles * cycle;
}

/* Function to find closest CLK_SEL and DEBC_CYCLE for a given Debounce value */
static void find_clk_sel_debc_cycles(u32 debounce, u8 *best_clk_sel, u32 *best_debc_cycles)
{
	u32 best_diff = UINT_MAX;
	u8 clk_sel;
	u32 debc_cycles;

	for (clk_sel = 0; clk_sel <= MAX_CLK_SEL; clk_sel++) {
		for (debc_cycles = MIN_DEBC_CYCLE; debc_cycles <= MAX_DEBC_CYCLE; debc_cycles++) {
			u32 calculated_debounce = calculate_debounce(clk_sel, debc_cycles);
			u32 diff = (calculated_debounce > debounce) ? (calculated_debounce - debounce) :
									    (debounce - calculated_debounce);
			if (diff < best_diff) {
				best_diff = diff;
				*best_clk_sel = clk_sel;
				*best_debc_cycles = debc_cycles;
			}
		}
	}
}

static void handle_wakeio_detection(struct sunxi_wupio_dev *wupio_dev)
{
	u32 reg_value, i;

	reg_value = wupio_reg_read(wupio_dev, RTC_WAKE_IO_STA_REG);
	while (reg_value) {
		for (i = 0; i < ARRAY_SIZE(wupio_map); i++) {
			if (reg_value & (1 << i)) {
				dev_info_ratelimited(wupio_dev->dev, "WakeIO[%d] is detected\n", i);
			}
		}
		wupio_reg_write(wupio_dev, RTC_WAKE_IO_STA_REG, reg_value);
		reg_value = wupio_reg_read(wupio_dev, RTC_WAKE_IO_STA_REG);
	}
}

static void sunxi_wupio_set_debounce_clk(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 clk_src, u8 clk_sel)
{
	u32 reg_value;
	u8 bit_offset;

	if (clk_src == WAKEIO_DEB_CLK_0) {
		reg_value = wupio_reg_read(dev, RTC_WAKE_IO_DEB_CLK_REG);
		/* set wupio num */
		bit_offset = WUPIO_DEB_CLK_IO_SEL_SHIFT + wupio_index;
		reg_value &= ~(1 << bit_offset);
		reg_value |= 0 << bit_offset;
		/* set clk_sel0 value */
		reg_value &= ~(WUPIO_DEB_CLK_SET0_MASK << WUPIO_DEB_CLK_SET0_SHIFT);
		reg_value |= (clk_sel & WUPIO_DEB_CLK_SET0_MASK) << WUPIO_DEB_CLK_SET0_SHIFT;
		wupio_reg_write(dev, RTC_WAKE_IO_DEB_CLK_REG, reg_value);
	} else if (clk_src == WAKEIO_DEB_CLK_1) {
		reg_value = wupio_reg_read(dev, RTC_WAKE_IO_DEB_CLK_REG);
		/* set wupio num */
		bit_offset = WUPIO_DEB_CLK_IO_SEL_SHIFT + wupio_index;
		reg_value &= ~(1 << bit_offset);
		reg_value |= 1 << bit_offset;
		/* set clk_sel1 value */
		reg_value &= ~(WUPIO_DEB_CLK_SET1_MASK << WUPIO_DEB_CLK_SET1_SHIFT);
		reg_value |= (clk_sel & WUPIO_DEB_CLK_SET1_MASK) << WUPIO_DEB_CLK_SET1_SHIFT;
		wupio_reg_write(dev, RTC_WAKE_IO_DEB_CLK_REG, reg_value);
	}
}

static void sunxi_wupio_set_debounce_cycles(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 edge_mode, u8 debc_cycles)
{
	u32 reg_value;
	u8 set_debc_cycles;
	u8 bit_offset;

	set_debc_cycles = debc_cycles - 1;

	if (edge_mode == WUPIO_POSITIVE_EDGE) {
		/* set cycles to DEB_CYCLSE1 */
		reg_value = wupio_reg_read(dev, RTC_WAKE_IO_DEB_CYCLSE1_REG);
		bit_offset = WUPIO_DEB_CYCLSE1_SHIFT(wupio_index);
		reg_value &= ~(WUPIO_DEB_CYCLSE1_MASK << bit_offset);
		reg_value |= (set_debc_cycles & WUPIO_DEB_CYCLSE1_MASK) << bit_offset;
		wupio_reg_write(dev, RTC_WAKE_IO_DEB_CYCLSE1_REG, reg_value);
	} else if (edge_mode == WUPIO_NEGATIVE_EDGE) {
		/* set cycles to DEB_CYCLSE0 */
		reg_value = wupio_reg_read(dev, RTC_WAKE_IO_DEB_CYCLSE0_REG);
		bit_offset = WUPIO_DEB_CYCLSE0_SHIFT(wupio_index);
		reg_value &= ~(WUPIO_DEB_CYCLSE0_MASK << bit_offset);
		reg_value |= (set_debc_cycles & WUPIO_DEB_CYCLSE0_MASK) << bit_offset;
		wupio_reg_write(dev, RTC_WAKE_IO_DEB_CYCLSE0_REG, reg_value);
	}
}

static void sunxi_wupio_set_debounce(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 clk_src, u8 edge_mode, u32 time_us)
{
	u8 clk_sel;
	u32 debc_cycles;

	find_clk_sel_debc_cycles(time_us, &clk_sel, &debc_cycles);
	sunxi_wupio_set_debounce_clk(dev, wupio_index, clk_src, clk_sel);
	sunxi_wupio_set_debounce_cycles(dev, wupio_index, edge_mode, debc_cycles);
}

static void sunxi_wupio_set_edge_mode(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 edge_mode)
{
	u32 reg_value;
	u8 bit_offset;

	reg_value = wupio_reg_read(dev, RTC_WAKE_IO_EN_REG);
	bit_offset = WUPIO_EDGE_MODE_SHIFT + wupio_index;
	reg_value &= ~(1 << bit_offset);
	reg_value |= edge_mode << bit_offset;

	wupio_reg_write(dev, RTC_WAKE_IO_EN_REG, reg_value);
}

static void sunxi_wupio_hold_control(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 hold_status)
{
	u32 reg_value;
	u8 bit_offset;

	reg_value = wupio_reg_read(dev, RTC_WAKE_IO_HOLD_CTRL_REG);
	bit_offset = WUPIO_EDGE_HOLD_CTRL_SHIFT + wupio_index;
	reg_value &= ~(1 << bit_offset);
	reg_value |= hold_status << bit_offset;

	wupio_reg_write(dev, RTC_WAKE_IO_HOLD_CTRL_REG, reg_value);
}

static void sunxi_wupio_enable_interrupt(struct sunxi_wupio_dev *dev, u8 interrupt_status)
{
	u32 reg_value;

	reg_value = wupio_reg_read(dev, RTC_WAKE_IO_WUP_GEN_REG);
	reg_value &= ~(1 << WUPIO_EDGE_WUP_GEN_SHIFT);
	reg_value |= interrupt_status << WUPIO_EDGE_WUP_GEN_SHIFT;

	wupio_reg_write(dev, RTC_WAKE_IO_WUP_GEN_REG, reg_value);
}

static void sunxi_wupio_detection_enable(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 detection_status)
{
	u32 reg_value;
	u8 bit_offset;

	reg_value = wupio_reg_read(dev, RTC_WAKE_IO_EN_REG);
	bit_offset = WUPIO_EN_SHIFT + wupio_index;
	reg_value &= ~(1 << bit_offset);
	reg_value |= detection_status << bit_offset;

	wupio_reg_write(dev, RTC_WAKE_IO_EN_REG, reg_value);
}

static int sunxi_wupio_set_wupio_num(int wupio_index)
{
	/* wupio irq has been marked by dev_pm_set_wake_irq when wupio probe,
	and the wakeup irq will be send to e907 when linux suspend,
	which is excuted in dpm_suspend_noirq --> plic_set_wake */
	return 0;
}

struct sunxi_wupio_ops sun252iw1_wupio_platform_ops = {
    .wupio_count = MAX_WAKEIO_COUNT,
	.set_debounce_clk = sunxi_wupio_set_debounce_clk,
	.set_debounce_cycles = sunxi_wupio_set_debounce_cycles,
	.set_debounce = sunxi_wupio_set_debounce,
	.set_edge_mode = sunxi_wupio_set_edge_mode,
	.hold_control = sunxi_wupio_hold_control,
	.enable_interrupt = sunxi_wupio_enable_interrupt,
	.detection_enable = sunxi_wupio_detection_enable,
	.handle_wakeio_detection = handle_wakeio_detection,
	.gpio_num_to_wupio_index = gpio_num_to_wupio_index,
    .wupio_set_wupio_num = sunxi_wupio_set_wupio_num,
#if IS_ENABLED(CONFIG_AW_WUPIO_SAVE_PININFO)
	.set_mux = sunxi_gpio_wupio_set_mux,
	.get_mux = sunxi_gpio_wupio_get_mux,
	.set_pul = sunxi_gpio_wupio_set_pul,
	.get_pul = sunxi_gpio_wupio_get_pul,
#endif
};

