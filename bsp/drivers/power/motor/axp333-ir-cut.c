/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * AXP333 IR-CUT Driver
 *
 * Copyright (C) 2025 Allwinner
 */
#include <linux/module.h>
#include <linux/platform_device.h>
#include <linux/mfd/core.h>
#include <linux/regmap.h>
#include <linux/of.h>
#include <linux/of_device.h>
#include <linux/sysfs.h>
#include <linux/spinlock.h>
#include <linux/delay.h>
#include <linux/slab.h>
#include <linux/limits.h>
#include <linux/pm.h>
#include "sunxi-power-mfd.h"
#include "axp2101.h"

/* AXP333 IR-CUT register definitions */
#define AXP333_IRCUT_REG50		0x50
#define AXP333_IRCUT_REG30		0x30

/* IR-CUT Reg50 bit definitions */
#define AXP333_IRCUT_OCP_EN		    BIT(4)	/* OCP protection enable */
#define AXP333_IRCUT_WORK_TIME_MASK GENMASK(3, 1)	/* Work time configuration */
#define AXP333_IRCUT_DIRECTION      BIT(0)	/* 0=forward, 1=reverse */
#define AXP333_IRCUT_START		    BIT(7)	/* Start control bit */

/* IR-CUT Reg30 bit definitions */
#define AXP333_IRCUT_ENABLE		    BIT(3)	/* IR-CUT enable bit */

/* IR-CUT status definitions */
enum axp333_ircut_status {
	AXP333_IRCUT_DISABLED = 0,
	AXP333_IRCUT_ENABLED,
	AXP333_IRCUT_OPEN,
	AXP333_IRCUT_CLOSE,
};

static const unsigned int work_time_table[] = {
	250,	/* 000: 250ms */
	300,	/* 001: 300ms */
	400,	/* 010: 400ms */
	0,		/* 011: always on (special case) */
	50,		/* 100: 50ms */
	100,	/* 101: 100ms */
	150,	/* 110: 150ms */
	200,	/* 111: 200ms */
};

struct axp333_ircut_data {
	struct device *dev;
	struct regmap *regmap;
	struct mutex lock;

	/* Current state */
	int status;
	unsigned int work_time;
	bool ocp_enabled;
	bool enabled;

	/* PM state */
	bool suspended;
	u32 saved_reg50;
	u32 saved_reg30;
};

static ssize_t status_show(struct device *dev,
			  struct device_attribute *attr, char *buf)
{
	struct axp333_ircut_data *data = dev_get_drvdata(dev);
	int status_val;

	mutex_lock(&data->lock);
	switch (data->status) {
	case AXP333_IRCUT_OPEN:
		status_val = 1;
		break;
	case AXP333_IRCUT_CLOSE:
		status_val = 0;
		break;
	default:
		status_val = -1;
		break;
	}
	mutex_unlock(&data->lock);

	return sprintf(buf, "%d\n", status_val);
}

static ssize_t status_store(struct device *dev,
			   struct device_attribute *attr,
			   const char *buf, size_t count)
{
	struct axp333_ircut_data *data = dev_get_drvdata(dev);
	int ret;
	bool open_ircut;
	int val;

	ret = kstrtoint(buf, 0, &val);
	if (ret)
		return ret;

	if (val == 1)
		open_ircut = true;
	else if (val == 0)
		open_ircut = false;
	else
		return -EINVAL;

	mutex_lock(&data->lock);
	if (data->suspended) {
		mutex_unlock(&data->lock);
		return -EAGAIN;
	}

	if (!data->enabled) {
		mutex_unlock(&data->lock);
		return -EBUSY;
	}

	/* PMU register mode control */
	u32 reg_val;

	/* Set direction */
	ret = regmap_read(data->regmap, AXP333_IRCUT_REG50, &reg_val);
	if (ret) {
		mutex_unlock(&data->lock);
		return ret;
	}

	if (open_ircut) {
		reg_val &= ~AXP333_IRCUT_DIRECTION;	/* Forward for open */
		data->status = AXP333_IRCUT_OPEN;
	} else {
		reg_val |= AXP333_IRCUT_DIRECTION;	/* Reverse for close */
		data->status = AXP333_IRCUT_CLOSE;
	}

	/* Start operation */
	reg_val |= AXP333_IRCUT_START;
	ret = regmap_write(data->regmap, AXP333_IRCUT_REG50, reg_val);
	if (ret) {
		mutex_unlock(&data->lock);
		return ret;
	}

	/* Enable IR-CUT */
	ret = regmap_update_bits(data->regmap, AXP333_IRCUT_REG30,
				AXP333_IRCUT_ENABLE, AXP333_IRCUT_ENABLE);
	if (ret) {
		mutex_unlock(&data->lock);
		return ret;
	}

	mutex_unlock(&data->lock);
	return count;
}

