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
#include <linux/io.h>

#include "dwqp_avp.h"
#include "dwqp_i2cm.h"
#include "dwqp_scdc.h"
#include "dwqp_hdcp.h"
#include "dwqp_hdcp2x.h"
#include "dwqp_mc.h"
#include "dwqp_phy.h"
#include "dwqp_fc.h"
#include "dwqp_cec.h"
#include "phy_inno.h"
#include "phy_aw.h"
#include "dwqp_dev.h"

static struct dwqp_hdmi_s *hdmi;

struct dwqp_plat {
	u32 plat_id;
	unsigned int  esm_offset;
	bool inter_phypll;
	struct shdmi_phy_funcs phy_func;
};

struct dwqp_plat plat_sun55iw7 = {
	.plat_id     = eHDMI_SUN55IW7P1,
	.phy_func.phy_init   = aw_phy_init,
	.phy_func.phy_disconfig = aw_phy_disconfig,
	.phy_func.phy_config = aw_phy_config,
	.phy_func.phy_read   = aw_phy_read,
	.phy_func.phy_write  = aw_phy_write,
	.phy_func.phy_dump   = aw_phy_dump,
	.phy_func.phy_get_hpd_status = aw_phy_get_hpd,
	.phy_func.phy_set_hpd_rxsense = aw_phy_set_hpdrxsense,
};

static struct dwqp_plat *hdmiphy_plat[] = {
	&plat_sun55iw7
};

u32 dwqp_readb(u32 addr)
{
	return (u32)readb((volatile void __iomem *)(hdmi->ctrl_addr + addr));
}

void dwqp_writeb(u32 addr, u32 data)
{
	writeb((u8)data, (volatile void __iomem *)(hdmi->ctrl_addr + addr));
}

u32 dwqp_mask_readb(u32 addr, u32 mask)
{
	return (dwqp_readb(addr) & mask) >> ((u8)ffs(mask) - 1);
}

void dwqp_mask_writeb(u32 addr, u32 mask, u32 data)
{
	u8 temp = dwqp_readb(addr);

	temp &= ~(mask);
	temp |= (mask & (data << ((u8)ffs(mask) - 1)));
	dwqp_writeb(addr, temp);
}

u32 dwqp_readl(u32 addr)
{
	return (u32)readl((volatile void __iomem *)(hdmi->ctrl_addr + (addr - (addr % 4))));
}

void dwqp_writel(u32 addr, u32 data)
{
	writel(data, (volatile void __iomem *)(hdmi->ctrl_addr + (addr - (addr % 4))));
}

u32 dwqp_mask_readl(u32 addr, u32 mask)
{
	return (dwqp_readl(addr) & mask) >> ((u32)ffs(mask) - 1);
}

void dwqp_mask_writel(u32 addr, u32 mask, u32 data)
{
	u32 temp = dwqp_readl(addr);

	temp &= ~(mask);
	temp |= (mask & (data << ((u32)ffs(mask) - 1)));
	dwqp_writel(addr, (u32)temp);
}

struct dwqp_hdmi_s *dwqp_get_hdmi(void)
{
	return hdmi;
}

struct dwqp_hdmi_ctrl_s *dwqp_get_hdmi_ctrl(void)
{
	return &hdmi->ctrl;
}

struct dwqp_video_s *dwqp_get_video(void)
{
	return &hdmi->user_cfg.video;
}

struct dwqp_video_s *dwqp_get_svideo(void)
{
	return &hdmi->save_cfg.video;
}

struct dwqp_audio_s *dwqp_get_audio(void)
{
	return &hdmi->user_cfg.audio;
}

struct dwqp_audio_s *dwqp_get_saudio(void)
{
	return &hdmi->save_cfg.audio;
}

struct dwqp_i2cm_s *dwqp_get_i2cm(void)
{
	return &hdmi->dev_i2c;
}

struct dwqp_hdcp_s *dwqp_get_hdcp(void)
{
	return &hdmi->dev_hdcp;
}

struct dwqp_packet_s *dwqp_get_packet(void)
{
	return &hdmi->user_cfg.packet;
}

struct shdmi_sink_s *dwqp_get_sink_cap(void)
{
	return hdmi->sink;
}

void dwqp_hdmi_ctrl_reset(void)
{
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	memset(ctrl, 0x0, sizeof(struct dwqp_hdmi_ctrl_s));;
}

void dwqp_hdmi_ctrl_print(void)
{
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	hdmi_trace("[dwqp ctrl]\n");
	hdmi_trace(" - link mode: %s\n", ctrl->link_mode == eDWQP_HDMI_FRL ? "frl" : "tmds");
	hdmi_trace(" - tmds mode: %s\n", ctrl->tmds_mode ? "hdmi" : "dvi");
	hdmi_trace(" - link clock: %d, pixel clock: %d, tmds clock: %d\n",
		ctrl->link_clock, ctrl->pixel_clock, ctrl->tmds_clock);
}

