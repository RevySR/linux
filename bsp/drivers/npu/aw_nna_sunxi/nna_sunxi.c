// SPDX-License-Identifier: GPL-2.0-or-later

#define SUNXI_MODNAME		"nna"
#include "nna_sunxi.h"
#include "nna_sunxi_debug.h"
#include <asm/io.h>
#include <linux/cdev.h>
#include <linux/delay.h>
#include <linux/of_device.h>
#include <linux/of_address.h>
#include <linux/dma-buf.h>
#include <linux/mm.h>
#include <linux/list.h>
#include <linux/clk.h>
#include <linux/reset.h>
#include <linux/interrupt.h>
#include <linux/pm_runtime.h>
#include <linux/pm_opp.h>
#include <uapi/linux/sunxi_nna.h>

#define TIMEOUT_MS				3000

#define AWNN_GLB_INTR_STATUS	0x00c
#define AWNN_GLB_INTR_CTRL		0x004

#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
#define NNA_PPU_RESET			0x070101ac
#define NNA_PPU_NPU				0x07001000
#define NNA_PD_RSTN_REG			0x0
#define NNA_PD_CLK_GATE_REG		0x4
#else
#define NNA_PPU_RESET			0x070301ac
#define NNA_PPU_NPU				0x07060100
#endif

#if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)
MODULE_IMPORT_NS(DMA_BUF);
#endif

static nna_context *nna_priv;

typedef enum _clk_status {
	CLK_ON  = 0x0,
	CLK_OFF = 0x1,
} clk_status_e;

static irqreturn_t nna_hard_interrupt(int irq, void *dev_id)
{
	u32 irq_sta;
	(void)irq;
	(void)dev_id;
	unsigned int timeout = 100; /* Reduced from 0xfffff to avoid long busy-wait in IRQ context */

	/* Clear interrupt enable bits */
	writel(0xFFFFFFFF, nna_priv->io + AWNN_GLB_INTR_CTRL);

	/* Read interrupt status */
	irq_sta = readl(nna_priv->io + AWNN_GLB_INTR_STATUS);
	if (!irq_sta) {
		NNA_ERR("abnormal irq!\n");
		return IRQ_HANDLED;
	}

	/* Clear interrupt status */
	writel(irq_sta, nna_priv->io + AWNN_GLB_INTR_STATUS);

	/*
	 * Wait briefly for status register to clear.
	 * Hardware should clear the status quickly after we write to it.
	 * Using a short timeout to avoid excessive busy-waiting in IRQ context.
	 */
	while (timeout--) {
		if (!readl(nna_priv->io + AWNN_GLB_INTR_STATUS))
			break;
		/* Minimal delay to avoid CPU hogging */
		udelay(1);
	}

	if (timeout == 0) {
		/* Log timeout but don't treat as fatal - hardware might be slow */
		NNA_ERR("clean nna status reg timeout, status may not be cleared\n");
	}

#if NNA_DEBUG
	NNA_DBG("------irq_sta = 0x%x------\n", irq_sta);
#endif

	/* Store interrupt status and wake up waiting processes */
	nna_priv->nna_irq_status = irq_sta;
	wake_up(&nna_priv->nna_queue);

	return IRQ_HANDLED;
}

static int nna_mmap_dma_fd(struct nna_dma_buf_param *dma_buf_param)
{
	struct nna_dma_buf *nna_buf = NULL;
	int ret = -1;

	nna_buf = (struct nna_dma_buf *)kzalloc(sizeof(struct nna_dma_buf), GFP_KERNEL);
	if (!nna_buf) {
		NNA_ERR("malloc nna_dma_buf failed\n");
		return -EFAULT;
	}

	nna_buf->fd = dma_buf_param->fd;
	nna_buf->dma_buf = dma_buf_get(nna_buf->fd);
	if (IS_ERR_OR_NULL(nna_buf->dma_buf)) {
		NNA_ERR("dma_buf_get failed");
		goto cleanup_buf;
	}
	nna_buf->attachment = dma_buf_attach(nna_buf->dma_buf, nna_priv->platform_dev);
	if (IS_ERR_OR_NULL(nna_buf->attachment)) {
		NNA_ERR("dma_buf_attach failed");
		goto cleanup_dma_buf;
	}

#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 0))
	nna_buf->sgt = dma_buf_map_attachment_unlocked(nna_buf->attachment, DMA_BIDIRECTIONAL);
#else
	nna_buf->sgt = dma_buf_map_attachment(nna_buf->attachment, DMA_BIDIRECTIONAL);
#endif
	if (IS_ERR_OR_NULL(nna_buf->sgt)) {
		NNA_ERR("dma_buf_map_attachment failed\n");
		goto cleanup_attachment;
	}

	nna_buf->phy_addr = sg_dma_address(nna_buf->sgt->sgl);
	nna_buf->p_id = current->tgid;

	mutex_lock(&nna_priv->mutex);
	list_add_tail(&nna_buf->i_list, &nna_priv->list);
	mutex_unlock(&nna_priv->mutex);

	dma_buf_param->phy_addr = nna_buf->phy_addr;
#if NNA_DEBUG
	NNA_DBG("fd:%d, phy_addr:%zx, dma_buf:%p, dma_buf_attach:%p, "
		"sg_table:%p, nents:%d, pid:%d\n",
		nna_buf->fd,
		nna_buf->phy_addr,
		nna_buf->dma_buf,
		nna_buf->attachment,
		nna_buf->sgt,
		nna_buf->sgt->nents,
		nna_buf->p_id);
#endif
	return 0;

cleanup_attachment:
	dma_buf_detach(nna_buf->dma_buf, nna_buf->attachment);
cleanup_dma_buf:
	dma_buf_put(nna_buf->dma_buf);
cleanup_buf:
	kfree(nna_buf);
	return ret;
}

