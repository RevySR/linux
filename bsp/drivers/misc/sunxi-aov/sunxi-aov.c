// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2023 - 2025 Allwinner Technology Co.,Ltd. All rights reserved.
* Copyright (c) 2025 zhangyuanjing@allwinnertech.com
*/
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/init.h>
#include <linux/platform_device.h>
#include <linux/of.h>
#include <linux/of_device.h>
#include <linux/io.h>
#include <linux/sysfs.h>
#include <linux/device.h>
#include <linux/spinlock.h>
#include <linux/pm.h>
#include <linux/slab.h>
#include <linux/mutex.h>
#include <linux/err.h>
#include <linux/pinctrl/pinctrl.h>

#include "../../pinctrl/pinctrl-sunxi.h"

#define DRIVER_NAME "sunxi-aov"

/* GPIO configuration structure */
struct aov_gpio_config {
	u32 bank; /* GPIO bank, such as 'A', 'B', 'C', etc. */
	u32 pin; /* Pin number within the bank */
	u32 config; /* Configuration value */
	u32 value; /* Pin value */
};

/* Hardware specific data structure */
struct sunxi_aov_hw_data {
	u32 rc32k_reg_base; /* RC32K register base address */
	u32 rc32k_cal_offset; /* RC32K calibration register offset */
	u32 rc32k_cal_en; /* RC32K calibration enable bits */
};

/* Driver private data */
struct sunxi_aov_data {
	struct device *dev;
	struct platform_device *pdev;
	struct mutex lock; /* Mutex to protect access */
	struct aov_gpio_config *early_pwdn_gpios;
	int num_early_pwdn_gpios;
	bool enable; /* Feature enable flag */
	void __iomem *pinctrl_base; /* pinctrl register base address */
	unsigned long mem_size; /* Memory size */
	void *mem_buffer; /* Buffer for saving register data */
	int rc32k_cal; /* RC32K calibration mode: 0=disable, 1=enable */
	void __iomem *rc32k_reg_base; /* RC32K calibration register base */
	const struct sunxi_aov_hw_data *hw_data; /* Hardware specific data */
};

static struct sunxi_aov_data *aov_data;

/**
* sunxi_aov_calculate_pin_number - Calculate pin number based on GPIO bank and pin
* @gpio: GPIO configuration structure
* @data: Driver data structure
*
* Return: Calculated pin number on success, 0xFFFF on unsupported bank
*/
u16 sunxi_aov_calculate_pin_number(struct aov_gpio_config *gpio,
				   struct sunxi_aov_data *data)
{
	return (gpio->bank * 0x20) + gpio->pin;
}

/* Parse GPIO configuration from device tree */
static int sunxi_aov_parse_dt(struct platform_device *pdev,
			      struct sunxi_aov_data *data)
{
	struct device_node *np = pdev->dev.of_node;
	struct property *prop;
	const __be32 *val;
	int i, count;
	int ret = 0;

	if (!np) {
		dev_err(&pdev->dev, "Missing device tree node\n");
		return -EINVAL;
	}

	/* Parse early_pwdn property */
	prop = of_find_property(np, "early_pwdn", NULL);
	if (!prop) {
		dev_info(&pdev->dev, "No early_pwdn property found\n");
	} else {
		count = prop->length / sizeof(u32) /
			4; /* Each group has 4 values: bank, pin, config, value */
		if (count <= 0) {
			dev_err(&pdev->dev,
				"Invalid early_pwdn property length\n");
			return -EINVAL;
		}

		data->early_pwdn_gpios = devm_kzalloc(
			&pdev->dev, count * sizeof(*data->early_pwdn_gpios),
			GFP_KERNEL);
		if (!data->early_pwdn_gpios) {
			return -ENOMEM;
		}

		val = prop->value;
		for (i = 0; i < count; i++) {
			data->early_pwdn_gpios[i].bank = be32_to_cpup(val++);
			data->early_pwdn_gpios[i].pin = be32_to_cpup(val++);
			data->early_pwdn_gpios[i].config = be32_to_cpup(val++);
			data->early_pwdn_gpios[i].value = be32_to_cpup(val++);
		}
		data->num_early_pwdn_gpios = count;
	}

