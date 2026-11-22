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

#include "../common/vep_debug.h"
#include "vep100.h"
#include "default_setting.h"
#include <linux/delay.h>

/* #include "ftc_alg.h" */

#define TAG "[DI_DEV]"

struct vep_reg_rcq {
	struct vep_reg reg_base;
	struct vep_mapped_buf buf;
};

union rcq_hd_dw0 {
	u32 dwval;
	struct {
		u32 len:24;
		u32 high_addr:8;
	} bits;
};

union rcq_hd_dirty {
	u32 dwval;
	struct {
		u32 dirty:1;
		u32 res0:31;
	} bits;
};

struct vep_rcq_head {
	u32 low_addr; /* 32 bytes align */
	union rcq_hd_dw0 dw0;
	union rcq_hd_dirty dirty;
	u32 reg_offset; /* offset_addr based on vep_reg_base */
};

struct vep_rcq_mem_info {
	dma_addr_t phy_addr;
	struct vep_rcq_head *vir_addr;
	u32 alloc_num;
	u32 cur_num;
};

static struct vep_reg vep_reg_base;
static struct vep_reg_rcq vep_reg_base_rcq;

struct vep_reg *vep_dev_get_reg_base(bool rcq_en)
{
	if (rcq_en)
		return &vep_reg_base_rcq.reg_base;
	else
		return &vep_reg_base;
}

void vep_dev_set_reg_base(void __iomem *iomap_base, struct vep_mapped_buf *mapbuf_base, bool rcq_en)
{
	void *reg_base = NULL;

	if (rcq_en) {
		reg_base = mapbuf_base->vir_addr;
		vep_reg_base_rcq.buf.vir_addr = mapbuf_base->vir_addr;
		vep_reg_base_rcq.buf.dma_addr = mapbuf_base->dma_addr;
		vep_reg_base_rcq.buf.size_request = mapbuf_base->size_request;
		vep_reg_base_rcq.buf.size_alloced = mapbuf_base->size_alloced;
		/*
		 * vep_reg_base_rcq.reg_base.top_reg       = (struct top_reg __force *)reg_base;
		 * vep_reg_base_rcq.reg_base.fe_top_reg    = (struct fe_top_reg __force *)(reg_base + 0x1000);
		 * vep_reg_base_rcq.reg_base.md_reg        = (struct md_reg __force *)(reg_base + 0x2000);
		 * vep_reg_base_rcq.reg_base.me_reg        = (struct me_reg __force *)(reg_base + 0x3000);
		 * vep_reg_base_rcq.reg_base.tnr_reg       = (struct tnr_reg __force *)(reg_base + 0x4000);
		 * vep_reg_base_rcq.reg_base.dlc_stat_reg  = (struct dlc_stat_reg __force *)(reg_base + 0x5000);
		 * vep_reg_base_rcq.reg_base.fmd_reg       = (struct fmd_reg __force *)(reg_base + 0x6000);
		 * vep_reg_base_rcq.reg_base.lce_start_reg = (struct lce_start_reg __force *)(reg_base + 0x7000);
		 * vep_reg_base_rcq.reg_base.be_top_reg    = (struct be_top_reg __force *)(reg_base + 0x10000);
		 * vep_reg_base_rcq.reg_base.dit_reg       = (struct dit_reg __force *)(reg_base + 0x11000);
		 * vep_reg_base_rcq.reg_base.snr_reg       = (struct snr_reg __force *)(reg_base + 0x12000);
		 */
		// reversed 20k
		vep_reg_base_rcq.reg_base.asu_reg       = (struct asu_reg __force *)(reg_base);
		/*
		 * vep_reg_base_rcq.reg_base.asu_reg       = (struct asu_reg __force *)(reg_base + 0x18000);
		 * vep_reg_base_rcq.reg_base.cti_reg       = (struct cti_reg __force *)(reg_base + 0x19000);
		 * vep_reg_base_rcq.reg_base.sharp_reg     = (struct sharp_reg __force *)(reg_base + 0x1A000);
		 * vep_reg_base_rcq.reg_base.dlc_map_reg   = (struct dlc_map_reg __force *)(reg_base + 0x1B000);
		 */
		/* reversed 4k */
		/*
		 * vep_reg_base_rcq.reg_base.lce_map_reg   = (struct lce_map_reg __force *)(reg_base + 0x1E000);
		 */
		/* reeversed 4k */
		/*
		 * vep_reg_base_rcq.reg_base.ftd_reg       = (struct ftd_reg __force *)(reg_base + 0x20000);
		 * vep_reg_base_rcq.reg_base.ftc_reg       = (struct ftc_reg __force *)(reg_base + 0x30000);
		 * vep_reg_base_rcq.reg_base.gtm_reg       = (struct gtm_reg __force *)(reg_base + 0x40000);
		 */
		VEP_ERR("set vep_reg_base_rcq dma_addr=0x%llx 0x%x %d 0x%lx %p", vep_reg_base_rcq.buf.dma_addr,
			mapbuf_base->size_request, mapbuf_base->size_alloced, sizeof(struct asu_reg),
			vep_reg_base_rcq.reg_base.asu_reg);
	}

	reg_base = iomap_base;
	vep_reg_base.top_reg       = (struct top_reg __force *)reg_base;
	vep_reg_base.fe_top_reg    = (struct fe_top_reg __force *)(reg_base + 0x1000);
	vep_reg_base.md_reg        = (struct md_reg __force *)(reg_base + 0x2000);
	vep_reg_base.me_reg        = (struct me_reg __force *)(reg_base + 0x3000);
	vep_reg_base.tnr_reg       = (struct tnr_reg __force *)(reg_base + 0x4000);
	vep_reg_base.dlc_stat_reg  = (struct dlc_stat_reg __force *)(reg_base + 0x5000);
	vep_reg_base.fmd_reg       = (struct fmd_reg __force *)(reg_base + 0x6000);
	vep_reg_base.lce_start_reg = (struct lce_start_reg __force *)(reg_base + 0x7000);
	vep_reg_base.be_top_reg    = (struct be_top_reg __force *)(reg_base + 0x10000);
	vep_reg_base.dit_reg       = (struct dit_reg __force *)(reg_base + 0x11000);
	vep_reg_base.snr_reg       = (struct snr_reg __force *)(reg_base + 0x12000);
	/* reversed 20k */
	vep_reg_base.asu_reg       = (struct asu_reg __force *)(reg_base + 0x18000);
	vep_reg_base.cti_reg       = (struct cti_reg __force *)(reg_base + 0x19000);
	vep_reg_base.sharp_reg     = (struct sharp_reg __force *)(reg_base + 0x1A000);
	vep_reg_base.dlc_map_reg   = (struct dlc_map_reg __force *)(reg_base + 0x1B000);
	/* reversed 4k */
	vep_reg_base.lce_map_reg   = (struct lce_map_reg __force *)(reg_base + 0x1E000);
	/* reeversed 4k */
	vep_reg_base.ftd_reg       = (struct ftd_reg __force *)(reg_base + 0x20000);
	vep_reg_base.ftc_reg       = (struct ftc_reg __force *)(reg_base + 0x30000);
	vep_reg_base.gtm_reg       = (struct gtm_reg __force *)(reg_base + 0x40000);
}

