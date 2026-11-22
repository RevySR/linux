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
#include <linux/random.h>
#include "sunxi_hdmirx_hdcp22_crypto.h"
#include "sunxi_hdmirx_hdcp22_bigdigits.h"
#include "sunxi_hdmirx_hdcp22_protocol.h"
#include "../hardware/sunxi_hdmirx_hw.h"
#include "../sunxi_hdmirx_define.h"

static const unsigned char KeyData[] = {
	0x00, 0x00, 0x00, 0x02, 0xb5, 0xd8, 0xe9, 0xab, 0x5f, 0x8a, 0xfe, 0xca, 0x38, 0x55, 0xb1, 0xa5,
	0x1e, 0xc9, 0xbc, 0x0f, 0x38, 0xed, 0x6e, 0xd4, 0xfe, 0x89, 0x63, 0x93, 0x61, 0x28, 0x26, 0x58,
	0x1f, 0x9d, 0x6e, 0x1a, 0xd5, 0x96, 0xc0, 0x8b, 0x83, 0xc6, 0x07, 0x3c, 0x5f, 0xe1, 0xc8, 0xef,
	0x74, 0x21, 0xd6, 0x24, 0x1e, 0xe4, 0xc5, 0xad, 0x9b, 0x93, 0xb8, 0xe2, 0xd4, 0x40, 0xce, 0xc6,
	0xbd, 0x49, 0xc5, 0xd3, 0x68, 0xda, 0xa4, 0x14, 0xd9, 0x27, 0x15, 0xe6, 0xe9, 0x0e, 0x28, 0xe9,
	0xab, 0xab, 0xb3, 0x4a, 0x95, 0x34, 0xe2, 0x43, 0x66, 0x27, 0x7d, 0x3f, 0x42, 0x09, 0x62, 0xda,
	0x84, 0x8a, 0x77, 0x51, 0xf3, 0xe6, 0xd8, 0xbc, 0xb4, 0x07, 0x66, 0xb8, 0xf4, 0x58, 0x40, 0xff,
	0x0f, 0x33, 0x81, 0x6a, 0x0c, 0x5e, 0x11, 0x6a, 0x34, 0xd7, 0xb7, 0xae, 0xa8, 0x98, 0x2e, 0x48,
	0xa3, 0xf5, 0xaf, 0x97, 0x2a, 0x85, 0xe0, 0x01, 0x01, 0x0a, 0x31, 0xb8, 0x3c, 0x61, 0x7c, 0x9c,
	0x3b, 0xb7, 0x7e, 0x3e, 0x10, 0x8f, 0x4e, 0xfe, 0x92, 0xf0, 0x60, 0xbf, 0x24, 0xd5, 0x45, 0x24,
	0x0b, 0x5b, 0x8f, 0x9e, 0x76, 0x64, 0xb4, 0x56, 0x5b, 0xe6, 0xdb, 0xe2, 0x69, 0x01, 0x00, 0x01,
	0x10, 0x00, 0x72, 0x85, 0xe7, 0xb6, 0xc6, 0x0c, 0xff, 0x73, 0x06, 0x9d, 0xc7, 0xa4, 0x95, 0x79,
	0xe4, 0x71, 0xeb, 0xe0, 0x97, 0xbe, 0x3a, 0x6a, 0x17, 0x64, 0xd6, 0xc5, 0xf1, 0x7f, 0x85, 0x70,
	0x2a, 0xb9, 0xc9, 0x3c, 0x3e, 0xd1, 0x18, 0x38, 0x05, 0xa7, 0x43, 0x34, 0x4a, 0xed, 0xa8, 0xf2,
	0x54, 0x6d, 0xe6, 0x7f, 0x72, 0x68, 0x8a, 0x53, 0xb4, 0xb8, 0x0a, 0x96, 0xc9, 0x51, 0xc7, 0x1e,
	0xf8, 0x1d, 0x87, 0x4d, 0xdf, 0xf8, 0xef, 0xad, 0x70, 0xc4, 0x0c, 0xe4, 0xab, 0x70, 0xa1, 0xcd,
	0xa7, 0x2c, 0x60, 0x08, 0xb6, 0x2b, 0xec, 0x4d, 0x9d, 0xb3, 0xb0, 0xb7, 0x79, 0xdf, 0xcc, 0x8b,
	0x95, 0xb2, 0x9c, 0xf4, 0xe9, 0x93, 0x77, 0xd1, 0xcf, 0x67, 0x32, 0x97, 0x12, 0x4d, 0x0c, 0xf4,
	0x49, 0xf6, 0x5b, 0x47, 0x82, 0x63, 0x74, 0x39, 0x23, 0xb4, 0xbd, 0x21, 0xcf, 0x51, 0xb5, 0xa8,
	0xa0, 0x99, 0x41, 0x5b, 0x88, 0x41, 0xca, 0x91, 0x4f, 0x4f, 0x11, 0x1b, 0x94, 0x8d, 0x4f, 0x02,
	0x21, 0xde, 0xb7, 0xab, 0xe1, 0xc6, 0x10, 0xeb, 0x94, 0x01, 0x03, 0x97, 0x94, 0x91, 0x9c, 0x15,
	0xaa, 0x6c, 0xe0, 0x18, 0x44, 0x30, 0x8b, 0xff, 0xf9, 0x6d, 0xad, 0x85, 0x5b, 0x38, 0x14, 0x3c,
	0xd4, 0x66, 0x85, 0x93, 0x80, 0xd8, 0xc1, 0xe0, 0x60, 0xc8, 0xdb, 0xc0, 0x26, 0x6e, 0x71, 0x49,
	0x74, 0xa6, 0x97, 0x84, 0x3f, 0x31, 0x3f, 0x22, 0xaa, 0xf9, 0x85, 0x5b, 0xcc, 0x39, 0x7e, 0xe3,
	0x23, 0xc5, 0x24, 0x63, 0x4f, 0xde, 0x5e, 0x14, 0xd2, 0x6c, 0xb7, 0x98, 0x45, 0xfc, 0x38, 0xb6,
	0xf9, 0xdd, 0x8c, 0xc7, 0x2a, 0x95, 0x2f, 0xf3, 0x05, 0xdf, 0x83, 0x32, 0x97, 0x2d, 0x30, 0xfc,
	0xb8, 0xba, 0x67, 0xe0, 0x5d, 0xf3, 0x89, 0x54, 0x4f, 0xee, 0x68, 0x13, 0xb1, 0x8e, 0xec, 0x86,
	0x6b, 0x20, 0xae, 0xed, 0x4b, 0x93, 0x22, 0x31, 0x58, 0x33, 0x8b, 0xbb, 0xee, 0xee, 0x35, 0x78,
	0x71, 0x21, 0xa9, 0x9b, 0x0b, 0x40, 0x3b, 0x7c, 0xc7, 0x63, 0x67, 0x4b, 0x82, 0x42, 0x14, 0x37,
	0x07, 0xf9, 0x6e, 0x8f, 0x00, 0x78, 0x46, 0x46, 0x8c, 0x7e, 0xa7, 0x9c, 0xc7, 0x70, 0x30, 0xff,
	0x3b, 0x6b, 0x61, 0xe6, 0xcd, 0x56, 0xd3, 0x21, 0x14, 0x77, 0xb2, 0x5b, 0x38, 0x61, 0x1e, 0x7c,
	0x9a, 0xfd, 0xa7, 0xdd, 0x98, 0xd1, 0xe5, 0xda, 0x6a, 0x15, 0xcc, 0x3f, 0x8e, 0x46, 0x98, 0x96,
	0x57, 0x5f, 0xb0, 0xfb, 0x2d, 0x71, 0x48, 0x20, 0x0a, 0x0f, 0x1c, 0x4f, 0x1d, 0x6e, 0x8c, 0x78,
	0x17, 0x96, 0x7c, 0xbb, 0xcf, 0xbf, 0x61, 0xe7, 0x63, 0x98, 0x0d, 0xc3, 0x7a, 0x06, 0x3f, 0xdf,
	0x13, 0x21, 0x58, 0x71, 0xea, 0x4b, 0x02, 0x56, 0x93, 0xe6, 0x44, 0x82, 0x69, 0x83, 0x67, 0x3a,
	0x5d, 0x20, 0xfe, 0xf6, 0xdf, 0x2c, 0x67, 0x9a, 0x36, 0xf7, 0x9f, 0xbf, 0x36, 0x80, 0x48, 0xb3,
	0xf3, 0xfc, 0xa0, 0x2c, 0x6e, 0xc4, 0x5b, 0xce, 0xbe, 0x72, 0x6d, 0x23, 0xf7, 0xf3, 0x3d, 0x68,
	0x2e, 0x17, 0x0e, 0x0e, 0x4a, 0xdc, 0x40, 0xa3, 0x09, 0x33, 0x12, 0x4a, 0xff, 0x6e, 0x85, 0xce,
	0xf8, 0x54, 0x80, 0x8b, 0xbf, 0xd0, 0x29, 0xc3, 0x37, 0xf8, 0x04, 0x44, 0x7d, 0x1d, 0x5f, 0x05,
	0x67, 0x73, 0xe2, 0xb3, 0xb8, 0x90, 0x07, 0x15, 0x71, 0x6d, 0xaf, 0xf6, 0x2c, 0x49, 0x84, 0xcb,
	0x91, 0x96, 0xc4, 0xb8, 0xb7, 0x8d, 0x08, 0x9a, 0x70, 0xc8, 0xda, 0xf6, 0xa6, 0x03, 0xd9, 0xef,
	0x9d, 0x82, 0x30, 0x48, 0x74, 0x00, 0x6f, 0xd9, 0x62, 0x43, 0x1b, 0xeb, 0x84, 0x34, 0xdc, 0xda,
	0xe8, 0xbe, 0xeb, 0x27, 0x62, 0xf0, 0xcb, 0xeb, 0xd9, 0xff, 0x75, 0x10, 0xe2, 0x1a, 0x5f, 0x93,
	0xff, 0xb3, 0x3c, 0xaf, 0xa8, 0x19, 0x1a, 0xa3, 0xc3, 0x37, 0x97, 0x67, 0x5c, 0xe2, 0x95, 0xeb,
	0x77, 0x44, 0x87, 0x1f, 0x6c, 0x52, 0x02, 0x84, 0x28, 0x22, 0x76, 0x45, 0xdc, 0x6b, 0xa2, 0x0f,
	0x1d, 0x01, 0x51, 0xd0, 0x27, 0x13, 0x5b, 0xb3, 0x32, 0xaa, 0x5c, 0x4d, 0x4b, 0x95, 0x13, 0xf6,
	0x5a, 0x77, 0x4a, 0x8d, 0x78, 0xdf, 0x64, 0x41, 0x5a, 0x1e, 0x07, 0x6e, 0x01, 0xd5, 0xae, 0xdb,
	0x4b, 0x6f, 0x26, 0xd5, 0xf8, 0xe9, 0x1b, 0x7d, 0x8d, 0xe7, 0xe7, 0x7b, 0xf9, 0x8c, 0x42, 0xa6,
	0x88, 0xf3, 0x56, 0x11, 0xfa, 0xc7, 0xbb, 0x50, 0x91, 0xbf, 0xa6, 0xdb, 0x18, 0x07, 0x92, 0xdf,
	0x1c, 0x91, 0x7f, 0xe9, 0xf9, 0x8d, 0x55, 0x9b, 0xdc, 0xdc, 0x78, 0x3c, 0xf9, 0x72, 0x00, 0xdf,
	0xb3, 0x7d, 0x79, 0x55, 0x4e, 0xfa, 0xc7, 0x44, 0x49, 0x1d, 0x1d, 0x15, 0xde, 0x55, 0xfc, 0x47,
	0xa3, 0x47, 0x93, 0xb4, 0x12, 0x7d, 0x77, 0xb5, 0xde, 0x16, 0x95, 0x0a, 0xa4, 0xca, 0x85, 0xe4,
	0xba, 0xdb, 0xa7, 0xdd, 0xeb, 0xcb, 0xee, 0x2c, 0xf9, 0x2a, 0x49, 0x50, 0xbe, 0xcb, 0xb1, 0x59,
	0xe8, 0x23, 0x62, 0x05, 0xfa, 0x6e, 0x1b, 0xe1, 0x1e, 0xa5, 0x71, 0x7c, 0xe7, 0x72, 0xb8, 0x92,
	0xc3, 0xd9, 0xf5, 0x0c, 0x5e, 0x8f, 0xcb, 0x15, 0xa7, 0xbf, 0x25, 0xab, 0x9b, 0xaa, 0x0e, 0x50,
	0x04, 0xa7, 0x31, 0x90, 0xdd, 0xaf, 0xd7, 0x92, 0xcf, 0xa8, 0xa8, 0xfe, 0x1c, 0x74, 0x34, 0x5d,
	0x9e, 0xcb, 0xb8, 0x51, 0x77, 0xa6, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
};

