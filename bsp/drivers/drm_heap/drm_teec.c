// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2025 Allwinner Technology Co.,Ltd. All rights reserved. */
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/mm.h>
#include <linux/tee_drv.h>
#include <linux/uuid.h>
#include <sunxi-log.h>
#include "third-party/heap-helpers.h"
#include <sunxi-drm-heap.h>

#define TA_SECUER_MEM_UUID	UUID_INIT(0x4d78d2ea, 0xa631, 0x70fb, \
					  0xaa, 0xa7, 0x87, 0xc2, 0xb5, 0x77, 0x30, 0x52)


enum {
    MSG_ADPATER_INIT = 1,
    MSG_ADPATER_EXIT = 15,
};

struct optee_drm_private {
	struct device *dev;
	struct tee_context *ctx;
	u32 session_id;
};


static int invoke_optee_drm_enable(struct optee_drm_private *optee_drm_priv, bool enable)
{
	int ret = 0;
	struct device *dev = optee_drm_priv->dev;
	struct tee_ioctl_invoke_arg inv_arg;
	struct tee_param param[4];

	memset(&inv_arg, 0, sizeof(inv_arg));
	memset(&param, 0, sizeof(param));

	/* Invoke function of Trusted App */
	inv_arg.func = enable ? MSG_ADPATER_INIT : MSG_ADPATER_EXIT;
	inv_arg.session = optee_drm_priv->session_id;
	inv_arg.num_params = 4;

	/* Fill invoke cmd params */
	param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_NONE;

	ret = tee_client_invoke_func(optee_drm_priv->ctx, &inv_arg, param);
	if ((ret < 0) || (inv_arg.ret != 0)) {
		sunxi_err(dev, "DRM invoke err: %x\n", inv_arg.ret);
		return -EINVAL;
	}

	return 0;
}

static int optee_ctx_match(struct tee_ioctl_version_data *ver, const void *data)
{
	if (ver->impl_id == TEE_IMPL_ID_OPTEE)
		return 1;
	else
		return 0;
}

static int sunxi_drm_teec_en(struct device *dev, bool enable)
{
	const uuid_t ta_uuid = TA_SECUER_MEM_UUID;
	int ret = 0, err = -ENODEV;
	struct tee_ioctl_open_session_arg sess_arg;
	struct optee_drm_private optee_drm_priv;

	memset(&sess_arg, 0, sizeof(sess_arg));

	/* Open context with TEE driver */
	optee_drm_priv.ctx = tee_client_open_context(NULL, optee_ctx_match, NULL, NULL);
	if (IS_ERR(optee_drm_priv.ctx)) {
		sunxi_err(dev, "Fail to open tee client context\n");
		return -ENODEV;
	}

	/* Open session with Trusted App */
	export_uuid(sess_arg.uuid, &ta_uuid);
	sess_arg.clnt_login = TEE_IOCTL_LOGIN_PUBLIC;
	sess_arg.num_params = 0;
	ret = tee_client_open_session(optee_drm_priv.ctx, &sess_arg, NULL);
	if ((ret < 0) || (sess_arg.ret != 0)) {
		sunxi_err(dev, "tee_client_open_session failed, err: %x\n", sess_arg.ret);
		err = -EINVAL;
		goto out_ctx;
	}
	optee_drm_priv.session_id = sess_arg.session;
	optee_drm_priv.dev = dev;

	err = invoke_optee_drm_enable(&optee_drm_priv, enable);
	if (err)
		goto out_sess;

out_sess:
	tee_client_close_session(optee_drm_priv.ctx, optee_drm_priv.session_id);
out_ctx:
	tee_client_close_context(optee_drm_priv.ctx);

	return err;
}

/* `dev` is just for printing. Could be NULL. */
int sunxi_drm_teec_init(struct device *dev, phys_addr_t start, size_t size)
{
	(void)start;
	(void)size;
	return sunxi_drm_teec_en(dev, true);
}
EXPORT_SYMBOL_GPL(sunxi_drm_teec_init);

/* `dev` is just for printing. Could be NULL. */
int sunxi_drm_teec_exit(struct device *dev, phys_addr_t start, size_t size)
{
	(void)start;
	(void)size;
	return sunxi_drm_teec_en(dev, false);
}
EXPORT_SYMBOL_GPL(sunxi_drm_teec_exit);

#if IS_ENABLED(CONFIG_AW_DRM_DYNAMIC_BITMAP)

