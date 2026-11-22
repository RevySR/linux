/* SPDX-License-Identifier: GPL-2.0-or-later */
/*******************************************************************************
 * Allwinner SoCs Hdmi2.1 Driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#include <linux/delay.h>

#include "dwqp_dev.h"
#include "dwqp_mc.h"
#include "dwqp_hdcp.h"
#include "dwqp_hdcp2x.h"

static void _dwqp_hdcp_set_path(enum dwqp_hdcp_path_e path)
{
	if (path == eDWQP_HDCP_PATH_NULL) {
		dwqp_mask_writel(HDCP2_CONFIG, HDCP2_CONFIG_BYPASS_MASK, 1);
		dwqp_mask_writel(HDCP14_CONFIG0, HDCP14_CONFIG0_BYPASS_MASK, 1);
		return;
	}

	dwqp_mask_writel(HDCP2_CONFIG, HDCP2_CONFIG_BYPASS_MASK, !path);
	dwqp_mask_writel(HDCP14_CONFIG0, HDCP14_CONFIG0_BYPASS_MASK, path);
}

static enum dwqp_hdcp_path_e _dwqp_hdcp_get_path(void)
{
	u8 hdcp1x_byp = dwqp_mask_readl(HDCP14_CONFIG0, HDCP14_CONFIG0_BYPASS_MASK);
	u8 hdcp2x_byp = dwqp_mask_readl(HDCP2_CONFIG, HDCP2_CONFIG_BYPASS_MASK);

	if ((hdcp1x_byp == 1) && (hdcp2x_byp == 1))
		return eDWQP_HDCP_PATH_NULL;
	if ((hdcp1x_byp == 1) && (hdcp2x_byp == 0))
		return eDWQP_HDCP_PATH_HDCP2x;
	return eDWQP_HDCP_PATH_HDCP1x;
}

static void _dwqp_hdcp1x_set_hpd(unsigned int bit)
{
	dwqp_mask_writel(HDCP14_CONFIG0, HDCP14_CONFIG0_HPD_MASK, bit);
}

static void _dwqp_hdcp2x_set_hpd(unsigned char bit)
{
	dwqp_mask_writel(HDCP2_GPIOIN, HDCP2_GPIOIN_P0_GPIO_IN_HPD_MASK, bit);
}

static u8 __maybe_unused _dwqp_hdcp2x_get_boot_state(void)
{
	return (u8)(dwqp_mask_readl(HDCP2_GPIOOUT, HDCP2_GPIOOUT_GLOBAL_GPIO_OUT_MASK) & 0x1);
}

static void _dwqp_hdcp1x_set_encryption(unsigned char bit)
{
	dwqp_mask_writel(HDCP14_CONFIG0, HDCP14_CONFIG0_ENCRYPTION_ENABLE_MASK, bit);
}

static u32 __maybe_unused _dwqp_hdcp1x_get_bcaps(void)
{
	return dwqp_mask_readl(HDCP14_STATUS1, HDCP14_STATUS1_ALL_MASK);
}

static void _dwqp_hdcp1x_restart(void)
{
	dwqp_mask_writel(HDCP14_CONTROL0, HDCP14_CONTROL0_RESTART_MASK, 1);
}

static void _dwqp_hdcp1x_check_state(void)
{
	u32 state = dwqp_irq_state_read(eDWQP_AVP_INT1);
	struct dwqp_hdcp_s *hdcp = dwqp_get_hdcp();

	hdcp->hdcp1x_irq = (hdcp->hdcp1x_irq != state) ? state : hdcp->hdcp1x_irq;

	if (state == 0)
		return;

	/* clear hdcp14 irq status */
	dwqp_irq_clear_all(eDWQP_AVP_INT1, state);

	if (state & AVP_INT1_AUTH_CHG_MASK) {
		if (dwqp_mask_readl(HDCP14_STATUS0, HDCP14_STATUS0_AUTH_ST_MASK)) {
			hdmi_inf("dwqp hdcp1x irq: handshake auth done!\n");
			hdcp->hdcp_state = eDWQP_HDCP_SUCCESS;
			return;
		} else {
			hdmi_inf("dwqp hdcp1x irq: handshake auth failed, re-start hdcp1x!\n");
			_dwqp_hdcp1x_restart();
			hdcp->hdcp_state = eDWQP_HDCP_ING;
		}
	}

	hdcp->hdcp_state = eDWQP_HDCP_FAILED;
	return;
}

