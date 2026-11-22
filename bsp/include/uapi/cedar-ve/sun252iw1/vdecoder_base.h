/*
* Copyright (c) 2008-2016 Allwinner Technology Co. Ltd.
* All rights reserved.
*
* File : cedarv_ve.h
* Description : Video engine driver API, Don't modify it in user space.
* History :
*   Author  : xyliu <xyliu@allwinnertech.com>
*   Date    : 2016/04/13
*   Comment :
*/
/* Notice: It's video engine driver API, Don't modify it in user space. */
#ifndef _VDEOCDER_BASE_SUN252IW1_H_
#define _VDEOCDER_BASE_SUN252IW1_H_

#include <linux/ioctl.h>
typedef struct rt_media_dec_reg_config {
	unsigned int  len;
	void *reg_conf_data;
} rt_media_dec_reg_config;

typedef struct rt_media_config_vdec_s {
	unsigned int src_width;
	unsigned int src_height;
	unsigned int inputFrame_RegBufSize;
	unsigned int outputFrame_RegBufSize;
} rt_media_config_vdec_s;

#endif

