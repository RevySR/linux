/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2020 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner's debug functions
 * Martin Wu <wuyan@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License for
 * more details.
 *
 */
#ifndef __SUNXI_DEBUG_H__
#define __SUNXI_DEBUG_H__

#include <linux/atomic.h>
#include <linux/timekeeping.h>
#include <sunxi-log.h>

#define sunxi_assert_non_atomic()     BUG_ON(in_atomic())

static inline u64 get_elapsed_time_ns(void)
{
	static struct timespec64 old;  /* the initial value is 0 */
	struct timespec64 now;
	struct timespec64 diff;

	ktime_get_real_ts64(&now);
	if (timespec64_to_ns(&old) == 0)  /* first run? */
		old = now;
	diff = timespec64_sub(now, old);
	old = now;

	return (u64)timespec64_to_ns(&diff);
}

static inline u64 get_elapsed_time_us(void)
{
	u64 t = get_elapsed_time_ns();
	do_div(t, 1000);
	return t;
}

static inline u64 get_elapsed_time_ms(void)
{
	u64 t = get_elapsed_time_us();
	do_div(t, 1000);
	return t;
}

#endif
