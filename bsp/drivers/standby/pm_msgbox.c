/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 *
 * Copyright (c) 2025 Allwinner.
 * 2012-05-01 Written by sunny (sunny@allwinnertech.com).
 * 2012-10-01 Written by superm (superm@allwinnertech.com).
 * 2025-10-10 Written by zhangyuanjing (zhangyuanjing@allwinnertech.com).
 * 2026-06-03 Written by chenji (chenji@allwinnertech.com).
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

#include "pm_ops/pm_ops.h"
#include "pm_msgbox.h"

struct pm_msgbox_dev {
	struct device *dev;
	struct mbox_client client;
};

static struct mbox_chan *pm_msgbox_chan;

#define PM_MSGBOX_NAME "pm-msgbox"

#define CHAN_RECV_BUFF_SIZE (20)
#define CHAN_RECV_ACK_TIMEOUT (500)
#define ARISC_MESSAGE_INITIALIZED (0x02)
#define ARISC_MESSAGE_ATTR_SOFTSYN (1 << 0)
#define ARISC_MESSAGE_ATTR_HARDSYN (1 << 1)
#define HEAD_COMBINE(result, type, attr, state) \
	(((u32)result << 24) | ((u32)type << 16) | ((u32)attr << 8) | ((u32)state))

static struct device *parm_dev;
volatile static u32 chan_recv_buff[CHAN_RECV_BUFF_SIZE];
volatile static u32 chan_recv_num;
static DECLARE_COMPLETION(ack_completion);

static void pm_wait_ack_reset(void)
{
	chan_recv_num = 0;
}

static void chan_recv_callback(struct mbox_client *cl, void *mssg)
{
	if (chan_recv_num >= CHAN_RECV_BUFF_SIZE) {
		sunxi_err(NULL, "chan recv buff is full\n");
		return;
	}
	chan_recv_buff[chan_recv_num++] = *(u32 *)mssg;
	complete(&ack_completion);
}

int pm_wait_ack(u8 result, u8 type, u8 attr, u8 state, u16 len, u32 *param)
{
	int32_t ret;
	u32 t_head = HEAD_COMBINE(0, type, attr, state);

	reinit_completion(&ack_completion);

	ret = wait_for_completion_timeout(&ack_completion, msecs_to_jiffies(CHAN_RECV_ACK_TIMEOUT));
	if (!ret) {
		sunxi_err(NULL, "pm_wait_ack timeout\n");
		pm_wait_ack_reset();
		return -ETIMEDOUT;
	}

	if (t_head != chan_recv_buff[0]) {
		sunxi_err(NULL, "pm_wait_ack head error\n");
		pm_wait_ack_reset();
		return -EINVAL;
	}

	return 0;
}
EXPORT_SYMBOL(pm_wait_ack);

int pm_send_msg(u8 result, u8 type, u8 attr, u8 state, u16 len, u32 *param)
{
	u32 i;
	u32 t_head, t_len;

	t_head = HEAD_COMBINE(result, type, attr, state);
	t_len = (u32)len;

	if (mbox_send_message(pm_msgbox_chan, &t_head) < 0) {
		sunxi_err(NULL, "Failed to send message head\n");
		return -1;
	}

	if (mbox_send_message(pm_msgbox_chan, &t_len) < 0) {
		sunxi_err(NULL, "Failed to send message length\n");
		return -1;
	}

	for (i = 0; i < t_len; i++) {
		if (mbox_send_message(pm_msgbox_chan, &param[i]) < 0) {
			sunxi_err(NULL, "Failed to send message body\n");
			return -1;
		}
	}
	return 0;
}
EXPORT_SYMBOL(pm_send_msg);

int pm_send_msg_wait_ack(u16 type, u8 len, u32 *param)
{
	int ret = 0;

	pm_wait_ack_reset();
	ret = pm_send_msg(0, type, ARISC_MESSAGE_ATTR_SOFTSYN, ARISC_MESSAGE_INITIALIZED, len, param);
	if (ret < 0) {
		sunxi_err(NULL, "%s: pm_send_msg failed: %d\n", __func__, ret);
		return ret;
	}

	ret = pm_wait_ack(0, type, ARISC_MESSAGE_ATTR_SOFTSYN, ARISC_MESSAGE_INITIALIZED, len, param);
	if (ret < 0) {
		sunxi_err(NULL, "%s: pm_wait_ack failed: %d\n", __func__, ret);
		return ret;
	}

	return 0;
}
EXPORT_SYMBOL(pm_send_msg_wait_ack);

