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

#ifndef _DWQP_MC_H_
#define _DWQP_MC_H_

#include "dwqp_dev.h"

#define DWQP_REFCLK    200000000


void dwqp_mc_config_basetimer(void);

u32 dwqp_mc_get_refclk(void);

void dwqp_mc_get_core_id(unsigned char *ptr);

void dwqp_mc_get_ver_type(unsigned char *ptr);

void dwqp_mc_get_ver_num(unsigned char *ptr);

int dwqp_mc_swrst(enum dwqp_mu_swrst_e idx);

u8 dwqp_mc_check_support(enum dwqp_mu_support_e idx);

u32 dwqp_irq_state_read(enum dwqp_mu_int_e idx);

int dwqp_irq_force(enum dwqp_mu_int_e idx, u8 mask);

int dwqp_irq_clear_all(enum dwqp_mu_int_e idx, u32 value);

int dwqp_irq_clear_bit(enum dwqp_mu_int_e idx, u32 mask);

int dwqp_irq_set_mask(enum dwqp_mu_int_e idx, u32 value);

void dwqp_irq_mute_all(void);

void dwqp_irq_unmute_all(void);

u32 dwqp_mc_get_flt_state(void);

u32 dwqp_mc_get_update_flags_change(void);

int dwqp_mc_wait_avp_clock_lock(void);

int dwqp_mc_wait_linkqp_clock_lock(void);

void dwqp_mc_config_all_module(u8 status);

void dwqp_mc_config_datapath(u8 mode);

void dwqp_mc_enable_cec(u8 enable);

ssize_t dwqp_mc_dump(char *buf);

//Core Identification Register
#define DWQP_CORE_ID					        0x00000000

//IP Version Number Register
#define VER_NUMBER				        0x00000004

//IP Version Type Register
#define VER_TYPE				        0x00000008

//Core Configuration Identification Register
#define CONFIG_REG						0x0000000C
#define CONFIG_REG_AVP_MASK				BIT(0)
#define CONFIG_REG_PR_MASK				BIT(4)
#define CONFIG_REG_HDCP14_MASK			BIT(8)
#define CONFIG_REG_HDCP14_DKSET_MASK	BIT(9)
#define CONFIG_REG_HDCP_SW_SHA1_MASK	BIT(10)
#define CONFIG_REG_FRL_MASK				BIT(12)
#define CONFIG_REG_EEMP_MASK			BIT(13)
#define CONFIG_REG_VTEM_MASK			BIT(14)
#define CONFIG_REG_CVTEM_MASK			BIT(15)
#define CONFIG_REG_AUD_3D_MASK			BIT(20)
#define CONFIG_REG_AUD_HBR_MASK			BIT(21)
#define CONFIG_REG_AUD_MS_MASK			BIT(22)
#define CONFIG_REG_AUD_UD_MASK			BIT(23)
#define CONFIG_REG_EARCRX_MASK			BIT(24)
#define CONFIG_REG_CEC_MASK				BIT(28)

//Core Timestamp HHMM Register
#define CORE_TIMESTAMP_HHMM			    0x00000014

//Core Timestamp MMDD Register
#define CORE_TIMESTAMP_MMDD			    0x00000018

//Core Timestamp YYYY Register
#define CORE_TIMESTAMP_YYYY			    0x0000001C

//Main Unit Global Software Reset Request Register
#define MU_SWRSTREQ						0x00000040
#define MU_SWRSTREQ_MASTER_MASK				        	BIT(0)
#define MU_SWRSTREQ_MASTER_NORB_MASK				    BIT(1)
#define MU_SWRSTREQ_AVP_MASK					        BIT(5)
#define MU_SWRSTREQ_AVP_DATAPATH_MASK				    BIT(6)
#define MU_SWRSTREQ_AVP_DATAPATH_VIDEO_MASK			    BIT(7)
#define MU_SWRSTREQ_AVP_DATAPATH_HDCP_KEY_MASK			BIT(8)
#define MU_SWRSTREQ_AVP_DATAPATH_PACKET_MASK			BIT(9)
#define MU_SWRSTREQ_AVP_DATAPATH_PACKET_AUDIO_MASK		BIT(10)
#define MU_SWRSTREQ_AVP_DATAPATH_PACKET_METADATA_MASK	BIT(11)
#define MU_SWRSTREQ_I2C_MASK					        BIT(16)
#define MU_SWRSTREQ_CEC_MASK					        BIT(17)
#define MU_SWRSTREQ_CEC_CTRL_MASK				        BIT(18)

