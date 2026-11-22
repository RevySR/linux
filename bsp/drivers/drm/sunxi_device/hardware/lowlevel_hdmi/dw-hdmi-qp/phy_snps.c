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
#include <linux/sysfs.h>
#include "dwqp_dev.h"
#include "dwqp_mc.h"
#include "dwqp_phy.h"
#include "phy_snps.h"

/* FPGA Registers */
#define FPGA_1B				0x001B
#define FPGA_1D				0x001D
#define FPGA_24				0x0024
#define FPGA_25				0x0025
#define FPGA_26				0x0026
#define FPGA_27				0x0027
#define FPGA_28				0x0028
#define FPGA_2A				0x002A

struct phy_n550_config {
	unsigned int	clock;
	u16	mpll_multiplier;
	u16	mpll_fracn_ctrl;
	u16	mpll_tx_clk_div;
	u16	mpll_bandwidth;
	u16	tx_rate;
	u16	tx_mpll_sel;
};

/* Values from c10_config_master_1_6_b at 28-Apr-21 */
static struct phy_n550_config phy_n550[] = {
	// TMDS clock, mpll{a,b}_multiplier[7:0], mpll{a,b}_fracn_ctrl[10:0], mpll{a,b}_tx_clk_div[2:0], mpll{a,b}_bandwidth[15:0], txX_rate[2:0], txX_mpllb_sel
	{ 25175, 116,  665, 6, 31, 3, 0},
	{ 25200, 116, 1320, 6, 31, 3, 0},
	{ 27000, 125, 1232, 6, 47, 3, 1},
	{ 27027, 125,   96, 6, 47, 3, 1},
	{ 31469,  97, 1389, 2, 31, 3, 0},
	{ 31500,  97, 1911, 2, 31, 3, 0},
	{ 33750, 104, 1776, 2, 31, 3, 0},
	{ 33784, 104,  251, 2, 31, 3, 0},
	{ 35500, 109, 1301, 2, 31, 3, 0},
	{ 36000, 111, 1514, 2, 31, 3, 0},
	{ 37763, 116, 1808, 2, 31, 3, 0},
	{ 37800, 116,  155, 2, 31, 3, 0},
	{ 40000, 123,  774, 2, 31, 3, 1},
	{ 40500, 125,  864, 2, 46, 3, 1},
	{ 40541, 125, 1514, 2, 46, 3, 1},
	{ 44900, 138,  779, 2, 47, 3, 1},
	{ 49500, 152, 1428, 2, 47, 3, 1},
	{ 50000, 154, 1653, 2, 47, 3, 1},
	{ 50350, 116,  665, 6, 31, 2, 0},
	{ 50400, 116, 1320, 6, 31, 2, 0},
	{ 54000, 125, 1232, 6, 47, 2, 1},
	{ 54054, 125,   96, 6, 47, 2, 1},
	{ 56250, 130,  617, 6, 47, 2, 1},
	{ 59341, 137,  633, 6, 47, 2, 1},
	{ 59400, 137, 1288, 6, 47, 2, 1},
	{ 62938,  97, 1517, 2, 47, 2, 0},
	{ 63000,  97, 1911, 2, 47, 2, 0},
	{ 65000, 100,    0, 2, 31, 2, 0},
	{ 67500, 104, 1776, 2, 47, 2, 0},
	{ 67568, 104,  251, 2, 47, 2, 0},
	{ 68250, 105,    0, 2, 31, 2, 0},
	{ 71000, 109, 1301, 2, 31, 2, 0},
	{ 72000, 111, 1514, 2, 31, 2, 0},
	{ 73250, 113,  228, 2, 31, 2, 0},
	{ 74176, 114,  906, 2, 31, 2, 0},
	{ 74250, 114, 1428, 2, 31, 2, 0},
	{ 75000, 115,  290, 2, 31, 2, 0},
	{ 75525, 116, 1936, 2, 31, 2, 0},
	{ 75600, 116,  155, 2, 31, 2, 0},
	{ 78750, 121,   13, 2, 31, 2, 0},
	{ 79500, 122, 1561, 2, 31, 2, 0},
	{ 81000, 125,  864, 2, 46, 2, 1},
	{ 81081, 125, 1514, 2, 46, 2, 1},
	{ 82500, 127, 1785, 2, 47, 2, 1},
	{ 83500, 128, 1700, 2, 47, 2, 1},
	{ 85500, 132,  220, 2, 47, 2, 1},
	{ 88750, 137,  861, 2, 47, 2, 1},
	{ 89011, 137, 1147, 2, 60, 2, 1},
	{ 89100, 137, 1541, 2, 60, 2, 1},
	{ 90000, 138,  290, 2, 46, 2, 1},
	{ 92720, 143, 1254, 2, 47, 2, 1},
	{ 92813, 143, 1776, 2, 47, 2, 1},
	{ 94406, 145, 1936, 2, 46, 2, 1},
	{ 94500, 145,  155, 2, 47, 2, 1},
	{ 98901, 152,  906, 2, 62, 2, 1},
	{ 99000, 152, 1428, 2, 62, 2, 1},
	{100700, 116, 1420, 4, 31, 2, 0},
	{100800, 116,  660, 4, 31, 2, 0},
	{101000, 117, 1249, 4, 30, 2, 0},
	{101250, 117, 1396, 4, 30, 2, 0},
	{101351, 117,  764, 4, 30, 2, 0},
	{102250, 118, 1662, 4, 30, 2, 0},
	{103125, 119,  895, 4, 30, 2, 0},
	{106500, 123, 1784, 4, 46, 2, 1},
	{108000, 125,  744, 4, 47, 2, 1},
	{108108, 125,  112, 4, 47, 2, 1},
	{111264, 128, 1686, 4, 47, 2, 1},
	{111375, 129, 1506, 4, 47, 2, 1},
	{112500, 130, 1396, 4, 47, 2, 1},
	{113288, 131,  751, 4, 47, 2, 1},
	{113400, 131,  119, 4, 47, 2, 1},
	{115500, 133, 1039, 4, 47, 2, 1},
	{117500, 136,  232, 4, 47, 2, 1},
	{118681, 137, 1404, 4, 47, 2, 1},
	{118800, 137,  644, 4, 47, 2, 1},
	{119000, 137,  401, 4, 47, 2, 1},
	{121500, 140, 1162, 4, 47, 2, 1},
	{121622, 140,  402, 4, 47, 2, 1},
	{121750, 140,  666, 4, 47, 2, 1},
	{122500, 141, 1682, 4, 47, 2, 1},
	{123626, 143, 2028, 4, 60, 2, 1},
	{123750, 143, 1396, 4, 60, 2, 1},
	{125875,  97, 1517, 2, 47, 1, 0},
	{126000,  97, 1911, 2, 47, 1, 0},
	{135000, 104, 1776, 2, 47, 1, 0},
	{135135, 104,  251, 2, 47, 1, 0},
	{136750, 105, 1554, 2, 31, 1, 0},
	{140250, 108,  245, 2, 31, 1, 0},
	{144000, 111, 1514, 2, 44, 1, 0},
	{146250, 113, 1106, 2, 31, 1, 0},
	{148250, 114,  899, 2, 31, 1, 0},
	{148352, 114,  906, 2, 31, 1, 0},
	{148500, 114, 1428, 2, 31, 1, 0},
	{151050, 116, 1936, 2, 31, 1, 0},
	{151200, 116,  155, 2, 31, 1, 0},
	{154000, 118, 1831, 2, 31, 1, 0},
	{156000, 120,    0, 2, 31, 1, 0},
	{157000, 121, 1004, 2, 31, 1, 0},
	{157344, 121, 1794, 2, 31, 1, 0},
	{157500, 121,   13, 2, 31, 1, 0},
	{162000, 125,  864, 2, 46, 1, 1},
	{162162, 125, 1514, 2, 46, 1, 1},
	{165000, 127, 1785, 2, 47, 1, 1},
	{168750, 130, 1776, 2, 47, 1, 1},
	{168919, 130,  251, 2, 47, 1, 1},
	{175500, 135,    0, 2, 47, 1, 1},
	{176225, 136, 1246, 2, 47, 1, 1},
	{176400, 136, 1640, 2, 47, 1, 1},
	{178022, 137, 1147, 2, 46, 1, 1},
	{178200, 137, 1541, 2, 46, 1, 1},
	{179500, 138, 1413, 2, 47, 1, 1},
	{180000, 138,  290, 2, 46, 1, 1},
	{182750, 141,  481, 2, 47, 1, 1},
	{185440, 143, 1254, 2, 47, 1, 1},
	{185625, 143, 1776, 2, 47, 1, 1},
	{187000, 144,  245, 2, 47, 1, 1},
	{187250, 144, 1538, 2, 47, 1, 1},
	{188813, 145, 1936, 2, 47, 1, 1},
	{189000, 145,  155, 2, 47, 1, 1},
	{189189, 146, 2014, 2, 47, 1, 1},
	{193250, 149,  360, 2, 47, 1, 1},
	{197802, 152,  906, 2, 62, 1, 1},
	{198000, 152, 1428, 2, 62, 1, 1},
	{201399, 116, 1420, 4, 30, 1, 0},
	{201600, 116,  660, 4, 30, 1, 0},
	{202500, 117, 1396, 4, 31, 1, 0},
	{202703, 117,  764, 4, 30, 1, 0},
	{204750, 118,  264, 4, 30, 1, 0},
	{206250, 119,  895, 4, 30, 1, 0},
	{208000, 120,    0, 4, 30, 1, 0},
	{214750, 124, 1017, 4, 46, 1, 1},
	{216000, 125,  744, 4, 47, 1, 1},
	{216216, 125,  112, 4, 47, 1, 1},
	{218250, 126, 1658, 4, 46, 1, 1},
	{220281, 127,  389, 4, 46, 1, 1},
	{220500, 127, 1548, 4, 46, 1, 1},
	{222527, 128, 1686, 4, 47, 1, 1},
	{222750, 129, 1506, 4, 47, 1, 1},
	{225000, 130, 1396, 4, 46, 1, 1},
	{226575, 131,  751, 4, 47, 1, 1},
	{226800, 131,  119, 4, 47, 1, 1},
	{229500, 132,  919, 4, 46, 1, 1},
	{232031, 134,  504, 4, 47, 1, 1},
	{234000, 135,    0, 4, 46, 1, 1},
	{236250, 136, 1680, 4, 47, 1, 1},
	{236486, 136,  920, 4, 47, 1, 1},
	{237363, 137, 1404, 4, 47, 1, 1},
	{237600, 137,  644, 4, 47, 1, 1},
	{243000, 140, 1162, 4, 46, 1, 1},
	{243243, 140,  402, 4, 46, 1, 1},
	{245250, 141, 1306, 4, 46, 1, 1},
	{245500, 142,  492, 4, 46, 1, 1},
	{247253, 143, 2028, 4, 46, 1, 1},
	{247500, 143, 1396, 4, 46, 1, 1},
	{251750,  97, 1517, 2, 46, 0, 0},
	{252000,  97, 1911, 2, 46, 0, 0},
	{261000, 100,  551, 2, 46, 0, 0},
	{264338, 102, 1246, 2, 46, 0, 0},
	{264600, 102, 1640, 2, 46, 0, 0},
	{267033, 103, 1250, 2, 46, 0, 0},
	{267300, 103, 1900, 2, 46, 0, 0},
	{268250, 103,  401, 2, 46, 0, 0},
	{268500, 103, 1434, 2, 46, 0, 0},
	{270000, 104, 1776, 2, 46, 0, 0},
	{270270, 104,  251, 2, 46, 0, 0},
	{276925, 107, 1872, 2, 46, 0, 0},
	{277200, 107,  219, 2, 46, 0, 0},
	{278159, 107, 1150, 2, 46, 0, 0},
	{278438, 107, 1544, 2, 46, 0, 0},
	{281250, 108,  784, 2, 46, 0, 0},
	{283219, 109, 1017, 2, 46, 0, 0},
	{283500, 109, 1283, 2, 30, 0, 0},
	{283784, 109, 1677, 2, 30, 0, 0},
	{288000, 111, 1514, 2, 30, 0, 0},
	{296703, 114,  906, 2, 28, 0, 0},
	{297000, 114, 1428, 2, 28, 0, 0},
	{297297, 114, 1822, 2, 28, 0, 0},
	{302098, 116, 1808, 2, 30, 0, 0},
	{302400, 116,  155, 2, 30, 0, 0},
	{303750, 117, 1776, 2, 30, 0, 0},
	{304054, 117,  251, 2, 30, 0, 0},
	{309375, 119,  511, 2, 30, 0, 0},
	{314688, 121, 1794, 2, 30, 0, 0},
	{315000, 121,   13, 2, 30, 0, 0},
	{317000, 122, 1273, 2, 30, 0, 0},
	{324000, 125,  864, 2, 46, 0, 1},
	{324324, 125, 1514, 2, 46, 0, 1},
	{327275, 126, 1781, 2, 46, 0, 1},
	{327600, 126,    0, 2, 46, 0, 1},
	{330000, 127, 1785, 2, 47, 0, 1},
	{333250, 128, 1677, 2, 46, 0, 1},
	{333791, 128,  926, 2, 46, 0, 1},
	{334125, 129, 2008, 2, 44, 0, 1},
	{337500, 130, 1776, 2, 46, 0, 1},
	{337838, 130,  251, 2, 46, 0, 1},
	{339863, 131, 1641, 2, 46, 0, 1},
	{340000, 131, 2029, 2, 46, 0, 1},
	{340200, 131, 2035, 2, 46, 0, 1},
	{346156, 133, 1162, 2, 46, 0, 1},
	{346500, 133, 1428, 2, 46, 0, 1},
	{348500, 134, 1922, 2, 46, 0, 1},
	{351000, 135,    0, 2, 46, 0, 1},
	{351351, 135,  522, 2, 46, 0, 1},
	{352450, 136, 1246, 2, 46, 0, 1},
	{352800, 136, 1640, 2, 46, 0, 1},
	{356044, 137, 1147, 2, 46, 0, 1},
	{356400, 137, 1541, 2, 46, 0, 1},
	{356500, 137, 1288, 2, 46, 0, 1},
	{360000, 138,  290, 2, 46, 0, 1},
	{364500, 140,  142, 2, 46, 0, 1},
	{364865, 140,  536, 2, 46, 0, 1},
	{370879, 143, 1254, 2, 47, 0, 1},
	{371250, 143, 1776, 2, 47, 0, 1},
	{371621, 143,  251, 2, 47, 0, 1},
	{377625, 145, 1936, 2, 46, 0, 1},
	{378000, 145,  155, 2, 46, 0, 1},
	{378378, 146, 2014, 2, 46, 0, 1},
	{380500, 146,  536, 2, 46, 0, 1},
	{395604, 152,  906, 2, 47, 0, 1},
	{396000, 152, 1428, 2, 47, 0, 1},
	{402800, 155, 2042, 2, 62, 0, 1},
	{403200, 155,  133, 2, 62, 0, 1},
	{405000, 156, 1776, 2, 62, 0, 1},
	{405405, 156,  251, 2, 62, 0, 1},
	{409094, 118, 1024, 4, 30, 0, 0},
	{409500, 118,  264, 4, 30, 0, 0},
	{412500, 119,  895, 4, 31, 0, 0},
	{415385, 120, 1396, 4, 30, 0, 0},
	{415800, 120,  764, 4, 30, 0, 0},
	{431568, 124,  670, 4, 46, 0, 1},
	{432000, 125,  744, 4, 46, 0, 1},
	{432432, 125,  112, 4, 46, 0, 1},
	{438750, 127,  997, 4, 46, 0, 1},
	{439189, 127,  365, 4, 46, 0, 1},
	{440563, 127,  389, 4, 46, 0, 1},
	{441000, 127, 1548, 4, 46, 0, 1},
	{443250, 128, 1399, 4, 46, 0, 1},
	{445055, 128, 1686, 4, 47, 0, 1},
	{445500, 129, 1506, 4, 47, 0, 1},
	{445946, 129,  874, 4, 47, 0, 1},
	{450000, 130, 1396, 4, 46, 0, 1},
	{453150, 131,  751, 4, 46, 0, 1},
	{453600, 131,  119, 4, 46, 0, 1},
	{463599, 134, 1136, 4, 60, 0, 1},
	{464063, 134,  504, 4, 60, 0, 1},
	{472031, 136,  393, 4, 46, 0, 1},
	{472500, 136, 1680, 4, 46, 0, 1},
	{472973, 136,  920, 4, 46, 0, 1},
	{474725, 137, 1404, 4, 46, 0, 1},
	{475200, 137,  644, 4, 46, 0, 1},
	{486000, 140, 1162, 4, 46, 0, 1},
	{486486, 140,  402, 4, 46, 0, 1},
	{490913, 142, 1770, 4, 46, 0, 1},
	{491400, 142, 1010, 4, 46, 0, 1},
	{494505,  95,  517, 1, 31, 0, 0},
	{495000,  95,  650, 1, 31, 0, 0},
	{503500,  97, 1910, 1, 46, 0, 0},
	{504000,  97, 2043, 1, 46, 0, 0},
	{505250,  97, 1288, 1, 46, 0, 0},
	{506250,  97, 1426, 1, 46, 0, 0},
	{506756,  97, 1687, 1, 46, 0, 0},
	{515625,  99,  392, 1, 46, 0, 0},
	{519231, 100, 1016, 1, 46, 0, 0},
	{519750, 100, 1277, 1, 46, 0, 0},
	{526500, 101, 1292, 1, 46, 0, 0},
	{527027, 101, 1553, 1, 46, 0, 0},
	{528675, 102,  751, 1, 46, 0, 0},
	{529200, 102,  884, 1, 46, 0, 0},
	{534066, 103,  753, 1, 46, 0, 0},
	{534600, 103, 1014, 1, 46, 0, 0},
	{539461, 104,  755, 1, 46, 0, 0},
	{540000, 104, 1016, 1, 46, 0, 0},
	{540540, 104, 1277, 1, 46, 0, 0},
	{552750, 106,  782, 1, 46, 0, 0},
	{553846, 107,  872, 1, 46, 0, 0},
	{554400, 107, 1133, 1, 46, 0, 0},
	{556319, 107,  639, 1, 46, 0, 0},
	{556875, 107,  772, 1, 46, 0, 0},
	{562500, 108,  392, 1, 46, 0, 0},
	{566438, 109, 1660, 1, 46, 0, 0},
	{567000, 109, 1665, 1, 30, 0, 0},
	{567567, 109, 1926, 1, 30, 0, 0},
	{576000, 111,  757, 1, 30, 0, 0},
	{577500, 111, 1410, 1, 30, 0, 0},
	{593407, 114,  517, 1, 31, 0, 0},
	{594000, 114,  650, 1, 31, 0, 0},
	{594594, 114,  911, 1, 31, 0, 0},
	{      0,   0,    0, 0,  0, 0, 0},
};

