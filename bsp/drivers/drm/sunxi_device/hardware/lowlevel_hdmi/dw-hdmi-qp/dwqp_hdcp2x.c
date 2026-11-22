/* SPDX-License-Identifier: GPL-2.0-or-later */
/*******************************************************************************
 * Allwinner SoCs Hdmi2.1 Driver.
 *
 * Copyright (C) 2025 Allwinner.
 *
 * This file is licensed under the terms of the GNU General Public
 * License version 2.  This program is licensed "as is" without any
 * warranty of any kind, whether express or implied.
 ******************************************************************************/

#include <linux/kernel.h>
#include <linux/wait.h>
#include <linux/dma-mapping.h>
#include <linux/io.h>

#include "esm_lib/HostLib.h"
#include "esm_lib/HostLibHdcp.h"
#include "esm_lib/host_lib_hdcp.h"
#include "esm_lib/HostLibDriver.h"
#include "esm_lib/HostLibHdcpTx.h"
#include "esm_lib/host_lib_internal.h"

#include "dwqp_dev.h"
#include "dwqp_hdcp2x.h"

#define PAIRDATA_SIZE 252

enum aw_esm_state {
	ESM_STATE_INVALID    = -1,
	ESM_STATE_INIT       = 0,
	ESM_STATE_SET_CAP    = 1,
	ESM_STATE_START_ATUH = 2,
	ESM_STATE_AUTH_DONE,
};

struct sunxi_esm_s {
	hl_auid            hl_auid;
	hl_driver_t        hl_drv;
	hl_instance_t      hl_inst;
	hl_polling_info_t  hl_pollinfo;
	hl_blocking_data_t hl_blockdata;
	hl_csm_info_t      hl_csminfo;

	struct {
		uintptr_t hpi_addr;
		struct {
			unsigned int size;
			unsigned int *vir_addr;
			unsigned int phy_addr;
		} code;
		struct {
			unsigned int size;
			uintptr_t vir_addr;
			unsigned int phy_addr;
		} data;
	} esm_addr;

	struct {
		unsigned char boot;
		unsigned char set_cap;
		unsigned char init;
		unsigned char case_state;
		unsigned char protocol;
		unsigned int loader_size;
		int loader_done;
		uint8_t *loader_image;
	} esm_ctrl;

	struct {
		unsigned int size;
		unsigned char buff[PAIRDATA_SIZE];
	} esm_pairing;

	unsigned char   rxIdList[TROOT_HDCP_TOPO_TOTAL_SIZE];
	unsigned int    rxSize;
	hl_rxinfo_t     rxInfo;
};

struct sunxi_esm_plat_s {
	unsigned char plat_id;
	struct {
		unsigned int offset; /* offset with control */
		unsigned long addr;  /* esm mopdule direct addr */
		unsigned int  size;
	} esm_reg;
	struct {
		unsigned int code_size; /* fw code size */
		unsigned int data_size; /* esm data size */
	} esm_info;
};

struct sunxi_esm_plat_s sun55iw7_esm = {
	.plat_id = eHDMI_SUN55IW7P1,
	.esm_reg.offset = 0x10000,
	.esm_info.code_size = 0x40000,
	.esm_info.data_size = 0x5000,
};

static struct sunxi_esm_plat_s *dwqp_esm_plat[] = {
	&sun55iw7_esm,
};

struct sunxi_esm_s esm;

/**
 * Do not forget that the ESM requires both the code and
 * the data R/W space to be 4K aligned otherwise it will fail to run.
*/
static ELP_STATUS _esm_load_code(void *instance, unsigned char *code, unsigned int size)
{
	(void) instance;

	esm.esm_addr.code.size = size;
	memcpy((unsigned char *)esm.esm_addr.code.vir_addr, code, size);
	return HL_DRIVER_SUCCESS;
}

static ELP_STATUS _esm_get_code_addr(void *instance, unsigned int *addr)
{
	(void) instance;
	*addr = esm.esm_addr.code.phy_addr;
	return HL_DRIVER_SUCCESS;
}

static ELP_STATUS _esm_get_data_addr(void *instance, unsigned int *addr)
{
	(void) instance;
	*addr = esm.esm_addr.data.phy_addr;
	return HL_DRIVER_SUCCESS;
}

