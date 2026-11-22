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
#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/fs.h>
#include <linux/init.h>
#include <linux/slab.h>
#include <linux/wait.h>
#include <linux/interrupt.h>
#include <asm/irq.h>

#include "mcu_comm.h"
#include "mcu_dev.h"

#define MCU_REQUEST_COUNT 20
static McuRequest_t TransmitArray[MCU_REQUEST_COUNT];  // transmit data buffer
static McuRequest_t ReceiveArray[MCU_REQUEST_COUNT];   // receive data buffer
static McuPackage_t PackageArray[MAX_PACKAGE_COUNT];   // receive package buffer

static struct semaphore TransListSem;
static struct semaphore RecvListSem;
// static struct semaphore PackListSem;

static LIST_HEAD(FreeTransListRoot);
static LIST_HEAD(NewTransListRoot);
static LIST_HEAD(FreeRecvListRoot);
static LIST_HEAD(NewRecvListRoot);
static LIST_HEAD(FreePackListRoot);
static LIST_HEAD(NewPackListRoot);

void McuComm_InitReq(void)
{
	int i;

	INIT_LIST_HEAD(&FreeTransListRoot);
	INIT_LIST_HEAD(&NewTransListRoot);
	INIT_LIST_HEAD(&FreeRecvListRoot);
	INIT_LIST_HEAD(&NewRecvListRoot);
	INIT_LIST_HEAD(&FreePackListRoot);
	INIT_LIST_HEAD(&NewPackListRoot);

	for (i = 0; i < MCU_REQUEST_COUNT; i++) {
		list_add_tail(&TransmitArray[i].items, &FreeTransListRoot);
		list_add_tail(&ReceiveArray[i].items, &FreeRecvListRoot);
	}
	for (i = 0; i < MAX_PACKAGE_COUNT; i++) {
		list_add_tail(&PackageArray[i].items, &FreePackListRoot);
	}

	sema_init(&TransListSem, 1);
	sema_init(&RecvListSem, 1);
	// sema_init(&PackListSem, 1);
	return;
}

McuRequest_t *McuComm_GetFreeTrans(void)
{
	struct list_head *pos1;
	struct list_head *pos2;
	McuRequest_t *pRet = NULL;
	if (down_interruptible(&TransListSem))
		return pRet;
	list_for_each_safe(pos1, pos2, &(FreeTransListRoot)) {
		pRet = list_entry(pos1, McuRequest_t, items);
		list_del(&pRet->items);
		break;
	}
	up(&TransListSem);
	return pRet;
}

McuRequest_t *McuComm_GetTrans(void)
{
	struct list_head *pos1;
	struct list_head *pos2;
	McuRequest_t *pRet = NULL;
	if (down_interruptible(&TransListSem))
		return pRet;
	list_for_each_safe(pos1, pos2, &(NewTransListRoot)) {
		pRet = list_entry(pos1, McuRequest_t, items);
		list_del(&pRet->items);
		break;
	}
	up(&TransListSem);
	return pRet;
}

void McuComm_AddNewTrans(McuRequest_t *pRequest)
{
	if (down_interruptible(&TransListSem))
		return;
	list_add_tail(&(pRequest->items), &NewTransListRoot);
	up(&TransListSem);
	return;
}

void McuComm_FreeTrans(McuRequest_t *pRequest)
{
	if (down_interruptible(&TransListSem))
		return;
	list_add_tail(&(pRequest->items), &FreeTransListRoot);
	up(&TransListSem);
	return;
}

// Called in ISR (tasklet)
McuRequest_t *McuComm_GetFreeRecv(void)
{
	struct list_head *pos1;
	struct list_head *pos2;
	McuRequest_t *pRet = NULL;
	// down_interruptible(&RecvListSem);
	list_for_each_safe(pos1, pos2, &(FreeRecvListRoot)) {
		pRet = list_entry(pos1, McuRequest_t, items);
		list_del(&pRet->items);
		break;
	}
	// up(&RecvListSem);
	return pRet;
}

