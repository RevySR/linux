/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 *
 * Copyright (c) 2025 Allwinner.
 * 2025-10-10 Written by zhangyuanjing (zhangyuanjing@allwinnertech.com).
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 */
/* #define DEBUG */

#include <sunxi-log.h>
#include <linux/module.h>
#include <linux/device.h>
#include <linux/suspend.h>
#include <asm/io.h>
#include <linux/mailbox_client.h>
#include <linux/platform_device.h>
#include <linux/delay.h>
#include <linux/completion.h>
#include <linux/of.h>
#include <linux/of_platform.h>
#include <linux/of_address.h>
#include <linux/aw_rpmsg.h>
#include <linux/of_reserved_mem.h>
#include <linux/device.h>
#include <linux/string.h>

#include "../pm_msgbox.h"

#include "pm_param.h"

#define STANDBY_PARAM_MAGIC 0x5a5a0721  /* We send to RTOS for standby */
#define STANDBY_PARAM_INFO_MAGIC 0x07215a5a /* Boot0 Send DRAM Paraam to here */
#define PM_SET_PM_PARAM 0xA0

/* Boot0 DRAM Param */
struct standby_param_info {
	uint32_t magic;
	uint32_t ddr_param[32];
};

/* Baremetal parameter structures */
enum baremetal_standby_type {
	PWRCTL_TYPE_PMU = 0,
	PWRCTL_TYPE_PMC,
	PWRCTL_TYPE_PL5,
};

struct baremetal_standby_param {
	uint32_t ext32k;
	uint32_t standby_vdd_sys;
	uint32_t standby_vcc_io;
	uint32_t standby_vdd_csi;
	uint32_t standby_vcc_pa;
	uint32_t pmc;
	uint32_t pwrctl_type; /* 0: PMU, 1: PMC, 2: PL5 */
};

struct baremetal_pmu_param {
	uint8_t pmu_used;
	uint32_t gpio_sck;
	uint32_t gpio_sda;
	uint32_t gpio_mux;
	uint32_t bus_id;
	uint32_t twi_speed;
	char pmu_name[32];
	uint32_t pmu_runtime_addr;
};

struct baremetal_info {
	uint32_t magic;
	uint32_t dram_param[32];
	struct baremetal_pmu_param pmu_param;
	struct baremetal_standby_param standby_param;
};

static struct baremetal_info info;
static struct standby_param_info boot0_dram_param;
static void __iomem *standby_param_virt_addr;
static struct reserved_mem *standby_param_reserved_mem;

static int sun252iw1_send_pm_standby_param(void)
{
	int ret;
	uint32_t param[4];
	/* Implementation for sending standby parameters on sun252iw1 */
	sunxi_debug(NULL, "Sending standby parameters for sun252iw1");

	if (!standby_param_reserved_mem) {
		sunxi_err(NULL, "Reserved memory not available");
		return -EINVAL;
	}

	param[0] = STANDBY_PARAM_MAGIC;
	param[1] = (uint32_t)standby_param_reserved_mem->size; /* Memory region size */
	/* Split 64-bit physical address into high and low 32-bit parts */
	param[2] = upper_32_bits(standby_param_reserved_mem->base); /* High 32 bits of physical address */
	param[3] = lower_32_bits(standby_param_reserved_mem->base); /* Low 32 bits of physical address */

	/* Send parameters to remote processor using message box */
	ret = pm_send_msg_wait_ack(PM_SET_PM_PARAM, 4, param);
	if (ret < 0) {
		sunxi_err(NULL, "Failed to send standby parameters: %d", ret);
		return ret;
	}

	sunxi_debug(NULL, "Successfully sent standby parameters: magic=0x%x, size=0x%x, addr=0x%08x%08x", param[0],
		    param[1], param[2], param[3]);
	return 0;
}

