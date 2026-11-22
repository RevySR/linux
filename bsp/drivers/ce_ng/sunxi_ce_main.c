/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2025 Allwinner Technology Co.,Ltd. All rights reserved. */

#include <linux/dmapool.h>
#include "sunxi_ce_hw.h"
#include "sunxi_ce_common.h"
#include "cdev/sunxi_ce_cdev.h"
#include "socket/sunxi_ce_socket.h"

struct sunxi_ce_chip *sunxi_ce_chip;

static int sunxi_ce_clk_get(struct sunxi_ce_chip *ce_dev)
{
	struct platform_device *pdev = ce_dev->pdev;
	int err = 0;

	ce_dev->src_clk = devm_clk_get(&pdev->dev, "src");
	if (IS_ERR_OR_NULL(ce_dev->src_clk)) {
		sunxi_err(ce_dev->dev, "Fail to get src clk\n");
		return PTR_ERR(ce_dev->src_clk);
	}

	ce_dev->mod_clk = devm_clk_get(&pdev->dev, "mod");
	if (IS_ERR_OR_NULL(ce_dev->mod_clk)) {
		sunxi_err(ce_dev->dev, "Fail to get module clk\n");
		err = PTR_ERR(ce_dev->mod_clk);
		goto err0;
	}

	ce_dev->mbus_clk = devm_clk_get(&pdev->dev, "mbus");
	if (IS_ERR_OR_NULL(ce_dev->mbus_clk)) {
		sunxi_err(ce_dev->dev, "Fail to get mbus clk\n");
		err = PTR_ERR(ce_dev->mbus_clk);
		goto err1;
	}

	ce_dev->sys_clk = devm_clk_get(&pdev->dev, "sys");
	if (IS_ERR_OR_NULL(ce_dev->sys_clk)) {
		sunxi_err(ce_dev->dev, "Fail to get ce bus ahb clk\n");
		err = PTR_ERR(ce_dev->sys_clk);
		goto err2;
	}

	ce_dev->reset = devm_reset_control_get(&pdev->dev, "rst_ce_clk");
	if (IS_ERR_OR_NULL(ce_dev->reset)) {
		sunxi_err(ce_dev->dev, "Fail to get reset clk\n");
		err = PTR_ERR(ce_dev->reset);
		goto err3;
	}

	ce_dev->bus_clk = devm_clk_get(&pdev->dev, "bus");
	if (IS_ERR_OR_NULL(ce_dev->bus_clk))
		sunxi_err(ce_dev->dev, "Fail to get ce bus clk\n");

	return 0;

err3:
	devm_clk_put(&pdev->dev, ce_dev->sys_clk);
err2:
	devm_clk_put(&pdev->dev, ce_dev->mbus_clk);
err1:
	devm_clk_put(&pdev->dev, ce_dev->mod_clk);

err0:
	devm_clk_put(&pdev->dev, ce_dev->src_clk);

	return err;
}

static int sunxi_ce_clk_put(struct sunxi_ce_chip *ce_dev)
{
	struct platform_device *pdev = ce_dev->pdev;

	if (!IS_ERR_OR_NULL(ce_dev->bus_clk))
		devm_clk_put(&pdev->dev, ce_dev->bus_clk);
	reset_control_put(ce_dev->reset);
	devm_clk_put(&pdev->dev, ce_dev->sys_clk);
	devm_clk_put(&pdev->dev, ce_dev->mbus_clk);
	devm_clk_put(&pdev->dev, ce_dev->mod_clk);
	devm_clk_put(&pdev->dev, ce_dev->src_clk);

	return 0;
}

static int sunxi_ce_resource_get(struct platform_device *pdev)
{
	struct device_node *pnode = pdev->dev.of_node;
	struct sunxi_ce_chip *ce_dev = platform_get_drvdata(pdev);
	int err = 0;

	ce_dev->base_addr = of_iomap(pnode, 0);
	if (!ce_dev->base_addr) {
		sunxi_err(ce_dev->dev, "Unable to remap IO\n");
		return -ENXIO;
	}

	ce_dev->irq = platform_get_irq(pdev, 0);
	if (ce_dev->irq < 0) {
		sunxi_err(ce_dev->dev, "Failed to get the CE IRQ.\n");
		err = ce_dev->irq;
		goto err0;
	}

	err = sunxi_ce_clk_get(ce_dev);
	if (err)
		goto err0;

	return 0;

err0:
	iounmap(ce_dev->base_addr);

	return err;
}

static int sunxi_ce_resource_put(struct platform_device *pdev)
{
	struct sunxi_ce_chip *ce_dev = platform_get_drvdata(pdev);

	sunxi_ce_clk_put(ce_dev);

	iounmap(ce_dev->base_addr);

	return 0;
}