//Main Unit Global SW Disable Register
#define MU_SWDIS						0x00000044
#define MU_SWDIS_AVP_MASK					        BIT(4)
#define MU_SWDIS_AVP_DATAPATH_MASK				    BIT(5)
#define MU_SWDIS_AVP_DATAPATH_VIDEO_MASK			BIT(6)
#define MU_SWDIS_AVP_DATAPATH_FRL_MASK				BIT(7)
#define MU_SWDIS_AVP_DATAPATH_TMDS_MASK				BIT(8)
#define MU_SWDIS_AVP_DATAPATH_PACKET_MASK			BIT(9)
#define MU_SWDIS_AVP_DATAPATH_PACKET_AUDIO_MASK		BIT(10)
#define MU_SWDIS_AVP_DATAPATH_PACKET_METADATA_MASK	BIT(11)
#define MU_SWDIS_I2C_MASK					        BIT(16)
#define MU_SWDIS_CEC_MASK					        BIT(17)
#define MU_SWDIS_CEC_CTRL_MASK					    BIT(18)

//Main Unit Reset Manager Config 0 Register
#define MU_RSTMGR_CFG0						0x00000048
#define MU_RSTMGR_CFG0_IPICLK_OVR_EN_MASK			BIT(0)
#define MU_RSTMGR_CFG0_VIDQPCLK_OVR_EN_MASK			BIT(1)
#define MU_RSTMGR_CFG0_LINKQPCLK_OVR_EN_MASK		BIT(2)
#define MU_RSTMGR_CFG0_AUDCLK_OVR_EN_MASK			BIT(3)
#define MU_RSTMGR_CFG0_IPICLK_OVR_VAL_MASK			BIT(8)
#define MU_RSTMGR_CFG0_VIDQPCLK_OVR_VAL_MASK		BIT(9)
#define MU_RSTMGR_CFG0_LINKQPCLK_OVR_VAL_MASK		BIT(10)
#define MU_RSTMGR_CFG0_AUDCLK_OVR_VAL_MASK			BIT(11)

//Main Unit Reset Manager Status 0 Register
#define MU_RSTMGR_STS0						0x00000050
#define MU_RSTMGR_STS0_MASTER_REFCLK_MASK			        BIT(0)
#define MU_RSTMGR_STS0_MASTER_IPICLK_MASK			        BIT(1)
#define MU_RSTMGR_STS0_MASTER_VIDQPCLK_MASK			        BIT(2)
#define MU_RSTMGR_STS0_MASTER_LINKQPCLK_MASK		        BIT(3)
#define MU_RSTMGR_STS0_MASTER_AUDCLK_MASK			        BIT(4)
#define MU_RSTMGR_STS0_MASTER_NORB_REFCLK_MASK		        BIT(7)
#define MU_RSTMGR_STS0_MASTER_NORB_IPICLK_MASK		        BIT(8)
#define MU_RSTMGR_STS0_MASTER_NORB_VIDQPCLK_MASK	        BIT(9)
#define MU_RSTMGR_STS0_MASTER_NORB_LINKQPCLK_MASK	        BIT(10)
#define MU_RSTMGR_STS0_MASTER_NORB_AUDQPCLK_MASK	        BIT(11)
#define MU_RSTMGR_STS0_AVP_REFCLK_MASK				        BIT(14)
#define MU_RSTMGR_STS0_AVP_IPICLK_MASK				        BIT(15)
#define MU_RSTMGR_STS0_AVP_VIDQPCLK_MASK			        BIT(16)
#define MU_RSTMGR_STS0_AVP_LINKQPCLK_MASK			        BIT(17)
#define MU_RSTMGR_STS0_AVP_AUDCLK_MASK				        BIT(18)
#define MU_RSTMGR_STS0_AVP_DATAPATH_REFCLK_MASK			    BIT(20)
#define MU_RSTMGR_STS0_AVP_DATAPATH_IPICLK_MASK			    BIT(21)
#define MU_RSTMGR_STS0_AVP_DATAPATH_VIDQPCLK_MASK		    BIT(22)
#define MU_RSTMGR_STS0_AVP_DATAPATH_LINKQPCLK_MASK		    BIT(23)
#define MU_RSTMGR_STS0_AVP_DATAPATH_AUDCLK_MASK			    BIT(24)
#define MU_RSTMGR_STS0_AVP_DATAPATH_VIDEO_REFCLK_MASK		BIT(25)
#define MU_RSTMGR_STS0_AVP_DATAPATH_VIDEO_IPICLK_MASK		BIT(26)
#define MU_RSTMGR_STS0_AVP_DATAPATH_VIDEO_VIDQPCLK_MASK		BIT(27)
#define MU_RSTMGR_STS0_AVP_DATAPATH_VIDEO_LINKQPCLK_MASK	BIT(28)
#define MU_RSTMGR_STS0_AVP_DATAPATH_VIDEO_AUDCLK_MASK		BIT(29)

