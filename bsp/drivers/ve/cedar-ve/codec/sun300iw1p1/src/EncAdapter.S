	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.globl	__EncAdapterMemOpen
	.type	__EncAdapterMemOpen, @function
__EncAdapterMemOpen:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,0(a0)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemOpen, .-__EncAdapterMemOpen
	.align	1
	.globl	EncAdapterInitializeMem
	.type	EncAdapterInitializeMem, @function
EncAdapterInitializeMem:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	__EncAdapterMemOpen
	lw	ra,12(sp)
	lw	s0,8(sp)
	srai	a0,a0,31
	addi	sp,sp,16
	jr	ra
	.size	EncAdapterInitializeMem, .-EncAdapterInitializeMem
	.align	1
	.globl	__EncAdapterMemGetFdByVir
	.type	__EncAdapterMemGetFdByVir, @function
__EncAdapterMemGetFdByVir:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,96(a0)
	mv	a0,a1
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemGetFdByVir, .-__EncAdapterMemGetFdByVir
	.align	1
	.globl	__EncAdapterMemClose
	.type	__EncAdapterMemClose, @function
__EncAdapterMemClose:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,8(a0)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemClose, .-__EncAdapterMemClose
	.align	1
	.globl	EncAdpaterRelease
	.type	EncAdpaterRelease, @function
EncAdpaterRelease:
	beq	a0,zero,.L15
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	__EncAdapterMemClose
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L15:
	ret
	.size	EncAdpaterRelease, .-EncAdpaterRelease
	.align	1
	.globl	__EncAdapterMemPalloc
	.type	__EncAdapterMemPalloc, @function
__EncAdapterMemPalloc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a4,a1
	lw	a5,16(a0)
	mv	a1,a2
	mv	a0,a4
	mv	a2,a3
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemPalloc, .-__EncAdapterMemPalloc
	.align	1
	.globl	__EncAdapterMemNoCachePalloc
	.type	__EncAdapterMemNoCachePalloc, @function
__EncAdapterMemNoCachePalloc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a4,a1
	lw	a5,20(a0)
	mv	a1,a2
	mv	a0,a4
	mv	a2,a3
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemNoCachePalloc, .-__EncAdapterMemNoCachePalloc
	.align	1
	.globl	__EncAdapterMemPfree
	.type	__EncAdapterMemPfree, @function
__EncAdapterMemPfree:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a4,a1
	lw	a5,24(a0)
	mv	a1,a2
	mv	a0,a4
	mv	a2,a3
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemPfree, .-__EncAdapterMemPfree
	.align	1
	.globl	__EncAdapterMemFlushCache
	.type	__EncAdapterMemFlushCache, @function
__EncAdapterMemFlushCache:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a4,a1
	lw	a5,28(a0)
	mv	a1,a2
	mv	a0,a4
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemFlushCache, .-__EncAdapterMemFlushCache
	.align	1
	.globl	__EncAdapterMemGetPhysicAddress
	.type	__EncAdapterMemGetPhysicAddress, @function
__EncAdapterMemGetPhysicAddress:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,32(a0)
	mv	a0,a1
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemGetPhysicAddress, .-__EncAdapterMemGetPhysicAddress
	.align	1
	.globl	__EncAdapterMemGetPhysicAddressCpu
	.type	__EncAdapterMemGetPhysicAddressCpu, @function
__EncAdapterMemGetPhysicAddressCpu:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,40(a0)
	mv	a0,a1
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemGetPhysicAddressCpu, .-__EncAdapterMemGetPhysicAddressCpu
	.align	1
	.globl	__EncAdapterMemGetVirtualAddress
	.type	__EncAdapterMemGetVirtualAddress, @function
__EncAdapterMemGetVirtualAddress:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,36(a0)
	mv	a0,a1
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemGetVirtualAddress, .-__EncAdapterMemGetVirtualAddress
	.align	1
	.globl	__EncAdapterMemGetVeAddrOffset
	.type	__EncAdapterMemGetVeAddrOffset, @function
