/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs TVIN System Driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */

#include <linux/module.h>
#include <linux/platform_device.h>
#include <linux/of.h>
#include <linux/of_address.h>
#include <linux/of_irq.h>
#include <linux/clk.h>
#include <linux/clk-provider.h>
#include <linux/reset.h>
#include <linux/io.h>
#include <linux/version.h>
#include "sunxi_tvin_sys.h"

struct tvin_sys_data {
	unsigned int id;
};

struct sunxi_tvin_sys_drv {
	struct device *dev;
	void __iomem *reg_base;
	struct clk *tvin_sys_clk;
	struct reset_control *tvin_sys_rst;
	const struct tvin_sys_data *tvin_data;
	atomic_t reset_ref_count;
	bool probe_success;
};

int sunxi_tvin_sys_clk_enable(struct platform_device *pdev_tvin_sys_top)
{
	struct device *tvin_sys_top = &pdev_tvin_sys_top->dev;
	struct sunxi_tvin_sys_drv *drv;
	int ref_count = 0, ret = 0;

	tvin_inf("[TVIN] %s start\n", __func__);

	if (!pdev_tvin_sys_top) {
		tvin_err("tvin_pdev is ERROR or NULL!\n");
		return -EINVAL;
	}

	drv = dev_get_drvdata(tvin_sys_top);
	if (!tvin_sys_top || !drv) {
		tvin_err("tvin_sys_top is ERROR or NULL!\n");
		return -EINVAL;
	}

	/* Enable clock */
	if (!IS_ERR_OR_NULL(drv->tvin_sys_clk)) {
		if (clk_prepare_enable(drv->tvin_sys_clk)) {
			tvin_err("clk_bus_tvin_sys_ahb enable failed!\n");
			return -EINVAL;
		}
	}

	/* Deassert reset */
	if (!IS_ERR_OR_NULL(drv->tvin_sys_rst)) {
		ref_count = atomic_inc_return(&drv->reset_ref_count);
		if (ref_count == 1)
			ret = reset_control_deassert(drv->tvin_sys_rst);
	}
	if (ret) {
		tvin_err("rst_bus_tvin deassert failed!\n");
		atomic_dec(&drv->reset_ref_count);
		return -EINVAL;
	}

	return 0;
}
EXPORT_SYMBOL(sunxi_tvin_sys_clk_enable);

int sunxi_tvin_sys_clk_disable(struct platform_device *pdev_tvin_sys_top)
{
	struct device *tvin_sys_top = &pdev_tvin_sys_top->dev;
	struct sunxi_tvin_sys_drv *drv;
	int ref_count = 0, ret = 0;

	if (!pdev_tvin_sys_top) {
		tvin_err("tvin_pdev is ERROR or NULL!\n");
		return -EINVAL;
	}

	drv = dev_get_drvdata(tvin_sys_top);
	if (!tvin_sys_top || !drv) {
		tvin_err("tvin_sys_top is ERROR or NULL!\n");
		return -EINVAL;
	}

	if (!IS_ERR_OR_NULL(drv->tvin_sys_clk))
		clk_disable_unprepare(drv->tvin_sys_clk);

	if (!IS_ERR_OR_NULL(drv->tvin_sys_rst)) {
		ref_count = atomic_dec_return(&drv->reset_ref_count);
		if (!ref_count)
			ret = reset_control_assert(drv->tvin_sys_rst);
	}
	if (ref_count < 0)
		atomic_set(&drv->reset_ref_count, 0);
	if (ret) {
		tvin_err("rst_bus_tvin assert failed!\n");
		atomic_inc(&drv->reset_ref_count);
		return -EINVAL;
	}
	/* tvin_inf("Reset still in use, ref_count=%d\n", ref_count);	*/

	return 0;
}
EXPORT_SYMBOL(sunxi_tvin_sys_clk_disable);

/*
 * sunxi_tvin_sys_check_status - Check if TVIN system driver is ready
 * @tvin_sys_top: TVIN system device
 *
 * Returns 0 if driver is ready, -EINVAL if not probed or resources not ready
 */
static int sunxi_tvin_sys_check_status(struct device *tvin_sys_top)
{
	struct sunxi_tvin_sys_drv *drv;

	if (!tvin_sys_top) {
		tvin_err("tvin_sys_top device is NULL\n");
		return -EINVAL;
	}

	drv = dev_get_drvdata(tvin_sys_top);
	if (!drv) {
		tvin_err("driver data not found\n");
		return -EINVAL;
	}

	if (!drv->probe_success) {
		tvin_err("driver not probed successfully\n");
		return -EINVAL;
	}

	if (!drv->reg_base) {
		tvin_err("register base not mapped\n");
		return -EINVAL;
	}

	if (IS_ERR_OR_NULL(drv->tvin_sys_clk) ||
	    !__clk_is_enabled(drv->tvin_sys_clk)) {
		tvin_err("clk enable not successfully\n");
		return -EINVAL;
	}

	if (IS_ERR_OR_NULL(drv->tvin_sys_rst) ||
	    reset_control_status(drv->tvin_sys_rst)) {
		tvin_err("tvin_sys_rst reset not successfully\n");
		return -EINVAL;
	}

	return 0;
}

/**
 * sunxi_tvin_sys_hrc_enable_safe - Safely enable/disable HRC mbus module
 * @tvin_sys_top: TVIN system device
 * @en: enable/disable flag
 *
 * Returns 0 if successful, error code if failed
 */
