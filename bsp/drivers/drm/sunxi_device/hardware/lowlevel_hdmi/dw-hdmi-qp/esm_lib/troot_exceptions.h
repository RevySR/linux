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

#ifndef _TROOT_EXCEPTIONS_H_
#define _TROOT_EXCEPTIONS_H_

/** \if FW_DOC
 * \file
 * \ingroup trootErrorsExceptions
 * \endif
 */

/** \if FW_DOC
 * \defgroup trootExceptions Troot Exceptions / Notifications
 * \ingroup trootErrorsExceptions
 * \brief List of all Troot Exceptions and Notifications. They are organized in several groups.
 * \details
 * \endif
 * @{
 */

/** \brief Common structure to store exception related information.*/
typedef struct _troot_exception_ {
	/** Exception flag.*/
	uint32_t exflag;
	/** Exception value.*/
	int32_t val;
	/** Code line number where the exception is thrown.*/
	uint32_t lineno;
} troot_exception;

/** Macro used to throw an Exception.*/
#define TROOT_EXCEPTION_SET(__e__, __exflag__, __val__) \
do { \
	(__e__)->exflag = (__exflag__);                     \
	(__e__)->val = (__val__);                           \
	(__e__)->lineno = (__LINE__); \
} while (0);


/** \brief Structure to track exceptions.*/
typedef struct _troot_exception_tracking_ {
	/** Identification number.*/
	uint32_t id;
	/** Counter.*/
	uint16_t cnt;
} troot_exception_tracking;

/** \brief Common structure to store application exception related information.*/
typedef struct _troot_exception_handle_ {
	/** Memory.*/
	uint8_t *mem;
	/** Error status register.*/
	uint32_t err_stat;
	/** Out-of-Band Status register.*/
	uint32_t oob_stat;
	/** General Purpose Output associated to the exception event.*/
	uint32_t gpo;
	/** Exception tracker.*/
	troot_exception_tracking trk;
} troot_exception_handle;

/** \if FW_DOC
 * \defgroup trootExcActionTypes Exception Action Types
 * \ingroup trootExceptions
 * \brief Macros to define the action type of a thrown exception.
 * \details
 * \endif
 * @{
 */
/** Abort exception.*/
#define TROOT_EXCEPTION_ABORT 0x00
/** Notification exception.*/
#define TROOT_EXCEPTION_NOTIFY 0x01
/** Macro that should be used for all exception WARNINGS.*/
#define TROOT_EXCEPTION_WARNING 0x01
/** Exception notification on Host Port Interface.*/
#define TROOT_EXCEPTION_NOTIFY_HPI 0x03
/** @} */

/** Base address for application system exceptions.*/
#define TROOT_SYSEXCEPT_APP_START 0 // 0x00000000
/** Mask to be used on system exceptions.*/
#define TROOT_SYSEXCEPT_MASK 0x7fffffff

/**
 * \defgroup ExFlagDefines Exception Codes
 * \brief These definitions identify what types of exceptions can be issued by the TROOT.
 * \details These values appear in the #troot_exception::exflag member.
 * \if FW_DOC
 * \ingroup trootExceptions
 * \endif
 * \if HOSTLIB_DOC
 * \ingroup HostLib
 * \endif
 * @{
 *
 */

/** Base offset for system application exceptions.*/
#define TROOT_SYSEXCEPT_START 0 // 0x00000000

