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

#include <sunxi-log.h>
#include <linux/ioport.h>
#include <mali_kbase.h>
#include <mali_kbase_defs.h>
#include <mali_kbase_config.h>
#include "mali_kbase_config_platform.h"

#include "sunxi_platform.h"
#include <linux/clk.h>
#include <linux/reset.h>
#include <linux/clk-provider.h>
#include <linux/delay.h>

#include <linux/pm_opp.h>
#include <linux/pm_runtime.h>
#include <backend/gpu/mali_kbase_devfreq.h>
#include <mali_kbase_hwaccess_backend.h>

#if defined(CONFIG_ARCH_SUN55IW7) || defined(CONFIG_ARCH_SUN60IW3)
#define SMC_REG_BASE 0x0a000000
#else
#error "Need configure SMC for GPU"
#endif
#define SMC_GPU_DRM_REG (SMC_REG_BASE + 0x54)

#define GPU_RESET_CONTROL_CLK_NAME "rst_bus_gpu"

struct sunxi_private_data *sunxi_data;

static inline void ioremap_regs(void)
{
	struct reg *p_drm;

	p_drm = &sunxi_data->regs.drm;
	p_drm->phys = SMC_GPU_DRM_REG;
	p_drm->ioaddr = ioremap(p_drm->phys, 4);
}

static inline void iounmap_regs(void)
{
	iounmap(sunxi_data->regs.drm.ioaddr);
}

static struct clk *sunxi_get_parent_clk(struct kbase_device *kbdev, unsigned int freq)
{
	int i = 0;

	for (i = 0; i < SUNXI_MAX_GPU_PARENT_CLOCK; i++) {
		unsigned int rate = 0;
		if (!sunxi_data->gpu_parent_clk[i])
			continue;

		rate = clk_get_rate(sunxi_data->gpu_parent_clk[i]);
		if (freq == rate) {
			//dev_info(kbdev->dev, "get a parent clk:%u for freq:%u\n", rate, freq);
			return sunxi_data->gpu_parent_clk[i];
		}
	}

	dev_err(kbdev->dev, "Can't find a appropriate parent clk for freq:%u \n", freq);
	return NULL;
}

static int sunxi_clk_set_rate(struct kbase_device *kbdev, unsigned int freq)
{
	if (sunxi_data->parent_clk_mode == SINGLE_PARENT_CLK_MODE) {
		if (!sunxi_data->gpu_clk) {
			dev_err(kbdev->dev, "clk gpu=%p\n", sunxi_data->gpu_clk);
			return -1;
		}
		clk_set_rate(sunxi_data->gpu_clk, freq);
	} else {
		//Step 1, get a appropriate parent clk
		sunxi_data->gpu_current_parent_clk = sunxi_get_parent_clk(kbdev, freq);
		if (!sunxi_data->gpu_current_parent_clk) {
			dev_err(kbdev->dev, "set rate for %u failed\n", freq);
			return -1;
		}

		//Step 2, set the founded parent clk to gpu clk
		clk_set_parent(sunxi_data->gpu_clk, sunxi_data->gpu_current_parent_clk);
	}

	sunxi_data->current_freq = freq;

	return 0;
}

static int sunxi_set_volt(struct kbase_device *kbdev, unsigned int u_volt)
{
#ifdef CONFIG_REGULATOR
	int ret = 0;
#endif

	if (u_volt == sunxi_data->current_u_volt)
		return 0;

#ifdef CONFIG_REGULATOR
	if (sunxi_data->independent_power && kbdev->regulators[0]) {
		ret = regulator_set_voltage(kbdev->regulators[0], u_volt, u_volt);
		if (ret) {
			dev_err(kbdev->dev, "sunxi init set gpu voltage err.\n");
			return ret;
		}

		dev_dbg(kbdev->dev, "get voltage:%u after set volt:%u\n",
			regulator_get_voltage(kbdev->regulators[0]), u_volt);
	}
#endif

	sunxi_data->current_u_volt = u_volt;
#ifdef CONFIG_MALI_DEVFREQ
	kbdev->current_voltages[0] = u_volt;
#endif

	return 0;
}

