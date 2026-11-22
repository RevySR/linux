/* SPDX-License-Identifier: GPL-2.0-or-later */
/*******************************************************************************
 * Allwinner SoCs Hdmi2.1 Driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#include <linux/delay.h>
#include <linux/of_address.h>

#include "dwqp_dev.h"
#include "phy_aw.h"

struct _sun55iw7_phy_reg_s {
	u32                            res[16];          /* 0x0000 ~ 0x003c */
	union _AWPHY_CTL0_u            phy_ctl0;         /* 0x0040 */
	union _AWPHY_CTL1_u            phy_ctl1;         /* 0x0044 */
	union _AWPHY_CTL2_u            phy_ctl2;         /* 0x0048 */
	union _AWPHY_CTL3_u            phy_ctl3;         /* 0x004c */
	union _AWPHY_CTL4_u            phy_ctl4;         /* 0x0050 */
	union _AWPHY_CTL5_u            phy_ctl5;         /* 0x0054 */
	union _AWPHY_PLL_CTL0_u        pll_ctl0;         /* 0x0058 */
	union _AWPHY_PLL_CTL1_u        pll_ctl1;         /* 0x005c */
	union _AWPHY_AFIFO_CFG_u       afifo_cfg;        /* 0x0060 */
	union _AWPHY_MODULATOR_CFG0_u  modulator_cfg0;   /* 0x0064 */
	union _AWPHY_MODULATOR_CFG1_u  modulator_cfg1;   /* 0x0068 */
	union _AWPHY_INDBG_CTRL_u      phy_indbg_ctrl;   /* 0x006c */
	union _AWPHY_INDBG_TXD0_u      phy_indbg_txd0;   /* 0x0070 */
	union _AWPHY_INDBG_TXD1_u      phy_indbg_txd1;   /* 0x0074 */
	union _AWPHY_INDBG_TXD2_u      phy_indbg_txd2;   /* 0x0078 */
	union _AWPHY_INDBG_TXD3_u      phy_indbg_txd3;   /* 0x007c */
	union _AWPHY_PLL_STS_u         phy_pll_sts;      /* 0x0080 */
	union _AWPHY_PRBS_CTL_u        prbs_ctl;         /* 0x0084 */
	union _AWPHY_PRBS_SEED_GEN_u   prbs_seed_gen;    /* 0x0088 */
	union _AWPHY_PRBS_SEED_CHK_u   prbs_seed_chk;    /* 0x008c */
	union _AWPHY_PRBS_SEED_NUM_u   prbs_seed_num;    /* 0x0090 */
	union _AWPHY_PRBS_CYCLE_NUM_u  prbs_cycle_num;   /* 0x0094 */
	union _AWPHY_PLL_ODLY_CFG_u    phy_pll_odly_cfg; /* 0x0098 */
	union _AWPHY_CTL6_u            phy_ctl6;         /* 0x009c */
	union _AWPHY_CTL7_u            phy_ctl7;         /* 0x00A0 */
	union _AWPHY_CTL8_u            phy_ctl8;         /* 0x00A4 */
	union _AWPHY_CTL9_u            phy_ctl9;         /* 0x00A8 */
	union _AWPHY_HPD_DEB0_u        hpd_debug0;       /* 0x00AC */
	union _AWPHY_HPD_DEB1_u        hpd_debug1;       /* 0x00B0 */
	union _AWPHY_HPD_DEB2_u        hpd_debug2;       /* 0x00B4 */
	u32                            res1[18];         /* 0x00B8 ~ 0x00FC */
	union _AWPHY_INT_EN_u          int_en;           /* 0x0100 */
	union _AWPHY_INT_STS_u         int_sts;          /* 0x0104 */
};

/**
 * @desc: aw phy drive struct data
 * @min_clk: for check and mapping min clock.
 * @max_clk: for check and mapping max clock.
 */
struct aw_phy_drive {
	u32 min_clk;  /* min clock */
	u32 max_clk;  /* max clock */
	u32 drive_data1;
	u32 drive_data2;
	u32 drive_data3;
	u32 drive_data4;
	u32 res_value;
};

