/* SPDX-License-Identifier: GPL-2.0-or-later */
/*******************************************************************************
 * Allwinner SoCs hdmi2.0 driver.
 *
 * Copyright (C) 2016 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/
#include <linux/bitops.h>
#include <linux/version.h>
#include <linux/delay.h>
#include <drm/drm_edid.h>
#if LINUX_VERSION_CODE < KERNEL_VERSION(5, 19, 0)
#include <drm/drm_hdcp.h>
#include <drm/drm_scdc_helper.h>
#else
#include <drm/display/drm_hdcp.h>
#include <drm/display/drm_hdmi_helper.h>
#include <drm/display/drm_scdc_helper.h>
#endif

#include "sunxi_hdmi.h"

u8 shdmi_log_leve;

#define func_not_register()  hdmi_trace("func: %s not has cb\n", __func__)

struct sunxi_hdmi_vic_mode {
	char name[25];
	int  vic_code;
};

struct sunxi_hdmi_plat_s sun8iw20_hdmi = {
	.version  = eHDMI_SUN8IW20P1,
	.hdmi_ver = SUNXI_HDMI20,
};

struct sunxi_hdmi_plat_s sun50iw9_hdmi = {
	.version  = eHDMI_SUN50IW9P1,
	.hdmi_ver = SUNXI_HDMI20,
};

struct sunxi_hdmi_plat_s sun55iw3_hdmi = {
	.version  = eHDMI_SUN55IW3P1,
	.hdmi_ver = SUNXI_HDMI20,
};

struct sunxi_hdmi_plat_s sun60iw2_hdmi = {
	.version  = eHDMI_SUN60IW2P1,
	.hdmi_ver = SUNXI_HDMI20,
	.use_top_phy = 1,

	/* config sun60i res cal and register and bitmask */
	.need_res_cal        = SHDMI_ENABLE,
	.rescal_regs.rescal_ctrl_pa   = 0x03000160,
	.rescal_regs.bit_hdmi_res_sel = (u32)BIT(12),
	.rescal_regs.bit_rescal_mode  = (u32)BIT(2),
	.rescal_regs.bit_cal_ana_en   = (u32)BIT(1),
	.rescal_regs.bit_cal_en       = (u32)BIT(0),
	.rescal_regs.res0_ctrl_pa        = 0x03000164,
	.rescal_regs.res0_ctrl_bitmask   = (u32)GENMASK(31, 24),
};

struct sunxi_hdmi_plat_s sun55iw7_hdmi = {
	.version     = eHDMI_SUN55IW7P1,
	.hdmi_ver    = SUNXI_HDMI21,
	.use_top_phy = 0,
	.pixel_mode  = 4,
	.support_tmds_clk = 340000,
	.support_fva = 1,
	.arisc_wakeup = 1,
	.ipi_format = 1,

	.vrr_info.valid = SHDMI_ENABLE,
	.vrr_info.min   = 25,
	.vrr_info.max   = 90,

	.rw_byte.bank_ctrl = 4,
	.rw_byte.bank_phy  = 4,
};

struct sunxi_hdmi_s      *sunxi_hdmi;

static int __maybe_unused _shdmi_is_use_hfvsif(u32 vic)
{
	switch (vic) {
	case HDMI_VIC_3840x2160P50:
	case HDMI_VIC_3840x2160P60:
	case HDMI_VIC_4096x2160P50:
	case HDMI_VIC_4096x2160P60:
		return 1;
	default:
		return 0;
	}
}

char *shdmi_color_fmt_string(enum disp_csc_type format)
{
	char *string[] = {"rgb", "yuv444", "yuv422", "yuv420"};

	return string[format];
}

char *shdmi_color_bits_string(enum disp_data_bits bits)
{
	char *string[] = {"8bits", "10bits", "12bits", "16bits"};

	return string[bits];
}

static struct shdmi_funcs_s *_get_funcs(void)
{
#if IS_HDMI21
	if (sunxi_hdmi->dwqp_hdmi)
		return &sunxi_hdmi->dwqp_hdmi->funcs;
#else
	if (sunxi_hdmi->dw_hdmi)
		return &sunxi_hdmi->dw_hdmi->funcs;
#endif
	return NULL;
}

static struct shdmi_sink_s *_get_sink(void)
{
#if IS_HDMI21
	if (sunxi_hdmi->dwqp_hdmi)
		return sunxi_hdmi->dwqp_hdmi->sink;
#else
	if (sunxi_hdmi->dw_hdmi)
		return sunxi_hdmi->dw_hdmi->sink_info;
#endif
	return NULL;
}

/*******************************************************************************
 * sunxi hdmi core register write and read function
 ******************************************************************************/
u8 sunxi_hdmi_ctrl_get_rw_byte(void)
{
	return sunxi_hdmi->plat_data->rw_byte.bank_ctrl == 4 ? 4 : 1;
}

void sunxi_hdmi_ctrl_write(uintptr_t addr, u32 data)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->ctrl_write)
		funcs->ctrl_write(addr, data);
	else
		func_not_register();
}

u32 sunxi_hdmi_ctrl_read(uintptr_t addr)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->ctrl_read)
		return funcs->ctrl_read(addr);

	func_not_register();
	return 0;
}

/*******************************************************************************
 * sunxi hdmi core scdc write and read function
 ******************************************************************************/
void sunxi_hdmi_scdc_write(u8 addr, u8 data)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (sunxi_hdmi->connect && sunxi_hdmi->connect->ddc)
		drm_scdc_writeb(sunxi_hdmi->connect->ddc, addr, data);
	else if (funcs && funcs->scdc_write)
		funcs->scdc_write(addr, data);
	else
		func_not_register();
}

