/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright(c) 2019-2025 Allwinnertech Co., Ltd.
 *      http://www.allwinnertech.com
 *
 *
 * sunxi amu cpufreq header file
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 */

#ifndef _INCLUDE_SUNXI_AMU_CPUFREQ_H
#define _INCLUDE_SUNXI_AMU_CPUFREQ_H

#if IS_ENABLED(CONFIG_AW_AMU_CPUFREQ)
unsigned long cpu_addtional_ddr_loading(void);
#else
#pragma message "CONFIG_AW_AMU_CPUFREQ is not enabled"
static inline unsigned long cpu_addtional_ddr_loading(void)
{
	return 0;
}
#endif

#endif
