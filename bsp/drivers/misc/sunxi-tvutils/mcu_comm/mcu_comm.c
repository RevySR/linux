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
#include <linux/cdev.h>
#include <linux/fs.h>
#include <linux/init.h>
#include <linux/slab.h>
#include <linux/wait.h>
#include <linux/interrupt.h>
#include <linux/device.h>
#include <linux/sched.h>
#include <linux/version.h>

#include "mcu_comm.h"
#include <asm/io.h>

#include <linux/pm.h>
#include <linux/cpu_pm.h>
#include <linux/suspend.h>
#include "../arisc_rpm/sunxi_arisc_rpm.h"
extern void sunxi_arisc_rpm_register_message_callback(sunxi_arisc_message_cb cb);
extern int sunxi_arisc_rpm_send(uint8_t type, uint8_t lenght, const uint8_t *pdata);

#ifdef PDEBUG
#define PDEBUG(fmt, args...) printk(KERN_DEBUG "mcu_comm: " fmt, ##args)
#else
#define PDEBUG(fmt, args...) /* not debugging: nothing */
#endif

struct aw_mcucomm_driver *g_mcucomm_drv;
static McuCommPrivate_t *pmcu_comm_dev;

static int wake_lock;
static struct delayed_work UnlockWork;

static struct work_struct RecvTask;
static struct workqueue_struct *pmcu_comm_wq;

static DEFINE_MUTEX(mcu_dev_lock);

static struct file_operations mcu_comm_fops = {
	.owner = THIS_MODULE,
	.unlocked_ioctl = mcu_comm_ioctl,
#ifdef CONFIG_COMPAT
	.compat_ioctl = mcu_comm_ioctl,
#endif
	.read = mcu_comm_read,
	.open = mcu_comm_open,
	.release = mcu_comm_release,
	.poll = mcu_comm_poll,
};

static int IsMcuReady(void)
{
	return 1;
}

static void UnlockWakeupAction(struct work_struct *work)
{
	pm_relax(g_mcucomm_drv->mcucomm_device);
	wake_lock = 0;
}

static void RecvPackageAction(unsigned long param)
{
	static McuRequest_t *pMcuRequest;
	McuPackage_t *pPackage;
	param = 0;  // avoid compile warning
	PDEBUG("Into action...\n");
	while ((pPackage = McuComm_GetPack()) != NULL) {
		PDEBUG("Package entry, data[0]:%#x, len:%d\n", pPackage->data[0], pPackage->validlen);
		if (pMcuRequest == NULL && pPackage->stamp == 1) { // Get the first package
			pMcuRequest = McuComm_GetFreeRecv();
			if (NULL != pMcuRequest) {
				pMcuRequest->Param.BufLen = 0;  // init
			}
		} else if (pPackage->stamp == 1) {
			McuComm_FreeRecv(pMcuRequest);
			pMcuRequest = McuComm_GetFreeRecv();
			if (NULL != pMcuRequest) {
				pMcuRequest->Param.BufLen = 0;  // init
			}
		}
		if (pMcuRequest) {
			if ((pMcuRequest->Param.BufLen + pPackage->validlen) <= MCU_COMM_BUFCOUNT_MAX) {
				memcpy(&pMcuRequest->Param.Buffer[pMcuRequest->Param.BufLen], pPackage->data, pPackage->validlen);
				pMcuRequest->Param.BufLen += pPackage->validlen;

				if (pPackage->stamp == pPackage->total) {  // get the last package
					PDEBUG("Get one frame, data[0]:%#x, len:%d\n", pMcuRequest->Param.Buffer[0], pMcuRequest->Param.BufLen);
					if ((pMcuRequest->Param.Buffer[3] == 0x2) && (pMcuRequest->Param.Buffer[5] == 0x04) && (wake_lock == 0)) {
						printk("mcu_comm image view on");
						pm_stay_awake(g_mcucomm_drv->mcucomm_device);
						wake_lock = 1;
					}
					McuComm_AddNewRecv(pMcuRequest);
					pMcuRequest = NULL;
					wake_up_interruptible(&pmcu_comm_dev->InputQueue);
				}
			}
		}
		McuComm_FreePack(pPackage);

		if (wake_lock)
			schedule_delayed_work(&UnlockWork, msecs_to_jiffies(5 * 1000));

	}
}

