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

#ifndef _HOSTLIB_TYPES_H_
#define _HOSTLIB_TYPES_H_

#include "elliptic_std_def.h"
#include "elliptic_system_types.h"
#include "troot_base_shared.h" // Internal functionality only. Not documented

/**
 * \file
 * \ingroup HostLib
 * \brief Host Library Core Types and Structures.
 */

/**
 * \addtogroup HostLib
 * @{
 */

/** Type definition for bool.*/
typedef uint8_t ELP_BOOL;
/** Base firmware AUID for system commands. */
#define HL_BASE_SYSTEM_AUID TROOT_APP_SYSTEM_APPUID

/**
 * @}
 */

/**
 * \addtogroup HostLibKill
 *
 * @{
 *
 */
#define HL_KILL_SESSION 1 ///< Terminates both host library and firmware.
#define HL_END_SESSION 0  ///< Terminates only the host library session.
/**
 * @}
 */

/**
 * \addtogroup HL_INTERRUPT
 *
 * @{
 */
/// Enables all interrupts defined in the HPI interrupt configuration file.
#define HL_IRQ_ENABLE_ALL 0
/// Disables any interrupts defined in the HPI interrupt configuratin file.
#define HL_IRQ_DISABLE_ALL 1
#define HL_IRQ_ENABLE_MASK 2  ///< Allows the ability to mask the enable all command
#define HL_IRQ_DISABLE_MASK 3 ///< Allows the ability to mask the disable all command
/**
 * @}
 */

/**
 * \addtogroup HL_Response
 *
 * @{
 */

/// #HLC_ValidateResponse errType - Default starting state.
#define HL_ERROR_TYPE_NOT_SET 0
/// #HLC_ValidateResponse errType - MailBox responded with a FAIL value (read "errFW").
#define HL_ERROR_TYPE_MB_RESPONSE 1
/// #HLC_ValidateResponse errType - MailBox never responded but was expected.
#define HL_ERROR_TYPE_MB_NO_RESPONSE 2
/// #HLC_ValidateResponse errType - Response not received from the firmware.
#define HL_ERROR_TYPE_MBCMD_PROC_FAILED 3
/// #HLC_ValidateResponse errType - Unexpected response from the firmware.
#define HL_ERROR_TYPE_MBCMD_EVENT_MISMATCH 4
/// #HLC_ValidateResponse errType - Response received from unexpected AUID.
#define HL_ERROR_TYPE_MBCMD_AUID_MISMATCH 5
/// #HLC_ValidateResponse errType - Unable to read data from the hardware registers.
#define HL_ERROR_TYPE_UNKNOWN 6

/// Return the register value from firmware.
#define HL_GET_EXREGV(___ex___) ((___ex___)->reg_value)
/// Return the exception flag  (function output)
#define HL_GET_EXFLAG(___ex___) ((___ex___)->flag)
/// Return the exception application ID
#define HL_GET_EXAUID(___ex___) ((___ex___)->uid)
/// Return the exception type - Notify (system runs) or abort (system halts)
#define HL_GET_EXTYPE(___ex___) ((___ex___)->type)
/// Return the exception status register contents to evaluate
#define HL_GET_EXDATA(___ex___) ((___ex___)->value)

/// Set the register data.  Used to initialize values.
#define HL_SET_EXREGV(___ex___, __val__) ((___ex___)->reg_value = (__val__))
/// Set the exception data.  Used to initialize values.
#define HL_SET_EXFLAG(___ex___, __val__) ((___ex___)->flag = (__val__))
/// Set the auid.  Used to initialize values.
#define HL_SET_EXAUID(___ex___, __val__) ((___ex___)->uid = (__val__))
/// Set the type data.  Used to initialize values.
#define HL_SET_EXTYPE(___ex___, __val__) ((___ex___)->type = (__val__))
/// Set the firmware data.  Used to initialize values.
#define HL_SET_EXDATA(___ex___, __val__) ((___ex___)->value = (__val__))

/**
 * \brief Structure to store firmware data.
 * The hl_ex_status_t is used to store the data retrieved from the firmware.
 */
typedef struct _hl_ex_status_t {
	uint32_t reg_value; ///< Hardware register value for control information for the command.
	/** Exception flag, the error code output by the function call, eg #HL_INVALID_PARAMETERS.
	 * See the function output descriptions. */
	uint8_t flag;
	uint8_t uid;   ///< Application ID (AUID).  @see \ref SampleApps for more information.
	uint8_t type;  /**< Exception types:
					* - #TROOT_EXCEPTION_NOTIFY = 0x01 - Firmware notification.
					* - #TROOT_EXCEPTION_ABORT  = 0x00 - Firmware terminated.
					*/
	int32_t value; ///< Hardware register value for the firmware data.
} hl_ex_status_t;

/**
 * @}
 */

