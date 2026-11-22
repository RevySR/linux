// SPDX-License-Identifier: GPL-2.0

#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt

#include <linux/slab.h>
#include <linux/mm.h>
#include <linux/debugfs.h>
#include <linux/init.h>
#include <linux/list.h>
#include <linux/miscdevice.h>
#include <linux/module.h>
#include <linux/moduleparam.h>
#include <linux/mutex.h>
#include <linux/refcount.h>
#include <linux/stddef.h>
#include <linux/types.h>
#include <linux/uidgid.h>
#include <asm/pgtable.h>

#define DEVICE_NAME "tiger-reg"

struct tiger_reg_dev {
	struct mutex lock;
};

static int tiger_reg_mmap(struct file *file, struct vm_area_struct *vma)
{
	size_t size = vma->vm_end - vma->vm_start;
	phys_addr_t offset = (phys_addr_t)vma->vm_pgoff << PAGE_SHIFT;
	phys_addr_t end = offset + (phys_addr_t)size;

	pr_info("mmap phys: %pa ~ %pa\n", &offset, &end);

	/* Does it even fit in phys_addr_t? */
	if (offset >> PAGE_SHIFT != vma->vm_pgoff)
		return -EINVAL;

	/* It's illegal to wrap around the end of the physical address space. */
	if (end - 1 < offset)
		return -EINVAL;

	vma->vm_page_prot = phys_mem_access_prot(file, vma->vm_pgoff, size,
						 vma->vm_page_prot);

	if (!pfn_is_map_memory(vma->vm_pgoff)) {
		pr_info("pfn_is_map_memory: noncached\n");
	}

	/* Remap-pfn-range will mark the range VM_IO */
	if (remap_pfn_range(vma, vma->vm_start, vma->vm_pgoff, size,
			    vma->vm_page_prot)) {
		return -EAGAIN;
	}

	return 0;
}

static int tiger_reg_open(struct inode *inode, struct file *filp)
{
	struct tiger_reg_dev *tiger_dev;

	tiger_dev = kzalloc(sizeof(*tiger_dev), GFP_KERNEL);
	if (tiger_dev == NULL)
		return -ENOMEM;

	mutex_init(&tiger_dev->lock);
	filp->private_data = tiger_dev;

	return 0;
}

static int tiger_reg_close(struct inode *inode, struct file *filp)
{
	struct tiger_reg_dev *tiger_dev = filp->private_data;

	kfree(tiger_dev);
	filp->private_data = NULL;
	return 0;
}

static const struct file_operations tiger_reg_fops = {
	.owner = THIS_MODULE,
	.open = tiger_reg_open,
	.release = tiger_reg_close,
	.mmap = tiger_reg_mmap,
};

static struct miscdevice tiger_reg_miscdev = {
	.name = "tiger-reg",
	.minor = MISC_DYNAMIC_MINOR,
	.fops = &tiger_reg_fops,
};

static int __init tiger_reg_init(void)
{
	int error;

	error = misc_register(&tiger_reg_miscdev);
	if (error) {
		pr_warn("module registration error (name=%s, major=%d, minor=%d, err=%d)\n",
			tiger_reg_miscdev.name, MISC_MAJOR,
			tiger_reg_miscdev.minor, error);
		return error;
	}

	pr_info("tiger-register device registered (name=%s, major=%d, minor=%d)\n",
		tiger_reg_miscdev.name, MISC_MAJOR, tiger_reg_miscdev.minor);

	return 0;
}

static void __exit tiger_reg_exit(void)
{
	misc_deregister(&tiger_reg_miscdev);
	pr_info("tiger-reg driver module unloaded\n");
}

module_init(tiger_reg_init);
module_exit(tiger_reg_exit);

MODULE_LICENSE("GPL");
MODULE_VERSION("0.0.1");
MODULE_AUTHOR("allwinnertech.com");
MODULE_DESCRIPTION("sunxi tiger register driver");
