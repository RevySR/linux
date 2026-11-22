// SPDX-License-Identifier: GPL-2.0
/*
* Copyright (C) 2005, Intec Automation Inc.
* Copyright (C) 2014, Freescale Semiconductor, Inc.
*/

#include <linux/mtd/spi-nor.h>

#include "core.h"

static const struct flash_info xtx_nor_parts[] = {
	/* xtx */
	{ "xt25p1288", INFO(0x0b4018, 0x0, 64 * 1024, 256)
		NO_SFDP_FLAGS(SECT_4K | SPI_NOR_DUAL_READ |
				SPI_NOR_QUAD_READ | USE_IO_MODE | USE_RX_DTR) },
};

const struct spi_nor_manufacturer spi_nor_xtx = {
	.name = "xtx",
	.parts = xtx_nor_parts,
	.nparts = ARRAY_SIZE(xtx_nor_parts),
};
