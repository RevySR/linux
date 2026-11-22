/* SPDX-License-Identifier: GPL-2.0-or-later */
/*******************************************************************************
 * Allwinner SoCs hdmi2.1 cec driver.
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

enum phy_lanes_e{
	PHY_LANE0 = 0,
	PHY_LANE1,
	PHY_LANE2,
	PHY_LANE3,
	PHY_LANE_MAX,
};

enum dwqp_phy_lane {
	eDWQP_PHY_DATA0 = 0,
	eDWQP_PHY_DATA1 = 1,
	eDWQP_PHY_DATA2 = 2,
	eDWQP_PHY_DATA3 = 3,
};

struct _dwqp_phy_plat_s {
	unsigned int plat_id;
	int offset; /* offset from control */
	struct _dwqp_phy_lane_s lane_map;
};

struct _dwqp_phy_s {
	uintptr_t  base_addr;
	struct _dwqp_phy_plat_s *plat_data;
};

static struct _dwqp_phy_plat_s plat_sun55iw7p1 = {
	.plat_id = eHDMI_SUN55IW7P1,
	.offset  = 0x8B0000,
	.lane_map.lane0 = eDWQP_PHY_DATA2,
	.lane_map.lane1 = eDWQP_PHY_DATA3,
	.lane_map.lane2 = eDWQP_PHY_DATA0,
	.lane_map.lane3 = eDWQP_PHY_DATA1,
};

static struct _dwqp_phy_plat_s *plat_table[] = {
	&plat_sun55iw7p1,
};

static struct _dwqp_phy_s   dwqp_phy;

u32 dwqp_phy_read(u32 addr, u32 mask)
{
	u32 temp = (u32)readb((volatile void __iomem *)(dwqp_phy.base_addr + addr));

	return ((temp & mask) >> ((u32)ffs(mask) - 1));
}

void dwqp_phy_write(u32 addr, u32 mask, u32 value)
{
	u32 temp = (u32)readb((volatile void __iomem *)(dwqp_phy.base_addr + addr));

	temp &= ~(mask);
	temp |= (mask & (temp << ((u32)ffs(mask) - 1)));

	writeb(temp, (volatile void __iomem *)(dwqp_phy.base_addr + addr));
}

int dwqp_phy_i2cm_read(u16 addr, u16 *value)
{
	u32 state = 0;

	/* set read addr */
	dwqp_phy_write(CR_PARA_ADDR, BIT_CR_PARA_ADDR, addr);

	/* config read */
	dwqp_phy_write(CR_PARA_CTRL, BIT_CR_PARA_DIRECTION, 0x0);

	/* start indirect access */
	dwqp_phy_write(CR_PARA_CTRL, BIT_CR_PARA_START, 0x1);

	/* if 0 when addr indirect access done */
	do {
		state = dwqp_phy_read(CR_PARA_CTRL, BIT_CR_PARA_START);
	} while (state != 0);

	/* read value */
	*value = dwqp_phy_read(CR_PARA_RDATA, BIT_CR_PARA_RDATA);

	return 0;
}

void dwqp_phy_i2cm_write(u16 addr, u16 value)
{
	u32 state = 0;

	/* set write addr */
	dwqp_phy_write(CR_PARA_ADDR, BIT_CR_PARA_ADDR, addr);

	/* set write value */
	dwqp_phy_write(CR_PARA_WDATA, BIT_CR_PARA_WDATA, value);

	/* config write */
	dwqp_phy_write(CR_PARA_CTRL, BIT_CR_PARA_DIRECTION, 0x1);

	/* start indirect access */
	dwqp_phy_write(CR_PARA_CTRL, BIT_CR_PARA_START, 0x1);

	/* if 0 when addr indirect access done */
	do {
		state = dwqp_phy_read(CR_PARA_CTRL, BIT_CR_PARA_START);
	} while (state != 0);
}

void dwqp_phy_set_lane_mapping(struct _dwqp_phy_lane_s map)
{
	hdmi_inf("phy mapping: lane0 -> %d, lane1 -> %d, lane2 -> %d, lane3 -> %d\n",
		map.lane0, map.lane1, map.lane2, map.lane3);

	dwqp_phy_write(CR_PHY_CFG0, BIT_PHY_LANE3_DATA_SEL, map.lane3);
	dwqp_phy_write(CR_PHY_CFG0, BIT_PHY_LANE2_DATA_SEL, map.lane2);
	dwqp_phy_write(CR_PHY_CFG0, BIT_PHY_LANE1_DATA_SEL, map.lane1);
	dwqp_phy_write(CR_PHY_CFG0, BIT_PHY_LANE0_DATA_SEL, map.lane0);
}

void dwqp_phy_get_lane_mapping(struct _dwqp_phy_lane_s *map)
{
	map->lane0 = dwqp_phy_read(CR_PHY_CFG0, BIT_PHY_LANE0_DATA_SEL);
	map->lane1 = dwqp_phy_read(CR_PHY_CFG0, BIT_PHY_LANE1_DATA_SEL);
	map->lane2 = dwqp_phy_read(CR_PHY_CFG0, BIT_PHY_LANE2_DATA_SEL);
	map->lane3 = dwqp_phy_read(CR_PHY_CFG0, BIT_PHY_LANE3_DATA_SEL);
}

void dwqp_phy_set_hpd_protect(u8 state)
{
	dwqp_phy_write(CR_PHY_CFG2, BIT_TX_HP_PROT_EN_AO, state);
}

u8 dwqp_phy_get_hpd_protect(void)
{
	return dwqp_phy_read(CR_PHY_CFG2, BIT_TX_HP_PROT_EN_AO);
}

