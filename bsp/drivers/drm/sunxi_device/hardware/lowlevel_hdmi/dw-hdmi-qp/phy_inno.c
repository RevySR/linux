/* SPDX-License-Identifier: GPL-2.0-or-later */
/*******************************************************************************
 * Allwinner SoCs hdmi2.0 driver.
 *
 * Copyright (C) 2016 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#include <sunxi-sid.h>
#include <linux/delay.h>

#include "dwqp_dev.h"
#include "phy_inno.h"

#define _INNO_FPGA	(1)

#define _get_b1(x) shdmi_dw2byte(x, 0)
#define _get_b2(x) shdmi_dw2byte(x, 1)
#define _get_b3(x) shdmi_dw2byte(x, 2)
#define _get_b4(x) shdmi_dw2byte(x, 3)

#define INNOPHY_CTRL_REG_00					(0x00)
	#define INNOPHY_SWRST_ANALOG					(BIT(7))
	#define INNOPHY_SWRST_DIGITAL					(BIT(6))
#define INNOPHY_CTRL_REG_01					(0x02)
	#define INNOPHY_DATA_SYNC_EN					(BIT(0))
#define INNOPHY_PLL_REG_A0					(0xA0)
	#define INNOPHY_PREPLL_POWER					(BIT(0))
	#define INNOPHY_PIXEL_CLK_BYP					(BIT(1))
#define INNOPHY_PLL_REG_A1					(0xA1)
	#define INNOPHY_PREPLL_PREDIV					((u32)GENMASK(5, 0))
#define INNOPHY_PLL_REG_A2					(0xA2)
	#define INNOPHY_PREPLL_SSC_MODE					(BIT(7))
	#define INNOPHY_PREPLL_SSC_EN					(BIT(6))
	#define INNOPHY_PREPLL_FRADIV_EN				((u32)GENMASK(5, 4))
	#define INNOPHY_PREPLL_FBDIV1					((u32)GENMASK(3, 0))
#define INNOPHY_PLL_REG_A3					(0xA3)
	#define INNOPHY_PREPLL_FBDIV0					((u32)GENMASK(7, 0))
#define INNOPHY_PLL_REG_A4					(0xA4)
	#define INNOPHY_PREPLL_LINKTMDS_CLKDIV			((u32)GENMASK(5, 4))
	#define INNOPHY_PREPLL_LINK_CLKDIV				((u32)GENMASK(3, 2))
	#define INNOPHY_PREPLL_TMDS_CLKDIV				((u32)GENMASK(1, 0))
#define INNOPHY_PLL_REG_A5					(0xA5)
	#define INNOPHY_PRE_MAIN_CLKDIV					((u32)GENMASK(6, 5))
	#define INNOPHY_PRE_AUX_CLKDIV					((u32)GENMASK(4, 0))
#define INNOPHY_PLL_REG_A6					(0xA6)
	#define INNOPHY_REP_CLKDIV						((u32)GENMASK(6, 5))
	#define INNOPHY_PIXEL_CLKDIV					((u32)GENMASK(4, 0))
#define INNOPHY_PLL_REG_A9					(0xA9)
	#define INNOPHY_PREPLL_LOCK_STA					(BIT(0))
#define INNOPHY_PLL_REG_AA					(0xAA)
	#define INNOPHY_POSETPLL_POSTDIV_EN				((u32)GENMASK(3, 2))
	#define INNOPHY_POSTPLL_POWER					(BIT(0))
#define INNOPHY_PLL_REG_AB					(0xAB)
	#define INNOPHY_POSTPLL_PREDIV					((u32)GENMASK(4, 0))
#define INNOPHY_PLL_REG_AC					(0xAC)
	#define INNOPHY_POSTPLL_FBDIV0					((u32)GENMASK(7, 0))
#define INNOPHY_PLL_REG_AD					(0xAD)
	#define INNOPHY_POSTPLL_FBDIV1					(BIT(4))
	#define INNOPHY_LINKCLK_SEL						(BIT(3))
	#define INNOPHY_POSTPLL_POSTDIV					((u32)GENMASK(2, 0))
#define INNOPHY_PLL_REG_AF					(0xAF)
	#define INNOPHY_POSTPLL_LOCK_STA				(BIT(0))
#define INNOPHY_DR_REG_B0					(0xB0)
	#define INNOPHY_BIAS_EN							(BIT(2))
	#define INNOPHY_RES_SEL							(BIT(1))
#define INNOPHY_DR_REG_B2					(0xB2)
	#define INNOPHY_DRV_CLK_EN						(BIT(3))
	#define INNOPHY_DRV_CH2_EN						(BIT(2))
	#define INNOPHY_DRV_CH1_EN						(BIT(1))
	#define INNOPHY_DRV_CH0_EN						(BIT(0))
#define INNOPHY_DR_REG_B3					(0xB3)
	#define INNOPHY_POST_PEMP_CLK					((u32)GENMASK(7, 4))
	#define INNOPHY_PRE_PEMP_CLK					((u32)GENMASK(2, 0))
#define INNOPHY_DR_REG_B4					(0xB4)
	#define INNOPHY_CH2_BIST_EN						(BIT(6))
	#define INNOPHY_CH1_BIST_EN						(BIT(5))
	#define INNOPHY_CH0_BIST_EN						(BIT(4))
	#define INNOPHY_CLK_EN_LDO						(BIT(3))
	#define INNOPHY_CH2_EN_LDO						(BIT(2))
	#define INNOPHY_CH1_EN_LDO						(BIT(1))
	#define INNOPHY_CH0_EN_LDO						(BIT(0))
#define INNOPHY_DR_REG_B5					(0xB5)
	#define INNOPHY_VLEVEL_CLK						((u32)GENMASK(4, 0))
#define INNOPHY_DR_REG_B6					(0xB6)
	#define INNOPHY_VLEVEL_CH2						((u32)GENMASK(4, 0))
#define INNOPHY_DR_REG_B7					(0xB7)
	#define INNOPHY_VLEVEL_CH1						((u32)GENMASK(4, 0))
#define INNOPHY_DR_REG_B8					(0xB8)
	#define INNOPHY_VLEVEL_CH0						((u32)GENMASK(4, 0))
#define INNOPHY_DR_REG_B9					(0xB9)
	#define INNOPHY_CH2_EN_LDO_CUR					(BIT(2))
	#define INNOPHY_CH1_EN_LDO_CUR					(BIT(1))
	#define INNOPHY_CH0_EN_LDO_CUR					(BIT(0))
#define INNOPHY_DR_REG_BB					(0xBB)
	#define INNOPHY_POST_PEMP_CH2					((u32)GENMASK(7, 4))
	#define INNOPHY_PRE_PEMP_CH2					((u32)GENMASK(2, 0))
#define INNOPHY_DR_REG_BC					(0xBC)
	#define INNOPHY_POST_PEMP_CH1					((u32)GENMASK(7, 4))
	#define INNOPHY_PRE_PEMP_CH1					((u32)GENMASK(2, 0))
#define INNOPHY_DR_REG_BD					(0xBD)
	#define INNOPHY_POST_PEMP_CH0					((u32)GENMASK(7, 4))
	#define INNOPHY_PRE_PEMP_CH0					((u32)GENMASK(2, 0))
#define INNOPHY_DR_REG_BE					(0xBE)
	#define INNOPHY_SERI_CH2_EN						(BIT(6))
	#define INNOPHY_SERI_CH1_EN						(BIT(5))
	#define INNOPHY_SERI_CH0_EN						(BIT(4))
#define INNOPHY_DR_REG_BF					(0xBF)
	#define INNOPHY_BIAS_STEP_CLK					((u32)GENMASK(7, 4))
	#define INNOPHY_BIAS_STEP_CH2					((u32)GENMASK(3, 0))
#define INNOPHY_DR_REG_C0					(0xC0)
	#define INNOPHY_BIAS_STEP_CH1					((u32)GENMASK(7, 4))
	#define INNOPHY_BIAS_STEP_CH0					((u32)GENMASK(3, 0))
#define INNOPHY_DR_REG_C5					(0xC5)
	#define INNOPHY_TERRES_CAL_BYP					(BIT(7))
	#define INNOPHY_RES_CALI_CLKDIV_14_8			((u32)GENMASK(6, 0))
#define INNOPHY_DR_REG_C6					(0xC6)
	#define INNOPHY_RES_CALI_CLKDIV_7_0				((u32)GENMASK(7, 0))
#define INNOPHY_DR_REG_C7					(0xC7)
	#define INNOPHY_CLK_EN_TERRES_CAL				(BIT(7))
	#define INNOPHY_CH2_EN_TERRES_CAL				(BIT(6))
	#define INNOPHY_CH1_EN_TERRES_CAL				(BIT(5))
	#define INNOPHY_CH0_EN_TERRES_CAL				(BIT(4))
	#define INNOPHY_TERRES_VAL						((u32)GENMASK(2, 1))
#define INNOPHY_DR_REG_C8					(0xC8)
	#define INNOPHY_CLK_RES_DIV						((u32)GENMASK(5, 0))
#define INNOPHY_DR_REG_C9					(0xC9)
	#define INNOPHY_CH2_RES_DIV						((u32)GENMASK(5, 0))
#define INNOPHY_DR_REG_CA					(0xCA)
	#define INNOPHY_CH1_RES_DIV						((u32)GENMASK(5, 0))
#define INNOPHY_DR_REG_CB					(0xCB)
	#define INNOPHY_CH0_RES_DIV						((u32)GENMASK(5, 0))
#define INNOPHY_RXSENSE_REG_CC				(0xCC)
	#define INNOPHY_CLK_EN_RXSENSE					(BIT(3))
	#define INNOPHY_CH2_EN_RXSENSE					(BIT(2))
	#define INNOPHY_CH1_EN_RXSENSE					(BIT(1))
	#define INNOPHY_CH0_EN_RXSENSE					(BIT(0))
#define INNOPHY_RXSENSE_REG_CD				(0xCD)
	#define INNOPHY_CLK_RXSEN_STA					((u32)GENMASK(7, 6))
	#define INNOPHY_CH2_RXSEN_STA					((u32)GENMASK(5, 4))
	#define INNOPHY_CH1_RXSEN_STA					((u32)GENMASK(3, 2))
	#define INNOPHY_CH0_RXSEN_STA					((u32)GENMASK(1, 0))
	#define INNOPHY_ALL_RXSENSE_STA					((u32)GENMASK(7, 0))
#define INNOPHY_PLLFRA_REG_D1				(0xD1)
	#define INNOPHY_PREPLL_FRADIV2					((u32)GENMASK(7, 0))
#define INNOPHY_PLLFRA_REG_D2				(0xD2)
	#define INNOPHY_PREPLL_FRADIV1					((u32)GENMASK(7, 0))
#define INNOPHY_PLLFRA_REG_D3				(0xD3)
	#define INNOPHY_PREPLL_FRADIV0					((u32)GENMASK(7, 0))

enum {
	INNO_DRIVE_VER0 = 0,
	INNO_DRIVE_VER1,
	INNO_DRIVE_VER2,
};

/**
 * @desc: struct inno_phy_mpll_s is inno phy mpll params
 * @tmds_clk: tmds clock. unit: KHz
 * @prepll_div:
 *  (prepll_fbdiv1 << 16) || (prepll_fbdiv0 << 8) || (prepll_prediv)
 * @prepll_clk_div:
 *  (prepll_tmdsclk_div << 16) || (prepll_linkclk_div << 8) || prepll_linktmdsclk_div
 * @prepll_clk_div1:
 *  (prepll_auxclk_div << 8) || prepll_mainclk_div
 * @prepll_clk_div2:
 *  (pix_clk_bp << 16)|| (prepll_pixclk_div << 8) || prepll_reclk_div
 * @prepll_fra:
 *  (prepll_fra_ctl << 24) || (prepll_fra_div0 << 16) || (prepll_fra_div1 << 8) || (prepll_fra_div2)
 * @postpll:
 *  (postdiv_en << 24) || (postpll_fbdiv0 << 16) || (postpll_fbdiv1 << 8) || postpll_pred_div
 * @postpll_postdiv:
 */
