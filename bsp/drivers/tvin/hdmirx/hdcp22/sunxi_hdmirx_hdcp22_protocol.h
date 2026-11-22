/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2024 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs hdmirx driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */
#ifndef _THDMIRX_HDCP22_PROTOCOL_H_
#define _THDMIRX_HDCP22_PROTOCOL_H_
#include "../sunxi_hdmirx_system.h"
#include "../hardware/sunxi_hdmirx_hw.h"

// Message Ids from HDCP Interface Independent Adaptation Specification
// Revision 2.0.
#define MOD_SIZE (1024 / 32)
#define HDCP21_VERSION 0x01
#define HDCP22_VERSION 0x02
#define SUPPORT_PRECOMPUTE_L 0x01
#define PROTOCOL_HDCP21_COMPLIANT 0x01
#define PROTOCOL_HDCP22_ONLY 0x02
#define PROTOCOL_HDMI_VESION 0x02

/**
 * Definitions for various sizes
 */
#define SESSIONKEY_SIZE (128 / 8)
#define MASTERKEY_SIZE (128 / 8)
#define KD_SIZE (256 / 8)
#define KH_SIZE (128 / 8)
#define CTR_SIZE (64 / 8)
#define DKEY_SIZE (128 / 8)
#define STREAM_CTR_SIZE (32 / 8)
#define AES_BLK_SIZE (256 / 8)

#define TX_CAP_SIZE (24 / 8)
#define RX_CAP_SIZE (24 / 8)
#define RTX_SIZE (64 / 8)
#define CERT_RX_SIZE (4176 / 8)
#define EKPUBKM_SIZE (1024 / 8)
#define EKHKM_SIZE (128 / 8)
#define M_SIZE (128 / 8)
#define RRX_SIZE (64 / 8)
#define H_SIZE (256 / 8)
#define RN_SIZE (64 / 8)
#define L_SIZE (256 / 8)
#define EDKEYKS_SIZE (128 / 8)
#define RIV_SIZE (64 / 8)
#define V_SIZE (256 / 8)
#define MAX_DEPTH (4)
#define MAX_DEVICECOUNT (31)
#define REPEATERAUTHLIST_BASE_SIZE (37)
#define RECEIVERID_SIZE (40 / 8)
#define MAX_PACKED_MSG_SIZE (CERT_RX_SIZE + RRX_SIZE + RX_CAP_SIZE + 1)
#define RXID_SIZE (40 / 8)
#define KPUBRX_SIZE (1048 / 8)
#define KPUBRX_P (512 / 8)
#define KPUBRX_Q (512 / 8)
#define KPUBRX_dP (512 / 8)
#define KPUBRX_dQ (512 / 8)
#define KPUBRX_qInv (512 / 8)
#define SEQ_NUM_V_SIZE (3)
#define SEQ_NUM_M_SIZE (3)
#define STREAMID_SIZE (16 / 8)
#define MAX_STREAMIDCOUNT (10)
#define MPRIME_SIZE (256 / 8)
#define REPEATERAUTHLIST_HDMI_BASE_SIZE (22)
#define MAX_REVOKE_IDS (4720)

#define CERT_RESERVED_SIZE (16 / 8)
#define CERT_SIGN_SIZE (3072 / 8)
#define LC128_SIZE (128 / 8)
#define KPRIVRX_SIZE (2560 / 8)

//customer hdcp22 key length
#define RXKEYCERT_SIZE 912
#define HDCP22_KEY_FUSE_DATA_SIZE 752

#define Digit08 8
#define Digit16 16
#define Digit32 32
#define Digit64 64
#define Digit128 128
#define Digit256 256
#define Digit512 512
#define Digit1024 1024
#define Digit1536 1536
#define Digit2048 2048
#define Digit4096 4096

/**
 * HDCP2 message sizes, used to verify that a full message has been received
 */
#define AKE_INIT_MSG_SIZE (64 / 8 + 1)
#define AKE_NO_STORED_EKM_SIZE (1024 / 8 + 1)
#define AKE_STORED_EKM_SIZE (128 / 8 + 128 / 8 + 1)
#define LC_INIT_SIZE (64 / 8 + 1)
#define SKE_SEND_EKS_SIZE (128 / 8 + 64 / 8 + 1)
#define AKE_SEND_CERT_SIZE (4176 / 8 + 2)
#define AKE_SEND_RRX_SIZE (64 / 8 + 1)
#define AKE_SEND_H_PRIME_SIZE (256 / 8 + 1)
#define AKE_SEND_PAIRING_INFO_SIZE (128 / 8 + 1)
#define AKE_SEND_L_PRIME_SIZE (256 / 8 + 1)
#define AKE_MSG_SEND_RRX_SIZE (RRX_SIZE + 1)
#define AKE_MSG_SEND_HPRIME_SIZE (H_SIZE + 1)
#define AKE_MSG_SEND_LPRIME_SIZE (L_SIZE + 1)
#define AKE_TRANSMITTER_INFO_SIZE (TRANINFO_SIZE + 1)
#define REP_AUTH_SEND_ACK_SIZE (128 / 8 + 1)

