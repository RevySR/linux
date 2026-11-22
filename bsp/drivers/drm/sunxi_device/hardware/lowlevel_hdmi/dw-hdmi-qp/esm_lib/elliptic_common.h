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
#ifndef _ELLIPTIC_COMMON_H_
#define _ELLIPTIC_COMMON_H_

#include "elliptic_system_types.h"
#include "elliptic_platform_specific_system.h"
#include "elliptic_platform_specific_system_type.h"

#ifndef CAL_SYSTEM_TYPE
#error "including types with no valid platform"
#endif

/**
 * \defgroup CALErrors Error Codes
 * \brief System generic error codes
 * \ingroup SysDef
 *
 * \details The Error Codes defines the generic SYSTEM ERROR codes.\n
 * When expanding the system abstraction layer functions, the host library will check for these codes
 * for a success or failure return condition.\n
 * As per industry standard:
 * - #ELP_SYSTEM_OK indicates success
 * - #ELP_SYSTEM_FAILED indicates failure
 *
 * In the case of a failure, please consult the API for the appropriate function call
 * to get the error and status information.
 */
#define ELP_SYSTEM_OK      0 /**< Success code returned. */
#define ELP_SYSTEM_FAILED -1 /**< Error code returned, check your API for obtaining error and status information. */

/**
 * \details
 *
 * The elp_system_init furnction is used to initialize system specific parameters and subsystems.
 * For example:  If the system uses specific heap allocations for malloc, the memory is initialized
 * in this function.
 *
 *
 * \param [in] system_param System specific context.
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK   Success.
 *     #ELP_SYSTEM_FAILED   Failed.
 * </pre>
 */
int32_t elp_system_init(void *system_param);

/**
 * \details
 *
 * The elp_system_end function is used to perform a system cleanup when the system exits or terminates.
 * For example: If the system uses specific heap allocations for malloc, the memory is freed in
 * this function.
 *
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK       Success.
 *     #ELP_SYSTEM_FAILED   Failed.
 * </pre>
 */
int32_t elp_system_end(void);

/**
 * \details
 *
 * The elp_getpid function returns a specific process id for identification.
 *
 * \return
 *    Process ID.
 *
 */
uint32_t elp_getpid(void);

/**
 * \details
 *
 * The elp_getppid function returns a specific parent process id for identification.
 *
 * \return
 *    Parent Process ID.
 *
 */
uint32_t elp_getppid(void);

/**
 * \details
 *
 * The elp_assert function Implements an ASSERT functionality, which could be simply a printf and exit.
 *
 * \param [in] x Condition
 * \param [in] func_name Function  Name string
 * \param [in] file_name File Name string
 * \param [in] line_number Line Number
 *
 *
 */
void elp_assert(uint8_t x, uint8_t const *func_name, uint8_t const *file_name, uint32_t line_number);

/**
 * \details
 *
 * The elp_memcmp function performs memory comparison operation.
 *
 * \param [in] s1 From buffer
 * \param [in] s2 To buffer
 * \param [in] n Size in bytes
 *
 * \return
 *    - should comply with the POSIX prototype
 *
 */
int32_t elp_memcmp (const void *s1, const void *s2, uint32_t n);

/**
 * \details
 *
 * The elp_inv_memcmp function performs a time invariant memory comparison operation.
 *
 * \param [in] s1 From buffer
 * \param [in] s2 To buffer
 * \param [in] n Size in bytes
 *
 * \return
 *    - should comply with the POSIX prototype
 */
int32_t elp_inv_memcmp(const void *s1, const void *s2, uint32_t n);

/**
 * \details
 *
 *  The elp_memset function fills memory with a constant byte n.
 *
 * \param [in] s Buffer
 * \param [in] c Constant
 * \param [in] n Size in bytes
 *
 * \return
 *    - should comply with the Linux prototype
 *
 */
void *elp_memset(void *s, int32_t c, uint32_t n);

/**
 * \details
 *
 *  The elp_memcpy function performs a memory copy operation.
 *
 * \param [in] dest From buffer
 * \param [in] src To buffer
 * \param [in] n Size in bytes
 *
 * \return
 *    - should comply with the Linux prototype
 *
 */
void *elp_memcpy(void *dest, const void *src, uint32_t n);

