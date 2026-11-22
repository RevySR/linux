// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2020 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2025 geyoupeng@allwinnertech.com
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

#include "ccu-sun60iw3.h"

#define SUNXI_CCU_VERSION		"0.0.3"

/* ccu_des_start */

#define GPU0_BYPASS_KEY_VALUE		0x100000
#define UPD_KEY_VALUE 			0x8000000
#define SUN60IW3_PLL_PERI0_EN_REG	0x1908
#define SUN60IW3_PLL_PERI1_EN_REG	0x190c
#define SUN60IW3_PLL_VIDEO_EN_REG	0x1910
#define SUN60IW3_PLL_GPU_EN_REG		0x1914
#define SUN60IW3_PLL_VE_EN_REG		0x1918
#define SUN60IW3_PLL_AUDIO_EN_REG	0x191c
#define SUN60IW3_PLL_NPU_EN_REG		0x1920

#define SUN60IW3_PLL_REF_CTRL_REG   0x0000
static struct ccu_nm pll_ref_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 80, 116),
	.m		= _SUNXI_CCU_DIV(16, 7), /* output divider */
	.min_rate	= 15000000,
	.max_rate	= 2800000000,
	.common		= {
		.reg		= 0x0000,
		.hw.init	= CLK_HW_INIT("pll-ref", "dcxo",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IGNORE_UNUSED),
	},
};

#define SUN60IW3_PLL_PERI0_CTRL_REG   0x00A0
static struct ccu_nm pll_peri0_clk = {
	.output		= BIT(25) | BIT(26) | BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate	= 1272000000,
	.max_rate	= 2520000000,
	.common		= {
		.reg		= 0x00A0,
		.hw.init	= CLK_HW_INIT("pll-peri0", "pll-ref",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IGNORE_UNUSED),
	},
};

static SUNXI_CCU_M(pll_peri0_2x_clk, "pll-peri0-2x",
		"pll-peri0", 0x00A0,
		20, 3,
		0);

static SUNXI_CCU_M(pll_peri0_800m_clk, "pll-peri0-800m",
		"pll-peri0", 0x00A0,
		16, 3,
		0);

static SUNXI_CCU_M(pll_peri0_480m_clk, "pll-peri0-480m",
		"pll-peri0", 0x00A0,
		2, 3,
		0);

static CLK_FIXED_FACTOR(pll_peri0_600m_clk, "pll-peri0-600m", "pll-peri0-2x", 2, 1, 0);
static CLK_FIXED_FACTOR(pll_peri0_400m_clk, "pll-peri0-400m", "pll-peri0-2x", 3, 1, 0);
static CLK_FIXED_FACTOR(pll_peri0_300m_clk, "pll-peri0-300m", "pll-peri0-600m", 2, 1, 0);
static CLK_FIXED_FACTOR(pll_peri0_200m_clk, "pll-peri0-200m", "pll-peri0-400m", 2, 1, 0);
static CLK_FIXED_FACTOR(pll_peri0_160m_clk, "pll-peri0-160m", "pll-peri0-480m", 3, 1, 0);
static CLK_FIXED_FACTOR(pll_peri0_150m_clk, "pll-peri0-150m", "pll-peri0-300m", 2, 1, 0);

#define SUN60IW3_PLL_PERI1_CTRL_REG   0x00C0
static struct ccu_nm pll_peri1_clk = {
	.output		= BIT(25) | BIT(26) | BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate	= 1272000000,
	.max_rate	= 2520000000,
	.common		= {
		.reg		= 0x00C0,
		.hw.init	= CLK_HW_INIT("pll-peri1", "pll-ref",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IGNORE_UNUSED),
	},
};

static SUNXI_CCU_M(pll_peri1_2x_clk, "pll-peri1-2x",
		"pll-peri1", 0x00C0,
		20, 3,
		0);

static SUNXI_CCU_M(pll_peri1_800m_clk, "pll-peri1-800m",
		"pll-peri1", 0x00C0,
		16, 3,
		0);

static SUNXI_CCU_M(pll_peri1_480m_clk, "pll-peri1-480m",
		"pll-peri1", 0x00C0,
		2, 3,
		0);

static CLK_FIXED_FACTOR(pll_peri1_600m_clk, "pll-peri1-600m", "pll-peri1-2x", 2, 1, 0);
static CLK_FIXED_FACTOR(pll_peri1_400m_clk, "pll-peri1-400m", "pll-peri1-2x", 3, 1, 0);
static CLK_FIXED_FACTOR(pll_peri1_300m_clk, "pll-peri1-300m", "pll-peri1-600m", 2, 1, 0);
static CLK_FIXED_FACTOR(pll_peri1_200m_clk, "pll-peri1-200m", "pll-peri1-400m", 2, 1, 0);
static CLK_FIXED_FACTOR(pll_peri1_160m_clk, "pll-peri1-160m", "pll-peri1-480m", 3, 1, 0);
static CLK_FIXED_FACTOR(pll_peri1_150m_clk, "pll-peri1-150m", "pll-peri1-300m", 2, 1, 0);


#define SUN60IW3_PLL_GPU0_CTRL_REG   0x00E0
static struct ccu_nm pll_gpu0_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.m		= _SUNXI_CCU_DIV(20, 3), /* output divider */
	.min_rate	= 159000000,
	.max_rate	= 2520000000,
	.common		= {
		.reg		= 0x00E0,
		.hw.init	= CLK_HW_INIT("pll-gpu0", "pll-ref",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IGNORE_UNUSED),
	},
};

#define SUN60IW3_PLL_VIDEO0_CTRL_REG   0x0120
static struct ccu_nm pll_video0_clk = {
	.output		= BIT(26) | BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate	= 1272000000,
	.max_rate	= 2520000000,
	.common		= {
		.reg		= 0x0120,
		.hw.init	= CLK_HW_INIT("pll-video0", "pll-ref",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IGNORE_UNUSED),
	},
};

static SUNXI_CCU_M(pll_video0_4x_clk, "pll-video0-4x",
		"pll-video0", 0x0120,
		20, 3,
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_M(pll_video0_3x_clk, "pll-video0-3x",
		"pll-video0", 0x0120,
		16, 3,
		CLK_SET_RATE_PARENT);


#define SUN60IW3_PLL_VIDEO1_CTRL_REG   0x0140
static struct ccu_nm pll_video1_clk = {
	.output		= BIT(26) | BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate	= 1272000000,
	.max_rate	= 2520000000,
	.common		= {
		.reg		= 0x0140,
		.hw.init	= CLK_HW_INIT("pll-video1", "pll-ref",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IGNORE_UNUSED),
	},
};

static SUNXI_CCU_M(pll_video1_4x_clk, "pll-video1-4x",
		"pll-video1", 0x0140,
		20, 3,
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_M(pll_video1_3x_clk, "pll-video1-3x",
		"pll-video1", 0x0140,
		16, 3,
		CLK_SET_RATE_PARENT);

#define SUN60IW3_PLL_VIDEO2_CTRL_REG   0x0160
static struct ccu_nm pll_video2_clk = {
	.output		= BIT(26) | BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate	= 1272000000,
	.max_rate	= 2520000000,
	.common		= {
		.reg		= 0x0160,
		.hw.init	= CLK_HW_INIT("pll-video2", "pll-ref",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IGNORE_UNUSED),
	},
};

static SUNXI_CCU_M(pll_video2_4x_clk, "pll-video2-4x",
		"pll-video2", 0x0160,
		20, 3,
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_M(pll_video2_3x_clk, "pll-video2-3x",
		"pll-video2", 0x0160,
		16, 3,
		CLK_SET_RATE_PARENT);

#define SUN60IW3_PLL_VE0_CTRL_REG   0x0220
static struct ccu_nm pll_ve0_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.m		= _SUNXI_CCU_DIV(20, 3), /* output divider */
	.min_rate	= 159000000,
	.max_rate	= 2520000000,
	.common		= {
		.reg		= 0x0220,
		.hw.init	= CLK_HW_INIT("pll-ve0", "pll-ref",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IGNORE_UNUSED),
	},
};

#define SUN60IW3_PLL_AUDIO0_CTRL_REG   0x0260
static struct ccu_sdm_setting pll_audio0_4x_sdm_table[] = {
	{ .rate = 90316800,  .pattern = 0xA002872b, .m = 20, .n = 75 }, /* 22.5792 * 4 */
};

static struct ccu_nm pll_audio0_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.m		= _SUNXI_CCU_DIV(16, 7),
	.sdm		= _SUNXI_CCU_SDM_PATTERN1(pll_audio0_4x_sdm_table,
			0x0268, BIT(31), /* pattern0 */
			0x026c, BIT(31) | BIT(27)), /* pattern1 */
	.min_rate	= 90316800,
	.max_rate	= 90316800,
	.common		= {
		.reg		= 0x0260,
		.features	= CCU_FEATURE_SIGMA_DELTA_MOD,
		.hw.init	= CLK_HW_INIT("pll-audio0", "pll-ref",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IGNORE_UNUSED),
	},
};

#define SUN60IW3_PLL_AUDIO1_CTRL_REG   0x0280
static struct ccu_nm pll_audio1_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 75, 129),
	.min_rate	= 1800000000,
	.max_rate	= 3096000000,
	.common		= {
		.reg		= 0x0280,
		.hw.init	= CLK_HW_INIT("pll-audio1", "pll-ref",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IGNORE_UNUSED),
	},
};

static SUNXI_CCU_M(pll_audio1_2x_clk, "pll-audio1-2x",
		"pll-audio1", 0x0280,
		20, 3,
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_M(pll_audio1_5x_clk, "pll-audio1-5x",
		"pll-audio1", 0x0280,
		16, 3,
		CLK_SET_RATE_PARENT);  /* The default frequency is 614.4MHZ (24.576MHZ * 25) */

#define SUN60IW3_PLL_NPU_CTRL_REG   0x02A0
static struct ccu_nm pll_npu_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.m		= _SUNXI_CCU_DIV(20, 3), /* output divider */
	.min_rate	= 159000000,
	.max_rate	= 2520000000,
	.common		= {
		.reg		= 0x02A0,
		.hw.init	= CLK_HW_INIT("pll-npu", "pll-ref",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IGNORE_UNUSED),
	},
};

static const char * const apb0_parents[] = { "sys24M", "osc32k", "iosc", "pll-peri0-600m" };

SUNXI_CCU_M_WITH_MUX(ahb_clk, "ahb", apb0_parents,
		0x0500, 0, 5, 24, 2, CLK_SET_RATE_PARENT);

SUNXI_CCU_M_WITH_MUX(apb0_clk, "apb0", apb0_parents,
		0x0510, 0, 5, 24, 2, CLK_SET_RATE_PARENT);

SUNXI_CCU_M_WITH_MUX(apb1_clk, "apb1", apb0_parents,
		0x0518, 0, 5, 24, 2, CLK_SET_RATE_PARENT);

static const char * const apb_uart_parents[] = { "sys24M", "osc32k", "iosc", "pll-peri0-600m", "pll-peri0-480m" };

SUNXI_CCU_M_WITH_MUX(apb_uart_clk, "apb-uart", apb_uart_parents,
		0x0538, 0, 5, 24, 3, CLK_SET_RATE_PARENT);

static const char * const trace_parents[] = { "sys24M", "osc32k", "iosc", "pll-peri0-300m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(trace_clk, "trace",
		trace_parents, 0x0540,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);

