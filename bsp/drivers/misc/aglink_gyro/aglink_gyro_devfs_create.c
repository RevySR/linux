#include <linux/proc_fs.h>
#include <linux/cdev.h>
#include <linux/device.h>
#include <linux/fs.h>
#include <linux/poll.h>
#include "aglink_gyro.h"
#include "aglink_gyro_osintf.h"
#include "debug.h"

#define GYRO_DEVICE_NAME "aw_gyro"
#define GYRO_CLASS_NAME "gyro_class"

static struct cdev gyro_cdev;
static struct class *gyro_class;
static struct device *gyro_device;
static dev_t dev_no;

typedef struct gyro_sysfs_t {
	int cap_enable;
} gyro_sysfs_t;

static gyro_sysfs_t gyro_sysfs;

extern void aglink_gyro_sample_stop(void);
extern int aglink_gyro_sample_kick_start(void);
extern ssize_t aglink_gyro_read(struct file *file, char __user *buf, size_t count, loff_t *ppos);
extern __poll_t aglink_gyro_poll(struct file *file, poll_table *wait);

static const struct file_operations gyro_fops = {
	.owner = THIS_MODULE,
	.read = aglink_gyro_read,
	.poll = aglink_gyro_poll,
};

static int gyro_char_device_init(void)
{
	int ret;

	ret = alloc_chrdev_region(&dev_no, 0, 1, GYRO_DEVICE_NAME);
	if (ret < 0) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to allocate chrdev region\n");
		return ret;
	}

	cdev_init(&gyro_cdev, &gyro_fops);
	gyro_cdev.owner = THIS_MODULE;

	ret = cdev_add(&gyro_cdev, dev_no, 1);
	if (ret < 0) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to add cdev\n");
		goto fail_unregister;
	}

	//gyro_class = class_create(THIS_MODULE, GYRO_CLASS_NAME);
	gyro_class = class_create(GYRO_CLASS_NAME);
	if (IS_ERR(gyro_class)) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to create class\n");
		ret = PTR_ERR(gyro_class);
		goto fail_cdev_del;
	}

	gyro_device = device_create(gyro_class, NULL, dev_no, NULL, GYRO_DEVICE_NAME);
	if (IS_ERR(gyro_device)) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to create device\n");
		ret = PTR_ERR(gyro_device);
		goto fail_class_destroy;
	}

	gyro_printk(AGLINK_GYRO_DBG_ALWY, "Gyro character device created: /dev/%s\n", GYRO_DEVICE_NAME);
	return 0;

fail_class_destroy:
	class_destroy(gyro_class);
fail_cdev_del:
	cdev_del(&gyro_cdev);
fail_unregister:
	unregister_chrdev_region(dev_no, 1);
	return ret;
}

static void gyro_char_device_exit(void)
{
	device_destroy(gyro_class, dev_no);
	class_destroy(gyro_class);
	cdev_del(&gyro_cdev);
	unregister_chrdev_region(dev_no, 1);
	gyro_printk(AGLINK_GYRO_DBG_ALWY, "Gyro character device removed\n");
}

static void gyro_dev_release(struct device *dev)
{
	/* static device, nothing to free */
}

static struct bus_type gyro_bus = {
    .name = "gyro",
};

static struct device gyro_dev;

static ssize_t aglink_gyro_capen_show(struct device *dev, struct device_attribute *attr, char *buf)
{
	gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro cap_en: %d\n", gyro_sysfs.cap_enable);
	return sprintf(buf, "%d\n", gyro_sysfs.cap_enable);
}

static ssize_t aglink_gyro_capen_store(struct device *dev, struct device_attribute *attr, const char *buf, size_t count)
{
	int value;
	ssize_t ret;
	ret = kstrtoint(buf, 10, &value);

	if (ret < 0)
		return ret;

	if (value == 1 && !gyro_sysfs.cap_enable) {
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "start cap gyro\n");
		ret = aglink_gyro_sample_kick_start();
		if (ret) {
			gyro_printk(AGLINK_GYRO_DBG_ERROR, "aglink gyro start sample failed\n");
			return ret;
		}
		aglink_gyro_set_low_power(AGLINK_GYRO_POWER_MODE_ACTIVE);
		gyro_sysfs.cap_enable = 1;
	} else if (value == 0 && gyro_sysfs.cap_enable) {
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "stop cap gyro\n");
		aglink_gyro_sample_stop();
		aglink_gyro_set_low_power(AGLINK_GYRO_POWER_MODE_SLEEP);
		gyro_sysfs.cap_enable = 0;
	} else if (value == 0 && !gyro_sysfs.cap_enable) {
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro already stopped\n");
	} else if (value == 1 && gyro_sysfs.cap_enable) {
		gyro_printk(AGLINK_GYRO_DBG_ALWY, "gyro already started\n");
	} else {
		return -EINVAL;
	}

	return count;
}

static struct device_attribute gyro_class_attrs[] = {
	__ATTR(cap_en, 0644, aglink_gyro_capen_show, aglink_gyro_capen_store),
};

static int aglink_gyro_sysfs_create(void)
{
	int ret, i;
	ret = bus_register(&gyro_bus);
	if (ret) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "gyro: bus register failed\n");
		return ret;
	}

	memset(&gyro_dev, 0, sizeof(struct device));
	gyro_dev.bus = &gyro_bus;
	gyro_dev.init_name = "gyro";
	gyro_dev.release = gyro_dev_release;
	ret = device_register(&gyro_dev);
	if (ret) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "gyro: device register failed\n");
		goto bus_err;
	}

	for (i = 0; i < ARRAY_SIZE(gyro_class_attrs); i++) {
		ret = device_create_file(&gyro_dev, &gyro_class_attrs[i]);
		if (ret) {
			gyro_printk(AGLINK_GYRO_DBG_ERROR, "sysfs create [%s] fail\n", gyro_class_attrs[i].attr.name);
			while (i--) {
				device_remove_file(&gyro_dev, &gyro_class_attrs[i]);
			}
			goto dev_err;
		}
	}

	gyro_printk(AGLINK_GYRO_DBG_ALWY, "Gyro sysfs node created: /sys/devices/gyro/cap_en\n");

	return 0;

dev_err:
	device_unregister(&gyro_dev);
bus_err:
	bus_unregister(&gyro_bus);
	return ret;
}

static int aglink_gyro_sysfs_remove(void)
{
	int i;
	for (i = 0; i < ARRAY_SIZE(gyro_class_attrs); i++) {
		device_remove_file(&gyro_dev, &gyro_class_attrs[i]);
	}
	device_unregister(&gyro_dev);
	bus_unregister(&gyro_bus);
	return 0;
}

int aglink_gyro_devfs_init(void)
{
	int ret;
	ret = aglink_gyro_sysfs_create();
	if (ret) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to create gyro sysfs node\n");
		return ret;
	}

	ret = gyro_char_device_init();
	if (ret) {
		gyro_printk(AGLINK_GYRO_DBG_ERROR, "Failed to initialize gyro char device\n");
		goto fail;
	}

	return 0;

fail:
	aglink_gyro_sysfs_remove();
	return ret;
}
EXPORT_SYMBOL(aglink_gyro_devfs_init);

int aglink_gyro_devfs_deinit(void)
{
	gyro_char_device_exit();

	aglink_gyro_sysfs_remove();

	return 0;
}
EXPORT_SYMBOL(aglink_gyro_devfs_deinit);
