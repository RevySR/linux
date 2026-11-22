	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mioremap failed(0x%x)\n\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31merror value: 0x%x\033[0m\n"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC4:
	.string	"*restrict_reg_value 0x=%x, bLimitFlag = %d"
	.align	2
.LC5:
	.string	"\n"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support in size: widht = %d, height = %d\033[0m\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support out size: widht = %d, height = %d\033[0m\n"
	.text
	.align	1
	.globl	check_soc_ability
	.type	check_soc_ability, @function
check_soc_ability:
	li	a5,135168
	addi	a5,a5,272
	bne	a3,a5,.L2
	.align	1
.L21:
	li	a0,0
	ret
	.align	1
.L5:
	li	a0,0
	.align	1
.L1:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L2:
	li	a5,143360
	addi	a5,a5,16
	beq	a3,a5,.L4
	li	a5,-143360
	addi	a5,a5,-528
	add	a3,a3,a5
	li	a5,1
	bgtu	a3,a5,.L21
	.align	1
.L4:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	mv	s1,a0
	li	a0,50356224
	li	a2,4
	addi	a0,a0,548
	li	a1,0
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	call	ioremap
	beq	a0,zero,.L6
	li	a4,-4096
	bleu	a0,a4,.L7
	.align	1
.L6:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bleu	a4,a5,.L8
	.align	1
.L23:
	li	a0,-1
	j	.L1
	.align	1
.L8:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a5,50356224
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,24(a1)
	addi	a5,a5,548
	li	a4,28
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L9:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L23
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	li	a5,-268435456
	lui	a3,%hi(.LANCHOR0+20)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a5,a5,-1
	li	a4,102
	addi	a3,a3,%lo(.LANCHOR0+20)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	j	.L23
	.align	1
.L7:
	lw	s3,0(a0)
	call	iounmap
	li	a5,-268435456
	addi	a5,a5,-1
	beq	s3,a5,.L9
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bfoz	s4,s3,1,1
	bgtu	a4,a5,.L12
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+20)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	li	a4,116
	addi	a3,a3,%lo(.LANCHOR0+20)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	mv	a2,s4
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC5)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L12:
	beq	s4,zero,.L5
	lw	a5,4(s1)
	lw	a6,8(s1)
	li	a4,2985984
	mul	a3,a5,a6
	bleu	a3,a4,.L13
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,6
	bgtu	a3,a4,.L23
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+20)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	lw	a1,24(a1)
	li	a4,124
	addi	a3,a3,%lo(.LANCHOR0+20)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	.align	1
.L24:
	call	printk
	j	.L23
	.align	1
.L13:
	lw	a5,12(s1)
	lw	a6,16(s1)
	li	a4,3686400
	mul	a3,a5,a6
	bleu	a3,a4,.L5
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,6
	bgtu	a3,a4,.L23
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+20)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC7)
	lw	a1,24(a1)
	li	a4,131
	addi	a3,a3,%lo(.LANCHOR0+20)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	j	.L24
	.size	check_soc_ability, .-check_soc_ability
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 18
__FUNCTION__.0:
	.string	"read_reg_by_iomap"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 20
__FUNCTION__.1:
	.string	"check_soc_ability_2"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
