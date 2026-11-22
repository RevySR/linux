// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2020 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2025 rengaomin@allwinnertech.com
 */

#include <linux/clk-provider.h>
#include <linux/io.h>
#include <linux/module.h>
#include <linux/of_address.h>
#include <linux/platform_device.h>
#include <linux/clk.h>

#include "ccu_common.h"
#include "ccu_reset.h"
#include "ccu_div.h"
#include "ccu_gate.h"
#include "ccu_nm.h"
#include "ccu_nkmp.h"
#include <dt-bindings/clock/sun55iw7-gpupll-ccu.h>
#include <dt-bindings/reset/sun55iw7-gpupll-ccu.h>

#define SUNXI_GPUPLL_CCU_VERSION		"0.0.4"

#define SUN55IW7_PLL_GPU_REG			0x00E0
#define SUN55IW7_PLL_GPU_PAT0_REG		0x00E4
#define SUN55IW7_PLL_GPU_SSC_REG		0x00F4
#define SUN55IW7_PLL_GPU_ECHO_REG		0x00F8
#define SUN55IW7_GPU_AHB_AUTO_GATE_ENABLE	7
#define SUN55IW7_GPU_MBUS_AUTO_GATE_ENABLE	7
#define SUN55IW7_PLL_GPU_GATE_EN_REG		0x1914
#define SUN55IW7_AHB_MASTER_AUTO_GATE_EN_REG	0x05F0
#define SUN55IW7_MBUS_MASTER_AUTO_GATE_EN_REG	0x05F4
#define SUN55IW7_GPU_CLK_REG			0x0B20

static struct ccu_nkmp pll_gpu_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_OFFSET_MIN_MAX(8, 8, 0, 53, 105),
	.p              = _SUNXI_CCU_DIV(0, 4), /* P in gpu_clk reg */
	.p_reg          = SUN55IW7_GPU_CLK_REG,
	.fixed_post_div = 4,
	.max_rate	= 2520000000ULL,
	.common		= {
		.reg		= SUN55IW7_PLL_GPU_REG,
		.ssc_reg	= SUN55IW7_PLL_GPU_SSC_REG,
		.clear		= BIT(26),
		.features	= CCU_FEATURE_CLEAR_MOD | CCU_FEATURE_CLAC_CACHED | CCU_FEATURE_TYPE_NKMP | CCU_FEATURE_FIXED_POSTDIV,
		.hw.init	= CLK_HW_INIT("pll-gpu", "dcxo24M",
				&ccu_nkmp_ops,
				CLK_GET_RATE_NOCACHE | CLK_IS_CRITICAL | CLK_SET_RATE_UNGATE),
	},
};

static struct ccu_nkmp pll_gpu_echo_clk = {
	.output		= BIT(27),
	.lock		= BIT(28),
	.lock_enable	= BIT(29),
	.enable		= BIT(31),
	.n		= _SUNXI_CCU_MULT_OFFSET_MIN_MAX(8, 8, 0, 53, 105),
	.m		= _SUNXI_CCU_DIV(20, 3),
	.max_rate	= 2520000000ULL,
	.common		= {
		.reg		= SUN55IW7_PLL_GPU_ECHO_REG,
		.clear		= BIT(26),
		.features	= CCU_FEATURE_CLEAR_MOD | CCU_FEATURE_CLAC_CACHED | CCU_FEATURE_TYPE_NKMP,
		.hw.init	= CLK_HW_INIT("pll-gpu-echo", "dcxo24M",
				&ccu_nkmp_ops,
				CLK_GET_RATE_NOCACHE | CLK_IS_CRITICAL | CLK_SET_RATE_UNGATE),
	},
};

static const char * const gpu_parents[] = { "pll-gpu", "pll-peri0-800m", "pll-peri0-600m", "pll-peri0-400m", "pll-peri0-300m",
					"pll-peri0-200m" };

static SUNXI_CCU_MUX_WITH_GATE(gpu_clk, "gpu",
				gpu_parents, 0x0B20,
				24, 3,
				BIT(31), CLK_SET_RATE_NO_REPARENT | CLK_SET_RATE_PARENT | CLK_IS_CRITICAL);

static SUNXI_CCU_GATE(gpu_ahb_bus_clk, "gpu-ahb-bus",
			"dcxo24M",
			0x0B24, BIT(0), 0);

static SUNXI_CCU_GATE(gpu_aximon_bus_clk, "gpu-aximon-bus",
			"dcxo24M",
			0x1C00, BIT(0), 0);