#define PTA_BITMAP_UUID	    UUID_INIT(0xc5cc7feb, 0xe4f9, 0x467f, \
					  0x0d, 0xb8, 0xb7, 0xba, 0xdd, 0x5b, 0x4c, 0x4f)

enum {
	PTA_CMD_BMP_QUERY	= 0,
	PTA_CMD_BMP_SETUP 	= 1,
	PTA_CMD_BMP_DESTORY	= 2,
};

static struct tee_shm *__optee_fill_mappages_to_shm(struct optee_drm_private *optee_drm_priv,
						    struct heap_helper_buffer *hb, size_t page_info_bufsz)
{
	struct tee_shm *shm_page_info = 0;
	uint32_t *page_info_buf = NULL;
	pgoff_t pa_idx;
	uint32_t num_pages_per_block;
	struct sunxi_drm_bitmap_info bitmap_info;

	shm_page_info = tee_shm_alloc(optee_drm_priv->ctx, page_info_bufsz,
						TEE_SHM_MAPPED | TEE_SHM_DMA_BUF);
	if (IS_ERR(shm_page_info)) {
		sunxi_err(NULL, "failed with tee_shm_alloc: %lx\n", PTR_ERR(shm_page_info));
		return NULL;
	}

	/**
	 * After mapping the optee shared memory into the kernel VA,
	 * the shared memory can be accessed through page_info_buf.
	 */
	page_info_buf = (uint32_t *)tee_shm_get_va(shm_page_info, 0);
	if (IS_ERR(page_info_buf)) {
		sunxi_err(NULL, "failed to get va for shm: %lx\n", PTR_ERR(page_info_buf));
		tee_shm_free(shm_page_info);
		return NULL;
	}

	/* Calculate the number of pages required per granule */
	sunxi_drm_bitmap_get_info(&bitmap_info);
	num_pages_per_block = bitmap_info.bitmap_granule_kB * 1024 / PAGE_SIZE;
	sunxi_debug(NULL, "hb->pagecount = %ld, num_pages_per_block = %u, page_info_bufsz = %zu\n",
		    hb->pagecount, num_pages_per_block, page_info_bufsz);

	/* Fill the physical address array with the first page of each granule */
	for (pa_idx = 0; pa_idx < hb->pagecount / num_pages_per_block; pa_idx++) {
		//SetPageReserved(hb->pages[pg]);
		page_info_buf[pa_idx] = (uint32_t)page_to_phys(hb->pages[pa_idx * num_pages_per_block]);
		//sunxi_debug(NULL, "[DYN_DRM_BITMAP] page_info_buffer[%ld] = 0x%x\n", pg, page_info_buffer[pg]);
		//flush_dcache_page();
	}
	return shm_page_info;
}

static int __invoke_drm_bitmap_query(struct optee_drm_private *optee_drm_priv, struct sunxi_drm_bitmap_info *info)
{
	int ret = 0;
	struct tee_ioctl_invoke_arg inv_arg;
	struct tee_param param;

	memset(&inv_arg, 0, sizeof(inv_arg));
	memset(&param, 0, sizeof(param));

	/* Invoke function of Trusted App */
	inv_arg.func = PTA_CMD_BMP_QUERY;
	inv_arg.session = optee_drm_priv->session_id;
	inv_arg.num_params = 1;

	/* Fill invoke cmd params - all parameters are value output type */
	param.attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT;

	ret = tee_client_invoke_func(optee_drm_priv->ctx, &inv_arg, &param);
	if ((ret < 0) || (inv_arg.ret != 0)) {
		sunxi_err(NULL, "DRM bitmap query info invoke err: %x\n", inv_arg.ret);
		return -EINVAL;
	}

	/* Parse returned info from param values */
	info->is_bitmap_enabled = param.u.value.a;
	info->bitmap_granule_kB = param.u.value.b;

	sunxi_info(NULL, "bitmap query info: support=%u, granule=%uKB\n",
		    info->is_bitmap_enabled, info->bitmap_granule_kB);

	return 0;
}

static int __invoke_drm_bitmap_setup(struct optee_drm_private *optee_drm_priv, struct heap_helper_buffer *hb,
									struct tee_shm *shm_page_info, size_t page_info_bufsz)
{
	int ret = 0;
	struct tee_ioctl_invoke_arg inv_arg;
	struct tee_param param[4];
	uint32_t num_pages_per_block;
	struct sunxi_drm_bitmap_info bitmap_info;