u16 phy_model = PHY_MODEL_550;

unsigned char slave_crsel[JTAG_MAX] = {0x0, 0x31, 0x31};

static unsigned int jtag_phy_get_select(void)
{
	return dwqp_mask_readb(PHY_JTAG_MASTER_DEVICE_ID,
			       PHY_JTAG_MASTER_DEVICE_ID_MASK);
}

static void jtag_phy_set_master_id(unsigned int val)
{
	dwqp_mask_writeb(PHY_JTAG_MASTER_DEVICE_ID,
			 PHY_JTAG_MASTER_DEVICE_ID_MASK, val);
}

static void jtag_phy_set_master_addr(unsigned int val)
{
	dwqp_mask_writeb(PHY_JTAG_MASTER_ADDR,
			 PHY_JTAG_MASTER_ADDR_MASK, val);
}

static void jtag_phy_master_trst(unsigned int val)
{
	dwqp_mask_writeb(PHY_JTAG_MASTER_START,
				 PHY_JTAG_MASTER_START_TRST_MASK, val);
}

static void jtag_phy_master_addr_start(unsigned int val)
{
	dwqp_mask_writeb(PHY_JTAG_MASTER_START,
			 PHY_JTAG_MASTER_START_IR_MASK, val);
}

static void jtag_phy_master_data_start(unsigned int val)
{
	dwqp_mask_writeb(PHY_JTAG_MASTER_START,
				 PHY_JTAG_MASTER_START_DR_MASK, val);
}

