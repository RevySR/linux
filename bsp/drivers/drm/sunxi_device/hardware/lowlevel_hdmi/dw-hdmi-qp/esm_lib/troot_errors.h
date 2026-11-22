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

#ifndef _TROOT_ERRORS_H_
#define _TROOT_ERRORS_H_

/** \if FW_DOC
 * \file
 * \ingroup trootErrorsExceptions
 * \endif
 */

/** \if FW_DOC
 * \defgroup trootErrorsExceptions Troot Errors and Exceptions
 * \ingroup HDCPAppCommon
 * \brief List of all Troot Errors and Exceptions. They are organized in several groups.
 * \details
 * \endif
 * @{
 */

/** \if FW_DOC
 * \defgroup trootErrors Troot Errors
 * \ingroup trootErrorsExceptions
 * \brief List of all Troot Errors. They are organized in several groups.
 * \details
 * \endif
 * @{
 */

/** Base offset for generic errors */
#define TROOT_ERROR_GENERIC_BASE  -1 //0xFFFFFFFF
/** Base offset for command actions */
#define TROOT_ERROR_CMD_BASE      -32 //0xFFFFFFE0
/** Base offset for cryptographic actions */
#define TROOT_ERROR_CRYPTO_BASE   -48 //0xFFFFFFD0
/** Base offset for messaging actions */
#define TROOT_ERROR_MSG_BASE      -64 //0xFFFFFFC0
/** Base offset for processing actions */
#define TROOT_ERROR_PROC_BASE     -80 //0xFFFFFFB0
/** Base offset for configuration image actions */
#define TROOT_ERROR_CFG_BASE      -112 //0xFFFFFF90
/** Base offset for system actions */
#define TROOT_ERROR_SYSTEM_BASE   -144 //0xFFFFFF70
/** Base offset for communication channel actions */
#define TROOT_ERROR_COMM          -176 //0xFFFFFF50
/** Base offset for bsp platform actions */
#define TROOT_BSP_PLATFORM_ERRORS -256 //0xFFFFFF00
/** Base offset for applications actions */
#define TROOT_ERR_APP_START       -512 //0xFFFFFE00

/** Macro to define a generic action success. */
#define TROOT_SUCCESS                     0 //0x00000000
/** Generic action failure.*/
#define TROOT_FAILED                      -1 //0xFFFFFFFF

/** \if FW_DOC
 * \defgroup trootErrorsGeneric Generic Errors
 * \ingroup trootErrors
 * \brief List of all Troot Generic Errors.
 * \details
 * \endif
 * @{
 */
/** Bad input parameter.*/
#define TROOT_ERR_BAD_PARAMETER           -2 //0xFFFFFFFE
/** No memory error.*/
#define TROOT_ERR_NO_MEMORY               -3 //0xFFFFFFFD
/** Invalid state of the Finite-State-Machine.*/
#define TROOT_ERR_INVALID_FSM_STATE       -4 //0xFFFFFFFC
/** Invalid size.*/
#define TROOT_ERR_INVALID_SIZE            -5 //0xFFFFFFFB
/** Invalid command.*/
#define TROOT_ERR_INVALID_CMD             -6 //0xFFFFFFFA
/** Something is not initialized.*/
#define TROOT_ERR_NOT_INIT                -7 //0xFFFFFFF9
/** The Application ID is out of range.*/
#define TROOT_ERR_APPID_OUT_OF_RANGE      -8 //0xFFFFFFF8
/** Invalid number of parameters.*/
#define TROOT_ERR_INVALID_NUM_PARAMS      -9 //0xFFFFFFF7
/** Bad configuration.*/
#define TROOT_ERR_BAD_CONFIG              -10 //0xFFFFFFF6
/** Mailbox action failed.*/
#define TROOT_ERR_MB_FAILED               -11 //0xFFFFFFF5
/** Bad application ID.*/
#define TROOT_ERR_BAD_APPID               -12 //0xFFFFFFF4
/** Some GPIO action has failed.*/
#define TROOT_ERR_GPIO_FAILED             -13 //0xFFFFFFF3
/** The HPI initialization has failed.*/
#define TROOT_ERR_HPIINT_FAILED           -14 //0xFFFFFFF2
/** Something has timed out.*/
#define TROOT_ERR_TIMED_OUT               -15 //0xFFFFFFF1
/** Invalid application state.*/
#define TROOT_ERR_INVALID_APP_STATE       -16 //0xFFFFFFF0
/** Error generating pseudo-random number.*/
#define TROOT_ERR_PRNG_FAILED             -17 //0xFFFFFFEF
/** @deprecated Not used anymore.*/
#define TROOT_ERR_SYSTEM_TIMER_FAILED     -18 //0xFFFFFFEE
/** @deprecated Not used anymore.*/
#define TROOT_ERR_HEALTH_TIMER_FAILED     -19 //0xFFFFFFED
/** @deprecated Not used anymore.*/
#define TROOT_ERR_IO_SETUP_FAILED         -20 //0xFFFFFFEC
/** Not found error.*/
#define TROOT_ERR_NOT_FOUND               -21 //0xFFFFFFEB
/** Error at external base address in configuration.*/
#define TROOT_ERR_EXT_BASE_ADDR_IN_CONFIG -22 //0xFFFFFFEA
/** Something is not supported. */
#define TROOT_ERR_NOT_SUPPORTED           -23 //0xFFFFFFE9
/** Already set.*/
#define TROOT_ERR_ALREADY_SET             -24 //0xFFFFFFE8

