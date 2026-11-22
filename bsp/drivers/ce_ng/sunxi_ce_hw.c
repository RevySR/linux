/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2025 Allwinner Technology Co.,Ltd. All rights reserved. */

#include <linux/types.h>
#include <linux/delay.h>
#include <linux/io.h>
#include <linux/limits.h>
#include "sunxi_ce_hw.h"

#define AES_MIN_KEY_SIZE			16

#define AES_KEYSIZE_192B			24
#define AES_KEYSIZE_256B			32

#define CFB_WIDTH_1BIT				0
#define CFB_WIDTH_8BIT				1
#define CFB_WIDTH_64BIT				2
#define CFB_WIDTH_128BIT			3

#define CTR_SIZE_16BIT				0
#define CTR_SIZE_32BIT				1
#define CTR_SIZE_64BIT				2
#define CTR_SIZE_128BIT				3

#define ECC_PARAM_NUM				12

/* Bit-offset */
#define CE_COMM_CTL_METHOD_SHIFT	0
#define CE_COMM_CTL_OP_DIR_SHIFT	8
#define CE_SYM_CTL_OP_MODE_SHIFT	8

/* Bit-val */
#define CE_AES_KEY_SIZE_128			0
#define CE_AES_KEY_SIZE_192			1
#define CE_AES_KEY_SIZE_256			2

#define CE_CFB_WIDTH_1				0
#define CE_CFB_WIDTH_8				1
#define CE_CFB_WIDTH_64				2
#define CE_CFB_WIDTH_128			3

#define CE_CTR_SIZE_16				0
#define CE_CTR_SIZE_32				1
#define CE_CTR_SIZE_64				2
#define CE_CTR_SIZE_128				3

#define CE_ADDR_U32_MAX				0xffffffff
#define CE_ADDR_MASK				0xffffffffff

/* CBC-MAC */
#define CE_AES_CBC_MAC_LEN		128  /* 128 bits */
#define CE_DES_CBC_MAC_LEN		64  /* 64 bits */
#define CE_CBC_MAC_LEN_OFFSET		17

/* hash/rng comm_ctl config */
#define CHN		(0)  /* channel id */
#define IVE		(8)
#define LPKG		(12)  /* last package */
#define DLAV	(13)  /* data length valid */
#define IE		(16)

/* hash/rng main_cmd config*/
#define HASH_SEL		(0)  /* hash alg select */
#define HME		(4)  /* hmac enable */
#define RGB_SEL		(8)  /* drgb alg select */
#define SUB_CMD		(16)  /* sub-command when use prng*/

/* Key selection mapping structure */
struct sunxi_key_type_name_pair {
	int type;
	char name[AES_MIN_KEY_SIZE];
};

struct sunxi_key_type_name_pair sunxi_key_type_name_table[] = {
		{CE_KEY_SELECT_SSK,		   CE_KS_SSK},
		{CE_KEY_SELECT_HUK,		   CE_KS_HUK},
		{CE_KEY_SELECT_RSSK,	   CE_KS_RSSK},

		{CE_KEY_SELECT_INTERNAL_0, CE_KS_INTERNAL_0},
		{CE_KEY_SELECT_INTERNAL_1, CE_KS_INTERNAL_1},
		{CE_KEY_SELECT_INTERNAL_2, CE_KS_INTERNAL_2},
		{CE_KEY_SELECT_INTERNAL_3, CE_KS_INTERNAL_3},
		{CE_KEY_SELECT_INTERNAL_4, CE_KS_INTERNAL_4},
		{CE_KEY_SELECT_INTERNAL_5, CE_KS_INTERNAL_5},
		{CE_KEY_SELECT_INTERNAL_6, CE_KS_INTERNAL_6},
		{CE_KEY_SELECT_INTERNAL_7, CE_KS_INTERNAL_7},
		{CE_KEY_SELECT_INPUT, ""} };

static u32 sunxi_ce_readl(u32 offset)
{
	return readl(sunxi_ce_chip->base_addr + offset);
}

static void sunxi_ce_writel(u32 val, u32 offset)
{
	writel(val, sunxi_ce_chip->base_addr + offset);
}

int sunxi_ce_pa_to_dma_addr(dma_addr_t pa, u8 dma_addr[/* 5 */])
{
	__le64 pa_le64;

	if (pa > CE_ADDR_MASK) {
		sunxi_err(NULL, "This addr out of range\n");
		memset(dma_addr, 0, 5);
		return -1;
	}

	pa_le64 = cpu_to_le64(pa);
	memcpy(dma_addr, &pa_le64, 5);
	return 0;
}

