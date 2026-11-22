/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2024 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs hdmirx driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */
#include <linux/clk.h>
#include <linux/clk-provider.h>
#include <linux/string.h>
#include <linux/module.h>
#include <linux/cdev.h>
#include <linux/poll.h>
#include <linux/delay.h>
#include <linux/debugfs.h>
#include <linux/slab.h>

#include <linux/clk.h>
#include <linux/delay.h>
#include <linux/reset.h>
#include <linux/kthread.h>
#include <linux/of_address.h>
#include <linux/of_platform.h>
#include <linux/regulator/consumer.h>
#include <linux/notifier.h>
#include <linux/pm_runtime.h>
#include <linux/pm_domain.h>
#include <linux/interrupt.h>
#include <linux/irq.h>


#if IS_ENABLED(CONFIG_EXTCON)
#include <linux/extcon.h>
#include <linux/extcon-provider.h>
#endif

#include "sunxi-log.h"
#include "sunxi_hdmirx_drv.h"
#include "sunxi_hdmirx_define.h"

struct sunxi_hdmirx_driver *g_hdmirx_drv;
static u8 reg_region;
static unsigned long start_reg;
static unsigned long read_count;
static struct sunxi_iomap_driver iomap_drv;
static struct dentry *g_hdmirx_debugfs_dir;

u8 debug_log_current_port_id;
u32 ghdmirx_log_level;
bool bhdmirx_clk_enable;
bool bhdmirx_suspend_enable;
bool bhdmirx_source_enable;
bool bhdmirx_cec_enable;
bool bhdmirx_cec_suspend_enable;

/**
 * @short List of the devices
 * Linked list that contains the installed devices
 */
static LIST_HEAD(devlist_global);

#if IS_ENABLED(CONFIG_EXTCON)
static const unsigned int sunxi_hdmirx_cable[] = {
	EXTCON_DISP_HDMI,
	EXTCON_NONE,
};
static struct extcon_dev *gHdmirx_extcon;
#endif

struct hdmirx_reg_t hdmirx_regs[] = {
	{"Help",                       0x00000, 0x00000},
	{"HDMI_MV_TOP",                0X01017, 0X01045 + 1},
	{"HDMI_PHY0_0",                0X000a7, 0x000fe + 1},
	{"HDMI_PHY0_1",                0x00183, 0x001Bf + 1},
	{"HDMI_PHY1_0",                0x008a7, 0x008fe + 1},
	{"HDMI_PHY1_1",                0x00983, 0x009bf + 1},
	{"HDMI_AUDIO_PLL",             0x80000, 0x8001B + 1},
	{"HDMI_LIB_MV_TOP",            0x41000, 0x41062 + 1},
	{"HDMI_RX_IP_00",              0x40000, 0x400f0 + 1},
	{"HDMI_RX_IP_01",              0x40103, 0x401FF + 1},
	{"HDMI_RX_IP_02",              0x40201, 0x402FF + 1},
	{"HDMI_RX_IP_03",              0x40300, 0x403FF + 1},
	{"HDMI_RX_IP_04",              0x40410, 0x4044C + 1},
	{"HDMI_RX_PHY_00",             0x400f1, 0x400ff + 1},
	{"HDMI_RX_PHY_01",             0x401A9, 0x401BF + 1},
};

const char *color_format_strings[] = {
	"YUV420_888",
	"YUV420_1088",
	"YUV420_101010",
	"YUV420_121212",

	"YUV422_888",
	"YUV422_1088",
	"YUV422_101010",
	"YUV422_121212",

	"YUV444_888",
	"YUV444_101010",
	"YUV444_121212",

	"RGB_888",
	"RGB_101010",
	"RGB_121212",

	"DETN_ALPHA_1_BIT",
	"YUV420_101010_P010_Low",
	"YUV420_101010_P010_High",

	"Max",
};

const char *source_id_strings[] = {
	"kSourceId_Dummy",
	"kSourceId_VideoDec",
	"kSourceId_Image",
	"kSourceId_HDMI_1",
	"kSourceId_HDMI_2",
	"kSourceId_HDMI_3",
	"kSourceId_HDMI_4",
	"kSourceId_CVBS_1",
	"kSourceId_CVBS_2",
	"kSourceId_CVBS_3",
	"kSourceId_ATV",
	"kSourceId_Max",
};

const char *audio_type_strings[] = {
	"UNKOWN",
	"L-PCM",
	"DSD",
	"DST",
	"HBR",
};

const signal_mode_mapping_t signal_mode_mappings[] = {
    // special mode
    {0,                            kDpHalSigId_NONE,        "NoSignal"},
    {AI_SIGNAL_MODE_UNKNOW,        kDpHalSigId_UNKNOWN,     "UnknownMode"},
    {AI_SIGNAL_MODE_NO_SIGNAL,     kDpHalSigId_NONE,        "NoSignal"},

    // SD
    {AI_SIGNAL_MODE_480I,          kDpHalSigId_480I,        "480I"},
    {AI_SIGNAL_MODE_480IX2,        kDpHalSigId_480I,        "480IX2"},
    {AI_SIGNAL_MODE_480P,          kDpHalSigId_480P,        "480P"},
    {AI_SIGNAL_MODE_480PX2,        kDpHalSigId_480P,        "480PX2"},
    {AI_SIGNAL_MODE_576I,          kDpHalSigId_576I,        "576I"},
    {AI_SIGNAL_MODE_576IX2,        kDpHalSigId_576I,        "576IX2"},
    {AI_SIGNAL_MODE_576P,          kDpHalSigId_576P,        "576P"},
    {AI_SIGNAL_MODE_576PX2,        kDpHalSigId_576P,        "576PX2"},

    // HD
    {AI_SIGNAL_MODE_720P,          kDpHalSigId_720P,        "720P"},
    {AI_SIGNAL_MODE_1080I,         kDpHalSigId_1080I,       "1080I"},
    {AI_SIGNAL_MODE_1080P,         kDpHalSigId_1080P,       "1080P"},

    // 4K and ultra HD
    {AI_SIGNAL_MODE_1440P2560,     kDpHalSigId_1440P2560,   "1440P2560"},
    {AI_SIGNAL_MODE_2160P1920,     kDpHalSigId_2160P1920,   "2160P1920"},
    {AI_SIGNAL_MODE_2160P3840,     kDpHalSigId_2160P3840,   "2160P3840"},
    {AI_SIGNAL_MODE_2160P4096,     kDpHalSigId_2160P4096,   "2160P4096"},

    // pc timing
    {AI_SIGNAL_MODE_640_350,       kDpHalSigId_XGA640350,   "640_350"},
    {AI_SIGNAL_MODE_640_400,       kDpHalSigId_XGA640400,   "640_400"},
    {AI_SIGNAL_MODE_640_480,       kDpHalSigId_XGA640480,   "640_480"},
    {AI_SIGNAL_MODE_720_400,       kDpHalSigId_XGA720400,   "720_400"},
    {AI_SIGNAL_MODE_720_576,       kDpHalSigId_XGA720576,   "720_576"},
    {AI_SIGNAL_MODE_800_600,       kDpHalSigId_XGA800600,   "800_600"},
    {AI_SIGNAL_MODE_832_624,       kDpHalSigId_XGA832624,   "832_624"},
    {AI_SIGNAL_MODE_848_480,       kDpHalSigId_XGA848480,   "848_480"},
    {AI_SIGNAL_MODE_852_480,       kDpHalSigId_XGA848480,   "852_480"},
    {AI_SIGNAL_MODE_960_600,       kDpHalSigId_XGA960600,   "960_600"},
    {AI_SIGNAL_MODE_1024_768,      kDpHalSigId_XGA1024768,  "1024_768"},
    {AI_SIGNAL_MODE_1152_864,      kDpHalSigId_XGA1152864,  "1152_864"},
    {AI_SIGNAL_MODE_1152_870,      kDpHalSigId_XGA1152870,  "1152_870"},
    {AI_SIGNAL_MODE_1152_900,      kDpHalSigId_XGA1152870,  "1152_900"},
    {AI_SIGNAL_MODE_1280_720,      kDpHalSigId_XGA1280720,  "1280_720"},
    {AI_SIGNAL_MODE_1280_768,      kDpHalSigId_XGA1280768,  "1280_768"},
    {AI_SIGNAL_MODE_1280_800,      kDpHalSigId_XGA1280800,  "1280_800"},
    {AI_SIGNAL_MODE_1280_960,      kDpHalSigId_XGA1280960,  "1280_960"},
    {AI_SIGNAL_MODE_1280_1024,     kDpHalSigId_XGA12801024, "1280_1024"},
    {AI_SIGNAL_MODE_1360_765,      kDpHalSigId_XGA1360768,  "1360_765"},
    {AI_SIGNAL_MODE_1360_768,      kDpHalSigId_XGA1360768,  "1360_768"},
    {AI_SIGNAL_MODE_1600_1200,     kDpHalSigId_XGA16001200, "1600_1200"},
    {AI_SIGNAL_MODE_1920_1080,     kDpHalSigId_XGA19201080, "1920_1080"},
    {AI_SIGNAL_MODE_1920_1200,     kDpHalSigId_XGA19201200, "1920_1200"},
    {AI_SIGNAL_MODE_1365_1024,     kDpHalSigId_XGA13651024, "1365_1024"},
    {AI_SIGNAL_MODE_1366_768,      kDpHalSigId_XGA1366768,  "1366_768"},
    {AI_SIGNAL_MODE_1440_900,      kDpHalSigId_XGA1440900,  "1440_900"},
    {AI_SIGNAL_MODE_1400_1050,     kDpHalSigId_XGA14001050, "1400_1050"},
    {AI_SIGNAL_MODE_1680_1050,     kDpHalSigId_XGA16801050, "1680_1050"},
    {AI_SIGNAL_MODE_1792_1344,     kDpHalSigId_XGA17921344, "1792_1344"},
    {AI_SIGNAL_MODE_1856_1392,     kDpHalSigId_XGA18561392, "1856_1392"},
    {AI_SIGNAL_MODE_2560_1440,     kDpHalSigId_XGA25601440, "2560_1440"},
    {AI_SIGNAL_MODE_3840_2160,     kDpHalSigId_XGA38402160, "3840_2160"},
    {AI_SIGNAL_MODE_4096_2160,     kDpHalSigId_XGA40962160, "4096_2160"},

    // special scan mode
    {AI_SIGNAL_MODE_720_480I,      kDpHalSigId_XGA480I,     "720_480I"},
    {AI_SIGNAL_MODE_720_240P,      kDpHalSigId_240P720,     "720_240P"},
    {AI_SIGNAL_MODE_720_288P,      kDpHalSigId_288P720,     "720_288P"},
    {AI_SIGNAL_MODE_640_480P,      kDpHalSigId_XGA480P,     "640_480P"},
    {AI_SIGNAL_MODE_240PX2,        kDpHalSigId_240P1440,    "240PX2"},
    {AI_SIGNAL_MODE_288PX2,        kDpHalSigId_288P1440,    "288PX2"},

    {-1, -1, NULL}
};

const colorspace_mapping_t colorspace_mappings[] = {
    {AI_SIGNAL_COLORSPACE_BT709,         kDpHalColorSpace_BT709,        "BT709"},
    {AI_SIGNAL_COLORSPACE_BT601,         kDpHalColorSpace_BT601,        "BT601"},
    {AI_SIGNAL_COLORSPACE_BT2020_NCLYCC, kDpHalColorSpace_BT2020_NCLYCC, "BT2020_NCLYCC"},
    {AI_SIGNAL_COLORSPACE_BT2020_CLYCC,  kDpHalColorSpace_BT2020_CLYCC, "BT2020_CLYCC"},
    {AI_SIGNAL_COLORSPACE_XVYCC,         kDpHalColorSpace_xvYCC,        "xvYCC"},
    {AI_SIGNAL_COLORSPACE_RGB,           kDpHalColorSpace_RGB,          "RGB"},
    {AG_SIGNAL_COLORSPACE_ALL_SIGNAL_CS, -1,                            "ALL_SIGNAL_CS"},
    {0,                                  kDpHalColorSpace_BT709,        "BT709"},
    {-1, -1, NULL}
};

