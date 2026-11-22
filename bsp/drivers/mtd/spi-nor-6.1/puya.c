// SPDX-License-Identifier: GPL-2.0
/*
* Copyright (C) 2005, Intec Automation Inc.
* Copyright (C) 2014, Freescale Semiconductor, Inc.
*/

#include <linux/mtd/aw-spi-nor.h>

#include "core.h"

static const struct flash_info puya_nor_parts[] = {
	/* PUYA */
	{
		"py25q256hb",
		INFO(0x852019, 0x0, 64 * 1024, 512)
		FIXUP_FLAGS(SPI_NOR_4B_OPCODES)
		NO_SFDP_FLAGS(SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | USE_IO_MODE | USE_RX_DTR)
	},
	{
		"py25q128ha",
		INFO(0x852018, 0x0, 64 * 1024, 256)
		NO_SFDP_FLAGS(SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | USE_IO_MODE | USE_RX_DTR)
	},
	{
		"py25q64ha",
		INFO(0x852017, 0x0, 64 * 1024, 128)
		NO_SFDP_FLAGS(SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | USE_IO_MODE | USE_RX_DTR)
	},
};

const struct spi_nor_manufacturer spi_nor_puya = {
	.name = "puya",
	.parts = puya_nor_parts,
	.nparts = ARRAY_SIZE(puya_nor_parts),
};
