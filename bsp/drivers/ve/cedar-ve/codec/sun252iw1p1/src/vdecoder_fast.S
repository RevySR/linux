	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mmemory alloc fail.\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: VdecFastCreate p:%p\n"
	.text
	.align	1
	.globl	VdecFastCreate
	.type	VdecFastCreate, @function
VdecFastCreate:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a0,kmalloc_caches+24
	li	a1,4096
	addi	a1,a1,-576
	li	a2,36
	call	kmalloc_trace
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	mv	a5,a0
	beq	a0,zero,.L8
	sw	zero,0(a0)
	sw	zero,4(a0)
	sw	zero,8(a0)
	sw	zero,12(a0)
	sw	zero,16(a0)
	sw	zero,20(a0)
	sw	zero,24(a0)
	sw	zero,28(a0)
	sw	zero,32(a0)
	li	a3,4
	bleu	a4,a3,.L9
.L1:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,a5
	addi	sp,sp,32
	jr	ra
.L8:
	li	a3,6
	bgtu	a4,a3,.L1
	sw	a0,-20(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0
	li	a4,62
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,-20(s0)
	j	.L1
.L9:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,16(a4)
	lla	a3,.LANCHOR0
	sw	a0,-20(s0)
	li	a4,68
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a5,-20(s0)
	j	.L1
	.size	VdecFastCreate, .-VdecFastCreate
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: \033[40;31minvalied param: srcW[%d], srcH[%d], nInputFrameRegBufSize[%d], nOutputFrameRegBufSize[%d]\033[0m\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: user not set veops, we get internal!\n"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC BIG failed, size = %d\033[0m\n"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mvcsCreate failed\033[0m\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: here*\n"
	.text
	.align	1
	.globl	VdecFastInit
	.type	VdecFastInit, @function
VdecFastInit:
	addi	sp,sp,-144
	sw	s0,136(sp)
	sw	ra,140(sp)
	addi	s0,sp,144
	lw	a7,8(a1)
	lw	a4, 736(tp)
	sw	a4, -20(s0)
	li	a4, 0
	mv	a5,a1
	beq	a7,zero,.L11
	lw	a4,12(a1)
	beq	a4,zero,.L11
	li	a2,16
	sw	s1,132(sp)
	sw	s2,128(sp)
	mv	s1,a0
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	call	memcpy
	lw	a4,0(s2)
	sw	zero,16(s1)
	li	a5,3
	bleu	a4,a5,.L29
.L15:
	li	a0,0
	call	GetVeOpsS
	lw	a4,0(s1)
	li	a2,1
	li	a3,257
	sw	a0,16(s1)
	sw	a2,-128(s0)
	sw	a3,-120(s0)
	sw	a4,-116(s0)
	sw	zero,-124(s0)
	sw	zero,-112(s0)
	sw	zero,-108(s0)
	sw	zero,-104(s0)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	lw	a5,0(a0)
	addi	a0,s0,-128
	jalr	a5
	lw	a5,16(s1)
	sw	a0,20(s1)
	li	a1,3
	lw	a5,128(a5)
	jalr	a5
	lw	a5,28(s1)
	beq	a5,zero,.L30
.L16:
	li	a2,108
	li	a1,0
	addi	a0,s0,-128
	call	memset
	li	a5,1
	li	a4,2
	addi	a0,s0,-128
	sw	a5,-120(s0)
	sw	a5,-116(s0)
	sw	a4,-112(s0)
	call	vcsCreate
	sw	a0,24(s1)
	lw	a5,0(s2)
	beq	a0,zero,.L31
	li	a4,3
	bleu	a5,a4,.L32
.L21:
	lw	a2,12(s1)
	lw	a1,8(s1)
	call	vcsSetFrameRegBufSize
	lw	a0,24(s1)
	li	a1,1
	call	vcsStart
	lw	s1,132(sp)
	lw	s2,128(sp)
	li	a0,0
.L10:
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L33
	lw	ra,140(sp)
	lw	s0,136(sp)
	addi	sp,sp,144
	jr	ra
.L30:
	lw	a0,8(s1)
	call	vmalloc
	sw	a0,28(s1)
	beq	a0,zero,.L34
	lw	a5,8(s1)
	sw	a5,32(s1)
	j	.L16
.L11:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L35
	li	a0,-1
	j	.L10
.L31:
	li	a4,6
	bleu	a5,a4,.L36
.L28:
	lw	s1,132(sp)
	lw	s2,128(sp)
	li	a0,-1
	j	.L10
.L33:
	sw	s1,132(sp)
	sw	s2,128(sp)
	call	__stack_chk_fail
.L34:
	lw	a4,0(s2)
	li	a5,6
	bgtu	a4,a5,.L28
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a5,8(s1)
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+16
	li	a4,109
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	lw	s1,132(sp)
	lw	s2,128(sp)
	li	a0,-1
	j	.L10
.L36:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,130
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	lw	s1,132(sp)
	lw	s2,128(sp)
	li	a0,-1
	j	.L10
.L35:
	lw	a4,12(a5)
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,24(a3)
	lw	a6,4(a5)
	lw	a5,0(a5)
	lla	a3,.LANCHOR0+16
	sw	a4,0(sp)
	lla	a2,.LC0
	li	a4,78
	lla	a0,.LC3
	call	_printk
	li	a0,-1
	j	.L10
.L32:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,133
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	a0,24(s1)
	j	.L21
.L29:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,89
	lla	a3,.LANCHOR0+16
	lla	a2,.LC0
	lla	a0,.LC4
	call	_printk
	j	.L15
	.size	VdecFastInit, .-VdecFastInit
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC9:
	.string	"do copy_from_user"
	.align	2
.LC10:
	.string	"\n"
	.align	2
.LC11:
	.string	"include/linux/thread_info.h"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: \033[40;31mVdecFastDecode copy_from_user fail\n\033[0m\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: \033[40;31mlen[%d] > p->nInputFrameRegBufSize[%d]\033[0m\n"
	.align	2
.LC14:
	.string	"call vcsUpdateRegConfAndWait start"
	.text
	.align	1
	.globl	VdecFastDecode
	.type	VdecFastDecode, @function
VdecFastDecode:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	ra,92(sp)
	addi	s0,sp,96
	mv	s1,a0
	mv	s2,a2
	lw	a0,28(a0)
	lw	a2,32(s1)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	mv	s3,a1
	li	a1,0
	call	memset
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L49
.L38:
	lw	a0,28(s1)
	blt	s2,zero,.L50
	mv	a2,s2
	mv	a1,s3
	call	_copy_from_user
	lw	a2,0(s4)
	bne	a0,zero,.L40
	lw	a6,32(s1)
	bltu	a6,s2,.L51
	lw	a3,28(s1)
	li	a5,3
	li	a4,1
	sw	a5,-84(s0)
	sw	zero,-88(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	sw	zero,-52(s0)
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	s2,-92(s0)
	sw	a3,-96(s0)
	sw	a4,-40(s0)
	li	a5,2
	bleu	a2,a5,.L52
.L46:
	lw	a0,24(s1)
	addi	a1,s0,-96
	call	vcsUpdateRegConfAndWait
	li	a0,0
.L37:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L53
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	addi	sp,sp,96
	jr	ra
.L50:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2307
	.org 2b + 8
	.popsection
.L40:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L54
	li	a0,-14
	j	.L37
.L51:
	li	a5,6
	bleu	a2,a5,.L55
	li	a0,-1
	j	.L37
.L53:
	call	__stack_chk_fail
.L55:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,158
	mv	a5,s2
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC13
	call	_printk
	li	a0,-1
	j	.L37
.L54:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,150
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	li	a0,-14
	j	.L37
.L49:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,148
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	lla	a0,.LC9
	call	PRINTK_FLOAT
	lla	a0,.LC10
	call	_printk
	j	.L38
.L52:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,171
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	lla	a0,.LC14
	call	PRINTK_FLOAT
	lla	a0,.LC10
	call	_printk
	j	.L46
	.size	VdecFastDecode, .-VdecFastDecode
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"doing VdecFastDestroy"
	.text
	.align	1
	.globl	VdecFastDestroy
	.type	VdecFastDestroy, @function
VdecFastDestroy:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	mv	s1,a0
	bleu	a4,a5,.L75
.L57:
	lw	a0,24(s1)
	beq	a0,zero,.L58
	li	a1,0
	call	vcsStart
	lw	a0,24(s1)
	call	vcsDestroy
.L58:
	lw	a5,16(s1)
	beq	a5,zero,.L59
	lw	a5,4(a5)
	lw	a0,20(s1)
	jalr	a5
.L59:
	lw	a0,28(s1)
	beq	a0,zero,.L60
	call	vfree
	sw	zero,28(s1)
.L60:
	beq	s1,zero,.L56
	mv	a0,s1
	call	kfree
.L56:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L75:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,180
	lla	a3,.LANCHOR0+48
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	lla	a0,.LC15
	call	PRINTK_FLOAT
	lla	a0,.LC10
	call	_printk
	j	.L57
	.size	VdecFastDestroy, .-VdecFastDestroy
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 15
__FUNCTION__.3:
	.string	"VdecFastCreate"
	.zero	1
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 13
__FUNCTION__.2:
	.string	"VdecFastInit"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 15
__FUNCTION__.1:
	.string	"VdecFastDecode"
	.zero	1
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 16
__FUNCTION__.0:
	.string	"VdecFastDestroy"
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
