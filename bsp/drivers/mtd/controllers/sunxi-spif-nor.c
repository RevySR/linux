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

#include <linux/version.h>
#include <linux/platform_device.h>
#include <linux/mtd/mtd.h>
#include <linux/mtd/spi-nor.h>
#include <boot_param.h>
#include <sunxi-log.h>
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0))
#include "../spi-nor-6.1/core.h"
#elif (LINUX_VERSION_CODE >= KERNEL_VERSION(5, 15, 0))
#include "../spi-nor-5.15/core.h"
#endif
#include "sunxi-spif.h"

/* void dump_spinor_info(boot_spinor_info_t *spinor_info)
{
	sunxi_info(NULL, "\n"
		"----------------------\n"
		"magic:%s\n"
		"readcmd:%x\n"
		"read_mode:%d\n"
		"write_mode:%d\n"
		"flash_size:%dM\n"
		"addr4b_opcodes:%d\n"
		"erase_size:%d\n"
		"frequency:%d\n"
		"sample_mode:%x\n"
		"sample_delay:%x\n"
		"read_proto:%x\n"
		"write_proto:%x\n"
		"read_dummy:%d\n"
		"----------------------\n",
		spinor_info->magic, spinor_info->readcmd,
		spinor_info->read_mode, spinor_info->write_mode,
		spinor_info->flash_size, spinor_info->addr4b_opcodes,
		spinor_info->erase_size, spinor_info->frequency,
		spinor_info->sample_mode, spinor_info->sample_delay,
		spinor_info->read_proto, spinor_info->write_proto,
		spinor_info->read_dummy);
} */

ssize_t sunxi_flash_info_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	struct platform_device *pdev = to_platform_device(dev);
	struct sunxi_spif *sspi = platform_get_drvdata(pdev);
	struct spi_nor *nor = sspi->nor;

	return scnprintf(buf, PAGE_SIZE,
		"flash_size:%lld Kbytes\n"
		"page_size:%d Byte\n"
		"addr_width:%d\n"
		"flags:0x%x\n"
		"read_opcode:0x%x\n"
		"read_proto:0x%x\n"
		"read_dummy:%d\n"
		"program_opcode:0x%x\n"
		"write_proto:0x%x \n"
		"erase_opcode:0x%x \n"
		"hwcaps mask:0x%x\n",
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(5, 15, 0))
		nor->params->size >> 10,
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0))
		nor->params->page_size, nor->addr_nbytes, nor->flags,
#else
		nor->page_size, nor->addr_width, nor->flags,
#endif /* KERNEL_VERSION(6, 1, 0) */
		nor->read_opcode, nor->read_proto, nor->read_dummy,
		nor->program_opcode, nor->write_proto, nor->erase_opcode,
		nor->params->hwcaps.mask);
#else
		nor->params.size >> 10,
		nor->page_size, nor->addr_width, nor->flags,
		nor->read_opcode, nor->read_proto, nor->read_dummy,
		nor->program_opcode, nor->write_proto, nor->erase_opcode,
		nor->params.hwcaps.mask);
#endif /* KERNEL_VERSION(5, 15, 0) */
}

/*
static int sunxi_spif_nor_prep(struct spi_nor *nor)
{
	struct sunxi_spif *sspi = nor->priv;
	int ret = 0;

	mutex_lock(&sspi->lock);

	ret = sunxi_spif_clk_init(sspi);
	if (ret)
		goto out;

	return 0;

out:
	mutex_unlock(&sspi->lock);
	return ret;
}

static void sunxi_spif_nor_unprep(struct spi_nor *nor)
{
	struct sunxi_spif *sspi = nor->priv;

	sunxi_spif_clk_exit(sspi);
	mutex_unlock(&sspi->lock);
}
*/

#define STAMP_VALUE             0x5F0A6C39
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
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(5, 15, 0))
	struct spi_nor *nor = mtd_to_spi_nor(mtd);
#else
	struct spi_nor *nor = mtd->priv;
