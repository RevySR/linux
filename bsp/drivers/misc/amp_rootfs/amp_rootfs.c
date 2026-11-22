// SPDX-License-Identifier: GPL-2.0-only
/*
 * Copyright (C) 2006, NXP Semiconductors, All Rights Reserved
 * Author: Jean-Paul Saman <jean-paul.saman@nxp.com>
 *
 * Copyright(c) 2023 - 2025 Allwinner Technology Co.,Ltd. All rights reserved.
 * Copyright (c) 2025 zhangyuanjing@allwinnertech.com
 */

#include <linux/init.h>
#include <linux/printk.h>
#include <linux/kernel.h>
#include <linux/list.h>
#include <linux/slab.h>
#include <linux/kdev_t.h>
#include <linux/dirent.h>
#include <linux/fs.h>
#include <linux/mm.h>
#include <linux/pagemap.h>
#include <linux/completion.h>
#include <linux/aw_rpmsg.h>
#include <linux/memblock.h>
#include <linux/initrd.h>
#include <linux/kexec.h>

#include <linux/aw_amp_rootfs.h>

/* AMP CPIO format magic numbers */
#define AMP_CPIO_NEWC_MAGIC "072101"
#define AMP_CPIO_OLDASCII_MAGIC "072107"
#define AMP_CPIO_TRAILER "IIYOKOIYO!"

unsigned long initrd_start, initrd_end;
int initrd_below_start_ok;

phys_addr_t phys_initrd_start;
unsigned long phys_initrd_size;

static const char *buf_start;
static const char *buf_end;

struct ramdisk_file_header {
	u32 ino;
	u32 mode;
	u32 uid;
	u32 gid;
	u32 nlink;
	u32 mtime;
	u32 body_len;
	u32 major;
	u32 minor;
	u32 rdev;
	u32 name_len;
	const char *name;
	const void *data;
};

struct amp_rootfs_file {
	struct ramdisk_file_header h;
};

#define N_ALIGN(len) ((((len) + 1) & ~3) + 2)

static const char *sunxi_amp_rootfs_parse_header(const char *s,
						 struct ramdisk_file_header *h)
{
	unsigned long parsed[13];
	char buf[9];
	int i;

	if (memcmp(s, AMP_CPIO_NEWC_MAGIC, 6)) {
		pr_err("no cpio magic");
		return NULL;
	}

	buf[8] = '\0';
	for (i = 0, s += 6; i < 13; i++, s += 8) {
		memcpy(buf, s, 8);
		parsed[i] = simple_strtoul(buf, NULL, 16);
	}
	h->ino = parsed[0];
	h->mode = parsed[1];
	h->uid = parsed[2];
	h->gid = parsed[3];
	h->nlink = parsed[4];
	h->mtime = parsed[5]; /* breaks in y2106 */
	h->body_len = parsed[6];
	h->major = parsed[7];
	h->minor = parsed[8];
	h->rdev = new_encode_dev(MKDEV(parsed[9], parsed[10]));
	h->name_len = parsed[11];
	h->name = s;
	s += N_ALIGN(h->name_len);
	h->data = (void *)s;

	return (const char *)ALIGN((unsigned long)h->data + h->body_len, 4);
}

static int sunxi_amp_rootfs_readpage(struct file *file, struct folio *folio)
{
	struct amp_rootfs_file *f = file->private_data;
	unsigned long index = folio->index;
	unsigned long copy, offset;
	unsigned long size = f->h.body_len;
	void *p;

	offset = index << PAGE_SHIFT;
	if (unlikely((size >> PAGE_SHIFT) == index))
		copy = size - offset;
	else
		copy = PAGE_SIZE;

	p = kmap_atomic(&folio->page);
	memcpy(p, f->h.data + offset, copy);
	kunmap_atomic(p);

	SetPageUptodate(&folio->page);
	unlock_page(&folio->page);

	return 0;
}

