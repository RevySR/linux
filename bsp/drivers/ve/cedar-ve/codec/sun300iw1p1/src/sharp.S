	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	get_order, @function
get_order:
	addi	sp,sp,-16
	addi	a0,a0,-1
	sw	s0,12(sp)
	addi	s0,sp,16
	srli	a5,a0,12
	li	a0,0
	beq	a5,zero,.L1
	li	a4,-65536
	and	a4,a5,a4
	bne	a4,zero,.L8
	slli	a5,a5,16
	li	a4,-16777216
	and	a4,a5,a4
	li	a0,16
	bne	a4,zero,.L4
	.align	1
.L3:
	slli	a5,a5,8
	addi	a0,a0,-8
	.align	1
.L4:
	li	a4,-268435456
	and	a4,a5,a4
	bne	a4,zero,.L5
	slli	a5,a5,4
	addi	a0,a0,-4
	.align	1
.L5:
	li	a4,-1073741824
	and	a4,a5,a4
	bne	a4,zero,.L6
	slli	a5,a5,2
	addi	a0,a0,-2
	.align	1
.L6:
	blt	a5,zero,.L1
	addi	a0,a0,-1
	.align	1
.L1:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L8:
	li	a0,32
	j	.L3
	.size	get_order, .-get_order
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: func = %s, line = %d\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31mpInitConfig is null\033[0m\n"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: \033[40;31mcalloc failed, size = %d\033[0m\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: \033[40;31mpalloc failed, size = %d\033[0m\n"
	.text
	.align	1
	.globl	SharpCreate
	.type	SharpCreate, @function
SharpCreate:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s3,12(sp)
	sw	s6,0(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	mv	s6,a0
	bgtu	a4,a5,.L12
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,12(a1)
	addi	a5,a3,%lo(.LANCHOR0)
	li	a6,97
	li	a4,97
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L12:
	bne	s6,zero,.L13
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bleu	a4,a5,.L14
	.align	1
.L28:
	li	s2,0
	j	.L11
	.align	1
.L14:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,101
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	j	.L28
	.align	1
.L13:
	lui	s1,%hi(kmalloc_caches)
	addi	s1,s1,%lo(kmalloc_caches)
	lw	a0,44(s1)
	li	s4,4096
	addi	a1,s4,-576
	call	kmem_cache_alloc
	mv	s2,a0
	bne	a0,zero,.L16
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L28
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	lw	a1,24(a1)
	li	a5,1296
	li	a4,108
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L11:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L16:
	lw	a0,28(s1)
	addi	a1,s4,-576
	call	kmem_cache_alloc
	sw	a0,984(s2)
	bne	a0,zero,.L18
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L22
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	lw	a1,24(a1)
	li	a5,126
	li	a4,114
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L22:
	mv	a0,s2
	call	kfree
	j	.L28
	.align	1
.L18:
	lw	a0,32(s1)
	addi	a1,s4,-576
	call	kmem_cache_alloc
	sw	a0,988(s2)
	bne	a0,zero,.L20
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L21
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC3)
	lw	a1,24(a1)
	li	a5,240
	li	a4,121
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	call	printk
	.align	1
.L21:
	lw	a0,984(s2)
	beq	a0,zero,.L22
	call	kfree
	sw	zero,984(s2)
	j	.L22
	.align	1
.L20:
	li	a2,16
	mv	a1,s6
	addi	a0,s2,1276
	call	memcpy
	addi	s1,s2,896
	li	a5,160
	sw	a5,112(s1)
	addi	s4,s2,1280
	li	a5,320
	sw	a5,100(s1)
	lw	a5,4(s4)
	lw	a2,0(s4)
	lw	a5,16(a5)
	lw	a1,1276(s2)
	li	a0,320
	jalr	a5
	sw	a0,104(s1)
	li	s5,16
	bne	a0,zero,.L23
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L28
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a5,996(s2)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC4)
	li	a4,138
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	call	printk
	j	.L28
	.align	1
