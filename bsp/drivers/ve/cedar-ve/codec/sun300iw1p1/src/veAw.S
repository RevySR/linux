	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.globl	VeGetIcVeVersion
	.type	VeGetIcVeVersion, @function
VeGetIcVeVersion:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	lw	a1,4(a0)
	lw	a0,0(a0)
	addi	sp,sp,16
	jr	ra
	.size	VeGetIcVeVersion, .-VeGetIcVeVersion
	.align	1
	.globl	VeGetDramType
	.type	VeGetDramType, @function
VeGetDramType:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	lw	a0,64(a0)
	addi	sp,sp,16
	jr	ra
	.size	VeGetDramType, .-VeGetDramType
	.align	1
	.globl	VeGetPhyOffset
	.type	VeGetPhyOffset, @function
VeGetPhyOffset:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	lw	a0,68(a0)
	addi	sp,sp,16
	jr	ra
	.size	VeGetPhyOffset, .-VeGetPhyOffset
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: **** VeSetEnableAfbcFlag: %d\n"
	.text
	.align	1
	.globl	VeSetEnableAfbcFlag
	.type	VeSetEnableAfbcFlag, @function
VeSetEnableAfbcFlag:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	mv	s2,a0
	mv	s1,a1
	bgtu	a4,a5,.L8
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,12(a1)
	mv	a5,s1
	addi	a4,a4,-2006
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L8:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	s1,44(s2)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeSetEnableAfbcFlag, .-VeSetEnableAfbcFlag
	.section	.rodata.str1.4
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: **** VeSetAdjustDramSpeedFlag: %d\n"
	.text
	.align	1
	.globl	VeSetAdjustDramSpeedFlag
	.type	VeSetAdjustDramSpeedFlag, @function
VeSetAdjustDramSpeedFlag:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	mv	s2,a0
	mv	s1,a1
	bgtu	a4,a5,.L11
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+20)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	lw	a1,12(a1)
	mv	a5,s1
	addi	a4,a4,-1997
	addi	a3,a3,%lo(.LANCHOR0+20)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	.align	1
.L11:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	s1,84(s2)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeSetAdjustDramSpeedFlag, .-VeSetAdjustDramSpeedFlag
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: \033[40;31mwait vcu interrupt timeout, ret = %d\033[0m\n"
	.text
	.align	1
	.globl	VeWaitInterruptVcu
	.type	VeWaitInterruptVcu, @function
VeWaitInterruptVcu:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	li	a1,4096
	li	a2,1
	addi	a1,a1,-2047
	li	s1,0
	call	rt_cedardev_ioctl
	bgt	a0,zero,.L13
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	li	s1,-1
	bgtu	a3,a4,.L13
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a0
	lui	a3,%hi(.LANCHOR0+48)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	lw	a1,24(a1)
	li	a4,1781
	addi	a3,a3,%lo(.LANCHOR0+48)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L13:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeWaitInterruptVcu, .-VeWaitInterruptVcu
	.section	.rodata.str1.4
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: \033[40;31mwait Csi interrupt timeout, ret = %d\033[0m\n"
	.text
	.align	1
	.globl	VeWaitInterruptCsi
	.type	VeWaitInterruptCsi, @function
VeWaitInterruptCsi:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	mv	a2,a1
	lw	a0,4(a5)
	li	a1,4096
	addi	a1,a1,-1792
	li	s1,0
	call	rt_cedardev_ioctl
	bgt	a0,zero,.L18
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	li	s1,-1
	bgtu	a3,a4,.L18
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a0
	lui	a3,%hi(.LANCHOR0+68)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a1,24(a1)
	li	a4,1798
	addi	a3,a3,%lo(.LANCHOR0+68)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L18:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeWaitInterruptCsi, .-VeWaitInterruptCsi
	.align	1
	.globl	VeAllocaPageBuf
	.type	VeAllocaPageBuf, @function
VeAllocaPageBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	mv	a2,a1
	li	a1,1824
	call	rt_cedardev_ioctl
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VeAllocaPageBuf, .-VeAllocaPageBuf
	.align	1
	.globl	VeRecPageBuf
	.type	VeRecPageBuf, @function
VeRecPageBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	mv	a2,a1
	li	a1,1825
	call	rt_cedardev_ioctl
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VeRecPageBuf, .-VeRecPageBuf
	.align	1
	.globl	VeFreePageBuf
	.type	VeFreePageBuf, @function
VeFreePageBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	mv	a2,a1
	li	a1,1826
	call	rt_cedardev_ioctl
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VeFreePageBuf, .-VeFreePageBuf
	.align	1
	.globl	VeGetIommuAddr
	.type	VeGetIommuAddr, @function
VeGetIommuAddr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	mv	a2,a1
	li	a1,1282
	call	rt_cedardev_ioctl
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeGetIommuAddr, .-VeGetIommuAddr
	.align	1
	.globl	VeFreeIommuAddr
	.type	VeFreeIommuAddr, @function
VeFreeIommuAddr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	mv	a2,a1
	li	a1,1283
	call	rt_cedardev_ioctl
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFreeIommuAddr, .-VeFreeIommuAddr
	.align	1
	.globl	VeSetDramType
	.type	VeSetDramType, @function
VeSetDramType:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lui	s2,%hi(.LANCHOR1)
	sw	ra,28(sp)
	addi	s3,s2,%lo(.LANCHOR1)
	mv	s1,a0
	lw	a0,20(s3)
	call	mutex_lock
	lw	a4,64(s1)
	li	a2,6
	lw	a5,8(s3)
	addi	a3,s2,%lo(.LANCHOR1)
	bgtu	a4,a2,.L34
	lui	a2,%hi(.L36)
	addi	a2,a2,%lo(.L36)
	lea.w	a4,a2,a4
	lw	a4,0(a4)
	jr	a4
	.section	.rodata
	.align	2
	.align	2
.L36:
	.word	.L41
	.word	.L40
	.word	.L40
	.word	.L45
	.word	.L38
	.word	.L37
	.word	.L35
	.text
	.align	1
.L41:
	lw	a4,0(a5)
	li	a2,-196608
	addi	a2,a2,-1
	and	a4,a4,a2
	.align	1
.L51:
	sw	a4,0(a5)
	.align	1
.L34:
	lw	a0,20(a3)
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L40:
	lw	a4,0(a5)
	li	a2,-196608
	addi	a2,a2,-1
	and	a4,a4,a2
	li	a2,65536
	.align	1
.L52:
	or	a4,a4,a2
	j	.L51
	.align	1
.L38:
	li	a4,135168
	lw	a1,0(s1)
	addi	a4,a4,272
	lw	a2,4(s1)
	bne	a1,a4,.L48
	li	a4,196608
	addi	a4,a4,273
	beq	a2,a4,.L35
	.align	1
.L48:
	li	a4,135168
	addi	a0,a4,528
	bne	a1,a0,.L45
	addi	a4,a4,272
	bne	a2,a4,.L45
	.align	1
.L35:
	lw	a4,0(a5)
	li	a2,196608
	j	.L52
	.align	1
.L37:
	li	a4,135168
	lw	a1,0(s1)
	addi	a4,a4,272
	lw	a2,4(s1)
	bne	a1,a4,.L49
	li	a4,196608
	addi	a4,a4,273
	beq	a2,a4,.L45
	.align	1
.L49:
	li	a4,135168
	addi	a0,a4,528
	bne	a1,a0,.L35
	addi	a4,a4,272
	bne	a2,a4,.L35
	.align	1
.L45:
	lw	a4,0(a5)
	li	a2,-196608
	addi	a2,a2,-1
	and	a4,a4,a2
	li	a2,131072
	j	.L52
	.size	VeSetDramType, .-VeSetDramType
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set ddr mode %d is unknow\n\033[0m\n"
	.text
	.align	1
	.globl	VeSetDdrMode
	.type	VeSetDdrMode, @function
VeSetDdrMode:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a4,10
	sw	a1,64(a0)
	mv	s1,a0
	bleu	a1,a4,.L54
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L55
	lui	a0,%hi(CDC_LOG_LEVEL_NAME)
	addi	a0,a0,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a1
	lui	a3,%hi(.LANCHOR0+88)
	lw	a1,24(a0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	li	a4,2028
	addi	a3,a3,%lo(.LANCHOR0+88)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L55:
	li	a5,5
	sw	a5,64(s1)
	.align	1
.L54:
	mv	a0,s1
	call	VeSetDramType
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeSetDdrMode, .-VeSetDdrMode
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC7:
	.string	"ve global not reset"
	.align	2
.LC8:
	.string	"\n"
	.text
	.align	1
	.type	resetDecAndEnc, @function
resetDecAndEnc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	mv	s1,a0
	bgtu	a4,a5,.L58
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+104)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,731
	addi	a3,a3,%lo(.LANCHOR0+104)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L58:
	li	a5,4096
	lw	a4,0(s1)
	addi	a5,a5,1635
	bne	a4,a5,.L61
	lw	a5,4(s1)
	beq	a5,zero,.L57
	.align	1
.L61:
	mv	a0,s1
	call	VeSetDramType
	.align	1
.L57:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	resetDecAndEnc, .-resetDecAndEnc
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: VeResetForce\n"
	.text
	.align	1
	.globl	VeResetForce
	.type	VeResetForce, @function
VeResetForce:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	mv	s1,a0
	bgtu	a4,a5,.L64
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+120)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC9)
	lw	a1,12(a5)
	li	a4,1737
	addi	a3,a3,%lo(.LANCHOR0+120)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L64:
	mv	a0,s1
	call	resetDecAndEnc
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeResetForce, .-VeResetForce
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"Idle mode(%d)"
	.text
	.align	1
	.type	readSyncIdle, @function
readSyncIdle:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	sw	s3,28(sp)
	lui	s2,%hi(.LANCHOR1)
	addi	s2,s2,%lo(.LANCHOR1)
	mv	s1,a0
	lw	a0,20(s2)
	call	mutex_lock
	lw	a0,20(s2)
	lw	s3,8(s2)
	call	mutex_unlock
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L67
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+136)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,345
	addi	a3,a3,%lo(.LANCHOR0+136)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	mv	a1,s1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L67:
	li	a5,1
	beqc	s1,1,.L68
	addi	s1,s1,-2
	bleu	s1,a5,.L69
	.align	1
.L68:
	lw	a5,4(s3)
	bfoz	a5,a5,12,12
	sw	a5,-36(s0)
	.align	1
.L69:
	lw	a0,-36(s0)
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
	.size	readSyncIdle, .-readSyncIdle
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"pVeContext(%px), nGroupId(%d), vcu flag(%u)"
	.align	2
.LC12:
	.string	"p(%p)->nGroupId(%d-0x%zx)"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: \033[40;31mmatch nGroupId and register addr failed, id = %d\033[0m\n"
	.text
	.align	1
	.globl	VeGetGroupRegAddr
	.type	VeGetGroupRegAddr, @function
VeGetGroupRegAddr:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	lui	a5,%hi(.LANCHOR1)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lw	s1,8(a5)
	li	a5,2
	mv	s4,a0
	mv	s2,a1
	bgtu	a4,a5,.L72
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+152)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,1884
	addi	a3,a3,%lo(.LANCHOR0+152)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lw	a3,16(s4)
	lui	a0,%hi(.LC11)
	addi	a0,a0,%lo(.LC11)
	mv	a2,s2
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L72:
	lw	a5,16(s4)
	bnec	a5,1,.L73
	addi	a5,s2,-9
	li	a4,4
	bgtu	a5,a4,.L73
	lw	a5,20(s4)
	addi	s1,a5,512
	beqc	s2,13,.L76
	addi	s1,a5,256
	bnec	s2,9,.L76
	mv	s1,a5
	.align	1
.L76:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L83
	lui	a3,%hi(.LANCHOR0+152)
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,1919
	addi	a3,a3,%lo(.LANCHOR0+152)
	.align	1
.L89:
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC12)
	addi	a0,a0,%lo(.LC12)
	mv	a3,s1
	mv	a2,s2
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L83:
	mv	a0,s1
	.align	1
.L71:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L73:
	lui	a3,%hi(.LANCHOR0)
	addi	a4,a3,%lo(.LANCHOR0)
	addi	a4,a4,172
	li	a5,0
	addi	a3,a3,%lo(.LANCHOR0)
	.align	1
.L80:
	lw	a2,0(a4)
	beq	a2,s2,.L79
	addi	a5,a5,1
	addi	a4,a4,28
	bnec	a5,16,.L80
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L88
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC13)
	lw	a1,24(a1)
	mv	a5,s2
	li	a4,1931
	addi	a3,a3,152
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L88:
	li	a0,0
	j	.L71
	.align	1
.L79:
	li	a4,28
	mul	a5,a5,a4
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	add	a5,a3,a5
	lw	a0,196(a5)
	li	a5,2
	add	s1,s1,a0
	bgtu	a4,a5,.L83
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,1936
	addi	a3,a3,152
	j	.L89
	.size	VeGetGroupRegAddr, .-VeGetGroupRegAddr
	.section	.rodata.str1.4
	.align	2
.LC14:
	.string	"the_flush, start:%p, end:%llx, size:%llx\n"
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: \033[40;31mION_IOC_SUNXI_FLUSH_RANGE failed ret: %d\033[0m\n"
	.text
	.align	1
	.globl	VeFlushCache
	.type	VeFlushCache, @function
VeFlushCache:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s2,48(sp)
	addi	s0,sp,64
	sw	s3,44(sp)
	sw	ra,60(sp)
	sw	s1,52(sp)
	srai	a4,a1,31
	srai	a5,a2,31
	mv	s2,a2
	add	a2,a1,a2
	sltu	a3,a2,a1
	sw	a4,-44(s0)
	add	a4,a4,a5
	add	a4,a3,a4
	sw	a4,-36(s0)
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	sw	a2,-40(s0)
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a3,2
	sw	a1,-48(s0)
	mv	s3,a4
	bgtu	a2,a3,.L91
	mv	s1,a1
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a5,-52(s0)
	li	a4,4096
	lw	a1,8(a1)
	lui	a3,%hi(.LANCHOR0+620)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	addi	a4,a4,-1724
	addi	a3,a3,%lo(.LANCHOR0+620)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lw	a5,-52(s0)
	lw	a2,-40(s0)
	lw	a3,-36(s0)
	lui	a0,%hi(.LC14)
	addi	a0,a0,%lo(.LC14)
	mv	a4,s2
	mv	a1,s1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L91:
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	addi	a2,s0,-48
	li	a1,1286
	call	rt_cedardev_ioctl
	mv	a5,a0
	beq	a0,zero,.L90
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a4,6
	bgtu	a3,a4,.L90
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+620)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	lw	a1,24(a1)
	addi	a4,a4,-1720
	addi	a3,a3,%lo(.LANCHOR0+620)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC15)
	call	printk
	.align	1
.L90:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
	.size	VeFlushCache, .-VeFlushCache
	.section	.rodata.str1.4
	.align	2
.LC16:
	.string	"** base_data = %p, base_size = %d, advance_data = %p, advance_size = %d, id = %d"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: \033[40;31mset ve proc info error.\n\033[0m\n"
	.text
	.align	1
	.globl	VeSetProcInfo
	.type	VeSetProcInfo, @function
VeSetProcInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a4,2
	mv	s1,a1
	mv	s2,a5
	bgtu	a3,a4,.L98
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+636)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	addi	a4,a4,-1710
	addi	a3,a3,%lo(.LANCHOR0+636)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lw	a5,16(s1)
	lw	a4,12(s1)
	lw	a3,8(s1)
	lw	a2,4(s1)
	lw	a1,0(s1)
	lui	a0,%hi(.LC16)
	addi	a0,a0,%lo(.LC16)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L98:
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	mv	a2,s1
	li	a1,1287
	call	rt_cedardev_ioctl
	mv	s1,a0
	bge	a0,zero,.L97
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L97
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+636)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC17)
	lw	a1,24(a5)
	addi	a4,a4,-1702
	addi	a3,a3,%lo(.LANCHOR0+636)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC17)
	call	printk
	.align	1
