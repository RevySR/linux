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

#ifndef _ELLIPTIC_PLATFORM_SPECIFIC_SYSTEM_TYPE_H_
#define _ELLIPTIC_PLATFORM_SPECIFIC_SYSTEM_TYPE_H_ 8

#ifndef CAL_SYSTEM_TYPE
#define CAL_SYSTEM_TYPE _ELLIPTIC_PLATFORM_SPECIFIC_SYSTEM_TYPE_H_
#endif

#include "elliptic_std_def.h"

/**
 * \file
 * \brief Defines types specific to this platform type.
 * \ingroup SysDef
 */

/**
 *  \cond INCLUDE_REG_API_CAL
 * \addtogroup RegistersAPI
 * @{
 */
/**
 * \brief Type for register access.
 */
typedef uint32_t ELP_REG_TYPE;
/**
 * @}
 * \endcond
 *
 */

/**
 * \cond INCLUDE_TIMER_API_CAL
 * \addtogroup TimersAPI
 * @{
 */
/**
 * \brief Type for Time.
 */
typedef uint32_t elp_time_type;

/**
 * \brief Type for Time instance.
 */
typedef void elp_time_instance;

/**
 * @}
 * \endcond
 */

/**
 * \brief Structure for Log information.
 */
typedef struct _log_info_ {
	uint8_t init; /**< Stores the initialized state. */
	uint32_t tag; /**< Stores the logging level to be output. */
} log_info;

/* logging */
#define LOG_INFO_LOW 0x00000080
#define LOG_INFO_MID 0x00000100
#define LOG_INFO_HIGH 0x00000200

#include "elliptic_types.h"
#endif /* _ELLIPTIC_PLATFORM_SPECIFIC_SYSTEM_TYPE_H_ */
