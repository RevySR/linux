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

#include <crypto/aes.h>
#include <crypto/skcipher.h>
#include <crypto/sha2.h>
#include <crypto/sha256_base.h>
#include <linux/types.h>
#include <crypto/hash.h>
#include <linux/crypto.h>
#include <crypto/aes.h>
#include <linux/err.h>
#include "sunxi_hdmirx_hdcp22_crypto.h"
#include "sunxi_hdmirx_hdcp22_bigdigits.h"
#include "sunxi_hdmirx_hdcp22_protocol.h"
#include "../include/display_datatype.h"
#include "../sunxi_hdmirx_define.h"

#define H2DBGLOG(arg)  // do{ debugLogPrint arg ; }while(0)
#define LOCALDBG 1

//#define SHA256_DIGEST_SIZE (256 / 8)
#define MOD_SIZE (1024 / 32)
#define MASTERKEY_SIZE (128 / 8)

#define KPUBRX_P (512 / 8)
#define KPUBRX_Q (512 / 8)
#define KPUBRX_dP (512 / 8)
#define KPUBRX_dQ (512 / 8)
#define KPUBRX_qInv (512 / 8)

#define CRYPTO_AES_KEY_LEN 16 // Bytes (128 bits)

void hexdump(const void *data, size_t size)
{
	const unsigned char *bytes = (const unsigned char *)data;
	char buffer[81];
	size_t i;
	size_t byte_count = 0;

	for (i = 0; i < size; ++i) {
		byte_count += sprintf(&buffer[byte_count], "0x%02x ", bytes[i]);

		if ((i + 1) % 16 == 0) {
			hdcp_info("%s\n", buffer);
			byte_count = 0;
		}
	}

	if (byte_count > 0) {
		hdcp_info("%s\n", buffer);
	}
}

/**
 * Data structure for RSA decrypt.
 *
 * Contains P, Q, dP, dQ, qInv from the public / private keypairs.
 */

typedef struct {
	u32 *p;
	u32 *q;
	u32 *dP;
	u32 *dQ;
	u32 *Qinv;
} crypto_RSAPrivKey;

/**
 * d = s1^r2 over len bytes.
 *
 * This implementation is not very efficient.
 *
 * @param[in] s1 Input to xor
 * @param[in] s2 Input to xor
 * @param[out] d Output = s1 ^ s2
 * @param[in] len Length of data to xor
 * @return 0 or 1 if s1, s2, or d are NULL.
 *
 */
int crypt_xor(const uint8_t *s1, const uint8_t *s2, uint8_t *d, int len)
{
	int ii;

	if (!s1 || !s2 || !d) {
		return 1;
	}

	/** @todo: Optimize by using 32 bit-xors if needed. */
	for (ii = 0; ii < len; ii++) {
		d[ii] = s1[ii] ^ s2[ii];
	}

	return 0;
}

int crypto_aesCtr128(uint8_t const *pIn, int len, uint8_t const *pSK, uint8_t const *pIV, uint8_t *pOut)
{
	int rc = 1;

	uint8_t ctr[CRYPTO_AES_KEY_LEN];
	uint8_t keystream[CRYPTO_AES_KEY_LEN];
	struct crypto_aes_ctx ctx;

	int i, nblocks;

	if (!pIn || !pSK || !pIV || !pOut || len % CRYPTO_AES_KEY_LEN != 0) {
		hdmirx_err("crypto_aesCtr128: invalid input\n");
		return rc;
	}

	rc = aes_expandkey(&ctx, pSK, CRYPTO_AES_KEY_LEN);
	if (rc) {
		hdmirx_err("crypto_aesCtr128: key expansion failed\n");
		return rc;
	}

	memcpy(ctr, pIV, CRYPTO_AES_KEY_LEN);

	nblocks = len / CRYPTO_AES_KEY_LEN;
	for (i = 0; i < nblocks; i++) {
		int j;
		uint8_t *dst = pOut + i * CRYPTO_AES_KEY_LEN;
		const uint8_t *src = pIn + i * CRYPTO_AES_KEY_LEN;

		aes_encrypt(&ctx, keystream, ctr);
		for (j = 0; j < CRYPTO_AES_KEY_LEN; j++) {
			dst[j] = src[j] ^ keystream[j];
		}
		for (j = CRYPTO_AES_KEY_LEN - 1; j >= 0; j--) {
			if (++ctr[j])
				break;
		}
	}

	return 0; // success
}

