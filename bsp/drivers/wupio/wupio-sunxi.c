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

/* #define DEBUG */
#include <sunxi-log.h>
#include <sunxi-gpio.h>
#include <wupio-sunxi.h>
#include <linux/delay.h>
#include <linux/err.h>
#include <linux/init.h>
#include <linux/interrupt.h>
#include <linux/io.h>
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/of.h>
#include <linux/of_device.h>
#include <linux/platform_device.h>
#include <linux/types.h>
#include <linux/version.h>
#include <linux/pm_wakeirq.h>
#include <linux/gpio/consumer.h>
#include <linux/of_gpio.h>
#include <asm/sbi.h>
#include "platform/wupio-platform.h"

struct sunxi_wupio_dev *wupio_dev;

static void __iomem *map_wupio_base(struct device *dev)
{
	u32 count;
	u32 base, size;
	struct device_node *np = dev->of_node;
	const __be32 *wupio_reg;

	wupio_reg = of_get_property(np, "reg", &count);
	if (!wupio_reg) {
		/* Fall back to "wupio_reg" for backward compatibility */
		wupio_reg = of_get_property(np, "wupio_reg", &count);
		if (!wupio_reg) {
			sunxi_err(dev, "Could not find reg or wupio_reg property\n");
			return NULL;
		}
	}

	if (count < sizeof(u32) * 4) {
		sunxi_err(dev, "Invalid reg property size\n");
		return NULL;
	}

	base = be32_to_cpu(wupio_reg[1]);
	size = be32_to_cpu(wupio_reg[3]);

	if (base == 0 || size == 0) {
		sunxi_err(dev, "Invalid reg property values (base=%#x, size=%#x)\n", base, size);
		return NULL;
	} else {
		sunxi_debug(dev, "wupio base addr:0x%x\n", base);
	}

	return ioremap(base, size);
}

/* Interrupt Sevice Routine */
static irqreturn_t sunxi_wupio_isr(int irq, void *data)
{
	struct sunxi_wupio_dev *wupio_dev = (struct sunxi_wupio_dev *)data;
	wupio_dev->ops->handle_wakeio_detection(wupio_dev);
	return IRQ_HANDLED;
}

static void sunxi_wupio_share_io_suspend(struct wakeup_pin *pin)
{
#if IS_ENABLED(CONFIG_AW_WUPIO_SAVE_PININFO)
	pin->share_io_info.share_io_save_mux = wupio_dev->ops->get_mux(pin->ionum);
	pin->share_io_info.share_io_save_pul = wupio_dev->ops->get_pul(pin->ionum);
	sunxi_info(wupio_dev->dev, "wupio share info get mux = %d, pul = %d\n", pin->share_io_info.share_io_save_mux,
		   pin->share_io_info.share_io_save_pul);
#endif
}

static void sunxi_wupio_share_io_resume(struct wakeup_pin *pin)
{
#if IS_ENABLED(CONFIG_AW_WUPIO_SAVE_PININFO)
	wupio_dev->ops->set_mux(pin->ionum, pin->share_io_info.share_io_save_mux);
	wupio_dev->ops->set_pul(pin->ionum, pin->share_io_info.share_io_save_pul);
	sunxi_info(wupio_dev->dev, "wupio share info set mux = %d, pul = %d\n", pin->share_io_info.share_io_save_mux,
		   pin->share_io_info.share_io_save_pul);
#endif
}