/**
 * \details
 *
 *  The elp_memmove function performs a memory move operation.
 *
 * \param [in] dest From buffer
 * \param [in] src To buffer
 * \param [in] n Size in bytes
 *
 * \return
 *    - should comply with the Linux prototype
 *
 */
void *elp_memmove(void *dest, const void *src, uint32_t n);

/**
 * \details
 *
 *  The elp_strcpy function performs a memory string copy operation.
 *
 * \param [in] dest From buffer
 * \param [in] src To buffer
 *
 * \return
 *    - should comply with the Linux prototype
 *
 */
uint8_t *elp_strcpy(void *dest, const void *src);

/**
 * \details
 *
 *  The elp_strncpy function performs n bytes string copy operation of n bytes.
 *
 * \param [in] dest From buffer
 * \param [in] src To buffer
 * \param [in] n No more that n bytes
 *
 * \return
 *    - should comply with the Linux prototype
 *
 */
uint8_t *elp_strncpy(void *dest, const void *src, uint32_t n);

/**
 * \details
 *
 *  The elp_strlen function calculates the length of the provided string.
 *
 * \param [in] str buffer
 *
 *
 * \return
 *    - should comply with the Linux prototype
 *
 */
uint32_t elp_strlen(const void *str);

/**
 * \details
 *
 *  The elp_strncat function performs a string concatenation operation.
 *
 * \param [in] dest From buffer
 * \param [in] src To buffer
 * \param [in] n Size in bytes
 *
 * \return
 *    - should comply with the Linux prototype
 *
 */
uint8_t *elp_strncat(void *dest, void *src, uint32_t n);

/**
 * \details
 *
 *  The elp_strcmp function performs a string compare operation.
 *
 * \param [in] str1 String buffer
 * \param [in] str2 String buffer
 *
 * \return
 *    - should comply with the Linux prototype
 *
 */
int32_t elp_strcmp(const void *str1, const void *str2);

/**
 * \details
 *
 *  The elp_copy_to_user function copies a block of data to user space.
 *
 * \param [in] to Destination buffer
 * \param [in] from Source buffer
 * \param [in] n Size in bytes
 *
 * \return
 *    - Returns number of bytes that could not be copied. On success, this will be zero.
 *
 */
uint32_t elp_copy_to_user(void *to, const void *from, uint32_t n);

/**
 * \details
 *
 *  The elp_copy_from_user function copies a block of data from user space.
 *
 * \param [in] to Destination buffer
 * \param [in] from Source buffer
 * \param [in] n Size in bytes
 *
 * \return
 *    - Returns number of bytes that could not be copied. On success, this will be zero.
 *
 */
uint32_t elp_copy_from_user(void *to, const void *from, uint32_t n);

/**
 * \details
 *
 *  The elp_malloc function allocates dynamic memory.
 *
 * \param [in] size Bytes
 *
 * \return
 *    - Pointer to the allocated memory. On error return NULL.
 *
 */
void *elp_malloc(uint32_t size, uint32_t *stack_ptr);

/**
 * \details
 *
 *  Allocates memory for an array of 'nmemb' elements of 'size' bytes each.
 *
 * \param [in] nmemb Number of elements
 * \param [in] size Element size in bytes
 *
 * \return
 *    - Pointer to the allocated memory. On error return NULL.
 *
 */
void *elp_calloc(uint32_t nmemb, uint32_t size, uint32_t *stack_ptr);

/**
 * \details
 *
 *  Allocates memory for an array of 'nmemb' elements of 'size' bytes each.
 *  The allocates memory is positioned at the opposite end the heap.
 *  ATTENTION: Should only be used for averting fragmentation.
 *
 * \param [in] nmemb Number of elements
 * \param [in] size Element size in bytes
 *
 * \return
 *    - Pointer to the allocated memory. On error return NULL.
 *
 */
void *elp_calloc_out_of_order(uint32_t nmemb, uint32_t size, uint32_t *stack_ptr);

/**
 * \details
 *
 *  Changes the size of the memory block pointed to by 'ptr' to 'size' bytes.
 *
 * \param [in] ptr Memory
 * \param [in] size New size in bytes
 *
 * \return
 *    - Pointer to the allocated memory. On error return NULL.
 *
 */

void *elp_realloc(void *ptr, uint32_t size, uint32_t *stack_ptr);

/**
 * \details
 *
 *  The elp_free function frees dynamic memory.
 *
 * \param [in] ptr Memory
 *
 */