FuseHDCP22Key_t FuseHDCP22Key;

tSerializationSecrets *HdmiRx_HDCP22_GetSerializationSecrets(void)
{
	return &FuseHDCP22Key.SerializationSecrets;
}

HDCPStatus spu_load_from_flash(tSerializationSecrets *pSerializationSecrets, unsigned char *uFuseData, uint32_t uFuseDataSize)
{
	uint32_t size;
	uint32_t data_index = 0;
	int i;
	u32 keypub[MOD_SIZE];
	u32 keyP[MOD_SIZE / 2];
	u32 keyQ[MOD_SIZE / 2];
	char p[MOD_SIZE * 2];
	char kpubRx[MOD_SIZE * 4];
	char temp;

	if (uFuseData) {
		// just check key header format
		if (0 == (uFuseData[0] | uFuseData[1] | uFuseData[2] | uFuseData[3])) {
			return HDCP_ERROR;
		}
	}
	memset(pSerializationSecrets, 0, sizeof(tSerializationSecrets));

	size = sizeof(pSerializationSecrets->header);
	memcpy(pSerializationSecrets->header, uFuseData, size);
	data_index += size;

	size = sizeof(pSerializationSecrets->lc);
	memcpy(pSerializationSecrets->lc, uFuseData + data_index, size);
	data_index += size;

	data_index += 4;  // 4 bytes ECC

	size = sizeof(pSerializationSecrets->rxPubKeyCert.receiverId);
	memcpy(pSerializationSecrets->rxPubKeyCert.receiverId, uFuseData + data_index, size);
	data_index += size;

	//memcpy(&pSerializationSecrets->rxPubKeyCert.kpubRx[128], uFuseData + data_index, 3);
	data_index += 3;
	size = sizeof(pSerializationSecrets->rxPubKeyCert.protocol);
	memcpy(pSerializationSecrets->rxPubKeyCert.protocol, uFuseData + data_index, size);
	data_index += size;

	size = sizeof(pSerializationSecrets->rxPubKeyCert.certRx);
	memcpy(pSerializationSecrets->rxPubKeyCert.certRx, uFuseData + data_index, size);
	data_index += size;

	size = sizeof(pSerializationSecrets->kPrivRx);
	memcpy(pSerializationSecrets->kPrivRx, uFuseData + data_index, size);
	data_index += size;

	memcpy(p, pSerializationSecrets->kPrivRx, MOD_SIZE * 2);
	for (i = 0; i < MOD_SIZE; i++) { // change endian
		temp = p[i];
		p[i] = p[MOD_SIZE * 2 - i - 1];
		p[MOD_SIZE * 2 - i - 1] = temp;
	}
	memcpy(keyP, p, MOD_SIZE * 2);
	memcpy(p, pSerializationSecrets->kPrivRx + KPUBRX_P, MOD_SIZE * 2);
	for (i = 0; i < MOD_SIZE; i++) {
		temp = p[i];
		p[i] = p[MOD_SIZE * 2 - i - 1];
		p[MOD_SIZE * 2 - i - 1] = temp;
	}
	memcpy(keyQ, p, MOD_SIZE * 2);

	mp_multiply(keypub, keyP, keyQ, MOD_SIZE / 2);

	memcpy(kpubRx, keypub, MOD_SIZE * 4);
	for (i = 0; i < MOD_SIZE * 2; i++) { // change endian to key format
		temp = kpubRx[i];
		kpubRx[i] = kpubRx[MOD_SIZE * 4 - i - 1];
		kpubRx[MOD_SIZE * 4 - i - 1] = temp;
	}

	memcpy(&pSerializationSecrets->rxPubKeyCert.kpubRx, kpubRx, MOD_SIZE * 4);

	hdcp_info("header");
	hexdump(pSerializationSecrets->header, 4);

	hdcp_info("lc");
	hexdump(pSerializationSecrets->lc, 16);

	hdcp_info("rxPubKeyCert");
	hexdump(&pSerializationSecrets->rxPubKeyCert, sizeof(pSerializationSecrets->rxPubKeyCert));

	hdcp_info("kPrivRx");
	hexdump(pSerializationSecrets->header, 320);

	return HDCP_OK;

}

