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

#ifndef _HOST_LIB_INTERNAL_H_
#define _HOST_LIB_INTERNAL_H_

/* TROOT definitions. */
#include "troot_errors.h"
#include "troot_base_shared.h"
#include "troot_image_shared.h"
#include "troot_sysinfo_shared.h"
#include "troot_cmd.h"
#include "troot_exceptions.h"
#include "troot_system_hpi.h"
#include "troot_hpireg_offsets_shared.h"
#include "troot_hw_profile.h"

#ifdef TROOT_HDCP_APP
#include "hdcp_core_size.h"
#endif

/* HostLib definitions. */
#include "HostLibDriver.h"
#include "HostLibDriverErrors.h"
#include "HostLibError.h"

/**
 * \file
 * \brief Host Library Internal Definitions.
 */

/**
 * \cond NOT_DEFINED_IN_DOXYGEN
 * @{
 */
#undef ESM_FAILED

#define HL_CMD_AUID_MASK TROOT_MAIN_HPICMD_AUID_MASK

#define HL_SYSINFO_TABLE_HEADER_SIZE TROOT_SYSINFO_TABLE_HEADER_SIZE
#define HL_SYSINFO_TABLE_ENTRY_SIZE TROOT_SYSINFO_TABLE_ENTRY_SIZE
#define HL_CONFIG_HEADER_SIZE TROOT_CONFIG_IMAGE_HL_HEADER_SIZE

#define HL_IRQ_BASEUSR_BITS TROOT_SYSTEM_HPI_INTERRUPT_BASE_MASK
#define HL_HPI_HOST_IRQ_NOTIFY_BIT TROOT_SYSTEM_HPI_INTERRUPT_BASE_NOTIFY_MASK
#define HL_HPI_HOST_IRQ_RESEED_BIT TROOT_SYSTEM_HPI_INTERRUPT_BASE_RESEED_MASK
#define HL_HPI_HOST_IRQ_LOG_UPDATE_BIT TROOT_SYSTEM_HPI_INTERRUPT_BASE_LOG_NOTIFY_MASK

#define HL_HPI_VERSION_0_MINOR_BIT TROOT_REG_HPI_VERSION_0_MINOR_BIT
#define HL_HPI_VERSION_0_MINOR_SIZE TROOT_REG_HPI_VERSION_0_MINOR_SIZE
#define HL_HPI_VERSION_0_MINOR_MASK TROOT_REG_HPI_VERSION_0_MINOR_MASK
#define HL_HPI_VERSION_0_MAJOR_BIT TROOT_REG_HPI_VERSION_0_MAJOR_BIT
#define HL_HPI_VERSION_0_MAJOR_SIZE TROOT_REG_HPI_VERSION_0_MAJOR_SIZE
#define HL_HPI_VERSION_0_MAJOR_MASK TROOT_REG_HPI_VERSION_0_MAJOR_MASK
#define HL_HPI_VERSION_0_EPN_BIT TROOT_REG_HPI_VERSION_0_EPN_BIT
#define HL_HPI_VERSION_0_EPN_SIZE TROOT_REG_HPI_VERSION_0_EPN_SIZE
#define HL_HPI_VERSION_0_EPN_MASK TROOT_REG_HPI_VERSION_0_EPN_MASK
#define HL_HPI_VERSION_0_SIZE TROOT_REG_HPI_VERSION_0_SIZE

#define HL_MODEL0_EPN_MAJOR TROOT_MODEL0_EPN_MAJOR
#define HL_MODEL0_EPN_MINOR TROOT_MODEL0_EPN_MINOR
#define HL_MODEL0_MAJOR_MINOR TROOT_MODEL0_MAJOR_MINOR
#define HL_MODEL1_EPN_MAJOR TROOT_MODEL1_EPN_MAJOR
#define HL_MODEL1_EPN_MINOR TROOT_MODEL1_EPN_MINOR
#define HL_MODEL1_MAJOR_MINOR TROOT_MODEL1_MAJOR_MINOR
#define HL_MODEL2_EPN_MAJOR TROOT_MODEL2_EPN_MAJOR
#define HL_MODEL2_EPN_MINOR TROOT_MODEL2_EPN_MINOR
#define HL_MODEL2_MAJOR_MINOR TROOT_MODEL2_MAJOR_MINOR