__EncAdapterMemGetVeAddrOffset:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,76(a0)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemGetVeAddrOffset, .-__EncAdapterMemGetVeAddrOffset
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not get the ve version ,both 0xf0 and 0xe4 is 0x00000000\n\033[0m\n"
	.text
	.align	1
	.globl	EncAdapterGetICVersion
	.type	EncAdapterGetICVersion, @function
EncAdapterGetICVersion:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	lw	a5,240(a0)
	sw	a5,-20(s0)
	lw	a5,-20(s0)
	bne	a5,zero,.L35
	lw	a5,228(a0)
	sw	a5,-20(s0)
	lw	s1,-20(s0)
	bne	s1,zero,.L36
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L34
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,24(a5)
	li	a4,114
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L34:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L36:
	lw	s1,-20(s0)
	j	.L34
	.align	1
.L35:
	lw	s1,-20(s0)
	srli	s1,s1,16
	j	.L34
	.size	EncAdapterGetICVersion, .-EncAdapterGetICVersion
	.section	.rodata.str1.4
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: --------- register of top level ve base:%p -----------\n"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: %s-top-reg%02x:%08x %08x %08x %08x\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: \n\n"
	.text
	.align	1
	.globl	EncAdapterPrintTopVEReg
	.type	EncAdapterPrintTopVEReg, @function
EncAdapterPrintTopVEReg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	lui	s1,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,3
	mv	s5,a0
	mv	s6,a1
	bgtu	a4,a5,.L40
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a0
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	lw	a1,12(a1)
	li	a4,129
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	.align	1
.L40:
	lui	s3,%hi(.LANCHOR0+24)
	lui	s4,%hi(CDC_LOG_LEVEL_NAME)
	li	s2,0
	li	s7,3
	addi	s3,s3,%lo(.LANCHOR0+24)
	addi	s4,s4,%lo(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LC0)
	lui	s9,%hi(.LC3)
	.align	1
.L42:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	add	a5,s5,s2
	bgtu	a4,s7,.L41
	lw	a7,0(a5)
	lw	a4,4(a5)
	lw	a3,8(a5)
	lw	a5,12(a5)
	lw	a1,12(s4)
	sw	a5,8(sp)
	sw	a3,4(sp)
	sw	a4,0(sp)
	mv	a6,s2
	mv	a5,s6
	li	a4,132
	mv	a3,s3
	addi	a2,s8,%lo(.LC0)
	addi	a0,s9,%lo(.LC3)
	call	printk
	.align	1
.L41:
	addi	s2,s2,16
	li	a5,256
	bne	s2,a5,.L42
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,3
	bgtu	a4,a5,.L39
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a1,12(a5)
	li	a4,135
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L39:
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
	addi	sp,sp,64
	jr	ra
	.size	EncAdapterPrintTopVEReg, .-EncAdapterPrintTopVEReg
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: --------- register of ve0 encoder base:%p -----------\n"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: %s-enc-reg%02x:%08x %08x %08x %08x\n"
	.text
	.align	1
	.globl	EncAdapterPrintEncReg
	.type	EncAdapterPrintEncReg, @function
EncAdapterPrintEncReg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s6,32(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	li	s1,4096
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	addi	s1,s1,-1280
	li	a5,5
	mv	s6,a1
	add	s1,a0,s1
	bgtu	a4,a5,.L47
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+48)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	lw	a1,20(a1)
	mv	a5,s1
	li	a4,143
	addi	a3,a3,%lo(.LANCHOR0+48)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L47:
	lui	s4,%hi(.LANCHOR0+48)
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	li	s3,0
	li	s7,5
	addi	s4,s4,%lo(.LANCHOR0+48)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LC0)
	lui	s9,%hi(.LC6)
	.align	1
.L49:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	add	a5,s1,s3
	bgtu	a4,s7,.L48
	lw	a7,0(a5)
	lw	a4,4(a5)
	lw	a3,8(a5)
	lw	a5,12(a5)
	lw	a1,20(s5)
	sw	a5,8(sp)
	sw	a3,4(sp)
	sw	a4,0(sp)
	mv	a6,s3
	mv	a5,s6
	li	a4,146
	mv	a3,s4
	addi	a2,s8,%lo(.LC0)
	addi	a0,s9,%lo(.LC6)
	call	printk
	.align	1
.L48:
	addi	s3,s3,16
	li	a5,256
	bne	s3,a5,.L49
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a4,a5,.L46
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+48)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a1,20(a5)
	li	a4,149
	addi	a3,a3,%lo(.LANCHOR0+48)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L46:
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
	addi	sp,sp,64
	jr	ra
	.size	EncAdapterPrintEncReg, .-EncAdapterPrintEncReg
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: --------- register of ve1 encoder base:%p -----------\n"
	.text
	.align	1
	.globl	EncAdapterPrintEnc1Reg
	.type	EncAdapterPrintEnc1Reg, @function
