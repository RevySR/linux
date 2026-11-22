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

extern struct sunxi_private_data *sunxi_data;

void kbase_pm_get_dvfs_metrics(struct kbase_device *kbdev,
			       struct kbasep_pm_metrics *last,
			       struct kbasep_pm_metrics *diff);
int sunxi_chang_freq_safe(struct kbase_device *kbdev, unsigned long *freq, unsigned long u_volt);
#if !defined(CONFIG_ARCH_SUN55IW7) && !defined(CONFIG_ARCH_SUN60IW3)
/**
 * sunxi_kbase_reg_read - Read GPU internal register
 */
u32 sunxi_kbase_reg_read(struct kbase_device *kbdev, u32 offset)
{
	u32 val;
	u32 align_offset = offset / 4;
	u32 shift = offset % 4;

	val = readl(kbdev->reg + (align_offset * 4));
	val = val >> ((3 - shift) * 8);
	val = val & 0xff;

	return val;
}
#endif

/**
 * sunxi_gpu_read_voltage_info - Read and format voltage information
 */

ssize_t sunxi_gpu_read_voltage_info(char *buf, size_t max_size, ssize_t total)
{
#ifdef CONFIG_REGULATOR
	struct kbase_device *kbdev = sunxi_data->kbdev;

	if (!IS_ERR_OR_NULL(kbdev->regulators[0])) {
		int vol = regulator_get_voltage(kbdev->regulators[0]);
		total += scnprintf(buf + total, max_size - total, "voltage:%dmV;\n", vol / 1000);
	}
#endif/* CONFIG_REGULATOR */
	return total;
}

/**
 * sunxi_gpu_read_basic_info - Read and format basic GPU information
 */
ssize_t sunxi_gpu_read_basic_info(char *buf, size_t max_size, ssize_t total)
{
	struct kbasep_pm_metrics diff;
	struct kbase_device *kbdev = sunxi_data->kbdev;

	kbase_pm_get_dvfs_metrics(kbdev, &sunxi_data->sunxi_last, &diff);

	total += scnprintf(buf + total, max_size - total, "idle:%s;\n",
			sunxi_data->idle_ctrl ? "on" : "off");
	total += scnprintf(buf + total, max_size - total, "dvfs:%s;\n",
			sunxi_data->dvfs_ctrl ? "on" : "off");
	total += scnprintf(buf + total, max_size - total, "independent_power:%s;\n",
			sunxi_data->independent_power ? "yes" : "no");
	total += scnprintf(buf + total, max_size - total, "Frequency:%luMHz;\n",
			sunxi_data->current_freq / 1000 / 1000);
	total += scnprintf(buf + total, max_size - total, "Utilisation from last show:%u%%;\n",
		diff.time_busy * 100 / (diff.time_busy + diff.time_idle));

	return total;
}

/**
 * sunxi_gpu_read_register_info - Read and format GPU register information
 */
