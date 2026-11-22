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

#ifndef _PHY_AW_H_
#define _PHY_AW_H_

/**
 * aw_phy_read - Read value from HDMI PHY register
 * @offset: Register offset
 * @data: Pointer to store the read result
 *
 * Read a 32-bit register value from the specified offset address of HDMI PHY.
 *
 * Return: 0 on success, negative error code on failure.
 */
int aw_phy_read(u8 offset, void *data);

/**
 * aw_phy_write - Write value to HDMI PHY register
 * @offset: Register offset
 * @data: Pointer to the value to be written
 *
 * Write a 32-bit value to the specified offset address of HDMI PHY.
 *
 * Return: 0 on success, negative error code on failure.
 */
int aw_phy_write(u8 offset, void *data);

/**
 * aw_phy_disconfig - disconfigure HDMI PHY
 * Return: 0 on success, negative error code on failure.
 */
int aw_phy_disconfig(void);

/**
 * aw_phy_config - Configure HDMI PHY
 *
 * Execute the complete configuration process for HDMI PHY, including reset,
 * MPLL setting, frequency division configuration, drive configuration,
 * clock setting and PHY enable.
 *
 * Return: 0 on success, negative error code on failure.
 */
int aw_phy_config(void);

/**
 * aw_phy_reset - Reset HDMI PHY
 *
 * Perform reset operation for HDMI PHY, disable all components and reset PLL.
 *
 * Return: 0 on success, negative error code on failure.
 */
int aw_phy_reset(void);

/**
 * aw_phy_resume - Resume HDMI PHY to working state
 *
 * Execute the resume process for HDMI PHY, including reset, MPLL configuration,
 * frequency division configuration, clock setting and PHY enable.
 *
 * Return: 0 on success, negative error code on failure.
 */
int aw_phy_resume(void);

/**
 * aw_phy_set_hpdrxsense - Set HDMI PHY RX sense function
 * @en: Enable/disable RX sense
 *
 * Enable or disable the RX sense function of HDMI PHY, which is used to detect
 * the presence of a sink device connected to the HDMI port.
 */
void aw_phy_set_hpdrxsense(u8 en);

/**
 * aw_phy_get_hpd - Get HDMI HPD (Hot Plug Detect) status
 *
 * Read the current status of the HPD signal, which indicates whether a display
 * device is connected to the HDMI port.
 *
 * Return: 1 if a display is connected (HPD high), 0 if no display is connected
 *         (HPD low).
 */
u8 aw_phy_get_hpd(void);
/**
 * aw_phy_dump - Dump HDMI PHY information
 * @buf: Buffer to store the dumped information
 *
 * Dump HDMI PHY status and configuration information to the provided buffer.
 * This function is typically used for debugging purposes to inspect the current
 * state of the PHY registers and settings.
 *
 * Return: Number of bytes written to the buffer on success.
 */
ssize_t aw_phy_dump(char *buf);

/**
 * aw_phy_init - Initialize HDMI PHY
 *
 * Initialize HDMI PHY, perform platform matching and address mapping.
 *
 * Return: 0 on success, negative error code on failure.
 */
int aw_phy_init(void);

/*******************************************************************************
 * allwinner hdmi phy register start
 ******************************************************************************/

union _AWPHY_CTL0_u {
	u32 dwval;
	struct {
		u32 res0                 : 4; /* [0:3] */
		u32 reg_ck_sel           : 1; /* [4] */
		u32 reg_ck_test_sel      : 1; /* [5] */
		u32 reg_csmps            : 2; /* [6:7] */
		u32 reg_den              : 4; /* [8:11] */
		u32 reg_plr              : 4; /* [12:15] */
		u32 enck                 : 1; /* [16] */
		u32 enldo_fs             : 1; /* [17] */
		u32 enldo                : 1; /* [18] */
		u32 res1                 : 1; /* [19] */
		u32 enbi                 : 4; /* [20:23] */
		u32 entx                 : 4; /* [24:27] */
		u32 fifo_disable         : 1; /* [28] */
		u32 fifo_enable          : 1; /* [29] */
		u32 res2                 : 2; /* [30:31] */
	} bits;
};

