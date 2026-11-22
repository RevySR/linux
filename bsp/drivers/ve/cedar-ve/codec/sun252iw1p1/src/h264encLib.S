	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC2:
	.string	"str_uuid: %s"
	.align	2
.LC3:
	.string	"\n"
	.align	2
.LC4:
	.string	"hex_uuid: %02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x"
	.text
	.align	1
	.type	_H264EncSeiType5, @function
_H264EncSeiType5:
	addi	sp,sp,-144
	sw	ra,140(sp)
	sw	s0,136(sp)
	sw	s2,128(sp)
	addi	s0,sp,144
	addi	s2,a0,84
	sw	s3,124(sp)
	sw	s4,120(sp)
	sw	s6,112(sp)
	sw	s1,132(sp)
	sw	s5,116(sp)
	mv	a5,a0
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	mv	s4,a1
	mv	a2,s2
	li	a1,0
	li	a0,0
	lw	s5,100(a5)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	sw	zero,-52(s0)
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sb	zero,-40(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	call	EntropyPutByte
	mv	a2,s2
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,1
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,6
	li	a0,3
	call	EntropyPutByte
	mv	a2,s2
	li	a1,5
	li	a0,3
	call	EntropyPutByte
	lw	a5,8(s4)
	li	s3,-2139062272
	addi	s3,s3,129
	addi	a5,a5,16
	mulhu	s3,a5,s3
	li	a4,254
	srli	s3,s3,7
	slli	s6,s3,8
	sub	s6,s6,s3
	sub	s6,a5,s6
	bleu	a5,a4,.L2
	li	s1,0
.L3:
	mv	a2,s2
	li	a1,255
	li	a0,3
	addi	s1,s1,1
	call	EntropyPutByte
	bgtu	s3,s1,.L3
.L2:
	andi	a1,s6,0xff
	mv	a2,s2
	li	a0,3
	call	EntropyPutByte
	addi	s3,s0,-76
	mv	a0,s3
	call	GetStrUuid
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s1)
	li	a5,2
	bleu	a4,a5,.L12
.L4:
	addi	a1,s0,-92
	mv	a0,s3
	call	GetHexUuid
	lw	a4,0(s1)
	li	a5,2
	bleu	a4,a5,.L13
.L5:
	addi	s1,s0,-92
.L6:
	lbu	a1,0(s1)
	mv	a2,s2
	li	a0,3
	addi	s1,s1,1
	call	EntropyPutByte
	bne	s1,s3,.L6
	lw	a2,8(s4)
	lw	a1,0(s4)
	li	a0,10
	call	EntropyCheckReplaceFlag
	lw	a1,8(s4)
	lw	a0,0(s4)
	mv	a2,s2
	call	EntropyCopyData
	mv	a0,s2
	call	EntropyTrailingBits
	sub	a0,a0,s5
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	srai	a0,a0,3
	bne	a5,zero,.L14
	lw	ra,140(sp)
	lw	s0,136(sp)
	lw	s1,132(sp)
	lw	s2,128(sp)
	lw	s3,124(sp)
	lw	s4,120(sp)
	lw	s5,116(sp)
	lw	s6,112(sp)
	addi	sp,sp,144
	jr	ra
.L14:
	call	__stack_chk_fail
