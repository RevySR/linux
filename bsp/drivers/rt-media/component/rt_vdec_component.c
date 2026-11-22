/* SPDX-License-Identifier: GPL-2.0-or-later */

#include <linux/sched.h>
#include <linux/kthread.h>
#include <linux/wait.h>
#include <linux/delay.h>
#include <asm/uaccess.h>
#include <linux/module.h>
//#include <linux/g2d_driver.h>
#include <linux/fs.h>
#include <vin-video/vin_video_special.h>
#include "vin-isp/sunxi_isp.h"
#define LOG_TAG "rt_vdec_comp"
#include "rt_common.h"
#include "rt_vdec_component.h"
#include "rt_message.h"
#include "rt_semaphore.h"
#include <uapi/media/sunxi_camera_v2.h>
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
#include <uapi/rt-media/sun252iw1/uapi_rt_media.h>
#elif IS_ENABLED(CONFIG_ARCH_SUN300IW1)
#include <uapi/rt-media/sun300iw1/uapi_rt_media.h>
#else
#error arch is not supported by rt_media.
#endif

DEFINE_MUTEX(vdec_mutex);

typedef struct vdec_comp_ctx {
	VideoDecoderFast *vdecoder;
	rt_component_type *self_comp;
	comp_state_type state;
	vdec_comp_base_config base_config;

} vdec_comp_ctx;

//static native_osd_info *global_osd_info;

error_type vdec_comp_init(
	PARAM_IN comp_handle component)
{
	error_type error = ERROR_TYPE_OK;
	VConfigFast vconfig;

	memset(&vconfig, 0, sizeof(VConfigFast));

	rt_component_type *rt_component = (rt_component_type *)component;
	struct vdec_comp_ctx *vdec_comp = (struct vdec_comp_ctx *)rt_component->component_private;

	if (rt_component == NULL || vdec_comp == NULL) {
		RT_LOGE("vdec_comp_init: param error");
		return ERROR_TYPE_ILLEGAL_PARAM;
	}

	vdec_comp->vdecoder = VdecFastCreate();

	vconfig.src_width  = vdec_comp->base_config.src_width;
	vconfig.src_height = vdec_comp->base_config.src_height;
	vconfig.nInputFrameRegBufSize  = vdec_comp->base_config.nInputFrameRegBufSize;
	vconfig.nOutputFrameRegBufSize = vdec_comp->base_config.nOutputFrameRegBufSize;

	VdecFastInit(vdec_comp->vdecoder, &vconfig);

	return error;
}

error_type vdec_comp_stop(
	PARAM_IN comp_handle component)
{
	error_type error = ERROR_TYPE_OK;

	rt_component_type *rt_component = (rt_component_type *)component;
	struct vdec_comp_ctx *vdec_comp = (struct vdec_comp_ctx *)rt_component->component_private;

	if (rt_component == NULL || vdec_comp == NULL) {
		RT_LOGE("vdec_comp_stop: param error");
		return ERROR_TYPE_ILLEGAL_PARAM;
	}

	return error;
}

error_type vdec_comp_destroy(
	PARAM_IN comp_handle component)
{
	error_type error		= ERROR_TYPE_OK;
	rt_component_type *rt_component = (rt_component_type *)component;
	struct vdec_comp_ctx *vdec_comp = (struct vdec_comp_ctx *)rt_component->component_private;

	RT_LOGD("call vdec_comp_destroy");

	if (rt_component == NULL || vdec_comp == NULL) {
		RT_LOGE("vdec_comp_destroy: param error");
		return ERROR_TYPE_ILLEGAL_PARAM;
	}

	if (vdec_comp->vdecoder)
		VdecFastDestroy(vdec_comp->vdecoder);

	kfree(vdec_comp);

	return error;
}

error_type vdec_comp_set_config(
	PARAM_IN comp_handle component,
	PARAM_IN comp_index_type index,
	PARAM_IN void *param_data)
{
	error_type error		= ERROR_TYPE_OK;
	rt_component_type *rt_component = (rt_component_type *)component;
	struct vdec_comp_ctx *vdec_comp = (struct vdec_comp_ctx *)rt_component->component_private;

	if (rt_component == NULL || vdec_comp == NULL) {
		RT_LOGE("vdec_comp_set_config: param error");
		return ERROR_TYPE_ILLEGAL_PARAM;
	}

	switch (index) {
	case COMP_INDEX_VDEC_CONFIG_Base: {
		vdec_comp_base_config *base_config = (vdec_comp_base_config *)param_data;
		memcpy(&vdec_comp->base_config, base_config, sizeof(vdec_comp_base_config));
		break;
	}
	case COMP_INDEX_VDEC_CONFIG_DO_DECODE: {
		dec_reg_config *reg_config = (dec_reg_config *)param_data;
		RT_LOGD("VdecFastDecode: TODO");
		VdecFastDecode(vdec_comp->vdecoder, reg_config->reg_conf_data, reg_config->len);
		break;
	}
	default: {
		RT_LOGE("set_config: unspport index[%d]", index);
		break;
	}
	}

	return error;
}

static error_type vdec_comp_get_state(
	PARAM_IN comp_handle component,
	PARAM_OUT comp_state_type *pState)
{
	error_type error		= ERROR_TYPE_OK;
	rt_component_type *rt_component = (rt_component_type *)component;
	struct vdec_comp_ctx *vdec_comp = (struct vdec_comp_ctx *)rt_component->component_private;

	if (rt_component == NULL || vdec_comp == NULL) {
		RT_LOGE("vdec_comp get_state: param error");
		return ERROR_TYPE_ILLEGAL_PARAM;
	}

	*pState = vdec_comp->state;
	return error;
}

error_type vdec_comp_set_callbacks(
	PARAM_IN comp_handle component,
	PARAM_IN comp_callback_type *callback,
	PARAM_IN void *callback_data)
{
	error_type error		= ERROR_TYPE_OK;

	RT_LOGE("no support for vdec set_callbacks");

	return error;
}


error_type vdec_comp_component_init(PARAM_IN comp_handle component, const rt_media_config_s *pmedia_config)
{
	int i				= 0;
	int ret				= 0;
	error_type error		= ERROR_TYPE_OK;
	rt_component_type *rt_component = (rt_component_type *)component;
	struct vdec_comp_ctx *vdec_comp = NULL;

	vdec_comp = kmalloc(sizeof(struct vdec_comp_ctx), GFP_KERNEL);
	if (vdec_comp == NULL) {
		RT_LOGE("kmalloc for vdec_comp failed");
		error = ERROR_TYPE_NOMEM;
		goto EXIT;
	}
	memset(vdec_comp, 0, sizeof(struct vdec_comp_ctx));

	rt_component->component_private		= vdec_comp;
	rt_component->init					= vdec_comp_init;
	rt_component->stop					= vdec_comp_stop;
	rt_component->destroy				= vdec_comp_destroy;
	rt_component->set_callbacks			= vdec_comp_set_callbacks;
	rt_component->set_config			= vdec_comp_set_config;
	rt_component->get_state				= vdec_comp_get_state;

	vdec_comp->self_comp = rt_component;
	vdec_comp->state     = COMP_STATE_IDLE;

EXIT:

	return error;
}

