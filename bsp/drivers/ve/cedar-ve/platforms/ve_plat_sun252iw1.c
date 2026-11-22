/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner's ALSA SoC Audio driver
 *
 * Copyright (c) 2024, Dby <dby@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 */

#define SUNXI_MODNAME	"VE"
#include <sunxi-log.h>
#include <linux/slab.h>
#include <linux/of_address.h>
#include <linux/debugfs.h>
#include <linux/dma-mapping.h>
#include "cedar_ve.h"
#include <sunxi-sid.h>

static struct ve_dvfs_pair ve_dvfs[] = {
	/* dvfs-index   dvfs_name   dvfs_freq_name   dvfs_volt_name */
	{0x00, "opp-vf0000", "opp-hz-0", "opp-microvolt-0"},
	{0x10, "opp-vf0001", "opp-hz-0", "opp-microvolt-0"},
	{0x20, "opp-vf0002", "opp-hz-0", "opp-microvolt-0"},
	{0x20, "opp-vf0002", "opp-hz-1", "opp-microvolt-1"},
	{0x20, "opp-vf0002", "opp-hz-2", "opp-microvolt-2"},
	{0x20, "opp-vf0002", "opp-hz-3", "opp-microvolt-3"},
	{0x30, "opp-vf0003", "opp-hz-0", "opp-microvolt-0"},
	{0x40, "opp-vf0004", "opp-hz-0", "opp-microvolt-0"},
	{0x40, "opp-vf0004", "opp-hz-1", "opp-microvolt-1"},
	{0x40, "opp-vf0004", "opp-hz-2", "opp-microvolt-2"},
	{0x40, "opp-vf0004", "opp-hz-3", "opp-microvolt-3"},
	{0x40, "opp-vf0004", "opp-hz-mjpeg-0", "opp-microvolt-mjpeg-0"},
	{0x40, "opp-vf0004", "opp-hz-mjpeg-1", "opp-microvolt-mjpeg-2"},
	{0x50, "opp-vf0005", "opp-hz-0", "opp-microvolt-0"},
	{0x50, "opp-vf0005", "opp-hz-1", "opp-microvolt-1"},
	{0x50, "opp-vf0005", "opp-hz-2", "opp-microvolt-2"},
	{0x50, "opp-vf0005", "opp-hz-3", "opp-microvolt-3"},
	{0x50, "opp-vf0005", "opp-hz-mjpeg-0", "opp-microvolt-mjpeg-0"},
	{0x50, "opp-vf0005", "opp-hz-mjpeg-1", "opp-microvolt-mjpeg-2"},
	{0x60, "opp-vf0006", "opp-hz-0", "opp-microvolt-0"},
	{0x70, "opp-vf0007", "opp-hz-0", "opp-microvolt-0"},
	{0x70, "opp-vf0007", "opp-hz-1", "opp-microvolt-1"},
	{0x70, "opp-vf0007", "opp-hz-2", "opp-microvolt-2"},
	{0x70, "opp-vf0007", "opp-hz-3", "opp-microvolt-3"},
};
#define VE_DVFS_DEFAULT_FREQ	(512)
#define VE_DVFS_MJPEG_VOL_THRE	(920)

#define VE_REG_TOP_BASE		0x0800
#define VE_REG_VCUENC_BASE	0x0900
#define VE_REG_ENCPP_BASE	0x0a00
#define VE_REG_ENC_BASE		0x0b00
#define VE_REG_H265_EXT_BASE	0x0c00
#define VE_REG_DECJPEG_BASE	0x0e00

#define VE_REG_TOP_VCU_CFG		(VE_REG_TOP_BASE + 0x5c)

#define VE_REG_DECJPEG_INT_CTRL		(VE_REG_DECJPEG_BASE + 0x14)
#define VE_REG_DECJPEG_INT_STA		(VE_REG_DECJPEG_BASE + 0x1c)

#define VE_REG_ENCPP_INT_CTRL		(VE_REG_ENCPP_BASE + 0x08)
#define VE_REG_ENCPP_INT_STA		(VE_REG_ENCPP_BASE + 0x10)

#define VE_REG_AHB0_SIZE		(VE_REG_ENC_BASE + 0x00)
#define VE_REG_ENC_INT_CTRL		(VE_REG_ENC_BASE + 0x14)
#define VE_REG_ENC_INT_STA		(VE_REG_ENC_BASE + 0x1c)

#define VE_REG_VCUENC_INT_CTRL_20	    (VE_REG_VCUENC_BASE + 0x20)
#define VE_REG_VCUENC_INT_STA0_24	    (VE_REG_VCUENC_BASE + 0x24)
#define VE_REG_VCUENC_INT_STA1_28	    (VE_REG_VCUENC_BASE + 0x28)
#define VE_REG_VCUENC_CSIINT_CTRL_70	    (VE_REG_VCUENC_BASE + 0x70)
#define VE_REG_VCUENC_CSIINT_CHEN_74	    (VE_REG_VCUENC_BASE + 0x74)
#define VE_REG_VCUENC_CSISTA_ERR_WAR_78     (VE_REG_VCUENC_BASE + 0x78)
#define VE_REG_VCUENC_CSISTA_ERR_INT_7C     (VE_REG_VCUENC_BASE + 0x7c)
#define VE_REG_VCUENC_CSISTA_CLOSE_WAR_80   (VE_REG_VCUENC_BASE + 0x80)
#define VE_REG_VCUENC_CSISTA_CLOSE_INT_84   (VE_REG_VCUENC_BASE + 0x84)
#define VE_REG_VCUENC_CSISTA_RESET_INT_88   (VE_REG_VCUENC_BASE + 0x88)
#define VE_REG_VCUENC_CSISTA_OVWR_INT_8C    (VE_REG_VCUENC_BASE + 0x8c)
#define VE_REG_VCUENC_CHANNEL_STATU0_90     (VE_REG_VCUENC_BASE + 0x90)
#define VE_REG_VCUENC_CHANNEL_MODE_94       (VE_REG_VCUENC_BASE + 0x94)
#define VE_REG_VCUENC_CHANNEL_ENABLE_98     (VE_REG_VCUENC_BASE + 0x98)
#define VE_REG_VCUENC_CHANNEL_STATUS1_9C    (VE_REG_VCUENC_BASE + 0x9C)

#define G0_FINISH_INT   0x1
#define G1_FINISH_INT   0x2
#define G2_FINISH_INT   0x4
#define G3_FINISH_INT   0x8
#define G4_FINISH_INT   0x10
#define G5_FINISH_INT   0x20
#define G6_FINISH_INT   0x40
#define G7_FINISH_INT   0x80

#define VE_MARK_ONLINE_CSI_INT_EN         (0x003303FF)
#define VE_MARK_ONLINE_CSI_INT_ERROR_STA  (0x03330033)
#define VE_MARK_ONLINE_CSI_INT_WARING_STA (0x00230033)

/* BK register map */

#define BK_DROP_BASE_ADDR(bk_id)    (0x05830000UL + (unsigned long)(bk_id) * 0x1000UL)
#define BK_DROP_REG_OFFSET          0x00UL
#define BK_DROP_SENSOR_BIT_START(sensor_id) (18 + (sensor_id) * 2)
#define BK_DROP_SENSOR_MASK         0x3U
#define BK_DROP_MAX_BK              4
#define BK_DROP_MAX_SENSOR          4

#define VE_VCU_SRAM_OFFSET             0x0E0 //* R/W
#define VE_VCU_SRAM_DATA               0x0E4 //* R/W
#define VE_VCU_BK_VI_BUF_ADDR(n, f)    (0x100 + n * 0x80 + f * 0x10)
#define VE_VCU_BK_SENSOR_INFO(n, f)    (0x108 + n * 0x80 + f * 0x10)
#define VE_CSIBK_CH_HIST_CNT           8

struct ve_int_stat_reg {
	volatile uint32_t val_status1_28;
	volatile uint32_t val_csista_err_war_78;
	volatile uint32_t val_csista_err_int_7c;
	volatile uint32_t val_csista_close_war_80;
	volatile uint32_t val_csista_close_int_84;
	volatile uint32_t val_csista_reset_int_88;
	volatile uint32_t val_csista_ovwr_int_8c;
	volatile uint32_t val_channel_status0_90;
};

/* IOCTL_GET_CSI_ONLINE_INFO variable */
typedef struct CsiOnlineRelatedInfo {
	/* target */
	unsigned int sensor_id;
	unsigned int bk_id;

	/* info */
	unsigned int csi_frame_start_cnt;
	unsigned int csi_sensor_id;
	unsigned int csi_bk_done;
	unsigned int csi_bk_error;
	unsigned int csi_cur_frame_addr;
	unsigned int csi_last_frame_addr;
} CsiOnlineRelatedInfo;

/* dvfs */
#define VE_DEBUGFS_MAX_CHANNEL	16
#define VE_DEBUGFS_BUF_SIZE	1024

struct ve_channel_proc_manager {
	struct ve_channel_proc_info proc_info;
	int channel_id;
	unsigned int active_flag;
};

struct ve_debugfs_proc_info_manager {
	struct mutex lock_proc;
	/* 0:default, 1:view debugging info after app finish, other:TODO*/
	int flag;
	/*when cat ve_advance, 0: just show advance info, 1: show base and advance info*/
	int advance_flag;
	/* to clear the previous channel proc info*/
	int ref_cnt;
	struct ve_channel_proc_manager ch_proc_mgr[VE_DEBUGFS_MAX_CHANNEL];
	unsigned int cur_adv_idx;
	unsigned int cur_base_idx;
};

struct ve_dbgfs_h {
	struct dentry *dbg_root;
	struct ve_debugfs_proc_info_manager dbg_info;
};

struct ve_reg_region {
	const char *name;
	unsigned int offset;
	unsigned int size;
};

static const struct ve_reg_region ve_regions[] = {
	{"TOP", 0x800, 0x100},	  // 0x800 ~ 0x8FF
	{"VCU", 0x900, 0x100},	  // 0x900 ~ 0x9FF
/*
	{"Encpp", 0xA00, 0x100},  // 0xA00 ~ 0xAFF
	{"enc0", 0xB00, 0x100},	  // 0xB00 ~ 0xBFF
	{"enc1", 0xC00, 0x100},	  // 0xC00 ~ 0xCFF
	{"enc2", 0xF00, 0x100},	  // 0xF00 ~ 0xFFF
	{"dec0", 0xE00, 0x100},	  // 0xE00 ~ 0xEFF
	{"ispbe", 0xF000, 0x400}, // 0xF000 ~ 0xF3FF
*/
};
#define VE_REGION_COUNT ARRAY_SIZE(ve_regions)

struct ve_suspend_context {
	uint32_t *saved_data[VE_REGION_COUNT];
};

static u64 ve_time_get(void)
{
#ifdef TIMESTAMP_USE_BOOTTIME
	return ktime_get_boottime();
#else
	return ktime_get_ns();
#endif
}