union _AWPHY_CTL1_u {
	u32 dwval;
	struct {
		u32 reg_sp2_0          : 4; /* [0:3] */
		u32 reg_sp2_1          : 4; /* [4:7] */
		u32 reg_sp2_2          : 4; /* [8:11] */
		u32 reg_sp2_3          : 4; /* [12:15] */
		u32 reg_bst0           : 2; /* [16:17] */
		u32 reg_bst1           : 2; /* [18:19] */
		u32 reg_bst2           : 2; /* [20:21] */
		u32 res0               : 4; /* [22:25] */
		u32 reg_swi            : 1; /* [26] */
		u32 res_scktmds        : 1; /* [27] */
		u32 res_res_s          : 2; /* [28:29] */
		u32 res1               : 2; /* [30:31] */
	} bits;
};

union _AWPHY_CTL2_u {
	u32 dwval;
	struct {
		u32 reg_p2opt           : 4; /* [0:3] */
		u32 reg_sp1_0           : 5; /* [4:8] */
		u32 reg_sp1_1           : 5; /* [9:13] */
		u32 reg_sp1_2           : 5; /* [14:18] */
		u32 reg_sp1_3           : 5; /* [19:23] */
		u32 reg_resdi           : 6; /* [24:29] */
		u32 phy_hpdo_mode       : 1; /* [30] */
		u32 phy_hpdo_mode_man   : 1; /* [31] */
	} bits;
};

union _AWPHY_CTL3_u {
	u32 dwval;
	struct {
		u32 reg_mc0            : 4; /* [0:3] */
		u32 reg_mc1            : 4; /* [4:7] */
		u32 reg_mc2            : 4; /* [8:11] */
		u32 reg_mc3            : 4; /* [12:15] */
		u32 reg_p2_0           : 4; /* [16:19] */
		u32 reg_p2_1           : 4; /* [20:23] */
		u32 reg_p2_2           : 4; /* [24:27] */
		u32 reg_p2_3           : 4; /* [28:31] */
	} bits;
};

union _AWPHY_CTL4_u {
	u32 dwval;
	struct {
		u32 reg_p1_0           : 5; /* [0:4] */
		u32 res0               : 3; /* [5:7] */
		u32 reg_p1_1           : 5; /* [8:12] */
		u32 res1               : 3; /* [13:15] */
		u32 reg_p1_2           : 5; /* [16:20] */
		u32 res2               : 3; /* [21:23] */
		u32 reg_p1_3           : 5; /* [24:28] */
		u32 res3               : 3; /* [29:31] */
	} bits;
};

union _AWPHY_CTL5_u {
	u32 dwval;
	struct {
		u32 encalog             : 1; /* [0] */
		u32 enib                : 1; /* [1] */
		u32 res0                : 2; /* [2:3] */
		u32 enp2s               : 4; /* [4:7] */
		u32 enrcal              : 1; /* [8] */
		u32 enres               : 1; /* [9] */
		u32 enresck             : 1; /* [10] */
		u32 reg_calsw           : 1; /* [11] */
		u32 reg_ckpdlyopt       : 1; /* [12] */
		u32 res1                : 3; /* [13:15] */
		u32 reg_p1opt           : 4; /* [16:19] */
		u32 en_hpdrxsense       : 1; /* [20] */
		u32 res_en              : 1; /* [21] */
		u32 res2                :10; /* [22:31] */
	} bits;
};

union _AWPHY_PLL_CTL0_u {
	u32 dwval;
	struct {
		u32 cp_cfg               : 3; /* [0:2] */
		u32 res0                 : 3; /* [3:5] */
		u32 postdiv              : 3; /* [6:8] */
		u32 sdrven               : 1; /* [9] */
		u32 divx1                : 1; /* [10] */
		u32 res1                 : 1; /* [11] */
		u32 div_pre              : 4; /* [12:15] */
		u32 div2_cktmds          : 1; /* [16] */
		u32 div2_ckbit           : 1; /* [17] */
		u32 cutfb                : 1; /* [18] */
		u32 res2                 : 1; /* [19] */
		u32 clr_dpth             : 2; /* [20:21] */
		u32 bypass_clrdpth       : 1; /* [22] */
		u32 switch_tmdsclk_div1  : 1; /* [23] */
		u32 pi_cfg               : 3; /* [24:26] */
		u32 res3                 : 1; /* [27] */
		u32 ldo_vout_sel         : 2; /* [28:29] */
		u32 cko_sel              : 2; /* [30:31] */
	} bits;
};

