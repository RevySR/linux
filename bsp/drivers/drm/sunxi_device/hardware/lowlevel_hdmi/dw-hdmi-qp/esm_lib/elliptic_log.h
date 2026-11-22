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

#ifndef _SYNOPSYS_LOG_H_
#define _SYNOPSYS_LOG_H_

#include "elliptic_common.h"

/* ERROR printing */
#define LOG_NONE 0x00000000			/* Macro define enum for no logs. */
#define LOG_CRITICAL_ERR 0x00000001 /* Macro define enum for critical logs. */
#define LOG_WARNING_ERR 0x00000002	/* Macro define enum for warning logs. */
#define LOG_INFO 0x00000004			/* Macro define enum for information logs with sensitive information. */
#define LOG_TIME 0x00000008			/* Macro define enum for time logs. */
#define LOG_DUMP 0x00000010			/* Macro define enum for dump log data. */
#define LOG_EXTERNAL 0x00000020		/* Macro define enum for external logs. */
#define LOG_INFO2 0x00000040		/* Macro define enum for information logs. */
#define LOG_ALL (log_info2 |       \
				 log_external |    \
				 LOG_DUMP |        \
				 LOG_TIME |        \
				 LOG_INFO |        \
				 LOG_WARNING_ERR | \
				 LOG_CRITICAL_ERR) /**< Macro define to enable all logs. */

#define LOG_CRITICAL_ERR_STR "CRIT" /* Macro define print string for critical logs. */
#define LOG_WARNING_ERR_STR "WARN"	/* Macro define print string for warning logs. */
#define LOG_INFO_STR "INFO"			/* Macro define print string for information logs with sensitive information. */
#define LOG_TIME_STR "TIME"			/* Macro define print string for time logs. */
#define LOG_INFO2_STR "INF2"		/* Macro define print string for information logs. */
#define LOG_ERROR_STR "ERRO"		/* Macro define print string for error or undefined logs. */

#define LOG_INFO_LOW_STR "INFL"
#define LOG_INFO_MID_STR "INFM"
#define LOG_INFO_HIGH_STR "INFH"

#define LOG_EDINIT 0x00000080
#define LOG_EDM6 0x00000100
#define LOG_EDAES 0x00000200
#define LOG_EDHASH 0x00000400
#define LOG_EDPRNG 0x00000800
#define LOG_EDCTX 0x00001000
#define LOG_EDUTIL 0x00002000
#define LOG_EDAKE 0x00004000
#define LOG_EDCE 0x00008000
#define LOG_EDSRM 0x00010000
#define LOG_EDIP 0x00020000
#define LOG_EDDUMP 0x00040000
#define LOG_EDKEYS 0x00080000
#define LOG_EDALLM 0x000FFFFF

/**
 * \file
 * \ingroup SysDef SystemLoggingAPI
 * \brief Defines the Logging APIs
 * \copydoc SystemLoggingAPI
 */

/**
 * \defgroup SystemLoggingAPI Logging APIs
 * \ingroup SysDef
 * \brief The Logging APIs section defines the logging functions.
 * \details All logging functions are accessed through the MACRO's to allow the enabling and
 * disabling of logs at compile time.\n
 * Disabling the logs at compile time removes the logging functionality from the run-time
 * code reducing the run-time code size.\n
 * To disable all logs, the following <I>CFLAGS</I> must be defined in the <I>Makefile.rules.common</I>:
 \code
 CFLAGS += -DELP_NO_LOG=1 -DELP_NO_DEBUG_LOG2=1
 CFLAGS += -DELP_NO_DEBUG_LOG=1
 \endcode
 *
 * To enable logs, remove the <I>ELP_NO_LOG=1</I> from the <I>CFLAGS</I> in the <I>Makefile.rules.common</I>.
 \code
 CFLAGS += -DELP_NO_DEBUG_LOG=1 -DELP_NO_DEBUG_LOG2=1
#CFLAGS += -DELP_NO_DEBUG_LOG=1
\endcode
 *
 * In the majority of the systems, only the <I>ELP_NO_LOG=1</I> is required to be defined.\n
 * The <I>ELP_NO_DEBUG_LOG=1</I> and <I>ELP_NO_DEBUG_LOG2=1</I> are for debugging purposes internally
 * and they should not be necessary unless instructed to enable.
 *
 * It is the responsibility of the application to initialize the logging functionality.\n
 * The following is an example of the log initialization and end functions:
 \code
 void            *mylog=0;       // Declare logging instance.
 ELP_LOG_INIT(&mylog, (LOG_CRITICAL_ERR | LOG_WARNING_ERR | LOG_INFO | LOG_DUMP), "HOSTLIB", NULL);

 <Process Library Commands Here>

 ELP_LOG_END(mylog);
 \endcode

 * \if HOSTLIB_DOC
 * @see \ref SampleApps for examples on how to initialize the logging.
 * \endif
 *
 * @{
 *
 */

