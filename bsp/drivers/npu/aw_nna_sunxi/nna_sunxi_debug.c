// SPDX-License-Identifier: GPL-2.0-or-later

#include "nna_sunxi_debug.h"
#include <linux/module.h>
#include <linux/string.h>
#include <linux/kernel.h>
#include <linux/slab.h>
#include <linux/debugfs.h>
#include <linux/uaccess.h>
#include <linux/clk.h>
#include <linux/reset.h>
#include <linux/err.h>
#include <linux/platform_device.h>
#include <uapi/linux/sunxi_nna.h>

struct dentry    *debugfs_parent;
static DEFINE_MUTEX(debugfs_mutex);

static loff_t nna_freq_show(
	void *m,
	void *data)
{
	loff_t len = 0;
	unsigned long cur_freq = 0;

	struct seq_file *ptr = (struct seq_file *)m;

	mutex_lock(&debugfs_mutex);
	cur_freq = nna_clk_get_freq();

	seq_printf(ptr, "%lu (Hz) <---- current freq\n", cur_freq);

	mutex_unlock(&debugfs_mutex);
	return len;
}

static ssize_t nna_freq_set(
	const char *buf,
	size_t count
	)
{
	unsigned long freq = 0;

	freq = simple_strtoull(buf, NULL, 10);

	mutex_lock(&debugfs_mutex);

	if (nna_clk_set_freq(freq))
		NNA_ERR("failed to update freq\n");
	else
		NNA_ERR("success to update to frequency %lu\n", freq);

	mutex_unlock(&debugfs_mutex);
	return count;
}

static ssize_t nna_debugfs_nna_freq_write(
	struct file *file,
	const char __user *ubuf,
	size_t count,
	loff_t *ppos
    )
{
	char buf[128] = {};
	if (count > 16) {
		NNA_ERR("please echo a valid frequency number\n");
		return count;
	}

	if (copy_from_user(&buf, ubuf, count)) {
		NNA_ERR("copy user data to kernel space fail,not reset time profile data.\n");
	}

	nna_freq_set((const char *)&buf, count);

	return count;
}

static int nna_seq_nna_freq_show(
	struct seq_file *s,
	void *v
	)
{
	return nna_freq_show((void *)s, NNA_NULL);
}

static int nna_debugfs_nna_freq_open(
	struct inode *inode,
	struct file *file
    )
{
	return single_open(file, nna_seq_nna_freq_show, inode->i_private);
}

static const struct file_operations nna_debugfs_nna_freq_ops = {
	.owner      = THIS_MODULE,
	.open       = nna_debugfs_nna_freq_open,
	.read       = seq_read,
	.llseek     = seq_lseek,
	.release    = single_release,
	.write      = nna_debugfs_nna_freq_write,
};

nna_status_e nna_debug_create_debugfs(void)
{
	nna_status_e status = NNA_SUCCESS;
	debugfs_parent = debugfs_create_dir("AWNN", NULL);
	if (!debugfs_parent) {
		NNA_ERR("create AWNN debugfs dir failed.\n");
		status = NNA_ERROR_FAILURE;
		return status;
	}
	debugfs_create_file("nna_freq", 0644, debugfs_parent, NULL, &nna_debugfs_nna_freq_ops);

	return status;
}

nna_status_e nna_debug_destroy_debugfs(void)
{
	if (debugfs_parent != NNA_NULL) {
		debugfs_remove_recursive(debugfs_parent);
		debugfs_parent = NNA_NULL;
	}
	return NNA_SUCCESS;
}

nna_status_e  nna_debug_create_fs(void)
{
	nna_status_e status = NNA_SUCCESS;

	status = nna_debug_create_debugfs();

	return status;
}

nna_status_e  nna_debug_destroy_fs(void)
{
	nna_status_e status = NNA_SUCCESS;

	status = nna_debug_destroy_debugfs();

	return status;
}

EXPORT_SYMBOL_GPL(nna_debug_create_fs);
EXPORT_SYMBOL_GPL(nna_debug_destroy_fs);

MODULE_AUTHOR("czh@allwinnertech.com");
MODULE_LICENSE("GPL");
MODULE_VERSION("0.0.2");
MODULE_DESCRIPTION("aw nna sunxi driver");