union _AWPHY_PLL_CTL1_u {
	u32 dwval;
	struct {
		u32 en_test              : 1; /* [0] */
		u32 en_2nd_sdm           : 1; /* [1] */
		u32 res0                 : 2; /* [2:3] */
		u32 en_dither            : 1; /* [4] */
		u32 en_pi                : 1; /* [5] */
		u32 reg_dither           : 2; /* [6:7] */
		u32 drv_ana              : 1; /* [8] */
		u32 lpf_cfg              : 1; /* [9] */
		u32 sckref               : 1; /* [10] */
		u32 mpll_reset           : 1; /* [11] */
		u32 mpll_en              : 1; /* [12] */
		u32 res1                 : 3; /* [13:15] */
		u32 pixel_rep            : 2; /* [16:17] */
		u32 unlock_mdsel         : 2; /* [18:19] */
		u32 tbase                : 9; /* [20:28] */
		u32 en_postdiv           : 1; /* [29] */
		u32 en_ldo_pll           : 1; /* [30] */
		u32 ctrl_clk_src         : 1; /* [31] */
	} bits;
};

union _AWPHY_AFIFO_CFG_u {
	u32 dwval;
	struct {
		u32 hdmi_afifo_error     : 1; /* [0] */
		u32 hdmi_afifo_error_det : 1; /* [1] */
		u32 res0                 :30; /* [2:31] */
	} bits;
};

union _AWPHY_MODULATOR_CFG0_u {
	u32 dwval;
	struct {
		u32 seed_in              :16; /* [0:15] */
		u32 seed_en              : 1; /* [16] */
		u32 step                 :12; /* [17:28] */
		u32 en_lock              : 1; /* [29] */
		u32 lock_mdsel           : 1; /* [30] */
		u32 en_ssc               : 1; /* [31] */
	} bits;
};

union _AWPHY_MODULATOR_CFG1_u {
	u32 dwval;
	struct {
		u32 divr_int             : 8; /* [0:7] */
		u32 divr_frace           :19; /* [8:26] */
		u32 res0                 : 5; /* [27:31] */
	} bits;
};

union _AWPHY_INDBG_CTRL_u {
	u32 dwval;
	struct {
		u32 txdata_debugmode     : 2; /* [0:1] */
		u32 res0                 :18; /* [2:19] */
		u32 sdai_debug           : 1; /* [20] */
		u32 sdai_debugmode       : 1; /* [21] */
		u32 res1                 : 2; /* [22:23] */
		u32 scli_debug           : 1; /* [24] */
		u32 scli_debugmode       : 1; /* [25] */
		u32 res2                 : 2; /* [26:27] */
		u32 hpdi_debug           : 1; /* [28] */
		u32 hpdi_debugmode       : 1; /* [29] */
		u32 res3                 : 2; /* [30:31] */
	} bits;
};

union _AWPHY_INDBG_TXD0_u {
	u32 dwval;
	struct {
		u32 txdata0_dbg          :32; /* [0:31] */
	} bits;
};

union _AWPHY_INDBG_TXD1_u {
	u32 dwval;
	struct {
		u32 txdata1_dbg          :32; /* [0:31] */
	} bits;
};

union _AWPHY_INDBG_TXD2_u {
	u32 dwval;
	struct {
		u32 txdata2_dbg          :32; /* [0:31] */
	} bits;
};

union _AWPHY_INDBG_TXD3_u {
	u32 dwval;
	struct {
		u32 txdata3_dbg          :32; /* [0:31] */
	} bits;
};

union _AWPHY_PLL_STS_u {
	u32 dwval;
	struct {
		u32 tx_ready_dly_status  : 1; /* [0] */
		u32 rxsense_dly_status   : 1; /* [1] */
		u32 res0                 : 2; /* [2:3] */
		u32 pll_lock_status      : 1; /* [4] */
		u32 rxsense_pre          : 1; /* [5] */
		u32 res1                 : 2; /* [6:7] */
		u32 phy_resdo2d_status   : 6; /* [8:13] */
		u32 res2                 : 4; /* [14:17] */
		u32 res3                 : 2; /* [18:19] */
		u32 phy_ceco_status      : 1; /* [20] */
		u32 phy_sdao_status      : 1; /* [21] */
		u32 phy_sclo_status      : 1; /* [22] */
		u32 phy_hpdo_status      : 1; /* [23] */
		u32 phy_cdetpck_status   : 1; /* [24] */
		u32 phy_cdetnck_status   : 1; /* [25] */
		u32 phy_cdetp_status     : 3; /* [26:28] */
		u32 phy_cdetn_status     : 3; /* [29:31] */
	} bits;
};