/* Firmware errors for HostLib. */
#define HL_FW_SUCCESS TROOT_SUCCESS
#define HL_FW_COMM_ERROR_TIMEOUT TROOT_COMM_ERROR_TIMEOUT
#define HL_FW_RESEED_OPERATION_SUCCESS TROOT_RESEED_OPERATION_SUCCESS

/* Firmware exceptions for HostLib. */
#define HL_FW_EXCEPT_RESEED_OPERATION TROOT_SYSEXCEPT_RESEED_OPERATION

/* Firmware version numbers. */
#define HL_FW_MAJOR 0x01
#define HL_FW_MINOR 0x00
#define HL_BSP_VERSION 0x01
#define HL_FW_APP_VERSION 0x01

/* HostLib version numbers. */
#define HL_VERSION_MAJOR 0x02
#define HL_VERSION_MINOR 0x01

#define HL_HANDLES_MAX 1
#define HL_UNINITIALIZED_HANDLE (-1)
#define HL_CONFIG_UNKNOWN_ID 0xffffffff

#define HL_MAX_MB_PARAM 2

/* 63 StreamsID * StreamID_ContentType size. */
#define HL_MAX_CSM_STREAMS (HDCP_STREAMID_TYPE_TOTAL_MAX * HDCP_STREAMID_TYPE_SIZE)

#define HL_HP_CTRL TROOT_REG_HOST_CTRL(0)
#define HL_HP_IRQ_EN TROOT_REG_HOST_IRQ_EN(0)
#define HL_HP_IRQ_STAT TROOT_REG_HOST_IRQ_STAT(0)
#define HL_API_HOST_IRQ_STAT_USER_DEFINED (TROOT_SYSTEM_HPI_INTERRUPT_BASE_USER_DEFINED_MASK)
#define HL_HPI_HOST_IRQ_STAT_MB_MSG_BIT (0x01ul << TROOT_REG_HOST_IRQ_STAT_MB_MSG_BIT) // 0x00010000
#define HL_HPI_HOST_IRQ_STAT_MB_RTN_BIT (0x01ul << TROOT_REG_HOST_IRQ_STAT_MB_RTN_BIT) // 0x00020000
#define HL_HPI_HOST_IRQ_STAT_ERR_BIT (0x01ul << TROOT_REG_HOST_IRQ_STAT_ERR_BIT)	   // 0x00100000
#define HL_HPI_HOST_IRQ_STAT_OOB_BIT (0x01ul << TROOT_REG_HOST_IRQ_STAT_OOB_BIT)	   // 0x00080000
#define HL_HPI_IRQ_GLB_EN_BIT (0x01ul << TROOT_REG_HOST_IRQ_EN_GLBL_BIT)			   // 0x80000000
#define HL_IRQ_STATUS_BITS (HL_HPI_HOST_IRQ_STAT_ERR_BIT | HL_HPI_HOST_IRQ_STAT_OOB_BIT)
#define HL_IRQ_MBCMD_BITS (HL_HPI_HOST_IRQ_STAT_MB_MSG_BIT | \
						   HL_HPI_HOST_IRQ_STAT_MB_RTN_BIT)
#define HL_IRQ_SYSTEM_BITS (HL_IRQ_STATUS_BITS | HL_IRQ_MBCMD_BITS)

#define HL_MAX_APPLICATION_ENTRIES ((TROOT_APPID_MAX) + 1) /* add 1 more for system APP */
#define HL_TIMEOUT 2000
#define HL_NO_TIMEOUT 0
#define HL_DEFAULT_TIMEOUT 1

