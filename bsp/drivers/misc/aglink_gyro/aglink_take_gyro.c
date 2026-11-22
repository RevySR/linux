/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 *
 * Copyright (c) [2018] by InvenSense, Inc.
 *
 * Permission to use, copy, modify, and/or distribute this software for any
 * purpose with or without fee is hereby granted.
 *
 * THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
 * WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
 * MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY
 * SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
 * WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION
 * OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF OR IN
 * CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.
 *
 */

#include <linux/stddef.h>
#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/kfifo.h>
#include <linux/spinlock.h>
#include <linux/kthread.h>
#include <linux/fs.h>
#include <linux/wait.h>
#include <linux/slab.h>
#include <linux/hrtimer.h>
#include <linux/ktime.h>
#include <linux/sched.h>
#include <linux/sched/rt.h>
#include <linux/gpio.h>
#include <linux/platform_device.h>
#include <linux/workqueue.h>
#include <linux/mount.h>
#include <linux/namei.h>
#include <linux/atomic.h>
#include <linux/interrupt.h>
#include <linux/proc_fs.h>
#include <uapi/linux/sched/types.h>
#include <uapi/aglink/ag_proto.h>
#include <linux/poll.h>

#include "aglink_gyro.h"
#include "debug.h"
#include "aglink_gyro_osintf.h"

#define GYRO_FIFO_CNT  (1024 * 6)
#define GYRO_FIFO_CNT_WATER_LINE  (1024 * 4)
#define GYRO_STORAGE_CNT  (1024 * 3)
#define GYRO_STORAGE_WATER_LINE  (1024 * 2)
#define GYRO_DAT_STRING_LEN  (128)

#define MAX_FILE_PATH_SIZE  (64)
#define TAKE_GYRO_PATCH "/mnt/UDISK/"
#define TAKE_GYRO_NAME "gyro-"
#define VIDEO_SUBDIR_NAME_POINT "/proc/video_subdir_name"

struct gyro_timestamp {
	u64 timestamp;
};

#define GYRO_FIFO_SIZE		(sizeof(struct gyro_pkt) * GYRO_FIFO_CNT)
#define GYRO_FIFO_SIZE_WATER_LINE		(sizeof(struct gyro_pkt) * GYRO_FIFO_CNT_WATER_LINE)
#define GYRO_STORAGE_SIZE   (GYRO_DAT_STRING_LEN * GYRO_STORAGE_CNT)

typedef struct video_subdir_t {
	char video_subdir_name_str[32];
	char video_subdir_path_str[MAX_FILE_PATH_SIZE];
	size_t count;
	size_t create;
	int mode;
} video_subdir_t;

typedef struct gyro_storage_t {
	char *dat;
	int pos;
	int cnt;
} gyro_storage_t;

static loff_t pos;
static video_subdir_t video_subdir;

static DECLARE_WAIT_QUEUE_HEAD(consumer_waitq);
static DEFINE_SPINLOCK(fifo_lock);
static struct kfifo gyro_fifo;
static struct file *output_file;
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
/*
 * gyro_init is protected by gyro_access_lock.
 * 0: gyro capture disabled
 * 1: gyro capture enabled (user wrote cap_en=1)
 */
int gyro_init;
EXPORT_SYMBOL(gyro_init);
#else
static int gyro_init;
#endif
static struct gyro_config gyro_param;
#if !IS_ENABLED(CONFIG_AG_LINK)
static void *consumer_kbuf;
static size_t consumer_kbuf_size;
#else
static gyro_storage_t gyro_storage;
static struct task_struct *consumer_thread;
#endif

static struct hrtimer gyro_timer;
static ktime_t interval;
static void aglink_gyro_timer_work_handler(struct work_struct *work);
static struct workqueue_struct *hi_pri_wq;
static DECLARE_WORK(timer_work, aglink_gyro_timer_work_handler);

int aglink_gyro_fast_ipc_get_mode(void);
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
/*
 * Mutex to protect gyro hardware access from race conditions.
 * Used between user-space stop (cap_en=0) and vin vsync threaded IRQ handler.
 * Safe to use mutex since vin_isr_work_handler runs in threaded IRQ context.
 */
DEFINE_MUTEX(gyro_access_lock);
EXPORT_SYMBOL(gyro_access_lock);
#endif

