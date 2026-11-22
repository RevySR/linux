// SPDX-License-Identifier: GPL-2.0-or-later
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

#include "vep_debug.h"
#include "vep_utils.h"
#include "../sunxi_vep.h"
#include <linux/mutex.h>
#include <linux/list.h>
#include <linux/slab.h>
#include <drm/drm_fourcc.h>
#include <linux/version.h>

static struct device *dma_dev;
#define TAG "[VEP_UTILS]"

void vep_utils_set_dma_dev(struct device *dev)
{
	dma_dev = dev;
}

static struct info_mem vep_mem[MAX_VEP_MEM_INDEX];
static void *vep_malloc(__u32 bytes_num, uintptr_t *phy_addr)
{
	void *address = NULL;

#if IS_ENABLED(CONFIG_ION_SUNXI)
	u32 actual_bytes;

	if (bytes_num != 0) {
		actual_bytes = PAGE_ALIGN(bytes_num);

		address = dma_alloc_coherent(dma_dev, actual_bytes,
					     (dma_addr_t *)phy_addr,
					     GFP_KERNEL);
		if (address) {
			VEP_INFO("dma_alloc_coherent ok, address=0x%p, size=0x%x\n",
				 (void *)(*(unsigned long *)phy_addr), bytes_num);
			return address;
		}

		VEP_ERR("dma_alloc_coherent fail, size=0x%x\n", bytes_num);
		return NULL;
	}
	VEP_ERR("%s size is zero\n", __func__);
#else
	unsigned int map_size = 0;
	struct page *page;

	if (bytes_num != 0) {
		map_size = PAGE_ALIGN(bytes_num);
		page = alloc_pages(GFP_KERNEL, get_order(map_size));
		if (page) {
			address = page_address(page);
			if (!address) {
				free_pages((unsigned long)(page),
					   get_order(map_size));
				VEP_ERR("page_address fail!\n");
				return NULL;
			}
			*phy_addr = virt_to_phys(address);
			return address;
		}
		VEP_ERR("alloc_pages fail!\n");
		return NULL;
	}
	VEP_ERR("%s size is zero\n", __func__);
#endif

	return NULL;
}

static void vep_free(void *virt_addr, void *phy_addr, unsigned int size)
{
#if IS_ENABLED(CONFIG_ION_SUNXI)
	u32 actual_bytes;

	actual_bytes = PAGE_ALIGN(size);
	if (phy_addr && virt_addr)
		dma_free_coherent(dma_dev, actual_bytes, virt_addr,
				  (dma_addr_t)phy_addr);
#else
	unsigned int map_size = PAGE_ALIGN(size);
	unsigned int page_size = map_size;

	if (!virt_addr)
		return;

	free_pages((unsigned long)virt_addr, get_order(page_size));
#endif
}

static __s32 vep_get_free_mem_index(void)
{
	__u32 i = 0;

	for (i = 0; i < MAX_VEP_MEM_INDEX; i++) {
		if (vep_mem[i].b_used == 0)
			return i;
	}
	return -1;
}

int vep_mem_request(__u32 size, u64 *phyaddr)
{
	__s32 sel;
	unsigned long ret = 0;
	uintptr_t phy_addr;

	sel = vep_get_free_mem_index();
	if (sel < 0) {
		VEP_ERR("vep_get_free_mem_index fail!\n");
		return -EINVAL;
	}

	ret = (unsigned long)vep_malloc(size, &phy_addr);
	if (ret != 0) {
		vep_mem[sel].virt_addr = (void *)ret;
		memset(vep_mem[sel].virt_addr, 0, size);
		vep_mem[sel].phy_addr = phy_addr;
		vep_mem[sel].mem_len = size;
		vep_mem[sel].b_used = 1;
		*phyaddr = phy_addr;

		VEP_INFO("map_vep_memory[%d]: pa=%016lx va=%p size:0x%x\n", sel,
			  vep_mem[sel].phy_addr, vep_mem[sel].virt_addr, size);
		return sel;
	}
	VEP_ERR("fail to alloc reserved memory!\n");
	return -ENOMEM;
}

