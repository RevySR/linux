/* SPDX-License-Identifier: GPL-2.0-or-later */
/*
 * aglink/take_photo.c
 *
 * Copyright (c) 2025
 * Allwinner Technology Co., Ltd. <www.allwinnertech.com>
 * laumy <liumingyuan@allwinnertech.com>
 *
 * take photo flow implementation
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation; either version 2 of
 * the License, or (at your option) any later version.
 *
 */
#include <linux/time.h>
#include <linux/path.h>
#include <linux/fs.h>
#include <linux/statfs.h>
#include <linux/mount.h>
#include <linux/namei.h>
#include <linux/file.h>
#include <linux/string.h>
#include <linux/dcache.h>
#include "os_dep/os_intf.h"
#include "queue.h"
#include "debug.h"
#include "ag_take_photo.h"
#include <linux/version.h>
#include "../license/aw_license_auth_light.h"
#include <vin_video_special.h>
#include <rt_media_special.h>

extern void aglink_app_generic_rsp(u8 mode, u8 code);
#if IS_ENABLED(CONFIG_AG_GYRO_USE) && IS_ENABLED(CONFIG_ARCH_SUN252IW1)
extern int aglink_gyro_set_foldername(char *buf, int len);
#endif
static struct aglink_queue_t queue_photo_data;
static wait_queue_head_t photo_wq;
static xr_thread_handle_t photo_thread;
static photo_save_cb photo_save_finish;
static int take_photo_save_enable;

#define SAVE_FILE_PATH "/mnt/UDISK"
#define SAVE_FILE_LIST "/mnt/UDISK/media.config"
#define SAVE_FILE_LIST_SIZE 1024

static int kern_unlink(const char *pathname)
{
	int error;
	struct path parent;
	struct dentry *dentry;

	dentry = kern_path_create(AT_FDCWD, pathname, &parent, 0);
	if (IS_ERR(dentry))
		return PTR_ERR(dentry);

#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 3, 0)
	error = vfs_unlink(mnt_idmap(parent.mnt), d_inode(parent.dentry), dentry, NULL);
#elif LINUX_VERSION_CODE >= KERNEL_VERSION(5, 12, 0)
	error = vfs_unlink(mnt_user_ns(parent.mnt), d_inode(parent.dentry), dentry, NULL);
#else
	error = vfs_unlink(d_inode(parent.dentry), dentry, NULL);
#endif

	done_path_create(&parent, dentry);

	return error;
}

#if IS_ENABLED(CONFIG_AG_GYRO_USE) && IS_ENABLED(CONFIG_ARCH_SUN252IW1)
static int aglink_kern_mkdir(const char *path, umode_t mode)
{
	struct path parent;
	struct dentry *dentry;
	int error;
	char full_path[128];

	/* Validate input parameters */
	if (!path || strlen(path) == 0) {
		pr_err("Invalid path parameter\n");
		return -EINVAL;
	}

	/* Build full path */
	snprintf(full_path, sizeof(full_path), "%s/%s", SAVE_FILE_PATH, path);

	/* Create path using kern_path_create which is safer */
	dentry = kern_path_create(AT_FDCWD, full_path, &parent, LOOKUP_DIRECTORY);
	if (IS_ERR(dentry)) {
		error = PTR_ERR(dentry);
		photo_printk(AGLINK_DBG_ERROR, "kern_path_create failed for '%s': %d\n", full_path, error);
		return error;
	}

	/* Call vfs_mkdir with kernel version compatibility */
#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 3, 0)
	error = vfs_mkdir(mnt_idmap(parent.mnt), d_inode(parent.dentry), dentry, mode);
#elif LINUX_VERSION_CODE >= KERNEL_VERSION(5, 12, 0)
	error = vfs_mkdir(mnt_user_ns(parent.mnt), d_inode(parent.dentry), dentry, mode);
#else
	error = vfs_mkdir(d_inode(parent.dentry), dentry, mode);
#endif

	if (error) {
		photo_printk(AGLINK_DBG_ERROR, "vfs_mkdir failed for '%s': %d\n", full_path, error);
	} else {
		photo_printk(AGLINK_DBG_ALWY, "Created directory: %s\n", full_path);
	}

	done_path_create(&parent, dentry);

	return error;
}

