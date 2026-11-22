// SPDX-License-Identifier: GPL-2.0

#include <linux/platform_device.h>
#include <linux/of_address.h>
#include <linux/dma-buf.h>
#include <linux/dma-heap.h>
#include <linux/io.h>
#include <linux/genalloc.h>
#include <linux/of_reserved_mem.h>
#include <linux/debugfs.h>
#include <linux/mm.h>
#include <linux/slab.h>
#include <linux/module.h>
#include <linux/version.h>
#include <linux/highmem.h>
#include <linux/of.h>
#include <linux/vmalloc.h>
#include <asm/stacktrace.h>
#include <linux/kallsyms.h>
#include <linux/sched/clock.h>
#include <linux/cma.h>
#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 9, 0)
#include <linux/dma-map-ops.h>
#else
#include <linux/dma-contiguous.h>
#endif

#define SIZE_POOL_CORE
#ifdef SIZE_POOL_CORE /* buffer manage logic */

#define ALLOC_FREE_LOG_CNT 32
enum SMALL_ALLOC_SOURCE_E {
	SMALL_ALLOC_SOURCE_CMA,
	SMALL_ALLOC_SOURCE_SELF,
};

struct alloc_log {
	u64 time_nesc;
	phys_addr_t addr;
	size_t size;
	union {
		u32 flag;
		struct {
			uint32_t dir : 1; /* 1 alloc, 0 free */
			uint32_t source : 3;
		};
	};
};
struct size_pool_owner_ops {
	void (*get_range)(void *buf, phys_addr_t *start, size_t *size);
};

struct size_pool_core_ctl {
	struct gen_pool **pool;
	phys_addr_t base;
	uint32_t fall_to_big_pool;
	uint32_t *thrs;
	uint32_t *sizes;
	uint32_t pool_cnt;
	struct dentry *debug_f_root;
	struct alloc_log log[ALLOC_FREE_LOG_CNT];
	int log_idx;
	enum SMALL_ALLOC_SOURCE_E source;
	struct list_head buffers;
	struct mutex buffer_lock;
	uint32_t caller_record_depth;
	struct device *ctrl_dev;
	struct size_pool_owner_ops *owner_ops;
};
enum stack_type { STACK_ALLOC, STACK_MAP };
struct size_pool_stack_info {
	unsigned long *caller;
	struct {
		int max_depth : 16;
		int caller_cnt : 16;
	};
	enum stack_type type;
	struct list_head node;
};
struct size_pool_buffer_priv {
	enum SMALL_ALLOC_SOURCE_E source;
	struct list_head list;
	void *buf;
	struct list_head stacks;
};

struct walk_stack_param {
	struct size_pool_stack_info *data;
	int max_depth;
};

static struct class *ctrl_cls;
static int ctrl_cls_cnt;
static bool record_trace_address(void *arg, unsigned long pc)
{
	struct walk_stack_param *param = arg;
	param->data->caller[param->data->caller_cnt] = pc;
	param->data->caller_cnt++;
	/*
	 * common arch stackwalk have use return value in different way
	 * other than arch walk_stackframe dose, reutrn preperly
	 */
#ifdef CONFIG_ARCH_STACKWALK
	return !(param->data->caller_cnt >= param->max_depth);
#else
	return param->data->caller_cnt >= param->max_depth;
#endif
}

static struct mutex working_param_lock;
static struct gen_pool *
pool_for_alloc_size(struct size_pool_core_ctl *size_pool, unsigned long size)
{
	int i;
	for (i = 0; i < size_pool->pool_cnt - 1; i++) {
		if (size <= size_pool->thrs[i])
			break;
	}
	return size_pool->pool[i];
}

static struct size_pool_stack_info *
__inster_stack_info(struct list_head *head, enum stack_type type, int max_depth)
{
	struct size_pool_stack_info *alloc_stack;
	alloc_stack = kzalloc(sizeof(*alloc_stack), GFP_KERNEL);
	if (alloc_stack)
		alloc_stack->caller = kcalloc(max_depth, sizeof(void *),
					      GFP_KERNEL | __GFP_ZERO);
	if (!alloc_stack || !alloc_stack->caller) {
		if (alloc_stack)
			kfree(alloc_stack);
		pr_err("%pS no space for caller record\n",
		       __builtin_return_address(0));
		return NULL;
	} else {
		struct walk_stack_param param = { .data = alloc_stack,
						  .max_depth = max_depth };
		alloc_stack->max_depth = max_depth;
		alloc_stack->caller_cnt = 0;
		alloc_stack->type = type;
#ifdef CONFIG_ARCH_STACKWALK
		arch_stack_walk(record_trace_address, &param, current, NULL);
#else
		walk_stackframe(NULL, NULL, record_trace_address, &param);
#endif
		list_add(&alloc_stack->node, head);
		return alloc_stack;
	}
}

unsigned long gen_pool_last_fit(unsigned long *map, unsigned long size,
				unsigned long start, unsigned int nr,
				void *data, struct gen_pool *pool,
				unsigned long start_addr);

