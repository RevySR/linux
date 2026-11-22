/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * ag_txrx.h
 *
 * Copyright (c) 2025
 * Allwinner Technology Co., Ltd. <www.allwinner.com>
 * laumy <liumingyuan@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 *
 */

#ifndef __AGLINK_AGLINK_PROTO_H
#define __AGLINK_AGLINK_PROTO_H

#define AG_LINK_TX_MAX_LEN 2048

typedef int (*ag_rx_cb)(int dev_id, u8 type, u8 *buff, u16 len);

void aglink_register_rx_cb(ag_rx_cb cb);

int aglink_tx_data(int dev_id, u8 type, u8 *buff, u32 len);

int aglink_get_device_id(int dev_id);

const char *aglink_ad_type_to_string(uint8_t type);

const char *aglink_vd_type_to_string(uint8_t type);

const char *aglink_mode_to_string(uint8_t mode);

void aglink_flow_ctl_timeout_set(int dev_id, u8 time);

#endif