static ELP_STATUS _esm_get_data_size(void *instance, unsigned int *size)
{
	(void) instance;
	*size = esm.esm_addr.data.size;
	return HL_DRIVER_SUCCESS;
}

static ELP_STATUS _esm_hpi_read(void *instance, unsigned int offset, unsigned int *data)
{
	(void)instance;
	*data = readl((volatile void __iomem *)(esm.esm_addr.hpi_addr + offset));
	return HL_DRIVER_SUCCESS;
}

static ELP_STATUS _esm_hpi_write(void *instance, unsigned int offset, unsigned int data)
{
	(void)instance;
	writel(data, (volatile void __iomem *)(esm.esm_addr.hpi_addr + offset));
	return HL_DRIVER_SUCCESS;
}

static ELP_STATUS _esm_data_read(void *instance, unsigned int offset,
		unsigned char *dest_buf, unsigned int nbytes)
{
	int i = 0;

	(void)instance;
	for (i = 0; i < nbytes; i++)
		*(dest_buf + i) = readb((volatile void __iomem *)(esm.esm_addr.data.vir_addr + offset + i));
	return HL_DRIVER_SUCCESS;
}

static ELP_STATUS _esm_data_write(void *instance, unsigned int offset,
		unsigned char *src_buf, unsigned int nbytes)
{
	int i = 0;

	(void)instance;
	for (i = 0; i < nbytes; i++)
		writeb(*(src_buf + i), (volatile void __iomem *)(esm.esm_addr.data.vir_addr + offset + i));
	return HL_DRIVER_SUCCESS;
}

static ELP_STATUS _esm_data_set(void *instance, unsigned int offset,
		unsigned char data, unsigned int nbytes)
{
	int i = 0;

	(void)instance;
	for (i = 0; i < nbytes; i++)
		writeb(data, (volatile void __iomem *)(esm.esm_addr.data.vir_addr + offset + i));
	return HL_DRIVER_SUCCESS;
}

static ELP_STATUS _esm_poll_notification(hl_instance_t *hlInst, uint16_t const tmo)
{
	int32_t _tmo;

	if ((hlInst == HL_NO_TIMEOUT) || (HL_GET_POLL_INSTANCE(hlInst) == 0)) {
		return HL_NO_INSTANCE;
	}

	_tmo = tmo;
	while (_tmo > HL_NO_TIMEOUT) {
		if (HLC_ProcessNotification(hlInst) == HL_DONE) {
			return HL_SUCCESS;
		}
		ELP_MSLEEP(HL_GET_SLEEP(hlInst));
		if (tmo != HL_NO_TIMEOUT) {
			_tmo = _tmo - HL_GET_SLEEP(hlInst);
			mdelay(1);
		}
	}

	hdmi_inf("esm process notify timeout!\n");
	return HL_COMMAND_TIMEOUT;
}

static ELP_STATUS
_esm_poll_monitor_status(hl_instance_t *hlInst, hl_auid auid, uint16_t const tmo)
{
	int32_t _tmo;

	if ((hlInst == 0) || (HL_GET_POLL_INSTANCE(hlInst) == 0)) {
		return HL_NO_INSTANCE;
	}

	if (tmo == HL_NO_TIMEOUT)
		_tmo = HL_NO_TIMEOUT + 1;
	else if (tmo == HL_DEFAULT_TIMEOUT)
		_tmo = HL_GET_TIMEOUT(hlInst);
	else
		_tmo = tmo;
	hdmi_inf("poll monitor set timeout: %d, actual timeout: %d\n", tmo, _tmo);

	while (_tmo > HL_NO_TIMEOUT) {
		if (HostLib_CheckAppInterrupt(hlInst, auid) == HL_TRUE) {
			hdmi_inf("Process notification successful APP_ID %d\n", auid);
			return HL_SUCCESS;
		}
		ELP_MSLEEP(HL_GET_SLEEP(hlInst));
		if (tmo != HL_NO_TIMEOUT) {
			_tmo = _tmo - HL_GET_SLEEP(hlInst);
			mdelay(1);
		}
	}

	hdmi_inf("Monitor timed out\n");
	return HL_COMMAND_TIMEOUT;
}