/**
 * @desc: aw phy mpll struct data
 * @clock: for check and mapping clock.
 * @mpll: mpll params table. index is color bits
 *        0: 8-bits
 *        1: 10-bits
 *        2: 12-bits
 *        3: 16-bits
 */
struct aw_phy_mpll {
	u32 clock;
	struct  {
		u32 data1;
		u32 data2;
		u32 data3;
		u32 data4;
	} mpll[4];
};

struct _aw_phy_plat_s {
	unsigned int plat_id;

	unsigned long reg_addr;
	unsigned int reg_size;

	struct aw_phy_mpll  *mpll_rep0_table;
	struct aw_phy_mpll  *mpll_rep1_table;
	u32 mpll_rep0_size;
	u32 mpll_rep1_size;

	struct aw_phy_drive *def_drive;
	u32 def_drive_size;
};

struct aw_phy_s {
	u8 plat_id;
	uintptr_t  base_addr;

	struct aw_phy_drive *drive;
	u32 drive_size;

	struct _aw_phy_plat_s *plat_data;
};

struct aw_phy_s aw_phy;

struct aw_phy_drive  _sun55iw7_drive[] = {
	{ 25000, 148500, 0x32000000, 0x18000000, 0x0000FFFF, 0x6C0D0D0D, 0x00000000},
	{148500, 297000, 0x32000000, 0x1801084F, 0x00000777, 0x7F1F1F1F, 0x00000000},
	{297000, 600000, 0x32000000, 0x1801CE70, 0x0000FFFF, 0x73181818, 0x00000000},
};

struct aw_phy_mpll  _sun55iw7_mpll0[] = {
	{ 25175, {
		{0xF30202C2, 0x19001D32, 0x3233159D, 0x0000005A},
		{0x00000000, 0x00000000, 0x00000000, 0x00000000},
		{0x00000000, 0x00000000, 0x00000000, 0x00000000},
		{0x00000000, 0x00000000, 0x00000000, 0x00000000}}},
	{ 27000, {
		{0xF30002C2, 0xD9000512, 0x3234159D, 0x0600002C},
		{0x00000000, 0x00000000, 0x00000000, 0x00000000},
		{0x00000000, 0x00000000, 0x00000000, 0x00000000},
		{0x00000000, 0x00000000, 0x00000000, 0x00000000}}},
	{ 74250, {
		{0xF30002C2, 0xD9000512, 0x3234159D, 0x0600007B}}},
	{148500, {
		{0xF3000282, 0xD9000512, 0x3234159D, 0x0600007B}}},
	{297000, {
		{0xF3000242, 0xD9000512, 0x3234159D, 0x0600007B}}},
	{594000, {
		{0xF3420602, 0xF9001D02, 0x3232159D, 0x040000F7}}},
};

static struct _aw_phy_plat_s sun55iw7p1 = {
	.plat_id  = eHDMI_SUN55IW7P1,
	.reg_addr = 0x05DD0000,
	.reg_size = 0x200,

	.mpll_rep0_table = _sun55iw7_mpll0,
	.mpll_rep0_size  = ARRAY_SIZE(_sun55iw7_mpll0),

	.def_drive = _sun55iw7_drive,
	.def_drive_size  = ARRAY_SIZE(_sun55iw7_drive),
};

static struct _aw_phy_plat_s *phy_plat[] = {
	&sun55iw7p1,
};

/**
 * @INIT_PLAT_REG: The purpose is to directly define registers of
 * corresponding types through platform types.
 */
#if IS_ENABLED(CONFIG_ARCH_SUN55IW7)
#define INIT_PLAT_REG(x)                     \
	volatile struct _sun55iw7_phy_reg_s *x = \
		(struct _sun55iw7_phy_reg_s *)aw_phy.base_addr
#else /* else is default use sun55i plat, to avoid build error */
#define INIT_PLAT_REG(x)                     \
	volatile struct _sun55iw7_phy_reg_s *x = \
		(struct _sun55iw7_phy_reg_s *)aw_phy.base_addr
#endif

#define AW_PHY_TIMEOUT              (1000)
#define AW_PHY_DRIVE_PARAMS_NUM     (7)

static DECLARE_WAIT_QUEUE_HEAD(phy_wq);

