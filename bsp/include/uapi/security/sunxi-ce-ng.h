/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * CE-ng Userspace API
 *
 */
#ifndef __UAPI_SUNXI_CE_NG_H
#define __UAPI_SUNXI_CE_NG_H

/* SYMM METHOD: For `(struct sunxi_ce_symm_usr_ct).method` */
#define CE_SYMM_METHOD_AES			0x0
#define CE_SYMM_METHOD_DES			0x1
#define CE_SYMM_METHOD_3DES			0x2
#define CE_SYMM_METHOD_SM4			0x3
#define CE_SYMM_METHOD_RAES			0x30  /* XTS mode */

/* SYMM MODE: For `(struct sunxi_ce_symm_usr_ct).aes_mode` */
#define CE_SYMM_MODE_ECB			0
#define CE_SYMM_MODE_CBC			1
#define CE_SYMM_MODE_CTR			2
#define CE_SYMM_MODE_CTS			3
#define CE_SYMM_MODE_OFB			4
#define CE_SYMM_MODE_CFB			5
#define CE_SYMM_MODE_CBC_MAC		6
#define CE_SYMM_MODE_OCB			7
#define CE_SYMM_MODE_GCM			8
#define CE_SYMM_MODE_XTS			9

/* SYMM DIR: For `(struct sunxi_ce_symm_usr_ct).dir` */
#define CE_SYMM_DIR_ENCRYPT			0
#define CE_SYMM_DIR_DECRYPT			1

/* HASH MODE: For `(struct sunxi_ce_hash_usr_ctx).hash_mode` */
#define CE_HASH_METHOD_MD5			0
#define CE_HASH_METHOD_SHA1			1
#define CE_HASH_METHOD_SHA224			2
#define CE_HASH_METHOD_SHA256			3
#define CE_HASH_METHOD_SHA384			4
#define CE_HASH_METHOD_SHA512			5
#define CE_HASH_METHOD_SM3			6

#define CE_HASH_METHOD_HMAC_SHA1		0x10
#define CE_HASH_METHOD_HMAC_SHA256		0x11

/* RNG METHOD: For `(struct sunxi_ce_rng_usr_ctx).trng */
#define CE_RNG_METHOD_PRNG			1
#define CE_RNG_METHOD_TRNG			2

/* ECC MODE: For `(struct sunxi_ce_ecc_usr_ctx).mode */
#define CE_AYSM_ECC_POINT_ADD			0 /* point add */
#define CE_AYSM_ECC_POINT_DBL			1 /* point double */
#define CE_AYSM_ECC_POINT_MUL			2 /* point multiplication */
#define CE_AYSM_ECC_POINT_VER			3 /* point verification */
#define CE_AYSM_ECC_ENC			4 /* encryption */
#define CE_AYSM_ECC_DEC			5 /* decryption */
#define CE_AYSM_ECC_SIGN			6 /* sign */
#define CE_AYSM_ECC_VERIFY			7 /* verification */

/* ASYM DIR: For `(struct sunxi_ce_rsa_usr_ct).dir` and `(struct sunxi_ce_ecc_usr_ct).dir` */
#define CE_AYSM_DIR_SIGN			0
#define CE_AYSM_DIR_VERIFY			1

/* legacy driver: crypto_aes_req_ctx_t */
struct sunxi_ce_symm_usr_ctx {
	u32 bit_width;  /* the bitwidth of CFB/CTR mode */
	u32 method;  /* symm method, such as AES/DES/3DES ... */
	u8 *src_buffer;
	u32 src_length;
	u8 *dst_buffer;
	u32 dst_length;
	u8 *key_buffer;
	u32 key_length;
	u8 *iv_buffer;
	u32 iv_length;
	u32 aes_mode;
	u32 dir;
	u32 ion_flag;
	phys_addr_t src_phy;
	phys_addr_t dst_phy;
	phys_addr_t iv_phy;
	phys_addr_t key_phy;
	u32 channel_id;
};

/* legacy driver: crypto_hash_req_ctx_t */
struct sunxi_ce_hash_usr_ctx {
	u8 *src_buffer;
	u32 src_length;
	u8 *key_buffer;  /* hmac */
	u32 key_length;
	u8 *dst_buffer;
	u32 dst_length;
	u8 *iv_buffer;
	u32 iv_length;
	u32 hash_mode;
	u32 ion_flag;
	phys_addr_t src_phy;
	phys_addr_t dst_phy;
	u32 channel_id;
};

/* legacy driver: crypto_rsa_req_ctx_t */
struct sunxi_ce_rsa_usr_ctx {
	u8 *sign_buffer;
	u32 sign_length;
	u8 *pkey_buffer;
	u32 pkey_length;
	u8 *dst_buffer;
	u32 dst_length;
	u32 dir;
	u32 rsa_width;
	u32 flag;
	u32 channel_id;
};

/* legacy driver: crypto_ecc_req_ctx_t */
struct sunxi_ce_ecc_usr_ctx {
	u8 *sign_buffer;
	u32 sign_length;
	u8 *dst_buffer;
	u32 dst_length;
	u8 *pkey_buffer;
	u32 pkey_length;
	u8 *iv_buffer;
	u32 iv_length;
	u8 *sk_buffer;
	u32 sk_length;
	u8 *p_buffer;
	u32 p_length;
	u32 mode;
	u32 dir;
	u32 ecc_width;  /* 160/224/256/384/512 */
	u32 flag;
	u32 channel_id;
};

/* legacy driver: crypto_rng_req_ctx_t */
struct sunxi_ce_rng_usr_ctx {
	u8 *src_buffer;
	u32 src_length;
	u8 *dst_buffer;
	u32 dst_length;
	u8 *key_buffer;
	u32 key_length;
	u8 *iv_buffer;
	u32 iv_length;
	u32 trng;
	u32 reload_offset;
	unsigned long src_phy;
	phys_addr_t dst_phy;
	phys_addr_t iv_phy;
	phys_addr_t key_phy;
	u32 channel_id;
};

/* IOCTL CMD */
#define CE_IOC_MAGIC			'C'
#define CE_IOC_REQUEST			_IOR(CE_IOC_MAGIC, 0, int)
#define CE_IOC_FREE			_IOW(CE_IOC_MAGIC, 1, int)
#define CE_IOC_SYMM_CRYPTO		CE_IOC_AES_CRYPTO
#define CE_IOC_AES_CRYPTO		_IOW(CE_IOC_MAGIC, 2, struct sunxi_ce_symm_usr_ctx)
#define CE_IOC_RSA_CRYPTO		_IOW(CE_IOC_MAGIC, 3, struct sunxi_ce_rsa_usr_ctx)
#define CE_IOC_HASH_CRYPTO		_IOW(CE_IOC_MAGIC, 4, struct sunxi_ce_hash_usr_ctx)
#define CE_IOC_RNG_CRYPTO		_IOW(CE_IOC_MAGIC, 5, struct sunxi_ce_rng_usr_ctx)
#define CE_IOC_ECC_CRYPTO		_IOW(CE_IOC_MAGIC, 6, struct sunxi_ce_ecc_usr_ctx)

#endif /* __UAPI_SUNXI_CE_NG_H */