/* SPDX-License-Identifier: GPL-2.0 */
/* Copyright(c) 2020 - 2023 Allwinner Technology Co.,Ltd. All rights reserved. */
/*
 * Allwinner's errcode for mmc
 *
 * Copyright (c) 2023, zhouguofeng <zhouguofeng@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License for
 * more details.
 *
 */

#ifndef __SUNXI_ERR_MMC_H__
#define __SUNXI_ERR_MMC_H__

enum sunxi_err_mmc_func {
    MMC_IRQ       = 0x0,
    MMC_ECC,
    MMC_CARD_IS_BUSY,
    MMC_VOLTAGE_SWITCH,
    MMC_MEM_INIT,
    MMC_DMA_INIT,
    MMC_DMA_TRANS,
    MMC_CLK_EN,
    MMC_CLK_SET,
    MMC_CLK_SET_PARENT,
    MMC_CLK_GET,
    MMC_OCLK_EN,
    MMC_PINCTRL_SET,
    MMC_REGULATOR_SET,
    MMC_RESET_HOST,
    MMC_RESET_DMA,
    MMC_RESET_FIFO,
    MMC_PROBE,
    MMC_SET_CLK_DLY,
    MMC_SET_OCLK,
    MMC_GET_CMD_DLY,
    MMC_CHK_CMD11_TIMEOUT,
    MMC_CHK_RSP_TIMEOUT,
    MMC_CHK_R1_TIMEOUT,
    MMC_TIMEOUT_HANDLE,
    MMC_MAP_DMA,
    MMC_SEND_CMD,
    MMC_DUMP_ERRINFO,
    MMC_HANDLE_BTOM_HALF,
    MMC_EXECUTE_TUNNING,
    MMC_TUNNING_SET_DL,
    MMC_TUNNING_GET_DELAY,
    MMC_PARSE_CMD,
    MMC_CQE_DISABLE,
    MMC_RESOURCE_REQUEST,
    MMC_RSP,
    MMC_REQ_PARA,
    MMC_WBCLR,

};

