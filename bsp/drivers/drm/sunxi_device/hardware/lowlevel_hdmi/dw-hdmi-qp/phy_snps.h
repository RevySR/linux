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

#ifndef _PHY_SNPS_H_
#define _PHY_SNPS_H_

#include <linux/bits.h>


#define PHY_TIMEOUT 		100
#define PHY_MODEL_550		550

#define JTAG_TAP_ADDR_CMD	0
#define JTAG_TAP_WRITE_CMD	1
#define JTAG_TAP_DATA_CMD	2
#define JTAG_TAP_READ_CMD	3

#define PHY_POWER_ACTIVE    (0)
#define PGT_POWER_LOWEST    (3)

typedef enum {
	JTAG_NONE = 0,
	JTAG_FPGA,
	JTAG_PCS,
	JTAG_TC,
	JTAG_EARC,
	JTAG_MAX
} jtag_phy_master_cmdslaves_enum;

enum ctrl_data_tx {
	CTRL_DATA_TX0 = 0,
	CTRL_DATA_TX1,
	CTRL_DATA_TX2,
	CTRL_DATA_TX3,
};


struct lane_power_down {
	int lane0_power ;
	int lane1_power ;
	int lane2_power ;
	int lane3_power ;
};

/*****************************************************************************
 *                                                                           *
 *                   PHY Interface Configuration Registers                   *
 *                                                                           *
 *****************************************************************************/

//Tx PHY Configuration Signals
#define PHYTXCONFIG				0x00000000
#define PHYTXCONFIG_PHY_MODE_MASK		0x00000001
#define PHYTXCONFIG_PDDQ_MASK			0x00000002
#define PHYTXCONFIG_5VDIS_MASK			0x00000004

//PHY signals status register
#define PHY_STAT				0x00000004
#define PHY_STAT_TX_READY_MASK			0x00000001
#define PHY_STAT_PDDQ_ACK_MASK			0x00000002
#define PHY_STAT_HPD_MASK			    0x00000004
#define PHY_STAT_RXSENSE_MASK			0x00000008
#define PHY_STAT_LANE0_PHYSTATUS_MASK		0x00000010
#define PHY_STAT_LANE1_PHYSTATUS_MASK		0x00000020
#define PHY_STAT_LANE2_PHYSTATUS_MASK		0x00000040
#define PHY_STAT_LANE3_PHYSTATUS_MASK		0x00000080
#define PHY_STAT_ALL_LANES_PHYSTATUS_MASK	0x000000F0

//Interrupt PHYIF mute mask
#define PHY_IRQ_MUTE				0x00000008
#define PHY_IRQ_MUTE_TX_READY_MASK		0x00000001
#define PHY_IRQ_MUTE_PDDQ_ACK_MASK		0x00000002
#define PHY_IRQ_MUTE_HPD_MASK			0x00000004
#define PHY_IRQ_MUTE_RXSENSE_MASK		0x00000008
#define PHY_IRQ_MUTE_LANE0_PHYSTATUS_MASK	0x00000010
#define PHY_IRQ_MUTE_LANE1_PHYSTATUS_MASK	0x00000020
#define PHY_IRQ_MUTE_LANE2_PHYSTATUS_MASK	0x00000040
#define PHY_IRQ_MUTE_LANE3_PHYSTATUS_MASK	0x00000080

//Interrupt PHYIF register
#define PHY_IRQ					0x0000000C
#define PHY_IRQ_TX_READY_MASK			0x00000001
#define PHY_IRQ_PDDQ_ACK_MASK			0x00000002
#define PHY_IRQ_HPD_MASK			0x00000004
#define PHY_IRQ_RXSENSE_MASK			0x00000008
#define PHY_IRQ_LANE0_PHYSTATUS_MASK		0x00000010
#define PHY_IRQ_LANE1_PHYSTATUS_MASK		0x00000020
#define PHY_IRQ_LANE2_PHYSTATUS_MASK		0x00000040
#define PHY_IRQ_LANE3_PHYSTATUS_MASK		0x00000080

