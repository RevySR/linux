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

#ifndef _DWQP_HDCP_H_
#define _DWQP_HDCP_H_

/**
 * dwqp_hdcp1x_disable - Disable HDCP 1.x protection
 *
 * This function disables HDCP 1.x encryption and protection mechanisms.
 *
 * Return: 0 on success, negative error code on failure.
 */
int dwqp_hdcp1x_disable(void);

/**
 * dwqp_hdcp2x_disable - Disable HDCP 2.x protection
 *
 * This function disables HDCP 2.x encryption and protection mechanisms.
 *
 * Return: 0 on success, negative error code on failure.
 */
int dwqp_hdcp2x_disable(void);

/**
 * dwqp_hdcp1x_enable - Enable HDCP 1.x protection
 *
 * This function enables HDCP 1.x encryption and protection mechanisms.
 *
 * Return: 0 on success, negative error code on failure.
 */
int dwqp_hdcp1x_enable(void);

/**
 * dwqp_hdcp2x_enable - Enable HDCP 2.x protection
 *
 * This function enables HDCP 2.x encryption and protection mechanisms.
 *
 * Return: 0 on success, negative error code on failure.
 */
int dwqp_hdcp2x_enable(void);

/**
 * dwqp_hdcp_check_state - Check current HDCP state
 *
 * This function checks the current state of HDCP protection, including
 * authentication status and connection integrity.
 *
 * Return: Current HDCP state value on success, negative error code on failure.
 */
int dwqp_hdcp_check_state(void);

int dwqp_hdcp_config_init(void);
/**
 * dwqp_hdcp_init - Initialize HDCP module
 *
 * This function initializes the HDCP module, preparing it for enabling
 * content protection features.
 *
 * Return: 0 on success, negative error code on failure.
 */
int dwqp_hdcp_init(void);

/**
 * dwqp_hdcp_dump - Dump HDCP status information
 * @buf: Buffer to store the dump information
 *
 * This function dumps HDCP module status information into the provided buffer.
 *
 * Return: Number of bytes written to the buffer on success, negative error code on failure.
 */
ssize_t dwqp_hdcp_dump(char *buf);

//HDCP2 Logic Configuration Register
#define HDCP2_CONFIG					0x000008E0
#define HDCP2_CONFIG_BYPASS_MASK			    BIT(0)
#define HDCP2_CONFIG_AVMUTE_OVR_EN_MASK			BIT(1)
#define HDCP2_CONFIG_AVMUTE_OVR_VALUE_MASK		BIT(2)
#define HDCP2_CONFIG_OPMODE_OVR_EN_MASK			BIT(3)
#define HDCP2_CONFIG_OPMODE_OVR_VALUE_MASK		BIT(4)

//HDCP2 Logic ESM GPIO Input Configuration Register
#define HDCP2_GPIOIN					0x000008E4
#define HDCP2_GPIOIN_GLOBAL_GPIO_IN_MASK		GENMASK(3, 0)
#define HDCP2_GPIOIN_P0_GPIO_IN_MASK			GENMASK(7, 4)
#define HDCP2_GPIOIN_P0_GPIO_IN_HPD_MASK		BIT(4)

//HDCP2 Logic ESM GPIO Output Configuration Register
#define HDCP2_GPIOOUT					0x000008E8
#define HDCP2_GPIOOUT_GLOBAL_GPIO_OUT_MASK		GENMASK(3, 0)
#define HDCP2_GPIOOUT_P0_GPIO_OUT_MASK			GENMASK(19, 4)

//HDCP14 Configuration 0 Register
#define HDCP14_CONFIG0					0x00000900
#define HDCP14_CONFIG0_HPD_MASK				        BIT(0)
#define HDCP14_CONFIG0_BYPASS_MASK			        BIT(1)
#define HDCP14_CONFIG0_ENCRYPTION_ENABLE_MASK		BIT(2)
#define HDCP14_CONFIG0_I2C_FAST_MODE_MASK		    BIT(3)
#define HDCP14_CONFIG0_I2C_SHORT_READ_DISABLE_MASK	BIT(4)
#define HDCP14_CONFIG0_I2C_NACK_THRESHOLD_MASK		GENMASK(8, 5)
#define HDCP14_CONFIG0_FEATURES11_ENABLE_MASK		BIT(9)
#define HDCP14_CONFIG0_KEY_DESCRYPTION_EN_MASK		BIT(10)
#define HDCP14_CONFIG0_AN_CYPHER_INPUT_MASK		    BIT(11)
#define HDCP14_CONFIG0_AN_BYPASS_MASK			    BIT(12)
#define HDCP14_CONFIG0_OESS_ESSS_OVR_EN_MASK		BIT(13)
#define HDCP14_CONFIG0_OESS_ESSS_OVR_VALUE_MASK		BIT(14)
#define HDCP14_CONFIG0_OESS_CTL3_PULSE_SIZE_MASK	GENMASK(17, 15)
#define HDCP14_CONFIG0_RI_READ_MODE_MASK		    BIT(18)
#define HDCP14_CONFIG0_PREWOO_OVR_EN_MASK		    BIT(22)
#define HDCP14_CONFIG0_PREWOO_OVR_VALUE_MASK		GENMASK(30, 23)
#define BIT_HDCP14_ENC_RXVALID                      BIT(31)