	/* Parse rc32k_cal property */
	data->rc32k_cal = 0; /* Default: disabled */
	if (of_property_read_u32(np, "rc32k_cal", &data->rc32k_cal) < 0) {
		dev_info(&pdev->dev,
			 "No rc32k_cal property found, default to 0\n");
	} else {
		dev_info(&pdev->dev, "RC32K calibration %s\n",
			 data->rc32k_cal ? "enabled" : "disabled");
	}

	return ret;
}

/* Modify register values for specific GPIOs */
static int sunxi_aov_modify_pinctrl_regs(struct sunxi_aov_data *data)
{
	struct aov_gpio_config *gpio;
	u32 mux_reg, data_reg;
	u32 mux_offset, data_offset;
	u32 mux_val, data_val;
	u16 pin;
	int i;

	if (!data || !data->mem_buffer || !data->enable) {
		return -EINVAL;
	}

	mutex_lock(&data->lock);

	for (i = 0; i < data->num_early_pwdn_gpios; i++) {
		gpio = &data->early_pwdn_gpios[i];

		/* Calculate pin number based on bank character and pin number */
		pin = sunxi_aov_calculate_pin_number(gpio, data);

		/* Get offsets for mux and data registers */
		mux_reg = sunxi_mux_reg(pin, SUNXI_PCTL_HW_TYPE_11);
		data_reg = sunxi_data_reg(pin, SUNXI_PCTL_HW_TYPE_11);
		mux_offset = sunxi_mux_offset(pin);
		data_offset = sunxi_data_offset(pin);

		dev_dbg(data->dev,
			"GPIO: bank %d pin %d, mux_reg: 0x%x, data_reg: 0x%x\n",
			gpio->bank, gpio->pin, mux_reg, data_reg);

		/* Modify register values in memory buffer */
		if (mux_reg < data->mem_size) {
			mux_val = *((u32 *)(data->mem_buffer + mux_reg));
			mux_val &= ~(MUX_PINS_MASK << mux_offset);
			mux_val |= (gpio->config & MUX_PINS_MASK) << mux_offset;
			*((u32 *)(data->mem_buffer + mux_reg)) = mux_val;
			dev_dbg(data->dev, "Set MUX: 0x%x\n", mux_val);
		}

		if (data_reg < data->mem_size) {
			data_val = *((u32 *)(data->mem_buffer + data_reg));
			data_val &= ~(DATA_PINS_MASK << data_offset);
			data_val |= (gpio->value & DATA_PINS_MASK)
				    << data_offset;
			*((u32 *)(data->mem_buffer + data_reg)) = data_val;
			dev_dbg(data->dev, "Set DATA: 0x%x\n", data_val);
		}
	}

	mutex_unlock(&data->lock);
	return 0;
}

/* sysfs attribute: enable_early_pwdn */
static ssize_t enable_early_pwdn_show(struct device *dev,
				      struct device_attribute *attr, char *buf)
{
	struct sunxi_aov_data *data = dev_get_drvdata(dev);
	return sprintf(buf, "%d\n", data->enable);
}

static ssize_t enable_early_pwdn_store(struct device *dev,
				       struct device_attribute *attr,
				       const char *buf, size_t count)
{
	struct sunxi_aov_data *data = dev_get_drvdata(dev);
	int val;

	if (kstrtoint(buf, 0, &val)) {
		return -EINVAL;
	}

	mutex_lock(&data->lock);
	data->enable = !!val;
	mutex_unlock(&data->lock);

	dev_info(dev, "AOV function early_pwdn %s\n",
		 data->enable ? "enabled" : "disabled");
	return count;
}

