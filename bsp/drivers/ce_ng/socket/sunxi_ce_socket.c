/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2025 Allwinner Technology Co.,Ltd. All rights reserved. */

#include <linux/dma-mapping.h>
#include <linux/scatterlist.h>
#include "sunxi_ce_socket.h"
#include "sunxi_ce_hw.h"
#include "sunxi_ce_common.h"

struct sunxi_ce_comm_ctx {
	u32 flow;
	u32 flags;
};

struct sunxi_crypto {
	union {
		struct skcipher_alg	symm;
		struct akcipher_alg	asym;
		struct ahash_alg	hash;
		struct rng_alg		rng;
	} alg;
};

/* Symmetric algorithm context */
struct sunxi_ce_symm_ctx {
	struct sunxi_ce_comm_ctx comm;
	u8 key[AES_MAX_KEY_SIZE];
	u32 key_size;
	u8 iv[AES_BLOCK_SIZE];
	u32 iv_size;
};

static int sunxi_ce_symm_setkey(struct crypto_skcipher *tfm, const u8 *key,
			unsigned int keylen)
{
	struct sunxi_ce_symm_ctx *ctx = crypto_skcipher_ctx(tfm);

	if (keylen != AES_KEYSIZE_128 && keylen != AES_KEYSIZE_192 &&
		keylen != AES_KEYSIZE_256) {
		return -EINVAL;
	}

	memcpy(ctx->key, key, keylen);
	ctx->key_size = keylen;

	return 0;
}

int sunxi_ce_chan_request(struct sunxi_ce_comm_ctx *comm)
{
	int i;

	for (i = 0; i < SUNXI_CE_CHAN_NUM; i++) {
		if (sunxi_ce_chip->channel[i].used == SUNXI_CE_FLOW_AVAILABLE) {
			sunxi_ce_chip->channel[i].used = SUNXI_CE_FLOW_UNAVAILABLE;
			init_completion(&sunxi_ce_chip->channel[i].done);
			comm->flow = i;
			return 0;
		}
	}

	return -EAGAIN;
}

void sunxi_ce_flow_release(struct sunxi_ce_comm_ctx *comm)
{
	if (comm->flow >= 0 && comm->flow < SUNXI_CE_CHAN_NUM) {
		sunxi_ce_chip->channel[comm->flow].used = SUNXI_CE_FLOW_AVAILABLE;
		sunxi_ce_chip->channel[comm->flow].buf_pendding = 0;
	}
}

static int sunxi_ce_symm_crypt(struct skcipher_request *req, int dir, int method, int mode)
{
	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
	struct sunxi_ce_symm_ctx *ctx = crypto_skcipher_ctx(tfm);
	struct sunxi_ce_symm_usr_ctx symm_ctx;
	struct sunxi_ce_usr_ctx usr_ctx;
	struct sunxi_ce_task *task;
	struct scatterlist *sg;
	int i = 0, ret = 0;

	/* Request a channel */
	ret = sunxi_ce_chan_request(&ctx->comm);
	if (ret < 0) {
		sunxi_err(sunxi_ce_chip->dev, "Failed to request channel");
		return ret;
	}

	/* Initialize context */
	memset(&symm_ctx, 0, sizeof(symm_ctx));
	symm_ctx.method = method;
	symm_ctx.aes_mode = mode;
	symm_ctx.dir = dir;
	symm_ctx.channel_id = ctx->comm.flow;
	symm_ctx.key_buffer = ctx->key;
	symm_ctx.key_length = ctx->key_size;

	/* Set IV if needed */
	if (req->iv) {
		symm_ctx.iv_buffer = req->iv;
		symm_ctx.iv_length = crypto_skcipher_ivsize(tfm);
	}

	usr_ctx.type = SYMM_ALGO;
	usr_ctx.ctx.symm = &symm_ctx;

	/* Allocate task */
	task = kzalloc(sizeof(struct sunxi_ce_task), GFP_KERNEL);
	if (!task) {
		ret = -ENOMEM;
		goto release_flow;
	}

	/* Setup task */
	sunxi_ce_mode_set(task, dir, method);
	sunxi_ce_key_set(task, &symm_ctx);
	if (req->iv) {
		sunxi_ce_iv_set(task, symm_ctx.iv_phy);
	}

	/* Process scatterlist */
	sg = req->src;
	for (i = 0; sg && i < SUNXI_CE_SCATTERS_PER_TASK - 1; i++) {
		symm_ctx.src_length += sg->length;
		sg = sg_next(sg);
	}
	sunxi_ce_data_len_set(task, symm_ctx.src_length);

	/* Setup scatter-gather for the task */
	sg = req->src;
	i = 0;
	for (i = 0; i < SUNXI_CE_SCATTERS_PER_TASK - 1 && sg; i++) {
		phys_addr_t src_phy = sg_dma_address(sg);
		phys_addr_t dst_phy = sg_dma_address(req->dst + i);
		memcpy(task->ce_sg[i].src_addr, (void *)&src_phy, 4);
		task->ce_sg[i].src_len = sg->length;
		memcpy(task->ce_sg[i].dst_addr, (void *)&dst_phy, 4);
		task->ce_sg[i].dst_len = sg->length;
		sg = sg_next(sg);
	}

	/* Submit task to hardware */
	sunxi_ce_ctrl_start(task, method, mode);

	/* Wait for completion */
	ret = wait_for_completion_timeout(&sunxi_ce_chip->channel[ctx->comm.flow].done,
					   msecs_to_jiffies(5000));
	if (!ret) {
		sunxi_err(sunxi_ce_chip->dev, "Crypto operation timeout");
		ret = -ETIMEDOUT;
	} else {
		ret = 0;
	}

	kfree(task);

release_flow:
	sunxi_ce_flow_release(&ctx->comm);

	return ret;
}