int dwqp_hdmi_ctrl_set(struct shdmi_ctrl_s *info)
{
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();

	ctrl->vtem.vrr_en = info->vtem.vrr_en;
	ctrl->vtem.fva_factor = info->vtem.fva_factor;
	return 0;
}

void dwqp_hdmi_ctrl_update(void)
{
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	struct dwqp_video_s *video = dwqp_get_video();

	ctrl->link_mode = (video->mLink == eDWQP_LINK_MODE_TMDS) ? eDWQP_HDMI_TMDS : eDWQP_HDMI_FRL ;
	ctrl->tmds_mode = (video->mHdmi == eDWQP_TMDS_HDMI) ? eDWQP_TMDS_HDMI : eDWQP_TMDS_DVI;
	ctrl->audio_on  = (video->mHdmi == eDWQP_TMDS_HDMI) ? SHDMI_ENABLE : SHDMI_DISABLE;
	ctrl->color_fmt = video->mEncoding;
	ctrl->color_bit = (video->mEncoding == eDWQP_COLOR_FMT_YCC422) ?
		(eDWQP_COLOR_BIT8) : (video->mColorResolution);
	ctrl->pixel_rep = video->mPixelRepetitionOutput;

	ctrl->pixel_clock = dwqp_video_get_pixel_clock(video);
	ctrl->link_clock  = dwqp_video_get_link_clock(video);
	ctrl->tmds_clock = ctrl->link_clock;

	dwqp_hdmi_ctrl_print();
}

int dwqp_hdmi_off(void)
{
	struct shdmi_phy_funcs *funcs = hdmi->funcs.phy_funcs;

	dwqp_avp_set_mute(true);

	if (funcs && funcs->phy_disconfig)
		funcs->phy_disconfig();

	dwqp_avp_standby(true);
	dwqp_hdmi_ctrl_reset();
	return 0;
}

int dwqp_hdmi_on(void)
{
	hdmi->ctrl.full_cfg = 1;
	hdmi->ctrl.soft_rst = 0;
	dwqp_avp_config();

	/* save current set config */
	dwqp_avp_save_params(&hdmi->save_cfg, &hdmi->user_cfg);
	return 0;
}

int dwqp_hdmi_smooth(void)
{
	dwqp_hdmi_ctrl_update();
	dwqp_fc_config();
	return 0;
}

ssize_t dwqp_hdmi_dump(char *buf)
{
	ssize_t n = 0;
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	struct dwqp_hdmi_ctrl_s *ctrl = dwqp_get_hdmi_ctrl();
	char *fmt[] = {"rgb", "yuv422", "yuv444", "yuv420", "invalid"};

	n += sprintf(buf + n, "\n[dwqp ctrl]\n");
	n += sprintf(buf + n, "|  name | mode | tmds | color fmt | color bit | link clk | tmds clk | pixel clk | pixel rep | audio |\n");
	n += sprintf(buf + n, "|-------+------+------+-----------+-----------+----------+----------+-----------+-----------+-------|\n");
	n += sprintf(buf + n, "| state | %-4s | %-4s |   %-6s  |    %-2d     |  %-6d  |  %-6d  |  %-6d   |    %-2d     |  %-3s  |\n",
		ctrl->link_mode == eDWQP_HDMI_FRL ? "FRL" : "TMDS", ctrl->tmds_mode ? "HDMI" : "DVI",
		fmt[ctrl->color_fmt], ctrl->color_bit, ctrl->link_clock, ctrl->tmds_clock,
		ctrl->pixel_clock, ctrl->pixel_rep, ctrl->audio_on ? "on" : "off");

	n += dwqp_mc_dump(buf + n);

	n += dwqp_avp_dump(buf + n);

	n += dwqp_hdcp_dump(buf + n);

	n += dwqp_fc_dump(buf + n);

	if (hdmi->funcs.phy_funcs && hdmi->funcs.phy_funcs->phy_dump)
		n += hdmi->funcs.phy_funcs->phy_dump(buf + n);

	return n;
}

int dwqp_hdmi_polling(void)
{
	int ret = 0;

	ret = dwqp_fc_polling();
	return ret;
}

