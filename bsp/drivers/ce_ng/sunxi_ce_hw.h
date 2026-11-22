/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2025 Allwinner Technology Co.,Ltd. All rights reserved. */

#ifndef _SUNXI_CE_HW_H_
#define _SUNXI_CE_HW_H_

#include "sunxi_ce_common.h"

/* CE: Crypto Engine */
/* Reg Offset */
#define CE_REG_TSK0			0x00
#define CE_REG_TSK1			0x04
#define CE_REG_ICR			0x08
#define CE_REG_ISR			0x0C
#define CE_REG_TLR			0x10
#define CE_REG_TSR			0x14
#define CE_REG_ERR			0x18
#define CE_REG_DRL			0x1c
#define CE_REG_CSA			0x24
#define CE_REG_CDA			0x28
#define CE_REG_HCSA			0x34
#define CE_REG_HCDA			0x38
#define CE_REG_ACSA			0x44
#define CE_REG_ACDA			0x48
#define CE_REG_XCSA			0x54
#define CE_REG_XCDA			0x58
#define CE_REG_VER			0x90
#define CE_REG_LPC			0xD0
#define CE_LOW_POWER_EN		BIT(0)

/* Bit Offset */
#define CE_CHAN_INT_ENABLE		1

#define CE_REG_TLR_METHOD_TYPE_SHIFT	8

#define CE_REG_ESR_ERR_UNSUPPORT	0
#define CE_REG_ESR_ERR_LEN		1
#define CE_REG_ESR_ERR_KEYSRAM		2

#define CE_REG_ESR_ERR_ADDR		5

#define CE_REG_ESR_CHAN_SHIFT		8
#define CE_REG_ESR_CHAN_MASK(flow)	(0xFF << (CE_REG_ESR_CHAN_SHIFT*flow))

#define CE_CTL_CHAN_MASK		0
#define CE_CHAN_PENDING			0x3

#define CE_REG_TRNG_ENT			CE_REG_LPC
#define CE_DBL_ENT_SRC_EN		BIT(1)

#define CE_REG_TLR_SYMM_TYPE_SHIFT	0
#define CE_REG_TLR_ASYM_TYPE_SHIFT	5
#define CE_REG_TLR_HASH_RBG_TYPE_SHIFT	10
#define CE_REG_TLR_RAES_TYPE_SHIFT	15

#define CE_CMD_HASH_METHOD_SHIFT	0
#define CE_CMD_RNG_METHOD_SHIFT		8
#define CE_CMD_HMAC_METHOD_SHIFT	4
#define CE_SUB_CMD_RELOAD_SHIFT		31
#define CE_SUB_CMD_RELOAD_OFFSET_SHIFT	16

#define CE_CTL_IV_MODE_SHIFT		8
#define CE_CTL_HMAC_SHA1_LAST		BIT(12)

#define CE_CTL_IE_SHIFT			16
#define CE_CTL_IE_MASK			(0x1 << CE_CTL_IE_SHIFT)

/* ASYM METHOD: Invisible to user space */
#define CE_AYSM_METHOD_RSA			0x20
#define CE_AYSM_METHOD_ECC			0x21
#define CE_AYSM_METHOD_SM2			0x22

/* About the common control word */
#define CE_COMM_CTL_TASK_INT_SHIFT	31
#define CE_COMM_CTL_TASK_INT_MASK	(0x1 << CE_COMM_CTL_TASK_INT_SHIFT)

#define CE_CBC_MAC_LEN_SHIFT		17

#define CE_HASH_IV_DEFAULT		0
#define CE_HASH_IV_INPUT		1
#define CE_COMM_CTL_IV_MODE_SHIFT	16

#define CE_HMAC_SHA1_LAST		BIT(15)

#define CE_COMM_CTL_METHOD_MASK		0x7F

#define CE_METHOD_IS_HASH(type) ((type == CE_HASH_METHOD_MD5) \
				|| (type == CE_HASH_METHOD_SHA1) \
				|| (type == CE_HASH_METHOD_SHA224) \
				|| (type == CE_HASH_METHOD_SHA256) \
				|| (type == CE_HASH_METHOD_SHA384) \
				|| (type == CE_HASH_METHOD_SHA512) \
				|| (type == CE_HASH_METHOD_SM3))

