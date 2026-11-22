// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2020 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2025 haili@allwinnertech.com
 */

#include <linux/clk-provider.h>
#include <linux/io.h>
#include <linux/module.h>
#include <linux/of_address.h>
#include <linux/platform_device.h>

#include "ccu_common.h"
#include "ccu_reset.h"
#include "ccu_div.h"
#include "ccu_gate.h"
#include "ccu_mp.h"
#include "ccu_mult.h"
#include "ccu_nk.h"
#include "ccu_nkm.h"
#include "ccu_nkmp.h"
#include "ccu_nm.h"
#include "ccu_mux.h"
#include "ccu_sdm.h"
#include "ccu-sun55iw7.h"

#define SUNXI_CCU_VERSION	"0.1.5"
#define UPD_KEY_VALUE		0x8000000

/* ccu_des_start */
#define SUN55IW7_PLL_PERI0_CTRL_REG   0x00A0
static struct ccu_nm pll_peri0_clk = {
	.output			= BIT(27),
	.lock			= BIT(28),
	.lock_enable		= BIT(29),
	.enable			= BIT(31),
	.n			= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate		= 1272000000ULL,
	.max_rate		= 2520000000ULL,
	.sdm			= _SUNXI_CCU_SDM_INFO(BIT(24), 0x00A8),
	.common			= {
		.reg		= SUN55IW7_PLL_PERI0_CTRL_REG,
		.hw.init	= CLK_HW_INIT("pll-peri0", "dcxo24M",
					&ccu_nm_ops,
					CLK_SET_RATE_UNGATE |
					CLK_IS_CRITICAL),
	},
};

static SUNXI_CCU_M(pll_peri0_2x_clk, "pll-peri0-2x",
			"pll-peri0", SUN55IW7_PLL_PERI0_CTRL_REG,
			16, 3, 0);

static SUNXI_CCU_M(pll_peri0_800m_clk, "pll-peri0-800m",
			"pll-peri0", SUN55IW7_PLL_PERI0_CTRL_REG,
			20, 3, 0);

static SUNXI_CCU_M(pll_peri0_480m_clk, "pll-peri0-480m",
			"pll-peri0", SUN55IW7_PLL_PERI0_CTRL_REG,
			2, 3, 0);

static CLK_FIXED_FACTOR(pll_peri0_600m_clk, "pll-peri0-600m",
			"pll-peri0-2x", 2, 1, 0);

static CLK_FIXED_FACTOR(pll_peri0_400m_clk, "pll-peri0-400m",
			"pll-peri0-2x", 3, 1, 0);

static CLK_FIXED_FACTOR(pll_peri0_300m_clk, "pll-peri0-300m",
			"pll-peri0-600m", 2, 1, 0);

static CLK_FIXED_FACTOR(pll_peri0_200m_clk, "pll-peri0-200m",
			"pll-peri0-400m", 2, 1, 0);

static CLK_FIXED_FACTOR(pll_peri0_160m_clk, "pll-peri0-160m",
			"pll-peri0-480m", 3, 1, 0);

static CLK_FIXED_FACTOR(pll_peri0_150m_clk, "pll-peri0-150m",
			"pll-peri0-300m", 2, 1, 0);

static CLK_FIXED_FACTOR(pll_peri0_50m_clk, "pll-peri0-50m",
			"pll-peri0-150m", 3, 1, 0);

static CLK_FIXED_FACTOR(pll_peri0_48m_clk, "pll-peri0-48m",
			"pll-peri0-480m", 10, 1, 0);

static CLK_FIXED_FACTOR(pll_peri0_25m_clk, "pll-peri0-25m",
			"pll-peri0-150m", 6, 1, 0);

static CLK_FIXED_FACTOR(pll_peri0_16m_clk, "pll-peri0-16m",
			"pll-peri0-160m", 10, 1, 0);

static CLK_FIXED_FACTOR(pll_peri0_32k_clk, "pll-peri0-32k",
			"pll-peri0-2x", 36621, 1, 0);

#define SUN55IW7_PLL_PERI1_CTRL_REG   0x00C0
static struct ccu_sdm_setting pll_peri1_sdm_table[] = {
	{ .rate = 2457600000UL, .pattern = 0x8000CCCD, .m = 1, .n = 102 },
};
static struct ccu_nm pll_peri1_clk = {
	.output			= BIT(27),
	.lock			= BIT(28),
	.lock_enable		= BIT(29),
	.enable			= BIT(31),
	.n			= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate		= 1272000000ULL,
	.max_rate		= 2520000000ULL,
	.sdm			= _SUNXI_CCU_SDM(pll_peri1_sdm_table, BIT(24),
						0x00C8, BIT(31)),
	.common			= {
		.reg		= SUN55IW7_PLL_PERI1_CTRL_REG,
		.features       = CCU_FEATURE_SIGMA_DELTA_MOD,
		.hw.init	= CLK_HW_INIT("pll-peri1", "dcxo24M",
					&ccu_nm_ops,
					CLK_SET_RATE_UNGATE |
					CLK_IS_CRITICAL),
	},
};

static SUNXI_CCU_M(pll_peri1_2x_clk, "pll-peri1-2x",
			"pll-peri1", SUN55IW7_PLL_PERI1_CTRL_REG,
			16, 3, 0);

static SUNXI_CCU_M(pll_peri1_800m_clk, "pll-peri1-800m",
			"pll-peri1", SUN55IW7_PLL_PERI1_CTRL_REG,
			20, 3, 0);

static SUNXI_CCU_M(pll_peri1_480m_clk, "pll-peri1-480m",
			"pll-peri1", SUN55IW7_PLL_PERI1_CTRL_REG,
			2, 3, 0);

static CLK_FIXED_FACTOR(pll_peri1_600m_clk, "pll-peri1-600m",
			"pll-peri1-2x", 2, 1, 0);

static CLK_FIXED_FACTOR(pll_peri1_400m_clk, "pll-peri1-400m",
			"pll-peri1-2x", 3, 1, 0);

static CLK_FIXED_FACTOR(pll_peri1_300m_clk, "pll-peri1-300m",
			"pll-peri1-600m", 2, 1, 0);

static CLK_FIXED_FACTOR(pll_peri1_200m_clk, "pll-peri1-200m",
			"pll-peri1-400m", 2, 1, 0);

static CLK_FIXED_FACTOR(pll_peri1_160m_clk, "pll-peri1-160m",
			"pll-peri1-480m", 3, 1, 0);

static CLK_FIXED_FACTOR(pll_peri1_150m_clk, "pll-peri1-150m",
			"pll-peri1-300m", 2, 1, 0);

#define SUN55IW7_PLL_VIDEO0_CTRL_REG   0x0120
static struct ccu_nm pll_video0_clk = {
	.output			= BIT(27),
	.lock			= BIT(28),
	.lock_enable		= BIT(29),
	.enable			= BIT(31),
	.n			= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate		= 1272000000ULL,
	.max_rate		= 2520000000ULL,
	.sdm			= _SUNXI_CCU_SDM_INFO(BIT(24), 0x0128),
	.common			= {
		.reg		= SUN55IW7_PLL_VIDEO0_CTRL_REG,
		.hw.init	= CLK_HW_INIT("pll-video0", "dcxo24M",
					&ccu_nm_ops,
					CLK_SET_RATE_UNGATE |
					CLK_IGNORE_UNUSED),
	},
};

static SUNXI_CCU_M(pll_video0_4x_clk, "pll-video0-4x",
			"pll-video0", SUN55IW7_PLL_VIDEO0_CTRL_REG,
			20, 3, CLK_SET_RATE_PARENT);

static SUNXI_CCU_M(pll_video0_3x_clk, "pll-video0-3x",
			"pll-video0", SUN55IW7_PLL_VIDEO0_CTRL_REG,
			16, 3, CLK_SET_RATE_PARENT);

#define SUN55IW7_PLL_VIDEO1_CTRL_REG   0x0140
static struct ccu_nm pll_video1_clk = {
	.output			= BIT(27),
	.lock			= BIT(28),
	.lock_enable		= BIT(29),
	.enable			= BIT(31),
	.n			= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate		= 1272000000ULL,
	.max_rate		= 2520000000ULL,
	.sdm			= _SUNXI_CCU_SDM_INFO(BIT(24), 0x0128),
	.common			= {
		.reg		= SUN55IW7_PLL_VIDEO1_CTRL_REG,
		.hw.init	= CLK_HW_INIT("pll-video1", "dcxo24M",
					&ccu_nm_ops,
					CLK_SET_RATE_UNGATE |
					CLK_IGNORE_UNUSED),
	},
};

static SUNXI_CCU_M(pll_video1_4x_clk, "pll-video1-4x",
			"pll-video1", SUN55IW7_PLL_VIDEO1_CTRL_REG,
			20, 3, CLK_SET_RATE_PARENT);

static SUNXI_CCU_M(pll_video1_3x_clk, "pll-video1-3x",
			"pll-video1", SUN55IW7_PLL_VIDEO1_CTRL_REG,
			16, 3, CLK_SET_RATE_PARENT);

static CLK_FIXED_FACTOR(pll_video1_4x_div2_clk, "pll-video1-4x-div2",
			"pll-video1-4x", 2, 1, 0);

#define SUN55IW7_PLL_VE_CTRL_REG   0x0220
static struct ccu_nm pll_ve_clk = {
	.output			= BIT(27),
	.lock			= BIT(28),
	.lock_enable		= BIT(29),
	.enable			= BIT(31),
	.n			= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.m			= _SUNXI_CCU_DIV(20, 3),
	.min_rate		= 159000000ULL,
	.max_rate		= 2520000000ULL,
	.sdm			= _SUNXI_CCU_SDM_INFO(BIT(24), 0x0228),
	.common			= {
		.reg		= SUN55IW7_PLL_VE_CTRL_REG,
		.hw.init	= CLK_HW_INIT("pll-ve", "dcxo24M",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE),
	},
};
#define SUN55IW7_PLL_ADC_CTRL_REG   0x0240
static struct ccu_nm pll_adc_clk = {
	.output			= BIT(27),
	.lock			= BIT(28),
	.lock_enable		= BIT(29),
	.enable			= BIT(31),
	.n			= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.m			= _SUNXI_CCU_DIV(20, 3),
	.sdm			= _SUNXI_CCU_SDM_INFO(BIT(24), 0x0248),
	.min_rate		= 159000000ULL,
	.max_rate		= 2520000000ULL,
	.common			= {
		.reg		= SUN55IW7_PLL_ADC_CTRL_REG,
		.hw.init	= CLK_HW_INIT("pll-adc", "dcxo24M",
					&ccu_nm_ops,
					CLK_IGNORE_UNUSED),
	},
};