static int sunxi_wupio_set(struct wakeup_pin *pin)
{
	int ret = 0;
	u8 edge_mode;

	/* 1. set gpio as input */
	if (pin->share_io) { /* for share-io, use wupio gpio ionum set */
#if IS_ENABLED(CONFIG_AW_WUPIO_SAVE_PININFO)
		wupio_dev->ops->set_mux(pin->ionum, WUPIO_SUSPEND_GPIO_INPUT);
		wupio_dev->ops->set_pul(pin->ionum, WUPIO_SUSPEND_GPIO_PULL_NONE);
		sunxi_info(wupio_dev->dev, "wupio share io set to wupio, mux = %d, pul = %d\n",
			   pin->share_io_info.share_io_save_mux, pin->share_io_info.share_io_save_pul);
#else
		ret = gpio_direction_input(pin->ionum);
		if (ret) {
			sunxi_err(wupio_dev->dev, "Could not set wupio share io to input\n");
			return ret;
		}
#endif
	} else {
		if (!pin->gpio) {
			sunxi_err(wupio_dev->dev, "Could not get wupio gpio desc! Please check dts\n");
			return -EINVAL;
		}
		ret = gpiod_direction_input(pin->gpio);
		if (ret)
			return ret;
	}

	/* 2. set edge mode */
	if (strcmp(pin->edge_mode, "positive") == 0)
		edge_mode = WUPIO_POSITIVE_EDGE;
	else
		edge_mode = WUPIO_NEGATIVE_EDGE;
	wupio_dev->ops->set_edge_mode(wupio_dev, pin->wupio_index, edge_mode);

	/* 3. set debounce:clk_sel and debc_cycles */
	wupio_dev->ops->set_debounce(wupio_dev, pin->wupio_index, pin->clk_src, edge_mode, pin->debounce_us);

	/* 4. enable io hold */
	wupio_dev->ops->hold_control(wupio_dev, pin->wupio_index, WUPIO_HOLD_ENABLE);

	/* 5. enable wakeup interrupt */
	wupio_dev->ops->enable_interrupt(wupio_dev, WUPIO_INTERRUPT_ENABLE);

	/* 6. enable io detection */
	wupio_dev->ops->detection_enable(wupio_dev, pin->wupio_index, WUPIO_DETECTION_ENABLE);

	return 0;
}

static void sunxi_wupio_share_set_disable(int wupio_index)
{
	/* 1. disable io detection */
	wupio_dev->ops->detection_enable(wupio_dev, wupio_index, WUPIO_DETECTION_DISABLE);
	/* 2. disable io hold */
	wupio_dev->ops->hold_control(wupio_dev, wupio_index, WUPIO_HOLD_DISABLE);
}

static int sunxi_wupio_init_set_pins(int is_resume)
{
	int i;
	struct wakeup_pin *pin;

	for (i = 0; i < wupio_dev->num_pins; i++) {
		pin = &wupio_dev->pins[i];
		/* Set default disable for share_io when poweroff and ultra standby */
		if (pin->share_io) {
			sunxi_wupio_share_set_disable(pin->wupio_index);
			if (is_resume == WAKEIO_PROCESS_RESUME) {
				sunxi_wupio_share_io_resume(pin);
			}
			continue;
		}

		if (sunxi_wupio_set(pin)) {
			sunxi_err(wupio_dev->dev, "wakeup io %s: set pins failed\n", pin->name);
			return -EINVAL;
		} else {
			sunxi_debug(wupio_dev->dev, "sunxi_wupio_set sucess\n");
		}
	}

	return 0;
}

static const struct of_device_id sunxi_wupio_dt_ids[] = {
#if IS_ENABLED(CONFIG_ARCH_SUN300IW1)
	{ .compatible = "allwinner,sun300iw1-wupio", .data = &sun300iw1_wupio_platform_ops },
#endif
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	{ .compatible = "allwinner,sun252iw1-wupio", .data = &sun252iw1_wupio_platform_ops },
#endif
	{},
};

static int count_wakeup_pins(struct device_node *parent_node)
{
	int count = 0;
	struct device_node *child_node;

	for_each_child_of_node (parent_node, child_node) {
		if (of_node_name_eq(child_node, "wakeup_pins")) {
			count = of_get_child_count(child_node);
			break;
		}
	}

	return count;
}