//Main Unit Reset Manager Status 1 Register
#define MU_RSTMGR_STS1						0x00000054
#define MU_RSTMGR_STS1_AVP_DATAPATH_FRL_VIDQPCLK_MASK		    BIT(0)
#define MU_RSTMGR_STS1_AVP_DATAPATH_FRL_LINKQPCLK_MASK		    BIT(1)
#define MU_RSTMGR_STS1_AVP_DATAPATH_TMDS_VIDQPCLK_MASK		    BIT(2)
#define MU_RSTMGR_STS1_AVP_DATAPATH_TMDS_LINKQPCLK_MASK		    BIT(3)
#define MU_RSTMGR_STS1_AVP_DATAPATH_HDCP_LINKQPCLK_MASK		    BIT(4)
#define MU_RSTMGR_STS1_AVP_DATAPATH_PACKET_VIDQPCLK_MASK	    BIT(5)
#define MU_RSTMGR_STS1_AVP_DATAPATH_PACKET_AUDCLK_MASK		    BIT(6)
#define MU_RSTMGR_STS1_AVP_DATAPATH_PACKET_LINKQPCLK_MASK	    BIT(7)
#define MU_RSTMGR_STS1_AVP_DATAPATH_PACKET_AUDIO_AUDCLK_MASK	BIT(8)
#define MU_RSTMGR_STS1_AVP_DATAPATH_PACKET_AUDIO_VIDQPCLK_MASK	BIT(9)
#define MU_RSTMGR_STS1_AVP_DATAPATH_PACKET_MTDATA_VIDQPCLK_MASK	BIT(10)
#define MU_RSTMGR_STS1_I2C_REFCLK_MASK				            BIT(11)
#define MU_RSTMGR_STS1_I2C_LINKQPCLK_MASK			            BIT(12)
#define MU_RSTMGR_STS1_CEC_REFCLK_MASK				            BIT(13)
#define MU_RSTMGR_STS1_CEC_CTRL_REFCLK_MASK			            BIT(14)
#define MU_RSTMGR_STS1_APB_APB_PCLK_MASK			            BIT(22)
#define MU_RSTMGR_STS1_APB_IPICLK_MASK				            BIT(23)
#define MU_RSTMGR_STS1_APB_VIDQPCLK_MASK			            BIT(24)
#define MU_RSTMGR_STS1_APB_LINKQPCLK_MASK			            BIT(25)
#define MU_RSTMGR_STS1_APB_AUDCLK_MASK				            BIT(26)
#define MU_RSTMGR_STS1_APB_REFCLK_MASK				            BIT(28)

//Main Unit Reset Manager Status 2 Register
#define MU_RSTMGR_STS2						0x00000058
#define MU_RSTMGR_STS2_IPICLK_OVR_STAT_MASK			BIT(0)
#define MU_RSTMGR_STS2_VIDQPCLK_OVR_STAT_MASK		BIT(1)
#define MU_RSTMGR_STS2_LINKQP_OVR_STAT_MASK			BIT(2)
#define MU_RSTMGR_STS2_AUDCLK_OVR_STAT_MASK			BIT(3)
#define MU_RSTMGR_STS2_EARC_BPCLK_OVR_STAT_MASK		BIT(4)