static int sun252iw1_boot0_dram_param_parse(void)
{
	struct standby_param_info *boot0_param;

	if (!standby_param_virt_addr) {
		sunxi_err(NULL, "standby_param_virt_addr is NULL");
		return -EINVAL;
	}

	boot0_param = (struct standby_param_info *)standby_param_virt_addr;

	if (boot0_param->magic != STANDBY_PARAM_INFO_MAGIC) {
		sunxi_warn(NULL, "Boot0 DRAM param magic mismatch: expected 0x%x, got 0x%x",
			     STANDBY_PARAM_INFO_MAGIC, boot0_param->magic);
		return -EINVAL;
	}

	if (boot0_param->ddr_param[0] == 0) {
		sunxi_warn(NULL, "Boot0 DRAM param error, dram_clk is 0\n");
		return -EINVAL;
	}

	memcpy(&boot0_dram_param, boot0_param, sizeof(struct standby_param_info));

	if (memcmp(boot0_dram_param.ddr_param, info.dram_param, sizeof(boot0_dram_param.ddr_param)) != 0) {
		sunxi_warn(NULL, "DRAM parameters mismatch between boot0 and dts, use boot0_dram_param");
		memcpy(info.dram_param, boot0_dram_param.ddr_param, sizeof(info.dram_param));
		sunxi_warn(NULL, "Overridden dts DRAM parameters with boot0 parameters");
	}

	sunxi_debug(NULL, "Boot0 DRAM param parse completed");
	return 0;
}

static int sun252iw1_save_pm_standby_param(void)
{
	/* Copy info structure to reserved memory if available */
	if (standby_param_virt_addr) {
		sunxi_debug(NULL, "Copying baremetal_info to reserved memory at %p", standby_param_virt_addr);

		info.magic = STANDBY_PARAM_MAGIC;

		memset((void *)standby_param_virt_addr, 0, sizeof(info));
		/* Copy the entire info structure to the reserved memory */
		memcpy((void *)standby_param_virt_addr, &info, sizeof(info));

		sunxi_debug(NULL, "Successfully copied %zu bytes to reserved memory and flushed cache", sizeof(info));
		return 0;
	} else {
		sunxi_err(NULL, "Reserved memory not available, cannot copy parameters");
		return -ENOMEM;
	}
}