#ifdef CONFIG_MALI_DEVFREQ
int sunxi_chang_freq_safe(struct kbase_device *kbdev, unsigned long freq, unsigned long u_volt)
{
	int ret = 0;

	if (sunxi_data->current_freq < freq) { // increase frequency
		// increase voltage first when up frequency
		ret = sunxi_set_volt(kbdev, u_volt);
		if (ret < 0)
			return ret;

		ret = sunxi_clk_set_rate(kbdev, freq);
		if (ret < 0)
			return ret;
	} else { //decrease frequency
		ret = sunxi_clk_set_rate(kbdev, freq);
		if (ret < 0)
			return ret;

		ret = sunxi_set_volt(kbdev, u_volt);
		if (ret < 0)
			return ret;
	}

	/* sync freq info to dvfs when change freq by sysfs file */
	if (kbdev->devfreq)
		kbdev->current_nominal_freq = sunxi_data->current_freq;

	return ret;
}

int sunxi_dvfs_target(struct kbase_device *kbdev, unsigned long *freq, unsigned long u_volt)
{
	mutex_lock(&sunxi_data->sunxi_lock);

	if (!sunxi_data->dvfs_ctrl) {
		*freq = kbdev->current_nominal_freq;
		mutex_unlock(&sunxi_data->sunxi_lock);
		return 0;
	}

	sunxi_chang_freq_safe(kbdev, *freq, u_volt);
	mutex_unlock(&sunxi_data->sunxi_lock);

	return 0;
}
#endif

static int parse_dts_and_fex(struct kbase_device *kbdev, struct sunxi_private_data *sunxi_data)
{
#ifdef CONFIG_OF
	u32 val;
	int err;
	int i;

	err = of_property_read_u32(kbdev->dev->of_node, "gpu_idle", &val);
	if (!err)
		sunxi_data->idle_ctrl = val ? true : false;

	err = of_property_read_u32(kbdev->dev->of_node, "parent_clk_mode", &val);
	if (!err)
		sunxi_data->parent_clk_mode = val;
	else
		sunxi_data->parent_clk_mode = SINGLE_PARENT_CLK_MODE;

	//!NOTE, independent_power was previously parsed by power_control_init() in mali_kbase_core_linux.c
	//So we don't need to parse it again in sunxi, just accept it.
	sunxi_data->independent_power = kbdev->independent_power;
#ifdef CONFIG_REGULATOR
	//gpu-supply is not set in board.dts, it's power can't be independent!
	//!NOTE, regulators[0] was previously parsed by power_control_init() in mali_kbase_core_linux.c
	//So we don't need to parse it again in sunxi, just accept it.
	if (IS_ERR_OR_NULL(kbdev->regulators[0])) {
		sunxi_data->independent_power = 0;
	}
#endif

	err = of_property_read_u32(kbdev->dev->of_node, "dvfs_status", &val);
	if (!err)
		sunxi_data->dvfs_ctrl = val ? true : false;

	// get gpu clk.
	// NOTE! gpu clk was previously parsed by power_control_init() in mali_kbase_core_linux.c
	// So, we don't need to parse it again in sunxi, just accept it.
	sunxi_data->gpu_clk = kbdev->clocks[0];

	// get all of gpu's parent clk
	for (i = 0; i < SUNXI_MAX_GPU_PARENT_CLOCK; i++) {
		int clk_index = i + 2; // idx 2 is pll_gpu

		sunxi_data->gpu_parent_clk[i] = of_clk_get(kbdev->dev->of_node,
							   clk_index);
		if (IS_ERR(sunxi_data->gpu_parent_clk[i])) {
			sunxi_data->gpu_parent_clk[i] = NULL;
			dev_info(kbdev->dev, "failed to get clock:%d\n", i);
			break;
		}
	}

	sunxi_data->reset = devm_reset_control_get(kbdev->dev, GPU_RESET_CONTROL_CLK_NAME);
	if (IS_ERR_OR_NULL(sunxi_data->reset)) {
		dev_info(kbdev->dev, "sunxi init gpu Failed to get rst_bus_gpu reset ctrl\n");
		return -1;
	}

#endif /* CONFIG_OF */
	return 0;
}