#endif
	u8 erase_opcode = nor->erase_opcode;
	uint32_t erasesize = mtd->erasesize;
	size_t retlen = 0;
	int ret;
	struct erase_info instr;
	boot_spinor_info_t *boot_info = NULL;
	struct sunxi_boot_param_region *boot_param = NULL;
	boot_param = kmalloc(BOOT_PARAM_SIZE, GFP_KERNEL);

	ret = mtd->_read(mtd, (CONFIG_SPINOR_UBOOT_OFFSET << 9) - BOOT_PARAM_SIZE,
			BOOT_PARAM_SIZE, &retlen, (u_char *)boot_param);

	boot_info = (boot_spinor_info_t *)boot_param->spiflash_info;
	boot_info->readcmd = nor->read_opcode;
	boot_info->flash_size = mtd->size / 1024 / 1024;
	boot_info->erase_size = mtd->erasesize;
	boot_info->read_proto = nor->read_proto;
	boot_info->write_proto = nor->write_proto;
	boot_info->read_dummy = nor->read_dummy;

	boot_info->frequency = sspi->data->max_speed_hz;
	boot_info->sample_mode = sspi->data->sample_mode;
	boot_info->sample_delay = sspi->data->sample_delay;

	if (nor->read_proto == SNOR_PROTO_1_1_4)
		boot_info->read_mode = 4;
	else if (nor->read_proto == SNOR_PROTO_1_1_2)
		boot_info->read_mode = 2;
	else
		boot_info->read_mode = 1;

	if (nor->write_proto == SNOR_PROTO_1_1_4)
		boot_info->write_mode = 4;
	else if (nor->write_proto == SNOR_PROTO_1_1_2)
		boot_info->write_mode = 2;
	else
		boot_info->write_mode = 1;

	if (nor->flags & SNOR_F_4B_OPCODES)
		boot_info->addr4b_opcodes = 1;

	boot_param->header.check_sum = sunxi_generate_checksum( \
					boot_param, sizeof(struct sunxi_boot_param_region), \
					1, boot_param->header.check_sum);
	/*
	 * To not break boot0, switch bits 4K erasing
	 */
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0))
	if (nor->addr_nbytes == 4)
#else
	if (nor->addr_width == 4)
#endif
		nor->erase_opcode = SPINOR_OP_BE_4K_4B;
	else
		nor->erase_opcode = SPINOR_OP_BE_4K;
	mtd->erasesize = 4096;

	instr.addr = (CONFIG_SPINOR_UBOOT_OFFSET << 9) - BOOT_PARAM_SIZE;
	instr.len = BOOT_PARAM_SIZE;
	mtd->_erase(mtd, &instr);
	nor->erase_opcode = erase_opcode;
	mtd->erasesize = erasesize;

	retlen = 0;
	ret = mtd->_write(mtd, (CONFIG_SPINOR_UBOOT_OFFSET << 9) - BOOT_PARAM_SIZE,
			BOOT_PARAM_SIZE, &retlen, (u_char *)boot_param);
	if (ret < 0)
		return -1;

	//dump_spinor_info(boot_info);
	kfree(boot_param);
	return BOOT_PARAM_SIZE == retlen ? 0 : -1;
}