char *agmode_tb[AG_MODE_MAX] = {
	"photo",
	"video",
	"download",
	"ota",
	"ai",
	"normal",
	"record",
	"idle",
	"live",
	"aov",
	"vertical",
	"preview",
	"audio"
};

static int aglink_gyro_create_file(void)
{
	const char *file_path = NULL;
	char aw_license_head[513] = "\0";
	if (video_subdir.create)
		return 0;
	if (!video_subdir.count)
		return -1;
	video_subdir.mode = aglink_gyro_fast_ipc_get_mode();
	snprintf(video_subdir.video_subdir_path_str, sizeof(video_subdir.video_subdir_path_str) - 1, "%s%s-%s/%s%s.txt",
			TAKE_GYRO_PATCH, agmode_tb[video_subdir.mode], video_subdir.video_subdir_name_str,
			TAKE_GYRO_NAME, video_subdir.video_subdir_name_str);
	file_path = video_subdir.video_subdir_path_str;
	output_file = filp_open(file_path, O_WRONLY | O_CREAT | O_TRUNC, 0644);
	if (IS_ERR(output_file)) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to open file[%s]\n", file_path);
		return -1;
	}
	aw_license_head[512] = '\n';
	kernel_write(output_file, &aw_license_head, 513, &pos);
	gyro_printk(AGLINK_GYRO_DBG_ALWY, "%s\n", file_path);
	video_subdir.create = 1;
	return 0;
}

#if IS_ENABLED(CONFIG_AG_LINK)
static int aglink_gyro_dat2txt(struct gyro_pkt buffer, char *gyro_txt, int size)
{
	int len = 0;
	struct timespec64 ts;
	s32 gyr_xh, gyr_xl, gyr_yh, gyr_yl, gyr_zh, gyr_zl;
	s32 acc_xh, acc_xl, acc_yh, acc_yl, acc_zh, acc_zl;
	gyr_xh = abs(buffer.gyr_dat.x / 1000000);
	gyr_xl = abs(buffer.gyr_dat.x % 1000000);
	gyr_yh = abs(buffer.gyr_dat.y / 1000000);
	gyr_yl = abs(buffer.gyr_dat.y % 1000000);
	gyr_zh = abs(buffer.gyr_dat.z / 1000000);
	gyr_zl = abs(buffer.gyr_dat.z % 1000000);
	if (video_subdir.mode == AG_MODE_PHOTO) {
		acc_xh = abs(buffer.acc_dat.x / 1000000);
		acc_xl = abs(buffer.acc_dat.x % 1000000);
		acc_yh = abs(buffer.acc_dat.y / 1000000);
		acc_yl = abs(buffer.acc_dat.y % 1000000);
		acc_zh = abs(buffer.acc_dat.z / 1000000);
		acc_zl = abs(buffer.acc_dat.z % 1000000);
	}

	ts.tv_sec = buffer.time / 1000000000;
	ts.tv_nsec = buffer.time % 1000000000;

	if (video_subdir.mode == AG_MODE_PHOTO) {
		len = snprintf(gyro_txt, size, "%lld.%06ld %s%d.%06d %s%d.%06d %s%d.%06d %s%d.%06d %s%d.%06d %s%d.%06d\n",
					  ts.tv_sec, ts.tv_nsec / 1000,
					  buffer.gyr_dat.x > 0 ? "" : "-", gyr_xh, gyr_xl,
					  buffer.gyr_dat.y > 0 ? "" : "-", gyr_yh, gyr_yl,
					  buffer.gyr_dat.z > 0 ? "" : "-", gyr_zh, gyr_zl,
					  buffer.acc_dat.x > 0 ? "" : "-", acc_xh, acc_xl,
					  buffer.acc_dat.y > 0 ? "" : "-", acc_yh, acc_yl,
					  buffer.acc_dat.z > 0 ? "" : "-", acc_zh, acc_zl);
	} else {
		len = snprintf(gyro_txt, size, "%lld.%06ld %s%d.%06d %s%d.%06d %s%d.%06d\n",
					  ts.tv_sec, ts.tv_nsec / 1000,
					  buffer.gyr_dat.x > 0 ? "" : "-", gyr_xh, gyr_xl,
					  buffer.gyr_dat.y > 0 ? "" : "-", gyr_yh, gyr_yl,
					  buffer.gyr_dat.z > 0 ? "" : "-", gyr_zh, gyr_zl);
	}

	return len;
}