/**
 * \details
 * The elp_log_init function must be called to allocate and initialize the LOGGING resources.
 * This function requires porting for your platform logging requirements.
 *
 * \param [in] log         a DOUBLE pointer to a logging instance (in the event you need to
 *                         MALLOC the memory inside this function).
 * \param [in] mask        a MASK parameter (please see the defines).
 * \param [in] name        a string used as an identifier for this log.
 * \param [in] log_param   an opaque parameter instance that is defined in
 *                         elliptic_platform_specific_system.h.
 *
 * \return
 *    - none
 *
 */
void elp_log_init(void **log, uint32_t mask, const uint8_t *name, void *log_param);

/**
 * \details
 * The elp_log_end function must be called to release the LOGGING resources.
 *
 * \param [in] log a pointer to the logging instance.
 *
 * \return
 *    - none.
 *
 */
void elp_log_end(void *log);

/**
 * \details
 * The elp_log_write function passes in information to support n parameters. This function writes
 * an entry to the log.
 * This function should not be called directly.  The Log macros provided should be used to log information.
 * This function requires porting for your platform logging requirements.
 *
 * \param [in] tag         a tag value. - ie exception or entry type
 * \param [in] log         a pointer to the logging instance.
 * \param [in] file        a pointer to the FILE name - code file containing the output being printed
 * \param [in] line        a pointer to the LINE number - line number in code for the output being printed.
 * \param [in] format      a variadic function (defined by the MACRO's)
 *
 * \return
 *    - none
 *
 */
void elp_log_write(uint32_t tag, void *log, uint8_t *file, uint32_t line, const char *format, ...);

/**
 * \details
 * The elp_log_dump function generates a table.
 * This function outputs the logging data in the desired table/format.
 * This function requires porting for your platform logging requirements.
 *
 * \param [in] log         a pointer to the logging instance. A user defined log definition in
 *                         the elliptic_platform_specific_system.h file.
 * \param [in] string      a string name for the table.
 * \param [in] table       a pointer to the byte buffer.
 * \param [in] size        the size of the byte buffer.
 *
 * \return
 *    - none
 *
 */
void elp_log_dump(void *log, uint8_t *string, uint8_t *table, uint32_t size);

/**
 * \details
 * The elp_log_reset function clears the logging information.
 * This function requires porting for your platform logging requirements.
 *
 * \param [in] log         a pointer to the logging instance.
 * \param [in] lock        If set to 1, creates a mutex to block
 *
 * \return
 *    - none
 *
 */
void elp_log_reset(void *log, uint8_t lock);

/**
 * \details
 * The elp_log_update_info function updates the log control parameters.
 * This function requires porting for your platform logging requirements.
 *
 * \param [in] log         a pointer to the logging instance.
 * \param [in] force       control parameter - force is one option
 *
 * \return
 *    - none
 *
 */
int32_t elp_log_update_info(void *log, int force);

/**
 * \details
 * The elp_log_update_uart_freq function updates cpu frequency.
 * This function requires porting for your platform logging requirements.
 *
 * \param [in] log_        a pointer to the logging instance.
 * \param [in] freq        cpu frequency
 *
 * \return
 *    - none
 *
 */
void elp_log_update_uart_freq(void *log_, uint32_t freq);

/** These logging macros may be compiled out*/
#ifndef ELP_NO_LOG

/** There is a macro provided for each number of inputs to 8. These call the logging functions,
 * which you may or may not need/want to change.*/

/** \brief Macro for elp_log_init */
#define ELP_LOG_INIT(__h__, __mask__, __name__, __param__) \
	elp_log_init(__h__, __mask__, (uint8_t *)__name__, __param__);
