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

#include "aglink_gyro.h"
#include "aglink_debugfs.h"
#include <linux/stddef.h>
#include <linux/string.h>
#include <linux/export.h>
#include "debug.h"

#ifdef CONFIG_GYRO_ICM42607
extern struct gyro_ops icm42607_ops;
#endif
#ifdef CONFIG_GYRO_LSM6DSOX
extern struct gyro_ops lsm6dsox_ops;
#endif
#ifdef CONFIG_GYRO_SC7U22
extern struct gyro_ops sc7u22_ops;
#endif
#ifdef CONFIG_GYRO_T3470
extern struct gyro_ops t3470_ops;
#endif

struct gyro_ops *gyro;

static const struct {
	const char *name;
	struct gyro_ops *ops;
} gyro_ops_list[] = {
#ifdef CONFIG_GYRO_ICM42607
	{ "icm42607",  &icm42607_ops },
#endif
#ifdef CONFIG_GYRO_LSM6DSOX
	{ "lsm6dsox",  &lsm6dsox_ops },
#endif
#ifdef CONFIG_GYRO_SC7U22
	{ "sc7u22",    &sc7u22_ops },
#endif
#ifdef CONFIG_GYRO_T3470
	{ "t3470",    &t3470_ops },
#endif
};

u64 aglink_gyro_get_base_time(void)
{
	u64 timestamp;
	timestamp = ktime_get_ns();
#ifdef GYRO_DEBUG
	struct timespec ts;
	ts.tv_sec = timestamp / 1000000000;
	ts.tv_nsec = timestamp % 1000000000;
	gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro sampling initial time :%ld.%06ld s\n", ts.tv_sec, ts.tv_nsec / 1000);
#endif
	return timestamp;
}

void aglink_gyro_set_ops(const char *name)
{
	int i;

	for (i = 0; i < ARRAY_SIZE(gyro_ops_list); i++) {
		if (!strcmp(name, gyro_ops_list[i].name)) {
			gyro = gyro_ops_list[i].ops;
			return;
		}
	}
	gyro = NULL;
}

void aglink_gyro_clear_ops(void)
{
	gyro = NULL;
}

s32 aglink_gpro_chip_probe(struct aglink_gyro_hwio_ops *gyro_hwio, struct gyro_config gyroconfig)
{
	if (gyro)
		return gyro->probe(gyro_hwio, gyroconfig);
	else
		return -1;
}

s32 aglink_gpro_chip_remove(struct gyro_config gyroconfig)
{
	if (gyro)
		return gyro->remove(gyroconfig);
	else
		return -1;
}

s32 aglink_gyro_read_fifo_start(void)
{
	if (gyro)
		return gyro->read_fifo_start(aglink_debug_get_info);
	else
		return -1;
}

s32 aglink_gyro_read_fifo_stop(void)
{
	if (gyro)
		return gyro->read_fifo_stop();
	else
		return -1;
}

struct gyro_pkt *aglink_gyro_get_fifo_dat(s16 *dat_cnt)
{
	if (gyro)
		return gyro->get_fifo_dat(dat_cnt, aglink_debug_check_gyro_data);
	else
		return NULL;
}

u64 aglink_gyro_get_speed(void)
{
	if (gyro)
		return gyro->get_speed();
	else
		return 0;
}

u64 aglink_gyro_set_low_power(u8 low_power)
{
	if (gyro)
		return gyro->set_low_power(low_power);
	else
		return 0;
}

#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
/* Only write fifo_en */
s32 aglink_gyro_fifo_start_external(u32 start_frame_cnt)
{
	s32 ret;

	mutex_lock(&gyro_access_lock);
	if (!gyro_init) {
		mutex_unlock(&gyro_access_lock);
		return 0;
	}

	if (gyro)
		ret = gyro->read_fifo_start_external(start_frame_cnt, aglink_debug_get_info);
	else
		ret = 0;
	mutex_unlock(&gyro_access_lock);

	return ret;
}
EXPORT_SYMBOL(aglink_gyro_fifo_start_external);

struct gyro_pkt *aglink_gyro_get_fifo_dat_external(s16 *dat_cnt, u64 timestamp,
									u32 frame_cnt, int trigger_source)
{
	struct gyro_pkt *pkt;

	mutex_lock(&gyro_access_lock);
	if (!gyro_init) {
		mutex_unlock(&gyro_access_lock);
		return 0;
	}
	if (gyro)
		pkt = gyro->get_fifo_dat_external(dat_cnt, timestamp, frame_cnt, trigger_source, aglink_debug_check_gyro_data);
	else
		pkt = NULL;
	mutex_unlock(&gyro_access_lock);

	return pkt;
}
#endif