static u8 _aw_phy_wait_resdo2d(void)
{
	INIT_PLAT_REG(reg);
	return reg->phy_pll_sts.bits.phy_resdo2d_status ? 1 : 0;
}

 u8 _aw_phy_wait_pll_lock(void)
{
	INIT_PLAT_REG(reg);
	return reg->phy_pll_sts.bits.pll_lock_status ? 1 : 0;
}

 u8 _aw_phy_wait_txready(void)
{
	INIT_PLAT_REG(reg);
	return reg->phy_pll_sts.bits.tx_ready_dly_status ? 1 : 0;
}

void _aw_phy_control_mpll(u8 en)
{
	INIT_PLAT_REG(reg);

	reg->pll_ctl1.bits.en_postdiv = en;
	reg->pll_ctl1.bits.mpll_en = en;
	reg->pll_ctl1.bits.mpll_reset = en;
}

static void _aw_phy_set_mpll(void)
{
	INIT_PLAT_REG(reg);

	reg->pll_ctl1.bits.mpll_en = 1;
	reg->pll_ctl1.bits.mpll_reset = 0;
	reg->pll_ctl1.bits.sckref = 1;
	reg->pll_ctl1.bits.en_2nd_sdm = 1;
	
	reg->pll_ctl0.bits.cko_sel = 0x2;
	reg->pll_ctl0.bits.pi_cfg = 1;

	reg->pll_ctl1.bits.drv_ana = 1;
	reg->pll_ctl1.bits.ctrl_clk_src = 0x0;
	reg->pll_ctl1.bits.en_dither = 1;
	reg->pll_ctl1.bits.en_pi = 1;
	reg->pll_ctl1.bits.tbase = 0x190;

	reg->pll_ctl0.bits.cp_cfg = 0x7;
}

static void _aw_phy_set_div(void)
{
	INIT_PLAT_REG(reg);

	reg->modulator_cfg0.bits.en_lock = 1;
	reg->modulator_cfg0.bits.step = 0x919;
	reg->modulator_cfg0.bits.seed_en = 1;
	reg->modulator_cfg0.bits.seed_in = 0x159D;

	reg->modulator_cfg1.bits.divr_frace = 0x70000;
	reg->modulator_cfg1.bits.divr_int = 0x58;

	reg->pll_ctl1.bits.mpll_reset = 1;
	reg->pll_ctl0.bits.div_pre = 0;
	reg->pll_ctl1.bits.pixel_rep = 0;
	reg->pll_ctl0.bits.bypass_clrdpth = 0;
	reg->pll_ctl0.bits.clr_dpth = 0;
	reg->pll_ctl0.bits.div2_ckbit = 0;
	reg->pll_ctl0.bits.div2_cktmds = 0;
	reg->pll_ctl0.bits.switch_tmdsclk_div1 = 0;
}

static void _aw_phy_set_clk(void)
{
	INIT_PLAT_REG(reg);

	reg->phy_ctl6.bits.switch_tmdsclk_div0 = 0;
	reg->phy_ctl6.bits.clk_greate0_340m = 0x3FF;
	reg->phy_ctl6.bits.clk_greate1_340m = 0x3FF;
	reg->phy_ctl6.bits.clk_greate2_340m = 0x0;
	reg->phy_ctl7.bits.clk_greate3_340m = 0x0;
	reg->phy_ctl7.bits.clk_low_340m = 0x3E0;
	reg->phy_ctl6.bits.en_ckdat = 1;

	reg->phy_ctl1.bits.res_scktmds = 0;
	reg->phy_ctl0.bits.reg_csmps = 2;
	reg->phy_ctl0.bits.reg_ck_test_sel = 0;
	reg->phy_ctl0.bits.reg_ck_sel = 1;
	reg->phy_indbg_ctrl.bits.txdata_debugmode = 0;
}