void vep_dev_exit(void)
{
	memset(&vep_reg_base, 0, sizeof(vep_reg_base));
}

u32 vep_dev_get_ip_version(void)
{
	return vep_reg_base.top_reg->ip_version.dwval;
}

void vep_dev_set_fb(struct init_para_vep *para)
{
	volatile struct vep_reg *reg = vep_dev_get_reg_base(false);
	u32 pixel_num = para->src_w * para->src_h;
	u32 pixel_be_num = 0;
	u64 addr[3] = {0, 0, 0};
	u64 addr_bottom[3] = {0, 0, 0};

	VEP_ERR("%s start", __func__);

	//set buffer addr and pitch
	if (!para->be_en) {
		if (para->in_pic_cur.dmafd >= 0) {
			VEP_ERR("%s start in_pic_cur=%d", __func__, para->in_pic_cur.dmafd);
			addr[0] = para->in_pic_cur.phy;
			addr[1] = para->in_pic_cur.phy + pixel_num;
			/* TODO: /4 is default format is YUV420P, /2 is YUV422P */
			addr[2] = para->in_pic_cur.phy + pixel_num + pixel_num / 2;
			VEP_ERR("fe_tAddr 0x%016llx 0x%016llx 0x%016llx", addr[0], addr[1], addr[2]);
			reg->fe_top_reg->fe_tAddr_cur[0].dwval = (u32)addr[0];
			reg->fe_top_reg->fe_tAddr_cur[1].dwval = (u32)addr[1];
			reg->fe_top_reg->fe_tAddr_cur[2].dwval = (u32)addr[2];
			reg->fe_top_reg->fe_curtAddrExt.bits.addr0 = (u8)(addr[0] >> 32);
			reg->fe_top_reg->fe_curtAddrExt.bits.addr1 = (u8)(addr[1] >> 32);
			reg->fe_top_reg->fe_curtAddrExt.bits.addr2 = (u8)(addr[2] >> 32);

			addr_bottom[0] = addr[0] + para->ystride_fe;
			addr_bottom[1] = addr[1] + para->cstride_fe;
			addr_bottom[2] = addr[2] + para->cstride_fe;
			reg->fe_top_reg->fe_bAddr_cur[0].dwval = (u32)addr_bottom[0];
			reg->fe_top_reg->fe_bAddr_cur[1].dwval = (u32)addr_bottom[1];
			reg->fe_top_reg->fe_bAddr_cur[2].dwval = (u32)addr_bottom[2];
			reg->fe_top_reg->fe_curbAddrExt.bits.addr0 = (u8)(addr_bottom[0] >> 32);
			reg->fe_top_reg->fe_curbAddrExt.bits.addr1 = (u8)(addr_bottom[1] >> 32);
			reg->fe_top_reg->fe_curbAddrExt.bits.addr2 = (u8)(addr_bottom[2] >> 32);
		}

		if (para->out_pic_fe.dmafd >= 0) {
			VEP_ERR("%s start out_pic_fe=%d phy=0x%016llx 1110",
				__func__, para->out_pic_fe.dmafd, para->out_pic_fe.phy);
			addr[0] = para->out_pic_fe.phy;
			addr[1] = para->out_pic_fe.phy + pixel_num;
			/* TODO: /4 is default format is YUV420P, /2 is YUV422P */
			addr[2] = para->out_pic_fe.phy + pixel_num + pixel_num / 2;
			VEP_ERR("%s set end with out_pic_fe 222 0x%016llx 0x%016llx 0x%016llx",
				__func__, addr[0], addr[1], addr[2]);
			reg->fe_top_reg->fe_outAddr[0].dwval = (u32)addr[0];
			reg->fe_top_reg->fe_outAddr[1].dwval = (u32)addr[1];
			reg->fe_top_reg->fe_outAddr[2].dwval = (u32)addr[2];
			reg->fe_top_reg->fe_outAddrExt.bits.addr0 = (u8)(addr[0] >> 32);
			reg->fe_top_reg->fe_outAddrExt.bits.addr1 = (u8)(addr[1] >> 32);
			reg->fe_top_reg->fe_outAddrExt.bits.addr2 = (u8)(addr[2] >> 32);
			VEP_ERR("%s set end with out_pic_fe", __func__);
		}

		if (para->in_pic_pre.dmafd >= 0) {
			VEP_ERR("%s start in_pic_pre phy=0x%016llx", __func__, para->in_pic_pre.phy);
			addr[0] = para->in_pic_pre.phy;
			addr[1] = para->in_pic_pre.phy + pixel_num;
			/* TODO: /4 is default format is YUV420P, /2 is YUV422P */
			addr[2] = para->in_pic_pre.phy + pixel_num + pixel_num / 2;
			VEP_ERR("fe_PreAddr 0x%016llx 0x%016llx 0x%016llx", addr[0], addr[1], addr[2]);
			reg->fe_top_reg->fe_tAddr_pre[0].dwval = (u32)addr[0];
			reg->fe_top_reg->fe_tAddr_pre[1].dwval = (u32)addr[1];
			reg->fe_top_reg->fe_tAddr_pre[2].dwval = (u32)addr[2];
			reg->fe_top_reg->fe_pretAddrExt.bits.addr0 = (u8)(addr[0] >> 32);
			reg->fe_top_reg->fe_pretAddrExt.bits.addr1 = (u8)(addr[1] >> 32);
			reg->fe_top_reg->fe_pretAddrExt.bits.addr2 = (u8)(addr[2] >> 32);
			addr_bottom[0] = addr[0] + para->ystride_fe;
			addr_bottom[1] = addr[1] + para->cstride_fe;
			addr_bottom[2] = addr[2] + para->cstride_fe;
			reg->fe_top_reg->fe_bAddr_pre[0].dwval = (u32)addr_bottom[0];
			reg->fe_top_reg->fe_bAddr_pre[1].dwval = (u32)addr_bottom[1];
			reg->fe_top_reg->fe_bAddr_pre[2].dwval = (u32)addr_bottom[2];
			reg->fe_top_reg->fe_prebAddrExt.bits.addr0 = (u8)(addr_bottom[0] >> 32);
			reg->fe_top_reg->fe_prebAddrExt.bits.addr1 = (u8)(addr_bottom[1] >> 32);
			reg->fe_top_reg->fe_prebAddrExt.bits.addr2 = (u8)(addr_bottom[2] >> 32);
		}

		if (para->out_lcestat_buf.dmafd >= 0) {
			addr[0] = para->out_lcestat_buf.phy;
			reg->lce_start_reg->lce_stat_waddr_low.dwval = (u32)addr[0];
			reg->lce_start_reg->lce_stat_waddr_high.dwval = (u8)(addr[0] >> 32);
		}
	} else {
		if (para->in_pic_cur.dmafd >= 0) {
			VEP_ERR("%s start in_pic_cur=%d", __func__, para->in_pic_cur.dmafd);
			addr[0] = para->in_pic_cur.phy;
			addr[1] = para->in_pic_cur.phy + pixel_num;
			/* TODO: /4 is default format is YUV420P, /2 is YUV422P */
			addr[2] = para->in_pic_cur.phy + pixel_num + pixel_num / 2;
			VEP_ERR("fe_tAddr 0x%016llx 0x%016llx 0x%016llx", addr[0], addr[1], addr[2]);
			reg->be_top_reg->be_cur_intAddr[0].dwval = (u32)addr[0];
			reg->be_top_reg->be_cur_intAddr[1].dwval = (u32)addr[1];
			reg->be_top_reg->be_cur_intAddr[2].dwval = (u32)addr[2];
			reg->be_top_reg->be_cur_intAddrExt.bits.addr0 = (u8)(addr[0] >> 32);
			reg->be_top_reg->be_cur_intAddrExt.bits.addr1 = (u8)(addr[1] >> 32);
			reg->be_top_reg->be_cur_intAddrExt.bits.addr2 = (u8)(addr[2] >> 32);

			addr_bottom[0] = addr[0] + para->ystride_fe;
			addr_bottom[1] = addr[1] + para->cstride_fe;
			addr_bottom[2] = addr[2] + para->cstride_fe;
			reg->be_top_reg->be_cur_inbAddr[0].dwval = (u32)addr_bottom[0];
			reg->be_top_reg->be_cur_inbAddr[1].dwval = (u32)addr_bottom[1];
			reg->be_top_reg->be_cur_inbAddr[2].dwval = (u32)addr_bottom[2];
			reg->be_top_reg->be_cur_inbAddrExt.bits.addr0 = (u8)(addr_bottom[0] >> 32);
			reg->be_top_reg->be_cur_inbAddrExt.bits.addr1 = (u8)(addr_bottom[1] >> 32);
			reg->be_top_reg->be_cur_inbAddrExt.bits.addr2 = (u8)(addr_bottom[2] >> 32);
		}

		if (para->out_pic_be.dmafd >= 0) {
			VEP_ERR("%s start out_pic_be=%d phy=0x%016llx stride be is %dx%d",
				__func__, para->out_pic_be.dmafd, para->out_pic_be.phy,
				para->ystride_be, para->cstride_be);
			pixel_be_num = pixel_num;
			if (para->beFormat == VEP_BE_FORMAT_YUV420_NV21_10BIT ||
				para->beFormat == VEP_BE_FORMAT_YUV422_NV61_10BIT ||
				para->beFormat == VEP_BE_FORMAT_AYUV10) {
				pixel_be_num *= 2;
				VEP_ERR("10bit or AYUV format, resize pixel_num=%d to %d",
					pixel_num, pixel_be_num);
			}

			addr[0] = para->out_pic_be.phy;
			addr[1] = para->out_pic_be.phy + pixel_be_num;
			/* addr[2] = para->out_pic_be.phy + pixel_offset; */
			VEP_ERR("%s set end with out_pic_be 222 0x%016llx 0x%016llx",
				__func__, addr[0], addr[1]);
			reg->be_top_reg->be_outAddr[0].dwval = (u32)addr[0];
			reg->be_top_reg->be_outAddr[1].dwval = (u32)addr[1];
			/* reg->be_top_reg->be_outAddr[2].dwval = (u32)addr[2]; */
			reg->be_top_reg->be_outAddrExt.bits.addr0 = (u8)(addr[0] >> 32);
			reg->be_top_reg->be_outAddrExt.bits.addr1 = (u8)(addr[1] >> 32);
			/* reg->be_top_reg->be_outAddrExt.bits.addr2 = (u8)(addr[2] >> 32); */
			VEP_ERR("%s set end with out_pic_be", __func__);
		}

		if (para->in_pic_pre.dmafd >= 0) {
			VEP_ERR("%s start in_pic_pre phy=0x%016llx", __func__, para->in_pic_pre.phy);
			addr[0] = para->in_pic_pre.phy;
			addr[1] = para->in_pic_pre.phy + pixel_num;
			/* TODO: /4 is default format is YUV420P, /2 is YUV422P */
			addr[2] = para->in_pic_pre.phy + pixel_num + pixel_num / 2;
			VEP_ERR("fe_PreAddr 0x%016llx 0x%016llx 0x%016llx", addr[0], addr[1], addr[2]);
			reg->be_top_reg->be_pre_intAddr[0].dwval = (u32)addr[0];
			reg->be_top_reg->be_pre_intAddr[1].dwval = (u32)addr[1];
			reg->be_top_reg->be_pre_intAddr[2].dwval = (u32)addr[2];
			reg->be_top_reg->be_pre_intAddrExt.bits.addr0 = (u8)(addr[0] >> 32);
			reg->be_top_reg->be_pre_intAddrExt.bits.addr1 = (u8)(addr[1] >> 32);
			reg->be_top_reg->be_pre_intAddrExt.bits.addr2 = (u8)(addr[2] >> 32);
			addr_bottom[0] = addr[0] + para->ystride_fe;
			addr_bottom[1] = addr[1] + para->cstride_fe;
			addr_bottom[2] = addr[2] + para->cstride_fe;
			reg->be_top_reg->be_pre_inbAddr[0].dwval = (u32)addr_bottom[0];
			reg->be_top_reg->be_pre_inbAddr[1].dwval = (u32)addr_bottom[1];
			reg->be_top_reg->be_pre_inbAddr[2].dwval = (u32)addr_bottom[2];
			reg->be_top_reg->be_pre_inbAddrExt.bits.addr0 = (u8)(addr_bottom[0] >> 32);
			reg->be_top_reg->be_pre_inbAddrExt.bits.addr1 = (u8)(addr_bottom[1] >> 32);
			reg->be_top_reg->be_pre_inbAddrExt.bits.addr2 = (u8)(addr_bottom[2] >> 32);
		}

		if (para->out_lcestat_buf.dmafd >= 0) {
			addr[0] = para->out_lcestat_buf.phy;
			reg->lce_start_reg->lce_stat_waddr_low.dwval = (u32)addr[0];
			reg->lce_start_reg->lce_stat_waddr_high.dwval = (u8)(addr[0] >> 32);
		}
	}
}

