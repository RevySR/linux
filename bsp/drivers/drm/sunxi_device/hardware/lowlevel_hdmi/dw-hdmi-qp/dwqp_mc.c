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
#include <linux/delay.h>

#include "dwqp_i2cm.h"
#include "dwqp_mc.h"

struct dwqp_irq_vector_s {
	enum dwqp_mu_int_e index;
	uint32_t status_reg;
	uint32_t mask_reg;
	uint32_t clear_reg;
	uint32_t force_reg;
};

struct dwqp_sw_rst_s {
	enum dwqp_mu_swrst_e index;
	u32 mask;
};

struct dwqp_support_s {
	enum dwqp_mu_support_e index;
	u32 mask;
};

static struct dwqp_irq_vector_s irq_vec[] = {
	{eDWQP_MU_INT0,   MU_INT0_STATUS,   MU_INT0_MASK,   MU_INT0_CLEAR,   MU_INT0_FORCE},
	{eDWQP_MU_INT1,   MU_INT1_STATUS,   MU_INT1_MASK,   MU_INT1_CLEAR,   MU_INT1_FORCE},
	{eDWQP_AVP_INT0,  AVP_INT0_STATUS,  AVP_INT0_MASK,  AVP_INT0_CLEAR,  AVP_INT0_FORCE},
	{eDWQP_AVP_INT1,  AVP_INT1_STATUS,  AVP_INT1_MASK,  AVP_INT1_CLEAR,  AVP_INT1_FORCE},
	{eDWQP_AVP_INT2,  AVP_INT2_STATUS,  AVP_INT2_MASK,  AVP_INT2_CLEAR,  AVP_INT2_FORCE},
	{eDWQP_AVP_INT3,  AVP_INT3_STATUS,  AVP_INT3_MASK,  AVP_INT3_CLEAR,  AVP_INT3_FORCE},
	{eDWQP_AVP_INT4,  AVP_INT4_STATUS,  AVP_INT4_MASK,  AVP_INT4_CLEAR,  AVP_INT4_FORCE},
	{eDWQP_AVP_INT5,  AVP_INT5_STATUS,  AVP_INT5_MASK,  AVP_INT5_CLEAR,  AVP_INT5_FORCE},
	{eDWQP_AVP_INT6,  AVP_INT6_STATUS,  AVP_INT6_MASK,  AVP_INT6_CLEAR,  AVP_INT6_FORCE},
	{eDWQP_CEC_INT0,  CEC_INT_STATUS,   CEC_INT_MASK,   CEC_INT_CLEAR,   CEC_INT_FORCE},
	{0, 0, 0},
};

struct dwqp_sw_rst_s dwqp_swrst_tab[] = {
	{eDWQP_SWRST_MASTER,                      MU_SWRSTREQ_MASTER_MASK},
	{eDWQP_SWRST_MASTER_NORB,                 MU_SWRSTREQ_MASTER_NORB_MASK},
	{eDWQP_SWRST_AVP,                         MU_SWRSTREQ_AVP_MASK},
	{eDWQP_SWRST_AVP_DATAPATH,                MU_SWRSTREQ_AVP_DATAPATH_MASK},
	{eDWQP_SWRST_AVP_DATAPATH_VIDEO,          MU_SWRSTREQ_AVP_DATAPATH_VIDEO_MASK},
	{eDWQP_SWRST_AVP_DATAPATH_HDCPKEY,        MU_SWRSTREQ_AVP_DATAPATH_HDCP_KEY_MASK},
	{eDWQP_SWRST_AVP_DATAPATH_PACKET,         MU_SWRSTREQ_AVP_DATAPATH_PACKET_MASK},
	{eDWQP_SWRST_AVP_DATAPATH_PACKET_AUDIO,   MU_SWRSTREQ_AVP_DATAPATH_PACKET_AUDIO_MASK},
	{eDWQP_SWRST_AVP_DATAPATH_PACKET_METADATA, MU_SWRSTREQ_AVP_DATAPATH_PACKET_METADATA_MASK},
	{eDWQP_SWRST_I2CM,                         MU_SWRSTREQ_I2C_MASK},
	{eDWQP_SWRST_CEC,                          MU_SWRSTREQ_CEC_MASK},
	{eDWQP_SWRST_CEC_CTRL,                     MU_SWRSTREQ_CEC_CTRL_MASK},
};