struct inno_phy_mpll_s {
	u32 tmds_clk;
	u32 prepll_div;
	u32 prepll_clk_div;
	u32 prepll_clk_div1;
	u32 prepll_clk_div2;
	u32 prepll_fra;
	u32 postpll;
	u8  postpll_postdiv ;
};

struct inno_phy_drive_s {
	u32 min_clk; /* min tmds clock, KHz */
	u32 max_clk; /* max tmds clock, KHz */
	u32 cur_bias;
	u32 vlevel;
	u32 pre_empl;
	u32 post_empl;
};

static DECLARE_WAIT_QUEUE_HEAD(phy_wq);

struct dwqp_inno_phy_s {
	uintptr_t       phy_addr;
	unsigned int    offset;
	unsigned int    plat_id;
	unsigned char   check_ver;
	struct inno_phy_mpll_s  *mpll_rep0;
	unsigned int mpll_rep0_size;
	struct inno_phy_mpll_s  *mpll_rep1;
	unsigned int mpll_rep1_size;
	struct inno_phy_drive_s *drive_ver0;
	unsigned int drive_ver0_size;
	struct inno_phy_drive_s *drive_ver1;
	unsigned int drive_ver1_size;
	struct inno_phy_drive_s *drive_ver2;
	unsigned int drive_ver2_size;
	struct inno_phy_drive_s *drive_tbl;
	unsigned int drive_size;
	unsigned int drive_ver;
	struct i2c_adapter *adap;
};

/**
 * @desc: default inno phy table. applicable to A/T527 A or B Board
 */