	memset(&inv_arg, 0, sizeof(inv_arg));
	memset(&param, 0, sizeof(param));

	/* Calculate the number of pages required per granule */
	sunxi_drm_bitmap_get_info(&bitmap_info);
	num_pages_per_block = bitmap_info.bitmap_granule_kB * 1024 / PAGE_SIZE;

	/* Invoke function of Trusted App */
	inv_arg.func = PTA_CMD_BMP_SETUP;
	inv_arg.session = optee_drm_priv->session_id;
	inv_arg.num_params = 4;

	/* Fill invoke cmd params */
	param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INOUT;
	param[0].u.memref.shm = shm_page_info;
	param[0].u.memref.size = page_info_bufsz;
	param[0].u.memref.shm_offs = 0;
	param[1].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT;
	param[1].u.value.a = hb->pagecount / num_pages_per_block;
	param[1].u.value.b = (uintptr_t)hb->xaddr;

	//ndump((void *)page_info_buffer, page_info_buffer_size);
	sunxi_debug(NULL, "bitmap PTA setup page_info_bufsz: 0x%zx, pagecount: 0x%llx, ta_va: 0x%llx", \
		param[0].u.memref.size, param[1].u.value.a, param[1].u.value.b);
	ret = tee_client_invoke_func(optee_drm_priv->ctx, &inv_arg, param);
	if ((ret < 0) || (inv_arg.ret != 0)) {
		sunxi_err(NULL, "DRM invoke err: %x\n", inv_arg.ret);
		return -EINVAL;
	}

	return 0;
}

static int __invoke_drm_bitmap_destory(struct optee_drm_private *optee_drm_priv, uintptr_t ta_vaddr)
{
	int ret = 0;
	struct tee_ioctl_invoke_arg inv_arg;
	struct tee_param param[4];

	memset(&inv_arg, 0, sizeof(inv_arg));
	memset(&param, 0, sizeof(param));

	/* Invoke function of Trusted App */
	inv_arg.func = PTA_CMD_BMP_DESTORY;
	inv_arg.session = optee_drm_priv->session_id;
	inv_arg.num_params = 4;

	/* Fill invoke cmd params */
	param[0].attr = TEE_IOCTL_PARAM_ATTR_TYPE_VALUE_OUTPUT;
	param[0].u.value.a = ta_vaddr;

	sunxi_debug(NULL, "bitmap PTA destory ta_vaddr: %llx", param[0].u.value.a);
	ret = tee_client_invoke_func(optee_drm_priv->ctx, &inv_arg, param);
	if ((ret < 0) || (inv_arg.ret != 0)) {
		dev_err(NULL, "DRM invoke err: %x\n", inv_arg.ret);
		return -EINVAL;
	}

	return 0;
}

int sunxi_drm_teec_bitmap_query(struct sunxi_drm_bitmap_info *info)
{
	struct tee_ioctl_open_session_arg sess_arg;
	struct optee_drm_private optee_drm_priv;
	int ret;
	const uuid_t pta_uuid = PTA_BITMAP_UUID;

	if (!info)
		return -EINVAL;

	memset(&sess_arg, 0, sizeof(sess_arg));
	memset(&optee_drm_priv, 0, sizeof(optee_drm_priv));

	optee_drm_priv.ctx = tee_client_open_context(NULL, optee_ctx_match, NULL, NULL);
	if (IS_ERR(optee_drm_priv.ctx)) {
		sunxi_err(NULL, "Open context fail, Not support DRM bitmap with PTA\n");
		return -ENODEV;
	}

	export_uuid(sess_arg.uuid, &pta_uuid);
	sess_arg.clnt_login = TEE_IOCTL_LOGIN_PUBLIC;
	sess_arg.num_params = 0;
	ret = tee_client_open_session(optee_drm_priv.ctx, &sess_arg, NULL);
	optee_drm_priv.session_id = sess_arg.session;
	if ((ret < 0) || (sess_arg.ret != 0)) {
		sunxi_err(NULL, "Open session fail, Not support DRM bitmap with PTA\n");
		ret = -EINVAL;
		goto out_ctx;
	}

	/* Call bitmap PTA query info invoke cmd */
	ret = __invoke_drm_bitmap_query(&optee_drm_priv, info);

	tee_client_close_session(optee_drm_priv.ctx, optee_drm_priv.session_id);
out_ctx:
	tee_client_close_context(optee_drm_priv.ctx);

	return ret;
}
EXPORT_SYMBOL_GPL(sunxi_drm_teec_bitmap_query);