/** @}
 * \if FW_DOC
 * \defgroup trootErrorsCommands Command Errors
 * \ingroup trootErrors
 * \brief List of all Troot Command Errors.
 * \details
 * \endif
 * @{
 */
/** Command overflow error.*/
#define TROOT_ERR_CMD_OVERFLOW            -32 //0xFFFFFFE0
/** Command underflow error.*/
#define TROOT_ERR_CMD_UNDERFLOW           -33 //0xFFFFFFDF
/** Command empty error.*/
#define TROOT_ERR_CMD_EMPTY               -34 //0xFFFFFFDE
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CMD_READ_FAILED         -35 //0xFFFFFFDD
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CMD_WRITE_FAILED        -36 //0xFFFFFFDC
/** Bad command.*/
#define TROOT_ERR_CMD_BAD_CMD             -37 //0xFFFFFFDB

/** @}
 * \if FW_DOC
 * \defgroup trootErrorsCrypto Cryptographic Errors
 * \ingroup trootErrors
 * \brief List of all Troot Cryptographic Errors.
 * \details
 * \endif
 * @{
 */
/** Initialization of the cryptographic engine failed.*/
#define TROOT_ERR_CRYPTO_INIT_FAILED      -48 //0xFFFFFFD0
/** Cryptographic process failed.*/
#define TROOT_ERR_CRYPTO_PROC_FAILED      -49 //0xFFFFFFCF
/** Cryptographic ending process failed.*/
#define TROOT_ERR_CRYPTO_END_FAILED       -50 //0xFFFFFFCE
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CRYPTO_KGK_INIT_FAILED  -51 //0xFFFFFFCD
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CRYPTO_KGK_PROC_FAILED  -52 //0xFFFFFFCC
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CRYPTO_KGK_END_FAILED   -53 //0xFFFFFFCB
/** @deprecated Not used anymore.*/
#define TROOT_ERR_OBFUSCATION_INVALID     -54 //0xFFFFFFCA
/** Failed due a cryptographic signature.*/
#define TROOT_ERR_CRYPTO_SIG_FAILED       -55 //0xFFFFFFC9

/** @}
 * \if FW_DOC
 * \defgroup trootErrorsMsg Message Errors
 * \ingroup trootErrors
 * \brief List of all Troot Message Errors.
 * \details
 * \endif
 * @{
 */
/** @deprecated Not used anymore.*/
#define TROOT_ERR_WRITE_MESSAGE_FAILED    -64 //0xFFFFFFC0
/** @deprecated Not used anymore. */
#define TROOT_ERR_WRITE_MESSAGE2_FAILED   -65 //0xFFFFFFBF

/** @}
 * \if FW_DOC
 * \defgroup trootErrorsProc Processing Errors
 * \ingroup trootErrors
 * \brief List of all Troot Processing Errors.
 * \details
 * \endif
 * @{
 */
/** @deprecated Not used anymore.*/
#define TROOT_ERR_MAIN_INIT_FAILED        -80 //0xFFFFFFB0
/** Main ending failed. TROOT will be killed when returning this error.*/
#define TROOT_ERR_MAIN_END_FAILED         -81 //0xFFFFFFAF
/** @deprecated Not used anymore. */
#define TROOT_ERR_SYSTEM_HEALTH_FAILED    -82 //0xFFFFFFAE

/**
 * @}
 * \if FW_DOC
 * \defgroup trootErrorsConfig Configuration Image Errors
 * \ingroup trootErrors
 * \brief List of all Troot Configuration Image Errors.
 * \details
 * \endif
 * @{
 */
