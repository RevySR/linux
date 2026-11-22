	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC31:
	.string	"cdc"
	.align	2
.LC32:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC34:
	.string	"scaleRatio = %d\n"
	.align	2
.LC35:
	.string	"\n"
	.align	2
.LC36:
	.string	"uMethodSelect = %d\n"
	.align	2
.LC37:
	.string	"add minRatio %d\n"
	.align	2
.LC38:
	.string	"saveBitQpTh = %d, boostBitQpTh = %d\n"
	.align	2
.LC39:
	.string	"avgMovingLevel = %d\n"
	.align	2
.LC40:
	.string	"isIFrame = %d, avgqp = %d\n"
	.align	2
.LC41:
	.string	"minRatio = %d, maxRatio = %d scaleRatio = %d, bits = %d\n"
	.align	2
.LC42:
	.string	"isIFrame = %d, bits = %d\n"
	.align	2
.LC43:
	.string	"scale before bits = %d, curIAllocBits = %d, curPAllocBits = %d\n"
	.text
	.align	1
	.type	rcGetVbvOneFrameBits, @function
rcGetVbvOneFrameBits:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	ra,92(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	addi	s0,sp,96
	lbu	s6,20(a0)
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	li	s7,4096
	li	a5,2
	lw	s3,0(s8)
	mv	s1,a0
	add	s7,a0,s7
	beq	s6,a5,.L69
	lw	s2,-1892(s7)
	bleu	s3,a5,.L5
	lw	a4,252(a0)
	li	a5,6
	bne	a4,a5,.L70
.L1:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	lw	s11,44(sp)
	mv	a0,s2
	lw	s2,80(sp)
	addi	sp,sp,96
	jr	ra
.L70:
	lw	a5,-220(s7)
	lw	a0,-1876(s7)
	lw	s11,-320(s7)
	sw	a5,-72(s0)
	lw	a5,-212(s7)
	lw	s10,-316(s7)
	lw	s9,-1880(s7)
	sw	a5,-76(s0)
	call	__extendsfdf2
	lla	a5,.LC29
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	s4,-236(s7)
	lw	s5,-228(s7)
	call	__muldf3
	lla	a5,.LC30
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__truncdfsf2
	li	a5,1
	sw	a5,-84(s0)
	sw	a0,-68(s0)
	sw	zero,-80(s0)
	li	a5,0
.L16:
	bgt	s11,s9,.L14
.L76:
	bne	a5,zero,.L13
	lw	s7,.LC26
.L15:
	sub	a0,s9,s11
	call	__floatsisf
	mv	a1,s7
	call	__divsf3
	mv	a1,s4
	call	__addsf3
	li	a5,4096
	add	s7,s1,a5
	lw	a4,-360(s7)
	mv	s4,a0
	beq	a4,zero,.L17
	lw	a4,40(s7)
	li	a3,2
	beq	a4,a3,.L71
.L17:
	lw	s7,-72(s0)
	mv	a0,s4
	mv	a1,s7
	call	__gtsf2
	mv	a5,s7
	ble	a0,zero,.L72
	mv	s4,a5
.L14:
	blt	s10,s9,.L21
	sub	a0,s10,s9
	call	__floatsisf
	lw	a1,.LC26
	call	__divsf3
	mv	a1,a0
	mv	a0,s5
	call	__subsf3
	lw	s7,-76(s0)
	mv	s5,a0
	mv	a1,s7
	call	__ltsf2
	mv	a5,s7
	blt	a0,zero,.L23
	mv	a5,s5
.L23:
	mv	s5,a5
.L21:
	lw	a1,-68(s0)
	mv	a0,s4
	mv	s7,s4
	call	__gtsf2
	bgt	a0,zero,.L26
	lw	s7,-68(s0)
.L26:
	mv	a1,s5
	mv	a0,s7
	call	__ltsf2
	blt	a0,zero,.L29
	mv	s7,s5
.L29:
	mv	a0,s2
	call	__floatsisf
	mv	a1,s7
	call	__mulsf3
	call	__fixsfsi
	li	a5,256
	mv	s2,a0
	bge	a0,a5,.L31
	mv	s2,a5
.L31:
	li	a5,2
	bgtu	s3,a5,.L1
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	a5,-88(s0)
	lw	a1,8(a5)
	li	a4,1534
	lla	a3,.LANCHOR0
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a2,s10
	mv	a1,s11
	lla	a0,.LC38
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a4,0(s8)
	li	a5,2
	bgtu	a4,a5,.L1
	lw	a5,-88(s0)
	lla	a3,.LANCHOR0
	lla	a2,.LC31
	lw	a1,8(a5)
	li	a4,1536
	lla	a0,.LC32
	call	_printk
	li	a4,4096
	add	a4,s1,a4
	lw	a0,-1876(a4)
	lw	a1,.LC33
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC39
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a4,0(s8)
	li	a5,2
	bgtu	a4,a5,.L1
	lw	a5,-88(s0)
	li	a4,1537
	lla	a3,.LANCHOR0
	lw	a1,8(a5)
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,-80(s0)
	mv	a2,s9
	lla	a0,.LC40
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a4,0(s8)
	li	a5,2
	bgtu	a4,a5,.L1
	lw	a5,-88(s0)
	li	a4,1538
	lla	a3,.LANCHOR0
	lw	a1,8(a5)
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	mv	a0,s7
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s3,a0
	mv	a0,s5
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s1,a0
	mv	a0,s4
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	mv	a4,s2
	mv	a3,s3
	mv	a2,s1
	lla	a0,.LC41
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a4,0(s8)
.L35:
	li	a5,2
	bgtu	a4,a5,.L1
	lw	a5,-88(s0)
	li	a4,1566
	lla	a3,.LANCHOR0+16
	lw	a1,8(a5)
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	addi	a1,s6,-2
	seqz	a1,a1
	mv	a2,s2
	lla	a0,.LC42
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1
.L69:
	lw	s2,-1896(s7)
	bleu	s3,s6,.L73
	lw	a5,252(a0)
	li	a4,6
	bne	a5,a4,.L8
	lw	s2,-1872(s7)
	j	.L1
.L8:
	lw	a4,-224(s7)
	lw	s11,-320(s7)
	lw	s10,-316(s7)
	sw	a4,-72(s0)
	lw	a4,-216(s7)
	lw	s9,-1880(s7)
	lw	s4,-240(s7)
	lw	s5,-232(s7)
	sw	a4,-76(s0)
.L38:
	li	s7,2
	beq	a5,s7,.L74
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-1876(a5)
	lw	a1,.LC27
	call	__mulsf3
	mv	a1,a0
	lw	a0,.LC28
	call	__subsf3
	sw	a0,-68(s0)
	bleu	s3,s7,.L43
	ble	s11,s9,.L44
	li	a5,1
	sw	a5,-80(s0)
	j	.L14
.L72:
	mv	a5,s4
	mv	s4,a5
	j	.L14
.L44:
	li	a5,1
	sw	zero,-84(s0)
	sw	a5,-80(s0)
.L13:
	lw	s7,.LC25
	j	.L15
.L74:
	bleu	s3,a5,.L41
	bgt	s11,s9,.L75
	li	a5,1
	sw	a5,-80(s0)
	lw	a5,.LC24
	sw	zero,-84(s0)
	sw	a5,-68(s0)
	j	.L13
.L75:
	li	a5,1
	sw	a5,-80(s0)
	lw	a5,.LC24
	sw	a5,-68(s0)
	j	.L14
.L71:
	lw	a3,-544(s7)
	sw	a4,-88(s0)
	beq	a3,zero,.L17
	lw	a5,-84(s0)
	beq	a5,zero,.L17
	lw	s4,56(s7)
	mv	a1,s4
	call	__addsf3
	mv	a3,a0
	mv	a1,s4
	mv	a0,s5
	mv	s4,a3
	call	__addsf3
	lw	a4,-88(s0)
	mv	s5,a0
	bgtu	s3,a4,.L17
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	lla	a3,.LANCHOR0
	li	a4,1520
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,56(s7)
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC37
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s3,0(s8)
	j	.L17
.L41:
	lw	a4,.LC24
	li	a5,1
	sw	a5,-80(s0)
	sw	a4,-68(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	sw	zero,-84(s0)
	sw	a4,-88(s0)
.L12:
	sw	a5,-92(s0)
	lw	a5,-88(s0)
	li	a4,1508
	lla	a3,.LANCHOR0
	lw	a1,8(a5)
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,-68(s0)
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC34
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s3,0(s8)
	li	a4,2
	lw	a5,-92(s0)
	bgtu	s3,a4,.L16
	lw	a5,-88(s0)
	lla	a3,.LANCHOR0
	lla	a2,.LC31
	lw	a1,8(a5)
	li	a4,1509
	lla	a0,.LC32
	call	_printk
	li	a4,4096
	add	a4,s1,a4
	lw	a1,40(a4)
	lla	a0,.LC36
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-92(s0)
	lw	s3,0(s8)
	bgt	s11,s9,.L14
	j	.L76
.L43:
	li	a5,1
	lla	a4,CDC_LOG_LEVEL_NAME
	sw	a5,-80(s0)
	sw	zero,-84(s0)
	sw	a4,-88(s0)
	j	.L12
.L73:
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	a5,-88(s0)
	lw	a1,8(a5)
	li	a4,1555
	lla	a3,.LANCHOR0+16
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a3,-1892(s7)
	lw	a2,-1896(s7)
	mv	a1,s2
	lla	a0,.LC43
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,252(s1)
	li	a3,6
	lw	a4,0(s8)
	bne	a5,a3,.L39
	lw	s2,-1872(s7)
	j	.L35
.L5:
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	a5,-88(s0)
	lw	a1,8(a5)
	li	a4,1555
	lla	a3,.LANCHOR0+16
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a3,-1892(s7)
	lw	a2,-1896(s7)
	mv	a1,s2
	lla	a0,.LC43
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,252(s1)
	li	a3,6
	lw	a4,0(s8)
	beq	a5,a3,.L35
.L39:
	lbu	a2,20(s1)
	li	a1,4096
	add	a3,s1,a1
	addi	a4,a2,-2
	snez	a4,a4
	slli	a4,a4,2
	add	a4,s1,a4
	add	a4,a4,a1
	lw	a1,-224(a4)
	lw	s4,-240(a4)
	lw	s5,-232(a4)
	lw	a4,-216(a4)
	li	s7,2
	sw	a1,-72(s0)
	sw	a4,-76(s0)
	lw	s11,-320(a3)
	lw	s10,-316(a3)
	lw	s9,-1880(a3)
	lw	s3,0(s8)
	beq	a2,s7,.L38
	lw	a0,-1876(a3)
	call	__extendsfdf2
	lla	a5,.LC29
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	lla	a5,.LC30
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__truncdfsf2
	sw	a0,-68(s0)
	bleu	s3,s7,.L45
	bgt	s11,s9,.L77
	li	a5,1
	lw	s7,.LC26
	sw	a5,-84(s0)
	sw	zero,-80(s0)
	j	.L15
.L45:
	li	a5,1
	sw	a5,-84(s0)
	sw	zero,-80(s0)
	li	a5,0
	j	.L12
.L77:
	sw	zero,-80(s0)
	j	.L14
	.size	rcGetVbvOneFrameBits, .-rcGetVbvOneFrameBits
	.align	1
	.type	rcAdjustVbrSliceQp, @function
rcAdjustVbrSliceQp:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	mv	s1,a0
	mv	s2,a1
	call	rcGetVbvOneFrameBits
	li	a5,4096
	add	a5,s1,a5
	lw	a4,40(a5)
	lw	a3,-356(a5)
	bne	a4,zero,.L79
	lw	a4,-560(a5)
	bne	a4,zero,.L135
.L84:
	bne	a3,zero,.L81
	lw	a5,-360(a5)
	bne	a5,zero,.L105
.L89:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	mv	a0,s2
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L79:
	li	a2,1
	beq	a4,a2,.L136
	li	a1,2
	bne	a4,a1,.L86
	lw	a4,-560(a5)
	beq	a4,zero,.L131
	lw	a1,32(a5)
	bleu	a4,a1,.L131
	beq	a3,zero,.L137
.L81:
	li	a5,4096
	add	s1,s1,a5
	lw	a1,-16(s1)
	lw	a0,-1192(s1)
	call	__gtsf2
	ble	a0,zero,.L89
	lw	a1,-8(s1)
	lw	a0,980(s1)
	call	__gtsf2
	ble	a0,zero,.L89
	lw	a1,-1384(s1)
	lw	a0,948(s1)
	call	__gtsf2
	ble	a0,zero,.L89
	lw	a5,-628(s1)
	bltu	a5,s2,.L138
	mv	s2,a5
	j	.L89
.L135:
	bne	a3,zero,.L81
	lw	a3,-360(a5)
	beq	a3,zero,.L89
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	lw	s6,32(a5)
	li	s4,0
	li	s3,0
	sub	s6,s6,a4
	seqz	s6,s6
	j	.L88
.L136:
	lw	a4,-560(a5)
	beq	a4,zero,.L84
	bne	a3,zero,.L81
	lw	a3,-360(a5)
	beq	a3,zero,.L89
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s6,16(sp)
	sw	s5,20(sp)
	sw	s7,12(sp)
	lw	a5,32(a5)
	li	s4,0
	li	s6,0
	remu	a4,a4,a5
	seqz	s3,a4
	j	.L88
.L131:
	bne	a3,zero,.L81
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-360(a5)
	beq	a5,zero,.L89
.L105:
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s6,16(sp)
	sw	s5,20(sp)
	sw	s7,12(sp)
	li	s4,0
	li	s3,0
	li	s6,0
.L88:
	li	s5,4096
	add	s5,s1,s5
	lw	a5,-512(s5)
	lw	s7,24(s1)
	lw	a4,44(s5)
	sub	a5,s7,a5
	bleu	a5,a4,.L129
	lw	a5,48(s5)
	bgeu	a5,s2,.L129
	lw	a5,-528(s5)
	beq	a5,zero,.L96
	lw	a1,216(s5)
	lw	a0,-1384(s5)
	call	__mulsf3
	mv	a1,a0
	lw	a0,948(s5)
	call	__ltsf2
	bge	a0,zero,.L96
	addi	s2,s2,-1
.L129:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s1,36(sp)
	mv	a0,s2
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L137:
	lw	a5,-360(a5)
	beq	a5,zero,.L89
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s6,16(sp)
	sw	s5,20(sp)
	sw	s7,12(sp)
	mv	s4,a2
	li	s3,0
	li	s6,0
	j	.L88
.L138:
	mv	a5,s2
	mv	s2,a5
	j	.L89
.L96:
	li	a5,4096
	add	s1,s1,a5
	lw	a5,-544(s1)
	beq	a5,zero,.L98
	slli	a5,a5,3
	add	a5,s1,a5
	lw	a4,120(a5)
	li	a5,1
	sw	s7,-512(s1)
	add	s2,s2,a4
	sw	a5,924(s1)
	j	.L129
.L86:
	bne	a3,zero,.L81
	j	.L89
.L98:
	bne	s3,zero,.L133
	lw	a1,212(s1)
	lw	a0,-1384(s1)
	call	__mulsf3
	mv	a1,a0
	lw	a0,948(s1)
	call	__ltsf2
	bge	a0,zero,.L129
	bne	s6,zero,.L133
	beq	s4,zero,.L129
.L133:
	lw	a4,52(s1)
	li	a5,1
	sw	s7,-512(s1)
	add	s2,s2,a4
	sw	a5,924(s1)
	j	.L129
	.size	rcAdjustVbrSliceQp, .-rcAdjustVbrSliceQp
	.section	.rodata.str1.4
	.align	2
.LC44:
	.string	"isIFrame = %d, historyIdx = %d, isVaild = %d, node->qp = %d, node->actBits = %d\n"
	.align	2
.LC45:
	.string	"maxFrameNum = %d, lastIdx = %d\n"
	.align	2
.LC46:
	.string	"getLastQpAndBits frameNum = %d, qpSum = %d, bitSum = %d\n"
	.align	2
.LC47:
	.string	"rcGetVbvSliceQp: targetBits = %d, lastQp = %d, lastBits = %d, getLastInfo = %d\n"
	.align	2
.LC48:
	.string	"width = %d, height = %d, minQp = %d, maxQp = %d\n"
	.align	2
.LC52:
	.string	"LastFramefluctuation = %d, curBpp = %d, deltaRatio = %d, BppcurBppLevel = %d, deltaQp = %d, [%d,%d,%d],  qp = %d, [%d, %d, %d, %d]\n"
	.text
	.align	1
	.type	rcGetVbvSliceQp, @function
rcGetVbvSliceQp:
	addi	sp,sp,-144
	li	a5,4096
	sw	s0,136(sp)
	sw	s6,112(sp)
	sw	ra,140(sp)
	sw	s3,124(sp)
	sw	s9,100(sp)
	addi	s0,sp,144
	add	a5,a0,a5
	lw	a2,-1852(a5)
	lbu	a4,20(a0)
	li	a3,2
	lw	a2,4(a2)
	sw	a1,-72(s0)
	mv	s6,a0
	sw	a2,-68(s0)
	lw	a2,-1828(a5)
	beq	a4,a3,.L264
	li	a3,18
	beq	a4,a3,.L265
	li	a4,1
	bgt	a2,a4,.L266
.L139:
	lw	a0,-68(s0)
	lw	ra,140(sp)
	lw	s0,136(sp)
	lw	s3,124(sp)
	lw	s6,112(sp)
	lw	s9,100(sp)
	addi	sp,sp,144
	jr	ra
.L265:
	li	a3,1
	ble	a2,a3,.L139
	li	a4,4096
	addi	a4,a4,-344
	add	a4,a0,a4
	sw	s1,132(sp)
	sw	s2,128(sp)
	sw	s4,120(sp)
	sw	s5,116(sp)
	sw	s7,108(sp)
	sw	s8,104(sp)
	sw	s10,96(sp)
	sw	s11,92(sp)
	addi	s9,a4,136
	addi	s3,a4,200
	addi	a4,a4,264
	sw	a4,-92(s0)
	lw	a4,-1332(a5)
	lw	a5,-1324(a5)
	sw	a3,-76(s0)
	sw	a4,-88(s0)
	sw	a5,-84(s0)
.L144:
	li	a5,4096
	add	a5,s6,a5
	lw	t3,-1856(a5)
	lw	t4,-324(a5)
	lw	a7,-1836(a5)
	lw	a6,-252(a5)
	li	t5,0
	j	.L207
.L264:
	li	t5,1
	ble	a2,t5,.L139
	li	a4,4096
	addi	a4,a4,-344
	add	a4,a0,a4
	sw	s1,132(sp)
	sw	s2,128(sp)
	sw	s4,120(sp)
	sw	s5,116(sp)
	sw	s7,108(sp)
	sw	s8,104(sp)
	sw	s10,96(sp)
	sw	s11,92(sp)
	addi	s9,a4,136
	addi	s3,a4,200
	addi	a4,a4,264
	sw	a4,-92(s0)
	lw	a4,-1332(a5)
	lw	t3,-1860(a5)
	lw	t4,-328(a5)
	sw	a4,-88(s0)
	lw	a4,-1324(a5)
	lw	a7,-1844(a5)
	lw	a6,-256(a5)
	sw	t5,-76(s0)
	sw	a4,-84(s0)
.L207:
	li	a5,4096
	add	a5,s6,a5
	lw	s5,-312(a5)
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	ble	a6,zero,.L267
	mv	s4,a7
	sub	s11,a7,a6
	li	s7,0
	li	s2,0
	li	s8,0
	li	s10,2
.L151:
	mv	t1,s4
	bge	s4,zero,.L148
	add	t1,t4,s4
.L148:
	slli	s1,t1,1
	add	s1,s1,t1
	slli	s1,s1,3
	add	s1,t3,s1
	bleu	a5,s10,.L268
.L149:
	lw	a4,0(s1)
	addi	s4,s4,-1
	beq	a4,zero,.L150
	lw	a3,4(s1)
	lw	a4,12(s1)
	addi	s7,s7,1
	add	s8,s8,a3
	add	s2,s2,a4
.L150:
	bne	s11,s4,.L151
	li	a4,2
	beq	s7,zero,.L269
	div	a3,s8,s7
	sw	a3,-68(s0)
	div	s2,s2,s7
	bleu	a5,a4,.L270
.L154:
	lw	a5,-72(s0)
	mv	a0,a5
	bge	a5,s2,.L157
	mv	a0,s2
.L157:
	call	__floatsisf
	li	a5,4096
	add	a5,s6,a5
	lw	a4,-1824(a5)
	lw	a5,-1820(a5)
	mv	s1,a0
	mul	a0,a4,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s1
	call	__divsf3
	lw	s10,-72(s0)
	mv	a4,a0
	mv	s7,a4
	sub	s4,s10,s2
	srai	a5,s4,31
	xor	a0,a5,s4
	sub	a0,a0,a5
	call	__floatsisf
	mv	a1,s1
	call	__divsf3
	mv	s8,a0
	mv	a0,s4
	call	__floatsisf
	mv	a1,s1
	call	__divsf3
	li	a5,1
	sw	a0,-80(s0)
	sw	a5,-96(s0)
	ble	s10,s2,.L158
	li	a5,-1
	sw	a5,-96(s0)
.L158:
	li	s1,0
	bgt	s5,zero,.L160
	j	.L159
.L271:
	addi	s1,s1,1
	addi	s9,s9,4
	beq	s1,s5,.L159
.L160:
	lw	a0,0(s9)
	mv	a1,s7
	call	__gtsf2
	ble	a0,zero,.L271
.L159:
	addi	s5,s5,-1
	ble	s5,s1,.L161
	mv	s5,s1
.L161:
	slli	a5,s5,2
	sw	a5,-100(s0)
	add	a5,s3,a5
	lw	s3,0(a5)
	lw	s9,252(s6)
	mv	a1,s8
	mv	a0,s3
	addi	s10,s9,-1
	call	__ltsf2
	bge	a0,zero,.L245
	mv	a1,s3
	mv	a0,s8
	call	__subsf3
	li	a5,1
	mv	s1,a0
	li	s4,0
	bgtu	s10,a5,.L272
	lw	s9,-76(s0)
	mv	a1,s3
	mv	a0,s1
	beq	s9,zero,.L168
.L246:
	call	__gtsf2
	mv	a5,a0
	addi	s4,s4,1
	mv	a1,s3
	mv	a0,s1
	ble	a5,zero,.L162
	call	__subsf3
	mv	s1,a0
	mv	a1,s3
	mv	a0,s1
	bne	s9,zero,.L246
.L168:
	lw	a0,-80(s0)
	mv	a1,zero
	call	__ltsf2
	blt	a0,zero,.L273
.L247:
	mv	a1,s1
	mv	a0,s3
	addi	s4,s4,1
	call	__ltsf2
	bge	a0,zero,.L162
.L261:
	mv	a0,s1
	mv	a1,s3
	call	__subsf3
	mv	s1,a0
	lw	a0,-80(s0)
	mv	a1,zero
	call	__ltsf2
	bge	a0,zero,.L247
.L273:
	lw	s9,.LC49
.L178:
	mv	a1,s9
	mv	a0,s1
	call	__gtsf2
	mv	a5,a0
	mv	a1,s3
	mv	a0,s1
	ble	a5,zero,.L248
	call	__gtsf2
	mv	a5,a0
	addi	s4,s4,2
	mv	a1,s3
	mv	a0,s1
	ble	a5,zero,.L162
	call	__subsf3
	li	a5,1
	mv	s1,a0
	bgtu	s10,a5,.L168
	j	.L178
.L272:
	li	s11,6
	j	.L170
.L275:
	call	__subsf3
	mv	s1,a0
.L170:
	mv	a1,s1
	mv	a0,s3
	beq	s9,s11,.L274
.L166:
	call	__ltsf2
	mv	a5,a0
	addi	s4,s4,1
	mv	a1,s3
	mv	a0,s1
	blt	a5,zero,.L275
.L162:
	li	s1,4096
	add	s1,s6,s1
	lbu	a5,364(s1)
	bne	a5,zero,.L185
	lw	a5,-76(s0)
	bne	a5,zero,.L185
	lw	a1,.LC50
	lw	a0,-80(s0)
	call	__ltsf2
	bge	a0,zero,.L276
.L186:
	lw	a5,-72(s0)
	lw	a4,-96(s0)
	div	s3,s2,a5
	li	a5,4096
	add	a5,s6,a5
	lw	a5,-356(a5)
	add	s3,s3,s4
	mul	s3,a4,s3
	bne	a5,zero,.L187
	li	a5,1
	bgtu	s10,a5,.L189
.L188:
	li	a5,-3
	bge	s3,a5,.L199
	mv	s3,a5
.L199:
	li	a5,6
	ble	s3,a5,.L189
	mv	s3,a5
	j	.L189
.L266:
	sw	s1,132(sp)
	sw	s2,128(sp)
	sw	s4,120(sp)
	sw	s5,116(sp)
	sw	s7,108(sp)
	sw	s8,104(sp)
	sw	s10,96(sp)
	sw	s11,92(sp)
	lw	a3,-1328(a5)
	lw	a5,-1320(a5)
	li	a4,4096
	addi	a4,a4,-344
	sw	a5,-84(s0)
	add	a5,a0,a4
	addi	s9,a5,168
	addi	s3,a5,232
	addi	a5,a5,296
	sw	a3,-88(s0)
	sw	a5,-92(s0)
	sw	zero,-76(s0)
	j	.L144
.L276:
	lw	a1,.LC49
	lw	a0,-1204(s1)
	call	__gtsf2
	bgt	a0,zero,.L186
	lw	a4,-1064(s1)
	li	a5,3
	bgtu	a4,a5,.L186
.L185:
	mv	a0,s4
	call	__floatsisf
	lw	a5,-92(s0)
	lw	a4,-100(s0)
	mv	s1,a0
	add	a5,a5,a4
	lw	s3,0(a5)
	mv	a1,s3
	call	__gtsf2
	bgt	a0,zero,.L191
	mv	s3,s1
.L191:
	mv	a0,s3
	call	__fixsfsi
	li	a5,4096
	add	a5,s6,a5
	lw	a4,-96(s0)
	lw	a5,-356(a5)
	mul	s3,a0,a4
	beq	a5,zero,.L193
.L187:
	lbu	a5,20(s6)
	bne	a5,zero,.L193
	lw	a5,32(s6)
	lw	a3,36(s6)
	li	a4,1
	rem	a5,a5,a3
	beq	a5,a4,.L193
	li	s1,4096
	add	s1,s6,s1
	lw	a1,-8(s1)
	lw	a0,980(s1)
	call	__gtsf2
	ble	a0,zero,.L193
	lw	s3,-260(s1)
.L193:
	li	a5,1
	bleu	s10,a5,.L277
.L189:
	li	s4,4096
	add	s4,s6,s4
	lw	a4,-68(s0)
	lw	a5,536(s4)
	add	s1,s3,a4
	beq	a5,zero,.L201
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,2
	bleu	a4,a5,.L278
.L201:
	lw	a5,32(s6)
	lw	a3,36(s6)
	li	a4,1
	rem	a5,a5,a3
	beq	a5,a4,.L279
.L202:
	lw	a4,-84(s0)
	mv	a5,s1
	bge	s1,a4,.L204
	mv	a5,a4
.L204:
	lw	a4,-88(s0)
	sw	a5,-68(s0)
	ble	a5,a4,.L259
	sw	a4,-68(s0)
.L259:
	lw	a0,-68(s0)
	lw	ra,140(sp)
	lw	s0,136(sp)
	lw	s1,132(sp)
	lw	s2,128(sp)
	lw	s4,120(sp)
	lw	s5,116(sp)
	lw	s7,108(sp)
	lw	s8,104(sp)
	lw	s10,96(sp)
	lw	s11,92(sp)
	lw	s3,124(sp)
	lw	s6,112(sp)
	lw	s9,100(sp)
	addi	sp,sp,144
	jr	ra
.L269:
	bleu	a5,a4,.L146
.L147:
	li	a5,35
	sw	a5,-68(s0)
	j	.L259
.L248:
	addi	s4,s4,1
	call	__gtsf2
	bgt	a0,zero,.L261
	j	.L162
.L277:
	lw	a5,-76(s0)
	beq	a5,zero,.L188
	blt	s3,zero,.L195
.L198:
	li	a5,-2
	bge	s3,a5,.L196
	mv	s3,a5
.L196:
	li	a5,4
	ble	s3,a5,.L189
	mv	s3,a5
	j	.L189
.L279:
	li	a5,4096
	add	a5,s6,a5
	lw	a4,1112(a5)
	lw	a5,-308(a5)
	sub	a5,a4,a5
	bge	s1,a5,.L202
	mv	s1,a5
	j	.L202
.L274:
	lw	a5,-76(s0)
	beq	a5,zero,.L168
	j	.L166
.L267:
	li	a4,2
	bgtu	a5,a4,.L147
.L146:
	lw	s2,-72(s0)
	li	s4,0
	li	s7,0
.L153:
	sw	a6,-96(s0)
	sw	a7,-80(s0)
	lla	s1,CDC_LOG_LEVEL_NAME
	lw	a1,8(s1)
	li	a4,1653
	lla	a3,.LANCHOR0+40
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a7,-80(s0)
	lw	a6,-96(s0)
	lla	a0,.LC45
	mv	a2,a7
	mv	a1,a6
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	li	s8,2
	bleu	a5,s8,.L280
.L206:
	bne	s4,zero,.L154
	j	.L147
.L245:
	li	s4,0
	j	.L162
.L195:
	li	a5,4096
	add	a5,s6,a5
	lw	a0,948(a5)
	lw	a1,.LC51
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	s1,a0
	lw	a0,40(s6)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s1
	call	__gtsf2
	ble	a0,zero,.L198
	li	s3,-1
	j	.L189
.L270:
	li	s4,1
	j	.L153
.L278:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1741
	lla	a3,.LANCHOR0+60
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	mv	a0,s8
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	a5,a0
	mv	a0,s7
	mv	s7,a5
	call	__mulsf3
	call	__fixsfsi
	mv	a5,a0
	lw	a1,.LC33
	lw	a0,980(s4)
	mv	s8,a5
	call	__mulsf3
	call	__fixsfsi
	lw	a5,-1340(s4)
	mv	a1,a0
	lw	a6,-72(s0)
	sw	a5,20(sp)
	lw	a3,-1348(s4)
	mv	a7,s2
	mv	a5,s3
	sw	a3,16(sp)
	lw	a0,-1336(s4)
	mv	a4,s5
	mv	a3,s7
	sw	a0,12(sp)
	lw	t3,-1344(s4)
	lw	a0,-96(s0)
	mv	a2,s8
	sw	s1,4(sp)
	sw	t3,8(sp)
	sw	a0,0(sp)
	lla	a0,.LC52
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L201
.L268:
	sw	a6,-108(s0)
	sw	a7,-104(s0)
	sw	t4,-100(s0)
	sw	t3,-96(s0)
	sw	t5,-112(s0)
	sw	t1,-80(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1637
	lla	a3,.LANCHOR0+40
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	t5,-112(s0)
	lw	t1,-80(s0)
	lw	a5,12(s1)
	lw	a4,4(s1)
	lw	a3,0(s1)
	mv	a1,t5
	mv	a2,t1
	lla	a0,.LC44
	sw	t5,-80(s0)
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	lw	a6,-108(s0)
	lw	a7,-104(s0)
	lw	t4,-100(s0)
	lw	t3,-96(s0)
	lw	t5,-80(s0)
	j	.L149
.L280:
	lw	a1,8(s1)
	li	a4,1654
	lla	a3,.LANCHOR0+40
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,-68(s0)
	mv	a3,s2
	mv	a1,s7
	lla	a0,.LC46
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	bgtu	a5,s8,.L206
	lw	a1,8(s1)
	li	a4,1687
	lla	a3,.LANCHOR0+60
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,-68(s0)
	lw	a1,-72(s0)
	mv	a4,s4
	mv	a3,s2
	lla	a0,.LC47
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	bgtu	a5,s8,.L206
	lw	a1,8(s1)
	li	a4,1688
	lla	a3,.LANCHOR0+60
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	li	a5,4096
	add	a5,s6,a5
	lw	a2,-1820(a5)
	lw	a1,-1824(a5)
	lw	a4,-88(s0)
	lw	a3,-84(s0)
	lla	a0,.LC48
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	bne	s4,zero,.L154
	j	.L147
	.size	rcGetVbvSliceQp, .-rcGetVbvSliceQp
	.section	.rodata.str1.4
	.align	2
.LC54:
	.string	"curFrm: %d, sliceQp = %d, compareIsliceQp = %d, InstantaneousBitRate = %d, sliceQpOri: %d"
	.text
	.align	1
	.type	rcGetBreathDeltaSliceQp, @function
rcGetBreathDeltaSliceQp:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s3,60(sp)
	sw	ra,76(sp)
	sw	s2,64(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s9,36(sp)
	sw	s11,28(sp)
	addi	s0,sp,80
	lbu	s4,20(a0)
	li	a5,2
	mv	s1,a0
	mv	s3,a1
	beq	s4,a5,.L390
	li	a4,4096
	add	a4,a0,a4
	lw	s6,-1328(a4)
	lw	s5,-1320(a4)
.L283:
	li	a4,4096
	add	a4,s1,a4
	lbu	a3,302(a4)
	li	a5,1
	bleu	a3,a5,.L391
	lw	s11,.LC24
	lw	s9,.LC53
.L284:
	li	s2,4096
	add	s2,s1,s2
	lbu	a4,336(s2)
	beq	a4,zero,.L285
	sw	s7,44(sp)
	sw	s8,40(sp)
	lw	s8,-1080(s2)
	li	a5,1
	lbu	s7,337(s2)
	bleu	s8,a5,.L392
	bne	s7,zero,.L393
.L287:
	li	a5,4096
	add	a5,s1,a5
	lw	s5,1112(a5)
.L301:
	li	s2,4096
	add	s2,s1,s2
	lbu	a5,992(s2)
	sw	s5,1100(s2)
	lbu	s7,363(s2)
	bne	a5,zero,.L335
.L400:
	lw	a5,36(s1)
	lw	a4,24(s1)
	slli	a5,a5,2
	ble	a4,a5,.L335
	li	a5,2
	bleu	s8,a5,.L308
	beq	s7,zero,.L382
	mv	s6,s3
.L309:
	li	s2,4096
	add	s2,s1,s2
	lw	a1,.LC51
	lw	a0,948(s2)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	a5,a0
	lw	a0,40(s1)
	mv	s1,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s1
	call	__divsf3
	lw	a1,.LC33
	mv	s4,a0
	call	__mulsf3
	mv	s1,a0
	lw	a0,356(s2)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s1
	call	__gtsf2
	ble	a0,zero,.L388
	mv	a0,s7
	call	__floatsisf
	mv	a1,s4
	call	__mulsf3
	mv	s1,a0
	mv	a0,s6
	call	__floatsisf
	mv	a1,a0
	mv	a0,s1
	call	__addsf3
	call	__fixsfsi
	lw	s7,44(sp)
	lw	s8,40(sp)
	sub	s6,a0,s3
	j	.L281
.L285:
	lw	a5,1092(s2)
	bne	a5,zero,.L394
.L320:
	li	s6,0
.L281:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s9,36(sp)
	lw	s11,28(sp)
	mv	a0,s6
	lw	s6,48(sp)
	addi	sp,sp,80
	jr	ra
.L394:
	sw	s7,44(sp)
	sw	s8,40(sp)
	lw	s7,24(s1)
	lw	s8,1080(s2)
	ble	s7,zero,.L321
	lbu	a4,21(s1)
	li	a5,2
	bne	a4,a5,.L321
	sw	s10,32(sp)
	lw	a0,-1948(s2)
	call	__floatunsisf
	mv	s10,a0
	lw	a0,1096(s2)
	call	__floatsisf
	mv	a1,s11
	mv	s11,a0
	call	__mulsf3
	mv	a1,a0
	mv	a0,s10
	call	__lesf2
	bgt	a0,zero,.L375
	mv	a1,s9
	mv	a0,s11
	call	__mulsf3
	mv	a1,a0
	mv	a0,s10
	call	__gesf2
	blt	a0,zero,.L375
	lw	a5,1076(s2)
	lw	a4,1112(s2)
	addi	s8,s8,1
	sw	s8,1080(s2)
	add	a5,a5,a4
	sw	a5,1076(s2)
	lw	s10,32(sp)
.L321:
	beq	s8,zero,.L324
.L405:
	li	a4,4096
	add	a4,s1,a4
	lw	a5,1076(a4)
	divu	a5,a5,s8
	bge	a5,s5,.L325
	mv	a5,s5
.L325:
	ble	a5,s6,.L326
	mv	a5,s6
.L326:
	li	a3,4096
	sw	a5,1108(a4)
	add	a5,s1,a3
	li	a4,1
	sw	a4,1104(a5)
.L324:
	li	s2,4096
	add	s2,s1,s2
	lw	a4,-1080(s2)
	li	a5,2
	bgtu	a4,a5,.L382
	lw	a4,-1076(s2)
	bgtu	a4,a5,.L382
	lw	a4,-1072(s2)
	bgtu	a4,a5,.L382
	lw	a4,-1068(s2)
	bgtu	a4,a5,.L382
	ble	s7,zero,.L382
	bne	s4,a5,.L382
	lw	a5,1104(s2)
	beq	a5,zero,.L382
	lw	a1,.LC51
	lw	a0,948(s2)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	s4,a0
	lw	a0,352(s2)
	call	__floatsisf
	lw	a1,.LC33
	call	__divsf3
	lw	a1,.LC24
	call	__addsf3
	mv	s5,a0
	lw	a0,40(s1)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s5
	call	__mulsf3
	mv	a1,a0
	mv	a0,s4
	call	__ltsf2
	bge	a0,zero,.L369
	lw	a5,1108(s2)
	lw	a4,344(s2)
	sw	a5,1100(s2)
	blt	a5,s3,.L386
	sub	s4,a5,a4
	sub	s6,s4,s3
.L330:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L395
	lw	s7,44(sp)
	lw	s8,40(sp)
	j	.L281
.L392:
	beq	s7,zero,.L287
	lw	a5,36(s1)
	lw	a3,24(s1)
	lw	a4,1080(s2)
	slli	a5,a5,2
	addi	a5,a5,-1
	ble	a3,a5,.L332
	lbu	a3,21(s1)
	li	a5,2
	beq	a3,a5,.L396
.L332:
	beq	a4,zero,.L292
.L401:
	li	a5,-286330880
	addi	a5,a5,-273
	mul	a5,a4,a5
	li	a3,143167488
	addi	a3,a3,-1912
	srli	a2,a5,1
	slli	a5,a5,31
	or	a5,a2,a5
	bgtu	a5,a3,.L292
	li	a5,4096
	add	a5,s1,a5
	lw	a5,1076(a5)
	divu	a5,a5,a4
	blt	a5,s5,.L397
	bgt	a5,s6,.L398
.L295:
	li	a4,4096
	add	a4,s1,a4
	li	a3,1
	sw	a5,1108(a4)
	sw	zero,1080(a4)
	sw	zero,1076(a4)
	sw	a3,1104(a4)
	li	a4,3
	bne	s7,a4,.L399
.L296:
	li	a5,4096
	add	a5,s1,a5
	li	s2,4096
	add	s2,s1,s2
	lbu	s5,361(a5)
	lbu	a5,992(s2)
	lbu	s7,363(s2)
	sw	s5,1100(s2)
	beq	a5,zero,.L400
.L335:
	mv	s6,s3
.L307:
	beq	s7,zero,.L388
	li	a5,1
	bgtu	s8,a5,.L309
.L388:
	lw	s7,44(sp)
	lw	s8,40(sp)
	sub	s6,s6,s3
	j	.L281
.L382:
	lw	s7,44(sp)
	lw	s8,40(sp)
	j	.L320
.L391:
	lw	s9,308(a4)
	lw	s11,312(a4)
	j	.L284
.L390:
	li	a5,4096
	add	a5,a0,a5
	lw	s6,-1332(a5)
	lw	s5,-1324(a5)
	j	.L283
.L393:
	lw	a4,1080(s2)
	bne	a4,zero,.L401
.L292:
	li	a5,3
	beq	s7,a5,.L296
	li	a5,2
	beq	s7,a5,.L402
	li	a5,4096
	add	a5,s1,a5
	lw	a4,1104(a5)
	beq	a4,zero,.L287
	lw	a5,1108(a5)
.L298:
	bge	s5,a5,.L305
	mv	s5,a5
.L305:
	ble	s5,s6,.L301
	mv	s5,s6
	j	.L301
.L402:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,1104(a5)
	bne	a4,zero,.L403
	lbu	s5,361(a5)
	j	.L301
.L308:
	beq	s4,a5,.L404
	mv	s6,s3
	bne	s4,zero,.L307
	lw	s4,1112(s2)
	lw	s5,348(s2)
	sub	a5,s3,s4
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	blt	a5,s5,.L307
	lw	a1,.LC51
	lw	a0,948(s2)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	a5,a0
	lw	a0,352(s2)
	mv	s2,a5
	call	__floatsisf
	lw	a1,.LC33
	call	__divsf3
	lw	a1,.LC24
	call	__addsf3
	mv	s9,a0
	lw	a0,40(s1)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s9
	call	__mulsf3
	mv	a1,a0
	mv	a0,s2
	call	__ltsf2
	bge	a0,zero,.L307
	sub	s6,s4,s5
	bge	s4,s3,.L307
	add	s6,s4,s5
	j	.L307
.L398:
	mv	a5,s6
	j	.L295
.L397:
	mv	a5,s5
	ble	a5,s6,.L295
	j	.L398
.L375:
	lw	s10,32(sp)
	beq	s8,zero,.L324
	j	.L405
.L404:
	sub	a5,s3,s5
	srai	a4,a5,31
	lw	s4,344(s2)
	xor	a5,a4,a5
	sub	a5,a5,a4
	mv	s6,s3
	blt	a5,s4,.L307
	lw	a1,.LC51
	lw	a0,948(s2)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	a5,a0
	lw	a0,352(s2)
	mv	s2,a5
	call	__floatsisf
	lw	a1,.LC33
	call	__divsf3
	lw	a1,.LC24
	call	__addsf3
	mv	s9,a0
	lw	a0,40(s1)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s9
	call	__mulsf3
	mv	a1,a0
	mv	a0,s2
	call	__ltsf2
	bge	a0,zero,.L307
	sub	s6,s5,s4
	ble	s3,s5,.L315
	add	s6,s4,s5
.L315:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,1068(a5)
	li	a3,1
	sw	a3,1072(a5)
	add	a4,a4,a3
	sw	a4,1068(a5)
	j	.L307
.L399:
	li	a4,2
	bne	s7,a4,.L298
.L297:
	li	a3,4096
	mv	a4,s5
	add	a3,s1,a3
	lbu	s5,362(a3)
	bge	a4,a5,.L303
	mv	a4,a5
.L303:
	ble	s5,a4,.L301
	mv	s5,a4
	j	.L301
.L396:
	sw	s10,32(sp)
	lw	a1,.LC51
	lw	a0,948(s2)
	sw	a4,-72(s0)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	s10,a0
	lw	a0,352(s2)
	call	__floatsisf
	lw	a1,.LC33
	call	__divsf3
	lw	a1,.LC24
	call	__addsf3
	mv	a5,a0
	lw	a0,40(s1)
	sw	a5,-68(s0)
	call	__floatsisf
	mv	a1,a0
	lw	a0,-68(s0)
	call	__mulsf3
	mv	a1,a0
	mv	a0,s10
	call	__ltsf2
	lw	a4,-72(s0)
	bge	a0,zero,.L373
	lw	a0,-1948(s2)
	sw	a4,-68(s0)
	call	__floatunsisf
	lw	a5,340(s2)
	mv	s10,a0
	slli	a0,a5,3
	call	__floatunsisf
	mv	a1,s11
	mv	s11,a0
	call	__mulsf3
	mv	a1,a0
	mv	a0,s10
	call	__lesf2
	lw	a4,-68(s0)
	bgt	a0,zero,.L373
	mv	a1,s9
	mv	a0,s11
	call	__mulsf3
	mv	a1,a0
	mv	a0,s10
	call	__gesf2
	lw	a4,-68(s0)
	blt	a0,zero,.L373
	lw	a5,1076(s2)
	lw	a3,1112(s2)
	addi	a4,a4,1
	sw	a4,1080(s2)
	add	a5,a5,a3
	sw	a5,1076(s2)
	lw	s10,32(sp)
	j	.L332
.L403:
	lw	a5,1108(a5)
	j	.L297
.L373:
	lw	s10,32(sp)
	j	.L332
.L369:
	lw	a5,1100(s2)
	blt	a5,s3,.L342
	lw	a4,344(s2)
.L386:
	add	s4,a5,a4
	sub	s6,s4,s3
	j	.L330
.L342:
	mv	s4,s3
	li	s6,0
	j	.L330
.L395:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1999
	lla	a3,.LANCHOR0+76
	lla	a2,.LC31
	lla	a0,.LC32
	li	s5,4096
	call	_printk
	add	s5,s1,s5
	lw	a1,.LC51
	lw	a0,948(s5)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	call	__fixsfsi
	lw	a3,1100(s5)
	lw	a1,24(s1)
	mv	a4,a0
	mv	a5,s3
	mv	a2,s4
	lla	a0,.LC54
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s7,44(sp)
	lw	s8,40(sp)
	j	.L281
	.size	rcGetBreathDeltaSliceQp, .-rcGetBreathDeltaSliceQp
	.align	1
	.type	setVbrOptKeyParamDefaultVal, @function
setVbrOptKeyParamDefaultVal:
	addi	sp,sp,-352
	lla	a5,.LANCHOR0
	sw	s0,344(sp)
	sw	s1,340(sp)
	addi	s0,sp,352
	sw	s4,328(sp)
	sw	ra,348(sp)
	sw	s2,336(sp)
	sw	s3,332(sp)
	sw	s5,324(sp)
	sw	s6,320(sp)
	lla	s1,.LC59
	lw	t0,100(a5)
	lw	t6,104(a5)
	lw	t5,108(a5)
	lw	t4,112(a5)
	lw	t3,116(a5)
	lw	t1,120(a5)
	lw	a7,124(a5)
	lw	a3,.LC56
	lw	a4,.LC57
	lw	a6,128(a5)
	lw	a1,0(s1)
	lw	a5,.LC58
	lw	a2,.LC55
	mv	s4,a0
	lw	a0, 736(tp)
	sw	a0, -36(s0)
	li	a0, 0
	sw	t0,-324(s0)
	sw	t6,-320(s0)
	sw	t5,-316(s0)
	sw	t4,-312(s0)
	sw	t3,-308(s0)
	sw	t1,-304(s0)
	sw	a7,-300(s0)
	sw	a6,-296(s0)
	sw	a3,-344(s0)
	sw	a4,-340(s0)
	sw	a5,-336(s0)
	sw	a5,-328(s0)
	sw	a1,-332(s0)
	sw	a2,-348(s0)
	addi	a4,s0,-292
	lla	a5,.LANCHOR0+132
	lla	a3,.LANCHOR0+196
.L407:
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
	bne	a5,a3,.L407
	addi	a4,s0,-228
	lla	a5,.LANCHOR0+196
	lla	a3,.LANCHOR0+260
.L408:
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
	bne	a5,a3,.L408
	addi	a4,s0,-164
	lla	a5,.LANCHOR0+260
	lla	a3,.LANCHOR0+324
.L409:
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
	bne	a5,a3,.L409
	addi	a4,s0,-100
	lla	a5,.LANCHOR0+324
	lla	a3,.LANCHOR0+388
.L410:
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
	bne	a5,a3,.L410
	li	a5,4096
	addi	a5,a5,-344
	li	s2,4096
	add	s2,s4,s2
	add	s3,s4,a5
	li	a4,8
	li	a5,25
	lw	s5,40(s4)
	li	t3,42
	li	t1,35
	li	a7,7
	li	a6,10
	li	a3,11
	li	a1,3
	li	a2,128
	li	s6,1
	sw	a5,-384(s2)
	sw	a4,-324(s2)
	li	a5,4
	li	a4,6
	addi	a0,s3,44
	sw	t3,-320(s2)
	sw	t1,-316(s2)
	sw	a7,-312(s2)
	sw	a6,-456(s2)
	sw	a1,-308(s2)
	sw	a2,-268(s2)
	sw	a3,-264(s2)
	sw	a5,-380(s2)
	sw	a5,-328(s2)
	sw	a5,-460(s2)
	sw	a4,-472(s2)
	sw	a4,-304(s2)
	li	a2,32
	addi	a1,s0,-324
	sw	zero,-340(s2)
	sw	zero,-336(s2)
	sw	zero,-332(s2)
	sw	zero,-468(s2)
	sw	zero,480(s2)
	sw	zero,484(s2)
	sw	s6,-344(s2)
	call	memcpy
	lw	a2,.LC49
	lw	a3,.LC62
	lw	a4,.LC63
	lw	t3,0(s1)
	lw	t1,.LC60
	lw	a7,.LC61
	lw	a1,.LC24
	lbu	a6,-348(s0)
	lbu	a0,-347(s0)
	li	a5,4096
	addi	a5,a5,-632
	add	a5,s4,a5
	sw	t3,-240(s2)
	sw	t1,-248(s2)
	sw	a7,-244(s2)
	sw	a1,-220(s2)
	sw	a2,-236(s2)
	sw	a2,-224(s2)
	sw	a3,-232(s2)
	sw	a3,-228(s2)
	sw	a4,-216(s2)
	sw	a4,-212(s2)
	sb	s6,904(s2)
	sb	a6,180(a5)
	sb	a0,181(a5)
	lbu	t5,-345(s0)
	lbu	t4,-344(s0)
	lbu	t3,-343(s0)
	lbu	t1,-342(s0)
	lbu	a7,-341(s0)
	lbu	a6,-340(s0)
	lbu	a0,-339(s0)
	lbu	a2,-338(s0)
	lbu	a3,-337(s0)
	lbu	a1,-346(s0)
	sb	a1,182(a5)
	lbu	t6,-335(s0)
	sb	t5,183(a5)
	sb	t4,184(a5)
	lbu	t5,-334(s0)
	lbu	t4,-333(s0)
	sb	t3,185(a5)
	sb	t1,186(a5)
	lbu	t3,-332(s0)
	lbu	t1,-331(s0)
	sb	a7,187(a5)
	sb	a6,188(a5)
	lbu	a7,-330(s0)
	lbu	a6,-329(s0)
	sb	a0,189(a5)
	sb	a2,190(a5)
	sb	a3,191(a5)
	lbu	a1,-336(s0)
	lbu	a3,-326(s0)
	lbu	a0,-328(s0)
	lbu	a2,-327(s0)
	lbu	a4,-325(s0)
	sb	a1,192(a5)
	sb	a0,200(a5)
	sb	a2,201(a5)
	sb	a3,202(a5)
	sb	t6,193(a5)
	sb	t5,194(a5)
	sb	t4,195(a5)
	sb	t3,196(a5)
	sb	t1,197(a5)
	sb	a7,198(a5)
	sb	a6,199(a5)
	addi	a1,s0,-292
	addi	a0,s3,136
	li	a2,64
	sb	a4,203(a5)
	call	memcpy
	addi	a1,s0,-228
	addi	a0,s3,200
	li	a2,64
	call	memcpy
	addi	s3,s3,264
	addi	a1,s0,-164
	mv	a0,s3
	li	a2,64
	call	memcpy
	lw	a3,252(s4)
	li	a4,2
	bne	a3,a4,.L411
	addi	a1,s0,-100
	mv	a0,s3
	li	a2,64
	call	memcpy
.L411:
	li	s1,4096
	add	s1,s4,s1
	lw	a5,-1380(s1)
	li	s2,1
	li	s3,3
	sw	zero,1092(s1)
	sw	zero,-932(s1)
	sw	zero,-936(s1)
	sw	zero,-940(s1)
	sw	zero,-944(s1)
	sh	zero,-4(s1)
	sw	s2,-1356(s1)
	sw	s2,-256(s1)
	sw	s3,-252(s1)
	li	a4,2
	bgtu	a5,a4,.L412
	bne	a5,zero,.L441
	mv	a0,s5
	call	__floatsisf
	lw	a1,.LC64
	call	__mulsf3
	lw	a1,.LC64
	call	__mulsf3
	lw	a1,.LC65
	li	a4,20
	li	a5,40
	sw	a4,-384(s1)
	sw	a5,-320(s1)
	mv	s5,a0
	call	__ltsf2
	bge	a0,zero,.L438
	lw	a2,.LC66
	lw	a3,.LC28
	li	a4,30
	li	a5,819200
	sw	s2,-380(s1)
	sw	a2,-236(s1)
	sw	a3,-228(s1)
	sw	a4,-384(s1)
	sw	a5,1096(s1)
.L419:
	li	a5,4096
	add	a5,s4,a5
	lw	a4,-956(a5)
	li	a3,348
	addi	a2,a4,-601
	bleu	a2,a3,.L415
	lw	a3,-384(a5)
	addi	a3,a3,-2
	sw	a3,-384(a5)
	bgt	a4,zero,.L415
	li	a3,15
	li	a4,16
	sw	a3,-932(a5)
	sw	a3,-936(a5)
	sw	a4,-940(a5)
	sw	a4,-944(a5)
.L415:
	li	a5,4096
	add	a0,s4,a5
	li	a5,573440
	sw	a5,1096(a0)
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L442
	lw	ra,348(sp)
	lw	s0,344(sp)
	lw	s1,340(sp)
	lw	s2,336(sp)
	lw	s3,332(sp)
	lw	s4,328(sp)
	lw	s5,324(sp)
	lw	s6,320(sp)
	addi	sp,sp,352
	jr	ra
.L412:
	addi	a5,a5,-3
	bgtu	a5,s3,.L415
	li	a5,15
	sw	a5,-384(s1)
	j	.L415
.L441:
	li	a3,20
	li	a4,45
	li	a5,38
	sw	a3,-384(s1)
	sw	a4,-320(s1)
	sw	a5,-316(s1)
	j	.L415
.L438:
	lw	a1,.LC67
	mv	a0,s5
	call	__ltsf2
	bge	a0,zero,.L439
	li	a5,901120
	li	a2,18
	li	a3,38
	li	a4,32
	sw	a2,-384(s1)
	sw	a3,-320(s1)
	sw	a4,-316(s1)
	sw	a5,1096(s1)
	lw	a5,68(s4)
	bne	a5,s3,.L422
	li	a4,16
	li	a5,5
	sw	a4,-384(s1)
	sw	a5,-308(s1)
.L422:
	li	a5,4096
	add	a5,s4,a5
	li	a4,2
	sw	a4,-380(a5)
	j	.L419
.L439:
	lw	a1,.LC68
	mv	a0,s5
	call	__ltsf2
	bge	a0,zero,.L419
	li	a4,38
	li	a5,32
	sw	a4,-320(s1)
	sw	a5,-316(s1)
	lw	a5,68(s4)
	lw	a4,.LC67
	li	a3,1228800
	addi	a5,a5,-3
	snez	a5,a5
	addi	a5,a5,16
	sw	a5,-384(s1)
	sw	a4,-216(s1)
	sw	a4,-212(s1)
	sw	a3,1096(s1)
	j	.L419
.L442:
	call	__stack_chk_fail
	.size	setVbrOptKeyParamDefaultVal, .-setVbrOptKeyParamDefaultVal
	.section	.rodata.str1.4
	.align	2
.LC69:
	.string	"F%d sliceType:%d, nRencodelevel:%d, bMoveStatus:%d, nLastIQp:%d, nLastPQp:%d, MinTh:%d, MaxTh:%d, target_qp:%d\n"
	.align	2
.LC70:
	.string	"F%d maxKeyItl: %d, InstantaneousBitRate:%d, oldSliceQp:%d, target_qp:%d, enable_instaneousBR:%d, tmpMaxBitRate:%d\n"
	.text
	.align	1
	.type	rEncoderConfigVbr.constprop.0, @function
rEncoderConfigVbr.constprop.0:
	addi	sp,sp,-80
	sw	s3,60(sp)
	li	s3,4096
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s4,56(sp)
	sw	s9,36(sp)
	sw	ra,76(sp)
	sw	s2,64(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s10,32(sp)
	addi	s0,sp,80
	add	s3,a0,s3
	mv	s1,a0
	mv	s4,a1
	lw	a0,-1384(s3)
	lw	a1,212(s3)
	lbu	s10,20(s1)
	lw	s5,0(s4)
	call	__mulsf3
	mv	s9,a0
	bne	s10,zero,.L444
	lw	s6,-1320(s3)
	lw	s8,-1328(s3)
	lw	a5,-992(s3)
.L445:
	add	s5,s5,a5
	sw	s5,0(s4)
	lbu	a5,20(s1)
	bne	a5,zero,.L448
	lw	a4,24(s1)
	li	a5,1
	ble	a4,a5,.L505
	li	a5,4096
	add	a5,s1,a5
	lbu	a3,-995(a5)
	lw	a4,-1928(a5)
	mv	a2,s5
	beq	a3,zero,.L449
	mv	s5,a4
	bgeu	a4,a2,.L451
	mv	s5,a2
.L451:
	li	a5,4096
	sw	s5,0(s4)
	add	a5,s1,a5
	lbu	a4,-995(a5)
	beq	a4,zero,.L460
	lw	a5,-1940(a5)
	bltu	s5,a5,.L520
.L505:
	mv	s7,s8
	mv	s2,s6
.L446:
	mv	a5,s6
	bge	s6,s5,.L480
	mv	a5,s5
.L480:
	ble	a5,s8,.L481
	mv	a5,s8
.L481:
	bge	a5,s2,.L482
	mv	a5,s2
.L482:
	ble	a5,s7,.L483
	mv	a5,s7
.L483:
	sw	a5,0(s4)
	lw	a4,32(s1)
	lw	a2,36(s1)
	li	a3,1
	rem	a4,a4,a2
	beq	a4,a3,.L522
.L484:
	lbu	a5,20(s1)
	beq	a5,zero,.L486
.L487:
	lw	a5,32(s1)
	lw	a4,36(s1)
	rem	a5,a5,a4
	bne	a5,zero,.L492
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s5)
	li	s3,2
	bleu	a5,s3,.L523
.L492:
	lw	a5,0(s4)
.L491:
	bge	s2,a5,.L494
	mv	s2,a5
.L494:
	ble	s2,s7,.L495
	mv	s2,s7
.L495:
	sw	s2,0(s4)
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
.L522:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,1112(a4)
	lw	a4,-308(a4)
	sub	a4,a3,a4
	blt	a5,a4,.L524
	lbu	a4,20(s1)
	bne	a4,zero,.L491
.L486:
	li	a5,4096
	add	a5,s1,a5
	lbu	a4,-376(a5)
	beq	a4,zero,.L487
	lw	a0,948(a5)
	mv	a1,s9
	call	__gtsf2
	ble	a0,zero,.L487
	lw	a5,244(s1)
	sw	a5,0(s4)
	j	.L487
.L444:
	lw	s6,-1324(s3)
	lw	s8,-1332(s3)
	li	a5,2
	mv	s2,s6
	mv	s7,s8
	bne	s10,a5,.L446
	lw	a5,-992(s3)
	blt	a5,zero,.L445
.L447:
	lw	a5,24(s1)
	ble	a5,zero,.L505
	li	a4,4096
	add	a4,s1,a4
	lw	a5,-1928(a4)
	lw	a4,-1940(a4)
	addi	a3,a5,-3
	addi	a2,a4,-2
	bgeu	a3,a2,.L478
	mv	a3,a2
.L478:
	addi	a4,a4,2
	addi	a5,a5,3
	bleu	a5,a4,.L479
	mv	a5,a4
.L479:
	mv	s7,s8
	mv	s2,s6
	mv	s8,a5
	mv	s6,a3
	j	.L446
.L524:
	sw	a4,0(s4)
	j	.L484
.L449:
	lw	a5,-1080(a5)
	li	a3,2
	bgtu	a5,a3,.L452
	addi	a5,a4,-2
	bltu	a5,s5,.L525
.L453:
	addi	a4,a4,2
	mv	s5,a5
	bleu	a5,a4,.L451
	mv	s5,a4
	j	.L451
.L530:
	addi	a4,a5,-3
	bgeu	a4,s5,.L471
	mv	a4,s5
.L471:
	addi	a5,a5,2
	mv	s5,a4
	bleu	a4,a5,.L505
.L520:
	mv	s5,a5
	j	.L505
.L460:
	lw	a3,24(s1)
	lw	a4,36(s1)
	bge	a3,a4,.L462
	lw	a4,-1080(a5)
	li	a2,1
	mv	a3,s5
	lw	s5,-1940(a5)
	bleu	a4,a2,.L526
	li	a5,2
	beq	a4,a5,.L527
	bgeu	s5,a3,.L505
	mv	s5,a3
	j	.L505
.L452:
	li	a3,3
	beq	a5,a3,.L528
	addi	a5,a4,-4
	bgeu	a5,s5,.L458
	mv	a5,s5
.L458:
	addi	a4,a4,6
	mv	s5,a5
	bleu	a5,a4,.L451
	mv	s5,a4
	j	.L451
.L462:
	lbu	a4,364(a5)
	beq	a4,zero,.L529
.L468:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1940(a5)
	li	a4,29
	li	a3,6
	bleu	a5,a4,.L469
	li	a4,34
	li	a3,4
	bleu	a5,a4,.L469
	sltiu	a3,a5,45
	slli	a3,a3,1
.L469:
	li	a4,4096
	add	a4,s1,a4
	lw	a4,-1080(a4)
	li	a2,1
	add	a5,a5,a3
	bleu	a4,a2,.L530
	li	a3,2
	beq	a4,a3,.L531
	addi	a4,a5,-2
	bgeu	a4,s5,.L476
	mv	a4,s5
.L476:
	addi	a5,a5,6
	mv	s5,a4
	bleu	a4,a5,.L505
	mv	s5,a5
	j	.L505
.L525:
	mv	a5,s5
	j	.L453
.L529:
	lw	a3,-1064(a5)
	li	a4,3
	bgtu	a3,a4,.L505
	lw	a3,-1060(a5)
	bgtu	a3,a4,.L505
	lw	a3,-1056(a5)
	bgtu	a3,a4,.L505
	lw	a0,-1204(a5)
	lw	a1,.LC49
	call	__gtsf2
	bgt	a0,zero,.L505
	j	.L468
.L526:
	addi	s5,s5,-1
	bgeu	s5,a3,.L505
	mv	s5,a3
	j	.L505
.L528:
	addi	a5,a4,-3
	bgeu	a5,s5,.L456
	mv	a5,s5
.L456:
	addi	a4,a4,3
	mv	s5,a5
	bleu	a5,a4,.L451
	mv	s5,a4
	j	.L451
.L448:
	li	a4,2
	beq	a5,a4,.L447
	j	.L505
.L527:
	addi	s5,s5,-2
	bgeu	s5,a3,.L505
	mv	s5,a3
	j	.L505
.L531:
	addi	a4,a5,-4
	bgeu	a4,s5,.L474
	mv	a4,s5
.L474:
	addi	a5,a5,4
	mv	s5,a4
	bleu	a4,a5,.L505
	mv	s5,a5
	j	.L505
.L523:
	sw	s11,28(sp)
	lla	s11,CDC_LOG_LEVEL_NAME
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,-1874
	lla	a3,.LANCHOR0+388
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	li	s10,4096
	lw	a0,0(s4)
	add	s10,s1,s10
	lw	a5,-1940(s10)
	lbu	a2,20(s1)
	lw	a1,24(s1)
	lw	a6,-1928(s10)
	lw	a4,-1080(s10)
	lw	a3,-992(s10)
	mv	a7,s6
	sw	a0,4(sp)
	sw	s8,0(sp)
	lla	a0,.LC69
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s3,.L519
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,-1871
	lla	a3,.LANCHOR0+388
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	mv	a0,s9
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s3,a0
	lw	a0,948(s10)
	lbu	s8,-376(s10)
	lw	s6,0(s4)
	call	__mulsf3
	call	__fixsfsi
	lw	s5,244(s1)
	lw	a2,36(s1)
	lw	a1,24(s1)
	mv	a3,a0
	mv	a7,s3
	lla	a0,.LC70
	mv	a6,s8
	mv	a5,s6
	mv	a4,s5
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
.L519:
	lw	a5,0(s4)
	lw	s11,28(sp)
	j	.L491
	.size	rEncoderConfigVbr.constprop.0, .-rEncoderConfigVbr.constprop.0
	.align	1
	.globl	qp2Qstep
	.type	qp2Qstep, @function
qp2Qstep:
	addi	sp,sp,-80
	sw	s2,64(sp)
	li	s2,715829248
	addi	s2,s2,-1365
	mulh	s2,a0,s2
	srai	a4,a0,31
	lla	a5,.LANCHOR0
	sw	s0,72(sp)
	sw	ra,76(sp)
	addi	s0,sp,80
	lw	a3,448(a5)
	lw	t0,408(a5)
	lw	t6,412(a5)
	sub	s2,s2,a4
	slli	a4,s2,1
	add	a4,a4,s2
	lw	t5,416(a5)
	lw	t4,420(a5)
	lw	t3,424(a5)
	lw	t1,428(a5)
	lw	a7,432(a5)
	lw	a6,436(a5)
	lw	a1,440(a5)
	lw	a2,444(a5)
	slli	a4,a4,1
	lw	a5,452(a5)
	sub	a4,a0,a4
	slli	a4,a4,3
	lw	t2, 736(tp)
	sw	t2, -20(s0)
	li	t2, 0
	add	a4,a4,s0
	sw	a3,-32(s0)
	sw	t0,-72(s0)
	sw	t6,-68(s0)
	sw	t5,-64(s0)
	sw	t4,-60(s0)
	sw	t3,-56(s0)
	sw	t1,-52(s0)
	sw	a7,-48(s0)
	sw	a6,-44(s0)
	sw	a1,-40(s0)
	sw	a2,-36(s0)
	sw	a5,-28(s0)
	li	a3,5
	lw	a5,-72(a4)
	lw	a1,-68(a4)
	ble	a0,a3,.L532
	sw	s1,68(sp)
	li	s1,0
.L534:
	mv	a2,a5
	mv	a0,a5
	mv	a3,a1
	call	__adddf3
	addi	s1,s1,1
	mv	a5,a0
	blt	s1,s2,.L534
	lw	s1,68(sp)
.L532:
	lw	a3, -20(s0)
	lw	a4, 736(tp)
	xor	a4, a3, a4
	li	a3, 0
	bne	a4,zero,.L538
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s2,64(sp)
	mv	a0,a5
	addi	sp,sp,80
	jr	ra
.L538:
	sw	s1,68(sp)
	call	__stack_chk_fail
	.size	qp2Qstep, .-qp2Qstep
	.section	.rodata.str1.4
	.align	2
.LC78:
	.string	"aw_q_per: %d, aw_q_rem: %d"
	.text
	.align	1
	.globl	qstep2Qp
	.type	qstep2Qp, @function
qstep2Qp:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s8,8(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lla	s8,.LC71
	lw	a2,0(s8)
	lw	a3,4(s8)
	mv	s2,a0
	mv	s1,a1
	call	__ltdf2
	li	s4,0
	bge	a0,zero,.L572
.L539:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s8,8(sp)
	mv	a0,s4
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
.L572:
	lla	a5,.LC72
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s2
	mv	a1,s1
	call	__gtdf2
	li	s4,51
	bgt	a0,zero,.L539
	lla	a5,.LC73
	lw	s4,0(a5)
	sw	s5,20(sp)
	lw	s5,4(a5)
	mv	a0,s2
	mv	a1,s1
	mv	a2,s4
	mv	a3,s5
	sw	s3,28(sp)
	call	__gtdf2
	li	s3,0
	lla	a5,.LC30
	ble	a0,zero,.L565
	sw	s6,16(sp)
	sw	s7,12(sp)
	lw	s6,0(a5)
	lw	s7,4(a5)
.L543:
	mv	a0,s2
	mv	a1,s1
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	mv	a2,s4
	mv	a3,s5
	addi	s3,s3,1
	mv	s2,a0
	mv	s1,a1
	call	__gtdf2
	bgt	a0,zero,.L543
	slli	s4,s3,1
	lw	s6,16(sp)
	lw	s7,12(sp)
	add	s4,s4,s3
	slli	s4,s4,1
.L541:
	lw	a2,0(s8)
	lw	a3,4(s8)
	mv	a0,s2
	mv	a1,s1
	call	__ledf2
	li	s5,0
	bgt	a0,zero,.L573
.L544:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L574
	lw	s3,28(sp)
	lw	s5,20(sp)
	j	.L539
.L573:
	lla	a5,.LC74
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s2
	mv	a1,s1
	call	__ledf2
	bgt	a0,zero,.L566
	addi	s4,s4,1
	li	s5,1
	j	.L544
.L566:
	lla	a5,.LC75
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s2
	mv	a1,s1
	call	__ledf2
	ble	a0,zero,.L575
	lla	a5,.LC76
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s2
	mv	a1,s1
	call	__ledf2
	bgt	a0,zero,.L568
	addi	s4,s4,3
	li	s5,3
	j	.L544
.L575:
	addi	s4,s4,2
	li	s5,2
	j	.L544
.L565:
	li	s4,0
	j	.L541
.L568:
	lla	a5,.LC77
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s2
	mv	a1,s1
	call	__ledf2
	ble	a0,zero,.L576
	addi	s4,s4,5
	li	s5,5
	j	.L544
.L576:
	addi	s4,s4,4
	li	s5,4
	j	.L544
.L574:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,286
	lla	a3,.LANCHOR0+456
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a2,s5
	mv	a1,s3
	lla	a0,.LC78
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s3,28(sp)
	lw	s5,20(sp)
	j	.L539
	.size	qstep2Qp, .-qstep2Qp
	.align	1
	.globl	initRLambdaMode
	.type	initRLambdaMode, @function
initRLambdaMode:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s7,12(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s6,16(sp)
	addi	s0,sp,48
	lw	s1,212(a0)
	li	s5,4096
	add	s5,a0,s5
	seqz	s1,s1
	neg	s1,s1
	andi	s1,s1,-2
	addi	s1,s1,5
	sw	s1,-1960(s5)
	mv	s2,a0
	lw	a0,2040(a0)
	li	s4,4096
	lw	s6,252(s2)
	addi	s4,s4,-384
	add	s4,s2,s4
	call	__floatunsisf
	addi	s3,s4,1144
	mv	s7,a0
	bne	s6,zero,.L579
	lw	a1,528(s2)
	lw	a0,524(s2)
	call	__divsf3
	mv	a5,a0
	mv	a0,s1
	mv	s1,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s1
	call	__mulsf3
	call	__fixsfsi
	sw	a0,-1956(s5)
	call	__floatsisf
	mv	a1,s7
	call	__divsf3
	mv	s1,a0
	sw	a0,-1804(s5)
.L580:
	lw	a0,40(s2)
	call	__floatsisf
	mv	a1,s7
	call	__divsf3
	lw	a1,.LC60
	mv	s4,a0
	mv	a0,s1
	call	__gtsf2
	ble	a0,zero,.L591
	lw	a7,.LC79
	lw	a6,.LC80
.L582:
	lw	a5,.LC86
	lw	a2,.LC83
	lw	a3,.LC84
	lw	a4,.LC85
	lw	a1,.LC82
	lw	a0,.LC59
	li	s1,4096
	add	s1,s2,s1
	mv	t1,zero
	sw	a5,-1772(s1)
	sw	t1,-1736(s1)
	sw	t1,-1732(s1)
	sw	a7,-1784(s1)
	sw	a6,-1776(s1)
	sw	a2,-1796(s1)
	sw	a3,-1788(s1)
	sw	a4,-1780(s1)
	sw	a1,-1792(s1)
	sw	s4,-1808(s1)
	sw	a0,-1800(s1)
	lw	a0,104(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1768(s1)
	lw	a0,108(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1764(s1)
	lw	a0,112(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1760(s1)
	lw	a0,116(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1756(s1)
	lw	a0,120(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1752(s1)
	lw	a0,124(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1748(s1)
	lw	a0,128(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1744(s1)
	lw	a0,132(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1740(s1)
	lw	a5,4(s3)
	beq	a5,zero,.L584
	lw	a0,72(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1784(s1)
	lw	a0,80(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1776(s1)
	lw	a0,76(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1780(s1)
	lw	a0,84(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1772(s1)
	lw	a0,88(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1800(s1)
	lw	a0,96(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1792(s1)
	lw	a0,92(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1796(s1)
	lw	a0,100(s3)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	sw	a0,-1788(s1)
.L584:
	li	a0,4096
	addi	a0,a0,-1696
	add	a0,s2,a0
	li	a2,32
	li	a1,0
	call	memset
	li	s1,4096
	mv	a0,s1
	addi	a0,a0,-1632
	add	s1,s2,s1
	sw	zero,-1568(s1)
	sw	zero,-1552(s1)
	sw	zero,-1536(s1)
	sw	zero,-1520(s1)
	add	a0,s2,a0
	li	a2,32
	li	a1,0
	call	memset
	li	a0,4096
	addi	a0,a0,-1664
	sw	zero,-1560(s1)
	sw	zero,-1544(s1)
	sw	zero,-1528(s1)
	sw	zero,-1512(s1)
	add	a0,s2,a0
	li	a2,32
	li	a1,0
	call	memset
	li	a0,4096
	addi	a0,a0,-1600
	sw	zero,-1564(s1)
	sw	zero,-1548(s1)
	sw	zero,-1532(s1)
	sw	zero,-1516(s1)
	add	a0,s2,a0
	li	a2,32
	li	a1,0
	call	memset
	lw	a5,.LC24
	mv	a4,zero
	sw	zero,-1556(s1)
	sw	zero,-1540(s1)
	sw	zero,-1524(s1)
	sw	zero,-1508(s1)
	sw	zero,-1712(s1)
	sw	a4,-1708(s1)
	sw	a5,-1704(s1)
	sw	a5,-1700(s1)
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	addi	sp,sp,48
	jr	ra
.L591:
	lw	a7,.LC81
	lw	a6,.LC66
	j	.L582
.L579:
	li	a5,6
	beq	s6,a5,.L581
	lw	s1,-1804(s5)
	j	.L580
.L581:
	lw	a0,-1896(s5)
	addi	s3,s4,1008
	call	__floatunsisf
	mv	s1,a0
	sw	a0,-1804(s5)
	j	.L580
	.size	initRLambdaMode, .-initRLambdaMode
	.align	1
	.globl	calcEstLambdaAndQp
	.type	calcEstLambdaAndQp, @function
calcEstLambdaAndQp:
	addi	sp,sp,-96
	sw	ra,92(sp)
	sw	s0,88(sp)
	sw	s1,84(sp)
	addi	s0,sp,96
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s5,68(sp)
	lbu	s5,20(a0)
	li	s2,4096
	mv	s1,a0
	seqz	s3,s5
	slli	s3,s3,2
	add	s3,a0,s3
	add	s2,s3,s2
	lw	a0,-1784(s2)
	call	__extendsfdf2
	mv	s6,a0
	lw	a0,-1776(s2)
	mv	s4,a1
	call	__extendsfdf2
	mv	s8,a0
	lw	a0,1928(s1)
	mv	s7,a1
	call	__floatsisf
	mv	s9,a0
	lw	a0,2040(s1)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s9
	call	__divsf3
	call	__extendsfdf2
	mv	a2,s8
	mv	a3,s7
	call	pow
	mv	a2,a0
	mv	a3,a1
	mv	a0,s6
	mv	a1,s4
	call	__muldf3
	call	__truncdfsf2
	mv	s4,a0
	lw	a0,-1736(s2)
	mv	a1,zero
	call	__gtsf2
	ble	a0,zero,.L668
	lw	s2,.LC89
	mv	a0,s4
	mv	a1,s2
	call	__gtsf2
	ble	a0,zero,.L675
.L604:
	li	s4,4096
	add	a5,s3,s4
	sw	s2,-1728(a5)
	sw	s2,-1720(a5)
	lw	s7,24(s1)
	li	a5,4
	bgt	s7,a5,.L679
.L593:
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
	addi	sp,sp,96
	jr	ra
.L668:
	lw	s2,.LC88
	mv	a0,s4
	mv	a1,s2
	call	__gtsf2
	bgt	a0,zero,.L604
.L675:
	lw	s6,.LC83
	mv	a0,s4
	mv	a1,s6
	call	__ltsf2
	mv	s2,s6
	blt	a0,zero,.L600
	mv	s2,s4
.L600:
	mv	a0,s2
	call	__extendsfdf2
	lla	a5,.LC90
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__ltdf2
	bge	a0,zero,.L604
	li	s4,4096
	add	a5,s3,s4
	mv	s2,s6
	sw	s2,-1728(a5)
	sw	s2,-1720(a5)
	lw	s7,24(s1)
	li	a5,4
	ble	s7,a5,.L593
.L679:
	mv	a0,s2
	call	__extendsfdf2
	call	log
	lla	s2,.LC91
	lw	a2,0(s2)
	lw	a3,4(s2)
	lla	s6,.LC92
	call	__muldf3
	lw	a2,0(s6)
	lw	a3,4(s6)
	call	__adddf3
	lla	a5,.LC30
	lw	a3,4(a5)
	lw	a2,0(a5)
	call	__adddf3
	call	__fixdfsi
	addi	a5,s4,-384
	add	a5,s1,a5
	sw	a0,244(s1)
	sw	a0,240(s1)
	lw	a4,252(s1)
	addi	s9,a5,1144
	add	s4,s1,s4
	li	a3,6
	beq	s5,zero,.L680
	lw	s8,-2004(s4)
	lw	s5,-2000(s4)
	beq	a4,a3,.L609
	lw	a2,768(s4)
	li	a5,1
	bleu	a2,a5,.L611
	sw	s10,48(sp)
	sw	s11,44(sp)
.L610:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-1948(a5)
	lw	s4,-1944(a5)
.L614:
	mv	s7,zero
	ble	s4,zero,.L615
	sub	a0,a0,s4
	sw	a2,-68(s0)
	call	__floatsisf
	mv	a5,a0
	mv	a0,s4
	mv	s4,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	lw	a1,.LC33
	slli	a0,a0,1
	srli	a0,a0,1
	call	__mulsf3
	lw	a2,-68(s0)
	mv	s7,a0
.L615:
	lw	t1,56(s9)
	lw	s11,52(s9)
	sw	a2,-84(s0)
	sw	t1,-80(s0)
	sub	a0,t1,s11
	call	__floatunsisf
	lw	a5,40(s9)
	lw	s10,36(s9)
	mv	s4,a0
	sub	a0,a5,s10
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	mv	s4,a0
	mv	a0,s10
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s7
	call	__subsf3
	mv	a1,a0
	mv	a0,s4
	call	__mulsf3
	mv	s4,a0
	mv	a0,s11
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s4
	call	__addsf3
	call	__fixsfsi
	lw	a7,64(s9)
	lw	s4,60(s9)
	lw	a5,44(s9)
	sw	a0,-76(s0)
	sub	a0,a7,s4
	sw	a7,-72(s0)
	sw	a5,-68(s0)
	call	__floatunsisf
	lw	a4,48(s9)
	lw	a5,-68(s0)
	mv	s10,a0
	sub	a0,a4,a5
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s10
	call	__divsf3
	mv	s10,a0
	lw	a0,-68(s0)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s7
	call	__subsf3
	mv	a1,a0
	mv	a0,s10
	call	__mulsf3
	mv	s7,a0
	mv	a0,s4
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s7
	call	__addsf3
	call	__fixsfsi
	lw	a2,-84(s0)
	li	a4,2
	lw	a7,-72(s0)
	lw	a5,-76(s0)
	lw	t1,-80(s0)
	mv	a3,a0
	beq	a2,a4,.L681
	mv	a4,a5
	bgeu	a5,s11,.L629
	mv	a4,s11
.L629:
	bleu	a4,t1,.L630
	mv	a4,t1
.L630:
	bgeu	a3,s4,.L631
	mv	a3,s4
.L631:
	bleu	a3,a7,.L626
	mv	a3,a7
.L626:
	sw	a4,20(s9)
	sw	a4,24(s9)
	sw	a3,28(s9)
	sw	a3,32(s9)
	lbu	a5,20(s1)
	lw	a0,244(s1)
	beq	a5,zero,.L673
	lw	s7,24(s1)
	lw	s10,48(sp)
	lw	s11,44(sp)
.L611:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1940(a5)
	lw	a3,36(s1)
	addi	a5,a4,3
	beq	a3,s7,.L678
	addi	a4,a4,-3
.L678:
	bgeu	a4,a0,.L637
	mv	a4,a0
.L637:
	bleu	a4,a5,.L636
	mv	a4,a5
.L636:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-1928(a5)
	addi	a5,a3,-4
	bgeu	a5,a4,.L639
	mv	a5,a4
.L639:
	addi	a3,a3,4
	bleu	a5,a3,.L641
	mv	a5,a3
.L641:
	mv	a0,s5
	bge	s5,a5,.L646
	mv	a0,a5
.L646:
	ble	a0,s8,.L647
	mv	a0,s8
.L647:
	li	a5,4096
	sw	a0,244(s1)
	add	s1,s1,a5
	sw	a0,-1980(s1)
	call	__floatsisf
	call	__extendsfdf2
	lw	a2,0(s6)
	lw	a3,4(s6)
	call	__subdf3
	lw	a2,0(s2)
	lw	a3,4(s2)
	call	__divdf3
	call	exp
	call	__truncdfsf2
	lw	s6,.LC88
	mv	s1,a0
	mv	a1,s6
	call	__gtsf2
	bgt	a0,zero,.L648
	lw	s6,.LC83
	mv	a0,s1
	mv	a1,s6
	call	__ltsf2
	blt	a0,zero,.L648
	mv	s6,s1
.L648:
	li	a5,4096
	add	s3,s3,a5
	sw	s6,-1728(s3)
	j	.L593
.L680:
	lw	s8,-1996(s4)
	lw	s5,-1992(s4)
	beq	a4,a3,.L682
	lw	a2,768(s4)
	li	a5,1
	mv	a4,a3
	bleu	a2,a5,.L613
	sw	s10,48(sp)
	sw	s11,44(sp)
.L612:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-1936(a5)
	lw	s4,-1932(a5)
	j	.L614
.L673:
	lw	s10,48(sp)
	lw	s11,44(sp)
.L613:
	li	a5,4096
	add	a5,s1,a5
	lw	a1,-1940(a5)
	lw	a2,-1928(a5)
	sub	a5,a1,a4
	bgeu	a5,a0,.L642
	mv	a5,a0
.L642:
	add	a1,a1,a4
	bleu	a5,a1,.L643
	mv	a5,a1
.L643:
	sub	a4,a2,a3
	bgeu	a5,a4,.L644
	mv	a5,a4
.L644:
	add	a2,a2,a3
	bleu	a5,a2,.L641
	mv	a5,a2
	j	.L641
.L681:
	li	a4,5
	bgtu	s11,a4,.L617
	mv	a4,a5
	bgeu	a5,s11,.L618
	mv	a4,s11
.L618:
	li	a2,6
	bleu	a4,a2,.L620
	mv	a4,a2
.L620:
	li	a2,5
	bgtu	s4,a2,.L623
	bgeu	a3,s4,.L624
	mv	a3,s4
.L624:
	li	a5,6
	bleu	a3,a5,.L626
	mv	a3,a5
	j	.L626
.L609:
	lw	a2,632(s4)
	li	a4,1
	bleu	a2,a4,.L611
	sw	s10,48(sp)
	sw	s11,44(sp)
	addi	s9,a5,1008
	j	.L610
.L682:
	lw	a2,632(s4)
	li	a3,1
	bleu	a2,a3,.L655
	sw	s10,48(sp)
	sw	s11,44(sp)
	addi	s9,a5,1008
	j	.L612
.L617:
	li	a2,6
	mv	a4,a5
	bge	a5,a2,.L621
	mv	a4,a2
.L621:
	bleu	a4,s11,.L620
	mv	a4,s11
	j	.L620
.L655:
	mv	a3,a4
	j	.L613
.L623:
	li	a2,6
	bge	a3,a2,.L627
	mv	a3,a2
.L627:
	bleu	a3,s4,.L626
	mv	a3,s4
	j	.L626
	.size	calcEstLambdaAndQp, .-calcEstLambdaAndQp
	.align	1
	.globl	updatePFrameAlphaAndBeta
	.type	updatePFrameAlphaAndBeta, @function
updatePFrameAlphaAndBeta:
	addi	sp,sp,-128
	sw	ra,124(sp)
	sw	s0,120(sp)
	sw	s1,116(sp)
	addi	s0,sp,128
	sw	s2,112(sp)
	sw	s3,108(sp)
	sw	s4,104(sp)
	sw	s8,88(sp)
	sw	s5,100(sp)
	sw	s6,96(sp)
	sw	s7,92(sp)
	sw	s9,84(sp)
	sw	s10,80(sp)
	sw	s11,76(sp)
	mv	s1,a0
	lw	a0,2040(a0)
	li	s2,4096
	add	s2,s1,s2
	call	__floatunsisf
	lw	s8,-1932(s2)
	lw	s9,-1936(s2)
	mv	s2,a0
	mv	a0,s8
	call	__floatunsisf
	lbu	a5,20(s1)
	mv	a4,a0
	mv	a0,s9
	seqz	a5,a5
	mv	s3,a4
	sw	a4,-84(s0)
	sw	a5,-80(s0)
	call	__floatunsisf
	mv	a1,s2
	call	__divsf3
	mv	a1,s2
	mv	s4,a0
	mv	a0,s3
	call	__divsf3
	mv	a1,zero
	mv	s2,a0
	call	__gtsf2
	ble	a0,zero,.L786
	mv	a1,s2
	mv	a0,s4
	call	__divsf3
	sw	a0,-108(s0)
.L684:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1780(a5)
	lw	a3,-1716(a5)
	lw	s2,-1772(a5)
	mv	a0,a4
	sw	a4,-96(s0)
	sw	a3,-76(s0)
	sw	s2,-104(s0)
	call	__extendsfdf2
	mv	s6,a0
	mv	a0,s4
	mv	s5,a1
	call	__extendsfdf2
	mv	a5,a0
	mv	a0,s2
	mv	s7,a5
	sw	a5,-100(s0)
	mv	s10,a1
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	mv	s3,a0
	mv	s2,a1
	mv	a0,s7
	mv	a1,s10
	call	pow
	sw	a0,-88(s0)
	sw	a1,-92(s0)
	bleu	s9,s8,.L755
	sub	a0,s9,s8
	call	__floatunsisf
	lw	a1,-84(s0)
	call	__divsf3
	lw	a1,.LC49
	mv	s11,a0
	call	__gtsf2
	ble	a0,zero,.L794
	lw	s7,.LC59
	lw	s11,.LC58
	j	.L686
.L794:
	lw	s7,.LC58
	mv	a0,s11
	mv	a1,s7
	call	__gtsf2
	bgt	a0,zero,.L757
.L755:
	lw	s7,.LC83
	lw	s11,.LC84
.L686:
	lw	a0,-76(s0)
	li	a5,4096
	add	a5,s1,a5
	sw	s7,-1796(a5)
	sw	s11,-1788(a5)
	call	__extendsfdf2
	lla	a5,.LC94
	lw	a6,4(a5)
	lw	a5,0(a5)
	sw	a0,-112(s0)
	mv	a3,a6
	mv	a2,a5
	sw	a1,-116(s0)
	sw	a5,-72(s0)
	sw	a6,-68(s0)
	call	__ltdf2
	blt	a0,zero,.L687
	lw	a2,-88(s0)
	lw	a3,-92(s0)
	mv	a0,s6
	mv	a1,s5
	call	__muldf3
	call	__truncdfsf2
	sw	a0,-88(s0)
	call	__extendsfdf2
	lw	a2,-72(s0)
	lw	a3,-68(s0)
	call	__ltdf2
	bge	a0,zero,.L795
.L687:
	mv	a0,s7
	call	__extendsfdf2
	lla	s7,.LC30
	lw	a2,0(s7)
	lw	a3,4(s7)
	lla	s4,.LC77
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,0(s4)
	lw	a1,4(s4)
	call	__subdf3
	mv	a3,s5
	mv	a2,s6
	call	__muldf3
	call	__truncdfsf2
	mv	s5,a0
	mv	a0,s11
	call	__extendsfdf2
	lw	a2,0(s7)
	lw	a3,4(s7)
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,0(s4)
	lw	a1,4(s4)
	call	__subdf3
	mv	a2,s3
	mv	a3,s2
	call	__muldf3
	call	__truncdfsf2
	mv	s4,a0
.L690:
	li	s2,4096
	add	s2,s1,s2
	lw	s3,-1756(s2)
	mv	a1,s5
	mv	a0,s3
	call	__ltsf2
	blt	a0,zero,.L744
	lw	s3,-1760(s2)
	mv	a1,s5
	mv	a0,s3
	call	__gtsf2
	ble	a0,zero,.L796
.L744:
	li	s5,4096
	add	s5,s1,s5
	lw	s2,-1740(s5)
	mv	a1,s4
	mv	a0,s2
	call	__ltsf2
	blt	a0,zero,.L748
	lw	s2,-1744(s5)
	mv	a1,s4
	mv	a0,s2
	call	__gtsf2
	ble	a0,zero,.L797
.L748:
	li	a5,4096
	add	a5,s1,a5
	lw	s5,-1732(a5)
	mv	a1,zero
	lw	s4,-1724(a5)
	mv	a0,s5
	call	__gtsf2
	ble	a0,zero,.L752
	mv	a0,s5
	lla	s6,.LC30
	call	__extendsfdf2
	lw	a2,0(s6)
	lw	a3,4(s6)
	call	__muldf3
	mv	s5,a0
	mv	a0,s4
	mv	s4,a1
	call	__extendsfdf2
	lw	a2,0(s6)
	lw	a3,4(s6)
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s4
	call	__adddf3
	call	__truncdfsf2
	mv	s4,a0
.L752:
	lw	a5,-80(s0)
	li	a4,4096
	slli	a5,a5,2
	add	a5,s1,a5
	add	s1,s1,a4
	sw	s4,-1732(s1)
	add	a5,a5,a4
	sw	s3,-1784(a5)
	sw	s2,-1776(a5)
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
.L795:
	lla	a5,.LC95
	lw	a0,-100(s0)
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a1,s10
	call	__ltdf2
	blt	a0,zero,.L687
	lw	s10,-76(s0)
	lw	a1,.LC26
	mv	a0,s10
	call	__mulsf3
	lw	s3,-88(s0)
	mv	s2,a0
	mv	a1,a0
	mv	a0,s3
	call	__gtsf2
	bgt	a0,zero,.L691
	lw	a1,.LC26
	mv	a0,s10
	call	__divsf3
	mv	s2,a0
	mv	a1,a0
	mv	a0,s3
	call	__ltsf2
	blt	a0,zero,.L691
	mv	s2,s3
.L691:
	sub	a0,s9,s8
	call	__floatunsisf
	lw	a1,-84(s0)
	li	s10,4096
	add	s10,s1,s10
	call	__divsf3
	mv	s8,a0
	lw	a1,-116(s0)
	lw	a0,-112(s0)
	call	log
	mv	s3,a0
	mv	a0,s2
	mv	s2,a1
	call	__extendsfdf2
	call	log
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s2
	call	__subdf3
	lw	s2,-1556(s10)
	mv	s3,a1
	sw	a0,-72(s0)
	call	__truncdfsf2
	srai	a4,s2,31
	srli	a4,a4,29
	add	a5,s2,a4
	andi	a5,a5,7
	sub	a5,a5,a4
	slli	a5,a5,2
	add	a5,s10,a5
	sw	a0,-1600(a5)
	addi	a5,s2,1
	sw	a5,-1556(s10)
	mv	a1,zero
	mv	s9,a0
	mv	a0,s8
	call	__gtsf2
	lw	a5,-1700(s10)
	sgt	s2,a0,zero
	mv	a0,s7
	sw	a5,-76(s0)
	call	__extendsfdf2
	lw	a3,-72(s0)
	lw	s7,-1524(s10)
	slli	s2,s2,1
	mv	a2,a3
	mv	a3,s3
	call	__muldf3
	mv	a2,s6
	mv	a3,s5
	call	__muldf3
	call	__truncdfsf2
	addi	s2,s2,-1
	mv	s3,a0
	beq	s7,zero,.L697
	beq	s2,s7,.L697
	lw	a5,-1508(s10)
	li	a4,2
	addi	a5,a5,1
	sw	a5,-1508(s10)
	ble	a5,a4,.L698
	lw	s6,.LC84
	mv	a0,s8
	mv	a1,s6
	call	__ltsf2
	blt	a0,zero,.L703
	lw	s5,-76(s0)
	mv	a1,s3
	mv	a0,s5
	call	__mulsf3
	lw	a1,.LC49
	call	__mulsf3
	lw	a1,.LC57
	mv	s3,a0
	mv	a0,s5
	call	__mulsf3
	lw	s7,.LC58
	mv	s5,a0
	mv	a1,s7
	call	__ltsf2
	blt	a0,zero,.L708
	sw	s5,-1700(s10)
.L706:
	lw	a5,-96(s0)
	lw	a1,.LC49
	li	s7,-2147483648
	xor	a0,s7,a5
	call	__mulsf3
	xor	s7,a0,s7
	mv	s5,a0
	mv	a1,s7
	mv	a0,s3
	call	__gtsf2
	bgt	a0,zero,.L713
	mv	a1,s3
	mv	a0,s5
	call	__gtsf2
	mv	s7,s5
	bgt	a0,zero,.L713
	mv	s7,s3
.L713:
	lw	a0,-96(s0)
	mv	a1,s7
	call	__addsf3
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1564(a4)
	mv	s5,a0
	srai	a2,a3,31
	srli	a2,a2,29
	add	a5,a3,a2
	andi	a5,a5,7
	sub	a5,a5,a2
	slli	a5,a5,2
	add	a5,a4,a5
	sw	s9,-1664(a5)
	lw	a5,-1532(a4)
	addi	a3,a3,1
	sw	a3,-1564(a4)
	beq	a5,zero,.L717
	beq	s2,a5,.L717
	lw	a5,-1516(a4)
	li	s3,1
	li	a3,2
	add	a5,a5,s3
	sw	a5,-1516(a4)
	bgt	a5,a3,.L718
.L719:
	li	a5,4096
	add	a5,s1,a5
	sw	s2,-1532(a5)
	li	s3,0
.L718:
	lw	a0,-108(s0)
	call	__extendsfdf2
	call	log
	call	__truncdfsf2
	lw	s2,.LC93
	mv	s7,a0
	mv	a1,s2
	call	__gtsf2
	bgt	a0,zero,.L720
	lw	s2,.LC96
	mv	a0,s7
	mv	a1,s2
	call	__ltsf2
	blt	a0,zero,.L720
	mv	s2,s7
.L720:
	lw	a1,.LC24
	mv	a0,s4
	call	__gtsf2
	ble	a0,zero,.L791
	mv	a0,s2
	mv	a1,s11
	call	__mulsf3
	mv	s2,a0
.L726:
	li	s4,4096
	mv	a1,s6
	add	s4,s1,s4
	mv	a0,s8
	lw	s6,-1708(s4)
	call	__ltsf2
	bge	a0,zero,.L792
	lw	a5,-1548(s4)
	li	a4,4
	addi	a5,a5,1
	sw	a5,-1548(s4)
	ble	a5,a4,.L729
	lw	a1,.LC57
	mv	a0,s6
	call	__mulsf3
	lw	s3,.LC58
	mv	s2,a0
	mv	a1,s3
	call	__ltsf2
	blt	a0,zero,.L730
	sw	s2,-1708(s4)
	mv	s2,zero
.L742:
	mv	a1,s2
.L740:
	lw	a0,-104(s0)
	call	__addsf3
	mv	s4,a0
	j	.L690
.L797:
	mv	s2,s4
	j	.L748
.L796:
	mv	s3,s5
	j	.L744
.L786:
	lw	a5,.LC24
	sw	a5,-108(s0)
	j	.L684
.L757:
	lw	s11,.LC83
	j	.L686
.L697:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1508(a5)
.L698:
	lw	s6,.LC84
	li	s5,4096
	add	s5,s1,s5
	sw	s2,-1524(s5)
	mv	a1,s6
	mv	a0,s8
	call	__ltsf2
	blt	a0,zero,.L703
	lw	a1,.LC82
	mv	a0,s8
	call	__gtsf2
	ble	a0,zero,.L798
	lw	s7,-76(s0)
	lw	a1,.LC49
	mv	a0,s7
	call	__ltsf2
	blt	a0,zero,.L712
	mv	a0,s3
	mv	a1,s7
	call	__mulsf3
	mv	s3,a0
	j	.L706
.L703:
	li	s5,4096
	add	s5,s1,s5
	lw	a5,-1540(s5)
	li	a4,4
	addi	a5,a5,1
	sw	a5,-1540(s5)
	ble	a5,a4,.L799
	lw	a1,.LC57
	lw	a0,-76(s0)
	call	__mulsf3
	lw	s7,.LC58
	mv	s3,a0
	mv	a1,s7
	call	__ltsf2
	blt	a0,zero,.L705
	sw	s3,-1700(s5)
	mv	s3,zero
	j	.L706
.L799:
	lw	a0,-76(s0)
	mv	a1,s3
	call	__mulsf3
	lw	a1,.LC59
	call	__mulsf3
	mv	s3,a0
	j	.L706
.L798:
	lw	a1,-76(s0)
	mv	a0,s3
	call	__mulsf3
	mv	s3,a0
	j	.L706
.L717:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1516(a5)
	j	.L719
.L792:
	beq	s3,zero,.L734
	mv	a1,s6
	mv	a0,s2
	call	__mulsf3
	lw	a1,.LC49
	call	__mulsf3
	lw	a1,.LC57
	mv	s2,a0
	mv	a0,s6
	call	__mulsf3
	lw	s6,.LC58
	mv	s3,a0
	mv	a1,s6
	call	__ltsf2
	blt	a0,zero,.L735
	sw	s3,-1708(s4)
	lw	s3,.LC49
.L733:
	mv	a1,s3
	mv	a0,s2
	call	__gtsf2
	mv	a1,s3
	bgt	a0,zero,.L740
	lw	s3,.LC50
	mv	a0,s2
	mv	a1,s3
	call	__ltsf2
	mv	a1,s3
	bge	a0,zero,.L742
	j	.L740
.L791:
	li	a0,-2147483648
	xor	a0,a0,s2
	mv	a1,s11
	call	__mulsf3
	mv	s2,a0
	j	.L726
.L729:
	mv	a1,s6
	mv	a0,s2
	call	__mulsf3
	lw	a1,.LC59
	call	__mulsf3
	mv	s2,a0
	lw	s3,.LC49
	j	.L733
.L734:
	lw	a1,.LC82
	mv	a0,s8
	call	__gtsf2
	bgt	a0,zero,.L737
	mv	a0,s2
	mv	a1,s6
	call	__mulsf3
	mv	s2,a0
	lw	s3,.LC49
	j	.L733
.L735:
	lw	s3,.LC49
	sw	s6,-1708(s4)
	j	.L733
.L737:
	lw	s3,.LC49
	mv	a0,s6
	mv	a1,s3
	call	__ltsf2
	blt	a0,zero,.L739
	mv	a0,s2
	mv	a1,s6
	call	__mulsf3
	mv	s2,a0
	j	.L733
.L705:
	sw	s7,-1700(s5)
	mv	s3,zero
	j	.L706
.L708:
	sw	s7,-1700(s10)
	j	.L706
.L730:
	sw	s3,-1708(s4)
	mv	s2,zero
	j	.L742
.L712:
	lw	a5,.LC24
	sw	zero,-1540(s5)
	sw	zero,-1508(s5)
	sw	a5,-1700(s5)
	j	.L706
.L739:
	lw	a5,.LC24
	sw	zero,-1548(s4)
	sw	zero,-1516(s4)
	sw	a5,-1708(s4)
	j	.L733
	.size	updatePFrameAlphaAndBeta, .-updatePFrameAlphaAndBeta
	.align	1
	.globl	updateIFrameAlphaAndBeta
	.type	updateIFrameAlphaAndBeta, @function
updateIFrameAlphaAndBeta:
	addi	sp,sp,-192
	sw	ra,188(sp)
	sw	s0,184(sp)
	sw	s1,180(sp)
	addi	s0,sp,192
	sw	s2,176(sp)
	sw	s3,172(sp)
	sw	s4,168(sp)
	sw	s5,164(sp)
	sw	s9,148(sp)
	sw	s10,144(sp)
	sw	s6,160(sp)
	sw	s7,156(sp)
	sw	s8,152(sp)
	sw	s11,140(sp)
	mv	s1,a0
	lw	a0,2040(a0)
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	li	s2,4096
	call	__floatunsisf
	lw	a4,.LC62
	lla	a5,.LANCHOR0
	add	s2,s1,s2
	lw	t5,468(a5)
	lw	t4,472(a5)
	lw	t3,476(a5)
	lw	t1,480(a5)
	lw	a7,484(a5)
	lw	a6,488(a5)
	lw	a2,496(a5)
	lw	a3,500(a5)
	lw	t0,.LC49
	lw	t6,.LC58
	lw	a1,492(a5)
	mv	s3,a0
	lw	s10,-1948(s2)
	sw	a4,-124(s0)
	lla	a0,.LC24
	lw	a4,504(a5)
	lbu	a5,20(s1)
	lw	s4,0(a0)
	sw	t0,-116(s0)
	sw	t6,-112(s0)
	sw	t5,-108(s0)
	sw	t4,-104(s0)
	sw	t3,-100(s0)
	sw	t1,-96(s0)
	sw	a7,-92(s0)
	sw	a6,-88(s0)
	sw	a2,-80(s0)
	sw	a3,-76(s0)
	seqz	a5,a5
	sw	a1,-84(s0)
	mv	a0,s10
	sw	a4,-72(s0)
	sw	a5,-148(s0)
	sw	s4,-120(s0)
	call	__floatunsisf
	mv	a1,s3
	call	__divsf3
	lw	s9,-1944(s2)
	sw	a0,-140(s0)
	mv	s5,a0
	mv	a0,s9
	call	__floatunsisf
	mv	a1,s3
	mv	s2,a0
	call	__divsf3
	mv	a1,zero
	mv	s3,a0
	sw	a0,-180(s0)
	call	__gtsf2
	ble	a0,zero,.L925
	mv	a1,s3
	mv	a0,s5
	call	__divsf3
	sw	a0,-176(s0)
.L801:
	li	a5,4096
	add	s8,s1,a5
	lw	a5,-1784(s8)
	lw	a4,-1720(s8)
	lw	s3,-1776(s8)
	mv	a0,a5
	sw	a4,-144(s0)
	sw	a5,-160(s0)
	sw	s3,-164(s0)
	call	__extendsfdf2
	mv	s7,a0
	lw	a0,-140(s0)
	mv	s6,a1
	call	__extendsfdf2
	mv	s5,a0
	mv	a0,s3
	mv	s11,a1
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	mv	s4,a0
	mv	s3,a1
	mv	a0,s5
	mv	a1,s11
	call	pow
	mv	a5,a0
	sub	a0,s10,s9
	sw	a5,-152(s0)
	sw	a1,-156(s0)
	call	__floatsisf
	mv	a1,s2
	call	__divsf3
	lw	a1,.LC60
	mv	s2,a0
	lw	a0,-1804(s8)
	li	s9,4
	call	__ltsf2
	srli	s10,a0,31
	xori	s10,s10,1
	andi	s10,s10,0xff
	slli	a4,s10,3
	addi	a5,s0,-124
	add	s8,a5,a4
	slli	s10,s10,1
.L805:
	lw	a0,0(s8)
	mv	a1,s2
	call	__ltsf2
	blt	a0,zero,.L804
	addi	s10,s10,1
	addi	s8,s8,4
	bne	s10,s9,.L805
.L804:
	slli	s10,s10,2
	add	a5,s10,s0
	lw	s9,-108(a5)
	lw	s10,-88(a5)
	lw	a0,-144(s0)
	li	a5,4096
	add	a5,s1,a5
	sw	s9,-1800(a5)
	sw	s10,-1792(a5)
	call	__extendsfdf2
	lla	a5,.LC94
	lw	a6,4(a5)
	lw	a5,0(a5)
	sw	a0,-168(s0)
	mv	a3,a6
	mv	a2,a5
	sw	a1,-172(s0)
	sw	a5,-136(s0)
	sw	a6,-132(s0)
	call	__ltdf2
	blt	a0,zero,.L806
	lw	a2,-152(s0)
	lw	a3,-156(s0)
	mv	a0,s7
	mv	a1,s6
	call	__muldf3
	call	__truncdfsf2
	mv	s8,a0
	call	__extendsfdf2
	lw	a2,-136(s0)
	lw	a3,-132(s0)
	call	__ltdf2
	bge	a0,zero,.L934
.L806:
	mv	a0,s9
	lla	s8,.LC30
	call	__extendsfdf2
	lw	a2,0(s8)
	lw	a3,4(s8)
	lla	s5,.LC77
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,0(s5)
	lw	a1,4(s5)
	call	__subdf3
	mv	a2,s7
	mv	a3,s6
	call	__muldf3
	call	__truncdfsf2
	mv	s2,a0
	mv	a0,s10
	call	__extendsfdf2
	lw	a2,0(s8)
	lw	a3,4(s8)
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,0(s5)
	lw	a1,4(s5)
	call	__subdf3
	mv	a2,s4
	mv	a3,s3
	call	__muldf3
	call	__truncdfsf2
	mv	s4,a0
.L809:
	li	s5,4096
	add	s5,s1,s5
	lw	s3,-1764(s5)
	mv	a1,s2
	mv	a0,s3
	call	__ltsf2
	blt	a0,zero,.L873
	lw	s3,-1768(s5)
	mv	a1,s2
	mv	a0,s3
	call	__gtsf2
	ble	a0,zero,.L935
.L873:
	li	s5,4096
	add	s5,s1,s5
	lw	s2,-1748(s5)
	mv	a1,s4
	mv	a0,s2
	call	__ltsf2
	blt	a0,zero,.L877
	lw	s2,-1752(s5)
	mv	a1,s4
	mv	a0,s2
	call	__gtsf2
	ble	a0,zero,.L936
.L877:
	li	a5,4096
	add	a5,s1,a5
	lw	s5,-1736(a5)
	mv	a1,zero
	lw	s4,-1728(a5)
	mv	a0,s5
	call	__gtsf2
	ble	a0,zero,.L881
	mv	a0,s5
	lla	s6,.LC30
	call	__extendsfdf2
	lw	a2,0(s6)
	lw	a3,4(s6)
	call	__muldf3
	mv	s5,a0
	mv	a0,s4
	mv	s4,a1
	call	__extendsfdf2
	lw	a2,0(s6)
	lw	a3,4(s6)
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s4
	call	__adddf3
	call	__truncdfsf2
	mv	s4,a0
.L881:
	lw	a5,-148(s0)
	li	a4,4096
	slli	a5,a5,2
	add	a5,s1,a5
	add	s1,s1,a4
	add	a5,a5,a4
	sw	s4,-1736(s1)
	sw	s3,-1784(a5)
	sw	s2,-1776(a5)
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L937
	lw	ra,188(sp)
	lw	s0,184(sp)
	lw	s1,180(sp)
	lw	s2,176(sp)
	lw	s3,172(sp)
	lw	s4,168(sp)
	lw	s5,164(sp)
	lw	s6,160(sp)
	lw	s7,156(sp)
	lw	s8,152(sp)
	lw	s9,148(sp)
	lw	s10,144(sp)
	lw	s11,140(sp)
	addi	sp,sp,192
	jr	ra
.L934:
	lla	a5,.LC95
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s5
	mv	a1,s11
	call	__ltdf2
	blt	a0,zero,.L806
	lw	s4,-144(s0)
	lw	a1,.LC26
	mv	a0,s4
	call	__mulsf3
	mv	s3,a0
	mv	a1,a0
	mv	a0,s8
	call	__gtsf2
	bgt	a0,zero,.L810
	lw	a1,.LC26
	mv	a0,s4
	call	__divsf3
	mv	s3,a0
	mv	a1,a0
	mv	a0,s8
	call	__ltsf2
	blt	a0,zero,.L810
	mv	s3,s8
.L810:
	lw	a0,-168(s0)
	lw	a1,-172(s0)
	call	log
	mv	s4,a0
	mv	a0,s3
	mv	s3,a1
	call	__extendsfdf2
	call	log
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s3
	call	__subdf3
	li	a7,4096
	add	s8,s1,a7
	lw	s3,-1560(s8)
	sw	a1,-144(s0)
	sw	a0,-152(s0)
	call	__truncdfsf2
	srai	a3,s3,31
	srli	a3,a3,29
	add	a5,s3,a3
	andi	a5,a5,7
	sub	a5,a5,a3
	slli	a5,a5,2
	add	a5,s8,a5
	sw	a0,-1632(a5)
	addi	s3,s3,1
	sw	s3,-1560(s8)
	mv	a1,zero
	mv	s4,a0
	mv	a0,s2
	call	__gtsf2
	lw	t1,-1528(s8)
	lw	a4,-144(s0)
	li	a5,-2147483648
	sgt	s3,a0,zero
	mv	a0,s9
	sw	t1,-136(s0)
	xor	s9,a5,a4
	call	__extendsfdf2
	lw	a6,-152(s0)
	mv	a2,a0
	mv	a3,a1
	mv	a0,a6
	mv	a1,s9
	call	__muldf3
	mv	a3,s6
	mv	a2,s7
	call	__muldf3
	call	__truncdfsf2
	lw	t1,-136(s0)
	li	a5,-2147483648
	slli	s3,s3,1
	addi	a5,a5,-1
	and	s6,s2,a5
	lw	s5,-1704(s8)
	addi	s3,s3,-1
	mv	s2,a0
	beq	t1,zero,.L816
	beq	s3,t1,.L816
	lw	a5,-1512(s8)
	li	a4,2
	addi	a5,a5,1
	sw	a5,-1512(s8)
	ble	a5,a4,.L817
	lw	s7,.LC84
	mv	a0,s6
	mv	a1,s7
	call	__ltsf2
	blt	a0,zero,.L822
	lw	a1,.LC57
	mv	a0,s5
	call	__mulsf3
	mv	a5,a0
	mv	a1,s2
	mv	a0,s5
	mv	s5,a5
	call	__mulsf3
	lw	a1,.LC49
	call	__mulsf3
	lw	s9,.LC58
	mv	s2,a0
	mv	a0,s5
	mv	a1,s9
	call	__ltsf2
	blt	a0,zero,.L829
	mv	s9,s5
.L829:
	sw	s9,-1704(s8)
	j	.L827
.L936:
	mv	s2,s4
	j	.L877
.L935:
	mv	s3,s2
	j	.L873
.L925:
	sw	s4,-176(s0)
	j	.L801
.L816:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1512(a5)
.L817:
	lw	s7,.LC84
	li	s9,4096
	add	s9,s1,s9
	sw	s3,-1528(s9)
	mv	a1,s7
	mv	a0,s6
	call	__ltsf2
	blt	a0,zero,.L822
	lw	a1,.LC82
	mv	a0,s6
	call	__gtsf2
	bgt	a0,zero,.L831
.L933:
	mv	a0,s2
	mv	a1,s5
	call	__mulsf3
	mv	s2,a0
.L832:
	lw	s8,252(s1)
	li	a5,6
	bne	s8,a5,.L834
	mv	a1,s2
	mv	a0,s2
	call	__addsf3
	mv	s2,a0
.L835:
	lw	s5,-160(s0)
	lw	a1,.LC66
	li	s8,6
	mv	a0,s5
	call	__mulsf3
	mv	a1,s2
	sw	a0,-136(s0)
	call	__ltsf2
	lw	a5,-136(s0)
	blt	a0,zero,.L836
	lw	a1,.LC49
	li	a0,-2147483648
	xor	a0,a0,s5
	call	__mulsf3
	mv	a1,s2
	mv	s8,a0
	call	__gtsf2
	mv	a5,s8
	ble	a0,zero,.L938
	li	s8,6
	j	.L836
.L822:
	li	a5,4096
	add	s8,s1,a5
	lw	a4,-1544(s8)
	li	a3,2
	addi	a4,a4,1
	sw	a4,-1544(s8)
	bgt	a4,a3,.L820
	mv	a1,s2
	mv	a0,s5
	call	__mulsf3
	lw	a1,.LC59
	call	__mulsf3
	mv	s2,a0
.L827:
	lw	s8,252(s1)
	li	a5,6
	beq	s8,a5,.L835
.L834:
	lw	a4,-160(s0)
	lw	a1,.LC49
	li	a5,-2147483648
	xor	a0,a5,a4
	call	__mulsf3
	li	a5,-2147483648
	xor	a5,a0,a5
	mv	s9,a0
	mv	a1,s2
	mv	a0,a5
	sw	a5,-136(s0)
	call	__ltsf2
	lw	a5,-136(s0)
	blt	a0,zero,.L836
	mv	a1,s2
	mv	a0,s9
	call	__gtsf2
	mv	a5,s9
	bgt	a0,zero,.L836
	mv	a5,s2
.L836:
	lw	a0,-160(s0)
	mv	a1,a5
	call	__addsf3
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1568(a4)
	mv	s2,a0
	srai	a2,a3,31
	srli	a2,a2,29
	add	a5,a3,a2
	andi	a5,a5,7
	sub	a5,a5,a2
	slli	a5,a5,2
	add	a5,a4,a5
	sw	s4,-1696(a5)
	lw	a5,-1536(a4)
	addi	a3,a3,1
	sw	a3,-1568(a4)
	beq	a5,zero,.L843
	beq	s3,a5,.L843
	lw	a5,-1520(a4)
	li	s4,1
	li	a3,2
	add	a5,a5,s4
	sw	a5,-1520(a4)
	bgt	a5,a3,.L844
.L845:
	li	a5,4096
	add	a5,s1,a5
	sw	s3,-1536(a5)
	li	s4,0
.L844:
	lw	a0,-176(s0)
	call	__extendsfdf2
	call	log
	call	__truncdfsf2
	lw	s9,.LC93
	mv	s3,a0
	mv	a1,s9
	call	__gtsf2
	bgt	a0,zero,.L846
	lw	s9,.LC96
	mv	a0,s3
	mv	a1,s9
	call	__ltsf2
	blt	a0,zero,.L846
	mv	s9,s3
.L846:
	li	a5,6
	bne	s8,a5,.L850
	lw	a5,-180(s0)
	sw	a5,-140(s0)
.L850:
	lw	a1,.LC24
	lw	a0,-140(s0)
	call	__gtsf2
	ble	a0,zero,.L930
	mv	a1,s9
	mv	a0,s10
	call	__mulsf3
	mv	s5,a0
.L853:
	li	a5,4096
	mv	a1,s7
	mv	a0,s6
	add	s7,s1,a5
	lw	s8,-1712(s7)
	call	__ltsf2
	bge	a0,zero,.L931
	lw	a5,-1552(s7)
	li	a4,2
	addi	a5,a5,1
	sw	a5,-1552(s7)
	ble	a5,a4,.L856
	lw	a1,.LC57
	mv	a0,s8
	call	__mulsf3
	lw	s9,.LC58
	mv	s3,a0
	mv	a1,s9
	call	__ltsf2
	blt	a0,zero,.L858
	mv	s9,s3
.L858:
	sw	s9,-1712(s7)
	mv	s5,zero
.L871:
	mv	a1,s5
.L869:
	lw	a0,-164(s0)
	call	__addsf3
	mv	s4,a0
	j	.L809
.L820:
	lw	a1,.LC57
	mv	a0,s5
	call	__mulsf3
	lw	s9,.LC58
	mv	s2,a0
	mv	a1,s9
	call	__ltsf2
	blt	a0,zero,.L825
	mv	s9,s2
.L825:
	sw	s9,-1704(s8)
	mv	s2,zero
	j	.L827
.L831:
	lw	a1,.LC49
	mv	a0,s5
	call	__ltsf2
	bge	a0,zero,.L933
	lla	a5,.LC24
	lw	a5,0(a5)
	sw	zero,-1544(s9)
	sw	zero,-1512(s9)
	sw	a5,-1704(s9)
	j	.L832
.L938:
	mv	a5,s2
	li	s8,6
	j	.L836
.L843:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1520(a5)
	j	.L845
.L931:
	beq	s4,zero,.L862
	lw	a1,.LC57
	mv	a0,s8
	call	__mulsf3
	mv	s3,a0
	mv	a1,s8
	mv	a0,s5
	call	__mulsf3
	lw	a1,.LC49
	call	__mulsf3
	lw	s9,.LC58
	mv	s5,a0
	mv	a0,s3
	mv	a1,s9
	call	__ltsf2
	blt	a0,zero,.L864
	mv	s9,s3
.L864:
	lw	s3,.LC49
	sw	s9,-1712(s7)
.L861:
	mv	a1,s3
	mv	a0,s5
	call	__gtsf2
	mv	a1,s3
	bgt	a0,zero,.L869
	lw	s3,.LC50
	mv	a0,s5
	mv	a1,s3
	call	__ltsf2
	mv	a1,s3
	bge	a0,zero,.L871
	j	.L869
.L930:
	li	a0,-2147483648
	mv	a1,s10
	xor	a0,a0,s9
	call	__mulsf3
	mv	s5,a0
	j	.L853
.L862:
	lw	a1,.LC82
	mv	a0,s6
	call	__gtsf2
	bgt	a0,zero,.L866
	mv	a0,s5
	mv	a1,s8
	call	__mulsf3
	mv	s5,a0
	lw	s3,.LC49
	j	.L861
.L856:
	mv	a1,s8
	mv	a0,s5
	call	__mulsf3
	lw	a1,.LC59
	call	__mulsf3
	mv	s5,a0
	lw	s3,.LC49
	j	.L861
.L866:
	lw	s3,.LC49
	mv	a0,s8
	mv	a1,s3
	call	__ltsf2
	blt	a0,zero,.L868
	mv	a0,s5
	mv	a1,s8
	call	__mulsf3
	mv	s5,a0
	j	.L861
.L868:
	lla	a5,.LC24
	lw	a5,0(a5)
	sw	zero,-1552(s7)
	sw	zero,-1520(s7)
	sw	a5,-1712(s7)
	j	.L861
.L937:
	call	__stack_chk_fail
	.size	updateIFrameAlphaAndBeta, .-updateIFrameAlphaAndBeta
	.align	1
	.globl	updateRLambdaMode
	.type	updateRLambdaMode, @function
updateRLambdaMode:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lbu	a5,20(a0)
	bne	a5,zero,.L940
	call	updatePFrameAlphaAndBeta
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L940:
	call	updateIFrameAlphaAndBeta
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	updateRLambdaMode, .-updateRLambdaMode
	.align	1
	.globl	calcFrameLambda
	.type	calcFrameLambda, @function
calcFrameLambda:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s10,32(sp)
	sw	ra,76(sp)
	sw	s4,56(sp)
	sw	s6,48(sp)
	sw	s9,36(sp)
	addi	s0,sp,80
	lw	s4,252(a0)
	li	a4,6
	lbu	s9,20(a0)
	mv	s10,a0
	li	s1,4096
	beq	s4,a4,.L944
	addi	s1,s1,760
	add	s1,a0,s1
.L945:
	lw	s6,244(s10)
	li	a4,4096
	add	a4,s10,a4
	sw	s6,1128(a4)
	lw	a3,1928(s10)
	sw	a3,1124(a4)
	lw	a3,68(s10)
	bne	a3,zero,.L946
	lla	a5,.LANCHOR1
	slli	a6,s6,2
	add	a6,a5,a6
	lw	a5,0(a6)
	li	a2,102
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	bgt	a5,a2,.L980
.L948:
	sw	a5,1132(a4)
.L943:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s4,56(sp)
	lw	s6,48(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
	addi	sp,sp,80
	jr	ra
.L946:
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s5,52(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s11,28(sp)
	lw	a0,-1480(a4)
	addi	a0,a0,-1
	call	__floatsidf
	lla	a4,.LC98
	lw	a2,0(a4)
	lw	a3,4(a4)
	call	__muldf3
	call	__truncdfsf2
	lw	a1,.LC49
	mv	s2,a0
	call	__gtsf2
	ble	a0,zero,.L981
	lla	a4,.LC30
	lw	a5,0(a4)
	lla	a3,.LC97
	lw	s3,0(a3)
	sw	a5,-76(s0)
	lw	a5,4(a4)
	lw	s2,4(a3)
	sw	a5,-80(s0)
.L950:
	addi	a0,s6,-12
	call	__floatsidf
	lla	s8,.LC29
	lw	a2,0(s8)
	lw	a3,4(s8)
	lla	s5,.LC100
	mv	s7,a0
	sw	a1,-72(s0)
	call	__divdf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,0(s5)
	lw	a1,4(s5)
	call	pow
	mv	a2,s3
	mv	a3,s2
	call	__muldf3
	mv	s2,a0
	mv	s3,a1
	beq	s4,zero,.L954
	li	a5,16
	li	a4,6
	sw	a5,-68(s0)
	li	s11,64
	beq	s4,a4,.L954
.L955:
	lw	a4,248(s10)
	li	a1,57
	lla	a3,.LANCHOR0
	add	a4,s6,a4
	not	a2,a4
	srai	a2,a2,31
	and	a4,a4,a2
	ble	a4,a1,.L960
	mv	a4,a1
.L960:
	slli	a4,a4,2
	add	a4,a3,a4
	lw	a0,508(a4)
	sub	a0,s6,a0
	call	__floatsidf
	lw	a2,0(s8)
	lw	a3,4(s8)
	call	__divdf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,0(s5)
	lw	a1,4(s5)
	call	pow
	mv	s8,a0
	mv	a0,s11
	mv	s9,a1
	call	__floatsidf
	mv	a2,s2
	mv	a3,s3
	mv	s6,a0
	mv	s7,a1
	call	__muldf3
	call	__fixunsdfsi
	li	a4,8388608
	mv	s4,a0
	bltu	a0,a4,.L961
	addi	s4,a4,-1
.L961:
	li	a4,4096
	add	a4,s10,a4
	mv	a0,s2
	mv	a1,s3
	li	a2,0
	li	a3,0
	sw	s4,1132(a4)
	call	__unorddf2
	bne	a0,zero,.L962
	mv	a0,s2
	mv	a1,s3
	li	a2,0
	li	a3,0
	call	__gedf2
	blt	a0,zero,.L982
.L962:
	lw	a0,-68(s0)
	call	__floatsidf
	mv	s1,a0
	mv	s5,a1
	mv	a0,s2
	mv	a1,s3
	call	sqrt
	mv	a2,a0
	mv	a3,a1
	mv	a0,s1
	mv	a1,s5
	call	__muldf3
	call	__fixunsdfsi
	li	a4,1048576
	addi	a4,a4,-2
	bleu	a0,a4,.L966
.L967:
	li	a4,1048576
	addi	a4,a4,-1
.L964:
	li	s1,4096
	add	s1,s10,s1
	sw	a4,1144(s1)
	mv	a2,s8
	mv	a3,s9
	mv	a0,s2
	mv	a1,s3
	sw	s4,1136(s1)
	call	__divdf3
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	call	__fixunsdfsi
	sw	a0,1140(s1)
	li	a5,8388608
	bltu	a0,a5,.L965
	addi	a0,a5,-1
.L965:
	sw	a0,1140(s1)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s5,52(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s11,28(sp)
	j	.L943
.L981:
	mv	a1,zero
	mv	a0,s2
	call	__ltsf2
	mv	a4,zero
	blt	a0,zero,.L952
	mv	a4,s2
.L952:
	mv	a0,a4
	call	__extendsfdf2
	lla	a4,.LC77
	mv	a2,a0
	mv	a3,a1
	lw	a0,0(a4)
	lw	a1,4(a4)
	call	__subdf3
	lla	a4,.LC99
	lw	a2,0(a4)
	lw	a3,4(a4)
	sw	a0,-76(s0)
	sw	a1,-80(s0)
	call	__muldf3
	mv	s3,a0
	mv	s2,a1
	j	.L950
.L980:
	mv	a5,a2
	j	.L948
.L954:
	lw	a4,0(s1)
	beq	a4,zero,.L970
	lw	a4,16(s1)
	li	a3,1
	beq	a4,a3,.L983
	li	a5,16
	li	a3,2
	sw	a5,-68(s0)
	li	s11,64
	bne	a4,a3,.L955
	lw	a3,24(s10)
	li	a4,4
	ble	a3,a4,.L955
	seqz	a4,s9
	addi	a4,a4,20
	li	a3,4096
	add	a3,s10,a3
	slli	a4,a4,2
	add	a4,a3,a4
	lw	a0,-1808(a4)
	call	__extendsfdf2
	lbu	a5,69(s1)
	lbu	s11,68(s1)
	mv	s2,a0
	mv	s3,a1
	sw	a5,-68(s0)
	j	.L955
.L944:
	addi	s1,s1,624
	add	s1,a0,s1
	j	.L945
.L970:
	li	a5,16
	sw	a5,-68(s0)
	li	s11,64
	j	.L955
.L982:
	mv	a0,s2
	mv	a1,s3
	call	sqrt
	lw	a0,-68(s0)
	call	__floatsidf
	mv	s1,a0
	mv	s5,a1
	mv	a0,s2
	mv	a1,s3
	call	sqrt
	mv	a2,a0
	mv	a3,a1
	mv	a0,s1
	mv	a1,s5
	call	__muldf3
	call	__fixunsdfsi
	li	a4,1048576
	addi	a4,a4,-2
	bgtu	a0,a4,.L967
	mv	a0,s2
	mv	a1,s3
	call	sqrt
.L966:
	mv	a0,s2
	mv	a1,s3
	call	sqrt
	mv	a2,s1
	mv	a3,s5
	call	__muldf3
	call	__fixunsdfsi
	mv	a4,a0
	j	.L964
.L983:
	beq	s9,zero,.L984
	lw	a0,72(s1)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	call	__extendsfdf2
	mv	s2,a0
	lw	a0,80(s1)
.L979:
	mv	s1,a1
	call	__floatsisf
	lw	a1,.LC87
	li	s11,64
	call	__divsf3
	call	__extendsfdf2
	mv	a3,a1
	lw	a1,-72(s0)
	mv	a2,a0
	mv	a0,s7
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,0(s5)
	lw	a1,4(s5)
	call	pow
	lw	a2,-76(s0)
	lw	a3,-80(s0)
	mv	a7,a0
	mv	a4,a1
	mv	a0,s2
	mv	a1,s1
	mv	s2,a7
	mv	s1,a4
	call	__muldf3
	mv	a2,s2
	mv	a3,s1
	call	__muldf3
	li	a5,16
	mv	s2,a0
	mv	s3,a1
	sw	a5,-68(s0)
	j	.L955
.L984:
	lw	a0,76(s1)
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	call	__extendsfdf2
	mv	s2,a0
	lw	a0,84(s1)
	j	.L979
	.size	calcFrameLambda, .-calcFrameLambda
	.section	.rodata.str1.4
	.align	2
.LC103:
	.string	"curr_frm_idx: %d, nLastIQp: %d, nLastPQp:%d, aw_target:%d, m_Qc: %d, aw_num_p_picture: %d"
	.align	2
.LC106:
	.string	"aw_x1: %d"
	.align	2
.LC107:
	.string	"aw_this_frame_mad: %d"
	.align	2
.LC108:
	.string	"aw_bits: %d"
	.align	2
.LC109:
	.string	"aw_x2: %d"
	.align	2
.LC110:
	.string	"aw_tmp_value: %d"
	.align	2
.LC111:
	.string	"aw_qp_step: %d"
	.align	2
.LC112:
	.string	"m_Qc: %d"
	.align	2
.LC113:
	.string	"aw_target: %d"
	.align	2
.LC115:
	.string	"nLastIQp: %d, IqpMin: %d, IqpMax: %d, m_Qc: %d"
	.text
	.align	1
	.globl	updateQpRc
	.type	updateQpRc, @function
updateQpRc:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s8,56(sp)
	sw	ra,92(sp)
	sw	s1,84(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	addi	s0,sp,96
	lbu	a4,2044(a0)
	li	a5,1
	mv	s8,a0
	beq	a4,a5,.L1122
	beq	a4,zero,.L1123
	li	a4,4096
	sw	s3,76(sp)
	add	a4,a0,a4
	lw	a3,-2020(a4)
	beq	a3,a5,.L1124
	lw	s1,-1972(a4)
	beq	s1,zero,.L1034
	lw	a3,-1924(a4)
	li	a5,1717985280
	addi	a5,a5,1639
	mulh	a5,a3,a5
	lw	a2,-1948(a4)
	lw	a0,-1940(a4)
	srai	a6,a3,31
	sub	a4,a2,a3
	srai	a1,a4,31
	xor	a2,a1,a4
	sub	a2,a2,a1
	srai	a5,a5,2
	sub	a5,a5,a6
	ble	a2,a5,.L1046
	neg	a3,a3
	srli	a2,a3,31
	add	a2,a2,a3
	srai	a2,a2,1
	blt	a4,a2,.L1125
	srai	a6,a3,31
	andi	a1,a6,3
	add	a1,a1,a3
	srai	a1,a1,2
	bge	a4,a1,.L1038
	addi	a4,a0,-3
.L1037:
	li	a5,10
	bge	a4,a5,.L1044
	mv	a4,a5
.L1044:
	li	a5,50
	mv	a0,a4
	ble	a4,a5,.L1046
	mv	a0,a5
.L1046:
	li	a5,4096
	sw	a0,1852(s8)
	add	a5,s8,a5
	lw	a5,-2028(a5)
	lw	a4,1872(s8)
	beq	a5,zero,.L1054
	sw	a4,1852(s8)
	mv	a0,a4
.L1054:
	li	a5,4096
	add	a5,s8,a5
	lw	a2,-2032(a5)
	lw	a3,-2016(a5)
	beq	a2,zero,.L1056
	beq	a3,zero,.L1056
	sw	a0,1860(s8)
	li	a2,35
	ble	a0,a2,.L1126
.L1056:
	li	a5,4096
	add	a5,s8,a5
	lw	a2,-1976(a5)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	s3,0(s5)
	add	a0,a0,a2
	sw	a0,1852(s8)
	sw	a3,-2012(a5)
	sw	a0,1872(s8)
	sw	a0,1840(s8)
	sw	zero,1856(s8)
	sw	a4,1868(s8)
	li	a5,2
	bleu	s3,a5,.L1127
.L1032:
	li	a5,4096
	add	a5,s8,a5
	lw	a2,-1972(a5)
	lw	a3,-2000(a5)
	lw	a4,-2004(a5)
	beq	a2,zero,.L1061
	bge	a0,a3,.L1062
	mv	a0,a3
.L1062:
	ble	a0,a4,.L1063
	mv	a0,a4
.L1063:
	li	a5,4096
	sw	a0,1852(s8)
	add	a5,s8,a5
	lw	a0,-1924(a5)
	bne	a0,zero,.L1076
	sw	s2,80(sp)
.L1065:
	li	s1,4096
	add	s1,s8,s1
	lw	a0,-1960(s1)
	lw	s4,528(s8)
	call	__floatsisf
	lw	a5,760(s1)
	mv	s2,a0
	beq	a5,zero,.L1077
	lw	a4,776(s1)
	li	a5,2
	beq	a4,a5,.L1128
.L1077:
	lw	a0,524(s8)
.L1119:
	mv	a1,s4
	call	__divsf3
	mv	a1,s2
	call	__mulsf3
	call	__fixsfsi
	lw	s2,80(sp)
.L1076:
	sw	a0,1928(s8)
	li	a5,2
	bleu	s3,a5,.L1129
	lw	s3,76(sp)
	j	.L1080
.L1123:
	lw	a4,1880(a0)
	ble	a4,a5,.L1130
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s9,52(sp)
	sw	s11,44(sp)
	lw	a2,1832(a0)
	lw	a3,1836(a0)
	lw	t2,620(a0)
	lw	a4,632(a0)
	lw	a5,636(a0)
	lw	t1,616(a0)
	lw	s2,624(a0)
	lw	s3,628(a0)
	lw	s6,1824(a0)
	lw	s7,1828(a0)
	mv	a6,a2
	mv	a7,a3
	sw	a2,-72(s0)
	sw	a3,-68(s0)
	mv	a2,a4
	mv	a3,a5
	mv	a0,t1
	mv	a1,t2
	sw	t1,600(s8)
	sw	t2,604(s8)
	sw	a4,592(s8)
	sw	a5,596(s8)
	sw	a6,1816(s8)
	sw	a7,1820(s8)
	sw	s2,608(s8)
	sw	s3,612(s8)
	sw	s6,1808(s8)
	sw	s7,1812(s8)
	call	__muldf3
	mv	a2,s2
	mv	a3,s3
	call	__adddf3
	li	a2,0
	li	a3,0
	lw	s1,1988(s8)
	lw	s9,1840(s8)
	lw	s11,1864(s8)
	mv	s3,a0
	mv	s2,a1
	call	__nedf2
	bne	a0,zero,.L1004
	lla	a5,.LC77
	lw	s3,0(a5)
	lw	s2,4(a5)
.L1004:
	lw	a4,1928(s8)
	add	a5,s1,s9
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	sw	s3,1896(s8)
	sw	s2,1900(s8)
	sw	a5,-76(s0)
	lw	s4,0(s5)
	blt	a4,zero,.L1131
	li	a3,4096
	sw	s10,48(sp)
	add	a3,s8,a3
	lw	a2,-1972(a3)
	beq	a2,zero,.L1009
	lw	a3,-1920(a3)
	bne	a3,zero,.L1132
.L1009:
	lw	a1,.LC104
	lw	a0,528(s8)
	sub	s11,a4,s11
	call	__mulsf3
	lw	a1,.LC105
	call	__mulsf3
	mv	a1,a0
	lw	a0,524(s8)
	call	__divsf3
	call	__fixsfsi
	mv	s10,a0
	bge	a0,s11,.L1010
	mv	s10,s11
.L1010:
	mv	a2,s3
	mv	a3,s2
	mv	a0,s6
	mv	a1,s7
	call	__muldf3
	mv	s11,a0
	mv	a0,s10
	sw	a1,-80(s0)
	call	__floatsidf
	mv	a6,a0
	mv	a4,a1
	lw	a0,-72(s0)
	lw	a1,-68(s0)
	li	a2,0
	li	a3,0
	sw	a6,-84(s0)
	sw	a4,-88(s0)
	call	__eqdf2
	beq	a0,zero,.L1015
	lla	a4,.LC101
	lw	a2,0(a4)
	lw	a3,4(a4)
	lw	a0,-72(s0)
	lw	a1,-68(s0)
	call	__muldf3
	mv	a2,s3
	mv	a3,s2
	call	__muldf3
	lw	a2,-84(s0)
	lw	a3,-88(s0)
	call	__muldf3
	lw	a3,-80(s0)
	mv	a4,a0
	mv	a6,a1
	mv	a2,s11
	mv	a0,s3
	mv	a1,s2
	sw	a4,-96(s0)
	sw	a6,-92(s0)
	call	__muldf3
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	lw	a4,-96(s0)
	lw	a6,-92(s0)
	mv	a2,a0
	mv	a3,a1
	mv	a0,a4
	mv	a1,a6
	call	__adddf3
	li	a2,0
	li	a3,0
	mv	s6,a0
	mv	s7,a1
	call	__ltdf2
	bge	a0,zero,.L1133
.L1015:
	lw	a2,-84(s0)
	lw	a3,-88(s0)
	lw	a1,-80(s0)
	mv	a0,s11
	li	s6,2
	call	__divdf3
	call	__truncdfsf2
	call	__extendsfdf2
	mv	s3,a0
	mv	s2,a1
	bleu	s4,s6,.L1134
.L1018:
	mv	a0,s3
	mv	a1,s2
	call	qstep2Qp
	lw	s4,0(s5)
	sw	a0,1852(s8)
	li	s7,2
	bleu	s4,s7,.L1022
	sub	s1,s9,s1
	bge	s1,a0,.L1023
	mv	s1,a0
.L1023:
	lw	a5,-76(s0)
	addi	s9,a5,1
	ble	s1,s9,.L1024
	mv	s1,s9
.L1024:
	sw	s1,1852(s8)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	lw	s11,44(sp)
.L1003:
	li	a4,4096
	add	a4,s8,a4
	lw	a3,-1992(a4)
	lw	a4,1852(s8)
	bge	a4,a3,.L1029
	mv	a4,a3
.L1029:
	li	a3,4096
	add	a3,s8,a3
	lw	a3,-1996(a3)
	ble	a4,a3,.L1030
	mv	a4,a3
.L1030:
	lw	a3,1872(s8)
	sw	a4,1852(s8)
	sw	a4,1840(s8)
	sw	a3,1868(s8)
	sw	a4,1872(s8)
	j	.L990
.L1122:
	lw	a4,1868(a0)
	lw	a5,1872(a0)
	blt	a5,a4,.L1135
	li	a4,4096
	add	a4,s8,a4
	lw	a4,-1992(a4)
	addi	a5,a5,2
	blt	a5,a4,.L1136
.L988:
	li	a4,4096
	add	a4,s8,a4
	lw	a4,-1996(a4)
	bgt	a5,a4,.L1137
.L989:
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	s4,0(s5)
	sw	a5,1852(s8)
.L990:
	li	s1,2
	bleu	s4,s1,.L1138
.L1080:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	a0,1852(s8)
	lw	s1,84(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s8,56(sp)
	addi	sp,sp,96
	jr	ra
.L1137:
	mv	a5,a4
	j	.L989
.L1136:
	mv	a5,a4
	li	a4,4096
	add	a4,s8,a4
	lw	a4,-1996(a4)
	ble	a5,a4,.L989
	j	.L1137
.L1135:
	mv	a5,a4
	li	a4,4096
	add	a4,s8,a4
	lw	a4,-1992(a4)
	addi	a5,a5,2
	bge	a5,a4,.L988
	j	.L1136
.L1130:
	li	s1,4096
	add	s1,a0,s1
	lw	a3,-1972(s1)
	beq	a4,a5,.L1139
	sw	s3,76(sp)
	lw	s3,-1928(s1)
	bne	a3,zero,.L1140
	sw	s3,1852(a0)
	lw	s3,76(sp)
.L1001:
	lw	a1,528(s8)
	lw	a0,524(s8)
	call	__divsf3
	call	__extendsfdf2
	lla	a5,.LC102
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__divdf3
	call	__fixdfsi
.L1002:
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	s4,0(s5)
	sw	a0,1928(s8)
	li	a4,2
	bgtu	s4,a4,.L1003
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1101
	lla	a3,.LANCHOR0+740
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	li	a5,4096
	add	a5,s8,a5
	lw	a3,-1928(a5)
	lw	a2,-1940(a5)
	lw	a6,1880(s8)
	lw	a5,1852(s8)
	lw	a4,1928(s8)
	lw	a1,24(s8)
	lla	a0,.LC103
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s4,0(s5)
	j	.L1003
.L1034:
	lw	a4,1876(a0)
	li	a5,10
	ble	a4,a5,.L1141
	sw	s2,80(sp)
	lw	s2,528(a0)
	lw	a1,.LC114
	mv	a0,s2
	call	__ltsf2
	bge	a0,zero,.L1112
	mv	a0,s2
	call	__fixsfsi
	mv	s5,a0
	ble	a0,zero,.L1142
.L1049:
	addi	s3,s8,1472
	li	s4,0
	li	s2,0
.L1053:
	lw	a0,0(s3)
	lw	a1,4(s3)
	addi	s2,s2,1
	addi	s3,s3,8
	call	qstep2Qp
	snez	a5,a0
	add	s1,s1,a0
	add	s4,s4,a5
	bne	s5,s2,.L1053
	mv	a0,s1
	call	__floatsidf
	mv	s2,a0
	mv	a0,s4
	mv	s1,a1
	call	__floatsidf
	mv	a4,a0
	mv	a5,a1
.L1051:
	mv	a2,a4
	mv	a3,a5
	mv	a0,s2
	mv	a1,s1
	call	__divdf3
	lla	a5,.LC30
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__fixdfsi
	lw	s2,80(sp)
	j	.L1046
.L1061:
	sw	s2,80(sp)
	lw	a2,-1964(a5)
	beq	a2,zero,.L1066
	lw	a2,-2016(a5)
	ble	a2,zero,.L1066
	lw	a2,-1940(a5)
	addi	a5,a2,-2
	bgeu	a5,a0,.L1068
	mv	a5,a0
.L1068:
	addi	a2,a2,2
	bleu	a5,a2,.L1069
	mv	a5,a2
.L1069:
	bge	a5,a3,.L1070
	mv	a5,a3
.L1070:
	ble	a5,a4,.L1071
	mv	a5,a4
.L1071:
	sw	a5,1852(s8)
	j	.L1065
.L1066:
	bge	a0,a3,.L1074
	mv	a0,a3
.L1074:
	ble	a0,a4,.L1075
	mv	a0,a4
.L1075:
	sw	a0,1852(s8)
	j	.L1065
.L1124:
	lw	a0,584(a0)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	s3,0(s5)
	addi	a5,a0,-1
	sw	a0,1852(s8)
	sw	a5,1872(s8)
	lw	a5,-2016(a4)
	sw	zero,-2020(a4)
	li	s1,2
	sw	a5,-2012(a4)
	bgtu	s3,s1,.L1032
	sw	s2,80(sp)
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,1143
	lla	a3,.LANCHOR0+740
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1852(s8)
	lla	a0,.LC112
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s3,0(s5)
	bleu	s3,s1,.L1033
	lw	a0,1852(s8)
	lw	s2,80(sp)
	j	.L1032
.L1131:
	li	a4,4096
	add	a4,s8,a4
	lw	a4,-1992(a4)
	blt	a4,a5,.L1143
.L1006:
	li	a3,4096
	add	a3,s8,a3
	lw	a3,-1996(a3)
	bgt	a4,a3,.L1144
.L1008:
	sw	a4,1852(s8)
	li	a4,2
	bleu	s4,a4,.L1145
.L1116:
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s9,52(sp)
	lw	s11,44(sp)
	j	.L1003
.L1140:
	sw	s2,80(sp)
	lw	a0,-1936(s1)
	lw	s2,-1920(s1)
	call	__floatunsisf
	mv	s4,a0
	mv	a0,s2
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	call	__extendsfdf2
	lla	a5,.LC77
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	lla	a5,.LC101
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	call	__fixdfsi
	lw	a5,-1964(s1)
	beq	a5,zero,.L1081
	li	a4,-4
	li	a5,4
.L997:
	bge	a0,a4,.L998
	mv	a0,a4
.L998:
	ble	a0,a5,.L999
	mv	a0,a5
.L999:
	add	a0,a0,s3
	sw	a0,1852(s8)
	lw	s3,76(sp)
.L1000:
	beq	s2,zero,.L1114
	mv	a0,s2
	lw	s2,80(sp)
	j	.L1002
.L1128:
	lw	a0,2000(s8)
	lw	a1,2004(s8)
	call	__floatdisf
	j	.L1119
.L1144:
	mv	a4,a3
	j	.L1008
.L1143:
	mv	a4,a5
	j	.L1006
.L1125:
	addi	a4,a0,-4
	j	.L1037
.L1141:
	lw	a0,1840(a0)
	j	.L1046
.L1132:
	mv	a4,a3
	sw	a3,1928(s8)
	j	.L1009
.L1126:
	addi	a2,a0,-32
	li	a1,3
	bgtu	a2,a1,.L1058
	addi	a0,a0,-1
	j	.L1056
.L1133:
	mv	a0,s6
	mv	a1,s7
	call	sqrt
	lw	a3,-80(s0)
	mv	a2,s11
	call	__subdf3
	li	a2,0
	li	a3,0
	call	__ledf2
	ble	a0,zero,.L1015
	mv	a0,s6
	mv	a1,s7
	call	sqrt
	lw	a2,-72(s0)
	lw	a3,-68(s0)
	mv	a6,a0
	mv	s10,a1
	mv	a0,a2
	mv	a1,a3
	sw	a6,-72(s0)
	call	__adddf3
	mv	a2,s3
	mv	a3,s2
	call	__muldf3
	lw	a5,-72(s0)
	lw	a3,-80(s0)
	mv	s3,a0
	mv	s2,a1
	mv	a0,a5
	mv	a2,s11
	mv	a1,s10
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s2
	call	__divdf3
	call	__truncdfsf2
	call	__extendsfdf2
	li	s10,2
	mv	s3,a0
	mv	s2,a1
	bgtu	s4,s10,.L1018
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,996
	lla	a3,.LANCHOR0+752
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1820(s8)
	lw	a0,1816(s8)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC109
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s10,.L1018
	lw	a1,8(s4)
	li	a4,997
	lla	a3,.LANCHOR0+752
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1900(s8)
	lw	a0,1896(s8)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC107
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s10,.L1018
	lw	a1,8(s4)
	li	a4,998
	lla	a3,.LANCHOR0+752
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a1,s7
	mv	a0,s6
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC110
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s10,.L1018
	lw	a1,8(s4)
	li	a4,999
	lla	a3,.LANCHOR0+752
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1812(s8)
	lw	a0,1808(s8)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC106
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1018
.L1139:
	lw	a5,-1940(s1)
	addi	a5,a5,2
	sw	a5,1852(a0)
	beq	a3,zero,.L1001
	sw	s2,80(sp)
	lw	s2,-1920(s1)
	j	.L1000
.L1114:
	lw	s2,80(sp)
	j	.L1001
.L1081:
	li	a4,-2
	li	a5,2
	j	.L997
.L1038:
	li	t1,715829248
	addi	t1,t1,-1365
	mulh	a3,a3,t1
	sub	a3,a3,a6
	bge	a4,a3,.L1039
	addi	a4,a0,-2
	j	.L1037
.L1112:
	li	s5,21
	j	.L1049
.L1058:
	addi	a2,a0,-27
	li	a6,4
	bgtu	a2,a6,.L1059
	addi	a0,a0,-2
	j	.L1056
.L1039:
	neg	a5,a5
	bge	a4,a5,.L1040
	addi	a4,a0,-1
	j	.L1037
.L1059:
	addi	a2,a0,-23
	bgtu	a2,a1,.L1060
	addi	a0,a0,-3
	j	.L1056
.L1040:
	neg	a2,a2
	ble	a4,a2,.L1041
	addi	a4,a0,4
	j	.L1037
.L1142:
	li	a4,0
	li	a5,0
	mv	s2,a4
	mv	s1,a5
	j	.L1051
.L1060:
	lw	a5,-2000(a5)
	addi	a2,a5,4
	bgt	a2,a0,.L1084
	addi	a0,a0,-4
	j	.L1056
.L1041:
	neg	a1,a1
	ble	a4,a1,.L1042
	addi	a4,a0,3
	j	.L1037
.L1084:
	mv	a0,a5
	j	.L1056
.L1042:
	neg	a3,a3
	sgt	a4,a4,a3
	add	a4,a4,a0
	addi	a4,a4,1
	j	.L1037
.L1138:
	sw	s2,80(sp)
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,1194
	lla	a3,.LANCHOR0+740
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	li	a5,4096
	add	a5,s8,a5
	lw	a3,-2004(a5)
	lw	a2,-2000(a5)
	lw	a1,-1940(a5)
	lw	a4,1852(s8)
	lla	a0,.LC115
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s5)
	bleu	a5,s1,.L1146
	lw	s2,80(sp)
	j	.L1080
.L1127:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1177
	lla	a3,.LANCHOR0+740
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1852(s8)
	lla	a0,.LC112
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a0,1852(s8)
	lw	s3,0(s5)
	j	.L1032
.L1146:
	lw	a1,8(s2)
	li	a4,1196
	lla	a3,.LANCHOR0+740
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1928(s8)
	lla	a0,.LC113
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s2,80(sp)
	j	.L1080
.L1033:
	lw	a1,8(s2)
	li	a4,1144
	lla	a3,.LANCHOR0+740
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1928(s8)
	lla	a0,.LC113
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a0,1852(s8)
	lw	s3,0(s5)
	lw	s2,80(sp)
	j	.L1032
.L1129:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1191
	lla	a3,.LANCHOR0+740
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1928(s8)
	lla	a0,.LC113
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s3,76(sp)
	lw	s4,0(s5)
	j	.L990
.L1022:
	lla	s6,CDC_LOG_LEVEL_NAME
	lw	a1,8(s6)
	li	a4,1003
	lla	a3,.LANCHOR0+752
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a1,s2
	mv	a0,s3
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC111
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s4,0(s5)
	bleu	s4,s7,.L1025
	lw	a3,1852(s8)
.L1026:
	sub	a4,s9,s1
	blt	a4,a3,.L1147
.L1027:
	lw	a5,-76(s0)
	addi	s9,a5,1
	bgt	a4,s9,.L1148
	lw	s10,48(sp)
	j	.L1008
.L1134:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,987
	lla	a3,.LANCHOR0+752
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1812(s8)
	lw	a0,1808(s8)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC106
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s6,.L1018
	lw	a1,8(s4)
	li	a4,988
	lla	a3,.LANCHOR0+752
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1900(s8)
	lw	a0,1896(s8)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC107
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s6,.L1018
	lw	a1,8(s4)
	li	a4,989
	lla	a3,.LANCHOR0+752
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a1,s10
	lla	a0,.LC108
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1018
.L1145:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1131
	lla	a3,.LANCHOR0+740
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1852(s8)
	lla	a0,.LC112
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s4,0(s5)
	j	.L1116
.L1025:
	lw	a1,8(s6)
	lla	a3,.LANCHOR0+752
	li	a4,1004
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1852(s8)
	lla	a0,.LC112
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a3,1852(s8)
	lw	s4,0(s5)
	j	.L1026
.L1147:
	mv	a4,a3
	j	.L1027
.L1148:
	lw	s10,48(sp)
	mv	a4,s9
	j	.L1008
	.size	updateQpRc, .-updateQpRc
	.section	.rodata.str1.4
	.align	2
.LC116:
	.string	"aw_reject_qp: %d"
	.align	2
.LC117:
	.string	"aw_reject_rp: %d"
	.align	2
.LC119:
	.string	"aw_matrix_value: %d"
	.align	2
.LC120:
	.string	"aw_00: %d"
	.align	2
.LC121:
	.string	"aw_11: %d"
	.align	2
.LC122:
	.string	"aw_01: %d"
	.align	2
.LC123:
	.string	"aw_10: %d"
	.align	2
.LC124:
	.string	"aw_1: %d"
	.align	2
.LC125:
	.string	"aw_0: %d"
	.align	2
.LC128:
	.string	"aw_model_size: %d"
	.text
	.align	1
	.globl	rdModelEstimator
	.type	rdModelEstimator, @function
rdModelEstimator:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	ra,108(sp)
	addi	s0,sp,112
	sw	s1,100(sp)
	sw	s9,68(sp)
	sw	a0,-96(s0)
	mv	t1,a1
	ble	a1,zero,.L1150
	slli	a3,a1,2
	mv	a6,a2
	add	a3,a2,a3
	mv	a5,a2
	mv	s9,a1
.L1152:
	lw	a4,0(a5)
	addi	a5,a5,4
	snez	a4,a4
	sub	s9,s9,a4
	bne	a5,a3,.L1152
	lw	a5,-96(s0)
	sw	zero,1296(a5)
	sw	zero,1300(a5)
	sw	zero,1288(a5)
	sw	zero,1292(a5)
	ble	s9,zero,.L1174
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	sw	a4,-104(s0)
	lw	a4,0(a4)
	li	s2,0
	li	s1,0
	sw	a4,-100(s0)
	mv	s4,s2
	mv	s6,s2
	mv	s8,s2
	sw	s2,-76(s0)
	mv	s3,s1
	mv	s5,s1
	mv	s7,s1
	sw	s1,-80(s0)
	addi	s10,a5,616
	li	t4,0
	lla	s11,.LC77
.L1156:
	lw	a5,0(a6)
	bne	a5,zero,.L1155
	lw	a2,0(s11)
	lw	a3,4(s11)
	mv	a0,s2
	mv	a1,s1
	sw	t1,-92(s0)
	sw	t4,-88(s0)
	sw	a6,-84(s0)
	call	__adddf3
	lw	a5,0(s10)
	lw	a6,4(s10)
	mv	s2,a0
	mv	s1,a1
	lw	a0,0(s11)
	lw	a1,4(s11)
	mv	a2,a5
	mv	a3,a6
	sw	a5,-72(s0)
	sw	a6,-68(s0)
	call	__divdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s3
	call	__adddf3
	lw	a6,-68(s0)
	lw	a5,-72(s0)
	mv	s4,a0
	mv	a3,a6
	mv	a2,a5
	mv	a0,a5
	mv	s3,a1
	mv	a1,a6
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,0(s11)
	lw	a1,4(s11)
	call	__divdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s7
	call	__adddf3
	lw	a4,168(s10)
	lw	a5,172(s10)
	mv	s8,a0
	mv	s7,a1
	lw	a0,-72(s0)
	lw	a1,-68(s0)
	mv	a2,a4
	mv	a3,a5
	sw	a4,-72(s0)
	sw	a5,-68(s0)
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s6
	mv	a1,s5
	call	__adddf3
	lw	a4,-72(s0)
	lw	a5,-68(s0)
	mv	s6,a0
	mv	s5,a1
	lw	a0,-76(s0)
	lw	a1,-80(s0)
	mv	a2,a4
	mv	a3,a5
	call	__adddf3
	lw	a5,-100(s0)
	li	a4,2
	lw	a6,-84(s0)
	lw	t4,-88(s0)
	sw	a0,-76(s0)
	sw	a1,-80(s0)
	lw	t1,-92(s0)
	bleu	a5,a4,.L1188
.L1155:
	addi	t4,t4,1
	addi	a6,a6,4
	addi	s10,s10,8
	bne	t1,t4,.L1156
	mv	a2,s2
	mv	a3,s1
	mv	a0,s8
	mv	a1,s7
	call	__muldf3
	mv	a5,a0
	mv	s11,a1
	mv	a2,s4
	mv	a3,s3
	mv	a0,s4
	mv	a1,s3
	sw	a5,-72(s0)
	call	__muldf3
	lw	a5,-72(s0)
	mv	a2,a0
	mv	a3,a1
	mv	a0,a5
	mv	a1,s11
	call	__subdf3
	lw	a4,-100(s0)
	li	a5,2
	sw	a1,-72(s0)
	mv	s11,a0
	bleu	a4,a5,.L1189
.L1173:
	lw	s10,-72(s0)
	mv	a0,s11
	li	a2,0
	mv	a1,s10
	li	a3,0
	call	__gedf2
	blt	a0,zero,.L1182
	lla	a5,.LC126
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s11
	mv	a1,s10
	call	__gtdf2
	bgt	a0,zero,.L1165
.L1166:
	mv	a3,s1
	mv	a2,s2
	mv	a0,s6
	mv	a1,s5
	call	__divdf3
	lw	a3,-96(s0)
	li	t3,0
	li	a6,0
	sw	zero,1296(a3)
	sw	zero,1300(a3)
	sw	a0,1288(a3)
	sw	a1,1292(a3)
.L1187:
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	lw	s10,64(sp)
	lw	s11,60(sp)
.L1154:
	mv	a2,a0
	lw	a0,-104(s0)
	mv	a3,a1
	lw	a1,-96(s0)
	lw	a0,0(a0)
	li	s1,2
	sw	a2,1304(a1)
	sw	a3,1308(a1)
	sw	t3,1312(a1)
	sw	a6,1316(a1)
	bleu	a0,s1,.L1190
.L1149:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s9,68(sp)
	addi	sp,sp,112
	jr	ra
.L1182:
	lla	a5,.LC127
	lw	a1,-72(s0)
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s11
	call	__ltdf2
	bge	a0,zero,.L1166
.L1165:
	lw	a0,-76(s0)
	lw	a1,-80(s0)
	mv	a2,s2
	mv	a3,s1
	call	__muldf3
	mv	a4,a0
	mv	a5,a1
	mv	a2,s4
	mv	a3,s3
	mv	a0,s6
	mv	a1,s5
	sw	a4,-88(s0)
	sw	a5,-84(s0)
	call	__muldf3
	lw	a4,-88(s0)
	lw	a5,-84(s0)
	mv	a2,a0
	mv	a3,a1
	mv	a0,a4
	mv	a1,a5
	call	__subdf3
	lw	a3,-72(s0)
	mv	a2,s11
	call	__divdf3
	lw	s10,-96(s0)
	li	t4,0
	li	t1,0
	mv	a2,t4
	mv	a3,t1
	sw	a0,1296(s10)
	sw	a1,1300(s10)
	sw	a0,-88(s0)
	sw	a1,-84(s0)
	call	__ledf2
	lw	a6,-84(s0)
	lw	t3,-88(s0)
	ble	a0,zero,.L1191
	mv	a2,s8
	mv	a3,s7
	mv	a0,s6
	mv	a1,s5
	sw	a6,-88(s0)
	sw	t3,-84(s0)
	call	__muldf3
	mv	s2,a0
	mv	s1,a1
	lw	a0,-76(s0)
	lw	a1,-80(s0)
	mv	a2,s4
	mv	a3,s3
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s2
	mv	a1,s1
	call	__subdf3
	lw	a3,-72(s0)
	mv	a2,s11
	call	__divdf3
	lw	a3,-96(s0)
	lw	t3,-84(s0)
	lw	a6,-88(s0)
	sw	a0,1288(a3)
	sw	a1,1292(a3)
	j	.L1187
.L1174:
	li	t3,0
	li	a6,0
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	mv	a0,t3
	mv	a1,a6
	sw	a5,-104(s0)
	j	.L1154
.L1191:
	mv	a2,s2
	mv	a0,s6
	mv	a3,s1
	mv	a1,s5
	call	__divdf3
	li	t4,0
	li	t1,0
	sw	a0,1288(s10)
	sw	a1,1292(s10)
	sw	t4,1296(s10)
	sw	t1,1300(s10)
	mv	t3,t4
	mv	a6,t1
	j	.L1187
.L1150:
	lw	a5,-96(s0)
	li	t3,0
	li	a6,0
	sw	zero,1296(a5)
	sw	zero,1300(a5)
	sw	zero,1288(a5)
	sw	zero,1292(a5)
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	mv	s9,a1
	mv	a0,t3
	mv	a1,a6
	sw	a5,-104(s0)
	j	.L1154
.L1188:
	sw	t1,-88(s0)
	sw	t4,-84(s0)
	sw	a6,-72(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1230
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,4(s10)
	lw	a0,0(s10)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC116
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-104(s0)
	li	a3,2
	lw	a6,-72(s0)
	lw	a4,0(a5)
	lw	t4,-84(s0)
	lw	t1,-88(s0)
	sw	a4,-100(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	bgtu	a4,a3,.L1155
	lw	a1,8(a5)
	li	a4,1231
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,172(s10)
	lw	a0,168(s10)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC117
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-104(s0)
	lw	t1,-88(s0)
	lw	t4,-84(s0)
	lw	a5,0(a5)
	lw	a6,-72(s0)
	sw	a5,-100(s0)
	j	.L1155
.L1189:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1237
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lla	a5,.LC118
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a1,-72(s0)
	mv	a0,s11
	call	__muldf3
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC119
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-104(s0)
	lw	a4,0(a5)
	li	a5,2
	bgtu	a4,a5,.L1173
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1238
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lla	a5,.LC118
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s2
	mv	a1,s1
	call	__muldf3
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC120
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-104(s0)
	lw	a4,0(a5)
	li	a5,2
	bgtu	a4,a5,.L1173
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1239
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lla	a5,.LC118
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s8
	mv	a1,s7
	call	__muldf3
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC121
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-104(s0)
	lw	a4,0(a5)
	li	a5,2
	bgtu	a4,a5,.L1173
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1240
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lla	a5,.LC118
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s4
	mv	a1,s3
	call	__muldf3
	call	__fixdfsi
	mv	a1,a0
	mv	s10,a0
	lla	a0,.LC122
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-104(s0)
	lw	a4,0(a5)
	li	a5,2
	bgtu	a4,a5,.L1173
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1241
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a1,s10
	lla	a0,.LC123
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-104(s0)
	lw	a4,0(a5)
	li	a5,2
	bgtu	a4,a5,.L1173
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1242
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,-80(s0)
	lw	a0,-76(s0)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC124
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-104(s0)
	lw	a4,0(a5)
	li	a5,2
	bgtu	a4,a5,.L1173
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1243
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a1,s5
	mv	a0,s6
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC125
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1173
.L1190:
	sw	s2,96(sp)
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,1261
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a5,-96(s0)
	lw	a1,1300(a5)
	lw	a0,1296(a5)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC109
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-104(s0)
	lw	a5,0(a5)
	bleu	a5,s1,.L1192
.L1186:
	lw	s2,96(sp)
	j	.L1149
.L1192:
	lw	a1,8(s2)
	li	a4,1262
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a5,-96(s0)
	lw	a1,1292(a5)
	lw	a0,1288(a5)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC106
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-104(s0)
	lw	a5,0(a5)
	bgtu	a5,s1,.L1186
	lw	a1,8(s2)
	li	a4,1263
	lla	a3,.LANCHOR0+772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a1,s9
	lla	a0,.LC128
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s2,96(sp)
	j	.L1149
	.size	rdModelEstimator, .-rdModelEstimator
	.align	1
	.globl	madModelEstimator
	.type	madModelEstimator, @function
madModelEstimator:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	ra,92(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	addi	s0,sp,96
	mv	s1,a0
	ble	a1,zero,.L1194
	slli	a4,a1,2
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s8,56(sp)
	sw	s11,44(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	mv	s11,a1
	mv	s8,a2
	add	s3,a2,a4
	mv	s2,a2
	mv	a5,a2
.L1196:
	lw	a3,0(a5)
	addi	a5,a5,4
	snez	a3,a3
	sub	s11,s11,a3
	bne	a5,s3,.L1196
	li	s6,0
	li	s7,0
	sw	s6,88(s1)
	sw	s7,92(s1)
	sw	s6,80(s1)
	sw	s7,84(s1)
	addi	a3,s1,280
	mv	a5,s8
.L1200:
	lw	a2,0(a5)
	addi	a5,a5,4
	bne	a2,zero,.L1199
	lw	s6,0(a3)
	lw	s7,4(a3)
.L1199:
	addi	a3,a3,8
	bne	a5,s3,.L1200
	addi	s9,s1,448
	sw	s9,-76(s0)
	sw	zero,-72(s0)
.L1204:
	lw	s4,-168(s9)
	lw	s5,-164(s9)
	mv	a2,s6
	mv	a3,s7
	lw	s10,0(s8)
	mv	a0,s4
	mv	a1,s5
	call	__nedf2
	mv	a3,a0
	seqz	a2,s10
	mv	a0,s11
	beq	a3,zero,.L1201
	lw	a5,-72(s0)
	or	a5,a5,a2
	sw	a5,-72(s0)
.L1201:
	bne	s10,zero,.L1203
	call	__floatsidf
	lw	a2,0(s9)
	lw	a3,4(s9)
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s5
	call	__divdf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,80(s1)
	lw	a1,84(s1)
	call	__adddf3
	sw	a0,80(s1)
	sw	a1,84(s1)
.L1203:
	addi	s8,s8,4
	addi	s9,s9,8
	bne	s8,s3,.L1204
	ble	s11,zero,.L1206
	lw	a5,-72(s0)
	beq	a5,zero,.L1206
	li	s5,0
	li	s4,0
	mv	s9,s5
	mv	s11,s5
	mv	s7,s5
	mv	t1,s5
	mv	s8,s4
	mv	s10,s4
	mv	s6,s4
	mv	a5,s4
.L1208:
	lw	a3,0(s2)
	mv	a0,t1
	mv	a1,a5
	bne	a3,zero,.L1207
	lla	a5,.LC77
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	lw	a4,-76(s0)
	mv	t1,a0
	mv	a5,a1
	lw	a3,0(a4)
	lw	a4,4(a4)
	mv	a0,s7
	mv	a2,a3
	mv	a1,s6
	sw	a3,-72(s0)
	mv	a3,a4
	sw	t1,-92(s0)
	sw	a4,-68(s0)
	sw	a5,-80(s0)
	call	__adddf3
	lw	a5,-72(s0)
	lw	a6,-68(s0)
	mv	s7,a0
	mv	a2,a5
	mv	a0,a5
	mv	a3,a6
	mv	s6,a1
	mv	a1,a6
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s11
	mv	a1,s10
	call	__adddf3
	lw	a4,-76(s0)
	mv	s11,a0
	mv	s10,a1
	lw	a6,-168(a4)
	lw	a7,-164(a4)
	mv	a0,s9
	mv	a2,a6
	mv	a3,a7
	mv	a1,s8
	sw	a6,-88(s0)
	sw	a7,-84(s0)
	call	__adddf3
	lw	a6,-88(s0)
	lw	a7,-84(s0)
	mv	s9,a0
	mv	s8,a1
	lw	a0,-72(s0)
	lw	a1,-68(s0)
	mv	a2,a6
	mv	a3,a7
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s4
	call	__adddf3
	lw	t1,-92(s0)
	lw	a5,-80(s0)
	mv	s5,a0
	mv	s4,a1
.L1207:
	lw	a4,-76(s0)
	addi	s2,s2,4
	addi	a4,a4,8
	sw	a4,-76(s0)
	bne	s3,s2,.L1208
	mv	a0,t1
	mv	a1,a5
	mv	a2,s11
	mv	a3,s10
	sw	t1,-76(s0)
	sw	a5,-72(s0)
	call	__muldf3
	mv	s3,a0
	mv	s2,a1
	mv	a2,s7
	mv	a3,s6
	mv	a0,s7
	mv	a1,s6
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s2
	call	__subdf3
	li	a2,0
	li	a3,0
	mv	s3,a0
	mv	s2,a1
	call	__gedf2
	lw	a5,-72(s0)
	lw	t1,-76(s0)
	sw	a5,-76(s0)
	sw	t1,-72(s0)
	blt	a0,zero,.L1226
	lla	a4,.LC126
	lw	a2,0(a4)
	lw	a3,4(a4)
	mv	a0,s3
	mv	a1,s2
	call	__gtdf2
	lw	t1,-72(s0)
	lw	a5,-76(s0)
	bgt	a0,zero,.L1211
.L1212:
	mv	a2,s7
	mv	a0,s9
	mv	a3,s6
	mv	a1,s8
	call	__divdf3
	sw	a0,80(s1)
	sw	a1,84(s1)
	j	.L1228
.L1206:
	lw	a0,80(s1)
	lw	a1,84(s1)
.L1228:
	li	s5,0
	li	s4,0
.L1229:
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	lw	s11,44(sp)
.L1198:
	sw	a0,96(s1)
	sw	a1,100(s1)
	sw	s5,104(s1)
	sw	s4,108(s1)
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	addi	sp,sp,96
	jr	ra
.L1226:
	lla	a4,.LC127
	lw	a2,0(a4)
	lw	a3,4(a4)
	mv	a0,s3
	mv	a1,s2
	call	__ltdf2
	lw	t1,-72(s0)
	lw	a5,-76(s0)
	bge	a0,zero,.L1212
.L1211:
	mv	a2,s9
	mv	a0,s11
	mv	a3,s8
	mv	a1,s10
	sw	a5,-76(s0)
	sw	t1,-72(s0)
	call	__muldf3
	mv	a2,s5
	mv	a3,s4
	mv	s11,a0
	mv	s10,a1
	mv	a0,s7
	mv	a1,s6
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s11
	mv	a1,s10
	call	__subdf3
	mv	a2,s3
	mv	a3,s2
	call	__divdf3
	lw	t1,-72(s0)
	lw	a5,-76(s0)
	mv	a2,s5
	mv	a3,s4
	mv	s5,a0
	mv	s4,a1
	mv	a0,t1
	mv	a1,a5
	sw	s5,88(s1)
	sw	s4,92(s1)
	call	__muldf3
	mv	a4,a0
	mv	a5,a1
	mv	a2,s9
	mv	a0,s7
	mv	a3,s8
	mv	a1,s6
	mv	s7,a4
	mv	s6,a5
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s7
	mv	a1,s6
	call	__subdf3
	mv	a2,s3
	mv	a3,s2
	call	__divdf3
	sw	a0,80(s1)
	sw	a1,84(s1)
	j	.L1229
.L1194:
	li	s5,0
	li	s4,0
	sw	zero,88(a0)
	sw	zero,92(a0)
	sw	zero,80(a0)
	sw	zero,84(a0)
	mv	a1,s4
	mv	a0,s5
	j	.L1198
	.size	madModelEstimator, .-madModelEstimator
	.align	1
	.type	updateMADModel, @function
updateMADModel:
	addi	sp,sp,-352
	sw	s0,344(sp)
	sw	s1,340(sp)
	addi	s0,sp,352
	sw	ra,348(sp)
	sw	s6,320(sp)
	mv	s1,a0
	li	a2,84
	lw	s6,1356(s1)
	li	a1,0
	addi	a0,s0,-324
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	call	memset
	addi	a0,s0,-240
	li	a2,168
	li	a1,0
	call	memset
	ble	s6,zero,.L1230
	sw	s2,336(sp)
	sw	s3,332(sp)
	sw	s4,328(sp)
	sw	s5,324(sp)
	sw	s9,308(sp)
	sw	s10,304(sp)
	addi	a5,s1,256
	addi	a4,s1,104
.L1232:
	lw	a2,0(a5)
	lw	a3,4(a5)
	addi	a5,a5,-8
	sw	a2,16(a5)
	sw	a3,20(a5)
	sw	a2,184(a5)
	sw	a3,188(a5)
	bne	a5,a4,.L1232
	li	a2,152
	addi	a1,s1,448
	addi	a0,s1,456
	call	memmove
	lw	a4,288(s1)
	lw	a5,292(s1)
	lw	s2,1376(s1)
	lw	s3,1380(s1)
	lw	a2,96(s1)
	lw	a3,100(s1)
	lw	a6,104(s1)
	lw	a7,108(s1)
	lw	s4,1384(s1)
	lw	s5,1388(s1)
	sw	a2,80(s1)
	sw	a3,84(s1)
	sw	a4,448(s1)
	sw	a5,452(s1)
	mv	a0,s2
	mv	a1,s3
	mv	a2,s4
	mv	a3,s5
	sw	a6,88(s1)
	sw	a7,92(s1)
	sw	s2,112(s1)
	sw	s3,116(s1)
	sw	s2,280(s1)
	sw	s3,284(s1)
	sw	a4,-344(s0)
	sw	a5,-340(s0)
	call	__gtdf2
	lw	a4,-344(s0)
	lw	a5,-340(s0)
	bgt	a0,zero,.L1257
	lla	a3,.LC129
	lw	a2,0(a3)
	lw	a3,4(a3)
	mv	a0,s2
	mv	a1,s3
	sw	a4,-344(s0)
	sw	a5,-340(s0)
	call	__muldf3
	mv	a2,s4
	mv	a3,s5
.L1256:
	call	__divdf3
	lw	s10,1324(s1)
	addi	s6,s6,-1
	lw	a4,-344(s0)
	addi	s10,s10,1
	lw	a5,-340(s0)
	mv	a2,a0
	mv	a3,a1
	ble	s10,s6,.L1236
	mv	s10,s6
.L1236:
	mv	a0,a2
	mv	a1,a3
	sw	a4,-344(s0)
	sw	a5,-340(s0)
	call	__fixdfsi
	lw	a4,-344(s0)
	lw	a5,-340(s0)
	ble	a0,zero,.L1258
.L1237:
	ble	s10,a0,.L1238
	mv	s10,a0
.L1238:
	li	a3,20
	mv	s9,s10
	ble	s10,a3,.L1239
	mv	s9,a3
.L1239:
	li	a2,80
	li	a1,0
	sw	s9,1324(s1)
	addi	a0,s0,-324
	sw	a4,-344(s0)
	sw	a5,-340(s0)
	call	memset
	addi	a2,s0,-324
	sw	s2,1384(s1)
	sw	s3,1388(s1)
	mv	a1,s9
	mv	a0,s1
	call	madModelEstimator
	lw	a4,-344(s0)
	lw	a5,-340(s0)
	ble	s10,zero,.L1247
	sw	s7,316(sp)
	sw	s8,312(sp)
	sw	s11,300(sp)
	lw	a2,80(s1)
	lw	a3,84(s1)
	addi	s7,s0,-240
	sw	a2,-344(s0)
	sw	a3,-340(s0)
	lw	a2,88(s1)
	lw	a3,92(s1)
	mv	s8,s7
	sw	a2,-352(s0)
	sw	a3,-348(s0)
	addi	s6,s1,288
	li	s4,0
	li	s11,0
	li	s5,0
	j	.L1242
.L1259:
	lw	a4,168(s6)
	lw	a5,172(s6)
	lw	s2,0(s6)
	lw	s3,4(s6)
	addi	s6,s6,8
.L1242:
	lw	a0,-344(s0)
	lw	a1,-340(s0)
	mv	a2,a4
	mv	a3,a5
	call	__muldf3
	lw	a2,-352(s0)
	lw	a3,-348(s0)
	addi	s5,s5,1
	addi	s8,s8,8
	call	__adddf3
	mv	a2,s2
	mv	a3,s3
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	sw	a0,-8(s8)
	sw	a1,-4(s8)
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s11
	call	__adddf3
	mv	s4,a0
	mv	s11,a1
	bgt	s9,s5,.L1259
	li	a5,2
	beq	s10,a5,.L1260
	mv	a0,s9
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s11
	call	__divdf3
	mv	s5,a0
	mv	s4,a1
.L1248:
	addi	s3,s0,-324
	li	s2,0
	li	s6,1
.L1246:
	lw	a2,0(s7)
	lw	a3,4(s7)
	mv	a0,a2
	mv	a1,a3
	call	__muldf3
	mv	a2,s5
	mv	a3,s4
	call	__gtdf2
	ble	a0,zero,.L1244
	sw	s6,0(s3)
.L1244:
	addi	s2,s2,1
	addi	s7,s7,8
	addi	s3,s3,4
	bgt	s9,s2,.L1246
	lw	s7,316(sp)
	lw	s8,312(sp)
	lw	s11,300(sp)
.L1247:
	mv	a1,s9
	addi	a2,s0,-324
	mv	a0,s1
	sw	zero,-324(s0)
	call	madModelEstimator
	lw	s2,336(sp)
	lw	s3,332(sp)
	lw	s4,328(sp)
	lw	s5,324(sp)
	lw	s9,308(sp)
	lw	s10,304(sp)
.L1230:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1261
	lw	ra,348(sp)
	lw	s0,344(sp)
	lw	s1,340(sp)
	lw	s6,320(sp)
	addi	sp,sp,352
	jr	ra
.L1257:
	lla	a3,.LC129
	lw	a2,0(a3)
	lw	a3,4(a3)
	mv	a0,s4
	mv	a1,s5
	call	__muldf3
	mv	a2,s2
	mv	a3,s3
	j	.L1256
.L1258:
	li	a0,1
	j	.L1237
.L1260:
	li	s5,0
	li	s4,0
	j	.L1248
.L1261:
	sw	s2,336(sp)
	sw	s3,332(sp)
	sw	s4,328(sp)
	sw	s5,324(sp)
	sw	s7,316(sp)
	sw	s8,312(sp)
	sw	s9,308(sp)
	sw	s10,304(sp)
	sw	s11,300(sp)
	call	__stack_chk_fail
	.size	updateMADModel, .-updateMADModel
	.section	.rodata.str1.4
	.align	2
.LC130:
	.string	"NumberofTextureBits: %d"
	.text
	.align	1
	.globl	updateRcModel
	.type	updateRcModel, @function
updateRcModel:
	addi	sp,sp,-416
	sw	ra,412(sp)
	sw	s0,408(sp)
	sw	s1,404(sp)
	addi	s0,sp,416
	sw	s4,392(sp)
	sw	s5,388(sp)
	sw	s2,400(sp)
	sw	s3,396(sp)
	sw	s6,384(sp)
	sw	s7,380(sp)
	sw	s8,376(sp)
	sw	s9,372(sp)
	mv	s4,a0
	li	a2,84
	li	a1,0
	addi	a0,s0,-324
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	call	memset
	addi	a0,s0,-240
	li	a2,168
	li	a1,0
	call	memset
	lw	a4,1488(s4)
	lw	s5,1356(s4)
	addi	a5,s4,768
	sw	a4,1344(s4)
	mv	s1,s4
	addi	a4,s4,616
.L1263:
	lw	a0,328(a5)
	lw	a1,332(a5)
	lw	a2,496(a5)
	lw	a3,500(a5)
	sw	a0,336(a5)
	sw	a1,340(a5)
	sw	a0,0(a5)
	sw	a1,4(a5)
	sw	a2,504(a5)
	sw	a3,508(a5)
	sw	a2,168(a5)
	sw	a3,172(a5)
	addi	a5,a5,-8
	bne	a4,a5,.L1263
	lw	a3,1332(s4)
	li	s3,715829248
	addi	s3,s3,-1365
	mulh	s3,a3,s3
	lla	a4,.LANCHOR0
	srai	a5,a3,31
	lw	a0,408(a4)
	lw	a1,412(a4)
	lw	a2,416(a4)
	sw	a0,-376(s0)
	sw	a1,-372(s0)
	sw	a2,-368(s0)
	lw	t4,420(a4)
	sub	s3,s3,a5
	slli	a5,s3,1
	add	a5,a5,s3
	lw	t3,424(a4)
	lw	t1,428(a4)
	lw	a7,432(a4)
	lw	a6,436(a4)
	lw	a0,440(a4)
	lw	a1,444(a4)
	lw	a2,448(a4)
	slli	a5,a5,1
	lw	a4,452(a4)
	sub	a5,a3,a5
	slli	a5,a5,3
	sw	a4,-332(s0)
	add	a5,a5,s0
	sw	t4,-364(s0)
	sw	t3,-360(s0)
	sw	t1,-356(s0)
	sw	a7,-352(s0)
	sw	a6,-348(s0)
	sw	a0,-344(s0)
	sw	a1,-340(s0)
	sw	a2,-336(s0)
	li	a4,5
	lw	s9,-376(a5)
	lw	s8,-372(a5)
	ble	a3,a4,.L1264
	li	s2,0
.L1265:
	mv	a2,s9
	mv	a0,s9
	mv	a3,s8
	mv	a1,s8
	call	__adddf3
	addi	s2,s2,1
	mv	s9,a0
	mv	s8,a1
	blt	s2,s3,.L1265
.L1264:
	lw	a0,1492(s4)
	lw	s2,1376(s4)
	lw	s3,1380(s4)
	sw	s9,952(s4)
	sw	s8,956(s4)
	call	__floatsidf
	mv	a3,s3
	mv	a2,s2
	call	__divdf3
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s7)
	sw	a0,1120(s4)
	sw	a1,1124(s4)
	li	s6,2
	bleu	a3,s6,.L1298
.L1266:
	lw	s6,1384(s4)
	lw	s7,1388(s4)
	lw	a6,1304(s4)
	lw	a7,1308(s4)
	lw	a4,1312(s4)
	lw	a5,1316(s4)
	mv	a2,a0
	mv	a3,a1
	sw	a2,784(s4)
	sw	a3,788(s4)
	sw	s9,616(s4)
	sw	s8,620(s4)
	mv	a0,s6
	mv	a1,s7
	mv	a2,s2
	mv	a3,s3
	sw	a6,1288(s4)
	sw	a7,1292(s4)
	sw	a4,1296(s4)
	sw	a5,1300(s4)
	call	__ltdf2
	bge	a0,zero,.L1293
	mv	a2,s2
	mv	a3,s3
	mv	a0,s6
	mv	a1,s7
.L1297:
	call	__divdf3
	lla	a5,.LC129
	lw	a3,4(a5)
	lw	a2,0(a5)
	call	__muldf3
	lw	s2,1328(s4)
	li	a3,20
	mv	a4,a0
	mv	a5,a1
	addi	s2,s2,1
	ble	s5,a3,.L1271
	mv	s5,a3
.L1271:
	ble	s2,s5,.L1272
	mv	s2,s5
.L1272:
	mv	a0,a4
	mv	a1,a5
	call	__fixdfsi
	ble	a0,zero,.L1299
.L1273:
	ble	s2,a0,.L1274
	mv	s2,a0
.L1274:
	li	a2,80
	li	a1,0
	sw	s2,1328(s4)
	addi	a0,s0,-324
	call	memset
	addi	a2,s0,-324
	mv	a1,s2
	mv	a0,s4
	call	rdModelEstimator
	lw	a5,1328(s4)
	sw	a5,-404(s0)
	ble	a5,zero,.L1283
	sw	s10,368(sp)
	sw	s11,364(sp)
	lw	a5,1288(s4)
	lw	a6,1292(s4)
	addi	s10,s0,-240
	sw	a5,-392(s0)
	lw	a5,1296(s4)
	sw	a6,-388(s0)
	lw	a6,1300(s4)
	sw	a5,-400(s0)
	lw	a5,-404(s0)
	sw	a6,-396(s0)
	mv	s5,s10
	slli	a5,a5,3
	sw	a5,-408(s0)
	add	s9,s4,a5
	li	s8,0
	li	s11,0
.L1278:
	lw	s6,616(s1)
	lw	s7,620(s1)
	addi	s1,s1,8
	mv	a2,s6
	mv	a3,s7
	mv	a0,s6
	mv	a1,s7
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,-400(s0)
	lw	a1,-396(s0)
	addi	s5,s5,8
	call	__divdf3
	mv	s3,a0
	mv	s2,a1
	lw	a0,-392(s0)
	lw	a1,-388(s0)
	mv	a2,s6
	mv	a3,s7
	call	__divdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s2
	call	__adddf3
	lw	a2,776(s1)
	lw	a3,780(s1)
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	sw	a0,-8(s5)
	sw	a1,-4(s5)
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s11
	call	__adddf3
	mv	s8,a0
	mv	s11,a1
	bne	s9,s1,.L1278
	lw	a4,-404(s0)
	li	a5,2
	beq	a4,a5,.L1300
	lw	a0,-404(s0)
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s11
	call	__divdf3
	mv	s3,a0
	mv	s2,a1
.L1285:
	lw	a5,-408(s0)
	addi	a4,s0,-240
	addi	s1,s0,-324
	add	s8,a5,a4
	li	s5,1
.L1282:
	lw	a2,0(s10)
	lw	a3,4(s10)
	mv	a0,a2
	mv	a1,a3
	call	__muldf3
	mv	a2,s3
	mv	a3,s2
	call	__gtdf2
	ble	a0,zero,.L1280
	sw	s5,0(s1)
.L1280:
	addi	s10,s10,8
	addi	s1,s1,4
	bne	s8,s10,.L1282
	lw	s10,368(sp)
	lw	s11,364(sp)
.L1283:
	lw	a1,-404(s0)
	addi	a2,s0,-324
	mv	a0,s4
	sw	zero,-324(s0)
	call	rdModelEstimator
	lw	a4,1356(s4)
	li	a5,1
	bgt	a4,a5,.L1301
	lw	a4,1376(s4)
	lw	a5,1380(s4)
	sw	a4,112(s4)
	sw	a5,116(s4)
.L1262:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1302
	lw	ra,412(sp)
	lw	s0,408(sp)
	lw	s1,404(sp)
	lw	s2,400(sp)
	lw	s3,396(sp)
	lw	s4,392(sp)
	lw	s5,388(sp)
	lw	s6,384(sp)
	lw	s7,380(sp)
	lw	s8,376(sp)
	lw	s9,372(sp)
	addi	sp,sp,416
	jr	ra
.L1293:
	mv	a2,s6
	mv	a3,s7
	mv	a0,s2
	mv	a1,s3
	j	.L1297
.L1299:
	li	a0,1
	j	.L1273
.L1301:
	mv	a0,s4
	call	updateMADModel
	j	.L1262
.L1300:
	li	s3,0
	li	s2,0
	j	.L1285
.L1302:
	sw	s10,368(sp)
	sw	s11,364(sp)
	call	__stack_chk_fail
.L1298:
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,1433
	lla	a3,.LANCHOR0+792
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1492(s4)
	lla	a0,.LC130
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s7)
	bgtu	a5,s6,.L1296
	lw	a1,8(s2)
	li	a4,1434
	lla	a3,.LANCHOR0+792
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1380(s4)
	lw	a0,1376(s4)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC107
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
.L1296:
	lw	s9,952(s4)
	lw	s8,956(s4)
	lw	a0,1120(s4)
	lw	a1,1124(s4)
	lw	s2,1376(s4)
	lw	s3,1380(s4)
	j	.L1266
	.size	updateRcModel, .-updateRcModel
	.align	1
	.globl	updateCvbrRtBrInfo
	.type	updateCvbrRtBrInfo, @function
updateCvbrRtBrInfo:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	lw	a5,44(a0)
	li	s2,274878464
	addi	s2,s2,-557
	mulh	s2,a5,s2
	li	s4,4096
	add	s4,a0,s4
	lw	a2,-2040(s4)
	lw	a3,24(a0)
	srai	a5,a5,31
	mv	s1,a0
	mv	s3,a2
	srai	s2,s2,6
	sub	s2,s2,a5
	beq	a3,zero,.L1309
.L1304:
	li	a5,4096
	add	a5,s1,a5
	lw	a1,608(a5)
	lw	a0,1048(a5)
	lw	a4,1040(a5)
	mul	a5,s2,a1
	slli	a1,a0,2
	add	a4,a4,a1
	mv	a1,s3
	bltu	a3,a5,.L1305
	lw	a1,0(a4)
	sub	a1,s3,a1
.L1305:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,612(a5)
	mul	a0,s2,a0
	bltu	a3,a0,.L1306
	lw	a3,1052(a5)
	lw	a5,1044(a5)
	slli	a3,a3,2
	add	a5,a5,a3
	lw	a5,0(a5)
	sub	s3,s3,a5
.L1306:
	li	a5,4096
	add	s1,s1,a5
	sw	a2,0(a4)
	lw	a4,1052(s1)
	lw	a5,1044(s1)
	srai	a6,a1,31
	slli	a4,a4,2
	add	a5,a5,a4
	sw	a2,0(a5)
	lw	a2,608(s1)
	lw	s5,612(s1)
	lw	a4,1048(s1)
	mul	a7,a2,s2
	lw	a5,1052(s1)
	addi	a4,a4,1
	lw	a0,1024(s1)
	addi	a5,a5,1
	lw	s4,1032(s1)
	lw	t3,1028(s1)
	lw	t1,1036(s1)
	add	s4,s3,s4
	add	a0,a1,a0
	mul	s2,s5,s2
	srai	a3,s3,31
	add	a3,a3,t1
	add	a6,a6,t3
	sltu	a1,a0,a1
	sltu	s3,s4,s3
	add	a1,a1,a6
	add	s3,s3,a3
	sw	s4,1032(s1)
	sw	s3,1036(s1)
	remu	a5,a5,s2
	li	a3,0
	sw	a0,1024(s1)
	sw	a1,1028(s1)
	remu	a4,a4,a7
	sw	a5,1052(s1)
	sw	a4,1048(s1)
	call	__divdi3
	call	__floatdisf
	mv	a2,s5
	sw	a0,1016(s1)
	mv	a1,s3
	mv	a0,s4
	li	a3,0
	call	__divdi3
	call	__floatdisf
	sw	a0,1020(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L1309:
	lw	a2,608(s4)
	mv	a5,zero
	lw	a0,1040(s4)
	mul	a2,a2,s2
	li	a6,0
	sw	a5,1016(s4)
	sw	a5,1020(s4)
	li	a5,0
	sw	a5,1024(s4)
	sw	a6,1028(s4)
	sw	a5,1032(s4)
	sw	a6,1036(s4)
	li	a1,0
	slli	a2,a2,2
	sw	zero,1048(s4)
	sw	zero,1052(s4)
	call	memset
	lw	a2,612(s4)
	lw	a0,1044(s4)
	li	a1,0
	mul	a2,s2,a2
	slli	a2,a2,2
	call	memset
	lw	a2,-2040(s4)
	lw	a3,24(s1)
	j	.L1304
	.size	updateCvbrRtBrInfo, .-updateCvbrRtBrInfo
	.section	.rodata.str1.4
	.align	2
.LC131:
	.string	"FrameIdx = %d, periodInfoIdx: %d, lastBits = %d, naluBits = %d, periodTotalBits = %d, maxKeyItl = %d, frameRate = %d\n"
	.align	2
.LC135:
	.string	"InstantaneousBitRate: %d\n"
	.align	2
.LC136:
	.string	"curfrmIdx = %d, MinBitRate(Kb/s) = %d, MaxBitRate(Kb/s) = %d, CurRtBitRate = %d\n"
	.text
	.align	1
	.globl	CalcInstantaneousBitrate
	.type	CalcInstantaneousBitrate, @function
CalcInstantaneousBitrate:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	addi	s0,sp,64
	lw	a2,24(a0)
	li	a5,4096
	add	a5,a0,a5
	lw	a4,-1864(a5)
	lw	a1,252(a0)
	mv	s1,a0
	bne	a2,zero,.L1311
	lw	a6,1000(a5)
	lw	a7,1004(a5)
	mv	a3,zero
	sw	a3,976(a5)
	sw	a3,964(a5)
	sw	a3,960(a5)
	sw	a3,968(a5)
	sw	a3,972(a5)
	sw	a3,944(a5)
	sw	a3,940(a5)
	sw	a3,948(a5)
	sw	zero,988(a5)
	sw	a6,1008(a5)
	sw	a7,1012(a5)
	li	a3,3
	bgtu	a1,a3,.L1312
	bne	a1,zero,.L1419
.L1313:
	lw	a3,36(s1)
	ble	a3,zero,.L1323
	addi	a5,a4,12
	li	a4,0
.L1324:
	sw	zero,0(a5)
	sw	zero,4(a5)
	lw	a3,36(s1)
	addi	a4,a4,1
	addi	a5,a5,24
	bgt	a3,a4,.L1324
	lw	a1,252(s1)
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1848(a5)
	li	a3,6
	lw	a4,-1864(a5)
	bne	a1,a3,.L1325
.L1318:
	li	a3,4096
	add	a3,s1,a3
	mv	a5,zero
	sw	a5,1016(a3)
	sw	a5,1020(a3)
	lw	a1,36(s1)
	addi	a5,a2,1
	lw	s3,16(a4)
	slt	a4,a5,a1
	neg	a4,a4
	and	a5,a5,a4
	sw	a5,-1848(a3)
.L1378:
	mv	a0,s1
	call	updateCvbrRtBrInfo
	lw	s4,36(s1)
	j	.L1316
.L1311:
	lw	a2,-1848(a5)
	slli	a3,a2,1
	add	a3,a3,a2
	slli	a3,a3,3
	add	a4,a4,a3
.L1325:
	li	a5,3
	bleu	a1,a5,.L1420
	addi	a5,a1,-5
	li	a3,1
	bleu	a5,a3,.L1421
.L1322:
	lw	s3,12(a4)
	li	a5,4096
	add	a5,s1,a5
	sw	s3,16(a4)
	lw	a3,-2040(a5)
	sw	a3,12(a4)
	lw	a2,-1848(a5)
	lw	a1,252(s1)
.L1331:
	lw	s4,36(s1)
	addi	a5,a2,1
	li	a4,4096
	slt	a3,a5,s4
	neg	a3,a3
	and	a5,a5,a3
	add	a4,s1,a4
	sw	a5,-1848(a4)
	li	a5,6
	beq	a1,a5,.L1378
.L1316:
	li	a5,4096
	add	s6,s1,a5
	lw	s2,984(s6)
	lw	s9,-2040(s6)
	lbu	s10,288(s6)
	add	s2,s9,s2
	sub	s2,s2,s3
	sw	s2,984(s6)
	lw	s7,24(s1)
	blt	s7,s4,.L1380
	mv	a0,s2
	sw	s8,24(sp)
	call	__floatunsisf
	mv	s5,a0
	mv	a0,s4
	call	__floatsisf
	lw	a4,44(s1)
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,a4,a5
	srai	a4,a4,31
	mv	s8,a0
	srai	a5,a5,6
	sub	a0,a5,a4
	call	__floatsisf
	mv	a1,a0
	mv	a0,s8
	call	__divsf3
	mv	a1,a0
	mv	a0,s5
	call	__divsf3
	lw	a1,.LC64
	call	__mulsf3
	lw	a1,.LC64
	call	__mulsf3
	mv	a5,a0
	srli	a0,s2,13
	mv	s2,a5
	call	__floatunsisf
	sw	a0,976(s6)
	sw	s2,948(s6)
	addi	a5,s4,3
	bne	s7,a5,.L1334
	sw	s2,960(s6)
.L1334:
	slli	a5,s4,1
	addi	a5,a5,3
	beq	s7,a5,.L1422
	li	a4,1
	beq	s10,a4,.L1423
	lw	s8,24(sp)
	bne	s10,zero,.L1349
.L1428:
	slli	s4,s4,1
	addi	s4,s4,3
	bge	s7,s4,.L1424
.L1342:
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	s5,0(s4)
	li	a5,2
	bleu	s5,a5,.L1425
.L1364:
	li	s2,4096
	add	s2,s1,s2
	lw	s3,964(s2)
	lw	s6,948(s2)
	mv	a0,s3
	mv	a1,s6
	call	__gtsf2
	bgt	a0,zero,.L1366
	mv	s3,s6
.L1366:
	li	a5,4096
	sw	s3,964(s2)
	add	s3,s1,a5
	lw	s2,960(s3)
	mv	a0,s6
	mv	a1,s2
	call	__gtsf2
	bgt	a0,zero,.L1369
	mv	s2,s6
.L1369:
	sw	s2,960(s3)
	mv	a0,s6
	call	__extendsfdf2
	mv	s3,a0
	lw	a0,40(s1)
	mv	s2,a1
	lla	s6,.LC132
	call	__floatsisf
	call	__extendsfdf2
	lw	a2,0(s6)
	lw	a3,4(s6)
	call	__muldf3
	lw	a2,0(s6)
	lw	a3,4(s6)
	call	__muldf3
	lla	a5,.LC133
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	s7,a0
	mv	s6,a1
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s2
	call	__gtdf2
	ble	a0,zero,.L1371
	li	a5,4096
	add	a5,s1,a5
	lw	a4,912(a5)
	addi	a4,a4,1
	sw	a4,912(a5)
.L1371:
	lla	a5,.LC134
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s7
	mv	a1,s6
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s2
	call	__gtdf2
	ble	a0,zero,.L1373
	li	a5,4096
	add	a5,s1,a5
	lw	a4,916(a5)
	addi	a4,a4,1
	sw	a4,916(a5)
.L1373:
	li	a5,2
	bleu	s5,a5,.L1426
.L1375:
	li	s2,4096
	add	s2,s1,s2
	lw	a3,968(s2)
	lw	a4,972(s2)
	lw	a5,536(s2)
	sw	a3,896(s2)
	sw	a4,900(s2)
	beq	a5,zero,.L1310
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L1427
.L1310:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s9,20(sp)
	lw	s10,16(sp)
	addi	sp,sp,64
	jr	ra
.L1420:
	beq	a1,zero,.L1322
	lw	s4,36(s1)
	addi	a5,a2,1
	lw	s3,16(a4)
	bge	a5,s4,.L1329
	li	a4,4096
	add	a4,s1,a4
	sw	a5,-1848(a4)
	j	.L1316
.L1312:
	addi	a3,a1,-5
	li	a0,1
	bgtu	a3,a0,.L1313
	lw	a2,-1848(a5)
	li	a0,6
	slli	a3,a2,1
	add	a3,a3,a2
	slli	a3,a3,3
	add	a4,a4,a3
	beq	a1,a0,.L1318
	lw	s4,36(s1)
	addi	a2,a2,1
	lw	s3,16(a4)
	slt	a4,a2,s4
	neg	a4,a4
	and	a2,a2,a4
	sw	a2,-1848(a5)
	j	.L1316
.L1380:
	mv	s2,zero
	beq	s10,zero,.L1428
.L1349:
	li	a5,2
	bne	s10,a5,.L1342
	li	s2,4096
	sw	s8,24(sp)
	sw	s11,12(sp)
	add	s2,s1,s2
	lw	s11,1000(s2)
	lw	s6,1008(s2)
	lw	s5,988(s2)
	lw	s8,1004(s2)
	lw	s10,1012(s2)
	sub	a0,s11,s6
	sgtu	a5,a0,s11
	sub	a1,s8,s10
	add	s5,s9,s5
	li	a2,999424
	addi	a2,a2,576
	li	a3,0
	sub	a1,a1,a5
	sw	s5,988(s2)
	call	__divdi3
	mv	a3,a1
	mv	a2,a0
	lbu	a1,289(s2)
	blt	a3,zero,.L1415
	beq	a3,zero,.L1429
.L1382:
	mv	a0,s5
	li	a1,0
	call	__divdi3
	call	__floatdisf
	lw	a1,.LC64
	or	s6,s6,s10
	call	__mulsf3
	lw	a1,.LC64
	call	__mulsf3
	mv	s5,a0
	bne	s6,zero,.L1357
	li	a5,4096
	add	a5,s1,a5
	sw	a0,960(a5)
.L1357:
	li	s2,4096
	add	s2,s1,s2
	slli	s4,s4,1
	addi	s4,s4,3
	sw	s11,1008(s2)
	sw	s8,1012(s2)
	sw	zero,988(s2)
	blt	s7,s4,.L1415
	lw	s4,968(s2)
	mv	a1,s5
	mv	a0,s4
	call	__ltsf2
	blt	a0,zero,.L1359
	mv	s4,s5
.L1359:
	li	a5,4096
	sw	s4,968(s2)
	add	s4,s1,a5
	lw	s2,972(s4)
	mv	a1,s5
	mv	a0,s2
	call	__gtsf2
	bgt	a0,zero,.L1362
	mv	s2,s5
.L1362:
	sw	s2,972(s4)
	lw	s8,24(sp)
	lw	s11,12(sp)
	j	.L1342
.L1419:
	lw	a1,-1848(a5)
	lw	s4,36(a0)
	slli	a3,a1,1
	addi	a2,a1,1
	add	a3,a3,a1
	slt	a1,a2,s4
	slli	a3,a3,3
	neg	a1,a1
	add	a4,a4,a3
	and	a2,a2,a1
	lw	s3,16(a4)
	sw	a2,-1848(a5)
	j	.L1316
.L1429:
	bleu	a1,a2,.L1382
.L1415:
	lw	s8,24(sp)
	lw	s11,12(sp)
	j	.L1342
.L1424:
	li	a5,4096
	add	a5,s1,a5
	lw	s5,968(a5)
	mv	a0,s2
	mv	a1,s5
	call	__gtsf2
	sgt	a0,a0,zero
.L1377:
	li	a5,4096
	add	a5,s1,a5
	mv	a4,s2
	beq	a0,zero,.L1352
	mv	a4,s5
.L1352:
	li	s5,4096
	sw	a4,968(a5)
	add	s5,s1,s5
	lw	s4,972(s5)
	mv	a1,s2
	mv	a0,s4
	call	__gtsf2
	ble	a0,zero,.L1430
	sw	s4,972(s5)
	j	.L1342
.L1430:
	mv	s4,s2
	sw	s4,972(s5)
	j	.L1342
.L1422:
	li	s5,4096
	add	s5,s1,s5
	sw	s2,968(s5)
	li	a5,1
	beq	s10,a5,.L1431
	lw	s8,24(sp)
	mv	s5,s2
	li	a0,0
	beq	s10,zero,.L1377
	j	.L1349
.L1423:
	bge	s7,a5,.L1432
	lw	s8,24(sp)
	j	.L1342
.L1421:
	lw	s3,16(a4)
	j	.L1331
.L1431:
	lw	s4,972(s5)
	mv	a0,s2
	mv	a1,s4
	call	__ltsf2
	blt	a0,zero,.L1347
.L1418:
	mv	s4,s2
.L1347:
	sw	s4,972(s5)
	lw	s8,24(sp)
	j	.L1342
.L1323:
	sw	zero,-1848(a5)
	j	.L1322
.L1432:
	li	s6,4096
	add	s6,s1,s6
	lw	s4,968(s6)
	mv	a0,s2
	mv	a1,s4
	call	__gtsf2
	bgt	a0,zero,.L1344
	mv	s4,s2
.L1344:
	li	s5,4096
	sw	s4,968(s6)
	add	s5,s1,s5
	lw	s4,972(s5)
	mv	a1,s2
	mv	a0,s4
	call	__gtsf2
	bgt	a0,zero,.L1347
	j	.L1418
.L1329:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1848(a5)
	j	.L1316
.L1426:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1598
	lla	a3,.LANCHOR0+808
	lla	a2,.LC31
	lla	a0,.LC32
	li	s2,4096
	call	_printk
	add	s2,s1,s2
	lw	a1,.LC33
	lw	a0,948(s2)
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC135
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1375
.L1427:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1593
	lla	a3,.LANCHOR0+808
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC51
	lw	a0,948(s2)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC51
	mv	s3,a0
	lw	a0,972(s2)
	call	__mulsf3
	call	__fixsfsi
	mv	a5,a0
	lw	a1,.LC51
	lw	a0,968(s2)
	mv	s2,a5
	call	__mulsf3
	call	__fixsfsi
	lw	a1,24(s1)
	mv	a2,a0
	mv	a4,s3
	mv	a3,s2
	lla	a0,.LC136
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1310
.L1425:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1608
	lla	a3,.LANCHOR0+808
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	li	s2,4096
	add	a3,s1,s2
	lw	a5,984(a3)
	lw	a4,-2040(a3)
	lw	a2,-1848(a3)
	lw	a7,44(s1)
	lw	a6,36(s1)
	lw	a1,24(s1)
	mv	a3,s3
	lla	a0,.LC131
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s5,0(s4)
	j	.L1364
	.size	CalcInstantaneousBitrate, .-CalcInstantaneousBitrate
	.align	1
	.globl	setClassfiyParaDefaultVal
	.type	setClassfiyParaDefaultVal, @function
setClassfiyParaDefaultVal:
	addi	sp,sp,-80
	lla	a5,.LANCHOR0
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	addi	s0,sp,80
	sw	s2,64(sp)
	lw	t2,836(a5)
	lw	t0,848(a5)
	lw	t6,852(a5)
	lw	t5,856(a5)
	lw	t4,860(a5)
	lw	t3,864(a5)
	lw	a2,840(a5)
	lw	a1,844(a5)
	lw	a4,884(a5)
	lw	a7,872(a5)
	lw	a6,876(a5)
	lw	a3,880(a5)
	lw	t1,868(a5)
	li	s1,4096
	lw	a5,888(a5)
	add	s1,a0,s1
	mv	s2,a0
	lw	a0, 736(tp)
	sw	a0, -20(s0)
	li	a0, 0
	addi	a0,s1,-2
	sw	t2,-52(s0)
	sw	t0,-40(s0)
	sw	t6,-36(s0)
	sw	t5,-32(s0)
	sw	t4,-28(s0)
	sw	t3,-24(s0)
	sw	a2,-48(s0)
	sw	a1,-44(s0)
	li	a2,16
	addi	a1,s0,-52
	sw	zero,368(s1)
	sw	zero,372(s1)
	sw	t1,-76(s0)
	sw	a4,-60(s0)
	sw	a5,-56(s0)
	sw	a7,-72(s0)
	sw	a6,-68(s0)
	sw	a3,-64(s0)
	call	memcpy
	addi	a1,s0,-36
	li	a2,16
	addi	a0,s1,14
	call	memcpy
	li	a0,4096
	addi	a0,a0,376
	add	a0,s2,a0
	addi	a1,s0,-76
	li	a2,24
	call	memcpy
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1436
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	addi	sp,sp,80
	jr	ra
.L1436:
	call	__stack_chk_fail
	.size	setClassfiyParaDefaultVal, .-setClassfiyParaDefaultVal
	.align	1
	.globl	SetAdaptQpLitDefaultParam
	.type	SetAdaptQpLitDefaultParam, @function
SetAdaptQpLitDefaultParam:
	addi	sp,sp,-112
	lla	a5,.LANCHOR0
	sw	ra,108(sp)
	sw	s0,104(sp)
	sw	s1,100(sp)
	addi	s0,sp,112
	sw	s2,96(sp)
	sw	s3,92(sp)
	lw	t2,904(a5)
	lw	t0,908(a5)
	lw	t6,912(a5)
	lw	t5,916(a5)
	lw	s2,896(a5)
	lw	s1,900(a5)
	lw	s3,892(a5)
	lw	a4,952(a5)
	lw	t3,924(a5)
	lw	t1,928(a5)
	lw	a7,932(a5)
	lw	a6,936(a5)
	lw	t4,920(a5)
	lw	a1,940(a5)
	lw	a3,944(a5)
	lw	a2,948(a5)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	li	a5,4096
	addi	a5,a5,400
	sw	t2,-88(s0)
	sw	t0,-84(s0)
	sw	t6,-80(s0)
	sw	t5,-76(s0)
	sw	s2,-96(s0)
	sw	s1,-92(s0)
	sw	s3,-100(s0)
	li	s1,4096
	sw	t4,-72(s0)
	add	s1,a0,s1
	add	s2,a0,a5
	sw	a3,-48(s0)
	li	a3,20
	sw	a3,476(s1)
	sw	a1,-52(s0)
	sw	a2,-44(s0)
	addi	a1,s0,-68
	li	a2,32
	addi	a0,s2,12
	sw	a4,-40(s0)
	sw	t3,-68(s0)
	sw	t1,-64(s0)
	sw	a7,-60(s0)
	sw	a6,-56(s0)
	call	memcpy
	addi	a0,s2,44
	addi	a1,s0,-100
	li	a2,32
	call	memcpy
	li	a5,838938624
	addi	a5,a5,-2023
	li	a4,1
	li	a3,50
	sw	zero,400(s1)
	sw	a5,404(s1)
	sb	a3,408(s1)
	sb	a4,904(s1)
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1440
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	addi	sp,sp,112
	jr	ra
.L1440:
	call	__stack_chk_fail
	.size	SetAdaptQpLitDefaultParam, .-SetAdaptQpLitDefaultParam
	.section	.rodata.str1.4
	.align	2
.LC145:
	.string	"bitRate = %d, maxKeyItl = %d, frameRate = %d"
	.text
	.align	1
	.globl	SetAvbrDefalutParam
	.type	SetAvbrDefalutParam, @function
SetAvbrDefalutParam:
	addi	sp,sp,-128
	li	a5,4096
	add	a5,a0,a5
	sw	s0,120(sp)
	sw	s5,100(sp)
	sw	ra,124(sp)
	sw	s1,116(sp)
	sw	s2,112(sp)
	sw	s3,108(sp)
	sw	s4,104(sp)
	sw	s6,96(sp)
	sw	s7,92(sp)
	sw	s8,88(sp)
	sw	s9,84(sp)
	sw	s10,80(sp)
	sw	s11,76(sp)
	addi	s0,sp,128
	lw	t0,-384(a5)
	lw	a4,.LC66
	lw	t4,.LC143
	mv	s5,a0
	li	t2,90
	lw	a0,.LC141
	li	t6,80
	li	t5,35
	lw	s1, 736(tp)
	sw	s1, -68(s0)
	li	s1, 0
	li	t3,1
	li	t1,20
	sw	zero,524(a5)
	sw	zero,540(a5)
	sw	t2,488(a5)
	sw	t0,492(a5)
	sw	t6,500(a5)
	sw	t5,504(a5)
	lw	a2,.LC139
	lw	a3,.LC137
	lw	a7,.LC138
	lw	a6,.LC140
	lw	a1,.LC142
	sw	t4,544(a5)
	sw	a4,548(a5)
	sw	a4,552(a5)
	sw	a4,556(a5)
	sw	a4,560(a5)
	sb	t3,528(a5)
	sw	t1,532(a5)
	sw	zero,536(a5)
	sw	a0,-76(s0)
	lw	a0,40(s5)
	sw	a7,-100(s0)
	sw	a2,-96(s0)
	sw	a2,-92(s0)
	sw	a6,-88(s0)
	sw	a3,-84(s0)
	sw	a3,-80(s0)
	sw	a1,-72(s0)
	li	a4,1048576
	bge	a0,a4,.L1442
	li	a2,42
	li	a3,100
	li	a4,798720
	sw	zero,512(a5)
	sw	zero,480(a5)
	sw	a2,504(a5)
	sw	a3,516(a5)
	addi	a4,a4,1279
	bgt	a0,a4,.L1444
	sb	zero,528(a5)
	lw	a3,36(s5)
	li	a4,3
	sw	a4,480(a5)
	srli	a4,a3,31
	add	a4,a4,a3
	srai	a4,a4,1
	sw	a4,532(a5)
.L1444:
	call	__floatsisf
	lw	a1,.LC64
	li	s2,4096
	addi	s3,s0,-84
	call	__mulsf3
	lw	a1,.LC64
	addi	s2,s2,548
	mv	s8,s3
	call	__mulsf3
	call	__extendsfdf2
	lla	a5,.LC30
	lw	a2,0(a5)
	lw	a3,4(a5)
	addi	s10,s0,-100
	add	s2,s5,s2
	call	__subdf3
	lla	a5,.LC144
	lw	a6,4(a5)
	lw	a5,0(a5)
	mv	s7,a0
	lw	s1,.LC137
	lw	a0,.LC138
	lw	s4,.LC28
	lw	s9,.LC83
	sw	a5,-120(s0)
	sw	a6,-116(s0)
	mv	s6,a1
.L1454:
	call	__extendsfdf2
	mv	a2,s7
	mv	a3,s6
	call	__muldf3
	mv	s11,a0
	mv	a0,s1
	mv	s1,a1
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	mv	a0,s11
	mv	a1,s1
	call	__adddf3
	lw	a2,-120(s0)
	lw	a3,-116(s0)
	call	__divdf3
	call	__truncdfsf2
	mv	a1,s4
	mv	s1,a0
	call	__gtsf2
	mv	a4,s4
	bgt	a0,zero,.L1449
	mv	a1,s9
	mv	a0,s1
	call	__ltsf2
	mv	a4,s9
	blt	a0,zero,.L1449
	mv	a4,s1
.L1449:
	sw	a4,0(s2)
	addi	s10,s10,4
	beq	s8,s10,.L1453
	addi	s3,s3,4
	lw	a0,0(s10)
	addi	s2,s2,4
	lw	s1,0(s3)
	j	.L1454
.L1453:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L1461
.L1441:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1462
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
.L1442:
	li	a4,2097152
	bge	a0,a4,.L1445
	li	a3,40
	li	a4,100
	sw	zero,512(a5)
	sw	zero,480(a5)
	sw	a3,504(a5)
	sw	a4,516(a5)
	j	.L1444
.L1445:
	li	a4,5242880
	blt	a0,a4,.L1446
	li	a4,100
	sw	zero,512(a5)
	sw	zero,480(a5)
	sw	a4,516(a5)
.L1447:
	li	a5,4096
	add	a5,s5,a5
	li	a4,1
	sw	a4,540(a5)
	j	.L1444
.L1446:
	li	a2,38
	li	a3,100
	li	a4,5001216
	sw	zero,512(a5)
	sw	zero,480(a5)
	sw	a2,504(a5)
	sw	a3,516(a5)
	addi	a5,a4,-1216
	bgt	a0,a5,.L1447
	j	.L1444
.L1462:
	call	__stack_chk_fail
.L1461:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-892
	lla	a3,.LANCHOR0+956
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a3,44(s5)
	lw	a2,36(s5)
	lw	a1,40(s5)
	lla	a0,.LC145
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1441
	.size	SetAvbrDefalutParam, .-SetAvbrDefalutParam
	.align	1
	.globl	SetAvbrDefalutAdvanceParam
	.type	SetAvbrDefalutAdvanceParam, @function
SetAvbrDefalutAdvanceParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a4,4096
	add	a4,a0,a4
	li	a5,2
	li	a2,1
	li	a1,865
	li	a3,256
	sw	a5,400(a4)
	sb	a5,290(a4)
	sb	a5,288(a4)
	sb	zero,66(a4)
	sh	a1,62(a4)
	sh	a3,64(a4)
	sb	a2,61(a4)
	sb	a2,406(a4)
	sb	a2,292(a4)
	lw	a3,44(a0)
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,a3,a5
	lw	a1,36(a0)
	srai	a3,a3,31
	srai	a5,a5,6
	sub	a5,a5,a3
	div	a5,a1,a5
	bgt	a5,zero,.L1464
	mv	a5,a2
.L1464:
	li	a3,10
	ble	a5,a3,.L1465
	mv	a5,a3
.L1465:
	sb	a5,289(a4)
	lw	a4,40(a0)
	li	a5,798720
	addi	a5,a5,1279
	bgt	a4,a5,.L1463
	srli	a5,a1,31
	li	a4,4096
	add	a5,a5,a1
	add	a0,a0,a4
	srai	a5,a5,1
	li	a4,3
	sw	a5,532(a0)
	sb	zero,528(a0)
	sw	a4,480(a0)
.L1463:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	SetAvbrDefalutAdvanceParam, .-SetAvbrDefalutAdvanceParam
	.section	.rodata.str1.4
	.align	2
.LC146:
	.string	"bitRate = %d"
	.text
	.align	1
	.globl	SetAbrDefalutParam
	.type	SetAbrDefalutParam, @function
SetAbrDefalutParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a5,4096
	add	a5,a0,a5
	li	a2,1
	mv	s1,a0
	li	a4,2
	li	a1,865
	li	a3,256
	li	a0,3
	sw	a4,400(a5)
	sb	a4,290(a5)
	sb	zero,66(a5)
	sw	a0,-252(a5)
	sh	a1,62(a5)
	sh	a3,64(a5)
	sw	a2,-256(a5)
	sb	a2,61(a5)
	sb	a2,406(a5)
	sb	a2,292(a5)
	sb	a2,288(a5)
	lw	a1,44(s1)
	li	a4,274878464
	addi	a4,a4,-557
	mulh	a4,a1,a4
	lw	a3,36(s1)
	srai	a1,a1,31
	srai	a4,a4,6
	sub	a4,a4,a1
	div	a4,a3,a4
	bgt	a4,zero,.L1469
	mv	a4,a2
.L1469:
	li	a3,10
	ble	a4,a3,.L1470
	mv	a4,a3
.L1470:
	sb	a4,289(a5)
	lw	a5,40(s1)
	li	a4,798720
	addi	a4,a4,1279
	sgt	a5,a5,a4
	neg	a5,a5
	andi	a5,a5,-3
	li	a4,4096
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	addi	a5,a5,3
	add	a4,s1,a4
	sw	a5,480(a4)
	li	a5,2
	bleu	a3,a5,.L1475
.L1468:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1475:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-782
	lla	a3,.LANCHOR0+976
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,40(s1)
	lla	a0,.LC146
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1468
	.size	SetAbrDefalutParam, .-SetAbrDefalutParam
	.section	.rodata.str1.4
	.align	2
.LC147:
	.string	"avbr param: %d, %d, %d, %d, %d, %d"
	.text
	.align	1
	.globl	clipAvbrParam
	.type	clipAvbrParam, @function
clipAvbrParam:
	addi	sp,sp,-32
	li	a5,4096
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	add	a5,a0,a5
	addi	s0,sp,32
	lw	a3,524(a5)
	lw	a4,488(a5)
	li	a2,50
	snez	a3,a3
	sw	a3,524(a5)
	mv	s2,a0
	bge	a4,a2,.L1477
	mv	a4,a2
.L1477:
	li	a3,100
	ble	a4,a3,.L1478
	mv	a4,a3
.L1478:
	li	a3,4096
	sw	a4,488(a5)
	add	a4,s2,a3
	lw	a5,492(a4)
	bne	a5,zero,.L1479
	li	a5,1
.L1479:
	li	a3,100
	bleu	a5,a3,.L1480
	mv	a5,a3
.L1480:
	li	a3,4096
	sw	a5,492(a4)
	add	a3,s2,a3
	lw	a5,500(a3)
	li	a4,5
	bge	a5,a4,.L1481
	mv	a5,a4
.L1481:
	li	a4,100
	ble	a5,a4,.L1482
	mv	a5,a4
.L1482:
	li	a4,4096
	sw	a5,500(a3)
	add	a4,s2,a4
	lw	a3,-1344(a4)
	lw	a5,504(a4)
	bgeu	a5,a3,.L1483
	mv	a5,a3
.L1483:
	li	a3,4096
	add	a3,s2,a3
	lw	a3,-1348(a3)
	bleu	a5,a3,.L1484
	mv	a5,a3
.L1484:
	li	a3,4096
	sw	a5,504(a4)
	add	a4,s2,a3
	lw	a3,512(a4)
	li	a5,4
	bleu	a3,a5,.L1485
	mv	a3,a5
.L1485:
	li	a5,4096
	sw	a3,512(a4)
	add	a5,s2,a5
	lw	a3,516(a5)
	li	a4,100
	bleu	a3,a4,.L1486
	mv	a3,a4
.L1486:
	li	a4,4096
	sw	a3,516(a5)
	add	a5,s2,a4
	lw	s4,544(a5)
	lw	s3,.LC28
	mv	a0,s4
	mv	a1,s3
	call	__gtsf2
	mv	s1,s3
	bgt	a0,zero,.L1487
	lw	s1,.LC83
	mv	a0,s4
	mv	a1,s1
	call	__ltsf2
	blt	a0,zero,.L1487
	mv	s1,s4
.L1487:
	li	a5,4096
	add	a5,s2,a5
	lw	s4,548(a5)
	sw	s1,544(a5)
	mv	a1,s3
	mv	a0,s4
	call	__gtsf2
	mv	s1,s3
	bgt	a0,zero,.L1491
	lw	s1,.LC83
	mv	a0,s4
	mv	a1,s1
	call	__ltsf2
	blt	a0,zero,.L1491
	mv	s1,s4
.L1491:
	li	a5,4096
	add	a5,s2,a5
	lw	s4,552(a5)
	sw	s1,548(a5)
	mv	a1,s3
	mv	a0,s4
	call	__gtsf2
	mv	s1,s3
	bgt	a0,zero,.L1495
	lw	s1,.LC83
	mv	a0,s4
	mv	a1,s1
	call	__ltsf2
	blt	a0,zero,.L1495
	mv	s1,s4
.L1495:
	li	a5,4096
	add	a5,s2,a5
	lw	s4,556(a5)
	sw	s1,552(a5)
	mv	a1,s3
	mv	a0,s4
	call	__gtsf2
	mv	s1,s3
	bgt	a0,zero,.L1499
	lw	s1,.LC83
	mv	a0,s4
	mv	a1,s1
	call	__ltsf2
	blt	a0,zero,.L1499
	mv	s1,s4
.L1499:
	li	a5,4096
	add	a5,s2,a5
	lw	s4,560(a5)
	sw	s1,556(a5)
	mv	a1,s3
	mv	a0,s4
	call	__gtsf2
	bgt	a0,zero,.L1503
	lw	s1,.LC83
	mv	a0,s4
	mv	a1,s1
	call	__ltsf2
	mv	s3,s1
	blt	a0,zero,.L1503
	mv	s3,s4
.L1503:
	li	a5,4096
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	s2,s2,a5
	sw	s3,560(s2)
	li	a5,2
	bleu	a4,a5,.L1524
.L1476:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1524:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-405
	lla	a3,.LANCHOR0+996
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a6,516(s2)
	lw	a5,512(s2)
	lw	a4,504(s2)
	lw	a3,500(s2)
	lw	a2,492(s2)
	lw	a1,488(s2)
	lla	a0,.LC147
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1476
	.size	clipAvbrParam, .-clipAvbrParam
	.section	.rodata.str1.4
	.align	2
.LC148:
	.string	"cvbr param: %d, %d, %d, %d, %d, %d"
	.text
	.align	1
	.globl	clipCvbrParam
	.type	clipCvbrParam, @function
clipCvbrParam:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	add	a5,a0,a5
	addi	s0,sp,16
	lw	a2,600(a5)
	lw	a4,604(a5)
	li	a3,106496
	snez	a2,a2
	sw	a2,600(a5)
	addi	a3,a3,-1639
	mv	s1,a0
	bgeu	a4,a3,.L1526
	mv	a4,a3
.L1526:
	li	a3,104857600
	bleu	a4,a3,.L1527
	mv	a4,a3
.L1527:
	li	a3,4096
	sw	a4,604(a5)
	add	a3,s1,a3
	lw	a5,608(a3)
	bne	a5,zero,.L1528
	li	a5,1
.L1528:
	li	a4,120
	bleu	a5,a4,.L1529
	mv	a5,a4
.L1529:
	li	a4,4096
	sw	a5,608(a3)
	add	a4,s1,a4
	lw	a5,612(a4)
	bne	a5,zero,.L1530
	li	a5,1
.L1530:
	li	a3,1440
	bleu	a5,a3,.L1531
	mv	a5,a3
.L1531:
	li	a3,4096
	sw	a5,612(a4)
	add	a5,s1,a3
	lw	a4,616(a5)
	li	a5,106496
	addi	a5,a5,-1639
	bgeu	a4,a5,.L1532
	mv	a4,a5
.L1532:
	li	a5,104857600
	bleu	a4,a5,.L1533
	mv	a4,a5
.L1533:
	li	a3,4096
	add	a3,s1,a3
	lw	a5,620(a3)
	li	a2,106496
	sw	a4,616(a3)
	addi	a2,a2,-1639
	bgeu	a5,a2,.L1534
	mv	a5,a2
.L1534:
	bleu	a5,a4,.L1535
	mv	a5,a4
.L1535:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	a5,620(a3)
	li	a5,2
	bleu	a4,a5,.L1538
.L1525:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1538:
	sw	s2,0(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-383
	lla	a3,.LANCHOR0+1012
	lla	a2,.LC31
	li	s2,4096
	lla	a0,.LC32
	call	_printk
	add	s1,s1,s2
	lw	a6,620(s1)
	lw	a5,616(s1)
	lw	a4,612(s1)
	lw	a3,608(s1)
	lw	a2,604(s1)
	lw	a1,600(s1)
	lla	a0,.LC148
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s2,0(sp)
	j	.L1525
	.size	clipCvbrParam, .-clipCvbrParam
	.align	1
	.globl	SetCvbrDefalutParam
	.type	SetCvbrDefalutParam, @function
SetCvbrDefalutParam:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	li	s2,4096
	add	s2,a0,s2
	sw	zero,600(s2)
	lw	s3,40(a0)
	mv	s1,a0
	mv	a0,s3
	call	__floatsisf
	lw	a1,.LC149
	call	__mulsf3
	call	__fixsfsi
	sw	a0,604(s2)
	lw	a3,44(s1)
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,a3,a5
	lw	a4,36(s1)
	srai	a3,a3,31
	srai	a5,a5,6
	sub	a5,a5,a3
	div	a5,a4,a5
	bgt	a5,zero,.L1540
	li	a5,1
.L1540:
	li	a4,120
	ble	a5,a4,.L1541
	mv	a5,a4
.L1541:
	li	s2,4096
	slli	a4,a5,2
	add	s2,s1,s2
	sw	a4,612(s2)
	sw	a5,608(s2)
	sw	s3,616(s2)
	mv	a0,s3
	call	__floatsidf
	lla	a5,.LC150
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	lla	a5,.LC151
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	call	__fixdfsi
	sw	a0,620(s2)
	mv	a0,s1
	call	clipCvbrParam
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.size	SetCvbrDefalutParam, .-SetCvbrDefalutParam
	.align	1
	.globl	clipCbrParam
	.type	clipCbrParam, @function
clipCbrParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,12(a0)
	lw	a2,16(a0)
	snez	a5,a5
	sw	a5,12(a0)
	li	a5,2
	bleu	a2,a5,.L1544
	mv	a2,a5
.L1544:
	lw	a4,0(a0)
	lw	a5,4(a0)
	lw	a3,8(a0)
	snez	a4,a4
	snez	a5,a5
	sw	a5,4(a0)
	sw	a2,16(a0)
	sw	a4,0(a0)
	li	a5,3
	bleu	a3,a5,.L1545
	mv	a3,a5
.L1545:
	lw	a4,72(a0)
	li	a5,-8192
	sw	a3,8(a0)
	addi	a5,a5,-1808
	bge	a4,a5,.L1546
	mv	a4,a5
.L1546:
	li	a5,5001216
	addi	a5,a5,-1216
	ble	a4,a5,.L1547
	mv	a4,a5
.L1547:
	lw	a5,80(a0)
	li	a3,-8192
	sw	a4,72(a0)
	addi	a4,a3,-1808
	bge	a5,a4,.L1548
	mv	a5,a4
.L1548:
	li	a4,5001216
	addi	a4,a4,-1216
	ble	a5,a4,.L1549
	mv	a5,a4
.L1549:
	lw	a4,76(a0)
	li	a3,-8192
	sw	a5,80(a0)
	addi	a5,a3,-1808
	bge	a4,a5,.L1550
	mv	a4,a5
.L1550:
	li	a5,5001216
	addi	a5,a5,-1216
	ble	a4,a5,.L1551
	mv	a4,a5
.L1551:
	lw	a5,84(a0)
	li	a3,-8192
	sw	a4,76(a0)
	addi	a4,a3,-1808
	bge	a5,a4,.L1552
	mv	a5,a4
.L1552:
	li	a4,5001216
	addi	a4,a4,-1216
	ble	a5,a4,.L1553
	mv	a5,a4
.L1553:
	lw	a4,88(a0)
	li	a3,-8192
	sw	a5,84(a0)
	addi	a5,a3,-1808
	bge	a4,a5,.L1554
	mv	a4,a5
.L1554:
	li	a5,5001216
	addi	a5,a5,-1216
	ble	a4,a5,.L1555
	mv	a4,a5
.L1555:
	lw	a5,96(a0)
	li	a3,-8192
	sw	a4,88(a0)
	addi	a4,a3,-1808
	bge	a5,a4,.L1556
	mv	a5,a4
.L1556:
	li	a4,5001216
	addi	a4,a4,-1216
	ble	a5,a4,.L1557
	mv	a5,a4
.L1557:
	lw	a4,92(a0)
	li	a3,-8192
	sw	a5,96(a0)
	addi	a5,a3,-1808
	bge	a4,a5,.L1558
	mv	a4,a5
.L1558:
	li	a5,5001216
	addi	a5,a5,-1216
	ble	a4,a5,.L1559
	mv	a4,a5
.L1559:
	lw	a5,100(a0)
	li	a3,-8192
	sw	a4,92(a0)
	addi	a4,a3,-1808
	bge	a5,a4,.L1560
	mv	a5,a4
.L1560:
	li	a4,5001216
	addi	a4,a4,-1216
	ble	a5,a4,.L1561
	mv	a5,a4
.L1561:
	lw	a4,20(a0)
	sw	a5,100(a0)
	li	a5,6
	bleu	a4,a5,.L1562
	mv	a4,a5
.L1562:
	lw	a5,24(a0)
	sw	a4,20(a0)
	li	a4,6
	bleu	a5,a4,.L1563
	mv	a5,a4
.L1563:
	lw	a4,28(a0)
	sw	a5,24(a0)
	li	a5,6
	bleu	a4,a5,.L1564
	mv	a4,a5
.L1564:
	lw	a5,32(a0)
	sw	a4,28(a0)
	li	a4,6
	bleu	a5,a4,.L1565
	mv	a5,a4
.L1565:
	lw	a4,36(a0)
	sw	a5,32(a0)
	li	a5,499
	bleu	a4,a5,.L1566
	mv	a4,a5
.L1566:
	lw	a5,40(a0)
	sw	a4,36(a0)
	addi	a4,a4,1
	bgeu	a5,a4,.L1567
	mv	a5,a4
.L1567:
	li	a4,500
	bleu	a5,a4,.L1568
	mv	a5,a4
.L1568:
	lw	a4,44(a0)
	sw	a5,40(a0)
	li	a5,499
	bleu	a4,a5,.L1569
	mv	a4,a5
.L1569:
	lw	a5,48(a0)
	sw	a4,44(a0)
	addi	a4,a4,1
	bgeu	a5,a4,.L1570
	mv	a5,a4
.L1570:
	li	a4,500
	bleu	a5,a4,.L1571
	mv	a5,a4
.L1571:
	lw	a4,52(a0)
	sw	a5,48(a0)
	li	a5,19
	bleu	a4,a5,.L1572
	mv	a4,a5
.L1572:
	lw	a5,56(a0)
	sw	a4,52(a0)
	addi	a4,a4,1
	bgeu	a5,a4,.L1573
	mv	a5,a4
.L1573:
	li	a4,20
	bleu	a5,a4,.L1574
	mv	a5,a4
.L1574:
	lw	a4,60(a0)
	sw	a5,56(a0)
	li	a5,19
	bleu	a4,a5,.L1575
	mv	a4,a5
.L1575:
	lw	a5,64(a0)
	sw	a4,60(a0)
	addi	a4,a4,1
	bgeu	a5,a4,.L1576
	mv	a5,a4
.L1576:
	li	a4,20
	bleu	a5,a4,.L1577
	mv	a5,a4
.L1577:
	lw	a4,104(a0)
	li	a3,-8192
	sw	a5,64(a0)
	addi	a5,a3,-1808
	bge	a4,a5,.L1578
	mv	a4,a5
.L1578:
	li	a5,5001216
	addi	a5,a5,-1216
	ble	a4,a5,.L1579
	mv	a4,a5
.L1579:
	lw	a5,108(a0)
	li	a3,-8192
	sw	a4,104(a0)
	addi	a4,a3,-1808
	bge	a5,a4,.L1580
	mv	a5,a4
.L1580:
	li	a4,5001216
	addi	a4,a4,-1216
	ble	a5,a4,.L1581
	mv	a5,a4
.L1581:
	lw	a4,112(a0)
	li	a3,-8192
	sw	a5,108(a0)
	addi	a5,a3,-1808
	bge	a4,a5,.L1582
	mv	a4,a5
.L1582:
	li	a5,5001216
	addi	a5,a5,-1216
	ble	a4,a5,.L1583
	mv	a4,a5
.L1583:
	lw	a5,116(a0)
	li	a3,-8192
	sw	a4,112(a0)
	addi	a4,a3,-1808
	bge	a5,a4,.L1584
	mv	a5,a4
.L1584:
	li	a4,5001216
	addi	a4,a4,-1216
	ble	a5,a4,.L1585
	mv	a5,a4
.L1585:
	lw	a4,120(a0)
	li	a3,-8192
	sw	a5,116(a0)
	addi	a5,a3,-1808
	bge	a4,a5,.L1586
	mv	a4,a5
.L1586:
	li	a5,5001216
	addi	a5,a5,-1216
	ble	a4,a5,.L1587
	mv	a4,a5
.L1587:
	lw	a5,124(a0)
	li	a3,-8192
	sw	a4,120(a0)
	addi	a4,a3,-1808
	bge	a5,a4,.L1588
	mv	a5,a4
.L1588:
	li	a4,5001216
	addi	a4,a4,-1216
	ble	a5,a4,.L1589
	mv	a5,a4
.L1589:
	lw	a4,128(a0)
	li	a3,-8192
	sw	a5,124(a0)
	addi	a5,a3,-1808
	bge	a4,a5,.L1590
	mv	a4,a5
.L1590:
	li	a5,5001216
	addi	a5,a5,-1216
	ble	a4,a5,.L1591
	mv	a4,a5
.L1591:
	lw	a5,132(a0)
	li	a3,-8192
	sw	a4,128(a0)
	addi	a4,a3,-1808
	bge	a5,a4,.L1592
	mv	a5,a4
.L1592:
	li	a4,5001216
	addi	a4,a4,-1216
	ble	a5,a4,.L1593
	mv	a5,a4
.L1593:
	sw	a5,132(a0)
	bne	a1,zero,.L1543
	li	a5,1
	sw	zero,0(a0)
	sw	zero,4(a0)
	sw	zero,16(a0)
	sw	a5,12(a0)
.L1543:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	clipCbrParam, .-clipCbrParam
	.align	1
	.globl	SetCbrDefalutAdvanceParam
	.type	SetCbrDefalutAdvanceParam, @function
SetCbrDefalutAdvanceParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a2,4096
	add	a5,a0,a2
	li	t1,1400
	li	a7,750
	li	a6,300
	li	a3,499712
	li	a4,6
	li	t5,317
	li	t4,1000
	addi	a3,a3,288
	li	t3,2
	sw	t1,832(a5)
	sw	a7,836(a5)
	li	t1,5
	li	a7,200
	sw	a6,880(a5)
	li	a1,2000
	li	a6,4
	li	s1,-1000
	li	t2,-300
	li	t0,1
	li	t6,1040
	sw	a1,884(a5)
	sw	s1,888(a5)
	li	a1,15
	sw	zero,764(a5)
	sw	zero,772(a5)
	sw	t2,892(a5)
	sw	t0,760(a5)
	sh	t6,828(a5)
	sw	t5,840(a5)
	sw	t5,844(a5)
	sw	t4,864(a5)
	sw	t4,872(a5)
	sw	a3,868(a5)
	sw	a3,876(a5)
	sw	t3,768(a5)
	sw	t3,776(a5)
	sw	a4,780(a5)
	sw	a4,784(a5)
	sw	a4,788(a5)
	sw	a4,792(a5)
	sw	t1,796(a5)
	sw	t1,804(a5)
	sw	a7,800(a5)
	sw	a7,808(a5)
	sw	a6,812(a5)
	sw	a6,820(a5)
	sw	a1,816(a5)
	sw	a1,824(a5)
	lw	a1,68(a0)
	addi	a0,a5,760
	call	clipCbrParam
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	SetCbrDefalutAdvanceParam, .-SetCbrDefalutAdvanceParam
	.align	1
	.globl	SetCvbrDefalutAdvanceParam
	.type	SetCvbrDefalutAdvanceParam, @function
SetCvbrDefalutAdvanceParam:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	li	a4,4096
	add	a4,a0,a4
	mv	s1,a0
	li	a3,1
	li	a5,2
	li	a1,865
	li	a2,256
	lw	a0,8(a0)
	lw	s4,12(s1)
	lw	s3,40(s1)
	sw	a5,400(a4)
	sb	a5,290(a4)
	sb	zero,66(a4)
	sh	a1,62(a4)
	sh	a2,64(a4)
	sb	a3,61(a4)
	sb	a3,406(a4)
	sb	a3,292(a4)
	sb	a3,288(a4)
	lw	a1,44(s1)
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,a1,a5
	lw	a2,36(s1)
	srai	a1,a1,31
	li	s2,4096
	addi	s2,s2,624
	add	s2,s1,s2
	srai	a5,a5,6
	sub	a5,a5,a1
	div	a2,a2,a5
	bgt	a2,zero,.L1599
	mv	a2,a3
.L1599:
	li	a5,10
	ble	a2,a5,.L1600
	mv	a2,a5
.L1600:
	li	a3,798720
	addi	a3,a3,1279
	sgt	a3,s3,a3
	li	a5,4096
	neg	a3,a3
	mv	a6,a5
	andi	a3,a3,-3
	li	a7,8192
	sb	a2,289(a4)
	add	a5,s1,a5
	addi	a4,a6,-896
	li	a1,499712
	addi	a3,a3,3
	addi	a7,a7,-1438
	li	t1,1786
	li	a6,150
	addi	a2,a1,288
	sw	a3,480(a5)
	sw	a7,696(a5)
	li	t3,1000
	sw	t1,704(a5)
	sw	a4,700(a5)
	li	t1,1
	li	a4,6
	li	a7,2
	sw	a6,744(a5)
	li	a1,200
	li	a6,5
	li	a3,15
	li	t2,-1367
	li	t0,2000
	li	t6,-2000
	li	t5,-300
	li	t4,1040
	sw	zero,628(a5)
	sw	t2,708(a5)
	sw	t0,748(a5)
	sw	t6,752(a5)
	sw	t5,756(a5)
	sh	t4,692(a5)
	sw	t3,728(a5)
	sw	t3,736(a5)
	sw	a2,732(a5)
	sw	a2,740(a5)
	sw	t1,624(a5)
	sw	t1,636(a5)
	sw	a7,632(a5)
	sw	a7,640(a5)
	sw	a4,644(a5)
	sw	a4,648(a5)
	sw	a4,652(a5)
	sw	a4,656(a5)
	sw	a4,676(a5)
	sw	a4,684(a5)
	sw	a6,660(a5)
	sw	a6,668(a5)
	sw	a1,664(a5)
	sw	a1,672(a5)
	sw	a3,680(a5)
	sw	a3,688(a5)
	lw	a5,212(s1)
	bne	a5,zero,.L1602
	sw	s5,4(sp)
	call	__floatunsisf
	mv	a1,a0
	lw	a0,.LC152
	call	__divsf3
	mv	a5,a0
	mv	a0,s4
	mv	s4,a5
	call	__floatunsisf
	mv	a1,a0
	lw	a0,.LC153
	call	__divsf3
	mv	a1,a0
	mv	a0,s4
	call	__mulsf3
	lw	s4,.LC83
	mv	s5,a0
	mv	a1,s4
	call	__ltsf2
	blt	a0,zero,.L1604
	mv	s4,s5
.L1604:
	mv	a0,s3
	call	__floatsisf
	mv	a1,a0
	mv	a0,s4
	call	__mulsf3
	lw	a1,.LC154
	call	__gtsf2
	ble	a0,zero,.L1613
	lw	s5,4(sp)
.L1602:
	lw	a1,68(s1)
	mv	a0,s2
	call	clipCbrParam
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L1614
.L1598:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1613:
	li	a5,2998272
	addi	a5,a5,1728
	ble	s3,a5,.L1606
	li	a5,4096
	add	a5,s1,a5
	li	a4,8
	sw	a4,684(a5)
	sw	a4,676(a5)
	lw	s5,4(sp)
	j	.L1602
.L1606:
	li	a5,4096
	add	a5,s1,a5
	li	a4,10
	sw	a4,684(a5)
	sw	a4,676(a5)
	lw	s5,4(sp)
	j	.L1602
.L1614:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-701
	lla	a3,.LANCHOR0+1028
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,40(s1)
	lla	a0,.LC146
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1598
	.size	SetCvbrDefalutAdvanceParam, .-SetCvbrDefalutAdvanceParam
	.section	.rodata.str1.4
	.align	2
.LC155:
	.string	"iAvgMvx = %d, iAvgMvy = %d, fAvgMvFactor = %d, fMovingLevel = %d\n"
	.align	2
.LC156:
	.string	"FrameNum = %d, "
	.align	2
.LC157:
	.string	"mvLevelRatio[%d] = %d, "
	.align	2
.LC158:
	.string	"fMovingLevelM1 = %d, fMovingLevelM2 = %d\n"
	.align	2
.LC159:
	.string	"intraMbRatio = %d, movingLevel = %d\n"
	.align	2
.LC160:
	.string	"intra_mb_num = %d, intra_mb_rate = %d\n"
	.align	2
.LC161:
	.string	"skipMbRatio = %d\n"
	.text
	.align	1
	.globl	VbrOptFrameMovingLevelStat
	.type	VbrOptFrameMovingLevelStat, @function
VbrOptFrameMovingLevelStat:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s3,28(sp)
	sw	s8,8(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lbu	a5,20(a0)
	li	s8,2
	mv	s3,a0
	beq	a5,s8,.L1640
	sw	s1,36(sp)
	li	s1,4096
	add	s1,a0,s1
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s9,4(sp)
	lw	a5,-1232(s1)
	lw	a0,-1236(s1)
	li	a4,1
	sw	a4,-1264(s1)
	add	a0,a0,a5
	call	__floatsisf
	mv	s2,a0
	lw	a0,-268(s1)
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a1,-1228(s1)
	mv	s5,a0
	lw	a0,.LC24
	lw	s4,-1204(s1)
	call	__subsf3
	mv	s2,a0
	lw	a0,.LC24
	mv	a1,s4
	call	__subsf3
	mv	a1,a0
	mv	a0,s2
	call	__mulsf3
	mv	a1,s4
	call	__addsf3
	lw	s4,0(s7)
	mv	s6,a0
	bleu	s4,s8,.L1641
.L1618:
	li	a5,4096
	add	a5,s3,a5
	lw	a5,-304(a5)
	ble	a5,zero,.L1622
.L1630:
	li	s2,4096
	addi	s2,s2,-1228
	li	s8,4096
	add	s2,s3,s2
	add	s8,s3,s8
	li	s1,0
	li	s9,2
.L1621:
	bleu	s4,s9,.L1642
.L1620:
	lw	a5,-304(s8)
	addi	s1,s1,1
	addi	s2,s2,4
	bgt	a5,s1,.L1621
.L1619:
	li	a5,2
	bleu	s4,a5,.L1643
.L1622:
	li	s1,4096
	add	s1,s3,s1
	lw	s8,-1204(s1)
	lw	a0,.LC24
	lw	s9,-1196(s1)
	mv	a1,s8
	call	__subsf3
	mv	a1,s9
	call	__subsf3
	lw	a1,-1228(s1)
	mv	s2,a0
	lw	a0,.LC24
	call	__subsf3
	mv	a1,a0
	mv	a0,s2
	call	__mulsf3
	mv	a1,s8
	call	__addsf3
	mv	s2,a0
	lw	a0,.LC24
	mv	a1,s9
	call	__subsf3
	lw	a1,.LC83
	call	__mulsf3
	mv	a1,s2
	call	__addsf3
	mv	a5,a0
	lw	a0,-1080(s1)
	mv	s1,a5
	call	__floatunsisf
	lw	a1,.LC84
	call	__mulsf3
	mv	a1,s1
	call	__addsf3
	mv	a1,zero
	mv	s2,a0
	call	__ltsf2
	mv	a1,zero
	blt	a0,zero,.L1623
	lw	s1,.LC49
	mv	a0,s2
	mv	a1,s1
	call	__gtsf2
	mv	a1,s1
	ble	a0,zero,.L1644
.L1623:
	li	s1,4096
	add	s1,s3,s1
	sw	a1,-1200(s1)
	sw	a1,-1192(s1)
	li	s3,2
	bleu	s4,s3,.L1645
.L1639:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s9,4(sp)
	lw	s3,28(sp)
	lw	s8,8(sp)
	addi	sp,sp,48
	jr	ra
.L1640:
	li	a5,4096
	add	a5,a0,a5
	sw	zero,-1264(a5)
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s3,28(sp)
	lw	s8,8(sp)
	addi	sp,sp,48
	jr	ra
.L1644:
	mv	a1,s2
	j	.L1623
.L1641:
	lla	s9,CDC_LOG_LEVEL_NAME
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-227
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	mv	a0,s6
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s2,a0
	mv	a0,s5
	call	__mulsf3
	call	__fixsfsi
	lw	a2,-1232(s1)
	lw	a1,-1236(s1)
	mv	a3,a0
	mv	a4,s2
	lla	a0,.LC155
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s4,0(s7)
	bgtu	s4,s8,.L1618
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-225
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,24(s3)
	lla	a0,.LC156
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-304(s1)
	lw	s4,0(s7)
	bgt	a5,zero,.L1630
	j	.L1619
.L1643:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-221
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lla	a0,.LC35
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s4,0(s7)
	j	.L1622
.L1645:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,-209
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	mv	a0,s2
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC83
	mv	s2,a0
	mv	a0,s5
	call	__mulsf3
	mv	a1,s6
	call	__addsf3
	lw	a1,.LC33
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	mv	a2,s2
	lla	a0,.LC158
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s7)
	bgtu	a5,s3,.L1639
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,-208
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a0,-1200(s1)
	call	__fixsfsi
	lw	a1,.LC33
	mv	s2,a0
	lw	a0,-1204(s1)
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	mv	a2,s2
	lla	a0,.LC159
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s7)
	bgtu	a5,s3,.L1639
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,-207
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a0,-1040(s1)
	call	__fixsfsi
	lw	a1,-1084(s1)
	mv	a2,a0
	lla	a0,.LC160
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s7)
	bgtu	a5,s3,.L1639
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,-206
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a0,-1196(s1)
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC161
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1639
.L1642:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-222
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,0(s2)
	call	__mulsf3
	call	__fixsfsi
	mv	a2,a0
	mv	a1,s1
	lla	a0,.LC157
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s4,0(s7)
	j	.L1620
	.size	VbrOptFrameMovingLevelStat, .-VbrOptFrameMovingLevelStat
	.section	.rodata.str1.4
	.align	2
.LC162:
	.string	"bits = %d, vbvBufferBits = %d, totalR = %d, minBits = %d\n"
	.align	2
.LC163:
	.string	"curIAllocBits = %d, curPAllocBits = %d, Iratio = %d, Pratio = %d, vbvBufferBits = %d\n"
	.align	2
.LC164:
	.string	"cur_frm_idx = %d, periodInfoIdx = %d, PeriodFrameInfoList[%d] = %d\n"
	.align	2
.LC165:
	.string	"rcUpdateMovingLevel: movingLevel = %d\n"
	.align	2
.LC166:
	.string	"rcUpdateMovingLevel: avgMoveLevelRatio = %d\n"
	.align	2
.LC167:
	.string	"rcUpdateSliceQp: avgQpRatio = %d, avgQp: %d\n"
	.align	2
.LC168:
	.string	"LastFrameMoveLevel: %d\n"
	.align	2
.LC169:
	.string	"MoveToStaticFlag: %d\n"
	.align	2
.LC170:
	.string	"FrameMvLevelTh: [%d,%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC171:
	.string	"cur_frm_idx: %d, movingLevel: %d\n"
	.align	2
.LC172:
	.string	"CurFrameMoveLevel: %d, LastFrameMoveLevel: %d\n"
	.align	2
.LC173:
	.string	"ConstantLargeMoveNum: %d, ConstantLargeMoveNumTh: %d\n"
	.align	2
.LC174:
	.string	"curr_frm_idx = %d, maxInstantaneousBitRate = %d\n"
	.align	2
.LC175:
	.string	"max_instaneousBR  %d * SmallTarBrRatio %d = %d\n"
	.align	2
.LC176:
	.string	"uConstantLargeMoveNum: %d\n"
	.align	2
.LC177:
	.string	"frameMvLevel: %d, fStaticFrameLevelTh: %d\n"
	.align	2
.LC178:
	.string	"uConstantStaticNum: %d\n"
	.align	2
.LC179:
	.string	"%s: %s <%s:%u>: %3d,\n"
	.align	2
.LC180:
	.string	"%s: %s <%s:%u>: sliceType = %c,\n"
	.align	2
.LC181:
	.string	"%s: %s <%s:%u>: targetBits = %d,\n"
	.align	2
.LC182:
	.string	"%s: %s <%s:%u>: actBits = %d,\n"
	.align	2
.LC183:
	.string	"%s: %s <%s:%u>: fluctuation = %d,\n"
	.align	2
.LC184:
	.string	"%s: %s <%s:%u>: qp = %d\n\n"
	.text
	.align	1
	.globl	VbrOptUpdateInfo
	.type	VbrOptUpdateInfo, @function
VbrOptUpdateInfo:
	addi	sp,sp,-112
	li	a5,4096
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	ra,108(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	add	a5,a0,a5
	addi	s0,sp,112
	lw	a4,484(a5)
	lw	s3,-1852(a5)
	lw	s6,-1344(a5)
	lbu	s4,20(a0)
	mv	s1,a0
	bne	a4,zero,.L1647
	li	a5,32
	blt	s6,a5,.L1766
.L1649:
	li	a5,4096
	add	a5,s1,a5
	lw	s10,-1888(a5)
	lw	s7,-1884(a5)
	lw	a4,-1908(a5)
	lw	s2,1084(a5)
	add	s7,s10,s7
	addi	s7,s7,-1
	mul	s7,s7,a4
	lw	s5,-1348(a5)
	lw	a7,-2040(a5)
	li	s9,0
	slli	a6,s7,8
	beq	s2,zero,.L1651
	lbu	a3,290(a5)
	li	a4,2
	mv	s9,s2
	beq	a3,a4,.L1767
.L1651:
	li	a5,4096
	add	a5,s1,a5
	li	a4,2
	lw	a0,-1916(a5)
	beq	s4,a4,.L1768
	lw	a5,-1900(a5)
.L1654:
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	li	s8,4096
	lw	s11,0(s2)
	add	a0,a0,a5
	add	s8,s1,s8
	sw	a0,-1916(s8)
	li	a5,2
	bleu	s11,a5,.L1769
.L1655:
	sub	a0,a0,a7
	bge	a0,a6,.L1656
	mv	a0,a6
.L1656:
	li	a5,4096
	add	a5,s1,a5
	sw	a0,-1916(a5)
	beq	s9,zero,.L1657
	lbu	a4,290(a5)
	li	a5,2
	beq	a4,a5,.L1770
.L1657:
	call	__floatsisf
	mv	s8,a0
	mv	a0,s7
	call	__floatsisf
	mv	s9,a0
	mv	a0,s10
	call	__floatsisf
	mv	a1,s9
	call	__divsf3
	mv	a1,s8
	call	__mulsf3
	call	__fixsfsi
	mv	a5,a0
	li	s7,4096
	lw	a0,.LC24
	add	s7,s1,s7
	sw	a5,-1896(s7)
	mv	a1,s9
	call	__divsf3
	mv	a1,s8
	call	__mulsf3
	call	__fixsfsi
	sw	a0,-1892(s7)
	li	a5,2
	bleu	s11,a5,.L1771
.L1659:
	lbu	a3,20(s1)
	li	a5,4096
	add	a5,s1,a5
	li	s8,4096
	li	a4,2
	lw	a6,-2040(a5)
	addi	s8,s8,-1868
	beq	a3,a4,.L1772
	lw	a4,-1856(a5)
	lw	s10,-324(a5)
	lw	a7,-1832(a5)
	add	s8,s1,s8
	addi	s9,s8,36
	addi	s8,s8,32
.L1661:
	li	a3,4096
	add	a3,s1,a3
	lw	a1,-1848(a3)
	lw	a5,-1852(a3)
	lw	a2,-1864(a3)
	slli	a0,a1,1
	sw	a6,12(a5)
	add	a0,a0,a1
	lw	t1,-1264(a3)
	slli	a1,a7,1
	add	a1,a1,a7
	slli	a0,a0,3
	slli	a1,a1,3
	add	a2,a2,a0
	add	a4,a4,a1
	beq	t1,zero,.L1735
	lw	a1,-1200(a3)
.L1662:
	li	a3,1
	sw	a1,20(a5)
	sw	a3,0(a5)
	sw	a6,12(a4)
	lw	a3,8(a5)
	li	s7,4096
	add	s7,s1,s7
	sw	a3,8(a4)
	lw	a3,0(a5)
	sw	a3,0(a4)
	lw	a3,4(a5)
	sw	a3,4(a4)
	lw	a3,20(a5)
	sw	a3,20(a4)
	lw	a4,12(a2)
	sw	a4,16(a2)
	lw	a0,12(a5)
	sw	a0,12(a2)
	lw	s11,8(a5)
	sub	a0,a0,s11
	call	__floatsisf
	mv	a5,a0
	mv	a0,s11
	mv	s11,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s11
	call	__divsf3
	sw	a0,980(s7)
	lw	a3,0(s9)
	li	s11,2
	addi	a4,a3,1
	slt	a5,a4,s10
	neg	a5,a5
	sw	a3,0(s8)
	and	a4,a4,a5
	sw	a4,0(s9)
	lw	a5,-1828(s7)
	lw	a4,0(s2)
	addi	a5,a5,1
	sw	a5,-1828(s7)
	bleu	a4,s11,.L1773
	lw	s10,-244(s7)
	lw	a0,.LC24
	lw	s8,-1852(s7)
	mv	a1,s10
	call	__subsf3
	lw	a1,20(s8)
	call	__mulsf3
	lw	a1,-1876(s7)
	mv	s9,a0
	mv	a0,s10
	call	__mulsf3
	mv	a1,a0
	mv	a0,s9
	call	__addsf3
	sw	a0,-1876(s7)
.L1665:
	li	a4,4096
	add	a4,s1,a4
	lw	a5,-264(a4)
	lw	a1,-1880(a4)
	lw	a2,4(s8)
	li	a3,16
	sub	a3,a3,a5
	mul	a5,a5,a1
	mul	a3,a3,a2
	addi	a5,a5,8
	add	a5,a5,a3
	srli	a5,a5,4
	sw	a5,-1880(a4)
.L1667:
	mv	a0,s1
	call	CalcInstantaneousBitrate
	lw	s8,24(s1)
	bne	s8,zero,.L1668
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-560(a5)
	sw	zero,-552(a5)
	sw	zero,-544(a5)
	sw	zero,-528(a5)
	sw	zero,-556(a5)
	sw	zero,-532(a5)
	sw	zero,-520(a5)
.L1668:
	lbu	s10,20(s1)
	li	a5,2
	bne	s10,a5,.L1669
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-524(a5)
.L1669:
	li	s7,4096
	add	s7,s1,s7
	lw	a5,-368(s7)
	lw	s9,0(s2)
	addi	a5,a5,-1
	bltu	s8,a5,.L1670
	lw	a5,-360(s7)
	bne	a5,zero,.L1774
.L1670:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,948(a5)
	li	a2,3
	sw	a3,940(a5)
	lw	a4,32(s1)
	rem	a4,a4,s8
	bne	a4,a2,.L1705
	sw	a3,944(a5)
.L1705:
	li	s7,2
	bleu	s9,s7,.L1775
.L1733:
	li	a6,4096
	add	a6,s1,a6
	lw	a5,-336(a6)
	bne	a5,zero,.L1776
.L1732:
	li	a5,2
	lw	a4,4(s3)
	beq	s4,a5,.L1777
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-1928(a5)
	lw	a4,12(s3)
	sw	a4,-1936(a5)
.L1718:
	li	a5,4096
	add	a5,s1,a5
	lw	a2,20(s3)
	lw	a3,-372(a5)
	li	a4,1601536
	sw	a2,-428(a5)
	addi	a4,a4,-1537
	bgtu	a3,a4,.L1646
	lw	a4,484(a5)
	li	a5,1
	bleu	a4,a5,.L1778
.L1646:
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
.L1735:
	lw	a1,.LC58
	j	.L1662
.L1647:
	li	a5,1
	bne	a4,a5,.L1649
	li	a5,30
	bge	s6,a5,.L1649
.L1766:
	mv	s6,a5
	j	.L1649
.L1774:
	lw	a1,-16(s7)
	lw	a0,-1200(s7)
	call	__gtsf2
	bgt	a0,zero,.L1779
.L1762:
	li	s11,0
.L1671:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-348(a5)
	sw	s11,-560(a5)
	bne	a3,zero,.L1780
.L1675:
	li	s7,4096
	add	s7,s1,s7
	lw	a1,-12(s7)
	lw	a0,-1192(s7)
	sw	s11,-556(s7)
	call	__ltsf2
	bge	a0,zero,.L1763
	lw	a5,-552(s7)
	lw	a4,36(s7)
	addi	a5,a5,1
	sw	a5,-552(s7)
	bleu	a5,a4,.L1781
	li	a5,1
	sw	zero,-552(s7)
	sw	a5,-528(s7)
.L1704:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-524(a5)
	addi	a4,a4,1
	sw	a4,-524(a5)
	j	.L1670
.L1778:
	bgt	s5,s6,.L1782
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1344(a5)
	mv	a4,a5
	bgt	a5,s5,.L1783
.L1721:
	mv	a0,a5
	blt	a5,s5,.L1784
.L1722:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-1336(a5)
	mv	a5,a3
	bgt	a3,s5,.L1785
.L1723:
	mv	a1,a3
	blt	a3,s5,.L1786
.L1724:
	lbu	a2,20(s1)
	li	a3,4096
	add	a3,s1,a3
	li	t1,2
	lw	a7,-1324(a3)
	lw	a6,-1320(a3)
	beq	a2,t1,.L1787
.L1725:
	bne	a2,zero,.L1726
	lw	a2,-2040(a3)
	lw	a3,-972(a3)
	bleu	a2,a3,.L1726
	lw	a3,4(s3)
	bgt	a3,a6,.L1788
.L1726:
	li	a2,4096
	add	a2,s1,a2
	lw	t1,36(a2)
	lw	a3,36(s1)
	lw	a2,-524(a2)
	divu	a3,a3,t1
	srli	a3,a3,1
	bleu	a2,a3,.L1727
	addi	a7,a7,1
	addi	a6,a6,1
.L1727:
	li	a3,4096
	add	a3,s1,a3
	bge	a4,a7,.L1728
	mv	a4,a7
.L1728:
	ble	a4,a0,.L1729
	mv	a4,a0
.L1729:
	sw	a4,-1324(a3)
	li	a4,4096
	add	a4,s1,a4
	bge	a5,a6,.L1730
	mv	a5,a6
.L1730:
	ble	a5,a1,.L1731
	mv	a5,a1
.L1731:
	sw	a5,-1320(a4)
	j	.L1646
.L1777:
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-1940(a5)
	lw	a4,12(s3)
	sw	a4,-1948(a5)
	j	.L1718
.L1772:
	add	s8,s1,s8
	addi	s9,s8,28
	lw	a4,-1860(a5)
	lw	s10,-328(a5)
	lw	a7,-1840(a5)
	addi	s8,s8,24
	j	.L1661
.L1768:
	lw	a5,-1904(a5)
	j	.L1654
.L1776:
	lw	a5,0(s2)
	li	s7,3
	bgtu	a5,s7,.L1732
	lw	a5,-1828(a6)
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,12(s8)
	addi	a5,a5,-1
	li	a4,184
	lla	a3,.LANCHOR0+1200
	lla	a2,.LC31
	lla	a0,.LC179
	lw	s9,-1852(a6)
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s7,.L1732
	lbu	a4,20(s1)
	li	a5,2
	lw	a1,12(s8)
	bne	a4,a5,.L1738
	li	a5,73
.L1713:
	li	a4,185
	lla	a3,.LANCHOR0+1200
	lla	a2,.LC31
	lla	a0,.LC180
	call	_printk
	lw	a5,0(s2)
	li	s7,3
	bgtu	a5,s7,.L1732
	lw	a5,8(s9)
	lw	a1,12(s8)
	li	a4,186
	lla	a3,.LANCHOR0+1200
	lla	a2,.LC31
	lla	a0,.LC181
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s7,.L1732
	lw	a5,12(s9)
	lw	a1,12(s8)
	li	a4,187
	lla	a3,.LANCHOR0+1200
	lla	a2,.LC31
	lla	a0,.LC182
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s7,.L1732
	lw	s11,8(s9)
	lw	a0,12(s9)
	sub	a0,a0,s11
	call	__floatsisf
	mv	s10,a0
	mv	a0,s11
	call	__floatsisf
	mv	a1,a0
	mv	a0,s10
	call	__divsf3
	call	__fixsfsi
	li	a5,100
	mul	a5,a0,a5
	lw	a1,12(s8)
	li	a4,188
	lla	a3,.LANCHOR0+1200
	lla	a2,.LC31
	lla	a0,.LC183
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s7,.L1732
	lw	a5,4(s9)
	lw	a1,12(s8)
	li	a4,189
	lla	a3,.LANCHOR0+1200
	lla	a2,.LC31
	lla	a0,.LC184
	call	_printk
	j	.L1732
.L1770:
	ble	a0,s9,.L1658
	mv	a0,s9
.L1658:
	li	a5,4096
	add	a5,s1,a5
	sw	a0,-1916(a5)
	j	.L1657
.L1767:
	lw	a0,352(a5)
	sw	a6,-72(s0)
	sw	a7,-68(s0)
	call	__floatsisf
	lw	a1,.LC33
	call	__divsf3
	lw	a1,.LC24
	call	__addsf3
	mv	a5,a0
	mv	a0,s2
	mv	s2,a5
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s2
	call	__mulsf3
	call	__fixsfsi
	lw	a6,-72(s0)
	lw	a7,-68(s0)
	mv	s9,a0
	j	.L1651
.L1779:
	lw	a1,940(s7)
	lw	a0,948(s7)
	call	__gtsf2
	ble	a0,zero,.L1762
	lw	a4,-560(s7)
	addi	s11,a4,1
	j	.L1671
.L1784:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-1336(a5)
	mv	a0,s5
	mv	a5,a3
	ble	a3,s5,.L1723
	j	.L1785
.L1783:
	mv	a4,s5
	mv	a0,a5
	bge	a5,s5,.L1722
	j	.L1784
.L1786:
	lbu	a2,20(s1)
	li	a3,4096
	add	a3,s1,a3
	li	t1,2
	lw	a7,-1324(a3)
	lw	a6,-1320(a3)
	mv	a1,s5
	bne	a2,t1,.L1725
	j	.L1787
.L1785:
	mv	a5,s5
	mv	a1,a3
	bge	a3,s5,.L1724
	j	.L1786
.L1782:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1344(a5)
	mv	s5,s6
	mv	a4,a5
	ble	a5,s5,.L1721
	j	.L1783
.L1787:
	lw	a2,-2040(a3)
	lw	a3,-976(a3)
	bleu	a2,a3,.L1726
	lw	a3,4(s3)
	ble	a3,a7,.L1726
	add	a3,a3,a7
	srai	a7,a3,1
	j	.L1726
.L1763:
	sw	zero,-552(s7)
	sw	zero,-528(s7)
	j	.L1670
.L1780:
	lw	a4,-1852(a5)
	sw	zero,-536(a5)
	sw	zero,-544(a5)
	li	a3,2
	sw	a4,-72(s0)
	beq	s10,a3,.L1789
	lw	a4,-72(s0)
	li	a5,4096
	addi	a5,a5,176
	lw	s8,20(a4)
	sw	a3,-68(s0)
	add	s10,s1,a5
	li	s7,0
.L1688:
	lw	a5,-68(s0)
	mv	a1,s8
	mv	a0,s8
	bgt	s7,a5,.L1678
.L1792:
	lw	a0,0(s10)
	call	__ltsf2
	mv	a1,s8
	bge	a0,zero,.L1681
	lw	a0,4(s10)
	call	__gtsf2
	li	a2,4096
	add	a2,s1,a2
	ble	a0,zero,.L1681
	lw	a2,32(a2)
	bleu	s11,a2,.L1681
.L1683:
	srai	a5,s7,1
	li	a4,4096
	addi	a5,a5,1
	add	a4,s1,a4
	sw	a5,-536(a4)
.L1687:
	li	s8,2
	bleu	s9,s8,.L1790
.L1690:
	li	a5,4096
	add	s8,s1,a5
	lw	a5,-72(s0)
	lw	a1,176(s8)
	lw	s11,-540(s8)
	lw	a0,20(a5)
	lw	s10,-536(s8)
	call	__ltsf2
	bge	a0,zero,.L1691
	beq	s11,zero,.L1693
	bne	s10,zero,.L1691
	slli	a4,s11,2
	add	a4,s1,a4
	li	a5,4096
	add	a5,a4,a5
	lw	a4,-508(a5)
	lw	a3,24(s1)
	lw	a2,156(a5)
	sub	a4,a3,a4
	bltu	a4,a2,.L1691
	sw	s11,-544(s8)
	sw	a3,-508(a5)
.L1693:
	li	s8,4096
	add	s8,s1,s8
	sw	s10,-540(s8)
	li	s10,2
	bleu	s9,s10,.L1791
.L1697:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-544(a5)
	lw	s11,-560(a5)
	lw	s8,24(s1)
	beq	a3,zero,.L1675
	sw	s8,-476(a5)
	j	.L1675
.L1681:
	lw	a5,-68(s0)
	addi	s7,s7,2
	addi	s10,s10,8
	mv	a1,s8
	mv	a0,s8
	ble	s7,a5,.L1792
.L1678:
	lw	a1,0(s10)
	call	__gtsf2
	mv	a1,s8
	ble	a0,zero,.L1684
	lw	a0,4(s10)
	call	__gtsf2
	bgt	a0,zero,.L1683
.L1684:
	li	a5,6
	beq	s7,a5,.L1687
	mv	s7,a5
	addi	s10,s10,8
	j	.L1688
.L1691:
	bgeu	s10,s11,.L1693
	mv	s10,s11
	j	.L1693
.L1788:
	add	a3,a3,a6
	srai	a6,a3,1
	j	.L1726
.L1781:
	lw	a4,-528(s7)
	li	a5,1
	bne	a4,a5,.L1670
	j	.L1704
.L1789:
	li	a0,4096
	addi	a0,a0,-504
	sw	zero,-540(a5)
	add	a0,s1,a0
	li	a2,16
	li	a1,0
	call	memset
	j	.L1675
.L1790:
	lla	s11,CDC_LOG_LEVEL_NAME
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,-1787
	lla	a3,.LANCHOR0+1156
	lla	a2,.LC31
	lla	a0,.LC32
	li	s10,4096
	call	_printk
	add	s10,s1,s10
	lw	a1,-540(s10)
	lla	a0,.LC168
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s9,0(s2)
	bgtu	s9,s8,.L1690
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,-1786
	lla	a3,.LANCHOR0+1156
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,-544(s10)
	lla	a0,.LC169
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s9,0(s2)
	bgtu	s9,s8,.L1690
	lw	a1,8(s11)
	li	a4,4096
	lla	a2,.LC31
	lla	a3,.LANCHOR0+1156
	addi	a4,a4,-1785
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,200(s10)
	call	__mulsf3
	call	__fixsfsi
	mv	a7,a0
	lw	a1,.LC33
	lw	a0,196(s10)
	sw	a7,-84(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s11,a0
	lw	a0,192(s10)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s9,a0
	lw	a0,188(s10)
	call	__mulsf3
	call	__fixsfsi
	mv	a4,a0
	lw	a1,.LC33
	lw	a0,184(s10)
	sw	a4,-80(s0)
	call	__mulsf3
	call	__fixsfsi
	mv	a3,a0
	lw	a1,.LC33
	lw	a0,180(s10)
	sw	a3,-76(s0)
	call	__mulsf3
	call	__fixsfsi
	mv	a2,a0
	lw	a1,.LC33
	lw	a0,176(s10)
	sw	a2,-68(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s8,a0
	lw	a0,204(s10)
	call	__mulsf3
	call	__fixsfsi
	lw	a7,-84(s0)
	lw	a4,-80(s0)
	lw	a3,-76(s0)
	lw	a2,-68(s0)
	mv	a5,s9
	mv	a6,s11
	mv	a1,s8
	sw	a0,0(sp)
	lla	a0,.LC170
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s9,0(s2)
	j	.L1690
.L1791:
	lla	s11,CDC_LOG_LEVEL_NAME
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,-1768
	lla	a3,.LANCHOR0+1156
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a5,-72(s0)
	lw	a1,.LC33
	lw	a0,20(a5)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,24(s1)
	mv	a2,a0
	lla	a0,.LC171
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s9,0(s2)
	bgtu	s9,s10,.L1697
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,-1766
	lla	a3,.LANCHOR0+1156
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,-540(s8)
	lw	a1,-536(s8)
	lla	a0,.LC172
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s9,0(s2)
	bgtu	s9,s10,.L1697
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,-1764
	lla	a3,.LANCHOR0+1156
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,32(s8)
	lw	a1,-560(s8)
	lla	a0,.LC173
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s9,0(s2)
	bgtu	s9,s10,.L1697
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,-1762
	lla	a3,.LANCHOR0+1156
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,-544(s8)
	lla	a0,.LC169
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s9,0(s2)
	j	.L1697
.L1738:
	li	a5,80
	j	.L1713
.L1769:
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	a6,-72(s0)
	sw	a7,-68(s0)
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1843
	lla	a3,.LANCHOR0+1084
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a6,-72(s0)
	lw	a7,-68(s0)
	lw	a2,-1916(s8)
	mv	a4,a6
	mv	a1,a7
	mv	a3,s7
	lla	a0,.LC162
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a0,-1916(s8)
	lw	s11,0(s2)
	lw	a6,-72(s0)
	lw	a7,-68(s0)
	j	.L1655
.L1771:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1829
	lla	a3,.LANCHOR0+1084
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a5,-1916(s7)
	lw	a3,-1888(s7)
	lw	a2,-1892(s7)
	lw	a1,-1896(s7)
	li	a4,1
	lla	a0,.LC163
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1659
.L1773:
	lla	s9,CDC_LOG_LEVEL_NAME
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-285
	lla	a3,.LANCHOR0+1096
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a5,-1848(s7)
	li	a7,24
	lw	a4,-1864(s7)
	mul	a7,a5,a7
	lw	a1,24(s1)
	addi	a3,a5,-1
	mv	a2,a3
	lla	a0,.LC164
	add	a4,a4,a7
	lw	a4,-12(a4)
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s10,-244(s7)
	lw	a4,0(s2)
	lw	a0,.LC24
	lw	s8,-1852(s7)
	mv	a1,s10
	sw	a4,-72(s0)
	call	__subsf3
	lw	a1,20(s8)
	call	__mulsf3
	lw	a1,-1876(s7)
	mv	a5,a0
	mv	a0,s10
	sw	a5,-68(s0)
	call	__mulsf3
	mv	a1,a0
	lw	a0,-68(s0)
	call	__addsf3
	lw	a4,-72(s0)
	sw	a0,-1876(s7)
	bgtu	a4,s11,.L1665
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-266
	lla	a3,.LANCHOR0+1120
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,20(s8)
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC165
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bleu	a5,s11,.L1666
	lw	s8,-1852(s7)
	j	.L1665
.L1775:
	lla	s9,CDC_LOG_LEVEL_NAME
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-1516
	lla	a3,.LANCHOR0+1180
	lla	a2,.LC31
	lla	a0,.LC32
	li	s8,4096
	call	_printk
	add	s8,s1,s8
	lw	a1,.LC33
	lw	a0,964(s8)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,24(s1)
	mv	a2,a0
	lla	a0,.LC174
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s7,.L1733
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-1514
	lla	a3,.LANCHOR0+1180
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a5,-1384(s8)
	lw	s10,216(s8)
	mv	a0,a5
	mv	a1,s10
	sw	a5,-68(s0)
	call	__mulsf3
	lw	a1,.LC33
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s11,a0
	mv	a0,s10
	call	__mulsf3
	call	__fixsfsi
	lw	a5,-68(s0)
	lw	a1,.LC33
	mv	s10,a0
	mv	a0,a5
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	mv	a3,s11
	mv	a2,s10
	lla	a0,.LC175
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s7,.L1733
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-1511
	lla	a3,.LANCHOR0+1180
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,-560(s8)
	lla	a0,.LC176
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s7,.L1733
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-1510
	lla	a3,.LANCHOR0+1180
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,-12(s8)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s10,a0
	lw	a0,-1192(s8)
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	mv	a2,s10
	lla	a0,.LC177
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s7,.L1733
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-1508
	lla	a3,.LANCHOR0+1180
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,-552(s8)
	lla	a0,.LC178
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s7,.L1733
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-1507
	lla	a3,.LANCHOR0+1180
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,948(s8)
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC135
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1733
.L1666:
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-265
	lla	a3,.LANCHOR0+1120
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	mv	a0,s10
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC166
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-1852(s7)
	lw	s8,-264(s7)
	lw	a4,-1880(s7)
	lw	a2,4(a5)
	li	a5,16
	mul	a4,s8,a4
	sub	a5,a5,s8
	lw	a3,0(s2)
	mul	a5,a5,a2
	addi	a4,a4,8
	add	a5,a5,a4
	srli	a5,a5,4
	sw	a5,-1880(s7)
	bgtu	a3,s11,.L1667
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-249
	lla	a3,.LANCHOR0+1140
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,-1880(s7)
	mv	a1,s8
	lla	a0,.LC167
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1667
	.size	VbrOptUpdateInfo, .-VbrOptUpdateInfo
	.align	1
	.globl	UpdatePSkipFrameVbrNode
	.type	UpdatePSkipFrameVbrNode, @function
UpdatePSkipFrameVbrNode:
	addi	sp,sp,-16
	sw	s1,4(sp)
	li	s1,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	add	s1,a0,s1
	addi	s0,sp,16
	lw	a3,-1848(s1)
	lw	a4,-1864(s1)
	lw	a2,-968(s1)
	slli	a5,a3,1
	add	a5,a5,a3
	slli	a5,a5,3
	add	a5,a4,a5
	sw	a2,12(a5)
	lw	a5,-1848(s1)
	lw	a4,-368(s1)
	lw	a3,-1828(s1)
	addi	a5,a5,1
	sltu	a4,a5,a4
	neg	a4,a4
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	and	a5,a5,a4
	addi	a4,a3,1
	sw	a5,-1848(s1)
	sw	a4,-1828(s1)
	li	a5,2
	bleu	a2,a5,.L1797
.L1793:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1797:
	sw	s2,0(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	mv	s2,a0
	addi	a4,a4,-113
	lla	a3,.LANCHOR0+1216
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a5,-1848(s1)
	li	a6,24
	lw	a4,-1864(s1)
	mul	a6,a5,a6
	lw	a1,24(s2)
	addi	a3,a5,-1
	mv	a2,a3
	lla	a0,.LC164
	add	a4,a4,a6
	lw	a4,-12(a4)
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s2,0(sp)
	j	.L1793
	.size	UpdatePSkipFrameVbrNode, .-UpdatePSkipFrameVbrNode
	.section	.rodata.str1.4
	.align	2
.LC187:
	.string	"%s: %s <%s:%u>: RcPriority level is error, will be forced change to VENC_RC_RPQ_BALANCE_Q\n"
	.align	2
.LC188:
	.string	"curFrameIdx: %d, RcPriority: %d, VbvFreshLevel: %d, VbvFreshSpeed: %d, VbvBitPoolRatio: %d%%, curVbvBit: %d, VbvBitPoolOri: %d"
	.text
	.align	1
	.globl	VbrOptRcVbvBitPoolUpdate
	.type	VbrOptRcVbvBitPoolUpdate, @function
VbrOptRcVbvBitPoolUpdate:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	lw	s3,.LC24
	li	s2,4096
	add	s2,a0,s2
	sw	s3,1116(s2)
	lw	a5,24(a0)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	s4,0(s5)
	mv	s1,a0
	bne	a5,zero,.L1799
	sw	s6,16(sp)
	sw	s7,12(sp)
	lw	a3,36(a0)
	lw	a4,-380(s2)
	lw	s7,-356(s2)
	mul	s6,a3,a4
	bne	s7,zero,.L1829
	lw	a4,480(s2)
	li	a5,3
	bleu	a4,a5,.L1802
	li	a5,5
	bleu	s4,a5,.L1830
.L1803:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,480(a5)
.L1804:
	slli	a5,a3,2
	add	a5,a5,a3
	slli	a5,a5,1
.L1807:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,484(a4)
	sw	s7,-640(a4)
	bne	a3,zero,.L1808
	li	a3,2
	srli	a5,a5,1
	sw	a3,-640(a4)
.L1809:
	mv	a4,s6
	bgtu	s6,a5,.L1810
	divu	a5,a5,s6
	mul	a4,a5,s6
.L1810:
	li	a5,4096
	add	a5,s1,a5
	sw	a4,1088(a5)
	lw	s6,16(sp)
	lw	s7,12(sp)
.L1811:
	lw	s2,.LC186
	mv	a0,s3
	mv	a1,s2
	call	__gtsf2
	mv	a1,s2
	ble	a0,zero,.L1831
.L1817:
	li	s2,4096
	add	s2,s1,s2
	sw	a1,1116(s2)
	li	a5,2
	bleu	s4,a5,.L1832
.L1798:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	addi	sp,sp,48
	jr	ra
.L1799:
	lw	a4,1088(s2)
	remu	a5,a5,a4
	beq	a5,zero,.L1812
.L1814:
	lw	s2,.LC24
	mv	s3,s2
.L1813:
	mv	a1,s2
	mv	a0,s3
	call	__ltsf2
	mv	a1,s2
	blt	a0,zero,.L1817
	mv	a1,s3
	j	.L1817
.L1812:
	lbu	a5,20(a0)
	li	a4,2
	bne	a5,a4,.L1814
	lw	a0,-1916(s2)
	lw	s3,1084(s2)
	bltu	a0,s3,.L1833
	lw	s5,-640(s2)
	li	a5,1
	bgtu	s5,a5,.L1814
	call	__floatsisf
	mv	s2,a0
	mv	a0,s3
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	mv	a1,a0
	bne	s5,zero,.L1824
	lw	s2,.LC60
	lw	a0,.LC185
.L1816:
	call	__mulsf3
	mv	a1,s2
	call	__addsf3
	mv	s3,a0
	j	.L1811
.L1829:
	li	a5,3
	sw	a5,480(s2)
.L1801:
	lw	s3,.LC24
	slli	a5,a3,2
	li	s7,2
	j	.L1807
.L1808:
	li	a2,1
	bne	a3,a2,.L1809
	srli	a5,a5,1
	sw	a3,-640(a4)
	j	.L1809
.L1833:
	sw	a5,-640(s2)
	j	.L1814
.L1831:
	lw	s2,.LC24
	j	.L1813
.L1824:
	lw	s2,.LC49
	mv	a0,s2
	j	.L1816
.L1802:
	beq	a4,zero,.L1804
	li	a5,1
	beq	a4,a5,.L1806
	li	a5,2
	bne	a4,a5,.L1801
.L1806:
	slli	a5,a3,2
	add	a5,a5,a3
	mv	s7,a4
	slli	a5,a5,1
	j	.L1807
.L1832:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-53
	lla	a3,.LANCHOR0+1240
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,1116(s2)
	lw	s4,1084(s2)
	lw	s3,-1916(s2)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,24(s1)
	lw	a4,1088(s2)
	lw	a3,-640(s2)
	lw	a2,480(s2)
	mv	a5,a0
	mv	a7,s4
	mv	a6,s3
	lla	a0,.LC188
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1798
.L1830:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	lla	a3,.LANCHOR0+1240
	addi	a4,a4,-92
	lla	a2,.LC31
	lla	a0,.LC187
	call	_printk
	lw	a3,36(s1)
	lw	s3,1116(s2)
	lw	s4,0(s5)
	j	.L1803
	.size	VbrOptRcVbvBitPoolUpdate, .-VbrOptRcVbvBitPoolUpdate
	.section	.rodata.str1.4
	.align	2
.LC189:
	.string	"vbvBufferBits = %d, fVbvBitPoolRatio(*100) = %d\n"
	.align	2
.LC190:
	.string	"onePeriodBits = %d, IPRatio = %d, fps = %d, avgMovingLevel = %d\n"
	.align	2
.LC191:
	.string	"intraPeriodNum = %d, curIAllocBits = %d, curPAllocBits = %d, avgQp = %d\n"
	.text
	.align	1
	.globl	VbrOptRcInitVbv
	.type	VbrOptRcInitVbv, @function
VbrOptRcInitVbv:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	sw	s11,28(sp)
	addi	s0,sp,80
	sw	s6,48(sp)
	lw	a4,44(a0)
	li	a3,274878464
	addi	a3,a3,-557
	mulh	s4,a4,a3
	mv	s1,a0
	lw	a0,40(a0)
	lw	s6,36(s1)
	srai	a5,a4,31
	sw	a4,-68(s0)
	srai	s4,s4,6
	sub	s4,s4,a5
	call	__floatsidf
	mv	s11,a0
	mv	a0,s6
	mv	s10,a1
	call	__floatsidf
	mv	s5,a0
	mv	a0,s4
	mv	s2,a1
	call	__floatsidf
	li	a5,4096
	add	a5,s1,a5
	lbu	a2,-960(a5)
	lw	s3,-384(a5)
	lw	s8,1084(a5)
	lw	a4,-68(s0)
	mv	s9,a0
	mv	s7,a1
	bne	a2,zero,.L1835
	mv	a2,s5
	mv	a3,s2
	mv	a0,s11
	mv	a1,s10
	call	__muldf3
	mv	a3,s7
	mv	a2,s9
	call	__divdf3
	call	__fixdfsi
	mv	s7,a0
.L1836:
	li	s2,4096
	add	s2,s1,s2
	lw	s5,-380(s2)
	mul	a0,s7,s5
	call	__floatunsisf
	lw	a1,1116(s2)
	call	__mulsf3
	call	__fixsfsi
	mv	s9,a0
	beq	s8,zero,.L1838
	lbu	a4,290(s2)
	li	a5,2
	beq	a4,a5,.L1856
.L1838:
	sw	s5,-1908(s2)
.L1855:
	sw	s9,-1916(s2)
.L1841:
	mul	s5,s6,s5
	li	a5,4096
	add	a5,s1,a5
	li	a4,6
	sw	s5,-1912(a5)
	lw	a5,252(s1)
	beq	a5,a4,.L1857
.L1843:
	mv	a0,s3
	call	__floatunsisf
	mv	s8,a0
	addi	s9,s3,-1
.L1844:
	li	s2,4096
	add	s2,s1,s2
	sw	s3,-1888(s2)
	sw	s6,-1884(s2)
	mv	a0,s7
	call	__floatsisf
	mv	s5,a0
	add	a0,s6,s9
	call	__floatunsisf
	mv	s6,a0
	mv	a1,s6
	mv	a0,s8
	call	__divsf3
	mv	a1,s5
	call	__mulsf3
	call	__fixsfsi
	mv	s3,a0
	lw	a0,.LC24
	mv	a1,s6
	sw	s3,-1904(s2)
	call	__divsf3
	mv	a1,s5
	call	__mulsf3
	call	__fixsfsi
	sw	a0,-1900(s2)
	sw	s3,-1896(s2)
	sw	a0,-1892(s2)
	lw	a5,24(s1)
	bne	a5,zero,.L1847
	lw	a3,-248(s2)
	lw	a4,-1352(s2)
	lw	a5,-1916(s2)
	sw	s3,-1872(s2)
	sw	a3,-1876(s2)
	sw	a4,-1880(s2)
	sw	a5,1084(s2)
.L1847:
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s3)
	li	s2,2
	bleu	a5,s2,.L1858
.L1834:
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
.L1835:
	lw	a2,48(s1)
	li	a5,274878464
	addi	a3,a5,-557
	sub	a4,a4,a2
	li	a5,-999
	bge	a4,a5,.L1859
	mv	a4,a0
	mv	a5,a1
	li	a7,0
	li	a6,0
.L1837:
	mv	a2,a7
	mv	a3,a6
	mv	a0,s5
	mv	a1,s2
	sw	a5,-72(s0)
	sw	a4,-68(s0)
	call	__muldf3
	mv	a3,s7
	mv	a2,s9
	call	__divdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s2
	call	__subdf3
	mv	a2,s11
	mv	a3,s10
	call	__muldf3
	lw	a4,-68(s0)
	lw	a5,-72(s0)
	mv	a2,a4
	mv	a3,a5
	call	__divdf3
	call	__fixdfsi
	mv	s7,a0
	j	.L1836
.L1859:
	mulh	a0,a4,a3
	srai	a4,a4,31
	srai	a0,a0,6
	sub	a0,a0,a4
	call	__floatsidf
	mv	a2,a0
	sw	a0,-72(s0)
	mv	a3,a1
	sw	a1,-68(s0)
	mv	a0,s9
	mv	a1,s7
	call	__subdf3
	lw	a6,-68(s0)
	lw	a7,-72(s0)
	mv	a4,a0
	mv	a5,a1
	j	.L1837
.L1857:
	lw	a5,212(s1)
	beq	a5,zero,.L1852
	mul	a4,s6,s3
	li	a3,99
	addi	s3,s6,-1
	li	a5,1
	ble	a4,a3,.L1845
	li	a5,1374388224
	addi	a5,a5,1311
	mulh	a5,a4,a5
	srai	a4,a4,31
	srai	a5,a5,5
	sub	a5,a5,a4
.L1845:
	ble	s3,a5,.L1843
	mv	s3,a5
	j	.L1843
.L1852:
	lw	s8,.LC186
	li	s3,3
	li	s9,2
	j	.L1844
.L1856:
	lw	a0,352(s2)
	call	__floatsisf
	lw	a1,.LC33
	call	__divsf3
	lw	a1,.LC24
	call	__addsf3
	mv	a5,a0
	mv	a0,s8
	mv	s8,a5
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s8
	call	__mulsf3
	call	__fixsfsi
	sw	s5,-1908(s2)
	beq	a0,zero,.L1855
	ble	a0,s9,.L1842
	mv	a0,s9
.L1842:
	sw	a0,-1916(s2)
	j	.L1841
.L1858:
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,4
	lla	a3,.LANCHOR0+1268
	lla	a2,.LC31
	lla	a0,.LC32
	li	s6,4096
	call	_printk
	add	s1,s1,s6
	lw	a1,.LC33
	lw	a0,1116(s1)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,-1916(s1)
	mv	a2,a0
	lla	a0,.LC189
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s3)
	bgtu	a5,s2,.L1834
	lw	a1,8(s5)
	addi	a4,s6,6
	lla	a3,.LANCHOR0+1268
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,-1876(s1)
	call	__mulsf3
	call	__fixsfsi
	lw	a2,-1888(s1)
	mv	a4,a0
	mv	a3,s4
	mv	a1,s7
	lla	a0,.LC190
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s3)
	bgtu	a5,s2,.L1834
	lw	a1,8(s5)
	addi	a4,s6,8
	lla	a3,.LANCHOR0+1268
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a4,-1880(s1)
	lw	a3,-1900(s1)
	lw	a2,-1904(s1)
	lw	a1,-1908(s1)
	lla	a0,.LC191
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1834
	.size	VbrOptRcInitVbv, .-VbrOptRcInitVbv
	.section	.rodata.str1.4
	.align	2
.LC192:
	.string	"width:%d, height:%d\n"
	.text
	.align	1
	.globl	VbrOptRcInitVbrInfo
	.type	VbrOptRcInitVbrInfo, @function
VbrOptRcInitVbrInfo:
	addi	sp,sp,-16
	li	a3,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	sw	s1,4(sp)
	add	a3,a0,a3
	addi	s0,sp,16
	lw	t1,-328(a3)
	lw	a7,-324(a3)
	lw	a6,-1352(a3)
	lw	a5,-1868(a3)
	add	a2,t1,a7
	addi	a1,a2,1
	lw	a4,-1864(a3)
	ble	a1,zero,.L1861
	slli	a1,a2,1
	add	a1,a1,a2
	slli	a1,a1,3
	addi	a2,a5,24
	add	a1,a1,a2
.L1862:
	sw	zero,0(a5)
	lw	a2,-1904(a3)
	addi	a5,a5,24
	sw	a2,-12(a5)
	lw	a2,-1904(a3)
	sw	a2,-16(a5)
	lw	a2,-248(a3)
	sw	a6,-20(a5)
	sw	a2,-4(a5)
	bne	a1,a5,.L1862
.L1861:
	li	a2,4096
	add	a2,a0,a2
	lw	a5,-368(a2)
	beq	a5,zero,.L1863
	addi	a5,a4,12
	li	a4,0
.L1864:
	sw	zero,0(a5)
	sw	zero,4(a5)
	lw	a3,-368(a2)
	addi	a4,a4,1
	addi	a5,a5,24
	bgtu	a3,a4,.L1864
.L1863:
	li	s1,4096
	add	s1,a0,s1
	lw	a3,-1868(s1)
	slli	a5,t1,1
	add	a5,a5,t1
	slli	a4,a7,1
	slli	a5,a5,3
	add	a4,a4,a7
	add	a5,a3,a5
	slli	a4,a4,3
	add	a4,a5,a4
	sw	a3,-1860(s1)
	sw	a4,-1852(s1)
	sw	zero,-1848(s1)
	sw	zero,-1840(s1)
	sw	zero,-1844(s1)
	sw	zero,-1832(s1)
	sw	zero,-1836(s1)
	sw	zero,-1828(s1)
	sw	a5,-1856(s1)
	lw	a5,8(a0)
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,2
	slli	a5,a5,4
	sw	a5,-1824(s1)
	lw	a5,12(a0)
	slli	a5,a5,4
	sw	a5,-1820(s1)
	bleu	a3,a4,.L1872
.L1860:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1872:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,52
	lla	a3,.LANCHOR0+1284
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,-1820(s1)
	lw	a1,-1824(s1)
	lla	a0,.LC192
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1860
	.size	VbrOptRcInitVbrInfo, .-VbrOptRcInitVbrInfo
	.align	1
	.globl	CvbrGetTargetBitsAndSliceQp
	.type	CvbrGetTargetBitsAndSliceQp, @function
CvbrGetTargetBitsAndSliceQp:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s7,28(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	addi	s0,sp,64
	lbu	s3,20(a0)
	li	a4,4096
	li	a3,2
	lw	s2,24(a0)
	mv	s1,a0
	mv	s7,s3
	add	a4,a0,a4
	beq	s3,a3,.L1934
	lw	s6,-1328(a4)
	lw	s5,-1320(a4)
	bne	s2,zero,.L1875
	lw	a2,632(a4)
	lw	a5,584(a0)
	beq	a2,zero,.L1935
	li	s4,0
.L1878:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,624(a4)
	beq	a3,zero,.L1887
	lw	a3,640(a4)
	li	a4,2
	bne	a3,a4,.L1887
.L1932:
	sw	s8,24(sp)
	sw	s9,20(sp)
	lbu	s7,20(s1)
.L1886:
	lw	a0,244(s1)
	sw	a5,-52(s0)
	seqz	s7,s7
	call	__floatsisf
	call	__extendsfdf2
	lla	a4,.LC92
	lw	a2,0(a4)
	lw	a3,4(a4)
	call	__subdf3
	lla	a4,.LC91
	lw	a2,0(a4)
	lw	a3,4(a4)
	call	__divdf3
	call	exp
	call	__truncdfsf2
	lw	s8,.LC88
	mv	s9,a0
	mv	a1,s8
	call	__gtsf2
	lw	a5,-52(s0)
	bgt	a0,zero,.L1894
	lw	s8,.LC83
	mv	a0,s9
	mv	a1,s8
	call	__ltsf2
	lw	a5,-52(s0)
	blt	a0,zero,.L1894
	mv	s8,s9
.L1894:
	addi	s7,s7,20
	li	a4,4096
	slli	s7,s7,2
	add	a4,s1,a4
	add	a4,a4,s7
	sw	s8,-1808(a4)
	lw	s8,24(sp)
	lw	s9,20(sp)
.L1893:
	li	a4,2
	beq	s3,a4,.L1885
.L1887:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1476(a4)
	sw	s2,-1472(a4)
.L1898:
	li	a4,4096
	add	a4,s1,a4
	sw	a3,-1924(a4)
	sw	s4,-1920(a4)
	bge	a5,s5,.L1899
	mv	a5,s5
.L1899:
	ble	a5,s6,.L1900
	mv	a5,s6
.L1900:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1852(a4)
	sw	a5,4(a3)
	lw	a3,-1852(a4)
	sw	s2,8(a3)
	sw	a5,244(s1)
	sw	a5,1852(s1)
	lw	a3,-1940(a4)
	lw	a5,-1852(a4)
	sw	a3,1112(a4)
	lw	a5,8(a5)
	sw	a5,1928(s1)
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	addi	sp,sp,64
	jr	ra
.L1934:
	lw	s6,-1332(a4)
	lw	s5,-1324(a4)
	beq	s2,zero,.L1936
.L1875:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,624(a5)
	mv	a0,s1
	beq	a4,zero,.L1880
	lw	a4,640(a5)
	li	a5,2
	beq	a4,a5,.L1937
.L1880:
	call	rcGetVbvOneFrameBits
	mv	a1,a0
	mv	s2,a0
	mv	a0,s1
	call	rcGetVbvSliceQp
	mv	a5,a0
.L1881:
	li	a4,4096
	add	a4,s1,a4
	lw	a2,632(a4)
	lw	a3,24(s1)
	mv	s4,s2
	beq	a2,zero,.L1882
	li	a2,2
	beq	s7,a2,.L1938
	lw	a0,652(a4)
	lw	a1,656(a4)
	bgt	a3,a2,.L1884
	j	.L1878
.L1882:
	li	a4,2
	ble	a3,a4,.L1888
	li	a1,3
	mv	a0,a1
.L1884:
	li	a4,4096
	add	a4,s1,a4
	lw	a2,-1940(a4)
	lw	a3,-1928(a4)
	sub	a4,a2,a0
	bgeu	a4,a5,.L1889
	mv	a4,a5
.L1889:
	add	a2,a2,a0
	mv	a5,a4
	bleu	a4,a2,.L1890
	mv	a5,a2
.L1890:
	sub	a4,a3,a1
	bgeu	a5,a4,.L1891
	mv	a5,a4
.L1891:
	add	a3,a3,a1
	bleu	a5,a3,.L1888
	mv	a5,a3
.L1888:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,624(a4)
	beq	a3,zero,.L1893
	lw	a3,640(a4)
	li	a4,2
	beq	a3,a4,.L1932
	li	a4,2
	bne	s3,a4,.L1887
.L1885:
	li	a4,4096
	add	a4,s1,a4
	mv	a3,s4
	sw	s2,-1476(a4)
	lw	s4,-1472(a4)
	j	.L1898
.L1936:
	lw	a3,632(a4)
	lw	a5,584(a0)
	beq	a3,zero,.L1939
	li	s4,0
.L1876:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,624(a4)
	beq	a3,zero,.L1885
	lw	a3,640(a4)
	li	a4,2
	bne	a3,a4,.L1885
	j	.L1932
.L1935:
	lw	s4,624(a4)
	beq	s4,zero,.L1887
	lw	a4,640(a4)
	beq	a4,a3,.L1905
	li	s4,0
	j	.L1887
.L1938:
	lw	a0,644(a4)
	lw	a1,648(a4)
	bgt	a3,s7,.L1884
	j	.L1876
.L1939:
	lw	s4,624(a4)
	beq	s4,zero,.L1885
	lw	a4,640(a4)
	beq	a4,s3,.L1905
	li	s4,0
	j	.L1885
.L1937:
	call	rcGetVbvOneFrameBits
	sw	a0,1928(s1)
	mv	s2,a0
	mv	a0,s1
	call	calcEstLambdaAndQp
	lw	a5,244(s1)
	j	.L1881
.L1905:
	sw	s8,24(sp)
	sw	s9,20(sp)
	li	s4,0
	j	.L1886
	.size	CvbrGetTargetBitsAndSliceQp, .-CvbrGetTargetBitsAndSliceQp
	.section	.rodata.str1.4
	.align	2
.LC193:
	.string	"I"
	.align	2
.LC194:
	.string	"P"
	.align	2
.LC195:
	.string	"isIFrame = %d, clip before targetbits = %d,"
	.align	2
.LC196:
	.string	"InstantaneousBitRate = %d, max_instaneousBR = %d,"
	.align	2
.LC197:
	.string	"clip targetbits = %d, deltaRatio = %d, scaleFactor = %d\n"
	.align	2
.LC198:
	.string	"targetBits: %d, uAdjustSliceQpNum = %d"
	.align	2
.LC199:
	.string	"curfIdx: %d, bMoveStatus: %d, uLastAdjustSliceQpNum: %d, sliceQp: %d, intraMbRatio: %d"
	.align	2
.LC202:
	.string	"InstantaneousBitRate: %d, bitRate = %d"
	.align	2
.LC203:
	.string	"rcGetUpdateInterVal curFrmIdx: %d, bMoveStatus = %d, nBaseUpdateInterval = %d, nSliceQpMinDelta: %d, rtFactor * 100 = %d, intraFactor * 100 = %d"
	.align	2
.LC204:
	.string	"rcGetVbvSliceQp sliceQp = %d\n"
	.align	2
.LC205:
	.string	"case1 curFrmIdx: %d, lastSliceType = %d, lastIsliceQp: %d, sliceqp: %d, bMoveStatus = %d, nSliceQpMinDelta = %d"
	.align	2
.LC206:
	.string	"curFrmIdx: %d, sliceqp: %d, bMoveStatus = %d,[%d, %d, %d] nBaseUpdateInterval = %d, nSliceQpMinDelta: %d, intraMbRatio: %d"
	.align	2
.LC207:
	.string	"case1 curFrmIdx: %d, lastIsliceQp: %d, sliceqp: %d, bMoveStatus = %d"
	.align	2
.LC209:
	.string	"case3 curFrmIdx: %d, sliceqp: %d, bMoveStatus = %d, nBaseUpdateInterval = %d, nSliceQpMinDelta: %d, uAdjustSliceQpNum: %d, step = %d, uAccRecoverMode = %d"
	.align	2
.LC210:
	.string	"LastPQp: %d, ppdeltaQp: %d, ajustSliceQp = %d, lastIsliceQp = %d, ipdeltaQp: %d"
	.align	2
.LC211:
	.string	"case5 curFrmIdx: %d, sliceqp: %d, bMoveStatus = %d, lastIsliceQp: %d, uAdjustSliceQpNum: %d, step = %d"
	.align	2
.LC212:
	.string	"curFrmIdx: %d, nBreathDeltaSliceQp: %d, rTdeltaSliceQp: %d, sliceQp: %d\n"
	.align	2
.LC213:
	.string	"curFrmIdx: %d, lastIsliceQp = %d, sliceQp = %d, %d, %d"
	.align	2
.LC214:
	.string	"sliceQp = %d\n"
	.align	2
.LC215:
	.string	"DropFrameNum: %d, nDiscardFrameFlag: %d, superFrameFlag: %d, DropFrameSliceQp: %d, sliceQp: %d\n"
	.align	2
.LC216:
	.string	"curfrmIdx: %d, sliceqp add + %d = %d, InstantaneousBitRate(Kbps): %d"
	.align	2
.LC217:
	.string	"Frm[%d,%s], instBRFactor: %d, deltaQp: %d, qpIndex: %d, estQp: %d, lastQp: %d, closeSmartMap: %d"
	.align	2
.LC218:
	.string	"Frm[%d], curQp:%d, newISliceCurQp:%d, instBRFactor: %d"
	.align	2
.LC221:
	.string	"Frm[%d], instBRFactor: %d, deltaQp: %d, uMoveStatus: %d"
	.align	2
.LC222:
	.string	"Frm[%d], curQp:%d, lastPQp:%d, newCurQp:%d, recCtuRatio: %d"
	.align	2
.LC223:
	.string	"Frm[%d], smartRcInstBRTh:%d, bigInstBRFlag:%d, lastBigBRFlag:%d, LastPBits:%d, LastPTargetBits: %d"
	.align	2
.LC224:
	.string	"enable_instaneousBR = %d, max_instaneousBR = %d, peroid_instaneousBR = %d\n"
	.align	2
.LC225:
	.string	"sliceQp = %d, targetBits = %d\n"
	.align	2
.LC226:
	.string	"uLastAdjustSliceQpNum = %d, uAdjustSliceQpPeriod = %d\n"
	.align	2
.LC227:
	.string	"uSliceQpLimitTh = %d, InstantaneousBitRate = %d\n"
	.align	2
.LC228:
	.string	"nMosAicSliceDeltaQp = %d\n"
	.align	2
.LC229:
	.string	"uMethodSelect = %d, uConstantLargeMoveNum = %d\n"
	.align	2
.LC230:
	.string	"uConstantLargeMoveNumTh = %d, uDelayNum = %d\n"
	.align	2
.LC231:
	.string	"SliceQpAdjustFlag = %d, uMoveToStaticFlag = %d\n"
	.text
	.align	1
	.globl	VbrOptGetTargetBitsAndQp
	.type	VbrOptGetTargetBitsAndQp, @function
VbrOptGetTargetBitsAndQp:
	addi	sp,sp,-208
	sw	s0,200(sp)
	sw	s2,192(sp)
	sw	s6,176(sp)
	sw	s8,168(sp)
	sw	ra,204(sp)
	sw	s1,196(sp)
	sw	s3,188(sp)
	sw	s4,184(sp)
	sw	s5,180(sp)
	sw	s7,172(sp)
	sw	s9,164(sp)
	sw	s10,160(sp)
	sw	s11,156(sp)
	addi	s0,sp,208
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	mv	s8,a0
	lbu	s3,20(a0)
	call	rcGetVbvOneFrameBits
	li	a5,4096
	add	a5,s8,a5
	lw	a3,-1852(a5)
	li	a4,2
	mv	s2,a0
	lw	s6,4(a3)
	sw	s6,-136(s0)
	beq	s3,a4,.L2381
	lw	s4,-1328(a5)
	lw	s1,-1320(a5)
.L1942:
	li	a5,4096
	add	a5,s8,a5
	sw	zero,1072(a5)
	lw	a3,24(s8)
	bne	a3,zero,.L1943
	sw	zero,-512(a5)
	sw	zero,-476(a5)
	sw	zero,1104(a5)
.L1943:
	li	s5,4096
	add	s5,s8,s5
	lbu	a5,290(s5)
	sw	zero,924(s5)
	sw	zero,920(s5)
	li	a4,1
	bgtu	a5,a4,.L1944
	lw	a5,-888(s5)
	beq	a5,zero,.L1945
	lw	a5,-884(s5)
	beq	a5,zero,.L1945
	lw	a5,-904(s5)
	beq	a5,zero,.L1945
	li	a4,2
	beq	s3,a4,.L2382
.L1946:
	li	a4,100
	sub	a5,a4,a5
	mul	a5,a5,s2
	li	a4,1374388224
	addi	a4,a4,1311
	li	a3,256
	mulhu	a5,a5,a4
	srli	s2,a5,5
	blt	s2,a3,.L2383
.L1945:
	li	s5,4096
	add	s5,s8,s5
	lbu	a5,-376(s5)
	lla	s9,CDC_GLOBAL_LOG_LEVEL
	bne	a5,zero,.L2384
.L1949:
	lw	a4,0(s9)
	li	a5,2
	bleu	a4,a5,.L2385
.L1958:
	mv	a1,s2
	mv	a0,s8
	li	s5,4096
	call	rcGetVbvSliceQp
	add	s5,s8,s5
	lbu	a5,-376(s5)
	sw	a0,-136(s0)
	sw	zero,924(s5)
	mv	s10,a0
	beq	a5,zero,.L1962
	li	a5,2
	beq	s3,a5,.L2386
	lw	a4,484(s5)
	li	a5,1
	bgtu	a4,a5,.L2387
	sw	zero,920(s5)
.L1966:
	li	a5,4096
	add	a5,s8,a5
	sw	s2,-1472(a5)
	lw	a3,-1476(a5)
	lw	s5,24(s8)
	mv	a4,s2
.L2105:
	li	a5,4096
	add	a5,s8,a5
	sw	a4,-1920(a5)
	sw	a3,-1924(a5)
	sw	s10,244(s8)
	li	a4,1
	ble	s5,a4,.L2107
	lw	a3,-984(a5)
	bne	a3,zero,.L2107
	lbu	a3,-996(a5)
	bne	a3,zero,.L2107
	lw	a3,252(s8)
	andi	a3,a3,-3
	bne	a3,a4,.L2107
	lbu	a4,-364(a5)
	lbu	a5,290(a5)
	beq	a4,a3,.L2388
.L2108:
	li	a4,2
	beq	a5,a4,.L2109
.L2110:
	li	s5,4096
	add	s5,s8,s5
	lw	a5,924(s5)
	bne	a5,zero,.L2113
	lw	a5,-528(s5)
	bne	a5,zero,.L2113
	lbu	a5,20(s8)
	beq	a5,zero,.L2389
	lbu	a4,290(s5)
	lw	s10,-136(s0)
	bne	a4,zero,.L2116
.L2375:
	lw	s6,0(s9)
.L2118:
	li	a5,2
	bleu	s6,a5,.L2390
.L2140:
	li	a4,4096
	add	a5,s8,a4
	lbu	a3,366(a5)
	beq	a3,zero,.L2144
	lw	a3,-1000(a5)
	addi	s5,s3,-2
	snez	s5,s5
	beq	a3,zero,.L2349
	add	s5,s8,s5
.L2145:
	li	a5,4096
	add	a5,a5,s5
	lbu	a5,-978(a5)
	bge	s10,a5,.L2146
	mv	s10,a5
.L2146:
	lw	a4,0(s9)
	sw	s10,-136(s0)
	li	a5,2
	bleu	a4,a5,.L2391
.L2144:
	li	s5,4096
	add	s5,s8,s5
	lw	a5,-356(s5)
	beq	a5,zero,.L2149
	lw	s6,-1928(s5)
	bleu	s6,s10,.L2150
	lbu	a5,20(s8)
	beq	a5,zero,.L2151
.L2150:
	li	s5,4096
	add	s5,s8,s5
	lw	s6,-1940(s5)
	bgeu	s10,s6,.L2149
	lbu	a4,20(s8)
	li	a5,2
	bne	a4,a5,.L2149
.L2151:
	lw	a1,-1384(s5)
	lw	a0,212(s5)
	call	__mulsf3
	lw	a1,948(s5)
	call	__ltsf2
	bge	a0,zero,.L2149
	lw	a5,-260(s5)
	lw	a4,0(s9)
	add	s6,s6,a5
	sw	s6,-136(s0)
	li	a5,2
	mv	s10,s6
	bleu	a4,a5,.L2392
.L2149:
	li	a5,4096
	add	a5,s8,a5
	lbu	a4,290(a5)
	li	a5,1
	bleu	a4,a5,.L2393
.L2155:
	li	s5,4096
	add	s5,s8,s5
	lw	a5,-884(s5)
	bne	a5,zero,.L2394
.L2156:
	mv	s5,s10
.L2179:
	li	a5,4096
	add	a5,s8,a5
	lw	a5,540(a5)
	beq	a5,zero,.L2215
.L2230:
	lw	a5,252(s8)
	li	a4,2
	beq	a5,a4,.L2395
.L2215:
	lw	a5,0(s9)
	li	a4,2
	bleu	a5,a4,.L2396
.L2219:
	bge	s1,s5,.L2220
	mv	s1,s5
.L2220:
	ble	s1,s4,.L2221
	mv	s1,s4
.L2221:
	li	s3,4096
	add	s3,s8,s3
	lw	a4,-1852(s3)
	sw	s1,-136(s0)
	li	s4,2
	sw	s1,4(a4)
	lw	a4,-1852(s3)
	sw	s2,8(a4)
	sw	s1,244(s8)
	sw	s1,1852(s8)
	lw	a3,-1940(s3)
	lw	a4,-1852(s3)
	sw	a3,1112(s3)
	lw	a4,8(a4)
	sw	a4,1928(s8)
	bleu	a5,s4,.L2397
.L1940:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2398
	lw	ra,204(sp)
	lw	s0,200(sp)
	lw	s1,196(sp)
	lw	s2,192(sp)
	lw	s3,188(sp)
	lw	s4,184(sp)
	lw	s5,180(sp)
	lw	s6,176(sp)
	lw	s7,172(sp)
	lw	s8,168(sp)
	lw	s9,164(sp)
	lw	s10,160(sp)
	lw	s11,156(sp)
	addi	sp,sp,208
	jr	ra
.L2384:
	lw	a5,-1384(s5)
	lla	s9,CDC_GLOBAL_LOG_LEVEL
	lw	a1,212(s5)
	sw	a5,-152(s0)
	mv	a0,a5
	lw	a5,0(s9)
	lw	s7,948(s5)
	sw	a5,-148(s0)
	call	__mulsf3
	mv	a1,a0
	mv	a0,s7
	call	__gtsf2
	bgt	a0,zero,.L2399
.L1950:
	lw	a4,-148(s0)
	li	a5,2
	bgtu	a4,a5,.L1958
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,328
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	li	s5,4096
	call	_printk
	add	s5,s8,s5
	lw	a2,-508(s5)
	mv	a1,s2
	lla	a0,.LC198
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1949
.L1944:
	lbu	a5,61(s5)
	sw	a4,-464(s5)
	lw	s6,36(s8)
	beq	a5,zero,.L2356
	addi	a5,s6,-1
	bgt	a3,a5,.L1982
.L2356:
	lw	s7,.LC24
	lw	a5,-468(s5)
	addi	s6,s6,3
	mv	a3,a4
	mv	s11,s7
	lla	s9,CDC_GLOBAL_LOG_LEVEL
.L1981:
	li	a4,4096
	add	a4,s8,a4
	bgt	a5,zero,.L1998
	li	a5,1
.L1998:
	li	a2,6
	ble	a5,a2,.L1999
	mv	a5,a2
.L1999:
	sw	a5,-468(a4)
	li	a4,4096
	mv	a5,s6
	add	a4,s8,a4
	ble	s6,a3,.L2000
	mv	a5,a3
.L2000:
	lw	a3,0(s9)
	sw	a5,-464(a4)
	li	a5,2
	bleu	a3,a5,.L2400
.L2001:
	mv	a1,s2
	mv	a0,s8
	call	rcGetVbvSliceQp
	lw	a4,0(s9)
	sw	a0,-136(s0)
	li	a5,2
	mv	s10,a0
	bleu	a4,a5,.L2401
.L2002:
	li	a4,2
	beq	s3,a4,.L2402
	lw	a5,32(s8)
	lw	a2,36(s8)
	lbu	a3,21(s8)
	rem	a5,a5,a2
	beq	a3,a4,.L2006
	li	a3,3
	ble	a5,a3,.L2006
	lw	a3,252(s8)
	li	a5,1
	beq	a3,a5,.L2004
	lw	a5,0(s9)
	bgtu	a5,a4,.L1966
.L2249:
	li	s5,0
	li	s6,0
	lla	a7,CDC_LOG_LEVEL_NAME
.L2005:
	lw	a1,8(a7)
	li	a4,4096
	addi	a4,a4,378
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,24(s8)
	mv	a4,s10
	mv	a3,s6
	mv	a2,s5
	lla	a0,.LC212
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2061
.L2381:
	lw	s4,-1332(a5)
	lw	s1,-1324(a5)
	j	.L1942
.L1962:
	sw	zero,920(s5)
	li	a5,2
	bne	s3,a5,.L1966
.L1964:
	lw	s5,24(s8)
	beq	s5,zero,.L2403
	li	s6,4096
	add	s6,s8,s6
	lw	a5,-476(s6)
	li	a4,5
	sub	a5,s5,a5
	bgt	a5,a4,.L1970
	li	a5,39
	ble	s10,a5,.L1970
	lla	a5,.LC200
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a0,-1016(s6)
	lw	a1,-1012(s6)
	call	__ltdf2
	bge	a0,zero,.L1970
	lw	a5,1112(s6)
	blt	s10,a5,.L1970
	lw	a4,-528(s6)
	addi	s10,a5,-1
	sw	s10,-136(s0)
	beq	a4,zero,.L1972
	addi	s10,a5,-2
	sw	s10,-136(s0)
.L1972:
	li	a5,4096
	add	a5,s8,a5
	li	a4,1
	sw	a4,920(a5)
.L1970:
	li	s6,4096
	add	s6,s8,s6
	lw	s11,220(s6)
	lw	a1,-1384(s6)
	lw	s7,948(s6)
	mv	a0,s11
	call	__mulsf3
	mv	a1,a0
	mv	a0,s7
	call	__ltsf2
	bge	a0,zero,.L1973
	lw	a0,40(s8)
	call	__floatsisf
	lw	a1,.LC64
	call	__mulsf3
	lw	a1,.LC64
	call	__mulsf3
	mv	a1,s11
	call	__mulsf3
	mv	a1,a0
	mv	a0,s7
	call	__ltsf2
	bge	a0,zero,.L2343
	lw	a5,1112(s6)
	bge	a5,s10,.L2343
	addi	s10,a5,-1
	j	.L1979
.L2403:
	li	a5,4096
	add	a5,s8,a5
	lw	a4,-1472(a5)
	sw	s2,-1476(a5)
	sw	s2,-1924(a5)
	sw	a4,-1920(a5)
	sw	s10,244(s8)
.L2107:
	li	a5,4096
	add	a5,s8,a5
	lbu	a4,290(a5)
	bne	a4,zero,.L2116
	lbu	a4,20(s8)
	bne	a4,zero,.L2375
	lw	a4,1112(a5)
	lw	a5,-468(a5)
	sub	a5,a4,a5
	ble	a5,s10,.L2375
	sw	a5,-136(s0)
	mv	s10,a5
	j	.L2375
.L2394:
	mv	a0,s8
	call	rcGetVbvOneFrameBits
	lw	a0,948(s5)
	lw	a1,.LC51
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	s6,a0
	lw	a0,40(s8)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	lw	a1,.LC26
	mv	s6,a0
	call	__mulsf3
	call	__fixunssfsi
	lw	s7,-896(s5)
	li	a5,2
	lw	t3,-900(s5)
	lw	t4,-1936(s5)
	lw	s11,-1932(s5)
	lbu	a4,20(s8)
	mv	t1,a0
	li	s5,0
	li	t5,0
	beq	s7,a5,.L2404
.L2157:
	li	a5,2
	beq	a4,a5,.L2405
.L2173:
	li	a5,4096
	add	a5,s8,a5
	lw	s7,-896(a5)
	li	a6,0
.L2234:
	li	a5,4096
	add	a5,s8,a5
	lw	a2,-924(a5)
	lw	a3,-912(a5)
	lw	a7,-928(a5)
	lw	a1,-916(a5)
	add	a2,a2,a7
	add	a3,a3,a1
	sw	a3,-912(a5)
	sw	a2,-924(a5)
	li	a3,18
	beq	a4,a3,.L2175
	lw	a5,-880(a5)
	beq	a5,zero,.L2181
	lw	a1,.LC219
	mv	a0,s6
	sw	a6,-168(s0)
	sw	t5,-164(s0)
	sw	a7,-160(s0)
	sw	t4,-156(s0)
	sw	t3,-152(s0)
	sw	t1,-148(s0)
	call	__gtsf2
	lw	t1,-148(s0)
	lw	t3,-152(s0)
	lw	t4,-156(s0)
	lw	a7,-160(s0)
	lw	t5,-164(s0)
	lw	a6,-168(s0)
	ble	a0,zero,.L2181
	lw	a1,.LC28
	mv	a0,s6
	call	__ltsf2
	lw	t1,-148(s0)
	lw	t3,-152(s0)
	lw	t4,-156(s0)
	lw	a7,-160(s0)
	lw	t5,-164(s0)
	lw	a6,-168(s0)
	blt	a0,zero,.L2406
	li	a0,5
.L2183:
	li	a5,4096
	add	a5,s8,a5
	lw	a3,-908(a5)
	li	a4,4
	lw	a5,-920(a5)
	bgtu	a3,a4,.L2407
	sltiu	a5,a5,20
	addi	a4,a5,3
.L2186:
	slli	a5,a4,1
	add	a5,a5,a4
	slli	a5,a5,1
	add	a5,a5,a0
	slli	a5,a5,2
	li	a4,4096
	add	a5,s8,a5
	add	a5,a5,a4
	lw	a4,-760(a5)
	li	a3,51
	addi	a4,a4,1
	bleu	a4,a3,.L2187
	mv	a4,a3
.L2187:
	li	a3,4096
	sw	a4,-760(a5)
	add	a5,s8,a3
	li	a4,1
	sw	a4,-880(a5)
.L2181:
	li	a5,1
	slli	s11,s11,2
	beq	s7,a5,.L2408
	li	a5,2
	bne	s7,a5,.L2233
.L2232:
	li	a5,1
	ble	a6,a5,.L2409
.L2202:
	li	a5,4096
	add	a5,s8,a5
	lw	s5,-1928(a5)
	bltu	s5,s10,.L2410
.L2377:
	add	s5,s5,t5
	sw	s5,-136(s0)
.L2205:
	beq	s10,s5,.L2179
	lw	a5,0(s9)
	li	s6,2
	bleu	a5,s6,.L2411
.L2213:
	li	a5,4096
	add	a5,s8,a5
	lw	a5,540(a5)
	bne	a5,zero,.L2230
	lw	a5,0(s9)
	j	.L2219
.L2116:
	li	a5,1
	lw	s6,0(s9)
	bne	a4,a5,.L2118
	li	s5,4096
	add	s5,s8,s5
	lbu	a5,61(s5)
	lbu	s7,20(s8)
	beq	a5,zero,.L2120
	lw	s11,36(s8)
	lw	a4,24(s8)
	slli	a5,s11,1
	ble	a4,a5,.L2121
	lbu	a5,66(s5)
	beq	a5,zero,.L2122
	lw	a0,-468(s5)
.L2123:
	not	a5,a0
	srai	a5,a5,31
	and	a3,a0,a5
	li	a5,6
	ble	a3,a5,.L2125
	mv	a3,a5
.L2125:
	li	a5,4096
	add	a5,s8,a5
	lbu	a4,63(a5)
	sw	a3,-468(a5)
	andi	a5,a4,0xff
	bne	a4,zero,.L2126
	li	a5,1
.L2126:
	ble	a5,a4,.L2127
	mv	a5,a4
.L2127:
	li	a4,4096
	add	a4,s8,a4
	sw	a5,-464(a4)
	bne	s7,zero,.L2135
	lbu	a1,21(s8)
	li	a2,2
	beq	a1,a2,.L2241
	lw	a2,32(s8)
	li	a1,3
	rem	a0,a2,s11
	ble	a0,a1,.L2241
	rem	a2,a2,a5
	bne	a2,zero,.L2135
	lw	a5,1112(a4)
	sub	a4,a5,a3
	bge	a4,s10,.L2137
	mv	a4,s10
.L2137:
	add	a5,a3,a5
.L2374:
	mv	s10,a4
	bgt	a4,a5,.L2373
.L2135:
	li	a5,2
	bleu	s6,a5,.L2139
	sw	s10,-136(s0)
	j	.L2140
.L2393:
	mv	a1,s10
	mv	a0,s8
	call	rcGetBreathDeltaSliceQp
	add	s10,s10,a0
	sw	s10,-136(s0)
	j	.L2155
.L2349:
	lw	a5,-984(a5)
	add	s5,s8,s5
	bne	a5,zero,.L2145
	add	a4,a4,s5
	lbu	a5,-980(a4)
	beq	a5,zero,.L2144
	j	.L2145
.L1982:
	lbu	a3,66(s5)
	lbu	a5,62(s5)
	bne	a3,zero,.L1983
	lw	a1,.LC51
	lw	a0,948(s5)
	sw	a5,-148(s0)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	s7,a0
	lw	a0,40(s8)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s7
	call	__divsf3
	lw	s7,-1204(s5)
	lw	a1,.LC201
	mv	s11,a0
	mv	a0,s7
	call	__mulsf3
	lw	a5,-148(s0)
	mv	s9,a0
	li	a0,100
	sub	a0,a0,a5
	call	__floatsisf
	lbu	a5,65(s5)
	mv	s5,a0
	beq	a5,zero,.L2412
	mv	a1,s9
	mv	a0,s11
	call	__addsf3
	mv	a1,s5
	call	__mulsf3
.L1985:
	li	s10,4096
	call	__fixsfsi
	add	s10,s8,s10
	lw	a3,-1080(s10)
	sw	a0,-468(s10)
	li	a4,2
	mv	a5,a0
	bgtu	a3,a4,.L1986
	lw	a3,-1076(s10)
	bgtu	a3,a4,.L1986
	lw	a3,-1072(s10)
	bgtu	a3,a4,.L1986
	lw	a3,-1068(s10)
	bgtu	a3,a4,.L1986
	lw	a1,.LC66
	sw	a0,-148(s0)
	mv	a0,s7
	call	__ltsf2
	lw	a5,-148(s0)
	bge	a0,zero,.L1986
	lla	s9,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s9)
	lw	a0,.LC24
	lbu	s5,63(s10)
	mv	a1,s7
	sw	a4,-152(s0)
	call	__subsf3
	mv	a5,a0
	mv	a0,s5
	sw	a5,-148(s0)
	call	__floatsisf
	mv	a1,a0
	lw	a0,-148(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a4,-152(s0)
	mv	a5,a0
	ble	a0,zero,.L2413
.L1988:
	ble	a5,s5,.L1989
	mv	a5,s5
.L1989:
	sw	a5,-464(s10)
	li	a5,2
	bleu	a4,a5,.L2414
.L1990:
	li	a5,4096
	add	s5,s8,a5
	lw	a0,352(s5)
	call	__floatsisf
	lw	a1,.LC33
	call	__divsf3
	lw	a1,.LC24
	call	__addsf3
	mv	a1,a0
	mv	a0,s11
	call	__gtsf2
	bgt	a0,zero,.L1991
	lw	a3,-464(s5)
	lw	a5,-468(s5)
	addi	s6,s6,3
	bgt	a3,zero,.L1981
	li	a3,1
	j	.L1981
.L2386:
	sw	zero,920(s5)
	j	.L1964
.L2399:
	mv	a0,s7
	lw	s7,-152(s0)
	sw	zero,-132(s0)
	sw	zero,-128(s0)
	mv	a1,s7
	sw	zero,-124(s0)
	sw	zero,-120(s0)
	sw	zero,-116(s0)
	sw	zero,-112(s0)
	sw	zero,-108(s0)
	sw	zero,-104(s0)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	__subsf3
	mv	a1,s7
	call	__divsf3
	lw	a4,-148(s0)
	li	a5,2
	lw	s5,208(s5)
	lbu	s10,20(s8)
	mv	s7,a0
	bleu	a4,a5,.L2415
.L1952:
	li	s11,4096
	addi	s11,s11,208
	add	s11,s8,s11
	slli	a2,s5,2
	addi	a1,s11,16
	addi	a0,s0,-132
	mv	s10,a2
	call	memcpy
	mv	a2,s10
	addi	a1,s11,48
	addi	a0,s0,-100
	call	memcpy
	ble	s5,zero,.L2247
	addi	s11,s0,-132
	li	s10,0
	j	.L1954
.L2416:
	addi	s10,s10,1
	addi	s11,s11,4
	beq	s5,s10,.L1953
.L1954:
	lw	a1,0(s11)
	mv	a0,s7
	call	__ltsf2
	bge	a0,zero,.L2416
.L1953:
	addi	s5,s5,-1
	bgt	s5,s10,.L2417
.L1955:
	slli	s5,s5,2
	mv	a0,s2
	add	s10,s0,s5
	call	__floatsisf
	lw	s5,-100(s10)
	mv	s2,a0
	lw	a0,.LC24
	mv	a1,s5
	call	__subsf3
	mv	a1,a0
	mv	a0,s2
	call	__mulsf3
	call	__fixsfsi
	li	a5,256
	mv	s2,a0
	blt	a0,a5,.L2418
.L1956:
	lw	a5,-148(s0)
	li	s10,2
	bgtu	a5,s10,.L1958
	lla	s11,CDC_LOG_LEVEL_NAME
	lw	a1,8(s11)
	lla	a3,.LANCHOR0+1304
	lla	a2,.LC31
	li	a4,1606
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,-152(s0)
	call	__mulsf3
	call	__fixsfsi
	li	a5,4096
	add	a5,s8,a5
	mv	a4,a0
	lw	a1,.LC33
	lw	a0,948(a5)
	sw	a4,-148(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a2,-148(s0)
	mv	a1,a0
	lla	a0,.LC196
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	sw	a5,-148(s0)
	bgtu	a5,s10,.L1950
	lw	a1,8(s11)
	li	a4,1608
	lla	a3,.LANCHOR0+1304
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	mv	a0,s5
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s5,a0
	mv	a0,s7
	call	__mulsf3
	call	__fixsfsi
	mv	a2,a0
	mv	a3,s5
	mv	a1,s2
	lla	a0,.LC197
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	sw	a5,-148(s0)
	j	.L1950
.L2006:
	li	a4,4096
	add	a4,s8,a4
	lw	a4,-468(a4)
	li	a2,3
	not	a3,a4
	srai	a3,a3,31
	and	a4,a4,a3
	ble	a4,a2,.L2008
	mv	a4,a2
.L2008:
	li	a3,4096
	add	a3,s8,a3
	lw	a2,1112(a3)
	sw	a4,-468(a3)
	add	a5,a2,a5
	add	a5,a5,a4
	bge	s10,a5,.L2009
	addi	a2,a2,1
	blt	a2,s10,.L2419
.L2010:
	mv	s10,a2
	bgt	a2,a5,.L2420
.L2011:
	sw	s10,-136(s0)
.L2009:
	lw	a5,0(s9)
	li	s5,2
	bleu	a5,s5,.L2012
	lw	a4,252(s8)
	li	a5,1
	bne	a4,a5,.L1966
.L2004:
	mv	a1,s10
	mv	a0,s8
	li	s7,4096
	call	rcGetBreathDeltaSliceQp
	add	s7,s8,s7
	lw	a1,.LC51
	mv	s5,a0
	lw	a0,948(s7)
	add	a5,s5,s10
	sw	a5,-148(s0)
	call	__mulsf3
	lw	a1,.LC51
	lbu	s6,20(s8)
	call	__mulsf3
	mv	a5,a0
	lw	a0,40(s8)
	mv	s10,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s10
	call	__divsf3
	lw	a5,-1940(s7)
	lw	a4,68(s7)
	mv	t1,a0
	bltu	a5,a4,.L2421
	lw	a4,72(s7)
	bgeu	a5,a4,.L2017
	lw	s7,84(s7)
.L2016:
	li	a5,4096
	add	a5,s8,a5
	lw	a4,-1928(a5)
	lw	a3,96(a5)
	bgeu	a4,a3,.L2019
	lw	a5,108(a5)
	sw	a5,-152(s0)
.L2020:
	li	a5,4096
	add	a5,s8,a5
	lw	a1,-148(s0)
	lbu	a4,-376(a5)
	mv	s10,a1
	beq	a4,zero,.L2023
	li	a4,2
	beq	s6,a4,.L2023
	lw	a4,484(a5)
	li	a5,1
	bleu	a4,a5,.L2023
	mv	a0,s8
	sw	t1,-156(s0)
	call	rcAdjustVbrSliceQp
	lw	t1,-156(s0)
	mv	s10,a0
.L2023:
	lw	s11,0(s9)
	li	a5,2
	bleu	s11,a5,.L2422
.L2024:
	li	a5,4096
	add	a5,s8,a5
	lw	a4,-1080(a5)
	li	a2,4
	li	t5,0
	beq	a4,a2,.L2423
.L2025:
	lw	a6,36(s8)
	lw	a2,24(s8)
	addi	a5,a6,4
	ble	a2,a5,.L2026
	li	a5,4096
	add	a3,s8,a5
	lbu	a5,291(a3)
	sw	a3,-156(s0)
	beq	a5,zero,.L2026
	lw	a1,.LC49
	mv	a0,t1
	sw	t5,-176(s0)
	sw	a6,-172(s0)
	sw	a2,-168(s0)
	sw	a4,-164(s0)
	sw	t1,-160(s0)
	call	__ltsf2
	lw	t1,-160(s0)
	lw	a4,-164(s0)
	lw	a2,-168(s0)
	lw	a6,-172(s0)
	lw	t5,-176(s0)
	bge	a0,zero,.L2026
	bne	a4,zero,.L2026
	lw	a3,-156(s0)
	lw	a5,-1076(a3)
	beq	a5,zero,.L2028
	li	a5,2
	beq	s6,a5,.L2029
	li	a1,3
	ble	a2,a1,.L2029
	lw	a2,32(s8)
	lbu	a0,21(s8)
	rem	a2,a2,a6
	beq	a0,a5,.L2037
	ble	a2,a1,.L2037
.L2038:
	li	a5,4096
	add	a5,s8,a5
	lw	a5,-1204(a5)
	sw	a5,-156(s0)
.L2040:
	li	a5,4096
	add	a3,s8,a5
	lw	a0,948(a3)
	lw	a1,.LC51
	sw	t5,-164(s0)
	sw	a4,-160(s0)
	sw	a3,-152(s0)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	a5,a0
	lw	a0,40(s8)
	mv	s6,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	lw	a3,-152(s0)
	mv	a5,a0
	mv	s6,a5
	lbu	a0,363(a3)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__mulsf3
	call	__fixsfsi
	lw	a3,-152(s0)
	lw	a4,-160(s0)
	mv	a5,a0
	mv	s6,a5
	addi	a0,a4,1
	lw	a4,-1928(a3)
	sw	a4,-160(s0)
	call	__floatunsisf
	lw	a1,-156(s0)
	call	__mulsf3
	mv	a5,a0
	mv	a0,s6
	sw	s6,-152(s0)
	mv	s6,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__mulsf3
	lw	s6,-160(s0)
	mv	a5,a0
	sw	a5,-156(s0)
	mv	a0,s6
	call	__floatunsisf
	lw	a1,-156(s0)
	call	__subsf3
	lw	a1,.LC24
	call	__subsf3
	mv	a5,a0
	mv	a0,s10
	mv	s10,a5
	call	__floatsisf
	lw	a4,-152(s0)
	mv	a5,a0
	addi	a0,s6,1
	add	a0,a0,a4
	mv	s6,a5
	call	__floatunsisf
	mv	a5,a0
	mv	a1,s6
	mv	a0,s10
	sw	s6,-160(s0)
	mv	s6,a5
	call	__gtsf2
	lw	t5,-164(s0)
	mv	a5,s10
	bgt	a0,zero,.L2083
	lw	a5,-160(s0)
.L2083:
	mv	a0,a5
	mv	a1,s6
	sw	t5,-164(s0)
	call	__ltsf2
	lw	t5,-164(s0)
	bge	a0,zero,.L2345
	lw	a1,-160(s0)
	mv	a0,s10
	call	__gtsf2
	lw	t5,-164(s0)
	ble	a0,zero,.L2346
	mv	a0,s10
	sw	t5,-160(s0)
	call	__fixsfsi
	lw	t5,-160(s0)
	mv	s6,a0
.L2088:
	li	a5,4096
	add	a5,s8,a5
	lw	s10,1112(a5)
	sw	t5,-160(s0)
	mv	a0,s10
	call	__floatsisf
	lw	a1,-156(s0)
	call	__subsf3
	lw	a1,.LC24
	call	__subsf3
	mv	a5,a0
	mv	a0,s6
	mv	s6,a5
	call	__floatsisf
	lw	a3,-152(s0)
	addi	a5,s10,6
	mv	a4,a0
	add	a0,a5,a3
	add	a0,a0,s7
	mv	s7,a4
	call	__floatsisf
	mv	s10,a0
	mv	a1,s7
	mv	a0,s6
	call	__gtsf2
	lw	t5,-160(s0)
	mv	a5,s6
	bgt	a0,zero,.L2091
	mv	a5,s7
.L2091:
	mv	a0,a5
	mv	a1,s10
	sw	t5,-156(s0)
	call	__ltsf2
	lw	t5,-156(s0)
	bge	a0,zero,.L2347
	mv	a1,s7
	mv	a0,s6
	call	__gtsf2
	lw	t5,-156(s0)
	ble	a0,zero,.L2348
	mv	a0,s6
	call	__fixsfsi
	lw	t5,-156(s0)
	mv	s10,a0
.L2096:
	li	s7,4096
	add	s7,s8,s7
	li	a5,1
	sw	a5,924(s7)
	sw	zero,-508(s7)
	li	a5,2
	bleu	s11,a5,.L2097
	bne	t5,zero,.L2353
	lbu	a4,20(s8)
	beq	a4,a5,.L2424
.L2353:
	sw	s10,-136(s0)
.L2061:
	li	a5,2
	bne	s3,a5,.L1966
	lw	s5,24(s8)
.L1973:
	li	a5,4096
	add	a5,s8,a5
	lw	a4,-1472(a5)
	sw	s2,-1476(a5)
	mv	a3,s2
	j	.L2105
.L2405:
	lw	a3,0(s9)
	bleu	a3,a4,.L2174
.L2243:
	li	a5,4096
	add	a5,s8,a5
	lw	s7,-896(a5)
.L2175:
	li	a5,2
	bne	s7,a5,.L2156
	bltu	t1,t3,.L2177
	li	a5,4096
	add	a5,s8,a5
	lw	s5,-1940(a5)
	bgeu	s5,s10,.L2378
	mv	s5,s10
.L2378:
	add	s5,s5,t5
	sw	s5,-136(s0)
	j	.L2179
.L2113:
	lw	s10,-136(s0)
	j	.L2107
.L2395:
	bne	s3,a5,.L2215
	lw	a5,36(s8)
	lw	a4,24(s8)
	slli	a5,a5,1
	ble	a4,a5,.L2215
	li	s3,4096
	add	s3,s8,s3
	lw	a1,.LC51
	lw	a0,948(s3)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	lw	a1,1056(s3)
	call	__gtsf2
	ble	a0,zero,.L2215
	lw	a4,-1080(s3)
	li	a5,4
	beq	a4,a5,.L2217
	lw	a4,-1076(s3)
	beq	a4,a5,.L2217
	lw	a4,-1072(s3)
	beq	a4,a5,.L2217
	lw	a4,-1068(s3)
	bne	a4,a5,.L2215
.L2217:
	li	a5,4096
	add	a5,s8,a5
	lw	a5,1112(a5)
	bge	s5,a5,.L2218
	mv	s5,a5
.L2218:
	sw	s5,-136(s0)
	j	.L2215
.L2402:
	lw	a4,252(s8)
	li	a5,1
	beq	a4,a5,.L2004
	lw	a5,0(s9)
	bleu	a5,s3,.L2249
	lw	s5,24(s8)
	j	.L1973
.L2404:
	addi	s5,t3,-3
	blt	s5,zero,.L2425
	bleu	s5,t3,.L2159
	mv	s5,t3
.L2159:
	li	a5,18
	bgtu	a4,a5,.L2160
	li	a5,262144
	addi	a5,a5,20
	srl	a5,a5,a4
	andi	a5,a5,1
	beq	a5,zero,.L2160
	bgeu	t1,t3,.L2426
	bltu	t1,s5,.L2259
	li	a5,4096
	add	a5,s8,a5
	lw	t5,-828(a5)
	li	s5,1
	j	.L2157
.L2432:
	sw	t4,-164(s0)
	sw	t3,-160(s0)
	sw	a6,-168(s0)
	sw	t5,-152(s0)
	sw	t1,-148(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,164
	lla	a3,.LANCHOR0+1420
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	li	s7,4096
	add	a5,s8,s7
	lw	t5,-152(s0)
	lw	t1,-148(s0)
	lw	a4,-800(a5)
	lw	a1,24(s8)
	mv	a3,t5
	mv	a2,t1
	lla	a0,.LC221
	sw	a5,-156(s0)
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,-156(s0)
	lw	t1,-148(s0)
	lw	t5,-152(s0)
	lw	s7,-896(a5)
	lw	t3,-160(s0)
	lw	t4,-164(s0)
	beq	s7,s6,.L2427
	li	a4,1
	beq	s7,a4,.L2207
	lw	a7,-928(a5)
.L2233:
	li	a5,20
	bleu	a7,a5,.L2209
	li	a5,4096
	add	a5,s8,a5
	lw	s5,-1928(a5)
	bleu	s5,s10,.L2210
	li	a5,10
	bleu	t1,a5,.L2210
.L2211:
	sw	s5,-136(s0)
	beq	s7,zero,.L2231
	j	.L2205
.L2209:
	lw	s5,-136(s0)
	bne	s7,zero,.L2179
.L2231:
	li	a5,4096
	add	a5,s8,a5
	sw	zero,-876(a5)
	j	.L2205
.L2387:
	mv	a1,a0
	mv	a0,s8
	call	rcAdjustVbrSliceQp
	mv	s10,a0
	sw	zero,920(s5)
	sw	a0,-136(s0)
	j	.L1966
.L2408:
	li	a5,4096
	add	a5,s8,a5
	lw	a5,-900(a5)
	addi	s5,a5,-1
	blt	s5,zero,.L2428
	bgtu	s5,a5,.L2429
	bgeu	t1,t3,.L2430
.L2191:
	bltu	t1,s5,.L2193
	li	a4,1
	sub	a6,a4,a5
	add	a6,a6,t1
	blt	a6,zero,.L2431
	ble	a6,zero,.L2195
	mv	a6,a4
.L2195:
	li	a3,4096
	add	a3,s8,a3
	addi	a4,a6,812
	lw	a1,-800(a3)
	slli	a4,a4,2
	add	a4,s8,a4
	li	a2,2
	lw	t5,4(a4)
	bleu	a1,a2,.L2192
	li	a4,1
	sw	a4,-876(a3)
	bltu	t1,a5,.L2207
.L2198:
	lw	a5,0(s9)
	li	s6,2
	bleu	a5,s6,.L2432
.L2207:
	add	s5,t5,s10
	sw	s5,-136(s0)
	j	.L2205
.L2160:
	bltu	t1,t3,.L2162
	li	a5,4096
	add	a5,s8,a5
	lw	a2,-800(a5)
	li	a3,2
	lw	t5,-832(a5)
	bleu	a2,a3,.L2170
	li	a3,1
	sw	a3,-876(a5)
.L2170:
	lw	a5,0(s9)
	sltu	s5,t1,s5
	li	s7,2
	seqz	s5,s5
	bleu	a5,s7,.L2433
	bne	a4,s7,.L2173
	j	.L2243
.L1983:
	lbu	a3,63(s5)
	addi	s6,s6,3
	ble	a3,zero,.L2434
.L1997:
	lw	s7,.LC24
	lla	s9,CDC_GLOBAL_LOG_LEVEL
	mv	s11,s7
	j	.L1981
.L2120:
	bne	s7,zero,.L2131
	lw	a5,1112(s5)
	lw	a4,-468(s5)
	sub	a5,a5,a4
	bge	s10,a5,.L2131
	mv	s10,a5
.L2131:
	sw	s10,-136(s0)
	j	.L2118
.L2418:
	mv	s2,a5
	j	.L1956
.L2417:
	mv	s5,s10
	j	.L1955
.L2419:
	mv	a2,s10
	j	.L2010
.L2420:
	mv	s10,a5
	j	.L2011
.L2421:
	lw	s7,80(s7)
	j	.L2016
.L2383:
	mv	s2,a3
	j	.L1945
.L2430:
	li	a4,4096
	add	a4,s8,a4
	lw	t5,-836(a4)
.L2192:
	bltu	t1,a5,.L2207
	j	.L2198
.L2429:
	mv	s5,a5
	bltu	t1,t3,.L2191
	j	.L2430
.L2343:
	addi	s10,s10,-1
.L1979:
	li	a5,4096
	add	a5,s8,a5
	li	a4,1
	sw	s10,-136(s0)
	sw	a4,920(a5)
	j	.L1973
.L2428:
	li	s5,0
	bltu	t1,t3,.L2191
	j	.L2430
.L2162:
	bgeu	t1,s5,.L2164
	li	a5,4096
	add	a5,s8,a5
	sw	zero,-876(a5)
	li	a6,0
	li	s5,0
	li	t5,0
	j	.L2234
.L2426:
	li	a5,4096
	add	a5,s8,a5
	lw	t5,-824(a5)
	j	.L2170
.L2410:
	mv	s5,s10
	j	.L2377
.L2412:
	mv	a1,a0
	mv	a0,s9
	call	__mulsf3
	mv	a1,s11
	call	__divsf3
	j	.L1985
.L2409:
	bgeu	t1,t3,.L2202
	beq	s5,zero,.L2207
	li	a5,4096
	add	a5,s8,a5
	lw	a5,-1928(a5)
	bleu	a5,s10,.L2207
	add	s5,a5,s10
	srli	s5,s5,1
	j	.L2377
.L2406:
	mv	a0,s6
	call	__extendsfdf2
	lla	a5,.LC77
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	lla	a5,.LC220
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	call	__fixdfsi
	lw	t1,-148(s0)
	lw	t3,-152(s0)
	lw	t4,-156(s0)
	lw	a7,-160(s0)
	lw	t5,-164(s0)
	lw	a6,-168(s0)
	j	.L2183
.L2121:
	bne	s7,zero,.L2135
	lw	a5,1112(s5)
	lw	a4,-468(s5)
	sub	a5,a5,a4
	bge	s10,a5,.L2135
.L2373:
	mv	s10,a5
	j	.L2135
.L2382:
	srli	a5,a5,2
	j	.L1946
.L2388:
	bgtu	a5,a4,.L2108
.L2109:
	li	s5,4096
	add	s5,s8,s5
	lw	a5,920(s5)
	bne	a5,zero,.L2110
	lbu	a4,20(s8)
	li	a5,2
	bne	a4,a5,.L2110
	lw	a1,220(s5)
	lw	a0,-1384(s5)
	call	__mulsf3
	mv	a1,a0
	lw	a0,948(s5)
	call	__ltsf2
	bge	a0,zero,.L2110
	addi	a1,s0,-136
	mv	a0,s8
	call	rEncoderConfigVbr.constprop.0
	j	.L2110
.L2434:
	mv	a3,a4
	j	.L1997
.L2424:
	lw	a5,24(s8)
	ble	a5,zero,.L2353
.L2100:
	li	a5,4096
	add	s6,s8,a5
	lw	a1,.LC51
	lw	a0,948(s6)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	s7,a0
	lw	a0,40(s8)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s7
	call	__divsf3
	mv	s7,a0
	lw	a0,296(s6)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s7
	call	__mulsf3
	lw	a1,.LC24
	call	__addsf3
	call	__fixsfsi
	lw	a4,1112(s6)
	sub	a5,a4,a0
	bge	a5,s10,.L2103
	mv	a5,s10
.L2103:
	add	s10,a0,a4
	ble	s10,a5,.L2102
	mv	s10,a5
.L2102:
	sw	s10,-136(s0)
	li	a5,2
	bgtu	s11,a5,.L2061
	lw	a5,-148(s0)
	lla	a7,CDC_LOG_LEVEL_NAME
	sub	s6,s10,a5
	j	.L2005
.L2413:
	li	a5,1
	j	.L1988
.L2026:
	li	a1,2
	beq	s6,a1,.L2029
	li	a0,3
	ble	a2,a0,.L2029
	lw	a2,32(s8)
	addi	a5,a4,-1
	li	a7,1
	rem	a2,a2,a6
	lbu	a6,21(s8)
	bleu	a5,a7,.L2036
.L2045:
	beq	a6,a1,.L2037
	bgt	a2,a0,.L2038
.L2037:
	li	a5,4096
	add	a5,s8,a5
	lw	a5,-468(a5)
	li	a1,3
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a1,.L2053
	mv	a5,a1
.L2053:
	li	a4,4096
	add	a4,s8,a4
	lw	a1,1112(a4)
	sw	a5,-468(a4)
	add	a5,a5,a1
	add	a5,a5,a2
	bge	s10,a5,.L2054
	addi	a1,a1,1
	bge	a1,s10,.L2055
	mv	a1,s10
.L2055:
	mv	s10,a5
	ble	a5,a1,.L2054
	mv	s10,a1
.L2054:
	li	s7,4096
	add	s7,s8,s7
	li	a5,1
	sw	a5,924(s7)
	sw	zero,-508(s7)
	li	a5,2
	bleu	s11,a5,.L2057
	bne	t5,zero,.L2353
	lbu	a4,20(s8)
	bne	a4,a5,.L2353
	j	.L2100
.L2036:
	li	a5,4096
	add	a5,s8,a5
	lw	a7,-1076(a5)
	bgtu	a7,a1,.L2045
	beq	a7,zero,.L2045
	lw	a7,-1072(a5)
	bgtu	a7,a1,.L2045
	beq	a7,zero,.L2045
	lw	a5,-1068(a5)
	bgtu	a5,a1,.L2045
	beq	a5,zero,.L2050
	beq	a6,a1,.L2037
	li	a5,3
	ble	a2,a5,.L2037
	li	a5,4096
	add	a5,s8,a5
	lw	a5,-1204(a5)
	lw	a1,.LC208
	sw	t5,-164(s0)
	mv	a0,a5
	sw	a4,-160(s0)
	sw	t1,-168(s0)
	mv	s6,a5
	sw	a5,-156(s0)
	call	__gtsf2
	lw	a4,-160(s0)
	lw	t5,-164(s0)
	ble	a0,zero,.L2040
	lw	a1,.LC66
	mv	a0,s6
	call	__ltsf2
	lw	a4,-160(s0)
	lw	t5,-164(s0)
	lw	t1,-168(s0)
	bge	a0,zero,.L2040
.L2044:
	li	a5,4096
	add	a5,s8,a5
	lw	a3,-468(a5)
	bgt	a3,zero,.L2064
	li	a3,1
.L2064:
	li	a5,3
	ble	a3,a5,.L2065
	mv	a3,a5
.L2065:
	li	a5,4096
	add	a5,s8,a5
	lw	a4,-508(a5)
	lw	a1,.LC33
	sw	a3,-468(a5)
	mv	a0,t1
	sw	t5,-168(s0)
	sw	a3,-164(s0)
	sw	a4,-160(s0)
	sw	a5,-156(s0)
	call	__mulsf3
	lw	a5,-156(s0)
	mv	s6,a0
	lw	a2,356(a5)
	srli	a0,a2,31
	add	a0,a0,a2
	srai	a0,a0,1
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__ltsf2
	lw	a5,-156(s0)
	lw	a4,-160(s0)
	lw	a3,-164(s0)
	lw	t5,-168(s0)
	bge	a0,zero,.L2344
	lw	a3,-464(a5)
	li	a5,3
	remu	a7,a4,a3
	bleu	a7,a5,.L2069
	mv	a7,a5
.L2069:
	li	a5,4096
	add	a5,s8,a5
	lw	a2,-1928(a5)
	lw	a1,1112(a5)
	lw	a5,-152(s0)
	sub	s6,s10,a7
	sub	a5,a2,a5
	bgeu	a5,s6,.L2073
	mv	a5,s6
.L2073:
	addi	a2,a2,2
	bleu	a5,a2,.L2074
	mv	a5,a2
.L2074:
	addi	a2,a1,-1
	sub	a2,a2,s7
	bge	a5,a2,.L2075
	mv	a5,a2
.L2075:
	addi	a1,a1,3
	add	s10,a1,s7
	ble	s10,a5,.L2076
	mv	s10,a5
.L2076:
	li	a5,4096
	add	t1,s8,a5
	addi	a4,a4,1
	li	a5,1
	sw	a4,-508(t1)
	sw	a5,924(t1)
	li	t6,2
	bleu	s11,t6,.L2077
	bne	t5,zero,.L2353
	lbu	a5,20(s8)
	bne	a5,t6,.L2353
	j	.L2100
.L2057:
	sw	t5,-152(s0)
	lla	a7,CDC_LOG_LEVEL_NAME
	lw	a1,8(a7)
	li	a4,1942
	lla	a3,.LANCHOR0+1380
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a4,-1080(s7)
	lw	a2,1112(s7)
	lw	a1,24(s8)
	mv	a3,s10
	lla	a0,.LC207
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	t5,-152(s0)
	lw	s11,0(s9)
.L2029:
	bne	t5,zero,.L2102
.L2244:
	lbu	a4,20(s8)
	li	a5,2
	bne	a4,a5,.L2102
	lw	a5,24(s8)
	ble	a5,zero,.L2102
	j	.L2100
.L1986:
	addi	s6,s6,3
	mv	a3,s6
	lla	s9,CDC_GLOBAL_LOG_LEVEL
	bgt	s6,zero,.L1981
	li	a3,1
	j	.L1981
.L2425:
	li	s5,0
	j	.L2159
.L2019:
	lw	a3,100(a5)
	bgeu	a4,a3,.L2021
	lw	a5,112(a5)
	sw	a5,-152(s0)
	j	.L2020
.L2210:
	li	a5,39
	bleu	a7,a5,.L2209
	bleu	t4,s11,.L2209
	addi	s5,s5,1
	j	.L2211
.L2423:
	lw	a2,-1076(a5)
	bne	a2,a4,.L2025
	lw	a2,-1072(a5)
	bne	a2,a4,.L2025
	lw	t5,-1068(a5)
	addi	t5,t5,-4
	seqz	t5,t5
	j	.L2025
.L2407:
	li	a3,2
	li	a4,0
	bleu	a5,a3,.L2186
	li	a4,39
	sgtu	a4,a5,a4
	addi	a4,a4,1
	j	.L2186
.L2177:
	beq	s5,zero,.L2180
	li	a5,4096
	add	a5,s8,a5
	lw	a5,-1940(a5)
	bleu	a5,s10,.L2180
	add	s5,a5,s10
	srli	s5,s5,1
	j	.L2378
.L2021:
	lw	a3,104(a5)
	bgeu	a4,a3,.L2022
	lw	a5,116(a5)
	sw	a5,-152(s0)
	j	.L2020
.L2017:
	lw	a4,76(s7)
	bgeu	a5,a4,.L2018
	lw	s7,88(s7)
	j	.L2016
.L2193:
	li	a4,4096
	add	a4,s8,a4
	sw	zero,-876(a4)
	bltu	t1,a5,.L2207
	j	.L2198
.L2180:
	add	s5,t5,s10
	sw	s5,-136(s0)
	j	.L2179
.L2164:
	li	a3,3
	sub	a5,a3,t3
	add	a5,a5,t1
	not	a6,a5
	srai	a6,a6,31
	and	a6,a5,a6
	ble	a6,a3,.L2167
	mv	a6,a3
.L2167:
	addi	a3,a6,812
	slli	a3,a3,2
	add	a3,s8,a3
	li	a2,1
	lw	t5,4(a3)
	ble	a5,a2,.L2168
	li	a5,4096
	add	a5,s8,a5
	lw	a1,-800(a5)
	li	a3,2
	bleu	a1,a3,.L2168
	sw	a2,-876(a5)
.L2168:
	li	s5,1
	j	.L2234
.L2259:
	li	s5,0
	li	t5,0
	j	.L2157
.L2122:
	lw	a1,.LC51
	lw	a0,948(s5)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	a5,a0
	lw	a0,40(s8)
	sw	a5,-148(s0)
	call	__floatsisf
	mv	a1,a0
	lw	a0,-148(s0)
	call	__divsf3
	lbu	a5,62(s5)
	li	a4,100
	mv	s5,a0
	sub	a0,a4,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s5
	call	__mulsf3
	call	__fixsfsi
	j	.L2123
.L2022:
	lw	a5,120(a5)
	sw	a5,-152(s0)
	j	.L2020
.L2018:
	lw	s7,92(s7)
	j	.L2016
.L2241:
	li	a5,4096
	add	a5,s8,a5
	lw	a5,1112(a5)
	addi	a4,a5,2
	addi	a5,a5,1
	add	a4,a4,a3
	bge	a5,s10,.L2374
	mv	a5,s10
	j	.L2374
.L2431:
	li	a6,0
	j	.L2195
.L2389:
	addi	a1,s0,-136
	mv	a0,s8
	call	rEncoderConfigVbr.constprop.0
	lw	s6,244(s8)
	lw	s10,-136(s0)
	ble	s6,s10,.L2107
	lw	a1,220(s5)
	lw	a0,-1384(s5)
	call	__mulsf3
	mv	a1,a0
	lw	a0,948(s5)
	call	__gtsf2
	ble	a0,zero,.L2107
	sw	s6,-136(s0)
	mv	s10,s6
	j	.L2107
.L2247:
	li	s10,0
	j	.L1953
.L2345:
	mv	a0,s6
	sw	t5,-160(s0)
	call	__fixsfsi
	lw	t5,-160(s0)
	mv	s6,a0
	j	.L2088
.L2347:
	mv	a0,s10
	sw	t5,-156(s0)
	call	__fixsfsi
	lw	t5,-156(s0)
	mv	s10,a0
	j	.L2096
.L2028:
	lw	a5,-1072(a3)
	beq	a5,zero,.L2031
	li	a1,2
	beq	s6,a1,.L2029
	li	a5,3
	ble	a2,a5,.L2029
	lw	a2,32(s8)
	lbu	a0,21(s8)
	rem	a2,a2,a6
	beq	a0,a1,.L2037
	ble	a2,a5,.L2037
	j	.L2038
.L2348:
	mv	a0,s7
	sw	t5,-156(s0)
	call	__fixsfsi
	lw	t5,-156(s0)
	mv	s10,a0
	j	.L2096
.L2346:
	lw	a0,-160(s0)
	sw	t5,-164(s0)
	call	__fixsfsi
	lw	t5,-164(s0)
	mv	s6,a0
	j	.L2088
.L2344:
	lbu	a2,64(a5)
	bne	a2,zero,.L2070
	lw	a5,-464(a5)
	remu	a5,a4,a5
	bne	a5,zero,.L2371
.L2071:
	bleu	a3,a4,.L2072
	remu	a7,a4,a3
	j	.L2069
.L2257:
	li	a4,0
.L2371:
	li	a7,0
	j	.L2069
.L2031:
	lw	a5,-1068(a3)
	beq	a5,zero,.L2033
	li	a5,2
	beq	s6,a5,.L2029
	li	a1,3
	ble	a2,a1,.L2029
	lw	a2,32(s8)
	lbu	a1,21(s8)
	rem	a2,a2,a6
	beq	a1,a5,.L2037
	li	a5,3
.L2435:
	ble	a2,a5,.L2037
	j	.L2038
.L1991:
	lbu	a5,365(s5)
	bne	a5,zero,.L1993
	li	a3,4
	div	a3,s6,a3
	lw	a5,-468(s5)
	addi	s6,s6,3
	bgt	a3,zero,.L1981
	li	a3,1
	j	.L1981
.L2033:
	li	a5,2
	beq	s6,a5,.L2029
	li	a1,3
	ble	a2,a1,.L2029
	lw	a2,32(s8)
	lbu	a1,21(s8)
	rem	a2,a2,a6
	beq	a1,a5,.L2037
	li	a5,3
	ble	a2,a5,.L2037
	li	a5,4096
	add	a5,s8,a5
	lw	a2,-1044(a5)
	li	a5,1
	bgtu	a2,a5,.L2038
	j	.L2044
.L2070:
	li	a5,1
	li	a7,0
	beq	a2,a5,.L2071
	j	.L2069
.L2398:
	call	__stack_chk_fail
.L2072:
	slli	a5,a3,1
	bleu	a5,a4,.L2257
	remu	a5,a4,a3
	sub	a7,a3,a5
	j	.L2069
.L1993:
	lw	a5,-468(s5)
	lw	a0,-464(s5)
	addi	s6,s6,3
	sw	a5,-148(s0)
	call	__floatsisf
	mv	a1,s11
	call	__mulsf3
	call	__fixsfsi
	lw	a5,-148(s0)
	mv	a3,a0
	bgt	a0,zero,.L1981
	li	a3,1
	j	.L1981
.L2050:
	beq	a6,a1,.L2037
	li	a5,3
	j	.L2435
.L2422:
	sw	t1,-180(s0)
	lla	a7,CDC_LOG_LEVEL_NAME
	lw	a1,8(a7)
	li	a4,1913
	lla	a3,.LANCHOR0+1380
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	li	a2,4096
	add	a2,s8,a2
	lw	a7,-464(a2)
	lw	a6,-1068(a2)
	lw	a5,-1072(a2)
	lw	a4,-1076(a2)
	lw	a3,-1080(a2)
	lw	a0,-1204(a2)
	lw	a1,.LC33
	sw	a7,-176(s0)
	sw	a6,-172(s0)
	sw	a5,-168(s0)
	sw	a4,-164(s0)
	sw	a2,-160(s0)
	sw	a3,-156(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a2,-160(s0)
	lw	s11,24(s8)
	sw	a0,4(sp)
	lw	a2,-468(a2)
	lw	a7,-176(s0)
	lw	a6,-172(s0)
	lw	a5,-168(s0)
	lw	a4,-164(s0)
	lw	a3,-156(s0)
	mv	a1,s11
	sw	a2,0(sp)
	lla	a0,.LC206
	mv	a2,s10
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	t1,-180(s0)
	lw	s11,0(s9)
	j	.L2024
.L2385:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,330
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	li	s5,4096
	call	_printk
	add	s5,s8,s5
	lw	a1,.LC33
	lw	a0,-1204(s5)
	call	__mulsf3
	call	__fixsfsi
	lw	a3,-512(s5)
	lw	a2,-1080(s5)
	lw	a1,24(s8)
	mv	a5,a0
	mv	a4,s6
	lla	a0,.LC199
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1958
.L2139:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1958
	lla	a3,.LANCHOR0+1400
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	li	s5,4096
	add	a3,s8,s5
	lw	a5,-468(a3)
	lw	a4,-464(a3)
	lw	a2,1112(a3)
	lw	a1,24(s8)
	mv	a3,s10
	lla	a0,.LC213
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s6,0(s9)
	sw	s10,-136(s0)
	j	.L2118
.L2400:
	lla	a7,CDC_LOG_LEVEL_NAME
	lw	a1,8(a7)
	li	a4,1868
	lla	a3,.LANCHOR0+1360
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	mv	a0,s7
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s5,a0
	mv	a0,s11
	call	__mulsf3
	call	__fixsfsi
	li	a2,4096
	add	a2,s8,a2
	lw	a4,-468(a2)
	lw	a3,-464(a2)
	lw	a1,24(s8)
	lw	a2,-1080(a2)
	mv	a5,a0
	mv	a6,s5
	lla	a0,.LC203
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2001
.L2401:
	lla	a7,CDC_LOG_LEVEL_NAME
	lw	a1,8(a7)
	li	a4,4096
	addi	a4,a4,364
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a1,s10
	lla	a0,.LC204
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2002
.L2390:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,422
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a1,s10
	lla	a0,.LC214
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2140
.L2391:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,426
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	li	s6,4096
	lla	a0,.LC32
	call	_printk
	add	s5,s6,s5
	add	s6,s8,s6
	lbu	a4,-978(s5)
	lbu	a3,-980(s5)
	lw	a2,-984(s6)
	lw	a1,-1000(s6)
	mv	a5,s10
	lla	a0,.LC215
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2144
.L2411:
	lla	a6,CDC_LOG_LEVEL_NAME
	sw	t4,-156(s0)
	sw	t3,-152(s0)
	sw	t1,-148(s0)
	lw	a1,8(a6)
	li	a4,4096
	addi	a4,a4,184
	lla	a3,.LANCHOR0+1420
	lla	a2,.LC31
	lla	a0,.LC32
	li	s7,4096
	call	_printk
	add	s7,s8,s7
	lw	a5,-928(s7)
	lw	a3,-1928(s7)
	lw	a1,24(s8)
	mv	a2,s10
	mv	a4,s5
	lla	a0,.LC222
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	lla	a6,CDC_LOG_LEVEL_NAME
	bgtu	a5,s6,.L2213
	lw	a1,8(a6)
	li	a4,4096
	addi	a4,a4,186
	lla	a3,.LANCHOR0+1420
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	t1,-148(s0)
	lw	t3,-152(s0)
	lw	t4,-156(s0)
	lw	a6,-1932(s7)
	lw	a5,-1936(s7)
	lw	a2,-900(s7)
	lw	a1,24(s8)
	sltu	a3,t1,t3
	xori	a3,a3,1
	sgtu	a4,t4,s11
	lla	a0,.LC223
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2179
.L2397:
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,470
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,-1384(s3)
	lw	s6,-368(s3)
	call	__mulsf3
	call	__fixsfsi
	lbu	a1,-376(s3)
	mv	a2,a0
	mv	a3,s6
	lla	a0,.LC224
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	bgtu	a5,s4,.L1940
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,472
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a2,s2
	mv	a1,s1
	lla	a0,.LC225
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	bgtu	a5,s4,.L1940
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,473
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,44(s3)
	lw	a1,-512(s3)
	lla	a0,.LC226
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	bgtu	a5,s4,.L1940
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,475
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,948(s3)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,48(s3)
	mv	a2,a0
	lla	a0,.LC227
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	bgtu	a5,s4,.L1940
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,477
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,52(s3)
	lla	a0,.LC228
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	bgtu	a5,s4,.L1940
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,478
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,-560(s3)
	lw	a1,40(s3)
	lla	a0,.LC229
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	bgtu	a5,s4,.L1940
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,480
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,-520(s3)
	lw	a1,32(s3)
	lla	a0,.LC230
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	bgtu	a5,s4,.L1940
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,482
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,-544(s3)
	lw	a1,924(s3)
	lla	a0,.LC231
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L1940
.L2396:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,460
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	mv	a1,s5
	lla	a0,.LC214
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	j	.L2219
.L2012:
	lla	a7,CDC_LOG_LEVEL_NAME
	lw	a1,8(a7)
	li	a4,4096
	addi	a4,a4,369
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	sw	a7,-148(s0)
	li	s6,4096
	call	_printk
	add	a4,s8,s6
	lw	a5,-1080(a4)
	lw	a6,-468(a4)
	lw	a3,1112(a4)
	lbu	a2,21(s8)
	lw	a1,24(s8)
	mv	a4,s10
	lla	a0,.LC205
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a4,252(s8)
	li	a5,1
	lw	a7,-148(s0)
	beq	a4,a5,.L2004
	lw	a5,0(s9)
	bgtu	a5,s5,.L1966
	li	s5,0
	li	s6,0
	j	.L2005
.L2097:
	sw	t5,-156(s0)
	lla	a7,CDC_LOG_LEVEL_NAME
	lw	a1,8(a7)
	li	a4,1981
	lla	a3,.LANCHOR0+1380
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a6,-152(s0)
	lw	a5,-508(s7)
	lw	a4,1112(s7)
	lw	a3,-1080(s7)
	lw	a1,24(s8)
	mv	a2,s10
	lla	a0,.LC211
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	t5,-156(s0)
	lw	s11,0(s9)
	j	.L2029
.L2174:
	sw	t5,-160(s0)
	sw	t3,-152(s0)
	sw	t4,-156(s0)
	sw	t1,-148(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	li	a4,4096
	addi	a4,a4,115
	lla	a3,.LANCHOR0+1420
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	t1,-148(s0)
	lw	a1,24(s8)
	mv	a3,s10
	mv	a4,t1
	mv	a2,s10
	lla	a0,.LC218
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lbu	a4,20(s8)
	li	s7,4096
	add	s7,s8,s7
	li	a5,2
	lw	s7,-896(s7)
	lw	t1,-148(s0)
	lw	t3,-152(s0)
	lw	t5,-160(s0)
	beq	a4,a5,.L2175
	lw	t4,-156(s0)
	li	a6,0
	j	.L2234
.L2433:
	sw	t5,-160(s0)
	sw	t4,-156(s0)
	sw	t3,-152(s0)
	sw	t1,-148(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	lla	a2,.LC31
	addi	a4,a4,108
	lla	a3,.LANCHOR0+1420
	lla	a0,.LC32
	call	_printk
	lbu	a5,20(s8)
	lw	a1,24(s8)
	lw	t1,-148(s0)
	lw	t3,-152(s0)
	lw	t4,-156(s0)
	lw	t5,-160(s0)
	lla	a2,.LC193
	beq	a5,s7,.L2172
	lla	a2,.LC194
.L2172:
	li	a5,4096
	add	a5,s8,a5
	lw	a7,-1928(a5)
	lw	a5,-876(a5)
	mv	a4,t5
	mv	a3,t1
	sw	a5,0(sp)
	mv	a6,s10
	li	a5,0
	lla	a0,.LC217
	sw	t4,-160(s0)
	sw	t3,-156(s0)
	sw	t5,-152(s0)
	sw	t1,-148(s0)
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lbu	a4,20(s8)
	lw	t1,-148(s0)
	lw	t5,-152(s0)
	lw	t3,-156(s0)
	lw	t4,-160(s0)
	j	.L2157
.L2415:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1591
	lla	a3,.LANCHOR0+1304
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	addi	a1,s10,-2
	seqz	a1,a1
	mv	a2,s2
	lla	a0,.LC195
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s9)
	sw	a5,-148(s0)
	j	.L1952
.L2077:
	lla	t0,CDC_LOG_LEVEL_NAME
	lw	a1,8(t0)
	li	a4,1967
	lla	a3,.LANCHOR0+1380
	lla	a2,.LC31
	lla	a0,.LC32
	sw	t5,-160(s0)
	sw	t1,-164(s0)
	sw	a7,-156(s0)
	call	_printk
	lw	t1,-164(s0)
	lw	a1,24(s8)
	lw	a7,-156(s0)
	lbu	a2,64(t1)
	lw	a6,-508(t1)
	lw	a5,-468(t1)
	lw	a4,-464(t1)
	lw	a3,-1080(t1)
	lla	a0,.LC209
	sw	a2,0(sp)
	mv	a2,s10
	sw	t1,-156(s0)
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s11,0(s9)
	li	t6,2
	lw	t1,-156(s0)
	lw	t5,-160(s0)
	lla	t0,CDC_LOG_LEVEL_NAME
	bleu	s11,t6,.L2436
	beq	t5,zero,.L2244
	j	.L2353
.L2414:
	lla	a7,CDC_LOG_LEVEL_NAME
	lw	a1,8(a7)
	li	a4,1851
	lla	a3,.LANCHOR0+1360
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	li	a5,4096
	add	a5,s8,a5
	lw	a0,948(a5)
	lw	a1,.LC51
	lw	s5,40(s8)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	mv	a2,s5
	lla	a0,.LC202
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s6,36(s8)
	j	.L1990
.L2436:
	lw	a1,8(t0)
	li	a4,1970
	lla	a3,.LANCHOR0+1380
	lla	a2,.LC31
	lla	a0,.LC32
	sw	t5,-156(s0)
	sw	t1,-160(s0)
	call	_printk
	lw	t1,-160(s0)
	lw	a2,-152(s0)
	mv	a5,s7
	lw	a4,1112(t1)
	lw	a1,-1928(t1)
	mv	a3,s6
	lla	a0,.LC210
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	t5,-156(s0)
	lw	s11,0(s9)
	j	.L2029
.L2427:
	sltu	s5,t1,s5
	lw	a6,-168(s0)
	seqz	s5,s5
	j	.L2232
.L2392:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,438
	lla	a3,.LANCHOR0+1332
	lla	a2,.LC31
	lla	a0,.LC32
	li	s5,4096
	call	_printk
	add	s5,s8,s5
	lw	a0,948(s5)
	lw	a1,.LC51
	call	__mulsf3
	call	__extendsfdf2
	mv	a5,a1
	lw	a2,-260(s5)
	lw	a1,24(s8)
	mv	a4,a0
	mv	a3,s6
	lla	a0,.LC216
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2149
	.size	VbrOptGetTargetBitsAndQp, .-VbrOptGetTargetBitsAndQp
	.align	1
	.globl	clipVbrOptParamRange
	.type	clipVbrOptParamRange, @function
clipVbrOptParamRange:
	addi	sp,sp,-80
	li	a5,4096
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	ra,76(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	sw	s11,28(sp)
	add	a5,a0,a5
	addi	s0,sp,80
	lw	a1,-344(a5)
	lw	a2,-340(a5)
	lw	a3,-336(a5)
	lw	a4,-384(a5)
	snez	a1,a1
	snez	a2,a2
	snez	a3,a3
	sw	a1,-344(a5)
	sw	a2,-340(a5)
	sw	a3,-336(a5)
	lw	s10,-1340(a5)
	lw	s11,-1336(a5)
	mv	s1,a0
	bgt	a4,zero,.L2438
	li	a4,1
.L2438:
	li	a3,4096
	blt	a4,a3,.L2439
	addi	a4,a3,-1
.L2439:
	li	a3,4096
	sw	a4,-384(a5)
	add	a4,s1,a3
	lw	a5,-380(a4)
	bgt	a5,zero,.L2440
	li	a5,1
.L2440:
	li	a3,10
	ble	a5,a3,.L2441
	mv	a5,a3
.L2441:
	li	a3,4096
	sw	a5,-380(a4)
	add	a3,s1,a3
	lw	a5,-328(a3)
	bgt	a5,zero,.L2442
	li	a5,1
.L2442:
	li	a4,16
	ble	a5,a4,.L2443
	mv	a5,a4
.L2443:
	li	a4,4096
	sw	a5,-328(a3)
	add	a4,s1,a4
	lw	a5,-324(a4)
	bgt	a5,zero,.L2444
	li	a5,1
.L2444:
	li	a3,16
	ble	a5,a3,.L2445
	mv	a5,a3
.L2445:
	li	a3,4096
	sw	a5,-324(a4)
	add	a3,s1,a3
	lw	a5,-320(a3)
	bge	a5,s11,.L2446
	mv	a5,s11
.L2446:
	ble	a5,s10,.L2447
	mv	a5,s10
.L2447:
	li	a4,4096
	sw	a5,-320(a3)
	add	a4,s1,a4
	lw	a5,-316(a4)
	bge	a5,s11,.L2448
	mv	a5,s11
.L2448:
	ble	a5,s10,.L2449
	mv	a5,s10
.L2449:
	li	a3,4096
	sw	a5,-316(a4)
	add	a3,s1,a3
	lw	a5,-312(a3)
	bgt	a5,zero,.L2450
	li	a5,1
.L2450:
	li	a4,8
	ble	a5,a4,.L2451
	mv	a5,a4
.L2451:
	li	a4,4096
	sw	a5,-312(a3)
	add	a4,s1,a4
	lw	a5,-308(a4)
	bgt	a5,zero,.L2452
	li	a5,1
.L2452:
	li	a3,15
	ble	a5,a3,.L2453
	mv	a5,a3
.L2453:
	li	a3,4096
	sw	a5,-308(a4)
	add	a3,s1,a3
	lw	a5,-304(a3)
	bgt	a5,zero,.L2454
	li	a5,1
.L2454:
	li	a4,7
	ble	a5,a4,.L2455
	mv	a5,a4
.L2455:
	li	a4,4096
	sw	a5,-304(a3)
	add	a4,s1,a4
	lw	a5,-268(a4)
	bgt	a5,zero,.L2456
	li	a5,1
.L2456:
	li	a3,1024
	ble	a5,a3,.L2457
	mv	a5,a3
.L2457:
	li	a3,4096
	sw	a5,-268(a4)
	add	a3,s1,a3
	lw	a5,-264(a3)
	bgt	a5,zero,.L2458
	li	a5,1
.L2458:
	li	a4,16
	ble	a5,a4,.L2459
	mv	a5,a4
.L2459:
	li	a4,4096
	mv	a2,a4
	addi	a2,a2,-268
	addi	a4,a4,-300
	sw	a5,-264(a3)
	add	a4,s1,a4
	add	a2,s1,a2
	li	a1,128
.L2462:
	lw	a5,0(a4)
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a1,.L2461
	li	a5,128
.L2461:
	sw	a5,0(a4)
	addi	a4,a4,4
	bne	a4,a2,.L2462
	li	a5,4096
	add	a5,s1,a5
	lw	s2,-248(a5)
	lw	s8,.LC49
	mv	a0,s2
	mv	a1,s8
	call	__gtsf2
	mv	a4,s8
	bgt	a0,zero,.L2463
	mv	a1,zero
	mv	a0,s2
	call	__ltsf2
	mv	a4,zero
	blt	a0,zero,.L2463
	mv	a4,s2
.L2463:
	li	a5,4096
	add	a5,s1,a5
	lw	s3,-244(a5)
	lw	s2,.LC24
	sw	a4,-248(a5)
	mv	a0,s3
	mv	a1,s2
	call	__gtsf2
	mv	a4,s2
	bgt	a0,zero,.L2467
	mv	a1,zero
	mv	a0,s3
	call	__ltsf2
	mv	a4,zero
	blt	a0,zero,.L2467
	mv	a4,s3
.L2467:
	li	a5,4096
	mv	s3,a5
	mv	s5,a5
	lw	s4,.LC186
	add	a5,s1,a5
	addi	s3,s3,-240
	addi	s5,s5,-232
	sw	a4,-244(a5)
	add	s3,s1,s3
	add	s5,s1,s5
.L2487:
	lw	s6,0(s3)
	mv	a1,s4
	mv	a0,s6
	call	__gtsf2
	mv	a5,s4
	bgt	a0,zero,.L2471
	mv	a1,zero
	mv	a0,s6
	call	__ltsf2
	mv	a5,zero
	blt	a0,zero,.L2471
	mv	a5,s6
.L2471:
	lw	s6,8(s3)
	sw	a5,0(s3)
	mv	a1,s4
	mv	a0,s6
	call	__gtsf2
	mv	a5,s4
	bgt	a0,zero,.L2475
	mv	a1,zero
	mv	a0,s6
	call	__ltsf2
	mv	a5,zero
	blt	a0,zero,.L2475
	mv	a5,s6
.L2475:
	lw	s6,16(s3)
	sw	a5,8(s3)
	mv	a1,s4
	mv	a0,s6
	call	__gtsf2
	mv	a5,s4
	bgt	a0,zero,.L2479
	mv	a1,zero
	mv	a0,s6
	call	__ltsf2
	mv	a5,zero
	blt	a0,zero,.L2479
	mv	a5,s6
.L2479:
	lw	s6,24(s3)
	sw	a5,16(s3)
	mv	a1,s4
	mv	a0,s6
	call	__gtsf2
	mv	a5,s4
	bgt	a0,zero,.L2483
	mv	a1,zero
	mv	a0,s6
	call	__ltsf2
	mv	a5,zero
	blt	a0,zero,.L2483
	mv	a5,s6
.L2483:
	sw	a5,24(s3)
	addi	s3,s3,4
	bne	s3,s5,.L2487
	li	s7,4096
	mv	s9,s7
	addi	s9,s9,-112
	lw	s6,.LC232
	lw	s5,.LC233
	addi	s7,s7,-176
	add	a5,s1,s9
	add	s7,s1,s7
	sw	a5,-68(s0)
.L2488:
	addi	s9,s7,-32
.L2501:
	lw	s3,0(s9)
	mv	a1,s6
	mv	a0,s3
	call	__gtsf2
	mv	a4,s6
	bgt	a0,zero,.L2489
	mv	a1,zero
	mv	a0,s3
	call	__ltsf2
	mv	a4,zero
	blt	a0,zero,.L2489
	mv	a4,s3
.L2489:
	lw	s3,64(s9)
	sw	a4,0(s9)
	mv	a1,s2
	mv	a0,s3
	call	__gtsf2
	mv	a4,s2
	bgt	a0,zero,.L2493
	mv	a1,zero
	mv	a0,s3
	call	__ltsf2
	mv	a4,zero
	blt	a0,zero,.L2493
	mv	a4,s3
.L2493:
	lw	s3,128(s9)
	sw	a4,64(s9)
	mv	a1,s5
	mv	a0,s3
	call	__gtsf2
	mv	a4,s5
	bgt	a0,zero,.L2497
	mv	a1,zero
	mv	a0,s3
	call	__ltsf2
	mv	a4,zero
	blt	a0,zero,.L2497
	mv	a4,s3
.L2497:
	sw	a4,128(s9)
	addi	s9,s9,4
	bne	s9,s7,.L2501
	lw	a5,-68(s0)
	addi	s7,s9,32
	bne	s7,a5,.L2488
	li	a4,4096
	add	a4,s1,a4
	lw	a5,-1356(a4)
	blt	a5,zero,.L2748
	ble	a5,zero,.L2504
	li	a5,1
.L2504:
	li	a3,4096
	sw	a5,-1356(a4)
	add	a3,s1,a3
	li	a5,1
	sw	a5,-256(a3)
	lw	s5,36(s1)
	lw	a4,-252(a3)
	addi	s5,s5,-1
	ble	a4,zero,.L2749
.L2505:
	ble	a4,s5,.L2506
	mv	a4,s5
.L2506:
	li	a5,4096
	sw	a4,-252(a3)
	add	a5,s1,a5
	lbu	a1,-376(a5)
	lbu	a2,-364(a5)
	lw	a4,-372(a5)
	snez	a1,a1
	snez	a2,a2
	li	a3,106496
	sb	a1,-376(a5)
	sb	a2,-364(a5)
	addi	a3,a3,-1639
	bgeu	a4,a3,.L2507
	mv	a4,a3
.L2507:
	li	a3,104857600
	bleu	a4,a3,.L2508
	mv	a4,a3
.L2508:
	li	a3,4096
	sw	a4,-372(a5)
	add	a4,s1,a3
	lw	a5,-368(a4)
	li	a3,10
	bgeu	a5,a3,.L2509
	mv	a5,a3
.L2509:
	li	a3,120
	bleu	a5,a3,.L2510
	mv	a5,a3
.L2510:
	li	a3,4096
	sw	a5,-368(a4)
	add	a5,s1,a3
	lw	s6,212(a5)
	lw	s3,.LC234
	mv	a0,s6
	mv	a1,s3
	call	__gtsf2
	bgt	a0,zero,.L2511
	mv	a1,zero
	mv	a0,s6
	call	__ltsf2
	mv	s3,zero
	blt	a0,zero,.L2511
	mv	s3,s6
.L2511:
	li	a5,4096
	add	a5,s1,a5
	lw	s6,216(a5)
	sw	s3,212(a5)
	mv	a1,s4
	mv	a0,s6
	call	__gtsf2
	mv	a4,s4
	bgt	a0,zero,.L2515
	mv	a1,zero
	mv	a0,s6
	call	__ltsf2
	mv	a4,zero
	blt	a0,zero,.L2515
	mv	a4,s6
.L2515:
	li	a5,4096
	add	a5,s1,a5
	lw	s3,220(a5)
	sw	a4,216(a5)
	mv	a1,s4
	mv	a0,s3
	call	__gtsf2
	mv	a3,s4
	bgt	a0,zero,.L2519
	mv	a1,zero
	mv	a0,s3
	call	__ltsf2
	mv	a3,zero
	blt	a0,zero,.L2519
	mv	a3,s3
.L2519:
	li	a4,4096
	add	a4,s1,a4
	lw	a5,208(a4)
	sw	a3,220(a4)
	bgt	a5,zero,.L2523
	li	a5,1
.L2523:
	li	a4,8
	ble	a5,a4,.L2524
	mv	a5,a4
.L2524:
	li	s3,4096
	addi	s3,s3,224
	li	a4,4096
	add	s3,s1,s3
	slli	s7,a5,2
	add	a4,s1,a4
	add	s7,s3,s7
	sw	a5,208(a4)
.L2533:
	lw	s6,0(s3)
	mv	a1,s4
	mv	a0,s6
	call	__gtsf2
	mv	a4,a0
	mv	a1,zero
	mv	a0,s6
	mv	a5,s4
	bgt	a4,zero,.L2525
	call	__ltsf2
	mv	a5,zero
	blt	a0,zero,.L2525
	mv	a5,s6
.L2525:
	lw	s6,32(s3)
	sw	a5,0(s3)
	mv	a1,s2
	mv	a0,s6
	call	__gtsf2
	mv	a4,a0
	mv	a1,zero
	mv	a0,s6
	mv	a5,s2
	bgt	a4,zero,.L2529
	call	__ltsf2
	mv	a5,zero
	blt	a0,zero,.L2529
	mv	a5,s6
.L2529:
	sw	a5,32(s3)
	addi	s3,s3,4
	bne	s3,s7,.L2533
	li	a5,4096
	add	a5,s1,a5
	lbu	a4,300(a5)
	lbu	a3,301(a5)
	li	a2,20
	snez	a4,a4
	sb	a4,300(a5)
	mv	a4,a3
	bgeu	a3,a2,.L2534
	mv	a4,a2
.L2534:
	andi	a2,a4,0xff
	li	a3,51
	bleu	a2,a3,.L2535
	mv	a4,a3
.L2535:
	li	a3,4096
	sb	a4,301(a5)
	add	a5,s1,a3
	lbu	a4,302(a5)
	li	a3,2
	mv	a2,a4
	bleu	a4,a3,.L2536
	mv	a2,a3
.L2536:
	li	a3,4096
	sb	a2,302(a5)
	add	a3,s1,a3
	lhu	a4,304(a3)
	li	a2,4
	mv	a5,a4
	bgeu	a4,a2,.L2537
	mv	a5,a2
.L2537:
	slli	a2,a5,16
	srli	a2,a2,16
	li	a4,512
	bleu	a2,a4,.L2538
	mv	a5,a4
.L2538:
	li	a4,4096
	sh	a5,304(a3)
	add	a4,s1,a4
	lhu	a3,306(a4)
	mv	a5,a3
	bne	a3,zero,.L2539
	li	a5,1
.L2539:
	slli	a2,a5,16
	srli	a2,a2,16
	li	a3,1023
	bleu	a2,a3,.L2540
	mv	a5,a3
.L2540:
	li	a3,4096
	sh	a5,306(a4)
	add	a5,s1,a3
	lw	s6,308(a5)
	lw	s3,.LC93
	mv	a0,s6
	mv	a1,s3
	call	__gtsf2
	mv	s7,s3
	bgt	a0,zero,.L2541
	lw	s7,.LC83
	mv	a0,s6
	mv	a1,s7
	call	__ltsf2
	blt	a0,zero,.L2541
	mv	s7,s6
.L2541:
	li	a5,4096
	add	a5,s1,a5
	lw	s6,312(a5)
	sw	s7,308(a5)
	mv	a1,s3
	mv	a0,s6
	call	__gtsf2
	bgt	a0,zero,.L2545
	lw	s7,.LC83
	mv	a0,s6
	mv	a1,s7
	call	__ltsf2
	mv	s3,s7
	blt	a0,zero,.L2545
	mv	s3,s6
.L2545:
	li	a5,4096
	add	a5,s1,a5
	lbu	a4,292(a5)
	lbu	a3,290(a5)
	sw	s3,312(a5)
	snez	a4,a4
	sb	a4,292(a5)
	li	a4,2
	mv	a2,a3
	bleu	a3,a4,.L2549
	mv	a2,a4
.L2549:
	li	a4,4096
	sb	a2,290(a5)
	add	a4,s1,a4
	lw	a3,296(a4)
	li	a5,5
	bleu	a3,a5,.L2550
	mv	a3,a5
.L2550:
	li	a5,4096
	sw	a3,296(a4)
	add	a5,s1,a5
	lw	a4,-260(a5)
	lw	a2,-356(a5)
	li	a1,10
	not	a3,a4
	snez	a2,a2
	srai	a3,a3,31
	sw	a2,-356(a5)
	and	a4,a4,a3
	ble	a4,a1,.L2552
	mv	a4,a1
.L2552:
	li	a3,4096
	sw	a4,-260(a5)
	add	a4,s1,a3
	lw	a5,-628(a4)
	bgeu	a5,s10,.L2553
	mv	a5,s10
.L2553:
	bleu	a5,s11,.L2554
	mv	a5,s11
.L2554:
	li	a3,4096
	sw	a5,-628(a4)
	add	a5,s1,a3
	lw	s3,-16(a5)
	mv	a1,s8
	mv	a0,s3
	call	__gtsf2
	mv	a4,s8
	bgt	a0,zero,.L2555
	mv	a1,zero
	mv	a0,s3
	call	__ltsf2
	mv	a4,zero
	blt	a0,zero,.L2555
	mv	a4,s3
.L2555:
	li	a5,4096
	add	a5,s1,a5
	lw	s3,-12(a5)
	sw	a4,-16(a5)
	mv	a1,s8
	mv	a0,s3
	call	__gtsf2
	bgt	a0,zero,.L2559
	mv	a1,zero
	mv	a0,s3
	call	__ltsf2
	mv	s8,zero
	blt	a0,zero,.L2559
	mv	s8,s3
.L2559:
	li	a5,4096
	add	a5,s1,a5
	lw	s6,-8(a5)
	lw	s3,.LC235
	sw	s8,-12(a5)
	mv	a0,s6
	mv	a1,s3
	call	__gtsf2
	bgt	a0,zero,.L2563
	mv	a1,s2
	mv	a0,s6
	call	__ltsf2
	mv	s3,s2
	blt	a0,zero,.L2563
	mv	s3,s6
.L2563:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-360(a5)
	lw	a4,32(a5)
	sw	s3,-8(a5)
	snez	a3,a3
	sw	a3,-360(a5)
	li	a3,2
	bgeu	a4,a3,.L2567
	mv	a4,a3
.L2567:
	bleu	a4,s5,.L2568
	mv	a4,s5
.L2568:
	li	a3,4096
	sw	a4,32(a5)
	add	a3,s1,a3
	lw	a5,36(a3)
	bne	a5,zero,.L2569
	li	a5,1
.L2569:
	bleu	a5,s5,.L2570
	mv	a5,s5
.L2570:
	li	a4,4096
	sw	a5,36(a3)
	add	a5,s1,a4
	lw	a4,40(a5)
	li	a3,2
	bleu	a4,a3,.L2571
	mv	a4,a3
.L2571:
	li	a3,4096
	sw	a4,40(a5)
	add	a3,s1,a3
	lw	a5,52(a3)
	li	a4,-10
	bge	a5,a4,.L2572
	mv	a5,a4
.L2572:
	li	a4,10
	ble	a5,a4,.L2573
	mv	a5,a4
.L2573:
	li	a4,4096
	sw	a5,52(a3)
	add	a4,s1,a4
	lw	a5,44(a4)
	bne	a5,zero,.L2574
	li	a5,1
.L2574:
	bleu	a5,s5,.L2575
	mv	a5,s5
.L2575:
	li	a3,4096
	sw	a5,44(a4)
	add	a3,s1,a3
	lw	a4,48(a3)
	bgeu	a4,s11,.L2576
	mv	a4,s11
.L2576:
	bleu	a4,s10,.L2577
	mv	a4,s10
.L2577:
	li	a5,4096
	sw	a4,48(a3)
	add	a5,s1,a5
	lbu	a3,60(a5)
	lbu	a4,61(a5)
	lbu	a2,62(a5)
	snez	a3,a3
	snez	a4,a4
	sb	a3,60(a5)
	sb	a4,61(a5)
	li	a3,100
	mv	a4,a2
	bleu	a2,a3,.L2578
	mv	a4,a3
.L2578:
	li	a3,4096
	sb	a4,62(a5)
	add	a3,s1,a3
	lbu	a4,63(a3)
	mv	a5,a4
	bne	a4,zero,.L2579
	li	a5,1
.L2579:
	andi	a2,a5,0xff
	li	a4,5
	bleu	a2,a4,.L2580
	mv	a5,a4
.L2580:
	li	a4,4096
	sb	a5,63(a3)
	add	a4,s1,a4
	lbu	a1,64(a4)
	lbu	a3,65(a4)
	li	a5,4096
	mv	a2,a5
	snez	a1,a1
	snez	a3,a3
	addi	a5,a5,68
	addi	a2,a2,80
	sb	a1,64(a4)
	sb	a3,65(a4)
	add	a5,s1,a5
	add	a2,s1,a2
	li	a1,51
.L2583:
	lw	a3,0(a5)
	bleu	a3,a1,.L2581
	li	a3,51
.L2581:
	lw	a4,28(a5)
	sw	a3,0(a5)
	bleu	a4,a1,.L2582
	li	a4,51
.L2582:
	sw	a4,28(a5)
	addi	a5,a5,4
	bne	a2,a5,.L2583
	li	a5,4096
	mv	a1,a5
	addi	a1,a1,96
	addi	a5,a5,80
	add	a5,s1,a5
	add	a1,s1,a1
	li	a2,10
.L2586:
	lw	a3,0(a5)
	bleu	a3,a2,.L2584
	li	a3,10
.L2584:
	lw	a4,28(a5)
	sw	a3,0(a5)
	bleu	a4,a2,.L2585
	li	a4,10
.L2585:
	sw	a4,28(a5)
	addi	a5,a5,4
	bne	a1,a5,.L2586
	li	a5,4096
	add	a5,s1,a5
	lw	s3,56(a5)
	mv	a1,s4
	mv	a0,s3
	call	__gtsf2
	bgt	a0,zero,.L2587
	mv	a1,zero
	mv	a0,s3
	call	__ltsf2
	mv	s4,zero
	blt	a0,zero,.L2587
	mv	s4,s3
.L2587:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-348(a5)
	li	s3,4096
	mv	a4,s3
	snez	a3,a3
	addi	s3,s3,128
	addi	a4,a4,160
	sw	s4,56(a5)
	sw	a3,-348(a5)
	add	s3,s1,s3
	add	s4,s1,a4
	li	s7,-10
	li	s6,10
.L2597:
	lw	s8,48(s3)
	mv	a1,s2
	mv	a0,s8
	call	__gtsf2
	mv	a5,a0
	mv	a1,zero
	mv	a0,s8
	mv	a4,s2
	bgt	a5,zero,.L2591
	call	__ltsf2
	mv	a4,zero
	blt	a0,zero,.L2591
	mv	a4,s8
.L2591:
	lw	a5,0(s3)
	sw	a4,48(s3)
	bge	a5,s7,.L2595
	li	a5,-10
.L2595:
	ble	a5,s6,.L2596
	li	a5,10
.L2596:
	sw	a5,0(s3)
	addi	s3,s3,4
	bne	s4,s3,.L2597
	li	a4,4096
	mv	a2,a4
	addi	a2,a2,176
	addi	a4,a4,160
	add	a4,s1,a4
	add	a2,s1,a2
.L2600:
	lw	a5,0(a4)
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,s5,.L2599
	mv	a5,s5
.L2599:
	sw	a5,0(a4)
	addi	a4,a4,4
	bne	a2,a4,.L2600
	li	a3,4096
	add	a3,s1,a3
	lw	a5,124(a3)
	bne	a5,zero,.L2601
	li	a5,1
.L2601:
	bleu	a5,s5,.L2602
	mv	a5,s5
.L2602:
	li	a4,4096
	sw	a5,124(a3)
	add	a5,s1,a4
	lw	a3,-352(a5)
	addi	a4,a4,-2
	li	a0,4096
	snez	a3,a3
	add	a4,s1,a4
	addi	a0,a0,13
	sw	a3,-352(a5)
	add	a0,s1,a0
	mv	a5,a4
.L2605:
	lbu	a3,1(a5)
	lbu	a1,0(a5)
	mv	a2,a3
	bgeu	a3,a1,.L2603
	mv	a2,a1
.L2603:
	lbu	a3,17(a5)
	lbu	a1,16(a5)
	sb	a2,1(a5)
	mv	a2,a3
	bgeu	a3,a1,.L2604
	mv	a2,a1
.L2604:
	sb	a2,17(a5)
	addi	a5,a5,1
	bne	a0,a5,.L2605
	li	a3,4096
	add	a3,s1,a3
	lbu	a5,316(a3)
	lbu	a2,317(a3)
	li	a0,4
	snez	a5,a5
	sb	a5,316(a3)
	mv	a1,a2
	bleu	a2,a0,.L2606
	mv	a1,a0
.L2606:
	li	a5,4096
	sb	a1,317(a3)
	add	a5,s1,a5
	lw	a2,320(a5)
	lw	a3,324(a5)
	li	a1,-6
	snez	a2,a2
	sw	a2,320(a5)
	bge	a3,a1,.L2607
	mv	a3,a1
.L2607:
	li	a2,10
	ble	a3,a2,.L2608
	mv	a3,a2
.L2608:
	li	a2,4096
	sw	a3,324(a5)
	add	a5,s1,a2
	lw	a2,328(a5)
	li	a3,50
	bleu	a2,a3,.L2609
	mv	a2,a3
.L2609:
	li	a3,4096
	sw	a2,328(a5)
	add	a3,s1,a3
	lw	a2,332(a3)
	li	a5,50
	bleu	a2,a5,.L2610
	mv	a2,a5
.L2610:
	li	a5,4096
	sw	a2,332(a3)
	add	a5,s1,a5
	lw	a3,344(a5)
	lbu	a1,336(a5)
	li	a0,5
	not	a2,a3
	snez	a1,a1
	srai	a2,a2,31
	sb	a1,336(a5)
	and	a3,a3,a2
	ble	a3,a0,.L2612
	mv	a3,a0
.L2612:
	li	a2,4096
	sw	a3,344(a5)
	add	a3,s1,a2
	lw	a5,348(a3)
	li	a1,10
	not	a2,a5
	srai	a2,a2,31
	and	a5,a5,a2
	ble	a5,a1,.L2614
	mv	a5,a1
.L2614:
	li	a2,4096
	sw	a5,348(a3)
	add	a2,s1,a2
	lw	a5,352(a2)
	li	a1,200
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a1,.L2616
	mv	a5,a1
.L2616:
	li	a3,4096
	sw	a5,352(a2)
	add	a3,s1,a3
	lbu	a5,337(a3)
	li	a1,3
	mv	a2,a5
	bleu	a5,a1,.L2617
	mv	a2,a1
.L2617:
	li	a5,4096
	sb	a2,337(a3)
	add	a5,s1,a5
	lbu	a2,360(a5)
	lw	a3,356(a5)
	li	a1,100
	snez	a2,a2
	sb	a2,360(a5)
	bge	a3,a1,.L2618
	mv	a3,a1
.L2618:
	li	a2,300
	ble	a3,a2,.L2619
	mv	a3,a2
.L2619:
	li	a2,4096
	sw	a3,356(a5)
	add	a5,s1,a2
	lbu	a3,361(a5)
	li	a1,51
	mv	a2,a3
	bleu	a3,a1,.L2620
	mv	a2,a1
.L2620:
	li	a3,4096
	sb	a2,361(a5)
	add	a3,s1,a3
	lbu	a5,362(a3)
	li	a1,51
	mv	a2,a5
	bleu	a5,a1,.L2621
	mv	a2,a1
.L2621:
	li	a5,4096
	sb	a2,362(a3)
	add	a5,s1,a5
	lbu	a3,363(a5)
	li	a1,100
	mv	a2,a3
	bleu	a3,a1,.L2622
	mv	a2,a1
.L2622:
	li	a3,4096
	sb	a2,363(a5)
	add	a3,s1,a3
	lbu	a2,364(a3)
	lbu	a5,366(a3)
	lw	a1,368(a3)
	snez	a2,a2
	snez	a5,a5
	sb	a5,366(a3)
	sb	a2,364(a3)
	li	a5,2
	bleu	a1,a5,.L2623
	mv	a1,a5
.L2623:
	li	a5,4096
	sw	a1,368(a3)
	add	a5,s1,a5
	lw	a0,372(a5)
	lbu	a1,-4(a5)
	lbu	a3,-3(a5)
	li	a2,4096
	snez	a0,a0
	snez	a3,a3
	snez	a1,a1
	addi	a2,a2,376
	sb	a3,-3(a5)
	sw	a0,372(a5)
	sb	a1,-4(a5)
	add	a2,s1,a2
	li	a3,1
	li	a6,6
	li	t3,12
	li	t1,-7
	li	a7,7
.L2631:
	lbu	a5,1(a4)
	lbu	a0,0(a4)
	mv	a1,a5
	bgeu	a5,a0,.L2624
	mv	a1,a0
.L2624:
	lbu	a5,17(a4)
	lbu	a0,16(a4)
	sb	a1,1(a4)
	mv	a1,a5
	bgeu	a5,a0,.L2625
	mv	a1,a0
.L2625:
	sb	a1,17(a4)
	bgt	a3,a6,.L2626
	lw	a5,0(a2)
	bge	a5,t1,.L2627
	li	a5,-7
.L2627:
	ble	a5,a7,.L2628
	li	a5,7
.L2628:
	sw	a5,0(a2)
	addi	a3,a3,1
	addi	a4,a4,1
	addi	a2,a2,4
	j	.L2631
.L2626:
	addi	a3,a3,1
	addi	a4,a4,1
	addi	a2,a2,4
	bne	a3,t3,.L2631
	li	a5,4096
	add	a5,s1,a5
	lw	a3,400(a5)
	li	a4,2
	bleu	a3,a4,.L2632
	mv	a3,a4
.L2632:
	li	a4,4096
	sw	a3,400(a5)
	add	a5,s1,a4
	lbu	a5,404(a5)
	li	a4,10
	mv	a3,a5
	bgeu	a5,a4,.L2633
	mv	a3,a4
.L2633:
	andi	a2,a3,0xff
	li	a5,51
	bleu	a2,a5,.L2634
	mv	a3,a5
	mv	a2,a5
.L2634:
	li	a5,4096
	add	a5,s1,a5
	lbu	a1,405(a5)
	sb	a3,404(a5)
	mv	a4,a1
	bgeu	a1,a2,.L2635
	mv	a4,a3
.L2635:
	andi	a2,a4,0xff
	li	a3,50
	bleu	a2,a3,.L2636
	mv	a4,a3
.L2636:
	li	a3,4096
	sb	a4,405(a5)
	add	a3,s1,a3
	lw	a4,476(a3)
	li	a2,1000
	not	a5,a4
	srai	a5,a5,31
	and	a4,a4,a5
	ble	a4,a2,.L2638
	mv	a4,a2
.L2638:
	li	a5,4096
	sw	a4,476(a3)
	add	a5,s1,a5
	lbu	a4,406(a5)
	lbu	a3,407(a5)
	li	a1,51
	snez	a4,a4
	sb	a4,406(a5)
	mv	a2,a3
	bleu	a3,a1,.L2639
	mv	a2,a1
.L2639:
	li	a4,4096
	sb	a2,407(a5)
	add	a5,s1,a4
	lbu	a4,408(a5)
	li	a2,51
	mv	a3,a4
	bleu	a4,a2,.L2640
	mv	a3,a2
.L2640:
	li	a4,4096
	sb	a3,408(a5)
	add	a5,s1,a4
	lw	a4,412(a5)
	bgt	a4,zero,.L2641
	li	a4,1
.L2641:
	li	a5,100
	ble	a4,a5,.L2642
	mv	a4,a5
.L2642:
	li	a3,4096
	add	a3,s1,a3
	lw	a5,416(a3)
	sw	a4,412(a3)
	bge	a5,a4,.L2643
	mv	a5,a4
.L2643:
	li	a4,100
	ble	a5,a4,.L2644
	mv	a5,a4
.L2644:
	li	a3,4096
	add	a3,s1,a3
	lw	a4,420(a3)
	sw	a5,416(a3)
	bge	a4,a5,.L2645
	mv	a4,a5
.L2645:
	li	a5,100
	ble	a4,a5,.L2646
	mv	a4,a5
.L2646:
	li	a3,4096
	add	a3,s1,a3
	lw	a5,424(a3)
	sw	a4,420(a3)
	bge	a5,a4,.L2647
	mv	a5,a4
.L2647:
	li	a4,100
	ble	a5,a4,.L2648
	mv	a5,a4
.L2648:
	li	a3,4096
	add	a3,s1,a3
	lw	a4,428(a3)
	sw	a5,424(a3)
	bge	a4,a5,.L2649
	mv	a4,a5
.L2649:
	li	a5,300
	ble	a4,a5,.L2650
	mv	a4,a5
.L2650:
	li	a3,4096
	add	a3,s1,a3
	lw	a5,432(a3)
	sw	a4,428(a3)
	bge	a5,a4,.L2651
	mv	a5,a4
.L2651:
	li	a4,300
	ble	a5,a4,.L2652
	mv	a5,a4
.L2652:
	li	a3,4096
	add	a3,s1,a3
	lw	a4,436(a3)
	sw	a5,432(a3)
	bge	a4,a5,.L2653
	mv	a4,a5
.L2653:
	li	a2,300
	ble	a4,a2,.L2654
	mv	a4,a2
.L2654:
	li	a2,4096
	sw	a4,436(a3)
	add	a3,s1,a2
	lw	a4,440(a3)
	bge	a4,a5,.L2655
	mv	a4,a5
.L2655:
	mv	a5,a4
	li	a4,300
	ble	a5,a4,.L2656
	mv	a5,a4
.L2656:
	li	a4,4096
	sw	a5,440(a3)
	add	a5,s1,a4
	lw	a5,444(a5)
	li	a3,0
	bge	a5,zero,.L2657
	mv	a3,a5
	li	a5,-20
	blt	a3,a5,.L2750
.L2657:
	li	a4,4096
	add	a4,s1,a4
	lw	a5,448(a4)
	sw	a3,444(a4)
	bge	a5,a3,.L2659
	mv	a5,a3
.L2659:
	li	a4,5
	ble	a5,a4,.L2660
	mv	a5,a4
.L2660:
	li	a3,4096
	add	a3,s1,a3
	lw	a4,452(a3)
	sw	a5,448(a3)
	bge	a4,a5,.L2661
	mv	a4,a5
.L2661:
	li	a5,5
	ble	a4,a5,.L2662
	mv	a4,a5
.L2662:
	li	a3,4096
	add	a3,s1,a3
	lw	a5,456(a3)
	sw	a4,452(a3)
	bge	a5,a4,.L2663
	mv	a5,a4
.L2663:
	li	a4,5
	ble	a5,a4,.L2664
	mv	a5,a4
.L2664:
	li	a4,4096
	sw	a5,456(a3)
	add	a5,s1,a4
	lw	a5,460(a5)
	li	a3,20
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a3,.L2666
	mv	a5,a3
.L2666:
	li	a3,4096
	add	a3,s1,a3
	lw	a4,464(a3)
	sw	a5,460(a3)
	bge	a4,a5,.L2667
	mv	a4,a5
.L2667:
	li	a5,20
	ble	a4,a5,.L2668
	mv	a4,a5
.L2668:
	li	a3,4096
	add	a3,s1,a3
	lw	a5,468(a3)
	sw	a4,464(a3)
	bge	a5,a4,.L2669
	mv	a5,a4
.L2669:
	li	a2,20
	ble	a5,a2,.L2670
	mv	a5,a2
.L2670:
	li	a2,4096
	sw	a5,468(a3)
	add	a3,s1,a2
	lw	a5,472(a3)
	bge	a5,a4,.L2671
	mv	a5,a4
.L2671:
	li	a4,20
	ble	a5,a4,.L2672
	mv	a5,a4
.L2672:
	sw	a5,472(a3)
	mv	a0,s1
	call	clipAvbrParam
	mv	a0,s1
	call	clipCvbrParam
	lw	s2,68(s1)
	li	a0,4096
	addi	a0,a0,760
	mv	a1,s2
	add	a0,s1,a0
	call	clipCbrParam
	li	a0,4096
	addi	a0,a0,624
	mv	a1,s2
	add	a0,s1,a0
	call	clipCbrParam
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
.L2749:
	mv	a4,a5
	j	.L2505
.L2750:
	mv	a3,a5
	j	.L2657
.L2748:
	li	a5,0
	j	.L2504
	.size	clipVbrOptParamRange, .-clipVbrOptParamRange
	.section	.rodata.str1.4
	.align	2
.LC240:
	.string	"tmpRate = %d, max_instaneousBR = %d, peroid_instaneousBR= %d\n"
	.align	2
.LC241:
	.string	"ExceedTarBrRatio = %d, SmallTarBrRatio = %d, recodeExceedTarBrRatio = %d\n"
	.align	2
.LC244:
	.string	"bitRate:%d, maxKeyItl:%d, frameRate:%d, idrPerByte:%d, IFrameSizeTh:%d"
	.text
	.align	1
	.globl	VbrOptSetDefault
	.type	VbrOptSetDefault, @function
VbrOptSetDefault:
	addi	sp,sp,-208
	sw	ra,204(sp)
	sw	s0,200(sp)
	sw	s1,196(sp)
	addi	s0,sp,208
	sw	s2,192(sp)
	sw	s3,188(sp)
	sw	s4,184(sp)
	sw	s5,180(sp)
	sw	s6,176(sp)
	sw	s7,172(sp)
	sw	s8,168(sp)
	sw	s9,164(sp)
	sw	s10,160(sp)
	sw	s11,156(sp)
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	lla	s1,.LANCHOR0
	mv	s2,a0
	call	setVbrOptKeyParamDefaultVal
	lw	a5,1444(s1)
	lw	t2,1448(s1)
	lw	t0,1452(s1)
	lw	t6,1456(s1)
	lw	t5,1460(s1)
	lw	t4,1464(s1)
	lw	t3,1468(s1)
	lw	t1,1472(s1)
	lw	a7,1476(s1)
	lw	a6,1480(s1)
	lw	a4,1500(s1)
	lw	a2,1492(s1)
	lw	a3,1496(s1)
	lw	a1,1488(s1)
	lw	a0,1484(s1)
	sw	a5,-164(s0)
	lw	a5,1504(s1)
	sw	t2,-160(s0)
	sw	t0,-156(s0)
	sw	t6,-152(s0)
	sw	t5,-148(s0)
	sw	t4,-144(s0)
	sw	t3,-140(s0)
	sw	t1,-136(s0)
	sw	a7,-132(s0)
	sw	a6,-128(s0)
	sw	a4,-108(s0)
	sw	a2,-116(s0)
	sw	a3,-112(s0)
	sw	a5,-104(s0)
	sw	a1,-120(s0)
	sw	a0,-124(s0)
	lw	s4,40(s2)
	li	s3,4096
	add	s3,s2,s3
	mv	a0,s4
	call	__floatsisf
	lw	a1,.LC64
	li	s7,1
	lla	s8,.LC24
	call	__mulsf3
	lw	a1,.LC64
	li	s6,4096
	addi	s6,s6,208
	call	__mulsf3
	mv	s5,a0
	sb	s7,-376(s3)
	mv	a0,s4
	sb	s7,-364(s3)
	call	__floatsidf
	lla	a5,.LC236
	lw	a2,0(a5)
	lw	a3,4(a5)
	lla	s4,.LC149
	add	s6,s2,s6
	call	__muldf3
	call	__fixdfsi
	sw	a0,-372(s3)
	call	__floatunsisf
	lw	a1,.LC64
	call	__mulsf3
	lw	a1,.LC64
	call	__mulsf3
	lw	a5,0(s4)
	lw	a1,.LC53
	lw	a2,0(s8)
	li	a4,1048576
	addi	a4,a4,32
	li	a3,4
	sw	a4,304(s3)
	sw	a3,208(s3)
	sw	a5,212(s3)
	sw	a5,216(s3)
	sw	a5,220(s3)
	sw	a0,-1384(s3)
	sw	a1,308(s3)
	sw	a2,312(s3)
	addi	a1,s0,-164
	li	a2,16
	addi	a0,s6,16
	call	memcpy
	addi	a0,s6,48
	addi	a1,s0,-132
	li	a2,16
	call	memcpy
	lw	a4,36(s2)
	li	a5,12288
	li	a3,2
	addi	a5,a5,-768
	sh	a5,300(s3)
	sw	a4,-368(s3)
	sh	zero,290(s3)
	sb	zero,292(s3)
	sb	s7,288(s3)
	sw	a3,296(s3)
	sb	a3,302(s3)
	lw	a3,44(s2)
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,a3,a5
	srai	a3,a3,31
	srai	a5,a5,6
	sub	a5,a5,a3
	div	a5,a4,a5
	bgt	a5,zero,.L2752
	mv	a5,s7
.L2752:
	li	a4,10
	ble	a5,a4,.L2753
	mv	a5,a4
.L2753:
	li	a4,4096
	sb	a5,289(s3)
	add	s3,s2,a4
	lw	a5,-1380(s3)
	li	a4,2
	bleu	a5,a4,.L2754
	addi	a5,a5,-3
	li	a4,3
	bgtu	a5,a4,.L2755
	lw	a5,.LC65
	lw	a4,0(s8)
	sw	a5,216(s3)
	sw	a4,212(s3)
	sw	a5,220(s3)
.L2755:
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	s4,0(s3)
	li	s6,2
	bleu	s4,s6,.L2819
.L2764:
	lla	a5,.LANCHOR0+1544
	addi	a4,s0,-132
	lla	a3,.LANCHOR0+1608
.L2765:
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
	bne	a5,a3,.L2765
	li	s3,4096
	mv	a0,s3
	li	a4,3
	add	s3,s2,s3
	li	a5,48
	li	s5,1
	addi	a0,a0,-624
	sw	a4,-260(s3)
	sw	a5,-628(s3)
	sw	zero,-356(s3)
	sw	s5,-632(s3)
	add	a0,s2,a0
	li	a2,64
	addi	a1,s0,-132
	call	memcpy
	lw	a5,.LC26
	lw	s7,-1380(s3)
	lw	a3,.LC242
	lw	a4,.LC82
	sw	a5,-8(s3)
	addi	a5,s7,-1
	sw	a3,-16(s3)
	sw	a4,-12(s3)
	sw	a5,-196(s0)
	bgtu	a5,s5,.L2766
	lw	a5,-1340(s3)
	sw	s5,-356(s3)
	addi	a5,a5,-3
	sw	a5,-628(s3)
.L2766:
	lw	a1,1608(s1)
	lw	a2,1612(s1)
	lw	a3,1616(s1)
	lw	a4,1620(s1)
	lw	a5,1624(s1)
	lw	s5,40(s2)
	lw	t3,1628(s1)
	lw	t1,1632(s1)
	lw	a7,1636(s1)
	lw	a6,1640(s1)
	sw	a1,-164(s0)
	sw	a2,-160(s0)
	lw	a1,1644(s1)
	lw	a2,1648(s1)
	sw	a3,-156(s0)
	sw	a4,-152(s0)
	lw	a3,1652(s1)
	lw	a4,1656(s1)
	sw	a5,-148(s0)
	lw	a5,1660(s1)
	mv	a0,s5
	sw	t3,-144(s0)
	sw	t1,-140(s0)
	sw	a7,-132(s0)
	sw	a6,-128(s0)
	sw	a2,-120(s0)
	sw	a3,-116(s0)
	sw	a4,-112(s0)
	sw	a5,-108(s0)
	sw	a1,-124(s0)
	call	__floatsisf
	lw	a1,.LC64
	li	s9,4096
	mv	s3,s9
	call	__mulsf3
	lw	a1,.LC64
	add	s3,s2,s3
	li	s11,1
	call	__mulsf3
	lw	a3,.LC49
	li	a1,36
	li	a2,-6
	li	a4,56688640
	li	a5,256
	mv	s6,a0
	addi	s9,s9,32
	li	a0,6
	li	s10,3
	add	s9,s2,s9
	sw	a0,32(s3)
	sw	a1,48(s3)
	sw	a2,52(s3)
	sw	a3,56(s3)
	sw	a4,60(s3)
	sh	a5,64(s3)
	sw	zero,-560(s3)
	sw	zero,-552(s3)
	sw	zero,-548(s3)
	sb	zero,66(s3)
	sw	s11,-360(s3)
	sw	s11,40(s3)
	add	a0,s9,a1
	li	a2,28
	addi	a1,s0,-164
	sw	s10,-516(s3)
	sw	s10,36(s3)
	sw	s10,44(s3)
	call	memcpy
	addi	a0,s9,64
	addi	a1,s0,-132
	li	a2,28
	call	memcpy
	beq	s7,zero,.L2767
	lw	a4,-196(s0)
	li	a5,5
	bgtu	a4,a5,.L2768
	li	a2,-4
	li	a3,40
	li	a4,8
	sw	a5,32(s3)
	sw	a2,52(s3)
	sw	a3,48(s3)
	sw	a4,44(s3)
.L2768:
	lw	a5,1664(s1)
	lw	a6,1668(s1)
	lw	a0,1672(s1)
	lw	a1,1676(s1)
	lw	a2,1680(s1)
	lw	a3,1684(s1)
	lw	a4,1688(s1)
	sw	a5,-164(s0)
	lw	a5,1700(s1)
	lw	t1,1692(s1)
	lw	a7,1696(s1)
	sw	a6,-160(s0)
	sw	a0,-156(s0)
	lw	a6,1704(s1)
	lw	a0,1708(s1)
	sw	a1,-152(s0)
	sw	a2,-148(s0)
	lw	a1,1712(s1)
	lw	a2,1716(s1)
	sw	a3,-144(s0)
	sw	a4,-140(s0)
	lw	a3,1720(s1)
	lw	a4,1724(s1)
	li	s3,4096
	sw	a5,-128(s0)
	addi	s3,s3,124
	li	a5,4096
	add	s11,s2,a5
	sw	t1,-136(s0)
	sw	a7,-132(s0)
	sw	a6,-124(s0)
	sw	a3,-108(s0)
	sw	a4,-104(s0)
	li	s8,1
	add	s3,s2,s3
	sw	a0,-120(s0)
	sw	a1,-116(s0)
	sw	a2,-112(s0)
	sw	s8,-180(s0)
	li	a5,6
	addi	a1,s0,-164
	li	s9,2
	li	s10,10
	li	a2,32
	addi	a0,s3,52
	sw	s8,-348(s11)
	sw	a5,-172(s0)
	sw	s9,-176(s0)
	sw	s10,-168(s0)
	call	memcpy
	addi	a1,s0,-132
	li	a2,32
	addi	a0,s3,4
	call	memcpy
	addi	a1,s0,-180
	li	a2,16
	addi	a0,s3,36
	call	memcpy
	lw	a0,840(s1)
	lw	a2,844(s1)
	lw	a4,860(s1)
	lw	a5,864(s1)
	lw	t1,836(s1)
	lw	a7,848(s1)
	lw	a6,852(s1)
	lw	a3,856(s1)
	addi	a1,s0,-132
	sw	a0,-128(s0)
	sw	a2,-124(s0)
	sw	s10,124(s11)
	li	a2,16
	sw	s8,-352(s11)
	addi	a0,s11,-2
	sw	a4,-108(s0)
	sw	a5,-104(s0)
	sw	t1,-132(s0)
	sw	a7,-120(s0)
	sw	a6,-116(s0)
	sw	a3,-112(s0)
	call	memcpy
	addi	a1,s0,-116
	addi	a0,s11,14
	li	a2,16
	call	memcpy
	li	a5,45
	li	a4,513
	sw	s8,320(s11)
	sw	s9,324(s11)
	sh	a4,316(s11)
	sw	a5,328(s11)
	sw	a5,332(s11)
	beq	s7,zero,.L2776
	lw	a4,-196(s0)
	li	a5,5
	bgtu	a4,a5,.L2777
	sw	zero,320(s11)
.L2777:
	slli	s5,s5,1
	srai	s1,s5,31
	andi	s1,s1,7
	add	s1,s1,s5
	li	a5,4096
	add	a5,s2,a5
	li	a2,3
	li	a3,20
	li	a4,256
	srai	s1,s1,3
	sw	a2,348(a5)
	sw	a3,352(a5)
	sh	a4,336(a5)
	sw	zero,344(a5)
	mv	a0,s1
	call	__floatunsidf
	lla	a5,.LC243
	lw	a2,0(a5)
	lw	a3,4(a5)
	lla	s9,.LC220
	addi	s7,s1,-20
	call	__muldf3
	lw	s3,4(s9)
	lw	s5,0(s9)
	mv	s8,a0
	mv	a3,s3
	mv	a2,s5
	mv	s6,a1
	call	__ltdf2
	blt	a0,zero,.L2791
	mv	s5,s8
	mv	s3,s6
.L2791:
	mv	a0,s7
	call	__floatunsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s3
	call	__ltdf2
	bge	a0,zero,.L2789
	lw	a2,0(s9)
	lw	a3,4(s9)
	mv	a0,s8
	mv	a1,s6
	call	__ltdf2
	li	s7,5
	blt	a0,zero,.L2789
	mv	a0,s8
	mv	a1,s6
	call	__fixunsdfsi
	mv	s7,a0
.L2789:
	li	s3,4096
	li	a5,2826240
	add	s3,s2,s3
	addi	a5,a5,1792
	li	a4,1
	li	a3,130
	sw	a5,360(s3)
	sw	s7,340(s3)
	sw	a3,356(s3)
	sh	a4,364(s3)
	sb	a4,366(s3)
	li	a5,2
	bleu	s4,a5,.L2820
.L2794:
	mv	a0,s2
	call	setClassfiyParaDefaultVal
	mv	a0,s2
	call	SetAdaptQpLitDefaultParam
	mv	a0,s2
	call	SetAvbrDefalutParam
	mv	a0,s2
	call	SetCvbrDefalutParam
	mv	a0,s2
	call	SetCbrDefalutAdvanceParam
	mv	a0,s2
	call	clipVbrOptParamRange
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2821
	lw	ra,204(sp)
	lw	s0,200(sp)
	lw	s1,196(sp)
	lw	s2,192(sp)
	lw	s3,188(sp)
	lw	s4,184(sp)
	lw	s5,180(sp)
	lw	s6,176(sp)
	lw	s7,172(sp)
	lw	s8,168(sp)
	lw	s9,164(sp)
	lw	s10,160(sp)
	lw	s11,156(sp)
	addi	sp,sp,208
	jr	ra
.L2776:
	lw	a5,8(s2)
	li	a4,2000
	lw	a1,.LC149
	slli	a5,a5,4
	mv	a0,s6
	bgtu	a5,a4,.L2779
	call	__ltsf2
	bge	a0,zero,.L2815
	sw	zero,324(s11)
	j	.L2777
.L2754:
	mv	a0,s5
	call	__extendsfdf2
	lla	a5,.LC237
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	s7,a0
	mv	s6,a1
	call	__ltdf2
	blt	a0,zero,.L2759
	lla	a5,.LC238
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s7
	mv	a1,s6
	call	__ltdf2
	bge	a0,zero,.L2810
	lw	a5,.LC65
	sw	a5,216(s3)
.L2759:
	li	s3,4096
	add	s3,s2,s3
	lw	a5,-956(s3)
	li	a4,348
	addi	a5,a5,-601
	bleu	a5,a4,.L2755
	lw	a0,212(s3)
	lla	s4,.LC90
	call	__extendsfdf2
	lw	a2,0(s4)
	lw	a3,4(s4)
	call	__subdf3
	call	__truncdfsf2
	mv	a5,a0
	lw	a0,216(s3)
	sw	a5,212(s3)
	call	__extendsfdf2
	lw	a2,0(s4)
	lw	a3,4(s4)
	call	__subdf3
	call	__truncdfsf2
	mv	a5,a0
	lw	a0,220(s3)
	sw	a5,216(s3)
	call	__extendsfdf2
	lw	a2,0(s4)
	lw	a3,4(s4)
	call	__subdf3
	call	__truncdfsf2
	sw	a0,220(s3)
	j	.L2755
.L2767:
	lw	a1,.LC65
	mv	a0,s6
	call	__ltsf2
	blt	a0,zero,.L2822
	lw	a1,.LC67
	mv	a0,s6
	call	__ltsf2
	bge	a0,zero,.L2813
	li	a3,-4
	li	a4,37
	li	a5,92
	sw	s10,32(s3)
	sb	s11,61(s3)
	sw	a3,52(s3)
	sw	a4,48(s3)
	sb	a5,62(s3)
	j	.L2768
.L2822:
	li	a3,-3
	li	a4,40
	li	a5,5
	sw	a3,52(s3)
	sw	a4,48(s3)
	sw	a5,44(s3)
	j	.L2768
.L2779:
	call	__ltsf2
	li	a5,43
	sw	s8,324(s11)
	sw	a5,332(s11)
	sw	a5,328(s11)
	blt	a0,zero,.L2777
	lw	a4,68(s2)
	li	a5,3
	bne	a4,a5,.L2777
	li	a5,42
	sw	a5,328(s11)
	sw	a5,332(s11)
	j	.L2777
.L2815:
	lw	a1,.LC67
	mv	a0,s6
	call	__ltsf2
	blt	a0,zero,.L2823
	lw	a1,.LC68
	mv	a0,s6
	call	__ltsf2
	bge	a0,zero,.L2777
	li	a5,42
	li	a4,-2
	sw	a5,332(s11)
	sw	a5,328(s11)
	sw	a4,324(s11)
	lw	a4,68(s2)
	li	a5,3
	bne	a4,a5,.L2777
	li	a5,40
	sw	zero,324(s11)
	sw	a5,328(s11)
	sw	a5,332(s11)
	j	.L2777
.L2813:
	lw	a1,.LC68
	mv	a0,s6
	call	__ltsf2
	bge	a0,zero,.L2768
	li	a5,2
	li	a3,-3
	li	a4,95
	sb	s11,61(s3)
	sw	a5,32(s3)
	sw	a5,44(s3)
	sw	a3,52(s3)
	sb	a4,62(s3)
	lw	a5,68(s2)
	bne	a5,s10,.L2768
	li	a4,-5
	sw	a5,32(s3)
	sw	a5,44(s3)
	sw	a4,52(s3)
	j	.L2768
.L2810:
	lw	a1,.LC68
	mv	a0,s5
	call	__ltsf2
	bge	a0,zero,.L2759
	lw	a4,.LC65
	lw	a3,0(s8)
	li	a5,3
	sw	a4,216(s3)
	sw	a3,220(s3)
	lw	a4,68(s2)
	bne	a4,a5,.L2759
	lw	a4,0(s4)
	lw	a5,.LC239
	sw	a4,220(s3)
	sw	a5,212(s3)
	j	.L2759
.L2823:
	li	a5,-1
	sw	a5,324(s11)
	lw	a4,68(s2)
	li	a5,3
	bne	a4,a5,.L2777
	li	a5,44
	li	a4,-4
	sw	a4,324(s11)
	sw	a5,328(s11)
	sw	a5,332(s11)
	j	.L2777
.L2821:
	call	__stack_chk_fail
.L2819:
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,8(s8)
	li	a4,4096
	addi	a4,a4,-979
	lla	a3,.LANCHOR0+1508
	lla	a2,.LC31
	lla	a0,.LC32
	li	s7,4096
	call	_printk
	add	s7,s2,s7
	lw	a1,.LC33
	lw	a0,-1384(s7)
	lw	s9,-368(s7)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s4,a0
	mv	a0,s5
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	mv	a2,s4
	mv	a3,s9
	lla	a0,.LC240
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s4,0(s3)
	bgtu	s4,s6,.L2764
	lw	a1,8(s8)
	li	a4,4096
	addi	a4,a4,-977
	lla	a3,.LANCHOR0+1508
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC33
	lw	a0,220(s7)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s5,a0
	lw	a0,216(s7)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	s4,a0
	lw	a0,212(s7)
	call	__mulsf3
	call	__fixsfsi
	mv	a1,a0
	mv	a2,s4
	mv	a3,s5
	lla	a0,.LC241
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s4,0(s3)
	j	.L2764
.L2820:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1101
	lla	a3,.LANCHOR0+1728
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a5,340(s3)
	lw	a3,44(s2)
	lw	a2,36(s2)
	lw	a1,40(s2)
	mv	a4,s1
	lla	a0,.LC244
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2794
	.size	VbrOptSetDefault, .-VbrOptSetDefault
	.section	.rodata.str1.4
	.align	2
.LC250:
	.string	"aw_p_x1: %d, aw_p_x2: %d"
	.align	2
.LC251:
	.string	"aw_bitRate: %d"
	.text
	.align	1
	.globl	initRcSequence
	.type	initRcSequence, @function
initRcSequence:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s6,20(sp)
	sw	s7,16(sp)
	addi	s0,sp,48
	lla	a5,.LC77
	mv	s1,a0
	lw	a0,524(a0)
	lw	s6,0(a5)
	lw	s7,4(a5)
	li	a3,0
	li	a4,0
	li	a5,-2147483648
	addi	a5,a5,-1
	sw	a3,1912(s1)
	sw	a4,1916(s1)
	sw	a3,1992(s1)
	sw	a4,1996(s1)
	sw	zero,1928(s1)
	sw	zero,1952(s1)
	sw	zero,1960(s1)
	sw	zero,1964(s1)
	sw	zero,1968(s1)
	sw	zero,1972(s1)
	sw	zero,576(s1)
	sw	zero,580(s1)
	sw	zero,1860(s1)
	sw	zero,1856(s1)
	sw	zero,1920(s1)
	sw	zero,1924(s1)
	sw	zero,1848(s1)
	sw	zero,1844(s1)
	sw	zero,1884(s1)
	sw	zero,1876(s1)
	sw	a3,2000(s1)
	sw	a4,2004(s1)
	sw	a5,1944(s1)
	sw	a5,1948(s1)
	sw	zero,1864(s1)
	sw	a0,536(s1)
	sw	s6,1904(s1)
	sw	s7,1908(s1)
	sw	s6,1896(s1)
	sw	s7,1900(s1)
	call	__extendsfdf2
	sw	a0,1824(s1)
	sw	a1,1828(s1)
	li	a2,168
	mv	s4,a0
	mv	s3,a1
	sw	zero,1832(s1)
	li	a1,0
	sw	zero,1836(s1)
	sw	s6,616(s1)
	sw	s7,620(s1)
	sw	zero,624(s1)
	sw	zero,628(s1)
	addi	a0,s1,632
	call	memset
	addi	a0,s1,1472
	li	a2,336
	li	a1,0
	call	memset
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-1988(a5)
	li	a4,47
	sw	a3,1988(s1)
	lw	s2,-1984(a5)
	addi	a5,s2,-2
	bleu	a5,a4,.L2825
	sw	s8,12(sp)
	sw	s9,8(sp)
	lw	s6,2032(s1)
	lw	s7,2036(s1)
	mv	a0,s6
	call	__floatunsisf
	lw	a1,528(s1)
	call	__mulsf3
	mv	s2,a0
	mv	a0,s7
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s2
	call	__mulsf3
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s3
	call	__divdf3
	lla	a5,.LC98
	lw	s8,0(a5)
	lw	s9,4(a5)
	mv	s4,a0
	mv	a2,s8
	mv	a3,s9
	mv	s3,a1
	call	__ledf2
	bgt	a0,zero,.L2853
	li	a5,4096
	addi	a5,a5,-256
	li	s2,35
	beq	s6,a5,.L2865
.L2864:
	lw	s8,12(sp)
	lw	s9,8(sp)
.L2825:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-2000(a5)
	bge	a5,s2,.L2838
	mv	a5,s2
.L2838:
	li	a4,4096
	add	a4,s1,a4
	lw	a4,-2004(a4)
	ble	a5,a4,.L2839
	mv	a5,a4
.L2839:
	lla	s3,kmalloc_caches
	lw	a0,36(s3)
	li	s2,4096
	add	s2,s1,s2
	li	a1,4096
	sw	a5,-1984(s2)
	sw	a5,-1980(s2)
	addi	a1,a1,-576
	li	a2,336
	call	kmalloc_trace
	sw	a0,-1868(s2)
	li	a2,336
	li	a1,0
	call	memset
	lw	a0,52(s3)
	li	a2,8192
	li	a1,4096
	addi	a2,a2,-2024
	addi	a1,a1,-576
	call	kmalloc_trace
	li	a2,8192
	sw	a0,-1864(s2)
	addi	a2,a2,-2024
	li	a1,0
	call	memset
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s3)
	li	s2,2
	bleu	a5,s2,.L2866
.L2841:
	lw	ra,44(sp)
	lw	s0,40(sp)
	li	a5,4096
	add	s1,s1,a5
	lw	a0,-1980(s1)
	lw	s2,32(sp)
	lw	s1,36(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s6,20(sp)
	lw	s7,16(sp)
	addi	sp,sp,48
	jr	ra
.L2853:
	lla	a5,.LC245
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s4
	mv	a1,s3
	call	__ledf2
	ble	a0,zero,.L2867
	lla	a5,.LC243
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s4
	mv	a1,s3
	call	__ledf2
	li	a5,4096
	addi	a5,a5,-256
	ble	a0,zero,.L2833
	li	s2,10
	bne	s6,a5,.L2864
	li	a5,4096
	addi	a5,a5,-1936
	bne	s7,a5,.L2864
	lla	a5,.LC248
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s4
	mv	a1,s3
	call	__gtdf2
	sgt	s2,a0,zero
	slli	s2,s2,1
	lw	s8,12(sp)
	lw	s9,8(sp)
	addi	s2,s2,14
	j	.L2825
.L2867:
	mv	a2,s8
	mv	a3,s9
	mv	a0,s4
	mv	a1,s3
	call	__subdf3
	lla	a5,.LC101
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	lla	a5,.LC246
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	lla	a5,.LC247
	mv	a2,a0
	mv	a3,a1
	lw	a0,0(a5)
	lw	a1,4(a5)
	call	__subdf3
	call	__fixdfsi
	li	a5,4096
	addi	a5,a5,-256
	mv	s2,a0
	bne	s6,a5,.L2864
	li	a5,4096
	addi	a5,a5,-1936
	bne	s7,a5,.L2864
	lla	a5,.LC248
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s4
	mv	a1,s3
	call	__gtdf2
	ble	a0,zero,.L2855
	lw	s8,12(sp)
	lw	s9,8(sp)
	addi	s2,s2,6
	j	.L2825
.L2865:
	li	a5,4096
	addi	a5,a5,-1936
	li	s2,39
	beq	s7,a5,.L2864
	lw	s8,12(sp)
	lw	s9,8(sp)
	li	s2,35
	j	.L2825
.L2833:
	li	s2,20
	bne	s6,a5,.L2864
	li	a5,4096
	addi	a5,a5,-1936
	li	s2,26
	beq	s7,a5,.L2864
	lw	s8,12(sp)
	lw	s9,8(sp)
	li	s2,20
	j	.L2825
.L2855:
	lla	a5,.LC249
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s4
	mv	a1,s3
	call	__gtdf2
	mv	a5,s2
	sgt	s2,a0,zero
	add	s2,s2,a5
	lw	s8,12(sp)
	lw	s9,8(sp)
	addi	s2,s2,4
	j	.L2825
.L2866:
	lla	s6,CDC_LOG_LEVEL_NAME
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,618
	lla	a3,.LANCHOR0+1756
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1836(s1)
	lw	a0,1832(s1)
	call	__fixdfsi
	lla	a5,.LC144
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a1,1828(s1)
	mv	s4,a0
	lw	a0,1824(s1)
	call	__muldf3
	call	__fixdfsi
	mv	a1,a0
	mv	a2,s4
	lla	a0,.LC250
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s3)
	bgtu	a5,s2,.L2841
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,619
	lla	a3,.LANCHOR0+1756
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a0,524(s1)
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC251
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2841
	.size	initRcSequence, .-initRcSequence
	.section	.rodata.str1.4
	.align	2
.LC257:
	.string	"bitRate:%d, frameRate: %d"
	.align	2
.LC258:
	.string	"bitRate:%d"
	.align	2
.LC259:
	.string	"frameRate:%d"
	.text
	.align	1
	.globl	initRcCommonParam
	.type	initRcCommonParam, @function
initRcCommonParam:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s8,8(sp)
	addi	s0,sp,48
	lbu	a5,20(a0)
	lw	s5,0(a0)
	lw	s4,4(a0)
	lw	s8,216(a0)
	li	s1,4096
	add	s1,a0,s1
	sb	a5,2044(a0)
	sw	s5,2032(a0)
	sw	s4,2036(a0)
	sw	s8,-2020(s1)
	mv	s2,a0
	lw	a0,40(a0)
	lw	s3,36(s2)
	call	__floatsisf
	mv	s6,a0
	mv	a0,s3
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__mulsf3
	lw	a4,44(s2)
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,a4,a5
	srai	a4,a4,31
	mv	s6,a0
	srai	a5,a5,6
	sub	a0,a5,a4
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	sw	a0,524(s2)
	mv	s7,a0
	lw	a0,-2048(s1)
	call	__floatsisf
	lw	a5,16(s2)
	sw	a0,528(s2)
	mv	s6,a0
	sw	a5,2040(s2)
	lw	a5,-1488(s1)
	sw	s3,-2048(s1)
	lw	a2,-1348(s1)
	sw	a5,-2008(s1)
	lw	a0,244(s2)
	lw	a3,-1336(s1)
	lw	a4,-1340(s1)
	lw	a1,-1344(s1)
	lw	a5,-1352(s1)
	sw	a2,-2004(s1)
	sw	a3,-1992(s1)
	sw	a4,-1996(s1)
	sw	a0,-1980(s1)
	sw	a1,-2000(s1)
	sw	a5,-1984(s1)
	lw	a4,212(s2)
	sw	zero,-2032(s1)
	lw	a2,-1396(s1)
	sw	a4,-1964(s1)
	lw	a3,24(s2)
	li	a4,1
	sw	a3,-2016(s1)
	lw	a3,220(s2)
	sw	a2,-2040(s1)
	sw	a3,-2012(s1)
	beq	s8,a4,.L2886
.L2869:
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s3)
	li	s1,2
	bleu	a5,s1,.L2887
.L2868:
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
.L2886:
	addi	a4,a5,-1
	li	a3,49
	bleu	a4,a3,.L2870
	mv	a0,s7
	call	__extendsfdf2
	mv	s3,a0
	mv	a0,s6
	mv	s1,a1
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s1
	call	__divdf3
	mv	s3,a0
	mv	a0,s5
	mv	s1,a1
	call	__floatunsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s1
	call	__divdf3
	mv	s3,a0
	mv	a0,s4
	mv	s1,a1
	call	__floatunsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s1
	call	__divdf3
	lla	a5,.LC252
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	s3,a0
	mv	s1,a1
	call	__gedf2
	li	a5,15
	bge	a0,zero,.L2870
	lla	a5,.LC253
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s3
	mv	a1,s1
	call	__gedf2
	li	a5,25
	bge	a0,zero,.L2870
	lla	a5,.LC243
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s3
	mv	a1,s1
	call	__gedf2
	li	a5,27
	bge	a0,zero,.L2870
	lla	a5,.LC254
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s3
	mv	a1,s1
	call	__gedf2
	li	a5,29
	bge	a0,zero,.L2870
	lla	a5,.LC255
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s3
	mv	a1,s1
	call	__gedf2
	li	a5,32
	bge	a0,zero,.L2870
	lla	a5,.LC90
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s3
	mv	a1,s1
	call	__gedf2
	li	a5,33
	bge	a0,zero,.L2870
	lla	a5,.LC98
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s3
	mv	a1,s1
	call	__gedf2
	li	a5,35
	bge	a0,zero,.L2870
	lla	a5,.LC256
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s3
	mv	a1,s1
	call	__gedf2
	li	a5,37
	bge	a0,zero,.L2870
	lla	a5,.LC94
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s3
	mv	a1,s1
	call	__gedf2
	slti	a5,a0,0
	addi	a5,a5,39
.L2870:
	sw	a5,584(s2)
	j	.L2869
.L2887:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,651
	lla	a3,.LANCHOR0+1772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,44(s2)
	lw	a1,40(s2)
	lla	a0,.LC257
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s3)
	bgtu	a5,s1,.L2868
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,652
	lla	a3,.LANCHOR0+1772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a0,524(s2)
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC258
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s3)
	bgtu	a5,s1,.L2868
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,653
	lla	a3,.LANCHOR0+1772
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a0,528(s2)
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC259
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2868
	.size	initRcCommonParam, .-initRcCommonParam
	.section	.rodata.str1.4
	.align	2
.LC260:
	.string	"p_skip_enable:%d, p_insert_count:%d, rMad: %d, numberBFrame:%d, i_qp_offset: %d, moving_level:%d, m_Qc:%d"
	.align	2
.LC261:
	.string	"aw_frameRate: %d"
	.text
	.align	1
	.globl	initRcQuadParam
	.type	initRcQuadParam, @function
initRcQuadParam:
	addi	sp,sp,-32
	li	a5,4096
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	add	a5,a0,a5
	addi	s0,sp,32
	mv	s1,a0
	lw	a1,-1484(a5)
	lw	a2,-1316(a5)
	lw	a3,-1388(a5)
	lw	a6,-964(a5)
	lw	a0,-1392(a5)
	lbu	a4,-960(a5)
	sw	a1,-2044(a5)
	sw	a2,-1976(a5)
	sw	a3,-1952(a5)
	sw	a6,-2024(a5)
	sw	a0,-2036(a5)
	sw	a4,-2028(a5)
	lw	a5,252(s1)
	li	a2,2
	li	a3,1
	addi	a1,a5,-1
	bleu	a1,a2,.L2889
	addi	a5,a5,-5
	sltiu	a3,a5,2
.L2889:
	li	a5,4096
	add	a5,s1,a5
	sw	a3,-1972(a5)
	lw	a3,244(s1)
	lw	s2,44(s1)
	sw	a3,1852(s1)
	beq	a4,zero,.L2890
	lw	s3,224(s1)
	blt	s3,s2,.L2900
.L2890:
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,s2,a5
	lw	a4,40(s1)
	srai	s2,s2,31
	lw	a2,524(s1)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	li	s3,4096
	lw	a3,0(s5)
	sw	a2,520(s1)
	add	s3,s1,s3
	li	s4,2
	srai	a5,a5,6
	sub	a5,a5,s2
	div	a5,a4,a5
	sw	a5,-1416(s3)
	bleu	a3,s4,.L2901
.L2888:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L2900:
	lw	a0,-2048(a5)
	lw	s4,528(s1)
	call	__floatsisf
	mv	a1,s4
	call	__divsf3
	mv	a5,a0
	sub	a0,s2,s3
	mv	s3,a5
	call	__floatsisf
	lw	a1,.LC87
	call	__divsf3
	mv	a1,a0
	mv	a0,s3
	call	__mulsf3
	mv	a1,a0
	mv	a0,s4
	call	__subsf3
	sw	a0,528(s1)
	j	.L2890
.L2901:
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,4096
	addi	a4,a4,688
	lla	a3,.LANCHOR0+1792
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a5,-1976(s3)
	lw	a7,1852(s1)
	lw	a6,-1952(s3)
	lw	a4,-2044(s3)
	lw	a3,-2036(s3)
	lw	a2,-2024(s3)
	lw	a1,-2028(s3)
	lla	a0,.LC260
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s4,.L2888
	lw	a1,8(s2)
	li	a4,4096
	addi	a4,a4,694
	lla	a3,.LANCHOR0+1792
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a0,524(s1)
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC251
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s4,.L2888
	lw	a1,8(s2)
	li	a4,4096
	addi	a4,a4,695
	lla	a3,.LANCHOR0+1792
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a0,528(s1)
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC261
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2888
	.size	initRcQuadParam, .-initRcQuadParam
	.section	.rodata.str1.4
	.align	2
.LC262:
	.string	"shortTermStatsTime: %d, longTermStatsTime: %d, maxKeyItl: %d, fps: %d"
	.text
	.align	1
	.globl	InitCvbrStatInfo
	.type	InitCvbrStatInfo, @function
InitCvbrStatInfo:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	a5,44(a0)
	li	s1,274878464
	addi	s1,s1,-557
	mulh	s1,a5,s1
	li	s2,4096
	add	s2,a0,s2
	mv	s3,a0
	lw	a0,608(s2)
	srai	a5,a5,31
	li	a1,4096
	addi	a1,a1,-576
	srai	s1,s1,6
	sub	s1,s1,a5
	mul	a0,s1,a0
	slli	a0,a0,2
	call	__kmalloc
	lw	a5,612(s2)
	sw	a0,1040(s2)
	li	a1,4096
	mul	a0,s1,a5
	addi	a1,a1,-576
	slli	a0,a0,2
	call	__kmalloc
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	a0,1044(s2)
	li	a5,2
	bleu	a4,a5,.L2905
.L2902:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L2905:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,707
	lla	a3,.LANCHOR0+1808
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a3,36(s3)
	lw	a2,612(s2)
	lw	a1,608(s2)
	mv	a4,s1
	lla	a0,.LC262
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2902
	.size	InitCvbrStatInfo, .-InitCvbrStatInfo
	.section	.rodata.str1.4
	.align	2
.LC263:
	.string	"period: %d"
	.text
	.align	1
	.globl	initVbrParam
	.type	initVbrParam, @function
initVbrParam:
	addi	sp,sp,-16
	sw	s2,0(sp)
	li	s2,4096
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	add	s2,a0,s2
	addi	s0,sp,16
	lw	a5,340(s2)
	lw	a3,36(a0)
	lbu	a4,292(s2)
	slli	a5,a5,3
	sw	a5,1096(s2)
	sw	a4,1092(s2)
	sw	a3,-368(s2)
	mv	s1,a0
	call	VbrOptRcVbvBitPoolUpdate
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L2913
.L2907:
	li	s2,4096
	add	s2,s1,s2
	lw	a4,1088(s2)
	lw	a5,24(s1)
	remu	a5,a5,a4
	beq	a5,zero,.L2914
.L2906:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L2914:
	mv	a0,s1
	call	VbrOptRcInitVbv
	lw	a5,24(s1)
	bne	a5,zero,.L2906
	mv	a0,s1
	call	VbrOptRcInitVbrInfo
	lw	a5,24(s1)
	bne	a5,zero,.L2906
	li	a5,4096
	mv	a3,a5
	lw	a4,-1352(s2)
	addi	a5,a5,-760
	addi	a3,a3,-640
	add	a5,s1,a5
	add	s1,s1,a3
.L2910:
	sw	a4,0(a5)
	sw	a4,4(a5)
	sw	a4,8(a5)
	sw	a4,12(a5)
	sw	a4,16(a5)
	sw	a4,20(a5)
	addi	a5,a5,24
	bne	a5,s1,.L2910
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L2913:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,727
	lla	a3,.LANCHOR0+1828
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1088(s2)
	lla	a0,.LC263
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2907
	.size	initVbrParam, .-initVbrParam
	.section	.rodata.str1.4
	.align	2
.LC264:
	.string	"curfrmidx = %d, bMoveStatus = %d, rtFactor = %d, bitRate = %d, maxRtBR = %d"
	.text
	.align	1
	.globl	initAvbrParam
	.type	initAvbrParam, @function
initAvbrParam:
	addi	sp,sp,-32
	sw	s2,16(sp)
	li	s2,4096
	sw	s0,24(sp)
	sw	s1,20(sp)
	add	s2,a0,s2
	sw	ra,28(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	a5,340(s2)
	lw	a3,36(a0)
	lbu	a4,292(s2)
	slli	a5,a5,3
	sw	a3,-368(s2)
	sw	a4,1092(s2)
	sw	a5,1096(s2)
	mv	s1,a0
	call	VbrOptRcVbvBitPoolUpdate
	lw	a4,.LC24
	lw	a5,540(s2)
	lw	a3,-1080(s2)
	sw	a4,1116(s2)
	beq	a5,zero,.L2916
	li	a5,4
	beq	a3,a5,.L2951
	lw	a4,-1076(s2)
	beq	a4,a5,.L2919
	lw	a4,-1072(s2)
	beq	a4,a5,.L2919
	lw	a4,-1068(s2)
	beq	a4,a5,.L2919
.L2916:
	li	a5,4096
	addi	a4,a3,228
	add	a5,s1,a5
	slli	a4,a4,2
	add	a5,a5,a4
	lw	a0,-368(a5)
	bne	a3,zero,.L2948
.L2953:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,1056(a5)
	call	__fixsfsi
	lw	s3,.LC24
	mv	s2,a0
	sw	a0,40(s1)
.L2921:
	mv	a0,s2
	call	__floatsisf
	lw	a1,.LC64
	li	s2,4096
	add	s2,s1,s2
	call	__mulsf3
	lw	a1,.LC64
	call	__mulsf3
	lw	a5,536(s2)
	sw	a0,-1384(s2)
	beq	a5,zero,.L2924
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L2952
.L2924:
	li	a5,4096
	add	a5,s1,a5
	lbu	a4,528(a5)
	lw	a3,24(s1)
	bne	a4,zero,.L2925
	lw	a4,36(s1)
	srli	a5,a4,31
	add	a5,a5,a4
	srai	a5,a5,1
.L2926:
	remu	a2,a3,a5
	li	a4,4096
	add	a4,s1,a4
	sw	a5,1088(a4)
	beq	a2,zero,.L2928
.L2915:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L2925:
	li	a2,1
	bne	a4,a2,.L2927
	sw	a4,1088(a5)
.L2928:
	lw	a5,36(s1)
	li	a4,2
	rem	a5,a3,a5
	bgt	a5,a4,.L2933
	bne	a3,zero,.L2915
.L2933:
	mv	a0,s1
	call	VbrOptRcInitVbv
	lw	a5,24(s1)
	bne	a5,zero,.L2915
	mv	a0,s1
	call	VbrOptRcInitVbrInfo
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L2948:
	sw	s4,8(sp)
.L2918:
	li	s3,4096
	add	s3,s1,s3
	lw	a1,1060(s3)
	call	__mulsf3
	mv	s4,a0
	call	__fixsfsi
	lw	a5,36(s1)
	lw	a4,24(s1)
	sw	a0,40(s1)
	slli	a5,a5,1
	mv	s2,a0
	ble	a4,a5,.L2935
	lw	a0,948(s3)
	lw	a1,.LC51
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	mv	a1,zero
	mv	s3,a0
	call	__nesf2
	beq	a0,zero,.L2950
	lw	a1,.LC24
	mv	a0,s3
	call	__ltsf2
	bge	a0,zero,.L2950
	mv	a0,s4
	mv	a1,s3
	call	__mulsf3
	call	__fixsfsi
	sw	a0,40(s1)
	lw	s4,8(sp)
	mv	s2,a0
	j	.L2921
.L2927:
	lw	a5,532(a5)
	j	.L2926
.L2919:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,560(a5)
	beq	a3,zero,.L2953
	j	.L2948
.L2935:
	lw	s3,.LC24
	lw	s4,8(sp)
	j	.L2921
.L2951:
	sw	s4,8(sp)
	lw	a0,560(s2)
	j	.L2918
.L2950:
	lw	s4,8(sp)
	j	.L2921
.L2952:
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	s4,8(sp)
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,783
	lla	a3,.LANCHOR0+1844
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC51
	lw	a0,-1384(s2)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC33
	mv	a5,a0
	mv	a0,s3
	mv	s3,a5
	call	__mulsf3
	call	__fixsfsi
	lw	s4,40(s1)
	lw	a2,-1080(s2)
	lw	a1,24(s1)
	mv	a3,a0
	mv	a4,s4
	mv	a5,s3
	lla	a0,.LC264
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s4,8(sp)
	j	.L2924
	.size	initAvbrParam, .-initAvbrParam
	.section	.rodata.str1.4
	.align	2
.LC265:
	.string	"abr period: %d, max_instaneousBR = %d bps, maxRtBR = %d"
	.text
	.align	1
	.globl	initAbrParam
	.type	initAbrParam, @function
initAbrParam:
	addi	sp,sp,-16
	sw	s1,4(sp)
	li	s1,4096
	sw	ra,12(sp)
	add	s1,a0,s1
	sw	s0,8(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	lw	a5,340(s1)
	lw	a3,36(a0)
	lbu	a4,292(s1)
	slli	a5,a5,3
	sw	a3,-368(s1)
	sw	a4,1092(s1)
	sw	a5,1096(s1)
	mv	s2,a0
	call	VbrOptRcVbvBitPoolUpdate
	lw	a5,.LC24
	sw	a5,1116(s1)
	lw	a0,40(s2)
	call	__floatsisf
	lw	a1,.LC64
	call	__mulsf3
	lw	a1,.LC64
	call	__mulsf3
	sw	a0,-1384(s1)
	lw	a4,36(s2)
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,2
	srli	a5,a4,31
	add	a5,a5,a4
	srai	a5,a5,1
	sw	a5,1088(s1)
	bleu	a2,a3,.L2966
.L2955:
	lw	a4,24(s2)
	remu	a5,a4,a5
	bne	a5,zero,.L2954
	lw	a5,36(s2)
	li	a3,2
	rem	a5,a4,a5
	bgt	a5,a3,.L2961
	bne	a4,zero,.L2954
.L2961:
	mv	a0,s2
	call	VbrOptRcInitVbv
	lw	a5,24(s2)
	bne	a5,zero,.L2954
	mv	a0,s2
	call	VbrOptRcInitVbrInfo
.L2954:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L2966:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,827
	lla	a3,.LANCHOR0+1860
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,.LC51
	lw	a0,-1384(s1)
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	call	__fixsfsi
	lw	a2,-372(s1)
	lw	a1,1088(s1)
	mv	a3,a0
	lla	a0,.LC265
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,1088(s1)
	j	.L2955
	.size	initAbrParam, .-initAbrParam
	.section	.rodata.str1.4
	.align	2
.LC266:
	.string	"cvbr period: %d, max_instaneousBR = %d bps, maxRtBR = %d"
	.text
	.align	1
	.globl	initCvbrParam
	.type	initCvbrParam, @function
initCvbrParam:
	addi	sp,sp,-32
	sw	s1,20(sp)
	li	s1,4096
	add	s1,a0,s1
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s4,8(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	a5,340(s1)
	lw	a2,36(a0)
	lbu	a3,292(s1)
	lw	a4,608(s1)
	slli	a5,a5,3
	li	s4,2
	sw	a3,1092(s1)
	sw	a2,-368(s1)
	sw	a5,1096(s1)
	sb	a4,289(s1)
	sb	s4,288(s1)
	mv	s2,a0
	lw	s3,1016(s1)
	call	VbrOptRcVbvBitPoolUpdate
	lw	a4,.LC24
	lw	a5,616(s1)
	sw	a4,1116(s1)
	sw	a5,40(s2)
	lw	a0,604(s1)
	call	__floatunsisf
	lw	a1,.LC64
	call	__mulsf3
	lw	a1,.LC64
	call	__mulsf3
	sw	a0,-1384(s1)
	lw	a3,44(s2)
	lw	a5,612(s1)
	li	a4,274878464
	addi	a4,a4,-557
	mul	a5,a5,a3
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	mulhu	a5,a5,a4
	srli	a5,a5,6
	sw	a5,1088(s1)
	bleu	a3,s4,.L2985
.L2968:
	lw	s1,24(s2)
	beq	s1,zero,.L2977
	li	s4,4096
	add	s4,s2,s4
	lw	a5,608(s4)
	lw	a3,44(s2)
	li	a4,274878464
	addi	a4,a4,-557
	mul	a5,a5,a3
	mulhu	a5,a5,a4
	srli	a5,a5,6
	remu	a5,s1,a5
	bne	a5,zero,.L2967
	sw	s5,4(sp)
	lw	s5,620(s4)
	mv	a0,s5
	call	__floatunsisf
	mv	a1,s3
	call	__gtsf2
	ble	a0,zero,.L2981
	lw	s5,604(s4)
.L2975:
	lw	a4,36(s2)
	sw	s5,40(s2)
	li	a5,2
	rem	s1,s1,a4
	lw	s5,4(sp)
	ble	s1,a5,.L2967
.L2977:
	mv	a0,s2
	call	VbrOptRcInitVbv
	lw	a5,24(s2)
	bne	a5,zero,.L2967
	mv	a0,s2
	call	VbrOptRcInitVbrInfo
.L2967:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L2981:
	lw	a0,616(s4)
	call	__floatunsisf
	mv	a1,s3
	call	__ltsf2
	blt	a0,zero,.L2975
	lw	s5,4(sp)
	j	.L2967
.L2985:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,869
	lla	a3,.LANCHOR0+1876
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a0,-1384(s1)
	lw	a1,.LC51
	call	__mulsf3
	lw	a1,.LC51
	call	__mulsf3
	call	__fixsfsi
	lw	a2,-372(s1)
	lw	a1,1088(s1)
	mv	a3,a0
	lla	a0,.LC266
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2968
	.size	initCvbrParam, .-initCvbrParam
	.section	.rodata.str1.4
	.align	2
.LC268:
	.string	"RemainingBits: %d"
	.align	2
.LC269:
	.string	"TotalMAD: %d"
	.align	2
.LC270:
	.string	"pixel_num: %d"
	.text
	.align	1
	.globl	updatePicFrameInfo
	.type	updatePicFrameInfo, @function
updatePicFrameInfo:
	addi	sp,sp,-48
	li	a5,4096
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	addi	s0,sp,48
	add	a5,a0,a5
	lw	s5,-2040(a5)
	sw	zero,2008(a0)
	mv	s1,a0
	sw	s5,2012(a0)
	lw	a0,-2036(a5)
	li	a1,0
	sw	zero,2020(s1)
	sw	a0,2016(s1)
	call	__floatdidf
	mv	s3,a0
	lw	a0,2040(s1)
	mv	s2,a1
	call	__floatunsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s2
	call	__divdf3
	li	a2,0
	li	a3,0
	mv	s3,a0
	mv	s2,a1
	call	__nedf2
	bne	a0,zero,.L2987
	lla	a5,.LC77
	lw	s3,0(a5)
	lw	s2,4(a5)
.L2987:
	lw	a0,1852(s1)
	sw	s3,1896(s1)
	sw	s2,1900(s1)
	mul	a0,s5,a0
	call	__floatsidf
	lla	a5,.LC30
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	li	a2,0
	li	a3,0
	mv	s3,a0
	mv	s2,a1
	call	__gedf2
	bge	a0,zero,.L2988
	lla	a5,.LC77
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s3
	mv	a1,s2
	call	__subdf3
	mv	s3,a0
	mv	s2,a1
.L2988:
	mv	a0,s3
	mv	a1,s2
	call	__fixdfsi
	lbu	s6,2044(s1)
	bne	s6,zero,.L2989
	lw	a4,1932(s1)
	sw	a0,1920(s1)
	addi	a5,a4,-1
	sw	a5,1932(s1)
	call	__floatsidf
	lw	a4,1876(s1)
	lw	a5,1880(s1)
	sw	a0,1960(s1)
	addi	a4,a4,1
	addi	a5,a5,1
	sw	a1,1964(s1)
	sw	a4,1876(s1)
	sw	a5,1880(s1)
.L2990:
	lw	s7,524(s1)
	lw	a1,528(s1)
	mv	a0,s7
	call	__divsf3
	lw	a1,.LC49
	call	__addsf3
	mv	a1,zero
	mv	s2,a0
	call	__gesf2
	bge	a0,zero,.L2991
	lw	a1,.LC24
	mv	a0,s2
	call	__subsf3
	mv	s2,a0
.L2991:
	mv	a0,s2
	call	__fixsfsi
	lw	a3,2000(s1)
	lw	s4,1992(s1)
	lw	a4,2004(s1)
	lw	a6,1996(s1)
	sub	a5,s5,a0
	srai	a1,s5,31
	add	s4,a5,s4
	srai	a2,a5,31
	mv	s3,a0
	sub	a0,a3,s5
	sgtu	a3,a0,a3
	sub	a4,a4,a1
	sltu	a5,s4,a5
	add	a2,a2,a6
	sub	a4,a4,a3
	add	s2,a5,a2
	sw	a0,2000(s1)
	mv	a1,s2
	sw	a4,2004(s1)
	mv	a0,s4
	li	s8,-2147483648
	call	__floatdisf
	xor	s8,s7,s8
	mv	a1,s8
	mv	s9,a0
	call	__ltsf2
	bge	a0,zero,.L3003
	mv	a0,s8
	call	__fixsfdi
	mv	s2,a1
	mv	s4,a0
.L2994:
	lw	a4,1944(s1)
	lw	a5,1952(s1)
	sub	a0,s3,s5
	sw	s4,1992(s1)
	add	a5,a5,a0
	add	a0,a0,a4
	sw	a5,1952(s1)
	sw	s2,1996(s1)
	sw	a0,1944(s1)
	call	__floatsisf
	lw	a1,.LC65
	call	__mulsf3
	call	__fixsfsi
	sw	a0,1948(s1)
	beq	s6,zero,.L3005
.L2996:
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s3)
	li	s2,2
	bleu	a5,s2,.L3006
.L2986:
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
.L2989:
	li	a4,1
	bne	s6,a4,.L2990
	lw	a4,1936(s1)
	sw	a0,1924(s1)
	addi	a5,a4,-1
	sw	a5,1936(s1)
	call	__floatsisf
	lw	a1,.LC267
	call	__divsf3
	call	__extendsfdf2
	lw	a4,1888(s1)
	lw	a5,1884(s1)
	sw	a0,1968(s1)
	addi	a4,a4,1
	addi	a5,a5,1
	sw	a1,1972(s1)
	sw	a4,1888(s1)
	sw	a5,1884(s1)
	j	.L2990
.L3003:
	mv	a1,s9
	mv	a0,s7
	call	__ltsf2
	bge	a0,zero,.L2994
	mv	a0,s7
	call	__fixsfdi
	mv	s2,a1
	mv	s4,a0
	j	.L2994
.L3005:
	addi	a0,s1,520
	call	updateRcModel
	j	.L2996
.L3006:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,939
	lla	a3,.LANCHOR0+1892
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,2000(s1)
	lw	a3,2004(s1)
	lla	a0,.LC268
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s3)
	bgtu	a5,s2,.L2986
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,940
	lla	a3,.LANCHOR0+1892
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,2016(s1)
	lw	a3,2020(s1)
	lla	a0,.LC269
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s3)
	bgtu	a5,s2,.L2986
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,941
	lla	a3,.LANCHOR0+1892
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,2040(s1)
	lla	a0,.LC270
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s3)
	bgtu	a5,s2,.L2986
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,942
	lla	a3,.LANCHOR0+1892
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1900(s1)
	lw	a0,1896(s1)
	call	__fixdfsi
	mv	a1,a0
	lla	a0,.LC107
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L2986
	.size	updatePicFrameInfo, .-updatePicFrameInfo
	.section	.rodata.str1.4
	.align	2
.LC271:
	.string	"init Prevframerate and PrevBitRate"
	.align	2
.LC272:
	.string	"reset remainingbits"
	.align	2
.LC273:
	.string	"reset remainingbits: ratio = %0.2f, newRemainB = %lld"
	.align	2
.LC275:
	.string	"p_quad->maxKeyItl: %d"
	.align	2
.LC276:
	.string	"AllocatedBits: %d, RemainingBits: %d"
	.align	2
.LC277:
	.string	"aw_target: %d, %d"
	.align	2
.LC278:
	.string	"N_remain: %d"
	.align	2
.LC279:
	.string	"i_p_coef: %d"
	.align	2
.LC282:
	.string	"aw_target: %d, i_p_coef: %d, RemainingBits: %d"
	.text
	.align	1
	.globl	updateRcFrameParam
	.type	updateRcFrameParam, @function
updateRcFrameParam:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	addi	s0,sp,48
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	s4,0(s2)
	li	a5,2
	mv	s1,a0
	bleu	s4,a5,.L3121
.L3008:
	li	s3,4096
	add	s3,s1,s3
	lw	a5,760(s3)
	beq	a5,zero,.L3009
	lw	a5,776(s3)
	li	s5,2
	beq	a5,s5,.L3122
	li	a5,5
	sw	a5,-1960(s3)
	lw	s6,524(s1)
	lw	s7,528(s1)
	mv	a0,s6
	mv	a1,s7
	call	__divsf3
	lw	a1,.LC93
	call	__mulsf3
	call	__fixsfsi
	sw	a0,-1956(s3)
	lw	a5,2024(s1)
	lw	a4,2028(s1)
	or	a5,a5,a4
	beq	a5,zero,.L3123
.L3083:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,776(a5)
	li	a5,2
	beq	a4,a5,.L3014
.L3021:
	lw	s3,524(s1)
	lw	a0,536(s1)
	mv	a1,s3
	call	__nesf2
	bne	a0,zero,.L3022
.L3019:
	lw	a1,528(s1)
	lw	a0,532(s1)
	call	__nesf2
	beq	a0,zero,.L3014
.L3022:
	li	s6,2
	bleu	s4,s6,.L3124
.L3016:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1972(a5)
	lw	s5,528(s1)
	beq	a5,zero,.L3125
	lw	a1,2004(s1)
	lw	a0,2000(s1)
	call	__floatdisf
	lw	a1,536(s1)
	mv	s4,a0
	mv	a0,s3
	call	__divsf3
	mv	a1,a0
	mv	a0,s4
	call	__mulsf3
	call	__fixsfdi
	sw	a0,2000(s1)
	sw	s5,532(s1)
	sw	s3,536(s1)
	sw	a1,2004(s1)
.L3020:
	li	a3,0
.L3030:
	lw	a5,24(s1)
	lw	a4,36(s1)
	rem	a5,a5,a4
	or	a5,a5,a3
	bne	a5,zero,.L3028
	sw	s8,8(sp)
	sw	s9,4(sp)
	sw	s10,0(sp)
	lw	s10,528(s1)
	li	a5,4096
	add	a5,s1,a5
	lw	s3,-2044(a5)
	mv	a0,s10
	call	__fixsfsi
	addi	s3,s3,1
	mv	s5,a0
.L3032:
	addi	s4,s5,-2
	div	s4,s4,s3
	lw	s9,2004(s1)
	lw	s3,2000(s1)
	lw	s6,524(s1)
	mv	a1,s9
	mv	a0,s3
	call	__floatdisf
	mv	s7,a0
	mv	a1,s10
	mv	a0,s6
	call	__divsf3
	mv	a1,a0
	mv	a0,s7
	call	__addsf3
	call	__fixsfsi
	sw	a0,1952(s1)
	mv	a1,s9
	mv	a0,s3
	call	__floatdidf
	mv	s10,a0
	mv	a0,s6
	mv	s7,a1
	call	__extendsfdf2
	lla	a5,.LC274
	lw	a2,0(a5)
	lw	a3,4(a5)
	addi	s8,s5,-1
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s10
	mv	a1,s7
	call	__adddf3
	call	__fixdfsi
	sw	a0,1944(s1)
	mv	a0,s6
	call	__fixsfdi
	li	a5,4096
	add	a5,s1,a5
	lw	a4,772(a5)
	addi	s4,s4,1
	sub	s8,s8,s4
	mv	s6,a0
	mv	s7,a1
	beq	a4,zero,.L3087
	lw	a5,776(a5)
	slli	a3,a0,1
	bne	a5,zero,.L3088
	srli	a5,a1,31
	add	a4,a5,a0
	sltu	a5,a4,a5
	add	a5,a5,a1
	srli	a4,a4,1
	slli	a5,a5,31
	or	a5,a5,a4
	srai	a4,a5,31
.L3033:
	bgt	s9,a4,.L3034
	beq	s9,a4,.L3126
.L3089:
	neg	a5,a3
	srai	a4,a5,31
	ble	s9,a4,.L3127
.L3037:
	mv	a5,s3
	mv	a4,s9
.L3034:
	add	a5,a5,s6
	add	a3,a4,s7
	lw	s3,0(s2)
	sltu	a4,a5,s6
	add	a1,a4,a3
	sw	a5,2000(s1)
	sw	s4,1932(s1)
	sw	s5,1940(s1)
	sw	s8,1936(s1)
	sw	s4,1984(s1)
	sw	zero,1888(s1)
	sw	a1,2004(s1)
	li	a4,2
	mv	a0,a5
	bleu	s3,a4,.L3128
	lbu	a5,2044(s1)
	lw	s8,8(sp)
	lw	s9,4(sp)
	lw	s10,0(sp)
	beq	a5,zero,.L3041
.L3039:
	li	a4,1
	beq	a5,a4,.L3129
	li	a5,4096
	add	a5,s1,a5
	lw	a4,760(a5)
	beq	a4,zero,.L3056
	lw	a3,776(a5)
	li	a4,2
	bne	a3,a4,.L3056
	lw	a0,-1960(a5)
	lw	s5,528(s1)
	call	__floatsisf
	mv	s4,a0
	lw	a1,2004(s1)
	lw	a0,2000(s1)
	call	__floatdisf
	mv	a1,s5
	call	__divsf3
	mv	a1,s4
	call	__mulsf3
	call	__fixsfsi
	mv	s3,a0
	mv	a1,s4
	mv	a0,s5
	call	__addsf3
	lw	a1,.LC24
	call	__subsf3
	mv	a1,a0
	lw	a0,524(s1)
	call	__divsf3
	call	__fixsfsi
	srli	a5,a0,31
	add	a5,a5,a0
	srai	a5,a5,1
	mv	a0,s3
	blt	s3,a5,.L3130
	sw	a0,1928(s1)
.L3056:
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L3062
	li	a5,4096
	add	a5,s1,a5
	lw	a1,760(a5)
	j	.L3063
.L3009:
	li	a5,5
	sw	a5,-1960(s3)
	lw	s5,524(s1)
	lw	s6,528(s1)
	mv	a0,s5
	mv	a1,s6
	call	__divsf3
	lw	a1,.LC93
	call	__mulsf3
	call	__fixsfsi
	sw	a0,-1956(s3)
	lw	a5,2024(s1)
	lw	a4,2028(s1)
	or	a5,a5,a4
	bne	a5,zero,.L3021
	sw	s6,532(s1)
	sw	s5,536(s1)
	li	a5,2
	bleu	s4,a5,.L3015
	lw	s3,524(s1)
	mv	a0,s5
	mv	a1,s3
	call	__nesf2
	bne	a0,zero,.L3016
	lw	a0,528(s1)
	mv	a1,s6
	call	__nesf2
	bne	a0,zero,.L3016
	j	.L3020
.L3124:
	sw	s8,8(sp)
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,8(s8)
	li	a4,4096
	addi	a4,a4,973
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lla	a0,.LC272
	call	PRINTK_FLOAT
	li	s3,4096
	lla	a0,.LC35
	call	_printk
	add	s3,s1,s3
	lw	a5,-1972(s3)
	lw	s4,0(s2)
	lw	s3,524(s1)
	lw	s5,528(s1)
	beq	a5,zero,.L3112
	lw	a1,536(s1)
	mv	a0,s3
	call	__divsf3
	lw	a1,2004(s1)
	mv	s7,a0
	lw	a0,2000(s1)
	call	__floatdisf
	mv	a1,s7
	call	__mulsf3
	call	__fixsfdi
	sw	a0,2000(s1)
	sw	s5,532(s1)
	sw	s3,536(s1)
	sw	a1,2004(s1)
	bgtu	s4,s6,.L3113
	lw	a1,8(s8)
	li	a4,4096
	addi	a4,a4,979
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	s4,2000(s1)
	lw	s5,2004(s1)
	mv	a0,s7
	call	__extendsfdf2
	mv	a2,a0
	mv	a4,s4
	mv	a3,a1
	mv	a5,s5
	lla	a0,.LC273
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s8,8(sp)
	lw	s4,0(s2)
.L3014:
	li	s6,2
	bgtu	s4,s6,.L3020
	lla	s7,CDC_LOG_LEVEL_NAME
	lw	a1,8(s7)
	li	a4,4096
	addi	a4,a4,989
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,2000(s1)
	lw	a3,2004(s1)
	lla	a0,.LC268
	li	s4,4096
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,24(s1)
	lw	a4,36(s1)
	rem	a5,a5,a4
	bne	a5,zero,.L3028
	sw	s8,8(sp)
	sw	s9,4(sp)
	sw	s10,0(sp)
	lw	s10,528(s1)
	add	s4,s1,s4
	lw	s3,-2044(s4)
	mv	a0,s10
	call	__fixsfsi
	lw	a5,0(s2)
	addi	s3,s3,1
	mv	s5,a0
	bgtu	a5,s6,.L3032
	lw	a1,8(s7)
	li	a4,4096
	addi	a4,a4,997
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,-2048(s4)
	lla	a0,.LC275
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s10,528(s1)
	j	.L3032
.L3136:
	srli	a2,a1,31
	add	a5,a2,a0
	sltu	a2,a5,a2
	add	a2,a2,a1
	slli	a2,a2,31
	srli	a5,a5,1
	or	a5,a2,a5
	srai	a2,a5,31
	bge	a5,zero,.L3026
.L3116:
	add	a4,a5,a0
	sltu	a5,a4,a0
	add	a2,a2,a1
	mv	a3,a4
	add	a4,a5,a2
.L3025:
	sw	a3,2000(s1)
	sw	a4,2004(s1)
	sw	s6,1932(s1)
	sw	s9,1940(s1)
	sw	s8,1936(s1)
	sw	s6,1984(s1)
	sw	zero,1880(s1)
	sw	zero,1888(s1)
	li	s3,2
	bleu	s4,s3,.L3131
	lw	s8,8(sp)
	lw	s9,4(sp)
.L3028:
	lbu	a5,2044(s1)
	bne	a5,zero,.L3039
	lw	s3,0(s2)
	li	a5,2
	bleu	s3,a5,.L3040
	lw	a0,2000(s1)
	lw	a1,2004(s1)
	lw	s5,1940(s1)
.L3041:
	mv	a2,s5
	srai	a3,s5,31
	call	__divdi3
	call	__floatdidf
	lla	a5,.LC30
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	li	a2,0
	li	a3,0
	mv	s5,a0
	mv	s4,a1
	call	__gedf2
	blt	a0,zero,.L3132
	mv	a0,s5
	mv	a1,s4
	call	__fixdfsi
	mv	s5,a0
.L3043:
	li	s4,4096
	add	s4,s1,s4
	lw	a0,-1960(s4)
	call	__floatsisf
	lw	a1,528(s1)
	call	__addsf3
	lw	a1,.LC24
	call	__subsf3
	mv	a1,a0
	lw	a0,524(s1)
	call	__divsf3
	call	__fixsfsi
	lw	a1,760(s4)
	beq	a1,zero,.L3044
	lw	a4,776(s4)
	li	a5,2
	beq	a4,a5,.L3133
.L3044:
	li	a5,1717985280
	addi	a5,a5,1639
	mulh	a5,a0,a5
	srai	a4,a0,31
	srai	a5,a5,2
	sub	a5,a5,a4
	blt	a5,s5,.L3120
.L3048:
	ble	a5,a0,.L3047
	mv	a5,a0
.L3047:
	sw	a5,1928(s1)
	li	s4,2
	bleu	s3,s4,.L3134
.L3063:
	lw	a5,2024(s1)
	lw	a4,2028(s1)
	lw	a3,1940(s1)
	addi	a2,a5,1
	sltu	a5,a2,a5
	add	a5,a5,a4
	addi	a3,a3,-1
	li	a4,4096
	sw	a5,2028(s1)
	sw	zero,2008(s1)
	add	a5,s1,a4
	sw	zero,2012(s1)
	sw	a2,2024(s1)
	sw	a3,1940(s1)
	lw	a5,776(a5)
	li	a4,1
	beq	a1,zero,.L3064
	li	a3,2
	beq	a5,a3,.L3135
.L3064:
	bleu	a5,a4,.L3072
.L3068:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-1980(a5)
	lw	a4,1856(s1)
	lbu	a2,2044(s1)
	sw	a3,244(s1)
	add	a4,a4,a3
	sw	a4,1856(s1)
	lw	a4,1928(s1)
	bne	a2,zero,.L3070
	lw	a2,-1476(a5)
	sw	a4,-1472(a5)
	mv	a3,a4
.L3071:
	li	a5,4096
	add	a5,s1,a5
	sw	a2,-1924(a5)
	sw	a3,-1920(a5)
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	addi	sp,sp,48
	jr	ra
.L3133:
	srli	a5,a0,31
	add	a5,a5,a0
	srai	a5,a5,1
	bge	a5,s5,.L3048
.L3120:
	mv	a5,s5
	j	.L3048
.L3070:
	lw	a3,-1472(a5)
	sw	a4,-1476(a5)
	mv	a2,a4
	j	.L3071
.L3072:
	mv	a0,s1
	call	updateQpRc
	li	a5,4096
	add	a5,s1,a5
	lw	a4,760(a5)
	sw	a0,-1980(a5)
	beq	a4,zero,.L3068
	lw	a4,776(a5)
	li	a5,2
	bne	a4,a5,.L3068
	j	.L3066
.L3087:
	li	a5,0
	li	a4,0
	li	a3,0
	j	.L3033
.L3125:
	sw	s8,8(sp)
	sw	s9,4(sp)
.L3024:
	li	a6,0
	li	a5,0
	sw	a6,2028(s1)
	sw	a5,2024(s1)
	mv	a0,s5
	li	s7,4096
	call	__fixsfsi
	add	s7,s1,s7
	lw	a5,-2044(s7)
	addi	s6,a0,-2
	addi	s8,a0,-1
	addi	a5,a5,1
	div	s6,s6,a5
	mv	a1,s5
	mv	s9,a0
	mv	a0,s3
	call	__divsf3
	mv	a1,zero
	call	__addsf3
	call	__fixsfsi
	sw	a0,1952(s1)
	mv	a0,s3
	call	__extendsfdf2
	lla	a5,.LC274
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	li	a3,0
	li	a2,0
	call	__adddf3
	call	__fixdfsi
	sw	a0,1944(s1)
	sw	s5,532(s1)
	sw	s3,536(s1)
	mv	a0,s3
	call	__fixsfdi
	lw	a5,772(s7)
	mv	a3,a0
	mv	a4,a1
	addi	s6,s6,1
	sub	s8,s8,s6
	beq	a5,zero,.L3025
	lw	a5,776(s7)
	beq	a5,zero,.L3136
.L3026:
	neg	a5,a0
	slli	a5,a5,1
	srai	a2,a5,31
	bgt	a5,zero,.L3116
	j	.L3025
.L3132:
	lla	a5,.LC77
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s5
	mv	a1,s4
	call	__subdf3
	call	__fixdfsi
	mv	s5,a0
	j	.L3043
.L3135:
	lw	a4,24(s1)
	li	a5,4
	ble	a4,a5,.L3072
.L3066:
	mv	a0,s1
	call	calcEstLambdaAndQp
	j	.L3068
.L3122:
	lw	a5,212(s1)
	beq	a5,zero,.L3086
	lw	s7,.LC93
	li	a5,5
.L3011:
	li	s3,4096
	add	s3,s1,s3
	sw	a5,-1960(s3)
	lw	s5,524(s1)
	lw	s6,528(s1)
	mv	a0,s5
	mv	a1,s6
	call	__divsf3
	mv	a1,s7
	call	__mulsf3
	call	__fixsfsi
	sw	a0,-1956(s3)
	lw	a5,2024(s1)
	lw	a4,2028(s1)
	or	a5,a5,a4
	bne	a5,zero,.L3014
	sw	s6,532(s1)
	sw	s5,536(s1)
	li	a5,2
	bleu	s4,a5,.L3015
	lw	a4,776(s3)
	beq	a4,a5,.L3020
	lw	s3,524(s1)
	mv	a1,s5
	mv	a0,s3
	call	__nesf2
	bne	a0,zero,.L3016
	j	.L3019
.L3123:
	sw	s7,532(s1)
	sw	s6,536(s1)
	bleu	s4,s5,.L3015
	lw	a5,776(s3)
	beq	a5,s5,.L3020
	lw	s3,524(s1)
	mv	a1,s6
	mv	a0,s3
	call	__nesf2
	bne	a0,zero,.L3016
	j	.L3019
.L3127:
	bne	s9,a4,.L3034
	bleu	s3,a5,.L3034
	j	.L3037
.L3088:
	li	a5,0
	li	a4,0
	j	.L3033
.L3126:
	bgtu	s3,a5,.L3034
	j	.L3089
.L3129:
	lw	s3,1884(s1)
	beq	s3,a5,.L3137
	ble	s3,a5,.L3056
	li	a5,7
	lw	s4,1968(s1)
	lw	s5,1972(s1)
	lw	s6,576(s1)
	lw	s7,580(s1)
	bgt	s3,a5,.L3060
	addi	a0,s3,-1
	call	__floatsidf
	mv	a2,s4
	mv	a3,s5
	call	__muldf3
	mv	a2,s6
	mv	a3,s7
	call	__adddf3
	mv	s4,a0
	mv	a0,s3
	mv	s3,a1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s3
	call	__divdf3
	sw	a0,576(s1)
	sw	a1,580(s1)
	j	.L3056
.L3086:
	lw	s7,.LC186
	li	a5,3
	j	.L3011
.L3137:
	lw	a4,1876(s1)
	beq	a4,a5,.L3138
.L3059:
	lw	a4,1968(s1)
	lw	a5,1972(s1)
	sw	a4,576(s1)
	sw	a5,580(s1)
	j	.L3056
.L3060:
	lla	a5,.LC280
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s6
	mv	a1,s7
	call	__muldf3
	mv	a2,s4
	mv	a3,s5
	call	__adddf3
	lla	a5,.LC281
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	sw	a0,576(s1)
	sw	a1,580(s1)
	j	.L3056
.L3130:
	mv	a0,a5
	sw	a0,1928(s1)
	j	.L3056
.L3138:
	lw	a4,1960(s1)
	lw	a5,1964(s1)
	sw	a4,568(s1)
	sw	a5,572(s1)
	j	.L3059
.L3062:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	lla	a3,.LANCHOR0+1912
	addi	a4,a4,1087
	lla	a2,.LC31
	lla	a0,.LC32
	li	s2,4096
	call	_printk
	add	s2,s1,s2
	lw	a1,1928(s1)
	lw	a2,-1960(s2)
	lw	a4,2000(s1)
	lw	a5,2004(s1)
	lla	a0,.LC282
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a1,760(s2)
	j	.L3063
.L3040:
	lla	s6,CDC_LOG_LEVEL_NAME
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,1041
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,2000(s1)
	lw	a3,2004(s1)
	lla	a0,.LC268
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a2,1940(s1)
	lw	a0,2000(s1)
	lw	a1,2004(s1)
	srai	a3,a2,31
	lw	s3,0(s2)
	call	__divdi3
	call	__floatdidf
	lla	a5,.LC30
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	li	a2,0
	li	a3,0
	mv	s5,a0
	mv	s4,a1
	call	__gedf2
	blt	a0,zero,.L3139
.L3042:
	mv	a0,s5
	mv	a1,s4
	call	__fixdfsi
	sw	a0,1928(s1)
	li	a5,2
	mv	s5,a0
	bgtu	s3,a5,.L3043
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,1045
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,1940(s1)
	lw	a0,2000(s1)
	lw	a1,2004(s1)
	srai	a3,a2,31
	call	__divdi3
	mv	a3,a1
	lw	a1,1928(s1)
	mv	a2,a0
	lla	a0,.LC277
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s5,1928(s1)
	lw	s3,0(s2)
	j	.L3043
.L3139:
	lla	a5,.LC77
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s5
	mv	a1,s4
	call	__subdf3
	mv	s5,a0
	mv	s4,a1
	j	.L3042
.L3131:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,970
	lla	a3,.LANCHOR0+1932
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,2000(s1)
	lw	a3,2004(s1)
	lla	a0,.LC268
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bleu	a5,s3,.L3029
	lw	s8,8(sp)
	lw	s9,4(sp)
	li	a3,1
	j	.L3030
.L3121:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,956
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,2000(s1)
	lw	a3,2004(s1)
	lla	a0,.LC268
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s4,0(s2)
	j	.L3008
.L3029:
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,989
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,2000(s1)
	lw	a3,2004(s1)
	lla	a0,.LC268
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s8,8(sp)
	lw	s9,4(sp)
	j	.L3028
.L3134:
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,1058
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a2,2000(s1)
	lw	a3,2004(s1)
	lla	a0,.LC268
	li	s3,4096
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bleu	a5,s4,.L3051
.L3052:
	add	s3,s1,s3
.L3118:
	lw	a1,760(s3)
	j	.L3063
.L3128:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1035
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a4,2000(s1)
	lw	a5,2004(s1)
	mv	a2,s6
	mv	a3,s7
	lla	a0,.LC276
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s8,8(sp)
	lw	s9,4(sp)
	lw	s10,0(sp)
	j	.L3028
.L3051:
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,1059
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1940(s1)
	lla	a0,.LC278
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s4,.L3052
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,1061
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	add	s3,s1,s3
	lw	a1,-1960(s3)
	lla	a0,.LC279
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s4,.L3118
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,1062
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a0,524(s1)
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC251
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s4,.L3118
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,1063
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a0,528(s1)
	call	__fixsfsi
	mv	a1,a0
	lla	a0,.LC261
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s4,.L3118
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,1064
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,1928(s1)
	lla	a0,.LC113
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L3056
.L3015:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,968
	lla	a3,.LANCHOR0+1912
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lla	a0,.LC271
	call	PRINTK_FLOAT
	li	s3,4096
	lla	a0,.LC35
	call	_printk
	add	s3,s1,s3
	lw	a5,760(s3)
	lw	s4,0(s2)
	bne	a5,zero,.L3083
	j	.L3021
.L3112:
	sw	s9,4(sp)
	j	.L3024
.L3113:
	lw	s8,8(sp)
	j	.L3020
	.size	updateRcFrameParam, .-updateRcFrameParam
	.align	1
	.globl	updateVbrPicFrameInfo
	.type	updateVbrPicFrameInfo, @function
updateVbrPicFrameInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	updateVbrPicFrameInfo, .-updateVbrPicFrameInfo
	.align	1
	.globl	updateVbrParam
	.type	updateVbrParam, @function
updateVbrParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	VbrOptGetTargetBitsAndQp
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	updateVbrParam, .-updateVbrParam
	.align	1
	.globl	updateCVbrParam
	.type	updateCVbrParam, @function
updateCVbrParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	CvbrGetTargetBitsAndSliceQp
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	updateCVbrParam, .-updateCVbrParam
	.section	.rodata.str1.4
	.align	2
.LC283:
	.string	"avr_frm_size:%d, sliceQp:%d, aw_target: %d"
	.text
	.align	1
	.globl	rateCtrlCbr
	.type	rateCtrlCbr, @function
rateCtrlCbr:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	lbu	a5,20(a0)
	mv	s1,a0
	bne	a5,zero,.L3147
	li	a5,4096
	li	s2,4096
	add	a5,a0,a5
	add	s2,s1,s2
	lw	s4,-1336(a5)
	lw	s3,-1340(a5)
	sw	zero,-344(s2)
	lw	a5,24(s1)
	bgt	a5,zero,.L3167
.L3150:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-988(s2)
	beq	a5,zero,.L3154
	lw	a4,-992(s2)
	lw	a5,244(s1)
	add	a5,a5,a4
	blt	a5,s4,.L3168
	bgt	a5,s3,.L3169
.L3156:
	sw	a5,244(s1)
.L3157:
	mv	a0,s1
	call	calcFrameLambda
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L3170
.L3146:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L3147:
	li	a5,4096
	li	s2,4096
	add	a5,a0,a5
	add	s2,s1,s2
	lw	s4,-1344(a5)
	lw	s3,-1348(a5)
	sw	zero,-344(s2)
	lw	a5,24(s1)
	ble	a5,zero,.L3150
.L3167:
	mv	a0,s1
	call	updatePicFrameInfo
	lw	a5,760(s2)
	beq	a5,zero,.L3150
	lw	a4,776(s2)
	li	a5,2
	bne	a4,a5,.L3150
	lw	a1,.LC51
	lw	a0,948(s2)
	call	__mulsf3
	call	__fixunssfsi
	lw	a5,1156(s2)
	sw	a0,1152(s2)
	bleu	a0,a5,.L3152
	sw	a0,1156(s2)
.L3152:
	lbu	a5,20(s1)
	mv	a0,s1
	bne	a5,zero,.L3153
	call	updatePFrameAlphaAndBeta
	j	.L3150
.L3169:
	mv	a5,s3
	j	.L3156
.L3168:
	mv	a5,s4
	ble	a5,s3,.L3156
	j	.L3169
.L3154:
	mv	a0,s1
	call	initRcQuadParam
	lw	a4,24(s1)
	li	a5,1
	ble	a4,a5,.L3171
.L3158:
	mv	a0,s1
	call	updateRcFrameParam
	j	.L3157
.L3171:
	lw	a5,760(s2)
	beq	a5,zero,.L3158
	lw	a4,776(s2)
	li	a5,2
	bne	a4,a5,.L3158
	mv	a0,s1
	call	initRLambdaMode
	j	.L3158
.L3153:
	call	updateIFrameAlphaAndBeta
	j	.L3150
.L3170:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1167
	lla	a3,.LANCHOR0+1952
	lla	a2,.LC31
	lla	a0,.LC32
	li	s2,4096
	call	_printk
	add	s2,s1,s2
	lw	a1,-1416(s2)
	lw	a3,1928(s1)
	lw	a2,244(s1)
	lla	a0,.LC283
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	j	.L3146
	.size	rateCtrlCbr, .-rateCtrlCbr
	.align	1
	.globl	rateCtrlVbr
	.type	rateCtrlVbr, @function
rateCtrlVbr:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lbu	a5,20(a0)
	mv	s1,a0
	bne	a5,zero,.L3173
	li	a5,4096
	add	a5,a0,a5
	lw	s3,-1336(a5)
	lw	s2,-1340(a5)
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	a4,-344(a5)
	lw	a3,24(s1)
	ble	a3,a4,.L3175
.L3177:
	mv	a0,s1
	call	updatePicFrameInfo
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-988(a5)
	beq	a4,zero,.L3178
.L3185:
	lw	a4,-992(a5)
	lw	a5,244(s1)
	add	a5,a5,a4
	blt	a5,s3,.L3183
	bgt	a5,s2,.L3184
.L3180:
	sw	a5,244(s1)
.L3181:
	mv	a0,s1
	call	calcFrameLambda
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L3173:
	li	a5,4096
	add	a5,a0,a5
	lw	s3,-1344(a5)
	lw	s2,-1348(a5)
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	a4,-344(a5)
	lw	a3,24(s1)
	bgt	a3,a4,.L3177
.L3175:
	sw	zero,1156(a5)
	beq	a3,a4,.L3177
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-988(a5)
	bne	a4,zero,.L3185
.L3178:
	mv	a0,s1
	call	initRcQuadParam
	mv	a0,s1
	call	updateRcFrameParam
	mv	a0,s1
	call	initVbrParam
	mv	a0,s1
	call	VbrOptGetTargetBitsAndQp
	j	.L3181
.L3184:
	mv	a5,s2
	j	.L3180
.L3183:
	mv	a5,s3
	ble	a5,s2,.L3180
	j	.L3184
	.size	rateCtrlVbr, .-rateCtrlVbr
	.align	1
	.globl	rateCtrlAbr
	.type	rateCtrlAbr, @function
rateCtrlAbr:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lbu	a5,20(a0)
	mv	s1,a0
	bne	a5,zero,.L3187
	li	a5,4096
	add	a5,a0,a5
	lw	s3,-1336(a5)
	lw	s2,-1340(a5)
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	a4,-344(a5)
	lw	a3,24(s1)
	ble	a3,a4,.L3189
.L3191:
	mv	a0,s1
	call	updatePicFrameInfo
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-988(a5)
	beq	a4,zero,.L3192
.L3199:
	lw	a4,-992(a5)
	lw	a5,244(s1)
	add	a5,a5,a4
	blt	a5,s3,.L3197
	bgt	a5,s2,.L3198
.L3194:
	sw	a5,244(s1)
.L3195:
	mv	a0,s1
	call	calcFrameLambda
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L3187:
	li	a5,4096
	add	a5,a0,a5
	lw	s3,-1344(a5)
	lw	s2,-1348(a5)
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	a4,-344(a5)
	lw	a3,24(s1)
	bgt	a3,a4,.L3191
.L3189:
	sw	zero,1156(a5)
	beq	a3,a4,.L3191
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-988(a5)
	bne	a4,zero,.L3199
.L3192:
	mv	a0,s1
	call	initRcQuadParam
	mv	a0,s1
	call	updateRcFrameParam
	mv	a0,s1
	call	initAbrParam
	mv	a0,s1
	call	VbrOptGetTargetBitsAndQp
	j	.L3195
.L3198:
	mv	a5,s2
	j	.L3194
.L3197:
	mv	a5,s3
	ble	a5,s2,.L3194
	j	.L3198
	.size	rateCtrlAbr, .-rateCtrlAbr
	.align	1
	.globl	rateCtrlAvbr
	.type	rateCtrlAvbr, @function
rateCtrlAvbr:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lbu	a5,20(a0)
	mv	s1,a0
	bne	a5,zero,.L3201
	li	a5,4096
	add	a5,a0,a5
	lw	s3,-1336(a5)
	lw	s2,-1340(a5)
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	a4,-344(a5)
	lw	a3,24(s1)
	ble	a3,a4,.L3203
.L3205:
	mv	a0,s1
	call	updatePicFrameInfo
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-988(a5)
	beq	a4,zero,.L3206
.L3213:
	lw	a4,-992(a5)
	lw	a5,244(s1)
	add	a5,a5,a4
	blt	a5,s3,.L3211
	bgt	a5,s2,.L3212
.L3208:
	sw	a5,244(s1)
.L3209:
	mv	a0,s1
	call	calcFrameLambda
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L3201:
	li	a5,4096
	add	a5,a0,a5
	lw	s3,-1344(a5)
	lw	s2,-1348(a5)
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	a4,-344(a5)
	lw	a3,24(s1)
	bgt	a3,a4,.L3205
.L3203:
	sw	zero,1156(a5)
	beq	a3,a4,.L3205
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-988(a5)
	bne	a4,zero,.L3213
.L3206:
	mv	a0,s1
	call	initRcQuadParam
	mv	a0,s1
	call	updateRcFrameParam
	mv	a0,s1
	call	initAvbrParam
	mv	a0,s1
	call	VbrOptGetTargetBitsAndQp
	j	.L3209
.L3212:
	mv	a5,s2
	j	.L3208
.L3211:
	mv	a5,s3
	ble	a5,s2,.L3208
	j	.L3212
	.size	rateCtrlAvbr, .-rateCtrlAvbr
	.align	1
	.globl	rateCtrlCvbr
	.type	rateCtrlCvbr, @function
rateCtrlCvbr:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	lbu	s3,20(a0)
	li	a5,4096
	mv	s1,a0
	add	a5,a0,a5
	bne	s3,zero,.L3215
	lw	s5,-1336(a5)
	lw	s4,-1340(a5)
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	a4,-344(a5)
	lw	a3,24(s1)
	ble	a3,a4,.L3217
.L3220:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,624(s2)
	bne	a5,zero,.L3218
.L3221:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-988(s2)
	beq	a5,zero,.L3224
.L3236:
	lw	a4,-992(s2)
	lw	a5,244(s1)
	add	a5,a5,a4
	blt	a5,s5,.L3234
	bgt	a5,s4,.L3235
.L3226:
	sw	a5,244(s1)
.L3227:
	mv	a0,s1
	call	calcFrameLambda
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L3215:
	lw	s5,-1344(a5)
	lw	s4,-1348(a5)
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	a4,-344(a5)
	lw	a3,24(s1)
	bgt	a3,a4,.L3220
.L3217:
	sw	zero,1156(a5)
	beq	a3,a4,.L3220
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-988(s2)
	bne	a5,zero,.L3236
.L3224:
	mv	a0,s1
	call	initRcQuadParam
	mv	a0,s1
	call	initCvbrParam
	lw	a4,24(s1)
	li	a5,1
	ble	a4,a5,.L3237
.L3228:
	mv	a0,s1
	call	CvbrGetTargetBitsAndSliceQp
	j	.L3227
.L3235:
	mv	a5,s4
	j	.L3226
.L3234:
	mv	a5,s5
	ble	a5,s4,.L3226
	j	.L3235
.L3218:
	lw	a4,640(s2)
	li	a5,2
	bne	a4,a5,.L3221
	lw	a1,.LC64
	lw	a0,1016(s2)
	call	__mulsf3
	call	__fixunssfsi
	lw	a5,1156(s2)
	sw	a0,1152(s2)
	bleu	a0,a5,.L3222
	sw	a0,1156(s2)
.L3222:
	mv	a0,s1
	bne	s3,zero,.L3223
	call	updatePFrameAlphaAndBeta
	j	.L3221
.L3237:
	lw	a5,624(s2)
	beq	a5,zero,.L3228
	lw	a4,640(s2)
	li	a5,2
	bne	a4,a5,.L3228
	mv	a0,s1
	call	initRLambdaMode
	j	.L3228
.L3223:
	call	updateIFrameAlphaAndBeta
	j	.L3221
	.size	rateCtrlCvbr, .-rateCtrlCvbr
	.align	1
	.globl	rateCtrlQvbr
	.type	rateCtrlQvbr, @function
rateCtrlQvbr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	rateCtrlQvbr, .-rateCtrlQvbr
	.align	1
	.globl	rateCtrlFixedQp
	.type	rateCtrlFixedQp, @function
rateCtrlFixedQp:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lbu	a5,20(a0)
	bne	a5,zero,.L3241
	lw	a5,236(a0)
	sw	a5,244(a0)
	call	calcFrameLambda
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L3241:
	lw	a5,232(a0)
	sw	a5,244(a0)
	call	calcFrameLambda
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	rateCtrlFixedQp, .-rateCtrlFixedQp
	.section	.rodata.str1.4
	.align	2
.LC284:
	.string	"rc mode is %s"
	.align	2
.LC285:
	.string	"rc mode is %s exceed vaild range, will be modify CBR"
	.text
	.align	1
	.globl	vencRateCtrl
	.type	vencRateCtrl, @function
vencRateCtrl:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	call	initRcCommonParam
	lw	a5,0(s3)
	li	s2,2
	bleu	a5,s2,.L3269
	lw	a5,252(s1)
	li	a4,7
	bgtu	a5,a4,.L3258
	lla	a4,.L3259
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L3259:
	.word	.L3254-.L3259
	.word	.L3252-.L3259
	.word	.L3253-.L3259
	.word	.L3252-.L3259
	.word	.L3251-.L3259
	.word	.L3250-.L3259
	.word	.L3249-.L3259
	.word	.L3244-.L3259
	.text
.L3252:
	mv	a0,s1
	call	rateCtrlVbr
.L3244:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L3254:
	mv	a0,s1
	call	rateCtrlCbr
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L3253:
	mv	a0,s1
	call	rateCtrlAvbr
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L3251:
	lbu	a5,20(s1)
	bne	a5,zero,.L3256
	lw	a5,236(s1)
.L3257:
	sw	a5,244(s1)
	mv	a0,s1
	call	calcFrameLambda
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L3250:
	mv	a0,s1
	call	rateCtrlAbr
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L3249:
	mv	a0,s1
	call	rateCtrlCvbr
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L3269:
	sw	s4,8(sp)
	sw	s5,4(sp)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,1325
	lla	a3,.LANCHOR0+1964
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,252(s1)
	lla	s4,.LANCHOR1+208
	lla	a0,.LC284
	slli	a1,a1,3
	add	a1,s4,a1
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	a5,252(s1)
	li	a4,7
	bleu	a5,a4,.L3270
	lw	a5,0(s3)
	bleu	a5,s2,.L3271
	lw	s4,8(sp)
	lw	s5,4(sp)
.L3258:
	sw	zero,252(s1)
.L3272:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L3256:
	lw	a5,232(s1)
	j	.L3257
.L3270:
	lla	a4,.L3248
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	lw	s4,8(sp)
	lw	s5,4(sp)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L3248:
	.word	.L3254-.L3248
	.word	.L3252-.L3248
	.word	.L3253-.L3248
	.word	.L3252-.L3248
	.word	.L3251-.L3248
	.word	.L3250-.L3248
	.word	.L3249-.L3248
	.word	.L3244-.L3248
	.text
.L3271:
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,1344
	lla	a3,.LANCHOR0+1964
	lla	a2,.LC31
	lla	a0,.LC32
	call	_printk
	lw	a1,252(s1)
	lla	a0,.LC285
	slli	a1,a1,3
	add	a1,s4,a1
	call	PRINTK_FLOAT
	lla	a0,.LC35
	call	_printk
	lw	s4,8(sp)
	lw	s5,4(sp)
	sw	zero,252(s1)
	j	.L3272
	.size	vencRateCtrl, .-vencRateCtrl
	.globl	chromaScaleLut
	.globl	FrameLambdaLut
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC24:
	.word	1065353216
	.align	2
.LC25:
	.word	1101004800
	.align	2
.LC26:
	.word	1092616192
	.align	2
.LC27:
	.word	1080033280
	.set	.LC28,.LC100+4
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC29:
	.word	0
	.word	1074266112
	.align	3
.LC30:
	.word	0
	.word	1071644672
	.section	.srodata.cst4
	.align	2
.LC33:
	.word	1120403456
	.align	2
.LC49:
	.word	1056964608
	.align	2
.LC50:
	.word	-1090519040
	.align	2
.LC51:
	.word	1149239296
	.align	2
.LC53:
	.word	1060320051
	.align	2
.LC55:
	.word	1064849900
	.align	2
.LC56:
	.word	1064178811
	.align	2
.LC57:
	.word	1064514355
	.align	2
.LC58:
	.word	1045220557
	.align	2
.LC59:
	.word	1050253722
	.align	2
.LC60:
	.word	1048576000
	.align	2
.LC61:
	.word	1059481190
	.set	.LC62,.LC281+4
	.align	2
.LC63:
	.word	1066192077
	.align	2
.LC64:
	.word	981467136
	.align	2
.LC65:
	.word	1063675494
	.align	2
.LC66:
	.word	1061997773
	.align	2
.LC67:
	.word	1071225242
	.align	2
.LC68:
	.word	1075838976
	.section	.srodata.cst8
	.align	3
.LC71:
	.word	0
	.word	1071906816
	.align	3
.LC72:
	.word	0
	.word	1080819712
	.align	3
.LC73:
	.word	0
	.word	1072824320
	.align	3
.LC74:
	.word	0
	.word	1072037888
	.align	3
.LC75:
	.word	0
	.word	1072300032
	.align	3
.LC76:
	.word	0
	.word	1072431104
	.align	3
.LC77:
	.word	0
	.word	1072693248
	.section	.srodata.cst4
	.align	2
.LC79:
	.word	1087906408
	.align	2
.LC80:
	.word	1071946662
	.align	2
.LC81:
	.word	1095504180
	.align	2
.LC82:
	.word	1041865114
	.align	2
.LC83:
	.word	1036831949
	.align	2
.LC84:
	.word	1028443341
	.align	2
.LC85:
	.word	1078776247
	.align	2
.LC86:
	.word	-1079051813
	.align	2
.LC87:
	.word	1148846080
	.align	2
.LC88:
	.word	1176256512
	.align	2
.LC89:
	.word	1203982336
	.section	.srodata.cst8
	.align	3
.LC90:
	.word	-1717986918
	.word	1069128089
	.align	3
.LC91:
	.word	-549755814
	.word	1074842959
	.align	3
.LC92:
	.word	2054712354
	.word	1076587685
	.section	.srodata.cst4
	.align	2
.LC93:
	.word	1084227584
	.section	.srodata.cst8
	.align	3
.LC94:
	.word	1202590843
	.word	1065646817
	.align	3
.LC95:
	.word	-350469331
	.word	1058682594
	.section	.srodata.cst4
	.align	2
.LC96:
	.word	-1063256064
	.section	.srodata.cst8
	.align	3
.LC97:
	.word	-1610612736
	.word	1070742896
	.align	3
.LC98:
	.word	-1717986918
	.word	1068079513
	.align	3
.LC99:
	.word	-1610612736
	.word	1071791472
	.align	3
.LC100:
	.word	0
	.word	1073741824
	.align	3
.LC101:
	.word	0
	.word	1074790400
	.align	3
.LC102:
	.word	-858993459
	.word	1073007820
	.section	.srodata.cst4
	.align	2
.LC104:
	.word	1082130432
	.align	2
.LC105:
	.word	1090519040
	.align	2
.LC114:
	.word	1101529088
	.section	.srodata.cst8
	.align	3
.LC118:
	.word	0
	.word	1083129856
	.align	3
.LC126:
	.word	-1598689907
	.word	1051772663
	.align	3
.LC127:
	.word	-1598689907
	.word	-1095710985
	.align	3
.LC129:
	.word	0
	.word	1077149696
	.align	3
.LC132:
	.word	0
	.word	1062207488
	.align	3
.LC133:
	.word	858993459
	.word	1072902963
	.align	3
.LC134:
	.word	0
	.word	1073217536
	.section	.srodata.cst4
	.align	2
.LC137:
	.word	1117782016
	.align	2
.LC138:
	.word	1087729828
	.align	2
.LC139:
	.word	1085401989
	.align	2
.LC140:
	.word	1094923059
	.align	2
.LC141:
	.word	1116471296
	.align	2
.LC142:
	.word	1106771968
	.align	2
.LC143:
	.word	1067869798
	.section	.srodata.cst8
	.align	3
.LC144:
	.word	0
	.word	1079574528
	.section	.srodata.cst4
	.align	2
.LC149:
	.word	1067030938
	.section	.srodata.cst8
	.align	3
.LC150:
	.word	1717986918
	.word	1072064102
	.align	3
.LC151:
	.word	1073741824
	.word	1072902963
	.section	.srodata.cst4
	.align	2
.LC152:
	.word	1123024896
	.align	2
.LC153:
	.word	1116209152
	.align	2
.LC154:
	.word	1255513984
	.align	2
.LC185:
	.word	1061158912
	.align	2
.LC186:
	.word	1077936128
	.section	.srodata.cst8
	.align	3
.LC200:
	.word	0
	.word	1077477376
	.section	.srodata.cst4
	.align	2
.LC201:
	.word	1086324736
	.align	2
.LC208:
	.word	1008981770
	.set	.LC219,.LC150+4
	.section	.srodata.cst8
	.align	3
.LC220:
	.word	0
	.word	1075052544
	.section	.srodata.cst4
	.align	2
.LC232:
	.word	1132462080
	.align	2
.LC233:
	.word	1088421888
	.align	2
.LC234:
	.word	1077097267
	.align	2
.LC235:
	.word	1106247680
	.section	.srodata.cst8
	.align	3
.LC236:
	.word	-1717986918
	.word	1072273817
	.align	3
.LC237:
	.word	-858993459
	.word	1072483532
	.align	3
.LC238:
	.word	858993459
	.word	1073427251
	.section	.srodata.cst4
	.align	2
.LC239:
	.word	1067869799
	.align	2
.LC242:
	.word	1051931443
	.section	.srodata.cst8
	.align	3
.LC243:
	.word	858993459
	.word	1071854387
	.align	3
.LC245:
	.word	858993459
	.word	1070805811
	.align	3
.LC246:
	.word	0
	.word	1076101120
	.align	3
.LC247:
	.word	0
	.word	1078034432
	.align	3
.LC248:
	.word	-1374389535
	.word	1070260551
	.align	3
.LC249:
	.word	-343597384
	.word	1069463633
	.align	3
.LC252:
	.word	858993459
	.word	1073951539
	.align	3
.LC253:
	.word	1717986918
	.word	1073112678
	.align	3
.LC254:
	.word	-1717986918
	.word	1071225241
	.align	3
.LC255:
	.word	-1717986918
	.word	1070176665
	.align	3
.LC256:
	.word	-343597384
	.word	1067366481
	.section	.srodata.cst4
	.align	2
.LC267:
	.word	1068403314
	.section	.srodata.cst8
	.align	3
.LC274:
	.word	-755914244
	.word	1073766989
	.align	3
.LC280:
	.word	0
	.word	1075576832
	.align	3
.LC281:
	.word	0
	.word	1069547520
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	FrameLambdaLut, @object
	.size	FrameLambdaLut, 208
FrameLambdaLut:
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	1
	.word	2
	.word	2
	.word	2
	.word	2
	.word	3
	.word	3
	.word	3
	.word	4
	.word	4
	.word	4
	.word	5
	.word	6
	.word	6
	.word	7
	.word	8
	.word	9
	.word	10
	.word	11
	.word	13
	.word	14
	.word	16
	.word	18
	.word	20
	.word	23
	.word	25
	.word	29
	.word	32
	.word	36
	.word	40
	.word	45
	.word	51
	.word	57
	.word	64
	.word	72
	.word	81
	.word	91
	.type	rc_mode.0, @object
	.size	rc_mode.0, 64
rc_mode.0:
	.string	"CBR"
	.zero	4
	.string	"VBR"
	.zero	4
	.string	"AVBR"
	.zero	3
	.string	"QPMAP"
	.zero	2
	.string	"FIXQP"
	.zero	2
	.string	"ABR"
	.zero	4
	.string	"CVBR"
	.zero	3
	.string	"QVBR"
	.zero	3
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.26, @object
	.size	__FUNCTION__.26, 15
__FUNCTION__.26:
	.string	"scaleFrameBits"
	.zero	1
	.type	__FUNCTION__.27, @object
	.size	__FUNCTION__.27, 21
__FUNCTION__.27:
	.string	"rcGetVbvOneFrameBits"
	.zero	3
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 17
__FUNCTION__.24:
	.string	"getLastQpAndBits"
	.zero	3
	.type	__FUNCTION__.25, @object
	.size	__FUNCTION__.25, 16
__FUNCTION__.25:
	.string	"rcGetVbvSliceQp"
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 24
__FUNCTION__.17:
	.string	"rcGetBreathDeltaSliceQp"
.LC10:
	.word	5
	.word	10
	.word	16
	.word	32
	.word	48
	.word	0
	.word	0
	.word	0
.LC11:
	.word	1008981770
	.word	1022739087
	.word	1028443341
	.word	1036831949
	.word	1045220557
	.word	1050253722
	.word	1132462080
	.word	0
	.word	998445679
	.word	1006834287
	.word	1015222895
	.word	1023611503
	.word	1031865893
	.word	1036831949
	.word	1132462080
	.word	0
.LC12:
	.word	1057803469
	.word	1055286886
	.word	1053609165
	.word	1051931443
	.word	1050253722
	.word	1048576000
	.word	1045220557
	.word	0
	.word	1057803469
	.word	1055286886
	.word	1050924810
	.word	1045220557
	.word	1042536202
	.word	1039516303
	.word	1036831949
	.word	0
.LC13:
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1073741824
	.word	1073741824
	.word	0
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1073741824
	.word	1073741824
	.word	1077936128
	.word	0
.LC14:
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1073741824
	.word	1073741824
	.word	1077936128
	.word	1077936128
	.word	0
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1073741824
	.word	1073741824
	.word	1077936128
	.word	0
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 18
__FUNCTION__.19:
	.string	"rEncoderConfigVbr"
	.zero	2
.LC0:
	.word	0
	.word	1071906816
	.word	0
	.word	1072037888
	.word	0
	.word	1072300032
	.word	0
	.word	1072431104
	.word	0
	.word	1072693248
	.word	0
	.word	1072824320
	.type	__FUNCTION__.50, @object
	.size	__FUNCTION__.50, 9
__FUNCTION__.50:
	.string	"qstep2Qp"
	.zero	3
.LC2:
	.word	1061997773
	.word	1058642330
	.word	1056964608
	.word	1050253722
	.word	1050253722
.LC3:
	.word	1058642330
	.word	1056964608
	.word	1053609165
	.word	1045220557
	.word	1041865114
	.type	chromaScaleLut, @object
	.size	chromaScaleLut, 232
chromaScaleLut:
	.word	0
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	6
	.word	7
	.word	8
	.word	9
	.word	10
	.word	11
	.word	12
	.word	13
	.word	14
	.word	15
	.word	16
	.word	17
	.word	18
	.word	19
	.word	20
	.word	21
	.word	22
	.word	23
	.word	24
	.word	25
	.word	26
	.word	27
	.word	28
	.word	29
	.word	29
	.word	30
	.word	31
	.word	32
	.word	33
	.word	33
	.word	34
	.word	34
	.word	35
	.word	35
	.word	36
	.word	36
	.word	37
	.word	37
	.word	38
	.word	39
	.word	40
	.word	41
	.word	42
	.word	43
	.word	44
	.word	45
	.word	46
	.word	47
	.word	48
	.word	49
	.word	50
	.word	51
	.type	__FUNCTION__.49, @object
	.size	__FUNCTION__.49, 11
__FUNCTION__.49:
	.string	"updateQpRc"
	.zero	1
	.type	__FUNCTION__.48, @object
	.size	__FUNCTION__.48, 19
__FUNCTION__.48:
	.string	"updateModelQPFrame"
	.zero	1
	.type	__FUNCTION__.47, @object
	.size	__FUNCTION__.47, 17
__FUNCTION__.47:
	.string	"rdModelEstimator"
	.zero	3
	.type	__FUNCTION__.46, @object
	.size	__FUNCTION__.46, 14
__FUNCTION__.46:
	.string	"updateRcModel"
	.zero	2
	.type	__FUNCTION__.45, @object
	.size	__FUNCTION__.45, 25
__FUNCTION__.45:
	.string	"CalcInstantaneousBitrate"
	.zero	3
.LC4:
	.string	""
	.string	""
	.string	""
	.ascii	"\036<Zx\240\310\334\360\377\377\377\377\377"
	.ascii	"\003\007\013\r\021\025!)/;O\377\377\377\377\377"
.LC5:
	.word	0
	.word	-1
	.word	-2
	.word	-2
	.word	-3
	.word	-4
.LC6:
	.word	-10
	.word	-7
	.word	-5
	.word	-3
	.word	3
	.word	5
	.word	7
	.word	10
.LC7:
	.word	10
	.word	30
	.word	60
	.word	90
	.word	120
	.word	130
	.word	140
	.word	150
	.type	__FUNCTION__.44, @object
	.size	__FUNCTION__.44, 20
__FUNCTION__.44:
	.string	"SetAvbrDefalutParam"
	.type	__FUNCTION__.43, @object
	.size	__FUNCTION__.43, 19
__FUNCTION__.43:
	.string	"SetAbrDefalutParam"
	.zero	1
	.type	__FUNCTION__.41, @object
	.size	__FUNCTION__.41, 14
__FUNCTION__.41:
	.string	"clipAvbrParam"
	.zero	2
	.type	__FUNCTION__.40, @object
	.size	__FUNCTION__.40, 14
__FUNCTION__.40:
	.string	"clipCvbrParam"
	.zero	2
	.type	__FUNCTION__.42, @object
	.size	__FUNCTION__.42, 27
__FUNCTION__.42:
	.string	"SetCvbrDefalutAdvanceParam"
	.zero	1
	.type	__FUNCTION__.39, @object
	.size	__FUNCTION__.39, 27
__FUNCTION__.39:
	.string	"VbrOptFrameMovingLevelStat"
	.zero	1
	.type	__FUNCTION__.38, @object
	.size	__FUNCTION__.38, 12
__FUNCTION__.38:
	.string	"rcUpdateVbv"
	.type	__FUNCTION__.37, @object
	.size	__FUNCTION__.37, 21
__FUNCTION__.37:
	.string	"rcUpdateFrameVbrNode"
	.zero	3
	.type	__FUNCTION__.36, @object
	.size	__FUNCTION__.36, 20
__FUNCTION__.36:
	.string	"rcUpdateMovingLevel"
	.type	__FUNCTION__.35, @object
	.size	__FUNCTION__.35, 16
__FUNCTION__.35:
	.string	"rcUpdateSliceQp"
	.type	__FUNCTION__.33, @object
	.size	__FUNCTION__.33, 22
__FUNCTION__.33:
	.string	"calcMoveToStaticLevel"
	.zero	2
	.type	__FUNCTION__.34, @object
	.size	__FUNCTION__.34, 17
__FUNCTION__.34:
	.string	"updateMosAicInfo"
	.zero	3
	.type	__FUNCTION__.32, @object
	.size	__FUNCTION__.32, 16
__FUNCTION__.32:
	.string	"printVbrLogInfo"
	.type	__FUNCTION__.31, @object
	.size	__FUNCTION__.31, 24
__FUNCTION__.31:
	.string	"UpdatePSkipFrameVbrNode"
	.type	__FUNCTION__.30, @object
	.size	__FUNCTION__.30, 25
__FUNCTION__.30:
	.string	"VbrOptRcVbvBitPoolUpdate"
	.zero	3
	.type	__FUNCTION__.29, @object
	.size	__FUNCTION__.29, 16
__FUNCTION__.29:
	.string	"VbrOptRcInitVbv"
	.type	__FUNCTION__.28, @object
	.size	__FUNCTION__.28, 20
__FUNCTION__.28:
	.string	"VbrOptRcInitVbrInfo"
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 25
__FUNCTION__.22:
	.string	"rcGetVbcClipOneFrameBits"
	.zero	3
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 25
__FUNCTION__.23:
	.string	"VbrOptGetTargetBitsAndQp"
	.zero	3
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 20
__FUNCTION__.21:
	.string	"rcGetUpdateInterVal"
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 20
__FUNCTION__.20:
	.string	"rcGetRtDeltaSliceQp"
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 19
__FUNCTION__.18:
	.string	"rcSpeedRecoverFunc"
	.zero	1
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 23
__FUNCTION__.16:
	.string	"rSmartEncUpdateSliceQp"
	.zero	1
.LC15:
	.word	1028443341
	.word	1036831949
	.word	1045220557
	.word	1056964608
	.word	0
	.word	0
	.word	0
	.word	0
.LC16:
	.word	1028443341
	.word	1036831949
	.word	1041865114
	.word	1053609165
	.word	0
	.word	0
	.word	0
	.word	0
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 33
__FUNCTION__.15:
	.string	"setVbrOptinstantaneousDefaultVal"
	.zero	3
.LC17:
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
	.word	255
.LC18:
	.word	30
	.word	35
	.word	40
	.word	6
	.word	4
	.word	2
	.word	0
.LC19:
	.word	30
	.word	35
	.word	40
	.word	2
	.word	3
	.word	4
	.word	5
.LC20:
	.word	1045220557
	.word	1049582633
	.word	1048576000
	.word	1050253722
	.word	1050253722
	.word	1053609165
	.word	1051931443
	.word	1060320051
.LC21:
	.word	-2
	.word	-1
	.word	-3
	.word	-2
	.word	-4
	.word	-3
	.word	-6
	.word	-4
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 26
__FUNCTION__.14:
	.string	"setVbrBreathOptDefaultVal"
	.zero	2
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 15
__FUNCTION__.13:
	.string	"initRcSequence"
	.zero	1
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 18
__FUNCTION__.12:
	.string	"initRcCommonParam"
	.zero	2
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 16
__FUNCTION__.11:
	.string	"initRcQuadParam"
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 17
__FUNCTION__.10:
	.string	"InitCvbrStatInfo"
	.zero	3
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 13
__FUNCTION__.9:
	.string	"initVbrParam"
	.zero	3
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 14
__FUNCTION__.8:
	.string	"initAvbrParam"
	.zero	2
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 13
__FUNCTION__.7:
	.string	"initAbrParam"
	.zero	3
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 14
__FUNCTION__.6:
	.string	"initCvbrParam"
	.zero	2
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 19
__FUNCTION__.5:
	.string	"updatePicFrameInfo"
	.zero	1
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 19
__FUNCTION__.4:
	.string	"updateRcFrameParam"
	.zero	1
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 19
__FUNCTION__.3:
	.string	"resetRemainingBits"
	.zero	1
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 12
__FUNCTION__.2:
	.string	"rateCtrlCbr"
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 13
__FUNCTION__.1:
	.string	"vencRateCtrl"
	.globl	__fixsfdi
	.globl	__floatdidf
	.globl	__nesf2
	.globl	__floatunsidf
	.globl	__fixunssfsi
	.globl	__divdi3
	.globl	__floatdisf
	.globl	__eqdf2
	.globl	__nedf2
	.globl	__gedf2
	.globl	__unorddf2
	.globl	__fixunsdfsi
	.globl	__floatsidf
	.globl	__divdf3
	.globl	__subdf3
	.globl	__fixdfsi
	.globl	__ledf2
	.globl	__gtdf2
	.globl	__ltdf2
	.globl	__gesf2
	.globl	__lesf2
	.globl	__floatunsisf
	.globl	__ltsf2
	.globl	__gtsf2
	.globl	__addsf3
	.globl	__divsf3
	.globl	__floatsisf
	.globl	__fixsfsi
	.globl	__truncdfsf2
	.globl	__adddf3
	.globl	__muldf3
	.globl	__extendsfdf2
	.globl	__subsf3
	.globl	__mulsf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
