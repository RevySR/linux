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

#ifndef _TROOT_HDCP_ERRORS_H_
#define _TROOT_HDCP_ERRORS_H_

#include "troot_errors.h"

#define TROOT_HDCP_ERROR_START                -512 //0xFFFFFE00

/* HDCP error code offsets - enumerations with 64 count offsets. */
#define TROOT_HDCP_BASE_ERRORS_START                    -512 //0xFFFFFE00
#define TROOT_HDCP_AKE_ERRORS_START                     -576 //0xFFFFFDC0
#define TROOT_HDCP_MGR_ERRORS_START                     -640 //0xFFFFFD80

/* Base errors (512 0x200). */
#define TROOT_HDCP_LINK_INT_PROCESS_FAILED              -512 //0xFFFFFE00
#define TROOT_HDCP_CEE_FRAME_FAILED                     -513 //0xFFFFFDFF
#define TROOT_HDCP_CEE_IRQ_SETUP_FAILED                 -514 //0xFFFFFDFE
#define TROOT_HDCP_AES_IRQ_SETUP_FAILED                 -514 //0xFFFFFDFE /* Same as above. */
#define TROOT_HDCP_INVALID_STATE                        -515 //0xFFFFFDFD
#define TROOT_HDCP_INIT_NONCE_FAILED                    -516 //0xFFFFFDFC
#define TROOT_HDCP_SRM_LOAD_FAILED                      -517 //0xFFFFFDFB
#define TROOT_HDCP_PAIRING_ENABLED_FAILED               -518 //0xFFFFFDFA
#define TROOT_HDCP_KGK_INIT_FAILED                      -519 //0xFFFFFDF9
#define TROOT_HDCP_IMAGE_KEY_FAILED                     -520 //0xFFFFFDF8
#define TROOT_HDCP_PAIRING_KEY_FAILED                   -521 //0xFFFFFDF7
#define TROOT_HDCP_KGK_END_FAILED                       -522 //0xFFFFFDF6
#define TROOT_HDCP_HPD_NOT_VALID                        -523 //0xFFFFFDF5
#define TROOT_HDCP_COMM_ERROR                           -524 //0xFFFFFDF4
#define TROOT_HDCP_TIMEOUT_ERROR                        -525 //0xFFFFFDF3
#define TROOT_HDCP_NOT_REPEATER                         -526 //0xFFFFFDF2
#define TROOT_HDCP_BUSY                                 -527 //0xFFFFFDF1
#define TROOT_HDCP_NOT_CAPABLE_ERROR                    -528 //0xFFFFFDF0
#define TROOT_HDCP_KEY_DERIVATION_FAILED                -529 //0xFFFFFDEF
#define TROOT_HDCP_BAD_PARAMETER                        -530 //0xFFFFFDEE
#define TROOT_HDCP_VIF_STATE_CHANGE_FAILED              -531 //0xFFFFFDED
#define TROOT_HDCP_VIF_STATE_READ_FAILED                -532 //0xFFFFFDEC
#define TROOT_HDCP_RECV_NACK                            -533 //0xFFFFFDEB
#define TROOT_HDCP_SRM_INVALID_VERSION                  -534 //0xFFFFFDEA
#define TROOT_HDCP_SRM_VERSION_TOO_OLD                  -535 //0xFFFFFDE9
#define TROOT_HDCP_INVALID_START                        -536 //0xFFFFFDE8
#define TROOT_HDCP_CEE_STATE_NOT_ACTIVE                 -537 //0xFFFFFDE7
#define TROOT_HDCP_SET_INTERFACE_FAILED                 -538 //0xFFFFFDE6
#define TROOT_HDCP_SHARED_TIMER_TAKEN                   -539 //0xFFFFFDE5
#define TROOT_HDCP_TOPO_INTEGRITY_FAILED                -540 //0xFFFFFDE4
#define TROOT_HDCP_TOPO_PREFIX_FAILED                   -541 //0xFFFFFDE3
#define TROOT_HDCP_NO_DEVICES                           -542 //0xFFFFFDE2
#define TROOT_HDCP_LVC_TIMER_ENABLED                    -543 //0xFFFFFDE1
#define TROOT_HDCP_TEST_CP_IRQ_FAILED                   -544 //0xFFFFFDE0
#define TROOT_HDCP_NOT_AUTHENTICATED                    -545 //0xFFFFFDDF
#define TROOT_HDCP_DP_QSES_SSS_COMPUTATION_FAILED       -546 //0xFFFFFDDE
#define TROOT_HDCP_DP_QSES_SSS_VERIFICATION_MISMATCH    -547 //0xFFFFFDDD
#define TROOT_HDCP_RESET_IN_PROGRESS                    -548 //0xFFFFFDDC