//PHY signals pre interrupt status register
#define PHY_INT					0x00000010
#define PHY_INT_TX_READY_MASK			0x00000001
#define PHY_INT_PDDQ_ACK_MASK			0x00000002
#define PHY_INT_HPD_MASK			0x00000004
#define PHY_INT_RXSENSE_MASK			0x00000008
#define PHY_INT_LANE0_PHYSTATUS_MASK		0x00000010
#define PHY_INT_LANE1_PHYSTATUS_MASK		0x00000020
#define PHY_INT_LANE2_PHYSTATUS_MASK		0x00000040
#define PHY_INT_LANE3_PHYSTATUS_MASK		0x00000080

//Interrupt PHYIF mask register
#define PHY_IRQ_MASK				0x00000014
#define PHY_IRQ_MASK_TX_READY_MASK		0x00000001
#define PHY_IRQ_MASK_PDDQ_ACK_MASK		0x00000002
#define PHY_IRQ_MASK_HPD_MASK			0x00000004
#define PHY_IRQ_MASK_RXSENSE_MASK		0x00000008
#define PHY_IRQ_MASK_LANE0_PHYSTATUS_MASK	0x00000010
#define PHY_IRQ_MASK_LANE1_PHYSTATUS_MASK	0x00000020
#define PHY_IRQ_MASK_LANE2_PHYSTATUS_MASK	0x00000040
#define PHY_IRQ_MASK_LANE3_PHYSTATUS_MASK	0x00000080
#define PHY_IRQ_MASK_ALL_LANES_PHYSTATUS_MASK	0x000000F0

//Interrupt PHYIF polarity register
#define PHY_IRQ_POL				0x00000018
#define PHY_IRQ_POL_TX_READY_MASK		0x00000001
#define PHY_IRQ_POL_PDDQ_ACK_MASK		0x00000002
#define PHY_IRQ_POL_HPD_MASK			0x00000004
#define PHY_IRQ_POL_RXSENSE_MASK		0x00000008
#define PHY_IRQ_POL_LANE0_PHYSTATUS_MASK	0x00000010
#define PHY_IRQ_POL_LANE1_PHYSTATUS_MASK	0x00000020
#define PHY_IRQ_POL_LANE2_PHYSTATUS_MASK	0x00000040
#define PHY_IRQ_POL_LANE3_PHYSTATUS_MASK	0x00000080
#define PHY_IRQ_POL_ALL_MASK			0x000000FF

//Lanes reset register
#define LANE_RSTN				0x00000030
#define LANE_RSTN_LANE0_MASK			0x00000001
#define LANE_RSTN_LANE1_MASK			0x00000002
#define LANE_RSTN_LANE2_MASK			0x00000004
#define LANE_RSTN_LANE3_MASK			0x00000008
#define LANE_RSTN_ALL_LANES_MASK		0x0000000F

//Lanes Powerdown register
#define LANE_POWERDOWN				0x00000034
#define LANE_POWERDOWN_LANE0_MASK		0x00000003
#define LANE_POWERDOWN_LANE1_MASK		0x0000000C
#define LANE_POWERDOWN_LANE2_MASK		0x00000030
#define LANE_POWERDOWN_LANE3_MASK		0x000000C0
#define LANE_POWERDOWN_ALL_LANES_MASK		0x000000FF

//Lanes Swing register
#define LANE_SWING				0x0000003C
#define LANE_SWING_LANE0_MASK			0x00000001
#define LANE_SWING_LANE1_MASK			0x00000002
#define LANE_SWING_LANE2_MASK			0x00000004
#define LANE_SWING_LANE3_MASK			0x00000008
#define LANE_SWING_ALL_LANES_MASK		0x0000000F

//PHY JTAG Master Address register
#define PHY_JTAG_MASTER_ADDR			0x00000050
#define PHY_JTAG_MASTER_ADDR_MASK		0x000000FF