struct dwqp_support_s dwqp_support_tab[] = {
	{eDWQP_SUPPORT_AVP, CONFIG_REG_AVP_MASK},
	{eDWQP_SUPPORT_PIXELRP, CONFIG_REG_PR_MASK},
	{eDWQP_SUPPORT_HDCP14, CONFIG_REG_HDCP14_MASK},
	{eDWQP_SUPPORT_HDCP14_DKSET, CONFIG_REG_HDCP14_DKSET_MASK},
	{eDWQP_SUPPORT_HDCP14_SHACAL, CONFIG_REG_HDCP_SW_SHA1_MASK},
	{eDWQP_SUPPORT_FRL, CONFIG_REG_FRL_MASK},
	{eDWQP_SUPPORT_EEMP, CONFIG_REG_EEMP_MASK},
	{eDWQP_SUPPORT_VTEM, CONFIG_REG_VTEM_MASK},
	{eDWQP_SUPPORT_CVTEM, CONFIG_REG_CVTEM_MASK},
	{eDWQP_SUPPORT_AUDIO_3D, CONFIG_REG_AUD_3D_MASK},
	{eDWQP_SUPPORT_AUDIO_HBR, CONFIG_REG_AUD_HBR_MASK},
	{eDWQP_SUPPORT_AUDIO_MS, CONFIG_REG_AUD_MS_MASK},
	{eDWQP_SUPPORT_AUDIO_UD, CONFIG_REG_AUD_UD_MASK},
	{eDWQP_SUPPORT_EARCRX, CONFIG_REG_EARCRX_MASK},
	{eDWQP_SUPPORT_CEC, CONFIG_REG_CEC_MASK},
};

void dwqp_mc_config_basetimer(void)
{
	dwqp_mask_writel(MU_TIMER_BASE_CONFIG,
			MU_TIMER_BASE_CONFIG_TIMER_BASE_MASK, DWQP_REFCLK);
}

u32 dwqp_mc_get_refclk(void)
{
	return dwqp_mask_readl(MU_TIMER_BASE_CONFIG, MU_TIMER_BASE_CONFIG_TIMER_BASE_MASK);
}

void dwqp_mc_get_core_id(unsigned char *ptr)
{
	int i = 0;

	if (IS_ERR_OR_NULL(ptr))
		return;

	for (i = 0; i < 4; i++)
		*ptr++ = dwqp_mask_readl(DWQP_CORE_ID, (0xFF000000 >> (i * 8)));
}

void dwqp_mc_get_ver_num(unsigned char *ptr)
{
	int i = 0;

	if (IS_ERR_OR_NULL(ptr))
		return;

	for (i = 0; i < 4; i++)
	    *ptr++ = dwqp_mask_readl(VER_NUMBER, (0xFF000000 >> (i * 8)));
}

void dwqp_mc_get_ver_type(unsigned char *ptr)
{
	int i = 0;

	if (IS_ERR_OR_NULL(ptr))
		return;

	for (i = 0; i < 4; i++)
	    *ptr++ = dwqp_mask_readl(VER_TYPE, (0xFF000000 >> (i * 8)));
}

int dwqp_mc_swrst(enum dwqp_mu_swrst_e idx)
{
	u8 i = 0;

	for (i = 0; i < ARRAY_SIZE(dwqp_swrst_tab); i++) {
		if (dwqp_swrst_tab[i].index == idx) {
			dwqp_mask_writel(MU_SWRSTREQ, dwqp_swrst_tab[i].mask, 0x1);
			hdmi_trace("dwqp mc software reset index %d done\n", idx);
			return 0;
		}
	}

	hdmi_wrn("dwqp mc software reset unsupport index %d\n", idx);
	return -1;
}

