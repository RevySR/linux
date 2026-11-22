// SPDX-License-Identifier: GPL-2.0-or-later
/* Copyright(c) 2020 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs HRC Driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */
#include "sunxi_hrc_log.h"
#include <linux/kernel.h>
#include <linux/platform_device.h>
#include <linux/io.h>
#include <linux/delay.h>
#include <linux/slab.h>

#include "sunxi_hrc_platform.h"
#include "sunxi_hrc_table.h"
#include "sunxi_hrc_hardware.h"

#include "sunxi_hrc_hardware_v110.h"
#include "sunxi_hrc_hardware_v120.h"

struct hrc_private_data {
	const struct hrc_hw_desc *desc;
	void __iomem *reg_base;
};

/**
 * hrc_check_handle_validity - Check if hrc hardware handle is valid
 * @hrc_hdl: hrc hardware handle
 *
 * Returns: true if valid, false if invalid
 */
static inline bool hrc_check_handle_validity(struct hrc_hw_handle *hrc_hdl)
{
	return !IS_ERR_OR_NULL(hrc_hdl);
}

/**
 * hrc_check_private_validity - Check if hrc private data is valid
 * @hrc_hdl: hrc hardware handle
 *
 * Returns: true if valid, false if invalid
 */
static inline bool hrc_check_private_validity(struct hrc_hw_handle *hrc_hdl)
{
	return hrc_check_handle_validity(hrc_hdl) && !IS_ERR_OR_NULL(hrc_hdl->private);
}

/**
 * hrc_check_desc_validity - Check if hrc hardware description is valid
 * @hrc_hdl: hrc hardware handle
 *
 * Returns: true if valid, false if invalid
 */
static inline bool hrc_check_desc_validity(struct hrc_hw_handle *hrc_hdl)
{
	return hrc_check_private_validity(hrc_hdl) && !IS_ERR_OR_NULL(hrc_hdl->private->desc);
}

/**
 * hrc_check_ops_validity - Check if hrc hardware operations are valid
 * @hrc_hdl: hrc hardware handle
 *
 * Returns: true if valid, false if invalid
 */
static inline bool hrc_check_ops_validity(struct hrc_hw_handle *hrc_hdl)
{
	return hrc_check_desc_validity(hrc_hdl) && !IS_ERR_OR_NULL(hrc_hdl->private->desc->ops);
}

u32 hrc_read(struct hrc_hw_handle *hrc_hdl, u32 reg)
{
	if (!hrc_check_private_validity(hrc_hdl))
		return 0;

	return readl(hrc_hdl->private->reg_base + reg);
}

int hrc_write(struct hrc_hw_handle *hrc_hdl, u32 reg, u32 val)
{
	if (!hrc_check_private_validity(hrc_hdl))
		return -EINVAL;

	writel(val, hrc_hdl->private->reg_base + reg);
	return 0;
}

u32 hrc_read_mask(struct hrc_hw_handle *hrc_hdl, u32 reg, u32 mask)
{
	u32 reg_val;

	if (!hrc_check_private_validity(hrc_hdl))
		return 0;

	reg_val = readl(hrc_hdl->private->reg_base + reg);
	return (reg_val & mask) >> (ffs(mask) - 1);
}

int hrc_write_mask(struct hrc_hw_handle *hrc_hdl, u32 reg, u32 mask, u32 val)
{
	u32 reg_val;

	if (!hrc_check_private_validity(hrc_hdl))
		return -EINVAL;

	reg_val = readl(hrc_hdl->private->reg_base + reg);
	reg_val &= ~(mask);
	reg_val |= val << (ffs(mask) - 1);
	writel(reg_val, hrc_hdl->private->reg_base + reg);
	return 0;
}

int hrc_reg_dump(struct hrc_hw_handle *hrc_hdl, char *buf, int n)
{
	int i, j;
	const struct hrc_hw_reg_range *reg_range;

	if (!hrc_check_desc_validity(hrc_hdl))
		return -EINVAL;

	reg_range = hrc_hdl->private->desc->reg_range;

	for (i = 0; i < HRC_HW_REG_RANGE_MAX_SIZE; i++) {
		for (j = reg_range[i].start; j < reg_range[i].end; j += 16) {
			if (!buf)
				hrc_inf("0x%08x: 0x%08x 0x%08x 0x%08x 0x%08x\n",
					j,
					hrc_read(hrc_hdl, j + 0),
					hrc_read(hrc_hdl, j + 4),
					hrc_read(hrc_hdl, j + 8),
					hrc_read(hrc_hdl, j + 12));
			else
				n += sprintf(buf + n, "0x%08x: 0x%08x 0x%08x 0x%08x 0x%08x\n",
					     j,
					     hrc_read(hrc_hdl, j + 0),
					     hrc_read(hrc_hdl, j + 4),
					     hrc_read(hrc_hdl, j + 8),
					     hrc_read(hrc_hdl, j + 12));
		}
	}

	return n;
}

