/* SPDX-License-Identifier: GPL-2.0-or-later */
/*******************************************************************************
 * Allwinner SoCs Hdmi2.1 Driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#ifndef _PHY_AKS_PHY_
#define _PHY_AKS_PHY_

int aks_phy_write(u8 addr, void *data);

int aks_phy_read(u8 addr, void *data);

int aks_phy_config(void);

int aks_phy_init(void);

#endif /* _PHY_AKS_PHY */