#define CE_METHOD_IS_SYMM(type) ((type == CE_SYMM_METHOD_AES) \
				|| (type == CE_SYMM_METHOD_DES) \
				|| (type == CE_SYMM_METHOD_3DES) \
				|| (type == CE_SYMM_METHOD_SM4))

#define CE_METHOD_IS_HMAC(type) ((type == CE_HASH_METHOD_HMAC_SHA1) \
				|| (type == CE_HASH_METHOD_HMAC_SHA256))

#define CE_METHOD_IS_ASYM(type) ((type == CE_AYSM_METHOD_RSA) \
				|| (type == CE_AYSM_METHOD_ECC) \
				|| (type == CE_AYSM_METHOD_SM2))

/* About the symmetric control word */

#define CE_KEY_SELECT_INPUT		0
#define CE_KEY_SELECT_SSK		1
#define CE_KEY_SELECT_HUK		2
#define CE_KEY_SELECT_RSSK		3
#define CE_KEY_SELECT_INTERNAL_0	8
#define CE_KEY_SELECT_INTERNAL_1	9
#define CE_KEY_SELECT_INTERNAL_2	10
#define CE_KEY_SELECT_INTERNAL_3	11
#define CE_KEY_SELECT_INTERNAL_4	12
#define CE_KEY_SELECT_INTERNAL_5	13
#define CE_KEY_SELECT_INTERNAL_6	14
#define CE_KEY_SELECT_INTERNAL_7	15
#define CE_SYM_CTL_KEY_SELECT_SHIFT	20

/* The identification string to indicate the key source. */
#define CE_KS_SSK			"KEY_SEL_SSK"
#define CE_KS_HUK			"KEY_SEL_HUK"
#define CE_KS_RSSK			"KEY_SEL_RSSK"
#define CE_KS_INTERNAL_0		"KEY_SEL_INTRA_0"
#define CE_KS_INTERNAL_1		"KEY_SEL_INTRA_1"
#define CE_KS_INTERNAL_2		"KEY_SEL_INTRA_2"
#define CE_KS_INTERNAL_3		"KEY_SEL_INTRA_3"
#define CE_KS_INTERNAL_4		"KEY_SEL_INTRA_4"
#define CE_KS_INTERNAL_5		"KEY_SEL_INTRA_5"
#define CE_KS_INTERNAL_6		"KEY_SEL_INTRA_6"
#define CE_KS_INTERNAL_7		"KEY_SEL_INTRA_7"

#define CE_SYM_CTL_CFB_WIDTH_SHIFT	18
#define CE_SYM_CTL_GCM_IV_MODE_SHIFT	4

#define CE_SYM_CTL_AES_CTS_LAST		BIT(16)

#define CE_SYM_CTL_AES_XTS_LAST		BIT(13)
#define CE_SYM_CTL_AES_XTS_FIRST	BIT(12)
#define CE_COM_CTL_GCM_TAGLEN_SHIFT	17

#define TAG_START       48
#define IV_SIZE_START   64
#define AAD_SIZE_START  72
#define PT_SIZE_START   80

#define CE_SYM_CTL_CTR_SIZE_SHIFT		2

#define CE_SYM_CTL_KEY_SIZE_SHIFT		0

#define CE_IS_SYMM_XTS_MODE(type, mode) (CE_METHOD_IS_SYMM(type) && (mode == CE_SYMM_MODE_XTS))
#define CE_IS_SYMM_NOT_XTS_MODE(type, mode) (CE_METHOD_IS_SYMM(type) && (mode != CE_SYMM_MODE_XTS))

/* About the asymmetric control word */
#define CE_RSA_OP_M_EXP			0 /* modular exponentiation */

#define CE_RSA_OP_M_ADD                 1 /* modular add */
#define CE_RSA_OP_M_MINUS               2 /* modular minus */
#define CE_RSA_OP_M_MUL                 3 /* modular multiplication */

#define CE_ASYM_CTL_RSA_OP_SHIFT		16

#define CE_SEED_SIZE			24
#define CE_TIMEOUT_MS			10000

#define SUNXI_CE_SCATTERS_PER_TASK		8

struct sunxi_ce_scatter {
	u8 src_addr[5];
	u8 dst_addr[5];
	u8 pad[2];
	u32 src_len;
	u32 dst_len;
};