static const char * const gic_parents[] = { "sys24M", "osc32k", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(gic_clk, "gic",
		gic_parents, 0x0560,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static const char * const cpu_peri_parents[] = { "sys24M", "osc32k", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(cpu_peri_clk, "cpu-peri",
		cpu_peri_parents, 0x0568,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(its_pcie0_a_clk, "its-pcie0-aclk",
		"dcxo",
		0x0574, BIT(1), 0);

static SUNXI_CCU_GATE(its_pcie1_a_clk, "its-pcie1-aclk",
		"dcxo",
		0x057C, BIT(1), 0);

static const char * const nsi_parents[] = { "sys24M", "pll-peri0-800m", "pll-peri0-600m", "pll-peri0-480m", "hdr-clk" };

static SUNXI_CCU_M_WITH_MUX_GATE_KEY(nsi_clk, "nsi",
		nsi_parents, 0x0580,
		0, 5,
		24, 3,	/* mux */
		UPD_KEY_VALUE,
		BIT(31),	/* gate */
		CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED);

static const char * const mbus_parents[] = { "sys24M", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m", "hdr-clk" };

static SUNXI_CCU_M_WITH_MUX_GATE_KEY(mbus_clk, "mbus",
		mbus_parents, 0x0588,
		0, 5,
		24, 3,	/* mux */
		UPD_KEY_VALUE,
		BIT(31),	/* gate */
		CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(iommu0_sys_h_clk, "iommu0-sys-hclk",
		"dcxo",
		0x058C, BIT(2), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(iommu0_sys_p_clk, "iommu0-sys-pclk",
		"dcxo",
		0x058C, BIT(1), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(iommu0_sys_mbus_clk, "iommu0-sys-mclk",
		"dcxo",
		0x058C, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(msi_lite0_clk, "msi-lite0",
		"dcxo",
		0x0594, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(msi_lite1_clk, "msi-lite1",
		"dcxo",
		0x059C, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(msi_lite2_clk, "msi-lite2",
		"dcxo",
		0x05A4, BIT(0), 0);

#define AHB_MASTER_KEY_VALUE	0x10000FF
static SUNXI_CCU_GATE(pll_stby_peri0_bus_clk, "pll-stby-peri0-bus",
			"dcxo",
			0x05C0, BIT(28), 0);

static SUNXI_CCU_GATE_WITH_KEY(store_ahb_bus_clk, "store-ahb-bus",
		"dcxo", 0x05C0,
		AHB_MASTER_KEY_VALUE,
		BIT(24), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(msilite0_ahb_bus_clk, "msilite0-ahb-bus",
		"dcxo", 0x05C0,
		AHB_MASTER_KEY_VALUE,
		BIT(16), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE_WITH_KEY(usb_sys_ahb_bus_clk, "usb-sys-ahb-bus",
		"dcxo", 0x05C0,
		AHB_MASTER_KEY_VALUE,
		BIT(9), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE_WITH_KEY(hsi_ahb_clk, "hsi-ahb",
		"dcxo", 0x05C0,
		AHB_MASTER_KEY_VALUE,
		BIT(8), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE_WITH_KEY(gpu0_ahb_bus_clk, "gpu0-ahb-bus",
		"dcxo", 0x05C0,
		AHB_MASTER_KEY_VALUE,
		BIT(7), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(npu_ahb_bus_clk, "npu-ahb-bus",
		"dcxo", 0x05C0,
		AHB_MASTER_KEY_VALUE,
		BIT(6), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(de_ahb_bus_clk, "de-ahb-bus",
		"dcxo", 0x05C0,
		AHB_MASTER_KEY_VALUE,
		BIT(5), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(vid_out0_ahb_bus_clk, "vid-out0-ahb-bus",
		"dcxo", 0x05C0,
		AHB_MASTER_KEY_VALUE,
		BIT(3), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(vid_in_ahb_bus_clk, "vid-in-ahb-bus",
		"dcxo", 0x05C0,
		AHB_MASTER_KEY_VALUE,
		BIT(2), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(ve_ahb_bus_clk, "ve-ahb-bus",
		"dcxo", 0x05C0,
		AHB_MASTER_KEY_VALUE,
		BIT(0), CLK_IS_CRITICAL);

#define MBUS_MASTER_KEY_VALUE	0x41055800
static SUNXI_CCU_GATE(usb2_mbus_bus_clk, "usb2-mbus-bus",
			"dcxo",
			0x05E0, BIT(31), 0);

static SUNXI_CCU_GATE_WITH_KEY(store_mbus_bus_clk, "store-mbus-bus",
		"dcxo", 0x05E0,
		MBUS_MASTER_KEY_VALUE,
		BIT(30), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(msilite0_mbus_bus_clk, "msilite0-mbus-bus",
		"dcxo", 0x05E0,
		MBUS_MASTER_KEY_VALUE,
		BIT(29), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE_WITH_KEY(hsi_mbus_bus_clk, "hsi-mbus-bus",
		"dcxo", 0x05E0,
		MBUS_MASTER_KEY_VALUE,
		BIT(28), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE_WITH_KEY(video_in_mbus_bus_clk, "video-in-mbus-bus",
		"dcxo", 0x05E0,
		MBUS_MASTER_KEY_VALUE,
		BIT(24), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(npu_mbus_bus_clk, "npu-mbus-bus",
		"dcxo", 0x05E0,
		MBUS_MASTER_KEY_VALUE,
		BIT(18), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(gpu0_mbus_bus_clk, "gpu0-mbus-bus",
		"dcxo", 0x05E0,
		MBUS_MASTER_KEY_VALUE,
		BIT(16), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(ve_mbus_bus_clk, "ve-mbus-bus",
		"dcxo", 0x05E0,
		MBUS_MASTER_KEY_VALUE,
		BIT(12), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(desys_mbus_bus_clk, "desys-mbus-bus",
		"dcxo", 0x05E0,
		MBUS_MASTER_KEY_VALUE,
		BIT(11), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(iommu0_mbus_bus_clk, "iommu0-mbus-bus",
		"dcxo", 0x05E0,
		MBUS_MASTER_KEY_VALUE,
		BIT(0), CLK_IGNORE_UNUSED);

#define MBUS_GATE_KEY_VALUE	0x40302
static SUNXI_CCU_GATE_WITH_KEY(gmac0_mbus_clk, "gmac0-mclk",
		"dcxo", 0x05E4,
		MBUS_GATE_KEY_VALUE,
		BIT(11), 0);

static SUNXI_CCU_GATE_WITH_KEY(isp_mbus_clk, "isp-mclk",
		"dcxo", 0x05E4,
		MBUS_GATE_KEY_VALUE,
		BIT(9), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(csi_mbus_clk, "csi-mclk",
		"dcxo", 0x05E4,
		MBUS_GATE_KEY_VALUE,
		BIT(8), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(dma1_mbus_clk, "dma1-mclk",
		"dcxo", 0x05E4,
		MBUS_GATE_KEY_VALUE,
		BIT(3), 0);

static SUNXI_CCU_GATE_WITH_KEY(ce_mbus_clk, "ce-mclk",
		"dcxo", 0x05E4,
		MBUS_GATE_KEY_VALUE,
		BIT(2), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE_WITH_KEY(ve_mbus_clk, "ve-mclk",
		"dcxo", 0x05E4,
		MBUS_GATE_KEY_VALUE,
		BIT(1), CLK_IS_CRITICAL);

static SUNXI_CCU_GATE_WITH_KEY(dma0_mbus_clk, "dma0-mclk",
		"dcxo", 0x05E4,
		MBUS_GATE_KEY_VALUE,
		BIT(0), 0);

static SUNXI_CCU_GATE(dma0_clk, "dma0",
		"dcxo",
		0x0704, BIT(0), 0);

static SUNXI_CCU_GATE(dma1_clk, "dma1",
		"dcxo",
		0x070C, BIT(0), 0);

static SUNXI_CCU_GATE(spinlock_clk, "spinlock",
		"dcxo",
		0x0724, BIT(0), 0);

static SUNXI_CCU_GATE(msgbox0_clk, "msgbox0",
		"dcxo",
		0x0744, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(pwm0_clk, "pwm0",
		"dcxo",
		0x0784, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(pwm1_clk, "pwm1",
		"dcxo",
		0x078C, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(dcu_clk, "dcu",
		"dcxo",
		0x07A4, BIT(0), 0);

static SUNXI_CCU_GATE(sysdap_clk, "sysdap",
		"dcxo",
		0x07AC, BIT(0), 0);

static const char * const timer_clk_parents[] = { "sys24M", "iosc", "osc32k", "pll-peri0-200m", "dcxo" };

static struct ccu_div timer0_clk = {
	.enable		= BIT(31),
	.div		= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux		= _SUNXI_CCU_MUX(24, 3),
	.common		= {
		.reg		= 0x0800,
		.hw.init	= CLK_HW_INIT_PARENTS("timer0",
				timer_clk_parents,
				&ccu_div_ops, CLK_SET_RATE_PARENT),
	},
};

static struct ccu_div timer1_clk = {
	.enable		= BIT(31),
	.div		= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux		= _SUNXI_CCU_MUX(24, 3),
	.common		= {
		.reg		= 0x0804,
		.hw.init	= CLK_HW_INIT_PARENTS("timer1",
				timer_clk_parents,
				&ccu_div_ops, CLK_SET_RATE_PARENT),
	},
};

static struct ccu_div timer2_clk = {
	.enable		= BIT(31),
	.div		= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux		= _SUNXI_CCU_MUX(24, 3),
	.common		= {
		.reg		= 0x0808,
		.hw.init	= CLK_HW_INIT_PARENTS("timer2",
				timer_clk_parents,
				&ccu_div_ops, CLK_SET_RATE_PARENT),
	},
};

static struct ccu_div timer3_clk = {
	.enable		= BIT(31),
	.div		= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux		= _SUNXI_CCU_MUX(24, 3),
	.common		= {
		.reg		= 0x080C,
		.hw.init	= CLK_HW_INIT_PARENTS("timer3",
				timer_clk_parents,
				&ccu_div_ops, CLK_SET_RATE_PARENT),
	},
};

static struct ccu_div timer4_clk = {
	.enable		= BIT(31),
	.div		= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux		= _SUNXI_CCU_MUX(24, 3),
	.common		= {
		.reg		= 0x0810,
		.hw.init	= CLK_HW_INIT_PARENTS("timer4",
				timer_clk_parents,
				&ccu_div_ops, CLK_SET_RATE_PARENT),
	},
};

static struct ccu_div timer5_clk = {
	.enable		= BIT(31),
	.div		= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux		= _SUNXI_CCU_MUX(24, 3),
	.common		= {
		.reg		= 0x0814,
		.hw.init	= CLK_HW_INIT_PARENTS("timer5",
				timer_clk_parents,
				&ccu_div_ops, CLK_SET_RATE_PARENT),
	},
};

static struct ccu_div timer6_clk = {
	.enable		= BIT(31),
	.div		= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux		= _SUNXI_CCU_MUX(24, 3),
	.common		= {
		.reg		= 0x0818,
		.hw.init	= CLK_HW_INIT_PARENTS("timer6",
				timer_clk_parents,
				&ccu_div_ops, CLK_SET_RATE_PARENT),
	},
};

static struct ccu_div timer7_clk = {
	.enable		= BIT(31),
	.div		= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux		= _SUNXI_CCU_MUX(24, 3),
	.common		= {
		.reg		= 0x081C,
		.hw.init	= CLK_HW_INIT_PARENTS("timer7",
				timer_clk_parents,
				&ccu_div_ops, CLK_SET_RATE_PARENT),
	},
};

static struct ccu_div timer8_clk = {
	.enable		= BIT(31),
	.div		= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux		= _SUNXI_CCU_MUX(24, 3),
	.common		= {
		.reg		= 0x0820,
		.hw.init	= CLK_HW_INIT_PARENTS("timer8",
				timer_clk_parents,
				&ccu_div_ops, CLK_SET_RATE_PARENT),
	},
};

static struct ccu_div timer9_clk = {
	.enable		= BIT(31),
	.div		= _SUNXI_CCU_DIV_FLAGS(0, 3, CLK_DIVIDER_POWER_OF_TWO),
	.mux		= _SUNXI_CCU_MUX(24, 3),
	.common		= {
		.reg		= 0x0824,
		.hw.init	= CLK_HW_INIT_PARENTS("timer9",
				timer_clk_parents,
				&ccu_div_ops, CLK_SET_RATE_PARENT),
	},
};

static SUNXI_CCU_GATE(timer_bus_clk, "timer-bus",
		"dcxo",
		0x0850, BIT(0), 0);

static const char * const de0_parents[] = { "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m", "pll-video0-4x", "pll-video1-4x", "pll-ddr1", "pll-peri1-800m" };

static SUNXI_CCU_M_WITH_MUX_GATE(de0_clk, "de0",
		de0_parents, 0x0A00,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(de0_bus_clk, "de0-bus",
		"dcxo",
		0x0A04, BIT(0), CLK_IGNORE_UNUSED);

static const char * const vep_parents[] = { "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m", "pll-video0-4x", "pll-video1-4x" };

static SUNXI_CCU_M_WITH_MUX_GATE(vep_clk, "vep",
			vep_parents, 0x0A10,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(vep_bus_clk, "vep-bus",
			"dcxo",
			0x0A14, BIT(0), 0);

static const char * const g2d_parents[] = { "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m", "pll-video0-4x", "pll-video1-4x" };

static SUNXI_CCU_M_WITH_MUX_GATE(g2d_clk, "g2d",
		g2d_parents, 0x0A40,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(g2d_bus_clk, "g2d-bus",
		"dcxo",
		0x0A44, BIT(0), 0);

static const char * const eink_panel_parents[] = { "pll-peri0-300m", "pll-video0-4x", "pll-video0-3x", "pll-video1-4x", "pll-video1-3x", "pll-video2-4x", "pll-video2-3x" };

static SUNXI_CCU_M_WITH_MUX_GATE(eink_panel_clk, "eink-panel",
		eink_panel_parents, 0x0A64,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(eink_bus_clk, "eink-bus",
		"dcxo",
		0x0A6C, BIT(0), 0);

static const char * const ve0_parents[] = { "pll-ve0", "pll-peri0-800m", "pll-peri0-600m", "pll-peri0-480m", "pll-npu", "pll-ddr1", "pll-peri1-800m" };

static SUNXI_CCU_M_WITH_MUX_GATE(ve0_clk, "ve0",
			ve0_parents, 0x0A80,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(ve0_bus_clk, "ve0-bus",
			"dcxo",
			0x0A8C, BIT(0), 0);

static const char * const ce_parents[] = { "sys24M", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(ce_clk, "ce",
		ce_parents, 0x0AC0,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(ce_keysram_bus_clk, "ce-keysram-bus",
		"dcxo",
		0x0AC4, BIT(1), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(ce_bus_clk, "ce-bus",
		"dcxo",
		0x0AC4, BIT(0), CLK_IGNORE_UNUSED);

static const char * const npu_parents[] = { "pll-npu", "pll-peri0-800m", "pll-peri0-600m", "pll-peri0-480m", "pll-ve0", "pll-gpu0" };

static SUNXI_CCU_M_WITH_MUX_GATE(npu_clk, "npu",
		npu_parents, 0x0B00,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(npu_bus_clk, "npu-bus",
		"dcxo",
		0x0B04, BIT(0), 0);

static const char * const gpu0_parents[] = { "pll-gpu0", "pll-peri0-800m", "pll-peri0-600m", "pll-peri0-400m", "pll-peri0-300m", "pll-peri0-200m" };

static struct ccu_div gpu0_clk = {
	.enable         = BIT(31),
	.div            = _SUNXI_CCU_DIV(12, 5),
	.mux            = _SUNXI_CCU_MUX(24, 3),
	.common         = {
		.reg            = 0x0B20,
		.key_value      = GPU0_BYPASS_KEY_VALUE,
		.key_reg        = 0x0B20,
		.features       = CCU_FEATURE_KEY_FIELD_MOD,
		.hw.init        = CLK_HW_INIT_PARENTS("gpu0", gpu0_parents,
				&ccu_div_ops,
				CLK_OPS_PARENT_ENABLE | CLK_SET_RATE_NO_REPARENT),
	},
};

static SUNXI_CCU_GATE(gpu0_bus_clk, "gpu0-bus",
		"dcxo",
		0x0B24, BIT(0), 0);

static const char * const dram0_parents[] = { "sys24M", "osc32k", "iosc", "pll-peri0-800m"};

static SUNXI_CCU_M_WITH_MUX(dram0_clk, "dram0",
		dram0_parents, 0x0C04,
		0, 5,
		24, 2,	/* mux */
		CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED | CLK_GET_RATE_NOCACHE);

static SUNXI_CCU_GATE(dram0_bus_clk, "dram0-bus",
		"dcxo",
		0x0C0C, BIT(0), CLK_IGNORE_UNUSED);

static const char * const smhc_parents[] = { "sys24M", "pll-peri0-400m", "pll-peri0-300m", "pll-peri1-400m", "pll-peri1-300m" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(smhc0_clk, "smhc0",
		smhc_parents, 0x0D00,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31), CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(smhc0_bus_clk, "smhc0-bus",
		"dcxo",
		0x0D0C, BIT(0), 0);


static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(smhc1_clk, "smhc1",
		smhc_parents, 0x0D10,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31), CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(smhc1_bus_clk, "smhc1-bus",
		"dcxo",
		0x0D1C, BIT(0), 0);

static const char * const smhc2_parents[] = { "sys24M", "pll-peri0-800m", "pll-peri0-600m", "pll-peri1-800m", "pll-peri1-600m" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(smhc2_clk, "smhc2",
		smhc2_parents, 0x0D20,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31), CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(smhc2_bus_clk, "smhc2-bus",
		"dcxo",
		0x0D2C, BIT(0), 0);

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(smhc3_clk, "smhc3",
		smhc2_parents, 0x0D30,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31), CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(smhc3_bus_clk, "smhc3-bus",
		"dcxo",
		0x0D3C, BIT(0), 0);

static const char * const ufs_axi_parents[] = { "pll-peri0-300m", "pll-peri0-200m" };

static SUNXI_CCU_M_WITH_MUX_GATE(ufs_axi_clk, "ufs-axi",
		ufs_axi_parents, 0x0D80,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);

static const char * const ufs_cfg_parents[] = { "pll-peri0-480m", "dcxo" };

static SUNXI_CCU_M_WITH_MUX_GATE(ufs_cfg_clk, "ufs-cfg",
		ufs_cfg_parents, 0x0D84,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(ufs_ref_bus_clk, "ufs-ref-bus",
			"dcxo",
			0x0D8C, BIT(1), 0);

static SUNXI_CCU_GATE(ufs_bus_clk, "ufs-bus",
		"dcxo",
		0x0D8C, BIT(0), 0);

static SUNXI_CCU_GATE(uart0_clk, "uart0",
		"apb-uart",
		0x0E00, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(uart1_clk, "uart1",
		"apb-uart",
		0x0E04, BIT(0), 0);

static SUNXI_CCU_GATE(uart2_clk, "uart2",
		"apb-uart",
		0x0E08, BIT(0), 0);

static SUNXI_CCU_GATE(uart3_clk, "uart3",
		"apb-uart",
		0x0E0C, BIT(0), 0);

static SUNXI_CCU_GATE(uart4_clk, "uart4",
		"apb-uart",
		0x0E10, BIT(0), 0);

static SUNXI_CCU_GATE(uart5_clk, "uart5",
		"apb-uart",
		0x0E14, BIT(0), 0);

static SUNXI_CCU_GATE(uart6_clk, "uart6",
		"apb-uart",
		0x0E18, BIT(0), 0);

static SUNXI_CCU_GATE(twi0_clk, "twi0",
		"apb1",
		0x0E80, BIT(0), 0);

static SUNXI_CCU_GATE(twi1_clk, "twi1",
		"apb1",
		0x0E84, BIT(0), 0);

static SUNXI_CCU_GATE(twi2_clk, "twi2",
		"apb1",
		0x0E88, BIT(0), 0);

static SUNXI_CCU_GATE(twi3_clk, "twi3",
		"apb1",
		0x0E8C, BIT(0), 0);

static SUNXI_CCU_GATE(twi4_clk, "twi4",
		"apb1",
		0x0E90, BIT(0), 0);

static SUNXI_CCU_GATE(twi5_clk, "twi5",
		"apb1",
		0x0E94, BIT(0), 0);

static SUNXI_CCU_GATE(twi6_clk, "twi6",
		"apb1",
		0x0E98, BIT(0), 0);

static SUNXI_CCU_GATE(twi7_clk, "twi7",
		"apb1",
		0x0E9C, BIT(0), 0);

static SUNXI_CCU_GATE(twi8_clk, "twi8",
		"apb1",
		0x0EA0, BIT(0), 0);

static SUNXI_CCU_GATE(twi9_clk, "twi9",
		"apb1",
		0x0EA4, BIT(0), 0);

static SUNXI_CCU_GATE(twi10_clk, "twi10",
		"apb1",
		0x0EA8, BIT(0), 0);

static SUNXI_CCU_GATE(twi11_clk, "twi11",
		"apb1",
		0x0EAC, BIT(0), 0);

static SUNXI_CCU_GATE(twi12_clk, "twi12",
		"apb1",
		0x0EB0, BIT(0), 0);

static const char * const spi_parents[] = { "sys24M", "pll-peri0-300m", "pll-peri0-200m", "pll-peri0-480m", "pll-peri1-300m", "pll-peri1-200m", "pll-peri1-480m", "hosc" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(spi0_clk, "spi0",
		spi_parents, 0x0F00,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31), 0);

static SUNXI_CCU_GATE(spi0_bus_clk, "spi0-bus",
		"dcxo",
		0x0F04, BIT(0), 0);

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(spi1_clk, "spi1",
		spi_parents, 0x0F08,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31), 0);

static SUNXI_CCU_GATE(spi1_bus_clk, "spi1-bus",
		"dcxo",
		0x0F0C, BIT(0), 0);

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(spi2_clk, "spi2",
		spi_parents, 0x0F10,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31), 0);

static SUNXI_CCU_GATE(spi2_bus_clk, "spi2-bus",
		"dcxo",
		0x0F14, BIT(0), 0);

static const char * const spif_parents[] = { "sys24M", "pll-peri0-480m", "pll-peri0-400m", "pll-peri0-300m", "pll-peri1-480m", "pll-peri1-400m", "pll-peri1-300m", "hosc" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(spif_clk, "spif",
		spif_parents, 0x0F18,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31), 0);

static SUNXI_CCU_GATE(spif_bus_clk, "spif-bus",
		"dcxo",
		0x0F1C, BIT(0), 0);

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(spi3_clk, "spi3",
		spi_parents, 0x0F20,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31), 0);

static SUNXI_CCU_GATE(spi3_bus_clk, "spi3-bus",
		"dcxo",
		0x0F24, BIT(0), 0);

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(spi4_clk, "spi4",
		spi_parents, 0x0F28,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31), 0);

static SUNXI_CCU_GATE(spi4_bus_clk, "spi4-bus",
		"dcxo",
		0x0F2C, BIT(0), 0);

static const char * const gpadc0_parents[] = { "sys24M", "dcxo", "clk48m", "pll-peri0-480m" };

static SUNXI_CCU_M_WITH_MUX_GATE(gpadc0_clk, "gpadc0",
		gpadc0_parents, 0x0FC0,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(gpadc0_bus_clk, "gpadc0-bus",
		"dcxo",
		0x0FC4, BIT(0), 0);

static SUNXI_CCU_GATE(ths0_clk, "ths0",
		"dcxo",
		0x0FE4, BIT(0), 0);

static const char * const irrx_parents[] = { "osc32k", "sys24M", "dcxo" };

static SUNXI_CCU_M_WITH_MUX_GATE(irrx_clk, "irrx",
		irrx_parents, 0x1000,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		0);

static SUNXI_CCU_GATE(irrx_bus_clk, "irrx-bus",
		"dcxo",
		0x1004, BIT(0), 0);

static const char * const irtx_parents[] = { "sys24M", "pll-peri1-600m", "dcxo" };

static SUNXI_CCU_M_WITH_MUX_GATE(irtx_clk, "irtx",
		irtx_parents, 0x1008,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		0);

static SUNXI_CCU_GATE(irtx_bus_clk, "irtx-bus",
		"dcxo",
		0x100C, BIT(0), 0);

static SUNXI_CCU_GATE(smcard_clk, "smcard",
			"dcxo",
			0x10A0, BIT(0), 0);

static const char * const i2spcm_parents[] = { "pll-audio0", "pll-audio1-2x", "pll-audio1-5x", "pll-peri0-200m" };

static SUNXI_CCU_M_WITH_MUX_GATE(i2spcm0_clk, "i2spcm0",
		i2spcm_parents, 0x1200,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(i2spcm0_bus_clk, "i2spcm0-bus",
		"dcxo",
		0x120C, BIT(0), 0);

static SUNXI_CCU_M_WITH_MUX_GATE(i2spcm1_clk, "i2spcm1",
		i2spcm_parents, 0x1210,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(i2spcm1_bus_clk, "i2spcm1-bus",
		"dcxo",
		0x121C, BIT(0), 0);

static SUNXI_CCU_M_WITH_MUX_GATE(i2spcm2_clk, "i2spcm2",
		i2spcm_parents, 0x1220,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(i2spcm2_bus_clk, "i2spcm2-bus",
		"dcxo",
		0x122C, BIT(0), 0);

static SUNXI_CCU_M_WITH_MUX_GATE(i2spcm3_clk, "i2spcm3",
		i2spcm_parents, 0x1230,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(i2spcm3_bus_clk, "i2spcm3-bus",
		"dcxo",
		0x123C, BIT(0), 0);

static SUNXI_CCU_M_WITH_MUX_GATE(i2spcm4_clk, "i2spcm4",
		i2spcm_parents, 0x1240,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(i2spcm4_bus_clk, "i2spcm4-bus",
		"dcxo",
		0x124C, BIT(0), 0);

static const char * const owa_tx_parents[] = { "pll-audio0", "pll-audio1-2x", "pll-audio1-5x" };

static SUNXI_CCU_M_WITH_MUX_GATE(owa_tx_clk, "owa-tx",
		owa_tx_parents, 0x1280,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static const char * const owa_rx_parents[] = { "pll-peri0-200m", "pll-peri0-300m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(owa_rx_clk, "owa-rx",
		owa_rx_parents, 0x1284,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(owa_bus_clk, "owa-bus",
		"dcxo",
		0x128C, BIT(0), 0);

static const char * const dmic_parents[] = { "pll-audio0", "pll-audio1-2x", "pll-audio1-5x" };

static SUNXI_CCU_M_WITH_MUX_GATE(dmic_clk, "dmic",
		dmic_parents, 0x12C0,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(dmic_bus_clk, "dmic-bus",
		"dcxo",
		0x12CC, BIT(0), 0);

static SUNXI_CCU_M_WITH_GATE(ahub_clk, "ahub",
			"pll-peri0-400m", 0x12D0, 0, 5, BIT(31), 0);

static SUNXI_CCU_GATE(audio_sys_bus_clk, "audio-sys-bus",
			"dcxo",
			0x12DC, BIT(0), 0);

static const char * const audiocodec1_dac_parents[] = { "pll-audio0", "pll-audio1-2x", "pll-audio1-5x" };

static SUNXI_CCU_M_WITH_MUX_GATE(audiocodec1_dac_clk, "audiocodec1-dac",
			audiocodec1_dac_parents, 0x12F0,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(audiocodec1_bus_clk, "audiocodec1-bus",
			"dcxo",
			0x12FC, BIT(0), 0);

static SUNXI_CCU_GATE(usb_bus_clk, "usb-bus",
			"dcxo",
			0x1300, BIT(31), 0);

static SUNXI_CCU_GATE(usb0_device_clk, "usb0-device",
		"dcxo",
		0x1304, BIT(8), 0);

static SUNXI_CCU_GATE(usb0_ehci_clk, "usb0-ehci",
		"dcxo",
		0x1304, BIT(4), 0);

static SUNXI_CCU_GATE(usb0_ohci_clk, "usb0-ohci",
		"dcxo",
		0x1304, BIT(0), 0);

static SUNXI_CCU_GATE(usb1_bus_clk, "usb1-bus",
		"dcxo",
		0x1308, BIT(31), 0);

static SUNXI_CCU_GATE(usb1_ehci_clk, "usb1-ehci",
		"dcxo",
		0x130C, BIT(4), 0);

static SUNXI_CCU_GATE(usb1_ohci_clk, "usb1-ohci",
		"dcxo",
		0x130C, BIT(0), 0);

static const char * const usb2_ref_parents[] = { "sys24M", "dcxo" };

static SUNXI_CCU_MUX_WITH_GATE(usb2_ref_clk, "usb2-ref",
		usb2_ref_parents, 0x1340,
		24, 3,	/* mux */
		BIT(31), 0);

static SUNXI_CCU_GATE(usb2_sys_bus_clk, "usb2-sys-bus",
			"dcxo",
			0x1344, BIT(0), 0);

static SUNXI_CCU_MUX_WITH_GATE(usb2_u2_ref_clk, "usb2-u2-ref",
		usb2_ref_parents, 0x1348,
		24, 3,	/* mux */
		BIT(31), 0);

static const char * const usb2_suspend_parents[] = { "osc32k", "sys24M" };

static SUNXI_CCU_M_WITH_MUX_GATE(usb2_suspend_clk, "usb2-suspend",
		usb2_suspend_parents, 0x1350,
		0, 5,	/* M */
		24, 1,	/* mux */
		BIT(31), /* gate */
		0);

static const char * const usb2_mf_parents[] = { "sys24M", "pll-peri0-300m", "dcxo" };

static SUNXI_CCU_M_WITH_MUX_GATE(usb2_mf_clk, "usb2-mf",
		usb2_mf_parents, 0x1354,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31), /* gate */
		0);

static const char * const usb2_u3_utmi_parents[] = { "sys24M", "pll-peri0-300m", "dcxo" };

static SUNXI_CCU_M_WITH_MUX_GATE(usb2_u3_utmi_clk, "usb2-u3-utmi",
		usb2_u3_utmi_parents, 0x1360,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31), /* gate */
		0);

static const char * const usb2_u2_pipe_parents[] = { "sys24M", "pll-peri0-480m", "dcxo" };

static SUNXI_CCU_M_WITH_MUX_GATE(usb2_u2_pipe_clk, "usb2-u2-pipe",
		usb2_u2_pipe_parents, 0x1364,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31), /* gate */
		0);

static const char * const pcie_aux_parents[] = { "sys24M", "osc32k" };

static SUNXI_CCU_M_WITH_MUX_GATE(pcie_aux_clk, "pcie-aux",
		pcie_aux_parents, 0x1380,
		0, 5,	/* M */
		24, 1,	/* mux */
		BIT(31),	/* gate */
		0);

static const char * const pcie_axi_slv_parents[] = { "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m" };

static SUNXI_CCU_M_WITH_MUX_GATE(pcie_axi_slv_clk, "pcie-axi-slv",
		pcie_axi_slv_parents, 0x1384,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);

static const char * const hsi_comb0_phy_cfg_parents[] = { "sys24M", "pll-peri0-600m" };

static SUNXI_CCU_M_WITH_MUX_GATE(hsi_comb0_phy_cfg_clk, "hsi_comb0-phy-cfg",
		hsi_comb0_phy_cfg_parents, 0x13C0,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(hsi_axi_bus_clk, "hsi-axi-bus",
			"dcxo",
			0x13C4, BIT(1), 0);

static SUNXI_CCU_GATE(hsi_ahb_bus_clk, "hsi-ahb-bus",
			"dcxo",
			0x13C4, BIT(0), 0);

static SUNXI_CCU_M_WITH_GATE(gmac0_phy_clk, "gmac0-phy",
			"dcxo", 0x1400,
			0, 5,
			BIT(31), 0);

static const char * const gmac0_ptp_parents[] = { "sys24M", "pll-peri0-200m", "dcxo" };

static SUNXI_CCU_M_WITH_MUX_GATE(gmac0_ptp_clk, "gmac-ptp",
		gmac0_ptp_parents, 0x1404,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);


static SUNXI_CCU_GATE(gmac0_bus_clk, "gmac0-bus",
			"dcxo",
			0x140C, BIT(0), 0);

static const char * const tcon_lcd_parents[] = { "pll-video0-4x", "pll-video1-4x", "pll-video2-4x", "pll-peri0-2x" };

static SUNXI_CCU_M_WITH_MUX_GATE(tcon_lcd0_clk, "tcon-lcd0",
			tcon_lcd_parents, 0x1500,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(tcon_lcd0_bus_clk, "tcon-lcd0-bus",
		"dcxo",
		0x1504, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_M_WITH_MUX_GATE(tcon_lcd1_clk, "tcon-lcd1",
			tcon_lcd_parents, 0x1508,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(tcon_lcd1_bus_clk, "tcon-lcd1-bus",
		"dcxo",
		0x150C, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_M_WITH_MUX_GATE(tcon_lcd2_clk, "tcon-lcd2",
			tcon_lcd_parents, 0x1510,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(tcon_lcd2_bus_clk, "tcon-lcd2-bus",
		"dcxo",
		0x1514, BIT(0), CLK_IGNORE_UNUSED);

static const char * const dsi_parents[] = { "sys24M", "pll-peri0-200m", "pll-peri0-150m" };

static SUNXI_CCU_M_WITH_MUX_GATE(dsi0_clk, "dsi0",
		dsi_parents, 0x1580,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(dsi0_bus_clk, "dsi0-bus",
		"dcxo",
		0x1584, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_M_WITH_MUX_GATE(dsi1_clk, "dsi1",
		dsi_parents, 0x1588,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(dsi1_bus_clk, "dsi1-bus",
		"dcxo",
		0x158C, BIT(0), CLK_IGNORE_UNUSED);

static const char * const combphy_parents[] = { "pll-video0-4x", "pll-video1-4x", "pll-video2-4x", "pll-peri0-2x", "pll-video0-3x" };

static SUNXI_CCU_M_WITH_MUX_GATE(combphy0_clk, "combphy0",
		combphy_parents, 0x15C0,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_M_WITH_MUX_GATE(combphy1_clk, "combphy1",
		combphy_parents, 0x15C4,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(tcontv0_clk, "tcontv0",
		"dcxo",
		0x1604, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(tcontv1_clk, "tcontv1",
		"dcxo",
		0x160C, BIT(0), CLK_IGNORE_UNUSED);

static const char * const edp_tv_parents[] = { "pll-video0-4x", "pll-video1-4x", "pll-video2-4x", "pll-peri0-2x" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(edp_tv_clk, "edp-tv",
		edp_tv_parents, 0x1640,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31),
		CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT | CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(edp_bus_clk, "edp-bus",
		"dcxo",
		0x164C, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(vo0_reg_bus_clk, "vo0-reg-bus",
		"dcxo",
		0x16C4, BIT(0), CLK_IGNORE_UNUSED);

static SUNXI_CCU_GATE(vo1_reg_bus_clk, "vo1-reg-bus",
		"dcxo",
		0x16CC, BIT(0), CLK_IGNORE_UNUSED);

static const char * const ledc_parents[] = { "sys24M", "pll-peri0-600m", "dcxo" };

static SUNXI_CCU_M_WITH_MUX_GATE(ledc_clk, "ledc",
		ledc_parents, 0x1700,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(ledc_bus_clk, "ledc-bus",
		"dcxo",
		0x1704, BIT(0), 0);

static SUNXI_CCU_GATE(dsc_bus_clk, "dsc-bus",
		"dcxo",
		0x1744, BIT(0), 0);

static const char * const csi_master_parents[] = { "sys24M", "pll-video0-4x", "pll-video0-3x", "pll-video1-4x", "pll-video1-3x", "pll-video2-4x", "pll-video2-3x" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(csi_master0_clk, "csi-master0",
		csi_master_parents, 0x1800,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31),
		CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(csi_master1_clk, "csi-master1",
		csi_master_parents, 0x1804,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31),
		CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(csi_master2_clk, "csi-master2",
		csi_master_parents, 0x1808,
		0, 5,	/* M */
		8, 5,	/* N */
		24, 3,	/* mux */
		BIT(31),
		CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static const char * const csi_parents[] = { "pll-video2-4x", "pll-video2-3x", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m", "pll-video0-4x", "pll-video1-4x" };

static SUNXI_CCU_M_WITH_MUX_GATE(csi_clk, "csi",
		csi_parents, 0x1840,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT);

static const char * const isp_parents[] = { "pll-video2-4x", "pll-video2-3x", "pll-peri0-600m", "pll-peri0-480m", "pll-peri0-400m", "pll-video0-4x", "pll-video1-4x" };

static SUNXI_CCU_M_WITH_MUX_GATE(isp_clk, "isp",
		isp_parents, 0x1860,
		0, 5,	/* M */
		24, 3,	/* mux */
		BIT(31),	/* gate */
		CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(vid_in_bus_clk, "vid-in-bus",
			"dcxo",
			0x1884, BIT(0), 0);

static SUNXI_CCU_GATE(pll_output_bypass_bus_clk, "pll-output-bypass-bus",
			"dcxo",	0x1A20,
			BIT(0), 0);

static SUNXI_CCU_GATE(dcu_ahbmon_bus_clk, "dcu-ahbmon-bus",
			"dcxo", 0x1C04,
			BIT(1), 0);

static SUNXI_CCU_GATE(cpu_sys_ahbmon_bus_clk, "cpu-sys-ahbmon-bus",
			"dcxo",	0x1C04,
			BIT(0), 0);

static SUNXI_CCU_GATE(clk50m_bus_clk, "clk50m-bus",
			"dcxo",	0x1F30,
			BIT(4), 0);

static SUNXI_CCU_GATE(clk25m_bus_clk, "clk25m-bus",
			"dcxo", 0x1F30,
			BIT(3), 0);

static SUNXI_CCU_GATE(clk16m_bus_clk, "clk16m-bus",
			"dcxo", 0x1F30,
			BIT(2), 0);

static SUNXI_CCU_GATE(clk12m_bus_clk, "clk12m-bus",
			"dcxo",	0x1F30,
			BIT(1), 0);

static SUNXI_CCU_GATE(clk24m_bus_clk, "clk24m-bus",
			"dcxo",	0x1F30,
			BIT(0), 0);

/* ccu_des_end */

/* rst_def_start */
static struct ccu_reset_map sun60iw3_ccu_resets[] = {
	[RST_BUS_PLL_LFM_RSTN]		= { 0x00f4, BIT(30) },
	[RST_BUS_ITS_PCIE0]		= { 0x0574, BIT(16) },
	[RST_BUS_ITS_PCIE1]		= { 0x057c, BIT(16) },
	[RST_BUS_NSI]			= { 0x0580, BIT(30) },
	[RST_BUS_NSI_CFG]		= { 0x0584, BIT(16) },
	[RST_BUS_IOMMU0]		= { 0x058c, BIT(16) },
	[RST_BUS_MSI_LITE0_MBU]	= { 0x0594, BIT(17) },
	[RST_BUS_MSI_LITE0_AHB]	= { 0x0594, BIT(16) },
	[RST_BUS_MSI_LITE1_MBU]	= { 0x059c, BIT(17) },
	[RST_BUS_MSI_LITE1_AHB]	= { 0x059c, BIT(16) },
	[RST_BUS_MSI_LITE2_MBU]	= { 0x05a4, BIT(17) },
	[RST_BUS_MSI_LITE2_AHB]	= { 0x05a4, BIT(16) },
	[RST_BUS_DMA0]			= { 0x0704, BIT(16) },
	[RST_BUS_DMA1]			= { 0x070c, BIT(16) },
	[RST_BUS_SPINLOCK]		= { 0x0724, BIT(16) },
	[RST_BUS_MSGBOX_CPUX]		= { 0x0744, BIT(16) },
	[RST_BUS_PWM0]			= { 0x0784, BIT(16) },
	[RST_BUS_PWM1]			= { 0x078c, BIT(16) },
	[RST_BUS_DCU]			= { 0x07a4, BIT(16) },
	[RST_BUS_DAP]			= { 0x07ac, BIT(16) },
	[RST_BUS_TIMER0]		= { 0x0850, BIT(16) },
	[RST_BUS_DE0]			= { 0x0a04, BIT(16) },
	[RST_BUS_VEP]			= { 0x0a14, BIT(16) },
	[RST_BUS_G2D]			= { 0x0a44, BIT(16) },
	[RST_BUS_EINK]			= { 0x0a6c, BIT(16) },
	[RST_BUS_DE_SY]		= { 0x0a74, BIT(16) },
	[RST_BUS_VE0]			= { 0x0a8c, BIT(16) },
	[RST_BUS_CE_SY]		= { 0x0ac4, BIT(17) },
	[RST_BUS_CE_KEYSRAM_AHB]	= { 0x0ac4, BIT(16) },
	[RST_BUS_NPU_SRAM]		= { 0x0b04, BIT(19) },
	[RST_BUS_NPU_AHB]		= { 0x0b04, BIT(18) },
	[RST_BUS_NPU_AXI]		= { 0x0b04, BIT(17) },
	[RST_BUS_NPU_CORE]		= { 0x0b04, BIT(16) },
	[RST_BUS_GPU0]			= { 0x0b24, BIT(16) },
	[RST_BUS_DRAM0]		= { 0x0c0c, BIT(16) },
	[RST_BUS_SMHC0]		= { 0x0d0c, BIT(16) },
	[RST_BUS_SMHC1]		= { 0x0d1c, BIT(16) },
	[RST_BUS_SMHC2]		= { 0x0d2c, BIT(16) },
	[RST_BUS_SMHC3]		= { 0x0d3c, BIT(16) },
	[RST_BUS_UFS_CORE]		= { 0x0d8c, BIT(19) },
	[RST_BUS_UFS_PHY]		= { 0x0d8c, BIT(18) },
	[RST_BUS_UFS_AXI]		= { 0x0d8c, BIT(17) },
	[RST_BUS_UF]			= { 0x0d8c, BIT(16) },
	[RST_BUS_UART0]		= { 0x0e00, BIT(16) },
	[RST_BUS_UART1]		= { 0x0e04, BIT(16) },
	[RST_BUS_UART2]		= { 0x0e08, BIT(16) },
	[RST_BUS_UART3]		= { 0x0e0c, BIT(16) },
	[RST_BUS_UART4]		= { 0x0e10, BIT(16) },
	[RST_BUS_UART5]		= { 0x0e14, BIT(16) },
	[RST_BUS_UART6]		= { 0x0e18, BIT(16) },
	[RST_BUS_TWI0]			= { 0x0e80, BIT(16) },
	[RST_BUS_TWI1]			= { 0x0e84, BIT(16) },
	[RST_BUS_TWI2]			= { 0x0e88, BIT(16) },
	[RST_BUS_TWI3]			= { 0x0e8c, BIT(16) },
	[RST_BUS_TWI4]			= { 0x0e90, BIT(16) },
	[RST_BUS_TWI5]			= { 0x0e94, BIT(16) },
	[RST_BUS_TWI6]			= { 0x0e98, BIT(16) },
	[RST_BUS_TWI7]			= { 0x0e9c, BIT(16) },
	[RST_BUS_TWI8]			= { 0x0ea0, BIT(16) },
	[RST_BUS_TWI9]			= { 0x0ea4, BIT(16) },
	[RST_BUS_TWI10]		= { 0x0ea8, BIT(16) },
	[RST_BUS_TWI11]		= { 0x0eac, BIT(16) },
	[RST_BUS_TWI12]		= { 0x0eb0, BIT(16) },
	[RST_BUS_SPI0]			= { 0x0f04, BIT(16) },
	[RST_BUS_SPI1]			= { 0x0f0c, BIT(16) },
	[RST_BUS_SPI2]			= { 0x0f14, BIT(16) },
	[RST_BUS_SPIF]			= { 0x0f1c, BIT(16) },
	[RST_BUS_SPI3]			= { 0x0f24, BIT(16) },
	[RST_BUS_SPI4]			= { 0x0f2c, BIT(16) },
	[RST_BUS_GPADC0]		= { 0x0fc4, BIT(16) },
	[RST_BUS_TSENSO]		= { 0x0fe4, BIT(16) },
	[RST_BUS_IR_RX0]		= { 0x1004, BIT(16) },
	[RST_BUS_IR_TX]		= { 0x100c, BIT(16) },
	[RST_BUS_SMCARD]		= { 0x10a0, BIT(16) },
	[RST_BUS_I2S0]			= { 0x120c, BIT(16) },
	[RST_BUS_I2S1]			= { 0x121c, BIT(16) },
	[RST_BUS_I2S2]			= { 0x122c, BIT(16) },
	[RST_BUS_I2S3]			= { 0x123c, BIT(16) },
	[RST_BUS_I2S4]			= { 0x124c, BIT(16) },
	[RST_BUS_OWA0]			= { 0x128c, BIT(16) },
	[RST_BUS_DMIC]			= { 0x12cc, BIT(16) },
	[RST_BUS_AHUB]			= { 0x12d4, BIT(16) },
	[RST_BUS_AUDIOCODEC1]		= { 0x12fc, BIT(16) },
	[RST_USB_0_DEVICE]		= { 0x1304, BIT(24) },
	[RST_USB_0_EHCI]		= { 0x1304, BIT(20) },
	[RST_USB_0_OHCI]		= { 0x1304, BIT(16) },
	[RST_USB_1_EHCI]		= { 0x130c, BIT(20) },
	[RST_USB_1_OHCI]		= { 0x130c, BIT(16) },
	[RST_USB_2P0_SY]		= { 0x1344, BIT(16) },
	[RST_USB_2]			= { 0x135c, BIT(16) },
	[RST_BUS_PCIE0]		= { 0x138c, BIT(17) },
	[RST_BUS_PCIE0_PWR_UP]		= { 0x138c, BIT(16) },
	[RST_BUS_PCIE1]		= { 0x139c, BIT(17) },
	[RST_BUS_PCIE1_PWR_UP]		= { 0x139c, BIT(16) },
	[RST_BUS_HSI_SY]		= { 0x13c4, BIT(16) },
	[RST_BUS_GMAC0_TOP_AHB]	= { 0x140c, BIT(18) },
	[RST_BUS_GMAC0_AXI]		= { 0x140c, BIT(17) },
	[RST_BUS_GMAC0]		= { 0x140c, BIT(16) },
	[RST_BUS_TCON_LCD0]		= { 0x1504, BIT(16) },
	[RST_BUS_TCON_LCD1]		= { 0x150c, BIT(16) },
	[RST_BUS_TCON_LCD2]		= { 0x1514, BIT(16) },
	[RST_BUS_LVDS0]		= { 0x1544, BIT(16) },
	[RST_BUS_LVDS1]		= { 0x154c, BIT(16) },
	[RST_BUS_MIPI_DSI0]		= { 0x1584, BIT(16) },
	[RST_BUS_MIPI_DSI1]		= { 0x158c, BIT(16) },
	[RST_BUS_TCON_TV0]		= { 0x1604, BIT(16) },
	[RST_BUS_TCON_TV1]		= { 0x160c, BIT(16) },
	[RST_BUS_EDP]			= { 0x164c, BIT(16) },
	[RST_BUS_VO0_REG]		= { 0x16c4, BIT(16) },
	[RST_BUS_VO1_REG]		= { 0x16cc, BIT(16) },
	[RST_BUS_VIDEO_OUT0]		= { 0x16e4, BIT(16) },
	[RST_BUS_VIDEO_OUT1]		= { 0x16ec, BIT(16) },
	[RST_BUS_LEDC]			= { 0x1704, BIT(16) },
	[RST_BUS_DSC]			= { 0x1744, BIT(16) },
	[RST_BUS_VIDEO_IN]		= { 0x1884, BIT(16) },
	[RST_BUS_DCU_AHBMON]		= { 0x1c04, BIT(17) },
	[RST_BUS_CPU_SYS_AHBMON]	= { 0x1c04, BIT(16) },
};
/* rst_def_end */

/* ccu_def_start */
static struct clk_hw_onecell_data sun60iw3_hw_clks = {
	.hws	= {
		[CLK_PLL_REF]			= &pll_ref_clk.common.hw,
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
		[CLK_PLL_GPU0]			= &pll_gpu0_clk.common.hw,
		[CLK_PLL_VIDEO0]		= &pll_video0_clk.common.hw,
		[CLK_PLL_VIDEO0_4X]		= &pll_video0_4x_clk.common.hw,
		[CLK_PLL_VIDEO0_3X]		= &pll_video0_3x_clk.common.hw,
		[CLK_PLL_VIDEO1]		= &pll_video1_clk.common.hw,
		[CLK_PLL_VIDEO1_4X]		= &pll_video1_4x_clk.common.hw,
		[CLK_PLL_VIDEO1_3X]		= &pll_video1_3x_clk.common.hw,
		[CLK_PLL_VIDEO2]		= &pll_video2_clk.common.hw,
		[CLK_PLL_VIDEO2_4X]		= &pll_video2_4x_clk.common.hw,
		[CLK_PLL_VIDEO2_3X]		= &pll_video2_3x_clk.common.hw,
		[CLK_PLL_VE0]			= &pll_ve0_clk.common.hw,
		[CLK_PLL_AUDIO0]		= &pll_audio0_clk.common.hw,
		[CLK_PLL_AUDIO1]		= &pll_audio1_clk.common.hw,
		[CLK_PLL_AUDIO1_2X]		= &pll_audio1_2x_clk.common.hw,
		[CLK_PLL_AUDIO1_5X]		= &pll_audio1_5x_clk.common.hw,
		[CLK_PLL_NPU]			= &pll_npu_clk.common.hw,
		[CLK_AHB]			= &ahb_clk.common.hw,
		[CLK_APB0]			= &apb0_clk.common.hw,
		[CLK_APB1]			= &apb1_clk.common.hw,
		[CLK_APB_UART]			= &apb_uart_clk.common.hw,
		[CLK_TRACE]			= &trace_clk.common.hw,
		[CLK_GIC]			= &gic_clk.common.hw,
		[CLK_CPU_PERI]			= &cpu_peri_clk.common.hw,
		[CLK_ITS_PCIE0_A]		= &its_pcie0_a_clk.common.hw,
		[CLK_ITS_PCIE1_A]		= &its_pcie1_a_clk.common.hw,
		[CLK_NSI]			= &nsi_clk.common.hw,
		[CLK_MBUS]			= &mbus_clk.common.hw,
		[CLK_IOMMU0_SYS_H]		= &iommu0_sys_h_clk.common.hw,
		[CLK_IOMMU0_SYS_P]		= &iommu0_sys_p_clk.common.hw,
		[CLK_IOMMU0_SYS_MBUS]		= &iommu0_sys_mbus_clk.common.hw,
		[CLK_MSI_LITE0]			= &msi_lite0_clk.common.hw,
		[CLK_MSI_LITE1]			= &msi_lite1_clk.common.hw,
		[CLK_MSI_LITE2]			= &msi_lite2_clk.common.hw,
		[CLK_PLL_STBY_PERI0]		= &pll_stby_peri0_bus_clk.common.hw,
		[CLK_STORE_AHB_GATE]		= &store_ahb_bus_clk.common.hw,
		[CLK_MSILITE0_AHB_BUS]		= &msilite0_ahb_bus_clk.common.hw,
		[CLK_USB_SYS_AHB_BUS]		= &usb_sys_ahb_bus_clk.common.hw,
		[CLK_HSI_AHB]			= &hsi_ahb_clk.common.hw,
		[CLK_GPU0_AHB_BUS]		= &gpu0_ahb_bus_clk.common.hw,
		[CLK_NPU_AHB_BUS]		= &npu_ahb_bus_clk.common.hw,
		[CLK_DE_AHB_BUS]		= &de_ahb_bus_clk.common.hw,
		[CLK_VID_OUT0_AHB_BUS]		= &vid_out0_ahb_bus_clk.common.hw,
		[CLK_VID_IN_AHB_BUS]		= &vid_in_ahb_bus_clk.common.hw,
		[CLK_VE_AHB_BUS]		= &ve_ahb_bus_clk.common.hw,
		[CLK_MBUS_USB2_BUS]		= &usb2_mbus_bus_clk.common.hw,
		[CLK_MBUS_STORE_BUS]		= &store_mbus_bus_clk.common.hw,
		[CLK_MBUS_MSILITE0_BUS]	= &msilite0_mbus_bus_clk.common.hw,
		[CLK_MBUS_HSI_BUS]		= &hsi_mbus_bus_clk.common.hw,
		[CLK_MBUS_VIDEO_IN_BUS]	= &video_in_mbus_bus_clk.common.hw,
		[CLK_MBUS_NPU_BUS]		= &npu_mbus_bus_clk.common.hw,
		[CLK_MBUS_GPU0_BUS]		= &gpu0_mbus_bus_clk.common.hw,
		[CLK_VE_MBUS_BUS]		= &ve_mbus_bus_clk.common.hw,
		[CLK_MBUS_DESYS_BUS]		= &desys_mbus_bus_clk.common.hw,
		[CLK_IOMMU0_MBUS_BUS]		= &iommu0_mbus_bus_clk.common.hw,
		[CLK_GMAC0_MBUS]		= &gmac0_mbus_clk.common.hw,
		[CLK_ISP_MBUS]			= &isp_mbus_clk.common.hw,
		[CLK_CSI_MBUS]			= &csi_mbus_clk.common.hw,
		[CLK_DMA1_MBUS]			= &dma1_mbus_clk.common.hw,
		[CLK_MBUS_CE]			= &ce_mbus_clk.common.hw,
		[CLK_MBUS_VE]			= &ve_mbus_clk.common.hw,
		[CLK_MBUS_DMA0]			= &dma0_mbus_clk.common.hw,
		[CLK_DMA0]			= &dma0_clk.common.hw,
		[CLK_DMA1]			= &dma1_clk.common.hw,
		[CLK_SPINLOCK]			= &spinlock_clk.common.hw,
		[CLK_MSGBOX0]			= &msgbox0_clk.common.hw,
		[CLK_PWM0]			= &pwm0_clk.common.hw,
		[CLK_PWM1]			= &pwm1_clk.common.hw,
		[CLK_DCU]			= &dcu_clk.common.hw,
		[CLK_SYSDAP]			= &sysdap_clk.common.hw,
		[CLK_TIMER0]			= &timer0_clk.common.hw,
		[CLK_TIMER1]			= &timer1_clk.common.hw,
		[CLK_TIMER2]			= &timer2_clk.common.hw,
		[CLK_TIMER3]			= &timer3_clk.common.hw,
		[CLK_TIMER4]			= &timer4_clk.common.hw,
		[CLK_TIMER5]			= &timer5_clk.common.hw,
		[CLK_TIMER6]			= &timer6_clk.common.hw,
		[CLK_TIMER7]			= &timer7_clk.common.hw,
		[CLK_TIMER8]			= &timer8_clk.common.hw,
		[CLK_TIMER9]			= &timer9_clk.common.hw,
		[CLK_BUS_TIMER]			= &timer_bus_clk.common.hw,
		[CLK_DE0]			= &de0_clk.common.hw,
		[CLK_BUS_DE0]			= &de0_bus_clk.common.hw,
		[CLK_VEP]			= &vep_clk.common.hw,
		[CLK_VEP_BUS]			= &vep_bus_clk.common.hw,
		[CLK_G2D]			= &g2d_clk.common.hw,
		[CLK_G2D_BUS]			= &g2d_bus_clk.common.hw,
		[CLK_EINK_PANEL]		= &eink_panel_clk.common.hw,
		[CLK_EINK_BUS]			= &eink_bus_clk.common.hw,
		[CLK_VE0]			= &ve0_clk.common.hw,
		[CLK_VE0_BUS]			= &ve0_bus_clk.common.hw,
		[CLK_CE]			= &ce_clk.common.hw,
		[CLK_BUS_CE_KEYSRAM]		= &ce_keysram_bus_clk.common.hw,
		[CLK_BUS_CE_SYS]		= &ce_bus_clk.common.hw,
		[CLK_NPU]			= &npu_clk.common.hw,
		[CLK_BUS_NPU]			= &npu_bus_clk.common.hw,
		[CLK_GPU0]			= &gpu0_clk.common.hw,
		[CLK_BUS_GPU0]			= &gpu0_bus_clk.common.hw,
		[CLK_DRAM0]			= &dram0_clk.common.hw,
		[CLK_BUS_DRAM0]			= &dram0_bus_clk.common.hw,
		[CLK_SMHC0]			= &smhc0_clk.common.hw,
		[CLK_BUS_SMHC0]			= &smhc0_bus_clk.common.hw,
		[CLK_SMHC1]			= &smhc1_clk.common.hw,
		[CLK_BUS_SMHC1]			= &smhc1_bus_clk.common.hw,
		[CLK_SMHC2]			= &smhc2_clk.common.hw,
		[CLK_BUS_SMHC2]			= &smhc2_bus_clk.common.hw,
		[CLK_SMHC3]			= &smhc3_clk.common.hw,
		[CLK_BUS_SMHC3]			= &smhc3_bus_clk.common.hw,
		[CLK_UFS_AXI]			= &ufs_axi_clk.common.hw,
		[CLK_UFS_CFG]			= &ufs_cfg_clk.common.hw,
		[CLK_BUS_UFS_REF]		= &ufs_ref_bus_clk.common.hw,
		[CLK_BUS_UFS_AHB]		= &ufs_bus_clk.common.hw,
		[CLK_UART0]			= &uart0_clk.common.hw,
		[CLK_UART1]			= &uart1_clk.common.hw,
		[CLK_UART2]			= &uart2_clk.common.hw,
		[CLK_UART3]			= &uart3_clk.common.hw,
		[CLK_UART4]			= &uart4_clk.common.hw,
		[CLK_UART5]			= &uart5_clk.common.hw,
		[CLK_UART6]			= &uart6_clk.common.hw,
		[CLK_TWI0]			= &twi0_clk.common.hw,
		[CLK_TWI1]			= &twi1_clk.common.hw,
		[CLK_TWI2]			= &twi2_clk.common.hw,
		[CLK_TWI3]			= &twi3_clk.common.hw,
		[CLK_TWI4]			= &twi4_clk.common.hw,
		[CLK_TWI5]			= &twi5_clk.common.hw,
		[CLK_TWI6]			= &twi6_clk.common.hw,
		[CLK_TWI7]			= &twi7_clk.common.hw,
		[CLK_TWI8]			= &twi8_clk.common.hw,
		[CLK_TWI9]			= &twi9_clk.common.hw,
		[CLK_TWI10]			= &twi10_clk.common.hw,
		[CLK_TWI11]			= &twi11_clk.common.hw,
		[CLK_TWI12]			= &twi12_clk.common.hw,
		[CLK_SPI0]			= &spi0_clk.common.hw,
		[CLK_BUS_SPI0]			= &spi0_bus_clk.common.hw,
		[CLK_SPI1]			= &spi1_clk.common.hw,
		[CLK_BUS_SPI1]			= &spi1_bus_clk.common.hw,
		[CLK_SPI2]			= &spi2_clk.common.hw,
		[CLK_BUS_SPI2]			= &spi2_bus_clk.common.hw,
		[CLK_SPIF]			= &spif_clk.common.hw,
		[CLK_BUS_SPIF]			= &spif_bus_clk.common.hw,
		[CLK_SPI3]			= &spi3_clk.common.hw,
		[CLK_BUS_SPI3]			= &spi3_bus_clk.common.hw,
		[CLK_SPI4]			= &spi4_clk.common.hw,
		[CLK_BUS_SPI4]			= &spi4_bus_clk.common.hw,
		[CLK_GPADC0]			= &gpadc0_clk.common.hw,
		[CLK_BUS_GPADC0]		= &gpadc0_bus_clk.common.hw,
		[CLK_THS0]			= &ths0_clk.common.hw,
		[CLK_IRRX]			= &irrx_clk.common.hw,
		[CLK_BUS_IRRX]			= &irrx_bus_clk.common.hw,
		[CLK_IRTX]			= &irtx_clk.common.hw,
		[CLK_BUS_IRTX]			= &irtx_bus_clk.common.hw,
		[CLK_SMCARD]			= &smcard_clk.common.hw,
		[CLK_I2SPCM0]			= &i2spcm0_clk.common.hw,
		[CLK_BUS_I2SPCM0]		= &i2spcm0_bus_clk.common.hw,
		[CLK_I2SPCM1]			= &i2spcm1_clk.common.hw,
		[CLK_BUS_I2SPCM1]		= &i2spcm1_bus_clk.common.hw,
		[CLK_I2SPCM2]			= &i2spcm2_clk.common.hw,
		[CLK_BUS_I2SPCM2]		= &i2spcm2_bus_clk.common.hw,
		[CLK_I2SPCM3]			= &i2spcm3_clk.common.hw,
		[CLK_BUS_I2SPCM3]		= &i2spcm3_bus_clk.common.hw,
		[CLK_I2SPCM4]			= &i2spcm4_clk.common.hw,
		[CLK_BUS_I2SPCM4] 		= &i2spcm4_bus_clk.common.hw,
		[CLK_OWA_TX]			= &owa_tx_clk.common.hw,
		[CLK_OWA_RX]			= &owa_rx_clk.common.hw,
		[CLK_BUS_OWA]			= &owa_bus_clk.common.hw,
		[CLK_DMIC]			= &dmic_clk.common.hw,
		[CLK_BUS_DMIC]			= &dmic_bus_clk.common.hw,
		[CLK_AHUB]			= &ahub_clk.common.hw,
		[CLK_BUS_AUDIO_SYS]		= &audio_sys_bus_clk.common.hw,
		[CLK_AUDIOCODEC1_DAC]		= &audiocodec1_dac_clk.common.hw,
		[CLK_BUS_AUDIOCODEC1]		= &audiocodec1_bus_clk.common.hw,
		[CLK_BUS_USB]			= &usb_bus_clk.common.hw,
		[CLK_USB0_DEVICE]		= &usb0_device_clk.common.hw,
		[CLK_USB0_EHCI]			= &usb0_ehci_clk.common.hw,
		[CLK_USB0_OHCI]			= &usb0_ohci_clk.common.hw,
		[CLK_BUS_USB1]			= &usb1_bus_clk.common.hw,
		[CLK_USB1_EHCI]			= &usb1_ehci_clk.common.hw,
		[CLK_USB1_OHCI]			= &usb1_ohci_clk.common.hw,
		[CLK_USB2_REF]			= &usb2_ref_clk.common.hw,
		[CLK_BUS_USB2_SYS_AHB]		= &usb2_sys_bus_clk.common.hw,
		[CLK_USB2_U2_REF]		= &usb2_u2_ref_clk.common.hw,
		[CLK_USB2_SUSPEND]		= &usb2_suspend_clk.common.hw,
		[CLK_USB2_MF]			= &usb2_mf_clk.common.hw,
		[CLK_USB2_U3_UTMI]		= &usb2_u3_utmi_clk.common.hw,
		[CLK_USB2_U2_PIPE]		= &usb2_u2_pipe_clk.common.hw,
		[CLK_PCIE_AUX]			= &pcie_aux_clk.common.hw,
		[CLK_PCIE_AXI_SLV]		= &pcie_axi_slv_clk.common.hw,
		[CLK_HSI_COMB0_PHY_CFG]		= &hsi_comb0_phy_cfg_clk.common.hw,
		[CLK_BUS_HSI_AXI]		= &hsi_axi_bus_clk.common.hw,
		[CLK_BUS_HSI_AHB]		= &hsi_ahb_bus_clk.common.hw,
		[CLK_GMAC0_PHY]			= &gmac0_phy_clk.common.hw,
		[CLK_GMAC0_PTP_REF]		= &gmac0_ptp_clk.common.hw,
		[CLK_BUS_GMAC0]			= &gmac0_bus_clk.common.hw,
		[CLK_TCON_LCD0]			= &tcon_lcd0_clk.common.hw,
		[CLK_BUS_TCON_LCD0]		= &tcon_lcd0_bus_clk.common.hw,
		[CLK_TCON_LCD1]			= &tcon_lcd1_clk.common.hw,
		[CLK_BUS_TCON_LCD1]		= &tcon_lcd1_bus_clk.common.hw,
		[CLK_TCON_LCD2]			= &tcon_lcd2_clk.common.hw,
		[CLK_BUS_TCON_LCD2]		= &tcon_lcd2_bus_clk.common.hw,
		[CLK_DSI0]			= &dsi0_clk.common.hw,
		[CLK_BUS_DSI0]			= &dsi0_bus_clk.common.hw,
		[CLK_DSI1]			= &dsi1_clk.common.hw,
		[CLK_BUS_DSI1]			= &dsi1_bus_clk.common.hw,
		[CLK_COMBPHY0]			= &combphy0_clk.common.hw,
		[CLK_COMBPHY1]			= &combphy1_clk.common.hw,
		[CLK_TCONTV0]			= &tcontv0_clk.common.hw,
		[CLK_TCONTV1]			= &tcontv1_clk.common.hw,
		[CLK_EDP_TV]			= &edp_tv_clk.common.hw,
		[CLK_BUS_EDP]			= &edp_bus_clk.common.hw,
		[CLK_BUS_VO0_REG]		= &vo0_reg_bus_clk.common.hw,
		[CLK_BUS_VO1_REG]		= &vo1_reg_bus_clk.common.hw,
		[CLK_LEDC]			= &ledc_clk.common.hw,
		[CLK_BUS_LEDC]			= &ledc_bus_clk.common.hw,
		[CLK_BUS_DSC]			= &dsc_bus_clk.common.hw,
		[CLK_CSI_MASTER0]		= &csi_master0_clk.common.hw,
		[CLK_CSI_MASTER1]		= &csi_master1_clk.common.hw,
		[CLK_CSI_MASTER2]		= &csi_master2_clk.common.hw,
		[CLK_CSI]			= &csi_clk.common.hw,
		[CLK_ISP]			= &isp_clk.common.hw,
		[CLK_BUS_VIDEO_IN]		= &vid_in_bus_clk.common.hw,
		[CLK_BUS_PLL_OUTPUT_BYPASS]	= &pll_output_bypass_bus_clk.common.hw,
		[CLK_BUS_DCU_AHBMON]		= &dcu_ahbmon_bus_clk.common.hw,
		[CLK_BUS_CPU_SYS_AHBMON]	= &cpu_sys_ahbmon_bus_clk.common.hw,
		[CLK_BUS_CLK50M]		= &clk50m_bus_clk.common.hw,
		[CLK_BUS_CLK25M]		= &clk25m_bus_clk.common.hw,
		[CLK_BUS_CLK16M]		= &clk16m_bus_clk.common.hw,
		[CLK_BUS_CLK12M]		= &clk12m_bus_clk.common.hw,
		[CLK_BUS_CLK24M]		= &clk24m_bus_clk.common.hw,
	},
	.num = CLK_NUMBER,
};
/* ccu_def_end */

static struct ccu_common *sun60iw3_ccu_clks[] = {
	&pll_ref_clk.common,
	&pll_peri0_clk.common,
	&pll_peri0_2x_clk.common,
	&pll_peri0_800m_clk.common,
	&pll_peri0_480m_clk.common,
	&pll_peri1_clk.common,
	&pll_peri1_2x_clk.common,
	&pll_peri1_800m_clk.common,
	&pll_peri1_480m_clk.common,
	&pll_gpu0_clk.common,
	&pll_video0_clk.common,
	&pll_video0_4x_clk.common,
	&pll_video0_3x_clk.common,
	&pll_video1_clk.common,
	&pll_video1_4x_clk.common,
	&pll_video1_3x_clk.common,
	&pll_video2_clk.common,
	&pll_video2_4x_clk.common,
	&pll_video2_3x_clk.common,
	&pll_ve0_clk.common,
	&pll_audio0_clk.common,
	&pll_audio1_clk.common,
	&pll_audio1_2x_clk.common,
	&pll_audio1_5x_clk.common,
	&pll_npu_clk.common,
	&ahb_clk.common,
	&apb0_clk.common,
	&apb1_clk.common,
	&apb_uart_clk.common,
	&trace_clk.common,
	&gic_clk.common,
	&cpu_peri_clk.common,
	&its_pcie0_a_clk.common,
	&its_pcie1_a_clk.common,
	&nsi_clk.common,
	&mbus_clk.common,
	&iommu0_sys_h_clk.common,
	&iommu0_sys_p_clk.common,
	&iommu0_sys_mbus_clk.common,
	&msi_lite0_clk.common,
	&msi_lite1_clk.common,
	&msi_lite2_clk.common,
	&pll_stby_peri0_bus_clk.common,
	&store_ahb_bus_clk.common,
	&msilite0_ahb_bus_clk.common,
	&usb_sys_ahb_bus_clk.common,
	&hsi_ahb_clk.common,
	&gpu0_ahb_bus_clk.common,
	&npu_ahb_bus_clk.common,
	&de_ahb_bus_clk.common,
	&vid_out0_ahb_bus_clk.common,
	&vid_in_ahb_bus_clk.common,
	&ve_ahb_bus_clk.common,
	&usb2_mbus_bus_clk.common,
	&store_mbus_bus_clk.common,
	&msilite0_mbus_bus_clk.common,
	&hsi_mbus_bus_clk.common,
	&video_in_mbus_bus_clk.common,
	&npu_mbus_bus_clk.common,
	&gpu0_mbus_bus_clk.common,
	&ve_mbus_bus_clk.common,
	&desys_mbus_bus_clk.common,
	&iommu0_mbus_bus_clk.common,
	&gmac0_mbus_clk.common,
	&isp_mbus_clk.common,
	&csi_mbus_clk.common,
	&dma1_mbus_clk.common,
	&ce_mbus_clk.common,
	&ve_mbus_clk.common,
	&dma0_mbus_clk.common,
	&dma0_clk.common,
	&dma1_clk.common,
	&spinlock_clk.common,
	&msgbox0_clk.common,
	&pwm0_clk.common,
	&pwm1_clk.common,
	&dcu_clk.common,
	&sysdap_clk.common,
	&timer0_clk.common,
	&timer1_clk.common,
	&timer2_clk.common,
	&timer3_clk.common,
	&timer4_clk.common,
	&timer5_clk.common,
	&timer6_clk.common,
	&timer7_clk.common,
	&timer8_clk.common,
	&timer9_clk.common,
	&timer_bus_clk.common,
	&de0_clk.common,
	&de0_bus_clk.common,
	&vep_clk.common,
	&vep_bus_clk.common,
	&g2d_clk.common,
	&g2d_bus_clk.common,
	&eink_panel_clk.common,
	&eink_bus_clk.common,
	&ve0_clk.common,
	&ve0_bus_clk.common,
	&ce_clk.common,
	&ce_keysram_bus_clk.common,
	&ce_bus_clk.common,
	&npu_clk.common,
	&npu_bus_clk.common,
	&gpu0_clk.common,
	&gpu0_bus_clk.common,
	&dram0_clk.common,
	&dram0_bus_clk.common,
	&smhc0_clk.common,
	&smhc0_bus_clk.common,
	&smhc1_clk.common,
	&smhc1_bus_clk.common,
	&smhc2_clk.common,
	&smhc2_bus_clk.common,
	&smhc3_clk.common,
	&smhc3_bus_clk.common,
	&ufs_axi_clk.common,
	&ufs_cfg_clk.common,
	&ufs_ref_bus_clk.common,
	&ufs_bus_clk.common,
	&uart0_clk.common,
	&uart1_clk.common,
	&uart2_clk.common,
	&uart3_clk.common,
	&uart4_clk.common,
	&uart5_clk.common,
	&uart6_clk.common,
	&twi0_clk.common,
	&twi1_clk.common,
	&twi2_clk.common,
	&twi3_clk.common,
	&twi4_clk.common,
	&twi5_clk.common,
	&twi6_clk.common,
	&twi7_clk.common,
	&twi8_clk.common,
	&twi9_clk.common,
	&twi10_clk.common,
	&twi11_clk.common,
	&twi12_clk.common,
	&spi0_clk.common,
	&spi0_bus_clk.common,
	&spi1_clk.common,
	&spi1_bus_clk.common,
	&spi2_clk.common,
	&spi2_bus_clk.common,
	&spif_clk.common,
	&spif_bus_clk.common,
	&spi3_clk.common,
	&spi3_bus_clk.common,
	&spi4_clk.common,
	&spi4_bus_clk.common,
	&gpadc0_clk.common,
	&gpadc0_bus_clk.common,
	&ths0_clk.common,
	&irrx_clk.common,
	&irrx_bus_clk.common,
	&irtx_clk.common,
	&irtx_bus_clk.common,
	&smcard_clk.common,
	&i2spcm0_clk.common,
	&i2spcm0_bus_clk.common,
	&i2spcm1_clk.common,
	&i2spcm1_bus_clk.common,
	&i2spcm2_clk.common,
	&i2spcm2_bus_clk.common,
	&i2spcm3_clk.common,
	&i2spcm3_bus_clk.common,
	&i2spcm4_clk.common,
	&i2spcm4_bus_clk.common,
	&owa_tx_clk.common,
	&owa_rx_clk.common,
	&owa_bus_clk.common,
	&dmic_clk.common,
	&dmic_bus_clk.common,
	&ahub_clk.common,
	&audio_sys_bus_clk.common,
	&audiocodec1_dac_clk.common,
	&audiocodec1_bus_clk.common,
	&usb_bus_clk.common,
	&usb0_device_clk.common,
	&usb0_ehci_clk.common,
	&usb0_ohci_clk.common,
	&usb1_bus_clk.common,
	&usb1_ehci_clk.common,
	&usb1_ohci_clk.common,
	&usb2_ref_clk.common,
	&usb2_sys_bus_clk.common,
	&usb2_u2_ref_clk.common,
	&usb2_suspend_clk.common,
	&usb2_mf_clk.common,
	&usb2_u3_utmi_clk.common,
	&usb2_u2_pipe_clk.common,
	&pcie_aux_clk.common,
	&pcie_axi_slv_clk.common,
	&hsi_comb0_phy_cfg_clk.common,
	&hsi_axi_bus_clk.common,
	&hsi_ahb_bus_clk.common,
	&gmac0_phy_clk.common,
	&gmac0_ptp_clk.common,
	&gmac0_bus_clk.common,
	&tcon_lcd0_clk.common,
	&tcon_lcd0_bus_clk.common,
	&tcon_lcd1_clk.common,
	&tcon_lcd1_bus_clk.common,
	&tcon_lcd2_clk.common,
	&tcon_lcd2_bus_clk.common,
	&dsi0_clk.common,
	&dsi0_bus_clk.common,
	&dsi1_clk.common,
	&dsi1_bus_clk.common,
	&combphy0_clk.common,
	&combphy1_clk.common,
	&tcontv0_clk.common,
	&tcontv1_clk.common,
	&edp_tv_clk.common,
	&edp_bus_clk.common,
	&vo0_reg_bus_clk.common,
	&vo1_reg_bus_clk.common,
	&ledc_clk.common,
	&ledc_bus_clk.common,
	&dsc_bus_clk.common,
	&csi_master0_clk.common,
	&csi_master1_clk.common,
	&csi_master2_clk.common,
	&csi_clk.common,
	&isp_clk.common,
	&vid_in_bus_clk.common,
	&pll_output_bypass_bus_clk.common,
	&dcu_ahbmon_bus_clk.common,
	&cpu_sys_ahbmon_bus_clk.common,
	&clk50m_bus_clk.common,
	&clk25m_bus_clk.common,
	&clk16m_bus_clk.common,
	&clk12m_bus_clk.common,
	&clk24m_bus_clk.common,
};

static struct ccu_reg_dump sun60iw3_distbus_restore_clks[] = {
	{ 0x05C0, AHB_MASTER_KEY_VALUE }, /* AHB_GATE_SW_CFG */
	{ 0x05E0, MBUS_MASTER_KEY_VALUE }, /* MBUS_MAT_CLK_GATING_REG */
	{ 0x05E4, MBUS_GATE_KEY_VALUE }, /* MBUS_GATE_ENABLE_REG */
};

static const struct sunxi_ccu_desc sun60iw3_ccu_desc = {
	.ccu_clks	= sun60iw3_ccu_clks,
	.num_ccu_clks	= ARRAY_SIZE(sun60iw3_ccu_clks),

	.hw_clks	= &sun60iw3_hw_clks,

	.resets		= sun60iw3_ccu_resets,
	.num_resets	= ARRAY_SIZE(sun60iw3_ccu_resets),
};

static int sun60iw3_ccu_probe(struct platform_device *pdev)
{
	int ret;
	struct resource *res;
	struct device *dev = &pdev->dev;
	void __iomem *reg;

	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
	if (!res) {
		dev_err(dev, "Fail to get IORESOURCE_MEM\n");
		return -EINVAL;
	}

	reg = devm_ioremap(dev, res->start, resource_size(res));
	if (IS_ERR(reg)) {
		dev_err(dev, "Fail to map IO resource\n");
		return PTR_ERR(reg);
	}

	/*
	 * 1. Enable pll_xxx clk gate
	 * 2. Set pll_xxx auto gate to auto
	 */
	set_reg(reg + SUN60IW3_PLL_PERI0_EN_REG, 0x8fff0000, 32, 0);
	set_reg(reg + SUN60IW3_PLL_PERI1_EN_REG, 0x9fff0000, 32, 0);
	set_reg(reg + SUN60IW3_PLL_VIDEO_EN_REG, 0x770000, 32, 0);
	set_reg(reg + SUN60IW3_PLL_GPU_EN_REG, 0x10000, 32, 0);
	set_reg(reg + SUN60IW3_PLL_VE_EN_REG, 0x10000, 32, 0);
	set_reg(reg + SUN60IW3_PLL_AUDIO_EN_REG, 0x70000, 32, 0);
	set_reg(reg + SUN60IW3_PLL_NPU_EN_REG, 0x10000, 32, 0);

	ret = sunxi_ccu_probe(pdev->dev.of_node, reg, &sun60iw3_ccu_desc);
	if (ret)
		return ret;

	sunxi_ccu_sleep_init(reg, sun60iw3_ccu_clks,
			ARRAY_SIZE(sun60iw3_ccu_clks),
			sun60iw3_distbus_restore_clks,
			ARRAY_SIZE(sun60iw3_distbus_restore_clks));

	sunxi_info(NULL, "sunxi ccu driver version: %s\n", SUNXI_CCU_VERSION);
	return 0;
}

static const struct of_device_id sun60iw3_ccu_ids[] = {
	{ .compatible = "allwinner,sun60iw3-ccu" },
	{ }
};

static struct platform_driver sun60iw3_ccu_driver = {
	.probe	= sun60iw3_ccu_probe,
	.driver	= {
		.name	= "sun60iw3-ccu",
		.of_match_table	= sun60iw3_ccu_ids,
	},
};

static int __init sun60iw3_ccu_init(void)
{
	int err;

	err = platform_driver_register(&sun60iw3_ccu_driver);
	if (err)
		pr_err("register ccu sun60iw3 failed\n");

	return err;
}

core_initcall(sun60iw3_ccu_init);

static void __exit sun60iw3_ccu_exit(void)
{
	platform_driver_unregister(&sun60iw3_ccu_driver);
}
module_exit(sun60iw3_ccu_exit);

MODULE_DESCRIPTION("Allwinner sun60iw3 clk driver");
MODULE_AUTHOR("geyoupeng<geyoupeng@allwinnertech.com>");
MODULE_LICENSE("GPL v2");
MODULE_VERSION(SUNXI_CCU_VERSION);