static int _aw_phy_enable(void)
{
	int ret = 0;

	/* enib -> enldo -> enrcal ->
	 *		encalog -> enbi[3:0] ->
	 *			enck -> enp2s[3:0] ->
	 *				enres -> enresck -> entx[3:0]
	 * low power voltage 1.08V, default is 3, set 4 as well as pll_ctl0 bit [24:26]
	 */

	INIT_PLAT_REG(reg);

	reg->phy_ctl5.bits.enib = 1;
	reg->phy_ctl0.bits.enldo = 1;
	reg->phy_ctl0.bits.enldo_fs = 1;
	mdelay(1);
	reg->phy_ctl5.bits.enrcal = 1;
	reg->phy_ctl5.bits.encalog = 1;

	ret = wait_event_timeout(phy_wq, _aw_phy_wait_resdo2d(),
				msecs_to_jiffies(100));
	if (ret == 0) {
		hdmi_wrn("aw phy wait resdo2d timeout\n");
		//return -1;
	}

	reg->phy_ctl0.bits.enbi = 0xF;

	ret = wait_event_timeout(phy_wq, _aw_phy_wait_pll_lock(),
				msecs_to_jiffies(10));
	if (ret == 0) {
		hdmi_wrn("aw phy wait pll lock timeout\n");
		//return -1;
	}

	reg->phy_ctl0.bits.enck = 1;
	reg->phy_ctl5.bits.enp2s = 0xF;
	reg->phy_ctl5.bits.enres = 1;
	reg->phy_ctl5.bits.enresck = 1;
	reg->phy_ctl0.bits.entx = 0xF;

	ret = wait_event_timeout(phy_wq, _aw_phy_wait_txready(),
				msecs_to_jiffies(10));
	if (ret == 0) {
		hdmi_wrn("aw phy wait tx ready timeout\n");
		//return -1;
	}

	reg->phy_ctl0.bits.reg_den = 0xF;

	reg->int_en.bits.hpd_falling_int_en = 1;
	reg->int_en.bits.hpd_rising_int_en = 1;
	return 0;
}

static void _aw_phy_reset(void)
{
	INIT_PLAT_REG(reg);

	reg->phy_ctl0.bits.entx = 0;
	reg->phy_ctl5.bits.enresck = 0;
	reg->phy_ctl5.bits.enres = 0;
	reg->phy_ctl5.bits.enp2s = 0;
	reg->phy_ctl0.bits.enck = 0;
	reg->phy_ctl0.bits.enbi = 0;
	reg->phy_ctl5.bits.encalog = 0;
	reg->phy_ctl5.bits.enrcal = 0;
	reg->phy_ctl0.bits.enldo_fs = 0;
	reg->phy_ctl0.bits.enldo = 0;
	reg->phy_ctl5.bits.enib = 0;

	reg->pll_ctl0.bits.cko_sel = 0x3;
	reg->pll_ctl0.bits.postdiv = 0x0;

	reg->pll_ctl1.bits.mpll_reset = 1;
	reg->pll_ctl1.bits.en_pi = 0;
	reg->pll_ctl1.bits.en_dither = 0;
	reg->pll_ctl1.bits.mpll_en = 0;
	reg->pll_ctl1.bits.en_test = 0;
	reg->pll_ctl1.bits.en_2nd_sdm = 0;
	reg->pll_ctl1.bits.unlock_mdsel = 0;
	reg->pll_ctl1.bits.reg_dither = 0;
	reg->pll_ctl1.bits.lpf_cfg = 0;
	reg->pll_ctl1.bits.tbase = 0;

	reg->modulator_cfg0.dwval = 0;
	reg->modulator_cfg1.dwval = 0;
}