static void jtag_phy_master_cmd(unsigned int val)
{
	dwqp_mask_writeb(PHY_JTAG_MASTER_CMD,
			 PHY_JTAG_MASTER_CMD_MASK, val);
}

static void jtag_phy_data_write(u16 val)
{
	dwqp_mask_writeb(PHY_JTAG_MASTER_DATAWR,
			 PHY_JTAG_MASTER_DATAWR_MASK, val);
}

static u16 jtag_phy_data_read(void)
{
	return dwqp_mask_readb(PHY_JTAG_MASTER_DATARD,
			       PHY_JTAG_MASTER_DATARD_MASK);
}

static u16 jtag_phy_get_done(void)
{
	return dwqp_mask_readb(PHY_JTAG_MASTER_STATUS,
			       PHY_JTAG_MASTER_STATUS_DONE_MASK);
}

static bool jtag_phy_check_done(void)
{
	u16 done = 0;
	int tries = 5;

	while (!done && tries) {
		done = jtag_phy_get_done();
		tries--;
		udelay(1);
	}

	if (done)
		return true;
	else
		return false;
}

static void jtag_phy_send_ir(unsigned char jtag_addr)
{
	jtag_phy_set_master_addr(jtag_addr);
	jtag_phy_master_addr_start(true);
	jtag_phy_master_addr_start(false);
}

