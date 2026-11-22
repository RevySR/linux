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
#ifndef _HOSTLIB_HDCP_ERROR_H_
#define _HOSTLIB_HDCP_ERROR_H_

/**
 * \file
 * \ingroup HDCPAPIDEFs
 * \brief HDCP Application Error Codes
 */

#define HL_HDCP_MONITOR_ERROR_START    HL_APP_ERROR_START
#define HL_HDCP_MONITOR_NOTIFY_START   (HL_SUCCESS + 1)
#define HL_HDCP_API_ERROR_START        (HL_HDCP_MONITOR_ERROR_START - 32)

/**
 * \defgroup HostLibHDCPError HDCP App Library Errors
 * \ingroup HDCPAPIDEFs
 * \brief Error codes for the HDCP Applications.
 *
 * The HDCP Application Library Errors are error code definitions produced
 * by the HDCP Host Library application.
 *
 * @{
 */

/** Returned when TxMonitor detects a wait for CSM notification exception. */
#define HL_HDCP_WAITING_FOR_CSM_COMMAND            (HL_HDCP_MONITOR_NOTIFY_START + 0)
/** Returned when either Rx or Tx monitor detects AKE successful notification exception. */
#define HL_HDCP_NOTIFY_COMPLETED                   (HL_HDCP_MONITOR_NOTIFY_START + 1)
/** Returned when Rx monitor detects CSM is updated on the RpRx side */
#define HL_HDCP_CSM_UPDATED                        (HL_HDCP_MONITOR_NOTIFY_START - 2)
/** Returned when Tx monitor receives the receiver ID List from the downstream Rp. */
#define HL_HDCP_RECEIVER_ID_LIST_UPDATED           (HL_HDCP_MONITOR_NOTIFY_START + 3)
/** Returned when Tx monitor detects a CP_IRQ that was Triggered in test mode. */
#define HL_HDCP_TEST_CP_IRQ_DETECTED               (HL_HDCP_MONITOR_NOTIFY_START + 4)
/** Returned when Tx monitor detects TX is waiting for a Set Type command */
#define HL_HDCP_WAITING_FOR_TYPE                   (HL_HDCP_MONITOR_NOTIFY_START + 5)

/** Returned when TxMonitor detects capablity timer notification exception. */
#define HL_HDCP_TX_CAPABILITY_TIMER_EXPIRED        (HL_HDCP_MONITOR_ERROR_START - 1)
/** Returned when TxMonitor detects low value content expired notification exception. */
#define HL_HDCP_TX_LVC_EXPIRED                     (HL_HDCP_MONITOR_ERROR_START - 2)
/** Returned when either Rx or Tx monitor detects link integrity notification exception. */
#define HL_HDCP_LINK_INTEGRITY_DETECTED            (HL_HDCP_MONITOR_ERROR_START - 3)
/** Returned when either Rx or Tx monitor detects AKE complete wit error notification exception. */
#define HL_HDCP_NOTIFY_COMPLETED_W_ERRORS          (HL_HDCP_MONITOR_ERROR_START - 5)
/** Returned when either Rx or Tx monitor detects no connection notification exception. */
#define HL_TROOT_HDCP_SYSEXCEPT_HPD_LOW            (HL_HDCP_MONITOR_ERROR_START - 6)
/** Returned when RxMonitor detects an AKE init notification exception. */
#define HL_TROOT_HDCP_SYSEXCEPT_AKE_INIT           (HL_HDCP_MONITOR_ERROR_START - 7)
/** Returned when Rx or Tx monitor detects an ABORT exception. */
#define HL_HDCP_ABORTED                            (HL_HDCP_MONITOR_ERROR_START - 8)
/** Returned when Tx monitor does not detect a CP_IRQ notification (test mode). */
#define HL_HDCP_TEST_CP_IRQ_TIMER_EXPIRED          (HL_HDCP_MONITOR_ERROR_START - 9)
/** Returned when the (QSES) SSS computation fails. */
#define HL_HDCP_DP_QSES_SSS_COMPUTATION_FAILED     (HL_HDCP_MONITOR_ERROR_START - 10)
/** Returned when the SSS and SSS Prime do not match. */
#define HL_HDCP_DP_QSES_SSS_VERIFICATION_MISMATCH  (HL_HDCP_MONITOR_ERROR_START - 11)
/** Returned when the device is not authenticated, for instance when the ESM is asked to compute the SSS. */
#define HL_HDCP_NOT_AUTHENTICATED                  (HL_HDCP_MONITOR_ERROR_START - 12)


/**
 * @}
 */

#endif
