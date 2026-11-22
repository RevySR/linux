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

#ifndef _TROOT_SYSTEM_HPI_H_
#define _TROOT_SYSTEM_HPI_H_

// TODO add
#define TROOT_APPID_MAX 4

/* System defined HPI bits */
#ifdef LINUX_TEST
/* For off target testing, need the hpi to be a different address than the CPU. */
#define TROOT_REG_HOST_IRQ_EN(_hpi_)           ((_hpi_) + 0x11)
#else
#define TROOT_REG_HOST_IRQ_EN(_hpi_)           ((_hpi_) + 0x10)
#endif
#define TROOT_REG_HOST_IRQ_EN_USER_BIT         0
#define TROOT_REG_HOST_IRQ_EN_USER_SIZE        16
#define TROOT_REG_HOST_IRQ_EN_MB_MSG_BIT       16
#define TROOT_REG_HOST_IRQ_EN_MB_MSG_SIZE      1
#define TROOT_REG_HOST_IRQ_EN_MB_RTN_BIT       17
#define TROOT_REG_HOST_IRQ_EN_MB_RTN_SIZE      1
#define TROOT_REG_HOST_IRQ_EN_SEMA_ACQ_BIT     18
#define TROOT_REG_HOST_IRQ_EN_SEMA_ACQ_SIZE    1
#define TROOT_REG_HOST_IRQ_EN_SEMA_LOST_BIT    19
#define TROOT_REG_HOST_IRQ_EN_SEMA_LOST_SIZE   1
#define TROOT_REG_HOST_IRQ_EN_OOB_BIT          20
#define TROOT_REG_HOST_IRQ_EN_OOB_SIZE         1
#define TROOT_REG_HOST_IRQ_EN_ERR_BIT          21
#define TROOT_REG_HOST_IRQ_EN_ERR_SIZE         1
#define TROOT_REG_HOST_IRQ_EN_GLBL_BIT         31
#define TROOT_REG_HOST_IRQ_EN_GLBL_SIZE        1

#define TROOT_REG_HOST_IRQ_STAT(_hpi_)         ((_hpi_) + 0x14)
#define TROOT_REG_HOST_IRQ_STAT_USER_BIT       0
#define TROOT_REG_HOST_IRQ_STAT_USER_SIZE      16
#define TROOT_REG_HOST_IRQ_STAT_MB_MSG_BIT     16
#define TROOT_REG_HOST_IRQ_STAT_MB_MSG_SIZE    1
#define TROOT_REG_HOST_IRQ_STAT_MB_RTN_BIT     17
#define TROOT_REG_HOST_IRQ_STAT_MB_RTN_SIZE    1
#define TROOT_REG_HOST_IRQ_STAT_SEMA_ACQ_BIT   18
#define TROOT_REG_HOST_IRQ_STAT_SEMA_ACQ_SIZE  1
#define TROOT_REG_HOST_IRQ_STAT_SEMA_LOST_BIT  19
#define TROOT_REG_HOST_IRQ_STAT_SEMA_LOST_SIZE 1
#define TROOT_REG_HOST_IRQ_STAT_OOB_BIT        20
#define TROOT_REG_HOST_IRQ_STAT_OOB_SIZE       1
#define TROOT_REG_HOST_IRQ_STAT_ERR_BIT        21
#define TROOT_REG_HOST_IRQ_STAT_ERR_SIZE       1

#define TROOT_REG_HOST_CTRL(_hpi_)             ((_hpi_) + 0x2c)
#define TROOT_REG_HOST_CTRL_FW_VLD_BIT         0
#define TROOT_REG_HOST_CTRL_FW_VLD_SIZE        1


/* User defined HPI bits */
#define TROOT_SYSTEM_HPI_INTERRUPT_BASE_USER_DEFINED_MASK 0x0000ffff
#define TROOT_SYSTEM_HPI_INTERRUPT_BASE_LOG_NOTIFY_BITPOS 0    //Log notify
#define TROOT_SYSTEM_HPI_INTERRUPT_BASE_RESEED_BITPOS     1    //RNG reseed notify
#define TROOT_SYSTEM_HPI_INTERRUPT_BASE_NOTIFY_BITPOS     2    //Generic system cmd notify
#define TROOT_SYSTEM_HPI_INTERRUPT_BASE_LOG_NOTIFY_MASK   (1ul << TROOT_SYSTEM_HPI_INTERRUPT_BASE_LOG_NOTIFY_BITPOS)
#define TROOT_SYSTEM_HPI_INTERRUPT_BASE_RESEED_MASK       (1ul << TROOT_SYSTEM_HPI_INTERRUPT_BASE_RESEED_BITPOS)
#define TROOT_SYSTEM_HPI_INTERRUPT_BASE_NOTIFY_MASK       (1ul << TROOT_SYSTEM_HPI_INTERRUPT_BASE_NOTIFY_BITPOS)
#define TROOT_SYSTEM_HPI_INTERRUPT_BASE_MASK              (TROOT_SYSTEM_HPI_INTERRUPT_BASE_LOG_NOTIFY_MASK | \
															TROOT_SYSTEM_HPI_INTERRUPT_BASE_RESEED_MASK | \
															TROOT_SYSTEM_HPI_INTERRUPT_BASE_NOTIFY_MASK)
#define TROOT_SYSTEM_HPI_INTERRUPT_BASE_NUM_PINS          3

#endif