ssize_t sunxi_gpu_read_register_info(char *buf, size_t max_size, ssize_t total)
{
#if !defined(CONFIG_ARCH_SUN55IW7) && !defined(CONFIG_ARCH_SUN60IW3)
	int i;
	struct kbase_device *kbdev = sunxi_data->kbdev;


	total += scnprintf(buf + total, max_size - total, "\nRegister state: \n");
	total += scnprintf(buf + total, max_size - total, "GPU_IRQ_RAWSTAT=0x%08x"
		"	GPU_STATUS=0x%08x\n",
		sunxi_kbase_reg_read(kbdev, GPU_CONTROL_ENUM(GPU_IRQ_RAWSTAT)),
		sunxi_kbase_reg_read(kbdev, GPU_CONTROL_ENUM(GPU_STATUS)));
	total += scnprintf(buf + total, max_size - total, "JOB_IRQ_RAWSTAT=0x%08x"
		"	JOB_IRQ_JS_STATE=0x%08x\n",
		sunxi_kbase_reg_read(kbdev, JOB_CONTROL_ENUM(JOB_IRQ_RAWSTAT)),
		sunxi_kbase_reg_read(kbdev, JOB_CONTROL_ENUM(JOB_IRQ_JS_STATE)));

	for (i = 0; i < 3; i++) {
		total += scnprintf(buf + total, max_size - total, "JS%d_STATUS=0x%08x"
				"	JS%d_HEAD_LO=0x%08x\n",
				i, sunxi_kbase_reg_read(kbdev, JOB_SLOT_OFFSET(i, STATUS)),
				i, sunxi_kbase_reg_read(kbdev, JOB_SLOT_OFFSET(i, HEAD)));
	}

	total += scnprintf(buf + total, max_size - total, "MMU_IRQ_RAWSTAT=0x%08x"
		"	GPU_FAULTSTATUS=0x%08x\n",
		sunxi_kbase_reg_read(kbdev, MMU_CONTROL_ENUM(IRQ_RAWSTAT)),
		sunxi_kbase_reg_read(kbdev, GPU_CONTROL_ENUM(GPU_FAULTSTATUS)));
	total += scnprintf(buf + total, max_size - total, "GPU_IRQ_MASK=0x%08x"
		"	JOB_IRQ_MASK=0x%08x	MMU_IRQ_MASK=0x%08x\n",
		sunxi_kbase_reg_read(kbdev, GPU_CONTROL_ENUM(GPU_IRQ_MASK)),
		sunxi_kbase_reg_read(kbdev, JOB_CONTROL_ENUM(JOB_IRQ_MASK)),
		sunxi_kbase_reg_read(kbdev, MMU_CONTROL_ENUM(IRQ_MASK)));
	total += scnprintf(buf + total, max_size - total, "PWR_OVERRIDE0=0x%08x"
		"	PWR_OVERRIDE1=0x%08x\n",
		sunxi_kbase_reg_read(kbdev, GPU_CONTROL_ENUM(PWR_OVERRIDE0)),
		sunxi_kbase_reg_read(kbdev, GPU_CONTROL_ENUM(PWR_OVERRIDE1)));
	total += scnprintf(buf + total, max_size - total, "SHADER_CONFIG=0x%08x"
		"	L2_MMU_CONFIG=0x%08x\n",
		sunxi_kbase_reg_read(kbdev, GPU_CONTROL_ENUM(SHADER_CONFIG)),
		sunxi_kbase_reg_read(kbdev, GPU_CONTROL_ENUM(L2_MMU_CONFIG)));
	total += scnprintf(buf + total, max_size - total, "TILER_CONFIG=0x%08x"
		"	JM_CONFIG=0x%08x\n",
		sunxi_kbase_reg_read(kbdev, GPU_CONTROL_ENUM(TILER_CONFIG)),
		sunxi_kbase_reg_read(kbdev, GPU_CONTROL_ENUM(JM_CONFIG)));
#endif
	return total;
}

/**
 * sunxi_gpu_show - Show callback for the sunxi_gpu_info sysfs entry.
 * @dev:  The device this sysfs file is for.
 * @attr: The attributes of the sysfs file.
 * @buf:  The output buffer to receive the GPU information.
 *
 * This function is called to show the current gpu info(dvfs\voltage\frequency).
 *
 * Return: The number of bytes output to @buf.
 */
ssize_t sunxi_gpu_info_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	ssize_t total = 0;
	size_t max_size = PAGE_SIZE;

	total = sunxi_gpu_read_voltage_info(buf, max_size, total);
	total = sunxi_gpu_read_basic_info(buf, max_size, total);
	total = sunxi_gpu_read_register_info(buf, max_size, total);

	return total;
}
DEVICE_ATTR_RO(sunxi_gpu_info);

/**
 * sunxi_gpu_freq_show - Show callback for the sunxi_gpu_freq sysfs entry.
 * @dev:  The device this sysfs file is for.
 * @attr: The attributes of the sysfs file.
 * @buf:  The output buffer to receive the GPU information.
 *
 * This function is called to show the current gpu frequency.
 *
 * Return: The number of bytes output to @buf.
 */