unsigned int get_frame_rate(int frameRateMode)
{
	switch (frameRateMode) {
	case AI_SIGNAL_FRAMERATE_60: return 60000;
	case AI_SIGNAL_FRAMERATE_23_97: return 23970;
	case AI_SIGNAL_FRAMERATE_24: return 24000;
	case AI_SIGNAL_FRAMERATE_25: return 25000;
	case AI_SIGNAL_FRAMERATE_29_97: return 29970;
	case AI_SIGNAL_FRAMERATE_30: return 30000;
	case AI_SIGNAL_FRAMERATE_43: return 43000;
	case AI_SIGNAL_FRAMERATE_47_952: return 47952;
	case AI_SIGNAL_FRAMERATE_48: return 48000;
	case AI_SIGNAL_FRAMERATE_50: return 50000;
	case AI_SIGNAL_FRAMERATE_56: return 56000;
	case AI_SIGNAL_FRAMERATE_59_934: return 59934;
	case AI_SIGNAL_FRAMERATE_59_94: return 59940;
	case AI_SIGNAL_FRAMERATE_67: return 67000;
	case AI_SIGNAL_FRAMERATE_70: return 70000;
	case AI_SIGNAL_FRAMERATE_72: return 72000;
	case AI_SIGNAL_FRAMERATE_75: return 75000;
	case AI_SIGNAL_FRAMERATE_82: return 82000;
	case AI_SIGNAL_FRAMERATE_85: return 85000;
	case AI_SIGNAL_FRAMERATE_90: return 90000;
	case AI_SIGNAL_FRAMERATE_100: return 100000;
	case AI_SIGNAL_FRAMERATE_119_88: return 119880;
	case AI_SIGNAL_FRAMERATE_120: return 120000;
	case AG_SIGNAL_FRAMERATE_ALLEXCEPT120: return 120000;
	case AG_SIGNAL_FRAMERATE_PC: return 30000;
	case AG_SIGNAL_FRAMERATE_VIDEO: return 30000;
	case AI_SIGNAL_FRAMERATE_8: return 8000;
	case AI_SIGNAL_FRAMERATE_12: return 12000;
	case AI_SIGNAL_FRAMERATE_15: return 15000;
	case AI_SIGNAL_FRAMERATE_16: return 16000;
	case AG_SIGNAL_FRAMERATE_LOWFRAMERATE: return 1000;
	case AG_SIGNAL_FRAMERATE_HIGHFRAMERATE: return 200000;
	case AG_SIGNAL_FRAMERATE_FRAMERATEOVER30HZ: return 30000;
	default: return 0;
	}
}

u32 source_id_to_tfd(TSourceId source_id)
{
	u32 uc;

	switch (source_id) {
	case kSourceId_HDMI_1:
		uc = AI_SIGNAL_CHANNEL_HDMI1;
		break;
	case kSourceId_HDMI_2:
		uc = AI_SIGNAL_CHANNEL_HDMI2;
		break;
	case kSourceId_HDMI_3:
		uc = AI_SIGNAL_CHANNEL_HDMI3;
		break;
	default:
		uc = 0xf;
		break;
	}
	return uc;
}

u8 channel_to_port(u32 dwChannel)
{
	u8 uc;

	switch (dwChannel) {
	case AI_SIGNAL_CHANNEL_HDMI1:
		uc = HDMI_PORT1;
		break;
	case AI_SIGNAL_CHANNEL_HDMI2:
		uc = HDMI_PORT2;
		break;
	case AI_SIGNAL_CHANNEL_HDMI3:
		uc = HDMI_PORT3;
		break;
	default:
		uc = 0xf;
		break;
	}
	return uc;
}

dp_hal_sig_id_t ai_to_dp_hal_signal_mode(int ai_signal_mode)
{
	const signal_mode_mapping_t *map = signal_mode_mappings;

	while (map->description != NULL) {
		if (map->ai_signal_mode == ai_signal_mode) {
			return map->dp_hal_sig_id;
		}
		map++;
	}

	hdmirx_inf("Unknown AI signal mode: %d, default to UNKNOWN\n", ai_signal_mode);
	return kDpHalSigId_UNKNOWN;
}

const char *get_signal_mode_description_by_ai(int ai_signal_mode)
{
	const signal_mode_mapping_t *map = signal_mode_mappings;

	while (map->description != NULL) {
		if (map->ai_signal_mode == ai_signal_mode) {
			return map->description;
		}
		map++;
	}

	return "Unknown Mode";
}

dp_hal_color_space_t ai_to_dp_hal_colorspace(int ai_colorspace)
{
	const colorspace_mapping_t *map = colorspace_mappings;

	while (map->description != NULL) {
		if (map->ai_signal_colorspace == ai_colorspace) {
			return map->dp_hal_colorspace;
		}
		map++;
	}

	hdmirx_inf("Unknown AI colorspace: %d, default to BT709\n", ai_colorspace);
	return kDpHalColorSpace_BT709;
}

const char *get_colorspace_description_by_ai(int ai_colorspace)
{
	const colorspace_mapping_t *map = colorspace_mappings;

	while (map->description != NULL) {
		if (map->ai_signal_colorspace == ai_colorspace) {
			return map->description;
		}
		map++;
	}

	return "Unknown Color Space";
}

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
ssize_t _sunxi_hdmirx_edid_parse(char *buf)
{
	ssize_t n = 0;
	u8 edid_data[EDID_DATA_LEN] = {0};
	struct edid_info_s edid_info;
	hdmirx_core_edid_getedid(edid_data);

	memset(&edid_info, 0, sizeof(struct edid_info_s));
	hdmirx_core_edid_dumpedid(edid_data, buf, &n);
	hdmirx_core_edid_parse_block0(edid_data, &edid_info, buf, &n);
	hdmirx_core_edid_parse_cea_block(&(edid_data[128]), &edid_info,  buf, &n);
	hdmirx_core_edid_parse_print(&edid_info, buf, &n);

	return n;
}
#endif

ssize_t _sunxi_hdmirx_dump_SignalInfo(char *buf)
{
	TSignalInfo *g_signal_info;
	ssize_t n = 0;

	g_signal_info = disp_core_get_Signal_info();

	n += sprintf(buf + n, "video\n");
	n += sprintf(buf + n, "    source_id              = %s\n", source_id_strings[g_signal_info->source_id]);
	n += sprintf(buf + n, "    signal_id              = %s\n", get_signal_mode_description_by_ai(g_signal_info->signal_id));
	n += sprintf(buf + n, "    frame_rate             = %d\n", get_frame_rate(g_signal_info->frame_rate));
	n += sprintf(buf + n, "    b_interlace            = %d\n", g_signal_info->b_interlace);
	n += sprintf(buf + n, "    color_format           = %s\n", color_format_strings[g_signal_info->color_format]);
	n += sprintf(buf + n, "    color_space            = %s\n", get_colorspace_description_by_ai(g_signal_info->color_space));
	n += sprintf(buf + n, "    resolution.h_size      = %d\n", g_signal_info->timing.h_active);
	n += sprintf(buf + n, "    resolution.v_size      = %d\n", g_signal_info->timing.v_active);
	n += sprintf(buf + n, "    hdr_mode               = %d\n", g_signal_info->hdr_scheme);
	n += sprintf(buf + n, "    b_full_range           = %d\n", g_signal_info->b_full_range);
	n += sprintf(buf + n, "    b_dvi_mode             = %d\n", g_signal_info->b_dvi_mode);
	n += sprintf(buf + n, "    tmds_clock             = %d\n", g_signal_info->tmds_clock);
	n += sprintf(buf + n, "    pixel_repetition       = %d\n", g_signal_info->prmode);
	n += sprintf(buf + n, "    video_mute             = %d\n", g_hdmirx_drv->pDisplayModuleCtx->videomute);
	n += sprintf(buf + n, "audio\n");
	n += sprintf(buf + n, "    cts                    = %d\n", g_hdmirx_drv->pActivePort ?
														g_hdmirx_drv->pActivePort->PortCtx.audioCtx.ctx.CTS : 0);
	n += sprintf(buf + n, "    N                      = %d\n", g_hdmirx_drv->pActivePort ?
														g_hdmirx_drv->pActivePort->PortCtx.audioCtx.ctx.N : 0);
	n += sprintf(buf + n, "    audio_fs               = %d\n", g_hdmirx_drv->pActivePort ?
														g_hdmirx_drv->pActivePort->PortCtx.audioCtx.ctx.fs : 0);
	n += sprintf(buf + n, "    audio_PLLfs            = %d\n", g_hdmirx_drv->pActivePort ?
														g_hdmirx_drv->pActivePort->PortCtx.audioCtx.ctx.audioPLLfs : 0);
	n += sprintf(buf + n, "    audio_type             = %s\n", g_hdmirx_drv->pActivePort ?
														audio_type_strings[g_hdmirx_drv->pActivePort->PortCtx.audioCtx.ctx.audioType >> 4] : audio_type_strings[0]);
	n += sprintf(buf + n, "    fifo_errcnt            = %d\n", g_hdmirx_drv->pActivePort ?
														g_hdmirx_drv->pActivePort->PortCtx.audioCtx.ctx.fifoErrCnt : 0);
	n += sprintf(buf + n, "    audio_pkterrcnt        = %d\n", g_hdmirx_drv->pActivePort ?
														g_hdmirx_drv->pActivePort->PortCtx.audioCtx.ctx.audioPktErrCnt : 0);
	n += sprintf(buf + n, "    audio_mute             = %d\n", g_hdmirx_drv->pDisplayModuleCtx->audiomute);

	return n;
}

ssize_t _sunxi_hdmirx_dump_hdcp14(char *buf)
{
	THdcp14Info hdcp14_info;
	ssize_t n = 0;
	memset(&hdcp14_info, 0, sizeof(THdcp14Info));
	port_core_get_hdcp14_status(&hdcp14_info);

	n += sprintf(buf + n, "aksv                   = 0x%x 0x%x 0x%x 0x%x 0x%x\n", \
				hdcp14_info.aksv[0], hdcp14_info.aksv[1], hdcp14_info.aksv[2], \
				hdcp14_info.aksv[3], hdcp14_info.aksv[4]);
	n += sprintf(buf + n, "bksv                   = 0x%x 0x%x 0x%x 0x%x 0x%x\n", \
				hdcp14_info.bksv[0], hdcp14_info.bksv[1], hdcp14_info.bksv[2], \
				hdcp14_info.bksv[3], hdcp14_info.bksv[4]);
	n += sprintf(buf + n, "keyload                = %d\n", hdcp14_info.hdcpkey);
	n += sprintf(buf + n, "authenticate           = %d\n", hdcp14_info.auth);

	return n;
}

void _sunxi_hdmirx_get_timing(dp_hal_sig_info_t *g_dp_hal_timing)
{
	TSignalInfo *g_signal_info;
	g_signal_info = disp_core_get_Signal_info();

	g_dp_hal_timing->src_id = (dp_hal_src_id_t)g_signal_info->source_id;
	g_dp_hal_timing->signal_id = ai_to_dp_hal_colorspace(g_signal_info->signal_id);
	g_dp_hal_timing->frame_rate_x100 = get_frame_rate(g_signal_info->frame_rate);
	g_dp_hal_timing->b_interlace = g_signal_info->b_interlace;
	g_dp_hal_timing->color_format = (dp_hal_color_fmt_t)g_signal_info->color_format;
	g_dp_hal_timing->color_space = ai_to_dp_hal_colorspace(g_signal_info->color_space);
	g_dp_hal_timing->hdr_mode = (dp_hal_hdr_scheme_t)g_signal_info->color_format;
	g_dp_hal_timing->b_full_range = g_signal_info->b_full_range;
	g_dp_hal_timing->resolution.h_size = g_signal_info->timing.h_total;
	g_dp_hal_timing->resolution.v_size = g_signal_info->timing.v_total;
	g_dp_hal_timing->b_dvi_mode = g_signal_info->b_dvi_mode;
}

void _sunxi_hdmirx_set_portmap(TSourceId source_id, u8 soc_port_id)
{
	u8 i;
	HDMIPortMap_t *pMap = hdmirx_hw_get_portmap();
	hdmirx_inf("%s: source_id %d soc_port_id %d\n", __func__, source_id, soc_port_id);
	for (i = 0; i < HDMI_PORT_NUM; i++) {
		if (pMap[i].display_source_id == source_id) {
			hdmirx_inf("%s: Change Port(%d) Map, from %d to %d\n", __func__, \
			pMap[i].hdmi_port_id, pMap[i].mcu_port_id, soc_port_id);
			pMap[i].mcu_port_id = (MCUPortID_e)soc_port_id;
			break;
		}
	}

#if (HDMIRX_PORT_NEEDREMAP)
	port_core_set_remap(true);
#endif
}

// switch port, active<-->bg
void _sunxi_hdmirx_switch_port(struct THDMIRx_Port *pPort, bool isActive)
{
	if (!pPort)
		return;
	hdmirx_inf("%s: port id=%d isActive=%d tick=%d\n", __func__, pPort->PortCtx.PortID, isActive, get_current_tick());
	if (isActive) {
		// bg--->active
		port_core_set_is_activeport(pPort, true);
		datapath_core_connect_ddc_path(pPort);
		datapath_core_connect_link_path(pPort);
		datapath_core_connect_video_out_path(pPort);
		datapath_core_connect_audio_out_path(pPort);
	} else {
		// active-->bg
		port_core_set_is_activeport(pPort, false);
		datapath_core_disconnect_link_path(pPort);
		datapath_core_disconnect_video_out_path(pPort);
	}
}

void _sunxi_hdmirx_set_active_port(u8 PortID)
{
	u32 i;
	hdmirx_inf("%s: SetActivePort %d tick=%d\n", __func__, PortID, get_current_tick());
	// switch port
	if (g_hdmirx_drv->pActivePort) {
		hdmirx_inf("%s: pActivePort is ture!!\n", __func__);
		if (g_hdmirx_drv->pActivePort->PortCtx.PortID != PortID) {
			_sunxi_hdmirx_switch_port(g_hdmirx_drv->pActivePort, false);   //Cut away the original hdmi channel
			// find active port from BG
			for (i = 0; i < HDMI_PORT_NUM; i++) {
				struct THDMIRx_Port *pPort = g_hdmirx_drv->pPortArray[i];
				if (pPort->PortCtx.PortID == PortID) {
					g_hdmirx_drv->pActivePort = pPort;
					break;
				}
			}
			_sunxi_hdmirx_switch_port(g_hdmirx_drv->pActivePort, true);  //Cut to current channel
		} else
			_sunxi_hdmirx_switch_port(g_hdmirx_drv->pActivePort, true);  //from other source to active source

	} else {
		// find active port from BG
		// first select hdmi source
		hdmirx_inf("%s: pActivePort init!!\n", __func__);
		for (i = 0; i < HDMI_PORT_NUM; i++) {
			struct THDMIRx_Port *pPort = g_hdmirx_drv->pPortArray[i];
			hdmirx_inf("%s: pPort->PortCtx.PortID = %d PortID = %d\n", __func__, pPort->PortCtx.PortID, PortID);
			if (pPort->PortCtx.PortID == PortID) {
				g_hdmirx_drv->pActivePort = pPort;
				break;
			}
		}
		_sunxi_hdmirx_switch_port(g_hdmirx_drv->pActivePort, true);
	}
}

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
int _sunxi_hdmirx_cec_enable1(void)
{
	hdmirx_hw_cec_assist_ctrl();
	udelay(200);
	hdmirx_hw_cec_enable();
	return 0;
}

