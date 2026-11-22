/* SPDX-License-Identifier: GPL-2.0-or-later
 *
 * Allwinner SoCs hdmi2.1 driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#ifndef _HOST_LIB_HDCP_H_
#define _HOST_LIB_HDCP_H_

#include "troot_exceptions.h"
#include "tr_hdcp_errors.h"
#include "tr_hdcp_exceptions.h"
#include "tr_hdcpmgr_sysinfo_shared.h"

/**
 * \defgroup HL_HDCP_Errors HDCP Errors
 * \ingroup HL_Driver
 * \brief Definitions for all HDCP related exceptions
 * @{
 *
 */
/* error codes */
/// Function completed sucessfully
#define HL_HDCP_SUCCESS                                 TROOT_SUCCESS
/// Connected device does not support HDCP 2.2 or higher
#define HL_HDCP_ERROR_HDCP_NOT_CAPABLE                  TROOT_HDCP_NOT_CAPABLE_ERROR
/// Received a NACK from the connected device
#define HL_HDCP_ERROR_RECV_NACK                         TROOT_HDCP_RECV_NACK
/// Communication driver failed/timed out
#define HL_HDCP_COMM_ERROR_TIMEOUT                      TROOT_COMM_ERROR_TIMEOUT
/// An error was reported in the communication interface
#define HL_HDCP_COMM_ERROR                              TROOT_HDCP_COMM_ERROR
/// Invalid message ID associated with the authentication message
#define HL_HDCP_AKE_MSG_FAILED                          TROOT_HDCP_AKE_MSG_FAILED
/// General authentication failure
#define HL_HDCP_AKE_ERROR                               TROOT_HDCP_AKE_ERROR
/// Failure during AKE INIT phase of authentication
#define HL_HDCP_ERROR_AKE_SEND_AKEINIT_FAILED           TROOT_HDCP_AKE_SEND_AKEINIT_FAILED
/// Failure during AKE INIT phase of authentication
#define HL_HDCP_ERROR_AKE_SEND_CERT_FAILED              TROOT_HDCP_AKE_SEND_CERT_FAILED
/// Failure during No Stored km phase of authentication
#define HL_HDCP_ERROR_AKE_GET_KM_FAILED                 TROOT_HDCP_AKE_GET_KM_FAILED
/// Failure to receive H'
#define HL_HDCP_ERROR_AKE_RECV_SEND_H_PRIME_FAILED      TROOT_HDCP_AKE_RECV_SEND_H_PRIME_FAILED
/// Failure to receive pairing information
#define HL_HDCP_ERROR_AKE_RECV_SEND_PAIRING_INFO_FAILED TROOT_HDCP_AKE_RECV_SEND_PAIRING_INFO_FAILED
/// Failure during LC_Init phase of authentication
#define HL_HDCP_ERROR_AKE_LC_INIT_FAILED                TROOT_HDCP_AKE_LC_INIT_FAILED
/// Failed to receive L'
#define HL_HDCP_ERROR_AKE_LC_RECV_L_PRIME_FAILED        TROOT_HDCP_AKE_LC_RECV_L_PRIME_FAILED
/// Failure during Send_Eks phase of authentication
#define HL_HDCP_ERROR_AKE_SEND_EKS_FAILED               TROOT_HDCP_AKE_SEND_EKS_FAILED
/// Failure sending receiver ID list
#define HL_HDCP_ERROR_AKE_SEND_RECEIVER_ID_LIST_FAILED  TROOT_HDCP_AKE_SEND_RECEIVER_ID_LIST_FAILED
/// Failure to send content stream message
#define HL_HDCP_ERROR_AKE_SEND_CSM_INFO_FAILED          TROOT_HDCP_AKE_SEND_CSM_INFO_FAILED
/// Failure to receive content stream message
#define HL_HDCP_ERROR_AKE_RECV_CSM_INFO_FAILED          TROOT_HDCP_AKE_RECV_CSM_INFO_FAILED
/// Failure occurred during the final phase of authentication
#define HL_HDCP_ERROR_HDCP_AKE_DONE_FAILED              TROOT_HDCP_AKE_DONE_FAILED
/**
 * @}
 */

/**
 * \addtogroup HDCPAPIDEFs
 * @{
 *
 */

/**
 * \defgroup HDCP_EXCEPTIONS HDCP Exceptions
 * \brief Definitions for all HDCP related exceptions
 * \details
 *
 * These definitions describe the different exceptions which will be reported by the firmware.\n
 * There are two different types of exceptions:\n
 * - Notification exceptions
 *      - Indicate that an unusual event has occured and the firmware can continue to operate.
 * - Abort exceptions
 *      - Is fatal and the firmware halts as it cannot continue to run. It requires a toggling of the reset input and a reload of the firmware.
 *
 * \addtogroup HDCP_EXCEPTIONS
 * @{
 *
 */