u8 dwqp_mc_check_support(enum dwqp_mu_support_e idx)
{
	u8 i = 0, ret = 0;

	for (i = 0; i < ARRAY_SIZE(dwqp_support_tab); i++) {
		if (dwqp_support_tab[i].index == idx) {
			ret = dwqp_mask_readl(CONFIG_REG, dwqp_support_tab[i].mask);
			hdmi_trace("dwqp mc check index %d is %s\n", idx, ret ? "support" : "unsupport");
			return ret;
		}
	}

	hdmi_wrn("dwqp mc check unsupport index %d\n", idx);
	return 0;
}

u32 dwqp_irq_state_read(enum dwqp_mu_int_e idx)
{
	u8 i = 0;

	for (i = 0; i < ARRAY_SIZE(irq_vec); i++) {
		if (irq_vec[i].index == idx)
			return dwqp_mask_readl(irq_vec[i].status_reg, MU_INT_STATUS_ALL_MASK);
	}

	hdmi_wrn("dwqp irq unsupport read index %d status\n", idx);
	return 0;
}

int dwqp_irq_force(enum dwqp_mu_int_e idx, u8 mask)
{
	u8 i = 0;

	for (i = 0; i < ARRAY_SIZE(irq_vec); i++) {
		if (irq_vec[i].index == idx) {
			dwqp_mask_writel(irq_vec[i].force_reg, mask, 0x1);
			hdmi_trace("dwqp irq %d force mask %d\n", idx, mask);
			return 0;
		}
	}

	hdmi_err("dwqp unsupport force irq %d\n", idx);
	return -1;
}

int dwqp_irq_clear_all(enum dwqp_mu_int_e idx, u32 value)
{
	int i = 0;

	for (i = 0; irq_vec[i].index != 0; i++) {
		if (irq_vec[i].index == idx) {
			dwqp_mask_writel(irq_vec[i].clear_reg, MU_INT_CLEAR_ALL_MASK, value);
			return 0;
		}
	}

	hdmi_err("dwqp irq unsupport clear irq %d\n", idx);
	return -1;
}

int dwqp_irq_clear_bit(enum dwqp_mu_int_e idx, u32 mask)
{
	int i = 0;

	for (i = 0; irq_vec[i].index != 0; i++) {
		if (irq_vec[i].index == idx) {
			dwqp_mask_writel(irq_vec[i].clear_reg, mask, 0x1);
			return 0;
		}
	}

	hdmi_err("dwqp irq unsupport clear irq %d\n", idx);
	return -1;
}

int dwqp_irq_set_mask(enum dwqp_mu_int_e idx, u32 value)
{
	int i = 0;
	for (i = 0; irq_vec[i].index != 0; i++) {
		if (irq_vec[i].index == idx) {
			dwqp_mask_writel(irq_vec[i].mask_reg, MU_INT_MASK_ALL_MASK, value);
			return 0;
		}
	}

	hdmi_err("dwqp irq unsupport mask irq %d\n", idx);
	return -1;
}

void dwqp_irq_mute_all(void)
{
	hdmi_inf("dwqp irq mute all module.\n");
	dwqp_irq_set_mask(eDWQP_MU_INT0, 0x0);
	dwqp_irq_set_mask(eDWQP_MU_INT1, 0x0);
	dwqp_irq_set_mask(eDWQP_AVP_INT0, 0x0);
	dwqp_irq_set_mask(eDWQP_AVP_INT1, 0x0);
	dwqp_irq_set_mask(eDWQP_AVP_INT2, 0x0);
	dwqp_irq_set_mask(eDWQP_AVP_INT3, 0x0);
	dwqp_irq_set_mask(eDWQP_AVP_INT4, 0x0);
	dwqp_irq_set_mask(eDWQP_AVP_INT5, 0x0);
	dwqp_irq_set_mask(eDWQP_AVP_INT6, 0x0);
	dwqp_irq_set_mask(eDWQP_CEC_INT0, 0x0);
}