u8 sunxi_hdmi_scdc_read(u8 addr)
{
	struct shdmi_funcs_s *funcs = _get_funcs();
	u8 data = 0x0;

	if (sunxi_hdmi->connect && sunxi_hdmi->connect->ddc)
		drm_scdc_readb(sunxi_hdmi->connect->ddc, addr, &data);
	else if (funcs && funcs->scdc_read)
		data = funcs->scdc_read(addr);
	else
		func_not_register();

	return data;
}
/*******************************************************************************
 * sunxi hdmi core phy function
 ******************************************************************************/
u8 sunxi_hdmi_phy_get_rw_byte(void)
{
	return sunxi_hdmi->plat_data->rw_byte.bank_phy == 4 ? 4 : 1;
}

int sunxi_hdmi_phy_write(u8 addr, u32 data)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->phy_funcs->phy_write)
		return funcs->phy_funcs->phy_write(addr, (void *)&data);

	func_not_register();
	return 0;
}

int sunxi_hdmi_phy_read(u8 addr, u32 *data)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->phy_funcs->phy_read)
		return funcs->phy_funcs->phy_read(addr, (void *)data);

	func_not_register();
	return 0;
}

int sunxi_hdmi_phy_config(void)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->phy_funcs->phy_config)
		return funcs->phy_funcs->phy_config();

	func_not_register();
	return 0;
}

void sunxi_hdmi_phy_reset(void)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->phy_funcs->phy_reset)
		funcs->phy_funcs->phy_reset();
}

int sunxi_hdmi_phy_resume(void)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->phy_funcs->phy_resume)
		return funcs->phy_funcs->phy_resume();

	return 0;
}

int sunxi_hdmi_i2cm_set_ddc(u32 mode, u32 rate)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->i2cm_set_rate)
		return funcs->i2cm_set_rate(mode, rate);

	return 0;
}

int sunxi_hdmi_i2cm_xfer(struct i2c_msg *msgs, int num)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->i2cm_xfer)
		return funcs->i2cm_xfer(msgs, num);

	return 0;
}

int sunxi_hdmi_edid_parse(u8 *buffer)
{
	struct shdmi_sink_s *sink = _get_sink();

	sunxi_edid_reset(sink);

	sunxi_edid_parse(buffer, sink);
	return 0;
}

/*******************************************************************************
 * sunxi hdmi core hdcp function
 ******************************************************************************/
int sunxi_hdcp1x_get_sink_cap(void)
{
	int ret = 0;
	u8 offset = DRM_HDCP_DDC_BCAPS & 0xff, data = 0x0;
	struct i2c_msg msgs[2];

	msgs[0].addr  = DRM_HDCP_DDC_ADDR;
	msgs[0].flags = 0;
	msgs[0].len   = 0x1;
	msgs[0].buf   = &offset;

	msgs[1].addr  = DRM_HDCP_DDC_ADDR;
	msgs[1].flags = I2C_M_RD;
	msgs[1].len   = 0x1;
	msgs[1].buf   = &data;

	ret = i2c_transfer(sunxi_hdmi->i2c_adap, msgs, ARRAY_SIZE(msgs));
	if (ret == ARRAY_SIZE(msgs)) {
		hdmi_inf("sunxi hdmi get sink support hdcp1x\n");
		return 1;
	}
	hdmi_inf("sunxi hdmi get sink unsupport hdcp1x\n");
	return 0;
}

int sunxi_hdcp2x_get_sink_cap(void)
{
	int ret = 0x0;
	u8 offset = (HDCP_2_2_HDMI_REG_VER_OFFSET & 0xff), data = 0x0;
	struct i2c_msg msgs[2];

	msgs[0].addr  = DRM_HDCP_DDC_ADDR;
	msgs[0].flags = 0;
	msgs[0].len   = 0x1;
	msgs[0].buf   = &offset;

	msgs[1].addr  = DRM_HDCP_DDC_ADDR;
	msgs[1].flags = I2C_M_RD;
	msgs[1].len   = 0x1;
	msgs[1].buf   = &data;

	ret = i2c_transfer(sunxi_hdmi->i2c_adap, msgs, ARRAY_SIZE(msgs));
	if (ret == ARRAY_SIZE(msgs)) {
		if (data & HDCP_2_2_HDMI_SUPPORT_MASK) {
			hdmi_inf("sunxi hdmi get sink support hdcp2x\n");
			return 1;
		}
	}
	hdmi_inf("sunxi hdmi get sink unsupport hdcp2x\n");
	return 0;
}

int sunxi_hdcp2x_fw_state(void)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->hdcp2x_fw_state)
		return funcs->hdcp2x_fw_state();

	func_not_register();
	return 0;
}

int sunxi_hdcp2x_fw_loading(const u8 *data, size_t size)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->hdcp2x_fw_load)
		return funcs->hdcp2x_fw_load(data, size);

	func_not_register();
	return 0;
}

int sunxi_hdcp1x_config(u8 state)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (state && funcs && funcs->hdcp1x_on)
		return funcs->hdcp1x_on();

	if (!state && funcs && funcs->hdcp1x_off)
		return funcs->hdcp1x_off();

	func_not_register();
	return 0;
}

int sunxi_hdcp2x_config(u8 state)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (state && funcs && funcs->hdcp2x_on)
		return funcs->hdcp2x_on();

	if (!state && funcs && funcs->hdcp2x_off)
		return funcs->hdcp2x_off();

	func_not_register();
	return 0;
}

u8 sunxi_hdcp_get_state(void)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->hdcp_get_state)
		return (u8)funcs->hdcp_get_state();

	func_not_register();
	return 0;
}