static void _dwqp_hdcp2x_check_state(void)
{
	u32 state = dwqp_irq_state_read(eDWQP_AVP_INT3);
	struct dwqp_hdcp_s *hdcp = dwqp_get_hdcp();

	if (state == 0)
		return;

	/* clear hdcp2x irq status */
	dwqp_irq_clear_all(eDWQP_AVP_INT3, state);

	if (state & AVP_INT3_ESM_P0_GPIO_OUT2_CHG_MASK) {
		hdcp->hdcp_state = eDWQP_HDCP_SUCCESS;
		hdmi_inf("dwqp hdcp2x check esm state is auth pass\n");
		return;
	}

	if (state & AVP_INT3_ESM_P0_GPIO_OUT3_CHG_MASK) {
		hdcp->hdcp_state = eDWQP_HDCP_FAILED;
		hdmi_inf("dwqp hdcp2x check esm state is auth failed\n");
		return;
	}

	if (state & AVP_INT3_ESM_P0_GPIO_OUT4_CHG_MASK) {
		hdcp->hdcp_state = eDWQP_HDCP_ING;
		hdmi_inf("dwqp hdcp2x check esm state is auth re-start\n");
	}
}

int dwqp_hdcp1x_disable(void)
{
	struct dwqp_hdcp_s *hdcp = dwqp_get_hdcp();

	hdcp->hdcp_type  = eDWQP_HDCP_TYPE_NULL;
	hdcp->hdcp_state = eDWQP_HDCP_DISABLED;
	hdcp->hdcp_enable = 0;

	_dwqp_hdcp1x_set_hpd(SHDMI_DISABLE);
	_dwqp_hdcp1x_set_encryption(SHDMI_DISABLE);
	_dwqp_hdcp_set_path(eDWQP_HDCP_PATH_NULL);
	return 0;
}

int dwqp_hdcp2x_disable(void)
{
	struct dwqp_hdcp_s *hdcp = dwqp_get_hdcp();

	hdcp->hdcp_type  = eDWQP_HDCP_TYPE_NULL;
	hdcp->hdcp_state = eDWQP_HDCP_DISABLED;
	hdcp->hdcp_enable = 0;

	dwqp_esm_close();
	_dwqp_hdcp2x_set_hpd(SHDMI_DISABLE);
	_dwqp_hdcp_set_path(eDWQP_HDCP_PATH_NULL);
	return 0;
}

int dwqp_hdcp1x_enable(void)
{
	struct dwqp_hdcp_s *hdcp = dwqp_get_hdcp();

	if ((hdcp->hdcp_type == eDWQP_HDCP_TYPE_HDCP1x) &&
				(hdcp->hdcp_enable == SHDMI_ENABLE)) {
		hdmi_inf("dwqp hdcp1x has been on!\n");
		return 0;
	}

	hdmi_inf("dwqp hdcp1x start config!\n");

	dwqp_mask_writel(HDCP14_CONFIG0, HDCP14_CONFIG0_AN_BYPASS_MASK, 0x0);
	dwqp_mask_writel(HDCP14_CONFIG0, HDCP14_CONFIG0_FEATURES11_ENABLE_MASK, 0x0);
	dwqp_mask_writel(HDCP14_CONFIG0, HDCP14_CONFIG0_RI_READ_MODE_MASK, 0x0);
	dwqp_mask_writel(HDCP14_CONFIG0, HDCP14_CONFIG0_I2C_FAST_MODE_MASK, 0x0);

	/* config polling timeout value */
	dwqp_mask_writel(HDCP14_CONFIG2, HDCP14_CONFIG2_HDCP14_POLL_TIMER_VALUE_MASK, 10);
	dwqp_mask_writel(HDCP14_CONFIG2, HDCP14_CONFIG2_HDCP14_POLL_MODE_MASK, 0x1);

	/* config i2c nack threshold */
	dwqp_mask_writel(HDCP14_CONFIG0, HDCP14_CONFIG0_I2C_NACK_THRESHOLD_MASK, 0x1);

	_dwqp_hdcp_set_path(eDWQP_HDCP_PATH_HDCP1x);

	/* config hdcp14 encryption */
	_dwqp_hdcp1x_set_encryption(SHDMI_ENABLE);

	/* delay some time to wait rx ready */
	mdelay(15);

	_dwqp_hdcp1x_set_hpd(SHDMI_ENABLE);

	hdcp->hdcp_type = eDWQP_HDCP_TYPE_HDCP1x;
	hdcp->hdcp_state = eDWQP_HDCP_ING;
	hdcp->hdcp_enable = 1;
	return 0;
}

int dwqp_hdcp2x_enable(void)
{
	struct dwqp_hdcp_s *hdcp = dwqp_get_hdcp();
	int ret = 0;

	if (hdcp->hdcp_type == eDWQP_HDCP_TYPE_HDCP2x) {
		hdmi_inf("dwqp hdcp2x has been on!\n");
		return 0;
	}

	hdmi_inf("dwqp hdcp2x start config!\n");
	_dwqp_hdcp2x_set_hpd(SHDMI_ENABLE);
	ret = dwqp_esm_open();
	if (ret != 0) {
		hdmi_err("dwqp hdcp2x start failed\n");
		_dwqp_hdcp2x_set_hpd(SHDMI_DISABLE);
		return -1;
	}

	_dwqp_hdcp_set_path(eDWQP_HDCP_PATH_HDCP2x);
	hdcp->hdcp_type   = eDWQP_HDCP_TYPE_HDCP2x;
	hdcp->hdcp_state  = eDWQP_HDCP_ING;
	hdcp->hdcp_enable = SHDMI_ENABLE;
	return 0;
}

