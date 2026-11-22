/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * sunxi_pmc power button driver.
 *
 * Copyright (C) 2013 Carlo Caione <carlo@caione.org>
 *
 * This file is subject to the terms and conditions of the GNU General
 * Public License. See the file "COPYING" in the main directory of this
 * archive for more details.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 */
#define pr_fmt(x) KBUILD_MODNAME ": " x

#include <linux/errno.h>
#include <linux/irq.h>
#include <linux/init.h>
#include <linux/input.h>
#include <linux/interrupt.h>
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/platform_device.h>
#include <linux/regmap.h>
#include <linux/slab.h>
#include <linux/of.h>
#include <linux/irq.h>
#include <linux/irqdomain.h>
#include <linux/irqchip/chained_irq.h>

#include "sunxi-pmc.h"

#define SUNXI_PMC_PEK_MODULE_VERSION "1.0.2"

#define IRQ_DBR_BIT BIT(0)
#define IRQ_DBF_BIT BIT(1)

struct pk_dts {
	uint32_t pmu_powkey_off_time;
	uint32_t pmu_powkey_off_func;
	uint32_t pmu_powkey_off_en;
	uint32_t pmu_powkey_off_delay_time;
	uint32_t pmu_powkey_long_time;
	uint32_t pmu_powkey_on_time;
	uint32_t pmu_pwrok_time;
	uint32_t pmu_pwrnoe_time;
	uint32_t pmu_powkey_wakeup_rising;
	uint32_t pmu_powkey_wakeup_falling;
};

struct sunxi_pmc_pek {
	struct sunxi_pmc_dev *sunxi_pmc;
	struct input_dev *input;
	struct pk_dts pk_dts;
	int irq_dbr;
	int irq_dbf;
};

