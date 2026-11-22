/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2024 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs mcu_comm driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */

#ifndef __HIDTV_MCU_COMM_H__
#define __HIDTV_MCU_COMM_H__
#include <linux/poll.h>
#include "mcu_dev.h"

#define HIDTV_MCU_COMM_MAGIC ('M' | 'C' | 'U' | 'C' | 'O' | 'M')

#define MCU_COMM_SEND_FRAME _IOWR(HIDTV_MCU_COMM_MAGIC, 1, McuCommParam_t)
#define MCU_COMM_GET_FRAME _IOWR(HIDTV_MCU_COMM_MAGIC, 2, McuCommParam_t)
#define MCU_COMM_INFO _IOWR(HIDTV_MCU_COMM_MAGIC, 3, int)

struct aw_mcucomm_driver {
	/* mcu_comm devices */
	dev_t          mcucomm_devid;
	struct cdev   *mcucomm_cdev;
	struct class  *mcucomm_class;
	struct device *mcucomm_device;
};

/* function prototypes */
int mcu_comm_open(struct inode *inode, struct file *filp);
int mcu_comm_release(struct inode *inode, struct file *filp);
long mcu_comm_ioctl(struct file *filp, unsigned int cmd, unsigned long arg);
unsigned int mcu_comm_poll(struct file *filp, poll_table *wait);
ssize_t mcu_comm_read(struct file *filp, char __user *buf, size_t count, loff_t *f_pos);
int mcu_comm_init_device(McuCommPrivate_t *pdevice);

#endif
