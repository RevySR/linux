// SPDX-License-Identifier: GPL-2.0
/*
 * sunxi's rproc user data handle
 * operation interface of user data handle for rproc.
 *
 * Copyright (C) 2023 Allwinnertech - All Rights Reserved
 *
 * Author: shihongfu <shihongfu@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */

#include "sunxi_rproc_rsc_helper.h"
#include "sunxi_rproc_rsc_helper_i.h"
#include "../sunxi_rproc_load_partition.h"
#include <linux/slab.h>

#define LOAD_SHARED_MEM_INFO		(0xfe)
#define LOAD_FROM_PARTITION		(0xff)

static inline int load_user_resource(struct device *dev, struct rsc_node *rsc)
{
	int ret;
	struct fw_rsc_user_resource *info = rsc->rsc_info;

	switch (info->src_type) {
	case LOAD_FROM_PARTITION:
		ret = load_from_partition(info->src_name, rsc->cache, info->len);
		dev_info(dev, "user_resource: load_from_partition(%s, %u) return %d\n",
			 info->src_name, (unsigned int)info->len, ret);
		return ret;
	case LOAD_SHARED_MEM_INFO:
		ret = load_shared_mem_info(info->src_name, rsc->cache, info->len);
		dev_info(dev, "user_resource: load_shared_mem_info(%s, %u) return %d\n",
		       info->src_name, (unsigned int)info->len, ret);
		return ret;
	default:
		dev_info(dev, "src type unknown: %u\n", (unsigned int)info->src_type);
		return -EINVAL;
	}
}

static void show_rsc_user_resource(struct device *dev, void *_info)
{
	struct fw_rsc_user_resource *info = _info;

	dev_info(dev, "user_resource: src_type: %u, da: %lx, len: %u, reserved: %u, name: %s\n",
		 (unsigned int)info->src_type, (unsigned long)info->da,
		 (unsigned int)info->len, (unsigned int)info->reserved, info->src_name);
}

static int prepare_rsc_user_resource(struct device *dev, struct rsc_node *rsc)
{
	struct sunxi_rproc_rsc_helper_dev *rsc_helper_dev = dev_to_rsc_helper_dev(dev);
	struct rproc *rproc = rsc_helper_dev->rproc;
	struct fw_rsc_user_resource *info;
	int ret, is_data_loaded;

	dev_dbg(dev, "rproc rsc table info: table_ptr=%px, clean_table=%px, cached_table=%px",
		rproc->table_ptr, rproc->clean_table, rproc->cached_table);

	dev_dbg(dev, "rsc info: addr=%px, table_addr=%px\n", rsc->rsc_info, rsc->rsc_table);

	if (rsc->rsc_table != rproc->table_ptr) {
		info = (void *)rproc->table_ptr + (rsc->rsc_info - rsc->rsc_table);
		dev_info(dev, "rsc table is changed: %px -> %px, update the rsc addr: %px -> %px\n",
			rsc->rsc_table, rproc->table_ptr, rsc->rsc_info, info);
		rsc->rsc_info = info;
		rsc->rsc_table = rproc->table_ptr;
	} else {
		info = rsc->rsc_info;
	}

	if (rproc->state == RPROC_DETACHED) {
		/* We need to check flags only when the rproc has been booted on early stage */
		if (info->flags & AUR_FLAG_DATA_LOADED) {
			/* the data has been loaded on early stage(bootloader stage) */
			dev_info(dev, "the data of amp user resource('%s') has been loaded on early stage, skip load!\n",
				info->src_name);
			return 0;
		}

		dev_info(dev, "the data of amp user resource('%s') is not loaded on early stage, try to load!\n",
			info->src_name);
	}

	is_data_loaded = 0;
	if (!rsc->cache) {
		rsc->cache = kzalloc(info->len, GFP_KERNEL);
		if (!rsc->cache) {
			ret = -ENOMEM;
			goto err_out;
		}
		ret = load_user_resource(dev, rsc);
		if (ret < 0)
			goto err_out;
	}

	ret = copy_to_rproc_da(rproc, (u64)info->da, rsc->cache, info->len);
	if (ret) {
		dev_err(dev, "user_resource: copy_to_rproc_da(%lu, %u) failed! return %d\n",
			(unsigned long)info->da, (unsigned int)info->len, ret);
		goto err_out;
	}

	// this rsc's src may be overwriten by user, so it need be reload when next time.
	kfree(rsc->cache);
	rsc->cache = NULL;

	is_data_loaded = 1;
	ret = 0;
err_out:
	if (ret && rsc->cache) {
		kfree(rsc->cache);
		rsc->cache = NULL;
	}

	if (is_data_loaded) {
		info->flags |= AUR_FLAG_DATA_LOADED;
	} else {
		info->flags &= ~AUR_FLAG_DATA_LOADED;
	}

	return ret;
}

const struct rsc_ops user_resource_ops = {
	.name = "user_resource",
	.type = RSC_TYPE_AW_USER_RESOURCE,
	.rsc_size = sizeof(struct fw_rsc_user_resource),
	.show_rsc = show_rsc_user_resource,
	.prepare_rsc = prepare_rsc_user_resource,
};