/**
 * \addtogroup HL_BLOCK
 * @{
 */

/**
 * \brief Structure for polling information.
 * \details
 * The hl_polling_info_t structure contains the polling information.
 * This information is used for timeout of command functions during Host Library operations.
 */
typedef struct _hl_polling_info_t {
	uint32_t sleep_interval; ///< Time to sleep between checks
	uint32_t timeout;		 ///< Timeout for command to complete
} hl_polling_info_t;

/**
 * @}
 */

/* Include required here because of the requirements of the host_lib_internal.h requires the above
 * definitions. */
#include "host_lib_internal.h" // Internal functionality only. Not documented

/**
 * \addtogroup HL_BLOCK
 * @{
 */

#define HL_BLOCK_PFUNC block_func ///< Pointer reference to a polling function.

/**
 * The Block function blocks the functions until the firmware command is received.
 *
 * \param [in]       hlInst  Pointer to the host library session instance
 * \param [in]       timeout The amount of time to wait before reporting a failure.
 *
 * \return
 * <pre>   #HL_SUCCESS          Message received from the firmware.
 *    #HL_COMMAND_TIMEOUT  Process timeout.  Message was not received from the firmware.
 * </pre>
 */
#define HL_BLOCK_PFUNC_DECL ELP_STATUS (*HL_BLOCK_PFUNC)(hl_instance_t *hlInst, uint16_t const timeout)

#define HL_BLOCK_MON_PFUNC block_monitor_func ///< Pointer reference to the monitor block function.

/**
 * The Block Monitor function blocks the functions until the application message is received.
 *
 * \param [in]       hlInst  Pointer to the host library session instance
 * \param [in]       auid    Application AUID
 * \param [in]       timeout The amount of time to wait before reporting a failure.
 *
 * \return
 * <pre>   #HL_SUCCESS          Message received from the firmware.
 *    #HL_COMMAND_TIMEOUT  Process timeout.  Message was not received from the firmware.
 * </pre>
 */
#define HL_BLOCK_MON_PFUNC_DECL ELP_STATUS (*HL_BLOCK_MON_PFUNC)(hl_instance_t *hlInst, \
																 hl_auid auid,           \
																 uint16_t const timeout)
/**
 * \brief Structure for blocking operation.
 * \details
 * The hl_blocking_data_t structure contains the blocking operation references for operation.
 */
typedef struct _hl_blocking_data_t { // structure to set up the blocking data
	HL_BLOCK_PFUNC_DECL;	 ///< Block function - See #HL_BLOCK_PFUNC_DECL
	HL_BLOCK_MON_PFUNC_DECL; ///< Block monitoring function - see #HL_BLOCK_MON_PFUNC_DECL
	uint8_t errType;		 /**< Type of error when command does not compete successfully.
							  * See #HLC_ValidateResponse. */
	int32_t errFW;			 ///< The error returned from the firmware
	hl_ex_status_t exStatus; ///< Status result from command execution. See #HLC_ValidateResponse.
} hl_blocking_data_t;

#define HL_NONBLOCK 0 ///< Define to disable blocking operation.

/**
 * @}
 */

//
// Macro APIs
//
/**
 * \addtogroup HostLib
 *
 * @{
 *
 */
/// Get the pointer to the polling instance
#define HL_GET_POLL_INSTANCE(___hl___) ((___hl___)->nd.poll)
/// Get the polling timeout
#define HL_GET_TIMEOUT(___hl___) ((___hl___)->nd.poll->timeout)
/// Get the sleep interval when polling
#define HL_GET_SLEEP(___hl___) ((___hl___)->nd.poll->sleep_interval)
/// Must set the sleep interval used when polling is required
#define HL_SET_SLEEP(___poll___, ___sl___) ((___poll___)->sleep_interval = (___sl___))
/// Set timeout when polling function is used
#define HL_SET_TIMEOUT(___poll___, ___to___) ((___poll___)->timeout = (___to___))
/**
 * @}
 */

/**
 * \addtogroup HL_LOG
 * @{
 */
#define HL_LOG_OFF 0x00		   ///< Macro to disable logs - used in #HLC_LogControl. on / off logs bits 3-0
#define HL_LOG_ON 0x01		   ///< Macro to enable logs - used in #HLC_LogControl.
#define HL_LOG_ON_NORMAL 0x11  ///< Logging level  bits 7-4
#define HL_LOG_ON_VERBOSE 0x21 ///< Logging level  bits 7-4
#define HL_LOG_ON_DEBUG 0x31   ///< Logging level  bits 7-4

/**
 * @}
 */

/**
 * \addtogroup HostLib
 * @{
 */
#define HL_READ_DATA 0	///< Define to Read Data from memory
#define HL_WRITE_DATA 1 ///< Define to Write Data to memory
/**
 * @}
 */

#endif