static int dwqp_cb_init(void)
{
	struct shdmi_funcs_s *funcs = hdmi ? &hdmi->funcs : NULL;
	int i = 0;

	if (IS_ERR_OR_NULL(funcs)) {
		shdmi_err(funcs);
		return -1;
	}

	funcs->ctrl_write = dwqp_writel;
	funcs->ctrl_read  = dwqp_readl;
	funcs->scdc_write = dwqp_scdc_writeb;
	funcs->scdc_read  = dwqp_scdc_readb;

	/**************************************************
	 * @desc: register i2cm callback functions
	 *************************************************/
	funcs->i2cm_xfer = dwqp_i2cm_xfer;

	/**************************************************
	 * @desc: register hdcp callback functions
	 *************************************************/
	funcs->hdcp1x_on  = dwqp_hdcp1x_enable;
	funcs->hdcp1x_off = dwqp_hdcp1x_disable;
	funcs->hdcp2x_on  = dwqp_hdcp2x_enable;
	funcs->hdcp2x_off = dwqp_hdcp2x_disable;
	funcs->hdcp2x_fw_load = dwqp_hdcp2x_firmware_update;
	funcs->hdcp2x_fw_state = dwqp_hdcp2x_firmware_state;
	funcs->hdcp_get_state  = dwqp_hdcp_check_state;


	/**************************************************
	 * @desc: register cec callback functions
	 *************************************************/
	funcs->cec_on      = dwqp_cec_on;
	funcs->cec_off     = dwqp_cec_off;
	funcs->cec_receive = dwqp_cec_receive_msg;
	funcs->cec_send    = dwqp_cec_send_msg;
	funcs->cec_set_la  = dwqp_cec_set_logical_addr;
	funcs->cec_get_irq = dwqp_cec_get_irq;
	funcs->cec_dump    = dwqp_cec_dump;
	funcs->cec_exit    = dwqp_cec_exit;
	funcs->cec_init    = dwqp_cec_init;

	/**************************************************
	 * @desc: register hdmi control callback functions
	 *************************************************/
	funcs->hdmi_disconfig = dwqp_hdmi_off;
	funcs->hdmi_config    = dwqp_hdmi_on;
	funcs->hdmi_smooth    = dwqp_hdmi_smooth;
	funcs->hdmi_tx_dump   = dwqp_hdmi_dump;
	funcs->hdmi_set_ctrl  = dwqp_hdmi_ctrl_set;
	funcs->hdmi_polling   = dwqp_hdmi_polling;

	/**************************************************
	 * @desc: register video callback functions
	 *************************************************/
	funcs->video_set_dtd    = dwqp_video_filling_timing;
	funcs->video_set_packet = dwqp_video_set_packet;
	funcs->video_set_info   = dwqp_video_info_update;

	funcs->fc_set_drm = dwqp_fc_drm_set_frame;

	/**************************************************
	 * @desc: register audio callback functions
	 *************************************************/
	funcs->audio_set = dwqp_audio_set_info;
	funcs->audio_on  = dwqp_audio_on;

	/**************************************************
	 * @desc: register phy callback functions
	 *************************************************/
	for (i = 0; i < ARRAY_SIZE(hdmiphy_plat); i++) {
		if (hdmi->plat_id == hdmiphy_plat[i]->plat_id)
			funcs->phy_funcs = &hdmiphy_plat[i]->phy_func;
	}

	if (IS_ERR_OR_NULL(funcs->phy_funcs)) {
		hdmi_err("dwqp hdmi register phy funcs failed!\n");
		return -1;
	}

	return 0;
}

int dwqp_hdmi_init(void)
{
	int ret = 0;
	struct shdmi_funcs_s *funcs = hdmi ? &hdmi->funcs : NULL;
	hdmi->ctrl.link_training_mode = eDWQP_LINK_TRAINING_BY_HW;

	if (hdmi->sw_init == SHDMI_DISABLE)
		dwqp_mc_swrst(eDWQP_SWRST_MASTER_NORB);

	dwqp_i2cm_init();

	dwqp_avp_init();

	/* init hdcp */
	dwqp_hdcp_init();

	dwqp_cb_init();

	if (funcs && funcs->phy_funcs->phy_init)
		funcs->phy_funcs->phy_init();
	else
		hdmi_inf("dwqp not init ext phy\n");

	if (funcs && funcs->cec_init)
		ret = funcs->cec_init();

	return ret;
}

struct dwqp_hdmi_s *dwqp_hdmi_create(struct device *dev)
{
	if (hdmi != NULL) {
		kfree(hdmi);
		hdmi = NULL;
	}

	hdmi = devm_kzalloc(dev, sizeof(struct dwqp_hdmi_s), GFP_KERNEL);
	if (IS_ERR_OR_NULL(hdmi))
		goto exit;

	hdmi->dev = dev;

	if (hdmi->sink != NULL) {
		kfree(hdmi->sink);
		hdmi->sink = NULL;
	}
	hdmi->sink = devm_kzalloc(dev, sizeof(struct shdmi_sink_s), GFP_KERNEL);
	if (IS_ERR_OR_NULL(hdmi->sink)) {
		shdmi_err(hdmi->sink);
		goto exit;
	}

	return hdmi;
exit:
	hdmi_err("dwqp hdmi create failed!\n");
	return NULL;
}