static void jtag_phy_send_dr(unsigned char cmd, u16 data)
{
	jtag_phy_master_cmd(cmd);
	jtag_phy_data_write(data);

	jtag_phy_master_data_start(true);
	jtag_phy_master_data_start(false);
}

static void jtag_phy_master_cmdslave_select(unsigned char desired, unsigned char jtag_addr)
{
	unsigned int selected = jtag_phy_get_select();

	if (selected != desired) {
		jtag_phy_set_master_id(desired);
		jtag_phy_send_ir(jtag_addr);
		if (!jtag_phy_check_done())
			hdmi_wrn("%s: JTAG Master didn't flag DONE after IR", __func__);
	}
}

void jtag_phy_master_cmdinit(void)
{
	jtag_phy_master_trst(true);
	jtag_phy_master_trst(false);
	jtag_phy_set_master_id(0);
}

u16 jtag_phy_master_cmdread(unsigned char slave, u16 addr)
{
	if ((slave == JTAG_NONE) || (slave >= JTAG_MAX)) {
		hdmi_err("%s: JTAG Master doesn't support Slave index %u",
		       __func__, slave);
		return 0;
	}

	if (!jtag_phy_check_done())
		hdmi_wrn("%s: JTAG Master isn't ready", __func__);

	/* Check current device ID and send IR in case we want to
	 * target a different JTAG slave */
	jtag_phy_master_cmdslave_select(slave, slave_crsel[slave]);

	/* set read address */
	jtag_phy_send_dr(JTAG_TAP_READ_CMD, addr);
	if (!jtag_phy_check_done())
		hdmi_wrn("%s: JTAG Master didn't flag DONE after DR(1)", __func__);

	/* send dummy data to receive requested data */
	jtag_phy_send_dr(JTAG_TAP_DATA_CMD, 0xFFFF);
	if (!jtag_phy_check_done())
		hdmi_wrn("%s: JTAG Master didn't flag DONE after DR(2)", __func__);

	return jtag_phy_data_read();
}