//Main Unit Timer Base Config Register
#define MU_TIMER_BASE_CONFIG				0x00000080
#define MU_TIMER_BASE_CONFIG_TIMER_BASE_MASK		GENMASK(28, 0)

//Main Unit Timer Base Status Register
#define MU_TIMER_BASE_STATUS				0x00000084
#define MU_TIMER_BASE_STATUS_TIMER_BASE_LOCK_MASK	BIT(0)

//Main Unit CMU Config 0 Register
#define MU_CMU_CONFIG0						0x000000A0
#define MU_CMU_CONFIG0_CMU_EN_MASK				    BIT(0)

//Main Unit CMU Config 1 Register
#define MU_CMU_CONFIG1						0x000000A4
#define MU_CMU_CONFIG1_IPICLK_MARGIN_MASK			GENMASK(14, 0)
#define MU_CMU_CONFIG1_VIDQPCLK_MARGIN_MASK			GENMASK(30, 16)

//Main Unit CMU Config 2 Register
#define MU_CMU_CONFIG2						0x000000A8
#define MU_CMU_CONFIG2_LINKQPCLK_MARGIN_MASK		GENMASK(14, 0)
#define MU_CMU_CONFIG2_AUDCLK_MARGIN_MASK			GENMASK(30, 16)

//Main Unit CMU Status Register
#define MU_CMU_STATUS						0x000000B0
#define MU_CMU_STATUS_IPICLK_LOCK_MASK				BIT(0)
#define MU_CMU_STATUS_IPICLK_OFF_MASK				BIT(1)
#define MU_CMU_STATUS_VIDQPCLK_LOCK_MASK			BIT(2)
#define MU_CMU_STATUS_VIDQPCLK_OFF_MASK				BIT(3)
#define MU_CMU_STATUS_LINKQPCLK_LOCK_MASK			BIT(4)
#define MU_CMU_STATUS_LINKQPCLK_OFF_MASK			BIT(5)
#define MU_CMU_STATUS_AUDCLK_LOCK_MASK				BIT(6)
#define MU_CMU_STATUS_AUDCLK_OFF_MASK				BIT(7)
#define MU_CMU_STATUS_ALL_MASK					    GENMASK(7, 0)

//Main Unit CMU IPICLK Freq Register
#define MU_CMU_IPICLK_FREQ					0x000000B4
#define MU_CMU_IPICLK_FREQ_MASK					GENMASK(19, 0)

//Main Unit CMU VIDQPCLK Freq Register
#define MU_CMU_VIDQPCLK_FREQ				0x000000B8
#define MU_CMU_VIDQPCLK_FREQ_MASK				GENMASK(19, 0)

//Main Unit CMU LINKQPCLK Freq Register
#define MU_CMU_LINKQPCLK_FREQ				0x000000BC
#define MU_CMU_LINKQPCLK_FREQ_MASK				GENMASK(19, 0)

//Main Unit CMU AUDCLK Freq Register
#define MU_CMU_AUDCLK_FREQ					0x000000C0
#define MU_CMU_AUDCLK_FREQ_MASK					GENMASK(19, 0)

//Main Unit Status Register
#define MU_STATUS						    0x00000180
#define MU_STATUS_BPCLK_VALID_MASK				BIT(0)

/*******************************************************************************
 * @desc: Main Unit Interrupt All Mask Value
 ******************************************************************************/
#define MU_INT_STATUS_ALL_MASK              GENMASK(31, 0)

/*******************************************************************************
 * @desc: Main Unit Interrupt Vector Table Register
 * @btis: BIT(0): main unit 0 interrupt vector triggered. OR
 *        BIT(1): main unit 1 interrupt vector triggered. OR
 ******************************************************************************/
#define MU_INTVEC_INDEX					0x00003000
#define MU_INTVEC_INDEX_0_MASK				BIT(0)
#define MU_INTVEC_INDEX_1_MASK				BIT(1)

/*******************************************************************************
 * @desc: Main Unit 0 Interrupt Status Register
 * @btis: BIT(0): ipi_clock locked change interrupt.
 *        BIT(1): ipi clock is off(not running) change interrupt.
 *        BIT(2): video qp clock locked change interrupt
 *        BIT(3):
 ******************************************************************************/
