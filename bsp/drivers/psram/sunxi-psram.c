// SPDX-License-Identifier: GPL-2.0
/*
 * PSRAM GPIO Pin Reservation Driver for Allwinner V861
 *
 * Reserves PSRAM GPIO pins via pinctrl to prevent other drivers
 * (sdc2, spi0, ncsi, rmii, etc.) from claiming them.
 * PSRAM is initialized by SPL; this driver only holds the pin config.
 *
 * Uses postcore_initcall to run before other platform drivers,
 * ensuring pins are claimed before any conflicting driver probes.
 *
 * Copyright (C) 2024 Allwinner Technology CO., Ltd
 */

#include <linux/module.h>
#include <linux/platform_device.h>
#include <linux/pinctrl/consumer.h>
#include <linux/of.h>

static int sunxi_psram_probe(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;
	struct pinctrl *pctrl;

	pctrl = devm_pinctrl_get_select_default(dev);
	if (IS_ERR(pctrl)) {
		dev_warn(dev, "Failed to claim PSRAM pinctrl: %ld\n",
			 PTR_ERR(pctrl));
		return PTR_ERR(pctrl);
	}

	dev_info(dev, "PSRAM GPIO pins reserved successfully\n");
	return 0;
}

static const struct of_device_id sunxi_psram_dt_ids[] = {
	{ .compatible = "allwinner,sunxi-psram" },
	{ /* sentinel */ },
};
MODULE_DEVICE_TABLE(of, sunxi_psram_dt_ids);

static struct platform_driver sunxi_psram_driver = {
	.probe = sunxi_psram_probe,
	.driver = {
		.name = "sunxi-psram",
		.of_match_table = sunxi_psram_dt_ids,
	},
};

static int __init sunxi_psram_init(void)
{
	return platform_driver_register(&sunxi_psram_driver);
}
postcore_initcall(sunxi_psram_init);

static void __exit sunxi_psram_exit(void)
{
	platform_driver_unregister(&sunxi_psram_driver);
}
module_exit(sunxi_psram_exit);

MODULE_LICENSE("GPL v2");
MODULE_VERSION("1.0.0");
MODULE_AUTHOR("zhangyuanjing@allwinnertech.com");
MODULE_DESCRIPTION("PSRAM GPIO Pin Reservation Driver for Allwinner");
