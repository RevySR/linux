// SPDX-License-Identifier: GPL-2.0-or-later
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2007-2018 Allwinnertech Co., Ltd.
 *
 * This software is licensed under the terms of the GNU General Public
 * License version 2, as published by the Free Software Foundation, and
 * may be copied, distributed, and modified under those terms.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 */

#ifndef _VEP_UTILS_H_
#define _VEP_UTILS_H_

#include <linux/types.h>
#include <linux/dma-buf.h>

#define VEP_ALIGN(value, align) (((align) == 0) ? \
				(value) : \
				(((value) + ((align) - 1)) & ~((align) - 1)))

#define MAX_VEP_MEM_INDEX       100
#define VEP_TASK_CNT_MAX VEP_CLIENT_CNT_MAX

enum {
	VEP_UVSEQ_UV = 0, /* uv-combined: LSB U0V0U1V1 MSB */
	VEP_UVSEQ_VU = 1, /* uv-combined: LSB V0U0V1U1 MSB */
};

struct info_mem {
	unsigned long phy_addr;
	void *virt_addr;
	__u32 b_used;
	__u32 mem_len;
};

struct vep_dma_item {
	struct dma_buf *buf;
	struct dma_buf_attachment *attach;
	struct sg_table *sgt_org;
	struct sg_table *sgt_bak;
	enum dma_data_direction dir;
	dma_addr_t dma_addr;
};

struct vep_mapped_buf {
	u32 size_request;
	u32 size_alloced;
	void *vir_addr;
	dma_addr_t dma_addr;
};

void vep_utils_set_dma_dev(struct device *dev);
int vep_mem_release(__u32 sel);
int vep_mem_request(__u32 size, u64 *phyaddr);
struct vep_dma_item *vep_dma_buf_self_map(int fd, enum dma_data_direction dir);
void vep_dma_buf_self_unmap(struct vep_dma_item *item);
struct vep_mapped_buf *vep_dma_buf_alloc_map(u32 size);
void vep_dma_buf_unmap_free(struct vep_mapped_buf *mbuf);
const char *vep_format_to_string(u32 format);
u32 vep_format_get_planar_num(u32 format);
u32 vep_format_get_uvseq(u32 format);
u32 vep_format_convert_index(u32 format);

#endif /* #ifndef _VEP_UTILS_H_ */