/** Configuration with bad cookie.*/
#define TROOT_ERR_CONFIG_BAD_COOKIE                   -112 //0xFFFFFF90
/** Configuration version not supported.*/
#define TROOT_ERR_CONFIG_VERSION_NOT_SUPPORTED        -113 //0xFFFFFF8F
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_SYSTEM_VERSION_NOT_SUPPORTED -114 //0xFFFFFF8E
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_APP_ID_NOT_SUPPORTED         -115 //0xFFFFFF8D
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_WD_ENUM_NOT_SUPPORTED        -116 //0xFFFFFF8C
/** Logging mode not supported.*/
#define TROOT_ERR_CONFIG_LOGGING_MODE_NOT_SUPPORTED   -117 //0xFFFFFF8B
/** Logging level not supported.*/
#define TROOT_ERR_CONFIG_LOGGING_LEVEL_NOT_SUPPORTED  -118 //0xFFFFFF8A
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_MB_SIZE_NOT_SUPPORTED        -119 //0xFFFFFF89
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_LOGGING_SIZE_NOT_SUPPORTED   -120 //0xFFFFFF88
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_SRM_SIZE_NOT_SUPPORTED       -121 //0xFFFFFF87
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_PAIRING_SIZE_NOT_SUPPORTED   -122 //0xFFFFFF86
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_EXCEPT_SIZE_NOT_SUPPORTED    -123 //0xFFFFFF85
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_TOPO_SIZE_NOT_SUPPORTED      -124 //0xFFFFFF84
/** Initialization of cryptographic engine failed.*/
#define TROOT_ERR_CONFIG_CRYPTO_INIT_ERROR            -125 //0xFFFFFF83
/** Cryptographic process failed.*/
#define TROOT_ERR_CONFIG_CRYPTO_FAILED                -126 //0xFFFFFF82
/** Verification failed, comparing signature.*/
#define TROOT_ERR_CONFIG_VERIFY_FAILED                -127 //0xFFFFFF81
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_ABORT_FAILED                 -128 //0xFFFFFF80
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_MEM_SIZE_NOT_SUPPORTED       -129 //0xFFFFFF7F
/** Firmware system version not supported.*/
#define TROOT_ERR_CONFIG_FW_SYS_VERSION_NOT_SUPPORTED -130 //0xFFFFFF7E
/** @deprecated Not used anymore.*/
#define TROOT_ERR_CONFIG_FW_APP_VERSION_NOT_SUPPORTED -131 //0xFFFFFF7D
/** Invalid size*/
#define TROOT_ERR_CONFIG_INVALID_SIZE                 -132 //0xFFFFFF7C
/** Bad cookie - issue 2.*/
#define TROOT_ERR_CONFIG_BAD_COOKIE2                  -133 //0xFFFFFF7B

/** @}
 * \if FW_DOC
 * \defgroup trootErrorsSystem System Errors
 * \ingroup trootErrors
 * \brief List of all Troot System Errors.
 * \details
 * \endif
 * @{
 */
/** @deprecated Not used anymore.*/
#define TROOT_ERR_SYSTEM_HP2AE_IRQ_SETUP_FAILED      -144 //0xFFFFFF70
/** @deprecated Not used anymore.*/
#define TROOT_ERR_SYSTEM_RESET_FAILED                -145 //0xFFFFFF6F
/** @deprecated Not used anymore.*/
#define TROOT_ERR_SYSTEM_RESEED_FAILED               -146 //0xFFFFFF6E
/** @deprecated Not used anymore.*/
#define TROOT_ERR_SYSTEM_CPI_SKP_IRQ_SETUP_FAILED    -147 //0xFFFFFF6D
/** @deprecated Not used anymore.*/
#define TROOT_ERR_SYSTEM_REQ_TIMER_IRQ_SETUP_FAILED  -148 //0xFFFFFF6C
/** @deprecated Not used anymore.*/
#define TROOT_ERR_SYSTEM_REQ_WD_IRQ_SETUP_FAILED     -149 //0xFFFFFF6B
/** @deprecated Not used anymore.*/
#define TROOT_ERR_SYSTEM_REQ_HEALTH_IRQ_SETUP_FAILED -150 //0xFFFFFF6A
/** System request reseed busy error.*/
#define TROOT_ERR_SYSTEM_REQ_RESEED_BUSY             -151 //0xFFFFFF69
/** @deprecated Not used anymore.*/
#define TROOT_ERR_SYSTEM_REQ_NOT_SUPPORTED           -152 //0xFFFFFF68
/** System is suspended. */
#define TROOT_ERR_SYSTEM_SUSPENDED                   -153 //0xFFFFFF67
/** There is an active power update operation.*/
#define TROOT_ERR_SYSTEM_PWR_UPDATE_BUSY             -154 //0xFFFFFF66
/** Error Power Update state equal to next state.
 * Existing power state is our next commanded state*/
