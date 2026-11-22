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

#ifndef _TROOT_SECURE_AUTH_EXCEPTIONS_H_
#define _TROOT_SECURE_AUTH_EXCEPTIONS_H_

#include "troot_exceptions.h"

/* establish starting points for application code*/
#define TROOT_SYSEXCEPT_SECURE_AUTH_START TROOT_SYSEXCEPT_APP_START

/* hard exceptions */
#define TROOT_SECURE_AUTH_SYSEXCEPT_RSA_END_FAILED            (TROOT_SYSEXCEPT_SECURE_AUTH_START + 0)
#define TROOT_SECURE_AUTH_SYSEXCEPT_SHA256_END_FAILED         (TROOT_SYSEXCEPT_SECURE_AUTH_START + 1)
#define TROOT_SECURE_AUTH_SYSEXCEPT_SHA256_PROC_FAILED        (TROOT_SYSEXCEPT_SECURE_AUTH_START + 2)

/* notify exceptions */
#define TROOT_SECURE_AUTH_SYSEXCEPT_DATA_READ            (TROOT_SYSEXCEPT_SECURE_AUTH_START + 3)

#endif/* _TROOT_SECURE_AUTH_EXCEPTIONS_H_ */