#define SUN55IW7_PLL_AUDIO0_CTRL_REG   0x0260
static struct ccu_sdm_setting pll_audio0_sdm_table[] = {
	{ .rate = 90316800, .pattern = 0xA00179A7, .m = 18, .n = 67 },	/* pll_audio0 22.5792*4 = 90.3168M */
};
static struct ccu_nm pll_audio0_clk = {
	.output			= BIT(27),
	.lock			= BIT(28),
	.lock_enable		= BIT(29),
	.enable			= BIT(31),
	.n			= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 65, 130),
	.m			= _SUNXI_CCU_DIV(16, 6),
	.sdm			= _SUNXI_CCU_SDM(pll_audio0_sdm_table, BIT(24),
						0x0268, BIT(31)),
	.min_rate               = 90316800,
	.common			= {
		.reg		= SUN55IW7_PLL_AUDIO0_CTRL_REG,
		.features	= CCU_FEATURE_SIGMA_DELTA_MOD,
		.hw.init	= CLK_HW_INIT("pll-audio0", "dcxo24M",
					&ccu_nm_ops,
					CLK_SET_RATE_UNGATE |
					CLK_IS_CRITICAL),
	},
};

static const char * const ahb_parents[] = { "dcxo24M", "rtc32k", "iosc", "pll-peri0-600m" };

static SUNXI_CCU_M_WITH_MUX(ahb_clk, "ahb", ahb_parents,
			0x0500, 0, 5, 24, 2, 0);

static const char * const apb_parents[] = { "dcxo24M", "rtc32k", "iosc", "pll-peri0-600m" };

static SUNXI_CCU_M_WITH_MUX(apb0_clk, "apb0", apb_parents,
			0x0510, 0, 5, 24, 2, 0);

static SUNXI_CCU_M_WITH_MUX(apb1_clk, "apb1", apb_parents,
			0x0518, 0, 5, 24, 2, 0);

static const char * const apb_uart_parents[] = { "dcxo24M", "rtc32k", "iosc", "pll-peri0-600m", "pll-peri0-480m" };

static SUNXI_CCU_M_WITH_MUX(apb_uart_clk, "apb-uart", apb_uart_parents,
			0x0538, 0, 5, 24, 3, 0);

