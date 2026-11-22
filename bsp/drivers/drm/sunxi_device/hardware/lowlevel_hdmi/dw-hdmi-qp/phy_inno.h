/* SPDX-License-Identifier: GPL-2.0-or-later */
/*******************************************************************************
 * Allwinner SoCs hdmi2.0 driver.
 *
 * Copyright (C) 2016 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#ifndef INNO_PHY_H_
#define INNO_PHY_H_

int inno_phy_config(void);

int inno_phy_write(u8 addr, void *data);

int inno_phy_read(u8 addr, void *data);

ssize_t inno_phy_dump(char *buf);

int inno_phy_init(void);

#endif	/* INNO_PHY_H_ */