bool HdmiRx_HDCP22_ConfigHDCP22Key(void)
{
	u8 *pFuseKey;
	int offset;

	hdcp_info("HdmiRx_HDCP22_ConfigHDCP22Key");
	memcpy((u8 *)&FuseHDCP22Key.RXKeyCert, KeyData, RXKEYCERT_SIZE);

	// config VS fuse key format, 912 byte convert to 752
	pFuseKey = &FuseHDCP22Key.FuseData[0];
	offset = 0;
	memcpy(pFuseKey, &FuseHDCP22Key.RXKeyCert, 4 + LC128_SIZE + 4);
	offset += 4 + LC128_SIZE + 4;
	memcpy(pFuseKey + offset, FuseHDCP22Key.RXKeyCert.receiverId, RXID_SIZE);
	offset += RXID_SIZE;
	memcpy(pFuseKey + offset, FuseHDCP22Key.RXKeyCert.kpubE, 3);
	offset += 3;
	memcpy(pFuseKey + offset, FuseHDCP22Key.RXKeyCert.protocol, CERT_RESERVED_SIZE);
	offset += CERT_RESERVED_SIZE;
	memcpy(pFuseKey + offset, FuseHDCP22Key.RXKeyCert.certRx, CERT_SIGN_SIZE);
	offset += CERT_SIGN_SIZE;
	memcpy(pFuseKey + offset, &FuseHDCP22Key.RXKeyCert.kPrivRx, KPRIVRX_SIZE);
	offset += KPRIVRX_SIZE;
	memcpy(pFuseKey + offset, &FuseHDCP22Key.RXKeyCert.SHA_1, 4);
	offset += 4;
	memcpy(pFuseKey + offset, &FuseHDCP22Key.RXKeyCert.Reserved, 10);

#if 1
	hdcp_info("test hdcp22 Fuse key pFuseKey:");
	hexdump(pFuseKey, HDCP22_KEY_FUSE_DATA_SIZE);

	hdcp_info("FuseHDCP22Key.RXKeyCert.kPrivRx:");
	hexdump(FuseHDCP22Key.RXKeyCert.kPrivRx, KPRIVRX_SIZE);
#endif

	spu_load_from_flash(&FuseHDCP22Key.SerializationSecrets, FuseHDCP22Key.FuseData, HDCP22_KEY_FUSE_DATA_SIZE);
	return true;
}