static int sunxi_wupio_probe(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;
	struct device_node *np = dev->of_node;
	const struct of_device_id *of_id;
	struct wakeup_pin *pin;
	int err, i = 0;
	struct device_node *pin_node, *wakeup_pins_node;

	if (wupio_dev) {
		kfree(wupio_dev);
		wupio_dev = NULL;
	}

	wupio_dev = devm_kzalloc(dev, sizeof(*wupio_dev), GFP_KERNEL);
	if (!wupio_dev)
		return -ENOMEM;

	of_id = of_match_device(sunxi_wupio_dt_ids, dev);
	if (!of_id) {
		sunxi_err(dev, "of_match_device() failed\n");
		return -EINVAL;
	}

	wupio_dev->dev = dev;
	wupio_dev->wupio_base = map_wupio_base(dev);
	wupio_dev->irq = platform_get_irq(pdev, 0);
	wupio_dev->ops = of_id->data;

	if (!wupio_dev->wupio_base) {
		sunxi_err(dev, "Failed to map wupio base address\n");
		return -ENOMEM;
	}

	if (wupio_dev->irq < 0) {
		err = wupio_dev->irq;
		return err;
	}
	/* Count number of wakeup pins */
	wupio_dev->num_pins = count_wakeup_pins(np);
	if (wupio_dev->num_pins <= 0) {
		sunxi_err(dev, "No wakeup pins found\n");
		return -ENODEV;
	}
	/* Allocate memory for wakeup pins */
	wupio_dev->pins = devm_kzalloc(dev, wupio_dev->num_pins * sizeof(struct wakeup_pin), GFP_KERNEL);
	if (!wupio_dev->pins)
		return -ENOMEM;

	wakeup_pins_node = of_get_child_by_name(np, "wakeup_pins");
	if (!wakeup_pins_node) {
		sunxi_err(dev, "No wakeup_pins node found\n");
		return -ENODEV;
	}
	/* Get wakeup pins config info */
	for_each_child_of_node (wakeup_pins_node, pin_node) {
		const char *node_name;
		pin = &wupio_dev->pins[i++];
		node_name = of_node_full_name(pin_node);
		if (node_name != NULL) {
			strlcpy(pin->name, node_name, sizeof(pin->name));
		}

		pin->ionum = of_get_named_gpio(pin_node, "gpio_info", 0);
		if (pin->ionum < 0) {
			sunxi_err(dev, "Failed to get ionum\n");
			return -EFAULT;
		}

		pin->share_io = of_property_read_bool(pin_node, "share-io");
		if (pin->share_io == 0) {
			pin->gpio = gpio_to_desc(pin->ionum);
			if (!pin->gpio) {
				sunxi_err(dev, "Failed to get gpio desc\n");
				return -EINVAL;
			}
		} else {
			pin->gpio = NULL;
			sunxi_info(dev, "pin %s is share_io\n", pin->name);
		}

		pin->wupio_index = wupio_dev->ops->gpio_num_to_wupio_index(pin->ionum);
		sunxi_debug(dev, "wupio_index is %d\n", pin->wupio_index);

		pin->edge_mode = of_get_property(pin_node, "edge_mode", NULL);
		sunxi_debug(dev, "edge_mode:%s\n", pin->edge_mode);
		if (!pin->edge_mode) {
			sunxi_err(dev, "Failed to get edge_mode property\n");
			return -EINVAL;
		}

		err = of_property_read_u32(pin_node, "clk_src", &pin->clk_src);
		sunxi_debug(dev, "clk_src:%d\n", pin->clk_src);
		if (err < 0) {
			sunxi_err(dev, "Failed to get clk_src property\n");
			return -EINVAL;
		}

		err = of_property_read_u32(pin_node, "debounce_us", &pin->debounce_us);
		sunxi_debug(dev, "debounce_us:%d\n", pin->debounce_us);
		if (err < 0) {
			sunxi_err(dev, "Failed to get debounce_us property\n");
			return -EINVAL;
		}
	}

	err = devm_request_irq(dev, wupio_dev->irq, sunxi_wupio_isr, 0, dev_name(dev), wupio_dev);
	if (err) {
		sunxi_err(dev, "Could not request wupio irq\n");
		return -1;
	} else {
		sunxi_debug(dev, "devm_request_irq success\n");
	}

	if (of_property_read_bool(np, "wakeup-source")) {
		device_init_wakeup(dev, true);
		/* enable wakeup source before suspend_noirq callback */
		dev_pm_set_wake_irq(dev, wupio_dev->irq);
	}

	platform_set_drvdata(pdev, wupio_dev);

	err = sunxi_wupio_init_set_pins(WAKEIO_PROCESS_INIT);
	if (err) {
		sunxi_err(dev, "wupio set pins error\n");
		return EINVAL;
	}

	sunxi_info(dev, "sunxi wupio probe success\n");

	return err;
}