/** Bad parameter.*/
#define TROOT_SYSEXCEPT_BAD_PARAMETER 0 // 0x00000000
/** Low priority buffer failed.*/
#define TROOT_SYSEXCEPT_LP_BUFFER_FAILED 1 // 0x00000001
/** System reset failed.*/
#define TROOT_SYSEXCEPT_RESET_FAILED 2 // 0x00000002
/** Mailbox response failed.*/
#define TROOT_SYSEXCEPT_MB_RESP_FAILED 3 // 0x00000003
/** System Reseed failed.*/
#define TROOT_SYSEXCEPT_RESEED_FAILED 4 // 0x00000004
/** Application not initialized.*/
#define TROOT_SYSEXCEPT_APPID_NOT_INIT 5 // 0x00000005
/** Bad IRQ value.*/
#define TROOT_SYSEXCEPT_BAD_IRQ_VALUE 6 // 0x00000006
/** IRQ command buffer setup failed.*/
#define TROOT_SYSEXCEPT_IRQ_CMD_BUF_SETUP_FAILED 7 // 0x00000007
/** IRQ command buffer error.*/
#define TROOT_SYSEXCEPT_IRQ_CMD_BUF_ERROR 8 // 0x00000008
/** IRQ Command handler queue full.*/
#define TROOT_SYSEXCEPT_IRQ_HP2AE_MB_FULL 9 // 0x00000009
/** IRQ setup failed.*/
#define TROOT_SYSEXCEPT_IRQ_SETUP_FAILED 10 // 0x0000000A
/** IRQ error.*/
#define TROOT_SYSEXCEPT_IRQ_ERROR 11 // 0x0000000B
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_HPI_CMD_FAILED 12 // 0x0000000C
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_LOGGING_FAILED 13 // 0x0000000D
/** Invalid request.*/
#define TROOT_SYSEXCEPT_INVALID_REQ_FAILED 14 // 0x0000000E
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_WD_EXPIRED 15 // 0x0000000F
/** Null value error.*/
#define TROOT_SYSEXCEPT_NULL_VALUE 16 // 0x00000010
/** Cryptographic command failed.*/
#define TROOT_SYSEXCEPT_CRYPTO_FAILED_CMD 17 // 0x00000011
/** No memory error.*/
#define TROOT_SYSEXCEPT_NO_MEMORY 18 // 0x00000012
/** Error on exit.*/
#define TROOT_SYSEXCEPT_ON_EXIT 19 // 0x00000013
/** DMA is busy.*/
#define TROOT_SYSEXCEPT_DMA_BUSY 20 // 0x00000014
/** Out of range error.*/
#define TROOT_SYSEXCEPT_OUT_OF_RANGE 21 // 0x00000015
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_INVALID_COUNT 22 // 0x00000016
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_BOOT_FAILED 23 // 0x00000017
/** Read command buffer error.*/
#define TROOT_SYSEXCEPT_READ_CMD_BUFFER_FAILED 24 // 0x00000018
/** Watchdog initialization failed.*/
#define TROOT_SYSEXCEPT_WD_INIT_FAILED 25 // 0x00000019
/** Bad configuration.*/
#define TROOT_SYSEXCEPT_BAD_CONFIG 26 // 0x0000001A
/** Bad ID.*/
#define TROOT_SYSEXCEPT_BAD_ID 27 // 0x0000001B
/** Pseudo-Random Number Generation failed.*/
#define TROOT_SYSEXCEPT_PRNG_FAILED 28 // 0x0000001C
/** Bad state.*/
#define TROOT_SYSEXCEPT_BAD_STATE 29 // 0x0000001D
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_DMA_REQUEST_FAILED 31 // 0x0000001F
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_DMA_RELEASED_FAILED 32 // 0x00000020
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_DMA_RDWR_REQ_FAILED 33 // 0x00000021
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_DMA_RDWR_RESP_FAILED 33 // 0x00000021
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_DMA_CANCEL_FAILED 34 // 0x00000022
/** Bad Finite-State-Machine state.*/
#define TROOT_SYSEXCEPT_BAD_FSM 35 // 0x00000023
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_BAD_SIZE 36 // 0x00000024
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_BAD_APP_OBJECT 37 // 0x00000025
/** Bad token.*/
#define TROOT_SYSEXCEPT_BAD_TOKEN 38 // 0x00000026
/** General Purpose Input/Output mapping failed.*/
#define TROOT_SYSEXCEPT_GPIO_MAPPING_FAILED 39 // 0x00000027
/** General Purpose Input Mapping failed.*/
#define TROOT_SYSEXCEPT_GPI_MAPPING_FAILED 40 // 0x00000028
/** General Purpose Output Mapping failed.*/
#define TROOT_SYSEXCEPT_GPO_MAPPING_FAILED 41 // 0x00000029
/** Host Port Interface Interrupt mapping failed.*/
#define TROOT_SYSEXCEPT_HPIINT_MAPPING_FAILED 42 // 0x0000002A
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_GPIO_HPI_MAPPING_FAILED 43 // 0x0000002B
/** Failed to release DMA.*/
#define TROOT_SYSEXCEPT_FAILED_TO_RELEASE_DMA 44 // 0x0000002C
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_APP_FAILED 45 // 0x0000002D
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_HPI_INVALID_CMD 46 // 0x0000002E
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_IRQ_SKPCPI_ERROR 47 // 0x0000002F
/** Reseed Operation failed.*/
#define TROOT_SYSEXCEPT_RESEED_OPERATION 48 // 0x00000030
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_INVALID_PARAM 49 // 0x00000031
/** Mailbox ownership failure.*/
#define TROOT_SYSEXCEPT_MB_OWNERSHIP_FAILED 50 // 0x00000032
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_BAD_APPID_MSG 51 // 0x00000033
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_NO_WRITE_BASE_CONFIG_MSG 52 // 0x00000034
/** DMA cancelled response.*/
#define TROOT_SYSEXCEPT_DMA_CANCELLED_RESP 53 // 0x00000035
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_NUM_APPS_RESET 54 // 0x00000036
/** Communication error*/
#define TROOT_SYSEXCEPT_COMM_ERROR 55 // 0x00000037
/** Communication read failed.*/
#define TROOT_SYSEXCEPT_COMM_READ_FAILED 56 // 0x00000038
/** Communication write failed.*/
#define TROOT_SYSEXCEPT_COMM_WRITE_FAILED 57 // 0x00000039
/** Not supported.*/
#define TROOT_SYSEXCEPT_NOT_SUPPORTED 58 // 0x0000003A
/** Invalid configuration size.*/
#define TROOT_SYSEXCEPT_INVALID_CONFIG_SIZE 59 // 0x0000003B
/** System initialization failed.*/
#define TROOT_SYSEXCEPT_INIT_FAILED 60 // 0x0000003C
/** Timer initialization failed.*/
#define TROOT_SYSEXCEPT_TIMER_INIT_FAILED 61 // 0x0000003D
/** Initialization of application information failed.*/
#define TROOT_SYSEXCEPT_APPINFO_INIT_FAILED 62 // 0x0000003E
/** @deprecated Not used anymore.*/
#define TROOT_SYSEXCEPT_MAIN_ABORT 63 // 0x0000003F
/** System assigning key information failed.*/
#define TROOT_SYSEXCEPT_ASSIGN_FAILED 64 // 0x00000040
/** System timed out.*/
#define TROOT_SYSEXCEPT_TIMEDOUT_FAILED 65 // 0x00000041
/** Failed to flush ADC.*/
#define TROOT_SYSEXCEPT_FAILED_TO_ADC_FLUSH 66 // 0x00000042
/** If this is an evaluation version of the firmware, it keeps track of the timer
 * events and abort when evaluation period is reached.\n
 * Related with #TROOT_EVALUATION_PERIOD.*/
