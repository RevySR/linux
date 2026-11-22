// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2020 - 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2025 rengaomin@allwinnertech.com
 */

#include <linux/clk-provider.h>
#include <linux/module.h>
#include <linux/of_address.h>
#include <linux/platform_device.h>

#include "ccu_common.h"
#include "ccu_reset.h"

#include "ccu_div.h"
#include "ccu_gate.h"
#include "ccu_mp.h"
#include "ccu_nm.h"

#include "ccu-sun252iw3-r.h"

#define SUNXI_R_CCU_VERSION	"0.0.4"

/* ccu_des_start */

static const char * const ahbs_parents[] = { "dcxo24M", "rtc32k", "iosc", "pll-peri0-200m", "pll-peri0-300m" };

static SUNXI_CCU_M_WITH_MUX(ahbs_clk, "ahbs", ahbs_parents,
			0x0000, 0, 5, 24, 3, CLK_IGNORE_UNUSED);

static const char * const apbs_parents[] = { "dcxo24M", "rtc32k", "iosc", "pll-peri0-200m" };

static SUNXI_CCU_M_WITH_MUX(apbs0_clk, "apbs0", apbs_parents,
			0x000C, 0, 5, 24, 3, CLK_IGNORE_UNUSED);

static SUNXI_CCU_M_WITH_MUX(apbs1_clk, "apbs1", apbs_parents,
			0x0010, 0, 5, 24, 3, CLK_IGNORE_UNUSED);

static SUNXI_CCU_M_WITH_MUX(apbs2_clk, "apbs2", apbs_parents,
			0x0018, 0, 5, 24, 3, CLK_IGNORE_UNUSED);

static const char * const r_timer_parents[] = { "dcxo24M", "rtc32k", "iosc", "pll-peri0-200m", "iosc-2m" };

static struct ccu_div r_timer0_clk = {
			.enable		= BIT(0),
			.div		= _SUNXI_CCU_DIV_FLAGS(1, 3, CLK_DIVIDER_POWER_OF_TWO),
			.mux		= _SUNXI_CCU_MUX(4, 3),
			.common		= {
				.reg		= 0x0100,
				.hw.init	= CLK_HW_INIT_PARENTS("r-timer0",
						r_timer_parents,
						&ccu_div_ops, CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED),
			},
};

static struct ccu_div r_timer1_clk = {
			.enable		= BIT(0),
			.div		= _SUNXI_CCU_DIV_FLAGS(1, 3, CLK_DIVIDER_POWER_OF_TWO),
			.mux		= _SUNXI_CCU_MUX(4, 3),
			.common		= {
				.reg		= 0x0104,
				.hw.init	= CLK_HW_INIT_PARENTS("r-timer1",
						r_timer_parents,
						&ccu_div_ops, CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED),
			},
};

static struct ccu_div r_timer2_clk = {
			.enable		= BIT(0),
			.div		= _SUNXI_CCU_DIV_FLAGS(1, 3, CLK_DIVIDER_POWER_OF_TWO),
			.mux		= _SUNXI_CCU_MUX(4, 3),
			.common		= {
				.reg		= 0x0108,
				.hw.init	= CLK_HW_INIT_PARENTS("r-timer2",
						r_timer_parents,
						&ccu_div_ops, CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED),
			},
};

static struct ccu_div r_timer3_clk = {
			.enable		= BIT(0),
			.div		= _SUNXI_CCU_DIV_FLAGS(1, 3, CLK_DIVIDER_POWER_OF_TWO),
			.mux		= _SUNXI_CCU_MUX(4, 3),
			.common		= {
				.reg		= 0x010c,
				.hw.init	= CLK_HW_INIT_PARENTS("r-timer3",
						r_timer_parents,
						&ccu_div_ops, CLK_SET_RATE_PARENT | CLK_IGNORE_UNUSED),
			},
};