void dwqp_phy_set_hpd_sense(u8 state)
{
	dwqp_phy_write(CR_PHY_CFG2, BIT_HDMI_EN_HPD_RXENSE, state);
}

u8 dwqp_phy_get_hpd_sense(void)
{
	return dwqp_phy_read(CR_PHY_CFG2, BIT_HDMI_EN_HPD_RXENSE);
}

u8 dwqp_phy_get_hpd(void)
{
	return dwqp_phy_read(PHY_STS, BIT_HDMI_HPD_STATUS);
}

void dwqp_phy_set_power(unsigned char power)
{
	dwqp_phy_write(CR_PHY_CFG1, BIT_HDMI_LANE3_POWER_DOWN, power ? 0x0 : 0x3);
	dwqp_phy_write(CR_PHY_CFG1, BIT_HDMI_LANE2_POWER_DOWN, power ? 0x0 : 0x3);
	dwqp_phy_write(CR_PHY_CFG1, BIT_HDMI_LANE1_POWER_DOWN, power ? 0x0 : 0x3);
	dwqp_phy_write(CR_PHY_CFG1, BIT_HDMI_LANE0_POWER_DOWN, power ? 0x0 : 0x3);
}

u8 dwqp_phy_get_lane_power(u8 lane)
{
	if (lane == PHY_LANE0)
		return ((dwqp_phy_read(CR_PHY_CFG1, BIT_HDMI_LANE0_POWER_DOWN) == 0x3) ? false : true);

	if (lane == PHY_LANE1)
		return ((dwqp_phy_read(CR_PHY_CFG1, BIT_HDMI_LANE1_POWER_DOWN) == 0x3) ? false : true);

	if (lane == PHY_LANE2)
		return ((dwqp_phy_read(CR_PHY_CFG1, BIT_HDMI_LANE2_POWER_DOWN) == 0x3) ? false : true);

	if (lane == PHY_LANE3)
		return ((dwqp_phy_read(CR_PHY_CFG1, BIT_HDMI_LANE3_POWER_DOWN) == 0x3) ? false : true);

	return false;
}

void dwqp_phy_reset_lane(u8 state)
{
	dwqp_phy_write(CR_PHY_CFG1, BIT_HDMI_LANE_RESET_EN, state ? 0xF : 0x0);
}

void dwqp_phy_set_frl_rate(u8 rate)
{
	dwqp_phy_write(CR_PHY_CFG1, BIT_HDMI_FRL_RATE, rate);
}

u8 dwqp_phy_get_frl_rate(void)
{
	return dwqp_phy_read(CR_PHY_CFG1, BIT_HDMI_FRL_RATE);
}

int dwqp_phy_init(void)
{
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	int i = 0;

	for (i = 0; i < ARRAY_SIZE(plat_table); i++) {
		if (plat_table[i]->plat_id == hdmi->plat_id) {
			dwqp_phy.plat_data = plat_table[i];
		}
	}

	if (IS_ERR_OR_NULL(dwqp_phy.plat_data)) {
		hdmi_err("dwqp phy unmatch platform!\n");
		return -1;
	}

	dwqp_phy.base_addr = hdmi->ctrl_addr + dwqp_phy.plat_data->offset;

	/* set phy power disable */
	dwqp_phy_set_power(SHDMI_DISABLE);

	/* set phy reset status */
	dwqp_phy_reset_lane(SHDMI_ENABLE);

	/* set phy work rate in tmds */
	dwqp_phy_set_frl_rate(0x0);

	/* set phy lane mapping index */
	dwqp_phy_set_lane_mapping(dwqp_phy.plat_data->lane_map);

	/* set phy unreset status */
	dwqp_phy_reset_lane(SHDMI_DISABLE);

	/* set phy power enable */
	dwqp_phy_set_power(SHDMI_ENABLE);

	hdmi_inf("hdmi phy 550 init done!\n");
	return 0;
}

int dwqp_phy_dump(void)
{
	struct _dwqp_phy_lane_s map;
	char *link_string[] = {"TMDS", "3G3L", "6G3L", "6G4L", "8G4L", "10G4L", "12G4L"};
	unsigned char lane_power[PHY_LANE_MAX] = {0};

	lane_power[PHY_LANE0] = dwqp_phy_get_lane_power(PHY_LANE0);
	lane_power[PHY_LANE1] = dwqp_phy_get_lane_power(PHY_LANE1);
	lane_power[PHY_LANE2] = dwqp_phy_get_lane_power(PHY_LANE2);
	lane_power[PHY_LANE3] = dwqp_phy_get_lane_power(PHY_LANE3);
	dwqp_phy_get_lane_mapping(&map);

	printk("\n[phy]\n");
	printk(" - rate mode: %s \n", link_string[dwqp_phy_get_frl_rate()]);
	printk(" - state %d, rx_sense %d, protect %d\n",
		dwqp_phy_get_hpd(), dwqp_phy_get_hpd_sense(), dwqp_phy_get_hpd_protect());
	printk(" - power: lane0 %s, lane1 %s, lane2 %s, lane3 %s\n",
		lane_power[PHY_LANE0] ? "on" : "off", lane_power[PHY_LANE1] ? "on" : "off",
		lane_power[PHY_LANE2] ? "on" : "off", lane_power[PHY_LANE3] ? "on" : "off");
	printk(" - mapping: lane0 - data%d, lane1 - data%d, lane2 - data%d, lane3 - data%d\n",
		map.lane0, map.lane1, map.lane2, map.lane3);

	return 0;
}