phys_addr_t size_pool_alloc(struct size_pool_core_ctl *size_pool_heap,
			    unsigned long size, void **priv, void *owner)
{
	phys_addr_t offset = 0;
	int fall_to_big_pool;
	struct alloc_log *log;
	struct size_pool_buffer_priv *data;

	data = kzalloc(sizeof(*data), GFP_KERNEL);
	if (!priv)
		return 0;
	data->source = SMALL_ALLOC_SOURCE_SELF;

	mutex_lock(&working_param_lock);
	fall_to_big_pool = size_pool_heap->fall_to_big_pool;
	mutex_unlock(&working_param_lock);
	if (size <= size_pool_heap->thrs[0] &&
	    size_pool_heap->source == SMALL_ALLOC_SOURCE_CMA) {
		struct page *page = cma_alloc(dev_get_cma_area(NULL),
					      PAGE_ALIGN(size) / PAGE_SIZE, 0,
						  /*
						   * failure in cma alloc not important when fall back to pool
						   * supress cma warninig
						   */
					      fall_to_big_pool ? true : false);
		if (page) {
			data->source = SMALL_ALLOC_SOURCE_CMA;
			offset = page_to_phys(page);
		}
	} else {
		offset = gen_pool_alloc(
			pool_for_alloc_size(size_pool_heap, size), size);
	}

	if (!offset) {
		if (fall_to_big_pool) {
			offset = gen_pool_alloc_algo(
				size_pool_heap
					->pool[size_pool_heap->pool_cnt - 1],
				size, gen_pool_last_fit, NULL);
		}
		if (!offset)
			goto err_priv;
	}

	INIT_LIST_HEAD(&data->stacks);
	if (size_pool_heap->caller_record_depth) {
		__inster_stack_info(&data->stacks, STACK_ALLOC,
				    size_pool_heap->caller_record_depth);
	}

	mutex_lock(&size_pool_heap->buffer_lock);
	list_add(&data->list, &size_pool_heap->buffers);
	mutex_unlock(&size_pool_heap->buffer_lock);

	log = &size_pool_heap->log[size_pool_heap->log_idx];
	log->time_nesc = local_clock();
	log->addr = offset;
	log->size = size;
	log->dir = 1;
	log->source = data->source;
	size_pool_heap->log_idx =
		(size_pool_heap->log_idx + 1) % ARRAY_SIZE(size_pool_heap->log);

	*priv = data;
	data->buf = owner;
	return offset;

err_priv:
	kfree(priv);
	return 0;
}

void size_pool_free(struct size_pool_core_ctl *size_pool_heap, phys_addr_t addr,
		    unsigned long size, struct size_pool_buffer_priv *priv)
{
	struct alloc_log *log;
	struct size_pool_stack_info *info, *n;
	int i;
	log = &size_pool_heap->log[size_pool_heap->log_idx];
	log->time_nesc = local_clock();
	log->addr = addr;
	log->size = size;
	log->dir = 0;
	log->source = priv->source;
	size_pool_heap->log_idx =
		(size_pool_heap->log_idx + 1) % ARRAY_SIZE(size_pool_heap->log);

	list_for_each_entry_safe(info, n, &priv->stacks, node) {
		if (info->caller)
			kfree(info->caller);
		if (info->type == STACK_MAP) {
			int i;
			pr_err("free without unmap, map stack:\n");
			for (i = 0; i < info->caller_cnt; i++) {
				print_ip_sym(
#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 8, 0)
					KERN_ERR,
#endif
					info->caller[i]);
			}
		}
		list_del(&info->node);
		kfree(info);
	}

	if (priv->source == SMALL_ALLOC_SOURCE_CMA) {
		struct page *page = phys_to_page(addr);
		cma_release(dev_get_cma_area(NULL), page,
			    PAGE_ALIGN(size) / PAGE_SIZE);

		goto released;
	}

	for (i = 0; i < size_pool_heap->pool_cnt; i++) {
		if (!size_pool_heap->pool[i])
			continue;
#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 5, 0)
		if (gen_pool_has_addr(size_pool_heap->pool[i], addr, size))
#else
		if (addr_in_gen_pool(size_pool_heap->pool[i], addr, size))
#endif
			gen_pool_free(size_pool_heap->pool[i], addr, size);
	}

released:
	mutex_lock(&size_pool_heap->buffer_lock);
	list_del(&priv->list);
	kfree(priv);
	mutex_unlock(&size_pool_heap->buffer_lock);
}

void size_pool_map_trace(struct size_pool_core_ctl *size_pool_heap,
			 struct size_pool_buffer_priv *priv,
			 unsigned long handle)
{
	if (size_pool_heap->caller_record_depth) {
		struct size_pool_stack_info *info = __inster_stack_info(
			&priv->stacks, STACK_MAP,
			size_pool_heap->caller_record_depth + 1);
		if (info) {
			/* last one slot for release handler */
			info->caller[info->max_depth - 1] =
				(unsigned long)handle;
			if (info->caller_cnt == info->max_depth)
				info->caller_cnt -= 1;
		}
	}
}

void size_pool_unmap_trace(struct size_pool_buffer_priv *priv,
			   unsigned long handle)
{
	struct size_pool_stack_info *info, *n;
	list_for_each_entry_safe(info, n, &priv->stacks, node) {
		if (info->type != STACK_MAP)
			continue;
		if (info->caller[info->max_depth - 1] == (unsigned long)handle)
			list_del(&info->node);
	}
}

static phys_addr_t start_addr_of_addr(phys_addr_t test_paddr,
				      struct size_pool_core_ctl *size_pool_heap)
{
	static void *last;
	struct list_head *buf_lh;
	phys_addr_t paddr;
	size_t size;
	if (last) {
		size_pool_heap->owner_ops->get_range(last, &paddr, &size);
		if (paddr <= test_paddr && test_paddr < paddr + size) {
			return paddr;
		} else {
			last = NULL;
		}
	}

	list_for_each(buf_lh, &size_pool_heap->buffers) {
		void *buffer =
			container_of(buf_lh, struct size_pool_buffer_priv, list)
				->buf;
		size_pool_heap->owner_ops->get_range(buffer, &paddr, &size);
		if (paddr <= test_paddr && test_paddr < paddr + size) {
			last = buffer;
			return paddr;
		}
	}
	return 0;
}

static int ion_size_pool_statistics_show(struct seq_file *s, void *unused)
{
	int idx;
	struct size_pool_core_ctl *size_pool_heap = s->private;
	struct gen_pool *pool = NULL;
	int ld, hi, size, avail;
	const char *type;
	const char *types[] = { "cma", "in_heap" };
	for (idx = 0; idx < size_pool_heap->pool_cnt; idx++) {
		pool = size_pool_heap->pool[idx];
		if (!pool) {
#ifdef MODULE
			seq_printf(
				s,
				"cma: module got no access to cma info, try /proc/meminfo\n");
			continue;
#else
			ld = 0;
			hi = size_pool_heap->thrs[idx] / 1024;
			size = totalcma_pages * 4;
			avail = global_zone_page_state(NR_FREE_CMA_PAGES) * 4;
			type = types[0];
#endif
		} else {
			ld = idx == 0 ? 0 :
					size_pool_heap->thrs[idx - 1] / 1024;
			hi = idx < size_pool_heap->pool_cnt - 1 ?
				     size_pool_heap->thrs[idx] :
				     gen_pool_size(pool) / 1024;
			size = gen_pool_size(pool) / 1024;
			avail = gen_pool_avail(pool) / 1024;
			type = types[1];
		}
		seq_printf(
			s,
			" pool for size %dKB~%dKB area Total:%uKB Free:%uKB from %s\n",
			ld, hi, size, avail, type);
	}
	return 0;
}