int sunxi_hdcp_set_path(enum shdcp_path_e path)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->hdcp_set_path)
		return funcs->hdcp_set_path(path);

	func_not_register();
	return 0;
}

/*******************************************************************************
 * sunxi hdmi core cec function
 ******************************************************************************/
void sunxi_cec_msg_dump(u8 *msg, u8 len)
{
	char buf[256];
	int n = 0, i = 0;

	n += sprintf(buf + n, "[msg]: ");
	for (i = 0; (i < len) && (n < 200); i++)
		n += sprintf(buf + n, "0x%02x ", *(msg + i));

	hdmi_trace("%s\n", buf);
}

int sunxi_cec_enable(u8 state)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (state && funcs && funcs->cec_on)
		return funcs->cec_on();

	if (!state && funcs && funcs->cec_off)
		return funcs->cec_off();

	func_not_register();
	return 0;
}

int sunxi_cec_message_receive(u8 *buf)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->cec_receive)
		return funcs->cec_receive(buf, sizeof(buf));

	func_not_register();
	return 0;
}

int sunxi_cec_message_send(u8 *buf, u8 len, u8 times)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->cec_send) {
		sunxi_cec_msg_dump(buf, len);
		return funcs->cec_send(buf, len, times);
	}

	func_not_register();
	return 0;
}

void sunxi_cec_set_logic_addr(u16 addr)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->cec_set_la) {
		funcs->cec_set_la(addr);
		return;
	}

	func_not_register();
}

u32 sunxi_cec_get_irq_state(void)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->cec_get_irq)
		return funcs->cec_get_irq();

	func_not_register();
	return SUNXI_CEC_IRQ_NULL;
}

u8 sunxi_cec_support_arisc_wakeup(void)
{
	return sunxi_hdmi->plat_data->arisc_wakeup;
}

/*******************************************************************************
 * sunxi hdmi core audio function
 ******************************************************************************/
int _sunxi_hdmi_afmt_conv(u8 fmt)
{
	switch (fmt) {
	case HDMI_SPDIF:
		return eSHDMI_AUDIO_IF_SPDIF;
	default:
		return eSHDMI_AUDIO_IF_I2S;
	}
}

int _sunxi_hdmi_atype_conv(enum hdmi_audio_coding_type type)
{
	switch (type) {
	case HDMI_AUDIO_CODING_TYPE_PCM:
		return eSHDMI_AUDIO_CODING_PCM;
	case HDMI_AUDIO_CODING_TYPE_AC3:
		return eSHDMI_AUDIO_CODING_AC3;
	case HDMI_AUDIO_CODING_TYPE_MPEG1:
		return eSHDMI_AUDIO_CODING_MPEG1;
	case HDMI_AUDIO_CODING_TYPE_MP3:
		return eSHDMI_AUDIO_CODING_MP3;
	case HDMI_AUDIO_CODING_TYPE_MPEG2:
		return eSHDMI_AUDIO_CODING_MPEG2;
	case HDMI_AUDIO_CODING_TYPE_AAC_LC:
		return eSHDMI_AUDIO_CODING_AAC;
	case HDMI_AUDIO_CODING_TYPE_DTS:
		return eSHDMI_AUDIO_CODING_DTS;
	case HDMI_AUDIO_CODING_TYPE_ATRAC:
		return eSHDMI_AUDIO_CODING_ATRAC;
	case HDMI_AUDIO_CODING_TYPE_DSD:
		return eSHDMI_AUDIO_CODING_ONE_BIT_AUDIO;
	case HDMI_AUDIO_CODING_TYPE_EAC3:
		return eSHDMI_AUDIO_CODING_DOLBY_DIGITAL_PLUS;
	case HDMI_AUDIO_CODING_TYPE_DTS_HD:
		return eSHDMI_AUDIO_CODING_DTS_HD;
	case HDMI_AUDIO_CODING_TYPE_MLP:
		return eSHDMI_AUDIO_CODING_MAT;
	case HDMI_AUDIO_CODING_TYPE_DST:
		return eSHDMI_AUDIO_CODING_DST;
	case HDMI_AUDIO_CODING_TYPE_WMA_PRO:
		return eSHDMI_AUDIO_CODING_WMAPRO;
	default:
		return eSHDMI_AUDIO_CODING_PCM;
	}
}

int _sunxi_hdmi_assize_conv(enum hdmi_audio_sample_size size)
{
	switch (size) {
	case HDMI_AUDIO_SAMPLE_SIZE_20:
		return 20;
	case HDMI_AUDIO_SAMPLE_SIZE_24:
		return 24;
	case HDMI_AUDIO_SAMPLE_SIZE_16:
	case HDMI_AUDIO_SAMPLE_SIZE_STREAM:
		return 16;
	default:
		return 16;
	}
}

/**
 * @desc: interfacing with hdmi codec
 */
int sunxi_hdmi_audio_set_params(u8 intf, struct hdmi_codec_params params)
{
	struct shdmi_audio_info  info;
	struct shdmi_funcs_s *funcs = _get_funcs();

	info.intf   = _sunxi_hdmi_afmt_conv(intf);
	info.coding =  _sunxi_hdmi_atype_conv(params.cea.coding_type);
	info.sample_freq = params.sample_rate;
	info.sample_size = _sunxi_hdmi_assize_conv(params.cea.sample_size);
	info.channel_alloc = params.cea.channel_allocation;
	info.channel_num   = params.channels;

	/* work, if set info, we will need reset fifo and reset i2s */
	if (funcs && funcs->audio_set)
		return funcs->audio_set(info);

	func_not_register();
	return -1;
}