void jtag_phy_master_cmdwrite(unsigned char slave, u16 addr, u16 value)
{
	if ((slave == JTAG_NONE) || (slave >= JTAG_MAX)) {
		hdmi_err("%s: JTAG Master doesn't support Slave index %u",
		       __func__, slave);
		return;
	}

	if (!jtag_phy_check_done())
		hdmi_wrn("%s: JTAG Master isn't ready", __func__);

	/* Check current device ID and send IR in case we want to
	 * target a different JTAG slave */
	jtag_phy_master_cmdslave_select(slave, slave_crsel[slave]);

	/* send write address */
	jtag_phy_send_dr(JTAG_TAP_ADDR_CMD, addr);
	if (!jtag_phy_check_done())
		hdmi_wrn("%s: JTAG Master didn't flag DONE after DR(1)", __func__);

	/* send write data */
	jtag_phy_send_dr(JTAG_TAP_WRITE_CMD, value);
	if (!jtag_phy_check_done())
		hdmi_wrn("%s: JTAG Master didn't flag DONE after DR(2)", __func__);
}

void jtag_phy_write(unsigned char slave, u16 addr, u16 data)
{
	unsigned char aux;

	if (slave <= JTAG_PCS) {
		jtag_phy_master_cmdwrite(slave, addr, data);
	} else {
		aux = ((slave - JTAG_TC) << 2) | 0x1;
		/* Using bridge inside JTAG_FPGA to access TC/EARC */
		jtag_phy_master_cmdwrite(JTAG_FPGA, 0x21, addr);	//FPGA_JTAG_ADDR
		jtag_phy_master_cmdwrite(JTAG_FPGA, 0x22, data);	//FPGA_JTAG_DATAWR
		jtag_phy_master_cmdwrite(JTAG_FPGA, 0x23, aux);	//FPGA_JTAG_SEL+WRITE_EN
		aux = ((slave - JTAG_TC) << 2);
		jtag_phy_master_cmdwrite(JTAG_FPGA, 0x23, aux);	//Clear WRITE_EN
	}
}