ssize_t sunxi_gpu_freq_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	ssize_t total = 0;
	size_t max_size = PAGE_SIZE;
	struct kbasep_pm_metrics diff;
	struct kbase_device *kbdev = sunxi_data->kbdev;

	kbase_pm_get_dvfs_metrics(kbdev, &sunxi_data->sunxi_last, &diff);
	total += scnprintf(buf + total, max_size - total, "Frequency:%luMHz;\n",
			sunxi_data->current_freq / 1000 / 1000);
	total += scnprintf(buf + total, max_size - total, "Utilisation from last show:%u%%;\n",
		diff.time_busy * 100 / (diff.time_busy + diff.time_idle));

	return total;
}

/**
 * sunxi_gpu_freq_store - Store callback for the sunxi_gpu_freq sysfs file.
 * @dev:   The device with sysfs file is for
 * @attr:  The attributes of the sysfs file
 * @buf:   The value written to the sysfs file
 * @count: The number of bytes written to the sysfs file
 *
 * This function is called when the sunxi_gpu_info/freq sysfs file is written to.
 * It checks the data written, and if valid updates the gpu dvfs frequency variable
 *
 * Return: @count if the function succeeded. An error code on failure.
 */
ssize_t sunxi_gpu_freq_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	int ret;
	unsigned long freq_MHz;
	static unsigned long man_freq; /* in Hz */
	static unsigned long man_u_volt; /* in uV */
#if defined(CONFIG_PM_OPP)
	struct dev_pm_opp *opp;
#endif
	struct kbase_device *kbdev = sunxi_data->kbdev;

	if (!kbdev)
		return -ENODEV;

	ret = kstrtoul(buf, 0, &freq_MHz);
	if (ret || freq_MHz <= 0) {
		dev_err(kbdev->dev, "Couldn't process sunxi_gpu_freq write operation.\n"
				"Use format <freq_MHz>\n");
		return -EINVAL;
	}

	man_freq = freq_MHz * 1000 * 1000;
	man_u_volt = sunxi_data->default_clk_rate;

	/* If gpu use independent power-supply, driver can change gpu's voltage */
	if (sunxi_data->independent_power) {
#if defined(CONFIG_PM_OPP)
		opp = dev_pm_opp_find_freq_floor(dev, &man_freq);
		if (!IS_ERR_OR_NULL(opp)) {
			man_u_volt = dev_pm_opp_get_voltage(opp);
			dev_pm_opp_put(opp);
		}
#endif
	} else {
		man_u_volt = sunxi_data->current_u_volt;
	}

	/* If gpu doesn't use independent_power, sunxi_chang_freq_safe will not
	 * change the gpu's voltage; we don't care man_u_volt value.
	 */
	mutex_lock(&sunxi_data->sunxi_lock);
	sunxi_chang_freq_safe(kbdev, &man_freq, man_u_volt);
	mutex_unlock(&sunxi_data->sunxi_lock);

	/* If you manually change the GPU frequency, dvfs will be disabled */
	sunxi_data->dvfs_ctrl = 0;

	return count;
}
DEVICE_ATTR_RW(sunxi_gpu_freq);

/**
 * sunxi_gpu_volt_show - Show callback for the sunxi_gpu_volt sysfs entry.
 * @dev:  The device this sysfs file is for.
 * @attr: The attributes of the sysfs file.
 * @buf:  The output buffer to receive the GPU information.
 *
 * This function is called to show the current gpu voltage.
 *
 * Return: The number of bytes output to @buf.
 */
ssize_t sunxi_gpu_volt_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	return sprintf(buf, "%ldmv\n", sunxi_data->current_u_volt / 1000);
}