static int ion_size_pool_debug_show(struct seq_file *s, void *unused)
{
	struct gen_pool *pool = NULL;
	struct size_pool_core_ctl *size_pool_heap = s->private;
	struct gen_pool_chunk *chunk;
	int size, total_bits, bits_per_unit;
	int i, tmp, busy;
	int busy_cnt = 0, free_cnt = 0, total_cnt;
	unsigned int dump_unit = SZ_4K;
	int idx;
	phys_addr_t last_paddr;
	char icon[] = { '-', '*', '/', '#' };
	int icon_idx;
	char busychar;

	mutex_lock(&size_pool_heap->buffer_lock);
	for (idx = 0; idx < size_pool_heap->pool_cnt; idx++) {
		pool = size_pool_heap->pool[idx];
		if (!pool)
			continue;

		last_paddr = 0;
		icon_idx = 0;
		rcu_read_lock();
		list_for_each_entry_rcu(chunk, &pool->chunks, next_chunk) {
			size = ALIGN(chunk->end_addr - chunk->start_addr,
				     1 << pool->min_alloc_order);
			total_bits = size >> pool->min_alloc_order;
			bits_per_unit = dump_unit >> pool->min_alloc_order;
			seq_printf(
				s,
				" size_pool memory layout(+: free, -*/#: busy, unit: %dKB):\n",
				dump_unit / 1024);
			total_cnt = (chunk->end_addr + 1 - chunk->start_addr) /
				    dump_unit;
			busy_cnt = 0;
			free_cnt = 0;
			for (i = 0, tmp = 0, busy = 0; i < total_bits; i++) {
				phys_addr_t bit_addr =
					chunk->start_addr +
					(i << pool->min_alloc_order);
				if ((i & ((bits_per_unit * 64) - 1)) == 0) {
					if (i)
						seq_printf(s, "\n");
					seq_printf(s, "%pad:", &bit_addr);
				}
				if (last_paddr !=
				    start_addr_of_addr(bit_addr,
						       size_pool_heap)) {
					last_paddr = start_addr_of_addr(
						bit_addr, size_pool_heap);
					if (last_paddr != 0) {
						icon_idx = (icon_idx + 1) %
							   ARRAY_SIZE(icon);
						busychar = icon[icon_idx];
					}
				}
				if (last_paddr)
					busy = 1;
				else if ((chunk->bits[i >> 5]) &
					 (1 << (i % 32))) {
					busy = 1;
					busychar = 'o';
				}
				if (++tmp == bits_per_unit) {
					busy ? (seq_printf(s, "%c", busychar),
						busy_cnt++) :
					       (seq_printf(s, "+"), free_cnt);
					busy = 0;
					tmp = 0;
				}
			}

			free_cnt = total_cnt - busy_cnt;
			seq_printf(s, "\n pool area start:0x%lx end:0x%lx\n",
				   chunk->start_addr, chunk->end_addr + 1);
			seq_printf(s,
				   " pool area Total:%uMB Free:%uKB ~= %uMB\n",
				   total_cnt * dump_unit / (1024 * 1024),
				   free_cnt * dump_unit / 1024,
				   free_cnt * dump_unit / (1024 * 1024));
		}
		rcu_read_unlock();
	}
	mutex_unlock(&size_pool_heap->buffer_lock);
	return 0;
}

static int read_settings(struct device *dev, struct size_pool_core_ctl *heap)
{
	const char *source_str;
	int thr_cnt, region_cnt;
	int i;
	if (of_property_read_string(dev->of_node, "small_source", &source_str) <
	    0) {
		dev_warn(dev,
			 "no small_source configurated, use cma as default");
		heap->source = SMALL_ALLOC_SOURCE_CMA;
	} else {
		if (!strncmp(source_str, "cma", strlen("cma"))) {
			heap->source = SMALL_ALLOC_SOURCE_CMA;
		} else if (!strncmp(source_str, "self", strlen("self"))) {
			heap->source = SMALL_ALLOC_SOURCE_SELF;
		}
	}

	thr_cnt = of_property_count_u32_elems(dev->of_node, "thrs");
	region_cnt = of_property_count_u32_elems(dev->of_node, "sizes");
	if (region_cnt < 0 || thr_cnt < 0) {
		dev_err(dev, "no pool setting founds");
		return -1;
	}
	if (region_cnt != thr_cnt + 1) {
		dev_err(dev, "size count %d not equal thr count %d + 1",
			region_cnt, thr_cnt);
		return -1;
	}
	heap->thrs = devm_kcalloc(dev, thr_cnt, sizeof(u32), GFP_KERNEL);
	heap->sizes =
		devm_kcalloc(dev, region_cnt, sizeof(uint32_t), GFP_KERNEL);
	if (!heap->thrs || !heap->sizes) {
		return -ENOMEM;
	}
	heap->pool_cnt = region_cnt;
	of_property_read_u32_array(dev->of_node, "thrs", heap->thrs, thr_cnt);
	of_property_read_u32_array(dev->of_node, "sizes", heap->sizes,
				   region_cnt);
	dev_dbg(dev, "pools:\n");
	for (i = 0; i < thr_cnt; i++) {
		heap->thrs[i] *= 1024;
		heap->sizes[i] *= 1024;
		pr_debug("%d %d \n", heap->thrs[i], heap->sizes[i]);
	}
	heap->sizes[i] *= 1024;
	pr_debug("others %d \n", heap->sizes[i]);

	if (of_property_read_u32(dev->of_node, "fall_to_big_pool",
				 &heap->fall_to_big_pool)) {
		dev_warn(dev,
			 "no fall_to_big_pool configurated, disabled default");
		heap->fall_to_big_pool = 0;
	}

	if (of_property_read_u32(dev->of_node, "caller_record_depth",
				 &heap->caller_record_depth)) {
		heap->caller_record_depth = 0;
	}

	return 0;
}

