/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2025 - 2028 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Dump uncached memory sysfs driver of Allwinner SoC
 *
 * Copyright (c) 2025, maguojun <maguojun@allwinnertech.com>
 *
 */

#ifndef _SUNXI_DUMP_UNCACHED_H_
#define _SUNXI_DUMP_UNCACHED_H_

int sunxi_dump_uncached(dma_addr_t src_dma, size_t size);

#endif