/* resource */
int resource_iomap_init(struct device_node *node, struct iomap_para *iomap_addrs)
{
	int ret = 0;
	struct resource res;

	ret = of_address_to_resource(node, 0, &res);
	if (ret) {
		VE_LOGE("parse device node resource failed\n");
		return -1;
	}
	iomap_addrs->ve_reg_start = res.start;

	/* map for macc io space */
	iomap_addrs->regs_ve = of_iomap(node, 0);
	if (!iomap_addrs->regs_ve) {
		VE_LOGW("ve Can't map registers\n");
		return -1;
	}

	/* map for sys_config io space */
	iomap_addrs->regs_sys_cfg = (char *)of_iomap(node, 1);
	if (!iomap_addrs->regs_sys_cfg) {
		VE_LOGW("ve Can't map regs_sys_cfg registers, maybe no use\n");
	}

	/* map for csi dma0&dma1 io space */
	iomap_addrs->regs_csi0 = of_iomap(node, 2);
	if (!iomap_addrs->regs_csi0)
		VE_LOGW("ve Can't map regs_csi0 registers\n");

	iomap_addrs->regs_csi1 = of_iomap(node, 3);
	if (!iomap_addrs->regs_csi1)
		VE_LOGW("ve Can't map regs_csi1 registers\n");

	return 0;
}

void reset_vcu(struct cedar_dev *cedar_devp, unsigned int irq_sta)
{
	volatile char *base_reg = cedar_devp->iomap_addrs.regs_ve;
	volatile char		 *reg_addr_top_44  = base_reg + 0x44;
	volatile unsigned int ori_val_top_44   = 0;
	volatile unsigned int reset_val_top_44 = 0;
	ori_val_top_44 = readl((void *)(reg_addr_top_44));

	VE_LOGI("reset vcu: irq_sta = 0x%x, irq_cnt = %d",
		irq_sta, cedar_devp->irq_cnt);

	//*step1: write 1 to vcu_reset
	reset_val_top_44 = ori_val_top_44 | 1<<4;
	writel(reset_val_top_44, (void *)(reg_addr_top_44));

	//*step2: write 1 to enc_reset
	reset_val_top_44 = ori_val_top_44 | 1<<0;
	writel(reset_val_top_44, (void *)(reg_addr_top_44));

	//*step3: write 0 to enc_reset
	reset_val_top_44 = ori_val_top_44 & (~(1<<0));
	writel(reset_val_top_44, (void *)(reg_addr_top_44));

	//*step4: write 0 to vcu_reset
	reset_val_top_44 = ori_val_top_44 & (~(1<<4));
	writel(reset_val_top_44, (void *)(reg_addr_top_44));

}


static void reset_ve(struct cedar_dev *cedar_devp)
{
	volatile char *base_reg = cedar_devp->iomap_addrs.regs_ve;
	volatile char *reg_addr_top_00  = base_reg + VE_REG_TOP_BASE;
	volatile char *reg_addr_top_04  = base_reg + VE_REG_TOP_BASE + 0x04;
	volatile char *reg_addr_top_5c  = base_reg + VE_REG_TOP_BASE + 0x5c;
	volatile char *reg_addr_top_7c  = base_reg + VE_REG_TOP_BASE + 0x7c;
	volatile char *reg_addr_enc0_00 = base_reg + VE_REG_ENC_BASE + 0x00;
	volatile char *reg_addr_vcu_0c  = base_reg + VE_REG_VCUENC_BASE + 0x0c;
	volatile char *reg_addr_vcu_28  = base_reg + VE_REG_VCUENC_BASE + 0x28;
	volatile char *reg_addr_vcu_98  = base_reg + VE_REG_VCUENC_BASE + 0x98;

	volatile unsigned int reg_value_top_00_mode     = 0;
	volatile unsigned int reg_value_top_04_reset    = 0;
	volatile unsigned int reg_value_top_5c_vcuCtl   = 0;
	volatile unsigned int reg_value_top_7c_func     = 0;
	volatile unsigned int reg_value_vcu_0c_mode     = 0;

	volatile unsigned int reg_value_enc0_00_size	= 0;
	volatile unsigned int reg_value_vcu_28_statu1   = 0;
	volatile unsigned int reg_value_vcu_98_chEn   	= 0;

	u64 curTime = ve_time_get();
	VE_LOGW("irq_cnt[%d], time[%lld ns]", cedar_devp->irq_cnt, curTime);

	/* step1: write 1 to vcu_ctrl_reset, vcu_0x0c, bit4 */
	reg_value_vcu_0c_mode = readl((void *)(reg_addr_vcu_0c));
	reg_value_vcu_0c_mode |= 1<<4;
	writel(reg_value_vcu_0c_mode, (void *)(reg_addr_vcu_0c));

	/* disable vcu,encpp,encoder,ispbe before reset-ve-top,
	 * to avoid appear-ve-ahb-timeout when read/write vcu reg during set reset-ve-top to 1 and to 0*/
	reg_value_top_00_mode  = readl((void *)(reg_addr_top_00));
	reg_value_top_00_mode &= (~(1<<5)); /* setup bit5 to 0*/
	reg_value_top_00_mode &= (~(1<<6));
	reg_value_top_00_mode &= (~(1<<7));
	writel(reg_value_top_00_mode, (void *)(reg_addr_top_00));
	/* disable vcu */
	reg_value_top_5c_vcuCtl  = readl((void *)(reg_addr_top_5c));
	reg_value_top_5c_vcuCtl &= (~(1<<0)); /* setup bit0 to 0*/
	writel(reg_value_top_5c_vcuCtl, (void *)(reg_addr_top_5c));
	/* disable ispbe */
	reg_value_top_7c_func  = readl((void *)(reg_addr_top_7c));
	reg_value_top_7c_func &= (~(1<<1)); /* setup bit1 to 0*/
	writel(reg_value_top_7c_func, (void *)(reg_addr_top_7c));

	/* step2: write 1 to ve_reset, top_0x00, bit0 */
	reg_value_top_04_reset = readl((void *)(reg_addr_top_04));
	reg_value_top_04_reset |= 1<<0;
	writel(reg_value_top_04_reset, (void *)(reg_addr_top_04));

	/* step3: write 0 to ve_reset, top_0x00, bit0 */
	reg_value_top_04_reset &= (~(1<<0));
	writel(reg_value_top_04_reset, (void *)(reg_addr_top_04));

	reg_value_enc0_00_size  = readl((void *)(reg_addr_enc0_00));
	reg_value_vcu_28_statu1 = readl((void *)(reg_addr_vcu_28));
	reg_value_vcu_98_chEn	= readl((void *)(reg_addr_vcu_98));

	/* check if reset success */
	if (reg_value_enc0_00_size != 0 || reg_value_vcu_28_statu1 != 0 || reg_value_vcu_98_chEn != 0) {
		VE_LOGE("[%d]maybe reset failed: picSize00 = 0x%x, stat28 = 0x%x, chEn98 = 0x%x",
				cedar_devp->irq_cnt, reg_value_enc0_00_size, reg_value_vcu_28_statu1,
				reg_value_vcu_98_chEn);
	}

}

static uint32_t veVcuReadSramReg(unsigned long regBase, uint32_t reg)
{
	*(volatile uint32_t *)(regBase + VE_VCU_SRAM_OFFSET) = reg;
	uint32_t readVaule = *(volatile uint32_t *)(regBase + VE_VCU_SRAM_DATA);

	return readVaule;
}

static int veVcuGetCsiOnlineInfo(struct cedar_dev *cedar_devp, struct ve_vcu_debug_info *debug_info)
{
	volatile char *base_reg = cedar_devp->iomap_addrs.regs_ve;
	volatile char *vcu_base_reg = base_reg + VE_REG_VCUENC_BASE;

	int i = 0;
	int bk_id = 0;
	for (i = VE_CSIBK_CH_HIST_CNT - 1; i >= 0; --i) {
		debug_info->bk0_addr[i]       = veVcuReadSramReg((unsigned long)vcu_base_reg, VE_VCU_BK_VI_BUF_ADDR(bk_id, i));
		debug_info->bk0_sensor_info[i] = veVcuReadSramReg((unsigned long)vcu_base_reg, VE_VCU_BK_SENSOR_INFO(bk_id, i));
#if 0
		if (cedar_devp->irq_cnt == 100) {
		VE_LOGW("bk0Addr[%d] = 0x%x, bk0SensorInfo[%d] = 0x%x", i, debug_info->bk0_addr[i], debug_info->bk0_sensor_info[i]);
		}
#endif
	}

	bk_id = 1;
	for (i = VE_CSIBK_CH_HIST_CNT - 1; i >= 0; --i) {
		debug_info->bk1_addr[i]       = veVcuReadSramReg((unsigned long)vcu_base_reg, VE_VCU_BK_VI_BUF_ADDR(bk_id, i));
		debug_info->bk1_sensor_info[i] = veVcuReadSramReg((unsigned long)vcu_base_reg, VE_VCU_BK_SENSOR_INFO(bk_id, i));
#if 0
		if (cedar_devp->irq_cnt == 100) {
		VE_LOGW("bk1Addr[%d] = 0x%x, bk1SensorInfo[%d] = 0x%x", i, int_info->bk1Addr[i], i, int_info->bk1Addr[i]);
		}
#endif
	}

	return 0;
}

static void ve_save_vcu_debug_info(struct cedar_dev *cedar_devp, struct ve_int_stat_reg *int_stat_reg)
{
	int i = 0;
	int index = 0;
	volatile char *base_reg     = cedar_devp->iomap_addrs.regs_ve;
	volatile char *vcu_base_reg = base_reg + VE_REG_VCUENC_BASE;

	struct ve_vcu_debug_info *debug_info = &cedar_devp->vcu_debug_info;

	if (debug_info->valid == 1) {
		VE_LOGW("debug info is not empty when save it, irq_cnt[%d], cur_irq_cnt[%d]",
			debug_info->irq_cnt, cedar_devp->irq_cnt);
		return ;
	}

	memset(debug_info, 0, sizeof(struct ve_vcu_debug_info));

	debug_info->now_time = ve_time_get();
	debug_info->irq_cnt  = cedar_devp->irq_cnt;

	for (i = 0; i < VE_VCU_DEBUG_INFO_REG_NUM; i++) {
		debug_info->regs_vcu[i] = readl((void *)(vcu_base_reg + i*4));
	}

	debug_info->regs_vcu[0x28/4]  = int_stat_reg->val_status1_28;
	debug_info->regs_vcu[0x78/4]  = int_stat_reg->val_csista_err_war_78;
	debug_info->regs_vcu[0x7c/4]  = int_stat_reg->val_csista_err_int_7c;
	debug_info->regs_vcu[0x80/4]  = int_stat_reg->val_csista_close_war_80;
	debug_info->regs_vcu[0x84/4]  = int_stat_reg->val_csista_close_int_84;
	debug_info->regs_vcu[0x88/4]  = int_stat_reg->val_csista_reset_int_88;
	debug_info->regs_vcu[0x8c/4]  = int_stat_reg->val_csista_ovwr_int_8c;
	debug_info->regs_vcu[0x90/4]  = int_stat_reg->val_channel_status0_90;

	debug_info->reg_ahb0_stat_1c   = readl((void *)(base_reg + VE_REG_ENC_INT_CTRL));
	debug_info->reg_top_vcu_cfg_5c = readl((void *)(base_reg + VE_REG_TOP_VCU_CFG));

	/*maybe cause read/write vcu-sram error, so just use for debug*/
	// veVcuGetCsiOnlineInfo(cedar_devp, debug_info);

	debug_info->valid = 1;

}

