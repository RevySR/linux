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

#ifndef _HDCP_CORE_SIZE_H_
#define _HDCP_CORE_SIZE_H_


/** Size of an AES key value.*/
#define HDCP_AES_KEY_SIZE                    16
/** Size of a device ID (SSS Link_Pk parameter). */
#define HDCP_DEVICE_ID_SIZE                  5
/** Size of riv (Link_id) value. */
#define HDCP_RIV_SIZE                        8
/** Size of seq_num_V value. */
#define HDCP_SEQ_NUM_V_SIZE                  3
/** Size in bytes of the computed (QSES) SSS L' with HMAC-SHA256. */
#define HDCP_SSS_HDCP_22_SIZE                32
/** Number of bytes passed to the hash function as input to compute the final SSS (L') value.
* | Parameter: | Stream-Status | Qid | Sid | Link id (riv) | Link Pk | Link S | Salt |
* | ---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
* | Number of bytes: | 2 | 7 | 1 | 8 | 5 | 20 | 21 |
* */
#define HDCP_SSS_HDCP_22_HASH_INPUT_SIZE     64
/** Size in bytes of the SSS Stream Status parameter */
#define HDCP_SSS_HDCP_22_STREAM_STATUS_SIZE  2
/** Size in bytes of the SSS Q_id parameter */
#define HDCP_SSS_HDCP_22_QID_SIZE            7
/** Size in bytes of the SSS Stream ID parameter */
#define HDCP_SSS_HDCP_22_SID_SIZE            1
/** Size in bytes of the SSS Link S parameter */
#define HDCP_SSS_HDCP_22_LINK_S_SIZE         20
/** Size in bytes of the SSS SALT parameter */
#define HDCP_SSS_HDCP_22_SALT_SIZE           21
/** Size of RxInfo value. */
#define HDCP_RXINFO_SIZE                     2
/** Size in bit of RxInfo device count value. */
#define HDCP_RXINFO_DEVICE_COUNT_SIZE        5
/** Size in bit of RxInfo depth value. */
#define HDCP_RXINFO_DEPTH_SIZE               3
/** Size in bit of RxInfo maximum device exceeded flag value. */
#define HDCP_RXINFO_MAX_DEV_EXCEEDED_SIZE    1
/** Size in bit of RxInfo maximum depth exceeded flag value. */
#define HDCP_RXINFO_MAX_CAS_EXCEEDED_SIZE    1
/** Size in bit of RxInfo HDCP 2 capable flag value. */
#define HDCP_RXINFO_HDCP20_RP_DS_SIZE        1
/** Size in bit of RxInfo HDCP 1.x capable flag value. */
#define HDCP_RXINFO_HDCP1X_DEVICE_DS_SIZE    1
/** Maximum number of downstream devices.*/
#define HDCP_MAX_DEVICE_COUNT                31
/** Maximum number of downstream device depth. */
#define HDCP_MAX_DEPTH_LEVEL                 4
/** RxInfo maximum device count.*/
#define HDCP_RXINFO_DEVICE_COUNT_MAX        ((1 << HDCP_RXINFO_DEVICE_COUNT_SIZE) - 1)
/** RxInfo maximum depth.*/
#define HDCP_RXINFO_DEPTH_MAX               ((1 << HDCP_RXINFO_DEPTH_SIZE) - 1)
/** RxInfo device count offset.*/
#define HDCP_RXINFO_DEVICE_COUNT_OFFSET     4
/** RxInfo depth offset.
 * @note This is 9 in the specification and the DC size is 5.
 * It has been extended to record 32 devices.*/
