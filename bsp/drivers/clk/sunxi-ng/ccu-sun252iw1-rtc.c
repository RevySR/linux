// SPDX-License-Identifier: GPL-2.0-only
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * sunxi RTC ccu driver
 *
 * Copyright (c) 2020, DaLv <lvda@allwinnertech.com>
 */

#include <linux/clk-provider.h>
#include <linux/io.h>
#include <linux/of_address.h>
#include <linux/platform_device.h>
#include <linux/module.h>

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
#include "ccu_phase.h"

#include "ccu-sun252iw1-rtc.h"

/*
 * iosc clk:
 */
static SUNXI_CCU_GATE(iosc_clk, "iosc", "rc-16m", 0x160, BIT(0), 0);

static SUNXI_CCU_GATE_WITH_KEY(ext32k_gate_clk, "ext32k-gate",
			       "ext-32k", 0x0,
			       KEY_FIELD_MAGIC_NUM_RTC,
			       BIT(4), 0);

static CLK_FIXED_FACTOR(iosc_div32k_clk, "iosc-div32k", "iosc", 500, 1, 0);

/*
 * osc32k clk(losc)
 */
static const char * const osc32k_parents[] = { "iosc-div32k", "ext32k-gate" };
static SUNXI_CCU_MUX_WITH_GATE_KEY(osc32k_clk, "osc32k", osc32k_parents,
				   0x0, 0, 1,
				   KEY_FIELD_MAGIC_NUM_RTC, 0, 0);

static SUNXI_CCU_GATE_WITH_FIXED_RATE(dcxo24M_div32k_clk, "dcxo24M-div32k",
				      "dcxo24M", 0x60,
				      32768, BIT(16));
/*
 * rtc-1k clock
 */
static const char * const rtc32k_clk_parents[] = { "osc32k", "dcxo24M-div32k"};
static SUNXI_CCU_MUX_WITH_GATE_KEY(rtc32k_clk, "rtc32k", rtc32k_clk_parents,
				   0x0, 1, 1,
				   KEY_FIELD_MAGIC_NUM_RTC, 0, 0);
static CLK_FIXED_FACTOR(rtc_1k_clk, "rtc-1k", "rtc32k", 32, 1, 0);

/* rtc-32k-fanout: only for debug */
static const char * const rtc_32k_fanout_clk_parents[] = { "osc32k", "ext32k-gate",
							   "dcxo24M-div32k"};
static SUNXI_CCU_MUX_WITH_GATE(rtc_32k_fanout_clk, "rtc-32k-fanout",
			       rtc_32k_fanout_clk_parents, 0x60, 1,
			       2, BIT(0), 0);

/* TODO: should add the div func */
static SUNXI_CCU_GATE(rtc_spi_clk, "rtc-spi", "r-ahb", 0x310, BIT(31), 0);

static struct ccu_common *sun252iw1_rtc_ccu_clks[] = {
	&iosc_clk.common,
	&ext32k_gate_clk.common,
	&osc32k_clk.common,
	&dcxo24M_div32k_clk.common,
	&rtc32k_clk.common,
	&rtc_32k_fanout_clk.common,
	&rtc_spi_clk.common,
};

static struct clk_hw_onecell_data sun252iw1_rtc_ccu_hw_clks = {
	.hws	= {
		[CLK_IOSC]			= &iosc_clk.common.hw,
		[CLK_EXT32K_GATE]		= &ext32k_gate_clk.common.hw,
		[CLK_IOSC_DIV32K]		= &iosc_div32k_clk.hw,
		[CLK_OSC32K]			= &osc32k_clk.common.hw,
		[CLK_DCXO24M_DIV32K]		= &dcxo24M_div32k_clk.common.hw,
		[CLK_RTC32K]			= &rtc32k_clk.common.hw,
		[CLK_RTC_1K]			= &rtc_1k_clk.hw,
		[CLK_RTC_32K_FANOUT]		= &rtc_32k_fanout_clk.common.hw,
		[CLK_RTC_SPI]			= &rtc_spi_clk.common.hw,
	},
	.num	= CLK_NUMBER,
};

static const struct sunxi_ccu_desc sun252iw1_rtc_ccu_desc = {
	.ccu_clks	= sun252iw1_rtc_ccu_clks,
	.num_ccu_clks	= ARRAY_SIZE(sun252iw1_rtc_ccu_clks),

	.hw_clks	= &sun252iw1_rtc_ccu_hw_clks,
};

