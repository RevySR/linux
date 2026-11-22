	.option nopic
	.text
	.align	1
	.globl	MemAdapterGetOpsS
	.type	MemAdapterGetOpsS, @function
MemAdapterGetOpsS:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	__GetIonMemOpsS
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	MemAdapterGetOpsS, .-MemAdapterGetOpsS
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mplatform not surpport secure os, return null\033[0m\n"
	.text
	.align	1
	.globl	SecureMemAdapterGetOpsS
	.type	SecureMemAdapterGetOpsS, @function
SecureMemAdapterGetOpsS:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L10
	li	a0,0
	ret
.L10:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,77
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	SecureMemAdapterGetOpsS, .-SecureMemAdapterGetOpsS
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 24
__FUNCTION__.0:
	.string	"SecureMemAdapterGetOpsS"
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