static struct inno_phy_drive_s sun55i_drive0[] = {
	{ 25200, 160000, 0x00020202, 0x1c1c1c1c, 0x00000000, 0x00000000}, /* [ 25200, 160000) */
	{160000, 300000, 0x02060708, 0x1c1c1c1c, 0x00000000, 0x03030300}, /* [160000, 300000) */
	{300000, 600000, 0x020f0f0f, 0x1c1c1c1c, 0x00000000, 0x03030300}, /* [300000, 600000) */
};

static struct inno_phy_drive_s sun55i_drive1[] = {
	{ 25200, 160000, 0x01000102, 0x1c1c1c1c, 0x00000000, 0x02020200}, /* [ 25200, 160000) */
	{160000, 300000, 0x01040506, 0x1c1c1c1c, 0x00000000, 0x03030300}, /* [240000, 300000) */
	{300000, 600000, 0x010f0f0f, 0x1c1c1c1c, 0x00000000, 0x00000000}, /* [300000, 600000) */
};

static struct inno_phy_drive_s sun55i_drive2[] = {
	{ 25200, 160000, 0x01010102, 0x1c1c1c1c, 0x00000000, 0x00000000}, /* [ 25200, 160000) */
	{160000, 300000, 0x01020304, 0x1c1c1c1c, 0x00000000, 0x05050500}, /* [160000, 300000) */
	{300000, 600000, 0x010e0f0f, 0x1c1c1c1c, 0x00000000, 0x00000000}, /* [300000, 600000) */
};

static struct inno_phy_mpll_s sun55i_mpll0[] = {
/* tmds clk */
	{25200,  0x00002a01, 0x00010103, 0x00000103, 0x00000403, 0x03000000, 0x03280000, 0x03},
	{27000,  0x00002801, 0x00010103, 0x00000103, 0x00000403, 0x03000000, 0x03280001, 0x03},
	{33750,  0x00003601, 0x00020202, 0x00000603, 0x00000403, 0x03000000, 0x03280000, 0x03},
	{36000,  0x00002401, 0x00010102, 0x00000101, 0x00000403, 0x03000000, 0x03280001, 0x03},
	{37125,  0x00006301, 0x00030301, 0x00000102, 0x00000403, 0x03000000, 0x03500004, 0x01},
	{40000,  0x00002801, 0x00010102, 0x00000101, 0x00000403, 0x03000000, 0x03140001, 0x01},
	{46406,  0x00006301, 0x00030301, 0x00000102, 0x00000403, 0x03000000, 0x03500004, 0x01},
	{65000,  0x00004101, 0x00010102, 0x00000101, 0x00000403, 0x03000000, 0x03140001, 0x01},
	{68250,  0x00005b01, 0x00030300, 0x00000102, 0x00000403, 0x03000000, 0x03140001, 0x01},
	{71000,  0x00004701, 0x00010102, 0x00000101, 0x00000403, 0x03000000, 0x03140001, 0x01},
	{72000,  0x00002401, 0x00000002, 0x00000101, 0x00000202, 0x03000000, 0x03140001, 0x01},
	{74250,  0x00002801, 0x00010103, 0x00000103, 0x00000403, 0x03000000, 0x03280001, 0x03},
	//{74250,  0x00003701, 0x00000003, 0x00000103, 0x00000202, 0x03000000, 0x03140001, 0x01},
	{75000,  0x00003201, 0x00020200, 0x00000100, 0x00000403, 0x03000000, 0x030a0001, 0x00},
	{79500,  0x00003501, 0x00020200, 0x00000100, 0x00000403, 0x03000000, 0x030a0001, 0x00},
	{85500,  0x00003901, 0x00020200, 0x00000100, 0x00000403, 0x03000000, 0x030a0001, 0x00},
	{88750,  0x00002c01, 0x00000002, 0x00000101, 0x00000202, 0x00000060, 0x03140001, 0x01},
	{92813,  0x00006301, 0x00020201, 0x00000102, 0x00000403, 0x03000000, 0x03140001, 0x01},
	{101000, 0x00006501, 0x00010102, 0x00000101, 0x00000403, 0x03000000, 0x030a0001, 0x00},
	{108000, 0x00002401, 0x00010100, 0x00000100, 0x00000202, 0x03000000, 0x030a0001, 0x00},
	{119000, 0x00007701, 0x00010102, 0x00000101, 0x00000403, 0x03000000, 0x030a0001, 0x00},
	{119000, 0x00007701, 0x00010102, 0x00000603, 0x00000202, 0x03555515, 0x030a0000, 0x00},
	{148500, 0x00006301, 0x00010101, 0x00000102, 0x00000202, 0x03000000, 0x030a0001, 0x00},
	{148500, 0x00006301, 0x00010101, 0x00000102, 0x00000202, 0x03000000, 0x030a0001, 0x00},
	{154000, 0x00004d01, 0x00000002, 0x00000101, 0x00000202, 0x03000000, 0x030a0001, 0x00},
	{185625, 0x00006301, 0x00010101, 0x00000102, 0x00000202, 0x03000000, 0x030a0001, 0x00},
	{234000, 0x00007501, 0x00000002, 0x00000303, 0x00000202, 0x03000000, 0x030a0000, 0x00},
	{297000, 0x00006301, 0x00000001, 0x00000102, 0x00000101, 0x03000000, 0x03140002, 0x00},
	{297000, 0x00006301, 0x00000001, 0x00000102, 0x00000101, 0x03000000, 0x03140002, 0x00},
	{312250, 0x00006801, 0x00000001, 0x00000403, 0x00000101, 0x00555515, 0x030a0000, 0x00},
	{371250, 0x00007B01, 0x00000201, 0x00000103, 0x00000101, 0x000000C0, 0x000a0002, 0x00},
	{594000, 0x00006301, 0x00000200, 0x00000100, 0x00000101, 0x03000000, 0x00140004, 0x00},
	{594000, 0x00006301, 0x00000200, 0x00000100, 0x00000101, 0x03000000, 0x00140004, 0x00}
};

static struct inno_phy_mpll_s sun55i_mpll1[] = {

};

static struct dwqp_inno_phy_s sun55i_phy = {
	.offset    = 0x10000,
	.plat_id   = eHDMI_SUN55IW7P1,
	.check_ver = true,
	.mpll_rep0 = sun55i_mpll0,
	.mpll_rep0_size = ARRAY_SIZE(sun55i_mpll0),
	.mpll_rep1 = sun55i_mpll1,
	.mpll_rep1_size = ARRAY_SIZE(sun55i_mpll1),
	.drive_ver0 = sun55i_drive0,
	.drive_ver0_size = ARRAY_SIZE(sun55i_drive0),
	.drive_ver1 = sun55i_drive1,
	.drive_ver1_size = ARRAY_SIZE(sun55i_drive1),
	.drive_ver2 = sun55i_drive2,
	.drive_ver2_size = ARRAY_SIZE(sun55i_drive2),
};

static struct dwqp_inno_phy_s *inno_plat[] = {
	&sun55i_phy,
};

struct dwqp_inno_phy_s  *inno_phy;

#if _INNO_FPGA
#define _INNO_SLAVE_ADDR1	(0x46)
#define _INNO_SLAVE_ADDR2	(0x56)
#define _INNO_PHY_I2C_NUM	(2)

