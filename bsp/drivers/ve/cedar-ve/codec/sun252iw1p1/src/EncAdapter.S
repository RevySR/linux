	.option nopic
	.text
	.align	1
	.globl	EncAdapterInitializeMem
	.type	EncAdapterInitializeMem, @function
EncAdapterInitializeMem:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,0(a0)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	srai	a0,a0,31
	addi	sp,sp,16
	jr	ra
	.size	EncAdapterInitializeMem, .-EncAdapterInitializeMem
	.align	1
	.globl	EncAdpaterRelease
	.type	EncAdpaterRelease, @function
EncAdpaterRelease:
	beq	a0,zero,.L10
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
.L10:
	ret
	.size	EncAdpaterRelease, .-EncAdpaterRelease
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
	.globl	__EncAdapterMemPalloc
	.type	__EncAdapterMemPalloc, @function
__EncAdapterMemPalloc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,16(a0)
	mv	a0,a1
	mv	a1,a2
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
	lw	a5,20(a0)
	mv	a0,a1
	mv	a1,a2
	mv	a2,a3
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemNoCachePalloc, .-__EncAdapterMemNoCachePalloc
	.align	1
	.globl	__EncAdapterMemImport
	.type	__EncAdapterMemImport, @function
__EncAdapterMemImport:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,24(a0)
	mv	a0,a1
	mv	a1,a2
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemImport, .-__EncAdapterMemImport
	.align	1
	.globl	__EncAdapterMemPfree
	.type	__EncAdapterMemPfree, @function
__EncAdapterMemPfree:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,28(a0)
	mv	a0,a1
	mv	a1,a2
	mv	a2,a3
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemPfree, .-__EncAdapterMemPfree
	.align	1
	.globl	__EncAdapterMemPfreeImport
	.type	__EncAdapterMemPfreeImport, @function
__EncAdapterMemPfreeImport:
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
	.size	__EncAdapterMemPfreeImport, .-__EncAdapterMemPfreeImport
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC2:
	.string	"enc flush cache: %p, size = %d"
	.align	2
.LC3:
	.string	"\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: \033[40;31minvalid param, pMem = %p, nSize = %d\033[0m\n"
	.text
	.align	1
	.globl	__EncAdapterMemFlushCache
	.type	__EncAdapterMemFlushCache, @function
__EncAdapterMemFlushCache:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a7,0(s3)
	li	a4,2
	mv	s2,a0
	mv	a5,a1
	mv	a6,a2
	mv	s1,a3
	bleu	a7,a4,.L36
.L28:
	beq	a5,zero,.L29
	beq	a6,zero,.L29
	lw	a4,36(s2)
	mv	a2,s1
	mv	a1,a6
	mv	a0,a5
	jalr	a4
.L27:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L29:
	lw	a3,0(s3)
	li	a4,6
	bgtu	a3,a4,.L27
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0
	li	a4,96
	lla	a2,.LC0
	lla	a0,.LC4
	call	_printk
	j	.L27
