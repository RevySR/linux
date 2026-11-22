/* SPDX-License-Identifier: GPL-2.0-or-later
 *
 * Allwinner SoCs hdmi2.1 driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

/* elliptic dependencies */
#include <linux/delay.h>
#include <linux/vmalloc.h>
#include <linux/kernel.h>
#include <linux/slab.h>
#include <linux/mm.h>

#include "elliptic_common.h"

int32_t elp_memcmp(const void *s1, const void *s2, uint32_t n)
{
	return memcmp(s1, s2, n);
}

void *elp_memset(void *s, int32_t c, uint32_t n)
{
	return memset(s, c, n);
}

void *elp_memcpy(void *dest, const void *src, uint32_t n)
{
	return memcpy(dest, src, n);
}

int32_t elp_inv_memcmp(const void *s1, const void *s2, uint32_t n)
{
	return memcmp(s1, s2, n);
}

uint8_t *elp_strcpy(void *dest, const void *src)
{
	return (uint8_t *)strcpy(dest, src);
}

int32_t elp_strcmp(const void *str1, const void *str2)
{
	return strcmp(str1, str2);
}

void *elp_malloc(uint32_t size, uint32_t *stack_ptr)
{
	(void)stack_ptr;
	return kmalloc(size, GFP_KERNEL | __GFP_ZERO);
}

void elp_free(void *ptr)
{
	kfree(ptr);
}

void *elp_calloc(uint32_t nmemb, uint32_t size, uint32_t *stack_ptr)
{
	(void)stack_ptr;
	return 0;
 //  return calloc(nmemb, size);
}

uint32_t elp_getpid(void)
{
	return 0;
	//return (uint32_t)getpid();
}

void elp_assert(uint8_t x, uint8_t const *func_name, uint8_t const *file_name, uint32_t line_number)
{
	if (x == 0) {
		printk("ELP ASSERTION: %s / %s() / %d\n", file_name, func_name, line_number);
	}
}

uint32_t elp_strlen(const void *str)
{
	return strlen(str);
}

#ifndef ELLIPTIC_DISABLE_SYSTEM_SEMAPHORE
/* sem_init() initializes the unnamed semaphore at the address pointed
 * to by sem. The value argument specifies the initial value for the
 * semaphore.
 *
 * The pshared argument indicates whether this semaphore is to be shared
 * between the threads of a process, or between processes.
 *
 * If pshared has the value 0, then the semaphore is shared between the
 * threads of a process, and should be located at some address that is
 * visible to all threads (e.g., a global variable, or a variable
 * allocated dynamically on the heap).
 *
 * If pshared is nonzero, then the semaphore is shared between
 * processes, and should be located in a region of shared memory (see
 * shm_open(3), mmap(2), and shmget(2)).  (Since a child created by
 * fork(2) inherits its parent's memory mappings, it can also access the
 * semaphore.)  Any process that can access the shared memory region can
 * operate on the semaphore using sem_post(3), sem_wait(3), and so on.
 *
 * Initializing a semaphore that has already been initialized results in
 * undefined behavior. */
int32_t elp_sem_init(elp_semaphore **sem, int pshared, uint32_t value)
{
	int st;
	sem_t *s = ELP_MALLOC(sizeof(sem_t));

	if (s == 0)
		return ELP_SYSTEM_FAILED;

	(*sem) = (elp_semaphore *)s;

	st = sem_init(s, pshared, value);
	return ((st == 0) ? ELP_SYSTEM_OK : ELP_SYSTEM_FAILED);
}

/* sem_open() creates a new POSIX named semaphore or opens an existing
 * semaphore. The semaphore is identified by name.
 * The oflag argument specifies flags that control the operation of the
 * call. (Definitions of the flags values can be obtained by including
 *  <fcntl.h>.) */
elp_semaphore *elp_sem_open(const char *name, elp_mode_t mode, uint32_t value)
{
	// first try to open it to check existence
	sem_t *sem;

	(void)mode;
	(void)value;

	sem = sem_open(name, 0);
	if (sem == 0) {
		if (errno == -ENOENT) {
			return (elp_semaphore *)-1;
		}
	}
	return (elp_semaphore *)sem;
}

/* sem_close() closes the named semaphore referred to by sem, allowing
 * any resources that the system has allocated to the calling process
 * for this semaphore to be freed. */
int32_t elp_sem_close(elp_semaphore *sem)
{
	return sem_close((sem_t *)sem);
}

/* sem_unlink() removes the named semaphore referred to by name. The
 * semaphore name is removed immediately. The semaphore is destroyed
 * once all other processes that have the semaphore open close it. */
int32_t elp_sem_unlink(const char *name)
{
	int r = sem_unlink(name);

	return r != 0 ? errno : r;
}