EncAdapterPrintEnc1Reg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s6,32(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	li	s1,4096
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	addi	s1,s1,-1024
	li	a5,5
	mv	s6,a1
	add	s1,a0,s1
	bgtu	a4,a5,.L54
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+72)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	lw	a1,20(a1)
	mv	a5,s1
	li	a4,157
	addi	a3,a3,%lo(.LANCHOR0+72)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L54:
	lui	s4,%hi(.LANCHOR0+72)
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	li	s3,0
	li	s7,5
	addi	s4,s4,%lo(.LANCHOR0+72)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LC0)
	lui	s9,%hi(.LC6)
	.align	1
.L56:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	add	a5,s1,s3
	bgtu	a4,s7,.L55
	lw	a7,0(a5)
	lw	a4,4(a5)
	lw	a3,8(a5)
	lw	a5,12(a5)
	lw	a1,20(s5)
	sw	a5,8(sp)
	sw	a3,4(sp)
	sw	a4,0(sp)
	mv	a6,s3
	mv	a5,s6
	li	a4,160
	mv	a3,s4
	addi	a2,s8,%lo(.LC0)
	addi	a0,s9,%lo(.LC6)
	call	printk
	.align	1
.L55:
	addi	s3,s3,16
	li	a5,256
	bne	s3,a5,.L56
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a4,a5,.L53
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+72)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a1,20(a5)
	li	a4,163
	addi	a3,a3,%lo(.LANCHOR0+72)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L53:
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
	addi	sp,sp,64
	jr	ra
	.size	EncAdapterPrintEnc1Reg, .-EncAdapterPrintEnc1Reg
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: --------- register of ve isp base:%p -----------\n"
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: %s-isp-reg%02x:%08x %08x %08x %08x\n"
	.text
	.align	1
	.globl	EncAdapterPrintIspReg
	.type	EncAdapterPrintIspReg, @function
EncAdapterPrintIspReg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s6,32(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	li	s1,4096
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	addi	s1,s1,-1536
	li	a5,5
	mv	s6,a1
	add	s1,a0,s1
	bgtu	a4,a5,.L61
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+96)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC8)
	lw	a1,20(a1)
	mv	a5,s1
	li	a4,173
	addi	a3,a3,%lo(.LANCHOR0+96)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC8)
	call	printk
	.align	1
.L61:
	lui	s4,%hi(.LANCHOR0+96)
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	li	s3,0
	li	s7,5
	addi	s4,s4,%lo(.LANCHOR0+96)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LC0)
	lui	s9,%hi(.LC9)
	.align	1
.L63:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	add	a5,s1,s3
	bgtu	a4,s7,.L62
	lw	a7,0(a5)
	lw	a4,4(a5)
	lw	a3,8(a5)
	lw	a5,12(a5)
	lw	a1,20(s5)
	sw	a5,8(sp)
	sw	a3,4(sp)
	sw	a4,0(sp)
	mv	a6,s3
	mv	a5,s6
	li	a4,176
	mv	a3,s4
	addi	a2,s8,%lo(.LC0)
	addi	a0,s9,%lo(.LC9)
	call	printk
	.align	1
.L62:
	addi	s3,s3,16
	li	a5,256
	bne	s3,a5,.L63
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a4,a5,.L60
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+96)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	lw	a1,20(a5)
	li	a4,179
	addi	a3,a3,%lo(.LANCHOR0+96)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L60:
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
	addi	sp,sp,64
	jr	ra
	.size	EncAdapterPrintIspReg, .-EncAdapterPrintIspReg
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: --------- register of ve vcu base:%p -----------\n\n"
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: reg%02x:%08x %08x %08x %08x\n"
	.text
	.align	1
	.globl	EncAdapterPrintVcuReg
	.type	EncAdapterPrintVcuReg, @function
EncAdapterPrintVcuReg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a4,3
	mv	s5,a0
	mv	s4,a5
	bgtu	a3,a4,.L68
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a0
	lui	a3,%hi(.LANCHOR0+120)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC10)
	lw	a1,12(a1)
	li	a4,189
	addi	a3,a3,%lo(.LANCHOR0+120)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC10)
	call	printk
	.align	1
.L68:
	lui	s2,%hi(.LANCHOR0+120)
	lui	s3,%hi(CDC_LOG_LEVEL_NAME)
	li	s1,0
	li	s6,3
	addi	s2,s2,%lo(.LANCHOR0+120)
	addi	s3,s3,%lo(CDC_LOG_LEVEL_NAME)
	lui	s7,%hi(.LC0)
	lui	s8,%hi(.LC11)
	.align	1