static ssize_t enable_show(struct device *dev,
			  struct device_attribute *attr, char *buf)
{
	struct axp333_ircut_data *data = dev_get_drvdata(dev);

	return sprintf(buf, "%d\n", data->enabled ? 1 : 0);
}

static ssize_t enable_store(struct device *dev,
			   struct device_attribute *attr,
			   const char *buf, size_t count)
{
	struct axp333_ircut_data *data = dev_get_drvdata(dev);
	bool enable;
	int ret;
	int val;

	ret = kstrtoint(buf, 0, &val);
	if (ret)
		return ret;

	if (val == 1)
		enable = true;
	else if (val == 0)
		enable = false;
	else
		return -EINVAL;

	mutex_lock(&data->lock);
	if (data->suspended) {
		mutex_unlock(&data->lock);
		return -EAGAIN;
	}

	if (enable == data->enabled) {
		mutex_unlock(&data->lock);
		return count;
	}

	if (!enable) {
		u32 reg_val;

		/* Disable IR-CUT and clear all control bits */
		ret = regmap_read(data->regmap, AXP333_IRCUT_REG50, &reg_val);
		if (ret) {
			mutex_unlock(&data->lock);
			return ret;
		}
		reg_val &= ~(AXP333_IRCUT_START | AXP333_IRCUT_DIRECTION);
		ret = regmap_write(data->regmap, AXP333_IRCUT_REG50, reg_val);
		if (ret) {
			mutex_unlock(&data->lock);
			return ret;
		}
		/* Disable IR-CUT enable bit */
		regmap_update_bits(data->regmap, AXP333_IRCUT_REG30,
				   AXP333_IRCUT_ENABLE, 0);
	}

	data->enabled = enable;

	if (!enable)
		data->status = AXP333_IRCUT_DISABLED;

	mutex_unlock(&data->lock);

	return count;
}

static ssize_t work_time_show(struct device *dev,
			      struct device_attribute *attr, char *buf)
{
	struct axp333_ircut_data *data = dev_get_drvdata(dev);

	return sprintf(buf, "%u\n", data->work_time);
}

static ssize_t work_time_store(struct device *dev,
				struct device_attribute *attr,
				const char *buf, size_t count)
{
	struct axp333_ircut_data *data = dev_get_drvdata(dev);
	unsigned int target_time;
	int ret;
	int table_idx = 0;

	ret = kstrtouint(buf, 0, &target_time);
	if (ret)
		return ret;

	/* Find exact match or closest valid work time from table */
	table_idx = -1;

	/* First try to find exact match */
	for (int i = 0; i < ARRAY_SIZE(work_time_table); i++) {
		if (work_time_table[i] == target_time) {
			table_idx = i;
			break;
		}
	}

	/* If no exact match found, find closest valid time */
	if (table_idx == -1) {
		int min_diff = INT_MAX;
		for (int i = 0; i < ARRAY_SIZE(work_time_table); i++) {
			if (work_time_table[i] == 0)	/* Skip always-on case */
				continue;
			int diff = abs(work_time_table[i] - target_time);
			if (diff < min_diff) {
				min_diff = diff;
				table_idx = i;
			}
		}
	}

	/* Handle always-on case (target_time == 0) */
	if (target_time == 0)
		table_idx = 3;	/* Index for always-on mode */

	if (table_idx >= ARRAY_SIZE(work_time_table))
		table_idx = ARRAY_SIZE(work_time_table) - 1;

	mutex_lock(&data->lock);
	if (data->suspended) {
		mutex_unlock(&data->lock);
		return -EAGAIN;
	}

	u32 reg_val;
	ret = regmap_read(data->regmap, AXP333_IRCUT_REG50, &reg_val);
	if (ret) {
		mutex_unlock(&data->lock);
		return ret;
	}

	reg_val &= ~AXP333_IRCUT_WORK_TIME_MASK;
	reg_val |= (table_idx << 1) & AXP333_IRCUT_WORK_TIME_MASK;
	ret = regmap_write(data->regmap, AXP333_IRCUT_REG50, reg_val);
	if (ret) {
		mutex_unlock(&data->lock);
		return ret;
	}

	data->work_time = work_time_table[table_idx];
	mutex_unlock(&data->lock);
	return count;
}

