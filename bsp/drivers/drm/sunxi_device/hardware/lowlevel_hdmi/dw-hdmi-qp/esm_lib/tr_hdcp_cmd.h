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

#ifndef _TROOT_HDCP_CMD_H_
#define _TROOT_HDCP_CMD_H_

#include "troot_cmd.h"

/* Look at troot_cmd.h to get starting location. */
#define TROOT_CMD_HDCP_START                          64 //0x00000040
#define TROOT_CMD_HDCP_END                            127 //0x0000007F

#define TROOT_HDCP_CMD_AKE_STOP_REQ                   64 //0x00000040
#define TROOT_HDCP_CMD_AKE_STOP_RESP                  64 //0x00000040
#define TROOT_HDCP_CMD_AKE_STOP_PARAM                 0 //0x00000000
#define TROOT_HDCP_CMD_AKE_LAST_HDCP_ERROR_REQ        65 //0x00000041
#define TROOT_HDCP_CMD_AKE_LAST_HDCP_ERROR_RESP       65 //0x00000041
#define TROOT_HDCP_CMD_AKE_LAST_HDCP_ERROR_PARAM      0 //0x00000000
#define TROOT_HDCP_CMD_AKE_SET_CAPABILITY_REQ         66 //0x00000042
#define TROOT_HDCP_CMD_AKE_SET_CAPABILITY_RESP        66 //0x00000042
#define TROOT_HDCP_CMD_AKE_SET_CAPABILITY_PARAM       0 //0x00000000
#define TROOT_HDCP_CMD_LOAD_SRM_REQ                   67 //0x00000043
#define TROOT_HDCP_CMD_LOAD_SRM_RESP                  67 //0x00000043
#define TROOT_HDCP_CMD_LOAD_SRM_PARAM                 1 //0x00000001
#define TROOT_HDCP_CMD_AKE_RX_START_REQ               68 //0x00000044
#define TROOT_HDCP_CMD_AKE_RX_START_RESP              68 //0x00000044
#define TROOT_HDCP_CMD_AKE_RX_START_PARAM             1 //0x00000001
#define TROOT_HDCP_CMD_AKE_GET_CSM_INFO_REQ           69 //0x00000045
#define TROOT_HDCP_CMD_AKE_GET_CSM_INFO_RESP          69 //0x00000045
#define TROOT_HDCP_CMD_AKE_GET_CSM_INFO_PARAM         0 //0x00000000
#define TROOT_HDCP_CMD_ENABLE_LOW_VALUE_CONTENT_REQ   70 //0x00000046
#define TROOT_HDCP_CMD_ENABLE_LOW_VALUE_CONTENT_RESP  70 //0x00000046
#define TROOT_HDCP_CMD_ENABLE_LOW_VALUE_CONTENT_PARAM 0 //0x00000000
#define TROOT_HDCP_CMD_AKE_TX_START_REQ               71 //0x00000047
#define TROOT_HDCP_CMD_AKE_TX_START_RESP              71 //0x00000047
#define TROOT_HDCP_CMD_AKE_TX_START_PARAM             0 //0x00000000
#define TROOT_HDCP_CMD_AKE_PAIRING_REQ                72 //0x00000048
#define TROOT_HDCP_CMD_AKE_PAIRING_RESP               72 //0x00000048
#define TROOT_HDCP_CMD_AKE_PAIRING_PARAM              1 //0x00000001
#define TROOT_HDCP_CMD_AKE_INFO_REQ                   73 //0x00000049
#define TROOT_HDCP_CMD_AKE_INFO_RESP                  73 //0x00000049
#define TROOT_HDCP_CMD_AKE_INFO_PARAM                 1 //0x00000001
#define TROOT_HDCP_CMD_SET_AKE_MASK_REQ               74 //0x0000004A
#define TROOT_HDCP_CMD_SET_AKE_MASK_RESP              74 //0x0000004A
#define TROOT_HDCP_CMD_SET_AKE_MASK_PARAM             1 //0x00000001
#define TROOT_HDCP_CMD_DOWNSTREAM_CAPABLE_REQ         75 //0x0000004B
#define TROOT_HDCP_CMD_DOWNSTREAM_CAPABLE_RESP        75 //0x0000004B
#define TROOT_HDCP_CMD_DOWNSTREAM_CAPABLE_PARAM       2 //0x00000002
#define TROOT_HDCP_CMD_I2C_FREQ_REQ                   76 //0x0000004C
#define TROOT_HDCP_CMD_I2C_FREQ_RESP                  76 //0x0000004C
#define TROOT_HDCP_CMD_I2C_FREQ_PARAM                 1 //0x00000001
#define TROOT_HDCP_CMD_I2C_SHORTREAD_REQ              77 //0x0000004D
#define TROOT_HDCP_CMD_I2C_SHORTREAD_RESP             77 //0x0000004D
#define TROOT_HDCP_CMD_I2C_SHORTREAD_PARAM            1 //0x00000001
#define TROOT_HDCP_CMD_AKE_RECV_ID_LIST_READY_REQ     78 //0x0000004E
#define TROOT_HDCP_CMD_AKE_RECV_ID_LIST_READY_RESP    78 //0x0000004E
#define TROOT_HDCP_CMD_AKE_RECV_ID_LIST_READY_PARAM   2 //0x00000002
#define TROOT_HDCP_CMD_GET_STATE_REQ                  79 //0x0000004F
#define TROOT_HDCP_CMD_GET_STATE_RESP                 79 //0x0000004F
#define TROOT_HDCP_CMD_GET_STATE_PARAM                1 //0x00000001
#define TROOT_HDCP_CMD_SET_PROTOCOL_REQ               80 //0x00000050
#define TROOT_HDCP_CMD_SET_PROTOCOL_RESP              80 //0x00000050
#define TROOT_HDCP_CMD_SET_PROTOCOL_PARAM             1 //0x00000001
#define TROOT_HDCP_CMD_SET_ST_REQ                     81 //0x00000051
#define TROOT_HDCP_CMD_SET_ST_RESP                    81 //0x00000051
#define TROOT_HDCP_CMD_SET_ST_PARAM                   1 //0x00000001
#define TROOT_HDCP_CMD_LOAD_CSM_REQ                   82 //0x00000052
#define TROOT_HDCP_CMD_LOAD_CSM_RESP                  82 //0x00000052
#define TROOT_HDCP_CMD_LOAD_CSM_PARAM                 2 //0x00000002
#define TROOT_HDCP_CMD_AKE_RX_CONT_REQ                83 //0x00000053
#define TROOT_HDCP_CMD_AKE_RX_CONT_RESP               83 //0x00000053
#define TROOT_HDCP_CMD_AKE_RX_CONT_PARAM              1 //0x00000001
#define TROOT_HDCP_CMD_LOAD_RX_DWB_REQ                84 //0x00000054
#define TROOT_HDCP_CMD_LOAD_RX_DWB_RESP               84 //0x00000054
#define TROOT_HDCP_CMD_LOAD_RX_DWB_PARAM              1 //0x00000001
#define TROOT_HDCP_CMD_TEST_CP_IRQ_REQ                85 //0x00000055
#define TROOT_HDCP_CMD_TEST_CP_IRQ_RESP               85 //0x00000055
#define TROOT_HDCP_CMD_TEST_CP_IRQ_PARAM              1 //0x00000001
#define TROOT_HDCP_CMD_DP_QSES_SSS_REQ                86 //0x00000056
#define TROOT_HDCP_CMD_DP_QSES_SSS_RESP               86 //0x00000056
#define TROOT_HDCP_CMD_DP_QSES_SSS_PARAM              0 //0x00000000
#define TROOT_HDCP_CMD_AUX_TX_MODE_REQ                87 //0x00000057
#define TROOT_HDCP_CMD_AUX_TX_MODE_RESP               87 //0x00000057
#define TROOT_HDCP_CMD_AUX_TX_MODE_PARAM              1 //0x00000001
#define TROOT_HDCP_CMD_DP_TX_ENFORCE_READ_CHECK_REQ   88 //0x00000058
#define TROOT_HDCP_CMD_DP_TX_ENFORCE_READ_CHECK_RESP  88 //0x00000058
#define TROOT_HDCP_CMD_DP_TX_ENFORCE_READ_CHECK_PARAM 1 //0x00000001
#define TROOT_HDCP_CMD_LOAD_RX_EXT_REQ                89 //0x00000059
#define TROOT_HDCP_CMD_LOAD_RX_EXT_RESP               89 //0x00000059
#define TROOT_HDCP_CMD_LOAD_RX_EXT_PARAM              1 //0x00000001
#define TROOT_HDCP_CMD_DP_RP_SET_DEFAULT_TYPE_REQ     90 //0x0000005A
#define TROOT_HDCP_CMD_DP_RP_SET_DEFAULT_TYPE_RESP    90 //0x0000005A
#define TROOT_HDCP_CMD_DP_RP_SET_DEFAULT_TYPE_PARAM   1 //0x00000001

