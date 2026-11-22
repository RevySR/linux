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

#ifndef _HOSTLIB_DRIVER_ERRORS_H_
#define _HOSTLIB_DRIVER_ERRORS_H_

/**
 * \file
 * \ingroup HL_Driver
 * \brief Error codes for the Host Library Driver
 */

/**
 * \defgroup HostLibErrors General Library Errors
 * \ingroup HL_Driver
 *
 * Error code definitions produced by the API library.
 *
 * @{
 *
 */

#define HL_DRIVER_SUCCESS                0
#define HL_DRIVER_FAILED               (-1)
#define HL_DRIVER_NO_MEMORY            (-2)
#define HL_DRIVER_NO_ACCESS            (-3)
#define HL_DRIVER_INVALID_PARAM        (-4)
#define HL_DRIVER_TOO_MANY_ESM_DEVICES (-5)
#define HL_DRIVER_USER_DEFINED_ERROR   (-6) // anything beyond this error code is user defined

// End of APIErrors group
/**
* @}
*/

/**
* @}
*/

#endif