/* irq */
static void ve_interupt_vcu_enc(struct cedar_dev *cedar_devp)
{
	unsigned long flags;
	int i = 0;
	int finish_cnt = 0;
	wait_queue_head_t *wait_ve = &cedar_devp->wait_ve;
	struct ve_int_sta *int_sta = &cedar_devp->int_sta;
	struct ve_int_info *int_info = NULL;
	uint32_t            int_info_reserved = 0;
	volatile char *base_reg = cedar_devp->iomap_addrs.regs_ve;
	unsigned idx = 0;
	volatile uint32_t val_ahb0_14;
	volatile uint32_t val_ahb0_1c;
	volatile uint32_t val_ahb0_00;
	volatile char *ahb0_00_reg = cedar_devp->iomap_addrs.regs_ve + VE_REG_AHB0_SIZE;
	volatile char *ahb0_14_reg = cedar_devp->iomap_addrs.regs_ve + VE_REG_ENC_INT_CTRL;
	volatile char *ahb0_1c_reg = cedar_devp->iomap_addrs.regs_ve + VE_REG_ENC_INT_STA;

	volatile char *reg_irq_20     = base_reg + VE_REG_VCUENC_INT_CTRL_20;
	volatile char *reg_status0_24 = base_reg + VE_REG_VCUENC_INT_STA0_24;
	volatile char *reg_status1_28 = base_reg + VE_REG_VCUENC_INT_STA1_28;
	volatile char *reg_csiint_ctrl_70       = base_reg + VE_REG_VCUENC_CSIINT_CTRL_70;
	volatile char *reg_csiint_chen_74       = base_reg + VE_REG_VCUENC_CSIINT_CHEN_74;
	volatile char *reg_csista_err_war_78    = base_reg + VE_REG_VCUENC_CSISTA_ERR_WAR_78;
	volatile char *reg_csista_err_int_7c    = base_reg + VE_REG_VCUENC_CSISTA_ERR_INT_7C;
	volatile char *reg_csista_close_war_80  = base_reg + VE_REG_VCUENC_CSISTA_CLOSE_WAR_80;
	volatile char *reg_csista_close_int_84  = base_reg + VE_REG_VCUENC_CSISTA_CLOSE_INT_84;
	volatile char *reg_csista_reset_int_88  = base_reg + VE_REG_VCUENC_CSISTA_RESET_INT_88;
	volatile char *reg_csista_ovwr_int_8c   = base_reg + VE_REG_VCUENC_CSISTA_OVWR_INT_8C;
	volatile char *reg_channel_statu0_90    = base_reg + VE_REG_VCUENC_CHANNEL_STATU0_90;
	volatile char *reg_channel_mode_94      = base_reg + VE_REG_VCUENC_CHANNEL_MODE_94;
	volatile char *reg_channel_enable_98    = base_reg + VE_REG_VCUENC_CHANNEL_ENABLE_98;
	volatile char *reg_channel_statu1_9c    = base_reg + VE_REG_VCUENC_CHANNEL_STATUS1_9C;

	volatile uint32_t val_top_vcu_cof_5c;
	volatile uint32_t val_irq_20;
	volatile uint32_t val_status0_24;

	volatile uint32_t val_csiint_ctrl_70;
	volatile uint32_t val_csiint_chen_74;

	volatile uint32_t val_channel_finish_int_flag;
	volatile uint32_t val_channel_mode_94;
	volatile uint32_t val_channel_enable_98;
	volatile uint32_t val_channel_status1_9c;

	struct ve_int_stat_reg val_int_stat;
	memset(&val_int_stat, 0, sizeof(struct ve_int_stat_reg));
	// volatile char *csi0_base_reg = cedar_devp->iomap_addrs.regs_csi0;

	unsigned int is_err = 0;
	uint32_t cur_group_num = 0, err_group_val = 0;
	uint8_t finish_group_val = 0;

	val_top_vcu_cof_5c = readl(base_reg + VE_REG_TOP_VCU_CFG);

	/* clear the vcu interrupt */
	val_irq_20     = readl((void *)reg_irq_20);
	val_status0_24 = readl((void *)reg_status0_24);
	val_int_stat.val_status1_28 = readl((void *)reg_status1_28);

	val_ahb0_00 = readl((void *)ahb0_00_reg);
	val_ahb0_14 = readl((void *)ahb0_14_reg);
	val_ahb0_1c = readl((void *)ahb0_1c_reg);
	/* clear the vcu interrupt online mode */
	val_csiint_ctrl_70       = readl((void *)reg_csiint_ctrl_70);
	val_csiint_chen_74       = readl((void *)reg_csiint_chen_74);
	val_int_stat.val_csista_err_war_78    = readl((void *)reg_csista_err_war_78);
	val_int_stat.val_csista_err_int_7c    = readl((void *)reg_csista_err_int_7c);
	val_int_stat.val_csista_close_war_80  = readl((void *)reg_csista_close_war_80);
	val_int_stat.val_csista_close_int_84  = readl((void *)reg_csista_close_int_84);
	val_int_stat.val_csista_reset_int_88  = readl((void *)reg_csista_reset_int_88) & 0x10f0f;
	val_int_stat.val_csista_ovwr_int_8c   = readl((void *)reg_csista_ovwr_int_8c);

	val_int_stat.val_channel_status0_90   = readl((void *)reg_channel_statu0_90);
	val_channel_mode_94      = readl((void *)reg_channel_mode_94);
	val_channel_enable_98    = readl((void *)reg_channel_enable_98);
	val_channel_status1_9c   = readl((void *)reg_channel_statu1_9c);

	val_channel_finish_int_flag = val_int_stat.val_channel_status0_90 & 0xff0000;

	/* clear flag: interrupt_flag,timeout_flag,error_flag and so on */
	writel(val_int_stat.val_status1_28 & 0x5f, (void *)reg_status1_28);
	if (val_int_stat.val_status1_28 & 0x4E) {
		is_err = 1;
		VE_LOGD("[%d]vcu_err_int: AHB_ADDR_ERROR[%d], TRIGGER_FAILE[%d], ERROR_FLAG[%d], TIMEOUT[%d], INTERRUPT_FLAG[%d]",
			cedar_devp->irq_cnt, val_int_stat.val_status1_28 & 0x40, val_int_stat.val_status1_28 & 0x8,
			val_int_stat.val_status1_28 & 0x4, val_int_stat.val_status1_28 & 0x2, val_int_stat.val_status1_28 & 0x1);
		VE_LOGD("[%d]enc_err_int: OVERTIME_INT[%d], MBOVERTIME_INT[%d], BS_STALL_INT[%d]",
			cedar_devp->irq_cnt, val_ahb0_1c & 0X8, val_ahb0_1c & 0X4, val_ahb0_1c & 0X2);
	}

	/* clear finish interrupt */
	writel(val_channel_finish_int_flag, (void *)reg_channel_statu0_90);

	if (val_csiint_chen_74) {
		/*disable interrupt*/
		// writel(0, (void *)reg_csiint_chen_74);	//dbytest mode 3 don`t close int, maybe other group is run.

		if (val_int_stat.val_csista_err_war_78)
			int_info_reserved |= VE_INT_INFO_RESERVED_ONLINE_CSI_ERR_WAR;
		if (val_int_stat.val_csista_err_int_7c)
			int_info_reserved |= VE_INT_INFO_RESERVED_ONLINE_CSI_ERR_INT;
		if (val_int_stat.val_csista_close_war_80)
			int_info_reserved |= VE_INT_INFO_RESERVED_ONLINE_CSI_CLOSE_WAR;
		if (val_int_stat.val_csista_close_int_84)
			int_info_reserved |= VE_INT_INFO_RESERVED_ONLINE_CSI_CLOSE_INT;
		if (val_int_stat.val_csista_reset_int_88)
			int_info_reserved |= VE_INT_INFO_RESERVED_ONLINE_CSI_RESET_INT;
		if (val_int_stat.val_csista_ovwr_int_8c) {
			int_info_reserved |= VE_INT_INFO_RESERVED_ONLINE_OVERWRITE;
			int_info_reserved |= (val_int_stat.val_csista_ovwr_int_8c << 8);
		}

		/*clear error and waring interrupt */
		if (val_int_stat.val_csista_err_war_78   || val_int_stat.val_csista_err_int_7c
		 || val_int_stat.val_csista_close_war_80 || val_int_stat.val_csista_close_int_84
		 || val_int_stat.val_csista_reset_int_88 || val_int_stat.val_csista_ovwr_int_8c) {
			writel(val_int_stat.val_csista_err_war_78,   (void *)reg_csista_err_war_78);
			writel(val_int_stat.val_csista_err_int_7c,   (void *)reg_csista_err_int_7c);
			writel(val_int_stat.val_csista_close_war_80, (void *)reg_csista_close_war_80);
			writel(val_int_stat.val_csista_close_int_84, (void *)reg_csista_close_int_84);
			writel(val_int_stat.val_csista_reset_int_88, (void *)reg_csista_reset_int_88);
			writel(val_int_stat.val_csista_ovwr_int_8c,  (void *)reg_csista_ovwr_int_8c);
			is_err = 1;
		}
	}


	finish_group_val = (uint8_t)(val_channel_finish_int_flag >> 16) & 0xff;
	spin_lock_irqsave(&cedar_devp->lock, flags);
	if (finish_group_val) {
		for (i = 0; i < 8; i++) {
			if (finish_group_val & (1 << i)) {
				finish_cnt++;
				int_info = &int_sta->info[i];
				int_info->vcu_sta0 = val_status0_24;
				int_info->vcu_sta1 = val_int_stat.val_status1_28;
				int_info->pending = 1;
				int_info->group_num = idx = i;
				int_info->reserved = int_info_reserved;
			}
		}
	}
	if (finish_cnt) {
		cedar_devp->vcuenc_irq_flag += finish_cnt;
		cedar_devp->irq_cnt += finish_cnt;//mutil group occur as multi irq
		VE_LOGD("[%d]finish_cnt = %d vcu_90: 0x%x", cedar_devp->irq_cnt, finish_cnt, val_int_stat.val_channel_status0_90);
	} else {
		cedar_devp->vcuenc_irq_flag++;
		cedar_devp->irq_cnt++;
	}
	int_sta->info[idx].irq_cnt = cedar_devp->irq_cnt;//note is normal irq_cnt
	if (finish_group_val == 0) {
		is_err = 1;
		VE_LOGD("cnt %d no group finish, finish_group_val is: 0x%x, 0x90: 0x%x\n", cedar_devp->irq_cnt, finish_group_val, val_int_stat.val_channel_status0_90);
	}
	if (is_err) {
		for (i = 0; i < MAX_GROUP_NUM; i++) {
			int_info = &int_sta->err_info[i];
			if (int_info->b_err == 0) {
				memset(int_info, 0, sizeof(struct ve_int_info));
				int_info->ahb0_00_size = val_ahb0_00;
				int_info->ahb0_1c_ve_sta = val_ahb0_1c;
				int_info->vcu_sta0 = val_status0_24;
				int_info->vcu_sta1 = val_int_stat.val_status1_28;
				int_info->irq_cnt = cedar_devp->irq_cnt;
				int_info->b_err = 1;
				int_info->reserved = int_info_reserved;
				idx = i;
				ve_save_vcu_debug_info(cedar_devp, &val_int_stat);
				break;
			}
		}
		if (i >= MAX_GROUP_NUM)
			VE_LOGW("no info to save err, please check.");
	}

	// writel(0, (void *)reg_irq_20);	// mode 3 don`t close int, maybe other group is run.
	if (is_err) {
		err_group_val = val_int_stat.val_csista_err_war_78 | val_int_stat.val_csista_err_int_7c
			      | val_int_stat.val_csista_close_war_80 | val_int_stat.val_csista_close_int_84
			      | val_int_stat.val_csista_ovwr_int_8c;
		if (err_group_val & 0xf) {
			cur_group_num = 0;
		} else if (err_group_val & 0xf0) {
			cur_group_num = 1;
		} else if (err_group_val & 0xf00) {
			cur_group_num = 2;
		} else if (err_group_val & 0xf000) {
			cur_group_num = 3;
		} else if (err_group_val & 0xf0000) {
			cur_group_num = 4;
		} else if (err_group_val & 0xf00000) {
			cur_group_num = 5;
		} else if (err_group_val & 0xf000000) {
			cur_group_num = 6;
		} else if (err_group_val & 0xf0000000) {
			cur_group_num = 7;
		} else {
			VE_LOGD("can not identify which err group it was err_group_val 0x%x, maybe is encoder err\n", err_group_val);
		}
		int_sta->err_info[idx].group_num = cur_group_num;//note is err irq_cnt
		if (val_int_stat.val_csista_ovwr_int_8c) {
			VE_LOGD("[%d]online overwrite: 0x8c = 0x%x",
				cedar_devp->irq_cnt, val_int_stat.val_csista_ovwr_int_8c);
		}
		VE_LOGD("ahb0: 0x00 0x%x val_ahb0_14 0x%x  val_ahb0_1c 0x%x", val_ahb0_00, val_ahb0_14, val_ahb0_1c);

		VE_LOGD("[%d]top_5c: 0x%x, irq_20: 0x%x, sta0_24: 0x%x, sta1_28: 0x%x", cedar_devp->irq_cnt,
			val_top_vcu_cof_5c, val_irq_20, val_status0_24, val_int_stat.val_status1_28);
		VE_LOGD("[%d]chSta0_90: 0x%x, chMode_94: 0x%x, chEn_98: 0x%x, chSta1_9c: 0x%x", cedar_devp->irq_cnt,
			val_int_stat.val_channel_status0_90, val_channel_mode_94,
			val_channel_enable_98, val_channel_status1_9c);
		VE_LOGD("[%d]csi: 0x70: 0x%x, 0x74: 0x%x, 0x78: 0x%x, 0x7c: 0x%x", cedar_devp->irq_cnt,
			val_csiint_ctrl_70, val_csiint_chen_74,
			val_int_stat.val_csista_err_war_78, val_int_stat.val_csista_err_int_7c);
		VE_LOGD("[%d]csi: 0x80: 0x%x, 0x84: 0x%x, 0x88: 0x%x, 0x8c: 0x%x", cedar_devp->irq_cnt,
			val_int_stat.val_csista_close_war_80, val_int_stat.val_csista_close_int_84,
			val_int_stat.val_csista_reset_int_88, val_int_stat.val_csista_ovwr_int_8c);
	} else {
		VE_LOGD("[%d]top_5c: 0x%x, irq_20: 0x%x, sta0_24: 0x%x, sta1_28: 0x%x", cedar_devp->irq_cnt,
			val_top_vcu_cof_5c, val_irq_20, val_status0_24, val_int_stat.val_status1_28);
		VE_LOGD("[%d]chSta0_90: 0x%x, chMode_94: 0x%x, chEn_98: 0x%x, chSta1_9c: 0x%x", cedar_devp->irq_cnt,
			val_int_stat.val_channel_status0_90, val_channel_mode_94,
			val_channel_enable_98, val_channel_status1_9c);
		VE_LOGD("[%d]csi: 0x70: 0x%x, 0x74: 0x%x, 0x78: 0x%x, 0x7c: 0x%x", cedar_devp->irq_cnt,
			val_csiint_ctrl_70, val_csiint_chen_74,
			val_int_stat.val_csista_err_war_78, val_int_stat.val_csista_err_int_7c);
		VE_LOGD("[%d]csi: 0x80: 0x%x, 0x84: 0x%x, 0x88: 0x%x, 0x8c: 0x%x", cedar_devp->irq_cnt,
			val_int_stat.val_csista_close_war_80, val_int_stat.val_csista_close_int_84,
			val_int_stat.val_csista_reset_int_88, val_int_stat.val_csista_ovwr_int_8c);
	}

	if (is_err == 1)
		reset_ve(cedar_devp);

	spin_unlock_irqrestore(&cedar_devp->lock, flags);

	wake_up(wait_ve);
}