#if defined(CONFIG_PM_OPP)
static int get_max_freq_volt_from_opp(struct kbase_device *kbdev, unsigned long *freq,
									  unsigned long *u_volt)
{
	struct dev_pm_opp *opp;

	if (!kbdev || !freq || !u_volt) {
		dev_err(kbdev->dev, "failed: dev=%p, freq=%p, volt=%p\n", kbdev, freq, u_volt);
		return -1;
	}

	*freq = ULONG_MAX;
	opp = dev_pm_opp_find_freq_floor(kbdev->dev, freq);
	if (IS_ERR_OR_NULL(opp)) {
		dev_err(kbdev->dev, "sunxi init gpu Failed to get opp (%ld)\n", PTR_ERR(opp));
		return -1;
	}

	*u_volt = dev_pm_opp_get_voltage(opp);

	/* dev_pm_opp_find_freq_floor will call dev_pm_opp_get(),
	* which increment the reference count of OPP.
	* So, The callers are required to call dev_pm_opp_put()
	* for the returned OPP after use.
	*/
	dev_pm_opp_put(opp);


	return 0;
}
#endif

static int sunxi_clk_init(struct kbase_device *kbdev)
{
	/* gpu_parent_clk[0] keep highest rate all the time, because:
	   (1)In single_parent_clk mode, Clock frequency division is performed only at the GPU CLK,
	      So gpu_parent_clk[0] is just needed to keep the highest frequency unchanged.
	   (2)In multi_paren_clk mode, gpu_parent_clk[0] is the highest frequency point.
	*/
	if (!sunxi_data->gpu_parent_clk[0]) {
		dev_err(kbdev->dev, "parent clk err!\n");
		return -1;
	}

	clk_set_rate(sunxi_data->gpu_parent_clk[0], sunxi_data->default_clk_rate);

	if (sunxi_data->parent_clk_mode == SINGLE_PARENT_CLK_MODE) {
		clk_set_parent(sunxi_data->gpu_clk, sunxi_data->gpu_parent_clk[0]);
		sunxi_data->gpu_current_parent_clk = sunxi_data->gpu_parent_clk[0];

	} else if (sunxi_data->parent_clk_mode == MULTI_PARENT_CLK_MODE) {
		if (sunxi_clk_set_rate(kbdev, sunxi_data->default_clk_rate) < 0)
			return -1;

	} else {
		dev_err(kbdev->dev, "Unknown parent clk mode:%u\n", sunxi_data->parent_clk_mode);
		return -1;
	}

	clk_prepare_enable(sunxi_data->gpu_clk);
	reset_control_deassert(sunxi_data->reset);

	return 0;
}

static void sunxi_clk_term(struct kbase_device *kbdev)
{
	reset_control_deassert(sunxi_data->reset);
	clk_disable_unprepare(sunxi_data->gpu_clk);
}

extern struct attribute_group sunxi_gpu_attribute_group;
static int sunxi_platform_init(struct kbase_device *kbdev)
{
	int ret = 0;
	unsigned long freq = 0;
	unsigned long u_volt = 0;

	// alloc private data of sunxi system
	sunxi_data = (struct sunxi_private_data *)kzalloc(sizeof(struct sunxi_private_data), GFP_KERNEL);
	if (IS_ERR_OR_NULL(sunxi_data)) {
		dev_err(kbdev->dev, "sunxi init gpu Failed to malloc memory.\n");
		return -ENOMEM;
	}

	// parse dts
	if (parse_dts_and_fex(kbdev, sunxi_data) < 0) {
		dev_err(kbdev->dev, "Failed to parse device tree\n");
		kfree(sunxi_data);
		sunxi_data = NULL;
		return -EINVAL;
	}

#if defined(CONFIG_PM_OPP)
	if (get_max_freq_volt_from_opp(kbdev, &freq, &u_volt) < 0) {
		dev_err(kbdev->dev, "Failed to max freq-volt from opp,"
				"check opp in dts!!!\n");
		return -1;
	}
	sunxi_data->default_clk_rate   = freq;
	sunxi_data->default_volt_value = u_volt;
#endif

	//check default clk_rate and volt_value
	//before we init clk and volt, we must check default clk_rate and volt_value,
	//because we'll use default clk_rate and volt_value as initial clk_rate and volt_value
	if (!sunxi_data->default_clk_rate) {
		dev_err(kbdev->dev, "No default clk rate, check dts!\n");
		return -1;
	}

	if (sunxi_data->independent_power && (!sunxi_data->default_volt_value)) {
		dev_err(kbdev->dev, "No default volt value, check dts!\n");
		return -1;
	}

	//must set voltage before setting clk during module init
#ifdef CONFIG_REGULATOR
	ret = sunxi_set_volt(kbdev, sunxi_data->default_volt_value);
	if (ret) {
		dev_err(kbdev->dev, "Failed to set volat\n");
		return ret;
	}
#endif

	ret = sunxi_clk_init(kbdev);
	if (ret) {
		dev_err(kbdev->dev, "Failed to initialize clock\n");
		return ret;
	}

	ioremap_regs();
	mutex_init(&sunxi_data->sunxi_lock);

	if (sysfs_create_group(&kbdev->dev->kobj, &sunxi_gpu_attribute_group)) {
		dev_err(kbdev->dev, "sunxi sysfs group creation failed!\n");
	}

	sunxi_data->kbdev = kbdev;

	dev_info(kbdev->dev, "[%ldmv-%ldMHz] inde_power:%d idle:%d dvfs:%d\n",
		u_volt/1000, freq/1000/1000,
		sunxi_data->independent_power, sunxi_data->idle_ctrl, sunxi_data->dvfs_ctrl);

	return 0;
}