static int aglink_gyro_save_data(void)
{
	struct gyro_pkt buffer;
	char gyro_dat[GYRO_DAT_STRING_LEN];
	unsigned int recv;
	int len = 0;
	while (!kfifo_is_empty(&gyro_fifo)) {
		unsigned long flags;

		spin_lock_irqsave(&fifo_lock, flags);
		recv = kfifo_out(&gyro_fifo, &buffer, sizeof(buffer));
		spin_unlock_irqrestore(&fifo_lock, flags);

		if (recv != sizeof(buffer)) {
			gyro_printk(AGLINK_GYRO_DBG_ERROR, "actual data read:%d; expected data:%d ,incomplete!\n",
						 recv, sizeof(buffer));
			continue;
		}

		len = aglink_gyro_dat2txt(buffer, gyro_dat, sizeof(gyro_dat) - 1);

		gyro_storage.cnt++;
		memcpy(gyro_storage.dat + gyro_storage.pos, gyro_dat, len);
		gyro_storage.pos += len;
		if (gyro_storage.cnt >= GYRO_STORAGE_WATER_LINE) {
			kernel_write(output_file, gyro_storage.dat, gyro_storage.pos, &pos);
			gyro_storage.cnt = 0;
			gyro_storage.pos = 0;
		}

	}
	return 0;
}

static int aglink_gyro_consumer(void *data)
{
	while (!kthread_should_stop()) {
		wait_event_interruptible(consumer_waitq,
								(!kfifo_is_empty(&gyro_fifo))
								|| kthread_should_stop());

		if (video_subdir.create)
			aglink_gyro_save_data();
	}
	return 0;
}

ssize_t aglink_gyro_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
{
	return -ENODEV;
}
EXPORT_SYMBOL(aglink_gyro_read);

__poll_t aglink_gyro_poll(struct file *file, poll_table *wait)
{
	return 0;
}
EXPORT_SYMBOL(aglink_gyro_poll);
#else
static DECLARE_WAIT_QUEUE_HEAD(gyro_read_waitq);

__poll_t aglink_gyro_poll(struct file *file, poll_table *wait)
{
    unsigned int mask = 0;

    poll_wait(file, &gyro_read_waitq, wait);

    if (!kfifo_is_empty(&gyro_fifo))
	    mask |= POLLIN | POLLRDNORM;

    return mask;
}
EXPORT_SYMBOL(aglink_gyro_poll);

ssize_t aglink_gyro_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
{
	unsigned int copied = 0;
	unsigned int fifo_out = 0;
	unsigned int fifo_len = 0;
	unsigned long flags;
	const int pkt_size = sizeof(struct gyro_pkt);

	if (unlikely(!buf)) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "user buf is NULL, EFAULT\n");
		return -EFAULT;
	}

	if (count < pkt_size) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "count < pkt_size, count=%d\n", count);
		return -EINVAL;
	}

	if (count % pkt_size) {
		count = (count / pkt_size) * pkt_size;
		/*gyro_printk(AGLINK_GYRO_DBG_ALWY, "after aligned, count is %d\n", count);*/
	}

	fifo_len = kfifo_len(&gyro_fifo);
	if (fifo_len < pkt_size) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "fifo_len < pkt_size, len=%d\n", fifo_len);
		return -EINVAL;
	}

	if (count > fifo_len) {
		count = (fifo_len / pkt_size) * pkt_size;
		/*gyro_printk(AGLINK_GYRO_DBG_ALWY, "count > fifo_len, crop to %d\n", count);*/
	}

	/* Limit count to pre-allocated consumer_kbuf size */
	if (count > consumer_kbuf_size)
		count = consumer_kbuf_size;

	/* Step 1: copy from fifo to kernel buffer under spinlock (no sleep) */
	spin_lock_irqsave(&fifo_lock, flags);
	fifo_out = kfifo_out(&gyro_fifo, consumer_kbuf, count);
	spin_unlock_irqrestore(&fifo_lock, flags);

	/* Step 2: copy from kernel buffer to user space (may sleep, safe now) */
	if (fifo_out > 0) {
		if (copy_to_user(buf, consumer_kbuf, fifo_out)) {
			gyro_printk(AGLINK_GYRO_DBG_ERROR, "copy_to_user failed, EFAULT\n");
			return -EFAULT;
		}
		copied = fifo_out;
	}

	*ppos += copied;

	return copied;
}
EXPORT_SYMBOL(aglink_gyro_read);
#endif