static int sun252iw1_pm_param_probe(struct platform_device *pdev)
{
	struct device_node *np = pdev->dev.of_node;
	struct device_node *pmu_np, *twi_np, *dram_np, *mem_node;
	int ret;
	u32 val;
	const char *compatible;
	u32 pinctrl[6]; /* GPIO_BANK, GPIO, MUX for each pin (2 pins total) */

	/* Parse GPIO pinctrl parameters */
	const char *pinbase;
	uint32_t gpio_bank = 0;

	/* Clear the info structure */
	memset(&info, 0, sizeof(info));
	standby_param_virt_addr = NULL;
	standby_param_reserved_mem = NULL;

	/* Parse standby parameters from device tree */
	ret = of_property_read_u32(np, "vdd-sys", &val);
	if (ret == 0) {
		info.standby_param.standby_vdd_sys = val;
	}

	ret = of_property_read_u32(np, "vcc-io", &val);
	if (ret == 0) {
		info.standby_param.standby_vcc_io = val;
	}

	ret = of_property_read_u32(np, "vdd-csi", &val);
	if (ret == 0) {
		info.standby_param.standby_vdd_csi = val;
	}

	ret = of_property_read_u32(np, "vcc-pa", &val);
	if (ret == 0) {
		info.standby_param.standby_vcc_pa = val;
	}

	ret = of_property_read_u32(np, "ext32k", &val);
	if (ret == 0) {
		info.standby_param.ext32k = val;
	}

	ret = of_property_read_u32(np, "pmc", &val);
	if (ret == 0) {
		info.standby_param.pmc = val;
	}

	/* Parse pwrctl_type property */
	const char *pwrctl_type_str;
	ret = of_property_read_string(np, "pwrctl_type", &pwrctl_type_str);
	if (ret == 0) {
		if (strcmp(pwrctl_type_str, "PMU") == 0) {
			info.standby_param.pwrctl_type = PWRCTL_TYPE_PMU;
		} else if (strcmp(pwrctl_type_str, "PMC") == 0) {
			info.standby_param.pwrctl_type = PWRCTL_TYPE_PMC;
			goto pmu_err;
		} else if (strcmp(pwrctl_type_str, "PL5") == 0) {
			info.standby_param.pwrctl_type = PWRCTL_TYPE_PL5;
			goto pmu_err;
		} else {
			sunxi_warn(NULL, "Invalid pwrctl_type '%s', using default PMU", pwrctl_type_str);
			info.standby_param.pwrctl_type = PWRCTL_TYPE_PMU;
		}
	}

	ret = of_property_read_u32(np, "standby_pmu_twi", &val);
	if (ret == 0) {
		info.pmu_param.bus_id = val;
	}

	/* Parse PMU parameters */
	pmu_np = of_parse_phandle(np, "standby_pmu", 0);
	if (pmu_np) {
		info.pmu_param.pmu_used = 1;

		/* Get PMU compatible string */
		compatible = of_get_property(pmu_np, "compatible", NULL);
		if (compatible) {
			strncpy(info.pmu_param.pmu_name, compatible, sizeof(info.pmu_param.pmu_name) - 1);

			/* If PMU is x-powers,pmc and we set pmu_used=0 */
			if (strncmp(compatible, "x-powers,pmc", 13) == 0) {
				info.pmu_param.pmu_used = 0;
				sunxi_debug(NULL, "PMU type x-powers,pmc detected, disabling PMU usage");
				of_node_put(pmu_np);
				goto pmu_err;
			}
		}

		/* Get PMU TWI address */
		ret = of_property_read_u32(pmu_np, "reg", &val);
		if (ret == 0) {
			info.pmu_param.pmu_runtime_addr = val;
		}

		/* Get TWI node from PMU's parent */
		twi_np = pmu_np->parent;
		if (twi_np) {
			/* Get TWI speed */
			ret = of_property_read_u32(twi_np, "clock-frequency", &val);
			if (ret == 0) {
				info.pmu_param.twi_speed = val;
			} else {
				/* Default to 400KHz */
				info.pmu_param.twi_speed = 400000;
			}
		}

		of_node_put(pmu_np);
	}

	/* Get pinbase from device tree */
	pinbase = of_get_property(np, "standby_pmu_pinbase", NULL);
	if (pinbase) {
		/* Calculate GPIO_BANK from pinbase string */
		if (strlen(pinbase) >= 2 && pinbase[0] == 'P') {
			if (pinbase[1] >= 'A' && pinbase[1] <= 'Z') {
				gpio_bank = pinbase[1] - 'A';
				sunxi_debug(NULL, "Pinbase '%s' resolved to GPIO_BANK %d", pinbase, gpio_bank);
			} else {
				sunxi_debug(NULL, "Invalid pinbase '%s', using default bank 0", pinbase);
				gpio_bank = 0;
			}
		}
	}

	/* Parse standby_pmu_pinctrl array - now format is <pin mux>, <pin mux> */
	ret = of_property_read_u32_array(np, "standby_pmu_pinctrl", pinctrl, 4);
	if (ret == 0) {
		/* Parse SCK pin: <4 2> */
		info.pmu_param.gpio_sck = gpio_bank * 32 + pinctrl[0];
		info.pmu_param.gpio_mux = pinctrl[1];

		/* Parse SDA pin: <5 2> */
		info.pmu_param.gpio_sda = gpio_bank * 32 + pinctrl[2];

		sunxi_debug(NULL, "Parsed GPIO pins: SCK=%d (bank=%d, pin=%d), SDA=%d (bank=%d, pin=%d), MUX=%d",
			    info.pmu_param.gpio_sck, gpio_bank, pinctrl[0], info.pmu_param.gpio_sda, gpio_bank,
			    pinctrl[2], info.pmu_param.gpio_mux);
	} else {
		/* Fallback to hardcoded values if property not found */
		info.pmu_param.gpio_sck = 0;
		info.pmu_param.gpio_sda = 0;
		info.pmu_param.gpio_mux = 0;
		info.pmu_param.pmu_used = 0;

		sunxi_err(NULL, "No PMU GPIO Given, disabled pmu");
	}

pmu_err:
	/* Parse DRAM parameters */
	dram_np = of_parse_phandle(np, "standby_dram_param", 0);
	if (dram_np) {
		char dram_para_prop[32];
		int i, ret;
		uint32_t val;

		/* Clear dram_param array first */
		memset(info.dram_param, 0, sizeof(info.dram_param));

		/* Read dram_para00 to dram_para31 from dram node */
		for (i = 0; i < (sizeof(info.dram_param) / sizeof(uint32_t)); i++) {
			if (i < 10) {
				sprintf(dram_para_prop, "dram_para0%d", i);
			} else {
				sprintf(dram_para_prop, "dram_para%d", i);
			}

			/* Get DRAM parameter property */
			ret = of_property_read_u32(dram_np, dram_para_prop, &val);
			if (ret == 0) {
				info.dram_param[i] = val;
				sunxi_debug(NULL, "Read DRAM param %s = 0x%x", dram_para_prop, val);
			} else {
				/* Use default 0 if property not found */
				info.dram_param[i] = 0;
				sunxi_debug(NULL, "DRAM param %s not found, using default 0", dram_para_prop);
			}
		}

		of_node_put(dram_np);
	} else {
		sunxi_debug(NULL, "No standby_dram_param node found");
	}

	/* Print parsed parameters */
	sunxi_debug(NULL,
		    "Parsed standby parameters: vdd_sys=0x%x, vcc_io=0x%x, vdd_csi=0x%x, vcc_pa=0x%x, ext32k=0x%x, pmc=0x%x, pwrctl_type=%d",
		    info.standby_param.standby_vdd_sys, info.standby_param.standby_vcc_io,
		    info.standby_param.standby_vdd_csi, info.standby_param.standby_vcc_pa, info.standby_param.ext32k,
		    info.standby_param.pmc, info.standby_param.pwrctl_type);

	sunxi_debug(NULL, "Parsed PMU parameters: used=%d, name=%s, addr=0x%x, bus_id=%d, speed=%dHz",
		    info.pmu_param.pmu_used, info.pmu_param.pmu_name, info.pmu_param.pmu_runtime_addr,
		    info.pmu_param.bus_id, info.pmu_param.twi_speed);

	sunxi_debug(NULL, "PMU GPIO parameters: sck=%d, sda=%d, mux=%d", info.pmu_param.gpio_sck,
		    info.pmu_param.gpio_sda, info.pmu_param.gpio_mux);

	/* Parse memory-region property to get reserved memory */
	mem_node = of_parse_phandle(np, "memory-region", 0);
	if (mem_node) {
		struct reserved_mem *rmem = of_reserved_mem_lookup(mem_node);
		of_node_put(mem_node);
		if (rmem) {
			standby_param_reserved_mem = rmem;
			/* Use ioremap_wc to create a write-combining (non-cached) mapping */
			standby_param_virt_addr = ioremap_wc(rmem->base, rmem->size);
			if (standby_param_virt_addr) {
				sunxi_debug(NULL, "Memory-region parsed successfully: virtual address=%p",
					    standby_param_virt_addr);
				sunxi_debug(NULL, "Memory region size=0x%llx", (unsigned long long)rmem->size);
			} else {
				sunxi_err(NULL, "Failed to map reserved memory with ioremap_wc");
			}
		} else {
			sunxi_err(NULL, "Failed to lookup reserved memory region");
		}
	} else {
		sunxi_err(NULL, "Failed to get memory-region phandle");
	}

	sunxi_info(NULL, "sun252iw1 pm_param device probed successfully");

	/* Parse boot0 DRAM parameters if memory is available */
	if (standby_param_virt_addr) {
		sun252iw1_boot0_dram_param_parse();
	}

	sun252iw1_save_pm_standby_param();

	return 0;
}

static void sun252iw1_pm_param_remove(struct platform_device *pdev)
{
	/* Clean up reserved memory */
	if (standby_param_virt_addr) {
		iounmap(standby_param_virt_addr);
		standby_param_virt_addr = NULL;
	}
	standby_param_reserved_mem = NULL;

	sunxi_info(NULL, "sun252iw1 pm_param device removed");
}

/* Define the pm_param_ops for sun252iw1 */
struct pm_param_ops sun252iw1_pm_param_ops = {
	.name = "sun252iw1-standby-param",
	.probe = sun252iw1_pm_param_probe,
	.remove = sun252iw1_pm_param_remove,
	.send_pm_standby_param = sun252iw1_send_pm_standby_param,
};
