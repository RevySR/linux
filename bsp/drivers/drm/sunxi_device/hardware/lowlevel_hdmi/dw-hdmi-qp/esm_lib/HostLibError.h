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

#ifndef _HOSTLIB_ERROR_H_
#define _HOSTLIB_ERROR_H_
/**
 * \file
 * \ingroup HostLib
 * \brief Host Library Core Error Code Definitions
 */

/**
 * \defgroup APIErrors Error Codes
 * \ingroup HostLib
 * The HostLib Error Code Definitions are the error codes returned by the Host Library.
 * @{
 */

/** Starting define for the Application Error codes */
#define HL_APP_ERROR_START                       -128

/** Error code indicating to continue operation*/
#define HL_CONTINUE                         (4)

/** Returned from HLC_ProcessNotification to indicate completion of the process */
#define HL_TRUE                             (1)
#define HL_FALSE                            (0)
#define HL_DONE                             (HL_TRUE)
#define HL_NOTDONE                          (HL_FALSE)
/** Returned upon success for each function */
#define HL_SUCCESS                           0
/** Returned as a general failure notification for each function */
#define HL_FAILED                            (-1)
/** Returned if a bad or invalid input parameter was passed to a function call */
#define HL_INVALID_PARAMETERS                (-2)
/** This is returned if an expected mailbox response is not received and the status register is
 * 0 (no errors) */
#define HL_MB_FAILED                         (-3)
/** The command of the request and the response do not match */
#define HL_REQ_RESP_MISMATCH                 (-4)
/** HPI command timeout */
#define HL_COMMAND_TIMEOUT                   (-5)
/** Failure loading the tRoot image */
#define HL_FAILED_TO_LOAD_CODE               (-6)
/** Failed to set the code address of the tRoot image */
#define HL_FAILED_TO_SET_CODE_ADDR           (-7)
/** Failed to set data address of the tRoot image */
#define HL_FAILED_TO_SET_DATA_ADDR           (-8)
/** Failed to set the firmware valid bit on ESM.
* @note This often happens due an issue with the keys. @see the User Guide */
#define HL_FAILED_TO_SET_VLD_BIT             (-9)
/** Failed to read the configuration data.  A subset of the DRIVER_DATA_READ failure specific to the
 * config data */
#define HL_FAILED_TO_RD_CONFIG_DATA          (-10)
/** Failed to parse the configuration data - invalid or unexpected data */
#define HL_FAILED_TO_PARSE_CONFIG_DATA       (-11)
/** Failed to enable IRQ */
#define HL_ENABLE_IRQ_FAILED                 (-12)
/** Failed to disable IRQ */
#define HL_DISABLE_IRQ_FAILED                (-13)
/** Input buffer is too small */
#define HL_BUFFER_TOO_SMALL                  (-14)
/** Invalid command was issued */
#define HL_INVALID_COMMAND                   (-15)
/** The Host Library instance passed into the function is uninitialized */
#define HL_NO_INSTANCE                       (-16)
/** HLD driver data write failed */
#define HL_DRIVER_DATA_WRITE_FAILED          (-17)
/** HLD driver data read failed */
#define HL_DRIVER_DATA_READ_FAILED           (-18)
/** HLD driver data set failed */
#define HL_DRIVER_DATA_SET_FAILED            (-19)
/** HLD driver HPI write failed */
#define HL_DRIVER_HPI_WRITE_FAILED           (-20)
/** HLD driver HPI read failed */
#define HL_DRIVER_HPI_READ_FAILED            (-21)
/** Hostlib does not support the tRoot fw version loaded*/
#define HL_INVALID_ESM_FIRMWARE_VERSION      (-22)
/** Boot Response not received */
#define HL_FAILED_TO_DETECT_BOOT             (-23)
/** Over the limit on the number of applications */
#define HL_INVALID_NUMBER_OF_CFG_ENTRIES     (-24)
/** Failed to read the system information segment of the configuration data */
#define HL_FAILED_TO_RD_SYSINFO_CFG_DATA     (-25)
/** Failed to detect the STATUS UPDATE interrupt type */
#define HL_FAILED_TO_DETECT_INT_STATUS_BIT   (-26)
/** Failed to detect the USER NOTIFY interrupt type */
#define HL_FAILED_TO_DETECT_INT_USER_BIT     (-27)
/** Incorrect application ID was passed into a function */
#define HL_BAD_AUID                          (-28)
/** A command request is already in progress */
#define HL_COMMAND_REQ_IN_PROGRESS           (-29)
/** Error code when the validate response call fails */
#define  HL_VALIDATE_RESPONSE_FAILED         (-30)
/** Error code when the get configuration fails during HLC_Initialize() call */
#define  HL_GET_CONFIGURATION_FAILED         (-31)
/** Error code when setting external base address during HLC_Initialize() call */
#define  HL_SET_EXT_BASE_ADDRESS_FAILED      (-32)
/** Error code indicating that the exception field is incorrect */
#define  HL_EXCEPTION_TYPE_FAILED            (-33)
/** Error code indicating that the configuration version is incorrect */
#define  HL_CFG_VERSION_FAILED               (-34)
/** Error code indicating a bad cookie read from external memory */
#define  HL_BAD_COOKIE                       (-35)
/** Failed to read exception table */
#define  HL_FAILED_TO_RD_EXCEPTION_TABLE     (-36)
/** Failed to read the gpio table */
#define  HL_FAILED_TO_RD_GPIO_TABLE          (-37)
/** Error code indicating a bad PARSE for the exception table */
#define  HL_FAILED_TO_PARSE_EXCEPTION_TABLE  (-38)
/** Error code indicating a bad PARSE for the gpio table */
#define  HL_FAILED_TO_PARSE_GPIO_TABLE       (-39)
/** Error code indicating a read status register failure*/
#define  HL_FAILED_RD_STATUS_REGISTER        (-40)
/** Error code indicating an invalid exception */
#define  HL_FAILED_INVALID_EXCEPTION         (-41)
/** Error code indicating an invalid exception value returned */
#define  HL_FAILED_INVALID_EXCEPTION_VAL     (-42)
/** Error code indicating the exception field is unknown */
#define  HL_EXCEPTION_TYPE_UNKNOWN           (-43)
/** Error code indicating the block function failed */
#define  HL_FAILED_BLOCK_FUNC                (-44)
/** Error code indicating the extern mem input data is invalid */
#define  HL_INVALID_MEM_DATA                 (-45)
/** Error code indicating that the BASE configuration is not correctly set */
#define  HL_INVALID_BASE_CONFIGURATION       (-46)
/** Error code indicating that the BASE configuration start offset is not correct */
#define  HL_INVALID_BASE_CONFIG_START_OFFSET (-47)
/** Error code indicating something not found*/
#define  HL_ERROR_NOT_FOUND                  (-48)
/** Error code indicating that the external memory for this region is not configured properly */
#define  HL_INVALID_EXTERN_MEMORY_REGION     (-49)
/** Error code indicating that the memory test performed to the Tightly Coupled Memory
 * (TCM) has failed. */