static int sunxi_ce_clk_init(struct sunxi_ce_chip *ce_dev)
{
	int err ;
	struct device_node *pnode = ce_dev->pdev->dev.of_node;

	/* deassert ce reset */
	if (reset_control_deassert(ce_dev->reset)) {
		sunxi_err(ce_dev->dev, "Couldn't deassert reset\n");
		return -EINVAL;
	}

	/* enable ce bus gating */
	if (!IS_ERR_OR_NULL(ce_dev->bus_clk)) {
		if (clk_prepare_enable(ce_dev->bus_clk)) {
			sunxi_err(ce_dev->dev, "Couldn't enable bus gating\n");
			err = -EINVAL;
			goto err0;
		}
	}

	/* enable ce ahb bus clk */
	if (clk_prepare_enable(ce_dev->sys_clk)) {
		sunxi_err(ce_dev->dev, "Couldn't enable ce sys clk\n");
		err = -EINVAL;
		goto err1;
	}

	/* enable ce mbus clk */
	if (clk_prepare_enable(ce_dev->mbus_clk)) {
		sunxi_err(ce_dev->dev, "Couldn't enable ce mbus clock\n");
		err = -EINVAL;
		goto err2;
	}

	/* set parent clock */
	err = clk_set_parent(ce_dev->mod_clk, ce_dev->src_clk);
	if (err)
		sunxi_err(ce_dev->dev, "Set parent clock fail %d\n", err);

	/* enable ce clock */
	if (clk_prepare_enable(ce_dev->mod_clk)) {
		sunxi_err(ce_dev->dev, "Couldn't enable module clock\n");
		err = -EINVAL;
		goto err3;
	}

	ce_dev->low_power_mode = of_property_read_bool(pnode, "low-power-mode");
	if (ce_dev->low_power_mode)
		sunxi_ce_low_power_enable();

	sunxi_debug(ce_dev->dev, "CE mod_clk%luMHz, src_clk %luMHz\n", clk_get_rate(ce_dev->mod_clk)/1000000,
				clk_get_rate(ce_dev->src_clk)/1000000);

	return 0;

err3:
	clk_disable_unprepare(ce_dev->mbus_clk);
err2:
	clk_disable_unprepare(ce_dev->sys_clk);
err1:
	if (!IS_ERR_OR_NULL(ce_dev->bus_clk))
		clk_disable_unprepare(ce_dev->bus_clk);
err0:
	reset_control_assert(ce_dev->reset);

	return err;
}

static int sunxi_ce_clk_exit(struct sunxi_ce_chip *ce_dev)
{
	clk_disable_unprepare(ce_dev->mod_clk);
	clk_disable_unprepare(ce_dev->mbus_clk);
	clk_disable_unprepare(ce_dev->sys_clk);
	if (!IS_ERR_OR_NULL(ce_dev->bus_clk))
		clk_disable_unprepare(ce_dev->bus_clk);

	reset_control_assert(ce_dev->reset);

	return 0;
}

static int sunxi_ce_hw_init(struct sunxi_ce_chip *ce_dev)
{
	int err = 0;

	err = sunxi_ce_clk_init(ce_dev);
	if (err) {
		sunxi_err(ce_dev->dev, "clk init failed!\n");
		return err;
	}

	err = request_irq(ce_dev->irq, sunxi_ce_irq_handler, 0, SUNXI_CE_NG_DEV_NAME, ce_dev);
	if (err) {
		sunxi_err(ce_dev->dev, "Cannot request IRQ\n");
		goto err0;
	}

	return 0;

err0:
	sunxi_ce_clk_exit(ce_dev);

	return err;
}

static int sunxi_ce_hw_exit(struct sunxi_ce_chip *ce_dev)
{
	free_irq(ce_dev->irq, ce_dev);
	sunxi_ce_clk_exit(ce_dev);

	return 0;
}

static ssize_t sunxi_ce_info_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	struct platform_device *pdev = container_of(dev, struct platform_device, dev);
	struct sunxi_ce_chip *ce_dev = platform_get_drvdata(pdev);

	return scnprintf(buf, PAGE_SIZE,
		"pdev->num_resources = %u\n"
		"pdev->resource.irq = %d\n"
		"CE module clk rate = %ld Mhz\n"
		"IO membase = 0x%px\n",
		pdev->num_resources, ce_dev->irq,
		(clk_get_rate(ce_dev->mod_clk)/1000000), ce_dev->base_addr);
		//TODO debug message
}

static ssize_t sunxi_ce_status_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	//TODO
	return 0;
}
static struct device_attribute sunxi_ce_debug_attr[] = {
	__ATTR(info, S_IRUGO, sunxi_ce_info_show, NULL),
	__ATTR(status, S_IRUGO, sunxi_ce_status_show, NULL),
};

static void sunxi_ce_sysfs_create(struct platform_device *pdev)
{
	int i;

	for (i = 0; i < ARRAY_SIZE(sunxi_ce_debug_attr); i++)
		device_create_file(&pdev->dev, &sunxi_ce_debug_attr[i]);
}

static void sunxi_ce_sysfs_remove(struct platform_device *pdev)
{
	int i;

	for (i = 0; i < ARRAY_SIZE(sunxi_ce_debug_attr); i++)
		device_remove_file(&pdev->dev, &sunxi_ce_debug_attr[i]);
}