int _sunxi_hdmirx_cec_disable(void)
{
	hdmirx_hw_cec_disable();
	udelay(200);

	return 0;
}

s32 _sunxi_hdmirx_cec_Receive(unsigned char *msg, unsigned *size)
{
	return hdmirx_hw_cec_receive_frame(msg, size);
}

s32 _sunxi_hdmirx_cec_send(unsigned char *msg, unsigned size, unsigned frame_type)
{
	u32 dw_frame_type = 0;

	switch (frame_type) {
	case AW_HDMI_CEC_FRAME_TYPE_RETRY:
		dw_frame_type = CEC_CTRL_FRAME_TYP_RETRY;
		break;
	case AW_HDMI_CEC_FRAME_TYPE_NORMAL:
	default:
		dw_frame_type = CEC_CTRL_FRAME_TYP_NORMAL;
		break;
	case AW_HDMI_CEC_FRAME_TYPE_IMMED:
		dw_frame_type = CEC_CTRL_FRAME_TYP_IMMED;
		break;
	}
	return hdmirx_hw_cec_send_frame(msg, size, dw_frame_type);
}

int _sunxi_hdmirx_cec_set_logical_addr(unsigned int addr)
{
	return hdmirx_hw_cec_set_logical_addr(addr);
}

int _sunxi_hdmirx_cec_interrupt_get_state(void)
{
	u32 dw_state = hdmirx_hw_cec_interrupt_get_state();
	u32 state = 0;

	if (dw_state & IH_CEC_STAT0_WAKEUP_MASK)
		state |= AW_HDMI_CEC_STAT_WAKEUP;
	if (dw_state & IH_CEC_STAT0_DONE_MASK)
		state |= AW_HDMI_CEC_STAT_DONE;
	if (dw_state & IH_CEC_STAT0_EOM_MASK)
		state |= AW_HDMI_CEC_STAT_EOM;
	if (dw_state & IH_CEC_STAT0_NACK_MASK)
		state |= AW_HDMI_CEC_STAT_NACK;
	if (dw_state & IH_CEC_STAT0_ARB_LOST_MASK)
		state |= AW_HDMI_CEC_STAT_ARBLOST;
	if (dw_state & IH_CEC_STAT0_ERROR_INITIATOR_MASK)
		state |= AW_HDMI_CEC_STAT_ERROR_INIT;
	if (dw_state & IH_CEC_STAT0_ERROR_FOLLOW_MASK)
		state |= AW_HDMI_CEC_STAT_ERROR_FOLL;

	return state;
}

void _sunxi_hdmirx_cec_interrupt_clear_state(unsigned state)
{
	u32 dw_state = 0;

	if (state & AW_HDMI_CEC_STAT_WAKEUP)
		dw_state |= IH_CEC_STAT0_WAKEUP_MASK;
	if (state & AW_HDMI_CEC_STAT_DONE)
		dw_state |= IH_CEC_STAT0_DONE_MASK;
	if (state & AW_HDMI_CEC_STAT_EOM)
		dw_state |= IH_CEC_STAT0_EOM_MASK;
	if (state & AW_HDMI_CEC_STAT_NACK)
		dw_state |= IH_CEC_STAT0_NACK_MASK;
	if (state & AW_HDMI_CEC_STAT_ARBLOST)
		dw_state |= IH_CEC_STAT0_ARB_LOST_MASK;
	if (state & AW_HDMI_CEC_STAT_ERROR_INIT)
		dw_state |= IH_CEC_STAT0_ERROR_INITIATOR_MASK;
	if (state & AW_HDMI_CEC_STAT_ERROR_FOLL)
		dw_state |= IH_CEC_STAT0_ERROR_FOLLOW_MASK;

	hdmirx_hw_cec_interrupt_clear_state(dw_state);
}

#endif

bool _sunxi_hdmirx_enable(TSourceId source_id)
{
	HRESULT ret = disp_core_enable(_OUTPUT_MP_, source_id);
	hdmirx_inf("%s: source_id %d HDMIRx_Enable\n", __func__, source_id);

	if (SUCCEEDED(ret)) {
		return true;
	}

	return false;
}

bool _sunxi_hdmirx_after_enable(TSourceId source_id)
{
	u32 channel_id = source_id_to_tfd(source_id);
	hdmirx_inf("%s: source_id %d AfterEnable\n", __func__, source_id);
	_sunxi_hdmirx_set_active_port(channel_to_port(channel_id));
	CHECK_POINTER(g_hdmirx_drv->pActivePort, E_FAIL);
	disp_core_after_enable();
	if (!g_hdmirx_drv->pActivePort->PortCtx.is5V) {
		disp_core_set_signal(AI_SIGNAL_MODE_NO_SIGNAL, &g_hdmirx_drv->pActivePort->PortCtx);
	}

	return true;
}

bool _sunxi_hdmirx_disable(void)
{
	HRESULT ret = disp_core_disable(_OUTPUT_MP_);
	hdmirx_inf("%s: HDMIRx_Disable\n", __func__);

	// for power saving, disable clk
	hdmirx_hw_mvtop_icg_enable(0, false);

	if (SUCCEEDED(ret)) {
		return true;
	}

	return false;
}

static int _sunxi_hdmirx_scan_task(void *parg)
{
	u8 i;
	hdmirx_inf("throop HDMIRx_ScanTask\n");
	while (1) {
		if (kthread_should_stop())
			break;

		for (i = 0; i < sizeof_array(g_hdmirx_drv->pPortArray); i++) {
			port_core_event_task(i + 1);
		}

		msleep(10);
	}
	return 0;
}

int _sunxi_hdmirx_scan_thread_init(void)
{
	g_hdmirx_drv->hdmirx_scan_task = kthread_create(_sunxi_hdmirx_scan_task, (void *)0, "hdmirx scan");
	if (IS_ERR(g_hdmirx_drv->hdmirx_scan_task)) {
		hdmirx_err("%s: Unable to start kernel thread %s.\n",
				__func__, "hdmirx scan");
		g_hdmirx_drv->hdmirx_scan_task = NULL;
		return -1;
	}
	wake_up_process(g_hdmirx_drv->hdmirx_scan_task);
	return 0;
}

void _sunxi_hdmirx_scan_thread_exit(void)
{
	if (g_hdmirx_drv->hdmirx_scan_task) {
		kthread_stop(g_hdmirx_drv->hdmirx_scan_task);
		g_hdmirx_drv->hdmirx_scan_task = NULL;
	}
}

static int _sunxi_hdmirx_hdcp_task(void *parg)
{
	hdmirx_inf("throop HDMIRx_HdcpTask\n");

	while (1) {
		if (kthread_should_stop())
			break;

		if (g_hdmirx_drv->pActivePort) {
			debug_log_current_port_id = g_hdmirx_drv->pActivePort->PortCtx.PortID;
			//hdmirx_inf("1debug_log_current_port_id = %d\n", debug_log_current_port_id);
			port_core_hdcp_task(debug_log_current_port_id);
		}
		msleep(1);
	}
	return 0;
}

int _sunxi_hdmirx_hdcp_thread_init(void)
{
	hdmirx_inf("%s: start.\n", __func__);

	g_hdmirx_drv->hdmirx_hdcp_task = kthread_create(_sunxi_hdmirx_hdcp_task, (void *)0, "hdmirx hdcp");
	if (IS_ERR(g_hdmirx_drv->hdmirx_hdcp_task)) {
		hdmirx_err("%s: Unable to start kernel thread %s.\n",
				__func__, "hdmirx hdcp");
		g_hdmirx_drv->hdmirx_hdcp_task = NULL;
		return -1;
	}
	wake_up_process(g_hdmirx_drv->hdmirx_hdcp_task);
	return 0;
}

void _sunxi_hdmirx_hdcp_thread_exit(void)
{
	if (g_hdmirx_drv->hdmirx_hdcp_task) {
		kthread_stop(g_hdmirx_drv->hdmirx_hdcp_task);
		g_hdmirx_drv->hdmirx_hdcp_task = NULL;
	}
}

static int _sunxi_hdmirx_statemachine_task(void *parg)
{
	hdmirx_inf("throop HDMIRx_StateMachineTask\n");

	while (1) {
		if (kthread_should_stop())
			break;

		if (g_hdmirx_drv->pActivePort) {
			debug_log_current_port_id = g_hdmirx_drv->pActivePort->PortCtx.PortID;
			//hdmirx_inf("1debug_log_current_port_id = %d\n", debug_log_current_port_id);
			port_core_statemachine_task(debug_log_current_port_id);
		}
		msleep(10);
	}
	return 0;
}

int _sunxi_hdmirx_statemachine_thread_init(void)
{
	hdmirx_inf("%s: start.\n", __func__);
	g_hdmirx_drv->hdmirx_statemachine_task = kthread_create(_sunxi_hdmirx_statemachine_task, (void *)0, "hdmirx statemachine");
	if (IS_ERR(g_hdmirx_drv->hdmirx_statemachine_task)) {
		hdmirx_err("%s: Unable to start kernel thread %s.\n",
				__func__, "hdmirx statemachine");
		g_hdmirx_drv->hdmirx_statemachine_task = NULL;
		return -1;
	}
	wake_up_process(g_hdmirx_drv->hdmirx_statemachine_task);
	return 0;
}

void _sunxi_hdmirx_statemachine_thread_exit(void)
{
	if (g_hdmirx_drv->hdmirx_statemachine_task) {
		kthread_stop(g_hdmirx_drv->hdmirx_statemachine_task);
		g_hdmirx_drv->hdmirx_statemachine_task = NULL;
	}
}

int _sunxi_hdmirx_init_thread(void)
{
	if (_sunxi_hdmirx_statemachine_thread_init() != 0) {
		hdmirx_err("%s: hdmirx statemachine thread init failed!!!\n", __func__);
		return -1;
	}

	if (_sunxi_hdmirx_hdcp_thread_init() != 0) {
		hdmirx_err("%s: hdmirx hdcp thread init failed!!!\n", __func__);
		return -1;
	}

	if (_sunxi_hdmirx_scan_thread_init() != 0) {
		hdmirx_err("%s: hdmirx scan thread init failed!!!\n", __func__);
		return -1;
	}

	return 0;
}

void _sunxi_hdmirx_set_regbase(void)
{
	hdmirx_hw_set_regbase(g_hdmirx_drv->reg_base_vs, g_hdmirx_drv->reg_hdmirx_top);
	hdmirx_audio_hw_set_regbase(g_hdmirx_drv->reg_base_vs);
	hdmirx_video_hw_set_regbase(g_hdmirx_drv->reg_base_vs);
	hdmirx_hw_set_hdmirxtop_cfg();

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
	hdmirx_hw_edid_set_regbase(g_hdmirx_drv->reg_edid_top);
	hdmirx_hw_edid_set_5v_cfg();
#endif
	hdmirx_hw_set_vincap_enable();
}

int _sunxi_hdmirx_init(void)
{
	u32 i;
	int ret = 0;
	hdmirx_inf("%s: start.\n", __func__);

	_sunxi_hdmirx_set_regbase();

	g_hdmirx_drv->pActivePort = NULL;

	g_hdmirx_drv->pDisplayModuleCtx = kzalloc(sizeof(struct THDMIRx_DisplayModuleCtx), GFP_KERNEL);
	if (!g_hdmirx_drv->pDisplayModuleCtx) {
		hdmirx_err("%s: could not allocated pDisplayModuleCtx!\n", __func__);
		return -1;
	}

	g_hdmirx_drv->pDataPath = kzalloc(sizeof(struct THDMIRx_DataPath), GFP_KERNEL);
	if (!g_hdmirx_drv->pDataPath) {
		hdmirx_err("%s: could not allocated pDataPath!\n", __func__);
		return -1;
	}

	memset(g_hdmirx_drv->pPortArray, 0, sizeof(struct THDMIRx_Port *) * HDMI_PORT_NUM);
	disp_core_init(g_hdmirx_drv->pDisplayModuleCtx);
	datapath_core_init(g_hdmirx_drv->pDataPath);
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
	hdmirx_core_edid_init();
#endif
	for (i = 0; i < HDMI_PORT_NUM; i++) {
		g_hdmirx_drv->pPortArray[i] = kzalloc(sizeof(struct THDMIRx_Port), GFP_KERNEL);
		if (!g_hdmirx_drv->pPortArray[i]) {
			hdmirx_err("%s: could not allocated pPortArray!\n", __func__);
			return -1;
		}
		port_core_init(i, g_hdmirx_drv->pPortArray[i], g_hdmirx_drv->pDisplayModuleCtx);
		datapath_core_set_portarray(g_hdmirx_drv->pPortArray[i]);
	}

	ret = _sunxi_hdmirx_init_thread();
	if (ret != 0) {
		hdmirx_err("%s: sunxi hdmi initial thread failed!!!\n", __func__);
		return -1;
	}

	return 0;
}