#define  HL_TCMTEST_FAILED                   (-50)
/** Error code indicating that the maximum ESM access latency measured is greater than the
 * expected maximum value. */
#define  HL_MAXIMUM_ACCESS_LATENCY_EXCEEDED  (-51)
/** Error code indicating that FW architecture is determined as Ensilica, but Silicon/ FPGA IP is ARC. */
#define  HL_FW_MISMATCH_ARCH_A   (-52)
/** Error code indicating that FW architecture is determined as ARC, but Silicon/ FPGA IP is Ensilica. */
#define  HL_FW_MISMATCH_ARCH_E   (-53)
/**
 * @}
 */

/**
 * @{
 * \cond NOT_DEFINED_IN_DOXYGEN
 * Internal Errors.  Do not need to document this operation.
 */

/** HLC_ProcessNotification call succedded */
#define       HL_NOTIFY_OK                            (0)
/** HLC_ProcessNotification call failed to read interrupt status register */
#define       HL_NOTIFY_ERR_READ_INTERRUPT_STATUS     (1)
/** HLC_ProcessNotification call received unexpected system (non-user) interrupt */
#define       HL_NOTIFY_ERR_UNEXPECTED_INTERRUPT      (2)
/** HLC_ProcessNotification call failed to write to the mailbox own register */
#define       HL_NOTIFY_ERR_SETTING_MB_OWNERSHIP      (3)
/** HLC_ProcessNotification call failed to read the mailbox response parameter 0 (status) */
#define       HL_NOTIFY_ERR_READING_MB_P0             (4)
/** HLC_ProcessNotification call failed to read mailbox response parameter 1 (other data) */
#define       HL_NOTIFY_ERR_READING_MB_P1             (5)
/** HLC_ProcessNotification call mailbox response status contains an error */
#define       HL_NOTIFY_ERR_MB_STATUS_DETECTED        (6)
/** HLC_ProcessNotification call failed to clear user interrupt bit */
#define       HL_NOTIFY_ERR_CLEAR_USR_INTERRUPT       (7)
/** HLC_ProcessNotification call failed to clear common user interrupt bit */
#define       HL_NOTIFY_ERR_CLEAR_BASE_INTERRUPT      (9)
/** HLC_ProcessNotification call failed to clear system interrupt bit */
#define       HL_NOTIFY_ERR_CLEAR_SYSTEM_INTERRUPT    (10)
// End of HostLibErrors group

/**
 * \endcond
 * @}
 */

#endif