int _inno_fpga_init(void)
{
	inno_phy->adap = i2c_get_adapter(_INNO_PHY_I2C_NUM);
	if (!inno_phy->adap) {
		hdmi_err("inno phy fpga not get adap when num: %d\n", _INNO_PHY_I2C_NUM);
		return -1;
	}

	return 0;
}

u8 _inno_fpga_read(u16 slave, u8 addr, u8 mask)
{
	struct i2c_msg msgs[2];
	u8 data;
	int ret = 0;

	if (IS_ERR_OR_NULL(inno_phy->adap)) {
		inno_phy->adap = i2c_get_adapter(_INNO_PHY_I2C_NUM);
		if (IS_ERR_OR_NULL(inno_phy->adap))
			return 0;
	}

	msgs[0].addr  = slave;
	msgs[0].flags = 0;
	msgs[0].len   = 0x1;
	msgs[0].buf   = &addr;

	msgs[1].addr  = slave;
	msgs[1].flags = I2C_M_RD;
	msgs[1].len   = 0x1;
	msgs[1].buf   = &data;
	ret = i2c_transfer(inno_phy->adap, msgs, ARRAY_SIZE(msgs));
	if (ret != ARRAY_SIZE(msgs))
		hdmi_err("inno read slave: 0x%x addr: 0x%x failed.\n", slave, addr);

	return (data & mask) >> ((u8)ffs(mask) - 1);
}

void _inno_fpga_write(u16 slave, u8 addr, u8 mask, u8 val)
{
	struct i2c_msg msgs[1];
	u8 data[2];
	int ret = 0;

	if (IS_ERR_OR_NULL(inno_phy->adap)) {
		inno_phy->adap = i2c_get_adapter(_INNO_PHY_I2C_NUM);
		if (IS_ERR_OR_NULL(inno_phy->adap))
			return;
	}

	data[0] = addr;
	data[1] = _inno_fpga_read(slave, addr, 0xFF);
	data[1] &= ~(mask);
	data[1] |= (mask & (val << ((u8)ffs(mask) - 1)));

	msgs[0].addr  = slave;
	msgs[0].flags = 0;
	msgs[0].len   = 0x2;
	msgs[0].buf   = data;
	ret = i2c_transfer(inno_phy->adap, msgs, ARRAY_SIZE(msgs));
	if (ret != ARRAY_SIZE(msgs))
		hdmi_err("inno write slave: 0x%x addr: 0x%x failed.\n", slave, addr);
}

void _inno_write46(u8 addr, u8 mask, u8 val)
{
	_inno_fpga_write(_INNO_SLAVE_ADDR1, addr, mask, val);
}

u8 _inno_read46(u8 addr, u8 mask)
{
	return _inno_fpga_read(_INNO_SLAVE_ADDR1, addr, mask);
}

void _inno_write(u32 addr, u8 mask, u8 val)
{
	_inno_fpga_write(_INNO_SLAVE_ADDR2, addr, mask, val);
}

u32 _inno_read(u32 addr, u8 mask)
{
	return _inno_fpga_read(_INNO_SLAVE_ADDR2, addr, mask);
}

void _inno_fpga_config_part1(void)
{
	_inno_write46(0x00, 0xFF, 0x43);
	_inno_write46(0x00, 0xFF, 0x03);
	_inno_write46(0x00, 0xFF, 0x43);
	_inno_write46(0x00, 0xFF, 0x63);
}

void _inno_fpga_config_part2(void)
{
	_inno_write46(0x9F, 0xFF, 0x06);
	_inno_write46(0xA7, 0xFF, 0x02);
	_inno_write46(0xC9, 0xFF, 0x04);
	_inno_write46(0x00, 0xFF, 0x61);
	_inno_write46(0xCE, 0xFF, 0x00);
	_inno_write46(0xCE, 0xFF, 0x01);
}
#else
static void _inno_write(u32 addr, u8 mask, u8 val)
{
	dwqp_mask_writeb((inno_phy->offset + addr), mask, val);
}

static u32 _inno_read(u32 addr, u8 mask)
{
	return dwqp_mask_readb((inno_phy->offset + addr), mask);
}
#endif /* _INNO_FPGA */

static void _inno_phy_update_drive_ver(unsigned int plat_id)
{
	unsigned int id =0;
	unsigned int version = 0;

#if 0
	id = sunxi_get_soc_markid();
	version = sunxi_get_soc_ver();
#endif

	if (plat_id == eHDMI_SUN55IW3P1) {
		if (version < 0x2) {
			inno_phy->drive_ver = INNO_DRIVE_VER0;
		} else {
			if ((id == 0x5000) || (id == 0x5100) || (id == 0x5500) ||
				(id == 0x5700) || (id == 0x5f00) || (id == 0x5f10) ||
				(id == 0x5f30)) {
				inno_phy->drive_ver = INNO_DRIVE_VER1;
			} else {
				inno_phy->drive_ver = INNO_DRIVE_VER2;
			}
		}
	}
}

static struct inno_phy_mpll_s *_inno_phy_get_mpll_params(void)
{
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	struct inno_phy_mpll_s *phy_mpll = NULL;
	int size = 0, index = 0;
	u32 ref_clk = 0x0, tmds_clk = hdmi->ctrl.tmds_clock;

	phy_mpll = inno_phy->mpll_rep0;
	size = inno_phy->mpll_rep0_size;

	/* check min clock */
	if (tmds_clk < phy_mpll[0].tmds_clk) {
		ref_clk = phy_mpll[0].tmds_clk;
		hdmi_wrn("raw clock is %ukHz, change use min ref clock %ukHz\n",
			tmds_clk, ref_clk);
		goto clk_cfg;
	}

	/* check max clock */
	if (tmds_clk > phy_mpll[size - 1].tmds_clk) {
		ref_clk = phy_mpll[size - 1].tmds_clk;
		hdmi_wrn("raw clock is %ukHz, change use max ref clock %ukHz\n",
			tmds_clk, ref_clk);
		goto clk_cfg;
	}

	for (index = 0; index < size; index++) {
		/* check clock is match in table */
		if (tmds_clk == phy_mpll[index].tmds_clk) {
			ref_clk = phy_mpll[index].tmds_clk;
			goto clk_cfg;
		}
		/* check clock is match in table */
		if (tmds_clk == phy_mpll[index + 1].tmds_clk) {
			ref_clk = phy_mpll[index + 1].tmds_clk;
			goto clk_cfg;
		}
		/* clock unmatch and use near clock */
		if ((tmds_clk > phy_mpll[index].tmds_clk) &&
				(tmds_clk < phy_mpll[index + 1].tmds_clk)) {
			/* clock unmatch and use near clock */
			if ((tmds_clk - phy_mpll[index].tmds_clk) >
					(phy_mpll[index + 1].tmds_clk - tmds_clk))
				ref_clk = phy_mpll[index + 1].tmds_clk;
			else
				ref_clk = phy_mpll[index].tmds_clk;

			hdmi_inf("raw clock is %ukHz, change use near ref clock %ukHz\n",
				tmds_clk, ref_clk);
			goto clk_cfg;
		}
	}
	hdmi_err("inno phy clock %uHz auto approach mode failed!\n", tmds_clk);
	return NULL;

clk_cfg:
	for (index = 0; phy_mpll[index].tmds_clk != 0; index++) {
		if (ref_clk == phy_mpll[index].tmds_clk) {
			hdmi_trace("inno phy mpll use table[%d]\n", index);
			return &(phy_mpll[index]);
		}
	}
	hdmi_err("inno phy get mpll failed when tmds clock %dKHz, ref clock %dKHz\n",
			tmds_clk, ref_clk);
	return NULL;
}