static struct ccu_common *sun55iw7_gpupll_clks[] = {
	&pll_gpu_clk.common,
	&pll_gpu_echo_clk.common,
	&gpu_clk.common,
	&gpu_ahb_bus_clk.common,
	&gpu_aximon_bus_clk.common,
};

static struct clk_hw_onecell_data sun55iw7_gpupll_hw_clks = {
	.hws	= {
		[CLK_PLL_GPU]		= &pll_gpu_clk.common.hw,
		[CLK_PLL_GPU_ECHO]	= &pll_gpu_echo_clk.common.hw,
		[CLK_GPU]		= &gpu_clk.common.hw,
		[CLK_BUS_GPU_AHB]	= &gpu_ahb_bus_clk.common.hw,
		[CLK_BUS_GPU_AXIMON]	= &gpu_aximon_bus_clk.common.hw,
	},
	.num = CLK_GPUPLL_MAX_NO,
};

static struct ccu_reset_map sun55iw7_gpupll_resets[] = {
	[RST_BUS_GPU]                   = { 0x0b24, BIT(16) },
	[RST_BUS_GPU_AXIMON]            = { 0x1c00, BIT(16) },
};

static const struct sunxi_ccu_desc gpupll_desc = {
	.ccu_clks	= sun55iw7_gpupll_clks,
	.num_ccu_clks	= ARRAY_SIZE(sun55iw7_gpupll_clks),
	.hw_clks	= &sun55iw7_gpupll_hw_clks,
	.resets		= sun55iw7_gpupll_resets,
	.num_resets	= ARRAY_SIZE(sun55iw7_gpupll_resets),
};

static const u32 sun55iw7_pll_gpu_regs[] = {
	SUN55IW7_PLL_GPU_REG,
};

static const u32 sun55iw7_pll_gpu_pat0_regs[] = {
	SUN55IW7_PLL_GPU_PAT0_REG,
};

static const u32 sun55iw7_pll_gpu_ssc_regs[] = {
	SUN55IW7_PLL_GPU_SSC_REG,
};

#if IS_ENABLED(CONFIG_AW_FPGA_BOARD)
static void ccupll_helper_wait_for_lock(void __iomem *addr, u32 lock)
{
}

static void gpupll_helper_wait_for_clear(void __iomem *addr, u32 clear)
{
}
#else
static void ccupll_helper_wait_for_lock(void __iomem *addr, u32 lock)
{
	u32 reg;

	WARN_ON(readl_relaxed_poll_timeout(addr, reg, reg & lock, 100, 70000));
}

static void gpupll_helper_wait_for_clear(void __iomem *addr, u32 clear)
{
	u32 reg;

	reg = readl(addr);
	writel(reg | clear, addr);

	WARN_ON(readl_relaxed_poll_timeout_atomic(addr, reg, !(reg & clear), 100, 10000));
}
#endif

static int gpupll_notifier_cb(struct notifier_block *nb,
				unsigned long event, void *data)
{
	struct ccu_pll_nb *pll = to_ccu_pll_nb(nb);
	int ret = 0;

	if (event == PRE_RATE_CHANGE) {
		/* Enable ssc function */
		set_reg(pll->common->base + pll->common->ssc_reg, 1, 1, pll->enable);
	} else if (event == POST_RATE_CHANGE) {
		/* Disable ssc function */
		set_reg(pll->common->base + pll->common->ssc_reg, 0, 1, pll->enable);
		ccu_helper_wait_for_clear(pll->common, pll->common->clear);
	}

	return notifier_from_errno(ret);
}

static struct ccu_pll_nb gpupll_nb = {
	.common = &pll_gpu_clk.common,
	.enable = 31, /* switch ssc mode */
	.clk_nb = {
		.notifier_call = gpupll_notifier_cb,
	},
};

