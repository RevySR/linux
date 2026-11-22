// SPDX-License-Identifier: (GPL-2.0+ or MIT)
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Copyright (c) 2024 geyoupengs@allwinnertech.com
 */

#include <linux/module.h>
#include <linux/platform_device.h>
#include <linux/of.h>
#include <linux/of_device.h>
#include <linux/pinctrl/pinctrl.h>
#include "pinctrl-sunxi.h"

#define SUNXI_RTC_PINCTRL_VERSION          "0.0.3"

static const struct sunxi_desc_pin sun252iw1_rtc_pins[] = {
	/* Pin banks are: L */
	/* bank L */
	SUNXI_PIN(SUNXI_PINCTRL_PIN(L, 0),
		SUNXI_FUNCTION(0x0, "gpio_in"),       /* gpio_in */
		SUNXI_FUNCTION(0x1, "gpio_out"),      /* gpio_out */
		SUNXI_FUNCTION(0x2, "s_twi1"),	      /* s_twi1_sck */
		SUNXI_FUNCTION_IRQ_BANK(0xe, 0, 0),   /* eint */
		SUNXI_FUNCTION(0xf, "io_disabled")),  /* io_disabled */
	SUNXI_PIN(SUNXI_PINCTRL_PIN(L, 1),
		SUNXI_FUNCTION(0x0, "gpio_in"),       /* gpio_in */
		SUNXI_FUNCTION(0x1, "gpio_out"),      /* gpio_out */
		SUNXI_FUNCTION(0x2, "s_twi1"),        /* s_twi1_sda */
		SUNXI_FUNCTION_IRQ_BANK(0xe, 0, 1),   /* eint */
		SUNXI_FUNCTION(0xf, "io_disabled")),  /* io_disabled */
	SUNXI_PIN(SUNXI_PINCTRL_PIN(L, 2),
		SUNXI_FUNCTION(0x0, "gpio_in"),       /* gpio_in */
		SUNXI_FUNCTION(0x1, "gpio_out"),      /* gpio_out */
		SUNXI_FUNCTION(0x2, "s_csi0"),        /* s_csi0_xvs_fsync */
		SUNXI_FUNCTION_IRQ_BANK(0xe, 0, 2),   /* eint */
		SUNXI_FUNCTION(0xf, "io_disabled")),  /* io_disabled */
	SUNXI_PIN(SUNXI_PINCTRL_PIN(L, 3),
		SUNXI_FUNCTION(0x0, "gpio_in"),       /* gpio_in */
		SUNXI_FUNCTION(0x1, "gpio_out"),      /* gpio_out */
		SUNXI_FUNCTION(0x2, "s_twi2"),        /* s_twi2_sck */
		SUNXI_FUNCTION(0x3, "s_uart0"),       /* s_uart0_tx */
		SUNXI_FUNCTION(0x4, "s_uart2"),       /* s_uart2_cts */
		SUNXI_FUNCTION(0x5, "s_csi0"),        /* s_csi0_xvs_fsync */
		SUNXI_FUNCTION_IRQ_BANK(0xe, 0, 3),   /* eint */
		SUNXI_FUNCTION(0xf, "io_disabled")),  /* io_disabled */
	SUNXI_PIN(SUNXI_PINCTRL_PIN(L, 4),
		SUNXI_FUNCTION(0x0, "gpio_in"),       /* gpio_in */
		SUNXI_FUNCTION(0x1, "gpio_out"),      /* gpio_out */
		SUNXI_FUNCTION(0x2, "s_twi2"),        /* s_twi2_sda */
		SUNXI_FUNCTION(0x3, "s_uart0"),       /* s_uart0_rx */
		SUNXI_FUNCTION(0x4, "s_uart2"),       /* s_uart2_rts */
		SUNXI_FUNCTION(0x5, "s_csi1"),        /* s_csi1_xvs_fsync */
		SUNXI_FUNCTION_IRQ_BANK(0xe, 0, 4),   /* eint */
		SUNXI_FUNCTION(0xf, "io_disabled")),  /* io_disabled */
	SUNXI_PIN(SUNXI_PINCTRL_PIN(L, 5),
		SUNXI_FUNCTION(0x0, "gpio_in"),       /* gpio_in */
		SUNXI_FUNCTION(0x1, "gpio_out"),      /* gpio_out */
		SUNXI_FUNCTION(0x2, "s_twi0"),        /* s_twi0_sck */
		SUNXI_FUNCTION(0x3, "s_uart3"),       /* s_uart3_tx */
		SUNXI_FUNCTION(0x4, "s_uart2"),       /* s_uart2_tx */
		SUNXI_FUNCTION(0x5, "s_csi1"),        /* s_csi1_xvs_fsync */
		SUNXI_FUNCTION_IRQ_BANK(0xe, 0, 5),   /* eint */
		SUNXI_FUNCTION(0xf, "io_disabled")),  /* io_disabled */
	SUNXI_PIN(SUNXI_PINCTRL_PIN(L, 6),
		SUNXI_FUNCTION(0x0, "gpio_in"),       /* gpio_in */
		SUNXI_FUNCTION(0x1, "gpio_out"),      /* gpio_out */
		SUNXI_FUNCTION(0x2, "s_twi0"),        /* s_twi0_sda */
		SUNXI_FUNCTION(0x3, "s_uart3"),       /* s_uart3_rx */
		SUNXI_FUNCTION(0x6, "s_uart2"),       /* s_uart2_rx */
		SUNXI_FUNCTION_IRQ_BANK(0xe, 0, 6),   /* eint */
		SUNXI_FUNCTION(0xf, "io_disabled")),  /* io_disabled */
};