int sunxi_ce_dma_addr_to_pa(u8 dma_addr[/* 5 */], dma_addr_t *pa)
{
	u64 pa_u64 = 0;
	__le64 pa_le64 = 0;

	memcpy(&pa_le64, dma_addr, 5);
	pa_u64 = le64_to_cpu(pa_le64);

	if (pa_u64 > CE_ADDR_MASK) {
		sunxi_err(NULL, "This addr out of range CE_ADDR_MASK\n");
		*pa = 0;
		return -1;
	}

	if (pa_u64 > PHYS_ADDR_MAX) {
		sunxi_err(NULL, "This addr out of range PHYS_ADDR_MAX\n");
		*pa = 0;
		return -1;
	}

	*pa = (dma_addr_t)pa_u64;
	return 0;
}

static void sunxi_ce_cbc_mac_len_set(struct sunxi_ce_task *task)
{
	if ((task->comm_ctl & CE_COMM_CTL_METHOD_MASK) == CE_SYMM_METHOD_DES) {
		task->comm_ctl |= CE_DES_CBC_MAC_LEN << CE_CBC_MAC_LEN_OFFSET;
		task->ce_sg[0].dst_len = CE_DES_CBC_MAC_LEN / 8;	/* length by byte */
	} else if ((task->comm_ctl & CE_COMM_CTL_METHOD_MASK) == CE_SYMM_METHOD_AES) {
		task->comm_ctl |= CE_AES_CBC_MAC_LEN << CE_CBC_MAC_LEN_OFFSET;
		task->ce_sg[0].dst_len = CE_AES_CBC_MAC_LEN / 8;	/* length by byte */
	} else {
		sunxi_err(NULL, "Unknown algorithm for CBC-MAC: 0x%x\n",
			task->comm_ctl & CE_COMM_CTL_METHOD_MASK);
	}
}

void sunxi_ce_symm_data_len_set(struct sunxi_ce_symm *symm)
{
	struct sunxi_ce_task *task = symm->task;
	struct sunxi_ce_symm_usr_ctx *ctx = symm->usr_ctx;

	task->comm_ctl |= CE_COMM_CTL_TASK_INT_MASK;
	task->data_len = ctx->src_length;
	task->ce_sg[0].src_len = ctx->src_length;
	task->ce_sg[0].dst_len = ctx->dst_length;

	if (ctx->aes_mode == CE_SYMM_MODE_CBC_MAC)
		sunxi_ce_cbc_mac_len_set(task);
}

void sunxi_ce_hash_data_len_set(struct sunxi_ce_hash *hash)
{
	struct sunxi_ce_hash_task *task = hash->task;
	struct sunxi_ce_hash_usr_ctx *ctx = hash->usr_ctx;
	u64 total_bit_len;

	total_bit_len = ctx->src_length * 8;

	sunxi_ce_pa_to_dma_addr(total_bit_len, task->data_len);

	task->ce_sg[0].src_len = ctx->src_length;
	task->ce_sg[0].dst_len = ctx->dst_length;

	task->reserved[0] = 0;
	task->reserved[1] = upper_32_bits(total_bit_len);
	task->reserved[2] = lower_32_bits(total_bit_len);
}

void sunxi_ce_rsa_data_len_set(struct sunxi_ce_rsa *rsa)
{
	struct sunxi_ce_task *task = rsa->task;
	struct sunxi_ce_rsa_usr_ctx *ctx = rsa->usr_ctx;
	u32 data_len = 0;

	task->comm_ctl |= CE_COMM_CTL_TASK_INT_MASK;
	task->ce_sg[0].src_len = ctx->pkey_length;
	data_len += ctx->pkey_length;
	task->ce_sg[1].src_len = ctx->sign_length;
	data_len += ctx->sign_length;
	task->ce_sg[0].dst_len = ctx->dst_length;
	task->data_len = data_len;
}

void sunxi_ce_ecc_data_len_set(struct sunxi_ce_ecc *ecc)
{
	struct sunxi_ce_task *task = ecc->task;

	u32 src_data_len = 0;
	u32 ecc_byte_size = 0;

	ecc_byte_size = (ecc->usr_ctx->ecc_width) / 8;

	task->comm_ctl |= CE_COMM_CTL_TASK_INT_MASK;
	src_data_len = ecc_byte_size * ECC_PARAM_NUM;

	task->ce_sg[0].src_len = src_data_len;
	task->ce_sg[0].dst_len = ecc_byte_size;
	task->data_len = src_data_len;
}