static int _dwqp_esm_start_boot(void)
{
	ELP_STATUS ret;

	if (esm.esm_ctrl.boot) {
		hdmi_inf("dwqp esm has been booted, only set capability!\n");
		return 0;
	}

	/* reset esm virtual data base value*/
	_esm_data_set(&esm.hl_inst, 0x0, 0, esm.esm_addr.data.size);

	/********************************************************
	 * Initialize the polling instances.
	 * Set up the timing for polling events (default setup).
	 ********************************************************/
	memset((void *)&esm.hl_pollinfo, 0x0, sizeof(hl_polling_info_t));
	HL_SET_SLEEP(&esm.hl_pollinfo, 20);      // Use 20 ms.
	HL_SET_TIMEOUT(&esm.hl_pollinfo, 10000); // Use 10s.

	/*************************************************************************************
	 *  Load and start the firmware.
	 *  When completed the firmware will have booted and is ready to accept commands.
	 *************************************************************************************/
	ret = HLC_Initialize(&esm.hl_inst, NULL, esm.esm_ctrl.loader_image,
			esm.esm_ctrl.loader_size, &esm.hl_drv, &esm.hl_pollinfo);
	if (ret != HL_SUCCESS) {
		hdmi_err("dwqp esm firmware boots failed!!!\n");
		return -1;
	}

   /* Set the interrupts that the firmware accept/acknowledge. */
	ret = HLC_EnableDisableInterrupts(&esm.hl_inst, 0, HL_IRQ_ENABLE_ALL);
	if (ret != HL_SUCCESS)
		hdmi_wrn("dwqp esm not enable interrupt, ret = %d\n", ret);

	/* Initialize the blocking data type with your platform specific polling functions. */
	esm.hl_blockdata.block_func         = _esm_poll_notification;
	esm.hl_blockdata.block_monitor_func = _esm_poll_monitor_status;

	/******************************************************
	 * loading hdcp pairing data, for hdcp2x cts
	 * when hdcp encryption success, will save pairing data
	 ******************************************************/
	ret = HLC_HDCPTX_LoadPairing(&esm.hl_inst, esm.esm_pairing.buff, esm.esm_pairing.size);
	if (ret != HL_SUCCESS)
		hdmi_wrn("esm not loader pairing data, ret = %d\n", ret);

	hdmi_inf("dwqp esm boots success.\n");
	esm.esm_ctrl.boot = 1;
	return 0;
}

/**
 * @return -1: set capability has failed
 *          0: set capability has success
 *          1: need retry set capability
*/
static int _dwqp_esm_state_set_cap(void)
{
	ELP_STATUS ret;
	unsigned int app_hdcp_state;

	if (esm.esm_ctrl.set_cap) {
		hdmi_inf("esm has been set capability\n");
		return 0;
	}

	app_hdcp_state = HL_HDCP_STATE_RESET;

	ret = HLC_Reset(&esm.hl_inst, esm.hl_auid, &esm.hl_blockdata);
	if (ret != HL_SUCCESS) {
		hdmi_err("esm hlc reset failed!!!\n");
		return -1;
	}

	ret = HLC_HDCP_GetState(&esm.hl_inst, esm.hl_auid, &app_hdcp_state, &esm.hl_blockdata);
	if (ret != HL_SUCCESS) {
		hdmi_err("esm hlc get hdcp state failed, error code: %d\n", ret);
		return -1;
	}
	if (app_hdcp_state != HL_HDCP_STATE_RESET) {
		hdmi_wrn("esm hlc get hdcp state unmatch the reset state!\n");
		return 1;
	}

	ret = HLC_HDCP_SetProtocol(&esm.hl_inst, esm.hl_auid,
					esm.esm_ctrl.protocol, &esm.hl_blockdata);
	if (ret != HL_SUCCESS) {
		hdmi_err("dwqp esm set hdmi protocol failed, error code: %d\n", ret);
		return -1;
	}

	ret = HLC_HDCPTX_SetCapability(&esm.hl_inst, esm.hl_auid, &esm.hl_blockdata);
	if (ret != HL_SUCCESS) {
		hdmi_err("dwqp esm set capability failed.\n");
		return -1;
	}

	ret = HLC_HDCP_GetState(&esm.hl_inst, esm.hl_auid, &app_hdcp_state, &esm.hl_blockdata);
	if (ret != HL_SUCCESS) {
		hdmi_err("esm hlc get hdcp state failed, error code: %d\n", ret);
		return -1;
	}
	if (app_hdcp_state != HL_HDCP_STATE_CAPABLE_NOT_AUTHENTICATED) {
		hdmi_wrn("esm hlc get hdcp state unmatch the not auth state!\n");
		return -1;
	}

	hdmi_inf("dwqp esm set capability done\n");
	esm.esm_ctrl.set_cap = 1;
	return 0;
}

