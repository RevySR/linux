	.option nopic
	.text
	.align	1
	.globl	CdcGetpropConfigParam
	.type	CdcGetpropConfigParam, @function
CdcGetpropConfigParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	CdcGetpropConfigParam, .-CdcGetpropConfigParam
	.align	1
	.globl	cdc_log_set_level
	.type	cdc_log_set_level, @function
cdc_log_set_level:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	a0,CDC_GLOBAL_LOG_LEVEL,a5
	addi	sp,sp,16
	jr	ra
	.size	cdc_log_set_level, .-cdc_log_set_level
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC3:
	.string	"%d.%02d"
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
	mv	s5,a2
	mv	s6,a3
	mv	s7,a1
	mv	s8,a0
	call	__fixdfsi
	mv	s4,a0
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s7
	call	__subdf3
	li	a2,0
	li	a3,0
	mv	s1,a0
	mv	s2,a1
	mv	s3,a1
	call	__ltdf2
	blt	a0,zero,.L20
.L7:
	lla	a5,.LC1
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s1
	mv	a1,s3
	call	__muldf3
	lla	a5,.LC2
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__fixdfsi
	li	a5,99
	mv	a4,a0
	ble	a0,a5,.L11
	addi	a4,a0,-100
	addi	s4,s4,1
.L11:
	mv	a3,s4
	mv	a1,s6
	mv	a0,s5
	lla	a2,.LC3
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
	addi	sp,sp,48
	jr	ra
.L20:
	li	s3,-2147483648
	mv	a0,s8
	mv	a1,s7
	li	a2,0
	li	a3,0
	xor	s3,s3,s2
	call	__ltdf2
	bge	a0,zero,.L7
	lla	a5,.LC0
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s1
	mv	a1,s2
	call	__ltdf2
	bge	a0,zero,.L7
	addi	s4,s4,-1
	j	.L7
	.size	float_to_str, .-float_to_str
	.align	1
	.globl	replace_format
	.type	replace_format, @function
replace_format:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lbu	a4,0(a0)
	beq	a4,zero,.L35
	addi	a7,a1,-1
	mv	a3,a0
	mv	a1,a0
	li	t6,0
	li	t1,37
	j	.L23
.L24:
	sb	a4,0(a3)
	mv	a1,a2
	addi	a3,a3,1
.L31:
	lbu	a4,0(a1)
	beq	a4,zero,.L45
.L23:
	sub	a5,a3,a0
	bge	a5,a7,.L45
	addi	a2,a1,1
	mv	a6,a2
	bne	a4,t1,.L24
	lbu	a5,1(a1)
	beq	a5,zero,.L24
	li	t3,65536
	addi	t3,t3,-37
	li	t4,57
	li	t0,104
	li	t5,41
	j	.L25
.L46:
	bleu	a5,t5,.L34
	beq	a4,zero,.L34
.L28:
	lbu	a5,1(a6)
	addi	a6,a6,1
	beq	a5,zero,.L34
.L25:
	addi	a4,a5,-42
	srl	a4,t3,a4
	andi	a4,a4,1
	bleu	a5,t4,.L46
	andi	a4,a5,251
	beq	a4,t0,.L28
	li	a4,102
	bne	a5,a4,.L34
	li	a4,37
	li	a5,115
	sb	a4,0(a3)
	sb	a5,1(a3)
	lbu	a4,1(a6)
	addi	a1,a6,1
	li	t6,1
	addi	a3,a3,2
	bne	a4,zero,.L23
.L45:
	addi	a0,t6,-1
.L22:
	sb	zero,0(a3)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L34:
	sub	t3,a6,a1
	add	t3,a3,t3
	mv	a5,a3
	bleu	a6,a1,.L44
.L32:
	lbu	a4,-1(a2)
	addi	a5,a5,1
	addi	a2,a2,1
	sb	a4,-1(a5)
	bne	a5,t3,.L32
	sub	a1,a3,a1
	add	a3,a6,a1
.L44:
	mv	a1,a6
	j	.L31
.L35:
	mv	a3,a0
	li	a0,-1
	j	.L22
	.size	replace_format, .-replace_format
	.section	.rodata.str1.4
	.align	2
.LC4:
	.string	"PRINTK_FLOAT: format replacement failed\n"
	.text
	.align	1
	.globl	PRINTK_FLOAT
	.type	PRINTK_FLOAT, @function
