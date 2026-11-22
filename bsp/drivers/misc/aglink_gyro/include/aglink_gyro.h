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

#ifndef _AGLINK_GYRO_H_
#define _AGLINK_GYRO_H_

#include <linux/types.h>

#define GYRO_INT1 0x1
#define GYRO_INT2 0x2
#define GYRO_INT_MASK 0x3
//#define GYRO_DEBUG

struct gyro_data {
	s64 x;
	s64 y;
	s64 z;
};

struct gyro_pkt {
	struct gyro_data gyr_dat;
	struct gyro_data acc_dat;
	u64 time;
	s32 temp;
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	s32 fifo_last_one;
	u32 vin_frame_cnt;
	u64 vin_frame_ts;
	u64 gyro_read_ts;
	s32 trigger_source;
	u16 gyro_ts;
	s32 sensor_mask;
	u32 vin_frame_cnt_raw;
#endif
};

typedef union {
	s16 i16bit[3];
	u8 u8bit[6];
} gyro3bit16_t;

struct gyro_config {
	const char *mname;
	u8 xl_en;
	u8 gy_en;
	u8 speed;
	u8 ts_en;
	u8 int_sel;
	u8 gpio_active;
	u16 addr;
	s32 gpio_num;
	u32 fifo_deep;
};

typedef void (*gyro_debug_get_info)(struct gyro_config *gyroconfig, u32 imu_speed);
typedef void (*gyro_check_data)(u8 pkt_num, void *d);

struct aglink_gyro_hwio_ops {
	int (*write)(u16 addr, u8 reg, const u8 *bufp, u16 len);
	int (*read)(u16 addr, u8 reg, u8 *bufp, u16 len);
};

struct gyro_ops {
	int (*probe)(struct aglink_gyro_hwio_ops *gyro_hwio, struct gyro_config config);
	int (*remove)(struct gyro_config config);
	int (*read_fifo_start)(gyro_debug_get_info func_get_info);
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	int (*read_fifo_start_external)(u32 start_frame_cnt, gyro_debug_get_info func_get_info);
	struct gyro_pkt *(*get_fifo_dat_external)(s16 *dat_cnt, u64 vin_frame_ts,
							u32 vin_frame_cnt, int trigger_source, gyro_check_data func_check_data);
#endif
	int (*read_fifo_stop)(void);
	struct gyro_pkt *(*get_fifo_dat)(s16 *dat_cnt, gyro_check_data func_check_data);
	u64 (*get_speed)(void);
	u64 (*set_low_power)(u8 low_power);
};

enum aglink_gyro_hw_id {
	AGLINK_ICM42607_ID,
	AGLINK_LSM6DSOX_ID,
	AGLINK_SC7U22_ID,
	AGLINK_GYRO_ID_MAX,
};

enum aglink_gyro_power_mode {
	AGLINK_GYRO_POWER_MODE_OFF,
	AGLINK_GYRO_POWER_MODE_SLEEP,
	AGLINK_GYRO_POWER_MODE_STANDBY,
	AGLINK_GYRO_POWER_MODE_ACTIVE,
};

/* define in aglink_gyro.c, call for gyro driver*/
u64 aglink_gyro_get_base_time(void);

/* define in aglink_gyro.c, call for aglink_gyro_hwio.c*/
void aglink_gyro_set_ops(const char *name);
void aglink_gyro_clear_ops(void);
s32 aglink_gpro_chip_probe(struct aglink_gyro_hwio_ops *gyro_hwio, struct gyro_config gyroconfig);
s32 aglink_gpro_chip_remove(struct gyro_config gyroconfig);
u64 aglink_gyro_set_low_power(u8 low_power);

/* define in aglink_gyro.c, call for aglink_take_gyro.c*/
int aglink_gyro_read_fifo_start(void);
int aglink_gyro_read_fifo_stop(void);
struct gyro_pkt *aglink_gyro_get_fifo_dat(s16 *dat_cnt);
u64 aglink_gyro_get_speed(void);
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
#include <linux/mutex.h>
s32 aglink_gyro_fifo_start_external(u32 start_frame_cnt);
struct gyro_pkt *aglink_gyro_get_fifo_dat_external(s16 *dat_cnt, u64 vin_frame_ts,
					u32 vin_frame_cnt, int trigger_source);
extern int gyro_init;
extern struct mutex gyro_access_lock;
#endif
#endif
