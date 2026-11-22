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

#include <sunxi-log.h>
#include <linux/module.h>
#include <linux/device.h>
#include <linux/suspend.h>
#include <asm/io.h>
#include <linux/mailbox_client.h>
#include <linux/platform_device.h>
#include <linux/delay.h>
#include <linux/completion.h>
#include <linux/of.h>
#include <linux/of_platform.h>
#include <linux/of_address.h>

#include "../pm_msgbox.h"

#include "pm_param.h"

/* Define rproc_param device structure with integrated baremetal_info */
struct pm_param_dev {
	struct device *dev;
	struct pm_param_ops *param_ops;
};

static struct pm_param_dev *rproc_param_dev;

#define PM_RPROC_PARAM_NAME "pm-rproc-param"

int pm_send_pm_standby_param(void)
{
	if (rproc_param_dev && rproc_param_dev->param_ops) {
		return rproc_param_dev->param_ops->send_pm_standby_param();
	}
	return -ENODEV;
}
EXPORT_SYMBOL(pm_send_pm_standby_param);

/* Default probe implementation */
static int default_pm_param_probe(struct platform_device *pdev)
{
	sunxi_err(NULL, "Not implementation for probe standby parameters");
	return 0;
}

/* Default remove implementation */
static void default_pm_param_remove(struct platform_device *pdev)
{
	sunxi_err(NULL, "Not implementation for remove standby parameters");
}

/* Default send_pm_standby_param implementation */
static int default_send_pm_standby_param(void)
{
	sunxi_err(NULL, "Not implementation for sending standby parameters");
	return 0;
}

/* Default pm_param_ops structure */
static struct pm_param_ops default_pm_param_ops = {
	.name = "default-standby-param",
	.probe = default_pm_param_probe,
	.remove = default_pm_param_remove,
	.send_pm_standby_param = default_send_pm_standby_param,
};

/* External references to different platform implementations */
extern struct pm_param_ops sun252iw1_pm_param_ops;

static const struct of_device_id pm_param_ids[] = {
	{ .compatible = "allwinner,standby-param", .data = &default_pm_param_ops },
	{ .compatible = "allwinner,sun252iw1-standby-param", .data = &sun252iw1_pm_param_ops },
	{},
};
MODULE_DEVICE_TABLE(of, pm_param_ids);

static int pm_param_probe(struct platform_device *pdev)
{
	struct pm_param_dev *dev;
	const struct of_device_id *of_id;
	int ret = 0;

	/* Allocate device structure */
	dev = devm_kzalloc(&pdev->dev, sizeof(*dev), GFP_KERNEL);
	if (!dev) {
		return -ENOMEM;
	}

	dev->dev = &pdev->dev;

	/* Determine the compatible hardware and select the appropriate ops */
	of_id = of_match_device(pm_param_ids, &pdev->dev);
	if (!of_id) {
		return -ENODEV;
	}

	/* Use data field to get the corresponding pm_param_ops */
	dev->param_ops = (struct pm_param_ops *)of_id->data;
	if (!dev->param_ops) {
		sunxi_info(NULL, "No specific pm_param_ops found, using default");
		dev->param_ops = &default_pm_param_ops;
	}

	/* Call the specific probe function */
	ret = dev->param_ops->probe(pdev);
	if (ret) {
		sunxi_err(NULL, "Failed to probe device: %d", ret);
		goto err;
	}

	platform_set_drvdata(pdev, dev);
	rproc_param_dev = dev;

	sunxi_debug(NULL, "pm_param device probed successfully for %s", dev->param_ops->name);
	return 0;

err:
	return ret;
}

static int pm_param_remove(struct platform_device *pdev)
{
	struct pm_param_dev *dev = platform_get_drvdata(pdev);

	if (dev) {
		/* Call the specific remove function */
		if (dev->param_ops && dev->param_ops->remove) {
			dev->param_ops->remove(pdev);
		} else {
			default_pm_param_remove(pdev);
		}

		platform_set_drvdata(pdev, NULL);
	}

	sunxi_debug(NULL, "pm_param device removed");
	return 0;
}

#if IS_ENABLED(CONFIG_PM)
static int pm_param_suspend(struct device *dev)
{
	struct platform_device *pdev = to_platform_device(dev);
	struct pm_param_dev *pm_dev = platform_get_drvdata(pdev);

	if (!pm_dev) {
		sunxi_err(NULL, "%s,%d drvdata is NULL\n", __func__, __LINE__);
		return -EINVAL;
	}

	pm_send_pm_standby_param();

	sunxi_debug(NULL, "pm_param suspend completed\n");
	return 0;
}

static int pm_param_resume(struct device *dev)
{
	struct platform_device *pdev = to_platform_device(dev);
	struct pm_param_dev *pm_dev = platform_get_drvdata(pdev);

	if (!pm_dev) {
		sunxi_err(NULL, "%s,%d drvdata is NULL\n", __func__, __LINE__);
		return -EINVAL;
	}

	sunxi_debug(NULL, "pm_param resume completed\n");
	return 0;
}

static const struct dev_pm_ops pm_param_pm_ops = {
	.suspend = pm_param_suspend,
	.resume = pm_param_resume,
};
#endif /* CONFIG_PM */

static void pm_param_shutdown(struct platform_device *pdev)
{
	struct pm_param_dev *dev = platform_get_drvdata(pdev);

	if (!dev) {
		sunxi_err(NULL, "%s,%d drvdata is NULL\n", __func__, __LINE__);
		return;
	}

	pm_send_pm_standby_param();
	sunxi_debug(NULL, "pm_param shutdown completed\n");
	return;
}

static struct platform_driver pm_param_driver = {
	.probe = pm_param_probe,
	.remove = pm_param_remove,
	.shutdown = pm_param_shutdown,
	.driver = {
		.name = PM_RPROC_PARAM_NAME,
		.owner = THIS_MODULE,
		.of_match_table = pm_param_ids,
#if IS_ENABLED(CONFIG_PM)
		.pm = &pm_param_pm_ops,
#endif
	},
};
module_platform_driver(pm_param_driver);

MODULE_LICENSE("GPL v2");
MODULE_AUTHOR("zhangyuanjing <zhangyuanjing@allwinnertech.com>");
MODULE_DESCRIPTION("Allwinner PM Param Driver");
MODULE_VERSION("1.0.1");