void vep_fe_setenv(struct vep_mem **flag_buf, struct vep_mem **mv_buf)
{
	volatile struct vep_reg *reg = vep_dev_get_reg_base(false);

	VEP_ERR("flag addr= 0x%016llx 0x%016llx", flag_buf[0]->phy, flag_buf[1]->phy);
	reg->fe_top_reg->fe_inFlagAddr.dwval = (u32)(flag_buf[0]->phy);
	reg->fe_top_reg->fe_outFlagAddr.dwval = (u32)(flag_buf[1]->phy);
	reg->fe_top_reg->fe_flagAddrExt.bits.inflagAddr = (u8)((flag_buf[0]->phy) >> 32);
	reg->fe_top_reg->fe_flagAddrExt.bits.outflagAddr = (u8)((flag_buf[1]->phy) >> 32);

	if (mv_buf) {
		VEP_ERR("Mv addr= 0x%016llx 0x%016llx", mv_buf[0]->phy, mv_buf[1]->phy);
		reg->fe_top_reg->fe_inMvAddr.dwval = mv_buf[0]->phy;
		reg->fe_top_reg->fe_outMvAddr.dwval = mv_buf[1]->phy;
		reg->fe_top_reg->fe_MvAddrExt.bits.inMVAddr = (u8)((mv_buf[0]->phy) >> 32);
		reg->fe_top_reg->fe_MvAddrExt.bits.outMVAddr = (u8)((mv_buf[1]->phy) >> 32);
	}
}