static void sunxi_platform_term(struct kbase_device *kbdev)
{
	sysfs_remove_group(&kbdev->dev->kobj, &sunxi_gpu_attribute_group);
	iounmap_regs();

	sunxi_clk_term(kbdev);

	mutex_destroy(&sunxi_data->sunxi_lock);
	kfree(sunxi_data);

	sunxi_data = NULL;
}

struct kbase_platform_funcs_conf sunxi_platform_conf = {
	.platform_init_func = sunxi_platform_init,
	.platform_term_func = sunxi_platform_term,
	.platform_late_init_func = NULL,
	.platform_late_term_func = NULL,
};

static int sunxi_protected_mode_enable(struct protected_mode_device *pdev)
{
	u32 val;
	val = readl(sunxi_data->regs.drm.ioaddr);
	val |= 1;
	writel(val, sunxi_data->regs.drm.ioaddr);

	return 0;
}

static int sunxi_protected_mode_disable(struct protected_mode_device *pdev)
{
	u32 val;
	val = readl(sunxi_data->regs.drm.ioaddr);
	val &= ~1;
	writel(val, sunxi_data->regs.drm.ioaddr);

	return 0;
}

struct protected_mode_ops sunxi_protected_ops = {
	.protected_mode_enable = sunxi_protected_mode_enable,
	.protected_mode_disable = sunxi_protected_mode_disable
};

static void enable_gpu_power_control(struct kbase_device *kbdev)
{
#if defined(CONFIG_REGULATOR)
	int i;

/*
 * If GPU use independent_power, user need to care regulators
 */
	if (sunxi_data->independent_power) {
		for (i = 0; i < kbdev->nr_regulators; i++) {
			if (WARN_ON(kbdev->regulators[i] == NULL))
				;
			else if (kbdev->regulators[i])
				WARN_ON(regulator_enable(kbdev->regulators[i]));
		}
	}
#endif

	/* After waking up from pm_callback_suspend(system level suspend), the GPU
	 * hardware defaults to selecting pll-gpu(i.e parent_clk[0]) as the parent clock. The software
	 * needs to do corresponding synchronization configuration, otherwise gpu
	 * cannot be awakened.
	 */
	if (sunxi_data->is_system_resume) {
		sunxi_clk_init(kbdev);

		if (kbdev->devfreq)
			kbase_devfreq_force_freq(kbdev, sunxi_data->default_clk_rate);

		sunxi_data->is_system_resume = false;
	} else {
		clk_prepare_enable(sunxi_data->gpu_clk);
		reset_control_deassert(sunxi_data->reset);
	}
}

static void disable_gpu_power_control(struct kbase_device *kbdev)
{
#if defined(CONFIG_REGULATOR)
	int i;
#endif

	sunxi_clk_term(kbdev);
/*
 * If GPU use independent_power, user need to care regulators
 */
#if defined(CONFIG_REGULATOR)
	if (sunxi_data->independent_power) {
		for (i = 0; i < kbdev->nr_regulators; i++) {
			if (WARN_ON(kbdev->regulators[i] == NULL))
				;
			else if (kbdev->regulators[i])
				WARN_ON(regulator_disable(kbdev->regulators[i]));
		}
	}
#endif
}

