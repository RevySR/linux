/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * PMC driver for the X-Powers' Power Management ICs
 *
 * SUNXI_PMC typically comprises an adaptive USB-Compatible PWM charger, BUCK DC-DC
 * converters, LDOs, multiple 12-bit ADCs of voltage, current and temperature
 * as well as configurable GPIOs.
 *
 * Author: zhangyuanjing <zhangyuanjing@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */
/* #define DEBUG */

#define SUNXI_MODNAME "pmc"
#include <sunxi-log.h>
#include <linux/err.h>
#include <linux/delay.h>
#include <linux/interrupt.h>
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/pm_runtime.h>
#include <linux/regmap.h>
#include <linux/regulator/consumer.h>
#include <linux/mfd/core.h>
#include <linux/of_device.h>
#include <linux/acpi.h>
#include <linux/irq.h>
#include <linux/irqdomain.h>
#include <linux/irqchip/chained_irq.h>
#include <linux/acpi.h>
#include <linux/of.h>
#include <linux/slab.h>
#include <linux/platform_device.h>
#include <linux/of_irq.h>

#include "sunxi-pmc.h"
#include "sunxi-power-core.h"

#define SUNXI_PMC_MODULE_VERSION "1.0.3"

static struct sunxi_pmc_dev *sunxi_pmc_device;
static u32 pmc_reg_addr;

static const char *const pmc_model_names[] = {
	"PMC",
};

/* IRQ definitions for irqchip implementation */
#define PMC_NUM_IRQS 9
/* avoid err: kernel hwirq is 0 */
#define PMC_HW_IRQS (PMC_NUM_IRQS + 1)

struct pmc_irq_chip_data {
	struct irq_domain *domain;
	struct regmap *regmap;
	struct sunxi_pmc_dev *pmc;
	int irq;
	unsigned int irq_mask;
	unsigned int irq_stat;
	unsigned int irq_en;
};

static const unsigned int pmc_irq_offsets[PMC_NUM_IRQS] = {
	[PMC_IRQ_PWRON_INT_NEG - 1] = 0,  [PMC_IRQ_PWRON_INT_POS - 1] = 1,	 [PMC_IRQ_PWRON_INT_SLVL - 1] = 2,
	[PMC_IRQ_PWRON_INT_LLVL - 1] = 3, [PMC_IRQ_PWRON_INT_SUPER_KEY - 1] = 4, [PMC_IRQ_IRQ_INT_POS - 1] = 5,
	[PMC_IRQ_IRQ_INT_NEG - 1] = 6,	  [PMC_IRQ_PWR_VBUS_IN_INT - 1] = 7,	 [PMC_IRQ_PWR_VBUS_OUT_INT - 1] = 8,
};

static struct resource pmc_pek_resources[] = {
	DEFINE_RES_IRQ_NAMED(PMC_IRQ_PWRON_INT_NEG, "PEK_DBF"),
	DEFINE_RES_IRQ_NAMED(PMC_IRQ_PWRON_INT_POS, "PEK_DBR"),
};

static struct resource pmc_power_supply_resources[] = {
	DEFINE_RES_IRQ_NAMED(PMC_IRQ_PWR_VBUS_IN_INT, "usb in"),
	DEFINE_RES_IRQ_NAMED(PMC_IRQ_PWR_VBUS_OUT_INT, "usb out"),
};