void ve_irq_work(struct cedar_dev *cedar_devp)
{
	wait_queue_head_t *wait_ve = &cedar_devp->wait_ve;
	volatile char *base_reg = cedar_devp->iomap_addrs.regs_ve;

	volatile unsigned int irq_en;
	volatile unsigned int irq_sta;
	// volatile unsigned int csi_irq_en;
	// volatile unsigned int csi_irq_sta_err;
	// volatile unsigned int csi_irq_sta_warn;
	// volatile unsigned int reg_val;
	// int  vcu_enable = 0;
	volatile unsigned int modual_sel;

	if (cedar_devp->ve_mode == VE_MODE_VCUENC) {
		ve_interupt_vcu_enc(cedar_devp);
		return;
	}

	/* encodec */
	modual_sel = readl(base_reg + VE_REG_TOP_BASE);
	VE_LOGD("[dbytest]modual sel 0x%x\n", modual_sel);
	if (modual_sel & (1 << 7)) {
		/* enc h264/h265/jpeg */
		irq_en = readl((void *)(base_reg + VE_REG_ENC_INT_CTRL)) & (0x77);
		irq_sta = readl((void *)(base_reg + VE_REG_ENC_INT_STA)) & (0xc001f);
		if (irq_en && irq_sta) {
			writel(irq_en & (~0x77), (void *)base_reg + VE_REG_ENC_INT_CTRL);
			cedar_devp->en_irq_value = 1;
			cedar_devp->en_irq_flag = 1;
			wake_up(wait_ve);
		}
	} else if (modual_sel & (1 << 6)) {
		/* isp */
		irq_en = readl((void *)(base_reg + VE_REG_ENCPP_INT_CTRL)) & (0x1);
		irq_sta = readl((void *)(base_reg + VE_REG_ENCPP_INT_STA)) & (0x1);
		if (irq_en && irq_sta) {
			writel(irq_en & (~0x1), (void *)base_reg + VE_REG_ENCPP_INT_CTRL);
			cedar_devp->en_irq_value = 1;
			cedar_devp->en_irq_flag = 1;
			wake_up(wait_ve);
		}
	} else if (modual_sel & (1 << 5)) {
		/* dec jpeg */
		irq_en = readl((void *)(base_reg + VE_REG_DECJPEG_INT_CTRL)) & (0x38);
		irq_sta = readl((void *)(base_reg + VE_REG_DECJPEG_INT_STA)) & (0x7);
		if (irq_en && irq_sta) {
			writel(irq_en & (~0x38), (void *)base_reg + VE_REG_DECJPEG_INT_CTRL);
			cedar_devp->jpeg_irq_value = 1;
			cedar_devp->jpeg_irq_flag = 1;
			wake_up(wait_ve);
		}
	}
}

/* dvfs */
int ve_dvfs_get_attr(struct cedar_dev *cedar_devp)
{
	struct ve_dvfs_attr *attr = &cedar_devp->dvfs_attr;
	struct device_node *node = cedar_devp->plat_dev->of_node, *opp_table_node, *opp_node;
	unsigned int i, j;
	long long opp_hz;
	u32 dvfs = 0;
	unsigned int dvfs_arry_size = 0, opp_volt = 0;
	const char *dvfs_name = NULL;

	/* enable VF */
	opp_table_node = of_parse_phandle(node, "operating-points-v2", 0);
	if (!opp_table_node) {
		VE_LOGE("no or unsupport operating-points-v2 node\n");
		return -ENODEV;
	}

	if (sunxi_get_soc_dvfs(&dvfs)) {
		VE_LOGE("failed to get soc dvfs, use default vf table\n");
		attr->default_freq = 0;
		return -EINVAL;
	}
	VE_LOGV("dvfs %d", dvfs);
	dvfs_arry_size = sizeof(ve_dvfs) / sizeof(struct ve_dvfs_pair);
	for (i = 0; i < dvfs_arry_size; ++i) {
		if (ve_dvfs[i].dvfs_index == dvfs) {
			attr->dvfs_array_num += 1;
			dvfs_name = ve_dvfs[i].dvfs_name;
		}
	}
	if (attr->dvfs_array_num == 0) {
		VE_LOGE("not match VF index\n");
		return -1;
	}
	opp_node = of_find_node_by_name(opp_table_node, dvfs_name);
	if (!opp_node) {
		VE_LOGE("Failed to get %s node\n", ve_dvfs[i].dvfs_name);
		of_node_put(opp_table_node);
		return -ENODEV;
	}
	VE_LOGV("dvfs_name %s dvfs_array_num %d", dvfs_name, attr->dvfs_array_num);
	attr->dvfs_array = kcalloc(attr->dvfs_array_num,
				   sizeof(struct ve_dvfs_info), GFP_KERNEL);
	attr->default_freq = 0;
	for (i = 0, j = 0; i < dvfs_arry_size && j < attr->dvfs_array_num; ++i) {
		if (strcmp(dvfs_name, ve_dvfs[i].dvfs_name)) {
			continue;
		}
		attr->dvfs_array[j].dvfs_index = ve_dvfs[i].dvfs_index;
		of_property_read_u64(opp_node, ve_dvfs[i].dvfs_freq_name, &opp_hz);
		attr->dvfs_array[j].ve_freq = (unsigned int)opp_hz / 1000000;
		of_property_read_u32(opp_node, ve_dvfs[i].dvfs_volt_name, &opp_volt);
		attr->dvfs_array[j].voltage = (unsigned int)opp_volt / 1000;
		if (cedar_devp->voltage && attr->dvfs_array[j].voltage == cedar_devp->voltage) {
			attr->default_freq = attr->dvfs_array[j].ve_freq;
		}

		if (strcmp(ve_dvfs[i].dvfs_freq_name, "opp-hz-mjpeg-0") == 0
			&& cedar_devp->voltage == VE_DVFS_MJPEG_VOL_THRE) {
				cedar_devp->mjpeg_freq = (unsigned int)opp_hz / 1000000;
				VE_LOGV("min mjpeg freq");
		} else if (strcmp(ve_dvfs[i].dvfs_freq_name, "opp-hz-mjpeg-1") == 0
			&& cedar_devp->voltage > VE_DVFS_MJPEG_VOL_THRE) {
				cedar_devp->mjpeg_freq = (unsigned int)opp_hz / 1000000;
				VE_LOGV("big mjpeg freq");
		}
		j += 1;
	}
	VE_LOGV("cedar_devp->mjpeg_freq %d", cedar_devp->mjpeg_freq);
	if (!attr->default_freq) {
		attr->default_freq = VE_DVFS_DEFAULT_FREQ;
		VE_LOGW("get vf table failed, default %uMHz\n", attr->default_freq);
	}
	VE_LOGV("voltage %d ve_freq_default %d", cedar_devp->voltage, attr->default_freq);
	/* disable DF */
	cedar_devp->case_load_channels = 0;
	cedar_devp->load_infos = NULL;
	cedar_devp->performat_max_freq = 0;
	cedar_devp->performat_num = 0;
	cedar_devp->performat_infos = NULL;
	return 0;
}