int hdcp_hmacsha256(const unsigned char *pKeyIn, unsigned int keylen, const unsigned char *pSrc, unsigned int ulSrcSize,
				unsigned char *pOut)
{
	struct sha256_state  c;

	uint8_t ipad[64];
	uint8_t opad[64];
	uint8_t key[64];
	uint8_t hash[256 / 8];

	unsigned int ii;
	if (keylen > sizeof(key)) {
		sha256_init(&c);
		sha256_update(&c, pKeyIn, keylen);
		sha256_final(&c, key);
		keylen = SHA256_DIGEST_SIZE;
	} else {
		memcpy(key, pKeyIn, keylen);
	}

	if (keylen < sizeof(key)) {
		memset(key + keylen, 0, sizeof(key) - keylen);
		keylen = sizeof(key);
	}

	for (ii = 0; ii < keylen; ii++) {
		ipad[ii] = 0x36 ^ key[ii];
		opad[ii] = 0x5c ^ key[ii];
	}

	sha256_init(&c);
	sha256_update(&c, ipad, sizeof(ipad));
	sha256_update(&c, pSrc, ulSrcSize);
	sha256_final(&c, hash);

	sha256_init(&c);
	sha256_update(&c, opad, sizeof(opad));
	sha256_update(&c, hash, sizeof(hash));
	sha256_final(&c, pOut);

	return 0;
}

/**
 *
 * Mask Generation Function for RSA-OAEP-SHA256.
 *
 * @see PKCS#1v2.1 for an explanation of the MGF.
 * @param[inout] mask Pointer to mask data
 * @param[in] length Size of mask data
 * @param[in] seed Seed for SHA256
 * @param[in] seedLen Size of seed data.
 * @scope .
 * @return 0.
 */
static int MGF1_SHA256(u8 *mask, u32 length, const u8 *seed, int seedLen)
{
	uint32_t ii, outBytes;
	uint8_t cnt[4];
	struct sha256_state ctx;
	uint8_t digest[SHA256_DIGEST_SIZE];
	hdcp_info("MGF1_SHA256 start");

	outBytes = 0;
	sha256_init(&ctx);
	for (ii = 0; outBytes < length; ii++) {
		/** Copy current byte offset to the counter */
		/** Since the copy is done this way, byte order is irrelevant */
		cnt[0] = (uint8_t)((ii >> 24) & 0xFF);
		cnt[1] = (uint8_t)((ii >> 16) & 0xFF);
		cnt[2] = (uint8_t)((ii >> 8) & 0xFF);
		cnt[3] = (uint8_t)((ii)&0xFF);
		/** Clear the context */
		memset(&ctx, 0, sizeof(ctx));
		sha256_init(&ctx);
		/** Add the seed */
		sha256_update(&ctx, seed, seedLen);
		/** Add the counter */
		sha256_update(&ctx, cnt, 4);

		if (outBytes + SHA256_DIGEST_SIZE <= length) {
			/** If at least SHA256_DIGEST_SIZE output bytes are needed, copy to output and continue */
			sha256_final(&ctx, digest);

			memcpy(mask + outBytes, digest, SHA256_DIGEST_SIZE);
			outBytes += SHA256_DIGEST_SIZE;
		} else {
			/** Otherwise, only copy as many bytes as are still needed and terminate */
			sha256_final(&ctx, digest);

			memcpy(mask + outBytes, digest, length - outBytes);
			outBytes = length;
		}
	}

	return 0;
}