struct import_data {
	uint32_t addr;
	uint32_t size;
	int found;
};

static void import_chunk_walk(struct gen_pool *pool,
			      struct gen_pool_chunk *chunk, void *data)
{
	struct import_data *search = data;
	uint32_t start = search->addr, end = search->addr + search->size;
	int index, offset, start_bit, bits;
	if (search->found)
		return;

	if (start >= chunk->start_addr && start <= chunk->end_addr) {
		if (end <= chunk->end_addr) {
			search->found = true;
			start_bit = (start - chunk->start_addr) >>
				    pool->min_alloc_order;
			bits = search->size >> pool->min_alloc_order;
			index = start_bit >> 5;
			offset = start_bit % 31;
			while (bits) {
				if (bits < 32 - offset) {
					chunk->bits[index] |=
						(((1 << bits) - 1) << offset);
					bits -= bits;
				} else {
					bits -= 32;
					chunk->bits[index] |= 0xFFFFFFFF;
				}
				index++;
				offset = 0;
			}
		}
	}
}

static int import_earlyboot_buffers(struct device *dev,
				    struct size_pool_core_ctl *heap)
{
	struct device_node *node;
	int cnt;
	uint32_t addr, size;
	int i;

	for_each_available_child_of_node(dev->of_node, node) {
		if (strcmp(node->name, "buffer") == 0) {
			struct import_data data;
			cnt = of_property_count_u32_elems(node, "reg");
			if (cnt != 2)
				continue;
			if (of_property_read_u32_index(node, "reg", 0, &addr) ||
			    of_property_read_u32_index(node, "reg", 1, &size)) {
				continue;
			}

			data.addr = addr;
			data.size = size;
			data.found = 0;
			for (i = 0; i < heap->pool_cnt; i++) {
				gen_pool_for_each_chunk(heap->pool[i],
							import_chunk_walk,
							&data);
				if (data.found)
					break;
			}
		}
	}
	return 0;
}
ssize_t reserved_release_show(struct device *dev, struct device_attribute *attr,
			      char *buf)
{
	int idx;
	int len = 0;
	struct gen_pool *pool = NULL;
	struct gen_pool_chunk *chunk;
	struct size_pool_core_ctl *size_pool_heap = dev_get_drvdata(dev);
	int any_inuse = 0;
	uint32_t start = ~0, end = 0;
	mutex_lock(&size_pool_heap->buffer_lock);
	for (idx = 0; idx < size_pool_heap->pool_cnt; idx++) {
		pool = size_pool_heap->pool[idx];
		if (!pool)
			continue;
		if (gen_pool_avail(pool) != gen_pool_size(pool)) {
			len += sprintf(buf + len, "pool %d not empty\n", idx);
			any_inuse++;
		}
		list_for_each_entry_rcu(chunk, &pool->chunks, next_chunk) {
			if (start > chunk->start_addr)
				start = chunk->start_addr;
			if (end < chunk->end_addr)
				end = chunk->end_addr;
		}
	}
	mutex_unlock(&size_pool_heap->buffer_lock);
	if (any_inuse)
		len += sprintf(buf + len, "abort\n");
	else {
		phys_addr_t paddr = start;
		unsigned long tmp;
		for (idx = 0; idx < size_pool_heap->pool_cnt; idx++) {
			pool = size_pool_heap->pool[idx];
			if (!pool)
				continue;
			tmp = gen_pool_alloc(pool, gen_pool_size(pool));
			if (!tmp)
				len += sprintf(
					buf + len,
					"failed to fill up pool to disable next allocation\n");
		}
		for (paddr = start; paddr < end; paddr += PAGE_SIZE) {
			free_reserved_page(phys_to_page(paddr));
		}
		len += sprintf(buf + len, "release %x to %x\n", start, end);
	}

	return len;
}

static DEVICE_ATTR_RO(reserved_release);
static struct attribute *ctrl_attributes[] = { &dev_attr_reserved_release.attr,
					       NULL };
const static struct attribute_group ctrl_attr_group = {
	.attrs = ctrl_attributes,
};

static const struct file_operations fall_to_big_pool;
static const struct file_operations log_show_fops;
static const struct file_operations debug_show_fops;
static const struct file_operations statistics_show_fops;
static const struct file_operations caller_record_depth;
static const struct file_operations callers_show_fops;

