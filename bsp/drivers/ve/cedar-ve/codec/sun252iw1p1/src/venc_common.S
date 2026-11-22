	.option nopic
	.text
	.align	1
	.type	CommonCalUniformMadTh, @function
CommonCalUniformMadTh:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a4,119
	mv	a6,a0
	mv	a5,a4
	bgtu	a1,a4,.L2
	mv	a5,a1
.L2:
	li	a4,119
	andi	a1,a5,0xff
	mv	a5,a2
	bleu	a2,a4,.L3
	mv	a5,a4
.L3:
	andi	a2,a5,0xff
	bgtu	a1,a2,.L8
	li	t5,-858992640
	addi	t5,t5,-819
	mv	a4,a1
	li	t3,0
.L5:
	mulhu	a0,a4,t5
	addi	t4,a4,1
	mv	t1,a4
	srli	a0,a0,3
	andi	a7,a0,0xff
	slli	a3,a0,2
	slli	a5,a7,1
	add	a3,a3,a0
	add	a5,a5,a7
	slli	a3,a3,1
	slli	a5,a5,2
	sub	a4,a4,a3
	andi	a4,a4,0xff
	sub	a5,a5,a7
	add	a5,a5,a4
	addi	a5,a5,1176
	slli	a5,a5,2
	add	a5,a6,a5
	lw	a5,0(a5)
	andi	a4,t4,0xff
	add	t3,t3,a5
	bne	a2,t1,.L5
	srli	a5,t3,31
	add	t3,a5,t3
	li	t4,-858992640
	srai	t3,t3,1
	addi	t4,t4,-819
	li	t1,0
	j	.L7
.L6:
	beq	a2,a1,.L4
	mv	a1,a0
.L7:
	mulhu	a3,a1,t4
	addi	a0,a1,1
	andi	a0,a0,0xff
	srli	a3,a3,3
	andi	a7,a3,0xff
	slli	a4,a3,2
	slli	a5,a7,1
	add	a4,a4,a3
	add	a5,a5,a7
	slli	a4,a4,1
	slli	a5,a5,2
	sub	a4,a1,a4
	sub	a5,a5,a7
	andi	a4,a4,0xff
	add	a5,a5,a4
	addi	a5,a5,1176
	slli	a5,a5,2
	add	a5,a6,a5
	lw	a5,0(a5)
	add	t1,t1,a5
	bge	t3,t1,.L6
	li	a0,0
	beq	a1,zero,.L4
	addi	a0,a1,-1
	andi	a0,a0,0xff
.L4:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L8:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,a1
	addi	sp,sp,16
	jr	ra
	.size	CommonCalUniformMadTh, .-CommonCalUniformMadTh
	.align	1
	.type	EntropyPutBits.part.0, @function
EntropyPutBits.part.0:
	lw	a4,12(a3)
	beq	a0,zero,.L43
	lw	a5,8(a3)
	li	a6,3
	sub	a5,a4,a5
	bgt	a5,a6,.L19
.L43:
	lw	a5,16(a3)
.L18:
	andi	a5,a5,7
	li	a6,8
	sub	a5,a6,a5
	beq	a5,a6,.L46
	lbu	a6,0(a4)
	sra	a6,a6,a5
	sb	a6,0(a4)
	lw	a6,12(a3)
	lbu	a4,0(a6)
	sll	a4,a4,a5
	sb	a4,0(a6)
.L26:
	lw	a6,12(a3)
	lb	a4,0(a6)
	bge	a5,a2,.L27
	addi	sp,sp,-16
	sub	a2,a2,a5
	sw	s0,8(sp)
	sra	a7,a1,a2
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a4,a4,a7
	sb	a4,0(a6)
	lw	t1,16(a3)
	lw	a4,12(a3)
	lw	a6,4(a3)
	add	a5,a5,t1
	sll	a7,a7,a2
	sw	a5,16(a3)
	addi	a4,a4,1
	sub	a1,a1,a7
	bgeu	a4,a6,.L47
.L44:
	addi	a5,a5,7
	srli	a5,a5,3
	sw	a4,12(a3)
	sw	a5,20(a3)
	call	EntropyPutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L27:
	sub	a0,a5,a2
	sll	a1,a1,a0
	add	a4,a4,a1
	sb	a4,0(a6)
	lw	a4,16(a3)
	add	a4,a2,a4
	sw	a4,16(a3)
	beq	a5,a2,.L30
	addi	a4,a4,7
	srli	a4,a4,3
	sw	a4,20(a3)
	ret
.L19:
	lbu	a5,-3(a4)
	bne	a5,zero,.L43
	lbu	a5,-2(a4)
	bne	a5,zero,.L43
	lbu	a5,-1(a4)
	bne	a5,zero,.L22
	sb	a0,-1(a4)
	lw	a5,12(a3)
	sb	zero,0(a5)
	lw	a4,12(a3)
	lw	a5,4(a3)
	addi	a4,a4,1
	bgeu	a4,a5,.L45
.L24:
	lw	a5,16(a3)
	sw	a4,12(a3)
	addi	a5,a5,8
	sw	a5,16(a3)
	j	.L18
.L46:
	sb	zero,0(a4)
	j	.L26
.L47:
	lw	a4,0(a3)
	j	.L44
.L22:
	bne	a0,a5,.L43
	sb	a0,0(a4)
	lw	a4,12(a3)
	lw	a5,4(a3)
	addi	a4,a4,1
	bltu	a4,a5,.L24
.L45:
	lw	a4,0(a3)
	j	.L24
.L30:
	lw	a2,12(a3)
	lw	a5,4(a3)
	addi	a2,a2,1
	bleu	a5,a2,.L48
	addi	a5,a4,7
	srli	a5,a5,3
	sw	a5,20(a3)
	sw	a2,12(a3)
	ret
.L48:
	lw	a2,0(a3)
	addi	a5,a4,7
	srli	a5,a5,3
	sw	a5,20(a3)
	sw	a2,12(a3)
	ret
	.size	EntropyPutBits.part.0, .-EntropyPutBits.part.0
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC5:
	.string	"cdc"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: ----------- register of %s base:%p -----------\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: %s%02x:%08x %08x %08x %08x\n"
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: \n\n"
	.text
	.align	1
	.globl	PrintReg
	.type	PrintReg, @function
PrintReg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	addi	s0,sp,64
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a3,3
	mv	s3,a0
	mv	a5,a1
	bleu	a4,a3,.L56
.L50:
	li	a6,0
	li	s2,3
	li	s1,256
.L52:
	bleu	a4,s2,.L57
.L51:
	addi	a6,a6,16
	bne	a6,s1,.L52
	li	a5,3
	bleu	a4,a5,.L58
.L49:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	addi	sp,sp,64
	jr	ra
.L56:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	mv	a6,a0
	li	a4,101
	lla	a3,.LANCHOR0
	lla	a2,.LC5
	lla	a0,.LC6
	sw	a5,-36(s0)
	call	_printk
	lw	a4,0(s4)
	lw	a5,-36(s0)
	j	.L50
.L58:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,107
	lla	a3,.LANCHOR0
	lla	a2,.LC5
	lla	a0,.LC8
	call	_printk
	j	.L49
.L57:
	add	a4,s3,a6
	lw	a3,12(a4)
	lw	a7,0(a4)
	lla	a2,CDC_LOG_LEVEL_NAME
	sw	a3,8(sp)
	lw	a3,8(a4)
	lw	a1,12(a2)
	lla	a0,.LC7
	sw	a3,4(sp)
	lw	a4,4(a4)
	lla	a3,.LANCHOR0
	lla	a2,.LC5
	sw	a4,0(sp)
	li	a4,104
	sw	a6,-40(s0)
	sw	a5,-36(s0)
	call	_printk
	lw	a4,0(s4)
	lw	a6,-40(s0)
	lw	a5,-36(s0)
	j	.L51
	.size	PrintReg, .-PrintReg
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC10:
	.string	"time[%d] = %lld"
	.align	2
.LC11:
	.string	"\n"
	.align	2
.LC12:
	.string	"avr = %lld, max = %lld, min = %lld, cur = %lld"
	.text
	.align	1
	.globl	updateIFrameHwTime
	.type	updateIFrameHwTime, @function
updateIFrameHwTime:
	or	a5,a1,a2
	beq	a5,zero,.L80
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	sw	ra,92(sp)
	sw	s7,60(sp)
	addi	s0,sp,96
	lw	a4,0(a0)
	lla	a6,CDC_GLOBAL_LOG_LEVEL
	mv	t3,a1
	addi	a5,a4,1
	srai	a3,a5,31
	srli	a3,a3,29
	slli	a4,a4,3
	add	a5,a5,a3
	add	a4,a0,a4
	andi	a5,a5,7
	sw	a1,8(a4)
	sw	a2,12(a4)
	sub	a5,a5,a3
	sw	a5,0(a0)
	lw	s7,0(a6)
	mv	t1,a2
	mv	s4,a0
	addi	s1,a0,8
	li	s2,0
	li	s8,0
	li	s3,0
	li	s9,0
	li	a7,0
	li	s5,0
	li	t4,0
	li	s6,0
	li	s11,2
	li	s10,8
.L70:
	bleu	s7,s11,.L84
.L62:
	lw	a4,0(s1)
	lw	a5,4(s1)
	or	a3,a4,a5
	beq	a3,zero,.L63
	bgt	s5,a5,.L73
	bne	s5,a5,.L74
	bleu	a7,a4,.L74
.L73:
	mv	a7,a4
	mv	s5,a5
.L65:
	bgt	a5,s6,.L69
	beq	a5,s6,.L85
.L68:
	add	a4,s3,a4
	sltu	a3,a4,s3
	add	a5,s9,a5
	mv	s3,a4
	add	s9,a3,a5
	addi	s8,s8,1
.L63:
	addi	s2,s2,1
	addi	s1,s1,8
	bne	s2,s10,.L70
	sw	t4,80(s4)
	sw	s6,84(s4)
	sw	a7,72(s4)
	sw	s5,76(s4)
	mv	a0,s3
	mv	a1,s9
	mv	a2,s8
	srai	a3,s8,31
	sw	t1,-72(s0)
	sw	t3,-68(s0)
	call	__divdi3
	sw	a0,88(s4)
	sw	a1,92(s4)
	li	a5,2
	bleu	s7,a5,.L86
.L59:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	lw	s11,44(sp)
	addi	sp,sp,96
	jr	ra
.L74:
	or	a3,a7,s5
	bne	a3,zero,.L65
	mv	a7,a4
	mv	s5,a5
	j	.L65
.L85:
	bleu	a4,t4,.L68
.L69:
	mv	t4,a4
	mv	s6,a5
	j	.L68
.L80:
	ret
.L84:
	sw	t1,-80(s0)
	sw	t3,-76(s0)
	sw	a7,-72(s0)
	sw	t4,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,124
	lla	a3,.LANCHOR0+12
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a2,0(s1)
	lw	a3,4(s1)
	mv	a1,s2
	lla	a0,.LC10
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lla	a6,CDC_GLOBAL_LOG_LEVEL
	lw	s7,0(a6)
	lw	t1,-80(s0)
	lw	t3,-76(s0)
	lw	a7,-72(s0)
	lw	t4,-68(s0)
	j	.L62
.L86:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,140
	lla	a3,.LANCHOR0+12
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	t3,-68(s0)
	lw	t1,-72(s0)
	lw	a6,72(s4)
	lw	a7,76(s4)
	lw	a4,80(s4)
	lw	a5,84(s4)
	lw	a2,88(s4)
	lw	a3,92(s4)
	lla	a0,.LC12
	sw	t3,0(sp)
	sw	t1,4(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L59
	.size	updateIFrameHwTime, .-updateIFrameHwTime
	.align	1
	.globl	updatePFrameHwTime
	.type	updatePFrameHwTime, @function
updatePFrameHwTime:
	or	a5,a1,a2
	beq	a5,zero,.L108
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	sw	ra,92(sp)
	addi	s0,sp,96
	lw	a4,0(a0)
	lla	t4,CDC_GLOBAL_LOG_LEVEL
	mv	t3,a1
	addi	a5,a4,1
	srai	a3,a5,31
	srli	a3,a3,27
	slli	a4,a4,3
	add	a5,a5,a3
	add	a4,a0,a4
	andi	a5,a5,31
	sw	a1,8(a4)
	sw	a2,12(a4)
	sub	a5,a5,a3
	sw	a5,0(a0)
	lw	s6,0(t4)
	mv	t1,a2
	mv	s11,a0
	addi	s1,a0,8
	li	s2,0
	li	s7,0
	li	s3,0
	li	s8,0
	li	a6,0
	li	s4,0
	li	a7,0
	li	s5,0
	li	s10,2
	li	s9,32
.L98:
	bleu	s6,s10,.L111
.L90:
	lw	a4,0(s1)
	lw	a5,4(s1)
	or	a3,a4,a5
	beq	a3,zero,.L91
	bgt	s4,a5,.L101
	bne	s4,a5,.L102
	bgtu	a6,a4,.L101
.L102:
	or	a3,a6,s4
	bne	a3,zero,.L93
.L101:
	mv	a6,a4
	mv	s4,a5
.L93:
	bgt	a5,s5,.L97
	beq	a5,s5,.L112
.L96:
	add	a4,s3,a4
	sltu	a3,a4,s3
	add	a5,s8,a5
	mv	s3,a4
	add	s8,a3,a5
	addi	s7,s7,1
.L91:
	addi	s2,s2,1
	addi	s1,s1,8
	bne	s2,s9,.L98
	sw	a7,272(s11)
	sw	s5,276(s11)
	sw	a6,264(s11)
	sw	s4,268(s11)
	mv	a0,s3
	mv	a1,s8
	mv	a2,s7
	srai	a3,s7,31
	sw	t1,-72(s0)
	sw	t3,-68(s0)
	call	__divdi3
	sw	a0,280(s11)
	sw	a1,284(s11)
	li	a5,2
	bleu	s6,a5,.L113
.L87:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	lw	s11,44(sp)
	addi	sp,sp,96
	jr	ra
.L112:
	bleu	a4,a7,.L96
.L97:
	mv	a7,a4
	mv	s5,a5
	j	.L96
.L108:
	ret
.L113:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,174
	lla	a3,.LANCHOR0+32
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	t3,-68(s0)
	lw	t1,-72(s0)
	lw	a6,264(s11)
	lw	a7,268(s11)
	lw	a4,272(s11)
	lw	a5,276(s11)
	lw	a2,280(s11)
	lw	a3,284(s11)
	lla	a0,.LC12
	sw	t3,0(sp)
	sw	t1,4(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L87
.L111:
	sw	t1,-80(s0)
	sw	t3,-76(s0)
	sw	a6,-72(s0)
	sw	a7,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,158
	lla	a3,.LANCHOR0+32
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a2,0(s1)
	lw	a3,4(s1)
	mv	a1,s2
	lla	a0,.LC10
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lla	t4,CDC_GLOBAL_LOG_LEVEL
	lw	s6,0(t4)
	lw	t1,-80(s0)
	lw	t3,-76(s0)
	lw	a6,-72(s0)
	lw	a7,-68(s0)
	j	.L90
	.size	updatePFrameHwTime, .-updatePFrameHwTime
	.align	1
	.globl	checkRegConfIsNull
	.type	checkRegConfIsNull, @function
checkRegConfIsNull:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L116
	li	a4,15
	mv	a5,a0
	li	a0,1
	bgtu	a1,a4,.L122
.L114:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L122:
	lw	a4,0(a5)
	li	a0,0
	bne	a4,zero,.L114
	lw	a4,4(a5)
	bne	a4,zero,.L114
	lw	a4,8(a5)
	bne	a4,zero,.L114
	lw	a0,12(a5)
	seqz	a0,a0
	j	.L114
.L116:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,1
	addi	sp,sp,16
	jr	ra
	.size	checkRegConfIsNull, .-checkRegConfIsNull
	.align	1
	.globl	EntropyCheckReplaceFlag
	.type	EntropyCheckReplaceFlag, @function
EntropyCheckReplaceFlag:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a5,3
	bleu	a2,a5,.L123
	addi	a4,a1,-3
	add	a4,a4,a2
.L126:
	lbu	a5,0(a1)
	bne	a5,zero,.L125
	lbu	a5,1(a1)
	bne	a5,zero,.L125
	lbu	a5,2(a1)
	bne	a5,zero,.L125
	sb	a0,2(a1)
.L125:
	addi	a1,a1,1
	bne	a1,a4,.L126
.L123:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	EntropyCheckReplaceFlag, .-EntropyCheckReplaceFlag
	.align	1
	.globl	EntropyCopyData
	.type	EntropyCopyData, @function
EntropyCopyData:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a4,12(a2)
	lw	a3,4(a2)
	mv	s1,a2
	add	a5,a4,a1
	mv	s2,a1
	mv	s3,a0
	bleu	a3,a5,.L130
	mv	a1,a0
	mv	a2,s2
	mv	a0,a4
	call	memcpy
	lw	a2,12(s1)
	add	a2,a2,s2
.L131:
	lw	a5,20(s1)
	sw	a2,12(s1)
	add	s2,s2,a5
	slli	a5,s2,3
	sw	s2,20(s1)
	sw	a5,16(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L130:
	sw	s5,4(sp)
	sub	s5,a3,a4
	mv	a2,s5
	mv	a0,a4
	mv	a1,s3
	sw	s4,8(sp)
	sub	s4,a5,a3
	call	memcpy
	lw	a0,0(s1)
	mv	a2,s4
	add	a1,s3,s5
	call	memcpy
	lw	a2,0(s1)
	lw	s5,4(sp)
	add	a2,a2,s4
	lw	s4,8(sp)
	j	.L131
	.size	EntropyCopyData, .-EntropyCopyData
	.align	1
	.globl	EntropyPutByte
	.type	EntropyPutByte, @function
EntropyPutByte:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,12(a2)
	beq	a0,zero,.L134
	lw	a4,8(a2)
	li	a3,3
	sub	a4,a5,a4
	bgt	a4,a3,.L146
.L134:
	sb	a1,0(a5)
	lw	a5,12(a2)
	lw	a4,4(a2)
	addi	a5,a5,1
	bltu	a5,a4,.L138
	lw	a5,0(a2)
.L138:
	lw	a4,20(a2)
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	a5,12(a2)
	addi	a5,a4,1
	slli	a4,a5,3
	sw	a5,20(a2)
	sw	a4,16(a2)
	addi	sp,sp,16
	jr	ra
.L146:
	lbu	a4,-3(a5)
	bne	a4,zero,.L134
	lbu	a4,-2(a5)
	bne	a4,zero,.L134
	lbu	a4,-1(a5)
	bne	a4,zero,.L135
	sb	a0,-1(a5)
	lw	a5,12(a2)
	sb	zero,0(a5)
	lw	a5,12(a2)
	lw	a4,4(a2)
	addi	a5,a5,1
	bgeu	a5,a4,.L145
.L137:
	sw	a5,12(a2)
	j	.L134
.L135:
	bne	a4,a0,.L134
	sb	a4,0(a5)
	lw	a5,12(a2)
	lw	a4,4(a2)
	addi	a5,a5,1
	bltu	a5,a4,.L137
.L145:
	lw	a5,0(a2)
	sw	a5,12(a2)
	j	.L134
	.size	EntropyPutByte, .-EntropyPutByte
	.align	1
	.globl	EntropyPutBits
	.type	EntropyPutBits, @function
EntropyPutBits:
	beq	a2,zero,.L153
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	EntropyPutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L153:
	ret
	.size	EntropyPutBits, .-EntropyPutBits
	.align	1
	.globl	EntropyVlcUE
	.type	EntropyVlcUE, @function
EntropyVlcUE:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	addi	a0,a0,1
	srli	a5,a0,1
	mv	a3,a1
	beq	a5,zero,.L159
	li	a2,0
.L158:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L158
	slli	a2,a2,1
	mv	a1,a0
	addi	a2,a2,1
	li	a0,1
	call	EntropyPutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L159:
	mv	a1,a0
	li	a2,1
	li	a0,1
	call	EntropyPutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	EntropyVlcUE, .-EntropyVlcUE
	.align	1
	.globl	EntropyVlcSE
	.type	EntropyVlcSE, @function
EntropyVlcSE:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a3,a1
	slli	a1,a0,1
	ble	a0,zero,.L171
.L165:
	li	a2,0
.L166:
	srli	a0,a0,1
	addi	a2,a2,1
	bne	a0,zero,.L166
	slli	a2,a2,1
	addi	a2,a2,1
	li	a0,1
	call	EntropyPutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L171:
	neg	a5,a0
	slli	a4,a5,1
	srli	a0,a4,1
	beq	a4,zero,.L167
	addi	a1,a4,1
	j	.L165
.L167:
	li	a2,1
	mv	a1,a2
	li	a0,1
	call	EntropyPutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	EntropyVlcSE, .-EntropyVlcSE
	.align	1
	.globl	EntropyTrailingBits
	.type	EntropyTrailingBits, @function
EntropyTrailingBits:
	addi	sp,sp,-32
	li	a2,1
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	mv	a3,a0
	mv	a1,a2
	mv	a0,a2
	call	EntropyPutBits.part.0
	lw	s3,16(s1)
	li	a5,8
	andi	s2,s3,7
	sub	s2,a5,s2
	beq	s2,a5,.L173
	mv	a3,s1
	mv	a2,s2
	li	a1,0
	li	a0,1
	call	EntropyPutBits.part.0
	add	s3,s3,s2
.L173:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.size	EntropyTrailingBits, .-EntropyTrailingBits
	.section	.rodata.str1.4
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: EntropySeek: seek_len:%d, max_len:%d, can not seek!\n"
	.text
	.align	1
	.globl	EntropySeek
	.type	EntropySeek, @function
EntropySeek:
	lw	a5,20(a2)
	mv	a6,a1
	add	a5,a0,a5
	blt	a5,zero,.L176
	bgt	a5,a1,.L176
	lw	a3,12(a2)
	lw	a1,4(a2)
	lw	a6,0(a2)
	add	a4,a3,a0
	bltu	a4,a1,.L179
	sub	a4,a4,a1
	add	a4,a6,a4
.L180:
	slli	a3,a5,3
	sw	a4,12(a2)
	sw	a5,20(a2)
	sw	a3,16(a2)
	ret
.L176:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L185
	ret
.L179:
	bgeu	a4,a6,.L180
	sub	a3,a3,a0
	sub	a3,a3,a6
	add	a4,a1,a3
	slli	a3,a5,3
	sw	a4,12(a2)
	sw	a5,20(a2)
	sw	a3,16(a2)
	ret
.L185:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+52
	li	a4,404
	lla	a2,.LC5
	lla	a0,.LC13
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	EntropySeek, .-EntropySeek
	.align	1
	.globl	Str2Hex
	.type	Str2Hex, @function
Str2Hex:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L193
	mv	a2,a0
	li	a0,0
	beq	a1,zero,.L186
	li	a5,8
	bgtu	a1,a5,.L198
.L188:
	addi	a1,a1,-1
	slli	a5,a1,2
	li	a0,0
	li	t1,9
	li	t3,5
	li	a7,-4
	j	.L192
.L199:
	add	a0,a0,a6
.L190:
	addi	a5,a5,-4
	addi	a2,a2,1
	beq	a5,a7,.L186
.L192:
	lbu	a4,0(a2)
	addi	a3,a4,-48
	slli	a6,a3,24
	srai	a6,a6,24
	addi	a1,a4,-65
	andi	a3,a3,0xff
	sll	a6,a6,a5
	andi	a1,a1,0xff
	bleu	a3,t1,.L199
	addi	a3,a4,-55
	slli	a3,a3,24
	srai	a3,a3,24
	addi	a6,a4,-97
	andi	a6,a6,0xff
	sll	a3,a3,a5
	bgtu	a1,t3,.L191
	addi	a5,a5,-4
	add	a0,a0,a3
	addi	a2,a2,1
	bne	a5,a7,.L192
.L186:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L191:
	addi	a4,a4,-87
	slli	a4,a4,24
	srai	a4,a4,24
	bgtu	a6,t3,.L190
	sll	a4,a4,a5
	add	a0,a0,a4
	j	.L190
.L198:
	mv	a1,a5
	j	.L188
.L193:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	Str2Hex, .-Str2Hex
	.section	.rodata.str1.4
	.align	2
.LC14:
	.string	"4%x"
	.align	2
.LC15:
	.string	"89ab"
	.align	2
.LC16:
	.string	"%c%x"
	.align	2
.LC17:
	.string	"%02x"
	.text
	.align	1
	.globl	GetStrUuid
	.type	GetStrUuid, @function
GetStrUuid:
	addi	sp,sp,-48
	sw	s5,20(sp)
	li	s5,-2004316160
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	mv	s2,a0
	addi	s5,s5,-1911
	li	s3,0
	li	s7,6
	li	s6,8
	li	s9,680
	li	s8,16
.L208:
	call	get_random_number
	mv	s1,a0
	lla	a1,.LC14
	mv	a0,s2
	srai	a4,s1,31
	addi	s4,s2,2
	bne	s3,s7,.L204
	mulh	a5,s1,s5
	li	s3,7
	add	a5,a5,s1
	srai	a5,a5,3
	sub	a5,a5,a4
	slli	a2,a5,4
	sub	a2,a2,a5
	sub	a2,s1,a2
	call	sprintf
	call	get_random_number
	addi	a5,s2,4
	mv	s1,a0
	mv	s2,s4
	mv	s4,a5
.L204:
	beq	s3,s6,.L202
	mv	a2,s1
	lla	a1,.LC17
	mv	a0,s2
	call	sprintf
	srl	a5,s9,s3
	andi	a5,a5,1
	li	a4,45
	beq	a5,zero,.L209
	sb	a4,2(s2)
	addi	s2,s2,3
.L206:
	addi	s3,s3,1
	bne	s3,s8,.L208
	sb	zero,0(s2)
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
.L202:
	call	get_random_number
	mulh	a5,s1,s5
	lla	a3,.LC15
	srai	a4,s1,31
	andi	a0,a0,3
	add	a0,a0,a3
	lbu	a2,0(a0)
	lla	a1,.LC16
	mv	a0,s2
	li	s3,9
	mv	s2,s4
	add	a5,a5,s1
	srai	a5,a5,3
	sub	a5,a5,a4
	slli	a3,a5,4
	sub	a3,a3,a5
	sub	a3,s1,a3
	call	sprintf
	j	.L208
.L209:
	mv	s2,s4
	j	.L206
	.size	GetStrUuid, .-GetStrUuid
	.align	1
	.globl	GetHexUuid
	.type	GetHexUuid, @function
GetHexUuid:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	addi	t3,a1,16
	li	a2,9
	li	a7,5
	li	t1,45
.L222:
	beq	a0,zero,.L223
	lbu	a4,0(a0)
	addi	a5,a4,-48
	andi	a3,a5,0xff
	bleu	a3,a2,.L214
	addi	a5,a4,-65
	andi	a5,a5,0xff
	bleu	a5,a7,.L215
	addi	a3,a4,-97
	andi	a3,a3,0xff
	li	a5,0
	bgtu	a3,a7,.L216
	addi	a5,a4,-87
	slli	a5,a5,24
	srai	a5,a5,24
	slli	a5,a5,4
.L216:
	lbu	a4,1(a0)
	addi	a3,a4,-48
	andi	a6,a3,0xff
	bleu	a6,a2,.L217
	addi	a3,a4,-65
	andi	a3,a3,0xff
	bleu	a3,a7,.L218
	addi	a3,a4,-97
	andi	a3,a3,0xff
	bgtu	a3,a7,.L219
	addi	a4,a4,-87
	slli	a4,a4,24
	srai	a4,a4,24
	add	a5,a5,a4
.L219:
	andi	a5,a5,0xff
.L213:
	sb	a5,0(a1)
	lbu	a5,2(a0)
	beq	a5,t1,.L220
	addi	a0,a0,2
.L221:
	addi	a1,a1,1
	bne	t3,a1,.L222
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L217:
	slli	a3,a3,24
	srai	a3,a3,24
	add	a5,a5,a3
	j	.L219
.L214:
	slli	a5,a5,24
	srai	a5,a5,24
	slli	a5,a5,4
	j	.L216
.L220:
	addi	a0,a0,3
	j	.L221
.L218:
	addi	a4,a4,-55
	slli	a4,a4,24
	srai	a4,a4,24
	add	a5,a5,a4
	j	.L219
.L215:
	addi	a4,a4,-55
	slli	a4,a4,24
	srai	a4,a4,24
	slli	a5,a4,4
	j	.L216
.L223:
	li	a5,0
	j	.L213
	.size	GetHexUuid, .-GetHexUuid
	.align	1
	.globl	vcuUtil_ReleaseFrameRegBuf
	.type	vcuUtil_ReleaseFrameRegBuf, @function
vcuUtil_ReleaseFrameRegBuf:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a5,60(a0)
	mv	s1,a0
	mv	s2,a1
	mv	s3,a2
	mv	s4,a3
	beq	a5,zero,.L228
	mv	a1,a5
	mv	a0,s2
	call	__EncAdapterMemPfree
	sw	zero,60(s1)
	sw	zero,68(s1)
	sw	zero,84(s1)
.L228:
	lw	a1,64(s1)
	beq	a1,zero,.L229
	mv	a3,s4
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
	sw	zero,64(s1)
	sw	zero,72(s1)
.L229:
	sw	zero,84(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.size	vcuUtil_ReleaseFrameRegBuf, .-vcuUtil_ReleaseFrameRegBuf
	.section	.rodata.str1.4
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: bHadSramParamFlag = %d, nSramParamSize = %d\n"
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: \033[40;31mpInputFrameRegBufVirAddr malloc failed!\033[0m\n"
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: \033[40;31mMUTEX_INIT failed.\033[0m\n"
	.text
	.align	1
	.globl	vcuUtil_CreatFrameRegBuf
	.type	vcuUtil_CreatFrameRegBuf, @function
vcuUtil_CreatFrameRegBuf:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s8,8(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s7,12(sp)
	addi	s0,sp,48
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s8)
	li	a5,3
	mv	s2,a0
	mv	s4,a1
	mv	s5,a2
	mv	s6,a3
	bleu	a4,a5,.L253
.L238:
	lw	a4,12(s2)
	li	s3,4096
	li	a5,1
	addi	s3,s3,192
	bne	a4,a5,.L239
	lw	s3,16(s2)
	li	a5,4096
	addi	a5,a5,263
	slli	s3,s3,1
	add	s3,s3,a5
	andi	s3,s3,-64
.L239:
	sw	s3,84(s2)
	addi	s1,s2,60
	addi	s7,s2,68
.L243:
	lw	a5,0(s1)
	beq	a5,zero,.L254
.L240:
	addi	s1,s1,4
	bne	s1,s7,.L243
	addi	a0,s2,100
	call	kernel_mutex_init
	bne	a0,zero,.L255
.L244:
	li	a0,0
.L237:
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
.L255:
	lw	a4,0(s8)
	li	a5,6
	bgtu	a4,a5,.L244
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,597
	lla	a3,.LANCHOR0+64
	lla	a2,.LC5
	lla	a0,.LC20
	call	_printk
	j	.L244
.L254:
	mv	a2,s5
	mv	a1,s3
	mv	a3,s6
	mv	a0,s4
	sw	s9,4(sp)
	call	__EncAdapterMemNoCachePalloc
	mv	a2,s3
	li	a1,0
	mv	s9,a0
	beq	a0,zero,.L256
	call	memset
	mv	a1,s9
	mv	a2,s3
	mv	a0,s4
	li	a3,4
	call	__EncAdapterMemFlushCache
	mv	a1,s9
	mv	a0,s4
	call	__EncAdapterMemGetPhysicAddress
	sw	a0,8(s1)
	sw	s9,0(s1)
	lw	s9,4(sp)
	j	.L240
.L256:
	lw	a4,0(s8)
	li	a5,6
	bleu	a4,a5,.L257
.L242:
	lw	s9,4(sp)
	li	a0,-1
	j	.L237
.L253:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a6,16(a0)
	lw	a5,12(a0)
	li	a4,549
	lla	a3,.LANCHOR0+64
	lla	a2,.LC5
	lla	a0,.LC18
	call	_printk
	j	.L238
.L257:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,580
	lla	a3,.LANCHOR0+64
	lla	a2,.LC5
	lla	a0,.LC19
	call	_printk
	j	.L242
	.size	vcuUtil_CreatFrameRegBuf, .-vcuUtil_CreatFrameRegBuf
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"not implement now"
	.text
	.align	1
	.globl	vcuUtil_InitFrameRegBuf
	.type	vcuUtil_InitFrameRegBuf, @function
vcuUtil_InitFrameRegBuf:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L264
	ret
.L264:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,605
	lla	a3,.LANCHOR0+92
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lla	a0,.LC21
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	vcuUtil_InitFrameRegBuf, .-vcuUtil_InitFrameRegBuf
	.align	1
	.globl	vcuUtil_WriteEncppSramVal
	.type	vcuUtil_WriteEncppSramVal, @function
vcuUtil_WriteEncppSramVal:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L271
	ret
.L271:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,621
	lla	a3,.LANCHOR0+116
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lla	a0,.LC21
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	vcuUtil_WriteEncppSramVal, .-vcuUtil_WriteEncppSramVal
	.section	.rodata.str1.4
	.align	2
.LC22:
	.string	"**pSrcEncppRegBuf = %p, pSrcEncoderRegBuf = %p, pDstRegBuf = %p"
	.align	2
.LC23:
	.string	"top_reg00_value map = 0x%x->0x%x"
	.align	2
.LC24:
	.string	"02-bHadSramParamFlag = %d, nSramParamSize = %d"
	.align	2
.LC25:
	.string	"vaule of h265_reg_start_triger_0x18: 0x%x"
	.text
	.align	1
	.globl	vcuUtil_transformFrameRegInfoH265
	.type	vcuUtil_transformFrameRegInfoH265, @function
vcuUtil_transformFrameRegInfoH265:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s8,8(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s9,4(sp)
	sw	s10,0(sp)
	addi	s0,sp,48
	lw	a5,88(a0)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	slli	a5,a5,2
	add	a5,a0,a5
	li	s8,2
	lw	s6,60(a5)
	lw	s7,1284(a1)
	lw	s1,1300(a1)
	mv	s2,a0
	mv	s3,a1
	mv	s5,a2
	bleu	a4,s8,.L311
.L274:
	li	a2,29421568
	mv	a4,a2
	li	a3,196608
	li	a5,65536
	addi	a2,a2,-768
	addi	a3,a3,7
	addi	a4,a4,-2048
	addi	a5,a5,199
	sw	a2,0(s6)
	sw	a3,4(s6)
	sw	a4,8(s6)
	sw	a5,12(s6)
	lw	a5,8(s2)
	li	a3,29421568
	mv	a4,a3
	snez	a5,a5
	slli	a5,a5,1
	addi	a3,a3,-1924
	addi	a4,a4,-1904
	sw	a5,20(s6)
	sw	a3,16(s6)
	sw	a4,24(s6)
	lw	a4,1168(s3)
	li	a5,29421568
	addi	a5,a5,-1900
	sw	a4,28(s6)
	sw	a5,32(s6)
	lw	a1,1172(s3)
	li	a5,29421568
	li	a4,29421568
	addi	a4,a4,-1256
	mv	a2,a5
	li	a3,196608
	sw	a1,36(s6)
	sw	a4,40(s6)
	sw	a3,44(s6)
	addi	a5,a5,-1536
	addi	a2,a2,-1280
	addi	a4,s6,52
	li	a1,-29421568
.L276:
	add	a3,s7,a5
	sw	a5,-4(a4)
	add	a3,a1,a3
	lw	a3,1536(a3)
	addi	a5,a5,4
	addi	a4,a4,8
	sw	a3,-8(a4)
	bne	a5,a2,.L276
	li	a5,29421568
	addi	a5,a5,-1312
	sw	a5,560(s6)
	lw	a5,256(s7)
	li	a3,29421568
	addi	s7,s7,260
	sw	a5,564(s6)
	addi	a3,a3,-1308
	addi	a5,s6,568
	addi	a2,s6,696
.L277:
	sw	a3,0(a5)
	lw	a4,0(s7)
	addi	a5,a5,8
	addi	s7,s7,4
	sw	a4,-4(a5)
	bne	a2,a5,.L277
	lw	a5,136(s2)
	li	s7,174
	beq	a5,zero,.L278
	li	a5,29421568
	addi	a5,a5,-1312
	sw	a5,696(s6)
	lw	a5,132(s2)
	sw	a5,700(s6)
	lw	a5,140(s2)
	ble	a5,zero,.L298
	li	a1,29421568
	addi	a1,a1,-1308
	addi	a5,s6,704
	addi	a3,s2,144
	li	s7,176
	li	a4,0
.L279:
	sw	a1,0(a5)
	lw	a2,0(a3)
	addi	a4,a4,1
	addi	s7,s7,2
	sw	a2,4(a5)
	lw	a2,140(s2)
	addi	a5,a5,8
	addi	a3,a3,4
	bgt	a2,a4,.L279
.L278:
	mv	a1,s3
	li	a2,0
	slli	a3,s7,2
	lla	a0,.L288
	li	a6,58
.L280:
	addi	a4,a3,4
	addi	a5,a2,-6
	add	a4,s6,a4
	add	s8,s6,a3
	bgtu	a5,a6,.L286
	slli	a5,a5,2
	add	a5,a0,a5
	lw	a5,0(a5)
	add	a5,a0,a5
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L288:
	.word	.L282-.L288
	.word	.L286-.L288
	.word	.L282-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L281-.L288
	.word	.L283-.L288
	.word	.L285-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L282-.L288
	.word	.L282-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L286-.L288
	.word	.L287-.L288
	.text
.L286:
	li	a5,29421568
	addi	a5,a5,-1280
	sub	a5,a5,s3
	add	a5,a5,a1
	sw	a5,0(s8)
	lw	a5,0(a1)
.L284:
	addi	s7,s7,2
	sw	a5,0(a4)
	slli	a3,s7,2
.L282:
	addi	a2,a2,1
	addi	a1,a1,4
	j	.L280
.L287:
	li	a1,29421568
	addi	a1,a1,-1280
	sub	a1,a1,s3
	mv	s9,s8
	addi	a4,s3,256
	addi	a5,s3,512
	mv	a6,s8
.L289:
	add	a2,a1,a4
	sw	a2,0(a6)
	lw	a2,0(a4)
	addi	a4,a4,4
	addi	a6,a6,8
	sw	a2,-4(a6)
	bne	a5,a4,.L289
	li	a2,29421568
	addi	a4,a3,512
	addi	a2,a2,-768
	add	a4,s6,a4
	sub	a2,a2,s3
	addi	a1,s3,768
.L290:
	add	a3,a2,a5
	sw	a3,0(a4)
	lw	a3,0(a5)
	addi	a5,a5,4
	addi	a4,a4,8
	sw	a3,-4(a4)
	bne	a1,a5,.L290
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L312
.L291:
	lw	a4,12(s2)
	li	a5,1
	addi	s10,s7,256
	beq	a4,a5,.L313
.L293:
	addi	a5,s10,1
	slli	a5,a5,2
	add	s6,s6,a5
	li	a2,29421568
	mv	a4,s6
	addi	a2,a2,912
	li	a5,29421568
	li	a1,-29421568
.L295:
	add	a3,s1,a5
	sw	a5,-4(a4)
	add	a3,a1,a3
	lw	a3,0(a3)
	addi	a5,a5,4
	addi	a4,a4,8
	sw	a3,-8(a4)
	bne	a5,a2,.L295
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L314
.L296:
	li	a5,29421568
	addi	a5,a5,-1256
	sw	a5,1820(s6)
	lw	a5,24(s3)
	mv	a0,s5
	li	a3,4
	ori	a5,a5,8
	sw	a5,1824(s6)
	lw	a5,88(s2)
	lw	a2,84(s2)
	addi	s10,s10,458
	slli	a5,a5,2
	add	a5,s2,a5
	lw	a1,60(a5)
	call	__EncAdapterMemFlushCache
	lbu	a4,40(s2)
	lw	a5,88(s2)
	addi	a3,s2,68
	andi	a4,a4,-4
	ori	a4,a4,3
	slli	a5,a5,2
	sw	zero,28(s2)
	sw	s10,36(s2)
	sw	zero,56(s2)
	sw	a3,32(s2)
	sb	a4,40(s2)
	add	s2,s2,a5
	sw	s10,76(s2)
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
	li	a0,0
	addi	sp,sp,48
	jr	ra
.L281:
	li	a5,29421568
	addi	a5,a5,-1144
	sw	a5,0(s8)
	lw	a5,136(s3)
	j	.L284
.L285:
	li	a5,29421568
	addi	a5,a5,-1148
	sw	a5,0(s8)
	lw	a5,132(s3)
	j	.L284
.L283:
	li	a5,29421568
	addi	a5,a5,-1152
	sw	a5,0(s8)
	lw	a5,128(s3)
	j	.L284
.L313:
	li	a4,29421568
	mv	a5,a4
	addi	a5,a5,-1056
	addi	a4,a4,-1256
	li	a3,65536
	sw	zero,1036(s8)
	sw	a4,1024(s8)
	sw	a5,1032(s8)
	sw	a3,1028(s8)
	lw	a5,16(s2)
	addi	s10,s7,260
	srli	a5,a5,2
	beq	a5,zero,.L293
	li	a2,29421568
	addi	a2,a2,-1052
	li	a5,0
.L294:
	sw	a2,1040(s9)
	lw	a4,20(s2)
	slli	a3,a5,2
	addi	a5,a5,1
	add	a4,a4,a3
	lw	a4,0(a4)
	addi	s10,s10,2
	addi	s9,s9,8
	sw	a4,1036(s9)
	lw	a4,16(s2)
	srli	a4,a4,2
	bgtu	a4,a5,.L294
	j	.L293
.L298:
	li	s7,176
	j	.L278
.L312:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,827
	lla	a3,.LANCHOR0+144
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a2,16(s2)
	lw	a1,12(s2)
	lla	a0,.LC24
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L291
.L314:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	lw	s1,24(s3)
	li	a4,862
	lla	a3,.LANCHOR0+144
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	andi	a1,s1,-16
	ori	a1,a1,8
	lla	a0,.LC25
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L296
.L311:
	lla	s9,CDC_LOG_LEVEL_NAME
	lw	a1,8(s9)
	li	a4,659
	lla	a3,.LANCHOR0+144
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	mv	a3,s6
	mv	a2,s3
	mv	a1,s7
	lla	a0,.LC22
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s8,.L274
	lw	a1,8(s9)
	li	a4,706
	lla	a3,.LANCHOR0+144
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	li	a2,196608
	li	a1,29421568
	addi	a2,a2,7
	addi	a1,a1,-768
	lla	a0,.LC23
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L274
	.size	vcuUtil_transformFrameRegInfoH265, .-vcuUtil_transformFrameRegInfoH265
	.section	.rodata.str1.4
	.align	2
.LC26:
	.string	"vaule of enc_reg_start_triger_0x18: 0x%x"
	.text
	.align	1
	.globl	vcuUtil_transformFrameRegInfoH264
	.type	vcuUtil_transformFrameRegInfoH264, @function
vcuUtil_transformFrameRegInfoH264:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s8,8(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s9,4(sp)
	sw	s10,0(sp)
	addi	s0,sp,48
	lw	a5,88(a0)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	slli	a5,a5,2
	add	a5,a0,a5
	li	s8,2
	lw	s6,60(a5)
	lw	s7,1284(a1)
	lw	s1,1300(a1)
	mv	s2,a0
	mv	s3,a1
	mv	s5,a2
	bleu	a4,s8,.L354
.L317:
	li	a2,29421568
	mv	a4,a2
	li	a3,196608
	li	a5,65536
	addi	a2,a2,-768
	addi	a3,a3,7
	addi	a4,a4,-2048
	addi	a5,a5,199
	sw	a2,0(s6)
	sw	a3,4(s6)
	sw	a4,8(s6)
	sw	a5,12(s6)
	lw	a5,8(s2)
	li	a3,29421568
	mv	a4,a3
	snez	a5,a5
	slli	a5,a5,1
	addi	a3,a3,-1924
	addi	a4,a4,-1904
	sw	a5,20(s6)
	sw	a3,16(s6)
	sw	a4,24(s6)
	lw	a4,1168(s3)
	li	a5,29421568
	addi	a5,a5,-1900
	sw	a4,28(s6)
	sw	a5,32(s6)
	lw	a3,1172(s3)
	li	a5,29421568
	li	a4,29421568
	addi	a4,a4,-1256
	mv	a2,a5
	sw	a4,40(s6)
	sw	a3,36(s6)
	sw	zero,44(s6)
	addi	a5,a5,-1536
	addi	a2,a2,-1280
	addi	a4,s6,52
	li	a1,-29421568
.L319:
	add	a3,s7,a5
	sw	a5,-4(a4)
	add	a3,a1,a3
	lw	a3,1536(a3)
	addi	a5,a5,4
	addi	a4,a4,8
	sw	a3,-8(a4)
	bne	a5,a2,.L319
	li	a5,29421568
	addi	a5,a5,-1312
	sw	a5,560(s6)
	lw	a5,256(s7)
	li	a3,29421568
	addi	s7,s7,260
	sw	a5,564(s6)
	addi	a3,a3,-1308
	addi	a5,s6,568
	addi	a2,s6,696
.L320:
	sw	a3,0(a5)
	lw	a4,0(s7)
	addi	a5,a5,8
	addi	s7,s7,4
	sw	a4,-4(a5)
	bne	a2,a5,.L320
	lw	a5,136(s2)
	li	s7,174
	beq	a5,zero,.L321
	li	a5,29421568
	addi	a5,a5,-1312
	sw	a5,696(s6)
	lw	a5,132(s2)
	sw	a5,700(s6)
	lw	a5,140(s2)
	ble	a5,zero,.L341
	li	a1,29421568
	addi	a1,a1,-1308
	addi	a5,s6,704
	addi	a3,s2,144
	li	s7,176
	li	a4,0
.L322:
	sw	a1,0(a5)
	lw	a2,0(a3)
	addi	a4,a4,1
	addi	s7,s7,2
	sw	a2,4(a5)
	lw	a2,140(s2)
	addi	a5,a5,8
	addi	a3,a3,4
	bgt	a2,a4,.L322
.L321:
	mv	a1,s3
	li	a2,0
	slli	a3,s7,2
	lla	a0,.L331
	li	a6,58
.L323:
	addi	a4,a3,4
	addi	a5,a2,-6
	add	a4,s6,a4
	add	s8,s6,a3
	bgtu	a5,a6,.L329
	slli	a5,a5,2
	add	a5,a0,a5
	lw	a5,0(a5)
	add	a5,a0,a5
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L331:
	.word	.L325-.L331
	.word	.L329-.L331
	.word	.L325-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L324-.L331
	.word	.L326-.L331
	.word	.L328-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L325-.L331
	.word	.L325-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L330-.L331
	.text
.L329:
	li	a5,29421568
	addi	a5,a5,-1280
	sub	a5,a5,s3
	add	a5,a5,a1
	sw	a5,0(s8)
	lw	a5,0(a1)
.L327:
	addi	s7,s7,2
	sw	a5,0(a4)
	slli	a3,s7,2
.L325:
	addi	a2,a2,1
	addi	a1,a1,4
	j	.L323
.L330:
	li	a1,29421568
	addi	a1,a1,-1280
	sub	a1,a1,s3
	mv	s9,s8
	addi	a4,s3,256
	addi	a5,s3,512
	mv	a6,s8
.L332:
	add	a2,a1,a4
	sw	a2,0(a6)
	lw	a2,0(a4)
	addi	a4,a4,4
	addi	a6,a6,8
	sw	a2,-4(a6)
	bne	a5,a4,.L332
	li	a2,29421568
	addi	a4,a3,512
	addi	a2,a2,-768
	add	a4,s6,a4
	sub	a2,a2,s3
	addi	a1,s3,768
.L333:
	add	a3,a2,a5
	sw	a3,0(a4)
	lw	a3,0(a5)
	addi	a5,a5,4
	addi	a4,a4,8
	sw	a3,-4(a4)
	bne	a1,a5,.L333
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L355
.L334:
	lw	a4,12(s2)
	li	a5,1
	addi	s10,s7,256
	beq	a4,a5,.L356
.L336:
	addi	a5,s10,1
	slli	a5,a5,2
	add	s6,s6,a5
	li	a2,29421568
	mv	a4,s6
	addi	a2,a2,912
	li	a5,29421568
	li	a1,-29421568
.L338:
	add	a3,s1,a5
	sw	a5,-4(a4)
	add	a3,a1,a3
	lw	a3,0(a3)
	addi	a5,a5,4
	addi	a4,a4,8
	sw	a3,-8(a4)
	bne	a5,a2,.L338
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L357
.L339:
	li	a5,29421568
	addi	a5,a5,-1256
	sw	a5,1820(s6)
	lw	a5,24(s3)
	mv	a0,s5
	li	a3,4
	ori	a5,a5,8
	sw	a5,1824(s6)
	lw	a5,88(s2)
	lw	a2,84(s2)
	addi	s10,s10,458
	slli	a5,a5,2
	add	a5,s2,a5
	lw	a1,60(a5)
	call	__EncAdapterMemFlushCache
	lbu	a4,40(s2)
	lw	a5,88(s2)
	addi	a3,s2,68
	andi	a4,a4,-4
	ori	a4,a4,3
	slli	a5,a5,2
	sw	zero,28(s2)
	sw	s10,36(s2)
	sw	zero,56(s2)
	sw	a3,32(s2)
	sb	a4,40(s2)
	add	s2,s2,a5
	sw	s10,76(s2)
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
	li	a0,0
	addi	sp,sp,48
	jr	ra
.L324:
	li	a5,29421568
	addi	a5,a5,-1144
	sw	a5,0(s8)
	lw	a5,136(s3)
	j	.L327
.L328:
	li	a5,29421568
	addi	a5,a5,-1148
	sw	a5,0(s8)
	lw	a5,132(s3)
	j	.L327
.L326:
	li	a5,29421568
	addi	a5,a5,-1152
	sw	a5,0(s8)
	lw	a5,128(s3)
	j	.L327
.L356:
	li	a5,29421568
	addi	a5,a5,-1056
	sw	zero,1028(s8)
	sw	a5,1024(s8)
	lw	a5,16(s2)
	addi	s10,s7,258
	srli	a5,a5,2
	beq	a5,zero,.L336
	li	a2,29421568
	addi	a2,a2,-1052
	li	a5,0
.L337:
	sw	a2,1032(s9)
	lw	a4,20(s2)
	slli	a3,a5,2
	addi	a5,a5,1
	add	a4,a4,a3
	lw	a4,0(a4)
	addi	s10,s10,2
	addi	s9,s9,8
	sw	a4,1028(s9)
	lw	a4,16(s2)
	srli	a4,a4,2
	bgtu	a4,a5,.L337
	j	.L336
.L341:
	li	s7,176
	j	.L321
.L355:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1068
	lla	a3,.LANCHOR0+180
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a2,16(s2)
	lw	a1,12(s2)
	lla	a0,.LC24
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L334
.L357:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	lw	s1,24(s3)
	li	a4,1099
	lla	a3,.LANCHOR0+180
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	andi	a1,s1,-16
	ori	a1,a1,8
	lla	a0,.LC26
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L339
.L354:
	lla	s9,CDC_LOG_LEVEL_NAME
	lw	a1,8(s9)
	li	a4,911
	lla	a3,.LANCHOR0+180
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	mv	a3,s6
	mv	a2,s3
	mv	a1,s7
	lla	a0,.LC22
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s8,.L317
	lw	a1,8(s9)
	li	a4,946
	lla	a3,.LANCHOR0+180
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	li	a2,196608
	li	a1,29421568
	addi	a2,a2,7
	addi	a1,a1,-768
	lla	a0,.LC23
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L317
	.size	vcuUtil_transformFrameRegInfoH264, .-vcuUtil_transformFrameRegInfoH264
	.align	1
	.globl	vcuUtil_transformFrameRegInfoJpg
	.type	vcuUtil_transformFrameRegInfoJpg, @function
vcuUtil_transformFrameRegInfoJpg:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	ra,44(sp)
	sw	s6,16(sp)
	addi	s0,sp,48
	lw	a1,88(a0)
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	mv	s3,a0
	lw	a0,0(s7)
	slli	a1,a1,2
	add	a1,s3,a1
	li	s8,2
	lw	s6,60(a1)
	mv	s1,a2
	mv	s4,a3
	mv	s2,a4
	mv	s5,a5
	bleu	a0,s8,.L394
.L360:
	li	a2,29421568
	mv	a4,a2
	li	a3,196608
	li	a5,65536
	addi	a2,a2,-768
	addi	a3,a3,7
	addi	a4,a4,-2048
	addi	a5,a5,199
	sw	a2,0(s6)
	sw	a3,4(s6)
	sw	a4,8(s6)
	sw	a5,12(s6)
	lw	a5,8(s3)
	li	a2,29421568
	mv	a3,a2
	li	a1,29421568
	snez	a5,a5
	slli	a5,a5,1
	mv	a4,a1
	addi	a2,a2,-1924
	addi	a3,a3,-1256
	li	a0,65536
	sw	a5,20(s6)
	sw	a2,16(s6)
	sw	a3,24(s6)
	sw	a0,28(s6)
	addi	a1,a1,-1536
	addi	a4,a4,-1280
	addi	a6,s6,36
	li	a5,-29421568
.L362:
	add	a7,a1,s1
	sw	a1,-4(a6)
	add	a7,a5,a7
	lw	a7,1536(a7)
	addi	a1,a1,4
	addi	a6,a6,8
	sw	a7,-8(a6)
	bne	a1,a4,.L362
	li	a5,29421568
	addi	a5,a5,-1312
	sw	a5,544(s6)
	lw	a5,256(s1)
	li	a3,29421568
	addi	s1,s1,260
	sw	a5,548(s6)
	addi	a3,a3,-1308
	addi	a4,s6,552
	addi	a2,s6,680
.L363:
	sw	a3,0(a4)
	lw	a5,0(s1)
	addi	a4,a4,8
	addi	s1,s1,4
	sw	a5,-4(a4)
	bne	a2,a4,.L363
	lw	a5,136(s3)
	li	s1,170
	beq	a5,zero,.L364
	li	a5,29421568
	addi	a5,a5,-1312
	sw	a5,680(s6)
	lw	a5,132(s3)
	sw	a5,684(s6)
	lw	a5,140(s3)
	ble	a5,zero,.L381
	li	a0,29421568
	addi	a0,a0,-1308
	addi	a5,s6,688
	addi	a3,s3,144
	li	s1,172
	li	a4,0
.L365:
	sw	a0,0(a5)
	lw	a2,0(a3)
	addi	a4,a4,1
	addi	s1,s1,2
	sw	a2,4(a5)
	lw	a2,140(s3)
	addi	a5,a5,8
	addi	a3,a3,4
	bgt	a2,a4,.L365
.L364:
	li	a3,0
	slli	a2,s1,2
	lla	a6,.L374
	li	a7,58
.L366:
	addi	a4,a2,4
	addi	a5,a3,-6
	add	a4,s6,a4
	add	a0,s6,a2
	bgtu	a5,a7,.L372
	slli	a5,a5,2
	add	a5,a6,a5
	lw	a5,0(a5)
	add	a5,a6,a5
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L374:
	.word	.L368-.L374
	.word	.L372-.L374
	.word	.L368-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L367-.L374
	.word	.L369-.L374
	.word	.L371-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L368-.L374
	.word	.L368-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L372-.L374
	.word	.L373-.L374
	.text
.L372:
	add	a2,a1,s4
	li	a5,-29421568
	sw	a1,0(a0)
	add	a5,a5,a2
	lw	a5,1280(a5)
.L370:
	addi	s1,s1,2
	sw	a5,0(a4)
	slli	a2,s1,2
.L368:
	addi	a3,a3,1
	addi	a1,a1,4
	j	.L366
.L373:
	lw	a5,96(s3)
	bne	a5,zero,.L395
.L375:
	lw	a4,0(s7)
	li	a5,2
	bleu	a4,a5,.L396
.L376:
	lw	a4,12(s3)
	li	a5,1
	beq	a4,a5,.L397
.L377:
	addi	a5,s1,1
	slli	a5,a5,2
	add	s6,s6,a5
	li	a7,29421568
	mv	a1,s6
	addi	a7,a7,912
	li	a2,29421568
	li	a4,-29421568
.L379:
	add	a6,a2,s2
	sw	a2,-4(a1)
	add	a6,a4,a6
	lw	a6,0(a6)
	addi	a2,a2,4
	addi	a1,a1,8
	sw	a6,-8(a1)
	bne	a2,a7,.L379
	li	a5,29421568
	addi	a5,a5,-1256
	sw	a5,1820(s6)
	lw	a5,24(s4)
	addi	s1,s1,458
	mv	a0,s5
	sw	a5,1824(s6)
	lw	a5,88(s3)
	li	a3,4
	slli	a5,a5,2
	add	a5,s3,a5
	sw	s1,76(a5)
	lw	a1,60(a5)
	lw	a2,84(s3)
	call	__EncAdapterMemFlushCache
	lbu	a5,40(s3)
	addi	a4,s3,68
	sw	zero,28(s3)
	andi	a5,a5,-4
	ori	a5,a5,3
	sw	s1,36(s3)
	sw	zero,56(s3)
	sw	a4,32(s3)
	sb	a5,40(s3)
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
	li	a0,0
	addi	sp,sp,48
	jr	ra
.L367:
	li	a5,29421568
	addi	a5,a5,-1144
	sw	a5,0(a0)
	lw	a5,136(s4)
	j	.L370
.L371:
	li	a5,29421568
	addi	a5,a5,-1148
	sw	a5,0(a0)
	lw	a5,132(s4)
	j	.L370
.L369:
	li	a5,29421568
	addi	a5,a5,-1152
	sw	a5,0(a0)
	lw	a5,128(s4)
	j	.L370
.L395:
	li	a5,-16777216
	addi	a5,a5,1
	li	a2,-16777216
	li	a1,29421568
	sw	a5,0(a0)
	mv	a3,a2
	addi	a1,a1,-1252
	li	a5,29421568
	sw	a1,0(a4)
	addi	a5,a5,-1248
	addi	a4,a3,3
	addi	a2,a2,2
	li	a3,512
	sw	a5,24(a0)
	sw	a2,8(a0)
	sw	a4,16(a0)
	sw	a3,12(a0)
	sw	a3,20(a0)
	lbu	a4,92(s3)
	li	a5,29421568
	addi	a5,a5,-1256
	sw	a4,28(a0)
	sw	a5,32(a0)
	lw	a5,96(s3)
	addi	s1,s1,10
	slli	a5,a5,8
	ori	a5,a5,1
	sw	a5,36(a0)
	j	.L375
.L397:
	slli	a5,s1,2
	li	a4,29421568
	add	a5,s6,a5
	addi	a4,a4,-1056
	sw	zero,4(a5)
	sw	a4,0(a5)
	lw	a4,16(s3)
	addi	s1,s1,2
	srli	a4,a4,2
	beq	a4,zero,.L377
	li	a1,29421568
	addi	a1,a1,-1052
	li	a4,0
.L378:
	sw	a1,8(a5)
	lw	a3,20(s3)
	slli	a2,a4,2
	addi	a4,a4,1
	add	a3,a3,a2
	lw	a3,0(a3)
	addi	s1,s1,2
	addi	a5,a5,8
	sw	a3,4(a5)
	lw	a3,16(s3)
	srli	a3,a3,2
	bgtu	a3,a4,.L378
	j	.L377
.L381:
	li	s1,172
	j	.L364
.L396:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1272
	lla	a3,.LANCHOR0+216
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a2,16(s3)
	lw	a1,12(s3)
	lla	a0,.LC24
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L376
.L394:
	sw	s9,4(sp)
	lla	s9,CDC_LOG_LEVEL_NAME
	lw	a1,8(s9)
	li	a4,1143
	lla	a3,.LANCHOR0+216
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	mv	a3,s6
	mv	a2,s4
	mv	a1,s1
	lla	a0,.LC22
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,0(s7)
	bleu	a5,s8,.L398
	lw	s9,4(sp)
	j	.L360
.L398:
	lw	a1,8(s9)
	li	a4,1179
	lla	a3,.LANCHOR0+216
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	li	a2,196608
	li	a1,29421568
	addi	a2,a2,7
	addi	a1,a1,-768
	lla	a0,.LC23
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	s9,4(sp)
	j	.L360
	.size	vcuUtil_transformFrameRegInfoJpg, .-vcuUtil_transformFrameRegInfoJpg
	.section	.rodata.str1.4
	.align	2
.LC27:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support now\033[0m\n"
	.text
	.align	1
	.globl	vcuUtil_updateFrameRegInfoH265
	.type	vcuUtil_updateFrameRegInfoH265, @function
vcuUtil_updateFrameRegInfoH265:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L405
	li	a0,0
	ret
.L405:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1331
	lla	a3,.LANCHOR0+252
	lla	a2,.LC5
	lla	a0,.LC27
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	vcuUtil_updateFrameRegInfoH265, .-vcuUtil_updateFrameRegInfoH265
	.align	1
	.globl	vcuUtil_updateFrameRegInfoH264
	.type	vcuUtil_updateFrameRegInfoH264, @function
vcuUtil_updateFrameRegInfoH264:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L412
	li	a0,0
	ret
.L412:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1368
	lla	a3,.LANCHOR0+284
	lla	a2,.LC5
	lla	a0,.LC27
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	vcuUtil_updateFrameRegInfoH264, .-vcuUtil_updateFrameRegInfoH264
	.section	.rodata.str1.4
	.align	2
.LC28:
	.string	"%s: %s <%s:%u>: not support now\n"
	.text
	.align	1
	.globl	vcuUtil_updateFrameRegInfo
	.type	vcuUtil_updateFrameRegInfo, @function
vcuUtil_updateFrameRegInfo:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L419
	li	a0,0
	ret
.L419:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1406
	lla	a3,.LANCHOR0+316
	lla	a2,.LC5
	lla	a0,.LC28
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	vcuUtil_updateFrameRegInfo, .-vcuUtil_updateFrameRegInfo
	.align	1
	.globl	getLbcScalerRatio
	.type	getLbcScalerRatio, @function
getLbcScalerRatio:
	addi	sp,sp,-208
	sw	s0,200(sp)
	sw	s3,188(sp)
	addi	s0,sp,208
	sw	ra,204(sp)
	sw	s1,196(sp)
	sw	s2,192(sp)
	sw	s4,184(sp)
	sw	s5,180(sp)
	sw	s6,176(sp)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	mv	s3,a0
	addi	a4,s0,-204
	lla	a5,.LANCHOR0+344
	lla	a3,.LANCHOR0+408
.L421:
	lw	t1,0(a5)
	lw	a7,4(a5)
	lw	a6,8(a5)
	lw	a0,12(a5)
	sw	t1,0(a4)
	sw	a7,4(a4)
	sw	a6,8(a4)
	sw	a0,12(a4)
	addi	a5,a5,16
	addi	a4,a4,16
	bne	a5,a3,.L421
	addi	a4,s0,-140
	lla	a5,.LANCHOR0+408
	lla	a3,.LANCHOR0+508
.L422:
	lw	t3,0(a5)
	lw	t1,4(a5)
	lw	a7,8(a5)
	lw	a6,12(a5)
	lw	a0,16(a5)
	sw	t3,0(a4)
	sw	t1,4(a4)
	sw	a7,8(a4)
	sw	a6,12(a4)
	sw	a0,16(a4)
	addi	a5,a5,20
	addi	a4,a4,20
	bne	a5,a3,.L422
	lw	a3,0(a5)
	li	a5,3
	addi	s5,s0,-204
	sw	a3,0(a4)
	li	s4,16
	bne	a2,a5,.L423
	addi	s5,s0,-140
	li	s4,26
.L423:
	li	a5,1
	mv	s2,s5
	li	s1,0
	beq	a1,a5,.L426
.L429:
	lw	a0,0(s2)
	mv	a1,s3
	call	__ltsf2
	blt	a0,zero,.L428
	addi	s1,s1,1
	addi	s2,s2,4
	bne	s4,s1,.L429
.L430:
	slli	s1,s1,2
	add	s5,s5,s1
	lw	s6,-4(s5)
.L420:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L445
	lw	ra,204(sp)
	lw	s0,200(sp)
	lw	s1,196(sp)
	lw	s2,192(sp)
	lw	s3,188(sp)
	lw	s4,184(sp)
	lw	s5,180(sp)
	mv	a0,s6
	lw	s6,176(sp)
	addi	sp,sp,208
	jr	ra
.L426:
	lw	s6,0(s2)
	mv	a1,s3
	mv	a0,s6
	call	__lesf2
	ble	a0,zero,.L420
	addi	s1,s1,1
	andi	s1,s1,0xff
	addi	s2,s2,4
	bne	s4,s1,.L426
	slli	s4,s4,2
	add	s4,s5,s4
	lw	s6,0(s4)
	j	.L420
.L428:
	andi	a5,s1,0xff
	bne	a5,zero,.L446
.L431:
	slli	s1,s1,2
	add	s1,s5,s1
	lw	s6,0(s1)
	j	.L420
.L446:
	addi	a5,s4,-16
	snez	a5,a5
	neg	a5,a5
	andi	a5,a5,10
	addi	a5,a5,15
	beq	s1,a5,.L431
	j	.L430
.L445:
	call	__stack_chk_fail
	.size	getLbcScalerRatio, .-getLbcScalerRatio
	.section	.rodata.str1.4
	.align	2
.LC29:
	.string	"nEncodeMode = %d, nCurRegCnt = %d, nInFramePhyAddressY = 0x%x"
	.align	2
.LC30:
	.string	"**** nCurRegCnt = %d"
	.align	2
.LC31:
	.string	"CSI_INPUT_ADDR_Y_REG 0x%x"
	.align	2
.LC32:
	.string	"pUpdateParam->rInputPicSize.val 0x%x"
	.align	2
.LC33:
	.string	"pUpdateParam->regGdcLutScaler.val 0x%x"
	.align	2
.LC34:
	.string	"pUpdateParam->rCropScalerSize.val 0x%x"
	.align	2
.LC35:
	.string	"0x88 0x%x"
	.align	2
.LC36:
	.string	"0x80 0x%x"
	.align	2
.LC37:
	.string	"0x84 0x%x"
	.align	2
.LC38:
	.string	"0x8c 0x%x"
	.align	2
.LC39:
	.string	"0x90 0x%x"
	.align	2
.LC40:
	.string	"nHeaderAlignLen = %d, val = %d"
	.align	2
.LC41:
	.string	"add header-align-data at tail"
	.text
	.align	1
	.globl	vcuUtil_RtUpdataFrameRegParam
	.type	vcuUtil_RtUpdataFrameRegParam, @function
vcuUtil_RtUpdataFrameRegParam:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s3,60(sp)
	sw	s8,40(sp)
	sw	s11,28(sp)
	sw	ra,76(sp)
	sw	s2,64(sp)
	sw	s4,56(sp)
	addi	s0,sp,80
	lla	a6,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a6)
	li	s1,2
	lw	t4,0(a1)
	mv	s3,a1
	mv	t3,a0
	mv	s11,a2
	mv	s8,a3
	bleu	a5,s1,.L582
.L449:
	beq	s8,zero,.L558
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	lw	a5,0(s11)
	li	s5,29421568
	mv	s10,s5
	mv	s6,s5
	mv	a7,s5
	mv	t1,s5
	addi	s4,s8,-1
	li	s7,-29421568
	addi	s5,s5,-968
	addi	s1,s11,4
	srli	s4,s4,1
	addi	s10,s10,-248
	addi	s6,s6,-1277
	addi	s7,s7,1276
	addi	a7,a7,-1392
	addi	t1,t1,-1425
	li	s2,0
	li	s9,308
	bgtu	a5,s5,.L454
.L586:
	bleu	a5,s6,.L583
	add	a5,a5,s7
	bgtu	a5,s9,.L460
	lla	a4,.L462
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L462:
	.word	.L500-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L499-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L498-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L497-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L496-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L495-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L494-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L493-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L492-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L491-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L490-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L489-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L488-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L487-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L486-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L485-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L484-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L483-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L482-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L481-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L480-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L479-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L478-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L477-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L476-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L475-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L474-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L473-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L472-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L471-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L470-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L469-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L468-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L467-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L466-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L465-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L464-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L463-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L460-.L462
	.word	.L461-.L462
	.text
.L456:
	li	a4,29421568
	addi	a4,a4,-1328
	bne	a5,a4,.L460
	lw	a4,0(a6)
	li	a5,2
	bleu	a4,a5,.L584
.L529:
	lw	a5,240(s3)
	bne	a5,zero,.L574
.L576:
	lw	a5,0(s1)
.L574:
	sw	a5,0(s1)
.L460:
	addi	s1,s1,8
	addi	a5,s2,1
	beq	s4,s2,.L585
.L566:
	mv	s2,a5
	lw	a5,-4(s1)
	bleu	a5,s5,.L586
.L454:
	beq	a5,s10,.L509
	li	a4,29421568
	bgtu	a5,s10,.L510
	addi	a4,a4,-828
	beq	a5,a4,.L511
	bgtu	a5,a4,.L512
	li	a4,29421568
	addi	a4,a4,-944
	beq	a5,a4,.L513
	li	a4,29421568
	addi	a4,a4,-832
	bne	a5,a4,.L460
	lw	a5,168(s3)
	addi	s1,s1,8
	sw	a5,-8(s1)
	addi	a5,s2,1
	bne	s4,s2,.L566
.L585:
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
.L558:
	lw	a5,0(a6)
	li	s2,2
	bleu	a5,s2,.L587
	lw	a5,44(s3)
	beq	a5,zero,.L568
	slli	s1,s8,2
	addi	s1,s1,-4
	add	s1,s11,s1
	lw	s4,0(s1)
.L562:
	slli	a5,s8,2
	addi	a5,a5,-8
	li	a4,-16777216
	add	a5,s11,a5
	addi	a4,a4,1
	li	a2,-16777216
	li	a1,29421568
	sw	a4,0(a5)
	addi	a1,a1,-1252
	mv	a3,a2
	li	a4,29421568
	sw	a1,0(s1)
	addi	a2,a2,2
	addi	a3,a3,3
	addi	a4,a4,-1248
	li	a1,512
	sw	a3,16(a5)
	sw	a2,8(a5)
	sw	a4,24(a5)
	sw	a1,12(a5)
	sw	a1,20(a5)
	lbu	a4,40(s3)
	li	a3,29421568
	addi	a3,a3,-1256
	sw	a4,28(a5)
	sw	a3,32(a5)
	lw	a4,0(t3)
	lw	a2,44(s3)
	addi	s8,s8,10
	slli	a4,a4,16
	slli	a2,a2,8
	or	a4,a4,a2
	ori	a4,a4,1
	sw	a4,36(a5)
	sw	a3,40(a5)
	sw	s4,44(a5)
.L568:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s11,28(sp)
	mv	a0,s8
	lw	s8,40(sp)
	addi	sp,sp,80
	jr	ra
.L583:
	bgtu	a5,a7,.L456
	bleu	a5,t1,.L588
	li	a4,-29421568
	addi	a4,a4,1424
	add	a5,a5,a4
	li	a4,32
	bgtu	a5,a4,.L460
	lla	a4,.L502
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L502:
	.word	.L507-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L506-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L505-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L504-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L503-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L460-.L502
	.word	.L501-.L502
	.text
.L510:
	addi	a4,a4,-120
	beq	a5,a4,.L517
	bgtu	a5,a4,.L518
	li	a4,29421568
	addi	a4,a4,-240
	beq	a5,a4,.L519
	li	a4,29421568
	addi	a4,a4,-188
	bne	a5,a4,.L460
	lw	a5,108(s3)
	sw	a5,0(s1)
	j	.L460
.L512:
	li	a4,29421568
	addi	a4,a4,-800
	beq	a5,a4,.L515
	li	a4,29421568
	addi	a4,a4,-252
	bne	a5,a4,.L460
	lw	a5,96(s3)
	sw	a5,0(s1)
	j	.L460
.L588:
	li	a4,29421568
	addi	a4,a4,-1536
	beq	a5,a4,.L458
	li	a4,29421568
	addi	a4,a4,-1528
	bne	a5,a4,.L460
	lw	a5,48(s3)
	sw	a5,0(s1)
	j	.L460
.L519:
	lw	a5,104(s3)
	sw	a5,0(s1)
	j	.L460
.L458:
	lw	a4,0(a6)
	li	a5,2
	bleu	a4,a5,.L589
.L525:
	lw	a5,232(s3)
	beq	a5,zero,.L576
	sw	a5,0(s1)
	j	.L460
.L515:
	lw	a5,176(s3)
	sw	a5,0(s1)
	j	.L460
.L517:
	lw	a5,180(s3)
	sw	a5,0(s1)
	j	.L460
.L513:
	lw	a5,88(s3)
	sw	a5,0(s1)
	j	.L460
.L501:
	lw	a4,0(a6)
	li	a5,2
	bleu	a4,a5,.L590
.L527:
	lw	a5,236(s3)
	beq	a5,zero,.L576
	sw	a5,0(s1)
	j	.L460
.L503:
	lw	a5,8(s3)
	beq	a5,zero,.L576
	lw	a5,12(s3)
	sw	a5,0(s1)
	j	.L460
.L504:
	lw	a5,8(s3)
	beq	a5,zero,.L576
	sw	a5,0(s1)
	j	.L460
.L505:
	lw	a4,0(a6)
	li	a5,2
	bleu	a4,a5,.L591
.L522:
	lw	a5,4(s3)
	bne	a5,zero,.L523
	lw	a5,0(s1)
.L523:
	sw	a5,0(s1)
	lw	a4,0(a6)
	li	a5,2
	bgtu	a4,a5,.L460
	sw	t3,-72(s0)
	sw	t4,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1560
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC31
.L573:
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	li	a5,29421568
	lw	t4,-68(s0)
	lw	t3,-72(s0)
	lla	a6,CDC_GLOBAL_LOG_LEVEL
	addi	a7,a5,-1392
	addi	t1,a5,-1425
	j	.L460
.L506:
	lw	a5,20(s3)
	beq	a5,zero,.L576
	sw	a5,0(s1)
	j	.L460
.L507:
	lw	a5,16(s3)
	beq	a5,zero,.L576
	sw	a5,0(s1)
	j	.L460
.L488:
	lw	a4,28(s3)
	li	a5,2
	sw	a4,0(s1)
	lw	a4,0(a6)
	bgtu	a4,a5,.L460
	sw	t3,-72(s0)
	sw	t4,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1588
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC36
	j	.L573
.L465:
	lw	a5,92(s3)
	sw	a5,0(s1)
	j	.L460
.L464:
	lw	a5,164(s3)
	sw	a5,0(s1)
	j	.L460
.L463:
	lw	a5,80(s3)
	sw	a5,0(s1)
	j	.L460
.L461:
	lw	a5,84(s3)
	sw	a5,0(s1)
	j	.L460
.L497:
	lw	a5,64(s3)
	sw	a5,0(s1)
	j	.L460
.L472:
	bne	t4,zero,.L576
	lw	a5,204(s3)
	sw	a5,0(s1)
	j	.L460
.L471:
	bne	t4,zero,.L576
	lw	a5,208(s3)
	sw	a5,0(s1)
	j	.L460
.L470:
	bne	t4,zero,.L576
	lw	a5,212(s3)
	sw	a5,0(s1)
	j	.L460
.L469:
	bne	t4,zero,.L576
	lw	a5,216(s3)
	sw	a5,0(s1)
	j	.L460
.L468:
	bne	t4,zero,.L576
	lw	a5,220(s3)
	sw	a5,0(s1)
	j	.L460
.L467:
	bne	t4,zero,.L576
	lw	a5,224(s3)
	sw	a5,0(s1)
	j	.L460
.L466:
	bne	t4,zero,.L576
	lw	a5,228(s3)
	sw	a5,0(s1)
	j	.L460
.L487:
	lw	a4,32(s3)
	li	a5,2
	sw	a4,0(s1)
	lw	a4,0(a6)
	bgtu	a4,a5,.L460
	sw	t3,-72(s0)
	sw	t4,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1591
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC37
	j	.L573
.L486:
	lw	a4,24(s3)
	li	a5,2
	sw	a4,0(s1)
	lw	a4,0(a6)
	bgtu	a4,a5,.L460
	sw	t3,-72(s0)
	sw	t4,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1585
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC35
	j	.L573
.L485:
	lw	a4,36(s3)
	li	a5,2
	sw	a4,0(s1)
	lw	a4,0(a6)
	bgtu	a4,a5,.L460
	sw	t3,-72(s0)
	sw	t4,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1594
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC38
	j	.L573
.L484:
	lw	a4,0(a6)
	li	a5,2
	bgtu	a4,a5,.L460
	sw	t3,-72(s0)
	sw	t4,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1596
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC39
	j	.L573
.L483:
	bne	t4,zero,.L576
	lw	a5,196(s3)
	sw	a5,0(s1)
	j	.L460
.L482:
	lw	a5,120(s3)
	sw	a5,0(s1)
	j	.L460
.L481:
	lw	a5,124(s3)
	sw	a5,0(s1)
	j	.L460
.L480:
	lw	a5,152(s3)
	sw	a5,0(s1)
	j	.L460
.L479:
	lw	a5,128(s3)
	sw	a5,0(s1)
	j	.L460
.L478:
	lw	a5,132(s3)
	sw	a5,0(s1)
	j	.L460
.L477:
	lw	a5,136(s3)
	sw	a5,0(s1)
	j	.L460
.L476:
	lw	a5,140(s3)
	sw	a5,0(s1)
	j	.L460
.L475:
	lw	a5,160(s3)
	sw	a5,0(s1)
	j	.L460
.L474:
	bne	t4,zero,.L576
	lw	a5,192(s3)
	sw	a5,0(s1)
	j	.L460
.L473:
	bne	t4,zero,.L576
	lw	a5,200(s3)
	sw	a5,0(s1)
	j	.L460
.L496:
	lw	a5,144(s3)
	sw	a5,0(s1)
	j	.L460
.L495:
	lw	a5,68(s3)
	sw	a5,0(s1)
	j	.L460
.L494:
	lw	a5,148(s3)
	sw	a5,0(s1)
	j	.L460
.L493:
	lw	a5,156(s3)
	sw	a5,0(s1)
	j	.L460
.L492:
	lw	a5,72(s3)
	sw	a5,0(s1)
	j	.L460
.L491:
	lw	a5,76(s3)
	sw	a5,0(s1)
	j	.L460
.L490:
	lw	a5,112(s3)
	sw	a5,0(s1)
	j	.L460
.L489:
	lw	a5,116(s3)
	sw	a5,0(s1)
	j	.L460
.L500:
	lw	a5,52(s3)
	sw	a5,0(s1)
	j	.L460
.L499:
	lw	a5,56(s3)
	sw	a5,0(s1)
	j	.L460
.L498:
	lw	a5,60(s3)
	sw	a5,0(s1)
	j	.L460
.L518:
	li	a4,29421568
	addi	a4,a4,-116
	bne	a5,a4,.L460
	lw	a5,184(s3)
	sw	a5,0(s1)
	j	.L460
.L509:
	lw	a5,100(s3)
	sw	a5,0(s1)
	j	.L460
.L511:
	lw	a5,172(s3)
	sw	a5,0(s1)
	j	.L460
.L589:
	sw	t3,-72(s0)
	sw	t4,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1563
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,232(s3)
	lla	a0,.LC32
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	li	a5,29421568
	lw	t3,-72(s0)
	lw	t4,-68(s0)
	addi	t1,a5,-1425
	addi	a7,a5,-1392
	lla	a6,CDC_GLOBAL_LOG_LEVEL
	j	.L525
.L587:
	sw	t3,-68(s0)
	sw	s5,52(sp)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,1709
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lbu	a2,40(s3)
	lw	a1,44(s3)
	lla	a0,.LC40
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,44(s3)
	beq	a5,zero,.L570
	lla	a6,CDC_GLOBAL_LOG_LEVEL
	slli	s1,s8,2
	lw	a5,0(a6)
	addi	s1,s1,-4
	add	s1,s11,s1
	lw	s4,0(s1)
	lw	t3,-68(s0)
	bleu	a5,s2,.L592
	lw	s5,52(sp)
	j	.L562
.L582:
	sw	t4,-72(s0)
	sw	a0,-68(s0)
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,1551
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	t3,-68(s0)
	lw	a3,4(s3)
	mv	a2,s8
	lw	a1,0(t3)
	lla	a0,.LC29
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lla	a6,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a6)
	lw	t3,-68(s0)
	lw	t4,-72(s0)
	bgtu	a5,s1,.L449
	sw	t3,-72(s0)
	sw	t4,-68(s0)
	lw	a1,8(s2)
	li	a4,1554
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	mv	a1,s8
	lla	a0,.LC30
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	t3,-72(s0)
	lw	t4,-68(s0)
	lla	a6,CDC_GLOBAL_LOG_LEVEL
	j	.L449
.L584:
	sw	t3,-72(s0)
	sw	t4,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1569
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,240(s3)
	lla	a0,.LC34
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	li	a5,29421568
	lw	t3,-72(s0)
	lw	t4,-68(s0)
	addi	t1,a5,-1425
	addi	a7,a5,-1392
	lla	a6,CDC_GLOBAL_LOG_LEVEL
	j	.L529
.L570:
	lw	s5,52(sp)
	j	.L568
.L591:
	sw	t3,-72(s0)
	sw	t4,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1558
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC31
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	li	a5,29421568
	lw	t3,-72(s0)
	lw	t4,-68(s0)
	addi	t1,a5,-1425
	addi	a7,a5,-1392
	lla	a6,CDC_GLOBAL_LOG_LEVEL
	j	.L522
.L590:
	sw	t3,-72(s0)
	sw	t4,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1566
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,236(s3)
	lla	a0,.LC33
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	li	a5,29421568
	lw	t3,-72(s0)
	lw	t4,-68(s0)
	addi	t1,a5,-1425
	addi	a7,a5,-1392
	lla	a6,CDC_GLOBAL_LOG_LEVEL
	j	.L527
.L592:
	lw	a1,8(s5)
	li	a4,1718
	lla	a3,.LANCHOR0+512
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lla	a0,.LC41
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	t3,-68(s0)
	lw	s5,52(sp)
	j	.L562
	.size	vcuUtil_RtUpdataFrameRegParam, .-vcuUtil_RtUpdataFrameRegParam
	.section	.rodata.str1.4
	.align	2
.LC42:
	.string	"update nInFramePhyAddressY: 0x%x"
	.align	2
.LC43:
	.string	"update nInFramePhyAddressC0: 0x%x"
	.align	2
.LC44:
	.string	"update nInFramePhyAddressC1: 0x%x"
	.text
	.align	1
	.globl	vcuUtil_RtUpdataFrameRegParam_Jpeg_thumb
	.type	vcuUtil_RtUpdataFrameRegParam_Jpeg_thumb, @function
vcuUtil_RtUpdataFrameRegParam_Jpeg_thumb:
	beq	a3,zero,.L608
	addi	sp,sp,-64
	sw	s4,40(sp)
	li	s4,29421568
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	sw	s11,12(sp)
	mv	s5,s4
	mv	s9,s4
	sw	ra,60(sp)
	addi	s0,sp,64
	addi	a3,a3,-1
	mv	s10,a1
	srli	s11,a3,1
	addi	s1,a2,4
	addi	s4,s4,-1416
	addi	s5,s5,-1412
	addi	s9,s9,-1408
	li	s2,0
	li	s3,0
	li	s8,3
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	li	s6,2
	j	.L602
.L595:
	beq	a5,s5,.L611
	beq	a5,s9,.L612
.L600:
	addi	s1,s1,8
	addi	a5,s2,1
	beq	s2,s11,.L594
	mv	s2,a5
.L602:
	lw	a5,-4(s1)
	bne	a5,s4,.L595
	lw	a5,0(s7)
	bleu	a5,s6,.L613
.L596:
	lw	a5,4(s10)
	addi	s3,s3,1
.L597:
	sw	a5,0(s1)
	bne	s3,s8,.L600
.L594:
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
.L611:
	lw	a5,0(s7)
	bleu	a5,s6,.L614
.L599:
	lw	a5,8(s10)
	addi	s3,s3,1
	j	.L597
.L612:
	lw	a5,0(s7)
	bleu	a5,s6,.L615
.L601:
	lw	a5,12(s10)
	addi	s3,s3,1
	j	.L597
.L608:
	li	a0,0
	ret
.L613:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1749
	lla	a3,.LANCHOR0+544
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,4(s10)
	lla	a0,.LC42
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L596
.L615:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1757
	lla	a3,.LANCHOR0+544
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,12(s10)
	lla	a0,.LC44
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L601
.L614:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1753
	lla	a3,.LANCHOR0+544
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,8(s10)
	lla	a0,.LC43
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L599
	.size	vcuUtil_RtUpdataFrameRegParam_Jpeg_thumb, .-vcuUtil_RtUpdataFrameRegParam_Jpeg_thumb
	.section	.rodata.str1.4
	.align	2
.LC45:
	.string	"after 0x88 0x%x"
	.align	2
.LC46:
	.string	"after 0x80 0x%x"
	.align	2
.LC47:
	.string	"after 0x84 0x%x"
	.align	2
.LC48:
	.string	"after 0x8c 0x%x"
	.text
	.align	1
	.globl	vcuUtil_RtUpdataFrameRegParam_Jpeg
	.type	vcuUtil_RtUpdataFrameRegParam_Jpeg, @function
vcuUtil_RtUpdataFrameRegParam_Jpeg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s7)
	li	s4,2
	mv	s3,a1
	mv	s1,a2
	mv	s8,a3
	bleu	a5,s4,.L684
.L618:
	beq	s8,zero,.L671
	li	a6,-29421568
	sw	s6,32(sp)
	li	s6,29421568
	sw	s5,36(sp)
	sw	s9,20(sp)
	mv	s5,s6
	mv	s9,s6
	sw	s10,16(sp)
	sw	s11,12(sp)
	mv	s10,s6
	mv	s11,a6
	addi	s4,s8,-1
	sw	s2,48(sp)
	addi	s1,s1,4
	srli	s4,s4,1
	addi	s6,s6,-1416
	addi	s5,s5,-1328
	addi	a6,a6,1152
	addi	s10,s10,-1536
	addi	s11,s11,1424
	addi	s9,s9,-1528
	li	s2,0
	li	a7,16
.L656:
	lw	a5,-4(s1)
	beq	a5,s6,.L685
	lw	a4,244(s3)
	beq	a4,zero,.L625
	beq	a5,s9,.L686
.L625:
	beq	a5,s5,.L626
	bgtu	a5,s5,.L627
	beq	a5,s10,.L628
	add	a5,a5,s11
	li	a4,32
	bgtu	a5,a4,.L624
	lla	a4,.L637
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L637:
	.word	.L641-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L640-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L639-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L638-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L624-.L637
	.word	.L636-.L637
	.text
.L685:
	lw	a4,0(s7)
	li	a5,2
	bleu	a4,a5,.L687
.L622:
	lw	a5,4(s3)
	bne	a5,zero,.L653
.L677:
	lw	a5,0(s1)
.L653:
	sw	a5,0(s1)
.L624:
	addi	s1,s1,8
	addi	a5,s2,1
	beq	s4,s2,.L688
.L658:
	mv	s2,a5
	j	.L656
.L686:
	lw	a5,0(s1)
	addi	s1,s1,8
	ori	a5,a5,512
	sw	a5,-8(s1)
	addi	a5,s2,1
	bne	s4,s2,.L658
.L688:
	lw	s2,48(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s9,20(sp)
	lw	s10,16(sp)
	lw	s11,12(sp)
.L671:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s7,28(sp)
	mv	a0,s8
	lw	s8,24(sp)
	addi	sp,sp,64
	jr	ra
.L627:
	add	a5,a5,a6
	bgtu	a5,a7,.L624
	lla	a4,.L631
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L631:
	.word	.L635-.L631
	.word	.L624-.L631
	.word	.L624-.L631
	.word	.L624-.L631
	.word	.L634-.L631
	.word	.L624-.L631
	.word	.L624-.L631
	.word	.L624-.L631
	.word	.L633-.L631
	.word	.L624-.L631
	.word	.L624-.L631
	.word	.L624-.L631
	.word	.L632-.L631
	.word	.L624-.L631
	.word	.L624-.L631
	.word	.L624-.L631
	.word	.L630-.L631
	.text
.L630:
	lw	a4,0(s7)
	li	a5,2
	bgtu	a4,a5,.L624
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1830
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC39
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	li	a5,-29421568
	li	a7,16
	addi	a6,a5,1152
	j	.L624
.L632:
	lw	a5,248(s3)
	beq	a5,zero,.L624
	lw	a4,36(s3)
	li	a5,2
	sw	a4,0(s1)
	lw	a4,0(s7)
	bgtu	a4,a5,.L624
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1827
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC48
.L676:
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	li	a5,-29421568
	addi	a6,a5,1152
	li	a7,16
	j	.L624
.L633:
	lw	a5,248(s3)
	beq	a5,zero,.L624
	lw	a4,24(s3)
	li	a5,2
	sw	a4,0(s1)
	lw	a4,0(s7)
	bgtu	a4,a5,.L624
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1812
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC45
	j	.L676
.L634:
	lw	a5,248(s3)
	beq	a5,zero,.L624
	lw	a4,32(s3)
	li	a5,2
	sw	a4,0(s1)
	lw	a4,0(s7)
	bgtu	a4,a5,.L624
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1822
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC47
	j	.L676
.L635:
	lw	a5,248(s3)
	beq	a5,zero,.L624
	lw	a4,28(s3)
	li	a5,2
	sw	a4,0(s1)
	lw	a4,0(s7)
	bgtu	a4,a5,.L624
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1817
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC46
	j	.L676
.L636:
	lw	a4,0(s7)
	li	a5,2
	bleu	a4,a5,.L689
.L645:
	lw	a5,236(s3)
	beq	a5,zero,.L677
	sw	a5,0(s1)
	j	.L624
.L638:
	lw	a5,8(s3)
	beq	a5,zero,.L677
	lw	a5,12(s3)
	sw	a5,0(s1)
	j	.L624
.L639:
	lw	a5,8(s3)
	beq	a5,zero,.L677
	sw	a5,0(s1)
	j	.L624
.L640:
	lw	a5,20(s3)
	beq	a5,zero,.L677
	sw	a5,0(s1)
	j	.L624
.L641:
	lw	a5,16(s3)
	beq	a5,zero,.L677
	sw	a5,0(s1)
	j	.L624
.L628:
	lw	a4,0(s7)
	li	a5,2
	bleu	a4,a5,.L690
.L643:
	lw	a5,232(s3)
	beq	a5,zero,.L677
	sw	a5,0(s1)
	j	.L624
.L626:
	lw	a4,0(s7)
	li	a5,2
	bleu	a4,a5,.L691
.L647:
	lw	a5,240(s3)
	beq	a5,zero,.L677
	sw	a5,0(s1)
	j	.L624
.L690:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1792
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,232(s3)
	lla	a0,.LC32
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	li	a5,-29421568
	li	a7,16
	addi	a6,a5,1152
	j	.L643
.L691:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1798
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,240(s3)
	lla	a0,.LC34
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	li	a5,-29421568
	li	a7,16
	addi	a6,a5,1152
	j	.L647
.L687:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1786
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,4(s3)
	lla	a0,.LC42
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	li	a5,-29421568
	li	a7,16
	addi	a6,a5,1152
	j	.L622
.L684:
	sw	s2,48(sp)
	sw	s5,36(sp)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,1778
	mv	s2,a0
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s2)
	lw	a3,4(s3)
	mv	a2,s8
	lla	a0,.LC29
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,0(s7)
	bleu	a5,s4,.L692
	lw	s2,48(sp)
	lw	s5,36(sp)
	j	.L618
.L692:
	lw	a1,8(s5)
	li	a4,1781
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	mv	a1,s8
	lla	a0,.LC30
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	s2,48(sp)
	lw	s5,36(sp)
	j	.L618
.L689:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1795
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,236(s3)
	lla	a0,.LC33
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	li	a5,-29421568
	li	a7,16
	addi	a6,a5,1152
	j	.L645
	.size	vcuUtil_RtUpdataFrameRegParam_Jpeg, .-vcuUtil_RtUpdataFrameRegParam_Jpeg
	.section	.rodata.str1.4
	.align	2
.LC49:
	.string	"find sliceQp[%d]: add = 0x%x, reg08 = 0x%x, "
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not find sliceQp,default set to 30\033[0m\n"
	.text
	.align	1
	.globl	vcuUtil_GetSliceQpFromFrameRegParam
	.type	vcuUtil_GetSliceQpFromFrameRegParam, @function
vcuUtil_GetSliceQpFromFrameRegParam:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	beq	a2,zero,.L694
	li	a3,29421568
	sw	s1,20(sp)
	addi	a3,a3,-1272
	mv	s1,a1
	li	a5,0
	j	.L697
.L695:
	addi	a5,a5,1
	addi	s1,s1,4
	beq	a5,a2,.L707
.L697:
	lw	a4,0(s1)
	bne	a4,a3,.L695
	addi	a5,a5,1
	slli	a5,a5,2
	sw	s2,16(sp)
	add	s2,a1,a5
	lw	s3,0(s2)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	andi	s3,s3,63
	bleu	a4,a5,.L708
	lw	s1,20(sp)
	lw	s2,16(sp)
.L693:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L707:
	lw	s1,20(sp)
.L694:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L698
	li	s3,30
	j	.L693
.L708:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1849
	lla	a3,.LANCHOR0+624
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a3,0(s2)
	lw	a2,0(s1)
	mv	a1,s3
	lla	a0,.LC49
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	s1,20(sp)
	lw	s2,16(sp)
	j	.L693
.L698:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1856
	lla	a3,.LANCHOR0+624
	lla	a2,.LC5
	lla	a0,.LC50
	call	_printk
	li	s3,30
	j	.L693
	.size	vcuUtil_GetSliceQpFromFrameRegParam, .-vcuUtil_GetSliceQpFromFrameRegParam
	.section	.rodata.str1.4
	.align	2
.LC51:
	.string	"%s: %s <%s:%u>: %s may write cross its bgn border!\n"
	.align	2
.LC52:
	.string	"%s: %s <%s:%u>: %s may write cross its end border!\n"
	.text
	.align	1
	.globl	PfreeOneIonBuf
	.type	PfreeOneIonBuf, @function
PfreeOneIonBuf:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a4,20(a0)
	mv	s1,a0
	addi	s2,a0,36
	beq	a4,zero,.L710
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	lw	a5,12(a0)
	lw	s3,0(a1)
	lw	s4,4(a1)
	lw	s5,8(a1)
	beq	a5,zero,.L711
	lbu	a5,-1(a4)
	beq	a5,zero,.L711
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a3,a5,.L730
.L711:
	lw	a5,16(s1)
	bne	a5,zero,.L731
.L712:
	lw	a1,12(s1)
	mv	a3,s5
	mv	a2,s4
	mv	a0,s3
	sub	a1,a4,a1
	call	__EncAdapterMemPfree
	sw	zero,20(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	sw	zero,32(s1)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
.L710:
	sw	zero,0(s1)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,12(s1)
	sw	zero,16(s1)
	mv	a0,s2
	li	a2,16
	li	a1,0
	call	memset
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L731:
	lw	a5,8(s1)
	add	a5,a4,a5
	lbu	a5,0(a5)
	beq	a5,zero,.L712
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a3,a5,.L712
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1877
	mv	a5,s2
	lla	a3,.LANCHOR0+660
	lla	a2,.LC5
	lla	a0,.LC52
	call	_printk
	lw	a4,20(s1)
	j	.L712
.L730:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1872
	mv	a5,s2
	lla	a3,.LANCHOR0+660
	lla	a2,.LC5
	lla	a0,.LC51
	call	_printk
	lw	a4,20(s1)
	j	.L711
	.size	PfreeOneIonBuf, .-PfreeOneIonBuf
	.section	.rodata.str1.4
	.align	2
.LC53:
	.string	"%s: %s <%s:%u>: \033[40;31m%s nSize is 0!\033[0m\n"
	.align	2
.LC54:
	.string	"%s: %s <%s:%u>: \033[40;31m%s palloc %dbyte failed!\n\033[0m\n"
	.align	2
.LC55:
	.string	"%s Len:{%d,%d} Vir[%p,%p], Phy[0x%08x,0x%08x]"
	.text
	.align	1
	.globl	PallocOneIonBuf
	.type	PallocOneIonBuf, @function
PallocOneIonBuf:
	addi	sp,sp,-80
	sw	s2,64(sp)
	li	s2,4096
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	ra,76(sp)
	sw	s10,32(sp)
	sw	s11,28(sp)
	addi	s0,sp,80
	addi	s2,s2,-1
	add	s2,a2,s2
	mv	s3,a2
	li	a2,-4096
	mv	s5,a3
	lw	s10,0(a1)
	lw	s11,4(a1)
	lw	a3,8(a1)
	mv	s4,a1
	mv	s1,a0
	mv	s6,a7
	and	s2,s2,a2
	beq	s3,zero,.L758
	sw	s7,44(sp)
	sw	s8,40(sp)
	mv	s7,a4
	lw	a4,20(a0)
	mv	s8,a6
	beq	a4,zero,.L755
	bne	a5,zero,.L737
	lw	a5,8(a0)
	bgeu	a5,s2,.L738
.L737:
	sw	s9,36(sp)
	lw	a1,12(s1)
	mv	a2,s11
	mv	a0,s10
	sub	a1,a4,a1
	sw	a3,-68(s0)
	call	__EncAdapterMemPfree
	lw	a3,-68(s0)
	sw	zero,20(s1)
.L736:
	li	s9,4096
	addi	s9,s9,-1
	add	s9,s7,s9
	add	s9,s9,s5
	li	a5,-4096
	add	s9,s9,s2
	and	s9,s9,a5
	mv	a2,s11
	mv	a1,s9
	mv	a0,s10
	call	__EncAdapterMemPalloc
	sw	a0,20(s1)
	beq	a0,zero,.L759
	mv	a2,s9
	li	a1,0
	call	memset
	lw	a1,20(s1)
	mv	a2,s9
	li	a3,4
	mv	a0,s10
	call	__EncAdapterMemFlushCache
	lw	a1,20(s1)
	mv	a0,s10
	call	__EncAdapterMemGetPhysicAddress
	lw	a5,20(s1)
	add	a0,a0,s5
	add	a4,a0,s3
	add	a5,a5,s5
	add	a2,a5,s3
	srl	a4,a4,s8
	srl	a0,a0,s8
	li	a3,1
	sw	s3,4(s1)
	sw	s2,8(s1)
	sw	s5,12(s1)
	sw	s7,16(s1)
	sw	a5,20(s1)
	sw	a2,24(s1)
	sw	a4,32(s1)
	sw	a0,28(s1)
	sw	a3,0(s1)
	beq	s6,zero,.L741
	mv	a0,s6
	call	strlen
	addi	a5,s1,36
	mv	s2,a0
	li	a2,16
	mv	a0,a5
	li	a1,0
	call	memset
	li	a4,15
	mv	a5,a0
	mv	a2,s2
	bleu	s2,a4,.L742
	mv	a2,a4
.L742:
	mv	a1,s6
	mv	a0,a5
	call	strncpy
.L741:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L760
	lw	s9,36(sp)
.L740:
	lw	s7,44(sp)
	lw	s8,40(sp)
	li	a0,0
.L732:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
	addi	sp,sp,80
	jr	ra
.L755:
	sw	s9,36(sp)
	j	.L736
.L738:
	lw	a5,4(a0)
	beq	a5,s3,.L740
	lw	a5,28(a0)
	add	a4,a4,s3
	sw	a4,24(a0)
	sll	a5,a5,a6
	add	a5,a5,s3
	srl	a5,a5,a6
	sw	s3,4(a0)
	sw	a5,32(a0)
	j	.L740
.L759:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L761
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
.L735:
	mv	a0,s1
	mv	a1,s4
	call	PfreeOneIonBuf
	li	a0,-1
	j	.L732
.L758:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L735
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1907
	mv	a5,a7
	lla	a3,.LANCHOR0+676
	lla	a2,.LC5
	lla	a0,.LC53
	call	_printk
	j	.L735
.L760:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1957
	lla	a3,.LANCHOR0+676
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a7,32(s1)
	lw	a6,28(s1)
	lw	a5,24(s1)
	lw	a4,20(s1)
	lw	a3,8(s1)
	lw	a2,4(s1)
	addi	a1,s1,36
	lla	a0,.LC55
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	s9,36(sp)
	j	.L740
.L761:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	mv	a6,s9
	mv	a5,s6
	li	a4,1929
	lla	a3,.LANCHOR0+676
	lla	a2,.LC5
	lla	a0,.LC54
	call	_printk
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	j	.L735
	.size	PallocOneIonBuf, .-PallocOneIonBuf
	.align	1
	.globl	PfreeDdrBuf
	.type	PfreeDdrBuf, @function
PfreeDdrBuf:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	s2,0(sp)
	mv	s1,a0
	mv	s2,a1
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,104
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,312
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,208
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,416
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,520
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,52
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,156
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,364
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,260
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,468
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,572
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,832
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,884
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,936
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,1040
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,988
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,1092
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,1144
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,1196
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,624
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,676
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,728
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,780
	call	PfreeOneIonBuf
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	PfreeDdrBuf, .-PfreeDdrBuf
	.section	.rodata.str1.4
	.align	2
.LC56:
	.string	"LbcInfoBuf[%d]"
	.align	2
.LC57:
	.string	"%s: %s <%s:%u>: \033[40;31m%s palloc failed!\n\033[0m\n"
	.align	2
.LC58:
	.string	"LbcDataBuf[%d]"
	.align	2
.LC59:
	.string	"RgnMvBuf[%d]"
	.align	2
.LC60:
	.string	"QsubBuf[%d]"
	.align	2
.LC61:
	.string	"ColorBBoxBuf[%d]"
	.align	2
.LC62:
	.string	"ColMvBuf[%d]"
	.align	2
.LC63:
	.string	"MbInfoBuf"
	.align	2
.LC64:
	.string	"%s: %s <%s:%u>: \033[40;31mMbInfoBuf palloc failed!\n\033[0m\n"
	.align	2
.LC65:
	.string	"E3DBuf"
	.align	2
.LC66:
	.string	"%s: %s <%s:%u>: \033[40;31mE3DBuf palloc failed!\n\033[0m\n"
	.align	2
.LC67:
	.string	"DblkBuf"
	.align	2
.LC68:
	.string	"%s: %s <%s:%u>: \033[40;31mDblkBuf palloc failed!\n\033[0m\n"
	.align	2
.LC69:
	.string	"QpMadSseBuf"
	.align	2
.LC70:
	.string	"%s: %s <%s:%u>: \033[40;31mQpMadSseBuf palloc failed!\n\033[0m\n"
	.align	2
.LC71:
	.string	"FrmHistBuf"
	.align	2
.LC72:
	.string	"%s: %s <%s:%u>: \033[40;31mFrmHistBuf palloc failed!\n\033[0m\n"
	.align	2
.LC73:
	.string	"MapBuf"
	.align	2
.LC74:
	.string	"%s: %s <%s:%u>: \033[40;31mMapBuf palloc failed!\n\033[0m\n"
	.align	2
.LC75:
	.string	"ThumbYBuf"
	.align	2
.LC76:
	.string	"%s: %s <%s:%u>: \033[40;31mThumbYBuf palloc failed!\n\033[0m\n"
	.align	2
.LC77:
	.string	"ThumbCBuf"
	.align	2
.LC78:
	.string	"%s: %s <%s:%u>: \033[40;31mThumbCBuf palloc failed!\n\033[0m\n"
	.align	2
.LC79:
	.string	"MsThumbYBuf"
	.align	2
.LC80:
	.string	"%s: %s <%s:%u>: \033[40;31mMsThumbYBuf palloc failed!\n\033[0m\n"
	.align	2
.LC81:
	.string	"MsThumbCBuf"
	.align	2
.LC82:
	.string	"%s: %s <%s:%u>: \033[40;31mMsThumbCBuf palloc failed!\n\033[0m\n"
	.align	2
.LC83:
	.string	"SmeThumbYBuf"
	.align	2
.LC84:
	.string	"%s: %s <%s:%u>: \033[40;31mSmeThumbYBuf palloc failed!\n\033[0m\n"
	.align	2
.LC85:
	.string	"SmeThumbCBuf"
	.align	2
.LC86:
	.string	"%s: %s <%s:%u>: \033[40;31mSmeThumbCBuf palloc failed!\n\033[0m\n"
	.text
	.align	1
	.globl	PallocDdrBuf
	.type	PallocDdrBuf, @function
PallocDdrBuf:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s5,68(sp)
	addi	s0,sp,96
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s11,44(sp)
	sw	ra,92(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s6,64(sp)
	lw	a5,4(a1)
	mv	s11,a1
	lw	a1, 736(tp)
	sw	a1, -68(s0)
	li	a1, 0
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	mv	s8,a0
	mv	s9,a2
	mv	s5,a3
	beq	a5,zero,.L778
	sw	s10,48(sp)
	li	s3,16384
	li	s10,4096
	sw	s7,60(sp)
	mv	s6,a4
	add	s3,a2,s3
	add	s10,a2,s10
	mv	s2,a0
	li	s4,0
	addi	s1,s0,-84
	li	s7,3
.L780:
	mv	a2,s4
	lla	a1,.LC56
	mv	a0,s1
	sw	zero,0(s1)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,12(s1)
	call	sprintf
	lw	a2,4(s2)
	mv	a7,s1
	mv	a1,s5
	mv	a0,s2
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	bne	a0,zero,.L849
	lw	a4,8(s2)
	lw	a5,720(s3)
	mv	a2,s4
	lla	a1,.LC58
	add	a5,a5,a4
	sw	a5,720(s3)
	mv	a0,s1
	sw	zero,0(s1)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,12(s1)
	call	sprintf
	lw	a2,108(s2)
	mv	a7,s1
	mv	a1,s5
	addi	a0,s2,104
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	bne	a0,zero,.L850
	lw	a5,720(s3)
	lw	a4,112(s2)
	add	a5,a5,a4
	sw	a5,720(s3)
	lw	a5,28(s11)
	bne	a5,zero,.L851
.L772:
	lw	a5,716(s3)
	lw	a4,424(s2)
	add	a5,a5,a4
	sw	a5,716(s3)
	lw	a5,0(s11)
	beq	a5,s7,.L852
.L774:
	lw	a5,4(s11)
	addi	s4,s4,1
	addi	s2,s2,52
	bleu	a5,s4,.L846
.L855:
	beq	s6,zero,.L780
	lw	a5,28(s11)
	beq	a5,zero,.L772
.L851:
	mv	a2,s4
	lla	a1,.LC59
	mv	a0,s1
	sw	zero,0(s1)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,12(s1)
	call	sprintf
	lw	a2,420(s2)
	mv	a7,s1
	mv	a1,s5
	addi	a0,s2,416
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	beq	a0,zero,.L772
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L845
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,2041
	mv	a5,s1
.L847:
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC57
	call	_printk
	lw	s7,60(sp)
	lw	s10,48(sp)
	j	.L770
.L852:
	mv	a2,s4
	lla	a1,.LC60
	mv	a0,s1
	sw	zero,0(s1)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,12(s1)
	call	sprintf
	lw	a2,316(s2)
	mv	a7,s1
	mv	a1,s5
	addi	a0,s2,312
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	bne	a0,zero,.L853
	lw	a5,720(s3)
	lw	a4,320(s2)
	mv	a2,s4
	lla	a1,.LC61
	add	a5,a5,a4
	sw	a5,720(s3)
	mv	a0,s1
	sw	zero,0(s1)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,12(s1)
	call	sprintf
	lw	a5,36(s11)
	beq	a5,zero,.L774
	lbu	a5,557(s10)
	bne	a5,zero,.L774
	lw	a2,524(s2)
	mv	a7,s1
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s2,520
	call	PallocOneIonBuf
	bne	a0,zero,.L854
	lw	a4,528(s2)
	lw	a5,716(s3)
	addi	s4,s4,1
	addi	s2,s2,52
	add	a5,a5,a4
	sw	a5,716(s3)
	lw	a5,4(s11)
	bgtu	a5,s4,.L855
.L846:
	lw	s7,60(sp)
	lw	s10,48(sp)
.L778:
	lw	a4,12(s11)
	lw	a5,0(s11)
	beq	a4,zero,.L767
	li	a4,3
	beq	a5,a4,.L807
	lw	a4,8(s11)
	bne	a4,zero,.L767
	li	s6,1
.L781:
	li	s4,16384
	add	s4,s9,s4
	addi	s2,s8,208
	li	s3,0
	addi	s1,s0,-84
	j	.L783
.L782:
	lw	a4,8(s2)
	lw	a5,716(s4)
	addi	s3,s3,1
	addi	s2,s2,52
	add	a5,a5,a4
	sw	a5,716(s4)
	beq	s6,s3,.L856
.L783:
	mv	a2,s3
	lla	a1,.LC62
	mv	a0,s1
	sw	zero,0(s1)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,12(s1)
	call	sprintf
	lw	a2,4(s2)
	mv	a7,s1
	mv	a1,s5
	mv	a0,s2
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	beq	a0,zero,.L782
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,s1
	addi	a4,a4,-2007
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC57
	call	_printk
	j	.L770
.L856:
	lw	a5,0(s11)
.L767:
	beq	a5,zero,.L857
.L784:
	lw	a5,20(s11)
	beq	a5,zero,.L786
	lw	a2,836(s8)
	lla	a7,.LC65
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,832
	call	PallocOneIonBuf
	bne	a0,zero,.L858
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,840(s8)
	add	a4,a4,a3
	sw	a4,716(a5)
.L786:
	lw	a2,940(s8)
	lla	a7,.LC67
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,936
	call	PallocOneIonBuf
	mv	s1,a0
	bne	a0,zero,.L859
	li	s2,16384
	add	s2,s9,s2
	lw	a5,716(s2)
	lw	a4,944(s8)
	add	a5,a5,a4
	sw	a5,716(s2)
	lw	a5,16(s11)
	beq	a5,zero,.L789
	li	a5,4096
	add	a5,s9,a5
	lbu	a5,553(a5)
	beq	a5,zero,.L860
.L789:
	lw	a5,24(s11)
	beq	a5,zero,.L791
	li	a5,4096
	add	a5,s9,a5
	lbu	a5,555(a5)
	beq	a5,zero,.L861
.L791:
	lw	a5,32(s11)
	beq	a5,zero,.L793
	li	a5,4096
	add	a5,s9,a5
	lbu	a5,556(a5)
	beq	a5,zero,.L862
.L793:
	lw	a5,40(s11)
	bne	a5,zero,.L863
.L795:
	lw	a5,44(s11)
	beq	a5,zero,.L798
	li	a5,4096
	add	a5,s9,a5
	lbu	a5,558(a5)
	beq	a5,zero,.L864
.L798:
	lw	a5,48(s11)
	bne	a5,zero,.L865
.L764:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L866
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	lw	s11,44(sp)
	mv	a0,s1
	lw	s1,84(sp)
	addi	sp,sp,96
	jr	ra
.L849:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L867
.L845:
	lw	s7,60(sp)
	lw	s10,48(sp)
.L770:
	mv	a1,s5
	mv	a0,s8
	call	PfreeDdrBuf
	li	s1,-1
	j	.L764
.L850:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L845
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,2029
	mv	a5,s1
	j	.L847
.L865:
	li	a5,4096
	add	a5,s9,a5
	lbu	a5,559(a5)
	bne	a5,zero,.L764
	lw	a2,732(s8)
	lla	a7,.LC83
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,728
	call	PallocOneIonBuf
	bne	a0,zero,.L868
	li	a5,16384
	add	s9,s9,a5
	lw	a4,736(s8)
	lw	a5,716(s9)
	lla	a7,.LC85
	li	a6,0
	add	a5,a5,a4
	sw	a5,716(s9)
	lw	a2,784(s8)
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,780
	call	PallocOneIonBuf
	bne	a0,zero,.L869
	lw	a4,788(s8)
	lw	a5,716(s9)
	add	a5,a5,a4
	sw	a5,716(s9)
	j	.L764
.L857:
	lw	a2,888(s8)
	lla	a7,.LC63
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,884
	call	PallocOneIonBuf
	bne	a0,zero,.L870
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,892(s8)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L784
.L863:
	lw	a2,1148(s8)
	lla	a7,.LC75
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,1144
	call	PallocOneIonBuf
	bne	a0,zero,.L871
	li	s2,16384
	add	s2,s9,s2
	lw	a4,1152(s8)
	lw	a5,712(s2)
	lla	a7,.LC77
	li	a6,0
	add	a5,a5,a4
	sw	a5,712(s2)
	lw	a2,1200(s8)
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,1196
	call	PallocOneIonBuf
	bne	a0,zero,.L872
	lw	a5,712(s2)
	lw	a4,1204(s8)
	add	a5,a5,a4
	sw	a5,712(s2)
	j	.L795
.L853:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L845
	lla	a5,CDC_LOG_LEVEL_NAME
	li	a4,4096
	lw	a1,24(a5)
	addi	a4,a4,-2042
	mv	a5,s1
	j	.L847
.L807:
	li	s6,2
	j	.L781
.L860:
	lw	a2,992(s8)
	lla	a7,.LC69
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,988
	call	PallocOneIonBuf
	bne	a0,zero,.L873
	lw	a5,716(s2)
	lw	a4,996(s8)
	add	a5,a5,a4
	sw	a5,716(s2)
	j	.L789
.L861:
	lw	a2,1096(s8)
	lla	a7,.LC71
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,1092
	call	PallocOneIonBuf
	bne	a0,zero,.L874
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,1100(s8)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L791
.L862:
	lw	a2,1044(s8)
	lla	a7,.LC73
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,1040
	call	PallocOneIonBuf
	bne	a0,zero,.L875
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,1048(s8)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L793
.L864:
	lw	a2,628(s8)
	lla	a7,.LC79
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,624
	call	PallocOneIonBuf
	bne	a0,zero,.L876
	li	s2,16384
	add	s2,s9,s2
	lw	a4,632(s8)
	lw	a5,716(s2)
	lla	a7,.LC81
	li	a6,0
	add	a5,a5,a4
	sw	a5,716(s2)
	lw	a2,680(s8)
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s8,676
	call	PallocOneIonBuf
	bne	a0,zero,.L877
	lw	a5,716(s2)
	lw	a4,684(s8)
	add	a5,a5,a4
	sw	a5,716(s2)
	j	.L798
.L854:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L845
	lla	a5,CDC_LOG_LEVEL_NAME
	li	a4,4096
	lw	a1,24(a5)
	addi	a4,a4,-2030
	mv	a5,s1
	j	.L847
.L859:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1974
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC68
	call	_printk
	j	.L770
.L871:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1931
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC76
	call	_printk
	j	.L770
.L858:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1984
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC66
	call	_printk
	j	.L770
.L868:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1894
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC84
	call	_printk
	j	.L770
.L876:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1912
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC80
	call	_printk
	j	.L770
.L870:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1995
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC64
	call	_printk
	j	.L770
.L874:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1953
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC72
	call	_printk
	j	.L770
.L866:
	sw	s7,60(sp)
	sw	s10,48(sp)
	call	__stack_chk_fail
.L873:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1964
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC70
	call	_printk
	j	.L770
.L875:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1942
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC74
	call	_printk
	j	.L770
.L869:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1886
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC86
	call	_printk
	j	.L770
.L872:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1922
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC78
	call	_printk
	j	.L770
.L877:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L770
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1905
	lla	a3,.LANCHOR0+692
	lla	a2,.LC5
	lla	a0,.LC82
	call	_printk
	j	.L770
.L867:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,2018
	mv	a5,s1
	j	.L847
	.size	PallocDdrBuf, .-PallocDdrBuf
	.align	1
	.globl	HwStaticBuf_enqueue
	.type	HwStaticBuf_enqueue, @function
HwStaticBuf_enqueue:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,0(a0)
	beq	a5,zero,.L884
.L879:
	mv	a4,a5
	lw	a5,408(a5)
	bne	a5,zero,.L879
	sw	a1,408(a4)
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	zero,408(a1)
	addi	sp,sp,16
	jr	ra
.L884:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	a1,0(a0)
	sw	zero,408(a1)
	addi	sp,sp,16
	jr	ra
	.size	HwStaticBuf_enqueue, .-HwStaticBuf_enqueue
	.align	1
	.globl	HwStaticBuf_dequeue
	.type	HwStaticBuf_dequeue, @function
HwStaticBuf_dequeue:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a5,a0
	lw	a0,0(a0)
	beq	a0,zero,.L885
	lw	a4,408(a0)
	sw	a4,0(a5)
	sw	zero,408(a0)
.L885:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	HwStaticBuf_dequeue, .-HwStaticBuf_dequeue
	.align	1
	.globl	HwStaticBuf_destroy
	.type	HwStaticBuf_destroy, @function
HwStaticBuf_destroy:
	addi	sp,sp,-32
	sw	s2,16(sp)
	li	s2,4096
	sw	s1,20(sp)
	addi	s2,s2,-464
	mv	s1,a0
	li	a0,4096
	add	s2,s1,s2
	addi	a0,a0,-1308
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	mv	a1,s2
	add	a0,s1,a0
	li	s3,4096
	call	PfreeOneIonBuf
	addi	a0,s3,-1256
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	addi	a0,s3,-1204
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	addi	a0,s3,-1152
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	addi	a0,s3,-1100
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	addi	a0,s3,-1048
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	addi	a0,s3,-996
	add	a0,s1,a0
	mv	a1,s2
	call	PfreeOneIonBuf
	add	s3,s1,s3
	lw	a0,-940(s3)
	beq	a0,zero,.L892
	call	kfree
.L892:
	li	s3,4096
	mv	a0,s3
	addi	a0,a0,-896
	add	s3,s1,s3
	add	a0,s1,a0
	mv	a1,s2
	sw	zero,-940(s3)
	sw	zero,-936(s3)
	call	PfreeOneIonBuf
	li	a0,4096
	addi	a0,a0,-844
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	li	a0,4096
	addi	a0,a0,-792
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	li	a0,4096
	addi	a0,a0,-740
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	li	a0,4096
	addi	a0,a0,-688
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	li	a0,4096
	addi	a0,a0,-636
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	li	a0,4096
	addi	a0,a0,-584
	add	a0,s1,a0
	mv	a1,s2
	call	PfreeOneIonBuf
	lw	a0,-528(s3)
	beq	a0,zero,.L893
	call	kfree
.L893:
	li	a5,4096
	add	s1,s1,a5
	sw	zero,-528(s1)
	sw	zero,-524(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	li	a0,0
	addi	sp,sp,32
	jr	ra
	.size	HwStaticBuf_destroy, .-HwStaticBuf_destroy
	.section	.rodata.str1.4
	.align	2
.LC87:
	.string	"%s: %s <%s:%u>: \033[40;31mEncAdapterMemPalloc pBufVirAddr_OutputFrameReg fail\n\033[0m\n"
	.text
	.align	1
	.globl	HwStaticBuf_init
	.type	HwStaticBuf_init, @function
HwStaticBuf_init:
	li	a5,4096
	addi	sp,sp,-48
	addi	a5,a5,-1328
	sw	s0,40(sp)
	sw	s6,16(sp)
	sw	ra,44(sp)
	sw	s7,12(sp)
	addi	s0,sp,48
	mv	s6,a0
	add	a0,a0,a5
	call	kernel_mutex_init
	bne	a0,zero,.L915
	sw	s1,36(sp)
	li	s1,4096
	sw	s2,32(sp)
	sw	s4,24(sp)
	mv	s2,s1
	li	s4,4096
	sw	s3,28(sp)
	addi	s1,s1,-1308
	mv	s3,s4
	addi	s2,s2,-484
	mv	s7,a0
	add	s1,s6,s1
	add	s2,s6,s2
	addi	s4,s4,1536
	add	s3,s6,s3
.L909:
	lw	a5,368(s1)
	sw	s4,372(s1)
	beq	a5,zero,.L916
.L904:
	lw	a5,-484(s3)
	beq	a5,zero,.L917
.L907:
	mv	a4,a5
	lw	a5,408(a5)
	bne	a5,zero,.L907
	sw	s1,408(a4)
.L908:
	sw	zero,408(s1)
	addi	s1,s1,412
	bne	s1,s2,.L909
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
.L901:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s6,16(sp)
	mv	a0,s7
	lw	s7,12(sp)
	addi	sp,sp,48
	jr	ra
.L917:
	sw	s1,-484(s3)
	j	.L908
.L916:
	li	a2,4096
	lw	a0,kmalloc_caches+52
	mv	a1,a2
	addi	a1,a1,-576
	addi	a2,a2,1536
	sw	s5,20(sp)
	call	kmalloc_trace
	mv	s5,a0
	beq	a0,zero,.L918
	lw	a2,372(s1)
	li	a1,0
	call	memset
	li	a2,4096
	mv	a3,a2
	mv	a4,a2
	mv	a5,a2
	addi	a3,a3,-1536
	addi	a2,a2,-2048
	addi	a4,a4,-1024
	addi	a5,a5,-512
	addi	a6,s5,512
	addi	a0,s5,1024
	addi	a1,s5,1536
	add	a2,s5,a2
	add	a3,s5,a3
	add	a4,s5,a4
	add	a5,s5,a5
	sw	s5,368(s1)
	sw	s5,376(s1)
	sw	a6,380(s1)
	sw	a0,384(s1)
	sw	a1,388(s1)
	sw	a2,392(s1)
	sw	a3,396(s1)
	sw	a4,400(s1)
	sw	a5,404(s1)
	lw	s5,20(sp)
	j	.L904
.L915:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L919
	li	s7,-1
	j	.L901
.L918:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L920
.L906:
	mv	a0,s6
	call	HwStaticBuf_destroy
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	li	s7,-1
	j	.L901
.L919:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1797
	lla	a3,.LANCHOR0+708
	lla	a2,.LC5
	lla	a0,.LC20
	call	_printk
	li	s7,-1
	j	.L901
.L920:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1785
	lla	a3,.LANCHOR0+708
	lla	a2,.LC5
	lla	a0,.LC87
	call	_printk
	j	.L906
	.size	HwStaticBuf_init, .-HwStaticBuf_init
	.section	.rodata.str1.4
	.align	2
.LC88:
	.string	"pEnc->curr_frm_idx = %d"
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: get valid buf from empty queue as it is the first encode-frame\n"
	.align	2
.LC90:
	.string	"%s: %s <%s:%u>: \033[40;31mdequeue queueEmpty of hwStaticBuf failed\033[0m\n"
	.align	2
.LC91:
	.string	"dequeue queueValid of hwStaticBuf failed"
	.text
	.align	1
	.globl	HwStaticBuf_requestValidBuf
	.type	HwStaticBuf_requestValidBuf, @function
HwStaticBuf_requestValidBuf:
	addi	sp,sp,-32
	sw	s2,16(sp)
	li	s2,4096
	addi	s2,s2,-1328
	add	s2,a0,s2
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	mv	a0,s2
	li	s3,4096
	call	mutex_lock
	add	a4,s1,s3
	lw	a3,-468(a4)
	beq	a3,zero,.L922
	lw	a5,-484(a4)
	beq	a5,zero,.L953
.L923:
	mv	a4,a5
	lw	a5,408(a5)
	bne	a5,zero,.L923
	sw	a3,408(a4)
.L924:
	li	a5,4096
	sw	zero,408(a3)
	add	a5,s1,a5
	sw	zero,-468(a5)
.L922:
	li	s3,4096
	add	s3,s1,s3
	lw	a4,-476(s3)
	beq	a4,zero,.L954
	lw	a5,408(a4)
	li	a3,4096
	add	a3,s1,a3
	sw	a5,-476(s3)
	sw	zero,408(a4)
	lw	a5,-472(a3)
	beq	a5,zero,.L955
.L938:
	mv	a3,a5
	lw	a5,408(a5)
	bne	a5,zero,.L938
	sw	a4,408(a3)
.L939:
	li	a5,4096
	sw	zero,408(a4)
	add	a5,s1,a5
	mv	a0,s2
	sw	a4,-468(a5)
	call	mutex_unlock
	li	a0,0
.L921:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L953:
	sw	a3,-484(a4)
	j	.L924
.L954:
	sw	s4,8(sp)
	sw	s5,4(sp)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	s5,2
	bleu	a4,s5,.L956
	lbu	a3,561(s3)
	li	a5,1
	bne	a3,a5,.L936
.L940:
	li	a5,4096
	add	a5,s1,a5
	sb	zero,561(a5)
	li	a5,3
	bleu	a4,a5,.L957
.L930:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-484(a5)
	beq	a4,zero,.L958
	lw	a3,408(a4)
	sw	a3,-484(a5)
	li	a3,4096
	sw	zero,408(a4)
	add	a3,s1,a3
	lw	a5,-472(a3)
	lw	s4,8(sp)
	lw	s5,4(sp)
	bne	a5,zero,.L938
.L955:
	sw	a4,-472(a3)
	j	.L939
.L958:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L959
.L936:
	mv	a0,s2
	call	mutex_unlock
	lw	s4,8(sp)
	lw	s5,4(sp)
	li	a0,-1
	j	.L921
.L959:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1735
	lla	a3,.LANCHOR0+728
	lla	a2,.LC5
	lla	a0,.LC90
	call	_printk
	j	.L936
.L957:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-1738
	lla	a3,.LANCHOR0+728
	lla	a2,.LC5
	lla	a0,.LC89
	call	_printk
	j	.L930
.L956:
	sw	s6,0(sp)
	lla	s6,CDC_LOG_LEVEL_NAME
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,-1741
	lla	a3,.LANCHOR0+728
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,564(s3)
	lla	a0,.LC88
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lbu	a3,561(s3)
	li	a5,1
	lw	a4,0(s4)
	bne	a3,a5,.L929
	lw	s6,0(sp)
	j	.L940
.L929:
	bleu	a4,s5,.L960
	lw	s6,0(sp)
	j	.L936
.L960:
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,-1730
	lla	a3,.LANCHOR0+728
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lla	a0,.LC91
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	s6,0(sp)
	j	.L936
	.size	HwStaticBuf_requestValidBuf, .-HwStaticBuf_requestValidBuf
	.section	.rodata.str1.4
	.align	2
.LC92:
	.string	"%s: %s <%s:%u>: \033[40;31mdequeue queueHoldBySw of hwStaticBuf failed\033[0m\n"
	.text
	.align	1
	.globl	HwStaticBuf_returnValidBuf
	.type	HwStaticBuf_returnValidBuf, @function
HwStaticBuf_returnValidBuf:
	addi	sp,sp,-32
	sw	s2,16(sp)
	li	s2,4096
	addi	s2,s2,-1328
	add	s2,a0,s2
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	mv	a0,s2
	li	s3,4096
	call	mutex_lock
	add	a4,s1,s3
	lw	a3,-472(a4)
	beq	a3,zero,.L971
	lw	a5,408(a3)
	sw	a5,-472(a4)
	sw	zero,408(a3)
	lw	a5,-484(a4)
	beq	a5,zero,.L972
.L966:
	mv	a4,a5
	lw	a5,408(a5)
	bne	a5,zero,.L966
	sw	a3,408(a4)
.L968:
	li	a5,4096
	add	s1,s1,a5
	sw	zero,408(a3)
	mv	a0,s2
	sw	zero,-468(s1)
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	li	a0,0
	addi	sp,sp,32
	jr	ra
.L972:
	sw	a3,-484(a4)
	j	.L968
.L971:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L973
.L964:
	mv	a0,s2
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	li	a0,-1
	addi	sp,sp,32
	jr	ra
.L973:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1706
	lla	a3,.LANCHOR0+756
	lla	a2,.LC5
	lla	a0,.LC92
	call	_printk
	j	.L964
	.size	HwStaticBuf_returnValidBuf, .-HwStaticBuf_returnValidBuf
	.align	1
	.globl	HwStaticBuf_updateRegInfo
	.type	HwStaticBuf_updateRegInfo, @function
HwStaticBuf_updateRegInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a5,0
	li	a3,512
.L975:
	lw	a4,8(a1)
	addi	a0,a0,4
	add	a4,a4,a5
	lw	a4,0(a4)
	sw	a4,764(a0)
	lw	a4,12(a1)
	add	a4,a4,a5
	lw	a4,0(a4)
	sw	a4,-4(a0)
	lw	a4,16(a1)
	add	a4,a4,a5
	lw	a4,0(a4)
	sw	a4,252(a0)
	lw	a4,20(a1)
	add	a4,a4,a5
	lw	a4,0(a4)
	addi	a5,a5,8
	sw	a4,508(a0)
	bne	a5,a3,.L975
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	HwStaticBuf_updateRegInfo, .-HwStaticBuf_updateRegInfo
	.section	.rodata.str1.4
	.align	2
.LC93:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set overlay num[%d] is large than MAX_OVERLAY_SIZE[%d]\n\033[0m\n"
	.align	2
.LC94:
	.string	"OlDataBuf"
	.align	2
.LC95:
	.string	"OlInfoBuf"
	.align	2
.LC96:
	.string	"OlFlagBuf"
	.align	2
.LC97:
	.string	"%s: %s <%s:%u>: Overlay blk_num:%d, argb_type:%d, OlData(%p,%d), OlInfo(%p,%d), OlFlag(%p,%d)\n\n"
	.align	2
.LC98:
	.string	"*** head info: %x, %x, %x, %x"
	.text
	.align	1
	.globl	set_overlay_info
	.type	set_overlay_info, @function
set_overlay_info:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s7,60(sp)
	sw	ra,92(sp)
	sw	s3,76(sp)
	sw	s5,68(sp)
	addi	s0,sp,96
	lw	a4,48(a0)
	mv	s7,a2
	lbu	a5,0(s7)
	lw	s3,32(a4)
	lw	a2,36(a4)
	lw	a3,40(a4)
	mv	s2,a0
	li	s1,64
	lw	a0, 736(tp)
	sw	a0, -52(s0)
	li	a0, 0
	sw	s3,-64(s0)
	sw	a2,-60(s0)
	sw	a3,-56(s0)
	lw	s5,16(a4)
	bgtu	a5,s1,.L1006
	sw	s4,72(sp)
	addi	s4,s2,96
	mv	a0,s4
	sw	s6,64(sp)
	mv	s6,a1
	call	mutex_lock
	lbu	a5,0(s7)
	beq	a5,zero,.L992
	slli	a3,a5,2
	add	a3,a3,a5
	slli	a3,a3,3
	addi	a4,s7,32
	mv	a2,s1
	add	a3,a3,a4
.L982:
	lw	a5,0(a4)
	addi	a4,a4,40
	addi	a5,a5,255
	andi	a5,a5,-256
	add	a2,a2,a5
	bne	a4,a3,.L982
.L981:
	lw	a5,172(s2)
	bltu	a5,a2,.L983
	lw	a5,188(s2)
	beq	a5,zero,.L983
.L984:
	lw	a5,136(s2)
	beq	a5,zero,.L1007
	lw	a5,240(s2)
	beq	a5,zero,.L1008
.L987:
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s1)
	li	a5,3
	bleu	a4,a5,.L1009
.L988:
	lw	a5,144(s2)
	mv	a1,s7
	mv	a0,s6
	sw	a5,332(s6)
	lw	a5,196(s2)
	sw	a5,336(s6)
	lw	a5,248(s2)
	sw	a5,380(s6)
	lw	a4,172(s2)
	lw	a3,188(s2)
	lw	a2,136(s2)
	call	UpdateIspOverlayInfo_new
	lw	a4,0(s1)
	li	a5,2
	mv	s1,a0
	bleu	a4,a5,.L1010
.L989:
	blt	s1,zero,.L1011
	lw	a2,176(s2)
	lw	a1,188(s2)
	li	a3,4
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	lw	a2,124(s2)
	lw	a1,136(s2)
	mv	a0,s3
	li	a3,4
	call	__EncAdapterMemFlushCache
	mv	a0,s4
	call	mutex_unlock
	lw	s4,72(sp)
	lw	s6,64(sp)
	li	s1,0
.L978:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1012
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s5,68(sp)
	lw	s7,60(sp)
	mv	a0,s1
	lw	s1,84(sp)
	addi	sp,sp,96
	jr	ra
.L983:
	lla	a7,.LC94
	li	a6,8
	li	a5,0
	li	a4,0
	li	a3,0
	addi	a1,s0,-64
	addi	a0,s2,168
	call	PallocOneIonBuf
	beq	a0,zero,.L984
.L1004:
	mv	a0,s4
	call	mutex_unlock
	lw	s4,72(sp)
	lw	s6,64(sp)
.L980:
	li	s1,-1
	j	.L978
.L1011:
	mv	a0,s4
	call	mutex_unlock
	lw	s4,72(sp)
	lw	s6,64(sp)
	j	.L978
.L1007:
	lla	a7,.LC95
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	li	a2,1024
	addi	a1,s0,-64
	addi	a0,s2,116
	call	PallocOneIonBuf
	bne	a0,zero,.L1004
	lw	a5,240(s2)
	bne	a5,zero,.L987
.L1008:
	addi	a2,s5,15
	srli	a2,a2,4
	slli	a2,a2,5
	lla	a7,.LC96
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	addi	a1,s0,-64
	addi	a0,s2,220
	call	PallocOneIonBuf
	beq	a0,zero,.L987
	j	.L1004
.L992:
	mv	a2,s1
	j	.L981
.L1006:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bgtu	a3,a4,.L980
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	mv	a6,s1
	addi	a4,a4,-1656
	lla	a3,.LANCHOR0+784
	lla	a2,.LC5
	lla	a0,.LC93
	call	_printk
	li	s1,-1
	j	.L978
.L1012:
	sw	s4,72(sp)
	sw	s6,64(sp)
	call	__stack_chk_fail
.L1010:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	lw	s5,136(s2)
	li	a4,4096
	addi	a4,a4,-1601
	lla	a3,.LANCHOR0+784
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a4,12(s5)
	lw	a3,8(s5)
	lw	a2,4(s5)
	lw	a1,0(s5)
	lla	a0,.LC98
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L989
.L1009:
	lw	a0,120(s2)
	lw	a2,136(s2)
	lw	a3,172(s2)
	lw	t3,224(s2)
	lw	t1,240(s2)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,188(s2)
	lw	a6,4(s7)
	lbu	a5,0(s7)
	li	a4,4096
	sw	t3,16(sp)
	sw	t1,12(sp)
	sw	a0,8(sp)
	sw	a2,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,-1617
	lla	a3,.LANCHOR0+784
	lla	a2,.LC5
	lla	a0,.LC97
	call	_printk
	j	.L988
	.size	set_overlay_info, .-set_overlay_info
	.align	1
	.globl	MorphologOpen3x3
	.type	MorphologOpen3x3, @function
MorphologOpen3x3:
	addi	sp,sp,-112
	sw	s10,64(sp)
	mul	s10,a3,a4
	li	t3,1
	sw	s0,104(sp)
	sw	s1,100(sp)
	addi	s0,sp,112
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s11,60(sp)
	sw	ra,108(sp)
	mv	s4,a1
	mv	s9,a5
	sub	a1,t3,a3
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	add	s5,a3,t3
	mv	s2,a3
	neg	a7,a3
	li	a5,-1
	addi	s11,a2,-1
	addi	a3,a3,-1
	sw	a1,-96(s0)
	mv	s7,a2
	mv	s3,a0
	mv	a2,s10
	mv	a0,s4
	li	a1,0
	sw	s2,-76(s0)
	sw	t3,-84(s0)
	sw	a5,-92(s0)
	mv	s1,a6
	addi	s6,a4,-1
	sw	zero,-88(s0)
	sw	s5,-72(s0)
	sw	a7,-100(s0)
	sw	a3,-80(s0)
	call	memset
	li	t3,1
	sub	s8,s2,s11
	mv	a5,t3
	not	s2,s2
	mv	t1,s5
	ble	s6,t3,.L1053
.L1014:
	bgt	s11,a5,.L1054
	addi	t3,t3,1
	add	t1,t1,s8
	bne	s6,t3,.L1014
	mv	a2,s10
	li	a1,0
	mv	a0,s3
	call	memset
	li	t4,1
	mv	a5,t4
.L1024:
	bgt	s11,a5,.L1055
	addi	t4,t4,1
	add	s5,s5,s8
	bne	s6,t4,.L1024
.L1013:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1056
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
.L1055:
	addi	a0,s7,-2
	addi	a7,s0,-68
	li	a1,1
.L1033:
	add	t3,a0,s5
	mv	a6,s5
.L1027:
	addi	a2,s0,-104
	mv	a4,a2
	mv	a5,s2
	li	a3,0
	add	t1,s4,a6
	j	.L1032
.L1030:
	lw	a5,0(a4)
.L1032:
	add	a5,t1,a5
	lbu	a5,0(a5)
	add	a3,a3,a5
	bge	a3,s1,.L1057
	addi	a4,a4,4
	bne	a7,a4,.L1030
	addi	a6,a6,1
	bne	t3,a6,.L1027
.L1058:
	add	s5,a0,s5
	addi	t4,t4,1
	add	s5,s8,s5
	bne	t4,s6,.L1033
	j	.L1013
.L1057:
	mv	a5,s2
	add	a4,s3,a6
	j	.L1029
.L1026:
	lw	a5,0(a2)
.L1029:
	add	a5,a4,a5
	sb	a1,0(a5)
	addi	a2,a2,4
	bne	a7,a2,.L1026
	addi	a6,a6,1
	bne	t3,a6,.L1027
	j	.L1058
.L1054:
	addi	a0,s7,-2
	addi	a5,s0,-68
	li	t4,1
.L1020:
	add	a7,a0,t1
	mv	a2,t1
	j	.L1019
.L1016:
	addi	a2,a2,1
	beq	a7,a2,.L1059
.L1019:
	add	a1,s3,a2
	lbu	a4,0(a1)
	beq	a4,zero,.L1016
	addi	a3,s0,-104
	mv	a4,s2
	li	a6,0
	j	.L1018
.L1017:
	addi	a3,a3,4
	beq	a5,a3,.L1016
	lw	a4,0(a3)
.L1018:
	add	a4,a1,a4
	lbu	a4,0(a4)
	add	a6,a6,a4
	blt	a6,s9,.L1017
	add	a4,s4,a2
	sb	t4,0(a4)
	addi	a2,a2,1
	bne	a7,a2,.L1019
.L1059:
	add	t1,a0,t1
	addi	t3,t3,1
	add	t1,s8,t1
	bne	t3,s6,.L1020
	mv	a2,s10
	li	a1,0
	mv	a0,s3
	call	memset
	li	t4,1
	mv	a5,t4
	j	.L1024
.L1053:
	mv	a2,s10
	mv	a0,s3
	li	a1,0
	call	memset
	j	.L1013
.L1056:
	call	__stack_chk_fail
	.size	MorphologOpen3x3, .-MorphologOpen3x3
	.align	1
	.globl	CommonCalSwTime
	.type	CommonCalSwTime, @function
CommonCalSwTime:
	addi	sp,sp,-48
	li	a5,4096
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	add	a5,a0,a5
	addi	s0,sp,48
	lw	a4,20(a5)
	lw	a3,44(a5)
	lw	a2,16(a5)
	mv	s2,a0
	lw	a5,40(a5)
	bgt	a4,a3,.L1075
	beq	a4,a3,.L1083
.L1073:
	li	s4,0
	li	a5,0
	li	a4,0
.L1061:
	li	s1,4096
	add	s1,s2,s1
	lw	s6,48(s1)
	lw	a0,-160(s1)
	lw	s5,-144(s1)
	lw	a2,-140(s1)
	lw	a3,-156(s1)
	lw	s9,52(s1)
	lw	s7,568(s1)
	add	a0,s6,a0
	add	s5,a5,s5
	add	a4,a4,a2
	sltu	a1,a0,s6
	add	a3,s9,a3
	sltu	a5,s5,a5
	li	a6,0
	add	s3,a5,a4
	add	a1,a1,a3
	li	a5,0
	addi	a2,s7,1
	srai	a3,a2,31
	sw	a5,72(s1)
	sw	a6,76(s1)
	sw	a5,-40(s1)
	sw	a6,-36(s1)
	sw	a5,80(s1)
	sw	a6,84(s1)
	sw	a5,-120(s1)
	sw	a6,-116(s1)
	sw	zero,-80(s1)
	sw	a5,-128(s1)
	sw	a6,-124(s1)
	sw	zero,-76(s1)
	sw	a5,-32(s1)
	sw	a6,-28(s1)
	sw	a0,-160(s1)
	sw	a1,-156(s1)
	sw	s5,-144(s1)
	sw	s3,-140(s1)
	call	__divdi3
	lw	a4,-132(s1)
	sw	a0,56(s1)
	sw	a1,60(s1)
	lw	a3,-136(s1)
	mv	s8,a0
	bgt	s9,a4,.L1065
	beq	s9,a4,.L1084
.L1064:
	li	a5,4096
	sw	a3,-136(s1)
	sw	a4,-132(s1)
	add	s1,s2,a5
	lw	a2,-72(s1)
	beq	a2,zero,.L1066
	lw	a0,-104(s1)
	lw	a1,-100(s1)
	li	a3,0
	call	__divdi3
	sw	a0,64(s1)
	sw	a1,68(s1)
.L1066:
	li	a5,4096
	add	a5,s2,a5
	lw	a1,-84(a5)
	lw	a0,-88(a5)
	ble	a1,zero,.L1085
.L1077:
	li	s1,4096
	add	s1,s2,s1
	lw	a2,-68(s1)
	li	a3,0
	call	__divdi3
	sw	a0,80(s1)
	sw	a1,84(s1)
.L1067:
	li	a5,4096
	add	a5,s2,a5
	sw	s7,508(a5)
	sw	s6,512(a5)
	sw	s4,516(a5)
	sw	s8,520(a5)
	li	a0,0
	beq	s7,zero,.L1069
	mv	a0,s5
	mv	a1,s3
	mv	a2,s7
	srai	a3,s7,31
	call	__divdi3
.L1069:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,528(a5)
	sw	a0,524(a5)
	bltu	s6,a4,.L1070
	sw	s6,528(a5)
	sw	s7,532(a5)
.L1070:
	li	a5,4096
	add	s2,s2,a5
	lw	a5,536(s2)
	bgtu	a5,s4,.L1060
	sw	s4,536(s2)
	sw	s7,540(s2)
.L1060:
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
.L1084:
	bleu	s6,a3,.L1064
.L1065:
	mv	a4,s9
	mv	a3,s6
	j	.L1064
.L1083:
	bleu	a2,a5,.L1073
.L1075:
	ble	a3,zero,.L1086
.L1076:
	sub	a5,a2,a5
	sgtu	a2,a5,a2
	sub	a4,a4,a3
	sub	a4,a4,a2
	mv	s4,a5
	j	.L1061
.L1086:
	bne	a3,zero,.L1073
	bne	a5,zero,.L1076
	j	.L1073
.L1085:
	bne	a1,zero,.L1067
	bne	a0,zero,.L1077
	j	.L1067
	.size	CommonCalSwTime, .-CommonCalSwTime
	.align	1
	.globl	CommonCalHwTime
	.type	CommonCalHwTime, @function
CommonCalHwTime:
	addi	sp,sp,-32
	li	a4,4096
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	add	a4,a0,a4
	addi	s0,sp,32
	lw	a5,-12(a4)
	lw	a3,12(a4)
	lw	a2,-16(a4)
	lw	a1,8(a4)
	mv	s1,a0
	bgt	a5,a3,.L1096
	beq	a5,a3,.L1100
.L1094:
	li	s3,0
	li	a1,0
	li	a4,0
.L1088:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-152(a5)
	lw	a3,-148(a5)
	lw	s2,564(a5)
	add	a0,a1,a0
	sltu	a1,a0,a1
	add	a4,a4,a3
	add	a1,a1,a4
	sw	s3,480(a5)
	sw	a0,-152(a5)
	sw	a1,-148(a5)
	sw	s2,472(a5)
	li	a5,0
	beq	s2,zero,.L1091
	mv	a2,s2
	srai	a3,s2,31
	call	__divdi3
	mv	a5,a0
.L1091:
	li	a4,4096
	add	s1,s1,a4
	lw	a4,500(s1)
	sw	a5,488(s1)
	bgtu	a4,s3,.L1087
	sw	s3,500(s1)
	sw	s2,504(s1)
.L1087:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L1100:
	bleu	a2,a1,.L1094
.L1096:
	ble	a3,zero,.L1101
.L1097:
	sub	a1,a2,a1
	sgtu	a2,a1,a2
	sub	a4,a5,a3
	sub	a4,a4,a2
	mv	s3,a1
	j	.L1088
.L1101:
	bne	a3,zero,.L1094
	bne	a1,zero,.L1097
	j	.L1094
	.size	CommonCalHwTime, .-CommonCalHwTime
	.section	.rodata.str1.4
	.align	2
.LC108:
	.string	"moveSta: %d"
	.align	2
.LC109:
	.string	"nCurrFrmIdx: %d, SliceType: %d, nFrmCnt: %d, uMaxKeyItl: %d, moveSta: %d, elastPMoveSta: %d"
	.align	2
.LC113:
	.string	"curFrmIdx: %d, MoveStatus: %s, SceneStatus: %s, useIntraRatioFlag: %d, fIntraMbRatio: %d"
	.text
	.align	1
	.globl	CommonCalcFrameStatus
	.type	CommonCalcFrameStatus, @function
CommonCalcFrameStatus:
	addi	sp,sp,-256
	sw	s0,248(sp)
	sw	s2,240(sp)
	sw	s3,236(sp)
	addi	s0,sp,256
	sw	ra,252(sp)
	sw	s1,244(sp)
	sw	s4,232(sp)
	sw	s5,228(sp)
	sw	s6,224(sp)
	sw	s7,220(sp)
	sw	s8,216(sp)
	sw	s9,212(sp)
	sw	s10,208(sp)
	sw	s11,204(sp)
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	mv	s3,a0
	mv	s2,a1
	addi	a4,s0,-168
	lla	a5,.LANCHOR0+804
	lla	a3,.LANCHOR0+904
.L1103:
	lw	a7,0(a5)
	lw	a6,4(a5)
	lw	a0,8(a5)
	lw	a1,12(a5)
	lw	a2,16(a5)
	sw	a7,0(a4)
	sw	a6,4(a4)
	sw	a0,8(a4)
	sw	a1,12(a4)
	sw	a2,16(a4)
	addi	a5,a5,20
	addi	a4,a4,20
	bne	a5,a3,.L1103
	addi	a4,s0,-248
	lla	a5,.LANCHOR0+904
	lla	a3,.LANCHOR0+984
.L1104:
	lw	a6,0(a5)
	lw	a0,4(a5)
	lw	a1,8(a5)
	lw	a2,12(a5)
	sw	a6,0(a4)
	sw	a0,4(a4)
	sw	a1,8(a4)
	sw	a2,12(a4)
	addi	a5,a5,16
	addi	a4,a4,16
	bne	a5,a3,.L1104
	li	a2,4096
	add	a2,s3,a2
	lw	s8,544(a2)
	lw	s10,108(s2)
	mv	s9,zero
	addi	s8,s8,-3
	seqz	s8,s8
	mv	s6,s9
	beq	s10,s8,.L1165
.L1105:
	li	s1,4096
	add	s1,s3,s1
	lw	a1,1176(s1)
	lw	a0,1172(s1)
	call	__addsf3
	lw	a1,1180(s1)
	call	__addsf3
	lw	a1,1140(s1)
	mv	s5,a0
	lw	a0,.LC99
	call	__subsf3
	mv	s4,a0
	lw	a1,1148(s1)
	lw	a0,1144(s1)
	call	__addsf3
	lw	a1,1152(s1)
	call	__addsf3
	lw	a1,1156(s1)
	call	__addsf3
	mv	a1,a0
	mv	a0,s4
	call	__subsf3
	lw	a1,1164(s1)
	mv	s4,a0
	lw	a0,1160(s1)
	call	__addsf3
	lw	a1,1168(s1)
	call	__addsf3
	mv	a1,a0
	mv	a0,s4
	call	__subsf3
	mv	a1,s5
	call	__subsf3
	mv	s7,a0
	beq	s10,s8,.L1166
	lw	s10,564(s1)
	beq	s10,zero,.L1148
	lw	s6,1740(s1)
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	mv	s10,s6
.L1117:
	lw	s4,0(s1)
	li	a5,2
	bleu	s4,a5,.L1167
.L1119:
	mv	a1,s7
	mv	a0,s5
	call	__addsf3
	lw	a1,.LC110
	mv	s1,a0
	li	s5,3
	call	__gtsf2
	bgt	a0,zero,.L1120
	lw	a1,.LC111
	mv	a0,s1
	li	s5,2
	call	__gtsf2
	bgt	a0,zero,.L1120
	lw	a1,.LC112
	mv	a0,s1
	call	__gtsf2
	sgt	s5,a0,zero
.L1120:
	li	a5,4096
	add	a5,s3,a5
	lw	s1,564(a5)
	li	a4,3
	ble	s1,a4,.L1123
	lw	a0,-416(a5)
	lw	a1,.LC105
	call	__gtsf2
	ble	a0,zero,.L1164
	lw	a4,52(s2)
	lw	a3,48(s2)
	lw	a1,56(s2)
	sub	a5,a4,a3
	srai	a2,a5,31
	xor	a5,a2,a5
	sub	a5,a5,a2
	bge	a5,a1,.L1152
	lw	a2,44(s2)
	sub	a4,a4,a2
	srai	a5,a4,31
	xor	a4,a5,a4
	sub	a4,a4,a5
	ble	a1,a4,.L1152
	sub	a3,a3,a2
	srai	a5,a3,31
	xor	a3,a5,a3
	sub	a3,a3,a5
	ble	a1,a3,.L1152
.L1164:
	li	a5,4
	beq	s1,a5,.L1123
	li	a2,16
	addi	a1,s2,60
	addi	a0,s2,64
	call	memmove
	addi	a1,s2,80
	addi	a0,s2,84
	li	a2,16
	call	memmove
	sw	s6,60(s2)
	sw	s5,80(s2)
.L1127:
	li	a5,2
	bleu	s4,a5,.L1168
.L1102:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1169
	lw	ra,252(sp)
	lw	s0,248(sp)
	lw	s1,244(sp)
	lw	s2,240(sp)
	lw	s3,236(sp)
	lw	s4,232(sp)
	lw	s5,228(sp)
	lw	s6,224(sp)
	lw	s7,220(sp)
	lw	s8,216(sp)
	lw	s9,212(sp)
	lw	s10,208(sp)
	lw	s11,204(sp)
	addi	sp,sp,256
	jr	ra
.L1152:
	li	s5,4
	j	.L1164
.L1123:
	li	a4,0
	sub	a5,a4,s1
	slli	a5,a5,2
	add	a5,s2,a5
	li	a3,4096
	sw	s6,76(a5)
	add	a5,s3,a3
	lw	a5,564(a5)
	sub	a5,a4,a5
	slli	a5,a5,2
	add	a5,s2,a5
	sw	s5,96(a5)
	j	.L1127
.L1166:
	lw	a0,.LC99
	mv	a1,s6
	li	s10,4
	call	__subsf3
	lw	s6,.LC100
	mv	s4,a0
	mv	a1,s6
	call	__gesf2
	bge	a0,zero,.L1108
	lw	a0,.LC99
	mv	a1,s9
	call	__subsf3
	mv	a1,s6
	mv	s6,a0
	call	__gesf2
	bge	a0,zero,.L1108
	li	a5,8192
	add	a5,s3,a5
	lbu	a5,-2011(a5)
	beq	a5,zero,.L1170
	lw	s1,-416(s1)
	lw	a1,.LC102
	mv	a0,s1
	call	__gtsf2
	bgt	a0,zero,.L1108
	lw	s11,.LC101
	mv	a0,s4
	li	s10,3
	mv	a1,s11
	call	__gesf2
	bge	a0,zero,.L1108
	mv	a1,s11
	mv	a0,s6
	call	__gesf2
	bge	a0,zero,.L1108
	lw	a1,.LC103
	mv	a0,s1
	call	__gtsf2
	bgt	a0,zero,.L1108
	lw	s11,.LC104
	mv	a0,s4
	li	s10,2
	mv	a1,s11
	call	__gesf2
	bge	a0,zero,.L1108
	mv	a1,s11
	mv	a0,s6
	call	__gesf2
	bge	a0,zero,.L1108
	lw	a1,.LC105
	mv	a0,s1
	li	s10,2
	call	__gtsf2
	bgt	a0,zero,.L1108
	lw	s11,.LC106
	mv	a0,s4
	li	s10,1
	mv	a1,s11
	call	__gesf2
	bge	a0,zero,.L1108
	mv	a1,s11
	mv	a0,s6
	call	__gesf2
	bge	a0,zero,.L1108
	lw	a1,.LC107
	mv	a0,s1
	call	__gtsf2
	sgt	s10,a0,zero
.L1108:
	lw	a5,32(s2)
	lw	a4,36(s2)
	li	s11,1
	remu	a5,a5,a4
	beq	a5,s11,.L1116
	lw	a1,.LC99
	li	s1,4096
	add	s1,s3,s1
	mv	a0,s4
	sw	s10,1740(s1)
	call	__addsf3
	mv	a1,s9
	call	__subsf3
	sw	a0,1744(s1)
	lw	a5,108(s2)
	mv	s6,s10
	bne	a5,s8,.L1163
	lw	a5,32(s2)
	lw	a4,36(s2)
	remu	a5,a5,a4
	beq	a5,s11,.L1116
.L1163:
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	j	.L1117
.L1165:
	lw	a5,32(s2)
	lw	a3,36(s2)
	li	a4,1
	remu	a5,a5,a3
	beq	a5,a4,.L1171
.L1106:
	li	s1,4096
	add	s1,s3,s1
	lw	a1,1312(s1)
	lw	a0,1316(s1)
	call	__addsf3
	lw	a1,1556(s1)
	mv	s6,a0
	lw	a0,1552(s1)
	call	__addsf3
	mv	s9,a0
	j	.L1105
.L1148:
	li	s6,0
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	j	.L1117
.L1116:
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	s4,0(s1)
	li	a5,4096
	add	a5,s3,a5
	li	a4,2
	lw	s6,1740(a5)
	bgtu	s4,a4,.L1119
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1186
	lla	a3,.LANCHOR0+984
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	mv	a1,s6
	lla	a0,.LC108
	call	PRINTK_FLOAT
	lla	a0,.LC11
	mv	s10,s6
	call	_printk
	j	.L1117
.L1171:
	lw	a4,564(a2)
	bne	a4,a5,.L1105
	j	.L1106
.L1170:
	lw	s1,.LC101
	mv	a0,s4
	li	s10,3
	mv	a1,s1
	call	__gesf2
	bge	a0,zero,.L1108
	mv	a1,s1
	mv	a0,s6
	call	__gesf2
	bge	a0,zero,.L1108
	lw	s1,.LC104
	mv	a0,s4
	li	s10,2
	mv	a1,s1
	call	__gesf2
	bge	a0,zero,.L1108
	mv	a1,s1
	mv	a0,s6
	call	__gesf2
	bge	a0,zero,.L1108
	lw	s1,.LC106
	mv	a0,s4
	li	s10,1
	mv	a1,s1
	call	__gesf2
	bge	a0,zero,.L1108
	mv	a1,s1
	mv	a0,s6
	call	__gesf2
	not	s10,a0
	srli	s10,s10,31
	j	.L1108
.L1169:
	call	__stack_chk_fail
.L1168:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1152
	lla	a3,.LANCHOR0+984
	lla	a2,.LC5
	lla	a0,.LC9
	li	s1,4096
	call	_printk
	add	s1,s3,s1
	lw	a1,.LC99
	lw	a0,-416(s1)
	call	__mulsf3
	call	__fixsfsi
	lw	a3,80(s2)
	lw	a2,60(s2)
	li	a6,20
	mul	a3,a3,a6
	li	a4,8192
	add	a4,s3,a4
	lw	a1,564(s1)
	lbu	a4,-2011(a4)
	addi	s1,s0,-248
	mv	a5,a0
	lla	a0,.LC113
	mul	a2,a2,a6
	add	a3,s1,a3
	addi	s1,s0,-168
	add	a2,s1,a2
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L1102
.L1167:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1183
	lla	a3,.LANCHOR0+984
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	li	s4,4096
	add	a5,s3,s4
	lw	a6,1740(a5)
	lw	a1,564(a5)
	lw	a4,36(s2)
	lw	a3,32(s2)
	lw	a2,108(s2)
	mv	a5,s10
	lla	a0,.LC109
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	s4,0(s1)
	j	.L1119
	.size	CommonCalcFrameStatus, .-CommonCalcFrameStatus
	.section	.rodata.str1.4
	.align	2
.LC114:
	.string	"pFrmHorMvHist: %d, pFrmVerMvHist: %d, nSliceType: %d"
	.text
	.align	1
	.globl	CommonProcessFrameMvHist
	.type	CommonProcessFrameMvHist, @function
CommonProcessFrameMvHist:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	ra,44(sp)
	sw	s3,28(sp)
	sw	s5,20(sp)
	addi	s0,sp,48
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	s4,4096
	add	s4,a0,s4
	li	a5,2
	lw	s3,544(s4)
	mv	s1,a0
	mv	s2,a1
	bleu	a4,a5,.L1185
.L1173:
	li	a5,4096
	add	a5,s1,a5
	lw	s5,-348(a5)
	beq	s5,zero,.L1172
	sw	s6,16(sp)
	lw	s6,-344(a5)
	beq	s6,zero,.L1184
	lw	a5,108(s2)
	addi	s3,s3,-3
	seqz	s3,s3
	bne	a5,s3,.L1184
	sw	s7,12(sp)
	sw	s8,8(sp)
	lw	a5,8(s2)
	lw	a0,12(s2)
	li	s3,55
	li	s2,0
	mul	a0,a0,a5
	li	s4,64
	call	__floatsisf
	li	a5,4096
	addi	a5,a5,1188
	lw	s7,.LC99
	mv	s8,a0
	add	s1,s1,a5
	j	.L1178
.L1186:
	lhu	a0,0(s6)
	addi	s2,s2,1
	addi	s5,s5,2
	call	__floatsisf
	mv	a1,s7
	call	__mulsf3
	mv	a1,s8
	call	__divsf3
	sw	a0,256(s1)
	addi	s6,s6,2
	addi	s1,s1,4
.L1178:
	lhu	a0,0(s5)
	call	__floatsisf
	mv	a1,s7
	call	__mulsf3
	mv	a1,s8
	call	__divsf3
	sw	a0,0(s1)
	ble	s2,s3,.L1186
	addi	s2,s2,1
	addi	s5,s5,2
	addi	s1,s1,4
	addi	s6,s6,2
	bne	s2,s4,.L1178
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
.L1172:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	addi	sp,sp,48
	jr	ra
.L1184:
	lw	s6,16(sp)
	j	.L1172
.L1185:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1140
	lla	a3,.LANCHOR0+1008
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a3,108(s2)
	lw	a2,-344(s4)
	lw	a1,-348(s4)
	lla	a0,.LC114
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L1173
	.size	CommonProcessFrameMvHist, .-CommonProcessFrameMvHist
	.align	1
	.globl	CommonReadFrmStat
	.type	CommonReadFrmStat, @function
CommonReadFrmStat:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a5,a0,a5
	lw	a4,564(a5)
	beq	a4,zero,.L1187
	lw	a4,544(a5)
	li	a3,3
	beq	a4,a3,.L1194
	li	a3,0
	li	a2,0
	sw	a3,-332(a5)
	sw	a3,-324(a5)
	sw	a2,-336(a5)
	sw	a2,-328(a5)
	sw	zero,-320(a5)
	li	a3,0
.L1191:
	li	a5,4096
	add	a5,a0,a5
	sw	a3,-316(a5)
	lw	a2,352(a0)
	li	a3,524288
	addi	a3,a3,-1
	and	a2,a2,a3
	sw	a2,-312(a5)
	lw	a2,356(a0)
	addi	a4,a4,-3
	seqz	a4,a4
	and	a2,a2,a3
	sw	a2,-308(a5)
	lw	a2,424(a0)
	and	a2,a2,a3
	sw	a2,-304(a5)
	lw	a2,428(a0)
	and	a3,a2,a3
	sw	a3,-300(a5)
	lw	a3,104(a1)
	bne	a3,a4,.L1187
	lw	a4,460(a0)
	slli	a4,a4,7
	srli	a4,a4,7
	sw	a4,-296(a5)
.L1187:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L1194:
	lw	a3,464(a0)
	lw	a6,468(a0)
	li	a2,131072
	andi	a3,a3,2047
	sw	a3,-332(a5)
	sw	a6,-336(a5)
	lw	a3,472(a0)
	lw	a6,476(a0)
	addi	a2,a2,-1
	andi	a3,a3,1023
	sw	a3,-324(a5)
	sw	a6,-328(a5)
	lw	a3,432(a0)
	and	a3,a3,a2
	sw	a3,-320(a5)
	lw	a3,436(a0)
	and	a3,a3,a2
	j	.L1191
	.size	CommonReadFrmStat, .-CommonReadFrmStat
	.section	.rodata.str1.4
	.align	2
.LC115:
	.string	"FrmHistBuf[%d]"
	.align	2
.LC116:
	.string	"%s: %s <%s:%u>: FrmHist.pAddrVir is NULL!\n"
	.text
	.align	1
	.globl	CommonReadFrmHist
	.type	CommonReadFrmHist, @function
CommonReadFrmHist:
	addi	sp,sp,-1232
	sw	s0,1224(sp)
	sw	s1,1220(sp)
	sw	s5,1204(sp)
	sw	ra,1228(sp)
	sw	s2,1216(sp)
	sw	s11,1180(sp)
	addi	s0,sp,1232
	li	a5,4096
	add	a5,a0,a5
	lw	a3, 736(tp)
	sw	a3, -68(s0)
	li	a3, 0
	lw	a3,-464(a5)
	lbu	a4,555(a5)
	mv	s1,a0
	sw	a3,-1212(s0)
	lw	a3,8(a1)
	mv	s5,a1
	sw	a3,-1208(s0)
	lw	a3,12(a1)
	sw	a3,-1216(s0)
	lw	a3,108(a1)
	sw	a3,-1220(s0)
	bne	a4,zero,.L1196
	lw	s11,-1676(a5)
	addi	s2,a0,1308
	addi	s2,s2,1092
.L1197:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,564(a5)
	beq	a5,zero,.L1195
	li	a5,4096
	addi	a5,a5,-448
	add	a5,s1,a5
	beq	a5,zero,.L1195
	lw	a5,20(s2)
	beq	a5,zero,.L1287
	li	a5,4096
	sw	s4,1208(sp)
	mv	s4,a5
	addi	s4,s4,1136
	addi	a5,a5,608
	sw	s3,1212(sp)
	sw	s6,1200(sp)
	sw	s7,1196(sp)
	sw	s8,1192(sp)
	sw	s9,1188(sp)
	sw	s10,1184(sp)
	add	a5,s1,a5
	add	s4,s1,s4
.L1206:
	mv	a0,a5
	li	a2,44
	li	a1,0
	call	memset
	addi	a5,a0,44
	bne	a5,s4,.L1206
	li	s4,4096
	add	s4,s1,s4
	li	a5,255
	sh	a5,1670(s4)
	lw	a2,8(s2)
	lw	a0,-1212(s0)
	li	a3,0
	mv	a1,s11
	call	__EncAdapterMemFlushCache
	lw	a4,544(s4)
	addi	a5,s11,744
	addi	a2,s11,512
	addi	a3,s11,616
	sw	a5,-344(s4)
	sw	s11,-360(s4)
	sw	a2,-352(s4)
	sw	a3,-348(s4)
	li	a5,3
	bne	a4,a5,.L1207
	addi	a5,s11,856
	sw	a5,-356(s4)
.L1207:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-292(a5)
	li	a2,1020
	li	a1,0
	addi	a0,s0,-1104
	call	memset
	lhu	a0,0(s11)
	addi	s3,s0,-1104
	addi	a1,s11,2
	sw	a0,-1104(s0)
	addi	a5,s0,-1100
	li	a2,1
	li	a7,255
.L1208:
	lhu	a6,0(a1)
	lw	a4,-4(a5)
	addi	a2,a2,1
	add	a0,a0,a6
	add	a4,a4,a6
	sw	a4,0(a5)
	addi	a1,a1,2
	addi	a5,a5,4
	bne	a2,a7,.L1208
	addi	s4,s0,-1168
	mv	a4,s4
	lla	a5,.LANCHOR0+1056
	lla	a2,.LANCHOR0+1120
.L1209:
	lw	t1,0(a5)
	lw	a7,4(a5)
	lw	a6,8(a5)
	lw	a1,12(a5)
	sw	t1,0(a4)
	sw	a7,4(a4)
	sw	a6,8(a4)
	sw	a1,12(a4)
	addi	a5,a5,16
	addi	a4,a4,16
	bne	a5,a2,.L1209
	call	__floatunsisf
	sw	a0,-1204(s0)
	li	s2,0
	li	s10,0
	li	s9,4096
	li	s8,16
	li	s7,255
	j	.L1215
.L1211:
	addi	s10,s10,1
	addi	s3,s3,4
	beq	s10,s7,.L1216
.L1215:
	lw	a0,0(s3)
	call	__floatunsisf
	lw	a1,-1204(s0)
	call	__divsf3
	slli	a5,s2,2
	add	a5,s4,a5
	mv	s6,a0
	lw	a0,0(a5)
	mv	a1,s6
	call	__ltsf2
	blt	a0,zero,.L1210
	lla	a5,.LC117
	lw	a1,0(a5)
	mv	a0,s6
	call	__gesf2
	blt	a0,zero,.L1211
.L1210:
	add	a5,s1,s2
	add	a5,s9,a5
	sb	s10,1704(a5)
	addi	s2,s2,1
	bne	s2,s8,.L1211
.L1216:
	lw	a5,184(s5)
	lw	a3,-1220(s0)
	li	a4,1
	addi	a5,a5,-3
	andi	a0,a3,-17
	li	a2,0
	bleu	a5,a4,.L1214
	li	t4,16384
	li	t1,4096
	li	t5,-858992640
	add	t4,s1,t4
	add	a1,s1,t1
	addi	t5,t5,-819
	li	a7,119
	li	t3,256
	li	a6,2
	li	t6,44
.L1225:
	lhu	t0,0(s11)
	ble	a2,a7,.L1217
	lw	a4,1132(a1)
	lw	a5,1128(a1)
	add	a4,a4,t0
	sw	a4,1132(a1)
	lhu	a4,0(s11)
	add	a5,a5,a4
	sw	a5,1128(a1)
	lhu	a5,0(s11)
	beq	a5,zero,.L1219
.L1218:
	lbu	a4,1670(a1)
	ble	a4,a2,.L1222
	mv	a4,a2
.L1222:
	lbu	a5,1671(a1)
	sb	a4,1670(a1)
	bge	a5,a2,.L1223
	mv	a5,a2
.L1223:
	sb	a5,1671(a1)
.L1219:
	bne	a0,a6,.L1224
.L1220:
	lbu	a5,452(t4)
	beq	a5,zero,.L1224
	lhu	a5,0(s11)
	lw	a4,-292(a1)
	mul	a5,a5,a2
	add	a5,a5,a4
	sw	a5,-292(a1)
.L1224:
	addi	a2,a2,1
	addi	s11,s11,2
	bne	a2,t3,.L1225
.L1214:
	lw	a4,-1216(s0)
	lw	a5,-1208(s0)
	li	s3,10
	li	s10,0
	mul	a5,a5,a4
	mv	s2,zero
	mv	a0,a5
	sw	a5,-1216(s0)
	call	__floatunsisf
	li	a5,4096
	mv	s4,a5
	mv	s6,a5
	li	a4,4096
	addi	a5,a5,648
	lw	s9,.LC118
	lw	s8,.LC99
	addi	s4,s4,1140
	addi	s6,s6,1176
	add	s11,s1,a5
	add	a5,s1,a4
	mv	s7,a0
	add	s4,s1,s4
	add	s6,s1,s6
	sw	a5,-1208(s0)
	sw	zero,-1204(s0)
.L1231:
	lw	a0,0(s11)
	call	__floatsisf
	mv	a1,s8
	call	__mulsf3
	mv	a1,s7
	call	__divsf3
	mv	a1,a0
	sw	a1,0(s4)
	mv	a0,s2
	call	__addsf3
	mv	a1,s9
	mv	s2,a0
	call	__gtsf2
	ble	a0,zero,.L1226
	bne	s10,zero,.L1228
	lw	a5,-1208(s0)
	addi	a4,s3,-10
	sb	a4,1670(a5)
.L1228:
	lla	a5,.LC119
	lw	a1,0(a5)
	mv	a0,s2
	li	s10,1
	call	__gtsf2
	ble	a0,zero,.L1226
	lw	a5,-1204(s0)
	bne	a5,zero,.L1230
	lw	a5,-1208(s0)
	sb	s3,1671(a5)
.L1230:
	li	s10,1
	sw	s10,-1204(s0)
.L1226:
	addi	s3,s3,10
	addi	s11,s11,44
	andi	s3,s3,0xff
	addi	s4,s4,4
	bne	s6,s11,.L1231
	li	a3,4096
	add	a3,s1,a3
	lbu	a4,1671(a3)
	li	a2,120
	mv	a5,a4
	bleu	a4,a2,.L1233
	mv	a5,a2
.L1233:
	li	a4,4096
	add	a4,s1,a4
	lbu	a4,1670(a4)
	andi	a2,a5,0xff
	bgeu	a2,a4,.L1234
	mv	a5,a4
.L1234:
	li	a4,4096
	sb	a5,1671(a3)
	add	a5,s1,a4
	lbu	a4,1672(a5)
	li	a3,4096
	addi	a3,a3,612
	sb	a4,1673(a5)
	add	a3,s1,a3
	li	s2,0
	li	s3,0
	li	s4,1
	li	a2,10
.L1235:
	lw	a5,0(a3)
	addi	a3,a3,4
	mul	a5,s4,a5
	addi	s4,s4,1
	srai	a4,a5,31
	add	a5,s2,a5
	add	a4,s3,a4
	sltu	s3,a5,s2
	add	s3,s3,a4
	mv	s2,a5
	bne	s4,a2,.L1235
	li	s6,4096
	add	s6,s1,s6
	lw	a2,648(s6)
	mv	a0,a5
	mv	a1,s3
	srai	a3,a2,31
	call	__udivdi3
	li	a1,4096
	addi	a1,a1,652
	sb	a0,1672(s6)
	add	a1,s1,a1
	li	a2,20
	li	a0,130
.L1236:
	mv	a4,s4
	mv	a3,a1
.L1237:
	lw	a5,0(a3)
	addi	a3,a3,4
	mul	a5,a4,a5
	addi	a4,a4,1
	add	a5,s2,a5
	sltu	s2,a5,s2
	add	s3,s2,s3
	mv	s2,a5
	bne	a2,a4,.L1237
	addi	a2,a2,10
	addi	a1,a1,44
	addi	s4,s4,10
	bne	a2,a0,.L1236
	lw	a2,-1216(s0)
	mv	a0,a5
	mv	a1,s3
	li	s2,4096
	li	a3,0
	add	s2,s1,s2
	call	__udivdi3
	lbu	a5,1748(s2)
	sb	a0,1136(s2)
	beq	a5,zero,.L1239
	lw	a4,156(s5)
	li	a3,52
	addi	a5,s1,1724
	mul	a4,a4,a3
	add	a5,a5,a4
	lw	s4,20(a5)
	beq	s4,zero,.L1239
	sw	zero,-1192(s0)
	sw	zero,-1188(s0)
	sw	zero,-1184(s0)
	sw	zero,-1180(s0)
	sw	zero,-1176(s0)
	sw	zero,-1172(s0)
	lw	a2,8(a5)
	lw	a0,-1212(s0)
	li	a3,0
	mv	a1,s4
	call	__EncAdapterMemFlushCache
	lw	s8,1752(s2)
	beq	s8,zero,.L1239
	lw	a1,1756(s2)
	slli	s7,a1,1
	add	s7,s7,a1
	slli	s7,s7,3
	beq	a1,zero,.L1239
	li	s6,0
	addi	a3,s0,-1192
	addi	a4,s0,-1180
.L1242:
	mv	a5,s4
	li	a2,0
.L1241:
	lbu	s3,0(a5)
	lbu	s2,1(a5)
	lbu	t2,2(a5)
	lbu	t0,3(a5)
	lbu	t6,4(a5)
	lbu	t5,5(a5)
	lbu	t4,6(a5)
	lbu	t3,7(a5)
	lbu	a7,9(a5)
	lbu	a6,10(a5)
	lbu	a0,11(a5)
	lbu	t1,8(a5)
	sb	a7,9(a3)
	sb	a6,10(a3)
	sb	a0,11(a3)
	sb	s3,0(a3)
	sb	s2,1(a3)
	sb	t2,2(a3)
	sb	t0,3(a3)
	sb	t6,4(a3)
	sb	t5,5(a3)
	sb	t4,6(a3)
	sb	t3,7(a3)
	sb	t1,8(a3)
	lbu	s3,12(a5)
	lbu	s2,13(a5)
	lbu	t2,14(a5)
	lbu	t0,15(a5)
	lbu	t6,16(a5)
	lbu	t5,17(a5)
	lbu	t4,18(a5)
	lbu	t3,19(a5)
	lbu	t1,20(a5)
	lbu	a7,21(a5)
	lbu	a6,22(a5)
	lbu	a0,23(a5)
	addi	a2,a2,1
	sb	s3,0(a4)
	sb	s2,1(a4)
	sb	t2,2(a4)
	sb	t0,3(a4)
	sb	t6,4(a4)
	sb	t5,5(a4)
	sb	t4,6(a4)
	sb	t3,7(a4)
	sb	t1,8(a4)
	sb	a7,9(a4)
	sb	a6,10(a4)
	sb	a0,11(a4)
	addi	a5,a5,24
	bne	a2,a1,.L1241
	addi	s6,s6,1
	add	s4,s4,s7
	bne	s6,s8,.L1242
.L1239:
	mv	a1,s5
	mv	a0,s1
	call	CommonProcessFrameMvHist
	mv	a1,s5
	mv	a0,s1
	call	CommonCalcFrameStatus
	lw	s3,1212(sp)
	lw	s4,1208(sp)
	lw	s6,1200(sp)
	lw	s7,1196(sp)
	lw	s8,1192(sp)
	lw	s9,1188(sp)
	lw	s10,1184(sp)
.L1195:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1288
	lw	ra,1228(sp)
	lw	s0,1224(sp)
	lw	s1,1220(sp)
	lw	s2,1216(sp)
	lw	s5,1204(sp)
	lw	s11,1180(sp)
	addi	sp,sp,1232
	jr	ra
.L1196:
	sw	s3,1212(sp)
	li	s3,4096
	addi	s3,s3,-1204
	sw	s4,1208(sp)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	add	s3,a0,s3
	lw	a3,20(s3)
	lw	s2,-468(a5)
	li	s4,0
	li	a4,0
	beq	a3,zero,.L1202
.L1198:
	li	a5,1
	addi	s3,s3,412
	beq	s4,a5,.L1201
	lw	a3,20(s3)
	mv	s4,a5
	beq	a3,zero,.L1202
.L1201:
	bne	a4,zero,.L1286
	lw	s11,124(s2)
	lw	s3,1212(sp)
	lw	s4,1208(sp)
	addi	s2,s2,104
	j	.L1197
.L1286:
	lw	s3,1212(sp)
	lw	s4,1208(sp)
	j	.L1195
.L1202:
	mv	a2,s4
	lla	a1,.LC115
	addi	a0,s0,-84
	call	sprintf
	li	a1,4096
	lw	a2,4(s3)
	addi	a1,a1,-464
	addi	a7,s0,-84
	add	a1,s1,a1
	mv	a0,s3
	li	a6,8
	li	a5,0
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	beq	a0,zero,.L1199
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1289
	li	a4,1
	j	.L1198
.L1217:
	mulhu	a4,a2,t5
	srli	a4,a4,3
	mul	s2,a4,t6
	slli	a5,a4,1
	slli	t2,a4,2
	add	a5,a5,a4
	add	t2,t2,a4
	slli	a5,a5,2
	slli	t2,t2,1
	sub	a5,a5,a4
	sub	a4,a2,t2
	add	a5,a5,a4
	add	s2,s1,s2
	add	s2,t1,s2
	lw	a4,648(s2)
	slli	a5,a5,2
	add	a5,s1,a5
	add	a4,a4,t0
	sw	a4,648(s2)
	add	a5,a5,t1
	lw	a4,608(a5)
	lhu	t0,0(s11)
	add	a4,a4,t0
	sw	a4,608(a5)
	lhu	a5,0(s11)
	bne	a5,zero,.L1218
	beq	a0,a6,.L1220
	addi	a2,a2,1
	addi	s11,s11,2
	j	.L1225
.L1199:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,716(a5)
	lw	a3,8(s3)
	add	a4,a4,a3
	sw	a4,716(a5)
	li	a4,1
	j	.L1198
.L1287:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L1195
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1045
	lla	a3,.LANCHOR0+1036
	lla	a2,.LC5
	lla	a0,.LC116
	call	_printk
	j	.L1195
.L1288:
	sw	s3,1212(sp)
	sw	s4,1208(sp)
	sw	s6,1200(sp)
	sw	s7,1196(sp)
	sw	s8,1192(sp)
	sw	s9,1188(sp)
	sw	s10,1184(sp)
	call	__stack_chk_fail
.L1289:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1063
	addi	a5,s0,-84
	lla	a3,.LANCHOR0+1036
	lla	a2,.LC5
	lla	a0,.LC57
	call	_printk
	li	a4,1
	j	.L1198
	.size	CommonReadFrmHist, .-CommonReadFrmHist
	.align	1
	.globl	CommonUpdateMvStInfo
	.type	CommonUpdateMvStInfo, @function
CommonUpdateMvStInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a6,0(a3)
	lw	a5,4(a3)
	srai	a7,a6,31
	srai	a3,a5,31
	xor	a6,a7,a6
	xor	a5,a3,a5
	sub	a6,a6,a7
	sub	a5,a5,a3
	bge	a6,a5,.L1291
	mv	a6,a5
.L1291:
	ble	a2,zero,.L1292
	li	a5,0
	j	.L1294
.L1293:
	addi	a1,a1,4
	beq	a2,a5,.L1298
.L1294:
	lw	a3,0(a1)
	slli	a7,a5,2
	addi	a5,a5,1
	blt	a3,a6,.L1293
.L1297:
	add	a0,a0,a7
.L1292:
	lw	a5,0(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	add	a5,a5,a4
	sw	a5,0(a0)
	addi	sp,sp,16
	jr	ra
.L1298:
	addi	a7,a7,4
	j	.L1297
	.size	CommonUpdateMvStInfo, .-CommonUpdateMvStInfo
	.section	.rodata.str1.4
	.align	2
.LC120:
	.string	"nIntraMbNum = %d, nInterMbNum = %d, mbNum:%d"
	.text
	.align	1
	.globl	CommonMbMvStatInfo
	.type	CommonMbMvStatInfo, @function
CommonMbMvStatInfo:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	ra,76(sp)
	addi	s0,sp,80
	lw	a3,0(a1)
	li	a4,4096
	add	a4,a0,a4
	srai	a7,a3,31
	xor	a5,a7,a3
	sub	a5,a5,a7
	srai	a5,a5,2
	mul	a5,a5,a2
	mv	s1,a2
	lw	a2,-196(a4)
	lw	a6,4(a1)
	mv	s2,a0
	lw	a0, 736(tp)
	sw	a0, -36(s0)
	li	a0, 0
	lw	t1,-192(a4)
	srai	a0,a6,2
	srai	a3,a3,2
	srai	a6,a6,31
	add	a5,a5,a2
	sw	a5,-196(a4)
	lw	a5,4(a1)
	xor	a3,a7,a3
	xor	a0,a6,a0
	srai	a2,a5,31
	xor	a5,a2,a5
	sub	a5,a5,a2
	srai	a5,a5,2
	mul	a5,a5,s1
	li	a2,4096
	sub	a3,a3,a7
	addi	a2,a2,-288
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	sw	zero,-52(s0)
	sw	zero,-48(s0)
	add	a5,a5,t1
	sw	a5,-192(a4)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	sub	a5,a0,a6
	lw	a7,-188(a4)
	add	a2,s2,a2
	bge	a3,a5,.L1300
	mv	a3,a5
.L1300:
	ble	a7,zero,.L1301
	li	a6,0
	addi	a4,s0,-64
	li	a5,0
	ble	a3,a6,.L1313
.L1302:
	addi	a5,a5,1
	beq	a7,a5,.L1314
	lw	a6,0(a4)
	addi	a4,a4,4
	bgt	a3,a6,.L1302
.L1313:
	slli	a5,a5,2
	add	a2,a2,a5
.L1301:
	lw	a5,0(a2)
	li	a4,1
	add	a5,a5,s1
	sw	a5,0(a2)
	lw	a5,8(a1)
	beq	a5,a4,.L1315
.L1305:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-180(a5)
	add	a4,a4,s1
	sw	a4,-180(a5)
.L1306:
	li	a4,8192
	add	a4,s2,a4
	li	a3,1
	li	a5,4096
	sb	a3,-2011(a4)
	add	a5,s2,a5
	lw	a4,544(a5)
	andi	a4,a4,-3
	beq	a4,zero,.L1316
.L1308:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L1317
.L1299:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1318
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	addi	sp,sp,80
	jr	ra
.L1316:
	lbu	a4,20(a1)
	lw	a3,-316(a5)
	mul	a4,a4,s1
	add	a4,a4,a3
	sw	a4,-316(a5)
	lw	a4,0(a1)
	bne	a4,zero,.L1308
	lw	a4,4(a1)
	bne	a4,zero,.L1308
	lw	a4,-320(a5)
	add	a4,a4,s1
	sw	a4,-320(a5)
	j	.L1308
.L1314:
	slli	a7,a7,2
	add	a2,a2,a7
	lw	a5,0(a2)
	li	a4,1
	add	a5,a5,s1
	sw	a5,0(a2)
	lw	a5,8(a1)
	bne	a5,a4,.L1305
.L1315:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-176(a5)
	add	a4,a4,s1
	sw	a4,-176(a5)
	j	.L1306
.L1318:
	sw	s3,60(sp)
	call	__stack_chk_fail
.L1317:
	sw	s3,60(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-900
	lla	a3,.LANCHOR0+1120
	lla	a2,.LC5
	li	s3,4096
	lla	a0,.LC9
	call	_printk
	add	s2,s2,s3
	lw	a2,-180(s2)
	lw	a1,-176(s2)
	mv	a3,s1
	lla	a0,.LC120
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	s3,60(sp)
	j	.L1299
	.size	CommonMbMvStatInfo, .-CommonMbMvStatInfo
	.section	.rodata.str1.4
	.align	2
.LC121:
	.string	"nInterMbNum = %d, uTotalMbNum = %d, nSkipCuNum = %d, nZeroMvNum = %d"
	.align	2
.LC122:
	.string	"curFrmIdx: %d, avgMvX = %d, (avgMvX/%d) = %d,  avgMvY = %d, (avgMvX/%d) = %d"
	.align	2
.LC123:
	.string	"skipRatio(*100) = %d, intraRatio(*100) = %d, interRatio(*100) = %d, zeroMvRatio(*100) = %d"
	.text
	.align	1
	.globl	CommonFrameMvStatInfo
	.type	CommonFrameMvStatInfo, @function
CommonFrameMvStatInfo:
	addi	sp,sp,-48
	li	a5,4096
	sw	s0,40(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	add	a5,a0,a5
	addi	s0,sp,48
	lw	s7,-180(a5)
	lw	s6,12(a1)
	lw	a5,8(a1)
	mv	s3,a0
	li	a4,1
	mul	s6,s6,a5
	beq	s7,zero,.L1320
	mv	a4,s7
.L1320:
	li	a5,4096
	add	a5,s3,a5
	lw	s4,-184(a5)
	lw	s5,-196(a5)
	lw	a2,-192(a5)
	lw	s9,-288(a5)
	lw	s8,-320(a5)
	mul	s5,s4,s5
	lw	a3,-172(a5)
	add	s9,s8,s9
	sw	s9,-288(a5)
	mul	s4,s4,a2
	div	s5,s5,a4
	div	s4,s4,a4
	ble	a3,zero,.L1321
	li	a4,4096
	mv	s2,a4
	addi	s2,s2,-284
	addi	a4,a4,-288
	slli	a3,a3,2
	add	a4,s3,a4
	add	s2,s3,s2
	sw	s10,0(sp)
	add	a4,a4,a3
	mv	s1,s2
	mv	a5,s9
	li	a0,0
	j	.L1323
.L1332:
	lw	a5,0(s1)
	addi	s1,s1,4
.L1323:
	add	a0,a0,a5
	bne	a4,s1,.L1332
	call	__floatsisf
	mv	s10,a0
	j	.L1324
.L1333:
	lw	s9,0(s2)
	addi	s2,s2,4
.L1324:
	mv	a0,s9
	call	__floatsisf
	mv	a1,s10
	call	__divsf3
	sw	a0,60(s2)
	bne	s2,s1,.L1333
	lw	s10,0(sp)
.L1321:
	li	s1,4096
	add	s1,s3,s1
	sw	s5,-232(s1)
	sw	s4,-228(s1)
	mv	a0,s6
	call	__floatunsisf
	mv	s2,a0
	lw	a0,-176(s1)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	li	s4,2
	call	__floatunsisf
	mv	a1,s2
	call	__divsf3
	mv	a5,a0
	lw	a0,-316(s1)
	sw	a5,-416(s1)
	call	__floatunsisf
	mv	a1,s2
	call	__divsf3
	sw	a0,-420(s1)
	mv	a0,s7
	call	__floatunsisf
	mv	a1,s2
	call	__divsf3
	mv	s3,a0
	mv	a0,s8
	call	__floatunsisf
	mv	a1,s2
	call	__divsf3
	lw	a5,0(s5)
	sw	s3,-436(s1)
	sw	a0,-396(s1)
	mv	s2,a0
	bleu	a5,s4,.L1334
.L1319:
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
.L1334:
	lla	s7,CDC_LOG_LEVEL_NAME
	lw	a1,8(s7)
	li	a4,4096
	addi	a4,a4,-865
	lla	a3,.LANCHOR0+1140
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a4,-320(s1)
	lw	a3,-316(s1)
	lw	a1,-180(s1)
	mv	a2,s6
	lla	a0,.LC121
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s4,.L1319
	lw	a1,8(s7)
	li	a4,4096
	addi	a4,a4,-861
	lla	a3,.LANCHOR0+1140
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a6,-184(s1)
	lw	a5,-228(s1)
	lw	a2,-232(s1)
	lw	a1,564(s1)
	div	a7,a5,a6
	mv	a3,a6
	lla	a0,.LC122
	div	a4,a2,a6
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s4,.L1319
	lw	a1,8(s7)
	li	a4,4096
	addi	a4,a4,-854
	lla	a3,.LANCHOR0+1140
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,.LC99
	mv	a0,s2
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC99
	mv	a5,a0
	mv	a0,s3
	mv	s3,a5
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC99
	mv	s2,a0
	lw	a0,-416(s1)
	call	__mulsf3
	call	__fixsfsi
	mv	a5,a0
	lw	a1,.LC99
	lw	a0,-420(s1)
	mv	s1,a5
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	mv	a4,s3
	mv	a3,s2
	mv	a2,s1
	lla	a0,.LC123
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L1319
	.size	CommonFrameMvStatInfo, .-CommonFrameMvStatInfo
	.align	1
	.globl	CommonIntraRefreshCfg
	.type	CommonIntraRefreshCfg, @function
CommonIntraRefreshCfg:
	addi	sp,sp,-32
	li	a5,4096
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	add	a5,a0,a5
	addi	s0,sp,32
	lw	a2,544(a5)
	li	a5,3
	lw	a4,8(a1)
	lw	a6,12(a1)
	mv	s1,a0
	li	a3,0
	bne	a2,a5,.L1336
	srli	a4,a4,1
	srli	a6,a6,1
	li	a3,1
.L1336:
	li	a5,8192
	add	a5,s1,a5
	lw	a2,-1848(a5)
	beq	a2,zero,.L1337
	lw	a2,108(a1)
	beq	a3,a2,.L1338
.L1337:
	lw	a5,40(s1)
	slli	a5,a5,2
	srli	a5,a5,2
	sw	a5,40(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L1338:
	sw	s2,16(sp)
	sw	s4,8(sp)
	lw	s2,-1840(a5)
	li	a3,1
	lw	s4,-1844(a5)
	beq	s2,a3,.L1356
	ble	s4,zero,.L1344
	bgtu	s4,a6,.L1344
	mv	a0,s4
	sw	s3,12(sp)
	sw	s5,4(sp)
	remu	s3,a4,s4
	divu	s5,a4,s4
	call	__floatsisf
	mv	a1,a0
	lw	a0,.LC117
	call	__divsf3
.L1342:
	li	a5,4096
	add	a5,s1,a5
	sw	a0,596(a5)
	lw	a3,592(a5)
	beq	s3,zero,.L1357
	bleu	s3,a3,.L1347
	addi	s5,s5,1
	lw	s3,12(sp)
	mul	a1,s5,a3
	add	a4,s5,a1
	lw	s5,4(sp)
.L1346:
	addi	a3,a3,1
	sltu	s4,a3,s4
	neg	s4,s4
	li	a2,4096
	and	a3,a3,s4
	add	a2,s1,a2
	sw	a3,592(a2)
	addi	a5,s2,-1
	lw	a3,40(s1)
	seqz	a5,a5
	neg	a5,a5
	andi	a5,a5,3
	xori	a5,a5,2
	slli	a3,a3,2
	slli	a5,a5,30
	srli	a3,a3,2
	or	a5,a3,a5
	sw	a5,40(s1)
	addi	a4,a4,-1
	sb	a4,40(s1)
	sb	a1,42(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L1344:
	li	a3,8192
	add	a3,s1,a3
	li	s4,1
	li	a5,4096
	sw	s4,-1844(a3)
	add	a5,s1,a5
	lw	a2,.LC117
	lw	a3,592(a5)
	sw	a2,596(a5)
.L1343:
	mul	a1,a3,a4
	add	a4,a1,a4
	j	.L1346
.L1356:
	ble	s4,zero,.L1341
	bleu	s4,a4,.L1358
.L1341:
	lw	a2,.LC117
	li	a4,8192
	add	a4,s1,a4
	li	a3,1
	li	a5,4096
	sw	a3,-1844(a4)
	add	a5,s1,a5
	lw	a3,592(a5)
	mv	a4,a6
	sw	a2,596(a5)
	mv	s4,s2
	j	.L1343
.L1347:
	beq	s3,a3,.L1359
	mul	a1,s5,a3
	add	a1,a1,s3
	add	a4,a1,s5
	lw	s3,12(sp)
	lw	s5,4(sp)
	j	.L1346
.L1358:
	mv	a0,s4
	sw	s3,12(sp)
	sw	s5,4(sp)
	remu	s3,a6,s4
	divu	s5,a6,s4
	call	__floatsisf
	mv	a1,a0
	lw	a0,.LC117
	call	__divsf3
	j	.L1342
.L1359:
	addi	a1,s5,1
	mul	a1,a1,a3
	lw	s3,12(sp)
	add	a4,a1,s5
	lw	s5,4(sp)
	j	.L1346
.L1357:
	mv	a4,s5
	lw	s3,12(sp)
	lw	s5,4(sp)
	j	.L1343
	.size	CommonIntraRefreshCfg, .-CommonIntraRefreshCfg
	.align	1
	.globl	CommonDynamicMeCfg
	.type	CommonDynamicMeCfg, @function
CommonDynamicMeCfg:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	add	a5,a0,a5
	addi	s0,sp,16
	lw	a2,544(a5)
	li	a3,3
	lw	a4,8(a1)
	lw	a5,108(a1)
	beq	a2,a3,.L1366
	bne	a5,zero,.L1362
	mv	a5,a4
.L1363:
	li	a3,7
	bgtu	a4,a3,.L1367
.L1362:
	li	a5,4096
	add	a0,a0,a5
	sh	zero,1760(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L1367:
	slli	a1,a5,3
	slli	a3,a5,1
	slli	a2,a5,2
	sub	a1,a1,a5
	add	a3,a3,a5
	add	a2,a2,a5
	slli	t3,a1,4
	slli	t1,a5,5
	slli	a7,a3,4
	slli	a6,a5,6
	li	a4,4096
	slli	a3,a3,5
	slli	a2,a2,4
	add	a4,a0,a4
	srli	t3,t3,4
	srli	a1,a1,4
	srli	a5,a5,4
	srli	t1,t1,4
	srli	a7,a7,4
	srli	a3,a3,4
	srli	a0,a6,4
	srli	a2,a2,4
	sw	t3,1792(a4)
	sw	a1,1768(a4)
	sh	zero,1760(a4)
	sw	a5,1764(a4)
	sw	t1,1772(a4)
	sw	a7,1776(a4)
	sw	a3,1788(a4)
	sw	a0,1780(a4)
	sw	a2,1784(a4)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L1366:
	li	a3,1
	bne	a5,a3,.L1362
	srli	a5,a4,1
	j	.L1363
	.size	CommonDynamicMeCfg, .-CommonDynamicMeCfg
	.align	1
	.globl	CommonSetFrame3dFilterParam
	.type	CommonSetFrame3dFilterParam, @function
CommonSetFrame3dFilterParam:
	li	a5,4096
	add	a5,a0,a5
	li	a4,4096
	lbu	a2,1858(a5)
	li	a3,1
	li	a7,770
	addi	a4,a4,-1020
	li	a6,16
	sh	a7,1870(a5)
	sh	a4,1872(a5)
	sb	a6,1874(a5)
	sb	a3,1856(a5)
	sb	a3,1869(a5)
	bne	a2,zero,.L1369
	li	a4,4096
	addi	a4,a4,-500
	li	a1,10
	li	a2,1031
	li	a3,6
	sh	a4,1876(a5)
	sb	a1,1885(a5)
	sh	a2,1886(a5)
	sb	a3,1875(a5)
	ret
.L1369:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lbu	t6,.LANCHOR1
	lbu	t5,.LANCHOR1+1
	lbu	t4,.LANCHOR1+2
	lbu	t3,.LANCHOR1+3
	lbu	t1,.LANCHOR1+4
	lbu	a7,.LANCHOR1+5
	lbu	a6,.LANCHOR1+6
	lbu	a4,.LANCHOR1+8
	lbu	a2,.LANCHOR1+7
	sb	t6,1875(a5)
	sb	t5,1876(a5)
	sb	t4,1877(a5)
	sb	t3,1878(a5)
	sb	t1,1879(a5)
	sb	a7,1880(a5)
	sb	a6,1881(a5)
	lbu	s1,.LANCHOR1+9
	lbu	t2,.LANCHOR1+12
	lbu	t0,.LANCHOR1+13
	lbu	t6,.LANCHOR1+14
	lbu	t5,.LANCHOR1+15
	lbu	t4,.LANCHOR1+16
	lbu	t3,.LANCHOR1+17
	lbu	t1,.LANCHOR1+18
	lbu	a7,.LANCHOR1+19
	lbu	a6,.LANCHOR1+20
	sb	a2,1882(a5)
	lbu	a2,.LANCHOR1+21
	sb	a4,1883(a5)
	lbu	a4,.LANCHOR1+22
	sb	s1,1884(a5)
	sb	t2,1885(a5)
	sb	t0,1886(a5)
	sb	t6,1887(a5)
	sb	t5,1888(a5)
	sb	t4,1889(a5)
	sb	t3,1890(a5)
	sb	t1,1891(a5)
	sb	a7,1892(a5)
	sb	a6,1893(a5)
	sb	a2,1894(a5)
	sb	a4,1895(a5)
	lw	a5,60(a1)
	bleu	a5,a3,.L1374
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1374:
	li	a5,4096
	addi	a5,a5,1852
	add	a0,a0,a5
	li	a5,12
	sb	a5,33(a0)
	sb	a5,34(a0)
	sb	a5,35(a0)
	sb	a5,36(a0)
	li	a5,6
	sb	a5,23(a0)
	sb	a5,24(a0)
	sb	a5,25(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	CommonSetFrame3dFilterParam, .-CommonSetFrame3dFilterParam
	.align	1
	.globl	CommonSetRegion3dFilterParam
	.type	CommonSetRegion3dFilterParam, @function
CommonSetRegion3dFilterParam:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s1,100(sp)
	addi	s0,sp,112
	sw	s2,96(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	sw	ra,108(sp)
	sw	s3,92(sp)
	li	a5,4096
	add	a5,a0,a5
	lw	a2,8(a1)
	lw	a4,1932(a5)
	lw	a3, 736(tp)
	sw	a3, -68(s0)
	li	a3, 0
	slli	a2,a2,4
	divu	a2,a2,a4
	lw	t5,1936(a5)
	mv	s1,a0
	li	t3,118558720
	li	t1,268963840
	li	a7,101584896
	li	a6,201723904
	li	a0,117637120
	li	s9,14
	addi	t3,t3,-506
	addi	t1,t1,527
	addi	a7,a7,-1018
	addi	a6,a6,-500
	addi	a0,a0,1544
	li	t0,20
	sb	zero,-72(s0)
	sw	t3,-104(s0)
	sw	t1,-100(s0)
	sw	a7,-92(s0)
	sw	a6,-88(s0)
	sw	a0,-80(s0)
	sb	t0,-96(s0)
	sb	s9,-84(s0)
	li	a4,4096
	addi	a4,a4,-16
	li	t4,1
	li	s7,7
	li	s11,250
	li	s10,217
	li	s8,17
	li	t2,240
	li	s6,12
	li	s5,6
	li	s4,3
	addi	a2,a2,15
	srli	a3,a2,4
	sb	a3,1952(a5)
	lw	a3,12(a1)
	and	a2,a2,a4
	slli	a3,a3,4
	divu	a3,a3,t5
	li	t5,517
	sw	t5,-76(s0)
	addi	a3,a3,15
	srli	s2,a3,4
	sb	s2,1951(a5)
	lw	s2,8(a1)
	and	a3,a3,a4
	slli	a4,s2,4
	divu	a4,a4,a2
	li	s2,2
	sw	a4,1932(a5)
	lw	a2,12(a1)
	add	a4,a4,t4
	sb	zero,1948(a5)
	slli	a2,a2,4
	divu	a2,a2,a3
	li	a3,6
	sw	s11,1956(a5)
	sw	s10,1964(a5)
	sb	s9,1897(a5)
	sb	s8,1898(a5)
	sb	s7,1899(a5)
	sw	t2,1960(a5)
	sb	t4,1858(a5)
	sb	t3,1896(a5)
	sb	t1,1900(a5)
	sb	t0,1904(a5)
	sb	a7,1905(a5)
	sb	a6,1909(a5)
	sb	s9,1913(a5)
	sb	a0,1914(a5)
	sb	t5,1918(a5)
	sb	zero,1920(a5)
	sb	zero,1921(a5)
	sb	zero,1922(a5)
	sb	a3,1908(a5)
	sb	a3,1911(a5)
	sw	a2,1936(a5)
	add	a2,a2,t4
	mul	a4,a4,a2
	sw	a4,1940(a5)
	li	a4,18
	sb	a4,1901(a5)
	li	a4,8
	sb	a4,1902(a5)
	li	a4,16
	sb	a4,1903(a5)
	li	a4,12
	sb	a4,1906(a5)
	li	a4,14
	sb	a4,1907(a5)
	sb	a4,1910(a5)
	sb	s6,1912(a5)
	sb	s5,1915(a5)
	sb	s4,1916(a5)
	sb	s7,1917(a5)
	sb	s2,1919(a5)
	lw	a4,60(a1)
	bleu	a4,t4,.L1387
.L1375:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1388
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
.L1387:
	li	a3,230
	li	a4,8192
	sw	t2,1956(a5)
	sw	a3,1960(a5)
	add	a4,s1,a4
	lbu	a4,-2011(a4)
	beq	a4,zero,.L1377
	lw	a1,.LC99
	lw	a0,-416(a5)
	call	__mulsf3
	lw	a1,.LC124
	call	__lesf2
	bgt	a0,zero,.L1377
	li	a5,4096
	mv	a2,a5
	addi	a2,a2,1885
	addi	a5,a5,1875
	add	a5,s1,a5
	add	a2,s1,a2
.L1379:
	lbu	a3,10(a5)
	lbu	a4,0(a5)
	addi	a5,a5,1
	addi	a3,a3,2
	addi	a4,a4,5
	sb	a3,9(a5)
	sb	a4,-1(a5)
	bne	a2,a5,.L1379
.L1377:
	li	a5,4096
	add	s1,s1,a5
	sb	zero,1895(s1)
	j	.L1375
.L1388:
	call	__stack_chk_fail
	.size	CommonSetRegion3dFilterParam, .-CommonSetRegion3dFilterParam
	.align	1
	.globl	CommonSet3dFilterEnable
	.type	CommonSet3dFilterEnable, @function
CommonSet3dFilterEnable:
	addi	sp,sp,-32
	li	a3,4096
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	add	a5,a0,a3
	addi	s0,sp,32
	lhu	a4,1854(a5)
	mv	s1,a0
	lw	a0,1940(a5)
	li	a2,1
	sh	a4,1970(a5)
	sb	a2,1945(a5)
	mv	s2,a1
	lw	a4,544(a5)
	lbu	a1,1854(a5)
	bleu	a0,a2,.L1390
	lbu	a2,1949(a5)
	add	a3,a5,a3
	sb	a2,-2031(a3)
	lbu	a2,1950(a5)
.L1391:
	li	a5,4096
	add	a3,s1,a5
	add	a5,a3,a5
	sb	a2,-2030(a5)
	beq	a1,zero,.L1389
	sw	s3,12(sp)
	lw	s3,564(a3)
	addi	a4,a4,-3
	seqz	a4,a4
	beq	s3,zero,.L1413
	lw	a5,108(s2)
	beq	a5,a4,.L1396
	li	a1,0
.L1396:
	li	a5,4096
	add	a5,s1,a5
	sb	a1,1970(a5)
	lw	a3,60(s2)
	li	a5,4
	beq	a3,a5,.L1394
	ble	s3,a5,.L1395
	lw	a3,64(s2)
	beq	a3,a5,.L1394
	lw	a3,72(s2)
	beq	a3,a5,.L1394
	lw	a3,68(s2)
	beq	a3,a5,.L1394
	lw	a3,76(s2)
	bne	a3,a5,.L1395
.L1394:
	li	a5,4096
	add	a5,s1,a5
	sh	zero,1970(a5)
	lw	a5,108(s2)
	bne	a5,a4,.L1399
.L1415:
	sw	s4,8(sp)
	li	s4,4096
	add	s4,s1,s4
	lw	a0,1744(s4)
	lw	a1,.LC100
	call	__gesf2
	blt	a0,zero,.L1414
.L1400:
	li	a4,4096
	add	a4,s1,a4
	li	a5,8192
	sb	zero,1970(a4)
	add	a5,s1,a5
	li	a4,1
	sw	s3,-2008(a5)
	sb	a4,-2012(a5)
.L1401:
	li	a5,3
	ble	s3,a5,.L1412
	li	a5,8192
	add	a5,s1,a5
	lw	a5,-2008(a5)
	addi	a5,a5,3
	bgtu	s3,a5,.L1412
	li	a5,4096
	add	a5,s1,a5
	sb	zero,1970(a5)
	lw	s4,8(sp)
	j	.L1399
.L1413:
	sb	zero,1970(a3)
	lw	a3,60(s2)
	li	a5,4
	beq	a3,a5,.L1394
.L1395:
	lw	a5,108(s2)
	beq	a5,a4,.L1415
.L1399:
	li	a5,4096
	add	a5,s1,a5
	mv	a1,s2
	sb	zero,1971(a5)
	mv	a0,s1
	call	CommonSetFrame3dFilterParam
	lw	s3,12(sp)
.L1389:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L1390:
	add	a5,a5,a3
	sb	zero,-2031(a5)
	li	a2,0
	j	.L1391
.L1414:
	li	a5,8192
	add	a5,s1,a5
	lbu	a5,-2011(a5)
	beq	a5,zero,.L1401
	lw	a1,.LC99
	lw	a0,-416(s4)
	call	__mulsf3
	lw	a1,.LC125
	call	__gesf2
	blt	a0,zero,.L1401
	j	.L1400
.L1412:
	lw	s4,8(sp)
	j	.L1399
	.size	CommonSet3dFilterEnable, .-CommonSet3dFilterEnable
	.align	1
	.globl	CommonRegionMvParamConstrain
	.type	CommonRegionMvParamConstrain, @function
CommonRegionMvParamConstrain:
	addi	sp,sp,-16
	li	a4,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	add	a5,a0,a4
	addi	s0,sp,16
	lbu	a3,1950(a5)
	add	a4,a5,a4
	lw	a2,544(a5)
	sb	a3,1949(a5)
	sb	a3,-2031(a4)
	sb	a3,-2030(a4)
	lbu	a6,1944(a5)
	addi	a2,a2,-3
	seqz	a2,a2
	sb	a6,-2036(a4)
	lbu	a4,1952(a5)
	beq	a3,zero,.L1417
	lw	a6,8(a1)
	lbu	a7,1951(a5)
	bleu	a4,a6,.L1418
	sb	a6,1952(a5)
	lw	a3,12(a1)
	bgeu	a3,a7,.L1434
.L1432:
	li	a5,4096
	add	a5,a0,a5
	sb	a3,1951(a5)
.L1419:
	lw	a5,8(a1)
	li	t1,2
	li	a7,1
	bgeu	a5,a6,.L1433
.L1420:
	li	a5,4096
	add	a5,a0,a5
	sw	a7,1932(a5)
	lw	a4,8(a1)
	slli	a6,a3,4
	sw	a6,1928(a5)
	divu	a4,a4,a7
	andi	a6,a4,255
	slli	a6,a6,4
	andi	a4,a4,0xff
	sw	a6,1924(a5)
	sb	a4,1952(a5)
	lw	a5,12(a1)
	bltu	a5,a3,.L1436
	divu	a3,a5,a3
	addi	a5,a3,1
.L1422:
	mul	t1,t1,a5
	li	a5,4096
	add	a5,a0,a5
	sw	a3,1936(a5)
	sw	t1,1940(a5)
.L1417:
	beq	a4,zero,.L1423
	li	a5,4096
	add	a5,a0,a5
	lbu	a4,1951(a5)
	bne	a4,zero,.L1424
.L1423:
	li	a5,8192
	add	a5,a0,a5
	sb	zero,-2030(a5)
	sb	zero,-2031(a5)
	sb	zero,-2036(a5)
.L1425:
	lw	a5,108(a1)
	beq	a5,a2,.L1416
	li	a5,8192
	add	a5,a0,a5
	sb	zero,-2031(a5)
	sb	zero,-2030(a5)
	sb	zero,-2036(a5)
.L1416:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L1424:
	lbu	a4,1953(a5)
	li	a6,3
	mv	a3,a4
	bgtu	a4,a6,.L1445
	li	a4,4096
	sb	a3,1953(a5)
	add	a5,a0,a4
	lbu	a4,1954(a5)
	li	a6,3
	mv	a3,a4
	bgtu	a4,a6,.L1446
.L1427:
	li	a4,4096
	sb	a3,1954(a5)
	add	a5,a0,a4
	lw	a5,1956(a5)
	li	a4,256
	bgtu	a5,a4,.L1447
.L1428:
	li	a3,4096
	add	a3,a0,a3
	lw	a4,1960(a3)
	sw	a5,1956(a3)
	bgtu	a4,a5,.L1448
.L1429:
	li	a5,4096
	add	a5,a0,a5
	lw	a3,1964(a5)
	sw	a4,1960(a5)
	bgtu	a3,a4,.L1449
.L1430:
	sw	a3,1964(a5)
	j	.L1425
.L1418:
	lw	a3,12(a1)
	bgeu	a3,a7,.L1450
	mv	a6,a4
	j	.L1432
.L1436:
	li	a5,2
	li	a3,1
	j	.L1422
.L1450:
	mv	a5,a6
	mv	a3,a7
	mv	a6,a4
.L1433:
	divu	a7,a5,a6
	li	a5,16
	bgtu	a7,a5,.L1451
	addi	t1,a7,1
	j	.L1420
.L1451:
	mv	a7,a5
	addi	t1,a7,1
	j	.L1420
.L1449:
	mv	a3,a4
	sw	a3,1964(a5)
	j	.L1425
.L1448:
	mv	a4,a5
	li	a5,4096
	add	a5,a0,a5
	lw	a3,1964(a5)
	sw	a4,1960(a5)
	bleu	a3,a4,.L1430
	j	.L1449
.L1447:
	li	a3,4096
	add	a3,a0,a3
	mv	a5,a4
	lw	a4,1960(a3)
	sw	a5,1956(a3)
	bleu	a4,a5,.L1429
	j	.L1448
.L1446:
	li	a4,4096
	mv	a3,a6
	sb	a3,1954(a5)
	add	a5,a0,a4
	lw	a5,1956(a5)
	li	a4,256
	bleu	a5,a4,.L1428
	j	.L1447
.L1434:
	mv	a3,a7
	j	.L1419
.L1445:
	mv	a3,a6
	li	a4,4096
	sb	a3,1953(a5)
	add	a5,a0,a4
	lbu	a4,1954(a5)
	li	a6,3
	mv	a3,a4
	bleu	a4,a6,.L1427
	j	.L1446
	.size	CommonRegionMvParamConstrain, .-CommonRegionMvParamConstrain
	.align	1
	.globl	CommonE3dParamConstrain
	.type	CommonE3dParamConstrain, @function
CommonE3dParamConstrain:
	addi	sp,sp,-32
	li	a5,4096
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	add	a5,a0,a5
	lbu	a5,1860(a5)
	li	a3,16
	mv	a4,a3
	bgtu	a5,a3,.L1453
	mv	a4,a5
.L1453:
	li	a5,4096
	add	a5,a0,a5
	lbu	a2,1859(a5)
	sb	a4,1860(a5)
	andi	a6,a4,0xff
	mv	a3,a2
	bgeu	a2,a6,.L1454
	mv	a3,a4
.L1454:
	andi	a4,a3,0xff
	li	a5,16
	bleu	a4,a5,.L1455
	mv	a3,a5
	mv	a4,a5
.L1455:
	li	a5,4096
	add	a5,a0,a5
	lbu	a2,1856(a5)
	sb	a3,1859(a5)
	beq	a2,zero,.L1456
	lbu	a5,1869(a5)
	li	a2,3
	mv	a3,a5
	bgtu	a5,a2,.L1515
	li	a5,4096
	add	a5,a0,a5
	lbu	a7,1870(a5)
	sb	a3,1869(a5)
	andi	a5,a3,0xff
	mv	a2,a7
	bltu	a7,a5,.L1516
.L1458:
	andi	a7,a2,0xff
	li	a5,3
	bgtu	a7,a5,.L1517
.L1459:
	li	a5,4096
	add	a5,a0,a5
	lbu	t1,1871(a5)
	sb	a2,1870(a5)
	mv	a3,t1
	bltu	t1,a7,.L1518
.L1460:
	andi	a7,a3,0xff
	li	a2,3
	bgtu	a7,a2,.L1519
.L1461:
	sb	a3,1871(a5)
.L1456:
	li	a5,4096
	add	a5,a0,a5
	lbu	a2,1872(a5)
	lbu	a5,1873(a5)
	mv	a3,a2
	bgeu	a2,a5,.L1462
	mv	a3,a5
.L1462:
	li	a5,4096
	add	a5,a0,a5
	lbu	a7,1874(a5)
	sb	a3,1873(a5)
	andi	a2,a3,0xff
	mv	t1,a7
	bgeu	a7,a2,.L1463
	mv	t1,a3
.L1463:
	li	a3,4096
	sb	t1,1874(a5)
	add	a5,a0,a3
	lbu	a5,1885(a5)
	andi	a2,a5,0xff
	bgeu	a5,a6,.L1464
	andi	a2,a6,0xff
.L1464:
	andi	a5,a2,0xff
	bleu	a5,a4,.L1465
	andi	a2,a4,0xff
.L1465:
	li	a5,4096
	add	a5,a0,a5
	lbu	a7,1899(a5)
	lbu	t2,1896(a5)
	sb	a2,1885(a5)
	mv	a3,a7
	bgeu	a7,t2,.L1466
	mv	a3,t2
.L1466:
	li	a5,4096
	add	a5,a0,a5
	lbu	a7,1902(a5)
	sb	a3,1899(a5)
	andi	s2,a3,0xff
	andi	t6,a7,0xff
	bgeu	a7,s2,.L1467
	andi	t6,a3,0xff
.L1467:
	li	a5,4096
	add	a5,a0,a5
	lbu	a7,1908(a5)
	lbu	t0,1905(a5)
	sb	t6,1902(a5)
	mv	a3,a7
	bgeu	a7,t0,.L1468
	mv	a3,t0
.L1468:
	li	a5,4096
	add	a5,a0,a5
	lbu	a7,1911(a5)
	sb	a3,1908(a5)
	andi	s1,a3,0xff
	andi	t5,a7,0xff
	bgeu	a7,s1,.L1469
	andi	t5,a3,0xff
.L1469:
	li	a5,4096
	add	a5,a0,a5
	lbu	a3,1914(a5)
	sb	t5,1911(a5)
	andi	t3,a3,0xff
	bgeu	a3,a6,.L1470
	andi	t3,a6,0xff
.L1470:
	andi	a5,t3,0xff
	bleu	a5,a4,.L1471
	andi	t3,a4,0xff
.L1471:
	li	a5,4096
	add	a5,a0,a5
	lbu	a4,1917(a5)
	sb	t3,1914(a5)
	andi	t1,a4,0xff
	bgeu	a4,a6,.L1472
	andi	t1,a6,0xff
.L1472:
	andi	a5,t1,0xff
	bleu	a5,t3,.L1473
	andi	t1,t3,0xff
.L1473:
	li	a5,4096
	add	a5,a0,a5
	lbu	a4,1920(a5)
	sb	t1,1917(a5)
	andi	s3,a4,0xff
	bgeu	a4,a6,.L1474
	andi	s3,a6,0xff
.L1474:
	andi	a5,s3,0xff
	bleu	a5,t1,.L1475
	andi	s3,t1,0xff
.L1475:
	li	a4,4096
	mv	a5,a4
	mv	a7,a4
	addi	a5,a5,1875
	add	a4,a0,a4
	addi	a7,a7,1884
	sb	s3,1920(a4)
	add	a5,a0,a5
	add	a7,a0,a7
	li	t4,255
	mv	s4,a6
.L1509:
	lbu	a4,0(a5)
	lbu	a3,1(a5)
	addi	a2,a2,-1
	addi	a4,a4,1
	bge	a4,a3,.L1476
	mv	a4,a3
.L1476:
	ble	a4,t4,.L1477
	li	a4,255
.L1477:
	lbu	a3,11(a5)
	sb	a4,1(a5)
	andi	a4,a3,0xff
	bgeu	a3,a6,.L1478
	andi	a4,s4,0xff
.L1478:
	ble	a4,a2,.L1479
	mv	a4,a2
.L1479:
	sb	a4,11(a5)
	addi	a5,a5,1
	beq	a5,a7,.L1520
	lbu	a2,10(a5)
	j	.L1509
.L1520:
	li	a5,4096
	add	a5,a0,a5
	lbu	a5,1897(a5)
	andi	s4,a5,0xff
	bgeu	a5,t2,.L1481
	andi	s4,t2,0xff
.L1481:
	li	a5,4096
	add	a5,a0,a5
	lbu	a4,1900(a5)
	sb	s4,1897(a5)
	andi	t2,a4,0xff
	bgeu	a4,s2,.L1482
	andi	t2,s2,0xff
.L1482:
	li	a5,4096
	add	a5,a0,a5
	lbu	a3,1903(a5)
	sb	t2,1900(a5)
	mv	a4,a3
	bgeu	a3,t6,.L1483
	mv	a4,t6
.L1483:
	li	a5,4096
	add	a5,a0,a5
	lbu	a3,1906(a5)
	sb	a4,1903(a5)
	andi	t6,a4,0xff
	andi	t4,a3,0xff
	bgeu	a3,t0,.L1484
	andi	t4,t0,0xff
.L1484:
	li	a5,4096
	add	a5,a0,a5
	lbu	a4,1909(a5)
	sb	t4,1906(a5)
	andi	a7,a4,0xff
	bgeu	a4,s1,.L1485
	andi	a7,s1,0xff
.L1485:
	li	a5,4096
	add	a5,a0,a5
	lbu	a4,1912(a5)
	sb	a7,1909(a5)
	andi	a2,a4,0xff
	bgeu	a4,t5,.L1486
	andi	a2,t5,0xff
.L1486:
	li	a5,4096
	add	a5,a0,a5
	lbu	a4,1915(a5)
	sb	a2,1912(a5)
	mv	a5,a4
	bgeu	a4,a6,.L1487
	mv	a5,a6
.L1487:
	andi	a4,a5,0xff
	bleu	a4,t3,.L1488
	mv	a5,t3
.L1488:
	li	a4,4096
	add	a4,a0,a4
	lbu	t3,1918(a4)
	sb	a5,1915(a4)
	andi	a3,a5,0xff
	mv	a5,t3
	bgeu	t3,a6,.L1489
	mv	a5,a6
.L1489:
	andi	a4,a5,0xff
	bleu	a4,t1,.L1490
	mv	a5,t1
.L1490:
	li	a4,4096
	add	a4,a0,a4
	lbu	t1,1921(a4)
	sb	a5,1918(a4)
	andi	a4,a5,0xff
	andi	a5,t1,0xff
	bgeu	t1,a6,.L1491
	andi	a5,a6,0xff
.L1491:
	andi	t1,a5,0xff
	bleu	t1,s3,.L1492
	andi	a5,s3,0xff
.L1492:
	li	t1,4096
	add	t1,a0,t1
	lbu	t3,1898(t1)
	sb	a5,1921(t1)
	mv	t5,t3
	bgeu	t3,s4,.L1493
	mv	t5,s4
.L1493:
	li	t3,4096
	sb	t5,1898(t1)
	add	t3,a0,t3
	lbu	t1,1901(t3)
	mv	t5,t1
	bgeu	t1,t2,.L1494
	mv	t5,t2
.L1494:
	li	t1,4096
	sb	t5,1901(t3)
	add	t1,a0,t1
	lbu	t3,1904(t1)
	mv	t5,t3
	bgeu	t3,t6,.L1495
	mv	t5,t6
.L1495:
	li	t3,4096
	sb	t5,1904(t1)
	add	t3,a0,t3
	lbu	t1,1907(t3)
	mv	t5,t1
	bgeu	t1,t4,.L1496
	mv	t5,t4
.L1496:
	li	t1,4096
	sb	t5,1907(t3)
	add	t1,a0,t1
	lbu	t3,1910(t1)
	mv	t4,t3
	bgeu	t3,a7,.L1497
	mv	t4,a7
.L1497:
	li	a7,4096
	sb	t4,1910(t1)
	add	a7,a0,a7
	lbu	t1,1913(a7)
	mv	t3,t1
	bgeu	t1,a2,.L1498
	mv	t3,a2
.L1498:
	li	t1,4096
	sb	t3,1913(a7)
	add	t1,a0,t1
	lbu	a7,1916(t1)
	mv	a2,a7
	bgeu	a7,a6,.L1499
	mv	a2,a6
.L1499:
	andi	a7,a2,0xff
	bleu	a7,a3,.L1500
	mv	a2,a3
.L1500:
	li	a7,4096
	sb	a2,1916(t1)
	add	a7,a0,a7
	lbu	a2,1919(a7)
	mv	a3,a2
	bgeu	a2,a6,.L1501
	mv	a3,a6
.L1501:
	andi	a2,a3,0xff
	bleu	a2,a4,.L1502
	mv	a3,a4
.L1502:
	li	a2,4096
	sb	a3,1919(a7)
	add	a2,a0,a2
	lbu	a3,1922(a2)
	mv	a4,a3
	bgeu	a3,a6,.L1503
	mv	a4,a6
.L1503:
	andi	a3,a4,0xff
	bleu	a3,a5,.L1504
	mv	a4,a5
.L1504:
	li	a3,4096
	sb	a4,1922(a2)
	add	a3,a0,a3
	lbu	a5,1895(a3)
	mv	a4,a5
	bgeu	a5,a6,.L1505
	mv	a4,a6
.L1505:
	li	a5,4096
	add	a5,a0,a5
	lbu	a5,1894(a5)
	andi	a2,a4,0xff
	bleu	a2,a5,.L1506
	mv	a4,a5
.L1506:
	li	a5,4096
	sb	a4,1895(a3)
	add	a5,a0,a5
	lbu	a4,1948(a5)
	lbu	a3,1944(a5)
	snez	a4,a4
	sb	a4,1948(a5)
	beq	a3,zero,.L1508
	li	a4,1
	sb	a4,1950(a5)
.L1508:
	call	CommonRegionMvParamConstrain
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1519:
	mv	a3,a2
	j	.L1461
.L1518:
	mv	a3,a2
	andi	a7,a3,0xff
	li	a2,3
	bleu	a7,a2,.L1461
	j	.L1519
.L1517:
	mv	a2,a5
	mv	a7,a5
	li	a5,4096
	add	a5,a0,a5
	lbu	t1,1871(a5)
	sb	a2,1870(a5)
	mv	a3,t1
	bgeu	t1,a7,.L1460
	j	.L1518
.L1516:
	mv	a2,a3
	andi	a7,a2,0xff
	li	a5,3
	bleu	a7,a5,.L1459
	j	.L1517
.L1515:
	li	a5,4096
	add	a5,a0,a5
	lbu	a7,1870(a5)
	mv	a3,a2
	sb	a3,1869(a5)
	andi	a5,a3,0xff
	mv	a2,a7
	bgeu	a7,a5,.L1458
	j	.L1516
	.size	CommonE3dParamConstrain, .-CommonE3dParamConstrain
	.align	1
	.globl	Common3DFilterCfg
	.type	Common3DFilterCfg, @function
Common3DFilterCfg:
	li	a5,4096
	addi	sp,sp,-32
	mv	a4,a5
	sw	s1,20(sp)
	addi	a5,a5,1852
	mv	s1,a0
	addi	a0,a4,1968
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	mv	s2,a1
	li	a2,116
	add	a1,s1,a5
	add	a0,s1,a0
	mv	s3,a4
	call	memcpy
	mv	a1,s2
	mv	a0,s1
	call	CommonSet3dFilterEnable
	add	s3,s1,s3
	lbu	a5,1944(s3)
	bne	a5,zero,.L1529
.L1522:
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,1854(a5)
	mv	a1,s2
	mv	a0,s1
	beq	a5,zero,.L1523
	call	CommonE3dParamConstrain
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L1523:
	call	CommonRegionMvParamConstrain
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L1529:
	mv	a1,s2
	mv	a0,s1
	call	CommonSetRegion3dFilterParam
	j	.L1522
	.size	Common3DFilterCfg, .-Common3DFilterCfg
	.align	1
	.globl	CommonDenseMadStatistics
	.type	CommonDenseMadStatistics, @function
CommonDenseMadStatistics:
	addi	sp,sp,-48
	sw	s3,28(sp)
	li	s3,4096
	add	s3,a0,s3
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s6,16(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	sw	s5,20(sp)
	sw	s7,12(sp)
	lbu	s7,1670(s3)
	lbu	s5,1671(s3)
	mv	s2,a0
	mv	a1,s7
	mv	a2,s5
	call	CommonCalUniformMadTh
	mv	s4,a0
	mv	a1,s7
	mv	a2,s4
	sb	a0,1696(s3)
	mv	a0,s2
	call	CommonCalUniformMadTh
	slli	s1,a0,24
	srai	s1,s1,24
	slli	s4,s4,24
	srai	s4,s4,24
	addi	s6,s1,1
	andi	s6,s6,0xff
	addi	a2,s4,-1
	mv	a1,s6
	sb	a0,1692(s3)
	andi	a2,a2,0xff
	mv	a0,s2
	call	CommonCalUniformMadTh
	addi	s8,a0,-1
	andi	s8,s8,0xff
	mv	a1,s6
	mv	a2,s8
	sb	a0,1694(s3)
	mv	a0,s2
	call	CommonCalUniformMadTh
	addi	a2,s1,-1
	mv	a1,s7
	mv	s6,a0
	andi	a2,a2,0xff
	sb	a0,1693(s3)
	mv	a0,s2
	call	CommonCalUniformMadTh
	mv	s1,a0
	mv	a2,s8
	mv	a1,s7
	sb	a0,1690(s3)
	mv	a0,s2
	call	CommonCalUniformMadTh
	addi	a2,s1,-1
	mv	a1,s7
	andi	a2,a2,0xff
	sb	a0,1691(s3)
	mv	a0,s2
	call	CommonCalUniformMadTh
	addi	a2,a0,-1
	mv	a1,s7
	sb	a0,1689(s3)
	andi	a2,a2,0xff
	mv	a0,s2
	addi	s4,s4,1
	call	CommonCalUniformMadTh
	andi	s4,s4,0xff
	mv	a1,s4
	sb	a0,1688(s3)
	mv	a2,s5
	mv	s1,a0
	mv	a0,s2
	call	CommonCalUniformMadTh
	slli	s9,a0,24
	srai	s9,s9,24
	addi	s7,s9,-1
	andi	s7,s7,0xff
	mv	a1,s4
	sb	a0,1700(s3)
	mv	a2,s7
	mv	a0,s2
	call	CommonCalUniformMadTh
	addi	a1,a0,1
	sb	a0,1698(s3)
	andi	a1,a1,0xff
	mv	a2,s7
	mv	a0,s2
	call	CommonCalUniformMadTh
	lbu	a1,1695(s3)
	slli	s8,a0,24
	srai	s8,s8,24
	addi	a2,s8,-1
	addi	a1,a1,1
	sb	a0,1699(s3)
	andi	a1,a1,0xff
	andi	a2,a2,0xff
	mv	a0,s2
	call	CommonCalUniformMadTh
	addi	a1,s9,1
	mv	s4,a0
	andi	a1,a1,0xff
	sb	a0,1697(s3)
	mv	a2,s5
	mv	a0,s2
	call	CommonCalUniformMadTh
	addi	a1,a0,1
	mv	a2,s5
	sb	a0,1702(s3)
	andi	a1,a1,0xff
	mv	a0,s2
	call	CommonCalUniformMadTh
	addi	a1,s8,1
	andi	a1,a1,0xff
	mv	a2,s7
	sb	a0,1703(s3)
	mv	a0,s2
	call	CommonCalUniformMadTh
	addi	a2,s4,-1
	addi	a1,s6,1
	andi	a2,a2,0xff
	andi	a1,a1,0xff
	sb	a0,1701(s3)
	mv	a0,s2
	call	CommonCalUniformMadTh
	li	a5,4096
	addi	a5,a5,1687
	li	a4,1
	sb	a0,1695(s3)
	add	a5,s2,a5
	mv	a2,a4
	li	a1,17
.L1536:
	mv	a0,s1
	andi	a3,a4,0xff
	bge	s1,a4,.L1531
	mv	a0,a4
.L1531:
	sb	a0,1(a5)
	addi	a4,a4,1
	beq	a3,a2,.L1538
	lbu	a3,0(a5)
	addi	a3,a3,1
	bge	a3,a0,.L1534
	mv	a3,a0
.L1534:
	sb	a3,1(a5)
	addi	a5,a5,1
	beq	a4,a1,.L1530
	lbu	s1,1(a5)
	j	.L1536
.L1530:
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
.L1538:
	addi	a5,a5,1
	li	a4,2
	lbu	s1,1(a5)
	j	.L1536
	.size	CommonDenseMadStatistics, .-CommonDenseMadStatistics
	.align	1
	.globl	CommonMadAccuStatistics
	.type	CommonMadAccuStatistics, @function
CommonMadAccuStatistics:
	addi	sp,sp,-112
	li	t1,4096
	add	a2,a0,t1
	sw	ra,108(sp)
	sw	s0,104(sp)
	sw	s3,92(sp)
	addi	s0,sp,112
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	lw	a5,1140(a2)
	mv	s9,a0
	lw	a0,.LC99
	mv	s8,a1
	mv	a1,a5
	sw	a2,-68(s0)
	sw	a5,-88(s0)
	sw	s8,-96(s0)
	call	__subsf3
	lw	a1,.LC126
	li	s10,0
	mv	s11,s9
	call	__divsf3
	lw	a2,-68(s0)
	li	a5,1797
	mv	s9,s10
	li	s4,10
	sh	a5,1688(a2)
	addi	a5,s9,1
	li	s5,-858992640
	sw	a5,-68(s0)
	sw	a0,-92(s0)
	sb	s4,1690(a2)
	sw	a2,-72(s0)
	li	a5,2
	lw	s3,.LC99
	addi	s5,s5,-819
	ble	s9,a5,.L1540
.L1575:
	lw	a5,-72(s0)
	addi	s2,s9,-1
	addi	a0,s9,-2
	add	a5,a5,s2
	lbu	s8,1688(a5)
	call	__floatsisf
	lw	a1,-92(s0)
	call	__mulsf3
	lw	a1,-88(s0)
	call	__addsf3
	lw	a5,-96(s0)
	mv	s1,a0
	mv	a7,s8
	lw	a4,8(a5)
	lw	a5,12(a5)
	mul	a0,a4,a5
	beq	s8,zero,.L1541
	li	s6,0
	li	t1,0
.L1542:
	mulhu	a3,t1,s5
	srli	a3,a3,3
	slli	a4,a3,2
	slli	a5,a3,1
	add	a4,a4,a3
	add	a5,a5,a3
	slli	a4,a4,1
	slli	a5,a5,2
	sub	a4,t1,a4
	sub	a5,a5,a3
	add	a5,a5,a4
	addi	a5,a5,1176
	slli	a5,a5,2
	add	a5,s11,a5
	lw	a5,0(a5)
	addi	t1,t1,1
	add	s6,s6,a5
	bne	t1,s8,.L1542
	sw	a7,-76(s0)
	call	__floatsisf
	mv	s10,a0
	mv	a0,s6
	call	__floatsisf
	mv	a1,s3
	call	__mulsf3
	mv	a1,s10
	call	__divsf3
	mv	a1,a0
	mv	a0,s1
	call	__lesf2
	lw	a7,-76(s0)
	ble	a0,zero,.L1544
	mulhu	t4,s8,s5
	li	a5,119
	srli	t4,t4,3
	bgtu	s8,a5,.L1544
.L1545:
	slli	t3,t4,1
	add	t3,t3,t4
	slli	t3,t3,2
	sub	t3,t3,t4
	sw	s2,-80(s0)
	sw	s8,-100(s0)
	sw	s9,-84(s0)
	mv	a4,t4
	mv	s2,t4
	sw	a7,-104(s0)
	mv	s9,t3
	mv	s8,s11
.L1550:
	li	s11,0
	beq	a4,s2,.L1572
.L1546:
	addi	a5,s9,1176
	add	a5,a5,s11
	slli	a5,a5,2
	sw	s9,-76(s0)
	add	s7,s8,a5
	mv	s9,s11
	mv	s11,a4
.L1549:
	lw	a4,0(s7)
	add	s6,s6,a4
	mv	a0,s6
	call	__floatsisf
	mv	a1,s3
	call	__mulsf3
	mv	a1,s10
	call	__divsf3
	mv	a1,a0
	mv	a0,s1
	call	__lesf2
	ble	a0,zero,.L1573
	addi	s9,s9,1
	addi	s7,s7,4
	bne	s9,s4,.L1549
	lw	s9,-76(s0)
	addi	s2,s2,1
	li	a5,12
	mv	a4,s11
	addi	s9,s9,11
	bne	s2,a5,.L1550
	lw	s2,-80(s0)
	lw	s9,-84(s0)
	lw	a7,-104(s0)
	mv	s11,s8
.L1544:
	lw	a5,-68(s0)
	bge	a7,a5,.L1551
	mv	a7,a5
.L1551:
	lw	a5,-72(s0)
	add	a6,a5,s9
	sb	a7,1688(a6)
	add	s2,a5,s2
	lbu	a5,1688(s2)
	addi	a5,a5,1
	bge	a5,a7,.L1552
	mv	a5,a7
.L1552:
	sb	a5,1688(a6)
	lw	a5,-68(s0)
	li	a4,16
	beq	a5,a4,.L1574
	lw	s9,-68(s0)
.L1578:
	addi	a5,s9,1
	sw	a5,-68(s0)
	li	a5,2
	bgt	s9,a5,.L1575
.L1540:
	li	a5,4096
	add	a5,s11,a5
	add	a5,a5,s9
	lbu	a5,1688(a5)
	addi	a4,s9,1
	blt	a5,a4,.L1576
.L1555:
	li	a4,4096
	add	a4,s11,a4
	add	a3,a4,s9
	sb	a5,1688(a3)
	bne	s9,zero,.L1556
	lbu	a5,1689(a4)
	li	a4,2
	bge	a5,a4,.L1557
	mv	a5,a4
.L1557:
	lw	a4,-72(s0)
	li	s9,1
	sb	a5,1689(a4)
	li	a4,2
	sw	a4,-68(s0)
.L1556:
	li	a4,4096
	add	a4,s11,a4
	add	a4,a4,s9
	lbu	a3,1687(a4)
	addi	a3,a3,1
	blt	a3,a5,.L1577
	sb	a3,1688(a4)
.L1579:
	lw	s9,-68(s0)
	j	.L1578
.L1574:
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
.L1573:
	mv	a1,s2
	slli	a5,a1,2
	add	a5,a1,a5
	mv	s7,s9
	slli	a5,a5,1
	add	a5,a5,s7
	slli	a5,a5,24
	srai	a5,a5,24
	lw	s2,-80(s0)
	lw	s9,-84(s0)
	mv	s11,s8
	li	a7,0
	beq	a5,zero,.L1544
	addi	a5,a5,-1
	andi	a7,a5,0xff
	j	.L1544
.L1572:
	lw	a3,-100(s0)
	mulhu	a2,a3,s5
	srli	a2,a2,3
	slli	a5,a2,2
	add	a5,a5,a2
	slli	a5,a5,1
	sub	a5,a3,a5
	andi	s11,a5,0xff
	j	.L1546
.L1541:
	sw	s8,-76(s0)
	call	__floatsisf
	mv	a1,a0
	mv	s10,a0
	mv	a0,zero
	call	__divsf3
	mv	a1,a0
	mv	a0,s1
	call	__lesf2
	lw	a7,-76(s0)
	ble	a0,zero,.L1544
	li	s6,0
	li	t4,0
	j	.L1545
.L1577:
	mv	a3,a5
	sb	a3,1688(a4)
	j	.L1579
.L1576:
	mv	a5,a4
	j	.L1555
	.size	CommonMadAccuStatistics, .-CommonMadAccuStatistics
	.section	.rodata.str1.4
	.align	2
.LC127:
	.string	"\t\f\017\022\024\030\036&06Z\202\240\264\346\377"
	.text
	.align	1
	.globl	CommonSetMadTh
	.type	CommonSetMadTh, @function
CommonSetMadTh:
	addi	sp,sp,-32
	sw	s1,20(sp)
	li	s1,4096
	add	s1,a0,s1
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s2,a0
	mv	s3,a1
	addi	a0,s1,1688
	li	a2,16
	lla	a1,.LC127
	call	memcpy
	lw	a5,564(s1)
	ble	a5,zero,.L1580
	lw	a1,.LC128
	lw	a0,1140(s1)
	call	__ltsf2
	mv	a1,s3
	bge	a0,zero,.L1585
	mv	a0,s2
	call	CommonDenseMadStatistics
.L1580:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L1585:
	mv	a0,s2
	call	CommonMadAccuStatistics
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.size	CommonSetMadTh, .-CommonSetMadTh
	.align	1
	.globl	CommonSetMadDeltaTh
	.type	CommonSetMadDeltaTh, @function
CommonSetMadDeltaTh:
	addi	sp,sp,-48
	lla	a5,.LANCHOR0
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	li	a4,4096
	lw	t1,1164(a5)
	lw	a7,1168(a5)
	lw	a6,1172(a5)
	lw	a3,1176(a5)
	lbu	a5,.LANCHOR0+1180
	addi	a4,a4,1720
	add	a0,a4,a0
	li	a2,17
	lw	a4, 736(tp)
	sw	a4, -20(s0)
	li	a4, 0
	addi	a1,s0,-40
	sb	a5,-24(s0)
	sw	t1,-40(s0)
	sw	a7,-36(s0)
	sw	a6,-32(s0)
	sw	a3,-28(s0)
	call	memcpy
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1590
	lw	ra,44(sp)
	lw	s0,40(sp)
	addi	sp,sp,48
	jr	ra
.L1590:
	call	__stack_chk_fail
	.size	CommonSetMadDeltaTh, .-CommonSetMadDeltaTh
	.align	1
	.globl	CommonMbQpLimit
	.type	CommonMbQpLimit, @function
CommonMbQpLimit:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a5,a0,a5
	lw	a5,544(a5)
	lw	a4,108(a1)
	addi	a5,a5,-3
	seqz	a5,a5
	beq	a4,a5,.L1610
	lw	t3,176(a1)
.L1593:
	lw	a4,60(a1)
	li	a5,4
	li	a7,1
	beq	a4,a5,.L1594
	lw	a4,64(a1)
	beq	a4,a5,.L1594
	lw	a4,68(a1)
	beq	a4,a5,.L1594
	lw	a7,72(a1)
	addi	a7,a7,-4
	seqz	a7,a7
.L1594:
	li	a5,4096
	lw	a6,112(a1)
	lbu	a2,124(a1)
	addi	a5,a5,1688
	add	a4,a0,a5
	li	a3,0
	li	a0,8
	li	t1,15
	li	t4,-1
.L1602:
	lbu	a5,32(a4)
	bgt	a3,a0,.L1595
.L1611:
	sub	a5,a6,a5
	bgt	a2,a5,.L1596
	beq	a7,zero,.L1597
	addi	a3,a3,1
	addi	a4,a4,1
	lbu	a5,32(a4)
	ble	a3,a0,.L1611
.L1595:
	add	a5,a5,a6
	ble	a2,a5,.L1599
.L1596:
	sb	zero,0(a4)
.L1599:
	bne	a7,zero,.L1600
.L1597:
	bgt	t3,a5,.L1600
	sb	t4,0(a4)
.L1600:
	addi	a3,a3,1
	addi	a4,a4,1
	beq	a3,t1,.L1591
	lw	a6,112(a1)
	lbu	a2,124(a1)
	j	.L1602
.L1591:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L1610:
	lw	t3,180(a1)
	j	.L1593
	.size	CommonMbQpLimit, .-CommonMbQpLimit
	.section	.rodata.str1.4
	.align	2
.LC130:
	.string	"curFrmIdx: %d, sliceqp: %d,[%d %d] MadTh[%d-%d-%d-%d-%d-%d-%d-%d], [%d-%d-%d-%d-%d-%d-%d-%d]"
	.align	2
.LC131:
	.string	"curFrmIdx: %d, delta[%d-%d-%d-%d-%d-%d-%d-%d],%d,[%d-%d-%d-%d-%d-%d-%d-%d]"
	.text
	.align	1
	.globl	CommonClassifyCfg
	.type	CommonClassifyCfg, @function
CommonClassifyCfg:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	ra,92(sp)
	addi	s0,sp,96
	lw	a4,184(a1)
	li	a5,4
	mv	s1,a0
	beq	a4,a5,.L1625
	li	a5,4096
	add	a5,a0,a5
	lbu	a4,602(a5)
	beq	a4,zero,.L1612
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	lbu	a5,1677(a5)
	mv	s2,a1
	beq	a5,zero,.L1626
	lw	a5,172(s2)
	bne	a5,zero,.L1627
.L1617:
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s4)
	li	s3,2
	bleu	a5,s3,.L1628
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
.L1612:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	addi	sp,sp,96
	jr	ra
.L1625:
	li	a5,4096
	add	s1,a0,a5
	sb	zero,602(s1)
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	addi	sp,sp,96
	jr	ra
.L1627:
	mv	a1,s2
	mv	a0,s1
	call	CommonMbQpLimit
	j	.L1617
.L1626:
	call	CommonSetMadTh
	lw	a5,172(s2)
	beq	a5,zero,.L1617
	j	.L1627
.L1628:
	sw	s5,68(sp)
	sw	s6,64(sp)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,-368
	lla	a3,.LANCHOR0+1184
	lla	a2,.LC5
	lla	a0,.LC9
	li	s6,4096
	call	_printk
	add	s1,s1,s6
	lbu	a4,1703(s1)
	lbu	a5,1688(s1)
	lbu	a7,1690(s1)
	lbu	a6,1689(s1)
	lw	a1,564(s1)
	sw	a4,48(sp)
	lbu	a2,1702(s1)
	lbu	a4,125(s2)
	lbu	a3,124(s2)
	sw	a2,44(sp)
	lbu	a2,1701(s1)
	lla	a0,.LC130
	sw	a2,40(sp)
	lbu	a2,1700(s1)
	sw	a2,36(sp)
	lbu	a2,1699(s1)
	sw	a2,32(sp)
	lbu	a2,1698(s1)
	sw	a2,28(sp)
	lbu	a2,1697(s1)
	sw	a2,24(sp)
	lbu	a2,1696(s1)
	sw	a2,20(sp)
	lbu	a2,1695(s1)
	sw	a2,16(sp)
	lbu	a2,1694(s1)
	sw	a2,12(sp)
	lbu	a2,1693(s1)
	sw	a2,8(sp)
	lbu	a2,1692(s1)
	sw	a2,4(sp)
	lbu	a2,1691(s1)
	sw	a2,0(sp)
	lw	a2,112(s2)
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s3,.L1624
	lw	a1,8(s5)
	addi	a4,s6,-361
	lla	a3,.LANCHOR0+1184
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lbu	a0,1736(s1)
	lbu	a7,1725(s1)
	lbu	a6,1724(s1)
	lbu	a5,1723(s1)
	lbu	a4,1722(s1)
	lbu	a3,1721(s1)
	lbu	a2,1720(s1)
	lw	a1,564(s1)
	sw	a0,40(sp)
	lbu	a0,1735(s1)
	sw	a0,36(sp)
	lbu	a0,1734(s1)
	sw	a0,32(sp)
	lbu	a0,1733(s1)
	sw	a0,28(sp)
	lbu	t1,1732(s1)
	lla	a0,.LC131
	sw	t1,24(sp)
	lbu	t1,1731(s1)
	sw	t1,20(sp)
	lbu	t1,1730(s1)
	sw	t1,16(sp)
	lbu	t1,1729(s1)
	sw	t1,12(sp)
	lbu	t1,1728(s1)
	sw	t1,8(sp)
	lbu	t1,1727(s1)
	sw	t1,4(sp)
	lbu	t1,1726(s1)
	sw	t1,0(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
.L1624:
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	j	.L1612
	.size	CommonClassifyCfg, .-CommonClassifyCfg
	.section	.rodata.str1.4
	.align	2
.LC132:
	.string	"PQLineRcMode: %d"
	.text
	.align	1
	.globl	CommonLineRcCfg
	.type	CommonLineRcCfg, @function
CommonLineRcCfg:
	addi	sp,sp,-16
	li	a5,16384
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a5,a0,a5
	lbu	a4,360(a5)
	mv	s1,a0
	bne	a4,zero,.L1630
	sb	zero,452(a5)
.L1631:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L1634
.L1629:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1630:
	lbu	a2,361(a5)
	lbu	a3,362(a5)
	li	a4,16384
	addi	a4,a4,363
	sb	a2,452(a5)
	sb	a3,453(a5)
	add	a4,a0,a4
	lbu	t1,1(a4)
	lbu	a7,2(a4)
	lbu	a6,3(a4)
	lbu	a0,4(a4)
	lbu	a1,5(a4)
	lbu	a2,6(a4)
	lbu	a3,7(a4)
	lbu	t3,0(a4)
	li	a5,16384
	addi	a5,a5,454
	li	a4,16384
	add	a5,s1,a5
	addi	a4,a4,371
	sb	t3,0(a5)
	sb	t1,1(a5)
	sb	a7,2(a5)
	sb	a6,3(a5)
	sb	a0,4(a5)
	sb	a1,5(a5)
	sb	a2,6(a5)
	sb	a3,7(a5)
	add	a4,s1,a4
	lbu	t1,0(a4)
	lbu	a7,1(a4)
	lbu	a6,2(a4)
	lbu	a0,3(a4)
	li	a5,16384
	lbu	a2,5(a4)
	lbu	a3,6(a4)
	lbu	a1,4(a4)
	addi	a5,a5,462
	lbu	a4,7(a4)
	add	a5,s1,a5
	sb	t1,0(a5)
	sb	a7,1(a5)
	sb	a6,2(a5)
	sb	a0,3(a5)
	sb	a1,4(a5)
	sb	a2,5(a5)
	sb	a3,6(a5)
	sb	a4,7(a5)
	j	.L1631
.L1634:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-335
	lla	a3,.LANCHOR0+1204
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	li	a5,16384
	add	s1,s1,a5
	lbu	a1,360(s1)
	lla	a0,.LC132
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L1629
	.size	CommonLineRcCfg, .-CommonLineRcCfg
	.align	1
	.globl	CommonRoiCfg
	.type	CommonRoiCfg, @function
CommonRoiCfg:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	lw	a4,16(a0)
	li	a5,-131072
	addi	a5,a5,-1
	and	a4,a4,a5
	li	a5,8192
	lw	a3, 736(tp)
	sw	a3, -20(s0)
	li	a3, 0
	add	a5,a0,a5
	sw	a4,16(a0)
	lw	a2,-1800(a5)
	lw	a6,-1832(a5)
	lw	a4,-1768(a5)
	lw	t1,-1736(a5)
	lw	a7,-1704(a5)
	seqz	a2,a2
	lw	a1,-1672(a5)
	slli	a2,a2,1
	seqz	a3,a6
	seqz	a4,a4
	or	a3,a3,a2
	slli	a4,a4,2
	lw	a2,-1640(a5)
	seqz	t1,t1
	or	a3,a3,a4
	slli	t1,t1,3
	lw	a4,-1608(a5)
	seqz	a7,a7
	slli	a5,a7,4
	or	a3,a3,t1
	seqz	a1,a1
	or	a3,a3,a5
	slli	a1,a1,5
	seqz	a5,a2
	or	a3,a3,a1
	slli	a5,a5,6
	seqz	a4,a4
	or	a3,a3,a5
	slli	a4,a4,7
	li	a5,8192
	or	a3,a3,a4
	addi	t3,a0,220
	addi	t1,a0,232
	addi	a7,a0,236
	addi	a1,a0,240
	addi	a2,a0,244
	addi	a4,a0,204
	addi	t6,a0,152
	addi	t5,a0,212
	addi	t4,a0,216
	addi	a5,a5,-1824
	sb	a3,115(a0)
	sw	t3,-40(s0)
	sw	t1,-36(s0)
	sw	a7,-32(s0)
	sw	a1,-28(s0)
	sw	a2,-24(s0)
	sw	a4,-60(s0)
	sw	t6,-56(s0)
	sw	t5,-48(s0)
	sw	t4,-44(s0)
	addi	a2,a0,208
	add	a5,a0,a5
	addi	a1,s0,-52
	li	a3,0
	li	t3,131072
	li	a7,8
	addi	t1,s0,-60
	j	.L1639
.L1642:
	lw	a6,16(a0)
	add	a4,a4,t4
	addi	a3,a3,1
	or	a6,a6,t3
	sw	a6,16(a0)
	lw	t4,0(a5)
	lbu	a6,0(a4)
	addi	a5,a5,32
	andi	t4,t4,127
	andi	a6,a6,-128
	or	a6,a6,t4
	sb	a6,0(a4)
	lbu	t4,-28(a5)
	andi	a6,a6,0xff
	andi	a6,a6,127
	slli	t4,t4,7
	or	a6,a6,t4
	sb	a6,0(a4)
	lw	a6,-24(a5)
	addi	a1,a1,4
	srai	a6,a6,4
	sb	a6,0(a2)
	lw	a4,-16(a5)
	srai	a4,a4,4
	add	a4,a4,a6
	addi	a4,a4,-1
	sb	a4,1(a2)
	lw	a6,-20(a5)
	srai	a6,a6,4
	sb	a6,2(a2)
	lw	a4,-12(a5)
	srai	a4,a4,4
	add	a4,a4,a6
	addi	a4,a4,-1
	sb	a4,3(a2)
	beq	a3,a7,.L1635
.L1643:
	andi	a4,a3,-4
	add	a4,a4,t1
	lw	a4,0(a4)
	lw	a6,-8(a5)
	lw	a2,0(a1)
.L1639:
	andi	t4,a3,3
	bne	a6,zero,.L1642
	add	a4,a4,t4
	sb	zero,0(a4)
	sw	zero,0(a2)
	addi	a3,a3,1
	addi	a5,a5,32
	addi	a1,a1,4
	bne	a3,a7,.L1643
.L1635:
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1644
	lw	ra,60(sp)
	lw	s0,56(sp)
	addi	sp,sp,64
	jr	ra
.L1644:
	call	__stack_chk_fail
	.size	CommonRoiCfg, .-CommonRoiCfg
	.align	1
	.globl	CommonDeblockCfg
	.type	CommonDeblockCfg, @function
CommonDeblockCfg:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	CommonDeblockCfg, .-CommonDeblockCfg
	.section	.rodata.str1.4
	.align	2
.LC133:
	.string	"%s: %s <%s:%u>: RcMode is qpmap or fixedqp, region_link_en need close\n"
	.align	2
.LC135:
	.string	"%s: %s <%s:%u>: tex_detect_en and motion_detect_en open, region_link_en need open\n"
	.align	2
.LC136:
	.string	"motion_detect_en: %d, tex_detect_en: %d, region_link_en: %d"
	.text
	.align	1
	.globl	CommonUpdateRegionLinkParam
	.type	CommonUpdateRegionLinkParam, @function
CommonUpdateRegionLinkParam:
	sw	zero,36(a2)
	beq	a3,zero,.L1685
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lbu	a5,114(a3)
	mv	s2,a3
	mv	s1,a2
	sb	a5,210(a2)
	lbu	a3,115(a3)
	mv	s4,a1
	sb	a3,211(a2)
	lbu	s3,102(s2)
	sb	s3,198(a2)
	lbu	a2,103(s2)
	sb	a2,199(s1)
	lbu	a5,101(s2)
	sb	a5,197(s1)
	lbu	a1,104(s2)
	sb	a1,200(s1)
	lbu	a1,98(s2)
	sb	a1,194(s1)
	lbu	a1,99(s2)
	sb	a1,195(s1)
	bne	a5,zero,.L1650
	sh	zero,198(s1)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
.L1651:
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L1697
.L1647:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1650:
	sw	s5,4(sp)
	lw	a5,184(s4)
	li	a1,1
	mv	s5,a0
	addi	a5,a5,-3
	bleu	a5,a1,.L1698
	lw	a5,104(a4)
	beq	a5,zero,.L1654
	lw	a5,116(a4)
	bne	a5,zero,.L1655
	li	a5,2
	sw	a5,36(s1)
.L1654:
	bne	a2,zero,.L1699
.L1657:
	beq	s3,zero,.L1695
.L1668:
	lbu	a5,210(s1)
	beq	a5,zero,.L1700
	lhu	a4,0(s2)
	lhu	a5,198(s1)
	sh	a4,96(s1)
	lhu	a4,2(s2)
	sh	a4,98(s1)
	lhu	a4,4(s2)
	sh	a4,100(s1)
	lbu	a4,116(s2)
	sb	a4,212(s1)
	lbu	a4,117(s2)
	sb	a4,213(s1)
	lhu	a4,6(s2)
	sh	a4,102(s1)
.L1669:
	beq	a5,zero,.L1696
	lbu	a5,197(s1)
	bne	a5,zero,.L1696
	li	a5,4096
	add	a0,s5,a5
	lw	a4,564(a0)
	li	a5,1
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	beq	a4,a5,.L1701
	lw	s5,4(sp)
	j	.L1651
.L1696:
	lw	s5,4(sp)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	j	.L1651
.L1699:
	bne	a3,zero,.L1658
	li	a1,4096
	mv	a5,a1
	mv	a3,a1
	li	a2,12288
	sw	s6,0(sp)
	addi	a5,a5,-1096
	li	a4,1
	li	s6,257
	li	a0,128
	addi	a1,a1,-96
	addi	a2,a2,542
	addi	a3,a3,-255
	li	t1,256
	li	a7,1024
	li	a6,16
	sh	a1,104(s1)
	sh	a5,106(s1)
	sh	a5,108(s1)
	sh	a2,218(s1)
	sh	a0,228(s1)
	sh	a0,230(s1)
	sh	zero,224(s1)
	sh	zero,226(s1)
	sh	a3,222(s1)
	sb	a4,201(s1)
	sh	a4,202(s1)
	sh	a4,206(s1)
	sh	s6,204(s1)
	sh	s6,214(s1)
	sh	s6,216(s1)
	sh	t1,208(s1)
	sh	a7,220(s1)
	sh	a6,232(s1)
	li	a2,42
	lla	a1,.LANCHOR1+24
	addi	a0,s1,152
	call	memcpy
	lw	a5,36(s1)
	beq	a5,zero,.L1690
	sb	zero,201(s1)
	sb	zero,202(s1)
	sb	zero,204(s1)
	sh	zero,214(s1)
	sh	zero,216(s1)
	sh	s6,194(s1)
	lw	s6,0(sp)
	bne	s3,zero,.L1668
.L1695:
	lhu	a5,198(s1)
	j	.L1669
.L1658:
	li	a2,138
	mv	a1,s2
	addi	a0,s1,96
	call	memcpy
	lbu	a4,201(s1)
	li	a5,1
	beq	a4,a5,.L1659
.L1694:
	lbu	s3,198(s1)
	j	.L1657
.L1690:
	lw	s6,0(sp)
.L1659:
	lw	a5,40(s4)
	li	a4,-199
	bge	a5,a4,.L1694
	li	a4,-299
	bge	a5,a4,.L1702
	li	a5,1
	li	a3,2
.L1662:
	li	a4,1
	sb	a4,204(s1)
	sb	a4,202(s1)
	sb	a5,203(s1)
	sb	a3,214(s1)
	sb	a3,215(s1)
	sb	a5,216(s1)
	sb	a5,217(s1)
	lw	a5,40(s4)
	li	a4,-399
	bge	a5,a4,.L1663
	li	a5,8192
	addi	a5,a5,-192
	sh	a5,104(s1)
.L1664:
	li	a5,8192
	addi	a5,a5,-192
	lbu	s3,198(s1)
	sb	zero,204(s1)
	sb	zero,220(s1)
	sh	a5,106(s1)
	sh	a5,108(s1)
	j	.L1657
.L1685:
	ret
.L1700:
	li	a4,16384
	li	a5,4096
	addi	a5,a5,-1096
	addi	a4,a4,1536
	li	a1,6
	li	a2,10
	li	a3,18
	sh	a5,102(s1)
	sh	a1,96(s1)
	sh	a2,98(s1)
	sh	a4,212(s1)
	sh	a3,100(s1)
	li	a2,42
	lla	a1,.LANCHOR1+68
	addi	a0,s1,110
	call	memcpy
	lhu	a5,198(s1)
	j	.L1669
.L1698:
	li	a5,4096
	sb	zero,197(s1)
	sh	zero,198(s1)
	add	a5,a0,a5
	lw	a5,564(a5)
	beq	a5,a1,.L1703
.L1692:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s5,4(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1655:
	bne	a5,a1,.L1654
	sw	a5,36(s1)
	beq	a2,zero,.L1657
	j	.L1699
.L1701:
	lw	a4,0(s2)
	li	a5,5
	bgtu	a4,a5,.L1692
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-145
	lla	a3,.LANCHOR0+1220
	lla	a2,.LC5
	lla	a0,.LC135
	call	_printk
	lw	s5,4(sp)
	j	.L1651
.L1703:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L1692
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-258
	lla	a3,.LANCHOR0+1220
	lla	a2,.LC5
	lla	a0,.LC133
	call	_printk
	lw	s5,4(sp)
	j	.L1647
.L1702:
	li	a5,0
	li	a3,1
	j	.L1662
.L1663:
	slli	a4,a5,3
	sub	s3,a5,a4
	slli	s3,s3,1
	slli	s3,s3,16
	li	a5,4096
	srli	s3,s3,16
	addi	a5,a5,-96
	mv	a4,s3
	bgeu	s3,a5,.L1665
	mv	a4,a5
.L1665:
	slli	a0,a4,16
	li	a5,8192
	srli	a0,a0,16
	addi	a5,a5,-192
	bleu	a0,a5,.L1666
	mv	a4,a5
	mv	a0,a5
.L1666:
	li	a5,8192
	sh	a4,104(s1)
	addi	a5,a5,-193
	bgtu	s3,a5,.L1664
	call	__floatsidf
	lla	a5,.LC134
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	call	__fixunsdfsi
	slli	a0,a0,16
	srli	a0,a0,16
	li	a5,4096
	addi	a5,a5,903
	sh	a0,106(s1)
	sh	a0,108(s1)
	bleu	s3,a5,.L1667
	li	a5,5
	lbu	s3,198(s1)
	sb	a5,220(s1)
	j	.L1657
.L1667:
	lbu	s3,198(s1)
	sb	zero,220(s1)
	j	.L1657
.L1697:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-143
	lla	a3,.LANCHOR0+1220
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lbu	a3,197(s1)
	lbu	a2,198(s1)
	lbu	a1,199(s1)
	lla	a0,.LC136
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L1647
	.size	CommonUpdateRegionLinkParam, .-CommonUpdateRegionLinkParam
	.align	1
	.globl	CommonReleaseRegionLinkResult
	.type	CommonReleaseRegionLinkResult, @function
CommonReleaseRegionLinkResult:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a5,236(a0)
	mv	s3,a0
	beq	a5,zero,.L1706
	sw	s4,8(sp)
	mv	s4,a1
	ble	a1,zero,.L1707
	sw	s1,20(sp)
	sw	s2,16(sp)
	li	s1,0
.L1709:
	slli	s2,s1,2
	add	a4,a5,s2
	lw	a0,0(a4)
	beq	a0,zero,.L1708
	call	kfree
	lw	a5,236(s3)
	add	a5,a5,s2
	sw	zero,0(a5)
	lw	a5,236(s3)
.L1708:
	addi	s1,s1,1
	bne	s4,s1,.L1709
	lw	s1,20(sp)
	lw	s2,16(sp)
	bne	a5,zero,.L1707
	lw	s4,8(sp)
.L1706:
	sw	zero,236(s3)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L1707:
	mv	a0,a5
	call	kfree
	lw	s4,8(sp)
	sw	zero,236(s3)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.size	CommonReleaseRegionLinkResult, .-CommonReleaseRegionLinkResult
	.align	1
	.globl	CommonReleaseRegionLinkMtbTable
	.type	CommonReleaseRegionLinkMtbTable, @function
CommonReleaseRegionLinkMtbTable:
	addi	sp,sp,-16
	li	a5,8192
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a5,a0,a5
	mv	s1,a0
	lw	a0,1296(a5)
	beq	a0,zero,.L1721
	call	kfree
.L1721:
	li	a5,8192
	add	a5,s1,a5
	lw	a0,1300(a5)
	sw	zero,1296(a5)
	beq	a0,zero,.L1722
	call	kfree
.L1722:
	li	a4,8192
	add	a4,s1,a4
	li	a5,4096
	sw	zero,1300(a4)
	add	a5,s1,a5
	lw	a0,592(a5)
	beq	a0,zero,.L1723
	call	kfree
.L1723:
	li	a5,4096
	add	s1,s1,a5
	sw	zero,592(s1)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	CommonReleaseRegionLinkMtbTable, .-CommonReleaseRegionLinkMtbTable
	.align	1
	.globl	CommonInitRegionDetectLink
	.type	CommonInitRegionDetectLink, @function
CommonInitRegionDetectLink:
	li	a5,12288
	addi	sp,sp,-32
	addi	a5,a5,-688
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	mv	a4,a3
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	mv	a3,a2
	li	s2,12288
	add	a2,a0,a5
	add	s2,s1,s2
	call	CommonUpdateRegionLinkParam
	lw	a5,-652(s2)
	li	a4,1
	beq	a5,a4,.L1755
	li	a4,2
	beq	a5,a4,.L1756
	li	a1,32
	li	a2,24
	li	a3,768
.L1735:
	li	a5,12288
	add	a5,s1,a5
	lbu	a4,-491(a5)
	sw	a1,-680(a5)
	sw	a2,-676(a5)
	sw	a3,-672(a5)
	bne	a4,zero,.L1736
	lw	a5,-448(a5)
	beq	a5,zero,.L1737
.L1736:
	li	a5,16384
	add	a5,s1,a5
	lw	a0,48(a5)
	lw	a5,52(a5)
	beq	a0,zero,.L1788
	beq	a5,zero,.L1739
	li	a5,12288
	add	a5,s1,a5
	lw	a5,-656(a5)
	beq	a5,zero,.L1739
.L1740:
	li	s2,12288
	add	s2,s1,s2
	lbu	a4,-490(s2)
	lw	a5,-452(s2)
	beq	a4,zero,.L1749
	beq	a5,zero,.L1790
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L1756:
	li	a1,64
	li	a2,24
	li	a3,1536
	j	.L1735
.L1755:
	li	a1,32
	li	a2,48
	li	a3,1536
	j	.L1735
.L1749:
	beq	a5,zero,.L1752
	lw	a0,0(a5)
	beq	a0,zero,.L1753
	call	kfree
	lw	a5,-452(s2)
	sw	zero,0(a5)
	lw	a5,-452(s2)
	bne	a5,zero,.L1753
.L1752:
	li	a5,12288
	add	s1,s1,a5
	sw	zero,-452(s1)
.L1794:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L1739:
	sw	s3,12(sp)
	call	kfree
.L1738:
	li	a5,16384
	add	a5,s1,a5
	lw	a0,52(a5)
	sw	zero,48(a5)
	beq	a0,zero,.L1741
	call	kfree
.L1741:
	li	a4,8192
	add	a5,s1,a4
	add	a4,a5,a4
	li	a3,4096
	sw	zero,52(a4)
	add	a5,a5,a3
	lw	a0,-656(a5)
	beq	a0,zero,.L1742
	call	kfree
.L1742:
	li	s2,12288
	add	s2,s1,s2
	li	s3,16384
	sw	zero,-656(s2)
	add	s3,s1,s3
	lw	a5,48(s3)
	beq	a5,zero,.L1791
	li	s2,16384
	add	s2,s1,s2
	lw	a5,52(s2)
	beq	a5,zero,.L1792
.L1744:
	li	s2,12288
	add	s2,s1,s2
	lw	a5,-656(s2)
	beq	a5,zero,.L1793
.L1789:
	lw	s3,12(sp)
	j	.L1740
.L1753:
	mv	a0,a5
	call	kfree
	li	a5,12288
	add	s1,s1,a5
	sw	zero,-452(s1)
	j	.L1794
.L1737:
	li	a5,16384
	add	a5,s1,a5
	lw	a0,48(a5)
	beq	a0,zero,.L1746
	call	kfree
.L1746:
	li	a5,16384
	add	a5,s1,a5
	lw	a0,52(a5)
	sw	zero,48(a5)
	beq	a0,zero,.L1747
	call	kfree
.L1747:
	li	a4,8192
	add	a5,s1,a4
	add	a4,a5,a4
	li	a3,4096
	sw	zero,52(a4)
	add	a5,a5,a3
	lw	a0,-656(a5)
	beq	a0,zero,.L1748
	call	kfree
.L1748:
	li	a5,12288
	add	a5,s1,a5
	sw	zero,-656(a5)
	j	.L1740
.L1791:
	lw	a0,-672(s2)
	li	a1,4096
	addi	a1,a1,-576
	slli	a0,a0,6
	call	__kmalloc
	sw	a0,48(s3)
	lw	a2,-672(s2)
	li	a1,0
	li	s2,16384
	slli	a2,a2,6
	call	memset
	add	s2,s1,s2
	lw	a5,52(s2)
	bne	a5,zero,.L1744
.L1792:
	li	s3,12288
	add	s3,s1,s3
	lw	a0,-672(s3)
	li	a1,4096
	addi	a1,a1,-576
	slli	a0,a0,6
	call	__kmalloc
	sw	a0,52(s2)
	lw	a2,-672(s3)
	li	a1,0
	li	s2,12288
	slli	a2,a2,6
	call	memset
	add	s2,s1,s2
	lw	a5,-656(s2)
	bne	a5,zero,.L1789
.L1793:
	lw	a0,-672(s2)
	li	a1,4096
	addi	a1,a1,-576
	slli	a0,a0,1
	call	__kmalloc
	lw	a2,-672(s2)
	sw	a0,-656(s2)
	li	a1,0
	slli	a2,a2,1
	call	memset
	lw	s3,12(sp)
	j	.L1740
.L1788:
	sw	s3,12(sp)
	j	.L1738
.L1790:
	lw	a0,kmalloc_caches+12
	li	a1,4096
	li	a2,4
	addi	a1,a1,-576
	call	kmalloc_trace
	lw	a5,-672(s2)
	mv	s1,a0
	li	a1,4096
	slli	a0,a5,1
	add	a0,a0,a5
	sw	s1,-452(s2)
	addi	a1,a1,-576
	sw	zero,0(s1)
	slli	a0,a0,2
	call	__kmalloc
	lw	a5,-672(s2)
	lw	a4,-452(s2)
	sw	a0,0(s1)
	slli	a2,a5,1
	lw	a0,0(a4)
	add	a2,a2,a5
	slli	a2,a2,2
	li	a1,0
	call	memset
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.size	CommonInitRegionDetectLink, .-CommonInitRegionDetectLink
	.section	.rodata.str1.4
	.align	2
.LC138:
	.string	"%s: %s <%s:%u>: \033[40;31mresult null\033[0m\n"
	.align	2
.LC139:
	.string	"%s: %s <%s:%u>: \033[40;31mregion null\033[0m\n"
	.align	2
.LC140:
	.string	"nCurrFrmIdx: %d, nFrmCnt: %d, uMaxKeyItl: %d"
	.text
	.align	1
	.globl	CommonInitRegionLinkParam
	.type	CommonInitRegionLinkParam, @function
CommonInitRegionLinkParam:
	addi	sp,sp,-32
	sw	s1,20(sp)
	li	s1,12288
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	sw	s4,8(sp)
	add	s1,a0,s1
	addi	s0,sp,32
	lbu	a5,-489(s1)
	lw	s4,-452(s1)
	mv	s2,a0
	mv	s3,a1
	bne	a5,zero,.L1822
	lbu	a5,-490(s1)
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	bne	a5,zero,.L1797
.L1803:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,564(a5)
	li	a5,1
	beq	a4,a5,.L1823
.L1812:
	lw	a4,0(s1)
	li	a5,2
	bleu	a4,a5,.L1824
.L1795:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1822:
	li	a5,16384
	add	a5,a0,a5
	lw	a2,-672(s1)
	lw	a0,48(a5)
	li	a1,0
	slli	a2,a2,6
	call	memset
	lbu	a0,-470(s1)
	sw	zero,-688(s1)
	call	__floatunsisf
	mv	a5,a0
	lbu	a0,-469(s1)
	sw	a5,-632(s1)
	call	__floatunsisf
	lbu	a5,-490(s1)
	sw	a0,-628(s1)
	beq	a5,zero,.L1821
.L1797:
	beq	s4,zero,.L1825
	lw	a5,0(s4)
	beq	a5,zero,.L1826
	li	a5,12288
	add	a5,s2,a5
	lw	a4,-672(a5)
	lw	a5,-452(a5)
	li	a1,0
	slli	a2,a4,1
	lw	a0,0(a5)
	add	a2,a2,a4
	slli	a2,a2,2
	call	memset
.L1821:
	lla	s1,CDC_GLOBAL_LOG_LEVEL
.L1798:
	li	a5,12288
	add	a5,s2,a5
	lbu	a4,-489(a5)
	beq	a4,zero,.L1803
	lbu	a4,-482(a5)
	beq	a4,zero,.L1803
	lw	a3,36(s3)
	lw	a4,32(s3)
	lbu	a2,-466(a5)
	remu	a4,a4,a3
	bgtu	a4,a2,.L1827
.L1805:
	li	s4,12288
	li	a5,1
	add	s4,s2,s4
	sw	a5,-688(s4)
	lw	a4,36(s3)
	lw	a5,32(s3)
	remu	a5,a5,a4
	bltu	a2,a5,.L1806
	lhu	a5,-580(s4)
	sw	a5,-684(s4)
	j	.L1803
.L1823:
	li	a4,12288
	add	a4,s2,a4
	li	a5,16384
	lw	a2,-672(a4)
	add	a5,s2,a5
	lw	a0,52(a5)
	slli	a2,a2,6
	li	a1,0
	call	memset
	j	.L1812
.L1826:
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s1)
	li	a5,6
	bgtu	a4,a5,.L1798
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-30
	lla	a3,.LANCHOR0+1248
	lla	a2,.LC5
	lla	a0,.LC139
	call	_printk
	j	.L1798
.L1825:
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s1)
	li	a5,6
	bgtu	a4,a5,.L1798
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-32
	lla	a3,.LANCHOR0+1248
	lla	a2,.LC5
	lla	a0,.LC138
	call	_printk
	j	.L1798
.L1827:
	lbu	a5,-467(a5)
	sub	a3,a3,a5
	bltu	a4,a3,.L1803
	j	.L1805
.L1806:
	sw	s5,4(sp)
	lbu	a3,-481(s4)
	lhu	s5,-582(s4)
	beq	a3,zero,.L1807
	sw	s6,0(sp)
	lbu	a0,-467(s4)
	sub	a5,a5,a4
	add	a0,a0,a5
	call	__floatunsisf
	mv	a1,a0
	lbu	a0,-465(s4)
	mv	s4,a1
	call	__floatsisf
	mv	a1,s4
	call	__mulsf3
	mv	a1,a0
	lw	a0,.LC99
	call	__subsf3
	lw	a1,.LC99
	call	__divsf3
	mv	a1,zero
	mv	s6,a0
	call	__ltsf2
	blt	a0,zero,.L1814
	lw	s4,.LC117
	mv	a0,s6
	mv	a1,s4
	call	__gtsf2
	bgt	a0,zero,.L1808
	mv	s4,s6
.L1808:
	mv	a0,s5
	call	__floatsisf
	mv	a1,s4
	call	__mulsf3
	li	s5,12288
	call	__fixsfsi
	add	s5,s2,s5
	sw	a0,-684(s5)
	lw	s5,4(sp)
	lw	s6,0(sp)
	j	.L1803
.L1807:
	sw	s5,-684(s4)
	lw	s5,4(sp)
	j	.L1803
.L1814:
	lw	s4,.LC137
	j	.L1808
.L1824:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,8
	lla	a3,.LANCHOR0+1248
	lla	a2,.LC5
	lla	a0,.LC9
	li	s1,4096
	call	_printk
	add	s1,s2,s1
	lw	a1,564(s1)
	lw	a3,36(s3)
	lw	a2,32(s3)
	lla	a0,.LC140
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L1795
	.size	CommonInitRegionLinkParam, .-CommonInitRegionLinkParam
	.section	.rodata.str1.4
	.align	2
.LC142:
	.string	"step = %d, curveIdx = %d, typeTexRatio[0] = %d, curveIdx = %d, k = %d, delta = %d, fTextureCurThr = %d"
	.align	2
.LC143:
	.string	"textureType = %d, tex_mtb_max_val = %d"
	.align	2
.LC144:
	.string	"ms_cnt = %d, uFlatTexNum = %d, uNormalTexNum = %d, uComplexTexNum = %d, total_num = %d"
	.text
	.align	1
	.globl	CommonCalcRegionLinkTextureThr
	.type	CommonCalcRegionLinkTextureThr, @function
CommonCalcRegionLinkTextureThr:
	addi	sp,sp,-64
	li	a4,16384
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s5,36(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	add	a4,a0,a4
	addi	s0,sp,64
	li	a5,12288
	add	a5,a0,a5
	lw	s2,48(a4)
	lw	a3,-452(a5)
	slli	a4,a1,6
	add	s2,s2,a4
	mv	a4,zero
	lw	s8,0(a3)
	sw	a4,-620(a5)
	lw	s3,0(s2)
	mv	s1,a0
	mv	s5,a1
	beq	s3,zero,.L1851
	slli	a5,a1,1
	add	a5,a5,a1
	slli	a5,a5,2
	add	a5,s8,a5
	lw	a0,0(a5)
	li	a5,100
	mul	a0,a0,a5
	call	__floatunsisf
	mv	a5,a0
	mv	a0,s3
	mv	s3,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	mv	a1,zero
	mv	s4,a0
	call	__ltsf2
	mv	s3,zero
	bge	a0,zero,.L1870
.L1830:
	li	s7,12288
	add	s4,s1,s7
	lbu	a0,-476(s4)
	call	__floatsisf
	mv	a1,s3
	call	__gesf2
	blt	a0,zero,.L1864
	lw	s9,.LC117
	sb	zero,58(s2)
	mv	s10,zero
	sw	s3,-616(s4)
	mv	s7,s10
	li	s6,0
.L1836:
	mv	a1,zero
	mv	a0,s10
	call	__ltsf2
	mv	s4,zero
	blt	a0,zero,.L1846
	mv	s4,s10
.L1846:
	mv	a0,s4
	call	__fixunssfsi
	slli	a0,a0,16
	srli	a0,a0,16
.L1843:
	li	a5,12288
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	add	s1,s1,a5
	lw	a5,0(s10)
	sw	s4,-620(s1)
	sh	a0,52(s2)
	li	s4,2
	bleu	a5,s4,.L1871
.L1828:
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
	addi	sp,sp,64
	jr	ra
.L1864:
	lbu	a0,-475(s4)
	call	__floatsisf
	mv	a1,s3
	call	__gesf2
	blt	a0,zero,.L1865
	lw	a1,.LC124
	li	a5,1
	sb	a5,58(s2)
	mv	a0,s3
	call	__divsf3
	call	__fixunssfsi
	slli	a5,a0,1
	add	a5,s1,a5
	add	a5,a5,s7
	lhu	s10,-578(a5)
	mv	s6,a0
	lhu	a0,-576(a5)
	mv	s7,zero
	sub	a0,a0,s10
	call	__floatsisf
	lw	a1,.LC124
	call	__divsf3
	mv	s9,a0
	slli	a0,s6,2
	add	a0,a0,s6
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s3
	call	__subsf3
	mv	a1,zero
	mv	s4,a0
	call	__ltsf2
	blt	a0,zero,.L1840
	mv	s7,s4
.L1840:
	mv	a1,s9
	mv	a0,s7
	call	__mulsf3
	mv	s4,a0
	mv	a0,s10
	call	__floatsisf
	mv	a1,a0
	mv	a0,s4
	call	__addsf3
	li	a5,12288
	add	a5,s1,a5
	sw	s3,-616(a5)
	mv	a1,zero
	mv	s10,a0
	call	__ltsf2
	blt	a0,zero,.L1836
	j	.L1842
.L1851:
	mv	s4,zero
	mv	s3,s4
	j	.L1830
.L1865:
	li	a5,2
	sb	a5,58(s2)
	lhu	a0,-586(s4)
	mv	s7,zero
	li	s6,0
	call	__floatunsisf
	lw	s9,.LC117
	sw	s3,-616(s4)
	mv	s10,a0
.L1842:
	lw	s4,.LC141
	mv	a0,s10
	mv	a1,s4
	call	__ltsf2
	blt	a0,zero,.L1836
	li	a0,4096
	addi	a0,a0,-1
	j	.L1843
.L1870:
	lw	s3,.LC99
	mv	a0,s4
	mv	a1,s3
	call	__ltsf2
	bge	a0,zero,.L1830
	mv	s3,s4
	j	.L1830
.L1871:
	sw	s11,12(sp)
	lla	s11,CDC_LOG_LEVEL_NAME
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,203
	lla	a3,.LANCHOR0+1276
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,.LC99
	lw	a0,-620(s1)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC99
	mv	a5,a0
	mv	a0,s7
	mv	s7,a5
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC99
	mv	a5,a0
	mv	a0,s9
	mv	s9,a5
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC99
	mv	a5,a0
	mv	a0,s3
	mv	s3,a5
	call	__mulsf3
	call	__fixsfsi
	mv	a3,a0
	mv	a5,s3
	mv	a7,s7
	mv	a6,s9
	mv	a4,s6
	mv	a2,s6
	li	a1,5
	lla	a0,.LC142
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,0(s10)
	bleu	a5,s4,.L1872
.L1869:
	lw	s11,12(sp)
	j	.L1828
.L1872:
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,206
	lla	a3,.LANCHOR0+1276
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lhu	a2,-586(s1)
	lbu	a1,58(s2)
	lla	a0,.LC143
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,0(s10)
	bgtu	a5,s4,.L1869
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,208
	lla	a3,.LANCHOR0+1276
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	li	a4,12
	mul	a4,s5,a4
	lw	a5,0(s2)
	mv	a1,s5
	lla	a0,.LC144
	add	s8,s8,a4
	lw	a4,8(s8)
	lw	a3,4(s8)
	lw	a2,0(s8)
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	s11,12(sp)
	j	.L1828
	.size	CommonCalcRegionLinkTextureThr, .-CommonCalcRegionLinkTextureThr
	.section	.rodata.str1.4
	.align	2
.LC147:
	.string	"ms_cnt: %d, dir_mvx_num[%d, %d, %d, %d], motion_dir_ratio[%d, %d, %d, %d], motion_dir_expand_num[left: %d, right: %d, up: %d, down: %d], dir_mv_avg[mvx: %d, mvy: %d]"
	.align	2
.LC148:
	.string	"mscnt: %d, moving_level_table: %4d"
	.align	2
.LC149:
	.string	"motion_soft_th_en: %d, fMotionTh[%d, %d], fMotionCurThr: %d"
	.align	2
.LC150:
	.string	"motion_ratio: %d, recoverFrameFlag: %d, recoverBaseThr: %d, motion_mtb_val: %d"
	.text
	.align	1
	.globl	CommonCalcRegionLinkMotionThr
	.type	CommonCalcRegionLinkMotionThr, @function
CommonCalcRegionLinkMotionThr:
	addi	sp,sp,-224
	li	a5,16384
	sw	s0,216(sp)
	sw	s2,208(sp)
	sw	s4,200(sp)
	sw	s5,196(sp)
	sw	ra,220(sp)
	sw	s1,212(sp)
	sw	s3,204(sp)
	sw	s6,192(sp)
	sw	s7,188(sp)
	sw	s8,184(sp)
	sw	s9,180(sp)
	addi	s0,sp,224
	add	a5,a0,a5
	lw	s3,48(a5)
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	li	a5,12288
	add	a5,a0,a5
	mv	a4,zero
	slli	s5,a1,6
	add	s3,s3,s5
	sw	a4,-636(a5)
	sw	a4,-640(a5)
	sw	a4,-644(a5)
	sw	a4,-648(a5)
	lw	s1,0(s3)
	mv	s2,a0
	mv	s4,a1
	beq	s1,zero,.L1993
	lw	a5,8(s3)
	lw	a0,4(s3)
	add	a0,a0,a5
	call	__floatsisf
	mv	a5,a0
	mv	a0,s1
	mv	s1,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s1
	call	__divsf3
	lw	a1,.LC99
	call	__mulsf3
	mv	a1,zero
	mv	s7,a0
	call	__ltsf2
	blt	a0,zero,.L1993
	lw	s1,.LC99
	mv	a0,s7
	mv	a1,s1
	call	__ltsf2
	blt	a0,zero,.L1878
	li	s6,12288
	sw	s1,-188(s0)
	add	s1,s2,s6
	lbu	a5,-483(s1)
	bne	a5,zero,.L2028
.L1879:
	lbu	a0,-469(s1)
	call	__floatsisf
	lw	a1,-188(s0)
	call	__lesf2
	ble	a0,zero,.L2026
	mv	s1,zero
.L1896:
	mv	a1,zero
	mv	a0,s1
	call	__ltsf2
	srli	a0,a0,31
.L1958:
	beq	a0,zero,.L1901
	mv	a0,zero
	j	.L1957
.L1993:
	mv	s7,zero
.L1878:
	li	s6,12288
	add	s1,s2,s6
	lbu	a5,-483(s1)
	sw	s7,-188(s0)
	beq	a5,zero,.L1879
.L2028:
	lbu	a0,-470(s1)
	call	__floatsisf
	lw	s7,-188(s0)
	mv	a1,s7
	call	__gesf2
	blt	a0,zero,.L2029
	mv	s1,zero
.L1901:
	mv	a0,s1
.L1957:
	li	s6,12288
	add	s6,s2,s6
	addi	s7,s0,-164
	sw	a0,-624(s6)
	li	a2,96
	li	a1,0
	mv	a0,s7
	call	memset
	lw	a0,0(s3)
	lw	a2,36(s3)
	lw	a3,40(s3)
	li	a5,12288
	div	a2,a2,a0
	addi	a5,a5,-688
	add	a5,s2,a5
	mv	a1,zero
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	div	a3,a3,a0
	sw	a2,36(s3)
	sw	a3,40(s3)
	sb	zero,24(a5)
	sb	zero,25(a5)
	sb	zero,26(a5)
	sb	zero,27(a5)
	lw	s9,-624(s6)
	mv	a0,s9
	call	__gtsf2
	bgt	a0,zero,.L2030
.L1903:
	mv	a0,s9
	mv	a1,zero
	call	__nesf2
	lw	a4,-188(s0)
	snez	a0,a0
	li	s1,12288
	lw	a5,0(s8)
	add	s1,s2,s1
	sb	a0,60(s3)
	sw	a4,-612(s1)
	li	s2,2
	bleu	a5,s2,.L2031
.L1873:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2032
	lw	ra,220(sp)
	lw	s0,216(sp)
	lw	s1,212(sp)
	lw	s2,208(sp)
	lw	s3,204(sp)
	lw	s4,200(sp)
	lw	s5,196(sp)
	lw	s6,192(sp)
	lw	s7,188(sp)
	lw	s8,184(sp)
	lw	s9,180(sp)
	addi	sp,sp,224
	jr	ra
.L2029:
	lbu	a0,-469(s1)
	call	__floatsisf
	mv	a1,s7
	call	__gesf2
	bge	a0,zero,.L2033
.L2026:
	lw	a5,-688(s1)
	bne	a5,zero,.L2034
	lhu	a0,-584(s1)
	call	__floatunsisf
	mv	s1,a0
.L1895:
	lw	s6,.LC145
	mv	a0,s1
	mv	a1,s6
	call	__ltsf2
	blt	a0,zero,.L1896
	mv	a0,s6
	j	.L1957
.L2030:
	sw	s10,176(sp)
	sw	s11,172(sp)
	lbu	a4,-486(s6)
	li	a5,16384
	add	a5,s2,a5
	lw	s9,48(a5)
	beq	a4,zero,.L1906
	add	s8,s9,s5
	lw	a0,28(s8)
	call	__floatsisf
	lw	a1,.LC99
	call	__mulsf3
	mv	s10,a0
	lw	a0,0(s8)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s10
	call	__divsf3
	sw	a0,-648(s6)
	mv	s10,a0
	lw	a0,32(s8)
	call	__floatsisf
	lw	a1,.LC99
	call	__mulsf3
	mv	s11,a0
	lw	a0,0(s8)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s11
	call	__divsf3
	lw	s1,.LC146
	mv	s11,a0
	sw	s11,-644(s6)
	mv	a0,s10
	mv	a1,s1
	call	__gesf2
	blt	a0,zero,.L2018
	lbu	a5,-484(s6)
	beq	a5,zero,.L1906
	lw	a3,36(s8)
	lw	a4,-600(s6)
	li	a2,2
	slli	a5,a3,1
	add	a5,a5,a3
	neg	a3,a4
	bltu	a5,a3,.L1910
	srli	a4,a4,1
	neg	a4,a4
	sltu	a2,a5,a4
.L1910:
	li	a5,12288
	add	a5,s2,a5
	sb	a2,-663(a5)
.L1906:
	li	s6,12288
	add	s6,s2,s6
	lbu	a5,-485(s6)
	beq	a5,zero,.L1914
	add	s8,s9,s5
	lw	a0,20(s8)
	call	__floatsisf
	lw	a1,.LC99
	call	__mulsf3
	mv	s10,a0
	lw	a0,0(s8)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s10
	call	__divsf3
	sw	a0,-640(s6)
	mv	s10,a0
	lw	a0,24(s8)
	call	__floatsisf
	lw	a1,.LC99
	call	__mulsf3
	mv	s11,a0
	lw	a0,0(s8)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s11
	call	__divsf3
	lw	s1,.LC146
	mv	s11,a0
	sw	s11,-636(s6)
	mv	a0,s10
	mv	a1,s1
	call	__gesf2
	blt	a0,zero,.L2019
	lbu	a5,-484(s6)
	beq	a5,zero,.L1914
	lw	a5,-596(s6)
	lw	a3,40(s8)
	li	a4,2
	neg	a2,a5
	bltu	a3,a2,.L1918
	srli	a5,a5,1
	neg	a5,a5
	sltu	a4,a3,a5
.L1918:
	li	a5,12288
	add	a5,s2,a5
	sb	a4,-661(a5)
.L1914:
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s8)
	li	a5,2
	bleu	a4,a5,.L2035
.L1921:
	li	a0,12288
	add	a0,s2,a0
	lbu	a2,-664(a0)
	lbu	a3,-663(a0)
	lbu	a4,-662(a0)
	lbu	a5,-661(a0)
	lbu	t1,-474(a0)
	lbu	a7,-473(a0)
	lbu	a6,-472(a0)
	lbu	a1,-471(a0)
	add	t1,t1,a2
	add	a7,a7,a3
	add	a6,a6,a4
	add	a1,a1,a5
	andi	t1,t1,0xff
	andi	t6,a7,0xff
	andi	a6,a6,0xff
	andi	a1,a1,0xff
	sb	t1,-664(a0)
	sb	t6,-663(a0)
	sb	a6,-662(a0)
	sb	a1,-661(a0)
	beq	t1,zero,.L1970
	lw	t3,-680(a0)
	li	a5,1
	mv	a2,s7
	rem	t3,s4,t3
	li	t4,22
	blt	t3,a5,.L2036
.L1923:
	beq	a5,t4,.L1971
	sub	a4,s4,a5
	not	a3,a4
	lw	a7,-672(a0)
	srai	a3,a3,31
	and	a4,a4,a3
	bleu	a4,a7,.L1925
	mv	a4,a7
.L1925:
	sw	a4,0(a2)
	addi	a4,a5,1
	addi	a2,a2,4
	bgt	a4,t1,.L1922
	mv	a5,a4
	bge	t3,a5,.L1923
.L2036:
	addi	a5,a5,-1
.L1922:
	beq	t6,zero,.L1927
	li	t4,12288
	add	t4,s2,t4
	lw	t1,-680(t4)
	li	t5,1
	add	t3,s4,t5
	rem	a4,s4,t1
	slli	a2,a5,2
	addi	t1,t1,-1
	add	a7,t6,a5
	add	a2,s7,a2
	sub	t5,t5,a5
	sub	t3,t3,a5
	li	t6,21
	sub	t1,t1,a4
	j	.L1930
.L2037:
	beq	a5,t6,.L1927
	add	a4,t3,a5
	not	a3,a4
	lw	a0,-672(t4)
	srai	a3,a3,31
	and	a4,a4,a3
	addi	a5,a5,1
	bleu	a4,a0,.L1929
	mv	a4,a0
.L1929:
	sw	a4,0(a2)
	addi	a2,a2,4
	beq	a5,a7,.L1927
.L1930:
	add	a3,t5,a5
	ble	a3,t1,.L2037
.L1927:
	beq	a6,zero,.L1931
	li	a0,12288
	add	a0,s2,a0
	lw	a7,-680(a0)
	slli	a3,a5,2
	add	a6,a6,a5
	sub	a4,s4,a7
	add	a3,s7,a3
	li	t1,21
.L1933:
	blt	a4,zero,.L1931
	beq	a5,t1,.L1931
	lw	a2,-672(a0)
	addi	a5,a5,1
	bleu	a2,a4,.L1932
	mv	a2,a4
.L1932:
	sw	a2,0(a3)
	sub	a4,a4,a7
	addi	a3,a3,4
	bne	a5,a6,.L1933
.L1931:
	beq	a1,zero,.L1934
	li	a4,12288
	add	a4,s2,a4
	lw	a6,-680(a4)
	slli	a3,a5,2
	lw	a0,-672(a4)
	add	a1,a1,a5
	add	a4,s4,a6
	add	a3,s7,a3
	li	a7,21
.L1941:
	bltu	a0,a4,.L1934
	beq	a5,a7,.L1973
	addi	a5,a5,1
	li	a2,0
	blt	a4,zero,.L1940
	mv	a2,a4
	bleu	a4,a0,.L1940
	mv	a2,a0
.L1940:
	sw	a2,0(a3)
	add	a4,a4,a6
	addi	a3,a3,4
	bne	a5,a1,.L1941
	mv	a4,a5
	sw	a5,-184(s0)
	li	a5,19
	bgt	a4,a5,.L2022
.L1938:
	li	a5,16384
	add	a5,s2,a5
	lw	s6,48(a5)
	li	a5,12288
	add	s11,s2,a5
	li	s5,0
	j	.L1952
.L1944:
	lhu	a0,52(s9)
	sw	a4,-180(s0)
	call	__floatunsisf
	lbu	a2,-468(s11)
	sw	a0,-620(s11)
	lbu	s1,58(s9)
	lw	s10,-624(s11)
	beq	a2,zero,.L1946
	lw	a4,-180(s0)
	lw	a7,-680(s11)
	sub	a4,a4,s4
	srai	a0,a4,31
	xor	a4,a0,a4
	sub	a4,a4,a0
	blt	a4,a7,.L1947
	div	a4,a4,a7
.L1947:
	li	a0,100
	mul	a4,a2,a4
	not	a2,a4
	srai	a2,a2,31
	and	a4,a4,a2
	ble	a4,a0,.L1949
	mv	a4,a0
.L1949:
	li	a0,100
	sub	a0,a0,a4
	call	__floatsisf
	mv	a1,s10
	call	__mulsf3
	lla	a5,.LC99
	lw	a1,0(a5)
	call	__divsf3
	mv	s10,a0
.L1946:
	mv	a0,s10
	call	__fixunssfsi
	sh	a0,54(s9)
	lw	a4,0(s7)
	li	a5,1
	slli	s1,s1,1
	slli	a4,a4,6
	add	a4,s6,a4
	sb	a5,59(a4)
	add	s1,s11,s1
	lhu	s1,-464(s1)
	li	a5,256
	sub	a0,a5,s1
	call	__floatsisf
	mv	a1,s10
	call	__mulsf3
	mv	a4,a0
	mv	a0,s1
	mv	s1,a4
	call	__floatsisf
	lw	a1,-620(s11)
	call	__mulsf3
	mv	a1,a0
	mv	a0,s1
	call	__addsf3
	call	__fixsfsi
	srai	a0,a0,8
	slli	a4,a0,16
	srli	a4,a4,16
	li	a5,4096
	bltu	a4,a5,.L1950
	addi	a0,a5,-1
.L1950:
	lw	a3,0(s7)
	lw	a4,-656(s11)
	sh	a0,-668(s11)
	slli	a3,a3,1
	add	a4,a4,a3
	sh	a0,0(a4)
	lw	a4,0(s7)
	lw	a2,0(s8)
	li	a3,2
	slli	a4,a4,6
	add	a4,s6,a4
	sh	a0,56(a4)
	bleu	a2,a3,.L2038
.L1945:
	lw	a5,-184(s0)
	addi	s5,s5,1
	addi	s7,s7,4
	ble	a5,s5,.L2023
.L1952:
	lw	a4,0(s7)
	slli	a3,a4,6
	add	s9,s6,a3
	lbu	a2,59(s9)
	bne	a2,zero,.L1944
	bgt	a4,zero,.L1944
	lw	a2,-672(s11)
	bltu	a4,a2,.L1944
	lw	a5,-184(s0)
	addi	s5,s5,1
	addi	s7,s7,4
	bgt	a5,s5,.L1952
.L2023:
	li	a5,12288
	add	a5,s2,a5
	lw	s9,-624(a5)
	lw	s10,176(sp)
	lw	s11,172(sp)
	j	.L1903
.L2034:
	lw	a0,-684(s1)
	call	__floatunsisf
	mv	s1,a0
	j	.L1895
.L2033:
	lw	a1,.LC124
	mv	a0,s7
	call	__divsf3
	call	__fixunssfsi
	slli	a5,a0,2
	slli	s1,a0,1
	add	a0,a5,a0
	call	__floatunsisf
	mv	a1,a0
	add	s1,s2,s1
	mv	a0,s7
	call	__subsf3
	add	s1,s1,s6
	lhu	a5,-534(s1)
	lhu	s8,-536(s1)
	mv	s1,a0
	sub	a0,a5,s8
	call	__floatsisf
	lw	a1,.LC124
	call	__divsf3
	mv	a1,zero
	mv	s6,a0
	mv	a0,s1
	call	__ltsf2
	mv	a1,zero
	blt	a0,zero,.L1884
	mv	a1,s1
.L1884:
	mv	a0,s6
	call	__mulsf3
	mv	s1,a0
	mv	a0,s8
	call	__floatsisf
	mv	a1,a0
	mv	a0,s1
	call	__addsf3
	mv	a1,zero
	mv	s6,a0
	call	__ltsf2
	blt	a0,zero,.L1886
	lw	s1,.LC141
	mv	a0,s6
	mv	a1,s1
	call	__ltsf2
	bge	a0,zero,.L1901
.L1886:
	mv	a1,zero
	mv	a0,s6
	call	__ltsf2
	mv	s1,zero
	blt	a0,zero,.L1890
	mv	s1,s6
.L1890:
	mv	a0,s1
	mv	a1,zero
	call	__ltsf2
	srli	a0,a0,31
	j	.L1958
.L2019:
	mv	a1,s1
	mv	a0,s11
	call	__gesf2
	blt	a0,zero,.L1914
	lbu	a5,-484(s6)
	beq	a5,zero,.L1914
	lw	a3,40(s8)
	lw	a5,-596(s6)
	li	a4,2
	bgtu	a3,a5,.L1920
	srli	a5,a5,1
	sgtu	a4,a3,a5
.L1920:
	li	a5,12288
	add	a5,s2,a5
	sb	a4,-662(a5)
	j	.L1914
.L2018:
	mv	a1,s1
	mv	a0,s11
	call	__gesf2
	blt	a0,zero,.L1906
	lbu	a5,-484(s6)
	beq	a5,zero,.L1906
	lw	a3,36(s8)
	lw	a4,-600(s6)
	li	a2,2
	slli	a5,a3,1
	add	a5,a5,a3
	bgtu	a5,a4,.L1912
	srli	a4,a4,1
	sgtu	a2,a5,a4
.L1912:
	li	a5,12288
	add	a5,s2,a5
	sb	a2,-664(a5)
	j	.L1906
.L1973:
	li	a5,19
.L2022:
	sw	a5,-184(s0)
	j	.L1938
.L1971:
	li	a5,21
	j	.L1922
.L1934:
	li	a4,19
	sw	a5,-184(s0)
	ble	a5,a4,.L1937
	sw	a4,-184(s0)
.L1937:
	beq	a5,zero,.L2023
	j	.L1938
.L1970:
	li	a5,0
	j	.L1922
.L2032:
	sw	s10,176(sp)
	sw	s11,172(sp)
	call	__stack_chk_fail
.L2031:
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,249
	lla	a3,.LANCHOR0+1364
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,.LC99
	lw	a0,-624(s1)
	call	__mulsf3
	call	__fixsfsi
	lbu	a3,-469(s1)
	lbu	a2,-470(s1)
	li	a5,100
	mul	a3,a3,a5
	lbu	a1,-483(s1)
	mv	a4,a0
	lla	a0,.LC149
	mul	a2,a2,a5
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,0(s8)
	bgtu	a5,s2,.L1873
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,254
	lla	a3,.LANCHOR0+1364
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,.LC99
	lw	a0,-188(s0)
	lhu	s3,-584(s1)
	lw	s2,-684(s1)
	lw	s1,-688(s1)
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	mv	a4,s3
	mv	a3,s2
	mv	a2,s1
	lla	a0,.LC150
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L1873
.L2035:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	lla	a2,.LC5
	lla	a3,.LANCHOR0+1308
	addi	a4,a4,56
	lla	a0,.LC9
	call	_printk
	li	a4,12288
	add	s1,s2,a4
	lw	a0,-644(s1)
	lw	a1,.LC99
	add	s9,s9,s5
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC99
	mv	s5,a0
	lw	a0,-648(s1)
	call	__mulsf3
	call	__fixsfsi
	lw	a3,40(s9)
	lw	a5,24(s9)
	lw	s11,20(s9)
	lw	s10,32(s9)
	lw	s6,28(s9)
	sw	a3,28(sp)
	lw	a3,36(s9)
	lw	a1,.LC99
	mv	s9,a0
	sw	a3,24(sp)
	lbu	a3,-661(s1)
	sw	a5,-180(s0)
	sw	a3,20(sp)
	lbu	a3,-662(s1)
	sw	a3,16(sp)
	lbu	a3,-663(s1)
	sw	a3,12(sp)
	lbu	a3,-664(s1)
	sw	a3,8(sp)
	lw	a0,-636(s1)
	call	__mulsf3
	call	__fixsfsi
	sw	a0,4(sp)
	lw	a0,-640(s1)
	lw	a1,.LC99
	call	__mulsf3
	call	__fixsfsi
	lw	a5,-180(s0)
	mv	a7,s5
	mv	a6,s9
	mv	a4,s11
	mv	a3,s10
	mv	a2,s6
	sw	a0,0(sp)
	mv	a1,s4
	lla	a0,.LC147
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L1921
.L2038:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	li	a4,4096
	lla	a3,.LANCHOR0+1336
	addi	a4,a4,141
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a1,0(s7)
	li	a4,4096
	addi	a4,a4,-624
	add	a4,a1,a4
	slli	a4,a4,1
	add	a4,s2,a4
	lhu	a2,14(a4)
	lla	a0,.LC148
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L1945
	.size	CommonCalcRegionLinkMotionThr, .-CommonCalcRegionLinkMotionThr
	.section	.rodata.str1.4
	.align	2
.LC151:
	.string	"frameNum:%d, ms_cnt: %d, flatRatio-motionRatio = %d, %d, texture-motion-cur: %d, %d, %d"
	.text
	.align	1
	.globl	CommonCalcRegionLinkThr
	.type	CommonCalcRegionLinkThr, @function
CommonCalcRegionLinkThr:
	addi	sp,sp,-64
	li	a5,4096
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s6,32(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	add	a5,a0,a5
	addi	s0,sp,64
	lw	s6,544(a5)
	li	a5,16384
	add	a5,a0,a5
	lw	s3,48(a5)
	lw	a5,108(a1)
	addi	s6,s6,-3
	slli	s8,a2,6
	seqz	s6,s6
	mv	s1,a0
	mv	s7,a1
	mv	s4,a2
	add	s3,s3,s8
	slli	s5,a2,1
	beq	a5,s6,.L2061
.L2040:
	li	s2,12288
	add	s2,s1,s2
	lw	s9,-624(s2)
	mv	a1,zero
	lw	s10,-620(s2)
	mv	a0,s9
	call	__eqsf2
	bne	a0,zero,.L2057
	mv	a0,s10
	call	__fixsfsi
.L2046:
	lw	a3,32(s7)
	li	a4,1
	mv	a5,a0
	bleu	a3,a4,.L2047
	li	a4,12288
	add	a4,s1,a4
	lbu	a3,-479(a4)
	beq	a3,zero,.L2048
	lw	a3,108(s7)
	beq	a3,s6,.L2049
	lbu	a4,-480(a4)
	bne	a4,zero,.L2049
.L2047:
	slli	a3,a5,16
	srli	a3,a3,16
	li	a4,4096
	bltu	a3,a4,.L2051
	addi	a5,a4,-1
.L2051:
	li	s2,12288
	add	s2,s1,s2
	lw	a4,-656(s2)
	sh	a5,-668(s2)
	li	a3,2
	add	a4,a4,s5
	sh	a5,0(a4)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sh	a5,56(s3)
	bleu	a4,a3,.L2062
.L2039:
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
	addi	sp,sp,64
	jr	ra
.L2057:
	sw	s11,12(sp)
	lbu	a5,58(s3)
	li	a0,256
	slli	a5,a5,1
	add	s2,s2,a5
	lhu	s11,-464(s2)
	sub	a0,a0,s11
	call	__floatsisf
	mv	a1,s9
	call	__mulsf3
	mv	s2,a0
	mv	a0,s11
	call	__floatsisf
	mv	a1,s10
	call	__mulsf3
	mv	a1,a0
	mv	a0,s2
	call	__addsf3
	call	__fixsfsi
	lw	s11,12(sp)
	srai	a0,a0,8
	j	.L2046
.L2048:
	lbu	a4,-480(a4)
	beq	a4,zero,.L2047
	lw	a4,108(s7)
	beq	a4,s6,.L2047
.L2049:
	li	a5,16384
	add	a5,s1,a5
	lw	a5,52(a5)
	li	a3,12288
	add	a3,s1,a3
	lhu	a4,-458(a3)
	add	a5,a5,s8
	lhu	a2,56(a5)
	li	a5,256
	sub	a5,a5,a4
	mul	a5,a5,a2
	sh	a2,-666(a3)
	mul	a4,a4,a0
	add	a5,a5,a4
	srai	a5,a5,8
	j	.L2047
.L2061:
	lbu	a5,59(s3)
	li	s2,12288
	add	s2,a0,s2
	lw	s10,-624(s2)
	beq	a5,zero,.L2060
	lw	a5,-656(s2)
	add	a5,a5,s5
	lhu	s9,0(a5)
	mv	a0,s9
	call	__floatsisf
	mv	a1,s10
	call	__gtsf2
	ble	a0,zero,.L2060
	mv	a0,s9
	call	__floatunsisf
	sw	a0,-624(s2)
	sh	s9,54(s3)
	j	.L2040
.L2060:
	mv	a0,s10
	call	__fixunssfsi
	slli	s9,a0,16
	srli	s9,s9,16
	sh	s9,54(s3)
	j	.L2040
.L2062:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	lla	a3,.LANCHOR0+1396
	lla	a2,.LC5
	addi	a4,a4,294
	lla	a0,.LC9
	call	_printk
	lw	a0,-624(s2)
	li	s6,4096
	lhu	s7,-668(s2)
	call	__fixsfsi
	mv	s5,a0
	lw	a0,-620(s2)
	add	s6,s1,s6
	call	__fixsfsi
	mv	s3,a0
	lw	a0,-612(s2)
	call	__fixsfsi
	mv	a4,a0
	lw	a0,-616(s2)
	mv	s2,a4
	call	__fixsfsi
	lw	a1,564(s6)
	mv	a3,a0
	mv	a7,s7
	mv	a6,s5
	mv	a5,s3
	mv	a4,s2
	mv	a2,s4
	lla	a0,.LC151
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L2039
	.size	CommonCalcRegionLinkThr, .-CommonCalcRegionLinkThr
	.section	.rodata.str1.4
	.align	2
.LC152:
	.string	"mbNum:%d, table_cnt:%d, total_num:%d, mad: %d"
	.align	2
.LC153:
	.string	"%d, %d, %d"
	.text
	.align	1
	.globl	CommonRegionLinkStat
	.type	CommonRegionLinkStat, @function
CommonRegionLinkStat:
	addi	sp,sp,-48
	li	a5,12288
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	add	a5,a0,a5
	addi	s0,sp,48
	lw	a6,-600(a5)
	li	a1,16384
	add	a1,a0,a1
	mv	s2,a0
	li	a0,15
	lw	s9,-452(a5)
	lw	s1,48(a1)
	mv	s4,a2
	mv	s5,a3
	mv	s3,a4
	bleu	a6,a0,.L2087
	lw	a4,-596(a5)
	bgtu	a4,a0,.L2116
.L2087:
	li	s6,0
	li	s8,0
.L2064:
	slli	a5,s5,6
	add	s1,s1,a5
	lw	a5,0(s1)
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	li	a4,2
	add	a5,a5,s3
	sw	a5,0(s1)
	lw	a5,0(s7)
	bleu	a5,a4,.L2117
.L2065:
	li	a5,12288
	add	a5,s2,a5
	lbu	a4,-490(a5)
	beq	a4,zero,.L2066
	beq	s9,zero,.L2066
	lw	a3,-452(a5)
	slli	a4,s5,1
	lbu	a2,23(s4)
	lw	a3,0(a3)
	lhu	a1,-592(a5)
	add	a4,a4,s5
	slli	a4,a4,2
	add	a4,a3,a4
	bgeu	a1,a2,.L2118
	lhu	a5,-590(a5)
	bltu	a5,a2,.L2068
	lw	a5,4(a4)
	add	a5,a5,s3
	sw	a5,4(a4)
.L2066:
	li	a5,12288
	add	a5,s2,a5
	lbu	a4,-489(a5)
	beq	a4,zero,.L2069
	lbu	a4,-486(a5)
	or	a4,s8,a4
	beq	a4,zero,.L2070
	lw	a5,0(s4)
	srai	a5,a5,2
	ble	a5,zero,.L2071
.L2122:
	li	a4,12288
	add	a4,s2,a4
	lhu	a4,-456(a4)
	blt	a4,a5,.L2119
.L2072:
	srai	a3,a5,31
	xor	a4,a3,a5
	sub	a4,a4,a3
	mul	a4,a4,s3
	lw	a1,44(s1)
	lw	a2,36(s1)
	li	a3,12288
	add	a3,s2,a3
	mul	a5,s3,a5
	add	a4,a1,a4
	sw	a4,44(s1)
	add	a5,a2,a5
	sw	a5,36(s1)
	lbu	a5,-489(a3)
	beq	a5,zero,.L2073
	lbu	a5,-485(a3)
	beq	a5,zero,.L2073
.L2076:
	lw	a5,4(s4)
	srai	a5,a5,2
	ble	a5,zero,.L2120
.L2074:
	li	a4,12288
	add	a4,s2,a4
	lhu	a4,-456(a4)
	bge	a4,a5,.L2078
	lw	a4,24(s1)
	add	a4,a4,s3
	sw	a4,24(s1)
.L2078:
	srai	a3,a5,31
	xor	a4,a3,a5
	sub	a4,a4,a3
	mul	a4,a4,s3
	lw	a2,48(s1)
	lw	a3,40(s1)
	mul	a5,s3,a5
	add	a4,a2,a4
	sw	a4,48(s1)
	add	a5,a3,a5
	sw	a5,40(s1)
.L2077:
	lw	a4,0(s7)
	li	a5,2
	bleu	a4,a5,.L2121
.L2079:
	beq	s6,zero,.L2063
	li	a5,12288
	add	a5,s2,a5
	lbu	a4,-489(a5)
	beq	a4,zero,.L2063
	lw	a4,8(s4)
	bne	a4,zero,.L2081
	lw	a4,4(s4)
	lw	a3,0(s4)
	or	a2,a4,a3
	bne	a2,zero,.L2082
	lw	a5,16(s1)
	add	a5,a5,s3
	sw	a5,16(s1)
.L2063:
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
.L2069:
	beq	s8,zero,.L2077
	lw	a5,0(s4)
	srai	a5,a5,2
	bgt	a5,zero,.L2122
.L2071:
	beq	a5,zero,.L2072
	li	a4,12288
	add	a4,s2,a4
	lhu	a4,-456(a4)
	neg	a4,a4
	ble	a4,a5,.L2072
	lw	a4,28(s1)
	add	a4,a4,s3
	sw	a4,28(s1)
	j	.L2072
.L2116:
	lbu	s6,-491(a5)
	lbu	s8,-448(a5)
	j	.L2064
.L2073:
	beq	s8,zero,.L2077
	lw	a5,4(s4)
	srai	a5,a5,2
	bgt	a5,zero,.L2074
.L2120:
	beq	a5,zero,.L2078
	li	a4,12288
	add	a4,s2,a4
	lhu	a4,-456(a4)
	neg	a4,a4
	ble	a4,a5,.L2078
	lw	a4,20(s1)
	add	a4,a4,s3
	sw	a4,20(s1)
	j	.L2078
.L2070:
	lbu	a5,-485(a5)
	bne	a5,zero,.L2076
	j	.L2077
.L2119:
	lw	a4,32(s1)
	add	a4,a4,s3
	sw	a4,32(s1)
	j	.L2072
.L2118:
	lw	a5,0(a4)
	add	a5,a5,s3
	sw	a5,0(a4)
	j	.L2066
.L2081:
	lw	a5,4(s1)
	add	a5,a5,s3
	sw	a5,4(s1)
	j	.L2063
.L2082:
	srai	a1,a4,31
	srai	a2,a3,31
	lhu	a5,-456(a5)
	xor	a4,a1,a4
	xor	a3,a2,a3
	sub	a4,a4,a1
	sub	a3,a3,a2
	slli	a5,a5,1
	add	a4,a4,a3
	ble	a4,a5,.L2083
	lw	a5,8(s1)
	add	a5,a5,s3
	sw	a5,8(s1)
	j	.L2063
.L2068:
	lw	a5,8(a4)
	add	a5,a5,s3
	sw	a5,8(a4)
	j	.L2066
.L2083:
	lw	a5,12(s1)
	add	a5,a5,s3
	sw	a5,12(s1)
	j	.L2063
.L2121:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,351
	lla	a3,.LANCHOR0+1420
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a3,0(s1)
	lw	a2,40(s1)
	lw	a1,36(s1)
	lla	a0,.LC153
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L2079
.L2117:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,317
	lla	a3,.LANCHOR0+1420
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lbu	a4,23(s4)
	lw	a3,0(s1)
	mv	a2,s5
	mv	a1,s3
	lla	a0,.LC152
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L2065
	.size	CommonRegionLinkStat, .-CommonRegionLinkStat
	.section	.rodata.str1.4
	.align	2
.LC154:
	.string	"%s: %s <%s:%u>: regionlink open fail, region width : %d, region height : %d\n"
	.text
	.align	1
	.globl	CommonRegionLinkCfg
	.type	CommonRegionLinkCfg, @function
CommonRegionLinkCfg:
	addi	sp,sp,-32
	sw	s1,20(sp)
	li	s1,12288
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s4,8(sp)
	add	s1,a0,s1
	addi	s0,sp,32
	lw	a3,-672(s1)
	li	a5,70
	li	a2,16384
	mul	a3,a3,a5
	lw	a5,-600(s1)
	add	a2,a0,a2
	li	a4,4096
	lw	s4,48(a2)
	add	a4,a0,a4
	li	a2,15
	mv	s2,a0
	sw	a3,-604(s1)
	lw	a4,564(a4)
	bleu	a5,a2,.L2124
	lw	a3,-596(s1)
	bleu	a3,a2,.L2125
	sw	s3,12(sp)
	sw	s5,4(sp)
	lbu	a5,-448(s1)
	lbu	s5,-491(s1)
	mv	s3,a1
	beq	a5,zero,.L2145
	li	a0,12288
	addi	a0,a0,-440
	li	a2,4096
	add	a0,s2,a0
	addi	a2,a2,488
	li	a1,0
	call	memset
	bne	s5,zero,.L2136
	lw	a2,-672(s1)
	mv	a0,s4
	li	a1,0
	slli	a2,a2,6
	call	memset
.L2144:
	lw	s3,12(sp)
	lw	s5,4(sp)
.L2123:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L2125:
	li	a2,2
	bne	a4,a2,.L2123
	bne	a3,zero,.L2123
	j	.L2143
.L2124:
	li	a3,2
	bne	a4,a3,.L2123
	bne	a5,zero,.L2132
.L2143:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bgtu	a3,a4,.L2123
	li	a4,12288
	add	a4,s2,a4
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a6,-596(a4)
	lw	a1,20(a3)
	li	a4,4096
	addi	a4,a4,387
	lla	a3,.LANCHOR0+1444
	lla	a2,.LC5
	lla	a0,.LC154
	call	_printk
	j	.L2123
.L2145:
	beq	s5,zero,.L2144
.L2136:
	mv	a1,s3
	mv	a0,s2
	call	CommonInitRegionLinkParam
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s3,12(sp)
	lw	s5,4(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L2132:
	lw	a4,-596(s1)
	beq	a4,zero,.L2143
	j	.L2123
	.size	CommonRegionLinkCfg, .-CommonRegionLinkCfg
	.section	.rodata.str1.4
	.align	2
.LC155:
	.string	"nFrmCnt: %d, uMaxKeyItl: %d"
	.text
	.align	1
	.globl	CommonRegionLinkCal
	.type	CommonRegionLinkCal, @function
CommonRegionLinkCal:
	addi	sp,sp,-80
	li	a5,12288
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s7,44(sp)
	sw	ra,76(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s9,36(sp)
	sw	s11,28(sp)
	addi	s0,sp,80
	add	a5,a0,a5
	mv	s7,a1
	lw	a1,-452(a5)
	lw	a2,-600(a5)
	li	a4,16384
	add	a4,a0,a4
	li	a3,15
	sw	a1,-68(s0)
	lw	s9,48(a4)
	mv	s1,a0
	bleu	a2,a3,.L2168
	lw	a4,-596(a5)
	bgtu	a4,a3,.L2192
.L2168:
	li	s2,0
	li	s3,0
.L2147:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L2193
.L2148:
	lw	a5,32(s7)
	lw	a3,36(s7)
	li	a4,1
	remu	a5,a5,a3
	bleu	a5,a4,.L2149
	li	a5,12288
	add	a5,s1,a5
	sw	zero,-608(a5)
.L2149:
	li	s11,12288
	add	s11,s1,s11
	lw	a2,-672(s11)
	beq	a2,zero,.L2150
	li	a3,12288
	addi	a3,a3,-440
	li	s6,780902400
	sw	s8,40(sp)
	sw	s10,32(sp)
	add	s8,s1,a3
	addi	s6,s6,745
	li	s10,0
	li	s5,16384
	li	s4,1
.L2158:
	beq	s3,zero,.L2151
	lw	a4,0(s9)
	beq	a4,zero,.L2151
	lw	a1,36(s9)
	mulh	a5,s10,s6
	srai	a2,s10,31
	li	a3,22
	div	a1,a1,a4
	srai	a5,a5,2
	sub	a5,a5,a2
	slli	a4,a5,3
	add	a4,s1,a4
	add	a4,a4,s5
	sw	a1,0(s8)
	lw	a0,0(s9)
	lw	a2,40(s9)
	mul	a5,a5,a3
	div	a2,a2,a0
	sub	a5,s10,a5
	slli	a5,a5,3
	add	a5,s1,a5
	add	a5,a5,s5
	sw	a2,4(s8)
	lw	a7,-312(a4)
	lw	a0,-308(a4)
	lw	t1,-664(a4)
	add	a7,a7,a1
	add	a0,a0,a2
	sw	a7,-312(a4)
	sw	a0,-308(a4)
	lw	a0,44(s9)
	lw	t3,0(s9)
	lw	a7,-660(a4)
	div	a0,a0,t3
	add	a0,a0,t1
	sw	a0,-664(a4)
	lw	a0,48(s9)
	lw	t1,0(s9)
	div	a0,a0,t1
	add	a0,a0,a7
	sw	a0,-660(a4)
	lw	a0,-136(a5)
	lw	a4,-132(a5)
	lw	a7,-488(a5)
	add	a1,a0,a1
	add	a4,a4,a2
	sw	a1,-136(a5)
	sw	a4,-132(a5)
	lw	a1,0(s9)
	lw	a4,44(s9)
	lw	a2,-484(a5)
	div	a4,a4,a1
	add	a4,a4,a7
	sw	a4,-488(a5)
	lw	a4,48(s9)
	lw	a1,0(s9)
	div	a4,a4,a1
	add	a4,a4,a2
	sw	a4,-484(a5)
.L2151:
	beq	s2,zero,.L2152
	lbu	a5,-490(s11)
	beq	a5,zero,.L2153
	lw	a5,-68(s0)
	beq	a5,zero,.L2153
	mv	a1,s10
	mv	a0,s1
	call	CommonCalcRegionLinkTextureThr
	lbu	a5,-489(s11)
	bne	a5,zero,.L2194
.L2155:
	mv	a5,zero
	sw	a5,-624(s11)
.L2156:
	lw	a5,32(s7)
	lw	a4,36(s7)
	remu	a5,a5,a4
	beq	a5,s4,.L2157
	lw	a0,-612(s11)
	call	__fixunssfsi
	lw	a5,-608(s11)
	add	a0,a0,a5
	sw	a0,-608(s11)
.L2157:
	mv	a2,s10
	mv	a1,s7
	mv	a0,s1
	call	CommonCalcRegionLinkThr
.L2152:
	lw	a2,-672(s11)
	addi	s10,s10,1
	addi	s9,s9,64
	addi	s8,s8,8
	bgtu	a2,s10,.L2158
	lw	s8,40(sp)
	lw	s10,32(sp)
.L2150:
	bne	s2,zero,.L2195
.L2146:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s9,36(sp)
	lw	s11,28(sp)
	addi	sp,sp,80
	jr	ra
.L2153:
	mv	a5,zero
	sw	a5,-620(s11)
	lbu	a5,-489(s11)
	beq	a5,zero,.L2155
.L2194:
	mv	a1,s10
	mv	a0,s1
	call	CommonCalcRegionLinkMotionThr
	j	.L2156
.L2192:
	lbu	s2,-491(a5)
	lbu	s3,-448(a5)
	j	.L2147
.L2195:
	li	a5,16384
	add	a5,s1,a5
	lw	a1,48(a5)
	lw	a0,52(a5)
	slli	a2,a2,6
	li	s5,12288
	call	memcpy
	li	a5,8192
	add	a5,s1,a5
	li	a4,256
	li	a3,1
	sw	a4,-1248(a5)
	sw	a4,-1244(a5)
	sw	a4,-1240(a5)
	sb	a3,-1236(a5)
	add	s5,s1,s5
	lw	a5,-652(s5)
	li	a0,8192
	lw	s6,-656(s5)
	addi	a0,a0,-1234
	beq	a5,zero,.L2196
	add	a0,s1,a0
	li	a2,1536
	mv	a1,s6
	beq	a5,a3,.L2197
	li	s3,8192
	addi	s3,s3,318
	call	memcpy
	add	s3,s1,s3
	li	s2,0
	li	s4,24
	j	.L2165
.L2198:
	lw	s6,-656(s5)
.L2165:
	lw	a5,-680(s5)
	li	a2,64
	mv	a0,s3
	mul	a5,s2,a5
	slli	a5,a5,1
	add	a1,s6,a5
	call	memcpy
	lw	a5,-680(s5)
	lw	a1,-656(s5)
	addi	a0,s3,1552
	mul	a5,s2,a5
	li	a2,64
	addi	s2,s2,1
	addi	s3,s3,64
	addi	a5,a5,32
	slli	a5,a5,1
	add	a1,a1,a5
	call	memcpy
	bne	s2,s4,.L2198
	lw	a5,-652(s5)
	beq	a5,zero,.L2146
.L2163:
	li	a5,8192
	add	s1,s1,a5
	li	a4,1
	li	a5,256
	sw	a5,304(s1)
	sw	a5,308(s1)
	sw	a5,312(s1)
	sw	a5,1856(s1)
	sw	a5,1860(s1)
	sw	a5,1864(s1)
	sb	a4,316(s1)
	sb	a4,1868(s1)
	j	.L2146
.L2197:
	call	memcpy
	li	a0,8192
	addi	a0,a0,318
	mv	a1,s6
	add	a0,s1,a0
	li	a2,1536
	call	memcpy
	li	a0,8192
	addi	a0,a0,1870
	addi	a1,s6,1536
	add	a0,s1,a0
	li	a2,1536
	call	memcpy
	j	.L2163
.L2196:
	mv	a1,s6
	add	a0,s1,a0
	li	a2,1536
	call	memcpy
	j	.L2146
.L2193:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,416
	lla	a3,.LANCHOR0+1464
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a2,36(s7)
	lw	a1,32(s7)
	lla	a0,.LC155
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L2148
	.size	CommonRegionLinkCal, .-CommonRegionLinkCal
	.section	.rodata.str1.4
	.align	2
.LC156:
	.string	"DataReadOffset: %d DataWriteOffset: %d InfoReadOffset: %d InfoWriteOffset: %d isPSlice:%d iAlignSliceGapData:%d iAlignSliceGapInfo:%d"
	.text
	.align	1
	.globl	CommonLbcBufOstCfg
	.type	CommonLbcBufOstCfg, @function
CommonLbcBufOstCfg:
	addi	sp,sp,-32
	li	a4,4096
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	add	a4,a0,a4
	addi	s0,sp,32
	lw	a3,1832(a4)
	lw	a2,1840(a4)
	mv	a5,a1
	sw	a3,1828(a4)
	sw	a2,1836(a4)
	lw	a1,1808(a4)
	lw	t1,1804(a4)
	lw	a6,1816(a4)
	lw	a7,1812(a4)
	beq	a5,zero,.L2200
	bltu	a2,a6,.L2201
	sub	a4,a2,a6
.L2202:
	sub	a2,a3,a7
	bgeu	a3,a7,.L2205
	li	a2,4096
	add	a2,a0,a2
	lw	t1,1844(a2)
	srli	a1,a1,3
	slli	a1,a1,2
	sub	a2,t1,a7
	bltu	a3,a1,.L2205
	sub	a2,t1,a1
	j	.L2205
.L2200:
	sw	zero,1836(a4)
	sw	zero,1828(a4)
	li	a2,0
	li	a4,0
.L2205:
	li	a1,4096
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	add	s1,a0,a1
	sw	a4,1840(s1)
	sw	a2,1832(s1)
	li	a4,2
	bleu	a3,a4,.L2209
.L2199:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L2201:
	lw	t3,1848(a4)
	srli	t1,t1,3
	slli	t1,t1,2
	sub	a4,t3,a6
	bltu	a2,t1,.L2202
	sub	a4,t3,t1
	j	.L2202
.L2209:
	sw	a5,-28(s0)
	sw	a7,-24(s0)
	sw	a6,-20(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	li	a4,4096
	addi	a4,a4,532
	lla	a3,.LANCHOR0+1484
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a7,-24(s0)
	lw	a6,-20(s0)
	lw	a5,-28(s0)
	lw	a4,1832(s1)
	lw	a3,1828(s1)
	lw	a2,1840(s1)
	lw	a1,1836(s1)
	lla	a0,.LC156
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L2199
	.size	CommonLbcBufOstCfg, .-CommonLbcBufOstCfg
	.section	.rodata.str1.4
	.align	2
.LC159:
	.string	"%s: %s <%s:%u>: update_interval should be [1, inf), now force be 1.\n"
	.align	2
.LC160:
	.string	"%s: %s <%s:%u>: hor_region_num should be [2, PicWidth16Align/32), now force be %d\n"
	.align	2
.LC161:
	.string	"%s: %s <%s:%u>: ver_region_num should be [2, PicHeight16Align/32), now force be %d\n"
	.align	2
.LC162:
	.string	"%s: %s <%s:%u>: large_mv_th should be [0, 511], now force be %d\n"
	.align	2
.LC163:
	.string	"%s: %s <%s:%u>: large_mad_th should be [0, 511], now force be %d\n"
	.align	2
.LC165:
	.string	"%s: %s <%s:%u>: large_mv_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC167:
	.string	"%s: %s <%s:%u>: non_zero_mv_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC169:
	.string	"%s: %s <%s:%u>: large_mad_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC170:
	.string	"%s: %s <%s:%u>: background_weight should be [0, 15], now force be %d\n"
	.align	2
.LC171:
	.string	"%s: %s <%s:%u>: WbYuv is be used, now en_check_mad force be 0\n"
	.align	2
.LC172:
	.string	"%s: %s <%s:%u>: en_check_mv and en_check_mad can not all be 0, now en_check_mv force be 1\n"
	.align	2
.LC173:
	.string	"%s: %s <%s:%u>: en_check_mv and en_check_mad can not all be 0, now en_check_mad force be 1\n"
	.align	2
.LC175:
	.string	"MsThumbYBuf[%d]"
	.align	2
.LC176:
	.string	"MsThumbCBuf[%d]"
	.text
	.align	1
	.globl	CommonInitMotionSearch
	.type	CommonInitMotionSearch, @function
CommonInitMotionSearch:
	addi	sp,sp,-112
	sw	ra,108(sp)
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	s3,92(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	sw	s2,96(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	addi	s0,sp,112
	mv	s7,a0
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	mv	a0,a4
	li	s10,16384
	mv	s11,a2
	add	s10,s7,s10
	mv	s1,a3
	srai	s8,a2,4
	mv	s9,a1
	srai	s6,a1,4
	call	__floatsidf
	lw	s4,540(s10)
	lw	s5,544(s10)
	call	log2
	sw	a0,-100(s0)
	mv	s3,a1
	beq	s1,zero,.L2211
	lw	a5,0(s1)
	lw	a4,8(s1)
	sw	a5,528(s10)
	lw	a5,4(s1)
	sw	a5,532(s10)
	beq	a4,zero,.L2212
	ble	a5,zero,.L2336
.L2214:
	lw	a5,12(s1)
	li	a4,1
	srli	s9,s9,5
	ble	a5,a4,.L2216
	bgtu	a5,s9,.L2216
.L2217:
	lw	a5,16(s1)
	li	a4,1
	srli	s11,s11,5
	ble	a5,a4,.L2221
	bleu	a5,s11,.L2222
.L2221:
	li	a4,2
	blt	a5,a4,.L2337
	bgeu	a5,s11,.L2338
.L2224:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sw	a5,16(s1)
	li	a4,5
	bleu	a3,a4,.L2339
.L2222:
	lw	a4,32(s1)
	li	a5,511
	bleu	a4,a5,.L2227
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,20
	sw	a5,32(s1)
	li	a4,5
	bleu	a3,a4,.L2340
.L2227:
	lw	a4,36(s1)
	li	a5,255
	bgtu	a4,a5,.L2341
.L2230:
	lw	s9,44(s1)
	mv	a1,zero
	mv	a0,s9
	call	__ltsf2
	blt	a0,zero,.L2232
	lw	a1,.LC99
	mv	a0,s9
	call	__gtsf2
	bgt	a0,zero,.L2232
.L2233:
	lw	s9,48(s1)
	mv	a1,zero
	mv	a0,s9
	call	__ltsf2
	blt	a0,zero,.L2235
	lw	a1,.LC99
	mv	a0,s9
	call	__gtsf2
	bgt	a0,zero,.L2235
.L2236:
	lw	s9,52(s1)
	mv	a1,zero
	mv	a0,s9
	call	__ltsf2
	blt	a0,zero,.L2238
	lw	a1,.LC99
	mv	a0,s9
	call	__gtsf2
	ble	a0,zero,.L2239
.L2238:
	lw	a3,.LC126
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	sw	a3,52(s1)
	bleu	a4,a5,.L2342
.L2239:
	lw	a4,40(s1)
	li	a5,15
	bleu	a4,a5,.L2242
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	zero,40(s1)
	li	a5,5
	bleu	a4,a5,.L2343
.L2242:
	lw	a5,24(s1)
	beq	a5,zero,.L2244
	li	a5,4096
	add	a5,s7,a5
	lbu	a5,1798(a5)
	beq	a5,zero,.L2245
	lla	s9,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s9)
	sw	zero,24(s1)
	li	a5,5
	bleu	a4,a5,.L2344
.L2244:
	lw	a5,20(s1)
	lla	s9,CDC_GLOBAL_LOG_LEVEL
	beq	a5,zero,.L2294
.L2245:
	li	a0,16384
	addi	a0,a0,528
	mv	a1,s1
	add	a0,s7,a0
	li	a2,56
	call	memcpy
	j	.L2249
.L2211:
	lw	a5,532(s10)
.L2212:
	li	a3,16384
	mv	a4,a5
	add	a3,s7,a3
	ble	a5,zero,.L2345
.L2250:
	lw	a2,.LC126
	li	a5,16384
	sw	a4,532(a3)
	add	a5,s7,a5
	li	a4,20
	sw	zero,536(a5)
	sw	zero,556(a5)
	sw	zero,568(a5)
	sw	a2,580(a5)
	sw	a4,564(a5)
	bne	s9,zero,.L2346
.L2251:
	li	a5,16384
	add	a5,s7,a5
	li	a3,30
	li	a4,17
	sw	a3,540(a5)
	sw	a4,544(a5)
.L2253:
	lw	a1,.LC157
	li	a4,22
.L2255:
	lw	a2,.LC174
	li	a5,16384
	add	a5,s7,a5
	li	a3,4096
	sw	a4,560(a5)
	sw	a1,576(a5)
	sw	a2,572(a5)
	add	a4,s7,a3
	lbu	a4,1798(a4)
	beq	a4,zero,.L2256
	li	a4,1
	sw	zero,552(a5)
	sw	a4,548(a5)
.L2249:
	li	a5,16384
	add	a5,s7,a5
	lw	a2,540(a5)
	lw	a3,544(a5)
	lw	s10,528(a5)
	rem	s2,s6,a2
	li	s9,16384
	addi	s9,s9,584
	add	s9,s7,s9
	rem	s1,s8,a3
	srli	a4,s2,31
	add	a4,a4,s2
	srai	a4,a4,1
	sw	a4,484(a5)
	div	a2,s6,a2
	srli	a4,s1,31
	add	a4,a4,s1
	srai	a4,a4,1
	sw	a4,476(a5)
	div	a3,s8,a3
	sw	a2,480(a5)
	sw	a3,472(a5)
	beq	s10,zero,.L2261
	li	s10,0
.L2257:
	lw	a0,8(s9)
	li	a5,16384
	add	a5,s7,a5
	lw	a3,540(a5)
	lw	a4,544(a5)
	beq	a0,zero,.L2259
	beq	s4,a3,.L2347
	mul	a4,a3,a4
.L2262:
	sw	a4,0(s9)
	sw	zero,4(s9)
	call	kfree
	li	a5,16384
	sw	zero,8(s9)
	add	a5,s7,a5
	lw	a5,688(a5)
	mul	a4,s4,s5
	slli	a4,a4,6
	sub	a5,a5,a4
.L2263:
	lw	s11,0(s9)
	li	s6,16384
	add	s6,s7,s6
	slli	s11,s11,6
	add	a5,s11,a5
	li	a1,4096
	sw	a5,688(s6)
	addi	a1,a1,-576
	mv	a0,s11
	call	__kmalloc
	sw	a0,8(s9)
	mv	a2,s11
	li	a1,0
	mv	s8,a0
	call	memset
	li	a5,1
	beq	s10,a5,.L2264
	lw	s11,544(s6)
	ble	s11,zero,.L2335
	lw	a0,-100(s0)
	mv	a1,s3
	call	__fixdfsi
	mv	a1,s10
.L2270:
	bne	a1,zero,.L2267
	lw	a7,472(s6)
	lw	a5,476(s6)
	add	a7,a7,a5
.L2268:
	lw	a4,540(s6)
	slli	t1,a7,4
	addi	t1,t1,-1
	mv	a2,s10
	bgt	a4,zero,.L2277
	j	.L2278
.L2348:
	lw	a3,484(s6)
	lw	a4,480(s6)
	li	t4,0
	add	a4,a4,a3
	mul	a3,a7,a4
	sw	a3,36(a5)
.L2273:
	lw	a3,480(s6)
	slli	a4,a4,4
	addi	a4,a4,-1
	mul	a3,a2,a3
	li	t3,0
	add	a3,a3,t4
	slli	a3,a3,4
	add	a4,a4,a3
	sw	a4,4(a5)
	sw	a3,0(a5)
	beq	a1,zero,.L2276
	lw	t3,476(s6)
.L2276:
	lw	t4,472(s6)
	sra	a3,a3,a0
	sra	a4,a4,a0
	mul	t4,a1,t4
	sub	t5,a4,a3
	sw	a4,20(a5)
	sw	a3,16(a5)
	addi	t5,t5,1
	addi	a2,a2,1
	add	a4,t4,t3
	slli	a4,a4,4
	add	t6,a4,t1
	sra	t3,a4,a0
	sra	t4,t6,a0
	sub	a3,t4,t3
	addi	a3,a3,1
	mul	a3,t5,a3
	sw	a4,8(a5)
	sw	t6,12(a5)
	sw	t4,28(a5)
	sw	t3,24(a5)
	sw	a3,32(a5)
	lw	a4,540(s6)
	ble	a4,a2,.L2278
.L2277:
	mul	a5,a4,a1
	add	a5,a5,a2
	slli	a5,a5,6
	add	a5,s8,a5
	beq	a2,zero,.L2348
	addi	a3,a4,-1
	lw	a4,480(s6)
	beq	a3,a2,.L2349
	mul	a3,a7,a4
.L2275:
	sw	a3,36(a5)
	lw	t4,484(s6)
	j	.L2273
.L2346:
	beq	s11,zero,.L2251
	srli	a3,s9,6
	srli	a0,s11,6
	sw	a3,540(a5)
	mul	a2,s9,s11
	sw	a0,544(a5)
	li	a1,8192
	addi	a1,a1,1807
	mul	a3,a3,a0
	divu	a5,a2,a3
	ble	a5,a1,.L2253
	li	a3,20480
	addi	a3,a3,2019
	ble	a5,a3,.L2296
	lw	a1,.LC158
	li	a4,18
	j	.L2255
.L2345:
	li	a4,1
	j	.L2250
.L2235:
	lw	a3,.LC128
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	sw	a3,48(s1)
	bgtu	a4,a5,.L2236
	lla	a4,.LC166
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a6,0(a4)
	lw	a7,4(a4)
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,578
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC167
	call	_printk
	j	.L2236
.L2232:
	lw	a3,.LC106
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	sw	a3,44(s1)
	bgtu	a4,a5,.L2233
	lla	a4,.LC164
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a6,0(a4)
	lw	a7,4(a4)
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,574
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC165
	call	_printk
	j	.L2233
.L2216:
	li	a4,2
	blt	a5,a4,.L2350
	bgeu	a5,s9,.L2351
.L2219:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sw	a5,12(s1)
	li	a4,5
	bgtu	a3,a4,.L2217
.L2359:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,558
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC160
	call	_printk
	j	.L2217
.L2349:
	lw	a3,484(s6)
	sub	a4,a4,a3
	add	a4,a4,s2
	mul	a3,a7,a4
	j	.L2275
.L2278:
	lw	s11,544(s6)
	addi	a1,a1,1
	bgt	s11,a1,.L2270
.L2335:
	li	a5,16384
	add	a5,s7,a5
	lw	a5,528(a5)
	addi	s9,s9,12
	li	s10,1
	bne	a5,zero,.L2257
.L2258:
	li	s1,16384
	add	s1,s7,s1
	lw	a5,528(s1)
	beq	a5,zero,.L2210
	lw	a5,552(s1)
	beq	a5,zero,.L2210
	lw	a5,512(s1)
	beq	a5,zero,.L2352
.L2282:
	li	s1,16384
	add	s1,s7,s1
	lw	a5,516(s1)
	beq	a5,zero,.L2353
.L2283:
	li	s1,16384
	add	s1,s7,s1
	lw	a5,520(s1)
	beq	a5,zero,.L2354
.L2284:
	li	a5,4096
	add	a5,s7,a5
	lbu	a5,558(a5)
	beq	a5,zero,.L2210
	li	s1,4096
	addi	s1,s1,-1256
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	add	s1,s7,s1
	li	s2,0
	li	s3,2
.L2293:
	lw	a5,-32(s1)
	beq	a5,zero,.L2355
.L2286:
	lw	a5,20(s1)
	beq	a5,zero,.L2356
.L2290:
	addi	a5,s2,1
	addi	s1,s1,412
	li	s2,1
	bne	a5,s3,.L2293
.L2210:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2357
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
.L2267:
	addi	s11,s11,-1
	lw	a7,472(s6)
	bne	s11,a1,.L2268
	lw	a5,476(s6)
	sub	a5,a7,a5
	add	a7,a5,s1
	j	.L2268
.L2347:
	bne	s5,a4,.L2358
.L2261:
	li	a5,1
	bne	s10,a5,.L2335
	j	.L2258
.L2256:
	li	a4,1
	sw	zero,548(a5)
	sw	a4,552(a5)
	j	.L2249
.L2259:
	mul	a3,a3,a4
	sw	zero,4(s9)
	sw	a3,0(s9)
	lw	a5,688(a5)
	j	.L2263
.L2264:
	lw	a1,592(s6)
	mv	a2,s11
	mv	a0,s8
	call	memcpy
	j	.L2258
.L2341:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,10
	sw	a5,36(s1)
	li	a4,5
	bgtu	a3,a4,.L2230
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,570
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC163
	call	_printk
	j	.L2230
.L2358:
	mul	a4,s4,a4
	j	.L2262
.L2351:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	mv	a5,s9
	sw	a5,12(s1)
	li	a4,5
	bgtu	a3,a4,.L2217
	j	.L2359
.L2350:
	mv	a5,a4
	bltu	a5,s9,.L2219
	j	.L2351
.L2338:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	mv	a5,s11
	sw	a5,16(s1)
	li	a4,5
	bgtu	a3,a4,.L2222
	j	.L2339
.L2337:
	mv	a5,a4
	bltu	a5,s11,.L2224
	j	.L2338
.L2344:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,590
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC171
	call	_printk
	lw	a5,20(s1)
	bne	a5,zero,.L2245
	lw	a5,24(s1)
	bne	a5,zero,.L2245
.L2294:
	li	a5,4096
	add	a5,s7,a5
	lbu	a4,1798(a5)
	lw	a5,0(s9)
	beq	a4,zero,.L2248
	li	a4,1
	sw	a4,20(s1)
	li	a4,5
	bgtu	a5,a4,.L2245
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,595
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC172
	call	_printk
	j	.L2245
.L2353:
	lw	a5,556(s1)
	beq	a5,zero,.L2284
	lw	a0,492(s1)
	li	a1,4096
	addi	a1,a1,-576
	call	__kmalloc
	lw	a2,492(s1)
	sw	a0,516(s1)
	li	a1,0
	call	memset
	j	.L2283
.L2352:
	lw	a0,492(s1)
	li	a1,4096
	addi	a1,a1,-576
	call	__kmalloc
	lw	a2,492(s1)
	sw	a0,512(s1)
	li	a1,0
	call	memset
	j	.L2282
.L2354:
	lw	a5,556(s1)
	beq	a5,zero,.L2284
	lw	a0,492(s1)
	li	a1,4096
	addi	a1,a1,-576
	call	__kmalloc
	lw	a2,492(s1)
	sw	a0,520(s1)
	li	a1,0
	call	memset
	j	.L2284
.L2296:
	lw	a1,.LC128
	j	.L2255
.L2336:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,1
	sw	a5,4(s1)
	li	a5,3
	bgtu	a4,a5,.L2214
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,554
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC159
	call	_printk
	j	.L2214
.L2248:
	li	a4,1
	sw	a4,24(s1)
	li	a4,5
	bgtu	a5,a4,.L2245
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,598
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC173
	call	_printk
	j	.L2245
.L2355:
	mv	a2,s2
	lla	a1,.LC175
	addi	a0,s0,-84
	call	sprintf
	li	a1,4096
	lw	a2,-48(s1)
	addi	a1,a1,-464
	addi	a7,s0,-84
	add	a1,s7,a1
	addi	a0,s1,-52
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	beq	a0,zero,.L2287
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L2286
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a5,s0,-84
	addi	a4,a4,742
	lla	a3,.LANCHOR0+1532
	lla	a2,.LC5
	lla	a0,.LC57
	call	_printk
	j	.L2286
.L2356:
	mv	a2,s2
	lla	a1,.LC176
	addi	a0,s0,-84
	call	sprintf
	li	a1,4096
	lw	a2,4(s1)
	addi	a1,a1,-464
	addi	a7,s0,-84
	add	a1,s7,a1
	mv	a0,s1
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	beq	a0,zero,.L2291
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L2290
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a5,s0,-84
	addi	a4,a4,752
	lla	a3,.LANCHOR0+1532
	lla	a2,.LC5
	lla	a0,.LC57
	call	_printk
	j	.L2290
.L2287:
	li	a5,16384
	add	a5,s7,a5
	lw	a4,716(a5)
	lw	a3,-44(s1)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L2286
.L2291:
	li	a5,16384
	add	a5,s7,a5
	lw	a4,716(a5)
	lw	a3,8(s1)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L2290
.L2357:
	call	__stack_chk_fail
.L2340:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,566
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC162
	call	_printk
	j	.L2227
.L2343:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,586
	li	a5,0
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC170
	call	_printk
	j	.L2242
.L2339:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,562
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC161
	call	_printk
	j	.L2222
.L2342:
	lla	a4,.LC168
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a6,0(a4)
	lw	a7,4(a4)
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,582
	lla	a3,.LANCHOR0+1504
	lla	a2,.LC5
	lla	a0,.LC169
	call	_printk
	j	.L2239
	.size	CommonInitMotionSearch, .-CommonInitMotionSearch
	.section	.rodata.str1.4
	.align	2
.LC177:
	.string	"F%d,%d write_thumb_num:%d, pAddrVir:%p, nSize:%d"
	.text
	.align	1
	.globl	CommonProcessMotionSearchMad
	.type	CommonProcessMotionSearchMad, @function
CommonProcessMotionSearchMad:
	addi	sp,sp,-48
	li	a5,4096
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s4,24(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	add	a5,a0,a5
	addi	s0,sp,48
	lbu	a3,558(a5)
	li	a4,16384
	add	a4,a0,a4
	lw	s6,-464(a5)
	lw	s1,592(a4)
	lw	s4,504(a4)
	lw	s7,496(a4)
	mv	s3,a0
	addi	s2,a0,1932
	beq	a3,zero,.L2362
	lw	s2,-468(a5)
.L2362:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L2436
.L2363:
	lw	a1,20(s2)
	beq	a1,zero,.L2360
	sw	s5,20(sp)
	li	s5,16384
	add	s5,s3,s5
	lw	a5,512(s5)
	beq	a5,zero,.L2434
	lw	a5,488(s5)
	ble	a5,zero,.L2434
	li	a4,2
	ble	a5,a4,.L2437
	lw	a4,532(s5)
	li	a5,1
	ble	a4,a5,.L2367
	li	a5,4096
	add	a5,s3,a5
	lw	a5,568(a5)
	addi	a3,a5,1
	rem	a3,a3,a4
	beq	a3,zero,.L2438
	rem	a5,a5,a4
	beq	a5,zero,.L2439
.L2434:
	lw	s5,20(sp)
.L2360:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	addi	sp,sp,48
	jr	ra
.L2439:
	lw	a2,8(s2)
	mv	a0,s6
	li	a3,0
	call	__EncAdapterMemFlushCache
.L2369:
	li	t1,16384
	add	t1,s3,t1
	lw	a5,556(t1)
	sub	s4,s4,s7
	beq	a5,zero,.L2370
	lw	a4,500(t1)
	li	a3,0
	li	a0,0
	ble	a4,zero,.L2372
.L2371:
	lw	a5,496(t1)
	li	a1,0
	ble	a5,zero,.L2376
.L2375:
	lw	a4,20(s2)
	lw	a5,512(t1)
	addi	a1,a1,1
	add	a4,a4,a3
	add	a5,a5,a3
	lbu	a2,0(a4)
	lbu	a4,0(a5)
	sub	a5,a4,a2
	bleu	a2,a4,.L2374
	sub	a5,a2,a4
.L2374:
	lbu	a2,564(t1)
	lw	a4,516(t1)
	slt	a5,a5,a2
	seqz	a5,a5
	add	a4,a4,a3
	sb	a5,0(a4)
	lw	a5,496(t1)
	addi	a3,a3,1
	bgt	a5,a1,.L2375
.L2376:
	lw	a4,500(t1)
	addi	a0,a0,1
	add	a3,a3,s4
	bgt	a4,a0,.L2371
.L2372:
	li	s5,16384
	add	s5,s3,s5
	lw	a3,504(s5)
	lw	a2,496(s5)
	lw	a1,520(s5)
	lw	a0,516(s5)
	li	a5,3
	li	a6,5
	call	MorphologOpen3x3
	lw	a5,544(s5)
	sw	zero,588(s5)
	li	t5,0
	li	t6,0
	ble	a5,zero,.L2389
.L2377:
	slli	a1,t5,6
	add	a1,s1,a1
	lw	a6,24(a1)
	lw	a5,504(s5)
	lw	t4,516(s5)
	lw	a4,540(s5)
	mul	a5,a6,a5
	add	t4,t4,a5
	ble	a4,zero,.L2380
	li	t3,0
.L2388:
	lw	t1,28(a1)
	sw	zero,56(a1)
	sw	zero,60(a1)
	blt	t1,a6,.L2385
	lw	a7,16(a1)
	lw	a0,20(a1)
	mv	a2,t4
.L2384:
	bgt	a7,a0,.L2387
	lw	a4,56(a1)
	mv	a5,a7
.L2386:
	add	a3,a2,a5
	lbu	a3,0(a3)
	addi	a5,a5,1
	add	a4,a4,a3
	sw	a4,56(a1)
	ble	a5,a0,.L2386
.L2387:
	lw	a5,504(s5)
	addi	a6,a6,1
	add	a2,a2,a5
	ble	a6,t1,.L2384
.L2385:
	lw	a4,540(s5)
	addi	a5,t3,1
	addi	a1,a1,64
	ble	a4,a5,.L2440
	lw	a6,24(a1)
	mv	t3,a5
	j	.L2388
.L2440:
	addi	t5,t5,1
	add	t5,t5,t3
.L2380:
	lw	a5,544(s5)
	addi	t6,t6,1
	bgt	a5,t6,.L2377
.L2389:
	li	a0,16384
	add	a0,s3,a0
	lw	a5,568(a0)
	beq	a5,zero,.L2441
	lw	a5,500(a0)
	li	a2,0
	li	t3,0
	li	t1,16
	ble	a5,zero,.L2434
.L2402:
	lw	a5,496(a0)
	li	a1,0
	ble	a5,zero,.L2404
.L2403:
	lw	a3,512(a0)
	lw	a5,20(s2)
	lw	a4,568(a0)
	add	a3,a3,a2
	add	a5,a5,a2
	lbu	a6,0(a5)
	lbu	a7,0(a3)
	sub	a5,t1,a4
	mul	a5,a5,a6
	addi	a1,a1,1
	addi	a2,a2,1
	mul	a4,a4,a7
	slli	a5,a5,16
	srli	a5,a5,16
	slli	a4,a4,16
	srli	a4,a4,16
	add	a5,a5,a4
	addi	a5,a5,8
	srai	a5,a5,4
	sb	a5,0(a3)
	lw	a5,496(a0)
	bgt	a5,a1,.L2403
.L2404:
	lw	a5,500(a0)
	addi	t3,t3,1
	add	a2,a2,s4
	bgt	a5,t3,.L2402
	j	.L2434
.L2370:
	lw	a5,544(t1)
	sw	zero,588(t1)
	ble	a5,zero,.L2389
	li	s6,0
	li	s7,0
.L2401:
	slli	a7,s6,6
	add	a7,s1,a7
	lw	t4,24(a7)
	lw	a5,504(t1)
	lw	t2,20(s2)
	lw	s5,512(t1)
	mul	a5,t4,a5
	lw	a4,540(t1)
	add	t2,t2,a5
	add	s5,s5,a5
	ble	a4,zero,.L2390
	li	t0,0
.L2400:
	lw	t6,28(a7)
	sw	zero,56(a7)
	sw	zero,60(a7)
	blt	t6,t4,.L2395
	lw	t5,16(a7)
	lw	t3,20(a7)
	mv	a6,s5
	mv	a0,t2
.L2394:
	bgt	t5,t3,.L2399
	lw	a1,56(a7)
	mv	a4,t5
.L2398:
	add	a3,a0,a4
	add	a5,a6,a4
	lbu	a2,0(a3)
	lbu	a3,0(a5)
	addi	a4,a4,1
	sub	a5,a3,a2
	bleu	a2,a3,.L2397
	sub	a5,a2,a3
.L2397:
	lbu	a3,564(t1)
	slt	a5,a5,a3
	seqz	a5,a5
	add	a1,a1,a5
	sw	a1,56(a7)
	ble	a4,t3,.L2398
.L2399:
	lw	a5,504(t1)
	addi	t4,t4,1
	add	a0,a0,a5
	add	a6,a6,a5
	ble	t4,t6,.L2394
.L2395:
	lw	a4,540(t1)
	addi	a5,t0,1
	addi	a7,a7,64
	ble	a4,a5,.L2442
	lw	t4,24(a7)
	mv	t0,a5
	j	.L2400
.L2442:
	addi	s6,s6,1
	add	s6,s6,t0
.L2390:
	lw	a5,544(t1)
	addi	s7,s7,1
	bgt	a5,s7,.L2401
	j	.L2389
.L2367:
	lw	a2,492(s5)
	mv	a0,s6
	li	a3,0
	call	__EncAdapterMemFlushCache
	j	.L2369
.L2437:
	lw	a2,8(s2)
	mv	a0,s6
	li	a3,0
.L2435:
	call	__EncAdapterMemFlushCache
	lw	a2,492(s5)
	lw	a0,512(s5)
	lw	a1,20(s2)
	call	memcpy
	lw	s5,20(sp)
	j	.L2360
.L2441:
	lw	a2,492(a0)
	lw	a1,20(s2)
	lw	a0,512(a0)
	call	memcpy
	lw	s5,20(sp)
	j	.L2360
.L2438:
	lw	a2,8(s2)
	mv	a0,s6
	j	.L2435
.L2436:
	sw	s5,20(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,780
	lla	a3,.LANCHOR0+1556
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	li	s5,4096
	li	a4,16384
	add	a5,s3,s5
	add	a4,s3,a4
	lw	a2,564(a5)
	lw	a1,568(a5)
	lw	a3,488(a4)
	lw	a5,4(s2)
	lw	a4,20(s2)
	lla	a0,.LC177
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	s5,20(sp)
	j	.L2363
	.size	CommonProcessMotionSearchMad, .-CommonProcessMotionSearchMad
	.section	.rodata.str1.4
	.align	2
.LC178:
	.string	"intra_num = %d, large_mv_num = %d, small_mv_num = %d, zero_mv_num = %d, [%d, %d, %d, %d]"
	.text
	.align	1
	.globl	CommonUpdateMotionSearchReuslt
	.type	CommonUpdateMotionSearchReuslt, @function
CommonUpdateMotionSearchReuslt:
	addi	sp,sp,-112
	sw	s2,96(sp)
	li	a5,4096
	li	s2,16384
	sw	s0,104(sp)
	sw	ra,108(sp)
	addi	s0,sp,112
	add	a5,a0,a5
	add	s2,a0,s2
	lw	a5,568(a5)
	lw	a4,532(s2)
	rem	a5,a5,a4
	bne	a5,zero,.L2443
	sw	s1,100(sp)
	sw	s4,88(sp)
	sw	s8,72(sp)
	sw	s7,76(sp)
	lw	s7,592(s2)
	lw	a5,584(s2)
	mv	s4,a0
	li	s8,0
	addi	s1,s7,32
	ble	a5,zero,.L2463
	sw	s3,92(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	lw	s3,.LC99
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	li	s6,2
	j	.L2462
.L2447:
	lw	a0,24(s1)
	call	__floatsisf
	mv	a1,s3
.L2471:
	call	__mulsf3
	mv	s9,a0
	lw	a0,0(s1)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s9
	call	__divsf3
	lw	a1,580(s2)
	call	__gesf2
	bge	a0,zero,.L2460
.L2448:
	lw	a5,584(s2)
	addi	s8,s8,1
	addi	s1,s1,64
	ble	a5,s8,.L2472
.L2462:
	lw	a5,548(s2)
	bne	a5,zero,.L2446
	lw	a5,552(s2)
	bne	a5,zero,.L2447
.L2460:
	li	a5,1
	sw	a5,28(s1)
	lw	a5,588(s2)
	addi	a5,a5,1
	sw	a5,588(s2)
.L2474:
	lw	a5,584(s2)
	addi	s8,s8,1
	addi	s1,s1,64
	bgt	a5,s8,.L2462
.L2472:
	lw	s3,92(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s9,68(sp)
	lw	s10,64(sp)
	lw	s11,60(sp)
.L2463:
	li	s2,16384
	addi	s2,s2,608
	add	s2,s4,s2
	mv	a0,s2
	call	mutex_lock
	li	s1,16384
	add	a5,s4,s1
	lw	a2,584(a5)
	lw	a4,588(a5)
	lw	a0,604(a5)
	mv	a1,s7
	sw	a2,596(a5)
	sw	a4,600(a5)
	slli	a2,a2,6
	call	memcpy
	mv	a0,s2
	call	mutex_unlock
	lw	s1,100(sp)
	lw	s4,88(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
.L2443:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s2,96(sp)
	addi	sp,sp,112
	jr	ra
.L2446:
	lw	s10,8(s1)
	lw	a0,4(s1)
	not	a5,s10
	srai	a5,a5,31
	and	s10,s10,a5
	ble	s10,a0,.L2450
	mv	s10,a0
.L2450:
	lw	s9,12(s1)
	sw	s10,8(s1)
	not	a5,s9
	srai	a5,a5,31
	and	s9,s9,a5
	ble	s9,a0,.L2452
	mv	s9,a0
.L2452:
	lw	a5,16(s1)
	sw	s9,12(s1)
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a0,.L2454
	mv	a5,a0
.L2454:
	sw	a5,16(s1)
	call	__floatsisf
	mv	a5,a0
	add	a0,s10,s9
	mv	s9,a5
	call	__floatsisf
	mv	a1,s3
	call	__mulsf3
	mv	a1,s9
	call	__divsf3
	mv	s10,a0
	lw	a0,20(s1)
	call	__floatsisf
	mv	a1,s3
	call	__mulsf3
	mv	a1,s9
	call	__divsf3
	mv	a1,a0
	mv	a0,s3
	call	__subsf3
	lw	a1,572(s2)
	mv	s9,a0
	mv	a0,s10
	lw	s11,0(s5)
	call	__gesf2
	bge	a0,zero,.L2455
	bgtu	s11,s6,.L2448
	li	t1,0
.L2456:
	sw	t1,-84(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	lla	a3,.LANCHOR0+1588
	lla	a2,.LC5
	addi	a4,a4,-1524
	lla	a0,.LC9
	li	s11,16384
	call	_printk
	add	s11,s4,s11
	lw	a0,572(s11)
	call	__fixsfsi
	mv	a7,a0
	mv	a0,s9
	sw	a7,-80(s0)
	call	__fixsfsi
	mv	a6,a0
	mv	a0,s10
	sw	a6,-76(s0)
	call	__fixsfsi
	lw	a4,20(s1)
	mv	a5,a0
	lw	a0,576(s11)
	lw	s9,12(s1)
	lw	s11,16(s1)
	lw	s10,8(s1)
	sw	a5,-72(s0)
	sw	a4,-68(s0)
	call	__fixsfsi
	lw	a7,-80(s0)
	lw	a6,-76(s0)
	lw	a5,-72(s0)
	lw	a4,-68(s0)
	mv	a3,s11
	mv	a2,s9
	mv	a1,s10
	sw	a0,0(sp)
	lla	a0,.LC178
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	t1,-84(s0)
	j	.L2458
.L2455:
	lw	a1,576(s2)
	mv	a0,s9
	call	__gesf2
	not	t1,a0
	srli	t1,t1,31
	bleu	s11,s6,.L2456
.L2458:
	lw	a5,552(s2)
	beq	a5,zero,.L2473
	beq	t1,zero,.L2448
	lw	a0,24(s1)
	call	__floatsisf
	lw	a1,.LC99
	j	.L2471
.L2473:
	beq	t1,zero,.L2448
	li	a5,1
	sw	a5,28(s1)
	lw	a5,588(s2)
	addi	a5,a5,1
	sw	a5,588(s2)
	j	.L2474
	.size	CommonUpdateMotionSearchReuslt, .-CommonUpdateMotionSearchReuslt
	.align	1
	.globl	CommonReleaseMotionSearch
	.type	CommonReleaseMotionSearch, @function
CommonReleaseMotionSearch:
	addi	sp,sp,-16
	sw	s2,0(sp)
	li	s2,16384
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	s2,a0,s2
	mv	s1,a0
	lw	a0,592(s2)
	beq	a0,zero,.L2476
	call	kfree
	sw	zero,592(s2)
.L2476:
	li	s2,16384
	add	s2,s1,s2
	lw	a0,604(s2)
	beq	a0,zero,.L2477
	call	kfree
	sw	zero,604(s2)
.L2477:
	li	s2,16384
	add	s2,s1,s2
	lw	a0,512(s2)
	beq	a0,zero,.L2478
	call	kfree
	sw	zero,512(s2)
.L2478:
	li	s2,16384
	add	s2,s1,s2
	lw	a0,516(s2)
	beq	a0,zero,.L2479
	call	kfree
	sw	zero,516(s2)
.L2479:
	li	a5,16384
	add	s1,s1,a5
	lw	a0,520(s1)
	beq	a0,zero,.L2475
	call	kfree
	sw	zero,520(s1)
.L2475:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	CommonReleaseMotionSearch, .-CommonReleaseMotionSearch
	.section	.rodata.str1.4
	.align	2
.LC179:
	.string	"can not choose wb yuv buf, list: %p, %p, %p"
	.align	2
.LC180:
	.string	"pCurBufferInfo = %p, encode_list = %p, empty_list = %p, valid_list = %p"
	.text
	.align	1
	.globl	wbYuv_RequestEmptyBuf
	.type	wbYuv_RequestEmptyBuf, @function
wbYuv_RequestEmptyBuf:
	addi	sp,sp,-32
	sw	s3,12(sp)
	addi	s3,a0,80
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	mv	s1,a0
	mv	a0,s3
	call	mutex_lock
	lw	s2,68(s1)
	beq	s2,zero,.L2498
	lw	a5,72(s2)
	sw	a5,68(s1)
	sw	zero,72(s2)
	lw	a5,72(s1)
	beq	a5,zero,.L2505
.L2499:
	mv	a4,a5
	lw	a5,72(a5)
	bne	a5,zero,.L2499
	sw	s2,72(a4)
	sw	zero,72(s2)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
.L2500:
	mv	a0,s3
	call	mutex_unlock
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L2506
.L2497:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L2505:
	sw	s2,72(s1)
	sw	zero,72(s2)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	j	.L2500
.L2498:
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,2
	bgtu	a4,a5,.L2500
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,973
	lla	a3,.LANCHOR0+1604
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a3,76(s1)
	lw	a2,68(s1)
	lw	a1,72(s1)
	lla	a0,.LC179
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L2500
.L2506:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,980
	lla	a3,.LANCHOR0+1604
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a4,76(s1)
	lw	a3,68(s1)
	lw	a2,72(s1)
	mv	a1,s2
	lla	a0,.LC180
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L2497
	.size	wbYuv_RequestEmptyBuf, .-wbYuv_RequestEmptyBuf
	.align	1
	.globl	wbYuv_UpdateList
	.type	wbYuv_UpdateList, @function
wbYuv_UpdateList:
	addi	sp,sp,-16
	sw	s2,0(sp)
	addi	s2,a0,80
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	mv	a0,s2
	call	mutex_lock
	lw	a3,72(s1)
	beq	a3,zero,.L2508
	lw	a5,72(a3)
	sw	a5,72(s1)
	sw	zero,72(a3)
	lw	a5,76(s1)
	beq	a5,zero,.L2516
.L2509:
	mv	a4,a5
	lw	a5,72(a5)
	bne	a5,zero,.L2509
	sw	a3,72(a4)
	sw	zero,72(a3)
.L2508:
	mv	a0,s2
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L2516:
	sw	a3,76(s1)
	sw	zero,72(a3)
	j	.L2508
	.size	wbYuv_UpdateList, .-wbYuv_UpdateList
	.align	1
	.globl	wbYuv_GetValidBuf
	.type	wbYuv_GetValidBuf, @function
wbYuv_GetValidBuf:
	lw	a5,76(a0)
	beq	a5,zero,.L2523
	addi	sp,sp,-32
	sw	s4,8(sp)
	addi	s4,a0,80
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	mv	a0,s4
	mv	s3,a1
	call	mutex_lock
	lw	s2,76(s1)
	beq	s2,zero,.L2525
	lw	a5,72(s2)
	mv	a0,s4
	sw	a5,76(s1)
	sw	zero,72(s2)
	call	mutex_unlock
	lw	a0,100(s1)
	lw	a2,28(s2)
	lw	a1,40(s2)
	li	a3,0
	call	__EncAdapterMemFlushCache
	lw	a5,48(s2)
	li	a0,0
	sw	a5,4(s3)
	lw	a5,24(s2)
	sw	a5,0(s3)
	lw	a5,40(s2)
	sw	a5,8(s3)
	lw	a5,40(s1)
	sw	a5,12(s3)
	lw	a5,44(s1)
	sw	a5,16(s3)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L2525:
	mv	a0,s4
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	li	a0,-1
	addi	sp,sp,32
	jr	ra
.L2523:
	li	a0,-1
	ret
	.size	wbYuv_GetValidBuf, .-wbYuv_GetValidBuf
	.section	.rodata.str1.4
	.align	2
.LC181:
	.string	"%s: %s <%s:%u>: \033[40;31mwbYuv_ReturnEmptyBuf failed! 0x%llx not managed by WbMgr.\033[0m\n"
	.text
	.align	1
	.globl	wbYuv_ReturnBufferToEmptyList
	.type	wbYuv_ReturnBufferToEmptyList, @function
wbYuv_ReturnBufferToEmptyList:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a2,12(a0)
	beq	a2,zero,.L2527
	sw	s2,16(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	lw	a6,4(a1)
	lw	a5,64(a0)
	mv	s2,a0
	li	a4,0
	j	.L2529
.L2544:
	addi	a4,a4,1
	beq	a4,a2,.L2543
.L2529:
	lw	a3,8(a5)
	mv	s1,a5
	addi	a5,a5,76
	bne	a6,a3,.L2544
.L2530:
	bleu	a2,a4,.L2545
	addi	s3,s2,80
	mv	a0,s3
	call	mutex_lock
	lw	a5,68(s2)
	beq	a5,zero,.L2546
.L2534:
	mv	a4,a5
	lw	a5,72(a5)
	bne	a5,zero,.L2534
	sw	s1,72(a4)
.L2535:
	mv	a0,s3
	sw	zero,72(s1)
	call	mutex_unlock
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	li	a0,0
.L2526:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L2543:
	li	s1,0
	j	.L2530
.L2546:
	sw	s1,68(s2)
	j	.L2535
.L2545:
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
.L2527:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L2547
	li	a0,-1
	j	.L2526
.L2547:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a5,4(a1)
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,1038
	lla	a3,.LANCHOR0+1628
	lla	a2,.LC5
	lla	a0,.LC181
	call	_printk
	li	a0,-1
	j	.L2526
	.size	wbYuv_ReturnBufferToEmptyList, .-wbYuv_ReturnBufferToEmptyList
	.section	.rodata.str1.4
	.align	2
.LC182:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support the scalerRatio = %d\033[0m\n"
	.align	2
.LC183:
	.string	"%s: %s <%s:%u>: eWbFormat:%d, wbYSize:%d, wbCSize:%d, wbBufWidth:%d, wbBufHeight:%d\n"
	.align	2
.LC184:
	.string	"%s: %s <%s:%u>: \033[40;31mmalloc for bufferNodes failed, size = %d\033[0m\n"
	.align	2
.LC185:
	.string	"%s: %s <%s:%u>: current crop top or left offset misalignment,forced 16 alignment.\n"
	.align	2
.LC186:
	.string	"%s: %s <%s:%u>: \033[40;31mcrop param error! crop_start=[%d,%d],crop_size=[%d,%d],src_sizet=[%d,%d]\n\033[0m\n"
	.align	2
.LC187:
	.string	"WbThumbBuf[%d]"
	.text
	.align	1
	.globl	wbYuv_InitMem
	.type	wbYuv_InitMem, @function
wbYuv_InitMem:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s2,80(sp)
	sw	ra,92(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	addi	s0,sp,96
	lw	a4,4(a0)
	mv	s2,a0
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	sw	zero,56(a0)
	sw	zero,60(a0)
	lw	s6,100(a0)
	lw	s5,12(s2)
	lw	a0,36(a0)
	bne	a4,zero,.L2549
	beq	a2,zero,.L2549
	beq	a3,zero,.L2549
	sw	s3,76(sp)
	sw	s8,56(sp)
	addi	a2,a2,15
	addi	a3,a3,15
	mv	a5,a1
	andi	s3,a2,-16
	andi	s8,a3,-16
	bne	s5,zero,.L2550
	li	s5,1
	sw	s5,12(s2)
.L2550:
	lw	a4,16(s2)
	bne	a4,zero,.L2598
	bne	a0,zero,.L2553
	sw	s4,72(sp)
	sw	s7,60(sp)
	sw	s9,52(sp)
	sw	s3,40(s2)
	mv	a3,s8
	mv	a2,s3
.L2552:
	mul	a6,a3,a2
	sw	a3,44(s2)
	li	a4,2
	slli	a7,a6,1
	beq	a5,a4,.L2560
	li	a4,3
	mv	a7,a6
	beq	a5,a4,.L2560
	srli	a7,a6,1
.L2560:
	sw	a5,0(s2)
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lw	a1,0(s7)
	sw	a6,48(s2)
	sw	a7,52(s2)
	li	a4,3
	bleu	a1,a4,.L2599
.L2561:
	addi	a0,s2,80
	call	kernel_mutex_init
	li	a5,76
	mulhu	a4,s5,a5
	mul	s9,s5,a5
	snez	s4,a4
	bne	a4,zero,.L2600
	li	a1,4096
	addi	a1,a1,-576
	mv	a0,s9
	sw	s1,84(sp)
	call	__kmalloc
	sw	a0,64(s2)
	sw	s9,60(s2)
	mv	s1,a0
	beq	a0,zero,.L2601
	lw	a5,16(s2)
	beq	a5,zero,.L2572
	lw	a7,28(s2)
	beq	a7,s3,.L2602
.L2571:
	lw	a5,20(s2)
	lw	a4,24(s2)
	or	a3,a5,a4
	andi	a3,a3,15
	beq	a3,zero,.L2573
	lw	a3,32(s2)
	lw	a2,0(s7)
	andi	a4,a4,-16
	andi	a7,a7,-16
	andi	a5,a5,-16
	andi	a3,a3,-16
	sw	a4,24(s2)
	sw	a7,28(s2)
	sw	a5,20(s2)
	sw	a3,32(s2)
	li	a4,3
	bleu	a2,a4,.L2603
.L2573:
	add	a4,a7,a5
	bgtu	a4,s3,.L2574
	lw	a3,24(s2)
	lw	a4,32(s2)
	add	a2,a3,a4
	bgtu	a2,s8,.L2574
	li	a2,31
	ble	a7,a2,.L2574
	ble	a4,a2,.L2574
	bgtu	a5,s3,.L2574
	bgtu	a3,s8,.L2574
	lw	s1,64(s2)
.L2572:
	li	s3,0
	addi	s8,s2,100
.L2570:
	mv	a2,s3
	lla	a1,.LC187
	addi	a0,s0,-68
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	call	sprintf
	lw	a5,52(s2)
	lw	a2,48(s2)
	add	s1,s1,s4
	addi	a7,s0,-68
	add	a2,a2,a5
	mv	a1,s8
	addi	a0,s1,20
	li	a6,0
	li	a5,0
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	bne	a0,zero,.L2604
	lw	a2,24(s1)
	lw	a0,40(s1)
	li	a1,128
	call	memset
	lw	a2,28(s1)
	lw	a1,40(s1)
	li	a3,4
	mv	a0,s6
	call	__EncAdapterMemFlushCache
	lw	a5,56(s2)
	lw	a4,28(s1)
	add	a5,a5,a4
	sw	a5,56(s2)
	lw	a5,40(s1)
	lw	a4,48(s1)
	sw	a5,0(s1)
	lw	a3,48(s2)
	sw	a4,8(s1)
	add	a5,a5,a3
	sw	a5,4(s1)
	lw	a5,48(s2)
	add	a5,a5,a4
	sw	a5,12(s1)
	lw	a5,68(s2)
	beq	a5,zero,.L2605
.L2578:
	mv	a4,a5
	lw	a5,72(a5)
	bne	a5,zero,.L2578
	sw	s1,72(a4)
.L2579:
	sw	zero,72(s1)
	addi	s3,s3,1
	addi	s4,s4,76
	beq	s5,s3,.L2606
	lw	s1,64(s2)
	j	.L2570
.L2606:
	li	a5,1
	sw	a5,4(s2)
	lw	s1,84(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
.L2549:
	li	a0,0
.L2548:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2607
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s2,80(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	addi	sp,sp,96
	jr	ra
.L2598:
	sw	s4,72(sp)
	sw	s7,60(sp)
	sw	s9,52(sp)
	lw	a2,28(s2)
	lw	a3,32(s2)
	addi	a2,a2,15
	andi	a2,a2,-16
	addi	a3,a3,15
	sw	a2,40(s2)
	andi	a3,a3,-16
	j	.L2552
.L2574:
	lw	a3,0(s7)
	li	a4,6
	bleu	a3,a4,.L2608
.L2575:
	lw	s1,84(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	li	a0,3
	j	.L2548
.L2605:
	sw	s1,68(s2)
	j	.L2579
.L2604:
	lw	a4,0(s7)
	li	a5,6
	bleu	a4,a5,.L2609
	lw	s1,84(sp)
.L2597:
	lw	s4,72(sp)
	lw	s7,60(sp)
	lw	s9,52(sp)
.L2558:
	lw	s3,76(sp)
	lw	s8,56(sp)
	li	a0,-1
	j	.L2548
.L2553:
	li	a4,2
	beq	a0,a4,.L2610
	li	a4,3
	beq	a0,a4,.L2611
	li	a4,1
	bne	a0,a4,.L2556
	srli	a2,s3,3
	addi	a2,a2,15
	srli	a3,s8,3
	sw	s4,72(sp)
	sw	s7,60(sp)
	sw	s9,52(sp)
	andi	a2,a2,-16
	addi	a3,a3,15
	sw	a2,40(s2)
	andi	a3,a3,-16
	j	.L2552
.L2610:
	srli	a2,s3,1
	addi	a2,a2,15
	srli	a3,s8,1
	sw	s4,72(sp)
	sw	s7,60(sp)
	sw	s9,52(sp)
	andi	a2,a2,-16
	addi	a3,a3,15
	sw	a2,40(s2)
	andi	a3,a3,-16
	j	.L2552
.L2602:
	lw	a5,32(s2)
	bne	a5,s8,.L2571
	j	.L2572
.L2600:
	sw	zero,64(s2)
	sw	s9,60(s2)
.L2565:
	lw	a4,0(s7)
	li	a5,6
	bgtu	a4,a5,.L2597
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,s9
	addi	a4,a4,1107
	lla	a3,.LANCHOR0+1660
	lla	a2,.LC5
	lla	a0,.LC184
	call	_printk
	lw	s4,72(sp)
	lw	s7,60(sp)
	lw	s9,52(sp)
	j	.L2558
.L2611:
	srli	a2,s3,2
	addi	a2,a2,15
	srli	a3,s8,2
	sw	s4,72(sp)
	sw	s7,60(sp)
	sw	s9,52(sp)
	andi	a2,a2,-16
	addi	a3,a3,15
	sw	a2,40(s2)
	andi	a3,a3,-16
	j	.L2552
.L2556:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L2558
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,a0
	addi	a4,a4,1086
	lla	a3,.LANCHOR0+1660
	lla	a2,.LC5
	lla	a0,.LC182
	call	_printk
	j	.L2558
.L2601:
	lw	s1,84(sp)
	j	.L2565
.L2607:
	sw	s1,84(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	call	__stack_chk_fail
.L2608:
	lw	a3,32(s2)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a6,24(s2)
	li	a4,4096
	sw	s8,8(sp)
	sw	s3,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,1124
	lla	a3,.LANCHOR0+1660
	lla	a2,.LC5
	lla	a0,.LC186
	call	_printk
	j	.L2575
.L2609:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a5,s0,-68
	addi	a4,a4,1141
	lla	a3,.LANCHOR0+1660
	lla	a2,.LC5
	lla	a0,.LC57
	call	_printk
	lw	s1,84(sp)
	lw	s4,72(sp)
	lw	s7,60(sp)
	lw	s9,52(sp)
	j	.L2558
.L2599:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	sw	a3,4(sp)
	sw	a2,0(sp)
	addi	a4,a4,1099
	lla	a3,.LANCHOR0+1660
	lla	a2,.LC5
	lla	a0,.LC183
	call	_printk
	j	.L2561
.L2603:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,1117
	lla	a3,.LANCHOR0+1660
	lla	a2,.LC5
	lla	a0,.LC185
	call	_printk
	lw	a5,20(s2)
	lw	a7,28(s2)
	j	.L2573
	.size	wbYuv_InitMem, .-wbYuv_InitMem
	.align	1
	.globl	wbYuv_Destroy
	.type	wbYuv_Destroy, @function
wbYuv_Destroy:
	lw	a5,4(a0)
	beq	a5,zero,.L2628
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a5,12(a0)
	mv	s1,a0
	beq	a5,zero,.L2614
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	li	s3,0
	li	s2,0
	addi	s4,a0,100
.L2615:
	lw	a0,64(s1)
	mv	a1,s4
	addi	s2,s2,1
	add	a0,a0,s3
	addi	a0,a0,20
	call	PfreeOneIonBuf
	lw	a5,12(s1)
	addi	s3,s3,76
	bgtu	a5,s2,.L2615
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
.L2614:
	lw	a0,64(s1)
	beq	a0,zero,.L2616
	call	kfree
.L2616:
	mv	a0,s1
	li	a2,112
	li	a1,0
	call	memset
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L2628:
	ret
	.size	wbYuv_Destroy, .-wbYuv_Destroy
	.section	.rodata.str1.4
	.align	2
.LC188:
	.string	"/mnt/wbYuv_%dx%d.yuv"
	.align	2
.LC189:
	.string	"%s: %s <%s:%u>: \033[40;31mthe_123, pAddrVirY == NULL !!!\033[0m\n"
	.align	2
.LC190:
	.string	"%s: %s <%s:%u>: wbBufWidth = %d, wbBufWidth = %d\n"
	.text
	.align	1
	.globl	wbYuv_SaveWbYuv
	.type	wbYuv_SaveWbYuv, @function
wbYuv_SaveWbYuv:
	addi	sp,sp,-176
	sw	s0,168(sp)
	sw	s1,164(sp)
	sw	s4,152(sp)
	sw	ra,172(sp)
	addi	s0,sp,176
	lw	a5,76(a0)
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	mv	s1,a0
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	beq	a5,zero,.L2632
	sw	s3,156(sp)
	addi	s3,a0,80
	sw	s2,160(sp)
	mv	a0,s3
	lw	s4,100(s1)
	call	mutex_lock
	lw	s2,76(s1)
	beq	s2,zero,.L2646
	lw	a5,72(s2)
	mv	a0,s3
	sw	a5,76(s1)
	sw	zero,72(s2)
	call	mutex_unlock
	lw	a5,40(s2)
	beq	a5,zero,.L2635
	li	a2,128
	li	a1,0
	addi	a0,s0,-164
	call	memset
	lw	a3,44(s1)
	lw	a2,40(s1)
	lla	a1,.LC188
	addi	a0,s0,-164
	call	sprintf
	lw	a2,28(s2)
	lw	a1,40(s2)
	mv	a0,s4
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a1,24(s2)
	lw	a0,40(s2)
	addi	a4,s0,-164
	li	a3,0
	li	a2,0
	call	kernel_write_file
	lla	s4,CDC_GLOBAL_LOG_LEVEL
.L2636:
	mv	a0,s3
	call	mutex_lock
	lw	a5,68(s1)
	beq	a5,zero,.L2647
.L2637:
	mv	a4,a5
	lw	a5,72(a5)
	bne	a5,zero,.L2637
	sw	s2,72(a4)
.L2638:
	sw	zero,72(s2)
	mv	a0,s3
	call	mutex_unlock
	lw	s2,160(sp)
	lw	s3,156(sp)
.L2632:
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L2648
.L2631:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2649
	lw	ra,172(sp)
	lw	s0,168(sp)
	lw	s1,164(sp)
	lw	s4,152(sp)
	addi	sp,sp,176
	jr	ra
.L2635:
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L2636
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1194
	lla	a3,.LANCHOR0+1676
	lla	a2,.LC5
	lla	a0,.LC189
	call	_printk
	j	.L2636
.L2646:
	mv	a0,s3
	call	mutex_unlock
	lw	s2,160(sp)
	lw	s3,156(sp)
	j	.L2631
.L2647:
	sw	s2,68(s1)
	j	.L2638
.L2649:
	sw	s2,160(sp)
	sw	s3,156(sp)
	call	__stack_chk_fail
.L2648:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a6,44(s1)
	lw	a5,40(s1)
	li	a4,4096
	addi	a4,a4,1203
	lla	a3,.LANCHOR0+1676
	lla	a2,.LC5
	lla	a0,.LC190
	call	_printk
	j	.L2631
	.size	wbYuv_SaveWbYuv, .-wbYuv_SaveWbYuv
	.section	.rodata.str1.4
	.align	2
.LC191:
	.string	"real_in_w %d %d"
	.align	2
.LC193:
	.string	"%s: %s <%s:%u>: regGdcLutScaler 0x%x 0x%x\n"
	.text
	.align	1
	.globl	update_crop_reg_param
	.type	update_crop_reg_param, @function
update_crop_reg_param:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s8,8(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	addi	s0,sp,48
	lw	a4,728(a1)
	li	a5,1
	mv	s2,a1
	mv	s3,a2
	mv	s8,a3
	beq	a4,a5,.L2651
	lw	s1,20(a1)
	lw	s4,24(a1)
.L2652:
	lw	a4,8(a0)
	lw	a5,232(s3)
	li	a3,-134152192
	srai	a4,a4,3
	addi	a3,a3,-1
	andi	a4,a4,2047
	slli	a4,a4,16
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,232(s3)
	lw	a4,12(a0)
	andi	a5,a5,-2048
	li	a3,1
	srai	a4,a4,3
	andi	a4,a4,2047
	or	a5,a5,a4
	sw	a5,232(s3)
	lw	s7,8(a0)
	lw	s6,12(a0)
	lw	a5,228(s2)
	addi	s7,s7,7
	addi	s6,s6,7
	andi	a5,a5,-3
	andi	s7,s7,-8
	andi	s6,s6,-8
	beq	a5,a3,.L2653
	mv	a5,s6
	mv	s6,s7
	mv	s7,a5
.L2653:
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L2663
.L2654:
	beq	s6,s1,.L2664
	sw	s9,4(sp)
	lw	a5,728(s2)
	li	a4,1
	beq	a5,a4,.L2665
.L2657:
	lw	a5,0(s8)
	ori	a5,a5,512
	sw	a5,0(s8)
.L2658:
	mv	a0,s6
	call	__floatunsisf
	mv	s9,a0
	mv	a0,s1
	call	__floatunsisf
	mv	s8,a0
	mv	a0,s7
	call	__floatunsisf
	mv	s7,a0
	mv	a0,s4
	call	__floatunsisf
	lw	a4,0(s2)
	li	a5,19
	mv	s6,a0
	beq	a4,a5,.L2666
	lw	a1,.LC192
	mv	a0,s9
	call	__mulsf3
	mv	a1,s8
	call	__divsf3
	lw	a1,.LC117
	call	__subsf3
	call	__fixunssfsi
	lw	a1,.LC192
	mv	s2,a0
	mv	a0,s7
	call	__mulsf3
	mv	a1,s6
	call	__divsf3
	lw	a1,.LC117
	slli	s2,s2,16
	srli	s2,s2,16
	call	__subsf3
	call	__fixunssfsi
	slli	a6,a0,16
	srli	a6,a6,16
.L2660:
	li	a4,8192
	addi	a4,a4,-1
	addi	s4,s4,-1
	and	s4,s4,a4
	addi	a5,s1,-1
	lw	a2,236(s3)
	lw	a3,240(s3)
	and	a5,a5,a4
	slli	s4,s4,16
	srli	s4,s4,16
	slli	a4,s2,16
	li	a0,1073692672
	slli	a5,a5,16
	li	a1,536813568
	or	a4,a4,a6
	addi	a0,a0,-1
	li	a7,-1073692672
	or	a5,a5,s4
	addi	a1,a1,-1
	li	a6,-536813568
	and	a4,a4,a0
	and	a2,a2,a7
	and	a5,a5,a1
	and	a3,a3,a6
	or	a4,a4,a2
	or	a5,a5,a3
	sw	a4,236(s3)
	sw	a5,240(s3)
	lw	s9,4(sp)
.L2656:
	lw	a4,0(s5)
	li	a5,5
	bleu	a4,a5,.L2667
.L2650:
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
.L2651:
	lw	s1,28(a1)
	lw	s4,32(a1)
	j	.L2652
.L2664:
	beq	s7,s4,.L2656
	sw	s9,4(sp)
	lw	a5,728(s2)
	li	a4,1
	bne	a5,a4,.L2657
.L2665:
	sw	a5,244(s3)
	j	.L2658
.L2666:
	sw	s10,0(sp)
	li	s10,1
	sw	s10,4(s2)
	lw	s2,728(s2)
	mv	a1,s8
	mv	a0,s9
	call	__divsf3
	mv	a2,s2
	mv	a1,s10
	call	getLbcScalerRatio
	mv	a5,a0
	mv	a1,s6
	mv	a0,s7
	mv	s6,a5
	call	__divsf3
	mv	a2,s2
	mv	a1,s10
	call	getLbcScalerRatio
	lw	a1,.LC192
	mv	s2,a0
	mv	a0,s6
	call	__mulsf3
	lw	a1,.LC117
	call	__subsf3
	call	__fixunssfsi
	lw	a1,.LC192
	mv	a4,a0
	mv	a0,s2
	slli	s2,a4,16
	call	__mulsf3
	lw	a1,.LC117
	srli	s2,s2,16
	call	__subsf3
	call	__fixunssfsi
	slli	a6,a0,16
	lw	s10,0(sp)
	srli	a6,a6,16
	j	.L2660
.L2667:
	lw	a4,236(s3)
	li	a5,16384
	addi	a5,a5,-1
	lla	a3,CDC_LOG_LEVEL_NAME
	and	a6,a4,a5
	lw	a1,20(a3)
	srli	a4,a4,16
	li	a3,4096
	slli	a6,a6,16
	and	a5,a4,a5
	srli	a6,a6,16
	addi	a4,a3,1256
	lla	a2,.LC5
	lla	a3,.LANCHOR0+1692
	lla	a0,.LC193
	call	_printk
	j	.L2650
.L2663:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1234
	lla	a3,.LANCHOR0+1692
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	mv	a2,s7
	mv	a1,s6
	lla	a0,.LC191
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	j	.L2654
	.size	update_crop_reg_param, .-update_crop_reg_param
	.section	.rodata.str1.4
	.align	2
.LC194:
	.string	"ROI_config[%d],topoff=%d,leftoff=%d,width=%d,height=%d"
	.align	2
.LC195:
	.string	"set nValue=%x"
	.text
	.align	1
	.globl	common_cal_roi_thumb_param
	.type	common_cal_roi_thumb_param, @function
common_cal_roi_thumb_param:
	li	a5,768
	li	a4,1
	sw	a4,4(a1)
	sw	a5,0(a1)
	lw	a5,4(a0)
	sw	a5,8(a1)
	beq	a5,zero,.L2677
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s2,64(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	sw	ra,76(sp)
	sw	s1,68(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	addi	s0,sp,80
	mv	s8,a0
	addi	s6,a1,12
	addi	s2,a0,8
	li	s7,0
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	li	s9,2
.L2673:
	lw	s3,4(s2)
	lw	a5,12(s2)
	lw	s4,0(s2)
	lw	s5,8(s2)
	addi	s3,s3,15
	addi	a5,a5,15
	srli	s3,s3,4
	srli	a5,a5,4
	addi	s4,s4,15
	addi	s5,s5,15
	slli	a4,s3,14
	addi	s1,a5,-1
	srli	s4,s4,4
	srli	s5,s5,4
	lw	a3,0(s10)
	or	s1,s1,a4
	slli	a2,s4,23
	addi	a4,s5,-1
	or	s1,s1,a2
	slli	a4,a4,7
	or	s1,s1,a4
	bleu	a3,s9,.L2681
.L2671:
	sw	s1,0(s6)
	lw	a5,4(s8)
	addi	s7,s7,1
	addi	s2,s2,16
	addi	s6,s6,4
	bgtu	a5,s7,.L2673
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
	addi	sp,sp,80
	jr	ra
.L2677:
	ret
.L2681:
	sw	s11,28(sp)
	sw	a5,-68(s0)
	lla	s11,CDC_LOG_LEVEL_NAME
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,1278
	lla	a3,.LANCHOR0+1716
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	lw	a5,-68(s0)
	mv	a4,s5
	mv	a3,s4
	mv	a2,s3
	mv	a1,s7
	lla	a0,.LC194
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	a5,0(s10)
	bleu	a5,s9,.L2682
	lw	s11,28(sp)
	j	.L2671
.L2682:
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,1281
	lla	a3,.LANCHOR0+1716
	lla	a2,.LC5
	lla	a0,.LC9
	call	_printk
	mv	a1,s1
	lla	a0,.LC195
	call	PRINTK_FLOAT
	lla	a0,.LC11
	call	_printk
	lw	s11,28(sp)
	j	.L2671
	.size	common_cal_roi_thumb_param, .-common_cal_roi_thumb_param
	.align	1
	.globl	pipeline_calculate_sizes
	.type	pipeline_calculate_sizes, @function
pipeline_calculate_sizes:
	lw	t4,36(a0)
	ble	t4,zero,.L2697
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	lw	t6,0(a0)
	lw	t5,4(a0)
	slli	t4,t4,2
	add	t4,t4,a0
	addi	t3,t6,-1
	addi	t1,t5,-1
	mv	a1,a0
	addi	a5,a0,40
	lla	a7,.LANCHOR0
	j	.L2688
.L2701:
	and	a2,a2,a6
	and	a4,a3,a6
	sw	a2,8(a5)
	sw	a4,12(a5)
	addi	a1,a1,4
	addi	a5,a5,24
	beq	a1,t4,.L2700
.L2688:
	lw	a3,16(a1)
	mv	t2,t6
	mv	t0,t5
	slli	a4,a3,1
	add	a2,a4,a3
	add	a2,a7,a2
	lbu	a2,1744(a2)
	neg	a6,a2
	add	s2,t3,a2
	add	s1,t1,a2
	beq	a2,zero,.L2685
	and	t2,s2,a6
	and	t0,s1,a6
.L2685:
	add	a2,a4,a3
	add	a3,a7,a2
	lbu	a6,1745(a3)
	sw	t0,4(a5)
	sw	t2,0(a5)
	mv	a4,a3
	lw	a2,8(a0)
	lw	a3,12(a0)
	neg	t0,a6
	beq	a6,zero,.L2686
	addi	a2,a2,-1
	addi	a3,a3,-1
	add	a2,a2,a6
	add	a3,a3,a6
	and	a2,a2,t0
	and	a3,a3,t0
.L2686:
	lbu	a4,1746(a4)
	sw	a2,16(a5)
	sw	a3,20(a5)
	neg	a6,a4
	add	a2,t3,a4
	add	a3,t1,a4
	bne	a4,zero,.L2701
	mv	a2,t6
	mv	a4,t5
	sw	a2,8(a5)
	sw	a4,12(a5)
	addi	a1,a1,4
	addi	a5,a5,24
	bne	a1,t4,.L2688
.L2700:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L2697:
	ret
	.size	pipeline_calculate_sizes, .-pipeline_calculate_sizes
	.globl	FrameE3dAutoModeRefCoefLut
	.globl	FrameE3dAutoModeAvgThLut
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC99:
	.word	1120403456
	.align	2
.LC100:
	.word	1117782016
	.align	2
.LC101:
	.word	1114636288
	.align	2
.LC102:
	.word	1063675494
	.align	2
.LC103:
	.word	1060320051
	.align	2
.LC104:
	.word	1110704128
	.align	2
.LC105:
	.word	1056964608
	.align	2
.LC106:
	.word	1097859072
	.align	2
.LC107:
	.word	925353388
	.align	2
.LC110:
	.word	1119092736
	.align	2
.LC111:
	.word	1116471296
	.align	2
.LC112:
	.word	1109393408
	.align	2
.LC117:
	.word	1065353216
	.align	2
.LC118:
	.word	1077936128
	.align	2
.LC119:
	.word	1120141312
	.align	2
.LC124:
	.word	1084227584
	.align	2
.LC125:
	.word	1112014848
	.align	2
.LC126:
	.word	1092616192
	.align	2
.LC128:
	.word	1101004800
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC134:
	.word	0
	.word	1072168960
	.section	.srodata.cst4
	.align	2
.LC137:
	.word	1036831949
	.align	2
.LC141:
	.word	1166012416
	.align	2
.LC145:
	.word	1174011904
	.align	2
.LC146:
	.word	1115815936
	.align	2
.LC157:
	.word	1102053376
	.align	2
.LC158:
	.word	1099956224
	.section	.srodata.cst8
	.align	3
.LC164:
	.word	0
	.word	1076756480
	.align	3
.LC166:
	.word	0
	.word	1077149696
	.align	3
.LC168:
	.word	0
	.word	1076101120
	.section	.srodata.cst4
	.align	2
.LC174:
	.word	1094713344
	.align	2
.LC192:
	.word	1149239296
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	FrameE3dAutoModeAvgThLut, @object
	.size	FrameE3dAutoModeAvgThLut, 10
FrameE3dAutoModeAvgThLut:
	.string	""
	.ascii	"\001\002\003\004\005\006\013\017\024"
	.zero	2
	.type	FrameE3dAutoModeRefCoefLut, @object
	.size	FrameE3dAutoModeRefCoefLut, 11
FrameE3dAutoModeRefCoefLut:
	.string	"\020\017\016\r\f\013\n\b\006\002"
	.zero	1
	.type	motion_mtb_curve, @object
	.size	motion_mtb_curve, 42
motion_mtb_curve:
	.half	195
	.half	390
	.half	585
	.half	780
	.half	975
	.half	1170
	.half	1365
	.half	1560
	.half	1755
	.half	1950
	.half	2145
	.half	2340
	.half	2535
	.half	2730
	.half	2925
	.half	3120
	.half	3315
	.half	3510
	.half	3705
	.half	3900
	.half	4095
	.zero	2
	.type	tex_mtb_curve, @object
	.size	tex_mtb_curve, 42
tex_mtb_curve:
	.half	195
	.half	390
	.half	585
	.half	780
	.half	975
	.half	1170
	.half	1365
	.half	1560
	.half	1755
	.half	1950
	.half	2145
	.half	2340
	.half	2535
	.half	2730
	.half	2925
	.half	3120
	.half	3315
	.half	3510
	.half	3705
	.half	3900
	.half	4095
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.51, @object
	.size	__FUNCTION__.51, 9
__FUNCTION__.51:
	.string	"PrintReg"
	.zero	3
	.type	__FUNCTION__.50, @object
	.size	__FUNCTION__.50, 19
__FUNCTION__.50:
	.string	"updateIFrameHwTime"
	.zero	1
	.type	__FUNCTION__.49, @object
	.size	__FUNCTION__.49, 19
__FUNCTION__.49:
	.string	"updatePFrameHwTime"
	.zero	1
	.type	__FUNCTION__.48, @object
	.size	__FUNCTION__.48, 12
__FUNCTION__.48:
	.string	"EntropySeek"
	.type	__FUNCTION__.47, @object
	.size	__FUNCTION__.47, 25
__FUNCTION__.47:
	.string	"vcuUtil_CreatFrameRegBuf"
	.zero	3
	.type	__FUNCTION__.46, @object
	.size	__FUNCTION__.46, 24
__FUNCTION__.46:
	.string	"vcuUtil_InitFrameRegBuf"
	.type	__FUNCTION__.45, @object
	.size	__FUNCTION__.45, 26
__FUNCTION__.45:
	.string	"vcuUtil_WriteEncppSramVal"
	.zero	2
	.type	__FUNCTION__.44, @object
	.size	__FUNCTION__.44, 34
__FUNCTION__.44:
	.string	"vcuUtil_transformFrameRegInfoH265"
	.zero	2
	.type	__FUNCTION__.43, @object
	.size	__FUNCTION__.43, 34
__FUNCTION__.43:
	.string	"vcuUtil_transformFrameRegInfoH264"
	.zero	2
	.type	__FUNCTION__.42, @object
	.size	__FUNCTION__.42, 33
__FUNCTION__.42:
	.string	"vcuUtil_transformFrameRegInfoJpg"
	.zero	3
	.type	__FUNCTION__.41, @object
	.size	__FUNCTION__.41, 31
__FUNCTION__.41:
	.string	"vcuUtil_updateFrameRegInfoH265"
	.zero	1
	.type	__FUNCTION__.40, @object
	.size	__FUNCTION__.40, 31
__FUNCTION__.40:
	.string	"vcuUtil_updateFrameRegInfoH264"
	.zero	1
	.type	__FUNCTION__.39, @object
	.size	__FUNCTION__.39, 27
__FUNCTION__.39:
	.string	"vcuUtil_updateFrameRegInfo"
	.zero	1
.LC0:
	.word	1065353216
	.word	1064304640
	.word	1064239209
	.word	1063256064
	.word	1063190633
	.word	1063125202
	.word	1062207488
	.word	1061158912
	.word	1060110336
	.word	1059061760
	.word	1058013184
	.word	1056964608
	.word	1054884233
	.word	1052787081
	.word	1050689929
	.word	1048576000
.LC1:
	.word	1065353216
	.word	1064849900
	.word	1064313029
	.word	1063792935
	.word	1063264453
	.word	1063222510
	.word	1062744359
	.word	1062215877
	.word	1061695783
	.word	1061158912
	.word	1060638818
	.word	1060118725
	.word	1059598631
	.word	1059061760
	.word	1058541666
	.word	1058021573
	.word	1057501479
	.word	1056964608
	.word	1055924421
	.word	1054884233
	.word	1053844046
	.word	1052770304
	.word	1051730117
	.word	1050689929
	.word	1049649742
	.word	1048576000
	.type	__FUNCTION__.38, @object
	.size	__FUNCTION__.38, 30
__FUNCTION__.38:
	.string	"vcuUtil_RtUpdataFrameRegParam"
	.zero	2
	.type	__FUNCTION__.37, @object
	.size	__FUNCTION__.37, 41
__FUNCTION__.37:
	.string	"vcuUtil_RtUpdataFrameRegParam_Jpeg_thumb"
	.zero	3
	.type	__FUNCTION__.36, @object
	.size	__FUNCTION__.36, 35
__FUNCTION__.36:
	.string	"vcuUtil_RtUpdataFrameRegParam_Jpeg"
	.zero	1
	.type	__FUNCTION__.35, @object
	.size	__FUNCTION__.35, 36
__FUNCTION__.35:
	.string	"vcuUtil_GetSliceQpFromFrameRegParam"
	.type	__FUNCTION__.34, @object
	.size	__FUNCTION__.34, 15
__FUNCTION__.34:
	.string	"PfreeOneIonBuf"
	.zero	1
	.type	__FUNCTION__.33, @object
	.size	__FUNCTION__.33, 16
__FUNCTION__.33:
	.string	"PallocOneIonBuf"
	.type	__FUNCTION__.32, @object
	.size	__FUNCTION__.32, 13
__FUNCTION__.32:
	.string	"PallocDdrBuf"
	.zero	3
	.type	__FUNCTION__.31, @object
	.size	__FUNCTION__.31, 17
__FUNCTION__.31:
	.string	"HwStaticBuf_init"
	.zero	3
	.type	__FUNCTION__.30, @object
	.size	__FUNCTION__.30, 28
__FUNCTION__.30:
	.string	"HwStaticBuf_requestValidBuf"
	.type	__FUNCTION__.29, @object
	.size	__FUNCTION__.29, 27
__FUNCTION__.29:
	.string	"HwStaticBuf_returnValidBuf"
	.zero	1
	.type	__FUNCTION__.28, @object
	.size	__FUNCTION__.28, 17
__FUNCTION__.28:
	.string	"set_overlay_info"
	.zero	3
.LC2:
	.string	"Static"
	.zero	13
	.string	"LittleMove"
	.zero	9
	.string	"MiddleMove"
	.zero	9
	.string	"LargeMove"
	.zero	10
	.string	"CameraMove"
	.zero	9
.LC3:
	.string	"Simple"
	.zero	13
	.string	"Normal"
	.zero	13
	.string	"Middle"
	.zero	13
	.string	"Complicate"
	.zero	9
	.type	__FUNCTION__.27, @object
	.size	__FUNCTION__.27, 22
__FUNCTION__.27:
	.string	"CommonCalcFrameStatus"
	.zero	2
	.type	__FUNCTION__.26, @object
	.size	__FUNCTION__.26, 25
__FUNCTION__.26:
	.string	"CommonProcessFrameMvHist"
	.zero	3
	.type	__FUNCTION__.25, @object
	.size	__FUNCTION__.25, 18
__FUNCTION__.25:
	.string	"CommonReadFrmHist"
	.zero	2
.LC4:
	.word	1036831949
	.word	1041194025
	.word	1045220557
	.word	1048911544
	.word	1050924810
	.word	1052938076
	.word	1054951342
	.word	1056964608
	.word	1058642330
	.word	1059481190
	.word	1060320051
	.word	1061158912
	.word	1061997773
	.word	1062836634
	.word	1063675494
	.word	1065353216
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 19
__FUNCTION__.24:
	.string	"CommonMbMvStatInfo"
	.zero	1
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 22
__FUNCTION__.23:
	.string	"CommonFrameMvStatInfo"
	.zero	2
.LC129:
	.string	"\007\007\006\005\004\003\002\001"
	.ascii	"\001\002\003\004\005\006\007\007"
	.zero	3
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 18
__FUNCTION__.22:
	.string	"CommonClassifyCfg"
	.zero	2
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 16
__FUNCTION__.21:
	.string	"CommonLineRcCfg"
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 28
__FUNCTION__.20:
	.string	"CommonUpdateRegionLinkParam"
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 26
__FUNCTION__.19:
	.string	"CommonInitRegionLinkParam"
	.zero	2
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 31
__FUNCTION__.18:
	.string	"CommonCalcRegionLinkTextureThr"
	.zero	1
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 27
__FUNCTION__.16:
	.string	"CommonMotionDirExpandCreat"
	.zero	1
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 26
__FUNCTION__.15:
	.string	"CommonCalExpandFlagAndThr"
	.zero	2
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 30
__FUNCTION__.17:
	.string	"CommonCalcRegionLinkMotionThr"
	.zero	2
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 24
__FUNCTION__.14:
	.string	"CommonCalcRegionLinkThr"
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 21
__FUNCTION__.13:
	.string	"CommonRegionLinkStat"
	.zero	3
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 20
__FUNCTION__.12:
	.string	"CommonRegionLinkCfg"
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 20
__FUNCTION__.11:
	.string	"CommonRegionLinkCal"
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 19
__FUNCTION__.10:
	.string	"CommonLbcBufOstCfg"
	.zero	1
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 25
__FUNCTION__.8:
	.string	"CommonChangeMotionSearch"
	.zero	3
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 23
__FUNCTION__.9:
	.string	"CommonInitMotionSearch"
	.zero	1
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 29
__FUNCTION__.7:
	.string	"CommonProcessMotionSearchMad"
	.zero	3
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 15
__FUNCTION__.6:
	.string	"updateRegionMv"
	.zero	1
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 22
__FUNCTION__.5:
	.string	"wbYuv_RequestEmptyBuf"
	.zero	2
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 30
__FUNCTION__.4:
	.string	"wbYuv_ReturnBufferToEmptyList"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 14
__FUNCTION__.3:
	.string	"wbYuv_InitMem"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 16
__FUNCTION__.2:
	.string	"wbYuv_SaveWbYuv"
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 22
__FUNCTION__.1:
	.string	"update_crop_reg_param"
	.zero	2
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 27
__FUNCTION__.0:
	.string	"common_cal_roi_thumb_param"
	.zero	1
	.type	g_alignment_rules, @object
	.size	g_alignment_rules, 15
g_alignment_rules:
	.byte	8
	.byte	8
	.byte	16
	.byte	8
	.byte	8
	.byte	0
	.byte	16
	.byte	16
	.byte	0
	.byte	16
	.byte	16
	.byte	0
	.byte	8
	.byte	8
	.byte	0
	.globl	__fixdfsi
	.globl	__eqsf2
	.globl	__nesf2
	.globl	__fixunssfsi
	.globl	__fixunsdfsi
	.globl	__muldf3
	.globl	__floatsidf
	.globl	__udivdi3
	.globl	__floatunsisf
	.globl	__divsf3
	.globl	__floatsisf
	.globl	__fixsfsi
	.globl	__mulsf3
	.globl	__gtsf2
	.globl	__gesf2
	.globl	__subsf3
	.globl	__addsf3
	.globl	__ltsf2
	.globl	__lesf2
	.globl	__divdi3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