u16 jtag_phy_read(unsigned char slave, u16 addr)
{
	unsigned char aux;

	if (slave <= JTAG_PCS) {
		return jtag_phy_master_cmdread(slave, addr);
	} else {
		aux = ((slave - JTAG_TC) << 2) | 0x2;
		/* Using bridge inside JTAG_FPGA to access TC/EARC */
		jtag_phy_master_cmdwrite(JTAG_FPGA, 0x21, addr);	//FPGA_JTAG_ADDR
		jtag_phy_master_cmdwrite(JTAG_FPGA, 0x23, aux);	//FPGA_JTAG_SEL+READ_EN
		aux = ((slave - JTAG_TC) << 2);
		jtag_phy_master_cmdwrite(JTAG_FPGA, 0x23, aux);	//Clear READ_EN
		return jtag_phy_master_cmdread(JTAG_FPGA, 0x20);	//Get FPGA_DATARD
	}
}

unsigned int phy_n550_read(unsigned int addr)
{
	unsigned int value = 0x0;
#if IS_ENABLED(__FPGA__)
	/* use jtag read api */
	value = jtag_phy_read(JTAG_FPGA, addr);
#else
	/* use soc i2c read api */
	dwqp_phy_i2cm_read(addr, (u16 *)&value);
#endif
	return value;
}

void phy_n550_write(unsigned int addr, unsigned int value)
{
#if IS_ENABLED(__FPGA__)
	/* use jtag read api */
	jtag_phy_write(JTAG_FPGA, addr, value);
#else
	/* use soc i2c read api */
	dwqp_phy_i2cm_write(addr, value);
#endif
}