struct size_pool_core_ctl *
size_pool_core_create(struct device *dev, unsigned long pool_base,
		      size_t pool_ttl_size, struct size_pool_owner_ops *ops)
{
	struct size_pool_core_ctl *size_pool_heap;
	int i;
	int ret;
	size_t sub_pool_offset;
	if (!ctrl_cls) {
		ctrl_cls = class_create(
#if (LINUX_VERSION_CODE < KERNEL_VERSION(6, 4, 0))
			THIS_MODULE,
#endif
			"size_pool_ctrl");
		if (!ctrl_cls) {
			dev_err(dev, "Failed to create size_pool_ctrl class\n");
			return ERR_PTR(-ENOMEM);
		}
	}
	ctrl_cls_cnt++;
	size_pool_heap = kzalloc(sizeof(*size_pool_heap), GFP_KERNEL);
	if (!size_pool_heap) {
		dev_err(dev, "Failed to allocate memory for size_pool_heap\n");
		goto class_destroy;
	}

	size_pool_heap->ctrl_dev =
		device_create(ctrl_cls, dev, MKDEV(0, 0), NULL, "size_pool");
	if (!size_pool_heap->ctrl_dev) {
		dev_err(dev, "Failed to create size_pool device\n");
		goto heap;
	}
	ret = sysfs_create_group(&size_pool_heap->ctrl_dev->kobj,
				 &ctrl_attr_group);
	if (ret) {
		dev_err(dev, "Failed to create sysfs group: %d\n", ret);
		kobject_put(&size_pool_heap->ctrl_dev->kobj);
		goto ctrl_dev;
	}
	dev_set_drvdata(size_pool_heap->ctrl_dev, size_pool_heap);

	ret = read_settings(dev, size_pool_heap);
	if (ret) {
		dev_err(dev, "Failed to read settings: %d\n", ret);
		goto ctrl_dev;
	}

	size_pool_heap->pool = devm_kcalloc(dev, size_pool_heap->pool_cnt,
					    sizeof(*size_pool_heap->pool[0]),
					    GFP_KERNEL);
	if (!size_pool_heap->pool) {
		dev_err(dev, "Failed to allocate memory for pool array\n");
		goto ctrl_dev;
	}
	size_pool_heap->owner_ops = ops;
	sub_pool_offset = 0;
	size_pool_heap->base = pool_base;
	for (i = 0; i < size_pool_heap->pool_cnt; i++) {
		uint32_t pool_size = size_pool_heap->sizes[i];
		if (i == 0 && pool_size == 0) {
			/*
			 * cma for small pool[0] size could be zero
			 * levae a dummy pool to help looping later easier
			 */
			size_pool_heap->pool[i] = NULL;
			continue;
		}
		dev_dbg(dev, "pool[0]:%d@%zd of %zu\n", pool_size,
			sub_pool_offset, pool_ttl_size);
		if (sub_pool_offset + pool_size > pool_ttl_size) {
			dev_err(dev, "Pool size exceeds total size\n");
			goto pools;
		}
		size_pool_heap->pool[i] = gen_pool_create(PAGE_SHIFT, -1);
		if (!size_pool_heap->pool[i]) {
			dev_err(dev, "Failed to create gen_pool for pool[%d]\n",
				i);
			goto pools;
		}
		gen_pool_add(size_pool_heap->pool[i],
			     size_pool_heap->base + sub_pool_offset, pool_size,
			     -1);
		sub_pool_offset += pool_size;
	}
	import_earlyboot_buffers(dev, size_pool_heap);
	mutex_init(&working_param_lock);
	size_pool_heap->debug_f_root = debugfs_create_dir("size_pool", NULL);
	INIT_LIST_HEAD(&size_pool_heap->buffers);
	mutex_init(&size_pool_heap->buffer_lock);
	if (size_pool_heap->debug_f_root) {
		debugfs_create_file("fall_to_big_pool", 0644,
				    size_pool_heap->debug_f_root,
				    size_pool_heap, &fall_to_big_pool);
		debugfs_create_file("logs", 0644, size_pool_heap->debug_f_root,
				    size_pool_heap, &log_show_fops);
		debugfs_create_file("layout", 0644,
				    size_pool_heap->debug_f_root,
				    size_pool_heap, &debug_show_fops);
		debugfs_create_file("statistics", 0644,
				    size_pool_heap->debug_f_root,
				    size_pool_heap, &statistics_show_fops);
		debugfs_create_file("buf_callers", 0644,
				    size_pool_heap->debug_f_root,
				    size_pool_heap, &callers_show_fops);
		debugfs_create_file("caller_record_depth", 0644,
				    size_pool_heap->debug_f_root,
				    size_pool_heap, &caller_record_depth);
	}
	size_pool_heap->log_idx = 0;
	dev_info(dev, "Successfully created size_pool %s\n",
		 dev->of_node->full_name);
	return size_pool_heap;

pools:
	for (; i > 0; i--) {
		if (size_pool_heap->pool[i - 1])
			gen_pool_destroy(size_pool_heap->pool[i - 1]);
	}
ctrl_dev:
	device_unregister(size_pool_heap->ctrl_dev);
heap:
	kfree(size_pool_heap);
class_destroy:
	if (!--ctrl_cls_cnt)
		class_destroy(ctrl_cls);

	return ERR_PTR(-ENOMEM);
}
void size_pool_core_destory(struct size_pool_core_ctl *size_pool_heap)
{
	int i;
	if (size_pool_heap->debug_f_root) {
		debugfs_remove_recursive(size_pool_heap->debug_f_root);
	}
	for (i = size_pool_heap->pool_cnt; i > 0; i--) {
		if (size_pool_heap->pool[i - 1])
			gen_pool_destroy(size_pool_heap->pool[i - 1]);
	}
	device_unregister(size_pool_heap->ctrl_dev);
	kfree(size_pool_heap);
	if (!--ctrl_cls_cnt)
		class_destroy(ctrl_cls);
}

static int fall_back_set(void *data, u64 val)
{
	struct size_pool_core_ctl *heap = data;

	mutex_lock(&working_param_lock);
	heap->fall_to_big_pool = (val != 0);
	mutex_unlock(&working_param_lock);
	return 0;
}

static int fall_back_get(void *data, u64 *val)
{
	struct size_pool_core_ctl *heap = data;

	mutex_lock(&working_param_lock);
	*val = heap->fall_to_big_pool;
	mutex_unlock(&working_param_lock);
	return 0;
}

DEFINE_SIMPLE_ATTRIBUTE(fall_to_big_pool, fall_back_get, fall_back_set,
			"%llu\n");

static int caller_depth_set(void *data, u64 val)
{
	struct size_pool_core_ctl *heap = data;

	mutex_lock(&working_param_lock);
	heap->caller_record_depth = val;
	mutex_unlock(&working_param_lock);
	return 0;
}

static int caller_depth_get(void *data, u64 *val)
{
	struct size_pool_core_ctl *heap = data;

	mutex_lock(&working_param_lock);
	*val = heap->caller_record_depth;
	mutex_unlock(&working_param_lock);
	return 0;
}

DEFINE_SIMPLE_ATTRIBUTE(caller_record_depth, caller_depth_get, caller_depth_set,
			"%llu\n");

static int log_show(struct seq_file *s, void *unused)
{
	struct size_pool_core_ctl *heap = s->private;
	struct alloc_log *log;
	int i, idx;
	for (i = 0, idx = heap->log_idx; i < ALLOC_FREE_LOG_CNT; i++) {
		log = &heap->log[idx];
		if (log->size)
			seq_printf(
				s,
				"%4d:ts:%16llu\taddr:0x%pad, size:%8zu, source:%d, action:%s\n",
				ALLOC_FREE_LOG_CNT - i, log->time_nesc,
				&log->addr, log->size, log->source,
				log->dir ? "alloc" : "free");
		idx = (idx + 1) % ALLOC_FREE_LOG_CNT;
	}
	return 0;
}