.L97:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeSetProcInfo, .-VeSetProcInfo
	.section	.rodata.str1.4
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: \033[40;31minvalid status, gVeEnvironmentInfo.nVeRefCount=%d at AdpaterRelease\033[0m\n"
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: shutdown power down ve\n"
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: ve release ok\n\n"
	.text
	.align	1
	.globl	VeRelease
	.type	VeRelease, @function
VeRelease:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lui	s1,%hi(.LANCHOR1)
	addi	s2,s1,%lo(.LANCHOR1)
	mv	s3,a0
	lw	a0,16(s2)
	addi	s1,s1,%lo(.LANCHOR1)
	call	mutex_lock
	lw	a5,0(s2)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	bgt	a5,zero,.L103
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,6
	bgtu	a3,a4,.L104
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+652)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC18)
	lw	a1,24(a1)
	li	a4,1581
	addi	a3,a3,%lo(.LANCHOR0+652)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC18)
	call	printk
	.align	1
.L104:
	lw	a0,16(s1)
	call	mutex_unlock
	.align	1
.L102:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L103:
	addi	a5,a5,-1
	sw	a5,0(s1)
	bne	a5,zero,.L106
	lw	a0,4(s1)
	li	a5,-1
	beq	a0,a5,.L106
	li	a2,0
	li	a1,519
	call	rt_cedardev_ioctl
	lw	a0,8(s1)
	call	veaw_munmap
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,3
	bgtu	a4,a5,.L107
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+652)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC19)
	lw	a1,12(a5)
	li	a4,1605
	addi	a3,a3,%lo(.LANCHOR0+652)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC19)
	call	printk
	.align	1
.L107:
	lw	a0,4(s1)
	call	veaw_close
	li	a5,-1
	sw	a5,4(s1)
	sw	zero,44(s1)
	.align	1
.L106:
	lw	a0,16(s1)
	call	mutex_unlock
	lw	a0,20(s3)
	beq	a0,zero,.L108
	call	kfree
	sw	zero,20(s3)
	.align	1
.L108:
	beq	s3,zero,.L109
	mv	a0,s3
	call	vfree
	.align	1
.L109:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,3
	bgtu	a4,a5,.L102
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a5)
	lui	a3,%hi(.LANCHOR0+652)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC20)
	li	a4,1626
	addi	a3,a3,%lo(.LANCHOR0+652)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC20)
	call	printk
	j	.L102
	.size	VeRelease, .-VeRelease
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"00000000"
	.align	2
.LC22:
	.string	"00000081"
	.align	2
.LC23:
	.string	"00000042"
	.align	2
.LC24:
	.string	"00000083"
	.align	2
.LC25:
	.string	"H2"
	.align	2
.LC26:
	.string	"H3s"
	.text
	.align	1
	.globl	VeGetChipId
	.type	VeGetChipId, @function
VeGetChipId:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	lui	s3,%hi(.LANCHOR1)
	addi	s2,s3,%lo(.LANCHOR1)
	mv	s1,a0
	lw	a0,16(s2)
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	sw	zero,-36(s0)
	call	mutex_lock
	li	a1,16
	addi	a0,s0,-48
	call	veaw_get_chip_id
	bge	a0,zero,.L118
	lw	a0,16(s2)
	li	s1,0
	call	mutex_unlock
	.align	1
.L117:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	mv	a0,s1
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L118:
	li	a5,73728
	lw	a4,0(s1)
	addi	a5,a5,16
	addi	s3,s3,%lo(.LANCHOR1)
	bne	a4,a5,.L120
	li	a5,200704
	lw	a4,4(s1)
	addi	a5,a5,16
	bne	a4,a5,.L120
	li	a2,10
	li	a1,0
	addi	a0,s0,-48
	call	simple_strtol
	li	a5,1
	addi	a4,a0,-3
	li	s1,6
	bleu	a4,a5,.L121
	beqc	a0,8,.L121
	li	s1,0
	.align	1
.L121:
	lw	a0,16(s3)
	call	mutex_unlock
	j	.L117
	.align	1
.L120:
	lui	a1,%hi(.LC21)
	li	a2,8
	addi	a1,a1,%lo(.LC21)
	addi	a0,s0,-48
	li	s1,2
	call	strncmp
	beq	a0,zero,.L121
	lui	a1,%hi(.LC22)
	li	a2,8
	addi	a1,a1,%lo(.LC22)
	addi	a0,s0,-48
	call	strncmp
	beq	a0,zero,.L121
	lui	a1,%hi(.LC23)
	li	a2,8
	addi	a1,a1,%lo(.LC23)
	addi	a0,s0,-48
	li	s1,4
	call	strncmp
	beq	a0,zero,.L121
	lui	a1,%hi(.LC24)
	li	a2,8
	addi	a1,a1,%lo(.LC24)
	addi	a0,s0,-48
	call	strncmp
	beq	a0,zero,.L121
	lui	a1,%hi(.LC25)
	addi	a1,a1,%lo(.LC25)
	addi	a0,s0,-48
	li	s1,3
	call	strcmp
	beq	a0,zero,.L121
	lui	a1,%hi(.LC26)
	addi	a1,a1,%lo(.LC26)
	addi	a0,s0,-48
	call	strcmp
	seqz	s1,a0
	j	.L121
	.size	VeGetChipId, .-VeGetChipId
	.section	.rodata.str1.4
	.align	2
.LC27:
	.string	"%s: %s <%s:%u>: \033[40;31mget csi online info error \n\033[0m\n"
	.text
	.align	1
	.globl	VeGetCsiOnlineInfo
	.type	VeGetCsiOnlineInfo, @function
VeGetCsiOnlineInfo:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s1,20(sp)
	addi	sp,sp,-640
	mv	s2,sp
	li	a2,640
	mv	s4,a1
	mv	a0,s2
	li	a1,0
	call	memset
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	li	s3,4096
	lw	a0,4(a5)
	mv	a2,s2
	addi	a1,s3,-2046
	call	rt_cedardev_ioctl
	bge	a0,zero,.L136
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L135
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+664)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC27)
	lw	a1,24(a5)
	addi	a4,s3,-1548
	addi	a3,a3,%lo(.LANCHOR0+664)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC27)
	call	printk
	.align	1
.L135:
	addi	sp,s0,-32
	lw	ra,28(sp)
	mv	a0,s1
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L136:
	mv	s1,a0
	li	a2,640
	mv	a1,s2
	mv	a0,s4
	call	memcpy
	j	.L135
	.size	VeGetCsiOnlineInfo, .-VeGetCsiOnlineInfo
	.section	.rodata.str1.4
	.align	2
.LC28:
	.string	"lbcmode:%u"
	.text
	.align	1
	.globl	VeSetLbcParameter
	.type	VeSetLbcParameter, @function
VeSetLbcParameter:
	addi	sp,sp,-128
	sw	s0,120(sp)
	sw	s1,116(sp)
	sw	s3,108(sp)
	sw	s4,104(sp)
	sw	s5,100(sp)
	addi	s0,sp,128
	lui	s1,%hi(.LANCHOR1)
	sw	ra,124(sp)
	sw	s2,112(sp)
	addi	a5,s1,%lo(.LANCHOR1)
	lw	s2,8(a5)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	sw	zero,-124(s0)
	li	a5,2
	mv	s3,a1
	mv	s5,a2
	mv	s4,a3
	addi	s1,s1,%lo(.LANCHOR1)
	bgtu	a4,a5,.L141
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+684)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	addi	a4,a4,-1533
	addi	a3,a3,%lo(.LANCHOR0+684)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC28)
	addi	a0,a0,%lo(.LC28)
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L141:
	beq	s3,zero,.L142
	li	a2,64
	li	a1,0
	addi	a0,s0,-96
	sw	zero,-112(s0)
	sw	zero,-108(s0)
	sw	zero,-104(s0)
	sw	zero,-100(s0)
	call	memset
	mv	a2,s4
	addi	a1,s0,-96
	addi	a0,s0,-120
	sw	s3,-120(s0)
	sw	s5,-116(s0)
	call	ComputeLbcParameter
	lw	a0,20(s1)
	call	mutex_lock
	lw	a5,-76(s0)
	lw	a4,-84(s0)
	bfoz	a5,a5,0,30
	bfoz	a4,a4,2,20
	or	a5,a5,a4
	lw	a4,-80(s0)
	lw	a0,20(s1)
	slli	a4,a4,31
	or	a5,a5,a4
	ori	a5,a5,2
	addi	a4,s2,176
	sw	a5,0(a4)
	lw	a5,-88(s0)
	slli	a5,a5,21
	sw	a5,-124(s0)
	sw	a5,180(s2)
	call	mutex_unlock
	.align	1
.L142:
	lw	ra,124(sp)
	lw	s0,120(sp)
	lw	s1,116(sp)
	lw	s2,112(sp)
	lw	s3,108(sp)
	lw	s4,104(sp)
	lw	s5,100(sp)
	li	a0,0
	addi	sp,sp,128
	jr	ra
	.size	VeSetLbcParameter, .-VeSetLbcParameter
	.section	.rodata.str1.4
	.align	2
.LC29:
	.string	"%s: %s <%s:%u>: \033[40;31munsupport\033[0m\n"
	.section	.text.unlikely,"ax",@progbits
	.align	1
	.type	disableDecoder.part.0, @function
disableDecoder.part.0:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+704)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC29)
	li	a4,1156
	addi	a3,a3,%lo(.LANCHOR0+704)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC29)
	call	printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	disableDecoder.part.0, .-disableDecoder.part.0
	.align	1
	.type	enableDecoder.part.0, @function
enableDecoder.part.0:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+720)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC29)
	li	a4,1092
	addi	a3,a3,%lo(.LANCHOR0+720)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC29)
	call	printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	enableDecoder.part.0, .-enableDecoder.part.0
	.section	.rodata.str1.4
	.align	2
.LC30:
	.string	"%s: %s <%s:%u>: \033[40;31minput arg invalid\033[0m\n"
	.align	2
.LC31:
	.string	"%s: %s <%s:%u>: enable sensor drop frame , num is %d || %d\n"
	.text
	.align	1
	.globl	VeGetCsiBkCurInfo
	.type	VeGetCsiBkCurInfo, @function
VeGetCsiBkCurInfo:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	sw	s11,12(sp)
	bne	a1,zero,.L179
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L154
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+736)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC30)
	lw	a1,24(a5)
	addi	a4,a4,-1667
	addi	a3,a3,%lo(.LANCHOR0+736)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC30)
	call	printk
	.align	1
.L154:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	lw	s10,16(sp)
	lw	s11,12(sp)
	li	a0,0
	addi	sp,sp,64
	jr	ra
	.align	1
.L179:
	lui	a3,%hi(.LANCHOR0+736)
	lui	s11,%hi(CDC_LOG_LEVEL_NAME)
	mv	s10,a1
	mv	s1,a2
	mv	s5,a1
	li	s9,0
	li	s8,0
	li	s6,0
	lui	a7,%hi(CDC_GLOBAL_LOG_LEVEL)
	addi	a3,a3,%lo(.LANCHOR0+736)
	addi	s11,s11,%lo(CDC_LOG_LEVEL_NAME)
	lui	t1,%hi(.LC0)
	j	.L152
	.align	1
.L155:
	bnec	a5,1,.L156
	lw	a5,16(a4)
	beq	a5,zero,.L156
	lw	a5,0(a4)
	bleu	a5,s2,.L159
	mv	s7,a2
	mv	s2,a5
	.align	1
.L159:
	bgeu	a5,a0,.L160
	mv	t3,a2
	mv	a0,a5
	.align	1
.L160:
	lw	a5,28(a4)
	beq	a5,zero,.L156
	mv	s9,a5
	j	.L156
	.align	1
.L180:
	mv	s4,t4
	j	.L162
	.align	1
.L169:
	li	a5,256
	bne	s6,zero,.L172
	sw	a5,0(s1)
	j	.L171
	.align	1
.L172:
	sw	a5,8(s1)
	j	.L171
	.align	1
.L170:
	sw	a5,24(s1)
	sw	s3,8(s1)
	j	.L171
	.align	1
.L173:
	li	a5,256
	bne	s6,zero,.L176
	sw	a5,4(s1)
	.align	1
.L177:
	addi	s5,s10,320
	li	s6,1
	.align	1
.L152:
	addi	a1,s5,8
	mv	a4,a1
	li	t3,0
	li	s7,0
	li	s4,0
	li	t4,0
	li	a0,256
	li	s2,0
	li	a6,256
	li	s3,0
	li	a2,0
	.align	1
.L161:
	lw	a5,4(a4)
	bne	a5,zero,.L155
	lw	a5,16(a4)
	beq	a5,zero,.L156
	lw	a5,0(a4)
	bleu	a5,s3,.L157
	mv	t4,a2
	mv	s3,a5
	.align	1
.L157:
	bgeu	a5,a6,.L158
	mv	s4,a2
	mv	a6,a5
	.align	1
.L158:
	lw	a5,24(a4)
	beq	a5,zero,.L156
	mv	s8,a5
	.align	1
.L156:
	addi	a2,a2,1
	addi	a4,a4,40
	bnec	a2,8,.L161
	sub	a5,s3,a6
	bleu	a5,a2,.L180
	mv	s3,a6
	mv	a5,a1
	li	a4,0
	li	a6,7
	.align	1
.L164:
	lw	a2,4(a5)
	bne	a2,zero,.L163
	lw	a2,16(a5)
	beq	a2,zero,.L163
	lw	a2,0(a5)
	bleu	a2,s3,.L163
	sub	t4,a2,s3
	bgtu	t4,a6,.L163
	mv	s4,a4
	mv	s3,a2
	.align	1
.L163:
	addi	a4,a4,1
	addi	a5,a5,40
	bnec	a4,8,.L164
	.align	1