HDCP22_ErrorCode_e HDCP22_Protocol_ParseMsg_AKE_Init(u8 *pMsg, u32 Length, HDCPContext *pContext)
{
	HDCP22_ErrorCode_e rc;
	AKEInit_ParsePayLoad *pPayload;
	//const char *hexString = "02f4296625fde9622a";
	//hexStringToByteArray(hexString, (unsigned char *)pMsg);
	rc = HDCP22_NoError;
#if 1
	pPayload = (AKEInit_ParsePayLoad *)pMsg;
	// check msg_id and length
	if ((*pMsg != AKE_INIT) || (Length < (RTX_SIZE + 1))) {
		hdmirx_err("Message received is not AKE_INIT!");
		return HDCP22_ParseMsg_AKE_Init_Fail;
	}

	// HDCPContext
	memcpy(pContext->rtx, pPayload->rTx, RTX_SIZE);
	pContext->rxTxInfo[3] = pPayload->TxCap.version;
	pContext->rxTxInfo[4] = pPayload->TxCap.TX_CAP_Mask[0];
	pContext->rxTxInfo[5] = pPayload->TxCap.TX_CAP_Mask[1];
	//pContext->rxTxInfo[3] = 0x2;
	//pContext->rxTxInfo[4] = 0x0;
	//pContext->rxTxInfo[5] = 0x0;
	pContext->protocolHDMI = PROTOCOL_HDMI_VESION;
	if (pPayload->TxCap.TX_CAP_Mask[1] != 0) {
		pContext->preComputeL = SUPPORT_PRECOMPUTE_L;
	}
	pContext->protocolCompliant = PROTOCOL_HDCP22_ONLY;
#endif
	return rc;
}