static int log_open(struct inode *inode, struct file *file)
{
	return single_open(file, log_show, inode->i_private);
}

static const struct file_operations log_show_fops = {
	.open = log_open,
	.read = seq_read,
	.llseek = seq_lseek,
	.release = single_release,
};

static int debug_show_open(struct inode *inode, struct file *file)
{
	return single_open(file, ion_size_pool_debug_show, inode->i_private);
}

static const struct file_operations debug_show_fops = {
	.open = debug_show_open,
	.read = seq_read,
	.llseek = seq_lseek,
	.release = single_release,
};

static int statistics_show_open(struct inode *inode, struct file *file)
{
	return single_open(file, ion_size_pool_statistics_show,
			   inode->i_private);
}

static const struct file_operations statistics_show_fops = {
	.open = statistics_show_open,
	.read = seq_read,
	.llseek = seq_lseek,
	.release = single_release,
};

static int ion_size_pool_callers_show(struct seq_file *s, void *unused)
{
	struct list_head *buf_lh;
	struct size_pool_core_ctl *size_pool_heap = s->private;
	int i;

	list_for_each(buf_lh, &size_pool_heap->buffers) {
		struct size_pool_buffer_priv *priv = container_of(
			buf_lh, struct size_pool_buffer_priv, list);
		struct size_pool_stack_info *info;
		phys_addr_t paddr;
		size_t size;

		size_pool_heap->owner_ops->get_range(priv->buf, &paddr, &size);

		seq_printf(s, "buf 0x%zx@%pad\n", size, &paddr);
		list_for_each_entry(info, &priv->stacks, node) {
			seq_printf(s, "%s",
				   info->type == STACK_ALLOC ?
					   "\talloc stack:\n" :
					   "\tmap_stack:\n");
			for (i = 0; i < info->caller_cnt; i++) {
				seq_printf(s, "\t\t[<%px>] %pS\n",
					   (void *)info->caller[i],
					   (void *)info->caller[i]);
			}
		}
	}

	return 0;
}

static int callers_show_open(struct inode *inode, struct file *file)
{
	return single_open(file, ion_size_pool_callers_show, inode->i_private);
}

static const struct file_operations callers_show_fops = {
	.open = callers_show_open,
	.read = seq_read,
	.llseek = seq_lseek,
	.release = single_release,
};

unsigned long gen_pool_last_fit(unsigned long *map, unsigned long size,
				unsigned long start, unsigned int nr,
				void *data, struct gen_pool *pool,
				unsigned long start_addr)
{
	unsigned long empty_start = 0, empty_end = 0;
	unsigned long candidate = size;
	/* search for last usable area */

	while (empty_start < size) {
		empty_start = find_next_zero_bit(map, size, empty_end);
		empty_end = find_next_bit(map, size, empty_start);
		if (empty_end > empty_start + nr) {
			/* found one better(closer to end) candidate */
			candidate = empty_end - nr;
		}
	};
	return candidate;
}

#endif

struct size_pool_heap {
	struct dma_heap *heap;
	struct size_pool_core_ctl *size_pool;
};

struct size_pool_heap_buffer {
	struct size_pool_heap *heap;
	struct list_head attachments;
	struct mutex lock;
	unsigned long len;
	struct page *cma_pages;
	struct page **pages;
	pgoff_t pagecount;
	int vmap_cnt;
	void *vaddr;
	void *private;
};

struct dma_heap_attachment {
	struct device *dev;
	struct sg_table table;
	struct list_head list;
	bool mapped;
};

static int size_pool_heap_attach(struct dma_buf *dmabuf,
				 struct dma_buf_attachment *attachment)
{
	struct size_pool_heap_buffer *buffer = dmabuf->priv;
	struct dma_heap_attachment *a;
	int ret;

	a = kzalloc(sizeof(*a), GFP_KERNEL);
	if (!a)
		return -ENOMEM;

	ret = sg_alloc_table_from_pages(&a->table, buffer->pages,
					buffer->pagecount, 0,
					buffer->pagecount << PAGE_SHIFT,
					GFP_KERNEL);
	if (ret) {
		kfree(a);
		return ret;
	}

	a->dev = attachment->dev;
	INIT_LIST_HEAD(&a->list);
	a->mapped = false;

	attachment->priv = a;

	mutex_lock(&buffer->lock);
	list_add(&a->list, &buffer->attachments);
	mutex_unlock(&buffer->lock);

	return 0;
}

static void size_pool_heap_detach(struct dma_buf *dmabuf,
				  struct dma_buf_attachment *attachment)
{
	struct size_pool_heap_buffer *buffer = dmabuf->priv;
	struct dma_heap_attachment *a = attachment->priv;

	mutex_lock(&buffer->lock);
	list_del(&a->list);
	mutex_unlock(&buffer->lock);

	sg_free_table(&a->table);
	kfree(a);
}

static struct sg_table *
size_pool_heap_map_dma_buf(struct dma_buf_attachment *attachment,
			   enum dma_data_direction direction)
{
	struct dma_heap_attachment *a = attachment->priv;
	struct sg_table *table = &a->table;
	int ret;

	ret = dma_map_sgtable(attachment->dev, table, direction, 0);
	if (ret)
		return ERR_PTR(-ENOMEM);
	a->mapped = true;
	return table;
}

static void size_pool_heap_unmap_dma_buf(struct dma_buf_attachment *attachment,
					 struct sg_table *table,
					 enum dma_data_direction direction)
{
	struct dma_heap_attachment *a = attachment->priv;

	a->mapped = false;
	dma_unmap_sgtable(attachment->dev, table, direction, 0);
}

static int
size_pool_heap_dma_buf_begin_cpu_access(struct dma_buf *dmabuf,
					enum dma_data_direction direction)
{
	struct size_pool_heap_buffer *buffer = dmabuf->priv;
	struct dma_heap_attachment *a;

	mutex_lock(&buffer->lock);