/**
 * RSA private key decrypt a memory buffer. PKCS#1 1.5 padding is used.
 * The key size is 1024 bits so all buffers are to be this length.
 *
 * @param[in]  pIn   Pointer to memory buffer to decrypt.
 * @param[out] pOut  Pointer to clear text buffer.
 *
 * Notes: Only a NULL label is supported. This function is non-reentrant.
 *
 * @retval Size of decrypted buffer. Zero if decryption failed.
 *
 */

static int RSA_privDecryptOaepSha256(unsigned char const *pIn, unsigned char *pOut, const crypto_RSAPrivKey *key)
{
	int rc;
	int bad;
	/** The below values are  to move them off of the stack. */
	u32 c[MOD_SIZE];
	u32 m[MOD_SIZE];
	u32 m1[MOD_SIZE];
	u32 m2[MOD_SIZE];
	u32 h[MOD_SIZE];
	u32 hq[2 * MOD_SIZE]; /* Multiply requires 2x size of it's inputs */
	u8 seedMask[SHA256_DIGEST_SIZE];
	u8 seed[SHA256_DIGEST_SIZE];
	u8 dbMask[1024 / 8];
	u8 db[128 - SHA256_DIGEST_SIZE - 1];
	u8 pTemp[1024 / 8];
	u8 *ptr;
	u8 *maskedSeed;
	u8 *maskedDB;
	const u8 sha256NullHash[SHA256_DIGEST_SIZE] = {0xe3, 0xb0, 0xc4, 0x42, 0x98, 0xfc, 0x1c, 0x14, 0x9a, 0xfb, 0xf4,
													0xc8, 0x99, 0x6f, 0xb9, 0x24, 0x27, 0xae, 0x41, 0xe4, 0x64, 0x9b,
													0x93, 0x4c, 0xa4, 0x95, 0x99, 0x1b, 0x78, 0x52, 0xb8, 0x55};
	hdcp_info("RSA_privDecryptOaepSha256");

	/** Copy */
	mp_conv_from_octets(c, MOD_SIZE, pIn, 1024 / 8);
	hdcp_info("RSA_privDecryptOaepSha256_1");
	// H2DBGLOG( ( LOCALDBG, "C=\r\n" ) );
	// mpPrint( c, MOD_SIZE );
	// H2DBGLOG( ( LOCALDBG, "\r\n" ) );
	/** TODO: Add Blinding to avoid giving away hints based on decrypt time. */

	/** Decrypt using Chinese Remainder Theorem */
	/** Let m_1 = c^dP mod p. */
	mp_mod_exp(m1, c, key->dP, key->p, MOD_SIZE);
	hdcp_info("RSA_privDecryptOaepSha256_2");

	/** Let m_2 = c^dQ mod q. */
	mp_mod_exp(m2, c, key->dQ, key->q, MOD_SIZE);
	hdcp_info("RSA_privDecryptOaepSha256_3");

	if (mp_compare(m1, m2, MOD_SIZE) < 0) {
		mp_add(m1, m1, key->p, MOD_SIZE);
	}
	hdcp_info("RSA_privDecryptOaepSha256_4");

	mp_subtract(m1, m1, m2, MOD_SIZE);
	hdcp_info("RSA_privDecryptOaepSha256_5");

	/** Let h - qInv( m_1 - m_2 ) mod p */
	mp_mod_mult(h, key->Qinv, m1, key->p, MOD_SIZE);
	mp_multiply(hq, h, key->q, MOD_SIZE);
	hdcp_info("RSA_privDecryptOaepSha256_6");

	/** Let m = m_2 + hq */
	mp_add(m, m2, hq, MOD_SIZE);
	hdcp_info("RSA_privDecryptOaepSha256_7");

	/** Copy the output to pTemp */
	mp_conv_to_octets(m, MOD_SIZE, pTemp, sizeof(pTemp));
	hdcp_info("RSA Decrypt: OAEP Start");

	/**
	* pTemp still has OAEP-SHA256 padding.
	*
	* pTemp is:
	* Y || maskedSeed || maskedDB
	* Y is one octet, and should be zero.
	* maskedSeed is hLen ( SHA256_DIGEST_SIZE) bytes.
	* maskedDB is k-hLen-1 bytes
	*/

	/** split it up */
	maskedSeed = pTemp + 1;
	maskedDB = pTemp + 1 + SHA256_DIGEST_SIZE;

	/** Do not exit on error conditions, or reveal what the errors were,
	* to avoid leaking timing information.
	*/

	if (*pTemp != 0) {
		bad = 1;
	}

	/** Reverse OAEP-SHA256 */
	/** seedMask = MGF( maskedDB, hLen ) */
	hdcp_info("seedMask");
	hexdump(seedMask, SHA256_DIGEST_SIZE);
	hdcp_info("maskedDB");
	hexdump(maskedDB, 1024 / 8 - SHA256_DIGEST_SIZE - 1);
	MGF1_SHA256(seedMask, SHA256_DIGEST_SIZE, maskedDB, 1024 / 8 - SHA256_DIGEST_SIZE - 1);

	/** seed = maskedSeed xor seedMask */
	crypt_xor(maskedSeed, seedMask, seed, SHA256_DIGEST_SIZE);

	/** dbMask = MGF( seed, k-hLen-1 ) */
	MGF1_SHA256(dbMask, 1024 / 8 - SHA256_DIGEST_SIZE - 1, seed, SHA256_DIGEST_SIZE);

	/** DB = maskedDB XOR dbMask */
	crypt_xor(dbMask, maskedDB, db, 1024 / 8 - SHA256_DIGEST_SIZE - 1);

	/**
	* DB should contain:
	* lHash' || PS || 0x01 || M
	*
	* Where:
	* lhash' = SHA256(Label), which should be SHA256( NULL, 0 )
	* PS is a (possibly empty) padding string of all zeroes
	* 0x01 immediately precedes the data
	* M is the message
	*/

	/* Verify the hash */
	if (memcmp(db, sha256NullHash, SHA256_DIGEST_SIZE) != 0) {
		//#warning REMOVE THIS DEBUG BEFORE PRODUCTION!
		int ii;

		for (ii = 0; ii < SHA256_DIGEST_SIZE; ii++) {
			H2DBGLOG((LOCALDBG, "0x%x ", sha256NullHash[ii]));
		}

		H2DBGLOG((LOCALDBG, "\nCOMPUTED HASH\n"));

		for (ii = 0; ii < SHA256_DIGEST_SIZE; ii++) {
			H2DBGLOG((LOCALDBG, "0x%x ", db[ii]));
		}

		H2DBGLOG((LOCALDBG, "\n"));

		bad = 1;
	}

	ptr = db + SHA256_DIGEST_SIZE;

	do {
		/** Search for the first non-zero octet, and make sure it's 0x01.
		* Since PS is possibly empty, we do not check for zero until AFTER
		* checking for 0x01.
		*/
		if (ptr[0] != 0x00) {
			if (ptr[0] != 0x01) {
				/** For security purposes, we cannot reveal which part of
				* the decryption has failed.
				*
				* However, if LOCALDBG is set, the keys and ciphertext are
				* printed out, so it is not an issue.
				*
				*/
				H2DBGLOG((LOCALDBG, "Found non-zero that wasn't 0x01 fail.\n"));
				bad = 1;
			}

			/** Found it! First non-zero octet was 0x01 */
			break;
		}

		ptr++;
	} while (ptr < db + sizeof(db));

	if (ptr >= db + sizeof(db)) {
		bad = 1;
	} else {
		H2DBGLOG((LOCALDBG, "SUCCESS! %d - bad=%d\n", ptr - db, bad));
		ptr++;
		/** Copy the results */
		memcpy(pOut, ptr, db + sizeof(db) - (ptr));
		rc = db + sizeof(db) - (ptr);
	}

	if (bad) {
		rc = 0;
	}

	H2DBGLOG((LOCALDBG, "Rc=%d", rc));
	return rc;
}

