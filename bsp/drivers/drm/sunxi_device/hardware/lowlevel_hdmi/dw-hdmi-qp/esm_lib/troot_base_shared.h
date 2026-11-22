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

#ifndef _TROOT_BASE_SHARED_H_
#define _TROOT_BASE_SHARED_H_

#include "elliptic_types.h"
#include "elliptic_byte_packing.h"

/**
 * \file
 * \if HOSTLIB_DOC
 * \ingroup HostLib
 * \brief Definition for base firmware common definitions.
 * \endif
 */

/**
 * @{
 * \cond NOT_DEFINED_IN_DOXYGEN
 */
/* COOKIES used by TROOT ESM */
/* Identifies the base config section */
#define TROOT_CONFIG_COOKIE 0x9B8207E1
/* Identifies the start of HL data in the base config */
#define TROOT_CFG_BASEMEM_COOKIE 0x15F9DDFD
/* Identifies the base ext memory size and offet */
#define TROOT_CFG_BASEMEM_CFG_COOKIE 0xB298E407
/* Identifies the MB ext memory size and offet */
#define TROOT_CFG_BASEMEM_MB_COOKIE 0xC2BAD244
/* Identifies the GPIO ext memory size and offet */
#define TROOT_CFG_BASEMEM_GPIO_COOKIE 0x8A393398
/* Identifies the EXCEPTION ext memory size and offet */
#define TROOT_CFG_BASEMEM_EXPT_COOKIE 0x8EB285D7
/* Identifies the LOG ext memory size and offet */
#define TROOT_CFG_BASEMEM_LOG_COOKIE 0x3CA247A3
/* Identifies the SYSINFO ext memory size and offet */
#define TROOT_CFG_BASEMEM_SYS_COOKIE 0x03FB0E11
/* Identifies SRM data in the MB ext memory section */
#define TROOT_HDCPMGR_SRM_COOKIE 0xA14C2BA8
/* Identifies PAIRING data in ext memory */
#define TROOT_HDCPMGR_PAIR_COOKIE 0xB25EBAD0
/* Identifies CSM data in the MB ext memory section */
#define TROOT_HDCPMGR_CSM_COOKIE 0xC37149F8
/* Identifies the start of v2.2+ ESM Tx TOPOLOGY subsection */
#define TROOT_HDCPMGR_TOPO_COOKIE 0x7F62C68A
/* Identifies the start of v1.x external TOPOLOGY subsection */
#define TROOT_HDCPMGR_EXT_TOPO_COOKIE 0xD937EA64
/* Identifies the start of GPIO and HPI data in extern memory */
#define TROOT_GPIO_HPI_SETUP_COOKIE 0x74E21251
/* Identifies the start of Sysinfo data in extern memory */
#define TROOT_SYSINFO_TABLE_COOKIE 0x76030E43
/* Identifies the main header for the exception table in ext mem n*/
#define TROOT_EXCEPTION_MAIN_HEADER_COOKIE 0x2DB645AE
/* Identifies the application exception table header in ext mem */
#define TROOT_EXCEPTION_APPL_HEADER_COOKIE 0x8C603EA0
/* Identifies the start of the Secure Boot configuration data */
#define TROOT_SB_HOST_HEADER_COOKIE 0x5696A14E
/* Identifies the start of the Secure Store configuration data */
#define TROOT_SS_COOKIE_VALUE 0x4A829A13
/* Identifies the beginning of the HDCP mamager config data */
#define TROOT_HDCPMGR_COOKIE 0x921AF3E7
/* Identifies the beginning of the HDCP Rx app config data */
#define TROOT_HDCPRX_COOKIE 0x639A7C3E
/* Identifies the beginning of the HDCP Tx app config data */
#define TROOT_HDCPTX_COOKIE 0x32FE5AB1
/* Identifies the beginning of the HDCP Virtual Tx app config data */
#define TROOT_HDCPVTX_COOKIE 0x31CC7F31
/* Identifies the Secure Store data written during encryption */
#define TROOT_SS_COOKIE 0x782CF12A
/* Identifies the HDCP manager section of the sys info */
#define TROOT_HDCPMGR_CONFIG_ENTRY_COOKIE 0x742A51B0
/* Identifies the HDCP Tx App section of the sys info */
#define TROOT_HDCPTX_CONFIG_ENTRY_COOKIE 0x8DEDB542
/* Cookies in the firmware.le identifying the HDCP key sections */
#define TROOT_HDCPKEYS_COOKIE_LC 0xA58C4ABE
#define TROOT_HDCPKEYS_COOKIE_TX 0xB428BAC2
#define TROOT_HDCPKEYS_COOKIE_RX 0xF1DEB338
/* Base cookie for the locked data, each app GAID is or'ed with this
 * to create a unique app Cookie for the locaked data */
