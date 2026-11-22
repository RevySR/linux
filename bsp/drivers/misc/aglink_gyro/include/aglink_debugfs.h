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

#ifndef _AGLINK_DEBUGFS_H_
#define _AGLINK_DEBUGFS_H_

#include <linux/types.h>

struct gyro_config;

#if IS_ENABLED(CONFIG_AG_GYRO_DEBUG)
void aglink_debug_get_info(struct gyro_config *gyroconfig, u32 imu_speed);
void aglink_debug_check_gyro_data(u8 pkt_num, void *d);
int aglink_gyro_debugfs_create(void);
void aglink_gyro_debugfs_remove(void);
#else
static inline void aglink_debug_get_info(struct gyro_config *gyroconfig, u32 imu_speed) {}
static inline void aglink_debug_check_gyro_data(u8 pkt_num, void *d) {}
static inline int aglink_gyro_debugfs_create(void) { return 0; }
static inline void aglink_gyro_debugfs_remove(void) {}
#endif

#endif