/* Define status codes */
typedef enum {
	HDCP_OK = 0,
	HDCP_ERROR,
	HDCP_BAD_STATE_ERROR,
	HDCP_UNPACK_ERROR,
	HDCP_NOT_CAPABLE
} HDCPStatus;

typedef enum {
	HDCP_NO_STORED_MODE = 0,
	HDCP_STORED_MODE,
	HDCP_NOT_CAPABLE_MODE
} HDCPStoredMode;

typedef enum {
	NULL_MSG = 1,
	AKE_INIT = 2,
	AKE_SEND_CERT = 3,
	AKE_NO_STORED_EKM = 4,
	AKE_STORED_EKM = 5,
	AKE_SEND_RRX = 6,
	AKE_SEND_H_PRIME = 7,
	AKE_SEND_PAIRING_INFO = 8,
	LC_INIT = 9,
	LC_SEND_L_PRIME = 10,
	SKE_SEND_EKS = 11,
	REP_AUTH_SEND_RXID_LIST = 12,
	RTT_READY,
	RTT_CHALLENGE,
	REP_AUTH_SEND_ACK,
	REP_AUTH_STREAM_MANAGE,
	REP_AUTH_STREAM_READY,
	RCVER_AUTH_STATUS,
	AKE_TRANSMITER_INFO,
	AKE_RECEIVER_INFO
} HDCPMsgId_t;

/**
 * Message handling function prototypes for HDCP2.
 *
 * The SPU-specific code will receive a message and immediately call
 * one function from this file. There should always be a 1-1 mapping between
 * CID_* values in commands.h and functions in this file. For example,
 * CID_GET_RRX calls hdcp2_GetrRx().
 *
 */
typedef struct {
	unsigned char receiverId[RXID_SIZE];
	unsigned char kpubRx[KPUBRX_SIZE];
	unsigned char protocol[CERT_RESERVED_SIZE];
	unsigned char certRx[CERT_SIGN_SIZE];
} H2_ReceiverCert;

typedef struct {
	unsigned char header[4];
	unsigned char lc[LC128_SIZE];
	unsigned char SHA_1_lc[20];
	unsigned char receiverId[RXID_SIZE];
	unsigned char kpubModule[128];
	unsigned char kpubE[3];
	unsigned char protocol[CERT_RESERVED_SIZE];
	unsigned char certRx[CERT_SIGN_SIZE];
	unsigned char kPrivRx[KPRIVRX_SIZE];
	unsigned char SHA_1[20];
	unsigned char Reserved[10];	//for byte alignment 902+10
} tRXKeyCert;

/**
 * Store the secrets read from flash.
 * This data is constant once loaded and
 * should not ever change.
 *
 * This structure is here so that main.c can access it. When
 * the XTASK starts up, a global variable, SerializationSecrets, of
 * this type, will be initialized with the values read from flash.
 *
 */
typedef struct _tagSerializationSecrets{
	unsigned char header[4];
	unsigned char lc[LC128_SIZE];
	H2_ReceiverCert rxPubKeyCert;
	unsigned char kPrivRx[KPRIVRX_SIZE];
} tSerializationSecrets;

typedef struct _tagPublicSecrets{
	unsigned char lc[LC128_SIZE];
	unsigned char certTx[CERT_SIGN_SIZE + 3];
} tPublicSecrets;

typedef struct _tagFuseHDCP22Key {
    tSerializationSecrets SerializationSecrets;  // VS IP used key format
    u8 FuseData[HDCP22_KEY_FUSE_DATA_SIZE];      // VS IP fuse key buf
    u8 HDCP22_Key_PKF[16];                       // the secret key used to decrypt hdcp22 raw key
    tRXKeyCert RXKeyCert;                        // customer raw key format
} FuseHDCP22Key_t;

//protocol handle API

typedef struct {
	unsigned char rtx[RTX_SIZE];
	unsigned char txMasterKey[MASTERKEY_SIZE];
	unsigned char rn[RN_SIZE];
	unsigned char riv[RIV_SIZE];
	unsigned char rRx[RRX_SIZE];

	unsigned char eKhKm[EKHKM_SIZE];
	unsigned char Kh[KH_SIZE];
	unsigned char masterKey[MASTERKEY_SIZE];
	unsigned char m[M_SIZE];
	unsigned char hPrime[H_SIZE];
	unsigned char Kd[KD_SIZE];

	/* AES related values */
	unsigned char rx_AESkey[SESSIONKEY_SIZE];
	unsigned char rx_rivNonce[RIV_SIZE];
	unsigned char rx_inputCtr[CTR_SIZE];
	unsigned char rx_p[LC128_SIZE];
	unsigned char vPrime[V_SIZE];
	unsigned char rxTxInfo[6];
	unsigned char seq_num_V[SEQ_NUM_V_SIZE];
	unsigned char seq_num_M[SEQ_NUM_M_SIZE];
	unsigned char mPrime[MPRIME_SIZE];
	unsigned char receiverId[RXID_SIZE];
	unsigned char protocolCompliant;
	unsigned char preComputeL;
	unsigned char protocolHDMI;

	/**
	* Secrets related to the session. Each new session
	* will reset these values.
	*/

	/**
	* Attached KSVs
	*/
	struct {
		uint8_t DeviceCount;
		uint8_t Depth;
		uint8_t DevicesExceeded;
		uint8_t DepthExceeded;
		uint8_t HDCP20DownStream;
		uint8_t HDCP1DownStream;
		uint8_t Ksvs[5 * MAX_DEVICECOUNT];
	} gKsvInfo;
	// this is for multi inst request.
	int inst;
} HDCPContext;