static bool file_node_exists(const char *path)
{
	struct path kpath;
	int ret;

	ret = kern_path(path, LOOKUP_FOLLOW, &kpath);
	if (ret == 0) {
		path_put(&kpath);
		return true;
	}

	return false;
}
#endif

/**
 * @brief Private function: Write test file to verify mount status
 * @param path: Mount point path (e.g., "/mnt/UDISK")
 * @return 1: Write success (mounted and writable), 0: Write failed (not mounted/read-only)
 * @note Auto delete test file after verification, no residue
 */
static int _write_mount_test_file(const char *path)
{
	struct file *test_file = NULL;
	char *test_file_path = NULL;
	const char test_data[] = "mount_test";
	loff_t pos = 0;
	ssize_t write_len = 0;
	int ret = 0; // Default: write failed

	// Allocate memory for test file path
	test_file_path = kzalloc(PATH_MAX, GFP_KERNEL);
	if (!test_file_path) {
		pr_err("[UDISK] Failed to allocate memory for test file path\n");
		return 0;
	}
	snprintf(test_file_path, PATH_MAX, "%s/.mount_test", path);

	test_file = filp_open(test_file_path, O_RDWR | O_CREAT | O_TRUNC | O_SYNC, 0644);
	if (IS_ERR(test_file)) {
		pr_err("[UDISK] Failed to create test file %s (err: %ld) - Not mounted or read-only\n",
			   test_file_path, PTR_ERR(test_file));
		goto cleanup;
	}

	// Write test data to verify writability
	write_len = kernel_write(test_file, test_data, sizeof(test_data) - 1, &pos);
	if (write_len < 0 || write_len != (sizeof(test_data) - 1)) {
		pr_err("[UDISK] Failed to write test file (written len: %zd) - Mount abnormal\n", write_len);
		goto cleanup;
	}

	// Optional: Verify data by reading back (ensure write is effective)
	char read_buf[32] = {0};
	pos = 0;
	ssize_t read_len = kernel_read(test_file, read_buf, sizeof(test_data) - 1, &pos);
	if (read_len != (sizeof(test_data) - 1) || strcmp(read_buf, test_data) != 0) {
		pr_err("[UDISK] Failed to verify test file by reading - Mount abnormal\n");
		goto cleanup;
	}

	// All verification passed
	pr_info("[UDISK] Write test file to %s success - Mount completed\n", path);
	ret = 1;

cleanup:
	// Close test file if opened
	if (test_file && !IS_ERR(test_file)) {
		filp_close(test_file, NULL);
		// Delete test file (ensure no residue)
		if (kern_unlink(test_file_path) == 0) {
			pr_info("[UDISK] File %s deleted.\n", test_file_path);
		}
	}
	// Free allocated memory
	kfree(test_file_path);

	return ret;
}

static int has_enough_space(const char *path)
{
	struct kstatfs stat;
	struct path dir_path;
	unsigned long long free_space_byte;
	int ret = 0;

	ret = kern_path(path, LOOKUP_FOLLOW, &dir_path);
	if (ret) {
		photo_printk(AGLINK_DBG_ERROR, "Get %s path failed!\n", path);
		return AG_UDISK_FAILED;
	}

	ret = vfs_statfs(&dir_path, &stat);
	if (ret < 0) {
		photo_printk(AGLINK_DBG_ERROR, "Get %s free space failed:%d\n", path, ret);
		ret = AG_UDISK_FAILED;
		goto out;
	}

	free_space_byte = stat.f_bavail * stat.f_bsize;
	photo_printk(AGLINK_DBG_ALWY, "block sum: %llu block size: %lu udisk free space:%llu\n", stat.f_bavail, stat.f_bsize, free_space_byte);

	if (free_space_byte > MIN_FREE_SPACE)
		ret = AG_UDISK_ENOUGH;
	else
		ret = AG_UDISK_NOT_ENOUGH;

out:
	path_put(&dir_path);
	return ret;
}

static int is_mounted_writable(const char *path)
{
	struct path dir_path;
	int ret = 0;

	if (kern_path(path, LOOKUP_FOLLOW, &dir_path) == 0) {
		ret = !(dir_path.mnt->mnt_flags & MNT_READONLY);
		path_put(&dir_path);
	}

	if (ret == 0 || has_enough_space(path) != AG_UDISK_ENOUGH) {
		return 0;
	}

	// Final verification by writing test file
	ret = ret & _write_mount_test_file(path);

	return ret;
}

