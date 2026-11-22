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

#include <linux/slab.h>

#include "dwqp_avp.h"
#include "dwqp_i2cm.h"
#include "dwqp_mc.h"
#include "dwqp_scdc.h"

/* ddc read scdc salve address */
#define SCDC_SLAVE_ADDR		0x54

#ifndef FIELD_SET
#define FIELD_SET(_reg, _mask, _val)                        \
		(((_reg) & ~(_mask)) | FIELD_PREP((_mask), (_val)))
#endif

int dwqp_scdc_read(u8 offset, u8 len, u8 *data)
{
	int ret = 0;

	ret = dwqp_ddc_read(SCDC_SLAVE_ADDR, 0, 0, offset, len, data);
	if (ret != 0) {
		hdmi_err("dwqp scdc read 0x%x failed!\n", offset);
		return -1;
	}

	return 0;
}

int dwqp_scdc_write(u8 offset, u8 len, u8 *data)
{
	int ret = 0;

	ret = dwqp_ddc_write(SCDC_SLAVE_ADDR, offset, len, data);
	if (ret != 0) {
		hdmi_err("dwqp scdc write addr 0x%x = 0x%x failed", offset, (u8)*data);
		return -1;
	}
	return 0;
}

u8 dwqp_scdc_hw_get_scrambler(void)
{
	return dwqp_mask_readl(SCRAMB_CONFIG0, SCRAMB_CONFIG0_ENABLE_MASK);
}

void dwqp_scdc_hw_set_scrambler(unsigned int state)
{
	dwqp_mask_writel(SCRAMB_CONFIG0, SCRAMB_CONFIG0_ENABLE_MASK, state);
}

void dwqp_scdc_hw_set_fast_mode(u8 state)
{
	dwqp_mask_writel(SCDC_CONFIG, SCDC_CONFIG_I2C_FM_EN_MASK, state);
}

void dwqp_scdc_hw_set_upd_flags_auto_clear(u8 state)
{
	dwqp_mask_writel(SCDC_CONFIG, SCDC_CONFIG_UPD_FLAGS_AUTO_CLR_MASK, state);
}

u8 dwqp_scdc_hw_get_read_request(void)
{
	return dwqp_mask_readl(SCDC_CONFIG, SCDC_CONFIG_RR_EN_MASK);
}

void dwqp_scdc_hw_set_read_request(u8 state)
{
	dwqp_mask_writel(SCDC_CONFIG,
		SCDC_CONFIG_RR_EN_MASK, state);
}

u8 dwqp_scdc_hw_check_poll_upd_flags(void)
{
	return dwqp_mask_readl(SCDC_CONFIG, SCDC_CONFIG_UPD_FLAGS_POLL_EN_MASK);
}

void dwqp_scdc_hw_set_poll_upd_flags(u8 state)
{
	dwqp_mask_writel(SCDC_CONFIG, SCDC_CONFIG_UPD_FLAGS_POLL_EN_MASK, state);
}

u8 dwqp_scdc_hw_get_poll_upd_flags_mode(void)
{
	return dwqp_mask_readl(SCDC_CONFIG, SCDC_CONFIG_UPD_FLAGS_POLL_MODE_MASK);
}

void dwqp_scdc_hw_set_poll_upd_flags_mode(u8 mode)
{
	dwqp_mask_writel(SCDC_CONFIG, SCDC_CONFIG_UPD_FLAGS_POLL_MODE_MASK, mode);
}

void dwqp_scdc_hw_enable_trigger_cont_upd_flags(void)
{
	dwqp_mask_writel(SCDC_CONTROL,
		SCDC_CONTROL_UPD_FLAGS_POLL_CONT_REQ_MASK, SHDMI_ENABLE);
}

u8 dwqp_scdc_hw_get_upd_flags_timer_period(void)
{
	return dwqp_mask_readl(SCDC_CONFIG,
		SCDC_CONFIG_UPD_FLAGS_POLL_TIMER_PERIOD_MASK);
}

void dwqp_scdc_hw_set_upd_flags_timer_period(u8 data)
{
	dwqp_mask_writel(SCDC_CONFIG,
		SCDC_CONFIG_UPD_FLAGS_POLL_TIMER_PERIOD_MASK, data);
}

int dwqp_scdc_hw_get_update_flags(void)
{
	return dwqp_mask_readl(SCDC_STATUS, SCDC_STATUS_UPD_FLAGS_MASK);
}

u8 dwqp_scdc_hw_get_status_update(void)
{
	u8 value = dwqp_mask_readl(SCDC_STATUS, SCDC_STATUS_UPD_FLAGS_MASK);

	return (value & BIT_STATUS_UPDATE);
}

/* offset = 0x10, bit0 */
u8 dwqp_scdc_ddc_read_status_update(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read status update failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_STATUS_UPDATE, value);
	return true;
}

/* offset = 0x10, bit0 */
u8 dwqp_scdc_ddc_clear_status_update(void)
{
	u8 value = BIT_STATUS_UPDATE;
	if (dwqp_scdc_write(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc clear status update failed!!!\n");
		return false;
	}
	return true;
}

/* offset = 0x10, bit1 */
u8 dwqp_scdc_ddc_read_ced_update(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read ced update failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_CED_UPDATE, value);
	return true;
}

