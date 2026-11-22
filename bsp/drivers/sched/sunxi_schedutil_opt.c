// SPDX-License-Identifier: GPL-2.0-only
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved.
 */
/*
 * Allwinner sched-freq
 *
 * Copyright (C) 2022 Allwinner.
 */

#include <linux/arch_topology.h>
#include <linux/cpufreq.h>
#include <linux/cpumask.h>
#include <linux/kobject.h>
#include <linux/kthread.h>
#include <linux/sched.h>
#include <linux/sysfs.h>

#include <trace/hooks/cpufreq.h>
#include <trace/hooks/sched.h>
#include <uapi/linux/sched/types.h>

static struct kobject *schedutil_opt_kobj;

#define SCALE_BASE 1024
#define SCALE_DEFAULT 1024
#define SCALE_MIN 0
#define SCALE_MAX 2048

static atomic_t cur_scale = ATOMIC_INIT(SCALE_DEFAULT);
static struct cpumask cur_cpumask;

static const struct cpumask *get_target_cpumask(void)
{
	return &cur_cpumask;
}

static ssize_t info_show(struct kobject *kobj, struct kobj_attribute *attr,
			 char *buf)
{
	const struct cpumask *mask = get_target_cpumask();

	return sprintf(buf, "CPUs: %*pbl - (freq_scale=%d/1024)\n", nr_cpu_ids,
		       mask, atomic_read(&cur_scale));
}

static ssize_t cpumask_show(struct kobject *kobj, struct kobj_attribute *attr,
			    char *buf)
{
	ssize_t count = 0;
	int cpu;

	for_each_cpu(cpu, &cur_cpumask) {
		int start = cpu, end = cpu;

		while (cpu + 1 < nr_cpu_ids &&
		       cpumask_test_cpu(cpu + 1, &cur_cpumask)) {
			end = ++cpu;
		}

		if (count > 0)
			count += sprintf(buf + count, ",");

		if (start == end) {
			count += sprintf(buf + count, "%d", start);
		} else {
			count += sprintf(buf + count, "%d-%d", start, end);
		}
	}

	count += sprintf(buf + count, "\n");
	return count;
}

static ssize_t cpumask_store(struct kobject *kobj, struct kobj_attribute *attr,
			     const char *buf, size_t count)
{
	cpumask_var_t new_mask;
	int ret;

	if (!alloc_cpumask_var(&new_mask, GFP_KERNEL)) {
		pr_err("Failed to allocate cpumask\n");
		return -ENOMEM;
	}

	ret = cpulist_parse(buf, new_mask);
	if (ret) {
		pr_err("Failed to parse CPU list: %d\n", ret);
		goto out_free;
	}

	if (cpumask_empty(new_mask)) {
		pr_err("CPU mask cannot be empty\n");
		ret = -EINVAL;
		goto out_free;
	}

	if (!cpumask_subset(new_mask, cpu_possible_mask)) {
		pr_err("Invalid CPUs in mask. Possible CPUs: %*pbl\n",
		       nr_cpu_ids, cpu_possible_mask);
		ret = -EINVAL;
		goto out_free;
	}

	cpumask_copy(&cur_cpumask, new_mask);

	pr_info("CPU mask updated to: %*pbl\n", nr_cpu_ids, new_mask);

	ret = count;

out_free:
	free_cpumask_var(new_mask);
	return ret;
}

static ssize_t scale_show(struct kobject *kobj, struct kobj_attribute *attr,
			  char *buf)
{
	int factor = atomic_read(&cur_scale);

	return sprintf(buf, "%d\n", factor);
}

static ssize_t scale_store(struct kobject *kobj, struct kobj_attribute *attr,
			   const char *buf, size_t count)
{
	int factor, ret;

	ret = kstrtoint(buf, 10, &factor);
	if (ret < 0) {
		pr_err("Invalid scale factor value\n");
		return ret;
	}

	if (factor < SCALE_MIN || factor > SCALE_MAX) {
		pr_err("Scale factor must be between %d and %d (%d=1.0x)\n",
		       SCALE_MIN, SCALE_MAX, SCALE_DEFAULT);
		return -EINVAL;
	}

	atomic_set(&cur_scale, factor);

	pr_info("Scale factor set to %d/1024 (%d.%03dx)\n", factor,
		factor / SCALE_BASE, (factor % SCALE_BASE) * 1000 / SCALE_BASE);

	return count;
}