void _sunxi_hdmirx_exit(void)
{
	int i;
	kfree(g_hdmirx_drv->pDisplayModuleCtx);
	for (i = 0; i < HDMI_PORT_NUM; i++) {
		if (g_hdmirx_drv->pPortArray[i]->pHDMIRxEvent.pEventQueue) {
			kfifo_free(g_hdmirx_drv->pPortArray[i]->pHDMIRxEvent.pEventQueue);
			kfree(g_hdmirx_drv->pPortArray[i]->pHDMIRxEvent.pEventQueue);
			hdmirx_inf("kfifo_free\n");
		}

		if (g_hdmirx_drv->pPortArray[i]) {
			kfree(g_hdmirx_drv->pPortArray[i]);
			hdmirx_inf("kfree pPortArray\n");
		}
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
		hdmirx_core_edid_deinit_hpdtimer(i);
#endif
	}
	kfree(g_hdmirx_drv->pDataPath);
}

static int __parse_dump_str(const char *buf, size_t size,
				unsigned long *start, unsigned long *end)
{
	char *ptr = NULL;
	char *ptr2 = (char *)buf;
	int ret = 0, times = 0;

	/* Support single address mode, some time it haven't ',' */
next:

	/* Default dump only one register(*start =*end).
	If ptr is not NULL, we will cover the default value of end. */
	if (times == 1)
		*start = *end;

	if (!ptr2 || (ptr2 - buf) >= size)
		goto out;

	ptr = ptr2;
	ptr2 = strnchr(ptr, size - (ptr - buf), ',');
	if (ptr2) {
		*ptr2 = '\0';
		ptr2++;
	}

	ptr = strim(ptr);
	if (!strlen(ptr))
		goto next;

	ret = kstrtoul(ptr, 16, end);
	if (!ret) {
		times++;
		goto next;
	} else {
		hdmirx_wrn("String syntax errors: %s\n", ptr);
	}

out:
	return ret;
}

static ssize_t hdmirx_reg_dump_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	ssize_t n = 0;
	int i = 0;

	if ((!reg_region) || (reg_region > ((sizeof(hdmirx_regs) / sizeof(struct hdmirx_reg_t)) - 1))) {
		/* print help information */
		n += sprintf(buf + n, "echo [region_number] > /sys/class/hdmirx/hdmirx/attr/reg_dump\n");
		n += sprintf(buf + n, "cat /sys/class/hdmirx/hdmirx/attr/reg_dump\n");

		n += sprintf(buf + n, "\nregion_number:\n");
		for (i = 1; i < (sizeof(hdmirx_regs) / sizeof(struct hdmirx_reg_t)); i++) {
			n += sprintf(buf + n, "%d: %s\n", i, hdmirx_regs[i].name);
		}

		reg_region = 0;
		return n;
	}

	/* start to dump register */
	n += sprintf(buf + n, "\n%d: %s\n", reg_region, hdmirx_regs[reg_region].name);

	for (i = hdmirx_regs[reg_region].start; i < hdmirx_regs[reg_region].end; i++) {
		if ((i % 16) == 0 || i == hdmirx_regs[reg_region].start) {
			if ((i + 0x0f) < hdmirx_regs[reg_region].end) {
				n += sprintf(buf + n, "\n0x%04x-0x%04x:",
						i, (i + 0x0f) - (i % 16));
			} else {
				n += sprintf(buf + n, "\n0x%04x-0x%04x:",
						i, hdmirx_regs[reg_region].end-1);
			}
		}

		n += sprintf(buf + n, " 0x%02x", _sunxi_hdmirx_drv_read(i));
	}
	n += sprintf(buf + n, "\n");

	reg_region = 0;
	return n;
}

ssize_t hdmirx_reg_dump_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	char *end;
	reg_region = (u8)simple_strtoull(buf, &end, 0);
	return count;
}

static ssize_t hdmirx_reg_read_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	ssize_t n = 0;
	int i;
	int j;

	if (!read_count) {
		n += sprintf(buf + n, "[Usage]\n");
		n += sprintf(buf + n, "    echo offset count > reg_read; cat reg_read\n");
		n += sprintf(buf + n, "[Params]\n");
		n += sprintf(buf + n, "    offset: register offset address\n");
		n += sprintf(buf + n, "    count : read count\n");
		n += sprintf(buf + n, "    offset + count < 1MB\n");
		return n;
	}

	n += sprintf(buf + n, "start_reg: 0x%lx count: %ld\n",
			start_reg, read_count);

	for (i = start_reg; i < start_reg + read_count; i++) {
		/* print address */
		if (((i % 16) == 0) || (i == start_reg)) {
			if ((i + 0x0f) < (start_reg + read_count)) {
				n += sprintf(buf + n, "\n0x%04x-0x%04x:",
						i, (i + 0x0f) - (i % 16));
			} else {
				n += sprintf(buf + n, "\n0x%04x-0x%04x:",
						i, (unsigned int)(start_reg + read_count - 1));
			}
		}

		/* align first line */
		if (i == start_reg) {
			for (j = 0; j < (i % 16); j++)
					n += sprintf(buf + n, " 	");
		}
		printk("i = %d\n", i);
		n += sprintf(buf + n, " 0x%02x", _sunxi_hdmirx_drv_read(i));
	}
	n += sprintf(buf + n, "\n");

	start_reg = 0;
	read_count = 0;
	return n;
}

ssize_t hdmirx_reg_read_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	u8 *separator;

	separator = strchr(buf, ',');
	if (separator != NULL) {
		if (__parse_dump_str(buf, count, &start_reg, &read_count)) {
			hdmirx_err("%s: parse buf error: %s\n", __func__, buf);
			return -EINVAL;
		}
	} else {
		separator = strchr(buf, ' ');
		if (separator != NULL) {
			start_reg = simple_strtoul(buf, NULL, 0);
			read_count = simple_strtoul(separator + 1, NULL, 0);
		} else {
			start_reg = simple_strtoul(buf, NULL, 0);
			read_count = 1;
		}
	}

	if (start_reg + read_count > 0x100000) {
		hdmirx_err("%s: start_reg + read_count must no more than 0xFFFFF\n", __func__);
		start_reg = 0;
		read_count = 0;
		return -EINVAL;
	}
	return count;
}

static ssize_t hdmirx_reg_write_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	ssize_t n = 0;
	n += sprintf(buf + n, "[Usage]\n");
	n += sprintf(buf + n, "    echo offset value > reg_write\n");
	n += sprintf(buf + n, "[Params]\n");
	n += sprintf(buf + n, "    offset: register offset address\n");
	n += sprintf(buf + n, "    value : write value\n");
	return n;
}

ssize_t hdmirx_reg_write_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	unsigned long reg_addr = 0;
	unsigned long value = 0;
	u8 *separator1 = NULL;
	u8 *separator2 = NULL;

	separator1 = strchr(buf, ',');
	separator2 = strchr(buf, ' ');
	if (separator1 != NULL) {
		if (__parse_dump_str(buf, count, &reg_addr, &value)) {
			hdmirx_err("%s: parse buf error: %s\n", __func__, buf);
			return -EINVAL;
		}
		goto cmd_write;
	} else if (separator2 != NULL) {
		reg_addr = simple_strtoul(buf, NULL, 0);
		value = simple_strtoul(separator2 + 1, NULL, 0);
		goto cmd_write;
	} else {
		hdmirx_err("%s: error input: %s\n", __func__, buf);
		return -EINVAL;
	}

cmd_write:
	hdmirx_inf("write reg: 0x%lx value: %lx\n",
		reg_addr, value);
	_sunxi_hdmirx_drv_write(reg_addr, value);

	return count;
}

static ssize_t hdmirx_eq_init_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	unsigned int tmp[4];
	ssize_t n = 0;
	hdmirx_hw_get_eq_init(tmp);
	n += sprintf(buf + n, "[Usage]\n");
	n += sprintf(buf + n, "    echo value0 value1 value2 value3 > eq_init\n");
	n += sprintf(buf + n, "[Params]\n");
	n += sprintf(buf + n, "    example: echo 0x24 0x1ff 0x307 0x2c0 > eq_init\n");
	n += sprintf(buf + n, "[Current value]\n");
	n += sprintf(buf + n, "    0x%x 0x%x 0x%x 0x%x\n", tmp[0], tmp[1], tmp[2], tmp[3]);

	return n;
}

ssize_t hdmirx_eq_init_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	unsigned int tmp[4];
	int parsed;

	if (count < 1)
		return -EINVAL;

	parsed = sscanf(buf, "0x%x 0x%x 0x%x 0x%x",
					&tmp[0], &tmp[1], &tmp[2], &tmp[3]);
	if (parsed != 4) {
		hdmirx_err("Need exactly 4 space-separated hex values\n");
		return -EINVAL;
	}

	hdmirx_hw_set_eq_init(tmp);

	return count;
}

static ssize_t hdmirx_debug_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	ssize_t n = 0;

	n += sprintf(buf + n, "Current debug=%d\n\n", ghdmirx_log_level);

	n += sprintf(buf + n, "hdmi log debug level:\n");
	n += sprintf(buf + n, "debug = 1, print video log\n");
	n += sprintf(buf + n, "debug = 2, print edid log\n");
	n += sprintf(buf + n, "debug = 3, print audio log\n");
	n += sprintf(buf + n, "debug = 4, print video+edid+audio log\n");
	n += sprintf(buf + n, "debug = 5, print cec log\n");
	n += sprintf(buf + n, "debug = 6, print hdcp log\n");
	n += sprintf(buf + n, "debug = 7, print event log\n");
	n += sprintf(buf + n, "debug = 8, print pack log\n");
	n += sprintf(buf + n, "debug = 9, print port log\n");
	n += sprintf(buf + n, "debug = 10, print all of the logs above\n");
	n += sprintf(buf + n, "debug = 11, print all of the logs above and trace log\n");

	return n;
}

static ssize_t hdmirx_debug_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	if (count < 1)
		return -EINVAL;

	if (strncmp(buf, "11", 2) == 0)
		ghdmirx_log_level = 11;
	else if (strncmp(buf, "10", 2) == 0)
		ghdmirx_log_level = 10;
	else if (strncmp(buf, "9", 1) == 0)
		ghdmirx_log_level = 9;
	else if (strncmp(buf, "8", 1) == 0)
		ghdmirx_log_level = 8;
	else if (strncmp(buf, "7", 1) == 0)
		ghdmirx_log_level = 7;
	else if (strncmp(buf, "6", 1) == 0)
		ghdmirx_log_level = 6;
	else if (strncmp(buf, "5", 1) == 0)
		ghdmirx_log_level = 5;
	else if (strncmp(buf, "4", 1) == 0)
		ghdmirx_log_level = 4;
	else if (strncmp(buf, "3", 1) == 0)
		ghdmirx_log_level = 3;
	else if (strncmp(buf, "2", 1) == 0)
		ghdmirx_log_level = 2;
	else if (strncmp(buf, "1", 1) == 0)
		ghdmirx_log_level = 1;
	else if (strncmp(buf, "0", 1) == 0)
		ghdmirx_log_level = 0;
	else
		hdmirx_err("%s: invalid input: %s\n", __func__, buf);

	hdmirx_inf("set hdmirx debug level: %d\n", ghdmirx_log_level);
	return count;
}

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
static ssize_t hdmirx_edid_dump_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	return _sunxi_hdmirx_edid_parse(buf);
}

ssize_t hdmirx_edid_dump_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	return 0;
}
#endif

static ssize_t hdmirx_signal_dump_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	return _sunxi_hdmirx_dump_SignalInfo(buf);
}

ssize_t hdmirx_signal_dump_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	return 0;
}

static ssize_t hdmirx_status_dump_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	return port_core_dump_status(buf);
}

ssize_t hdmirx_status_dump_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	return 0;
}

static ssize_t hdmirx_hdcp14_dump_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	return _sunxi_hdmirx_dump_hdcp14(buf);
}

ssize_t hdmirx_hdcp14_dump_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{
	return 0;
}

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
static ssize_t hdmirx_cec_msg_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	ssize_t n = 0;
	n += sprintf(buf + n, "[Usage]\n");
	n += sprintf(buf + n, "    echo tx/rx msg > cec_msg\n");
	n += sprintf(buf + n, "[Example]\n");
	n += sprintf(buf + n, "    send message: echo tx 0x0f 0x84 0x00 0x00 0x00 > cec_msg\n");
	n += sprintf(buf + n, "    recv message: echo rx 0x40 0x36 > cec_msg\n");
	return n;
}

ssize_t hdmirx_cec_msg_store(struct device *dev,
		struct device_attribute *attr, const char *buf, size_t count)
{

	int len = 0;
	int i = 0;
	int tx_rx;
	unsigned long msg[16] = {0};
	unsigned char pmsg[16] = {0};
	char *token;

	if (strstr(buf, "tx") != NULL) {
		tx_rx = 0;
		printk("send msg\n");
	} else if (strstr(buf, "rx") != NULL) {
		tx_rx = 1;
		printk("rec msg\n");
	} else {
		printk("error\n");
		return -EINVAL;
	}