/**
 * @desc: interfacing with allwinner snd_hdmi
 */
int sunxi_hdmi_audio_set_info(hdmi_audio_t *audio)
{
	struct shdmi_audio_info  info;
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (IS_ERR_OR_NULL(audio)) {
		shdmi_err(audio);
		return -1;
	}

	info.intf   = audio->hw_intf;
	info.coding = audio->data_raw;
	info.sample_freq = audio->sample_rate;
	info.sample_size = audio->sample_bit;
	info.channel_alloc = audio->ca;
	info.channel_num   = audio->channel_num;

	/* work, if set info, we will need reset fifo and reset i2s */
	if (funcs && funcs->audio_set)
		return funcs->audio_set(info);

	func_not_register();
	return -1;
}

int sunxi_hdmi_audio_enable(void)
{
	int ret = 0;
	struct shdmi_funcs_s *funcs = _get_funcs();

	mutex_lock(&sunxi_hdmi->lock_config);
	if (funcs && funcs->audio_on)
		ret = funcs->audio_on();
	else
		func_not_register();
	mutex_unlock(&sunxi_hdmi->lock_config);

	return ret;
}

/*******************************************************************************
 * sunxi hdmi core video info function
 ******************************************************************************/
u32 sunxi_hdmi_get_support_hdr_mode(void)
{
	u32 mode = 0;
	struct shdmi_sink_s *sink = _get_sink();

	if (sunxi_sink_support_sdr(sink))
		mode |= BIT(SHDMI_SDR);
	if (sunxi_sink_support_hdr10(sink))
		mode |= BIT(SHDMI_HDR10);
	if (sunxi_sink_support_hlg(sink))
		mode |= BIT(SHDMI_HLG);
	return mode;
}

int sunxi_hdmi_disp_select_eotf(struct disp_device_config *info)
{
	struct shdmi_sink_s *sink = _get_sink();

	if (IS_ERR_OR_NULL(info)) {
		shdmi_err(info);
		return -1;
	}

	if (info->eotf == DISP_EOTF_GAMMA22) {
		hdmi_trace("hdmi check continue use sdr eotf\n");
		return 0;
	}

	if (info->eotf == DISP_EOTF_SMPTE2084) {
		if (sunxi_sink_support_hdr10(sink)) {
			hdmi_trace("hdmi check continue use hdr10 eotf\n");
			return 0;
		}
		hdmi_inf("hdmi check sink unsupport hdr10. switch to sdr\n");
		goto switch_sdr;
	}

	if (info->eotf == DISP_EOTF_ARIB_STD_B67) {
		if (sunxi_sink_support_hlg(sink)) {
			hdmi_trace("hdmi check continue use hlg eotf\n");
			return 0;
		}
		hdmi_inf("hdmi check sink unsupport hlg. switch to sdr\n");
		goto switch_sdr;
	}

	hdmi_inf("hdmi check drv unsupport eotf %d. default use sdr\n", info->eotf);
switch_sdr:
	info->eotf = DISP_EOTF_GAMMA22;
	return 1;
}

int sunxi_hdmi_disp_select_space(struct disp_device_config *info, u32 vic_code)
{
	if ((info->eotf == DISP_EOTF_SMPTE2084) ||
			(info->eotf == DISP_EOTF_ARIB_STD_B67)) {
		info->cs = DISP_BT2020NC;
		hdmi_trace("hdmi check is hdr or hlg. prefer select BT2020NC space\n");
		return 0;
	}

	if (info->eotf == DISP_EOTF_GAMMA22) {
		switch (vic_code) {
		case 0:
		case 1:
		case 2:
		case 3:
		case 6:
		case 7:
		case 17:
		case 18:
			info->cs = DISP_BT601;
			hdmi_trace("hdmi check use BT601\n");
			return 0;
		default:
			info->cs = DISP_BT709;
			hdmi_trace("hdmi check use BT709\n");
			return 0;
		}
	}

	hdmi_inf("hdmi check eotf %d unsupport, default use BT709\n", info->eotf);
	info->cs = DISP_BT709;
	return 1;
}