static const char * const cpux_gic_parents[] = { "dcxo24M", "rtc32k", "iosc", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-300m" };

/*Noting: This formula maybe need to modify*/
static SUNXI_CCU_M_WITH_MUX_GATE(cpux_gic_clk, "cpux-gic",
			cpux_gic_parents, 0x0560,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_IGNORE_UNUSED);

static const char * const nsi_parents[] = { "dcxo24M", "pll-video1-3x", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m", "dfi-clk" };

static SUNXI_CCU_M_WITH_MUX_GATE_KEY(nsi_clk, "nsi",
			nsi_parents, 0x0580,
			0, 5,  /* M */
			24, 3,  /* mux */
			UPD_KEY_VALUE,
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_IGNORE_UNUSED);

static const char * const mbus_parents[] = { "dcxo24M", "pll-peri0-600m", "pll-ve", "pll-peri0-400m", "pll-video1-4x-div2", "pll-peri1-600m" };

static SUNXI_CCU_M_WITH_MUX_GATE_KEY(mbus_clk, "mbus",
			mbus_parents, 0x0588,
			0, 5,  /* M */
			24, 3,  /* mux */
			UPD_KEY_VALUE,
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(iommu_apb_bus_clk, "iommu-apb-bus",
			"dcxo24M",
			0x058C, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE_WITH_KEY(gmac0_axi_bus_clk, "gmac0-axi-bus",
			"dcxo24M", 0x05E4,
			MBUS_GATE_KEY_VALUE,
			BIT(11), 0);

static SUNXI_CCU_GATE_WITH_KEY(nand_mbus_bus_clk, "nand-mbus-bus",
			"dcxo24M", 0x05E4,
			MBUS_GATE_KEY_VALUE,
			BIT(5), 0);

static SUNXI_CCU_GATE_WITH_KEY(iommu_mbus_bus_clk, "iommu-mbus-bus",
			"dcxo24M", 0x05E4,
			MBUS_GATE_KEY_VALUE,
			BIT(4), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE_WITH_KEY(ce_sys_axi_bus_clk, "ce-sys-axi-bus",
			"dcxo24M", 0x05E4,
			MBUS_GATE_KEY_VALUE,
			BIT(2), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE_WITH_KEY(ve0_mbus_bus_clk, "ve0-mbus-bus",
			"dcxo24M", 0x05E4,
			MBUS_GATE_KEY_VALUE,
			BIT(1), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE_WITH_KEY(dma0_mbus_bus_clk, "dma0-mbus-bus",
			"dcxo24M", 0x05E4,
			MBUS_GATE_KEY_VALUE,
			BIT(0), 0);

static SUNXI_CCU_GATE(dma0_ahb_bus_clk, "dma0-ahb-bus",
			"dcxo24M",
			0x0704, BIT(0), 0);

static SUNXI_CCU_GATE(spinlock_ahb_bus_clk, "spinlock-ahb-bus",
			"dcxo24M",
			0x0724, BIT(0), 0);

static SUNXI_CCU_GATE(msgbox_cpux_ahb_bus_clk, "msgbox-cpux-ahb-bus",
			"dcxo24M",
			0x0744, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(msgbox_cpus_ahb_bus_clk, "msgbox-cpus-ahb-bus",
			"dcxo24M",
			0x074C, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(smcard_apb_bus_clk, "smcard-apb-bus",
			"dcxo24M",
			0x0770, BIT(0), 0);

static SUNXI_CCU_GATE(pwm0_apb_bus_clk, "pwm0-apb-bus",
			"dcxo24M",
			0x0784, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(dcu_bus_clk, "dcu-bus",
			"dcxo24M",
			0x07A4, BIT(0), 0);

static SUNXI_CCU_GATE(dap_ahb_bus_clk, "dap-ahb-bus",
			"dcxo24M",
			0x07AC, BIT(0), 0);

static SUNXI_CCU_GATE(cec_peri_bus_clk, "cec-peri-bus",
			"dcxo24M",
			0x07B0, BIT(0), 0);

static const char * const timer0_clk_parents[] = { "dcxo24M", "iosc", "rtc32k", "pll-peri0-200m" };

static struct ccu_div timer0_0_clk = {
	.enable			= BIT(31),
	.div			= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux			= _SUNXI_CCU_MUX(24, 3),  /* mux */
	.common			= {
		.reg		= 0x0800,
		.hw.init	= CLK_HW_INIT_PARENTS("timer0-0",
							timer0_clk_parents,
							&ccu_div_ops, 0),
	},
};

static struct ccu_div timer0_1_clk = {
	.enable			= BIT(31),
	.div			= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux			= _SUNXI_CCU_MUX(24, 3),  /* mux */
	.common			= {
		.reg		= 0x0804,
		.hw.init	= CLK_HW_INIT_PARENTS("timer0-1",
							timer0_clk_parents,
							&ccu_div_ops, 0),
	},
};

static struct ccu_div timer0_2_clk = {
	.enable			= BIT(31),
	.div			= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux			= _SUNXI_CCU_MUX(24, 3),  /* mux */
	.common			= {
		.reg		= 0x0808,
		.hw.init	= CLK_HW_INIT_PARENTS("timer0-2",
							timer0_clk_parents,
							&ccu_div_ops, 0),
	},
};

static SUNXI_CCU_GATE(timer0_ahb_bus_clk, "timer0-ahb-bus",
			"dcxo24M",
			0x0850, BIT(0), 0);

static const char * const de_parents[] = { "pll-video1-3x", "pll-video0-3x", "pll-adc", "pll-gpu", "pll-ve", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(de_clk, "de",
			de_parents, 0x0A00,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),  /* gate */
			CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(de0_ahb_bus_clk, "de0-ahb-bus",
			"dcxo24M",
			0x0A04, BIT(0), CLK_IGNORE_UNUSED);

static const char * const vep_parents[] = { "pll-video1-3x", "pll-video0-3x", "pll-adc", "pll-gpu", "pll-ve", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(vep_clk, "vep",
			vep_parents, 0x0A10,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),  /* gate */
			CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(vep_ahb_bus_clk, "vep-ahb-bus",
			"dcxo24M",
			0x0A14, BIT(0), CLK_IGNORE_UNUSED);

static const char * const ve0_parents[] = { "pll-ve", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m", "pll-peri0-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(ve0_clk, "ve0",
			ve0_parents, 0x0A80,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),  /* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(ve0_ahb_bus_clk, "ve0-ahb-bus",
			"dcxo24M",
			0x0A8C, BIT(0), 0);

static const char * const ce_sys_parents[] = { "dcxo24M", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m", "pll-video1-4x" };

static SUNXI_CCU_M_WITH_MUX_GATE(ce_sys_clk, "ce-sys",
			ce_sys_parents, 0x0AC0,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(ce_keysram_bus_clk, "ce-keysram-bus",
			"dcxo24M",
			0x0AC4, BIT(1), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(ce_sys_ahb_bus_clk, "ce-sys-ahb-bus",
			"dcxo24M",
			0x0AC4, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(dramc_ahb_bus_clk, "dramc-ahb-bus",
			"dcxo24M",
			0x0C0C, BIT(0), CLK_IGNORE_UNUSED);

static const char * const nand0_2x_parents[] = { "dcxo24M", "pll-peri0-400m", "pll-peri0-300m", "pll-peri1-400m", "pll-peri1-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(nand0_2x_clk, "nand0-2x",
			nand0_2x_parents, 0x0C80,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const nand0_ecc_parents[] = { "dcxo24M", "pll-peri0-400m", "pll-peri0-300m", "pll-peri1-400m", "pll-peri1-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(nand0_ecc_clk, "nand0-ecc",
			nand0_ecc_parents, 0x0C84,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(nand0_ahb_bus_clk, "nand0-ahb-bus",
			"dcxo24M",
			0x0C8C, BIT(0), 0);

static const char * const smhc_parents[] = { "dcxo24M", "pll-peri0-400m", "pll-peri0-300m", "pll-peri1-400m", "pll-peri1-300m" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(smhc0_clk, "smhc0",
			smhc_parents, 0x0D00,
			0, 5,  /* M */
			8, 5,  /* N */
			24, 3,  /* mux */
			BIT(31), CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(smhc0_ahb_bus_clk, "smhc0-ahb-bus",
			"dcxo24M",
			0x0D0C, BIT(0), 0);

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(smhc1_clk, "smhc1",
			smhc_parents, 0x0D10,
			0, 5,  /* M */
			8, 5,  /* N */
			24, 3,  /* mux */
			BIT(31), CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(smhc1_ahb_bus_clk, "smhc1-ahb-bus",
			"dcxo24M",
			0x0D1C, BIT(0), 0);

static const char * const smhc2_parents[] = { "dcxo24M", "pll-peri0-800m", "pll-peri0-600m", "pll-peri1-800m", "pll-peri1-600m" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(smhc2_clk, "smhc2",
			smhc2_parents, 0x0D20,
			0, 5,  /* M */
			8, 5,  /* N */
			24, 3,  /* mux */
			BIT(31), CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(smhc2_ahb_bus_clk, "smhc2-ahb-bus",
			"dcxo24M",
			0x0D2C, BIT(0), 0);

static SUNXI_CCU_GATE(uart0_apb_bus_clk, "uart0-apb-bus",
			"apb-uart",
			0x0E00, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(uart1_apb_bus_clk, "uart1-apb-bus",
			"apb-uart",
			0x0E04, BIT(0), 0);

static SUNXI_CCU_GATE(uart2_apb_bus_clk, "uart2-apb-bus",
			"apb-uart",
			0x0E08, BIT(0), 0);

static SUNXI_CCU_GATE(uart3_apb_bus_clk, "uart3-apb-bus",
			"apb-uart",
			0x0E0C, BIT(0), 0);

static SUNXI_CCU_GATE(twi0_apb_bus_clk, "twi0-apb-bus",
			"apb1",
			0x0E80, BIT(0), 0);

static SUNXI_CCU_GATE(twi1_apb_bus_clk, "twi1-apb-bus",
			"apb1",
			0x0E84, BIT(0), 0);

static SUNXI_CCU_GATE(twi2_apb_bus_clk, "twi2-apb-bus",
			"apb1",
			0x0E88, BIT(0), 0);

static SUNXI_CCU_GATE(twi3_apb_bus_clk, "twi3-apb-bus",
			"apb1",
			0x0E8C, BIT(0), 0);

static SUNXI_CCU_GATE(twi4_apb_bus_clk, "twi4-apb-bus",
			"apb1",
			0x0E90, BIT(0), 0);

static const char * const spi_parents[] = { "dcxo24M", "pll-peri0-480m", "pll-peri0-300m", "pll-peri0-200m", "pll-peri1-480m", "pll-peri1-300m", "pll-peri1-200m" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(spi0_clk, "spi0",
			spi_parents, 0x0F00,
			0, 5,  /* M */
			8, 5,  /* N */
			24, 3,  /* mux */
			BIT(31), 0);

static SUNXI_CCU_GATE(spi0_ahb_bus_clk, "spi0-ahb-bus",
			"dcxo24M",
			0x0F04, BIT(0), 0);

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(spi1_clk, "spi1",
			spi_parents, 0x0F08,
			0, 5,  /* M */
			8, 5,  /* N */
			24, 3,  /* mux */
			BIT(31), 0);

static SUNXI_CCU_GATE(spi1_ahb_bus_clk, "spi1-ahb-bus",
			"dcxo24M",
			0x0F0C, BIT(0), 0);

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(spi2_clk, "spi2",
			spi_parents, 0x0F10,
			0, 5,  /* M */
			8, 5,  /* N */
			24, 3,  /* mux */
			BIT(31), 0);

static SUNXI_CCU_GATE(spi2_ahb_bus_clk, "spi2-ahb-bus",
			"dcxo24M",
			0x0F14, BIT(0), 0);

static const char * const i2s_parents[] = { "pll-audio0", "pll-peri1-600m" };

static SUNXI_CCU_M_WITH_MUX_GATE(i2s0_clk, "i2s0",
			i2s_parents, 0x1200,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_M_WITH_MUX_GATE(i2s1_clk, "i2s1",
			i2s_parents, 0x1210,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_M_WITH_MUX_GATE(i2s2_clk, "i2s2",
			i2s_parents, 0x1220,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_M_WITH_MUX_GATE(i2s3_clk, "i2s3",
			i2s_parents, 0x1230,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(i2s3_apb_bus_clk, "i2s3-apb-bus",
			"dcxo24M",
			0x123C, BIT(0), 0);

static const char * const ahub_parents[] = { "pll-audio0", "pll-peri1-600m" };

static SUNXI_CCU_M_WITH_MUX_GATE(ahub_clk, "ahub",
			ahub_parents, 0x1240,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(ahub_apb_bus_clk, "ahub-apb-bus",
			"dcxo24M",
			0x124C, BIT(0), 0);

static const char * const owa0_tx_parents[] = { "pll-audio0", "pll-peri1-600m" };

static SUNXI_CCU_M_WITH_MUX_GATE(owa0_tx_clk, "owa0-tx",
			owa0_tx_parents, 0x1280,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static const char * const owa0_rx_parents[] = { "pll-peri0-400m", "pll-peri0-300m", "pll-audio0" };

static SUNXI_CCU_M_WITH_MUX_GATE(owa0_rx_clk, "owa0-rx",
			owa0_rx_parents, 0x1284,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(owa0_apb_bus_clk, "owa0-apb-bus",
			"dcxo24M",
			0x128C, BIT(0), 0);

static const char * const owa1_tx_parents[] = { "pll-audio0", "pll-peri1-600m" };

static SUNXI_CCU_M_WITH_MUX_GATE(owa1_tx_clk, "owa1-tx",
			owa1_tx_parents, 0x12A0,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static const char * const owa1_rx_parents[] = { "pll-peri0-400m", "pll-peri0-300m", "pll-audio0" };

static SUNXI_CCU_M_WITH_MUX_GATE(owa1_rx_clk, "owa1-rx",
			owa1_rx_parents, 0x12A4,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(owa1_apb_bus_clk, "owa1-apb-bus",
			"dcxo24M",
			0x12AC, BIT(0), 0);

static const char * const audiocodec0_dac_parents[] = { "pll-audio0", "pll-peri1-600m" };

static SUNXI_CCU_M_WITH_MUX_GATE(audiocodec0_dac_clk, "audiocodec0-dac",
			audiocodec0_dac_parents, 0x12E0,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static const char * const audiocodec0_adc_parents[] = { "pll-audio0", "pll-peri1-600m" };

static SUNXI_CCU_M_WITH_MUX_GATE(audiocodec0_adc_clk, "audiocodec0-adc",
			audiocodec0_adc_parents, 0x12E8,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(audiocodec0_apb_bus_clk, "audiocodec0-apb-bus",
			"dcxo24M",
			0x12EC, BIT(0), 0);

static SUNXI_CCU_GATE(usb0_bus_clk, "usb0-bus",
			"dcxo24M",
			0x1300, BIT(31), 0);

static SUNXI_CCU_GATE(usb0_dev_ahb_bus_clk, "usb0-dev-ahb-bus",
			"dcxo24M",
			0x1304, BIT(8), 0);

static SUNXI_CCU_GATE(usb0_ehci_ahb_bus_clk, "usb0-ehci-ahb-bus",
			"dcxo24M",
			0x1304, BIT(4), 0);

static SUNXI_CCU_GATE(usb0_ohci_ahb_bus_clk, "usb0-ohci-ahb-bus",
			"dcxo24M",
			0x1304, BIT(0), 0);

static SUNXI_CCU_GATE(usb1_bus_clk, "usb1-bus",
			"dcxo24M",
			0x1308, BIT(31), 0);

static SUNXI_CCU_GATE(usb1_ehci_ahb_bus_clk, "usb1-ehci-ahb-bus",
			"dcxo24M",
			0x130C, BIT(4), 0);

static SUNXI_CCU_GATE(usb1_ohci_ahb_bus_clk, "usb1-ohci-ahb-bus",
			"dcxo24M",
			0x130C, BIT(0), 0);

static SUNXI_CCU_GATE(usb2p0_sys_phy_ref_bus_clk, "usb2p0-sys-phy-ref-bus",
			"dcxo24M",
			0x1340, BIT(31), 0);

static SUNXI_CCU_GATE(usb2p0_sys_ahb_bus_clk, "usb2p0-sys-ahb-bus",
			"dcxo24M",
			0x1344, BIT(0), 0);

static SUNXI_CCU_GATE(usb2_u2_phy_ref_bus_clk, "usb2-u2-phy-ref-bus",
			"dcxo24M",
			0x1348, BIT(31), 0);

static const char * const usb2_suspend_parents[] = { "rtc32k", "dcxo24M" };

static SUNXI_CCU_M_WITH_MUX_GATE(usb2_suspend_clk, "usb2-suspend",
			usb2_suspend_parents, 0x1350,
			0, 5,  /* M */
			24, 1,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const usb2_ref_parents[] = { "dcxo24M", "pll-peri0-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(usb2_ref_clk, "usb2-ref",
			usb2_ref_parents, 0x1354,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const usb2_u3_only_utmi_parents[] = { "dcxo24M", "pll-peri0-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(usb2_u3_only_utmi_clk, "usb2-u3-only-utmi",
			usb2_u3_only_utmi_parents, 0x1360,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const usb2_u2_only_pipe_parents[] = { "dcxo24M", "pll-peri0-480m" };

static SUNXI_CCU_M_WITH_MUX_GATE(usb2_u2_only_pipe_clk, "usb2-u2-only-pipe",
			usb2_u2_only_pipe_parents, 0x1364,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const hsi_comb0_phy_cfg_parents[] = { "pll-peri0-600m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(hsi_comb0_phy_cfg_clk, "hsi-comb0-phy-cfg",
			hsi_comb0_phy_cfg_parents, 0x13C0,
			0, 5,  /* M */
			24, 1,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const hsi_comb0_phy_ref_parents[] = { "dcxo24M", "pll-peri0-200m" };

static SUNXI_CCU_M_WITH_MUX_GATE(hsi_comb0_phy_ref_clk, "hsi-comb0-phy-ref",
			hsi_comb0_phy_ref_parents, 0x13C4,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(hsi_axi_bus_clk, "hsi-axi-bus",
			"dcxo24M",
			0x13CC, BIT(1), 0);

static SUNXI_CCU_GATE(hsi_ahb_bus_clk, "hsi-ahb-bus",
			"dcxo24M",
			0x13CC, BIT(0), 0);

static const char * const hsi_axi_parents[] = { "dcxo24M", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(hsi_axi_clk, "hsi-axi",
			hsi_axi_parents, 0x13E0,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_M_WITH_GATE(gmac0_phy_clk, "gmac0-phy",
			"pll-peri0-150m", 0x1400, 0, 5, BIT(31), 0);

static SUNXI_CCU_GATE(gmac0_ahb_bus_clk, "gmac0-ahb-bus",
			"dcxo24M",
			0x140C, BIT(0), 0);

static const char * const tcon_lcd0_parents[] = { "pll-video0-4x", "pll-video1-4x", "pll-peri0-2x", "pll-peri1-2x", "pll-video0-3x", "pll-video1-3x" };

static SUNXI_CCU_M_WITH_MUX_GATE(tcon_lcd0_clk, "tcon-lcd0",
			tcon_lcd0_parents, 0x1500,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(tcon_lcd0_ahb_bus_clk, "tcon-lcd0-ahb-bus",
			"dcxo24M",
			0x1504, BIT(0), CLK_IGNORE_UNUSED);

static const char * const mipi_dsi0_parents[] = { "dcxo24M", "pll-peri0-200m", "pll-peri0-150m" };

static SUNXI_CCU_M_WITH_MUX_GATE(mipi_dsi0_clk, "mipi-dsi0",
			mipi_dsi0_parents, 0x1580,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(mipi_dsi0_ahb_bus_clk, "mipi-dsi0-ahb-bus",
			"dcxo24M",
			0x1584, BIT(0), CLK_IGNORE_UNUSED);

static const char * const combophy0_parents[] = { "pll-video0-4x", "pll-video1-4x", "pll-peri0-2x", "pll-peri1-2x", "pll-video0-3x", "pll-video1-3x" };

static SUNXI_CCU_M_WITH_MUX_GATE(combophy0_clk, "combophy0",
			combophy0_parents, 0x15C0,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(tcon_tv0_ahb_bus_clk, "tcon-tv0-ahb-bus",
			"dcxo24M",
			0x1604, BIT(0), CLK_IGNORE_UNUSED);

static const char * const tve_parents[] = { "pll-adc", "pll-video0-3x", "pll-video0-4x", "pll-video1-3x", "pll-video1-4x", "pll-peri0-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(tve_clk, "tve",
			tve_parents, 0x1620,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(tve_top_ahb_bus_clk, "tve-top-ahb-bus",
			"dcxo24M",
			0x1624, BIT(1), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(tve_ahb_bus_clk, "tve-ahb-bus",
			"dcxo24M",
			0x1624, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(tcon_tv1_ahb_bus_clk, "tcon-tv1-ahb-bus",
			"dcxo24M",
			0x1634, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(hdmi_tx_phy_pixel_bus_clk, "hdmi-tx-phy-pixel-bus",
			"pll-peri0-600m",
			0x167C, BIT(31), CLK_IGNORE_UNUSED);

static const char * const hdmi_tx_ref_parents[] = { "pll-peri0-200m", "pll-peri0-300m", "pll-peri0-800m" };

static SUNXI_CCU_M_WITH_MUX_GATE(hdmi_tx_ref_clk, "hdmi-tx-ref",
			hdmi_tx_ref_parents, 0x1680,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_IGNORE_UNUSED);

static const char * const hdmi_prep_parents[] = { "pll-video0-4x", "pll-peri0-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(hdmi_prep_clk, "hdmi-prep",
			hdmi_prep_parents, 0x1684,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_IGNORE_UNUSED);

static const char * const hdmi_linkqpclk_parents[] = { "pll-video0-4x", "pll-peri0-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(hdmi_linkqpclk_clk, "hdmi-linkqpclk",
			hdmi_linkqpclk_parents, 0x1688,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_IGNORE_UNUSED);

static const char * const hdmi_pixel_parents[] = { "pll-video0-4x", "pll-peri0-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(hdmi_pixel_clk, "hdmi-pixel",
			hdmi_pixel_parents, 0x168C,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(hdmi_hdcp_ahb_bus_clk, "hdmi-hdcp-ahb-bus",
			"dcxo24M",
			0x1690, BIT(1), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(hdmi_ahb_bus_clk, "hdmi-ahb-bus",
			"dcxo24M",
			0x1690, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(vo0_reg_ahb_bus_clk, "vo0-reg-ahb-bus",
			"dcxo24M",
			0x16C4, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(vo1_reg_ahb_bus_clk, "vo1-reg-ahb-bus",
			"dcxo24M",
			0x16D4, BIT(0), CLK_IGNORE_UNUSED);

static const char * const ledc_parents[] = { "dcxo24M", "pll-peri0-600m" };

static SUNXI_CCU_M_WITH_MUX_GATE(ledc_clk, "ledc",
			ledc_parents, 0x1700,
			0, 5,  /* M */
			24, 1,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(ledc_apb_bus_clk, "ledc-apb-bus",
			"dcxo24M",
			0x1704, BIT(0), 0);

static const char * const csi_master0_parents[] = { "dcxo24M", "pll-video1-4x", "pll-video1-3x", "pll-video0-4x", "pll-video0-3x", "pll-peri1-2x", "pll-peri1-480m" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(csi_master0_clk, "csi-master0",
			csi_master0_parents, 0x1800,
			0, 5,  /* M */
			8, 5,  /* N */
			24, 3,  /* mux */
			BIT(31), 0);

static const char * const csi_parents[] = { "pll-peri0-300m", "pll-peri0-400m", "pll-peri0-480m", "pll-video0-4x", "pll-video0-3x", "pll-peri1-2x", "pll-peri1-480m" };

static SUNXI_CCU_M_WITH_MUX_GATE(csi_clk, "csi",
			csi_parents, 0x1810,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const hrc_parents[] = { "pll-video1-3x", "pll-video0-3x", "pll-adc", "pll-gpu", "pll-ve", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(hrc_clk, "hrc",
			hrc_parents, 0x1820,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(hrc_bus_clk, "hrc-bus",
			"dcxo24M",
			0x1824, BIT(0), 0);

static const char * const hdmi_tcon_pclk_parents[] = { "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(hdmi_tcon_pclk_clk, "hdmi-tcon-pclk",
			hdmi_tcon_pclk_parents, 0x1830,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(hdmi_rx_bus_clk, "hdmi-rx-bus",
			"dcxo24M",
			0x1834, BIT(0), CLK_IGNORE_UNUSED);

static const char * const tvd_parents[] = { "dcxo24M", "pll-adc", "pll-video0-4x", "pll-video0-3x", "pll-video1-4x", "pll-video1-3x" };

static SUNXI_CCU_M_WITH_MUX_GATE(tvd_clk, "tvd",
			tvd_parents, 0x1840,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(tvd_top_ahb_bus_clk, "tvd-top-ahb-bus",
			"dcxo24M",
			0x1844, BIT(1), 0);

static SUNXI_CCU_GATE(tvd_bus_clk, "tvd-bus",
			"dcxo24M",
			0x1844, BIT(0), 0);

static const char * const tsdm_parents[] = { "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-200m" };

static SUNXI_CCU_M_WITH_MUX_GATE(tsdm_clk, "tsdm",
			tsdm_parents, 0x1850,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(tsdm_ahb_bus_clk, "tsdm-ahb-bus",
			"dcxo24M",
			0x1854, BIT(0), 0);

static SUNXI_CCU_GATE(tv_msi_lite_ahb_bus_clk, "tv-msi-lite-ahb-bus",
			"dcxo24M",
			0x1864, BIT(0), 0);

static SUNXI_CCU_GATE(video_in_ahb_bus_clk, "video-in-ahb-bus",
			"dcxo24M",
			0x1868, BIT(0), 0);

static SUNXI_CCU_GATE(tvin_sys_ahb_bus_clk, "tvin-sys-ahb-bus",
			"dcxo24M",
			0x1884, BIT(0), 0);

static SUNXI_CCU_GATE(pll_output_bypass_bus_clk, "pll-output-bypass-bus",
			"dcxo24M",
			0x1A20, BIT(0), 0);

static SUNXI_CCU_GATE(gmac0_aximon_bus_clk, "gmac0-aximon-bus",
			"dcxo24M",
			0x1C00, BIT(3), 0);

static SUNXI_CCU_GATE(hsi_aximon_bus_clk, "hsi-aximon-bus",
			"dcxo24M",
			0x1C00, BIT(2), 0);

static SUNXI_CCU_GATE(ce_sys_aximon_bus_clk, "ce-sys-aximon-bus",
			"dcxo24M",
			0x1C00, BIT(1), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(dcu_ahbmon_bus_clk, "dcu-ahbmon-bus",
			"dcxo24M",
			0x1C04, BIT(1), 0);

static SUNXI_CCU_GATE(cpu_sys_ahbmon_bus_clk, "cpu-sys-ahbmon-bus",
			"dcxo24M",
			0x1C04, BIT(0), 0);

static SUNXI_CCU_GATE(clk50m_clk, "clk50m",
			"pll-peri0-50m",
			0x1F30, BIT(4), 0);

static SUNXI_CCU_GATE(clk25m_clk, "clk25m",
			"pll-peri0-25m",
			0x1F30, BIT(3), 0);

static SUNXI_CCU_GATE(clk16m_clk, "clk16m",
			"pll-peri0-16m",
			0x1F30, BIT(2), 0);

static SUNXI_CCU_GATE(clk12m_clk, "clk12m",
			"sys12m",
			0x1F30, BIT(1), 0);

static SUNXI_CCU_GATE(clk24m_clk, "clk24m",
			"dcxo24M",
			0x1F30, BIT(0), 0);

static CLK_FIXED_FACTOR(sys_12m_clk, "sys12m", "clk24m", 2, 1, 0);

static const char * const clk27m_parents[] = { "pll-video0-4x" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(clk27m_clk, "clk27m",
			clk27m_parents, 0x1F34,
			0, 5,	/* M */
			8, 5,	/* P */
			24, 2,	/* mux */
			BIT(31), CLK_SET_RATE_NO_REPARENT);

static const char * const pclk_parents[] = { "apb0"};

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(pclk_clk, "pclk",
			pclk_parents, 0x1F38,
			0, 5,
			5, 5,
			24, 0,	/* mux */
			BIT(31), 0);

static const char * const fanout_rc_16m_parent[] = { "pll-peri0-16m", "rc-16m" };

static SUNXI_CCU_MUX(fanout_rc_16m_clk, "fanout-rc-16m", fanout_rc_16m_parent,
			0x1F3C, 31, 1, 0);

static const char * const fanout_parent[] = { "rtc32k", "clk12m", "clk16m", "clk24m", "clk25m", "clk27m", "pclk", "clk50m"};

static SUNXI_CCU_MUX_WITH_GATE(fanout2_clk, "fanout2",
			fanout_parent, 0x1F3C,
			6, 3,
			BIT(23), 0);

static SUNXI_CCU_MUX_WITH_GATE(fanout1_clk, "fanout1",
			fanout_parent, 0x1F3C,
			3, 3,
			BIT(22), 0);

static SUNXI_CCU_MUX_WITH_GATE(fanout0_clk, "fanout0",
			fanout_parent, 0x1F3C,
			0, 3,
			BIT(21), 0);

#if IS_ENABLED(CONFIG_PM_SLEEP)
static struct ccu_nm pll_peri0_sdm_pat0_clk = {
	.common	= {
	.reg	= 0xA8,
	},
};

static struct ccu_nm pll_peri1_sdm_pat0_clk = {
	.common	= {
	.reg	= 0xC8,
	},
};

static struct ccu_nm pll_video0_sdm_pat0_clk = {
	.common	= {
	.reg	= 0x128,
	},
};

static struct ccu_nm pll_video1_sdm_pat0_clk = {
	.common	= {
	.reg	= 0x148,
	},
};

static struct ccu_nm pll_ve_sdm_pat0_clk = {
	.common	= {
	.reg	= 0x228,
	},
};

static struct ccu_nm pll_adc_sdm_pat0_clk = {
	.common	= {
	.reg	= 0x248,
	},
};

static struct ccu_nm pll_audio0_sdm_pat0_clk = {
	.common	= {
		.reg	= 0x268,
	},
};
#endif
/* ccu_des_end */

/* rst_def_start */
static struct ccu_reset_map sun55iw7_ccu_resets[] = {
	[RST_BUS_NSI]			= { 0x0580, BIT(30) },
	[RST_BUS_NSI_CFG]		= { 0x0584, BIT(16) },
	[RST_BUS_DMA0]			= { 0x0704, BIT(16) },
	[RST_BUS_SPINLOCK]		= { 0x0724, BIT(16) },
	[RST_BUS_MSGBOX_CPUX]		= { 0x0744, BIT(16) },
	[RST_BUS_MSGBOX_CPU]		= { 0x074c, BIT(16) },
	[RST_BUS_SMCARD]		= { 0x0770, BIT(16) },
	[RST_BUS_PWM0]			= { 0x0784, BIT(16) },
	[RST_BUS_DCU]			= { 0x07a4, BIT(16) },
	[RST_BUS_DAP]			= { 0x07ac, BIT(16) },
	[RST_BUS_TIMER0]		= { 0x0850, BIT(16) },
	[RST_BUS_DE0]			= { 0x0a04, BIT(16) },
	[RST_BUS_VEP]			= { 0x0a14, BIT(16) },
	[RST_BUS_VE0]			= { 0x0a8c, BIT(16) },
	[RST_BUS_CE_SY]		= { 0x0ac4, BIT(17) },
	[RST_BUS_CE_KEYSRAM]		= { 0x0ac4, BIT(16) },
	[RST_BUS_DRAMC]		= { 0x0c0c, BIT(16) },
	[RST_BUS_NAND0]		= { 0x0c8c, BIT(16) },
	[RST_BUS_SMHC0]		= { 0x0d0c, BIT(16) },
	[RST_BUS_SMHC1]		= { 0x0d1c, BIT(16) },
	[RST_BUS_SMHC2]		= { 0x0d2c, BIT(16) },
	[RST_BUS_UART0]		= { 0x0e00, BIT(16) },
	[RST_BUS_UART1]		= { 0x0e04, BIT(16) },
	[RST_BUS_UART2]		= { 0x0e08, BIT(16) },
	[RST_BUS_UART3]		= { 0x0e0c, BIT(16) },
	[RST_BUS_TWI0]			= { 0x0e80, BIT(16) },
	[RST_BUS_TWI1]			= { 0x0e84, BIT(16) },
	[RST_BUS_TWI2]			= { 0x0e88, BIT(16) },
	[RST_BUS_TWI3]			= { 0x0e8c, BIT(16) },
	[RST_BUS_TWI4]			= { 0x0e90, BIT(16) },
	[RST_BUS_SPI0]			= { 0x0f04, BIT(16) },
	[RST_BUS_SPI1]			= { 0x0f0c, BIT(16) },
	[RST_BUS_SPI2]			= { 0x0f14, BIT(16) },
	[RST_BUS_I2S3]			= { 0x123c, BIT(16) },
	[RST_BUS_AHUB]			= { 0x124c, BIT(16) },
	[RST_BUS_OWA0]			= { 0x128c, BIT(16) },
	[RST_BUS_OWA1]			= { 0x12ac, BIT(16) },
	[RST_BUS_AUDIOCODEC0]		= { 0x12ec, BIT(16) },
	[RST_USB_0_DEV]		= { 0x1304, BIT(24) },
	[RST_USB_0_EHCI]		= { 0x1304, BIT(20) },
	[RST_USB_0_OHCI]		= { 0x1304, BIT(16) },
	[RST_USB_1_EHCI]		= { 0x130c, BIT(20) },
	[RST_USB_1_OHCI]		= { 0x130c, BIT(16) },
	[RST_USB_2P0_SY]		= { 0x1344, BIT(16) },
	[RST_USB_2]			= { 0x135c, BIT(16) },
	[RST_BUS_HSI_SY]		= { 0x13cc, BIT(16) },
	[RST_BUS_GMAC0_TOP_AHB]		= { 0x140c, BIT(18) },
	[RST_BUS_GMAC0_AXI]		= { 0x140c, BIT(17) },
	[RST_BUS_GMAC0_AHB]		= { 0x140c, BIT(16) },
	[RST_BUS_TCON_LCD0]		= { 0x1504, BIT(16) },
	[RST_BUS_LVDS0]		= { 0x1544, BIT(16) },
	[RST_BUS_MIPI_DSI0]		= { 0x1584, BIT(16) },
	[RST_BUS_TCON_TV0]		= { 0x1604, BIT(16) },
	[RST_BUS_TVE_TOP]		= { 0x1624, BIT(17) },
	[RST_BUS_TVE0]			= { 0x1624, BIT(16) },
	[RST_BUS_TCON_TV1]		= { 0x1634, BIT(16) },
	[RST_BUS_HDMI_TX_HDCP]		= { 0x1690, BIT(18) },
	[RST_BUS_HDMI_TX_PHY]		= { 0x1690, BIT(17) },
	[RST_BUS_HDMI_TX_CTRL]		= { 0x1690, BIT(16) },
	[RST_BUS_KSC]			= { 0x16a4, BIT(16) },
	[RST_BUS_VO0_REG]		= { 0x16c4, BIT(16) },
	[RST_BUS_VO1_REG]		= { 0x16d4, BIT(16) },
	[RST_BUS_VIDEO_OUT0]		= { 0x16e4, BIT(16) },
	[RST_BUS_LEDC]			= { 0x1704, BIT(16) },
	[RST_BUS_HRC]			= { 0x1824, BIT(16) },
	[RST_BUS_HDMI_RX]		= { 0x1834, BIT(16) },
	[RST_BUS_TVD_TOP]		= { 0x1844, BIT(17) },
	[RST_BUS_TVD0]			= { 0x1844, BIT(16) },
	[RST_BUS_TSDM]			= { 0x1854, BIT(16) },
	[RST_BUS_TVIN_MSI_LITE]		= { 0x1864, BIT(17) },
	[RST_BUS_TVIN_MSI_LITE_AHB]		= { 0x1864, BIT(16) },
	[RST_BUS_VIDEO_IN]		= { 0x1868, BIT(17) },
	[RST_BUS_VIDEO_IN_AHB]		= { 0x1868, BIT(16) },
	[RST_BUS_TVIN]			= { 0x1884, BIT(16) },
	[RST_BUS_GMAC0_AXIMON]		= { 0x1c00, BIT(19) },
	[RST_BUS_HSI_AXIMON]		= { 0x1c00, BIT(18) },
	[RST_BUS_CE_SYS_AXIMON]		= { 0x1c00, BIT(17) },
	[RST_BUS_DCU_AHBMON]		= { 0x1c04, BIT(17) },
	[RST_BUS_CPU_SYS_AHBMON]		= { 0x1c04, BIT(16) },
};
/* rst_def_end */

/* ccu_def_start */
static struct clk_hw_onecell_data sun55iw7_hw_clks = {
	.hws = {
		[CLK_PLL_PERI0]			= &pll_peri0_clk.common.hw,
		[CLK_PLL_PERI0_2X]		= &pll_peri0_2x_clk.common.hw,
		[CLK_PLL_PERI0_800M]		= &pll_peri0_800m_clk.common.hw,
		[CLK_PLL_PERI0_480M]		= &pll_peri0_480m_clk.common.hw,
		[CLK_PLL_PERI0_600M]		= &pll_peri0_600m_clk.hw,
		[CLK_PLL_PERI0_400M]		= &pll_peri0_400m_clk.hw,
		[CLK_PLL_PERI0_300M]		= &pll_peri0_300m_clk.hw,
		[CLK_PLL_PERI0_200M]		= &pll_peri0_200m_clk.hw,
		[CLK_PLL_PERI0_160M]		= &pll_peri0_160m_clk.hw,
		[CLK_PLL_PERI0_150M]		= &pll_peri0_150m_clk.hw,
		[CLK_PLL_PERI0_50M]		= &pll_peri0_50m_clk.hw,
		[CLK_PLL_PERI0_48M]		= &pll_peri0_48m_clk.hw,
		[CLK_PLL_PERI0_25M]		= &pll_peri0_25m_clk.hw,
		[CLK_PLL_PERI0_16M]		= &pll_peri0_16m_clk.hw,
		[CLK_PLL_PERI0_32K]		= &pll_peri0_32k_clk.hw,
		[CLK_PLL_PERI1]			= &pll_peri1_clk.common.hw,
		[CLK_PLL_PERI1_2X]		= &pll_peri1_2x_clk.common.hw,
		[CLK_PLL_PERI1_800M]		= &pll_peri1_800m_clk.common.hw,
		[CLK_PLL_PERI1_480M]		= &pll_peri1_480m_clk.common.hw,
		[CLK_PLL_PERI1_600M]		= &pll_peri1_600m_clk.hw,
		[CLK_PLL_PERI1_400M]		= &pll_peri1_400m_clk.hw,
		[CLK_PLL_PERI1_300M]		= &pll_peri1_300m_clk.hw,
		[CLK_PLL_PERI1_200M]		= &pll_peri1_200m_clk.hw,
		[CLK_PLL_PERI1_160M]		= &pll_peri1_160m_clk.hw,
		[CLK_PLL_PERI1_150M]		= &pll_peri1_150m_clk.hw,
		[CLK_PLL_VIDEO0]		= &pll_video0_clk.common.hw,
		[CLK_PLL_VIDEO0_4X]		= &pll_video0_4x_clk.common.hw,
		[CLK_PLL_VIDEO0_3X]		= &pll_video0_3x_clk.common.hw,
		[CLK_PLL_VIDEO1]		= &pll_video1_clk.common.hw,
		[CLK_PLL_VIDEO1_4X]		= &pll_video1_4x_clk.common.hw,
		[CLK_PLL_VIDEO1_3X]		= &pll_video1_3x_clk.common.hw,
		[CLK_PLL_VIDEO1_4X_DIV2]		= &pll_video1_4x_div2_clk.hw,
		[CLK_PLL_VE]			= &pll_ve_clk.common.hw,
		[CLK_PLL_ADC]			= &pll_adc_clk.common.hw,
		[CLK_PLL_AUDIO0]		= &pll_audio0_clk.common.hw,
		[CLK_AHB]			= &ahb_clk.common.hw,
		[CLK_APB0]			= &apb0_clk.common.hw,
		[CLK_APB1]			= &apb1_clk.common.hw,
		[CLK_APB_UART]			= &apb_uart_clk.common.hw,
		[CLK_CPUX_GIC]			= &cpux_gic_clk.common.hw,
		[CLK_NSI]			= &nsi_clk.common.hw,
		[CLK_MBUS]			= &mbus_clk.common.hw,
		[CLK_BUS_IOMMU_APB]		= &iommu_apb_bus_clk.common.hw,
		[CLK_BUS_GMAC0_AXI]		= &gmac0_axi_bus_clk.common.hw,
		[CLK_MBUS_BUS_NAND]		= &nand_mbus_bus_clk.common.hw,
		[CLK_MBUS_BUS_IOMMU]		= &iommu_mbus_bus_clk.common.hw,
		[CLK_BUS_CE_SYS_AXI]		= &ce_sys_axi_bus_clk.common.hw,
		[CLK_MBUS_BUS_VE0]		= &ve0_mbus_bus_clk.common.hw,
		[CLK_MBUS_BUS_DMA0]		= &dma0_mbus_bus_clk.common.hw,
		[CLK_BUS_DMA0_AHB]		= &dma0_ahb_bus_clk.common.hw,
		[CLK_BUS_SPINLOCK_AHB]		= &spinlock_ahb_bus_clk.common.hw,
		[CLK_BUS_MSGBOX_CPUX_AHB]	= &msgbox_cpux_ahb_bus_clk.common.hw,
		[CLK_BUS_MSGBOX_CPUS_AHB]	= &msgbox_cpus_ahb_bus_clk.common.hw,
		[CLK_BUS_SMCARD_APB]		= &smcard_apb_bus_clk.common.hw,
		[CLK_BUS_PWM0_APB]		= &pwm0_apb_bus_clk.common.hw,
		[CLK_BUS_DCU]			= &dcu_bus_clk.common.hw,
		[CLK_BUS_DAP_AHB]		= &dap_ahb_bus_clk.common.hw,
		[CLK_BUS_CEC_PERI]		= &cec_peri_bus_clk.common.hw,
		[CLK_TIMER0_0_CLK]		= &timer0_0_clk.common.hw,
		[CLK_TIMER0_1_CLK]		= &timer0_1_clk.common.hw,
		[CLK_TIMER0_2_CLK]		= &timer0_2_clk.common.hw,
		[CLK_BUS_TIMER0_AHB]		= &timer0_ahb_bus_clk.common.hw,
		[CLK_DE]			= &de_clk.common.hw,
		[CLK_BUS_DE0_AHB]		= &de0_ahb_bus_clk.common.hw,
		[CLK_VEP]			= &vep_clk.common.hw,
		[CLK_BUS_VEP_AHB]		= &vep_ahb_bus_clk.common.hw,
		[CLK_VE0]			= &ve0_clk.common.hw,
		[CLK_BUS_VE0_AHB]		= &ve0_ahb_bus_clk.common.hw,
		[CLK_CE_SYS]			= &ce_sys_clk.common.hw,
		[CLK_BUS_CE_KEYSRAM]		= &ce_keysram_bus_clk.common.hw,
		[CLK_BUS_CE_SYS_IP_AHB]		= &ce_sys_ahb_bus_clk.common.hw,
		[CLK_BUS_DRAMC_AHB]		= &dramc_ahb_bus_clk.common.hw,
		[CLK_NAND0_2X]			= &nand0_2x_clk.common.hw,
		[CLK_NAND0_ECC]			= &nand0_ecc_clk.common.hw,
		[CLK_BUS_NAND0_AHB]		= &nand0_ahb_bus_clk.common.hw,
		[CLK_SMHC0]			= &smhc0_clk.common.hw,
		[CLK_BUS_SMHC0_AHB]		= &smhc0_ahb_bus_clk.common.hw,
		[CLK_SMHC1]			= &smhc1_clk.common.hw,
		[CLK_BUS_SMHC1_AHB]		= &smhc1_ahb_bus_clk.common.hw,
		[CLK_SMHC2]			= &smhc2_clk.common.hw,
		[CLK_BUS_SMHC2_AHB]		= &smhc2_ahb_bus_clk.common.hw,
		[CLK_BUS_UART0_APB]		= &uart0_apb_bus_clk.common.hw,
		[CLK_BUS_UART1_APB]		= &uart1_apb_bus_clk.common.hw,
		[CLK_BUS_UART2_APB]		= &uart2_apb_bus_clk.common.hw,
		[CLK_BUS_UART3_APB]		= &uart3_apb_bus_clk.common.hw,
		[CLK_BUS_TWI0_APB]		= &twi0_apb_bus_clk.common.hw,
		[CLK_BUS_TWI1_APB]		= &twi1_apb_bus_clk.common.hw,
		[CLK_BUS_TWI2_APB]		= &twi2_apb_bus_clk.common.hw,
		[CLK_BUS_TWI3_APB]		= &twi3_apb_bus_clk.common.hw,
		[CLK_BUS_TWI4_APB]		= &twi4_apb_bus_clk.common.hw,
		[CLK_SPI0]			= &spi0_clk.common.hw,
		[CLK_BUS_SPI0_AHB]		= &spi0_ahb_bus_clk.common.hw,
		[CLK_SPI1]			= &spi1_clk.common.hw,
		[CLK_BUS_SPI1_AHB]		= &spi1_ahb_bus_clk.common.hw,
		[CLK_SPI2]			= &spi2_clk.common.hw,
		[CLK_BUS_SPI2_AHB]		= &spi2_ahb_bus_clk.common.hw,
		[CLK_I2S0]			= &i2s0_clk.common.hw,
		[CLK_I2S1]			= &i2s1_clk.common.hw,
		[CLK_I2S2]			= &i2s2_clk.common.hw,
		[CLK_I2S3]			= &i2s3_clk.common.hw,
		[CLK_BUS_I2S3_APB]		= &i2s3_apb_bus_clk.common.hw,
		[CLK_AHUB]			= &ahub_clk.common.hw,
		[CLK_BUS_AHUB_APB]		= &ahub_apb_bus_clk.common.hw,
		[CLK_OWA0_TX]			= &owa0_tx_clk.common.hw,
		[CLK_OWA0_RX]			= &owa0_rx_clk.common.hw,
		[CLK_BUS_OWA0_APB]		= &owa0_apb_bus_clk.common.hw,
		[CLK_OWA1_TX]			= &owa1_tx_clk.common.hw,
		[CLK_OWA1_RX]			= &owa1_rx_clk.common.hw,
		[CLK_BUS_OWA1_APB]		= &owa1_apb_bus_clk.common.hw,
		[CLK_AUDIOCODEC0_DAC]		= &audiocodec0_dac_clk.common.hw,
		[CLK_AUDIOCODEC0_ADC]		= &audiocodec0_adc_clk.common.hw,
		[CLK_BUS_AUDIOCODEC0_APB]		= &audiocodec0_apb_bus_clk.common.hw,
		[CLK_BUS_USB0]			= &usb0_bus_clk.common.hw,
		[CLK_BUS_USB0_DEV_AHB]		= &usb0_dev_ahb_bus_clk.common.hw,
		[CLK_BUS_USB0_EHCI_AHB]		= &usb0_ehci_ahb_bus_clk.common.hw,
		[CLK_BUS_USB0_OHCI_AHB]		= &usb0_ohci_ahb_bus_clk.common.hw,
		[CLK_BUS_USB1]			= &usb1_bus_clk.common.hw,
		[CLK_BUS_USB1_EHCI_AHB]		= &usb1_ehci_ahb_bus_clk.common.hw,
		[CLK_BUS_USB1_OHCI_AHB]		= &usb1_ohci_ahb_bus_clk.common.hw,
		[CLK_BUS_USB2P0_SYS_PHY_REF]		= &usb2p0_sys_phy_ref_bus_clk.common.hw,
		[CLK_BUS_USB2P0_SYS_AHB]		= &usb2p0_sys_ahb_bus_clk.common.hw,
		[CLK_BUS_USB2_U2_PHY_REF]		= &usb2_u2_phy_ref_bus_clk.common.hw,
		[CLK_USB2_SUSPEND]		= &usb2_suspend_clk.common.hw,
		[CLK_USB2_REF]			= &usb2_ref_clk.common.hw,
		[CLK_USB2_U3_ONLY_UTMI]		= &usb2_u3_only_utmi_clk.common.hw,
		[CLK_USB2_U2_ONLY_PIPE]		= &usb2_u2_only_pipe_clk.common.hw,
		[CLK_HSI_COMB0_PHY_CFG]		= &hsi_comb0_phy_cfg_clk.common.hw,
		[CLK_HSI_COMB0_PHY_REF]		= &hsi_comb0_phy_ref_clk.common.hw,
		[CLK_BUS_HSI_AXI]		= &hsi_axi_bus_clk.common.hw,
		[CLK_BUS_HSI_AHB]		= &hsi_ahb_bus_clk.common.hw,
		[CLK_HSI_AXI]			= &hsi_axi_clk.common.hw,
		[CLK_GMAC0_PHY]			= &gmac0_phy_clk.common.hw,
		[CLK_BUS_GMAC0_AHB]		= &gmac0_ahb_bus_clk.common.hw,
		[CLK_TCON_LCD0]			= &tcon_lcd0_clk.common.hw,
		[CLK_BUS_TCON_LCD0_AHB]		= &tcon_lcd0_ahb_bus_clk.common.hw,
		[CLK_MIPI_DSI0]			= &mipi_dsi0_clk.common.hw,
		[CLK_BUS_MIPI_DSI0_AHB]		= &mipi_dsi0_ahb_bus_clk.common.hw,
		[CLK_COMBOPHY0]			= &combophy0_clk.common.hw,
		[CLK_BUS_TCON_TV0_AHB]		= &tcon_tv0_ahb_bus_clk.common.hw,
		[CLK_TVE]			= &tve_clk.common.hw,
		[CLK_BUS_TVE_TOP_AHB]		= &tve_top_ahb_bus_clk.common.hw,
		[CLK_BUS_TVE_AHB]		= &tve_ahb_bus_clk.common.hw,
		[CLK_BUS_TCON_TV1_AHB]		= &tcon_tv1_ahb_bus_clk.common.hw,
		[CLK_BUS_HDMI_TX_PHY_PIXEL]		= &hdmi_tx_phy_pixel_bus_clk.common.hw,
		[CLK_HDMI_TX_REF]		= &hdmi_tx_ref_clk.common.hw,
		[CLK_HDMI_PREP]			= &hdmi_prep_clk.common.hw,
		[CLK_HDMI_LINKQPCLK]		= &hdmi_linkqpclk_clk.common.hw,
		[CLK_HDMI_PIXEL]		= &hdmi_pixel_clk.common.hw,
		[CLK_BUS_HDMI_HDCP_AHB]		= &hdmi_hdcp_ahb_bus_clk.common.hw,
		[CLK_BUS_HDMI_AHB]		= &hdmi_ahb_bus_clk.common.hw,
		[CLK_BUS_VO0_REG_AHB]		= &vo0_reg_ahb_bus_clk.common.hw,
		[CLK_BUS_VO1_REG_AHB]		= &vo1_reg_ahb_bus_clk.common.hw,
		[CLK_LEDC]			= &ledc_clk.common.hw,
		[CLK_BUS_LEDC_APB]		= &ledc_apb_bus_clk.common.hw,
		[CLK_CSI_MASTER0]		= &csi_master0_clk.common.hw,
		[CLK_CSI]			= &csi_clk.common.hw,
		[CLK_HRC]			= &hrc_clk.common.hw,
		[CLK_BUS_HRC]			= &hrc_bus_clk.common.hw,
		[CLK_HDMI_TCON_PCLK]		= &hdmi_tcon_pclk_clk.common.hw,
		[CLK_BUS_HDMI_RX]		= &hdmi_rx_bus_clk.common.hw,
		[CLK_TVD]			= &tvd_clk.common.hw,
		[CLK_BUS_TVD_TOP_AHB]		= &tvd_top_ahb_bus_clk.common.hw,
		[CLK_BUS_TVD]			= &tvd_bus_clk.common.hw,
		[CLK_TSDM]			= &tsdm_clk.common.hw,
		[CLK_BUS_TSDM_AHB]		= &tsdm_ahb_bus_clk.common.hw,
		[CLK_BUS_TV_MSI_LITE_AHB]	= &tv_msi_lite_ahb_bus_clk.common.hw,
		[CLK_BUS_VIDEO_IN_AHB]		= &video_in_ahb_bus_clk.common.hw,
		[CLK_BUS_TVIN_SYS_AHB]		= &tvin_sys_ahb_bus_clk.common.hw,
		[CLK_BUS_PLL_OUTPUT_BYPASS]	= &pll_output_bypass_bus_clk.common.hw,
		[CLK_BUS_GMAC0_AXIMON]		= &gmac0_aximon_bus_clk.common.hw,
		[CLK_BUS_HSI_AXIMON]		= &hsi_aximon_bus_clk.common.hw,
		[CLK_BUS_CE_SYS_AXIMON]		= &ce_sys_aximon_bus_clk.common.hw,
		[CLK_BUS_DCU_AHBMON]		= &dcu_ahbmon_bus_clk.common.hw,
		[CLK_BUS_CPU_SYS_AHBMON]	= &cpu_sys_ahbmon_bus_clk.common.hw,
		[CLK_CLK50M]			= &clk50m_clk.common.hw,
		[CLK_CLK25M]			= &clk25m_clk.common.hw,
		[CLK_CLK16M]			= &clk16m_clk.common.hw,
		[CLK_CLK12M]			= &clk12m_clk.common.hw,
		[CLK_CLK24M]			= &clk24m_clk.common.hw,
		[CLK_SYS_12M]			= &sys_12m_clk.hw,
		[CLK_CLK27M]			= &clk27m_clk.common.hw,
		[CLK_PCLK]			= &pclk_clk.common.hw,
		[CLK_FANOUT_RC_16M]		= &fanout_rc_16m_clk.common.hw,
		[CLK_FANOUT2]			= &fanout2_clk.common.hw,
		[CLK_FANOUT1]			= &fanout1_clk.common.hw,
		[CLK_FANOUT0]			= &fanout0_clk.common.hw,
	},
	.num = CLK_NUMBER,
};
/* ccu_def_end */

static struct ccu_common *sun55iw7_ccu_clks[] = {
	&pll_peri0_clk.common,
	&pll_peri0_2x_clk.common,
	&pll_peri0_800m_clk.common,
	&pll_peri0_480m_clk.common,
	&pll_peri1_clk.common,
	&pll_peri1_2x_clk.common,
	&pll_peri1_800m_clk.common,
	&pll_peri1_480m_clk.common,
	&pll_video0_clk.common,
	&pll_video0_4x_clk.common,
	&pll_video0_3x_clk.common,
	&pll_video1_clk.common,
	&pll_video1_4x_clk.common,
	&pll_video1_3x_clk.common,
	&pll_ve_clk.common,
	&pll_adc_clk.common,
	&pll_audio0_clk.common,
	&ahb_clk.common,
	&apb0_clk.common,
	&apb1_clk.common,
	&apb_uart_clk.common,
	&cpux_gic_clk.common,
	&nsi_clk.common,
	&mbus_clk.common,
	&iommu_apb_bus_clk.common,
	&gmac0_axi_bus_clk.common,
	&nand_mbus_bus_clk.common,
	&iommu_mbus_bus_clk.common,
	&ce_sys_axi_bus_clk.common,
	&ve0_mbus_bus_clk.common,
	&dma0_mbus_bus_clk.common,
	&dma0_ahb_bus_clk.common,
	&spinlock_ahb_bus_clk.common,
	&msgbox_cpux_ahb_bus_clk.common,
	&msgbox_cpus_ahb_bus_clk.common,
	&smcard_apb_bus_clk.common,
	&pwm0_apb_bus_clk.common,
	&dcu_bus_clk.common,
	&dap_ahb_bus_clk.common,
	&cec_peri_bus_clk.common,
	&timer0_0_clk.common,
	&timer0_1_clk.common,
	&timer0_2_clk.common,
	&timer0_ahb_bus_clk.common,
	&de_clk.common,
	&de0_ahb_bus_clk.common,
	&vep_clk.common,
	&vep_ahb_bus_clk.common,
	&ve0_clk.common,
	&ve0_ahb_bus_clk.common,
	&ce_sys_clk.common,
	&ce_keysram_bus_clk.common,
	&ce_sys_ahb_bus_clk.common,
	&dramc_ahb_bus_clk.common,
	&nand0_2x_clk.common,
	&nand0_ecc_clk.common,
	&nand0_ahb_bus_clk.common,
	&smhc0_clk.common,
	&smhc0_ahb_bus_clk.common,
	&smhc1_clk.common,
	&smhc1_ahb_bus_clk.common,
	&smhc2_clk.common,
	&smhc2_ahb_bus_clk.common,
	&uart0_apb_bus_clk.common,
	&uart1_apb_bus_clk.common,
	&uart2_apb_bus_clk.common,
	&uart3_apb_bus_clk.common,
	&twi0_apb_bus_clk.common,
	&twi1_apb_bus_clk.common,
	&twi2_apb_bus_clk.common,
	&twi3_apb_bus_clk.common,
	&twi4_apb_bus_clk.common,
	&spi0_clk.common,
	&spi0_ahb_bus_clk.common,
	&spi1_clk.common,
	&spi1_ahb_bus_clk.common,
	&spi2_clk.common,
	&spi2_ahb_bus_clk.common,
	&i2s0_clk.common,
	&i2s1_clk.common,
	&i2s2_clk.common,
	&i2s3_clk.common,
	&i2s3_apb_bus_clk.common,
	&ahub_clk.common,
	&ahub_apb_bus_clk.common,
	&owa0_tx_clk.common,
	&owa0_rx_clk.common,
	&owa0_apb_bus_clk.common,
	&owa1_tx_clk.common,
	&owa1_rx_clk.common,
	&owa1_apb_bus_clk.common,
	&audiocodec0_dac_clk.common,
	&audiocodec0_adc_clk.common,
	&audiocodec0_apb_bus_clk.common,
	&usb0_bus_clk.common,
	&usb0_dev_ahb_bus_clk.common,
	&usb0_ehci_ahb_bus_clk.common,
	&usb0_ohci_ahb_bus_clk.common,
	&usb1_bus_clk.common,
	&usb1_ehci_ahb_bus_clk.common,
	&usb1_ohci_ahb_bus_clk.common,
	&usb2p0_sys_phy_ref_bus_clk.common,
	&usb2p0_sys_ahb_bus_clk.common,
	&usb2_u2_phy_ref_bus_clk.common,
	&usb2_suspend_clk.common,
	&usb2_ref_clk.common,
	&usb2_u3_only_utmi_clk.common,
	&usb2_u2_only_pipe_clk.common,
	&hsi_comb0_phy_cfg_clk.common,
	&hsi_comb0_phy_ref_clk.common,
	&hsi_axi_bus_clk.common,
	&hsi_ahb_bus_clk.common,
	&hsi_axi_clk.common,
	&gmac0_phy_clk.common,
	&gmac0_ahb_bus_clk.common,
	&tcon_lcd0_clk.common,
	&tcon_lcd0_ahb_bus_clk.common,
	&mipi_dsi0_clk.common,
	&mipi_dsi0_ahb_bus_clk.common,
	&combophy0_clk.common,
	&tcon_tv0_ahb_bus_clk.common,
	&tve_clk.common,
	&tve_top_ahb_bus_clk.common,
	&tve_ahb_bus_clk.common,
	&tcon_tv1_ahb_bus_clk.common,
	&hdmi_tx_phy_pixel_bus_clk.common,
	&hdmi_tx_ref_clk.common,
	&hdmi_prep_clk.common,
	&hdmi_linkqpclk_clk.common,
	&hdmi_pixel_clk.common,
	&hdmi_hdcp_ahb_bus_clk.common,
	&hdmi_ahb_bus_clk.common,
	&vo0_reg_ahb_bus_clk.common,
	&vo1_reg_ahb_bus_clk.common,
	&ledc_clk.common,
	&ledc_apb_bus_clk.common,
	&csi_master0_clk.common,
	&csi_clk.common,
	&hrc_clk.common,
	&hrc_bus_clk.common,
	&hdmi_tcon_pclk_clk.common,
	&hdmi_rx_bus_clk.common,
	&tvd_clk.common,
	&tvd_top_ahb_bus_clk.common,
	&tvd_bus_clk.common,
	&tsdm_clk.common,
	&tsdm_ahb_bus_clk.common,
	&tv_msi_lite_ahb_bus_clk.common,
	&video_in_ahb_bus_clk.common,
	&tvin_sys_ahb_bus_clk.common,
	&pll_output_bypass_bus_clk.common,
	&gmac0_aximon_bus_clk.common,
	&hsi_aximon_bus_clk.common,
	&ce_sys_aximon_bus_clk.common,
	&dcu_ahbmon_bus_clk.common,
	&cpu_sys_ahbmon_bus_clk.common,
	&clk50m_clk.common,
	&clk25m_clk.common,
	&clk16m_clk.common,
	&clk12m_clk.common,
	&clk24m_clk.common,
	&clk27m_clk.common,
	&pclk_clk.common,
	&fanout_rc_16m_clk.common,
	&fanout2_clk.common,
	&fanout1_clk.common,
	&fanout0_clk.common,
#if IS_ENABLED(CONFIG_PM_SLEEP)
	&pll_peri0_sdm_pat0_clk.common,
	&pll_peri1_sdm_pat0_clk.common,
	&pll_video0_sdm_pat0_clk.common,
	&pll_video1_sdm_pat0_clk.common,
	&pll_ve_sdm_pat0_clk.common,
	&pll_adc_sdm_pat0_clk.common,
	&pll_audio0_sdm_pat0_clk.common,
#endif
};

static struct ccu_reg_dump sun55iw7_distbus_restore_clks[] = {
	{ SUN55IW7_AHB_MASTER_GATE_EN_REG, AHB_MASTER_KEY_VALUE }, /* AHB_MAT_CLK_GATING_REG */
	{ SUN55IW7_MBUS_MASTER_GATE_EN_REG, MBUS_MASTER_KEY_VALUE }, /* MBUS_MAT_CLK_GATING_REG */
	{ SUN55IW7_MBUS_GATE_EN_REG, MBUS_GATE_KEY_VALUE }, /* MBUS_GATE_ENABLE_REG */
};

static const struct sunxi_ccu_desc sun55iw7_ccu_desc = {
	.ccu_clks	= sun55iw7_ccu_clks,
	.num_ccu_clks	= ARRAY_SIZE(sun55iw7_ccu_clks),

	.hw_clks	= &sun55iw7_hw_clks,

	.resets		= sun55iw7_ccu_resets,
	.num_resets	= ARRAY_SIZE(sun55iw7_ccu_resets),
};

static int sun55iw7_ccu_really_probe(struct device_node *node)
{
	void __iomem *reg;
	int ret;

	reg = of_iomap(node, 0);
	if (IS_ERR(reg))
		return PTR_ERR(reg);

	ret = sunxi_parse_sdm_info(node);
	if (ret)
		sunxi_debug(NULL, "%s: sdm_info not enabled\n", __func__);

	/* Enable AHB_MONITOR_EN and SD_MONITOR_EN.
	 * When this feature is enabled, it will automatically monitor the traffic of AHB (Advanced High-performance Bus).
	 * If there is no data, it will automatically turn off the clock of the relevant bus decoder,
	 * which helps reduce power consumption.*/
	set_reg(reg + SUN55IW7_AHB_GATE_EN_REG, 0x1, 1, SUN55IW7_AHB_MONITOR_ENABLE);
	set_reg(reg + SUN55IW7_AHB_GATE_EN_REG, 0x1, 1, SUN55IW7_SD_MONITOR_ENABLE);

	/*
	 * 1. enable pll clk gate
	 * 2. enable pll clk auto gate
	 */
	set_reg(reg + SUN55IW7_PLL_PERI0_GATE_EN_REG, 0x8fff0000, 32, 0);
	set_reg(reg + SUN55IW7_PLL_PERI1_GATE_EN_REG, 0x9fff0000, 32, 0);
	set_reg(reg + SUN55IW7_PLL_VIDEO_GATE_EN_REG, 0x330000, 32, 0);
	set_reg(reg + SUN55IW7_PLL_VE_GATE_EN_REG, 0x10000, 32, 0);
	set_reg(reg + SUN55IW7_PLL_AUDIO_GATE_EN_REG, 0x10000, 32, 0);
	set_reg(reg + SUN55IW7_PLL_ADC_GATE_EN_REG, 0x10000, 32, 0);


	/* enable module clk auto gate */
	set_reg(reg + SUN55IW7_AHB_MASTER_AUTO_GATE_EN_REG, 0xF98E, 32, 0);
	set_reg(reg + SUN55IW7_MBUS_MASTER_AUTO_GATE_EN_REG, 0x100007A6, 32, 0);

	ret = sunxi_ccu_probe(node, reg, &sun55iw7_ccu_desc);
	if (ret)
		return ret;

	sunxi_ccu_sleep_init(reg, sun55iw7_ccu_clks,
			ARRAY_SIZE(sun55iw7_ccu_clks),
			sun55iw7_distbus_restore_clks,
			ARRAY_SIZE(sun55iw7_distbus_restore_clks));

	sunxi_info(NULL, "sunxi ccu driver version: %s\n", SUNXI_CCU_VERSION);
	return 0;
}

#if IS_ENABLED(CONFIG_AW_KERNEL_ORIGIN)
static void __init of_sun55iw7_ccu_init(struct device_node *node)
{
	sun55iw7_ccu_really_probe(node);
}

CLK_OF_DECLARE(sun55iw7_ccu_init, "allwinner,sun55iw7-ccu", of_sun55iw7_ccu_init);
#else
static int sun55iw7_ccu_probe(struct platform_device *pdev)
{
	struct device_node *node = pdev->dev.of_node;

	return sun55iw7_ccu_really_probe(node);
}

static const struct of_device_id sun55iw7_ccu_ids[] = {
	{ .compatible = "allwinner,sun55iw7-ccu" },
	{ }
};

static struct platform_driver sun55iw7_ccu_driver = {
	.probe	= sun55iw7_ccu_probe,
	.driver	= {
		.name	= "sun55iw7-ccu",
		.of_match_table	= sun55iw7_ccu_ids,
	},
};

static int __init sun55iw7_ccu_init(void)
{
	int err;

	err = platform_driver_register(&sun55iw7_ccu_driver);
	if (err)
		pr_err("register ccu sun55iw7 failed\n");

	return err;
}

core_initcall(sun55iw7_ccu_init);

static void __exit sun55iw7_ccu_exit(void)
{
	platform_driver_unregister(&sun55iw7_ccu_driver);
}
module_exit(sun55iw7_ccu_exit);
#endif

MODULE_DESCRIPTION("Allwinner sun55iw7 clk driver");
MODULE_AUTHOR("haili");
MODULE_LICENSE("GPL v2");
MODULE_VERSION(SUNXI_CCU_VERSION);