	while ((token = strsep((char **)&buf, " ")) != NULL && len < 16) {
		if (strncmp(token, "0x", 2) == 0 && strlen(token) > 2) {
			if (kstrtoul(token + 2, 16, &msg[len]) != 0) {
				return -EINVAL;
			}
			len++;
		}
	}

	for (i = 0; i < len; ++i) {
		pmsg[i] = (unsigned char)msg[i];
		printk("pmsg[%d] = 0x%x\n", i, pmsg[i]);
	}

	_sunxi_hdmirx_cec_msg_debug(tx_rx, pmsg, len);

	return count;
}

static ssize_t hdmirx_cec_dump_show(struct device *dev,
		struct device_attribute *attr, char *buf)
{
	ssize_t n = 0;

	n += _sunxi_hdmirx_cec_dump_info(buf + n);

	return n;
}
#endif

static DEVICE_ATTR(reg_dump, 0664,
		hdmirx_reg_dump_show, hdmirx_reg_dump_store);

static DEVICE_ATTR(reg_read, 0664,
		hdmirx_reg_read_show, hdmirx_reg_read_store);

static DEVICE_ATTR(reg_write, 0664,
		hdmirx_reg_write_show, hdmirx_reg_write_store);

static DEVICE_ATTR(eq_init, 0664,
		hdmirx_eq_init_show, hdmirx_eq_init_store);

static DEVICE_ATTR(debug, 0664,
		hdmirx_debug_show, hdmirx_debug_store);


#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
static DEVICE_ATTR(edid_dump, 0664,
		hdmirx_edid_dump_show, hdmirx_edid_dump_store);
#endif

static DEVICE_ATTR(signal_dump, 0664,
		hdmirx_signal_dump_show, hdmirx_signal_dump_store);

static DEVICE_ATTR(status_dump, 0664,
		hdmirx_status_dump_show, hdmirx_status_dump_store);

static DEVICE_ATTR(hdcp14_dump, 0664,
		hdmirx_hdcp14_dump_show, hdmirx_hdcp14_dump_store);

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
static DEVICE_ATTR(cec_dump, 0444,
		hdmirx_cec_dump_show, NULL);

static DEVICE_ATTR(cec_msg, 0664,
		hdmirx_cec_msg_show, hdmirx_cec_msg_store);
#endif

static struct attribute *hdmirx_attributes[] = {
	/* reg */
	&dev_attr_reg_dump.attr,
	&dev_attr_reg_read.attr,
	&dev_attr_reg_write.attr,
	&dev_attr_eq_init.attr,
	&dev_attr_debug.attr,
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
	&dev_attr_edid_dump.attr,
#endif
	&dev_attr_signal_dump.attr,
	&dev_attr_status_dump.attr,
	&dev_attr_hdcp14_dump.attr,
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
	&dev_attr_cec_dump.attr,
	&dev_attr_cec_msg.attr,
#endif
	NULL
};

static struct attribute_group hdmirx_attribute_group = {
	.name = "attr",
	.attrs = hdmirx_attributes
};

bool sunxi_hdmirx_drv_ishdmisource(TSourceId source_id)
{
	if (source_id > kSourceId_Image && source_id < kSourceId_HDMI_1 + HDMI_PORT_NUM) {
		return true;
	}
	return false;
}

int sunxi_hdmirx_drv_isvalidsource(TSourceId source_id)
{
	if (source_id > kSourceId_Dummy && source_id < kSourceId_Max) {
		return 0;
	}
	hdmirx_err("source_id is not valid: %d\n", source_id);
	return -1;
}

void sunxi_hdmirx_drv_setsource(TSourceId source_id)
{
	if (bhdmirx_source_enable) {
		_sunxi_hdmirx_disable();
		bhdmirx_source_enable = false;
	}

	if (!bhdmirx_source_enable && sunxi_hdmirx_drv_ishdmisource(source_id)) {
		_sunxi_hdmirx_enable(source_id);
		_sunxi_hdmirx_after_enable(source_id);
		bhdmirx_source_enable = true;
	}
}

void _sunxi_hdmirx_drv_write(uintptr_t addr, u32 data)
{
	writeb((u8)data, (volatile void __iomem *)(
		g_hdmirx_drv->reg_base_vs + addr));
}

u32 _sunxi_hdmirx_drv_read(uintptr_t addr)
{
	return (u32)readb((volatile void __iomem *)(
		g_hdmirx_drv->reg_base_vs + addr));
}

int sunxi_hdmirx_dts_parse_clk(struct platform_device *pdev)
{
	/* get vs master control clock */
	g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_dtl = devm_clk_get(&pdev->dev, "clk_hdmi_rx_dtl");
	if (IS_ERR(g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_dtl)) {
		hdmirx_err("%s: fail to get clk for master control\n", __func__);
		g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_dtl = NULL;
	}

	g_hdmirx_drv->sunxi_clock.clk_bus_tv_msi_lite_ahb = devm_clk_get(&pdev->dev, "clk_bus_tv_msi_lite_ahb");
	if (IS_ERR(g_hdmirx_drv->sunxi_clock.clk_bus_tv_msi_lite_ahb)) {
		hdmirx_err("%s: fail to get clk_bus_tv_msi_lite_ahb\n", __func__);
		g_hdmirx_drv->sunxi_clock.clk_bus_tv_msi_lite_ahb = NULL;
	}

	g_hdmirx_drv->sunxi_clock.clk_bus_tvin_sys_ahb = devm_clk_get(&pdev->dev, "clk_bus_tvin_sys_ahb");
	if (IS_ERR(g_hdmirx_drv->sunxi_clock.clk_bus_tvin_sys_ahb)) {
		hdmirx_err("%s: fail to get clk_bus_tvin_sys_ahb\n", __func__);
		g_hdmirx_drv->sunxi_clock.clk_bus_tvin_sys_ahb = NULL;
	}

	/* get clock of tcon_tv supply data to hrc */
	g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_cb = devm_clk_get(&pdev->dev, "clk_hdmi_rx_cb");
	if (IS_ERR(g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_cb)) {
		hdmirx_err("%s: fail to get clk for colorbar\n", __func__);
		g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_cb = NULL;
	}

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
	hdmirx_inf("cec");
	g_hdmirx_drv->sunxi_clock.clk_hdmi_cec_clk32k = devm_clk_get(&pdev->dev, "clk_hdmi_cec_clk32k");
	if (IS_ERR(g_hdmirx_drv->sunxi_clock.clk_hdmi_cec_clk32k)) {
		hdmirx_err("%s: fail to get clk for hdmirx cec clk32k\n", __func__);
		return -1;
	}

	g_hdmirx_drv->sunxi_clock.clk_cec_peri_gate = devm_clk_get(&pdev->dev, "clk_cec_peri_gate");
	if (IS_ERR(g_hdmirx_drv->sunxi_clock.clk_cec_peri_gate)) {
		hdmirx_err("%s: fail to get clk for hdmirx cec peri gate\n", __func__);
		return -1;
	}

	g_hdmirx_drv->sunxi_clock.clk_hdmi_cec = devm_clk_get(&pdev->dev, "clk_hdmi_cec");
	if (IS_ERR(g_hdmirx_drv->sunxi_clock.clk_hdmi_cec)) {
		hdmirx_err("%s: fail to get clk for hdmirx cec hdmi cec\n", __func__);
		return -1;
	}
#endif

	/* get clock for busgating reset */
	g_hdmirx_drv->sunxi_clock.clk_bus_hdmi_rx = devm_clk_get(&pdev->dev, "clk_bus_hdmi_rx");
	if (IS_ERR(g_hdmirx_drv->sunxi_clock.clk_bus_hdmi_rx)) {
		hdmirx_err("%s: fail to get clk busgating reset\n", __func__);
		g_hdmirx_drv->sunxi_clock.clk_bus_hdmi_rx = NULL;
	}

#ifdef rst_bus_hdmi
	g_hdmirx_drv->sunxi_clock.rst_bus_hdmi_rx = devm_reset_control_get(&pdev->dev, "rst_bus_hdmi_rx");
	if (IS_ERR(g_hdmirx_drv->sunxi_clock.rst_bus_hdmi_rx)) {
		hdmirx_err("%s: fail to get rst_bus_hdmi_rx\n", __func__);
		return -1;
	}

	g_hdmirx_drv->sunxi_clock.rst_bus_tv_msi_lite = devm_reset_control_get(&pdev->dev, "rst_bus_tv_msi_lite");
	if (IS_ERR(g_hdmirx_drv->sunxi_clock.rst_bus_tv_msi_lite)) {
		hdmirx_err("%s: fail to get rst_bus_tv_msi_lite\n", __func__);
		return -1;
	}

	g_hdmirx_drv->sunxi_clock.rst_bus_tvin = devm_reset_control_get(&pdev->dev, "rst_bus_tvin");
	if (IS_ERR(g_hdmirx_drv->sunxi_clock.rst_bus_tvin)) {
		hdmirx_err("%s: fail to get rst_bus_tvin\n", __func__);
		return -1;
	}
#endif

	return 0;
}

int sunxi_hdmirx_dts_parse_basic_info(struct platform_device *pdev)
{
	uintptr_t reg_base = 0x0;
	int counter = 0;

	/* iomap hdmi register base address */
	reg_base = (uintptr_t __force)of_iomap(pdev->dev.of_node, counter);
	if (reg_base == 0) {
		hdmirx_err("%s: Unable to map hdmi registers\n", __func__);
		return -EINVAL;
	}
	g_hdmirx_drv->reg_base_vs = reg_base;
	counter++;

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
	/* iomap edid top register base address */
	reg_base = (uintptr_t __force)of_iomap(pdev->dev.of_node, counter);
	if (reg_base == 0) {
		hdmirx_err("%s: Unable to map edid top registers\n", __func__);
		return -EINVAL;
	}
	g_hdmirx_drv->reg_edid_top = reg_base;
	counter++;
#endif

	/* iomap hdmirx top register base address */
	reg_base = (uintptr_t __force)of_iomap(pdev->dev.of_node, counter);
	if (reg_base == 0) {
		hdmirx_err("%s: Unable to map edid top registers\n", __func__);
		return -EINVAL;
	}
	g_hdmirx_drv->reg_hdmirx_top = reg_base;
	counter++;

	return 0;
}

int _sunxi_hdmirx_init_resoure(struct platform_device *pdev)
{
	int ret = 0x0;
	ret = sunxi_hdmirx_dts_parse_basic_info(pdev);
	if (ret != 0) {
		hdmirx_err("%s: sunxi dts parse basic info failed!!!\n", __func__);
		return -1;
	}

	ret = sunxi_hdmirx_dts_parse_clk(pdev);
	if (ret != 0) {
		hdmirx_err("%s: sunxi dts parse clock info failed!!!\n", __func__);
		return -1;
	}

	/* get dts params */
	if (device_property_read_u32(&pdev->dev, "hdmi_num", &g_hdmirx_drv->sunxi_dts.hdmi_num)) {
		hdmirx_inf("parse hdmi_num from dts\n");
	} else {
		g_hdmirx_drv->sunxi_dts.hdmi_num = HDMI_PORT1;
	}

	return 0;
}

static void sunxi_hdmirx_drv_clock_enable(void)
{
	if (bhdmirx_clk_enable) {
		hdmirx_wrn("hdmi clk has been enable!\n");
		return;
	}

#ifdef rst_bus_hdmi
	if (g_hdmirx_drv->sunxi_clock.rst_bus_hdmi_rx) {
		if (reset_control_deassert(g_hdmirx_drv->sunxi_clock.rst_bus_hdmi_rx)) {
			hdmirx_err("%s: clock enable to de-assert rst_bus_hdmi_rx is failed!\n", __func__);
			return;
		}
	}

	if (g_hdmirx_drv->sunxi_clock.rst_bus_tv_msi_lite) {
		if (reset_control_deassert(g_hdmirx_drv->sunxi_clock.rst_bus_tv_msi_lite)) {
			hdmirx_err("%s: clock enable to de-assert rst_bus_tv_msi_lite is failed!\n", __func__);
			return;
		}
	}

	if (g_hdmirx_drv->sunxi_clock.rst_bus_tvin) {
		if (reset_control_deassert(g_hdmirx_drv->sunxi_clock.rst_bus_tvin)) {
			hdmirx_err("%s: clock enable to de-assert rst_bus_tvin is failed!\n", __func__);
			return;
		}
	}
#endif

	if (g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_dtl != NULL) {
		if (clk_prepare_enable(g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_dtl) != 0)
			hdmirx_err("%s: clk_hdmi_rx_dtl enable failed!\n", __func__);

		if (clk_set_rate(g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_dtl, 200000000)) {
			hdmirx_err("Failed to set clk_hdmi_rx_dtl rate\n");
		}
	}

	if (!IS_ERR_OR_NULL(g_hdmirx_drv->sunxi_clock.clk_bus_tvin_sys_ahb) &&
	    !__clk_is_enabled(g_hdmirx_drv->sunxi_clock.clk_bus_tvin_sys_ahb)) {
		if (clk_prepare_enable(g_hdmirx_drv->sunxi_clock.clk_bus_tvin_sys_ahb)) {
			hdmirx_err("clk_bus_tvin_sys_ahb enable failed!\n");
			return;
		}
	}

	if (!IS_ERR_OR_NULL(g_hdmirx_drv->sunxi_clock.clk_bus_tv_msi_lite_ahb) &&
	    !__clk_is_enabled(g_hdmirx_drv->sunxi_clock.clk_bus_tv_msi_lite_ahb)) {
		if (clk_prepare_enable(g_hdmirx_drv->sunxi_clock.clk_bus_tv_msi_lite_ahb)) {
			hdmirx_err("clk_bus_tv_msi_lite_ahb enable failed!\n");
			return;
		}
	}

	if (g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_cb != NULL) {
		if (clk_prepare_enable(g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_cb) != 0)
			hdmirx_err("%s: clk_hdmi_rx_cb enable failed!\n", __func__);
	}

	if (g_hdmirx_drv->sunxi_clock.clk_bus_hdmi_rx != NULL) {
		if (clk_prepare_enable(g_hdmirx_drv->sunxi_clock.clk_bus_hdmi_rx) != 0)
			hdmirx_err("%s: clk_hdmi_rx enable failed!\n", __func__);
	}

	bhdmirx_clk_enable = true;
}