/* offset = 0x10, bit1 */
u8 dwqp_scdc_ddc_clear_ced_update(void)
{
	u8 value = BIT_CED_UPDATE;
	if (dwqp_scdc_write(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc clear ced update failed!!!\n");
		return false;
	}
	return true;
}

/* offset = 0x10, bit2 */
u8 dwqp_scdc_ddc_read_rr_test(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read rr test failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_RR_TEST, value);
	return true;
}

/* offset = 0x10, bit2 */
u8 dwqp_scdc_ddc_clear_rr_test(void)
{
	u8 value = BIT_RR_TEST;
	if (dwqp_scdc_write(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc clear rr test failed!!!\n");
		return false;
	}
	return true;
}

/* offset = 0x10, bit3 */
u8 dwqp_scdc_ddc_read_source_test_update(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read source test update failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_SOURCE_TEST_UPDATE, value);
	return true;
}

/* offset = 0x10, bit3 */
u8 dwqp_scdc_ddc_clear_source_test_update(void)
{
	u8 value = BIT_SOURCE_TEST_UPDATE;
	if (dwqp_scdc_write(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc clear source test update failed!!!\n");
		return false;
	}
	return true;
}

/* offset = 0x10, bit4 */
u8 dwqp_scdc_ddc_read_frl_start(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [frl_start] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_FRL_START, value);
	return true;
}

/* offset = 0x10, bit4 */
u8 dwqp_scdc_ddc_clear_frl_start(void)
{
	u8 value = BIT_FRL_START;
	if (dwqp_scdc_write(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc clear [frl_start] failed!!!\n");
		return false;
	}
	return true;
}

/* offset = 0x10, bit5 */
u8 dwqp_scdc_ddc_read_frl_update(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [frl_update] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_FLT_UPDATE, value);
	return true;
}

/* offset = 0x10, bit5 */
u8 dwqp_scdc_ddc_clear_frl_update(void)
{
	u8 value = BIT_FLT_UPDATE;
	if (dwqp_scdc_write(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc clear [frl_update] failed!!!\n");
		return false;
	}
	return true;
}

/* offset = 0x10, bit6 */
u8 dwqp_scdc_ddc_read_rsed_update(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [frl_update] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_RSED_UPDATE, value);
	return true;
}

