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

#ifndef _SUNXI_HDMI_H_
#define _SUNXI_HDMI_H_

#include <linux/hdmi.h>
#include <linux/platform_device.h>
#include <drm/drm_modes.h>
#include <video/drv_hdmi.h>
#include <sound/hdmi-codec.h>

#include "include.h"
#include "lowlevel_hdmi/include.h"

#define IS_HDMI20              IS_ENABLED(CONFIG_AW_DRM_HDMI20)
#define IS_HDMI21              IS_ENABLED(CONFIG_AW_DRM_HDMI21)

#define SUNXI_HDMI20           BIT(0)
#define SUNXI_HDMI21           BIT(1)

enum shdmi_dynamic_range_e {
	SHDMI_SDR    = 0,
	SHDMI_HDR10  = 1,
	SHDMI_HDR10P = 2,
	SHDMI_HLG    = 3,
	SHDMI_DV     = 4,
	SHDMI_MAX_DR,
};

enum sunxi_hdmi_update_bits {
	SUNXI_HDMI_UPDATE_FAORMAT = (0),
	SUNXI_HDMI_UPDATE_BITS    = (1),
	SUNXI_HDMI_UPDATE_EOTF    = (2),
	SUNXI_HDMI_UPDATE_SPACE   = (3),
	SUNXI_HDMI_UPDATE_DVIHDMI = (4),
	SUNXI_HDMI_UPDATE_RANGE   = (5),
	SUNXI_HDMI_UPDATE_SCAN    = (6),
	SUNXI_HDMI_UPDATE_RATIO   = (7),
};

enum sunxi_hdmi_color_capability {
	SHDMI_RGB888_8BITS    = 0,
	SHDMI_YUV444_8BITS    = 1,
	SHDMI_YUV422_8BITS    = 2,
	SHDMI_YUV420_8BITS    = 3,
	SHDMI_RGB888_10BITS   = 4,
	SHDMI_YUV444_10BITS   = 5,
	SHDMI_YUV422_10BITS   = 6,
	SHDMI_YUV420_10BITS   = 7,
	SHDMI_RGB888_12BITS   = 8,
	SHDMI_YUV444_12BITS   = 9,
	SHDMI_YUV422_12BITS   = 10,
	SHDMI_YUV420_12BITS   = 11,
	SHDMI_RGB888_16BITS   = 12,
	SHDMI_YUV444_16BITS   = 13,
	SHDMI_YUV422_16BITS   = 14,
	SHDMI_YUV420_16BITS   = 15,
	SHDMI_MAX_MASK,
};

typedef enum {
	SUNXI_HDCP_TYPE_NULL   = 0,
	SUNXI_HDCP_TYPE_HDCP14 = 1,
	SUNXI_HDCP_TYPE_HDCP22 = 2,
} sunxi_hdcp_type_t;

/******************************************************************
 * @desc: sunxi hdmi level struct
 *****************************************************************/
struct sunxi_hdmi_rescal_s {
	unsigned long rescal_ctrl_pa;
	u32 bit_hdmi_res_sel;
	u32 bit_rescal_mode;
	u32 bit_cal_ana_en;
	u32 bit_cal_en;

	unsigned long res0_ctrl_pa;
	u32 res0_ctrl_bitmask;
};

struct sunxi_hdmi_plat_s {
	unsigned char version;
	unsigned char use_top_phy;
	unsigned char pixel_mode;
	unsigned char max_linkmode;
	unsigned char hdmi_ver;
	struct {
		unsigned char valid; /* indicate vrr is support */
		unsigned char min;   /* vrr min rate, Unit: Hz */
		unsigned char max;   /* vrr max rate, Unit: Hz */
	} vrr_info;

	struct {
		unsigned char bank_phy;
		unsigned char bank_ctrl;
	} rw_byte;

	unsigned char support_fva;
	unsigned char support_frl;
	unsigned char support_frl_mode;
	unsigned int  support_tmds_clk; /* Unit: KHz */
	/* resistance calibration */
	unsigned char need_res_cal;
	struct sunxi_hdmi_rescal_s  rescal_regs;
	unsigned char arisc_wakeup;
	unsigned char ipi_format;
};

struct sunxi_hdmi_s {
	struct device         *dev;
	struct drm_connector  *connect;
	struct i2c_adapter    *i2c_adap;
	struct mutex  lock_config;

	uintptr_t reg_base;
	u8 smooth_boot;
	u8 resistor_src;
	u8 clock_src;

	struct sunxi_hdmi_plat_s    *plat_data;
	struct disp_device_config	 disp_info;

#if IS_HDMI20
	struct dw_hdmi_s       *dw_hdmi;
#endif
#if IS_HDMI21
	struct dwqp_hdmi_s     *dwqp_hdmi;
#endif
};

