	.option nopic
	.option verbatim
	.option cmodel_medany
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
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mplatform not surpport secure os, return null\033[0m\n"
	.text
	.align	1
	.globl	SecureMemAdapterGetOpsS
	.type	SecureMemAdapterGetOpsS, @function
SecureMemAdapterGetOpsS:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L6
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,79
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.align	1
.L6:
	li	a0,0
	ret
	.size	SecureMemAdapterGetOpsS, .-SecureMemAdapterGetOpsS
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 24
__FUNCTION__.0:
	.string	"SecureMemAdapterGetOpsS"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