/* Helper function to clean up DMA buffer resources */
static void nna_cleanup_dma_buf(struct nna_dma_buf *nna_buf)
{
	if (!IS_ERR_OR_NULL(nna_buf->dma_buf)) {
		if (!IS_ERR_OR_NULL(nna_buf->attachment)) {
			if (!IS_ERR_OR_NULL(nna_buf->sgt)) {
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 0))
				dma_buf_unmap_attachment_unlocked(nna_buf->attachment,
								  nna_buf->sgt,
								  DMA_BIDIRECTIONAL);
#else
				dma_buf_unmap_attachment(nna_buf->attachment,
							 nna_buf->sgt,
							 DMA_BIDIRECTIONAL);
#endif
			}
			dma_buf_detach(nna_buf->dma_buf, nna_buf->attachment);
		}
		dma_buf_put(nna_buf->dma_buf);
	}
}

static int nna_unmap_dma_fd(struct nna_dma_buf_param *dma_buf_param)
{
	struct nna_dma_buf *nna_buf = NULL;
	unsigned int find_nna_dma_buf = 0;

	mutex_lock(&nna_priv->mutex);
	list_for_each_entry(nna_buf, &nna_priv->list, i_list) {
		if (nna_buf->fd == dma_buf_param->fd && nna_buf->p_id == current->tgid) {
			find_nna_dma_buf = 1;
			break;
		}
	}
	if (!find_nna_dma_buf) {
		NNA_ERR("nna_dma_buf invalid, dma_fd %d, pid %d\n", dma_buf_param->fd, current->tgid);
		mutex_unlock(&nna_priv->mutex);
		return -1;
	}
#if NNA_DEBUG
	NNA_DBG("free: fd:%d, phy_addr:%x, dma_buf:%p, dma_buf_attach:%p, "
		"sg_table:%p nets:%d, pid:%d\n",
		nna_buf->fd,
		nna_buf->phy_addr,
		nna_buf->dma_buf,
		nna_buf->attachment,
		nna_buf->sgt,
		nna_buf->sgt->nents,
		nna_buf->p_id);
#endif
	nna_cleanup_dma_buf(nna_buf);
	list_del(&nna_buf->i_list);
	kfree(nna_buf);
	mutex_unlock(&nna_priv->mutex);
	return 0;
}