.L23:
	lw	a5,4(s4)
	lw	a5,32(a5)
	jalr	a5
	addi	a5,s2,768
	sw	a0,108(s1)
	li	a4,1
	li	a0,8
	li	a2,512
	li	a3,4
	li	a1,384
	li	a6,128
	sw	a4,84(a5)
	sw	a3,88(a5)
	sw	a0,92(a5)
	sw	a6,104(a5)
	sw	a1,96(a5)
	sw	a2,100(a5)
	sw	a3,8(s1)
	li	a3,256
	sw	a3,16(s1)
	sw	a3,24(s1)
	sw	a0,68(s1)
	sw	a3,76(s1)
	sw	a3,84(s1)
	sw	a3,28(s1)
	sw	a3,36(s1)
	sw	a0,44(s1)
	li	a6,12
	li	a3,32
	li	a0,200
	sw	a4,4(s1)
	sw	a4,64(s1)
	sw	a4,40(s1)
	sw	a4,52(s1)
	sw	a6,12(s1)
	sw	a2,20(s1)
	sw	a6,72(s1)
	sw	a2,80(s1)
	sw	a1,32(s1)
	sw	s5,48(s1)
	sw	a3,56(s1)
	sw	a0,60(s1)
	sw	a4,108(a5)
	li	a4,2
	sw	a4,112(a5)
	sw	s5,116(a5)
	sw	a1,120(a5)
	sw	a2,124(a5)
	sw	a3,0(s1)
	j	.L11
	.size	SharpCreate, .-SharpCreate
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mparam is null: %p, %p, %p\033[0m\n"
	.text
	.align	1
	.globl	SharpSetParam
	.type	SharpSetParam, @function
SharpSetParam:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s2,16(sp)
	mv	s1,a0
	mv	a6,a1
	mv	a7,a2
	beq	a0,zero,.L30
	beq	a1,zero,.L30
	bne	a2,zero,.L31
	.align	1
.L30:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s2,-1
	bgtu	a4,a5,.L29
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+12)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	lw	a1,24(a1)
	mv	a5,s1
	li	a4,186
	addi	a3,a3,%lo(.LANCHOR0+12)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L29:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L31:
	lw	a0,984(a0)
	sw	a2,-20(s0)
	li	a2,126
	call	memcpy
	lw	a7,-20(s0)
	lw	a0,988(s1)
	li	a2,240
	mv	a1,a7
	call	memcpy
	li	a5,0
	.align	1
.L33:
	lw	a3,988(s1)
	lw	a4,1000(s1)
	lea.h	a3,a3,a5
	lhu	a3,16(a3)
	lea.h	a4,a4,a5
	andi	a3,a3,1023
	addi	a5,a5,1
	sh	a3,0(a4)
	bnec	a5,33,.L33
	li	a5,0
	.align	1
.L34:
	lw	a3,988(s1)
	lw	a4,1000(s1)
	lea.h	a3,a3,a5
	lhu	a3,82(a3)
	lea.h	a4,a4,a5
	andi	a3,a3,1023
	addi	a5,a5,1
	sh	a3,66(a4)
	bnec	a5,33,.L34
	li	a5,0
	.align	1
.L35:
	lw	a3,984(s1)
	lw	a4,1000(s1)
	lea.h	a3,a3,a5
	lhu	a3,60(a3)
	lea.h	a4,a4,a5
	andi	a3,a3,1023
	addi	a5,a5,1
	sh	a3,132(a4)
	bnec	a5,33,.L35
	li	a5,0
	.align	1
