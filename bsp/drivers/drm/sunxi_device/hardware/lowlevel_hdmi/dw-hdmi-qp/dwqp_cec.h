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

#ifndef _DWQP_CEC_H_
#define _DWQP_CEC_H_

/**
 * dwqp_cec_receive_msg - Receive CEC message
 * @buf: Buffer to store received CEC message
 * @buf_size: Size of the buffer
 *
 * Receives message from CEC hardware and stores it into the provided buffer.
 * First acquires the buffer lock, then reads the length of the received message,
 * copies message data into the buffer, and finally releases the buffer lock.
 *
 * @return: Number of bytes received on success, negative value on failure
 */
int dwqp_cec_receive_msg(u8 *buf, u8 buf_size);

/**
 * dwqp_cec_send_msg - Send CEC message
 * @buf: Buffer containing CEC message to send
 * @len: Length of the message to send
 * @times: Wait bit time type (3bit/5bit/7bit)
 *
 * Sends the provided CEC message onto the CEC bus.
 * Sets the wait bit time type according to the times parameter,
 * writes message data into the transmit buffer, sets transmit length and frame type,
 * and finally initiates the sending process.
 *
 * @return: Number of bytes sent on success, negative value on failure
 */
int dwqp_cec_send_msg(u8 *buf, u8 len, u8 times);

/**
 * dwqp_cec_set_logical_addr - Set CEC logical address
 * @addr: Logical address to set (bitmask format)
 *
 * Sets the provided logical address into the CEC hardware.
 * Logical addresses are stored in bitmask form, where each bit represents
 * a logical address.
 */
void dwqp_cec_set_logical_addr(u16 addr);

/**
 * dwqp_cec_get_logical_addr - Get CEC logical address
 *
 * Reads the currently configured logical address from CEC hardware.
 * Scans the bitmask to find the lowest set bit, representing the currently
 * used logical address.
 *
 * @return: Configured logical address, or 16 if no address is set
 */
u16 dwqp_cec_get_logical_addr(void);

/**
 * dwqp_cec_get_irq - Get CEC interrupt status
 *
 * Reads and clears the CEC interrupt status register, determining the interrupt type.
 *
 * @return: Interrupt type code, corresponding to different CEC events (transmit complete,
 *          receive complete, etc.)
 */
u32 dwqp_cec_get_irq(void);

/**
 * dwqp_cec_on - Enable CEC functionality
 *
 * Initializes and enables CEC hardware. This includes:
 * - Configuring CEC top control registers (reset, enable)
 * - Clearing interrupt status
 * - Initializing control registers and locks
 * - Setting default logical address
 * - Enabling various interrupt sources
 *
 * @return: 0 on success
 */
int dwqp_cec_on(void);

/**
 * dwqp_cec_off - Disable CEC functionality
 *
 * Disables CEC hardware. This includes:
 * - Disabling all interrupt sources
 * - Clearing logical address
 * - Clearing interrupt status
 * - Disabling CEC top control (reset, disable)
 *
 * @return: 0 on success
 */
int dwqp_cec_off(void);

/**
 * dwqp_cec_dump - Dump CEC related information
 * @buf: Buffer to store dumped information
 *
 * @return: Number of bytes written to buffer
 */
ssize_t dwqp_cec_dump(char *buf);

/**
 * dwqp_cec_exit - Cleanup CEC subsystem
 *
 * Cleans up CEC subsystem resources, including:
 * - Unmapping CEC register address space if it was mapped
 *
 * @return: 0 on success
 */
int dwqp_cec_exit(void);

/**
 * dwqp_cec_init - Initialize CEC subsystem
 *
 * Initializes the CEC subsystem, including:
 * - Getting HDMI device information
 * - Finding corresponding CEC platform data based on platform ID
 * - Mapping CEC register address space
 *
 * @return: 0 on success, negative value on failure
 */
int dwqp_cec_init(void);

/*******************************************************************************
 * @desc: assist cec top register bank
 ******************************************************************************/
#define CECTOP_CONTROL               (0x0000)
#define CECTOP_RSTN_MASK                      BIT(9)
#define CECTOP_EN_MASK                        BIT(8)
#define CECTOP_SW_MASK                        BIT(4)
#define CECTOP_SW_RSTN_MASK                   BIT(2)

#define CECTOP_INT_STS               (0x0004)
#define CECTOP_RISING_EDGE_INT_STS_MASK       BIT(1)
#define CECTOP_FALLING_EDGE_INT_STS_MASK      BIT(0)

#define CECTOP_INT_EN                (0x0008)
#define CECTOP_RISING_EDGE_INT_EN_MASK        BIT(1)
#define CECTOP_FALLING_EDGE_INT_EN_MASK       BIT(0)

#define CECTOP_DEBOUNCE_CTRL         (0x000C)
#define CECTOP_DEBOUNCE_BYPASS_EN_MASK        BIT(0)

#define CECTOP_RISING_DEBOUNCE       (0x0010)
#define CECTOP_RISING_DEBOUNCE_CNT_MASK       (0xFFFFFFFF)