void vep_fe_set_statwb(u64 wb_addr)
{
	volatile struct vep_reg *reg = vep_dev_get_reg_base(false);

	reg->fe_top_reg->stat_wb_laddr.dwval = (u32)wb_addr;
	reg->fe_top_reg->stat_wb_haddr.bits.addr = (u8)(wb_addr >> 32);
}

void vep_be_set_statwb(u64 wb_addr)
{
	volatile struct vep_reg *reg = vep_dev_get_reg_base(false);

	reg->be_top_reg->stat_wb_laddr.dwval = (u32)wb_addr;
	reg->be_top_reg->stat_wb_haddr.bits.addr = (u8)(wb_addr >> 32);
}

void vep_be_setenv(struct vep_mem *flag_buf, struct vep_mem *mv_buf,
			struct vep_mem **snrldr_buf, struct vep_mem **snrgrad_buf,
			struct vep_mem *lcemap_buf)
{
	volatile struct vep_reg *reg = vep_dev_get_reg_base(false);

	if (flag_buf) {
		VEP_ERR("flag addr= 0x%016llx ", flag_buf->phy);
		reg->be_top_reg->be_inFlagAddr.dwval = (u32)(flag_buf->phy);
		reg->be_top_reg->be_flagAddrExt.bits.flag_haddr = (u8)((flag_buf->phy) >> 32);
	}