/*
 * The following functions configure the N550 PHY as specified in the
 * N550 Startup Sequence document v14 for the specified TMDS/FRL
 * configuration and/or respective power state
 */
void phy_n550_tmds_config(unsigned int link_clk, enum dwqp_color_bits_e color, enum dwqp_pixel_rep_e pixel)
{
	struct phy_n550_config *config = NULL;
	unsigned char lane_index = 0x0;
	unsigned char cd = 0;
	u16 w_val = 0x0;
	unsigned int loop = 0;

	if (color == eDWQP_COLOR_BIT16)
		cd = 3;
	else if (color == eDWQP_COLOR_BIT12)
		cd = 2;
	else if (color == eDWQP_COLOR_BIT10)
		cd = 1;
	else
		cd = 0;

	for (loop = 0; phy_n550[loop].clock != 0; loop++) {
		if (link_clk == phy_n550[loop].clock) {
			hdmi_inf("phy search clock %u in table index %d\n",
				link_clk, loop);
			config = &phy_n550[loop];
		}
	}

	if (!config) {
		hdmi_err("phy config link clock %u not found!!!\n", link_clk);
		return;
	}

	/* config mpll bandwidth. 0x4000 - [15:0] */
	w_val = config->mpll_bandwidth & 0xFF;
	phy_n550_write(MPLL_SETTINGS_1_G1_OVRD_VAL, w_val);

	/* config mpll multiplier. 0x4001 - [15:8] */
	w_val = (config->mpll_multiplier & 0xFF) << 8;
	phy_n550_write(MPLL_SETTINGS_2_G1_OVRD_VAL, w_val);

	// 0x4002 - [14:12] - mpll_tx_clk_div
	// 0x4002 - [11:11] - mpll_settings_ovrd_en = 1
	// 0x4002 - [10:0] - mpll_fracn_ctrl
	w_val = 0x0;
	w_val |= (config->mpll_tx_clk_div & 0x7) << 12;
	w_val |= 0x1 << 11;
	w_val |= config->mpll_fracn_ctrl & 0x7FF;
	phy_n550_write(MPLL_SETTINGS_3_G1_OVRD_VAL, w_val);

	// 0x4003 - [11:0] - mpll_ssc_freq_cnt_init = 0
	phy_n550_write(MPLL_SETTINGS_4_G1_OVRD_VAL, 0x1);

	// 0x4006 - [14:14] - txX_mpllb_sel
	// 0x4006 - [13:11] - txX_rate
	// 0x4006 - [10:0] - mpll_fracn_ctrl
	w_val = 0x0;
	w_val |= (config->tx_mpll_sel & 0x1) << 14;
	w_val |= (config->tx_rate & 0x7) << 11;
	w_val |= config->mpll_fracn_ctrl & 0x7FF;
	phy_n550_write(MPLL_SETTINGS_7_G1_OVRD_VAL, w_val);

	// 0x4042 - [9:6] - clk_lane = 0x8
	// 0x4042 - [5:2] - pixel_rep_factor
	// 0x4042 - [1:0] - color_depth
	w_val  = 0x0;
	w_val |= 0x200;
	w_val |= (pixel & 0xF) << 2;
	w_val |= cd & 0x3;
	phy_n550_write(CLK_CTRL_SETTING, w_val);

	for (lane_index = 0; lane_index < SHDMI_FRL_MAX_LANES; lane_index++) {
		// 0x5N11 - [0:0] - tmds_clk_ratio
		w_val = (config->clock > 340000) ? true : false;
		phy_n550_write(HDMI_SETTING + (lane_index * 0x100), w_val);

		/* ovrd_en = 1, txX_width = 3, txX_eq_main = 24 */
		/*
		* 0x5N00 - [10:10]: ovrd_en
		*        - [9:8]  : txX_width
		*        - [5:0]  : txX_eq_main
		* lane offset = 0x100
		*/
		w_val  = 0x0;
		w_val |= 0x1 << 10;
		w_val |= (0x3 & 0x3) << 8;
		w_val |= (0x18 & 0x1F);
		phy_n550_write(G1_SETTING_1 + (lane_index * 0x100), w_val);

		/* tx_pre = 0, tx_post = 0 */
		/*
		* 0x5N01 - [13:18]: tx_eq_pre
		*        - [5:0]  : tx_eq_post
		*/
		w_val = 0x0;
		phy_n550_write(G1_SETTING_2 + (lane_index * 0x100), w_val);
	}

	// 0x4041 - [14:14] - ovrd_en = 1
	// 0x4041 - [13:11] - tx_vboost_lvl = 5
	// 0x4041 - [10:10] - ref_clk_div2_en = 0
	// 0x4041 - [9:9] - ref_clk_mpll_div2_en = 0
	// 0x4041 - [8:6] - ref_range = 0
	// 0x4041 - [5:5] - mpll_word_div2_en = 0
	// 0x4041 - [4:4] - mpll_div10_clk_en = 1
	// 0x4041 - [3:3] - mpll_div8_clk_en = 0
	// 0x4041 - [2:0] - mpll_ana_hdmi_div = 1
	w_val = 0x5811;
	phy_n550_write(CMN_SETTINGS_2_ALL_OVRD_VAL, w_val);

	// 0x4040 - [14:12] - mpll_ssc_clk_sel = 0
	// 0x4040 - [11:9] - mpll_ssc_range = 0
	// 0x4040 - [8:8] - mpll_div_clk_en = 0
	// 0x4040 - [7:0] - mpll_div_multiplier = 0
	phy_n550_write(CMN_SETTINGS_1_ALL_OVRD_VAL, 0x0);
}

