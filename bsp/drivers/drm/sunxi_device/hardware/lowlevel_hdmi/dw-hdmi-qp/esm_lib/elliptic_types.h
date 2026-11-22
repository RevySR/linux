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

#ifndef _ELLIPTIC_TYPES_H_
#define _ELLIPTIC_TYPES_H_

#include <linux/slab.h>
#include <linux/vmalloc.h>
#include <linux/delay.h>

#include "elliptic_platform_specific_system.h"
#include "elliptic_system_types.h"

#ifdef ELP_CLANG_COMPILE
#include <stdio.h>
#endif

#define ELP_SYSTEM_INIT(__x__) elp_system_init((__x__))
#define ELP_SYSTEM_END elp_system_end()
#define ELP_GETPID elp_getpid()
#define ELP_GETPPID elp_getppid()

#ifdef RELEASE
#define ELP_ASSERT(__x__)
#else
#ifdef ELP_CLANG_COMPILE
#define ELP_ASSERT(__x__) \
	do { \
		if (!__x__)           \
			exit(1); \
	} while (0);
#else
#define ELP_ASSERT(__x__) elp_assert((__x__), (void *)__func__, (void *)__FILE__, __LINE__)
#endif /* ELP_CLANG_COMPILE */
#endif /* RELEASE */

#if 1
#define ELP_MEMCMP(__x__, __y__, __z__) memcmp((__x__), (__y__), (__z__))
#define ELP_MEMSET(__x__, __y__, __z__) memset((__x__), (__y__), (__z__))
#define ELP_MEMCPY(__x__, __y__, __z__) memcpy((__x__), (__y__), (__z__))
#define ELP_MEMMOVE(__x__, __y__, __z__) memmove((__x__), (__y__), (__z__))
#define ELP_STRCPY(__x__, __y__) strcpy((__x__), (__y__))
#define ELP_STRNCPY(__x__, __y__, __z__) strncpy((__x__), (__y__), (__z__))
#define ELP_STRLEN(__x__) strlen((__x__))
#define ELP_STRCMP(__x__, __y__) strcmp((__x__), (__y__))
#else
#define ELP_MEMCMP(__x__, __y__, __z__) memcmp(__x__)
#define ELP_MEMCMP_INV(__x__, __y__, __z__) (__x__)
#define ELP_MEMSET(__x__, __y__, __z__) memset(__x__, __y__, __z__)
#define ELP_MEMCPY(__x__, __y__, __z__) memcpy(__x__, __y__, __z__)
#define ELP_MEMMOVE(__x__, __y__, __z__) (__x__)
#define ELP_STRCPY(__x__, __y__) (__x__)
#define ELP_STRNCPY(__x__, __y__, __z__) (__x__)
#define ELP_STRLEN(__x__) (__x__)
#define ELP_STRCMP(__x__, __y__) (__x__)
#endif

#ifndef ELP_NO_REG
#define ELP_COPY_TO_USER(__x__, __y__, __z__) elp_copy_to_user((__x__), (__y__), (__z__))
#define ELP_COPY_FROM_USER(__x__, __y__, __z__) elp_copy_from_user((__x__), (__y__), (__z__))
#define ELP_SWAP32(__x__) ((((__x__) & 0xff) << 24) | (((__x__) & 0xff00) << 8) | \
						   (((__x__) & 0xff0000) >> 8) | (((__x__) >> 24) & 0xff))
#endif /* ELP_NO_REG */

#if 1
#define ELP_MALLOC(__x__) elp_malloc((__x__), __builtin_return_address(0))
#define ELP_CALLOC(__x__, __y__) elp_calloc((__x__), (__y__), __builtin_return_address(0))
#define ELP_CALLOC_OUT_OF_ORDER(__x__, __y__) elp_calloc_out_of_order((__x__), (__y__), __builtin_return_address(0))
#define ELP_REALLOC(__x__, __y__) elp_realloc((__x__), (__y__), __builtin_return_address(0))
#define ELP_FREE(__x__) elp_free((__x__))
#else
#define ELP_MALLOC(__x__) (0)
#define ELP_CALLOC(__x__, __y__) (0)
#define ELP_CALLOC_OUT_OF_ORDER(__x__, __y__) (0)
#define ELP_REALLOC(__x__, __y__) (0)
#define ELP_FREE(__x__) (0)
#endif

#define ELP_NTOHL(__x__) elp_ntohl((__x__))
#define ELP_NTOHS(__x__) elp_ntohs((__x__))
#define ELP_HTONL(__x__) elp_htonl((__x__))
#define ELP_HTONS(__x__) elp_htons((__x__))

#define ELP_MUTEX_T elp_pthread_mutex *