.L70:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	add	a5,s5,s1
	bgtu	a4,s6,.L69
	lw	a6,0(a5)
	lw	a7,4(a5)
	lw	a4,8(a5)
	lw	a5,12(a5)
	lw	a1,12(s3)
	sw	a5,4(sp)
	sw	a4,0(sp)
	mv	a5,s1
	li	a4,192
	mv	a3,s2
	addi	a2,s7,%lo(.LC0)
	addi	a0,s8,%lo(.LC11)
	call	printk
	.align	1
.L69:
	addi	s1,s1,16
	li	a5,256
	bne	s1,a5,.L70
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
	.size	EncAdapterPrintVcuReg, .-EncAdapterPrintVcuReg
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: --------- register of ve vir base:%p, size:0x%x -----------\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: %08x:%08x\n"
	.text
	.align	1
	.globl	EncAdapterPrintVirReg
	.type	EncAdapterPrintVirReg, @function
EncAdapterPrintVirReg:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s5,20(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a4,3
	mv	s1,a0
	srli	s2,a1,3
	mv	s5,a5
	bgtu	a3,a4,.L74
	lui	a0,%hi(CDC_LOG_LEVEL_NAME)
	addi	a0,a0,%lo(CDC_LOG_LEVEL_NAME)
	mv	a6,a1
	lui	a3,%hi(.LANCHOR0+144)
	lw	a1,12(a0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC12)
	mv	a5,s1
	li	a4,206
	addi	a3,a3,%lo(.LANCHOR0+144)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC12)
	call	printk
	.align	1
.L74:
	lui	s3,%hi(.LANCHOR0+144)
	lui	s4,%hi(CDC_LOG_LEVEL_NAME)
	lea.d	s2,s1,s2
	li	s6,3
	addi	s3,s3,%lo(.LANCHOR0+144)
	addi	s4,s4,%lo(CDC_LOG_LEVEL_NAME)
	lui	s7,%hi(.LC0)
	lui	s8,%hi(.LC13)
	.align	1
.L75:
	bne	s1,s2,.L77
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L77:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	bgtu	a5,s6,.L76
	lw	a5,0(s1)
	lw	a1,12(s4)
	lw	a6,4(s1)
	li	a4,209
	mv	a3,s3
	addi	a2,s7,%lo(.LC0)
	addi	a0,s8,%lo(.LC13)
	call	printk
	.align	1
.L76:
	addi	s1,s1,8
	j	.L75
	.size	EncAdapterPrintVirReg, .-EncAdapterPrintVirReg
	.section	.rodata.str1.4
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: --------- register(%s) base:%p, size:0x%x start -----------\n"
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: --------- register(%s) base:%p, size:0x%x  end -----------\n"
	.text
	.align	1
	.globl	EncAdapterPrintRegAddrVal
	.type	EncAdapterPrintRegAddrVal, @function
EncAdapterPrintRegAddrVal:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s7,12(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	sw	s10,0(sp)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,3
	mv	s1,a0
	mv	s3,a1
	mv	s7,a2
	srli	s4,a1,3
	bgtu	a4,a5,.L80
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a6,a0
	mv	a5,a2
	lui	a3,%hi(.LANCHOR0+168)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC14)
	lw	a1,12(a1)
	mv	a7,s3
	li	a4,223
	addi	a3,a3,%lo(.LANCHOR0+168)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC14)
	call	printk
	.align	1
.L80:
	lui	s5,%hi(.LANCHOR0+168)
	lui	s6,%hi(CDC_LOG_LEVEL_NAME)
	lea.d	s4,s1,s4
	li	s8,3
	addi	s5,s5,%lo(.LANCHOR0+168)
	addi	s6,s6,%lo(CDC_LOG_LEVEL_NAME)
	lui	s9,%hi(.LC0)
	lui	s10,%hi(.LC13)
	.align	1
.L81:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bne	s1,s4,.L83
	li	a4,3
	bgtu	a5,a4,.L79
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+168)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	lw	a1,12(a1)
	mv	a7,s3
	mv	a6,s1
	mv	a5,s7
	li	a4,229
	addi	a3,a3,%lo(.LANCHOR0+168)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC15)
	call	printk
	.align	1