/* The descriptor of a CE aes,rsa and ecc task, sourced from the spec doc */
struct sunxi_ce_task {
	u32 chan_id;
	u32 comm_ctl;
	u32 sym_ctl;
	u32 asym_ctl;

	u8 key_addr[5];
	u8 iv_addr[5];
	u8 ctr_addr[5];
	u8 pad;
	u32 data_len; /* in word(4 byte). Exception: in byte for AES_CTS */

	struct sunxi_ce_scatter ce_sg[SUNXI_CE_SCATTERS_PER_TASK];

	u8 next_sg_addr[5];
	u8 next_task_addr[5];
	u8 pad2[2];
	u32 reserved[3];
	struct sunxi_ce_task *next_virt;
	dma_addr_t task_phy_addr;
};

/* The descriptor of a CE hash and rng task, sourced from the spec doc */
struct sunxi_ce_hash_task {
	u32 comm_ctl;
	u32 main_cmd;
	u8 data_len[5];
	u8 key_addr[5];
	u8 iv_addr[5];
	u8 pad;

	struct sunxi_ce_scatter ce_sg[SUNXI_CE_SCATTERS_PER_TASK];

	u8 next_sg_addr[5];
	u8 next_task_addr[5];
	u8 pad2[2];
	u32 reserved[3];
	struct sunxi_ce_hash_task *next_virt;
	dma_addr_t task_phy_addr;
};

/* Task operations for all algorithm */
int sunxi_ce_pa_to_dma_addr(phys_addr_t pa, u8 dma_addr[/* 5 */]);
int sunxi_ce_dma_addr_to_pa(u8 dma_addr[/* 5 */], phys_addr_t *pa);

/* Task operations for the hash algorithm */
void sunxi_ce_rng_mode_set(struct sunxi_ce_rng *rng);
void sunxi_ce_rng_data_len_set(struct sunxi_ce_rng *rng);
void sunxi_ce_hash_mode_set(struct sunxi_ce_hash *hash);
void sunxi_ce_hash_data_len_set(struct sunxi_ce_hash *hash);
void sunxi_ce_hash_rng_ctrl_start(struct sunxi_ce_hash_task *task);

/* Task operations for other algorithm */
void sunxi_ce_symm_data_len_set(struct sunxi_ce_symm *symm);
void sunxi_ce_symm_mode_set(struct sunxi_ce_symm *symm);
void sunxi_ce_symm_key_set(struct sunxi_ce_symm *symm);
void sunxi_ce_ctrl_start(struct sunxi_ce_task *task, int type, int mode);

/* Symm encryption control functions */
void sunxi_ce_cts_set_last_package_flag(struct sunxi_ce_task *task);
void sunxi_ce_ctr_addr_set(struct sunxi_ce_task *task, char *cnt, int size);
void sunxi_ce_cfb_bitwidth_set(struct sunxi_ce_task *task, int bitwidth);
void sunxi_ce_ctr_bitwidth_set(struct sunxi_ce_task *task, int bitwidth);

/* Asym related functions */
void sunxi_ce_asym_width_set(struct sunxi_ce_task *task, int size);
void sunxi_ce_rsa_mode_set(struct sunxi_ce_rsa *rsa);
void sunxi_ce_rsa_data_len_set(struct sunxi_ce_rsa *rsa);
void sunxi_ce_ecc_mode_set(struct sunxi_ce_ecc *ecc);
void sunxi_ce_ecc_data_len_set(struct sunxi_ce_ecc *ecc);

/* Power and interrupt management functions */
void sunxi_ce_low_power_enable(void);
void sunxi_ce_irq_enable(u32 chan);
void sunxi_ce_irq_disable(u32 chan);
void sunxi_ce_irq_clear(u32 chan);
int sunxi_ce_irq_get(void);

/* Status and debug functions */
void sunxi_ce_reset(void);
int sunxi_ce_error_status(u32 chan);
void sunxi_ce_dump_reg(void);
void sunxi_ce_dump_task(struct sunxi_ce_task *task);
void sunxi_ce_dump_hash_rng_task(struct sunxi_ce_hash_task *task);


#endif /* _SUNXI_CE_HW_H_ */