/**
 * Decrypt EKpubKm using AES CTR decrypt with kPrivRx as AES key
 *
 * @param[in] KprivRx Private key used for decryption in p,q,dP,dQ,qInv form
 * @param[out] km Decrypted km. Should be MASTERKEY_SIZE bytes
 * @param[in] EKpubKm Encrypted Km to decrypt. Should be sent plaintext from TX
 * @return 0 or 1
 */
int Decrypt_EKpubKm_kPrivRx(const uint8_t *KprivRx, uint8_t *km, const uint8_t *EKpubKm)
{
	int rc = 1;

	int kmSize = MASTERKEY_SIZE;

	do {
		crypto_RSAPrivKey key;

		/**
		* BIGDITS buffers for private key.
		* MOD_SIZE = 32. DIGIT_T = 32 bit, 32*32 = 1024 bit total.
		*
		*/
		u32 keyP[MOD_SIZE];
		u32 keyQ[MOD_SIZE];
		u32 keydP[MOD_SIZE];
		u32 keydQ[MOD_SIZE];
		u32 keyQinv[MOD_SIZE];
		key.p = keyP;
		key.q = keyQ;
		key.dP = keydP;
		key.dQ = keydQ;
		key.Qinv = keyQinv;

		// Input parameter validation
		if (KprivRx == NULL || km == NULL || EKpubKm == NULL) {
			hdmirx_err("ERROR! Decrypt_EKpubKm_kPrivRx: Invaid Input parameters\n");
			break;
		}

		/**
		* Initialize data for the key - P, Q, dP, dQ and qInv
		*/
		mp_conv_from_octets(key.p, MOD_SIZE, KprivRx, KPUBRX_P);
		mp_conv_from_octets(key.q, MOD_SIZE, KprivRx + KPUBRX_P, KPUBRX_Q);
		mp_conv_from_octets(key.dP, MOD_SIZE, KprivRx + KPUBRX_P + KPUBRX_Q, KPUBRX_dP);
		mp_conv_from_octets(key.dQ, MOD_SIZE, KprivRx + KPUBRX_P + KPUBRX_Q + KPUBRX_dP, KPUBRX_dQ);
		mp_conv_from_octets(key.Qinv, MOD_SIZE, KprivRx + KPUBRX_P + KPUBRX_Q + KPUBRX_dP + KPUBRX_dQ, KPUBRX_qInv);

		/**
		* Perform decrypt. Return value is the size of decrypted data.
		*/
		kmSize = RSA_privDecryptOaepSha256(EKpubKm, km, &key);
		/**
		* Check return size!
		*/
		if (kmSize != MASTERKEY_SIZE) {
			rc = 1;
		} else {
			rc = 0;
		}

	} while (0);

	return rc;
}