.L36:
	lw	a3,988(s1)
	lw	a4,1000(s1)
	lea.h	a3,a3,a5
	lhu	a3,148(a3)
	lea.h	a4,a4,a5
	andi	a3,a3,1023
	addi	a5,a5,1
	sh	a3,198(a4)
	bnec	a5,46,.L36
	lw	a0,1000(s1)
	li	s2,0
	beq	a0,zero,.L29
	lw	a5,1284(s1)
	lw	a1,996(s1)
	lw	a5,28(a5)
	jalr	a5
	j	.L29
	.size	SharpSetParam, .-SharpSetParam
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC7:
	.string	"reg_config = 0x%x, 0x%x, 0x%x, 0x%x, 0x%x"
	.align	2
.LC8:
	.string	"\n"
	.align	2
.LC9:
	.string	"reg_config = 0x%x, 0x%x, 0x%x, 0x%x, 0x%x, 0x%x, 0x%x"
	.text
	.align	1
	.globl	SharpConfigReg
	.type	SharpConfigReg, @function
SharpConfigReg:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s11,60(sp)
	sw	ra,108(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	addi	s0,sp,112
	lw	a4,984(a0)
	lw	a3,1288(a0)
	li	a5,257
	lw	a2,988(a0)
	sw	a5,24(a3)
	lbu	s10,4(a4)
	li	a1,-16711680
	slli	a5,s10,8
	lbu	s10,6(a4)
	addi	a1,a1,-1
	or	s10,s10,a5
	lbu	a5,2(a4)
	and	s10,s10,a1
	slli	a5,a5,16
	or	s10,s10,a5
	lbu	a5,0(a4)
	bfoz	s10,s10,23,0
	slli	a5,a5,24
	or	s10,s10,a5
	sw	s10,28(a3)
	lhu	a5,10(a4)
	bfoz	a1,a5,15,8
	bfoz	s11,a5,8,15
	lhu	a5,8(a4)
	or	s11,s11,a1
	bfoz	a6,a5,15,8
	bfoz	a5,a5,8,15
	or	a5,a5,a6
	slli	a5,a5,16
	or	s11,s11,a5
	sw	s11,32(a3)
	lhu	t0,0(a2)
	li	a1,4096
	bfoz	a5,t0,15,8
	bfoz	t0,t0,8,15
	or	t0,t0,a5
	sw	t0,36(a3)
	lhu	a5,12(a4)
	bfoz	a6,a5,15,0
	bltu	a6,a1,.L52
	li	a5,4096
	addi	a5,a5,-1
	.align	1
.L52:
	lhu	a1,16(a4)
	li	a6,4096
	bfoz	a7,a1,15,0
	slli	a5,a5,16
	bltu	a7,a6,.L53
	li	a1,4096
	addi	a1,a1,-1
	.align	1
.L53:
	bfoz	a1,a1,15,0
	or	a5,a5,a1
	li	a1,268374016
	addi	a1,a1,-1
	and	a5,a5,a1
	sw	a5,40(a3)
	lhu	s5,14(a4)
	li	a1,4096
	bfoz	a6,s5,15,0
	bltu	a6,a1,.L54
	li	s5,4096
	addi	s5,s5,-1
	.align	1
.L54:
	lhu	a1,18(a4)
	li	a6,4096
	bfoz	a7,a1,15,0
	slli	s5,s5,16
	bltu	a7,a6,.L55
	li	a1,4096
	addi	a1,a1,-1
	.align	1
.L55:
	bfoz	a1,a1,15,0
	or	s5,s5,a1
	li	a1,268374016
	addi	a1,a1,-1
	and	s1,s5,a1
	sw	s1,88(a3)
	lhu	s7,2(a2)
	li	a1,1023
	bfoz	a6,s7,15,0
	sw	s1,-76(s0)
	bleu	a6,a1,.L56
	li	s7,1023
	.align	1
.L56:
	lhu	a1,4(a2)
	li	a6,1023
	bfoz	a7,a1,15,0
	slli	s7,s7,16
	bleu	a7,a6,.L57
	li	a1,1023
	.align	1
.L57:
	bfoz	a1,a1,15,0
	or	s7,s7,a1
	li	a1,67043328
	addi	a1,a1,1023
	and	s1,s7,a1
	sw	s1,92(a3)
	lbu	s9,8(a2)
	lhu	a2,6(a2)
	li	a1,1023
	bfoz	a6,a2,15,0
	sw	s1,-80(s0)
	bleu	a6,a1,.L58
	li	a2,1023
	.align	1
.L58:
	bfoz	a2,a2,16,25
	or	s9,s9,a2
	sw	s9,96(a3)
	lbu	a2,21(a4)
	li	a1,16
	andi	a6,a2,0xff
	bleu	a6,a1,.L59
	li	a2,16
	.align	1
.L59:
	andi	s1,a2,0xff
	lbu	a2,26(a4)
	li	a1,32
	andi	a6,a2,0xff
	slli	s1,s1,8
	bleu	a6,a1,.L60
	li	a2,32
	.align	1
.L60:
	andi	a2,a2,0xff
	or	s1,s1,a2
	li	a2,8192
	addi	a2,a2,-193
	and	s1,s1,a2
	lbu	a2,20(a4)
	bfoz	s1,s1,15,0
	slli	a2,a2,16
	or	s1,s1,a2
	sw	s1,100(a3)
	lbu	a2,24(a4)
	li	a1,16
	andi	a6,a2,0xff
	sw	s1,-68(s0)
	bleu	a6,a1,.L61
	li	a2,16
	.align	1
.L61:
	bfoz	s2,a2,8,15
	lbu	a2,25(a4)
	li	a1,16
	andi	a6,a2,0xff
	bleu	a6,a1,.L62
	li	a2,16
	.align	1
.L62:
	andi	a2,a2,0xff
	or	s2,s2,a2
	lbu	a2,23(a4)
	li	a1,16
	andi	a6,a2,0xff
	bleu	a6,a1,.L63
	li	a2,16
	.align	1
.L63:
	bfoz	a2,a2,16,23
	or	s2,s2,a2
	lbu	a2,22(a4)
	li	a1,16
	andi	a6,a2,0xff
	bleu	a6,a1,.L64
	li	a2,16
	.align	1
.L64:
	slli	a2,a2,24
	or	s2,s2,a2
	li	a2,522133504
	addi	a2,a2,-225
	and	s1,s2,a2
	addi	a2,a3,168
	sw	s1,0(a2)
	lhu	s3,28(a4)
	li	a2,4096
	bfoz	a1,s3,15,0
	sw	s1,-84(s0)
	bltu	a1,a2,.L65
	li	s3,4096
	addi	s3,s3,-1
	.align	1
.L65:
	lhu	a2,32(a4)
	li	a1,4096
	bfoz	a6,a2,15,0
	slli	s3,s3,16
	bltu	a6,a1,.L66
	li	a2,4096
	addi	a2,a2,-1
	.align	1
.L66:
	bfoz	a2,a2,15,0
	or	s3,s3,a2
	li	a2,268374016
	addi	a2,a2,-1
	and	s1,s3,a2
	addi	a2,a3,172
	sw	s1,0(a2)
	lhu	s4,30(a4)
	li	a2,4096
	bfoz	a1,s4,15,0
	sw	s1,-88(s0)
	bltu	a1,a2,.L67
	li	s4,4096
	addi	s4,s4,-1
	.align	1
.L67:
	lhu	a2,34(a4)
	li	a1,4096
	bfoz	a6,a2,15,0
	slli	s4,s4,16
	bltu	a6,a1,.L68
	li	a2,4096
	addi	a2,a2,-1
	.align	1
.L68:
	bfoz	a2,a2,15,0
	or	s4,s4,a2
	li	a2,268374016
	addi	a2,a2,-1
	and	s1,s4,a2
	addi	a2,a3,176
	sw	s1,0(a2)
	lhu	a2,42(a4)
	sw	s1,-92(s0)
	bfoz	a1,a2,15,8
	bfoz	s8,a2,8,15
	lhu	a2,36(a4)
	or	s8,s8,a1
	bfoz	a6,a2,15,8
	bfoz	a2,a2,8,15
	or	a2,a2,a6
	slli	a2,a2,16
	or	s8,s8,a2
	addi	a2,a3,180
	sw	s8,0(a2)
	lhu	s6,38(a4)
	li	a2,1023
	bfoz	a1,s6,15,0
	bleu	a1,a2,.L69
	li	s6,1023
	.align	1
.L69:
	lhu	a2,40(a4)
	li	a1,1023
	bfoz	a6,a2,15,0
	slli	s6,s6,16
	bleu	a6,a1,.L70
	li	a2,1023
	.align	1
.L70:
	bfoz	a2,a2,15,0
	or	s6,s6,a2
	li	a2,67043328
	addi	a2,a2,1023
	and	s1,s6,a2
	addi	a2,a3,184
	sw	s1,0(a2)
	lhu	t1,50(a4)
	li	a2,255
	bfoz	a1,t1,15,0
	sw	s1,-96(s0)
	bleu	a1,a2,.L71
	li	t1,255
	.align	1
.L71:
	lhu	a2,48(a4)
	li	a1,255
	bfoz	a6,a2,15,0
	andi	s1,t1,0xff
	bleu	a6,a1,.L72
	li	a2,255
	.align	1
.L72:
	li	a1,-65536
	addi	a1,a1,255
	bfoz	a2,a2,8,15
	and	t1,s1,a1
	or	s1,t1,a2
	lhu	a2,46(a4)
	li	a1,255
	bfoz	a6,a2,15,0
	bleu	a6,a1,.L73
	li	a2,255
	.align	1
.L73:
	li	a1,-16711680
	addi	a1,a1,-1
	bfoz	a2,a2,16,23
	and	t1,s1,a1
	or	s1,t1,a2
	lhu	a2,44(a4)
	li	a1,255
	bfoz	a6,a2,15,0
	bleu	a6,a1,.L74
	li	a2,255
	.align	1
.L74:
	slli	a2,a2,24
	bfoz	t1,s1,23,0
	or	s1,t1,a2
	addi	a2,a3,188
	sw	s1,0(a2)
	lhu	a2,52(a4)
	li	a1,1023
	bfoz	a6,a2,15,0
	bleu	a6,a1,.L75
	li	a2,1023
	.align	1
.L75:
	lhu	a1,54(a4)
	li	a6,1023
	bfoz	a7,a1,15,0
	slli	a2,a2,16
	bleu	a7,a6,.L76
	li	a1,1023
	.align	1
.L76:
	bfoz	a1,a1,15,0
	or	a2,a2,a1
	li	a1,67043328
	addi	a1,a1,1023
	and	a1,a2,a1
	addi	a2,a3,192
	sw	a1,0(a2)
	lbu	a2,56(a4)
	sw	a1,-100(s0)
	andi	a7,a2,0xff
	li	a6,63
	lbu	a1,58(a4)
	bleu	a7,a6,.L77
	li	a2,63
	.align	1
.L77:
	lbu	a4,57(a4)
	andi	a2,a2,0xff
	andi	a7,a4,0xff
	li	a6,63
	slli	a2,a2,8
	bleu	a7,a6,.L78
	li	a4,63
	.align	1
.L78:
	andi	a4,a4,0xff
	or	a4,a2,a4
	li	a2,16384
	addi	a2,a2,-193
	and	a4,a4,a2
	slli	a4,a4,16
	or	a4,a1,a4
	sw	a4,-72(s0)
	lw	a1,-72(s0)
	addi	a4,a3,196
	sw	a1,0(a4)
	lw	a4,1004(a0)
	addi	a3,a3,200
	lui	s7,%hi(CDC_GLOBAL_LOG_LEVEL)
	sw	a4,0(a3)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	li	s6,2
	bgtu	a4,s6,.L51
	lui	a6,%hi(CDC_LOG_LEVEL_NAME)
	lui	a7,%hi(.LANCHOR0+28)
	addi	s3,a6,%lo(CDC_LOG_LEVEL_NAME)
	addi	s5,a7,%lo(.LANCHOR0+28)
	sw	a5,-108(s0)
	sw	t0,-104(s0)
	lui	s4,%hi(.LC0)
	lw	a1,8(s3)
	lui	s2,%hi(.LC6)
	li	a4,796
	mv	a3,s5
	addi	a2,s4,%lo(.LC0)
	addi	a0,s2,%lo(.LC6)
	call	printk
	lw	t0,-104(s0)
	lw	a5,-108(s0)
	mv	a3,s11
	lui	s11,%hi(.LC7)
	mv	a2,s10
	mv	a4,t0
	li	a1,257
	addi	a0,s11,%lo(.LC7)
	call	PRINTK_FLOAT
	lui	s10,%hi(.LC8)
	addi	a0,s10,%lo(.LC8)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	bgtu	a5,s6,.L51
	lw	a1,8(s3)
	li	a4,802
	mv	a3,s5
	addi	a2,s4,%lo(.LC0)
	addi	a0,s2,%lo(.LC6)
	call	printk
	lw	a5,-84(s0)
	lw	a4,-68(s0)
	lw	a2,-80(s0)
	lw	a1,-76(s0)
	mv	a3,s9
	addi	a0,s11,%lo(.LC7)
	call	PRINTK_FLOAT
	addi	a0,s10,%lo(.LC8)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	bgtu	a5,s6,.L51
	lw	a1,8(s3)
	li	a4,808
	mv	a3,s5
	addi	a2,s4,%lo(.LC0)
	addi	a0,s2,%lo(.LC6)
	call	printk
	lw	a7,-72(s0)
	lw	a6,-100(s0)
	lw	a4,-96(s0)
	lw	a2,-92(s0)
	lw	a1,-88(s0)
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	mv	a5,s1
	mv	a3,s8
	call	PRINTK_FLOAT
	addi	a0,s10,%lo(.LC8)
	call	printk
	.align	1
.L51:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	lw	s9,68(sp)
	lw	s10,64(sp)
	lw	s11,60(sp)
	addi	sp,sp,112
	jr	ra
	.size	SharpConfigReg, .-SharpConfigReg
	.align	1
	.globl	SharpDestroy
	.type	SharpDestroy, @function
SharpDestroy:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	mv	s1,a0
	bgtu	a4,a5,.L84
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a5,%hi(.LANCHOR0+44)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(.LANCHOR0+44)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,12(a1)
	li	a6,822
	li	a4,822
	mv	a3,a5
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L84:
	lw	a0,984(s1)
	beq	a0,zero,.L85
	call	kfree
	sw	zero,984(s1)
	.align	1
.L85:
	lw	a0,988(s1)
	beq	a0,zero,.L86
	call	kfree
	sw	zero,988(s1)
	.align	1
.L86:
	lw	a0,1000(s1)
	beq	a0,zero,.L87
	lw	a5,1284(s1)
	lw	a2,1280(s1)
	lw	a5,24(a5)
	lw	a1,1276(s1)
	jalr	a5
	.align	1
.L87:
	beq	s1,zero,.L83
	mv	a0,s1
	call	kfree
	.align	1
.L83:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	SharpDestroy, .-SharpDestroy
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 12
__FUNCTION__.3:
	.string	"SharpCreate"
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 14
__FUNCTION__.2:
	.string	"SharpSetParam"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 15
__FUNCTION__.1:
	.string	"SharpConfigReg"
	.zero	1
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 13
__FUNCTION__.0:
	.string	"SharpDestroy"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