#define MU_INT0_STATUS					0x00003010
#define QP_INT_MU0_MASK_IPICLK_LOCK_CHG		    BIT(0)
#define QP_INT_MU0_MASK_IPICLK_OFF_CHG			    BIT(1)
#define MU_INT0_VIDQPCLK_LOCKED_CHG_MASK	    BIT(2)
#define MU_INT0_VIDQPCLK_OFF_CHG_MASK		    BIT(3)
#define MU_INT0_LINKQPCLK_LOCKED_CHG_MASK	    BIT(4)
#define MU_INT0_LINKQPCLK_OFF_CHG_MASK		    BIT(5)
#define MU_INT0_AUDCLK_LOCKED_CHG_MASK		    BIT(6)
#define MU_INT0_AUDCLK_OFF_CHG_MASK			    BIT(7)
#define MU_INT0_TIMER_BASE_LOCKED_MASK		    BIT(24)
#define MU_INT0_RESET_MANAGER_STATUS_END_MASK   BIT(29)
#define MU_INT0_APB_REGBANK_READY_MASK		    BIT(31)
#define MU_INT0_ALL_MASK				        0xA10000FF

//Main Unit Interrupt Mask 0 Register
#define MU_INT0_MASK					0x00003014
#define MU_INT_MASK_ALL_MASK               GENMASK(31, 0)

//Main Unit Interrupt Clear 0 Register
#define MU_INT0_CLEAR					0x00003018
#define MU_INT_CLEAR_ALL_MASK               GENMASK(31, 0)

//Main Unit Interrupt Force 0 Register
#define MU_INT0_FORCE					0x0000301C

//Main Unit Interrupt Status 1 Register
#define MU_INT1_STATUS					0x00003020
#define MU_INT1_I2CM_DONE_MASK				BIT(0)
#define MU_INT1_I2CM_RR_MASK				BIT(1)
#define MU_INT1_I2CM_NACK_RCVD_MASK			BIT(2)
#define MU_INT1_I2CM_ARB_LOST_MASK			BIT(3)
#define MU_INT1_SCDC_UPD_FLAGS_RD_MASK		BIT(8)
#define MU_INT1_SCDC_UPD_FLAGS_CHG_MASK		BIT(9)
#define MU_INT1_SCDC_UPD_FLAGS_CLR_MASK		BIT(10)
#define MU_INT1_SCDC_RR_REPLY_STOP_MASK		BIT(11)
#define MU_INT1_SCDC_NACK_RCVD_MASK			BIT(12)
#define MU_INT1_FLT_EXIT_TO_LTSP_MASK		BIT(20)
#define MU_INT1_FLT_EXIT_TO_LTS4_MASK		BIT(21)
#define MU_INT1_FLT_EXIT_TO_LTSL_MASK		BIT(22)
#define MU_INT1_FLT_ALL_MASK				GENMASK(22, 20)
#define MU_INT1_ALL_MASK				    0x00701FFF

//Main Unit Interrupt Mask 1 Register
#define MU_INT1_MASK					0x00003024

//Main Unit Interrupt Clear 1 Register
#define MU_INT1_CLEAR					0x00003028

//Main Unit Interrupt Force 1 Register
#define MU_INT1_FORCE					0x0000302C


//AVP Interrupt Vector Table Register
#define AVP_INTVEC_INDEX				0x00003800
#define AVP_INTVEC_INDEX_0_MASK				BIT(0)
#define AVP_INTVEC_INDEX_1_MASK				BIT(1)
#define AVP_INTVEC_INDEX_2_MASK				BIT(2)
#define AVP_INTVEC_INDEX_3_MASK				BIT(3)
#define AVP_INTVEC_INDEX_4_MASK				BIT(4)
#define AVP_INTVEC_INDEX_5_MASK				BIT(5)
#define AVP_INTVEC_INDEX_6_MASK				BIT(6)