int _aw_phy_config_mpll(void)
{
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	struct aw_phy_mpll *mpll_table = NULL;
	u32 mpll_size = 0, clk = hdmi->ctrl.pixel_clock, ref_clk = hdmi->ctrl.pixel_clock;
	int i = 0, index = 0;

	INIT_PLAT_REG(reg);

	if (hdmi->ctrl.color_bit == eDWQP_COLOR_BIT10)
		index = 1;
	else if (hdmi->ctrl.color_bit == eDWQP_COLOR_BIT12)
		index = 2;
	else if (hdmi->ctrl.color_bit == eDWQP_COLOR_BIT16)
		index = 3;
	else
		index = 0;

	if (hdmi->ctrl.pixel_rep == eDWQP_PIXEL_REP1) {
		mpll_table = aw_phy.plat_data->mpll_rep1_table;
		mpll_size  = aw_phy.plat_data->mpll_rep1_size;
	} else {
		mpll_table = aw_phy.plat_data->mpll_rep0_table;
		mpll_size  = aw_phy.plat_data->mpll_rep0_size;
	}

	if (IS_ERR_OR_NULL(mpll_table)) {
		shdmi_err(mpll_table);
		return -1;
	}

	/* check min clock */
	if (clk < mpll_table[0].clock) {
		ref_clk = mpll_table[0].clock;
		goto clk_cfg;
	}

	/* check max clock */
	if (clk > mpll_table[mpll_size - 1].clock) {
		ref_clk = mpll_table[mpll_size - 1].clock;
		goto clk_cfg;
	}

	/* check clock is match */
	for (i = 0; i < mpll_size; i++) {
		if (clk == mpll_table[i].clock) {
			ref_clk = clk;
			goto clk_cfg;
		}
	}

	/* check and use near clock */
	for (i = 0; i < (mpll_size - 1); i++) {
		if (clk < mpll_table[i].clock)
			continue;
		if (clk > mpll_table[i + 1].clock)
			continue;
		if ((clk - mpll_table[i].clock) > (mpll_table[i + 1].clock - clk))
			ref_clk = mpll_table[i + 1].clock;
		else
			ref_clk = mpll_table[i].clock;
		hdmi_wrn("aw phy check clk: %dHz is match in [%dHz-%dHz] and change use: %dHz\n",
			clk, mpll_table[i].clock, mpll_table[i + 1].clock, ref_clk);
		goto clk_cfg;
	}

clk_cfg:
	for (i = 0; i < mpll_size; i++) {
		if (ref_clk != mpll_table[i].clock)
			continue;

		if (ref_clk > 340000)
			reg->phy_ctl6.bits.switch_tmdsclk_div0 = 1;
		else
			reg->phy_ctl6.bits.switch_tmdsclk_div0 = 0;

		reg->pll_ctl0.dwval = mpll_table[i].mpll[index].data1;
		reg->pll_ctl1.dwval = mpll_table[i].mpll[index].data2;
		reg->modulator_cfg0.dwval = mpll_table[i].mpll[index].data3;
		reg->modulator_cfg1.dwval = mpll_table[i].mpll[index].data4;

		hdmi_inf(" - refer clock: %dKHz, color bits: %d, repeat: %d\n",
				ref_clk, hdmi->ctrl.color_bit, hdmi->ctrl.pixel_rep);
		hdmi_inf("    - mpll: 0x%08x, 0x%08x, 0x%08x, 0x%08x\n",
				mpll_table[i].mpll[index].data1, mpll_table[i].mpll[index].data2,
				mpll_table[i].mpll[index].data3, mpll_table[i].mpll[index].data4);
	}
	return 0;
}

int _aw_phy_config_drive(void)
{
	struct dwqp_hdmi_s  *hdmi  = dwqp_get_hdmi();
	struct aw_phy_drive *table = aw_phy.drive;
	u32 clock = hdmi->ctrl.tmds_clock, i = 0, reg_val = 0;
	INIT_PLAT_REG(reg);

	for (i = 0; i < aw_phy.drive_size; i++) {
		if (table[i].min_clk == table[i].max_clk) {
			if (clock != table[i].min_clk)
				continue;
		} else {
			if (clock < table[i].min_clk)
				continue;
			if (clock >= table[i].max_clk)
				continue;
		}

		hdmi_inf("[aw phy]\n");
		hdmi_inf(" - refer clock: %dKHz. [%dKHz~%dKHz]\n",
				clock, table[i].min_clk, table[i].max_clk);
		hdmi_inf("    - drive: 0x%08x, 0x%08x, 0x%08x, 0x%08x\n",
				table[i].drive_data1, table[i].drive_data2,
				table[i].drive_data3, table[i].drive_data4);

		/* only replace bit[0:21] */
		reg_val = reg->phy_ctl1.dwval & 0xFFC00000;
		reg->phy_ctl1.dwval = reg_val | table[i].drive_data1;

		/* only replace bit[0:23] */
		reg_val = reg->phy_ctl2.dwval & 0xFF000000;
		reg->phy_ctl2.dwval = reg_val | table[i].drive_data2;

		/* replace dwval */
		reg->phy_ctl3.dwval = table[i].drive_data3;

		/* replace dwval */
		reg->phy_ctl4.dwval = table[i].drive_data4;

		reg->phy_ctl5.bits.reg_p1opt = 0xF;

		/* need enable res config */
		if (table[i].res_value != 0) {
			reg->phy_ctl2.bits.reg_resdi = table[i].res_value;
			reg->phy_ctl5.bits.res_en = 1;
		} else {
			reg->phy_ctl5.bits.res_en = 0;
		}

		return 0;
	}

	hdmi_err("aw phy check clock %dHz unmatch in table!\n", clock);
	return -1;
}

