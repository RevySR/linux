/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * SUNXI SPIF Controller Driver
 *
 * Copyright (c) 2021-2028 Allwinnertech Co., Ltd.
 * This software is licensed under the terms of the GNU General Public
 * License version 2, as published by the Free Software Foundation, and
 * may be copied, distributed, and modified under those terms.
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * 2026.03.14 lujianliang <lujianliang@allwinnertech.com>
 */


#include <sunxi-log.h>
#include <boot_param.h>
#include <linux/mtd/mtd.h>
#include "../awnand/spinand/sunxi-spinand.h"
#include "../awnand/spinand/physic/physic.h"

ssize_t sunxi_flash_info_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	return 0;
}

static uint32_t sunxi_generate_checksum(void *buffer, uint32_t length, uint32_t div, uint32_t src_sum)
{
	uint32_t *buf;
	int count;
	uint32_t sum;

	count = length >> 2;
	sum   = 0;
	buf   = (__u32 *)buffer;
	do {
		sum += *buf++;
		sum += *buf++;
		sum += *buf++;
		sum += *buf++;
	} while ((count -= (4*div)) > (4 - 1));

	while (count-- > 0)
		sum += *buf++;

	sum = sum - src_sum + STAMP_VALUE;

	return sum;
}

int update_boot_param(struct mtd_info *mtd, struct sunxi_spif *sspi)
{
	struct aw_spinand *spinand = mtd_to_spinand(mtd);
	loff_t boot_param_entry = get_mtd_part_offset("boot_param");
	struct sunxi_boot_param_region *boot_param = NULL;
	boot_spinand_para_t *boot_info = NULL;
	struct erase_info instr;
	int ret = 0;
	struct mtd_oob_ops ops = {0};

	boot_param = devm_kzalloc(&sspi->pdev->dev, BOOT_PARAM_SIZE, GFP_KERNEL);
	if (IS_ERR_OR_NULL(boot_param)) {
		sunxi_err_std(NULL, E_SPINAND_SW_SYS_MEMORY, "failed alloc boot_param\n");
		return -ENOMEM;
	}

	memset(boot_param, 0, BOOT_PARAM_SIZE);
	ops.len = BOOT_PARAM_SIZE;
	ops.datbuf = (uint8_t *)boot_param;
	ops.oobbuf = NULL;
	ops.ooblen = ops.ooboffs = ops.oobretlen = 0;
	ret = mtd->_read_oob(mtd, boot_param_entry, &ops);
	if (ret) {
		sunxi_err_std(NULL, E_SPINAND_SW_SYS_READ, "error while MTD read boot_param\n");
		goto err0;
	}

	boot_info = (boot_spinand_para_t *)boot_param->spiflash_info;

	aw_spinand_mtd_get_flash_info(spinand, boot_info, BOOT_PARAM_SIZE);

	boot_param->header.check_sum = sunxi_generate_checksum(
		boot_param, sizeof(struct sunxi_boot_param_region), 1,
		boot_param->header.check_sum);

	sunxi_debug(NULL, "write boot param offset:0x%llx \n", boot_param_entry);

	instr.addr = boot_param_entry;
	instr.len = get_mtd_part_size("boot_param");
	ret = mtd->_erase(mtd, &instr);
	if (ret)
		goto err0;

	ops.len = BOOT_PARAM_SIZE;
	ops.datbuf = (uint8_t *)boot_param;
	ops.oobbuf = NULL;
	ops.ooblen = ops.ooboffs = ops.oobretlen = 0;
	ret = mtd->_write_oob(mtd, boot_param_entry, &ops);
	if (ret)
		goto err0;

err0:
	devm_kfree(&sspi->pdev->dev, boot_param);
	return ret;
}

static int sunxi_spif_nand_read_reg(struct aw_spinand_chip *chip,
		u8 opcode, u32 addr, size_t addr_len, u8 *buf, size_t len)
{
	struct sunxi_spif *sspi = chip->priv;
	struct spi_mem_op op = SPI_MEM_OP(SPI_MEM_OP_CMD(opcode, 1),
					  SPI_MEM_OP_ADDR(addr_len, addr, 1),
					  SPI_MEM_OP_NO_DUMMY,
					  SPI_MEM_OP_DATA_IN(len, buf, 1));

	return sspi->transfer_one(sspi, &op);
}

static int sunxi_spif_nand_write_reg(struct aw_spinand_chip *chip,
		u8 opcode, u32 addr, size_t addr_len, const u8 *buf, size_t len)
{
	struct sunxi_spif *sspi = chip->priv;
	struct spi_mem_op op = SPI_MEM_OP(SPI_MEM_OP_CMD(opcode, 1),
					  SPI_MEM_OP_ADDR(addr_len, addr, 1),
					  SPI_MEM_OP_NO_DUMMY,
					  SPI_MEM_OP_DATA_OUT(len, buf, 1));

	return sspi->transfer_one(sspi, &op);
}

/**
 * sunxi_spif_nand_read() - read data from flash memory
 * @chip:       pointer to 'struct aw_spinand_chip'
 * @opcode:	Read operation command
 * @from:       offset to read from
 * @len:        number of bytes to read
 * @buf:        pointer to dst buffer
 *
 * Return: number of bytes read successfully, -errno otherwise
 */