/* offset = 0x10, bit6 */
u8 dwqp_scdc_ddc_clear_rsed_update(void)
{
	u8 value = BIT_RSED_UPDATE;
	if (dwqp_scdc_write(SCDC_UPDATE_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc clear [frl_update] failed!!!\n");
		return false;
	}
	return true;
}

/* offset = 0x20, bit0 */
u8 dwqp_scdc_ddc_set_scrambling_enable(u8 enable)
{
	u8 value = 0x0;

	if (dwqp_scdc_read(SCDC_TMDS_CONFIG_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [tmds_config] failed!!!\n");
		return false;
	}

	/* only FIELD_SET scrambling bit */
	value = FIELD_SET(value, BIT_SCDC_SCRAMBLING_ENABLE, enable);

	if (dwqp_scdc_write(SCDC_TMDS_CONFIG_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc FIELD_SET scrambling %d failed!!!\n", enable);
		return false;
	}
	return true;
}

/* offset = 0x20, bit1 */
u8 dwqp_scdc_ddc_read_tmds_clock_ratio(u8 *ratio)
{
	u8 value = 0x0;

	if (dwqp_scdc_read(SCDC_TMDS_CONFIG_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read tmds bit clock ratio failed!!!\n");
		return false;
	}

	*ratio = FIELD_GET(BIT_SCDC_TMDS_BIT_CLOCK_RATIO, value);
	hdmi_inf("scdc read tmds bit clock ratio %d\n", (u8)*ratio);

	return true;
}

/* offset = 0x20, bit1 */
u8 dwqp_scdc_ddc_set_tmds_clock_ratio(u8 ratio)
{
	u8 value = 0;

	if (dwqp_scdc_read(SCDC_TMDS_CONFIG_OFFSET, 1, &value) != 0) {
		hdmi_err("scdc read tmds bit clock ratio failed!!!\n");
		return false;
	}

	value = FIELD_SET(value, BIT_SCDC_TMDS_BIT_CLOCK_RATIO, ratio);

	if (dwqp_scdc_write(SCDC_TMDS_CONFIG_OFFSET, 1, &value) != 0) {
		hdmi_err("scdc write tmds bit clock ratio %d failed!!!\n", ratio);
		return false;
	}

	return true;
}

/* offset = 0x21, bit0 */
u8 dwqp_scdc_ddc_read_tmds_scrambler_status(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_SCRAMBLER_STATUS_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [tmds_scrambler_status] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_TMDS_SCRAMBLER_STATUS, value);
	return true;
}

/* offset = 0x30, bit0 */
u8 dwqp_scdc_ddc_read_rr_enable(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_SINK_CONFIG_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [rr_enable] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_RR_ENABLE, value);
	return true;
}

/* offset = 0x30, bit1 */
u8 dwqp_scdc_ddc_set_rr_enable(u8 enable)
{
	u8 value = 0;

	if (dwqp_scdc_read(SCDC_SINK_CONFIG_0_OFFSET, 1, &value) != 0) {
		hdmi_err("scdc read rr enable failed!!!\n");
		return false;
	}

	value = FIELD_SET(value, BIT_RR_ENABLE, enable);

	if (dwqp_scdc_write(SCDC_SINK_CONFIG_0_OFFSET, 1, &value) != 0) {
		hdmi_err("scdc write rr enable %d failed!!!\n", enable);
		return false;
	}

	return true;
}

/* offset = 0x30, bit1 */
u8 dwqp_scdc_ddc_read_flt_no_retrain(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_SINK_CONFIG_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [flt_no_retrain] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_FLT_NO_RETRAIN, value);
	return true;
}

/* offset = 0x30, bit1 */
u8 dwqp_scdc_ddc_set_flt_no_retrain(u8 enable)
{
	u8 value = 0;

	if (dwqp_scdc_read(SCDC_SINK_CONFIG_0_OFFSET, 1, &value) != 0) {
		hdmi_err("scdc read [flt_no_retrain] failed!!!\n");
		return false;
	}

	value = FIELD_SET(value, BIT_FLT_NO_RETRAIN, enable);

	if (dwqp_scdc_write(SCDC_SINK_CONFIG_0_OFFSET, 1, &value) != 0) {
		hdmi_err("scdc write [flt_no_retrain] %d failed!!!\n", enable);
		return false;
	}

	return true;
}

/* offset = 0x31, bit[3:0] */
u8 dwqp_scdc_ddc_set_frl_rate(u8 rate)
{
	u8 value = 0;

	if (dwqp_scdc_read(SCDC_SINK_CONFIG_1_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [SCDC_SINK_CONFIG_1_OFFSET] failed!!!\n");
		return false;
	}

	value = FIELD_SET(value, BIT_SCDC_FRL_RATE, rate);

	if (dwqp_scdc_write(SCDC_SINK_CONFIG_1_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc write [frl_rate] %d failed!!!\n", rate);
		return false;
	}

	return true;
}

/* offset = 0x31, bit[3:0] */
u8 dwqp_scdc_ddc_set_ffe_level(u8 level)
{
	u8 value = 0;

	if (dwqp_scdc_read(SCDC_SINK_CONFIG_1_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [SCDC_SINK_CONFIG_1_OFFSET] failed!!!\n");
		return false;
	}

	value = FIELD_SET(value, BIT_SCDC_FFE_LEVEL, level);

	if (dwqp_scdc_write(SCDC_SINK_CONFIG_1_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc write [ffe_level] %d failed!!!\n", level);
		return false;
	}

	return true;
}

/* offset = 0x35, bit1*/
u8 dwqp_scdc_ddc_read_txffe_pre_shoot_only(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_SOURCE_CONFIG_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [txffe_pre_shoot_only] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_TXFFE_PRESHOOT, value);
	return true;
}

/* offset = 0x35, bit2*/
u8 dwqp_scdc_ddc_read_txffe_de_emphasis_only(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_SOURCE_CONFIG_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [txffe_de_emphasis_only] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_TXFFE_DEEMPHASIS, value);
	return true;
}

/* offset = 0x35, bit3*/
u8 dwqp_scdc_ddc_read_txffe_no_ffe(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_SOURCE_CONFIG_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [txffe_no_ffe] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_TXFFE_NO_FEE, value);
	return true;
}

/* offset = 0x35, bit5*/
u8 dwqp_scdc_ddc_read_flt_no_timeout(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_SOURCE_CONFIG_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [flt_no_timeout] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_FLT_NO_TIMEOUT, value);
	return true;
}

/* offset = 0x35, bit6*/
u8 dwqp_scdc_ddc_read_dsc_frl_max(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_SOURCE_CONFIG_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [dsc_frl_max] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_DSC_FRL_MAX, value);
	return true;
}

/* offset = 0x35, bit6*/
u8 dwqp_scdc_ddc_read_frl_max(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_SOURCE_CONFIG_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [frl_max] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_FRL_MAX, value);
	return true;
}

/* offset = 0x40, bit0 */
u8 dwqp_scdc_ddc_read_clock_detected(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [clock_detected] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(SCDC_STATUS_FLAG_0_CLK, value);
	return true;
}

/* offset = 0x40, bit1 */
u8 dwqp_scdc_ddc_read_cn0_ln0_locked(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [cn0_ln0_locked] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(SCDC_STATUS_FLAG_0_CH0, value);
	return true;
}

/* offset = 0x40, bit2 */
u8 dwqp_scdc_ddc_read_cn1_ln1_locked(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [cn1_ln1_locked] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(SCDC_STATUS_FLAG_0_CH1, value);
	return true;
}

/* offset = 0x40, bit3 */
u8 dwqp_scdc_ddc_read_cn2_ln2_locked(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [cn2_ln2_locked] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(SCDC_STATUS_FLAG_0_CH2, value);
	return true;
}

/* offset = 0x40, bit4 */
u8 dwqp_scdc_ddc_read_lane3_locked(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [lane3_locked] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(SCDC_STATUS_FLAG_0_LANE3, value);
	return true;
}

/* offset = 0x40, bit6 */
u8 dwqp_scdc_ddc_read_flt_ready(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [flt_ready] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(SCDC_STATUS_FLAG_0_FLT_READY, value);
	return true;
}

/* offset = 0x40, bit7 */
u8 dwqp_scdc_ddc_read_dsc_decode_fail(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_0_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [dsc_decode_fail] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(SCDC_STATUS_FLAG_0_DSC_FAIL, value);
	return true;
}

/* offset = 0x41, bit[3:0] */
u8 dwqp_scdc_ddc_read_ln0_ltp_req(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_1_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [ln0_ltp_req] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_LN0_LTP_REQ, value);
	return true;
}