static int _dwqp_esm_state_start_auth(void)
{
	ELP_STATUS ret;
	unsigned int app_hdcp_state = HL_HDCP_STATE_RESET;

	/* stop hdcp auth */
	ret = HLC_HDCP_Authenticate(&esm.hl_inst, esm.hl_auid,
		HL_HDCP_STOP_AUTHENTICATION, &esm.hl_blockdata);
	if (ret != HL_SUCCESS) {
		hdmi_err("esm hlc stop auth failed, error code: %d\n", ret);
		return 1;
	}

	HL_SET_TIMEOUT(&esm.hl_pollinfo, 30000);  // Use 30 seconds.

	msleep(100);

	/* start hdcp auth */
	ret = HLC_HDCP_Authenticate(&esm.hl_inst, esm.hl_auid,
		HL_HDCP_START_AUTHENTICATION, &esm.hl_blockdata);
	if (ret != HL_SUCCESS) {
		hdmi_err("esm hlc start auth failed, error code: %d\n", ret);
		ret = HLC_HDCP_GetState(&esm.hl_inst, esm.hl_auid,
			&app_hdcp_state, &esm.hl_blockdata);
		if (ret != HL_SUCCESS) {
			hdmi_err("esm hlc start auth and get state failed, error code: %d\n", ret);
			return -1;
		}
		if ((app_hdcp_state != TROOT_HDCP_HL_AUTHENTICATION_STOPPED) &&
			(app_hdcp_state != TROOT_HDCP_HL_CAPABLE_NOT_AUTHENTICATED)) {
			hdmi_err("esm hdcp app is in invalid state: %d\n", app_hdcp_state);
			return 2;
		}
		return -1;
	}

	hdmi_inf("dwqp esm start auth done.\n");
	return 0;
}

static int _dwqp_esm_state_auth_done(void)
{
	ELP_STATUS ret;

	/* save pairing data */
	ret = HLC_HDCPTX_SavePairing(&esm.hl_inst,
			esm.esm_pairing.buff, &esm.esm_pairing.size);
	if (ret != HL_SUCCESS) {
		hdmi_err("esm save pairing failed, error code: %d\n", ret);
		return -1;
	}

	hdmi_inf("dwqp esm auth done\n");
	return 0;
}

int dwqp_esm_check_state(void)
{
	struct dwqp_hdcp_s *hdcp = dwqp_get_hdcp();
	ELP_STATUS ret, mask;
	u32 timeout = 65*1000;

	mask = HL_HDCP_NOTIFY_COMPLETED;
	mask |= HL_COMMAND_TIMEOUT;
	mask |= HL_HDCP_CSM_UPDATED;
	mask |= HL_TROOT_HDCP_SYSEXCEPT_AKE_INIT;
	mask |= HL_FAILED_BLOCK_FUNC;

	ret = HLC_HDCPTX_Monitor(&esm.hl_inst, esm.hl_auid, timeout, &esm.hl_blockdata);
	if (ret & mask) {
		hdcp->hdcp_state = eDWQP_HDCP_SUCCESS;
		hdmi_inf("dwqp esm authenticated!\n");
	} else {
		hdmi_err("esm exception type = 0x%x\n", ret);
		hdmi_err("esm error code     = %d\n",
					HL_GET_EXDATA(&esm.hl_blockdata.exStatus));
		hdcp->hdcp_state = eDWQP_HDCP_FAILED;
	}
	return 0;
}