int sunxi_hdmi_disp_select_format(struct disp_device_config *info, u32 vic_code)
{
	struct shdmi_sink_s *sink = _get_sink();

	/* if this timing only support 420, we need select 420-8bit */
	if (sunxi_sink_support_yuv420_limit(sink, vic_code)) {
		info->format = DISP_CSC_TYPE_YUV420;
		if (info->bits != DISP_DATA_8BITS) {
			if (!sunxi_sink_support_yuv420_dc(sink, info->bits)) {
				hdmi_inf("hdmi check vic %d yuv420-%s unsupport and switch to yuv420-8bits\n",
						vic_code, shdmi_color_bits_string(info->bits));
				info->bits = DISP_DATA_8BITS;
			}
		}

		hdmi_inf("hdmi check vic %d only support 420-%s\n",
				vic_code, shdmi_color_bits_string(info->bits));
		return 0;
	}

	/* if hdr mode. perfer use yuv422-10bits */
	if ((info->eotf == DISP_EOTF_SMPTE2084) ||
			(info->eotf == DISP_EOTF_ARIB_STD_B67)) {
		info->format = DISP_CSC_TYPE_YUV422;
		info->bits   = DISP_DATA_10BITS;
		hdmi_inf("hdmi check is hdr mode. default use yuv422-10bits\n");
		return 0;
	}

	/* if current format support, not-change return. */
	switch (info->format) {
	case DISP_CSC_TYPE_YUV420:
		if (sunxi_sink_support_yuv420(sink, vic_code)) {
			if (info->bits == DISP_DATA_8BITS || sunxi_sink_support_yuv420_dc(sink, info->bits)) {
				hdmi_trace("hdmi check continue use yuv420-%s\n",
					shdmi_color_bits_string(info->bits));
				return 0;
			}
		}
		break;
	case DISP_CSC_TYPE_YUV422:
		if (sunxi_sink_support_yuv422(sink)) {
			if (info->bits == DISP_DATA_8BITS || sunxi_sink_support_yuv422_dc(sink, info->bits)) {
				hdmi_trace("hdmi check continue use yuv422-%s\n",
					shdmi_color_bits_string(info->bits));
				return 0;
			}
		}
		break;
	case DISP_CSC_TYPE_YUV444:
		if (sunxi_sink_support_yuv444(sink)) {
			if (info->bits == DISP_DATA_8BITS || sunxi_sink_support_yuv444_dc(sink, info->bits)) {
				hdmi_trace("hdmi check continue use yuv444-%s\n",
					shdmi_color_bits_string(info->bits));
				return 0;
			}
		}
		break;
	default:
		info->format = DISP_CSC_TYPE_RGB;
		if (info->bits == DISP_DATA_8BITS || sunxi_sink_support_rgb_dc(sink, info->bits)) {
			hdmi_trace("hdmi check continue use rgb-%s\n",
					shdmi_color_bits_string(info->bits));
			return 0;
		}
		break;
	}

	/* if format unsupport, select perfer format */
	info->format = sunxi_sink_support_yuv444(sink) ? DISP_CSC_TYPE_YUV444 : DISP_CSC_TYPE_RGB;
	info->bits = DISP_DATA_8BITS;
	hdmi_inf("hdmi check switch use %s-8bits\n",
			shdmi_color_fmt_string(info->format));
	return 1;
}

int sunxi_hdmi_video_check_tmds_clock(u8 format, u8 bits, u32 pixel_clk)
{
	struct shdmi_sink_s *sink = _get_sink();
	u32 tmds_clk = pixel_clk, ref_clk = pixel_clk;

	if (format == DISP_CSC_TYPE_YUV422)
		goto check_clk;

	if (format == DISP_CSC_TYPE_YUV420)
		ref_clk /= 2;

	switch (bits) {
	case DISP_DATA_10BITS:
		tmds_clk = (ref_clk * 125 / 100);
		break;
	case DISP_DATA_12BITS:
		tmds_clk = (ref_clk * 3 / 2);
		break;
	default:
		tmds_clk = ref_clk;
		break;
	}

check_clk:
	return sunxi_sink_support_max_tmdsclk(sink, tmds_clk);
}

struct disp_device_config *sunxi_hdmi_get_disp_info(void)
{
	return &sunxi_hdmi->disp_info;
}

void sunxi_hdmi_save_disp_info(struct disp_device_config *info)
{
	memcpy(&sunxi_hdmi->disp_info, info, sizeof(struct disp_device_config));
}

void sunxi_hdmi_reset_disp_info(void)
{
	memset(&sunxi_hdmi->disp_info, 0x0, sizeof(struct disp_device_config));
}

int sunxi_hdmi_set_disp_info(struct disp_device_config *info)
{
	int ret = 0;
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->video_set_info) {
		ret = funcs->video_set_info((disp_cfg_t *)info);
		sunxi_hdmi_save_disp_info(info);
		return ret;
	}

	func_not_register();
	return 0;
}

void sunxi_hdmi_video_set_pattern(u8 bit, u32 value)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->video_set_pattern)
		funcs->video_set_pattern(bit, value);
}

u32 sunxi_hdmi_get_color_capality(u32 vic)
{
	struct shdmi_sink_s *sink = _get_sink();
	u32 value = 0x0;

	/* RGB-Bits default support */
	value |= BIT(SHDMI_RGB888_8BITS);

	/* Check RGB DeepColor */
	if (sunxi_sink_support_rgb_dc(sink, DISP_DATA_10BITS))
		value |= BIT(SHDMI_RGB888_10BITS);
	if (sunxi_sink_support_rgb_dc(sink, DISP_DATA_12BITS))
		value |= BIT(SHDMI_RGB888_12BITS);
	if (sunxi_sink_support_rgb_dc(sink, DISP_DATA_16BITS))
		value |= BIT(SHDMI_RGB888_16BITS);

	/* Check YUV444 DeepColor */
	if (sunxi_sink_support_yuv444(sink)) {
		value |= BIT(SHDMI_YUV444_8BITS);
		if (sunxi_sink_support_yuv444_dc(sink, DISP_DATA_10BITS))
			value |= BIT(SHDMI_YUV444_10BITS);
		if (sunxi_sink_support_yuv444_dc(sink, DISP_DATA_12BITS))
			value |= BIT(SHDMI_YUV444_12BITS);
		if (sunxi_sink_support_yuv444_dc(sink, DISP_DATA_16BITS))
			value |= BIT(SHDMI_YUV444_16BITS);
	}

	/* check yuv422 format and bits */
	if (sunxi_sink_support_yuv422(sink)) {
		value |= BIT(SHDMI_YUV422_8BITS);
		if (sunxi_sink_support_yuv422_dc(sink, DISP_DATA_10BITS))
			value |= BIT(SHDMI_YUV422_10BITS);
		if (sunxi_sink_support_yuv422_dc(sink, DISP_DATA_12BITS))
			value |= BIT(SHDMI_YUV422_12BITS);
		if (sunxi_sink_support_yuv422_dc(sink, DISP_DATA_16BITS))
			value |= BIT(SHDMI_YUV422_16BITS);
	}

	/* check yuv420 format and bits */
	if (sunxi_sink_support_yuv420_limit(sink, vic)) {
		value = BIT(SHDMI_YUV420_8BITS);
		if (sunxi_sink_support_yuv420_dc(sink, DISP_DATA_10BITS))
			value |= BIT(SHDMI_YUV420_10BITS);
		if (sunxi_sink_support_yuv420_dc(sink, DISP_DATA_12BITS))
			value |= BIT(SHDMI_YUV420_12BITS);
		if (sunxi_sink_support_yuv420_dc(sink, DISP_DATA_16BITS))
			value |= BIT(SHDMI_YUV420_16BITS);
		goto exit_update;
	}

	if (sunxi_sink_support_yuv420(sink, vic)) {
		value = BIT(SHDMI_YUV420_8BITS);
		if (sunxi_sink_support_yuv420_dc(sink, DISP_DATA_10BITS))
			value |= BIT(SHDMI_YUV420_10BITS);
		if (sunxi_sink_support_yuv420_dc(sink, DISP_DATA_12BITS))
			value |= BIT(SHDMI_YUV420_12BITS);
		if (sunxi_sink_support_yuv420_dc(sink, DISP_DATA_16BITS))
			value |= BIT(SHDMI_YUV420_16BITS);
	}

exit_update:
	hdmi_trace("sunxi hdmi get color capality: 0x%x\n", value);
	return value;
}

