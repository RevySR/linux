// SPDX-License-Identifier: GPL-2.0-or-later
#ifndef _VEP100_H_
#define _VEP100_H_
#include "vep100_reg.h"
#include "../sunxi_vep.h"
#include "../common/vep_utils.h"

enum {
	VEP_IRQ_STATE_FE_FINISH = 0x1 << 16,
	VEP_IRQ_STATE_FE_RCQ_ACCEPT_FINISH = 0x1 << 20,
	VEP_IRQ_STATE_BE_FINISH = 0x1 << 0,
	VEP_IRQ_STATE_BE_RCQ_ACCEPT_FINISH = 0x1 << 4,
	VEP_IRQ_STATE_FE_MASK = VEP_IRQ_STATE_FE_FINISH | VEP_IRQ_STATE_FE_RCQ_ACCEPT_FINISH,
	VEP_IRQ_STATE_BE_MASK = VEP_IRQ_STATE_BE_FINISH | VEP_IRQ_STATE_BE_RCQ_ACCEPT_FINISH,
};

void vep_dev_set_reg_base(void __iomem *reg_base, struct vep_mapped_buf *mapbuf_base, bool rcq_en);
void vep_dev_exit(void);
u32 vep_dev_get_ip_version(void);
void vep_dev_debug_reg(void);
void vep_dev_set_fb(struct init_para_vep *para);
void vep_start_process(bool be_en, bool rcq_en, bool start_mode, int src_w, int src_h);
struct vep_reg *vep_dev_get_reg_base(bool rcq_en);
void vep_fe_setenv(struct vep_mem **flag_buf, struct vep_mem **mv_buf);
void vep_fe_set_statwb(u64 wb_addr);
u32 check_irq_finish_status(vep_domain_t domain);
u32 check_irq_status(void);
void clear_irq_status(vep_domain_t domain);
void vep_be_set_statwb(u64 wb_addr);
void vep_be_setenv(struct vep_mem *flag_buf, struct vep_mem *mv_buf,
			struct vep_mem **snrldr_buf, struct vep_mem **snrgrad_buf,
			struct vep_mem *lcemap_buf);

#endif /* #ifndef _VEP100_H_ */