static void aglink_gyro_producer(void)
{
	s16 cnt = 0;
	unsigned long flags;
	struct gyro_pkt *buffer = NULL;

	buffer = aglink_gyro_get_fifo_dat(&cnt);
	if (!buffer)
		return;

	spin_lock_irqsave(&fifo_lock, flags);
	if (kfifo_avail(&gyro_fifo) >= sizeof(struct gyro_pkt) * cnt) {
		kfifo_in(&gyro_fifo, buffer, sizeof(struct gyro_pkt) * cnt);
	} else {
		// gyro_printk(AGLINK_GYRO_DBG_ERROR, "Insufficient space in fifo !\n");
	}
	spin_unlock_irqrestore(&fifo_lock, flags);

	aglink_gyro_free(buffer);

#if IS_ENABLED(CONFIG_AG_LINK)
	if (video_subdir.create) {
		if (kfifo_len(&gyro_fifo) >= GYRO_FIFO_SIZE_WATER_LINE) {
			wake_up_interruptible(&consumer_waitq);
			//gyro_printk(AGLINK_GYRO_DBG_ALWY, "gpio sample num %d\n", kfifo_len(&gyro_fifo));
		}
	}
#else
	wake_up_interruptible(&gyro_read_waitq);
#endif
}

#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
s32 aglink_gyro_producer_external(u64 vin_frame_ts, uint32_t vin_frame_cnt, int trigger_source)
{
	s16 cnt = 0;
	unsigned long flags;
	struct gyro_pkt *buffer = NULL;

	buffer = aglink_gyro_get_fifo_dat_external(&cnt, vin_frame_ts, vin_frame_cnt, trigger_source);
	if (!buffer) {
		if (cnt < 0)
			gyro_printk(AGLINK_GYRO_DBG_ERROR, "producer_external: get_fifo_dat failed, cnt=%d\n", cnt);
		return 0;
	}

	spin_lock_irqsave(&fifo_lock, flags);
	if (kfifo_avail(&gyro_fifo) >= sizeof(struct gyro_pkt) * cnt) {
		kfifo_in(&gyro_fifo, buffer, sizeof(struct gyro_pkt) * cnt);
	} else {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "producer_external: fifo insufficient, need %d avail %d\n",
			(int)(sizeof(struct gyro_pkt) * cnt), kfifo_avail(&gyro_fifo));
	}
	spin_unlock_irqrestore(&fifo_lock, flags);

	wake_up_interruptible(&gyro_read_waitq);

	aglink_gyro_free(buffer);

	return cnt;
}
EXPORT_SYMBOL(aglink_gyro_producer_external);
#endif

static irqreturn_t aglink_gyro_gpio_irq_work_handler(int irq, void *dev_id)
{
	aglink_gyro_producer();
	return IRQ_HANDLED;
}

static irqreturn_t aglink_gyro_gpio_irq_handler(int irq, void *dev_id)
{
	return IRQ_WAKE_THREAD;
}

static void aglink_gyro_timer_work_handler(struct work_struct *work)
{
	aglink_gyro_producer();
}

static enum hrtimer_restart aglink_gyro_timer_handler(struct hrtimer *timer)
{
	queue_work(hi_pri_wq, &timer_work);

	hrtimer_forward_now(timer, interval);
	return HRTIMER_RESTART;
}

static int aglink_gyro_timer_init(void)
{
	u64 gyro_sample_cycle;
	gyro_sample_cycle = aglink_gyro_get_speed();
	interval = ktime_set(0, gyro_sample_cycle);
	gyro_printk(AGLINK_GYRO_DBG_ALWY, "gpio sample cycle %llu\n", gyro_sample_cycle);

	hi_pri_wq = alloc_workqueue("hi_pri_wq",
								WQ_MEM_RECLAIM, 1);
	hrtimer_init(&gyro_timer, CLOCK_MONOTONIC, HRTIMER_MODE_REL);
	gyro_timer.function = &aglink_gyro_timer_handler;
	hrtimer_start(&gyro_timer, interval, HRTIMER_MODE_REL);

	return 0;
}