static unsigned int SendData2MCU(void)
{
	unsigned int ret = 0;
	McuRequest_t *pMcuRequest;

	if (!IsMcuReady())
		return -1;

	while ((pMcuRequest = McuComm_GetTrans()) != NULL) {
		ret = sunxi_arisc_rpm_send(0, (uint8_t)pMcuRequest->Param.BufLen, pMcuRequest->Param.Buffer);
		McuComm_FreeTrans(pMcuRequest);
	}
	return ret;
}

static void rpm_message_cb(uint8_t type, uint8_t length, uint8_t *pdata)
{
	unsigned int i;
	McuPackage_t *pPackage = NULL;
	pPackage = McuComm_GetFreePack();
	if (pPackage != NULL) {
		pPackage->total = 1;  // total package
		pPackage->stamp = 1;  // current package

		pPackage->validlen = length;
		for (i = 0; i < DATASEG_LEN && i < pPackage->validlen; i++) {
			pPackage->data[i] = pdata[i];
		}

		McuComm_AddNewPack(pPackage);
		queue_work(pmcu_comm_wq, &RecvTask);
	}

	//pr_info("type  : %02x\n", type);
	//pr_info("lenght: %02x\n", lenght);

	//print_hex_dump(KERN_ERR, "  ", DUMP_PREFIX_OFFSET, 16, 1, pdata, lenght, false);
}

/***********************************************************************
 *
 * mcu_comm_int_open
 *
 * RETURNS:
 ************************************************************************/
int mcu_comm_open(struct inode *inode, struct file *filp)
{
	McuCommPrivate_t *pdevice;
	/*
	* Is this the initial open of this device? The mcu_comm_int_priv struct
	* is allocated during the initial
	* open of the device. Any one-time initialization of the device is done at
	* the initial open.
	*/

	mutex_lock(&mcu_dev_lock);
	pdevice = pmcu_comm_dev;
	if (pdevice == NULL) {
		/*
		* Yep, allocate a new dptv_device struct, zero it.
		*/
		pdevice = kmalloc(sizeof(McuCommPrivate_t), GFP_KERNEL);
		if (pdevice == 0) {
			mutex_unlock(&mcu_dev_lock);
			return (-ENOMEM);
		}

		memset(pdevice, 0, sizeof(McuCommPrivate_t));
		/*
		* initialize the mcu comm device
		*/

		if (mcu_comm_init_device(pdevice)) {
			kfree(pdevice);
			PDEBUG("cpu_2nd_int_init_device return error\n");
			mutex_unlock(&mcu_dev_lock);
			return (-ENODEV);
		}
		/*
		* Okay, we'll open this device.
		*/
		pmcu_comm_dev = pdevice;
		sunxi_arisc_rpm_register_message_callback(rpm_message_cb);
		printk("pmcu_comm_dev: %p\n", pmcu_comm_dev);
	}
	pdevice->inuse++;
	printk("mcu_comm_open pdevice->inuse = %d", pdevice->inuse);
	mutex_unlock(&mcu_dev_lock);

	filp->f_op = &mcu_comm_fops;

	/*
	* Save device pointer in private_data
	*/
	filp->private_data = pdevice;

	return 0;
}

/***********************************************************************
 *
 * mcu_comm_int_release
 *
 * RETURNS:
 ************************************************************************/
int mcu_comm_release(struct inode *inode, struct file *filp)
{
	McuCommPrivate_t *pdevice = (McuCommPrivate_t *)filp->private_data;

	PDEBUG("mcu_comm_int_release end\n");
	mutex_lock(&mcu_dev_lock);
	if (--pdevice->inuse == 0) {
		sunxi_arisc_rpm_register_message_callback(NULL);

		if (pmcu_comm_wq) {
			flush_workqueue(pmcu_comm_wq);
			destroy_workqueue(pmcu_comm_wq);
			pmcu_comm_wq = NULL;
		}

		/*Free the allocated memory */
		kfree(pmcu_comm_dev);
		pmcu_comm_dev = NULL;
		filp->private_data = NULL;
	} else
		PDEBUG("mcu_comm_int_release:Inuse[%d]\n", pdevice->inuse);

	mutex_unlock(&mcu_dev_lock);
	return 0;
}