union _AWPHY_PRBS_CTL_u {
	u32 dwval;
	struct {
		u32 prbs_en              : 1; /* [0] */
		u32 prbs_start           : 1; /* [1] */
		u32 prbs_seq_gen         : 1; /* [2] */
		u32 prbs_seq_chk         : 1; /* [3] */
		u32 prbs_mode            : 4; /* [4:7] */
		u32 prbs_type            : 2; /* [8:9] */
		u32 prbs_clk_pol         : 1; /* [10] */
		u32 res0                 :21; /* [11:31] */
	} bits;
};

union _AWPHY_PRBS_SEED_GEN_u {
	u32 dwval;
	struct {
		u32 prbs_seed_gen        :32; /* [0:31] */
	} bits;
};

union _AWPHY_PRBS_SEED_CHK_u {
	u32 dwval;
	struct {
		u32 prbs_seed_chk        :32; /* [0:31] */
	} bits;
};

union _AWPHY_PRBS_SEED_NUM_u {
	u32 dwval;
	struct {
		u32 prbs_seed_num        :32; /* [0:31] */
	} bits;
};

union _AWPHY_PRBS_CYCLE_NUM_u {
	u32 dwval;
	struct {
		u32 prbs_cycle_num       :32; /* [0:31] */
	} bits;
};

union _AWPHY_PLL_ODLY_CFG_u {
	u32 dwval;
	struct {
		u32 tx_ready_dly_count  :15; /* [0:14] */
		u32 tx_ready_dly_reset  : 1; /* [15] */
		u32 rxsense_dly_count   :15; /* [16:30] */
		u32 rxsense_dly_reset   : 1; /* [31] */
	} bits;
};

union _AWPHY_CTL6_u {
	u32 dwval;
	struct {
		u32 clk_greate0_340m                 :10; /* [0:9] */
		u32 clk_greate1_340m                 :10; /* [10:19] */
		u32 clk_greate2_340m                 :10; /* [20:29] */
		u32 en_ckdat                         : 1; /* [30] */
		u32 switch_tmdsclk_div0              : 1; /* [31] */
	} bits;
};

union _AWPHY_CTL7_u {
	u32 dwval;
	struct {
		u32 clk_greate3_340m     :10; /* [0:9] */
		u32 res0                 : 2; /* [10:11] */
		u32 clk_low_340m         :10; /* [12:21] */
		u32 res1                 :10; /* [22:31] */
	} bits;
};

union _AWPHY_CTL8_u {
	u32 dwval;
	struct {
		u32 hdmi_use_gpio_pad    : 1; /* [0] */
		u32 res                  :31; /* [1:31] */
	} bits;
};

union _AWPHY_CTL9_u {
	u32 dwval;
	struct {
		u32 arc_en              : 1; /* [0] */
		u32 res0                :15; /* [1:15] */
		u32 phy_test_en         : 1; /* [16] */
		u32 phy_test_sel        : 1; /* [17] */
		u32 res1                :13; /* [18:30] */
	} bits;
};

union _AWPHY_HPD_DEB0_u {
	u32 dwval;
	struct {
		u32 hpd_deb_bypass      : 1; /* [0] */
		u32 res0                :31; /* [1:31] */
	} bits;
};

union _AWPHY_HPD_DEB1_u {
	u32 dwval;
	struct {
		u32 hpd_deb_rising_cnt  :32; /* [0:31] */
	} bits;
};

union _AWPHY_HPD_DEB2_u {
	u32 dwval;
	struct {
		u32 hpd_deb_falling_cnt :32; /* [0:31] */
	} bits;
};

union _AWPHY_INT_EN_u {
	u32 dwval;
	struct {
		u32 hpd_falling_int_en  : 1; /* [0] */
		u32 hpd_rising_int_en   : 1; /* [1] */
		u32 res0                :30; /* [2:31] */
	} bits;
};

union _AWPHY_INT_STS_u {
	u32 dwval;
	struct {
		u32 hpd_falling_int_sts : 1; /* [0] */
		u32 hpd_rising_int_sts  : 1; /* [1] */
		u32 res0                :30; /* [2:31] */
	} bits;
};
/*******************************************************************************
 * allwinner hdmi phy register end
 ******************************************************************************/

#endif	/* _PHY_AW_H_ */
