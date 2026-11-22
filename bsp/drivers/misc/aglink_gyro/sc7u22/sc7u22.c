/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 *
 * Copyright (c) [2018] by InvenSense, Inc.
 *
 * Permission to use, copy, modify, and/or distribute this software for any
 * purpose with or without fee is hereby granted.
 *
 * THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
 * WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
 * MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY
 * SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
 * WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION
 * OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN
 * CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
 *
 */

#include "sc7u22_reg.h"
#include "aglink_gyro.h"
#include "debug.h"

#define SC7U22_SPEED_CNT_MAX 13

static struct gyro_config gyro_attri;
s32 gyro_speed[8] = {25000, 50000, 100000, 200000, 400000, 800000, 1600000, 3200000};

static s32 sc7u22_probe(struct aglink_gyro_hwio_ops *gyro_hwio, struct gyro_config config)
{
	s32 ret = 0;
	sl_sc7u22_get_hwio_ops(gyro_hwio);

	memset(&gyro_attri, 0x00, sizeof(gyro_attri));
	memcpy(&gyro_attri, &config, sizeof(gyro_attri));

	if (!sl_sc7u22_config(config)) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "config failed\n");
		ret = -1;
		goto fail;
	}

	gyro_printk(AGLINK_GYRO_DBG_ALWY, "sc7u22 init succces\n");
	return 0;

fail:
	sl_sc7u22_get_hwio_ops(NULL);
	return ret;
}

static s32 sc7u22_remove(struct gyro_config config)
{
	sl_sc7u22_power_down();
	sl_sc7u22_get_hwio_ops(NULL);
	return 0;
}

static s32 sc7u22_fifo_start(gyro_debug_get_info func_get_info)
{
	func_get_info(&gyro_attri, gyro_speed[gyro_attri.speed - 6]);
	return 0;
}

static s32 sc7u22_fifo_stop(void)
{
	sl_sc7u22_open_close_set(0, 0);
	return 0;
}

static struct gyro_pkt *sc7u22_get_fifo_data(s16 *dat_cnt, gyro_check_data func_check_data)
{
	return sl_sc7u22_fifo_read(dat_cnt);
}

static u64 sc7u22_get_sample_speed(void)
{
	u32 speed;
	if (gyro_attri.speed > SC7U22_SPEED_CNT_MAX)
		return 0;
	speed = gyro_speed[gyro_attri.speed - 6];
	return ((u64)gyro_attri.fifo_deep * 1000000000) / (speed / 1000);
}

struct gyro_ops sc7u22_ops = {
	.probe = sc7u22_probe,
	.remove = sc7u22_remove,
	.read_fifo_start = sc7u22_fifo_start,
	.read_fifo_stop = sc7u22_fifo_stop,
	.get_fifo_dat = sc7u22_get_fifo_data,
	.get_speed = sc7u22_get_sample_speed,
};