int phy_n550_get_lane_fsm_status(void)
{
	u16 lane0, lane1, lane2, lane3;
	unsigned char i = 0;
	unsigned char tries = 100;

	/* wait for fsm state */
	for (i = 0; i < tries; ++i) {
		udelay(50);

		lane0 = phy_n550_read(HDPCSLANE0_DIG_FSM_FSM_STATE) & 0x000F;
		lane1 = phy_n550_read(HDPCSLANE1_DIG_FSM_FSM_STATE) & 0x000F;
		lane2 = phy_n550_read(HDPCSLANE2_DIG_FSM_FSM_STATE) & 0x000F;
		lane3 = phy_n550_read(HDPCSLANE3_DIG_FSM_FSM_STATE) & 0x000F;

		if ((lane0 == 0x03) && (lane1 == 0x03) &&
		    (lane2 == 0x03) && (lane3 == 0x03))
			return 0;
	}

	hdmi_err("phy fsm unexpected state, lane0[0x%1x], lane1[0x%1x] lane2[0x%1x] lane3[0x%x]!!!\n",
			lane0, lane1, lane2, lane3);
	return -1;
}

unsigned char phy_n550_get_lane_pstate(void)
{
	u16 lane0, lane1, lane2, lane3;
	unsigned char i = 0;
	unsigned char tries = 100;

	// Wait for FSM STATE
	for (i = 0; i < tries; ++i) {
		udelay(50);

		lane0 = (phy_n550_read(LANEN_DIG_ASIC_TX_ASIC_IN_0) >> 6) & 0x3;
		lane1 = (phy_n550_read(LANEN_DIG_ASIC_TX_ASIC_IN_1) >> 6) & 0x3;
		lane2 = (phy_n550_read(LANEN_DIG_ASIC_TX_ASIC_IN_2) >> 6) & 0x3;
		lane3 = (phy_n550_read(LANEN_DIG_ASIC_TX_ASIC_IN_3) >> 6) & 0x3;

		if ((lane0 == 0x02) && (lane1 == 0x02) &&
		    (lane2 == 0x02) && (lane3 == 0x02))
			return true;
	}

	hdmi_err("phy fsm unexpected state, lane0[0x%1x], lane1[0x%1x] lane2[0x%1x] lane3[0x%x]!!!\n",
			lane0, lane1, lane2, lane3);
	return false;
}

int phy_n550_get_tmds_ratio(unsigned char lane)
{
	unsigned char val = 0;
	val = phy_n550_read((HDMI_SETTING + (lane * 0x100))) & BIT_TMDS_CLK_RATIO;
	hdmi_inf("phy 550 lane %d get ratio: %d\n", lane, val);

	return val;
}

int phy_n550_tmds_check_config(unsigned int link_clk)
{
	int i = 0;

	for (i = 0; phy_n550[i].clock != 0; i++) {
		if (link_clk == phy_n550[i].clock) {
			hdmi_inf("phy 550 check tmds link clock %u in table[%d].\n",
				link_clk, i);
			return 0;
		}
	}
	hdmi_inf("phy 550 can not support link clock: %d\n", link_clk);
	return -1;
}

int phy_n550_tmds_standby(void)
{
	int i = 0;
	phy_n550_write(MPLL_SETTINGS_3_G1_OVRD_VAL, 0x0);

	phy_n550_write(CMN_SETTINGS_2_ALL_OVRD_VAL, 0x0);
	for (i = 0; i < SHDMI_FRL_MAX_LANES; i++) {
		phy_n550_write(G1_SETTING_1 + (i * 0x100), 0x0);
	}

	return 0;
}