#define HL_LOG_HEADER_SIZE 36
#define HL_LOG_HEADER_INVALID_ID 0xFFFF

#define HL_DATA_MEMORY_SIZE (128 * 1024)
#define HL_HPI_HOST_OFF 0

#define HL_CTRLFLAG_INTERNAL_REGISTER_DEFN 0

#define HL_UNDEFINED_EXCEPTION_FLAG 0xffffffff
#define HL_HPI_OFFSET 0x00000000

#define HL_FPGA_ENSILICA 0
#define HL_FPGA_ARC 1

#define HL_GET_CMD_PARAM(cmd) TROOT_MAIN_GET_HPICMD_W(cmd)
#define HL_SET_CMD_AUID(cmd, auid) TROOT_MAIN_SET_HPICMD_AUID(cmd, auid)
#define HL_SET_CMD_PARAM(cmd, par) TROOT_MAIN_SET_HPICMD_W(cmd, par)
#define HL_SET_CMD_EVENT(cmd, evt) TROOT_MAIN_SET_HPICMD_CMD(cmd, evt)
#define HL_GET_CMD_AUID(cmd) TROOT_MAIN_GET_HPICMD_AUID(cmd)
#define HL_GET_CMD_EVENT(cmd) TROOT_MAIN_GET_HPICMD_CMD(cmd)

#define HL_HPI_FW_ADDR_REG (TROOT_REG_HPI_FW_ADDR(HL_HPI_OFFSET))
#define HL_HPI_DATA_ADDR_NRM_REG (TROOT_REG_HPI_DATA_ADDR_NRM(HL_HPI_OFFSET))
#define HL_HPI_HOST_CTRL_REG (TROOT_REG_HPI_HOST_CTRL(HL_HPI_OFFSET))
#define HL_HPI_HOST_MB_CTRL_REG (TROOT_REG_HPI_HOST_MB_CTRL(HL_HPI_OFFSET))
#define HL_HPI_HOST_MB_P1_REG (TROOT_REG_HPI_HOST_MB_P1(HL_HPI_OFFSET))
#define HL_HPI_HOST_MB_P0_REG (TROOT_REG_HPI_HOST_MB_P0(HL_HPI_OFFSET))
#define HL_HPI_ERR_STAT_REG (TROOT_REG_HPI_ERR_STAT(HL_HPI_OFFSET))
#define HL_HPI_OOB_STAT_REG (TROOT_REG_HPI_OOB_STAT(HL_HPI_OFFSET))
#define HL_HPI_HOST_IRQ_STAT_REG (TROOT_REG_HPI_CPU_IRQ_STAT(HL_HPI_OFFSET))
#define HL_HPI_CPU_MB_P1_REG (TROOT_REG_HPI_CPU_MB_P1(HL_HPI_OFFSET))
#define HL_HPI_CPU_MB_P0_REG (TROOT_REG_HPI_CPU_MB_P0(HL_HPI_OFFSET))
#define HL_HPI_CPU_MB_OWN_REG (TROOT_REG_HPI_CPU_MB_OWN(HL_HPI_OFFSET))
#define HL_HPI_CPU_MB_CTRL_REG (TROOT_REG_HPI_CPU_MB_CTRL(HL_HPI_OFFSET))
#define HL_HPI_FW_INFO0_REG (TROOT_REG_HPI_FW_INFO0(HL_HPI_OFFSET))
#define HL_HPI_FW_INFO1_REG (TROOT_REG_HPI_FW_INFO1(HL_HPI_OFFSET))
#define HL_HPI_VERSION_0_REG (TROOT_REG_HPI_VERSION_0(HL_HPI_OFFSET))
#define HL_HPI_VERSION_3_REG (TROOT_REG_HPI_VERSION_3(HL_HPI_OFFSET))