	if (mv_buf) {
		VEP_ERR("Mv addr= 0x%016llx 0x%016llx", mv_buf->phy, mv_buf->phy);
		reg->be_top_reg->be_inMvAddr.dwval = (u32)mv_buf->phy;
		reg->be_top_reg->be_inMVAddrExt.bits.addr0 = (u8)((mv_buf->phy) >> 32);
	}

	if (snrldr_buf) {
		VEP_ERR("snrldr_buf addr= 0x%016llx 0x%016llx",
			snrldr_buf[0]->phy, snrldr_buf[1]->phy);
		reg->snr_reg->inblk16_ldr_lddr.dwval = (u32)(snrldr_buf[0]->phy);
		reg->snr_reg->outblk16_ldr_lddr.dwval = (u32)(snrldr_buf[1]->phy);
		reg->snr_reg->blk16_ldr_hddr.bits.in_hddr = (u8)((snrldr_buf[0]->phy) >> 32);
		reg->snr_reg->blk16_ldr_hddr.bits.out_hddr = (u8)((snrldr_buf[1]->phy) >> 32);
	}

	if (snrgrad_buf) {
		VEP_ERR("snrgrad_buf addr= 0x%016llx 0x%016llx",
			snrgrad_buf[0]->phy, snrgrad_buf[1]->phy);
		reg->snr_reg->inblk4_grad_lddr.dwval = (u32)(snrgrad_buf[0]->phy);
		reg->snr_reg->outblk4_grad_lddr.dwval = (u32)(snrgrad_buf[1]->phy);
		reg->snr_reg->blk4_grad_hddr.bits.in_hddr = (u8)((snrgrad_buf[0]->phy) >> 32);
		reg->snr_reg->blk4_grad_hddr.bits.out_hddr = (u8)((snrgrad_buf[1]->phy) >> 32);
	}