/** \brief Macro for elp_log_end */
#define ELP_LOG_END(__h__) elp_log_end(__h__);
/** \brief Macro for elp_log_update_info */
#define ELP_LOG_UPDATE_INFO(__h__, force) elp_log_update_info(__h__, force)
/** \brief Macro for elp_log_reset */
#define ELP_LOG_RESET(__h__, __lock__) elp_log_reset(__h__, __lock__)
/** \brief Macro for elp_log_update_uart_freq */
#define ELP_LOG_UPDATE_UART_FREQ(__h__, freq) elp_log_update_uart_freq(__h__, freq)

#ifndef ELP_NO_LOG_FNAMES
/** \brief Macro for elp_log_write for 0 parameters.  */
#define ELP_LOG0(__h__, __stag__, __fmt__) \
	elp_log_write(__stag__, __h__, (uint8_t *)__FILE__, __LINE__, __fmt__);
/** \brief Macro for elp_log_write for 1 parameters. */
#define ELP_LOG1(__h__, __stag__, __fmt__, __a__) \
	elp_log_write(__stag__, __h__, (uint8_t *)__FILE__, __LINE__, __fmt__, __a__);
/** \brief Macro for elp_log_write for 2 parameters. */
#define ELP_LOG2(__h__, __stag__, __fmt__, __a__, __b__) \
	elp_log_write(__stag__, __h__, (uint8_t *)__FILE__, __LINE__, __fmt__, __a__, __b__);
/** \brief Macro for elp_log_write for 3 parameters. */
#define ELP_LOG3(__h__, __stag__, __fmt__, __a__, __b__, __c__) \
	elp_log_write(__stag__, __h__, (uint8_t *)__FILE__, __LINE__, __fmt__, __a__, __b__, __c__);
/** \brief Macro for elp_log_write for 4 parameters. */
#define ELP_LOG4(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__)                          \
	elp_log_write(__stag__, __h__, (uint8_t *)__FILE__, __LINE__, __fmt__, __a__, __b__, __c__, \
				  __d__);
/** \brief Macro for elp_log_write for 5 parameters. */
#define ELP_LOG5(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__)                   \
	elp_log_write(__stag__, __h__, (uint8_t *)__FILE__, __LINE__, __fmt__, __a__, __b__, __c__, \
				  __d__, __e__);
/** \brief Macro for elp_log_write for 6 parameters. */
#define ELP_LOG6(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__)            \
	elp_log_write(__stag__, __h__, (uint8_t *)__FILE__, __LINE__, __fmt__, __a__, __b__, __c__, \
				  __d__, __e__, __f__);
/** \brief Macro for elp_log_write for 7 parameters. */
#define ELP_LOG7(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__)     \
	elp_log_write(__stag__, __h__, (uint8_t *)__FILE__, __LINE__, __fmt__, __a__, __b__, __c__, \
				  __d__, __e__, __f__, __g__);
/** \brief Macro for elp_log_write for 8 parameters. */
#define ELP_LOG8(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__, __i__) \
	elp_log_write(__stag__, __h__, (uint8_t *)__FILE__, __LINE__, __fmt__, __a__, __b__, __c__,    \
				  __d__, __e__, __f__, __g__, __i__);
#else
/** \brief Macro for elp_log_write for 0 parameters.  */
#define ELP_LOG0(__h__, __stag__, __fmt__) \
	elp_log_write(__stag__, __h__, (uint8_t *)0, __LINE__, __fmt__);
/** \brief Macro for elp_log_write for 1 parameters. */
#define ELP_LOG1(__h__, __stag__, __fmt__, __a__) \
	elp_log_write(__stag__, __h__, (uint8_t *)0, __LINE__, __fmt__, __a__);
/** \brief Macro for elp_log_write for 2 parameters. */
#define ELP_LOG2(__h__, __stag__, __fmt__, __a__, __b__) \
	elp_log_write(__stag__, __h__, (uint8_t *)0, __LINE__, __fmt__, __a__, __b__);
/** \brief Macro for elp_log_write for 3 parameters. */
#define ELP_LOG3(__h__, __stag__, __fmt__, __a__, __b__, __c__) \
	elp_log_write(__stag__, __h__, (uint8_t *)0, __LINE__, __fmt__, __a__, __b__, __c__);