.L162:
	sub	a5,s2,a0
	li	a4,8
	bleu	a5,a4,.L165
	mv	s7,t3
	mv	s2,a0
	li	a5,0
	li	a2,7
	.align	1
.L167:
	lw	a4,4(a1)
	bnec	a4,1,.L166
	lw	a4,16(a1)
	beq	a4,zero,.L166
	lw	a4,0(a1)
	bleu	a4,s2,.L166
	sub	a0,a4,s2
	bgtu	a0,a2,.L166
	mv	s7,a5
	mv	s2,a4
	.align	1
.L166:
	addi	a5,a5,1
	addi	a1,a1,40
	bnec	a5,8,.L167
	.align	1
.L165:
	or	a5,s8,s9
	beq	a5,zero,.L168
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a7)
	li	a5,3
	bgtu	a4,a5,.L168
	lw	a1,12(s11)
	li	a4,4096
	lui	a0,%hi(.LC31)
	addi	a2,t1,%lo(.LC0)
	mv	a6,s9
	mv	a5,s8
	addi	a4,a4,-1590
	addi	a0,a0,%lo(.LC31)
	call	printk
	lui	a1,%hi(.LANCHOR0+736)
	lui	a7,%hi(CDC_GLOBAL_LOG_LEVEL)
	addi	a3,a1,%lo(.LANCHOR0+736)
	lui	t1,%hi(.LC0)
	.align	1
.L168:
	li	a5,40
	mul	s4,s4,a5
	add	s4,s5,s4
	lw	a5,24(s4)
	beq	a5,zero,.L169
	bne	s6,zero,.L170
	sw	a5,16(s1)
	sw	s3,0(s1)
	sw	s8,32(s1)
	sw	s9,36(s1)
	.align	1
.L171:
	li	a5,40
	mul	s7,s7,a5
	add	s5,s5,s7
	lw	a5,24(s5)
	beq	a5,zero,.L173
	bne	s6,zero,.L174
	sw	s2,4(s1)
	lw	a5,24(s5)
	sw	s8,32(s1)
	sw	a5,20(s1)
	sw	s9,36(s1)
	j	.L177
	.align	1
.L176:
	sw	a5,12(s1)
	.align	1
.L175:
	bnec	s6,1,.L177
	j	.L154
	.align	1
.L174:
	sw	a5,28(s1)
	sw	s2,12(s1)
	j	.L175
	.size	VeGetCsiBkCurInfo, .-VeGetCsiBkCurInfo
	.section	.rodata.str1.4
	.align	2
.LC32:
	.string	"%s: %s <%s:%u>: \033[40;31mstop ve proc info error.\n\033[0m\n"
	.text
	.align	1
	.globl	VeStopProcInfo
	.type	VeStopProcInfo, @function
VeStopProcInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	mv	a2,a1
	li	a1,1288
	call	rt_cedardev_ioctl
	mv	s1,a0
	bge	a0,zero,.L206
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L206
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+756)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC32)
	lw	a1,24(a5)
	addi	a4,a4,-1688
	addi	a3,a3,%lo(.LANCHOR0+756)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L206:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeStopProcInfo, .-VeStopProcInfo
	.align	1
	.type	lockReg04, @function
lockReg04:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a4,%hi(.LANCHOR1)
	lw	a5,88(a0)
	addi	a4,a4,%lo(.LANCHOR1)
	bnec	a5,1,.L211
	lw	a5,80(a0)
	li	a3,24
	mul	a5,a5,a3
	add	a5,a4,a5
	lw	a3,76(a5)
	bne	a3,zero,.L212
	lw	a5,72(a5)
	beq	a5,zero,.L211
	.align	1
.L212:
	lw	a2,108(a0)
	lw	a0,4(a4)
	li	a1,784
	call	rt_cedardev_ioctl
	.align	1
.L210:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L211:
	lw	a0,20(a4)
	call	mutex_lock
	li	a0,0
	j	.L210
	.size	lockReg04, .-lockReg04
	.align	1
	.type	veHwLock, @function
veHwLock:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,88(a0)
	mv	a2,a1
	bnec	a5,1,.L219
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	li	a1,784
	call	rt_cedardev_ioctl
	.align	1
.L218:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L219:
	lea.w	a2,a0,a1
	lw	a0,112(a2)
	call	mutex_lock
	li	a0,0
	j	.L218
	.size	veHwLock, .-veHwLock
	.align	1
	.type	lockDecoder, @function
lockDecoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a1,92(a0)
	call	veHwLock
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	lockDecoder, .-lockDecoder
	.align	1
	.type	lockEncoder, @function
lockEncoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a1,96(a0)
	call	veHwLock
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	lockEncoder, .-lockEncoder
	.section	.rodata.str1.4
	.align	2
.LC33:
	.string	"pVeContext->lock_jdec_index != VE_LOCK_ERR"
	.align	2
.LC34:
	.string	"%s: %s <%s:%u>: \033[40;31mcheck (%s) failed:Invalid Opration.\033[0m\n"
	.text
	.align	1
	.type	lockJpegDecoder, @function
lockJpegDecoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,100(a0)
	li	a5,128
	mv	s1,a0
	bne	a4,a5,.L227
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L227
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a5,%hi(.LC33)
	lui	a3,%hi(.LANCHOR0+772)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC34)
	lw	a1,24(a1)
	addi	a5,a5,%lo(.LC33)
	li	a4,554
	addi	a3,a3,%lo(.LANCHOR0+772)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC34)
	call	printk
	.align	1
.L227:
	lw	a1,100(s1)
	mv	a0,s1
	call	veHwLock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	lockJpegDecoder, .-lockJpegDecoder
	.align	1
	.globl	VeLock
	.type	VeLock, @function
VeLock:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,32(a0)
	beq	a5,zero,.L230
	call	lockEncoder
	.align	1
.L235:
	mv	a5,a0
	.align	1
.L229:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,a5
	addi	sp,sp,16
	jr	ra
	.align	1
.L230:
	lw	a3,28(a0)
	li	a5,-1
	beq	a3,zero,.L229
	lw	a5,8(a0)
	beq	a5,zero,.L232
	call	lockJpegDecoder
	j	.L235
	.align	1
.L232:
	call	lockDecoder
	j	.L235
	.size	VeLock, .-VeLock
	.align	1
	.type	unLockReg04, @function
unLockReg04:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a4,%hi(.LANCHOR1)
	lw	a5,88(a0)
	addi	a4,a4,%lo(.LANCHOR1)
	bnec	a5,1,.L237
	lw	a5,80(a0)
	li	a3,24
	mul	a5,a5,a3
	add	a5,a4,a5
	lw	a3,76(a5)
	bne	a3,zero,.L238
	lw	a5,72(a5)
	beq	a5,zero,.L237
	.align	1
.L238:
	lw	a2,108(a0)
	lw	a0,4(a4)
	li	a1,785
	call	rt_cedardev_ioctl
	.align	1
.L236:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L237:
	lw	a0,20(a4)
	call	mutex_unlock
	li	a0,0
	j	.L236
	.size	unLockReg04, .-unLockReg04
	.align	1
	.type	veHwUnLock, @function
veHwUnLock:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,88(a0)
	mv	a2,a1
	bnec	a5,1,.L245
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	li	a1,785
	call	rt_cedardev_ioctl
	.align	1
.L244:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L245:
	lea.w	a2,a0,a1
	lw	a0,112(a2)
	call	mutex_unlock
	li	a0,0
	j	.L244
	.size	veHwUnLock, .-veHwUnLock
	.align	1
	.type	unLockDecoder, @function
unLockDecoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a1,92(a0)
	call	veHwUnLock
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	unLockDecoder, .-unLockDecoder
	.align	1
	.type	unLockEncoder, @function
unLockEncoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a1,96(a0)
	call	veHwUnLock
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	unLockEncoder, .-unLockEncoder
	.align	1
	.globl	VeInitEncoderPerformance
	.type	VeInitEncoderPerformance, @function
VeInitEncoderPerformance:
	li	a5,4096
	lw	a4,0(a0)
	addi	a5,a5,1593
	bne	a4,a5,.L259
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	a5,4(a0)
	mv	s2,a0
	bne	a5,zero,.L252
	mv	s3,a1
	call	lockDecoder
	mv	a0,s2
	lui	s1,%hi(.LANCHOR1)
	addi	s1,s1,%lo(.LANCHOR1)
	call	lockEncoder
	bne	s3,zero,.L254
	lw	a5,36(s1)
	lw	a4,40(s1)
	or	a5,a5,a4
	bne	a5,zero,.L255
	lw	a0,4(s1)
	li	a2,450
	li	a1,263
	call	rt_cedardev_ioctl
	.align	1
.L255:
	lw	a5,36(s1)
	addi	a5,a5,1
	sw	a5,36(s1)
	.align	1
.L256:
	mv	a0,s2
	call	unLockEncoder
	mv	a0,s2
	call	unLockDecoder
	.align	1
.L252:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L254:
	lw	a5,40(s1)
	bne	a5,zero,.L257
	lw	a0,4(s1)
	li	a2,960
	li	a1,1024
	call	rt_cedardev_ioctl
	lw	a0,4(s1)
	li	a2,480
	li	a1,263
	call	rt_cedardev_ioctl
	.align	1
.L257:
	lw	a5,40(s1)
	addi	a5,a5,1
	sw	a5,40(s1)
	j	.L256
	.align	1
.L259:
	ret
	.size	VeInitEncoderPerformance, .-VeInitEncoderPerformance
	.align	1
	.globl	VeUninitEncoderPerformance
	.type	VeUninitEncoderPerformance, @function
VeUninitEncoderPerformance:
	li	a5,4096
	lw	a4,0(a0)
	addi	a5,a5,1593
	bne	a4,a5,.L270
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	a5,4(a0)
	mv	s2,a0
	bne	a5,zero,.L262
	mv	s3,a1
	call	lockDecoder
	mv	a0,s2
	lui	s1,%hi(.LANCHOR1)
	addi	s1,s1,%lo(.LANCHOR1)
	call	lockEncoder
	bne	s3,zero,.L264
	lw	a5,36(s1)
	lw	a4,40(s1)
	addi	a5,a5,-1
	sw	a5,36(s1)
	or	a5,a5,a4
	bne	a5,zero,.L266
	lw	a0,4(s1)
	li	a2,600
	li	a1,263
	.align	1
.L273:
	call	rt_cedardev_ioctl
	.align	1
.L266:
	mv	a0,s2
	call	unLockEncoder
	mv	a0,s2
	call	unLockDecoder
	.align	1
.L262:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L264:
	lw	a5,40(s1)
	addi	a5,a5,-1
	sw	a5,40(s1)
	bne	a5,zero,.L266
	lw	a0,4(s1)
	li	a2,900
	li	a1,1024
	call	rt_cedardev_ioctl
	lw	a5,36(s1)
	lw	a0,4(s1)
	li	a2,600
	beq	a5,zero,.L274
	li	a2,450
	.align	1
.L274:
	li	a1,263
	j	.L273
	.align	1
.L270:
	ret
	.size	VeUninitEncoderPerformance, .-VeUninitEncoderPerformance
	.align	1
	.globl	VeUnLock
	.type	VeUnLock, @function
VeUnLock:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,32(a0)
	beq	a5,zero,.L276
	call	unLockEncoder
	.align	1
.L281:
	mv	a5,a0
	.align	1
.L275:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,a5
	addi	sp,sp,16
	jr	ra
	.align	1
.L276:
	lw	a3,28(a0)
	li	a5,-1
	beq	a3,zero,.L275
	lw	a5,8(a0)
	beq	a5,zero,.L278
	lw	a1,100(a0)
	call	veHwUnLock
	j	.L281
	.align	1
.L278:
	call	unLockDecoder
	j	.L281
	.size	VeUnLock, .-VeUnLock
	.section	.rodata.str1.4
	.align	2
.LC36:
	.string	"bSoleResetVe = %d"
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC35:
	.word	-143888
	.word	-77873
	.text
	.align	1
	.globl	VeSetOnlineChannel
	.type	VeSetOnlineChannel, @function
VeSetOnlineChannel:
	li	a4,143360
	lw	a5,0(a0)
	addi	a4,a4,16
	lw	a3,4(a0)
	bne	a5,a4,.L289
	li	a4,77824
	addi	a4,a4,32
	beq	a3,a4,.L283
	.align	1
.L289:
	lui	a2,%hi(.LC35)
	lw	a4,%lo(.LC35)(a2)
	lw	a2,%lo(.LC35+4)(a2)
	add	a4,a5,a4
	sltu	a5,a4,a5
	add	a3,a3,a2
	add	a5,a5,a3
	bne	a5,zero,.L285
	li	a5,1
	bgtu	a4,a5,.L285
	.align	1
.L283:
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	bnec	a1,1,.L287
	sw	a1,48(a5)
	.align	1
.L285:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L291
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	s0,sp,16
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+788)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	addi	a4,a4,-1476
	addi	a3,a3,%lo(.LANCHOR0+788)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a1,48(a5)
	lui	a0,%hi(.LC36)
	addi	a0,a0,%lo(.LC36)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L287:
	sw	zero,48(a5)
	j	.L285
	.align	1
.L291:
	ret
	.size	VeSetOnlineChannel, .-VeSetOnlineChannel
	.section	.rodata.str1.4
	.align	2
.LC37:
	.string	"%s: %s <%s:%u>: \033[40;31mwait ve mem sync idle bit too long, reset anyway after 10 ms.\033[0m\n"
	.text
	.align	1
	.type	veInquireIdle, @function
veInquireIdle:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	li	s1,4194304
	addi	s1,s1,1
	li	s2,0
	mv	s3,a0
	call	readSyncIdle
	.align	1
.L299:
	addi	s1,s1,-1
	bne	s1,zero,.L295
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L296
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+808)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC37)
	lw	a1,24(a5)
	li	a4,392
	addi	a3,a3,%lo(.LANCHOR0+808)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC37)
	call	printk
	.align	1
.L296:
	li	a0,8192
	addi	a1,a0,1818
	addi	a0,a0,1808
	call	usleep_range
	.align	1
.L294:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L295:
	li	a0,100
	li	a1,110
	call	usleep_range
	mv	a0,s3
	call	readSyncIdle
	bnec	a0,1,.L298
	addi	s2,s2,1
	.align	1
.L298:
	bnec	s2,4,.L299
	j	.L294
	.size	veInquireIdle, .-veInquireIdle
	.section	.rodata.str1.4
	.align	2
.LC38:
	.string	"encFlag = %d, decFlag = %d, jpegPlusFlag = %d"
	.align	2
.LC39:
	.string	"%s: %s <%s:%u>: wait jepg decoder interrupt timeout.\n"
	.align	2
.LC40:
	.string	"%s: %s <%s:%u>: wait ve interrupt timeout. ret = %d\n"
	.text
	.align	1
	.globl	VeWaitInterrupt
	.type	VeWaitInterrupt, @function