int dwqp_hdcp_check_state(void)
{
	struct dwqp_hdcp_s *hdcp = dwqp_get_hdcp();
	int use_ctrl = 1;

	if (!hdcp->hdcp_enable)
		return SUNXI_HDCP_DISABLE;

	if (hdcp->hdcp_type == eDWQP_HDCP_TYPE_HDCP1x) {
		_dwqp_hdcp1x_check_state();
	} else if (hdcp->hdcp_type == eDWQP_HDCP_TYPE_HDCP2x) {
		if (use_ctrl == 1)
			_dwqp_hdcp2x_check_state();
		else
			dwqp_esm_check_state();
	}

	if (hdcp->hdcp_state == eDWQP_HDCP_ING)
		return SUNXI_HDCP_ING;
	else if (hdcp->hdcp_state == eDWQP_HDCP_FAILED)
		return SUNXI_HDCP_FAILED;
	else if (hdcp->hdcp_state == eDWQP_HDCP_SUCCESS)
		return SUNXI_HDCP_SUCCESS;
	else
		return SUNXI_HDCP_DISABLE;
}

int dwqp_hdcp_config_init(void)
{
	_dwqp_hdcp_set_path(eDWQP_HDCP_PATH_NULL);
	return 0;
}

int dwqp_hdcp_init(void)
{
	struct dwqp_hdcp_s *hdcp = dwqp_get_hdcp();

	hdcp->hdcp_enable = 0;
	hdcp->hdcp_state = eDWQP_HDCP_DISABLED;
	hdcp->hdcp_type = eDWQP_HDCP_TYPE_NULL;

	dwqp_hdcp2x_init();
	return 0;
}

ssize_t dwqp_hdcp_dump(char *buf)
{
	ssize_t n = 0;
	struct dwqp_hdcp_s *hdcp = dwqp_get_hdcp();
	enum dwqp_hdcp_path_e path = _dwqp_hdcp_get_path();
	u32 cfg_val = 0, state_val = 0;

	n += sprintf(buf + n, "\n[dwqp hdcp]\n");
	n += sprintf(buf + n, "|  name |  en |  path  |\n");
	n += sprintf(buf + n, "|-------+-----+--------|\n");
	n += sprintf(buf + n, "| state | %3s | %6s |\n",
		hdcp->hdcp_enable ? "on" : "off",
		(path == eDWQP_HDCP_PATH_HDCP1x) ? "hdcp1x" :
		((path == eDWQP_HDCP_PATH_HDCP2x) ? "hdcp2x" : "null"));

	if (hdcp->hdcp_enable != SHDMI_ENABLE)
		return n;

	if (hdcp->hdcp_type == eDWQP_HDCP_TYPE_HDCP1x) {
		cfg_val = dwqp_readl(HDCP14_CONFIG0);
		state_val = dwqp_readl(HDCP14_STATUS0);
		n += sprintf(buf + n, " - [dwqp hdcp1x]\n");
		n += sprintf(buf + n, " |  name | enctry | bypass | detect | mode | auth | sha-1 | signal |\n");
		n += sprintf(buf + n, " |-------+--------+--------+--------+------+------+-------+--------|\n");
		n += sprintf(buf + n, " | state |  %3s   |  %3s   |  %3s   | %4s |  %-3s | %-4s  |  %-4s  |\n",
			cfg_val & HDCP14_CONFIG0_ENCRYPTION_ENABLE_MASK ? "on" : "off",
			cfg_val & HDCP14_CONFIG0_BYPASS_MASK ? "on" : "off",
			cfg_val & HDCP14_CONFIG0_HPD_MASK ? "in" : "out",
			state_val & HDCP14_STATUS0_RCV_HDMI_MODE_MASK ? "hdmi" : "dvi",
			state_val & HDCP14_STATUS0_AUTH_ST_MASK ? "yes" : "not",
			state_val & HDCP14_STATUS0_SHA1_MSG_ST_MASK ? "fail" : "pass",
			state_val & HDCP14_STATUS0_OESS_ESSS_MASK ? "eess" : "oess");
	} else if (hdcp->hdcp_type == eDWQP_HDCP_TYPE_HDCP2x) {
		n += sprintf(buf + n, " - [dwqp hdcp2x]\n");

	}

	return n;
}

/* file end */