static void sunxi_spif_init_hwcaps(struct sunxi_spif *sspi, struct spi_nor_hwcaps *hwcaps)
{
	struct device_node *np = sspi->pdev->dev.of_node;
	u32 bus_width;
	u32 io_mode = 0, dtr_mode = 0;

	if (of_property_read_bool(np, "io_mode_enabled")) {
		sunxi_debug(&sspi->pdev->dev, "IO mode enabled");
		io_mode = 1;
	}

	if (of_property_read_bool(np, "dtr_mode_enabled")) {
		sunxi_debug(&sspi->pdev->dev, "DTR mode enabled");
		dtr_mode = 1;
	}

	if (!of_property_read_u32(np, "spif-rx-bus-width", &bus_width)) {
		switch (bus_width) {
		case 1:
			break;
		case 2:
			hwcaps->mask |= SNOR_HWCAPS_READ_1_1_2;
			if (io_mode) {
				if (dtr_mode)
					hwcaps->mask |= SNOR_HWCAPS_READ_DUAL;
				else
					hwcaps->mask |= SNOR_HWCAPS_READ_1_2_2;
			}
			break;
		case 4:
			hwcaps->mask |= SNOR_HWCAPS_READ_1_1_4;
			if (io_mode) {
				if (dtr_mode)
					hwcaps->mask |= SNOR_HWCAPS_READ_QUAD;
				else
					hwcaps->mask |= SNOR_HWCAPS_READ_1_4_4;
			}
			break;
		case 8:
			hwcaps->mask |= SNOR_HWCAPS_READ_1_1_8;
			if (io_mode) {
				if (dtr_mode)
					hwcaps->mask |= SNOR_HWCAPS_READ_OCTAL;
				else
					hwcaps->mask |= SNOR_HWCAPS_READ_1_8_8;
			}
			break;
		default:
			sunxi_warn(&sspi->pdev->dev,
				"spi-tx-bus-width %d not supported\n",
				bus_width);
			break;
		}
	}

	if (!of_property_read_u32(np, "spif-tx-bus-width", &bus_width)) {
		switch (bus_width) {
		case 1:
			break;
		case 4:
			hwcaps->mask |= SNOR_HWCAPS_PP_1_1_4;
			if (io_mode) {
				if (dtr_mode)
					hwcaps->mask |= SNOR_HWCAPS_PP_QUAD;
				else
					hwcaps->mask |= SNOR_HWCAPS_PP_1_4_4;
			}
			break;
		case 8:
			hwcaps->mask |= SNOR_HWCAPS_PP_1_1_8;
			if (io_mode) {
				if (dtr_mode)
					hwcaps->mask |= SNOR_HWCAPS_PP_OCTAL;
				else
					hwcaps->mask |= SNOR_HWCAPS_PP_1_8_8;
			}
			break;
		default:
			sunxi_warn(&sspi->pdev->dev,
				"spi-tx-bus-width %d not supported\n",
				bus_width);
			break;
		}
	}

	return;
}

#if (LINUX_VERSION_CODE >= KERNEL_VERSION(5, 15, 0))
static int sunxi_spif_nor_read_reg(struct spi_nor *nor, u8 opcode, u8 *buf, size_t len)
#else
static int sunxi_spif_nor_read_reg(struct spi_nor *nor, u8 opcode, u8 *buf, int len)
#endif
{
	struct sunxi_spif *sspi = nor->priv;
	struct spi_mem_op op = SPI_MEM_OP(SPI_MEM_OP_CMD(opcode, 1),
					  SPI_MEM_OP_NO_ADDR,
					  SPI_MEM_OP_NO_DUMMY,
					  SPI_MEM_OP_DATA_IN(len, buf, 1));

	op.cmd.buswidth = spi_nor_get_protocol_inst_nbits(nor->read_proto);
	op.dummy.buswidth = 1;
	op.data.buswidth = op.cmd.buswidth;

	return sspi->transfer_one(sspi, &op);
}

#if (LINUX_VERSION_CODE >= KERNEL_VERSION(5, 15, 0))
static int sunxi_spif_nor_write_reg(struct spi_nor *nor, u8 opcode, const u8 *buf,
				size_t len)
#else
static int sunxi_spif_nor_write_reg(struct spi_nor *nor, u8 opcode, u8 *buf, int len)
#endif
{
	struct sunxi_spif *sspi = nor->priv;
	struct spi_mem_op op =
			SPI_MEM_OP(SPI_MEM_OP_CMD(opcode, 1),
				   SPI_MEM_OP_NO_ADDR,
				   SPI_MEM_OP_NO_DUMMY,
				   SPI_MEM_OP_DATA_OUT(len, buf, 1));

	/* get transfer protocols. */
	op.cmd.buswidth = spi_nor_get_protocol_inst_nbits(nor->write_proto);

	return sspi->transfer_one(sspi, &op);
}