void sunxi_ce_rng_data_len_set(struct sunxi_ce_rng *rng)
{
	rng->task->ce_sg[0].dst_len = rng->usr_ctx->dst_length;
}

void sunxi_ce_symm_mode_set(struct sunxi_ce_symm *symm)
{
	struct sunxi_ce_task *task = symm->task;
	struct sunxi_ce_symm_usr_ctx *ctx = symm->usr_ctx;

	task->chan_id  = ctx->channel_id;
	task->comm_ctl |= ctx->dir << CE_COMM_CTL_OP_DIR_SHIFT;
	task->comm_ctl |= ctx->method << CE_COMM_CTL_METHOD_SHIFT;
	task->sym_ctl  |= ctx->aes_mode << CE_SYM_CTL_OP_MODE_SHIFT;
}

void sunxi_ce_hash_mode_set(struct sunxi_ce_hash *hash)
{
	struct sunxi_ce_hash_task *task = hash->task;
	struct sunxi_ce_hash_usr_ctx *ctx = hash->usr_ctx;

	task->comm_ctl |=
		((ctx->channel_id << CHN) | (0x1 << LPKG) | (0x0 << DLAV) | (0x1 << IE));

	if (CE_METHOD_IS_HMAC(ctx->hash_mode)) {
		if (ctx->hash_mode == CE_HASH_METHOD_HMAC_SHA1)
			task->main_cmd |= ((0x1 << HME) | (CE_HASH_METHOD_SHA1 << HASH_SEL));
		else  /* CE_METHOD_HMAC_SHA256 */
			task->main_cmd |= ((0x1 << HME) | (CE_HASH_METHOD_SHA256 << HASH_SEL));
	} else {
		/* HASH */
		task->main_cmd |= (ctx->hash_mode << HASH_SEL);
	}
}

void sunxi_ce_rng_mode_set(struct sunxi_ce_rng *rng)
{
	struct sunxi_ce_hash_task *task = rng->task;
	struct sunxi_ce_rng_usr_ctx *ctx = rng->usr_ctx;

	task->comm_ctl |=
		((ctx->channel_id << CHN) | (0x1 << LPKG) | (0x0 << DLAV) | (0x1 << IE));

	if (ctx->trng)
		task->main_cmd |= ((CE_RNG_METHOD_TRNG << RGB_SEL) | (CE_HASH_METHOD_SHA256 << HASH_SEL));
	else
		task->main_cmd |= ((CE_RNG_METHOD_PRNG << RGB_SEL) | (CE_HASH_METHOD_SHA1 << HASH_SEL));

	task->main_cmd |= (0 << CE_SUB_CMD_RELOAD_SHIFT);
}

void sunxi_ce_rsa_mode_set(struct sunxi_ce_rsa *rsa)
{
	struct sunxi_ce_task *task = rsa->task;
	struct sunxi_ce_rsa_usr_ctx *ctx = rsa->usr_ctx;

	task->chan_id  = ctx->channel_id;
	task->comm_ctl |= ctx->dir << CE_COMM_CTL_OP_DIR_SHIFT;
	task->comm_ctl |= CE_AYSM_METHOD_RSA << CE_COMM_CTL_METHOD_SHIFT;
}

void sunxi_ce_ecc_mode_set(struct sunxi_ce_ecc *ecc)
{
	struct sunxi_ce_task *task = ecc->task;
	struct sunxi_ce_ecc_usr_ctx *ctx = ecc->usr_ctx;

	task->chan_id  = ctx->channel_id;
	task->comm_ctl |= ctx->dir << CE_COMM_CTL_OP_DIR_SHIFT;
	task->comm_ctl |= CE_AYSM_METHOD_ECC << CE_COMM_CTL_METHOD_SHIFT;
	task->asym_ctl |= ctx->mode << CE_ASYM_CTL_RSA_OP_SHIFT;
}

static void sunxi_ce_keyselect_set(int key_bit_idx, struct sunxi_ce_task *task)
{
	task->sym_ctl |= key_bit_idx << CE_SYM_CTL_KEY_SELECT_SHIFT;
}