/**
 * sunxi_gpu_volt_store - Store callback for the sunxi_gpu_volt sysfs file.
 * @dev:   The device with sysfs file is for
 * @attr:  The attributes of the sysfs file
 * @buf:   The value written to the sysfs file
 * @count: The number of bytes written to the sysfs file
 *
 * This function is called when the sunxi_gpu_info/freq sysfs file is written to.
 * It checks the data written, and if valid updates the gpu dvfs frequency variable
 *
 * Return: @count if the function succeeded. An error code on failure.
 */
ssize_t sunxi_gpu_volt_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	int ret;
	unsigned long volt_mV;
	static unsigned long man_u_volt; /* in uV */
	struct kbase_device *kbdev = sunxi_data->kbdev;

	if (!kbdev)
		return -ENODEV;

	if (!sunxi_data->independent_power) {
		dev_err(kbdev->dev, "GPU not support change voltage!!!\n");
		return -EPERM;
	}

	ret = kstrtoul(buf, 0, &volt_mV);
	if (ret || volt_mV <= 0) {
		dev_err(kbdev->dev, "Couldn't process sunxi_gpu_volt write operation.\n"
				"Use format <volt_mV>\n");
		return -EINVAL;
	}

	man_u_volt = volt_mV * 1000;

#ifdef CONFIG_REGULATOR
	mutex_lock(&sunxi_data->sunxi_lock);
	ret = regulator_set_voltage(kbdev->regulators[0], man_u_volt, man_u_volt);
	if (ret < 0) {
		dev_err(kbdev->dev, "sunxi_gpu_volt set gpu voltage err %d!\n", ret);
		mutex_unlock(&sunxi_data->sunxi_lock);
		return ret;
	}
	mutex_unlock(&sunxi_data->sunxi_lock);
#endif

	sunxi_data->current_u_volt = man_u_volt;
#ifdef CONFIG_MALI_DEVFREQ
	kbdev->current_voltages[0] = man_u_volt;
#endif
	/* If you manually change the GPU voltage, dvfs will be disabled */
	sunxi_data->dvfs_ctrl = 0;

	return count;
}
DEVICE_ATTR_RW(sunxi_gpu_volt);

/**
 * sunxi_gpu_dvfs_show - Show callback for the sunxi_gpu_dvfs sysfs entry.
 * @dev:  The device this sysfs file is for.
 * @attr: The attributes of the sysfs file.
 * @buf:  The output buffer to receive the GPU information.
 *
 * This function is called to show the current gpu dvfs_ctrl status.
 *
 * Return: The number of bytes output to @buf.
 */
ssize_t sunxi_gpu_dvfs_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	return sprintf(buf, "%d\n", sunxi_data->dvfs_ctrl);
}

/**
 * sunxi_gpu_dvfs_store - Store callback for the sunxi_gpu_dvfs sysfs file.
 * @dev:   The device with sysfs file is for
 * @attr:  The attributes of the sysfs file
 * @buf:   The value written to the sysfs file
 * @count: The number of bytes written to the sysfs file
 *
 * This function is called when the sunxi_gpu_info/freq sysfs file is written to.
 * It checks the data written, and if valid updates the gpu dvfs_ctrl variable
 *
 * Return: @count if the function succeeded. An error code on failure.
 */
ssize_t sunxi_gpu_dvfs_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	int ret;
	int dvfs_ctrl;
	struct kbase_device *kbdev = sunxi_data->kbdev;

	if (!kbdev)
		return -ENODEV;

	ret = kstrtoint(buf, 0, &dvfs_ctrl);
	if (ret || dvfs_ctrl < 0) {
		dev_err(kbdev->dev, "Couldn't process sunxi_gpu_dvfs write operation.\n"
				"Use format <bool>\n");
		return -EINVAL;
	}

	sunxi_data->dvfs_ctrl = dvfs_ctrl ? true : false;

	return count;
}
DEVICE_ATTR_RW(sunxi_gpu_dvfs);