#define HL_MODEL_GET_EPN_MAJOR(__reg__) TROOT_MODEL_GET_EPN_MAJOR(__reg__)
#define HL_MODEL_GET_EPN_MINOR(__reg__) TROOT_MODEL_GET_EPN_MINOR(__reg__)
#define HL_MODEL_GET_MAJOR_MINOR(__reg__) TROOT_MODEL_GET_MAJOR_MINOR_VERSION(__reg__)

#define HL_GET_MB_STATUS_P0(___hl___) ((___hl___)->mb.resp[0])
#define HL_GET_MB_DATA_P1(___hl___) ((___hl___)->mb.resp[1])

#define HL_EXCEPTION_GET_EFLAG(__value__) TROOT_EXCEPTION_GET_EFLAG((__value__))
#define HL_EXCEPTION_GET_AUID(__value__) TROOT_EXCEPTION_GET_AUID((__value__))
#define HL_EXCEPTION_GET_LINENO(__value__) TROOT_EXCEPTION_GET_LINENO((__value__))
#define HL_EXCEPTION_GET_FILEID(__value__) TROOT_EXCEPTION_GET_FILEID((__value__))
#define HL_EXCEPTION_GET_TYPE(__value__) TROOT_EXCEPTION_GET_TYPE((__value__))

#define HL_CTRLFLAG_ENABLE_FLAG(__ctrl_flag__, __bit__) ((__ctrl_flag__) |= (1ul << (__bit__)))
#define HL_CTRLFLAG_DISABLE_FLAG(__ctrl_flag__, __bit__) ((__ctrl_flag__) &= (~(1ul << (__bit__))))
#define HL_CTRLFLAG_GET_FLAG(__ctrl_flag__, __bit__) (((__ctrl_flag__) >> (__bit__)) & 0x01)

#define HL_GET_INTERRUPT_REQ(___hl___) ((___hl___)->nd.hpi_reqinterrupt_mask)
#define HL_SET_INTERRUPT_REQ(___hl___, __val__) ((___hl___)->nd.hpi_reqinterrupt_mask = (__val__))
#define HL_GET_INTERRUPT_RECD(___hl___) ((___hl___)->nd.hpi_recdinterrupt_mask)
#define HL_SET_INTERRUPT_RECD(___hl___, __val__) ((___hl___)->nd.hpi_recdinterrupt_mask = (__val__))
#define HL_NOTIFY_SET_MB_RECD(___hl___) ((___hl___)->nd.mb_resp_recd = 1)
#define HL_NOTIFY_CLR_MB_RECD(___hl___) ((___hl___)->nd.mb_resp_recd = 0)
#define HL_NOTIFY_GET_MB_RECD(___hl___) ((___hl___)->nd.mb_resp_recd)
/// Contents of the interrupt status register.
#define HL_GET_INTERRUPT_REG(___hl___) ((___hl___)->nd.hpi_interrupt_status)
/// Get the user interrupt mask.
#define HL_GET_USER_INTERRUPT(___hl___) ((___hl___)->nd.hpi_userinterrupt_mask)
#define HL_SET_USER_INTERRUPT(___hl___, __val__) ((___hl___)->nd.hpi_userinterrupt_mask = (__val__))
#define HL_GET_NOTIFY_RETURNCODE(___hl___) ((___hl___)->nd.notify_returncode)
#define HL_SET_NOTIFY_RETURNCODE(___hl___, __val__) ((___hl___)->nd.notify_returncode = (__val__))
#define HL_GET_USER_EXCEPTIONFLAG_REG(___hl___) ((___hl___)->nd.hpi_userexception_flag)
#define HL_SET_USER_EXCEPTIONFLAG_REG(___hl___, __val__) ((___hl___)->nd.hpi_userexception_flag = (__val__))
#define HL_GET_STATUS(___hl___) ((___hl___)->nd.status)