#define TROOT_LOCK_COOKIE_START 0xAA0000BB
/* Identifies the beginning of the Secure Auth app config data */
#define TROOT_SECURE_AUTH_COOKIE_VALUE 0xAA0000EE
/* Identifies ESM Access Latency Measurement results */
#define TROOT_ACCESS_LATENCY_COOKIE 0x34babe21

/* TROOT shared types. */
#define TROOT_SYS_STATE uint16_t
#define TROOT_PWR_STATE uint8_t
#define TROOT_FSM_STATE uint16_t
#define TROOT_APP_STATE uint16_t
#define TROOT_FSM_SESSION uint8_t
#define TROOT_FUNC uint16_t
#define TROOT_VALUE int32_t
#define TROOT_CMD_STATE TROOT_FSM_STATE
#define TROOT_APP_ID uint16_t
#define TROOT_VERSION_TYPE uint16_t
/**
 * \endcond
 * @}
 */

/**\if HOSTLIB_DOC
 * \addtogroup HostLib
 * \endif
 * @{
 */
/** Firmware define for the AUID */
typedef uint8_t tROOT_AUID;
/** @} */

/**
 * @{
 * \cond NOT_DEFINED_IN_DOXYGEN
 */
typedef uint16_t tROOT_GAID;
typedef uint8_t tROOT_IDX;
typedef uint32_t tROOT_COOKIE;
typedef uint8_t tROOT_SESSION;
typedef uint16_t tROOT_VERSION;
typedef uint16_t tROOT_TABLE_SIZE;

/* TROOT timing helper. */
#define TROOT_CONVERT_TIME_TO_TICKS(N, S) (((N) + (S / 2)) / (S))

/* Size GPIO and HPI masks. */
#define TROOT_GPIO_HPI_REG_BIT_SIZE 32
/* Maximum number of GPI registers, currently work with one register.
 * If modified, code MUST be reviewed and modified. */
#define TROOT_GPI_REG_MAX 1
/* Maximum number of GPO registers. */
#define TROOT_GPO_REG_MAX 4

#define TROOT_APP_SYSTEM_GAID ((tROOT_GAID)(0xff & (-1)))
#define TROOT_APP_SYSTEM_IDX ((tROOT_IDX)(-1))
#define TROOT_APP_SYSTEM_APPUID ((tROOT_AUID)(-1))

#define TROOT_MGR_AUID 12

/* AUID range. */
#define TROOT_APP_MIN_AUID_VALUE 0
#define TROOT_APP_MAX_AUID_VALUE 14

/* HPI commands. */
#define TROOT_MAIN_HPICMD_AUID_MASK 0x000f
#define TROOT_MAIN_HPICMD_INST_MASK 0x0003
#define TROOT_MAIN_HPICMD_W_MASK 0x0003
#define TROOT_MAIN_HPICMD_CMD_MASK 0x00ff

#define TROOT_MAIN_HPICMD_AUID_BIT_POS 12
#define TROOT_MAIN_HPICMD_INST_BIT_POS 10
#define TROOT_MAIN_HPICMD_W_BIT_POS 8
#define TROOT_MAIN_HPICMD_CMD_BIT_POS 0