static inline int
sunxi_amp_rootfs_put_file_to_page_cache(struct amp_rootfs_file *f)
{
	unsigned long index = 0;
	unsigned copied = 0;
	unsigned amt;
	unsigned size = f->h.body_len;
	struct page *page;
	struct file *file;

	file = filp_open(f->h.name, O_RDONLY, 0);
	if (IS_ERR(file)) {
		/* File does not exist, skip.. */
		return PTR_ERR(file);
	}

	/* Save amp_rootfs_file pointer to file->private_data */
	file->private_data = f;

	do {
		amt = size - copied;
		if (size > PAGE_SIZE)
			amt = PAGE_SIZE;
		page = read_cache_page(file->f_mapping, index,
				       sunxi_amp_rootfs_readpage, file);
		if (IS_ERR(page)) {
			filp_close(file, NULL);
			return PTR_ERR(page);
		}
		put_page(page);
		copied += amt;
		index++;
	} while (copied < size);

	filp_close(file, NULL);

	return size;
}

void sunxi_amp_rootfs_parse_content(void)
{
	const char *p;
	struct amp_rootfs_file f;

	if (!initrd_below_start_ok) {
		pr_warn("not found amp rootfs data\n");
		return;
	}

	buf_start = (const char *)initrd_start;
	buf_end = (const char *)initrd_end;

	p = buf_start;

	if (!memcmp(p, AMP_CPIO_OLDASCII_MAGIC, 6)) {
		pr_err("incorrect cpio method used: use -H newc option");
		return;
	}

	if (memcmp(p, AMP_CPIO_NEWC_MAGIC, 6)) {
		pr_err("no cpio magic");
		return;
	}

	while (p < buf_end) {
		p = sunxi_amp_rootfs_parse_header(p, &f.h);
		if (!p)
			break;

		if (!strcmp(f.h.name, AMP_CPIO_TRAILER))
			break;

		if (!S_ISREG(f.h.mode))
			continue;

		pr_debug("file: %s %u add to page cache\n", f.h.name,
			 f.h.body_len);

		sunxi_amp_rootfs_put_file_to_page_cache(&f);
	}

	free_reserved_area((void *)buf_start, (void *)buf_end, -1,
			   "amp_rootfs");
}

void __init reserve_amp_rootfs_mem(void)
{
	phys_addr_t start;
	unsigned long size;

	/* Ignore the virtul address computed during device tree parsing */
	initrd_start = initrd_end = 0;

	pr_debug("phys_initrd_size = %ld\n", phys_initrd_size);

	if (!phys_initrd_size)
		return;
	/*
	 * Round the memory region to page boundaries as per free_initrd_mem()
	 * This allows us to detect whether the pages overlapping the initrd
	 * are in use, but more importantly, reserves the entire set of pages
	 * as we don't want these pages allocated for other purposes.
	 */
	start = round_down(phys_initrd_start, PAGE_SIZE);
	size = phys_initrd_size + (phys_initrd_start - start);
	size = round_up(size, PAGE_SIZE);

	if (!memblock_is_region_memory(start, size)) {
		pr_err("INITRD: 0x%08llx+0x%08lx is not a memory region",
		       (u64)start, size);
		goto disable;
	}

	if (memblock_is_region_reserved(start, size)) {
		pr_err("INITRD: 0x%08llx+0x%08lx overlaps in-use memory region\n",
		       (u64)start, size);
		goto disable;
	}

	memblock_reserve(start, size);
	/* Now convert initrd to virtual addresses */
	initrd_start = (unsigned long)__va(phys_initrd_start);
	initrd_end = initrd_start + phys_initrd_size;
	initrd_below_start_ok = 1;

	pr_debug(
		"initrd_start = %ld, initrd_end = %ld, initrd_below_start_ok %d\n",
		initrd_start, initrd_end, initrd_below_start_ok);

	return;
disable:
	pr_cont(" - disabling initrd\n");
	initrd_start = 0;
	initrd_end = 0;
}