static int sunxi_ce_aes_ecb_encrypt(struct skcipher_request *req)
{
	return sunxi_ce_symm_crypt(req,
		CE_SYMM_DIR_ENCRYPT, SUNXI_CE_METHOD_AES, CE_SYMM_MODE_ECB);
}

static int sunxi_ce_aes_ecb_decrypt(struct skcipher_request *req)
{
	return sunxi_ce_symm_crypt(req,
		CE_SYMM_DIR_DECRYPT, SUNXI_CE_METHOD_AES, CE_SYMM_MODE_ECB);
}

static int sunxi_ce_symm_init(struct crypto_skcipher *tfm)
{
	struct sunxi_ce_symm_ctx *ctx = crypto_skcipher_ctx(tfm);

	memset(ctx, 0, sizeof(*ctx));
	ctx->comm.flags = 0;

	return 0;
}

static void sunxi_ce_symm_exit(struct crypto_skcipher *tfm)
{
	/* Nothing to do */
}

#define DECLARE_CE_SYMM_ALG(utype, ltype, lmode, iv_size) \
{ \
	.alg.symm = { \
		.base = { \
			.cra_name	     = #lmode"("#ltype")", \
			.cra_driver_name = "ce-"#lmode"-"#ltype, \
			.cra_flags	     = CRYPTO_ALG_ASYNC, \
			.cra_blocksize   = utype##_BLOCK_SIZE, \
			.cra_alignmask   = 3, \
			.cra_priority    = 260, \
			.cra_ctxsize     = sizeof(struct sunxi_ce_symm_ctx), \
			.cra_module      = THIS_MODULE, \
		}, \
		.setkey      = sunxi_ce_symm_setkey, \
		.encrypt     = sunxi_ce_##ltype##_##lmode##_encrypt, \
		.decrypt     = sunxi_ce_##ltype##_##lmode##_decrypt, \
		.min_keysize = utype##_MIN_KEY_SIZE, \
		.max_keysize = utype##_MAX_KEY_SIZE, \
		.ivsize	     = iv_size, \
		.exit        = sunxi_ce_symm_exit, \
		.init        = sunxi_ce_symm_init, \
	} \
}

static struct sunxi_crypto sunxi_ce_symm[] = {
	/* Use sunxi_ce_aes_ecb_encrypt and sunxi_ce_aes_ecb_decrypt */
	DECLARE_CE_SYMM_ALG(AES, aes, ecb, 0),
	// DECLARE_CE_SYMM_ALG(AES, aes, cbc, AES_MIN_KEY_SIZE),
	// DECLARE_CE_SYMM_ALG(AES, aes, ctr, AES_MIN_KEY_SIZE),
	// DECLARE_CE_SYMM_ALG(AES, aes, cts, AES_MIN_KEY_SIZE),
	// DECLARE_CE_SYMM_ALG(AES, aes, ofb, AES_MIN_KEY_SIZE),
	// DECLARE_CE_SYMM_ALG(AES, aes, cfb1, AES_MIN_KEY_SIZE),
	// DECLARE_CE_SYMM_ALG(AES, aes, cfb8, AES_MIN_KEY_SIZE),
	// DECLARE_CE_SYMM_ALG(AES, aes, cfb64, AES_MIN_KEY_SIZE),
	// DECLARE_CE_SYMM_ALG(DES, des, ecb, 0),
};

int sunxi_ce_socket_register(void)
{
	int i;
	int err = 0;
	int fail_cnt = 0;

	for (i = 0; i < ARRAY_SIZE(sunxi_ce_symm); i++) {
		struct skcipher_alg *symm = &sunxi_ce_symm[i].alg.symm;
		sunxi_debug(NULL, "Register %s...\n", symm->base.cra_name);
		err = crypto_register_skcipher(symm);
		if (err) {
			fail_cnt++;
			sunxi_err(NULL, "%s(): %s failed! return %d\n", __func__, symm->base.cra_name, err);
			continue;
		}
	}

	err = fail_cnt ? -fail_cnt : 0;
	return err;
}

void sunxi_ce_socket_unregister(void)
{
	int i;

	for (i = 0; i < ARRAY_SIZE(sunxi_ce_symm); i++)
		crypto_unregister_skcipher(&sunxi_ce_symm[i].alg.symm);
}