#define PMC_OF_PROP_READ(name, def_value)                              \
	do {                                                               \
		if (of_property_read_u32(node, #name, &pk_dts->name)) {        \
			pk_dts->name = def_value;                                  \
			pr_info("PMC-PEK: config %s fail, set val = %d\n", #name, pk_dts->name); \
		} else {                                                       \
			pr_info("PMC-PEK: config %s val = %d\n", #name, pk_dts->name);  \
		}                                                              \
	} while (0)

static int pmc_powerkey_dt_parse(struct device_node *node, struct pk_dts *pk_dts)
{
	if (!of_device_is_available(node)) {
		pr_err("%s: failed\n", __func__);
		return -1;
	}

	PMC_OF_PROP_READ(pmu_powkey_off_time, 6000);
	PMC_OF_PROP_READ(pmu_powkey_off_func, 0);
	PMC_OF_PROP_READ(pmu_powkey_off_en, 1);
	PMC_OF_PROP_READ(pmu_powkey_off_delay_time, 0);
	PMC_OF_PROP_READ(pmu_powkey_long_time, 1500);
	PMC_OF_PROP_READ(pmu_powkey_on_time, 1000);
	PMC_OF_PROP_READ(pmu_pwrok_time, 64);
	PMC_OF_PROP_READ(pmu_pwrnoe_time, 2000);

	pk_dts->pmu_powkey_wakeup_rising = of_property_read_bool(node, "wakeup_rising");
	pk_dts->pmu_powkey_wakeup_falling = of_property_read_bool(node, "wakeup_falling");

	return 0;
}

static irqreturn_t sunxi_pmc_pek_irq(int irq, void *pwr)
{
	struct input_dev *idev = pwr;
	struct sunxi_pmc_pek *sunxi_pmc_pek;

	if (!idev) {
		pr_err("PMC-PEK: Invalid input device in IRQ handler\n");
		return IRQ_NONE;
	}

	sunxi_pmc_pek = input_get_drvdata(idev);
	if (!sunxi_pmc_pek) {
		pr_err("PMC-PEK: Invalid driver data in IRQ handler\n");
		return IRQ_NONE;
	}

	/*
	 * The power-button is connected to ground so a falling edge (dbf)
	 * means it is pressed.
	 */
	if (irq == sunxi_pmc_pek->irq_dbf)
		input_report_key(idev, KEY_POWER, true);
	else if (irq == sunxi_pmc_pek->irq_dbr)
		input_report_key(idev, KEY_POWER, false);

	input_sync(idev);

	return IRQ_HANDLED;
}

static int pmc_config_set(struct sunxi_pmc_pek *sunxi_pmc_pek)
{
	struct sunxi_pmc_dev *sunxi_pmc_dev;
	struct regmap *regmap;
	struct pk_dts *pk_dts;
	unsigned int val;
	struct pmc_reg_offsets *regs;
	int ret;

	if (!sunxi_pmc_pek) {
		pr_err("PMC-PEK: Invalid sunxi_pmc_pek pointer\n");
		return -EINVAL;
	}

	sunxi_pmc_dev = sunxi_pmc_pek->sunxi_pmc;
	if (!sunxi_pmc_dev || !sunxi_pmc_dev->pmc_data || !sunxi_pmc_dev->pmc_data->regs || !sunxi_pmc_dev->regmap) {
		pr_err("PMC-PEK: Invalid PMC device data\n");
		return -EINVAL;
	}

	regmap = sunxi_pmc_dev->regmap;
	regs = sunxi_pmc_dev->pmc_data->regs;
	pk_dts = &sunxi_pmc_pek->pk_dts;

	/* Power key on time setting */
	ret = regmap_read(regmap, regs->dly_ctrl, &val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to read dly_ctrl: %d\n", ret);
		return ret;
	}

	val &= ~(0x7 << 5);
	if (pk_dts->pmu_powkey_on_time <= 128) {
		val |= (0x00 << 5);
	} else if (pk_dts->pmu_powkey_on_time <= 256) {
		val |= (0x01 << 5);
	} else if (pk_dts->pmu_powkey_on_time <= 512) {
		val |= (0x02 << 5);
	} else if (pk_dts->pmu_powkey_on_time <= 1000) {
		val |= (0x03 << 5);
	} else {
		val |= (0x04 << 5);
	}

	ret = regmap_write(regmap, regs->dly_ctrl, val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to write dly_ctrl: %d\n", ret);
		return ret;
	}

	/* Power key long time setting with bounds checking */
	if (pk_dts->pmu_powkey_long_time < 1000)
		pk_dts->pmu_powkey_long_time = 1000;

	if (pk_dts->pmu_powkey_long_time > 2500)
		pk_dts->pmu_powkey_long_time = 2500;

	ret = regmap_read(regmap, regs->dly_ctrl, &val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to read dly_ctrl: %d\n", ret);
		return ret;
	}

	val &= ~(0x3 << 10);
	val |= (((pk_dts->pmu_powkey_long_time - 1000) / 500) << 10);

	ret = regmap_write(regmap, regs->dly_ctrl, val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to write dly_ctrl: %d\n", ret);
		return ret;
	}

	/* Power key offlevel poweroff enable setting */
	ret = regmap_read(regmap, regs->sw_cfg, &val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to read sw_cfg: %d\n", ret);
		return ret;
	}

	val &= ~((0x1 << 12) | (0xffff << 16));
	val |= ((!!pk_dts->pmu_powkey_off_en) << 12);

	ret = regmap_write(regmap, regs->sw_cfg, val | 0x16AA << 16);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to write sw_cfg: %d\n", ret);
		return ret;
	}

	val &= ~(0xffff << 16);
	val |= (0xAA16 << 16);

	ret = regmap_write(regmap, regs->sw_cfg, val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to write sw_cfg: %d\n", ret);
		return ret;
	}

	/* Initialize offlevel restart setting */
	ret = regmap_read(regmap, regs->sw_cfg, &val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to read sw_cfg: %d\n", ret);
		return ret;
	}

	val &= ~((0x3 << 4) | (0xffff << 16));
	switch (pk_dts->pmu_powkey_off_func) {
	case 0:
		val |= (0 << 4);
		break;
	case 1:
		val |= (1 << 4);
		break;
	case 2:
		val |= (2 << 4);
		break;
	default:
		val |= (0 << 4);
		break;
	}

	ret = regmap_write(regmap, regs->sw_cfg, val | (0x16AA) << 16);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to write sw_cfg: %d\n", ret);
		return ret;
	}

	val &= ~(0xffff << 16);
	val |= (0xAA16 << 16);

	ret = regmap_write(regmap, regs->sw_cfg, val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to write sw_cfg: %d\n", ret);
		return ret;
	}

	/* Power key delay setting */
	ret = regmap_read(regmap, regs->rst_dly_sel, &val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to read rst_dly_sel: %d\n", ret);
		return ret;
	}

	val &= ~(0x7 << 4);
	if (pk_dts->pmu_pwrok_time <= 4) {
		val |= (0 << 4);
	} else if (pk_dts->pmu_pwrok_time <= 8) {
		val |= (1 << 4);
	} else if (pk_dts->pmu_pwrok_time <= 16) {
		val |= (2 << 4);
	} else if (pk_dts->pmu_pwrok_time <= 32) {
		val |= (3 << 4);
	} else {
		val |= (4 << 4);
	}

	ret = regmap_write(regmap, regs->rst_dly_sel, val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to write rst_dly_sel: %d\n", ret);
		return ret;
	}

	/* Power key offlevel time setting */
	ret = regmap_read(regmap, regs->dly_ctrl, &val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to read dly_ctrl: %d\n", ret);
		return ret;
	}

	val &= ~(0x3 << 8);
	if (pk_dts->pmu_powkey_off_time <= 6000) {
		val |= (0 << 8);
	} else if (pk_dts->pmu_powkey_off_time <= 8000) {
		val |= (1 << 8);
	} else {
		val |= (2 << 8);
	}

	ret = regmap_write(regmap, regs->dly_ctrl, val);
	if (ret < 0) {
		pr_err("PMC-PEK: Failed to write dly_ctrl: %d\n", ret);
		return ret;
	}

	return 0;
}

static void sunxi_pmc_dts_param_set(struct sunxi_pmc_pek *sunxi_pmc_pek)
{
	if (!pmc_powerkey_dt_parse(sunxi_pmc_pek->input->dev.parent->of_node, &sunxi_pmc_pek->pk_dts)) {
		pmc_config_set(sunxi_pmc_pek);
	}
}

static int sunxi_pmc_pek_probe(struct platform_device *pdev)
{
	struct sunxi_pmc_pek *sunxi_pmc_pek;
	struct sunxi_pmc_dev *sunxi_pmc;
	struct input_dev *idev;
	int error;

	sunxi_pmc_pek = devm_kzalloc(&pdev->dev, sizeof(struct sunxi_pmc_pek), GFP_KERNEL);
	if (!sunxi_pmc_pek)
		return -ENOMEM;

	/* Get parent PMC device with proper error checking */
	sunxi_pmc_pek->sunxi_pmc = dev_get_drvdata(pdev->dev.parent);
	if (!sunxi_pmc_pek->sunxi_pmc) {
		dev_err(&pdev->dev, "Failed to get parent PMC device\n");
		return -ENODEV;
	}

	sunxi_pmc = sunxi_pmc_pek->sunxi_pmc;
	if (!sunxi_pmc->irq) {
		dev_err(&pdev->dev, "PMC-PEK: IRQ not available\n");
		return -EINVAL;
	}

	/* Request IRQs with proper error handling */
	sunxi_pmc_pek->irq_dbr = platform_get_irq_byname(pdev, "PEK_DBR");
	if (sunxi_pmc_pek->irq_dbr < 0) {
		dev_err(&pdev->dev, "No IRQ for PEK_DBR, error=%d\n", sunxi_pmc_pek->irq_dbr);
		return sunxi_pmc_pek->irq_dbr;
	}

	sunxi_pmc_pek->irq_dbf = platform_get_irq_byname(pdev, "PEK_DBF");
	if (sunxi_pmc_pek->irq_dbf < 0) {
		dev_err(&pdev->dev, "No IRQ for PEK_DBF, error=%d\n", sunxi_pmc_pek->irq_dbf);
		return sunxi_pmc_pek->irq_dbf;
	}

	/* Allocate input device */
	sunxi_pmc_pek->input = devm_input_allocate_device(&pdev->dev);
	if (!sunxi_pmc_pek->input) {
		dev_err(&pdev->dev, "Failed to allocate input device\n");
		return -ENOMEM;
	}

	idev = sunxi_pmc_pek->input;

	/* Set device name based on PMC version with null checks */
	if (sunxi_pmc->pmc_data && sunxi_pmc->pmc_data->pmc_version == SUNXI_PMC_V100)
		idev->name = "pmc-pek-v100";
	else
		idev->name = "sunxi_pmc-pek";

	idev->phys = "m1kbd/input2";
	idev->dev.parent = &pdev->dev;

	/* Set input capabilities */
	input_set_capability(idev, EV_KEY, KEY_POWER);
	set_bit(EV_REP, idev->evbit);

	/* Set driver data */
	input_set_drvdata(idev, sunxi_pmc_pek);

	/* Set up DTS parameters */
	sunxi_pmc_dts_param_set(sunxi_pmc_pek);

	/* Request IRQs with devm_* to ensure proper cleanup */
	error = devm_request_any_context_irq(&pdev->dev, sunxi_pmc_pek->irq_dbr, sunxi_pmc_pek_irq, 0,
			     "sunxi_pmc-pek-dbr", idev);
	if (error < 0) {
		dev_err(sunxi_pmc->dev, "Failed to request dbr IRQ#%d: %d\n", sunxi_pmc_pek->irq_dbr, error);
		return error;
	}

	error = devm_request_any_context_irq(&pdev->dev, sunxi_pmc_pek->irq_dbf, sunxi_pmc_pek_irq, 0,
			     "sunxi_pmc-pek-dbf", idev);
	if (error < 0) {
		dev_err(sunxi_pmc->dev, "Failed to request dbf IRQ#%d: %d\n", sunxi_pmc_pek->irq_dbf, error);
		return error;
	}

	/* Register input device */
	error = input_register_device(idev);
	if (error) {
		dev_err(sunxi_pmc->dev, "Can't register input device: %d\n", error);
		return error;
	}

	platform_set_drvdata(pdev, sunxi_pmc_pek);

	return 0;
}

static int sunxi_pmc_pek_remove(struct platform_device *pdev)
{
	struct sunxi_pmc_pek *sunxi_pmc_pek = platform_get_drvdata(pdev);

	if (!sunxi_pmc_pek) {
		return 0;
	}

	/* We don't need to manually unregister the input device since we used devm_ */
	/* input_unregister_device(sunxi_pmc_pek->input); */

	/* Clear driver data */
	platform_set_drvdata(pdev, NULL);

	return 0;
}

static int sunxi_pmc_powerkey_suspend(struct device *dev)
{
	struct platform_device *pdev = to_platform_device(dev);
	struct sunxi_pmc_pek *sunxi_pmc_pek = platform_get_drvdata(pdev);

	if (!sunxi_pmc_pek) {
		return 0;
	}

	/* Disable IRQs that shouldn't wake up the system */
	if (!sunxi_pmc_pek->pk_dts.pmu_powkey_wakeup_rising && sunxi_pmc_pek->irq_dbr >= 0) {
		disable_irq(sunxi_pmc_pek->irq_dbr);
	}

	if (!sunxi_pmc_pek->pk_dts.pmu_powkey_wakeup_falling && sunxi_pmc_pek->irq_dbf >= 0) {
		disable_irq(sunxi_pmc_pek->irq_dbf);
	}

	return 0;
}

static int sunxi_pmc_powerkey_resume(struct device *dev)
{
	struct platform_device *pdev = to_platform_device(dev);
	struct sunxi_pmc_pek *sunxi_pmc_pek = platform_get_drvdata(pdev);

	if (!sunxi_pmc_pek) {
		return 0;
	}

	/* Re-enable IRQs */
	if (!sunxi_pmc_pek->pk_dts.pmu_powkey_wakeup_rising && sunxi_pmc_pek->irq_dbr >= 0) {
		enable_irq(sunxi_pmc_pek->irq_dbr);
	}

	if (!sunxi_pmc_pek->pk_dts.pmu_powkey_wakeup_falling && sunxi_pmc_pek->irq_dbf >= 0) {
		enable_irq(sunxi_pmc_pek->irq_dbf);
	}

	return 0;
}

static const struct dev_pm_ops sunxi_pmc_powerkey_pm_ops = {
	.suspend = sunxi_pmc_powerkey_suspend,
	.resume = sunxi_pmc_powerkey_resume,
};

static struct of_device_id pmc_match_table[] = {
	{ .compatible = "x-powers,pmc-pek" },
	{ /* sentinel */ },
};

static struct platform_driver sunxi_pmc_pek_driver = {
	.probe		= sunxi_pmc_pek_probe,
	.remove		= sunxi_pmc_pek_remove,
	.driver		= {
		.of_match_table = pmc_match_table,
		.name = "pmc-pek",
		.pm = &sunxi_pmc_powerkey_pm_ops,
	},
};
module_platform_driver(sunxi_pmc_pek_driver);

MODULE_VERSION(SUNXI_PMC_PEK_MODULE_VERSION);
MODULE_DESCRIPTION("Sunxi PMC Power Button");
MODULE_AUTHOR("zhangyuanjing <zhangyuanjing@allwinnertech.com>");
MODULE_LICENSE("GPL");
MODULE_ALIAS("platform:sunxi_pmc-pek");
