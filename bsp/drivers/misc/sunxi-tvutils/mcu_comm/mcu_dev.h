/* SPDX-License-Identifier: GPL-2.0-or-later */
/* Copyright(c) 2024 - 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner SoCs mcu_comm driver.
 *
 * Copyright (C) 2024 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 */
#include <linux/version.h>

#ifndef __MCU_COMM_DEV_H__
#define __MCU_COMM_DEV_H__
/* Definition of mcu communication */

#define DATASEG_LEN (128)
#define MCU_COMM_BUFCOUNT_MAX 128
#define MAX_PACKAGE_COUNT (1 << 4)  // 4 bit

typedef struct _tagMcuCommParam {
	unsigned int BufLen;
	unsigned char Buffer[MCU_COMM_BUFCOUNT_MAX];
} McuCommParam_t;

typedef struct _tagMCUCOMMPrivate {
	wait_queue_head_t InputQueue;
	unsigned int inuse;
} McuCommPrivate_t;

typedef struct _tagMCURequest {
    McuCommParam_t Param;
    struct list_head items; /**< Request list linkpoint*/
} McuRequest_t;

typedef struct _tagMCUPackage {
    unsigned char total;
    unsigned char stamp;
    unsigned char validlen;
    unsigned char data[DATASEG_LEN];  // maximum
    struct list_head items;           /**< Package list linkpoint*/
} McuPackage_t;

void McuComm_InitReq(void);

McuRequest_t *McuComm_GetFreeTrans(void);
McuRequest_t *McuComm_GetTrans(void);
void McuComm_AddNewTrans(McuRequest_t *pRequest);
void McuComm_FreeTrans(McuRequest_t *pRequest);

McuRequest_t *McuComm_GetFreeRecv(void);
McuRequest_t *McuComm_GetRecv(void);
void McuComm_AddNewRecv(McuRequest_t *pRequest);
void McuComm_RestoreRecv(McuRequest_t *pRequest);
void McuComm_FreeRecv(McuRequest_t *pRequest);
unsigned int McuComm_IsRecvDataReady(void);
unsigned int McuComm_FetchRecvDataSize(unsigned int *pSize);

McuPackage_t *McuComm_GetFreePack(void);
McuPackage_t *McuComm_GetPack(void);
void McuComm_AddNewPack(McuPackage_t *pPackage);
void McuComm_FreePack(McuPackage_t *pPackage);

#endif
