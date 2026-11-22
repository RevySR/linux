/* SPDX-License-Identifier: GPL-2.0 */
/*
 * sunxi's Remote Processor Share Interrupt Platform Head File
 *
 * Copyright (C) 2025 Allwinnertech - All Rights Reserved
 *
 * Author: zhangyuanjing <zhangyuanjing@allwinnertech.com>
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */

#ifndef _SUN252IW1_SHARE_INTERRUPT_DT_H
#define _SUN252IW1_SHARE_INTERRUPT_DT_H

#define C907_IRQn(hw_irq_id) (hw_irq_id)
#define E907_IRQn(major, sub) ((major)*100 + (sub))

/* sunxi share-interrupt format
 * major type remote_core_irq flags
 *
 * Generic Type Define
 * type = 0x0 --- normal irq
 *
 * GPIO Type Define
 * type = 0x1 --- GPIOA
 * type = 0x2 --- GPIOB
 * type = 0x3 --- GPIOC
 * type = 0x4 --- GPIOD
 * type = 0x5 --- GPIOE
 * type = 0x6 --- GPIOF
 * type = 0x7 --- GPIOG
 * type = 0x8 --- GPIOH
 * type = 0x9 --- GPIOI
 * type = 0xa --- GPIOJ
 * type = 0xb --- GPIOK
 * type = 0xc --- GPIOL
 * type = 0xd --- GPIOM
 * type = 0xe --- GPION
 */

#define C907_PA_IRQ_NUM C907_IRQn(67)
#define C907_PC_IRQ_NUM C907_IRQn(71)
#define C907_PD_IRQ_NUM C907_IRQn(73)
#define C907_PE_IRQ_NUM C907_IRQn(75)
#define C907_PF_IRQ_NUM C907_IRQn(77)
#define C907_PG_IRQ_NUM C907_IRQn(79)
#define C907_PH_IRQ_NUM C907_IRQn(81)
#define C907_PI_IRQ_NUM C907_IRQn(83)
#define C907_PL_IRQ_NUM C907_IRQn(85)

#define E907_PA_IRQ_NUM E907_IRQn(83, 0)
#define E907_PC_IRQ_NUM E907_IRQn(87, 0)
#define E907_PD_IRQ_NUM E907_IRQn(89, 0)
#define E907_PE_IRQ_NUM E907_IRQn(91, 0)
#define E907_PF_IRQ_NUM E907_IRQn(93, 0)
#define E907_PG_IRQ_NUM E907_IRQn(95, 0)
#define E907_PH_IRQ_NUM E907_IRQn(97, 0)
#define E907_PI_IRQ_NUM E907_IRQn(99, 0)
#define E907_PL_IRQ_NUM E907_IRQn(101, 0)

#endif /* _SUN252IW1_SHARE_INTERRUPT_DT_H */