int dwqp_esm_close(void)
{
	ELP_STATUS ret;

	/* stop hdcp auth */
	ret = HLC_HDCP_Authenticate(&esm.hl_inst, esm.hl_auid,
		HL_HDCP_STOP_AUTHENTICATION, &esm.hl_blockdata);
	if (ret != HL_SUCCESS) {
		hdmi_err("dwqp esm close failed, ret = %d\n", ret);
		return -1;
	}

	esm.esm_ctrl.case_state = ESM_STATE_INIT;
	esm.esm_ctrl.set_cap = 0;
	return 0;
}

int dwqp_esm_open(void)
{
	int ret = 0, retry = 1;

	if (esm.esm_ctrl.case_state < ESM_STATE_INIT ||
			esm.esm_ctrl.case_state > ESM_STATE_AUTH_DONE) {
		hdmi_wrn("dwqp esm switch initial state %d to init.\n", esm.esm_ctrl.case_state);
		esm.esm_ctrl.case_state = ESM_STATE_INIT;
	}

	while (retry > 0) {
		switch (esm.esm_ctrl.case_state) {
		case ESM_STATE_INIT:
			ret = _dwqp_esm_start_boot();
			if (ret == 0) {
				hdmi_trace("dwqp esm state switch to set capability\n");
				esm.esm_ctrl.case_state = ESM_STATE_SET_CAP;
			} else {
				hdmi_err("dwqp esm init failed, retry: %d\n", retry--);
				if (retry == 0) {
					hdmi_err("dwqp esm init failed and exit\n");
					return -1;
				}
				msleep(20);
			}
			break;

		case ESM_STATE_SET_CAP:
			msleep(20);
			ret = _dwqp_esm_state_set_cap();
			if (ret == 0) {
				esm.esm_ctrl.case_state = ESM_STATE_START_ATUH;
				hdmi_trace("dwqp esm state switch to start auth\n");
			} else {
				hdmi_err("dwqp esm set cap failed, retry: %d\n", retry--);
				if (retry == 0) {
					hdmi_err("dwqp esm set cap failed and exit\n");
					return -1;
				}
				msleep(10);
			}
			break;
		case ESM_STATE_START_ATUH:
			msleep(20);
			ret = _dwqp_esm_state_start_auth();
			if (ret == 0) {
				esm.esm_ctrl.case_state = ESM_STATE_AUTH_DONE;
				hdmi_trace("dwqp esm state switch to auth done\n");
			} else {
				if (retry > 0) {
					retry--;
					if (ret == 1) {
						hdmi_wrn("dwqp esm start auth failed, retry auth: %d\n", retry);
					} else if (ret == 2) {
						hdmi_wrn("dwqp esm start auth failed, retry set cap: %d\n", retry);
						esm.esm_ctrl.case_state = ESM_STATE_SET_CAP;
					} else {
						hdmi_err("dwqp esm start auth failed and exit\n");
						return -1;
					}
					msleep(10);
				} else {
					hdmi_err("dwqp esm start auth failed and exit\n");
					return -1;
				}
			}
			break;
		case ESM_STATE_AUTH_DONE:
			msleep(20);
			_dwqp_esm_state_auth_done();
			return 0;

		default:
			hdmi_err("dwqp esm unknown state: %d\n", esm.esm_ctrl.case_state);
			return -1;
		}
	}

	hdmi_err("dwqp esm open failed.\n");
	return -1;
}

int dwqp_hdcp2x_firmware_update(const u8 *data, size_t size)
{
	if (IS_ERR_OR_NULL(data)) {
		shdmi_err(data);
		return -1;
	}

	esm.esm_ctrl.loader_image = kzalloc(size, GFP_KERNEL);
	if (IS_ERR_OR_NULL(esm.esm_ctrl.loader_image)) {
		shdmi_err(esm.esm_ctrl.loader_image);
		return -1;
	}

	memcpy(esm.esm_ctrl.loader_image, data, size);
	esm.esm_ctrl.loader_size = (unsigned int)size;
	esm.esm_ctrl.loader_done = SHDMI_ENABLE;

	hdmi_inf("dwqp hdcp2x loading fw: 0x%x, 0x%x, 0x%x, 0x%x, 0x%x\n",
		*(esm.esm_ctrl.loader_image + 0), *(esm.esm_ctrl.loader_image + 1),
		*(esm.esm_ctrl.loader_image + 2), *(esm.esm_ctrl.loader_image + 3), *(esm.esm_ctrl.loader_image + 4));
	return 0;
}