static void sunxi_map_util_freq_handle(void *p, unsigned long util,
				       unsigned long freq, unsigned long cap,
				       unsigned long *next_freq,
				       struct cpufreq_policy *policy,
				       bool *need_freq_update)
{
	int scale_factor;

	scale_factor = atomic_read(&cur_scale);

	if (scale_factor != SCALE_DEFAULT && *next_freq == 0) {
		unsigned long raw_freq;

		raw_freq = map_util_freq(util, freq, cap);

		raw_freq = (raw_freq * scale_factor) >> 10;

		raw_freq = clamp_val(raw_freq, policy->min, policy->max);

		*next_freq = raw_freq;

		pr_debug("Scaled frequency for policy%d: util=%lu, raw=%lu, "
			 "scaled=%lu (scale=%d/1024)\n",
			 policy->cpu, util, freq, raw_freq, scale_factor);
	}
}

static void sunxi_cpufreq_transition_handler(void *data,
					     struct cpufreq_policy *policy)
{
	struct task_struct *task = current;

	if (strncmp(task->comm, "sugov:", 6) != 0)
		return;

	if (task->cpus_ptr &&
	    cpumask_equal(task->cpus_ptr, get_target_cpumask())) {
		return;
	}

	struct sched_param param = {.sched_priority = 49};
	int ret = sched_setscheduler_nocheck(task, SCHED_FIFO, &param);

	if (ret) {
		pr_err("Failed to set SCHED_FIFO for %s: %d\n", task->comm,
		       ret);
		return;
	}

	ret = set_cpus_allowed_ptr(task, get_target_cpumask());
	if (ret)
		pr_err("Failed to set affinity for %s: %d\n", task->comm, ret);
	else
		pr_info("Successfully configured %s\n", task->comm);

}

static void init_cpumasks(void)
{
	cpumask_copy(&cur_cpumask, cpu_possible_mask);
}

static struct kobj_attribute info_attribute =
__ATTR(info, 0440, info_show, NULL);

static struct kobj_attribute sugov_cpumask_attribute =
__ATTR(sugov_cpumask, 0660, cpumask_show, cpumask_store);

static struct kobj_attribute freq_scale_attribute =
__ATTR(freq_scale, 0660, scale_show, scale_store);

static struct attribute *schedutil_opt_attrs[] = {
&info_attribute.attr, &sugov_cpumask_attribute.attr,
&freq_scale_attribute.attr, NULL,
};

static struct attribute_group schedutil_opt_attr_group = {
.attrs = schedutil_opt_attrs,
};

static int __init schedutil_opt_init(void)
{
	int ret;

	init_cpumasks();
	try_module_get(THIS_MODULE);
	schedutil_opt_kobj =
	    kobject_create_and_add("schedutil_opt", kernel_kobj);
	if (!schedutil_opt_kobj) {
		pr_err("Failed to create schedutil_opt kobject\n");
		return -ENOMEM;
	}
	ret = sysfs_create_group(schedutil_opt_kobj, &schedutil_opt_attr_group);
	if (ret) {
		pr_err("Failed to create attribute file\n");
		goto error;
	}
	ret = register_trace_android_vh_map_util_freq(
	    sunxi_map_util_freq_handle, NULL);
	if (ret) {
		pr_err("Failed to register map_util_freq hook: %d\n", ret);
		goto error;
	}

	ret = register_trace_android_rvh_cpufreq_transition(
	    sunxi_cpufreq_transition_handler, NULL);
	if (ret) {
		pr_err("Failed to register cpufreq_transition hook: %d\n", ret);
		goto error;
	}

	pr_info("schedutil_opt_init initialized\n");
	return 0;

error:
	sysfs_remove_group(schedutil_opt_kobj, &schedutil_opt_attr_group);
	kobject_put(schedutil_opt_kobj);
	return ret;
}

static void __exit schedutil_opt_exit(void)
{
	unregister_trace_android_vh_map_util_freq(sunxi_map_util_freq_handle,
						  NULL);

	if (schedutil_opt_kobj) {
		sysfs_remove_group(schedutil_opt_kobj,
				   &schedutil_opt_attr_group);
		kobject_put(schedutil_opt_kobj);
	}

	pr_info("schedutil_opt_exit exited\n");
}

module_init(schedutil_opt_init);
module_exit(schedutil_opt_exit);

MODULE_DESCRIPTION("sunxi schedutil_opt");
MODULE_LICENSE("GPL v2");
MODULE_VERSION("1.0.0");
MODULE_AUTHOR("jiangbin<jiangbin@allwinnertech.com>");