/* sem_destroy() destroys the unnamed semaphore at the address pointed
 * to by sem.
 *
 * Only a semaphore that has been initialized by sem_init(3) should be
 * destroyed using sem_destroy().
 *
 * Destroying a semaphore that other processes or threads are currently
 * blocked on (in sem_wait(3)) produces undefined behavior.
 *
 * Using a semaphore that has been destroyed produces undefined results,
 * until the semaphore has been reinitialized using sem_init(3). */
int32_t elp_sem_destroy(elp_semaphore *sem)
{
	if (sem == 0)
		return ELP_SYSTEM_FAILED;

	sem_destroy((sem_t *)sem);
	elp_free((sem_t *)sem);

	return ELP_SYSTEM_OK;
}

/* sem_post() increments (unlocks) the semaphore pointed to by sem. If
 * the semaphore's value consequently becomes greater than zero, then
 * another process or thread blocked in a sem_wait(3) call will be woken
 * up and proceed to lock the semaphore.
 */
int32_t elp_sem_post(elp_semaphore *sem)
{
	return sem_post((sem_t *)sem);
}

/* sem_wait() decrements (locks) the semaphore pointed to by sem. If
 * the semaphore's value is greater than zero, then the decrement
 * proceeds, and the function returns, immediately.  If the semaphore
 * currently has the value zero, then the call blocks until either it
 * becomes possible to perform the decrement (i.e., the semaphore value
 * rises above zero), or a signal handler interrupts the call. */
int32_t elp_sem_wait(elp_semaphore *sem)
{
	return sem_wait((sem_t *)sem);
}

/* sem_trywait() is the same as sem_wait(), except that if the decrement
 * cannot be immediately performed, then call returns an error (errno
 * set to EAGAIN) instead of blocking. */
int elp_sem_trywait(elp_semaphore *sem)
{
	return sem_trywait(sem);
}

/* sem_timedwait() is the same as sem_wait(), except that abs_timeout
 * specifies a limit on the amount of time that the call should block if
 * the decrement cannot be immediately performed.  The abs_timeout
 * argument points to a structure that specifies an absolute timeout in
 * seconds and nanoseconds since the Epoch, 1970-01-01 00:00:00 +0000
 * (UTC). This structure is defined as follows:
 *
 *   struct timespec {
 *      time_t tv_sec;      // Seconds /
 *      long   tv_nsec;     // Nanoseconds [0 .. 999999999] /
 *   };
 *
 * If the timeout has already expired by the time of the call, and the
 * semaphore could not be locked immediately, then sem_timedwait() fails
 * with a timeout error (errno set to ETIMEDOUT). */
int elp_sem_timedwait(elp_semaphore *sem, const elp_timespec *abs_timeout)
{
   return sem_timedwait((sem_t *)sem, (struct timespec *)abs_timeout);
}

int32_t elp_sem_getvalue(elp_semaphore *sem, int *value)
{
	int val = 0;
	sem_getvalue((sem_t *)sem, &val);
	*value = val;
	return 0 ;
}
#endif

void elp_msleep(uint32_t ms)
{
	mdelay(ms);
}

int32_t elp_pthread_mutex_init(elp_pthread_mutex **mutex, uint32_t flags)
{
#if !(defined(ELLIPTIC_DISABLE_SYSTEM_MUTEX))
	pthread_mutex_t *m;
	(void)flags;

	if (*mutex == 0)
		m = ELP_MALLOC(sizeof(pthread_mutex_t));
	else
		m = (*mutex);

	if (m == 0)
		return ELP_SYSTEM_FAILED;

	(*mutex) = m;

	return pthread_mutex_init(m, 0);
#else
	(void)mutex;
	(void)flags;
	return ELP_SYSTEM_OK;
#endif
}

int32_t elp_pthread_mutex_destroy(elp_pthread_mutex *mutex)
{
#if !(defined(ELLIPTIC_DISABLE_SYSTEM_MUTEX))
	pthread_mutex_t *m = (pthread_mutex_t *)mutex;

	if (m) {
		pthread_mutex_destroy(m);
		elp_free(m);
	}
#endif
	return ELP_SYSTEM_OK;
}

int32_t elp_pthread_mutex_lock(elp_pthread_mutex *mutex)
{
#if !(defined(ELLIPTIC_DISABLE_SYSTEM_MUTEX))
	pthread_mutex_t *m = (pthread_mutex_t *)mutex;

	return pthread_mutex_lock(m);
#else
	return ELP_SYSTEM_OK;
#endif
}

int32_t elp_pthread_mutex_unlock(elp_pthread_mutex *mutex)
{
#if !(defined(ELLIPTIC_DISABLE_SYSTEM_MUTEX))
	pthread_mutex_t *m = (pthread_mutex_t *)mutex;

	return pthread_mutex_unlock(m);
#else
	return ELP_SYSTEM_OK;
#endif
}

void elp_stack_checker(ATTRIBUTE_UNUSED int enable)
{
	;;
}