	if (buffer->vmap_cnt)
		invalidate_kernel_vmap_range(buffer->vaddr, buffer->len);

	list_for_each_entry(a, &buffer->attachments, list) {
		if (!a->mapped)
			continue;
		dma_sync_sgtable_for_cpu(a->dev, &a->table, direction);
	}
	mutex_unlock(&buffer->lock);

	return 0;
}

static int
size_pool_heap_dma_buf_end_cpu_access(struct dma_buf *dmabuf,
				      enum dma_data_direction direction)
{
	struct size_pool_heap_buffer *buffer = dmabuf->priv;
	struct dma_heap_attachment *a;

	mutex_lock(&buffer->lock);

	if (buffer->vmap_cnt)
		flush_kernel_vmap_range(buffer->vaddr, buffer->len);

	list_for_each_entry(a, &buffer->attachments, list) {
		if (!a->mapped)
			continue;
		dma_sync_sgtable_for_device(a->dev, &a->table, direction);
	}
	mutex_unlock(&buffer->lock);

	return 0;
}

static vm_fault_t size_pool_heap_vm_fault(struct vm_fault *vmf)
{
	struct vm_area_struct *vma = vmf->vma;
	struct size_pool_heap_buffer *buffer = vma->vm_private_data;

	if (vmf->pgoff > buffer->pagecount)
		return VM_FAULT_SIGBUS;

	vmf->page = buffer->pages[vmf->pgoff];
	get_page(vmf->page);

	return 0;
}

static const struct vm_operations_struct dma_heap_vm_ops = {
	.fault = size_pool_heap_vm_fault,
};

static int size_pool_heap_mmap(struct dma_buf *dmabuf,
			       struct vm_area_struct *vma)
{
	struct size_pool_heap_buffer *buffer = dmabuf->priv;

	if ((vma->vm_flags & (VM_SHARED | VM_MAYSHARE)) == 0)
		return -EINVAL;

	vma->vm_ops = &dma_heap_vm_ops;
	vma->vm_private_data = buffer;

	return 0;
}

static void *size_pool_heap_do_vmap(struct size_pool_heap_buffer *buffer)
{
	void *vaddr;

	vaddr = vmap(buffer->pages, buffer->pagecount, VM_MAP, PAGE_KERNEL);
	if (!vaddr)
		return ERR_PTR(-ENOMEM);

	return vaddr;
}

#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 18, 0)
static int size_pool_heap_vmap(struct dma_buf *dmabuf, struct iosys_map *map)
#else
static int size_pool_heap_vmap(struct dma_buf *dmabuf, struct dma_buf_map *map)
#endif
{
	struct size_pool_heap_buffer *buffer = dmabuf->priv;
	void *vaddr;
	int ret = 0;

	mutex_lock(&buffer->lock);
	if (buffer->vmap_cnt) {
		buffer->vmap_cnt++;
#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 18, 0)
		iosys_map_set_vaddr(map, buffer->vaddr);
#else
		dma_buf_map_set_vaddr(map, buffer->vaddr);
#endif
		goto out;
	}

	vaddr = size_pool_heap_do_vmap(buffer);
	if (IS_ERR(vaddr)) {
		ret = PTR_ERR(vaddr);
		goto out;
	}
	buffer->vaddr = vaddr;
	buffer->vmap_cnt++;
#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 18, 0)
	iosys_map_set_vaddr(map, buffer->vaddr);
#else
	dma_buf_map_set_vaddr(map, buffer->vaddr);
#endif
out:
	mutex_unlock(&buffer->lock);

	return ret;
}

#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 18, 0)
static void size_pool_heap_vunmap(struct dma_buf *dmabuf, struct iosys_map *map)
#else
static void size_pool_heap_vunmap(struct dma_buf *dmabuf,
				  struct dma_buf_map *map)
#endif
{
	struct size_pool_heap_buffer *buffer = dmabuf->priv;

	mutex_lock(&buffer->lock);
	if (!--buffer->vmap_cnt) {
		vunmap(buffer->vaddr);
		buffer->vaddr = NULL;
	}
	mutex_unlock(&buffer->lock);
#if LINUX_VERSION_CODE >= KERNEL_VERSION(5, 18, 0)
	iosys_map_clear(map);
#else
	dma_buf_map_clear(map);
#endif
}

static void size_pool_heap_dma_buf_release(struct dma_buf *dmabuf)
{
	struct size_pool_heap_buffer *buffer = dmabuf->priv;

	if (buffer->vmap_cnt > 0) {
		WARN(1, "%s: buffer still mapped in the kernel\n", __func__);
		vunmap(buffer->vaddr);
		buffer->vaddr = NULL;
	}

	/* free page list */
	kfree(buffer->pages);
	/* release memory */
	size_pool_free(buffer->heap->size_pool, page_to_phys(buffer->cma_pages),
		       buffer->pagecount * PAGE_SIZE, buffer->private);
	kfree(buffer);
}

static const struct dma_buf_ops size_pool_heap_buf_ops = {
	.attach = size_pool_heap_attach,
	.detach = size_pool_heap_detach,
	.map_dma_buf = size_pool_heap_map_dma_buf,
	.unmap_dma_buf = size_pool_heap_unmap_dma_buf,
	.begin_cpu_access = size_pool_heap_dma_buf_begin_cpu_access,
	.end_cpu_access = size_pool_heap_dma_buf_end_cpu_access,
	.mmap = size_pool_heap_mmap,
	.vmap = size_pool_heap_vmap,
	.vunmap = size_pool_heap_vunmap,
	.release = size_pool_heap_dma_buf_release,
};