int _aw_phy_hw_init(void)
{
	aw_phy_set_hpdrxsense(SHDMI_ENABLE);

	_aw_phy_reset();
	_aw_phy_set_mpll();
	_aw_phy_set_div();
	_aw_phy_set_clk();
	_aw_phy_enable();

	return 0;
}

int aw_phy_read(u8 offset, void *data)
{
	u32 *val = (u32 *)data;

	if (!val) {
		hdmi_err("check read point value is null\n");
		return -1;
	}

	*val = (u32)readl((volatile void __iomem *)(aw_phy.base_addr + offset));
	return 0;
}

int aw_phy_write(u8 offset, void *data)
{
	u32 *val = (u32 *)data;

	if (!val) {
		hdmi_err("check read point value is null\n");
		return -1;
	}
	writel(*val, (volatile void __iomem *)(aw_phy.base_addr + offset));
	return 0;
}

int aw_phy_disconfig(void)
{
	_aw_phy_reset();
	return 0;
}

int aw_phy_config(void)
{
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	int ret = 0;
	INIT_PLAT_REG(reg);

	_aw_phy_control_mpll(SHDMI_DISABLE);

	/* config drive */
	_aw_phy_config_drive();
	/* config mpll */
	_aw_phy_config_mpll();

	_aw_phy_control_mpll(SHDMI_ENABLE);

	/* enable */
	ret = _aw_phy_enable();
	if (ret < 0) {
		hdmi_err("aw phy enable failed!\n");
		return -1;
	}

	if (hdmi->ctrl.color_bit == eDWQP_COLOR_BIT10) {
		if (hdmi->ctrl.color_fmt != eDWQP_COLOR_FMT_YCC422) {
			reg->pll_ctl0.bits.bypass_clrdpth = 1;
			reg->pll_ctl0.bits.clr_dpth = 1;
			reg->pll_ctl0.bits.div2_ckbit = 1;
			reg->pll_ctl0.bits.div2_cktmds = 1;
		}
		if (hdmi->ctrl.color_fmt == eDWQP_COLOR_FMT_YCC420)
			reg->pll_ctl0.bits.div_pre = 1;
	}

	return 0;
}

int aw_phy_reset(void)
{
	_aw_phy_reset();
	return 0;
}

int aw_phy_resume(void)
{
	int ret = 0;

	/* close phy and mpLL */
	_aw_phy_reset();

	/* mpll configuration */
	_aw_phy_set_mpll();

	/* Frequency division configuration */
	_aw_phy_set_div();

	/* clk configuration */
	_aw_phy_set_clk();

	/* enable */
	ret = _aw_phy_enable();
	if (ret < 0)
		hdmi_err("[%s]: phy enable failed!\n", __func__);
	return ret;
}

void aw_phy_set_hpdrxsense(u8 en)
{
	INIT_PLAT_REG(reg);

	reg->phy_ctl5.bits.en_hpdrxsense = en;
}

u8 aw_phy_get_hpd(void)
{
	INIT_PLAT_REG(reg);

	return reg->phy_pll_sts.bits.phy_hpdo_status ? 1 : 0;
}

