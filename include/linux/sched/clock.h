/* SPDX-License-Identifier: GPL-2.0 */
#ifndef _LINUX_SCHED_CLOCK_H
#define _LINUX_SCHED_CLOCK_H

#include <linux/smp.h>

/*
 * Do not use outside of architecture code which knows its limitations.
 *
 * sched_clock() has no promise of monotonicity or bounded drift between
 * CPUs, use (which you should not) requires disabling IRQs.
 *
 * Please use one of the three interfaces below.
 */
extern u64 sched_clock(void);

#ifdef CONFIG_FASTBOOT_PRINT_BOOTTIME
/*
 * Don't change this to pr_debug() because that requires
 * CONFIG_DYNAMIC_DEBUG and we want a simple 'initcall_debug' on the
 * kernel commandline to print this all the time at the debug level.
 */
#define aw_printf(fmt, args...) \
	printk(KERN_INFO "[FASTBOOT_STUB]: " fmt, ##args)
#define aw_measure_time(x)                                                  \
	do {                                                                \
		u64 t1, t2, rt1, rt2, ts;                                   \
		t1 = sched_clock();                                         \
		rt1 = sched_get_runtime();                                  \
		x;                                                          \
		ts = get_timestamp64();                                     \
		rt2 = sched_get_runtime();                                  \
		t2 = sched_clock();                                         \
		aw_printf("call %s cost: %llu (%llu) us (TS 0x%llx)\n", #x, \
			  (t2 - t1) >> 10, (rt2 - rt1) >> 10, ts);          \
	} while (0)
#define aw_measure_time_ret(x, ret_val)                                     \
	do {                                                                \
		u64 t1, t2, rt1, rt2, ts;                                   \
		t1 = sched_clock();                                         \
		rt1 = sched_get_runtime();                                  \
		ret_val = (x);                                              \
		ts = get_timestamp64();                                     \
		rt2 = sched_get_runtime();                                  \
		t2 = sched_clock();                                         \
		aw_printf("call %s cost: %llu (%llu) us (TS 0x%llx)\n", #x, \
			  (t2 - t1) >> 10, (rt2 - rt1) >> 10, ts);          \
	} while (0)
#define aw_measure_time_name(x, name)                                          \
	do {                                                                   \
		u64 t1, t2, rt1, rt2, ts;                                      \
		t1 = sched_clock();                                            \
		rt1 = sched_get_runtime();                                     \
		x;                                                             \
		ts = get_timestamp64();                                        \
		rt2 = sched_get_runtime();                                     \
		t2 = sched_clock();                                            \
		aw_printf("call %s dev %s cost: %llu (%llu) us (TS 0x%llx)\n", \
			  #x, name, (t2 - t1) >> 10, (rt2 - rt1) >> 10, ts);   \
	} while (0)
#ifdef FASTBOOT_PRINT_INITCALL_TIME
#define aw_measure_initcall_time(x, fn)                                      \
	do {                                                                 \
		u64 t1, t2, rt1, rt2, ts;                                    \
		t1 = sched_clock();                                          \
		rt1 = sched_get_runtime();                                   \
		x;                                                           \
		ts = get_timestamp64();                                      \
		rt2 = sched_get_runtime();                                   \
		t2 = sched_clock();                                          \
		aw_printf("initcall %pS cost: %llu (%llu) us (TS 0x%llx)\n", \
			  fn, (t2 - t1) >> 10, (rt2 - rt1) >> 10, ts);       \
	} while (0)
#else
#define aw_measure_initcall_time(x, fn) (x);
#endif
#else
#define aw_printf(fmt, args...)
#define aw_measure_time(x) (x);
#define aw_measure_time_ret(x, ret_val) \
	do {                            \
		ret_val = (x);          \
	} while (0)
#define aw_measure_time_name(x, name) (x);
#define aw_measure_initcall_time(x, fn) (x);
#endif

#if defined(CONFIG_ARCH_WANTS_NO_INSTR) || defined(CONFIG_GENERIC_SCHED_CLOCK)
extern u64 sched_clock_noinstr(void);
#else
static __always_inline u64 sched_clock_noinstr(void)
{
	return sched_clock();
}
#endif

/*
 * See the comment in kernel/sched/clock.c
 */
extern u64 running_clock(void);
extern u64 sched_clock_cpu(int cpu);

extern void sched_clock_init(void);

#ifndef CONFIG_HAVE_UNSTABLE_SCHED_CLOCK
static inline void sched_clock_tick(void)
{
}

static inline void clear_sched_clock_stable(void)
{
}

static inline void sched_clock_idle_sleep_event(void)
{
}

static inline void sched_clock_idle_wakeup_event(void)
{
}

static inline u64 cpu_clock(int cpu)
{
	return sched_clock();
}

static __always_inline u64 local_clock_noinstr(void)
{
	return sched_clock_noinstr();
}

static __always_inline u64 local_clock(void)
{
	return sched_clock();
}
#else
extern int sched_clock_stable(void);
extern void clear_sched_clock_stable(void);

/*
 * When sched_clock_stable(), __sched_clock_offset provides the offset
 * between local_clock() and sched_clock().
 */
extern u64 __sched_clock_offset;

extern void sched_clock_tick(void);
extern void sched_clock_tick_stable(void);
extern void sched_clock_idle_sleep_event(void);
extern void sched_clock_idle_wakeup_event(void);

/*
 * As outlined in clock.c, provides a fast, high resolution, nanosecond
 * time source that is monotonic per cpu argument and has bounded drift
 * between cpus.
 *
 * ######################### BIG FAT WARNING ##########################
 * # when comparing cpu_clock(i) to cpu_clock(j) for i != j, time can #
 * # go backwards !!                                                  #
 * ####################################################################
 */
static inline u64 cpu_clock(int cpu)
{
	return sched_clock_cpu(cpu);
}

extern u64 local_clock_noinstr(void);
extern u64 local_clock(void);

#endif

#ifdef CONFIG_IRQ_TIME_ACCOUNTING
/*
 * An i/f to runtime opt-in for irq time accounting based off of sched_clock.
 * The reason for this explicit opt-in is not to have perf penalty with
 * slow sched_clocks.
 */
extern void enable_sched_clock_irqtime(void);
extern void disable_sched_clock_irqtime(void);
#else
static inline void enable_sched_clock_irqtime(void)
{
}
static inline void disable_sched_clock_irqtime(void)
{
}
#endif

#endif /* _LINUX_SCHED_CLOCK_H */