static void _inno_phy_analog_rst(void)
{
	_inno_write(INNOPHY_CTRL_REG_00, INNOPHY_SWRST_ANALOG, 0x0);
	mdelay(10);
	_inno_write(INNOPHY_CTRL_REG_00, INNOPHY_SWRST_ANALOG, 0x1);
}

static void _inno_phy_digital_rst(void)
{
	_inno_write(INNOPHY_CTRL_REG_00, INNOPHY_SWRST_DIGITAL, 0x0);
	mdelay(10);
	_inno_write(INNOPHY_CTRL_REG_00, INNOPHY_SWRST_DIGITAL, 0x1);
}

static void _inno_phy_set_dirver(u8 state)
{
	_inno_write(INNOPHY_DR_REG_B2, INNOPHY_DRV_CLK_EN, state ? 1 : 0);
	_inno_write(INNOPHY_DR_REG_B2, INNOPHY_DRV_CH2_EN, state ? 1 : 0);
	_inno_write(INNOPHY_DR_REG_B2, INNOPHY_DRV_CH1_EN, state ? 1 : 0);
	_inno_write(INNOPHY_DR_REG_B2, INNOPHY_DRV_CH0_EN, state ? 1 : 0);
}

static void _inno_phy_set_serializer(u8 state)
{
	_inno_write(INNOPHY_DR_REG_BE, INNOPHY_SERI_CH0_EN, state ? 1 : 0);
	_inno_write(INNOPHY_DR_REG_BE, INNOPHY_SERI_CH1_EN, state ? 1 : 0);
	_inno_write(INNOPHY_DR_REG_BE, INNOPHY_SERI_CH2_EN, state ? 1 : 0);
}

static void _inno_phy_set_ldo(u8 state)
{
	_inno_write(INNOPHY_DR_REG_B4, INNOPHY_CLK_EN_LDO, state ? 1 : 0);
	_inno_write(INNOPHY_DR_REG_B4, INNOPHY_CH2_EN_LDO, state ? 1 : 0);
	_inno_write(INNOPHY_DR_REG_B4, INNOPHY_CH1_EN_LDO, state ? 1 : 0);
	_inno_write(INNOPHY_DR_REG_B4, INNOPHY_CH0_EN_LDO, state ? 1 : 0);

	if (inno_phy->check_ver) {
		if (inno_phy->drive_ver != INNO_DRIVE_VER0) {
			_inno_write(INNOPHY_DR_REG_B9, INNOPHY_CH2_EN_LDO_CUR, state ? 1 : 0);
			_inno_write(INNOPHY_DR_REG_B9, INNOPHY_CH1_EN_LDO_CUR, state ? 1 : 0);
			_inno_write(INNOPHY_DR_REG_B9, INNOPHY_CH0_EN_LDO_CUR, state ? 1 : 0);
		}
	}
}

static void _inno_phy_set_pll(u8 state)
{
	_inno_write(INNOPHY_PLL_REG_AA, INNOPHY_POSTPLL_POWER, state ? 0 : 1);
	_inno_write(INNOPHY_PLL_REG_A0, INNOPHY_PREPLL_POWER, state ? 0 : 1);
}

static void _inno_phy_set_rxsense(u8 state)
{
	_inno_write(INNOPHY_RXSENSE_REG_CC, INNOPHY_CLK_EN_RXSENSE, state ? 1 : 0);
	_inno_write(INNOPHY_RXSENSE_REG_CC, INNOPHY_CH2_EN_RXSENSE, state ? 1 : 0);
	_inno_write(INNOPHY_RXSENSE_REG_CC, INNOPHY_CH1_EN_RXSENSE, state ? 1 : 0);
	_inno_write(INNOPHY_RXSENSE_REG_CC, INNOPHY_CH0_EN_RXSENSE, state ? 1 : 0);
}

static void _inno_phy_set_bias_circuit(u8 state)
{
	_inno_write(INNOPHY_DR_REG_B0, INNOPHY_BIAS_EN, state ? 1 : 0);
}

static void _inno_phy_set_resistor(u8 state)
{
	_inno_write(INNOPHY_DR_REG_B0, INNOPHY_RES_SEL, state ? 1 : 0);

	if (inno_phy->check_ver) {
		if (inno_phy->check_ver != INNO_DRIVE_VER0) {
			/* 0x00000100 off  0x00000033 on */
			*((u32 *)((void *)inno_phy->phy_addr + 0x8004)) = 0x00000100;
		}
	}
}

static void _inno_phy_config_4k60(void)
{
	/**
	 * @desc: resistance config
	 * 0x00F0 -> 240 -> resistance = 24M / 240 = 100K
	 */
	_inno_write(INNOPHY_DR_REG_C6, INNOPHY_RES_CALI_CLKDIV_7_0,  0xF0);
	_inno_write(INNOPHY_DR_REG_C5, INNOPHY_RES_CALI_CLKDIV_14_8, 0x00);

	if (inno_phy->check_ver) {
		if (inno_phy->drive_ver == INNO_DRIVE_VER0) {
			_inno_write(INNOPHY_DR_REG_C8, INNOPHY_CLK_RES_DIV,   0x28);
			_inno_write(INNOPHY_DR_REG_C9, INNOPHY_CH2_RES_DIV, 0x28);
			_inno_write(INNOPHY_DR_REG_CA, INNOPHY_CH1_RES_DIV, 0x28);
			_inno_write(INNOPHY_DR_REG_CB, INNOPHY_CH0_RES_DIV, 0x28);
			hdmi_trace("inno phy config terres ndiv when phy version 0\n");
		}
	}

	/* config resistance 100 */
	_inno_write(INNOPHY_DR_REG_C7, INNOPHY_TERRES_VAL, 0);

	/* configure channel control register */
	_inno_write(INNOPHY_DR_REG_C7, INNOPHY_CH2_EN_TERRES_CAL, 1);
	_inno_write(INNOPHY_DR_REG_C7, INNOPHY_CH1_EN_TERRES_CAL, 1);
	_inno_write(INNOPHY_DR_REG_C7, INNOPHY_CH0_EN_TERRES_CAL, 1);

	/* config the calibration by pass */
	_inno_write(INNOPHY_DR_REG_C5, INNOPHY_TERRES_CAL_BYP, 1);
	udelay(5);
	_inno_write(INNOPHY_DR_REG_C5, INNOPHY_TERRES_CAL_BYP, 0);

	hdmi_trace("inno phy 594M resistance config done\n");
}