#define HDCP_RXINFO_DEPTH_OFFSET            9
/** RxInfo maximum devices exceeded offset.*/
#define HDCP_RXINFO_MAX_DEV_EXCEEDED_OFFSET 3
/** RxInfo maximum cascade exceeded offset.*/
#define HDCP_RXINFO_MAX_CAS_EXCEEDED_OFFSET 2
/** RxInfo HDCP 2.0 Repeater downstream offset.*/
#define HDCP_RXINFO_HDCP20_RP_DS_OFFSET     1
/** RxInfo HDCP 1.X device downstream offset.*/
#define HDCP_RXINFO_HDCP1X_DEVICE_DS_OFFSET 0
/** RxInfo limits exceeded.*/
#define HDCP_RXINFO_LIMITS_EXCEEDED         0x0c
/** Macro to set Rx_Info register.*/
#define HDCP_RXINFO_SET(__x__, __y__, __size__, __offset__) \
		((__x__) = (__x__) | (((__y__) & (~(0xFFFFFFFF << (__size__)))) << (__offset__)))

/** Size of K number of supported Stream. */
#define HDCP_STREAMID_TYPE_K_SIZE    2
/** Maximum K number of supported Stream. */
#define HDCP_STREAMID_TYPE_MAX       4
/** Maximum K number of Stream. */
#define HDCP_STREAMID_TYPE_TOTAL_MAX 63
/** Stream size (StreamID and ContentType). */
#define HDCP_STREAMID_TYPE_SIZE      2
/** Macro to set depth level on RxInfo.*/
#define HDCP_RXINFO_SET_DEPTHLEVEL(__x__, __y__) \
					((__x__) = ((__x__) | (((__y__) & 0x07) << 1)))
/** Macro to set device count on RxInfo.*/
#define HDCP_RXINFO_SET_DEVICECNT(__v__, __x__, __y__) \
					((__v__) = ((__v__) | (((__y__) & 0x10) >> 4)); \
					(__x__) = ((__x__) | (((__y__) & 0x0f) << 4)))
/** Macro to set maximum device exceeded on RxInfo.*/
#define HDCP_RXINFO_SET_DEVEXCEEDED(__x__, __y__) \
					((__x__) = ((__x__) | (((__y__) & 0x01) << 3)))
/** Macro to set maximum cascade exceeded on RxInfo.*/
#define HDCP_RXINFO_SET_CASEXCEEDED(__x__, __y__) \
					((__x__) = ((__x__) | (((__y__) & 0x01) << 2)))
/** Macro to set HDCP 2.0 Repeater downstream on RxInfo.*/
#define HDCP_RXINFO_SET_V20RPDOWN(__x__, __y__) \
					((__x__) = ((__x__) | (((__y__) & 0x01) << 1)))
/** Macro to HDCP 1.X device downstream on RxInfo.*/
#define HDCP_RXINFO_SET_V1XRPDOWN(__x__, __y__) \
					((__x__) = ((__x__) | ((__y__) & 0x01)))
/** Macro to get depth level from RxInfo.*/
#define HDCP_RXINFO_GET_DEPTHLEVEL(__x__, __y__) \
					((__x__) = (((__y__) & 0x0E) >> 1))
/** Macro to get device count from RxInfo.*/
#define HDCP_RXINFO_GET_DEVICECNT(__x__, __y__, __z__) \
do { \
	(__x__) = (((__y__) & 0x01) << 4); \
	(__x__) = ((__x__) | (((__z__) & 0xf0) >> 4)); \
} while (0);

/** Macro to get maximum device exceeded from RxInfo.*/
#define HDCP_RXINFO_GET_DEVEXCEEDED(__x__, __y__) \
					((__x__) = (((__y__) & 0x08) >> 3))
/** Macro to get maximum cascade exceeded from RxInfo.*/
#define HDCP_RXINFO_GET_CASEXCEEDED(__x__, __y__) \
					((__x__) = (((__y__) & 0x04) >> 2))
/** Macro to get HDCP 2.0 Repeater downstream from RxInfo.*/
#define HDCP_RXINFO_GET_V20RPDOWN(__x__, __y__) \
					((__x__) = ((((__y__) & 0x02) >> 1)))
/** Macro to get HDCP 1.X device downstream from RxInfo.*/
#define HDCP_RXINFO_GET_V1XRPDOWN(__x__, __y__) \
					((__x__) = (((__y__) & 0x01)))

/** @} */
#endif