static DEVICE_ATTR_RW(enable_early_pwdn);

static struct attribute *sunxi_aov_attrs[] = {
	&dev_attr_enable_early_pwdn.attr,
	NULL,
};

ATTRIBUTE_GROUPS(sunxi_aov);

/* Set RC32K calibration mode */
static void sunxi_aov_set_rc32k_calibration(struct sunxi_aov_data *data,
					    bool enable)
{
	if (!data || !data->rc32k_cal || !data->rc32k_reg_base ||
	    !data->hw_data) {
		return;
	}

	mutex_lock(&data->lock);
	if (enable) {
		/* Enable calibration using hardware specific data */
		writel(data->hw_data->rc32k_cal_en,
		       data->rc32k_reg_base + data->hw_data->rc32k_cal_offset);
		dev_dbg(data->dev,
			"RC32K calibration enabled with bits: 0x%x\n",
			data->hw_data->rc32k_cal_en);
	} else {
		/* Disable calibration */
		writel(0x00,
		       data->rc32k_reg_base + data->hw_data->rc32k_cal_offset);
		dev_dbg(data->dev, "RC32K calibration disabled\n");
	}
	mutex_unlock(&data->lock);
}

#if IS_ENABLED(CONFIG_PM)
/* Suspend function */
static int sunxi_aov_suspend(struct device *dev)
{
	struct sunxi_aov_data *data = dev_get_drvdata(dev);

	if (data && data->rc32k_cal && data->hw_data) {
		/* Map the RC32K register base if not already mapped */
		if (!data->rc32k_reg_base) {
			data->rc32k_reg_base =
				ioremap(data->hw_data->rc32k_reg_base, 0x1000);
			if (!data->rc32k_reg_base) {
				dev_err(dev, "Failed to map RC32K registers\n");
				return -ENOMEM;
			}
			dev_info(dev, "Mapped RC32K registers at 0x%x\n",
				 data->hw_data->rc32k_reg_base);
		}

		/* Enable calibration mode during suspend */
		sunxi_aov_set_rc32k_calibration(data, true);
	}

	return 0;
}

/* Resume function */
static int sunxi_aov_resume(struct device *dev)
{
	struct sunxi_aov_data *data = dev_get_drvdata(dev);

	if (data && data->rc32k_cal && data->rc32k_reg_base) {
		/* Disable calibration mode during resume */
		sunxi_aov_set_rc32k_calibration(data, false);
	}

	return 0;
}

static const struct dev_pm_ops sunxi_aov_pm_ops = {
	.suspend = sunxi_aov_suspend,
	.resume = sunxi_aov_resume,
};
#endif

/* Driver probe function */
/* Hardware data for sun252iw1 SoC */
static const struct sunxi_aov_hw_data sunxi_aov_sun252iw1_data = {
	.rc32k_reg_base = 0x07090000,
	.rc32k_cal_offset = 0xc,
	.rc32k_cal_en = 0x7,
};

/* Device tree match table */
static const struct of_device_id sunxi_aov_of_match[] = {
	{
		.compatible = "allwinner,sunxi-sun252iw1-aov",
		.data = &sunxi_aov_sun252iw1_data,
	},
	{},
};
MODULE_DEVICE_TABLE(of, sunxi_aov_of_match);