int sunxi_hdmi_select_output_packets(u8 flags)
{
	struct shdmi_funcs_s *funcs = _get_funcs();
	bool is_3d = flags & DRM_MODE_FLAG_3D_MASK ? true : false;

	if (funcs && funcs->video_set_packet)
		return funcs->video_set_packet(is_3d);

	func_not_register();
	return 0;
}

u8 sunxi_hdmi_get_ipi_format(void)
{
	if (sunxi_hdmi->plat_data)
		return sunxi_hdmi->plat_data->ipi_format;
	return 0;
}

u8 sunxi_hdmi_get_pixel_mode(void)
{
	if (sunxi_hdmi->plat_data)
		return sunxi_hdmi->plat_data->pixel_mode;
	return 0;
}

u8 sunxi_hdmi_get_fva_support(void)
{
	struct shdmi_sink_s *sink = _get_sink();

	if (IS_ERR_OR_NULL(sunxi_hdmi->plat_data)) {
		shdmi_err(sunxi_hdmi->plat_data);
		return 0;
	}

	if (!sunxi_hdmi->plat_data->support_fva) {
		hdmi_trace("sunxi hdmi check platform unsupport fva\n");
		return 0;
	}

	if (!sunxi_sink_support_fva(sink)) {
		hdmi_trace("sunxi hdmi check sink unsupport fva\n");
		return 0;
	}
	return 1;
}

u32 sunxi_hdmi_get_plat_max_rate(void)
{
	return sunxi_hdmi->plat_data->support_tmds_clk;
}

void sunxi_hdmi_set_plat_max_rate(u32 rate)
{
	sunxi_hdmi->plat_data->support_tmds_clk = rate;
}

u32 sunxi_hdmi_get_tmds_unencoded_bps(void)
{
	struct shdmi_sink_s *sink = _get_sink();

	if (sunxi_hdmi->plat_data->support_tmds_clk >
			sunxi_sink_support_tmds_clk(sink))
		return 24 * sunxi_sink_support_tmds_clk(sink);
	return 24 * sunxi_hdmi->plat_data->support_tmds_clk;
}

u32 sunxi_hdmi_get_frl_unencoded_bps(void)
{
	u8 frl_mode = eSHDMI_LINK_MODE_FRL_3G3L;
	struct shdmi_sink_s *sink = _get_sink();

	if (!sunxi_hdmi->plat_data->support_frl)
		return 0;

	if (sunxi_sink_support_frl_mode(sink) == eSHDMI_LINK_MODE_NULL)
		return 0;

	if (sunxi_hdmi->plat_data->support_frl_mode > sunxi_sink_support_frl_mode(sink))
		frl_mode = sunxi_sink_support_frl_mode(sink);
	else
		frl_mode = sunxi_hdmi->plat_data->support_frl_mode;

	if (frl_mode == eSHDMI_LINK_MODE_FRL_3G3L)
		return 7829;
	else if (frl_mode == eSHDMI_LINK_MODE_FRL_6G3L)
		return 15658;
	else if (frl_mode == eSHDMI_LINK_MODE_FRL_6G4L)
		return 20867;
	else if (frl_mode == eSHDMI_LINK_MODE_FRL_10G4L)
		return 34779;
	else if (frl_mode == eSHDMI_LINK_MODE_FRL_12G4L)
		return 41735;
	return 0;
}

bool sunxi_hdmi_get_vrr_support(void)
{
	struct shdmi_sink_s *sink = _get_sink();

	if (!sunxi_hdmi->plat_data->vrr_info.valid || !sunxi_sink_support_vrr(sink))
		return false;
	return true;
}

void sunxi_hdmi_get_vrr_range(u8 *min, u8 *max)
{
	struct shdmi_sink_s *sink = _get_sink();

	if (sunxi_hdmi->plat_data->vrr_info.min > sunxi_sink_get_vrr_min(sink))
		*min = sunxi_hdmi->plat_data->vrr_info.min;
	else
		*min = sunxi_sink_get_vrr_min(sink);

	if (sunxi_hdmi->plat_data->vrr_info.max > sunxi_sink_get_vrr_max(sink))
		*max = sunxi_sink_get_vrr_max(sink);
	else
		*max = sunxi_hdmi->plat_data->vrr_info.max;
}