VeWaitInterrupt:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s2,16(sp)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	mv	s1,a0
	bgtu	a4,a5,.L303
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+824)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,1747
	addi	a3,a3,%lo(.LANCHOR0+824)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lw	a3,8(s1)
	lw	a2,28(s1)
	lw	a1,32(s1)
	lui	a0,%hi(.LC38)
	addi	a0,a0,%lo(.LC38)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L303:
	lw	s2,32(s1)
	beq	s2,zero,.L304
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	li	a2,1
	li	a1,259
	call	rt_cedardev_ioctl
	mv	s2,a0
	bnec	a0,1,.L302
	lw	a5,72(s1)
	beq	a5,zero,.L302
	lw	a3,0(s1)
	li	a5,-4096
	addi	a5,a5,-1
	li	a2,131072
	and	a5,a3,a5
	addi	a2,a2,16
	lw	a4,4(s1)
	bne	a5,a2,.L318
	li	a5,196608
	addi	a5,a5,273
	beq	a4,a5,.L306
	.align	1
.L318:
	li	a5,135168
	addi	a5,a5,272
	bne	a3,a5,.L319
	li	a5,196608
	addi	a5,a5,273
	beq	a4,a5,.L306
	.align	1
.L319:
	li	a5,135168
	addi	a2,a5,528
	bne	a3,a2,.L315
	addi	a5,a5,272
	bne	a4,a5,.L315
	.align	1
.L306:
	li	a0,2
	.align	1
.L324:
	call	veInquireIdle
	.align	1
.L302:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L304:
	lw	a5,28(s1)
	bne	a5,zero,.L310
	.align	1
.L325:
	li	s2,-1
	j	.L302
	.align	1
.L310:
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	lw	a5,8(s1)
	li	a2,1
	beq	a5,zero,.L311
	li	a1,1280
	call	rt_cedardev_ioctl
	bgt	a0,zero,.L312
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,5
	bgtu	a4,a5,.L325
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	lui	a3,%hi(.LANCHOR0+840)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC39)
	li	a4,980
	addi	a3,a3,%lo(.LANCHOR0+840)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC39)
	call	printk
	j	.L325
	.align	1
.L312:
	lw	a5,72(s1)
	beq	a5,zero,.L302
	lw	a4,0(s1)
	li	a5,-4096
	addi	a5,a5,-1
	and	a4,a4,a5
	li	a5,131072
	addi	a5,a5,16
	lw	a3,4(s1)
	bne	a4,a5,.L315
	li	a5,196608
	addi	a5,a5,273
	li	a0,3
	beq	a3,a5,.L324
	.align	1
.L315:
	li	a0,0
	j	.L324
	.align	1
.L311:
	li	a1,258
	call	rt_cedardev_ioctl
	mv	a5,a0
	bgt	a0,zero,.L316
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a4,5
	bgtu	a3,a4,.L325
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a1)
	lui	a3,%hi(.LANCHOR0+864)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC40)
	li	a4,937
	addi	a3,a3,%lo(.LANCHOR0+864)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC40)
	call	printk
	j	.L325
	.align	1
.L316:
	lw	a5,72(s1)
	beq	a5,zero,.L302
	j	.L315
	.size	VeWaitInterrupt, .-VeWaitInterrupt
	.section	.rodata.str1.4
	.align	2
.LC41:
	.string	"%s: %s <%s:%u>:  enableVcuFunc \n"
	.align	2
.LC42:
	.string	"%s: %s <%s:%u>: top reg mapped\n"
	.align	2
.LC43:
	.string	"%s: %s <%s:%u>: top_reg5c_value = 0x%lx->0x%x\n"
	.text
	.align	1
	.type	enableVcuFunc.constprop.0, @function
enableVcuFunc.constprop.0:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s3,28(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L327
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+888)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC41)
	lw	a1,12(a5)
	li	a4,1365
	addi	a3,a3,%lo(.LANCHOR0+888)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC41)
	call	printk
	.align	1
.L327:
	lui	s2,%hi(.LANCHOR1)
	addi	s1,s2,%lo(.LANCHOR1)
	lw	a0,20(s1)
	addi	s2,s2,%lo(.LANCHOR1)
	call	mutex_lock
	lw	s1,8(s1)
	lw	a5,92(s1)
	ori	a5,a5,32
	sw	a5,92(s1)
	lw	a5,92(s1)
	andi	a5,a5,-3
	sw	a5,92(s1)
	lw	a5,92(s1)
	ori	a5,a5,1
	sw	a5,92(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L328
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+888)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC42)
	lw	a1,12(a5)
	li	a4,1378
	addi	a3,a3,%lo(.LANCHOR0+888)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC42)
	call	printk
	.align	1
.L328:
	lw	a5,92(s1)
	andi	a5,a5,-17
	sw	a5,92(s1)
	lw	a5,8(s2)
	lw	a4,12(s2)
	addi	a6,a5,92
	sltu	a7,a6,a5
	add	a7,a7,a4
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lw	a4,92(a5)
	li	a5,3
	bgtu	a3,a5,.L329
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	sw	a4,0(sp)
	lui	a3,%hi(.LANCHOR0+888)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC43)
	lw	a1,12(a5)
	li	a4,1383
	addi	a3,a3,%lo(.LANCHOR0+888)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC43)
	call	printk
	.align	1
.L329:
	lw	a0,20(s2)
	call	mutex_unlock
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
	.size	enableVcuFunc.constprop.0, .-enableVcuFunc.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC44:
	.string	"%s: %s <%s:%u>: \033[40;31mset ve mode error.\n\033[0m\n"
	.align	2
.LC46:
	.string	"%s: %s <%s:%u>: bEnableVcuFuncFlag = %d, nEncoderFlag = %d\n"
	.align	2
.LC47:
	.string	"%s: %s <%s:%u>: pRegBuf(%p)\n"
	.align	2
.LC48:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC for pRegBuf failed\033[0m\n"
	.section	.srodata.cst8
	.align	3
.LC45:
	.word	-143888
	.word	-77873
	.text
	.align	1
	.globl	VeSetMode
	.type	VeSetMode, @function
VeSetMode:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	mv	s1,a0
	li	s4,4096
	lw	a0,4(a5)
	mv	s3,a1
	mv	a2,a1
	addi	a1,s4,-2048
	call	rt_cedardev_ioctl
	bge	a0,zero,.L332
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bleu	a4,a5,.L333
	.align	1
.L353:
	li	s2,-1
	.align	1
.L331:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L333:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+904)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC44)
	lw	a1,24(a5)
	addi	a4,s4,-1982
	addi	a3,a3,%lo(.LANCHOR0+904)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC44)
	.align	1
.L354:
	call	printk
	j	.L353
	.align	1
.L332:
	mv	s2,a0
	beqc	s3,3,.L335
	sw	zero,16(s1)
	j	.L331
	.align	1
.L335:
	li	a3,135168
	lw	a5,0(s1)
	addi	a3,a3,784
	lw	a4,4(s1)
	bne	a5,a3,.L348
	li	a3,208896
	addi	a3,a3,528
	beq	a4,a3,.L336
	.align	1
.L348:
	li	a3,14815232
	addi	a3,a3,802
	bne	a5,a3,.L349
	li	a3,13697024
	addi	a3,a3,16
	beq	a4,a3,.L336
	.align	1
.L349:
	lui	a2,%hi(.LC45)
	lw	a3,%lo(.LC45)(a2)
	lw	a2,%lo(.LC45+4)(a2)
	add	a3,a5,a3
	sltu	a5,a3,a5
	add	a4,a4,a2
	add	a5,a5,a4
	bne	a5,zero,.L340
	li	a5,1
	bgtu	a3,a5,.L340
	.align	1
.L336:
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	li	a5,1
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	sw	a5,16(s1)
	li	a5,3
	bleu	a4,a5,.L341
	.align	1
.L344:
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,40(a5)
	li	s4,4096
	addi	a1,s4,-576
	call	kmem_cache_alloc
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a4,3
	sw	a0,20(s1)
	mv	a5,a0
	bgtu	a3,a4,.L343
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+904)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC47)
	lw	a1,12(a1)
	addi	a4,s4,-1956
	addi	a3,a3,%lo(.LANCHOR0+904)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC47)
	call	printk
	.align	1
.L343:
	lw	a0,20(s1)
	bne	a0,zero,.L346
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L353
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+904)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC48)
	lw	a1,24(a5)
	addi	a4,a4,-1954
	addi	a3,a3,%lo(.LANCHOR0+904)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC48)
	j	.L354
	.align	1
.L341:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a6,32(s1)
	lw	a1,12(a1)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+904)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC46)
	li	a5,1
	addi	a4,a4,-1965
	addi	a3,a3,%lo(.LANCHOR0+904)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC46)
	call	printk
	lw	a5,16(s1)
	beqc	a5,1,.L344
	.align	1
.L340:
	lw	a5,32(s1)
	bnec	a5,1,.L331
	lw	a5,16(s1)
	bnec	a5,1,.L331
	call	enableVcuFunc.constprop.0
	j	.L331
	.align	1
.L346:
	li	a2,768
	li	a1,0
	call	memset
	li	a5,143360
	lw	a4,0(s1)
	addi	a5,a5,528
	bne	a4,a5,.L340
	li	a5,77824
	lw	a4,4(s1)
	addi	a5,a5,48
	bne	a4,a5,.L340
	lui	s3,%hi(.LANCHOR0)
	addi	s3,s3,%lo(.LANCHOR0)
	lw	a0,20(s1)
	addi	a1,s3,916
	li	a2,256
	call	memcpy
	lw	a0,20(s1)
	addi	a1,s3,1172
	li	a2,256
	addi	a0,a0,256
	call	memcpy
	lw	a0,20(s1)
	li	a2,256
	addi	a1,s3,1428
	addi	a0,a0,512
	call	memcpy
	j	.L340
	.size	VeSetMode, .-VeSetMode
	.align	1
	.type	lockReg00, @function
lockReg00:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a4,%hi(.LANCHOR1)
	lw	a5,88(a0)
	addi	a4,a4,%lo(.LANCHOR1)
	bnec	a5,1,.L356
	lw	a5,80(a0)
	li	a3,24
	mul	a5,a5,a3
	add	a5,a4,a5
	lw	a3,76(a5)
	bne	a3,zero,.L357
	lw	a5,72(a5)
	beq	a5,zero,.L356
	.align	1
.L357:
	lw	a2,104(a0)
	lw	a0,4(a4)
	li	a1,784
	call	rt_cedardev_ioctl
	.align	1
.L355:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L356:
	lw	a0,20(a4)
	call	mutex_lock
	li	a0,0
	j	.L355
	.size	lockReg00, .-lockReg00
	.align	1
	.type	unLockReg00, @function
unLockReg00:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a4,%hi(.LANCHOR1)
	lw	a5,88(a0)
	addi	a4,a4,%lo(.LANCHOR1)
	bnec	a5,1,.L364
	lw	a5,80(a0)
	li	a3,24
	mul	a5,a5,a3
	add	a5,a4,a5
	lw	a3,76(a5)
	bne	a3,zero,.L365
	lw	a5,72(a5)
	beq	a5,zero,.L364
	.align	1
.L365:
	lw	a2,104(a0)
	lw	a0,4(a4)
	li	a1,785
	call	rt_cedardev_ioctl
	.align	1
.L363:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L364:
	lw	a0,20(a4)
	call	mutex_unlock
	li	a0,0
	j	.L363
	.size	unLockReg00, .-unLockReg00
	.section	.rodata.str1.4
	.align	2
.LC49:
	.string	"%s: %s <%s:%u>: \033[40;31menableJpegDecoder: get top reg 0x00 lock error, please check\n\033[0m\n"
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: \033[40;31menableJpegDecoder: release top reg 0x00 lock error, please check\n\033[0m\n"
	.text
	.align	1
	.type	enableJpegDecoder, @function
enableJpegDecoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	sw	s1,4(sp)
	mv	s2,a0
	call	lockReg00
	bge	a0,zero,.L372
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L372
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1684)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC49)
	lw	a1,24(a5)
	li	a4,1188
	addi	a3,a3,%lo(.LANCHOR0+1684)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC49)
	call	printk
	.align	1
.L372:
	lui	s1,%hi(.LANCHOR1)
	addi	s1,s1,%lo(.LANCHOR1)
	lw	a0,20(s1)
	call	mutex_lock
	lw	a4,8(s1)
	lw	a5,44(a4)
	ori	a5,a5,8
	sw	a5,44(a4)
	lw	a0,20(s1)
	call	mutex_unlock
	mv	a0,s2
	call	unLockReg00
	bge	a0,zero,.L371
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L371
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1684)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC50)
	lw	a1,24(a5)
	li	a4,1202
	addi	a3,a3,%lo(.LANCHOR0+1684)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC50)
	call	printk
	.align	1
.L371:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	enableJpegDecoder, .-enableJpegDecoder
	.section	.rodata.str1.4
	.align	2
.LC51:
	.string	"%s: %s <%s:%u>: \033[40;31menableEncoder: get top reg 0x00 lock error, please check\n\033[0m\n"
	.align	2
.LC52:
	.string	"%s: %s <%s:%u>: \033[40;31menableEncoder: release top reg 0x00 lock error, please check\n\033[0m\n"
	.text
	.align	1
	.globl	VeEnableVe
	.type	VeEnableVe, @function
VeEnableVe:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	a5,84(a0)
	mv	s1,a0
	bnec	a5,1,.L376
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	li	a2,1
	li	a1,1536
	call	rt_cedardev_ioctl
	.align	1
.L376:
	lw	a5,32(s1)
	beq	a5,zero,.L377
	lw	a5,16(s1)
	bnec	a5,1,.L378
	call	enableVcuFunc.constprop.0
	.align	1
.L375:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L378:
	mv	a0,s1
	call	lockReg00
	bge	a0,zero,.L380
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L380
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1704)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC51)
	lw	a1,24(a5)
	li	a4,1012
	addi	a3,a3,%lo(.LANCHOR0+1704)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC51)
	call	printk
	.align	1
.L380:
	lui	s2,%hi(.LANCHOR1)
	addi	s3,s2,%lo(.LANCHOR1)
	lw	a0,20(s3)
	addi	s2,s2,%lo(.LANCHOR1)
	call	mutex_lock
	lw	a2,0(s1)
	li	a3,4096
	andi	a1,a2,-65
	addi	a3,a3,1571
	lw	a5,8(s3)
	lw	a4,4(s1)
	bne	a1,a3,.L381
	beq	a4,zero,.L382
	.align	1
.L381:
	li	a3,4096
	addi	a3,a3,1573
	bne	a2,a3,.L389
	beq	a4,zero,.L382
	.align	1
.L389:
	li	a3,4096
	addi	a3,a3,1617
	bne	a2,a3,.L390
	beq	a4,zero,.L382
	.align	1