struct class pm_msgbox_class = {
	.name = "pm_msgbox",
};
EXPORT_SYMBOL(pm_msgbox_class);

static int pm_msgbox_probe(struct platform_device *pdev)
{
	int ret = 0;
	struct pm_msgbox_dev *pm_dev;
	struct device *dev = &pdev->dev;

	pm_dev = devm_kzalloc(&pdev->dev, sizeof(*pm_dev), GFP_KERNEL);
	if (!pm_dev) {
		ret = -ENOMEM;
		goto err_pm_dev;
	}

	pm_dev->dev = &pdev->dev;
	pm_dev->client.rx_callback = chan_recv_callback;
	pm_dev->client.tx_done = NULL;
	pm_dev->client.tx_block = true;
	pm_dev->client.dev = dev;

	pm_msgbox_chan = mbox_request_channel_byname(&pm_dev->client, PM_MSGBOX_NAME);
	if (IS_ERR(pm_msgbox_chan)) {
		ret = PTR_ERR(pm_msgbox_chan);
		pm_msgbox_chan = NULL;
		sunxi_err(NULL, "%s,%d request chan error: %d\n", __func__, __LINE__, ret);
		goto err_request_chan;
	}

	parm_dev = &pdev->dev;
	platform_set_drvdata(pdev, pm_dev);

	ret = class_register(&pm_msgbox_class);
	if (ret) {
		sunxi_err(NULL, "register class failed\n");
		goto err_register_class;
	}

	/* Register all sysfs operations */
	ret = pm_ops_register_all();
	if (ret) {
		sunxi_err(NULL, "register pm ops failed\n");
		class_unregister(&pm_msgbox_class);
		goto err_register_class;
	}

	return 0;

err_register_class:
	if (pm_msgbox_chan) {
		mbox_free_channel(pm_msgbox_chan);
		pm_msgbox_chan = NULL;
	}
err_request_chan:
err_pm_dev:
	return ret;
}

static int pm_msgbox_remove(struct platform_device *pdev)
{
	struct pm_msgbox_dev *pm_dev;

	pm_dev = platform_get_drvdata(pdev);
	if (!pm_dev) {
		sunxi_err(NULL, "%s,%d drvdata is NULL\n", __func__, __LINE__);
		return -EINVAL;
	}

	/* Unregister all sysfs operations */
	pm_ops_unregister_all();

	class_unregister(&pm_msgbox_class);

	if (pm_msgbox_chan) {
		mbox_free_channel(pm_msgbox_chan);
		pm_msgbox_chan = NULL;
	}

	return 0;
}

static void pm_msgbox_shutdown(struct platform_device *pdev)
{
	struct pm_msgbox_dev *pm_dev = platform_get_drvdata(pdev);

	if (!pm_dev) {
		sunxi_err(NULL, "%s,%d drvdata is NULL\n", __func__, __LINE__);
		return;
	}

	sunxi_info(NULL, "pm_msgbox shutdown completed\n");
	return;
}

static struct of_device_id pm_msgbox_ids[] = {
	{ .compatible = "allwinner,sun8iw22-pm-msgbox" },
	{ .compatible = "allwinner,sun252iw1-pm-msgbox" },
	{},
};

static struct platform_driver pm_msgbox_driver = {
	.probe = pm_msgbox_probe,
	.remove = pm_msgbox_remove,
	.shutdown = pm_msgbox_shutdown,
	.driver = {
		.name = "pm_msgbox",
		.owner = THIS_MODULE,
		.of_match_table = pm_msgbox_ids,
	},
};

static int __init pm_msgbox_init(void)
{
	return platform_driver_register(&pm_msgbox_driver);
}

static void __exit pm_msgbox_exit(void)
{
	platform_driver_unregister(&pm_msgbox_driver);
}

late_initcall(pm_msgbox_init);
module_exit(pm_msgbox_exit);

MODULE_DESCRIPTION("PM MSGBOX DRIVER");
MODULE_LICENSE("GPL");
MODULE_AUTHOR("chenji<chenji@allwinnertech.com>");
MODULE_AUTHOR("zhangyuanjing<zhangyuanjing@allwinnertech.com>");
MODULE_VERSION("1.0.6");