static void get_timestamp_string(char *buf, size_t len)
{
    struct timespec64 ts;
    struct tm tm_time;
    time64_t seconds;

    ktime_get_real_ts64(&ts);
    seconds = ts.tv_sec;

    time64_to_tm(seconds, 8 * 3600, &tm_time);

    snprintf(buf, len, "%04ld%02d%02d%02d%02d%02d%03ld",
			tm_time.tm_year + 1900,
			tm_time.tm_mon + 1,
			tm_time.tm_mday,
			tm_time.tm_hour,
			tm_time.tm_min,
			tm_time.tm_sec,
			ts.tv_nsec / 1000000);
}

static int append_filename(const char *photo_name)
{
    struct file *filp;
    loff_t pos;
    char buf[256];
#if LINUX_VERSION_CODE <= KERNEL_VERSION(5, 10, 0)
    mm_segment_t oldfs;
#endif
    int ret = 0;
	int len;

    int flags = O_WRONLY | O_APPEND | O_CREAT | O_SYNC;

    umode_t mode = S_IRUSR | S_IWUSR | S_IRGRP | S_IROTH;

#if LINUX_VERSION_CODE <= KERNEL_VERSION(5, 10, 0)
    oldfs = get_fs();
    set_fs(KERNEL_DS);
#endif

    filp = filp_open(SAVE_FILE_LIST, flags, mode);
    if (IS_ERR(filp)) {
		ret = PTR_ERR(filp);
		photo_printk(AGLINK_DBG_ERROR, "File open error: %d\n", ret);
		goto out;
	}

	len = snprintf(buf, sizeof(buf), "%s\n", photo_name);

	pos = filp->f_pos;
	ret = kernel_write(filp, buf, len, &pos);
	if (ret != len) {
		photo_printk(AGLINK_DBG_ERROR, "Write failed: %d\n", ret);
		ret = (ret < 0) ? ret : -EIO;
	}

	vfs_fsync(filp, 1);

	filp_close(filp, NULL);

out:
#if LINUX_VERSION_CODE <= KERNEL_VERSION(5, 10, 0)
	set_fs(oldfs);
#endif
	return ret;
}

static int save_photo_to_disk(struct sk_buff *tx_skb)
{
    struct file *fp;
    loff_t pos = 0;
    int ret = 0;
	int i;
	int gyro_en = 0;
	char time_buf[32];
	char filename[128];
#if IS_ENABLED(CONFIG_AG_GYRO_USE) && IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	char foldername[32];
	char pathname[128];
#endif


	struct wrapper_buff *wrapper_buff = (struct wrapper_buff *)tx_skb;

	get_timestamp_string(time_buf, sizeof(time_buf));

	const char *save_path = SAVE_FILE_PATH;
#if IS_ENABLED(CONFIG_AG_GYRO_USE) && IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	if (file_node_exists("/proc/video_subdir_name")) {
		snprintf(foldername, sizeof(foldername) - 1, "%s%s", "photo-", time_buf);
		snprintf(pathname, sizeof(pathname) - 1, "%s/%s", SAVE_FILE_PATH, foldername);
		photo_printk(AGLINK_DBG_ALWY, "gyro dir: %s\n", pathname);
		ret = aglink_kern_mkdir(foldername, 0755);
		if (ret == -EEXIST) {
			ret = 0;
		} else if (ret < 0) {
			photo_printk(AGLINK_DBG_ERROR, "create dir failed ret=%d\n", ret);
		} else {
			aglink_gyro_set_foldername(time_buf, strlen(time_buf));
		}
		gyro_en = (ret == 0);
		save_path = gyro_en ? pathname : SAVE_FILE_PATH;
	}