u8 sunxi_hdmi_get_hpd(void)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->get_hpd)
		return funcs->get_hpd();

	if (funcs && funcs->phy_funcs->phy_get_hpd_status)
		return funcs->phy_funcs->phy_get_hpd_status();

//	func_not_register();
	return 0;
}

u8 sunxi_hdmi_get_loglevel(void)
{
	return shdmi_log_leve;
}

int suxni_hdmi_set_loglevel(u8 level)
{
	shdmi_log_leve = level;
	return shdmi_log_leve;
}

int sunxi_hdmi_ctrl_params_set(struct shdmi_ctrl_s *info)
{
	int ret = 0;
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->hdmi_set_ctrl)
		ret = funcs->hdmi_set_ctrl(info);
	else
		func_not_register();

	return 0;
}

int sunxi_hdmi_set_drm_frame(struct hdmi_drm_infoframe *frame)
{
	int ret = 0;
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->fc_set_drm)
		ret = funcs->fc_set_drm(frame);
	else
		func_not_register();

	return 0;
}

/* first disable output, send mute */
int sunxi_hdmi_disconfig(void)
{
	int ret = 0;
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->hdmi_disconfig)
		ret = funcs->hdmi_disconfig();
	else
		func_not_register();

	sunxi_hdmi_reset_disp_info();
	return 0;
}

int sunxi_hdmi_polling(void)
{
	int ret = 0;
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->hdmi_polling)
		ret = funcs->hdmi_polling();
	return ret;
}

int sunxi_hdmi_check(void)
{
	struct shdmi_funcs_s *funcs = _get_funcs();
	if (funcs && funcs->hdmi_check)
		return funcs->hdmi_check();

	return 0;
}

int sunxi_hdmi_config(void)
{
	int ret = 0;
	struct shdmi_funcs_s *funcs = _get_funcs();

	mutex_lock(&sunxi_hdmi->lock_config);

	if (funcs && funcs->hdmi_config)
		ret = funcs->hdmi_config();
	else
		func_not_register();

	mutex_unlock(&sunxi_hdmi->lock_config);
	return ret;
}

int sunxi_hdmi_smooth_config(void)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->hdmi_smooth)
		return funcs->hdmi_smooth();

	func_not_register();
	return 0;
}

int sunxi_hdmi_set_disp_mode(disp_timing_t *timing, struct drm_display_mode *mode)
{
	struct shdmi_dtd_s video;
	u32 rate = 0;
	struct shdmi_funcs_s *funcs = _get_funcs();
	enum hdmi_picture_aspect picture_aspect_ratio = mode->picture_aspect_ratio;

	if (IS_ERR_OR_NULL(mode)) {
		shdmi_err(mode);
		return -1;
	}

	memset(&video, 0x0, sizeof(struct shdmi_dtd_s));

	video.mCode = timing->vic;
	video.mPixelClock = timing->pixel_clk / 1000; /* convert to KHz */
	video.mInterlaced = timing->b_interlace;
	video.mPixelRepetitionInput = timing->pixel_repeat;

	video.mHActive         = timing->x_res;
	video.mHBlanking       = timing->hor_total_time - timing->x_res;
	video.mHSyncOffset     = timing->hor_front_porch;
	video.mHSyncPulseWidth = timing->hor_sync_time;
	video.mHSyncPolarity   = timing->hor_sync_polarity;

	video.mVActive         = timing->y_res;
	video.mVBlanking       = timing->ver_total_time - timing->y_res;
	video.mVSyncOffset     = timing->ver_front_porch;
	video.mVSyncPulseWidth = timing->ver_sync_time;
	video.mVSyncPolarity   = timing->ver_sync_polarity;

	if (video.mInterlaced) {
		video.mVActive     /= 2;
		video.mVBlanking   /= 2;
		video.mVSyncOffset /= 2;
		video.mVSyncPulseWidth /= 2;
	}

	/* cts: fixup picture_aspect_ratio */
	if (picture_aspect_ratio == HDMI_PICTURE_ASPECT_NONE) {
		struct hdmi_avi_infoframe frame;
		if (!drm_hdmi_avi_infoframe_from_display_mode(&frame, sunxi_hdmi->connect, mode))
			picture_aspect_ratio = frame.picture_aspect;
	}

	switch (picture_aspect_ratio) {
	case HDMI_PICTURE_ASPECT_4_3:
		video.mHImageSize = 4;
		video.mVImageSize = 3;
		break;
	case HDMI_PICTURE_ASPECT_16_9:
		video.mHImageSize = 16;
		video.mVImageSize = 9;
		break;
	case HDMI_PICTURE_ASPECT_64_27:
		video.mHImageSize = 64;
		video.mVImageSize = 27;
		break;
	case HDMI_PICTURE_ASPECT_256_135:
		video.mHImageSize = 256;
		video.mVImageSize = 135;
		break;
	default:
		video.mHImageSize = 16;
		video.mVImageSize = 9;
		break;
	}

	rate = drm_mode_vrefresh(mode);

	if (funcs && funcs->video_set_dtd)
		return funcs->video_set_dtd(&video, rate);

	func_not_register();
	return 0;
}