/* debug */
static int ve_debugfs_open(struct inode *inode, struct file *file)
{
	struct ve_dbgfs_h *dbgfs_h = (struct ve_dbgfs_h *)(inode->i_private);
	file->private_data = &dbgfs_h->dbg_info;
	return 0;
}

static ssize_t ve_debugfs_read(struct file *file, char __user *user_buf,
			       size_t nbytes, loff_t *ppos)
{
	struct ve_debugfs_proc_info_manager *dbg_info = file->private_data;
	int i = 0;
	int read_size = 0;
	unsigned char *src_data = NULL;
	unsigned int src_size = 0;
	unsigned int had_proc_data = 0;
	unsigned int cur_idx = dbg_info->cur_base_idx;
	char tips_str[] = "cat again to show the other channels!\n\n";

	VE_LOGD("***** nbytes = %zd, ppos = %lld\n", nbytes, *ppos);

	if ((*ppos) > 0) {
		VE_LOGD("**had read once, ppos = %lld\n", *ppos);
		return 0;
	}

	mutex_lock(&dbg_info->lock_proc);
	for (i = cur_idx; i < VE_DEBUGFS_MAX_CHANNEL; i++) {
		if (dbg_info->ch_proc_mgr[i].proc_info.base_info_data) {
			src_data = dbg_info->ch_proc_mgr[i].proc_info.base_info_data;
			src_size = dbg_info->ch_proc_mgr[i].proc_info.base_info_size;
			if ((read_size + src_size) > nbytes) {
				/* had no enought buffer to read proc_info data*/
				dbg_info->cur_base_idx = i;
				if (read_size + sizeof(tips_str) < nbytes) {
					*ppos = 0;
					read_size += simple_read_from_buffer(user_buf + read_size, nbytes, ppos, tips_str, sizeof(tips_str));
				}
				VE_LOGW("no enought buffer to show more, please cat again to show the other, max_size = %d, cur_total_size = %d",
						(int)nbytes, (int)(read_size + src_size));
				break;
			}

			*ppos = 0;
			read_size += simple_read_from_buffer(user_buf + read_size, nbytes, ppos,
							     src_data, src_size);
			had_proc_data = 1;
		}
	}

	if (i >= VE_DEBUGFS_MAX_CHANNEL)
		dbg_info->cur_base_idx = 0;

	*ppos = read_size;
	VE_LOGD("max_size = %d, read_size = %d\n", nbytes, read_size);

	if (had_proc_data == 0) {
		VE_LOGD("there is no any codec working currently.\n");

		if (dbg_info->flag == 0) {
			VE_LOGD("Usage:\n"
				"[1] If you want to restore defaults, please type this cmd:\n"
				"	 echo 0 > /sys/kernel/debug/mpp/ve\n"
				"[2] If you want to view debugging info after app finish, "
				"please type this cmd before app start:\n"
				"	 echo 1 > /sys/kernel/debug/mpp/ve\n"
				"[3] TODO.\n");
		} else if (dbg_info->flag == 1) {
			VE_LOGD("Please run app first.\n");
		} else {
			VE_LOGD("Invalid flag: %d, Future support.\n", dbg_info->flag);
		}
		mutex_unlock(&dbg_info->lock_proc);
		return 0;
	}
	mutex_unlock(&dbg_info->lock_proc);

	return read_size;
}


static ssize_t ve_debugfs_write(struct file *file, const char __user *user_buf,
				size_t nbytes, loff_t *ppos)
{
	struct ve_debugfs_proc_info_manager *dbg_info = file->private_data;
	int val;
	int ret;
	char info[32];

	if (32 <= nbytes) {
		VE_LOGE("invalid params, nbytes=%zu(>=32)\n", nbytes);
		return 0;
	}

	memset(info, 0, 32);
	if (copy_from_user(info, user_buf, nbytes)) {
		VE_LOGE("copy_from_user fail\n");
		return 0;
	}
/*//defined CONFIG_VIDEO_RT_MEDIA
	int i = 0;
	char *s_loglevel[LOGLEVEL_NUM] = {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9"};
	char *c_loglevel = NULL;
	if (strstr(info, "log") != NULL) {
		for (i = 0; i < LOGLEVEL_NUM; i++) {
			c_loglevel = strstr(info, s_loglevel[i]);
			if (c_loglevel != NULL) {
				ret = kstrtoint(c_loglevel, 10, &debug_fs_set_log_level);
				if (ret) {
					debug_fs_set_log_level = 0;
					VE_LOGE("kstrtoint fail, ret=%d\n", ret);
					return 0;
				}
				VE_LOGD("set debug_fs_set_log_level %d\n", debug_fs_set_log_level);
				break;
			}
		}
		if (i >= LOGLEVEL_NUM)
			VE_LOGD("not find loglevel\n");
	} else
*/
	{
		ret = kstrtoint(info, 10, &val);
		if (ret) {
			VE_LOGE("kstrtoint fail, ret=%d\n", ret);
			return 0;
		}

		mutex_lock(&dbg_info->lock_proc);
		dbg_info->flag = val;
		VE_LOGD("debugfs write flag:%d (0:default, 1:view debugging info after app "
			"finish, other:TODO)\n", dbg_info->flag);
		mutex_unlock(&dbg_info->lock_proc);
	}

	return nbytes;
}

static int ve_debugfs_release(struct inode *inode, struct file *file)
{
	file->private_data = NULL;
	return 0;
}

static const struct file_operations ve_debugfs_fops = {
	.owner   = THIS_MODULE,
	.open    = ve_debugfs_open,
	.llseek  = no_llseek,
	.read    = ve_debugfs_read,
	.write   = ve_debugfs_write,
	.release = ve_debugfs_release,
};

static int ve_debugfs_advance_open(struct inode *inode, struct file *file)
{
	struct ve_dbgfs_h *dbgfs_h = (struct ve_dbgfs_h *)(inode->i_private);
	file->private_data = &dbgfs_h->dbg_info;
	return 0;
}

static ssize_t ve_debugfs_advance_read(struct file *file, char __user *user_buf,
				       size_t nbytes, loff_t *ppos)
{
	struct ve_debugfs_proc_info_manager *dbg_info = file->private_data;
	int i = 0;
	int read_size = 0;
	unsigned char *src_data = NULL;
	unsigned int   src_size = 0;
	unsigned int   had_proc_data = 0;
	unsigned int cur_idx = dbg_info->cur_adv_idx;
	char tips_str[] = "cat again to show the other channels!\n\n";

	VE_LOGD("***** nbytes = %zd, ppos = %lld\n", nbytes, *ppos);

	if ((*ppos) > 0) {
		VE_LOGI("**had read once, ppos = %lld\n", *ppos);
		return 0;
	}

	mutex_lock(&dbg_info->lock_proc);

	for (i = cur_idx; i < VE_DEBUGFS_MAX_CHANNEL; i++) {
		if (dbg_info->ch_proc_mgr[i].proc_info.base_info_data) {

			/*show base and advance proc info when advance_flag is 1*/
			if (dbg_info->advance_flag == 1) {
				src_data = dbg_info->ch_proc_mgr[i].proc_info.base_info_data;
				src_size = dbg_info->ch_proc_mgr[i].proc_info.base_info_size;
				if ((read_size + src_size) > nbytes) {
					/* had no enought buffer to read proc_info data*/
					dbg_info->cur_adv_idx = i;
					if (read_size + sizeof(tips_str) < nbytes) {
						*ppos = 0;
						read_size += simple_read_from_buffer(user_buf + read_size, nbytes, ppos, tips_str, sizeof(tips_str));
					}
					VE_LOGW("no enought buffer to show more, please cat again to show the other, max_size = %d, cur_total_size = %d",
							(int)nbytes, (int)(read_size + src_size));
					break;
				}

				*ppos = 0;
				read_size += simple_read_from_buffer(user_buf + read_size, nbytes,
								     ppos, src_data, src_size);
			}

			src_data = dbg_info->ch_proc_mgr[i].proc_info.advance_info_data;
			src_size = dbg_info->ch_proc_mgr[i].proc_info.advance_info_size;
			if ((read_size + src_size) > nbytes) {
				/* had no enought buffer to read proc_info data*/
				dbg_info->cur_adv_idx = i;
				if (read_size + sizeof(tips_str) < nbytes) {
					*ppos = 0;
					read_size += simple_read_from_buffer(user_buf + read_size, nbytes, ppos, tips_str, sizeof(tips_str));
				}
				VE_LOGW("no enought buffer to show more, please cat again to show the other, max_size = %d, cur_total_size = %d",
						(int)nbytes, (int)(read_size + src_size));
				break;
			}

			*ppos = 0;
			read_size += simple_read_from_buffer(user_buf + read_size, nbytes, ppos,
							     src_data, src_size);
			had_proc_data = 1;
		}
	}

	if (i >= VE_DEBUGFS_MAX_CHANNEL)
		dbg_info->cur_adv_idx = 0;

	*ppos = read_size;
	VE_LOGD("max_size = %d, read_size = %d\n", nbytes, read_size);

	if (had_proc_data == 0) {
		VE_LOGD("there is no any codec working currently.\n");
		if (dbg_info->flag == 0) {
			VE_LOGD("Usage:\n"
				"[1] If you want to restore defaults, please type this cmd:\n"
				"	 echo 0 > /sys/kernel/debug/mpp/ve\n"
				"[2] If you want to view debugging info after app finish, "
				"please type this cmd before app start:\n"
				"	 echo 1 > /sys/kernel/debug/mpp/ve\n"
				"[3] TODO.\n");
		} else if (dbg_info->flag == 1)
			VE_LOGD("Please run app first.\n");
		else
			VE_LOGD("Invalid flag: %d, Future support.\n", dbg_info->flag);

		mutex_unlock(&dbg_info->lock_proc);
		return 0;
	}
	mutex_unlock(&dbg_info->lock_proc);

	return read_size;
}