static DEVICE_ATTR_RW(status);
static DEVICE_ATTR_RW(enable);
static DEVICE_ATTR_RW(work_time);

static struct attribute *axp333_ircut_attrs[] = {
	&dev_attr_status.attr,
	&dev_attr_enable.attr,
	&dev_attr_work_time.attr,
	NULL,
};

static const struct attribute_group axp333_ircut_attr_group = {
	.attrs = axp333_ircut_attrs,
};

static int axp333_ircut_init_hardware(struct axp333_ircut_data *data)
{
	int ret;
	u32 reg_val;

	/* Initialize Reg50: enable OCP protection, set default work time */
	reg_val = AXP333_IRCUT_OCP_EN | (0x5 << 1);	/* 100ms default (index 5 in table) */
	ret = regmap_write(data->regmap, AXP333_IRCUT_REG50, reg_val);
	if (ret)
		return ret;

	/* Clear Reg30 */
	ret = regmap_write(data->regmap, AXP333_IRCUT_REG30, 0);
	if (ret)
		return ret;

	data->work_time = 100;
	data->ocp_enabled = true;
	data->enabled = false;
	data->status = AXP333_IRCUT_CLOSE;
	data->suspended = false;
	data->saved_reg50 = reg_val;
	data->saved_reg30 = 0;

	return 0;
}

static int axp333_ircut_probe(struct platform_device *pdev)
{
	struct axp333_ircut_data *data;
	struct device *parent = pdev->dev.parent;
	int ret;

	data = devm_kzalloc(&pdev->dev, sizeof(*data), GFP_KERNEL);
	if (!data)
		return -ENOMEM;

	data->dev = &pdev->dev;
	mutex_init(&data->lock);

	/* Get regmap from parent MFD device */
	data->regmap = dev_get_regmap(parent, NULL);
	if (!data->regmap) {
		dev_err(&pdev->dev, "Failed to get regmap\n");
		return -ENODEV;
	}

	/* Initialize hardware */
	ret = axp333_ircut_init_hardware(data);
	if (ret) {
		dev_err(&pdev->dev, "Failed to initialize hardware: %d\n", ret);
		return ret;
	}

	platform_set_drvdata(pdev, data);

	/* Create sysfs attributes */
	ret = sysfs_create_group(&pdev->dev.kobj, &axp333_ircut_attr_group);
	if (ret) {
		dev_err(&pdev->dev, "Failed to create sysfs group: %d\n", ret);
		return ret;
	}

	dev_info(&pdev->dev, "AXP333 IR-CUT driver probed successfully\n");
	return 0;
}