#define TROOT_SYSEXCEPT_EVAL_PERIOD_EXCEEDED 67 // 0x00000043
/** Notification that the power update has been completed.*/
#define TROOT_SYSEXCEPT_PWR_UPDATE_COMPLETE_NOTIFY 68 // 0x00000044
/** TCM corruption notification.*/
#define TROOT_SYSEXCEPT_TCM_CORRUPTED 69 // 0x00000045
/** TCM corruption notification Info 0.*/
#define TROOT_SYSEXCEPT_TCM_CORRUPTED_INFO0 70 // 0x00000046
/** TCM corruption notification Info 1.*/
#define TROOT_SYSEXCEPT_TCM_CORRUPTED_INFO1 71 // 0x00000047
/** TCM allocation failed notification.*/
#define TROOT_SYSEXCEPT_TCM_MALLOC_FAILED 72 // 0x00000048
/** @} */

/** \if FW_DOC
 * \defgroup trootExcReseedNotifications Reseed Notification Types
 * \ingroup trootExceptions
 * \brief Macros to define the notifications types of reseed operations.
 * \details
 * \endif
 * @{
 */
/** Reseed operation has succeeded.*/
#define TROOT_RESEED_OPERATION_SUCCESS 0 // 0x00000000
/** @deprecated Not used anymore.*/
#define TROOT_RESEED_OPERATION_IN_PROGRESS -1 // 0xFFFFFFFF
/** Reseed operation timed out.*/
#define TROOT_RESEED_OPERATION_TIMEDOUT -2 // 0xFFFFFFFE
/** @deprecated Not used anymore.*/
#define TROOT_RESEED_OPERATION_ERROR -3 // 0xFFFFFFFD
/** Reseed operation detected repeated NONCE.*/
#define TROOT_RESEED_OPERATION_REPEATED_NONCE -4 // 0xFFFFFFFC
/** @} */

/** \if FW_DOC
 * \defgroup trootPwrUpdateOp Power Update Notifications Types
 * \ingroup trootExceptions
 * \brief Macros to define the notifications types of power update operations.
 * \details
 * \endif
 * @{
 */
/** Power update operation succeeded.*/
#define TROOT_PWR_UPDATE_OPERATION_SUCCESS 0 // 0x00000000
/** Power update operation failed.*/
#define TROOT_PWR_UPDATE_OPERATION_FAILURE -1 // 0xFFFFFFFF
/** Power update operation timed out.*/
#define TROOT_PWR_UPDATE_OPERATION_TIMEDOUT -2 // 0xFFFFFFFE
/** @} */
/** @} */

#endif /* _TROOT_EXCEPTIONS_H_ */