static void sunxi_ce_keysize_set(int keysize, struct sunxi_ce_task *task)
{
	int type = 0;

	switch (keysize) {
	case AES_KEYSIZE_192:
		type = CE_AES_KEY_SIZE_192;
		break;
	case AES_KEYSIZE_256:
		type = CE_AES_KEY_SIZE_256;
		break;
	default:
		type = CE_AES_KEY_SIZE_128;
		sunxi_warn(NULL, "key size default 128 bits\n");
		break;
	}

	task->sym_ctl |= (type << CE_SYM_CTL_KEY_SIZE_SHIFT);
}

void sunxi_ce_symm_key_set(struct sunxi_ce_symm *symm)
{
	int i = 0;
	int key_sel = CE_KEY_SELECT_INPUT;
	struct sunxi_ce_task *task = symm->task;
	struct sunxi_ce_symm_usr_ctx *ctx = symm->usr_ctx;

	while (sunxi_key_type_name_table[i].type != CE_KEY_SELECT_INPUT) {
		if (!strncasecmp(ctx->key_buffer, sunxi_key_type_name_table[i].name, AES_MIN_KEY_SIZE)) {
			key_sel = sunxi_key_type_name_table[i].type;
			memset(ctx->key_buffer, 0, ctx->key_length);
			break;
		}
		i++;
	}
	sunxi_debug(sunxi_ce_chip->dev, "The key select: %d\n", key_sel);

	sunxi_ce_keyselect_set(key_sel, task);
	sunxi_ce_keysize_set(ctx->key_length, task);
}

void sunxi_ce_cts_set_last_package_flag(struct sunxi_ce_task *task)
{
	task->sym_ctl |= CE_SYM_CTL_AES_CTS_LAST;
}

void sunxi_ce_ctr_addr_set(struct sunxi_ce_task *task, char *cnt, int size)
{
	dma_addr_t ctr_phy;

	ctr_phy = virt_to_phys(cnt);
	memcpy(task->ctr_addr, (void *)&ctr_phy, 4);
	sunxi_ce_ctr_bitwidth_set(task, CE_CTR_SIZE_128);
}

void sunxi_ce_cfb_bitwidth_set(struct sunxi_ce_task *task, int bitwidth)
{
	int val = 0;

	switch (bitwidth) {
	case CFB_WIDTH_1BIT:
		val = CE_CFB_WIDTH_1;
		break;
	case CFB_WIDTH_8BIT:
		val = CE_CFB_WIDTH_8;
		break;
	case CFB_WIDTH_64BIT:
		val = CE_CFB_WIDTH_64;
		break;
	case CFB_WIDTH_128BIT:
		val = CE_CFB_WIDTH_128;
		break;
	default:
		sunxi_err(NULL, "CFB mode not support %d width\n", bitwidth);
		break;
	}
	task->sym_ctl |= val << CE_SYM_CTL_CFB_WIDTH_SHIFT;
}

void sunxi_ce_ctr_bitwidth_set(struct sunxi_ce_task *task, int bitwidth)
{
	int val = 0;

	switch (bitwidth) {
	case CE_CTR_SIZE_16:
		val = CE_CTR_SIZE_16;
		break;
	case CE_CTR_SIZE_32:
		val = CE_CTR_SIZE_32;
		break;
	case CE_CTR_SIZE_64:
		val = CE_CTR_SIZE_64;
		break;
	case CE_CTR_SIZE_128:
		val = CE_CTR_SIZE_128;
		break;
	default:
		sunxi_err(NULL, "CTR mode not support %d width\n", bitwidth);
		break;
	}

	task->sym_ctl |= val << CE_SYM_CTL_CTR_SIZE_SHIFT;
}

void sunxi_ce_asym_width_set(struct sunxi_ce_task *task, int size)
{
	/* Width is aligned to word */
	task->asym_ctl |= DIV_ROUND_UP(size, 4);
}

void sunxi_ce_low_power_enable(void)
{
	u32 reg_val;

	reg_val = sunxi_ce_readl(CE_REG_LPC);
	reg_val |= CE_LOW_POWER_EN;
	sunxi_ce_writel(reg_val, CE_REG_LPC);
}