.L390:
	lw	a4,68(a5)
	ori	a4,a4,64
	sw	a4,68(a5)
	lw	a4,56(s1)
	bne	a4,zero,.L382
	lw	a4,68(a5)
	ori	a4,a4,128
	sw	a4,68(a5)
	.align	1
.L382:
	lw	a0,20(s2)
	lw	a5,68(a5)
	call	mutex_unlock
	mv	a0,s1
	call	unLockReg00
	bge	a0,zero,.L375
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L375
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+1704)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC52)
	li	a4,1041
	addi	a3,a3,%lo(.LANCHOR0+1704)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC52)
	call	printk
	j	.L375
	.align	1
.L377:
	lw	a5,28(s1)
	beq	a5,zero,.L375
	lw	a5,8(s1)
	beq	a5,zero,.L388
	mv	a0,s1
	call	enableJpegDecoder
	j	.L375
	.align	1
.L388:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L375
	call	enableDecoder.part.0
	j	.L375
	.size	VeEnableVe, .-VeEnableVe
	.section	.rodata.str1.4
	.align	2
.LC53:
	.string	"%s: %s <%s:%u>: \033[40;31mdisableJpegDecoder: get top reg 0x00 lock error, please check\n\033[0m\n"
	.align	2
.LC54:
	.string	"%s: %s <%s:%u>: \033[40;31mdisableJpegDecoder: release top reg 0x00 lock error, please check\n\033[0m\n"
	.text
	.align	1
	.type	disableJpegDecoder, @function
disableJpegDecoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	sw	s1,4(sp)
	mv	s2,a0
	call	lockReg00
	bge	a0,zero,.L396
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L396
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1720)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC53)
	lw	a1,24(a5)
	li	a4,1213
	addi	a3,a3,%lo(.LANCHOR0+1720)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC53)
	call	printk
	.align	1
.L396:
	lw	a5,76(s2)
	beq	a5,zero,.L397
	li	a0,0
	call	veInquireIdle
	.align	1
.L397:
	lui	s1,%hi(.LANCHOR1)
	addi	s1,s1,%lo(.LANCHOR1)
	lw	a0,20(s1)
	call	mutex_lock
	lw	a4,8(s1)
	mv	a0,s2
	lw	a5,44(a4)
	andi	a5,a5,-9
	sw	a5,44(a4)
	call	unLockReg00
	mv	s2,a0
	lw	a0,20(s1)
	call	mutex_unlock
	bge	s2,zero,.L395
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L395
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1720)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC54)
	lw	a1,24(a5)
	li	a4,1229
	addi	a3,a3,%lo(.LANCHOR0+1720)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC54)
	call	printk
	.align	1
.L395:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	disableJpegDecoder, .-disableJpegDecoder
	.section	.rodata.str1.4
	.align	2
.LC55:
	.string	"%s: %s <%s:%u>: \033[40;31mdisableEncoder: get top reg 0x00 lock error, please check\n\033[0m\n"
	.align	2
.LC56:
	.string	"%s: %s <%s:%u>: \033[40;31mdisableEncoder: release top reg 0x00 lock error, please check\n\033[0m\n"
	.align	2
.LC57:
	.string	"vcu mode: no need disable encoder"
	.text
	.align	1
	.globl	VeDisableVe
	.type	VeDisableVe, @function
VeDisableVe:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	lw	a5,84(a0)
	mv	s1,a0
	bnec	a5,1,.L404
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lw	a0,4(a5)
	li	a2,0
	li	a1,1536
	call	rt_cedardev_ioctl
	.align	1
.L404:
	lw	a5,32(s1)
	beq	a5,zero,.L405
	lw	a5,16(s1)
	bne	a5,zero,.L406
	mv	a0,s1
	call	lockReg00
	bge	a0,zero,.L407
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L407
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1740)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC55)
	lw	a1,24(a5)
	li	a4,1054
	addi	a3,a3,%lo(.LANCHOR0+1740)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC55)
	call	printk
	.align	1
.L407:
	lw	a5,76(s1)
	beq	a5,zero,.L408
	li	a0,0
	call	veInquireIdle
	.align	1
.L408:
	lui	s2,%hi(.LANCHOR1)
	addi	a5,s2,%lo(.LANCHOR1)
	lw	a0,20(a5)
	addi	s2,s2,%lo(.LANCHOR1)
	call	mutex_lock
	lw	a3,0(s1)
	li	a4,4096
	andi	a2,a3,-65
	addi	a4,a4,1571
	lw	a5,4(s1)
	bne	a2,a4,.L409
	beq	a5,zero,.L410
	.align	1
.L409:
	li	a4,4096
	addi	a4,a4,1573
	bne	a3,a4,.L418
	beq	a5,zero,.L410
	.align	1
.L418:
	li	a4,4096
	addi	a4,a4,1617
	bne	a3,a4,.L419
	beq	a5,zero,.L410
	.align	1
.L419:
	lw	a5,8(s2)
	lw	a4,68(a5)
	andi	a4,a4,-65
	sw	a4,68(a5)
	lw	a4,56(s1)
	bne	a4,zero,.L410
	lw	a4,68(a5)
	andi	a4,a4,-129
	sw	a4,68(a5)
	.align	1
.L410:
	lw	a0,20(s2)
	call	mutex_unlock
	mv	a0,s1
	call	unLockReg00
	bge	a0,zero,.L403
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L403
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1740)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC56)
	lw	a1,24(a5)
	li	a4,1086
	addi	a3,a3,%lo(.LANCHOR0+1740)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC56)
	call	printk
	.align	1
.L403:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L406:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L403
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1756)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	addi	a4,a4,-1878
	addi	a3,a3,%lo(.LANCHOR0+1756)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC57)
	addi	a0,a0,%lo(.LC57)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	j	.L403
	.align	1
.L405:
	lw	a5,28(s1)
	beq	a5,zero,.L403
	lw	a5,8(s1)
	beq	a5,zero,.L417
	mv	a0,s1
	call	disableJpegDecoder
	j	.L403
	.align	1
.L417:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L403
	call	disableDecoder.part.0
	j	.L403
	.size	VeDisableVe, .-VeDisableVe
	.section	.rodata.str1.4
	.align	2
.LC58:
	.string	"%s: %s <%s:%u>: \033[40;31mveaw_get_ft_zone failed\n\033[0m\n"
	.align	2
.LC59:
	.string	"%s: %s <%s:%u>: *** set ve freq to %d Mhz ***\n"
	.text
	.align	1
	.globl	VeSetSpeed
	.type	VeSetSpeed, @function
VeSetSpeed:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	li	a5,135168
	lw	a4,0(a0)
	lui	s3,%hi(.LANCHOR1)
	addi	a5,a5,272
	mv	s1,a0
	mv	s2,a1
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	addi	s3,s3,%lo(.LANCHOR1)
	bne	a4,a5,.L428
	li	a5,196608
	lw	a4,4(a0)
	addi	a5,a5,273
	bne	a4,a5,.L428
	addi	a0,s0,-36
	sw	zero,-36(s0)
	call	veaw_get_ft_zone
	bge	a0,zero,.L429
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L429
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1768)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC58)
	lw	a1,24(a5)
	addi	a4,a4,-2044
	addi	a3,a3,%lo(.LANCHOR0+1768)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC58)
	call	printk
	.align	1
.L429:
	lw	a5,-36(s0)
	bbc	a5,6,.L428
	lw	a4,52(s1)
	li	a5,510
	bleu	a4,a5,.L431
	sw	a5,52(s1)
	.align	1
.L431:
	lw	a5,80(s1)
	li	a4,24
	mul	a5,a5,a4
	li	a4,510
	add	a5,s3,a5
	sw	a4,80(a5)
	bleu	s2,a4,.L428
	li	s2,510
	.align	1
.L428:
	mv	a0,s1
	call	lockDecoder
	lw	a4,92(s1)
	lw	a5,96(s1)
	beq	a4,a5,.L433
	mv	a0,s1
	call	lockEncoder
	.align	1
.L433:
	lw	a4,92(s1)
	lw	a5,100(s1)
	beq	a4,a5,.L434
	mv	a0,s1
	call	lockJpegDecoder
	.align	1
.L434:
	lw	a0,4(s3)
	mv	a2,s2
	li	a1,263
	call	rt_cedardev_ioctl
	mv	s3,a0
	mv	a0,s1
	call	unLockDecoder
	lw	a4,92(s1)
	lw	a5,96(s1)
	beq	a4,a5,.L435
	mv	a0,s1
	call	unLockEncoder
	.align	1
.L435:
	lw	a1,100(s1)
	lw	a5,92(s1)
	beq	a5,a1,.L436
	mv	a0,s1
	call	veHwUnLock
	.align	1
.L436:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,3
	bgtu	a4,a5,.L427
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1768)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC59)
	lw	a1,12(a1)
	mv	a5,s2
	addi	a4,a4,-2012
	addi	a3,a3,%lo(.LANCHOR0+1768)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC59)
	call	printk
	.align	1
.L427:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s4,24(sp)
	mv	a0,s3
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
	.size	VeSetSpeed, .-VeSetSpeed
	.section	.rodata.str1.4
	.align	2
.LC60:
	.string	"%s: %s <%s:%u>: \033[40;31msetTopRegistersJpeg: get top reg 0x00 lock error, please check\n\033[0m\n"
	.align	2
.LC61:
	.string	"%s: %s <%s:%u>: \033[40;31msetTopRegistersJpeg: release top reg 0x00 lock error, please check\n\033[0m\n"
	.text
	.align	1
	.globl	setTopRegistersJpeg
	.type	setTopRegistersJpeg, @function
setTopRegistersJpeg:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	li	a1,0
	mv	s1,a0
	call	VeGetGroupRegAddr
	lw	a5,28(a0)
	andi	a5,a5,-257
	sw	a5,28(a0)
	li	a5,4096
	lw	a4,0(s1)
	addi	a5,a5,1561
	bne	a4,a5,.L443
	lw	a5,4(s1)
	bne	a5,zero,.L443
	lw	a5,28(a0)
	andi	a5,a5,-1025
	sw	a5,28(a0)
	.align	1
.L443:
	mv	a0,s1
	call	lockReg00
	bge	a0,zero,.L444
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L444
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1780)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC60)
	lw	a1,24(a5)
	li	a4,700
	addi	a3,a3,%lo(.LANCHOR0+1780)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC60)
	call	printk
	.align	1
.L444:
	li	a1,0
	mv	a0,s1
	call	VeGetGroupRegAddr
	lw	a5,40(s1)
	li	a4,4096
	blt	a5,a4,.L445
	lw	a5,0(a0)
	li	a4,2097152
	or	a5,a5,a4
	sw	a5,0(a0)
	lw	a5,0(a0)
	li	a4,4194304
	or	a5,a5,a4
	.align	1
.L450:
	sw	a5,0(a0)
	mv	a0,s1
	call	unLockReg00
	bge	a0,zero,.L442
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L442
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1780)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC61)
	lw	a1,24(a5)
	li	a4,722
	addi	a3,a3,%lo(.LANCHOR0+1780)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC61)
	call	printk
	.align	1
.L442:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L445:
	li	a4,2047
	ble	a5,a4,.L447
	lw	a5,0(a0)
	li	a4,2097152
	or	a5,a5,a4
	.align	1
.L451:
	li	a4,-4194304
	sw	a5,0(a0)
	lw	a5,0(a0)
	addi	a4,a4,-1
	and	a5,a5,a4
	j	.L450
	.align	1
.L447:
	lw	a5,0(a0)
	li	a4,-2097152
	addi	a4,a4,-1
	and	a5,a5,a4
	j	.L451
	.size	setTopRegistersJpeg, .-setTopRegistersJpeg
	.section	.rodata.str1.4
	.align	2
.LC63:
	.string	"%s: %s <%s:%u>: \033[40;31mresetEncoder: get top reg 0x04 lock error, please check\n\033[0m\n"
	.align	2
.LC64:
	.string	"just reset encoder"
	.align	2
.LC65:
	.string	"%s: %s <%s:%u>: \033[40;31mresetEncoder: release top reg 0x04 lock error, please check\n\033[0m\n"
	.align	2
.LC66:
	.string	"%s: %s <%s:%u>: reset vcu and encoder\n"
	.align	2
.LC67:
	.string	"step1: write 1 to vcu_reset, value = 0x%x"
	.align	2
.LC68:
	.string	"step2: write 1 to enc_reset, value = 0x%x"
	.align	2
.LC69:
	.string	"step3: write 0 to enc_reset, value = 0x%x"
	.align	2
.LC70:
	.string	"step4: write 0 to vcu_reset, value = 0x%x"
	.align	2
.LC71:
	.string	"write 0: reset vcu write top_reg_44, value = 0x%x"
	.align	2
.LC72:
	.string	"vcu mode: no need reset encoder"
	.align	2
.LC73:
	.string	"%s: %s <%s:%u>: \033[40;31mresetJpegDecoder: get top reg 0x04 lock error, please check\n\033[0m\n"
	.align	2
.LC74:
	.string	"%s: %s <%s:%u>: \033[40;31mresetJpegDecoder: release top reg 0x04 lock error, please check\n\033[0m\n"
	.align	2
.LC75:
	.string	"%s: %s <%s:%u>: \033[40;31mresetDecoder: get top reg 0x04 lock error, please check\n\033[0m\n"
	.align	2
.LC76:
	.string	"%s: %s <%s:%u>: \033[40;31mresetDecoder: release top reg 0x04 lock error, please check\n\033[0m\n"
	.align	2
.LC77:
	.string	"%s: %s <%s:%u>: \033[40;31msetTopRegisters: get top reg 0x00 lock error, please check\n\033[0m\n"
	.align	2
.LC78:
	.string	"%s: %s <%s:%u>: \033[40;31msetTopRegisters: release top reg 0x00 lock error, please check\n\033[0m\n"
	.section	.srodata.cst8
	.align	3
.LC62:
	.word	-143888
	.word	-77873
	.text
	.align	1
	.globl	VeReset
	.type	VeReset, @function
VeReset:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	lw	a5,32(a0)
	mv	s1,a0
	beq	a5,zero,.L453
	lw	a5,16(a0)
	lui	s2,%hi(.LANCHOR1)
	addi	s2,s2,%lo(.LANCHOR1)
	bne	a5,zero,.L454
	li	a4,143360
	lw	a5,0(a0)
	addi	a4,a4,16
	lw	a3,4(a0)
	bne	a5,a4,.L499
	li	a4,77824
	addi	a4,a4,32
	beq	a3,a4,.L455
	.align	1
.L499:
	lui	a2,%hi(.LC62)
	lw	a4,%lo(.LC62)(a2)
	lw	a2,%lo(.LC62+4)(a2)
	add	a4,a5,a4
	sltu	a5,a4,a5
	add	a3,a3,a2
	add	a5,a5,a3
	bne	a5,zero,.L457
	li	a5,1
	bgtu	a4,a5,.L457
	.align	1