static long nna_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
{
	int ret = 0;
	s32 restime = 0;
	struct nna_dma_buf_param dma_buf_param;
	struct nna_dma_sync_param dma_sync_param;
	struct nna_dma_writel dma_writel;

	switch (cmd) {
	case NNA_CMD_IRQ_WAIT:
	{
#if NNA_DEBUG
		NNA_DBG("------irq_arg = 0x%x------\n", arg);
#endif
		restime = wait_event_timeout(nna_priv->nna_queue,
					    (nna_priv->nna_irq_status & arg),
					    msecs_to_jiffies(TIMEOUT_MS));
		if (restime <= 0) {
			NNA_ERR("wait status timeout arg 0x%lx, status 0x%x\n",
				arg, nna_priv->nna_irq_status);
			ret = EFAULT;
			nna_priv->nna_irq_status = 0;
		} else {
			ret = nna_priv->nna_irq_status;
			nna_priv->nna_irq_status = 0;
		}
		break;
	}
	case NNA_CMD_RESET_NNA:
	{
		reset_control_assert(nna_priv->clk_rst);
		reset_control_deassert(nna_priv->clk_rst);
		break;
	}
	case NNA_CMD_MAP_DMA_FD:
	{
		if (copy_from_user(&dma_buf_param, (void __user *)arg,
				   sizeof(struct nna_dma_buf_param))) {
			NNA_ERR("NNA_CMD_MAP_DMA_FD copy_from_user failed\n");
			ret = -EFAULT;
			break;
		}
		if (nna_mmap_dma_fd(&dma_buf_param)) {
			NNA_ERR("nna_mmap_dma_fd failed\n");
			ret = -EFAULT;
			break;
		}
		if (copy_to_user((void __user *)arg, &dma_buf_param,
				 sizeof(struct nna_dma_buf_param))) {
			NNA_ERR("NNA_CMD_MAP_DMA_FD copy_to_user failed\n");
			ret = -EFAULT;
			nna_unmap_dma_fd(&dma_buf_param);
			break;
		}
		ret = 0;
		break;
	}
	case NNA_CMD_UNMAP_DMA_FD:
	{
		if (copy_from_user(&dma_buf_param, (void __user *)arg,
				   sizeof(struct nna_dma_buf_param))) {
			NNA_ERR("NNA_CMD_UNMAP_DMA_FD copy_from_user failed\n");
			ret = -EFAULT;
			break;
		}
		if (nna_unmap_dma_fd(&dma_buf_param)) {
			NNA_ERR("nna_unmap_dma_fd failed\n");
			ret = -EFAULT;
		}
		break;
	}
	case NNA_CMD_DMA_SYNC:
	{
		if (copy_from_user(&dma_sync_param, (void __user *)arg,
				   sizeof(struct nna_dma_sync_param))) {
			NNA_ERR("NNA_CMD_DMA_SYNC copy_from_user failed\n");
			ret = -EFAULT;
			break;
		}
		if (dma_sync_param.dir == 1) {
			dma_sync_single_for_device(nna_priv->platform_dev, dma_sync_param.phy_addr,
						   dma_sync_param.size, DMA_TO_DEVICE);
		} else if (dma_sync_param.dir == 0) {
			dma_sync_single_for_cpu(nna_priv->platform_dev, dma_sync_param.phy_addr,
						dma_sync_param.size, DMA_FROM_DEVICE);
		} else {
			ret = -EFAULT;
		}
		break;
	}
	case NNA_CMD_GET_FREQ:
	{
		unsigned int freq_reg;
		freq_reg = clk_get_rate(nna_priv->clk);
		ret = freq_reg;
		break;
	}
	case NNA_CMD_GET_LOCK:
	{
#if NNA_DEBUG
		NNA_DBG("------%s[%d-%d] get lock------\n", current->comm, task_tgid_vnr(current), task_pid_vnr(current));
#endif
		mutex_lock(&nna_priv->lock);
#if NNA_DEBUG
		NNA_DBG("------%s[%d-%d] locked------\n", current->comm, task_tgid_vnr(current), task_pid_vnr(current));
#endif
		break;
	}
	case NNA_CMD_RELEASE_LOCK:
	{
		mutex_unlock(&nna_priv->lock);
#if NNA_DEBUG
		NNA_DBG("------%s[%d-%d] unlocked------\n", current->comm, task_tgid_vnr(current), task_pid_vnr(current));
#endif
		break;
	}
	case NNA_CMD_READL:
	{
		uint32_t reg = (uint32_t)arg;
		ret = readl(nna_priv->io + reg);
		break;
	}
	case NNA_CMD_WRITEL:
	{
		if (copy_from_user(&dma_writel, (void __user *)arg,
					sizeof(struct nna_dma_writel))) {
			NNA_ERR("NNA_CMD_WRITEL copy_from_user failed\n");
			ret = EFAULT;
			break;
		}
		writel(dma_writel.val, nna_priv->io + dma_writel.reg);
		break;
	}
	default:
		ret = -EINVAL;
		NNA_ERR("ioctrl cmd invalid %u\n", cmd);
		break;
	}

	return ret;
}

static int nna_mmap(struct file *filp, struct vm_area_struct *vma)
{
	unsigned long temp_pfn;

	if (vma->vm_end - vma->vm_start == 0) {
		NNA_WARN("vma->vm_end is equal vma->vm_start: %lx\n", vma->vm_start);
		return 0;
	}
	if (vma->vm_pgoff > (~0UL >> PAGE_SHIFT)) {
		NNA_WARN("the vma->vm_pgoff is %lx,it is large than the largest page number\n",
			 vma->vm_pgoff);
		return -EINVAL;
	}

	temp_pfn = nna_priv->io_start >> 12;

	/* Set reserved and I/O flag for the area. */
#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 25))
	vm_flags_set(vma, VM_IO);
#else
	vma->vm_flags |= /* VM_RESERVED | */VM_IO;
#endif
	/* Select uncached access. */
	vma->vm_page_prot = pgprot_noncached(vma->vm_page_prot);

	if (io_remap_pfn_range(vma, vma->vm_start, temp_pfn, vma->vm_end - vma->vm_start,
			       vma->vm_page_prot)) {
		NNA_ERR("io_remap_pfn_range failed\n");
		return -EAGAIN;
	}

	return 0;
}