static const unsigned int sun252iw1_rtc_irq_bank_map[] = {
	SUNXI_BANK_OFFSET('L', 'L'),
};

static const unsigned int sun252iw1_rtc_bank_base[] = {
	SUNXI_BANK_OFFSET('L', 'L'),
};

static const struct sunxi_pinctrl_desc sun252iw1_rtc_pinctrl_data = {
	.pins = sun252iw1_rtc_pins,
	.npins = ARRAY_SIZE(sun252iw1_rtc_pins),
	.banks = ARRAY_SIZE(sun252iw1_rtc_bank_base),
	.bank_base = sun252iw1_rtc_bank_base,
	.irq_banks = ARRAY_SIZE(sun252iw1_rtc_irq_bank_map),
	.irq_bank_map = sun252iw1_rtc_irq_bank_map,
	.pin_base = SUNXI_PIN_BASE('L'),
	.auto_power_source_switch = true,
	.hw_type = SUNXI_PCTL_HW_TYPE_8,
};

static int sun252iw1_rtc_pinctrl_probe(struct platform_device *pdev)
{
	sunxi_info(NULL, "sunxi rtc-pinctrl version: %s\n", SUNXI_RTC_PINCTRL_VERSION);

	return sunxi_bsp_pinctrl_init(pdev, &sun252iw1_rtc_pinctrl_data);
}

static struct of_device_id sun252iw1_rtc_pinctrl_match[] = {
	{ .compatible = "allwinner,sun252iw1-rtc-pinctrl", },
	{}
};
MODULE_DEVICE_TABLE(of, sun252iw1_rtc_pinctrl_match);

static struct platform_driver sun252iw1_rtc_pinctrl_driver = {
	.probe	= sun252iw1_rtc_pinctrl_probe,
	.driver	= {
		.name		= "sun252iw1-rtc-pinctrl",
		.of_match_table	= sun252iw1_rtc_pinctrl_match,
	},
};

static int __init sun252iw1_rtc_pio_init(void)
{
	return platform_driver_register(&sun252iw1_rtc_pinctrl_driver);
}
#if IS_ENABLED(CONFIG_AW_FASTBOOT_TURBO)
postcore_initcall(sun252iw1_rtc_pio_init);
#else
fs_initcall(sun252iw1_rtc_pio_init);
#endif

MODULE_DESCRIPTION("Allwinner sun252iw1 R_PIO pinctrl driver");
MODULE_LICENSE("GPL");
MODULE_AUTHOR("<haili@allwinnertech>");
MODULE_VERSION(SUNXI_RTC_PINCTRL_VERSION);