.L36:
	sw	a2,-40(s0)
	sw	a1,-36(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	lla	a3,.LANCHOR0
	li	a4,93
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a6,-40(s0)
	lw	a5,-36(s0)
	lla	a0,.LC2
	mv	a2,a6
	mv	a1,a5
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a6,-40(s0)
	lw	a5,-36(s0)
	j	.L28
	.size	__EncAdapterMemFlushCache, .-__EncAdapterMemFlushCache
	.align	1
	.globl	__EncAdapterMemGetPhysicAddress
	.type	__EncAdapterMemGetPhysicAddress, @function
__EncAdapterMemGetPhysicAddress:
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
	.size	__EncAdapterMemGetPhysicAddress, .-__EncAdapterMemGetPhysicAddress
	.align	1
	.globl	__EncAdapterMemGetPhysicAddressCpu
	.type	__EncAdapterMemGetPhysicAddressCpu, @function
__EncAdapterMemGetPhysicAddressCpu:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,48(a0)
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
	lw	a5,44(a0)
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
	lw	a5,80(a0)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	__EncAdapterMemGetVeAddrOffset, .-__EncAdapterMemGetVeAddrOffset
	.section	.rodata.str1.4
	.align	2
.LC5:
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
	sw	zero,-20(s0)
	sw	a5,-20(s0)
	lw	a5,-20(s0)
	bne	a5,zero,.L46
	lw	a5,228(a0)
	sw	a5,-20(s0)
	lw	s1,-20(s0)
	beq	s1,zero,.L51
	lw	a5,-20(s0)
	slli	a5,a5,12
	srli	a5,a5,12
	sw	a5,-20(s0)
	lw	s1,-20(s0)
.L45:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L51:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L45
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,132
	lla	a3,.LANCHOR0+28
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	j	.L45
.L46:
	lw	s1,-20(s0)
	lw	ra,28(sp)
	lw	s0,24(sp)
	srli	s1,s1,16
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	EncAdapterGetICVersion, .-EncAdapterGetICVersion
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: --------- register of %s, base_addr:%p -----------\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: reg%02x:%08x %08x %08x %08x\n"
	.text
	.align	1
	.globl	EncAdapterPrintReg
	.type	EncAdapterPrintReg, @function
EncAdapterPrintReg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	addi	s0,sp,64
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a3,3
	mv	s4,a0
	bleu	a4,a3,.L58
.L53:
	li	a5,0
	li	s2,3
	li	s1,256
.L56:
	bleu	a4,s2,.L59
.L54:
	addi	a5,a5,16
	beq	a5,s1,.L52
	lw	a4,0(s3)
	j	.L56
.L52:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	addi	sp,sp,64
	jr	ra
.L58:
	lla	a4,CDC_LOG_LEVEL_NAME
	mv	a5,a1
	lw	a1,12(a4)
	mv	a6,a0
	li	a4,153
	lla	a3,.LANCHOR0+52
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	lw	a4,0(s3)
	j	.L53
.L59:
	add	a4,s4,a5
	lw	a6,0(a4)
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a7,4(a4)
	lw	a3,8(a4)
	lw	a4,12(a4)
	lw	a1,12(a2)
	lla	a0,.LC7
	sw	a4,4(sp)
	sw	a3,0(sp)
	li	a4,156
	lla	a3,.LANCHOR0+52
	lla	a2,.LC0
	sw	a5,-36(s0)
	call	_printk
	lw	a5,-36(s0)
	j	.L54
	.size	EncAdapterPrintReg, .-EncAdapterPrintReg
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: --------- register of top level ve base:%p -----------\n"
	.text
	.align	1
	.globl	EncAdapterPrintTopVEReg
	.type	EncAdapterPrintTopVEReg, @function
EncAdapterPrintTopVEReg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	addi	s0,sp,64
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a5,3
	mv	s4,a0
	bleu	a4,a5,.L66
.L61:
	li	a5,0
	li	s2,3
	li	s1,256
.L64:
	bleu	a4,s2,.L67
.L62:
	addi	a5,a5,16
	beq	a5,s1,.L60
	lw	a4,0(s3)
	j	.L64
.L60:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	addi	sp,sp,64
	jr	ra
.L66:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,165
	mv	a5,a0
	lla	a3,.LANCHOR0+72
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	lw	a4,0(s3)
	j	.L61
.L67:
	add	a4,s4,a5
	lw	a6,0(a4)
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a7,4(a4)
	lw	a3,8(a4)
	lw	a4,12(a4)
	lw	a1,12(a2)
	lla	a0,.LC7
	sw	a4,4(sp)
	sw	a3,0(sp)
	li	a4,168
	lla	a3,.LANCHOR0+72
	lla	a2,.LC0
	sw	a5,-36(s0)
	call	_printk
	lw	a5,-36(s0)
	j	.L62
	.size	EncAdapterPrintTopVEReg, .-EncAdapterPrintTopVEReg
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: --------- register of ve encoder base:%p -----------\n"
	.text
	.align	1
	.globl	EncAdapterPrintEncReg
	.type	EncAdapterPrintEncReg, @function
EncAdapterPrintEncReg:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	addi	s0,sp,48
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s4)
	li	s1,4096
	addi	s1,s1,-1280
	li	a4,3
	mv	s5,a0
	add	s1,a0,s1
	bleu	a5,a4,.L74
.L69:
	li	s2,4096
	addi	s2,s2,-1024
	add	s2,s5,s2
	li	s3,3
.L72:
	bleu	a5,s3,.L75
.L70:
	addi	s1,s1,16
	beq	s2,s1,.L68
	lw	a5,0(s4)
	j	.L72
.L68:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	addi	sp,sp,48
	jr	ra
.L74:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,178
	mv	a5,s1
	lla	a3,.LANCHOR0+96
	lla	a2,.LC0
	lla	a0,.LC9
	call	_printk
	lw	a5,0(s4)
	j	.L69
