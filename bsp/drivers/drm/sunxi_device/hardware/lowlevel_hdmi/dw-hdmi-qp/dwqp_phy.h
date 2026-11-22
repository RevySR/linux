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

#ifndef _DWQP_PHY_H_
#define _DWQP_PHY_H_

struct _dwqp_phy_lane_s {
	unsigned int lane0;
	unsigned int lane1;
	unsigned int lane2;
	unsigned int lane3;
};

int dwqp_phy_i2cm_read(u16 addr, u16 *value);

void dwqp_phy_i2cm_write(u16 addr, u16 value);

void dwqp_phy_set_lane_mapping(struct _dwqp_phy_lane_s map);

void dwqp_phy_get_lane_mapping(struct _dwqp_phy_lane_s *map);

void dwqp_phy_set_hpd_protect(u8 state);

u8 dwqp_phy_get_hpd_protect(void);

void dwqp_phy_set_hpd_sense(u8 state);

u8 dwqp_phy_get_hpd_sense(void);

u8 dwqp_phy_get_hpd(void);

void dwqp_phy_set_power(unsigned char power);

u8 dwqp_phy_get_lane_power(u8 lane);

void dwqp_phy_reset_lane(u8 state);

void dwqp_phy_set_frl_rate(u8 rate);

u8 dwqp_phy_get_frl_rate(void);

int dwqp_phy_init(void);

int dwqp_phy_dump(void);

/**
 * direct access register
 */
#define CR_PARA_ADDR    	(0x0)
#define BIT_CR_PARA_ADDR			GENMASK(15, 0)

#define CR_PARA_WDATA   	(0x4)
#define BIT_CR_PARA_WDATA			GENMASK(15, 0)

#define CR_PARA_RDATA   	(0x8)
#define BIT_CR_PARA_RDATA			GENMASK(15, 0)

#define CR_PARA_CTRL    	(0xC)
#define BIT_CR_PARA_DIRECTION		GENMASK(16, 16)
#define BIT_CR_PARA_START			GENMASK(0, 0)

#define CR_PHY_CFG0     	(0x10)
#define BIT_ATE_MODE_EN				GENMASK(26, 26)
#define BIT_TEST_TX_REF_CLK_EN		GENMASK(25, 25)
#define BIT_TEST_POWER_DOWN			GENMASK(24, 24)
#define BIT_HDMI_LANE_MPLLA_SSC_EN	GENMASK(17, 17)
#define BIT_HDMI_LANE_MPLLB_SSC_EN	GENMASK(16, 16)
#define BIT_PHY_LANE3_DATA_SEL		GENMASK(15, 14)
#define BIT_PHY_LANE2_DATA_SEL		GENMASK(13, 12)
#define BIT_PHY_LANE1_DATA_SEL		GENMASK(11, 10)
#define BIT_PHY_LANE0_DATA_SEL		GENMASK(9, 8)
#define BIT_LANE_TX2RX_SER_LB_EN	GENMASK(7, 4)
#define BIT_HDMI_FORC_CR_INTERFACE	GENMASK(3, 3)
#define BIT_HDMI_CR_PARA_SEL		GENMASK(2, 2)
#define BIT_HDMI_SRAM_BYPASS		GENMASK(1, 1)
#define BIT_SRAM_BOOTLOAD_BYPASS	GENMASK(0, 0)

#define CR_PHY_CFG1     	(0x14)
#define BIT_HDMI_PCS_WIDTH          GENMASK(29, 28)
#define BIT_HDMI_FRL_RATE           GENMASK(27, 24)
#define BIT_HDMI_TX_DATAVALID       GENMASK(23, 20)
#define BIT_HDMI_LANE_RESET_EN		GENMASK(19, 16)
#define BIT_HDMI_LANE3_POWER_DOWN   GENMASK(15, 12)
#define BIT_HDMI_LANE2_POWER_DOWN   GENMASK(11, 8)
#define BIT_HDMI_LANE1_POWER_DOWN   GENMASK(7, 4)
#define BIT_HDMI_LANE0_POWER_DOWN   GENMASK(3, 0)

#define CR_PHY_CFG2     	(0x18)
#define BIT_TX_HP_PROT_EN_AO        GENMASK(28, 28)
#define BIT_SRAM_EXT_LD_DONE		GENMASK(24, 24)
#define BIT_HDMI_EN_HPD_RXENSE      GENMASK(20, 20)
#define BIT_HDMI_PAD_SEL			GENMASK(16, 16)
#define BIT_TX_DETRX_REQ			GENMASK(15, 12)
#define BIT_PHY_TIMEOUT_VAL			GENMASK(7, 0)

#define PHY_STS         	(0x1C)
#define BIT_DTB						GENMASK(29, 28)
#define BIT_SRAM_INIT_DONE			GENMASK(24, 24)
#define BIT_HDMI_HPD_STATUS         GENMASK(20, 20)
#define BIT_TX3_DETRX_RESULT		GENMASK(15, 15)
#define BIT_TX2_DETRX_RESULT		GENMASK(14, 14)
#define BIT_TX1_DETRX_RESULT		GENMASK(13, 13)
#define BIT_TX0_DETRX_RESULT		GENMASK(12, 12)
#define BIT_HDMI_LANE3_PHYSTATUS	GENMASK(3, 3)
#define BIT_HDMI_LANE2_PHYSTATUS	GENMASK(2, 2)
#define BIT_HDMI_LANE1_PHYSTATUS	GENMASK(1, 1)
#define BIT_HDMI_LANE0_PHYSTATUS	GENMASK(0, 0)

#define PHY_INT_EN      	(0x20)
#define BIT_HDMI_HPD_IRQ_EN			GENMASK(1, 1)
#define BIT_PHY_TIMEOUT_IRQ_EN		GENMASK(0, 0)

#define PHY_INT_STS     	(0x24)
#define BIT_HDMI_LANE3_PHYSTATUS_FFLAG	GENMASK(23, 23)
#define BIT_HDMI_LANE2_PHYSTATUS_FFLAG	GENMASK(22, 22)
#define BIT_HDMI_LANE1_PHYSTATUS_FFLAG	GENMASK(21, 21)
#define BIT_HDMI_LANE0_PHYSTATUS_FFLAG	GENMASK(20, 20)
#define BIT_HDMI_LANE3_PHYSTATUS_RFLAG	GENMASK(19, 19)
#define BIT_HDMI_LANE2_PHYSTATUS_RFLAG	GENMASK(18, 18)
#define BIT_HDMI_LANE1_PHYSTATUS_RFLAG	GENMASK(17, 17)
#define BIT_HDMI_LANE0_PHYSTATUS_RFLAG	GENMASK(16, 16)
#define BIT_HDMI_HPD_IRQ_STATUS			GENMASK(1, 1)
#define BIT_PHY_TIMEOUT_IRQ_STATUS		GENMASK(0, 0)

#endif /* _DWQP_PHY_H_ */