static void _inno_phy_config_4k30(void)
{
	if (inno_phy->drive_ver != INNO_DRIVE_VER1)
		return;

	/**
	 * @desc: resistance config
	 * 0x00F0 -> 240 -> resistance = 24M / 240 = 100K
	 */
	_inno_write(INNOPHY_DR_REG_C6, INNOPHY_RES_CALI_CLKDIV_7_0,  0xF0);
	_inno_write(INNOPHY_DR_REG_C5, INNOPHY_RES_CALI_CLKDIV_14_8, 0x00);

	/* config resistance 200 */
	_inno_write(INNOPHY_DR_REG_C7, INNOPHY_TERRES_VAL, 3);

	/* configure channel control register */
	_inno_write(INNOPHY_DR_REG_C7, INNOPHY_CH2_EN_TERRES_CAL, 1);
	_inno_write(INNOPHY_DR_REG_C7, INNOPHY_CH1_EN_TERRES_CAL, 1);
	_inno_write(INNOPHY_DR_REG_C7, INNOPHY_CH0_EN_TERRES_CAL, 1);

	/* config the calibration by pass */
	_inno_write(INNOPHY_DR_REG_C5, INNOPHY_TERRES_CAL_BYP, 1);
	udelay(5);
	_inno_write(INNOPHY_DR_REG_C5, INNOPHY_TERRES_CAL_BYP, 0);

	hdmi_trace("inno phy 297M resistance config done\n");
}

static int _inno_phy_mpll_config(void)
{
	struct inno_phy_mpll_s *mpll = NULL;

	mpll = _inno_phy_get_mpll_params();
	if (!mpll) {
		hdmi_err("inno phy con not get mpll table\n");
		return -1;
	}

	/* Resistance Calibration */
	if (mpll->tmds_clk == 594000)
		_inno_phy_config_4k60();
	if (mpll->tmds_clk == 297000)
		_inno_phy_config_4k30();

	_inno_write(INNOPHY_PLL_REG_A1, INNOPHY_PREPLL_PREDIV,
				_get_b1(mpll->prepll_div));
	_inno_write(INNOPHY_PLL_REG_A3, INNOPHY_PREPLL_FBDIV0,
				_get_b2(mpll->prepll_div));
	_inno_write(INNOPHY_PLL_REG_A2, INNOPHY_PREPLL_FBDIV1,
				_get_b3(mpll->prepll_div));

	_inno_write(INNOPHY_PLL_REG_A4, INNOPHY_PREPLL_LINKTMDS_CLKDIV,
				_get_b1(mpll->prepll_clk_div));
	_inno_write(INNOPHY_PLL_REG_A4, INNOPHY_PREPLL_LINK_CLKDIV,
				_get_b2(mpll->prepll_clk_div));
	_inno_write(INNOPHY_PLL_REG_A4, INNOPHY_PREPLL_TMDS_CLKDIV,
				_get_b3(mpll->prepll_clk_div));

	_inno_write(INNOPHY_PLL_REG_A5, INNOPHY_PRE_MAIN_CLKDIV,
				_get_b1(mpll->prepll_clk_div1));
	_inno_write(INNOPHY_PLL_REG_A5, INNOPHY_PRE_AUX_CLKDIV,
				_get_b2(mpll->prepll_clk_div1));

	_inno_write(INNOPHY_PLL_REG_A6, INNOPHY_REP_CLKDIV,
				_get_b1(mpll->prepll_clk_div2));
	_inno_write(INNOPHY_PLL_REG_A6, INNOPHY_PIXEL_CLKDIV,
				_get_b2(mpll->prepll_clk_div2));
	_inno_write(INNOPHY_PLL_REG_A0, INNOPHY_PIXEL_CLK_BYP,
				_get_b3(mpll->prepll_clk_div2));

	_inno_write(INNOPHY_PLLFRA_REG_D1, INNOPHY_PREPLL_FRADIV2,
				_get_b1(mpll->prepll_fra));
	_inno_write(INNOPHY_PLLFRA_REG_D2, INNOPHY_PREPLL_FRADIV1,
				_get_b2(mpll->prepll_fra));
	_inno_write(INNOPHY_PLLFRA_REG_D3, INNOPHY_PREPLL_FRADIV0,
				_get_b3(mpll->prepll_fra));
	_inno_write(INNOPHY_PLL_REG_A2, INNOPHY_PREPLL_FRADIV_EN,
				_get_b4(mpll->prepll_fra));

	_inno_write(INNOPHY_PLL_REG_AB, INNOPHY_POSTPLL_PREDIV,
				_get_b1(mpll->postpll));
	_inno_write(INNOPHY_PLL_REG_AD, INNOPHY_POSTPLL_FBDIV1,
				_get_b2(mpll->postpll));
	_inno_write(INNOPHY_PLL_REG_AC, INNOPHY_POSTPLL_FBDIV0,
				_get_b3(mpll->postpll));
	_inno_write(INNOPHY_PLL_REG_AA, INNOPHY_POSETPLL_POSTDIV_EN,
				_get_b4(mpll->postpll));

	_inno_write(INNOPHY_PLL_REG_AD, INNOPHY_POSTPLL_POSTDIV,
				mpll->postpll_postdiv);

	_inno_phy_set_pll(0x1);
	return 0;
}

static u8 _inno_phy_get_rxsense_lock(void)
{
	if (_inno_read(INNOPHY_RXSENSE_REG_CD, INNOPHY_CLK_RXSEN_STA) == 0x0)
		return 0;
	if (_inno_read(INNOPHY_RXSENSE_REG_CD, INNOPHY_CH2_RXSEN_STA) == 0x0)
		return 0;
	if (_inno_read(INNOPHY_RXSENSE_REG_CD, INNOPHY_CH1_RXSEN_STA) == 0x0)
		return 0;
	if (_inno_read(INNOPHY_RXSENSE_REG_CD, INNOPHY_CH0_RXSEN_STA) == 0x0)
		return 0;
	return 0x1;
}

static u8 _inno_phy_get_pll_lock(void)
{
	if (_inno_read(INNOPHY_PLL_REG_A9, INNOPHY_PREPLL_LOCK_STA) == 0x0)
		return 0x0;
	if (_inno_read(INNOPHY_PLL_REG_AF, INNOPHY_PREPLL_LOCK_STA) == 0x0)
		return 0x0;
	return 0x1;
}

static void _inno_phy_cfg_bias(u32 data)
{
	_inno_write(INNOPHY_DR_REG_C0, INNOPHY_BIAS_STEP_CH0, _get_b1(data));
	_inno_write(INNOPHY_DR_REG_C0, INNOPHY_BIAS_STEP_CH1, _get_b2(data));
	_inno_write(INNOPHY_DR_REG_BF, INNOPHY_BIAS_STEP_CH2, _get_b3(data));
	_inno_write(INNOPHY_DR_REG_BF, INNOPHY_BIAS_STEP_CLK, _get_b4(data));
}

