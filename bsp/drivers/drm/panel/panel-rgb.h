/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2007-2022 Allwinnertech Co., Ltd.
 * Author: lfdcn <hezexing@allwinnertech.com>
 *
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */

#ifndef __PANEL_RGB_H_
#define __PANEL_RGB_H_

#include <video/videomode.h>

#define POWER_MAX 3
#define GPIO_MAX 3

struct panel_cmd_header {
	u8 delay;
	u8 payload_length;
} __packed;

struct panel_cmd_desc {
	struct panel_cmd_header header;
	u8 *payload;
	u16 precomputed_cmd; /* Precomputed 16-bit command for MODE_SPI_16BIT_3WIRE */
};

struct panel_cmd_seq {
	struct panel_cmd_desc *cmds;
	unsigned int cmd_cnt;
};

struct gpio_timing {
	u32 level;
	u32 delay;
};

struct reset_sequence {
	u32 items;
	struct gpio_timing *timing;
};

enum protocol_mode {
	MODE_SPI_16BIT_3WIRE = 0,  /* SPI 3-wire 16-bit mode */
	MODE_SPI_8BIT_MODE0 = 1, /* SPI 8-bit Mode 0 (CPOL=0, CPHA=0) */
	MODE_SPI_8BIT_MODE1 = 2, /* SPI 8-bit Mode 1 (CPOL=0, CPHA=1) */
	MODE_SPI_8BIT_MODE2 = 3, /* SPI 8-bit Mode 2 (CPOL=1, CPHA=0) */
	MODE_SPI_8BIT_MODE3 = 4, /* SPI 8-bit Mode 3 (CPOL=1, CPHA=1) */
	MODE_SPI_9BIT_3WIRE = 5  /* SPI 3-wire 9-bit mode */
};

struct panel_rgb {
	struct drm_panel panel;
	struct device *dev;

	const char *label;
	unsigned int width;
	unsigned int height;
	struct videomode video_mode;
	unsigned int bus_format;
	bool data_mirror;

	unsigned int reset_num;
	struct {
		unsigned int power;
		unsigned int enable;
		unsigned int reset;
		unsigned int backlight;
	} delay;

	struct backlight_device *backlight;
	struct regulator *supply[POWER_MAX];

	struct gpio_desc *enable_gpio[GPIO_MAX];
	struct gpio_desc *reset_gpio;
	struct gpio_desc *clk_gpio;
	struct gpio_desc *data_gpio;
	struct gpio_desc *cs_gpio;

	enum drm_panel_orientation orientation;

	/* Protocol configuration */
	enum protocol_mode protocol_mode;

	struct panel_cmd_seq *init_cmd_seq;
	struct panel_cmd_seq *exit_cmd_seq;

	struct reset_sequence rst_on_seq;
	struct reset_sequence rst_off_seq;

	struct panel_rgb_helper_funcs *funcs;
};

struct panel_rgb_helper_funcs {
	int (*regulator_enable)(struct drm_panel *panel);
	bool (*is_support_backlight)(struct drm_panel *panel);

	int (*get_backlight_value)(struct drm_panel *panel);
	void (*set_backlight_value)(struct drm_panel *panel, int brightness);
};

static inline struct panel_rgb *to_panel_rgb(struct drm_panel *panel)
{
	return container_of(panel, struct panel_rgb, panel);
}

#if IS_ENABLED(CONFIG_PANEL_RGB_GENERAL)
int panel_rgb_regulator_enable(struct drm_panel *panel);
bool panel_rgb_is_support_backlight(struct drm_panel *panel);
int panel_rgb_get_backlight_value(struct drm_panel *panel);
void panel_rgb_set_backlight_value(struct drm_panel *panel, int brightness);
#else
int panel_rgb_regulator_enable(struct drm_panel *panel)
{
	return 0;
}

bool panel_rgb_is_support_backlight(struct drm_panel *panel)
{
	return false;
}

int panel_rgb_get_backlight_value(struct drm_panel *panel)
{
	return 0;
}

void panel_rgb_set_backlight_value(struct drm_panel *panel, int brightness)
{
}
#endif

#endif
