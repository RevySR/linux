#include <linux/memblock.h>
#include <linux/of_reserved_mem.h>
#include <linux/of_address.h>
#include <linux/uaccess.h>
#include <linux/of.h>

static bool is_active;

bool is_reserved_mem_released(phys_addr_t start)
{
	struct page *page;

	if (memblock_is_reserved(start))
		return false;

	page = phys_to_page(start);
	if (PageReserved(page))
		return false;

	return true;
}

#if 0
static void dump_all_dt_nodes_old(void)
{
	struct device_node *root_node, *child_node;

	root_node = of_find_node_by_path("/");
	if (!root_node) {
		pr_err("Failed to find root device tree node!\n");
		return;
	}

	pr_info("=== All Device Tree Nodes Start ===\n");

	for_each_child_of_node(root_node, child_node) {
		if (child_node)
			pr_info("Node path: %s\n", child_node->full_name);
	}

	pr_info("=== All Device Tree Nodes End ===\n");

	of_node_put(root_node);
}
#endif

static void recursive_dump_nodes(struct device_node *node, int depth)
{
	struct device_node *child;

	if (!node)
		return;

	pr_info("%d Node: %s\n", depth, node->full_name);

	for_each_child_of_node(node, child) {
		recursive_dump_nodes(child, depth + 1);
		of_node_put(child);
	}
}

static void dump_all_dt_nodes(void)
{
	struct device_node *root_node;

	root_node = of_find_node_by_path("/");
	if (!root_node) {
		pr_err("Failed to find root device tree node!\n");
		return;
	}

	pr_info("===== All Device Tree Nodes (Recursive) =====\n");
	recursive_dump_nodes(root_node, 0);
	pr_info("=============================================\n");

	of_node_put(root_node);
}

static bool release_reserver_mm_is_idle(void)
{
	return !is_active;
}

static int _release_reserved_mem(u64 base, u64 size)
{
	if (!base || !size) {
		pr_err("reserved_memory param error.\n");
		return -1;
	}

	memblock_free((void *)base, size);
	free_reserved_area(__va(base), __va(base + size), -1, "isp_reserved");

	pr_info("Release reserved memory: base=0x%llx, size=0x%llx\n", base, size);

	return 0;
}

void release_reserved_mem(const char *reserver_mem)
{
	struct device_node *rmem_node;
	u64 reg[2];
	int ret;

	//dump_all_dt_nodes();

	rmem_node = of_find_node_by_path(reserver_mem);
	if (!rmem_node) {
		pr_err("Failed to find rv_ddr_reserved node\n");
		return;
	}

	ret = of_property_read_u64_array(rmem_node, "reg", reg, 2);
	if (ret) {
		pr_err("Failed to read reg property: %d\n", ret);
		goto exit;
	}

	if (reg[0] == 0 || reg[1] == 0) {
		pr_err("Invalid reserved-memory info: base=0x%llx, size=0x%llx\n", reg[0], reg[1]);
		goto exit;
	}

	pr_info("Reserved memory: path=%s, base=0x%llx, size=0x%llx\n",
			reserver_mem, reg[0], reg[1]);

	if (!release_reserver_mm_is_idle()) {
		pr_err("Device is active, cannot release\n");
		goto exit;
	}
	if (is_reserved_mem_released((phys_addr_t)reg[0])) {
		pr_info("rrm: reserver mem has been released.\n");
	} else {
		ret = _release_reserved_mem(reg[0], reg[1]);
		if (ret)
			pr_err("Failed to release reserver mem.\n");
	}

exit:
	of_node_put(rmem_node);
}

void release_reserved_mem_by_name(const char *node_name)
{
	struct device_node *np;
	char buf[128];

	np = of_find_node_by_name(NULL, node_name);
	if (!np) {
		pr_err("Failed to find reserved-mem node by name: %s\n", node_name);
		return;
	}

	snprintf(buf, sizeof(buf), "/reserved-memory/%s", np->full_name);
	of_node_put(np);

	release_reserved_mem(buf);
}