static void _inno_phy_cfg_vlevel(u32 data)
{
	_inno_write(INNOPHY_DR_REG_B5, INNOPHY_VLEVEL_CLK, _get_b1(data));
	_inno_write(INNOPHY_DR_REG_B6, INNOPHY_VLEVEL_CH2, _get_b2(data));
	_inno_write(INNOPHY_DR_REG_B7, INNOPHY_VLEVEL_CH1, _get_b3(data));
	_inno_write(INNOPHY_DR_REG_B8, INNOPHY_VLEVEL_CH0, _get_b4(data));
}

static void _inno_phy_cfg_pre_empl(u32 data)
{
	_inno_write(INNOPHY_DR_REG_B3, INNOPHY_PRE_PEMP_CLK, _get_b1(data));
	_inno_write(INNOPHY_DR_REG_BB, INNOPHY_PRE_PEMP_CH2, _get_b2(data));
	_inno_write(INNOPHY_DR_REG_BC, INNOPHY_PRE_PEMP_CH1, _get_b3(data));
	_inno_write(INNOPHY_DR_REG_BD, INNOPHY_PRE_PEMP_CH0, _get_b4(data));
}

static void _inno_phy_cfg_post_empl(u32 data)
{
	_inno_write(INNOPHY_DR_REG_B3, INNOPHY_POST_PEMP_CLK, _get_b1(data));
	_inno_write(INNOPHY_DR_REG_BB, INNOPHY_POST_PEMP_CH2, _get_b2(data));
	_inno_write(INNOPHY_DR_REG_BC, INNOPHY_POST_PEMP_CH1, _get_b3(data));
	_inno_write(INNOPHY_DR_REG_BD, INNOPHY_POST_PEMP_CH0, _get_b4(data));
}

static void _inno_phy_enable_data_sync(void)
{
	_inno_write(INNOPHY_CTRL_REG_01, INNOPHY_DATA_SYNC_EN, 0);
	mdelay(1);
	_inno_write(INNOPHY_CTRL_REG_01, INNOPHY_DATA_SYNC_EN, 1);
}

static int _inno_phy_config_drive(void)
{
	struct inno_phy_drive_s *table = inno_phy->drive_tbl;
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	u32 tmds_clk = hdmi->ctrl.tmds_clock;
	int i = 0;

	for (i = 0; i < inno_phy->drive_size; i++) {
		if (table[i].min_clk == table[i].max_clk) {
			if (tmds_clk != table[i].min_clk)
				continue;
		} else {
			if (tmds_clk < table[i].min_clk)
				continue;
			if (tmds_clk >= table[i].max_clk)
				continue;
		}

		hdmi_inf("inno phy tmds clock: %dKHz match in [%dKHz~%dKHz]\n",
			tmds_clk, table[i].min_clk, table[i].max_clk);
		hdmi_inf(" - drive use: 0x%08x, 0x%08x, 0x%08x, 0x%08x\n",
			table[i].cur_bias, table[i].vlevel,
			table[i].pre_empl, table[i].post_empl);

		_inno_phy_cfg_bias(table[i].cur_bias);
		_inno_phy_cfg_vlevel(table[i].vlevel);
		_inno_phy_cfg_pre_empl(table[i].pre_empl);
		_inno_phy_cfg_post_empl(table[i].post_empl);
		return 0;
	}

	hdmi_err("inno phy not config drive!\n");
	return -1;
}

static void _inno_phy_turn_off(void)
{
	_inno_phy_set_dirver(0x0);
	_inno_phy_set_serializer(0x0);
	_inno_phy_set_ldo(0x0);
	_inno_phy_set_pll(0x0);
	_inno_phy_set_rxsense(0x0);
	_inno_phy_set_bias_circuit(0x0);
}

static int _inno_phy_config_flow(void)
{
	int ret = 0;

	_inno_phy_turn_off();
	mdelay(1);

	_inno_phy_set_bias_circuit(0x1);
	_inno_phy_set_resistor(0x0);
	_inno_phy_set_rxsense(0x1);
	mdelay(1);

	ret = wait_event_timeout(phy_wq, _inno_phy_get_rxsense_lock(),
				msecs_to_jiffies(10));
	if (ret == 0)
		hdmi_wrn("inno phy wait rxsense lock timeout\n");

	/* start config inno phy mpll */
	ret = _inno_phy_mpll_config();
	if (ret != 0) {
		hdmi_err("inno phy mpll config failed\n");
		return -1;
	}

	/* wait for pre-PLL and post-PLL lock */
	ret = wait_event_timeout(phy_wq, _inno_phy_get_pll_lock(),
				msecs_to_jiffies(10));
	if (ret == 0) {
		hdmi_err("inno phy wait pre-pll and post-pll lock timeout\n");
		return -1;
	}

	_inno_phy_set_ldo(0x1);
	_inno_phy_set_serializer(0x1);
	_inno_phy_set_dirver(0x1);

	ret = _inno_phy_config_drive();
	if (ret != 0) {
		hdmi_err("inno phy config drive failed\n");
		return -1;
	}

	_inno_phy_digital_rst();
	_inno_phy_enable_data_sync();
	hdmi_trace("inno phy config done!\n");
	return 0;
}

static void _inno_phy_reset(void)
{
	_inno_phy_analog_rst();
	_inno_phy_digital_rst();
	hdmi_trace("inno phy reset done\n");
}

int inno_phy_write(u8 addr, void *data)
{
	u8 *value = (u8 *)data;

	if (IS_ERR_OR_NULL(value)) {
		shdmi_err(value);
		return -1;
	}

	_inno_write(addr, 0xFF, *value);
	return 0;
}

int inno_phy_read(u8 addr, void *data)
{
	u8 *value = (u8 *)data;

	if (!value) {
		hdmi_err("check read point value is null\n");
		return -1;
	}
	*value = _inno_read(addr, 0xFF);
	return 0;
}