#ifdef DEBUG
#define TROOT_HDCP_CMD_HDCP_TEST_REQ                  127 //0x0000007F
#define TROOT_HDCP_CMD_HDCP_TEST_RESP                 127 //0x0000007F
#define TROOT_HDCP_CMD_HDCP_TEST_PARAM                2 //0x00000002
#define TROOT_HDCP_CMD_DEBUG_CEE_AES_INIT_REQ         126 //0x0000007E
#define TROOT_HDCP_CMD_DEBUG_CEE_AES_INIT_RESP        126 //0x0000007E
#define TROOT_HDCP_CMD_DEBUG_CEE_AES_INIT_PARAM       1 //0x00000001
#define TROOT_HDCP_CMD_TEST_CRYPTO_HMAC_SHA256_REQ    125 //0x0000007D
#define TROOT_HDCP_CMD_TEST_CRYPTO_HMAC_SHA256_RESP   125 //0x0000007D
#define TROOT_HDCP_CMD_TEST_CRYPTO_HMAC_SHA256_PARAM  0 //0x00000000
#endif

#ifdef DEBUG
#define TROOT_HDCP_CMD_MAX                            127 //0x0000007F
#else
#define TROOT_HDCP_CMD_MAX                            91 //0x0000005B
#endif

#ifdef DEBUG
#if TROOT_HDCP_CMD_MAX >= TROOT_CMD_MAX
#error "TROOT_HDCP_CMD_MAX exceeds total command size"
#endif
#endif

/* External AKE Info Enumerated Types */
#define TROOT_HDCP_CMD_AKE_INFO_ENUM_GET_DOWNSTREAM_TYPE 0 //0x00000000
#define TROOT_HDCP_CMD_AKE_INFO_ENUM_GET_TOPO_INFO       1 //0x00000001

#define TROOT_HDCP_CMD_AKE_PAIRING_WIPE_DATA             2 //0x00000002
/** Normal mode */
#define HDCP_AUX_TX_MODE_READ_DEFAULT   0 //0x00000000
/** Immediate read mode allowed by HDCP DP Errata v3  */
#define HDCP_AUX_TX_MODE_READ_IMMEDIATE 1 //0x00000001

/**
 * Minimum wait time for immediate mode in ms
 */
#define HDCP_AUX_TX_MODE_MIN_WAIT_TIME  5 //0x00000005
/**
 * Maximum wait time for immediate mode in ms
 */
#define HDCP_AUX_TX_MODE_MAX_WAIT_TIME  100 //0x00000064

#endif
