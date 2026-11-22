/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * CPU/i8080 interface panel driver definitions
 *
 * Copyright (c) 2007-2022 Allwinnertech Co., Ltd.
 * Author: lfdcn <hezexing@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */

#ifndef __PANEL_CPU_H_
#define __PANEL_CPU_H_

#include <video/videomode.h>

#define POWER_MAX 3
#define GPIO_MAX 3

/**
 * struct cpu_cmd_header - Header for CPU panel command
 * @delay: Delay in milliseconds after sending command
 * @payload_length: Number of payload bytes following this header
 */
struct cpu_cmd_header {
	u8 delay;
	u8 payload_length;
} __packed;

struct cpu_cmd_desc {
	struct cpu_cmd_header header;
	u8 *payload;
};

struct cpu_cmd_seq {
	struct cpu_cmd_desc *cmds;
	unsigned int cmd_cnt;
};

/**
 * struct cpu_gpio_timing - GPIO timing for reset sequence
 * @level: GPIO level (0=low, 1=high)
 * @delay: Delay in milliseconds after setting level
 */
struct cpu_gpio_timing {
	u32 level;
	u32 delay;
};

struct cpu_reset_sequence {
	u32 items;
	struct cpu_gpio_timing *timing;
};

/**
 * struct panel_cpu - CPU panel device structure
 * @panel: DRM panel structure
 * @dev: Device pointer
 * @label: Panel label
 * @width: Panel width in mm
 * @height: Panel height in mm
 * @video_mode: Video timing parameters
 * @bus_format: Media bus format
 * @data_mirror: Data order mirror flag
 * @init_seq: Panel initialization command sequence
 * @exit_seq: Panel exit command sequence
 * @vsync_seq: Vsync command sequence (sent each frame in TE mode)
 * @delay: Power/enable/reset timing delays
 * @supply: Power supply regulators
 * @rst_on_seq: Reset on GPIO sequence
 * @rst_off_seq: Reset off GPIO sequence
 * @enable_gpio: Enable GPIOs
 * @reset_gpio: Reset GPIO
 * @cs_gpio: Chip select GPIO
 * @softpwm_gpio: Software PWM GPIO for backlight
 * @orientation: Panel orientation
 */
struct panel_cpu {
	struct drm_panel panel;
	struct device *dev;

	const char *label;
	unsigned int width;
	unsigned int height;
	struct videomode video_mode;
	unsigned int bus_format;
	bool data_mirror;
	struct cpu_cmd_seq *init_seq;
	struct cpu_cmd_seq *exit_seq;
	struct cpu_cmd_seq *vsync_seq;

	unsigned int reset_num;
	struct {
		unsigned int power;
		unsigned int enable;
		unsigned int reset;
		unsigned int backlight;
		unsigned int softpwm;
	} delay;

	struct backlight_device *backlight;
	struct regulator *supply[POWER_MAX];

	struct cpu_reset_sequence rst_on_seq;
	struct cpu_reset_sequence rst_off_seq;
	struct gpio_desc *enable_gpio[GPIO_MAX];
	struct gpio_desc *reset_gpio;
	struct gpio_desc *cs_gpio;
	struct gpio_desc *softpwm_gpio;
	enum drm_panel_orientation orientation;
};

static inline struct panel_cpu *to_panel_cpu(struct drm_panel *panel)
{
	return container_of(panel, struct panel_cpu, panel);
}

#if IS_ENABLED(CONFIG_PANEL_CPU_GENERAL)
int panel_cpu_regulator_enable(struct drm_panel *panel);
bool panel_cpu_is_support_backlight(struct drm_panel *panel);
int panel_cpu_get_backlight_value(struct drm_panel *panel);
void panel_cpu_set_backlight_value(struct drm_panel *panel, int brightness);
#else
int panel_cpu_regulator_enable(struct drm_panel *panel)
{
	return 0;
}

bool panel_cpu_is_support_backlight(struct drm_panel *panel)
{
	return false;
}

int panel_cpu_get_backlight_value(struct drm_panel *panel)
{
	return 0;
}

void panel_cpu_set_backlight_value(struct drm_panel *panel, int brightness)
{
}
#endif
#endif