#if IS_ENABLED(CONFIG_ARCH_SUN60IW3)
static int nna_get_clk(struct device *dev)
{
	nna_priv->clk = devm_clk_get(dev, "npu");
	if (IS_ERR_OR_NULL(nna_priv->clk)) {
		NNA_ERR("Fail to get clock npu\n");
		return -1;
	}
	nna_priv->clk_bus = devm_clk_get(dev, "bus_npu");
	if (IS_ERR_OR_NULL(nna_priv->clk_bus)) {
		NNA_ERR("Fail to get clock bus_npu\n");
		return -1;
	}
	nna_priv->clk_mbus = devm_clk_get(dev, "mbus_npu");
	if (IS_ERR_OR_NULL(nna_priv->clk_mbus)) {
		NNA_ERR("Fail to get clock mbus_npu\n");
		return -1;
	}
	nna_priv->clk_pll = devm_clk_get(dev, "pll_npu");
	if (IS_ERR_OR_NULL(nna_priv->clk_pll)) {
		NNA_ERR("Fail to get clock pll_npu\n");
		return -1;
	}
	nna_priv->clk_ahb_bus = devm_clk_get(dev, "npu_ahb_bus");
	if (IS_ERR_OR_NULL(nna_priv->clk_ahb_bus)) {
		NNA_ERR("Fail to get clock clk_ahb_bus\n");
		return -1;
	}
	nna_priv->clk_rst = devm_reset_control_get_optional(dev, "npu_rst");
	if (IS_ERR_OR_NULL(nna_priv->clk_rst)) {
		NNA_ERR("fail to get rst\n");
		return -1;
	}
	nna_priv->clk_axi_rst = devm_reset_control_get_optional(dev, "npu_axi_rst");
	if (IS_ERR_OR_NULL(nna_priv->clk_axi_rst)) {
		NNA_ERR("fail to get axi_rst\n");
		return -1;
	}
	nna_priv->clk_ahb_rst = devm_reset_control_get_optional(dev, "npu_ahb_rst");
	if (IS_ERR_OR_NULL(nna_priv->clk_ahb_rst)) {
		NNA_ERR("fail to get ahb_rst\n");
		return -1;
	}
	nna_priv->clk_sram_rst = devm_reset_control_get_optional(dev, "npu_sram_rst");
	if (IS_ERR_OR_NULL(nna_priv->clk_sram_rst)) {
		NNA_ERR("fail to get ahb_rst\n");
		return -1;
	}
	return 0;
}

static int nna_clk_init(void)
{
	int ret = 0;
	if (reset_control_reset(nna_priv->clk_rst)) {
		NNA_ERR("clk_rst control deassert  failed!\n");
		ret = -EINVAL;
	}
	if (reset_control_reset(nna_priv->clk_axi_rst)) {
		NNA_ERR("clk_axi_rst control deassert  failed!\n");
		ret = -EINVAL;
	}
	if (reset_control_reset(nna_priv->clk_ahb_rst)) {
		NNA_ERR("clk_ahb_rst control deassert  failed!\n");
		ret = -EINVAL;
	}
	if (reset_control_reset(nna_priv->clk_sram_rst)) {
		NNA_ERR("clk_sram_rst control deassert  failed!\n");
		ret = -EINVAL;
	}
	if (nna_priv->clk) {
		if (clk_prepare_enable(nna_priv->clk)) {
			NNA_ERR("enable npu clock failed!\n");
			ret = -EINVAL;
		}
	}
	if (nna_priv->clk_bus) {
		if (clk_prepare_enable(nna_priv->clk_bus)) {
			NNA_ERR("enable npu bus clock failed!\n");
			ret = -EINVAL;
		}
	}
	if (nna_priv->clk_mbus) {
		if (clk_prepare_enable(nna_priv->clk_mbus)) {
			NNA_ERR("enable npu mbus clock failed!\n");
			ret = -EINVAL;
		}
	}
	if (nna_priv->clk_pll) {
		if (clk_prepare_enable(nna_priv->clk_pll)) {
			NNA_ERR("enable npu pll clock failed!\n");
			ret = -EINVAL;
		}
	}
	if (nna_priv->clk_ahb_bus) {
		if (clk_prepare_enable(nna_priv->clk_ahb_bus)) {
			NNA_ERR("enable npu ahb bus clock failed!\n");
			ret = -EINVAL;
		}
	}
	return ret;
}