/* exceptions */

/// The port's Connected GPIO input is de-asserted
#define HL_HDCP_EXCEPT_DISCONNECTED          TROOT_HDCP_SYSEXCEPT_HPD_LOW
/// The controller has determined the received data is not valid
#define HL_HDCP_EXCEPT_LINK_INTEGRITY_FAILED TROOT_HDCP_SYSEXCEPT_LINK_INTEGRITY_FAILED
/// The authentication process has completed
#define HL_HDCP_EXCEPT_AKE_COMPLETE_NOTIFY   TROOT_HDCP_SYSEXCEPT_HDCP_AKE_COMPLETE_NOTIFY
/// The transmitter was unable to communicate with the receiver for its periodic link integrity check
#define HL_HDCP_EXCEPT_LI_MSG_FAILED         TROOT_HDCP_SYSEXCEPT_LI_MSG_FAILED

/* exception type */

/// Critical error exception, the firmware halts
#define HL_HDCP_EXCEPT_TYPE_ABORT           TROOT_EXCEPTION_ABORT
/// Exception notification, firmware continues operation
#define HL_HDCP_EXCEPT_TYPE_NOTIFY          TROOT_EXCEPTION_NOTIFY

/**
 * @}
 */

/**
 * @}
 */

/**
 *
 * \addtogroup HL_Driver
 * @{
 *
 */

/* AUID definitions for the firmware ports */
/// Transmitter port 1
#define HL_TX_PORT_0      0
/// Transmitter port 2
#define HL_TX_PORT_1      1
/// Transmitter port 3
#define HL_TX_PORT_2      2
/// Transmitter port 4
#define HL_TX_PORT_3      3
/// Transmitter port 5
#define HL_TX_PORT_4      4
/// Transmitter port 6
#define HL_TX_PORT_5      5
/// Receiver port 1
#define HL_RX_PORT_0      0
/// Receiver port 2
#define HL_RX_PORT_1      1
/// Receiver port 3
#define HL_RX_PORT_2      2
/// Receiver port 4
#define HL_RX_PORT_3      3
/// Receiver port 5
#define HL_RX_PORT_4      4
/// Receiver port 6
#define HL_RX_PORT_5      5

/// Internal manager
#define HL_MGR_AUID       TROOT_MGR_AUID

/**
 * @}
 */

/**
 * \addtogroup HDCPAPIDEFs
 * @{
 *
 */
/**
 * \defgroup HDCP_STATE HDCP State Definitions
 * \brief Definitions to describe the different states in which the firmware can be in.
 * \details
 *
 * \addtogroup HDCP_STATE
 * @{
 *
 */
/// Firmware in reset state
#define HL_HDCP_STATE_RESET                     TROOT_HDCP_HL_RESET
/// Firmware has determined remote is not HDCP 2.2+ capable
#define HL_HDCP_STATE_NOT_CAPABLE               TROOT_HDCP_HL_NOT_CAPABLE
/// Authentication process has stopped
#define HL_HDCP_STATE_AUTHENTICATION_STOPPED    TROOT_HDCP_HL_AUTHENTICATION_STOPPED
/// Remote is HDCP 2.2+ capable but authentication not started
#define HL_HDCP_STATE_CAPABLE_NOT_AUTHENTICATED TROOT_HDCP_HL_CAPABLE_NOT_AUTHENTICATED
/// Authentication successful
#define HL_HDCP_STATE_AUTHENTICATION_SUCCESS    TROOT_HDCP_HL_AUTHENTICATION_SUCCESS
/// Authentication did not complete properly
#define HL_HDCP_STATE_AUTHENTICATION_FAILED     TROOT_HDCP_HL_AUTHENTICATION_FAILED
/// A problem with the link was detected
#define HL_HDCP_STATE_LINK_INTEGRITY_FAILED     TROOT_HDCP_HL_LINK_INTEGRITY_FAILED
/// The Connected GPIO input is not asserted
#define HL_HDCP_STATE_DISCONNECTED              TROOT_HDCP_HL_HPD_LOW
/// Firmware is waiting for a testing CP_IRQ
#define HL_HDCP_STATE_TESTING_CP_IRQ            TROOT_HDCP_HL_TESTING_CP_IRQ
/// Firmware error, invalid state
#define HL_HDCP_STATE_INVALID_STATE             TROOT_HDCP_HL_INVALID_STATE
/**
 * @}
 */
/**
 * @}
 */

/**
 * @}
 */

typedef struct _hl_hdcpmgr_instance_ {
	troot_hdcpmgr_cfg_sysinfo cfg;
} hl_hdcpmgr_instance;

ELP_STATUS hostlib_HDCPMGR_load_config(hl_instance_t *hlInst, hl_hdcpmgr_instance *hlMgr);

#endif