static bool __hrc_check_size(struct hrc_hw_handle *hrc_hdl, u32 input_width, u32 input_height,
			     u32 output_width, u32 output_height)
{
	const struct hrc_hw_desc *desc;

	if (!hrc_check_desc_validity(hrc_hdl))
		return false;

	desc = hrc_hdl->private->desc;

	if (input_width < desc->min_width || input_width > desc->max_width)
		return false;
	if (output_width < desc->min_width || output_width > desc->max_width)
		return false;
	if (input_height < desc->min_height || input_height > desc->max_height)
		return false;
	if (output_height < desc->min_height || output_height > desc->max_height)
		return false;

	if (input_width != output_width && !(desc->scaler & HRC_SCALER_HOR))
		return false;
	if (input_height != output_height && (!(desc->scaler & HRC_SCALER_VER) && !(desc->dsm)))
		return false;

	if (hrc_check_ops_validity(hrc_hdl) && desc->ops->check_size) {
		return desc->ops->check_size(hrc_hdl, input_width, input_height,
					     output_width, output_height);
	}

	return true;
}

static bool __hrc_check_format(struct hrc_hw_handle *hrc_hdl,
			       enum hrc_fmt input_format,
			       enum hrc_fmt output_format)
{
	int i, j;
	const struct hrc_hw_fmt *fmt_table;
	u32 fmt_table_size;

	if (!hrc_check_desc_validity(hrc_hdl))
		return false;

	fmt_table = hrc_hdl->private->desc->fmt;
	fmt_table_size = hrc_hdl->private->desc->fmt_size;

	for (i = 0; i < fmt_table_size; i++) {
		if (input_format != fmt_table[i].input_format)
			continue;

		for (j = 0; j < fmt_table[i].output_format_size; j++)
			if (output_format == fmt_table[i].output_format[j])
				return true;
	}

	return false;
}

static bool __hrc_check_color_space(struct hrc_hw_handle *hrc_hdl,
				    enum hrc_color_space input_cs,
				    enum hrc_color_space output_cs)
{
	int i, j;
	const struct hrc_hw_color_space *cs_table;
	u32 cs_table_size;

	if (!hrc_check_desc_validity(hrc_hdl))
		return false;

	cs_table = hrc_hdl->private->desc->cs;
	cs_table_size = hrc_hdl->private->desc->cs_size;

	for (i = 0; i < cs_table_size; i++) {
		if (input_cs != cs_table[i].input_cs)
			continue;

		for (j = 0; j < cs_table[i].output_cs_size; j++)
			if (output_cs == cs_table[i].output_cs[j])
				return true;
	}

	return false;
}

static bool __hrc_check_quantization(struct hrc_hw_handle *hrc_hdl,
				     enum hrc_quantization input_quan,
				     enum hrc_quantization output_quan)
{
	int i, j;
	const struct hrc_hw_quantization *quan_table;
	u32 quan_table_size;

	if (!hrc_check_desc_validity(hrc_hdl))
		return false;

	quan_table = hrc_hdl->private->desc->quan;
	quan_table_size = hrc_hdl->private->desc->quan_size;

	for (i = 0; i < quan_table_size; i++) {
		if (input_quan != quan_table[i].input_quan)
			continue;

		for (j = 0; j < quan_table[i].output_quan_size; j++)
			if (output_quan == quan_table[i].output_quan[j])
				return true;
	}

	return false;
}

int sunxi_hrc_hardware_enable(struct hrc_hw_handle *hrc_hdl)
{
	if (!hrc_check_ops_validity(hrc_hdl) ||
	    IS_ERR_OR_NULL(hrc_hdl->private->desc->ops->enable))
		return -EINVAL;

	return hrc_hdl->private->desc->ops->enable(hrc_hdl);
}

int sunxi_hrc_hardware_disable(struct hrc_hw_handle *hrc_hdl)
{
	if (!hrc_check_ops_validity(hrc_hdl) ||
	    IS_ERR_OR_NULL(hrc_hdl->private->desc->ops->disable))
		return -EINVAL;

	return hrc_hdl->private->desc->ops->disable(hrc_hdl);
}

int sunxi_hrc_hardware_reset(struct hrc_hw_handle *hrc_hdl)
{
	if (!hrc_check_ops_validity(hrc_hdl) ||
	    IS_ERR_OR_NULL(hrc_hdl->private->desc->ops->reset))
		return -EINVAL;

	return hrc_hdl->private->desc->ops->reset(hrc_hdl);
}