static int sunxi_pm_callback_power_on(struct kbase_device *kbdev)
{
	int ret = 1; /* Assume GPU has been powered off */

#ifdef KBASE_PM_RUNTIME
	int error;

	dev_dbg(kbdev->dev, "%s %pK\n", __func__, (void *)kbdev->dev->pm_domain);

	error = pm_runtime_get_sync(kbdev->dev);
	if (error == 1) {
		/*
		 * Let core know that the chip has not been
		 * powered off, so we can save on re-initialization.
		 */
		ret = 0;
	}
	dev_dbg(kbdev->dev, "pm_runtime_get_sync returned %d\n", error);
#else
	dev_dbg(kbdev->dev, "%s %pK\n", __func__, (void *)kbdev->dev->pm_domain);
	enable_gpu_power_control(kbdev);
#endif /* KBASE_PM_RUNTIME */

	return ret;
}

static void sunxi_pm_callback_power_off(struct kbase_device *kbdev)
{
#ifdef KBASE_PM_RUNTIME

	dev_dbg(kbdev->dev, "%s\n", __func__);

	pm_runtime_mark_last_busy(kbdev->dev);
	pm_runtime_put_autosuspend(kbdev->dev);
#else
	dev_dbg(kbdev->dev, "%s\n", __func__);
	/* Power down the GPU immediately as runtime PM is disabled */
	disable_gpu_power_control(kbdev);
#endif
}

#ifdef KBASE_PM_RUNTIME
static int kbase_device_runtime_init(struct kbase_device *kbdev)
{
	int ret = 0;

	dev_dbg(kbdev->dev, "%s\n", __func__);

	pm_runtime_set_autosuspend_delay(kbdev->dev, AUTO_SUSPEND_DELAY);
	pm_runtime_use_autosuspend(kbdev->dev);

	pm_runtime_set_active(kbdev->dev);
	pm_runtime_enable(kbdev->dev);

	if (!pm_runtime_enabled(kbdev->dev)) {
		dev_warn(kbdev->dev, "pm_runtime not enabled");
		ret = -EINVAL;
	}

	return ret;
}

static void kbase_device_runtime_term(struct kbase_device *kbdev)
{
	dev_dbg(kbdev->dev, "%s\n", __func__);

	pm_runtime_disable(kbdev->dev);
}
#endif /* KBASE_PM_RUNTIME */

static int pm_callback_runtime_on(struct kbase_device *kbdev)
{
	dev_dbg(kbdev->dev, "%s\n", __func__);

	enable_gpu_power_control(kbdev);
	return 0;
}

static void pm_callback_runtime_off(struct kbase_device *kbdev)
{
	dev_dbg(kbdev->dev, "%s\n", __func__);

	disable_gpu_power_control(kbdev);
}

static void pm_callback_resume(struct kbase_device *kbdev)
{
	int ret;

	dev_dbg(kbdev->dev, "%s\n", __func__);

	sunxi_data->is_system_resume = true;
	ret = pm_callback_runtime_on(kbdev);

	WARN_ON(ret);
}

static void pm_callback_suspend(struct kbase_device *kbdev)
{
	dev_dbg(kbdev->dev, "%s\n", __func__);
	pm_callback_runtime_off(kbdev);
}

struct kbase_pm_callback_conf sunxi_pm_callbacks = {
	.power_on_callback = sunxi_pm_callback_power_on,
	.power_off_callback = sunxi_pm_callback_power_off,
	.power_suspend_callback = pm_callback_suspend,
	.power_resume_callback = pm_callback_resume,
#ifdef KBASE_PM_RUNTIME
	.power_runtime_init_callback = kbase_device_runtime_init,
	.power_runtime_term_callback = kbase_device_runtime_term,
	.power_runtime_on_callback = pm_callback_runtime_on,
	.power_runtime_off_callback = pm_callback_runtime_off,
#else				/* KBASE_PM_RUNTIME */
	.power_runtime_init_callback = NULL,
	.power_runtime_term_callback = NULL,
	.power_runtime_on_callback = NULL,
	.power_runtime_off_callback = NULL,
#endif				/* KBASE_PM_RUNTIME */
};