int vep_mem_release(__u32 sel)
{
	if (vep_mem[sel].b_used == 0) {
		VEP_ERR("mem not used in %s: %d\n", __func__, sel);
		return -EINVAL;
	}

	vep_free((void *)vep_mem[sel].virt_addr, (void *)vep_mem[sel].phy_addr,
		 vep_mem[sel].mem_len);
	memset(&vep_mem[sel], 0, sizeof(vep_mem[sel]));

	return 0;
}

#if (LINUX_VERSION_CODE >= KERNEL_VERSION(5, 4, 0))
static struct vep_dma_item *vep_dma_item_create(struct dma_buf *dmabuf,
						 struct dma_buf_attachment *attach,
						 struct sg_table *sgt,
						 enum dma_data_direction dir)
{
	struct vep_dma_item *item;

	item = kzalloc(sizeof(*item), GFP_KERNEL);
	if (!item) {
		VEP_ERR(TAG "alloc mem for dma_item fail\n");
		return NULL;
	}

	item->buf = dmabuf;
	item->attach = attach;
	item->sgt_org = sgt;
	item->sgt_bak = NULL;
	item->dir = dir;
	item->dma_addr = sg_dma_address(sgt->sgl);

	return item;
}

void vep_dma_buf_self_unmap(struct vep_dma_item *item)
{
	if (item) {
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 0))
		dma_buf_unmap_attachment_unlocked(item->attach,
						  item->sgt_org, item->dir);
#else
		dma_buf_unmap_attachment(item->attach,
					 item->sgt_org, item->dir);
#endif
		dma_buf_detach(item->buf, item->attach);
		dma_buf_put(item->buf);
		kfree(item);
	}
}
#else
static struct vep_dma_item *vep_dma_item_create(struct dma_buf *dmabuf,
						struct dma_buf_attachment *attach,
						struct sg_table *sgt,
						enum dma_data_direction dir)
{
	struct vep_dma_item *item;
	struct sg_table *sgt_bak = NULL;
	struct scatterlist *sgl, *sgl_bak;
	s32 sg_count = 0;
	int i;

	/* DEFINE_DMA_ATTRS(attrs);
	 * dma_set_attr(DMA_ATTR_SKIP_CPU_SYNC, &attrs);
	 */

	item = kzalloc(sizeof(*item), GFP_KERNEL);
	if (!item) {
		VEP_ERR(TAG "alloc mem for dma_item fail\n");
		return NULL;
	}

	sgt_bak = kzalloc(sizeof(*sgt_bak), GFP_KERNEL);
	if (!sgt_bak) {
		VEP_ERR(TAG "alloc mem for sgt_bak fail\n");
		goto err_item_kfree;
	}
	if (sg_alloc_table(sgt_bak, sgt->nents, GFP_KERNEL)) {
		VEP_ERR(TAG "alloc sgt fail\n");
		goto err_sgt_kfree;
	}

	sgl_bak = sgt_bak->sgl;
	for_each_sg(sgt->sgl, sgl, sgt->nents, i)  {
		sg_set_page(sgl_bak, sg_page(sgl), sgl->length, sgl->offset);
		sgl_bak = sg_next(sgl_bak);
	}
	sg_count = dma_map_sg_attrs(dma_dev, sgt_bak->sgl,
					sgt_bak->nents, dir, DMA_ATTR_SKIP_CPU_SYNC);
	if (sg_count != 1) {
		VEP_ERR(TAG "dma_map_sg_attrs failed:%d\n", sg_count);
		goto err_free_sgt;
	}

	item->buf = dmabuf;
	item->attach = attach;
	item->sgt_org = sgt;
	item->sgt_bak = sgt_bak;
	item->dir = dir;
	item->dma_addr = sg_dma_address(sgt_bak->sgl);

	return item;

err_free_sgt:
	sg_free_table(sgt_bak);

err_sgt_kfree:
	kfree(sgt_bak);

err_item_kfree:
	kfree(item);

