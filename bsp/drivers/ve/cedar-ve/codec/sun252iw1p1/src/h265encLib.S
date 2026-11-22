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
	.type	_h265EncSeiType5, @function
_h265EncSeiType5:
	addi	sp,sp,-144
	sw	s2,128(sp)
	li	s2,16384
	addi	s2,s2,-312
	sw	ra,140(sp)
	add	s2,a0,s2
	sw	s0,136(sp)
	sw	s3,124(sp)
	addi	s0,sp,144
	sw	s4,120(sp)
	sw	s6,112(sp)
	sw	s1,132(sp)
	sw	s5,116(sp)
	li	a5,16384
	add	a5,a0,a5
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	mv	s4,a1
	mv	a2,s2
	li	a1,0
	li	a0,0
	lw	s5,-296(a5)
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
	li	a1,78
	li	a0,3
	call	EntropyPutByte
	mv	a2,s2
	li	a1,1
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
	li	a4,1197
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
	li	a4,1195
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
	.size	_h265EncSeiType5, .-_h265EncSeiType5
	.align	1
	.type	h265PutBits.part.0, @function
h265PutBits.part.0:
	lw	a4,12(a3)
	beq	a0,zero,.L33
	lw	a5,8(a3)
	li	a6,3
	sub	a5,a4,a5
	bgt	a5,a6,.L18
.L33:
	lw	a5,16(a3)
.L17:
	andi	a5,a5,7
	li	a6,8
	sub	a5,a6,a5
	beq	a5,a6,.L35
	lbu	a6,0(a4)
	sra	a6,a6,a5
	sb	a6,0(a4)
	lw	a6,12(a3)
	lbu	a4,0(a6)
	sll	a4,a4,a5
	sb	a4,0(a6)
.L23:
	lw	a6,12(a3)
	lb	a4,0(a6)
	bge	a5,a2,.L24
	addi	sp,sp,-16
	sub	a2,a2,a5
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sra	a7,a1,a2
	add	a4,a4,a7
	sb	a4,0(a6)
	lw	a6,16(a3)
	lw	a4,12(a3)
	sll	a7,a7,a2
	add	a5,a5,a6
	addi	a6,a5,7
	srli	a6,a6,3
	addi	a4,a4,1
	sub	a1,a1,a7
	sw	a5,16(a3)
	sw	a6,20(a3)
	sw	a4,12(a3)
	call	h265PutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L24:
	sub	a0,a5,a2
	sll	a0,a1,a0
	add	a4,a4,a0
	sb	a4,0(a6)
	lw	a4,16(a3)
	add	a4,a2,a4
	sw	a4,16(a3)
	beq	a5,a2,.L26
	addi	a4,a4,7
	srli	a4,a4,3
	sw	a4,20(a3)
	ret
.L18:
	lbu	a5,-3(a4)
	bne	a5,zero,.L33
	lbu	a5,-2(a4)
	bne	a5,zero,.L33
	lbu	a5,-1(a4)
	bne	a5,zero,.L21
	sb	a6,-1(a4)
	lw	a5,12(a3)
	sb	zero,0(a5)
.L34:
	lw	a4,12(a3)
	lw	a5,16(a3)
	addi	a4,a4,1
	addi	a5,a5,8
	sw	a4,12(a3)
	sw	a5,16(a3)
	j	.L17
.L35:
	sb	zero,0(a4)
	j	.L23
.L21:
	bne	a5,a6,.L33
	sb	a5,0(a4)
	j	.L34
.L26:
	lw	a2,12(a3)
	addi	a5,a4,7
	srli	a5,a5,3
	addi	a4,a2,1
	sw	a5,20(a3)
	sw	a4,12(a3)
	ret
	.size	h265PutBits.part.0, .-h265PutBits.part.0
	.align	1
	.type	h265VlcSE, @function
h265VlcSE:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a3,a1
	slli	a1,a0,1
	ble	a0,zero,.L45
.L39:
	li	a2,0
.L40:
	srli	a0,a0,1
	addi	a2,a2,1
	bne	a0,zero,.L40
	slli	a2,a2,1
	addi	a2,a2,1
	li	a0,1
	call	h265PutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L45:
	neg	a5,a0
	slli	a4,a5,1
	srli	a0,a4,1
	beq	a4,zero,.L41
	addi	a1,a4,1
	j	.L39
.L41:
	li	a2,1
	mv	a1,a2
	li	a0,1
	call	h265PutBits.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	h265VlcSE, .-h265VlcSE
	.align	1
	.type	profileTierLevel.isra.0, @function