static int nna_clk_uninit(void)
{
	clk_disable_unprepare(nna_priv->clk);
	clk_disable_unprepare(nna_priv->clk_bus);
	clk_disable_unprepare(nna_priv->clk_mbus);
	clk_disable_unprepare(nna_priv->clk_pll);
	clk_disable_unprepare(nna_priv->clk_ahb_bus);
	reset_control_assert(nna_priv->clk_rst);
	reset_control_assert(nna_priv->clk_axi_rst);
	reset_control_assert(nna_priv->clk_ahb_rst);
	reset_control_assert(nna_priv->clk_sram_rst);
	return 0;
}
#else
static int nna_get_clk(struct device *dev)
{
	/* Get clock resources */
	nna_priv->clk = devm_clk_get(dev, "npu");
	if (IS_ERR_OR_NULL(nna_priv->clk)) {
		NNA_ERR("Fail to get clock npu\n");
		return -1;
	}
	nna_priv->clk_bus = devm_clk_get(dev, "bus_npu");
	if (IS_ERR_OR_NULL(nna_priv->clk_bus)) {
		NNA_ERR("Fail to get clock bus_npu\n");
		return -1;
	}
	nna_priv->clk_mbus = devm_clk_get(dev, "mbus_npu");
	if (IS_ERR_OR_NULL(nna_priv->clk_mbus)) {
		NNA_ERR("Fail to get clock mbus_npu\n");
		return -1;
	}
	nna_priv->clk_pll = devm_clk_get(dev, "pll_npu");
	if (IS_ERR_OR_NULL(nna_priv->clk_pll)) {
		NNA_ERR("Fail to get clock pll_npu\n");
		return -1;
	}
	nna_priv->clk_rst = devm_reset_control_get_optional(dev, NULL);
	if (IS_ERR_OR_NULL(nna_priv->clk_rst)) {
		NNA_ERR("fail to get rst\n");
		return -1;
	}
	return 0;
}

static int nna_clk_init(void)
{
	int ret = 0;

	if (reset_control_reset(nna_priv->clk_rst)) {
		NNA_ERR("reset control deassert failed!\n");
		ret = -EINVAL;
	}

	if (nna_priv->clk) {
		if (clk_prepare_enable(nna_priv->clk)) {
			NNA_ERR("enable npu clock failed!\n");
			ret = -EINVAL;
		}
	}

	if (nna_priv->clk_bus) {
		if (clk_prepare_enable(nna_priv->clk_bus)) {
			NNA_ERR("enable npu bus clock failed!\n");
			ret = -EINVAL;
		}
	}

	if (nna_priv->clk_mbus) {
		if (clk_prepare_enable(nna_priv->clk_mbus)) {
			NNA_ERR("enable npu mbus clock failed!\n");
			ret = -EINVAL;
		}
	}

	if (nna_priv->clk_pll) {
		if (clk_prepare_enable(nna_priv->clk_pll)) {
			NNA_ERR("enable npu pll clock failed!\n");
			ret = -EINVAL;
		}
	}

	return ret;
}

static int nna_clk_uninit(void)
{
	clk_disable_unprepare(nna_priv->clk);
	clk_disable_unprepare(nna_priv->clk_bus);
	clk_disable_unprepare(nna_priv->clk_mbus);
	clk_disable_unprepare(nna_priv->clk_pll);
	reset_control_assert(nna_priv->clk_rst);
	return 0;
}
#endif

int nna_clk_set_freq(unsigned long reg)
{
	int ret = 0;

	NNA_INFO("want to set clk freq:%ld\n", reg);

	if (reg > NNA_CLOCK_1200M) {
		NNA_ERR("freq set too high:%lu\n", reg);
		return -EFAULT;
	}

	NNA_INFO("old clk freq:%ld\n", clk_get_rate(nna_priv->clk));

	/* Set parent clock */
	if (clk_set_parent(nna_priv->clk, nna_priv->clk_pll)) {
		NNA_ERR("clk_set_parent() failed!\n");
		ret = -EFAULT;
	}

	/* Set main clock frequency */
	if (clk_set_rate(nna_priv->clk, reg)) {
		NNA_ERR("clk_set_rate for main clock failed, freq:%lu\n", reg);
		ret = -EFAULT;
	}

	NNA_INFO("new clk freq:%ld\n", clk_get_rate(nna_priv->clk));
	return ret;
}

unsigned long nna_clk_get_freq(void)
{
	unsigned long freq_reg;
	freq_reg = clk_get_rate(nna_priv->clk);
	return freq_reg;
}