int inno_phy_init(void)
{
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	struct device_node *hdmi_node = hdmi->dev->of_node;
	int i = 0;
	u32 *tmp_buf = NULL, buff_size;
	char phy_name[20];

	/* plat match */
	for (i = 0; i < ARRAY_SIZE(inno_plat); i++) {
		if (hdmi->plat_id == inno_plat[i]->plat_id)
			inno_phy = inno_plat[i];
	}
	if (IS_ERR_OR_NULL(inno_phy)) {
		shdmi_err(inno_phy);
		return -1;
	}

#if _INNO_FPGA
	_inno_fpga_init();
#endif
	inno_phy->phy_addr = hdmi->ctrl_addr + inno_phy->offset;
	if (inno_phy->check_ver) {
		_inno_phy_update_drive_ver(inno_phy->plat_id);
		sprintf(phy_name, "inno_phy%d", inno_phy->drive_ver);
	} else
		sprintf(phy_name, "inno_phy");

	buff_size = of_property_count_elems_of_size(hdmi_node, phy_name, sizeof(u32));
	if (buff_size <= 0)
		goto use_def;

	shdmi_free_point(tmp_buf);
	tmp_buf = devm_kzalloc(hdmi->dev, buff_size, GFP_KERNEL | __GFP_ZERO);
	if (IS_ERR_OR_NULL(tmp_buf))
		goto use_def;

	if (of_property_read_u32_array(hdmi_node, phy_name, tmp_buf, buff_size) < 0)
		goto use_def;

	inno_phy->drive_tbl  = (struct inno_phy_drive_s *)tmp_buf;
	inno_phy->drive_size = buff_size / 6;
	goto info_dump;

use_def:
	hdmi_inf("inno phy plat(%d) use default config.\n", hdmi->plat_id);
	if (inno_phy->drive_ver == INNO_DRIVE_VER0) {
		inno_phy->drive_tbl  = inno_phy->drive_ver0;
		inno_phy->drive_size = inno_phy->drive_ver0_size;
	} else if (inno_phy->drive_ver == INNO_DRIVE_VER1) {
		inno_phy->drive_tbl  = inno_phy->drive_ver1;
		inno_phy->drive_size = inno_phy->drive_ver1_size;
	} else {
		inno_phy->drive_tbl  = inno_phy->drive_ver2;
		inno_phy->drive_size = inno_phy->drive_ver2_size;
	}

info_dump:
	hdmi_inf("[inno phy drive]\n");
	for (i = 0; i < inno_phy->drive_size; i++) {
		hdmi_inf(" - [%06d ~ %06d]: 0x%08x, 0x%08x, 0x%08x, 0x%08x\n",
			inno_phy->drive_tbl[i].min_clk, inno_phy->drive_tbl[i].max_clk,
			inno_phy->drive_tbl[i].cur_bias, inno_phy->drive_tbl[i].vlevel,
			inno_phy->drive_tbl[i].pre_empl, inno_phy->drive_tbl[i].post_empl);
	}
	return 0;
}

int inno_phy_config(void)
{
	int ret = 0;

#if _INNO_FPGA
	_inno_fpga_config_part1();
#endif

	_inno_phy_reset();

	ret = _inno_phy_config_flow();
	if (ret < 0) {
		hdmi_err("inno phy config failed!!!\n");
		return -1;
	}

#if _INNO_FPGA
	_inno_fpga_config_part2();
#endif
	return 0;
}

ssize_t inno_phy_dump(char *buf)
{
	ssize_t n = 0;

	n += sprintf(buf + n, "\n");
	n += sprintf(buf + n, "\n[inno phy%d]\n", inno_phy->drive_ver);
	n += sprintf(buf + n, "|   name  | power | status | ssc |  mode  | select |\n");
	n += sprintf(buf + n, "|---------+-------+--------+-----+--------+--------|\n");
	n += sprintf(buf + n, "| PrePLL  | %-5s | %-6s | %-3s | %-6s |   %s    |\n",
		_inno_read(INNOPHY_PLL_REG_A0, INNOPHY_PREPLL_POWER) ? "off" : "on",
		_inno_read(INNOPHY_PLL_REG_A9, INNOPHY_PREPLL_LOCK_STA) ? "lock" : "unlock",
		_inno_read(INNOPHY_PLL_REG_A2, INNOPHY_PREPLL_SSC_EN) ? "off" : "on",
		_inno_read(INNOPHY_PLL_REG_A2, INNOPHY_PREPLL_SSC_MODE) ? "down" : "center",
		_inno_read(INNOPHY_PLL_REG_AD, INNOPHY_LINKCLK_SEL) ? "Y" : "N");
	n += sprintf(buf + n, "| PostPLL | %-5s | %-6s |     |        |   %s    |\n",
		_inno_read(INNOPHY_PLL_REG_AA, INNOPHY_POSTPLL_POWER) ? "off" : "on",
		_inno_read(INNOPHY_PLL_REG_AF, INNOPHY_POSTPLL_LOCK_STA) ? "lock" : "unlock",
		_inno_read(INNOPHY_PLL_REG_AD, INNOPHY_LINKCLK_SEL) ? "N" : "Y");

	n += sprintf(buf + n, "\n");
	n += sprintf(buf + n, "| name | state | bias | level | bist | ldo |\n");
	n += sprintf(buf + n, "|------+-------+------+-------+------+-----|\n");
	n += sprintf(buf + n, "| CLK  |  %-3s  | %-4d |  %-4d |      |     |\n",
		_inno_read(INNOPHY_DR_REG_B2, INNOPHY_DRV_CLK_EN) ? "on" : "off",
		_inno_read(INNOPHY_DR_REG_BF, INNOPHY_BIAS_STEP_CLK) * 20 + 320,
		_inno_read(INNOPHY_DR_REG_B5, INNOPHY_VLEVEL_CLK));
	n += sprintf(buf + n, "| CH0  |  %-3s  | %-4d |  %-4d | %-4s | %-3s |\n",
		_inno_read(INNOPHY_DR_REG_B2, INNOPHY_DRV_CH0_EN) ? "on" : "off",
		_inno_read(INNOPHY_DR_REG_C0, INNOPHY_BIAS_STEP_CH0) * 20 + 320,
		_inno_read(INNOPHY_DR_REG_B8, INNOPHY_VLEVEL_CH0),
		_inno_read(INNOPHY_DR_REG_B4, INNOPHY_CH0_BIST_EN) ? "on" : "off",
		_inno_read(INNOPHY_DR_REG_B4, INNOPHY_CH0_EN_LDO) ? "on" : "off");
	n += sprintf(buf + n, "| CH1  |  %-3s  | %-4d |  %-4d | %-4s | %-3s |\n",
		_inno_read(INNOPHY_DR_REG_B2, INNOPHY_DRV_CH1_EN) ? "on" : "off",
		_inno_read(INNOPHY_DR_REG_C0, INNOPHY_BIAS_STEP_CH1) * 20 + 320,
		_inno_read(INNOPHY_DR_REG_B7, INNOPHY_VLEVEL_CH1),
		_inno_read(INNOPHY_DR_REG_B4, INNOPHY_CH1_BIST_EN) ? "on" : "off",
		_inno_read(INNOPHY_DR_REG_B4, INNOPHY_CH1_EN_LDO) ? "on" : "off");
	n += sprintf(buf + n, "| CH2  |  %-3s  | %-4d |  %-4d | %-4s | %-3s |\n",
		_inno_read(INNOPHY_DR_REG_B2, INNOPHY_DRV_CH2_EN) ? "on" : "off",
		_inno_read(INNOPHY_DR_REG_BF, INNOPHY_BIAS_STEP_CH2) * 20 + 320,
		_inno_read(INNOPHY_DR_REG_B6, INNOPHY_VLEVEL_CH2),
		_inno_read(INNOPHY_DR_REG_B4, INNOPHY_CH2_BIST_EN) ? "on" : "off",
		_inno_read(INNOPHY_DR_REG_B4, INNOPHY_CH2_EN_LDO) ? "on" : "off");

	return n;
}
