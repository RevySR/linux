// SPDX-License-Identifier: GPL-2.0
/* Copyright(c) 2024 Allwinner Technology Co.,Ltd. All rights reserved. */
#ifndef __SUNXI_SBI_H
#define __SUNXI_SBI_H

#if IS_ENABLED(CONFIG_AW_SBI)

#define SBI_EXT_SUNXI				0x54535251	/* Ext ID */

#define SBI_EXT_FUNC(fid)			(fid)		/* Func ID */
#define SBI_EXT_SUB(sub)			(sub)		/* Sub ID */

#define SBI_EXT_SUNXI_EFUSE_WRITE		SBI_EXT_FUNC(0x0)

#define SBI_EXT_SUNXI_JTAG_LOCKDOWN		SBI_EXT_FUNC(0x5)
#define SUNXI_JTAG_SET_LOCKDOWN			SBI_EXT_SUB(0x1)
#define SUNXI_JTAG_IS_LOCKDOWN			SBI_EXT_SUB(0x2)

#define SBI_EXT_SUNXI_DEAL_HDCP_KEY		SBI_EXT_FUNC(0x10)
#define SBI_EXT_SUNXI_INSTALL_HDCP_KEY		SBI_EXT_FUNC(0x11)

#define SBI_EXT_SUNXI_WAKEUP_SRC_SET		SBI_EXT_FUNC(0x22)
#define SBI_EXT_SUNXI_WAKEUP_SRC_CLR		SBI_EXT_FUNC(0x23)

#define SBI_EXT_SUNXI_LICENSE_CHECK		SBI_EXT_FUNC(0x50)
#define SUNXI_LICENSE_CHECK			SBI_EXT_SUB(0x1)
#define SUNXI_LICENSE_GET_STATUS		SBI_EXT_SUB(0x2)

#define SBI_EXT_SUNXI_SECURE_ALGO		SBI_EXT_FUNC(0x51)
#define SUNXI_SECURE_ALGO_EXEC			SBI_EXT_SUB(0x1)
#define SUNXI_SECURE_ALGO_QUERY		SBI_EXT_SUB(0x2)

/* Algorithm IDs */
#define SUNXI_ALGO_ID_BASE			0x0
#define SUNXI_ALGO_ID_HASH			0x1
#define SUNXI_ALGO_ID_ENCRYPT			0x2
#define SUNXI_ALGO_ID_DECRYPT			0x3
#define SUNXI_ALGO_ID_VERIFY			0x4
#define SUNXI_ALGO_ID_CUSTOM_START		0x100
#define SUNXI_ALGO_ID_CUSTOM_EISCal     		0x101
#define SUNXI_ALGO_ID_CUSTOM_EISCalMat2Vect		0x102

/* Algorithm data context for large data */
struct sunxi_algo_ctx {
	uint64_t input_phys;
	uint32_t input_len;
	uint64_t output_phys;
	uint32_t output_len;
	uint32_t algo_id;
	uint32_t flags;
};

struct sunxi_algo_info {
	uint32_t algo_id;
	uint32_t max_input_len;
	uint32_t max_output_len;
	uint32_t flags;
};

int sbi_efuse_write(phys_addr_t key_buf);
int sbi_sunxi_set_wakeup_source(u32 wakeup_irq, unsigned int on);
int sunxi_sbi_jtag_set_lockdown(void);
bool sunxi_sbi_jtag_is_lockdown(void);

#endif  /* CONFIG_AW_SBI */

#endif  /* __SUNXI_SBI_H */