.L75:
	lw	a6,0(s1)
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a7,4(s1)
	li	a5,-4096
	lw	a3,8(s1)
	lw	a4,12(s1)
	lw	a1,12(a2)
	addi	a5,a5,1280
	sub	a5,a5,s5
	add	a5,s1,a5
	sw	a3,0(sp)
	sw	a4,4(sp)
	lla	a3,.LANCHOR0+96
	li	a4,181
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	j	.L70
	.size	EncAdapterPrintEncReg, .-EncAdapterPrintEncReg
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: --------- register of ve isp base:%p -----------\n"
	.text
	.align	1
	.globl	EncAdapterPrintIspReg
	.type	EncAdapterPrintIspReg, @function
EncAdapterPrintIspReg:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	addi	s0,sp,48
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s4)
	li	s1,4096
	addi	s1,s1,-1536
	li	a4,3
	mv	s5,a0
	add	s1,a0,s1
	bleu	a5,a4,.L82
.L77:
	li	s2,4096
	addi	s2,s2,-1280
	add	s2,s5,s2
	li	s3,3
.L80:
	bleu	a5,s3,.L83
.L78:
	addi	s1,s1,16
	beq	s2,s1,.L76
	lw	a5,0(s4)
	j	.L80
.L76:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	addi	sp,sp,48
	jr	ra
.L82:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,193
	mv	a5,s1
	lla	a3,.LANCHOR0+120
	lla	a2,.LC0
	lla	a0,.LC10
	call	_printk
	lw	a5,0(s4)
	j	.L77
.L83:
	lw	a6,0(s1)
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a7,4(s1)
	li	a5,-4096
	lw	a3,8(s1)
	lw	a4,12(s1)
	lw	a1,12(a2)
	addi	a5,a5,1536
	sub	a5,a5,s5
	add	a5,s1,a5
	sw	a3,0(sp)
	sw	a4,4(sp)
	lla	a3,.LANCHOR0+120
	li	a4,196
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	j	.L78
	.size	EncAdapterPrintIspReg, .-EncAdapterPrintIspReg
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: reg%02x: %08x %08x %08x %08x\n"
	.text
	.align	1
	.globl	print_dst_reg
	.type	print_dst_reg, @function