#define CECTOP_FALLING_DEBOUNCE      (0x0014)
#define CECTOP_FALLING_DEBOUNCE_CNT_MASK      (0xFFFFFFFF)

#define CECTOP_CONTROL2              (0x0018)
#define CECTOP_INPUT_CONTROL_MASK             (BIT(3) | BIT(2))
#define CECTOP_OUTPUT_SET_BIT_MASK            BIT(1)
#define CECTOP_INPUT_STATUS_MASK              BIT(0)

/*******************************************************************************
 * @desc: assist cec control register bank
 ******************************************************************************/
#define HWCEC_OFFSET(x)      (x + 0x100)

#define HWCEC_INT_STS                HWCEC_OFFSET(0x0000)
#define HWCEC_RCV_ERR_INT_STS_MASK            BIT(6)
#define HWCEC_SEND_ERR_INT_STS_MASK           BIT(5)
#define HWCEC_ARBLST_INT_STS_MASK             BIT(4)
#define HWCEC_NACK_INT_STS_MASK               BIT(3)
#define HWCEC_RCV_DONE_INT_STS_MASK           BIT(2)
#define HWCEC_SEND_DONE_INT_STS_MASK          BIT(1)
#define HWCEC_WAKEUP_INT_STS_MASK             BIT(0)

#define HWCEC_INT_EN                 HWCEC_OFFSET(0x0004)
#define HWCEC_RCV_ERR_INT_EN_MASK             BIT(6)
#define HWCEC_SEND_ERR_INT_EN_MASK            BIT(5)
#define HWCEC_ARBLST_INT_EN_MASK              BIT(4)
#define HWCEC_NACK_INT_EN_MASK                BIT(3)
#define HWCEC_RCV_DONE_INT_EN_MASK            BIT(2)
#define HWCEC_SEND_DONE_INT_EN_MASK           BIT(1)
#define HWCEC_WAKEUP_INT_EN_MASK              BIT(0)

#define HWCEC_CTRL                   HWCEC_OFFSET(0x0010)
#define HWCEC_SLOW_DRIVE_DISABLED_MASK        BIT(5)
#define HWCEC_STANDBY_MASK                    BIT(4)
#define HWCEC_BC_NACK_MASK                    BIT(3)
#define HWCEC_FRAMETYPE_MASK                  (BIT(2) | BIT(1))
#define HWCEC_SEND_MASK                       BIT(0)

#define HWCEC_INT_MASK               HWCEC_OFFSET(0x0014)
#define HWCEC_WAKEUP_INT_MASK                 BIT(6)
#define HWCEC_RCV_ERR_INT_MASK                BIT(5)
#define HWCEC_SEND_ERR_INT_MASK               BIT(4)
#define HWCEC_ARB_LST_INT_MASK                BIT(3)
#define HWCEC_NACK_INT_MASK                   BIT(2)
#define HWCEC_RCV_DONE_INT_MASK               BIT(1)
#define HWCEC_SEND_DONE_INT_MASK              BIT(0)

#define HWCEC_ADDR_L                 HWCEC_OFFSET(0x0018)
#define HWCEC_LADDR_MASK                      (0xFF)

#define HWCEC_ADDR_H                 HWCEC_OFFSET(0x001C)
#define HWCEC_HADDR_MASK                      (0xFF)

#define HWCEC_SEND_LENGTH            HWCEC_OFFSET(0x0020)
#define HWCEC_SEND_LEN_MASK                   (0x1F)

#define HWCEC_RECEIVE_LENGTH         HWCEC_OFFSET(0x0024)
#define HWCEC_RECEIVE_LEN_MASK                (0x1F)

#define HWCEC_LOCK                   HWCEC_OFFSET(0x0028)
#define HWCEC_LOCK_MASK                       BIT(0)

#define HWCEC_WAKEUP_CONTROL         HWCEC_OFFSET(0x002C)
#define HWCEC_WAKEUP_OPCODE_86_MASK           BIT(7)
#define HWCEC_WAKEUP_CPCODE_82_MASK           BIT(6)
#define HWCEC_WAKEUP_OPCODE_70_MASK           BIT(5)
#define HWCEC_WAKEUP_OPCODE_44_MASK           BIT(4)
#define HWCEC_WAKEUP_OPCODE_42_MASK           BIT(3)
#define HWCEC_WAKEUP_OPCODE_41_MASK           BIT(2)
#define HWCEC_WAKEUP_OPCODE_0D_MASK           BIT(1)
#define HWCEC_WAKEUP_OPCODE_04_MASK           BIT(0)

#define HWCEC_SEND_DATA              HWCEC_OFFSET(0x0030)
#define HWCEC_SEND_DATA_INDEX(x)     (HWCEC_SEND_DATA + (x * 0x0004))
#define HWCEC_SEND_DATA_MASK                  (0xFF)

#define HWCEC_RECEIVE_DATA           HWCEC_OFFSET(0x0070)
#define HWCEC_RECEIVE_DATA_INDEX(x)  (HWCEC_RECEIVE_DATA + (x * 0x0004))
#define HWCEC_RECEIVE_DATA_MASK               (0xFF)

#endif /* _DWQP_CEC_H_ */