int dwqp_hdcp2x_firmware_state(void)
{
	return esm.esm_ctrl.loader_done;
}

int dwqp_hdcp2x_exit(void)
{
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();

	if (esm.esm_addr.code.vir_addr) {
		dma_free_coherent(hdmi->dev, esm.esm_addr.code.size,
				(void *)esm.esm_addr.code.vir_addr,
				(dma_addr_t)esm.esm_addr.code.phy_addr);
		esm.esm_addr.code.vir_addr = 0;
	}

	if (esm.esm_addr.data.vir_addr) {
		dma_free_coherent(hdmi->dev, esm.esm_addr.data.size,
				(void *)esm.esm_addr.data.vir_addr,
				(dma_addr_t)esm.esm_addr.data.phy_addr);
		esm.esm_addr.data.vir_addr = 0;
	}

	return 0;
}

int dwqp_hdcp2x_init(void)
{
	struct dwqp_hdmi_s *hdmi = dwqp_get_hdmi();
	struct sunxi_esm_plat_s *plat = NULL;
	int i = 0;

	for (i = 0; i < ARRAY_SIZE(dwqp_esm_plat); i++) {
		if (hdmi->plat_id == dwqp_esm_plat[i]->plat_id) {
			plat = dwqp_esm_plat[i];
			break;
		}
	}

	if (IS_ERR_OR_NULL(plat)) {
		shdmi_err(plat);
		return -1;
	};

	esm.esm_addr.hpi_addr = hdmi->ctrl_addr + plat->esm_reg.offset;

	esm.esm_addr.code.size = plat->esm_info.code_size;
	esm.esm_addr.code.vir_addr = (unsigned int *)dma_alloc_coherent(hdmi->dev,
		esm.esm_addr.code.size, (dma_addr_t *)&esm.esm_addr.code.phy_addr, GFP_KERNEL | __GFP_ZERO);

	esm.esm_addr.data.size = PAGE_ALIGN(plat->esm_info.data_size);
	esm.esm_addr.data.vir_addr = (uintptr_t __force)dma_alloc_coherent(hdmi->dev,
		esm.esm_addr.data.size, (dma_addr_t *)&esm.esm_addr.data.phy_addr, GFP_KERNEL | __GFP_ZERO);

	hdmi_inf("[esm address] 0x%lx\n", esm.esm_addr.hpi_addr);
	hdmi_inf(" - code physical addr: 0x%x, virtual addr: 0x%p, size: %d.\n",
		esm.esm_addr.code.phy_addr, esm.esm_addr.code.vir_addr, esm.esm_addr.code.size);
	hdmi_inf(" - data physical addr: 0x%x, virtual addr: 0x%lx, size: %d.\n",
		esm.esm_addr.data.phy_addr, esm.esm_addr.data.vir_addr, esm.esm_addr.data.size);

	esm.hl_drv.hpi_read   = _esm_hpi_read;
	esm.hl_drv.hpi_write  = _esm_hpi_write;
	esm.hl_drv.data_read  = _esm_data_read;
	esm.hl_drv.data_write = _esm_data_write;
	esm.hl_drv.data_set   = _esm_data_set;
	esm.hl_drv.load_code  = _esm_load_code;
	esm.hl_drv.get_data_size      = _esm_get_data_size;
	esm.hl_drv.get_code_phys_addr = _esm_get_code_addr;
	esm.hl_drv.get_data_phys_addr = _esm_get_data_addr;
	esm.hl_drv.idle     = NULL;
	esm.hl_drv.instance = NULL;

	esm.esm_ctrl.case_state = ESM_STATE_INIT;
	esm.esm_ctrl.protocol = HL_HDCP_PROTOCOL_HDMI;
	esm.esm_pairing.size = PAIRDATA_SIZE;

	hdmi_inf("dwqp hdcp2x init done\n");
	return 0;
}