ssize_t sunxi_spif_nor_io_read(struct spi_nor *nor, loff_t from, size_t len,
				 u_char *buf)
{
	struct sunxi_spif *sspi = nor->priv;

	struct spi_mem_op op =
			SPI_MEM_OP(SPI_MEM_OP_CMD(nor->read_opcode, 1),
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0))
				   SPI_MEM_OP_ADDR(nor->addr_nbytes, from, 1),
#else
				   SPI_MEM_OP_ADDR(nor->addr_width, from, 1),
#endif
				   SPI_MEM_OP_DUMMY(nor->read_dummy, 1),
				   SPI_MEM_OP_DATA_IN(len, buf, 1));
	size_t remaining = len;
	int ret;

	/* get transfer protocols. */
	op.cmd.buswidth = spi_nor_get_protocol_inst_nbits(nor->read_proto);
	op.addr.buswidth = spi_nor_get_protocol_addr_nbits(nor->read_proto);
	op.dummy.buswidth = op.addr.buswidth;
	op.data.buswidth = spi_nor_get_protocol_data_nbits(nor->read_proto);

	while (remaining) {
		op.data.nbytes = remaining < UINT_MAX ? remaining : UINT_MAX;

		ret = sspi->transfer_one(sspi, &op);
		if (ret)
			return ret;

		op.addr.val += op.data.nbytes;
		remaining -= op.data.nbytes;
		op.data.buf.in += op.data.nbytes;
	}

	return len;
}

/**
 * sunxi_spif_nor_read() - read data from flash memory
 * @nor:        pointer to 'struct spi_nor'
 * @from:       offset to read from
 * @len:        number of bytes to read
 * @buf:        pointer to dst buffer
 *
 * Return: number of bytes read successfully, -errno otherwise
 */
static ssize_t sunxi_spif_nor_read(struct spi_nor *nor, loff_t from, size_t len, u8 *buf)
{
	struct sunxi_spif *sspi = nor->priv;
	struct spi_mem_op op =
			SPI_MEM_OP(SPI_MEM_OP_CMD(nor->read_opcode, 1),
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0))
				   SPI_MEM_OP_ADDR(nor->addr_nbytes, from, 1),
#else
				   SPI_MEM_OP_ADDR(nor->addr_width, from, 1),
#endif
				   SPI_MEM_OP_DUMMY(nor->read_dummy, 1),
				   SPI_MEM_OP_DATA_IN(len, buf, 1));
	size_t remaining = len;
	ssize_t ret;

	/* get transfer protocols. */
	op.cmd.buswidth = spi_nor_get_protocol_inst_nbits(nor->read_proto);
	op.addr.buswidth = spi_nor_get_protocol_addr_nbits(nor->read_proto);
	op.dummy.buswidth = op.addr.buswidth;
	op.data.buswidth = spi_nor_get_protocol_data_nbits(nor->read_proto);

	while (remaining) {
		op.data.nbytes = remaining < UINT_MAX ? remaining : UINT_MAX;

		ret = sspi->transfer_one(sspi, &op);
		if (ret)
			return ret;

		op.addr.val += op.data.nbytes;
		remaining -= op.data.nbytes;
		op.data.buf.in += op.data.nbytes;
	}

	return len;
}

/**
 * sunxi_spif_nor_write() - write data to flash memory
 * @nor:        pointer to 'struct spi_nor'
 * @to:         offset to write to
 * @len:        number of bytes to write
 * @buf:        pointer to src buffer
 *
 * Return: number of bytes written successfully, -errno otherwise
 */
static ssize_t sunxi_spif_nor_write(struct spi_nor *nor, loff_t to, size_t len,
				  const u8 *buf)
{
	struct sunxi_spif *sspi = nor->priv;
	struct spi_mem_op op =
			SPI_MEM_OP(SPI_MEM_OP_CMD(nor->program_opcode, 1),
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0))
				   SPI_MEM_OP_ADDR(nor->addr_nbytes, to, 1),
