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

static u32 set_dram_refresh;

/**
 * set_dram_refresh_show - Show DRAM refresh mode setting
 */
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 6, 0)
static ssize_t set_dram_refresh_show(struct class *class, struct class_attribute *attr, char *buf)
#else
static ssize_t set_dram_refresh_show(const struct class *class, const struct class_attribute *attr, char *buf)
#endif
{
	ssize_t size = 0;

	size = sprintf(buf, "Last setting: %u, echo 1/0 to set dram refresh/normal\n", set_dram_refresh);

	return size;
}

/**
 * set_dram_refresh_store - Set DRAM refresh mode
 */
#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 6, 0)
static ssize_t set_dram_refresh_store(struct class *class, struct class_attribute *attr, const char *buf, size_t count)
#else
static ssize_t set_dram_refresh_store(const struct class *class, const struct class_attribute *attr, const char *buf,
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

	set_dram_refresh = value ? 1 : 0;

	/* Send message to PM */
	ret = pm_send_msg_wait_ack(PM_SET_DRAM_REFRESH, 1, &set_dram_refresh);
	if (ret) {
		sunxi_err(NULL, "Failed to send set dram refresh message: %d\n", ret);
		return ret;
	}

	return count;
}

/* Define sysfs attribute */
static CLASS_ATTR_RW(set_dram_refresh);

/**
 * dram_refresh_init - Initialize DRAM refresh operation module
 */
static int dram_refresh_init(void)
{
	/* Initialize variable */
	set_dram_refresh = 0;
	return 0;
}

/**
 * dram_refresh_exit - Exit DRAM refresh operation module
 */
static void dram_refresh_exit(void)
{
	/* Cleanup work */
}

/* Define PM operation structure */
struct pm_ops dram_refresh_ops = {
	.name = "dram_refresh",
	.attr = &class_attr_set_dram_refresh,
	.init = dram_refresh_init,
	.exit = dram_refresh_exit,
};