u32 HDCP22_Protocol_PreparePayload_AKE_Send_Cert(u8 *pMsg, HDCPContext *pContext)
{
	u32 payload_size = 0;
	u32 rRx[2];
	AKESendCertPayLoad_t *pAKESendCertPayLoad = (AKESendCertPayLoad_t *)pMsg;
	tSerializationSecrets *ptSerializationSecrets = HdmiRx_HDCP22_GetSerializationSecrets();
	// prepare payload
	memcpy(pAKESendCertPayLoad->Cert_rx, &(ptSerializationSecrets->rxPubKeyCert), sizeof(H2_ReceiverCert));
	rRx[0] = get_random_u32();
	rRx[1] = get_random_u32();
	memcpy(pAKESendCertPayLoad->rrx, rRx, RRX_SIZE);
	pAKESendCertPayLoad->rxCap[0] = HDCP22_VERSION;
	pAKESendCertPayLoad->rxCap[1] = 0x0;
	pAKESendCertPayLoad->rxCap[2] = 0;
	pAKESendCertPayLoad->msg_id = AKE_SEND_CERT;
	payload_size = sizeof(AKESendCertPayLoad_t);
	// HDCPContext
	memcpy(pContext->rRx, rRx, RRX_SIZE);
	//memcpy(pContext->rRx, (uint8_t[]){0xfb, 0x54, 0x9b, 0x32, 0x38, 0xc0, 0x1f, 0x38}, RRX_SIZE);
	pContext->rxTxInfo[0] = pAKESendCertPayLoad->rxCap[0];
	pContext->rxTxInfo[1] = pAKESendCertPayLoad->rxCap[1];
	pContext->rxTxInfo[2] = pAKESendCertPayLoad->rxCap[2];

	return payload_size;
}