static ssize_t ve_debugfs_advance_write(struct file *file, const char __user *user_buf,
					size_t nbytes, loff_t *ppos)
{
	struct ve_debugfs_proc_info_manager *dbg_info = file->private_data;
	int val;
	int ret;
	char info[32];

	if (nbytes >= 32) {
		VE_LOGE("invalid params, nbytes=%zu(>=32)\n", nbytes);
		return 0;
	}

	memset(info, 0, 32);
	if (copy_from_user(info, user_buf, nbytes)) {
		VE_LOGE("copy_from_user fail\n");
		return 0;
	}

	ret = kstrtoint(info, 10, &val);
	if (ret) {
		VE_LOGE("kstrtoint fail, ret=%d\n", ret);
		return 0;
	}

	mutex_lock(&dbg_info->lock_proc);
	dbg_info->advance_flag = val;
	VE_LOGD("debugfs write advance flag:%d (when cat ve_advance, "
		"0: just show advance info, 1: show base and advance info)\n",
		dbg_info->advance_flag);
	mutex_unlock(&dbg_info->lock_proc);

	return nbytes;
}

static int ve_debugfs_advance_release(struct inode *inode, struct file *file)
{
	file->private_data = NULL;
	return 0;
}

static const struct file_operations ve_debugfs_advance_fops = {
	.owner   = THIS_MODULE,
	.open    = ve_debugfs_advance_open,
	.llseek  = no_llseek,
	.read    = ve_debugfs_advance_read,
	.write   = ve_debugfs_advance_write,
	.release = ve_debugfs_advance_release,
};

ve_dbgfs_t *ve_debug_register_driver(struct cedar_dev *cedar_devp)
{
	struct ve_dbgfs_h *dbgfs_h = NULL;
	struct ve_debugfs_proc_info_manager *dbg_info = NULL;
	struct dentry *dent;
	(void)cedar_devp;

	dbgfs_h = kzalloc(sizeof(*dbgfs_h), GFP_KERNEL);
	if (!dbgfs_h) {
		VE_LOGE("kzalloc fail\n");
		return NULL;
	}
	dbg_info = &dbgfs_h->dbg_info;

#if defined(CONFIG_SUNXI_MPP)
	dbgfs_h->dbg_root = debugfs_mpp_root;
#else
	dbgfs_h->dbg_root = debugfs_lookup("mpp", NULL);
	if (IS_ERR_OR_NULL(dbgfs_h->dbg_root))
		dbgfs_h->dbg_root = debugfs_create_dir("mpp", NULL);
#endif
	if (dbgfs_h->dbg_root == NULL) {
		VE_LOGE("get debugfs_mpp_root is NULL, please check mpp\n");
		return NULL;
	}

	dent = debugfs_create_file("ve_base", 0644, dbgfs_h->dbg_root,
				   dbgfs_h, &ve_debugfs_fops);
	if (IS_ERR_OR_NULL(dent)) {
		VE_LOGE("Unable to create debugfs status file.\n");
		debugfs_remove_recursive(dbgfs_h->dbg_root);
		dbgfs_h->dbg_root = NULL;
		return NULL;
	}

	dent = debugfs_create_file("ve_advance", 0644, dbgfs_h->dbg_root,
				   dbgfs_h, &ve_debugfs_advance_fops);
	if (IS_ERR_OR_NULL(dent)) {
		VE_LOGE("Unable to create debugfs status file.\n");
		debugfs_remove_recursive(dbgfs_h->dbg_root);
		dbgfs_h->dbg_root = NULL;
		return NULL;
	}

	memset(dbg_info, 0, sizeof(struct ve_debugfs_proc_info_manager));
	mutex_init(&dbg_info->lock_proc);
	dbg_info->flag = 1; /* default: view debugging info after app finish. */
	VE_LOGD("dbg_info: flag = %d\n", dbg_info->flag);

	return dbgfs_h;
}

void ve_debug_unregister_driver(ve_dbgfs_t *dbgfs)
{
	struct ve_dbgfs_h *dbgfs_h = (ve_dbgfs_t *)dbgfs;
	struct ve_debugfs_proc_info_manager *dbg_info = NULL;
	int i;

	if (dbgfs_h == NULL) {
		VE_LOGW("dbgfs invalid\n");
		return;
	}
	if (dbgfs_h->dbg_root == NULL) {
		VE_LOGW("note: debug root already is null\n");
		return;
	}
	dbg_info = &dbgfs_h->dbg_info;

	debugfs_remove_recursive(dbgfs_h->dbg_root);
	dbgfs_h->dbg_root = NULL;

	for (i = 0; i < MAX_VE_DEBUG_INFO_NUM; i++) {
		if (dbg_info->ch_proc_mgr[i].proc_info.base_info_data != NULL)
			vfree(dbg_info->ch_proc_mgr[i].proc_info.base_info_data);

		if (dbg_info->ch_proc_mgr[i].proc_info.advance_info_data != NULL)
			vfree(dbg_info->ch_proc_mgr[i].proc_info.advance_info_data);
	}
	mutex_destroy(&dbg_info->lock_proc);
}

static void reset_proc_info(struct ve_dbgfs_h *dbgfs_h)
{
	struct ve_debugfs_proc_info_manager *dbg_info = &dbgfs_h->dbg_info;
	struct ve_channel_proc_manager *cur_ch_proc_mgr = NULL;
	int i = 0;

	for (i = 0; i < MAX_VE_DEBUG_INFO_NUM; i++) {
		cur_ch_proc_mgr = &dbg_info->ch_proc_mgr[i];

		if (cur_ch_proc_mgr->proc_info.base_info_data)
			vfree(cur_ch_proc_mgr->proc_info.base_info_data);
		if (cur_ch_proc_mgr->proc_info.advance_info_data)
			vfree(cur_ch_proc_mgr->proc_info.advance_info_data);

		memset(cur_ch_proc_mgr, 0, sizeof(struct ve_channel_proc_manager));
	}
}

void ve_debug_open(ve_dbgfs_t *dbgfs, struct ve_info *vi)
{
	struct ve_dbgfs_h *dbgfs_h = (ve_dbgfs_t *)dbgfs;
	struct ve_debugfs_proc_info_manager *dbg_info = NULL;
	(void)vi;

	if (dbgfs_h == NULL) {
		VE_LOGW("dbgfs invalid\n");
		return;
	}
	dbg_info = &dbgfs_h->dbg_info;

	mutex_lock(&dbg_info->lock_proc);
	if (dbg_info->ref_cnt == 0)
		reset_proc_info(dbgfs_h);

	dbg_info->ref_cnt++;
	mutex_unlock(&dbg_info->lock_proc);
}

void ve_debug_release(ve_dbgfs_t *dbgfs, struct ve_info *vi)
{
	struct ve_dbgfs_h *dbgfs_h = (ve_dbgfs_t *)dbgfs;
	struct ve_debugfs_proc_info_manager *dbg_info = NULL;
	(void)vi;

	if (dbgfs_h == NULL) {
		VE_LOGW("dbgfs invalid\n");
		return;
	}
	dbg_info = &dbgfs_h->dbg_info;

	mutex_lock(&dbg_info->lock_proc);
	dbg_info->ref_cnt--;
	mutex_unlock(&dbg_info->lock_proc);
}

static phys_addr_t virt_to_phys_from_pg(unsigned long addr, uint8_t user)
{
	pgd_t *pgd;
	p4d_t *p4d;
	pud_t *pud;
	pmd_t *pmd;
	pte_t *pte;
	unsigned long address = addr;
	phys_addr_t phys_addr;

	if (user) {
		pgd = pgd_offset(current->mm, address);
		if (!pgd_present(*pgd))
			return 0;
		p4d = p4d_offset(pgd, address);
		if (!p4d_present(*p4d))
			return 0;
		pud = pud_offset(p4d, address);
		if (!pud_present(*pud))
			return 0;
		pmd = pmd_offset(pud, address);
		if (!pmd_present(*pmd))
			return 0;
		pte = pte_offset_map(pmd, address);
		if (!pte_present(*pte)) {
			pte_unmap(pte);
			return 0;
		}
		phys_addr = (pte_pfn(*pte) << PAGE_SHIFT) | (address & ~PAGE_MASK);
		pte_unmap(pte);
	} else {
		phys_addr = virt_to_phys((void *)addr);
	}

	return phys_addr;
}
/* ioctl -> IOCTL_FLUSH_CACHE_RANGE */
int ioctl_flush_cache_range(unsigned long arg, uint8_t user, struct cedar_dev *cedar_devp)
{
	(void)user;
	(void)cedar_devp;
	struct cache_range data;
	phys_addr_t paddr = 0;
	if (user) {
		if (copy_from_user(&data, (void __user *)arg, sizeof(data)))
			return -EFAULT;
	} else {
		memcpy(&data, (void *)arg, sizeof(data));
	}

	if (data.start == 0 || data.end == 0 || data.end <= data.start) {
		VE_LOGE("flush 0x%llx, end 0x%llx fault user virt address!\n",
			data.start, data.end);
		return -EFAULT;
	}
	paddr = virt_to_phys_from_pg(data.start, user);
	if (paddr) {
		struct device dev = { 0 };
		dma_sync_single_for_device(&dev, paddr, data.end - data.start,
					DMA_BIDIRECTIONAL);
	} else
		VE_LOGE("fail to found paddr %pad of %llx\n", &paddr,
			data.start);


	if (user) {
		if (copy_to_user((void __user *)arg, &data, sizeof(data)))
			return -EFAULT;
	} else {
		memcpy((void *)arg, &data, sizeof(data));
	}
	return 0;
}

/*
 * ioctl -> IOCTL_FLUSH_CACHE_DEV_TO_CPU
 * ioctl -> IOCTL_FLUSH_CACHE_CPU_TO_DEV
 */