unsigned int mcu_comm_poll(struct file *filp, poll_table *wait)
{
	unsigned int mask = 0;
	McuCommPrivate_t *pdevice = (McuCommPrivate_t *)filp->private_data;
	poll_wait(filp, &pdevice->InputQueue, wait);
	if (McuComm_IsRecvDataReady())
		mask |= POLLIN | POLLRDNORM;
	return mask;
}

/*read all data in a compressed method
*
* 	len0|data0|len1|data1|....
*/
ssize_t mcu_comm_read(struct file *filp, char __user *buf, size_t count, loff_t *f_pos)
{
	McuCommPrivate_t *pdevice = (McuCommPrivate_t *)filp->private_data;
	McuRequest_t *pMcuRequest;
	unsigned int size, index, ret;
	unsigned char *pBuffer;

	while (!McuComm_IsRecvDataReady()) {
		if (filp->f_flags & O_NONBLOCK)
			return -EAGAIN;
		PDEBUG("reading: going to sleep\n");
		if (wait_event_interruptible(pdevice->InputQueue, McuComm_IsRecvDataReady()))
			return -ERESTARTSYS;
	}

	/*data is ready*/
	McuComm_FetchRecvDataSize(&size);
	size = min((unsigned int)count, size);
	pBuffer = kmalloc(size, GFP_KERNEL);
	if (pBuffer == NULL) {
		printk("Kernel malloc failed!\n");
		return -ENOMEM;
	}
	memset(pBuffer, 0, size);
	index = 0;
	while ((pMcuRequest = McuComm_GetRecv()) != NULL) {
		if ((index + pMcuRequest->Param.BufLen) > size) { // double check buffer size
			printk("little buffer, cant read all data!\n");
			McuComm_RestoreRecv(pMcuRequest);  // give it back to receive list
			break;
		}
		memcpy(&pBuffer[index], pMcuRequest->Param.Buffer, pMcuRequest->Param.BufLen);
		index += pMcuRequest->Param.BufLen;
		McuComm_FreeRecv(pMcuRequest);
	}

	ret = index;
	if (copy_to_user(buf, pBuffer, index)) {
		printk("copy to user failed!\n");
		ret = -EFAULT;
	}
	kfree(pBuffer);

	return ret;
}

/*
 * Data management:
 */
/***********************************************************************
 *
 * mcu_comm_int_ioctl
 *
 *
 * RETURNS: 0    succeed
 *          <0   error code
 ************************************************************************/
long mcu_comm_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
{
	int ret = 0;
	McuRequest_t *pMcuRequest;

	McuCommPrivate_t *pdevice = (McuCommPrivate_t *)filp->private_data;

	switch (cmd) {
	case MCU_COMM_SEND_FRAME: /*send one frame*/
		pMcuRequest = McuComm_GetFreeTrans();
		if (pMcuRequest == NULL) {
			ret = -ENOMEM;
		} else {
			if (copy_from_user(&pMcuRequest->Param, (McuCommParam_t *)arg, sizeof(McuCommParam_t))) {
				ret = -EFAULT;
				break;
			}

			McuComm_AddNewTrans(pMcuRequest);
			if (SendData2MCU() != 0)
				ret = -ERESTARTSYS;
		}
		break;
	case MCU_COMM_GET_FRAME: /*read one frame*/
		while (!McuComm_IsRecvDataReady()) {
			if (filp->f_flags & O_NONBLOCK)
				return -EAGAIN;
			PDEBUG("reading: going to sleep\n");
			if (wait_event_interruptible(pdevice->InputQueue, McuComm_IsRecvDataReady()))
				return -ERESTARTSYS;
		}
		/*data is ready, get one frame*/
		pMcuRequest = McuComm_GetRecv();
		if (pMcuRequest != NULL) {
			if (copy_to_user((McuCommParam_t *)arg, &pMcuRequest->Param, sizeof(McuCommParam_t))) {
				ret = -EFAULT;
				break;
			}
				McuComm_FreeRecv(pMcuRequest);
		}
		break;
	default:
		PDEBUG("ioctl unknown command\n");
		ret = -ENOTTY;
	}
	return ret;
}