HDCP22_ErrorCode_e HDCP22_Protocol_ParseMsg_AKE_No_Stored_Ekm(u8 *pMsg, u32 Length, HDCPContext *pContext)
{
	HDCP22_ErrorCode_e rc = HDCP22_NoError;

	AKENoStoredEkm_ParsePayLoad *pPayLoad = (AKENoStoredEkm_ParsePayLoad *)pMsg;
	tSerializationSecrets *ptSerializationSecrets = HdmiRx_HDCP22_GetSerializationSecrets();

	if ((*pMsg != AKE_NO_STORED_EKM) || (Length < (EKPUBKM_SIZE + 1))) {
		return HDCP22_ParseMsg_AKE_No_Stored_Ekm_Error1;
	}

	/** Generate masterKey */

	/** Here, the decryption can fail if the message is bad, so the return
	* value should be checked.
	*/
	//const char *hexString = "96c3c78fa2dce56b2f4798d85a17b82806f161831326f1b2e7e55c0afc125d8c6d7ed238266330ef5893eb895b8be53e333d37a0b25e7920bd398f64acb0a60261af1087c6e586cdbfc5158b4eaa0b5c0f3599234025d06fc04c44f8378a4a55c25aa5e3f483eff7722de28dad4be8c506c2ba6f839bf7fb732811bb5ca40906";
	//hexStringToByteArray(hexString, pPayLoad->EKpub_Km);

	if (Decrypt_EKpubKm_kPrivRx(ptSerializationSecrets->kPrivRx, pContext->masterKey, pPayLoad->EKpub_Km)) {
		return HDCP22_ParseMsg_AKE_No_Stored_Ekm_Error2;
	}

	hdcp_info("pContext->masterKey :");
	hexdump(pContext->masterKey, MASTERKEY_SIZE);
#if 1

	/** Generate Kd = dKey0 || dKey1 */

	/** The only possible failures are:
	* A NULL pointer passed in (not possible here)
	* AES decryption fails because length is wrong (not possible here)
	* Hence, return value checking is not done here.
	*/
	if (pContext->protocolCompliant == PROTOCOL_HDCP22_ONLY) {
		hdcp_info("pContext->rRx :");
		hexdump(pContext->rRx, 8);
		hdcp_info("pContext->rn :");
		hexdump(pContext->rn, 8);
		hdcp_info("pContext->rtx :");
		hexdump(pContext->rtx, 8);
		hdcp_info("pContext->rxTxInfo :");
		hexdump(pContext->rxTxInfo, 6);
		if (Compute_Kd(pContext->rRx, pContext->masterKey, pContext->rn, pContext->rtx, pContext->Kd)) {
			return HDCP22_ParseMsg_AKE_Stored_Ekm_Error4;
		}

		/** Compute HPrime from Kd, RTX, and Repeater */
		if (Compute_Hprime(pContext->Kd, pContext->rtx, 0, pContext->hPrime, pContext->rxTxInfo)) {
			return HDCP22_ParseMsg_AKE_Stored_Ekm_Error5;
		}
	} else {
		if (Compute_Kd(NULL, pContext->masterKey, pContext->rn, pContext->rtx, pContext->Kd)) {
			return HDCP22_ParseMsg_AKE_Stored_Ekm_Error4;
		}

		/** Compute HPrime from Kd, RTX, and Repeater */
		if (Compute_Hprime(pContext->Kd, pContext->rtx, 0, pContext->hPrime, NULL)) {
			return HDCP22_ParseMsg_AKE_Stored_Ekm_Error5;
		}
	}
#endif

	hdcp_info("pContext->Kd :");
	hexdump(pContext->Kd, KD_SIZE);

	hdcp_info("pContext->hPrime :");
	hexdump(pContext->hPrime, KH_SIZE);

	return rc;
}