/** \brief Macro for elp_log_write for 4 parameters. */
#define ELP_LOG4(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__)                   \
	elp_log_write(__stag__, __h__, (uint8_t *)0, __LINE__, __fmt__, __a__, __b__, __c__, \
				  __d__);
/** \brief Macro for elp_log_write for 5 parameters. */
#define ELP_LOG5(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__)            \
	elp_log_write(__stag__, __h__, (uint8_t *)0, __LINE__, __fmt__, __a__, __b__, __c__, \
				  __d__, __e__);
/** \brief Macro for elp_log_write for 6 parameters. */
#define ELP_LOG6(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__)     \
	elp_log_write(__stag__, __h__, (uint8_t *)0, __LINE__, __fmt__, __a__, __b__, __c__, \
				  __d__, __e__, __f__);
/** \brief Macro for elp_log_write for 7 parameters. */
#define ELP_LOG7(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__) \
	elp_log_write(__stag__, __h__, (uint8_t *)0, __LINE__, __fmt__, __a__, __b__, __c__,    \
				  __d__, __e__, __f__, __g__);
/** \brief Macro for elp_log_write for 8 parameters. */
#define ELP_LOG8(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__, __i__) \
	elp_log_write(__stag__, __h__, (uint8_t *)0, __LINE__, __fmt__, __a__, __b__, __c__,           \
				  __d__, __e__, __f__, __g__, __i__);
#endif
/** \brief Macro for ELP_LOG_DUMP - Only valid for DEBUG Logging parameters. */
#define ELP_LOG_DUMP(__h__, __n__, __t__, __s__)

#else

#define ELP_LOG_INIT(__h__, __mask__, __name__, __param__)
#define ELP_LOG_END(__h__)
#define ELP_LOG_UPDATE_INFO(__h__, force) (-1)
#define ELP_LOG_RESET(__h__, __lock__)
#define ELP_LOG0(__h__, __stag__, __fmt__)
#define ELP_LOG1(__h__, __stag__, __fmt__, __a__)
#define ELP_LOG2(__h__, __stag__, __fmt__, __a__, __b__)
#define ELP_LOG3(__h__, __stag__, __fmt__, __a__, __b__, __c__)
#define ELP_LOG4(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__)
#define ELP_LOG5(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__)
#define ELP_LOG6(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__)
#define ELP_LOG7(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__)
#define ELP_LOG8(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__, __i__)
#define ELP_LOG_DUMP(__h__, __n__, __t__, __s__)

#endif

#ifndef ELP_NO_ERROR_LOG

/** Calls the logging macros but as an 'error' notification */

/** \brief Macro to log errors with 0 parameters. */
#define ELP_ERROR0(__h__, __stag__, __fmt__) ELP_LOG0(__h__, __stag__, __fmt__)
/** \brief Macro to log errors with 1 parameters. */
#define ELP_ERROR1(__h__, __stag__, __fmt__, __a__) ELP_LOG1(__h__, __stag__, __fmt__, __a__)
/** \brief Macro to log errors with 2 parameters. */
#define ELP_ERROR2(__h__, __stag__, __fmt__, __a__, __b__) \
	ELP_LOG2(__h__, __stag__, __fmt__, __a__, __b__)
/** \brief Macro to log errors with 3 parameters. */
#define ELP_ERROR3(__h__, __stag__, __fmt__, __a__, __b__, __c__) \
	ELP_LOG3(__h__, __stag__, __fmt__, __a__, __b__, __c__)
/** \brief Macro to log errors with 4 parameters. */
#define ELP_ERROR4(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__) \
	ELP_LOG4(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__)
/** \brief Macro to log errors with 5 parameters. */
#define ELP_ERROR5(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__) \
	ELP_LOG5(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__)
/** \brief Macro to log errors with 6 parameters. */
#define ELP_ERROR6(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__) \
	ELP_LOG6(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__)
/** \brief Macro to log errors with 7 parameters. */
#define ELP_ERROR7(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__) \
	ELP_LOG7(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__)

#else

