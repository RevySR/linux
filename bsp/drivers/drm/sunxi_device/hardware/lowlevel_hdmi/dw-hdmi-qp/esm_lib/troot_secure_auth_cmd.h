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

#ifndef _TROOT_SECURE_AUTH_CMD_H_
#define _TROOT_SECURE_AUTH_CMD_H_

#include "troot_cmd.h"

#define TROOT_SECURE_AUTH_RSA_PUBLIC_TYPE               2048
#define TROOT_SECURE_AUTH_RSA_PUBLIC_SIZE               (TROOT_SECURE_AUTH_RSA_PUBLIC_TYPE/8)
#define TROOT_SECURE_AUTH_RSA_PUBLIC_EXP_SIZE           3

#define TROOT_SECURE_AUTH_CMD_START TROOT_CMD_APP_START  /* 64 */



/* External Commands Request / Responses (with 1 parameters)*/
#define TROOT_SECURE_AUTH_CMD_LOAD_KEY_REQ    (TROOT_SECURE_AUTH_CMD_START + 0)
#define TROOT_SECURE_AUTH_CMD_LOAD_KEY_RESP   (TROOT_SECURE_AUTH_CMD_START + 0)
#define TROOT_CMD_SECURE_AUTH_LOAD_KEY_PARAM  1
#define TROOT_SECURE_AUTH_CMD_LOAD_MSG_REQ    (TROOT_SECURE_AUTH_CMD_START + 1)
#define TROOT_SECURE_AUTH_CMD_LOAD_MSG_RESP   (TROOT_SECURE_AUTH_CMD_START + 1)
#define TROOT_CMD_SECURE_AUTH_LOAD_MSG_PARAM  2
#define TROOT_SECURE_AUTH_CMD_VERIFY_MSG_REQ  (TROOT_SECURE_AUTH_CMD_START + 2)
#define TROOT_SECURE_AUTH_CMD_VERIFY_MSG_RESP (TROOT_SECURE_AUTH_CMD_START + 2)
#define TROOT_CMD_SECURE_AUTH_VERIFY_MSG_PARAM 2

#endif /* _TROOT_SECURE_AUTH_CMD_H_ */