static ssize_t sunxi_spif_nand_read(struct aw_spinand_chip *chip, u8 opcode, loff_t from,
		size_t len, u8 *buf)
{
	struct sunxi_spif *sspi = chip->priv;
	struct aw_spinand_info *info = chip->info;
	struct aw_spinand_phy_info *pinfo = info->phy_info;

	struct spi_mem_op op =
			SPI_MEM_OP(SPI_MEM_OP_CMD(opcode, 1),
				   SPI_MEM_OP_ADDR(2, from, 1),
				   SPI_MEM_OP_DUMMY(8, 1),
				   SPI_MEM_OP_DATA_IN(len, buf, 1));
	size_t remaining = len;
	ssize_t ret;

	op.addr.buswidth = 1;
	if (pinfo->OperationOpt & SPINAND_ONEDUMMY_AFTER_RANDOMREAD)
		op.addr.nbytes = 3;

	if (CHECK_DTR_OP(opcode)) {
		if (chip->rx_bit == SPI_NBITS_QUAD) {
			if (pinfo->OperationOpt & SPINAND_IO_MODE) {
				if (pinfo->OperationOpt & SPINAND_DTR_MODE) {
					op.addr.nbytes = 4;
					op.addr.buswidth = 4;
					//Normally, there are 8 cycle dummies.
					//To be compatible with nor,
					//1 byte mode needs to be sent, so it is configured as 7
					op.dummy.nbytes = 7;
				} else {
					op.addr.buswidth = 4;
					op.dummy.nbytes = 4;
				}
			}
		} else if (chip->rx_bit == SPI_NBITS_DUAL) {
			if (pinfo->OperationOpt & SPINAND_IO_MODE) {
				if (pinfo->OperationOpt & SPINAND_DTR_MODE) {
				} else {
					op.addr.buswidth = 2;
					op.dummy.nbytes = 4;
				}
			}
		}
	}

	/* get transfer protocols. */
	op.cmd.buswidth = 1;
	op.dummy.buswidth = op.addr.buswidth;
	op.data.buswidth = chip->rx_bit ? chip->rx_bit : 1;

	while (remaining) {
		op.data.nbytes = remaining < UINT_MAX ? remaining : UINT_MAX;

		ret = sspi->transfer_one(sspi, &op);
		if (ret)
			return ret;

		op.addr.val += op.data.nbytes;
		remaining -= op.data.nbytes;
		op.data.buf.in += op.data.nbytes;
	}

	return 0;
}

/**
 * sunxi_spif_nand_write() - write data to flash memory
 * @chip:       pointer to 'struct aw_spinand_chip'
 * @opcode:	Write operation command
 * @to:         offset to write to
 * @len:        number of bytes to write
 * @buf:        pointer to src buffer
 *
 * Return: number of bytes written successfully, -errno otherwise
 */
static ssize_t sunxi_spif_nand_write(struct aw_spinand_chip *chip, u8 opcode, loff_t to,
		size_t len, const u8 *buf)
{
	struct sunxi_spif *sspi = chip->priv;
	struct spi_mem_op op =
			SPI_MEM_OP(SPI_MEM_OP_CMD(opcode, 1),
				   SPI_MEM_OP_ADDR(2, to, 1),
				   SPI_MEM_OP_NO_DUMMY,
				   SPI_MEM_OP_DATA_OUT(len, buf, 1));
	ssize_t ret;

	/* get transfer protocols. */
	op.cmd.buswidth = 1;
	op.addr.buswidth = 1;
	op.data.buswidth = chip->tx_bit ? chip->tx_bit : 1;

	ret = sspi->transfer_one(sspi, &op);
	if (ret)
		return ret;

	return 0;
}

int sunxi_spif_flash_register(struct sunxi_spif *sspi)
{
	struct aw_spinand *spinand;
	int ret = 0;
	struct mtd_info *mtd = NULL;
	struct sunxi_boot_param_region *boot_param;
	struct mtd_oob_ops ops = {0};

	spinand = devm_kzalloc(&sspi->pdev->dev, sizeof(*spinand), GFP_KERNEL);
	if (!spinand)
		return -ENOMEM;

	sspi->spinand = spinand;
	spinand->chip.priv = sspi;

	spinand->chip.read_reg = sunxi_spif_nand_read_reg;
	spinand->chip.write_reg = sunxi_spif_nand_write_reg;
	spinand->chip.read = sunxi_spif_nand_read;
	spinand->chip.write = sunxi_spif_nand_write;

	ret = aw_spinand_scan(spinand);
	if (ret)
		goto err0;

	if (get_mtd_part_offset("boot_param")) {
		mtd = &spinand->mtd;
		boot_param = devm_kzalloc(&sspi->pdev->dev, BOOT_PARAM_SIZE, GFP_KERNEL);
		if (IS_ERR_OR_NULL(boot_param)) {
			sunxi_err_std(NULL, E_SPINAND_SW_SYS_MEMORY, "failed alloc boot_param\n");
			ret = -ENOMEM;
			goto err0;
		}
		memset(boot_param, 0, BOOT_PARAM_SIZE);

		ops.len = BOOT_PARAM_SIZE;
		ops.datbuf = (uint8_t *)boot_param;
		ops.oobbuf = NULL;
		ops.ooblen = ops.ooboffs = ops.oobretlen = 0;
		ret = mtd->_read_oob(mtd, get_mtd_part_offset("boot_param"), &ops);
		if (ret)
			sunxi_err_std(NULL, E_SPINAND_SW_SYS_READ, "error while MTD read boot_param\n");
		else
			sunxi_spif_update_sample_delay_para(mtd, boot_param);

		devm_kfree(&sspi->pdev->dev, boot_param);
	}

	return 0;
err0:
	devm_kfree(&sspi->pdev->dev, spinand);
	return ret;
}

int sunxi_spif_flash_unregister(struct sunxi_spif *sspi)
{
	return 0;
}
