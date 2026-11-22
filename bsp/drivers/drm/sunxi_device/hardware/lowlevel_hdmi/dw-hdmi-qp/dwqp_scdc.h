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

#ifndef _DWQP_SCDC_H_
#define _DWQP_SCDC_H_

#include "dwqp_dev.h"

typedef enum {
	UPD_FLAGS_VIDEO_FIELD = 0,
	UPD_FLAGS_TIMER,
	UPD_FLAGS_CONT,
} upd_flags_mode_enum;

/**
 * @desc: Read data from SCDC register
 * @param: offset - Register offset
 * @param: len - Length of data to read
 * @param: data - Pointer to buffer for read data
 * @return: 0 on success, -1 on failure
 */
int dwqp_scdc_read(u8 offset, u8 len, u8 *data);

/**
 * @desc: Write data to SCDC register
 * @param: offset - Register offset
 * @param: len - Length of data to write
 * @param: data - Pointer to data buffer
 * @return: 0 on success, -1 on failure
 */
int dwqp_scdc_write(u8 offset, u8 len, u8 *data);

/**
 * @desc: Get scrambler status from hardware
 * @return: Scrambler status (0 or 1)
 */
u8 dwqp_scdc_hw_get_scrambler(void);

/**
 * @desc: Set fast mode for I2C communication
 * @param: state - Enable state (0 for disable, 1 for enable)
 * @return: None
 */
void dwqp_scdc_hw_set_fast_mode(u8 state);

/**
 * @desc: Set update flags timer period
 * @param: time - Timer period value
 * @return: None
 */
void dwqp_scdc_hw_set_upd_flags_timer_period(u8 time);

/**
 * @desc: Get update flags from hardware
 * @return: Update flags value
 */
int dwqp_scdc_hw_get_update_flags(void);

/**
 * @desc: Get status update flag from hardware
 * @return: Status update flag value
 */
u8 dwqp_scdc_hw_get_status_update(void);

/**
 * @desc: Read status update flag via DDC
 * @param: data - Pointer to store flag value
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_read_status_update(u8 *data);

/**
 * @desc: Clear status update flag via DDC
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_clear_status_update(void);

/**
 * @desc: Read fast link training ready flag via DDC
 * @param: data - Pointer to store flag value
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_read_flt_ready(u8 *data);

/**
 * @desc: Read FRL start flag via DDC
 * @param: data - Pointer to store flag value
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_read_frl_start(u8 *data);

/**
 * @desc: Read FRL update flag via DDC
 * @param: data - Pointer to store flag value
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_read_frl_update(u8 *data);

/**
 * @desc: Set FRL rate via DDC
 * @param: rate - FRL rate to set
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_set_frl_rate(u8 rate);

/**
 * @desc: Set FFE level via DDC
 * @param: level - FFE level to set
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_set_ffe_level(u8 level);

/**
 * @desc: Read TX FFE pre-shoot only flag via DDC
 * @param: data - Pointer to store flag value
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_read_txffe_pre_shoot_only(u8 *data);

/**
 * @desc: Read TX FFE de-emphasis only flag via DDC
 * @param: data - Pointer to store flag value
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_read_txffe_de_emphasis_only(u8 *data);

/**
 * @desc: Read TX FFE no FFE flag via DDC
 * @param: data - Pointer to store flag value
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_read_txffe_no_ffe(u8 *data);

/**
 * @desc: Read FLT no timeout flag via DDC
 * @param: data - Pointer to store flag value
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_read_flt_no_timeout(u8 *data);

/**
 * @desc: Read status0 flag via DDC
 * @param: data - Pointer to store flag value
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_read_status0_flag(u8 *data);

/**
 * @desc: Read LTP request via DDC
 * @param: data - Pointer to store request value
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_dw_read_ltp_request(u8 *data);

/**
 * @desc: Read update flag via DDC
 * @param: data - Pointer to store flag value
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_dw_read_update_flag(u8 *data);

/**
 * @desc: Clear update flags via DDC
 * @param: data - Pointer to flags to clear
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_dw_clear_update_flags(u8 *data);

/**
 * @desc: Clear FLT update flag
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_clear_flt_update_flag(void);

/**
 * @desc: Clear source test update flag
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_clear_source_test_update_flag(void);

/**
 * @desc: Read test configuration via DDC
 * @param: data - Pointer to store test configuration
 * @return: true on success, false on failure
 */
u8 dwqp_scdc_ddc_read_test_config(u8 *data);

/**
 * @desc: Get RSCC count
 * @return: RSCC count value
 */
int dwqp_scdc_get_rscc_cnt(void);

/**
 * @desc: Get status flags
 * @return: Status flags value
 */
int dwqp_scdc_get_status_flags(void);

/**
 * @desc: Get update flags
 * @return: Update flags value
 */
int dwqp_scdc_get_update_flags(void);

/**
 * @desc: Configure read request
 * @param: enable - Enable state (0 for disable, 1 for enable)
 * @return: None
 */