McuRequest_t *McuComm_GetRecv(void)
{
	struct list_head *pos1;
	struct list_head *pos2;
	McuRequest_t *pRetTmp = NULL;
	McuRequest_t *pRet = NULL;
	if (down_interruptible(&RecvListSem))
		return pRet;
	list_for_each_safe(pos1, pos2, &(NewRecvListRoot)) {
		pRetTmp = list_entry(pos1, McuRequest_t, items);
		list_del(&(pRetTmp->items));
		pRet = pRetTmp;
		break;
	}
	up(&RecvListSem);
	return pRet;
}

// Called in ISR (tasklet)
void McuComm_AddNewRecv(McuRequest_t *pRequest)
{
	if (down_interruptible(&RecvListSem))
		return;
	list_add_tail(&(pRequest->items), &NewRecvListRoot);
	up(&RecvListSem);
	return;
}

void McuComm_RestoreRecv(McuRequest_t *pRequest)
{
	if (down_interruptible(&RecvListSem))
		return;
	list_add(&(pRequest->items), &NewRecvListRoot);
	up(&RecvListSem);
}

void McuComm_FreeRecv(McuRequest_t *pRequest)
{
	if (down_interruptible(&RecvListSem))
		return;
	list_add_tail(&(pRequest->items), &FreeRecvListRoot);
	up(&RecvListSem);
	return;
}

void McuComm_ShowNewRecv(void)
{
	struct list_head *pos1;
	struct list_head *pos2;
	McuRequest_t *pRetTmp = NULL;
	list_for_each_safe(pos1, pos2, &(NewRecvListRoot)) {
		pRetTmp = list_entry(pos1, McuRequest_t, items);
		// printk("Index:%d, SessionID:%#08x\n", i++, pRetTmp->Param.Buffer[0]);
	}
	return;
}

unsigned int McuComm_IsRecvDataReady(void)
{
	unsigned int ret = 0;
	if (down_interruptible(&RecvListSem))
		return ret;
	ret = list_empty(&(NewRecvListRoot)) ? 0 : 1;
	up(&RecvListSem);
	return ret;
}

unsigned int McuComm_FetchRecvDataSize(unsigned int *pSize)
{
	unsigned int count = 0;
	struct list_head *pos;
	McuRequest_t *pMcuRequest;
	*pSize = 0;
	if (down_interruptible(&RecvListSem))
		return count;
	list_for_each(pos, &NewRecvListRoot) {
		pMcuRequest = (McuRequest_t *)list_entry(pos, McuRequest_t, items);
		*pSize += pMcuRequest->Param.BufLen;
		count++;
	}
	up(&RecvListSem);
	return count;
}

// Called in ISR
McuPackage_t *McuComm_GetFreePack(void)
{
	struct list_head *pos1;
	struct list_head *pos2;
	McuPackage_t *pRet = NULL;
	list_for_each_safe(pos1, pos2, &(FreePackListRoot)) {
		pRet = list_entry(pos1, McuPackage_t, items);
		list_del(&pRet->items);
		break;
	}
	return pRet;
}

// Called in ISR (tasklet)
McuPackage_t *McuComm_GetPack(void)
{
	struct list_head *pos1;
	struct list_head *pos2;
	McuPackage_t *pRetTmp = NULL;
	McuPackage_t *pRet = NULL;
	list_for_each_safe(pos1, pos2, &(NewPackListRoot)) {
		pRetTmp = list_entry(pos1, McuPackage_t, items);
		list_del(&(pRetTmp->items));
		pRet = pRetTmp;
		break;
	}
	return pRet;
}

// Called in ISR
void McuComm_AddNewPack(McuPackage_t *pPackage)
{
	list_add_tail(&(pPackage->items), &NewPackListRoot);
	return;
}

// Called in ISR (tasklet)
void McuComm_FreePack(McuPackage_t *pPackage)
{
	list_add_tail(&(pPackage->items), &FreePackListRoot);
	return;
}