	if (lcemap_buf) {
		VEP_ERR("flag addr= 0x%016llx ", lcemap_buf->phy);
		reg->lce_map_reg->map_low_addr.dwval = (u32)(lcemap_buf->phy);
		reg->lce_map_reg->map_high_addr.bits.LCE_STAT_RADDR_HIGH = (u8)((lcemap_buf->phy) >> 32);
	}
}

void vep_start_process(bool be_en, bool rcq_en, bool start_mode, int src_w, int src_h)
{
	volatile struct vep_reg *reg = vep_dev_get_reg_base(false);
	struct vep_mapped_buf *rcq_memory;
	struct vep_rcq_mem_info rcq_info;
	u64 addr;

	VEP_ERR("%s start", __func__);
	reg->top_reg->mclk_ctrl.bits.mbus_clk_en = 1;
	reg->top_reg->mclk_ctrl.bits.mbus_reset = 1;
	reg->top_reg->fe_clk.bits.fe_clk_en = 1;
	reg->top_reg->fe_clk.bits.fe_reset = 1;
	reg->top_reg->be_clk.bits.be_clk_en = 1;
	reg->top_reg->be_clk.bits.be_reset = 1;
	reg->top_reg->mode_ctrl.dwval = 0x0;
	reg->top_reg->irq_status.dwval = 0x0;

	if (start_mode == VEP_START_MODE_SELFSTART) {
		reg->top_reg->irq_ctrl.bits.be_rcq_accept_irq_en = 1;
		reg->top_reg->irq_ctrl.bits.fe_rcq_accept_irq_en = 1;
		reg->top_reg->mode_ctrl.bits.start_mode = 1;
	} else {
		reg->top_reg->irq_ctrl.bits.be_rcq_accept_irq_en = 0;
		reg->top_reg->irq_ctrl.bits.fe_rcq_accept_irq_en = 0;
		reg->top_reg->mode_ctrl.bits.start_mode = 0;
	}

	if (!be_en) {
		reg->top_reg->irq_ctrl.bits.fe_finish_irq_en = 1;

		if (rcq_en) {
			VEP_ERR("%s start fe dummy rcq", __func__);
			rcq_info.alloc_num = 1;
			rcq_memory = vep_dma_buf_alloc_map(rcq_info.alloc_num * sizeof(*rcq_info.vir_addr));
			rcq_info.phy_addr = rcq_memory->dma_addr;
			rcq_info.vir_addr = (struct vep_rcq_head *)rcq_memory->vir_addr;
			rcq_info.vir_addr->low_addr = 0;
			rcq_info.vir_addr->dw0.bits.high_addr = 0;
			rcq_info.vir_addr->dw0.bits.len = 0;
			rcq_info.vir_addr->dirty.bits.dirty = 0;
			rcq_info.vir_addr->reg_offset = 0;
			VEP_ERR("rcq info");
			VEP_ERR("0x%x", rcq_info.vir_addr->low_addr);
			VEP_ERR("0x%x", rcq_info.vir_addr->dw0.dwval);
			VEP_ERR("0x%x", rcq_info.vir_addr->dirty.dwval);
			VEP_ERR("0x%x", rcq_info.vir_addr->reg_offset);
			reg->top_reg->fe_rtmx_rcq_header_laddr.dwval = (u32)rcq_info.phy_addr;
			reg->top_reg->fe_rtmx_rcq_header_haddr.bits.addr = (u8)(rcq_info.phy_addr >> 32);
			reg->top_reg->fe_rtmx_rcq_header_len.bits.rcq_header_len = rcq_info.alloc_num * 16;
			reg->top_reg->fe_rtmx_rcq.bits.rcq_update = 1;
		} else {
			reg->top_reg->fe_rtmx_rcq.dwval = 0x0;
		}

		if (start_mode == VEP_START_MODE_NORMAL) {
			VEP_ERR("%s start fe", __func__);
			reg->top_reg->start.bits.fe_start = 1;
			VEP_ERR("%s start fe end", __func__);
		}

		if (rcq_en)
			vep_dma_buf_unmap_free(rcq_memory);
	} else {
		reg->top_reg->irq_ctrl.bits.be_finish_irq_en = 1;

		if (rcq_en) {
			VEP_ERR("%s start asu rcq", __func__);
			rcq_info.alloc_num = 1;
			rcq_memory = vep_dma_buf_alloc_map(rcq_info.alloc_num * sizeof(*(rcq_info.vir_addr)));
			rcq_info.phy_addr = rcq_memory->dma_addr;
			rcq_info.vir_addr = (struct vep_rcq_head *)rcq_memory->vir_addr;
			addr = vep_reg_base_rcq.buf.dma_addr;
			VEP_ERR("rcq buf addr 0x%llx", addr);
			rcq_info.vir_addr->low_addr = (u32)addr;
			rcq_info.vir_addr->dw0.bits.high_addr = (u8)(addr >> 32);
			rcq_info.vir_addr->dw0.bits.len = sizeof(struct asu_reg);
			rcq_info.vir_addr->dirty.bits.dirty = 1;
			rcq_info.vir_addr->reg_offset = 0x05400000 + 0x18000;
			VEP_ERR("rcq info");
			VEP_ERR("0x%x", rcq_info.vir_addr->low_addr);
			VEP_ERR("0x%x", rcq_info.vir_addr->dw0.dwval);
			VEP_ERR("0x%x", rcq_info.vir_addr->dirty.dwval);
			VEP_ERR("0x%x", rcq_info.vir_addr->reg_offset);
			reg->top_reg->be_rtmx_rcq_header_laddr.dwval = (u32)rcq_info.phy_addr;
			reg->top_reg->be_rtmx_rcq_header_haddr.bits.addr = (u8)(rcq_info.phy_addr >> 32);
			reg->top_reg->be_rtmx_rcq_header_len.bits.rcq_header_len = rcq_info.alloc_num * 16;
			reg->top_reg->be_rtmx_rcq.bits.rcq_update = 1;
		} else {
			reg->top_reg->be_rtmx_rcq.dwval = 0x0;
		}

		if (start_mode == VEP_START_MODE_NORMAL) {
			volatile unsigned char *asu_reg = (unsigned char *)reg->asu_reg;

			VEP_ERR("vep_start_process start be 0x%x rcq_update=0x%x",
				readl(asu_reg + 0x10), reg->top_reg->be_rtmx_rcq.bits.rcq_update);
			reg->top_reg->start.bits.be_start = 1;
			VEP_ERR("vep_start_process start be end 0x%x rcq_update=0x%x",
				readl(asu_reg + 0x10), reg->top_reg->be_rtmx_rcq.bits.rcq_update);
		}

		if (rcq_en)
			vep_dma_buf_unmap_free(rcq_memory);
	}
}