static SUNXI_CCU_GATE(r_timer_bus_clk, "r-timer-bus",
			"dcxo24M",
			0x011C, BIT(0), 0);

static SUNXI_CCU_GATE(twd_bus_clk, "twd-bus",
			"dcxo24M",
			0x012C, BIT(0), 0);

static const char * const r_pwm_parents[] = { "dcxo24M", "rtc32k", "iosc" };

static SUNXI_CCU_MUX_WITH_GATE(r_pwm_clk, "r-pwm",
			r_pwm_parents, 0x0130,
			24, 2,  /* mux */
			BIT(31), 0);

static SUNXI_CCU_GATE(r_pwm_bus_clk, "r-pwm-bus",
			"dcxo24M",
			0x013C, BIT(0), 0);

static const char * const r_spi_parents[] = { "dcxo24M", "pll-peri0-200m", "pll-peri0-300m" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(r_spi_clk, "r-spi",
			r_spi_parents, 0x0150,
			0, 5,  /* M */
			8, 5,  /* N */
			24, 3,  /* mux */
			BIT(31), 0);

static SUNXI_CCU_GATE(r_spi_bus_clk, "r-spi-bus",
			"dcxo24M",
			0x015C, BIT(0), 0);

static SUNXI_CCU_GATE(ndma_bus_clk, "ndma-bus",
			"dcxo24M",
			0x0178, BIT(0), 0);

static SUNXI_CCU_GATE(r_mbox_bus_clk, "r-mbox-bus",
			"dcxo24M",
			0x017C, BIT(0), 0);

static SUNXI_CCU_GATE(r_uart1_bus_clk, "r-uart1-bus",
			"apbs1",
			0x018C, BIT(1), 0);

static SUNXI_CCU_GATE(r_uart0_bus_clk, "r-uart0-bus",
			"apbs1",
			0x018C, BIT(0), 0);

static SUNXI_CCU_GATE(r_twi2_bus_clk, "r-twi2-bus",
			"apbs1",
			0x019C, BIT(2), 0);

static SUNXI_CCU_GATE(r_twi1_bus_clk, "r-twi1-bus",
			"apbs1",
			0x019C, BIT(1), 0);

static SUNXI_CCU_GATE(r_twi0_bus_clk, "r-twi0-bus",
			"apbs1",
			0x019C, BIT(0), 0);

static SUNXI_CCU_GATE(r_ppu_bus_clk, "r-ppu-bus",
			"dcxo24M",
			0x01AC, BIT(0), 0);

static SUNXI_CCU_GATE(r_tzma_bus_clk, "r-tzma-bus",
			"dcxo24M",
			0x01B0, BIT(0), 0);

static const char * const r_irrx_parents[] = { "rtc32k", "dcxo24M" };

static SUNXI_CCU_M_WITH_MUX_GATE(r_irrx_clk, "r-irrx",
			r_irrx_parents, 0x01C0,
			0, 5,  /* M */
			24, 2,  /* mux */
			BIT(31),	/* gate */
			0);

static SUNXI_CCU_GATE(r_irrx_bus_clk, "r-irrx-bus",
			"dcxo24M",
			0x01CC, BIT(0), 0);

static SUNXI_CCU_GATE(r_i2s0_bus_clk, "r-i2s0-bus",
			"dcxo24M",
			0x01DC, BIT(0), 0);

static SUNXI_CCU_GATE(r_adda_bus_clk, "r-adda-bus",
			"dcxo24M",
			0x01E4, BIT(0), 0);

static SUNXI_CCU_GATE(r_mad_clk, "r-mad",
			"dcxo24M",
			0x01E8, BIT(0), 0);

static SUNXI_CCU_GATE(r_mad_bus_clk, "r-mad-bus",
			"dcxo24M",
			0x01EC, BIT(0), 0);

static SUNXI_CCU_GATE(r_lpsd_bus_clk, "r-lpsd-bus",
			"dcxo24M",
			0x01F0, BIT(0), 0);

static const char * const r_adc_parents[] = { "pll-audio0", "pll-peri0-300m", "dcxo24M", "iosc-2m" };

static SUNXI_CCU_M_WITH_MUX_GATE(r_adc_clk, "r-adc",
			r_adc_parents, 0x01F4,
			0, 5,  /* M */
			24, 2,  /* mux */
			BIT(31),
			0);

static const char * const r_dac_parents[] = { "pll-audio0", "pll-peri0-300m" };

static SUNXI_CCU_M_WITH_MUX_GATE(r_dac_clk, "r-dac",
			r_dac_parents, 0x01F8,
			0, 5,  /* M */
			24, 1,  /* mux */
			BIT(31),
			0);

static SUNXI_CCU_GATE(r_adda_4m_bus_clk, "r-adda-4m-bus",
			"dcxo24M",
			0x01FC, BIT(0), 0);

static const char * const r_i2s_parents[] = { "pll-audio0", "dcxo24M", "pll-peri0-300m", "iosc-2m" };

static SUNXI_CCU_M_WITH_MUX_GATE(r_i2s_clk, "r-i2s",
			r_i2s_parents, 0x0200,
			0, 5,  /* M */
			24, 2,  /* mux */
			BIT(31),
			0);

static const char * const r_lpsd_parents[] = { "dcxo24M", "pll-audio0", "iosc-2m" };

static SUNXI_CCU_MP_WITH_MUX_GATE_NO_INDEX(r_lpsd_clk, "r-lpsd",
			r_lpsd_parents, 0x0204,
			0, 5,  /* M */
			8, 5,  /* M */
			24, 2,  /* mux */
			BIT(31),
			CLK_SET_RATE_NO_REPARENT);

static SUNXI_CCU_GATE(r_rtc_bus_clk, "r-rtc-bus",
			"dcxo24M",
			0x020C, BIT(0), 0);

static const char * const riscv_24m_parents[] = { "dcxo24M", "rtc32k", "iosc" };

static SUNXI_CCU_MUX_WITH_GATE(riscv_24m_clk, "riscv-24m",
			riscv_24m_parents, 0x0210,
			24, 2,  /* mux */
			BIT(31), 0);

static SUNXI_CCU_GATE(riscv_cfg_bus_clk, "riscv-cfg-bus",
			"dcxo24M",
			0x021C, BIT(1), 0);

static SUNXI_CCU_GATE(riscv_bus_clk, "riscv-bus",
			"dcxo24M",
			0x021C, BIT(0), 0);
/* ccu_des_end */

/* rst_def_start */
static struct ccu_reset_map sun252iw3_r_ccu_resets[] = {
		[RST_BUS_R_TIME]		= { 0x011c, BIT(16) },
		[RST_BUS_R_PWM]		= { 0x013c, BIT(16) },
		[RST_BUS_R_SPI]		= { 0x015c, BIT(16) },
		[RST_BUS_NDMA]			= { 0x0178, BIT(16) },
		[RST_BUS_R_MBOX]		= { 0x017c, BIT(16) },
		[RST_BUS_R_UART1]		= { 0x018c, BIT(17) },
		[RST_BUS_R_UART0]		= { 0x018c, BIT(16) },
		[RST_BUS_R_TWI2]		= { 0x019c, BIT(18) },
		[RST_BUS_R_TWI1]		= { 0x019c, BIT(17) },
		[RST_BUS_R_TWI0]		= { 0x019c, BIT(16) },
		[RST_BUS_R_PPU]		= { 0x01ac, BIT(16) },
		[RST_BUS_R_IRRX]		= { 0x01cc, BIT(16) },
		[RST_BUS_R_I2S0]		= { 0x01dc, BIT(16) },
		[RST_BUS_R_ADDA]		= { 0x01e4, BIT(16) },
		[RST_R_MAD]		= { 0x01e8, BIT(16) },
		[RST_BUS_R_MAD]		= { 0x01ec, BIT(16) },
		[RST_BUS_R_LPSD]		= { 0x01f0, BIT(16) },
		[RST_BUS_R_RTC]		= { 0x020c, BIT(16) },
		[RST_BUS_RISCV_CFG]		= { 0x021c, BIT(16) },
};
/* rst_def_end */

/* ccu_def_start */
static struct clk_hw_onecell_data sun252iw3_r_hw_clks = {
		.hws    = {
		[CLK_AHBS]			= &ahbs_clk.common.hw,
		[CLK_APBS0]			= &apbs0_clk.common.hw,
		[CLK_APBS1]			= &apbs1_clk.common.hw,
		[CLK_APBS2]			= &apbs2_clk.common.hw,
		[CLK_R_TIMER0]			= &r_timer0_clk.common.hw,
		[CLK_R_TIMER1]			= &r_timer1_clk.common.hw,
		[CLK_R_TIMER2]			= &r_timer2_clk.common.hw,
		[CLK_R_TIMER3]			= &r_timer3_clk.common.hw,
		[CLK_BUS_R_TIMER]		= &r_timer_bus_clk.common.hw,
		[CLK_BUS_TWD]			= &twd_bus_clk.common.hw,
		[CLK_R_PWM]			= &r_pwm_clk.common.hw,
		[CLK_BUS_R_PWM]			= &r_pwm_bus_clk.common.hw,
		[CLK_R_SPI]			= &r_spi_clk.common.hw,
		[CLK_BUS_R_SPI]			= &r_spi_bus_clk.common.hw,
		[CLK_BUS_NDMA]			= &ndma_bus_clk.common.hw,
		[CLK_BUS_R_MBOX]		= &r_mbox_bus_clk.common.hw,
		[CLK_BUS_R_UART1]		= &r_uart1_bus_clk.common.hw,
		[CLK_BUS_R_UART0]		= &r_uart0_bus_clk.common.hw,
		[CLK_BUS_R_TWI2]		= &r_twi2_bus_clk.common.hw,
		[CLK_BUS_R_TWI1]		= &r_twi1_bus_clk.common.hw,
		[CLK_BUS_R_TWI0]		= &r_twi0_bus_clk.common.hw,
		[CLK_BUS_R_PPU]			= &r_ppu_bus_clk.common.hw,
		[CLK_BUS_R_TZMA]		= &r_tzma_bus_clk.common.hw,
		[CLK_R_IRRX]			= &r_irrx_clk.common.hw,
		[CLK_BUS_R_IRRX]		= &r_irrx_bus_clk.common.hw,
		[CLK_BUS_R_I2S0]		= &r_i2s0_bus_clk.common.hw,
		[CLK_BUS_R_ADDA]		= &r_adda_bus_clk.common.hw,
		[CLK_R_MAD]			= &r_mad_clk.common.hw,
		[CLK_BUS_R_MAD]			= &r_mad_bus_clk.common.hw,
		[CLK_BUS_R_LPSD]		= &r_lpsd_bus_clk.common.hw,
		[CLK_R_ADC]			= &r_adc_clk.common.hw,
		[CLK_R_DAC]			= &r_dac_clk.common.hw,
		[CLK_BUS_R_ADDA_4M]		= &r_adda_4m_bus_clk.common.hw,
		[CLK_R_I2S]			= &r_i2s_clk.common.hw,
		[CLK_R_LPSD]			= &r_lpsd_clk.common.hw,
		[CLK_BUS_R_RTC]			= &r_rtc_bus_clk.common.hw,
		[CLK_RISCV_24M]			= &riscv_24m_clk.common.hw,
		[CLK_BUS_RISCV_CFG]		= &riscv_cfg_bus_clk.common.hw,
		[CLK_BUS_RISCV]			= &riscv_bus_clk.common.hw,
		},
		.num = CLK_R_NUMBER,
};
/* ccu_def_end */

static struct ccu_common *sun252iw3_r_ccu_clks[] = {
	&ahbs_clk.common,
	&apbs0_clk.common,
	&apbs1_clk.common,
	&apbs2_clk.common,
	&r_timer0_clk.common,
	&r_timer1_clk.common,
	&r_timer2_clk.common,
	&r_timer3_clk.common,
	&r_timer_bus_clk.common,
	&twd_bus_clk.common,
	&r_pwm_clk.common,
	&r_pwm_bus_clk.common,
	&r_spi_clk.common,
	&r_spi_bus_clk.common,
	&ndma_bus_clk.common,
	&r_mbox_bus_clk.common,
	&r_uart1_bus_clk.common,
	&r_uart0_bus_clk.common,
	&r_twi2_bus_clk.common,
	&r_twi1_bus_clk.common,
	&r_twi0_bus_clk.common,
	&r_ppu_bus_clk.common,
	&r_tzma_bus_clk.common,
	&r_irrx_clk.common,
	&r_irrx_bus_clk.common,
	&r_i2s0_bus_clk.common,
	&r_adda_bus_clk.common,
	&r_mad_clk.common,
	&r_mad_bus_clk.common,
	&r_lpsd_bus_clk.common,
	&r_adc_clk.common,
	&r_dac_clk.common,
	&r_adda_4m_bus_clk.common,
	&r_i2s_clk.common,
	&r_lpsd_clk.common,
	&r_rtc_bus_clk.common,
	&riscv_24m_clk.common,
	&riscv_cfg_bus_clk.common,
	&riscv_bus_clk.common,
};

static const struct sunxi_ccu_desc sun252iw3_r_ccu_desc = {
	.ccu_clks	= sun252iw3_r_ccu_clks,
	.num_ccu_clks	= ARRAY_SIZE(sun252iw3_r_ccu_clks),

	.hw_clks	= &sun252iw3_r_hw_clks,

	.resets		= sun252iw3_r_ccu_resets,
	.num_resets	= ARRAY_SIZE(sun252iw3_r_ccu_resets),
};

static int sun252iw3_r_ccu_probe(struct platform_device *pdev)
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

	ret = sunxi_ccu_probe(pdev->dev.of_node, reg, &sun252iw3_r_ccu_desc);
	if (ret)
		return ret;

	sunxi_ccu_sleep_init(reg, sun252iw3_r_ccu_clks,
			ARRAY_SIZE(sun252iw3_r_ccu_clks),
			NULL, 0);

	sunxi_info(NULL, "sunxi ccu driver version: %s\n", SUNXI_R_CCU_VERSION);
	return 0;
}

static const struct of_device_id sun252iw3_r_ccu_ids[] = {
	{ .compatible = "allwinner,sun252iw3-r-ccu" },
	{ }
};

static struct platform_driver sun252iw3_r_ccu_driver = {
	.probe	= sun252iw3_r_ccu_probe,
	.driver	= {
		.name	= "sun252iw3-ccu-r",
		.of_match_table	= sun252iw3_r_ccu_ids,
	},
};

static int __init sun252iw3_r_ccu_init(void)
{
	int err;

	err = platform_driver_register(&sun252iw3_r_ccu_driver);
	if (err)
		sunxi_err(NULL, "register ccu sun252iw3 r failed\n");

	return err;
}

core_initcall(sun252iw3_r_ccu_init);

static void __exit sun252iw3_r_ccu_exit(void)
{
	platform_driver_unregister(&sun252iw3_r_ccu_driver);
}
module_exit(sun252iw3_r_ccu_exit);

MODULE_AUTHOR("geyoupeng<geyoupeng@allwinnertech.com>");
MODULE_LICENSE("GPL v2");
MODULE_VERSION(SUNXI_R_CCU_VERSION);