.L455:
	li	a1,4096
	lw	a0,4(s2)
	li	a2,0
	addi	a1,a1,-2045
	call	rt_cedardev_ioctl
	.align	1
.L457:
	lw	a5,80(s1)
	li	a4,24
	mul	a5,a5,a4
	add	a5,s2,a5
	lw	a4,72(a5)
	bne	a4,zero,.L459
	lw	a5,76(a5)
	bne	a5,zero,.L459
	lw	a5,48(s2)
	bnec	a5,1,.L460
	.align	1
.L459:
	lw	a5,72(s1)
	beq	a5,zero,.L461
	li	a4,143360
	lw	a5,0(s1)
	addi	a4,a4,16
	lw	a3,4(s1)
	bne	a5,a4,.L500
	li	a4,77824
	addi	a4,a4,32
	beq	a3,a4,.L462
	.align	1
.L500:
	lui	a2,%hi(.LC62)
	lw	a4,%lo(.LC62)(a2)
	lw	a2,%lo(.LC62+4)(a2)
	add	a4,a5,a4
	sltu	a5,a4,a5
	add	a3,a3,a2
	add	a5,a5,a3
	bne	a5,zero,.L461
	li	a5,1
	bgtu	a4,a5,.L461
	.align	1
.L462:
	li	a0,0
	call	veInquireIdle
	.align	1
.L461:
	mv	a0,s1
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	call	lockReg04
	bge	a0,zero,.L465
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L465
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1800)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC63)
	lw	a1,24(a5)
	li	a4,861
	addi	a3,a3,%lo(.LANCHOR0+1800)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC63)
	call	printk
	.align	1
.L465:
	lw	a0,20(s2)
	call	mutex_lock
	lw	a5,8(s2)
	lw	a4,68(a5)
	ori	a4,a4,1
	sw	a4,68(a5)
	lw	a4,68(a5)
	andi	a4,a4,-2
	sw	a4,68(a5)
	lw	a0,20(s2)
	call	mutex_unlock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L466
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1800)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,870
	addi	a3,a3,%lo(.LANCHOR0+1800)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC64)
	addi	a0,a0,%lo(.LC64)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L466:
	mv	a0,s1
	call	unLockReg04
	bge	a0,zero,.L452
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L452
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1800)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC65)
	lw	a1,24(a5)
	li	a4,873
	addi	a3,a3,%lo(.LANCHOR0+1800)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC65)
	.align	1
.L517:
	call	printk
	j	.L452
	.align	1
.L460:
	mv	a0,s1
	call	resetDecAndEnc
	.align	1
.L452:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L454:
	lui	s1,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,5
	bgtu	a4,a5,.L470
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1816)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC66)
	lw	a1,20(a5)
	li	a4,887
	addi	a3,a3,%lo(.LANCHOR0+1816)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC66)
	call	printk
	.align	1
.L470:
	lw	a0,20(s2)
	call	mutex_lock
	lw	s4,8(s2)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	lw	s3,68(s4)
	li	a5,2
	ori	s5,s3,16
	bgtu	a4,a5,.L471
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1816)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,903
	addi	a3,a3,%lo(.LANCHOR0+1816)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC67)
	addi	a0,a0,%lo(.LC67)
	mv	a1,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L471:
	sw	s5,68(s4)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	ori	s5,s3,1
	bgtu	a4,a5,.L472
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1816)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,908
	addi	a3,a3,%lo(.LANCHOR0+1816)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC68)
	addi	a0,a0,%lo(.LC68)
	mv	a1,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L472:
	li	a1,1010
	li	a0,1000
	sw	s5,68(s4)
	call	usleep_range
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	andi	s5,s3,-2
	bgtu	a4,a5,.L473
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1816)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,915
	addi	a3,a3,%lo(.LANCHOR0+1816)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC69)
	addi	a0,a0,%lo(.LC69)
	mv	a1,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L473:
	li	a1,1010
	li	a0,1000
	sw	s5,68(s4)
	call	usleep_range
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	andi	s3,s3,-17
	bgtu	a4,a5,.L474
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1816)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,922
	addi	a3,a3,%lo(.LANCHOR0+1816)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC70)
	addi	a0,a0,%lo(.LC70)
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L474:
	sw	s3,68(s4)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	bgtu	a4,a5,.L475
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1816)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,924
	addi	a3,a3,%lo(.LANCHOR0+1816)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC71)
	addi	a0,a0,%lo(.LC71)
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L475:
	lw	a0,20(s2)
	call	mutex_unlock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	bgtu	a4,a5,.L452
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(__FUNCTION__.34)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,1715
	addi	a3,a3,%lo(__FUNCTION__.34)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lui	a0,%hi(.LC72)
	addi	a0,a0,%lo(.LC72)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	j	.L452
	.align	1
.L453:
	lw	a5,28(a0)
	beq	a5,zero,.L452
	lw	a3,0(a0)
	lw	a1,8(a0)
	li	a5,135168
	lw	a4,4(a0)
	andi	a2,a3,-257
	addi	a5,a5,16
	beq	a1,zero,.L476
	bne	a2,a5,.L501
	li	a5,196608
	addi	a5,a5,273
	beq	a4,a5,.L452
	.align	1
.L501:
	li	a5,135168
	addi	a2,a5,528
	bne	a3,a2,.L502
	addi	a5,a5,272
	beq	a4,a5,.L452
	.align	1
.L502:
	mv	a0,s1
	call	disableJpegDecoder
	mv	a0,s1
	call	lockReg04
	bge	a0,zero,.L479
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L479
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1832)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC73)
	lw	a1,24(a5)
	li	a4,818
	addi	a3,a3,%lo(.LANCHOR0+1832)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC73)
	call	printk
	.align	1
.L479:
	lui	s2,%hi(.LANCHOR1)
	addi	s2,s2,%lo(.LANCHOR1)
	lw	a0,20(s2)
	call	mutex_lock
	lw	a5,8(s2)
	lw	a4,44(a5)
	ori	a4,a4,1
	sw	a4,44(a5)
	lw	a4,44(a5)
	andi	a4,a4,-2
	sw	a4,44(a5)
	lw	a0,20(s2)
	call	mutex_unlock
	mv	a0,s1
	call	unLockReg04
	bge	a0,zero,.L480
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L480
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1832)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC74)
	lw	a1,24(a5)
	li	a4,828
	addi	a3,a3,%lo(.LANCHOR0+1832)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC74)
	call	printk
	.align	1
.L480:
	mv	a0,s1
	call	enableJpegDecoder
	mv	a0,s1
	call	setTopRegistersJpeg
	j	.L452
	.align	1
.L476:
	bne	a2,a5,.L503
	li	a5,196608
	addi	a5,a5,273
	beq	a4,a5,.L452
	.align	1
.L503:
	li	a5,135168
	addi	a2,a5,528
	bne	a3,a2,.L504
	addi	a5,a5,272
	beq	a4,a5,.L452
	.align	1
.L504:
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L483
	call	disableDecoder.part.0
	.align	1
.L483:
	lw	a5,48(s1)
	bne	a5,zero,.L484
	lw	a4,80(s1)
	li	a3,24
	mul	a4,a4,a3
	lui	s3,%hi(.LANCHOR1)
	addi	a5,s3,%lo(.LANCHOR1)
	add	a5,a5,a4
	lw	a4,72(a5)
	addi	s3,s3,%lo(.LANCHOR1)
	bne	a4,zero,.L485
	lw	a5,76(a5)
	bne	a5,zero,.L485
	lw	a5,48(s3)
	bnec	a5,1,.L486
	.align	1
.L485:
	mv	a0,s1
	call	lockReg04
	bge	a0,zero,.L487
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L487
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1852)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC75)
	lw	a1,24(a5)
	li	a4,771
	addi	a3,a3,%lo(.LANCHOR0+1852)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC75)
	call	printk
	.align	1
.L487:
	lw	a0,20(s3)
	call	mutex_lock
	lw	a5,8(s3)
	lw	a4,44(a5)
	ori	a4,a4,1
	sw	a4,44(a5)
	lw	a4,44(a5)
	andi	a4,a4,-2
	sw	a4,44(a5)
	lw	a0,20(s3)
	call	mutex_unlock
	mv	a0,s1
	call	unLockReg04
	bge	a0,zero,.L489
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L491
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1852)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC76)
	lw	a1,24(a5)
	li	a4,782
	addi	a3,a3,%lo(.LANCHOR0+1852)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC76)
	call	printk
	.align	1
.L489:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L491
	call	enableDecoder.part.0
	.align	1
.L491:
	li	a1,0
	mv	a0,s1
	call	VeGetGroupRegAddr
	lw	a5,28(a0)
	andi	a5,a5,-257
	sw	a5,28(a0)
	li	a5,4096
	lw	a4,0(s1)
	addi	a5,a5,1561
	bne	a4,a5,.L494
	lw	a5,4(s1)
	bne	a5,zero,.L494
	lw	a5,28(a0)
	andi	a5,a5,-1025
	sw	a5,28(a0)
	.align	1
.L494:
	lw	a5,108(a0)
	li	a2,-268435456
	and	a5,a5,a2
	sw	a5,108(a0)
	sh	zero,112(a0)
	sh	zero,114(a0)
	sh	zero,116(a0)
	addi	a5,a0,128
	sh	zero,118(a0)
	lw	a3,12(a5)
	bfoz	a3,a3,29,0
	sw	a3,12(a5)
	lw	a4,12(a5)
	and	a4,a4,a2
	sw	a4,12(a5)
	lw	a4,16(a5)
	andi	a4,a4,-113
	sw	a4,16(a5)
	lw	a4,16(a5)
	andi	a4,a4,-8
	sw	a4,16(a5)
	lw	a5,72(a0)
	andi	a5,a5,-4
	sw	a5,72(a0)
	lw	a5,72(a0)
	andi	a5,a5,-13
	sw	a5,72(a0)
	sw	zero,76(a0)
	mv	a0,s1
	call	lockReg00
	bge	a0,zero,.L495
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L495
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1868)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC77)
	lw	a1,24(a5)
	li	a4,640
	addi	a3,a3,%lo(.LANCHOR0+1868)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC77)
	call	printk
	.align	1
.L495:
	li	a1,0
	mv	a0,s1
	call	VeGetGroupRegAddr
	lw	a5,40(s1)
	li	a4,4096
	blt	a5,a4,.L496
	lw	a5,0(a0)
	li	a4,2097152
	or	a5,a5,a4
	sw	a5,0(a0)
	lw	a5,0(a0)
	li	a4,4194304
	or	a5,a5,a4
	.align	1
.L515:
	sw	a5,0(a0)
	mv	a0,s1
	call	unLockReg00
	bge	a0,zero,.L452
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L452
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1868)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC78)
	lw	a1,24(a5)
	li	a4,661
	addi	a3,a3,%lo(.LANCHOR0+1868)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC78)
	j	.L517
	.align	1
.L484:
	bnec	a5,1,.L489
	.align	1
.L486:
	mv	a0,s1
	call	resetDecAndEnc
	j	.L489
	.align	1
.L496:
	li	a4,2047
	ble	a5,a4,.L498
	lw	a5,0(a0)
	li	a4,2097152
	or	a5,a5,a4
	.align	1
.L516:
	li	a4,-4194304
	sw	a5,0(a0)
	lw	a5,0(a0)
	addi	a4,a4,-1
	and	a5,a5,a4
	j	.L515
	.align	1
.L498:
	lw	a5,0(a0)
	li	a4,-2097152
	addi	a4,a4,-1
	and	a5,a5,a4
	j	.L516
	.size	VeReset, .-VeReset
	.section	.rodata.str1.4
	.align	2
.LC79:
	.string	"the get dec_ip_version:%08x\n"
	.align	2
.LC80:
	.string	"%s: %s <%s:%u>: can not get the ve version ,both 0xf0 and 0xe0 is 0, try to read again\n\n"
	.align	2
.LC81:
	.string	"the get enc_ip_version:%08x\n"
	.align	2
.LC82:
	.string	"%s: %s <%s:%u>: can not get the ve version ,both 0xf0 and 0xe4 is 0, try to read again\n\n"
	.align	2
.LC83:
	.string	"the get enc_dec_ip_version:0x%llx, gVeEnvironmentInfo.address_macc:0x%lx"
	.text
	.align	1
	.globl	getIcVersion
	.type	getIcVersion, @function