//HDCP14 Control 0 Register
#define HDCP14_CONTROL0					0x00000904
#define HDCP14_CONTROL0_RESTART_MASK			    BIT(0)
#define HDCP14_CONTROL0_KSV_LIST_REVOCATED_MASK		BIT(1)
#define HDCP14_CONTROL0_DISABLE_SHA1_MASK		    BIT(2)
#define HDCP14_CONTROL0_SHA1_MSG_CORRECT_MASK		BIT(3)
#define HDCP14_CONTROL0_SHA1_MSG_FAIL_MASK		    BIT(4)

//HDCP14 Configuration 1 Register
#define HDCP14_CONFIG1					0x00000908
#define HDCP14_CONFIG1_HDCP14_R0_TIMER_VALUE_MASK	    GENMASK(4, 1)
#define HDCP14_CONFIG1_HDCP14_RI_TIMER_VALUE_MASK	    GENMASK(15, 8)
#define HDCP14_CONFIG1_HDCP14_READY_TIMER_VALUE_MASK	GENMASK(27, 19)

//HDCP14 Configuration 2 Register
#define HDCP14_CONFIG2					0x0000090C
#define HDCP14_CONFIG2_HDCP14_I2C_TIMER_OVR_EN_MASK	    BIT(0)
#define HDCP14_CONFIG2_HDCP14_I2C_TIMER_OVR_VALUE_MASK	GENMASK(14, 1)
#define HDCP14_CONFIG2_HDCP14_POLL_MODE_MASK		    BIT(17)
#define HDCP14_CONFIG2_HDCP14_POLL_TIMER_VALUE_MASK	    GENMASK(26, 18)
#define HDCP14_CONFIG2_HDCP14_PJ_TIMER_VALUE_MASK	    GENMASK(31, 27)

//HDCP14 Key Decrypt Seed Register
#define HDCP14_KEY_SEED					0x00000914
#define HDCP14_KEY_SEED_MASK				GENMASK(15, 0)

//HDCP14 Key High Configuration Register
#define HDCP14_KEY_H					0x00000918
#define HDCP14_KEY_H_MASK				    GENMASK(23, 0)

//HDCP14 Key Low Configuration Register
#define HDCP14_KEY_L					0x0000091C

//HDCP14 Key Status Register
#define HDCP14_KEY_STATUS				0x00000920
#define HDCP14_KEY_STATUS_KEY_INDEX_MASK		0x0000003F
#define HDCP14_KEY_STATUS_KEY_WRITE_OK_MASK		BIT(8)

//HDCP14 An High Configuration Register
#define HDCP14_AN_H					    0x0000092C

//HDCP14 An Low Configuration Register
#define HDCP14_AN_L					    0x00000930

#define HDCP14_AN_VALUE_ALL_MASK        GENMASK(31, 0)

//HDCP14 Status 0 Register
#define HDCP14_STATUS0					0x00000934
#define HDCP14_STATUS0_OESS_ESSS_MASK			        BIT(0)
#define HDCP14_STATUS0_SHA1_MSG_ST_MASK			        BIT(1)
#define HDCP14_STATUS0_AUTH_ST_MASK			            BIT(2)
#define HDCP14_STATUS0_RCV_HDMI_MODE_MASK		        BIT(3)
#define HDCP14_STATUS0_RPT_MAX_CASCADE_EXCEEDED_MASK	BIT(4)
#define HDCP14_STATUS0_RPT_DEPTH_MASK			        GENMASK(7, 5)
#define HDCP14_STATUS0_RPT_MAX_DEVS_EXCEEDED_MASK	    BIT(8)
#define HDCP14_STATUS0_RPT_DEVICE_COUNT_MASK		    GENMASK(15, 9)
#define HDCP14_STATUS0_BKSV_REVOC_FAIL_ST_MASK		    BIT(16)
#define BIT_HDCP14_VALIDRX_INDEX                        BIT(17)
#define HDCP14_STATUS0_I2C_NACK_CNT_MASK		        GENMASK(23, 20)

//HDCP14 Status 1 Register
#define HDCP14_STATUS1					0x00000938
#define HDCP14_STATUS1_RCV_FAST_REAUTH_MASK		BIT(0)
#define HDCP14_STATUS1_RCV_FEATURES11_MASK		BIT(1)
#define HDCP14_STATUS1_RCV_FAST_MODE_MASK		BIT(4)
#define HDCP14_STATUS1_RCV_KSV_FIFO_READY_MASK	BIT(5)
#define HDCP14_STATUS1_RCV_REPEATER_MASK		BIT(6)
#define HDCP14_STATUS1_ALL_MASK                 (0x73)

#endif /* _DWQP_HDCP_H_ */
