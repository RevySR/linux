	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"/etc/cedarc.conf"
	.align	2
.LC1:
	.string	"cedarc"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: Set log level to %u from %s\n"
	.text
	.align	1
	.globl	cdc_log_set_level
	.type	cdc_log_set_level, @function
cdc_log_set_level:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a5,4
	mv	s2,a0
	mv	s1,a4
	bgtu	a3,a5,.L2
	lui	a1,%hi(.LANCHOR1)
	addi	a1,a1,%lo(.LANCHOR1)
	lui	a6,%hi(.LC0)
	mv	a5,a0
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC1)
	lui	a0,%hi(.LC2)
	lw	a1,16(a1)
	addi	a6,a6,%lo(.LC0)
	li	a4,78
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC1)
	addi	a0,a0,%lo(.LC2)
	call	printk
	.align	1
.L2:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	s2,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	cdc_log_set_level, .-cdc_log_set_level
	.globl	__fixdfsi
	.globl	__floatsidf
	.globl	__subdf3
	.globl	__ltdf2
	.globl	__muldf3
	.globl	__adddf3
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%d.%02d"
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC3:
	.word	-400107883
	.word	-1106170357
	.align	3
.LC4:
	.word	0
	.word	1079574528
	.align	3
.LC5:
	.word	0
	.word	1071644672
	.text
	.align	1
	.globl	float_to_str
	.type	float_to_str, @function
float_to_str:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	mv	s7,a1
	mv	s5,a2
	mv	s8,a3
	mv	s6,a0
	call	__fixdfsi
	mv	s1,a0
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s6
	mv	a1,s7
	call	__subdf3
	li	a2,0
	mv	s4,a0
	mv	s3,a1
	li	a3,0
	mv	s9,s4
	mv	s2,s3
	call	__ltdf2
	bge	a0,zero,.L5
	li	s2,-2147483648
	li	a2,0
	li	a3,0
	mv	a0,s6
	mv	a1,s7
	xor	s2,s2,s3
	call	__ltdf2
	bge	a0,zero,.L5
	lui	a5,%hi(.LC3)
	lw	a2,%lo(.LC3)(a5)
	lw	a3,%lo(.LC3+4)(a5)
	mv	a0,s4
	mv	a1,s3
	call	__ltdf2
	bge	a0,zero,.L5
	addi	s1,s1,-1
	.align	1
.L5:
	lui	a5,%hi(.LC4)
	lw	a2,%lo(.LC4)(a5)
	lw	a3,%lo(.LC4+4)(a5)
	mv	a0,s9
	mv	a1,s2
	call	__muldf3
	lui	a5,%hi(.LC5)
	lw	a2,%lo(.LC5)(a5)
	lw	a3,%lo(.LC5+4)(a5)
	call	__adddf3
	call	__fixdfsi
	li	a5,99
	mv	a4,a0
	ble	a0,a5,.L9
	addi	a4,a0,-100
	addi	s1,s1,1
	.align	1
.L9:
	lui	a2,%hi(.LC6)
	mv	a3,s1
	mv	a1,s8
	mv	a0,s5
	addi	a2,a2,%lo(.LC6)
	call	snprintf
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
	addi	sp,sp,48
	jr	ra
	.size	float_to_str, .-float_to_str
	.align	1
	.globl	replace_format
	.type	replace_format, @function
replace_format:
	addi	sp,sp,-16
	sw	s0,12(sp)
	li	a7,65536
	addi	s0,sp,16
	mv	a5,a0
	mv	a3,a0
	li	t1,0
	addi	a1,a1,-1
	li	t3,15
	addi	a7,a7,-37
	li	t4,37
	li	t5,115
	.align	1
.L17:
	lbu	a2,0(a3)
	beq	a2,zero,.L28
	sub	a4,a5,a0
	blt	a4,a1,.L29
	.align	1
.L28:
	sb	zero,0(a5)
	lw	s0,12(sp)
	addi	a0,t1,-1
	addi	sp,sp,16
	jr	ra
	.align	1
.L29:
	addi	a4,a3,1
	bnec	a2,37,.L18
	lbu	a6,1(a3)
	beq	a6,zero,.L18
	.align	1
.L19:
	lbu	a6,0(a4)
	beq	a6,zero,.L31
	addi	a2,a6,-42
	andi	a2,a2,0xff
	bgtu	a2,t3,.L21
	srl	a2,a7,a2
	bbs	a2,0,.L22
	.align	1
.L21:
	andi	a2,a6,251
	beqc	a2,104,.L22
	bnec	a6,102,.L31
	sb	t4,0(a5)
	sb	t5,1(a5)
	addi	a4,a4,1
	addi	a5,a5,2
	li	t1,1
	.align	1