#define HL_HDCP_CTRL_GET(__ctrl__, __field__) TROOT_READ_BITS((__ctrl__),         \
															  (__field__##_MASK), \
															  (__field__##_BITPOS))

#define HL_HDCPMGR_APP_SLOT_BITPOS 0
#define HL_HDCPMGR_APP_SLOT_WIDTH 3
#define HL_HDCPMGR_APP_SLOT_MASK TROOT_SET_MASK(HL_HDCPMGR_APP_SLOT_WIDTH)
#define HL_HDCPMGR_DEV_SLOT_BITPOS 6
#define HL_HDCPMGR_DEV_SLOT_WIDTH 3
#define HL_HDCPMGR_DEV_SLOT_MASK TROOT_SET_MASK(HL_HDCPMGR_DEV_SLOT_WIDTH)

#define HL_GET_CSM_SLOT(__x__, __y__) \
	HL_HDCP_CTRL_GET((__x__)->cfg.entry_id[(__y__)].dev_index_ctrl, HL_HDCPMGR_APP_SLOT)
#define HL_GET_TOPO_SLOT(__x__, __y__) \
	HL_HDCP_CTRL_GET((__x__)->cfg.entry_id[(__y__)].dev_index_ctrl, HL_HDCPMGR_DEV_SLOT)

#ifdef AW_ARCH_USE_NATIVE /* fix out frame size */
#define MAX_BASE_CONFIG 1024
#else
#define MAX_BASE_CONFIG 256
#endif

#define HL_READ_HPI_REG(__addr__, __val__) \
	(hlInst->status = hlInst->driver->hpi_read(hlInst->driver->instance, (__addr__), (__val__)))

#define HL_REG_HP_IRQ_BIT_SET(_val_, _bit_) (((_val_) & (1ul << (_bit_))) == (1ul << (_bit_)))
#define HL_REG_HP_IRQ_EN(__base__) ((__base__) + HP_IRQ_EN)

#define ELP_NO_LOG
#ifndef ELP_NO_LOG
#define HL_ERROR_DESCRIPTION(inst, er) \
		(ELP_ERROR5((inst)->log, LOG_WARNING_ERR, \
			"Error in file:%s, function:%s, line:%d err[%d:0x%x]\n", __FILE__, __func__, __LINE__, (int32_t)er, er));
#else
#define HL_ERROR_DESCRIPTION(inst, er)
#endif

#define HL_INTERRUPT_OCCUR(inst, val) (((inst)->nd.hpi_recdinterrupt_mask & (val)) == (val))

#define HL_SYSTEM_HPI_MASK(inst) ((inst)->cfg.entries[0].hpiint_map_mask)

#define GET_NUM(i, x)                                    \
do {                                                     \
	if (argv[i][0] == 'x')                               \
		x = strtoul(&(argv[i][1]), NULL, 16);            \
	else if ((argv[i][0] == '0') && (argv[i][1] == 'x')) \
		x = strtoul(&(argv[i][2]), NULL, 16);            \
	else                                                 \
		x = atoi(argv[i]); \
} while (0);


typedef troot_sysinfo_entry hl_sysinfo_entry;
typedef troot_exception_table_info_hl hl_except_info;
/**
 * \endcond
 * @}
 */

/**
 * \addtogroup HostLib
 * @{
 */
/** The hl_auid is redefined to match the firmware AUID. */
typedef tROOT_AUID hl_auid;
/**
 * @}
 */

/**
 * \addtogroup HL_LOG
 * @{
 */
/**
 * \details
 * The hl_exception_history is a propietary structured format.
 * Details for the exception history is not required.
 */
typedef troot_exception_history_hl hl_exception_history;
/**
 * @}
 */

/**
 * \cond NOT_DEFINED_IN_DOXYGEN
 * @{
 */
typedef hl_driver_t *hl_driver_ptr;

/* This structure contains the tRoot config informatin. */
typedef struct _hl_config_t {
	uint32_t cfg_start_offset;							  ///< configuration offset ( = memory_start_offset)
	troot_config_version vcfg;							  ///< version information.
	troot_config_base_memory_hl bcfg;					  ///< base configuration.
	troot_config_base_ctrl ccfg;						  ///< base ctrl configuration.
	uint8_t num_apps;									  ///< number of active tRoot applications.
	hl_sysinfo_entry entries[HL_MAX_APPLICATION_ENTRIES]; ///< application entries.
} hl_config_t;

/* This structure contains the data required to send a command to tRoot. */
typedef struct _hl_command_t {
	uint16_t event;				   ///< the requested event.
	uint8_t id;					   ///< the application uid as per configuration.
	uint8_t num_req_parms;		   ///< number of parameters.
	uint32_t req[HL_MAX_MB_PARAM]; ///< the command parameter values.
} hl_command_t;

/* This structure contains the data required to send a command to tRoot. */
typedef struct _hl_mb_data_t {
	hl_command_t cmd;				///< the requested cmd/resp.
	uint32_t resp[HL_MAX_MB_PARAM]; ///< the command response data.
} hl_mb_data_t;

/* This structure contains the data required to send a command to tRoot. */
typedef struct _hl_notification_data_t {
	uint8_t notify_returncode; ///< return code from the ProcessNotification call
	uint8_t mb_resp_recd;	   ///< return code from the ProcessNotification call
	/// Interrupt or Polling FN must set this register (read value "anded" with hpi mask)
	uint32_t hpi_interrupt_status;
	/// Set by the #HostLibCore_ProcessNotification; notify_bit "ored" with ERR_STAT bit (if set)
	uint32_t hpi_recdinterrupt_mask;
	uint32_t hpi_reqinterrupt_mask;	 ///< Interrupt bit to monitor
	uint32_t hpi_userinterrupt_mask; ///< Mask of interested interrupt bits
	/// Exception Vector excepted if 'hpi_userinterrupt_mask' is set
	uint32_t hpi_userexception_flag;
	hl_ex_status_t status;
	hl_polling_info_t *poll;
} hl_notification_data_t;

#define HL_CFG_BASEMEM_COOKIE TROOT_CFG_BASEMEM_COOKIE
#define HL_CFG_BASEMEM_CFG_COOKIE TROOT_CFG_BASEMEM_CFG_COOKIE
#define HL_CFG_BASEMEM_MB_COOKIE TROOT_CFG_BASEMEM_MB_COOKIE
#define HL_CFG_BASEMEM_GPIO_COOKIE TROOT_CFG_BASEMEM_GPIO_COOKIE
#define HL_CFG_BASEMEM_EXPT_COOKIE TROOT_CFG_BASEMEM_EXPT_COOKIE
#define HL_CFG_BASEMEM_LOG_COOKIE TROOT_CFG_BASEMEM_LOG_COOKIE
#define HL_CFG_BASEMEM_SYS_COOKIE TROOT_CFG_BASEMEM_SYS_COOKIE

#define HL_CFG_BASEMEM_CFG_BITPOS 0
#define HL_CFG_BASEMEM_MB_BITPOS 1
#define HL_CFG_BASEMEM_GPIO_BITPOS 2
#define HL_CFG_BASEMEM_EXPT_BITPOS 3
#define HL_CFG_BASEMEM_LOG_BITPOS 4
#define HL_CFG_BASEMEM_SYS_BITPOS 5

typedef struct _hl_memory_cfg_ {
	uint8_t config_memory_set;
	uint32_t config_memory_offset; ///< Offset in external memory for MB related data
	uint32_t config_memory_size;

	uint8_t mb_memory_set;
	uint32_t mb_memory_offset; ///< Offset in external memory for MB related data
	uint32_t mb_memory_size;

	uint8_t gpio_memory_set;
	/// Offset in external memory for mirror value of the GPIO Out register
	uint32_t gpio_memory_offset;
	uint32_t gpio_memory_size;

	uint8_t except_memory_set;
	uint32_t except_memory_offset; ///< Offset in external memory for exception data
	uint32_t except_memory_size;

	///< tRoot log handling variables
	uint8_t log_memory_set;
	uint32_t log_memory_header_offset; ///< Offset in external memory for tRoot logging data
	uint32_t log_memory_offset;		   ///< Offset in external memory for tRoot logging data
	uint32_t log_memory_size;

	// tRoot system and configuration information
	uint8_t sysinfo_memory_set;
	uint32_t sysinfo_memory_offset; ///< tRoot system info
	uint32_t sysinfo_memory_size;	///< tRoot system info
} hl_memory_cfg;

/**
 * \endcond
 * @}
 */

/**
 * \addtogroup HostLib
 * @{
 */

/**
 * \details
 * \brief Structure for Host Library Session.
 * \details
 * The hl_instance_t structure contains the session information required by Host Library.
 */
typedef struct _hl_instance_t {
	void *log;			  ///< Pointer for the log reference.
	hl_driver_ptr driver; ///< Pointer reference to the Host Library Driver.

	hl_mb_data_t mb;		   ///< Internal data structure for Mailbox data.
	hl_notification_data_t nd; ///< Internal data structure for notification information.
	hl_config_t cfg;		   ///< Internal data structure for tRoot firmware configuration.
	/// Internal information for return code or status code; parameter 1 of Mailbox responses from tRoot
	int32_t status;
	/// Internal information for Host Library Device Driver. From driver->get_code_phys_addr()
	uint32_t code_mem_phys_addr;
	/// Internal information for Host Library Device Driver. From driver->get_data_phys_addr()
	uint32_t data_mem_phys_addr;
	/// Internal information for Host Library Device Driver. From driver->get_data_size()
	uint32_t data_mem_size;
	/// Internal control flag used to enable/disable internal Host Library logic
	uint32_t ctrl_flag;

	uint8_t loaded; ///< Internal flag to set when the firmware is loaded successfully

	uint8_t fpga; ///< fpga , 0 = Ensilica , 1 = Arc

	hl_memory_cfg mem_cfg; ///< Internal information for memory.

	ELP_MUTEX_T notify_mutex; ///< Mutex to ensure integrity for the command functions.
} hl_instance_t;

/**
 * @}
 */

/**
 * \cond NOT_DEFINED_IN_DOXYGEN
 * @{
 */
struct _hl_blocking_data_t;

hl_sysinfo_entry *hostlib_find_auid(hl_instance_t *hlInst, hl_auid auid);
ELP_STATUS hostlib_send_command(hl_instance_t *hlInst, uint32_t waitOnUserInterrupt,
								uint32_t exception_flag,
								struct _hl_blocking_data_t *blockingData);
ELP_STATUS hostlib_poll_status(hl_instance_t *hlInst, uint16_t timeout);
ELP_STATUS hostlib_access_data_memory(hl_instance_t *hlInst, uint8_t *memdata, uint32_t memoffset,
									  uint32_t datasz, uint8_t wrFlag);
ELP_STATUS hostlib_get_info(hl_instance_t *hlInst, uint32_t app_uid, uint32_t Info_type,
							struct _hl_blocking_data_t *blockingData);
ELP_STATUS hostlib_update_config_ctrl(hl_instance_t *hlInst, uint8_t enable_disable, uint32_t flag);
ELP_STATUS hostlib_read_exception_table(hl_instance_t *hlInst, hl_auid auid, hl_except_info *info);
ELP_STATUS hostlib_get_configuration(hl_instance_t *hlInst);
ELP_STATUS hostlib_Verify_Firmware(hl_instance_t *hlInst, uint8_t *Image, uint32_t ImageSize);
/**
 * \endcond
 * @}
 */
#endif