void sunxi_ce_ctrl_start(struct sunxi_ce_task *task, int type, int mode)
{
	if (task->task_phy_addr > CE_ADDR_U32_MAX) {
		sunxi_ce_writel(task->task_phy_addr & CE_ADDR_MASK, CE_REG_TSK0);
		sunxi_ce_writel(((unsigned long long)task->task_phy_addr >> 32), CE_REG_TSK1);
	} else {
		sunxi_ce_writel(task->task_phy_addr, CE_REG_TSK0);
	}

	if (type == CE_SYMM_METHOD_RAES) {
		sunxi_ce_writel(0x1 << CE_REG_TLR_RAES_TYPE_SHIFT, CE_REG_TLR);
	} else if (CE_IS_SYMM_XTS_MODE(type, mode)) {
		sunxi_ce_writel(0x1 << sunxi_ce_chip->data->xts_mode_offset, CE_REG_TLR);
	} else if (CE_IS_SYMM_NOT_XTS_MODE(type, mode)) {
		sunxi_ce_writel(0x1 << CE_REG_TLR_SYMM_TYPE_SHIFT, CE_REG_TLR);
	} else if (CE_METHOD_IS_ASYM(type)) {
		sunxi_ce_writel(0x1 << CE_REG_TLR_ASYM_TYPE_SHIFT, CE_REG_TLR);
	} else {
		sunxi_err(NULL, "not support this algorithm\n");
	}
}

void sunxi_ce_hash_rng_ctrl_start(struct sunxi_ce_hash_task *task)
{
	if (task->task_phy_addr > CE_ADDR_U32_MAX) {
		sunxi_ce_writel(task->task_phy_addr & CE_ADDR_MASK, CE_REG_TSK0);
		sunxi_ce_writel(((unsigned long long)task->task_phy_addr >> 32), CE_REG_TSK1);
	} else {
		sunxi_ce_writel(task->task_phy_addr, CE_REG_TSK0);
	}

	sunxi_ce_writel(0x1 << CE_REG_TLR_HASH_RBG_TYPE_SHIFT, CE_REG_TLR);
}

void sunxi_ce_irq_enable(u32 chan)
{
	int val = sunxi_ce_readl(CE_REG_ICR);

	val |= CE_CHAN_INT_ENABLE << chan;
	sunxi_ce_writel(val, CE_REG_ICR);
}

void sunxi_ce_irq_disable(u32 chan)
{
	int val = sunxi_ce_readl(CE_REG_ICR);

	val &= ~(CE_CHAN_INT_ENABLE << chan);
	sunxi_ce_writel(val, CE_REG_ICR);
}

void sunxi_ce_irq_clear(u32 chan)
{
	int val = 0;

	val = CE_CHAN_PENDING << (chan * 2);

	sunxi_ce_writel(val, CE_REG_ISR);
}

int sunxi_ce_irq_get(void)
{
	return sunxi_ce_readl(CE_REG_ISR);
}

void sunxi_ce_reset(void)
{
	reset_control_reset(sunxi_ce_chip->reset);
}

int sunxi_ce_error_status(u32 chan)
{
	return sunxi_ce_readl(CE_REG_ERR) & CE_REG_ESR_CHAN_MASK(chan);
}

void sunxi_ce_dump_task(struct sunxi_ce_task *task)
{
#ifdef DEBUG
	int i;
	dma_addr_t phy_addr;

	pr_debug("%s():\n", __func__);
	pr_debug("task_phy_addr     = 0x%llx\n", (u64)task->task_phy_addr);
	pr_debug("task->chan_id     = 0x%x\n", task->chan_id);
	pr_debug("task->comm_ctl    = 0x%x\n", task->comm_ctl);
	pr_debug("task->sym_ctl     = 0x%x\n", task->sym_ctl);
	pr_debug("task->asym_ctl    = 0x%x\n", task->asym_ctl);
	sunxi_ce_dma_addr_to_pa(task->key_addr, &phy_addr);
	pr_debug("task->key_addr    = 0x%llx\n", (u64)phy_addr);
	sunxi_ce_dma_addr_to_pa(task->iv_addr, &phy_addr);
	pr_debug("task->iv_addr     = 0x%llx\n", (u64)phy_addr);
	sunxi_ce_dma_addr_to_pa(task->ctr_addr, &phy_addr);
	pr_debug("task->ctr_addr    = 0x%llx\n", (u64)phy_addr);
	pr_debug("task->data_len    = 0x%x\n", task->data_len);

	for (i = 0; i < 8; i++) {
		sunxi_ce_dma_addr_to_pa(task->ce_sg[i].src_addr, &phy_addr);
		if (phy_addr) {
			pr_info("task->src[%d].addr = 0x%llx\n", i, (u64)phy_addr);
			pr_info("task->src[%d].len  = 0x%x\n", i, task->ce_sg[i].src_len);
		}
	}
	for (i = 0; i < 8; i++) {
		sunxi_ce_dma_addr_to_pa(task->ce_sg[i].dst_addr, &phy_addr);
		if (phy_addr) {
			pr_info("task->dst[%d].addr = 0x%llx\n", i, (u64)phy_addr);
			pr_info("task->dst[%d].len  = 0x%x\n", i, task->ce_sg[i].dst_len);
		}
	}
#endif
}