static struct dma_buf *size_pool_heap_allocate(struct dma_heap *heap,
					       unsigned long len,
#if IS_ENABLED(CONFIG_AW_KERNEL_AOSP)
					       u32 fd_flags,
#else
					       unsigned long fd_flags,
#endif
					       unsigned long heap_flags)
{
	struct size_pool_heap *size_pool_heap = dma_heap_get_drvdata(heap);
	struct size_pool_heap_buffer *buffer;
	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
	phys_addr_t paddr;
	size_t size = PAGE_ALIGN(len);
	pgoff_t pagecount = size >> PAGE_SHIFT;
	struct page *cma_pages;
	struct dma_buf *dmabuf;
	int ret = -ENOMEM;
	pgoff_t pg;

	buffer = kzalloc(sizeof(*buffer), GFP_KERNEL);
	if (!buffer)
		return ERR_PTR(-ENOMEM);

	INIT_LIST_HEAD(&buffer->attachments);
	mutex_init(&buffer->lock);
	buffer->len = size;

	paddr = size_pool_alloc(size_pool_heap->size_pool, size,
				&buffer->private, buffer);
	if (!paddr)
		goto free_buffer;
	cma_pages = phys_to_page(paddr);

	/* Clear the cma pages */
	if (PageHighMem(cma_pages)) {
		unsigned long nr_clear_pages = pagecount;
		struct page *page = cma_pages;

		while (nr_clear_pages > 0) {
			void *vaddr = kmap_atomic(page);

			memset(vaddr, 0, PAGE_SIZE);
			kunmap_atomic(vaddr);
			/*
			 * Avoid wasting time zeroing memory if the process
			 * has been killed by by SIGKILL
			 */
			if (fatal_signal_pending(current))
				goto free_cma;
			page++;
			nr_clear_pages--;
		}
	} else {
		memset(page_address(cma_pages), 0, size);
	}

	buffer->pages =
		kmalloc_array(pagecount, sizeof(*buffer->pages), GFP_KERNEL);
	if (!buffer->pages) {
		ret = -ENOMEM;
		goto free_cma;
	}

	for (pg = 0; pg < pagecount; pg++)
		buffer->pages[pg] = &cma_pages[pg];

	buffer->cma_pages = cma_pages;
	buffer->heap = size_pool_heap;
	buffer->pagecount = pagecount;

	/* create the dmabuf */
	exp_info.exp_name = dma_heap_get_name(heap);
	exp_info.ops = &size_pool_heap_buf_ops;
	exp_info.size = buffer->len;
	exp_info.flags = fd_flags;
	exp_info.priv = buffer;
	dmabuf = dma_buf_export(&exp_info);
	if (IS_ERR(dmabuf)) {
		ret = PTR_ERR(dmabuf);
		goto free_pages;
	}
	return dmabuf;

free_pages:
	kfree(buffer->pages);
free_cma:
	size_pool_free(size_pool_heap->size_pool, paddr, size, buffer->private);
free_buffer:
	kfree(buffer);

	return ERR_PTR(ret);
}

static const struct dma_heap_ops size_pool_heap_ops = {
	.allocate = size_pool_heap_allocate,
};

static void heap_buffer_get_range(void *buf, phys_addr_t *start, size_t *size)
{
	struct size_pool_heap_buffer *buffer = buf;
	*start = page_to_phys(buffer->cma_pages);
	*size = buffer->len;
}
static struct size_pool_owner_ops pool_cb = {
	.get_range = heap_buffer_get_range,
};

static int size_pool_dma_probe(struct platform_device *pdev)
{
	struct device_node *node;
	struct dma_heap_export_info exp_info = {};
	struct size_pool_heap *heap;
	struct device *dev = &pdev->dev;
	struct size_pool_core_ctl *size_pool;
	struct reserved_mem *rmem;
	unsigned long base;
	u64 size;
	int ret;

	heap = devm_kzalloc(dev, sizeof(*heap), GFP_KERNEL);
	if (!heap) {
		dev_err(dev, "Failed to allocate memory for heap\n");
		return -ENOMEM;
	}

	node = of_parse_phandle(pdev->dev.of_node, "memory", 0);
	if (!node) {
		dev_err(dev, "Failed to parse memory phandle\n");
		return -EINVAL;
	}
	rmem = of_reserved_mem_lookup(node);
	if (!rmem) {
		dev_err(dev, "of_reserved_mem_lookup() returned NULL\n");
		return -ENODEV;
	}
	base = rmem->base;
	size = rmem->size;
	dev_info(dev, "Memory base: 0x%lx, size: 0x%llx\n", base, size);

	size_pool = size_pool_core_create(dev, base, size, &pool_cb);
	if (IS_ERR(size_pool)) {
		ret = PTR_ERR(size_pool);
		dev_err(dev, "Failed to create size pool core: %d\n", ret);
		goto node;
	}
	of_node_put(node);

	exp_info.name = pdev->dev.of_node->name;
	exp_info.ops = &size_pool_heap_ops;
	exp_info.priv = heap;
	heap->heap = dma_heap_add(&exp_info);
	if (IS_ERR(heap->heap)) {
		ret = PTR_ERR(heap->heap);
		dev_err(dev, "Failed to add dma heap: %d\n", ret);
		goto core;
	}
	heap->size_pool = size_pool;
	dev_info(dev, "Size pool DMA probe successful\n");
	return 0;

core:
	size_pool_core_destory(size_pool);
node:
	of_node_put(node);
	return ret;
}

int size_pool_dma_remove(struct platform_device *pdev)
{
	return 0;
}

static const struct of_device_id size_pool_dt_ids[] = {
	{ .compatible = "allwinner,sunxi-size-pool-dma" },
	{ /* sentinel */ },
};

static struct platform_driver
	size_pool_dma_driver = {
		.probe = size_pool_dma_probe,
		.remove = size_pool_dma_remove,
		.driver = {
			.owner = THIS_MODULE,
			.name = "size_pool_dma",
			.of_match_table = size_pool_dt_ids,
		},
};

static int __init size_pool_init(void)
{
	return platform_driver_register(&size_pool_dma_driver);
}

static void __exit size_pool_exit(void)
{
	return platform_driver_unregister(&size_pool_dma_driver);
}

#ifdef CONFIG_AW_FASTBOOT_TURBO
postcore_initcall(size_pool_init);
#else
subsys_initcall(size_pool_init);
#endif
module_exit(size_pool_exit);

MODULE_LICENSE("GPL v2");
MODULE_VERSION("1.0.4");
MODULE_IMPORT_NS(DMA_BUF);
MODULE_AUTHOR("ouyangkun<ouyangkun@allwinnertech.com>");