ssize_t aw_phy_dump(char *buf)
{
	ssize_t n = 0;
	INIT_PLAT_REG(reg);

	n += sprintf(buf + n, "\n[aw phy]\n");
	n += sprintf(buf + n, "|  name | DATAN | DATAP | CLKN | CLKP | HPD | SCL | SDA | CEC | RESDO2D | RXSENSE |   PLL  |\n");
	n += sprintf(buf + n, "|-------+-------+-------+------+------+-----+-----+-----+-----+---------+---------+--------|\n");
	n += sprintf(buf + n, "| state |  0x%X  |  0x%X  |  0x%X |  0x%X |  %s  |  %s  |  %s  |  %s  |  0x%-4X |    %s    | %6s |\n",
		reg->phy_pll_sts.bits.phy_cdetn_status, reg->phy_pll_sts.bits.phy_cdetp_status,
		reg->phy_pll_sts.bits.phy_cdetnck_status, reg->phy_pll_sts.bits.phy_cdetpck_status,
		reg->phy_pll_sts.bits.phy_hpdo_status ? "H" : "L",
		reg->phy_pll_sts.bits.phy_sclo_status ? "H" : "L",
		reg->phy_pll_sts.bits.phy_sdao_status ? "H" : "L",
		reg->phy_pll_sts.bits.phy_ceco_status ? "H" : "L",
		reg->phy_pll_sts.bits.phy_resdo2d_status,
		reg->phy_pll_sts.bits.rxsense_pre ? "H" : "L",
		reg->phy_pll_sts.bits.pll_lock_status ? "lock" : "unlock");
	n += sprintf(buf + n, " - drive: 0x%08X - 0x%08X - 0x%08X - 0x%08X - 0x%08X\n",
		reg->phy_ctl1.dwval, reg->phy_ctl2.dwval, reg->phy_ctl3.dwval,
		reg->phy_ctl4.dwval, reg->phy_ctl5.dwval);

	return n;
}

int aw_phy_init(void)
{
	int ret = 0, i = 0;
	u32 *tmp_buf = NULL, tmp_size = 0;
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	struct device_node *hdmi_node = hdmi->dev->of_node;

	for (i = 0; i < ARRAY_SIZE(phy_plat); i++) {
		if (hdmi->plat_id == phy_plat[i]->plat_id) {
			aw_phy.plat_data = phy_plat[i];
			break;
		}
	}

	if (IS_ERR_OR_NULL(aw_phy.plat_data)) {
		hdmi_err("aw phy get plat[%d] data failed!\n", hdmi->plat_id);
		return -1;
	}

	aw_phy.base_addr = (uintptr_t __force)ioremap(aw_phy.plat_data->reg_addr,
			aw_phy.plat_data->reg_size);
	if (!aw_phy.base_addr) {
		hdmi_err("aw phy addr 0x%lx remap failed!\n", aw_phy.plat_data->reg_addr);
		return -1;
	}

	if (!hdmi->sw_init)
		_aw_phy_hw_init();

	/* get phy drive when dts is config */
	tmp_size = of_property_count_elems_of_size(hdmi_node, "aw_phy", sizeof(u32));
	if (tmp_size <= 0) {
		hdmi_inf("aw phy not get table from dts, use default\n");
		goto use_def;
	}

	aw_phy.drive_size = tmp_size / AW_PHY_DRIVE_PARAMS_NUM;

	tmp_buf = kmalloc(aw_phy.drive_size * sizeof(struct aw_phy_drive),
			GFP_KERNEL | __GFP_ZERO);
	if (!tmp_buf) {
		hdmi_err("aw phy alloc buffer failed\n");
		goto use_def;
	}

	ret = of_property_read_u32_array(hdmi_node, "aw_phy", tmp_buf, tmp_size);
	if (ret < 0) {
		hdmi_err("aw phy get dts table value failed\n");
		goto use_def;
	}

	aw_phy.drive = (struct aw_phy_drive *)tmp_buf;
	goto info_dump;

use_def:
	shdmi_free_point(tmp_buf);

	aw_phy.drive      = aw_phy.plat_data->def_drive;
	aw_phy.drive_size = aw_phy.plat_data->def_drive_size;

info_dump:
	hdmi_inf("[aw phy drive]\n");
	for (i = 0; i < aw_phy.drive_size; i++) {
		hdmi_inf(" - [%06d ~ %06d]: 0x%08x, 0x%08x, 0x%08x, 0x%08x\n",
			aw_phy.drive[i].min_clk, aw_phy.drive[i].max_clk,
			aw_phy.drive[i].drive_data1, aw_phy.drive[i].drive_data2,
			aw_phy.drive[i].drive_data3, aw_phy.drive[i].drive_data4);
	}
	return 0;
}
