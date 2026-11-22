/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
* Allwinner rpmsg-sunxi_drm driver.
*
* Copyright(c) 2022-2027 Allwinnertech Co., Ltd.
*
* This file is licensed under the terms of the GNU General Public
* License version 2.  This program is licensed "as is" without any
* warranty of any kind, whether express or implied.
*/
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/rpmsg.h>
#include <linux/workqueue.h>
#include <linux/slab.h>
#include <linux/remoteproc.h>
#include <linux/timer.h>
#include <linux/types.h>
#include "sunxi_drm_rpmsg.h"

#define RPMSG_SERVICE_NAME		"sunxi,rpmsg_drm_amp"
#define DRM_RPMSG_PACKET_MAGIC  (0x47414d50) // 'GAMP'

int sunxi_drm_rpmsg_channel_connect(struct drm_device *drm);
int sunxi_drm_rpmsg_before_rtos_start(struct drm_device *drm);
int sunxi_drm_rpmsg_after_rtos_end(struct drm_device *drm);

struct rpmsg_drm_private {
	struct rpmsg_endpoint *ept;
	struct rpmsg_device *rpdev;
	struct mutex lock;
	struct drm_device *drm;
};

enum drm_rpmsg_packet_type {
	DRM_RTOS_START,
	DRM_RTOS_START_ACK,
	DRM_RTOS_STOP,
	DRM_RTOS_STOP_ACK,
};

struct drm_rpmsg_packet {
	u32 magic;
	u32 type;
};

struct rpmsg_drm_private *drm_rpmsg;

static int rpmsg_drm_ack_callback(struct rpmsg_device *rpdev, void *data, int len,
						void *priv, u32 src)
{
	struct drm_rpmsg_packet *pack = data;

	if (pack->magic != DRM_RPMSG_PACKET_MAGIC || len != sizeof(*pack)) {
		dev_err(&rpdev->dev, "packet invalid magic or size %d %d %x\n",
				len, (int)sizeof(*pack), pack->magic);
		return 0;
	}
	dev_info(&rpdev->dev, "receive %s\n", pack->type == DRM_RTOS_START ?
		"rtos start" : "rtos stop");

	switch (pack->type) {
	case DRM_RTOS_START:
		sunxi_drm_rpmsg_before_rtos_start(drm_rpmsg->drm);
		break;
	case DRM_RTOS_STOP:
		sunxi_drm_rpmsg_after_rtos_end(drm_rpmsg->drm);
		break;
	default:
		dev_err(&rpdev->dev, "unknown packet, do nothing\n");
		break;
	}

	return 0;
}

static int rpmsg_drm_probe(struct rpmsg_device *rpdev)
{

	dev_info(&rpdev->dev, "new channel: 0x%x -> 0x%x!\n",
					rpdev->src, rpdev->dst);

	mutex_lock(&drm_rpmsg->lock);
	drm_rpmsg->ept = rpdev->ept;
	drm_rpmsg->rpdev = rpdev;
	dev_set_drvdata(&rpdev->dev, drm_rpmsg);
	rpdev->announce = rpdev->src != RPMSG_ADDR_ANY;
	mutex_unlock(&drm_rpmsg->lock);

	sunxi_drm_rpmsg_channel_connect(drm_rpmsg->drm);
	return 0;
}

static void rpmsg_drm_remove(struct rpmsg_device *rpdev)
{
	dev_info(&rpdev->dev, "is removed\n");
	mutex_lock(&drm_rpmsg->lock);
	drm_rpmsg->ept = NULL;
	mutex_unlock(&drm_rpmsg->lock);
}

static int rpmsg_drm_send(enum drm_rpmsg_packet_type type)
{
	struct drm_rpmsg_packet packet;
	int ret = 0;

	mutex_lock(&drm_rpmsg->lock);
	if (!drm_rpmsg->ept)
		ret = -ENODEV;
	mutex_unlock(&drm_rpmsg->lock);
	if (ret)
		return ret;

	memset(&packet, 0, sizeof(packet));
	packet.magic = DRM_RPMSG_PACKET_MAGIC;
	packet.type = type;
	ret = rpmsg_send(drm_rpmsg->ept, &packet, sizeof(packet));
	dev_info(&drm_rpmsg->rpdev->dev, "send %s %s\n", type == DRM_RTOS_START_ACK ?
		"rtos start ack" : "rtos stop ack", ret == 0 ? "ok" : "fail");

	return ret;
}

static struct rpmsg_device_id drm_rpmsg_driver_id_table[] = {
	{ .name	= RPMSG_SERVICE_NAME },
	{ },
};
MODULE_DEVICE_TABLE(rpmsg, drm_rpmsg_driver_id_table);

static struct rpmsg_driver rpmsg_preview_server = {
	.drv = {
		.name	= KBUILD_MODNAME,
	},
	.id_table	= drm_rpmsg_driver_id_table,
	.probe		= rpmsg_drm_probe,
	.callback	= rpmsg_drm_ack_callback,
	.remove		= rpmsg_drm_remove,
};

void rpmsg_drm_init(struct drm_device *drm)
{
	struct rpmsg_drm_private *p;

	p = kzalloc(sizeof(*p), GFP_KERNEL);
	if (!p)
		return ;

	mutex_init(&p->lock);
	drm_rpmsg = p;
	drm_rpmsg->drm = drm;

	register_rpmsg_driver(&rpmsg_preview_server);
}

void rpmsg_drm_exit(void)
{
	unregister_rpmsg_driver(&rpmsg_preview_server);
	kfree(drm_rpmsg);
}

int rpmsg_drm_start_ack(void)
{
	return rpmsg_drm_send(DRM_RTOS_START_ACK);
}

int rpmsg_drm_stop_ack(void)
{
	return rpmsg_drm_send(DRM_RTOS_STOP_ACK);
}
