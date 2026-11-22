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

#ifndef _TROOT_GAID_H_
#define _TROOT_GAID_H_

/* Global Application Identifier List (10 bit identifier). */
#define TROOT_GAID_0001 0x0001 /* TROOT_TB_APP_GLOBAL_ID [./tb] */
#define TROOT_GAID_0002 0x0002
#define TROOT_GAID_0003 0x0003
#define TROOT_GAID_0004 0x0004
#define TROOT_GAID_0005 0x0005
#define TROOT_GAID_0006 0x0006
#define TROOT_GAID_0007 0x0007
#define TROOT_GAID_0008 0x0008

#define TROOT_GAID_SERVICES   0x00e0   /* SAM Application if present */
#define TROOT_GAID_TB         0x00ef   /* (TROOT_GAID_HDCP_START-1) 239 */
#define TROOT_GAID_HDCP_START 0x00f0 /* HDCP Specific */
#define TROOT_GAID_HDCP_TX    (TROOT_GAID_HDCP_START + 0) /* HDCP Transmitter */
#define TROOT_GAID_HDCP_RP_TX (TROOT_GAID_HDCP_START + 1) /* HDCP Repeater Transmitter */
#define TROOT_GAID_HDCP_RX    (TROOT_GAID_HDCP_START + 2) /* HDCP Receiver */
#define TROOT_GAID_HDCP_RP_RX (TROOT_GAID_HDCP_START + 3) /* HDCP Repeater Receiver */
#define TROOT_GAID_HDCP_V_TX  (TROOT_GAID_HDCP_START + 4) /* HDCP Virtual Transmitter */
#define TROOT_GAID_HDCP_MGR   (TROOT_GAID_HDCP_START + 5) /* HDCP Manager (not an application)*/
#define TROOT_GAID_SECURE_AUTH   (TROOT_GAID_HDCP_START + 7) /* Secure authentication*/
#endif
