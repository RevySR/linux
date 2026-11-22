/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 *
 * Copyright (c) 2025 Allwinner.
 * 2025-10-10 Written by zhangyuanjing (zhangyuanjing@allwinnertech.com).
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
#include <sunxi-log.h>

#include "../pm_msgbox.h"

#include "pm_ops.h"

/* External declarations for operation modules */
#if IS_ENABLED(CONFIG_AW_STANDBY_PM_MSGBOX_DRAM_REFRESH_OPS)
extern struct pm_ops dram_refresh_ops;
#endif

#if IS_ENABLED(CONFIG_AW_STANDBY_PM_MSGBOX_SRAM_SUSPEND_OPS)
extern struct pm_ops sram_suspend_ops;
#endif

#if IS_ENABLED(CONFIG_AW_STANDBY_PM_MSGBOX_SUPER_STANDBY_OPS)
extern struct pm_ops super_standby_ops;
#endif

#if IS_ENABLED(CONFIG_AW_STANDBY_PM_MSGBOX_AOV_TIMER_OPS)
extern struct pm_ops wuptimer_ms_ops;
#endif

#if IS_ENABLED(CONFIG_AW_STANDBY_PM_MSGBOX_STANDBY_DEBUG_OPS)
extern struct pm_ops standby_debug_ops;
#endif

/* Operation module array */
static struct pm_ops *pm_ops_list[] = {
#if IS_ENABLED(CONFIG_AW_STANDBY_PM_MSGBOX_DRAM_REFRESH_OPS)
	&dram_refresh_ops,
#endif
#if IS_ENABLED(CONFIG_AW_STANDBY_PM_MSGBOX_SRAM_SUSPEND_OPS)
	&sram_suspend_ops,
#endif
#if IS_ENABLED(CONFIG_AW_STANDBY_PM_MSGBOX_SUPER_STANDBY_OPS)
	&super_standby_ops,
#endif
#if IS_ENABLED(CONFIG_AW_STANDBY_PM_MSGBOX_AOV_TIMER_OPS)
	&wuptimer_ms_ops,
#endif
#if IS_ENABLED(CONFIG_AW_STANDBY_PM_MSGBOX_STANDBY_DEBUG_OPS)
	&standby_debug_ops,
#endif
	NULL,
};

/**
 * pm_ops_register_all - Register all PM operation modules
 *
 * @return: 0 on success, error code on failure
 */
int pm_ops_register_all(void)
{
	int ret = 0;
	int i = 0;

	for (i = 0; pm_ops_list[i] != NULL; i++) {
		struct pm_ops *ops = pm_ops_list[i];

		/* Call module initialization function */
		if (ops->init) {
			ret = ops->init();
			if (ret) {
				sunxi_err(NULL, "Failed to init %s ops: %d\n", ops->name, ret);
				goto err_unregister;
			}
		}

		/* Register sysfs attribute */
		if (ops->attr) {
			ret = class_create_file(&pm_msgbox_class, ops->attr);
			if (ret) {
				sunxi_err(NULL, "Failed to create sysfs file for %s: %d\n", ops->name, ret);
				if (ops->exit) {
					ops->exit();
				}
				goto err_unregister;
			}
		}

		sunxi_info(NULL, "Registered %s ops\n", ops->name);
	}

	return 0;

err_unregister:
	/* Unregister registered modules */
	for (i--; i >= 0; i--) {
		struct pm_ops *ops = pm_ops_list[i];

		if (ops->attr) {
			class_remove_file(&pm_msgbox_class, ops->attr);
		}

		if (ops->exit) {
			ops->exit();
		}
	}

	return ret;
}
EXPORT_SYMBOL(pm_ops_register_all);

/**
 * pm_ops_unregister_all - Unregister all PM operation modules
 */
void pm_ops_unregister_all(void)
{
	int i = 0;

	for (i = 0; pm_ops_list[i] != NULL; i++) {
		struct pm_ops *ops = pm_ops_list[i];

		if (ops->attr) {
			class_remove_file(&pm_msgbox_class, ops->attr);
		}

		if (ops->exit) {
			ops->exit();
		}

		sunxi_info(NULL, "Unregistered %s ops\n", ops->name);
	}
}
EXPORT_SYMBOL(pm_ops_unregister_all);
