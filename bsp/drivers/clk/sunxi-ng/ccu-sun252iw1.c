// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */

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
#include "ccu_sdm.h"

#include "ccu-sun252iw1.h"

#define SUNXI_CCU_VERSION	"0.0.16"

/* ccu_des_start */

#define UPD_KEY_VALUE		0x8000000

#define SUN252IW1_PLL_DDR_CTRL_REG   0x0010
static struct ccu_nm pll_ddr_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.ldo_en		= BIT(30),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 75, 150),
	.m		= _SUNXI_CCU_DIV(0, 1), /* output divider */
	.min_rate	= 1800000000,
	.max_rate	= 3600000000,
	.sdm		= _SUNXI_CCU_SDM_INFO(BIT(24), 0x0110),
	.common		= {
		.reg		= SUN252IW1_PLL_DDR_CTRL_REG,
		.hw.init	= CLK_HW_INIT("pll-ddr", "dcxo24M",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IS_CRITICAL),
	},
};

#define SUN252IW1_PLL_PERI_CTRL_REG   0x0020
static struct ccu_nm pll_peri_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.ldo_en		= BIT(30),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate	= 1272000000,
	.max_rate	= 2520000000,
	.sdm		= _SUNXI_CCU_SDM_INFO(BIT(24), 0x0120),
	.common		= {
		.reg		= SUN252IW1_PLL_PERI_CTRL_REG,
		.hw.init	= CLK_HW_INIT("pll-peri", "dcxo24M",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IS_CRITICAL),
	},
};

static SUNXI_CCU_M(pll_peri_2x_clk, "pll-peri-2x",
		"pll-peri", 0x0020, 16, 3, 0);

static SUNXI_CCU_M(pll_peri_800m_clk, "pll-peri-800m",
		"pll-peri", 0x0020, 20, 3, 0);

static SUNXI_CCU_M(pll_peri_480m_clk, "pll-peri-480m",
		"pll-peri", 0x0020, 2, 3, 0);


static CLK_FIXED_FACTOR_HW(pll_peri_600m_clk, "pll-peri-600m",
		&pll_peri_2x_clk.common.hw,
		2, 1, 0);

static CLK_FIXED_FACTOR_HW(pll_peri_400m_clk, "pll-peri-400m",
		&pll_peri_2x_clk.common.hw,
		3, 1, 0);

static CLK_FIXED_FACTOR(pll_peri_300m_clk, "pll-peri-300m",
		"pll-peri-600m",
		2, 1, 0);

static CLK_FIXED_FACTOR(pll_peri_200m_clk, "pll-peri-200m",
		"pll-peri-400m",
		2, 1, 0);

static CLK_FIXED_FACTOR(pll_peri_160m_clk, "pll-peri-160m",
		"pll-peri-480m",
		3, 1, 0);

static CLK_FIXED_FACTOR(pll_peri_150m_clk, "pll-peri-150m",
		"pll-peri-300m",
		2, 1, 0);

#define SUN252IW1_PLL_VIDEO_CTRL_REG   0x0040
static struct ccu_nm pll_video_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.ldo_en		= BIT(30),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate	= 1272000000,
	.max_rate	= 2520000000,
	.sdm		= _SUNXI_CCU_SDM_INFO(BIT(24), 0x0140),
	.common		= {
		.reg		= SUN252IW1_PLL_VIDEO_CTRL_REG,
		.hw.init	= CLK_HW_INIT("pll-video", "dcxo24M",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IS_CRITICAL),
	},
};

static SUNXI_CCU_M(pll_video_4x_clk, "pll-video-4x",
		"pll-video", SUN252IW1_PLL_VIDEO_CTRL_REG,
		0, 1, CLK_SET_RATE_PARENT);

static CLK_FIXED_FACTOR_HW(pll_video_2x_clk, "pll-video-2x",
		&pll_video_clk.common.hw,
		2, 1, CLK_SET_RATE_PARENT);

static CLK_FIXED_FACTOR_HW(pll_video_1x_clk, "pll-video-1x",
		&pll_video_clk.common.hw,
		4, 1, CLK_SET_RATE_PARENT);

#define SUN252IW1_PLL_CSI_CTRL_REG   0x0048
static struct ccu_nm pll_csi_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.ldo_en		= BIT(30),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate	= 1272000000,
	.max_rate	= 2520000000,
	.sdm		= _SUNXI_CCU_SDM_INFO(BIT(24), 0x0148),
	.common		= {
		.reg		= SUN252IW1_PLL_CSI_CTRL_REG,
		.hw.init	= CLK_HW_INIT("pll-csi", "dcxo24M",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IS_CRITICAL),
	},
};

static SUNXI_CCU_M(pll_csi_4x_clk, "pll-csi-4x",
		"pll-csi", SUN252IW1_PLL_CSI_CTRL_REG,
		0, 1, CLK_SET_RATE_PARENT);

static CLK_FIXED_FACTOR_HW(pll_csi_2x_clk, "pll-csi-2x",
		&pll_csi_clk.common.hw,
		2, 1, CLK_SET_RATE_PARENT);

static CLK_FIXED_FACTOR_HW(pll_csi_1x_clk, "pll-csi-1x",
		&pll_csi_clk.common.hw,
		4, 1, CLK_SET_RATE_PARENT);

#define SUN252IW1_PLL_AUDIO_CTRL_REG   0x0078
static struct ccu_sdm_setting pll_audio_sdm_table[] = {
	{ .rate = 2032128000,  .pattern = 0xC0015810, .m = 1, .n = 84 },
};

static struct ccu_nm pll_audio_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.ldo_en		= BIT(30),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 64, 130),
	.sdm		= _SUNXI_CCU_SDM(pll_audio_sdm_table, BIT(24),
			0x178, BIT(31)),
	.min_rate	= 1536000000,
	.max_rate	= 3120000000,
	.common		= {
		.reg		= SUN252IW1_PLL_AUDIO_CTRL_REG,
		.features	= CCU_FEATURE_SIGMA_DELTA_MOD,
		.hw.init	= CLK_HW_INIT("pll-audio", "dcxo24M",
				&ccu_nm_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IS_CRITICAL),
	},
};

static SUNXI_CCU_M(pll_audio_div2_clk, "pll-audio-div2",
		"pll-audio", SUN252IW1_PLL_AUDIO_CTRL_REG,
		16, 3,
		0);

static SUNXI_CCU_M(pll_audio_div3_clk, "pll-audio-div3",
		"pll-audio", SUN252IW1_PLL_AUDIO_CTRL_REG,
		20, 3,
		0);

static SUNXI_CCU_M(pll_audio_div5_clk, "pll-audio-div5",
		"pll-audio", SUN252IW1_PLL_AUDIO_CTRL_REG,
		2, 3,
		0);  /* The default frequency is 614.4MHZ (24.576MHZ * 25) */

#define SUN252IW1_PLL_NPU_CTRL_REG   0x0080
static struct ccu_nm pll_npu_clk = {
	.output			= BIT(27),
	.lock			= BIT(28),
	.lock_enable		= BIT(29),
	.ldo_en			= BIT(30),
	.enable			= BIT(31),
	.n			= _SUNXI_CCU_MULT_MIN_MAX(8, 8, 53, 105),
	.min_rate		= 1272000000,
	.max_rate		= 2520000000,
	.sdm		= _SUNXI_CCU_SDM_INFO(BIT(24), 0x0180),
	.common			= {
		.reg		= SUN252IW1_PLL_NPU_CTRL_REG,
		.hw.init	= CLK_HW_INIT("pll-npu", "dcxo24M",
				&ccu_nm_determine_ops,
				CLK_SET_RATE_UNGATE |
				CLK_IS_CRITICAL),
	},
};