print_dst_reg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s4,40(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	addi	s0,sp,64
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a3,3
	mv	s1,a0
	bleu	a4,a3,.L90
.L85:
	addi	s1,s1,4
	li	a5,0
	li	s3,3
	li	s2,256
.L88:
	bleu	a4,s3,.L91
.L86:
	addi	a5,a5,16
	addi	s1,s1,32
	beq	a5,s2,.L84
	lw	a4,0(s4)
	j	.L88
.L84:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	addi	sp,sp,64
	jr	ra
.L90:
	lla	a4,CDC_LOG_LEVEL_NAME
	mv	a5,a1
	lw	a1,12(a4)
	mv	a6,a0
	li	a4,212
	lla	a3,.LANCHOR0+144
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	lw	a4,0(s4)
	j	.L85
.L91:
	lw	a3,24(s1)
	lw	a4,16(s1)
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a1,12(a2)
	lw	a7,8(s1)
	lw	a6,0(s1)
	lla	a2,.LC0
	sw	a3,4(sp)
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+144
	li	a4,214
	lla	a0,.LC11
	sw	a5,-36(s0)
	call	_printk
	lw	a5,-36(s0)
	j	.L86
	.size	print_dst_reg, .-print_dst_reg
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: --------- register of ve vcu base:%p -----------\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: sram reg 0x00:%08x %08x %08x %08x\n"
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: sram reg 0x10:%08x %08x %08x %08x\n"
	.text
	.align	1
	.globl	EncAdapterPrintVcuReg
	.type	EncAdapterPrintVcuReg, @function
EncAdapterPrintVcuReg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s5,36(sp)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	sw	zero,-40(s0)
	sw	zero,-36(s0)
	li	a5,3
	mv	s3,a0
	bleu	a4,a5,.L101
.L93:
	li	s5,0
	li	s2,3
	li	s1,256
.L95:
	bleu	a4,s2,.L102
.L94:
	addi	s5,s5,16
	bne	s5,s1,.L95
	li	s1,3
	bleu	a4,s1,.L103
.L92:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	addi	sp,sp,64
	jr	ra
.L101:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,228
	mv	a5,a0
	lla	a3,.LANCHOR0+160
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	a4,0(s4)
	j	.L93
.L103:
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,12(s5)
	li	a4,4
	sw	zero,224(s3)
	lw	a5,228(s3)
	li	a3,8
	sw	a4,224(s3)
	lw	a6,228(s3)
	li	a4,12
	sw	a3,224(s3)
	lw	a7,228(s3)
	sw	a4,224(s3)
	lw	a4,228(s3)
	lla	a3,.LANCHOR0+160
	lla	a2,.LC0
	sw	a4,0(sp)
	lla	a0,.LC13
	li	a4,235
	call	_printk
	lw	a5,0(s4)
	addi	s2,s3,224
	addi	s3,s3,228
	bgtu	a5,s1,.L92
	li	a5,16
	lw	a1,12(s5)
	li	a4,20
	sw	a5,0(s2)
	lw	a5,0(s3)
	li	a3,24
	sw	a4,0(s2)
	lw	a6,0(s3)
	li	a4,28
	sw	a3,0(s2)
	lw	a7,0(s3)
	sw	a4,0(s2)
	lw	a4,0(s3)
	lla	a3,.LANCHOR0+160
	lla	a2,.LC0
	sw	a4,0(sp)
	lla	a0,.LC14
	li	a4,240
	call	_printk
	j	.L92
.L102:
	add	a4,s5,s3
	lw	a6,0(a4)
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a7,4(a4)
	lw	a3,8(a4)
	lw	a4,12(a4)
	lw	a1,12(a2)
	mv	a5,s5
	sw	a4,4(sp)
	sw	a3,0(sp)
	li	a4,231
	lla	a3,.LANCHOR0+160
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	a4,0(s4)
	j	.L94
	.size	EncAdapterPrintVcuReg, .-EncAdapterPrintVcuReg
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: --------- register(%s) base:%p, size:0x%x start -----------\n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: %u-%08x:%08x\n"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: --------- register(%s) base:%p, size:0x%x  end -----------\n"
	.text
	.align	1
	.globl	EncAdapterPrintRegAddrVal
	.type	EncAdapterPrintRegAddrVal, @function
EncAdapterPrintRegAddrVal:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s2,48(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s7)
	li	a5,3
	mv	s5,a1
	mv	s4,a0
	mv	s6,a2
	srli	s2,a1,3
	bleu	a4,a5,.L118
	beq	s2,zero,.L104
.L111:
	sw	s1,52(sp)
	sw	s3,44(sp)
	mv	s1,s4
	li	a5,0
	li	s3,3
.L108:
	bleu	a4,s3,.L119
.L107:
	addi	a5,a5,1
	addi	s1,s1,8
	bgtu	s2,a5,.L108
	lw	s1,52(sp)
	lw	s3,44(sp)
	slli	s2,s2,3
	add	s4,s2,s4
.L106:
	li	a5,3
	bleu	a4,a5,.L120
.L104:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s2,48(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	addi	sp,sp,64
	jr	ra
.L118:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	mv	a6,a0
	mv	a5,a2
	li	a4,273
	mv	a7,s5
	lla	a3,.LANCHOR0+184
	lla	a2,.LC0
	lla	a0,.LC15
	call	_printk
	lw	a4,0(s7)
	bne	s2,zero,.L111
	j	.L106
.L120:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	mv	a7,s5
	mv	a6,s4
	mv	a5,s6
	li	a4,279
	lla	a3,.LANCHOR0+184
	lla	a2,.LC0
	lla	a0,.LC17
	call	_printk
	j	.L104
.L119:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a6,0(s1)
	lw	a7,4(s1)
	li	a4,276
	lla	a3,.LANCHOR0+184
	lla	a2,.LC0
	lla	a0,.LC16
	sw	a5,-52(s0)
	call	_printk
	lw	a4,0(s7)
	lw	a5,-52(s0)
	j	.L107
	.size	EncAdapterPrintRegAddrVal, .-EncAdapterPrintRegAddrVal
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 26
__FUNCTION__.8:
	.string	"__EncAdapterMemFlushCache"
	.zero	2
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 23
__FUNCTION__.7:
	.string	"EncAdapterGetICVersion"
	.zero	1
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 19
__FUNCTION__.6:
	.string	"EncAdapterPrintReg"
	.zero	1
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 24
__FUNCTION__.5:
	.string	"EncAdapterPrintTopVEReg"
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 22
__FUNCTION__.4:
	.string	"EncAdapterPrintEncReg"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 22
__FUNCTION__.3:
	.string	"EncAdapterPrintIspReg"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 14
__FUNCTION__.2:
	.string	"print_dst_reg"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 22
__FUNCTION__.1:
	.string	"EncAdapterPrintVcuReg"
	.zero	2
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 26
__FUNCTION__.0:
	.string	"EncAdapterPrintRegAddrVal"
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