/**
 * Decrypt Km from the SetEKhKm message.
 *
 * @param[in] Kh Private key to use for decryption.
 * @param[in] eKhKm Encrypted data.
 * @param[in] eKhKmSize Size of encrypted data.
 * @param[out] Km Plain text data.
 * @param[in] m IV for CTR decryption.
 *
 * WARNING: This uses crypto_aesCtr128, which may misbehave if the
 * pointer Km is not properly aligned. Be careful....
 * Data prior to Kh / Km could be corrupted if they are not aligned carefully.
 * @return 0 or 1
 *
 */
int Decrypt_EKhKm(const uint8_t *Kh, const uint8_t *eKhKm, int eKhKmSize, uint8_t *Km, const uint8_t *m)
{
	int rc = 1;

	do {
		/**
		* Verify input parameters
		*/
		if ((Kh == NULL) || (eKhKm == NULL) || (Km == NULL) | (m == NULL)) {
			hdmirx_err("ERROR! Decrypt_EKhKm: Invaid Input parameters\n");
			break;
		}

		/**
		* Perform AES-CTR-128 decryption.
		*/

		/** Do the AES CTR 128 decryption */
		rc = crypto_aesCtr128(eKhKm, eKhKmSize, Kh, m, Km);

		if (1 == rc) {
			hdmirx_err("%s(): AES CTR 128 Decrypt failed!\n", __func__);
			break;
		}

	} while (0);

	return rc;
}