int ioctl_flush_cache_range_dir(unsigned long arg, uint8_t user, int dir, struct cedar_dev *cedar_devp)
{
	(void)user;
	(void)cedar_devp;
	struct cache_range data;
	phys_addr_t paddr = 0;
	size_t size;

	if (user) {
		if (copy_from_user(&data, (void __user *)arg, sizeof(data)))
			return -EFAULT;
	} else {
		memcpy(&data, (void *)arg, sizeof(data));
	}

	if (data.start == 0 || data.end == 0 || data.end <= data.start) {
		VE_LOGE("Invalid flush range: start=0x%llx, end=0x%llx\n", data.start, data.end);
		return -EFAULT;
	}

	size = data.end - data.start;
	if (size == 0) {
		return 0;
	}

	paddr = virt_to_phys_from_pg(data.start, user);
	if (!paddr) {
		VE_LOGE("Failed to get paddr for virt 0x%llx\n", data.start);
		return -EFAULT;
	}

	struct device dev = {0};

	if (dir == DMA_FROM_DEVICE) {
		dma_sync_single_for_cpu(&dev, paddr, size, DMA_FROM_DEVICE);
	} else {
		dma_sync_single_for_device(&dev, paddr, size, DMA_TO_DEVICE);
	}

	if (user) {
		if (copy_to_user((void __user *)arg, &data, sizeof(data)))
			return -EFAULT;
	} else {
		memcpy((void *)arg, &data, sizeof(data));
	}
	return 0;
}

int ioctl_get_csi_online_related_info(unsigned long arg, uint8_t from_kernel, struct cedar_dev *cedar_devp)
{
	CsiOnlineRelatedInfo mCsiInfo[16];
	unsigned long flags;
	unsigned int i = 0;
	volatile char *regs_csi = NULL;
	volatile unsigned int reg_value = 0;
	unsigned int reg_csi_hist_id, reg_csi_hist_addr;
	CsiOnlineRelatedInfo *pcsi_info = NULL;
	CsiOnlineRelatedInfo *pcsi_infos = mCsiInfo;

	data_to_kernel((void *)mCsiInfo, (void *)arg, sizeof(CsiOnlineRelatedInfo) * 16, from_kernel);

	spin_lock_irqsave(&cedar_devp->lock, flags);
	for (i = 0; i < 16; ++i) {
		pcsi_info = &pcsi_infos[i];
		if (i < 8) {
			regs_csi = cedar_devp->iomap_addrs.regs_csi0;
			reg_csi_hist_id = 0x120 + (i << 3);
			reg_csi_hist_addr = 0x124 + (i << 3);
		} else {
			regs_csi = cedar_devp->iomap_addrs.regs_csi1;
			reg_csi_hist_id = 0x120 + ((i - 8) << 3);
			reg_csi_hist_addr = 0x124 + ((i - 8) << 3);
		}

		reg_value = readl(regs_csi + reg_csi_hist_id);
		pcsi_info->csi_frame_start_cnt = reg_value & 0xFF;
		pcsi_info->csi_sensor_id = (reg_value & 0x300) >> 8;
		pcsi_info->csi_bk_done = (reg_value & 0x1000) >> 12;
		pcsi_info->csi_bk_error = (reg_value & 0x2000) >> 13;
		reg_value = readl(regs_csi + reg_csi_hist_addr);
		pcsi_info->csi_cur_frame_addr = reg_value;
		/* TODO: why << 2 */
		pcsi_info->csi_cur_frame_addr = pcsi_info->csi_cur_frame_addr << 2;
	}
	spin_unlock_irqrestore(&cedar_devp->lock, flags);

	data_to_other((void *)arg, (void *)mCsiInfo, sizeof(CsiOnlineRelatedInfo) * 16, from_kernel);

	return 0;
}

/* ioctl -> IOCTL_SET_PROC_INFO
 *       -> IOCTL_STOP_PROC_INFO
 *       -> IOCTL_COPY_PROC_INFO
 */
static long setup_proc_info(struct ve_dbgfs_h *dbgfs_h, unsigned long usr_arg, int b_from_user)
{
	struct ve_debugfs_proc_info_manager *dbg_info = &dbgfs_h->dbg_info;
	int i = 0;
	struct ve_channel_proc_info ch_proc_info_user;
	struct ve_channel_proc_manager *cur_ch_proc_mgr = NULL;
	unsigned int cur_channel_id = 0;

	memset(&ch_proc_info_user, 0, sizeof(struct ve_channel_proc_info));
	if (dbgfs_h->dbg_root == NULL)
		return 0;
	if (b_from_user) {
		if (copy_from_user(&ch_proc_info_user, (void __user *)usr_arg,
				   sizeof(struct ve_channel_proc_info))) {
			VE_LOGW("IOCTL_SET_PROC_INFO copy_from_user fail\n");
			return -EFAULT;
		}
	} else {
		memcpy(&ch_proc_info_user, (ve_channel_proc_info *)usr_arg,
		       sizeof(ve_channel_proc_info));
	}
	cur_channel_id = ch_proc_info_user.channel_id;

	VE_LOGD("*base_size = %d, advance_size = %d, struct_size = %d\n",
		ch_proc_info_user.base_info_size, ch_proc_info_user.advance_info_size,
		sizeof(struct ve_channel_proc_info));

	if (ch_proc_info_user.base_info_size == 0 || ch_proc_info_user.base_info_data == NULL) {
		VE_LOGW("invalid base info, size = %d, data = %p\n",
			ch_proc_info_user.base_info_size, ch_proc_info_user.base_info_data);
		return 0;
	}

	/* check whether had the-match channel*/
	for (i = 0; i < MAX_VE_DEBUG_INFO_NUM; i++) {
		if (dbg_info->ch_proc_mgr[i].channel_id == cur_channel_id
			&& dbg_info->ch_proc_mgr[i].active_flag == 1) {
			break;
		}
	}
	VE_LOGD("channel_id = %d, i = %d\n", cur_channel_id, i);

	if (i >= MAX_VE_DEBUG_INFO_NUM) {
		for (i = 0; i < MAX_VE_DEBUG_INFO_NUM; i++) {
			VE_LOGD("find channel, active_flag = %d, i = %d\n",
				dbg_info->ch_proc_mgr[i].active_flag, i);
			if (dbg_info->ch_proc_mgr[i].active_flag == 0)
				break;
		}
		if (i >= MAX_VE_DEBUG_INFO_NUM) {
			VE_LOGE("cannot find empty channel proc, max_ch = %d\n",
				MAX_VE_DEBUG_INFO_NUM);
			return 0;
		}
		cur_ch_proc_mgr = &dbg_info->ch_proc_mgr[i];
		if (cur_ch_proc_mgr->proc_info.base_info_data)
			vfree(cur_ch_proc_mgr->proc_info.base_info_data);
		if (cur_ch_proc_mgr->proc_info.advance_info_data)
			vfree(cur_ch_proc_mgr->proc_info.advance_info_data);

		cur_ch_proc_mgr->proc_info.base_info_data =
			vmalloc(ch_proc_info_user.base_info_size);
		if (cur_ch_proc_mgr->proc_info.base_info_data == NULL) {
			VE_LOGE("vmalloc failed, size = %d\n", ch_proc_info_user.base_info_size);
			return 0;
		}
		cur_ch_proc_mgr->proc_info.base_info_size = ch_proc_info_user.base_info_size;
		memset(cur_ch_proc_mgr->proc_info.base_info_data, 0,
		       ch_proc_info_user.base_info_size);

		if (ch_proc_info_user.advance_info_size > 0) {
			cur_ch_proc_mgr->proc_info.advance_info_data =
				vmalloc(ch_proc_info_user.advance_info_size);
			if (cur_ch_proc_mgr->proc_info.advance_info_data == NULL) {
				VE_LOGE("vmalloc failed, size = %d\n",
					ch_proc_info_user.advance_info_size);
				return 0;
			}
			cur_ch_proc_mgr->proc_info.advance_info_size =
				ch_proc_info_user.advance_info_size;
			memset(cur_ch_proc_mgr->proc_info.advance_info_data, 0,
				ch_proc_info_user.advance_info_size);
		} else {
			cur_ch_proc_mgr->proc_info.advance_info_data = NULL;
			cur_ch_proc_mgr->proc_info.advance_info_size = 0;
		}

		cur_ch_proc_mgr->active_flag = 1;
		cur_ch_proc_mgr->channel_id  = cur_channel_id;
	} else {
		cur_ch_proc_mgr = &dbg_info->ch_proc_mgr[i];

		/* re-vmalloc buffer if not enought*/
		if (cur_ch_proc_mgr->proc_info.base_info_size != ch_proc_info_user.base_info_size) {
			vfree(cur_ch_proc_mgr->proc_info.base_info_data);

			cur_ch_proc_mgr->proc_info.base_info_data =
				vmalloc(ch_proc_info_user.base_info_size);
			if (cur_ch_proc_mgr->proc_info.base_info_data == NULL) {
				VE_LOGE("vmalloc failed, size = %d\n",
					ch_proc_info_user.base_info_size);
				return 0;
			}
			cur_ch_proc_mgr->proc_info.base_info_size =
				ch_proc_info_user.base_info_size;

		}
		memset(cur_ch_proc_mgr->proc_info.base_info_data, 0,
			ch_proc_info_user.base_info_size);

		if (cur_ch_proc_mgr->proc_info.advance_info_size !=
		    ch_proc_info_user.advance_info_size) {
			vfree(cur_ch_proc_mgr->proc_info.advance_info_data);
			cur_ch_proc_mgr->proc_info.advance_info_data = NULL;
			cur_ch_proc_mgr->proc_info.advance_info_size = 0;

			if (ch_proc_info_user.advance_info_data &&
			    ch_proc_info_user.advance_info_size > 0) {
				cur_ch_proc_mgr->proc_info.advance_info_data =
					vmalloc(ch_proc_info_user.advance_info_size);
				if (cur_ch_proc_mgr->proc_info.advance_info_data == NULL) {
					VE_LOGE("vmalloc failed, size = %d\n",
						ch_proc_info_user.advance_info_size);
					return 0;
				}
				cur_ch_proc_mgr->proc_info.advance_info_size =
					ch_proc_info_user.advance_info_size;
			}

		}
		if (cur_ch_proc_mgr->proc_info.advance_info_data)
			memset(cur_ch_proc_mgr->proc_info.advance_info_data, 0,
				ch_proc_info_user.advance_info_size);
	}

	/*copy proc info data*/
	if (b_from_user) {
		if (copy_from_user(cur_ch_proc_mgr->proc_info.base_info_data,
				   (void __user *)ch_proc_info_user.base_info_data,
				   ch_proc_info_user.base_info_size)) {
			VE_LOGW("IOCTL_SET_PROC_INFO copy_from_user fail\n");
			return -EFAULT;
		}

		if (ch_proc_info_user.advance_info_data &&
		    ch_proc_info_user.advance_info_size > 0) {
			if (copy_from_user(cur_ch_proc_mgr->proc_info.advance_info_data,
					   (void __user *)ch_proc_info_user.advance_info_data,
					   ch_proc_info_user.advance_info_size)) {
				VE_LOGW("IOCTL_SET_PROC_INFO copy_from_user fail\n");
				return -EFAULT;
			}
		}
	} else {
		memcpy(cur_ch_proc_mgr->proc_info.base_info_data, ch_proc_info_user.base_info_data,
		       ch_proc_info_user.base_info_size);

		if (ch_proc_info_user.advance_info_data && ch_proc_info_user.advance_info_size > 0)
			memcpy(cur_ch_proc_mgr->proc_info.advance_info_data,
			       ch_proc_info_user.advance_info_data,
			       ch_proc_info_user.advance_info_size);
	}

	return 0;
}