#endif

	int num_images = 1;
	if (wrapper_buff->data[1]) {
		num_images = 2;
	}

	for (i = 0; i < num_images; i++) {
		void *data = NULL;
		size_t size = 0;

		data = wrapper_buff->data[i];
		size = wrapper_buff->len[i];

		if (num_images == 1) {
			snprintf(filename, sizeof(filename), "%s/%s.jpg", save_path, time_buf);
		} else {
			snprintf(filename, sizeof(filename), "%s/%s_%c.jpg", save_path, time_buf, i == 0 ? 'L' : 'R');
		}

		fp = filp_open(filename, O_WRONLY | O_CREAT | O_TRUNC | O_SYNC, 0644);
		if (IS_ERR(fp)) {
			ret = PTR_ERR(fp);
			photo_printk(AGLINK_DBG_ERROR, "Open file failed: %d\n", ret);
			return ret;
		}

		pos = 0;
		ret = kernel_write(fp, data, size, &pos);
		if (ret < 0) {
			photo_printk(AGLINK_DBG_ERROR, "kernel_write failed: %d\n", ret);
			filp_close(fp, NULL);
			goto write_failed;
		}

		if (ret != size) {
			photo_printk(AGLINK_DBG_ERROR, "Write incomplete: %d/%zu\n", ret, size);
			ret = -ENOSPC;
			filp_close(fp, NULL);
			goto write_failed;
		}

		if (vfs_fsync(fp, 0)) {
			photo_printk(AGLINK_DBG_ERROR, "Fsync failed\n");
		}
		photo_printk(AGLINK_DBG_ALWY, "save %s success, size :%d\n", filename, size);
		filp_close(fp, NULL);
	}

	if (gyro_en)
		snprintf(filename, sizeof(filename) - 1, "%s%s", "photo-", time_buf);
	else
		snprintf(filename, sizeof(filename), "%s.jpg", time_buf);

	if (append_filename(filename) < 0) {
		photo_printk(AGLINK_DBG_ERROR, "append filename %s failed\n", filename);
	}

write_failed:
	if (ret == -ENOSPC) {
		if (kern_unlink(filename) == 0) {
			photo_printk(AGLINK_DBG_ERROR, "File %s deleted due to disk full\n", filename);
		} else {
			photo_printk(AGLINK_DBG_ERROR, "Failed to delete file %s\n", filename);
		}
		photo_printk(AGLINK_DBG_ERROR, "DISK FULL!\n");
		aglink_app_generic_rsp(AG_MODE_PHOTO, AG_FAILED_DISK_FULL);
	} else {
		if (photo_save_finish)
			photo_save_finish(time_buf, sizeof(time_buf));
	}

	return ret;
}

static void aglink_wake_up_save_work(void)
{
	wake_up_interruptible(&photo_wq);
}

struct sk_buff *app_get_wrapper_buff(u32 len, const char *func, int num)
{
	struct wrapper_buff *buff = NULL;

	buff = (struct wrapper_buff *)kmalloc(sizeof (struct wrapper_buff), GFP_KERNEL);
	if (!buff)
		return NULL;

	memset(buff, 0, sizeof(struct wrapper_buff));
	buff->data[num] = vmalloc(len);
	if (!buff->data[num]) {
		kfree(buff);
		return NULL;
	}
	buff->len[num] = len;

	return (struct sk_buff *)buff;
}

void aglink_free_wrapeer_buff(struct sk_buff *skb, const char *func)
{
	struct wrapper_buff *buff;
	int i;

	buff = (struct wrapper_buff *)skb;
	for (i = 0; i < 2; i++) {
		if (buff->data[i])
			vfree(buff->data[i]);
	}

	kfree(buff);
}

static int aglink_photo_data_handle(void)
{
	struct sk_buff *tx_skb = NULL;
	bool txq_empty = false;
	int ret = 0;

	txq_empty = aglink_queue_is_empty(&queue_photo_data);

	if (!txq_empty)
		tx_skb = aglink_queue_get(&queue_photo_data);
	else
		return -1;

	if (has_enough_space(SAVE_FILE_PATH) == AG_UDISK_NOT_ENOUGH) {
		photo_printk(AGLINK_DBG_ERROR, "DISK FULL!\n");
		aglink_app_generic_rsp(AG_MODE_PHOTO, AG_FAILED_DISK_FULL);
		aglink_free_wrapeer_buff(tx_skb, __func__);
		return -1;
	}

	ret = save_photo_to_disk(tx_skb);
	if (ret == -ENOSPC) {
		photo_printk(AGLINK_DBG_ERROR, "DISK FULL!\n");
		aglink_app_generic_rsp(AG_MODE_PHOTO, AG_FAILED_DISK_FULL);
	}
	aglink_free_wrapeer_buff(tx_skb, __func__);

	return 0;
}