/**
 * Encrypt 16 byte Km using AES-CTR-128 encrypt.
 *
 * @param[in] Kh AES key to use
 * @param[in] Km Data to encrypt
 * @param[in] m IV for AES decryption
 * @param[out] eKhKm Encrypted output.
 *
 * @return 0 or 1
 */

int Compute_EKhKm(const uint8_t *Kh, const uint8_t *Km, const uint8_t *m, uint8_t *eKhKm)
{
	int rc = 1;

	/// validating Input parameters
	if (Kh == NULL || Km == NULL || m == NULL || eKhKm == NULL) {
		hdmirx_err("ERROR! Compute_EKhKm: Invaid Input parameters\n");
		return rc;
	}

	/**
	* Make sure eKhKm is properly aligned or data could be corrupted.
	*/
	crypto_aesCtr128(Km, MASTERKEY_SIZE, Kh, m, eKhKm);

	return 0;
}

///////////////////////////////////////////////////////////////////////////////
//
// FUNCTION: Compute_dKey()
// SUMMARY:  This function computes dkeyi corresponds to ctri
// RETURN VALUE: Returns HDCPReturnCode
///////////////////////////////////////////////////////////////////////////////
int Compute_dKey(const uint8_t *rRx, const uint8_t *Km, const uint8_t *rn, const uint8_t *rtx, const uint8_t *Ctr, uint8_t *dKey, int dKeySize)
{
	uint32_t lRet = 0;
	uint8_t Key[SESSIONKEY_SIZE];  // To store key = Km XOR Rn
	uint8_t Src[] = {0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
					0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};

	uint8_t AES[16];
	uint8_t CtrValue[SESSIONKEY_SIZE];
	uint8_t temp[SESSIONKEY_SIZE];
	uint8_t IV[RRX_SIZE];

	memset(AES, 0, sizeof(AES));

	// Computing  Key = Km XOR Rn
	memset(temp, 0, SESSIONKEY_SIZE);
	memcpy(temp + SESSIONKEY_SIZE - RRX_SIZE, rn, RN_SIZE);

	hdcp_info("Km :");
	hexdump(Km, 16);
	hdcp_info("temp :");
	hexdump(temp, 16);
	lRet = crypt_xor(Km, temp, Key, SESSIONKEY_SIZE);
	hdcp_info("Key :");
	hexdump(Key, 16);
	if (lRet != 0) {
		return 1;
	}

	// Computing  CtrValue = rtx || ctr
	memset(CtrValue, 0, SESSIONKEY_SIZE);

	memcpy(CtrValue, rtx, RTX_SIZE);

	if (rRx != NULL) {
		// both sides are >= 2.2, CtrValue = rtx || (ctr ^ Rtx)
		hdcp_info("Ctr :");
		hexdump(Ctr, 8);
		hdcp_info("rRx :");
		hexdump(rRx, 8);
		hdcp_info("rRx111");
		lRet = crypt_xor(Ctr, rRx, IV, RRX_SIZE);
		hdcp_info("IV :");
		hexdump(IV, 8);
		memcpy(CtrValue + RTX_SIZE, IV, SESSIONKEY_SIZE - RTX_SIZE);
	} else
		memcpy(CtrValue + RTX_SIZE, Ctr, SESSIONKEY_SIZE - RTX_SIZE);

	// Compute AES CTR value
	hdcp_info("Src:");
	hexdump(Src, sizeof(Src));
	hdcp_info("Key:");
	hexdump(Key, sizeof(Key));
	hdcp_info("CtrValue:");
	hexdump(CtrValue, sizeof(CtrValue));
	lRet = crypto_aesCtr128(Src, sizeof(Src), Key, CtrValue, AES);
	hdcp_info("AES:");
	hexdump(AES, sizeof(AES));

	if (lRet != 0) {
		hdmirx_err("ERROR! HDCP-Sink(Rx) Control SM: Compute_dKey: Compute_AESEncryptCTR error\n");
		return 1;
	}

	// Compute dKey = pDst XOR pSrc
	lRet = crypt_xor(AES, Src, dKey, dKeySize);
	if (lRet != 0) {
		hdmirx_err("XOR failed with ret=%d\n", lRet);
	}

	return lRet;
}

