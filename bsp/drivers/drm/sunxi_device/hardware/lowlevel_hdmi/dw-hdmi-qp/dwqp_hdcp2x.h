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

#ifndef _DWQP_HDCP2X_H_
#define _DWQP_HDCP2X_H_

int dwqp_esm_check_state(void);

/**
 * dwqp_esm_close - close the ESM (Encrypted Security Module)
 *
 * This function initializes and opens the Encrypted Security Module
 * required for HDCP 2.x operations.
 *
 * Return: 0 on success, negative error code on failure.
 */
int dwqp_esm_close(void);

/**
 * dwqp_esm_open - Open the ESM (Encrypted Security Module)
 *
 * This function initializes and opens the Encrypted Security Module
 * required for HDCP 2.x operations.
 *
 * Return: 0 on success, negative error code on failure.
 */
int dwqp_esm_open(void);

/**
 * dwqp_hdcp2x_firmware_update - Update HDCP 2.x firmware
 * @data: Pointer to the firmware data buffer
 * @size: Size of the firmware data buffer
 *
 * This function updates the HDCP 2.x firmware with the provided data.
 *
 * Return: 0 on success, negative error code on failure.
 */
int dwqp_hdcp2x_firmware_update(const u8 *data, size_t size);

/**
 * dwqp_hdcp2x_firmware_state - Get HDCP 2.x firmware state
 *
 * This function retrieves the current state of the HDCP 2.x firmware.
 *
 * Return: Current firmware state value on success, negative error code on failure.
 */
int dwqp_hdcp2x_firmware_state(void);

/**
 * dwqp_hdcp2x_exit - Exit HDCP 2.x module
 *
 * This function cleans up and exits the HDCP 2.x module, releasing
 * any allocated resources.
 *
 * Return: 0 on success, negative error code on failure.
 */
int dwqp_hdcp2x_exit(void);

/**
 * dwqp_hdcp2x_init - Initialize HDCP 2.x module
 *
 * This function initializes the HDCP 2.x module, preparing it for
 * content protection operations.
 *
 * Return: 0 on success, negative error code on failure.
 */
int dwqp_hdcp2x_init(void);

#endif /* _DWQP_HDCP2X_H_ */