void elp_free(void *ptr);

/**
 * \details
 *
 * The elp_system_prng function provides a random 32-bit number.
 *
 * \param [in] out [TBD]
 * \param [out] outlen [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK       Success.
 *     #ELP_SYSTEM_FAILED   Failed.
 * </pre>
 */
uint32_t elp_system_prng(void *out, uint32_t outlen);

/**
 * \details
 *
 * The elp_htonl function converts the unsigned integer 'hostlong' from host byte order to network
 * byte order
 *
 * \param [in] hostlong Value to convert
 *
 * \return
 *    - Converted value
 *
 */
uint32_t elp_htonl(uint32_t hostlong);

/**
 * \details
 *
 * The elp_htons function converts the unsigned short integer 'hostshort' from host byte order to
 * network byte order.
 *
 * \param [in] hostshort Value to convert
 *
 * \return
 *    - Converted value
 *
 */
uint16_t elp_htons(uint16_t hostshort);

/**
 * \details
 *
 * The elp_ntohl function converts the unsigned integer 'netlong' from network byte order to host byte order
 *
 * \param [in] netlong Value to convert
 *
 * \return
 *    - Converted value
 *
 */
uint32_t elp_ntohl(uint32_t netlong);

/**
 * \details
 *
 * The elp_ntohs function converts the unsigned short integer 'netshort' from network byte order
 * to host byte order
 *
 * \param [in] netshort Value to convert
 *
 * \return
 *    - Converted value
 *
 */
uint16_t elp_ntohs(uint16_t netshort);

/**
 * \details
 *
 * The elp_endianness function determines the endianness of the system.
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK       Success.
 *     #ELP_SYSTEM_FAILED   Failed.
 * </pre>
 */
ELP_SYSTEM_INFO elp_endianness(void);

/**
 * \details
 *
 *  The elp_pthread_mutex_init function allocates and initializes a mutex.
 *
 * \param [out] mutex Pointer to save the #elp_pthread_mutex context value
 * \param [in] flags System specific flags
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK       Success.
 *     #ELP_SYSTEM_FAILED   Failed.
 * </pre>
 */
int32_t elp_pthread_mutex_init(elp_pthread_mutex **mutex, uint32_t flags);

/**
 * \details
 *
 *  The elp_pthread_mutex_destroy funciton releases and destroys a mutex.
 *
 * \param [in] mutex Poiter to the #elp_pthread_mutex context value
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK       Success.
 *     #ELP_SYSTEM_FAILED   Failed.
 * </pre>
 */
int32_t elp_pthread_mutex_destroy(elp_pthread_mutex *mutex);

/**
 * \details
 *
 * The elp_pthread_mutex_lock locks the mutex object.
 * The mutex object referenced by mutex shall be locked by calling pthread_mutex_lock().
 * If the mutex is already locked, the calling thread shall block until the mutex becomes available.
 * This operation shall return with the mutex object referenced by mutex in the locked state
 * with the calling thread as its owner.
 *
 * \param [in] mutex Poiter to the #elp_pthread_mutex context value
 *
 * \return
 *    - If successful, shall return zero; otherwise, an error number shall be returned to indicate the error
 *
 */
int32_t elp_pthread_mutex_lock(elp_pthread_mutex *mutex);

/**
 * \details
 *
 * The elp_pthread_mutex_unlock function unlocks the mutext object.
 * The mutex object shall release the mutex object referenced by mutex.
 *
 * \param [in] mutex Poiter to the #elp_pthread_mutex context value
 *
 * \return
 *    - If successful, shall return zero; otherwise, an error number shall be returned to indicate the error
 *
 */
int32_t elp_pthread_mutex_unlock(elp_pthread_mutex *mutex);

/**
 * \details
 *
 *  This function requests the system to start a provided function as a thread.
 *
 * \param [in] thread_fn Function
 * \param [in] context Context structure that will be passed as a parameter to the function
 * \param [in] id Optional system specific id string
 * \param [in] flags Optional system specific flags
 *
 * \return
 *    - If successful, shall return thread handle; otherwise, a NULL  shall be returned to
 *      indicate the error
 *
 */
void *elp_thread_start(int thread_fn(void *), void *context, void *id, int32_t flags);

/**
 * \details
 *
 *  This function will stop and kill the thread.
 *
 * \param [in] thr Created Thread handle
 *
 *
 */
