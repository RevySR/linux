
/*
 * Copyright (c) 2008-2016 Allwinner Technology Co. Ltd.
 * All rights reserved.
 *
 * File : vdecoder.h
 * Description :
 * History :
 *   Author  : xyliu <xyliu@allwinnertech.com>
 *   Date    : 2016/04/13
 *   Comment :
 *
 *
 */

#ifndef VDECODER_FAST_H
#define VDECODER_FAST_H

#ifdef CONFIG_AW_VIDEO_KERNEL_ENC
#else
#include <stdint.h>
#include <stdlib.h>
#include <unistd.h>
#endif

//#include "typedef.h"
//#include "vbasetype.h"
//#include "veInterface.h"
//#include <sc_interface.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef void *VideoDecoderFast;

typedef struct VCONFIGFAST {
	unsigned int src_width;
	unsigned int src_height;
	unsigned int nInputFrameRegBufSize;
	unsigned int nOutputFrameRegBufSize;
} VConfigFast;

VideoDecoderFast *VdecFastCreate(void);
int VdecFastInit(VideoDecoderFast *pDecoder, VConfigFast *pVconfig);
int VdecFastDecode(VideoDecoderFast *pDecoder, void __user *reg_conf_data, unsigned int len);
void VdecFastDestroy(VideoDecoderFast *pDecoder);

#ifdef __cplusplus
}
#endif

#endif