#define TROOT_MAIN_HPICMD_AUID_UPPER_MASK (~(TROOT_MAIN_HPICMD_AUID_MASK << TROOT_MAIN_HPICMD_AUID_BIT_POS))
#define TROOT_MAIN_HPICMD_INST_UPPER_MASK (~(TROOT_MAIN_HPICMD_INST_MASK << TROOT_MAIN_HPICMD_INST_BIT_POS))
#define TROOT_MAIN_HPICMD_W_UPPER_MASK (~(TROOT_MAIN_HPICMD_W_MASK << TROOT_MAIN_HPICMD_W_BIT_POS))
#define TROOT_MAIN_HPICMD_CMD_UPPER_MASK (~(TROOT_MAIN_HPICMD_CMD_MASK << TROOT_MAIN_HPICMD_CMD_BIT_POS))

/* HPI FLAGS */
/* HLC_Power_Update bit field [ x x x x x x [PWRUP] [PWRDOWN] */
#define TROOT_HL_CMDFLAG_PWR_DOWN 1
#define TROOT_HL_CMDFLAG_PWR_UP 2

/* External command helpers. */
#define TROOT_MAIN_GET_HPICMD_AUID(__hpicmd__) \
	(((__hpicmd__) >> TROOT_MAIN_HPICMD_AUID_BIT_POS) & TROOT_MAIN_HPICMD_AUID_MASK)
#define TROOT_MAIN_GET_HPICMD_INST(__hpicmd__) \
	(((__hpicmd__) >> TROOT_MAIN_HPICMD_INST_BIT_POS) & TROOT_MAIN_HPICMD_INST_MASK)
#define TROOT_MAIN_GET_HPICMD_W(__hpicmd__) \
	(((__hpicmd__) >> TROOT_MAIN_HPICMD_W_BIT_POS) & TROOT_MAIN_HPICMD_W_MASK)
#define TROOT_MAIN_GET_HPICMD_CMD(__hpicmd__) \
	(((__hpicmd__) >> TROOT_MAIN_HPICMD_CMD_BIT_POS) & TROOT_MAIN_HPICMD_CMD_MASK)
#define TROOT_MAIN_SET_HPICMD_AUID(__hpicmd__, __auid__)                  \
	((__hpicmd__) = (((__hpicmd__) & TROOT_MAIN_HPICMD_AUID_UPPER_MASK) | \
					 (((__auid__) & TROOT_MAIN_HPICMD_AUID_MASK) << TROOT_MAIN_HPICMD_AUID_BIT_POS)))
#define TROOT_MAIN_SET_HPICMD_INST(__hpicmd__, __inst__)                  \
	((__hpicmd__) = (((__hpicmd__) & TROOT_MAIN_HPICMD_INST_UPPER_MASK) | \
					 (((__inst__) & TROOT_MAIN_HPICMD_INST_MASK) << TROOT_MAIN_HPICMD_INST_BIT_POS)))
#define TROOT_MAIN_SET_HPICMD_W(__hpicmd__, __w__)                     \
	((__hpicmd__) = (((__hpicmd__) & TROOT_MAIN_HPICMD_W_UPPER_MASK) | \
					 (((__w__) & TROOT_MAIN_HPICMD_W_MASK) << TROOT_MAIN_HPICMD_W_BIT_POS)))
#define TROOT_MAIN_SET_HPICMD_CMD(__hpicmd__, __cmd__)                   \
	((__hpicmd__) = (((__hpicmd__) & TROOT_MAIN_HPICMD_CMD_UPPER_MASK) | \
					 (((__cmd__) & TROOT_MAIN_HPICMD_CMD_MASK) << TROOT_MAIN_HPICMD_CMD_BIT_POS)))
