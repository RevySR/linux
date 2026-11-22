// SPDX-License-Identifier: GPL-2.0-only
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * fuzhaoke <fuzhaoke@allwinnertech.com>
 *
 * SUNXI GPADC Controller Driver Header
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 */
#ifndef SUNXI_GPADC_H
#define SUNXI_GPADC_H

#include <linux/device.h>

#if IS_ENABLED(CONFIG_AW_GPADC)
const char *sunxi_gpadc_get_extcon_name(void);
#else
static inline const char *sunxi_gpadc_get_extcon_name(void) {};
#endif

#if IS_ENABLED(CONFIG_AW_GPADC) && IS_ENABLED(CONFIG_AW_THERMAL)
extern void sunxi_gpadc_ths_get_device(struct device *dev);
extern int sunxi_gpadc_ths_set_sr(struct device *dev, u32 sr);
extern void sunxi_gpadc_ths_put_device(struct device *dev);
#else
static inline void sunxi_gpadc_ths_get_device(struct device *dev) {};
static inline int sunxi_gpadc_ths_set_sr(struct device *dev, u32 sr) { return -EINVAL; }
static inline void sunxi_gpadc_ths_put_device(struct device *dev) {};
#endif

#endif  /* SUNXI_GPADC_H */