/**
 * @desc: sunxi hdmi get color format string
 * @bits: disp define format
 * @return: format string
 */
char *shdmi_color_fmt_string(enum disp_csc_type format);
/**
 * @desc: sunxi hdmi get color depth string
 * @bits: disp define data bits
 * @return: bits string
 */
char *shdmi_color_bits_string(enum disp_data_bits bits);
/*******************************************************************************
 * sunxi hdmi core register write and read function
 ******************************************************************************/
/**
 * @desc: sunxi hdmi get control read or write byte width
 * @return: 1 - 1-byte mode
 *          4 - 4-byte mode
 */
u8 sunxi_hdmi_ctrl_get_rw_byte(void);
/**
 * @desc: sunxi hdmi contorl register write
 * @addr: write address
 * @data: write value
 */
void sunxi_hdmi_ctrl_write(uintptr_t addr, u32 data);
/**
 * @desc: sunxi hdmi contorl register read
 * @addr: read address
 * @return: read value
 */
u32 sunxi_hdmi_ctrl_read(uintptr_t addr);
/*******************************************************************************
 * sunxi hdmi core scdc write and read function
 ******************************************************************************/
/**
 * @desc: sunxi hdmi scdc register write
 * @addr: write address
 * @data: write value
 */
void sunxi_hdmi_scdc_write(u8 addr, u8 data);
/**
 * @desc: sunxi hdmi scdc register read
 * @addr: read address
 * @return: read value
 */
u8 sunxi_hdmi_scdc_read(u8 addr);
/*******************************************************************************
 * sunxi hdmi core phy function
 ******************************************************************************/
/**
 * @desc: sunxi hdmi get phy read or write byte width
 * @return: 1 - 1-byte mode
 *          4 - 4-byte mode
 */
u8 sunxi_hdmi_phy_get_rw_byte(void);
/**
 * @desc: sunxi hdmi phy register write
 * @addr: write address
 * @data: write value
 * @return: 0 - write success
 *         -1 - write failed
 */
int sunxi_hdmi_phy_write(u8 addr, u32 data);
/**
 * @desc: sunxi hdmi phy register read
 * @addr: read address
 * @data: point to read value
 * @return: 0 - read success
 *         -1 - read failed
 */
int sunxi_hdmi_phy_read(u8 addr, u32 *data);
/**
 * @desc: sunxi hdmi phy config
 * @return: 0 - config success
 *         -1 - config failed
 */
int sunxi_hdmi_phy_config(void);
/**
 * @desc: sunxi hdmi phy reset(Optional)
 */
void sunxi_hdmi_phy_reset(void);
/**
 * @desc: sunxi hdmi phy resume(Optional)
 * @return: 0 - resume success
 *         -1 - resume failed
 */
int sunxi_hdmi_phy_resume(void);
/**
 * @desc: sunxi hdmi i2c set mode and rate
 * @mode: i2c mode. standard or fast mode
 * @rate: i2c rate. (*100Hz)
 * @return: 0 - suaccess
 *         -1 - failed
 */
int sunxi_hdmi_i2cm_set_ddc(u32 mode, u32 rate);
/**
 * @desc: sunxi hdmi i2c master xfer, support send and receive
 * @msgs: buffer fot send or receive message
 * @num: send or receive message number
 */
int sunxi_hdmi_i2cm_xfer(struct i2c_msg *msgs, int num);
/**
 * @desc: sunxi hdmi edid parse
 * @buffer: point to edid buffer
 * @return: 0 - parse success
 *         -1 - parse failed
 */
int sunxi_hdmi_edid_parse(u8 *buffer);

/*******************************************************************************
 * sunxi hdmi core hdcp function
 ******************************************************************************/
/**
 * @desc: sunxi hdcp get sink is support hdcp1x
 * @return: 1 - sink support
 *          0 - sink unsupport
 */
int sunxi_hdcp1x_get_sink_cap(void);
/**
 * @desc: sunxi hdcp get sink is support hdcp2x
 * @return: 1 - sink support
 *          0 - sink unsupport
 */
int sunxi_hdcp2x_get_sink_cap(void);
/**
 * @desc: sunxi hdcp2x esm firmware state
 * @return: 1 - firmware valid
 *          0 - firmware invalid
 */
int sunxi_hdcp2x_fw_state(void);
/**
 * @desc: sunxi hdcp2x loading firmware
 * @data: point to firmware data buffer
 * @size: firmware size
 * @return: 0 - loading success
 *         -1 - loading failed
 */