profileTierLevel.isra.0:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	addi	s0,sp,80
	sw	s2,64(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s3,60(sp)
	mv	s1,a0
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	mv	a3,a2
	mv	s2,a2
	li	a0,1
	li	a2,3
	mv	s4,a1
	li	a1,0
	andi	s5,s1,0xff
	sw	zero,-68(s0)
	andi	s1,s1,255
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	sw	zero,-52(s0)
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	call	h265PutBits.part.0
	mv	a1,s1
	mv	a3,s2
	li	a2,5
	li	a0,1
	call	h265PutBits.part.0
	add	s1,s1,s0
	li	a4,1
	sb	a4,-68(s1)
	lbu	a5,-67(s0)
	beq	a5,a4,.L47
	lbu	a5,-66(s0)
.L47:
	sb	a5,-66(s0)
	addi	s1,s0,-68
	addi	s3,s0,-36
.L48:
	lbu	a1,0(s1)
	li	a2,1
	mv	a0,a2
	mv	a3,s2
	addi	s1,s1,1
	call	h265PutBits.part.0
	bne	s1,s3,.L48
	mv	a3,s2
	li	a2,4
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
	li	a5,4
	beq	s5,a5,.L51
	lbu	a5,-64(s0)
	beq	a5,zero,.L56
.L51:
	li	a2,1
	mv	a0,a2
	mv	a3,s2
	li	a1,0
	call	h265PutBits.part.0
	mv	a3,s2
	andi	a1,s4,0xff
	li	a2,8
	li	a0,1
	call	h265PutBits.part.0
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L57
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	addi	sp,sp,80
	jr	ra
.L56:
	li	a5,5
	beq	s5,a5,.L51
	lbu	a5,-63(s0)
	bne	a5,zero,.L51
	mv	a3,s2
	li	a2,8
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
	mv	a3,s2
	li	a2,8
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
	mv	a3,s2
	li	a2,8
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
	mv	a3,s2
	li	a2,8
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
	mv	a3,s2
	li	a2,8
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
	mv	a3,s2
	li	a2,3
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
	j	.L51
.L57:
	call	__stack_chk_fail
	.size	profileTierLevel.isra.0, .-profileTierLevel.isra.0
	.align	1
	.globl	H265InitVPS
	.type	H265InitVPS, @function
H265InitVPS:
	li	a5,16384
	addi	a5,a5,-360
	addi	sp,sp,-32
	sw	s1,20(sp)
	sw	s5,4(sp)
	add	s1,a0,a5
	li	s5,16384
	sw	ra,28(sp)
	add	s5,a0,s5
	sw	s0,24(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	sw	s3,12(sp)
	sw	s6,0(sp)
	sw	s4,8(sp)
	mv	s6,a0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	lw	s4,-344(s5)
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,1
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,64
	li	a0,1
	call	h265PutBits.part.0
	li	a1,1
	mv	a0,a1
	mv	a3,s1
	li	a2,8
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,4
	li	a1,0
	li	a0,1
	sb	zero,-288(s5)
	li	s2,1
	call	h265PutBits.part.0
	mv	a3,s1
	mv	a2,s2
	mv	a1,s2
	mv	a0,s2
	sb	s2,-286(s5)
	sb	s2,-287(s5)
	call	h265PutBits.part.0
	lbu	a1,-286(s5)
	mv	a3,s1
	mv	a2,s2
	mv	a0,s2
	call	h265PutBits.part.0
	mv	a3,s1
	mv	a0,s2
	li	a2,6
	li	a1,0
	sb	zero,-284(s5)
	sb	zero,-285(s5)
	call	h265PutBits.part.0
	lbu	a1,-284(s5)
	mv	a3,s1
	mv	a0,s2
	li	a2,3
	call	h265PutBits.part.0
	mv	a3,s1
	mv	a2,s2
	mv	a1,s2
	mv	a0,s2
	sb	s2,-283(s5)
	call	h265PutBits.part.0
	li	a5,65536
	addi	a5,a5,-1
	sw	a5,-280(s5)
	mv	a3,s1
	mv	a0,s2
	li	a2,8
	li	a1,255
	call	h265PutBits.part.0
	mv	a3,s1
	mv	a0,s2
	li	a2,8
	li	a1,255
	call	h265PutBits.part.0
	lw	a1,180(s6)
	lw	a0,176(s6)
	mv	a2,s1
	li	s3,0
	call	profileTierLevel.isra.0
	mv	a3,s1
	sb	s2,-276(s5)
	mv	a2,s2
	mv	a1,s2
	mv	a0,s2
	call	h265PutBits.part.0
	lbu	a5,-276(s5)
	bne	a5,zero,.L59
	lbu	s3,-284(s5)
.L59:
	li	s2,4096
	addi	s2,s2,-68
	add	s2,s3,s2
	slli	s2,s2,2
	li	s5,16384
	add	s2,s6,s2
	add	s5,s6,s5
.L62:
	lw	a5,888(s6)
	addi	a1,a5,1
	sw	a5,0(s2)
	srli	a5,a1,1
	beq	a5,zero,.L65
	li	a2,0
.L61:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L61
	slli	a2,a2,1
	addi	a2,a2,1
.L60:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	sw	zero,28(s2)
	mv	a3,s1
	call	h265PutBits.part.0
	li	a2,1
	sw	zero,56(s2)
	mv	a3,s1
	mv	a1,a2
	mv	a0,a2
	call	h265PutBits.part.0
	lbu	a5,-284(s5)
	addi	s3,s3,1
	addi	s2,s2,4
	bge	a5,s3,.L62
	mv	a3,s1
	li	a2,6
	li	a1,0
	li	a0,1
	sb	zero,-188(s5)
	call	h265PutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	sb	zero,-187(s5)
	call	h265PutBits.part.0
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,-186(s5)
	call	h265PutBits.part.0
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,-185(s5)
	call	h265PutBits.part.0
	li	a2,1
	mv	a3,s1
	mv	a1,a2
	mv	a0,a2
	call	h265PutBits.part.0
	lw	s2,-344(s5)
	li	a5,8
	andi	s3,s2,7
	sub	s3,a5,s3
	beq	s3,a5,.L63
	mv	a3,s1
	mv	a2,s3
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
	add	s2,s2,s3
.L63:
	lw	ra,28(sp)
	lw	s0,24(sp)
	sub	a0,s2,s4
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	srai	a0,a0,3
	addi	sp,sp,32
	jr	ra
.L65:
	li	a2,1
	j	.L60
	.size	H265InitVPS, .-H265InitVPS
	.align	1
	.globl	H265InitSPS
	.type	H265InitSPS, @function
H265InitSPS:
	addi	sp,sp,-128
	li	a5,16384
	sw	ra,124(sp)
	sw	s0,120(sp)
	sw	s1,116(sp)
	addi	s0,sp,128
	sw	s2,112(sp)
	sw	s4,104(sp)
	sw	s5,100(sp)
	sw	s3,108(sp)
	sw	s6,96(sp)
	sw	s7,92(sp)
	sw	s8,88(sp)
	sw	s9,84(sp)
	sw	s10,80(sp)
	sw	s11,76(sp)
	addi	a5,a5,-360
	li	s4,16384
	add	s1,a0,a5
	add	s4,a0,s4
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	lw	a5,-344(s4)
	mv	s2,a0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	sw	a5,-120(s0)
	lw	s3,24(s2)
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,1
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,66
	li	a0,1
	call	h265PutBits.part.0
	li	a1,1
	mv	a0,a1
	mv	a3,s1
	li	a2,8
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,4
	li	a1,0
	li	a0,1
	sb	zero,-184(s4)
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,3
	li	a1,0
	li	a0,1
	sb	zero,-183(s4)
	li	s5,1
	call	h265PutBits.part.0
	mv	a3,s1
	mv	a2,s5
	mv	a1,s5
	mv	a0,s5
	sb	s5,-182(s4)
	call	h265PutBits.part.0
	lw	a1,180(s2)
	lw	a0,176(s2)
	mv	a2,s1
	call	profileTierLevel.isra.0
	mv	a3,s1
	mv	a2,s5
	mv	a1,s5
	mv	a0,s5
	sw	zero,-180(s4)
	call	h265PutBits.part.0
	mv	a0,s5
	sw	s5,-176(s4)
	mv	a3,s1
	li	a2,3
	li	a1,2
	call	h265PutBits.part.0
	lw	a4,-176(s4)
	li	a5,3
	beq	a4,a5,.L71
	sb	zero,-172(s4)
.L71:
	lbu	a5,292(s2)
	beq	a5,zero,.L72
	lw	a1,824(s2)
	li	a5,16384
	add	a5,s2,a5
	sw	a1,-168(a5)
	lw	a4,828(s2)
	li	a5,16384
	add	a5,s2,a5
	addi	a1,a1,1
	sw	a4,-164(a5)
	srli	a5,a1,1
	beq	a5,zero,.L198
.L310:
	li	a4,0
.L75:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L75
	slli	a4,a4,1
	addi	a2,a4,1
.L74:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,16384
	add	a5,s2,a5
	lw	a1,-164(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L199
	li	a4,0
.L77:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L77
	slli	a4,a4,1
	addi	a2,a4,1
.L76:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lbu	a5,292(s2)
	bne	a5,zero,.L78
	li	a5,8192
	add	s3,s3,a5
	lw	a5,-1280(s3)
	beq	a5,zero,.L79
.L78:
	li	a5,16384
	add	a5,s2,a5
	sb	zero,-160(a5)
	li	a1,0
.L80:
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	s3,16384
	call	h265PutBits.part.0
	add	s3,s2,s3
	lbu	a5,-160(s3)
	bne	a5,zero,.L301
.L82:
	li	s3,16384
	add	s3,s2,s3
	li	a2,1
	mv	a1,a2
	sw	zero,-136(s3)
	sw	zero,-140(s3)
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a1,-136(s3)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L203
	li	a4,0
.L90:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L90
	slli	a4,a4,1
	addi	a2,a4,1
.L89:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lbu	a1,192(s2)
	li	a5,16384
	add	a5,s2,a5
	addi	a4,a1,-4
	addi	a1,a1,-3
	sw	a4,-132(a5)
	srli	a5,a1,1
	beq	a5,zero,.L204
	li	a4,0
.L92:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L92
	slli	a4,a4,1
	addi	a2,a4,1
.L91:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	s3,16384
	li	a2,1
	add	s3,s2,s3
	sb	a2,-128(s3)
	mv	a3,s1
	mv	a1,a2
	mv	a0,a2
	call	h265PutBits.part.0
	lbu	a5,-128(s3)
	li	s4,0
	bne	a5,zero,.L93
	lbu	s4,-183(s3)
.L93:
	li	s3,4096
	addi	s3,s3,-31
	add	s3,s4,s3
	slli	s3,s3,2
	li	s5,16384
	add	s3,s2,s3
	add	s5,s2,s5
.L96:
	lw	a5,888(s2)
	addi	a1,a5,1
	sw	a5,0(s3)
	srli	a5,a1,1
	beq	a5,zero,.L206
	li	a4,0
.L95:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L95
	slli	a4,a4,1
	addi	a2,a4,1
.L94:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	sw	zero,28(s3)
	mv	a3,s1
	call	h265PutBits.part.0
	li	a2,1
	sw	zero,56(s3)
	mv	a3,s1
	mv	a1,a2
	mv	a0,a2
	call	h265PutBits.part.0
	lbu	a5,-183(s5)
	addi	s4,s4,1
	addi	s3,s3,4
	bgeu	a5,s4,.L96
	lw	a1,208(s2)
	addi	a5,a1,-3
	addi	a1,a1,-2
	sw	a5,-40(s5)
	srli	a5,a1,1
	beq	a5,zero,.L207
	li	a4,0
.L98:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L98
	slli	a4,a4,1
	addi	a2,a4,1
.L97:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lw	a5,204(s2)
	lw	a3,208(s2)
	li	a4,16384
	add	a4,s2,a4
	sub	a5,a5,a3
	addi	a1,a5,1
	sw	a5,-36(a4)
	srli	a5,a1,1
	beq	a5,zero,.L208
	li	a4,0
.L100:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L100
	slli	a4,a4,1
	addi	a2,a4,1
.L99:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lw	a1,224(s2)
	li	a5,16384
	add	a5,s2,a5
	addi	a4,a1,-2
	addi	a1,a1,-1
	sw	a4,-32(a5)
	srli	a5,a1,1
	beq	a5,zero,.L209
	li	a4,0
.L102:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L102
	slli	a4,a4,1
	addi	a2,a4,1
.L101:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lw	a5,220(s2)
	lw	a3,224(s2)
	li	a4,16384
	add	a4,s2,a4
	sub	a5,a5,a3
	addi	a1,a5,1
	sw	a5,-28(a4)
	srli	a5,a1,1
	beq	a5,zero,.L210
	li	a4,0
.L104:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L104
	slli	a4,a4,1
	addi	a2,a4,1
.L103:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lw	a4,228(s2)
	li	a5,16384
	add	a5,s2,a5
	addi	a1,a4,1
	sw	a4,-24(a5)
	srli	a5,a1,1
	beq	a5,zero,.L211
	li	a4,0
.L106:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L106
	slli	a4,a4,1
	addi	a2,a4,1
.L105:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lw	a4,232(s2)
	li	a5,16384
	add	a5,s2,a5
	addi	a1,a4,1
	sw	a4,-20(a5)
	srli	a5,a1,1
	beq	a5,zero,.L212
	li	a4,0
.L108:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L108
	slli	a4,a4,1
	addi	a2,a4,1
.L107:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	s3,16384
	add	s3,s2,s3
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,-16(s3)
	call	h265PutBits.part.0
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,-15(s3)
	call	h265PutBits.part.0
	lhu	a1,840(s2)
	li	a2,1
	mv	a0,a2
	snez	a1,a1
	mv	a3,s1
	sb	a1,-14(s3)
	call	h265PutBits.part.0
	li	a2,1
	li	a1,0
	sb	zero,-13(s3)
	mv	a3,s1
	mv	a0,a2
	call	h265PutBits.part.0
	lw	a1,872(s2)
	addi	a5,a1,1
	addi	a1,a1,2
	sw	a5,4(s3)
	srli	a5,a1,1
	beq	a5,zero,.L213
	li	a4,0
.L110:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L110
	slli	a4,a4,1
	addi	a2,a4,1
.L109:
	mv	a3,s1
	li	a0,1
	li	s8,16384
	call	h265PutBits.part.0
	add	s8,s2,s8
	lw	a5,4(s8)
	addi	a4,s2,896
	sw	a4,-116(s0)
	addi	s3,s2,956
	li	s6,0
	beq	a5,zero,.L148
	li	s7,1
.L114:
	lw	a1,-4(s3)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	beq	a1,zero,.L125
	mv	a5,s3
	li	s5,0
	li	s4,0
	li	a4,0
.L128:
	lw	a3,4(a5)
	beq	a3,zero,.L126
	lw	a2,0(a5)
	blt	a2,zero,.L302
	beq	a2,zero,.L126
	slli	a0,s5,3
	add	a6,a0,s0
	add	a0,a0,s0
	addi	s5,s5,1
	sw	a2,-84(a6)
	sw	a3,-80(a0)
.L126:
	addi	a4,a4,1
	addi	a5,a5,8
	bne	a1,a4,.L128
	addi	a1,s4,1
	srli	a5,a1,1
	beq	a5,zero,.L131
	li	a2,0
.L132:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L132
	slli	a2,a2,1
	addi	a2,a2,1
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	addi	a4,s5,1
	srli	a5,a4,1
	mv	a1,a4
	beq	a5,zero,.L303
.L133:
	li	a2,0
.L136:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L136
	slli	a2,a2,1
	addi	a2,a2,1
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	beq	s4,zero,.L138
.L137:
	addi	s11,s0,-100
	li	s9,0
.L142:
	lw	s10,4(s11)
	lw	a1,0(s11)
	beq	s10,s7,.L139
	addi	a4,s10,-4
	seqz	s10,a4
.L139:
	neg	a1,a1
	srli	a5,a1,1
	beq	a5,zero,.L217
	li	a2,0
.L141:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L141
	slli	a2,a2,1
	addi	a2,a2,1
.L140:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a2,1
	mv	a3,s1
	mv	a1,s10
	mv	a0,a2
	addi	s9,s9,1
	call	h265PutBits.part.0
	addi	s11,s11,8
	bne	s9,s4,.L142
.L143:
	beq	s5,zero,.L130
.L138:
	addi	s9,s0,-84
	li	s11,0
.L147:
	lw	s4,4(s9)
	lw	a1,0(s9)
	beq	s4,s7,.L144
	addi	s4,s4,-4
	seqz	s4,s4
.L144:
	srli	a5,a1,1
	beq	a5,zero,.L218
	li	a2,0
.L146:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L146
	slli	a2,a2,1
	addi	a2,a2,1
.L145:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a2,1
	mv	a3,s1
	mv	a1,s4
	mv	a0,a2
	addi	s11,s11,1
	call	h265PutBits.part.0
	addi	s9,s9,8
	bne	s11,s5,.L147
.L130:
	lw	a5,4(s8)
	mv	s5,s6
	addi	s6,s6,1
	mv	s4,s3
	addi	s3,s3,76
	bleu	a5,s6,.L148
.L306:
	lbu	s9,-16(s3)
	li	a2,1
	mv	a0,a2
	mv	a1,s9
	mv	a3,s1
	call	h265PutBits.part.0
	beq	s9,zero,.L114
	lw	a5,4(s8)
	li	s10,0
	beq	s6,a5,.L304
.L115:
	lw	a5,-8(s3)
	li	a2,1
	mv	a0,a2
	srai	a4,a5,31
	xor	s9,a4,a5
	sub	s9,s9,a4
	div	a5,a5,s9
	mv	a3,s1
	sub	s5,s5,s10
	sub	a5,s7,a5
	srli	a1,a5,31
	add	a1,a1,a5
	srai	a1,a1,1
	andi	a1,a1,0xff
	call	h265PutBits.part.0
	srli	a5,s9,1
	beq	a5,zero,.L216
	li	a4,0
.L119:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L119
	slli	a4,a4,1
	addi	a2,a4,1
.L118:
	mv	a1,s9
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,76
	mul	a5,s5,a5
	lw	a4,-116(s0)
	addi	s4,s4,80
	li	s5,0
	li	a2,1
	add	s9,a4,a5
	lw	a4,0(s4)
	beq	a4,s7,.L120
.L305:
	li	a5,4
	beq	a4,a5,.L120
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	call	h265PutBits.part.0
	lw	a1,0(s4)
	li	a2,1
	mv	a3,s1
	snez	a1,a1
	mv	a0,a2
	call	h265PutBits.part.0
.L122:
	lw	a4,20(s9)
	addi	s5,s5,1
	addi	s4,s4,8
	bgtu	s5,a4,.L130
	lw	a4,0(s4)
	li	a2,1
	bne	a4,s7,.L305
.L120:
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	j	.L122
.L302:
	slli	a0,s4,3
	add	a6,a0,s0
	addi	s4,s4,1
	sw	a2,-100(a6)
	sw	a3,-96(a6)
	j	.L126
.L125:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	li	a2,1
	mv	a3,s1
	mv	a1,a2
	mv	a0,a2
	call	h265PutBits.part.0
	lw	a5,4(s8)
	mv	s5,s6
	addi	s6,s6,1
	mv	s4,s3
	addi	s3,s3,76
	bgtu	a5,s6,.L306
.L148:
	li	a5,4096
	add	a5,s2,a5
	lbu	a1,1741(a5)
	li	s3,16384
	add	s3,s2,s3
	li	a2,1
	sb	a1,8(s3)
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a5,8(s3)
	bne	a5,zero,.L307
.L113:
	li	a5,20480
	add	a5,s2,a5
	lbu	a4,-2040(a5)
	beq	a4,zero,.L298
	lw	a5,-1804(a5)
	bne	a5,zero,.L219
	li	a5,24576
	add	a5,s2,a5
	lw	a1,-1288(a5)
	addi	a1,a1,-5
	sltiu	a1,a1,2
	xori	a1,a1,1
	mv	a4,a1
	j	.L151
.L218:
	li	a2,1
	j	.L145
.L217:
	li	a2,1
	j	.L140
.L206:
	li	a2,1
	j	.L94
.L219:
	li	a4,0
.L298:
	li	a1,0
.L151:
	li	s3,16384
	add	s3,s2,s3
	li	a2,1
	sb	a4,80(s3)
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a1,1776(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	sb	a1,81(s3)
	call	h265PutBits.part.0
	lbu	a1,82(s3)
	li	a2,1
	mv	a3,s1
	mv	a0,a2
	call	h265PutBits.part.0
	lbu	a5,82(s3)
	bne	a5,zero,.L308
.L153:
	li	a5,16384
	add	s2,s2,a5
	li	a2,1
	mv	a0,a2
	sb	zero,83(s2)
	mv	a3,s1
	li	a1,0
	call	h265PutBits.part.0
	li	a2,1
	mv	a3,s1
	mv	a1,a2
	mv	a0,a2
	call	h265PutBits.part.0
	lw	s2,-344(s2)
	li	a5,8
	andi	s3,s2,7
	sub	s3,a5,s3
	beq	s3,a5,.L196
	mv	a3,s1
	mv	a2,s3
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
	add	s2,s2,s3
.L196:
	lw	a5,-120(s0)
	sub	a0,s2,a5
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	srai	a0,a0,3
	bne	a5,zero,.L309
	lw	ra,124(sp)
	lw	s0,120(sp)
	lw	s1,116(sp)
	lw	s2,112(sp)
	lw	s3,108(sp)
	lw	s4,104(sp)
	lw	s5,100(sp)
	lw	s6,96(sp)
	lw	s7,92(sp)
	lw	s8,88(sp)
	lw	s9,84(sp)
	lw	s10,80(sp)
	lw	s11,76(sp)
	addi	sp,sp,128
	jr	ra
.L72:
	li	a5,16384
	add	a5,s2,a5
	lw	a1,-492(a5)
	lw	a4,-488(a5)
	sw	a1,-168(a5)
	li	a5,16384
	add	a5,s2,a5
	addi	a1,a1,1
	sw	a4,-164(a5)
	srli	a5,a1,1
	bne	a5,zero,.L310
.L198:
	li	a2,1
	j	.L74
.L79:
	li	a5,16384
	add	a5,s2,a5
	lw	a3,-168(a5)
	lw	a4,-616(a5)
	beq	a3,a4,.L311
.L81:
	li	a5,16384
	add	a5,s2,a5
	li	a1,1
	sb	a1,-160(a5)
	j	.L80
.L301:
	lw	a2,-616(s3)
	lw	a3,-612(s3)
	lw	a4,-168(s3)
	lw	a5,-164(s3)
	sw	zero,-148(s3)
	sub	a4,a4,a2
	sub	a5,a5,a3
	li	a2,1
	sw	a5,-144(s3)
	mv	a1,a2
	sw	zero,-156(s3)
	sw	a4,-152(s3)
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a1,-152(s3)
	srli	a1,a1,1
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L200
	li	a4,0
.L84:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L84
	slli	a4,a4,1
	addi	a2,a4,1
.L83:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,16384
	add	a5,s2,a5
	lw	a1,-148(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L201
	li	a4,0
.L86:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L86
	slli	a4,a4,1
	addi	a2,a4,1
.L85:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,16384
	add	a5,s2,a5
	lw	a1,-144(a5)
	srli	a1,a1,1
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L202
	li	a4,0
.L88:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L88
	slli	a4,a4,1
	addi	a2,a4,1
.L87:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	j	.L82
.L308:
	li	s3,20480
	add	s3,s2,s3
	lbu	a1,-1900(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a5,-1900(s3)
	bne	a5,zero,.L312
.L155:
	li	s3,20480
	add	s3,s2,s3
	lbu	a1,-1892(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a5,-1892(s3)
	bne	a5,zero,.L313
.L157:
	li	s3,20480
	add	s3,s2,s3
	lbu	a1,-1890(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a5,-1890(s3)
	bne	a5,zero,.L314
.L159:
	li	s3,20480
	add	s3,s2,s3
	lbu	a1,-1864(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a5,-1864(s3)
	bne	a5,zero,.L315
.L169:
	li	s3,20480
	add	s3,s2,s3
	lbu	a1,-1852(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a1,-1851(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a1,-1850(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a1,-1849(s3)
	li	a2,1
	mv	a3,s1
	mv	a0,a2
	call	h265PutBits.part.0
	lbu	a5,-1849(s3)
	bne	a5,zero,.L316
.L174:
	li	s3,20480
	add	s3,s2,s3
	lbu	a1,-1832(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a1,-1830(s3)
	li	a2,1
	mv	a3,s1
	mv	a0,a2
	call	h265PutBits.part.0
	lbu	a5,-1830(s3)
	beq	a5,zero,.L153
	lw	a4,-1812(s3)
	li	a5,1
	li	a2,256
	li	a3,2
	sb	a5,-1826(s3)
	sw	a5,-1816(s3)
	sw	zero,-1824(s3)
	sh	a2,-1828(s3)
	sw	a3,-1820(s3)
	li	a5,9
	bgeu	a4,a5,.L184
	mv	a4,a5
.L184:
	li	a5,20480
	sw	a4,-1812(s3)
	add	a5,s2,a5
	lw	a4,-1808(a5)
	li	a3,8
	bgeu	a4,a3,.L185
	mv	a4,a3
.L185:
	li	a2,1
	sw	a4,-1808(a5)
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	li	s3,20480
	call	h265PutBits.part.0
	add	s3,s2,s3
	lbu	a1,-1827(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a1,-1826(s3)
	li	a2,1
	mv	a3,s1
	mv	a0,a2
	call	h265PutBits.part.0
	lw	a1,-1824(s3)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L227
	li	a4,0
.L187:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L187
	slli	a4,a4,1
	addi	a2,a4,1
.L186:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lw	a1,-1820(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L228
	li	a4,0
.L189:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L189
	slli	a4,a4,1
	addi	a2,a4,1
.L188:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lw	a1,-1816(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L229
	li	a4,0
.L191:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L191
	slli	a4,a4,1
	addi	a2,a4,1
.L190:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lw	a1,-1812(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L230
	li	a4,0
.L193:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L193
	slli	a4,a4,1
	addi	a2,a4,1
.L192:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lw	a1,-1808(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L231
	li	a4,0
.L195:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L195
	slli	a4,a4,1
	addi	a2,a4,1
.L194:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	j	.L153
.L307:
	li	a2,1
	sw	zero,12(s3)
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	j	.L113
.L304:
	lw	a1,-12(s3)
	srli	a5,a1,1
	addi	s10,a1,-1
	beq	a5,zero,.L215
	li	a4,0
.L117:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L117
	slli	a4,a4,1
	addi	a2,a4,1
.L116:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	j	.L115
.L311:
	lw	a3,-164(a5)
	lw	a4,-612(a5)
	bne	a3,a4,.L81
	lbu	a1,-160(a5)
	j	.L80
.L216:
	li	a2,1
	j	.L118
.L212:
	li	a2,1
	j	.L107
.L213:
	li	a2,1
	j	.L109
.L199:
	li	a2,1
	j	.L76
.L209:
	li	a2,1
	j	.L101
.L210:
	li	a2,1
	j	.L103
.L211:
	li	a2,1
	j	.L105
.L316:
	lw	a1,-1848(s3)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L223
	li	a4,0
.L176:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L176
	slli	a4,a4,1
	addi	a2,a4,1
.L175:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lw	a1,-1844(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L224
	li	a4,0
.L178:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L178
	slli	a4,a4,1
	addi	a2,a4,1
.L177:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lw	a1,-1840(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L225
	li	a4,0
.L180:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L180
	slli	a4,a4,1
	addi	a2,a4,1
.L179:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lw	a1,-1836(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L226
	li	a4,0
.L182:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L182
	slli	a4,a4,1
	addi	a2,a4,1
.L181:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	j	.L174
.L315:
	lw	a1,-1860(s3)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L221
	li	a4,0
.L171:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L171
	slli	a4,a4,1
	addi	a2,a4,1
.L170:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lw	a1,-1856(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L222
	li	a4,0
.L173:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L173
	slli	a4,a4,1
	addi	a2,a4,1
.L172:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	j	.L169
.L314:
	lw	a1,-1888(s3)
	mv	a3,s1
	li	a2,3
	li	a0,1
	call	h265PutBits.part.0
	lbu	a1,-1884(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a1,-1876(s3)
	li	a2,1
	mv	a3,s1
	snez	a1,a1
	mv	a0,a2
	call	h265PutBits.part.0
	lw	a1,-1876(s3)
	beq	a1,zero,.L159
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	h265PutBits.part.0
	lw	a1,-1876(s3)
	li	a5,10
	mv	a3,s1
	li	a2,8
	bgtu	a1,a5,.L161
	lla	a4,.L163
	slli	a5,a1,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L163:
	.word	.L161-.L163
	.word	.L165-.L163
	.word	.L161-.L163
	.word	.L161-.L163
	.word	.L167-.L163
	.word	.L166-.L163
	.word	.L165-.L163
	.word	.L165-.L163
	.word	.L161-.L163
	.word	.L164-.L163
	.word	.L162-.L163
	.text
.L313:
	lbu	a1,-1891(s3)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	j	.L157
.L312:
	lbu	a1,-1898(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	h265PutBits.part.0
	lbu	a4,-1898(s3)
	li	a5,255
	bne	a4,a5,.L155
	lhu	a1,-1896(s3)
	mv	a3,s1
	li	a2,8
	srli	a1,a1,8
	li	a0,1
	call	h265PutBits.part.0
	lbu	a1,-1896(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	h265PutBits.part.0
	lhu	a1,-1894(s3)
	mv	a3,s1
	li	a2,8
	srli	a1,a1,8
	li	a0,1
	call	h265PutBits.part.0
	lbu	a1,-1894(s3)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	h265PutBits.part.0
	j	.L155
.L203:
	li	a2,1
	j	.L89
.L204:
	li	a2,1
	j	.L91
.L207:
	li	a2,1
	j	.L97
.L208:
	li	a2,1
	j	.L99
.L165:
	li	a0,1
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lw	a1,-1876(a5)
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	h265PutBits.part.0
	j	.L159
.L200:
	li	a2,1
	j	.L83
.L201:
	li	a2,1
	j	.L85
.L202:
	li	a2,1
	j	.L87
.L215:
	li	a2,1
	j	.L116
.L224:
	li	a2,1
	j	.L177
.L223:
	li	a2,1
	j	.L175
.L231:
	li	a2,1
	j	.L194
.L222:
	li	a2,1
	j	.L172
.L221:
	li	a2,1
	j	.L170
.L226:
	li	a2,1
	j	.L181
.L225:
	li	a2,1
	j	.L179
.L230:
	li	a2,1
	j	.L192
.L229:
	li	a2,1
	j	.L190
.L228:
	li	a2,1
	j	.L188
.L227:
	li	a2,1
	j	.L186
.L131:
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	addi	a4,s5,1
	srli	a5,a4,1
	mv	a1,a4
	bne	a5,zero,.L133
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	bne	s4,zero,.L137
	j	.L143
.L161:
	li	a1,2
	li	a0,1
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,2
	li	a0,1
	call	h265PutBits.part.0
	j	.L159
.L166:
	li	a1,6
.L299:
	li	a0,1
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,5
	li	a0,1
	call	h265PutBits.part.0
	j	.L159
.L167:
	li	a1,4
	j	.L299
.L303:
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	j	.L137
.L309:
	call	__stack_chk_fail
.L162:
	li	a1,17
	li	a0,1
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
	j	.L159
.L164:
	li	a1,14
	li	a0,1
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lbu	a1,-1884(a5)
	mv	a3,s1
	li	a2,8
	seqz	a1,a1
	addi	a1,a1,9
	li	a0,1
	call	h265PutBits.part.0
	j	.L159
	.size	H265InitSPS, .-H265InitSPS
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: tiles_enabled_flag == %d, uniform_spacing_flag == %d\n"
	.align	2
.LC6:
	.string	"column_width_minus1[%d] == %d"
	.align	2
.LC7:
	.string	"row_height_minus1[%d] == %d"
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: tiles_enabled_flag == %d, num_tile_columns_minus1 == %d, num_tile_rows_minus1 == %d, uniform_spacing_flag == %d\n"
	.text
	.align	1
	.globl	H265InitPPS
	.type	H265InitPPS, @function
H265InitPPS:
	addi	sp,sp,-64
	sw	s1,52(sp)
	li	s1,16384
	addi	s1,s1,-360
	add	s1,a0,s1
	sw	s5,36(sp)
	li	s5,16384
	sw	ra,60(sp)
	add	s5,a0,s5
	sw	s0,56(sp)
	sw	s2,48(sp)
	addi	s0,sp,64
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s6,32(sp)
	mv	s2,a0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	lw	s3,-344(s5)
	lw	s4,884(s2)
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,1
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,68
	li	a0,1
	call	h265PutBits.part.0
	li	a1,1
	mv	a0,a1
	mv	a3,s1
	li	a2,8
	call	h265PutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	sw	zero,84(s5)
	call	h265PutBits.part.0
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	sw	zero,88(s5)
	call	h265PutBits.part.0
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,92(s5)
	call	h265PutBits.part.0
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,93(s5)
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,3
	li	a1,0
	li	a0,1
	sb	zero,94(s5)
	call	h265PutBits.part.0
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,95(s5)
	call	h265PutBits.part.0
	lbu	a1,184(s2)
	li	a2,1
	mv	a3,s1
	sb	a1,96(s5)
	mv	a0,a2
	call	h265PutBits.part.0
	lbu	a1,892(s2)
	addi	a5,a1,-1
	sw	a5,100(s5)
	srli	a5,a1,1
	beq	a5,zero,.L354
	li	a2,0
.L319:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L319
	slli	a2,a2,1
	addi	a2,a2,1
.L318:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lbu	a1,893(s2)
	li	a5,16384
	add	a5,s2,a5
	addi	a4,a1,-1
	sw	a4,104(a5)
	srli	a5,a1,1
	beq	a5,zero,.L355
	li	a2,0
.L321:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L321
	slli	a2,a2,1
	addi	a2,a2,1
.L320:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	s5,16384
	add	s5,s2,s5
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	sw	zero,108(s5)
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lbu	a1,-2028(a5)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	sb	a1,112(s5)
	call	h265PutBits.part.0
	lbu	a1,832(s2)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	sb	a1,113(s5)
	call	h265PutBits.part.0
	lw	a1,288(s2)
	li	a2,1
	mv	a3,s1
	sb	a1,114(s5)
	mv	a0,a2
	andi	a1,a1,0xff
	call	h265PutBits.part.0
	lbu	a5,114(s5)
	beq	a5,zero,.L322
	lw	a5,204(s2)
	lw	a4,208(s2)
	lw	a3,1204(s5)
	addi	a5,a5,-1
	sub	a5,a5,a4
	li	a4,131072
	sw	a5,116(s5)
	addi	a4,a4,16
	beq	a3,a4,.L323
	addi	a1,a5,1
	srli	a5,a1,1
	beq	a5,zero,.L356
	li	a4,0
.L325:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L325
	slli	a4,a4,1
	addi	a2,a4,1
.L324:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
.L322:
	lw	a0,836(s2)
	li	s5,16384
	add	s5,s2,s5
	sw	a0,124(s5)
	sw	a0,120(s5)
	mv	a1,s1
	call	h265VlcSE
	lw	a0,124(s5)
	mv	a1,s1
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	call	h265VlcSE
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,128(s5)
	call	h265PutBits.part.0
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,129(s5)
	sh	zero,130(s5)
	sb	zero,133(s5)
	call	h265PutBits.part.0
	lbu	a1,130(s5)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a1,131(s5)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lbu	a1,292(s2)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	sb	a1,132(s5)
	call	h265PutBits.part.0
	lbu	a1,133(s5)
	li	a2,1
	mv	a3,s1
	mv	a0,a2
	call	h265PutBits.part.0
	lw	a4,0(s6)
	li	a5,3
	bleu	a4,a5,.L381
.L326:
	li	a4,16384
	add	a4,s2,a4
	lbu	a5,132(a4)
	bne	a5,zero,.L382
.L328:
	li	s6,16384
	li	s5,1
	add	s6,s2,s6
	mv	a2,s5
	mv	a1,s5
	mv	a0,s5
	mv	a3,s1
	sb	s5,661(s6)
	call	h265PutBits.part.0
	lbu	a1,842(s2)
	mv	a3,s1
	mv	a2,s5
	seqz	a1,a1
	sb	a1,662(s6)
	mv	a0,s5
	call	h265PutBits.part.0
	lbu	a5,662(s6)
	bne	a5,zero,.L383
.L349:
	li	s4,16384
	add	s4,s2,s4
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	sb	zero,676(s4)
	call	h265PutBits.part.0
	li	a2,1
	li	a1,0
	sb	zero,677(s4)
	mv	a3,s1
	mv	a0,a2
	call	h265PutBits.part.0
	li	a5,20480
	add	a5,s2,a5
	lw	a1,-2036(a5)
	addi	a5,a1,-2
	addi	a1,a1,-1
	sw	a5,680(s4)
	srli	a5,a1,1
	beq	a5,zero,.L361
	li	a2,0
.L352:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L352
	slli	a2,a2,1
	addi	a2,a2,1
.L351:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,16384
	add	s2,s2,a5
	li	a2,1
	mv	a0,a2
	sb	zero,684(s2)
	mv	a3,s1
	li	a1,0
	call	h265PutBits.part.0
	li	a2,1
	mv	a0,a2
	sb	zero,685(s2)
	mv	a3,s1
	li	a1,0
	call	h265PutBits.part.0
	li	a2,1
	mv	a3,s1
	mv	a1,a2
	mv	a0,a2
	call	h265PutBits.part.0
	lw	s2,-344(s2)
	li	a5,8
	andi	s4,s2,7
	sub	s4,a5,s4
	beq	s4,a5,.L353
	mv	a3,s1
	mv	a2,s4
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
	add	s2,s2,s4
.L353:
	lw	ra,60(sp)
	lw	s0,56(sp)
	sub	a0,s2,s3
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	srai	a0,a0,3
	addi	sp,sp,64
	jr	ra
.L383:
	mv	a3,s1
	mv	a2,s5
	li	a1,0
	mv	a0,s5
	sb	zero,663(s6)
	call	h265PutBits.part.0
	mv	a3,s1
	sb	zero,664(s6)
	mv	a2,s5
	mv	a0,s5
	li	a1,0
	call	h265PutBits.part.0
	lbu	a5,664(s6)
	bne	a5,zero,.L349
	li	a5,76
	mul	a5,s4,a5
	mv	a1,s1
	add	s4,s2,a5
	lw	a0,912(s4)
	sw	a0,668(s6)
	call	h265VlcSE
	lw	a0,908(s4)
	mv	a1,s1
	sw	a0,672(s6)
	call	h265VlcSE
	j	.L349
.L382:
	sw	s9,20(sp)
	lw	a1,296(s2)
	sw	a1,136(a4)
	lw	a3,300(s2)
	addi	a1,a1,1
	srli	a5,a1,1
	sw	a3,140(a4)
	lbu	a3,304(s2)
	sb	a3,144(a4)
	lbu	a3,820(s2)
	sb	a3,660(a4)
	beq	a5,zero,.L357
	li	a4,0
.L330:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L330
	slli	a4,a4,1
	addi	a2,a4,1
.L329:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	li	a5,16384
	add	a5,s2,a5
	lw	a1,140(a5)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L358
	li	a4,0
.L332:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L332
	slli	a4,a4,1
	addi	a2,a4,1
.L331:
	mv	a3,s1
	li	a0,1
	li	s9,16384
	call	h265PutBits.part.0
	add	s9,s2,s9
	lbu	a1,144(s9)
	li	a2,1
	mv	a3,s1
	mv	a0,a2
	call	h265PutBits.part.0
	lbu	a5,144(s9)
	bne	a5,zero,.L338
	sw	s7,28(sp)
	sw	s8,24(sp)
	lw	a5,136(s9)
	addi	s8,s2,308
	li	s7,0
	li	s5,2
	beq	a5,zero,.L343
.L342:
	lw	a1,0(s8)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L359
	li	a2,0
.L340:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L340
	slli	a2,a2,1
	addi	a2,a2,1
.L339:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lw	a5,0(s6)
	bleu	a5,s5,.L384
.L341:
	lw	a5,136(s9)
	addi	s7,s7,1
	addi	s8,s8,4
	bgtu	a5,s7,.L342
.L343:
	li	s9,16384
	add	s9,s2,s9
	lw	a5,140(s9)
	addi	s8,s2,564
	li	s7,0
	li	s5,2
	beq	a5,zero,.L380
.L347:
	lw	a1,0(s8)
	addi	a1,a1,1
	srli	a5,a1,1
	beq	a5,zero,.L360
	li	a2,0
.L345:
	srli	a5,a5,1
	addi	a2,a2,1
	bne	a5,zero,.L345
	slli	a2,a2,1
	addi	a2,a2,1
.L344:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lw	a5,0(s6)
	bleu	a5,s5,.L385
.L346:
	lw	a5,140(s9)
	addi	s7,s7,1
	addi	s8,s8,4
	bgtu	a5,s7,.L347
.L380:
	lw	s7,28(sp)
	lw	s8,24(sp)
.L338:
	li	s5,16384
	add	s5,s2,s5
	lbu	a1,660(s5)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a4,0(s6)
	li	a5,3
	bleu	a4,a5,.L386
	lw	s9,20(sp)
	j	.L328
.L323:
	li	a2,1
	sw	zero,116(s5)
	mv	a1,a2
	j	.L324
.L359:
	li	a2,1
	j	.L339
.L360:
	li	a2,1
	j	.L344
.L354:
	li	a2,1
	j	.L318
.L355:
	li	a2,1
	j	.L320
.L361:
	li	a2,1
	j	.L351
.L358:
	li	a2,1
	j	.L331
.L357:
	li	a2,1
	j	.L329
.L356:
	li	a2,1
	j	.L324
.L385:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1099
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,0(s8)
	mv	a1,s7
	lla	a0,.LC7
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L346
.L384:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1095
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,0(s8)
	mv	a1,s7
	lla	a0,.LC6
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L341
.L381:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lbu	a6,144(s5)
	lbu	a5,132(s5)
	li	a4,1080
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	j	.L326
.L386:
	lbu	a4,144(s5)
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,12(a3)
	lw	a7,140(s5)
	lw	a6,136(s5)
	lbu	a5,132(s5)
	lla	a3,.LANCHOR0+20
	sw	a4,0(sp)
	lla	a2,.LC0
	li	a4,1104
	lla	a0,.LC8
	call	_printk
	lw	s9,20(sp)
	j	.L328
	.size	H265InitPPS, .-H265InitPPS
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: SeiData[%d] is NULL!\n"
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: SeiData[%d] nlength:%d, pBuffer:%p\n"
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: p_sei->nDataLen is too long, malloc bigger buffer[%d]\n"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: \033[40;31mp_enc->slice_header_data.pBuffer MALLOC failed\033[0m\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: sei_type(%d) is not support, now is changed to be 5!\n"
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: The ValidSize of VBV may be not enouth to save the SEI[%d]!\n"
	.text
	.align	1
	.globl	h265CheckSei
	.type	h265CheckSei, @function
h265CheckSei:
	addi	sp,sp,-80
	sw	s3,60(sp)
	li	s3,16384
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s7,44(sp)
	addi	s0,sp,80
	add	s3,a0,s3
	mv	s2,a0
	lw	a0,1208(s3)
	li	s5,40960
	addi	s5,s5,-1584
	lw	s7,24(s2)
	add	s5,s2,s5
	call	BitStreamFreeBufferSize
	mv	s4,a0
	li	s1,40960
	mv	a0,s5
	call	mutex_lock
	add	s1,s2,s1
	lw	a5,-1600(s1)
	sw	zero,-1604(s1)
	bne	a5,zero,.L426
.L388:
	mv	a0,s5
	call	mutex_unlock
	li	a5,40960
	add	a5,s2,a5
	lw	a4,-1604(a5)
	beq	a4,zero,.L408
	li	a4,16384
	add	s2,s2,a4
	lw	a3,-304(s2)
	sw	a3,-1556(a5)
	lw	a4,-300(s2)
	sw	zero,-1560(a5)
	sw	zero,-1552(a5)
	sub	a4,a4,a3
	sw	a4,-1564(a5)
.L387:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s7,44(sp)
	addi	sp,sp,80
	jr	ra
.L408:
	sw	zero,-1556(a5)
	sw	zero,-1564(a5)
	sw	zero,-1552(a5)
	sw	zero,-1560(a5)
	j	.L387
.L426:
	sw	s9,36(sp)
	sw	s8,40(sp)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a5,-1600(s1)
	sw	a0,-72(s0)
	sw	a1,-76(s0)
	li	s9,0
	beq	a5,zero,.L390
	sw	s11,28(sp)
	li	s11,4096
	addi	a5,s11,-576
	sw	s6,48(sp)
	sw	s10,32(sp)
	li	s6,40960
	li	s10,-2139062272
	addi	s6,s6,-1544
	sw	a5,-80(s0)
	addi	a5,s10,129
	add	s6,s2,s6
	sw	a5,-68(s0)
.L407:
	lw	a7,-1596(s1)
	slli	a5,s9,4
	lw	t1,160(s2)
	lw	a4,-1604(s1)
	add	s8,a7,a5
	lw	a6,8(s8)
	add	s11,t1,a4
	addi	a5,s11,32
	add	a5,a5,a6
	bgeu	a5,s4,.L391
	beq	s8,zero,.L427
	beq	a6,zero,.L395
	lw	a5,0(s8)
	beq	a5,zero,.L395
	lla	s10,n_buf_len.6
	lw	a2,0(s10)
	addi	a5,a2,-25
	bleu	a6,a5,.L398
	lw	a0,-304(s3)
	beq	a0,zero,.L399
	call	kfree
	sw	zero,-304(s3)
	sw	zero,-300(s3)
	lw	a6,8(s8)
.L399:
	lw	a5,-68(s0)
	addi	a2,a6,16
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	mulhu	a2,a2,a5
	addi	a6,a6,25
	li	a5,5
	srli	a2,a2,7
	add	a2,a2,a6
	sw	a2,0(s10)
	bleu	a4,a5,.L428
.L398:
	lw	a0,-304(s3)
	beq	a0,zero,.L429
.L400:
	li	a1,0
	call	memset
	lw	a5,-304(s3)
	sw	zero,-292(s3)
	sw	zero,-296(s3)
	sw	a5,-300(s3)
	lw	a5,12(s8)
	li	a4,5
	beq	a5,a4,.L424
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	bleu	a3,a4,.L430
.L404:
	li	a5,5
	sw	a5,12(s8)
.L424:
	mv	a1,s8
	mv	a0,s2
	call	_h265EncSeiType5
	add	s11,s11,a0
.L394:
	bltu	s4,s11,.L431
.L405:
	lw	a5,-1604(s1)
	mv	a1,a0
	li	a2,39
	add	a5,a5,a0
	sw	a5,-1604(s1)
	mv	a0,s6
	call	BitstreamUpdatePackInfo
	lw	a5,-1600(s1)
	addi	s9,s9,1
	bgtu	a5,s9,.L407
.L423:
	lw	s6,48(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
.L390:
	call	ktime_get
	li	a5,4096
	li	a2,1000
	li	a3,0
	add	s7,s7,a5
	call	__divdi3
	lw	a5,-72(s0)
	sub	s8,a0,a5
	lw	a5,-76(s0)
	sgtu	a0,s8,a0
	sw	s8,-32(s7)
	sub	a1,a1,a5
	sub	a1,a1,a0
	li	a5,40960
	sw	a1,-28(s7)
	add	a5,s2,a5
	sw	zero,-1600(a5)
	lw	s8,40(sp)
	lw	s9,36(sp)
	j	.L388
.L395:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L432
.L393:
	li	a0,0
.L433:
	bgeu	s4,s11,.L405
.L431:
	li	a5,16384
	add	a5,s2,a5
	lw	a1,-292(a5)
	li	a2,16384
	addi	a2,a2,-312
	neg	a0,a0
	add	a2,s2,a2
	call	EntropySeek
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L423
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1288
	mv	a5,s9
.L425:
	lla	a3,.LANCHOR0+44
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	lw	s6,48(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
	j	.L390
.L427:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bgtu	a4,a5,.L393
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1221
	mv	a5,s9
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC9
	call	_printk
	li	a0,0
	j	.L433
.L429:
	lw	a1,-80(s0)
	mv	a0,a2
	call	__kmalloc
	sw	a0,-304(s3)
	beq	a0,zero,.L434
	lw	a2,0(s10)
	sw	a0,-312(s3)
	add	a5,a0,a2
	sw	a5,-308(s3)
	j	.L400
.L391:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L423
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1294
	mv	a5,s9
	j	.L425
.L434:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	addi	s11,s11,-1
	bleu	a4,a5,.L435
	li	a0,-1
	j	.L394
.L435:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1239
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	li	a0,-1
	j	.L394
.L428:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1233
	mv	a5,a2
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	lw	a2,0(s10)
	j	.L398
.L430:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+32
	li	a4,1257
	lla	a2,.LC0
	lla	a0,.LC13
	call	_printk
	j	.L404
.L432:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,0(s8)
	mv	a5,s9
	li	a4,1223
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC10
	call	_printk
	li	a0,0
	j	.L433
	.size	h265CheckSei, .-h265CheckSei
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"first_slice_segment_in_pic_flag == %d"
	.align	2
.LC16:
	.string	"no_output_of_prior_pics_flag == 0"
	.align	2
.LC17:
	.string	"slice_pic_parameter_set_id == 0"
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: tile_width_ctu=%d, tile_height_ctu=%d, base_config.nDstWidth=%d, ctu_size=%d\n"
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: Calculated ctb_addr=%d for tile_row=%d, tile_col=%d\n"
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: Non-uniform: cumulative_width=%d, cumulative_height=%d, total_width_ctu=%d, ctb_addr=%d\n"
	.align	2
.LC21:
	.string	"max_ctb_addr=%d, actual_width_ctu=%d, actual_height_ctu=%d, bits_len=%d"
	.align	2
.LC22:
	.string	"slice_segment_address == %d, tile_row=%d, tile_col=%d"
	.align	2
.LC23:
	.string	"slice_reserved_flag[%d] == 0"
	.align	2
.LC24:
	.string	"header_slice_type == %d"
	.align	2
.LC25:
	.string	"pic_output_flag == 1"
	.align	2
.LC26:
	.string	"slice_pic_order_cnt_lsb == %d"
	.align	2
.LC27:
	.string	"short_term_ref_pic_set_sps_flag == %d"
	.align	2
.LC28:
	.string	"pos %d, poc %d"
	.align	2
.LC29:
	.string	"%d <- inter_ref_pic_set_prediction_flag"
	.align	2
.LC30:
	.string	"%d <- delta_idx_minux1"
	.align	2
.LC31:
	.string	"%d <- delta_rps_sign"
	.align	2
.LC32:
	.string	"%d <- abs_delta_rps_minus1"
	.align	2
.LC33:
	.string	"%d <- used_by_curr_pic_flag"
	.align	2
.LC34:
	.string	"%d <- use_delta_flag"
	.align	2
.LC35:
	.string	"%d <- num_negative_pics"
	.align	2
.LC36:
	.string	"%d <- num_positive_pics"
	.align	2
.LC37:
	.string	"%d <- delta_poc_s0_minus1"
	.align	2
.LC38:
	.string	"%d <- used_by_curr_pic_s0_flag"
	.align	2
.LC39:
	.string	"%d <- delta_poc_s1_minus1"
	.align	2
.LC40:
	.string	"%d <- used_by_curr_pic_s1_flag"
	.align	2
.LC41:
	.string	"short_term_ref_pic_set_idx == %d"
	.align	2
.LC42:
	.string	"num_long_term_sps == %d"
	.align	2
.LC43:
	.string	"num_long_term_pics == %d"
	.align	2
.LC44:
	.string	"poc_lsb_lt[%d] == %d"
	.align	2
.LC45:
	.string	"used_by_curr_pic_lt_flag == %d"
	.align	2
.LC46:
	.string	"delta_poc_msb_present_flag == %d"
	.align	2
.LC47:
	.string	"slice_temporal_mvp_enabled_flag == %d"
	.align	2
.LC48:
	.string	"slice_sao_luma_flag == %d"
	.align	2
.LC49:
	.string	"slice_sao_chroma_flag == %d"
	.align	2
.LC50:
	.string	"num_ref_idx_active_override_flag == %d"
	.align	2
.LC51:
	.string	"num_ref_idx_l0_active_minus1 == %d"
	.align	2
.LC52:
	.string	"cabac_init_flag == %d"
	.align	2
.LC53:
	.string	"colocated_ref_idx == %d"
	.align	2
.LC54:
	.string	"five_minus_max_num_merge_cand == %d"
	.align	2
.LC55:
	.string	"*slice_qp_delta == %d, slice_qp = %d, init = %d"
	.align	2
.LC56:
	.string	"slice_cb_qp_offset == %d"
	.align	2
.LC57:
	.string	"slice_cr_qp_offset == %d"
	.align	2
.LC58:
	.string	"slice_loop_filter_across_slices_enabled_flag == %d"
	.align	2
.LC59:
	.string	"p_header->nBitOffset = %d"
	.text
	.align	1
	.globl	H265ConfigSliceHeader
	.type	H265ConfigSliceHeader, @function
H265ConfigSliceHeader:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s1,148(sp)
	sw	s2,144(sp)
	sw	s3,140(sp)
	sw	s4,136(sp)
	sw	ra,156(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	sw	s7,124(sp)
	sw	s8,120(sp)
	addi	s0,sp,160
	lw	s8,884(a0)
	li	s3,76
	addi	s4,a0,896
	mul	s3,s8,s3
	lw	s7,296(a0)
	lw	a5,300(a0)
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	li	s1,16384
	addi	s7,s7,1
	addi	a5,a5,1
	addi	s1,s1,-336
	li	a4,1
	mv	s2,a0
	add	s3,s4,s3
	lw	a3,24(s3)
	lw	s5,0(s3)
	mul	s7,s7,a5
	sw	a3,-120(s0)
	add	s1,a0,s1
	beq	s5,a4,.L437
	li	s5,2
.L437:
	li	s6,16384
	add	s6,s2,s6
	lw	a0,-328(s6)
	beq	a0,zero,.L656
.L438:
	li	a2,256
	li	a1,0
	sw	s9,116(sp)
	sw	s10,112(sp)
	sw	s11,108(sp)
	call	memset
	li	a5,16384
	add	a5,s2,a5
	lw	a4,-328(a5)
	sw	zero,-316(a5)
	sw	zero,-320(a5)
	sw	a4,-324(a5)
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,0
	li	a0,0
	call	h265PutBits.part.0
	mv	a3,s1
	li	a2,8
	li	a1,1
	li	a0,0
	call	h265PutBits.part.0
	lw	s6,0(s3)
	li	a5,18
	beq	s6,a5,.L584
	li	a1,2
	beq	s6,a1,.L657
	li	a5,241
	li	s6,238
	sw	a5,-116(s0)
.L441:
	mv	a3,s1
	li	a2,8
	li	a0,1
	call	h265PutBits.part.0
	li	a1,1
	mv	a3,s1
	mv	a0,a1
	li	a2,8
	call	h265PutBits.part.0
	lbu	a5,292(s2)
	beq	a5,zero,.L586
	li	a5,20480
	add	a5,s2,a5
	lw	s9,1644(a5)
	remu	s9,s9,s7
	seqz	s9,s9
	mv	s10,s9
.L442:
	li	a2,1
	mv	a3,s1
	mv	a0,a2
	mv	a1,s10
	call	h265PutBits.part.0
	lla	s11,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s11)
	li	a4,2
	bleu	a3,a4,.L658
.L443:
	lw	a4,-116(s0)
	li	a5,7
	bleu	a4,a5,.L659
.L445:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L660
.L447:
	bne	s9,zero,.L466
	li	a5,20480
	add	a5,s2,a5
	lw	a5,1644(a5)
	lw	a0,296(s2)
	lbu	a4,304(s2)
	remu	a5,a5,s7
	addi	t3,a0,1
	lw	a1,0(s11)
	divu	s9,a5,t3
	remu	s10,a5,t3
	bne	a4,zero,.L449
	li	a2,0
	beq	s10,zero,.L451
	slli	a6,s10,2
	add	a6,a6,s2
	mv	a4,s2
	li	a2,0
.L455:
	lw	a3,308(a4)
	addi	a4,a4,4
	addi	a3,a3,1
	add	a2,a2,a3
	bne	a6,a4,.L455
.L451:
	bltu	a5,t3,.L587
	addi	a3,s2,564
	li	a6,0
	li	a5,0
.L457:
	lw	a4,0(a3)
	addi	a5,a5,1
	addi	a3,a3,4
	addi	a4,a4,1
	add	a6,a6,a4
	bgtu	s9,a5,.L457
.L456:
	slli	a0,a0,2
	addi	t5,s2,312
	addi	a5,s2,308
	add	t4,t5,a0
	mv	a4,a5
	li	a7,0
.L458:
	lw	a3,0(a4)
	addi	a4,a4,4
	addi	a3,a3,1
	add	a7,a7,a3
	bne	t4,a4,.L458
	mul	s7,a7,a6
	li	a4,3
	add	s7,s7,a2
	bleu	a1,a4,.L661
.L459:
	add	a3,t5,a0
	li	a6,0
.L460:
	lw	a4,0(a5)
	addi	a5,a5,4
	addi	a4,a4,1
	add	a6,a6,a4
	bne	a3,a5,.L460
	lw	a3,300(s2)
	addi	a4,s2,568
	addi	a5,s2,564
	slli	a3,a3,2
	add	a3,a3,a4
	li	t3,0
.L462:
	lw	a4,0(a5)
	addi	a5,a5,4
	addi	a4,a4,1
	add	t3,t3,a4
	bne	a3,a5,.L462
	mul	t4,t3,a6
	li	a7,0
	addi	t4,t4,-1
	mv	a5,t4
	beq	t4,zero,.L662
.L463:
	srli	a5,a5,1
	addi	a7,a7,1
	bne	a5,zero,.L463
	li	a5,2
	mv	a2,a7
	bleu	a1,a5,.L464
.L465:
	mv	a3,s1
	mv	a1,s7
	li	a0,1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L663
.L466:
	li	s7,16384
	add	s7,s2,s7
	lbu	a5,94(s7)
	li	s10,0
	li	s9,2
	beq	a5,zero,.L471
.L468:
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	call	h265PutBits.part.0
	lw	a5,0(s11)
	bleu	a5,s9,.L664
.L467:
	lbu	a5,94(s7)
	addi	s10,s10,1
	bgtu	a5,s10,.L468
.L471:
	mv	a3,s1
	li	a2,3
	addi	a1,s5,1
	li	a0,1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L665
.L470:
	li	a5,16384
	add	a5,s2,a5
	lbu	a5,93(a5)
	bne	a5,zero,.L666
.L473:
	li	a5,20480
	add	a5,s2,a5
	lw	s9,-2016(a5)
	lbu	a5,841(s2)
	li	a0,1
	lbu	s10,840(s2)
	sw	a5,-116(s0)
	bgtu	s6,a0,.L667
.L476:
	li	a5,16384
	add	a5,s2,a5
	lbu	a4,-14(a5)
	beq	a4,zero,.L544
	lbu	a4,-172(a5)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	mv	a1,s10
	bne	a4,zero,.L545
	lw	s4,-176(a5)
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L578
	beq	s4,zero,.L544
.L689:
	lw	a1,-116(s0)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L668
.L544:
	li	a5,1
	beq	s5,a5,.L669
.L549:
	lw	a4,20(s2)
	li	a5,16384
	add	a5,s2,a5
	lw	s3,108(a5)
	ble	a4,zero,.L565
	addi	a4,a4,-26
	sub	s3,a4,s3
.L566:
	mv	a1,s1
	mv	a0,s3
	call	h265VlcSE
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L670
.L567:
	li	a5,16384
	add	a5,s2,a5
	lbu	a5,128(a5)
	bne	a5,zero,.L671
.L569:
	li	a5,16384
	add	a5,s2,a5
	lbu	a5,661(a5)
	bne	a5,zero,.L672
.L573:
	li	a5,16384
	add	a5,s2,a5
	lhu	a5,132(a5)
	bne	a5,zero,.L673
.L575:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L674
.L576:
	li	a5,16384
	add	a5,s2,a5
	lw	a2,-320(a5)
	li	a5,8
	andi	a2,a2,7
	sub	a2,a5,a2
	beq	a2,a5,.L577
	mv	a3,s1
	li	a1,0
	li	a0,1
	call	h265PutBits.part.0
.L577:
	li	a5,16384
	add	a5,s2,a5
	lw	a0,-316(a5)
	lw	s9,116(sp)
	lw	s10,112(sp)
	lw	s11,108(sp)
.L436:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L675
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	lw	s4,136(sp)
	lw	s5,132(sp)
	lw	s6,128(sp)
	lw	s7,124(sp)
	lw	s8,120(sp)
	addi	sp,sp,160
	jr	ra
.L657:
	li	a5,5
	li	a1,42
	sw	a5,-116(s0)
	j	.L441
.L586:
	li	s10,1
	mv	s9,s10
	j	.L442
.L667:
	lw	a1,4(s3)
	li	a5,4096
	add	a5,s2,a5
	mv	a3,s1
	li	a2,8
	lbu	s6,1740(a5)
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L676
.L477:
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	mv	a1,s6
	call	h265PutBits.part.0
	lw	a5,0(s11)
	li	s7,2
	bleu	a5,s7,.L677
	beq	s6,zero,.L678
.L479:
	li	a5,16384
	add	a5,s2,a5
	lw	a4,4(a5)
	li	a5,1
	bleu	a4,a5,.L497
	andi	a4,a4,255
	li	a2,0
	li	a3,8
.L525:
	sra	a5,a4,a2
	beq	a5,zero,.L524
	addi	a2,a2,1
	bne	a2,a3,.L525
	andi	s4,s8,255
.L581:
	mv	a3,s1
	mv	a1,s4
	li	a0,1
	call	h265PutBits.part.0
.L527:
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L679
.L497:
	li	a5,16384
	add	a5,s2,a5
	lbu	a4,8(a5)
	beq	a4,zero,.L540
	lbu	a4,36(s3)
	lw	a5,12(a5)
	snez	a4,a4
	sw	a4,-124(s0)
	bne	a5,zero,.L680
.L532:
	lw	a5,-124(s0)
	mv	a3,s1
	li	a0,1
	slli	a2,a5,1
	addi	a1,a5,1
	addi	a2,a2,1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L681
.L534:
	li	s7,16384
	add	s7,s2,s7
	li	a5,0
	li	s4,2
.L541:
	lw	a4,-124(s0)
	bgeu	a5,a4,.L540
	lw	a2,-132(s7)
	addi	a2,a2,4
	andi	a2,a2,0xff
	beq	a2,zero,.L535
	lw	a1,40(s3)
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
.L535:
	lw	a5,0(s11)
	bleu	a5,s4,.L682
.L536:
	lw	a2,56(s3)
	beq	a2,zero,.L597
	lw	a0,4(s3)
	lw	a1,40(s3)
	addi	a4,s3,60
	li	a3,0
	j	.L538
.L683:
	addi	a3,a3,1
	addi	a4,a4,8
	beq	a3,a2,.L597
.L538:
	lw	a5,0(a4)
	add	a5,a0,a5
	bne	a5,a1,.L683
	li	s6,1
.L537:
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	mv	a1,s6
	call	h265PutBits.part.0
	lw	a5,0(s11)
	bleu	a5,s4,.L684
.L539:
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	call	h265PutBits.part.0
	lw	a5,0(s11)
	bleu	a5,s4,.L685
.L540:
	li	a5,16384
	add	a5,s2,a5
	lbu	a5,80(a5)
	beq	a5,zero,.L476
	li	a2,1
	andi	s4,s9,255
	mv	a1,s4
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L476
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1634
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s4
	lla	a0,.LC47
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L476
.L597:
	li	s6,0
	j	.L537
.L565:
	lw	a5,1256(a5)
	addi	a5,a5,-26
	sub	s3,a5,s3
	j	.L566
.L584:
	li	a5,3
	li	a1,38
	li	s6,0
	sw	a5,-116(s0)
	j	.L441
.L666:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L473
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1536
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC25
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L473
.L673:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	j	.L575
.L659:
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L445
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1440
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC16
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L445
.L672:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L573
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1756
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a1,1
	lla	a0,.LC58
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L573
.L671:
	lw	a0,836(s2)
	mv	a1,s1
	call	h265VlcSE
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L686
.L570:
	lw	a0,836(s2)
	mv	a1,s1
	call	h265VlcSE
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L569
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1737
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,836(s2)
	lla	a0,.LC57
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L569
.L656:
	lw	a0,kmalloc_caches+32
	li	a1,4096
	addi	a1,a1,-576
	li	a2,256
	call	kmalloc_trace
	sw	a0,-328(s6)
	bne	a0,zero,.L438
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L687
	li	a0,-1
	j	.L436
.L449:
	li	a5,16384
	add	a5,s2,a5
	lw	a4,200(s2)
	lw	a6,-612(a5)
	lw	a7,-616(a5)
	li	t4,3
	add	a6,a4,a6
	addi	a6,a6,-1
	divu	a6,a6,a4
	add	a5,a7,a4
	addi	a5,a5,-1
	divu	a5,a5,a4
	mul	s7,t3,a6
	mul	s7,s7,s9
	add	s7,s7,s10
	mul	s7,s7,a5
	bleu	a1,t4,.L688
.L452:
	li	a5,16384
	add	a5,s2,a5
	lw	a6,-616(a5)
	lw	a3,-612(a5)
	lw	a5,300(s2)
	li	a7,0
	addi	a5,a5,1
	divu	a6,a6,a4
	divu	a4,a3,a4
	mul	a6,a6,t3
	mul	t3,a4,a5
	mul	t4,t3,a6
	addi	t4,t4,-1
	mv	a5,t4
	bne	t4,zero,.L463
.L662:
	li	a5,2
	bleu	a1,a5,.L589
	li	a2,1
	j	.L465
.L545:
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L544
	li	s4,0
.L578:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1643
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC48
	mv	a1,s10
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	bne	s4,zero,.L689
	j	.L544
.L669:
	lw	s6,24(s3)
	lbu	s4,892(s2)
	mv	a3,s1
	mv	a2,s5
	sub	s3,s6,s4
	snez	s3,s3
	mv	a1,s3
	mv	a0,s5
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L690
.L550:
	lw	a5,-120(s0)
	addi	s3,a5,-1
	bne	s6,s4,.L691
.L552:
	li	a5,16384
	add	a5,s2,a5
	lbu	a5,96(a5)
	bne	a5,zero,.L692
.L557:
	andi	s9,s9,0xff
	beq	s9,zero,.L560
	bne	s3,zero,.L693
.L560:
	li	a5,20480
	add	a5,s2,a5
	lw	a5,-2032(a5)
	li	a1,6
	sub	a1,a1,a5
	srli	a5,a1,1
	beq	a5,zero,.L600
	li	a4,0
.L563:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L563
	slli	a4,a4,1
	addi	a2,a4,1
.L562:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L549
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1718
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a5,20480
	add	a5,s2,a5
	lw	a5,-2032(a5)
	li	a1,5
	lla	a0,.LC54
	sub	a1,a1,a5
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L549
.L691:
	srli	a5,a5,1
	beq	a5,zero,.L599
	li	a4,0
.L554:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L554
	slli	a4,a4,1
	addi	a2,a4,1
.L553:
	lw	a1,-120(s0)
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L552
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1663
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s3
	lla	a0,.LC51
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L552
.L680:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L532
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1578
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a1,0
	lla	a0,.LC42
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L532
.L692:
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	li	a1,0
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L557
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1685
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a1,0
	lla	a0,.LC52
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L557
.L678:
	lw	s6,884(s2)
.L481:
	li	a5,76
	mul	s6,s6,a5
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	add	s4,s4,s6
	lbu	s6,44(s4)
	mv	a1,s6
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L694
.L483:
	bne	s6,zero,.L695
	lw	a6,56(s4)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	beq	a6,zero,.L500
	addi	s4,s4,60
	sw	zero,-124(s0)
	li	s7,0
	li	a5,0
	li	a2,1
.L503:
	lw	a4,4(s4)
	addi	a3,a4,-1
	bgtu	a3,a2,.L501
	lw	a3,0(s4)
	blt	a3,zero,.L696
	bne	a3,zero,.L697
.L501:
	addi	a5,a5,1
	addi	s4,s4,8
	bne	a5,a6,.L503
	lw	a4,-124(s0)
	addi	a1,s7,1
	srli	a5,a1,1
	addi	s4,a4,1
	srli	a6,s4,1
	beq	a5,zero,.L593
	li	a4,0
.L505:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L505
	slli	a4,a4,1
	addi	a2,a4,1
.L504:
	mv	a3,s1
	li	a0,1
	sw	a6,-128(s0)
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	lw	a6,-128(s0)
	bleu	a4,a5,.L580
.L506:
	beq	a6,zero,.L594
	li	a5,0
.L508:
	srli	a6,a6,1
	addi	a5,a5,1
	bne	a6,zero,.L508
	slli	a5,a5,1
	addi	a2,a5,1
.L507:
	mv	a1,s4
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L698
.L509:
	addi	s6,s0,-100
	li	s4,0
	beq	s7,zero,.L518
.L514:
	lw	a4,4(s6)
	lw	a5,0(s6)
	addi	a4,a4,-1
	neg	a1,a5
	seqz	a4,a4
	sw	a5,-132(s0)
	sw	a4,-128(s0)
	srli	a5,a1,1
	beq	a5,zero,.L595
	li	a4,0
.L511:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L511
	slli	a4,a4,1
	addi	a2,a4,1
.L510:
	mv	a3,s1
	li	a0,1
	call	h265PutBits.part.0
	lw	a5,0(s11)
	li	a4,2
	bleu	a5,a4,.L699
.L512:
	lw	a1,-128(s0)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a5,0(s11)
	li	a4,2
	bleu	a5,a4,.L700
.L513:
	addi	s4,s4,1
	addi	s6,s6,8
	bne	s4,s7,.L514
.L518:
	lw	a5,-124(s0)
	addi	s6,s0,-84
	li	s4,0
	li	s7,2
	beq	a5,zero,.L497
.L523:
	lw	a4,4(s6)
	lw	a7,0(s6)
	addi	a4,a4,-1
	seqz	a4,a4
	srli	a5,a7,1
	sw	a4,-128(s0)
	beq	a5,zero,.L596
	li	a4,0
.L520:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L520
	slli	a4,a4,1
	addi	a2,a4,1
.L519:
	mv	a3,s1
	mv	a1,a7
	li	a0,1
	sw	a7,-132(s0)
	call	h265PutBits.part.0
	lw	a5,0(s11)
	bleu	a5,s7,.L701
.L521:
	lw	a1,-128(s0)
	li	a2,1
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a5,0(s11)
	bleu	a5,s7,.L702
.L522:
	lw	a5,-124(s0)
	addi	s4,s4,1
	addi	s6,s6,8
	bne	s4,a5,.L523
	j	.L497
.L524:
	andi	a5,a2,0xff
	andi	s4,s8,255
	beq	a5,zero,.L527
	j	.L581
.L693:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L560
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1706
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a1,0
	lla	a0,.LC53
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L560
.L697:
	lw	a7,-124(s0)
	slli	a1,a7,3
	add	a0,a1,s0
	addi	a7,a7,1
	sw	a7,-124(s0)
	sw	a3,-84(a0)
	sw	a4,-80(a0)
	j	.L501
.L600:
	li	a2,1
	j	.L562
.L695:
	lw	s6,48(s4)
	srli	a5,s6,1
	beq	a5,zero,.L591
	li	a4,0
.L486:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L486
	slli	a4,a4,1
	addi	a2,a4,1
.L485:
	mv	a3,s1
	mv	a1,s6
	li	a0,1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L703
.L487:
	lw	a5,52(s4)
	li	a2,1
	mv	a0,a2
	srai	a4,a5,31
	xor	s7,a4,a5
	sub	s7,s7,a4
	div	a5,a5,s7
	mv	a3,s1
	sub	a5,a2,a5
	srli	s6,a5,31
	add	s6,s6,a5
	srai	s6,s6,1
	andi	a1,s6,0xff
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L704
.L488:
	srli	a5,s7,1
	beq	a5,zero,.L592
	li	a4,0
.L490:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L490
	slli	a4,a4,1
	addi	a2,a4,1
.L489:
	mv	a3,s1
	mv	a1,s7
	li	a0,1
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L705
.L491:
	lw	a4,56(s4)
	addi	a5,s4,64
	li	s7,0
	beq	a4,zero,.L497
.L496:
	lw	a7,0(a5)
	li	a3,1
	addi	s6,a7,-1
	sw	a7,-124(s0)
	bgtu	s6,a3,.L493
	seqz	s6,s6
	mv	a2,a3
	mv	a0,a3
	mv	a1,s6
	mv	a3,s1
	sw	a5,-128(s0)
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a3,2
	lw	a5,-128(s0)
	lw	a7,-124(s0)
	bleu	a4,a3,.L706
.L494:
	li	a4,1
	bne	a7,a4,.L651
.L655:
	lw	a4,56(s4)
.L493:
	addi	s7,s7,1
	addi	a5,a5,8
	bltu	s7,a4,.L496
	j	.L497
.L651:
	lw	s6,0(a5)
	li	a2,1
	mv	a3,s1
	addi	s6,s6,-2
	seqz	s6,s6
	mv	a0,a2
	mv	a1,s6
	sw	a5,-124(s0)
	call	h265PutBits.part.0
	lw	a3,0(s11)
	li	a4,2
	lw	a5,-124(s0)
	bgtu	a3,a4,.L655
	sw	a5,-124(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	lla	a3,.LANCHOR0+84
	li	a4,595
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s6
	lla	a0,.LC34
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a4,56(s4)
	lw	a5,-124(s0)
	j	.L493
.L696:
	slli	a1,s7,3
	add	a0,a1,s0
	addi	s7,s7,1
	sw	a3,-100(a0)
	sw	a4,-96(a0)
	j	.L501
.L500:
	li	a2,1
	mv	a1,a2
	mv	a0,a2
	mv	a3,s1
	sw	a6,-124(s0)
	call	h265PutBits.part.0
	lw	a4,0(s11)
	li	a5,2
	lw	a6,-124(s0)
	bleu	a4,a5,.L602
	li	s4,1
	mv	a2,s4
	sw	zero,-124(s0)
	li	s7,0
	j	.L507
.L587:
	li	a6,0
	j	.L456
.L595:
	li	a2,1
	j	.L510
.L596:
	li	a2,1
	j	.L519
.L599:
	li	a2,1
	j	.L553
.L592:
	li	a2,1
	j	.L489
.L591:
	li	a2,1
	j	.L485
.L593:
	li	a2,1
	j	.L504
.L675:
	sw	s9,116(sp)
	sw	s10,112(sp)
	sw	s11,108(sp)
	call	__stack_chk_fail
.L594:
	li	a2,1
	j	.L507
.L687:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1391
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	li	a0,-1
	j	.L436
.L698:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,638
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,-124(s0)
	lla	a0,.LC36
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L509
.L704:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,566
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s6
	lla	a0,.LC31
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L488
.L703:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,560
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	addi	a1,s6,-1
	lla	a0,.LC30
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L487
.L589:
	li	a7,1
.L464:
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	a7,-116(s0)
	sw	t4,-132(s0)
	sw	a6,-128(s0)
	sw	t3,-124(s0)
	lw	a1,8(a5)
	li	a4,1512
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a7,-116(s0)
	lw	t3,-124(s0)
	lw	a6,-128(s0)
	lw	t4,-132(s0)
	mv	a4,a7
	mv	a2,a6
	mv	a3,t3
	mv	a1,t4
	lla	a0,.LC21
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a7,-116(s0)
	mv	a2,a7
	j	.L465
.L694:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,550
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s6
	lla	a0,.LC29
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L483
.L701:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,660
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a7,-132(s0)
	lla	a0,.LC39
	addi	a1,a7,-1
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L521
.L679:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1567
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s4
	lla	a0,.LC41
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L497
.L668:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1647
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,-116(s0)
	lla	a0,.LC49
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L544
.L686:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1735
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,836(s2)
	lla	a0,.LC56
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L570
.L660:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1445
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC17
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L447
.L658:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	lla	a3,.LANCHOR0+60
	li	a4,1435
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s10
	lla	a0,.LC15
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L443
.L705:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,568
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	addi	a1,s7,-1
	lla	a0,.LC32
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L491
.L706:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	lla	a3,.LANCHOR0+84
	li	a4,586
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s6
	lla	a0,.LC33
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,-128(s0)
	lw	a7,-124(s0)
	j	.L494
.L700:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,650
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,-128(s0)
	lla	a0,.LC38
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L513
.L699:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,647
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,-132(s0)
	lla	a0,.LC37
	not	a1,a5
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L512
.L702:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,663
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,-128(s0)
	lla	a0,.LC40
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L522
.L602:
	sw	zero,-124(s0)
	li	s7,0
	li	s4,1
.L580:
	sw	a6,-128(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,636
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s7
	lla	a0,.LC35
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a6,-128(s0)
	j	.L506
.L663:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1515
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a3,s10
	mv	a2,s9
	mv	a1,s7
	lla	a0,.LC22
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L466
.L677:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1557
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s6
	lla	a0,.LC27
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lla	a5,CDC_LOG_LEVEL_NAME
	bne	s6,zero,.L479
	lw	a4,0(s11)
	lw	s6,884(s2)
	bgtu	a4,s7,.L481
	lw	a1,8(a5)
	li	a4,545
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a5,76
	mul	a5,s6,a5
	mv	a1,s6
	lla	a0,.LC28
	add	a5,s4,a5
	lw	a2,4(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L481
.L661:
	sw	t3,-116(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1490
	mv	a5,a2
	sw	s7,0(sp)
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC20
	call	_printk
	lbu	a5,304(s2)
	lw	a1,0(s11)
	lw	t3,-116(s0)
	bne	a5,zero,.L707
.L650:
	lw	a0,296(s2)
	addi	a5,s2,308
	addi	t5,s2,312
	slli	a0,a0,2
	j	.L459
.L707:
	lw	a4,200(s2)
	j	.L452
.L681:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1581
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,-124(s0)
	lla	a0,.LC43
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L534
.L682:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1603
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,40(s3)
	mv	a1,s8
	lla	a0,.LC44
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L536
.L684:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1616
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s6
	lla	a0,.LC45
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L539
.L685:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1621
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a1,0
	lla	a0,.LC46
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	li	a5,1
	j	.L541
.L690:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1659
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s3
	lla	a0,.LC50
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L550
.L664:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1526
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s10
	lla	a0,.LC23
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L467
.L665:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1530
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s5
	lla	a0,.LC24
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L470
.L670:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1728
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a5,16384
	add	a5,s2,a5
	lw	a3,108(a5)
	lw	a2,1256(a5)
	mv	a1,s3
	lla	a0,.LC55
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L567
.L674:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,216
	lla	a3,.LANCHOR0+112
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a5,16384
	add	a5,s2,a5
	lw	a1,-320(a5)
	lla	a0,.LC59
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L576
.L676:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1554
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,4(s3)
	lla	a0,.LC26
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L477
.L688:
	sw	t3,-116(s0)
	lla	t5,CDC_LOG_LEVEL_NAME
	lw	a1,12(t5)
	lla	a3,.LANCHOR0+60
	sw	a4,0(sp)
	lla	a2,.LC0
	li	a4,1463
	lla	a0,.LC18
	call	_printk
	lw	a1,0(s11)
	li	t4,3
	lw	t3,-116(s0)
	lla	t5,CDC_LOG_LEVEL_NAME
	bleu	a1,t4,.L453
	lbu	a5,304(s2)
	beq	a5,zero,.L650
	j	.L707
.L453:
	sw	t3,-116(s0)
	lw	a1,12(t5)
	mv	a5,s7
	mv	a7,s10
	mv	a6,s9
	li	a4,1468
	lla	a3,.LANCHOR0+60
	lla	a2,.LC0
	lla	a0,.LC19
	call	_printk
	lbu	a5,304(s2)
	lw	a1,0(s11)
	lw	t3,-116(s0)
	beq	a5,zero,.L650
	j	.L707
	.size	H265ConfigSliceHeader, .-H265ConfigSliceHeader
	.section	.rodata.str1.4
	.align	2
.LC60:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support now\033[0m\n"
	.text
	.align	1
	.globl	H265WriteSliceHeaderByHw
	.type	H265WriteSliceHeaderByHw, @function
H265WriteSliceHeaderByHw:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L714
	li	a0,0
	ret
.L714:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1782
	lla	a3,.LANCHOR0+128
	lla	a2,.LC0
	lla	a0,.LC60
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	H265WriteSliceHeaderByHw, .-H265WriteSliceHeaderByHw
	.section	.rodata.str1.4
	.align	2
.LC61:
	.string	"%s: %s <%s:%u>: F%d n_sum_length(%d) is larger than valid_buffer_size(%d)!\n"
	.align	2
.LC62:
	.string	"%s: %s <%s:%u>: F%d SliceHeaderLen(%d) is larger than valid_buffer_size(%d)!\n"
	.align	2
.LC63:
	.string	"%s: %s <%s:%u>: \033[40;31mvbv buffer ring, len0 = %d, len1 = %d\033[0m\n"
	.text
	.align	1
	.globl	H265WriteSliceHeaderBySw
	.type	H265WriteSliceHeaderBySw, @function
H265WriteSliceHeaderBySw:
	addi	sp,sp,-48
	sw	s1,36(sp)
	li	s1,16384
	add	s1,a0,s1
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	mv	s3,a0
	lw	a0,1208(s1)
	call	BitStreamWriteOffset
	mv	s5,a0
	lw	a0,1208(s1)
	call	BitStreamFreeBufferSize
	li	a4,40960
	add	a4,s3,a4
	lw	a2,-1604(a4)
	lw	a3,1220(s1)
	lw	a4,1224(s1)
	lw	s6,116(s3)
	lw	s8,-316(s1)
	add	s7,a4,s5
	mv	s2,a0
	add	a4,a4,a3
	beq	a2,zero,.L716
	lw	a2,-292(s1)
	add	s8,a2,s8
	bltu	a0,s8,.L731
	add	a5,s7,s8
	lw	a1,-304(s1)
	bgtu	a4,a5,.L732
	sw	s9,4(sp)
	sub	s9,a3,s5
	bltu	a2,s9,.L733
	sub	a5,a2,a3
	mv	a0,s7
	mv	a2,s9
	add	s5,a5,s5
	call	memcpy
	li	a3,4
	mv	a2,s9
	mv	a1,s7
	mv	a0,s6
	call	__EncAdapterMemFlushCache
	lw	a1,-304(s1)
	lw	a0,1224(s1)
	mv	a2,s5
	add	a1,a1,s9
	call	memcpy
	lw	a0,1224(s1)
	lw	a2,-316(s1)
	lw	a1,-328(s1)
	add	a0,a0,s5
	call	memcpy
	lw	a2,-316(s1)
	lw	a1,1224(s1)
	mv	a0,s6
	add	a2,s5,a2
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	s4,-316(s1)
	lw	s9,4(sp)
	add	s4,s5,s4
.L720:
	sub	a5,s2,s8
	add	a5,a5,s4
	slli	a5,a5,3
	slli	a3,s4,3
	j	.L722
.L716:
	bltu	a0,s8,.L734
	add	a5,s7,s8
	bgtu	a4,a5,.L735
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sub	s4,s8,a3
	li	a5,6
	add	s4,s4,s5
	sub	s1,a3,s5
	bleu	a4,a5,.L736
.L727:
	li	s5,16384
	add	s5,s3,s5
	lw	a1,-328(s5)
	mv	a2,s1
	mv	a0,s7
	call	memcpy
	li	a3,4
	mv	a1,s7
	mv	a2,s1
	mv	a0,s6
	call	__EncAdapterMemFlushCache
	lw	a1,-328(s5)
	lw	a0,1224(s5)
	mv	a2,s4
	add	a1,a1,s1
	call	memcpy
	lw	a1,1224(s5)
	mv	a0,s6
	mv	a2,s4
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	s8,-316(s5)
.L726:
	add	a5,s4,s2
	sub	a5,a5,s8
	slli	a5,a5,3
	slli	a3,s4,3
.L722:
	sw	s8,72(s3)
	li	a4,268369920
	bleu	a5,a4,.L728
	li	a2,16384
	add	a2,s3,a2
	lw	a1,1204(a2)
	li	a2,135168
	addi	a2,a2,271
	bgtu	a1,a2,.L728
	mv	a5,a4
.L728:
	sw	a3,64(s3)
	sw	a5,68(s3)
	sw	s4,76(s3)
	li	a0,0
.L715:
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
.L733:
	sub	a3,s8,a3
	mv	a0,s7
	add	s4,a3,s5
	sub	s9,s9,a2
	call	memcpy
	lw	a0,-292(s1)
	lw	a1,-328(s1)
	mv	a2,s9
	add	a0,s7,a0
	call	memcpy
	lw	a2,-292(s1)
	li	a3,4
	mv	a1,s7
	add	a2,s9,a2
	mv	a0,s6
	call	__EncAdapterMemFlushCache
	lw	a1,-328(s1)
	lw	a0,1224(s1)
	mv	a2,s4
	add	a1,a1,s9
	call	memcpy
	lw	a1,1224(s1)
	mv	a0,s6
	mv	a2,s4
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	s9,4(sp)
	j	.L720
.L732:
	mv	a0,s7
	call	memcpy
	lw	a0,-292(s1)
	lw	a2,-316(s1)
	lw	a1,-328(s1)
	add	a0,s7,a0
	add	s4,s5,s8
	call	memcpy
	mv	a1,s7
	mv	a0,s6
	mv	a2,s8
	li	a3,4
	call	__EncAdapterMemFlushCache
	j	.L720
.L735:
	lw	a1,-328(s1)
	mv	a2,s8
	mv	a0,s7
	call	memcpy
	lw	a2,-316(s1)
	mv	a1,s7
	mv	a0,s6
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	s8,-316(s1)
	add	s4,s8,s5
	j	.L726
.L731:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L737
.L718:
	li	a0,-1
	j	.L715
.L734:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bgtu	a4,a5,.L718
	li	a5,20480
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,s3,a5
	lw	a1,12(a4)
	lw	a5,1644(a5)
	mv	a7,a0
	mv	a6,s8
	li	a4,1865
	lla	a3,.LANCHOR0+156
	lla	a2,.LC0
	lla	a0,.LC62
	call	_printk
	li	a0,-1
	j	.L715
.L737:
	li	a5,20480
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,s3,a5
	lw	a1,12(a4)
	lw	a5,1644(a5)
	mv	a7,a0
	mv	a6,s8
	li	a4,1820
	lla	a3,.LANCHOR0+156
	lla	a2,.LC0
	lla	a0,.LC61
	call	_printk
	li	a0,-1
	j	.L715
.L736:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	mv	a6,s4
	mv	a5,s1
	li	a4,1879
	lla	a3,.LANCHOR0+156
	lla	a2,.LC0
	lla	a0,.LC63
	call	_printk
	j	.L727
	.size	H265WriteSliceHeaderBySw, .-H265WriteSliceHeaderBySw
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 17
__FUNCTION__.5:
	.string	"_h265EncSeiType5"
	.zero	3
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 12
__FUNCTION__.9:
	.string	"H265InitPPS"
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 12
__FUNCTION__.7:
	.string	"_H265EncSei"
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 13
__FUNCTION__.8:
	.string	"h265CheckSei"
	.zero	3
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 22
__FUNCTION__.4:
	.string	"H265ConfigSliceHeader"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 25
__FUNCTION__.3:
	.string	"stRefPicSetInSliceHeader"
	.zero	3
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 14
__FUNCTION__.2:
	.string	"byteAlignment"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 25
__FUNCTION__.1:
	.string	"H265WriteSliceHeaderByHw"
	.zero	3
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 25
__FUNCTION__.0:
	.string	"H265WriteSliceHeaderBySw"
	.section	.sdata,"aw"
	.align	2
	.type	n_buf_len.6, @object
	.size	n_buf_len.6, 4
n_buf_len.6:
	.word	256
	.globl	__divdi3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