/* offset = 0x41, bit[7:4] */
u8 dwqp_scdc_ddc_read_ln1_ltp_req(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_1_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [ln1_ltp_req] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_LN1_LTP_REQ, value);
	return true;
}

/* offset = 0x42, bit[3:0] */
u8 dwqp_scdc_ddc_read_ln2_ltp_req(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_1_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [ln2_ltp_req] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_LN2_LTP_REQ, value);
	return true;
}

/* offset = 0x41, bit[7:4] */
u8 dwqp_scdc_ddc_read_ln3_ltp_req(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_1_OFFSET, 0x1, &value) != 0) {
		hdmi_err("scdc read [ln3_ltp_req] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_LN3_LTP_REQ, value);
	return true;
}

/* offset = 0x50 - 0x58 */
u8 dwqp_scdc_ddc_read_character_error(u8 *data)
{
	if (dwqp_scdc_read(SCDC_ERR_DET_0_L, 9, data) != 0) {
		hdmi_err("scdc read error count failed!!!\n");
		return false;
	}

	return true;
}

/* offset = 0x50,0x51 */
u8 dwqp_scdc_ddc_read_lane0_error_count(u16 *data)
{
	u8 value = 0;

	if (dwqp_scdc_read(SCDC_ERR_DET_0_L, 0x1, &value) != 0) {
		hdmi_err("scdc read [lane0_error_count_l] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_LANE0_ERROR_CNT_L, value);

	if (dwqp_scdc_read(SCDC_ERR_DET_0_H, 0x1, &value) != 0) {
		hdmi_err("scdc read [lane0_error_count_h] failed!!!\n");
		return false;
	}
	*data |= FIELD_GET(BIT_LANE0_ERROR_CNT_H, value) << 8;

	return true;
}

/* offset = 0x51, bit[7:4] */
u8 dwqp_scdc_ddc_read_ch0_ln0_valid(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_ERR_DET_0_H, 0x1, &value) != 0) {
		hdmi_err("scdc read [ch0_ln0_valid] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_CH0_LN0_VALID, value);
	return true;
}

/* offset = 0x52,0x53 */
u8 dwqp_scdc_ddc_read_lane1_error_count(u16 *data)
{
	u8 value = 0;

	if (dwqp_scdc_read(SCDC_ERR_DET_1_L, 0x1, &value) != 0) {
		hdmi_err("scdc read [lane1_error_count_l] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_LANE1_ERROR_CNT_L, value);

	if (dwqp_scdc_read(SCDC_ERR_DET_1_H, 0x1, &value) != 0) {
		hdmi_err("scdc read [lane1_error_count_h] failed!!!\n");
		return false;
	}
	*data |= FIELD_GET(BIT_LANE1_ERROR_CNT_H, value) << 8;

	return true;
}

/* offset = 0x53, bit7 */
u8 dwqp_scdc_ddc_read_ch1_ln1_valid(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_ERR_DET_1_H, 0x1, &value) != 0) {
		hdmi_err("scdc read [ch1_ln1_valid] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_CH1_LN1_VALID, value);
	return true;
}

/* offset = 0x54,0x55 */
u8 dwqp_scdc_ddc_read_lane2_error_count(u16 *data)
{
	u8 value = 0;

	if (dwqp_scdc_read(SCDC_ERR_DET_2_L, 0x1, &value) != 0) {
		hdmi_err("scdc read [lane2_error_count_l] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_LANE2_ERROR_CNT_L, value);

	if (dwqp_scdc_read(SCDC_ERR_DET_2_H, 0x1, &value) != 0) {
		hdmi_err("scdc read [lane2_error_count_h] failed!!!\n");
		return false;
	}
	*data |= FIELD_GET(BIT_LANE2_ERROR_CNT_H, value) << 8;

	return true;
}

/* offset = 0x55, bit7 */
u8 dwqp_scdc_ddc_read_ch2_ln2_valid(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_ERR_DET_2_H, 0x1, &value) != 0) {
		hdmi_err("scdc read [ch2_ln2_valid] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_CH2_LN2_VALID, value);
	return true;
}

/* offset = 0x56 */
u8 dwqp_scdc_ddc_read_checksum_of_character_error_detection(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_ERR_DET_CHKSUM, 0x1, &value) != 0) {
		hdmi_err("scdc read [checksum_of_character_error_detection] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_CHECKSUM_ERR_COUNT, value);
	return true;
}

/* offset = 0x57,0x58 */
u8 dwqp_scdc_ddc_read_lane3_error_count(u16 *data)
{
	u8 value = 0;

	if (dwqp_scdc_read(SCDC_ERR_DET_3_L, 0x1, &value) != 0) {
		hdmi_err("scdc read [lane3_error_count_l] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_LANE3_ERROR_CNT_L, value);

	if (dwqp_scdc_read(SCDC_ERR_DET_3_H, 0x1, &value) != 0) {
		hdmi_err("scdc read [lane3_error_count_h] failed!!!\n");
		return false;
	}
	*data |= FIELD_GET(BIT_LANE3_ERROR_CNT_H, value) << 8;

	return true;
}

/* offset = 0x58, bit7 */
u8 dwqp_scdc_ddc_read_ch3_ln3_valid(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_ERR_DET_3_H, 0x1, &value) != 0) {
		hdmi_err("scdc read [ch3_ln3_valid] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_CH3_LN3_VALID, value);
	return true;
}

/* offset = 0x59,0x5a */
u8 dwqp_scdc_ddc_read_rscc_cnt(u8 *data)
{
	if (dwqp_scdc_read(SCDC_ERR_DET_RS_L, 2, data) != 0) {
		hdmi_err("scdc read reed solomon corrections counter failed!!!\n");
		return false;
	}

	return true;
}

/* offset = 0xc0, bit[6:0] */
u8 dwqp_scdc_ddc_set_test_read_request_delay(u8 delay)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_TEST_CFG_0, 1, &value) != 0) {
		hdmi_err("scdc read test read request failed!!!\n");
		return false;
	}

	value = FIELD_SET(value, BIT_TEST_READ_REQUEST_DELAY, delay);

	if (dwqp_scdc_write(SCDC_TEST_CFG_0, 1, &value) != 0) {
		hdmi_err("scdc write test read request delay %d failed!!!\n", delay);
		return false;
	}

	return true;
}

/* offset = 0xc0, bit7 */
u8 dwqp_scdc_ddc_test_read_request(u8 *data)
{
	u8 value = 0;
	if (dwqp_scdc_read(SCDC_TEST_CFG_0, 0x1, &value) != 0) {
		hdmi_err("scdc read [test_read_request] failed!!!\n");
		return false;
	}
	*data = FIELD_GET(BIT_TEST_READ_REQUEST, value);
	return true;
}

u8 dwqp_scdc_ddc_read_status0_flag(u8 *data)
{
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_0_OFFSET, 1, data) != 0) {
		hdmi_err("scdc read status flag_0 failed!!!\n");
		return false;
	}

	return true;
}

u8 dwqp_scdc_ddc_dw_read_ltp_request(u8 *data)
{
	if (dwqp_scdc_read(SCDC_STATUS_FLAG_1_OFFSET, 2, data) != 0) {
		hdmi_err("scdc read status flag_1 failed!!!\n");
		return false;
	}

	return true;
}

u8 dwqp_scdc_ddc_dw_read_update_flag(u8 *data)
{
	if (dwqp_scdc_read(SCDC_UPDATE_0_OFFSET, 2, data) != 0) {
		hdmi_err("scdc read update flag failed!!!\n");
		return false;
	}
	return true;
}

u8 dwqp_scdc_ddc_dw_clear_update_flags(u8 *data)
{
	if (dwqp_scdc_write(SCDC_UPDATE_0_OFFSET, 2, data) != 0) {
		hdmi_err("scdc write update flag failed!!!\n");
		return false;
	}
	return true;
}

u8 dwqp_scdc_ddc_clear_flt_update_flag(void)
{
	u8 data = BIT_FLT_UPDATE;
	if (dwqp_scdc_write(SCDC_UPDATE_0_OFFSET, 1, &data) != 0) {
		hdmi_err("scdc write clear flt update bit failed!!!\n");
		return false;
	}
	return true;
}

u8 dwqp_scdc_ddc_clear_source_test_update_flag(void)
{
	u8 data = BIT_SOURCE_TEST_UPDATE;
	if (dwqp_scdc_write(SCDC_UPDATE_0_OFFSET, 1, &data) != 0) {
		hdmi_err("scdc write clear source test flag bit failed!!!\n");
		return false;
	}
	return true;
}

u8 dwqp_scdc_ddc_read_test_config(u8 *data)
{
	if (dwqp_scdc_read(SCDC_SOURCE_CONFIG_OFFSET, 1, data) != 0) {
		hdmi_err("scdc read source test configuration request failed!!!\n");
		return false;
	}
	return true;
}

int dwqp_scdc_get_ced_cnt(void)
{
	u8 i, chk = 0, data[9] = {};

	if (!dwqp_scdc_ddc_read_character_error(data))
		return -1;

	for (i = 0; i < 9; i++)
		chk += data[i];

	hdmi_inf("SCDC CED:\n");
	hdmi_inf(" - CH0 is %s, count = 0x%02x%02x\n",
		(data[1] & BIT_CH0_LN0_VALID) ? "valid" : "unvalid", (data[1] & (u8)BIT_LANE0_ERROR_CNT_H), data[0]);
	hdmi_inf(" - CH1 is %s, count = 0x%02x%02x\n",
		(data[3] & BIT_CH1_LN1_VALID) ? "valid" : "unvalid", (data[3] & (u8)BIT_LANE1_ERROR_CNT_H), data[2]);
	hdmi_inf(" - CH2 is %s, count = 0x%02x%02x\n",
		(data[5] & BIT_CH2_LN2_VALID) ? "valid" : "unvalid", (data[5] & (u8)BIT_LANE2_ERROR_CNT_H), data[4]);
	hdmi_inf(" - CH3 is %s, count = 0x%02x%02x\n",
		(data[8] & BIT_CH3_LN3_VALID) ? "valid" : "unvalid", (data[8] & (u8)BIT_LANE3_ERROR_CNT_H), data[7]);

	return 0;
}

int dwqp_scdc_get_rscc_cnt(void)
{
	u8 data[2] = {};

	if (!dwqp_scdc_ddc_read_rscc_cnt(data))
		return 1;

	hdmi_inf("SCDC RSCC:\n");
	hdmi_inf(" - rscc is %s, count = 0x%02x%02x\n",
		(data[1] & BIT_RS_C_VALID) ? "valid" : "unvalid", (data[1] & (u8)BIT_RS_C_COUNT), data[0]);

	return 0;
}

int dwqp_scdc_get_status_flags(void)
{
	u8 status = 0x0;

	if (!dwqp_scdc_ddc_read_clock_detected(&status))
		return false;
	hdmi_inf("status flag: clock_detected: %s\n", status ? "detect" : "undetect");

	status = 0x0;
	if (!dwqp_scdc_ddc_read_cn0_ln0_locked(&status))
		return false;
	hdmi_inf("status flag: lane0 is %s\n", status ? "locked" : "unlocked");

	status = 0x0;
	if (!dwqp_scdc_ddc_read_cn1_ln1_locked(&status))
		return false;
	hdmi_inf("status flag: lane1 is %s\n", status ? "locked" : "unlocked");

	status = 0x0;
	if (!dwqp_scdc_ddc_read_cn2_ln2_locked(&status))
		return false;
	hdmi_inf("status flag: lane2 is %s\n", status ? "locked" : "unlocked");

	status = 0x0;
	if (!dwqp_scdc_ddc_read_lane3_locked(&status))
		return false;
	hdmi_inf("status flag: lane3 is %s\n", status ? "locked" : "unlocked");

	status = 0x0;
	if (!dwqp_scdc_ddc_read_flt_ready(&status))
		return false;
	hdmi_inf("status flag: flt is %s\n", status ? "ready" : "not_ready");

	status = 0x0;
	if (!dwqp_scdc_ddc_read_flt_ready(&status))
		return false;
	hdmi_inf("status flag: dsc decode is %s\n", status ? "failed" : "ok");

	return true;
}

int dwqp_scdc_get_update_flags(void)
{
	u8 data[2] = {};

	if (!dwqp_scdc_ddc_dw_read_update_flag(data))
		return 1;

	hdmi_inf("Upd_Flags: RSED=[%s] FLT_upd=[%s], FLT_start=[%s], SRC_test=[%s], RR_test=[%s], CED=[%s], Status=[%s]",
	       data[0] & BIT_RSED_UPDATE ? "Set" : "Clear",
	       data[0] & BIT_FLT_UPDATE ? "Set" : "Clear",
	       data[0] & BIT_FRL_START ? "Set" : "Clear",
	       data[0] & BIT_SOURCE_TEST_UPDATE ? "Set" : "Clear",
	       data[0] & BIT_RR_TEST ? "Set" : "Clear",
	       data[0] & BIT_CED_UPDATE ? "Set" : "Clear",
	       data[0] & BIT_STATUS_UPDATE ? "Set" : "Clear");

	return 0;
}

void dwqp_scdc_config_read_request(u8 enable)
{
	if (enable) {
		/* Enable Readrequest from the Tx controller */
		dwqp_scdc_hw_set_upd_flags_auto_clear(SHDMI_ENABLE);
		dwqp_scdc_hw_set_read_request(SHDMI_ENABLE);
		dwqp_scdc_ddc_set_rr_enable(SHDMI_ENABLE);
	} else {
		/* Disable ReadRequest on Tx controller */
		dwqp_scdc_ddc_set_rr_enable(SHDMI_DISABLE);
		dwqp_scdc_hw_set_read_request(SHDMI_DISABLE);
	}
}

void dwqp_scdc_config_upd_flags_disable(struct dwqp_hdmi_s *hdmi)
{
	struct shdmi_phy_funcs *phy_funcs = hdmi->funcs.phy_funcs;
	struct shdmi_sink_s *sink = hdmi->sink;

	if (!sink) {
		hdmi_err("[%s] sink is null!!!\n", __func__);
		return;
	}

	if (!sink->HdmiForum.mValid) {
		hdmi_err("sink edid unsupport hdmi forum block!\n");
		return;
	}

	if (!sink->HdmiForum.mSCDC_Present) {
		hdmi_err("sink edid unsupport scdc present!\n");
		return;
	}

	if (phy_funcs->phy_get_hpd_status) {
		if (phy_funcs->phy_get_hpd_status())
			dwqp_scdc_config_read_request(SHDMI_DISABLE);
	}

	dwqp_scdc_hw_set_read_request(SHDMI_DISABLE);
	dwqp_scdc_hw_set_poll_upd_flags(SHDMI_DISABLE);
	dwqp_scdc_hw_set_upd_flags_auto_clear(SHDMI_DISABLE);
}

void dwqp_scdc_config_upd_flags_enable(struct shdmi_sink_s *sink, u8 mode)
{
	if (!sink)
		return;

	if (!sink->HdmiForum.mValid) {
		hdmi_err("sink edid unsupport hdmi forum block!\n");
		return;
	}

	if (!sink->HdmiForum.mSCDC_Present) {
		hdmi_err("sink edid unsupport scdc present!\n");
		return;
	}

	if (sink->HdmiForum.mRR_Capable) {
		dwqp_scdc_config_read_request(SHDMI_ENABLE);
		hdmi_inf("sink support read request feature.\n");
		return;
	}

	hdmi_inf("sink unsupport read request feature.\n");
	if (mode == UPD_FLAGS_TIMER) {
		hdmi_inf("FIELD_SET update flags mode: timer\n");
		dwqp_scdc_hw_set_upd_flags_timer_period(250);
	}

	/* Enable Update Flags polling in the Tx controller */
	dwqp_scdc_hw_set_upd_flags_auto_clear(true);

	dwqp_scdc_hw_set_poll_upd_flags_mode(mode);

	dwqp_scdc_hw_set_poll_upd_flags(true);

	if (mode == UPD_FLAGS_CONT) {
		hdmi_inf("FIELD_SET update flags mode: continuous\n");
		dwqp_scdc_hw_enable_trigger_cont_upd_flags();
	}
}

void dwqp_scdc_config_upd_flags_resume(struct dwqp_hdmi_s *hdmi)
{
	struct shdmi_sink_s *sink = hdmi->sink;

	if (!sink)
		return;

	if (!sink->HdmiForum.mValid) {
		hdmi_err("sink edid unsupport hdmi forum block!\n");
		return;
	}

	if (!sink->HdmiForum.mSCDC_Present) {
		hdmi_err("sink edid unsupport scdc present!\n");
		return;
	}

	if (sink->HdmiForum.mRR_Capable) {
		hdmi_err("not resume poll update flag when sink support read request!\n");
		return;
	}

	if (dwqp_scdc_hw_get_poll_upd_flags_mode() == UPD_FLAGS_CONT) {
		hdmi_inf("resume to FIELD_SET poll update flags: trigger");
		dwqp_scdc_hw_enable_trigger_cont_upd_flags();
		return;
	}

	hdmi_inf("No need for Trigger");
}

void dwqp_scdc_config_lts3_start(struct dwqp_hdmi_s *hdmi)
{
	struct shdmi_sink_s *sink = hdmi->sink;

	if (!sink)
		return;

	if (!sink->HdmiForum.mValid) {
		hdmi_err("sink edid unsupport hdmi forum block!\n");
		return;
	}

	if (!sink->HdmiForum.mSCDC_Present) {
		hdmi_err("sink edid unsupport scdc present!\n");
		return;
	}

	dwqp_scdc_hw_set_upd_flags_auto_clear(false);

	if (sink->HdmiForum.mRR_Capable) {
		hdmi_inf("lts:3 enable read request\n");
		dwqp_scdc_config_read_request(true);
	} else {
		hdmi_inf("lts:3 enable poll update\n");
		dwqp_scdc_hw_set_poll_upd_flags(true);
	}
}

void dwqp_scdc_config_lts3_pause(struct dwqp_hdmi_s *hdmi)
{
	struct shdmi_sink_s *sink = hdmi->sink;

	if (!sink)
		return;

	if (!sink->HdmiForum.mValid) {
		hdmi_err("sink edid unsupport hdmi forum block!\n");
		return;
	}

	if (!sink->HdmiForum.mSCDC_Present) {
		hdmi_err("sink edid unsupport scdc present!\n");
		return;
	}

	if (sink->HdmiForum.mRR_Capable) {
		hdmi_err("not resume poll update flag when sink support read request!\n");
		return;
	}

	dwqp_scdc_hw_set_poll_upd_flags(false);
}

void dwqp_scdc_config_lts3_resume(struct dwqp_hdmi_s *hdmi)
{
	struct shdmi_sink_s *sink = hdmi->sink;

	if (!sink)
		return;

	if (!sink->HdmiForum.mValid) {
		hdmi_err("sink edid unsupport hdmi forum block!\n");
		return;
	}

	if (!sink->HdmiForum.mSCDC_Present) {
		hdmi_err("sink edid unsupport scdc present!\n");
		return;
	}

	if (sink->HdmiForum.mRR_Capable) {
		hdmi_err("not resume poll update flag when sink support read request!\n");
		return;
	}

	dwqp_scdc_hw_set_poll_upd_flags(true);
}

s8 dwqp_scdc_config(void)
{
	struct shdmi_sink_s *sink = dwqp_get_sink_cap();
	struct dwqp_video_s *video = dwqp_get_video();
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	u8 sink_scdc = sunxi_sink_support_scdc(sink);
	u8 ratio = 0, scramble = 0;
	u8 pre_ratio = 0, pre_scramble = 0;

	/* frl mode */
	if (video->mLink != eDWQP_LINK_MODE_TMDS) {
		dwqp_scdc_config_upd_flags_enable(sink, UPD_FLAGS_TIMER);
		hdmi_inf("link mode is frl, not config scramble and clock ratio.\n");
		return 0;
	}

	if (!sink_scdc) {
		dwqp_scdc_hw_set_scrambler(SHDMI_DISABLE);
		hdmi_inf("dwqp scdc disabled hw scramble when sink unsupport scdc.\n");
		return 0;
	}

	/* tmds mode */
	ratio = (ctrl->link_clock > 340000) ? SHDMI_ENABLE : SHDMI_DISABLE;
	scramble = (ctrl->link_clock > 340000) ? SHDMI_ENABLE : SHDMI_DISABLE;
	hdmi_inf("dwqp scdc config scramble: %d, tmds ratio: %d\n", scramble, ratio);

	pre_scramble = dwqp_scdc_hw_get_scrambler();
	if (scramble != pre_scramble) {
		hdmi_inf("dwqp scdc config scramble %d -> %d\n", pre_scramble, scramble);
		dwqp_scdc_ddc_set_scrambling_enable(scramble);
		dwqp_scdc_hw_set_scrambler((unsigned int)scramble);
	}

	dwqp_scdc_ddc_read_tmds_clock_ratio(&pre_ratio);
	if (ratio != pre_ratio) {
		hdmi_inf("dwqp scdc config tmds clock ratio %d -> %d\n", pre_ratio, ratio);
		dwqp_scdc_ddc_set_tmds_clock_ratio(ratio);
	}

	dwqp_scdc_ddc_set_frl_rate(eDWQP_LINK_MODE_TMDS);
	dwqp_scdc_ddc_set_ffe_level(0x0);
	hdmi_inf("dwqp scdc copnfig done\n\n");
	return 0;
}

void dwqp_scdc_handle_update_flag(struct dwqp_hdmi_s *hdmi)
{
	unsigned int flags = 0;

	if (!hdmi)
		return;

	flags = dwqp_scdc_hw_get_update_flags();

	if (flags & BIT_CED_UPDATE) {
		if (dwqp_scdc_get_ced_cnt())
			hdmi_err("%s: Failed to read CED counters while checking update flags", __func__);
	}

	if (flags & BIT_RSED_UPDATE) {
		if (dwqp_scdc_get_rscc_cnt())
			hdmi_err("%s: Failed to read RSED counters while checking update flags", __func__);
	}

	if (flags & BIT_STATUS_UPDATE) {
		if (!dwqp_scdc_get_status_flags())
			hdmi_err("%s: Failed to read Status flags while checking update flags", __func__);
	}

	if (flags & BIT_FLT_UPDATE) {
		if (hdmi->user_cfg.video.mLink != eDWQP_LINK_MODE_TMDS && dwqp_mc_check_support(eDWQP_SUPPORT_FRL)) {
			hdmi_inf("scdc FLT_UPDATE - sink requesting frl link retraining");
			/* Make sure settings from user are the same as the Hardware
			 * but ensure that the link training will be performed */
			dwqp_avp_save_params(&hdmi->save_cfg, &hdmi->user_cfg);

			hdmi->user_cfg.video.mLink = eDWQP_LINK_MODE_TMDS;
			dwqp_avp_reconfig_apply();
		} else {
			hdmi_inf("%s: FLT_UPDATE ignored", __func__);
		}
	}
}

u8 dwqp_scdc_check_interrupt(void)
{
	unsigned int state = 0;
	unsigned int check_flags = 0;

	/* read scdc status */
	state = dwqp_irq_state_read(eDWQP_MU_INT1);

	/* clean scdc status */
	dwqp_irq_clear_all(eDWQP_MU_INT1, 0xFFFFFFFF);

	if (!state && (state & MU_INT1_ALL_MASK))
		return 0;

	if (state & MU_INT1_I2CM_DONE_MASK)
		hdmi_inf("%s: I2CM Done", __func__);

	if (state & MU_INT1_I2CM_RR_MASK)
		hdmi_inf("%s: I2CM Read Request Received", __func__);

	if (state & MU_INT1_I2CM_NACK_RCVD_MASK)
		hdmi_inf("%s: I2CM NACK Received", __func__);

	if (state & MU_INT1_SCDC_UPD_FLAGS_RD_MASK) {
		hdmi_inf("%s: SCDC Update Flags Read", __func__);
		check_flags = 1;
	}

	if (state & MU_INT1_SCDC_UPD_FLAGS_CHG_MASK) {
		hdmi_inf("%s: SCDC Update Flags Change", __func__);
		check_flags = 1;
	}

	if (state & MU_INT1_SCDC_UPD_FLAGS_CLR_MASK)
		hdmi_inf("%s: SCDC Update Flags Clear", __func__);

	if (state & MU_INT1_SCDC_RR_REPLY_STOP_MASK)
		hdmi_inf("%s: SCDC Read Request Stop", __func__);

	if (state & MU_INT1_SCDC_NACK_RCVD_MASK)
		hdmi_inf("%s: SCDC NACK Received", __func__);

	return check_flags;
}

u8 dwqp_scdc_readb(u8 offset)
{
	int ret = 0;
	u8 data = 0x0;

	ret = dwqp_ddc_read(SCDC_SLAVE_ADDR, 0, 0, offset, 0x1, &data);
	if (ret != 0) {
		hdmi_err("dwqp scdc read 0x%x failed!\n", offset);
		return 0x0;
	}
	return data;
}

void dwqp_scdc_writeb(u8 offset, u8 data)
{
	int ret = 0;

	ret = dwqp_ddc_write(SCDC_SLAVE_ADDR, offset, 0x1, &data);
	if (ret != 0)
		hdmi_err("dwqp scdc write addr 0x%x = 0x%x failed", offset, data);
}

int dwqp_scdc_info_dump(void)
{
	u8 poll, mode;
	unsigned int time;

	if (dwqp_scdc_hw_check_poll_upd_flags()) {
		poll = true;
		mode = dwqp_scdc_hw_get_poll_upd_flags_mode();
		if (mode == UPD_FLAGS_TIMER)
			time = dwqp_scdc_hw_get_upd_flags_timer_period();
	} else {
		poll = false;
	}

	printk("\n[scdc info]\n");
	printk(" - scrambler    : %s\n", dwqp_scdc_hw_get_scrambler() ? "on" : "off");
	printk(" - read request : %s\n", dwqp_scdc_hw_get_read_request() ? "on" : "off");
	if (poll) {
		if (mode != UPD_FLAGS_TIMER)
			printk(" - update flags: %s\n", mode == UPD_FLAGS_CONT ? "CONTINUOUS" : "VIDEOFIELD");
		else
			printk(" - update flags timer: %ums\n", time);
	} else {
		printk(" - update flags : off\n");
	}

	return 0;
}