//AVP Interrupt Status 0 Register
#define AVP_INT0_STATUS					0x00003810
#define AVP_INT0_IPI_NOT_SUPPORTED_MASK			    BIT(0)
#define AVP_INT0_DEFAULT_PHASE_VIO_MASK			    BIT(4)
#define AVP_INT0_EMP_VTEM_TX_DONE_MASK			    BIT(5)
#define AVP_INT0_EMP_CVTEM_TX_DONE_MASK			    BIT(6)
#define AVP_INT0_EMP_EXTMEM_TX_DONE_MASK		    BIT(7)
#define AVP_INT0_EMP_TX_DONE_MASK			        BIT(8)
#define AVP_INT0_EMP_TX_MTW_VIO_MASK			    BIT(9)
#define AVP_INT0_EMP_EXTMEM_THR_PASS_MASK		    BIT(10)
#define AVP_INT0_TMDS_FIFO_OVF_MASK			        BIT(12)
#define AVP_INT0_AUDIO_FIFO_UDF_MASK			    BIT(16)
#define AVP_INT0_PKTZ_FRLCHAR_FIFO_OVF_MASK		    BIT(20)
#define AVP_INT0_AUDPKT_INVALID_SAMPLE_PRESENT_MASK	BIT(24)
#define AVP_INT0_AUDPKT_3DAUD_PKT0_MISSING_MASK		BIT(25)
#define AVP_INT0_AUDPKT_3DAUD_PKT1_MISSING_MASK		BIT(26)
#define AVP_INT0_AUDPKT_3DAUD_PKT2_MISSING_MASK		BIT(26)
#define AVP_INT0_AUDPKT_3DAUD_PKT3_MISSING_MASK		BIT(28)

//AVP Interrupt Mask 0 Register
#define AVP_INT0_MASK					0x00003814

//AVP Interrupt Clear 0 Register
#define AVP_INT0_CLEAR					0x00003818

//AVP Interrupt Force 0 Register
#define AVP_INT0_FORCE					0x0000381C

//AVP Interrupt Status 1 Register
#define AVP_INT1_STATUS					0x00003820
	#define AVP_INT1_DKSET_DONE_MASK			        BIT(0)
	#define AVP_INT1_KSV_LIST_DONE_MASK			        BIT(1)
	#define AVP_INT1_I2C_TIMEOUT_MASK			        BIT(2)
	#define AVP_INT1_I2C_NACK_RCV_MASK			        BIT(3)
	#define AVP_INT1_BKSV_REVOC_FAIL_MASK			    BIT(4)
	#define AVP_INT1_SHA1_MSG_MASK				        BIT(5)
	#define AVP_INT1_AUTH_CHG_MASK				        BIT(6)
	#define AVP_INT1_AUDPKT_ACR_CTS_CALC_MASK		    BIT(8)
	#define AVP_INT1_FRL_RSFEC_ALIGN_BUFFER_FULL_MASK	BIT(12)
	#define AVP_INT1_TMDS_FIFO_UDF_MASK			        BIT(16)
	#define AVP_INT1_PKTZ_FRLCHAR_FIFO_UDF_MASK		    BIT(20)
	#define AVP_INT1_OPERATION_MODE_FAILED_MASK		    BIT(24)
	#define AVP_INT1_BKSV_INVALID_MASK			        BIT(25)
	#define AVP_INT1_INTEGRITY_INVALID_MASK			    BIT(26)
	#define AVP_INT1_TOPOLOGY_INVALID_MASK			    BIT(26)
	#define AVP_INT1_SYNC_INVALID_MASK			        BIT(28)
	#define AVP_INT1_READY_BIT_FAIL_MASK			    BIT(29)
	#define AVP_INT1_ALL_HDCP_MASK				        0x3F00007F
	#define AVP_INT1_ALL_OTHERS_MASK			        0x00111100

//AVP Interrupt Mask 1 Register
#define AVP_INT1_MASK					0x00003824

//AVP Interrupt Clear 1 Register
#define AVP_INT1_CLEAR					0x00003828

//AVP Interrupt Force 1 Register
#define AVP_INT1_FORCE					0x0000382C