void elp_thread_stop(void *thr);


#ifndef ELLIPTIC_DISABLE_SYSTEM_SEMAPHORE

/**
 * \details
 *
 *  sem_init() initializes the unnamed semaphore at the address pointed
 *  to by sem.  The value argument specifies the initial value for the
 *  semaphore.
 *
 *  The pshared argument indicates whether this semaphore is to be shared
 *  between the threads of a process, or between processes.

 *  If pshared has the value 0, then the semaphore is shared between the
 *  threads of a process, and should be located at some address that is
 *  visible to all threads (e.g., a global variable, or a variable
 *  allocated dynamically on the heap).
 *
 *  If pshared is nonzero, then the semaphore is shared between
 *  processes, and should be located in a region of shared memory .
 *  Any process that can access the shared memory region can
 *  operate on the semaphore using sem_post(3), sem_wait(3), and so on.
 *
 *  Initializing a semaphore that has already been initialized results in
 *  undefined behavior.
 * \param [in] sem     semaphore pointer
 * \param [in] pshared cross process sharing flag
 * \param [in] value   initial count of the semaphore
 */
int32_t elp_sem_init(elp_semaphore **sem, int pshared, uint32_t value);

/**
 * \details
 * sem_open() creates a new POSIX semaphore or opens an existing
 * semaphore.  The semaphore is identified by name.
 * The oflag argument specifies flags that control the operation of the
 * call. If O_CREAT is specified in oflag, then the semaphore is
 * created if it does not already exist.  The owner (user ID) of the
 * semaphore is set to the effective user ID of the calling process.
 * The group ownership (group ID) is set to the effective group ID of
 * the calling process.  If both O_CREAT and O_EXCL are specified in
 * oflag, then an error is returned if a semaphore with the given name
 * already exists.

 * If O_CREAT is specified in oflag, then two additional arguments must
 * be supplied.  The mode argument specifies the permissions to be
 * placed on the new semaphore, as for open(2). The value argument
 * specifies the initial value for the new semaphore.
 * If O_CREAT is specified, and a  semaphore with the given name
 * already exists, then mode and value are ignored.
 *
 * \param [in] name   pointer to name string
 * \param [in] mode   mode flags integer
 * \param [in] value  initial count of the semaphore

 */
elp_semaphore *elp_sem_open(const char *name, elp_mode_t mode, uint32_t value);

/**
 * \details
 * sem_close() closes the named semaphore referred to by sem, allowing
 * any resources that the system has allocated to the calling process
 * for this semaphore to be freed.
 *
 * \param [in] sem    semaphore pointer
 */
int32_t elp_sem_close(elp_semaphore *sem);

/**
 * \details
 * sem_unlink() removes the named semaphore referred to by name.  The
 * semaphore name is removed immediately.  The semaphore is destroyed
 * once all other processes that have the semaphore open close it.
 *
 * \param [in] name pointer to name string
 *
 */
int32_t elp_sem_unlink(const char *name);

/**
 * \details
 * sem_destroy() destroys the unnamed semaphore at the address pointed
 * to by sem.
 *
 * Only a semaphore that has been initialized by sem_init(3) should be
 * destroyed using sem_destroy().
 *
 * \param [in] sem    semaphore pointer
 */
int32_t elp_sem_destroy(elp_semaphore *sem);

/**
 * \details
 * sem_post() increments (unlocks) the semaphore pointed to by sem.  If
 * the semaphore's value consequently becomes greater than zero, then
 * another process or thread blocked in a sem_wait(3) call will be woken
 * up and proceed to lock the semaphore.
 *
 * \param [in] sem    semaphore pointer
 *
 */
int32_t elp_sem_post(elp_semaphore *sem);

/**
 * \details
 *sem_wait() decrements (locks) the semaphore pointed to by sem.  If
 *      the semaphore's value is greater than zero, then the decrement
 *      proceeds, and the function returns, immediately.  If the semaphore
 *      currently has the value zero, then the call blocks until either it
 *      becomes possible to perform the decrement (i.e., the semaphore value
 *      rises above zero), or a signal handler interrupts the call.
 *
 * \param [in] sem    semaphore pointer
 *
 */
int32_t elp_sem_wait(elp_semaphore *sem);