	return NULL;
}

void vep_dma_buf_self_unmap(struct vep_dma_item *item)
{
	/* DEFINE_DMA_ATTRS(attrs);
	 * dma_set_attr(DMA_ATTR_SKIP_CPU_SYNC, &attrs);
	 */
	if (item) {
		dma_unmap_sg_attrs(dma_dev, item->sgt_bak->sgl,
					item->sgt_bak->nents, item->dir,
					DMA_ATTR_SKIP_CPU_SYNC);
		dma_buf_unmap_attachment(item->attach, item->sgt_bak, item->dir);
		sg_free_table(item->sgt_bak);
		kfree(item->sgt_bak);
		dma_buf_detach(item->buf, item->attach);
		dma_buf_put(item->buf);

		kfree(item);
	}
}
#endif

struct vep_dma_item *vep_dma_buf_self_map(int fd, enum dma_data_direction dir)
{
	struct vep_dma_item *dma_item = NULL;

	struct dma_buf *dmabuf = NULL;
	struct dma_buf_attachment *attach = NULL;
	struct sg_table *sgt = NULL;

	dmabuf = dma_buf_get(fd);
	if (IS_ERR(dmabuf)) {
		VEP_ERR(TAG "dma buf get fail. fd=%d\n", fd);
		return NULL;
	}

	attach = dma_buf_attach(dmabuf, dma_dev);
	if (IS_ERR(attach)) {
		VEP_ERR(TAG "dma buf attach fail\n");
		goto out_buf_put;
	}

#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 0))
	sgt = dma_buf_map_attachment_unlocked(attach, dir);
	if (IS_ERR_OR_NULL(sgt)) {
		VEP_ERR(TAG "dma_buf_map_attachment_unlocked fail\n");
		goto out_buf_detach;
	}
#else
	sgt = dma_buf_map_attachment(attach, dir);
	if (IS_ERR_OR_NULL(sgt)) {
		VEP_ERR(TAG "dma_buf_map_attachment fail\n");
		goto out_buf_detach;
	}
#endif

	dma_item = vep_dma_item_create(dmabuf, attach, sgt, dir);
	if (dma_item)
		return dma_item;

/* out_buf_unmap: */
#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 0)
	dma_buf_unmap_attachment_unlocked(attach, sgt, dir);
#else
	dma_buf_unmap_attachment(attach, sgt, dir);
#endif

out_buf_detach:
	dma_buf_detach(dmabuf, attach);

out_buf_put:
	dma_buf_put(dmabuf);

	return dma_item;
}

struct vep_mapped_buf *vep_dma_buf_alloc_map(u32 size)
{
	struct vep_mapped_buf *mbuf =
		kzalloc(sizeof(*mbuf), GFP_KERNEL);
	if (!mbuf) {
		VEP_ERR(TAG "kzalloc for mapped buf fail, size=%d\n",
			(u32)sizeof(*mbuf));
		return NULL;
	}

	mbuf->size_request = size;
	mbuf->size_alloced = VEP_ALIGN(size, 2);
	mbuf->vir_addr = dma_alloc_coherent(dma_dev,
						mbuf->size_alloced,
						&mbuf->dma_addr, GFP_KERNEL);
	if (!mbuf->vir_addr) {
		VEP_ERR(TAG "dma_alloc_coherent fail, size=0x%x->0x%x\n",
			mbuf->size_request, mbuf->size_alloced);
		kfree(mbuf);
		return NULL;
	}

	VEP_ERR(TAG "%s: addr[%p,%x], size=0x%x\n", __func__,
		mbuf->vir_addr, (unsigned int)mbuf->dma_addr, mbuf->size_alloced);

	return mbuf;
}