void dwqp_scdc_config_read_request(u8 enable);

/**
 * @desc: Disable update flags
 * @param: hdmi - HDMI instance
 * @return: None
 */
void dwqp_scdc_config_upd_flags_disable(struct dwqp_hdmi_s *hdmi);

/**
 * @desc: Enable update flags
 * @param: sink - HDMI sink instance
 * @param: mode - Update flags mode
 * @return: None
 */
void dwqp_scdc_config_upd_flags_enable(struct shdmi_sink_s *sink, u8 mode);

/**
 * @desc: Resume update flags configuration
 * @param: hdmi - HDMI instance
 * @return: None
 */
void dwqp_scdc_config_upd_flags_resume(struct dwqp_hdmi_s *hdmi);

/**
 * @desc: Start LTS3 configuration
 * @param: hdmi - HDMI instance
 * @return: None
 */
void dwqp_scdc_config_lts3_start(struct dwqp_hdmi_s *hdmi);

/**
 * @desc: Pause LTS3 configuration
 * @param: hdmi - HDMI instance
 * @return: None
 */
void dwqp_scdc_config_lts3_pause(struct dwqp_hdmi_s *hdmi);

/**
 * @desc: Resume LTS3 configuration
 * @param: hdmi - HDMI instance
 * @return: None
 */
void dwqp_scdc_config_lts3_resume(struct dwqp_hdmi_s *hdmi);

/**
 * @desc: Configure test read request
 * @param: test_rr_delay - Test read request delay
 * @return: None
 */
void scdc_config_test_read_request(u8 test_rr_delay);

/**
 * @desc: Get preferred scramble configuration
 * @return: Preferred scramble configuration
 */
s8 dwqp_scdc_config(void);

/**
 * @desc: Handle update flag
 * @param: qp_core - HDMI QP core instance
 * @return: None
 */
void dwqp_scdc_handle_update_flag(struct dwqp_hdmi_s *qp_core);

/**
 * @desc: Check interrupt status
 * @return: Interrupt status
 */
u8 dwqp_scdc_check_interrupt(void);

/**
 * @desc: Read byte from SCDC register
 * @param: offset - Register offset
 * @return: Read value
 */
u8 dwqp_scdc_readb(u8 offset);

/**
 * @desc: Write byte to SCDC register
 * @param: offset - Register offset
 * @param: data - Data to write
 * @return: None
 */
void dwqp_scdc_writeb(u8 offset, u8 data);

/**
 * @desc: Set SCDC version
 * @param: sink - HDMI sink instance
 * @return: None
 */
void scdc_set_version(struct shdmi_sink_s *sink);

/**
 * @desc: Print polling mode
 * @param: hdmi - HDMI instance
 * @return: None
 */
void scdc_print_polling_mode(struct dwqp_hdmi_s *hdmi);

/**
 * @desc: Dump SCDC information
 * @return: 0 on success, negative value on failure
 */
int dwqp_scdc_info_dump(void);



//SCDC Configuration Register
#define SCDC_CONFIG					0x00000140
#define SCDC_CONFIG_RR_EN_MASK				            BIT(0)
#define SCDC_CONFIG_RR_REPLY_WITH_STOP_MASK		        BIT(1)
#define SCDC_CONFIG_UPD_FLAGS_POLL_EN_MASK		        BIT(4)
#define SCDC_CONFIG_UPD_FLAGS_AUTO_CLR_MASK		        BIT(6)
#define SCDC_CONFIG_UPD_FLAGS_RD_CLR_NBYTES_MASK	    BIT(7)
#define SCDC_CONFIG_I2C_FM_EN_MASK			            BIT(12)
#define SCDC_CONFIG_UPD_FLAGS_POLL_MODE_MASK		    GENMASK(17, 16)
#define SCDC_CONFIG_UPD_FLAGS_POLL_TIMER_PERIOD_MASK	GENMASK(27, 20)

//SCDC Control Register
#define SCDC_CONTROL					0x00000148
#define SCDC_CONTROL_UPD_FLAGS_RD_REQ_MASK		    BIT(0)
#define SCDC_CONTROL_UPD_FLAGS_CLR_REQ_MASK		    BIT(1)
#define SCDC_CONTROL_UPD_FLAGS_POLL_CONT_REQ_MASK	BIT(2)

//SCDC Status Register
#define SCDC_STATUS					0x00000150
#define SCDC_STATUS_UPD_FLAGS0_MASK			GENMASK(7, 0)
#define SCDC_STATUS_UPD_FLAGS1_MASK			GENMASK(15, 8)
#define SCDC_STATUS_UPD_FLAGS_MASK			GENMASK(15, 0)

//Scrambler Configuration 0 Register
#define SCRAMB_CONFIG0					0x00000960
#define SCRAMB_CONFIG0_ENABLE_MASK			BIT(0)

#endif	/* _DWQP_SCDC_H_ */
