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

#include <linux/module.h>
#include <linux/device.h>
#include <linux/sysfs.h>
#include <sunxi-log.h>

#include "../pm_msgbox.h"

#include "pm_ops.h"

static u32 set_wuptimer_ms;

/**
 * set_wuptimer_ms_show - Show wakeup timer setting
 */
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 6, 0)
static ssize_t set_wuptimer_ms_show(struct class *class, struct class_attribute *attr, char *buf)
#else
static ssize_t set_wuptimer_ms_show(const struct class *class, const struct class_attribute *attr, char *buf)
#endif
{
	ssize_t size = 0;

	size = sprintf(buf, "Last setting: %u ms, echo ms_value to set wakeup timer\n", set_wuptimer_ms);

	return size;
}

/**
 * set_wuptimer_ms_store - Set wakeup timer
 */
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 6, 0)
static ssize_t set_wuptimer_ms_store(struct class *class, struct class_attribute *attr, const char *buf, size_t count)
#else
static ssize_t set_wuptimer_ms_store(const struct class *class, const struct class_attribute *attr, const char *buf,
				     size_t count)
#endif
{
	u32 value = 0;
	u32 ret = 0;

	ret = kstrtoint(buf, 10, &value);
	if (ret) {
		sunxi_err(NULL, "%s,%d err, invalid para!\n", __func__, __LINE__);
		return -EINVAL;
	}

	set_wuptimer_ms = value;

	/* Send message to PM */
	ret = pm_send_msg_wait_ack(PM_SET_WUPTIMER_MS, 1, &set_wuptimer_ms);
	if (ret) {
		sunxi_err(NULL, "Failed to send set wuptimer ms message: %d\n", ret);
		return ret;
	}

	return count;
}

/* Define sysfs attribute */
static CLASS_ATTR_RW(set_wuptimer_ms);

/**
 * wuptimer_ms_init - Initialize wakeup timer operation module
 */
static int wuptimer_ms_init(void)
{
	/* Initialize variable */
	set_wuptimer_ms = 0;
	return 0;
}

/**
 * wuptimer_ms_exit - Exit wakeup timer operation module
 */
static void wuptimer_ms_exit(void)
{
	/* Cleanup work */
}

/* Define PM operation structure */
struct pm_ops wuptimer_ms_ops = {
	.name = "wuptimer_ms",
	.attr = &class_attr_set_wuptimer_ms,
	.init = wuptimer_ms_init,
	.exit = wuptimer_ms_exit,
};