/*
* @brief Driven by the NPU itself to control the NPU PPU functions,
		since the NPU does not have separate power supply and the PPU lacks switch functionality.
* */
#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
static int pm_enable(void)
{
	void __iomem *pm;
	pm = (void __iomem *)(ioremap(NNA_PPU_RESET, sizeof(u32)));
	writel(0x00010001, pm);
	iounmap(pm);
	pm = (void __iomem *)(ioremap(NNA_PPU_NPU + NNA_PD_CLK_GATE_REG, sizeof(u32)));
	writel(0x00000001, pm);
	iounmap(pm);
	pm = (void __iomem *)(ioremap(NNA_PPU_NPU + NNA_PD_RSTN_REG, sizeof(u32)));
	writel(0x00000001, pm);
	iounmap(pm);
	return 0;
}

static int pm_disable(void)
{
	void __iomem *pm;
	pm = (void __iomem *)(ioremap(NNA_PPU_RESET, sizeof(u32)));
	writel(0x00010001, pm);
	iounmap(pm);
	pm = (void __iomem *)(ioremap(NNA_PPU_NPU + NNA_PD_CLK_GATE_REG, sizeof(u32)));
	writel(0x00000000, pm);
	iounmap(pm);
	pm = (void __iomem *)(ioremap(NNA_PPU_NPU + NNA_PD_RSTN_REG, sizeof(u32)));
	writel(0x00000000, pm);
	iounmap(pm);
	return 0;
}
#endif

#if IS_ENABLED(CONFIG_ARCH_SUN252IW3)
static int pm_enable(void)
{
	void __iomem *pm;
	pm = (void __iomem *)(ioremap(NNA_PPU_RESET, sizeof(u32)));
	writel(0x00010001, pm);
	iounmap(pm);
	pm = (void __iomem *)(ioremap(NNA_PPU_NPU, sizeof(u32)));
	writel(0x80000000, pm);
	iounmap(pm);
	return 0;
}

static int pm_disable(void)
{
	void __iomem *pm;
	pm = (void __iomem *)(ioremap(NNA_PPU_RESET, sizeof(u32)));
	writel(0x00000000, pm);
	iounmap(pm);
	pm = (void __iomem *)(ioremap(NNA_PPU_NPU, sizeof(u32)));
	writel(0x00000000, pm);
	iounmap(pm);
	return 0;
}
#endif

#if IS_ENABLED(CONFIG_ARCH_SUN60IW3)
static int set_nna_power_clk(struct device *dev, uint32_t status)
{
	switch (status) {
	case CLK_ON:
		if (nna_clk_init() != 0)
			NNA_ERR("Failed to init npu clk!\n");
		break;
	case CLK_OFF:
		nna_clk_uninit();
		break;
	default:
		NNA_INFO("Unsupport clk status");
		break;
	}
	return 0;
}
#else
static int set_nna_power_clk(struct device *dev, uint32_t status)
{
	switch (status) {
	case CLK_ON:
		if (nna_clk_init() != 0)
			NNA_ERR("Failed to init npu clk!\n");
		pm_enable();
		break;
	case CLK_OFF:
		pm_disable();
		nna_clk_uninit();
		break;
	default:
		NNA_ERR("Unsupport clk status");
		break;
	}
	return 0;
}
#endif

static int nna_open(struct inode *inode, struct file *file)
{
	int ret = 0;

	mutex_lock(&nna_priv->mutex);
	if (nna_priv->refs_count > 0) {
#if NNA_DEBUG
		NNA_DBG("open device refs_count:%d", nna_priv->refs_count);
#endif
		nna_priv->refs_count++;
		mutex_unlock(&nna_priv->mutex);
		return 0;
	}
#if NNA_DEBUG
	NNA_DBG("nna_open irqnum = %d\n", nna_priv->irq);
#endif
	INIT_LIST_HEAD(&nna_priv->list);
	nna_priv->refs_count++;
	mutex_unlock(&nna_priv->mutex);
	return ret;
}

static int nna_release(struct inode *inode, struct file *file)
{
	struct list_head *pos, *q;
	struct nna_dma_buf *nna_buf;

	mutex_lock(&nna_priv->mutex);
	if (nna_priv->refs_count > 1) {
		nna_priv->refs_count--;
#if NNA_DEBUG
		NNA_DBG("close device refs_count:%d", nna_priv->refs_count);
#endif
		mutex_unlock(&nna_priv->mutex);
		mutex_unlock(&nna_priv->lock);
		return 0;
	}
#if NNA_DEBUG
	NNA_DBG("nna_release irqnum = %d\n", nna_priv->irq);
#endif
	/* Clean up DMA buffers not belonging to current process */
	list_for_each_safe(pos, q, &nna_priv->list) {
		nna_buf = list_entry(pos, struct nna_dma_buf, i_list);
		if (nna_buf->p_id == current->tgid)
			continue;
		nna_cleanup_dma_buf(nna_buf);
		list_del(&nna_buf->i_list);
		kfree(nna_buf);
	}

	nna_priv->refs_count--;
	mutex_unlock(&nna_priv->mutex);
	mutex_unlock(&nna_priv->lock);
	return 0;
}

