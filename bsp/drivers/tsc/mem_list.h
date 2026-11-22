/* SPDX-License-Identifier: GPL-2.0-or-later */

#ifndef _MEM_LIST_H_
#define _MEM_LIST_H_

struct aw_mem_list_head {
	struct aw_mem_list_head *aw_next, *aw_prev;
};

static inline void aw_prefetch(const void *x) {(void)x; }
static inline void aw_prefetchw(const void *x) {(void)x; }

#define AW_LIST_LOCATION1  ((void *)0x00100100)
#define AW_LIST_LOCATION2  ((void *)0x00200200)

#define AW_MEM_LIST_HEAD_INIT(aw_name) { &(aw_name), &(aw_name) }

#define ion_offsetof(TYPE, MEMBER) ((size_t)&((TYPE *)0)->(MEMBER))

#define VE_LIST_HEAD(aw_name) \
	struct aw_mem_list_head aw_name = AW_MEM_LIST_HEAD_INIT(aw_name)

#define AW_MEM_INIT_LIST_HEAD(aw_ptr) do { \
		(aw_ptr)->aw_next = (aw_ptr); (aw_ptr)->aw_prev = (aw_ptr); \
	} while (0)

#define aw_container_of(aw_ptr, type, member) ({ \
	const typeof(((type *)0)->(member))(*__mptr) = (aw_ptr); \
	(type *)((char *)__mptr - ion_offsetof(type, member)); })

#define aw_mem_list_entry(aw_ptr, type, member) aw_container_of(aw_ptr, type, member)

#define aw_mem_list_for_each_safe(aw_pos, aw_n, aw_head) \
	for (aw_pos = (aw_head)->aw_next, aw_n = aw_pos->aw_next; aw_pos != (aw_head); \
		aw_pos = aw_n, aw_n = aw_pos->aw_next)

#define aw_mem_list_for_each_entry(aw_pos, aw_head, member) \
	for (aw_pos = aw_mem_list_entry((aw_head)->aw_next, typeof(*aw_pos), member); \
		aw_prefetch(aw_pos->member.aw_next), &aw_pos->member != (aw_head);    \
	aw_pos = aw_mem_list_entry(aw_pos->member.aw_next, typeof(*aw_pos), member))

#endif
