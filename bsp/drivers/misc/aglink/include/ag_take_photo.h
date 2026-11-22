/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * ag_take_photo.h
 *
 * Copyright (c) 2025
 * Allwinner Technology Co., Ltd. <www.allwinner.com>
 * laumy <liumingyuan@allwinnertech.com>
 *
 * take photo conctrl define for drivers
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 *
 */
#ifndef __AGLINK_AGLINK_TAKE_PHOTO_H
#define __AGLINK_AGLINK_TAKE_PHOTO_H

enum TAKE_PHOTO_CODE {
	TP_SUCCESS = 0,
	TP_NO_READY,
	TP_NO_MEM,
	TP_FAILED,
	TP_TIME_OUT,
};

struct wrapper_buff {
	uint8_t *data[2];
	uint64_t len[2];
};

typedef void (*photo_save_cb)(char *data, int len);

int aglink_take_photo_cache(struct sk_buff *skb);

int aglink_take_photo(int width,
		int height, int channel, struct sk_buff **skb, int photo_seg, int n_frames, int recv_index);

int aglink_take_photo_save_init(photo_save_cb cb);

void aglink_take_photo_save_deinit(void);

int aglink_get_rt_media_jpg_resolution(int channel, int *width, int *height);

void aglink_free_wrapeer_buff(struct sk_buff *skb, const char *func);

#endif