int sunxi_tvin_sys_hrc_enable(struct platform_device *pdev_tvin_sys_top, u32 en)
{
	int ret;
	struct device *tvin_sys_top = &pdev_tvin_sys_top->dev;

	if (!pdev_tvin_sys_top) {
		tvin_err("tvin_pdev is ERROR or NULL!\n");
		return -EINVAL;
	}

	ret = sunxi_tvin_sys_check_status(tvin_sys_top);
	if (ret)
		return ret;

	return tvin_sys_hrc_enable(en);
}
EXPORT_SYMBOL(sunxi_tvin_sys_hrc_enable);

/**
 * sunxi_tvin_sys_csi_enable_safe - Safely enable/disable CSI mbus module
 * @tvin_sys_top: TVIN system device
 * @en: enable/disable flag
 *
 * Returns 0 if successful, error code if failed
 */
int sunxi_tvin_sys_csi_enable(struct platform_device *pdev_tvin_sys_top, u32 en)
{
	int ret;
	struct device *tvin_sys_top = &pdev_tvin_sys_top->dev;

	if (!pdev_tvin_sys_top) {
		tvin_err("tvin_pdev is ERROR or NULL!\n");
		return -EINVAL;
	}

	ret = sunxi_tvin_sys_check_status(tvin_sys_top);
	if (ret)
		return ret;

	return tvin_sys_csi_enable(en);
}
EXPORT_SYMBOL(sunxi_tvin_sys_csi_enable);

static int sunxi_tvin_sys_probe(struct platform_device *pdev)
{
	struct sunxi_tvin_sys_drv *drv;
	struct device *dev = &pdev->dev;
	struct resource *res;
	int ret;

	drv = devm_kzalloc(&pdev->dev, sizeof(*drv), GFP_KERNEL);
	if (!drv)
		return -ENOMEM;

	tvin_inf("[TVIN] %s start\n", __func__);
	drv->dev = dev;
	/* Get device index */
	/* drv->tvin_data = of_device_get_match_data(dev);	*/
	drv->tvin_data = device_get_match_data(dev);

	/* Get IO resource */
	res = platform_get_resource(pdev, IORESOURCE_MEM, drv->tvin_data->id);
	if (!res) {
		dev_err(&pdev->dev, "Failed to get IO resource\n");
		return -ENODEV;
	}

	/* Map registers */
	drv->reg_base = devm_ioremap_resource(&pdev->dev, res);
	if (IS_ERR(drv->reg_base)) {
		dev_err(&pdev->dev, "Failed to map registers\n");
		return PTR_ERR(drv->reg_base);
	}

	/* Get clock */
	drv->tvin_sys_clk = devm_clk_get(&pdev->dev, "clk_bus_tvin_sys_ahb");
	if (IS_ERR(drv->tvin_sys_clk)) {
		dev_err(&pdev->dev, "Failed to get clock\n");
		return PTR_ERR(drv->tvin_sys_clk);
	}

	/* Get reset control */
	drv->tvin_sys_rst = devm_reset_control_get(&pdev->dev, "rst_bus_tvin");
	if (IS_ERR(drv->tvin_sys_rst)) {
		dev_err(&pdev->dev, "Failed to get reset control\n");
		return PTR_ERR(drv->tvin_sys_rst);
	}

	/* Set register base for hardware layer */
	ret = tvin_sys_set_reg_base(drv->tvin_data->id, (uintptr_t)drv->reg_base);
	if (ret) {
		dev_err(&pdev->dev, "Failed to set register base\n");
		return ret;
	}

	atomic_set(&drv->reset_ref_count, 0);
	dev_set_drvdata(dev, drv);
	platform_set_drvdata(pdev, drv);
	drv->probe_success = true;

	/*	sunxi_tvin_sys_clk_enable(pdev);	*/

	dev_info(&pdev->dev, "TVIN System driver probed done\n");

	return 0;
}

static int sunxi_tvin_sys_remove(struct platform_device *pdev)
{
	struct sunxi_tvin_sys_drv *drv = platform_get_drvdata(pdev);

	if (!drv)
		return -ENOMEM;

	sunxi_tvin_sys_clk_disable(pdev);

	drv->probe_success = false;
	dev_info(&pdev->dev, "TVIN System driver removed\n");

	return 0;
}

static const struct tvin_sys_data tvin_data = {
	.id = 0,
};

static const struct of_device_id sunxi_tvin_sys_of_match[] = {
	{ .compatible = "allwinner,sunxi-tvin-sys", .data = &tvin_data},
	{},
};
MODULE_DEVICE_TABLE(of, sunxi_tvin_sys_of_match);

static struct platform_driver sunxi_tvin_sys_driver = {
	.probe = sunxi_tvin_sys_probe,
	.remove = sunxi_tvin_sys_remove,
	.driver = {
		.name = "sunxi-tvin-sys",
		.of_match_table = sunxi_tvin_sys_of_match,
	},
};

static int __init sunxi_tvin_sys_init(void)
{
    return platform_driver_register(&sunxi_tvin_sys_driver);
}

static void __exit sunxi_tvin_sys_exit(void)
{
    platform_driver_unregister(&sunxi_tvin_sys_driver);
}

arch_initcall(sunxi_tvin_sys_init);
module_exit(sunxi_tvin_sys_exit);

MODULE_VERSION("1.0.0");
MODULE_LICENSE("GPL");
MODULE_AUTHOR("Allwinner Technology");
MODULE_DESCRIPTION("Allwinner TVIN System Driver");