//AVP Interrupt Status 2 Register
#define AVP_INT2_STATUS					0x00003830
#define AVP_INT2_NULL_SENT_MASK				BIT(0)
#define AVP_INT2_ACR_SENT_MASK				BIT(1)
#define AVP_INT2_AUDS_SENT_MASK				BIT(2)
#define AVP_INT2_GCP_SENT_MASK				BIT(3)
#define AVP_INT2_ACP_SENT_MASK				BIT(4)
#define AVP_INT2_ISRC1_SENT_MASK			BIT(5)
#define AVP_INT2_ISRC2_SENT_MASK			BIT(6)
#define AVP_INT2_GMD_SENT_MASK				BIT(7)
#define AVP_INT2_AMD_SENT_MASK				BIT(8)
#define AVP_INT2_EMP_SENT_MASK				BIT(9)
#define AVP_INT2_VSI_SENT_MASK				BIT(10)
#define AVP_INT2_AVI_SENT_MASK				BIT(11)
#define AVP_INT2_SPDI_SENT_MASK				BIT(12)
#define AVP_INT2_AUDI_SENT_MASK				BIT(13)
#define AVP_INT2_NVI_SENT_MASK				BIT(14)
#define AVP_INT2_DRMI_SENT_MASK				BIT(15)
#define AVP_INT2_GHDMI1_SENT_MASK			BIT(16)
#define AVP_INT2_GHDMI2_SENT_MASK			BIT(17)
#define AVP_INT2_ACP_TO_MASK				BIT(18)
#define AVP_INT2_SPDI_TO_MASK				BIT(19)
#define AVP_INT2_ISRC_TO_MASK				BIT(20)
#define AVP_INT2_ACR_TO_MASK				BIT(21)
#define AVP_INT2_GHDMI1_UNSENT_MASK			BIT(22)
#define AVP_INT2_GHDMI2_UNSENT_MASK			BIT(23)
#define AVP_INT2_GMD_P0PKT_UNSENT_MASK		BIT(24)

//AVP Interrupt Mask 2 Register
#define AVP_INT2_MASK					0x00003834

//AVP Interrupt Clear 2 Register
#define AVP_INT2_CLEAR					0x00003838

//AVP Interrupt Force 2 Register
#define AVP_INT2_FORCE					0x0000383C

//AVP Interrupt Status 3 Register
#define AVP_INT3_STATUS					0x00003840
#define AVP_INT3_ESM_GLOBAL_GPIO_OUT3_CHG_MASK		BIT(0)
#define AVP_INT3_ESM_GLOBAL_GPIO_OUT2_CHG_MASK		BIT(1)
#define AVP_INT3_ESM_GLOBAL_GPIO_OUT1_CHG_MASK		BIT(2)
#define AVP_INT3_ESM_GLOBAL_GPIO_OUT0_CHG_MASK		BIT(3)
#define AVP_INT3_ESM_P0_GPIO_OUT15_CHG_MASK		    BIT(4)
#define AVP_INT3_ESM_P0_GPIO_OUT14_CHG_MASK		    BIT(5)
#define AVP_INT3_ESM_P0_GPIO_OUT13_CHG_MASK		    BIT(6)
#define AVP_INT3_ESM_P0_GPIO_OUT12_CHG_MASK		    BIT(7)
#define AVP_INT3_ESM_P0_GPIO_OUT11_CHG_MASK		    BIT(8)
#define AVP_INT3_ESM_P0_GPIO_OUT10_CHG_MASK		    BIT(9)
#define AVP_INT3_ESM_P0_GPIO_OUT9_CHG_MASK		    BIT(10)
#define AVP_INT3_ESM_P0_GPIO_OUT8_CHG_MASK		    BIT(11)
#define AVP_INT3_ESM_P0_GPIO_OUT7_CHG_MASK		    BIT(12)
#define AVP_INT3_ESM_P0_GPIO_OUT6_CHG_MASK		    BIT(13)
#define AVP_INT3_ESM_P0_GPIO_OUT5_CHG_MASK		    BIT(14)
#define AVP_INT3_ESM_P0_GPIO_OUT4_CHG_MASK		    BIT(15)
#define AVP_INT3_ESM_P0_GPIO_OUT3_CHG_MASK		    BIT(16)
#define AVP_INT3_ESM_P0_GPIO_OUT2_CHG_MASK		    BIT(17)
#define AVP_INT3_ESM_P0_GPIO_OUT1_CHG_MASK		    BIT(18)
#define AVP_INT3_ESM_P0_GPIO_OUT0_CHG_MASK		    BIT(19)
#define AVP_INT3_ESM_TX_MASK				        GENMASK(19, 15)

//AVP Interrupt Mask 3 Register
#define AVP_INT3_MASK					0x00003844

//AVP Interrupt Clear 3 Register
#define AVP_INT3_CLEAR					0x00003848