void sunxi_hdmirx_drv_clock_disable(void)
{
	if (!bhdmirx_clk_enable) {
		hdmirx_wrn("hdmi clk has been disable.\n");
		return;
	}

	bhdmirx_clk_enable = false;

	hdmirx_inf("%s start!\n", __func__);
	if (g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_dtl != NULL) {
		clk_disable_unprepare(g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_dtl);
	}

	if (!IS_ERR_OR_NULL(g_hdmirx_drv->sunxi_clock.clk_bus_tv_msi_lite_ahb) &&
		__clk_is_enabled(g_hdmirx_drv->sunxi_clock.clk_bus_tv_msi_lite_ahb)) {
		clk_disable_unprepare(g_hdmirx_drv->sunxi_clock.clk_bus_tv_msi_lite_ahb);
	}

	if (!IS_ERR_OR_NULL(g_hdmirx_drv->sunxi_clock.clk_bus_tvin_sys_ahb) &&
		!__clk_is_enabled(g_hdmirx_drv->sunxi_clock.clk_bus_tvin_sys_ahb)) {
		clk_disable_unprepare(g_hdmirx_drv->sunxi_clock.clk_bus_tvin_sys_ahb);
	}

	if (g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_cb != NULL) {
		clk_disable_unprepare(g_hdmirx_drv->sunxi_clock.clk_hdmi_rx_cb);
	}

	if (g_hdmirx_drv->sunxi_clock.clk_bus_hdmi_rx != NULL) {
		clk_disable_unprepare(g_hdmirx_drv->sunxi_clock.clk_bus_hdmi_rx);
	}

#ifdef rst_bus_hdmi
	if (g_hdmirx_drv->sunxi_clock.rst_bus_hdmi_rx) {
		hdmirx_inf("config assert rst_bus_hdmi_rx.\n");
		if (reset_control_assert(g_hdmirx_drv->sunxi_clock.rst_bus_hdmi_rx)) {
			hdmirx_err("%s: assert rst_bus_hdmi_rx failed!\n", __func__);
			return;
		}
	}

	if (g_hdmirx_drv->sunxi_clock.rst_bus_tvin) {
		hdmirx_inf("config assert rst_bus_tvin.\n");
		if (reset_control_assert(g_hdmirx_drv->sunxi_clock.rst_bus_tvin)) {
			hdmirx_err("%s: assert rst_bus_tvin failed!\n", __func__);
			return;
		}
	}

	if (g_hdmirx_drv->sunxi_clock.rst_bus_tv_msi_lite) {
		hdmirx_inf("config assert rst_bus_tv_msi_lite.\n");
		if (reset_control_assert(g_hdmirx_drv->sunxi_clock.rst_bus_tv_msi_lite)) {
			hdmirx_err("%s: assert rst_bus_tv_msi_lite failed!\n", __func__);
			return;
		}
	}
#endif

	hdmirx_inf("%s end!\n", __func__);
}

void sunxi_hdmirx_drv_hpd_notify(u32 status)
{
#if IS_ENABLED(CONFIG_EXTCON)
	/* hpd mask not-notify */
	extcon_set_state_sync(gHdmirx_extcon, EXTCON_DISP_HDMI,
		(status == 1) ? STATUE_OPEN : STATUE_CLOSE);
#else
	hdmirx_wrn("not config extcon node for hpd notify.\n");
#endif
}

int _sunxi_hdmirx_init_notify_node(void)
{
#if IS_ENABLED(CONFIG_EXTCON)
	/* creat /sys/class/extcon/extcon%d */
	gHdmirx_extcon = devm_extcon_dev_allocate(g_hdmirx_drv->parent_dev, sunxi_hdmirx_cable);
/* 	gHdmi_extcon->name = "hdmi"; */ /* fix me */
	devm_extcon_dev_register(g_hdmirx_drv->parent_dev, gHdmirx_extcon);

	sunxi_hdmirx_drv_hpd_notify(false);
	return 0;
#else
	hdmirx_wrn("not init hdmi notify node!\n");
	return 0;
#endif
}

static void sunxi_hdmirx_drv_resource_release(void)
{
	sunxi_hdmirx_drv_clock_disable();
}

int _sunxi_hdmirx_init_mutex_lock(void)
{
	if (!g_hdmirx_drv) {
		hdmirx_err("%s: g_hdmi_drv is null!!!\n", __func__);
		return -1;
	}

	mutex_init(&g_hdmirx_drv->sunxi_mutex.lock_ctrl);
	return 0;
}

void _sunxi_hdmirx_init_global_value(void)
{
	ghdmirx_log_level = 0;

	bhdmirx_clk_enable = false;
	bhdmirx_suspend_enable = false;
	bhdmirx_source_enable = false;

	//debug_log_current_port_id = 1;
}

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
static void _sunxi_hdmirx_cec_drv_clock_enable(void)
{
	if (g_hdmirx_drv->sunxi_clock.clk_hdmi_cec_clk32k != NULL) {
		if (clk_prepare_enable(g_hdmirx_drv->sunxi_clock.clk_hdmi_cec_clk32k) != 0)
			hdmirx_err("%s: hdmi cec clk32k enable failed!\n", __func__);
	}

	if (g_hdmirx_drv->sunxi_clock.clk_hdmi_cec != NULL) {
		if (clk_prepare_enable(g_hdmirx_drv->sunxi_clock.clk_hdmi_cec) != 0)
			hdmirx_err("%s: hdmi cec clk gate enable failed!\n", __func__);
	}

	if (g_hdmirx_drv->sunxi_clock.clk_cec_peri_gate != NULL) {
		if (clk_prepare_enable(g_hdmirx_drv->sunxi_clock.clk_cec_peri_gate) != 0)
			hdmirx_err("%s: hdmi cec clk peri gate enable failed!\n", __func__);
	}
}

static void _sunxi_hdmirx_cec_drv_clock_disable(void)
{
	if (g_hdmirx_drv->sunxi_clock.clk_hdmi_cec != NULL)
		clk_disable_unprepare(g_hdmirx_drv->sunxi_clock.clk_hdmi_cec);

	if (g_hdmirx_drv->sunxi_clock.clk_hdmi_cec_clk32k != NULL)
		clk_disable_unprepare(g_hdmirx_drv->sunxi_clock.clk_hdmi_cec_clk32k);

	if (g_hdmirx_drv->sunxi_clock.clk_cec_peri_gate != NULL)
		clk_disable_unprepare(g_hdmirx_drv->sunxi_clock.clk_cec_peri_gate);
}

#if IS_ENABLED(CONFIG_PM_SLEEP)
ssize_t _sunxi_hdmirx_cec_dump_info(char *buf)
{
	ssize_t n = 0;

	n += sprintf(buf + n, "\n[cec]\n");
	n += sprintf(buf + n, " - status: %s\n", bhdmirx_cec_enable ? "enable" : "disable");
	n += sprintf(buf + n, " - suspend: %d\n", bhdmirx_cec_suspend_enable);
	n += sprintf(buf + n, " - logical address: 0x%04x\n",
			hdmirx_hw_cec_get_logical_addr());
	n += sprintf(buf + n, "\n");

	return n;
}

void _sunxi_hdmirx_cec_msg_debug(int tx_rx, unsigned char *msg, int len)
{
	struct cec_msg rx_msg;

	if (tx_rx == 0) {
		_sunxi_hdmirx_cec_send(msg, len, 0);
	} else {
		memset(&rx_msg, 0, sizeof(struct cec_msg));
		rx_msg.len = len;
		memcpy(rx_msg.msg, msg, len);
		cec_received_msg(g_hdmirx_drv->adap, &rx_msg);
	}
}

int _sunxi_hdmirx_cec_suspend(struct device *dev)
{
	hdmirx_inf("%s start.\n", __func__);
	return 0;
}

int _sunxi_hdmirx_cec_resume(struct device *dev)
{
	hdmirx_inf("%s start.\n", __func__);
	return 0;
}
#endif

static int _sunxi_hdmirx_cec_enable(struct cec_adapter *adap, bool enable)
{
	int ret = 0;
	cec_info("%s start!\n", __func__);

	if (enable) {
		_sunxi_hdmirx_cec_drv_clock_enable();
		_sunxi_hdmirx_cec_enable1();
		bhdmirx_cec_enable = true;
	} else {
		_sunxi_hdmirx_cec_disable();
		_sunxi_hdmirx_cec_drv_clock_disable();
		bhdmirx_cec_enable = false;
	}

	return ret;
}

static int _sunxi_hdmirx_cec_log_addr(struct cec_adapter *adap, u8 logical_addr)
{
	struct sunxi_hdmirx_cec *cec = cec_get_drvdata(adap);
	cec_info("%s start!\n", __func__);

	if (logical_addr == CEC_LOG_ADDR_INVALID)
		cec->logical_addr = 0;
	else
		cec->logical_addr |= BIT(logical_addr);

	_sunxi_hdmirx_cec_set_logical_addr(cec->logical_addr);
	return 0;
}

static int _sunxi_hdmirx_cec_transmit(struct cec_adapter *adap, u8 attempts,
				u32 signal_free_time, struct cec_msg *msg)
{
	unsigned int frame_type;
	cec_info("%s start!\n", __func__);

	switch (signal_free_time) {
	case CEC_SIGNAL_FREE_TIME_RETRY:
		frame_type = AW_HDMI_CEC_FRAME_TYPE_RETRY;

		/* The reason for failed retry may be that other devices are sending,
		 * so you need to give some time to receive before sending.
		 */
		msleep(50);
		break;
	case CEC_SIGNAL_FREE_TIME_NEW_INITIATOR:
	default:
		frame_type = AW_HDMI_CEC_FRAME_TYPE_NORMAL;
		break;
	case CEC_SIGNAL_FREE_TIME_NEXT_XFER:
		frame_type = AW_HDMI_CEC_FRAME_TYPE_IMMED;
		break;
	}

	_sunxi_hdmirx_cec_send(msg->msg, msg->len, frame_type);
	return 0;
}

static irqreturn_t _sunxi_hdmirx_cec_irq_handler(int irq, void *data)
{
	struct cec_adapter *adap = data;
	struct sunxi_hdmirx_cec *cec = cec_get_drvdata(adap);

	irqreturn_t ret = IRQ_HANDLED;
	unsigned int stat = _sunxi_hdmirx_cec_interrupt_get_state();
	log_trace();

	_sunxi_hdmirx_cec_interrupt_clear_state(stat);

	if (stat & AW_HDMI_CEC_STAT_ERROR_INIT) {
		cec->tx_status = CEC_TX_STATUS_ERROR;
		cec->tx_done = true;
		ret = IRQ_WAKE_THREAD;
	} else if (stat & AW_HDMI_CEC_STAT_DONE) {
		cec->tx_status = CEC_TX_STATUS_OK;
		cec->tx_done = true;
		ret = IRQ_WAKE_THREAD;
	} else if (stat & AW_HDMI_CEC_STAT_NACK) {
		cec->tx_status = CEC_TX_STATUS_NACK;
		cec->tx_done = true;
		ret = IRQ_WAKE_THREAD;
	}

	if (stat & AW_HDMI_CEC_STAT_EOM) {
		unsigned int len;

		_sunxi_hdmirx_cec_Receive(cec->rx_msg.msg, &len);

		cec->rx_msg.len = len;
		smp_wmb();
		cec->rx_done = true;

		ret = IRQ_WAKE_THREAD;
	}

	return ret;
}

static irqreturn_t _sunxi_hdmirx_cec_irq_thread(int irq, void *data)
{
	struct cec_adapter *adap = data;
	struct sunxi_hdmirx_cec *cec = cec_get_drvdata(adap);
	log_trace();

	if (cec->tx_done) {
		cec->tx_done = false;
		cec_transmit_attempt_done(adap, cec->tx_status);
	}
	if (cec->rx_done) {
		cec_info("%s start!\n", __func__);
		cec->rx_done = false;
		smp_rmb();
		//dongle set menu language, the language of tv need change for skyworth
		//because the kernel can intercept irregular messages
		if (cec->rx_msg.msg[1] == CEC_MSG_SET_MENU_LANGUAGE)
			cec->rx_msg.msg[0] |= 0xf;
		cec_received_msg(adap, &cec->rx_msg);
	}
	return IRQ_HANDLED;
}

static const struct cec_adap_ops sunxi_hdmirx_cec_ops = {
	.adap_enable   = _sunxi_hdmirx_cec_enable,
	.adap_log_addr = _sunxi_hdmirx_cec_log_addr,
	.adap_transmit = _sunxi_hdmirx_cec_transmit,
};