int sunxi_hdcp2x_fw_loading(const u8 *data, size_t size);
/**
 * @desc: sunxi hdcp1x config
 * @state: 1 - enable hdcp1x
 *         0 - disable hdcp 1x
 * @return: 0 - enable/disable success
 *         -1 - enable/disable failed
 */
int sunxi_hdcp1x_config(u8 state);
/**
 * @desc: sunxi hdcp2x config
 * @state: 1 - enable hdcp1x
 *         0 - disable hdcp 1x
 * @return: 0 - enable/disable success
 *         -1 - enable/disable failed
 */
int sunxi_hdcp2x_config(u8 state);
/**
 * @desc: sunxi hdcp state
 * @return: SUNXI_HDCP_DISABLE - disable state
 *          SUNXI_HDCP_ING     - encrypting
 *          SUNXI_HDCP_FAILED  - encry failed
 *          SUNXI_HDCP_SUCCESS - encry success
 */
u8 sunxi_hdcp_get_state(void);

/**
 * @desc: sunxi hdcp set encrypt path
 * @path: encrypt path selection
 * @return: 0 - set success
 *         -1 - set failed
 */
int sunxi_hdcp_set_path(enum shdcp_path_e path);

/*******************************************************************************
 * sunxi hdmi core cec function
 ******************************************************************************/
/**
 * @desc: sunxi cec message dump
 * @msg: point to message buffer
 * @len: message length
 */
void sunxi_cec_msg_dump(u8 *msg, u8 len);
/**
 * @desc: sunxi cec enable/disable
 * @state: 1 - enable
 *         0 - disable
 */
int sunxi_cec_enable(u8 state);
/**
 * @desc: sunxi cec receive message
 * @buf: point to message buffer
 * @return: -1 - failed
 *       other - receive message length
 */
int sunxi_cec_message_receive(u8 *buf);
/**
 * @desc: sunxi cec send message
 * @buf: point to send message buffer
 * @len: message length
 * @times: send retry count
 */
int sunxi_cec_message_send(u8 *buf, u8 len, u8 times);
/**
 * @desc: sunxi cec config logical address
 * @addr: logical address
 */
void sunxi_cec_set_logic_addr(u16 addr);
/**
 * @desc: sunxi cec irq state
 * @return: irq state
 */
u32 sunxi_cec_get_irq_state(void);
/**
 * @desc: sunxi cec get is support arisc wakeup
 * @return: 1 - support. 0 - unsupport
 */
u8 sunxi_cec_support_arisc_wakeup(void);
/*******************************************************************************
 * sunxi hdmi core audio function
 ******************************************************************************/
/**
 * @desc: sunxi hdmi audio set info params
 * @snd_param: sunxi snd params
 * @return: 0 - set info success
 *         -1 - set info failed
 */
int sunxi_hdmi_audio_set_info(hdmi_audio_t *snd_param);

/**
 * @desc: sunxi hdmi audio set parameters
 * @intf: interface type
 * @params: hdmi codec parameters
 * @return: 0 - set success
 *         -1 - set failed
 */
int sunxi_hdmi_audio_set_params(u8 intf, struct hdmi_codec_params params);
/**
 * @desc: sunxi hdmi audio enable
 * @return: 0 - enable success
 *         -1 - enable failed
 */
int sunxi_hdmi_audio_enable(void);
/*******************************************************************************
 * sunxi hdmi core video info function
 ******************************************************************************/
/**
 * @desc: sunxi hdmi get supported HDR mode
 * @return: support hdr mode bitmask
 */
u32 sunxi_hdmi_get_support_hdr_mode(void);
/**
 * @desc: sunxi hdmi get useing disp info
 * @return: disp info struct
 */
struct disp_device_config *sunxi_hdmi_get_disp_info(void);
/**
 * @desc: check sink is support current eotf
 * @info: point to config
 */
int sunxi_hdmi_disp_select_eotf(struct disp_device_config *info);
/**
 * @desc: check sink is support current color space
 * @info: point to config
 * @vic_code: vic code
 */
int sunxi_hdmi_disp_select_space(struct disp_device_config *info, u32 vic_code);
/**
 * @desc: check sink is support current color format
 * @info: point to config
 * @vic_code: vic code
 */
int sunxi_hdmi_disp_select_format(struct disp_device_config *info, u32 vic_code);
/**
 * @desc: check current format,bits is sink support
 * @format: current use format
 * @bits: current use bits
 * @pixel_clk: current timing pixel clock
 */
int sunxi_hdmi_video_check_tmds_clock(u8 format, u8 bits, u32 pixel_clk);
/**
 * @desc: sunxi hdmi video set disp info
 * @disp_param: disp info
 */