u32 HDCP22_Protocol_PreparePayload_AKE_Send_H_Prime(u8 *pMsg, HDCPContext *pContext)
{
	u32 payload_size = 0;
#if 1
	AKESendHprimePayLoad_t *pPayLoad = (AKESendHprimePayLoad_t *)pMsg;
	pPayLoad->msg_id = AKE_SEND_H_PRIME;
	memcpy(pPayLoad->Hprime, pContext->hPrime, H_SIZE);
	payload_size = sizeof(AKESendHprimePayLoad_t);
#endif
	return payload_size;
}

HDCP22_ErrorCode_e HDCP22_Protocol_ParseMsg_AKE_Stored_Ekm(u8 *pMsg, u32 Length, HDCPContext *pContext)
{
#if 1
	uint8_t Kh_temp[H_SIZE];
	uint8_t Km_temp[MASTERKEY_SIZE];
	AKEStoredEkm_ParsePayLoad *pPayLoad = (AKEStoredEkm_ParsePayLoad *)pMsg;
	tSerializationSecrets *ptSerializationSecrets = HdmiRx_HDCP22_GetSerializationSecrets();
	if ((*pMsg != AKE_STORED_EKM) || (Length < (EKHKM_SIZE + M_SIZE + 1))) {
		return HDCP22_ParseMsg_AKE_Stored_Ekm_Error1;
	}

	/** Compute Kh */
	if (Compute_Kh(ptSerializationSecrets->kPrivRx, KPRIVRX_SIZE, Kh_temp)) {
		return HDCP22_ParseMsg_AKE_Stored_Ekm_Error2;
	}
	/** SessionSecrets.Kh is actually the upper half of the computed Kh */
	memcpy(pContext->Kh, Kh_temp + KH_SIZE, KH_SIZE);

	memcpy(pContext->eKhKm, pPayLoad->EKh_Km, EKHKM_SIZE);

	memcpy(pContext->m, pPayLoad->m, M_SIZE);

	/** Compute Km */
	if (Decrypt_EKhKm(pContext->Kh, pContext->eKhKm, EKHKM_SIZE, Km_temp, pContext->m)) {
		return HDCP22_ParseMsg_AKE_Stored_Ekm_Error3;
	}

	memcpy(pContext->masterKey, Km_temp, MASTERKEY_SIZE);

	if (pContext->protocolCompliant == PROTOCOL_HDCP22_ONLY) {
		/** Compute Kd */
		if (Compute_Kd(pContext->rRx, pContext->masterKey, pContext->rn, pContext->rtx, pContext->Kd)) {
			return HDCP22_ParseMsg_AKE_Stored_Ekm_Error4;
		}

		/** Compute HPrime */
		if (Compute_Hprime(pContext->Kd, pContext->rtx, 0, pContext->hPrime, pContext->rxTxInfo)) {
			return HDCP22_ParseMsg_AKE_Stored_Ekm_Error5;
		}
	} else {
		/** Compute Kd */
		if (Compute_Kd(NULL, pContext->masterKey, pContext->rn, pContext->rtx, pContext->Kd)) {
			return HDCP22_ParseMsg_AKE_Stored_Ekm_Error4;
		}

		/** Compute HPrime */
		if (Compute_Hprime(pContext->Kd, pContext->rtx, 0, pContext->hPrime, NULL)) {
			return HDCP22_ParseMsg_AKE_Stored_Ekm_Error5;
		}
	}
#endif

	return HDCP22_NoError;
}

u32 HDCP22_Protocol_PreparePayload_AKE_Send_Pairing_Info(u8 *pMsg, HDCPContext *pContext)
{
	u32 payload_size = 0;
	#if 1
	AKESendPairingInfoPayLoad_t *pPayLoad = (AKESendPairingInfoPayLoad_t *)pMsg;
	tSerializationSecrets *ptSerializationSecrets = HdmiRx_HDCP22_GetSerializationSecrets();
	uint8_t Kh_temp[H_SIZE];

	/** Compute Kh */
	Compute_Kh(ptSerializationSecrets->kPrivRx, KPRIVRX_SIZE, Kh_temp);

	/** SessionSecrets.Kh is actually only half of the results from Compute_Kh() */
	memcpy(pContext->Kh, Kh_temp + KH_SIZE, KH_SIZE);
	memset(pContext->m, 0, sizeof(pContext->m));
	memcpy(pContext->m, pContext->rtx, sizeof(pContext->rtx));
	memcpy(&pContext->m[RTX_SIZE], pContext->rRx, sizeof(pContext->rRx));

	Compute_EKhKm(pContext->Kh, pContext->masterKey, pContext->m, pPayLoad->Ekh_Km);
	memcpy(pContext->eKhKm, pPayLoad->Ekh_Km, EKHKM_SIZE);
	pPayLoad->msg_id = AKE_SEND_PAIRING_INFO;
	payload_size = sizeof(AKESendPairingInfoPayLoad_t);
	#endif
	return payload_size;
}

