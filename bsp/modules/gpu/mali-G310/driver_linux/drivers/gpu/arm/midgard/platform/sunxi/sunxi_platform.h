// SPDX-License-Identifier: GPL-2.0-or-later
/*
 * Copyright (C) 2019 Allwinner Technology Limited. All rights reserved.
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * Author: Albert Yu <yuxyun@allwinnertech.com>
 */

#ifndef _PLATFORM_H_
#define _PLATFORM_H_

#define SUNXI_MAX_GPU_PARENT_CLOCK (6)

enum parent_clk_mode {
	SINGLE_PARENT_CLK_MODE = 0,

	//Use parent clk rate as gpu clk rate,
	//don't perform any division in gpu clk
	MULTI_PARENT_CLK_MODE,
};

struct reg {
	unsigned long phys;
	void __iomem *ioaddr;
};

struct sunxi_regs {
	struct reg drm;
};

struct sunxi_private_data {
	struct kbase_device *kbdev;

	struct sunxi_regs regs;

	//general controls
	bool idle_ctrl;
	bool dvfs_ctrl;
	bool independent_power;

	//default clk-volt and it is also max clk-volt
	unsigned int default_clk_rate;
	unsigned int default_volt_value;

	unsigned int parent_clk_mode;
	struct clk *gpu_clk;
	//all of gpu parent clks
	//The order must be from smallest to largest in rate
	struct clk *gpu_parent_clk[SUNXI_MAX_GPU_PARENT_CLOCK];
	struct clk *gpu_current_parent_clk;

	struct reset_control *reset;

	//ccu register's value could be reset after system resume
	bool is_system_resume;

	struct mutex sunxi_lock;
	unsigned long current_freq;
	unsigned long current_u_volt;

	struct kbasep_pm_metrics sunxi_last;
};

#endif /* _PLATFORM_H_ */