void dwqp_irq_unmute_all(void)
{
	/**
	 * if need use irq, you need enable DWQP_HDMI_USE_IRQ, and config irq unmask.
	 * Note: Do not enable it unconditionally.
	 */
#define DWQP_HDMI_USE_IRQ	(0)

#if DWQP_HDMI_USE_IRQ
	dwqp_irq_set_mask(eDWQP_MU_INT0, 0xFFFFFFFF);
	dwqp_irq_set_mask(eDWQP_MU_INT1, 0xFFFFFA00);
	dwqp_irq_set_mask(eDWQP_AVP_INT0, 0xFFFFFFFF);
	dwqp_irq_set_mask(eDWQP_AVP_INT1, 0xFFFFFFFF);
	dwqp_irq_set_mask(eDWQP_AVP_INT2, 0xFFFFFFFF);
	dwqp_irq_set_mask(eDWQP_AVP_INT3, 0x000F8000);
	dwqp_irq_set_mask(eDWQP_AVP_INT4, 0xFFFFFFFF);
	dwqp_irq_set_mask(eDWQP_AVP_INT5, 0xFFFFFFFF);
	dwqp_irq_set_mask(eDWQP_AVP_INT6, 0xFFFFFFFF);
	dwqp_irq_set_mask(eDWQP_CEC_INT0, 0x00001C3F);
	hdmi_inf("dwqp mc set irq un-mute.\n");
#endif
}

u32 dwqp_mc_get_flt_state(void)
{
	u32 state = dwqp_irq_state_read(eDWQP_MU_INT1);

	dwqp_irq_clear_bit(eDWQP_MU_INT1, MU_INT1_FLT_EXIT_TO_LTSL_MASK);
	dwqp_irq_clear_bit(eDWQP_MU_INT1, MU_INT1_FLT_EXIT_TO_LTSP_MASK);
	dwqp_irq_clear_bit(eDWQP_MU_INT1, MU_INT1_FLT_EXIT_TO_LTS4_MASK);

	return (state & MU_INT1_FLT_ALL_MASK);
}

u32 dwqp_mc_get_update_flags_change(void)
{
	u32 state = dwqp_irq_state_read(eDWQP_MU_INT1);

	dwqp_irq_clear_bit(eDWQP_MU_INT1, MU_INT1_SCDC_UPD_FLAGS_CHG_MASK);

	return (state & MU_INT1_SCDC_UPD_FLAGS_CHG_MASK);
}

int dwqp_mc_wait_avp_clock_lock(void)
{
	int tries = 100;
	bool ready = false;
	unsigned int cmu_lock = 0;
//	struct dwqp_hdmi_ctrl_s *hdmi_ctrl = dwqp_get_hdmi_ctrl();

	while (!ready && tries) {
		udelay(1000);
		cmu_lock = dwqp_mask_readl(MU_CMU_STATUS, MU_CMU_STATUS_ALL_MASK);
		hdmi_trace("dwqp check lock value: 0x%x\n", cmu_lock);
		if (cmu_lock & MU_CMU_STATUS_IPICLK_OFF_MASK)
			ready = false;
		else if (!(cmu_lock & MU_CMU_STATUS_IPICLK_LOCK_MASK))
			ready = false;
		else if (cmu_lock & MU_CMU_STATUS_VIDQPCLK_OFF_MASK)
			ready = false;
		else if (!(cmu_lock & MU_CMU_STATUS_VIDQPCLK_LOCK_MASK))
			ready = false;
		else if (cmu_lock & MU_CMU_STATUS_LINKQPCLK_OFF_MASK)
			ready = false;
		else if (!(cmu_lock & MU_CMU_STATUS_LINKQPCLK_LOCK_MASK))
			ready = false;
/* temp mask, need check
		else if (hdmi_ctrl->audio_on) {
			if (cmu_lock & MU_CMU_STATUS_AUDCLK_OFF_MASK)
				ready = false;
			else if (!(cmu_lock & MU_CMU_STATUS_AUDCLK_LOCK_MASK))
				ready = false;
			else
				ready = true;
		}
*/
		else
			ready = true;

		tries--;
	}
	return tries;
}