void sunxi_ce_dump_hash_rng_task(struct sunxi_ce_hash_task *task)
{
#ifdef DEBUG
	int i;
	dma_addr_t phy_addr;

	pr_debug("%s():\n", __func__);
	pr_debug("task_phy_addr        = 0x%llx\n", (u64)task->task_phy_addr);
	pr_debug("task->comm_ctl       = 0x%x\n", task->comm_ctl);
	pr_debug("task->main_cmd       = 0x%x\n", task->main_cmd);
	sunxi_ce_dma_addr_to_pa(task->data_len, &phy_addr);
	pr_debug("task->data_len       = 0x%llx\n", (u64)phy_addr);
	pr_debug("total_data_len       = %u\n", task->reserved[2]);

	for (i = 0; i < 8; i++) {
		sunxi_ce_dma_addr_to_pa(task->ce_sg[i].src_addr, &phy_addr);
		pr_info("task->ce_sg[%d].src_addr = 0x%llx\n", i, (u64)phy_addr);
		sunxi_ce_dma_addr_to_pa(task->ce_sg[i].dst_addr, &phy_addr);
		pr_info("task->ce_sg[%d].dst_addr = 0x%llx\n", i, (u64)phy_addr);
		pr_info("task->ce_sg[%d].src_len  = 0x%x\n", i, (task->ce_sg[i].src_len));
		pr_info("task->ce_sg[%d].dst_len  = 0x%x", i, (task->ce_sg[i].dst_len));
	}
#endif
}

void sunxi_ce_dump_reg(void)
{
#ifdef DEBUG
	pr_debug("%s():\n", __func__);
	pr_debug("[TSK]  0x%02x = 0x%08x\n", CE_REG_TSK0, sunxi_ce_readl(CE_REG_TSK0));
	pr_debug("[TSK]  0x%02x = 0x%08x\n", CE_REG_TSK1, sunxi_ce_readl(CE_REG_TSK1));
	pr_debug("[ICR]  0x%02x = 0x%08x\n", CE_REG_ICR, sunxi_ce_readl(CE_REG_ICR));
	pr_debug("[ISR]  0x%02x = 0x%08x\n", CE_REG_ISR, sunxi_ce_readl(CE_REG_ISR));
	pr_debug("[TLR]  0x%02x = 0x%08x\n", CE_REG_TLR, sunxi_ce_readl(CE_REG_TLR));
	pr_debug("[TSR]  0x%02x = 0x%08x\n", CE_REG_TSR, sunxi_ce_readl(CE_REG_TSR));
	pr_debug("[ERR]  0x%02x = 0x%08x\n", CE_REG_ERR, sunxi_ce_readl(CE_REG_ERR));
	pr_debug("[CSA]  0x%02x = 0x%08x\n", CE_REG_CSA, sunxi_ce_readl(CE_REG_CSA));
	pr_debug("[CDA]  0x%02x = 0x%08x\n", CE_REG_CDA, sunxi_ce_readl(CE_REG_CDA));
	pr_debug("[HCSA] 0x%02x = 0x%08x\n", CE_REG_HCSA, sunxi_ce_readl(CE_REG_HCSA));
	pr_debug("[HCDA] 0x%02x = 0x%08x\n", CE_REG_HCDA, sunxi_ce_readl(CE_REG_HCDA));
	pr_debug("[ACSA] 0x%02x = 0x%08x\n", CE_REG_ACSA, sunxi_ce_readl(CE_REG_ACSA));
	pr_debug("[ACDA] 0x%02x = 0x%08x\n", CE_REG_ACDA, sunxi_ce_readl(CE_REG_ACDA));
	pr_debug("[XCSA] 0x%02x = 0x%08x\n", CE_REG_XCSA, sunxi_ce_readl(CE_REG_XCSA));
	pr_debug("[XCDA] 0x%02x = 0x%08x\n", CE_REG_XCDA, sunxi_ce_readl(CE_REG_XCDA));
	pr_debug("[VER]  0x%02x = 0x%08x\n", CE_REG_VER, sunxi_ce_readl(CE_REG_VER));
	pr_debug("[LPC]  0x%02x = 0x%08x\n", CE_REG_VER, sunxi_ce_readl(CE_REG_LPC));
#endif
}