static const struct file_operations nna_fops = {
	.owner = THIS_MODULE,
	.open = nna_open,
	.release = nna_release,
	.mmap = nna_mmap,
	.unlocked_ioctl = nna_ioctl,
};

static struct attribute *nna_attributes[] = {
	/* &dev_attr_debug.attr, */
	/* &dev_attr_func_runtime.attr, */
	NULL
};

static struct attribute_group nna_attribute_group = {
	.name = "attr",
	.attrs = nna_attributes
};

static int nna_init(nna_context *devp)
{
	if (alloc_chrdev_region(&devp->devid, 0, 1, "nna_chrdev")) {
		NNA_ERR("alloc_chrdev_region failed\n");
		return -1;
	}

	devp->nna_cdev = cdev_alloc();
	if (devp->nna_cdev == NULL) {
		NNA_ERR("cdev_alloc failed\n");
		return -1;
	}
	cdev_init(devp->nna_cdev, &nna_fops);
	devp->nna_cdev->owner = THIS_MODULE;
	if (cdev_add(devp->nna_cdev, devp->devid, 1)) {
		NNA_ERR("major number %d but add failed\n", MAJOR(devp->devid));
		goto err1;
	}

	devp->nna_class = class_create("nna");
	if (IS_ERR_OR_NULL(devp->nna_class)) {
		NNA_ERR("class_create failed\n");
		goto err2;
	}

	devp->nna_dev = device_create(devp->nna_class, NULL, devp->devid, NULL, "nna");
	if (IS_ERR_OR_NULL(devp->nna_dev)) {
		NNA_ERR("device_create failed\n");
		goto err3;
	}

	if (sysfs_create_group(&devp->nna_dev->kobj, &nna_attribute_group) < 0) {
		NNA_ERR("sysfs_create_file fail!\n");
		goto err4;
	}

	nna_debug_create_fs();

	return 0;

err4:
	device_destroy(devp->nna_class, devp->devid);
err3:
	class_destroy(devp->nna_class);
err2:
	cdev_del(devp->nna_cdev);
err1:
	unregister_chrdev_region(devp->devid, 1);
	return -1;
}

static int nna_exit(nna_context *devp)
{
	sysfs_remove_group(&devp->nna_dev->kobj, &nna_attribute_group);
	if (!IS_ERR_OR_NULL(devp->nna_dev))
		device_destroy(devp->nna_class, devp->devid);
	if (!IS_ERR_OR_NULL(devp->nna_class))
		class_destroy(devp->nna_class);
	cdev_del(devp->nna_cdev);
	unregister_chrdev_region(devp->devid, 1);

	nna_debug_destroy_fs();

	return 0;
}