#else
				   SPI_MEM_OP_ADDR(nor->addr_width, to, 1),
#endif
				   SPI_MEM_OP_NO_DUMMY,
				   SPI_MEM_OP_DATA_OUT(len, buf, 1));
	ssize_t ret;

	/* get transfer protocols. */
	op.cmd.buswidth = spi_nor_get_protocol_inst_nbits(nor->write_proto);
	op.addr.buswidth = spi_nor_get_protocol_addr_nbits(nor->write_proto);
	op.data.buswidth = spi_nor_get_protocol_data_nbits(nor->write_proto);

	if (nor->program_opcode == SPINOR_OP_AAI_WP && nor->sst_write_second)
		op.addr.nbytes = 0;

	ret = sspi->transfer_one(sspi, &op);
	if (ret)
		return ret;

	return op.data.nbytes;
}

#if (LINUX_VERSION_CODE >= KERNEL_VERSION(5, 15, 0))
static const struct spi_nor_controller_ops sunxi_controller_ops = {
	//.prepare = sunxi_spif_nor_prep,
	//.unprepare = sunxi_spif_nor_unprep,
	.read_reg = sunxi_spif_nor_read_reg,
	.write_reg = sunxi_spif_nor_write_reg,
	.read = sunxi_spif_nor_read,
	.write = sunxi_spif_nor_write,
};
#endif

/*
 * Get spi flash device information and register it as a mtd device.
 */
int sunxi_spif_flash_register(struct sunxi_spif *sspi)
{
	struct spi_nor *nor;
	struct spi_nor_hwcaps hwcaps = {
		.mask = SNOR_HWCAPS_READ |
			SNOR_HWCAPS_READ_FAST |
			SNOR_HWCAPS_PP,
	};
	int ret;
	const char * const type[] = {
		"sunxipart",
		NULL
	};

	sunxi_spif_init_hwcaps(sspi, &hwcaps);

	nor = devm_kzalloc(&sspi->pdev->dev, sizeof(*nor), GFP_KERNEL);
	if (!nor)
		return -ENOMEM;

	sspi->nor = nor;
	nor->priv = sspi;

#if (LINUX_VERSION_CODE >= KERNEL_VERSION(5, 15, 0))
	nor->controller_ops = &sunxi_controller_ops;
#else
	nor->read_reg = sunxi_spif_nor_read_reg;
	nor->write_reg = sunxi_spif_nor_write_reg;
	nor->read = sunxi_spif_nor_read;
	nor->write = sunxi_spif_nor_write;
#endif
	nor->dev = &sspi->pdev->dev;
	spi_nor_set_flash_node(nor, sspi->pdev->dev.of_node);

	nor->mtd.name = sspi->pdev->dev.of_node->name;

	ret = spi_nor_scan(nor, NULL, &hwcaps);
	if (ret)
		return ret;

	/*
	 * None of the existing parts have > 512B pages, but let's play safe
	 * and add this logic so that if anyone ever adds support for such
	 * a NOR we don't end up with buffer overflows.
	 */
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(5, 15, 0))
	if (nor->params->page_size > PAGE_SIZE) {
		nor->bouncebuf_size = nor->params->page_size;
#else
	if (nor->page_size > PAGE_SIZE) {
		nor->bouncebuf_size = nor->page_size;
#endif
		devm_kfree(nor->dev, nor->bouncebuf);
		nor->bouncebuf = devm_kmalloc(nor->dev,
					      nor->bouncebuf_size,
					      GFP_KERNEL);
		if (!nor->bouncebuf)
			return -ENOMEM;
	}

	return mtd_device_parse_register(&nor->mtd, type, NULL, NULL, 0);
}

int sunxi_spif_flash_unregister(struct sunxi_spif *sspi)
{
#if (LINUX_VERSION_CODE < KERNEL_VERSION(5, 15, 0))
	aw_spinor_remove_cdev();
#endif
	return 0;
}
