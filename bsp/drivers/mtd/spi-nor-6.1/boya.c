// SPDX-License-Identifier: GPL-2.0
/*
* Copyright (C) 2005, Intec Automation Inc.
* Copyright (C) 2014, Freescale Semiconductor, Inc.
* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved.
*/

#include <linux/mtd/spi-nor.h>

#include "core.h"

static const struct flash_info boya_nor_parts[] = {
	/* BOYA */
	{
		"BY25Q128",
		INFO(0x684018, 0x0, 64 * 1024, 256)
		NO_SFDP_FLAGS(SECT_4K | SPI_NOR_DUAL_READ)
	},
	{
		"BY25Q256FS",
		INFO(0x684919, 0x0, 64 * 1024, 512)
		FIXUP_FLAGS(SPI_NOR_4B_OPCODES)
		NO_SFDP_FLAGS(SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ)
	},
};

const struct spi_nor_manufacturer spi_nor_boya = {
	.name = "boya",
	.parts = boya_nor_parts,
	.nparts = ARRAY_SIZE(boya_nor_parts),
};