HDCP22_ErrorCode_e HDCP22_Protocol_ParseMsg_LC_Init(u8 *pMsg, u32 Length, HDCPContext *pContext)
{
	HDCP22_ErrorCode_e rc = HDCP22_NoError;
	#if 1
	LCInit_ParsePayLoad_t *pPayLoad = (LCInit_ParsePayLoad_t *)pMsg;
	// tSerializationSecrets *ptSerializationSecrets = HdmiRx_HDCP22_GetSerializationSecrets();
	if ((*pMsg != LC_INIT) || (Length < (RN_SIZE + 1))) {
		return HDCP22_ParseMsg_LC_Init_Error1;
	}
	memcpy(pContext->rn, pPayLoad->rn, RN_SIZE);
	#endif
	return rc;
}

u32 HDCP22_Protocol_PreparePayload_LC_Send_L_Prime(u8 *pMsg, HDCPContext *pContext)
{
	u32 payload_size = 0;
	#if 1
	LCSendLprimePayLoad_t *pPayLoad = (LCSendLprimePayLoad_t *)pMsg;
	// tSerializationSecrets *ptSerializationSecrets = HdmiRx_HDCP22_GetSerializationSecrets();
	if (pContext->preComputeL) {
		/** Pack the message for transmission */
		pMsg[0] = 13;

		/** Signal that a message is waiting */
		payload_size = 1;
	} else {
		/** Copy Lprime into the outgoing message */
		if (Compute_Lprime(pContext->Kd, pContext->rRx, pContext->rn, pPayLoad->Lprime, pContext->preComputeL)) {
			return 0;
		}

		/** Pack the message for transmission */
		pPayLoad->msg_id = LC_SEND_L_PRIME;
		payload_size = sizeof(LCSendLprimePayLoad_t);
	}
	#endif
	return payload_size;
}

HDCP22_ErrorCode_e HDCP22_Protocol_ParseMsg_SKE_SEND_EKS(u8 *pMsg, u32 Length, HDCPContext *pContext)
{
	uint8_t dKey2[DKEY_SIZE];
	uint8_t sessionKey[SESSIONKEY_SIZE];  // 128 bit Ks
	uint8_t AESKey[SESSIONKEY_SIZE];      // 128 bit Ks
	uint8_t Ctr2[8] = {0, 0, 0, 0, 0, 0, 0, 2};
	#if 1
	SKESendEks_ParsePayLoad_t *pPayLoad = (SKESendEks_ParsePayLoad_t *)pMsg;
	tSerializationSecrets *ptSerializationSecrets = HdmiRx_HDCP22_GetSerializationSecrets();
	if ((*pMsg != SKE_SEND_EKS) || (Length < (EDKEYKS_SIZE + RIV_SIZE + 1)))
		return HDCP22_ParseMsg_SKESendEks_Error1;

	/** Compute dKey2 */
	if (pContext->protocolCompliant == PROTOCOL_HDCP22_ONLY)
		Compute_dKey(pContext->rRx, pContext->masterKey, pContext->rn, pContext->rtx, Ctr2, dKey2, DKEY_SIZE);
	else
		Compute_dKey(NULL, pContext->masterKey, pContext->rn, pContext->rtx, Ctr2, dKey2, DKEY_SIZE);

	/** Compute Session Key */
	Compute_Eks(pPayLoad->Edkey_Ks, dKey2, pContext->rRx, sessionKey);

	crypt_xor(sessionKey, ptSerializationSecrets->lc, AESKey, sizeof(AESKey));

	/*
	* Save this to SessionSecrets for decrypting video stream
	*/
	memcpy(pContext->rx_AESkey, AESKey, sizeof(AESKey));

	/*
	* Write over the local copy of the session key and flush the D-Cache to
	* make sure the session key is no longer in local RAM.
	*/
	memset(sessionKey, 0, sizeof(sessionKey));
	memset(sessionKey, 0, sizeof(AESKey));
	// copy riv
	memcpy(pContext->riv, pPayLoad->riv, sizeof(pContext->riv));
	memcpy(pContext->rx_rivNonce, pPayLoad->riv, sizeof(pContext->riv));
#endif

	return HDCP22_NoError;
}