int sunxi_hrc_hardware_get_size_range(struct hrc_hw_handle *hrc_hdl, struct hrc_size_range *size)
{
	const struct hrc_hw_desc *desc;

	if (!hrc_check_desc_validity(hrc_hdl) || IS_ERR_OR_NULL(size))
		return -EINVAL;

	desc = hrc_hdl->private->desc;
	size->min_width    = desc->min_width;
	size->min_height   = desc->min_height;
	size->max_width    = desc->max_width;
	size->max_height   = desc->max_height;
	size->align_width  = desc->align_width;
	size->align_height = desc->align_height;
	return 0;
}

int sunxi_hrc_hardware_get_format(struct hrc_hw_handle *hrc_hdl,
				  enum hrc_fmt in_format,
				  enum hrc_fmt *out_format)
{
	if (!hrc_check_handle_validity(hrc_hdl) || IS_ERR_OR_NULL(out_format))
		return -EINVAL;

	if (!__hrc_check_format(hrc_hdl, in_format, *out_format))
		/* returns the recommended value */
		*out_format = in_format;

	return 0;
}

int sunxi_hrc_hardware_get_color_space(struct hrc_hw_handle *hrc_hdl,
				       enum hrc_color_space input_cs,
				       enum hrc_color_space *output_cs)
{
	if (!hrc_check_handle_validity(hrc_hdl) || IS_ERR_OR_NULL(output_cs))
		return -EINVAL;

	if (!__hrc_check_color_space(hrc_hdl, input_cs, *output_cs))
		/* returns the recommended value */
		*output_cs = input_cs;

	return 0;
}

int sunxi_hrc_hardware_get_quantization(struct hrc_hw_handle *hrc_hdl,
					enum hrc_quantization input_quan,
					enum hrc_quantization *output_quan)
{
	if (!hrc_check_handle_validity(hrc_hdl) || IS_ERR_OR_NULL(output_quan))
		return -EINVAL;

	if (!__hrc_check_quantization(hrc_hdl, input_quan, *output_quan))
		/* returns the recommended value */
		*output_quan = input_quan;

	return 0;
}

int sunxi_hrc_hardware_check(struct hrc_hw_handle *hrc_hdl, struct hrc_apply_data *data)
{
	int ret;

	if (!hrc_check_handle_validity(hrc_hdl) || IS_ERR_OR_NULL(data))
		return -EINVAL;

	if (data->dirty & HRC_APPLY_PARAM_DIRTY || data->dirty & HRC_APPLY_ALL_DIRTY) {
		ret = __hrc_check_size(hrc_hdl, data->input.width, data->input.height,
				       data->output.width, data->output.height);
		if (!ret) {
			hrc_err("check size error! [IN]: %dx%d [OUT]: %dx%d\n",
				data->input.width, data->input.height,
				data->output.width, data->output.height);
			return -EINVAL;
		}

		ret = __hrc_check_format(hrc_hdl, data->input.format, data->output.format);
		if (!ret) {
			hrc_err("check format error! [IN]: %d [OUT]: %d\n",
				data->input.format, data->output.format);
			return -EINVAL;
		}

		ret = __hrc_check_color_space(hrc_hdl, data->input.cs, data->output.cs);
		if (!ret) {
			hrc_err("check color space error! [IN]: %d [OUT]: %d\n",
				data->input.cs, data->output.cs);
			return -EINVAL;
		}

		ret = __hrc_check_quantization(hrc_hdl, data->input.quantization,
					       data->output.quantization);
		if (!ret) {
			hrc_err("check quantization error! [IN]: %d [OUT]: %d\n",
				data->input.quantization, data->output.quantization);
			return -EINVAL;
		}
	}

	return 0;
}

int sunxi_hrc_hardware_apply(struct hrc_hw_handle *hrc_hdl, struct hrc_apply_data *data)
{
	int ret = 0;

	if (!hrc_check_handle_validity(hrc_hdl) || IS_ERR_OR_NULL(data))
		return -EINVAL;

	ret = sunxi_hrc_hardware_check(hrc_hdl, data);
	if (ret)
		return ret;

	if (!hrc_check_ops_validity(hrc_hdl))
		return -EINVAL;

	if (data->dirty & HRC_APPLY_PARAM_DIRTY || data->dirty & HRC_APPLY_ALL_DIRTY) {
		if (hrc_hdl->private->desc->ops->config_param) {
			ret = hrc_hdl->private->desc->ops->config_param(hrc_hdl, data->input, data->output);
			if (ret)
				return ret;
		}
		data->dirty &= ~HRC_APPLY_PARAM_DIRTY;
	}

	if (data->dirty & HRC_APPLY_ADDR_DIRTY || data->dirty & HRC_APPLY_ALL_DIRTY) {
		if (hrc_hdl->private->desc->ops->refresh_output_address) {
			ret = hrc_hdl->private->desc->ops->refresh_output_address(hrc_hdl, data->output);
			if (ret)
				return ret;
		}
		data->dirty &= ~HRC_APPLY_ADDR_DIRTY;
	}

	data->dirty &= ~HRC_APPLY_ALL_DIRTY;
	return 0;
}