static void _sunxi_hdmirx_cec_del(void *data)
{
	struct sunxi_hdmirx_cec *cec = data;
	cec_delete_adapter(cec->adap);
}

static int _sunxi_hdmirx_cec_init(void)
{
	struct platform_device_info pdevinfo;

	hdmirx_inf("%s start!\n", __func__);

	memset(&pdevinfo, 0, sizeof(pdevinfo));
	pdevinfo.parent = g_hdmirx_drv->parent_dev;
	pdevinfo.id = PLATFORM_DEVID_AUTO;
	pdevinfo.name = "sunxi-hdmirx-cec";
	pdevinfo.dma_mask = 0;

	g_hdmirx_drv->cec = platform_device_register_full(&pdevinfo);

	hdmirx_inf("%s finish!\n", __func__);
	return 0;
}

static void _sunxi_hdmirx_cec_exit(void)
{
	hdmirx_inf("%s: start!!!\n", __func__);

	if (g_hdmirx_drv->cec) {
		platform_device_unregister(g_hdmirx_drv->cec);
	}
	hdmirx_inf("%s: end!!!\n", __func__);
}

int _sunxi_hdmirx_cec_probe(struct platform_device *pdev)
{
	struct sunxi_hdmirx_cec *cec;
	int ret;

	hdmirx_inf("%s: start!!!\n", __func__);

	cec = devm_kzalloc(&pdev->dev, sizeof(*cec), GFP_KERNEL);
	if (!cec) {
		hdmirx_err("%s: cec kzalloc failed!\n", __func__);
		return -ENOMEM;
	}

	cec->dev = &pdev->dev;
	bhdmirx_cec_enable = false;

	platform_set_drvdata(pdev, cec);

	cec->adap = cec_allocate_adapter(&sunxi_hdmirx_cec_ops, cec, "sunxi_hdmirx",
					 CEC_CAP_DEFAULTS |
					 CEC_CAP_CONNECTOR_INFO,
					 CEC_MAX_LOG_ADDRS);
	if (IS_ERR(cec->adap)) {
		hdmirx_err("%s: cec_allocate_adapter error!\n", __func__);
		return PTR_ERR(cec->adap);
	}

	cec->adap->owner = THIS_MODULE;

	ret = devm_add_action(&pdev->dev, _sunxi_hdmirx_cec_del, cec);
	if (ret) {
		hdmirx_err("%s: devm_add_action error! ret: %d\n", __func__, ret);
		cec_delete_adapter(cec->adap);
		return ret;
	}

	g_hdmirx_drv->cec_notifier = cec_notifier_cec_adap_register(pdev->dev.parent,
			NULL, cec->adap);
	if (!g_hdmirx_drv->cec_notifier) {
		hdmirx_err("%s: cec_notifier_cec_adap_register error!\n", __func__);
		return -ENOMEM;
	}

	ret = cec_register_adapter(cec->adap, pdev->dev.parent);
	if (ret < 0) {
		hdmirx_err("%s: cec_register_adapter error! ret: %d\n", __func__, ret);
		cec_notifier_cec_adap_unregister(cec->notify, cec->adap);
		return ret;
	}

	ret = devm_request_threaded_irq(&pdev->dev, g_hdmirx_drv->sunxi_dts.irq_cec,
					_sunxi_hdmirx_cec_irq_handler,
					_sunxi_hdmirx_cec_irq_thread,
					IRQF_SHARED,
					"hdmirx-cec", cec->adap);
	if (ret < 0) {
		hdmirx_err("%s: devm_request_threaded_irq error! ret: %d\n", __func__, ret);
		goto free_mem;
	}

	devm_remove_action(&pdev->dev, _sunxi_hdmirx_cec_del, cec);
	cec_notifier_set_phys_addr(g_hdmirx_drv->cec_notifier, 0x0000);

	g_hdmirx_drv->adap = cec->adap;
	hdmirx_inf("%s finish!\n", __func__);

	return 0;

free_mem:
	devm_remove_action(&pdev->dev, _sunxi_hdmirx_cec_del, cec);
	cec_notifier_cec_adap_unregister(cec->notify, cec->adap);
	cec_unregister_adapter(cec->adap);
	devm_kfree(&pdev->dev, cec);
	return ret;

}

int _sunxi_hdmirx_cec_remove(struct platform_device *pdev)
{
	struct sunxi_hdmirx_cec *cec = platform_get_drvdata(pdev);

	cec_notifier_phys_addr_invalidate(g_hdmirx_drv->cec_notifier);

	cec_notifier_cec_adap_unregister(cec->notify, cec->adap);
	cec_unregister_adapter(cec->adap);
	devm_kfree(&pdev->dev, cec);

	return 0;
}
#endif

int sunxi_hdmirx_drv_resume(struct device *dev)
{
	int ret = 0;

	hdmirx_inf("%s: start.\n", __func__);

	if (!bhdmirx_suspend_enable) {
		hdmirx_wrn("hdmi has been resume!\n");
		return 0;
	}

	//sunxi_hdmirx_drv_clock_enable();

	//sunxi_hdmirx_drv_hpd_notify(0x0);

	//HdmiRx_Edid_Hardware_set_top_cfg();
	//hdmirx_hw_edid_set_5v_cfg();

	ret = _sunxi_hdmirx_init_thread();
	if (ret != 0) {
		hdmirx_err("%s: sunxi hdmi initial thread failed!!!\n", __func__);
		return -1;
	}

	bhdmirx_suspend_enable = false;
	hdmirx_inf("%s finish.\n", __func__);
	return 0;
}

int sunxi_hdmirx_drv_suspend(struct device *dev)
{
	hdmirx_inf("%s: start.\n", __func__);

	if (bhdmirx_suspend_enable) {
		hdmirx_wrn("hdmirx has been suspend!\n");
		return 0;
	}

	_sunxi_hdmirx_statemachine_thread_exit();
	_sunxi_hdmirx_hdcp_thread_exit();
	_sunxi_hdmirx_scan_thread_exit();

	//sunxi_hdmirx_drv_resource_release();

	bhdmirx_suspend_enable = true;
	hdmirx_inf("%s finish.\n", __func__);
	return 0;
}

static int sunxi_hdmirx_drv_open(struct inode *inode, struct file *filp)
{
	struct file_ops *fops;

	fops = kmalloc(sizeof(struct file_ops), GFP_KERNEL | __GFP_ZERO);
	if (!fops) {
		pr_info("%s: memory allocated for hdmirx fops failed!\n", __func__);
		return -EINVAL;
	}

	filp->private_data = fops;

	return 0;
}

static int sunxi_hdmirx_drv_release(struct inode *inode, struct file *filp)
{
	struct file_ops *fops = (struct file_ops *)filp->private_data;

	kfree(fops);
	return 0;
}

static ssize_t sunxi_hdmirx_drv_read(struct file *file, char __user *buf,
						size_t count,
						loff_t *ppos)
{
	return -EINVAL;
}

static ssize_t sunxi_hdmirx_drv_write(struct file *file, const char __user *buf,
						size_t count,
						loff_t *ppos)
{
	return -EINVAL;
}

static int sunxi_hdmirx_drv_mmap(struct file *filp, struct vm_area_struct *vma)
{
	return 0;
}

static long sunxi_hdmi_drv_ioctl_inner(struct file *filp, unsigned int cmd, unsigned long arg)
{
	struct file_ops *fops = (struct file_ops *)filp->private_data;

	unsigned long *p_arg = (unsigned long *)arg;
	TSourceId source_id;
	dp_hal_sig_info_t dp_hal_timing;
	u32 hdmi_num, b5vstate;
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
	u8 edid_table[256];
	u8 port_id, type;
#endif

	if (!fops) {
		hdmirx_err("%s: param fops is null!!!\n", __func__);
		return -EINVAL;
	}

	switch (cmd) {
	case AW_IOCTL_HDMIRX_NULL:
		fops->ioctl_cmd = AW_IOCTL_HDMIRX_NULL;
		break;
	case AW_IOCTL_HDMIRX_SET_SOURCE:
		source_id = (TSourceId)p_arg[0];
		if (sunxi_hdmirx_drv_isvalidsource(source_id)) {
			return -EINVAL;
		}

		sunxi_hdmirx_drv_setsource(source_id);
		break;

	case AW_IOCTL_HDMIRX_SET_HPDTIMEINTERVAL:
		//the time ms of pull down HPD when select source
		port_core_set_hpd_time_interval(p_arg[0]);
		break;

	case AW_IOCTL_HDMIRX_SET_PORTMAP:
		source_id = (TSourceId)p_arg[0];
		if (sunxi_hdmirx_drv_isvalidsource(source_id)) {
			return -EINVAL;
		}

		_sunxi_hdmirx_set_portmap(source_id, p_arg[1]);
		break;

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
	case AW_IOCTL_HDMIRX_SET_UPDATEEDID:
		if (copy_from_user((void *)edid_table, (void __user *)p_arg[0],
						256)) {
			hdmirx_err("%s: copy from user fail when hdmi compat ioctl!!!\n", __func__);
			return -EFAULT;
		}
		hdmirx_core_edid_update_edid(edid_table, p_arg[1]);
		break;
#endif

	case AW_IOCTL_HDMIRX_SET_ARCENABLE:
		datapath_core_set_arcenable(p_arg[0]);
		break;

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
	case AW_IOCTL_HDMIRX_SET_EDIDVERSION:
		hdmirx_core_edid_setedid_version(p_arg[0]);
		break;

	case AW_IOCTL_HDMIRX_SET_PULLHOTPLUG:
		port_id = (u8)p_arg[0];
		type = (u8)p_arg[1];
		hdmirx_core_edid_pull_hotplug(port_id, type);
		break;
#endif

	case AW_IOCTL_HDMIRX_GET_HDMINUM:
		if (g_hdmirx_drv)
			hdmi_num = g_hdmirx_drv->sunxi_dts.hdmi_num;
		else
			return -EINVAL;
		if (copy_to_user((void __user *)p_arg[0], (void *)&hdmi_num, sizeof(u32))) {
			hdmirx_err("%s: copy to user fail when get hdminum!\n", __func__);
			return -EINVAL;
		}
		break;

	case AW_IOCTL_HDMIRX_GET_5V:
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_ARM)
		hdmirx_core_edid_get_5vstate(&b5vstate);
#endif
		if (copy_to_user((void __user *)p_arg[0], (void *)&b5vstate, sizeof(u32))) {
			hdmirx_err("%s: copy to user fail when get hdmi 5v!\n", __func__);
			return -EINVAL;
		}
		break;

	case AW_IOCTL_HDMIRX_HDCP14_RELOADKEY:
		hdmirx_hw_hdcp14_reloadkey();
		break;

	case AW_IOCTL_HDMIRX_GET_TIMING:
		_sunxi_hdmirx_get_timing(&dp_hal_timing);
		if (copy_to_user((void __user *)p_arg[0], (void *)&dp_hal_timing, sizeof(dp_hal_sig_info_t))) {
			hdmirx_err("%s: copy to user fail when get hdmi 5v!\n", __func__);
			return -EINVAL;
		}
		break;

	default:
		hdmirx_err("%s: cmd 0x%x invalid\n", __func__, cmd);
		return -EINVAL;
	}
	return 0;
}

static long sunxi_hdmirx_drv_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
{
	//32bit
	unsigned long arg64[3] = {0};

	if (_IOC_TYPE(cmd) != HDMIRX_IOC_MAGIC) {
		hdmirx_err("%s: MAGIC is not match !\n", __func__);
		return -EFAULT;
	}

	if (copy_from_user((void *)arg64, (void __user *)arg,
						3 * sizeof(unsigned long))) {
		hdmirx_err("%s: copy from user fail when hdmi ioctl!!!\n", __func__);
		return -EFAULT;
	}

	return sunxi_hdmi_drv_ioctl_inner(filp, cmd, (unsigned long)arg64);
}

#if IS_ENABLED(CONFIG_COMPAT)
static long sunxi_hdmirx_drv_compat_ioctl(struct file *filp, unsigned int cmd,
						unsigned long arg)
{
	//32bit and 64bit
	compat_uptr_t arg32[3] = {0};
	unsigned long arg64[3] = {0};

	if (_IOC_TYPE(cmd) != HDMIRX_IOC_MAGIC) {
		hdmirx_err("%s: MAGIC is not match !\n", __func__);
		return -EFAULT;
	}

	if (!arg)
		return sunxi_hdmi_drv_ioctl_inner(filp, cmd, 0);

	if (copy_from_user((void *)arg32, (void __user *)arg,
						3 * sizeof(compat_uptr_t))) {
		hdmirx_err("%s: copy from user fail when hdmi compat ioctl!!!\n", __func__);
		return -EFAULT;
	}

	arg64[0] = (unsigned long)arg32[0];
	arg64[1] = (unsigned long)arg32[1];
	arg64[2] = (unsigned long)arg32[2];
	return sunxi_hdmi_drv_ioctl_inner(filp, cmd, (unsigned long)arg64);
}
#endif

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_LOG_BUFFER)
static int _sunxi_hdmirx_seq_log_show(struct seq_file *m, void *data)
{
	char *addr = sunxi_hdmirx_log_get_address();
	unsigned int start = sunxi_hdmirx_log_get_start_index();
	unsigned int max_size = sunxi_hdmirx_log_get_max_size();
	unsigned int used_size = sunxi_hdmirx_log_get_used_size();

	if (used_size > 0) {
		if (used_size >= max_size) {
			seq_write(m, addr + start, max_size - start);
			seq_write(m, addr, start);
		} else {
			seq_write(m, addr, used_size);
		}
	}

	sunxi_hdmirx_log_put_address();

	return 0;
}