PRINTK_FLOAT:
	addi	sp,sp,-384
	sw	ra,348(sp)
	sw	s0,344(sp)
	sw	s1,340(sp)
	addi	s0,sp,352
	sw	a1,4(s0)
	sw	a2,8(s0)
	sw	a3,12(s0)
	sw	a4,16(s0)
	sw	a6,24(s0)
	sw	a7,28(s0)
	sw	a5,20(s0)
	mv	s1,a0
	li	a2,128
	li	a1,0
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	addi	a0,s0,-180
	call	memset
	mv	a1,s1
	addi	a0,s0,-180
	li	a2,128
	call	strlcpy
	addi	a0,s0,-180
	li	a1,128
	call	replace_format
	bne	a0,zero,.L70
	sw	s4,328(sp)
	addi	s4,s0,-308
	sw	s7,316(sp)
	li	a2,128
	mv	s7,a0
	li	a1,0
	mv	a0,s4
	sw	s6,320(sp)
	sw	s2,336(sp)
	call	memset
	lbu	a4,-180(s0)
	addi	s6,s0,-340
	sw	zero,-340(s0)
	addi	a5,s0,4
	sw	a5,-344(s0)
	sw	zero,4(s6)
	sw	zero,8(s6)
	sw	zero,12(s6)
	sw	zero,16(s6)
	sw	zero,20(s6)
	sw	zero,24(s6)
	sw	zero,28(s6)
	addi	s1,s0,-180
	li	s2,0
	beq	a4,zero,.L53
	sw	s3,332(sp)
	sw	s5,324(sp)
	sw	s9,308(sp)
	sw	s10,304(sp)
	sw	s8,312(sp)
	li	s3,37
	lbu	a5,1(s1)
	li	s10,115
	li	s9,8
	li	s5,7
	beq	a4,s3,.L71
.L51:
	addi	s1,s1,1
	beq	a5,zero,.L69
.L55:
	mv	a4,a5
	lbu	a5,1(s1)
	bne	a4,s3,.L51
.L71:
	beq	a5,s10,.L72
	beq	a5,zero,.L69
	lw	a5,-344(s0)
	slli	a4,s2,2
	add	a4,s6,a4
	lw	a3,0(a5)
	addi	a5,a5,4
	sw	a5,-344(s0)
	sw	a3,0(a4)
	lbu	a5,2(s1)
	addi	s2,s2,1
	addi	s1,s1,2
.L54:
	beq	a5,zero,.L69
	bne	s2,s9,.L55
.L69:
	lw	s3,332(sp)
	lw	s5,324(sp)
	lw	s8,312(sp)
	lw	s9,308(sp)
	lw	s10,304(sp)
.L53:
	mv	a1,s6
	addi	a0,s0,-180
	call	vprintk
	lw	s2,336(sp)
	lw	s4,328(sp)
	lw	s6,320(sp)
	lw	s7,316(sp)
.L47:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L73
	lw	ra,348(sp)
	lw	s0,344(sp)
	lw	s1,340(sp)
	addi	sp,sp,384
	jr	ra
.L72:
	bgt	s7,s5,.L69
	lw	a5,-344(s0)
	slli	s8,s7,4
	add	s8,s4,s8
	addi	a5,a5,7
	andi	a5,a5,-8
	lw	a0,0(a5)
	lw	a1,4(a5)
	mv	a2,s8
	addi	a5,a5,8
	li	a3,16
	sw	a5,-344(s0)
	call	float_to_str
	slli	a5,s2,2
	add	a5,s6,a5
	sw	s8,0(a5)
	addi	s7,s7,1
	lbu	a5,2(s1)
	addi	s2,s2,1
	addi	s1,s1,2
	j	.L54
.L73:
	sw	s2,336(sp)
	sw	s3,332(sp)
	sw	s4,328(sp)
	sw	s5,324(sp)
	sw	s6,320(sp)
	sw	s7,316(sp)
	sw	s8,312(sp)
	sw	s9,308(sp)
	sw	s10,304(sp)
	call	__stack_chk_fail
.L70:
	lla	a0,.LC4
	call	_printk
	j	.L47
	.size	PRINTK_FLOAT, .-PRINTK_FLOAT
	.globl	CDC_LOG_LEVEL_NAME
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	""
	.align	2
.LC6:
	.string	"VERBOSE"
	.align	2
.LC7:
	.string	"DEBUG  "
	.align	2
.LC8:
	.string	"INFO   "
	.align	2
.LC9:
	.string	"WARNING"
	.align	2
.LC10:
	.string	"ERROR  "
	.globl	CDC_GLOBAL_LOG_LEVEL
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	-400107883
	.word	-1106170357
	.align	3
.LC1:
	.word	0
	.word	1079574528
	.align	3
.LC2:
	.word	0
	.word	1071644672
	.data
	.align	2
	.type	CDC_LOG_LEVEL_NAME, @object
	.size	CDC_LOG_LEVEL_NAME, 28
CDC_LOG_LEVEL_NAME:
	.word	.LC5
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.section	.sdata,"aw"
	.align	2
	.type	CDC_GLOBAL_LOG_LEVEL, @object
	.size	CDC_GLOBAL_LOG_LEVEL, 4
CDC_GLOBAL_LOG_LEVEL:
	.word	3
	.globl	__adddf3
	.globl	__muldf3
	.globl	__ltdf2
	.globl	__subdf3
	.globl	__floatsidf
	.globl	__fixdfsi
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