static int sunxi_wupio_remove(struct platform_device *pdev)
{
	int i;

	struct sunxi_wupio_dev *wdev = platform_get_drvdata(pdev);

	for (i = 0; i < wdev->ops->wupio_count; i++) {
		/* 1. disable io detection */
		wdev->ops->detection_enable(wdev, i, WUPIO_DETECTION_DISABLE);
		/* 2. disable io hold */
		wdev->ops->hold_control(wdev, i, WUPIO_HOLD_DISABLE);
	}
	/* 3. disable wakeup interrupt */
	wdev->ops->enable_interrupt(wdev, WUPIO_INTERRUPT_DISABLE);

	return 0;
}

static int sunxi_wupio_set_wupio_num(void)
{
	u8 wupio_index;
	int i, ret, gpio_num;
	struct wakeup_pin *pin;

	for (i = 0; i < wupio_dev->num_pins; i++) {
		pin = &wupio_dev->pins[i];

		/* if wupio is share io, we enable it in here */
		if (pin->share_io) {
			wupio_index = pin->wupio_index;
			/* Save current pin config */
			sunxi_wupio_share_io_suspend(pin);
			/* Set for wupio */
			sunxi_wupio_set(pin);
		} else {
			if (!pin->gpio) {
				sunxi_err(wupio_dev->dev, "Could not get wupio gpio desc! Please check dts\n");
				return -EINVAL;
			}
			gpio_num = desc_to_gpio(pin->gpio);
			ret = wupio_dev->ops->gpio_num_to_wupio_index(gpio_num);
			if (ret < 0) {
				sunxi_err(wupio_dev->dev, "Could not get wupio index! Please check dts\n");
				return ret;
			}
			wupio_index = (u8)ret;
		}
		sunxi_info(wupio_dev->dev, "Set wupio %d info for pm\n", wupio_index);
		wupio_dev->ops->wupio_set_wupio_num(wupio_index);
	}

	return 0;
}

#if IS_ENABLED(CONFIG_PM)
static int sunxi_wupio_suspend(struct device *dev)
{
	wupio_dev->ops->handle_wakeio_detection(wupio_dev);
	return sunxi_wupio_set_wupio_num();
}

static int sunxi_wupio_resume(struct device *dev)
{
	wupio_dev->ops->handle_wakeio_detection(wupio_dev);
	return sunxi_wupio_init_set_pins(WAKEIO_PROCESS_RESUME);
}

static struct dev_pm_ops wupio_pm_ops = {
	.suspend_noirq = sunxi_wupio_suspend,
	.resume_noirq = sunxi_wupio_resume,
};
#endif /* CONFIG_PM */

static void sunxi_wupio_shutdown(struct platform_device *pdev)
{
	sunxi_wupio_set_wupio_num();
	return;
}

static struct platform_driver sunxi_wupio_driver = {
	.probe    = sunxi_wupio_probe,
	.remove   = sunxi_wupio_remove,
	.shutdown = sunxi_wupio_shutdown,
	.driver   = {
		.name  = "sunxi_wupio",
		.owner = THIS_MODULE,
#if IS_ENABLED(CONFIG_PM)
		.pm = &wupio_pm_ops,
#endif
		.of_match_table = sunxi_wupio_dt_ids,
	},
};

static int __init sunxi_wupio_init(void)
{
	int err;

	err = platform_driver_register(&sunxi_wupio_driver);
	if (err)
		sunxi_err(NULL, "register sunxi wupio failed\n");

	return err;
}
module_init(sunxi_wupio_init);

static void __exit sunxi_wupio_exit(void)
{
	platform_driver_unregister(&sunxi_wupio_driver);
}
module_exit(sunxi_wupio_exit);

MODULE_DESCRIPTION("sunxi wupio driver");
MODULE_AUTHOR("luwinkey <luwinkey@allwinnertech.com>");
MODULE_LICENSE("GPL v2");
MODULE_VERSION("1.0.4");