int dwqp_mc_wait_linkqp_clock_lock(void)
{
	int retry = 10;
	u32 state = 0;

	do {
		mdelay(1);
		state = dwqp_mask_readl(MU_CMU_STATUS, MU_CMU_STATUS_ALL_MASK);
		if (!(state & MU_CMU_STATUS_LINKQPCLK_OFF_MASK) &&
					(state & MU_CMU_STATUS_LINKQPCLK_LOCK_MASK))
			return retry;
	} while (retry--);

	return 0;
}

void dwqp_mc_config_all_module(u8 status)
{
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();

	hdmi_trace("dwqp set module %s\n", status ? "enable" : "disable");
	/* only config clk margin when enable */
	if (status) {
		dwqp_mask_writel(MU_CMU_CONFIG1,
			MU_CMU_CONFIG1_IPICLK_MARGIN_MASK, 0x2);
		dwqp_mask_writel(MU_CMU_CONFIG1,
			MU_CMU_CONFIG1_VIDQPCLK_MARGIN_MASK, 0x2);
		dwqp_mask_writel(MU_CMU_CONFIG2,
			MU_CMU_CONFIG2_LINKQPCLK_MARGIN_MASK, 0x2);
	}

	/* control avp */
	dwqp_mask_writel(MU_SWDIS,
		MU_SWDIS_AVP_MASK, status ? 0x0 : 0x1);

	/* control avp datapath */
	dwqp_mask_writel(MU_SWDIS,
		MU_SWDIS_AVP_DATAPATH_MASK, status ? 0x0 : 0x1);

	/* control video */
	dwqp_mask_writel(MU_SWDIS, MU_SWDIS_AVP_DATAPATH_VIDEO_MASK,
		status ? (ctrl->link_mode == eDWQP_HDMI_FRL ? 0x1 : 0x0) : 0x1);
	/* control frl */
	dwqp_mask_writel(MU_SWDIS, MU_SWDIS_AVP_DATAPATH_FRL_MASK,
		status ? (ctrl->link_mode == eDWQP_HDMI_FRL ? 0x0 : 0x1) : 0x1);

	/* control tmds */
	dwqp_mask_writel(MU_SWDIS, MU_SWDIS_AVP_DATAPATH_TMDS_MASK,
		status ? (ctrl->link_mode == eDWQP_HDMI_FRL ? 0x1 : 0x0) : 0x1);

	/* control packet */
	dwqp_mask_writel(MU_SWDIS, MU_SWDIS_AVP_DATAPATH_PACKET_MASK,
		status ? 0x0 : 0x1);

	/* control packet audio */
	dwqp_mask_writel(MU_SWDIS, MU_SWDIS_AVP_DATAPATH_PACKET_AUDIO_MASK,
		status ? (ctrl->audio_on ? 0x0 : 0x1) : 0x1);

	/* control packet audio metadata */
	dwqp_mask_writel(MU_SWDIS,
		MU_SWDIS_AVP_DATAPATH_PACKET_METADATA_MASK, status ? 0x0 : 0x1);

	/* control i2c */
	dwqp_mask_writel(MU_SWDIS,
		MU_SWDIS_I2C_MASK, status ? 0x0 : 0x1);
}

/**
 * @mode: 1 - frl mode; 0 - tmds mode
*/
void dwqp_mc_config_datapath(u8 mode)
{
	dwqp_mask_writel(MU_SWDIS, MU_SWDIS_AVP_DATAPATH_FRL_MASK, mode ? 0x0 : 0x1);

	dwqp_mask_writel(MU_SWDIS, MU_SWDIS_AVP_DATAPATH_TMDS_MASK, mode ? 0x1 : 0x0);

	dwqp_mask_writel(MU_SWDIS, MU_SWDIS_AVP_DATAPATH_VIDEO_MASK, mode ? 0x1 : 0x0);
}

void dwqp_mc_enable_cec(u8 enable)
{
	dwqp_mask_writel(MU_SWDIS, MU_SWDIS_CEC_MASK, enable ? 0 : 1);
	dwqp_mask_writel(MU_SWDIS, MU_SWDIS_CEC_CTRL_MASK, enable ? 0 : 1);
}