#define MOUNT_WAIT_MAX_RETRIES   500
#define MOUNT_WAIT_MAX_DELAY_MS  80
#define MOUNT_WAIT_DECREASE_STEP 20

static int aglink_photo_save_thread(void *data)
{
	int rx, term = 0;
	int status = 0;
	int retries = 0;
	int delay_time;

	msleep(500);

	do {
		if (is_mounted_writable(SAVE_FILE_PATH)) {
			photo_printk(AGLINK_DBG_ALWY,
					"UDISK is mounted and writable\n");
			break;
		}

		delay_time = MOUNT_WAIT_MAX_DELAY_MS - retries * MOUNT_WAIT_DECREASE_STEP;

		if (delay_time < 10)
			delay_time = 10;

		photo_printk(AGLINK_DBG_WARN,
				"waiting mount %s, retrying... (%d/%d), delay:%dms\n",
				SAVE_FILE_PATH, retries, MOUNT_WAIT_MAX_RETRIES, delay_time);

		retries++;

		msleep(delay_time);

	} while (retries < MOUNT_WAIT_MAX_RETRIES);

	while (1) {
		status = wait_event_interruptible(photo_wq,
					({rx = !aglink_queue_is_empty(&queue_photo_data);
						term = aglink_k_thread_should_stop(&photo_thread);
						(rx || term);
					}));
		if (term) {
			photo_printk(AGLINK_DBG_ALWY, "aglink photo saving thread exit!\n");
			break;
		}

		photo_printk(AGLINK_DBG_TRC, "photo saving thread, status:%d rx:%d\n", status, rx);

		aglink_photo_data_handle();

		msleep(1);
	}

	aglink_k_thread_exit(&photo_thread);

	return 0;
}

#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
#include <uapi/rt-media/sun252iw1/uapi_rt_media.h>
#elif IS_ENABLED(CONFIG_ARCH_SUN300IW1)
#include <uapi/rt-media/sun300iw1/uapi_rt_media.h>
#else
#error arch is not supported by rt_media.
#endif

int aglink_take_photo_cache(struct sk_buff *skb)
{
	int ret;

	ret = aglink_data_tx_queue_put(&queue_photo_data, skb);
	if (ret) {
		aglink_free_wrapeer_buff(skb, __func__);
		return -1;
	}

	aglink_wake_up_save_work();

	return 0;
}

#define TAKE_PHOTO_MAX_RETRIES 500
#define TAKE_PHOTO_MAX_DELAY_MS 10
#define TAKE_PHOTO_DECREASE_STEP 5

static int save_ae;
static uint8_t g_channel_status[VIDEO_INPUT_CHANNEL_NUM];