int sunxi_hrc_hardware_commit(struct hrc_hw_handle *hrc_hdl)
{
	if (!hrc_check_ops_validity(hrc_hdl) ||
	    IS_ERR_OR_NULL(hrc_hdl->private->desc->ops->commit))
		return -EINVAL;

	return hrc_hdl->private->desc->ops->commit(hrc_hdl);
}

int sunxi_hrc_hardware_get_irq_state(struct hrc_hw_handle *hrc_hdl, u32 *state)
{
	if (!hrc_check_ops_validity(hrc_hdl) ||
	    IS_ERR_OR_NULL(hrc_hdl->private->desc->ops->get_irq_state) ||
	    IS_ERR_OR_NULL(state))
		return -EINVAL;

	return hrc_hdl->private->desc->ops->get_irq_state(hrc_hdl, state);
}

int sunxi_hrc_hardware_clr_irq_state(struct hrc_hw_handle *hrc_hdl, u32 state)
{
	if (!hrc_check_ops_validity(hrc_hdl) ||
	    IS_ERR_OR_NULL(hrc_hdl->private->desc->ops->clr_irq_state))
		return -EINVAL;

	return hrc_hdl->private->desc->ops->clr_irq_state(hrc_hdl, state);
}

int sunxi_hrc_hardware_dump(struct hrc_hw_handle *hrc_hdl, char *buf, int n)
{
	if (!hrc_check_ops_validity(hrc_hdl) ||
	    IS_ERR_OR_NULL(hrc_hdl->private->desc->ops->dump) ||
	    IS_ERR_OR_NULL(buf))
		return -EINVAL;

	return hrc_hdl->private->desc->ops->dump(hrc_hdl, buf, n);
}

struct hrc_hw_handle *sunxi_hrc_handle_create(struct hrc_hw_create_info *info)
{
	struct resource *iores;
	const struct hrc_hw_desc *desc;
	struct hrc_hw_handle *hrc_hdl = NULL;
	int ret;

	if (IS_ERR_OR_NULL(info))
		return ERR_PTR(-EINVAL);

	desc = get_hrc_desc(info->version);
	if (IS_ERR_OR_NULL(desc))
		return ERR_PTR(-ENODEV);

	hrc_hdl = kmalloc(sizeof(*hrc_hdl), GFP_KERNEL | __GFP_ZERO);
	if (IS_ERR_OR_NULL(hrc_hdl))
		return ERR_PTR(-ENOMEM);

	hrc_hdl->private = kmalloc(sizeof(*hrc_hdl->private), GFP_KERNEL | __GFP_ZERO);
	if (IS_ERR_OR_NULL(hrc_hdl->private)) {
		kfree(hrc_hdl);
		return ERR_PTR(-ENOMEM);
	}

	memcpy(&hrc_hdl->info, info, sizeof(hrc_hdl->info));
	hrc_hdl->private->desc = desc;

	iores = platform_get_resource(info->pdev, IORESOURCE_MEM, 0);
	hrc_hdl->private->reg_base = devm_ioremap_resource(&info->pdev->dev, iores);
	if (IS_ERR(hrc_hdl->private->reg_base)) {
		kfree(hrc_hdl->private);
		kfree(hrc_hdl);
		return ERR_PTR(PTR_ERR(hrc_hdl->private->reg_base));
	}

	// Check hardware version validity
	if (desc->version != info->version) {
		hrc_err("Hardware version mismatch: expected 0x%x, got 0x%x\n",
			info->version, desc->version);
		kfree(hrc_hdl->private);
		kfree(hrc_hdl);
		return ERR_PTR(-EINVAL);
	}

	// Initialize hardware to default state
	ret = sunxi_hrc_hardware_reset(hrc_hdl);
	if (ret) {
		hrc_err("Failed to reset hardware: %d\n", ret);
		kfree(hrc_hdl->private);
		kfree(hrc_hdl);
		return ERR_PTR(ret);
	}

	return hrc_hdl;
}

void sunxi_hrc_handle_destory(struct hrc_hw_handle *hrc_hdl)
{
	if (!hrc_check_handle_validity(hrc_hdl))
		return;

	kfree(hrc_hdl->private);
	kfree(hrc_hdl);
}