getIcVersion:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	ra,60(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	addi	s0,sp,64
	lui	s1,%hi(.LANCHOR1)
	addi	s3,s1,%lo(.LANCHOR1)
	mv	s2,a0
	lw	a0,20(s3)
	call	mutex_lock
	lw	a4,56(s3)
	lw	a5,60(s3)
	or	a3,a4,a5
	bne	a3,zero,.L536
	lui	s3,%hi(.LANCHOR0+1884)
	lui	s4,%hi(CDC_LOG_LEVEL_NAME)
	addi	s1,s1,%lo(.LANCHOR1)
	li	s5,1
	lui	s7,%hi(CDC_GLOBAL_LOG_LEVEL)
	addi	s3,s3,%lo(.LANCHOR0+1884)
	addi	s4,s4,%lo(CDC_LOG_LEVEL_NAME)
	lui	s6,%hi(.LC0)
	lui	s8,%hi(.LC6)
	.align	1
.L519:
	lw	a5,8(s1)
	lw	a4,240(a5)
	sw	a4,-60(s0)
	lw	a4,-60(s0)
	bne	a4,zero,.L522
	lw	a5,224(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	sw	a5,-52(s0)
	li	a5,2
	bgtu	a4,a5,.L523
	lw	a1,8(s4)
	li	a4,1255
	mv	a3,s3
	addi	a2,s6,%lo(.LC0)
	addi	a0,s8,%lo(.LC6)
	call	printk
	lw	a1,-52(s0)
	lui	a0,%hi(.LC79)
	addi	a0,a0,%lo(.LC79)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L523:
	lw	a4,-52(s0)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	bne	a4,zero,.L524
	li	a4,5
	bgtu	a5,a4,.L530
	lui	a0,%hi(.LC80)
	lw	a1,20(s4)
	li	a4,1258
	mv	a3,s3
	addi	a2,s6,%lo(.LC0)
	addi	a0,a0,%lo(.LC80)
	.align	1
.L542:
	call	printk
	.align	1
.L530:
	li	a2,0
	li	a3,0
	li	a5,3
	sw	a2,0(s2)
	sw	a3,4(s2)
	bgtu	s5,a5,.L539
	li	a1,1010
	li	a0,1000
	addi	s5,s5,1
	call	usleep_range
	j	.L519
	.align	1
.L536:
	lw	a0,20(s3)
	sw	a4,0(s2)
	sw	a5,4(s2)
	.align	1
.L540:
	call	mutex_unlock
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L524:
	lw	a4,8(s1)
	lw	a4,228(a4)
	sw	a4,-56(s0)
	li	a4,2
	bgtu	a5,a4,.L528
	lw	a1,8(s4)
	li	a4,1277
	mv	a3,s3
	addi	a2,s6,%lo(.LC0)
	addi	a0,s8,%lo(.LC6)
	call	printk
	lw	a1,-56(s0)
	lui	a0,%hi(.LC81)
	addi	a0,a0,%lo(.LC81)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L528:
	lw	a4,-56(s0)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	bne	a4,zero,.L529
	li	a4,5
	bgtu	a5,a4,.L530
	lui	a0,%hi(.LC82)
	lw	a1,20(s4)
	li	a4,1280
	mv	a3,s3
	addi	a2,s6,%lo(.LC0)
	addi	a0,a0,%lo(.LC82)
	j	.L542
	.align	1
.L529:
	lw	s3,-52(s0)
	lw	s4,-56(s0)
	li	a4,2
	bgtu	a5,a4,.L532
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1884)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,1299
	addi	a3,a3,%lo(.LANCHOR0+1884)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lw	a4,8(s1)
	lw	a5,12(s1)
	lui	a0,%hi(.LC83)
	addi	a0,a0,%lo(.LC83)
	mv	a2,s4
	mv	a3,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L532:
	lw	a5,-52(s0)
	lw	a4,-56(s0)
	sw	a5,4(s2)
	sw	a4,0(s2)
	.align	1
.L533:
	lw	a4,0(s2)
	lw	a5,4(s2)
	sw	a4,56(s1)
	sw	a5,60(s1)
	.align	1
.L539:
	lw	a0,20(s1)
	j	.L540
	.align	1
.L522:
	lw	a5,-60(s0)
	sw	zero,4(s2)
	srli	a5,a5,16
	sw	a5,0(s2)
	j	.L533
	.size	getIcVersion, .-getIcVersion
	.section	.rodata.str1.4
	.align	2
.LC84:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC for vecontext failed\033[0m\n"
	.align	2
.LC85:
	.string	"*****************gVeEnvironmentInfo.nVeRefCount = %d"
	.align	2
.LC86:
	.string	"/dev/cedar_dev"
	.align	2
.LC87:
	.string	"%s: %s <%s:%u>: shutdown  power up ve\n"
	.align	2
.LC88:
	.string	"**********gVeEnvironmentInfo.nVeDriverFd = %d"
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: debug:ve reg addr is 0x%x\n"
	.align	2
.LC90:
	.string	"%s: %s <%s:%u>: *** ic_version = 0x%llx,\n"
	.align	2
.LC91:
	.string	"use_ve_hw_process_lock"
	.align	2
.LC92:
	.string	"%s: %s <%s:%u>: bUseProcessLock = %d, eVeHwLockType = %d\n"
	.align	2
.LC93:
	.string	"pVeContext->nIcVeVersion"
	.align	2
.LC94:
	.string	"%s: %s <%s:%u>: \033[40;31mcheck (%s) failed:You should know ic version!\033[0m\n"
	.align	2
.LC95:
	.string	"i < VLPL_size"
	.align	2
.LC96:
	.string	"%s: %s <%s:%u>: \033[40;31mcheck (%s) failed:IC not support. '0x%llx'\033[0m\n"
	.align	2
.LC97:
	.string	"%s: %s <%s:%u>: *** nPhyOffset = 0x%x\n"
	.align	2
.LC99:
	.string	"%s: %s <%s:%u>: ve init ok\n"
	.section	.srodata.cst8
	.align	3
.LC98:
	.word	-143888
	.word	-77873
	.text
	.align	1
	.globl	VeInitialize
	.type	VeInitialize, @function
VeInitialize:
	addi	sp,sp,-64
	sw	ra,60(sp)
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	addi	s0,sp,64
	lui	s2,%hi(.LANCHOR1)
	addi	a5,s2,%lo(.LANCHOR1)
	mv	s4,a0
	lw	a0,16(a5)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	call	mutex_lock
	li	a0,128
	call	vmalloc
	mv	s1,a0
	bne	a0,zero,.L544
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L543
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1900)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC84)
	lw	a1,24(a5)
	li	a4,1396
	addi	a3,a3,%lo(.LANCHOR0+1900)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC84)
	.align	1
.L624:
	call	printk
	.align	1
.L543:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	mv	a0,s1
	lw	s1,52(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L544:
	li	a2,128
	li	a1,0
	call	memset
	li	a2,36
	mv	a1,s4
	addi	a0,s1,28
	call	memcpy
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	addi	s2,s2,%lo(.LANCHOR1)
	bgtu	a4,a5,.L546
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1900)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,1403
	addi	a3,a3,%lo(.LANCHOR0+1900)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lw	a1,0(s2)
	lui	a0,%hi(.LC85)
	addi	a0,a0,%lo(.LC85)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L546:
	lw	a5,0(s2)
	bne	a5,zero,.L547
	lui	a0,%hi(.LC86)
	addi	a0,a0,%lo(.LC86)
	sw	zero,48(s2)
	call	veaw_open
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	sw	a0,4(s2)
	bgtu	a4,a5,.L548
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1900)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC87)
	lw	a1,12(a5)
	li	a4,1416
	addi	a3,a3,%lo(.LANCHOR0+1900)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC87)
	call	printk
	.align	1
.L548:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L549
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1900)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	li	a4,1419
	addi	a3,a3,%lo(.LANCHOR0+1900)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	lw	a1,4(s2)
	lui	a0,%hi(.LC88)
	addi	a0,a0,%lo(.LC88)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L549:
	lw	a0,4(s2)
	li	a2,0
	li	a1,518
	call	rt_cedardev_ioctl
	lw	a0,4(s2)
	li	a2,300
	li	a1,263
	call	rt_cedardev_ioctl
	li	a2,24
	li	a1,0
	addi	a0,s0,-56
	call	memset
	lw	a0,4(s2)
	addi	a2,s0,-56
	li	a1,257
	call	rt_cedardev_ioctl
	lw	a0,4(s2)
	call	veaw_mmap
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	sw	a0,8(s2)
	sw	zero,12(s2)
	bgtu	a4,a5,.L550
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	mv	a6,a0
	lui	a3,%hi(.LANCHOR0+1900)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC89)
	lw	a1,12(a5)
	li	a7,0
	li	a4,1436
	addi	a3,a3,%lo(.LANCHOR0+1900)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC89)
	call	printk
	.align	1
.L550:
	li	a1,4096
	lw	a0,4(s2)
	li	a2,0
	addi	a1,a1,-1791
	call	rt_cedardev_ioctl
	.align	1
.L547:
	lw	a5,8(s2)
	mv	a0,s1
	sw	a5,12(s1)
	call	getIcVersion
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,4
	bgtu	a4,a5,.L551
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1900)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC90)
	lw	a6,0(s1)
	lw	a7,4(s1)
	lw	a1,16(a5)
	li	a4,1452
	addi	a3,a3,%lo(.LANCHOR0+1900)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC90)
	call	printk
	.align	1
.L551:
	lui	a0,%hi(.LC91)
	li	a5,1
	li	a1,0
	addi	a0,a0,%lo(.LC91)
	sw	a5,88(s1)
	call	CdcGetConfigParamterInt
	mv	a5,a0
	bnec	a0,1,.L552
	sw	a0,88(s1)
	.align	1
.L552:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a4,3
	bgtu	a3,a4,.L553
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1900)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC92)
	lw	a6,88(s1)
	lw	a1,12(a1)
	li	a4,1466
	addi	a3,a3,%lo(.LANCHOR0+1900)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC92)
	call	printk
	.align	1
.L553:
	lw	a5,0(s1)
	lw	a4,4(s1)
	or	a5,a5,a4
	bne	a5,zero,.L554
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L554
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a5,%hi(.LC93)
	lui	a3,%hi(.LANCHOR0+1916)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC94)
	lw	a1,24(a1)
	addi	a5,a5,%lo(.LC93)
	li	a4,269
	addi	a3,a3,%lo(.LANCHOR0+1916)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC94)
	call	printk
	.align	1
.L554:
	lw	a6,0(s1)
	lw	a7,4(s1)
	addi	a5,s2,64
	li	s4,0
	.align	1
.L557:
	lw	a4,0(a5)
	bne	a4,a6,.L555
	lw	a4,4(a5)
	bne	a4,a7,.L555
	sw	s4,80(s1)
	.align	1
.L556:
	li	a4,24
	mul	a4,s4,a4
	lw	a3,88(s1)
	add	a4,s2,a4
	lw	a5,72(a4)
	lw	a2,76(a4)
	bnec	a3,1,.L559
	sw	a3,92(s1)
	beq	a5,zero,.L560
	li	a3,2
	.align	1
.L560:
	sw	a3,96(s1)
	li	a4,128
	beq	a2,zero,.L561
	li	a4,4
	.align	1
.L561:
	sw	a4,100(s1)
	li	a4,24
	mul	s4,s4,a4
	li	a4,143360
	addi	a4,a4,528
	add	s4,s2,s4
	lw	a3,64(s4)
	bne	a3,a4,.L562
	li	a4,77824
	lw	a3,68(s4)
	addi	a4,a4,48
	bne	a3,a4,.L562
	li	a4,1
	sw	a4,100(s1)
	.align	1
.L562:
	or	a5,a5,a2
	beq	a5,zero,.L564
	li	a5,8
	sw	a5,104(s1)
	li	a5,16
	sw	a5,108(s1)
	.align	1
.L564:
	lw	a5,80(s1)
	li	a4,24
	mul	a5,a5,a4
	add	a5,s2,a5
	lw	a5,76(a5)
	beq	a5,zero,.L567
	lw	a4,36(s1)
	li	a5,257
	bne	a4,a5,.L567
	li	a5,1
	sw	a5,8(s1)
	.align	1
.L567:
	li	a3,73728
	lw	a5,0(s1)
	addi	a3,a3,16
	lw	a4,4(s1)
	bne	a5,a3,.L568
	li	a3,200704
	addi	a3,a3,16
	bne	a4,a3,.L568
	li	a5,3
	sw	a5,64(s1)
	.align	1
.L569:
	sw	zero,68(s1)
	j	.L573
	.align	1
.L555:
	addi	s4,s4,1
	addi	a5,a5,24
	bnec	s4,23,.L557
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L556
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a5,%hi(.LC95)
	lui	a3,%hi(.LANCHOR0+1916)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC96)
	addi	a5,a5,%lo(.LC95)
	li	a4,283
	addi	a3,a3,%lo(.LANCHOR0+1916)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC96)
	call	printk
	j	.L556
	.align	1
.L559:
	lw	a4,24(s2)
	snez	a5,a5
	sw	a4,112(s1)
	lw	a4,28(s2)
	sw	a5,96(s1)
	sw	a4,116(s1)
	lw	a4,32(s2)
	sw	zero,92(s1)
	sw	a4,120(s1)
	li	a5,2
	bne	a2,zero,.L565
	li	a5,128
	.align	1
.L565:
	sw	a5,100(s1)
	li	a5,24
	mul	s4,s4,a5
	li	a5,143360
	addi	a5,a5,528
	add	s4,s2,s4
	lw	a4,64(s4)
	bne	a4,a5,.L564
	li	a5,77824
	lw	a4,68(s4)
	addi	a5,a5,48
	bne	a4,a5,.L564
	sw	zero,100(s1)
	j	.L564
	.align	1
.L568:
	li	a3,135168
	addi	a3,a3,272
	bne	a5,a3,.L602
	li	a3,196608
	addi	a3,a3,273
	beq	a4,a3,.L616
	.align	1
.L602:
	li	a3,135168
	addi	a2,a3,528
	bne	a5,a2,.L601
	addi	a3,a3,272
	bne	a4,a3,.L601
	.align	1
.L616:
	li	a3,4
	.align	1
.L570:
	sw	a3,64(s1)
	li	a3,4096
	addi	a3,a3,1593
	bne	a5,a3,.L572
	li	a5,536870912
	bne	a4,zero,.L569
	.align	1
.L621:
	sw	a5,68(s1)
	.align	1
.L573:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L575
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1900)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC97)
	lw	a5,68(s1)
	lw	a1,12(a1)
	li	a4,1506
	addi	a3,a3,%lo(.LANCHOR0+1900)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC97)
	call	printk
	.align	1
.L575:
	li	a3,4096
	lw	a5,0(s1)
	addi	a3,a3,1587
	lw	a4,4(s1)
	bne	a5,a3,.L576
	bne	a4,zero,.L576
	.align	1
.L622:
	li	a5,1
	sw	a5,72(s1)
	.align	1
.L585:
	li	a5,1
	sw	a5,76(s1)
	j	.L587
	.align	1
.L601:
	li	a3,5
	j	.L570
	.align	1
.L572:
	bne	a4,zero,.L569
	li	a4,4096
	addi	a4,a4,1816
	bgtu	a5,a4,.L569
	li	a5,1073741824
	j	.L621
	.align	1
.L576:
	li	a3,4096
	addi	a3,a3,1616
	bne	a5,a3,.L578
	beq	a4,zero,.L622
	.align	1
.L604:
	li	a3,73728
	addi	a3,a3,16
	bne	a5,a3,.L605
	li	a3,200704
	addi	a3,a3,16
	beq	a4,a3,.L617
	.align	1
.L605:
	lui	a2,%hi(.LC98)
	lw	a3,%lo(.LC98)(a2)
	lw	a1,%lo(.LC98+4)(a2)
	add	a3,a5,a3
	sltu	a2,a3,a5
	add	a1,a4,a1
	add	a2,a2,a1
	bne	a2,zero,.L606
	li	a2,1
	bleu	a3,a2,.L617
	.align	1
.L606:
	li	a3,1
	sw	a3,72(s1)
	bne	a4,zero,.L587
	li	a4,4096
	addi	a4,a4,1817
	bleu	a5,a4,.L585
	.align	1
.L587:
	lw	a5,60(s1)
	mv	a0,s1
	sw	a5,16(s1)
	call	lockDecoder
	lw	a4,92(s1)
	lw	a5,96(s1)
	beq	a4,a5,.L588
	mv	a0,s1
	call	lockEncoder
	.align	1
.L588:
	lw	a4,92(s1)
	lw	a5,100(s1)
	beq	a4,a5,.L589
	mv	a0,s1
	call	lockJpegDecoder
	.align	1
.L589:
	lw	a5,0(s2)
	bne	a5,zero,.L590
	mv	a0,s1
	call	resetDecAndEnc
	.align	1
.L590:
	mv	a0,s1
	call	unLockDecoder
	lw	a4,92(s1)
	lw	a5,96(s1)
	beq	a4,a5,.L591
	mv	a0,s1
	call	unLockEncoder
	.align	1
.L591:
	lw	a1,100(s1)
	lw	a5,92(s1)
	beq	a5,a1,.L592
	mv	a0,s1
	call	veHwUnLock
	.align	1
.L592:
	lw	a1,52(s1)
	li	a5,899
	addi	a4,a1,-1
	bgtu	a4,a5,.L593
	.align	1