int aglink_take_photo(int width,
		int height, int channel, struct sk_buff **skb, int split_enable, int n_frames, int recv_index)
{
    struct sk_buff *in_skb = NULL;
	int ret;
    uint8_t *buff;
	int retries = 0;
	int delay_time;
	int wait_isp_time = 0;
	struct wrapper_buff *wrapper_buff = NULL;
	int num;
	uint64_t size;
	int ev_change[6] = {-20, -20, 0, 0, 20, 20};
	int exp;
	int gain;
	int ev;

    video_stream_s video_stream = {0};
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	video_stream_s video_stream_1 = {0};
#endif
	catch_jpeg_config *config = kmalloc(sizeof(catch_jpeg_config), GFP_KERNEL);
	if (!config) {
		photo_printk(AGLINK_DBG_ERROR, "jpeg config kmalloc failed\n");
		return TP_NO_MEM;
	}
	memset(config, 0, sizeof(catch_jpeg_config));

	video_stream_s *p_stream = &video_stream;
	photo_printk(AGLINK_DBG_ALWY,
			"width:%d, height:%d, channel:%d\n",  width, height, channel);

	config->channel_id = channel;
	config->width = width;
	config->height = height;
	config->qp = 80;

	if (width * height > 6000000) {
		config->b_enable_sharp = 0;
		if (g_channel_status[channel] == 0) {
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
			wait_isp_time = 528;
#elif IS_ENABLED(CONFIG_ARCH_SUN300IW1)
			wait_isp_time = 0;
			msleep(700);
#endif
		}
	} else {
		config->b_enable_sharp = 1;
	}
	if (g_channel_status[channel])
		goto catch_start;

	do {
		unsigned long start_jiffies, end_jiffies;

		/* Record encoder initialization time */
		start_jiffies = jiffies;

		ret = rt_media_catch_jpeg_start_special(channel, config);
		if (!ret) {
			end_jiffies = jiffies;
			if (wait_isp_time) {
				/* Calculate the remaining time for ISP convergence */
				unsigned int elapsed_ms = jiffies_to_msecs(end_jiffies - start_jiffies);

				wait_isp_time = (wait_isp_time > elapsed_ms) ? (wait_isp_time - elapsed_ms) : 0;
				photo_printk(AGLINK_DBG_ALWY,
						"Encoder start took %ums, remaining delay %ums\n",
						elapsed_ms, wait_isp_time);
			}
			break;
		}

		delay_time = TAKE_PHOTO_MAX_DELAY_MS - retries * TAKE_PHOTO_DECREASE_STEP;

		if (delay_time < 5)
			delay_time = 5;

		photo_printk(AGLINK_DBG_WARN,
				"catch jpeg start failed, retrying... (%d/%d),delay:%dms\n",
				retries, TAKE_PHOTO_MAX_RETRIES, delay_time);

		retries++;

		msleep(delay_time);
	} while (retries < TAKE_PHOTO_MAX_RETRIES);

	if (ret) {
		photo_printk(AGLINK_DBG_ERROR, "catch jpeg start failed\n");
		kfree(config);
		return TP_NO_READY;
	}
	if (wait_isp_time > 0)
		msleep(wait_isp_time);

	g_channel_status[channel] = 1;

#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	if (split_enable && (n_frames == 6)) {
		vin_set_hdr_frame_special(channel, 1, ev_change, 6);
	}
#endif
catch_start:
	photo_printk(AGLINK_DBG_ALWY, "catch jpeg start\n");

	if (width * height > 4000000) {
		EXIFInfo exif = {0};
		struct sensor_exp_gain exp_gain = {0};
		strcpy((char *)exif.CameraMake, "allwinner");
		strcpy((char *)exif.CameraModel, "allwinner");
		exif.enableGpsInfo = 1;
		vin_isp_get_exp_gain_special(channel, &exp_gain);
		exif.gps_altitude = exp_gain.gain_val;
		aw_creat_image_sign(&exif);
		rt_media_catch_jpeg_set_exif(channel, &exif);
	}

	wrapper_buff = (struct wrapper_buff *)kmalloc(sizeof (struct wrapper_buff), GFP_KERNEL);
	if (!wrapper_buff) {
		kfree(config);
		return TP_NO_MEM;
	}
	memset(wrapper_buff, 0, sizeof(struct wrapper_buff));
	in_skb = (struct sk_buff *)wrapper_buff;

#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	ret = rt_media_catch_jpeg_get_data_special(channel, &video_stream, split_enable ? &video_stream_1 : NULL, 3000, n_frames, recv_index);
#elif IS_ENABLED(CONFIG_ARCH_SUN300IW1)
	ret = rt_media_catch_jpeg_get_data_special(channel, &video_stream, 3000);
#endif
	if (ret) {
		photo_printk(AGLINK_DBG_ERROR, "catch jpeg get data timeout\n");
		//rt_media_catch_jpeg_stop_special(channel);
		rt_media_catch_jpeg_return_data_special(channel, &video_stream);
		rt_media_catch_jpeg_start_next_special(channel);
		kfree(wrapper_buff);
		kfree(config);
		return TP_TIME_OUT;
	}
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	video_stream.frame_parity = 0;
	if (split_enable)
		video_stream_1.frame_parity = 1;
#endif
put_jpg_data:
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	num = p_stream->frame_parity;
#endif
	size = p_stream->size0 + p_stream->size1 +p_stream->size2;
    photo_printk(AGLINK_DBG_ALWY,
		"VIDEO, id:%d, pts: %llu, size:%u-%u-%u,key:%d, num:%d\n",
		p_stream->id, p_stream->pts,
		p_stream->size0, p_stream->size1, p_stream->size2,
		p_stream->keyframe_flag, p_stream->nDataNum);
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	wrapper_buff->data[num] = vmalloc(size);
	if (!wrapper_buff->data[num]) {
		kfree(config);
		kfree(wrapper_buff);
		return TP_NO_MEM;
	}
	wrapper_buff->len[num] = size;
