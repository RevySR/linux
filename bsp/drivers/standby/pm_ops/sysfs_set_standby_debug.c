/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 *
 * Copyright (c) 2026 Allwinner.
 * 2026-06-03 Written by chenji (chenji@allwinnertech.com).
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

static u32 set_standby_debug;

/**
 * set_standby_debug_show - set standby debug to show more log messages
 */
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 6, 0)
static ssize_t set_standby_debug_show(struct class *class, struct class_attribute *attr, char *buf)
#else
static ssize_t set_standby_debug_show(const struct class *class, const struct class_attribute *attr, char *buf)
#endif
{
	ssize_t size = 0;

	size = sprintf(buf, "Last setting: %u, echo 1/0 to set standby debug\n", set_standby_debug);

	return size;
}

/**
 * set_standby_debug_store - set standby debug to show more log messages
 */
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 6, 0)
static ssize_t set_standby_debug_store(struct class *class, struct class_attribute *attr, const char *buf, size_t count)
#else
static ssize_t set_standby_debug_store(const struct class *class, const struct class_attribute *attr, const char *buf,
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

	set_standby_debug = value ? 1 : 0;

	/* Send message to PM */
	ret = pm_send_msg_wait_ack(PM_SET_STANDBY_DEBUG, 1, &set_standby_debug);
	if (ret) {
		sunxi_err(NULL, "Failed to send set standby debug message: %d\n", ret);
		return ret;
	}

	return count;
}

/* Define sysfs attribute */
static CLASS_ATTR_RW(set_standby_debug);

/**
 * set_standby_debug_init - Initialize set standby debug operation module
 */
static int set_standby_debug_init(void)
{
	/* Initialize variable */
	set_standby_debug = 0;
	return 0;
}

/**
 * set_standby_debug_exit - Exit set standby debug operation module
 */
static void set_standby_debug_exit(void)
{
	/* Cleanup work */
}

/* Define PM operation structure */
struct pm_ops standby_debug_ops = {
	.name = "standby_debug",
	.attr = &class_attr_set_standby_debug,
	.init = set_standby_debug_init,
	.exit = set_standby_debug_exit,
};