static SUNXI_CCU_M(pll_npu_4x_clk, "pll-npu-4x",
		"pll-npu", SUN252IW1_PLL_NPU_CTRL_REG,
		0, 1, CLK_SET_RATE_PARENT);

static CLK_FIXED_FACTOR_HW(pll_npu_2x_clk, "pll-npu-2x",
		&pll_npu_clk.common.hw,
		2, 1, CLK_SET_RATE_PARENT);

static CLK_FIXED_FACTOR_HW(pll_npu_1x_clk, "pll-npu-1x",
		&pll_npu_clk.common.hw,
		4, 1, CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(ipmc_bus_clk, "ipmc-bus",
			"dcxo24M",
			0x04FC, BIT(31), 0);

static const char * const pic_parents[] = { "pll-peri-200m", "pll-peri-400m" };

static SUNXI_CCU_MUX_WITH_GATE(pic_clk, "pic",
			pic_parents, 0x0508,
			24, 1,  /* mux */
			BIT(31), 0);

static const char * const ahb_parents[] = { "dcxo24M", "ext_32k", "rc_16m", "pll-peri-600m" };

static SUNXI_CCU_MP_WITH_MUX(ahb_clk, "ahb",
			ahb_parents,
			0x0510,
			0, 5,	/* M */
			8, 2,	/* P */
			24, 2,	/* mux */
			0);

static const char * const apb0_parents[] = { "dcxo24M", "ext_32k", "rc_16m", "pll-peri-600m" };

static SUNXI_CCU_MP_WITH_MUX(apb0_clk, "apb0",
			apb0_parents,
			0x0520,
			0, 5,	/* M */
			8, 2,	/* P */
			24, 2,	/* mux */
			0);

static const char * const apb1_parents[] = { "dcxo24M", "ext_32k", "rc_16m", "pll-peri-600m" };

static SUNXI_CCU_MP_WITH_MUX(apb1_clk, "apb1",
			apb1_parents,
			0x0524,
			0, 5,	/* M */
			8, 2,	/* P */
			24, 2,	/* mux */
			0);

static const char * const apb_uart_parents[] = { "dcxo24M", "ext_32k", "rc_16m", "pll-peri-600m", "audio-cko-div2" };

static SUNXI_CCU_MP_WITH_MUX(apb_uart_clk, "apb-uart",
			apb_uart_parents,
			0x0528,
			0, 5,	/* M */
			8, 2,	/* P */
			24, 3,	/* mux */
			0);

static const char * const de_parents[] = { "pll-peri-300m", "pll-video-1x" };

static SUNXI_CCU_M_WITH_MUX_GATE(de_clk, "de",
			de_parents, 0x0600,
			0, 5,  /* M */
			24, 1,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(de_bus_clk, "de-bus",
			"dcxo24M",
			0x060C, BIT(0), 0);

static const char * const g2d_parents[] = { "pll-peri-300m", "pll-video-1x" };

static SUNXI_CCU_M_WITH_MUX_GATE(g2d_clk, "g2d",
			g2d_parents, 0x0630,
			0, 5,  /* M */
			24, 1,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(g2d_bus_clk, "g2d-bus",
			"dcxo24M",
			0x063C, BIT(0), 0);

static const char * const ce_parents[] = { "dcxo24M", "pll-peri-400m", "pll-peri-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(ce_clk, "ce",
			ce_parents, 0x0680,
			0, 4,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(ce_sys_bus_clk, "ce-sys-bus",
			"dcxo24M",
			0x068C, BIT(1), 0);

static SUNXI_CCU_GATE(ce_bus_clk, "ce-bus",
			"dcxo24M",
			0x068C, BIT(0), 0);

static const char * const ve_parents[] = { "pll-peri-300m", "pll-peri-400m", "pll-peri-480m", "pll-peri-600m",
	"pll-video-4x", "pll-csi-4x", "pll-audio-div3" };

static SUNXI_CCU_M_WITH_MUX_GATE(ve_clk, "ve",
			ve_parents, 0x0690,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(ve_bus_clk, "ve-bus",
			"dcxo24M",
			0x069C, BIT(0), 0);

static const char * const npu_parents[] = { "pll-peri-800m", "pll-peri-600m", "pll-npu-4x" };

static SUNXI_CCU_M_WITH_MUX_GATE(npu_clk, "npu",
			npu_parents, 0x06E0,
			0, 5,  /* M */
			24, 2,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(npu_bus_clk, "npu-bus",
			"dcxo24M",
			0x06EC, BIT(0), 0);

static SUNXI_CCU_GATE(ndma_bus_clk, "ndma-bus",
			"dcxo24M",
			0x070C, BIT(1), 0);

static SUNXI_CCU_GATE(sgdma_bus_clk, "sgdma-bus",
			"dcxo24M",
			0x070C, BIT(0), 0);

static SUNXI_CCU_GATE(msgbox1_bus_clk, "msgbox1-bus",
			"dcxo24M",
			0x071C, BIT(1), 0);

static SUNXI_CCU_GATE(msgbox0_bus_clk, "msgbox0-bus",
			"dcxo24M",
			0x071C, BIT(0), 0);

static SUNXI_CCU_GATE(spinlock_bus_clk, "spinlock-bus",
			"dcxo24M",
			0x072C, BIT(0), 0);

static SUNXI_CCU_GATE(hstimer_bus_clk, "hstimer-bus",
			"ahb",
			0x073C, BIT(0), 0);

static SUNXI_CCU_GATE(avs_bus_clk, "avs-bus",
			"dcxo24M",
			0x0740, BIT(31), 0);

static SUNXI_CCU_GATE(timer_apb_bus_clk, "timer-apb-bus",
			"dcxo24M",
			0x0744, BIT(31), 0);

static SUNXI_CCU_GATE(dbgsys_bus_clk, "dbgsys-bus",
			"dcxo24M",
			0x078C, BIT(0), 0);

static SUNXI_CCU_GATE(pwm_bus_clk, "pwm-bus",
			"dcxo24M",
			0x07AC, BIT(0), 0);

static const char * const dram_parents[] = { "dcxo24M", "pll-ddr", "pll-peri-2x", "pll-peri-800m" };

static SUNXI_CCU_MP_WITH_MUX_GATE_KEY(dram_clk, "dram",
			dram_parents, 0x0800,
			0, 5,  /* M */
			8, 2,  /* N */
			24, 3,  /* mux */
			UPD_KEY_VALUE,
			BIT(31), 0);

static SUNXI_CCU_GATE(npu_mbus_sw_cfg_bus_clk, "npu-mbus-sw-cfg-bus",
			"dcxo24M",
			0x0804, BIT(21), 0);

static SUNXI_CCU_GATE(vid_in_mbus_sw_cfg_bus_clk, "vid-in-mbus-sw-cfg-bus",
			"dcxo24M",
			0x0804, BIT(20), 0);

static SUNXI_CCU_GATE(vid_out_mbus_sw_cfg_bus_clk, "vid-out-mbus-sw-cfg-bus",
			"dcxo24M",
			0x0804, BIT(19), 0);

static SUNXI_CCU_GATE(ce_mbus_sw_cfg_bus_clk, "ce-mbus-sw-cfg-bus",
			"dcxo24M",
			0x0804, BIT(18), 0);

static SUNXI_CCU_GATE(ve_mbus_sw_cfg_bus_clk, "ve-mbus-sw-cfg-bus",
			"dcxo24M",
			0x0804, BIT(17), 0);

static SUNXI_CCU_GATE(dma_mbus_sw_cfg_bus_clk, "dma-mbus-sw-cfg-bus",
			"dcxo24M",
			0x0804, BIT(16), 0);

static SUNXI_CCU_GATE(g2d_m_bus_clk, "g2d-m-bus",
			"dcxo24M",
			0x0804, BIT(10), 0);

static SUNXI_CCU_GATE(isp_m_bus_clk, "isp-m-bus",
			"dcxo24M",
			0x0804, BIT(9), 0);

static SUNXI_CCU_GATE(csi_m_bus_clk, "csi-m-bus",
			"dcxo24M",
			0x0804, BIT(8), 0);

static SUNXI_CCU_GATE(ce_m_bus_clk, "ce-m-bus",
			"dcxo24M",
			0x0804, BIT(2), 0);

static SUNXI_CCU_GATE(ve_m_bus_clk, "ve-m-bus",
			"dcxo24M",
			0x0804, BIT(1), 0);

static SUNXI_CCU_GATE(dma_m_bus_clk, "dma-m-bus",
			"dcxo24M",
			0x0804, BIT(0), 0);

static SUNXI_CCU_GATE(dram_bus_clk, "dram-bus",
			"dcxo24M",
			0x080C, BIT(0), 0);

static const char * const smhc0_parents[] = { "dcxo24M", "pll-peri-400m", "pll-peri-300m", "pll-video-4x", "pll-ddr" };

static SUNXI_CCU_MP_WITH_MUX_GATE(smhc0_clk, "smhc0",
			smhc0_parents, 0x0830,
			0, 4,  /* M */
			8, 2,  /* P */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT);

static const char * const smhc1_parents[] = { "dcxo24M", "pll-peri-400m", "pll-peri-300m", "pll-video-4x", "pll-ddr" };

static SUNXI_CCU_MP_WITH_MUX_GATE(smhc1_clk, "smhc1",
			smhc1_parents, 0x0834,
			0, 4,  /* M */
			8, 2,  /* P */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT);

static const char * const smhc2_parents[] = { "dcxo24M", "pll-peri-600m", "pll-peri-800m", "pll-video-4x", "pll-ddr" };

static SUNXI_CCU_MP_WITH_MUX_GATE(smhc2_clk, "smhc2",
			smhc2_parents, 0x0838,
			0, 4,  /* M */
			8, 2,  /* P */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(smhc2_bus_clk, "smhc2-bus",
			"dcxo24M",
			0x084C, BIT(2), 0);

static SUNXI_CCU_GATE(smhc1_bus_clk, "smhc1-bus",
			"dcxo24M",
			0x084C, BIT(1), 0);

static SUNXI_CCU_GATE(smhc0_bus_clk, "smhc0-bus",
			"dcxo24M",
			0x084C, BIT(0), 0);

static const char * const psram_opi_clk2x_parents[] = { "dcxo24M", "pll-peri-480m", "pll-peri-400m", "pll-peri-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(lpsramctrl_opi_clk2x_clk, "lpsramctrl-opi-clk2x",
			psram_opi_clk2x_parents, 0x0850,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static CLK_FIXED_FACTOR(lpsramctrl_opi_clk, "lpsramctrl-opi",
			"lpsramctrl-opi-clk2x", 2, 1, 0);

static SUNXI_CCU_GATE(psram_ctrl_bus_clk, "psram-ctrl-bus",
			"dcxo24M",
			0x085C, BIT(0), 0);

static SUNXI_CCU_GATE(uart3_bus_clk, "uart3-bus",
			"apb-uart",
			0x090C, BIT(3), 0);

static SUNXI_CCU_GATE(uart2_bus_clk, "uart2-bus",
			"apb-uart",
			0x090C, BIT(2), 0);

static SUNXI_CCU_GATE(uart1_bus_clk, "uart1-bus",
			"apb-uart",
			0x090C, BIT(1), 0);

static SUNXI_CCU_GATE(uart0_bus_clk, "uart0-bus",
			"apb-uart",
			0x090C, BIT(0), 0);

static SUNXI_CCU_GATE(twi3_bus_clk, "twi3-bus",
			"apb1",
			0x091C, BIT(3), 0);

static SUNXI_CCU_GATE(twi2_bus_clk, "twi2-bus",
			"apb1",
			0x091C, BIT(2), 0);

static SUNXI_CCU_GATE(twi1_bus_clk, "twi1-bus",
			"apb1",
			0x091C, BIT(1), 0);

static SUNXI_CCU_GATE(twi0_bus_clk, "twi0-bus",
			"apb1",
			0x091C, BIT(0), 0);

static const char * const spi0_parents[] = { "dcxo24M", "pll-peri-300m", "pll-peri-200m" };

static SUNXI_CCU_MP_WITH_MUX_GATE(spi0_clk, "spi0",
			spi0_parents, 0x0940,
			0, 4,  /* M */
			8, 2,  /* P */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const spi1_parents[] = { "dcxo24M", "pll-peri-300m", "pll-peri-200m" };

static SUNXI_CCU_MP_WITH_MUX_GATE(spi1_clk, "spi1",
			spi1_parents, 0x0944,
			0, 4,  /* M */
			8, 2,  /* P */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const spi2_parents[] = { "dcxo24M", "pll-peri-300m", "pll-peri-200m" };

static SUNXI_CCU_MP_WITH_MUX_GATE(spi2_clk, "spi2",
			spi2_parents, 0x0948,
			0, 4,  /* M */
			8, 2,  /* P */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const spif_parents[] = { "dcxo24M", "pll-peri-400m", "pll-peri-300m" };

static SUNXI_CCU_MP_WITH_MUX_GATE(spif_clk, "spif",
			spif_parents, 0x0950,
			0, 4,  /* M */
			8, 2,  /* P */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(spif_bus_clk, "spif-bus",
			"dcxo24M",
			0x096C, BIT(4), 0);

static SUNXI_CCU_GATE(spi2_bus_clk, "spi2-bus",
			"dcxo24M",
			0x096C, BIT(2), 0);

static SUNXI_CCU_GATE(spi1_bus_clk, "spi1-bus",
			"dcxo24M",
			0x096C, BIT(1), 0);

static SUNXI_CCU_GATE(spi0_bus_clk, "spi0-bus",
			"dcxo24M",
			0x096C, BIT(0), 0);

static CLK_FIXED_FACTOR(gmac_25m_parent_clk, "gmac-25m-parent",
			"pll-peri-150m", 6, 1, 0);

static SUNXI_CCU_GATE(gmac_25m_clk, "gmac-25m",
			"gmac-25m-parent",
			0x0970, BIT(31) | BIT(30), 0);

static SUNXI_CCU_GATE(gmac_bus_clk, "gmac-bus",
			"dcxo24M",
			0x097C, BIT(0), 0);

static SUNXI_CCU_GATE(gpadc_bus_clk, "gpadc-bus",
			"dcxo24M",
			0x09EC, BIT(0), 0);

static SUNXI_CCU_GATE(ths_bus_clk, "ths-bus",
			"dcxo24M",
			0x09FC, BIT(0), 0);

static const char * const i2s0_parents[] = { "pll-audio-1x", "pll-audio-4x" };

static SUNXI_CCU_M_WITH_MUX_GATE(i2s0_clk, "i2s0",
			i2s0_parents, 0x0A10,
			0, 4,  /* M */
			24, 1,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(i2s0_bus_clk, "i2s0-bus",
			"dcxo24M",
			0x0A2C, BIT(0), 0);

static const char * const audio_codec_dac_parents[] = { "pll-audio-1x", "pll-audio-4x" };

static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_dac_clk, "audio-codec-dac",
			audio_codec_dac_parents, 0x0A50,
			0, 4,  /* M */
			24, 1,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static const char * const audio_codec_adc_parents[] = { "pll-audio-1x", "pll-audio-4x" };

static SUNXI_CCU_M_WITH_MUX_GATE(audio_codec_adc_clk, "audio-codec-adc",
			audio_codec_adc_parents, 0x0A54,
			0, 4,  /* M */
			24, 1,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static SUNXI_CCU_GATE(audio_codec_bus_clk, "audio-codec-bus",
			"dcxo24M",
			0x0A5C, BIT(0), 0);

static SUNXI_CCU_GATE(usb_bus_clk, "usb-bus",
			"dcxo24M",
			0x0A70, BIT(31), 0);

static SUNXI_CCU_GATE(usbotg0_bus_clk, "usbotg0-bus",
			"dcxo24M",
			0x0A8C, BIT(8), 0);

static SUNXI_CCU_GATE(usbehci0_bus_clk, "usbehci0-bus",
			"dcxo24M",
			0x0A8C, BIT(4), 0);

static SUNXI_CCU_GATE(usbohci0_bus_clk, "usbohci0-bus",
			"dcxo24M",
			0x0A8C, BIT(0), 0);

static SUNXI_CCU_GATE(dpss_top_bus_clk, "dpss-top-bus",
			"dcxo24M",
			0x0ABC, BIT(0), 0);

static const char * const tconlcd_parents[] = { "pll-video-4x", "pll-peri-2x", "pll-csi-4x" };

static SUNXI_CCU_MP_WITH_MUX_GATE(tconlcd_clk, "tconlcd",
			tconlcd_parents, 0x0B60,
			0, 4,  /* M */
			8, 2,  /* P */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(tconlcd_bus_clk, "tconlcd-bus",
			"dcxo24M",
			0x0B7C, BIT(0), 0);

static const char * const csi_parents[] = { "pll-peri-300m", "pll-peri-400m", "pll-video-4x", "pll-csi-4x" };

static SUNXI_CCU_M_WITH_MUX_GATE(csi_clk, "csi",
			csi_parents, 0x0C04,
			0, 5,  /* M */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT);

static const char * const csi_master0_parents[] = { "dcxo24M", "pll-csi-4x", "pll-video-4x", "pll-peri-2x" };

static SUNXI_CCU_MP_WITH_MUX_GATE(csi_master0_clk, "csi-master0",
			csi_master0_parents, 0x0C08,
			0, 5,  /* M */
			8, 2,  /* P */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const csi_master1_parents[] = { "dcxo24M", "pll-csi-4x", "pll-video-4x", "pll-peri-2x" };

static SUNXI_CCU_MP_WITH_MUX_GATE(csi_master1_clk, "csi-master1",
			csi_master1_parents, 0x0C0C,
			0, 5,  /* M */
			8, 2,  /* P */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static const char * const csi_master2_parents[] = { "dcxo24M", "pll-csi-4x", "pll-video-4x", "pll-peri-2x" };

static SUNXI_CCU_MP_WITH_MUX_GATE(csi_master2_clk, "csi-master2",
			csi_master2_parents, 0x0C10,
			0, 5,  /* M */
			8, 2,  /* P */
			24, 3,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(csi_bus_clk, "csi-bus",
			"dcxo24M",
			0x0C2C, BIT(0), 0);

static const char * const e907_parents[] = { "dcxo24M", "ext_32k", "rc_16m", "pll-peri-600m", "pll-peri-800m", "pll-cpu" };

static SUNXI_CCU_M_WITH_MUX(e907_clk, "e907", e907_parents,
			0x0D00, 0, 5, 24, 3, 0);

static SUNXI_CCU_M(e907_axi_clk, "e907-axi", "e907",
			0x0D00, 8, 2, 0);

static SUNXI_CCU_GATE(rv_sys_apb_soft_rstn_clk, "rv-sys-apb-soft-rstn",
			"dcxo24M",
			0x0D04, BIT(2), 0);

static SUNXI_CCU_GATE(e907_soft_rstn_clk, "e907-soft-rstn",
			"dcxo24M",
			0x0D04, BIT(1), 0);

static SUNXI_CCU_GATE_WITH_WP_KEY(e907_gate_clk, "e907-gate",
			"dcxo24M",
			0x0D04, 0x0D04, 0x16aa0000, BIT(0), 0);

static SUNXI_CCU_GATE(riscv_cfg_clk, "riscv-cfg",
			"dcxo24M",
			0x0D0C, BIT(0), 0);


static const char * const pll_audio_4x_parents[] = { "pll-audio-div2", "audio-frac-div-4x" };

static SUNXI_CCU_M_WITH_MUX(pll_audio_4x_clk, "pll-audio-4x", pll_audio_4x_parents,
			0x0E00, 5, 5, 28, 1,
			CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT);

static const char * const pll_audio_1x_parents[] = { "pll-audio-div5", "audio-frac-div-1x" };

static SUNXI_CCU_M_WITH_MUX(pll_audio_1x_clk, "pll-audio-1x", pll_audio_1x_parents,
			0x0E00, 0, 5, 24, 1,
			CLK_SET_RATE_PARENT | CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(cpus_hclk_sw_cfg_bus_clk, "cpus-hclk-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(28), 0);

static SUNXI_CCU_GATE(gmac_mbus_ahb_sw_cfg_bus_clk, "gmac-mbus-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(13), 0);

static SUNXI_CCU_GATE(smhc2_mbus_ahb_sw_cfg_bus_clk, "smhc2-mbus-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(12), 0);

static SUNXI_CCU_GATE(smhc1_mbus_ahb_sw_cfg_bus_clk, "smhc1-mbus-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(11), 0);

static SUNXI_CCU_GATE(smhc0_mbus_ahb_sw_cfg_bus_clk, "smhc0-mbus-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(10), 0);

static SUNXI_CCU_GATE(usb_mbus_ahb_sw_cfg_bus_clk, "usb-mbus-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(9), 0);

static SUNXI_CCU_GATE(gmac_ahb_sw_cfg_bus_clk, "gmac-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(8), 0);

static SUNXI_CCU_GATE(smhc2_ahb_sw_cfg_bus_clk, "smhc2-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(7), 0);

static SUNXI_CCU_GATE(smhc1_ahb_sw_cfg_bus_clk, "smhc1-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(6), 0);

static SUNXI_CCU_GATE(smhc0_ahb_sw_cfg_bus_clk, "smhc0-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(5), 0);

static SUNXI_CCU_GATE(usb_ahb_sw_cfg_bus_clk, "usb-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(4), 0);

static SUNXI_CCU_GATE(vid_out_ahb_sw_cfg_bus_clk, "vid-out-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(3), 0);

static SUNXI_CCU_GATE(vid_in_ahb_sw_cfg_bus_clk, "vid-in-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(2), 0);

static SUNXI_CCU_GATE(ve_ahb_sw_cfg_bus_clk, "ve-ahb-sw-cfg-bus",
			"dcxo24M",
			0x0E04, BIT(1), 0);

static SUNXI_CCU_GATE(res_dcap_24m_en_bus_clk, "res-dcap-24m-en-bus",
			"dcxo24M",
			0x0E0C, BIT(3), 0);

static SUNXI_CCU_GATE(gpadc_24m_en_bus_clk, "gpadc-24m-en-bus",
			"dcxo24M",
			0x0E0C, BIT(2), 0);

static SUNXI_CCU_GATE(usb_24m_en_bus_clk, "usb-24m-en-bus",
			"dcxo24M",
			0x0E0C, BIT(0), 0);

static SUNXI_CCU_GATE(pll_output_bypass_bus_clk, "pll-output-bypass-bus",
			"dcxo24M",
			0x0E10, BIT(0), 0);

static CLK_FIXED_FACTOR(dcxo24m_div_32, "dcxo24m-div-32",
		"dcxo24M",
		32, 1, 0);

static CLK_FIXED_FACTOR(dcxo24m_div_16, "dcxo24m-div-16",
		"dcxo24M",
		16, 1, 0);

static CLK_FIXED_FACTOR(dcxo24m_div_8, "dcxo24m-div-8",
		"dcxo24M",
		8, 1, 0);

static CLK_FIXED_FACTOR(dcxo24m_div_4, "dcxo24m-div-4",
		"dcxo24M",
		4, 1, 0);

static CLK_FIXED_FACTOR(dcxo24m_div_2, "dcxo24m-div-2",
		"dcxo24M",
		2, 1, 0);

static const char * const gpadc_24m_sel_parents[] = { "dcxo24m-div-32", "dcxo24m-div-16", "dcxo24m-div-8",
	"dcxo24m-div-4", "dcxo24m-div-2", "dcxo24M" };

static SUNXI_CCU_MUX(gpadc_24m_sel_clk, "gpadc-24m-sel", gpadc_24m_sel_parents,
			0x0F04, 20, 3, 0);

static SUNXI_CCU_GATE(clk25m_bus_clk, "clk25m-bus",
			"dcxo24M",
			0x0F30, BIT(3), 0);

static SUNXI_CCU_GATE(clk16m_bus_clk, "clk16m-bus",
			"dcxo24M",
			0x0F30, BIT(2), 0);

static SUNXI_CCU_GATE(clk12m_bus_clk, "clk12m-bus",
			"dcxo24M",
			0x0F30, BIT(1), 0);

static SUNXI_CCU_GATE(clk24m_bus_clk, "clk24m-bus",
			"dcxo24M",
			0x0F30, BIT(0), 0);
/* ccu_des_end */

/* rst_def_start */
static struct ccu_reset_map sun252iw1_ccu_resets[] = {
	[RST_BUS_PLL_SSC_RSTN]		= { 0x0200, BIT(30) },
	[RST_BUS_CPU_CFG]		= { 0x050c, BIT(16) },
	[RST_MBUS]			= { 0x0540, BIT(30) },
	[RST_BUS_DE]			= { 0x060c, BIT(16) },
	[RST_BUS_G2D]			= { 0x063c, BIT(16) },
	[RST_BUS_CE_SY]			= { 0x068c, BIT(17) },
	[RST_BUS_CE]			= { 0x068c, BIT(16) },
	[RST_BUS_VE]			= { 0x069c, BIT(16) },
	[RST_BUS_NPU]			= { 0x06ec, BIT(16) },
	[RST_BUS_NDMA]			= { 0x070c, BIT(17) },
	[RST_BUS_SGDMA]			= { 0x070c, BIT(16) },
	[RST_BUS_MSGBOX1]		= { 0x071c, BIT(17) },
	[RST_BUS_MSGBOX0]		= { 0x071c, BIT(16) },
	[RST_BUS_SPINLOCK]		= { 0x072c, BIT(16) },
	[RST_BUS_HSTIME]		= { 0x073c, BIT(16) },
	[RST_BUS_TIME]			= { 0x074c, BIT(16) },
	[RST_BUS_DBGSY]			= { 0x078c, BIT(16) },
	[RST_BUS_PWM]			= { 0x07ac, BIT(16) },
	[RST_BUS_DRAM]			= { 0x080c, BIT(16) },
	[RST_BUS_SMHC2]			= { 0x084c, BIT(18) },
	[RST_BUS_SMHC1]			= { 0x084c, BIT(17) },
	[RST_BUS_SMHC0]			= { 0x084c, BIT(16) },
	[RST_BUS_PSRAM_CTRL]		= { 0x085c, BIT(16) },
	[RST_BUS_UART3]			= { 0x090c, BIT(19) },
	[RST_BUS_UART2]			= { 0x090c, BIT(18) },
	[RST_BUS_UART1]			= { 0x090c, BIT(17) },
	[RST_BUS_UART0]			= { 0x090c, BIT(16) },
	[RST_BUS_TWI3]			= { 0x091c, BIT(19) },
	[RST_BUS_TWI2]			= { 0x091c, BIT(18) },
	[RST_BUS_TWI1]			= { 0x091c, BIT(17) },
	[RST_BUS_TWI0]			= { 0x091c, BIT(16) },
	[RST_BUS_SPIF]			= { 0x096c, BIT(20) },
	[RST_BUS_SPI2]			= { 0x096c, BIT(18) },
	[RST_BUS_SPI1]			= { 0x096c, BIT(17) },
	[RST_BUS_SPI0]			= { 0x096c, BIT(16) },
	[RST_BUS_GMAC]			= { 0x097c, BIT(16) },
	[RST_BUS_GPADC]			= { 0x09ec, BIT(16) },
	[RST_BUS_TH]			= { 0x09fc, BIT(16) },
	[RST_BUS_I2S0]			= { 0x0a2c, BIT(16) },
	[RST_BUS_AUDIO_CODEC]		= { 0x0a5c, BIT(16) },
	[RST_USB_PHY0_RSTN]		= { 0x0a70, BIT(30) },
	[RST_USB_OTG0]			= { 0x0a8c, BIT(24) },
	[RST_USB_EHCI0]			= { 0x0a8c, BIT(20) },
	[RST_USB_OHCI0]			= { 0x0a8c, BIT(16) },
	[RST_BUS_DPSS_TOP]		= { 0x0abc, BIT(16) },
	[RST_BUS_TCONLCD]		= { 0x0b7c, BIT(16) },
	[RST_BUS_CSI]			= { 0x0c2c, BIT(16) },
	[RST_BUS_E907_CORE_SOFT_RSTN]	= { 0x0d04, BIT(3), 0x16AA0008 },
	[RST_BUS_RISCV_SYS_APB_SOFT_RSTN]	= { 0x0d04, BIT(2), 0x16AA0008 },
	[RST_BUS_E907_SOFT_RSTN]	= { 0x0d04, BIT(1), 0x16AA0008 },
	[RST_BUS_RISCV_CFG]		= { 0x0d0c, BIT(16) },
};
/* rst_def_end */

/* ccu_def_start */
static struct clk_hw_onecell_data sun252iw1_hw_clks = {
	.hws    = {
		[CLK_PLL_PERI]			= &pll_peri_clk.common.hw,
		[CLK_PLL_PERI_2X]		= &pll_peri_2x_clk.common.hw,
		[CLK_PLL_PERI_800M]		= &pll_peri_800m_clk.common.hw,
		[CLK_PLL_PERI_480M]		= &pll_peri_480m_clk.common.hw,
		[CLK_PLL_PERI_600M]		= &pll_peri_600m_clk.hw,
		[CLK_PLL_PERI_400M]		= &pll_peri_400m_clk.hw,
		[CLK_PLL_PERI_300M]		= &pll_peri_300m_clk.hw,
		[CLK_PLL_PERI_200M]		= &pll_peri_200m_clk.hw,
		[CLK_PLL_PERI_160M]		= &pll_peri_160m_clk.hw,
		[CLK_PLL_PERI_150M]		= &pll_peri_150m_clk.hw,
		[CLK_PLL_DDR]			= &pll_ddr_clk.common.hw,
		[CLK_PLL_VIDEO]			= &pll_video_clk.common.hw,
		[CLK_PLL_VIDEO_4X]		= &pll_video_4x_clk.common.hw,
		[CLK_PLL_VIDEO_2X]		= &pll_video_2x_clk.hw,
		[CLK_PLL_VIDEO_1X]		= &pll_video_1x_clk.hw,
		[CLK_PLL_CSI]			= &pll_csi_clk.common.hw,
		[CLK_PLL_CSI_4X]		= &pll_csi_4x_clk.common.hw,
		[CLK_PLL_CSI_2X]		= &pll_csi_2x_clk.hw,
		[CLK_PLL_CSI_1X]		= &pll_csi_1x_clk.hw,
		[CLK_PLL_AUDIO] 		= &pll_audio_clk.common.hw,
		[CLK_PLL_AUDIO_DIV2] 		= &pll_audio_div2_clk.common.hw,
		[CLK_PLL_AUDIO_DIV3] 		= &pll_audio_div3_clk.common.hw,
		[CLK_PLL_AUDIO_DIV5] 		= &pll_audio_div5_clk.common.hw,
		[CLK_PLL_NPU]			= &pll_npu_clk.common.hw,
		[CLK_PLL_NPU_4X]		= &pll_npu_4x_clk.common.hw,
		[CLK_PLL_NPU_2X]		= &pll_npu_2x_clk.hw,
		[CLK_PLL_NPU_1X]		= &pll_npu_1x_clk.hw,
		[CLK_BUS_IPMC]			= &ipmc_bus_clk.common.hw,
		[CLK_PIC]			= &pic_clk.common.hw,
		[CLK_AHB]			= &ahb_clk.common.hw,
		[CLK_APB0]			= &apb0_clk.common.hw,
		[CLK_APB1]			= &apb1_clk.common.hw,
		[CLK_APB_UART]			= &apb_uart_clk.common.hw,
		[CLK_DE]			= &de_clk.common.hw,
		[CLK_BUS_DE]			= &de_bus_clk.common.hw,
		[CLK_G2D]			= &g2d_clk.common.hw,
		[CLK_BUS_G2D]			= &g2d_bus_clk.common.hw,
		[CLK_CE]			= &ce_clk.common.hw,
		[CLK_BUS_CE_SYS]		= &ce_sys_bus_clk.common.hw,
		[CLK_BUS_CE]			= &ce_bus_clk.common.hw,
		[CLK_VE]			= &ve_clk.common.hw,
		[CLK_BUS_VE]			= &ve_bus_clk.common.hw,
		[CLK_NPU]			= &npu_clk.common.hw,
		[CLK_BUS_NPU]			= &npu_bus_clk.common.hw,
		[CLK_BUS_NDMA]			= &ndma_bus_clk.common.hw,
		[CLK_BUS_SGDMA]			= &sgdma_bus_clk.common.hw,
		[CLK_BUS_MSGBOX1]		= &msgbox1_bus_clk.common.hw,
		[CLK_BUS_MSGBOX0]		= &msgbox0_bus_clk.common.hw,
		[CLK_BUS_SPINLOCK]		= &spinlock_bus_clk.common.hw,
		[CLK_BUS_HSTIMER]		= &hstimer_bus_clk.common.hw,
		[CLK_BUS_AVS]			= &avs_bus_clk.common.hw,
		[CLK_BUS_TIMER_APB]		= &timer_apb_bus_clk.common.hw,
		[CLK_BUS_DBGSYS]		= &dbgsys_bus_clk.common.hw,
		[CLK_BUS_PWM]			= &pwm_bus_clk.common.hw,
		[CLK_DRAM]			= &dram_clk.common.hw,
		[CLK_MBUS_BUS_NPU_SW_CFG]	= &npu_mbus_sw_cfg_bus_clk.common.hw,
		[CLK_MBUS_BUS_VID_IN_SW_CFG]	= &vid_in_mbus_sw_cfg_bus_clk.common.hw,
		[CLK_MBUS_BUS_VID_OUT_SW_CFG]	= &vid_out_mbus_sw_cfg_bus_clk.common.hw,
		[CLK_MBUS_BUS_CE_SW_CFG]	= &ce_mbus_sw_cfg_bus_clk.common.hw,
		[CLK_MBUS_BUS_VE_SW_CFG]	= &ve_mbus_sw_cfg_bus_clk.common.hw,
		[CLK_MBUS_BUS_DMA_SW_CFG]	= &dma_mbus_sw_cfg_bus_clk.common.hw,
		[CLK_BUS_G2D_M]			= &g2d_m_bus_clk.common.hw,
		[CLK_BUS_ISP_M]			= &isp_m_bus_clk.common.hw,
		[CLK_BUS_CSI_M]			= &csi_m_bus_clk.common.hw,
		[CLK_BUS_CE_M]			= &ce_m_bus_clk.common.hw,
		[CLK_BUS_VE_M]			= &ve_m_bus_clk.common.hw,
		[CLK_BUS_DMA_M]			= &dma_m_bus_clk.common.hw,
		[CLK_BUS_DRAM]			= &dram_bus_clk.common.hw,
		[CLK_SMHC0]			= &smhc0_clk.common.hw,
		[CLK_SMHC1]			= &smhc1_clk.common.hw,
		[CLK_SMHC2]			= &smhc2_clk.common.hw,
		[CLK_BUS_SMHC2]			= &smhc2_bus_clk.common.hw,
		[CLK_BUS_SMHC1]			= &smhc1_bus_clk.common.hw,
		[CLK_BUS_SMHC0]			= &smhc0_bus_clk.common.hw,
		[CLK_LPSRAMCTRL_OPI_CLK2X]	= &lpsramctrl_opi_clk2x_clk.common.hw,
		[CLK_LPSRAMCTRL_OPI]		= &lpsramctrl_opi_clk.hw,
		[CLK_BUS_PSRAM_CTRL]		= &psram_ctrl_bus_clk.common.hw,
		[CLK_BUS_UART3]			= &uart3_bus_clk.common.hw,
		[CLK_BUS_UART2]			= &uart2_bus_clk.common.hw,
		[CLK_BUS_UART1]			= &uart1_bus_clk.common.hw,
		[CLK_BUS_UART0]			= &uart0_bus_clk.common.hw,
		[CLK_BUS_TWI3]			= &twi3_bus_clk.common.hw,
		[CLK_BUS_TWI2]			= &twi2_bus_clk.common.hw,
		[CLK_BUS_TWI1]			= &twi1_bus_clk.common.hw,
		[CLK_BUS_TWI0]			= &twi0_bus_clk.common.hw,
		[CLK_SPI0]			= &spi0_clk.common.hw,
		[CLK_SPI1]			= &spi1_clk.common.hw,
		[CLK_SPI2]			= &spi2_clk.common.hw,
		[CLK_SPIF]			= &spif_clk.common.hw,
		[CLK_BUS_SPIF]			= &spif_bus_clk.common.hw,
		[CLK_BUS_SPI2]			= &spi2_bus_clk.common.hw,
		[CLK_BUS_SPI1]			= &spi1_bus_clk.common.hw,
		[CLK_BUS_SPI0]			= &spi0_bus_clk.common.hw,
		[CLK_GMAC_25M_PARENT]		= &gmac_25m_parent_clk.hw,
		[CLK_GMAC_25M]			= &gmac_25m_clk.common.hw,
		[CLK_BUS_GMAC]			= &gmac_bus_clk.common.hw,
		[CLK_BUS_GPADC]			= &gpadc_bus_clk.common.hw,
		[CLK_BUS_THS]			= &ths_bus_clk.common.hw,
		[CLK_I2S0]			= &i2s0_clk.common.hw,
		[CLK_BUS_I2S0]			= &i2s0_bus_clk.common.hw,
		[CLK_AUDIO_CODEC_DAC]		= &audio_codec_dac_clk.common.hw,
		[CLK_AUDIO_CODEC_ADC]		= &audio_codec_adc_clk.common.hw,
		[CLK_BUS_AUDIO_CODEC]		= &audio_codec_bus_clk.common.hw,
		[CLK_BUS_USB]			= &usb_bus_clk.common.hw,
		[CLK_BUS_USBOTG0]		= &usbotg0_bus_clk.common.hw,
		[CLK_BUS_USBEHCI0]		= &usbehci0_bus_clk.common.hw,
		[CLK_BUS_USBOHCI0]		= &usbohci0_bus_clk.common.hw,
		[CLK_BUS_DPSS_TOP]		= &dpss_top_bus_clk.common.hw,
		[CLK_TCONLCD]			= &tconlcd_clk.common.hw,
		[CLK_BUS_TCONLCD]		= &tconlcd_bus_clk.common.hw,
		[CLK_CSI]			= &csi_clk.common.hw,
		[CLK_CSI_MASTER0]		= &csi_master0_clk.common.hw,
		[CLK_CSI_MASTER1]		= &csi_master1_clk.common.hw,
		[CLK_CSI_MASTER2]		= &csi_master2_clk.common.hw,
		[CLK_BUS_CSI]			= &csi_bus_clk.common.hw,
		[CLK_E907]			= &e907_clk.common.hw,
		[CLK_E907_AXI]			= &e907_axi_clk.common.hw,
		[CLK_RV_SYS_APB_SOFT_RSTN]	= &rv_sys_apb_soft_rstn_clk.common.hw,
		[CLK_E907_SOFT_RSTN]		= &e907_soft_rstn_clk.common.hw,
		[CLK_E907_GATE]			= &e907_gate_clk.common.hw,
		[CLK_RISCV_CFG]			= &riscv_cfg_clk.common.hw,
		[CLK_PLL_AUDIO_4X]		= &pll_audio_4x_clk.common.hw,
		[CLK_PLL_AUDIO_1X]		= &pll_audio_1x_clk.common.hw,
		[CLK_BUS_CPUS_HCLK_SW_CFG]	= &cpus_hclk_sw_cfg_bus_clk.common.hw,
		[CLK_MBUS_BUS_GMAC_AHB_SW_CFG]	= &gmac_mbus_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_MBUS_BUS_SMHC2_AHB_SW_CFG]	= &smhc2_mbus_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_MBUS_BUS_SMHC1_AHB_SW_CFG]	= &smhc1_mbus_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_MBUS_BUS_SMHC0_AHB_SW_CFG]	= &smhc0_mbus_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_MBUS_BUS_USB_AHB_SW_CFG]	= &usb_mbus_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_BUS_GMAC_AHB_SW_CFG]	= &gmac_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_BUS_SMHC2_AHB_SW_CFG]	= &smhc2_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_BUS_SMHC1_AHB_SW_CFG]	= &smhc1_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_BUS_SMHC0_AHB_SW_CFG]	= &smhc0_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_BUS_USB_AHB_SW_CFG]	= &usb_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_BUS_VID_OUT_AHB_SW_CFG]	= &vid_out_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_BUS_VID_IN_AHB_SW_CFG]	= &vid_in_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_BUS_VE_AHB_SW_CFG]		= &ve_ahb_sw_cfg_bus_clk.common.hw,
		[CLK_BUS_RES_DCAP_24M_EN]	= &res_dcap_24m_en_bus_clk.common.hw,
		[CLK_BUS_GPADC_24M_EN]		= &gpadc_24m_en_bus_clk.common.hw,
		[CLK_BUS_USB_24M_EN]		= &usb_24m_en_bus_clk.common.hw,
		[CLK_BUS_PLL_OUTPUT_BYPASS]	= &pll_output_bypass_bus_clk.common.hw,
		[CLK_DCXO24M_DIV_32]		= &dcxo24m_div_32.hw,
		[CLK_DCXO24M_DIV_16]		= &dcxo24m_div_16.hw,
		[CLK_DCXO24M_DIV_8]		= &dcxo24m_div_8.hw,
		[CLK_DCXO24M_DIV_4]		= &dcxo24m_div_4.hw,
		[CLK_DCXO24M_DIV_2]		= &dcxo24m_div_2.hw,
		[CLK_GPADC_24M_SEL]		= &gpadc_24m_sel_clk.common.hw,
		[CLK_BUS_CLK25M]		= &clk25m_bus_clk.common.hw,
		[CLK_BUS_CLK16M]		= &clk16m_bus_clk.common.hw,
		[CLK_BUS_CLK12M]		= &clk12m_bus_clk.common.hw,
		[CLK_BUS_CLK24M]		= &clk24m_bus_clk.common.hw,
	},
	.num = CLK_NUMBER,
};
/* ccu_def_end */

static struct ccu_common *sun252iw1_ccu_clks[] = {
	&pll_peri_clk.common,
	&pll_peri_2x_clk.common,
	&pll_peri_800m_clk.common,
	&pll_peri_480m_clk.common,
	&pll_ddr_clk.common,
	&pll_video_clk.common,
	&pll_video_4x_clk.common,
	&pll_csi_clk.common,
	&pll_csi_4x_clk.common,
	&pll_audio_clk.common,
	&pll_audio_div2_clk.common,
	&pll_audio_div3_clk.common,
	&pll_audio_div5_clk.common,
	&pll_npu_clk.common,
	&pll_npu_4x_clk.common,
	&ipmc_bus_clk.common,
	&pic_clk.common,
	&ahb_clk.common,
	&apb0_clk.common,
	&apb1_clk.common,
	&apb_uart_clk.common,
	&de_clk.common,
	&de_bus_clk.common,
	&g2d_clk.common,
	&g2d_bus_clk.common,
	&ce_clk.common,
	&ce_sys_bus_clk.common,
	&ce_bus_clk.common,
	&ve_clk.common,
	&ve_bus_clk.common,
	&npu_clk.common,
	&npu_bus_clk.common,
	&ndma_bus_clk.common,
	&sgdma_bus_clk.common,
	&msgbox1_bus_clk.common,
	&msgbox0_bus_clk.common,
	&spinlock_bus_clk.common,
	&hstimer_bus_clk.common,
	&avs_bus_clk.common,
	&timer_apb_bus_clk.common,
	&dbgsys_bus_clk.common,
	&pwm_bus_clk.common,
	&dram_clk.common,
	&npu_mbus_sw_cfg_bus_clk.common,
	&vid_in_mbus_sw_cfg_bus_clk.common,
	&vid_out_mbus_sw_cfg_bus_clk.common,
	&ce_mbus_sw_cfg_bus_clk.common,
	&ve_mbus_sw_cfg_bus_clk.common,
	&dma_mbus_sw_cfg_bus_clk.common,
	&g2d_m_bus_clk.common,
	&isp_m_bus_clk.common,
	&csi_m_bus_clk.common,
	&ce_m_bus_clk.common,
	&ve_m_bus_clk.common,
	&dma_m_bus_clk.common,
	&dram_bus_clk.common,
	&smhc0_clk.common,
	&smhc1_clk.common,
	&smhc2_clk.common,
	&smhc2_bus_clk.common,
	&smhc1_bus_clk.common,
	&smhc0_bus_clk.common,
	&lpsramctrl_opi_clk2x_clk.common,
	&psram_ctrl_bus_clk.common,
	&uart3_bus_clk.common,
	&uart2_bus_clk.common,
	&uart1_bus_clk.common,
	&uart0_bus_clk.common,
	&twi3_bus_clk.common,
	&twi2_bus_clk.common,
	&twi1_bus_clk.common,
	&twi0_bus_clk.common,
	&spi0_clk.common,
	&spi1_clk.common,
	&spi2_clk.common,
	&spif_clk.common,
	&spif_bus_clk.common,
	&spi2_bus_clk.common,
	&spi1_bus_clk.common,
	&spi0_bus_clk.common,
	&gmac_25m_clk.common,
	&gmac_bus_clk.common,
	&gpadc_bus_clk.common,
	&ths_bus_clk.common,
	&i2s0_clk.common,
	&i2s0_bus_clk.common,
	&audio_codec_dac_clk.common,
	&audio_codec_adc_clk.common,
	&audio_codec_bus_clk.common,
	&usb_bus_clk.common,
	&usbotg0_bus_clk.common,
	&usbehci0_bus_clk.common,
	&usbohci0_bus_clk.common,
	&dpss_top_bus_clk.common,
	&tconlcd_clk.common,
	&tconlcd_bus_clk.common,
	&csi_clk.common,
	&csi_master0_clk.common,
	&csi_master1_clk.common,
	&csi_master2_clk.common,
	&csi_bus_clk.common,
	&e907_clk.common,
	&e907_axi_clk.common,
	&rv_sys_apb_soft_rstn_clk.common,
	&e907_soft_rstn_clk.common,
	&e907_gate_clk.common,
	&riscv_cfg_clk.common,
	&pll_audio_4x_clk.common,
	&pll_audio_1x_clk.common,
	&cpus_hclk_sw_cfg_bus_clk.common,
	&gmac_mbus_ahb_sw_cfg_bus_clk.common,
	&smhc2_mbus_ahb_sw_cfg_bus_clk.common,
	&smhc1_mbus_ahb_sw_cfg_bus_clk.common,
	&smhc0_mbus_ahb_sw_cfg_bus_clk.common,
	&usb_mbus_ahb_sw_cfg_bus_clk.common,
	&gmac_ahb_sw_cfg_bus_clk.common,
	&smhc2_ahb_sw_cfg_bus_clk.common,
	&smhc1_ahb_sw_cfg_bus_clk.common,
	&smhc0_ahb_sw_cfg_bus_clk.common,
	&usb_ahb_sw_cfg_bus_clk.common,
	&vid_out_ahb_sw_cfg_bus_clk.common,
	&vid_in_ahb_sw_cfg_bus_clk.common,
	&ve_ahb_sw_cfg_bus_clk.common,
	&res_dcap_24m_en_bus_clk.common,
	&gpadc_24m_en_bus_clk.common,
	&usb_24m_en_bus_clk.common,
	&pll_output_bypass_bus_clk.common,
	&gpadc_24m_sel_clk.common,
	&clk25m_bus_clk.common,
	&clk16m_bus_clk.common,
	&clk12m_bus_clk.common,
	&clk24m_bus_clk.common,
};

static struct ccu_reg_dump sun252iw1_distbus_restore_clks[] = {
	 {0x0800, UPD_KEY_VALUE},
};

static const struct sunxi_ccu_desc sun252iw1_ccu_desc = {
	.ccu_clks	= sun252iw1_ccu_clks,
	.num_ccu_clks	= ARRAY_SIZE(sun252iw1_ccu_clks),

	.hw_clks	= &sun252iw1_hw_clks,

	.resets		= sun252iw1_ccu_resets,
	.num_resets	= ARRAY_SIZE(sun252iw1_ccu_resets),
};

static const u32 pll_regs[] = {
	SUN252IW1_PLL_DDR_CTRL_REG,
	SUN252IW1_PLL_PERI_CTRL_REG,
	SUN252IW1_PLL_VIDEO_CTRL_REG,
	SUN252IW1_PLL_CSI_CTRL_REG,
	SUN252IW1_PLL_AUDIO_CTRL_REG,
};


static int sun252iw1_ccu_really_probe(struct device_node *node)
{
	void __iomem *reg;
	int ret;

	reg = of_iomap(node, 0);
	if (IS_ERR(reg))
		return PTR_ERR(reg);

	ret = sunxi_parse_sdm_info(node);
	if (ret)
		pr_debug("%s: sdm_info not enabled\n", __func__);

	/*
	 * Enable AHB_MONITOR_EN and SD_MONITOR_EN.
	 * When this feature is enabled, it will automatically monitor the traffic of AHB (Advanced High-performance Bus).
	 * If there is no data, it will automatically turn off the clock of the relevant bus decoder,
	 * which helps reduce power consumption.
	 */
	set_reg(reg + SUN252IW1_AHB_GATE_EN_REG, 0x1, 1, SUN252IW1_AHB_MONITOR_ENABLE);
	set_reg(reg + SUN252IW1_AHB_GATE_EN_REG, 0x1, 1, SUN252IW1_SD_MONITOR_ENABLE);

	/*
	 * 1. enable pll clk gate
	 * 2. enable pll clk auto gate
	 */
	set_reg(reg + SUN252IW1_PLL_PERI0_GATE_EN_REG, 0xFFF0000, 32, 0);
	set_reg(reg + SUN252IW1_PLL_AUDIO_GATE_EN_REG, 0x1F0000, 32, 0);
	set_reg(reg + SUN252IW1_PLL_VIDEO_GATE_EN_REG, 0x70000, 32, 0);
	set_reg(reg + SUN252IW1_PLL_CSI_GATE_EN_REG, 0x70000, 32, 0);
	set_reg(reg + SUN252IW1_PLL_DDR_GATE_EN_REG, 0x10000, 32, 0);
	set_reg(reg + SUN252IW1_PLL_CPU_GATE_EN_REG, 0x10000, 32, 0);
	set_reg(reg + SUN252IW1_PLL_NPU_GATE_EN_REG, 0x70000, 32, 0);

	ret = sunxi_ccu_probe(node, reg, &sun252iw1_ccu_desc);
	if (ret)
		return ret;

	sunxi_ccu_sleep_init(reg, sun252iw1_ccu_clks,
			ARRAY_SIZE(sun252iw1_ccu_clks),
			sun252iw1_distbus_restore_clks,
			ARRAY_SIZE(sun252iw1_distbus_restore_clks));

	return 0;
}

#if IS_ENABLED(CONFIG_AW_KERNEL_ORIGIN)
static void __init of_sun252iw1_ccu_init(struct device_node *node)
{
	sun252iw1_ccu_really_probe(node);
}

CLK_OF_DECLARE(sun252iw1_ccu_init, "allwinner,sun252iw1-ccu", of_sun252iw1_ccu_init);
#else
static int sun252iw1_ccu_probe(struct platform_device *pdev)
{
	struct device_node *node = pdev->dev.of_node;

	return sun252iw1_ccu_really_probe(node);
}

static const struct of_device_id sun252iw1_ccu_ids[] = {
	{ .compatible = "allwinner,sun252iw1-ccu" },
	{ }
};

static struct platform_driver sun252iw1_ccu_driver = {
	.probe	= sun252iw1_ccu_probe,
	.driver	= {
		.name	= "sun252iw1-ccu",
		.of_match_table	= sun252iw1_ccu_ids,
	},
};

static int __init sunxi_ccu_sun252iw1_init(void)
{
	int ret;

	ret = platform_driver_register(&sun252iw1_ccu_driver);
	if (ret)
		pr_err("register ccu sun252iw1 failed\n");

	return ret;
}
core_initcall(sunxi_ccu_sun252iw1_init);

static void __exit sunxi_ccu_sun252iw1_exit(void)
{
	return platform_driver_unregister(&sun252iw1_ccu_driver);
}
module_exit(sunxi_ccu_sun252iw1_exit);
#endif

MODULE_DESCRIPTION("Allwinner sun252iw1 clk driver");
MODULE_AUTHOR("weizhouxiang<weizhouxiang@allwinnertech.com>");
MODULE_LICENSE("GPL v2");
MODULE_VERSION(SUNXI_CCU_VERSION);