void vep_dev_debug_reg(void)
{
	VEP_ERR("VEP version is 0x%x and 01000010", vep_reg_base.top_reg->ip_version.dwval);

	VEP_ERR("TNR_STRENGTHS_REG is 0x%x and 02003003 sizeof(%lu)", vep_reg_base.tnr_reg->TNR_STRENGTHS_REG.dwval, sizeof(struct tnr_reg));//not need
	VEP_ERR("TNR_SUM_GAIN_Y_COUNTER_REG is 0x%x and 0000_015C", vep_reg_base.tnr_reg->PIX_V[3].dwval);//echo 0x0540415C 0x15C > write ;cat write

	VEP_ERR("snr_ctl is 0x%x and 0000_1111", vep_reg_base.snr_reg->snr_ctl.dwval);//echo 0x05412000 0x1111 > write;cat write;
	VEP_ERR("snr_skin_slp is 0x%x and 0000_0298", vep_reg_base.snr_reg->skin_slp.dwval);//echo 0x05412298 0x298 > write ;cat write

	VEP_ERR("sharp_ctl is 0x%x and 0000_0011", vep_reg_base.sharp_reg->ctrl.dwval);//echo 0x0541A000  0x11 > write ;cat write
	VEP_ERR("sharp_debug is 0x%x and 0000_0017", vep_reg_base.sharp_reg->skin_strength.dwval);//echo 0x0541A124  0x17 > write ;cat write     A0 ok  D0 ok E0 ok F0 fail
	VEP_ERR("sharp_skin_strength is 0x%x and 0000_2020 sizeof(sharp=%lu) between=%p %p", vep_reg_base.sharp_reg->skin_strength.dwval, sizeof(struct sharp_reg), &vep_reg_base.sharp_reg->skin_strength, &vep_reg_base.sharp_reg->ctrl);//echo 0x0541A124 0x2020 > write ;cat write;

	VEP_ERR("me_ctrl is 0x%x and 0000_0001", vep_reg_base.me_reg->me_ctrl.dwval);//echo 0x05403000 0x01 > write ;cat write;
	VEP_ERR("me_mv_info_para is 0x%x and 0000_0077", vep_reg_base.me_reg->me_mv_info_para.dwval);// echo 0x0540300C  0x77 > write ;cat write

	VEP_ERR("md_confidence_para0 is 0x%x and 4640_2010", vep_reg_base.md_reg->md_confidence_para0.dwval);// echo 0x05402004  0x46402010 > write ;cat write
	VEP_ERR("md_flag_cnt is 0x%x and 0000_0301", vep_reg_base.md_reg->md_confidence_para4.dwval);//echo 0x05402014 0x301 > write ;cat write

	VEP_ERR("lce_filter_sigma is 0x%x and 0000_0057", vep_reg_base.lce_start_reg->lce_filter_sigma.dwval);//echo 0x05407010 0x57  > write ;cat write;
	VEP_ERR("lce_incscc23 is 0x%x and 0000_0033", vep_reg_base.lce_start_reg->incscc23.dwval);//echo 0x0540706C 0x33 > write ;cat write;

	VEP_ERR("gtm_highlight_ratio is 0x%x and 190D_0000", vep_reg_base.gtm_reg->highlight_ratio.dwval);//not need
	VEP_ERR("gtm_clipcurve is 0x%x and 0000_0023", vep_reg_base.gtm_reg->clipcurve[1023].dwval);//echo 0x05447FFC 0x23 > write ;cat write;

	VEP_ERR("ftd_reg_ctrl is 0x%x and 0000_0001", vep_reg_base.ftd_reg->ctrl.dwval);//echo 0x05420000 0x1 > write ;cat write;
	VEP_ERR("ftd_reg_ctrl is 0x%x and 0000_0001", vep_reg_base.ftd_reg->incscc23.dwval);//echo 0x0542004C 0x1 > write ;cat write;
	VEP_ERR("ftd_lut7[511] is 0x%x and 0000_0212", vep_reg_base.ftd_reg->lut7[511].dwval);//echo 0x05426bfc 0x1 > write ;cat write;

	VEP_ERR("ftc_reg_skin_thr is 0x%x and 0000_0088", vep_reg_base.ftc_reg->skin_thr.dwval);// echo 0x05430004 0x88 > write ;cat write;
	VEP_ERR("ftc_reg_lut7[511] is 0x%x and 0000_0121", vep_reg_base.ftc_reg->lut7[511].dwval);// echo 0x05436bfc 0x121 > write ;cat write;

	VEP_ERR("fmd_func_en is 0x%x and 0000_0111", vep_reg_base.fmd_reg->fmd_func_en.dwval);// echo 0x05406000 0x111 > write ;cat write;
	VEP_ERR("fmd_field21_diff is 0x%x and 0000_0001", vep_reg_base.fmd_reg->fmd_glb.dwval);// echo 0x05406028 0x1 > write ;cat write;

	VEP_ERR("dlc_stat_ctrl is 0x%x and 0000_0001", vep_reg_base.dlc_stat_reg->dlc_ctrl.dwval);// echo 0x05405000 0x1 > write ;cat write
	VEP_ERR("dlc_demo_vert is 0x%x and 0000_0245", vep_reg_base.dlc_stat_reg->dlc_demo_vert.dwval);// echo 0x0540500C 0x245 > write ;cat write

	VEP_ERR("dit_blend_para is 0x%x and 3000_8000", vep_reg_base.dit_reg->dit_blend_para.dwval);//not need
	/* VEP_ERR("dit_dit_invofrsb[127] is 0x%x and 0000_0001", vep_reg_base.dit_reg->dit_invofrsb[127]); */

	VEP_ERR("cti_ctrl is 0x%x and 0000_0001", vep_reg_base.cti_reg->cti_ctrl.dwval);// echo 0x05419000 0x1 > write ;cat write
	VEP_ERR("cti_cti_ver_gain_curve_slope is 0x%x and 0000_0011", vep_reg_base.cti_reg->cti_ver_gain_curve_slope.dwval);// echo 0x05419038 0x11 > write ;cat write

	VEP_ERR("asu_reg is 0x%x and 0028_0414", vep_reg_base.asu_reg->dirthr.dwval);// echo 0x05418020 0x280414 > write ;cat write
	VEP_ERR("asu_cvcoeff[31] is 0x%x and 0028_0414", vep_reg_base.asu_reg->cvcoeff[31].dwval);// echo 0x0541867c 0x280414 > write ;cat write
}