static int _sunxi_hdmi_board_init(struct sunxi_hdmi_s *hdmi)
{
	u8 res_src   = hdmi->resistor_src;
	u8 rescal_en = hdmi->plat_data->need_res_cal;
	struct sunxi_hdmi_rescal_s *res_reg = &hdmi->plat_data->rescal_regs;

	void __iomem *reg_addr;

	if (!rescal_en) {
		hdmi_trace("this plat not need use resistance calibration\n");
		return 0;
	}

	if (res_src == 0x1) {
		reg_addr = ioremap(res_reg->rescal_ctrl_pa, 4);
		writel(readl(reg_addr) | res_reg->bit_hdmi_res_sel, reg_addr);
		iounmap(reg_addr);

		reg_addr = ioremap(res_reg->res0_ctrl_pa, 4);
		writel(readl(reg_addr) & (~res_reg->res0_ctrl_bitmask), reg_addr);
		iounmap(reg_addr);
	} else {
		reg_addr = ioremap(res_reg->rescal_ctrl_pa, 4);

		writel((readl(reg_addr) & (~res_reg->bit_cal_en)), reg_addr);
		writel((readl(reg_addr) & (~res_reg->bit_hdmi_res_sel)), reg_addr);
		writel((readl(reg_addr) | (res_reg->bit_cal_ana_en)), reg_addr);
		writel((readl(reg_addr) | (res_reg->bit_cal_en)), reg_addr);

		udelay(200);

		writel((readl(reg_addr) & (~res_reg->bit_cal_ana_en)), reg_addr);
		writel((readl(reg_addr) & (~res_reg->bit_cal_en)), reg_addr);

		iounmap(reg_addr);
	}
	return 0;
}

static const struct of_device_id hdmi_plat_match[] = {
	{ .compatible = "arm,sun8iw20p1",   .data = &sun8iw20_hdmi },
	{ .compatible = "arm,sun50iw9p1",   .data = &sun50iw9_hdmi },
	{ .compatible = "arm,sun55iw3p1",   .data = &sun55iw3_hdmi },
	{ .compatible = "arm64,sun55iw7p1", .data = &sun55iw7_hdmi },
	{ .compatible = "arm,sun60iw2p1",   .data = &sun60iw2_hdmi },
	{ },
};

int sunxi_hdmi_init(struct sunxi_hdmi_s *hdmi)
{
	int ret = 0;
	struct device_node *root_node = NULL;
	const struct of_device_id *match = NULL;

	if (IS_ERR_OR_NULL(hdmi)) {
		shdmi_err(hdmi);
		return -1;
	}

	root_node = of_find_node_by_path("/");
	if (IS_ERR_OR_NULL(root_node)) {
		shdmi_err(root_node);
		return -1;
	}

	match = of_match_node(hdmi_plat_match, root_node);
	if (IS_ERR_OR_NULL(match)) {
		shdmi_err(match);
		return -1;
	}
	hdmi->plat_data = (struct sunxi_hdmi_plat_s *)match->data;

	if (IS_ERR_OR_NULL(hdmi->plat_data)) {
		shdmi_err(hdmi->plat_data);
		return -1;
	}

	mutex_init(&hdmi->lock_config);

	if (!hdmi->smooth_boot) {
		_sunxi_hdmi_board_init(hdmi);
		hdmi_trace("sunxi hdmi board init done\n");
	}

	mutex_lock(&hdmi->lock_config);

#if IS_HDMI20
	if (hdmi->plat_data->hdmi_ver & SUNXI_HDMI20) {
		hdmi->dw_hdmi = dw_hdmi_create(hdmi->dev);
		if (IS_ERR_OR_NULL(hdmi->dw_hdmi)) {
			goto exit;
		}

		hdmi->dw_hdmi->ctrl_addr = hdmi->reg_base;
		hdmi->dw_hdmi->i2c_adap  = hdmi->i2c_adap;
		hdmi->dw_hdmi->connect   = hdmi->connect;
		hdmi->dw_hdmi->clock_src = hdmi->clock_src;
		hdmi->dw_hdmi->plat_id   = hdmi->plat_data->version;
		hdmi->dw_hdmi->sw_init   = hdmi->smooth_boot;
		hdmi->dw_hdmi->phy_top   = hdmi->plat_data->use_top_phy;
		dw_hdmi_init();
	}
#endif

#if IS_HDMI21
	/* create dwqp hdmi */
	hdmi->dwqp_hdmi = dwqp_hdmi_create(hdmi->dev);
	if (IS_ERR_OR_NULL(hdmi->dwqp_hdmi)) {
		hdmi_err("sunxi hdmi create dwqp hdmi failed!\n");
		hdmi->dwqp_hdmi = NULL;
		ret = -1;
		goto exit;
	}
	hdmi->dwqp_hdmi->plat_id   = hdmi->plat_data->version;
	hdmi->dwqp_hdmi->ctrl_addr = hdmi->reg_base;
	hdmi->dwqp_hdmi->sw_init   = hdmi->smooth_boot;
	dwqp_hdmi_init();
	hdmi_inf("sunxi hdmi create hdmi21 done!\n");
#endif

	sunxi_hdmi = hdmi;
	goto exit;
exit:
	hdmi_trace("%s ret = %d\n", __func__, ret);
	mutex_unlock(&hdmi->lock_config);
	return ret;
}

void sunxi_hdmi_exit(void)
{
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->hdmi_exit)
		funcs->hdmi_exit();
	else
		func_not_register();

	shdmi_free_point(sunxi_hdmi);
}

ssize_t sunxi_hdmi_tx_dump(char *buf)
{
	int n = 0;
	struct shdmi_funcs_s *funcs = _get_funcs();

	if (funcs && funcs->hdmi_tx_dump)
		n += funcs->hdmi_tx_dump(buf);
	else
		func_not_register();

	return n;
}

ssize_t sunxi_hdmi_rx_dump(char *buf)
{
	int n = 0;
	struct shdmi_sink_s *sink = _get_sink();

	n += sunxi_sink_dump(buf + n, sink);
	return n;
}