/**
 * \details
 * sem_trywait() is the same as sem_wait(), except that if the decrement
 *      cannot be immediately performed, then call returns an error (errno
 *      set to EAGAIN) instead of blocking.
 *
 * \param [in] sem    semaphore pointer
 *
 */
int32_t elp_sem_trywait(elp_semaphore *sem);

/**
 * \details
 * sem_timedwait() is the same as sem_wait(), except that abs_timeout
 * specifies a limit on the amount of time that the call should block if
 * the decrement cannot be immediately performed.  The abs_timeout
 * argument points to a structure that specifies an absolute timeout in
 * seconds and nanoseconds since the Epoch
 * If the timeout has already expired by the time of the call, and the
 * semaphore could not be locked immediately, then sem_timedwait() fails
 * with a timeout error (errno set to ETIMEDOUT).
 *
 * If the operation can be performed immediately, then sem_timedwait()
 * never fails with a timeout error, regardless of the value of
 * abs_timeout.  Furthermore, the validity of abs_timeout is
 *
 * \param [in] sem         semaphore pointer
 * \param [in] abs_timeout posix timer structure ptr
 *
 */
int32_t elp_sem_timedwait(elp_semaphore *sem, const elp_timespec *abs_timeout);
#endif /* ELLIPTIC_DISABLE_SYSTEM_SEMAPHORE */

/**
 * \details
 *
 * The elp_request_irq enables the IRQ.
 *
 * \param [in] irq [TBD]
 * \param [in] handler [TBD]
 * \param [in] flags [TBD]
 * \param [in] dev_name [TBD]
 * \param [in] dev_id [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
int32_t elp_request_irq(uint32_t irq, void (*handler)(int, void *),
		unsigned long flags, const char *dev_name, void *dev_id);

/**
 * \details
 *
 * The elp_free_irq disables the IRQ.
 *
 * \param [in] irq [TBD]
 * \param [in] dev_id [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK        Success.
 *     #ELP_SYSTEM_FAILED    Failed.
 * </pre>
 */
void elp_free_irq(uint32_t irq, void *dev_id);

/**
 * \details
 *
 * The elp_init_time function initialize the time instance.
 *
 * \param [out] inst [TBD]
 * \param [in] param [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK       Success.
 *     #ELP_SYSTEM_FAILED   Failed.
 * </pre>
 */
int32_t elp_init_time(elp_time_instance **inst, void *param);

/**
 * \details
 *
 * The elp_set_timer_value function sets the time value.
 *
 * \param [in] inst [TBD]
 * \param [in] timer_value_ms [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OKi     Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
int32_t elp_set_timer_value(elp_time_instance *inst, uint32_t timer_value_ms);

#ifdef ELLIPTIC_HAS_1SHOT_TIMER
/**
 * \details
 *
 * The elp_set_oneshot_timer function sets the oneshot time value.
 *
 * \param [in] inst [TBD]
 * \param [in] timer_value_ms [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OKi     Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
int32_t elp_set_oneshot_timer(elp_time_instance *inst, uint32_t timer_value_ms);
#endif

/**
 * \details
 *
 * The elp_get_time function retrieves the time value.
 *
 * \param [in] inst [TBD]
 * \param [in] type [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK       Success.
 *     #ELP_SYSTEM_FAILED   Failed.
 * </pre>
 */
int32_t elp_get_time(elp_time_instance *inst, elp_time_type *type);

/**
 * \details
 *
 * The elp_get_timer_freq_value function sets the timer frequency value.
 *
 * \param [in] inst [TBD]
 * \param [out] freq [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OKi     Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
int32_t elp_get_timer_freq_value(elp_time_instance *inst, uint32_t *freq);

/**
 * \details
 *
 * The elp_set_timer_freq_value function returns the timer frequency value.
 *
 * \param [in] inst [TBD]
 * \param [in] freq [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OKi     Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
int32_t elp_set_timer_freq_value(elp_time_instance *inst, uint32_t freq);

/**
 * \details
 *
 * The elp_read_time function converts the time to a readable format.
 *
 * \param [in] inst [TBD]
 * \param [in] type [TBD]
 * \param [in] time_units [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
uint32_t elp_read_time(elp_time_instance *inst, elp_time_type *type, uint32_t time_units);

/**
 * \details
 *
 * The elp_diff_time function determines the change in time.
 *
 * \param [in] inst [TBD]
 * \param [in] type0 [TBD]
 * \param [in] type1 [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
int32_t elp_diff_time(elp_time_instance *inst, elp_time_type *type0, elp_time_type *type1);

/**
 * \details
 *
 * The elp_end_time function destroys the time instance.
 *
 * \param [in] inst [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
int32_t elp_end_time(elp_time_instance *inst);

/**
 * \details
 *
 * The elp_enable_time function enables the time instance.
 *
 * \param [in] inst [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
int32_t elp_enable_time(elp_time_instance *inst);

/**
 * \details
 *
 * The elp_disable_time function disables the time instance.
 *
 * \param [in] inst [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
int32_t elp_disable_time(elp_time_instance *inst);

/**
 * \details
 *
 * The elp_update_ctrl_time function updates the control for the timer.
 *
 * \param [in] inst [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
int32_t elp_update_ctrl_time(elp_time_instance *inst, void (*callback)(void *cb_data), void *cb_data);

/**
 * \details
 * The ELP_NORM_REG_SIZE normalizes the size of the register (wher '__r__' is in bytes).
 */
