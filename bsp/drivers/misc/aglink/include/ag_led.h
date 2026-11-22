/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * ag_led.h
 *
 * Copyright (c) 2025
 * Allwinner Technology Co., Ltd. <www.allwinner.com>
 * laumy <liumingyuan@allwinnertech.com>
 *
 * ag led conctrl define for drivers
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 *
 */

#ifndef __AI_GLASS_LED_H
#define __AI_GLASS_LED_H

enum ag_led_mode {
	AG_LED_SHORT_ON,
	AG_LED_ALWAYS_ON,
	AG_LED_OFF,
	AG_LED_BREATHING,
};

typedef int (*ag_led_ctrl_cb)(enum ag_led_mode mode);

#endif