#if defined(CONFIG_PM_OPP)
/**
 * gpu_opp_ops_show - Show callback for the gpu_opp_ops sysfs entry.
 * @dev:  The device this sysfs file is for.
 * @attr: The attributes of the sysfs file.
 * @buf:  The output buffer to receive the GPU opp_table information.
 *
 * This function is called to show the current gpu opp-tables.
 * eg:
 * opp0 is 696000000Hz---920mV
 * opp1 is 600000000Hz---920mV
 * opp2 is 400000000Hz---920mV
 * opp3 is 300000000Hz---920mV
 * opp4 is 200000000Hz---920mV
 * opp5 is 150000000Hz---920mV
 *
 * Return: The number of bytes output to @buf.
 */
ssize_t gpu_opp_ops_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	int count;
	int i = 0;
	unsigned long freq;
	unsigned long volt;
	struct dev_pm_opp *opp;
	ssize_t total = 0;
	size_t max_size = PAGE_SIZE;
	struct kbase_device *kbdev = sunxi_data->kbdev;

	if (!kbdev)
		return -ENODEV;

	count = dev_pm_opp_get_opp_count(kbdev->dev);
	if (count <= 0)
		return sprintf(buf, "Warning: The gpu opp-table is empty!\n");

	for (i = 0, freq = ULONG_MAX; i < count; i++, freq--) {
		opp = dev_pm_opp_find_freq_floor(kbdev->dev, &freq);
		if (IS_ERR(opp))
			break;

		if (sunxi_data->independent_power)
			volt = dev_pm_opp_get_voltage(opp);
		else
			volt = sunxi_data->current_u_volt;

		dev_pm_opp_put(opp);
		total += scnprintf(buf + total, max_size - total,
			"opp%d is %luHz---%lumV\n",
			i, freq, volt / 1000);
	}

	return total;
}

/**
 * gpu_opp_ops_store - Store callback for the gpu_opp_ops sysfs file.
 * @dev:   The device with sysfs file is for
 * @attr:  The attributes of the sysfs file
 * @buf:   The value written to the sysfs file
 * @count: The number of bytes written to the sysfs file
 *
 * This function is called when the sunxi_gpu/gpu_opp_ops sysfs file is written to.
 * It checks the data written, and if valid updates the gpu opp-table
 *
 * eg:
 * echo disable > gpu_opp_ops; --> Terminate dvfs and remove opp-table.
 *
 * echo freq0_MHz volt0_mv freq1_MHz volt2_mV ... freqn_MH voltn_mV > gpu_opp_ops
 * --> Init n pairs opps. Up to 6 pairs opp are support.
 *
 * echo enable > gpu_opp_ops;  --> Init dvfs with new opp-table.
 *
 * Return: @count if the function succeeded. An error code on failure.
 */