#define ELP_ERROR0(__h__, __stag__, __fmt__)
#define ELP_ERROR1(__h__, __stag__, __fmt__, __a__)
#define ELP_ERROR2(__h__, __stag__, __fmt__, __a__, __b__)
#define ELP_ERROR3(__h__, __stag__, __fmt__, __a__, __b__, __c__)
#define ELP_ERROR4(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__)
#define ELP_ERROR5(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__)
#define ELP_ERROR6(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__)
#define ELP_ERROR7(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__)

#endif

// Calls the logging macros but with informational entry;
// Only defined if CFLAGS += -DELP_NO_DEBUG_LOG=0
#ifndef ELP_NO_DEBUG_LOG

/** \brief Macro to log information with 0 parameters. */
#define ELP_INFO0(__h__, __fmt__) ELP_LOG0(__h__, LOG_INFO, __fmt__)
/** \brief Macro to log information with 1 parameters. */
#define ELP_INFO1(__h__, __fmt__, __a__) ELP_LOG1(__h__, LOG_INFO, __fmt__, __a__)
/** \brief Macro to log information with 2 parameters. */
#define ELP_INFO2(__h__, __fmt__, __a__, __b__) ELP_LOG2(__h__, LOG_INFO, __fmt__, __a__, __b__)
/** \brief Macro to log information with 3 parameters. */
#define ELP_INFO3(__h__, __fmt__, __a__, __b__, __c__) \
	ELP_LOG3(__h__, LOG_INFO, __fmt__, __a__, __b__, __c__)
/** \brief Macro to log information with 4 parameters. */
#define ELP_INFO4(__h__, __fmt__, __a__, __b__, __c__, __d__) \
	ELP_LOG4(__h__, LOG_INFO, __fmt__, __a__, __b__, __c__, __d__)
/** \brief Macro to log information with 5 parameters. */
#define ELP_INFO5(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__) \
	ELP_LOG5(__h__, LOG_INFO, __fmt__, __a__, __b__, __c__, __d__, __e__)
/** \brief Macro to log information with 6 parameters. */
#define ELP_INFO6(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__) \
	ELP_LOG6(__h__, LOG_INFO, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__)
/** \brief Macro to log information with 7 parameters. */
#define ELP_INFO7(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__) \
	ELP_LOG7(__h__, LOG_INFO, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__)
/** \brief Macro to log information with 8 parameters. */
#define ELP_INFO8(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__, __i__) \
	ELP_LOG8(__h__, LOG_INFO, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__, __i__)
/** \brief Macro to dump information. */
#define ELP_DUMP(__h__, __name__, __table__, __size__) \
	elp_log_dump(__h__, (uint8_t *)__name__, __table__, __size__)

/** \brief Macro to log debug information using log level and 0 parameters. */
#define ELP_DEBUG_LOG0 ELP_LOG0
/** \brief Macro to log debug information using log level and 1 parameters. */
#define ELP_DEBUG_LOG1 ELP_LOG1
/** \brief Macro to log debug information using log level and 2 parameters. */
#define ELP_DEBUG_LOG2 ELP_LOG2
/** \brief Macro to log debug information using log level and 3 parameters. */
#define ELP_DEBUG_LOG3 ELP_LOG3
/** \brief Macro to log debug information using log level and 4 parameters. */
#define ELP_DEBUG_LOG4 ELP_LOG4
/** \brief Macro to log debug information using log level and 5 parameters. */
#define ELP_DEBUG_LOG5 ELP_LOG5
/** \brief Macro to log debug information using log level and 6 parameters. */
#define ELP_DEBUG_LOG6 ELP_LOG6
/** \brief Macro to log debug information using log level and 7 parameters. */
#define ELP_DEBUG_LOG7 ELP_LOG7

#else

#define ELP_INFO0(__h__, __fmt__)
#define ELP_INFO1(__h__, __fmt__, __a__)
#define ELP_INFO2(__h__, __fmt__, __a__, __b__)
#define ELP_INFO3(__h__, __fmt__, __a__, __b__, __c__)
#define ELP_INFO4(__h__, __fmt__, __a__, __b__, __c__, __d__)
#define ELP_INFO5(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__)
#define ELP_INFO6(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__)
#define ELP_INFO7(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__)
#define ELP_INFO8(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__, __i__)