int sunxi_drm_teec_bitmap_setup(struct heap_helper_buffer *hb, size_t page_info_bufsz)
{
	struct tee_ioctl_open_session_arg sess_arg;
	struct tee_shm *shm_page_info = NULL;
	struct optee_drm_private optee_drm_priv;
	int ret;
	const uuid_t pta_uuid = PTA_BITMAP_UUID;

	sunxi_debug(NULL, "Begin\n");
	memset(&sess_arg, 0, sizeof(sess_arg));
	memset(&optee_drm_priv, 0, sizeof(optee_drm_priv));

	optee_drm_priv.ctx = tee_client_open_context(NULL, optee_ctx_match, NULL, NULL);
	if (IS_ERR(optee_drm_priv.ctx)) {
		sunxi_err(NULL, "Open context fail, Not support DRM bitmap with PTA\n");
		return -ENODEV;
	}

	export_uuid(sess_arg.uuid, &pta_uuid);
	sess_arg.clnt_login = TEE_IOCTL_LOGIN_PUBLIC;
	sess_arg.num_params = 0;
	ret = tee_client_open_session(optee_drm_priv.ctx, &sess_arg, NULL);
	optee_drm_priv.session_id = sess_arg.session;
	if ((ret < 0) || (sess_arg.ret != 0)) {
		sunxi_err(NULL, "Open session fail, Not support DRM bitmap with PTA\n");
		ret = -EINVAL;
		goto out_ctx;
	}

	/* Alloc optee shm and fill in the pages to be mapped */
	shm_page_info = __optee_fill_mappages_to_shm(&optee_drm_priv, hb, page_info_bufsz);
	if (IS_ERR(shm_page_info))
		goto out_sess;

	/* Call bitmap PTA setup invoke cmd */
	ret = __invoke_drm_bitmap_setup(&optee_drm_priv, hb, shm_page_info, page_info_bufsz);
	if (ret < 0)
		goto out_shm;

	sunxi_debug(NULL, "Done\n");
out_shm:
	tee_shm_free(shm_page_info);
	shm_page_info = NULL;
out_sess:
	tee_client_close_session(optee_drm_priv.ctx, optee_drm_priv.session_id);
out_ctx:
	tee_client_close_context(optee_drm_priv.ctx);

	return ret;
}
EXPORT_SYMBOL_GPL(sunxi_drm_teec_bitmap_setup);

void sunxi_drm_teec_bitmap_destroy(uintptr_t ta_vaddr)
{
	struct tee_ioctl_open_session_arg sess_arg;
	struct optee_drm_private optee_drm_priv;
	int ret;
	const uuid_t pta_uuid = PTA_BITMAP_UUID;

	sunxi_debug(NULL, "Begin");
	memset(&sess_arg, 0, sizeof(sess_arg));
	memset(&optee_drm_priv, 0, sizeof(optee_drm_priv));

	optee_drm_priv.ctx = tee_client_open_context(NULL, optee_ctx_match, NULL, NULL);
	if (IS_ERR(optee_drm_priv.ctx)) {
		sunxi_err(NULL, "Open context fail, Not support DRM bitmap with PTA\n");
		return;
	}

	export_uuid(sess_arg.uuid, &pta_uuid);
	sess_arg.clnt_login = TEE_IOCTL_LOGIN_PUBLIC;
	sess_arg.num_params = 0;
	ret = tee_client_open_session(optee_drm_priv.ctx, &sess_arg, NULL);
	optee_drm_priv.session_id = sess_arg.session;
	if ((ret < 0) || (sess_arg.ret != 0)) {
		sunxi_err(NULL, "Open session fail, Not support DRM bitmap with PTA\n");
		goto out_ctx;
	}

	/* Call bitmap PTA destory invoke cmd */
	ret = __invoke_drm_bitmap_destory(&optee_drm_priv, ta_vaddr);
	if (ret)
		goto out_sess;

	sunxi_debug(NULL, "Done");
out_sess:
	tee_client_close_session(optee_drm_priv.ctx, optee_drm_priv.session_id);
out_ctx:
	tee_client_close_context(optee_drm_priv.ctx);
}
EXPORT_SYMBOL_GPL(sunxi_drm_teec_bitmap_destroy);

#endif /* CONFIG_AW_DRM_DYNAMIC_BITMAP */
