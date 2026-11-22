/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * Functions and registers to access sunxi_pmc power management chip.
 *
 * Copyright (C) 2013, Carlo Caione <carlo@caione.org>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */

#ifndef __LINUX_MFD_SUNXI_PMC_H
#define __LINUX_MFD_SUNXI_PMC_H

#include <linux/regmap.h>
#include <linux/mfd/core.h>

enum sunxi_pmc_version {
	SUNXI_PMC_V100 = 0,
	SUNXI_PMC_V101,
	SUNXI_PMC_VMAX,
};

struct pmc_reg_offsets {
	/* v100 base */
	u32 pad_ctrl;
	u32 ctrl_en;
	u32 dly_ctrl;
	u32 sw_cfg;
	u32 pwron_int_en;
	u32 status_reg;
	u32 pwr_en_cfg;
	u32 rst_dly_sel;
	u32 byp_st;
	/* v101 Add */
	u32 pmc_ctrl_en_reg2;
};

struct sunxi_pmc_data {
	u32 pmc_version;
	u32 pmc_vbus_status;
	struct pmc_reg_offsets *regs;
	struct regmap_config *pmc_regmap_config;
	struct mfd_cell *cells;
	int nr_cells;
};

struct sunxi_pmc_config {
	/* v100 */
	u32 pmc_irq_boot_en;
	u32 pmc_irq_en;
	u32 pmc_alarm_waleup_en;
	u32 pmc_on2off_extra_en;
	u32 pmc_vbus_wakeup_en;
	u32 pmc_vbus_control_en;
	u32 pmc_boot_seq;
	u32 pmc_hw_clk_gating;

	/* power en pin config */
	u32 pmc_pwr_en0_drv;
	u32 pmc_pwr_en1_drv;
	u32 pmc_pwr_en2_drv;
	u32 pmc_pwr_en0_oe;
	u32 pmc_pwr_en1_oe;
	u32 pmc_pwr_en2_oe;
	u32 pmc_pwr_en0_pull;
	u32 pmc_pwr_en1_pull;
	u32 pmc_pwr_en2_pull;
	u32 pmc_pwron_ie;
	u32 pmc_nmi_ie;
	u32 pmc_resetb_ie;

	/* v101 */
	u32 wup_timer_wake_en;
};

/* Regulators IDs */
enum {
	PMC_DCDC1 = 0,
	PMC_DCDC2,
	PMC_DCDC3,
	PMC_LDOA,
	PMC_ALDO,
	PMC_RTCLDO,
	PMC_LDO33,
	PMC_LDO09,
	PMC_REG_ID_MAX,
};

/* IRQs */
enum pmc_irqs {
	PMC_IRQ_PWRON_INT_NEG = 1,
	PMC_IRQ_PWRON_INT_POS,
	PMC_IRQ_PWRON_INT_SLVL,
	PMC_IRQ_PWRON_INT_LLVL,
	PMC_IRQ_PWRON_INT_SUPER_KEY,
	PMC_IRQ_IRQ_INT_POS,
	PMC_IRQ_IRQ_INT_NEG,
	PMC_IRQ_PWR_VBUS_IN_INT,
	PMC_IRQ_PWR_VBUS_OUT_INT,
};

struct sunxi_pmc_dev {
	struct device *dev;
	int irq;
	struct regmap *regmap;
	struct regmap_irq_chip_data *regmap_irqc;
	const struct regmap_config *regmap_cfg;
	const struct regmap_irq_chip *regmap_irq_chip;
	struct irq_domain *irq_domain;
	struct sunxi_pmc_data *pmc_data;
	u32 pmc_debug_mask;
};

#endif /* __LINUX_MFD_SUNXI_PMC_H */