#define TROOT_MAIN_SET_HPICMD_ALL(__hpicmd__, __cmd__, __w__, __auid__) \
	((__hpicmd__) = TROOT_MAIN_SET_HPICMD_AUID(__hpicmd__, __auid__) | \
		TROOT_MAIN_SET_HPICMD_INST(__hpicmd__, __auid__) | \
		TROOT_MAIN_SET_HPICMD_W(__hpicmd__, __w__) | \
		TROOT_MAIN_SET_HPICMD_CMD(__hpicmd__, __cmd__))

/* The following defines have been removed from the CAL griffin branch, not sure why */
#ifndef ELP_BYTE_GET
#define ELP_BYTE_GET(__x__, __y__) qp_elliptic_byte_get((__x__), (__y__))
#endif
#ifndef ELP_BYTE_PUT
#define ELP_BYTE_PUT(__x__, __y__, __z__) elliptic_byte_put((__x__), (__y__), (__z__))
#endif

/* Version MACROs */
#define TROOT_VERSION_GET_CLASS(__fw_version__) ((__fw_version__) & 0x000000ff)
#define TROOT_VERSION_GET_BASEVERSION(__fw_version__) (((__fw_version__) >> 16) & 0x0000ffff)

/* TROOT shared MACROS */
#define TROOT_READ_CONFIG(__pc__, __cfg_member__, __cast__)                      \
do {                                                                             \
	__cfg_member__ = ((__cast__)ELP_BYTE_GET(__pc__, sizeof((__cfg_member__)))); \
	__pc__ += sizeof((__cfg_member__));                                          \
} while (0);


#define TROOT_PUT_CONFIG(__pc__, __cfg_member__)                    \
do {                                                                \
	ELP_BYTE_PUT(__pc__, sizeof((__cfg_member__)), __cfg_member__); \
	__pc__ += sizeof(__cfg_member__);                               \
} while (0);

#define TROOT_CLEAR_BITS(__ctrl_word__, __base_mask__, __bit_pos__) \
	((__ctrl_word__) = ((__ctrl_word__) & (~((__base_mask__) << (__bit_pos__)))))
#define TROOT_WRITE_BITS(__ctrl_word__, __base_mask__, __bit_pos__, __val__) \
	((__ctrl_word__) = ((__ctrl_word__) | ((((__base_mask__) & (__val__)) << (__bit_pos__)))))
#define TROOT_CLEAR_AND_WRITE_BITS(__ctrl_word__, __base_mask__, __bit_pos__, __val__) \
	((__ctrl_word__) = (((__ctrl_word__) & (~((__base_mask__) << (__bit_pos__))))) |   \
					   ((((__base_mask__) & (__val__)) << (__bit_pos__))))
#define TROOT_READ_BITS(__ctrl_word__, __base_mask__, __bit_pos__) \
	((((__ctrl_word__) >> (__bit_pos__)) & (__base_mask__)))
#define TROOT_SET_MASK(__bit_pos__) (~(0xffffffff << (__bit_pos__)))
#define TROOT_SET_BASE_MASK(__mask__, __bit_pos__) ((__mask__) >> (__bit_pos__))