#define ELP_DEBUG_LOG0(__h__, __stag__, __fmt__)
#define ELP_DEBUG_LOG1(__h__, __stag__, __fmt__, __a__)
#define ELP_DEBUG_LOG2(__h__, __stag__, __fmt__, __a__, __b__)
#define ELP_DEBUG_LOG3(__h__, __stag__, __fmt__, __a__, __b__, __c__)
#define ELP_DEBUG_LOG4(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__)
#define ELP_DEBUG_LOG5(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__)
#define ELP_DEBUG_LOG6(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__)
#define ELP_DEBUG_LOG7(__h__, __stag__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__)

#define ELP_DUMP(h, name, table, size)
#endif

#ifndef ELP_NO_DEBUG_LOG2

/** \brief Macro to log information with 0 parameters. -Only valid if CFLAGS += -DELP_NO_DEBUG_LOG2=0
 * or not defined. */
#define ELP_INFO2_0(__h__, __fmt__) ELP_LOG0(__h__, LOG_INFO2, __fmt__)
/** \brief Macro to log information with 1 parameters. -Only valid if CFLAGS += -DELP_NO_DEBUG_LOG2=0
 * or not defined. */
#define ELP_INFO2_1(__h__, __fmt__, __a__) ELP_LOG1(__h__, LOG_INFO2, __fmt__, __a__)
/** \brief Macro to log information with 2 parameters. -Only valid if CFLAGS += -DELP_NO_DEBUG_LOG2=0
 * or not defined. */
#define ELP_INFO2_2(__h__, __fmt__, __a__, __b__) ELP_LOG2(__h__, LOG_INFO2, __fmt__, __a__, __b__)
/** \brief Macro to log information with 3 parameters. -Only valid if CFLAGS += -DELP_NO_DEBUG_LOG2=0
 * or not defined. */
#define ELP_INFO2_3(__h__, __fmt__, __a__, __b__, __c__) ELP_LOG3(__h__, LOG_INFO2, __fmt__, __a__, __b__, __c__)
/** \brief Macro to log information with 4 parameters. -Only valid if CFLAGS += -DELP_NO_DEBUG_LOG2=0
 * or not defined. */
#define ELP_INFO2_4(__h__, __fmt__, __a__, __b__, __c__, __d__) \
	ELP_LOG4(__h__, LOG_INFO2, __fmt__, __a__, __b__, __c__, __d__)
/** \brief Macro to log information with 5 parameters. -Only valid if CFLAGS += -DELP_NO_DEBUG_LOG2=0
 * or not defined. */
#define ELP_INFO2_5(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__) \
	ELP_LOG5(__h__, LOG_INFO2, __fmt__, __a__, __b__, __c__, __d__, __e__)
/** \brief Macro to log information with 6 parameters. -Only valid if CFLAGS += -DELP_NO_DEBUG_LOG2=0
 * or not defined. */
#define ELP_INFO2_6(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__) \
	ELP_LOG6(__h__, LOG_INFO2, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__)
/** \brief Macro to log information with 7 parameters. -Only valid if CFLAGS += -DELP_NO_DEBUG_LOG2=0
 * or not defined. */
#define ELP_INFO2_7(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__) \
	ELP_LOG7(__h__, LOG_INFO2, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__)
/** \brief Macro to dump table information.  -Only valid if CFLAGS += -DELP_NO_DEBUG_LOG2=0
 * or not defined. */
#define ELP_DUMP2(__h__, __name__, __table__, __size__) ELP_DUMP(__h__, __name__, __table__, __size__)

#else
#define ELP_INFO2_0(__h__, __fmt__)
#define ELP_INFO2_1(__h__, __fmt__, __a__)
#define ELP_INFO2_2(__h__, __fmt__, __a__, __b__)
#define ELP_INFO2_3(__h__, __fmt__, __a__, __b__, __c__)
#define ELP_INFO2_4(__h__, __fmt__, __a__, __b__, __c__, __d__)
#define ELP_INFO2_5(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__)
#define ELP_INFO2_6(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__)
#define ELP_INFO2_7(__h__, __fmt__, __a__, __b__, __c__, __d__, __e__, __f__, __g__)

#define ELP_DUMP2(h, name, table, size)
#endif

/**
 * @}
 */

#endif