static int sunxi_ce_probe(struct platform_device *pdev)
{
	int err;

	if (sunxi_ce_chip)
		sunxi_ce_chip = NULL;

	sunxi_ce_chip = devm_kzalloc(&pdev->dev, sizeof(*sunxi_ce_chip), GFP_KERNEL);
	if (!sunxi_ce_chip) {
		sunxi_err(&pdev->dev, "Unable to allocate sunxi_ce_chip\n");
		return -ENOMEM;
	}

	sunxi_ce_chip->task_pool = dma_pool_create("task_pool", &pdev->dev,
				sizeof(struct sunxi_ce_task), 4, 0);
	if (!sunxi_ce_chip->task_pool) {
		err = -ENOMEM;
		goto err0;
	}

	sunxi_ce_chip->pdev = pdev;
	sunxi_ce_chip->dev = &pdev->dev;

	platform_set_drvdata(pdev, sunxi_ce_chip);

	err = sunxi_ce_resource_get(pdev);
	if (err)
		goto err1;

	err = sunxi_ce_hw_init(sunxi_ce_chip);
	if (err)
		goto err2;

#if IS_ENABLED(CONFIG_AW_CE_NG_SOCKET)
	err = sunxi_ce_socket_register();
	if (err) {
		sunxi_err(sunxi_ce_chip->dev, "socket alg register failed! return %d\n", err);
		goto err3;
	}
#endif

#if IS_ENABLED(CONFIG_AW_CE_NG_CDEV)
	err = sunxi_ce_cdev_register();
	if (err) {
		sunxi_err(sunxi_ce_chip->dev, "cdev register failed! return %d\n", err);
		goto err4;
	}
#endif
	sunxi_ce_sysfs_create(pdev);

	return 0;

#if IS_ENABLED(CONFIG_AW_CE_NG_CDEV)
err4:
#if IS_ENABLED(CONFIG_AW_CE_NG_SOCKET)
	sunxi_ce_socket_unregister();
#endif
#endif

#if IS_ENABLED(CONFIG_AW_CE_NG_SOCKET)
err3:
#endif
	sunxi_ce_hw_exit(sunxi_ce_chip);

err2:
	sunxi_ce_resource_put(pdev);
err1:
	platform_set_drvdata(pdev, sunxi_ce_chip);
	dma_pool_destroy(sunxi_ce_chip->task_pool);
err0:
	devm_kfree(&pdev->dev, sunxi_ce_chip);

	return err;
}

static int sunxi_ce_remove(struct platform_device *pdev)
{
	struct sunxi_ce_chip *ce_dev = platform_get_drvdata(pdev);

	sunxi_ce_sysfs_remove(pdev);
#if IS_ENABLED(CONFIG_AW_CE_NG_CDEV)
	sunxi_ce_cdev_unregister();
#endif
#if IS_ENABLED(CONFIG_AW_CE_NG_SOCKET)
	sunxi_ce_socket_unregister();
#endif
	sunxi_ce_hw_exit(ce_dev);
	sunxi_ce_resource_put(pdev);

	platform_set_drvdata(pdev, NULL);

	return 0;
}

#if IS_ENABLED(CONFIG_PM)
static int sunxi_ce_suspend(struct device *dev)
{
	//TODO

	return 0;
}

static int sunxi_ce_resume(struct device *dev)
{
	int ret = 0;
	//TODO

	return ret;
}

static const struct dev_pm_ops sunxi_ce_dev_pm_ops = {
	.suspend = sunxi_ce_suspend,
	.resume  = sunxi_ce_resume,
};

#define SUNXI_CE_DEV_PM_OPS (&sunxi_ce_dev_pm_ops)
#else
#define SUNXI_CE_DEV_PM_OPS NULL
#endif /* CONFIG_PM */

/* V3.1.0 */
static const struct sunxi_ce_hw_data sunxi_ce_310_data = {
	.huk_bak_mask = 0,
	.lpc_reg_offset = 0xd0,
	.low_power_mask = 0,
	.xts_mode_offset = 0,
};

static const struct of_device_id sunxi_ce_of_match[] = {
		{.compatible = "allwinner,sunxi-ce-ng-310", .data = &sunxi_ce_310_data},
		{},
};
MODULE_DEVICE_TABLE(of, sunxi_ce_of_match);

static struct platform_driver sunxi_ce_driver = {
	.probe   = sunxi_ce_probe,
	.remove  = sunxi_ce_remove,
	.driver = {
		.name	= "sunxi-ce-ng",
		.owner	= THIS_MODULE,
		.pm		= SUNXI_CE_DEV_PM_OPS,
		.of_match_table = sunxi_ce_of_match,
	},
};
module_platform_driver(sunxi_ce_driver);

MODULE_AUTHOR("daiyujie <daiyujie@allwinnertech.com>");
MODULE_VERSION("0.0.4");
MODULE_DESCRIPTION("sunxi CE ng driver");
MODULE_LICENSE("GPL");