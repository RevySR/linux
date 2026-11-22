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

#ifndef _WUPIO_SUNXI_H_
#define _WUPIO_SUNXI_H_

enum {
	WUPIO_NEGATIVE_EDGE = 0,
	WUPIO_POSITIVE_EDGE = 1
};

enum {
	WUPIO_HOLD_DISABLE = 0,
	WUPIO_HOLD_ENABLE  = 1
};

enum {
	WUPIO_DETECTION_DISABLE = 0,
	WUPIO_DETECTION_ENABLE  = 1
};

enum {
	WUPIO_INTERRUPT_DISABLE = 0,
	WUPIO_INTERRUPT_ENABLE  = 1
};

enum {
	WAKEIO_DEB_CLK_0 =  0,
	WAKEIO_DEB_CLK_1 =  1
};

enum {
	WAKEIO_PROCESS_INIT =  0,
	WAKEIO_PROCESS_RESUME =  1
};

#if IS_ENABLED(CONFIG_AW_WUPIO_SAVE_PININFO)
struct share_io_save_info {
	unsigned int share_io_save_mux;
	unsigned int share_io_save_pul;
};

enum {
	WUPIO_SUSPEND_GPIO_INPUT = 0,
	WUPIO_SUSPEND_GPIO_PERIPH_MUX14 = 14,
};

enum {
	WUPIO_SUSPEND_GPIO_PULL_NONE = 0,
};
#endif

struct wakeup_pin {
	int ionum;
	char name[32];
	struct gpio_desc *gpio;
	const char *edge_mode;
	unsigned char share_io;
	unsigned int clk_src;
	unsigned int debounce_us;
	unsigned int wupio_index;
#if IS_ENABLED(CONFIG_AW_WUPIO_SAVE_PININFO)
	struct share_io_save_info share_io_info;
#endif
};

struct sunxi_wupio_dev;

struct sunxi_wupio_ops {
    u32 wupio_count;
	void (*set_debounce_clk)(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 clk_src, u8 clk_sel);
	void (*set_debounce_cycles)(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 edge_mode, u8 debc_cycles);
	void (*set_debounce)(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 clk_src, u8 edge_mode, u32 time_us);
	void (*set_edge_mode)(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 edge_mode);
	void (*hold_control)(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 hold_status);
	void (*enable_interrupt)(struct sunxi_wupio_dev *dev, u8 interrupt_status);
	void (*detection_enable)(struct sunxi_wupio_dev *dev, u8 wupio_index, u8 detection_status);
	void (*handle_wakeio_detection)(struct sunxi_wupio_dev *dev);
	int (*gpio_num_to_wupio_index)(int gpio_number);
    int (*wupio_set_wupio_num)(int wupio_index);
#if IS_ENABLED(CONFIG_AW_WUPIO_SAVE_PININFO)
	void (*set_mux)(u32 pin, int cfg);
	u32 (*get_mux)(u32 pin);
	void (*set_pul)(u32 pin, u32 pull);
	u32 (*get_pul)(u32 pin);
#endif
};

struct sunxi_wupio_dev {
	struct device *dev;
	void __iomem *wupio_base;
	int irq;
	struct wakeup_pin *pins;
	int num_pins;
	const struct sunxi_wupio_ops *ops;
};

#endif /* end of _WUPIO_SUNXI_H_ */