static int axp333_ircut_suspend(struct device *dev)
{
	struct platform_device *pdev = to_platform_device(dev);
	struct axp333_ircut_data *data = platform_get_drvdata(pdev);
	int ret;

	mutex_lock(&data->lock);
	if (data->suspended) {
		mutex_unlock(&data->lock);
		return 0;
	}

	/* Save current register state */
	ret = regmap_read(data->regmap, AXP333_IRCUT_REG50, &data->saved_reg50);
	if (ret) {
		dev_err(dev, "Failed to save Reg50: %d\n", ret);
		mutex_unlock(&data->lock);
		return ret;
	}

	ret = regmap_read(data->regmap, AXP333_IRCUT_REG30, &data->saved_reg30);
	if (ret) {
		dev_err(dev, "Failed to save Reg30: %d\n", ret);
		mutex_unlock(&data->lock);
		return ret;
	}

	/* Stop any ongoing IR-CUT operation */
	ret = regmap_update_bits(data->regmap, AXP333_IRCUT_REG50,
				 AXP333_IRCUT_START, 0);
	if (ret) {
		dev_err(dev, "Failed to stop IR-CUT operation: %d\n", ret);
		mutex_unlock(&data->lock);
		return ret;
	}

	/* Disable IR-CUT if it was enabled */
	if (data->enabled) {
		ret = regmap_update_bits(data->regmap, AXP333_IRCUT_REG30,
					 AXP333_IRCUT_ENABLE, 0);
		if (ret) {
			dev_err(dev, "Failed to disable IR-CUT: %d\n", ret);
			mutex_unlock(&data->lock);
			return ret;
		}
	}

	data->suspended = true;
	mutex_unlock(&data->lock);
	dev_info(dev, "AXP333 IR-CUT suspended\n");
	return 0;
}

static int axp333_ircut_resume(struct device *dev)
{
	struct platform_device *pdev = to_platform_device(dev);
	struct axp333_ircut_data *data = platform_get_drvdata(pdev);
	int ret;

	mutex_lock(&data->lock);
	if (!data->suspended) {
		mutex_unlock(&data->lock);
		return 0;
	}

	/* Restore register state */
	ret = regmap_write(data->regmap, AXP333_IRCUT_REG50, data->saved_reg50);
	if (ret) {
		dev_err(dev, "Failed to restore Reg50: %d\n", ret);
		mutex_unlock(&data->lock);
		return ret;
	}

	ret = regmap_write(data->regmap, AXP333_IRCUT_REG30, data->saved_reg30);
	if (ret) {
		dev_err(dev, "Failed to restore Reg30: %d\n", ret);
		mutex_unlock(&data->lock);
		return ret;
	}

	data->suspended = false;
	mutex_unlock(&data->lock);
	dev_info(dev, "AXP333 IR-CUT resumed\n");
	return 0;
}

static int axp333_ircut_remove(struct platform_device *pdev)
{
	struct axp333_ircut_data *data = platform_get_drvdata(pdev);

	sysfs_remove_group(&pdev->dev.kobj, &axp333_ircut_attr_group);

	/* Disable IR-CUT on removal */
	regmap_update_bits(data->regmap, AXP333_IRCUT_REG30,
			   AXP333_IRCUT_ENABLE, 0);
	regmap_update_bits(data->regmap, AXP333_IRCUT_REG50,
			   AXP333_IRCUT_START, 0);

	return 0;
}

static const struct of_device_id axp333_ircut_of_match[] = {
	{ .compatible = "x-powers,axp333-ircut" },
	{ /* sentinel */ }
};
MODULE_DEVICE_TABLE(of, axp333_ircut_of_match);

static const struct dev_pm_ops axp333_ircut_pm_ops = {
	.suspend = axp333_ircut_suspend,
	.resume = axp333_ircut_resume,
};

static struct platform_driver axp333_ircut_driver = {
	.probe = axp333_ircut_probe,
	.remove = axp333_ircut_remove,
	.driver = {
		.name = "axp333-ircut",
		.of_match_table = axp333_ircut_of_match,
		.pm = &axp333_ircut_pm_ops,
	},
};

module_platform_driver(axp333_ircut_driver);

MODULE_DESCRIPTION("AXP333 IR-CUT Driver");
MODULE_AUTHOR("liuzhenghao <liuzhenghao@allwinner.com>");
MODULE_LICENSE("GPL");
MODULE_VERSION("1.0.0");