static int sunxi_aov_probe(struct platform_device *pdev)
{
	struct sunxi_aov_data *data;
	const struct of_device_id *match;
	int ret = 0;

	/* Allocate driver data */
	data = devm_kzalloc(&pdev->dev, sizeof(*data), GFP_KERNEL);
	if (!data) {
		return -ENOMEM;
	}

	data->dev = &pdev->dev;
	data->pdev = pdev;
	mutex_init(&data->lock);
	data->enable = true; /* Enable by default */
	data->rc32k_reg_base = NULL;
	data->hw_data = NULL;
	aov_data = data;

	/* Get hardware specific data from device tree match */
	match = of_match_device(sunxi_aov_of_match, &pdev->dev);
	if (match && match->data) {
		data->hw_data = match->data;
		dev_info(&pdev->dev, "Using hardware data for %s\n",
			 match->compatible);
	} else {
		dev_warn(&pdev->dev, "No hardware data found for this SoC\n");
		/* Default hardware data if none provided */
		static struct sunxi_aov_hw_data default_hw_data = {
			.rc32k_reg_base = 0x07090000,
			.rc32k_cal_offset = 0xc,
			.rc32k_cal_en = 0x7,
		};
		data->hw_data = &default_hw_data;
	}

	/* Parse configuration from device tree */
	ret = sunxi_aov_parse_dt(pdev, data);
	if (ret) {
		dev_err(&pdev->dev, "Failed to parse device tree: %d\n", ret);
		return ret;
	}

	/* Register device attributes */
	ret = device_add_groups(&pdev->dev, sunxi_aov_groups);
	if (ret) {
		dev_err(&pdev->dev, "Failed to create sysfs attributes: %d\n",
			ret);
		return ret;
	}

	/* If rc32k_cal is enabled, map registers and set calibration */
	if (data->rc32k_cal && data->hw_data) {
		data->rc32k_reg_base =
			ioremap(data->hw_data->rc32k_reg_base, 0x1000);
		if (data->rc32k_reg_base) {
			sunxi_aov_set_rc32k_calibration(data, true);
		} else {
			dev_warn(
				&pdev->dev,
				"Failed to map RC32K registers, calibration skipped\n");
		}
	}

	platform_set_drvdata(pdev, data);
	dev_info(&pdev->dev, "Probed successfully\n");
	return 0;
}

/* Driver remove function */
static int sunxi_aov_remove(struct platform_device *pdev)
{
	struct sunxi_aov_data *data = platform_get_drvdata(pdev);

	device_remove_groups(&pdev->dev, sunxi_aov_groups);

	/* Unmap RC32K registers if mapped */
	if (data && data->rc32k_reg_base && data->hw_data) {
		if (data->rc32k_cal) {
			/* Make sure calibration is disabled before unmapping */
			writel(0x00, data->rc32k_reg_base +
					     data->hw_data->rc32k_cal_offset);
		}
		iounmap(data->rc32k_reg_base);
		data->rc32k_reg_base = NULL;
	}

	aov_data = NULL;
	dev_info(&pdev->dev, "Removed\n");
	return 0;
}

/* Platform driver structure */
static struct platform_driver sunxi_aov_driver = {
	.probe	  = sunxi_aov_probe,
	.remove	 = sunxi_aov_remove,
	.driver	 = {
		.name   = DRIVER_NAME,
		.of_match_table = sunxi_aov_of_match,
#if IS_ENABLED(CONFIG_PM)
		.pm = &sunxi_aov_pm_ops,
#endif
	},
};

/* Exported function for pinctrl driver */
void sunxi_aov_update_pinctrl_regs(void *mem, unsigned long size)
{
	if (aov_data && aov_data->enable) {
		aov_data->mem_buffer = mem;
		aov_data->mem_size = size;
		sunxi_aov_modify_pinctrl_regs(aov_data);
	}
}
EXPORT_SYMBOL_GPL(sunxi_aov_update_pinctrl_regs);

static int __init sunxi_aov_init(void)
{
	return platform_driver_register(&sunxi_aov_driver);
}

static void __exit sunxi_aov_deinit(void)
{
	platform_driver_unregister(&sunxi_aov_driver);
}

module_init(sunxi_aov_init);
module_exit(sunxi_aov_deinit);

MODULE_DESCRIPTION("Allwinner Always On Video (AOV) Kernel Services Driver");
MODULE_AUTHOR("zhangyuanjing<zhangyuanjing@allwinnertech.com>");
MODULE_LICENSE("GPL");
MODULE_VERSION("1.0.2"); /* Updated for hardware data driven approach */