/**
 * Compute kd = dKey0 || dKey1
 *
 * @param[in] km - Master Key
 * @param[in] rn - Rn
 * @param[in] rtx - Rtx
 * @param[out] Kd - dKey0 || dKey1. Should be at least 2*DKEY_SIZE bytes.
 * @return 0 on success.
 *
 */

int Compute_Kd(const uint8_t *rRx, const uint8_t *km, const uint8_t *rn, const uint8_t *rtx, uint8_t *Kd)
{
	// unsigned int ii;
	int rc = 1;
	uint8_t dKey0[DKEY_SIZE];
	uint8_t dKey1[DKEY_SIZE];
	uint8_t Ctr[8] = {0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};

	do {
		hdcp_info("HDCP-Sink(Rx): Compute_Kd\n");

		if (km == NULL || rtx == NULL || Kd == NULL) {
			hdmirx_err("ERROR! Compute_Kd: Invaid Input parameters km:%p rtx:%p Kd:%p\n", km, rtx, Kd);
			break;
		}

		memset(Ctr, 0, sizeof(Ctr));
		rc = Compute_dKey(rRx, km, rn, rtx, Ctr, dKey0, sizeof(dKey0));

		if (rc != 0) {
			hdmirx_err("ERROR! HDCP-Sink(Rx) Control SM: Compute_dKey0 error\n");
			break;
		}

		/// Computing dKey1
		Ctr[7] = 1;
		rc = Compute_dKey(rRx, km, rn, rtx, Ctr, dKey1, sizeof(dKey1));

		if (rc != 0) {
			hdmirx_err("ERROR! HDCP-Sink(Rx) Control SM: Compute_dKey1 error\n");
			break;
		}

		/** Kd = dKey0 || dKey1 */
		memset(Kd, 0, KD_SIZE);
		memcpy(Kd, dKey0, DKEY_SIZE);
		memcpy(Kd + DKEY_SIZE, dKey1, DKEY_SIZE);
	} while (0);

	return rc;
}

/**
 * Compute Kh = HMAC-SHA256( Kpriv_Rx ).
 *
 * @param[in] Kpriv_rx Private key
 * @param[in] Kprivrx_len Size of KprivRx.
 * @param[out] Kh HMAC-SHA256( Kpriv_Rx )
 * @return 0 on success.
 *
 */
int Compute_Kh(const uint8_t *Kpriv_rx, int Kprivrx_len, uint8_t *Kh)
{
	int rc = 1;
	struct sha256_state c;

	do {
		hdcp_info("HDCP-Sink(Rx): Compute_Kh\n");

		if (Kpriv_rx == NULL || Kh == NULL) {
			hdmirx_err("ERROR! Compute_Kh: Invalid Input parameters\n");
			break;
		}

		sha256_init(&c);
		sha256_update(&c, Kpriv_rx, KPRIVRX_SIZE);
		sha256_final(&c, Kh);
		rc = 0;

	} while (0);

	return rc;
}

/**
 * Compute Eks = dKey2 xor rRx xor Ks
 *
 * @param[in] Ks Session Key
 * @param[in] dKey2 dKey2 @see Compute_dKey
 * @param[in] rRx 64-bit pseudo-random RRX
 * @param[out] Edkey_Ks - dKey2 xor rRx xor Ks
 * @return 0 on success.
 */
int Compute_Eks(const uint8_t *Ks, const uint8_t *dKey2, const uint8_t *rRx, uint8_t *Edkey_Ks)
{
	uint8_t temp_rRx[DKEY_SIZE];
	uint8_t temp[DKEY_SIZE];
	int rc = 1;

	do {
		if ((Ks == NULL) || (dKey2 == NULL) || (rRx == NULL) || (Edkey_Ks == NULL)) {
			hdmirx_err("Compute_Eks: Invalid Input Paramter\n");
			break;
		}

		memset(temp_rRx, 0, DKEY_SIZE);
		memcpy(temp_rRx + DKEY_SIZE - RRX_SIZE, rRx, RRX_SIZE);

		/// dKey2 XOR rRx
		crypt_xor(temp_rRx, dKey2, temp, DKEY_SIZE);

		/// ks XOR temp
		crypt_xor(temp, Ks, Edkey_Ks, DKEY_SIZE);

		rc = 0;
	} while (0);

	return rc;
}