#elif IS_ENABLED(CONFIG_ARCH_SUN300IW1)
	wrapper_buff->data[0] = vmalloc(size);
	if (!wrapper_buff->data[0]) {
		kfree(config);
		kfree(wrapper_buff);
		return TP_NO_MEM;
	}
	wrapper_buff->len[0] = size;
#endif //CONFIG_ARCH_SUN252IW1

#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	buff = ((struct wrapper_buff *)in_skb)->data[p_stream->frame_parity];
#elif IS_ENABLED(CONFIG_ARCH_SUN300IW1)
	buff = ((struct wrapper_buff *)in_skb)->data[0];
#endif //CONFIG_ARCH_SUN252IW1

    if (p_stream->size0 && p_stream->data0)
		memcpy(buff, p_stream->data0, p_stream->size0);

    if (p_stream->size1 && p_stream->data1)
		memcpy(buff + p_stream->size0,
				p_stream->data1, p_stream->size1);

    if (p_stream->size2 && p_stream->data2)
		memcpy(buff + p_stream->size0 + p_stream->size1,
				p_stream->data2, p_stream->size2);

    rt_media_catch_jpeg_return_data_special(channel, p_stream);
    //rt_media_catch_jpeg_stop_special(channel);

	if (!save_ae) {
		photo_printk(AGLINK_DBG_ALWY, "save ae info\n");
#if IS_ENABLED(CONFIG_ARCH_SUN300IW1)
		vin_set_isp_save_ae_special(channel);
#endif
		save_ae = 1;
	}

#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	if (split_enable && (p_stream->frame_parity == 0)) {
		p_stream = &video_stream_1;
		goto put_jpg_data;
	}
#endif
	if (n_frames == 1)
		rt_media_catch_jpeg_start_next_special(channel);
	*skb = in_skb;
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	if (split_enable && (n_frames == 6) && (recv_index == 5)) {
		vin_set_hdr_frame_special(channel, 0, ev_change, 6);
	}
#endif
	photo_printk(AGLINK_DBG_ALWY, "catch jpeg finish\n");

	kfree(config);
    return TP_SUCCESS;
}

int aglink_take_photo_save_init(photo_save_cb cb)
{
	int ret = 0;

	ret = aglink_queue_init(&queue_photo_data,
			XR_DATA_RX_QUEUE_SZ, "ph_data", aglink_free_wrapeer_buff);
	if (ret)
		return -1;

	init_waitqueue_head(&photo_wq);

	if (aglink_k_thread_create(&photo_thread, "photo_save",
				aglink_photo_save_thread, NULL, 0, 4096)) {
		photo_printk(AGLINK_DBG_ERROR, "create aglink tx thread failed\n");
		goto err0;
	}

	take_photo_save_enable = 1;

	photo_save_finish = cb;

	return 0;
err0:
	aglink_queue_deinit(&queue_photo_data);
	return -1;
}

void aglink_take_photo_save_deinit(void)
{
	if (!take_photo_save_enable)
		return ;

	if (!IS_ERR_OR_NULL(&photo_thread)) {
		wake_up(&photo_wq);
		aglink_k_thread_delete(&photo_thread);
	}

	aglink_queue_deinit(&queue_photo_data);
}

int aglink_get_rt_media_jpg_resolution(int channel, int *width, int *height)
{
	int ret;
	encode_config preset_config;

	ret = rt_media_get_preset_config(channel, &preset_config);
	if (ret < 0) {
		photo_printk(AGLINK_DBG_ERROR, "get resolution failed!\n");
		return ret;
	}

	if ((channel != preset_config.ch_id) || (preset_config.b_get_from_dts == 0)) {
		ret = -1;
		photo_printk(AGLINK_DBG_ERROR, "get resolution(id %d - dts %d) invalid!\n", preset_config.ch_id, preset_config.b_get_from_dts);
		return ret;
	}
	*width = preset_config.jpg_w;
	*height = preset_config.jpg_h;

	return ret;
}
