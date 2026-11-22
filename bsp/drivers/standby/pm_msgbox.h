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

#ifndef __PM_MSGBOX_H__
#define __PM_MSGBOX_H__

#include <linux/device.h>

/* Functions and variables exported from pm_msgbox.c */
extern int pm_wait_ack(u8 result, u8 type, u8 attr, u8 state, u16 len, u32 *param);

extern int pm_send_msg(u8 result, u8 type, u8 attr, u8 state, u16 len, u32 *param);

extern int pm_send_msg_wait_ack(u16 type, u8 len, u32 *param);

extern struct class pm_msgbox_class;

#endif /* __PM_MSGBOX_H__ */