//AVP Interrupt Force 3 Register
#define AVP_INT3_FORCE					0x0000384C

//AVP Interrupt Status 4 Register
#define AVP_INT4_STATUS					0x00003850
#define AVP_INT4_PAI_PAIR_LAYOUT_CHG_MASK		BIT(0)
#define AVP_INT4_PAI_FORMAT_CHG_MASK			BIT(1)
#define AVP_INT4_AUDIO_FIFO_OVF_MASK			BIT(4)
#define AVP_INT4_I2S_WS_ERR_MASK			    BIT(8)
#define AVP_INT4_I2S_BBIT_ERR_MASK			    BIT(9)
#define AVP_INT4_SPDIF_LINE0_PARITY_ERR_MASK	BIT(12)
#define AVP_INT4_SPDIF_LINE1_PARITY_ERR_MASK	BIT(13)
#define AVP_INT4_SPDIF_LINE2_PARITY_ERR_MASK	BIT(14)
#define AVP_INT4_SPDIF_LINE3_PARITY_ERR_MASK	BIT(15)
#define AVP_INT4_SPDIF_LINE0_PROTOCOL_ERR_MASK	BIT(16)
#define AVP_INT4_SPDIF_LINE1_PROTOCOL_ERR_MASK	BIT(17)
#define AVP_INT4_SPDIF_LINE2_PROTOCOL_ERR_MASK	BIT(18)
#define AVP_INT4_SPDIF_LINE3_PROTOCOL_ERR_MASK	BIT(19)

//AVP Interrupt Mask 4 Register
#define AVP_INT4_MASK					0x00003854

//AVP Interrupt Clear 4 Register
#define AVP_INT4_CLEAR					0x00003858

//AVP Interrupt Force 4 Register
#define AVP_INT4_FORCE					0x0000385C

//AVP Interrupt Status 5 Register
#define AVP_INT5_STATUS					0x00003860
#define AVP_INT5_VIDIF_VMON_HMEAS_MASK		BIT(0)
#define AVP_INT5_VIDIF_VMON_VMEAS_MASK		BIT(1)
#define AVP_INT5_VID_FIFO_UDF_MASK			BIT(4)

//AVP Interrupt Mask 5 Register
#define AVP_INT5_MASK					0x00003864

//AVP Interrupt Clear 5 Register
#define AVP_INT5_CLEAR					0x00003868

//AVP Interrupt Force 5 Register
#define AVP_INT5_FORCE					0x0000386C

//AVP Interrupt Status 6 Register
#define AVP_INT6_STATUS					0x00003870
#define AVP_INT6_VID_FIFO_OVF_MASK			BIT(0)

//AVP Interrupt Mask 6 Register
#define AVP_INT6_MASK					0x00003874

//AVP Interrupt Clear 6 Register
#define AVP_INT6_CLEAR					0x00003878

//AVP Interrupt Force 6 Register
#define AVP_INT6_FORCE					0x0000387C

//CEC Interrupt Status Register
#define CEC_INT_STATUS					0x00004000
#define CEC_INT_TX_DONE_MASK				BIT(0)
#define CEC_INT_TX_NACK_MASK				BIT(1)
#define CEC_INT_TX_ARBLOST_MASK				BIT(2)
#define CEC_INT_TX_LINE_ERR_MASK			BIT(3)
#define CEC_INT_TX_NRETRANSMIT_FAIL_MASK	BIT(4)
#define CEC_INT_TX_FRAME_DISCARDED_MASK		BIT(5)
#define CEC_INT_TX_BUSY_MASK				BIT(8)
#define CEC_INT_RX_BUSY_MASK				BIT(9)
#define CEC_INT_TX_DRIVE_ERR_MASK			BIT(10)
#define CEC_INT_RX_EOM_MASK				    BIT(11)
#define CEC_INT_RX_NOTIFY_ERR_MASK			BIT(12)
#define CEC_INT_ALL_MASK				    0x00001F3F

//CEC Interrupt Mask Register
#define CEC_INT_MASK					0x00004004

//CEC Interrupt Clear Register
#define CEC_INT_CLEAR					0x00004008

//CEC Interrupt Force Register
#define CEC_INT_FORCE					0x0000400C

#endif /* _DWQP_MC_H_ */