#define ELP_NORM_REG_SIZE(__r__)  ((__r__) >> 2)
/**
 * \details
 *
 * The elp_reg_read function reads the hardware registers.
 *
 * \param [in] addr [TBD]
 * \param [in] buf [TBD]
 * \param [in] buf_size [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
ELP_STATUS elp_reg_read(uint32_t addr, ELP_REG_TYPE *buf, uint16_t buf_size);

/**
 * \details
 *
 * The elp_reg_write function writes to a hardware register.
 *
 * \param [in] addr [TBD]
 * \param [in] buf [TBD]
 * \param [in] buf_size [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
ELP_STATUS elp_reg_write(uint32_t addr, ELP_REG_TYPE *buf, uint16_t buf_size);

/**
 * \details
 *
 * The elp_reg_write32 function writes to a 32 bit hardware register.
 *
 * \param [in] addr [TBD]
 * \param [in] val [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
ELP_STATUS elp_reg_write32(void *addr, uint32_t val);

/**
 * \details
 *
 * The elp_reg_read32 function reads from a 32 bit hardware register.
 *
 * \param [in] addr [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
int32_t elp_reg_read32(void *addr);

/**
 * \details
 *
 * The elp_msleep function allows the system to sleep for a period of time.
 *
 * \param [in] ms [TBD]
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
void elp_msleep(uint32_t ms);

/**
 * \details
 *
 * The elp_dma_map function maps a single buffer for streaming DMA.
 *
 * \param [out] dma_handle DMA handle.
 * \param [in] dma_memory System buffer to map.
 * \param [in] dma_size Size of the buffer.
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
ELP_STATUS elp_dma_map(uint32_t *dma_handle, void *dma_memory, uint32_t dma_size);

/**
 * \details
 *
 * The elp_dma_unmap function unmapps DMA buffer.
 *
 * \param [in] dma_handle Allocated DMA handle.
 * \param [in] dma_size Size of the mapped buffer.
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK      Success.
 *     #ELP_SYSTEM_FAILED  Failed.
 * </pre>
 */
void elp_dma_unmap(uint32_t dma_handle, uint32_t dma_size);

/**
 * \details
 *
 * The elp_dma_alloc function does both the allocation and the mapping of the buffer.
 * Allocation is handled in this function so that the buffer is placed in a location that works with DMA;
 *
 * \param [out] dma_handle DMA handle.
 * \param [out] dma_memory Virtual address for the buffer
 * \param [in] dma_size Size of the buffer.
 *
 * \return
 * <pre>    #ELP_SYSTEM_OK          Success
 *       #ELP_SYSTEM_FAILED    Failed.
 * </pre>
 */
ELP_STATUS elp_dma_alloc(uint32_t *dma_handle, void **dma_memory, uint32_t dma_size);

/**
 * \details
 *
 * The elp_dma_free funciton unmaps DMA buffer and releases the memory
 *
 * \param [in] dma_handle DMA Handle
 * \param [in] dma_memory Virtuall address.
 * \param [in] dma_size Size of the buffer.
 *
 * \return
 */
void elp_dma_free(uint32_t dma_handle, void *dma_memory, uint32_t dma_size);

 /**
 * \details
 *
 * The elp_stack_checker function toggles CPU stack checking exceptions
 *
 *\param [in] enable toggle On/Off
 * \return
 */
void elp_stack_checker(int enable);

#endif