#define TROOT_ERR_SYSTEM_PWR_UPDATE_DUPL             -155 //0xFFFFFF65

/** @}
 * \if FW_DOC
 * \defgroup trootErrorsComm Communication Channel Errors
 * \ingroup trootErrors
 * \brief List of all Troot Communication Channel Errors.
 * \details
 * \endif
 * @{
 */
/** Communication channel action succeeded.*/
#define TROOT_COMM_SUCCESS                 0 //0x00000000
/** Generic error for a communication channel action.*/
#define TROOT_COMM_ERROR                   -177 //0xFFFFFF4F
/** Communication channel not initialized.*/
#define TROOT_COMM_ERROR_NOT_INITIALIZED   -178 //0xFFFFFF4E
/** Address is out of range.*/
#define TROOT_COMM_ERROR_ADDR_OUT_OF_RANGE -179 //0xFFFFFF4D
/** A timeout occurred during a communication channel action.*/
#define TROOT_COMM_ERROR_TIMEOUT           -180 //0xFFFFFF4C
/** Invalid device type. For more information, see \ref commTypes.*/
#define TROOT_COMM_ERROR_INVALID_TYPE      -181 //0xFFFFFF4B
/** Means that a NAK or ARB_LOSS error occurred. They mean the following:\n
 * - NAK: the slave has not acknowledged (NAKed) a write data byte or the slave
 * address. When this happens the hardware terminates the current transaction and issues
 * a STOP condition.
 * - ARB_LOSS: the master has lost arbitration on the bus in a
 * multi-master environment. This will happen during the slave address phase of the
 * transaction so any fifo content should remain intact and the transaction can be re-started.*/
#define TROOT_COMM_ERROR_NAK_ARB                -182 //0xFFFFFF4A
/** Invalid offset address.*/
#define TROOT_COMM_ERROR_INVALID_OFFSET         -183 //0xFFFFFF49
/** Missed a message.*/
#define TROOT_COMM_ERROR_MISSED_MSG             -184 //0xFFFFFF48
/** Invalid size.*/
#define TROOT_COMM_ERROR_INVALID_SIZE           -185 //0xFFFFFF47
/** Latent message.*/
#define TROOT_COMM_ERROR_LATENT_MSG             -186 //0xFFFFFF46
/** Re-Authentication Request error.*/
#define TROOT_COMM_ERROR_REAUTH_REQ             -187 //0xFFFFFF45
/** Bad RxStatus value.*/
#define TROOT_COMM_ERROR_BAD_RXSTAT             -188 //0xFFFFFF44
/** Bus timeout on the communication channel.*/
#define TROOT_COMM_ERROR_BUS_TIMEOUT            -189 //0xFFFFFF43
/** No arbitration error.*/
#define TROOT_COMM_ERROR_NO_ARB                 -190 //0xFFFFFF42
/** The communication channel is busy.*/
#define TROOT_COMM_ERROR_BUSY                   -191 //0xFFFFFF41
/** The communication channel is IDLE.*/
#define TROOT_COMM_ERROR_IDLE                   -192 //0xFFFFFF40
/** Incomplete error.*/
#define TROOT_COMM_ERROR_INCOMPLETE             -193 //0xFFFFFF3F
/** Missed CSM error*/
#define TROOT_COMM_ERROR_MISSED_CSM             -194 //0xFFFFFF3E
/** Buffer is too small.*/
#define TROOT_COMM_ERROR_BUF_TOO_SMALL          -195 //0xFFFFFF3D
/** There is no CSM error. */
#define TROOT_COMM_ERROR_NO_CSM                 -196 //0xFFFFFF3C
/** IRQ handling was ignored.*/
#define TROOT_COMM_ERROR_IRQ_IGNORE             -197 //0xFFFFFF3B
/** Shale map overrun: entry is equal or greater than #ELP_SHALE_MAP_MAX_ENTRIES*/
#define TROOT_COMM_ERROR_MAP_OVERRUN            -198 //0xFFFFFF3A
/** Shale map type not handled. See \ref AUXrxshalemap.*/
#define TROOT_COMM_ERROR_MAP_TYPE_NOT_HANDLED   -199 //0xFFFFFF39

/**
 * @}
 * \if FW_DOC
 * \defgroup trootErrorsBSP BSP Platform Errors
 * \ingroup trootErrors
 * \brief List of all Troot BSP Platform Errors.
 * \details
 * \endif
 * @{
 */
/** @deprecated Not used anymore.*/
#define TROOT_ERR_BSP_SYSTEM_INIT_FAILED   -256 //0xFFFFFF00
/**
 * @}
 * @}
 * @}
 */
#endif