void vep_dma_buf_unmap_free(struct vep_mapped_buf *mbuf)
{
	if (mbuf) {
		VEP_ERR(TAG "%s: addr[%p,%x], size=0x%x\n", __func__,
			mbuf->vir_addr, (unsigned int)mbuf->dma_addr, mbuf->size_alloced);
		dma_free_coherent(dma_dev, mbuf->size_alloced,
					mbuf->vir_addr, mbuf->dma_addr);
		kfree(mbuf);
	}
}

const char *vep_format_to_string(u32 format)
{
	switch (format) {
	case VEP_FORMAT_YUV420_YU12:
		return "YU12";
	case VEP_FORMAT_YUV420_YV12:
		return "YV12";
	case VEP_FORMAT_YUV422_YU16:
		return "YU16";
	case VEP_FORMAT_YUV422_YV16:
		return "YV16";
	case VEP_FORMAT_YUV420SP_NV12:
		return "NV12";
	case VEP_FORMAT_YUV420SP_NV21:
		return "NV21";
	case VEP_FORMAT_YUV422SP_NV16:
		return "NV16";
	case VEP_FORMAT_YUV422SP_NV61:
		return "NV61";
	case VEP_FORMAT_YUV420SP_NV21_10BIT:
		return "NV21_10bit";
	case VEP_FORMAT_YUV420SP_NV12_10BIT:
		return "NV12_10bit";
	case VEP_FORMAT_YUV422SP_NV61_10BIT:
		return "NV61_10bit";
	case VEP_FORMAT_YUV422SP_NV16_10BIT:
		return "NV16_10bit";
	case VEP_FORMAT_AYUV10:
		return "AYUV10";
	default:
		VEP_INFO(TAG "%s format(0x%x)\n", __func__, format);
		return "unknown format";
	}
}

u32 vep_format_get_planar_num(u32 format)
{
	switch (format) {
	case VEP_FORMAT_YUV420_YU12:
	case VEP_FORMAT_YUV420_YV12:
	case VEP_FORMAT_YUV422_YU16:
	case VEP_FORMAT_YUV422_YV16:
		return 3;
	case VEP_FORMAT_YUV420SP_NV12:
	case VEP_FORMAT_YUV420SP_NV21:
	case VEP_FORMAT_YUV422SP_NV16:
	case VEP_FORMAT_YUV422SP_NV61:
	case VEP_FORMAT_YUV420SP_NV21_10BIT:
	case VEP_FORMAT_YUV420SP_NV12_10BIT:
	case VEP_FORMAT_YUV422SP_NV61_10BIT:
	case VEP_FORMAT_YUV422SP_NV16_10BIT:
		return 2;
	default:
		VEP_ERR(TAG "%s:%s\n", __func__,
			vep_format_to_string(format));
		return 1;
	}
}

u32 vep_format_get_uvseq(u32 format)
{
	switch (format) {
	case VEP_FORMAT_YUV420SP_NV21:
	case VEP_FORMAT_YUV422SP_NV61:
	case VEP_FORMAT_YUV420_YV12:
	case VEP_FORMAT_YUV422_YV16:
	case VEP_FORMAT_YUV420SP_NV21_10BIT:
	case VEP_FORMAT_YUV422SP_NV61_10BIT:
		return VEP_UVSEQ_VU;
	default:
		return VEP_UVSEQ_UV;
	}
}

/*
 * convert format to the format that indecated in VEP HW
 */
u32 vep_format_convert_index(u32 format)
{
	switch (format) {
	/* YV12 YV21 */
	case VEP_FORMAT_YUV420_YV12:
	case VEP_FORMAT_YUV420_YU12:
		return 0;
	case VEP_FORMAT_YUV420SP_NV12:
	case VEP_FORMAT_YUV420SP_NV21:
		return 1;
	/* YV16 YV61 */
	case VEP_FORMAT_YUV422_YV16:
	case VEP_FORMAT_YUV422_YU16:
		return 2;
	case VEP_FORMAT_YUV422SP_NV16:
	case VEP_FORMAT_YUV422SP_NV61:
		return 3;
	default:
		VEP_ERR("unknown format=%s(0x%x)\n", vep_format_to_string(format), format);
		return 0;
	}
}