typedef enum _tagHDCP22_ErrorCode{
	HDCP22_NoError,
	HDCP22_MsgSize_Invalid,
	HDCP22_ParseMsg_AKE_Init_Fail,				//msg format error
	HDCP22_ParseMsg_AKE_No_Stored_Ekm_Error1,	//msg format error
	HDCP22_ParseMsg_AKE_No_Stored_Ekm_Error2,	//decrypto fail
	HDCP22_ParseMsg_AKE_Stored_Ekm_Error1,		//msg format error
	HDCP22_ParseMsg_AKE_Stored_Ekm_Error2,		//Compute_Kh fail
	HDCP22_ParseMsg_AKE_Stored_Ekm_Error3,		//Decrypt_EKhKm fail
	HDCP22_ParseMsg_AKE_Stored_Ekm_Error4,		//Compute_Kd fail
	HDCP22_ParseMsg_AKE_Stored_Ekm_Error5,		//Compute_Hprime fail
	HDCP22_ParseMsg_LC_Init_Error1,				//msg format error
	HDCP22_ParseMsg_SKESendEks_Error1,			//msg format error
} HDCP22_ErrorCode_e;

#pragma pack(1)
typedef struct _tagAKEInit_TxCap{
	u8 version;
	u8 TX_CAP_Mask[2];	//reserved
} AKEInit_TxCap_t;

typedef struct {
	u8 msg_id;
	u8 rTx[RTX_SIZE];
	AKEInit_TxCap_t TxCap;
} AKEInit_ParsePayLoad;

typedef struct _tagAKESendCertPayLoad{
	u8 msg_id;
	unsigned char Cert_rx[CERT_RX_SIZE];
	unsigned char rrx[RRX_SIZE];
	unsigned char rxCap[RX_CAP_SIZE];
} AKESendCertPayLoad_t;

typedef struct {
	u8 msg_id;
	unsigned char EKpub_Km[EKPUBKM_SIZE];
} AKENoStoredEkm_ParsePayLoad;

typedef struct {
	u8 msg_id;
	unsigned char EKh_Km[EKHKM_SIZE];
	unsigned char m[M_SIZE];
} AKEStoredEkm_ParsePayLoad;

typedef struct {
	u8 msg_id;
	unsigned char Hprime[H_SIZE];
} AKESendHprimePayLoad_t;

typedef struct {
	u8 msg_id;
	unsigned char Ekh_Km[EKHKM_SIZE];
} AKESendPairingInfoPayLoad_t;

typedef struct {
	u8 msg_id;
	unsigned char rn[RN_SIZE];
} LCInit_ParsePayLoad_t;

typedef struct {
	u8 msg_id;
	unsigned char Lprime[L_SIZE];
} LCSendLprimePayLoad_t;

typedef struct {
	u8 msg_id;
	unsigned char Edkey_Ks[EDKEYKS_SIZE];
	unsigned char riv[RIV_SIZE];

} SKESendEks_ParsePayLoad_t;

bool HdmiRx_HDCP22_ConfigHDCP22Key(void);
HDCP22_ErrorCode_e HDCP22_Protocol_ParseMsg_AKE_Init(u8 *pMsg, u32 Length, HDCPContext *pContext);
u32 HDCP22_Protocol_PreparePayload_AKE_Send_Cert(u8 *pMsg, HDCPContext *pContext);
HDCP22_ErrorCode_e HDCP22_Protocol_ParseMsg_AKE_No_Stored_Ekm(u8 *pMsg, u32 Length, HDCPContext *pContext);
u32 HDCP22_Protocol_PreparePayload_AKE_Send_H_Prime(u8 *pMsg, HDCPContext *pContext);
HDCP22_ErrorCode_e HDCP22_Protocol_ParseMsg_AKE_Stored_Ekm(u8 *pMsg, u32 Length, HDCPContext *pContext);
u32 HDCP22_Protocol_PreparePayload_AKE_Send_Pairing_Info(u8 *pMsg, HDCPContext *pContext);
HDCP22_ErrorCode_e HDCP22_Protocol_ParseMsg_LC_Init(u8 *pMsg, u32 Length, HDCPContext *pContext);
u32 HDCP22_Protocol_PreparePayload_LC_Send_L_Prime(u8 *pMsg, HDCPContext *pContext);
HDCP22_ErrorCode_e HDCP22_Protocol_ParseMsg_SKE_SEND_EKS(u8 *pMsg, u32 Length, HDCPContext *pContext);


#endif /* _THDMIRX_HDCP22_PROTOCOL_H_ */