/* Exception Settings */
#define TROOT_EXCEPTION_EFLAG_MASK 0x000000ff
#define TROOT_EXCEPTION_EFLAG_BITPOS 23
#define TROOT_EXCEPTION_AUID_MASK 0x0000000f
#define TROOT_EXCEPTION_AUID_BITPOS 19
#define TROOT_EXCEPTION_LINENO_MASK 0x00003fff
#define TROOT_EXCEPTION_LINENO_BITPOS 5
#define TROOT_EXCEPTION_FILEID_MASK 0x0000000f
#define TROOT_EXCEPTION_FILEID_BITPOS 1
#define TROOT_EXCEPTION_TYPE_MASK 0x00000001
#define TROOT_EXCEPTION_TYPE_BITPOS 0
#define TROOT_EXCEPTION_SET_STAT0(__value__, __eflag__, __auid__, __lineno__, __fileid__, __type__) \
do {                                                                                                \
	(__value__) |= ((TROOT_EXCEPTION_EFLAG_MASK & (__eflag__)) << TROOT_EXCEPTION_EFLAG_BITPOS);    \
	(__value__) |= ((TROOT_EXCEPTION_AUID_MASK & (__auid__)) << TROOT_EXCEPTION_AUID_BITPOS);       \
	(__value__) |= ((TROOT_EXCEPTION_LINENO_MASK & (__lineno__)) << TROOT_EXCEPTION_LINENO_BITPOS); \
	(__value__) |= ((TROOT_EXCEPTION_FILEID_MASK & (__fileid__)) << TROOT_EXCEPTION_FILEID_BITPOS); \
	(__value__) |= (TROOT_EXCEPTION_TYPE_MASK & (__type__));                                        \
	(__value__) &= TROOT_SYSEXCEPT_MASK; \
} while (0);

#define TROOT_EXCEPTION_GET_EFLAG(__value__) \
	(((__value__) >> TROOT_EXCEPTION_EFLAG_BITPOS) & TROOT_EXCEPTION_EFLAG_MASK)
#define TROOT_EXCEPTION_GET_AUID(__value__) \
	(((__value__) >> TROOT_EXCEPTION_AUID_BITPOS) & TROOT_EXCEPTION_AUID_MASK)
#define TROOT_EXCEPTION_GET_LINENO(__value__) \
	(((__value__) >> TROOT_EXCEPTION_LINENO_BITPOS) & TROOT_EXCEPTION_LINENO_MASK)
#define TROOT_EXCEPTION_GET_FILEID(__value__) \
	(((__value__) >> TROOT_EXCEPTION_FILEID_BITPOS) & TROOT_EXCEPTION_FILEID_MASK)
#define TROOT_EXCEPTION_GET_TYPE(__value__) \
	(((__value__) >> TROOT_EXCEPTION_TYPE_BITPOS) & TROOT_EXCEPTION_TYPE_MASK)

/* TROOT shared MACROS */