.L79:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	lw	s9,4(sp)
	lw	s10,0(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L83:
	bgtu	a5,s8,.L82
	lw	a5,0(s1)
	lw	a1,12(s6)
	lw	a6,4(s1)
	li	a4,226
	mv	a3,s5
	addi	a2,s9,%lo(.LC0)
	addi	a0,s10,%lo(.LC13)
	call	printk
	.align	1
.L82:
	addi	s1,s1,8
	j	.L81
	.size	EncAdapterPrintRegAddrVal, .-EncAdapterPrintRegAddrVal
	.section	.rodata.str1.4
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: --------- register(%s) base:%p, size:0x%x -----------\n"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: %02x:%08x %08x %08x %08x\n"
	.text
	.align	1
	.globl	EncAdapterPrintRegVal
	.type	EncAdapterPrintRegVal, @function
EncAdapterPrintRegVal:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	mv	s2,a3
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a4,3
	mv	s5,a0
	mv	s1,a1
	srli	s4,a1,4
	bgtu	a3,a4,.L87
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a2
	mv	a6,a0
	lui	a3,%hi(.LANCHOR0+196)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC16)
	lw	a1,12(a1)
	mv	a7,s1
	li	a4,241
	addi	a3,a3,%lo(.LANCHOR0+196)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC16)
	call	printk
	.align	1
.L87:
	slli	s4,s4,4
	bne	s2,zero,.L88
	lui	s1,%hi(.LANCHOR0+196)
	lui	s6,%hi(CDC_LOG_LEVEL_NAME)
	li	s7,3
	addi	s1,s1,%lo(.LANCHOR0+196)
	addi	s6,s6,%lo(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LC0)
	lui	s9,%hi(.LC17)
	.align	1
.L89:
	add	a5,s5,s2
	beq	s2,s4,.L86
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a4,s7,.L93
	lw	a6,0(a5)
	lw	a7,4(a5)
	lw	a4,8(a5)
	lw	a5,12(a5)
	lw	a1,12(s6)
	sw	a5,4(sp)
	sw	a4,0(sp)
	mv	a5,s2
	li	a4,259
	mv	a3,s1
	addi	a2,s8,%lo(.LC0)
	addi	a0,s9,%lo(.LC17)
	call	printk
	.align	1
.L93:
	addi	s2,s2,16
	j	.L89
	.align	1
.L88:
	addi	s1,s1,-16
	add	s1,s5,s1
	lui	s6,%hi(CDC_LOG_LEVEL_NAME)
	lui	s5,%hi(.LANCHOR0+196)
	li	s2,0
	li	s7,3
	addi	s5,s5,%lo(.LANCHOR0+196)
	addi	s6,s6,%lo(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LC0)
	lui	s9,%hi(.LC17)
	.align	1
.L90:
	add	a5,s1,s2
	bne	s2,s4,.L92
	.align	1
.L86:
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
	addi	sp,sp,64
	jr	ra
	.align	1
.L92:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a4,s7,.L91
	lw	a6,12(a5)
	lw	a7,8(a5)
	lw	a4,4(a5)
	lw	a5,0(a5)
	lw	a1,12(s6)
	sw	a5,4(sp)
	sw	a4,0(sp)
	mv	a5,s2
	li	a4,249
	mv	a3,s5
	addi	a2,s8,%lo(.LC0)
	addi	a0,s9,%lo(.LC17)
	call	printk
	.align	1
.L91:
	addi	s2,s2,16
	j	.L90
	.size	EncAdapterPrintRegVal, .-EncAdapterPrintRegVal
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 23
__FUNCTION__.8:
	.string	"EncAdapterGetICVersion"
	.zero	1
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 24
__FUNCTION__.7:
	.string	"EncAdapterPrintTopVEReg"
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 22
__FUNCTION__.6:
	.string	"EncAdapterPrintEncReg"
	.zero	2
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 23
__FUNCTION__.5:
	.string	"EncAdapterPrintEnc1Reg"
	.zero	1
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 22
__FUNCTION__.4:
	.string	"EncAdapterPrintIspReg"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 22
__FUNCTION__.3:
	.string	"EncAdapterPrintVcuReg"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 22
__FUNCTION__.2:
	.string	"EncAdapterPrintVirReg"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 26
__FUNCTION__.1:
	.string	"EncAdapterPrintRegAddrVal"
	.zero	2
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 22
__FUNCTION__.0:
	.string	"EncAdapterPrintRegVal"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