/* HDCP AKE errors (576 0x240). */
#define TROOT_HDCP_AKE_SEND_AKEINIT_FAILED              -576 //0xFFFFFDC0
#define TROOT_HDCP_AKE_SEND_CERT_FAILED                 -577 //0xFFFFFDBF
#define TROOT_HDCP_AKE_GET_KM_FAILED                    -578 //0xFFFFFDBE
#define TROOT_HDCP_AKE_RECV_SEND_H_PRIME_FAILED         -579 //0xFFFFFDBD
#define TROOT_HDCP_AKE_RECV_SEND_PAIRING_INFO_FAILED    -580 //0xFFFFFDBC
#define TROOT_HDCP_AKE_LC_INIT_FAILED                   -581 //0xFFFFFDBB
#define TROOT_HDCP_AKE_LC_RECV_L_PRIME_FAILED           -582 //0xFFFFFDBA
#define TROOT_HDCP_AKE_SEND_EKS_FAILED                  -583 //0xFFFFFDB9
#define TROOT_HDCP_AKE_SEND_RECEIVER_ID_LIST_FAILED     -584 //0xFFFFFDB8
#define TROOT_HDCP_AKE_SEND_CSM_INFO_FAILED             -585 //0xFFFFFDB7
#define TROOT_HDCP_AKE_RECV_CSM_INFO_FAILED             -586 //0xFFFFFDB6
#define TROOT_HDCP_AKE_DONE_FAILED                      -587 //0xFFFFFDB5
#define TROOT_HDCP_AKE_COMM_ERROR                       -588 //0xFFFFFDB4
#define TROOT_HDCP_AKE_CONTENT_TYPE_NOT_ALLOWED         -589 //0xFFFFFDB3
#define TROOT_HDCP_AKE_KM_FAILED                        -590 //0xFFFFFDB2
#define TROOT_HDCP_AKE_COMPUTE_H_FAILED                 -591 //0xFFFFFDB1
#define TROOT_HDCP_AKE_SEND_PAIRING_FAILED              -592 //0xFFFFFDB0
#define TROOT_HDCP_AKE_RECV_LC_FAILED                   -593 //0xFFFFFDAF
#define TROOT_HDCP_AKE_RECV_EKS_FAILED                  -594 //0xFFFFFDAE
#define TROOT_HDCP_AKE_NOP_FAILED                       -595 //0xFFFFFDAD
#define TROOT_HDCP_AKE_RECV_ID_LIST_FAILED              -596 //0xFFFFFDAC
#define TROOT_HDCP_AKE_COMPM_FAILED                     -597 //0xFFFFFDAB
#define TROOT_HDCP_AKE_OOB_FAILED                       -598 //0xFFFFFDAA
#define TROOT_HDCP_AKE_ERROR                            -599 //0xFFFFFDA9
#define TROOT_HDCP_AKE_MSG_FAILED                       -600 //0xFFFFFDA8
#define TROOT_HDCP_AKE_STOPPED                          -601 //0xFFFFFDA7
#define TROOT_HDCP_AKE_RIL_LIMITS_EXCEEDED              -602 //0xFFFFFDA6

/* HDCP MGR errors. */
#define TROOT_HDCP_COMM_INIT_ERR                        -640 //0xFFFFFD80
#define TROOT_HDCPMGR_RXLIST_ERR                        -641 //0xFFFFFD7F
#define TROOT_HDCPMGR_OBFUSCATION_INVALID               -642 //0xFFFFFD7E
#define TROOT_HDCPMGR_UNINIT_POINTER                    -643 //0xFFFFFD7D
#define TROOT_HDCPMGR_SRM_NOT_LOADED_ERR                -644 //0xFFFFFD7C
#define TROOT_HDCPMGR_STATE_ERR                         -645 //0xFFFFFD7B
#define TROOT_HDCPMGR_INIT_ERR                          -646 //0xFFFFFD7A
#define TROOT_HDCPMGR_LC128_ERR                         -647 //0xFFFFFD79
#define TROOT_HDCPMGR_TXKEY_ERR                         -648 //0xFFFFFD78
#define TROOT_HDCPMGR_RXKEY_ERR                         -649 //0xFFFFFD77
#define TROOT_HDCPMGR_COMMASSIGN_FAILED                 -650 //0xFFFFFD76
#define TROOT_HDCPMGR_ST_FAILED                         -651 //0xFFFFFD75
#define TROOT_HDCPMGR_CSM_FAILED                        -652 //0xFFFFFD74
#define TROOT_HDCPMGR_INVALID_ASSET                     -653 //0xFFFFFD73
#define TROOT_HDCPMGR_DB_ENTRY_NOT_FOUND                -654 //0xFFFFFD72
#define TROOT_HDCPMGR_GEN_RANDOMKEY_ERR                 -655 //0xFFFFFD71
#define TROOT_HDCPMGR_RANDOMKEY_DATA_ERR                -656 //0xFFFFFD70
#define TROOT_HDCPMGR_BAD_COOKIE_ERR                    -657 //0xFFFFFD6F
#define TROOT_HDCPMGR_2_X_CAPABLE_ERROR                 -658 //0xFFFFFD6E
#define TROOT_HDCPMGR_TOPO_DATA_ERROR                   -659 //0xFFFFFD6D
#define TROOT_HDCPMGR_CSM_BAD_DATA                      -660 //0xFFFFFD6C
#define TROOT_HDCPMGR_CSM_K_ERR                         -661 //0xFFFFFD6B

#endif