static void clock_source_init(struct device_node *node, char __iomem *base)
{
	u32 val = 0;
	u32 ext_losc_sta_shift = 2;
	u32 ext_losc_sta_mask = 0x1;
	u32 read_times = 0;
	u32 normal_times = 0;

	/* use auto switch */
	if (!of_property_read_bool(node, "auto-switch-not-used")) {
		if (of_property_read_bool(node, "use-16m")) {
			dev_warn(NULL, "Please set auto_switch_not_used before setting use_16m\n");
			return;
		}

		/* select the LOSC_SRC(rc16m) as rtc clock source, and use auto switch */
		set_reg_key(base + LOSC_CTRL_REG,
			(KEY_FIELD_MAGIC_NUM_RTC >> 16), 16, 16,
			0x0, 1, 1);

		/* step1 */
		val = readl(base + INTOSC_CLK_AUTO_CALI_REG);
		if ((val & BIT(0)) && (val & BIT(1)))
			set_reg(base + INTOSC_CLK_AUTO_CALI_REG, 0x0, 2, 0);

		/* step2 */
		set_reg(base + LOSC_CTRL_REG, 0x1, 1, 14);
		/* step3 */
		set_reg(base + LOSC_CTRL_REG, 0x1, 1, 4);
		/* step4 */
		set_reg(base + LOSC_CTRL_REG, 0x0, 1, 15);
		/* step5 */
		while ((read_times != 100) && (normal_times != 4)) {
			val = readl(base + LOSC_AUTO_SWT_STA_REG);
			val = ((val >> ext_losc_sta_shift) & ext_losc_sta_mask);
			if (!val)
				normal_times += 1;
			else
				normal_times = 0;
			mdelay(6);
			read_times += 1;

			if (normal_times < 4)
				sunxi_info_once(NULL, "losc not stable, 32K clk will use 16M as parent!\n");
		};
		/* step6 */
		set_reg_key(base + LOSC_CTRL_REG,
			(KEY_FIELD_MAGIC_NUM_RTC >> 16), 16, 16,
			0x1, 1, 0);
	} else {
		/* TODO */
	}

}

static int sun252iw1_rtc_ccu_really_probe(struct device_node *node)
{
	void __iomem *reg;

	/*
	 * Don't use devm_ioremap_resource() here! Or else the RTC driver will
	 * not able to get the same resource later in rtc-sunxi.c.
	 */
	reg = of_iomap(node, 0);
	if (IS_ERR(reg))
		return PTR_ERR(reg);

	clock_source_init(node, reg);

	return sunxi_ccu_probe(node, reg, &sun252iw1_rtc_ccu_desc);
}

#if IS_ENABLED(CONFIG_AW_KERNEL_ORIGIN)
static void __init of_sun252iw1_rtc_ccu_init(struct device_node *node)
{
	sun252iw1_rtc_ccu_really_probe(node);
}

CLK_OF_DECLARE(sun252iw1_rtc_ccu_init, "allwinner,sun252iw1-rtc-ccu", of_sun252iw1_rtc_ccu_init);

#else
static int sun252iw1_rtc_ccu_probe(struct platform_device *pdev)
{
	struct device_node *node = pdev->dev.of_node;

	return sun252iw1_rtc_ccu_really_probe(node);
}

static const struct of_device_id sun252iw1_rtc_ccu_ids[] = {
	{ .compatible = "allwinner,sun252iw1-rtc-ccu" },
	{ }
};

static struct platform_driver sun252iw1_rtc_ccu_driver = {
	.probe	= sun252iw1_rtc_ccu_probe,
	.driver	= {
		.name	= "sun252iw1-rtc-ccu",
		.of_match_table	= sun252iw1_rtc_ccu_ids,
	},
};

static int __init sun252iw1_rtc_ccu_init(void)
{
	int err;

	err = platform_driver_register(&sun252iw1_rtc_ccu_driver);
	if (err)
		pr_err("Fail to register sunxi_rtc_ccu as platform device\n");

	return err;
}
core_initcall(sun252iw1_rtc_ccu_init);

static void __exit sun252iw1_rtc_ccu_exit(void)
{
	platform_driver_unregister(&sun252iw1_rtc_ccu_driver);
}
module_exit(sun252iw1_rtc_ccu_exit);
#endif

MODULE_DESCRIPTION("sunxi RTC CCU driver");
MODULE_AUTHOR("Da Lv <lvda@allwinnertech.com>");
MODULE_LICENSE("GPL v2");
MODULE_VERSION("1.1.7");