/***********************************************************************
 *
 * mcu_comm_int_init_device
 *
 * initialize mcu_comm_int_dev structure from the parameter got from module loading
 ************************************************************************/
int mcu_comm_init_device(McuCommPrivate_t *pdevice)
{
	// int retval;
	//unsigned int temp;

	McuComm_InitReq();
	init_waitqueue_head(&pdevice->InputQueue);

	pmcu_comm_wq = create_workqueue("McuCommWQ");
	INIT_WORK(&RecvTask, (void *)RecvPackageAction);

	INIT_DELAYED_WORK(&UnlockWork, UnlockWakeupAction);
	return 0;
}

int mcu_comm_init(void)
{
	PDEBUG("mcu_comm_int: setup begin\n");

	g_mcucomm_drv = kzalloc(sizeof(struct aw_mcucomm_driver), GFP_KERNEL);
	if (!g_mcucomm_drv) {
		PDEBUG("%s: aw hdmi alloc hdmirx drv memory failed!!!\n", __func__);
		return -1;
	}

	/* Create and add a character device */
	alloc_chrdev_region(&g_mcucomm_drv->mcucomm_devid, 0, 1, "mcu_comm");/* corely for device number */
	g_mcucomm_drv->mcucomm_cdev = cdev_alloc();
	if (!g_mcucomm_drv->mcucomm_cdev) {
		PDEBUG("%s: device register cdev_alloc failed!!!\n", __func__);
		return -1;
	}

	cdev_init(g_mcucomm_drv->mcucomm_cdev, &mcu_comm_fops);
	g_mcucomm_drv->mcucomm_cdev->owner = THIS_MODULE;

	if (cdev_add(g_mcucomm_drv->mcucomm_cdev, g_mcucomm_drv->mcucomm_devid, 1)) {
		PDEBUG("%s: device register cdev_add failed!!!\n", __func__);
		return -1;
	}

	g_mcucomm_drv->mcucomm_class = class_create(THIS_MODULE, "mcu_comm");
	if (IS_ERR(g_mcucomm_drv->mcucomm_class)) {
		PDEBUG("%s: class_create failed!!!\n", __func__);
		return -1;
	}

	g_mcucomm_drv->mcucomm_device = device_create(g_mcucomm_drv->mcucomm_class, NULL, g_mcucomm_drv->mcucomm_devid, NULL, "mcu_comm");
	if (!g_mcucomm_drv->mcucomm_device) {
		PDEBUG("%s: device register device_create failed!!!\n", __func__);
		return -1;
	}

	device_init_wakeup(g_mcucomm_drv->mcucomm_device, true);

	PDEBUG("mcu_comm_int: setup done\n");
	return 0;
}

void mcu_comm_exit(void)
{
	device_destroy(g_mcucomm_drv->mcucomm_class, g_mcucomm_drv->mcucomm_devid);
	class_destroy(g_mcucomm_drv->mcucomm_class);
	cdev_del(g_mcucomm_drv->mcucomm_cdev);
	unregister_chrdev_region(g_mcucomm_drv->mcucomm_devid, 1);

	if (g_mcucomm_drv) {
		kfree(g_mcucomm_drv);
	}
	PDEBUG("mcu_comm_int: cleanup done\n");
}

module_init(mcu_comm_init);
module_exit(mcu_comm_exit);

MODULE_LICENSE("GPL v2");
MODULE_AUTHOR("huangwenhao@allwinnertech.com");
MODULE_DESCRIPTION("mcu_comm driver");
MODULE_VERSION("1.0");