static int _sunxi_hdmirx_seq_log_open(struct inode *inode, struct file *file)
{
	return single_open(file, _sunxi_hdmirx_seq_log_show, NULL);
}

static const struct file_operations sunxi_hdmirx_log_fops = {
	.open = _sunxi_hdmirx_seq_log_open,
	.read = seq_read,
	.llseek = seq_lseek,
	.release = single_release,
};
#endif

static const struct file_operations sunxi_hdmirx_fops = {
	.owner		    = THIS_MODULE,
	.open		    = sunxi_hdmirx_drv_open,
	.release	    = sunxi_hdmirx_drv_release,
	.write		    = sunxi_hdmirx_drv_write,
	.read		    = sunxi_hdmirx_drv_read,
	.mmap		    = sunxi_hdmirx_drv_mmap,
	.unlocked_ioctl	= sunxi_hdmirx_drv_ioctl,
#if IS_ENABLED(CONFIG_COMPAT)
	.compat_ioctl	= sunxi_hdmirx_drv_compat_ioctl,
#endif
};

/* file operations */
static int my_open(struct inode *inode, struct file *filp)
{
	pr_info("%s: open\n", DRIVER_NAME);
	return 0;
}

static int my_release(struct inode *inode, struct file *filp)
{
	pr_info("%s: release\n", DRIVER_NAME);
	return 0;
}

static int my_mmap(struct file *filp, struct vm_area_struct *vma)
{
	unsigned long vsize = vma->vm_end - vma->vm_start;
	unsigned long res_size = resource_size(&iomap_drv.reg_res);

	if (vsize == 0)
		return -EINVAL;

	if (vsize > res_size) {
		pr_err("%s: mmap size too large (want %lu, max %lu)\n",
			DRIVER_NAME, vsize, res_size);
		return -EINVAL;
	}

	vma->vm_page_prot = pgprot_noncached(vma->vm_page_prot);

	if (remap_pfn_range(vma,
						vma->vm_start,
						(iomap_drv.reg_res.start) >> PAGE_SHIFT,  // physical address to page frame number
						vsize,
						vma->vm_page_prot)) {
		pr_err("%s: remap_pfn_range failed\n", DRIVER_NAME);
		return -EAGAIN;
	}

	pr_info("%s: mmap mapped phys [0x%pa - 0x%pa] to user (read-only)\n",
			DRIVER_NAME, &iomap_drv.reg_res.start, &iomap_drv.reg_res.end);

	return 0;
}

static const struct file_operations my_fops = {
	.owner = THIS_MODULE,
	.open  = my_open,
	.release = my_release,
	.mmap  = my_mmap,
};

int sunxi_hdmirx_drv_probe(struct platform_device *pdev)
{
	int ret = 0;

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_LOG_BUFFER)
	sunxi_hdmirx_log_init(pdev->dev.of_node);
#endif

	hdmirx_inf("%s: start.\n", __func__);

	if (g_hdmirx_drv) {
		kfree(g_hdmirx_drv);
		g_hdmirx_drv = NULL;
	}

	g_hdmirx_drv = kzalloc(sizeof(struct sunxi_hdmirx_driver), GFP_KERNEL);
	if (!g_hdmirx_drv) {
		hdmirx_err("%s: sunxi hdmi alloc hdmirx drv memory failed!!!\n", __func__);
		return -1;
	}

	g_hdmirx_drv->pdev = pdev;
	g_hdmirx_drv->parent_dev = &pdev->dev;

	/* 1. base global value init */
	_sunxi_hdmirx_init_global_value();

	/* 2. base use reosurce init and malloc */
	if (_sunxi_hdmirx_init_resoure(pdev) != 0)
		goto free_mem;

	if (_sunxi_hdmirx_init_mutex_lock() != 0)
		goto free_mem;

	if (_sunxi_hdmirx_init_notify_node() != 0)
		goto free_mem;

	sunxi_hdmirx_drv_clock_enable();

	ret = _sunxi_hdmirx_init();
	if (ret) {
		hdmirx_err("%s: sunxi hdmi core init failed!!!\n", __func__);
		goto free_mem;
	}

	/* Now that everything is fine, let's add it to device list */
	list_add_tail(&g_hdmirx_drv->devlist, &devlist_global);

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
	hdmirx_hw_cec_set_regbase(g_hdmirx_drv->reg_edid_top);
	g_hdmirx_drv->sunxi_dts.irq_cec = platform_get_irq(pdev, 0);
	if (g_hdmirx_drv->sunxi_dts.irq_cec < 0) {
		hdmirx_err("%s: platform_get_irq error!\n", __func__);
	} else {
		ret = _sunxi_hdmirx_cec_init();
		if (ret != 0) {
			hdmirx_err("%s: sunxi hdmi initial cec failed!!!\n", __func__);
			goto free_mem;
		}
	}
#endif

	/* Create and add a character device */
	alloc_chrdev_region(&g_hdmirx_drv->hdmirx_devid, 0, 1, "hdmirx");/* corely for device number */
	g_hdmirx_drv->hdmirx_cdev = cdev_alloc();
	if (!g_hdmirx_drv->hdmirx_cdev) {
		hdmirx_err("%s: device register cdev_alloc failed!!!\n", __func__);
		return -1;
	}

	cdev_init(g_hdmirx_drv->hdmirx_cdev, &sunxi_hdmirx_fops);
	g_hdmirx_drv->hdmirx_cdev->owner = THIS_MODULE;

	/* Create a path: /proc/device/hdmirx */
	if (cdev_add(g_hdmirx_drv->hdmirx_cdev, g_hdmirx_drv->hdmirx_devid, 1)) {
		hdmirx_err("%s: device register cdev_add failed!!!\n", __func__);
		return -1;
	}

	/* Create a path: sys/class/hdmirx */
	g_hdmirx_drv->hdmirx_class = class_create(THIS_MODULE, "hdmirx");
	if (IS_ERR(g_hdmirx_drv->hdmirx_class)) {
		hdmirx_err("%s: device register class_create failed!!!\n", __func__);
		return -1;
	}

	/* Create a path "sys/class/hdmi/hdmirx" */
	g_hdmirx_drv->hdmirx_device = device_create(g_hdmirx_drv->hdmirx_class, NULL, g_hdmirx_drv->hdmirx_devid, NULL, "hdmirx");
	if (!g_hdmirx_drv->hdmirx_device) {
		hdmirx_err("%s: device register device_create failed!!!\n", __func__);
		return -1;
	}

	/* Create a path: sys/class/hdmirx/hdmirx/attr */
	ret = sysfs_create_group(&g_hdmirx_drv->hdmirx_device->kobj, &hdmirx_attribute_group);
	if (ret) {
		hdmirx_err("%s: device register sysfs_create_group failed!!!\n", __func__);
		return -1;
	}

	alloc_chrdev_region(&iomap_drv.devno, 0, 1, DRIVER_NAME);/* corely for device number */
	cdev_init(&iomap_drv.my_cdev, &my_fops);
	iomap_drv.my_cdev.owner = THIS_MODULE;
	cdev_add(&iomap_drv.my_cdev, iomap_drv.devno, 1);
	iomap_drv.my_class = class_create(THIS_MODULE, DRIVER_NAME);
	device_create(iomap_drv.my_class, NULL, iomap_drv.devno, NULL, DRIVER_NAME);

	if (of_address_to_resource(pdev->dev.of_node, 0, &iomap_drv.reg_res)) {
		hdmirx_err("%s: failed to get resource from DT\n", DRIVER_NAME);
	}

	iomap_drv.reg_base = of_iomap(pdev->dev.of_node, 0);
	if (!iomap_drv.reg_base) {
		hdmirx_err("%s: of_iomap failed\n", DRIVER_NAME);
	}

	pr_info("%s: got phys [0x%pa - 0x%pa], kernel mapped at %p\n",
		DRIVER_NAME, &iomap_drv.reg_res.start, &iomap_drv.reg_res.end, iomap_drv.reg_base);

	return 0;

free_mem:
	kfree(g_hdmirx_drv);
	hdmirx_err("%s: check log and free core and drv memory!!!\n", __func__);
	return -1;

}

int sunxi_hdmirx_drv_remove(struct platform_device *pdev)
{
	struct sunxi_hdmirx_driver *dev;
	struct list_head *list;

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
		_sunxi_hdmirx_cec_exit();
#endif

	_sunxi_hdmirx_statemachine_thread_exit();
	_sunxi_hdmirx_hdcp_thread_exit();
	_sunxi_hdmirx_scan_thread_exit();

	sunxi_hdmirx_drv_resource_release();

	while (!list_empty(&devlist_global)) {
		list = devlist_global.next;
		list_del(list);
		dev = list_entry(list, struct sunxi_hdmirx_driver, devlist);

		if (dev == NULL)
			continue;
	}

	device_destroy(iomap_drv.my_class, iomap_drv.devno);
	class_destroy(iomap_drv.my_class);
	cdev_del(&iomap_drv.my_cdev);
	unregister_chrdev_region(iomap_drv.devno, 1);

	if (iomap_drv.reg_base)
		iounmap(iomap_drv.reg_base);

	hdmirx_inf("%s: end.\n", __func__);
	return 0;
}

static const struct dev_pm_ops hdmirx_pm_ops = {
	.suspend = sunxi_hdmirx_drv_suspend,
	.resume = sunxi_hdmirx_drv_resume,
};

/**
 * @short of_device_id structure
 */
static const struct of_device_id dw_hdmi_rx[] = {
	{ .compatible =	"allwinner,sunxi-hdmirx" },
	{ }
};
MODULE_DEVICE_TABLE(of, dw_hdmi_rx);

/**
 * @short Platform driver structure
 */
static struct platform_driver __refdata sunxi_hdmirx_pdrv = {
	.probe  = sunxi_hdmirx_drv_probe,
	.remove = sunxi_hdmirx_drv_remove,
	.driver = {
		.name = "allwinner,sunxi-hdmirx",
		.owner = THIS_MODULE,
		.of_match_table = dw_hdmi_rx,
		.pm = &hdmirx_pm_ops,
	},
};

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
#if IS_ENABLED(CONFIG_PM_SLEEP)
static SIMPLE_DEV_PM_OPS(sunxi_hdmirx_cec_pm_ops,
		_sunxi_hdmirx_cec_suspend, _sunxi_hdmirx_cec_resume);
#endif

static struct platform_driver sunxi_hdmirx_cec_driver = {
	.probe	= _sunxi_hdmirx_cec_probe,
	.remove	= _sunxi_hdmirx_cec_remove,
	.driver = {
		.name = "sunxi-hdmirx-cec",
#if IS_ENABLED(CONFIG_PM_SLEEP)
		.pm   = &sunxi_hdmirx_cec_pm_ops,
#endif
	},
};
#endif

static int __init sunxi_hdmirx_module_init(void)
{
	int ret = 0;

	ret = platform_driver_register(&sunxi_hdmirx_pdrv);
	if (ret != 0) {
		hdmirx_err("%s: device register platform_driver_register failed!!!\n", __func__);
		return -1;
	}

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
	ret = platform_driver_register(&sunxi_hdmirx_cec_driver);
	if (ret != 0) {
		hdmirx_err("%s: cec platform_driver_register failed!!!\n", __func__);
		return -1;
	}
#endif

	g_hdmirx_debugfs_dir = debugfs_create_dir("hdmirx", NULL);
	if (!g_hdmirx_debugfs_dir) {
		hdmirx_wrn("debugfs create dir failed!\n");
	} else {
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_LOG_BUFFER)
		debugfs_create_file("hdmi_log", 0440, g_hdmirx_debugfs_dir, NULL, &sunxi_hdmirx_log_fops);
#endif
	}

	hdmirx_inf("hdmirx module init end.\n");
	return ret;
}

static void __exit sunxi_hdmirx_module_exit(void)
{
	debugfs_remove(g_hdmirx_debugfs_dir);
	g_hdmirx_debugfs_dir = NULL;

	if (g_hdmirx_drv) {
		platform_driver_unregister(&sunxi_hdmirx_pdrv);
		_sunxi_hdmirx_exit();
		kfree(g_hdmirx_drv);
	}
#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_CEC)
		platform_driver_unregister(&sunxi_hdmirx_cec_driver);
#endif

	sysfs_remove_group(&g_hdmirx_drv->hdmirx_device->kobj, &hdmirx_attribute_group);

	device_destroy(g_hdmirx_drv->hdmirx_class, g_hdmirx_drv->hdmirx_devid);

	class_destroy(g_hdmirx_drv->hdmirx_class);

	cdev_del(g_hdmirx_drv->hdmirx_cdev);

#if IS_ENABLED(CONFIG_AW_VIDEO_SUNXI_HDMIRX_LOG_BUFFER)
	sunxi_hdmirx_log_exit();
#endif

	hdmirx_inf("hdmirx module exit end.\n");
}

late_initcall(sunxi_hdmirx_module_init);
module_exit(sunxi_hdmirx_module_exit);

MODULE_LICENSE("GPL v2");
MODULE_AUTHOR("huangwenhao@allwinnertech.com");
MODULE_DESCRIPTION("sunxi hdmirx module driver");
MODULE_VERSION("2.0.7");