.L623:
	mv	a0,s1
	call	VeSetSpeed
	lw	a5,0(s2)
	lw	a0,16(s2)
	addi	a5,a5,1
	sw	a5,0(s2)
	call	mutex_unlock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L543
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1900)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC99)
	lw	a1,12(a5)
	li	a4,1568
	addi	a3,a3,%lo(.LANCHOR0+1900)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC99)
	j	.L624
	.align	1
.L578:
	bne	a4,zero,.L604
	li	a3,4096
	addi	a3,a3,1638
	bgtu	a5,a3,.L604
	.align	1
.L617:
	sw	zero,72(s1)
	j	.L587
	.align	1
.L593:
	li	a5,73728
	lw	a4,0(s1)
	addi	a5,a5,16
	bne	a4,a5,.L595
	li	a5,200704
	lw	a4,4(s1)
	addi	a5,a5,16
	bne	a4,a5,.L595
	lw	a5,36(s1)
	li	a4,278
	beq	a5,a4,.L596
	li	a4,275
	bne	a5,a4,.L595
	.align	1
.L596:
	li	a1,648
	j	.L623
	.align	1
.L595:
	lw	a5,80(s1)
	li	a4,24
	mul	a5,a5,a4
	add	a5,s2,a5
	lw	a1,80(a5)
	j	.L623
	.size	VeInitialize, .-VeInitialize
	.align	1
	.globl	getVeAwOpsS
	.type	getVeAwOpsS, @function
getVeAwOpsS:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	lui	a0,%hi(.LANCHOR1+616)
	addi	a0,a0,%lo(.LANCHOR1+616)
	addi	sp,sp,16
	jr	ra
	.size	getVeAwOpsS, .-getVeAwOpsS
	.globl	_veAwOpsS
	.globl	sReg_encoder1_default
	.globl	sReg_encoder0_default
	.globl	sReg_encpp_default
	.globl	gjdecMutex
	.globl	gencMutex
	.globl	gdecMutex
	.globl	gVeRegisterMutex
	.globl	gVeMutex
	.data
	.align	3
	.set	.LANCHOR1,. + 0
	.type	gVeEnvironmentInfo, @object
	.size	gVeEnvironmentInfo, 64
gVeEnvironmentInfo:
	.word	0
	.word	-1
	.word	0
	.word	0
	.word	gVeMutex
	.word	gVeRegisterMutex
	.word	gdecMutex
	.word	gencMutex
	.word	gjdecMutex
	.word	0
	.word	0
	.word	0
	.zero	8
	.word	0
	.word	0
	.type	policy_list, @object
	.size	policy_list, 552
policy_list:
	.word	5667
	.word	0
	.word	0
	.word	0
	.word	300
	.zero	4
	.word	5669
	.word	0
	.word	0
	.word	0
	.word	300
	.zero	4
	.word	5683
	.word	0
	.word	0
	.word	0
	.word	300
	.zero	4
	.word	5689
	.word	0
	.word	1
	.word	0
	.word	300
	.zero	4
	.word	5712
	.word	0
	.word	0
	.word	0
	.word	300
	.zero	4
	.word	5731
	.word	0
	.word	0
	.word	0
	.word	300
	.zero	4
	.word	5735
	.word	0
	.word	0
	.word	0
	.word	300
	.zero	4
	.word	5747
	.word	0
	.word	0
	.word	0
	.word	360
	.zero	4
	.word	5760
	.word	0
	.word	0
	.word	0
	.word	420
	.zero	4
	.word	5761
	.word	0
	.word	0
	.word	1
	.word	360
	.zero	4
	.word	5769
	.word	0
	.word	0
	.word	1
	.word	360
	.zero	4
	.word	5889
	.word	0
	.word	0
	.word	0
	.word	360
	.zero	4
	.word	5895
	.word	0
	.word	0
	.word	0
	.word	360
	.zero	4
	.word	5912
	.word	0
	.word	0
	.word	0
	.word	360
	.zero	4
	.word	73744
	.word	200720
	.word	0
	.word	0
	.word	552
	.zero	4
	.word	131088
	.word	196881
	.word	1
	.word	1
	.word	300
	.zero	4
	.word	135184
	.word	196881
	.word	1
	.word	1
	.word	600
	.zero	4
	.word	73744
	.word	196881
	.word	0
	.word	0
	.word	540
	.zero	4
	.word	135440
	.word	196881
	.word	1
	.word	1
	.word	600
	.zero	4
	.word	135696
	.word	135440
	.word	1
	.word	1
	.word	300
	.zero	4
	.word	143376
	.word	77856
	.word	0
	.word	0
	.word	400
	.zero	4
	.word	143888
	.word	77872
	.word	0
	.word	1
	.word	400
	.zero	4
	.word	143889
	.word	77872
	.word	0
	.word	1
	.word	400
	.zero	4
	.type	_veAwOpsS, @object
	.size	_veAwOpsS, 144
_veAwOpsS:
	.word	VeInitialize
	.word	VeRelease
	.word	VeLock
	.word	VeUnLock
	.word	VeReset
	.word	VeResetForce
	.word	VeWaitInterrupt
	.word	VeWaitInterruptVcu
	.word	VeWaitInterruptCsi
	.word	VeGetChipId
	.word	VeGetIcVeVersion
	.word	VeGetGroupRegAddr
	.word	VeGetDramType
	.word	VeGetPhyOffset
	.word	VeSetDramType
	.word	VeSetDdrMode
	.word	VeSetSpeed
	.word	VeSetEnableAfbcFlag
	.word	VeSetAdjustDramSpeedFlag
	.word	VeEnableVe
	.word	VeDisableVe
	.word	VeInitEncoderPerformance
	.word	VeUninitEncoderPerformance
	.word	VeGetIommuAddr
	.word	VeFreeIommuAddr
	.word	VeFlushCache
	.word	VeSetProcInfo
	.word	VeStopProcInfo
	.word	VeGetCsiOnlineInfo
	.word	VeGetCsiBkCurInfo
	.word	VeSetLbcParameter
	.word	VeAllocaPageBuf
	.word	VeRecPageBuf
	.word	VeFreePageBuf
	.word	VeSetOnlineChannel
	.word	VeSetMode
	.type	gjdecMutex, @object
	.size	gjdecMutex, 12
gjdecMutex:
	.word	0
	.word	gjdecMutex+4
	.word	gjdecMutex+4
	.type	gencMutex, @object
	.size	gencMutex, 12
gencMutex:
	.word	0
	.word	gencMutex+4
	.word	gencMutex+4
	.type	gdecMutex, @object
	.size	gdecMutex, 12
gdecMutex:
	.word	0
	.word	gdecMutex+4
	.word	gdecMutex+4
	.type	gVeRegisterMutex, @object
	.size	gVeRegisterMutex, 12
gVeRegisterMutex:
	.word	0
	.word	gVeRegisterMutex+4
	.word	gVeRegisterMutex+4
	.type	gVeMutex, @object
	.size	gVeMutex, 12
gVeMutex:
	.word	0
	.word	gVeMutex+4
	.word	gVeMutex+4
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 20
__FUNCTION__.13:
	.string	"VeSetEnableAfbcFlag"
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 25
__FUNCTION__.12:
	.string	"VeSetAdjustDramSpeedFlag"
	.zero	3
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 19
__FUNCTION__.18:
	.string	"VeWaitInterruptVcu"
	.zero	1
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 19
__FUNCTION__.17:
	.string	"VeWaitInterruptCsi"
	.zero	1
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 13
__FUNCTION__.15:
	.string	"VeSetDdrMode"
	.zero	3
	.type	__FUNCTION__.36, @object
	.size	__FUNCTION__.36, 15
__FUNCTION__.36:
	.string	"resetDecAndEnc"
	.zero	1
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 13
__FUNCTION__.22:
	.string	"VeResetForce"
	.zero	3
	.type	__FUNCTION__.31, @object
	.size	__FUNCTION__.31, 13
__FUNCTION__.31:
	.string	"readSyncIdle"
	.zero	3
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 18
__FUNCTION__.16:
	.string	"VeGetGroupRegAddr"
	.zero	2
	.type	mVeRegisterGroupMap, @object
	.size	mVeRegisterGroupMap, 448
mVeRegisterGroupMap:
	.word	0
	.string	"VE/Top Level"
	.zero	7
	.word	0
	.word	1
	.string	"DEC/Mpeg 1/2/4"
	.zero	5
	.word	256
	.word	2
	.string	"DEC/H264"
	.zero	11
	.word	512
	.word	3
	.string	"DEC/VC-1"
	.zero	11
	.word	768
	.word	4
	.string	"DEC/RV"
	.zero	13
	.word	1024
	.word	5
	.string	"DEC/H265"
	.zero	11
	.word	1280
	.word	6
	.string	"DEC/JPEG"
	.zero	11
	.word	3584
	.word	7
	.string	"DEC/AVS"
	.zero	12
	.word	512
	.word	8
	.string	"ENC/VCU"
	.zero	12
	.word	2304
	.word	9
	.string	"ENC/ENCPP"
	.zero	10
	.word	2560
	.word	10
	.string	"ENC/JPEG"
	.zero	11
	.word	2816
	.word	11
	.string	"ENC/H254"
	.zero	11
	.word	2816
	.word	12
	.string	"ENC/H265"
	.zero	11
	.word	2816
	.word	13
	.string	"ENC/H265_EXT"
	.zero	7
	.word	3072
	.word	14
	.string	"ENC/VE0"
	.zero	12
	.word	2816
	.word	15
	.string	"ENC/VE1"
	.zero	12
	.word	3072
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 13
__FUNCTION__.6:
	.string	"VeFlushCache"
	.zero	3
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 14
__FUNCTION__.5:
	.string	"VeSetProcInfo"
	.zero	2
	.type	__FUNCTION__.35, @object
	.size	__FUNCTION__.35, 10
__FUNCTION__.35:
	.string	"VeRelease"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 19
__FUNCTION__.2:
	.string	"VeGetCsiOnlineInfo"
	.zero	1
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 18
__FUNCTION__.1:
	.string	"VeSetLbcParameter"
	.zero	2
	.type	__FUNCTION__.25, @object
	.size	__FUNCTION__.25, 15
__FUNCTION__.25:
	.string	"disableDecoder"
	.zero	1
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 14
__FUNCTION__.24:
	.string	"enableDecoder"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 18
__FUNCTION__.3:
	.string	"VeGetCsiBkCurInfo"
	.zero	2
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 15
__FUNCTION__.4:
	.string	"VeStopProcInfo"
	.zero	1
	.type	__FUNCTION__.37, @object
	.size	__FUNCTION__.37, 16
__FUNCTION__.37:
	.string	"lockJpegDecoder"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 19
__FUNCTION__.0:
	.string	"VeSetOnlineChannel"
	.zero	1
	.type	__FUNCTION__.32, @object
	.size	__FUNCTION__.32, 14
__FUNCTION__.32:
	.string	"veInquireIdle"
	.zero	2
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 16
__FUNCTION__.21:
	.string	"VeWaitInterrupt"
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 24
__FUNCTION__.20:
	.string	"waitInterruptJpegDecode"
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 21
__FUNCTION__.19:
	.string	"waitInterruptDecoder"
	.zero	3
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 14
__FUNCTION__.10:
	.string	"enableVcuFunc"
	.zero	2
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 10
__FUNCTION__.11:
	.string	"VeSetMode"
	.zero	2
	.type	sReg_encpp_default, @object
	.size	sReg_encpp_default, 256
sReg_encpp_default:
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	16777472
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	8421376
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	16777472
	.word	6422618
	.word	8388624
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	67044351
	.word	33951761
	.word	8388676
	.word	0
	.word	1314832
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	25559430
	.word	538976288
	.word	16777472
	.word	268959808
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	16187476
	.word	0
	.word	0
	.word	512
	.word	0
	.word	0
	.word	0
	.type	sReg_encoder0_default, @object
	.size	sReg_encoder0_default, 256
sReg_encoder0_default:
	.word	0
	.word	0
	.word	30
	.word	0
	.word	0
	.word	0
	.word	0
	.word	393728
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	-1
	.word	0
	.word	-65536
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.type	sReg_encoder1_default, @object
	.size	sReg_encoder1_default, 256
sReg_encoder1_default:
	.word	2162736
	.word	1445380
	.word	0
	.word	0
	.word	64
	.word	420246696
	.word	724496
	.word	-1675943904
	.word	-2147475424
	.word	68437529
	.word	0
	.word	-2087777787
	.word	68334358
	.word	50467107
	.word	826829034
	.word	840220672
	.word	0
	.word	336530182
	.word	84148994
	.word	268435456
	.word	65552
	.word	4100
	.word	8388672
	.word	65793
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.type	__FUNCTION__.27, @object
	.size	__FUNCTION__.27, 18
__FUNCTION__.27:
	.string	"enableJpegDecoder"
	.zero	2
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 14
__FUNCTION__.9:
	.string	"enableEncoder"
	.zero	2
	.type	__FUNCTION__.28, @object
	.size	__FUNCTION__.28, 19
__FUNCTION__.28:
	.string	"disableJpegDecoder"
	.zero	1
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 15
__FUNCTION__.7:
	.string	"disableEncoder"
	.zero	1
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 12
__FUNCTION__.8:
	.string	"VeDisableVe"
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 11
__FUNCTION__.14:
	.string	"VeSetSpeed"
	.zero	1
	.type	__FUNCTION__.41, @object
	.size	__FUNCTION__.41, 20
__FUNCTION__.41:
	.string	"setTopRegistersJpeg"
	.type	__FUNCTION__.33, @object
	.size	__FUNCTION__.33, 13
__FUNCTION__.33:
	.string	"resetEncoder"
	.zero	3
	.type	__FUNCTION__.30, @object
	.size	__FUNCTION__.30, 16
__FUNCTION__.30:
	.string	"resetEncoderVcu"
	.type	__FUNCTION__.29, @object
	.size	__FUNCTION__.29, 17
__FUNCTION__.29:
	.string	"resetJpegDecoder"
	.zero	3
	.type	__FUNCTION__.26, @object
	.size	__FUNCTION__.26, 13
__FUNCTION__.26:
	.string	"resetDecoder"
	.zero	3
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 16
__FUNCTION__.23:
	.string	"setTopRegisters"
	.type	__FUNCTION__.40, @object
	.size	__FUNCTION__.40, 13
__FUNCTION__.40:
	.string	"getIcVersion"
	.zero	3
	.type	__FUNCTION__.39, @object
	.size	__FUNCTION__.39, 13
__FUNCTION__.39:
	.string	"VeInitialize"
	.zero	3
	.type	__FUNCTION__.38, @object
	.size	__FUNCTION__.38, 12
__FUNCTION__.38:
	.string	"initVELocks"
	.section	.srodata,"a"
	.align	2
	.type	__FUNCTION__.34, @object
	.size	__FUNCTION__.34, 8
__FUNCTION__.34:
	.string	"VeReset"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