.L13:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1387
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lbu	a5,-79(s0)
	lbu	a4,-80(s0)
	lbu	a3,-81(s0)
	lbu	a2,-82(s0)
	lbu	a1,-83(s0)
	lbu	a0,-85(s0)
	lbu	t4,-84(s0)
	lbu	t3,-77(s0)
	lbu	t1,-78(s0)
	lbu	a7,-86(s0)
	lbu	a6,-87(s0)
	sw	a5,24(sp)
	sw	a4,20(sp)
	lbu	a5,-88(s0)
	lbu	a4,-89(s0)
	sw	a3,16(sp)
	sw	a2,12(sp)
	lbu	a3,-90(s0)
	lbu	a2,-91(s0)
	sw	a1,8(sp)
	lbu	a1,-92(s0)
	sw	t4,4(sp)
	sw	a0,0(sp)
	lla	a0,.LC4
	sw	t3,32(sp)
	sw	t1,28(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L5
.L12:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1385
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s3
	lla	a0,.LC2
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L4
	.size	_H264EncSeiType5, .-_H264EncSeiType5
	.align	1
	.type	SwPutBits.part.0, @function
SwPutBits.part.0:
	lw	a4,12(a3)
	beq	a0,zero,.L42
	lw	a5,8(a3)
	li	a6,3
	sub	a5,a4,a5
	bgt	a5,a6,.L18
.L42:
	lw	a5,16(a3)
.L17:
	andi	a5,a5,7
	li	a6,8
	sub	a5,a6,a5
	beq	a5,a6,.L45
	lbu	a6,0(a4)
	sra	a6,a6,a5
	sb	a6,0(a4)
	lw	a6,12(a3)
	lbu	a4,0(a6)
	sll	a4,a4,a5
	sb	a4,0(a6)
.L25:
	lw	a6,12(a3)
	lb	a4,0(a6)
	bge	a5,a2,.L26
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
	bgeu	a4,a6,.L46
.L43:
	addi	a5,a5,7
	srli	a5,a5,3
	sw	a4,12(a3)
	sw	a5,20(a3)
	call	SwPutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L26:
	sub	a0,a5,a2
	sll	a1,a1,a0
	add	a4,a4,a1
	sb	a4,0(a6)
	lw	a4,16(a3)
	add	a4,a2,a4
	sw	a4,16(a3)
	beq	a5,a2,.L29
	addi	a4,a4,7
	srli	a4,a4,3
	sw	a4,20(a3)
	ret
.L18:
	lbu	a5,-3(a4)
	bne	a5,zero,.L42
	lbu	a5,-2(a4)
	bne	a5,zero,.L42
	lbu	a5,-1(a4)
	bne	a5,zero,.L21
	sb	a6,-1(a4)
	lw	a5,12(a3)
	sb	zero,0(a5)
	lw	a4,12(a3)
	lw	a5,4(a3)
	addi	a4,a4,1
	bgeu	a4,a5,.L44
.L23:
	lw	a5,16(a3)
	sw	a4,12(a3)
	addi	a5,a5,8
	sw	a5,16(a3)
	j	.L17
.L45:
	sb	zero,0(a4)
	j	.L25
.L46:
	lw	a4,0(a3)
	j	.L43
.L21:
	bne	a5,a6,.L42
	sb	a5,0(a4)
	lw	a4,12(a3)
	lw	a5,4(a3)
	addi	a4,a4,1
	bltu	a4,a5,.L23
.L44:
	lw	a4,0(a3)
	j	.L23
.L29:
	lw	a2,12(a3)
	lw	a5,4(a3)
	addi	a2,a2,1
	bleu	a5,a2,.L47
	addi	a5,a4,7
	srli	a5,a5,3
	sw	a5,20(a3)
	sw	a2,12(a3)
	ret
.L47:
	lw	a2,0(a3)
	addi	a5,a4,7
	srli	a5,a5,3
	sw	a5,20(a3)
	sw	a2,12(a3)
	ret
	.size	SwPutBits.part.0, .-SwPutBits.part.0
	.align	1
	.type	SwPutVlcSE, @function
SwPutVlcSE:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a3,a1
	slli	a1,a0,1
	ble	a0,zero,.L57
.L51:
	li	a2,0
.L52:
	srli	a0,a0,1
	addi	a2,a2,1
	bne	a0,zero,.L52
	slli	a2,a2,1
	addi	a2,a2,1
	li	a0,1
	call	SwPutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L57:
	neg	a5,a0
	slli	a4,a5,1
	srli	a0,a4,1
	beq	a4,zero,.L53
	addi	a1,a4,1
	j	.L51
.L53:
	li	a2,1
	mv	a1,a2
	li	a0,1
	call	SwPutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	SwPutVlcSE, .-SwPutVlcSE
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mPutBits error\033[0m\n"
	.text
	.align	1
	.type	HwPutBits, @function
HwPutBits:
	slli	a1,a1,8
	li	a4,8192
	ori	a1,a1,1
	addi	a3,a2,28
	addi	a4,a4,1808
	j	.L60
.L71:
	beq	a4,zero,.L61
.L60:
	lw	a5,0(a3)
	addi	a4,a4,-1
	andi	a5,a5,512
	beq	a5,zero,.L71
	beq	a4,zero,.L61
	sw	a0,32(a2)
	sw	a1,24(a2)
	ret
.L61:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L72
	ret
.L72:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,222
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	HwPutBits, .-HwPutBits
	.align	1
	.type	ref_recording_list0.part.0, @function
ref_recording_list0.part.0:
	addi	sp,sp,-32
	li	a5,4096
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	add	a5,a1,a5
	lw	s2,-1572(a5)
	mv	s1,a1
	mv	s3,a0
	beq	s2,zero,.L74
	lw	a5,512(a5)
	beq	a5,zero,.L75
	lw	s2,848(a1)
	remu	s2,s2,a5
	beq	s2,zero,.L116
.L75:
	li	a2,1
	mv	a3,s3
	mv	a0,a2
	li	a1,0
	call	SwPutBits.part.0
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L74:
	li	a4,12288
	add	a4,a1,a4
	lbu	a3,-2020(a4)
	beq	a3,zero,.L79
	lbu	a5,-1984(a4)
	beq	a5,zero,.L75
	lw	a3,848(a1)
	li	a5,2
	bgt	a3,a5,.L80
	lw	a3,-2012(a4)
	li	a5,1
	bleu	a3,a5,.L117
.L80:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	li	a2,1
	mv	a3,s3
	mv	a1,a2
	mv	a0,a2
	call	SwPutBits.part.0
	li	a5,12288
	add	a5,s1,a5
	lbu	a4,-2008(a5)
	beq	a4,zero,.L81
	lw	a3,-2016(a5)
	li	a2,1
	lw	a4,-1992(a5)
	lw	a1,-1988(a5)
	bleu	a3,a2,.L82
	bgtu	a4,a2,.L118
.L82:
	add	a1,a1,a4
	srli	a5,a1,1
	beq	a5,zero,.L96
.L87:
	srli	a5,a5,1
	addi	s2,s2,1
	bne	a5,zero,.L87
.L114:
	slli	a2,s2,1
	addi	a2,a2,1
.L90:
	mv	a3,s3
	li	a0,1
	call	SwPutBits.part.0
	mv	a3,s3
	li	a2,5
	li	a1,4
	li	a0,1
	call	SwPutBits.part.0
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L79:
	lw	a5,512(a5)
	beq	a5,zero,.L75
	lw	s2,848(a1)
	remu	s2,s2,a5
	bne	s2,zero,.L75
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a3,s3
	mv	a0,a2
	call	SwPutBits.part.0
	lw	a1,848(s1)
	srli	a5,a1,1
	beq	a5,zero,.L96
.L91:
	srli	a5,a5,1
	addi	s2,s2,1
	beq	a5,zero,.L114
	srli	a5,a5,1
	addi	s2,s2,1
	bne	a5,zero,.L91
	j	.L114
.L116:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a3,s3
	mv	a0,a2
	call	SwPutBits.part.0
	lw	a1,848(s1)
	srli	a5,a1,1
	beq	a5,zero,.L96
.L77:
	srli	a5,a5,1
	addi	s2,s2,1
	bne	a5,zero,.L77
	j	.L114
.L118:
	add	a1,a1,a2
	mul	a1,a1,a4
	srli	a5,a1,1
	beq	a5,zero,.L90
.L84:
	srli	a5,a5,1
	addi	s2,s2,1
	bne	a5,zero,.L84
	j	.L114
.L96:
	li	a2,1
	j	.L90
.L81:
	lw	a1,848(s1)
	srli	a5,a1,1
	beq	a5,zero,.L96
.L89:
	srli	a5,a5,1
	addi	s2,s2,1
	bne	a5,zero,.L89
	j	.L114
.L117:
	lw	a4,-2016(a4)
	bgtu	a4,a5,.L80
	j	.L75
	.size	ref_recording_list0.part.0, .-ref_recording_list0.part.0
	.align	1
	.globl	CheckRegValue_h264
	.type	CheckRegValue_h264, @function
CheckRegValue_h264:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a4,8192
	addi	a4,a4,1808
	j	.L121
.L126:
	beq	a4,zero,.L125
.L121:
	lw	a5,0(a1)
	addi	a4,a4,-1
	and	a5,a5,a0
	bne	a5,a2,.L126
	lw	ra,12(sp)
	lw	s0,8(sp)
	seqz	a4,a4
	neg	a0,a4
	addi	sp,sp,16
	jr	ra
.L125:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	CheckRegValue_h264, .-CheckRegValue_h264
	.align	1
	.globl	HwPutVlcSE
	.type	HwPutVlcSE, @function
HwPutVlcSE:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a5,a0
	mv	a2,a1
	slli	a0,a0,1
	ble	a5,zero,.L136
.L130:
	li	a4,0
.L131:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L131
	slli	a4,a4,1
	addi	a1,a4,1
	call	HwPutBits
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L136:
	neg	a0,a5
	slli	a4,a0,1
	srli	a5,a4,1
	beq	a4,zero,.L132
	addi	a0,a4,1
	j	.L130
.L132:
	li	a1,1
	mv	a0,a1
	call	HwPutBits
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	HwPutVlcSE, .-HwPutVlcSE
	.align	1
	.globl	HwRbspTrailingBits
	.type	HwRbspTrailingBits, @function
HwRbspTrailingBits:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	li	a1,1
	mv	s1,a0
	sw	zero,-24(s0)
	mv	a2,a0
	mv	a0,a1
	sw	zero,-20(s0)
	call	HwPutBits
	addi	a4,s1,28
.L138:
	lw	a5,0(a4)
	sw	a5,-24(s0)
	lw	a5,-24(s0)
	andi	a5,a5,512
	beq	a5,zero,.L138
	lw	a5,144(s1)
	li	a1,8
	mv	a2,s1
	sw	a5,-20(s0)
	lw	a5,-20(s0)
	li	a0,0
	andi	a5,a5,7
	sub	s1,a1,a5
	mv	a1,s1
	call	HwPutBits
	lw	a0,-20(s0)
	lw	ra,28(sp)
	lw	s0,24(sp)
	add	a0,a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	HwRbspTrailingBits, .-HwRbspTrailingBits
	.align	1
	.globl	PutVlcSE
	.type	PutVlcSE, @function
PutVlcSE:
	addi	sp,sp,-16
	mv	a5,a0
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a0,a1
	mv	a1,a5
	call	SwPutVlcSE
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	PutVlcSE, .-PutVlcSE
	.align	1
	.globl	rbspTrailingBits
	.type	rbspTrailingBits, @function
rbspTrailingBits:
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
	call	SwPutBits.part.0
	lw	s3,16(s1)
	li	a5,8
	andi	s2,s3,7
	sub	s2,a5,s2
	beq	s2,a5,.L145
	mv	a3,s1
	mv	a2,s2
	li	a1,0
	li	a0,1
	call	SwPutBits.part.0
	add	s3,s3,s2
.L145:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.size	rbspTrailingBits, .-rbspTrailingBits
	.align	1
	.globl	initVUI
	.type	initVUI, @function
initVUI:
	addi	sp,sp,-32
	sw	s3,12(sp)
	li	s3,4096
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	add	s3,a1,s3
	mv	s2,a1
	lbu	a1,420(s3)
	li	a2,1
	mv	a3,a0
	mv	s1,a0
	mv	a0,a2
	call	SwPutBits.part.0
	lbu	a5,420(s3)
	bne	a5,zero,.L206
.L149:
	li	s3,4096
	add	s3,s2,s3
	lbu	a1,428(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	SwPutBits.part.0
	lbu	a1,429(s3)
	li	a2,1
	mv	a3,s1
	mv	a0,a2
	call	SwPutBits.part.0
	lbu	a5,429(s3)
	bne	a5,zero,.L207
.L152:
	li	s3,4096
	add	s3,s2,s3
	lbu	a1,456(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	SwPutBits.part.0
	lbu	a1,457(s3)
	li	a2,1
	mv	a3,s1
	mv	a0,a2
	call	SwPutBits.part.0
	lbu	a5,457(s3)
	bne	a5,zero,.L208
.L162:
	li	s3,4096
	add	s3,s2,s3
	lbu	a1,472(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	SwPutBits.part.0
	lbu	a1,473(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	SwPutBits.part.0
	lbu	a1,474(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	SwPutBits.part.0
	lbu	a1,475(s3)
	li	a2,1
	mv	a3,s1
	mv	a0,a2
	call	SwPutBits.part.0
	lbu	a5,475(s3)
	beq	a5,zero,.L147
	lw	a4,484(s3)
	li	a5,1
	li	a3,513
	sw	a5,480(s3)
	sh	a3,476(s3)
	li	a5,8
	bltu	a4,a5,.L209
	li	a5,4096
	sw	a4,484(s3)
	add	a5,s2,a5
	lw	a3,488(a5)
	li	a4,7
	bltu	a3,a4,.L210
.L165:
	li	a4,4096
	sw	a3,488(a5)
	add	a5,s2,a4
	lw	a5,388(a5)
	li	a4,0
	ble	a5,zero,.L166
.L167:
	srai	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L167
.L166:
	li	s3,4096
	add	s3,s2,s3
	sw	a4,492(s3)
	lbu	a5,783(s2)
	li	a2,1
	mv	a1,a2
	sw	a5,496(s3)
	mv	a0,a2
	mv	a3,s1
	call	SwPutBits.part.0
	lbu	a1,477(s3)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L182
	li	a2,0
.L169:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L169
	slli	a2,a2,1
	addi	a2,a2,1
.L168:
	mv	a3,s1
	li	a0,1
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s2,a5
	lw	a1,480(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L183
	li	a2,0
.L171:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L171
	slli	a2,a2,1
	addi	a2,a2,1
.L170:
	mv	a3,s1
	li	a0,1
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s2,a5
	lw	a1,484(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L184
	li	a2,0
.L173:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L173
	slli	a2,a2,1
	addi	a2,a2,1
.L172:
	mv	a3,s1
	li	a0,1
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s2,a5
	lw	a1,488(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L185
	li	a2,0
.L175:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L175
	slli	a2,a2,1
	addi	a2,a2,1
.L174:
	mv	a3,s1
	li	a0,1
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s2,a5
	lw	a1,492(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L186
	li	a2,0
.L177:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L177
	slli	a2,a2,1
	addi	a2,a2,1
.L176:
	mv	a3,s1
	li	a0,1
	call	SwPutBits.part.0
	li	a5,4096
	add	s2,s2,a5
	lw	a1,496(s2)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L187
	li	a2,0
.L179:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L179
	slli	a2,a2,1
	addi	a2,a2,1
.L178:
	mv	a3,s1
	li	a0,1
	call	SwPutBits.part.0
.L147:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L210:
	mv	a3,a4
	li	a4,4096
	sw	a3,488(a5)
	add	a5,s2,a4
	lw	a5,388(a5)
	li	a4,0
	bgt	a5,zero,.L167
	j	.L166
.L209:
	mv	a4,a5
	li	a5,4096
	sw	a4,484(s3)
	add	a5,s2,a5
	lw	a3,488(a5)
	li	a4,7
	bgeu	a3,a4,.L165
	j	.L210
.L206:
	lbu	a1,422(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	SwPutBits.part.0
	lbu	a4,422(s3)
	li	a5,255
	bne	a4,a5,.L149
	lhu	a1,424(s3)
	mv	a3,s1
	li	a2,8
	srli	a1,a1,8
	li	a0,1
	call	SwPutBits.part.0
	lbu	a1,424(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	SwPutBits.part.0
	lhu	a1,426(s3)
	mv	a3,s1
	li	a2,8
	srli	a1,a1,8
	li	a0,1
	call	SwPutBits.part.0
	lbu	a1,426(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	SwPutBits.part.0
	j	.L149
.L208:
	lbu	a1,463(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	SwPutBits.part.0
	lhu	a1,462(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	SwPutBits.part.0
	lw	a1,460(s3)
	mv	a3,s1
	li	a2,8
	srli	a1,a1,8
	li	a0,1
	call	SwPutBits.part.0
	lbu	a1,460(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	SwPutBits.part.0
	lbu	a1,467(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	SwPutBits.part.0
	lhu	a1,466(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	SwPutBits.part.0
	lw	a1,464(s3)
	mv	a3,s1
	li	a2,8
	srli	a1,a1,8
	li	a0,1
	call	SwPutBits.part.0
	lbu	a1,464(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	SwPutBits.part.0
	lw	a1,468(s3)
	li	a2,1
	mv	a3,s1
	mv	a0,a2
	call	SwPutBits.part.0
	j	.L162
.L207:
	lw	a1,432(s3)
	mv	a3,s1
	li	a2,3
	li	a0,1
	call	SwPutBits.part.0
	lbu	a1,436(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	SwPutBits.part.0
	lw	a1,444(s3)
	li	a2,1
	mv	a3,s1
	snez	a1,a1
	mv	a0,a2
	call	SwPutBits.part.0
	lw	a1,444(s3)
	beq	a1,zero,.L152
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	SwPutBits.part.0
	lw	a1,444(s3)
	li	a5,10
	mv	a3,s1
	li	a2,8
	bgtu	a1,a5,.L154
	lla	a4,.L156
	slli	a5,a1,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L156:
	.word	.L154-.L156
	.word	.L158-.L156
	.word	.L154-.L156
	.word	.L154-.L156
	.word	.L160-.L156
	.word	.L159-.L156
	.word	.L158-.L156
	.word	.L158-.L156
	.word	.L154-.L156
	.word	.L157-.L156
	.word	.L155-.L156
	.text
.L182:
	li	a2,1
	j	.L168
.L187:
	li	a2,1
	j	.L178
.L186:
	li	a2,1
	j	.L176
.L185:
	li	a2,1
	j	.L174
.L184:
	li	a2,1
	j	.L172
.L183:
	li	a2,1
	j	.L170
.L158:
	li	a0,1
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s2,a5
	lw	a1,444(a5)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	SwPutBits.part.0
	j	.L152
.L154:
	li	a1,2
	li	a0,1
	call	SwPutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,2
	li	a0,1
	call	SwPutBits.part.0
	j	.L152
.L155:
	li	a1,17
	li	a0,1
	call	SwPutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,1
	call	SwPutBits.part.0
	j	.L152
.L157:
	li	a1,14
	li	a0,1
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s2,a5
	lbu	a1,436(a5)
	mv	a3,s1
	li	a2,8
	seqz	a1,a1
	addi	a1,a1,9
	li	a0,1
	call	SwPutBits.part.0
	j	.L152
.L159:
	li	a1,6
.L205:
	li	a0,1
	call	SwPutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,5
	li	a0,1
	call	SwPutBits.part.0
	j	.L152
.L160:
	li	a1,4
	j	.L205
	.size	initVUI, .-initVUI
	.align	1
	.globl	_InitSPS
	.type	_InitSPS, @function
_InitSPS:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	mv	s1,a1
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s2,a0
	sw	s4,8(sp)
	mv	a3,a0
	li	a1,0
	li	a0,0
	mv	s3,a2
	li	a2,8
	lw	s4,16(s2)
	call	SwPutBits.part.0
	mv	a3,s2
	li	a2,8
	li	a1,0
	li	a0,0
	call	SwPutBits.part.0
	mv	a3,s2
	li	a2,8
	li	a1,0
	li	a0,0
	call	SwPutBits.part.0
	mv	a3,s2
	li	a2,8
	li	a1,1
	li	a0,0
	call	SwPutBits.part.0
	mv	a3,s2
	li	a2,8
	li	a1,103
	li	a0,1
	call	SwPutBits.part.0
	lw	a1,772(s1)
	mv	a3,s2
	li	a2,8
	sb	a1,221(s1)
	li	a0,1
	andi	a1,a1,0xff
	call	SwPutBits.part.0
	mv	a3,s2
	li	a2,8
	li	a1,0
	li	a0,1
	call	SwPutBits.part.0
	lw	a1,776(s1)
	mv	a3,s2
	li	a2,8
	sb	a1,226(s1)
	li	a0,1
	andi	a1,a1,0xff
	call	SwPutBits.part.0
	li	a2,1
	mv	a3,s2
	mv	a1,a2
	mv	a0,a2
	call	SwPutBits.part.0
	lbu	a4,221(s1)
	li	a5,100
	beq	a4,a5,.L270
	lbu	a5,780(s1)
	addi	a1,a5,-3
	sb	a5,227(s1)
	srli	a5,a1,1
	beq	a5,zero,.L245
.L276:
	li	a2,0
.L214:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L214
	slli	a2,a2,1
	addi	a2,a2,1
.L213:
	mv	a3,s2
	li	a0,1
	call	SwPutBits.part.0
	lbu	a5,804(s1)
	addi	a1,a5,1
	sb	a5,228(s1)
	srli	a5,a1,1
	beq	a5,zero,.L246
	li	a2,0
.L216:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L216
	slli	a2,a2,1
	addi	a2,a2,1
.L215:
	mv	a3,s2
	li	a0,1
	call	SwPutBits.part.0
	lbu	a5,228(s1)
	beq	a5,zero,.L271
.L217:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1580(a5)
	lbu	a4,783(s1)
	bne	a5,zero,.L220
	addi	a1,a4,1
	sb	a4,230(s1)
	srli	a5,a1,1
	beq	a5,zero,.L248
	li	a4,0
.L222:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L222
	slli	a4,a4,1
	addi	a2,a4,1
	mv	a3,s2
	li	a0,1
	call	SwPutBits.part.0
	li	a5,12288
	add	a5,s1,a5
	lbu	a5,-2020(a5)
	beq	a5,zero,.L272
.L249:
	li	a1,1
	mv	a5,a1
	j	.L225
.L220:
	srli	a5,a4,1
	sb	a4,230(s1)
	addi	a5,a5,1
	addi	a1,a4,2
	li	a2,0
.L224:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L224
	slli	a2,a2,1
	addi	a2,a2,1
.L269:
	mv	a3,s2
	li	a0,1
	call	SwPutBits.part.0
	li	a5,12288
	add	a5,s1,a5
	lbu	a5,-2020(a5)
	bne	a5,zero,.L249
.L272:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,388(a5)
	snez	a5,a5
	mv	a1,a5
.L225:
	li	a2,1
	sb	a5,231(s1)
	mv	a0,a2
	mv	a3,s2
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s1,a5
	lw	a1,-1660(a5)
	sw	a1,236(s1)
	srli	a5,a1,1
	beq	a5,zero,.L250
	li	a4,0
.L227:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L227
	slli	a2,a4,1
	addi	a2,a2,1
.L226:
	mv	a3,s2
	li	a0,1
	call	SwPutBits.part.0
	li	a4,4096
	add	a4,s1,a4
	lw	a5,-1656(a4)
	lw	a4,-1580(a4)
	sw	a5,244(s1)
	srli	a1,a5,1
	bne	a4,zero,.L228
	sw	a5,232(s1)
	beq	a1,zero,.L251
.L230:
	srli	a1,a1,1
	addi	a4,a4,1
	bne	a1,zero,.L230
	slli	a4,a4,1
	addi	a2,a4,1
.L229:
	mv	a1,a5
	mv	a3,s2
	li	a0,1
	call	SwPutBits.part.0
	li	a2,1
	sb	a2,240(s1)
	mv	a3,s2
	mv	a1,a2
	mv	a0,a2
	call	SwPutBits.part.0
	j	.L231
.L228:
	sw	a1,232(s1)
	srli	a5,a5,2
	beq	a5,zero,.L252
	li	a4,0
.L233:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L233
	slli	a4,a4,1
	addi	a2,a4,1
.L232:
	mv	a3,s2
	li	a0,1
	call	SwPutBits.part.0
	li	a2,1
	mv	a0,a2
	mv	a3,s2
	li	a1,0
	sb	zero,240(s1)
	call	SwPutBits.part.0
	li	a2,1
	sb	zero,248(s1)
	mv	a3,s2
	mv	a0,a2
	li	a1,0
	call	SwPutBits.part.0
.L231:
	lbu	a1,221(s1)
	li	a2,1
	mv	a0,a2
	addi	a1,a1,-66
	snez	a1,a1
	mv	a3,s2
	sb	a1,249(s1)
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-1684(a5)
	lw	a4,-1808(a5)
	li	a2,1
	bne	a3,a4,.L234
	lw	a4,-1680(a5)
	lw	a5,-1804(a5)
	beq	a4,a5,.L273
.L234:
	mv	a1,a2
	mv	a0,a2
	mv	a3,s2
	call	SwPutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a3,s2
	mv	a0,a2
	call	SwPutBits.part.0
	li	a4,4096
	add	a4,s1,a4
	lw	a5,-1684(a4)
	lw	a4,-1808(a4)
	sub	a5,a5,a4
	srli	a1,a5,1
	addi	a1,a1,1
	sw	a5,252(s1)
	srli	a5,a1,1
	beq	a5,zero,.L253
	li	a2,0
.L237:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L237
	slli	a2,a2,1
	addi	a2,a2,1
.L236:
	mv	a3,s2
	li	a0,1
	call	SwPutBits.part.0
	li	a2,1
	mv	a3,s2
	mv	a1,a2
	mv	a0,a2
	call	SwPutBits.part.0
	li	a4,4096
	add	a4,s1,a4
	lw	a5,-1680(a4)
	lw	a3,-1804(a4)
	lbu	a4,240(s1)
	li	a1,2
	sub	a5,a5,a3
	sub	a1,a1,a4
	srl	a1,a5,a1
	addi	a1,a1,1
	sw	a5,256(s1)
	srli	a5,a1,1
	beq	a5,zero,.L254
	li	a2,0
.L239:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L239
	slli	a2,a2,1
	addi	a2,a2,1
.L238:
	mv	a3,s2
	li	a0,1
	call	SwPutBits.part.0
.L235:
	lw	a3,200(s1)
	li	a5,4096
	add	a5,s1,a5
	li	a4,2
	lw	a1,416(a5)
	beq	a3,a4,.L274
.L241:
	li	a2,1
	mv	a0,a2
	mv	a3,s2
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s1,a5
	lw	a5,416(a5)
	bne	a5,zero,.L275
.L243:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s2
	call	SwPutBits.part.0
	lw	s1,16(s2)
	li	a5,8
	andi	s3,s1,7
	sub	s3,a5,s3
	beq	s3,a5,.L244
	mv	a3,s2
	mv	a2,s3
	li	a1,0
	li	a0,1
	call	SwPutBits.part.0
	add	s1,s1,s3
.L244:
	lw	ra,28(sp)
	lw	s0,24(sp)
	sub	a0,s1,s4
	lw	s2,16(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	srai	a0,a0,3
	addi	sp,sp,32
	jr	ra
.L274:
	bne	a1,zero,.L241
	li	a1,1
	li	a4,5
	sw	a1,416(a5)
	sb	a1,429(a5)
	sw	a4,432(a5)
	j	.L241
.L275:
	mv	a2,s3
	mv	a1,s1
	mv	a0,s2
	call	initVUI
	j	.L243
.L271:
	lbu	a5,781(s1)
	addi	a1,a5,-3
	sb	a5,229(s1)
	srli	a5,a1,1
	beq	a5,zero,.L247
	li	a4,0
.L219:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L219
	slli	a4,a4,1
	addi	a2,a4,1
.L218:
	mv	a3,s2
	li	a0,1
	call	SwPutBits.part.0
	j	.L217
.L270:
	mv	a3,s2
	li	a2,3
	li	a1,2
	li	a0,1
	call	SwPutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s2
	call	SwPutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s2
	call	SwPutBits.part.0
	li	a2,1
	mv	a0,a2
	mv	a3,s2
	li	a1,0
	call	SwPutBits.part.0
	li	a2,1
	li	a1,0
	mv	a3,s2
	mv	a0,a2
	call	SwPutBits.part.0
	lbu	a5,780(s1)
	addi	a1,a5,-3
	sb	a5,227(s1)
	srli	a5,a1,1
	bne	a5,zero,.L276
.L245:
	li	a2,1
	j	.L213
.L252:
	li	a2,1
	j	.L232
.L248:
	li	a2,1
	j	.L269
.L251:
	li	a2,1
	j	.L229
.L246:
	li	a2,1
	j	.L215
.L250:
	li	a2,1
	j	.L226
.L273:
	mv	a0,a2
	mv	a3,s2
	li	a1,0
	call	SwPutBits.part.0
	j	.L235
.L253:
	li	a2,1
	j	.L236
.L254:
	li	a2,1
	j	.L238
.L247:
	li	a2,1
	j	.L218
	.size	_InitSPS, .-_InitSPS
	.align	1
	.globl	_InitPPS
	.type	_InitPPS, @function
_InitPPS:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	mv	s1,a0
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s2,a1
	sw	s4,8(sp)
	mv	a3,a0
	li	a2,8
	li	a1,0
	li	a0,0
	lw	s3,16(s1)
	call	SwPutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	call	SwPutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	call	SwPutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,1
	li	a0,0
	call	SwPutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,104
	li	a0,1
	call	SwPutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	sb	zero,508(s2)
	call	SwPutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	sb	zero,509(s2)
	call	SwPutBits.part.0
	lbu	a1,782(s2)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	sb	a1,510(s2)
	call	SwPutBits.part.0
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,511(s2)
	call	SwPutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a3,s1
	mv	a0,a2
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s2,a5
	lw	a5,-1580(a5)
	lbu	a1,825(s2)
	bne	a5,zero,.L278
	sb	a1,512(s2)
	srli	a5,a1,1
	beq	a5,zero,.L293
	li	a2,0
.L280:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L280
.L301:
	slli	a2,a2,1
	addi	a2,a2,1
.L282:
	mv	a3,s1
	li	a0,1
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s2,a5
	lw	a5,-1580(a5)
	lbu	a1,826(s2)
	bne	a5,zero,.L284
	sb	a1,513(s2)
	srli	a5,a1,1
	beq	a5,zero,.L295
	li	a2,0
.L286:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L286
.L302:
	slli	a2,a2,1
	addi	a2,a2,1
.L288:
	mv	a3,s1
	li	a0,1
	call	SwPutBits.part.0
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,514(s2)
	call	SwPutBits.part.0
	mv	a3,s1
	li	a2,2
	li	a1,0
	li	a0,1
	sb	zero,515(s2)
	call	SwPutBits.part.0
	li	a5,26
	li	a2,1
	sb	a5,516(s2)
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	SwPutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	SwPutBits.part.0
	lw	a0,788(s2)
	mv	a1,s1
	li	s4,1
	sw	a0,520(s2)
	call	SwPutVlcSE
	mv	a3,s1
	mv	a2,s4
	mv	a1,s4
	mv	a0,s4
	sb	s4,525(s2)
	call	SwPutBits.part.0
	lbu	a1,792(s2)
	mv	a3,s1
	mv	a2,s4
	sb	a1,526(s2)
	mv	a0,s4
	call	SwPutBits.part.0
	li	a1,0
	sb	zero,527(s2)
	mv	a3,s1
	mv	a2,s4
	mv	a0,s4
	call	SwPutBits.part.0
	lbu	a1,784(s2)
	lbu	a4,221(s2)
	li	a5,100
	sb	a1,528(s2)
	beq	a4,a5,.L303
.L290:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	SwPutBits.part.0
	lw	s2,16(s1)
	li	a5,8
	andi	s4,s2,7
	sub	s4,a5,s4
	beq	s4,a5,.L291
	mv	a3,s1
	mv	a2,s4
	li	a1,0
	li	a0,1
	call	SwPutBits.part.0
	add	s2,s2,s4
.L291:
	lw	ra,28(sp)
	lw	s0,24(sp)
	sub	a0,s2,s3
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	srai	a0,a0,3
	addi	sp,sp,32
	jr	ra
.L278:
	addi	a1,a1,1
	slli	a1,a1,1
	andi	a1,a1,0xff
	sb	a1,512(s2)
	srli	a5,a1,1
	beq	a1,zero,.L293
	li	a2,0
.L283:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L283
	j	.L301
.L284:
	addi	a1,a1,1
	slli	a1,a1,1
	andi	a1,a1,0xff
	sb	a1,513(s2)
	srli	a5,a1,1
	beq	a1,zero,.L295
	li	a2,0
.L289:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L289
	j	.L302
.L303:
	mv	a3,s1
	mv	a2,s4
	mv	a0,s4
	call	SwPutBits.part.0
	mv	a0,s4
	sb	zero,529(s2)
	mv	a3,s1
	mv	a2,s4
	li	a1,0
	call	SwPutBits.part.0
	lw	a0,520(s2)
	mv	a1,s1
	sb	a0,524(s2)
	andi	a0,a0,0xff
	call	SwPutVlcSE
	j	.L290
.L293:
	li	a2,1
	j	.L282
.L295:
	li	a2,1
	j	.L288
	.size	_InitPPS, .-_InitPPS
	.align	1
	.globl	ref_recording_list0
	.type	ref_recording_list0, @function
ref_recording_list0:
	addi	sp,sp,-16
	li	a5,12288
	sw	s0,8(sp)
	sw	ra,12(sp)
	add	a5,a1,a5
	addi	s0,sp,16
	lw	a4,-2032(a5)
	li	a5,3
	beq	a4,a5,.L308
	call	ref_recording_list0.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L308:
	li	a2,1
	mv	a3,a0
	li	a1,0
	mv	a0,a2
	call	SwPutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	ref_recording_list0, .-ref_recording_list0
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"pEnc->frameCount:%d,pEnc->virtual_period:%d\n"
	.align	2
.LC7:
	.string	"PutVlcUE MARKING_ST_REF_TO_LT:%d\n"
	.align	2
.LC8:
	.string	"PutVlcUE difference_of_pic_num_minus1:%d\n"
	.align	2
.LC9:
	.string	"PutVlcUE ADAPTIVE_MARKING_MODE_TYPE_EOF:%d\n"
	.align	2
.LC10:
	.string	"PutBits adaptive_ref_pic_marking_mode_flag:%d\n"
	.text
	.align	1
	.globl	adaptive_ref_pic_marking_mode
	.type	adaptive_ref_pic_marking_mode, @function
adaptive_ref_pic_marking_mode:
	addi	sp,sp,-32
	sw	s2,16(sp)
	li	s2,4096
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	add	s2,a1,s2
	lw	a5,-1572(s2)
	mv	s1,a1
	mv	s3,a0
	beq	a5,zero,.L310
	sw	s4,8(sp)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L343
.L311:
	lw	a5,796(s1)
	lw	a4,848(s1)
	li	a2,1
	addi	a5,a5,2
	blt	a4,a5,.L312
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	mv	a3,s3
	li	a2,3
	li	a1,2
	li	a0,1
	call	SwPutBits.part.0
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L344
.L313:
	li	a5,12288
	add	a5,s1,a5
	lw	a3,-2032(a5)
	li	a4,3
	beq	a3,a4,.L345
	li	a5,4096
	add	a5,s1,a5
	lw	s2,512(a5)
	beq	s2,zero,.L332
	lw	a5,848(s1)
	remu	s2,a5,s2
	seqz	s2,s2
	addi	a1,s2,1
.L316:
	srli	a5,a1,1
	beq	a5,zero,.L333
	li	a2,0
.L319:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L319
.L317:
	slli	a2,a2,1
	addi	a2,a2,1
.L318:
	mv	a3,s3
	li	a0,1
	call	SwPutBits.part.0
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L346
.L320:
	li	a2,1
	mv	a3,s3
	mv	a1,a2
	mv	a0,a2
	call	SwPutBits.part.0
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L347
.L340:
	lw	s4,8(sp)
.L309:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L310:
	li	a5,12288
	add	a5,a1,a5
	lbu	a4,-2020(a5)
	beq	a4,zero,.L324
	lbu	a3,-2008(a5)
	lbu	a4,-1983(a5)
	beq	a3,zero,.L325
	beq	a4,zero,.L326
	lw	a3,848(a1)
	li	a4,1
	beq	a3,a4,.L327
	lw	a3,-1988(a5)
	bne	a3,a4,.L328
	lw	a4,-1992(a5)
	lw	a5,-2016(a5)
	beq	a4,a5,.L327
.L328:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	mv	a3,s3
	li	a2,3
	li	a1,2
	li	a0,1
	call	SwPutBits.part.0
	li	a2,1
	mv	a3,s3
	mv	a1,a2
.L342:
	li	a0,1
	call	SwPutBits.part.0
	li	a2,1
	mv	a3,s3
	mv	a1,a2
	mv	a0,a2
	call	SwPutBits.part.0
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L324:
	lw	a5,512(s2)
	beq	a5,zero,.L327
	sw	s4,8(sp)
	lw	a5,848(a1)
	li	s4,1
	bgt	a5,s4,.L348
	lw	s4,8(sp)
.L327:
	li	a2,1
	mv	a3,s3
	mv	a0,a2
	li	a1,0
	call	SwPutBits.part.0
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L312:
	mv	a3,s3
	mv	a0,a2
	li	a1,0
	call	SwPutBits.part.0
	lw	a4,0(s4)
	li	a5,2
	bgtu	a4,a5,.L340
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,961
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a1,0
	lla	a0,.LC10
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s4,8(sp)
	j	.L309
.L325:
	lw	a5,848(a1)
	beq	a4,zero,.L330
	li	a4,1
	bne	a5,a4,.L328
	j	.L327
.L345:
	lw	a1,-2024(a5)
	lbu	a4,-2004(a5)
	addi	s2,a1,-1
	bne	a4,zero,.L316
	beq	a1,zero,.L331
	lw	s2,848(s1)
	addi	s2,s2,1
	remu	s2,s2,a1
	snez	s2,s2
	addi	a1,s2,1
	j	.L316
.L332:
	li	a2,1
	mv	a1,a2
	j	.L318
.L348:
	mv	a3,a0
	mv	a2,s4
	mv	a1,s4
	mv	a0,s4
	call	SwPutBits.part.0
	mv	a0,s4
	mv	a3,s3
	li	a2,3
	li	a1,2
	call	SwPutBits.part.0
	lw	a5,512(s2)
	lw	a1,848(s1)
	mv	a0,s4
	mv	a3,s3
	remu	a1,a1,a5
	seqz	a1,a1
	slli	a2,a1,1
	add	a2,a2,s4
	add	a1,a1,s4
	call	SwPutBits.part.0
	mv	a2,s4
	mv	a1,s4
	mv	a0,s4
	mv	a3,s3
	call	SwPutBits.part.0
	lw	s4,8(sp)
	j	.L309
.L326:
	lw	a4,-1992(a5)
	li	a3,1
	bne	a4,a3,.L329
	lw	a5,-2012(a5)
	beq	a5,a4,.L327
.L329:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	mv	a3,s3
	li	a2,3
	li	a1,2
	li	a0,1
	call	SwPutBits.part.0
	mv	a3,s3
	li	a2,3
	li	a1,2
	j	.L342
.L330:
	li	a4,2
	bne	a5,a4,.L329
	j	.L327
.L331:
	li	s2,1
	mv	a2,s2
	li	a1,2
	j	.L317
.L333:
	li	a2,1
	j	.L318
.L344:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,925
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a1,1
	lla	a0,.LC7
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L313
.L343:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,876
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,512(s2)
	lw	a1,848(s1)
	lla	a0,.LC6
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L311
.L347:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,953
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a1,0
	lla	a0,.LC9
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s4,8(sp)
	j	.L309
.L346:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,948
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s2
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L320
	.size	adaptive_ref_pic_marking_mode, .-adaptive_ref_pic_marking_mode
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"nCurQp = %d, nRtSliceQp = %d, sliceQp = %d, idx = %d"
	.text
	.align	1
	.globl	SliceHeader
	.type	SliceHeader, @function
SliceHeader:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	addi	s0,sp,48
	mv	s1,a1
	lw	a1,820(a1)
	li	a4,4096
	add	a4,s1,a4
	li	a5,1
	lw	s7,88(a4)
	lw	s4,848(s1)
	mv	s3,a0
	mv	s5,a2
	mv	s6,a3
	beq	a1,a5,.L354
	lw	a3,388(a4)
	li	a4,8
	bgtu	a3,a4,.L352
	li	a4,276
	srl	a4,a4,a3
	andi	a4,a4,1
	beq	a4,zero,.L352
	andi	a5,s4,1
	xori	a5,a5,1
.L352:
	sgt	a4,s7,zero
	or	a5,a5,a4
	li	a4,4096
	sb	a5,824(s1)
	add	a5,s1,a4
	lw	a5,512(a5)
	li	a4,1
	bleu	a5,a4,.L353
	remu	a4,s4,a5
	addi	a5,a5,-1
	beq	a4,a5,.L480
.L353:
	li	a5,12288
	add	a5,s1,a5
	lbu	a4,-2020(a5)
	bne	a4,zero,.L481
.L351:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-1572(a5)
	li	a4,1
	beq	a3,zero,.L355
	ble	s4,a4,.L355
	lw	a5,512(a5)
	li	a4,2
	bne	a5,zero,.L482
.L355:
	li	s2,1
	sb	a4,825(s1)
	mv	a3,s3
	li	a2,8
	li	a1,0
	li	a0,0
	sb	s2,826(s1)
	call	SwPutBits.part.0
	mv	a3,s3
	li	a2,8
	li	a1,0
	li	a0,0
	call	SwPutBits.part.0
	mv	a3,s3
	li	a2,8
	li	a1,0
	li	a0,0
	call	SwPutBits.part.0
	mv	a3,s3
	mv	a1,s2
	li	a2,8
	li	a0,0
	call	SwPutBits.part.0
	lw	a4,820(s1)
	li	a5,18
	beq	a4,a5,.L483
	lbu	a5,824(s1)
	bne	a5,zero,.L484
	mv	a3,s3
	li	a2,8
	mv	a1,s2
	mv	a0,s2
	call	SwPutBits.part.0
.L357:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	lbu	a1,816(s1)
	li	a2,0
	srli	s2,a1,1
	addi	s2,s2,3
	addi	a1,a1,6
.L359:
	srli	s2,s2,1
	addi	a2,a2,1
	bne	s2,zero,.L359
	slli	a2,a2,1
	addi	a2,a2,1
	mv	a3,s3
	li	a0,1
	call	SwPutBits.part.0
	lbu	a1,508(s1)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L418
	li	a4,0
.L361:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L361
	slli	a4,a4,1
	addi	a2,a4,1
.L360:
	mv	a3,s3
	li	a0,1
	call	SwPutBits.part.0
	lbu	a2,227(s1)
	beq	a2,zero,.L362
	lw	a1,836(s1)
	mv	a3,s3
	li	a0,1
	call	SwPutBits.part.0
.L362:
	lbu	a5,240(s1)
	beq	a5,zero,.L485
	lw	a4,820(s1)
	li	a5,18
	beq	a4,a5,.L372
.L366:
	lbu	a5,228(s1)
	bne	a5,zero,.L368
	li	a5,1
	beq	s5,a5,.L374
	li	a5,2
	beq	s5,a5,.L376
.L374:
	lbu	a2,229(s1)
	lw	a5,828(s1)
	li	a0,1
.L476:
	sll	a1,a0,a2
	addi	a1,a1,-1
	and	a1,a1,a5
	sw	a1,800(s1)
	beq	a2,zero,.L368
	mv	a3,s3
	call	SwPutBits.part.0
.L368:
	lbu	s8,816(s1)
	li	a5,1
	beq	s8,a5,.L486
.L377:
	li	a5,2
	beq	s8,a5,.L378
	lbu	s5,825(s1)
	lbu	a5,512(s1)
	sub	s5,s5,a5
	snez	s5,s5
.L379:
	li	a2,1
	mv	a0,a2
	mv	a3,s3
	mv	a1,s5
	call	SwPutBits.part.0
	bne	s5,zero,.L487
.L380:
	lbu	s5,816(s1)
	li	a5,1
	beq	s5,a5,.L488
.L383:
	bne	s5,zero,.L378
	li	s5,4096
	add	s5,s1,s5
	lw	a5,388(s5)
	li	a4,7
	sub	s4,s4,s7
	ble	a5,a4,.L386
	and	a5,s4,a4
	beq	a5,zero,.L489
.L387:
	andi	a5,s4,3
	beq	a5,zero,.L490
.L392:
	andi	s4,s4,1
	bne	s4,zero,.L396
	li	a5,4096
	add	a5,s1,a5
	lw	a5,88(a5)
	ble	a5,zero,.L396
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a3,s3
	mv	a0,a2
	call	SwPutBits.part.0
	mv	a3,s3
	li	a2,3
	li	a1,2
.L474:
	li	a0,1
	call	SwPutBits.part.0
	mv	a3,s3
	li	a2,5
	li	a1,4
	li	a0,1
	call	SwPutBits.part.0
.L378:
	lbu	a5,824(s1)
	beq	a5,zero,.L398
	lw	a4,820(s1)
	li	a5,18
	beq	a4,a5,.L491
	mv	a2,s6
	mv	a1,s1
	mv	a0,s3
	call	adaptive_ref_pic_marking_mode
.L398:
	lbu	a5,510(s1)
	beq	a5,zero,.L400
	lbu	a4,816(s1)
	li	a5,2
	beq	a4,a5,.L400
	lbu	a1,805(s1)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L423
	li	a4,0
.L402:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L402
	slli	a4,a4,1
	addi	a2,a4,1
.L401:
	mv	a3,s3
	li	a0,1
	call	SwPutBits.part.0
.L400:
	lw	a5,52(s1)
	lbu	s4,516(s1)
	bne	a5,zero,.L475
	lw	a5,1432(s1)
.L475:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sub	s4,a5,s4
	li	a5,2
	bleu	a4,a5,.L492
.L405:
	mv	a0,s4
	mv	a1,s3
	call	SwPutVlcSE
	lbu	a5,525(s1)
	bne	a5,zero,.L493
.L349:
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
.L484:
	mv	a0,s2
	mv	a3,s3
	li	a2,8
	li	a1,65
	call	SwPutBits.part.0
	j	.L357
.L481:
	lbu	a4,-1983(a5)
	beq	a4,zero,.L351
	lw	a4,-1988(a5)
	lw	a5,-2012(a5)
	bne	a4,a5,.L351
.L354:
	sb	zero,824(s1)
	j	.L351
.L488:
	mv	a2,s5
	mv	a0,s5
	mv	a3,s3
	li	a1,0
	call	SwPutBits.part.0
	mv	a2,s5
	mv	a0,s5
	mv	a3,s3
	li	a1,0
	call	SwPutBits.part.0
	lbu	s5,816(s1)
	j	.L383
.L386:
	li	a4,3
	bgt	a5,a4,.L387
	li	a4,1
	bgt	a5,a4,.L392
.L396:
	li	a5,12288
	add	a5,s1,a5
	lw	a4,-2032(a5)
	li	a5,3
	beq	a4,a5,.L494
	mv	a1,s1
	mv	a0,s3
	call	ref_recording_list0.part.0
	j	.L378
.L485:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	li	a2,1
	beq	s5,a2,.L495
	li	a5,2
	beq	s5,a5,.L496
.L479:
	lw	a4,820(s1)
	li	a5,18
	beq	a4,a5,.L372
	lbu	a5,228(s1)
	beq	a5,zero,.L374
	lbu	s8,816(s1)
	li	a5,1
	bne	s8,a5,.L377
.L486:
	mv	a3,s3
	mv	a2,s8
	li	a1,0
	mv	a0,s8
	call	SwPutBits.part.0
	lbu	a5,816(s1)
	li	a4,2
	beq	a5,a4,.L378
	lbu	s5,825(s1)
	lbu	a4,512(s1)
	sub	s5,s5,a4
	snez	s5,s5
	bne	a5,s8,.L379
	lbu	a5,826(s1)
	lbu	a4,513(s1)
	li	a2,1
	mv	a0,a2
	sub	a5,a5,a4
	snez	a5,a5
	or	s5,s5,a5
	mv	a3,s3
	mv	a1,s5
	call	SwPutBits.part.0
	beq	s5,zero,.L380
.L487:
	lbu	a1,825(s1)
	srli	a5,a1,1
	beq	a5,zero,.L419
	li	a4,0
.L382:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L382
	slli	a4,a4,1
	addi	a2,a4,1
.L381:
	mv	a3,s3
	li	a0,1
	call	SwPutBits.part.0
	lbu	s5,816(s1)
	li	a5,1
	bne	s5,a5,.L383
	lbu	a1,826(s1)
	srli	a4,a1,1
	beq	a4,zero,.L420
	li	a5,0
.L385:
	srli	a4,a4,1
	addi	a5,a5,1
	bne	a4,zero,.L385
	slli	a5,a5,1
	addi	a2,a5,1
.L384:
	mv	a3,s3
	li	a0,1
	call	SwPutBits.part.0
	j	.L380
.L493:
	lbu	a1,806(s1)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L424
.L409:
	srli	a5,a5,1
	addi	s2,s2,1
	bne	a5,zero,.L409
	slli	a2,s2,1
	addi	a2,a2,1
.L408:
	mv	a3,s3
	li	a0,1
	call	SwPutBits.part.0
	lbu	a4,806(s1)
	li	a5,1
	beq	a4,a5,.L349
	lw	a0,808(s1)
	mv	a1,s3
	call	SwPutVlcSE
	lw	a0,812(s1)
	mv	a1,s3
	call	SwPutVlcSE
	j	.L349
.L483:
	mv	a0,s2
	mv	a3,s3
	li	a2,8
	li	a1,101
	call	SwPutBits.part.0
	j	.L357
.L496:
	mv	a3,s3
	mv	a1,a2
	mv	a0,a2
	call	SwPutBits.part.0
	lw	a4,820(s1)
	li	a5,18
	bne	a4,a5,.L497
.L372:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	j	.L366
.L482:
	remu	a5,s4,a5
	snez	a4,a5
	addi	a4,a4,1
	j	.L355
.L480:
	li	a5,12288
	sb	zero,824(s1)
	add	a5,s1,a5
	lbu	a4,-2020(a5)
	beq	a4,zero,.L351
	j	.L481
.L494:
	li	a2,1
	mv	a0,a2
	mv	a3,s3
	li	a1,0
	call	SwPutBits.part.0
	j	.L378
.L497:
	lbu	a5,228(s1)
	bne	a5,zero,.L368
.L376:
	lbu	a2,229(s1)
	lw	a5,832(s1)
	li	a0,1
	j	.L476
.L489:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	li	a2,1
	mv	a3,s3
	mv	a1,a2
	mv	a0,a2
	call	SwPutBits.part.0
	lw	a5,88(s5)
	li	a4,4
	bgt	a5,a4,.L498
.L388:
	addi	a1,a5,4
	srli	a5,a1,1
	beq	a5,zero,.L422
	li	a4,0
.L390:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L390
.L477:
	slli	a4,a4,1
	addi	a2,a4,1
	mv	a3,s3
	j	.L474
.L490:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s3
	call	SwPutBits.part.0
	li	a2,1
	mv	a3,s3
	mv	a1,a2
	mv	a0,a2
	call	SwPutBits.part.0
	li	a5,4096
	add	a5,s1,a5
	lw	a5,88(a5)
	li	a4,2
	bgt	a5,a4,.L499
.L393:
	addi	a1,a5,2
	srli	a5,a1,1
	beq	a5,zero,.L422
	li	a4,0
.L395:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L395
	j	.L477
.L491:
	li	a2,1
	mv	a0,a2
	mv	a3,s3
	li	a1,0
	call	SwPutBits.part.0
	li	a2,1
	mv	a3,s3
	mv	a0,a2
	li	a1,0
	call	SwPutBits.part.0
	j	.L398
.L418:
	li	a2,1
	j	.L360
.L495:
	mv	a3,s3
	mv	a2,s5
	li	a1,0
	mv	a0,s5
	call	SwPutBits.part.0
	j	.L479
.L498:
	mv	a5,a4
	j	.L388
.L499:
	mv	a5,a4
	j	.L393
.L419:
	li	a2,1
	j	.L381
.L424:
	li	a2,1
	j	.L408
.L423:
	li	a2,1
	j	.L401
.L422:
	li	a2,1
	mv	a3,s3
	j	.L474
.L420:
	mv	a2,s5
	j	.L384
.L492:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1288
	lla	a3,.LANCHOR0+64
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a4,852(s1)
	lw	a3,1432(s1)
	lw	a2,52(s1)
	mv	a1,s4
	lla	a0,.LC11
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L405
	.size	SliceHeader, .-SliceHeader
	.align	1
	.globl	HwSliceHeader
	.type	HwSliceHeader, @function
HwSliceHeader:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a4,4096
	add	a4,a0,a4
	lw	a5,836(a0)
	lbu	a3,-1565(a4)
	andi	a5,a5,15
	andi	a3,a3,64
	ori	a5,a5,32
	or	a5,a5,a3
	sb	a5,-1565(a4)
	lw	a5,820(a0)
	li	a4,18
	beq	a5,a4,.L506
	beq	a5,zero,.L507
	li	a5,0
	li	a6,0
.L501:
	lbu	a4,804(a0)
	sb	a5,824(a0)
	lbu	a5,781(a0)
	beq	a4,zero,.L502
.L509:
	lw	a3,800(a0)
.L503:
	li	a4,4096
	add	a4,a0,a4
	lbu	a1,-1557(a4)
	lw	a2,840(a0)
	addi	a5,a5,-4
	andi	a5,a5,7
	slli	a0,a6,3
	or	a5,a5,a0
	andi	a1,a1,-32
	srai	a2,a2,4
	or	a5,a5,a1
	sb	a3,-1558(a4)
	sb	a2,-1559(a4)
	sb	a5,-1557(a4)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L507:
	lbu	a4,804(a0)
	li	a5,2
	sb	a5,824(a0)
	mv	a6,a5
	lbu	a5,781(a0)
	bne	a4,zero,.L509
.L502:
	li	a4,1
	sll	a3,a4,a5
	addi	a3,a3,-1
	beq	a1,a4,.L505
	li	a4,2
	beq	a1,a4,.L510
.L505:
	lw	a4,828(a0)
	and	a3,a3,a4
	sw	a3,800(a0)
	j	.L503
.L506:
	li	a5,3
	mv	a6,a5
	j	.L501
.L510:
	lw	a4,832(a0)
	and	a3,a3,a4
	sw	a3,800(a0)
	j	.L503
	.size	HwSliceHeader, .-HwSliceHeader
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: SeiData[%d] is NULL!\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: SeiData[%d] nlength:%d, pBuffer:%p\n"
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: sei_type (%d) is not support, now is changed to be 5!\n"
	.text
	.align	1
	.globl	_H264EncSei
	.type	_H264EncSei, @function
_H264EncSei:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a1,zero,.L525
	sw	s1,4(sp)
	lw	a6,8(a1)
	mv	s1,a1
	bne	a6,zero,.L526
.L514:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L527
	lw	s1,4(sp)
.L513:
	li	a0,0
.L511:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L526:
	lw	a5,0(a1)
	beq	a5,zero,.L514
	sw	s2,0(sp)
	lw	a5,92(a0)
	mv	s2,a0
	beq	a5,zero,.L528
.L517:
	lw	a5,12(s1)
	li	a4,5
	beq	a5,a4,.L529
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	bleu	a3,a4,.L530
.L519:
	li	a5,5
	mv	a0,s2
	sw	a5,12(s1)
	mv	a1,s1
	call	_H264EncSeiType5
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L525:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bgtu	a4,a5,.L513
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1411
	mv	a5,a2
	lla	a3,.LANCHOR0+76
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	j	.L513
.L528:
	li	a4,4096
	add	a4,a0,a4
	lw	a5,-964(a4)
	sw	a5,84(a0)
	lw	a4,-960(a4)
	add	a5,a5,a3
	sw	a5,92(a0)
	sw	a4,88(a0)
	sw	a5,96(a0)
	sw	zero,104(a0)
	sw	zero,100(a0)
	j	.L517
.L529:
	mv	a1,s1
	mv	a0,s2
	call	_H264EncSeiType5
	lw	s1,4(sp)
	lw	s2,0(sp)
	j	.L511
.L530:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+76
	li	a4,1430
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	j	.L519
.L527:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a7,0(s1)
	lw	a1,12(a5)
	li	a4,1413
	mv	a5,a2
	lla	a3,.LANCHOR0+76
	lla	a2,.LC0
	lla	a0,.LC13
	call	_printk
	lw	s1,4(sp)
	j	.L513
	.size	_H264EncSei, .-_H264EncSei
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: The ValidSize of VBV may be not enouth to save the SEI[%d]!\n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: F%d SliceHeaderLen(%d) is larger than valid_buffer_size(%d)!\n"
	.align	2
.LC17:
	.string	"-3 byte value %d %d"
	.align	2
.LC18:
	.string	"-2 byte value %d %d"
	.align	2
.LC19:
	.string	"end byte value %d %d"
	.align	2
.LC20:
	.string	"cur p_header->pBuffer[total_len] %d extra_val %d"
	.text
	.align	1
	.globl	PrepareSwSliceHeader
	.type	PrepareSwSliceHeader, @function
PrepareSwSliceHeader:
	addi	sp,sp,-80
	sw	s2,64(sp)
	li	s2,4096
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	addi	s0,sp,80
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s11,28(sp)
	add	s2,a0,s2
	sw	s10,32(sp)
	mv	s11,a0
	lw	a0,-948(s2)
	mv	s5,a1
	mv	s6,a2
	call	BitStreamWriteOffset
	mv	s3,a0
	lw	a0,-948(s2)
	li	s4,28672
	addi	s8,s11,84
	call	BitStreamFreeBufferSize
	lw	a5,-964(s2)
	mv	a4,s4
	add	s9,s11,a4
	sw	a5,84(s11)
	lw	a3,-960(s2)
	add	a5,a5,s3
	lw	a4,20(s11)
	addi	s4,s4,-1780
	sw	a5,92(s11)
	sw	a5,96(s11)
	sw	a3,88(s11)
	sw	zero,100(s11)
	sw	zero,104(s11)
	add	s4,s11,s4
	sw	a5,-1752(s9)
	mv	s1,a0
	mv	a0,s4
	sw	a4,-68(s0)
	call	mutex_lock
	lw	a5,-1796(s9)
	sw	zero,-1800(s9)
	sw	zero,-1828(s9)
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	bne	a5,zero,.L562
.L532:
	mv	a0,s4
	call	mutex_unlock
	li	a5,28672
	add	a5,s11,a5
	lw	a4,-1800(a5)
	beq	a4,zero,.L539
	lw	a4,96(s11)
	lw	a3,-1752(a5)
	sw	a4,-1748(a5)
	bgeu	a4,a3,.L540
	lw	a2,88(s11)
	sub	a3,a2,a3
	sw	a3,-1760(a5)
	lw	a3,84(s11)
	sub	a4,a4,a3
	sw	a4,-1756(a5)
	sw	a3,-1748(a5)
	j	.L541
.L539:
	sw	zero,-1752(a5)
	sw	zero,-1760(a5)
	sw	zero,-1748(a5)
	sw	zero,-1756(a5)
.L541:
	mv	a0,s8
	mv	a3,s6
	mv	a2,s5
	mv	a1,s11
	call	SliceHeader
	lw	s2,104(s11)
	li	a5,4096
	add	a5,s11,a5
	lw	a6,-392(a5)
	lw	s10,92(s11)
	lw	s8,84(s11)
	lw	a5,0(s7)
	bltu	s1,s2,.L563
	li	s5,2
	mv	a1,s10
	bleu	a5,s5,.L564
.L553:
	lw	s4,100(s11)
	lw	a2,88(s11)
	andi	s4,s4,7
	snez	s9,s4
	sub	s6,s2,s9
	add	s3,a1,s6
	bleu	a2,s3,.L548
	lbu	a5,0(s3)
	li	a4,8
	sub	a4,a4,s4
	sra	a5,a5,a4
	andi	s7,a5,0xff
.L549:
	mv	a0,a6
	li	a3,4
	mv	a2,s6
	sub	s3,s10,s8
	call	__EncAdapterMemFlushCache
	add	s3,s3,s6
.L550:
	sub	s2,s1,s2
	add	s2,s2,s3
	add	s2,s2,s9
	slli	s2,s2,3
	li	a4,268369920
	slli	a3,s3,3
	bleu	s2,a4,.L551
	lw	a5,124(s11)
	li	a2,135168
	addi	a2,a2,271
	bgtu	a5,a2,.L551
	mv	s2,a4
.L551:
	sw	a3,64(s11)
	sw	s2,68(s11)
	sb	s7,72(s11)
	sw	s4,76(s11)
	sw	s6,108(s11)
	sw	s3,112(s11)
	li	a0,0
.L531:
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
	lw	s11,28(sp)
	addi	sp,sp,80
	jr	ra
.L540:
	sub	a4,a4,a3
	sw	a4,-1760(a5)
	sw	zero,-1756(a5)
	sw	zero,-1748(a5)
	j	.L541
.L562:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a5,-1796(s9)
	sw	a0,-72(s0)
	sw	a1,-76(s0)
	beq	a5,zero,.L534
	li	s7,8192
	lw	a6,-1800(s9)
	addi	s7,s7,-1480
	li	s10,0
	j	.L538
.L567:
	call	_H264EncSei
	add	s8,s8,a0
	blt	s1,s8,.L565
	lw	a2,-1828(s9)
	lw	a6,-1800(s9)
	addi	s10,s10,1
	add	a3,a2,s7
	slli	a3,a3,2
	addi	a2,a2,1
	add	a6,a0,a6
	add	a3,s11,a3
	sw	a2,-1828(s9)
	sw	a6,-1800(s9)
	sw	a0,0(a3)
	lw	a3,-1796(s9)
	bleu	a3,s10,.L566
.L538:
	lw	a1,-1792(s9)
	slli	a3,s10,4
	lw	s8,-932(s2)
	add	a1,a1,a3
	lw	t1,8(a1)
	add	s8,a6,s8
	addi	a6,s8,32
	add	a6,a6,t1
	mv	a3,s3
	mv	a2,s10
	mv	a0,s11
	bgtu	s1,a6,.L567
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s7)
	li	a4,5
	addi	s8,s11,84
	bleu	a3,a4,.L568
.L534:
	call	ktime_get
	lw	a4,-68(s0)
	li	a5,4096
	li	a2,1000
	li	a3,0
	add	s9,a4,a5
	call	__divdi3
	lw	a5,-72(s0)
	sub	s10,a0,a5
	lw	a5,-76(s0)
	sgtu	a0,s10,a0
	sw	s10,-32(s9)
	sub	a1,a1,a5
	sub	a1,a1,a0
	li	a5,28672
	sw	a1,-28(s9)
	add	a5,s11,a5
	sw	zero,-1796(a5)
	j	.L532
.L564:
	sw	a6,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	lla	a3,.LANCHOR0+104
	li	a4,1513
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,92(s11)
	lw	a4,96(s11)
	lla	a0,.LC17
	add	a5,a5,s2
	lbu	a1,-3(a5)
	lbu	a2,-3(a4)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,0(s7)
	lw	a6,-68(s0)
	bgtu	a5,s5,.L547
	sw	a6,-68(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	lla	a3,.LANCHOR0+104
	li	a4,1514
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,92(s11)
	lw	a4,96(s11)
	lla	a0,.LC18
	add	a5,a5,s2
	lbu	a1,-2(a5)
	lbu	a2,-2(a4)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,0(s7)
	lw	a6,-68(s0)
	bgtu	a5,s5,.L547
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	lla	a3,.LANCHOR0+104
	li	a4,1515
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,92(s11)
	lw	a4,96(s11)
	lla	a0,.LC19
	add	a5,a5,s2
	lbu	a1,-1(a5)
	lbu	a2,-1(a4)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s4,100(s11)
	lw	a1,92(s11)
	lw	a2,88(s11)
	andi	s4,s4,7
	snez	s9,s4
	sub	s6,s2,s9
	li	a5,8
	add	s3,a1,s6
	lw	a6,-68(s0)
	sub	a5,a5,s4
	bgtu	a2,s3,.L569
.L548:
	lw	a5,84(s11)
	sub	s3,s3,a2
	li	a4,8
	add	a5,a5,s3
	lbu	a5,0(a5)
	sub	a4,a4,s4
	sub	a2,a2,a1
	sra	a5,a5,a4
	mv	a0,a6
	li	a3,4
	sw	a6,-68(s0)
	andi	s7,a5,0xff
	call	__EncAdapterMemFlushCache
	lw	a6,-68(s0)
	lw	a1,84(s11)
	mv	a2,s3
	mv	a0,a6
	li	a3,4
	call	__EncAdapterMemFlushCache
	j	.L550
.L565:
	lw	a1,104(s11)
	addi	s8,s11,84
	neg	a0,a0
	mv	a2,s8
	call	EntropySeek
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s7)
	li	a4,5
	bgtu	a3,a4,.L534
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	mv	a5,s10
	li	a4,1460
	lla	a3,.LANCHOR0+88
	lla	a2,.LC0
	lla	a0,.LC15
	call	_printk
	j	.L534
.L566:
	addi	s8,s11,84
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	j	.L534
.L563:
	li	a4,3
	bleu	a5,a4,.L570
	li	a0,-1
	j	.L531
.L570:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a5,852(s11)
	mv	a7,s1
	mv	a6,s2
	li	a4,1509
	lla	a3,.LANCHOR0+104
	lla	a2,.LC0
	lla	a0,.LC16
	call	_printk
	li	a0,-1
	j	.L531
.L568:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	mv	a5,s10
	li	a4,1466
	lla	a3,.LANCHOR0+88
	lla	a2,.LC0
	lla	a0,.LC15
	call	_printk
	j	.L534
.L547:
	lw	a1,92(s11)
	j	.L553
.L569:
	lbu	s3,0(s3)
	lw	a4,0(s7)
	sra	s3,s3,a5
	andi	s7,s3,0xff
	bgtu	a4,s5,.L549
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1530
	lla	a3,.LANCHOR0+104
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,92(s11)
	mv	a2,s3
	lla	a0,.LC20
	add	a5,a5,s6
	lbu	a1,0(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a1,92(s11)
	lw	a6,-68(s0)
	j	.L549
	.size	PrepareSwSliceHeader, .-PrepareSwSliceHeader
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: \033[40;31m F%d sw data flush to vbv is error! \033[0m\n"
	.text
	.align	1
	.globl	_StartSlice
	.type	_StartSlice, @function
_StartSlice:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,840(a0)
	beq	a5,zero,.L572
	call	HwSliceHeader
.L574:
	li	a0,0
.L571:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L572:
	sw	s1,4(sp)
	mv	s1,a0
	call	PrepareSwSliceHeader
	li	a5,-1
	beq	a0,a5,.L578
	lw	s1,4(sp)
	j	.L574
.L578:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L579
.L575:
	lw	s1,4(sp)
	li	a0,2
	j	.L571
.L579:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,852(s1)
	li	a4,1628
	lla	a3,.LANCHOR0+128
	lla	a2,.LC0
	lla	a0,.LC21
	call	_printk
	j	.L575
	.size	_StartSlice, .-_StartSlice
	.align	1
	.globl	_H264InitPoc
	.type	_H264InitPoc, @function
_H264InitPoc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	sb	zero,228(a0)
	sw	zero,852(a0)
	sw	zero,860(a0)
	sw	zero,864(a0)
	addi	sp,sp,16
	jr	ra
	.size	_H264InitPoc, .-_H264InitPoc
	.align	1
	.globl	_H264GetPoc
	.type	_H264GetPoc, @function
_H264GetPoc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,820(a0)
	li	a5,18
	beq	a4,a5,.L592
	lw	a3,864(a0)
	lw	a5,852(a0)
	lw	a4,836(a0)
	sub	a5,a5,a3
	slli	a5,a5,1
	sw	a5,828(a0)
	addi	a3,a5,1
	beq	a1,zero,.L584
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	a3,832(a0)
	sw	a5,872(a0)
	sw	a4,836(a0)
	addi	sp,sp,16
	jr	ra
.L592:
	sw	zero,828(a0)
	bne	a1,zero,.L593
	li	a5,0
	li	a4,0
.L584:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a3,a5
	sw	a3,832(a0)
	sw	a5,872(a0)
	sw	a4,836(a0)
	addi	sp,sp,16
	jr	ra
.L593:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a3,1
	li	a5,0
	li	a4,0
	sw	a3,832(a0)
	sw	a5,872(a0)
	sw	a4,836(a0)
	addi	sp,sp,16
	jr	ra
	.size	_H264GetPoc, .-_H264GetPoc
	.align	1
	.globl	_H264GetSkipPoc
	.type	_H264GetSkipPoc, @function
_H264GetSkipPoc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,852(a0)
	lw	a4,864(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	sub	a5,a5,a4
	slli	a5,a5,1
	snez	a1,a1
	add	a1,a5,a1
	sw	a1,832(a0)
	sw	a5,828(a0)
	sw	a5,872(a0)
	addi	sp,sp,16
	jr	ra
	.size	_H264GetSkipPoc, .-_H264GetSkipPoc
	.section	.rodata.str1.4
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: \033[40;31mpCheck[%d] MALLOC failed!\033[0m\n"
	.text
	.align	1
	.globl	_H264CheckHeaderIntervalFlag
	.type	_H264CheckHeaderIntervalFlag, @function
_H264CheckHeaderIntervalFlag:
	addi	sp,sp,-112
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
	sw	s10,64(sp)
	sw	s11,60(sp)
	sw	ra,108(sp)
	sw	s9,68(sp)
	lw	a5,216(a0)
	lw	a4,212(a0)
	lw	a3, 736(tp)
	sw	a3, -68(s0)
	li	a3, 0
	li	s7,4096
	addi	a3,s7,-576
	sw	a5,-80(s0)
	mv	s1,a0
	mv	s2,a1
	sw	a3,-100(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	sw	a4,-84(s0)
	addi	s6,s0,-92
	addi	s5,s0,-84
	addi	s4,s0,-76
	li	s8,0
	li	a5,0
	lla	s11,kmalloc_caches
	li	s10,7
	li	s3,3
.L608:
	lw	a4,0(s2)
	lw	a0,28(s11)
	lw	a1,-100(s0)
	li	a2,128
	add	s7,a4,a5
	call	kmalloc_trace
	sw	a0,0(s4)
	mv	s9,a0
	beq	a0,zero,.L623
	li	a2,128
	li	a1,0
	call	memset
	lbu	t3,0(s7)
	lbu	t1,1(s7)
	lbu	a7,2(s7)
	lbu	a1,3(s7)
	lbu	a2,4(s7)
	lbu	a3,5(s7)
	lbu	a5,6(s7)
	lw	a0,0(s5)
	sb	t3,0(s9)
	sb	t1,1(s9)
	sb	a7,2(s9)
	sb	a1,3(s9)
	sb	a2,4(s9)
	sb	a3,5(s9)
	sb	a5,6(s9)
	ble	a0,s10,.L612
	add	a0,s7,a0
	addi	a4,s7,7
	li	a5,7
.L606:
	add	a3,s9,a5
	lbu	a2,0(a4)
	lbu	a1,-2(a3)
	addi	a5,a5,1
	sb	a2,0(a3)
	bne	a1,zero,.L603
	lbu	a1,-1(a3)
	bne	a1,zero,.L603
	bne	a2,zero,.L604
	sb	s3,0(a3)
	add	a3,s9,a5
	sb	zero,0(a3)
.L605:
	addi	a5,a5,1
.L603:
	addi	a4,a4,1
	bne	a0,a4,.L606
.L602:
	sw	a5,0(s6)
	li	a5,1
	bne	s8,a5,.L624
	lw	s3,-92(s0)
	lw	s6,-76(s0)
	lw	a0,0(s2)
	mv	a2,s3
	mv	a1,s6
	call	memcpy
	lw	a0,0(s2)
	lw	s4,-88(s0)
	lw	s5,-72(s0)
	add	a0,a0,s3
	mv	a2,s4
	mv	a1,s5
	call	memcpy
	sw	s3,212(s1)
	sw	s4,216(s1)
	add	s3,s3,s4
	sw	s3,4(s2)
	li	s1,0
.L601:
	beq	s6,zero,.L609
	mv	a0,s6
	call	kfree
.L609:
	beq	s5,zero,.L598
	mv	a0,s5
	call	kfree
.L598:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L625
	lw	ra,108(sp)
	lw	s0,104(sp)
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
	mv	a0,s1
	lw	s1,100(sp)
	addi	sp,sp,112
	jr	ra
.L604:
	bne	a2,s3,.L603
	add	a3,s9,a5
	sb	s3,0(a3)
	j	.L605
.L624:
	lw	a5,212(s1)
	addi	s6,s6,4
	addi	s5,s5,4
	addi	s4,s4,4
	li	s8,1
	j	.L608
.L612:
	li	a5,7
	j	.L602
.L623:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	lw	s6,-76(s0)
	lw	s5,-72(s0)
	bleu	a4,a5,.L626
	li	s1,-1
	j	.L601
.L625:
	call	__stack_chk_fail
.L626:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1712
	mv	a5,s8
	lla	a3,.LANCHOR0+140
	lla	a2,.LC0
	lla	a0,.LC22
	call	_printk
	li	s1,-1
	j	.L601
	.size	_H264CheckHeaderIntervalFlag, .-_H264CheckHeaderIntervalFlag
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 17
__FUNCTION__.4:
	.string	"_H264EncSeiType5"
	.zero	3
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 10
__FUNCTION__.8:
	.string	"HwPutBits"
	.zero	2
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 30
__FUNCTION__.7:
	.string	"adaptive_ref_pic_marking_mode"
	.zero	2
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 12
__FUNCTION__.6:
	.string	"SliceHeader"
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 12
__FUNCTION__.5:
	.string	"_H264EncSei"
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 14
__FUNCTION__.3:
	.string	"_H264CheckSei"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 21
__FUNCTION__.2:
	.string	"h264FlushHeaderToVbv"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 12
__FUNCTION__.1:
	.string	"_StartSlice"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 29
__FUNCTION__.0:
	.string	"_H264CheckHeaderIntervalFlag"
	.globl	__divdi3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