#if !(defined(ELLIPTIC_DISABLE_SYSTEM_MUTEX))
#define ELP_MUTEX_INIT(__x__, __y__) elp_pthread_mutex_init((elp_pthread_mutex **)(__x__), (__y__))
#define ELP_MUTEX_DESTROY(__x__) elp_pthread_mutex_destroy((__x__))
#define ELP_MUTEX_LOCK(__x__) elp_pthread_mutex_lock((__x__))
#define ELP_MUTEX_UNLOCK(__x__) elp_pthread_mutex_unlock((__x__))
#else
#define ELP_MUTEX_INIT(__x__, __y__)
#define ELP_MUTEX_DESTROY(__x__)
#define ELP_MUTEX_LOCK(__x__)
#define ELP_MUTEX_UNLOCK(__x__)
#endif /* ELLIPTIC_DISABLE_SYSTEM_MUTEX */

#define ELP_THREAD_START(__x__, __y__, __z__, __m__) elp_thread_start((__x__), (__y__), (__z__), (__m__))
#define ELP_THREAD_STOP(__x__) elp_thread_stop((__x__))

#define ELP_SEMAPHORE_T elp_semaphore *
#define ELP_MODE_T elp_mode_t

/* POSIX  lpthread compliant sem functions */
#if !(defined(ELLIPTIC_DISABLE_SYSTEM_SEMAPHORE))
#define ELP_SEMAPHORE_INIT(__x__, __y__, __z__) elp_sem_init((__x__), (__y__), (__z__))
#define ELP_SEMAPHORE_OPEN(__x__, __y__, __z__) elp_sem_open((const char *)(__x__), (__y__), (__z__))
#define ELP_SEMAPHORE_CLOSE(__z__) elp_sem_close((__z__))
#define ELP_SEMAPHORE_UNLINK(__z__) elp_sem_unlink((__z__))
#define ELP_SEMAPHORE_DESTROY(__z__) elp_sem_destroy((__z__))
#define ELP_SEMAPHORE_POST(__z__) elp_sem_post((__z__))
#define ELP_SEMAPHORE_WAIT(__z__) elp_sem_wait((__z__))
#define ELP_SEMAPHORE_TRYWAIT(__z__) elp_sem_trywait((__z__))
#define ELP_SEMAPHORE_TIMEDWAIT(__x__, __z__) elp_sem_timedwait((__x__), (__z__))
#define ELP_SEMAPHORE_GETVALUE(__x__, __z__) elp_sem_getvalue((__x__), (__z__))
#else
#define ELP_SEMAPHORE_INIT(__x__, __y__, __z__) (0)
#define ELP_SEMAPHORE_OPEN(__x__, __y__, __z__) ((uintptr_t)-1)
#define ELP_SEMAPHORE_CLOSE(__z__) (0)
#define ELP_SEMAPHORE_UNLINK(__z__) (0)
#define ELP_SEMAPHORE_DESTROY(__z__) (0)
#define ELP_SEMAPHORE_POST(__z__)
#define ELP_SEMAPHORE_WAIT(__z__)
#define ELP_SEMAPHORE_TRYWAIT(__z__)
#define ELP_SEMAPHORE_TIMEDWAIT(__x__, __z__) (0)
#define ELP_SEMAPHORE_GETVALUE(__x__, __z__) (0)
#endif /* ELLIPTIC_DISABLE_SYSTEM_SEMAPHORE */

#ifndef ELP_NO_REG
#define ELP_REQUEST_IRQ(__x__, __y__, __z__, __m__, __n__) elp_request_irq((__x__), (__y__), (__z__), (__m__), (__n__))
#define ELP_FREE_IRQ(__x__, __y__) elp_free_irq((__x__), __y__)
#endif /* ELP_NO_REG */

#define ELP_TIME_INST_T elp_time_instance *
#define ELP_TIME_TYPE_T elp_time_type

#define ELP_TIME_PICOSECONDS 0
#define ELP_TIME_NANOSECONDS 1
#define ELP_TIME_MICROSECONDS 2
#define ELP_TIME_MILLISECONDS 3
#define ELP_TIME_SECONDS 4

#if !(defined(ELLIPTIC_DISABLE_SYSTEM_TIME))
#define ELP_INIT_TIME(__x__, __y__) elp_init_time((elp_time_instance **)__x__, __y__)
#define ELP_SET_TIMER_VALUE(__x__, __y__) elp_set_timer_value(__x__, __y__)
#define ELP_SET_TIMER_FREQ_VALUE(__x__, __y__) elp_set_timer_freq_value(__x__, __y__)
#define ELP_GET_TIMER_FREQ_VALUE(__x__, __y__) elp_get_timer_freq_value(__x__, __y__)
#ifdef ELLIPTIC_HAS_1SHOT_TIMER
#define ELP_SET_ONESHOT_TIMER(__x__, __y__) elp_set_oneshot_timer(__x__, __y__)
#endif
#define ELP_GET_TIME(__x__, __y__) elp_get_time(__x__, __y__)
#define ELP_DIFF_TIME(__x__, __y__, __z__) elp_diff_time(__x__, __y__, __z__)
#define ELP_READ_TIME(__x__, __y__, __z__) elp_read_time(__x__, __y__, __z__)
#define ELP_END_TIME(__x__) elp_end_time(__x__)
#define ELP_ENABLE_TIME(__x__) elp_enable_time(__x__)
#define ELP_DISABLE_TIME(__x__) elp_disable_time(__x__)
#define ELP_UPDATE_CTRL_TIME(__x__, __y__, __z__) elp_update_ctrl_time(__x__, __y__, __z__)
#else
#define ELP_INIT_TIME(__x__, __y__)
#define ELP_SET_TIMER_VALUE(__x__, __y__)
#define ELP_SET_TIMER_FREQ_VALUE(__x__, __y__)
#define ELP_GET_TIMER_FREQ_VALUE(__x__, __y__)
#define ELP_SET_ONESHOT_TIMER(__x__, __y__)
#define ELP_GET_TIME(__x__, __y__)
#define ELP_DIFF_TIME(__x__, __y__, __z__)
#define ELP_READ_TIME(__x__, __y__, __z__)
#define ELP_END_TIME(__x__)
#define ELP_ENABLE_TIME(__x__)
#define ELP_DISABLE_TIME(__x__)
#define ELP_UPDATE_CTRL_TIME(__x__, __y__, __z__)
#endif /* ELLIPTIC_DISABLE_SYSTEM_TIME */