ssize_t dwqp_mc_dump(char *buf)
{
	ssize_t n = 0;
	u32 value = 0;
	u32 rst_val = 0;

	value = dwqp_readl(MU_SWDIS);
	if (value != 0) {
		n += sprintf(buf + n, "\n[dwqp disable]\n");
		n += sprintf(buf + n, "|  name | i2c | md | audio | packet | tmds | frl | video | path | avp |\n");
		n += sprintf(buf + n, "|-------+-----+----+-------+--------+------+-----+-------+------+-----|\n");
		n += sprintf(buf + n, "| state |  %s  |  %s |   %s   |   %s    |   %s  |  %s  |   %s   |   %s  |  %s  |\n",
			value & MU_SWDIS_I2C_MASK ? "Y" : "N",
			value & MU_SWDIS_AVP_DATAPATH_PACKET_METADATA_MASK ? "Y" : "N",
			value & MU_SWDIS_AVP_DATAPATH_PACKET_AUDIO_MASK ? "Y" : "N",
			value & MU_SWDIS_AVP_DATAPATH_PACKET_MASK ? "Y" : "N",
			value & MU_SWDIS_AVP_DATAPATH_TMDS_MASK ? "Y" : "N",
			value & MU_SWDIS_AVP_DATAPATH_FRL_MASK ? "Y" : "N",
			value & MU_SWDIS_AVP_DATAPATH_VIDEO_MASK ? "Y" : "N",
			value & MU_SWDIS_AVP_DATAPATH_MASK ? "Y" : "N",
			value & MU_SWDIS_AVP_MASK ? "Y" : "N");
	}

	rst_val = dwqp_readl(MU_RSTMGR_STS2);
	value = dwqp_readl(MU_CMU_STATUS);
	n += sprintf(buf + n, "\n[dwqp cmu]\n");
	n += sprintf(buf + n, "|  name | cmu |         audio clock         |          link clock         |         video clock         | refer clock | i2c scl |\n");
	n += sprintf(buf + n, "|-------+-----+-----------+--------+--------+-----------+--------+--------+-----------+--------+--------+-------------+---------|\n");
	n += sprintf(buf + n, "| state | %-3s | %-3s - %-3s | %-6s | %-6u | %-3s - %-3s | %-6s | %-6u | %-3s - %-3s | %-6s | %-6u |   %-3dMHz    |  %-3dKhz |\n",
		dwqp_mask_readl(MU_CMU_CONFIG0, MU_CMU_CONFIG0_CMU_EN_MASK) == SHDMI_ENABLE ? "on" : "off",
		value & MU_CMU_STATUS_AUDCLK_OFF_MASK ? "off" : "on",
		rst_val & MU_RSTMGR_STS2_AUDCLK_OVR_STAT_MASK ? "on" : "off",
		value & MU_CMU_STATUS_AUDCLK_LOCK_MASK ? "lock" : "unlock",
		dwqp_mask_readl(MU_CMU_AUDCLK_FREQ, MU_CMU_AUDCLK_FREQ_MASK),
		value & MU_CMU_STATUS_LINKQPCLK_OFF_MASK ? "off" : "on",
		rst_val & MU_RSTMGR_STS2_LINKQP_OVR_STAT_MASK ? "on" : "off",
		value & MU_CMU_STATUS_LINKQPCLK_LOCK_MASK ? "lock" : "unlock",
		dwqp_mask_readl(MU_CMU_LINKQPCLK_FREQ, MU_CMU_LINKQPCLK_FREQ_MASK) * 4,
		value & MU_CMU_STATUS_VIDQPCLK_OFF_MASK ? "off" : "on",
		rst_val & MU_RSTMGR_STS2_VIDQPCLK_OVR_STAT_MASK ? "on" : "off",
		value & MU_CMU_STATUS_LINKQPCLK_LOCK_MASK ? "lock" : "unlock",
		dwqp_mask_readl(MU_CMU_VIDQPCLK_FREQ, MU_CMU_VIDQPCLK_FREQ_MASK) * 4,
		(dwqp_mc_get_refclk() / 1000000), dwqp_i2cm_get_rate());

	return n;
}