ssize_t gpu_opp_ops_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	struct dev_pm_opp *opp;
	int items;
	uint32_t i;
	uint32_t *freq_MHz;
	uint32_t *volt_mV;
	unsigned long freq; /* in Hz */
	unsigned long voltage; /* in uV */
	char command[8] = { 0x00 };
	int ret = 0;
	struct kbase_device *kbdev = sunxi_data->kbdev;

	if (!kbdev)
		return -ENODEV;

	items = sscanf(buf, "%7s", command);
	dev_info(kbdev->dev, "command is %s\n", command);

	if (sysfs_streq(command, "enable") && !kbdev->devfreq) {
		kbase_backend_devfreq_init(kbdev);
		sunxi_data->dvfs_ctrl = true;
		return count;
	}

	if (sysfs_streq(command, "disable")) {
		/* mali devfreq has been terminated */
		if (!kbdev->devfreq) {
			dev_info(kbdev->dev, "mali devfreq has been terminated\n");
			return count;
		}

		/*if (sunxi_data->power_on) {
			dev_err(kbdev->dev, "mali driver is running with dvfs\n"
				"If you want to change gpu's opp-tables, you "
				"should keep gpu free!\n");
			return -EPERM;
		}*/

		/*
		 * Terminate mali_kbase driver dvfs.
		 * Free OPP table entries created from static DT entries
		 */
		kbase_backend_devfreq_term(kbdev);
		dev_pm_opp_of_remove_table(kbdev->dev);
		sunxi_data->dvfs_ctrl = false;
		dev_info(kbdev->dev, "Term mali devfreq and rm opp_table\n");
		return count;
	}

	/*
	 * The next implementation is update gpu opp-tables, if the gpu's
	 * devfreq is already exists, updating the gpu opp-tables is not allowed.
	 */
	if (kbdev->devfreq) {
		dev_err(kbdev->dev, "mali driver devfreq is already exists\n"
			"If you want to change gpu's opp-tables, you should\n"
			"echo disable >gpu_opp_ops\n");
		return -EPERM;
	}

	freq_MHz = kmalloc(sizeof(uint32_t) * 6, GFP_KERNEL);
	volt_mV = kmalloc(sizeof(uint32_t) * 6, GFP_KERNEL);
	if (!freq_MHz || !volt_mV)
		return -ENOMEM;

	items = sscanf(buf, "%u %u %u %u %u %u %u %u %u %u %u %u",
		&freq_MHz[0], &volt_mV[0], &freq_MHz[1], &volt_mV[1],
		&freq_MHz[2], &volt_mV[2], &freq_MHz[3], &volt_mV[3],
		&freq_MHz[4], &volt_mV[4], &freq_MHz[5], &volt_mV[5]);

	if (items % 2 != 0) {
		dev_err(kbdev->dev, "Couldn't process gpu_opp_ops write operation.\n"
			"Use format <freq0_MHz> <volt1_mV> <freq1_MHz> <volt2_mV>\n"
			"Up to 6 groups can be set up\n");
		ret = -EINVAL;
		goto free_input_table;
	}

	if (dev_pm_opp_get_opp_count(kbdev->dev) > 0) {
		/*
		 * Prevent generating duplicate OPPs, free OPPs created
		 * using the dynamically added entries(dev_pm_opp_add).
		 */
		dev_pm_opp_remove_all_dynamic(kbdev->dev);
	}

	for (i = 0; i < items / 2; i++) {
		freq = freq_MHz[i] * 1000 * 1000;
		voltage = sunxi_data->current_u_volt;

		/* If gpu use independent power, we cloud updates new voltage */
		if (sunxi_data->independent_power)
			voltage = volt_mV[i] * 1000;

		ret = dev_pm_opp_add(kbdev->dev, freq, voltage);
		if (ret) {
			dev_err(kbdev->dev, "add opp failed, freq is %ldHz,"
				"voltage is %lduV\n", freq, voltage);
			goto free_input_table;
		}
	}

	/* Update the pll-gpu rate */
	freq = ULONG_MAX;
	opp = dev_pm_opp_find_freq_floor(kbdev->dev, &freq);
	if (IS_ERR(opp))
		goto free_input_table;

	sunxi_data->default_clk_rate = freq;

	if (sunxi_data->independent_power)
		sunxi_data->default_volt_value = dev_pm_opp_get_voltage(opp);
	dev_pm_opp_put(opp);

	if (sunxi_data->gpu_parent_clk[0])
	    clk_set_rate(sunxi_data->gpu_parent_clk[0], freq);

free_input_table:
	kfree(freq_MHz);
	kfree(volt_mV);

	if (ret)
		return ret;

	return count;
}
DEVICE_ATTR_RW(gpu_opp_ops);
#endif

static struct attribute *sunxi_gpu_attributes[] = {
	&dev_attr_sunxi_gpu_info.attr,
	&dev_attr_sunxi_gpu_freq.attr,
	&dev_attr_sunxi_gpu_volt.attr,
	&dev_attr_sunxi_gpu_dvfs.attr,
#if defined(CONFIG_PM_OPP)
	&dev_attr_gpu_opp_ops.attr,
#endif
	NULL
};

struct attribute_group sunxi_gpu_attribute_group = {
	.name = "sunxi_gpu",
	.attrs = sunxi_gpu_attributes,
};