static long stop_proc_info(struct ve_dbgfs_h *dbgfs_h, unsigned int channel_id)
{
	struct ve_debugfs_proc_info_manager *dbg_info = &dbgfs_h->dbg_info;
	struct ve_channel_proc_manager *cur_ch_proc_mgr = NULL;
	int i = 0;

	for (i = 0; i < MAX_VE_DEBUG_INFO_NUM; i++) {
		if (dbg_info->ch_proc_mgr[i].channel_id == channel_id
			&& dbg_info->ch_proc_mgr[i].active_flag == 1) {
			break;
		}
	}

	if (i >= MAX_VE_DEBUG_INFO_NUM) {
		VE_LOGD("can not find match channel, id = %d\n", channel_id);
		return 0;
	}

	cur_ch_proc_mgr = &dbg_info->ch_proc_mgr[i];

	if (dbg_info->flag == 1) {
		cur_ch_proc_mgr->active_flag = 0;
	} else {
		if (cur_ch_proc_mgr->proc_info.base_info_data)
			vfree(cur_ch_proc_mgr->proc_info.base_info_data);
		if (cur_ch_proc_mgr->proc_info.advance_info_data)
			vfree(cur_ch_proc_mgr->proc_info.advance_info_data);
		cur_ch_proc_mgr->proc_info.base_info_data = NULL;
		cur_ch_proc_mgr->proc_info.base_info_size = 0;
		cur_ch_proc_mgr->proc_info.advance_info_data = NULL;
		cur_ch_proc_mgr->proc_info.advance_info_size = 0;
		cur_ch_proc_mgr->active_flag = 0;
		cur_ch_proc_mgr->channel_id  = -1;
	}

	return 0;
}

int ioctl_set_proc_info(ve_dbgfs_t *dbgfs, unsigned long arg, struct ve_info *vi)
{
	struct ve_dbgfs_h *dbgfs_h = (ve_dbgfs_t *)dbgfs;
	struct ve_debugfs_proc_info_manager *dbg_info = NULL;
	int ret;
	(void)vi;

	if (dbgfs_h == NULL) {
		VE_LOGW("dbgfs invalid\n");
		return -1;
	}
	if (dbgfs_h->dbg_root == NULL) {
		VE_LOGW("note: debug root already is null\n");
		return -1;
	}
	dbg_info = &dbgfs_h->dbg_info;

	mutex_lock(&dbg_info->lock_proc);
	ret = setup_proc_info(dbgfs_h, arg, !vi->b_from_kernel);
	mutex_unlock(&dbg_info->lock_proc);
	return ret;
}

int ioctl_copy_proc_info(ve_dbgfs_t *dbgfs, unsigned long arg, struct ve_info *vi)
{
	(void)dbgfs;
	(void)arg;
	(void)vi;
	/* NULL */
	return 0;
}

int ioctl_stop_proc_info(ve_dbgfs_t *dbgfs, unsigned long arg, struct ve_info *vi)
{
	struct ve_dbgfs_h *dbgfs_h = (ve_dbgfs_t *)dbgfs;
	struct ve_debugfs_proc_info_manager *dbg_info = NULL;
	unsigned int channel_id = (unsigned int)arg;
	int ret;
	(void)vi;

	if (dbgfs_h == NULL) {
		VE_LOGW("dbgfs invalid\n");
		return -1;
	}
	if (dbgfs_h->dbg_root == NULL) {
		VE_LOGW("note: debug root already is null\n");
		return -1;
	}
	dbg_info = &dbgfs_h->dbg_info;

	mutex_lock(&dbg_info->lock_proc);
	ret = stop_proc_info(dbgfs_h, channel_id);
	mutex_unlock(&dbg_info->lock_proc);

	return ret;
}

/**
 * ve_save_registers() - Save all VE module register regions before suspend
 * @cedar_devp: pointer to cedar device context
 *
 * This function allocates memory and reads all configured register regions
 * (TOP, VCU, Encpp, enc0~2, dec0, ispbe) into a suspend context structure.
 * Must be called while VE clock is still enabled.
 *
 * Context: May sleep (uses GFP_KERNEL). Must be called before clock disable.
 * Return: 0 on success, -ENOMEM if allocation fails.
 */
int ve_save_registers(struct cedar_dev *cedar_devp)
{
	struct ve_suspend_context *ctx;
	const struct ve_reg_region *reg;
	void __iomem *base = (void __iomem *)cedar_devp->iomap_addrs.regs_ve;
	int i, j;
	int ret = 0;

	ctx = kzalloc(sizeof(*ctx), GFP_KERNEL);
	if (!ctx)
		return -ENOMEM;

	for (i = 0; i < VE_REGION_COUNT; i++) {
		unsigned int words;
		uint32_t *buf;

		reg = &ve_regions[i];
		words = reg->size / sizeof(uint32_t);
		buf = kmalloc(reg->size, GFP_KERNEL);

		if (!buf) {
			ret = -ENOMEM;
			goto err_free_prev;
		}

		// VE_LOGD("Saving %s: offset 0x%x, size 0x%x (%u words)\n", reg->name, reg->offset, reg->size, words);

		for (j = 0; j < words; j++) {
			buf[j] = readl(base + reg->offset + j * 4);
		}

		ctx->saved_data[i] = buf;
	}

	cedar_devp->suspend_ctx = ctx;
	return 0;

err_free_prev:
	for (j = 0; j < i; j++)
		kfree(ctx->saved_data[j]);
	kfree(ctx);
	return ret;
}

/**
 * ve_restore_registers() - Restore all VE module registers after resume
 * @cedar_devp: pointer to cedar device context
 *
 * This function writes back all previously saved register values to their
 * original offsets. Must be called after VE clock is re-enabled.
 *
 * Context: May sleep (uses printk). Safe to call only if suspend_ctx is valid.
 */
void ve_restore_registers(struct cedar_dev *cedar_devp)
{
	struct ve_suspend_context *ctx = (struct ve_suspend_context *)cedar_devp->suspend_ctx;
	const struct ve_reg_region *reg;
	void __iomem *base = (void __iomem *)cedar_devp->iomap_addrs.regs_ve;
	int i, j;

	if (!ctx) {
		VE_LOGW("No saved context to restore!\n");
		return;
	}

	for (i = 0; i < VE_REGION_COUNT; i++) {
		unsigned int words;
		uint32_t *buf;

		reg = &ve_regions[i];
		buf = ctx->saved_data[i];
		words = reg->size / sizeof(uint32_t);

		if (!buf) {
			VE_LOGW("Region %s has no saved data!\n", reg->name);
			continue;
		}

		// VE_LOGD("Restoring %s: offset 0x%x, size 0x%x\n", reg->name, reg->offset, reg->size);

		for (j = 0; j < words; j++) {
			writel(buf[j], base + reg->offset + j * 4);
		}
	}
}

/**
 * ve_free_saved_registers() - Free memory used to store register context
 * @cedar_devp: pointer to cedar device context
 *
 * Releases all allocated buffers for saved register values and the context
 * structure itself. Sets suspend_ctx to NULL after cleanup.
 *
 * Context: Safe to call in atomic or sleepable context.
 */
void ve_free_saved_registers(struct cedar_dev *cedar_devp)
{
	struct ve_suspend_context *ctx = (struct ve_suspend_context *)cedar_devp->suspend_ctx;
	int i;

	if (!ctx)
		return;

	for (i = 0; i < VE_REGION_COUNT; i++)
		kfree(ctx->saved_data[i]);

	kfree(ctx);
	cedar_devp->suspend_ctx = NULL;
}

int ve_map_bk_drop_registers(struct cedar_dev *cedar_devp, struct platform_device *pdev)
{
	int i;
	phys_addr_t bk_phys;

	if (!cedar_devp || !pdev) {
		VE_LOGE("Invalid input: cedar_devp=%p, pdev=%p\n", cedar_devp, pdev);
		return -EINVAL;
	}

	for (i = 0; i < BK_DROP_MAX_BK; i++) {
		bk_phys = BK_DROP_BASE_ADDR(i);
		cedar_devp->bk_regs[i] = devm_ioremap(&pdev->dev, bk_phys, 0x1000);
		if (!cedar_devp->bk_regs[i]) {
			VE_LOGE("Failed to map bk%d @ 0x%llx\n", i, (u64)bk_phys);
			return -ENOMEM;
		}
	}

	VE_LOGD("Successfully mapped BK drop frame registers (bk0-bk3)\n");
	return 0;
}


long ve_handle_vi_drop_frame_ioctl(struct cedar_dev *cedar_devp, uint8_t from_kernel, unsigned long arg)
{
	struct ve_vi_drop_info info;
	unsigned int reg_val, new_val;
	unsigned int drop_count;
	int bit_start;
	void __iomem *reg_addr;

	if (!cedar_devp) {
		VE_LOGE("cedar_devp is NULL\n");
		return -EINVAL;
	}

	data_to_kernel(&info, (void __user *)arg, sizeof(info), from_kernel);

	if (info.bk_id < 0 || info.bk_id >= BK_DROP_MAX_BK ||
		info.sensor_id < 0 || info.sensor_id >= BK_DROP_MAX_SENSOR) {
		VE_LOGW("Invalid bk_id=%d or sensor_id=%d\n", info.bk_id, info.sensor_id);
		return -EINVAL;
	}

	if (!cedar_devp->bk_regs[info.bk_id]) {
		VE_LOGE("bk_regs[%d] not mapped!\n", info.bk_id);
		return -ENODEV;
	}

	reg_addr = cedar_devp->bk_regs[info.bk_id] + BK_DROP_REG_OFFSET;
	reg_val = readl(reg_addr);

	bit_start = BK_DROP_SENSOR_BIT_START(info.sensor_id);
	drop_count = (reg_val >> bit_start) & BK_DROP_SENSOR_MASK;

	/* Clear the corresponding 2-bit field */
	new_val = reg_val & ~(BK_DROP_SENSOR_MASK << bit_start);
	writel(new_val, reg_addr);

	VE_LOGV("BK%d, Sensor%d: reg_val=0x%08x -> drop=%u, cleared to 0x%08x\n",
			info.bk_id, info.sensor_id, reg_val, drop_count, new_val);

	info.drop_count = drop_count;

	data_to_other((void __user *)arg, &info, sizeof(info), from_kernel);

	return 0;
}