static void aglink_gyro_timer_deinit(void)
{
	hrtimer_cancel(&gyro_timer);
	destroy_workqueue(hi_pri_wq);
}

static int aglink_gyro_sample_init(void)
{
	int virq;
	int ret;
	u32 flags;

	if (gyro_param.int_sel == 0) {
		aglink_gyro_timer_init();
	} else {
		if (gpio_request(gyro_param.gpio_num, "GPIO_Interrupt") < 0) {
			gyro_printk(AGLINK_GYRO_DBG_ERROR, "gpio request fail\n");
			return -1;
		}
		flags = gyro_param.gpio_active ? IRQF_TRIGGER_RISING : IRQF_TRIGGER_FALLING;
		virq = gpio_to_irq(gyro_param.gpio_num);
		ret = request_threaded_irq(virq, aglink_gyro_gpio_irq_handler,
								aglink_gyro_gpio_irq_work_handler,
								flags,
								"gpio_irq", NULL);
		if (ret) {
			gyro_printk(AGLINK_GYRO_DBG_ERROR, "gpio request thread fail, ret: %d\n", ret);
			gpio_free(gyro_param.gpio_num);
			return -1;
		}
	}

	return 0;
}

static int aglink_gyro_sample_deinit(void)
{
	int virq;

	if (gyro_param.int_sel == 0) {
		aglink_gyro_timer_deinit();
	} else {
		virq = gpio_to_irq(gyro_param.gpio_num);
		disable_irq(virq);
		free_irq(virq, NULL);
		gpio_free(gyro_param.gpio_num);
	}
	return 0;
}

void aglink_set_param(struct gyro_config gyroconfig)
{
	memcpy(&gyro_param, &gyroconfig, sizeof(struct gyro_config));
}
EXPORT_SYMBOL(aglink_set_param);

int aglink_gyro_sample_kick_start(void)
{
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	mutex_lock(&gyro_access_lock);
#endif
	if (gyro_init) {
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "sample already init\n");
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
		mutex_unlock(&gyro_access_lock);
#endif
		return 0;
	}

	gyro_printk(AGLINK_GYRO_DBG_ALWY, "sample start\n");

#if IS_ENABLED(CONFIG_AG_LINK)
	video_subdir.count = 0;
	video_subdir.create = 0;

	gyro_storage.dat = aglink_gyro_zmalloc(GYRO_STORAGE_SIZE);
	if (!gyro_storage.dat) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to allocate gyro storage\n");
		goto fail0;
	}
	gyro_storage.pos = 0;
	gyro_storage.cnt = 0;
#endif

	if (kfifo_alloc(&gyro_fifo, GYRO_FIFO_SIZE, GFP_KERNEL)) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to allocate FIFO\n");
		goto fail0;
	}

#if !IS_ENABLED(CONFIG_AG_LINK)
	consumer_kbuf_size = GYRO_FIFO_SIZE;
	consumer_kbuf = kzalloc(consumer_kbuf_size, GFP_KERNEL);
	if (!consumer_kbuf) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to allocate consumer buffer\n");
		goto fail1;
	}
#endif

#if IS_ENABLED(CONFIG_AG_LINK)
	consumer_thread = kthread_run(aglink_gyro_consumer, NULL, "gyro_consumer");
	if (IS_ERR(consumer_thread)) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to create consumer thread\n");
		goto fail2;
	}
	set_user_nice(consumer_thread, 1);

	/*memcpy(&gyro_param, &gyroconfig, sizeof(struct gyro_config));*/
#endif

	if (aglink_gyro_sample_init()) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to create gyro sample task\n");
		goto fail3;
	}

	if (aglink_gyro_read_fifo_start()) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to read gyro fifo\n");
		goto fail4;
	}
	gyro_init = 1;
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	mutex_unlock(&gyro_access_lock);
#endif

	return 0;

fail4:
	aglink_gyro_sample_deinit();
fail3:
#if IS_ENABLED(CONFIG_AG_LINK)
	kthread_stop(consumer_thread);
