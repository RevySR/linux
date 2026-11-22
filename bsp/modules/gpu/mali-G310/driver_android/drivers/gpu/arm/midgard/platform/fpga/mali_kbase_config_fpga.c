// SPDX-License-Identifier: GPL-2.0-or-later
/*
 * Copyright (C) 2024 Allwinner Technology Limited. All rights reserved.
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
 */

#include <linux/ioport.h>
#include <mali_kbase.h>
#include <mali_kbase_defs.h>
#include <mali_kbase_config.h>
#include "mali_kbase_config_platform.h"

#include "platform.h"
#include <linux/clk.h>
#include <linux/reset.h>
#include <linux/clk-provider.h>
#include <linux/delay.h>

#include <linux/pm_opp.h>
#include <linux/pm_runtime.h>
#include <mali_kbase_hwaccess_backend.h>

/*Config for GPU CLOCK Registers*/
#if defined(CONFIG_ARCH_SUN60IW3)
#define CCMU_REG_BASE          0x02002000
#define PLL_GPU_OFFSET         0x00e0
#define GPU_OFFSET             0x0b20
#define GPU_GATE_RESET_OFFSET  0x0b24

#define CLK_PLL_GPU_REG_VALUE    0xa0104600
#define CLK_GPU_REG_VALUE        0x10000000
#define CLK_GPU_GATE_RESET_VALUE 0x00010001

#elif defined(CONFIG_ARCH_SUN55IW7)
#define CCMU_REG_BASE          0x03008000
#define PLL_GPU_OFFSET         0x00e0
#define GPU_OFFSET             0x0b20
#define GPU_GATE_RESET_OFFSET  0x0b24

#define CLK_PLL_GPU_REG_VALUE    0xc8103500
#define CLK_GPU_REG_VALUE        0x80000000
#define CLK_GPU_GATE_RESET_VALUE 0x00010001

#else
#error "Need configure clock for GPU"
#endif

#define CLK_PLL_GPU_REG        (CCMU_REG_BASE + PLL_GPU_OFFSET)
#define CLK_GPU_REG            (CCMU_REG_BASE + GPU_OFFSET)
#define CLK_GPU_GATE_RESET_REG (CCMU_REG_BASE + GPU_GATE_RESET_OFFSET)

/*Config for SMC DRM GPU Registers*/
#if defined(CONFIG_ARCH_SUN55IW7) || defined(CONFIG_ARCH_SUN60IW3)
#define SMC_REG_BASE    0x0a000000
#define SMC_GPU_OFFSET  0x54

#else
#error "Need configure SMC for GPU"
#endif

#define SMC_GPU_DRM_REG (SMC_REG_BASE + SMC_GPU_OFFSET)

static struct fpga_data *fpga_data;

static inline void ioremap_regs(void)
{
	struct reg *reg;

	reg = &fpga_data->regs.clk_pll_gpu;
	reg->phys = CLK_PLL_GPU_REG;
	reg->ioaddr = ioremap(reg->phys, 4);

	reg = &fpga_data->regs.clk_gpu;
	reg->phys = CLK_GPU_REG;
	reg->ioaddr = ioremap(reg->phys, 4);

	reg = &fpga_data->regs.clk_gpu_gate_reset;
	reg->phys = CLK_GPU_GATE_RESET_REG;
	reg->ioaddr = ioremap(reg->phys, 4);

	reg = &fpga_data->regs.drm;
	reg->phys = SMC_GPU_DRM_REG;
	reg->ioaddr = ioremap(reg->phys, 4);


}

static inline void iounmap_regs(void)
{
	iounmap(fpga_data->regs.clk_pll_gpu.ioaddr);
	iounmap(fpga_data->regs.clk_gpu.ioaddr);
	iounmap(fpga_data->regs.clk_gpu_gate_reset.ioaddr);
	iounmap(fpga_data->regs.drm.ioaddr);
}

int fpga_platform_init(struct kbase_device *kbdev)
{
	fpga_data = (struct fpga_data *)kzalloc(sizeof(struct fpga_data), GFP_KERNEL);
	if (IS_ERR_OR_NULL(fpga_data)) {
		dev_err(kbdev->dev, "fpga init gpu Failed to malloc memory.\n");
		return -ENOMEM;
	}

	ioremap_regs();

	return 0;
}

void fpga_platform_term(struct kbase_device *kbdev)
{
	iounmap_regs();

	kfree(fpga_data);
	fpga_data = NULL;
}

struct kbase_platform_funcs_conf fpga_platform_conf = {
	.platform_init_func = fpga_platform_init,
	.platform_term_func = fpga_platform_term,
	.platform_late_init_func = NULL,
	.platform_late_term_func = NULL,
};

static int fpga_protected_mode_enable(struct protected_mode_device *pdev)
{
	u32 val;
	val = readl(fpga_data->regs.drm.ioaddr);
	val |= 1;
	writel(val, fpga_data->regs.drm.ioaddr);

	return 0;
}

static int fpga_protected_mode_disable(struct protected_mode_device *pdev)
{
	u32 val;
	val = readl(fpga_data->regs.drm.ioaddr);
	val &= ~1;
	writel(val, fpga_data->regs.drm.ioaddr);

	return 0;
}

struct protected_mode_ops fpga_protected_ops = {
	.protected_mode_enable = fpga_protected_mode_enable,
	.protected_mode_disable = fpga_protected_mode_disable
};

static void enable_gpu_clock(void)
{
	writel(CLK_PLL_GPU_REG_VALUE,    fpga_data->regs.clk_pll_gpu.ioaddr);
	writel(CLK_GPU_REG_VALUE,        fpga_data->regs.clk_gpu.ioaddr);
	writel(CLK_GPU_GATE_RESET_VALUE, fpga_data->regs.clk_gpu_gate_reset.ioaddr);
}

static void disable_gpu_clock(void)
{
	writel(0, fpga_data->regs.clk_pll_gpu.ioaddr);
	writel(0, fpga_data->regs.clk_gpu.ioaddr);
	writel(0, fpga_data->regs.clk_gpu_gate_reset.ioaddr);
}

static int fpga_pm_callback_power_on(struct kbase_device *kbdev)
{
	enable_gpu_clock();

	return 0;
}

static void fpga_pm_callback_power_off(struct kbase_device *kbdev)
{
	disable_gpu_clock();
}

static void pm_callback_resume(struct kbase_device *kbdev)
{
	enable_gpu_clock();
}

static void pm_callback_suspend(struct kbase_device *kbdev)
{
	disable_gpu_clock();
}

struct kbase_pm_callback_conf fpga_pm_callbacks = {
	.power_on_callback = fpga_pm_callback_power_on,
	.power_off_callback = fpga_pm_callback_power_off,
	.power_suspend_callback = pm_callback_suspend,
	.power_resume_callback = pm_callback_resume,
};

#ifdef CONFIG_MALI_DEVFREQ
int sunxi_dvfs_target(struct kbase_device *kbdev, unsigned long *freq, unsigned long u_volt)
{
	dev_err(kbdev->dev, "freq=%lu, volt=%lu\n", *freq, u_volt);
	return 0;
}
#endif

