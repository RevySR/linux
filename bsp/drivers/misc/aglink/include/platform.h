/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * platform.h
 *
 * Copyright (c) 2025
 * Allwinner Technology Co., Ltd. <www.allwinnertech.com>
 * laumy <liumingyuan@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 *
 */
#ifndef __AG_LINK_PLAT_H_
#define __AG_LINK_PLAT_H_

#define AGLNK_RX_BUFF_LEN 4096

struct aglink_bus_ops {
	int (*start) (void);
	void (*stop) (void);
	int (*tx)(int dev_id, unsigned char *buff, unsigned short len);
	int (*rx_cb)(int dev_id, unsigned char *buff, unsigned short len);
	int (*rx_disorder_cb)(int dev_id, unsigned char *buff, unsigned short len);
};

#endif