//PHY JTAG Master Command register
#define PHY_JTAG_MASTER_CMD			0x00000054
#define PHY_JTAG_MASTER_CMD_MASK		0x00000003

//PHY JTAG Master Device ID register
#define PHY_JTAG_MASTER_DEVICE_ID		0x00000058
#define PHY_JTAG_MASTER_DEVICE_ID_MASK		0x0000000F

//PHY JTAG Master Start register
#define PHY_JTAG_MASTER_START			0x0000005C
#define PHY_JTAG_MASTER_START_IR_MASK		0x00000001
#define PHY_JTAG_MASTER_START_DR_MASK		0x00000002
#define PHY_JTAG_MASTER_START_TRST_MASK		0x00000004

//PHY JTAG Master Date Write register
#define PHY_JTAG_MASTER_DATAWR			0x00000060
#define PHY_JTAG_MASTER_DATAWR_MASK		0x0000FFFF

//PHY JTAG Master Data Read register
#define PHY_JTAG_MASTER_DATARD			0x00000064
#define PHY_JTAG_MASTER_DATARD_MASK		0x0000FFFF

//PHY JTAG Master Status register
#define PHY_JTAG_MASTER_STATUS			0x00000068
#define PHY_JTAG_MASTER_STATUS_DONE_MASK	0x00000001
#define PHY_JTAG_MASTER_STATUS_STATE_MASK	0x000000F0

//HDMI FRL Rate control register
#define PHY_FRL_RATE				0x00000070
#define PHY_FRL_RATE_MASK			0x0000000F

/*
 * hdpcs phy register. (PCS)
 */

#define LANEN_DIG_ASIC_TX_ASIC_IN_0		0x1018
#define LANEN_DIG_ASIC_TX_ASIC_IN_1		0x1118
#define LANEN_DIG_ASIC_TX_ASIC_IN_2		0x1218
#define LANEN_DIG_ASIC_TX_ASIC_IN_3		0x1318

#define MPLL_SETTINGS_1_G1_OVRD_VAL		0x4000
#define BIT_MPLL_BANDWIDTH_SSC_OFF_G1_OVRD_VAL	GENMASK(15, 0)

#define MPLL_SETTINGS_2_G1_OVRD_VAL		0x4001
#define MPLL_SETTINGS_3_G1_OVRD_VAL		0x4002
#define MPLL_SETTINGS_4_G1_OVRD_VAL		0x4003
#define MPLL_SETTINGS_7_G1_OVRD_VAL		0x4006
#define CMN_SETTINGS_1_ALL_OVRD_VAL		0x4040
#define CMN_SETTINGS_2_ALL_OVRD_VAL		0x4041
#define CLK_CTRL_SETTING				0x4042
#define G1_SETTING_1					0x5000
#define G1_SETTING_2					0x5001

#define HDMI_SETTING			(0x5011)
#define BIT_TMDS_CLK_RATIO          GENMASK(0, 0)

#define HDPCSLANE0_DIG_FSM_FSM_STATE	0x5049
#define HDPCSLANE1_DIG_FSM_FSM_STATE	0x5149
#define HDPCSLANE2_DIG_FSM_FSM_STATE	0x5249
#define HDPCSLANE3_DIG_FSM_FSM_STATE	0x5349

/***********************************************************************
 *  aks phy ops function
 ***********************************************************************/

int phy_n550_config_supported(unsigned char link, unsigned int link_clk);

unsigned int phy_n550_read(unsigned int addr);

void phy_n550_write(unsigned int addr, unsigned int value);

int phy_n550_get_lane_fsm_status(void);

void phy_n550_tmds_config(unsigned int link_clk, enum dwqp_color_bits_e color, enum dwqp_pixel_rep_e pixel);

unsigned char phy_n550_get_lane_pstate(void);

int phy_n550_get_tmds_ratio(unsigned char lane);

int phy_n550_tmds_check_config(unsigned int link_clk);

int phy_n550_tmds_standby(void);

#endif	/* _PHY_SNPS_H_ */