enum sunxi_err_mmc {
    /* HW */
    E_MMC_HW_IRQ                        = E_MMC_HW_ERR0 | E_USER(MMC_IRQ),
    E_MMC_HW_ECC                        = E_MMC_HW_ERR0 | E_USER(MMC_ECC),
    /* SW_DEP */
    E_MMC_SWDEP_VOLTAGE_SWITCH          = E_MMC_SW_DEP_ERR0 | E_USER(MMC_VOLTAGE_SWITCH),
    E_MMC_SWDEP_MEM_INIT                = E_MMC_SW_DEP_ERR0 | E_USER(MMC_MEM_INIT),
    E_MMC_SWDEP_CLK_EN                  = E_MMC_SW_DEP_ERR0 | E_USER(MMC_CLK_EN),
    E_MMC_SWDEP_CLK_SET                 = E_MMC_SW_DEP_ERR0 | E_USER(MMC_CLK_SET),
    E_MMC_SWDEP_CLK_SET_PARENT          = E_MMC_SW_DEP_ERR0 | E_USER(MMC_CLK_SET_PARENT),
    E_MMC_SWDEP_CLK_GET                 = E_MMC_SW_DEP_ERR0 | E_USER(MMC_CLK_GET),
    E_MMC_SWDEP_OCLK_EN                 = E_MMC_SW_DEP_ERR0 | E_USER(MMC_OCLK_EN),
    E_MMC_SWDEP_PINCTRL_SET             = E_MMC_SW_DEP_ERR0 | E_USER(MMC_PINCTRL_SET),
    E_MMC_SWDEP_RESET_HOST              = E_MMC_SW_DEP_ERR0 | E_USER(MMC_RESET_HOST),
    E_MMC_SWDEP_RESET_DMA               = E_MMC_SW_DEP_ERR0 | E_USER(MMC_RESET_DMA),
    E_MMC_SWDEP_RESET_FIFO              = E_MMC_SW_DEP_ERR0 | E_USER(MMC_RESET_FIFO),
    E_MMC_SWDEP_HANDLE_BTOM_HALF        = E_MMC_SW_DEP_ERR0 | E_USER(MMC_HANDLE_BTOM_HALF),
    E_MMC_SWDEP_EXECUTE_TUNNING         = E_MMC_SW_DEP_ERR0 | E_USER(MMC_EXECUTE_TUNNING),
    E_MMC_SWDEP_REGULATOR_SET           = E_MMC_SW_DEP_ERR0 | E_USER(MMC_REGULATOR_SET),
    E_MMC_SWDEP_DMA_INIT                = E_MMC_SW_DEP_ERR0 | E_USER(MMC_DMA_INIT),
    /* SW_SYS */
    E_MMC_SWSYS_PROBE                   = E_MMC_SW_SYS_ERR0 | E_USER(MMC_PROBE),
    E_MMC_SWSYS_MAP_DMA                 = E_MMC_SW_SYS_ERR0 | E_USER(MMC_MAP_DMA),
    E_MMC_SWSYS_IRQ                     = E_MMC_SW_SYS_ERR0 | E_USER(MMC_IRQ),
    E_MMC_SWSYS_DMA_INIT                = E_MMC_SW_SYS_ERR0 | E_USER(MMC_DMA_INIT),
    E_MMC_SWSYS_RESOURCE_REQUEST        = E_MMC_SW_SYS_ERR0 | E_USER(MMC_RESOURCE_REQUEST),
    E_MMC_SWSYS_OCLK_EN                 = E_MMC_SW_SYS_ERR0 | E_USER(MMC_OCLK_EN),
    E_MMC_SWSYS_MEM_INIT                = E_MMC_SW_SYS_ERR0 | E_USER(MMC_MEM_INIT),
    /* SW_ARG */
    E_MMC_SWARG_RESOURCE_REQUEST        = E_MMC_SW_ARG_ERR0 | E_USER(MMC_RESOURCE_REQUEST),
    E_MMC_SWARG_SET_CLK_DLY             = E_MMC_SW_ARG_ERR0 | E_USER(MMC_SET_CLK_DLY),
    E_MMC_SWARG_SET_OCLK                = E_MMC_SW_ARG_ERR0 | E_USER(MMC_SET_OCLK),
    E_MMC_SWARG_GET_CMD_DLY             = E_MMC_SW_ARG_ERR0 | E_USER(MMC_GET_CMD_DLY),
    E_MMC_SWARG_DMA_INIT                = E_MMC_SW_ARG_ERR0 | E_USER(MMC_DMA_INIT),
    E_MMC_SWARG_MAP_DMA                 = E_MMC_SW_ARG_ERR0 | E_USER(MMC_MAP_DMA),
    E_MMC_SWARG_PARSE_CMD               = E_MMC_SW_ARG_ERR0 | E_USER(MMC_PARSE_CMD),
    E_MMC_SWARG_RSP                     = E_MMC_SW_ARG_ERR0 | E_USER(MMC_RSP),
    /* OTHER */
    E_MMC_OTHER_PROBE                   = E_MMC_OTHER_ERR0 | E_USER(MMC_PROBE),
    E_MMC_OTHER_CHK_CMD11_TIMEOUT       = E_MMC_OTHER_ERR0 | E_USER(MMC_CHK_CMD11_TIMEOUT),
    E_MMC_OTHER_CHK_RSP_TIMEOUT         = E_MMC_OTHER_ERR0 | E_USER(MMC_CHK_RSP_TIMEOUT),
    E_MMC_OTHER_CHK_R1_TIMEOUT          = E_MMC_OTHER_ERR0 | E_USER(MMC_CHK_R1_TIMEOUT),
    E_MMC_OTHER_TIMEOUT_HANDLE          = E_MMC_OTHER_ERR0 | E_USER(MMC_TIMEOUT_HANDLE),
    E_MMC_OTHER_MAP_DMA                 = E_MMC_OTHER_ERR0 | E_USER(MMC_MAP_DMA),
    E_MMC_OTHER_SEND_CMD                = E_MMC_OTHER_ERR0 | E_USER(MMC_SEND_CMD),
    E_MMC_OTHER_DUMP_ERRINFO            = E_MMC_OTHER_ERR0 | E_USER(MMC_DUMP_ERRINFO),
    E_MMC_OTHER_HANDLE_BTOM_HALF        = E_MMC_OTHER_ERR0 | E_USER(MMC_HANDLE_BTOM_HALF),
    E_MMC_OTHER_TUNNING_SET_DL          = E_MMC_OTHER_ERR0 | E_USER(MMC_TUNNING_SET_DL),
    E_MMC_OTHER_TUNNING_GET_DELAY       = E_MMC_OTHER_ERR0 | E_USER(MMC_TUNNING_GET_DELAY),
    E_MMC_OTHER_PARSE_CMD               = E_MMC_OTHER_ERR0 | E_USER(MMC_PARSE_CMD),
    E_MMC_OTHER_CQE_DISABLE             = E_MMC_OTHER_ERR0 | E_USER(MMC_CQE_DISABLE),
    E_MMC_OTHER_REQ_PARA                = E_MMC_OTHER_ERR0 | E_USER(MMC_REQ_PARA),
    E_MMC_OTHER_WBCLR                   = E_MMC_OTHER_ERR0 | E_USER(MMC_WBCLR),
    E_MMC_OTHER_DMA_TRANS               = E_MMC_OTHER_ERR0 | E_USER(MMC_DMA_TRANS),
    E_MMC_OTHER_CARD_IS_BUSY            = E_MMC_OTHER_ERR0 | E_USER(MMC_CARD_IS_BUSY),
    E_MMC_OTHER_DMA_INIT                = E_MMC_OTHER_ERR0 | E_USER(MMC_DMA_INIT),
};

#endif