/* Timer */
#define ELLIPTIC_TIME_SEC 0
#define ELLIPTIC_TIME_MSEC 1
#define ELLIPTIC_TIME_USEC 2

/* Time value helpers. */
#define CAL_TIME_10_US (10)
#define CAL_TIME_1_MS (100 * CAL_TIME_10_US)
#define CAL_TIME_1_S (1000 * CAL_TIME_1_MS)

#ifndef ELP_NO_REG
#define ELP_REG_READ(__x__, __y__, __z__) elp_reg_read(__x__, __y__, __z__)
#define ELP_REG_WRITE(__x__, __y__, __z__) elp_reg_write(__x__, __y__, __z__)
#define ELP_REG_READ32(__x__) elp_reg_read32((void *)(__x__))
#define ELP_REG_WRITE32(__x__, __y__) elp_reg_write32((void *)(__x__), __y__)
#endif /* ELP_NO_REG */

#define ELP_MSLEEP(__x__) msleep(__x__)

#ifndef ELP_NO_REG
#define ELP_DMA_MAP(__x__, __y__, __z__) elp_dma_map((__x__), (__y__), (__z__))
#define ELP_DMA_UNMAP(__x__, __y__) elp_dma_unmap((__x__), (__y__))
#define ELP_DMA_ALLOC(__x__, __y__, __z__) elp_dma_alloc((__x__), (__y__), (__z__))
#define ELP_DMA_FREE(__x__, __y__, __z__) elp_dma_free((__x__), (__y__), (__z__))
#endif /* ELP_NO_REG */

#define ELP_SYSTEM_EXCEPTION(__x__, __y__) elp_system_exception((__x__), (__y__))
#define ELP_BTOHS(__x__) elp_btohs((__x__))
#define ELP_HTOBS(__x__, __y__) elp_htobs((__x__), (__y__))

/* Sockets */
#if (defined(WIN32) || defined(_WIN32_WCE))
#define ELP_CLOSE_SOCKET(x) elp_close_socket(x)
#else
#define ELP_CLOSE_SOCKET(x) close(x)
#endif /* WIN32, _WIN32_WCE */

#define ELP_CTRL_CLEAR(__ctrl_word__, __base_mask__, __bit_pos__) \
	((__ctrl_word__) = ((__ctrl_word__) & (~((__base_mask__) << (__bit_pos__)))))
#define ELP_CTRL_CLEAR_AND_WRITE(__ctrl_word__, __base_mask__, __bit_pos__, __val__) \
	((__ctrl_word__) = (((__ctrl_word__) & (~((__base_mask__) << (__bit_pos__))))) | \
					   ((((__base_mask__) & (__val__)) << (__bit_pos__))))
#define ELP_CTRL_READ(__ctrl_word__, __base_mask__, __bit_pos__) \
	((((__ctrl_word__) >> (__bit_pos__)) & (__base_mask__)))
#define ELP_CTRL_SET_MASK(__bit_pos__) \
	(~(0xffffffff << (__bit_pos__)))
#define ELP_CTRL_GET(__ctrl__, __field__) \
	ELP_CTRL_READ((__ctrl__), (__field__##_MASK), (__field__##_BITPOS))
#define ELP_CTRL_PUT(__ctrl__, __val__, __field__) \
	ELP_CTRL_CLEAR_AND_WRITE((__ctrl__), (__field__##_MASK), (__field__##_BITPOS), (__val__))

#define ATTRIBUTE_UNUSED __attribute__((unused))
#define ATTRIBUTE_USED __attribute__((used))
#define ATTRIBUTE_ALIGNED(a) __attribute__((aligned(a)))
#define ATTRIBUTE_DEPRECATED __attribute__((deprecated))
#define ATTRIBUTE_PACKED __attribute__((packed))
#define ELP_OFFSET_OF(st, mem) (__builtin_offsetof(st, mem))
#endif