/**
 * Compute Lprime = HMAC-SHA256(rn, kd XOR rRx).
 *
 * @param[in] Kd - Input to XOR.
 * @param[in] rRx - Second input to XOR.
 * @param[in] rn - rn value to use.
 * @param[out] L - H_SIZE bytes. HMAC-SHA256(rn, kd XOR rRx ).
 * @return 0 on success.
 *
 */
int Compute_Lprime(const uint8_t *Kd, const uint8_t *rRx, const uint8_t *rn, uint8_t *L, uint8_t preComputL)
{
	int rc = 1;
	uint8_t pKey[KD_SIZE];
	uint8_t temp[KD_SIZE];
	uint8_t Rn[RN_SIZE * 2];
	uint32_t RnSize = RN_SIZE;

	hdcp_info("Compute_Lprime: Lprime = HMAC-SHA256(rn, kd XOR rRx) \n");

	do {
		if ((Kd == NULL) || (rRx == NULL) || (rn == NULL) || (L == NULL)) {
			hdmirx_err("ERROR! Compute_Lprime: Invalid Input Parameter \n\r");
			break;
		}

		memset(pKey, 0, sizeof(pKey));
		memset(temp, 0, sizeof(temp));

		/** Copy rRx to the end of temp */
		memcpy(temp + KD_SIZE - RRX_SIZE, rRx, RRX_SIZE);

		/** pKey = Kd | ( 0 || rRx ) */
		crypt_xor(Kd, temp, pKey, KD_SIZE);

		if (preComputL) {
			// Rn = rn || rn
			memcpy(Rn, rn, RN_SIZE);
			memcpy(Rn + RN_SIZE, rn, RN_SIZE);
			RnSize += RN_SIZE;
		} else {
			// Rn = rn
			memcpy(Rn, rn, RN_SIZE);
		}

		/// Compute HMAC value
		rc = hdcp_hmacsha256(pKey, KD_SIZE, Rn, RnSize, L);
	} while (0);

	return rc;
}

/**
 *
 * Compute HMAC-SHA256( Kd, rtx ^ Repeater ).
 *
 * @param[in] Kd
 * @param[in] rtx
 * @param[in] Repeater
 * @param[out] Hprime At least H_SIZE bytes for the results.
 *
 * @return 0 on success.
 */
int Compute_Hprime(const uint8_t *Kd, const uint8_t *rtx, const uint8_t Repeater, uint8_t *Hprime, const uint8_t *pInfo)
{
	int rc = 1;
	uint8_t pSrc[RTX_SIZE + 6];
	int uSize = RTX_SIZE;

	hdcp_info("HDCP-Sink(Rx): Compute_Hprime\n");

	do {
		if (Kd == NULL || rtx == NULL || Hprime == NULL) {
			hdmirx_err("Compute_Hprime: Invalid Input Paramter \n");
			break;
		}

		/** pSrc = rtx XOR REPEATER */
		memset(pSrc, 0, sizeof(pSrc));
		memcpy(pSrc, rtx, sizeof(pSrc));
		pSrc[RTX_SIZE - 1] = (rtx[RTX_SIZE - 1] ^ Repeater);

		if (pInfo != NULL) {
			memcpy(&pSrc[RTX_SIZE], pInfo, 6);
			uSize += 6;
		}

		/** Compute H' = HMAC-SHA256( Kd, RTX ^ Repeater ) */
		rc = hdcp_hmacsha256(Kd, KD_SIZE, pSrc, uSize, Hprime);
	} while (0);

	return rc;
}