#define TROOT_CTRLFLAG_READ(__flag__, __desc__) \
	TROOT_READ_BITS((__flag__), (__desc__##_MASK), (__desc__##_BITPOS))
#define TROOT_CTRLFLAG_WRITE(__flag__, __val__, __desc__) \
	TROOT_WRITE_BITS((__flag__), (__desc__##_MASK), (__desc__##_BITPOS), (__val__))
#define TROOT_CTRLFLAG_CWRITE(__flag__, __val__, __desc__) \
	TROOT_CLEAR_AND_WRITE_BITS((__flag__), (__desc__##_MASK), (__desc__##_BITPOS), (__val__))
#define TROOT_CTRLFLAG_CLEAR(__flag__, __desc__) \
	TROOT_CLEAR_BITS((__flag__), (__desc__##_MASK), (__desc__##_BITPOS))

#define TROOT_GPO_INFO(__flag__, __desc__) \
	((__flag__[((__desc__##_BITPOS) == 0) ? 0 : (__desc__##_BITPOS) / TROOT_GPIO_HPI_REG_BIT_SIZE] & (__desc__##_MASK)) >> (__desc__##_BITPOS))

/* Configuration control flag. */
#define TROOT_CONFIG_CTRLFLAG1_NO_MEMORY_DUMP_BITPOS 0
#define TROOT_CONFIG_CTRLFLAG1_NO_MEMORY_DUMP_WIDTH 1
#define TROOT_CONFIG_CTRLFLAG1_NO_MEMORY_DUMP_MASK TROOT_SET_MASK(TROOT_CONFIG_CTRLFLAG1_NO_MEMORY_DUMP_WIDTH)
#define TROOT_CONFIG_CTRLFLAG1_DISABLE_WD_BITPOS 1
#define TROOT_CONFIG_CTRLFLAG1_DISABLE_WD_WIDTH 1
#define TROOT_CONFIG_CTRLFLAG1_DISABLE_WD_MASK TROOT_SET_MASK(TROOT_CONFIG_CTRLFLAG1_DISABLE_WD_WIDTH)
#define TROOT_CONFIG_CTRLFLAG1_AUTO_RESEED_BITPOS 2
#define TROOT_CONFIG_CTRLFLAG1_AUTO_RESEED_WIDTH 16
#define TROOT_CONFIG_CTRLFLAG1_AUTO_RESEED_MASK TROOT_SET_MASK(TROOT_CONFIG_CTRLFLAG1_AUTO_RESEED_WIDTH)
#define TROOT_CONFIG_CTRLFLAG1_RESEED_NUM_NONCE_REQ_BITPOS 18
#define TROOT_CONFIG_CTRLFLAG1_RESEED_NUM_NONCE_REQ_WIDTH 2
#define TROOT_CONFIG_CTRLFLAG1_RESEED_NUM_NONCE_REQ_MASK TROOT_SET_MASK(TROOT_CONFIG_CTRLFLAG1_RESEED_NUM_NONCE_REQ_WIDTH)
#define TROOT_CONFIG_CTRLFLAG1_EXT_ADDR_PRESET_BITPOS 20
#define TROOT_CONFIG_CTRLFLAG1_EXT_ADDR_PRESET_WIDTH 1
#define TROOT_CONFIG_CTRLFLAG1_EXT_ADDR_PRESET_MASK TROOT_SET_MASK(TROOT_CONFIG_CTRLFLAG1_EXT_ADDR_PRESET_WIDTH)
#define TROOT_CONFIG_CTRLFLAG1_APPS_DYNAMIC_LOADING_BITPOS 21
#define TROOT_CONFIG_CTRLFLAG1_APPS_DYNAMIC_LOADING_WIDTH 1
#define TROOT_CONFIG_CTRLFLAG1_APPS_DYNAMIC_LOADING_MASK TROOT_SET_MASK(TROOT_CONFIG_CTRLFLAG1_APPS_DYNAMIC_LOADING_WIDTH)
#define TROOT_CONFIG_CTRLFLAG1_POLL_MULTIPLIER_BITPOS 22
#define TROOT_CONFIG_CTRLFLAG1_POLL_MULTIPLIER_WIDTH 1
#define TROOT_CONFIG_CTRLFLAG1_POLL_MULTIPLIER_MASK TROOT_SET_MASK(TROOT_CONFIG_CTRLFLAG1_POLL_MULTIPLIER_WIDTH)
#define TROOT_CONFIG_CTRLFLAG1_POLL_MULTIPLIER_LOG_BITPOS 23
#define TROOT_CONFIG_CTRLFLAG1_POLL_MULTIPLIER_LOG_WIDTH 1
#define TROOT_CONFIG_CTRLFLAG1_POLL_MULTIPLIER_LOG_MASK TROOT_SET_MASK(TROOT_CONFIG_CTRLFLAG1_POLL_MULTIPLIER_LOG_WIDTH)
#define TROOT_CONFIG_CTRLFLAG1_PWR_UPDATE_ENABLE_BITPOS 24
#define TROOT_CONFIG_CTRLFLAG1_PWR_UPDATE_ENABLE_WIDTH 1
#define TROOT_CONFIG_CTRLFLAG1_PWR_UPDATE_ENABLE_MASK TROOT_SET_MASK(TROOT_CONFIG_CTRLFLAG1_PWR_UPDATE_ENABLE_WIDTH)

#define TROOT_CONFIG_CTRLFLAG1_MODIFIABLE TROOT_CONFIG_CTRLFLAG1_NO_MEMORY_DUMP_MASK
#define TROOT_CONFIG_CTRLFLAG1_NOT_MODIFIABLE (~TROOT_CONFIG_CTRLFLAG1_MODIFIABLE)

#define TROOT_CONFIG_CTRL_FLAG1_READ(__troot__, __desc__) \
	TROOT_CTRLFLAG_READ((__troot__)->cfg.base.ctrl.ctrl_flag1, __desc__)
#define TROOT_CONFIG_CTRL_FLAG1_CWRITE(__troot__, __val__, __desc__) \
	TROOT_CTRLFLAG_CWRITE((__troot__)->cfg.base.ctrl.ctrl_flag1, __val__, __desc__)

#define TROOT_CFG_BASEMEM_SEGMENTS 6 /* CONFIG + MB + EXCEPT + LOG + SYS_INFO */
#define TROOT_CFG_BASEMEM_CFG_RESERVED 32

/* GPIO masks info definitions. */
typedef struct {
	uint32_t gpi_mask[TROOT_GPI_REG_MAX];
	uint32_t gpo_mask[TROOT_GPO_REG_MAX];
} troot_gpio_info;

/* HPI interrupt info definitions. */
typedef struct {
	uint16_t hpi_int_mask;
} troot_hpi_info;

/* GPIO info definitions. */
typedef struct {
	troot_gpio_info gpio;
	uint8_t gpi_max_pins;
	uint8_t gpo_max_pins;
	uint32_t gpo_level[TROOT_GPO_REG_MAX];
	uint32_t gpi_unassigned_mask[TROOT_GPI_REG_MAX];
	uint32_t gpo_unassigned_mask[TROOT_GPO_REG_MAX];
} troot_base_gpio_info;

typedef struct {
	troot_hpi_info hpi;
} troot_base_hpi_info;

/* Apply this header to the top of each application configuration structure. */
typedef struct {
	/* GAID */
	uint16_t app_type;

	/* AUID */
	tROOT_AUID app_uid;

	troot_gpio_info gpio;
	troot_hpi_info hpi;

	/* APP memory space. */
	uint32_t memory_offset;
	uint16_t memory_size;
} troot_config_app_template;

/* This is the tRoot base configuration structure. The configuration structure starts here. */
typedef struct {
	/* version */
	uint32_t fw_version;
	uint32_t hw_version0;
	uint32_t hw_version1;
	uint32_t hw_version2;
} troot_config_version;

typedef struct {
	/* Number of segments */
	uint16_t num_segs;

	/* [TOTAL_MEMORY_SIZE] */
	uint32_t total_memory_size;

	/* [MEMORY_START_OFFSET] */
	uint32_t memory_start_offset;

	/* [CONFIG_MEMORY_SIZE] */
	uint16_t config_memory_size;

	/* [MB_MEMORY_SIZE] */
	uint16_t mb_memory_size;

	/* [GPIO_MEMORY_SIZE] */
	uint16_t gpio_memory_size;

	/* [EXCEPT_MEMORY_SIZE] */
	uint16_t except_memory_size;

	/* [LOG_MEMORY_SIZE] */
	uint16_t log_memory_size;

	/* [APPINFO_MEMORY_SIZE] */
	uint16_t sysinfo_memory_size;

} troot_config_base_memory;

typedef struct {
	tROOT_COOKIE cookie;
	uint16_t memory_size;
	uint32_t memory_offset;
} troot_segments;

/* Segments can grow but can not be removed */
typedef struct {
	/* Number of segments */
	uint16_t num_segs;

	/* [TOTAL_MEMORY_SIZE] */
	uint32_t total_memory_size;

	/* [MEMORY_START_OFFSET] */
	uint32_t memory_start_offset;

	troot_segments segs[TROOT_CFG_BASEMEM_SEGMENTS];
} troot_config_base_memory_hl;

typedef struct {
	/* [CTRL_FLAG0] */
	uint32_t ctrl_flag0;

	/* [CTRL_FLAG1] */
	uint32_t ctrl_flag1;
} troot_config_base_ctrl;

/**
 * \endcond
 * @}
 */
#endif