.L23:
	mv	a3,a4
	j	.L17
	.align	1
.L22:
	addi	a4,a4,1
	j	.L19
	.align	1
.L25:
	lbu	t6,0(a2)
	addi	a2,a2,1
	addi	a6,a6,1
	sb	t6,-1(a6)
	.align	1
.L24:
	bgtu	a4,a2,.L25
	li	a2,0
	bltu	a4,a3,.L27
	sub	a2,a4,a3
	.align	1
.L27:
	add	a5,a5,a2
	j	.L23
	.align	1
.L31:
	mv	a2,a3
	mv	a6,a5
	j	.L24
	.align	1
.L18:
	sb	a2,0(a5)
	addi	a5,a5,1
	j	.L23
	.size	replace_format, .-replace_format
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"PRINTK_FLOAT: format replacement failed\n"
	.text
	.align	1
	.globl	PRINTK_FLOAT
	.type	PRINTK_FLOAT, @function
PRINTK_FLOAT:
	addi	sp,sp,-368
	sw	s0,328(sp)
	sw	ra,332(sp)
	addi	s0,sp,336
	sw	s1,324(sp)
	sw	s2,320(sp)
	sw	s3,316(sp)
	sw	s4,312(sp)
	sw	s5,308(sp)
	sw	a1,4(s0)
	sw	a2,8(s0)
	mv	a1,a0
	li	a2,128
	addi	a0,s0,-288
	sw	a3,12(s0)
	sw	a4,16(s0)
	sw	a5,20(s0)
	sw	a6,24(s0)
	sw	a7,28(s0)
	call	strlcpy
	li	a1,128
	addi	a0,s0,-288
	call	replace_format
	beq	a0,zero,.L46
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	printk
	.align	1
.L45:
	lw	ra,332(sp)
	lw	s0,328(sp)
	lw	s1,324(sp)
	lw	s2,320(sp)
	lw	s3,316(sp)
	lw	s4,312(sp)
	lw	s5,308(sp)
	addi	sp,sp,368
	jr	ra
	.align	1
.L46:
	addi	a5,s0,4
	mv	s3,a0
	li	s2,0
	addi	s1,s0,-288
	li	s5,7
	sw	a5,-324(s0)
	.align	1
.L48:
	lbu	a5,0(s1)
	beq	a5,zero,.L51
	ble	s2,s5,.L53
	.align	1
.L51:
	addi	a1,s0,-320
	addi	a0,s0,-288
	call	vprintk
	j	.L45
	.align	1
.L53:
	bnec	a5,37,.L49
	lbu	a5,1(s1)
	bnec	a5,115,.L50
	bgt	s3,s5,.L51
	lw	a5,-324(s0)
	slli	s4,s3,4
	addi	a5,a5,7
	andi	a5,a5,-8
	addi	a3,s0,-160
	add	s4,a3,s4
	lw	a0,0(a5)
	lw	a1,4(a5)
	addi	a4,a5,8
	mv	a2,s4
	li	a3,16
	sw	a4,-324(s0)
	call	float_to_str
	addi	a2,s0,-32
	lea.w	a5,a2,s2
	addi	s3,s3,1
	sw	s4,-288(a5)
	.align	1
.L61:
	addi	s1,s1,2
	addi	s2,s2,1
	j	.L48
	.align	1
.L50:
	beq	a5,zero,.L49
	lw	a5,-324(s0)
	addi	a3,s0,-32
	addi	a4,a5,4
	lw	a5,0(a5)
	sw	a4,-324(s0)
	lea.w	a4,a3,s2
	sw	a5,-288(a4)
	j	.L61
	.align	1
.L49:
	addi	s1,s1,1
	j	.L48
	.size	PRINTK_FLOAT, .-PRINTK_FLOAT
	.globl	CDC_LOG_LEVEL_NAME
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	""
	.align	2
.LC9:
	.string	"VERBOSE"
	.align	2
.LC10:
	.string	"DEBUG  "
	.align	2
.LC11:
	.string	"INFO   "
	.align	2
.LC12:
	.string	"WARNING"
	.align	2
.LC13:
	.string	"ERROR  "
	.globl	CDC_GLOBAL_LOG_LEVEL
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 18
__FUNCTION__.0:
	.string	"cdc_log_set_level"
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	CDC_LOG_LEVEL_NAME, @object
	.size	CDC_LOG_LEVEL_NAME, 28
CDC_LOG_LEVEL_NAME:
	.word	.LC8
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.section	.sdata,"aw"
	.align	2
	.type	CDC_GLOBAL_LOG_LEVEL, @object
	.size	CDC_GLOBAL_LOG_LEVEL, 4
CDC_GLOBAL_LOG_LEVEL:
	.word	4
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