fail2:
#endif
#if !IS_ENABLED(CONFIG_AG_LINK)
	kfree(consumer_kbuf);
	consumer_kbuf = NULL;
	consumer_kbuf_size = 0;
#endif
fail1:
	kfifo_free(&gyro_fifo);
fail0:
#if IS_ENABLED(CONFIG_AG_LINK)
	aglink_gyro_free(gyro_storage.dat);
#endif
	gyro_init = 0;
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	mutex_unlock(&gyro_access_lock);
#endif
	return -1;
}
EXPORT_SYMBOL(aglink_gyro_sample_kick_start);

void aglink_gyro_sample_stop_with_save(bool save_file)
{
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	mutex_lock(&gyro_access_lock);
#endif
	if (!gyro_init) {
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "sample not init\n");
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
		mutex_unlock(&gyro_access_lock);
#endif
		return;
	}

	aglink_gyro_read_fifo_stop();

	aglink_gyro_sample_deinit();

#if IS_ENABLED(CONFIG_AG_LINK)
	kthread_stop(consumer_thread);

	if (video_subdir.create && save_file) {
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "save data\n");
		aglink_gyro_save_data();
		if (gyro_storage.cnt)
			kernel_write(output_file, gyro_storage.dat, gyro_storage.pos, &pos);
		vfs_fsync(output_file, 0);
		filp_close(output_file, NULL);
	}
#endif

#if !IS_ENABLED(CONFIG_AG_LINK)
	kfree(consumer_kbuf);
	consumer_kbuf = NULL;
	consumer_kbuf_size = 0;
#endif
	kfifo_free(&gyro_fifo);
#if IS_ENABLED(CONFIG_AG_LINK)
	aglink_gyro_free(gyro_storage.dat);
#endif
	gyro_init = 0;
#if IS_ENABLED(CONFIG_AG_GYRO_VIN_VSYNC_SYNC_EN)
	mutex_unlock(&gyro_access_lock);
#endif

	gyro_printk(AGLINK_GYRO_DBG_ALWY, "sample stop\n");
}
EXPORT_SYMBOL(aglink_gyro_sample_stop_with_save);

void aglink_gyro_sample_stop(void)
{
	aglink_gyro_sample_stop_with_save(true);
}
EXPORT_SYMBOL(aglink_gyro_sample_stop);

static ssize_t video_proc_write(struct file *file, const char __user *buf,
								size_t count, loff_t *ppos)
{
	if (count > sizeof(video_subdir.video_subdir_name_str)) {
		return -EINVAL;
	}

	memset(video_subdir.video_subdir_name_str, 0, sizeof(video_subdir.video_subdir_name_str));
	if (copy_from_user(video_subdir.video_subdir_name_str, buf, count)) {
		return -EFAULT;
	}
	video_subdir.count = count;

	if (video_subdir.count) {
		if (!strncmp("NULL", video_subdir.video_subdir_name_str, strlen("NULL"))) {
			aglink_gyro_sample_stop();
		} else {
			aglink_gyro_create_file();
		}
	}
	return count;
}

static struct proc_ops video_proc_fops = {
	.proc_write = video_proc_write,
};

int aglink_video_subdirfs_init(void)
{
	struct proc_dir_entry *entry;

	entry = proc_create("video_subdir_name", 0644, NULL, &video_proc_fops);
	if (!entry) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to create proc file: %s\n", VIDEO_SUBDIR_NAME_POINT);
		return -ENOMEM;
	}
	return 0;
}
EXPORT_SYMBOL(aglink_video_subdirfs_init);

void aglink_video_subdirfs_deinit(void)
{
	remove_proc_entry("video_subdir_name", NULL);
}
EXPORT_SYMBOL(aglink_video_subdirfs_deinit);

int aglink_gyro_set_foldername(char *buf, int len)
{
	memcpy(video_subdir.video_subdir_name_str, buf, len);
	video_subdir.count = len;
	aglink_gyro_create_file();
	return 1;
}
EXPORT_SYMBOL(aglink_gyro_set_foldername);

int aglink_gyro_fast_ipc_get_mode(void)
{
#ifdef CONFIG_AG_LINK
extern int aglink_app_return_mode(void);
	return aglink_app_return_mode();
#else
	return AG_MODE_IDLE;
#endif
}
EXPORT_SYMBOL(aglink_gyro_fast_ipc_get_mode);