int sunxi_hdmi_set_disp_info(struct disp_device_config *disp_param);
/**
 * @desc: sunxi hdmi video force patterm
 * @bit: force enable
 * @value: force value
 */
void sunxi_hdmi_video_set_pattern(u8 bit, u32 value);
/**
 * @desc: sunxi hdmi update sink color capability
 * @vic: current timing vic
 * @return: color capability bitmask
 */
u32 sunxi_hdmi_get_color_capality(u32 vic);
/**
 * @desc: sunxi hdmi select output packets
 * @flags: output packets flags
 * @return: 0 - select success
 *         -1 - select failed
 */
int sunxi_hdmi_select_output_packets(u8 flags);
u8 sunxi_hdmi_get_ipi_format(void);
/**
 * @desc: sunxi hdmi get pixel mode
 * @return: pixel mode
 */
u8 sunxi_hdmi_get_pixel_mode(void);
/**
 * @desc: sunxi hdmi get platform and sink is both support fva
 * @return: 1 - both support
 *          0 - unsupport. (default)
 */
u8 sunxi_hdmi_get_fva_support(void);

u32 sunxi_hdmi_get_plat_max_rate(void);

void sunxi_hdmi_set_plat_max_rate(u32 rate);

/**
 * @desc: sunxi hdmi get tmds mode unencoded bps
 * @return: bps rate (Unit: Mbps)
 */
u32 sunxi_hdmi_get_tmds_unencoded_bps(void);
/**
 * @desc: sunxi hdmi get frl mode unencoded bps
 * @return: bps rate (Unit: Mbps)
 */
u32 sunxi_hdmi_get_frl_unencoded_bps(void);
/**
 * @desc: sunxi hdmi get platform and sink vrr both support
 * @return: true - both suipport
           false - unsupport
 */
bool sunxi_hdmi_get_vrr_support(void);
/**
 * @desc: sunxi hdmi get platform and sink vrr range
 * @min: point to support vrr min rate
 * @max: point to support vrr max rate
 */
void sunxi_hdmi_get_vrr_range(u8 *min, u8 *max);
/**
 * @desc: sunxi hdmi get hpd state
 * @return: 1 - connected
 *          0 - disconnected
 */
u8 sunxi_hdmi_get_hpd(void);
/**
 * @desc: sunxi hdmi get log level
 * @return: current log level
 */
u8 sunxi_hdmi_get_loglevel(void);
/**
 * @desc: sunxi hdmi set log level
 * @level: log level to set
 * @return: 0 - set success
 *         -1 - set failed
 */
int suxni_hdmi_set_loglevel(u8 level);
/**
 * @desc: update driver some control params to lowlevel
 * @info: point to use control params
 * @return: 0 - success
 */
int sunxi_hdmi_ctrl_params_set(struct shdmi_ctrl_s *info);

int sunxi_hdmi_set_drm_frame(struct hdmi_drm_infoframe *frame);
/**
 * @desc: sunxi hdmi disable and disconfig
 * @return: 0 - disconfig success
 *         -1 - disconfig failed
 */
int sunxi_hdmi_disconfig(void);

int sunxi_hdmi_polling(void);
/**
 * @desc: sunxi hdmi check config
 * @return: 0: check done or not issue.
 */
int sunxi_hdmi_check(void);
/**
 * @desc: sunxi hdmi config
 * @return: 0 - success
 */
int sunxi_hdmi_config(void);
/**
 * @desc: sunxi hdmi smooth config
 * @return: 0 - success
 */
int sunxi_hdmi_smooth_config(void);
/**
 * @desc: sunxi hdmi set display mode
 * @timing: sunxi display timing info
 * @mode: drm display mode
 * @return: 0 - set success
 *         -1 - set failed
 */
int sunxi_hdmi_set_disp_mode(disp_timing_t *timing, struct drm_display_mode *mode);
/**
 * @desc: sunxi hdmi initialize
 * @hdmi: sunxi hdmi struct pointer
 * @return: 0 - init success
 *         -1 - init failed
 */
int sunxi_hdmi_init(struct sunxi_hdmi_s *hdmi);
/**
 * @desc: sunxi hdmi exit
 */
void sunxi_hdmi_exit(void);
/**
 * @desc: sunxi hdmi tx info dump
 * @buf: point to save info buffer
 * @return: save buffer size
 */
ssize_t sunxi_hdmi_tx_dump(char *buf);
/**
 * @desc: sunxi hdmi rx info dump
 * @buf: point to save info buffer
 * @return: save buffer size
 */
ssize_t sunxi_hdmi_rx_dump(char *buf);

#endif /* _SUNXI_HDMI_H_ */