static int nna_probe(struct platform_device *pdev)
{
	int ret = 0;
	struct device *dev = &pdev->dev;
	struct device_node *node = pdev->dev.of_node;
	struct resource res;

	NNA_INFO("start nna_probe\n");

	/* Allocate and initialize device context */
	if (nna_priv) {
		NNA_ERR("device already initialized\n");
		return -EAGAIN;
	}

	nna_priv = devm_kzalloc(dev, sizeof(*nna_priv), GFP_KERNEL);
	if (IS_ERR_OR_NULL(nna_priv)) {
		NNA_ERR("malloc mem for nna device err!\n");
		return -ENOMEM;
	}

	nna_priv->platform_dev = dev;

	/* Initialize character device */
	if (nna_init(nna_priv) != 0) {
		NNA_ERR("nna init failed!\n");
		goto exit;
	}

	/* Map I/O memory */
	nna_priv->io = devm_platform_ioremap_resource(pdev, 0);
	if (IS_ERR_OR_NULL(nna_priv->io)) {
		NNA_ERR("failed to get npu base addr\n");
		ret = PTR_ERR(nna_priv->io);
		goto exit;
	}

	/* Get I/O resource start address */
	ret = of_address_to_resource(node, 0, &res);
	if (ret) {
		NNA_ERR("parse device node resource failed\n");
		goto exit;
	}
	nna_priv->io_start = res.start;

	ret = nna_get_clk(dev);
	if (ret < 0) {
		NNA_ERR("nna_get_clk failed\n");
		goto exit;
	}

	/* Initialize synchronization primitives before using them */
	mutex_init(&nna_priv->mutex);
	mutex_init(&nna_priv->lock);
	init_waitqueue_head(&nna_priv->nna_queue);

	/* Initialize device state */
	nna_priv->nna_irq_status = 0;
	nna_priv->refs_count = 0;

	/* Enable power and clocks */
	ret = set_nna_power_clk(dev, CLK_ON);
	if (ret) {
		NNA_ERR("Failed to enable power and clocks\n");
		goto exit;
	}

	/* Get operating frequency from device tree */
	ret = of_property_read_u32_index(pdev->dev.of_node, "operating-points", 0, &nna_priv->set_freq);
	if (ret) {
		NNA_WARN("Get NPU Freq FAIL, using default\n");
		nna_priv->set_freq = NNA_CLOCK_600M; /* Default frequency */
	}

	/* Set clock frequency */
	ret = nna_clk_set_freq(nna_priv->set_freq);
	if (ret) {
		NNA_ERR("failed to set clk freq\n");
		goto exit;
	}

	/* Get and request IRQ */
	nna_priv->irq = platform_get_irq(pdev, 0);
	if (nna_priv->irq < 0) {
		NNA_ERR("failed to get irq resource\n");
		ret = nna_priv->irq;
		goto exit;
	}
	NNA_INFO("vipcore irq number is %d", nna_priv->irq);

	ret = devm_request_irq(dev, nna_priv->irq, nna_hard_interrupt, 0,
					dev_name(dev), &nna_priv->devid);
	if (ret) {
		NNA_ERR("failed to request irq resource\n");
		goto exit;
	}

#if IS_ENABLED(CONFIG_ARCH_SUN252IW1)
	NNA_INFO("AWNN driver version 1.0.0.2-AW-2025-12-12\n");
#else
	NNA_INFO("AWNN driver version 2.0.0.2-AW-2025-11-24\n");
#endif

	return ret;

exit:
	set_nna_power_clk(dev, CLK_OFF);

	mutex_destroy(&nna_priv->lock);
	mutex_destroy(&nna_priv->mutex);

	nna_exit(nna_priv);

	if (nna_priv->io != NULL)
		iounmap(nna_priv->io);
	if (nna_priv != NULL)
		devm_kfree(dev, nna_priv);

	return ret;
}

static int nna_remove(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;

	if (!nna_priv) {
		NNA_ERR("nna_priv is NULL in remove\n");
		return 0;
	}

	NNA_INFO("nna_remove\n");

	/* First disable interrupts */
	if (nna_priv->irq > 0) {
		devm_free_irq(dev, nna_priv->irq, &nna_priv->devid);
	}

	/* Disable power and clocks */
	set_nna_power_clk(dev, CLK_OFF);

	if (nna_priv->io != NULL)
		iounmap(nna_priv->io);
	if (nna_priv != NULL)
		devm_kfree(dev, nna_priv);

	/* Clean up driver resources */
	nna_exit(nna_priv);

	/* Destroy synchronization primitives */
	mutex_destroy(&nna_priv->lock);
	mutex_destroy(&nna_priv->mutex);

	return 0;
}

static int nna_suspend(struct platform_device *pdev, pm_message_t state)
{
	struct device *dev = &pdev->dev;
	mutex_lock(&nna_priv->mutex);
	set_nna_power_clk(dev, CLK_OFF);
	mutex_unlock(&nna_priv->mutex);
	NNA_INFO("nna_suspend\n");
	enable_irq_wake(nna_priv->irq);
	return 0;
}

static int nna_resume(struct platform_device *pdev)
{
	struct device *dev = &pdev->dev;
	mutex_lock(&nna_priv->mutex);
	set_nna_power_clk(dev, CLK_ON);
	mutex_unlock(&nna_priv->mutex);
	NNA_INFO("nna_resume\n");
	disable_irq_wake(nna_priv->irq);
	return 0;
}

static const struct of_device_id sunxi_nna_match[] = {
	{.compatible = "allwinner,nna",},
	{},
};

static struct platform_driver nna_driver = {
	.probe	 = nna_probe,
	.remove  = nna_remove,
	.suspend = nna_suspend,
	.resume  = nna_resume,
	.driver  = {
		.name  = "nna",
		.owner = THIS_MODULE,
		.of_match_table = sunxi_nna_match,
	},
};

int __init nna_module_init(void)
{
	int ret;

	NNA_INFO("nna module init\n");
	ret = platform_driver_register(&nna_driver);

	return ret;
}

static void __exit nna_module_exit(void)
{
	NNA_INFO("nna_module_exit\n");
	platform_driver_unregister(&nna_driver);
}

module_init(nna_module_init);
module_exit(nna_module_exit);

MODULE_AUTHOR("czh@allwinnertech.com");
MODULE_LICENSE("GPL");
MODULE_VERSION("0.0.2");
MODULE_DESCRIPTION("aw nna sunxi driver");