u32 check_irq_finish_status(vep_domain_t domain)
{
	volatile struct vep_reg *reg = vep_dev_get_reg_base(false);
	u32 reg_val = readl(&reg->top_reg->irq_status);
	u32 status = reg_val;

	if (domain == DOMAIN_FE)
		reg_val &= VEP_IRQ_STATE_FE_FINISH;
	else
		reg_val &= VEP_IRQ_STATE_BE_FINISH;

	if (domain == DOMAIN_FE) {
		status = status & VEP_IRQ_STATE_FE_MASK;
		writel(status, &reg->top_reg->irq_status);
		/* reg->top_reg->irq_status.bits.fe_finished_irq = 1; */
		/* reg->top_reg->irq_status.bits.fe_rcq_accept_irq = 1; */
	} else {
		status = status & VEP_IRQ_STATE_BE_MASK;
		writel(status, &reg->top_reg->irq_status);
		/* reg->top_reg->irq_status.bits.be_finished_irq = 1; */
		/* reg->top_reg->irq_status.bits.be_rcq_accept_irq = 1; */
	}

	return reg_val;
}

void clear_irq_status(vep_domain_t domain)
{
	volatile struct vep_reg *reg = vep_dev_get_reg_base(false);
	u32 reg_val = readl(&reg->top_reg->irq_status);

	if (domain == DOMAIN_FE) {
		reg_val = reg_val & VEP_IRQ_STATE_FE_MASK;
		writel(reg_val, &reg->top_reg->irq_status);
		/* reg->top_reg->irq_status.bits.fe_finished_irq = 1; */
		/* reg->top_reg->irq_status.bits.fe_rcq_accept_irq = 1; */
	} else {
		reg_val = reg_val & VEP_IRQ_STATE_BE_MASK;
		writel(reg_val, &reg->top_reg->irq_status);
		/* reg->top_reg->irq_status.bits.be_finished_irq = 1; */
		/* reg->top_reg->irq_status.bits.be_rcq_accept_irq = 1; */
	}
}