static int sun55iw7_gpupll_probe(struct platform_device *pdev)
{
	void __iomem *reg;
	u32 val;
	int i;
	unsigned int step = 0, ssc = 0;
	struct device_node *np = pdev->dev.of_node;

	reg = devm_platform_ioremap_resource(pdev, 0);
	if (IS_ERR(reg))
		return PTR_ERR(reg);

	if (of_property_read_u32(np, "pll_step", &step))
		step = 0x9;

	if (of_property_read_u32(np, "pll_ssc", &ssc))
		ssc = 0x3300;

	/* TODO: assume boot use the gpupll */
	for (i = 0; i < ARRAY_SIZE(sun55iw7_pll_gpu_ssc_regs); i++) {
		/*
		 * 1. Config n,m1,m0,p: default:480M
		 * 2. Enable pll_en pll_ldo_en lock_en pll_output
		 * 3. wait for update and lock
		 */
		val = readl(reg + sun55iw7_pll_gpu_regs[i]);
		val |= BIT(27) | BIT(29) | BIT(31) | (0x3 << 20);
		writel(val, reg + sun55iw7_pll_gpu_regs[i]);

		gpupll_helper_wait_for_clear(reg + sun55iw7_pll_gpu_regs[i], BIT(26));
		ccupll_helper_wait_for_lock(reg + sun55iw7_pll_gpu_regs[i], BIT(28));

		/*
		 * set pat0_ctrl_reg
		 */
		val = readl(reg + sun55iw7_pll_gpu_pat0_regs[i]);
		val |= GENMASK(30, 29);  /* ues Triangular(3bit) */
		writel(val, reg + sun55iw7_pll_gpu_pat0_regs[i]);

		/*
		 * set ssc/step in ssc reg
		 */
		val = readl(reg + sun55iw7_pll_gpu_ssc_regs[i]);
		val &= ~GENMASK(28, 12);
		val &= ~GENMASK(3, 0);
		val |= (ssc << 12 | step << 0);
		writel(val, reg + sun55iw7_pll_gpu_ssc_regs[i]);

		/*
		 * enable ssc mode
		 */
		val = readl(reg + sun55iw7_pll_gpu_ssc_regs[i]);
		val |= BIT(31);
		writel(val, reg + sun55iw7_pll_gpu_ssc_regs[i]);

		gpupll_helper_wait_for_clear(reg + sun55iw7_pll_gpu_regs[i], BIT(26));

		/*
		 * disable ssc mode
		 */
		val = readl(reg + sun55iw7_pll_gpu_ssc_regs[i]);
		val &= ~BIT(31);
		writel(val, reg + sun55iw7_pll_gpu_ssc_regs[i]);

		gpupll_helper_wait_for_clear(reg + sun55iw7_pll_gpu_regs[i], BIT(26));
	}

	/*
	 * 1. enable pll_gpu clk gate
	 * 2. enable pll_gpu clk auto gate
	 */
	set_reg(reg + SUN55IW7_PLL_GPU_GATE_EN_REG, 0x10000, 32, 0);

	/* enable gpu clk auto gate */
	set_reg(reg + SUN55IW7_AHB_MASTER_AUTO_GATE_EN_REG, 0x1, 1, SUN55IW7_GPU_AHB_AUTO_GATE_ENABLE);
	set_reg(reg + SUN55IW7_MBUS_MASTER_AUTO_GATE_EN_REG, 0x1, 1, SUN55IW7_GPU_MBUS_AUTO_GATE_ENABLE);

	sunxi_ccu_probe(pdev->dev.of_node, reg, &gpupll_desc);

	ccu_pll_notifier_register(&gpupll_nb);

	sunxi_info(NULL, "sunxi pll_gpu driver version: %s\n", SUNXI_GPUPLL_CCU_VERSION);

	return 0;
}

static const struct of_device_id sun55iw7_gpupll_ids[] = {
	{ .compatible = "allwinner,sun55iw7-gpupll" },
	{ }
};

static struct platform_driver sun55iw7_gpupll_driver = {
	.probe	= sun55iw7_gpupll_probe,
	.driver	= {
		.name	= "sun55iw7-gpupll",
		.of_match_table	= sun55iw7_gpupll_ids,
	},
};

static int __init sunxi_ccu_gpupll_init(void)
{
	int ret;

	ret = platform_driver_register(&sun55iw7_gpupll_driver);
	if (ret)
		pr_err("register ccu sun55iw7 gpupll failed\n");

	return ret;
}
core_initcall(sunxi_ccu_gpupll_init);

static void __exit sunxi_ccu_gpupll_exit(void)
{
	return platform_driver_unregister(&sun55iw7_gpupll_driver);
}
module_exit(sunxi_ccu_gpupll_exit);

MODULE_DESCRIPTION("Allwinner sun55iw7 gpupll clk driver");
MODULE_LICENSE("GPL v2");
MODULE_VERSION(SUNXI_GPUPLL_CCU_VERSION);
MODULE_AUTHOR("rengaomin<rengaomin@allwinnertech.com>");