#define PMC_OF_PROP_READ(name, def_value)                                                                        \
	do {                                                                                                     \
		if (of_property_read_u32(node, #name, &config->name)) {                                          \
			config->name = def_value;                                                                \
			sunxi_warn(sunxi_pmc_device ? sunxi_pmc_device->dev : NULL,                              \
				   "PMC: config %s not found, set to default val = %d\n", #name, config->name);  \
		} else {                                                                                         \
			sunxi_info(sunxi_pmc_device ? sunxi_pmc_device->dev : NULL, "PMC: config %s val = %d\n", \
				   #name, config->name);                                                         \
		}                                                                                                \
	} while (0)

/* PMC CTRL REG */
static void sunxi_pmc_ctrl_reg_set(u32 bit, u32 data)
{
	struct regmap *regmap = sunxi_pmc_device->regmap;
	struct pmc_reg_offsets *regs = sunxi_pmc_device->pmc_data->regs;
	u32 val;

	if (data) {
		regmap_read(regmap, regs->ctrl_en, &val);
		val |= (0x16AA << 16);
		val |= (1 << bit);
		regmap_write(regmap, regs->ctrl_en, val);
	} else {
		regmap_read(regmap, regs->ctrl_en, &val);
		val |= (0x16AA << 16);
		val &= ~(1 << bit);
		regmap_write(regmap, regs->ctrl_en, val);
	}
}

static void sunxi_pmc_cw_cfg_reg_set(struct sunxi_pmc_config *config)
{
	struct regmap *regmap = sunxi_pmc_device->regmap;
	struct pmc_reg_offsets *regs = sunxi_pmc_device->pmc_data->regs;
	u32 val;

	if (config->pmc_boot_seq < 6) {
		/* set boot seq */
		regmap_read(regmap, regs->sw_cfg, &val);
		val &= ~((0x7 << 9) | (0xffff << 16));
		val |= ((config->pmc_boot_seq) << 9);
		regmap_write(regmap, regs->sw_cfg, val | 0x16AA << 16);
		val &= ~(0xffff << 16);
		val |= (0xAA16 << 16);
		regmap_write(regmap, regs->sw_cfg, val);
	}

	if (config->pmc_hw_clk_gating) {
		/* set boot seq */
		regmap_read(regmap, regs->sw_cfg, &val);
		val &= ~((0x1 << 15) | (0xffff << 16));
		regmap_write(regmap, regs->sw_cfg, val | 0x16AA << 16);
		val &= ~(0xffff << 16);
		val |= (0xAA16 << 16);
		regmap_write(regmap, regs->sw_cfg, val);
	}
}

static void sunxi_pmc_ctrl_en_reg2(struct sunxi_pmc_config *config)
{
	struct regmap *regmap = sunxi_pmc_device->regmap;
	struct pmc_reg_offsets *regs = sunxi_pmc_device->pmc_data->regs;
	u32 val;

	if (config->wup_timer_wake_en) {
		/* set boot seq */
		regmap_read(regmap, regs->pmc_ctrl_en_reg2, &val);
		val |= BIT(0);
		regmap_write(regmap, regs->pmc_ctrl_en_reg2, val | 0x16AA << 16);
	}
}

/* IRQ chip implementation */
static void pmc_irq_mask(struct irq_data *data)
{
	struct pmc_irq_chip_data *irq_data = irq_data_get_irq_chip_data(data);
	u32 hwirq = irqd_to_hwirq(data) - 1;
	u32 mask = BIT(hwirq);
	u32 val;
	struct sunxi_pmc_dev *sunxi_pmc = irq_data->pmc;
	u32 reg;

	if (!sunxi_pmc || !sunxi_pmc->pmc_data || !sunxi_pmc->pmc_data->regs) {
		sunxi_err(sunxi_pmc->dev, "PMC: Invalid data pointers in irq_mask\n");
		return;
	}

	reg = sunxi_pmc->pmc_data->regs->pwron_int_en;

	regmap_read(irq_data->regmap, reg, &val);

	val &= ~mask; /* Mask is in low 16 bits */
	regmap_write(irq_data->regmap, reg, val);

	regmap_read(irq_data->regmap, reg, &val);

	irq_data->irq_en = val;
}

static void pmc_irq_unmask(struct irq_data *data)
{
	struct pmc_irq_chip_data *irq_data = irq_data_get_irq_chip_data(data);
	u32 hwirq = irqd_to_hwirq(data) - 1;
	u32 mask = BIT(hwirq);
	u32 val;
	struct sunxi_pmc_dev *sunxi_pmc = irq_data->pmc;
	u32 reg;

	if (!sunxi_pmc || !sunxi_pmc->pmc_data || !sunxi_pmc->pmc_data->regs) {
		sunxi_err(sunxi_pmc->dev, "PMC: Invalid data pointers in irq_unmask\n");
		return;
	}

	reg = sunxi_pmc->pmc_data->regs->pwron_int_en;

	regmap_read(irq_data->regmap, reg, &val);

	val |= mask; /* Mask is in low 16 bits */
	regmap_write(irq_data->regmap, reg, val);

	regmap_read(irq_data->regmap, reg, &val);

	irq_data->irq_en = val;
}

static void pmc_irq_ack(struct irq_data *data)
{
	struct pmc_irq_chip_data *irq_data = irq_data_get_irq_chip_data(data);
	u32 hwirq = irqd_to_hwirq(data) - 1;
	u32 mask = BIT(hwirq);
	u32 val;
	struct sunxi_pmc_dev *sunxi_pmc = irq_data->pmc;
	u32 reg;

	if (!sunxi_pmc || !sunxi_pmc->pmc_data || !sunxi_pmc->pmc_data->regs) {
		sunxi_err(sunxi_pmc->dev, "PMC: Invalid data pointers in irq_ack\n");
		return;
	}

	reg = sunxi_pmc->pmc_data->regs->pwron_int_en;

	regmap_read(irq_data->regmap, reg, &val);
	val |= (mask << 16); /* For ack, we need to write to the status bits (high 16 bits) */
	regmap_write(irq_data->regmap, reg, val);
}

static struct irq_chip pmc_irq_chip = {
	.name = "Sunxi PMC",
	.irq_mask = pmc_irq_mask,
	.irq_unmask = pmc_irq_unmask,
	.irq_ack = pmc_irq_ack,
};

static int pmc_irq_domain_map(struct irq_domain *d, u32 irq, irq_hw_number_t hw)
{
	struct pmc_irq_chip_data *irq_data = d->host_data;

	irq_set_chip_data(irq, irq_data);
	irq_set_chip_and_handler(irq, &pmc_irq_chip, handle_edge_irq);
	irq_set_noprobe(irq);

	return 0;
}

static const struct irq_domain_ops pmc_irq_domain_ops = {
	.map = pmc_irq_domain_map,
	.xlate = irq_domain_xlate_twocell,
};

static void pmc_irq_handler(struct irq_desc *desc)
{
	struct pmc_irq_chip_data *irq_data = irq_desc_get_handler_data(desc);
	struct irq_chip *chip = irq_desc_get_chip(desc);
	u32 stat, pending, i;
	struct sunxi_pmc_dev *sunxi_pmc;
	u32 reg;

	if (!irq_data || !chip) {
		sunxi_pmc = irq_data ? irq_data->pmc : NULL;
		sunxi_err(sunxi_pmc ? sunxi_pmc->dev : NULL, "PMC: Invalid irq_data or chip in handler\n");
		return;
	}

	sunxi_pmc = irq_data->pmc;
	if (!sunxi_pmc || !sunxi_pmc->pmc_data || !sunxi_pmc->pmc_data->regs) {
		sunxi_err(sunxi_pmc ? sunxi_pmc->dev : NULL, "PMC: Invalid pmc data pointers in irq_handler\n");
		return;
	}

	reg = sunxi_pmc->pmc_data->regs->pwron_int_en;

	chained_irq_enter(chip, desc);

	regmap_read(irq_data->regmap, reg, &stat);
	/* Extract high 16 bits for interrupt status */
	pending = (stat >> 16) & 0x1FF; /* 9 bits for 9 interrupts */

	if (pending) {
		/* Clear all pending interrupts first to prevent re-entry */
		regmap_write(irq_data->regmap, reg, stat | pending << 16);

		sunxi_debug(sunxi_pmc->dev, "pmc_irq_handler pending = 0x%08x, stat = 0x%08x\n", pending, stat);
		for_each_set_bit(i, (unsigned long *)&pending, PMC_NUM_IRQS) {
			int virq = irq_find_mapping(irq_data->domain, i + 1); /* hwirq starts from 1 */
			sunxi_debug(sunxi_pmc->dev, "pmc_irq_handler virq = 0x%08x, i = 0x%08x, hwirq = %d\n", virq, i, i + 1);
			if (virq)
				generic_handle_irq(virq);
		}
	}

	chained_irq_exit(chip, desc);
}

static int pmc_irq_chip_init(struct sunxi_pmc_dev *sunxi_pmc)
{
	struct pmc_irq_chip_data *irq_data;
	u32 val;
	u32 reg;
	int ret;

	if (!sunxi_pmc || !sunxi_pmc->pmc_data || !sunxi_pmc->pmc_data->regs || !sunxi_pmc->regmap) {
		return -EINVAL;
	}

	reg = sunxi_pmc->pmc_data->regs->pwron_int_en;

	irq_data = devm_kzalloc(sunxi_pmc->dev, sizeof(*irq_data), GFP_KERNEL);
	if (!irq_data)
		return -ENOMEM;

	irq_data->regmap = sunxi_pmc->regmap;
	irq_data->pmc = sunxi_pmc;
	irq_data->irq = sunxi_pmc->irq;

	/* Clear all pending interrupts - write to high 16 bits */
	ret = regmap_write(irq_data->regmap, reg, 0x1FF0000);
	if (ret < 0) {
		sunxi_err(sunxi_pmc->dev, "Failed to clear interrupts: %d\n", ret);
		return ret;
	}

	/* Enable all interrupts by default - low 16 bits */
	ret = regmap_write(irq_data->regmap, reg, 0x1FF);
	if (ret < 0) {
		sunxi_err(sunxi_pmc->dev, "Failed to enable interrupts: %d\n", ret);
		return ret;
	}

	ret = regmap_read(irq_data->regmap, reg, &val);
	if (ret < 0) {
		sunxi_err(sunxi_pmc->dev, "Failed to read interrupt status: %d\n", ret);
		return ret;
	}
	irq_data->irq_en = val;

	irq_data->domain = irq_domain_add_linear(sunxi_pmc->dev->of_node, PMC_HW_IRQS, &pmc_irq_domain_ops, irq_data);
	if (!irq_data->domain)
		return -ENODEV;

	irq_set_chained_handler_and_data(sunxi_pmc->irq, pmc_irq_handler, irq_data);
	sunxi_pmc->irq_domain = irq_data->domain;

	return 0;
}

static void sunxi_pmc_power_off(void)
{
	/* Give capacitors etc. time to drain to avoid kernel panic msg. */
	msleep(500);
}

int sunxi_pmc_match_device(struct sunxi_pmc_dev *sunxi_pmc)
{
	struct device *dev = sunxi_pmc->dev;
	const struct acpi_device_id *acpi_id;
	const struct of_device_id *of_id;

	if (dev->of_node) {
		of_id = of_match_device(dev->driver->of_match_table, dev);
		if (!of_id) {
			sunxi_err(dev, "Unable to match OF ID\n");
			return -ENODEV;
		}
		sunxi_pmc->pmc_data = (struct sunxi_pmc_data *)of_id->data;
	} else {
		acpi_id = acpi_match_device(dev->driver->acpi_match_table, dev);
		if (!acpi_id || !acpi_id->driver_data) {
			sunxi_err(dev, "Unable to match ACPI ID and data\n");
			return -ENODEV;
		}
		sunxi_pmc->pmc_data = (struct sunxi_pmc_data *)acpi_id->driver_data;
	}

	if (!sunxi_pmc->pmc_data) {
		sunxi_err(dev, "Invalid pmc data\n");
		return -EINVAL;
	}

	dev_info(dev, "sunxi_pmc variant v%u found\n", sunxi_pmc->pmc_data->pmc_version);

	return 0;
}

static ssize_t pmc_reg_show(const struct class *class, const struct class_attribute *attr, char *buf)
{
	u32 val;
	int ret;

	if (!sunxi_pmc_device || !sunxi_pmc_device->regmap) {
		return sprintf(buf, "PMC device not available\n");
	}

	ret = regmap_read(sunxi_pmc_device->regmap, pmc_reg_addr, &val);
	if (ret < 0) {
		return sprintf(buf, "Error reading register: %d\n", ret);
	}

	return sprintf(buf, "REG[0x%x]=0x%x\n", pmc_reg_addr, val);
}

static ssize_t pmc_reg_store(const struct class *class, const struct class_attribute *attr, const char *buf,
			     size_t count)
{
	u32 tmp;
	u32 val;
	u32 addr;
	int err;

	if (!sunxi_pmc_device || !sunxi_pmc_device->regmap) {
		return -ENODEV;
	}

	/* Limit input size to prevent buffer overflow */
	if (count > 32) {
		return -EINVAL;
	}

	err = kstrtou32(buf, 16, &tmp);
	if (err)
		return err;

	if (tmp < 256) {
		pmc_reg_addr = tmp;
	} else {
		val = tmp & 0x00FF;
		addr = (tmp >> 8) & 0x00FF;
		/* Validate address before writing */
		if (addr < 0x100) {
			pmc_reg_addr = addr;
			err = regmap_write(sunxi_pmc_device->regmap, pmc_reg_addr, val);
			if (err)
				return err;
		} else {
			return -EINVAL;
		}
	}

	return count;
}
static CLASS_ATTR_RW(pmc_reg);

static ssize_t pmc_dump_reg_show(const struct class *class, const struct class_attribute *attr, char *buf)
{
	size_t len = 0;
	u32 val;

	if (!sunxi_pmc_device || !sunxi_pmc_device->regmap) {
		return sprintf(buf, "PMC device not available\n");
	}

	len += sprintf(buf + len, "PMC Registers Dump:\n");

	/* Dump important registers */
	if (sunxi_pmc_device->pmc_data && sunxi_pmc_device->pmc_data->regs) {
		struct pmc_reg_offsets *regs = sunxi_pmc_device->pmc_data->regs;

		/* Read and display key registers */
		regmap_read(sunxi_pmc_device->regmap, regs->pad_ctrl, &val);
		len += sprintf(buf + len, "%-16s(0x%02x) = 0x%08x\n", "pad_ctrl", regs->pad_ctrl, val);

		regmap_read(sunxi_pmc_device->regmap, regs->ctrl_en, &val);
		len += sprintf(buf + len, "%-16s(0x%02x) = 0x%08x\n", "ctrl_en", regs->ctrl_en, val);

		regmap_read(sunxi_pmc_device->regmap, regs->dly_ctrl, &val);
		len += sprintf(buf + len, "%-16s(0x%02x) = 0x%08x\n", "dly_ctrl", regs->dly_ctrl, val);

		regmap_read(sunxi_pmc_device->regmap, regs->sw_cfg, &val);
		len += sprintf(buf + len, "%-16s(0x%02x) = 0x%08x\n", "sw_cfg", regs->sw_cfg, val);

		regmap_read(sunxi_pmc_device->regmap, regs->pwron_int_en, &val);
		len += sprintf(buf + len, "%-16s(0x%02x) = 0x%08x\n", "pwron_int_en", regs->pwron_int_en, val);

		regmap_read(sunxi_pmc_device->regmap, regs->status_reg, &val);
		len += sprintf(buf + len, "%-16s(0x%02x) = 0x%08x\n", "status_reg", regs->status_reg, val);

		regmap_read(sunxi_pmc_device->regmap, regs->pwr_en_cfg, &val);
		len += sprintf(buf + len, "%-16s(0x%02x) = 0x%08x\n", "pwr_en_cfg", regs->pwr_en_cfg, val);

		regmap_read(sunxi_pmc_device->regmap, regs->rst_dly_sel, &val);
		len += sprintf(buf + len, "%-16s(0x%02x) = 0x%08x\n", "rst_dly_sel", regs->rst_dly_sel, val);

		regmap_read(sunxi_pmc_device->regmap, regs->byp_st, &val);
		len += sprintf(buf + len, "%-16s(0x%02x) = 0x%08x\n", "byp_st", regs->byp_st, val);

		if (sunxi_pmc_device->pmc_data->pmc_version == SUNXI_PMC_V101) {
			regmap_read(sunxi_pmc_device->regmap, regs->pmc_ctrl_en_reg2, &val);
			len += sprintf(buf + len, "%-16s(0x%02x) = 0x%08x\n", "pmc_ctrl_en_reg2",
				       regs->pmc_ctrl_en_reg2, val);
		}
	}

	return len;
}
static CLASS_ATTR_RO(pmc_dump_reg);

static ssize_t pmc_powon_status_show(const struct class *class, const struct class_attribute *attr, char *buf)
{
	u32 val;
	char *reason = "UNKNOWN";

	if (!sunxi_pmc_device || !sunxi_pmc_device->regmap || !sunxi_pmc_device->pmc_data->regs) {
		return sprintf(buf, "PMC device not available\n");
	}

	struct pmc_reg_offsets *regs = sunxi_pmc_device->pmc_data->regs;
	regmap_read(sunxi_pmc_device->regmap, regs->status_reg, &val);
	val &= 0xF;

	switch (val) {
	case 0: //RESET_STATUS
		reason = "RESET_STATUS";
		break;
	case 1: //POWERON_BOOT
		reason = "POWERON_BOOT";
		break;
	case 2: //VBUS_BOOT
		reason = "VBUS_BOOT";
		break;
	case 3: //IRQ_BOOT
		reason = "IRQ_BOOT";
		break;
	case 4: //ALARM_BOOT
		reason = "ALARM_BOOT";
		break;
	case 5: //REBOOT
		reason = "REBOOT";
		break;
	case 6: //POWERON_WAKE
		reason = "POWERON_WAKE";
		break;
	case 7: //VBUS_WAKE
		reason = "VBUS_WAKE";
		break;
	case 8: //IRQ_WAKE
		reason = "IRQ_WAKE";
		break;
	case 9: //ALARM_WAKE
		reason = "ALARM_WAKE";
		break;
	case 10: //USB_WAKE
		reason = "USB_WAKE";
		break;
	}

	return sprintf(buf, "%s\n", reason);
}
static CLASS_ATTR_RO(pmc_powon_status);

static ssize_t pmc_powoff_status_show(const struct class *class, const struct class_attribute *attr, char *buf)
{
	u32 val;
	char *reason = "UNKNOWN";

	if (!sunxi_pmc_device || !sunxi_pmc_device->regmap || !sunxi_pmc_device->pmc_data->regs) {
		return sprintf(buf, "PMC device not available\n");
	}

	struct pmc_reg_offsets *regs = sunxi_pmc_device->pmc_data->regs;
	regmap_read(sunxi_pmc_device->regmap, regs->status_reg, &val);
	val = (val >> 4) & 0x7;

	switch (val) {
	case 0: //FIRST_POWEROFF
		reason = "FIRST_POWEROFF";
		break;
	case 1: //LONGPRESS POWEROFF
		reason = "LONGPRESS_POWEROFF";
		break;
	case 2: //LONGPRESS_REBOOT
		reason = "LONGPRESS_REBOOT";
		break;
	case 3: //WDT_REBOOT
		reason = "WDT_REBOOT";
		break;
	case 4: //POWER_DROP
		reason = "ABNORMAL_POWER_LOSS";
		break;
	case 5: //SOFT_POWEROFF
		reason = "SOFT_POWEROFF";
		break;
	case 6: //SOFT_REBOOT
		reason = "SOFT_REBOOT";
		break;
	}

	return sprintf(buf, "%s\n", reason);
}
static CLASS_ATTR_RO(pmc_powoff_status);

static ssize_t pmc_status_show(const struct class *class, const struct class_attribute *attr, char *buf)
{
	u32 val;

	if (!sunxi_pmc_device || !sunxi_pmc_device->regmap || !sunxi_pmc_device->pmc_data->regs) {
		return sprintf(buf, "PMC device not available\n");
	}

	struct pmc_reg_offsets *regs = sunxi_pmc_device->pmc_data->regs;
	regmap_read(sunxi_pmc_device->regmap, regs->byp_st, &val);
	val &= 0x1;

	if (val) {
		return sprintf(buf, "PMC Enable\n");
	} else {
		return sprintf(buf, "PMC Bypass\n");
	}
}
static CLASS_ATTR_RO(pmc_status);

static ssize_t pmc_vbus_status_show(const struct class *class, const struct class_attribute *attr, char *buf)
{
	u32 val;

	if (!sunxi_pmc_device || !sunxi_pmc_device->regmap || !sunxi_pmc_device->pmc_data->regs) {
		return sprintf(buf, "PMC device not available\n");
	}

	struct pmc_reg_offsets *regs = sunxi_pmc_device->pmc_data->regs;
	regmap_read(sunxi_pmc_device->regmap, regs->status_reg, &val);
	if (val & sunxi_pmc_device->pmc_data->pmc_vbus_status) {
		return sprintf(buf, "VBUS IN\n");
	} else {
		return sprintf(buf, "NO VBUS\n");
	}
}
static CLASS_ATTR_RO(pmc_vbus_status);

static struct attribute *pmc_class_attrs[] = {
	&class_attr_pmc_reg.attr,
	&class_attr_pmc_dump_reg.attr,
	&class_attr_pmc_powon_status.attr,
	&class_attr_pmc_powoff_status.attr,
	&class_attr_pmc_status.attr,
	&class_attr_pmc_vbus_status.attr,
	NULL,
};
ATTRIBUTE_GROUPS(pmc_class);

/** Device model classes */
struct class pmc_class = {
	.name = "pmc",
	.class_groups = pmc_class_groups,
};

static int sunxi_pmc_sysfs_init(void)
{
	int status;

	status = class_register(&pmc_class);
	if (status < 0)
		sunxi_err(sunxi_pmc_device ? sunxi_pmc_device->dev : NULL, "%s,%d err, status:%d\n", __func__, __LINE__,
			  status);

	return status;
}

static int sunxi_pmc_config_dt_parse(struct device_node *node, struct sunxi_pmc_config *config)
{
	if (!of_device_is_available(node)) {
		sunxi_err(sunxi_pmc_device ? sunxi_pmc_device->dev : NULL, "%s: failed\n", __func__);
		return -1;
	}

	PMC_OF_PROP_READ(pmc_irq_boot_en, 0);
	PMC_OF_PROP_READ(pmc_irq_en, 0);
	PMC_OF_PROP_READ(pmc_alarm_waleup_en, 0);
	PMC_OF_PROP_READ(pmc_on2off_extra_en, 0);
	PMC_OF_PROP_READ(pmc_vbus_control_en, 1);
	PMC_OF_PROP_READ(pmc_vbus_wakeup_en, 1);
	PMC_OF_PROP_READ(pmc_boot_seq, 0);
	PMC_OF_PROP_READ(pmc_hw_clk_gating, 0);

	PMC_OF_PROP_READ(pmc_pwr_en0_drv, 0);
	PMC_OF_PROP_READ(pmc_pwr_en1_drv, 0);
	PMC_OF_PROP_READ(pmc_pwr_en2_drv, 0);
	PMC_OF_PROP_READ(pmc_pwr_en0_oe, 0);
	PMC_OF_PROP_READ(pmc_pwr_en1_oe, 0);
	PMC_OF_PROP_READ(pmc_pwr_en2_oe, 0);
	PMC_OF_PROP_READ(pmc_pwr_en0_pull, 0);
	PMC_OF_PROP_READ(pmc_pwr_en1_pull, 0);
	PMC_OF_PROP_READ(pmc_pwr_en2_pull, 0);
	PMC_OF_PROP_READ(pmc_pwron_ie, 0);
	PMC_OF_PROP_READ(pmc_nmi_ie, 1);
	PMC_OF_PROP_READ(pmc_resetb_ie, 1);

	if (sunxi_pmc_device->pmc_data->pmc_version == SUNXI_PMC_V101) {
		PMC_OF_PROP_READ(wup_timer_wake_en, 0);
	}

	return 0;
}

static void sunxi_pmc_config_set(struct sunxi_pmc_config *config)
{
	/* Set IRQ en */
	sunxi_pmc_ctrl_reg_set(0, config->pmc_irq_en);

	/* Set IRQ boot en */
	sunxi_pmc_ctrl_reg_set(1, config->pmc_irq_boot_en);

	/* Set alarm wakeup en */
	sunxi_pmc_ctrl_reg_set(2, config->pmc_alarm_waleup_en);

	/* Set on off extra en */
	sunxi_pmc_ctrl_reg_set(5, config->pmc_on2off_extra_en);

	/* Set vbus ctrol en */
	sunxi_pmc_ctrl_reg_set(11, config->pmc_vbus_control_en);

	/* Set on pmc_vbus_wakeup_en */
	sunxi_pmc_ctrl_reg_set(15, config->pmc_vbus_wakeup_en);
}

static void sunxi_pmc_pwr_en_cfg_set(struct sunxi_pmc_config *config)
{
	struct regmap *regmap = sunxi_pmc_device->regmap;
	struct pmc_reg_offsets *regs = sunxi_pmc_device->pmc_data->regs;
	u32 val;

	regmap_read(regmap, regs->pwr_en_cfg, &val);
	val &= ~(0x3 << 0);          /* Clear bit0~1 */
	val |= (config->pmc_pwr_en0_drv & 0x3) << 0;

	val &= ~(0x3 << 2);          /* Clear bit2~3 */
	val |= (config->pmc_pwr_en1_drv & 0x3) << 2;

	val &= ~(0x3 << 4);          /* Clear bit4~5 */
	val |= (config->pmc_pwr_en2_drv & 0x3) << 4;

	val &= ~(0x1 << 8);          /* Clear bit8 */
	val |= (config->pmc_pwr_en0_oe & 0x1) << 8;

	val &= ~(0x1 << 9);          /* Clear bit9 */
	val |= (config->pmc_pwr_en1_oe & 0x1) << 9;

	val &= ~(0x1 << 10);         /* Clear bit10 */
	val |= (config->pmc_pwr_en2_oe & 0x1) << 10;

	val &= ~(0x3 << 16);        /* Clear bit16~17 */
	val |= (config->pmc_pwr_en0_pull & 0x3) << 16;

	val &= ~(0x3 << 18);        /* Clear bit18~19 */
	val |= (config->pmc_pwr_en1_pull & 0x3) << 18;

	val &= ~(0x3 << 20);        /* Clear bit20~21 */
	val |= (config->pmc_pwr_en2_pull & 0x3) << 20;

	val &= ~(0x1 << 29);        /* Clear bit29 */
	val |= (config->pmc_pwron_ie & 0x1) << 22;

	val &= ~(0x1 << 30);        /* Clear bit30 */
	val |= (config->pmc_nmi_ie & 0x1) << 30;

	val &= ~(0x1 << 31);        /* Clear bit31 */
	val |= (config->pmc_resetb_ie & 0x1) << 31;

	regmap_write(regmap, regs->pwr_en_cfg, val);
}

static void sunxi_pmc_dts_config_set(void)
{
	struct device *dev = sunxi_pmc_device->dev;
	struct sunxi_pmc_config config = { 0 };

	sunxi_pmc_config_dt_parse(dev->of_node, &config);
	sunxi_pmc_config_set(&config);
	sunxi_pmc_cw_cfg_reg_set(&config);
	sunxi_pmc_pwr_en_cfg_set(&config);

	if (sunxi_pmc_device->pmc_data->pmc_version == SUNXI_PMC_V101)
		sunxi_pmc_ctrl_en_reg2(&config);
}

static void sunxi_pmc_set_wakeup_source(void)
{
	struct device *dev = sunxi_pmc_device->dev;

	if (of_property_read_bool(dev->of_node, "wakeup-source")) {
		device_init_wakeup(dev, true);
		dev_pm_set_wake_irq(dev, sunxi_pmc_device->irq);
	} else {
		sunxi_debug(dev, "PMC has not been set as the wakeup source.\n");
	}
}

static int sunxi_pmc_device_probe(struct sunxi_pmc_dev *sunxi_pmc)
{
	int ret;

	/*
	 * on some board ex. qaqc test board, there's no interrupt for sunxi_pmc
	 */
	if (sunxi_pmc->irq) {
		ret = pmc_irq_chip_init(sunxi_pmc);
		if (ret) {
			sunxi_err(sunxi_pmc->dev, "failed to init irq chip: %d\n", ret);
			return ret;
		}
	}

	ret = mfd_add_devices(sunxi_pmc->dev, 0, sunxi_pmc->pmc_data->cells, sunxi_pmc->pmc_data->nr_cells, NULL, 0,
			      sunxi_pmc->irq ? sunxi_pmc->irq_domain : NULL);

	if (ret) {
		sunxi_err(sunxi_pmc->dev, "failed to add MFD devices: %d\n", ret);

		if (sunxi_pmc->irq)
			irq_domain_remove(sunxi_pmc->irq_domain);

		return ret;
	}

	sunxi_pmc_device = sunxi_pmc;
	sunxi_pmc_sysfs_init();

	if (!pm_power_off) {
		pm_power_off = sunxi_pmc_power_off;
	}

	if (sunxi_pmc_device == NULL)
		return PTR_ERR(sunxi_pmc_device);

	sunxi_pmc_dts_config_set();

	sunxi_pmc_set_wakeup_source();

	dev_info(sunxi_pmc->dev, "sunxi_pmc driver loaded\n");

	return 0;
}

static int sunxi_pmc_device_remove(struct sunxi_pmc_dev *sunxi_pmc)
{
	if (sunxi_pmc == sunxi_pmc_device) {
		sunxi_pmc_device = NULL;
		pm_power_off = NULL;
	}

	mfd_remove_devices(sunxi_pmc->dev);

	if (sunxi_pmc->irq)
		irq_domain_remove(sunxi_pmc->irq_domain);

	return 0;
}

static int sunxi_pmc_probe(struct platform_device *rdev)
{
	struct sunxi_pmc_dev *sunxi_pmc;
	struct device *dev = &rdev->dev;
	struct platform_device *pdev = rdev;
	struct resource *mem;
	void __iomem *base;
	int ret;

	mem = platform_get_resource(pdev, IORESOURCE_MEM, 0);
	base = devm_ioremap_resource(dev, mem);
	if (IS_ERR(base)) {
		return PTR_ERR(base);
	}

	sunxi_pmc = devm_kzalloc(&rdev->dev, sizeof(*sunxi_pmc), GFP_KERNEL);
	if (!sunxi_pmc)
		return -ENOMEM;

	sunxi_pmc->dev = &rdev->dev;
	if (rdev->dev.of_node) {
		sunxi_pmc->irq = of_irq_get(rdev->dev.of_node, 0);
	}

	dev_set_drvdata(&rdev->dev, sunxi_pmc);

	ret = sunxi_pmc_match_device(sunxi_pmc);
	if (ret)
		return ret;

	sunxi_pmc->regmap = devm_regmap_init_mmio(dev, base, sunxi_pmc->pmc_data->pmc_regmap_config);
	if (IS_ERR(sunxi_pmc->regmap)) {
		ret = PTR_ERR(sunxi_pmc->regmap);
		sunxi_err(&rdev->dev, "regmap init failed: %d\n", ret);
		return ret;
	}

	return sunxi_pmc_device_probe(sunxi_pmc);
}

static int sunxi_pmc_pmc_remove(struct platform_device *rdev)
{
	struct sunxi_pmc_dev *sunxi_pmc = dev_get_drvdata(&rdev->dev);

	return sunxi_pmc_device_remove(sunxi_pmc);
}

/* PMC Version Data Defines */
static struct mfd_cell pmc_cells_v100[] = {
	{
		.name = "pmc-regulator",
	},
	{
		.name = "pmc-pek",
		.of_compatible = "x-powers,pmc-pek",
		.resources = pmc_pek_resources,
		.num_resources = ARRAY_SIZE(pmc_pek_resources),

	},
	{
		.name = "pmc-usb-power-supply",
		.of_compatible = "x-powers,pmc-usb-power-supply",
		.resources = pmc_power_supply_resources,
		.num_resources = ARRAY_SIZE(pmc_power_supply_resources),
	},
	{
		.of_compatible = "xpower-vregulator,dcdc1",
		.name = "reg-virt-consumer",
		.id = 1,
		.platform_data = "dcdc1",
		.pdata_size = sizeof("dcdc1"),
	},
	{
		.of_compatible = "xpower-vregulator,dcdc2",
		.name = "reg-virt-consumer",
		.id = 2,
		.platform_data = "dcdc2",
		.pdata_size = sizeof("dcdc2"),
	},
	{
		.of_compatible = "xpower-vregulator,dcdc3",
		.name = "reg-virt-consumer",
		.id = 3,
		.platform_data = "dcdc3",
		.pdata_size = sizeof("dcdc3"),
	},
	{
		.of_compatible = "xpower-vregulator,ldoa",
		.name = "reg-virt-consumer",
		.id = 4,
		.platform_data = "ldoa",
		.pdata_size = sizeof("ldoa"),
	},
	{
		.of_compatible = "xpower-vregulator,aldo",
		.name = "reg-virt-consumer",
		.id = 5,
		.platform_data = "aldo",
		.pdata_size = sizeof("aldo"),
	},
	{
		.of_compatible = "xpower-vregulator,rtcldo",
		.name = "reg-virt-consumer",
		.id = 6,
		.platform_data = "rtcldo",
		.pdata_size = sizeof("rtcldo"),
	},
	{
		.of_compatible = "xpower-vregulator,ldo33",
		.name = "reg-virt-consumer",
		.id = 7,
		.platform_data = "ldo33",
		.pdata_size = sizeof("ldo33"),
	},
	{
		.of_compatible = "xpower-vregulator,ldo09",
		.name = "reg-virt-consumer",
		.id = 8,
		.platform_data = "ldo09",
		.pdata_size = sizeof("ldo09"),
	},
};

static struct pmc_reg_offsets pmc_reg_offsets_v100 = {
	.pad_ctrl = 0x00,
	.ctrl_en = 0x08,
	.dly_ctrl = 0x0C,
	.sw_cfg = 0x10,
	.pwron_int_en = 0x14,
	.status_reg = 0x18,
	.pwr_en_cfg = 0x28,
	.rst_dly_sel = 0x2C,
	.byp_st = 0x30,
};

static struct regmap_config pmc_regmap_config_v100 = {
	.reg_bits = 32,
	.val_bits = 32,
	.reg_stride = 4,
	.max_register = 0xF8,
	.use_single_read = true,
	.use_single_write = true,
	.cache_type = REGCACHE_NONE,
};

static struct sunxi_pmc_data pmc_data_v100 = {
	.pmc_version = SUNXI_PMC_V100,
	.regs = &pmc_reg_offsets_v100,
	.pmc_vbus_status = BIT(8),
	.cells = pmc_cells_v100,
	.pmc_regmap_config = &pmc_regmap_config_v100,
	.nr_cells = ARRAY_SIZE(pmc_cells_v100),
};

static struct pmc_reg_offsets pmc_reg_offsets_v101 = {
	.pad_ctrl = 0x00,
	.ctrl_en = 0x08,
	.dly_ctrl = 0x0C,
	.sw_cfg = 0x10,
	.pwron_int_en = 0x14,
	.status_reg = 0x18,
	.pmc_ctrl_en_reg2 = 0x1c,
	.pwr_en_cfg = 0x28,
	.rst_dly_sel = 0x2C,
	.byp_st = 0x30,
};

static struct regmap_config pmc_regmap_config_v101 = {
	.reg_bits = 32,
	.val_bits = 32,
	.reg_stride = 4,
	.max_register = 0x32,
	.use_single_read = true,
	.use_single_write = true,
	.cache_type = REGCACHE_NONE,
};

static struct sunxi_pmc_data pmc_data_v101 = {
	.pmc_version = SUNXI_PMC_V101,
	.regs = &pmc_reg_offsets_v101,
	.pmc_vbus_status = BIT(8),
	.cells = pmc_cells_v100,
	.pmc_regmap_config = &pmc_regmap_config_v101,
	.nr_cells = ARRAY_SIZE(pmc_cells_v100),
};

static const struct of_device_id sunxi_pmc_pmc_of_match[] = {
	/* for backwords caps */
	{ .compatible = "x-powers,pmc", .data = &pmc_data_v100 },
	/* sun8iw21p1 */
	{ .compatible = "x-powers,pmc-v100", .data = &pmc_data_v100 },
	/* sun252iw1p1 */
	{ .compatible = "x-powers,pmc-v101", .data = &pmc_data_v101 },
	{ /* sentinel */ },
};
MODULE_DEVICE_TABLE(of, sunxi_pmc_pmc_of_match);

static struct platform_driver sunxi_pmc_pmc_driver = {
	.driver = {
		.name	= "sunxi-pmc",
		.of_match_table	= of_match_ptr(sunxi_pmc_pmc_of_match),
	},
	.probe	= sunxi_pmc_probe,
	.remove	= sunxi_pmc_pmc_remove,
};

static int __init sunxi_pmc_pmc_init(void)
{
	return platform_driver_register(&sunxi_pmc_pmc_driver);
}

static void __exit sunxi_pmc_pmc_exit(void)
{
	platform_driver_unregister(&sunxi_pmc_pmc_driver);
}
subsys_initcall(sunxi_pmc_pmc_init);
module_exit(sunxi_pmc_pmc_exit);

MODULE_DESCRIPTION("PMIC MFD SUNXI PMC driver for SUNXI_PMC");
MODULE_AUTHOR("zhangyuanjing <zhangyuanjing@allwinnertech.com>");
MODULE_LICENSE("GPL v2");
MODULE_VERSION(SUNXI_PMC_MODULE_VERSION);
