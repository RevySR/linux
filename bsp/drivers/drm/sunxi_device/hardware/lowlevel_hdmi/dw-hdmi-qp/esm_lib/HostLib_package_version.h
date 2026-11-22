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

#ifndef _HOST_LIB_PACKAGE_VERSION_H_
#define _HOST_LIB_PACKAGE_VERSION_H_

/*
  HOSTLIB_PACKAGE_VERSION_H_ Enumerations
  - HOSTLIB_PACKAGE_EDN (16 bits)
  - HOSTLIB_PACKAGE_REV (16 bits)
*/

#define HOSTLIB_PACKAGE_EDN_EMPTY                    0x0000
#define HOSTLIB_PACKAGE_EDN_SECURE_BOOT              0x0001 /* EPNA001 */
#define HOSTLIB_PACKAGE_EDN_SECURE_STORE             0x0002 /* EPNA002 */
#define HOSTLIB_PACKAGE_EDN_SECURE_BOOT_SECURE_STORE 0x0003 /* EPNA003 */
#define HOSTLIB_PACKAGE_EDN_TX                       0x0004 /* EPN2900 */
#define HOSTLIB_PACKAGE_EDN_HDCP2                    0x0005
#define HOSTLIB_PACKAGE_EDN_HDCP2_WITH_SECURE_AUTH   0x0006
#define HOSTLIB_PACKAGE_EDN                          HOSTLIB_PACKAGE_EDN_HDCP2

#define HOSTLIB_PACKAGE_REV                          0x0000

/* This is setup during packaging */
#define HOSTLIB_PACKAGE_VERSION  ((HOSTLIB_PACKAGE_EDN << 16) | HOSTLIB_PACKAGE_REV)

#endif /* _HOST_LIB_PACKAGE_VERSION_H_ */
