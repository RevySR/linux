	.option nopic
	.text
	.align	1
	.type	h265UpdateSeiInfo, @function
h265UpdateSeiInfo:
	addi	sp,sp,-32
	li	a5,16384
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	add	a5,a0,a5
	lw	a3,-556(a5)
	li	a4,40960
	add	a4,a0,a4
	lw	s1,-1608(a4)
	lw	s3,24(a0)
	mv	s2,a0
	beq	a3,zero,.L2
	lw	a3,-552(a5)
.L2:
	li	a5,16384
	sw	a3,128(s1)
	add	a5,s2,a5
	lw	a4,-604(a5)
	li	a3,19
	sw	a4,132(s1)
	beq	a4,a3,.L18
.L3:
	li	a5,16384
	sw	zero,136(s1)
	sw	zero,140(s1)
	add	a5,s2,a5
	lw	a3,-536(a5)
	li	a4,32768
	add	a4,s2,a4
	sw	a3,144(s1)
	lw	a3,984(a4)
	li	a4,40960
	add	a4,s2,a4
	sw	a3,148(s1)
	lw	a5,1448(a5)
	sw	a5,152(s1)
	lw	a4,-2040(a4)
	beq	a4,zero,.L6
	li	a4,1
	beq	a5,a4,.L19
.L6:
	lw	a4,88(s2)
	li	a5,16384
	add	a5,s2,a5
	sw	a4,156(s1)
	lw	a3,1512(a5)
	li	a4,20480
	add	a4,s2,a4
	sw	a3,160(s1)
	lw	a2,1520(a5)
	li	a3,274878464
	addi	a3,a3,-557
	sw	a2,164(s1)
	lw	a2,1272(a5)
	lw	a1,.LC11
	sw	a2,168(s1)
	lw	a2,1276(a5)
	sw	a2,172(s1)
	lw	a2,1280(a5)
	sw	a2,176(s1)
	lw	a2,1284(a5)
	sw	a2,180(s1)
	lw	a5,1288(a5)
	sw	a5,188(s1)
	lw	a5,-2004(a4)
	sw	a5,192(s1)
	lw	a5,-2000(a4)
	mulhu	a5,a5,a3
	srli	a5,a5,9
	sw	a5,196(s1)
	lw	a5,-1996(a4)
	mulhu	a5,a5,a3
	srli	a5,a5,9
	sw	a5,200(s1)
	lw	a5,-1984(a4)
	sw	a5,204(s1)
	lw	a0,-1980(a4)
	call	__mulsf3
	call	__fixsfsi
	li	a5,4096
	sw	zero,212(s1)
	sw	zero,216(s1)
	sw	zero,220(s1)
	sw	zero,224(s1)
	sw	zero,228(s1)
	sw	zero,232(s1)
	sw	zero,236(s1)
	sw	zero,240(s1)
	sw	zero,244(s1)
	sw	zero,248(s1)
	sw	zero,252(s1)
	sw	zero,256(s1)
	sw	zero,260(s1)
	sw	zero,264(s1)
	sw	zero,268(s1)
	sw	zero,272(s1)
	sw	zero,276(s1)
	add	a5,s3,a5
	sw	a0,208(s1)
	sw	zero,280(s1)
	sw	zero,284(s1)
	sw	zero,288(s1)
	sw	zero,292(s1)
	lbu	a4,1854(a5)
	addi	a0,s1,84
	li	a2,44
	sw	a4,296(s1)
	lbu	a4,1855(a5)
	li	a1,0
	sw	a4,300(s1)
	lbu	a4,1856(a5)
	sw	a4,304(s1)
	lbu	a4,1857(a5)
	sw	a4,308(s1)
	lbu	a4,1858(a5)
	sw	a4,312(s1)
	lbu	a4,1859(a5)
	sw	a4,316(s1)
	lbu	a4,1860(a5)
	sw	a4,320(s1)
	lbu	a4,1944(a5)
	sw	a4,324(s1)
	lbu	a4,1945(a5)
	sw	a4,328(s1)
	lw	a4,1924(a5)
	sw	a4,332(s1)
	lw	a4,1928(a5)
	sw	a4,336(s1)
	lw	a4,1932(a5)
	sw	a4,340(s1)
	lw	a4,1936(a5)
	sw	a4,344(s1)
	lbu	a4,1947(a5)
	sw	a4,352(s1)
	lbu	a4,1946(a5)
	sw	a4,356(s1)
	lbu	a4,1949(a5)
	sw	a4,360(s1)
	lbu	a4,1950(a5)
	sw	a4,364(s1)
	lbu	a4,1953(a5)
	sw	a4,368(s1)
	lbu	a4,1954(a5)
	sw	a4,372(s1)
	lw	a4,1956(a5)
	sw	a4,376(s1)
	lw	a4,1960(a5)
	sw	a4,380(s1)
	lw	a5,1964(a5)
	sw	zero,36(s1)
	sw	zero,40(s1)
	sw	a5,384(s1)
	sw	zero,44(s1)
	sw	zero,48(s1)
	sw	zero,52(s1)
	sw	zero,56(s1)
	sw	zero,60(s1)
	sw	zero,64(s1)
	sw	zero,68(s1)
	sw	zero,72(s1)
	sw	zero,76(s1)
	sw	zero,80(s1)
	call	memset
	li	a5,24576
	add	a5,s2,a5
	lw	a4,-1188(a5)
	li	a3,28672
	add	s2,s2,a3
	sw	a4,4(s1)
	lw	a4,-1192(a5)
	sw	a4,8(s1)
	lw	a4,-1220(a5)
	sw	a4,12(s1)
	lw	a4,424(s2)
	sw	a4,16(s1)
	lw	a4,428(s2)
	sw	a4,20(s1)
	lw	a4,-1212(a5)
	sw	a4,24(s1)
	lw	a4,-1208(a5)
	sw	a4,28(s1)
	lw	a5,-1200(a5)
	sw	a5,32(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L18:
	lbu	a4,-581(a5)
	bne	a4,zero,.L20
	lbu	a4,-582(a5)
	beq	a4,zero,.L5
	li	a5,21
	sw	a5,132(s1)
	j	.L3
.L20:
	li	a5,22
	sw	a5,132(s1)
	j	.L3
.L19:
	li	a5,5
	sw	a5,152(s1)
	j	.L6
.L5:
	lbu	a5,-583(a5)
	beq	a5,zero,.L3
	li	a5,20
	sw	a5,132(s1)
	j	.L3
	.size	h265UpdateSeiInfo, .-h265UpdateSeiInfo
	.align	1
	.type	h265ClipSplitParam, @function
h265ClipSplitParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lbu	a5,0(a0)
	li	a4,3
	mv	a6,a4
	bgtu	a5,a4,.L22
	mv	a6,a5
.L22:
	lbu	a1,7(a0)
	lbu	a2,6(a0)
	lbu	a3,8(a0)
	lbu	a5,9(a0)
	lbu	a4,4(a0)
	snez	a2,a2
	snez	a5,a5
	snez	a3,a3
	snez	a4,a4
	snez	a1,a1
	sb	a2,6(a0)
	sb	a3,8(a0)
	sb	a5,9(a0)
	sh	a5,2(a0)
	sb	a4,4(a0)
	sb	a6,0(a0)
	sb	a1,7(a0)
	addi	a5,a0,11
	addi	t1,a0,14
	li	a4,31
	li	a7,63
	li	a2,127
	li	a3,15
.L38:
	lbu	a1,14(a5)
	mv	a6,a1
	bleu	a1,a4,.L23
	li	a6,31
.L23:
	lbu	a1,17(a5)
	sb	a6,14(a5)
	mv	a6,a1
	bleu	a1,a7,.L24
	li	a6,63
.L24:
	lbu	a1,152(a5)
	sb	a6,17(a5)
	mv	a6,a1
	bleu	a1,a2,.L25
	li	a6,127
.L25:
	lbu	a1,155(a5)
	sb	a6,152(a5)
	mv	a6,a1
	bleu	a1,a4,.L26
	li	a6,31
.L26:
	lbu	a1,20(a5)
	sb	a6,155(a5)
	mv	a6,a1
	bleu	a1,a4,.L27
	li	a6,31
.L27:
	lbu	a1,164(a5)
	sb	a6,20(a5)
	mv	a6,a1
	bleu	a1,a4,.L28
	li	a6,31
.L28:
	lbu	a1,149(a5)
	sb	a6,164(a5)
	mv	a6,a1
	bleu	a1,a4,.L29
	li	a6,31
.L29:
	lbu	a1,158(a5)
	sb	a6,149(a5)
	mv	a6,a1
	bleu	a1,a3,.L30
	li	a6,15
.L30:
	lbu	a1,23(a5)
	sb	a6,158(a5)
	mv	a6,a1
	bleu	a1,a2,.L31
	li	a6,127
.L31:
	lbu	a1,161(a5)
	sb	a6,23(a5)
	mv	a6,a1
	bleu	a1,a3,.L32
	li	a6,15
.L32:
	lbu	a1,26(a5)
	sb	a6,161(a5)
	mv	a6,a1
	bleu	a1,a7,.L33
	li	a6,63
.L33:
	lbu	a1,3(a5)
	sb	a6,26(a5)
	mv	a6,a1
	bleu	a1,a4,.L34
	li	a6,31
.L34:
	lbu	a1,0(a5)
	sb	a6,3(a5)
	mv	a6,a1
	bleu	a1,a2,.L35
	li	a6,127
.L35:
	lbu	a1,6(a5)
	sb	a6,0(a5)
	mv	a6,a1
	bleu	a1,a4,.L36
	li	a6,31
.L36:
	lbu	a1,167(a5)
	sb	a6,6(a5)
	mv	a6,a1
	bleu	a1,a3,.L37
	li	a6,15
.L37:
	sb	a6,167(a5)
	addi	a5,a5,1
	bne	a5,t1,.L38
	addi	a5,a0,22
	addi	a4,a0,96
	addi	t5,a0,104
	li	a2,63
	li	t4,-8
	li	t3,7
	li	t1,31
	li	a7,-50
	li	a6,50
.L46:
	lbu	a3,0(a5)
	mv	a1,a3
	bleu	a3,a2,.L39
	li	a1,63
.L39:
	sb	a1,0(a5)
	lw	a3,0(a4)
	bge	a3,t4,.L40
	li	a3,-8
.L40:
	ble	a3,t3,.L41
	li	a3,7
.L41:
	sw	a3,0(a4)
	lbu	a3,18(a5)
	mv	a1,a3
	bleu	a3,t1,.L42
	li	a1,31
.L42:
	lbu	a3,20(a5)
	sb	a1,18(a5)
	mv	a1,a3
	bleu	a3,a2,.L43
	li	a1,63
.L43:
	sb	a1,20(a5)
	lw	a3,56(a4)
	bge	a3,a7,.L44
	li	a3,-50
.L44:
	ble	a3,a6,.L45
	li	a3,50
.L45:
	sw	a3,56(a4)
	addi	a4,a4,4
	addi	a5,a5,1
	bne	t5,a4,.L46
	lw	a7,152(a0)
	lw	a6,156(a0)
	addi	a5,a0,48
	neg	t3,a7
	neg	t1,a6
	andi	t3,t3,0xff
	andi	t1,t1,0xff
	addi	t4,a0,72
	li	t5,-15
	li	a1,127
.L60:
	lw	a2,56(a5)
	bge	a2,zero,.L75
	bge	a2,t5,.L48
	li	a2,-15
.L48:
	neg	a4,a2
.L47:
	lw	a3,80(a5)
	sw	a2,56(a5)
	bge	a3,zero,.L76
	bge	a3,t5,.L50
	li	a3,-15
.L50:
	neg	a2,a3
.L49:
	sw	a3,80(a5)
	bge	a4,a2,.L51
	mv	a4,a2
.L51:
	lw	a2,0(a5)
	bge	a2,a4,.L52
	mv	a2,a4
.L52:
	ble	a2,a1,.L53
	li	a2,127
.L53:
	lw	a3,24(a5)
	bge	a3,a4,.L54
	mv	a3,a4
.L54:
	ble	a3,a1,.L55
	li	a3,127
.L55:
	add	a4,a2,a7
	blt	a4,zero,.L82
.L56:
	add	a4,a3,a6
	blt	a4,zero,.L83
.L58:
	sw	a2,0(a5)
	sw	a3,24(a5)
	addi	a5,a5,4
	bne	t4,a5,.L60
	lbu	a5,45(a0)
	li	a3,63
	mv	a4,a5
	bleu	a5,a3,.L61
	mv	a4,a3
.L61:
	lbu	a5,46(a0)
	sb	a4,45(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L62
	mv	a4,a3
.L62:
	lbu	a5,47(a0)
	sb	a4,46(a0)
	li	a4,15
	mv	a2,a5
	bleu	a5,a4,.L63
	mv	a2,a4
.L63:
	lbu	a4,20(a0)
	lbu	a5,10(a0)
	lbu	a3,21(a0)
	snez	a4,a4
	snez	a5,a5
	sb	a4,20(a0)
	sb	a5,10(a0)
	sb	a2,47(a0)
	li	a5,63
	mv	a4,a3
	bleu	a3,a5,.L64
	mv	a4,a5
.L64:
	lbu	a5,44(a0)
	sb	a4,21(a0)
	li	a4,63
	mv	a3,a5
	bleu	a5,a4,.L65
	mv	a3,a4
.L65:
	lhu	a4,182(a0)
	sb	a3,44(a0)
	li	a3,10
	mv	a5,a4
	bgeu	a4,a3,.L66
	mv	a5,a3
.L66:
	slli	a4,a5,16
	srli	a4,a4,16
	li	a3,500
	bleu	a4,a3,.L67
	mv	a5,a3
	mv	a4,a3
.L67:
	lhu	a2,184(a0)
	sh	a5,182(a0)
	mv	a3,a2
	bgeu	a2,a4,.L68
	mv	a3,a5
.L68:
	slli	a4,a3,16
	srli	a4,a4,16
	li	a5,500
	bleu	a4,a5,.L69
	mv	a3,a5
	mv	a4,a5
.L69:
	lhu	a2,186(a0)
	sh	a3,184(a0)
	mv	a5,a2
	bgeu	a2,a4,.L70
	mv	a5,a3
.L70:
	slli	a2,a5,16
	srli	a2,a2,16
	li	a3,500
	bleu	a2,a3,.L71
	mv	a5,a3
.L71:
	lhu	a3,188(a0)
	sh	a5,186(a0)
	mv	a5,a3
	bgeu	a3,a4,.L72
	mv	a5,a4
.L72:
	slli	a3,a5,16
	srli	a3,a3,16
	li	a4,500
	bleu	a3,a4,.L73
	mv	a5,a4
.L73:
	lbu	a3,190(a0)
	lbu	a4,191(a0)
	lbu	a2,192(a0)
	snez	a3,a3
	snez	a4,a4
	sh	a5,188(a0)
	sb	a4,191(a0)
	sb	a3,190(a0)
	li	a4,4
	mv	a5,a2
	bleu	a2,a4,.L74
	mv	a5,a4
.L74:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sb	a5,192(a0)
	addi	sp,sp,16
	jr	ra
.L76:
	li	a2,0
	li	a3,0
	j	.L49
.L75:
	li	a4,0
	li	a2,0
	j	.L47
.L83:
	mv	a3,t1
	ble	t1,a1,.L58
	li	a3,127
	j	.L58
.L82:
	mv	a2,t3
	ble	t3,a1,.L56
	li	a2,127
	j	.L56
	.size	h265ClipSplitParam, .-h265ClipSplitParam
	.align	1
	.type	h265ClipMbDeltaQpParam, @function
h265ClipMbDeltaQpParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lbu	a5,18(a0)
	li	a3,31
	mv	a4,a3
	bgtu	a5,a3,.L85
	mv	a4,a5
.L85:
	lbu	a5,19(a0)
	sb	a4,18(a0)
	li	a3,31
	mv	a4,a5
	bleu	a5,a3,.L86
	mv	a4,a3
.L86:
	lbu	a5,20(a0)
	sb	a4,19(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L87
	mv	a4,a3
.L87:
	lbu	a5,21(a0)
	sb	a4,20(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L88
	mv	a4,a3
.L88:
	lbu	a5,22(a0)
	sb	a4,21(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L89
	mv	a4,a3
.L89:
	lbu	a5,23(a0)
	sb	a4,22(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L90
	mv	a4,a3
.L90:
	lbu	a5,24(a0)
	sb	a4,23(a0)
	li	a3,7
	mv	a4,a5
	bleu	a5,a3,.L91
	mv	a4,a3
.L91:
	lbu	a5,25(a0)
	sb	a4,24(a0)
	li	a3,7
	mv	a4,a5
	bleu	a5,a3,.L92
	mv	a4,a3
.L92:
	lbu	a5,27(a0)
	sb	a4,25(a0)
	sb	zero,26(a0)
	li	a3,7
	mv	a4,a5
	bleu	a5,a3,.L93
	mv	a4,a3
.L93:
	lbu	a5,28(a0)
	sb	a4,27(a0)
	li	a3,7
	mv	a4,a5
	bleu	a5,a3,.L94
	mv	a4,a3
.L94:
	lbu	a5,29(a0)
	sb	a4,28(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L95
	mv	a4,a3
.L95:
	lbu	a5,30(a0)
	sb	a4,29(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L96
	mv	a4,a3
.L96:
	lbu	a5,31(a0)
	sb	a4,30(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L97
	mv	a4,a3
.L97:
	lbu	a5,32(a0)
	sb	a4,31(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L98
	mv	a4,a3
.L98:
	lbu	a5,33(a0)
	sb	a4,32(a0)
	li	a3,31
	mv	a4,a5
	bleu	a5,a3,.L99
	mv	a4,a3
.L99:
	lbu	a5,34(a0)
	sb	a4,33(a0)
	li	a3,31
	mv	a4,a5
	bleu	a5,a3,.L100
	mv	a4,a3
.L100:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sb	a4,34(a0)
	addi	sp,sp,16
	jr	ra
	.size	h265ClipMbDeltaQpParam, .-h265ClipMbDeltaQpParam
	.align	1
	.type	H265RotSwapDims, @function
H265RotSwapDims:
	addi	sp,sp,-16
	li	a5,20480
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a5,a0,a5
	lw	a5,-2012(a5)
	li	a4,1
	andi	a5,a5,-3
	beq	a5,a4,.L106
.L103:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L106:
	li	a5,16384
	add	a0,a0,a5
	lw	a3,-616(a0)
	lw	a5,-624(a0)
	lw	a2,-612(a0)
	lw	a4,-620(a0)
	addi	a6,a3,15
	addi	a5,a5,15
	addi	a1,a2,15
	addi	a4,a4,15
	xor	a4,a4,a1
	xor	a5,a5,a6
	or	a5,a5,a4
	li	a4,15
	bgtu	a5,a4,.L103
	sw	a2,-616(a0)
	sw	a3,-612(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H265RotSwapDims, .-H265RotSwapDims
	.align	1
	.globl	H265SetCallback
	.type	H265SetCallback, @function
H265SetCallback:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	a1,56(a0)
	sw	a2,60(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	H265SetCallback, .-H265SetCallback
	.align	1
	.globl	H265GetVcs
	.type	H265GetVcs, @function
H265GetVcs:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,28(a0)
	lw	a0,24(a0)
	lw	a5,36(a5)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H265GetVcs, .-H265GetVcs
	.align	1
	.globl	H265SetFbm
	.type	H265SetFbm, @function
H265SetFbm:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a1,zero,.L113
	li	a5,40960
	add	a0,a0,a5
	sw	a1,-1364(a0)
	li	a0,0
.L111:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L113:
	li	a0,-1
	j	.L111
	.size	H265SetFbm, .-H265SetFbm
	.align	1
	.globl	H265RequestHwStaticBuf
	.type	H265RequestHwStaticBuf, @function
H265RequestHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,28(a0)
	lw	a0,24(a0)
	lw	a5,28(a5)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H265RequestHwStaticBuf, .-H265RequestHwStaticBuf
	.align	1
	.globl	H265ReturnHwStaticBuf
	.type	H265ReturnHwStaticBuf, @function
H265ReturnHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,28(a0)
	lw	a0,24(a0)
	lw	a5,32(a5)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H265ReturnHwStaticBuf, .-H265ReturnHwStaticBuf
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC12:
	.string	"cdc"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC14:
	.string	"QPRange: qp_init:%d, i_qp = %d~%d, p_qp = %d~%d, bEnMbQpLimit: %d"
	.align	2
.LC15:
	.string	"\n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: online need change fps %d\n"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: need adt drop frame src %d dst %d.\n"
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: Notice dst fps[%d] > src[%d]\n"
	.text
	.align	1
	.type	h265CheckDynamicSettingParam, @function
h265CheckDynamicSettingParam:
	addi	sp,sp,-32
	li	a4,24576
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	add	a4,a0,a4
	lw	a5,-1084(a4)
	li	a3,20480
	add	a3,a0,a3
	lw	s2,1644(a3)
	mv	s1,a0
	ble	a5,zero,.L122
	lw	a4,-1088(a4)
	ble	a5,a4,.L177
.L122:
	li	a5,16384
	add	a5,s1,a5
	lw	a5,1276(a5)
.L121:
	li	a4,24576
	add	a4,s1,a4
	lw	a3,-1076(a4)
	ble	a3,zero,.L123
	lw	a4,-1080(a4)
	ble	a3,a4,.L178
.L123:
	li	a4,24576
	add	a4,s1,a4
	lw	a4,-1072(a4)
	blt	a4,a5,.L124
	li	a5,16384
	add	a5,s1,a5
	lw	a3,1272(a5)
	ble	a4,a3,.L179
.L124:
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-1068(a5)
	li	a0,20480
	li	a5,16384
	li	a1,24576
	add	a5,s1,a5
	addi	a0,a0,-2004
	addi	a1,a1,-892
	sw	a4,1288(a5)
	add	a0,s1,a0
	add	a1,s1,a1
	li	a2,28
	call	memcpy
	li	a5,32768
	add	a5,s1,a5
	lw	a5,984(a5)
	li	a4,1
	li	s3,20480
	beq	a5,a4,.L180
.L125:
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-1128(a5)
	sw	a4,-1212(a5)
	beq	s2,zero,.L126
	sw	zero,-1084(a5)
	sw	zero,-1088(a5)
	sw	zero,-1076(a5)
	sw	zero,-1080(a5)
.L126:
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L181
.L127:
	li	a4,24576
	add	a4,s1,a4
	lw	a5,-1136(a4)
	bne	a5,zero,.L128
	lw	a5,864(s1)
.L129:
	li	a4,16384
	add	a4,s1,a4
	lw	a4,-640(a4)
	remu	s2,s2,a5
	beq	a4,zero,.L130
	li	a4,24576
	add	a4,s1,a4
	li	a3,1
	sw	a3,-1144(a4)
.L130:
	li	a4,1
	ble	s2,a4,.L131
	addi	a5,a5,-1
	bgt	a5,s2,.L182
.L131:
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-1148(a5)
	li	a3,3
	sw	zero,-1144(a5)
	sw	a3,-1128(a5)
	beq	a4,zero,.L132
	li	a5,16384
	sw	a4,172(s1)
	add	a5,s1,a5
	lw	a5,-556(a5)
	bne	a5,zero,.L183
.L133:
	li	a5,24576
	add	a5,s1,a5
	sw	zero,-1148(a5)
.L132:
	li	a5,24576
	add	a5,s1,a5
	lw	a0,-1152(a5)
	beq	a0,zero,.L140
	li	a4,16384
	add	a4,s1,a4
	lw	a3,1448(a4)
	sw	a0,152(s1)
	sw	zero,-1152(a5)
	li	a5,2
	beq	a3,a5,.L184
	li	s2,36864
	add	s2,s1,s2
	sw	a0,620(s2)
	call	__floatunsisf
	lw	a1,.LC19
	call	__mulsf3
	lw	a1,.LC19
	call	__mulsf3
	sw	a0,-392(s2)
.L140:
	li	a5,16384
	add	a5,s1,a5
	lbu	a5,1452(a5)
	beq	a5,zero,.L145
	li	a5,20480
	add	a5,s1,a5
	lw	a5,1644(a5)
	bne	a5,zero,.L146
	li	a5,24576
	add	a5,s1,a5
	lw	a5,-1232(a5)
	lw	a4,152(s1)
	seqz	a5,a5
	addi	a5,a5,2
	div	a5,a4,a5
	sw	a5,152(s1)
.L145:
	li	a5,24576
	add	a5,s1,a5
	lw	a5,-1132(a5)
	beq	a5,zero,.L119
	li	a4,16384
	add	s1,s1,a4
	sw	a5,-536(s1)
.L119:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L128:
	sw	a5,864(s1)
	sw	zero,-1136(a4)
	j	.L129
.L182:
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-1144(a5)
	li	a5,16384
	add	a5,s1,a5
	sw	a4,-640(a5)
	j	.L131
.L178:
	li	a2,51
	bgt	a4,a2,.L123
	li	a2,16384
	add	a2,s1,a2
	sw	a3,1284(a2)
	sw	a3,1312(a2)
	sw	a4,1280(a2)
	sw	a4,1320(a2)
	j	.L123
.L177:
	li	a3,51
	bgt	a4,a3,.L122
	li	a3,16384
	add	a3,a0,a3
	sw	a5,1276(a3)
	sw	a5,1308(a3)
	sw	a4,1272(a3)
	sw	a4,1316(a3)
	j	.L121
.L146:
	lw	a4,880(s1)
	bne	a5,a4,.L145
	li	a5,24576
	add	a5,s1,a5
	lw	a5,-1232(a5)
	lw	a4,152(s1)
	seqz	a5,a5
	addi	a5,a5,2
	mul	a5,a5,a4
	sw	a5,152(s1)
	j	.L145
.L183:
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,a4,a5
	sw	s4,8(sp)
	srai	a2,a4,31
	li	s2,40960
	lw	a4,0(s3)
	add	s2,s1,s2
	srai	a5,a5,6
	sub	a5,a5,a2
	sw	a5,-1368(s2)
	bleu	a4,a3,.L185
.L134:
	lw	s4,24(s1)
	li	s2,16384
	add	a4,s1,s2
	add	s2,s4,s2
	sw	a5,1304(s2)
	lw	a3,-508(a4)
	lw	a4,1296(s2)
	beq	a3,zero,.L135
	beq	a5,zero,.L135
	bge	a5,a4,.L135
	lw	a2,0(s3)
	li	a3,3
	bleu	a2,a3,.L186
.L136:
	li	a3,20480
	add	a3,s4,a3
	li	a6,1
	li	a0,-1
	li	a1,-1
	li	a2,16384
	sw	a6,-1992(a3)
	sw	a0,-1968(a3)
	sw	a1,-1964(a3)
	add	a2,s4,a2
	lw	a2,1300(a2)
	sw	a4,-1980(a3)
	sw	a5,-1984(a3)
	sw	a2,-1988(a3)
	lw	s4,8(sp)
	j	.L133
.L179:
	sw	a4,1292(a5)
	j	.L124
.L135:
	ble	a5,a4,.L137
	lw	a2,0(s3)
	li	a3,5
	bleu	a2,a3,.L187
.L138:
	li	a5,20480
	add	a5,s4,a5
	sw	zero,-1992(a5)
	lw	s4,8(sp)
	j	.L133
.L180:
	add	s3,s1,s3
	lw	a3,-2004(s3)
	li	a4,2
	bne	a3,a4,.L125
	sw	a5,-2004(s3)
	j	.L125
.L184:
	li	a5,36864
	add	a5,s1,a5
	lw	a5,1516(a5)
	bne	a5,zero,.L140
	sw	s4,8(sp)
	sw	s5,4(sp)
	lw	a5,1504(a4)
	bgeu	a5,a0,.L144
	sw	a0,1504(a4)
	mv	a5,a0
.L144:
	mv	a0,a5
	li	s4,40960
	call	__floatunsisf
	add	s4,s1,s4
	li	s2,36864
	add	s2,s1,s2
	sw	a0,-2044(s4)
	mv	s3,a0
	lw	a0,1480(s2)
	call	__floatsisf
	mv	a1,s3
	call	__mulsf3
	mv	s5,a0
	lw	a0,1492(s2)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s5
	call	__mulsf3
	lw	a1,.LC11
	call	__divsf3
	lw	a1,.LC11
	call	__divsf3
	lw	a1,.LC20
	sw	a0,-2048(s4)
	mv	a0,s3
	call	__mulsf3
	call	__fixunssfsi
	sw	a0,620(s2)
	call	__floatunsisf
	lw	a1,.LC19
	call	__mulsf3
	lw	a1,.LC19
	call	__mulsf3
	sw	a0,-392(s2)
	lw	s4,8(sp)
	lw	s5,4(sp)
	j	.L140
.L137:
	li	a5,20480
	add	s4,s4,a5
	sw	zero,-1992(s4)
	lw	s4,8(sp)
	j	.L133
.L187:
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,20(a3)
	mv	a6,a4
	lla	a3,.LANCHOR0+32
	li	a4,89
	lla	a2,.LC12
	lla	a0,.LC18
	call	_printk
	j	.L138
.L186:
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,12(a3)
	mv	a6,a5
	lla	a3,.LANCHOR0+32
	mv	a5,a4
	lla	a2,.LC12
	li	a4,82
	lla	a0,.LC17
	call	_printk
	lw	a4,1296(s2)
	lw	a5,1304(s2)
	j	.L136
.L181:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,132
	lla	a3,.LANCHOR0
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	a1,24576
	add	a1,s1,a1
	lw	a5,-1080(a1)
	lw	a6,-1068(a1)
	lw	a4,-1076(a1)
	lw	a3,-1088(a1)
	lw	a2,-1084(a1)
	lw	a1,-1072(a1)
	lla	a0,.LC14
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	li	a5,20480
	add	a5,s1,a5
	lw	s2,1644(a5)
	j	.L127
.L185:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0
	li	a4,158
	lla	a2,.LC12
	lla	a0,.LC16
	call	_printk
	lw	a5,-1368(s2)
	j	.L134
	.size	h265CheckDynamicSettingParam, .-h265CheckDynamicSettingParam
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"PqpMax: %d, PqpMin: %d\n"
	.align	2
.LC22:
	.string	"maxKeyItl: %d, bitRate: %d, frameRate: %d\n"
	.align	2
.LC23:
	.string	"dstWidthMB: %d, eProductMode: %d\n"
	.align	2
.LC24:
	.string	"CodecType:%d, envlv: %d\n"
	.text
	.align	1
	.type	VbrCtxParamInit, @function
VbrCtxParamInit:
	addi	sp,sp,-32
	li	a5,16384
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	add	a5,a0,a5
	addi	s0,sp,32
	li	a3,32768
	lw	a2,1280(a5)
	add	a3,a0,a3
	li	a4,4096
	add	a4,a3,a4
	sw	a2,-348(a4)
	lw	a2,1272(a5)
	li	a1,3
	sw	a2,-356(a4)
	lw	a2,1284(a5)
	sw	a2,-344(a4)
	lw	a2,1276(a5)
	sw	a2,-352(a4)
	lw	a2,864(a0)
	sw	a2,1028(a3)
	lw	a2,100(a0)
	sw	a2,1032(a3)
	lw	a2,104(a0)
	sw	a2,1036(a3)
	lw	a2,88(a0)
	sw	a2,-388(a4)
	lw	a4,92(a0)
	addi	a4,a4,15
	srli	a4,a4,4
	sw	a4,-476(a5)
	lw	a2,96(a0)
	addi	a2,a2,15
	srli	a2,a2,4
	sw	a2,-472(a5)
	sw	a1,1060(a3)
	bne	a4,zero,.L189
	li	a4,120
.L189:
	li	s1,32768
	add	s1,a0,s1
	li	a5,24576
	sw	a4,1000(s1)
	sw	a2,1004(s1)
	add	a0,a0,a5
	lw	a4,-1220(a0)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	li	s2,4096
	lw	a5,0(s4)
	add	s2,s1,s2
	sw	a4,36(s2)
	li	s3,2
	bleu	a5,s3,.L198
.L188:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L198:
	sw	s5,4(sp)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,585
	lla	a3,.LANCHOR0+56
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a2,-344(s2)
	lw	a1,-348(s2)
	lla	a0,.LC21
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s3,.L199
.L197:
	lw	s5,4(sp)
	j	.L188
.L199:
	lw	a1,8(s5)
	li	a4,586
	lla	a3,.LANCHOR0+56
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a3,1036(s1)
	lw	a2,1032(s1)
	lw	a1,1028(s1)
	lla	a0,.LC22
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s3,.L197
	lw	a1,8(s5)
	li	a4,587
	lla	a3,.LANCHOR0+56
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a2,-388(s2)
	lw	a1,1000(s1)
	lla	a0,.LC23
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s3,.L197
	lw	a1,8(s5)
	li	a4,588
	lla	a3,.LANCHOR0+56
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a2,36(s2)
	lw	a1,1060(s1)
	lla	a0,.LC24
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s5,4(sp)
	j	.L188
	.size	VbrCtxParamInit, .-VbrCtxParamInit
	.section	.rodata.str1.4
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: vbv(Byte) full: %dx%d, ch:%d, Total:%d, Unused:%d, Valid:%d, ValidFrmN:%d, Th:%d\n"
	.text
	.align	1
	.type	h265AdapCallback_checkBitstreamBufIsFull, @function
h265AdapCallback_checkBitstreamBufIsFull:
	addi	sp,sp,-48
	li	a5,16384
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	add	a5,a0,a5
	addi	s0,sp,48
	lw	a4,-440(a5)
	lw	a3,160(a0)
	lw	a5,-436(a5)
	mv	s1,a0
	mul	a4,a4,a5
	bne	a3,zero,.L202
	srli	a3,a4,1
	sw	a3,160(a0)
.L202:
	slli	a5,a4,1
	add	a5,a5,a4
	srli	a5,a5,1
	bgeu	a5,a3,.L203
	sw	a5,160(s1)
.L203:
	li	s2,16384
	add	s2,s1,s2
	lw	a0,1208(s2)
	call	BitStreamFreeBufferSize
	lw	a4,160(s1)
	li	a5,0
	bge	a0,a4,.L200
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a3,a5,.L208
.L205:
	li	a5,1
.L200:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	mv	a0,a5
	addi	sp,sp,48
	jr	ra
.L208:
	lw	a3,1208(s2)
	li	a5,20480
	add	s1,s1,a5
	lw	a2,36(a3)
	lw	a0,44(a3)
	lw	a7,-1784(s1)
	lw	a6,-620(s2)
	lw	a5,-624(s2)
	sw	a4,16(sp)
	lw	a3,56(a3)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	sub	t1,a2,a0
	li	a4,8192
	sw	t1,4(sp)
	sw	a3,12(sp)
	sw	a0,8(sp)
	sw	a2,0(sp)
	addi	a4,a4,-1999
	lla	a3,.LANCHOR0+72
	lla	a2,.LC12
	lla	a0,.LC25
	call	_printk
	j	.L205
	.size	h265AdapCallback_checkBitstreamBufIsFull, .-h265AdapCallback_checkBitstreamBufIsFull
	.align	1
	.type	h265InitDefault3dParam, @function
h265InitDefault3dParam:
	li	a5,-1171353600
	addi	a5,a5,-1117
	mulhu	t1,a1,a5
	li	t3,4096
	addi	a7,t3,-16
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	add	a4,a0,t3
	addi	s0,sp,16
	lw	t4,548(a4)
	mulhu	a6,a2,a5
	srli	t1,t1,3
	addi	t1,t1,15
	and	t0,t1,a7
	li	a3,100728832
	li	t6,1
	addi	a3,a3,1
	snez	t4,t4
	sb	t4,1852(a4)
	sw	a3,1856(a4)
	srli	a6,a6,3
	addi	a6,a6,15
	and	a7,a6,a7
	div	a2,a2,a7
	li	t5,64
	add	a5,a0,t3
	sb	t5,1868(a4)
	sh	zero,1860(a4)
	sw	zero,1864(a4)
	sh	t6,1854(a4)
	sb	zero,1869(a5)
	sb	zero,1870(a5)
	sb	zero,1871(a5)
	sb	zero,1872(a5)
	sb	zero,1873(a5)
	sb	zero,1874(a5)
	sb	zero,1875(a5)
	sb	zero,1876(a5)
	sb	zero,1877(a5)
	sb	zero,1878(a5)
	sb	zero,1879(a5)
	sb	zero,1880(a5)
	sb	zero,1881(a5)
	sb	zero,1882(a5)
	sb	zero,1883(a5)
	sb	zero,1884(a5)
	sb	zero,1885(a5)
	sb	zero,1886(a5)
	sb	zero,1887(a5)
	sb	zero,1888(a5)
	sb	zero,1889(a5)
	li	t5,16842752
	sb	zero,1890(a5)
	li	a7,256
	sb	zero,1891(a5)
	sb	zero,1892(a5)
	sb	zero,1893(a5)
	div	a1,a1,t0
	add	a3,a2,t6
	sb	zero,1894(a5)
	sb	zero,1895(a5)
	addi	t5,t5,257
	sb	t6,1950(a4)
	sw	t5,1944(a4)
	sh	a7,1948(a4)
	sb	zero,1896(a5)
	sb	zero,1897(a5)
	sb	zero,1898(a5)
	sb	zero,1899(a5)
	sb	zero,1900(a5)
	sb	zero,1901(a5)
	sb	zero,1902(a5)
	sb	zero,1903(a5)
	sb	zero,1904(a5)
	sb	zero,1905(a5)
	sb	zero,1906(a5)
	sb	zero,1907(a5)
	sb	zero,1908(a5)
	sb	zero,1909(a5)
	sb	zero,1910(a5)
	sb	zero,1911(a5)
	sb	zero,1912(a5)
	sb	zero,1913(a5)
	sb	zero,1914(a5)
	sb	zero,1915(a5)
	sb	zero,1916(a5)
	sb	zero,1917(a5)
	sb	zero,1918(a5)
	sb	zero,1919(a5)
	sb	zero,1920(a5)
	srli	t1,t1,4
	add	t4,a1,t6
	mul	t4,t4,a3
	sb	zero,1921(a5)
	sb	zero,1922(a5)
	srli	a6,a6,4
	sb	t1,1952(a4)
	sb	a6,1951(a4)
	sw	a1,1932(a4)
	sw	a2,1936(a4)
	add	a0,a0,t3
	li	a5,2
	sw	t4,1940(a4)
	sb	a5,1953(a0)
	sb	a5,1954(a0)
	sw	a7,1956(a4)
	sw	a7,1960(a4)
	sw	a7,1964(a4)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	h265InitDefault3dParam, .-h265InitDefault3dParam
	.align	1
	.type	h265InitRps, @function
h265InitRps:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	mv	s2,a1
	addi	a3,a0,896
	beq	a1,zero,.L275
	li	a5,24576
	add	a5,a0,a5
	lw	a5,-1288(a5)
	li	a4,6
	bgtu	a5,a4,.L211
	lla	a4,.L267
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L267:
	.word	.L211-.L267
	.word	.L219-.L267
	.word	.L211-.L267
	.word	.L224-.L267
	.word	.L232-.L267
	.word	.L216-.L267
	.word	.L250-.L267
	.text
.L260:
	li	a4,76
	mul	a1,a1,a4
	li	a5,18
	add	a1,a3,a1
	sw	a5,0(a1)
	lw	a5,872(s1)
	mul	a5,a5,a4
	add	a5,a3,a5
	sw	zero,4(a5)
	lw	a5,872(s1)
	mul	a5,a5,a4
	add	a5,a3,a5
	sb	zero,44(a5)
.L211:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L275:
	li	a2,4096
	mv	a0,a3
	addi	a2,a2,844
	call	memset
	li	a5,24576
	add	a5,s1,a5
	lw	a5,-1288(a5)
	li	a4,6
	mv	a3,a0
	bgtu	a5,a4,.L211
	lla	a4,.L215
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L215:
	.word	.L211-.L215
	.word	.L219-.L215
	.word	.L211-.L215
	.word	.L218-.L215
	.word	.L217-.L215
	.word	.L216-.L215
	.word	.L214-.L215
	.text
.L214:
	li	a2,4096
	addi	a2,a2,844
	li	a1,0
	call	memset
	mv	a3,a0
.L250:
	li	a5,4096
	add	a5,s1,a5
	li	a4,256
	sh	a4,1740(a5)
	lw	a1,872(s1)
	li	a0,2
	li	a5,514
	sw	a0,888(s1)
	sh	a5,892(s1)
	ble	a1,zero,.L260
	mv	a5,a3
	li	a2,0
	li	a4,1
	li	a7,-1
	mv	t5,a0
	li	t4,3
	li	t3,-2
	li	t1,4
	j	.L259
.L277:
	lw	a1,4(a5)
	beq	a1,a4,.L276
	sb	a4,36(a5)
	lw	a6,880(s1)
	sb	zero,44(a5)
	sw	a0,20(a5)
	rem	a6,a1,a6
	sw	a0,24(a5)
	sw	a0,56(a5)
	sw	t1,64(a5)
	sw	a7,68(a5)
	sw	a4,72(a5)
	sub	a1,a1,a6
	neg	a6,a6
	sw	a1,40(a5)
	sw	a6,60(a5)
.L255:
	lw	a1,872(s1)
	addi	a5,a5,76
	ble	a1,a2,.L260
.L259:
	mv	a1,a2
	addi	a2,a2,1
	bne	s2,zero,.L252
	sw	a2,4(a5)
.L252:
	sw	a4,0(a5)
	sw	zero,8(a5)
	sw	zero,12(a5)
	sw	zero,16(a5)
	sw	a4,48(a5)
	sw	a7,52(a5)
	sb	a4,44(a5)
	beq	a1,zero,.L277
	beq	a1,a4,.L278
	lw	a6,872(s1)
	addi	a6,a6,-1
	beq	a6,a1,.L279
	sb	a4,36(a5)
	lw	a1,880(s1)
	lw	a6,4(a5)
	sw	a0,20(a5)
	sw	a0,24(a5)
	rem	a1,a6,a1
	sw	t4,56(a5)
	sw	t3,60(a5)
	sw	zero,64(a5)
	sw	t1,72(a5)
	sw	a7,76(a5)
	sw	a4,80(a5)
	sub	a6,a6,a1
	neg	a1,a1
	sw	a6,40(a5)
	sw	a1,68(a5)
	j	.L255
.L219:
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sh	a4,1740(a5)
	lw	a1,872(s1)
	li	a5,257
	sw	a4,888(s1)
	sh	a5,892(s1)
	ble	a1,zero,.L225
	mv	a5,a3
	li	a2,0
	li	a0,-1
	li	a7,2
	li	a6,-2
.L223:
	mv	a1,a2
	addi	a2,a2,1
	bne	s2,zero,.L222
	sw	a2,4(a5)
.L222:
	snez	a1,a1
	sb	a1,44(a5)
	sw	a4,0(a5)
	sw	zero,8(a5)
	sw	zero,12(a5)
	sw	zero,16(a5)
	sw	a4,48(a5)
	sw	a0,52(a5)
	sb	zero,36(a5)
	sw	a4,20(a5)
	sw	a4,24(a5)
	sw	a7,56(a5)
	sw	a6,60(a5)
	sw	zero,64(a5)
	sw	a0,68(a5)
	sw	a4,72(a5)
	lw	a1,872(s1)
	addi	a5,a5,76
	bgt	a1,a2,.L223
.L225:
	li	a5,76
	mul	a1,a1,a5
	li	a4,18
	li	a2,1
	li	a0,-1
	add	a1,a3,a1
	sw	a4,0(a1)
	lw	a4,872(s1)
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	zero,4(a4)
	lw	a4,872(s1)
	mul	a4,a4,a5
	add	a4,a3,a4
	sb	zero,44(a4)
	lw	a4,872(s1)
	add	a4,a4,a2
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	a2,20(a4)
	lw	a4,872(s1)
	add	a4,a4,a2
	mul	a4,a4,a5
	add	a4,a3,a4
	sb	a2,44(a4)
	lw	a4,872(s1)
	add	a4,a4,a2
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	a2,48(a4)
	lw	a4,872(s1)
	add	a4,a4,a2
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	a0,52(a4)
	lw	a4,872(s1)
	add	a4,a4,a2
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	a2,56(a4)
	lw	a4,872(s1)
	add	a4,a4,a2
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	a0,60(a4)
	lw	a4,872(s1)
	add	a4,a4,a2
	mul	a5,a4,a5
	add	a5,a3,a5
	sw	a2,64(a5)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L218:
	li	a2,4096
	addi	a2,a2,844
	li	a1,0
	call	memset
	mv	a3,a0
.L224:
	li	a5,4096
	add	a5,s1,a5
	li	a4,256
	sh	a4,1740(a5)
	lw	a1,872(s1)
	li	a7,2
	li	a5,514
	sw	a7,888(s1)
	sh	a5,892(s1)
	ble	a1,zero,.L225
	mv	a5,a3
	li	a2,0
	li	a4,1
	li	a0,-1
	li	t3,3
	li	t1,-2
	li	t4,4
	j	.L230
.L280:
	sb	zero,36(a5)
	sb	zero,44(a5)
	sw	a4,20(a5)
	sw	a4,24(a5)
	sw	t3,56(a5)
	sw	t1,60(a5)
	sw	zero,64(a5)
	lw	a1,872(s1)
	sw	zero,72(a5)
	sw	a0,76(a5)
	neg	a1,a1
	sw	a1,68(a5)
	sw	a4,80(a5)
.L228:
	lw	a1,872(s1)
	addi	a5,a5,76
	ble	a1,a2,.L225
.L230:
	mv	a1,a2
	addi	a2,a2,1
	bne	s2,zero,.L226
	sw	a2,4(a5)
.L226:
	sw	a4,0(a5)
	sw	zero,8(a5)
	sw	zero,12(a5)
	sw	zero,16(a5)
	sw	a4,48(a5)
	sw	a0,52(a5)
	sb	a4,44(a5)
	beq	a1,zero,.L280
	beq	a1,a4,.L281
	lw	a6,4(a5)
	sb	a4,36(a5)
	sw	a7,20(a5)
	sub	a1,a6,a1
	addi	a1,a1,-1
	sub	a6,a1,a6
	sw	a7,24(a5)
	sw	t3,56(a5)
	sw	t1,60(a5)
	sw	zero,64(a5)
	sw	t4,72(a5)
	sw	a0,76(a5)
	sw	a4,80(a5)
	sw	a6,68(a5)
	sw	a1,40(a5)
	j	.L228
.L216:
	li	a5,4096
	add	a5,s1,a5
	li	a4,256
	sh	a4,1740(a5)
	lw	a1,872(s1)
	li	a6,2
	li	a5,514
	sw	a6,888(s1)
	sh	a5,892(s1)
	ble	a1,zero,.L260
	mv	a5,a3
	li	a2,0
	li	a4,1
	li	a0,-1
	li	t4,3
	li	t3,-2
	li	t1,4
	j	.L266
.L282:
	sb	zero,36(a5)
	sb	zero,44(a5)
	sw	a4,20(a5)
	sw	a4,24(a5)
	sw	a6,56(a5)
	lw	a1,872(s1)
	sw	zero,64(a5)
	sw	a0,68(a5)
	not	a1,a1
	sw	a1,60(a5)
	sw	a4,72(a5)
.L263:
	lw	a1,872(s1)
	addi	a5,a5,76
	ble	a1,a2,.L260
.L266:
	mv	a1,a2
	addi	a2,a2,1
	bne	s2,zero,.L261
	sw	a2,4(a5)
.L261:
	sw	a4,0(a5)
	sw	zero,8(a5)
	sw	zero,12(a5)
	sw	zero,16(a5)
	sw	a4,48(a5)
	sw	a0,52(a5)
	sb	a4,44(a5)
	beq	a1,zero,.L282
	beq	a1,a4,.L283
	lw	a7,872(s1)
	addi	a7,a7,-1
	beq	a7,a1,.L284
	sb	a4,36(a5)
	lw	a1,872(s1)
	lw	a7,4(a5)
	sw	a6,20(a5)
	sw	a6,24(a5)
	rem	a1,a7,a1
	sw	t4,56(a5)
	sw	t3,60(a5)
	sw	zero,64(a5)
	sw	t1,72(a5)
	sw	a0,76(a5)
	sw	a4,80(a5)
	sub	a7,a7,a1
	neg	a1,a1
	sw	a7,40(a5)
	sw	a1,68(a5)
	j	.L263
.L232:
	li	a5,24576
	sw	s3,12(sp)
	add	a5,s1,a5
	lw	s3,-1280(a5)
.L231:
	li	a5,4096
	lw	a2,872(s1)
	add	a5,s1,a5
	bne	s3,zero,.L233
	li	a4,256
	sh	a4,1740(a5)
	li	a7,2
	li	a5,514
	sw	a7,888(s1)
	sh	a5,892(s1)
	ble	a2,zero,.L234
	mv	a5,a3
	li	a1,0
	li	a4,1
	li	a0,-1
	li	t4,3
	li	t1,-2
	li	t5,4
	li	t3,-3
	j	.L239
.L285:
	sb	zero,36(a5)
	sb	zero,44(a5)
	sw	a4,20(a5)
	sw	a4,24(a5)
	sw	t4,56(a5)
	sw	t1,60(a5)
	sw	zero,64(a5)
	sw	t3,68(a5)
	sw	zero,72(a5)
	sw	a0,76(a5)
	sw	a4,80(a5)
.L237:
	lw	a2,872(s1)
	addi	a5,a5,76
	ble	a2,a1,.L234
.L239:
	mv	a2,a1
	addi	a1,a1,1
	bne	s2,zero,.L235
	sw	a1,4(a5)
.L235:
	sw	a4,0(a5)
	sw	zero,8(a5)
	sw	zero,12(a5)
	sw	zero,16(a5)
	sw	a4,48(a5)
	sw	a0,52(a5)
	sb	a4,44(a5)
	sb	a4,36(a5)
	beq	a2,zero,.L285
	lw	a6,4(a5)
	sw	a7,20(a5)
	sw	a7,24(a5)
	addi	a6,a6,-2
	sw	a6,40(a5)
	beq	a2,a4,.L286
	sw	t4,56(a5)
	sw	t1,60(a5)
	sw	t5,64(a5)
	sw	t3,68(a5)
	sw	zero,72(a5)
	sw	a0,76(a5)
	sw	a4,80(a5)
	j	.L237
.L217:
	li	a5,24576
	li	a2,4096
	sw	s3,12(sp)
	add	a5,s1,a5
	addi	a2,a2,844
	li	a1,0
	lw	s3,-1280(a5)
	call	memset
	mv	a3,a0
	j	.L231
.L281:
	lw	a1,4(a5)
	sb	a4,36(a5)
	sw	a7,20(a5)
	addi	a1,a1,-2
	sw	a7,24(a5)
	sw	a7,56(a5)
	sw	t1,60(a5)
	sw	t4,64(a5)
	sw	a0,68(a5)
	sw	a4,72(a5)
	sw	a1,40(a5)
	j	.L228
.L276:
	sb	zero,36(a5)
	sb	zero,44(a5)
	sw	a4,20(a5)
	sw	a4,24(a5)
	sw	a0,56(a5)
	lw	a1,872(s1)
	sw	zero,64(a5)
	sw	a7,68(a5)
	neg	a1,a1
	sw	a1,60(a5)
	sw	a4,72(a5)
	j	.L255
.L278:
	lw	a1,4(a5)
	sb	a4,36(a5)
	beq	a1,t5,.L287
	lw	a6,880(s1)
	sw	a0,20(a5)
	sw	a0,24(a5)
	rem	a6,a1,a6
	sw	t4,56(a5)
	sw	t3,60(a5)
	sw	zero,64(a5)
	sw	t1,72(a5)
	sw	a7,76(a5)
	sw	a4,80(a5)
	sub	a1,a1,a6
	neg	a6,a6
	sw	a1,40(a5)
	sw	a6,68(a5)
	j	.L255
.L283:
	lw	a1,4(a5)
	sb	a4,36(a5)
	sw	a6,20(a5)
	addi	a1,a1,-2
	sw	a6,24(a5)
	sw	a6,56(a5)
	sw	t3,60(a5)
	sw	t1,64(a5)
	sw	a0,68(a5)
	sw	a4,72(a5)
	sw	a1,40(a5)
	j	.L263
.L279:
	sb	zero,44(a5)
	sb	a4,36(a5)
	lw	a1,880(s1)
	lw	a6,4(a5)
	sw	a4,20(a5)
	sw	a4,24(a5)
	rem	a1,a6,a1
	sw	t4,56(a5)
	sw	t3,60(a5)
	sw	zero,64(a5)
	sw	t1,72(a5)
	sw	a7,76(a5)
	sw	zero,80(a5)
	sub	a6,a6,a1
	neg	a1,a1
	sw	a6,40(a5)
	sw	a1,68(a5)
	j	.L255
.L284:
	sb	zero,44(a5)
	sb	a4,36(a5)
	lw	a7,872(s1)
	lw	a1,4(a5)
	sw	a4,20(a5)
	neg	t5,a7
	sub	a1,a1,a7
	sw	a4,24(a5)
	sw	t4,56(a5)
	sw	t3,60(a5)
	sw	zero,64(a5)
	sw	t1,72(a5)
	sw	a0,76(a5)
	sw	zero,80(a5)
	sw	a1,40(a5)
	sw	t5,68(a5)
	j	.L263
.L286:
	sw	a7,56(a5)
	sw	t1,60(a5)
	sw	t5,64(a5)
	sw	a0,68(a5)
	sw	a4,72(a5)
	j	.L237
.L234:
	li	a4,76
	mul	a2,a2,a4
	li	a5,18
	add	a2,a3,a2
	sw	a5,0(a2)
	lw	a5,872(s1)
	mul	a5,a5,a4
	add	a5,a3,a5
	sw	zero,4(a5)
	lw	a5,872(s1)
	mul	a5,a5,a4
	add	a5,a3,a5
	sb	zero,44(a5)
	lw	s3,12(sp)
	j	.L211
.L233:
	li	a4,1
	sh	a4,1740(a5)
	li	a7,3
	li	a5,514
	sw	a7,888(s1)
	sh	a5,892(s1)
	ble	a2,zero,.L240
	mv	a5,a3
	li	a1,0
	mv	t5,a4
	li	a0,-1
	li	t4,2
	li	t3,-2
	li	t6,4
	not	t1,s3
	j	.L249
.L288:
	sb	zero,36(a5)
	sb	zero,44(a5)
	sw	a4,20(a5)
	sw	a4,24(a5)
	sw	a7,56(a5)
	sw	t3,60(a5)
	sw	zero,64(a5)
	sw	t1,68(a5)
	sw	zero,72(a5)
	sw	a0,76(a5)
	sw	a4,80(a5)
.L243:
	lw	a2,872(s1)
	addi	a5,a5,76
	ble	a2,a1,.L240
.L249:
	mv	a2,a1
	addi	a1,a1,1
	bne	s2,zero,.L241
	sw	a1,4(a5)
.L241:
	sw	a4,0(a5)
	sw	zero,8(a5)
	sw	zero,12(a5)
	sw	zero,16(a5)
	sw	a4,48(a5)
	sw	a0,52(a5)
	sb	a4,44(a5)
	sb	a4,36(a5)
	beq	a2,zero,.L288
	rem	t0,a2,s3
	lw	a6,4(a5)
	bne	t0,zero,.L244
	addi	a6,a6,-2
	sw	a6,40(a5)
	sw	t4,20(a5)
	sw	t4,24(a5)
	sw	a7,56(a5)
	sw	t3,60(a5)
	sw	t6,64(a5)
	sw	t1,68(a5)
	sw	zero,72(a5)
	sw	a0,76(a5)
	sw	a4,80(a5)
	j	.L243
.L244:
	beq	a2,t5,.L289
	beq	t0,t5,.L290
	li	t2,2
	beq	t0,t2,.L291
	sw	s4,8(sp)
	addi	s4,s3,-1
	beq	t0,s4,.L292
	neg	a2,a2
	rem	a2,a2,s3
	addi	a6,a6,-2
	li	t0,3
	sw	a6,40(a5)
	sw	t2,24(a5)
	li	a6,4
	sw	t2,80(a5)
	sw	t0,20(a5)
	li	t2,-2
	li	t0,-3
	sw	zero,72(a5)
	sw	a0,84(a5)
	sw	a4,88(a5)
	sw	a6,56(a5)
	sw	a6,64(a5)
	sw	t2,60(a5)
	sw	t0,68(a5)
	addi	a2,a2,-1
	sw	a2,76(a5)
	lw	s4,8(sp)
	j	.L243
.L240:
	li	a5,76
	mul	a2,a2,a5
	li	a4,18
	li	a1,1
	li	a0,-1
	add	a2,a3,a2
	sw	a4,0(a2)
	lw	a4,872(s1)
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	zero,4(a4)
	lw	a4,872(s1)
	mul	a4,a4,a5
	add	a4,a3,a4
	sb	zero,44(a4)
	lw	a4,872(s1)
	add	a4,a4,a1
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	a1,20(a4)
	lw	a4,872(s1)
	add	a4,a4,a1
	mul	a4,a4,a5
	add	a4,a3,a4
	sb	a1,44(a4)
	lw	a4,872(s1)
	add	a4,a4,a1
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	a1,48(a4)
	lw	a4,872(s1)
	add	a4,a4,a1
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	a0,52(a4)
	lw	a4,872(s1)
	add	a4,a4,a1
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	a1,56(a4)
	lw	a4,872(s1)
	add	a4,a4,a1
	mul	a4,a4,a5
	add	a4,a3,a4
	sw	a0,60(a4)
	lw	a4,872(s1)
	add	a4,a4,a1
	mul	a5,a4,a5
	add	a5,a3,a5
	sw	a1,64(a5)
	lw	s3,12(sp)
	j	.L211
.L287:
	lw	a1,880(s1)
	li	a6,4
	sw	a6,64(a5)
	rem	a1,a0,a1
	sw	a0,20(a5)
	sw	a0,24(a5)
	sw	a0,56(a5)
	sw	a7,68(a5)
	sw	a4,72(a5)
	sub	a6,a0,a1
	neg	a1,a1
	sw	a6,40(a5)
	sw	a1,60(a5)
	j	.L255
.L289:
	li	a2,2
	addi	a6,a6,-2
	sw	a6,40(a5)
	sw	a2,20(a5)
	li	a6,-2
	sw	a2,24(a5)
	sw	a2,56(a5)
	li	a2,4
	sw	a0,68(a5)
	sw	a4,72(a5)
	sw	a6,60(a5)
	sw	a2,64(a5)
	j	.L243
.L291:
	li	a2,3
	addi	a6,a6,-2
	sw	a6,40(a5)
	li	t2,-2
	li	a6,4
	sw	a2,20(a5)
	sw	a2,56(a5)
	li	a2,-3
	sw	t0,24(a5)
	sw	t0,72(a5)
	sw	a0,76(a5)
	sw	a4,80(a5)
	sw	t2,60(a5)
	sw	a6,64(a5)
	sw	a2,68(a5)
	j	.L243
.L290:
	li	a2,2
	addi	a6,a6,-2
	sw	a6,40(a5)
	sw	a2,20(a5)
	li	a6,3
	sw	a2,24(a5)
	li	a2,-2
	sw	a6,56(a5)
	sw	a2,60(a5)
	li	a6,4
	li	a2,-3
	sw	zero,72(a5)
	sw	a0,76(a5)
	sw	a4,80(a5)
	sw	a6,64(a5)
	sw	a2,68(a5)
	j	.L243
.L292:
	li	a2,4
	sub	a6,a6,s3
	sw	a6,40(a5)
	sw	a2,56(a5)
	sw	a2,80(a5)
	li	t0,-2
	li	a6,-3
	neg	a2,s3
	sw	t2,20(a5)
	sw	t2,24(a5)
	sw	zero,64(a5)
	sw	zero,72(a5)
	sw	a0,84(a5)
	sw	a4,88(a5)
	sw	t0,60(a5)
	sw	a6,68(a5)
	sw	a2,76(a5)
	lw	s4,8(sp)
	j	.L243
	.size	h265InitRps, .-h265InitRps
	.section	.rodata.str1.4
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: \033[40;31mgop_size is wrong\n\033[0m\n"
	.text
	.align	1
	.type	h265InitGop, @function
h265InitGop:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	addi	s2,a0,896
	beq	a1,zero,.L294
	lw	a5,0(a1)
	li	a4,62
	addi	a3,a5,-1
	bleu	a3,a4,.L295
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L309
.L294:
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,1741(a5)
	bne	a5,zero,.L301
	li	a4,1
	mv	a2,a4
	mv	a3,a4
.L300:
	li	a5,4096
	add	a5,s1,a5
	sw	a4,888(s1)
	sb	a2,1740(a5)
	lw	a5,872(s1)
	sb	a3,893(s1)
	sb	a3,892(s1)
	sw	a5,884(s1)
	li	a1,0
	mv	a0,s1
	call	h265InitRps
.L299:
	li	a0,4096
	addi	a0,a0,1744
	li	a2,4096
	mv	a1,s2
	add	a0,s1,a0
	addi	a2,a2,844
	call	memcpy
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L295:
	sw	a5,872(a0)
	lw	a4,4(a1)
	rem	a3,a4,a5
	beq	a3,zero,.L296
	slli	a4,a5,1
.L296:
	sw	a4,880(s1)
	sw	a5,884(s1)
	lw	a3,8(a1)
	li	a5,4096
	add	a4,a1,a5
	sw	a3,888(s1)
	lbu	a3,12(a1)
	add	a5,s1,a5
	sb	a3,892(s1)
	lbu	a3,13(a1)
	sb	a3,893(s1)
	lbu	a3,860(a4)
	sb	a3,1740(a5)
	lbu	a3,861(a4)
	sb	a3,1741(a5)
	lbu	a5,862(a4)
	bne	a5,zero,.L310
	li	a1,0
	mv	a0,s1
	call	h265InitRps
.L298:
	li	a5,1
	sb	a5,894(s1)
	j	.L299
.L301:
	li	a4,2
	mv	a3,a4
	li	a2,0
	j	.L300
.L310:
	lw	a2,0(a1)
	li	a5,76
	addi	a1,a1,16
	mul	a2,a2,a5
	mv	a0,s2
	addi	a2,a2,152
	call	memcpy
	j	.L298
.L309:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1844
	lla	a3,.LANCHOR0+116
	lla	a2,.LC12
	lla	a0,.LC26
	call	_printk
	j	.L294
	.size	h265InitGop, .-h265InitGop
	.section	.rodata.str1.4
	.align	2
.LC27:
	.string	"%s: %s <%s:%u>: \033[40;31mconfig slice header error\033[0m\n"
	.align	2
.LC28:
	.string	"%s: %s <%s:%u>: \033[40;31mH265WriteSliceHeaderBySw error\033[0m\n"
	.text
	.align	1
	.type	h265AdapCallback_writeSliceHeader, @function
h265AdapCallback_writeSliceHeader:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,0(a2)
	mv	s1,a0
	mv	s2,a3
	sb	a5,840(a0)
	lw	a4,4(a2)
	li	a5,20480
	add	a5,a0,a5
	sb	a4,841(a0)
	lw	a4,8(a2)
	sw	a4,-2016(a5)
	sw	a1,20(a0)
	call	mutex_lock
	lw	a5,168(s1)
	bne	a5,zero,.L312
	li	a0,40960
	addi	a0,a0,-1544
	li	a2,176
	li	a1,0
	add	a0,s1,a0
	call	memset
	mv	a0,s1
	call	h265CheckSei
	mv	a0,s1
	call	H265ConfigSliceHeader
	blt	a0,zero,.L319
	mv	a0,s1
	call	H265WriteSliceHeaderBySw
	blt	a0,zero,.L320
.L312:
	mv	a0,s1
	call	mutex_unlock
	lw	a5,64(s1)
	li	a0,0
	sw	a5,8(s2)
	lw	a5,68(s1)
	sw	a5,12(s2)
	lw	a5,72(s1)
	sw	a5,0(s2)
	lw	a5,76(s1)
	sw	a5,4(s2)
.L311:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L319:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L321
.L316:
	mv	a0,s1
	call	mutex_unlock
	li	a0,-1
	j	.L311
.L320:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L316
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1958
	lla	a3,.LANCHOR0+128
	lla	a2,.LC12
	lla	a0,.LC28
	call	_printk
	j	.L316
.L321:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1964
	lla	a3,.LANCHOR0+128
	lla	a2,.LC12
	lla	a0,.LC27
	call	_printk
	j	.L316
	.size	h265AdapCallback_writeSliceHeader, .-h265AdapCallback_writeSliceHeader
	.section	.rodata.str1.4
	.align	2
.LC29:
	.string	"bsp/drivers/ve/cedar-ve/codecb/libcedarc/include/sc_interface.h"
	.align	2
.LC30:
	.string	"GetVbvShareFd: %d"
	.align	2
.LC31:
	.string	"%s: %s <%s:%u>: get sps_pps_data: nLength=%d vps_len %d sps_len %d pps_len %d...\n\n"
	.align	2
.LC32:
	.string	"H265SetParameter VENC_IndexParamSize..size->nWidth=%d, size->nHeight=%d.\n"
	.align	2
.LC33:
	.string	"vbv_size:%d, coded_frame_num:%d, coded_size:%d, max_frame_len:%d.\n"
	.align	2
.LC34:
	.string	"%s: %s <%s:%u>: *******h265 basic params********\n"
	.align	2
.LC35:
	.string	"%s: %s <%s:%u>: profile:%d, level:%d, frameRate:%d, bitRate:%d\n"
	.align	2
.LC36:
	.string	"%s: %s <%s:%u>: idr_period:%d, intra_period:%d, gop_size:%d, virtual_i_period:%d\n"
	.align	2
.LC37:
	.string	"%s: %s <%s:%u>: init_qp:%d, color_format:%d, rotage_angle:%d, longTerm ref:%d\n\n"
	.align	2
.LC38:
	.string	"%s: %s <%s:%u>: *******size params********\n"
	.align	2
.LC39:
	.string	"%s: %s <%s:%u>: input_size[%dx%d],output_size[%dx%d]\n\n"
	.align	2
.LC40:
	.string	"%s: %s <%s:%u>: *******bitRate qp params********\n"
	.align	2
.LC41:
	.string	"%s: %s <%s:%u>: bitRate:%d, fixQp_flag:%d, fix_qp_i;%d, fix_qp_p:%d, i_qp[%d~%d], p_qp[%d~%d]\n\n"
	.align	2
.LC42:
	.string	"%s: %s <%s:%u>: *******vbv params********\n"
	.align	2
.LC43:
	.string	"%s: %s <%s:%u>: vbv_size:%d, coded_frame_num:%d, coded_size:%d, maxFrameLen:%d.\n\n"
	.align	2
.LC44:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamVbrOptParam: pVbrOptParams is NULL!\033[0m\n"
	.align	2
.LC45:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamRegionDetectLinkParam is null!\033[0m\n"
	.align	2
.LC46:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamDirMvInfo is null!\033[0m\n"
	.align	2
.LC47:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParam3DFilter: param == NULL\033[0m\n"
	.align	2
.LC48:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamPQuality: param == NULL\033[0m\n"
	.align	2
.LC49:
	.string	"%s: %s <%s:%u>: VENC_IndexParamVe2IspMultiSensorStitchResult mStitchPicture0 back to isp moving_level_table[%d-%d-%d], [%d-%d-%d], [%d-%d-%d]\n"
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: VENC_IndexParamVe2IspMultiSensorStitchResult mStitchPicture1 back to isp moving_level_table[%d-%d-%d], [%d-%d-%d], [%d-%d-%d]\n"
	.align	2
.LC51:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamMotionSearchParam: param == NULL\033[0m\n"
	.align	2
.LC52:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamMotionSearchResult: param == NULL\033[0m\n"
	.align	2
.LC53:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamMotionSearchResult: motion_search.result[1].region == NULL\033[0m\n"
	.align	2
.LC54:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamSeiInfo: pSeiInfo has no malloc!\033[0m\n"
	.align	2
.LC55:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamSeiInfo: param is NULL!\033[0m\n"
	.align	2
.LC56:
	.string	"%04d"
	.align	2
.LC57:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceSvcParam: param == NULL\033[0m\n"
	.text
	.align	1
	.globl	H265GetParameter
	.type	H265GetParameter, @function
H265GetParameter:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	ra,76(sp)
	sw	s3,60(sp)
	addi	s0,sp,80
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	li	a5,1038
	lw	s3,24(a0)
	mv	s2,a0
	mv	s1,a2
	beq	a1,a5,.L323
	bgt	a1,a5,.L324
	li	a5,786
	bgt	a1,a5,.L325
	li	a5,771
	ble	a1,a5,.L435
	addi	a5,a1,-772
	li	a4,14
	bgtu	a5,a4,.L329
	lla	a4,.L346
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L346:
	.word	.L355-.L346
	.word	.L329-.L346
	.word	.L354-.L346
	.word	.L353-.L346
	.word	.L352-.L346
	.word	.L351-.L346
	.word	.L329-.L346
	.word	.L329-.L346
	.word	.L329-.L346
	.word	.L329-.L346
	.word	.L350-.L346
	.word	.L349-.L346
	.word	.L348-.L346
	.word	.L347-.L346
	.word	.L345-.L346
	.text
.L324:
	li	a5,1317
	ble	a1,a5,.L436
	li	a5,-1056964608
	addi	a5,a5,-10
	add	a5,a1,a5
	li	a4,33
	bgtu	a5,a4,.L329
	lla	a4,.L331
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L331:
	.word	.L337-.L331
	.word	.L336-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L335-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L329-.L331
	.word	.L334-.L331
	.word	.L333-.L331
	.word	.L332-.L331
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
	.word	.L330-.L331
	.text
.L436:
	li	a5,1305
	ble	a1,a5,.L329
	addi	a5,a1,-1306
	li	a4,11
	bgtu	a5,a4,.L329
	lla	a4,.L339
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L339:
	.word	.L344-.L339
	.word	.L329-.L339
	.word	.L329-.L339
	.word	.L329-.L339
	.word	.L343-.L339
	.word	.L329-.L339
	.word	.L342-.L339
	.word	.L329-.L339
	.word	.L341-.L339
	.word	.L329-.L339
	.word	.L340-.L339
	.word	.L338-.L339
	.text
.L435:
	li	a5,14
	beq	a1,a5,.L327
	li	a5,17
	bne	a1,a5,.L329
	li	a5,16384
	add	a5,a0,a5
	lw	a3,1232(a5)
	li	a4,2
	sw	a3,0(a2)
	lw	a2,1208(a5)
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	lw	a2,56(a2)
	sw	a2,4(s1)
	lw	a2,1208(a5)
	lw	a2,44(a2)
	sw	a2,8(s1)
	lw	a2,160(a0)
	sw	a2,12(s1)
	lw	a5,1224(a5)
	sw	a5,16(s1)
	bleu	a3,a4,.L437
.L364:
	li	a0,0
	j	.L322
.L325:
	li	a5,1029
	beq	a1,a5,.L356
	li	a5,1037
	bne	a1,a5,.L329
	li	a5,24576
	add	a5,a0,a5
	lw	a3,-1384(a5)
	li	a4,20480
	add	a4,a0,a4
	sw	a3,16(a2)
	lw	a3,-1388(a5)
	li	a0,0
	sw	a3,12(a2)
	lw	a3,-1392(a5)
	sw	a3,8(a2)
	lw	a3,-1396(a5)
	sw	a3,4(a2)
	lw	a4,1644(a4)
	addi	a4,a4,-1
	sw	a4,0(a2)
	lw	a4,-1372(a5)
	sw	a4,28(a2)
	lw	a4,-1368(a5)
	sw	a4,32(a2)
	lw	a4,-1380(a5)
	sw	a4,20(a2)
	lw	a5,-1376(a5)
	sw	a5,24(a2)
	j	.L322
.L329:
	lw	a5,28(s2)
	mv	a2,s1
	mv	a0,s3
	lw	a5,16(a5)
	jalr	a5
.L322:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L438
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	addi	sp,sp,80
	jr	ra
.L356:
	lbu	a5,0(a2)
	beq	a5,zero,.L364
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s1)
	li	s3,3
	bgtu	a5,s3,.L364
	sw	s4,56(sp)
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,12(s4)
	li	a4,8192
	addi	a4,a4,-769
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC34
	call	_printk
	lw	a5,0(s1)
	bleu	a5,s3,.L439
.L417:
	lw	s4,56(sp)
	li	a0,0
	j	.L322
.L327:
	li	a5,16384
	add	a5,a0,a5
	lw	a3,-624(a5)
	li	a4,2
	sw	a3,0(a2)
	lw	a3,-620(a5)
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	sw	a3,4(a2)
	bgtu	a5,a4,.L364
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-854
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a2,4(s1)
	lw	a1,0(s1)
	lla	a0,.LC32
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	li	a0,0
	j	.L322
.L355:
	li	a4,16384
	add	a4,a0,a4
	lw	a5,-352(a4)
	li	a3,3
	sw	a5,0(a2)
	lw	a5,-340(a4)
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	sw	a5,4(s1)
	bgtu	a2,a3,.L364
	lw	a3,692(a4)
	lw	a7,688(a4)
	lw	a6,696(a4)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-864
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC31
	call	_printk
	li	a0,0
	j	.L322
.L347:
	li	a1,20480
	addi	a1,a1,-1848
	mv	a0,a2
	add	a1,s2,a1
	li	a2,16
	call	memcpy
	li	a0,0
	j	.L322
.L351:
	addi	a1,a0,848
	mv	a0,a2
	li	a2,16
	call	memcpy
	li	a0,0
	j	.L322
.L350:
	li	a5,20480
	addi	a5,a5,-1898
	add	a5,a0,a5
	lbu	a0,0(a5)
	lbu	a1,1(a5)
	lbu	a2,2(a5)
	lbu	a3,3(a5)
	lbu	a4,4(a5)
	lbu	a5,5(a5)
	sb	a0,0(s1)
	sb	a1,1(s1)
	sb	a2,2(s1)
	sb	a3,3(s1)
	sb	a4,4(s1)
	sb	a5,5(s1)
	li	a0,0
	j	.L322
.L349:
	li	a1,20480
	addi	a1,a1,-1888
	mv	a0,a2
	add	a1,s2,a1
	li	a2,24
	call	memcpy
	li	a0,0
	j	.L322
.L348:
	li	a5,20480
	addi	a5,a5,-1860
	add	a5,a0,a5
	lbu	a7,0(a5)
	lbu	a6,1(a5)
	lbu	a0,2(a5)
	lbu	a1,3(a5)
	lbu	a2,4(a5)
	lbu	a3,5(a5)
	lbu	a4,6(a5)
	lbu	a5,7(a5)
.L432:
	sb	a0,2(s1)
	sb	a7,0(s1)
	sb	a6,1(s1)
	sb	a1,3(s1)
	sb	a2,4(s1)
	sb	a3,5(s1)
	sb	a4,6(s1)
	sb	a5,7(s1)
	li	a0,0
	j	.L322
.L353:
	lbu	a5,840(a0)
	sb	a5,0(a2)
	lbu	a5,841(a0)
	li	a0,0
	sb	a5,1(a2)
	j	.L322
.L352:
	lbu	a5,842(a0)
	sb	a5,0(a2)
	lbu	a5,843(a0)
	sb	a5,1(a2)
	lbu	a5,844(a0)
	li	a0,0
	sb	a5,2(a2)
	j	.L322
.L354:
	lbu	a7,832(a0)
	lbu	a6,833(a0)
	lbu	a1,835(s2)
	lbu	a0,834(a0)
	lbu	a2,836(s2)
	lbu	a3,837(s2)
	lbu	a4,838(s2)
	lbu	a5,839(s2)
	j	.L432
.L345:
	li	a1,20480
	addi	a1,a1,-1828
	mv	a0,a2
	add	a1,s2,a1
	li	a2,24
	call	memcpy
	li	a0,0
	j	.L322
.L338:
	li	a5,16384
	add	a5,s2,a5
	lw	s3,1208(a5)
	lw	a5,88(s3)
	blt	a5,zero,.L440
.L361:
	sw	a5,0(s1)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L364
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-883
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a1,0(s1)
	lla	a0,.LC30
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	li	a0,0
	j	.L322
.L340:
	beq	s1,zero,.L380
	li	a1,28672
	addi	a1,a1,-224
	mv	a0,s1
	add	a1,s2,a1
	li	a2,360
	call	memcpy
	li	a0,0
	j	.L322
.L341:
	beq	s1,zero,.L441
	li	a1,24576
	addi	a1,a1,-712
	li	a2,4096
	mv	a0,s1
	add	a1,s2,a1
	addi	a2,a2,488
	call	memcpy
	li	a0,0
	j	.L322
.L343:
	beq	s1,zero,.L375
	li	a1,36864
	addi	a1,a1,608
	mv	a0,s1
	add	a1,s2,a1
	li	a2,1292
	call	memcpy
	li	a0,0
	j	.L322
.L342:
	beq	s1,zero,.L442
	li	a1,12288
	addi	a1,a1,-592
	mv	a0,s1
	add	a1,s3,a1
	li	a2,138
	call	memcpy
	li	a0,0
	j	.L322
.L344:
	li	a5,40960
	sw	s6,48(sp)
	add	a5,s2,a5
	lw	s6,-1608(a5)
	beq	s6,zero,.L443
	beq	s1,zero,.L444
	sw	s4,56(sp)
	sw	s5,52(sp)
	lw	a5,0(s1)
	andi	a4,a5,4
	beq	a4,zero,.L386
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	addi	s3,s1,128
	addi	s4,s6,128
	addi	s5,s1,384
.L387:
	lw	a2,0(s4)
	mv	a0,s3
	lla	a1,.LC56
	addi	s3,s3,4
	call	sprintf
	addi	s4,s4,4
	bne	s3,s5,.L387
	lw	a2,384(s6)
	addi	s4,s0,-44
	mv	a0,s4
	lla	a1,.LC56
	call	sprintf
	lbu	a2,-44(s0)
	lbu	a5,-41(s0)
	lbu	a3,-43(s0)
	lbu	a4,-42(s0)
	sb	a2,384(s1)
	sb	a3,1(s3)
	sb	a4,2(s3)
	sb	a5,3(s3)
	lw	a5,0(s1)
.L386:
	andi	a4,a5,2
	beq	a4,zero,.L388
	li	a5,40960
	add	a5,s2,a5
	lw	s6,-1608(a5)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	addi	s4,s6,36
	addi	s3,s1,36
	addi	s5,s1,128
.L389:
	lw	a2,0(s4)
	mv	a0,s3
	lla	a1,.LC56
	addi	s3,s3,4
	call	sprintf
	addi	s4,s4,4
	bne	s3,s5,.L389
	lw	a2,128(s6)
	addi	s4,s0,-44
	mv	a0,s4
	lla	a1,.LC56
	call	sprintf
	lbu	a2,-44(s0)
	lbu	a5,-41(s0)
	lbu	a3,-43(s0)
	lbu	a4,-42(s0)
	sb	a2,128(s1)
	sb	a3,1(s3)
	sb	a4,2(s3)
	sb	a5,3(s3)
	lw	a5,0(s1)
.L388:
	andi	a5,a5,1
	beq	a5,zero,.L431
	li	a5,40960
	add	a5,s2,a5
	lw	s5,-1608(a5)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	addi	s3,s5,4
	addi	s2,s1,4
	addi	s4,s1,32
.L390:
	lw	a2,0(s3)
	mv	a0,s2
	lla	a1,.LC56
	addi	s2,s2,4
	call	sprintf
	addi	s3,s3,4
	bne	s4,s2,.L390
	lw	a2,32(s5)
	addi	s2,s0,-44
	mv	a0,s2
	lla	a1,.LC56
	call	sprintf
	lbu	a2,-44(s0)
	lbu	a3,-43(s0)
	lbu	a4,-42(s0)
	lbu	a5,-41(s0)
	sb	a2,32(s1)
	sb	a3,1(s4)
	sb	a4,2(s4)
	sb	a5,3(s4)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	li	a0,0
	j	.L322
.L332:
	li	a5,28672
	add	a5,s2,a5
	lbu	a4,420(a5)
	li	a0,0
	sb	a4,1(s1)
	lbu	a5,421(a5)
	sb	a5,0(s1)
	j	.L322
.L330:
	beq	s1,zero,.L391
	li	a1,20480
	addi	a1,a1,-1348
	mv	a0,s1
	add	a1,s3,a1
	li	a2,252
	call	memcpy
	li	a0,0
	j	.L322
.L337:
	beq	s1,zero,.L381
	li	a1,16384
	addi	a1,a1,528
	mv	a0,s1
	add	a1,s3,a1
	li	a2,56
	call	memcpy
	li	a0,0
	j	.L322
.L336:
	beq	s1,zero,.L445
	li	s2,16384
	add	s2,s3,s2
	lw	a5,604(s2)
	beq	a5,zero,.L446
	li	a5,16384
	addi	a5,a5,608
	add	s3,s3,a5
	mv	a0,s3
	call	mutex_lock
	lw	a2,596(s2)
	lw	a0,8(s1)
	sw	a2,0(s1)
	lw	a5,600(s2)
	slli	a2,a2,6
	sw	a5,4(s1)
	lw	a1,604(s2)
	call	memcpy
	mv	a0,s3
	call	mutex_unlock
	li	a0,0
	j	.L322
.L335:
	li	a5,16384
	add	a5,s2,a5
	lw	a0,1208(a5)
	call	BitStreamFreeBufferSize
	lw	a5,160(s2)
	bge	a0,a5,.L365
	li	a5,1
	sw	a5,0(s1)
	li	a0,0
	j	.L322
.L334:
	li	a5,28672
	mv	a1,a5
	li	a4,256
	add	a5,s2,a5
	addi	a1,a1,424
	mv	a0,s1
	sw	a4,424(a5)
	sw	a4,428(a5)
	sw	a4,432(a5)
	add	a1,s2,a1
	li	a2,1552
	call	memcpy
	li	a0,0
	j	.L322
.L333:
	sw	s5,52(sp)
	li	s5,28672
	sw	s4,56(sp)
	li	a5,256
	add	s5,s2,s5
	li	s4,32768
	li	a1,28672
	sw	a5,1976(s5)
	sw	a5,1980(s5)
	sw	a5,1984(s5)
	add	s4,s2,s4
	addi	a1,a1,1976
	li	a2,4096
	sw	a5,-568(s4)
	sw	a5,-564(s4)
	sw	a5,-560(s4)
	mv	a0,s1
	add	a1,s2,a1
	addi	a2,a2,-992
	call	memcpy
	li	a5,12288
	add	a5,s3,a5
	lbu	a4,-491(a5)
	beq	a4,zero,.L434
	lbu	a5,-492(a5)
	beq	a5,zero,.L434
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s2)
	li	s1,5
	bleu	a5,s1,.L447
.L434:
	lw	s4,56(sp)
	lw	s5,52(sp)
	li	a0,0
	j	.L322
.L323:
	beq	a2,zero,.L379
	li	a1,24576
	addi	a1,a1,-1008
	mv	a0,a2
	add	a1,s2,a1
	li	a2,116
	call	memcpy
	li	a0,0
	j	.L322
.L365:
	sw	zero,0(s1)
	li	a0,0
	j	.L322
.L391:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L364
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-603
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC57
	call	_printk
	li	a0,0
	j	.L322
.L381:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L364
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-642
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC51
	call	_printk
	li	a0,0
	j	.L322
.L380:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L364
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-694
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC48
	call	_printk
	li	a0,0
	j	.L322
.L379:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L364
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-703
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC47
	call	_printk
	li	a0,0
	j	.L322
.L446:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L364
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-629
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC53
	call	_printk
	li	a0,0
	j	.L322
.L444:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L448
.L433:
	lw	s6,48(sp)
.L450:
	li	a0,0
	j	.L322
.L445:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L364
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-631
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC52
	call	_printk
	li	a0,0
	j	.L322
.L443:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L433
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-616
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC54
	call	_printk
	lw	s6,48(sp)
	li	a0,0
	j	.L322
.L440:
	lw	a5,116(s2)
	lw	a0,24(s3)
	beq	a5,zero,.L449
.L362:
	lw	a5,100(a5)
	jalr	a5
	li	a5,16384
	sw	a0,88(s3)
	add	a5,s2,a5
	lw	a5,1208(a5)
	lw	a5,88(a5)
	j	.L361
.L431:
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	j	.L450
.L449:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L362
.L441:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L451
.L376:
	li	a0,-1
	j	.L322
.L442:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L376
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-725
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC45
	call	_printk
	li	a0,-1
	j	.L322
.L375:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L376
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-741
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC44
	call	_printk
	li	a0,-1
	j	.L322
.L438:
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	call	__stack_chk_fail
.L451:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-715
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC46
	call	_printk
	li	a0,-1
	j	.L322
.L448:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-614
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC55
	call	_printk
	lw	s6,48(sp)
	li	a0,0
	j	.L322
.L447:
	lhu	a4,-1140(s4)
	lhu	a5,1990(s5)
	lhu	a7,2030(s5)
	lhu	a6,2012(s5)
	sw	a4,20(sp)
	lhu	a4,-1160(s4)
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,20(s3)
	sw	a4,16(sp)
	lhu	a3,-1182(s4)
	li	a4,8192
	addi	a4,a4,-672
	sw	a3,12(sp)
	lhu	a3,-1582(s4)
	lla	a0,.LC49
	sw	a3,8(sp)
	lhu	a2,-1600(s4)
	lla	a3,.LANCHOR0+164
	sw	a2,4(sp)
	lhu	t1,-1622(s4)
	lla	a2,.LC12
	sw	t1,0(sp)
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s1,.L434
	lhu	a4,412(s4)
	lhu	a7,-514(s4)
	lhu	a6,-532(s4)
	lhu	a5,-554(s4)
	sw	a4,20(sp)
	lhu	a3,392(s4)
	lw	a1,20(s3)
	li	a4,8192
	sw	a3,16(sp)
	lhu	a3,370(s4)
	addi	a4,a4,-662
	lla	a2,.LC12
	sw	a3,12(sp)
	lhu	a3,-30(s4)
	sw	a3,8(sp)
	lhu	a0,-48(s4)
	lla	a3,.LANCHOR0+164
	sw	a0,4(sp)
	lhu	t1,-70(s4)
	lla	a0,.LC50
	sw	t1,0(sp)
	call	_printk
	j	.L434
.L437:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-842
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a4,12(s1)
	lw	a3,8(s1)
	lw	a2,4(s1)
	lw	a1,0(s1)
	lla	a0,.LC33
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	li	a0,0
	j	.L322
.L439:
	lw	a7,172(s2)
	li	a5,1000
	lw	a3,152(s2)
	div	a7,a7,a5
	lw	a6,180(s2)
	lw	a5,176(s2)
	lw	a1,12(s4)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-768
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s3,.L417
	sw	s5,52(sp)
	li	s5,20480
	add	s5,s2,s5
	lw	a3,-1804(s5)
	lw	a5,864(s2)
	lw	a7,872(s2)
	lw	a6,880(s2)
	lw	a1,12(s4)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-766
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC36
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s3,.L434
	li	a4,4096
	add	a4,s2,a4
	li	a5,16384
	lbu	a3,1741(a4)
	add	a5,s2,a5
	lw	a6,-604(a5)
	lw	a7,-2012(s5)
	lw	a5,1292(a5)
	lw	a1,12(s4)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-764
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC37
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s3,.L434
	lw	a1,12(s4)
	li	a4,8192
	addi	a4,a4,-762
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC38
	call	_printk
	lw	a5,0(s1)
	mv	s5,s3
	bgtu	a5,s3,.L434
	li	s3,16384
	add	s3,s2,s3
	lw	a3,-612(s3)
	lw	a5,-624(s3)
	lw	a1,12(s4)
	lw	a7,-616(s3)
	lw	a6,-620(s3)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-761
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC39
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L434
	lw	a1,12(s4)
	li	a4,8192
	addi	a4,a4,-758
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC40
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L434
	lw	a5,1280(s3)
	lw	a7,1244(s3)
	lw	a6,1240(s3)
	sw	a5,16(sp)
	lw	a4,1284(s3)
	lw	a5,152(s2)
	lw	a1,12(s4)
	sw	a4,12(sp)
	lw	a3,1272(s3)
	li	a4,8192
	addi	a4,a4,-757
	sw	a3,8(sp)
	lw	a3,1276(s3)
	lla	a2,.LC12
	sw	a3,4(sp)
	lw	a0,1248(s3)
	lla	a3,.LANCHOR0+164
	sw	a0,0(sp)
	lla	a0,.LC41
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L434
	lw	a1,12(s4)
	li	a4,8192
	addi	a4,a4,-754
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC42
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L434
	lw	a4,1208(s3)
	lw	a3,160(s2)
	lw	a1,12(s4)
	lw	a7,44(a4)
	lw	a6,56(a4)
	lw	a5,1232(s3)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-753
	lla	a3,.LANCHOR0+164
	lla	a2,.LC12
	lla	a0,.LC43
	call	_printk
	lw	s4,56(sp)
	lw	s5,52(sp)
	li	a0,0
	j	.L322
	.size	H265GetParameter, .-H265GetParameter
	.align	1
	.globl	H265UnInit
	.type	H265UnInit, @function
H265UnInit:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,28(a0)
	mv	s1,a0
	lw	a0,24(a0)
	lw	a5,8(a5)
	jalr	a5
	sw	zero,28(s1)
	beq	s1,zero,.L454
	li	a5,20480
	sw	s2,0(sp)
	add	a5,s1,a5
	lbu	a4,-1800(a5)
	beq	a4,zero,.L455
	li	a4,16384
	add	a4,s1,a4
	lw	a3,-592(a4)
	lbu	a1,-1784(a5)
	lw	a0,-588(a4)
	lw	a5,104(a3)
	jalr	a5
.L455:
	li	a0,20480
	addi	a0,a0,1652
	add	a0,s1,a0
	li	s2,16384
	call	procInfo_DestroyMem
	add	s2,s1,s2
	lw	a0,1208(s2)
	beq	a0,zero,.L456
	call	BitStreamDestroy
	sw	zero,1208(s2)
.L456:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1940(s2)
	beq	a0,zero,.L457
	call	kfree
	sw	zero,-1940(s2)
.L457:
	lw	a0,52(s1)
	beq	a0,zero,.L458
	call	kfree
	sw	zero,52(s1)
.L458:
	li	s2,16384
	add	s2,s1,s2
	lw	a0,-352(s2)
	beq	a0,zero,.L459
	call	kfree
	sw	zero,-352(s2)
	sw	zero,-348(s2)
	sw	zero,-344(s2)
	sw	zero,-340(s2)
.L459:
	li	s2,16384
	add	s2,s1,s2
	lw	a0,-328(s2)
	beq	a0,zero,.L460
	call	kfree
	sw	zero,-328(s2)
	sw	zero,-324(s2)
	sw	zero,-320(s2)
	sw	zero,-316(s2)
.L460:
	li	s2,16384
	add	s2,s1,s2
	lw	a0,-304(s2)
	beq	a0,zero,.L461
	call	kfree
	sw	zero,-304(s2)
	sw	zero,-300(s2)
	sw	zero,-296(s2)
	sw	zero,-292(s2)
.L461:
	li	s2,40960
	add	s2,s1,s2
	lw	a0,-1596(s2)
	beq	a0,zero,.L462
	call	kfree
	sw	zero,-1596(s2)
.L462:
	li	s2,40960
	add	s2,s1,s2
	lw	a0,-1608(s2)
	beq	a0,zero,.L463
	call	kfree
	sw	zero,-1608(s2)
.L463:
	li	a0,40960
	addi	a0,a0,-1664
	add	a0,s1,a0
	addi	a1,s1,116
	li	s2,36864
	call	PfreeOneIonBuf
	add	s2,s1,s2
	lw	a0,-876(s2)
	beq	a0,zero,.L464
	call	kfree
	sw	zero,-876(s2)
.L464:
	li	s2,36864
	add	s2,s1,s2
	lw	a0,-872(s2)
	beq	a0,zero,.L465
	call	kfree
	sw	zero,-872(s2)
.L465:
	li	s2,36864
	add	s2,s1,s2
	lw	a0,2036(s2)
	beq	a0,zero,.L466
	call	kfree
	sw	zero,2036(s2)
.L466:
	li	a5,36864
	add	a5,s1,a5
	lw	a0,2032(a5)
	beq	a0,zero,.L467
	call	kfree
.L467:
	li	a5,36864
	add	a5,s1,a5
	li	s2,28672
	sw	zero,-868(a5)
	sw	zero,-864(a5)
	sw	zero,2036(a5)
	sw	zero,2032(a5)
	add	s2,s1,s2
	lw	a0,400(s2)
	beq	a0,zero,.L468
	li	a1,0
	call	filp_close
	sw	zero,400(s2)
.L468:
	li	a5,28672
	add	s1,s1,a5
	lw	a0,404(s1)
	beq	a0,zero,.L516
	li	a1,0
	call	filp_close
	sw	zero,404(s1)
	lw	s2,0(sp)
.L454:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
.L516:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	lw	s1,4(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	H265UnInit, .-H265UnInit
	.align	1
	.globl	H265EncClose
	.type	H265EncClose, @function
H265EncClose:
	beq	a0,zero,.L559
	addi	sp,sp,-16
	sw	s2,0(sp)
	li	s2,16384
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	s2,a0,s2
	mv	s1,a0
	lw	a0,1208(s2)
	beq	a0,zero,.L519
	call	BitStreamDestroy
	sw	zero,1208(s2)
.L519:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-2044(s2)
	beq	a0,zero,.L520
	li	a1,0
	call	filp_close
	sw	zero,-2044(s2)
.L520:
	li	s2,16384
	add	s2,s1,s2
	lw	a0,-352(s2)
	beq	a0,zero,.L521
	call	kfree
	sw	zero,-352(s2)
	sw	zero,-348(s2)
	sw	zero,-344(s2)
	sw	zero,-340(s2)
.L521:
	li	s2,16384
	add	s2,s1,s2
	lw	a0,-328(s2)
	beq	a0,zero,.L522
	call	kfree
	sw	zero,-328(s2)
	sw	zero,-324(s2)
	sw	zero,-320(s2)
	sw	zero,-316(s2)
.L522:
	li	s2,16384
	add	s2,s1,s2
	lw	a0,-304(s2)
	beq	a0,zero,.L523
	call	kfree
	sw	zero,-304(s2)
	sw	zero,-300(s2)
	sw	zero,-296(s2)
	sw	zero,-292(s2)
.L523:
	li	s2,28672
	add	s2,s1,s2
	lw	a0,400(s2)
	beq	a0,zero,.L524
	li	a1,0
	call	filp_close
	sw	zero,400(s2)
.L524:
	li	s2,28672
	add	s2,s1,s2
	lw	a0,404(s2)
	beq	a0,zero,.L525
	li	a1,0
	call	filp_close
	sw	zero,404(s2)
.L525:
	li	s2,40960
	add	s2,s1,s2
	lw	a0,-1596(s2)
	beq	a0,zero,.L526
	call	kfree
	sw	zero,-1596(s2)
.L526:
	li	s2,40960
	add	s2,s1,s2
	lw	a0,-1588(s2)
	beq	a0,zero,.L527
	call	kfree
	sw	zero,-1588(s2)
.L527:
	mv	a0,s1
	call	kfree
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L559:
	ret
	.size	H265EncClose, .-H265EncClose
	.align	1
	.globl	H265ValidBitStreamFrameNum
	.type	H265ValidBitStreamFrameNum, @function
H265ValidBitStreamFrameNum:
	addi	sp,sp,-16
	li	a5,16384
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a0,a0,a5
	lw	a0,1208(a0)
	call	BitStreamFrameNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H265ValidBitStreamFrameNum, .-H265ValidBitStreamFrameNum
	.section	.rodata.str1.4
	.align	2
.LC58:
	.string	"aaaa CurrQp=%d, avQp=%d, nGopIndex=%d, nFrameIndex=%d, nTotalIndex=%d\n"
	.align	2
.LC59:
	.string	"p_enc->base_config.bIsVbvNoCache = %d, MEM_SYNC_DEV_TO_CPU"
	.align	2
.LC60:
	.string	"** p_enc->base_config.bIsVbvNoCache = %d, MEM_SYNC_DEV_TO_CPU"
	.text
	.align	1
	.globl	H265GetOneBitstream
	.type	H265GetOneBitstream, @function
H265GetOneBitstream:
	addi	sp,sp,-32
	li	a5,16384
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	add	a5,a0,a5
	mv	s3,a0
	lw	a0,1208(a5)
	lw	s5,116(s3)
	mv	s2,a1
	call	BitStreamGetOneBitstream
	beq	a0,zero,.L576
	sw	s1,20(sp)
	sw	s4,8(sp)
	lw	a5,20(a0)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	li	a3,2
	sw	a5,0(s2)
	lw	a5,16(a0)
	lw	a1,0(s4)
	mv	s1,a0
	sw	a5,16(s2)
	lw	a5,12(a0)
	lw	a4,8(a0)
	sw	a5,12(s2)
	sw	a4,8(s2)
	lw	a5,160(a0)
	sw	a5,184(s2)
	lw	a5,24(a0)
	sw	a5,36(s2)
	lw	a5,28(a0)
	sw	a5,40(s2)
	lw	a5,32(a0)
	sw	a5,44(s2)
	lw	a5,36(a0)
	sw	a5,48(s2)
	lw	a5,40(a0)
	sw	a5,52(s2)
	bleu	a1,a3,.L580
.L566:
	li	s4,16384
	add	s4,s3,s4
	lw	a3,0(s1)
	lw	a5,1224(s4)
	lw	a4,4(s1)
	lw	a2,1220(s4)
	add	a5,a5,a3
	add	a4,a3,a4
	sw	a5,28(s2)
	ble	a4,a2,.L567
	lw	a5,1224(s4)
	li	a3,2
	sw	a5,32(s2)
	lw	a4,1220(s4)
	lw	a5,0(s1)
	sub	a2,a4,a5
	sw	a2,20(s2)
	lw	a2,4(s1)
	add	a5,a5,a2
	sub	a5,a5,a4
	sw	a5,24(s2)
	bleu	a1,a3,.L581
.L568:
	li	a5,16384
	add	a5,s3,a5
	lbu	a5,-580(a5)
	bne	a5,zero,.L570
	lw	a5,4(s1)
	bgt	a5,zero,.L582
.L570:
	lw	a5,60(s1)
	sw	a5,84(s2)
	beq	a5,zero,.L575
	slli	a4,a5,1
	add	a4,a4,a5
	addi	a0,s1,64
	slli	a4,a4,2
	addi	a1,s2,88
	add	a4,a4,a0
.L574:
	lw	a5,0(a0)
	addi	a0,a0,12
	addi	a1,a1,12
	sw	a5,-12(a1)
	lw	a5,-8(a0)
	sw	a5,-8(a1)
	lw	a5,-4(a0)
	sw	a5,-4(a1)
	bne	a4,a0,.L574
.L575:
	lw	s1,20(sp)
	lw	s4,8(sp)
	li	a0,0
.L564:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L567:
	lw	a4,4(s1)
	li	a5,2
	sw	zero,24(s2)
	sw	a4,20(s2)
	sw	zero,32(s2)
	bleu	a1,a5,.L583
.L572:
	li	a5,16384
	add	a5,s3,a5
	lbu	a5,-580(a5)
	bne	a5,zero,.L570
	lw	a5,4(s1)
	ble	a5,zero,.L570
	mv	a0,s3
	call	mutex_lock
	lw	a2,20(s2)
	lw	a1,28(s2)
	j	.L579
.L582:
	mv	a0,s3
	call	mutex_lock
	lw	a2,20(s2)
	lw	a1,28(s2)
	mv	a0,s5
	li	a3,0
	call	__EncAdapterMemFlushCache
	lw	a2,24(s2)
	lw	a1,32(s2)
.L579:
	mv	a0,s5
	li	a3,0
	call	__EncAdapterMemFlushCache
	mv	a0,s3
	call	mutex_unlock
	j	.L570
.L576:
	li	a0,-1
	j	.L564
.L583:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-943
	lla	a3,.LANCHOR0+184
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a1,-580(s4)
	lla	a0,.LC60
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L572
.L581:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-957
	lla	a3,.LANCHOR0+184
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a1,-580(s4)
	lla	a0,.LC59
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L568
.L580:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-970
	lla	a3,.LANCHOR0+184
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a1,36(s2)
	lw	a5,52(s2)
	lw	a4,48(s2)
	lw	a3,44(s2)
	lw	a2,40(s2)
	lla	a0,.LC58
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a1,0(s4)
	j	.L566
	.size	H265GetOneBitstream, .-H265GetOneBitstream
	.align	1
	.globl	H265FreeOneBitstream
	.type	H265FreeOneBitstream, @function
H265FreeOneBitstream:
	addi	sp,sp,-224
	sw	s0,216(sp)
	sw	s1,212(sp)
	sw	s2,208(sp)
	addi	s0,sp,224
	sw	ra,220(sp)
	mv	s1,a0
	mv	s2,a1
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	addi	a0,s0,-216
	li	a2,176
	li	a1,0
	call	memset
	li	a5,16384
	add	a5,s1,a5
	lbu	a5,-580(a5)
	bne	a5,zero,.L585
	lw	a5,20(s2)
	bne	a5,zero,.L602
.L585:
	li	a5,16384
	add	s1,s1,a5
	lw	a0,1208(s1)
	lw	a5,0(s2)
	addi	a1,s0,-216
	sw	a5,-196(s0)
	call	BitStreamReturnOneBitstream
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L603
	lw	ra,220(sp)
	lw	s0,216(sp)
	lw	s1,212(sp)
	lw	s2,208(sp)
	li	a0,0
	addi	sp,sp,224
	jr	ra
.L602:
	sw	s3,204(sp)
	mv	a0,s1
	lw	s3,116(s1)
	call	mutex_lock
	lw	a2,20(s2)
	bne	a2,zero,.L604
.L586:
	lw	a1,32(s2)
	beq	a1,zero,.L587
	lw	a2,24(s2)
	bne	a2,zero,.L605
.L587:
	mv	a0,s1
	call	mutex_unlock
	lw	s3,204(sp)
	j	.L585
.L604:
	lw	a1,28(s2)
	li	a3,4
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	j	.L586
.L605:
	mv	a0,s3
	li	a3,4
	call	__EncAdapterMemFlushCache
	j	.L587
.L603:
	sw	s3,204(sp)
	call	__stack_chk_fail
	.size	H265FreeOneBitstream, .-H265FreeOneBitstream
	.section	.rodata.str1.4
	.align	2
.LC61:
	.string	"%s: %s <%s:%u>: gop_size in %d would cause error, now change to be 2\n"
	.align	2
.LC64:
	.string	"\004\006\b\n\f\016\020\022\024\026\030\032\004\006\b\n\f\016\020\022\024\026\030\032"
	.align	2
.LC62:
	.string	"\002\004\b\f\020\024\030\034 $\377\377\002\004\b\f\020\024\030\034 $\377\377"
	.text
	.align	1
	.type	h265SetH265Param, @function
h265SetH265Param:
	addi	sp,sp,-176
	sw	s0,168(sp)
	sw	s1,164(sp)
	sw	s2,160(sp)
	sw	s3,156(sp)
	addi	s0,sp,176
	sw	ra,172(sp)
	sw	s4,152(sp)
	sw	s5,148(sp)
	li	s3,24576
	addi	s3,s3,-1088
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	mv	s1,a0
	mv	s2,a1
	add	s3,a0,s3
	addi	a4,s0,-164
	lla	a5,.LANCHOR0+204
	lla	a3,.LANCHOR0+268
.L607:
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
	bne	a5,a3,.L607
	addi	a4,s0,-100
	lla	a5,.LANCHOR0+268
	lla	a3,.LANCHOR0+332
.L608:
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
	bne	a5,a3,.L608
	lw	a3,4(s2)
	li	a4,2
	sw	a3,176(s1)
	lw	a5,8(s2)
	addi	a2,a3,-1
	sw	a5,180(s1)
	bleu	a2,a4,.L609
	li	a3,1
.L609:
	li	a4,153
	bgtu	a5,a4,.L610
	li	a4,122
	bgtu	a5,a4,.L611
	li	a4,63
	beq	a5,a4,.L612
	bgtu	a5,a4,.L613
	li	a4,30
	beq	a5,a4,.L612
	li	a4,60
	beq	a5,a4,.L612
	beq	a5,zero,.L612
.L614:
	li	a5,123
	sw	a5,176(s1)
.L617:
	lw	a3,36(s2)
	li	a2,1000
	li	a4,24576
	mul	a3,a3,a2
	add	a4,s1,a4
	li	a5,40960
	add	a5,s1,a5
	li	a1,2
	sw	a3,172(s1)
	lw	a3,40(s2)
	mul	a3,a3,a2
	sw	a3,-1240(a4)
	lw	a4,44(s2)
	sw	a4,-1368(a5)
	lw	a5,48(s2)
	sw	a5,152(s1)
	lw	a3,60(s2)
	mv	a5,a3
	bge	a3,a1,.L618
	mv	a5,a1
.L618:
	li	a4,63
	ble	a5,a4,.L619
	mv	a5,a4
.L619:
	sw	a5,872(s1)
	li	a4,31
	bgtu	a3,a4,.L620
	li	a4,-2147450880
	addi	a4,a4,136
	srl	a4,a4,a3
	andi	a4,a4,1
	beq	a4,zero,.L622
.L621:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L687
.L623:
	li	a5,2
	sw	a5,872(s1)
.L622:
	li	a2,24
	mv	a0,s3
	addi	a1,s2,12
	call	memcpy
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-1088(a5)
	li	a3,50
	addi	a2,a4,-1
	bleu	a2,a3,.L624
	li	a4,45
	sw	a4,-1088(a5)
.L624:
	li	a5,24576
	add	a5,s1,a5
	lw	a3,-1084(a5)
	ble	a3,zero,.L625
	ble	a3,a4,.L626
.L625:
	li	a5,45
	mv	a3,a4
	ble	a4,a5,.L627
	mv	a3,a5
.L627:
	li	a5,24576
	add	a5,s1,a5
	sw	a3,-1084(a5)
.L626:
	li	a5,24576
	add	a5,s1,a5
	lw	a2,-1080(a5)
	li	a1,50
	addi	a0,a2,-1
	bleu	a0,a1,.L628
	li	a2,45
	sw	a2,-1080(a5)
.L628:
	li	a5,24576
	add	a5,s1,a5
	lw	a1,-1076(a5)
	ble	a1,zero,.L629
	ble	a1,a2,.L630
.L629:
	li	a5,45
	mv	a1,a2
	ble	a2,a5,.L631
	mv	a1,a5
.L631:
	li	a5,24576
	add	a5,s1,a5
	sw	a1,-1076(a5)
.L630:
	li	a5,24576
	add	a5,s1,a5
	lw	a5,-1072(a5)
	blt	a5,a3,.L632
	ble	a5,a4,.L633
.L632:
	li	a0,24576
	li	a6,35
	add	a0,s1,a0
	mv	a5,a3
	bge	a3,a6,.L634
	mv	a5,a6
.L634:
	ble	a5,a4,.L635
	mv	a5,a4
.L635:
	sw	a5,-1072(a0)
.L633:
	li	a5,16384
	add	a5,s1,a5
	li	a0,24576
	sw	a3,1276(a5)
	sw	a4,1272(a5)
	sw	a1,1284(a5)
	sw	a2,1280(a5)
	add	a4,s1,a0
	lw	a2,-1068(a4)
	lw	a3,1204(a5)
	li	a4,135168
	sw	a2,1288(a5)
	addi	a5,a4,15
	bgtu	a3,a5,.L636
	li	a5,4096
	add	a5,s1,a5
	sb	zero,1741(a5)
.L636:
	lw	s3,0(s2)
	li	a5,256
	ble	s3,a5,.L637
	mv	s3,a5
.L637:
	sw	s3,864(s1)
	lw	a5,0(s2)
	li	a0,16384
	addi	a0,a0,1448
	sw	a5,880(s1)
	sw	s3,876(s1)
	add	a0,s1,a0
	li	a2,268
	addi	a1,s2,68
	call	memcpy
	li	s4,16384
	add	a5,s1,s4
	lw	a3,1496(a5)
	li	a4,51
	bleu	a3,a4,.L638
	sw	a4,1496(a5)
.L638:
	li	a0,16384
	add	a0,s1,a0
	lbu	a5,1453(a0)
	bne	a5,zero,.L688
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-1232(a5)
	beq	a4,zero,.L641
	lw	a4,-1228(a5)
	li	a5,1
	addi	a0,a0,1740
	li	a2,24
	beq	a4,a5,.L689
	lla	a1,.LANCHOR0+352
	call	memcpy
.L640:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1448(a5)
	li	a5,7
	bgtu	a4,a5,.L643
	lla	a3,.L645
	slli	a5,a4,2
	add	a5,a5,a3
	lw	a5,0(a5)
	add	a5,a5,a3
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L645:
	.word	.L643-.L645
	.word	.L644-.L645
	.word	.L649-.L645
	.word	.L644-.L645
	.word	.L648-.L645
	.word	.L647-.L645
	.word	.L646-.L645
	.word	.L644-.L645
	.text
.L644:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1504(a5)
	bne	a4,zero,.L654
	lw	a4,152(s1)
	sw	a4,1504(a5)
.L654:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1508(a5)
	li	a3,9
	bgtu	a4,a3,.L655
	li	a4,10
	sw	a4,1508(a5)
.L656:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1512(a5)
	ble	a4,zero,.L690
	li	a3,20
	bgt	a4,a3,.L691
.L658:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1520(a5)
	li	a3,49
	addi	a4,a4,-1
	bleu	a4,a3,.L659
	li	a4,10
	sw	a4,1520(a5)
.L659:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1516(a5)
	li	a3,19
	addi	a4,a4,-1
	bleu	a4,a3,.L643
	li	a4,10
	sw	a4,1516(a5)
	j	.L643
.L646:
	li	a5,32768
	add	a5,s1,a5
	sw	s3,1028(a5)
	lw	a3,172(s1)
	li	a4,16384
	add	a4,s1,a4
	sw	a3,1036(a5)
	lw	a3,152(s1)
	sw	a3,1032(a5)
	lw	a5,1504(a4)
	bne	a5,zero,.L653
	sw	a3,1504(a4)
.L653:
	li	s3,32768
	addi	s3,s3,992
	add	s3,s1,s3
	mv	a0,s3
	call	SetCvbrDefalutParam
	mv	a0,s3
	call	SetCvbrDefalutAdvanceParam
	mv	a0,s3
	call	InitCvbrStatInfo
.L643:
	lbu	a5,336(s2)
	bne	a5,zero,.L692
.L660:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1204(a5)
	li	a5,135168
	addi	a5,a5,15
	bleu	a4,a5,.L661
.L694:
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-1288(a5)
	li	a3,4
	beq	a4,a3,.L662
	bgtu	a4,a3,.L663
	li	a3,1
	beq	a4,a3,.L664
	li	a2,3
	bne	a4,a2,.L606
	li	a2,4096
	add	a2,s1,a2
	li	a4,20480
	sb	a3,1741(a2)
	add	a4,s1,a4
	sw	zero,-1804(a4)
	sw	zero,-1280(a5)
	sb	zero,-1276(a5)
.L606:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L693
	lw	ra,172(sp)
	lw	s0,168(sp)
	lw	s1,164(sp)
	lw	s2,160(sp)
	lw	s3,156(sp)
	lw	s4,152(sp)
	lw	s5,148(sp)
	addi	sp,sp,176
	jr	ra
.L648:
	li	a5,16384
	addi	a5,a5,1524
	add	a5,s1,a5
	lbu	t6,0(a5)
	lbu	t5,1(a5)
	lbu	t4,2(a5)
	lbu	t3,3(a5)
	lbu	t1,4(a5)
	lbu	a7,5(a5)
	lbu	a6,6(a5)
	lbu	a0,7(a5)
	lbu	a1,8(a5)
	lbu	a2,9(a5)
	lbu	a3,10(a5)
	lbu	a4,11(a5)
	li	a5,16384
	addi	a5,a5,1240
	add	a5,s1,a5
	sb	t6,0(a5)
	sb	t5,1(a5)
	sb	t4,2(a5)
	sb	t3,3(a5)
	sb	t1,4(a5)
	sb	a7,5(a5)
	sb	a6,6(a5)
	sb	a0,7(a5)
	sb	a1,8(a5)
	sb	a2,9(a5)
	sb	a3,10(a5)
	sb	a4,11(a5)
	lbu	a5,336(s2)
	beq	a5,zero,.L660
.L692:
	li	a0,24576
	addi	a0,a0,-1292
	addi	a1,s2,336
	add	a0,s1,a0
	li	a2,32
	call	memcpy
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1204(a5)
	li	a5,135168
	addi	a5,a5,15
	bgtu	a4,a5,.L694
.L661:
	li	a5,24576
	add	a5,s1,a5
	li	a3,1
	li	a4,4096
	sw	a3,-1288(a5)
	add	a4,s1,a4
	sb	zero,1741(a4)
	lw	a4,-1284(a5)
	li	a3,20480
	sw	zero,-1280(a5)
	add	s1,s1,a3
	sw	a4,-1804(s1)
	j	.L606
.L649:
	li	a5,36864
	add	a5,s1,a5
	lw	a5,1516(a5)
	beq	a5,zero,.L695
.L650:
	li	a5,16384
	add	a5,s1,a5
	lw	a0,1504(a5)
	bne	a0,zero,.L651
	lw	a0,152(s1)
	sw	a0,1504(a5)
.L651:
	li	a5,32768
	add	a5,s1,a5
	sw	a4,1244(a5)
	li	s5,40960
	call	__floatunsisf
	add	s5,s1,s5
	li	s4,36864
	add	s4,s1,s4
	sw	a0,-2044(s5)
	mv	s3,a0
	lw	a0,1480(s4)
	call	__floatsisf
	mv	a1,s3
	call	__mulsf3
	mv	s3,a0
	lw	a0,1492(s4)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__mulsf3
	lw	a1,.LC11
	li	s3,36864
	addi	s3,s3,608
	call	__divsf3
	lw	a1,.LC11
	add	s3,s1,s3
	call	__divsf3
	addi	a1,s0,-100
	sw	a0,-2048(s5)
	li	a2,64
	addi	a0,s3,304
	call	memcpy
	addi	a1,s0,-164
	addi	a0,s3,240
	li	a2,64
	call	memcpy
	sb	zero,1358(s4)
	j	.L643
.L647:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1504(a5)
	bne	a4,zero,.L652
	lw	a4,152(s1)
	sw	a4,1504(a5)
.L652:
	li	a0,32768
	addi	a0,a0,992
	add	a0,s1,a0
	call	SetAbrDefalutParam
	j	.L643
.L613:
	addi	a5,a5,-90
	li	a4,30
	bgtu	a5,a4,.L614
	li	a4,1073741824
	addi	a4,a4,9
	srl	a5,a4,a5
	andi	a5,a5,1
	beq	a5,zero,.L614
.L612:
	sw	a3,176(s1)
	j	.L617
.L641:
	li	a2,24
	lla	a1,.LC64
	addi	a0,a0,1740
	call	memcpy
	j	.L640
.L688:
	li	a5,16384
	addi	a5,a5,1454
	add	a5,s1,a5
	lbu	t6,1(a5)
	lbu	t5,2(a5)
	lbu	t4,3(a5)
	lbu	t3,4(a5)
	lbu	t1,5(a5)
	lbu	a7,6(a5)
	lbu	a6,7(a5)
	lbu	a0,8(a5)
	lbu	a2,10(a5)
	lbu	a3,11(a5)
	lbu	t0,0(a5)
	lbu	a1,9(a5)
	li	a5,16384
	addi	a5,a5,1740
	li	a4,16384
	add	a5,s1,a5
	addi	a4,a4,1466
	add	a4,s1,a4
	sb	a2,10(a5)
	sb	a3,11(a5)
	sb	t0,0(a5)
	sb	t6,1(a5)
	sb	t5,2(a5)
	sb	t4,3(a5)
	sb	t3,4(a5)
	sb	t1,5(a5)
	sb	a7,6(a5)
	sb	a6,7(a5)
	sb	a0,8(a5)
	sb	a1,9(a5)
	lbu	t6,0(a4)
	lbu	t5,1(a4)
	lbu	t4,2(a4)
	lbu	t3,3(a4)
	lbu	t1,4(a4)
	lbu	a7,5(a4)
	lbu	a6,6(a4)
	lbu	a0,7(a4)
	li	a5,16384
	lbu	a1,8(a4)
	lbu	a2,9(a4)
	lbu	a3,10(a4)
	lbu	a4,11(a4)
	addi	a5,a5,1752
	add	a5,s1,a5
	sb	t6,0(a5)
	sb	t5,1(a5)
	sb	t4,2(a5)
	sb	t3,3(a5)
	sb	t1,4(a5)
	sb	a7,5(a5)
	sb	a6,6(a5)
	sb	a0,7(a5)
	sb	a1,8(a5)
	sb	a2,9(a5)
	sb	a3,10(a5)
	sb	a4,11(a5)
	j	.L640
.L610:
	addi	a5,a5,-156
	li	a4,30
	bgtu	a5,a4,.L614
	li	a4,1224736768
	addi	a4,a4,1
	srl	a5,a4,a5
	andi	a5,a5,1
	beq	a5,zero,.L614
	sw	a3,176(s1)
	j	.L617
.L620:
	li	a4,62
	bgt	a3,a4,.L621
	j	.L622
.L663:
	addi	a4,a4,-5
	li	a3,1
	bgtu	a4,a3,.L606
	li	a4,4096
	add	a4,s1,a4
	sb	a3,1741(a4)
	sw	zero,-1280(a5)
	lw	a3,872(s1)
	li	a4,20480
	add	a4,s1,a4
	sw	a3,-1804(a4)
	sb	zero,-1276(a5)
	j	.L606
.L611:
	li	a4,1207959552
	addi	a5,a5,-123
	addi	a4,a4,1
	srl	a5,a4,a5
	andi	a5,a5,1
	beq	a5,zero,.L614
	sw	a3,176(s1)
	j	.L617
.L689:
	lla	a1,.LC62
	call	memcpy
	j	.L640
.L662:
	li	a4,4096
	add	a4,s1,a4
	sb	zero,1741(a4)
	lw	a5,-1280(a5)
	li	a4,3
	bgtu	a5,a4,.L696
.L668:
	li	a5,24576
	add	a5,s1,a5
	sw	zero,-1280(a5)
.L669:
	li	a5,24576
	add	a5,s1,a5
	sb	zero,-1276(a5)
	j	.L606
.L664:
	li	a4,4096
	add	a4,s1,a4
	sb	zero,1741(a4)
	lw	a3,-1284(a5)
	li	a4,20480
	sw	zero,-1280(a5)
	add	a5,s1,a4
	sw	a3,-1804(a5)
	j	.L606
.L655:
	li	a3,31
	bleu	a4,a3,.L656
	sw	a3,1508(a5)
	j	.L656
.L690:
	li	a4,5
	sw	a4,1512(a5)
	j	.L658
.L695:
	li	a5,32768
	add	a5,s1,a5
	sw	s3,1028(a5)
	lw	a4,172(s1)
	li	a0,32768
	addi	a0,a0,992
	sw	a4,1036(a5)
	add	a0,s1,a0
	call	SetAvbrDefalutAdvanceParam
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1448(a5)
	j	.L650
.L691:
	li	a4,10
	sw	a4,1512(a5)
	j	.L658
.L696:
	lw	a4,872(s1)
	remu	a5,a4,a5
	beq	a5,zero,.L669
	j	.L668
.L693:
	call	__stack_chk_fail
.L687:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+332
	li	a4,264
	lla	a2,.LC12
	lla	a0,.LC61
	call	_printk
	j	.L623
	.size	h265SetH265Param, .-h265SetH265Param
	.align	1
	.globl	H265GetBitStreamUnReturnNumVer
	.type	H265GetBitStreamUnReturnNumVer, @function
H265GetBitStreamUnReturnNumVer:
	addi	sp,sp,-16
	li	a5,16384
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a0,a0,a5
	lw	a0,1208(a0)
	call	BitStreamGetUnReturnNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H265GetBitStreamUnReturnNumVer, .-H265GetBitStreamUnReturnNumVer
	.align	1
	.globl	H265GetBitStreamUnReadNumVer
	.type	H265GetBitStreamUnReadNumVer, @function
H265GetBitStreamUnReadNumVer:
	addi	sp,sp,-16
	li	a5,16384
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a0,a0,a5
	lw	a0,1208(a0)
	call	BitStreamGetUnReadNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H265GetBitStreamUnReadNumVer, .-H265GetBitStreamUnReadNumVer
	.align	1
	.globl	H265ResetBitStreamFrame
	.type	H265ResetBitStreamFrame, @function
H265ResetBitStreamFrame:
	addi	sp,sp,-16
	li	a4,16384
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a5,a0
	add	a4,a0,a4
	lw	a0,1208(a4)
	lw	a1,116(a5)
	call	BitStreamReset
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H265ResetBitStreamFrame, .-H265ResetBitStreamFrame
	.section	.rodata.str1.4
	.align	2
.LC68:
	.string	"%s: %s <%s:%u>: \033[40;31mit is not be set use_lt_ref_flag to 1 when init encoder\033[0m\n"
	.align	2
.LC69:
	.string	"%s: %s <%s:%u>: \033[40;31mcurrent is the last frame of a gop\n\033[0m\n"
	.align	2
.LC70:
	.string	"%s: %s <%s:%u>: \033[40;31mupdate_lt_ref_id is neither 0 nor 5\n\033[0m\n"
	.align	2
.LC71:
	.string	"%s: %s <%s:%u>: save bs filename:%s, save_start_time:%d, save_end_time:%d\n\n"
	.align	2
.LC72:
	.string	"set nStride: nStride=%d...\n"
	.align	2
.LC73:
	.string	"%s: %s <%s:%u>: \033[40;31mthe setting bitrate[%d] is not right\033[0m\n"
	.align	2
.LC74:
	.string	"* set bitRate: bitRate=%d...\n"
	.align	2
.LC75:
	.string	"set entropy_mode = %d...\n"
	.align	2
.LC76:
	.string	"%s: %s <%s:%u>: \033[40;31mset frameRate: invalid frameRate = %d\033[0m\n"
	.align	2
.LC77:
	.string	"VENC_IndexParamFramerate: frameRate=%d...\n"
	.align	2
.LC78:
	.string	"set I_frame_period: I_frame_period=%d...\n"
	.align	2
.LC79:
	.string	"%s: %s <%s:%u>: VENC_IndexParamForceKeyFrame: set F%d force_key_frame...\n\n"
	.align	2
.LC80:
	.string	"set slice height: p_enc->slice_height = %d...\n"
	.align	2
.LC81:
	.string	"%s: %s <%s:%u>: UnSupport rotate angle\n"
	.align	2
.LC82:
	.string	"%s: %s <%s:%u>: set rot angle: p_enc->rot_angle = %d...\n\n"
	.align	2
.LC83:
	.string	"%s: %s <%s:%u>: \033[40;31mnMinqp[%d] or nMaxqp[%d] is not right \033[0m\n"
	.align	2
.LC84:
	.string	"%s: %s <%s:%u>: \033[40;31mP frame nMinqp[%d] or nMaxqp[%d] is not right \033[0m\n"
	.align	2
.LC85:
	.string	"%s: %s <%s:%u>: \033[40;31mError: nQpInit is %d\033[0m\n"
	.align	2
.LC86:
	.string	"%s: %s <%s:%u>: QPRange: qp_init:%d, i_qp = %d~%d, p_qp = %d~%d, bEnMbQpLimit: %d\n"
	.align	2
.LC87:
	.string	"%s: %s <%s:%u>: chroma_qp_offset: %d\n"
	.align	2
.LC88:
	.string	"%s: %s <%s:%u>: VENC_IndexParamEnCameraMove: *param=%d is out of [0,2]\n"
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: Tiles enabled, set key frame interval to 1 (every frame is I frame)\n\n"
	.align	2
.LC90:
	.string	"set profile_level: profile_idc=%d, level_idc=%d...\n"
	.align	2
.LC91:
	.string	"%s: %s <%s:%u>: VENC_IndexParamH264FixQP: nIQp:%d, nPQp:%d\n"
	.align	2
.LC92:
	.string	"p_enc->base_config.eInputFormat=%d\n"
	.align	2
.LC93:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamSuperFrameConfig: MaxRencodeTimes is %d, will be change to be 3\033[0m\n"
	.align	2
.LC94:
	.string	"%s: %s <%s:%u>: \033[40;31mMaxFrameBits can not be larger than 2^24\033[0m\n"
	.align	2
.LC95:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamSuperFrameConfig: eSuperFrameMode(%d) is illegal value(right range[0,2]), will be change to be 0\033[0m\n"
	.align	2
.LC96:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamSuperFrameConfig: eSuperPriority[%d] is illegal value(right range[0,2]), will be change to be 2\033[0m\n"
	.align	2
.LC97:
	.string	"%s: %s <%s:%u>: the set virtual_period[%d] is not less than idr_period[%d]\n\n"
	.align	2
.LC98:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set channel num is %d, is bigger than max num %d\n\033[0m\n"
	.align	2
.LC99:
	.string	"the set hevc encoder channel is :%d\n"
	.align	2
.LC100:
	.string	"%s: %s <%s:%u>: VENC_IndexParamProcSet: proc enable is :%d, proc info update freq:%d\n\n"
	.align	2
.LC101:
	.string	"%s: %s <%s:%u>: nStatisBitRateTime:%dms, nStatisFrRateTime:%dms\n"
	.align	2
.LC102:
	.string	"the set transform_skip_enabled_flag:%d, chroma_qp_offset:%d\n"
	.align	2
.LC103:
	.string	"%s: %s <%s:%u>: not support H265Sao setting, encoder default enable luma and chroma sao\n\n"
	.align	2
.LC104:
	.string	"the set slice_deblocking_filter_disabled_flag:%d, slice_beta_offset_div2:%d, slice_tc_offset_div2:%d\n"
	.align	2
.LC105:
	.string	"the set timing_info_present_flag:%d, num_units_in_tick:%d, time_scale:%d, num_ticks_poc_diff_one:%d\n"
	.align	2
.LC106:
	.string	"%s: %s <%s:%u>: VENC_IndexParamIsNightCaseFlag: is_night_case = %d\n"
	.align	2
.LC111:
	.string	"%s: %s <%s:%u>: ProductType %d make no sense!\n"
	.align	2
.LC112:
	.string	"%s: %s <%s:%u>: VENC_IndexParamProductCase: %d\n"
	.align	2
.LC113:
	.string	"%s: %s <%s:%u>: h265 do not support this %d indexType: DropOverflowFrame\n"
	.align	2
.LC114:
	.string	"%s: %s <%s:%u>: VENC_IndexParamSensorType: sensor_type = %d\n"
	.align	2
.LC115:
	.string	"VENC_IndexParamSetVbrParam: uMaxBitRate:%d, nMovingTh:%d, nQuality:%d"
	.align	2
.LC116:
	.string	"VENC_IndexParam3DFilter: e3dFilterEn[luma: %d, chroma: %d]\n"
	.align	2
.LC117:
	.string	"e3dMoveStatusEn:%d, e3dPixDiffEn: %d, e3dCoefAutoMode: %d\n"
	.align	2
.LC118:
	.string	"e3dMovestatusTh[%d, %d, %d]\n"
	.align	2
.LC119:
	.string	"e3dMoveStrengthMvTh[%d, %d, %d]\n"
	.align	2
.LC120:
	.string	"e3dAutoMode[AvgTh-RefCoef]: [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], %d\n"
	.align	2
.LC121:
	.string	"e3dAutoMode[AvgTh-RefCoef]: [%d-%d], [%d-%d], [%d-%d]\n"
	.align	2
.LC122:
	.string	"e3dCoefClip[%d, %d]\n"
	.align	2
.LC123:
	.string	"histogramRegion[r: %d, w: %d]\n"
	.align	2
.LC124:
	.string	"regionSizeDiv16[w: %d, h: %d]\n"
	.align	2
.LC125:
	.string	"e3dRegionEnable: %d, e3dRegionAutoMode: %d\n"
	.align	2
.LC126:
	.string	"expandEn[lr: %d, ud: %d]\n"
	.align	2
.LC127:
	.string	"smallmvLevelNum[hor: %d, ver: %d]\n"
	.align	2
.LC128:
	.string	"regionMvRatioTh[%d, %d, %d]\n"
	.align	2
.LC129:
	.string	"%s: %s <%s:%u>: VENC_IndexParam3DFilter: p3DfliterParam is NULL!\n"
	.align	2
.LC130:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamRegionDetectLinkParam: param is NULL!\033[0m\n"
	.align	2
.LC131:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamDirMvInfo: updateInterVal exceed range [0,20], will be change to be 20\033[0m\n"
	.align	2
.LC132:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamDirMvInfo: param is NULL!\033[0m\n"
	.align	2
.LC133:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceFgProject is null!\033[0m\n"
	.align	2
.LC134:
	.string	"add VENC_IndexParamAdvanceFgProject"
	.align	2
.LC135:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceCuPred is null!\033[0m\n"
	.align	2
.LC136:
	.string	"add VENC_IndexParamAdvanceCuPred"
	.align	2
.LC137:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceSkipBias is null!\033[0m\n"
	.align	2
.LC138:
	.string	"add VENC_IndexParamAdvanceSkipBias"
	.align	2
.LC139:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceHierarchicalQp is null!\033[0m\n"
	.align	2
.LC140:
	.string	"add VENC_IndexParamAdvanceHierarchicalQp"
	.align	2
.LC141:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceDeblur is null!\033[0m\n"
	.align	2
.LC142:
	.string	"add VENC_IndexParamAdvanceDeblur"
	.align	2
.LC143:
	.string	"%s: %s <%s:%u>: eInputFormat is %d, don't support Color2Gray!\n"
	.align	2
.LC144:
	.string	"%s: %s <%s:%u>: gray_len is 0, CGrayBuf may be palloced before VencInit()!\n"
	.align	2
.LC145:
	.string	"CGrayBuf"
	.align	2
.LC146:
	.string	"%s: %s <%s:%u>: \033[40;31mCGrayBuf palloc failed!\n\033[0m\n"
	.align	2
.LC147:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamPQuality: sQualityParam is NULL!\033[0m\n"
	.align	2
.LC148:
	.string	"%s: %s <%s:%u>: update_interval should be [1, inf), now force be 1.\n"
	.align	2
.LC149:
	.string	"%s: %s <%s:%u>: hor_region_num should be [2, PicWidth16Align/32), now force be %d\n"
	.align	2
.LC150:
	.string	"%s: %s <%s:%u>: ver_region_num should be [2, PicHeight16Align/32), now force be %d\n"
	.align	2
.LC151:
	.string	"%s: %s <%s:%u>: large_mv_th should be [0, 511], now force be %d\n"
	.align	2
.LC152:
	.string	"%s: %s <%s:%u>: large_mad_th should be [0, 511], now force be %d\n"
	.align	2
.LC155:
	.string	"%s: %s <%s:%u>: large_mv_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC157:
	.string	"%s: %s <%s:%u>: non_zero_mv_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC159:
	.string	"%s: %s <%s:%u>: large_mad_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC160:
	.string	"%s: %s <%s:%u>: background_weight should be [0, 15], now force be %d\n"
	.align	2
.LC161:
	.string	"%s: %s <%s:%u>: WbYuv is be used, now en_check_mad force be 0\n"
	.align	2
.LC162:
	.string	"%s: %s <%s:%u>: en_check_mv and en_check_mad can not all be 0, now en_check_mv force be 1\n"
	.align	2
.LC163:
	.string	"%s: %s <%s:%u>: en_check_mv and en_check_mad can not all be 0, now en_check_mad force be 1\n"
	.align	2
.LC164:
	.string	"%s: %s <%s:%u>: nSeiNum(%d) is too large, it would be change to %d.\n"
	.align	2
.LC165:
	.string	"%s: %s <%s:%u>: \033[40;31mmalloc failed, size = %d\033[0m\n"
	.align	2
.LC166:
	.string	"malloc buf %p %d"
	.align	2
.LC167:
	.string	"%s: %s <%s:%u>: User define Map and SmartEnc functions conflict. Disable SmartEnc.\n\n"
	.align	2
.LC168:
	.string	"%s: %s <%s:%u>: SmartEnc and AlterFrame functions conflict. Disable AlterFrame.\n\n"
	.align	2
.LC169:
	.string	"Frm[%d], UpdatedParam: [%d]"
	.align	2
.LC170:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceSvcParam: sVencAdcSvcParam is NULL!\033[0m\n"
	.align	2
.LC174:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceSvcBaseParam: sVencAdcSvcBaseParam is NULL!\033[0m\n"
	.align	2
.LC175:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamXmlBaseParam: pxmlBaseParm is NULL!\033[0m\n"
	.align	2
.LC176:
	.string	"%s: %s <%s:%u>: GDC: LBC format requires zoomH/V=100, forced reset\n"
	.align	2
.LC177:
	.string	"%s: %s <%s:%u>: GDC: Invalid zoomH %d (range 0-200), reset to %d\n"
	.align	2
.LC178:
	.string	"%s: %s <%s:%u>: GDC: Invalid zoomV %d (range 0-200), reset to %d\n"
	.align	2
.LC179:
	.string	"isp->nGdcTopBufferIdxW = %d"
	.align	2
.LC180:
	.string	"soft cal CalHMatAndLut cost %dus"
	.text
	.align	1
	.globl	H265SetParameter
	.type	H265SetParameter, @function
H265SetParameter:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	ra,108(sp)
	sw	s1,100(sp)
	sw	s4,88(sp)
	addi	s0,sp,112
	li	a5,1026
	lw	s4,24(a0)
	mv	s2,a0
	mv	s3,a2
	beq	a1,a5,.L704
	bgt	a1,a5,.L705
	li	a5,270
	bgt	a1,a5,.L706
	li	a5,257
	bgt	a1,a5,.L707
	li	a5,21
	bgtu	a1,a5,.L708
	lla	a4,.L766
	slli	a5,a1,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L766:
	.word	.L777-.L766
	.word	.L776-.L766
	.word	.L775-.L766
	.word	.L708-.L766
	.word	.L774-.L766
	.word	.L773-.L766
	.word	.L772-.L766
	.word	.L708-.L766
	.word	.L708-.L766
	.word	.L708-.L766
	.word	.L708-.L766
	.word	.L708-.L766
	.word	.L771-.L766
	.word	.L770-.L766
	.word	.L708-.L766
	.word	.L769-.L766
	.word	.L708-.L766
	.word	.L708-.L766
	.word	.L768-.L766
	.word	.L767-.L766
	.word	.L708-.L766
	.word	.L765-.L766
	.text
.L706:
	li	a5,786
	bgt	a1,a5,.L778
	li	a5,767
	ble	a1,a5,.L1163
	addi	a5,a1,-768
	li	a4,18
	bgtu	a5,a4,.L708
	lla	a4,.L744
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L744:
	.word	.L757-.L744
	.word	.L756-.L744
	.word	.L755-.L744
	.word	.L754-.L744
	.word	.L708-.L744
	.word	.L708-.L744
	.word	.L753-.L744
	.word	.L752-.L744
	.word	.L751-.L744
	.word	.L750-.L744
	.word	.L749-.L744
	.word	.L708-.L744
	.word	.L708-.L744
	.word	.L708-.L744
	.word	.L748-.L744
	.word	.L747-.L744
	.word	.L746-.L744
	.word	.L745-.L744
	.word	.L743-.L744
	.text
.L705:
	li	a5,1056964608
	addi	a5,a5,50
	bgt	a1,a5,.L708
	li	a5,1056964608
	addi	a5,a5,1
	ble	a1,a5,.L1164
	li	a5,-1056964608
	addi	a5,a5,-2
	add	a5,a1,a5
	li	a4,48
	bgtu	a5,a4,.L708
	lla	a4,.L711
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L711:
	.word	.L728-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L727-.L711
	.word	.L726-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L725-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L724-.L711
	.word	.L708-.L711
	.word	.L723-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L722-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L708-.L711
	.word	.L721-.L711
	.word	.L720-.L711
	.word	.L719-.L711
	.word	.L718-.L711
	.word	.L717-.L711
	.word	.L716-.L711
	.word	.L708-.L711
	.word	.L715-.L711
	.word	.L714-.L711
	.word	.L708-.L711
	.word	.L713-.L711
	.word	.L712-.L711
	.word	.L710-.L711
	.text
.L1164:
	li	a5,1319
	bgt	a1,a5,.L708
	li	a5,1279
	ble	a1,a5,.L1165
	addi	a5,a1,-1280
	li	a4,39
	bgtu	a5,a4,.L708
	lla	a4,.L730
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L730:
	.word	.L742-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L741-.L730
	.word	.L740-.L730
	.word	.L739-.L730
	.word	.L738-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L737-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L736-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L735-.L730
	.word	.L734-.L730
	.word	.L733-.L730
	.word	.L708-.L730
	.word	.L732-.L730
	.word	.L708-.L730
	.word	.L731-.L730
	.word	.L708-.L730
	.word	.L708-.L730
	.word	.L729-.L730
	.text
.L707:
	addi	a5,a1,-258
	li	a4,12
	bgtu	a5,a4,.L708
	lla	a4,.L759
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L759:
	.word	.L764-.L759
	.word	.L763-.L759
	.word	.L762-.L759
	.word	.L708-.L759
	.word	.L761-.L759
	.word	.L708-.L759
	.word	.L708-.L759
	.word	.L708-.L759
	.word	.L708-.L759
	.word	.L708-.L759
	.word	.L708-.L759
	.word	.L760-.L759
	.word	.L758-.L759
	.text
.L708:
	lw	a5,28(s2)
	mv	a2,s3
	addi	a0,s2,24
	lw	a5,20(a5)
	jalr	a5
	mv	s1,a0
.L703:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	mv	a0,s1
	lw	s1,100(sp)
	addi	sp,sp,112
	jr	ra
.L1165:
	li	a5,1027
	beq	a1,a5,.L784
	li	a5,1038
	bne	a1,a5,.L708
	sw	s5,84(sp)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	s4,0(s5)
	beq	a2,zero,.L883
	li	a0,24576
	addi	a0,a0,-1008
	mv	a1,a2
	add	a0,s2,a0
	li	a2,116
	call	memcpy
	li	s1,24576
	add	a5,s2,s1
	lw	a4,-928(a5)
	lw	a3,-924(a5)
	li	a2,2
	addi	a4,a4,1
	addi	a3,a3,1
	mul	a4,a4,a3
	sw	a4,-920(a5)
	bleu	s4,a2,.L1166
.L892:
	li	s1,24576
	add	s1,s2,s1
	lbu	a5,-910(s1)
	beq	a5,zero,.L1145
	lw	a5,0(s5)
	li	s3,2
	bleu	a5,s3,.L1167
.L1014:
	li	s1,24576
	add	s1,s2,s1
	lbu	a5,-916(s1)
	beq	a5,zero,.L1146
	lw	a5,0(s5)
	li	s3,2
	bleu	a5,s3,.L1168
	lw	s5,84(sp)
.L787:
	li	s1,0
	j	.L703
.L743:
	li	a0,20480
	addi	a0,a0,-1828
	mv	a1,s3
	add	a0,s2,a0
	li	a2,24
	call	memcpy
	li	a5,16384
	li	a4,1
	li	s1,20480
	add	a5,s2,a5
	add	s1,s2,s1
	sb	a4,82(a5)
	sb	a4,-1830(s1)
	li	s1,0
	j	.L703
.L745:
	li	a0,20480
	addi	a0,a0,-1848
	mv	a1,s3
	add	a0,s2,a0
	li	a2,16
	call	memcpy
	li	a5,16384
	li	a4,1
	li	s1,20480
	add	a5,s2,a5
	add	s1,s2,s1
	sb	a4,82(a5)
	sb	a4,-1849(s1)
	li	s1,0
	j	.L703
.L746:
	lbu	a3,7(s3)
	lbu	t3,0(s3)
	lbu	t1,1(s3)
	lbu	a7,2(s3)
	lbu	a6,3(s3)
	lbu	a0,4(s3)
	lbu	a1,5(s3)
	lbu	a2,6(s3)
	li	a5,20480
	addi	a5,a5,-1860
	add	a5,s2,a5
	li	a4,16384
	sb	a3,7(a5)
	sb	t3,0(a5)
	sb	t1,1(a5)
	sb	a7,2(a5)
	sb	a6,3(a5)
	sb	a0,4(a5)
	sb	a1,5(a5)
	sb	a2,6(a5)
	li	a3,1
	add	a4,s2,a4
	li	a5,20480
	sb	a3,82(a4)
	add	a5,s2,a5
	sb	a3,-1864(a5)
	li	s1,0
	j	.L703
.L747:
	li	a0,20480
	addi	a0,a0,-1888
	mv	a1,s3
	li	a2,24
	add	a0,s2,a0
	call	memcpy
	li	a4,16384
	add	a4,s2,a4
	li	a3,1
	li	s1,20480
	add	a5,s2,s1
	sb	a3,82(a4)
	sb	a3,-1890(a5)
	lw	a1,704(a4)
	lw	a2,-1876(a5)
	beq	a1,zero,.L794
	lw	a5,-1880(a5)
	li	a1,5
	beq	a5,a1,.L1169
	li	a3,8
	beq	a5,a3,.L1170
.L798:
	li	a5,16384
	add	a5,s2,a5
	sw	zero,740(a5)
.L794:
	li	a5,8
	bne	a2,a5,.L787
.L797:
	li	a5,20480
	add	a5,s2,a5
	li	a4,5
	sw	a4,-1876(a5)
	li	s1,0
	j	.L703
.L748:
	lbu	a3,5(s3)
	lbu	a7,0(s3)
	lbu	a6,1(s3)
	lbu	a0,2(s3)
	lbu	a1,3(s3)
	lbu	a2,4(s3)
	li	a5,20480
	addi	a5,a5,-1898
	add	a5,s2,a5
	li	a4,16384
	sb	a3,5(a5)
	sb	a7,0(a5)
	sb	a6,1(a5)
	sb	a0,2(a5)
	sb	a1,3(a5)
	sb	a2,4(a5)
	li	a3,1
	add	a4,s2,a4
	li	a5,20480
	sb	a3,82(a4)
	add	a5,s2,a5
	sb	a3,-1900(a5)
	li	s1,0
	j	.L703
.L757:
	mv	a1,s3
	mv	a0,s2
	call	h265SetH265Param
	li	s1,0
	j	.L703
.L749:
	li	a2,540
	mv	a1,s3
	addi	a0,s2,292
	call	memcpy
	li	a0,20480
	addi	a0,a0,-712
	mv	a1,s3
	add	a0,s4,a0
	li	a2,540
	call	memcpy
	lbu	a5,292(s2)
	beq	a5,zero,.L787
	li	a4,24576
	li	a5,1
	add	a4,s2,a4
	sw	a5,-1136(a4)
	li	a2,150
	li	a4,16384
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sw	a5,864(s2)
	sw	a5,880(s2)
	sw	a5,176(s2)
	sw	a2,180(s2)
	add	a5,s2,a4
	sb	zero,1776(a5)
	li	a5,3
	bgtu	a3,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,8192
	addi	a4,a4,-277
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC89
	call	_printk
	li	s1,0
	j	.L703
.L750:
	mv	a1,s3
	li	a2,16
	addi	a0,s2,848
	call	memcpy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-116
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a4,860(s2)
	lw	a3,856(s2)
	lw	a2,852(s2)
	lbu	a1,848(s2)
	lla	a0,.LC105
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L703
.L753:
	lbu	a5,0(s3)
	lbu	t1,1(s3)
	lbu	a7,2(s3)
	lbu	a6,3(s3)
	lbu	a0,4(s3)
	lbu	a1,5(s3)
	lbu	a2,6(s3)
	lbu	a3,7(s3)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sb	a5,832(s2)
	sb	t1,833(s2)
	sb	a7,834(s2)
	sb	a6,835(s2)
	sb	a0,836(s2)
	sb	a1,837(s2)
	sb	a2,838(s2)
	sb	a3,839(s2)
	li	a5,2
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-150
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a2,836(s2)
	lbu	a1,832(s2)
	lla	a0,.LC102
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L703
.L751:
	lbu	a4,0(s3)
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sb	a4,842(s2)
	lbu	a2,1(s3)
	li	a4,2
	sb	a2,843(s2)
	lbu	a2,2(s3)
	sb	a2,844(s2)
	bgtu	a3,a4,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-127
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a3,843(s2)
	lbu	a1,842(s2)
	lla	a0,.LC104
	mv	a2,a3
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	li	s1,0
	j	.L703
.L755:
	lw	a5,0(s3)
	li	s1,0
	sw	a5,128(s2)
	j	.L703
.L752:
	li	a5,16384
	add	a5,s2,a5
	lw	a4,1204(a5)
	li	a5,135168
	addi	a5,a5,15
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	bgtu	a4,a5,.L844
	li	a5,5
	bgtu	a3,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-140
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC103
	call	_printk
	li	s1,0
	j	.L703
.L754:
	li	a5,4096
	add	a5,s2,a5
	lbu	a4,1741(a5)
	beq	a4,zero,.L1171
	lw	a4,872(s2)
	lw	a3,884(s2)
	addi	a4,a4,-1
	beq	a3,a4,.L1172
	lbu	a4,1743(a5)
	bne	a4,zero,.L792
	li	a4,1
	sb	a4,1743(a5)
	li	s1,0
	j	.L703
.L756:
	li	a5,12288
	addi	a5,a5,-1508
	add	a5,s2,a5
	li	a2,4096
	mv	a1,s3
	mv	a0,a5
	addi	a2,a2,864
	call	memcpy
	mv	a1,a0
	mv	a0,s2
	call	h265InitGop
	li	s1,0
	j	.L703
.L765:
	li	a0,16384
	addi	a0,a0,1780
	add	a0,s2,a0
	li	a2,268
	mv	a1,s3
	call	memcpy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,264(s3)
	lw	a6,260(s3)
	li	a4,8192
	addi	a4,a4,-528
	mv	a5,s3
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC71
	call	_printk
	li	s1,0
	j	.L703
.L767:
	lw	a4,0(a2)
	li	a5,20480
	add	a5,a0,a5
	sw	a4,-1964(a5)
	beq	a4,zero,.L787
	lw	a4,-1940(a5)
	bne	a4,zero,.L787
	li	a4,1
	sw	a4,-1956(a5)
	sw	a4,-1952(a5)
	li	s1,0
	j	.L703
.L773:
	lw	a3,0(a2)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	sw	a3,168(a0)
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-392
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a1,168(s2)
	lla	a0,.LC80
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L703
.L774:
	sw	s5,84(sp)
	lw	a5,0(a2)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	li	a4,180
	lw	s1,0(s5)
	beq	a5,a4,.L1022
	bgtu	a5,a4,.L811
	beq	a5,zero,.L810
	li	a4,90
	bne	a5,a4,.L812
	li	a5,1
.L810:
	li	a4,20480
	add	a4,s2,a4
	sw	a5,-2012(a4)
.L813:
	mv	a0,s2
	call	H265RotSwapDims
	li	a5,3
	bleu	s1,a5,.L1173
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L769:
	lw	a5,0(a2)
	li	a4,4096
	addi	a4,a4,-1
	add	a5,a5,a4
	li	a3,-4096
	li	a4,16384
	and	a5,a5,a3
	add	a4,a0,a4
	sw	a5,1232(a4)
	li	s1,0
	j	.L703
.L777:
	sw	s5,84(sp)
	lw	s3,0(a2)
	li	a4,104857600
	addi	a4,a4,-1024
	addi	a5,s3,-1024
	bleu	a5,a4,.L799
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	li	a5,6
	bleu	a4,a5,.L1174
.L1141:
	lw	s5,84(sp)
.L789:
	li	s1,-1
	j	.L703
.L775:
	lw	a5,0(a2)
	bgt	a5,zero,.L808
	li	a5,1
.L808:
	li	a4,255
	ble	a5,a4,.L809
	mv	a5,a4
.L809:
	li	a4,24576
	add	a4,s2,a4
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sw	a5,-1136(a4)
	sw	a5,864(s2)
	sw	a5,880(s2)
	li	a5,2
	bgtu	a3,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-404
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a1,864(s2)
	lla	a0,.LC78
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L703
.L768:
	li	a0,24576
	addi	a0,a0,-892
	mv	a1,a2
	add	a0,s2,a0
	li	a2,28
	call	memcpy
	li	s1,24576
	add	a4,s2,s1
	lw	a5,-892(a4)
	beq	a5,zero,.L824
	lw	a3,-872(a4)
	ble	a3,zero,.L1175
	lw	a2,-888(a4)
	li	a3,16777216
	bgeu	a2,a3,.L827
	lw	a4,-884(a4)
	bgeu	a4,a3,.L827
	li	a4,2
	bgtu	a5,a4,.L1176
.L828:
	li	a5,24576
	add	a5,s2,a5
	lw	a5,-876(a5)
	li	a4,2
	bleu	a5,a4,.L787
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	li	a4,6
	bleu	a3,a4,.L1177
.L834:
	li	a5,24576
	add	a5,s2,a5
	li	a4,2
	sw	a4,-876(a5)
	li	s1,-1
	j	.L703
.L776:
	sw	s5,84(sp)
	lw	s3,0(a2)
	li	a5,199
	addi	a4,s3,-1
	bleu	a4,a5,.L803
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	li	a5,6
	bgtu	a4,a5,.L1141
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-422
	mv	a5,s3
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC76
	call	_printk
	li	s1,-1
	j	.L804
.L771:
	lw	a5,0(a2)
	li	s1,16384
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	s1,a0,s1
	sw	a5,-468(s1)
	li	a5,2
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-460
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a1,-468(s1)
	lla	a0,.LC72
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L703
.L772:
	li	a5,24576
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	a5,a0,a5
	li	a3,1
	sw	a3,-1144(a5)
	li	a5,3
	bgtu	a4,a5,.L787
	li	a5,20480
	add	a5,a0,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a5,1644(a5)
	li	a4,8192
	addi	a4,a4,-398
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC79
	call	_printk
	li	s1,0
	j	.L703
.L770:
	lw	a5,0(a2)
	li	s1,16384
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	s1,a0,s1
	sw	a5,-604(s1)
	li	a5,2
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-255
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a1,-604(s1)
	lla	a0,.LC92
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L703
.L758:
	lw	a4,0(a2)
	li	a5,16384
	add	a5,a0,a5
	sw	a4,1304(a5)
	li	s1,0
	j	.L703
.L760:
	li	a4,16384
	add	a4,a0,a4
	lw	a5,-604(a4)
	li	a3,11
	addi	a2,a5,-8
	bgtu	a2,a3,.L911
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L1178
.L913:
	li	s1,0
.L917:
	li	a5,40960
	add	a5,s2,a5
	sb	s1,-1612(a5)
	li	s1,0
	j	.L703
.L761:
	lbu	t0,0(a2)
	lbu	t6,1(a2)
	lbu	t5,2(a2)
	lbu	t4,3(a2)
	lbu	t3,4(a2)
	lbu	t1,5(a2)
	lbu	a7,6(a2)
	lbu	a6,7(a2)
	lbu	a0,8(a2)
	lbu	a1,9(a2)
	lbu	a3,11(s3)
	lbu	a2,10(a2)
	li	a5,16384
	addi	a5,a5,1240
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	a5,s2,a5
	sb	a3,11(a5)
	sb	t0,0(a5)
	sb	t6,1(a5)
	sb	t5,2(a5)
	sb	t4,3(a5)
	sb	t3,4(a5)
	sb	t1,5(a5)
	sb	a7,6(a5)
	sb	a6,7(a5)
	sb	a0,8(a5)
	sb	a1,9(a5)
	sb	a2,10(a5)
	li	a5,3
	li	a3,16384
	bgtu	a4,a5,.L787
	add	a3,s2,a3
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a6,1248(a3)
	lw	a5,1244(a3)
	lw	a1,12(a4)
	li	a4,8192
	addi	a4,a4,-261
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC91
	call	_printk
	li	s1,0
	j	.L703
.L762:
	lw	a3,176(a0)
	li	a4,66
	lw	s1,0(a2)
	li	a5,0
	beq	a3,a4,.L802
	snez	a5,s1
.L802:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sb	a5,184(s2)
	li	a5,2
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-430
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	mv	a1,s1
	lla	a0,.LC75
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	li	s1,0
	j	.L703
.L763:
	lw	a3,0(a2)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	sw	a3,176(a0)
	lw	a3,4(a2)
	sw	a3,180(a0)
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-268
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a2,180(s2)
	lw	a1,176(s2)
	lla	a0,.LC90
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L703
.L764:
	sw	s5,84(sp)
	lw	a3,4(a2)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	li	a4,50
	addi	a5,a3,-1
	lw	a2,0(s5)
	bgtu	a5,a4,.L815
	lw	a5,0(s3)
	addi	a1,a5,-1
	bgtu	a1,a4,.L815
	bgt	a3,a5,.L815
	lw	a5,12(s3)
	addi	a1,a5,-1
	bgtu	a1,a4,.L818
	lw	a1,8(s3)
	addi	a0,a1,-1
	bgtu	a0,a4,.L818
	bgt	a5,a1,.L818
	lw	a5,16(s3)
	addi	a1,a5,-1
	bleu	a1,a4,.L821
	li	a4,6
	bgtu	a2,a4,.L1141
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,8192
	addi	a4,a4,-344
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC85
	call	_printk
	li	s1,-1
	j	.L820
.L710:
	li	a5,20480
	add	a5,s4,a5
	sw	s7,76(sp)
	sw	s8,72(sp)
	lw	s1,-2012(a5)
	li	s8,4096
	call	ktime_get
	add	s7,s1,s8
	lw	a4,-1468(s7)
	mv	s4,a0
	mv	s2,a1
	lw	a3,0(a4)
	lw	a5,116(a3)
	lw	a3,100(a3)
	addi	a5,a5,1
	bge	a3,a5,.L1011
	mv	a2,s3
	mv	a0,a4
	li	a1,16
	call	EIS_Cal_HMat
	lw	a5,-1468(s7)
	lw	s8,72(sp)
	lw	s7,76(sp)
	lw	a5,0(a5)
	lw	s1,100(a5)
	j	.L703
.L712:
	li	a5,20480
	add	a5,s4,a5
	lw	a0,-2012(a5)
	li	a1,16384
	addi	a1,a1,1308
	mv	a2,s3
	add	a1,s4,a1
	call	IspSetEisParam
	li	s1,0
	j	.L703
.L713:
	beq	s3,zero,.L999
	li	a0,16384
	addi	a0,a0,728
	mv	a1,s3
	add	a0,s4,a0
	li	a2,264
	call	memcpy
	li	s1,0
	j	.L703
.L714:
	lw	a4,0(s3)
	li	a5,24576
	add	a5,s2,a5
	sw	a4,-1216(a5)
	li	s1,0
	j	.L703
.L722:
	lbu	a4,1(s3)
	li	a5,28672
	add	a5,s2,a5
	sb	a4,420(a5)
	lbu	a4,0(s3)
	li	s1,0
	sb	a4,421(a5)
	j	.L703
.L723:
	lw	a5,0(s3)
	li	a4,24576
	add	a4,s2,a4
	sw	a5,-1128(a4)
	li	a4,3
	bleu	a5,a4,.L787
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L1179
.L823:
	li	a5,24576
	add	a5,s2,a5
	li	a4,3
	sw	a4,-1128(a5)
	li	s1,0
	j	.L703
.L724:
	lw	a4,0(s3)
	li	a5,24576
	add	a5,s2,a5
	sw	a4,-1220(a5)
	li	s1,0
	j	.L703
.L718:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	s3,zero,.L1180
	li	a4,2
	bgtu	a5,a4,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,122
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lla	a0,.LC140
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	li	s1,0
	j	.L703
.L719:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	s3,zero,.L1181
	li	a4,2
	bgtu	a5,a4,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,111
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lla	a0,.LC138
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	li	s1,0
	j	.L703
.L720:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	s3,zero,.L1182
	li	a4,2
	bgtu	a5,a4,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,100
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lla	a0,.LC136
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	li	s1,0
	j	.L703
.L721:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	s3,zero,.L1183
	li	a4,2
	bgtu	a5,a4,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,89
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lla	a0,.LC134
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	li	s1,0
	j	.L703
.L716:
	sw	s5,84(sp)
	lw	a5,0(s3)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	li	a4,1
	lw	s1,0(s5)
	beq	a5,a4,.L1184
.L985:
	beq	s3,zero,.L989
	li	a0,28672
	addi	a0,a0,136
	add	a0,s2,a0
	mv	a1,s3
	li	a2,252
	call	memcpy
	li	a5,24576
	add	s2,s2,a5
	sw	zero,-1140(s2)
	li	a5,2
	bleu	s1,a5,.L1185
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L717:
	lw	a5,0(s3)
	li	a4,1
	beq	a5,a4,.L1186
.L990:
	beq	s3,zero,.L994
	lw	a5,0(s3)
	li	s1,28672
	add	s1,s2,s1
	sw	a5,136(s1)
	lw	a5,4(s3)
	sw	a5,168(s1)
	lw	a5,8(s3)
	sw	a5,216(s1)
	lw	a0,152(s2)
	call	__floatsisf
	mv	s3,a0
	lw	a0,92(s2)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	mv	s3,a0
	lw	a0,96(s2)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	lw	a4,172(s2)
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,a4,a5
	srai	a4,a4,31
	mv	s2,a0
	srai	a5,a5,6
	sub	a0,a5,a4
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a1,.LC171
	call	__mulsf3
	lw	a1,.LC172
	mv	s2,a0
	call	__ltsf2
	bge	a0,zero,.L1129
	li	a5,32
	li	a4,3
	li	a2,2
	li	a3,40
	li	t5,35
	li	t4,28
	li	t3,-2
	li	t1,4
	li	a7,6
	li	a6,-1
	li	a0,10
	li	a1,1
	sw	zero,220(s1)
	sw	zero,224(s1)
	sw	zero,244(s1)
	sw	zero,248(s1)
	sw	t5,172(s1)
	sw	a4,228(s1)
	sw	a4,232(s1)
	sw	a4,256(s1)
	sw	a4,264(s1)
	sw	a2,252(s1)
	sw	a2,308(s1)
	sw	a3,268(s1)
	sw	a3,280(s1)
	sw	a5,272(s1)
	sw	a5,316(s1)
	sw	a5,328(s1)
	sw	a5,332(s1)
	sw	a5,364(s1)
	sw	t4,276(s1)
	sw	t3,300(s1)
	sw	t1,304(s1)
	sw	a7,312(s1)
	sw	a6,320(s1)
	sw	a0,324(s1)
	sw	a1,360(s1)
	li	s1,0
	j	.L703
.L726:
	lw	a5,4(s3)
	ble	a5,zero,.L1187
.L922:
	lw	s1,8(s3)
	beq	s1,zero,.L924
	li	a5,16384
	sw	s5,84(sp)
	add	a5,s2,a5
	lw	a4,-440(a5)
	lw	a5,12(s3)
	li	a3,1
	srli	a4,a4,5
	ble	a5,a3,.L925
	li	s1,0
	bleu	a5,a4,.L926
.L925:
	li	a3,2
	bge	a5,a3,.L927
	mv	a5,a3
.L927:
	bltu	a5,a4,.L928
	mv	a5,a4
.L928:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sw	a5,12(s3)
	li	a4,5
	bleu	a3,a4,.L929
	li	s1,-1
.L926:
	li	a5,16384
	add	a5,s2,a5
	lw	a4,-436(a5)
	lw	a5,16(s3)
	li	a3,1
	srli	a4,a4,5
	ble	a5,a3,.L931
	bleu	a5,a4,.L932
.L931:
	li	a3,2
	bge	a5,a3,.L933
	mv	a5,a3
.L933:
	bltu	a5,a4,.L934
	mv	a5,a4
.L934:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sw	a5,16(s3)
	li	a4,5
	bleu	a3,a4,.L935
	li	s1,-1
.L932:
	lw	a4,32(s3)
	li	a5,511
	bleu	a4,a5,.L938
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,20
	sw	a5,32(s3)
	li	a4,5
	bleu	a3,a4,.L1188
.L938:
	lw	a4,36(s3)
	li	a5,255
	bleu	a4,a5,.L941
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,10
	sw	a5,36(s3)
	li	a4,5
	bleu	a3,a4,.L1189
.L941:
	lw	s5,44(s3)
	mv	a1,zero
	mv	a0,s5
	call	__ltsf2
	blt	a0,zero,.L943
	lw	a1,.LC11
	mv	a0,s5
	call	__gtsf2
	ble	a0,zero,.L944
.L943:
	lw	a3,.LC153
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	sw	a3,44(s3)
	bleu	a4,a5,.L1190
.L944:
	lw	s5,48(s3)
	mv	a1,zero
	mv	a0,s5
	call	__ltsf2
	blt	a0,zero,.L946
	lw	a1,.LC11
	mv	a0,s5
	call	__gtsf2
	ble	a0,zero,.L947
.L946:
	lw	a3,.LC67
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	sw	a3,48(s3)
	bleu	a4,a5,.L1191
.L947:
	lw	s5,52(s3)
	mv	a1,zero
	mv	a0,s5
	call	__ltsf2
	blt	a0,zero,.L949
	lw	a1,.LC11
	mv	a0,s5
	call	__gtsf2
	ble	a0,zero,.L950
.L949:
	lw	a3,.LC110
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	sw	a3,52(s3)
	bleu	a4,a5,.L1192
.L950:
	lw	a4,40(s3)
	li	a5,15
	bleu	a4,a5,.L953
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	zero,40(s3)
	li	a5,5
	bleu	a4,a5,.L1193
.L953:
	lw	a5,24(s3)
	beq	a5,zero,.L955
	li	a5,20480
	add	a5,s4,a5
	lw	a5,-1740(a5)
	beq	a5,zero,.L1161
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	sw	zero,24(s3)
	li	a5,5
	bleu	a4,a5,.L1194
.L955:
	lw	a5,20(s3)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	beq	a5,zero,.L957
.L1161:
	lw	s5,84(sp)
.L924:
	li	a0,24576
	addi	a0,a0,-1064
	mv	a1,s3
	add	a0,s2,a0
	li	a2,56
	call	memcpy
	j	.L703
.L727:
	li	a0,16384
	addi	a0,a0,1504
	add	a0,s2,a0
	li	a2,20
	mv	a1,s3
	call	memcpy
	li	s1,16384
	add	a5,s2,s1
	lw	a4,1504(a5)
	bne	a4,zero,.L874
	lw	a4,152(s2)
	sw	a4,1504(a5)
.L874:
	li	a5,16384
	add	a5,s2,a5
	lw	a4,1508(a5)
	bne	a4,zero,.L875
	li	a4,20
	sw	a4,1508(a5)
.L876:
	li	a5,16384
	add	a5,s2,a5
	lw	a4,1512(a5)
	ble	a4,zero,.L1195
	li	a3,20
	ble	a4,a3,.L878
	li	a4,10
	sw	a4,1512(a5)
.L878:
	li	a5,16384
	add	a5,s2,a5
	lw	a4,1520(a5)
	li	a2,49
	lw	a3,1516(a5)
	addi	a1,a4,-1
	bleu	a1,a2,.L879
	li	a4,10
	sw	a4,1520(a5)
	ble	a3,zero,.L880
.L881:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-39
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a3,8(s3)
	lw	a2,4(s3)
	lw	a1,0(s3)
	lla	a0,.LC115
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L703
.L715:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	s3,zero,.L1196
	li	a4,2
	bgtu	a5,a4,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,133
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lla	a0,.LC142
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	li	s1,0
	j	.L703
.L725:
	li	s1,16384
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	add	s1,s4,s1
	lw	a0,2044(s1)
	li	a5,20480
	add	a5,s4,a5
	lw	s5,-2012(a5)
	beq	a0,zero,.L1197
	lw	s7,1924(a0)
	lw	s6,1928(a0)
.L1001:
	li	a2,1372
	addi	a0,a0,956
	mv	a1,s3
	li	s1,16384
	call	memcpy
	add	s1,s4,s1
	lw	a4,2044(s1)
	lw	a2,1308(s1)
	li	a3,19
	lw	a5,1924(a4)
	beq	a2,a3,.L1198
	li	a3,200
	bleu	a5,a3,.L1006
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,5
	bleu	a2,a3,.L1199
.L1007:
	li	a5,16384
	sw	s7,1924(a4)
	add	a5,s4,a5
	lw	a4,2044(a5)
.L1006:
	lw	a5,1928(a4)
	li	a3,200
	bleu	a5,a3,.L1004
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,5
	bleu	a2,a3,.L1200
	sw	s6,1928(a4)
.L1004:
	beq	s5,zero,.L1009
	lw	a5,120(s5)
	beq	a5,zero,.L1201
.L1010:
	li	s1,16384
	add	s1,s4,s1
	lw	a5,2044(s1)
	li	a1,16384
	addi	a1,a1,1308
	sw	a5,1580(s5)
	mv	a0,s5
	mv	a2,s3
	add	a1,s4,a1
	call	IspSetGdcConfig
	lw	a5,2044(s1)
	li	a3,4096
	li	a4,1
	add	a5,a5,a3
	sw	a4,-1124(a5)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	li	s1,0
	j	.L703
.L728:
	lw	a5,0(s3)
	li	a4,24576
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	add	a4,s2,a4
	sw	a5,-1228(a4)
	li	a4,3
	bgtu	a3,a4,.L787
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,8192
	addi	a4,a4,-67
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC114
	call	_printk
	li	s1,0
	j	.L703
.L1186:
	li	a4,20480
	add	a4,s4,a4
	lbu	a3,-720(a4)
	beq	a3,a5,.L1202
	lbu	a4,-1633(a4)
	bne	a4,a5,.L990
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L1203
.L993:
	li	a5,20480
	add	a5,s4,a5
	sb	zero,-1624(a5)
	sb	zero,-1633(a5)
	j	.L990
.L1184:
	li	a4,20480
	add	a4,s4,a4
	lbu	a3,-720(a4)
	beq	a3,a5,.L1204
	lbu	a4,-1633(a4)
	bne	a4,a5,.L985
	li	a5,5
	bleu	s1,a5,.L1205
.L988:
	li	a5,20480
	add	a5,s4,a5
	sb	zero,-1624(a5)
	sb	zero,-1633(a5)
	j	.L985
.L729:
	lw	a4,0(s3)
	li	a5,16384
	add	a5,s2,a5
	sw	a4,-508(a5)
	li	s1,0
	j	.L703
.L739:
	li	a5,24576
	add	a5,s2,a5
	lw	a4,-1224(a5)
	lw	a5,0(s3)
	bne	a4,zero,.L1206
	beq	a5,zero,.L846
	li	a4,16384
	add	a4,s2,a4
	lw	a3,1292(a4)
	addi	a3,a3,-12
	sw	a3,1292(a4)
.L846:
	li	a4,24576
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	add	a4,s2,a4
	sw	a5,-1224(a4)
	li	a4,3
	bgtu	a3,a4,.L787
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,8192
	addi	a4,a4,-87
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC106
	call	_printk
	li	s1,0
	j	.L703
.L740:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,4
	bgtu	a4,a5,.L789
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,16(a5)
	li	a4,8192
	addi	a4,a4,-74
	li	a5,1288
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC113
	call	_printk
	li	s1,-1
	j	.L703
.L741:
	li	a0,40960
	addi	a0,a0,-1944
	mv	a1,s3
	add	a0,s2,a0
	li	a2,280
	call	memcpy
	li	s1,0
	j	.L703
.L731:
	beq	s3,zero,.L920
	li	a0,28672
	addi	a0,a0,-224
	mv	a1,s3
	add	a0,s2,a0
	li	a2,360
	call	memcpy
	li	s1,0
	j	.L703
.L732:
	beq	s3,zero,.L904
	lw	a4,0(s3)
	li	a5,24576
	add	a5,s2,a5
	sw	a4,-720(a5)
	lw	a3,4(s3)
	sw	a3,-716(a5)
	beq	a4,zero,.L787
	li	a5,20
	ble	a3,a5,.L787
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1207
.L905:
	li	a5,24576
	add	a5,s2,a5
	li	a4,20
	sw	a4,-716(a5)
	li	s1,-1
	j	.L703
.L733:
	beq	s3,zero,.L898
	li	a0,24576
	addi	a0,a0,-864
	li	a2,138
	mv	a1,s3
	add	a0,s2,a0
	call	memcpy
	li	s1,24576
	add	a5,s2,s1
	lbu	a4,-760(a5)
	li	a3,10
	mv	a2,a4
	bleu	a4,a3,.L899
	mv	a2,a3
.L899:
	li	a3,24576
	sb	a2,-760(a5)
	add	a3,s2,a3
	lbu	a4,-766(a3)
	mv	a5,a4
	bne	a4,zero,.L900
	li	a5,1
.L900:
	andi	a2,a5,0xff
	li	a4,16
	bleu	a2,a4,.L901
	mv	a5,a4
.L901:
	li	a4,24576
	sb	a5,-766(a3)
	add	a4,s2,a4
	lbu	a3,-765(a4)
	mv	a5,a3
	bne	a3,zero,.L902
	li	a5,1
.L902:
	andi	a2,a5,0xff
	li	a3,16
	bleu	a2,a3,.L903
	mv	a5,a3
.L903:
	sb	a5,-765(a4)
	li	s1,0
	j	.L703
.L734:
	lw	a4,0(s3)
	li	a5,24576
	add	a5,s2,a5
	sw	a4,-1200(a5)
	li	s1,0
	j	.L703
.L742:
	lw	a4,0(s3)
	li	a5,20480
	add	a5,s2,a5
	sw	a4,-1904(a5)
	li	s1,0
	j	.L703
.L735:
	beq	s3,zero,.L897
	li	a0,36864
	addi	a0,a0,608
	li	a2,1292
	mv	a1,s3
	add	a0,s2,a0
	call	memcpy
	li	s1,36864
	addi	a1,s1,1752
	addi	a0,s1,1616
	li	a2,136
	add	a1,s2,a1
	add	a0,s2,a0
	call	memcpy
	li	a0,32768
	addi	a0,a0,992
	add	a0,s2,a0
	call	clipVbrOptParamRange
	lw	a0,12(s3)
	add	s1,s2,s1
	call	__floatunsisf
	lw	a1,.LC19
	call	__mulsf3
	lw	a1,.LC19
	call	__mulsf3
	sw	a0,-392(s1)
	li	s1,0
	j	.L703
.L736:
	li	s4,40960
	addi	s4,s4,-1584
	add	s4,s2,s4
	mv	a0,s4
	sw	s6,80(sp)
	sw	s7,76(sp)
	call	mutex_lock
	lw	s7,0(s3)
	li	s6,40960
	bne	s7,zero,.L959
	add	s6,s2,s6
	sw	zero,-1600(s6)
.L960:
	mv	a0,s4
	call	mutex_unlock
	lw	s6,80(sp)
	lw	s7,76(sp)
	li	s1,0
	j	.L703
.L737:
	lw	a5,0(s3)
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,3
	sw	a5,836(s2)
	bgtu	a3,a4,.L787
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,8192
	addi	a4,a4,-317
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC87
	call	_printk
	li	s1,0
	j	.L703
.L738:
	mv	a1,s3
	li	a2,20
	addi	a0,s2,88
	sw	s6,80(sp)
	sw	s5,84(sp)
	call	memcpy
	lw	a3,92(s2)
	lw	a4,96(s2)
	lw	s6,88(s2)
	addi	a3,a3,15
	addi	a4,a4,15
	li	a5,2
	andi	s3,a3,-16
	andi	s4,a4,-16
	bgtu	s6,a5,.L1208
	li	a5,16384
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	li	a4,1
	add	a5,s2,a5
	li	a3,24576
	sw	a4,1448(a5)
	add	a3,s2,a3
	sw	a4,-1232(a3)
	sb	a4,1252(a5)
	lw	s5,104(s2)
	mv	a3,a4
	slli	s1,s5,1
	sw	s1,864(s2)
	sw	a4,-536(a5)
	bne	s6,a4,.L850
	li	a3,10
.L850:
	li	a5,16384
	li	a4,10
	add	a5,s2,a5
	sw	a4,1516(a5)
	sw	a4,1520(a5)
	sw	a3,1512(a5)
	lw	s8,100(s2)
	mv	a0,s8
	call	__floatsisf
	lw	a1,.LC19
	call	__mulsf3
	lw	a1,.LC19
	call	__mulsf3
	call	__extendsfdf2
	lla	a5,.LC107
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	lla	a5,.LC108
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	lla	a5,.LC109
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__truncdfsf2
	lw	s7,.LC110
	mv	s9,a0
	mv	a1,s7
	call	__ltsf2
	blt	a0,zero,.L852
	mv	s7,s9
.L852:
	mv	a0,s7
	call	__fixsfsi
	li	a5,24576
	add	a5,s2,a5
	li	a3,45
	li	a4,1998848
	sw	a0,-1076(a5)
	sw	a0,-1084(a5)
	sw	a3,-1088(a5)
	sw	a3,-1080(a5)
	addi	a5,a4,1152
	li	a4,37
	ble	s8,a5,.L854
	li	a4,30
.L854:
	li	a3,24576
	addi	a5,s6,-1
	add	a3,s2,a3
	snez	a5,a5
	li	a1,2
	li	a2,1
	sw	a4,-1072(a3)
	sw	zero,-892(a3)
	sw	a5,-1068(a3)
	sw	a1,-876(a3)
	sw	a2,-872(a3)
	mv	a3,zero
	beq	s6,zero,.L855
	lw	a3,.LC65
.L855:
	div	a0,s1,s5
	li	a4,24576
	add	a4,s2,a4
	li	a5,4096
	sw	a3,-868(a4)
	addi	a5,a5,-257
	mul	a0,a0,s8
	bgt	s3,a5,.L856
	li	a5,4096
	addi	a5,a5,-1537
	bgt	s3,a5,.L1028
	li	a5,4096
	addi	a5,a5,-1793
	bgt	s3,a5,.L1029
	li	a5,1919
	ble	s3,a5,.L1209
	li	s1,3
.L857:
	li	a5,5001216
	addi	a5,a5,-1217
	ble	s8,a5,.L1018
	slli	s1,s1,4
	lla	s5,.LANCHOR0
	add	s5,s5,s1
	call	__floatunsisf
	lw	a1,408(s5)
	call	__mulsf3
	call	__fixunssfsi
	mv	s1,a0
	call	__floatunsisf
	lw	a1,488(s5)
	call	__mulsf3
	call	__fixunssfsi
.L1019:
	li	a3,274878464
	addi	a3,a3,-557
	mulh	a3,s3,a3
	srai	s3,s3,31
	srai	a3,a3,6
	sub	a3,a3,s3
	andi	a3,a3,0xff
.L860:
	li	a5,16384
	addi	a5,a5,-385
	li	a4,16
	bgt	s4,a5,.L861
	li	a5,999
	li	a4,1
	ble	s4,a5,.L861
	li	a4,274878464
	addi	a4,a4,-557
	mulh	a4,s4,a4
	srai	s4,s4,31
	srai	a4,a4,6
	sub	a4,a4,s4
	andi	a4,a4,0xff
.L861:
	li	a5,1
	beq	s6,a5,.L1037
	lw	a1,.LC67
	li	a6,3
.L862:
	li	a5,24576
	add	a5,s2,a5
	li	a2,36864
	sb	a3,-766(a5)
	sb	a4,-765(a5)
	sw	s1,-888(a5)
	sw	a0,-884(a5)
	sh	zero,-750(a5)
	sb	zero,-763(a5)
	sh	zero,-762(a5)
	sb	zero,-760(a5)
	add	a4,s2,a2
	li	a3,16384
	sw	zero,1476(a4)
	add	a3,s2,a3
	li	a4,28672
	sw	a6,1444(a3)
	add	a4,s2,a4
	sw	a1,416(a4)
	li	a4,3
	sw	a4,-1128(a5)
	lw	s7,76(sp)
	lw	s8,72(sp)
	lw	s9,68(sp)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
.L863:
	mv	a0,s2
	call	VbrCtxParamInit
	li	a5,16384
	add	a5,s2,a5
	lw	a5,1448(a5)
	li	a4,2
	addi	a3,a5,-1
	bleu	a3,a4,.L868
	addi	a5,a5,-5
	li	a4,1
	bleu	a5,a4,.L868
	li	a5,40960
	add	a5,s2,a5
	lw	a5,-2040(a5)
	bne	a5,zero,.L870
	li	s1,32768
	addi	s1,s1,992
	add	s1,s2,s1
	mv	a0,s1
	call	SetAdaptQpLitDefaultParam
	mv	a0,s1
	call	SetCbrDefalutAdvanceParam
.L872:
	lw	a4,0(s5)
	li	a5,3
	bleu	a4,a5,.L1210
	lw	s5,84(sp)
	lw	s6,80(sp)
	li	s1,0
	j	.L703
.L778:
	li	a5,1025
	bne	a1,a5,.L708
	lw	a5,0(a2)
	li	s1,20480
	add	s1,a0,s1
	sw	a5,-1804(s1)
	lw	a6,864(a0)
	bltu	a5,a6,.L835
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	zero,-1804(s1)
	li	a5,5
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	li	a5,0
	addi	a4,a4,-196
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC97
	call	_printk
	lw	a5,-1804(s1)
.L835:
	beq	a5,zero,.L787
	li	a5,20480
	add	a5,s2,a5
	sb	zero,-2040(a5)
	li	s1,0
	j	.L703
.L1163:
	li	a5,518
	bne	a1,a5,.L708
	lw	a5,0(a2)
	li	s1,0
	sw	a5,160(a0)
	j	.L703
.L704:
	sw	s5,84(sp)
	lw	a5,0(a2)
	li	a4,20480
	add	a4,a0,a4
	sw	a5,-1784(a4)
	li	a6,16
	bleu	a5,a6,.L1024
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s5)
	li	a4,6
	bgtu	a3,a4,.L1141
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,8192
	addi	a4,a4,-182
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC98
	call	_printk
	li	s1,-1
	j	.L836
.L784:
	li	a0,20480
	addi	a0,a0,-1800
	mv	a1,a2
	add	a0,s2,a0
	li	a2,16
	call	memcpy
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s3)
	li	s1,3
	li	s4,20480
	bleu	a5,s1,.L1211
.L840:
	li	a5,20480
	add	a5,s2,a5
	lw	a4,-1792(a5)
	bne	a4,zero,.L842
	li	a4,1000
	sw	a4,-1792(a5)
.L842:
	li	a5,20480
	add	a5,s2,a5
	lw	a4,-1788(a5)
	bne	a4,zero,.L843
	li	a4,1000
	sw	a4,-1788(a5)
.L843:
	li	a5,20480
	add	a5,s2,a5
	lbu	a5,-1800(a5)
	beq	a5,zero,.L787
	li	a0,20480
	addi	a0,a0,1652
	add	a0,s2,a0
	call	procInfo_initMem
	li	s1,0
	j	.L703
.L815:
	li	a5,6
	bgtu	a2,a5,.L1141
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a6,0(s3)
	li	a4,8192
	mv	a5,a3
	addi	a4,a4,-356
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC83
	call	_printk
	li	s1,-1
	j	.L820
.L868:
	li	a5,40960
	add	a5,s2,a5
	li	a4,1
	sw	a4,-2040(a5)
.L870:
	li	a0,32768
	addi	a0,a0,992
	add	a0,s2,a0
	call	VbrOptSetDefault
	j	.L872
.L879:
	ble	a3,zero,.L880
	li	a5,20
	ble	a4,a5,.L881
.L880:
	li	a5,16384
	add	a5,s2,a5
	li	a4,10
	sw	a4,1516(a5)
	j	.L881
.L1194:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,229
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC161
	call	_printk
	lw	a5,20(s3)
	bne	a5,zero,.L1161
	lw	a5,24(s3)
	bne	a5,zero,.L1161
.L957:
	li	a5,20480
	add	a5,s4,a5
	lw	a4,-1740(a5)
	lw	a5,0(s5)
	beq	a4,zero,.L958
	li	a4,1
	sw	a4,20(s3)
	li	a4,5
	bgtu	a5,a4,.L1161
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,234
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC162
	call	_printk
	lw	s5,84(sp)
	j	.L924
.L875:
	li	a3,31
	bleu	a4,a3,.L876
	sw	a3,1508(a5)
	j	.L876
.L1024:
	li	s1,0
	lla	s5,CDC_GLOBAL_LOG_LEVEL
.L836:
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L1212
.L1142:
	lw	s5,84(sp)
	j	.L703
.L1208:
	addi	a5,s6,-3
	li	a4,3
	bgtu	a5,a4,.L1213
	li	a4,16384
	add	a4,s2,a4
	li	a5,24576
	sw	zero,1448(a4)
	add	a5,s2,a5
	sw	zero,-1232(a5)
	sb	zero,1252(a4)
	lw	a2,104(s2)
	li	a3,36864
	add	a3,s2,a3
	sw	a2,864(s2)
	sb	zero,1328(a3)
	li	a3,4
	sw	a3,-536(a4)
	li	a4,45
	li	a3,35
	sw	a3,-1072(a5)
	sw	a4,-1088(a5)
	sw	a4,-1080(a5)
	sw	zero,-1068(a5)
	lw	a5,100(s2)
	li	a3,3145728
	li	a4,36
	blt	a5,a3,.L864
	li	a4,5242880
	slt	a5,a5,a4
	neg	a5,a5
	andi	a4,a5,5
	addi	a4,a4,25
.L864:
	li	a5,24576
	add	a5,s2,a5
	sw	a4,-1084(a5)
	sw	a4,-1076(a5)
	li	a1,2
	mv	a4,zero
	li	a2,1
	li	a3,16384
	sw	a4,-868(a5)
	sw	zero,-892(a5)
	sw	a1,-876(a5)
	sw	a2,-872(a5)
	add	a5,s2,a3
	lw	a4,-440(a5)
	li	a5,4096
	addi	a5,a5,-257
	bgtu	a4,a5,.L1040
	li	a5,4096
	addi	a5,a5,-1537
	bgtu	a4,a5,.L1041
	li	a5,4096
	addi	a5,a5,-1793
	bgtu	a4,a5,.L1042
	li	a5,1919
	bgtu	a4,a5,.L1043
	li	a2,1228800
	li	a4,409600
.L865:
	li	a5,24576
	add	a5,s2,a5
	li	a1,256
	li	a3,16384
	sw	a4,-884(a5)
	sw	a2,-888(a5)
	sb	zero,-1008(a5)
	sh	zero,-1006(a5)
	sb	zero,-763(a5)
	sh	zero,-762(a5)
	sh	a1,-916(a5)
	addi	a4,a3,-385
	li	a5,16
	bgt	s3,a4,.L866
	li	a4,999
	li	a5,1
	ble	s3,a4,.L866
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,s3,a5
	srai	a3,s3,31
	srai	a5,a5,6
	sub	a5,a5,a3
	andi	a5,a5,0xff
.L866:
	li	a3,24576
	add	a3,s2,a3
	li	a4,16384
	sb	a5,-766(a3)
	addi	a4,a4,-385
	li	a5,16
	bgt	s4,a4,.L867
	li	a4,999
	li	a5,1
	ble	s4,a4,.L867
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,s4,a5
	srai	a4,s4,31
	srai	a5,a5,6
	sub	a5,a5,a4
	andi	a5,a5,0xff
.L867:
	li	a4,24576
	add	a4,s2,a4
	li	a2,1
	li	a3,36864
	sb	a5,-765(a4)
	sw	a2,-1128(a4)
	add	a5,s2,a3
	li	a4,2
	sw	a4,1476(a5)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	j	.L863
.L911:
	lbu	s1,0(s3)
	beq	s1,zero,.L913
	li	a3,40960
	add	a3,a0,a3
	lw	a3,-1644(a3)
	bne	a3,zero,.L917
	lw	a2,-624(a4)
	lw	a4,-620(a4)
	li	a3,1
	addi	a2,a2,31
	addi	a4,a4,127
	andi	a2,a2,-32
	andi	a4,a4,-128
	mul	a2,a2,a4
	bleu	a2,a3,.L1214
	addi	a5,a5,-4
	li	a4,3
	bleu	a5,a4,.L918
	srli	a2,a2,1
.L918:
	li	a0,40960
	addi	a0,a0,-1664
	add	a0,s2,a0
	lla	a7,.LC145
	li	a6,0
	li	a5,0
	li	a4,0
	li	a3,0
	addi	a1,s2,116
	li	s3,40960
	call	PallocOneIonBuf
	beq	a0,zero,.L919
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L913
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,154
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC146
	call	_printk
	j	.L913
.L1011:
	mv	a0,a4
	mv	a2,s3
	li	a1,16
	sw	s5,84(sp)
	sw	s6,80(sp)
	call	EIS_Cal_HMat
	lw	a5,-1436(s7)
	lw	a4,-1468(s7)
	li	a2,0
	addi	a5,a5,660
	lw	a4,0(a4)
	slli	a5,a5,2
	add	a5,s1,a5
	lw	s6,8(a5)
	lw	a3,260(a4)
	li	a1,0
	mv	a0,s6
	call	GDC_InitLUT
	li	a0,4096
	addi	a0,a0,-1424
	add	a0,s1,a0
	call	down
	lw	a5,1580(s1)
	add	a2,s6,s8
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	add	a5,a5,s8
	lw	a4,-1116(a5)
	li	a1,8192
	lw	a3,0(s5)
	addi	a4,a4,1
	sw	a4,-1116(a5)
	lw	a5,1580(s1)
	add	s6,s6,a1
	li	a4,2
	add	a5,a5,s8
	lw	a5,-1116(a5)
	sw	a5,-1116(a2)
	lw	a5,1620(s3)
	sw	a5,-1968(s6)
	bleu	a3,a4,.L1215
.L1012:
	li	s3,4096
	add	s3,s1,s3
	lw	a4,-1436(s3)
	li	a5,1431654400
	addi	a5,a5,1366
	addi	a4,a4,1
	mulh	a5,a4,a5
	srai	a3,a4,31
	li	a0,4096
	addi	a0,a0,-1408
	add	a0,s1,a0
	sub	a5,a5,a3
	slli	a3,a5,1
	add	a5,a3,a5
	sub	a4,a4,a5
	sw	a4,-1436(s3)
	call	up
	lw	a5,-1468(s3)
	lw	a5,0(a5)
	lw	s1,100(a5)
	call	ktime_get
	lw	a4,0(s5)
	li	a5,2
	mv	s5,a0
	mv	s3,a1
	bleu	a4,a5,.L1216
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	j	.L703
.L803:
	li	a5,1000
	mul	a5,s3,a5
	li	a4,24576
	add	a4,a0,a4
	sw	a5,-1148(a4)
	lw	a4,172(a0)
	bgt	a4,zero,.L806
	sw	a5,172(a0)
.L806:
	li	s1,0
	lla	s5,CDC_GLOBAL_LOG_LEVEL
.L804:
	lw	a4,0(s5)
	li	a5,2
	bgtu	a4,a5,.L1142
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-412
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	mv	a1,s3
	lla	a0,.LC77
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s5,84(sp)
	j	.L703
.L1206:
	bne	a5,zero,.L846
	li	a4,16384
	add	a4,s2,a4
	lw	a3,1292(a4)
	addi	a3,a3,12
	sw	a3,1292(a4)
	j	.L846
.L799:
	li	a5,24576
	add	a5,a0,a5
	mv	s1,a1
	sw	s3,-1152(a5)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
.L800:
	lw	a4,0(s5)
	li	a5,2
	bgtu	a4,a5,.L1142
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-445
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	mv	a1,s3
	lla	a0,.LC74
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s5,84(sp)
	j	.L703
.L824:
	lw	a3,-888(a4)
	li	a5,16777216
	bgeu	a3,a5,.L827
	lw	a4,-884(a4)
	bltu	a4,a5,.L828
.L827:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1217
.L830:
	li	a4,24576
	add	a4,s2,a4
	lw	a3,-888(a4)
	li	a5,16777216
	bltu	a3,a5,.L831
	addi	a3,a5,-1
.L831:
	li	a5,24576
	sw	a3,-888(a4)
	add	a5,s2,a5
	lw	a4,-884(a5)
	li	a3,16777216
	bltu	a4,a3,.L832
	addi	a4,a3,-1
.L832:
	sw	a4,-884(a5)
	li	s1,-1
	j	.L703
.L959:
	sw	s5,84(sp)
	li	a6,7
	lw	s1,4(s3)
	bgtu	s7,a6,.L961
	add	s6,s2,s6
	lw	a5,-1600(s6)
	lw	s6,-1596(s6)
	bleu	s7,a5,.L963
	sw	s8,72(sp)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
.L962:
	beq	s6,zero,.L966
	mv	a0,s6
	call	kfree
	li	a5,40960
	add	a5,s2,a5
	sw	zero,-1596(a5)
	lw	s7,0(s3)
.L966:
	li	a1,4096
	slli	a0,s7,4
	addi	a1,a1,-576
	call	__kmalloc
	li	a5,40960
	add	s8,s2,a5
	sw	a0,-1596(s8)
	lw	s5,0(s5)
	mv	s6,a0
	beq	a0,zero,.L1218
	lw	s7,0(s3)
	li	a1,0
	slli	a2,s7,4
	call	memset
	li	a5,2
	bleu	s5,a5,.L1219
	lw	s8,72(sp)
.L965:
	bne	s7,zero,.L963
	li	a5,40960
	add	a5,s2,a5
	sw	zero,-1600(a5)
	j	.L973
.L920:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,175
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC147
	call	_printk
	li	s1,0
	j	.L703
.L883:
	li	a5,5
	bleu	s4,a5,.L1220
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L961:
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	li	a5,5
	bleu	a4,a5,.L964
	add	s6,s2,s6
	lw	a5,-1600(s6)
	lw	s6,-1596(s6)
	bgtu	s7,a5,.L1156
.L963:
	mv	a5,s1
	li	a2,0
	li	a1,0
	li	a0,0
.L971:
	lw	a4,0(a5)
	beq	a4,zero,.L970
	lw	a3,8(a5)
	beq	a3,zero,.L970
	slli	a4,a1,4
	add	a4,s6,a4
	sw	a3,4(a4)
	sw	a3,8(a4)
	lw	a6,12(a5)
	add	a0,a0,a3
	addi	a1,a1,1
	sw	a6,12(a4)
.L970:
	lw	a4,0(s3)
	addi	a2,a2,1
	addi	a5,a5,16
	bgtu	a4,a2,.L971
	li	s5,40960
	add	s5,s2,s5
	lw	a5,-1592(s5)
	sw	a1,-1600(s5)
	bgeu	a5,a0,.L973
	lw	a5,-1588(s5)
	sw	a0,-1592(s5)
	beq	a5,zero,.L975
	mv	a0,a5
	call	kfree
	lw	a0,-1592(s5)
	sw	zero,-1588(s5)
.L975:
	li	a1,4096
	addi	a1,a1,-576
	li	s5,40960
	call	__kmalloc
	add	s5,s2,s5
	sw	a0,-1588(s5)
	lw	s7,CDC_GLOBAL_LOG_LEVEL
	beq	a0,zero,.L1221
	lw	a2,-1592(s5)
	li	a1,0
	call	memset
	li	a5,2
	bleu	s7,a5,.L1222
.L973:
	lw	a4,0(s3)
	li	s5,40960
	add	s5,s2,s5
	li	s7,0
	li	s2,0
	bne	a4,zero,.L982
	j	.L1162
.L1223:
	lw	a5,-1588(s5)
	sw	a5,0(s6)
	lw	a0,0(a4)
.L981:
	lw	a2,8(a4)
	lw	a1,0(s1)
	addi	s7,s7,1
	call	memcpy
	lw	a4,0(s3)
.L979:
	addi	s2,s2,1
	addi	s1,s1,16
	bleu	a4,s2,.L1162
.L982:
	lw	a5,0(s1)
	beq	a5,zero,.L979
	lw	a5,8(s1)
	beq	a5,zero,.L979
	slli	a5,s7,4
	add	a4,s6,a5
	beq	s7,zero,.L1223
	add	a5,s6,a5
	lw	a0,-16(a5)
	lw	a5,-8(a5)
	add	a0,a0,a5
	sw	a0,0(a4)
	j	.L981
.L1162:
	lw	s5,84(sp)
	j	.L960
.L989:
	li	a5,6
	bleu	s1,a5,.L1224
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L1195:
	li	a4,5
	sw	a4,1512(a5)
	j	.L878
.L1187:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,1
	sw	a5,4(s3)
	li	a5,3
	bgtu	a4,a5,.L922
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,8192
	addi	a4,a4,190
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC148
	call	_printk
	j	.L922
.L1172:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-551
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC69
	call	_printk
	li	s1,0
	j	.L703
.L1198:
	li	a3,100
	beq	a5,a3,.L1225
.L1003:
	li	a3,100
	li	a5,16384
	sw	a3,1924(a4)
	add	a5,s4,a5
	lw	a2,2044(a5)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	sw	a3,1928(a2)
	bgtu	a4,a5,.L1004
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,495
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC176
	call	_printk
	j	.L1004
.L844:
	lbu	a4,0(s3)
	li	a5,2
	sb	a4,840(s2)
	lbu	a4,1(s3)
	sb	a4,841(s2)
	bgtu	a3,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-136
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a2,841(s2)
	lbu	a1,840(s2)
	lla	a0,.LC102
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L703
.L1213:
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	li	a5,5
	bgtu	a4,a5,.L863
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	mv	a5,s6
	addi	a4,a4,-1484
	lla	a3,.LANCHOR0+556
	lla	a2,.LC12
	lla	a0,.LC111
	call	_printk
	j	.L863
.L792:
	li	a3,5
	beq	a4,a3,.L1226
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-537
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC70
	call	_printk
	li	s1,0
	j	.L703
.L1129:
	lw	a1,.LC173
	mv	a0,s2
	call	__ltsf2
	bge	a0,zero,.L1130
	li	a5,32
	li	a1,1
	li	a2,2
	li	a3,3
	li	a0,40
	li	t6,35
	li	t5,28
	li	t4,-2
	li	t3,5
	li	t1,8
	li	a7,-1
	li	a6,12
	li	a4,20480
	sw	zero,220(s1)
	sw	zero,244(s1)
	sw	t6,172(s1)
	sw	a1,224(s1)
	sw	a1,248(s1)
	sw	a1,360(s1)
	sw	a2,228(s1)
	sw	a2,252(s1)
	sw	a2,308(s1)
	sw	a3,232(s1)
	sw	a3,256(s1)
	sw	a3,264(s1)
	sw	a0,268(s1)
	sw	a0,280(s1)
	sw	a5,272(s1)
	sw	a5,316(s1)
	sw	a5,328(s1)
	sw	a5,332(s1)
	sw	t5,276(s1)
	sw	t4,300(s1)
	sw	t3,304(s1)
	sw	t1,312(s1)
	sw	a7,320(s1)
	sw	a6,324(s1)
	add	a4,s4,a4
	sw	a5,-1120(a4)
	li	s1,0
	j	.L703
.L811:
	li	a4,270
	bne	a5,a4,.L812
	li	a5,3
	j	.L810
.L1009:
	li	a5,16384
	add	a5,s4,a5
	lw	a5,2044(a5)
	li	a3,4096
	li	a4,1
	add	a5,a5,a3
	sw	a4,-1124(a5)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	li	s1,0
	j	.L703
.L1145:
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L994:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L787
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,457
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC174
	call	_printk
	li	s1,0
	j	.L703
.L964:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	mv	a5,s7
	addi	a4,a4,260
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC164
	call	_printk
	add	s6,s2,s6
	lw	a5,-1600(s6)
	lw	s7,0(s3)
	lw	s6,-1596(s6)
	bgeu	a5,s7,.L965
.L1156:
	sw	s8,72(sp)
	j	.L962
.L1201:
	lw	a5,116(s2)
	sw	a5,120(s5)
	lw	a5,120(s2)
	sw	a5,124(s5)
	lw	a5,124(s2)
	sw	a5,128(s5)
	j	.L1010
.L1022:
	li	a5,2
	j	.L810
.L812:
	li	a5,5
	bleu	s1,a5,.L814
	mv	a0,s2
	call	H265RotSwapDims
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L1197:
	lw	a0,kmalloc_caches+52
	li	a2,8192
	li	a1,4096
	addi	a2,a2,-1964
	addi	a1,a1,-576
	call	kmalloc_trace
	sw	a0,2044(s1)
	li	s6,0
	li	s7,0
	j	.L1001
.L1169:
	li	a5,8
	beq	a2,a5,.L1227
	sw	zero,740(a4)
	li	s1,0
	j	.L703
.L856:
	li	a5,5001216
	addi	a5,a5,-1217
	li	s1,0
	ble	s8,a5,.L1018
	li	a5,3
.L859:
	slli	a3,s1,2
	add	a3,a3,a5
	slli	a3,a3,2
	lla	s5,.LANCHOR0
	add	s5,s5,a3
	call	__floatunsisf
	lw	a1,396(s5)
	call	__mulsf3
	call	__fixunssfsi
	mv	s1,a0
	call	__floatunsisf
	lw	a1,476(s5)
	call	__mulsf3
	call	__fixunssfsi
	li	a5,16384
	addi	a5,a5,-385
	li	a3,16
	bgt	s3,a5,.L860
.L1016:
	li	a5,999
	li	a3,1
	ble	s3,a5,.L860
	j	.L1019
.L1018:
	li	a4,1998848
	addi	a4,a4,1151
	li	a5,2
	bgt	s8,a4,.L859
	li	a5,598016
	addi	a5,a5,1983
	sgt	a5,s8,a5
	j	.L859
.L1040:
	li	a4,2183168
	addi	a4,a4,1365
	li	a2,6553600
	j	.L865
.L1170:
	bne	a2,a1,.L798
	li	a5,2
	sw	a5,740(a4)
	li	s1,0
	j	.L703
.L1130:
	li	a5,32
	li	a2,1
	li	a3,2
	li	a4,3
	li	a6,40
	li	a0,-1
	li	a1,10
	li	t3,34
	li	t1,28
	li	a7,5
	sw	zero,220(s1)
	sw	zero,244(s1)
	sw	t3,172(s1)
	sw	a5,176(s1)
	sw	a5,272(s1)
	sw	a5,316(s1)
	sw	a5,328(s1)
	sw	a5,332(s1)
	sw	a5,364(s1)
	sw	a2,224(s1)
	sw	a2,248(s1)
	sw	a2,360(s1)
	sw	a3,228(s1)
	sw	a3,252(s1)
	sw	a3,308(s1)
	sw	a4,232(s1)
	sw	a4,256(s1)
	sw	a4,264(s1)
	sw	a6,268(s1)
	sw	a6,280(s1)
	sw	t1,276(s1)
	sw	a0,300(s1)
	sw	a0,320(s1)
	sw	a7,304(s1)
	sw	a1,312(s1)
	sw	a1,324(s1)
	li	s1,0
	j	.L703
.L1146:
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L1202:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L1228
.L992:
	li	a5,20480
	add	a5,s4,a5
	sw	zero,-1348(a5)
	sw	zero,-884(a5)
	li	s1,0
	j	.L703
.L1225:
	lw	a3,1928(a4)
	bne	a3,a5,.L1003
	j	.L1004
.L1204:
	li	a5,5
	bleu	s1,a5,.L1229
.L987:
	li	a5,20480
	add	a5,s4,a5
	sw	zero,-1348(a5)
	sw	zero,-884(a5)
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L1226:
	li	a4,3
	sb	a4,1743(a5)
	li	s1,0
	j	.L703
.L1037:
	lw	a1,.LC66
	li	a6,0
	j	.L862
.L1028:
	li	s1,1
	j	.L857
.L1041:
	li	a4,954368
	addi	a4,a4,1365
	li	a2,2867200
	j	.L865
.L818:
	li	a4,6
	bgtu	a2,a4,.L1141
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a6,8(s3)
	li	a4,8192
	addi	a4,a4,-349
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC84
	call	_printk
	li	s1,-1
	j	.L820
.L958:
	li	a4,1
	sw	a4,24(s3)
	li	a4,5
	bgtu	a5,a4,.L1161
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,237
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC163
	call	_printk
	lw	s5,84(sp)
	j	.L924
.L1227:
	sw	a3,740(a4)
	j	.L797
.L1029:
	li	s1,2
	j	.L857
.L1042:
	li	a2,2359296
	li	a4,786432
	j	.L865
.L1214:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,5
	bgtu	a4,a5,.L917
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,147
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC144
	call	_printk
	j	.L917
.L898:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L789
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,58
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC130
	call	_printk
	li	s1,-1
	j	.L703
.L897:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L789
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,35
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC44
	call	_printk
	li	s1,-1
	j	.L703
.L1209:
	li	a5,5001216
	addi	a5,a5,-1217
	li	s1,4
	ble	s8,a5,.L1018
	call	__floatunsisf
	lw	a1,.LC181
	call	__mulsf3
	call	__fixunssfsi
	mv	s1,a0
	call	__floatunsisf
	lw	a1,.LC181
	call	__mulsf3
	call	__fixunssfsi
	j	.L1016
.L1043:
	li	a4,544768
	addi	a4,a4,1365
	li	a2,1638400
	j	.L865
.L999:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L789
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,472
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC175
	call	_printk
	li	s1,-1
	j	.L703
.L1171:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L789
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-557
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC68
	call	_printk
	li	s1,-1
	j	.L703
.L919:
	add	s3,s2,s3
	lw	a2,-1660(s3)
	lw	a0,-1644(s3)
	li	a1,128
	lw	s4,116(s2)
	call	memset
	lw	a2,-1656(s3)
	lw	a1,-1644(s3)
	li	a3,4
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a5,24(s2)
	li	a4,16384
	lw	a3,-1656(s3)
	add	a5,a5,a4
	lw	a4,712(a5)
	add	a4,a4,a3
	sw	a4,712(a5)
	j	.L917
.L1182:
	li	a4,6
	bgtu	a5,a4,.L789
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,97
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC135
	call	_printk
	li	s1,-1
	j	.L703
.L1180:
	li	a4,6
	bgtu	a5,a4,.L789
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,119
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC139
	call	_printk
	li	s1,-1
	j	.L703
.L1183:
	li	a4,6
	bgtu	a5,a4,.L789
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,86
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC133
	call	_printk
	li	s1,-1
	j	.L703
.L1181:
	li	a4,6
	bgtu	a5,a4,.L789
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,108
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC137
	call	_printk
	li	s1,-1
	j	.L703
.L904:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L789
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,77
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC132
	call	_printk
	li	s1,-1
	j	.L703
.L1176:
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	li	a4,6
	bleu	a3,a4,.L1230
.L833:
	li	a5,24576
	add	a5,s2,a5
	sw	zero,-892(a5)
	li	s1,-1
	j	.L703
.L1196:
	li	a4,6
	bgtu	a5,a4,.L789
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,130
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC141
	call	_printk
	li	s1,-1
	j	.L703
.L1175:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1231
.L826:
	li	a5,24576
	add	a5,s2,a5
	li	a4,3
	sw	a4,-872(a5)
	li	s1,-1
	j	.L703
.L1221:
	li	a5,6
	bleu	s7,a5,.L1232
.L977:
	mv	a0,s4
	call	mutex_unlock
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	li	s1,0
	j	.L703
.L821:
	li	a5,24576
	add	a5,s2,a5
	sw	a3,-1084(a5)
	lw	a3,0(s3)
	li	a4,16384
	add	a4,s2,a4
	sw	a3,-1088(a5)
	lw	a3,12(s3)
	li	s1,0
	sw	a3,-1076(a5)
	lw	a3,8(s3)
	sw	a3,-1080(a5)
	lw	a3,16(s3)
	sw	a3,-1072(a5)
	lw	a3,20(s3)
	sw	a3,-1068(a5)
	lw	a5,4(s3)
	sw	a5,1308(a4)
	lw	a5,12(s3)
	sw	a5,1312(a4)
	lw	a5,0(s3)
	sw	a5,1316(a4)
	lw	a5,8(s3)
	sw	a5,1320(a4)
.L820:
	lw	a4,0(s5)
	li	a5,3
	bgtu	a4,a5,.L1142
	li	a4,24576
	add	a4,s2,a4
	lw	a3,-1068(a4)
	lw	a7,-1088(a4)
	lw	a6,-1084(a4)
	lw	a5,-1072(a4)
	sw	a3,8(sp)
	lw	a3,-1080(a4)
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a1,12(a2)
	sw	a3,4(sp)
	lw	a3,-1076(a4)
	li	a4,8192
	addi	a4,a4,-326
	sw	a3,0(sp)
	lla	a2,.LC12
	lla	a3,.LANCHOR0+376
	lla	a0,.LC86
	call	_printk
	lw	s5,84(sp)
	j	.L703
.L1218:
	li	a5,6
	bleu	s5,a5,.L1233
.L968:
	mv	a0,s4
	call	mutex_unlock
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	li	s1,0
	j	.L703
.L1233:
	lw	a5,0(s3)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,8192
	slli	a5,a5,4
	addi	a4,a4,268
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC165
	call	_printk
	j	.L968
.L1167:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,3
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a2,-911(s1)
	lbu	a1,-910(s1)
	lla	a0,.LC123
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s3,.L1014
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,6
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a2,-909(s1)
	lbu	a1,-908(s1)
	lla	a0,.LC124
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s3,.L1014
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,8
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a2,-915(s1)
	lbu	a1,-916(s1)
	lla	a0,.LC125
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L1014
.L1203:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,357
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC168
	call	_printk
	j	.L993
.L1220:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,22
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC129
	call	_printk
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L1212:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-177
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	a5,20480
	add	a5,s2,a5
	lw	a1,-1784(a5)
	lla	a0,.LC99
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s5,84(sp)
	j	.L703
.L814:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-372
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC81
	call	_printk
	lw	s1,0(s5)
	j	.L813
.L1229:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,326
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC167
	call	_printk
	j	.L987
.L1179:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-309
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC88
	call	_printk
	j	.L823
.L1199:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,499
	mv	a6,s7
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC177
	call	_printk
	lw	a4,2044(s1)
	j	.L1007
.L1210:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a5,88(s2)
	li	a4,8192
	addi	a4,a4,-79
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC112
	call	_printk
	lw	s5,84(sp)
	lw	s6,80(sp)
	li	s1,0
	j	.L703
.L1185:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,339
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	a5,4096
	add	a5,s4,a5
	lw	a2,-1140(s2)
	lw	a1,564(a5)
	lla	a0,.LC169
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s5,84(sp)
	j	.L703
.L1168:
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,8192
	addi	a4,a4,11
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a2,-914(s1)
	lbu	a1,-913(s1)
	lla	a0,.LC126
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,0(s5)
	bleu	a5,s3,.L1234
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L1234:
	lw	a1,8(s2)
	li	a4,8192
	addi	a4,a4,13
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a2,-906(s1)
	lbu	a1,-907(s1)
	lla	a0,.LC127
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,0(s5)
	bleu	a5,s3,.L1235
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L1222:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,300
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a2,-1592(s5)
	lw	a1,-1588(s5)
	lla	a0,.LC166
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L973
.L1231:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	mv	a5,a3
	addi	a4,a4,-236
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC93
	call	_printk
	j	.L826
.L1235:
	lw	a1,8(s2)
	li	a4,8192
	addi	a4,a4,15
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a3,-896(s1)
	lw	a2,-900(s1)
	lw	a1,-904(s1)
	lla	a0,.LC128
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s5,84(sp)
	j	.L703
.L1205:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,332
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC168
	call	_printk
	lw	s1,0(s5)
	j	.L988
.L935:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,200
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC150
	call	_printk
	li	s1,-1
	j	.L932
.L1190:
	lla	a4,.LC154
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a6,0(a4)
	lw	a7,4(a4)
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,213
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC155
	call	_printk
	j	.L944
.L1189:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,209
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC152
	call	_printk
	j	.L941
.L1177:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,8192
	addi	a4,a4,-218
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC96
	call	_printk
	j	.L834
.L1188:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,205
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC151
	call	_printk
	j	.L938
.L1193:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,225
	li	a5,0
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC160
	call	_printk
	j	.L953
.L1191:
	lla	a4,.LC156
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a6,0(a4)
	lw	a7,4(a4)
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,217
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC157
	call	_printk
	j	.L947
.L1192:
	lla	a4,.LC158
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a6,0(a4)
	lw	a7,4(a4)
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,221
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC159
	call	_printk
	j	.L950
.L1224:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,341
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC170
	call	_printk
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L1166:
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,8(s3)
	li	a4,8192
	addi	a4,a4,-28
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	add	s1,s2,s1
	lbu	a2,-1005(s1)
	lbu	a1,-1006(s1)
	lla	a0,.LC116
	li	s4,2
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,0(s5)
	bleu	a5,s4,.L1236
	lbu	a4,-1004(s1)
	bne	a4,zero,.L892
.L886:
	li	s4,2
	bgtu	a5,s4,.L892
	lw	a1,8(s3)
	li	a4,8192
	addi	a4,a4,-21
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	li	s1,24576
	call	_printk
	add	s1,s2,s1
	lbu	a3,-986(s1)
	lbu	a2,-987(s1)
	lbu	a1,-988(s1)
	lla	a0,.LC119
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lbu	a3,-1002(s1)
	li	a4,1
	lw	a5,0(s5)
	beq	a3,a4,.L1237
	bgtu	a5,s4,.L892
	lw	a1,8(s3)
	li	a4,8192
	addi	a4,a4,-3
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a6,-973(s1)
	lbu	a5,-983(s1)
	lbu	a4,-974(s1)
	lbu	a3,-984(s1)
	lbu	a2,-975(s1)
	lbu	a1,-985(s1)
	lla	a0,.LC121
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
.L893:
	lw	a4,0(s5)
	li	a5,2
	bgtu	a4,a5,.L892
	lw	a1,8(s3)
	li	a4,8192
	addi	a4,a4,1
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	a5,24576
	add	a5,s2,a5
	lbu	a2,-1001(a5)
	lbu	a1,-1000(a5)
	lla	a0,.LC122
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L892
.L1236:
	lw	a1,8(s3)
	li	a4,8192
	addi	a4,a4,-26
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a3,-1002(s1)
	lbu	a2,-1003(s1)
	lbu	a1,-1004(s1)
	lla	a0,.LC117
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lbu	a4,-1004(s1)
	lw	a5,0(s5)
	beq	a4,zero,.L886
	bgtu	a5,s4,.L892
	lw	a1,8(s3)
	li	a4,8192
	addi	a4,a4,-23
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a3,-989(s1)
	lbu	a2,-990(s1)
	lbu	a1,-991(s1)
	lla	a0,.LC118
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,0(s5)
	j	.L886
.L1237:
	bgtu	a5,s4,.L892
	lw	a1,8(s3)
	li	a4,8192
	addi	a4,a4,-16
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a0,-965(s1)
	lbu	a7,-982(s1)
	lbu	a6,-973(s1)
	lbu	a5,-983(s1)
	lbu	a4,-974(s1)
	lbu	a3,-984(s1)
	lbu	a2,-975(s1)
	lbu	a1,-985(s1)
	sw	a0,52(sp)
	lbu	a0,-966(s1)
	sw	a0,48(sp)
	lbu	a0,-976(s1)
	sw	a0,44(sp)
	lbu	a0,-967(s1)
	sw	a0,40(sp)
	lbu	t1,-977(s1)
	lla	a0,.LC120
	sw	t1,36(sp)
	lbu	t1,-968(s1)
	sw	t1,32(sp)
	lbu	t1,-978(s1)
	sw	t1,28(sp)
	lbu	t1,-969(s1)
	sw	t1,24(sp)
	lbu	t1,-979(s1)
	sw	t1,20(sp)
	lbu	t1,-970(s1)
	sw	t1,16(sp)
	lbu	t1,-980(s1)
	sw	t1,12(sp)
	lbu	t1,-971(s1)
	sw	t1,8(sp)
	lbu	t1,-981(s1)
	sw	t1,4(sp)
	lbu	t1,-972(s1)
	sw	t1,0(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L893
.L1228:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,351
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC167
	call	_printk
	j	.L992
.L1200:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,503
	mv	a6,s6
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC178
	call	_printk
	li	a5,16384
	add	a5,s4,a5
	lw	a4,2044(a5)
	sw	s6,1928(a4)
	j	.L1004
.L1207:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,71
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC131
	call	_printk
	j	.L905
.L1173:
	li	a5,20480
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,s2,a5
	lw	a1,12(a4)
	lw	a5,-2012(a5)
	li	a4,8192
	addi	a4,a4,-368
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC82
	call	_printk
	lw	s5,84(sp)
	li	s1,0
	j	.L703
.L1216:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,557
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	mv	a0,s5
	mv	a1,s3
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	a5,a0
	mv	s3,a1
	li	a2,1000
	mv	a1,s2
	li	a3,0
	mv	a0,s4
	mv	s2,a5
	call	__divdi3
	sub	a2,s2,a0
	sgtu	s2,a2,s2
	sub	a3,s3,a1
	sub	a3,a3,s2
	lla	a0,.LC180
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	j	.L703
.L1215:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,549
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a1,-1436(s7)
	lla	a0,.LC179
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L1012
.L1230:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,8192
	addi	a4,a4,-224
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC95
	call	_printk
	j	.L833
.L1232:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,-1592(s5)
	li	a4,8192
	addi	a4,a4,295
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC165
	call	_printk
	j	.L977
.L1211:
	sw	s5,84(sp)
	add	s4,s2,s4
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a6,-1796(s4)
	lbu	a5,-1800(s4)
	lw	a1,12(s5)
	li	a4,8192
	addi	a4,a4,-170
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC100
	call	_printk
	lw	a4,0(s3)
	lw	a5,-1792(s4)
	lw	a6,-1788(s4)
	bleu	a4,s1,.L1238
	lw	s5,84(sp)
	j	.L840
.L1178:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,141
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC143
	call	_printk
	j	.L913
.L1238:
	lw	a1,12(s5)
	li	a4,8192
	addi	a4,a4,-167
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC101
	call	_printk
	lw	s5,84(sp)
	j	.L840
.L1174:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-452
	mv	a5,s3
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC73
	call	_printk
	li	s1,-1
	j	.L800
.L1217:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-230
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC94
	call	_printk
	j	.L830
.L929:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,195
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC149
	call	_printk
	li	s1,-1
	j	.L926
.L1219:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,273
	lla	a3,.LANCHOR0+376
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a2,0(s3)
	lw	a1,-1596(s8)
	lla	a0,.LC166
	slli	a2,a2,4
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s6,-1596(s8)
	lw	s7,0(s3)
	lw	s8,72(sp)
	j	.L965
	.size	H265SetParameter, .-H265SetParameter
	.align	1
	.type	h265InitDefaultSplitParam.isra.0, @function
h265InitDefaultSplitParam.isra.0:
	addi	sp,sp,-96
	lla	a5,.LANCHOR0
	sw	ra,92(sp)
	sw	s0,88(sp)
	sw	s2,80(sp)
	addi	s0,sp,96
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s1,84(sp)
	li	a3,536936448
	lw	t0,576(a5)
	lw	t6,580(a5)
	lw	t5,584(a5)
	lw	t3,592(a5)
	lw	t1,596(a5)
	lw	a7,600(a5)
	lw	a6,604(a5)
	lw	a1,608(a5)
	lw	s3,612(a5)
	lw	s2,616(a5)
	lw	a2,620(a5)
	lw	t4,588(a5)
	li	a5,16384
	add	a5,a0,a5
	li	t2,4
	addi	a3,a3,1
	li	a4,67379200
	lw	s1, 736(tp)
	sw	s1, -36(s0)
	li	s1, 0
	addi	a4,a4,32
	sw	t2,156(a5)
	sw	a3,64(a5)
	li	t2,1
	li	a3,2
	sw	t2,60(a5)
	sw	a4,68(a5)
	sb	a3,56(a5)
	sw	a3,152(a5)
	sw	t0,-84(s0)
	sw	t6,-80(s0)
	sw	t5,-76(s0)
	sw	t4,-72(s0)
	li	s1,100990976
	sw	a1,-52(s0)
	li	t2,269688832
	li	a1,4096
	li	t0,201719808
	li	t6,51253248
	li	t5,487981056
	sw	t3,-68(s0)
	sw	t1,-64(s0)
	sw	a7,-60(s0)
	sw	a6,-56(s0)
	mv	a4,a1
	addi	s1,s1,1030
	addi	t2,t2,-1535
	addi	t0,t0,1540
	addi	t6,t6,-2040
	addi	t5,t5,771
	li	t4,538976256
	li	t3,538968064
	li	t1,16973824
	li	a7,134746112
	li	a6,134545408
	li	a3,251920384
	sw	s1,72(a5)
	sw	t2,76(a5)
	sw	t0,80(a5)
	sw	t6,84(a5)
	sw	t5,88(a5)
	li	t2,19
	li	t0,41
	li	t6,14
	li	t5,21
	sw	s3,-48(s0)
	sw	s2,-44(s0)
	sw	a2,-40(s0)
	addi	t4,t4,37
	addi	t3,t3,1540
	addi	t1,t1,32
	addi	a7,a7,-2047
	addi	a6,a6,1285
	addi	a1,a1,-504
	addi	a3,a3,770
	addi	a4,a4,-1524
	li	s1,12
	li	a2,16384
	li	s5,514
	li	s4,27
	li	s3,8
	li	s2,6
	sw	t4,92(a5)
	sw	t3,96(a5)
	sw	t1,100(a5)
	sw	a7,224(a5)
	li	t4,11
	sw	a6,228(a5)
	sh	a1,232(a5)
	sw	a3,216(a5)
	sh	a4,234(a5)
	li	a1,5
	sw	s1,108(a5)
	sw	t2,116(a5)
	sw	t0,124(a5)
	sw	t6,132(a5)
	sw	t5,140(a5)
	addi	a2,a2,56
	sw	zero,208(a5)
	sw	zero,212(a5)
	sh	s5,222(a5)
	sb	s4,221(a5)
	sb	s3,236(a5)
	sw	s2,104(a5)
	li	a3,6553600
	li	a4,16842752
	sw	t4,144(a5)
	li	a7,15
	li	a6,9
	addi	a4,a4,150
	li	t3,35
	li	t1,30
	addi	a3,a3,50
	add	s1,a0,a2
	sw	a1,136(a5)
	sh	a1,58(a5)
	li	a1,3
	sw	a4,244(a5)
	sw	t3,148(a5)
	sh	t1,238(a5)
	sb	a7,220(a5)
	sw	a7,120(a5)
	sw	a6,112(a5)
	sw	a6,128(a5)
	sw	a3,240(a5)
	sb	a1,248(a5)
	li	a2,24
	addi	a1,s0,-84
	addi	a0,s1,104
	call	memcpy
	addi	a0,s1,128
	addi	a1,s0,-60
	li	a2,24
	call	memcpy
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1242
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	addi	sp,sp,96
	jr	ra
.L1242:
	call	__stack_chk_fail
	.size	h265InitDefaultSplitParam.isra.0, .-h265InitDefaultSplitParam.isra.0
	.section	.rodata.str1.4
	.align	2
.LC182:
	.string	"%s: %s <%s:%u>: \033[40;31mCreate h265_ctx error.\033[0m\n"
	.align	2
.LC183:
	.string	"%s: %s <%s:%u>: \033[40;31merror: the driver do not support the ic %04x\033[0m\n"
	.align	2
.LC184:
	.string	"%s: %s <%s:%u>: \033[40;31mMUTEX_INIT failed.\033[0m\n"
	.align	2
.LC185:
	.string	"%s: %s <%s:%u>: \033[40;31mmutex_sei init failed.\033[0m\n"
	.align	2
.LC186:
	.string	"get the inter encp api **********************************"
	.text
	.align	1
	.globl	H265EncOpen
	.type	H265EncOpen, @function
H265EncOpen:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	ra,60(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	li	a5,4096
	li	a4,40960
	mv	s3,a0
	mv	s2,a1
	addi	a1,a5,-576
	addi	a0,a4,-1360
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	call	kmalloc_large
	beq	a0,zero,.L1275
	li	a2,40960
	addi	a2,a2,-1360
	li	a1,0
	mv	s1,a0
	call	memset
	lw	a1,32(s3)
	lw	a3,40(s3)
	lw	a2,36(s3)
	li	a4,16384
	lw	a5,SIZE_OF_H265_CORE
	sw	a1,116(s1)
	sw	a3,124(s1)
	add	a4,s1,a4
	sw	a2,120(s1)
	sw	s2,1204(a4)
	lla	a1,h265_capability
	mv	a3,a1
	li	a4,0
	bne	a5,zero,.L1253
	j	.L1251
.L1250:
	addi	a4,a4,1
	addi	a3,a3,36
	beq	a4,a5,.L1251
.L1253:
	lw	a2,0(a3)
	bne	s2,a2,.L1250
	slli	a3,a4,3
	add	a3,a3,a4
	slli	a3,a3,2
	add	a3,a1,a3
	lw	t6,0(a3)
	lw	t5,4(a3)
	lw	t4,8(a3)
	lw	t3,12(a3)
	lw	t1,16(a3)
	lw	a7,20(a3)
	lw	a6,24(a3)
	lw	a0,28(a3)
	lw	a1,32(a3)
	li	a2,16384
	add	a3,s1,a2
	sw	t6,700(a3)
	sw	t5,704(a3)
	sw	t4,708(a3)
	sw	t3,712(a3)
	sw	t1,716(a3)
	sw	a7,720(a3)
	sw	a6,724(a3)
	sw	a0,728(a3)
	sw	a1,732(a3)
	mv	s3,a2
	beq	a4,a5,.L1251
	mv	a0,s1
	call	kernel_mutex_init
	bne	a0,zero,.L1276
	li	a0,40960
	addi	a0,a0,-1584
	add	a0,s1,a0
	call	kernel_mutex_init
	bne	a0,zero,.L1277
	li	a4,28672
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	li	a3,1
	li	a2,32
	li	a1,2097152
	addi	a4,a4,1328
	li	t1,80
	li	a7,16
	li	a6,256
	li	a0,186
	add	a5,s1,s3
	sw	a4,172(s1)
	sw	a1,152(s1)
	sw	a1,160(s1)
	sw	t1,128(s1)
	sw	a7,872(s1)
	sw	a2,880(s1)
	sw	a6,864(s1)
	sw	a0,180(s1)
	sw	a3,176(s1)
	li	a1,8388608
	sw	a1,1232(a5)
	li	a4,4096
	li	a1,5
	addi	a4,a4,1585
	li	t1,8
	li	a0,2
	li	a6,1517
	li	t2,4
	sw	a2,200(s1)
	sw	a2,216(s1)
	sw	a2,240(s1)
	li	a7,3
	li	t0,60
	li	t6,200
	li	a2,4096
	sw	a4,272(s1)
	sb	t1,192(s1)
	sw	t1,212(s1)
	sw	a1,196(s1)
	sw	a1,204(s1)
	sw	a1,220(s1)
	sw	t2,236(s1)
	sw	a6,252(s1)
	sw	a6,260(s1)
	addi	a2,a2,413
	li	t5,77
	li	t4,1204
	li	t3,150
	sb	a3,184(s1)
	sw	a3,228(s1)
	sw	a3,232(s1)
	sw	a7,208(s1)
	sw	a0,224(s1)
	sw	t0,244(s1)
	sw	t6,248(s1)
	sw	t5,256(s1)
	li	t1,5591040
	sw	a4,280(s1)
	sw	a2,284(s1)
	sw	t4,264(s1)
	sw	t3,276(s1)
	sw	zero,-632(a5)
	sw	zero,-640(a5)
	sb	a3,1252(a5)
	addi	t1,t1,1365
	li	t2,0
	sw	t1,136(s1)
	sw	t2,140(s1)
	li	a6,30
	li	a2,45
	li	a4,10
	li	t1,28
	sw	a6,1264(a5)
	sw	a6,1292(a5)
	sw	a2,1272(a5)
	sw	a2,1280(a5)
	sw	t1,1260(a5)
	sw	a4,1276(a5)
	sw	a4,1284(a5)
	lbu	a4,292(s1)
	li	a6,-4
	li	a2,257
	seqz	a4,a4
	sb	a4,1776(a5)
	li	a4,20480
	add	a4,s1,a4
	sw	a6,836(s1)
	sw	a2,840(s1)
	sw	a3,288(s1)
	sb	zero,832(s1)
	sb	zero,844(s1)
	li	a6,27000832
	li	a2,901120
	sw	a1,-2032(a4)
	sb	a3,-2040(a4)
	sw	a0,-2036(a4)
	sb	zero,-2028(a4)
	addi	a2,a2,-1120
	addi	a1,a6,-832
	sw	a1,856(s1)
	sw	a2,852(s1)
	sw	a2,860(s1)
	sb	zero,848(s1)
	li	a2,1000
	sw	zero,-2012(a4)
	sw	zero,-1804(a4)
	sw	a2,-1792(a4)
	sw	a2,-1788(a4)
	li	a4,24576
	sb	zero,2036(a5)
	add	a4,s1,a4
	sw	zero,-1320(a4)
	lw	a2,1204(a5)
	li	a4,135168
	sw	a0,1304(a5)
	andi	a1,a2,-257
	addi	a5,a4,16
	beq	a1,a5,.L1267
	addi	a5,a4,528
	beq	a2,a5,.L1267
.L1260:
	li	s2,24576
	add	s2,s1,s2
	li	a5,20480
	sw	a3,-1288(s2)
	add	a5,s1,a5
	li	a4,16384
	sw	zero,-2044(a5)
	add	a4,s1,a4
	li	a3,10
	sw	a3,1268(a4)
	li	a3,1
	li	a4,800
	sw	a3,-1312(s2)
	sw	a4,-1220(s2)
	sh	zero,-1968(a5)
	li	a5,35
	sw	a5,-1200(s2)
	mv	a0,s1
	sw	zero,-1196(s2)
	call	VbrCtxParamInit
	li	a0,32768
	addi	a0,a0,992
	add	a0,s1,a0
	call	VbrOptSetDefault
	li	a4,257
	li	a5,28672
	sh	a4,-766(s2)
	sh	zero,-750(s2)
	sb	zero,-763(s2)
	sh	zero,-762(s2)
	sb	zero,-760(s2)
	li	a4,256
	add	a5,s1,a5
	li	s3,32768
	sw	a4,424(a5)
	sw	a4,428(a5)
	sw	a4,432(a5)
	sw	a4,1976(a5)
	sw	a4,1980(a5)
	sw	a4,1984(a5)
	sb	zero,436(a5)
	sb	zero,1988(a5)
	add	a3,s1,s3
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	sw	a4,-568(a3)
	sw	a4,-564(a3)
	sw	a4,-560(a3)
	sb	zero,-556(a3)
	lla	a5,e214_h265_api
	sw	a5,28(s1)
	li	a4,2
	bleu	a2,a4,.L1278
.L1261:
	lw	a5,0(a5)
	li	s6,16384
	li	s5,1
	jalr	a5
	add	s2,a0,s6
	sw	a0,24(s1)
	sb	zero,728(s2)
	add	s6,s1,s6
	lw	a2,-436(s6)
	lw	a1,-440(s6)
	mv	s3,a0
	li	s4,20480
	call	h265InitDefault3dParam
	mv	a0,s3
	call	h265InitDefaultSplitParam.isra.0
	lla	a5,.LANCHOR0
	li	a4,268828672
	lw	t3,656(a5)
	lw	t1,660(a5)
	lw	a7,664(a5)
	lw	t4,668(a5)
	li	t5,487530496
	addi	a5,a4,1796
	li	a6,1646592
	li	a0,16846848
	li	a3,251662336
	lbu	a4,.LANCHOR0+672
	sw	a5,256(s2)
	addi	t5,t5,1
	addi	a6,a6,-486
	addi	a0,a0,-2047
	addi	a3,a3,1024
	li	a1,336531456
	li	a2,605753344
	li	a5,807673856
	addi	a5,a5,-2036
	li	t6,16777216
	sw	t5,260(s2)
	sw	a6,264(s2)
	li	t5,500
	li	a6,300
	sw	a0,268(s2)
	sw	a3,272(s2)
	addi	a1,a1,-1531
	li	a3,64
	addi	a2,a2,521
	li	a0,34
	sw	a6,392(s2)
	sw	a5,284(s2)
	sw	a5,288(s2)
	sw	a3,292(s2)
	sw	a3,296(s2)
	sw	a3,300(s2)
	sw	t6,252(s2)
	sw	a1,276(s2)
	sw	a2,280(s2)
	sw	t5,388(s2)
	sh	a0,396(s2)
	sw	zero,380(s2)
	sb	s5,384(s2)
	addi	a0,s2,398
	addi	a1,s0,-56
	li	a2,17
	sw	t3,-56(s0)
	sw	t1,-52(s0)
	sw	a7,-48(s0)
	sw	t4,-44(s0)
	sb	a4,-40(s0)
	call	memcpy
	lw	s2,24(s1)
	li	a0,20480
	addi	a0,a0,-1348
	li	a2,252
	li	a1,0
	add	a0,s2,a0
	call	memset
	add	a5,s2,s4
	li	a0,7
	li	a7,110
	li	a3,80
	li	a1,60
	li	a4,20
	li	a2,3
	li	a6,8
	sw	a0,-1332(a5)
	sw	a7,-1324(a5)
	li	a0,6
	li	a7,35
	sw	a3,-1320(a5)
	sw	a1,-1276(a5)
	li	a3,2
	li	a1,40
	sw	a4,-1268(a5)
	li	t1,5
	li	a4,32
	li	t4,30
	li	t3,14
	sw	a2,-1344(a5)
	sw	a2,-1252(a5)
	sw	a2,-1228(a5)
	sw	a2,-1220(a5)
	sw	a6,-1296(a5)
	sw	a6,-1340(a5)
	sw	a6,-1292(a5)
	sw	a7,-1308(a5)
	sw	a7,-1312(a5)
	sw	a4,-1212(a5)
	sw	zero,-884(a5)
	sw	s5,-1316(a5)
	sw	s5,-1284(a5)
	sw	s5,-1280(a5)
	sw	s5,-1244(a5)
	sw	s5,-1260(a5)
	sw	s5,-1236(a5)
	sw	t4,-1208(a5)
	sw	t3,-1192(a5)
	sw	t1,-1300(a5)
	sw	t1,-1328(a5)
	sw	a0,-1336(a5)
	sw	a3,-1288(a5)
	sw	a3,-1256(a5)
	sw	a3,-1232(a5)
	sw	a1,-1216(a5)
	sw	a1,-1204(a5)
	li	a2,10
	li	a7,-3
	li	a6,-1
	sw	a4,-1188(a5)
	sw	a4,-1168(a5)
	sw	a4,-1156(a5)
	sw	a4,-1152(a5)
	sw	a4,-1120(a5)
	sw	a0,-1180(a5)
	sw	a3,-1176(a5)
	sw	a0,-1172(a5)
	sw	a1,-1136(a5)
	sw	s5,-1124(a5)
	sw	a7,-1184(a5)
	sw	a6,-1164(a5)
	sw	a2,-1160(a5)
	lw	a2,24(s1)
	li	a4,256
	li	a5,128
	add	s4,a2,s4
	sh	a4,-1116(s4)
	lw	a4,-616(s6)
	srli	a4,a4,2
	bleu	a4,a5,.L1262
	mv	a4,a5
.L1262:
	li	a5,16384
	add	a5,s1,a5
	lw	a5,-612(a5)
	li	a3,128
	andi	a4,a4,-16
	srli	a5,a5,2
	bleu	a5,a3,.L1263
	mv	a5,a3
.L1263:
	li	a3,20480
	add	a3,a2,a3
	li	a1,16384
	andi	a5,a5,-16
	sw	a4,-1104(a3)
	sw	a5,-1100(a3)
	add	a3,s1,a1
	lw	a1,-616(a3)
	srai	a0,a4,1
	srli	a3,a1,3
	srli	a1,a1,2
	sub	a1,a1,a4
	sub	a4,a3,a0
	bleu	a4,a1,.L1264
	mv	a4,a1
.L1264:
	li	a3,20480
	add	a3,a2,a3
	li	a2,16384
	sw	a4,-1112(a3)
	add	a2,s1,a2
	lw	a1,-612(a2)
	andi	a4,a4,-16
	srai	a0,a5,1
	srli	a2,a1,3
	srli	a1,a1,2
	sub	a1,a1,a5
	sw	a4,-1112(a3)
	sub	a5,a2,a0
	bleu	a5,a1,.L1265
	mv	a5,a1
.L1265:
	li	a0,24576
	li	a1,4096
	andi	a5,a5,-16
	addi	a0,a0,-1008
	addi	a1,a1,1852
	sw	a5,-1108(a3)
	add	a1,s3,a1
	li	a2,116
	add	a0,s1,a0
	call	memcpy
	li	a1,16384
	li	a0,28672
	addi	a1,a1,56
	addi	a0,a0,-224
	add	a1,s3,a1
	li	a2,360
	add	a0,s1,a0
	call	memcpy
	li	a1,20480
	li	a0,28672
	addi	a1,a1,-1348
	addi	a0,a0,136
	add	a1,s3,a1
	li	a2,252
	add	a0,s1,a0
	call	memcpy
	li	s2,16384
	add	a5,s1,s2
	lw	a2,-436(a5)
	lw	a1,-440(a5)
	mv	a0,s3
	li	a4,4
	li	a3,0
	call	CommonInitMotionSearch
	li	a0,24576
	addi	a1,s2,528
	addi	a0,a0,-1064
	add	a1,s3,a1
	add	a0,s1,a0
	li	a2,56
	call	memcpy
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
.L1243:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1279
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	mv	a0,s1
	lw	s1,52(sp)
	addi	sp,sp,64
	jr	ra
.L1251:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1280
.L1246:
	li	s1,0
	j	.L1243
.L1276:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1281
.L1259:
	mv	a0,s1
	call	kfree
	li	s1,0
	j	.L1243
.L1277:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L1259
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1678
	lla	a3,.LANCHOR0+624
	lla	a2,.LC12
	lla	a0,.LC185
	call	_printk
	j	.L1259
.L1267:
	mv	a3,a7
	j	.L1260
.L1275:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L1246
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1706
	lla	a3,.LANCHOR0+624
	lla	a2,.LC12
	lla	a0,.LC182
	call	_printk
	li	s1,0
	j	.L1243
.L1279:
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	call	__stack_chk_fail
.L1280:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	mv	a5,s2
	addi	a4,a4,-1690
	lla	a3,.LANCHOR0+624
	lla	a2,.LC12
	lla	a0,.LC183
	call	_printk
	li	s1,0
	j	.L1243
.L1281:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1684
	lla	a3,.LANCHOR0+624
	lla	a2,.LC12
	lla	a0,.LC184
	call	_printk
	j	.L1259
.L1278:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,640
	lla	a3,.LANCHOR0+636
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lla	a0,.LC186
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,28(s1)
	j	.L1261
	.size	H265EncOpen, .-H265EncOpen
	.section	.rodata.str1.4
	.align	2
.LC189:
	.string	"%s: %s <%s:%u>: \033[40;31mh265_null_frm_back_to_normal:%d-%d-%d-%d\033[0m\n"
	.align	2
.LC190:
	.string	"%s: %s <%s:%u>: \033[40;31mF%d insert NullFrame[%d] failed!\n\033[0m\n"
	.text
	.align	1
	.type	h265InsertNullFrame.isra.0, @function
h265InsertNullFrame.isra.0:
	addi	sp,sp,-256
	li	a5,20480
	sw	s0,248(sp)
	sw	ra,252(sp)
	addi	s0,sp,256
	add	a5,a0,a5
	lw	a4,1644(a5)
	lw	a3, 736(tp)
	sw	a3, -52(s0)
	li	a3, 0
	beq	a4,zero,.L1282
	sw	s1,244(sp)
	sw	s2,240(sp)
	sw	s3,236(sp)
	sw	s4,232(sp)
	sw	s6,224(sp)
	sw	s7,220(sp)
	sw	s5,228(sp)
	lw	a4,-1920(a5)
	mv	s2,a0
	lw	a0,-1912(a5)
	lw	a3,-1916(a5)
	mv	s3,a2
	lw	a2,-1908(a5)
	add	a0,a4,a0
	sltu	a4,a0,a4
	add	a3,a3,a2
	sub	a0,a1,a0
	add	a4,a4,a3
	sub	a4,s3,a4
	sgtu	a3,a0,a1
	mv	s1,a1
	sub	a1,a4,a3
	sw	a0,-1936(a5)
	sw	a1,-1932(a5)
	call	__floatdidf
	lw	s5,172(s2)
	mv	s6,a0
	li	a0,1000001536
	addi	a0,a0,-1536
	div	a0,a0,s5
	mv	s4,a1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s6
	mv	a1,s4
	call	__divdf3
	call	__truncdfsf2
	mv	s6,a0
	call	__fixsfsi
	mv	s4,a0
	mv	a0,s6
	call	__extendsfdf2
	mv	s7,a0
	mv	a0,s4
	mv	s6,a1
	call	__floatsidf
	lla	a5,.LC188
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s7
	mv	a1,s6
	call	__ltdf2
	li	a5,24576
	add	a5,s2,a5
	not	a0,a0
	srli	a0,a0,31
	lw	a4,-1248(a5)
	add	s4,s4,a0
	sw	s4,-1236(a5)
	bne	a4,zero,.L1313
	li	a5,10
	ble	s4,a5,.L1292
.L1319:
	lw	a3,172(s2)
	li	a5,274878464
	addi	a5,a5,-557
	slli	a4,a3,2
	add	a4,a4,a3
	mulh	a5,a4,a5
	li	a3,16384
	add	a3,s2,a3
	lw	a3,1208(a3)
	srai	a4,a4,31
	lw	a2,56(a3)
	lw	a3,52(a3)
	srai	a5,a5,6
	sub	a5,a5,a4
	add	a5,a5,a2
	add	a5,a5,s4
	blt	a3,a5,.L1293
.L1311:
	sw	s9,212(sp)
	li	s1,16384
	li	s5,20480
	li	s9,24576
	sw	s8,216(sp)
	sw	s10,208(sp)
	add	s1,s2,s1
	add	s5,s2,s5
	add	s9,s2,s9
	li	s3,0
	j	.L1294
.L1296:
	addi	s3,s3,1
	bgeu	s3,s4,.L1312
.L1294:
	lw	a5,-636(s1)
	bne	a5,zero,.L1296
	li	a2,176
	li	a1,0
	addi	a0,s0,-232
	call	memset
	lw	a0,1208(s1)
	call	BitStreamWriteOffset
	lw	a5,-1920(s5)
	lw	a4,-1912(s5)
	lw	a2,-1908(s5)
	lw	a3,-1916(s5)
	add	a4,a5,a4
	sltu	a5,a4,a5
	add	a3,a3,a2
	add	a5,a5,a3
	sw	a4,-1920(s5)
	sw	a5,-1916(s5)
	lw	a3,1300(s1)
	lw	s10,1256(s1)
	sw	a0,-232(s0)
	sw	a4,-224(s0)
	add	a0,s10,a3
	sw	a0,1300(s1)
	lw	s8,1644(s5)
	sw	a5,-220(s0)
	sw	zero,-228(s0)
	call	__floatsidf
	mv	s7,a0
	addi	a0,s8,1
	mv	s6,a1
	call	__floatunsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s7
	mv	a1,s6
	call	__divdf3
	lla	a5,.LC107
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__fixdfsi
	lw	a4,188(s2)
	lw	a5,-632(s1)
	mv	a3,a0
	li	a1,0
	addi	a0,s0,-232
	li	a2,1
	sw	s10,-208(s0)
	sw	s8,-192(s0)
	sw	a3,-204(s0)
	sw	a4,-200(s0)
	sw	a5,-196(s0)
	call	BitstreamUpdatePackInfo
	lw	a0,1208(s1)
	addi	a1,s0,-232
	call	BitStreamAddOneBitstream
	bne	a0,zero,.L1314
	lw	a5,-1236(s9)
	addi	s3,s3,1
	addi	a5,a5,-1
	sw	a5,-1236(s9)
	bltu	s3,s4,.L1294
.L1312:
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
.L1282:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1315
	lw	ra,252(sp)
	lw	s0,248(sp)
	addi	sp,sp,256
	jr	ra
.L1313:
	lw	a0,-1256(a5)
	lw	a4,-1252(a5)
	lw	s6,-1240(a5)
	sub	a0,s1,a0
	sgtu	s1,a0,s1
	sub	a1,s3,a4
	li	a5,999424
	sub	a1,a1,s1
	addi	s1,a5,576
	div	s1,s1,s6
	li	a2,1000
	li	a3,0
	call	__divdi3
	slli	a4,s1,1
	add	a4,a4,s1
	srai	a5,a4,31
	andi	a5,a5,3
	add	a5,a5,a4
	srai	a4,a5,31
	srai	a5,a5,2
	ble	a1,a4,.L1316
.L1302:
	slli	a4,s1,2
	add	a4,a4,s1
	srai	a5,a4,31
	andi	a5,a5,3
	add	a5,a5,a4
	srai	a4,a5,31
	srai	a5,a5,2
	bgt	a4,a1,.L1303
	beq	a4,a1,.L1317
.L1301:
	li	a6,0
.L1287:
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,s6,a5
	srai	a4,s6,31
	li	a3,24576
	add	a3,s2,a3
	sw	a6,-1244(a3)
	srai	a5,a5,6
	sub	a5,a5,a4
	slli	a4,a5,2
	add	a5,a4,a5
	bge	a5,a6,.L1310
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1318
.L1291:
	li	a5,24576
	add	a5,s2,a5
	sw	zero,-1248(a5)
	sw	zero,-1244(a5)
	li	a5,10
	bgt	s4,a5,.L1319
.L1292:
	bgt	s4,zero,.L1311
.L1310:
	lw	s1,244(sp)
	lw	s2,240(sp)
	lw	s3,236(sp)
	lw	s4,232(sp)
	lw	s5,228(sp)
	lw	s6,224(sp)
	lw	s7,220(sp)
	j	.L1282
.L1316:
	bne	a1,a4,.L1301
	bleu	a0,a5,.L1301
	j	.L1302
.L1293:
	li	a5,24576
	add	a5,s2,a5
	li	a4,1
	sw	a4,-1248(a5)
	lw	s1,244(sp)
	lw	s2,240(sp)
	lw	s3,236(sp)
	lw	s4,232(sp)
	lw	s5,228(sp)
	lw	s6,224(sp)
	lw	s7,220(sp)
	j	.L1282
.L1317:
	bleu	a5,a0,.L1301
.L1303:
	li	a5,24576
	add	a5,s2,a5
	lw	a6,-1244(a5)
	addi	a6,a6,1
	j	.L1287
.L1314:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1320
.L1298:
	li	a5,24576
	add	s2,s2,a5
	sw	zero,-1236(s2)
	j	.L1312
.L1315:
	sw	s1,244(sp)
	sw	s2,240(sp)
	sw	s3,236(sp)
	sw	s4,232(sp)
	sw	s5,228(sp)
	sw	s6,224(sp)
	sw	s7,220(sp)
	sw	s8,216(sp)
	sw	s9,212(sp)
	sw	s10,208(sp)
	call	__stack_chk_fail
.L1318:
	li	a5,16384
	add	a5,s2,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,-624(a5)
	li	a4,4096
	mv	a7,s6
	sw	s5,0(sp)
	addi	a4,a4,-1575
	lla	a3,.LANCHOR0+676
	lla	a2,.LC12
	lla	a0,.LC189
	call	_printk
	j	.L1291
.L1320:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,1644(s5)
	li	a4,4096
	mv	a6,s3
	addi	a4,a4,-1517
	lla	a3,.LANCHOR0+676
	lla	a2,.LC12
	lla	a0,.LC190
	call	_printk
	j	.L1298
	.size	h265InsertNullFrame.isra.0, .-h265InsertNullFrame.isra.0
	.section	.rodata.str1.4
	.align	2
.LC191:
	.string	"frame%d alloc %d buffers: [%d][%d][%d][%d]"
	.align	2
.LC192:
	.string	"frame:%d, st:%d, lt:%d, rec:%d"
	.align	2
.LC193:
	.string	"frame:%d, st:%d, rec:%d"
	.align	2
.LC194:
	.string	"now poc%d"
	.align	2
.LC195:
	.string	"dis read tmvp"
	.align	2
.LC196:
	.string	"read, poc%d tmvp"
	.align	2
.LC197:
	.string	"dis write tmvp\n"
	.align	2
.LC198:
	.string	"write, poc%d tmvp\n"
	.text
	.align	1
	.type	h265AdapCallback_updateEncodeParamImmediately, @function
h265AdapCallback_updateEncodeParamImmediately:
	addi	sp,sp,-48
	li	a4,16384
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	sw	s3,28(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	addi	s0,sp,48
	add	a4,a0,a4
	lw	a3,-640(a4)
	li	a5,20480
	add	a5,a0,a5
	lw	a5,1644(a5)
	mv	s1,a0
	mv	s2,a1
	beq	a3,zero,.L1322
.L1327:
	li	a4,16384
	add	a4,s1,a4
	lw	a4,-632(a4)
	ble	a4,zero,.L1475
.L1323:
	lw	a4,868(s1)
	li	a5,16384
	add	a5,s1,a5
	addi	a4,a4,1
	sw	a4,868(s1)
	sw	zero,-632(a5)
	lbu	a5,894(s1)
	beq	a5,zero,.L1476
.L1328:
	li	a1,12288
	addi	a1,a1,-1508
	add	a1,s1,a1
	mv	a0,s1
	call	h265InitGop
.L1332:
	li	a5,20480
	sw	zero,188(s1)
	add	a5,s1,a5
	lw	a5,1644(a5)
.L1330:
	li	a4,16384
	add	a4,s1,a4
	lw	a3,-640(a4)
	lw	a2,876(s1)
	li	a4,1
	remu	a5,a5,a2
	bne	a3,a4,.L1335
	li	a4,28672
	add	a4,s1,a4
	lw	a3,396(a4)
	addi	a3,a3,1
	sw	a3,396(a4)
.L1335:
	bne	a5,zero,.L1338
.L1337:
	li	a5,28672
	add	a5,s1,a5
	sw	zero,396(a5)
.L1338:
	li	s3,16384
	add	s3,s1,s3
	lbu	a2,1716(s3)
	lw	s5,884(s1)
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	beq	a2,zero,.L1477
.L1340:
	li	s3,20480
	add	s3,s1,s3
	lbu	a5,-2040(s3)
	lw	a3,0(s6)
	beq	a5,zero,.L1385
	li	a5,2
	bleu	a3,a5,.L1386
	li	a5,76
	lw	a2,880(s1)
	li	a1,1
	mul	a5,s5,a5
	add	a5,s1,a5
	lw	a4,900(a5)
	rem	a0,a4,a2
	beq	a0,a1,.L1478
	lw	a5,896(a5)
	beq	a5,a1,.L1479
	sw	a1,-2024(s3)
.L1388:
	li	a5,76
	mul	a5,s5,a5
	add	a5,s1,a5
	lw	a4,900(a5)
	addi	a4,a4,1
	rem	a4,a4,a2
	bne	a4,zero,.L1392
	li	a5,20480
	add	a5,s1,a5
	li	a4,1
	sw	a4,-2020(a5)
	j	.L1400
.L1322:
	beq	a5,zero,.L1325
	lw	a3,864(a0)
	li	a1,1
	remu	a2,a5,a3
	ble	a2,a1,.L1326
	addi	a3,a3,-1
	ble	a3,a2,.L1326
	li	a3,24576
	add	a3,a0,a3
	lw	a2,-1144(a3)
	sw	a2,-640(a4)
	sw	zero,-1144(a3)
	bne	a2,zero,.L1327
.L1326:
	li	a4,28672
	add	a4,s1,a4
	lw	a4,396(a4)
	beq	a4,zero,.L1480
	lw	a4,876(s1)
	remu	a5,a5,a4
	beq	a5,zero,.L1323
.L1460:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,-640(a5)
	li	a5,1
	bne	a4,a5,.L1338
	li	a5,28672
	add	a5,s1,a5
	lw	a4,396(a5)
	addi	a4,a4,1
	sw	a4,396(a5)
	j	.L1338
.L1325:
	li	a5,28672
	add	a5,a0,a5
	lw	a5,396(a5)
	beq	a5,zero,.L1337
	lw	a4,868(s1)
	li	a5,16384
	add	a5,s1,a5
	addi	a4,a4,1
	sw	a4,868(s1)
	sw	zero,-632(a5)
	lbu	a5,894(s1)
	bne	a5,zero,.L1328
.L1476:
	li	a4,4096
	add	a4,s1,a4
	lbu	a4,1741(a4)
	addi	s3,s1,896
	bne	a4,zero,.L1415
	li	a3,1
	mv	a5,a3
	mv	a2,a3
.L1333:
	li	a4,4096
	sw	a3,888(s1)
	add	a4,s1,a4
	sb	a5,1740(a4)
	lw	a5,872(s1)
	sb	a2,893(s1)
	sb	a2,892(s1)
	mv	a0,s1
	sw	a5,884(s1)
	li	a1,0
	call	h265InitRps
	li	a0,4096
	addi	a0,a0,1744
	li	a2,4096
	mv	a1,s3
	add	a0,s1,a0
	addi	a2,a2,844
	call	memcpy
	j	.L1332
.L1475:
	li	a4,28672
	add	a4,s1,a4
	lw	a4,396(a4)
	beq	a4,zero,.L1330
	lw	a4,876(s1)
	remu	a5,a5,a4
	bne	a5,zero,.L1460
	j	.L1323
.L1477:
	li	a5,76
	mul	a5,s5,a5
	sw	s4,24(sp)
	addi	s4,s1,896
	li	a4,18
	add	s4,s4,a5
	lw	s6,0(s4)
	beq	s6,a4,.L1341
	lw	a5,56(s4)
	beq	a5,zero,.L1371
	li	t3,1
	li	t1,16384
	mv	t6,t3
	addi	t1,t1,1128
	addi	a4,s4,60
	li	t5,0
	li	t4,0
	li	a6,0
.L1370:
	lw	a3,4(a4)
	lw	a0,1164(s3)
	beq	a3,zero,.L1355
	add	a3,s1,t1
	li	a1,0
	beq	a0,zero,.L1369
.L1368:
	lw	a5,4(s4)
	lw	a7,0(a4)
	lw	t0,0(a3)
	add	a5,a5,a7
	beq	t0,a5,.L1481
	sw	zero,4(a3)
	sw	zero,44(a3)
.L1363:
	addi	a1,a1,1
	addi	a3,a3,12
	bne	a1,a0,.L1368
	lw	a5,56(s4)
.L1369:
	addi	a6,a6,1
	addi	a4,a4,8
	bltu	a6,a5,.L1370
.L1371:
	lbu	a3,36(s4)
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1164(a5)
	bne	a3,zero,.L1343
.L1344:
	beq	a4,zero,.L1403
.L1414:
	li	a5,16384
	add	a5,s1,a5
	lw	a3,1132(a5)
	beq	a3,zero,.L1417
	li	a3,1
	beq	a4,a3,.L1403
	lw	a5,1144(a5)
	beq	a5,zero,.L1382
.L1403:
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s6)
	li	s3,2
	bleu	a3,s3,.L1482
.L1383:
	li	a5,20480
	add	a5,s1,a5
	lbu	a4,-2040(a5)
	lw	s5,884(s1)
	bne	a4,zero,.L1402
	lw	s4,24(sp)
.L1385:
	li	a5,20480
	add	a5,s1,a5
	li	a4,1
	sw	a4,-2024(a5)
	lw	a2,880(s1)
.L1394:
	li	a5,76
	mul	a5,s5,a5
	add	a5,s1,a5
	lw	a4,900(a5)
	addi	a4,a4,1
	rem	a4,a4,a2
	beq	a4,zero,.L1398
	lw	a4,896(a5)
	li	a5,1
	beq	a4,a5,.L1483
.L1398:
	li	a5,20480
	add	a5,s1,a5
	li	a4,1
	sw	a4,-2020(a5)
	li	a5,2
	bleu	a3,a5,.L1484
.L1400:
	lw	a4,884(s1)
	li	a5,76
	li	a3,16384
	mul	a4,a4,a5
	add	a3,s1,a3
	li	a5,20480
	add	a5,s1,a5
	li	a0,0
	add	a4,s1,a4
	lw	a4,896(a4)
	sw	a4,8(s2)
	lw	a4,1156(a3)
	sw	a4,0(s2)
	lw	a4,1160(a3)
	sw	a4,4(s2)
	lw	a4,1644(a5)
	sw	a4,12(s2)
	lw	a4,-2020(a5)
	sw	a4,16(s2)
	lw	a5,-2024(a5)
	sw	a5,20(s2)
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	addi	sp,sp,48
	jr	ra
.L1480:
	lw	a4,876(s1)
	remu	a5,a5,a4
	j	.L1335
.L1415:
	li	a3,2
	mv	a2,a3
	j	.L1333
.L1343:
	beq	a4,zero,.L1403
	li	a5,16384
	addi	a5,a5,1128
	add	a5,s1,a5
	li	a3,0
	li	a6,4
.L1380:
	lw	a1,0(a5)
	lw	a0,40(s4)
	beq	a1,a0,.L1372
	lw	a1,4(a5)
	bne	a1,a6,.L1374
	sw	zero,4(a5)
	sw	zero,44(a5)
.L1374:
	addi	a3,a3,1
	addi	a5,a5,12
	bne	a3,a4,.L1380
	j	.L1414
.L1479:
	lw	a1,-1804(s3)
	beq	a1,zero,.L1410
	sw	a5,-2024(s3)
	j	.L1388
.L1483:
	li	a5,20480
	add	a5,s1,a5
	sw	zero,-2020(a5)
	li	a5,2
	bgtu	a3,a5,.L1400
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	lla	a2,.LC12
	addi	a4,a4,427
	lla	a3,.LANCHOR0+712
	lla	a0,.LC13
	call	_printk
	li	a4,16384
	add	a5,s1,a4
	lw	a5,1160(a5)
	li	a3,12
	lla	a0,.LC198
	mul	a5,a5,a3
	add	a5,s1,a5
	add	a4,a4,a5
	lw	a1,1128(a4)
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L1400
.L1471:
	lw	s4,24(sp)
.L1410:
	li	a5,24576
	add	a5,s1,a5
	lw	a5,-1288(a5)
	li	a1,1
	addi	a5,a5,-5
	bleu	a5,a1,.L1485
.L1390:
	li	a5,20480
	add	a5,s1,a5
	sw	zero,-2024(a5)
	li	a1,2
	bleu	a3,a1,.L1486
	addi	a4,a4,1
	rem	a4,a4,a2
	beq	a4,zero,.L1401
	sw	zero,-2020(a5)
	j	.L1400
.L1392:
	lw	a5,896(a5)
	li	a4,1
	beq	a5,a4,.L1487
	li	a5,20480
	add	a5,s1,a5
	sw	a4,-2020(a5)
	j	.L1400
.L1355:
	beq	a0,zero,.L1369
	lw	a3,4(s4)
	lw	a7,0(a4)
	lw	a1,1128(s3)
	add	a3,a3,a7
	beq	a3,a1,.L1416
	beq	a0,t3,.L1369
	lw	a1,1140(s3)
	bne	a1,a3,.L1369
	li	a5,1
.L1358:
	slli	a3,a5,1
	add	a3,a3,a5
	li	a5,16384
	slli	a3,a3,2
	add	a5,s1,a5
	add	a5,a5,a3
	sw	zero,1132(a5)
	sw	zero,1172(a5)
	lw	a5,56(s4)
	j	.L1369
.L1481:
	lw	a5,4(a4)
	beq	a5,t3,.L1361
	li	a7,4
	beq	a5,a7,.L1488
	li	a7,2
	bne	a5,a7,.L1363
	beq	t5,zero,.L1366
	beq	t0,zero,.L1363
	sw	a5,4(a3)
	sw	a5,44(a3)
	j	.L1363
.L1402:
	li	a1,76
	mul	a1,s5,a1
	lw	a2,880(s1)
	li	a0,1
	add	a1,s1,a1
	lw	a4,900(a1)
	rem	a6,a4,a2
	beq	a6,a0,.L1411
	lw	a1,896(a1)
	beq	a1,a0,.L1489
	sw	a0,-2024(a5)
	lw	s4,24(sp)
	j	.L1388
.L1417:
	li	a3,0
.L1382:
	li	a0,16384
	add	a5,s1,a0
	sw	a3,1160(a5)
	sw	a3,1200(a5)
	neg	a4,a3
	lw	a1,4(s4)
	slli	a2,a3,1
	andi	a4,a4,12
	add	a3,a2,a3
	add	a4,s1,a4
	add	a4,a4,a0
	slli	a3,a3,2
	sw	a1,1128(a4)
	sw	a1,1168(a4)
	add	a5,a5,a3
	li	a4,1
	sw	a4,1132(a5)
	sw	a4,1172(a5)
	lw	a4,0(s4)
	sw	a4,1136(a5)
	sw	a4,1176(a5)
	j	.L1403
.L1478:
	sw	a0,-2024(s3)
	j	.L1388
.L1341:
	lw	a2,-644(s3)
	bne	a2,zero,.L1345
	lw	a4,1164(s3)
	beq	a4,zero,.L1403
	lw	a5,1168(s3)
	li	a1,1
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	beq	a4,a1,.L1350
	lw	a2,1180(s3)
	sgt	a2,a2,a5
.L1350:
	li	a5,16384
	addi	a5,a5,1132
	li	a1,16384
	add	a5,s1,a5
	add	a1,s1,a1
	li	a3,0
	li	a0,1
.L1353:
	beq	a3,a2,.L1490
	sw	zero,0(a5)
	sw	zero,40(a5)
.L1352:
	addi	a3,a3,1
	addi	a5,a5,12
	bne	a4,a3,.L1353
	j	.L1414
.L1487:
	li	a5,20480
	add	a5,s1,a5
	sw	zero,-2020(a5)
	j	.L1400
.L1488:
	li	a5,24576
	add	a5,s1,a5
	lw	a5,-1288(a5)
	addi	a5,a5,-5
	bgtu	a5,t6,.L1363
.L1361:
	beq	t4,zero,.L1364
	beq	t0,zero,.L1363
	li	a7,1
	li	a5,16384
	sw	a7,4(a3)
	sw	a7,44(a3)
	add	a5,s1,a5
	sw	a1,1156(a5)
	sw	a1,1196(a5)
	j	.L1363
.L1372:
	beq	a2,zero,.L1376
	beq	a1,zero,.L1374
	li	a1,16384
	add	a1,s1,a1
	lw	a0,1156(a1)
	beq	a0,a3,.L1472
	li	a0,4
	sw	a0,4(a5)
	sw	a0,44(a5)
.L1472:
	sw	a3,1152(a1)
	sw	a3,1192(a1)
	j	.L1374
.L1490:
	sw	a0,0(a5)
	sw	a0,40(a5)
	sw	a3,1156(a1)
	sw	a3,1196(a1)
	j	.L1352
.L1364:
	li	a7,1
	li	a5,16384
	sw	a7,4(a3)
	sw	a7,44(a3)
	add	a5,s1,a5
	seqz	t4,t0
	sw	a1,1156(a5)
	sw	a1,1196(a5)
	j	.L1363
.L1376:
	li	a2,16384
	add	a2,s1,a2
	lw	a2,1156(a2)
	beq	a2,a3,.L1379
	li	a2,4
	sw	a2,4(a5)
	sw	a2,44(a5)
.L1379:
	li	a0,16384
	add	a0,s1,a0
	seqz	a2,a1
	sw	a3,1152(a0)
	sw	a3,1192(a0)
	j	.L1374
.L1485:
	li	a5,16384
	add	a5,s1,a5
	lw	a1,1152(a5)
	lw	a5,1156(a5)
	bne	a1,a5,.L1390
.L1389:
	li	a5,20480
	add	a5,s1,a5
	li	a4,1
	sw	a4,-2024(a5)
	li	a5,2
	bgtu	a3,a5,.L1388
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	lla	a3,.LANCHOR0+712
	lla	a2,.LC12
	addi	a4,a4,412
	lla	a0,.LC13
	call	_printk
	lla	a0,.LC195
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a3,0(s6)
	lw	a2,880(s1)
	j	.L1394
.L1411:
	sw	a6,-2024(a5)
	lw	s4,24(sp)
	j	.L1388
.L1345:
	li	a0,16384
	addi	a0,a0,1128
	li	a2,36
	li	a1,0
	add	a0,s1,a0
	call	memset
	li	a0,16384
	addi	a0,a0,1168
	add	a0,s1,a0
	li	a2,36
	li	a1,0
	call	memset
	li	a5,1
	sw	s6,1136(s3)
	sw	s6,1176(s3)
	sw	zero,1200(s3)
	sw	a5,1132(s3)
	sw	a5,1172(s3)
	lw	s4,24(sp)
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	j	.L1340
.L1489:
	lw	a0,-1804(a5)
	beq	a0,zero,.L1471
	sw	a1,-2024(a5)
	lw	s4,24(sp)
	j	.L1388
.L1401:
	li	a4,1
	sw	a4,-2020(a5)
	j	.L1400
.L1366:
	sw	a5,4(a3)
	sw	a5,44(a3)
	seqz	t5,t0
	j	.L1363
.L1416:
	li	a5,0
	j	.L1358
.L1484:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,424
	lla	a3,.LANCHOR0+712
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lla	a0,.LC197
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L1400
.L1386:
	sw	s4,24(sp)
	li	s4,76
	mul	s4,s5,s4
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,404
	lla	a3,.LANCHOR0+712
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lla	a0,.LC194
	add	s4,s1,s4
	lw	a1,900(s4)
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a4,900(s4)
	lw	a2,880(s1)
	li	a5,1
	lw	a3,0(s6)
	rem	a1,a4,a2
	beq	a1,a5,.L1469
	lw	a1,896(s4)
	beq	a1,a5,.L1491
.L1469:
	lw	s4,24(sp)
	j	.L1389
.L1486:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	lla	a2,.LC12
	addi	a4,a4,415
	lla	a3,.LANCHOR0+712
	lla	a0,.LC13
	call	_printk
	li	a4,16384
	add	a5,s1,a4
	lw	a5,1156(a5)
	li	a3,12
	lla	a0,.LC196
	mul	a5,a5,a3
	add	a5,s1,a5
	add	a4,a4,a5
	lw	a1,1128(a4)
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a3,0(s6)
	lw	a2,880(s1)
	j	.L1394
.L1482:
	sw	s7,12(sp)
	lla	s7,CDC_LOG_LEVEL_NAME
	lw	a1,8(s7)
	li	a4,1318
	lla	a3,.LANCHOR0+696
	lla	a2,.LC12
	lla	a0,.LC13
	li	s5,16384
	call	_printk
	add	s5,s1,s5
	lw	a6,1164(s5)
	lw	a5,1152(s5)
	lw	a3,1128(s5)
	lw	a4,1140(s5)
	lw	a1,4(s4)
	mv	a2,a6
	lla	a0,.LC191
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lbu	a5,36(s4)
	lw	a3,0(s6)
	beq	a5,zero,.L1384
	bleu	a3,s3,.L1492
.L1467:
	lw	s7,12(sp)
	j	.L1383
.L1491:
	lw	a5,-1804(s3)
	lw	s4,24(sp)
	bne	a5,zero,.L1389
	j	.L1410
.L1384:
	bgtu	a3,s3,.L1467
	lw	a1,8(s7)
	lla	a3,.LANCHOR0+696
	lla	a2,.LC12
	li	a4,1327
	lla	a0,.LC13
	call	_printk
	li	a5,20480
	add	a5,s1,a5
	lw	a1,1644(a5)
	lw	a3,1160(s5)
	lw	a2,1156(s5)
	lla	a0,.LC193
	call	PRINTK_FLOAT
.L1473:
	lla	a0,.LC15
	call	_printk
	lw	s4,24(sp)
	lw	s5,884(s1)
	lw	s7,12(sp)
	j	.L1340
.L1492:
	lw	a1,8(s7)
	li	a4,1322
	lla	a3,.LANCHOR0+696
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	a5,20480
	add	a5,s1,a5
	lw	a1,1644(a5)
	lw	a4,1160(s5)
	lw	a3,1152(s5)
	lw	a2,1156(s5)
	lla	a0,.LC192
	call	PRINTK_FLOAT
	j	.L1473
	.size	h265AdapCallback_updateEncodeParamImmediately, .-h265AdapCallback_updateEncodeParamImmediately
	.align	1
	.type	h265UpdateFrameCount, @function
h265UpdateFrameCount:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	li	a5,16384
	add	a5,a0,a5
	sw	zero,-644(a5)
	lw	a4,884(a0)
	li	a5,76
	addi	s3,a0,896
	mul	a5,a4,a5
	li	a3,18
	mv	s1,a0
	add	a5,s3,a5
	lw	a5,0(a5)
	beq	a5,a3,.L1549
	sw	s4,8(sp)
	lw	s4,872(a0)
	addi	a4,a4,1
	sw	a4,884(a0)
	beq	a4,s4,.L1550
	lw	s4,8(sp)
.L1498:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,-632(a5)
	sw	zero,-640(a5)
	addi	a4,a4,1
	sw	a4,-632(a5)
	lw	a5,880(s1)
	rem	a4,a4,a5
	bne	a4,zero,.L1508
	lw	a5,884(s1)
	li	a2,76
	mul	a5,a5,a2
	add	a5,s3,a5
	lw	a3,56(a5)
	beq	a3,zero,.L1509
.L1510:
	slli	a3,a4,3
	add	a5,a5,a3
	sw	zero,64(a5)
	lw	a5,884(s1)
	addi	a4,a4,1
	mul	a5,a5,a2
	add	a5,s3,a5
	lw	a3,56(a5)
	bgtu	a3,a4,.L1510
.L1509:
	li	a4,2
	sw	a4,0(a5)
	lw	a5,884(s1)
	li	a4,76
	mul	a5,a5,a4
	add	a5,s3,a5
	sw	zero,24(a5)
	lw	a5,884(s1)
	mul	a5,a5,a4
	add	a5,s3,a5
	sw	zero,20(a5)
	lw	a5,884(s1)
	mul	a5,a5,a4
	add	a5,s3,a5
	sb	zero,36(a5)
	lw	a5,884(s1)
	mul	a5,a5,a4
	add	a5,s3,a5
	sb	zero,44(a5)
.L1508:
	lw	a5,864(s1)
	beq	a5,zero,.L1511
	li	a4,16384
	add	a4,s1,a4
	lw	a3,-632(a4)
	rem	a5,a3,a5
	bne	a5,zero,.L1511
	lw	a3,868(s1)
	li	a5,20480
	add	a5,s1,a5
	addi	a3,a3,1
	sw	a3,868(s1)
	sw	zero,-632(a4)
	lw	a4,-1960(a5)
	sw	zero,-1960(a5)
	sw	a4,-1720(a5)
	lbu	a5,894(s1)
	bne	a5,zero,.L1551
	li	a4,4096
	add	a4,s1,a4
	lbu	a4,1741(a4)
	bne	a4,zero,.L1521
	li	a3,1
	mv	a5,a3
	mv	a2,a3
.L1514:
	li	a4,4096
	sw	a3,888(s1)
	add	a4,s1,a4
	sb	a5,1740(a4)
	lw	a5,872(s1)
	sb	a2,893(s1)
	sb	a2,892(s1)
	sw	a5,884(s1)
	li	a1,0
	mv	a0,s1
	call	h265InitRps
	li	a0,4096
	addi	a0,a0,1744
	li	a2,4096
	mv	a1,s3
	add	a0,s1,a0
	addi	a2,a2,844
	call	memcpy
	sw	zero,188(s1)
.L1511:
	li	a5,4096
	add	a5,s1,a5
	lbu	a4,1741(a5)
	beq	a4,zero,.L1515
	lbu	a5,1743(a5)
	addi	a5,a5,-2
	andi	a5,a5,253
	beq	a5,zero,.L1552
.L1515:
	li	a5,20480
	add	a5,s1,a5
	lw	a4,1644(a5)
	addi	a4,a4,1
	sw	a4,1644(a5)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L1549:
	lw	a5,188(a0)
	lw	a4,872(a0)
	sw	zero,884(a0)
	addi	a3,a5,1
	sw	a3,188(a0)
	bne	a4,zero,.L1498
	li	a1,4096
	addi	a5,a5,2
	addi	a1,a1,1744
	li	a2,4096
	sw	a5,188(a0)
	add	a1,a0,a1
	addi	a2,a2,844
	mv	a0,s3
	call	memcpy
	sw	zero,884(s1)
	j	.L1499
.L1552:
	lw	a4,884(s1)
	lw	a5,872(s1)
	bge	a4,a5,.L1516
	li	a0,76
	mul	a5,a4,a0
	mv	a3,a4
	li	a1,1
	li	t3,2
	li	t1,-2
	li	a7,4
	li	a6,-1
	addi	a5,a5,916
	add	a5,s1,a5
	j	.L1520
.L1517:
	sb	a1,16(a5)
	lw	a3,884(s1)
	mul	a3,a3,a0
	add	a3,s3,a3
	lw	a3,-72(a3)
	beq	a2,a4,.L1553
	sw	a3,20(a5)
	lw	a3,884(s1)
	addi	a3,a3,-1
	sub	a3,a3,a4
	sw	a3,48(a5)
.L1518:
	lw	a3,872(s1)
	addi	a4,a4,1
	addi	a5,a5,76
	ble	a3,a4,.L1516
.L1554:
	lw	a3,884(s1)
.L1520:
	addi	a2,a3,1
	bne	a4,a3,.L1517
	sw	a1,0(a5)
	sb	zero,16(a5)
	sw	zero,52(a5)
	lw	a3,872(s1)
	addi	a4,a4,1
	addi	a5,a5,76
	bgt	a3,a4,.L1554
.L1516:
	li	a5,4096
	add	a5,s1,a5
	li	a4,5
	sb	a4,1743(a5)
	j	.L1515
.L1553:
	sw	t3,36(a5)
	sw	t1,40(a5)
	sw	a3,20(a5)
	sw	a7,44(a5)
	sw	a6,48(a5)
	sw	a1,52(a5)
	j	.L1518
.L1550:
	sw	s2,16(sp)
	lw	s2,188(a0)
	li	a1,4096
	addi	a1,a1,1744
	addi	s2,s2,1
	li	a2,4096
	sw	s2,188(a0)
	add	a1,a0,a1
	addi	a2,a2,844
	mv	a0,s3
	call	memcpy
	sw	zero,884(s1)
	ble	s4,zero,.L1548
	addi	a5,s1,900
	li	a3,0
	j	.L1500
.L1555:
	lw	s2,188(s1)
.L1500:
	addi	s2,s2,-1
	mul	s2,s2,s4
	lw	a4,0(a5)
	addi	a3,a3,1
	addi	a5,a5,76
	add	a4,a4,s2
	sw	a4,-76(a5)
	lw	s4,872(s1)
	bgt	s4,a3,.L1555
.L1548:
	lw	s2,16(sp)
	lw	s4,8(sp)
.L1499:
	li	a1,1
	mv	a0,s1
	call	h265InitRps
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,1741(a5)
	beq	a5,zero,.L1498
	lw	a7,872(s1)
	mv	a2,s3
	li	a1,0
	li	a6,4
	bgt	a7,zero,.L1506
	j	.L1507
.L1503:
	addi	a1,a1,1
	addi	a2,a2,76
	ble	a7,a1,.L1507
.L1506:
	lbu	a5,36(a2)
	beq	a5,zero,.L1503
	lw	a0,56(a2)
	beq	a0,zero,.L1503
	addi	a4,a2,64
	li	a5,0
	j	.L1505
.L1504:
	addi	a5,a5,1
	beq	a0,a5,.L1503
.L1505:
	lw	a3,0(a4)
	addi	a4,a4,8
	bne	a3,a6,.L1504
	slli	a5,a5,3
	add	a5,a2,a5
	lw	a4,60(a5)
	lw	a5,4(a2)
	add	a5,a5,a4
	sw	a5,40(a2)
	lw	a7,872(s1)
	j	.L1503
.L1551:
	li	a1,12288
	addi	a1,a1,-1508
	add	a1,s1,a1
	mv	a0,s1
	call	h265InitGop
	sw	zero,188(s1)
	j	.L1511
.L1507:
	li	a5,4096
	add	a5,s1,a5
	lbu	a3,1743(a5)
	li	a4,5
	bne	a3,a4,.L1498
	sb	zero,1743(a5)
	j	.L1498
.L1521:
	li	a3,2
	mv	a2,a3
	j	.L1514
	.size	h265UpdateFrameCount, .-h265UpdateFrameCount
	.section	.rodata.str1.4
	.align	2
.LC199:
	.string	"%s: %s <%s:%u>: F%d pPSkipStmBuf has no been malloc!\n"
	.align	2
.LC200:
	.string	"%s: %s <%s:%u>: \033[40;31mF%d valid size is not enouth to insert PSkip[%d] frame!\033[0m\n"
	.align	2
.LC201:
	.string	"%s: %s <%s:%u>: \033[40;31mF%d insert PSkipFrame[%d] failed!\033[0m\n"
	.text
	.align	1
	.type	h265InsertPSkipFrame, @function
h265InsertPSkipFrame:
	addi	sp,sp,-272
	sw	s2,256(sp)
	li	s2,20480
	sw	s0,264(sp)
	sw	ra,268(sp)
	sw	s6,240(sp)
	addi	s0,sp,272
	add	s2,a0,s2
	lw	a5,-1940(s2)
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	beq	a5,zero,.L1642
	sw	s7,236(sp)
	sw	s11,220(sp)
	lw	a5,884(a0)
	mv	a4,a2
	li	a2,76
	mul	a5,a5,a2
	addi	s7,a0,896
	li	a3,18
	mv	s11,a0
	add	a5,s7,a5
	lw	a5,0(a5)
	beq	a5,a3,.L1640
	lw	a5,1644(s2)
	beq	a5,zero,.L1640
	sw	s1,260(sp)
	sw	s3,252(sp)
	lw	a0,-1920(s2)
	lw	a5,-1916(s2)
	li	a2,1000
	sub	a0,a1,a0
	sub	a4,a4,a5
	sgtu	a1,a0,a1
	sub	a1,a4,a1
	li	a3,0
	call	__divdi3
	mv	s1,a0
	mv	s3,a1
	lw	a0,-1912(s2)
	lw	a1,-1908(s2)
	li	a2,-1000
	li	a3,-1
	call	__divdi3
	add	a0,s1,a0
	sltu	s1,a0,s1
	add	s3,s3,a1
	add	a1,s1,s3
	sw	a0,-1936(s2)
	sw	a1,-1932(s2)
	call	__floatdidf
	mv	s3,a0
	lw	a0,172(s11)
	li	a5,999424
	addi	a5,a5,576
	div	a0,a5,a0
	mv	s1,a1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s1
	call	__divdf3
	call	__truncdfsf2
	mv	s1,a0
	call	__fixsfsi
	mv	s6,a0
	mv	a0,s1
	call	__extendsfdf2
	mv	s3,a0
	mv	a0,s6
	mv	s1,a1
	call	__floatsidf
	lla	a5,.LC188
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s1
	call	__ltdf2
	not	a5,a0
	srli	a5,a5,31
	add	s6,s6,a5
	beq	s6,zero,.L1639
	sw	s8,232(sp)
	sw	s10,224(sp)
	sw	s4,248(sp)
	sw	s5,244(sp)
	sw	s9,228(sp)
	lw	a4,-1948(s2)
	li	a5,16384
	addi	a5,a5,1168
	add	a5,s11,a5
	li	s10,16384
	sh	zero,840(s11)
	sw	a4,20(s11)
	sw	a5,-264(s0)
	addi	a5,s10,1132
	li	s3,1
	sw	zero,-2016(s2)
	sw	a5,-260(s0)
	li	s8,0
.L1610:
	li	a2,176
	li	a1,0
	addi	a0,s0,-248
	li	s1,16384
	add	s1,s11,s1
	lw	s9,116(s11)
	call	memset
	lw	a0,1208(s1)
	call	BitStreamFreeBufferSize
	mv	s2,a0
	lw	a0,1208(s1)
	call	BitStreamWriteOffset
	mv	s4,a0
	mv	a0,s11
	call	mutex_lock
	mv	a0,s11
	call	H265ConfigSliceHeader
	blt	a0,zero,.L1643
	mv	a0,s11
	call	H265WriteSliceHeaderBySw
	blt	a0,zero,.L1644
	mv	a0,s11
	call	mutex_unlock
	li	a5,20480
	add	s10,s11,a5
	lw	a2,-1944(s10)
	lw	a4,72(s11)
	add	a4,a2,a4
	sw	a4,-244(s0)
	bgtu	a4,s2,.L1645
	lw	s2,76(s11)
	lw	a0,1224(s1)
	lw	a4,1220(s1)
	add	s5,a2,s2
	lw	a1,-1940(s10)
	add	a0,a0,s2
	bleu	s5,a4,.L1571
	sub	s2,a4,s2
	mv	a2,s2
	sub	s5,s5,a4
	call	memcpy
	lw	a4,76(s11)
	lw	a1,1224(s1)
	li	a3,4
	mv	a2,s2
	add	a1,a1,a4
	mv	a0,s9
	call	__EncAdapterMemFlushCache
	lw	a1,-1940(s10)
	lw	a0,1224(s1)
	mv	a2,s5
	add	a1,a1,s2
	call	memcpy
	lw	a1,1224(s1)
	mv	a2,s5
	mv	a0,s9
	li	a3,4
	call	__EncAdapterMemFlushCache
.L1572:
	li	s2,20480
	add	s2,s11,s2
	lw	a5,-1920(s2)
	lw	a4,-1912(s2)
	lw	a3,-1916(s2)
	lw	a2,-1908(s2)
	add	a4,a5,a4
	sltu	a5,a4,a5
	add	a3,a3,a2
	li	s1,16384
	add	s1,s11,s1
	add	a5,a5,a3
	lw	a3,760(s1)
	sw	a4,-1920(s2)
	sw	a5,-1916(s2)
	lw	a2,1256(s1)
	lw	a0,1300(s1)
	sw	a4,-240(s0)
	sw	a3,-232(s0)
	add	a0,a0,a2
	sw	a0,1300(s1)
	sw	s4,-248(s0)
	sw	a5,-236(s0)
	call	__floatsidf
	lw	a5,884(s11)
	li	s9,76
	mv	s5,a0
	mul	a5,a5,s9
	mv	s4,a1
	add	a5,s7,a5
	lw	a0,4(a5)
	addi	a0,a0,1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s4
	call	__divdf3
	lla	a5,.LC107
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__fixdfsi
	lw	a6,-1948(s2)
	lw	a3,188(s11)
	lw	a4,-632(s1)
	lw	a5,1644(s2)
	lw	a1,-244(s0)
	mv	a2,a0
	sw	a2,-220(s0)
	addi	a0,s0,-248
	li	a2,1
	sw	a6,-224(s0)
	sw	a3,-216(s0)
	sw	a4,-212(s0)
	sw	a5,-208(s0)
	call	BitstreamUpdatePackInfo
	lw	a0,1208(s1)
	addi	a1,s0,-248
	call	BitStreamAddOneBitstream
	bne	a0,zero,.L1646
	lw	a5,884(s11)
	addi	s8,s8,1
	mul	a5,a5,s9
	add	a5,s7,a5
	lw	a2,56(a5)
	beq	a2,zero,.L1595
	addi	a4,a5,60
	li	t5,0
	li	t4,0
	li	a6,0
.L1594:
	lw	a3,4(a4)
	lw	a0,1164(s1)
	beq	a3,zero,.L1579
	lw	a3,-260(s0)
	li	a1,0
	add	a3,s11,a3
	beq	a0,zero,.L1583
.L1593:
	lw	a2,4(a5)
	lw	t3,0(a4)
	lw	t1,-4(a3)
	add	a2,a2,t3
	beq	t1,a2,.L1584
	sw	zero,0(a3)
.L1588:
	addi	a1,a1,1
	addi	a3,a3,12
	bne	a1,a0,.L1593
	lw	a2,56(a5)
.L1583:
	addi	a6,a6,1
	addi	a4,a4,8
	bltu	a6,a2,.L1594
.L1595:
	lbu	a2,36(a5)
	li	a4,16384
	add	a4,s11,a4
	lw	a3,1164(a4)
	beq	a2,zero,.L1647
	beq	a3,zero,.L1599
	lw	a4,-260(s0)
	li	t1,0
	li	a2,0
	add	a4,s11,a4
	li	a6,4
.L1608:
	lw	a1,-4(a4)
	lw	a0,40(a5)
	beq	a1,a0,.L1600
	lw	a1,0(a4)
	bne	a1,a6,.L1602
	sw	zero,0(a4)
.L1602:
	addi	a2,a2,1
	addi	a4,a4,12
	bne	a2,a3,.L1608
.L1596:
	li	a4,16384
	add	a4,s11,a4
	lw	a2,1132(a4)
	beq	a2,s3,.L1614
	beq	a3,s3,.L1599
	lw	a4,1144(a4)
	mv	a2,s3
	beq	a4,s3,.L1609
.L1599:
	lw	a0,-264(s0)
	li	a1,16384
	addi	a1,a1,1128
	add	a1,s11,a1
	li	a2,36
	call	memcpy
	li	a5,20480
	add	a5,s11,a5
	lw	a3,-1928(a5)
	lw	a4,-1960(a5)
	mv	a0,s11
	addi	a3,a3,1
	addi	a4,a4,1
	sw	a3,-1928(a5)
	sw	a4,-1960(a5)
	call	h265UpdateFrameCount
	lw	a5,884(s11)
	li	a3,76
	li	a4,18
	mul	a5,a5,a3
	add	a5,s11,a5
	lw	a5,896(a5)
	beq	a5,a4,.L1615
	bne	s8,s6,.L1610
.L1611:
	li	a5,257
	sh	a5,840(s11)
	lw	s1,260(sp)
	lw	s3,252(sp)
	lw	s4,248(sp)
	lw	s5,244(sp)
	lw	s7,236(sp)
	lw	s8,232(sp)
	lw	s9,228(sp)
	lw	s10,224(sp)
	lw	s11,220(sp)
.L1556:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1648
	lw	ra,268(sp)
	lw	s0,264(sp)
	lw	s2,256(sp)
	mv	a0,s6
	lw	s6,240(sp)
	addi	sp,sp,272
	jr	ra
.L1639:
	lw	s1,260(sp)
	lw	s3,252(sp)
.L1640:
	lw	s7,236(sp)
	lw	s11,220(sp)
.L1560:
	li	s6,0
	j	.L1556
.L1579:
	beq	a0,zero,.L1583
	lw	a3,4(a5)
	lw	t1,0(a4)
	lw	a1,1128(s1)
	add	a3,a3,t1
	beq	a1,a3,.L1613
	beq	a0,s3,.L1583
	lw	a1,1140(s1)
	bne	a1,a3,.L1583
	li	a3,1
.L1582:
	slli	a2,a3,1
	add	a2,a2,a3
	li	a3,16384
	slli	a2,a2,2
	add	a3,s11,a3
	add	a3,a3,a2
	sw	zero,1132(a3)
	lw	a2,56(a5)
	j	.L1583
.L1584:
	lw	a2,4(a4)
	beq	a2,s3,.L1586
	li	t3,4
	beq	a2,t3,.L1649
	li	t3,2
	bne	a2,t3,.L1588
	beq	t5,zero,.L1592
	beq	t1,zero,.L1588
	sw	a2,0(a3)
	j	.L1588
.L1647:
	bne	a3,zero,.L1596
	j	.L1599
.L1571:
	call	memcpy
	lw	a1,1224(s1)
	lw	a4,76(s11)
	lw	a2,-1944(s10)
	mv	a0,s9
	add	a1,a1,a4
	li	a3,4
	call	__EncAdapterMemFlushCache
	j	.L1572
.L1614:
	li	a2,0
.L1609:
	li	a4,16384
	add	a4,s11,a4
	sw	a2,1160(a4)
	slli	a3,a2,1
	add	a3,a3,a2
	lw	a2,4(a5)
	slli	a3,a3,2
	add	a4,a4,a3
	sw	a2,1128(a4)
	sw	s3,1132(a4)
	lw	a5,0(a5)
	sw	a5,1136(a4)
	j	.L1599
.L1649:
	li	a2,24576
	add	a2,s11,a2
	lw	a2,-1288(a2)
	li	a7,1
	addi	a2,a2,-5
	bgtu	a2,a7,.L1588
.L1586:
	beq	t4,zero,.L1589
	beq	t1,zero,.L1588
	li	t1,1
	li	a2,16384
	sw	t1,0(a3)
	add	a2,s11,a2
	sw	a1,1156(a2)
	j	.L1588
.L1600:
	beq	t1,zero,.L1604
	beq	a1,zero,.L1602
	li	a1,16384
	add	a1,s11,a1
	lw	a0,1156(a1)
	beq	a0,a2,.L1641
	li	a0,4
	sw	a0,0(a4)
.L1641:
	sw	a2,1152(a1)
	j	.L1602
.L1589:
	li	a2,16384
	sw	s3,0(a3)
	add	a2,s11,a2
	seqz	t4,t1
	sw	a1,1156(a2)
	j	.L1588
.L1642:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bgtu	a4,a5,.L1560
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a5,1644(s2)
	li	a4,4096
	addi	a4,a4,-1497
	lla	a3,.LANCHOR0+728
	lla	a2,.LC12
	lla	a0,.LC199
	call	_printk
	li	s6,0
	j	.L1556
.L1604:
	li	a0,16384
	add	a0,s11,a0
	lw	a0,1156(a0)
	beq	a0,a2,.L1607
	li	a0,4
	sw	a0,0(a4)
.L1607:
	li	a0,16384
	add	a0,s11,a0
	seqz	t1,a1
	sw	a2,1152(a0)
	j	.L1602
.L1592:
	sw	a2,0(a3)
	seqz	t5,t1
	j	.L1588
.L1613:
	li	a3,0
	j	.L1582
.L1643:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1650
.L1564:
	mv	a0,s11
	call	mutex_unlock
.L1615:
	mv	s6,s8
	j	.L1611
.L1644:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L1564
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1462
	lla	a3,.LANCHOR0+728
	lla	a2,.LC12
	lla	a0,.LC28
	call	_printk
	j	.L1564
.L1646:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L1615
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,1644(s2)
	li	a4,4096
	addi	a4,a4,-1424
	mv	a6,s8
	lla	a3,.LANCHOR0+728
	lla	a2,.LC12
	lla	a0,.LC201
	call	_printk
	mv	s6,s8
	j	.L1611
.L1645:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bgtu	a3,a4,.L1615
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,1644(s10)
	li	a4,4096
	addi	a4,a4,-1454
	mv	a6,s8
	lla	a3,.LANCHOR0+728
	lla	a2,.LC12
	lla	a0,.LC200
	call	_printk
	mv	s6,s8
	j	.L1611
.L1648:
	sw	s1,260(sp)
	sw	s3,252(sp)
	sw	s4,248(sp)
	sw	s5,244(sp)
	sw	s7,236(sp)
	sw	s8,232(sp)
	sw	s9,228(sp)
	sw	s10,224(sp)
	sw	s11,220(sp)
	call	__stack_chk_fail
.L1650:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1467
	lla	a3,.LANCHOR0+728
	lla	a2,.LC12
	lla	a0,.LC27
	call	_printk
	j	.L1564
	.size	h265InsertPSkipFrame, .-h265InsertPSkipFrame
	.align	1
	.type	h265AdapCallback_insertFrame, @function
h265AdapCallback_insertFrame:
	addi	sp,sp,-32
	li	a5,20480
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	add	a5,a0,a5
	lw	a4,-1904(a5)
	mv	s1,a0
	mv	s3,a1
	mv	s2,a2
	bne	a4,zero,.L1660
	li	a5,20480
	add	a5,s1,a5
	lw	a4,-1964(a5)
	li	a0,0
	bne	a4,zero,.L1661
.L1651:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L1660:
	lw	a3,172(a0)
	li	a4,1000001536
	addi	a4,a4,-1536
	div	a4,a4,a3
	srai	a3,a4,31
	sw	a4,-1912(a5)
	sw	a3,-1908(a5)
	call	h265InsertNullFrame.isra.0
	li	a5,20480
	add	a5,s1,a5
	lw	a4,-1964(a5)
	li	a0,0
	beq	a4,zero,.L1651
.L1661:
	lw	a3,172(s1)
	li	a4,1000001536
	addi	a4,a4,-1536
	div	a4,a4,a3
	mv	a1,s3
	mv	a2,s2
	mv	a0,s1
	srai	a3,a4,31
	sw	a4,-1912(a5)
	sw	a3,-1908(a5)
	call	h265InsertPSkipFrame
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.size	h265AdapCallback_insertFrame, .-h265AdapCallback_insertFrame
	.section	.rodata.str1.4
	.align	2
.LC204:
	.string	"%s: %s <%s:%u>: \033[40;31mcheck_soc_limit err\033[0m\n"
	.align	2
.LC205:
	.string	"%s: %s <%s:%u>: \033[40;31mcheck_encoder_version err\033[0m\n"
	.align	2
.LC206:
	.string	"%s: %s <%s:%u>: [dbytest]set vcu enc\n"
	.align	2
.LC207:
	.string	"%s: %s <%s:%u>: \033[40;31mp_enc->bs_manager == NULL\033[0m\n"
	.align	2
.LC208:
	.string	"%s: %s <%s:%u>: Enc->vbv_size(%d) != nStreamBufferSize(%d) Set the vbv size to the actual palloc size\n"
	.align	2
.LC209:
	.string	"%s: %s <%s:%u>: \033[40;31mpEncFrmInPara malloc failed!\033[0m\n"
	.align	2
.LC210:
	.string	"%s: %s <%s:%u>: \033[40;31mpSeiInfo malloc failed!\033[0m\n"
	.align	2
.LC211:
	.string	"%s: %s <%s:%u>: \033[40;31merror: the request size is %ux%u, but the ve support max size is %ux%u...\n\033[0m\n"
	.align	2
.LC212:
	.string	"%s: %s <%s:%u>: warning: the request size is %ux%u, maybe less than ve support min size ...\n\n"
	.align	2
.LC213:
	.string	"%s: %s <%s:%u>: \033[40;31mthe ic do not support the format VENC_PIXEL_AFBC_AW\n\033[0m\n"
	.align	2
.LC214:
	.string	"%s: %s <%s:%u>: \033[40;31mthe ic do not support the format VENC_PIXEL_LBC_AW\n\033[0m\n"
	.align	2
.LC215:
	.string	"%s: %s <%s:%u>: \033[40;31merror: ve do not support the color_format %d...\n\033[0m\n"
	.align	2
.LC216:
	.string	"%s: %s <%s:%u>: \033[40;31mh265CheckCapability err\033[0m\n"
	.align	2
.LC217:
	.string	"%s: %s <%s:%u>: \033[40;31mE214_H265Init failed\033[0m\n"
	.align	2
.LC218:
	.string	"%s: %s <%s:%u>: \033[40;31mmalloc vps sps pps buffer failed\033[0m\n"
	.align	2
.LC219:
	.string	"%s: %s <%s:%u>: \033[40;31mvps sps pps is too long :%d\033[0m\n"
	.align	2
.LC220:
	.string	"%s: %s <%s:%u>: input_size[%dx%d], output_size[%dx%d], vbv_size:%d\n\n"
	.align	2
.LC221:
	.string	"%s: %s <%s:%u>: bitRate mode: CBR\n"
	.align	2
.LC222:
	.string	"%s: %s <%s:%u>: bitRate:%d, fixQp:%d, fix_qp_i;%d, fix_qp_p:%d, i_qp[%d~%d], p_qp[%d~%d], i_qp_offset:%d\n\n"
	.align	2
.LC223:
	.string	"%s: %s <%s:%u>: bitRate mode: VBR: maxBitRate = %d, movingTh = %d, quality = %d, qp_init:%d, i_qp[%d~%d], p_qp[%d~%d]\n"
	.align	2
.LC224:
	.string	"%s: %s <%s:%u>: rc_mode:%d, set_mad_th:%d\n"
	.align	2
.LC225:
	.string	"%s: %s <%s:%u>: mad_thI:%d %d %d %d %d %d %d %d %d %d %d %d\n"
	.align	2
.LC226:
	.string	"%s: %s <%s:%u>: mad_thP:%d %d %d %d %d %d %d %d %d %d %d %d\n"
	.align	2
.LC227:
	.string	"%s: %s <%s:%u>: max_bitrate:%d, movingTh:%d, quality:%d\n\n"
	.align	2
.LC228:
	.string	"%s: %s <%s:%u>: is_night_case:%d, is_ipc_case:%d, sensor_type:%d\n"
	.text
	.align	1
	.globl	H265Init
	.type	H265Init, @function
H265Init:
	addi	sp,sp,-416
	sw	s0,408(sp)
	sw	s1,404(sp)
	sw	s2,400(sp)
	sw	ra,412(sp)
	sw	s3,396(sp)
	sw	s4,392(sp)
	sw	s5,388(sp)
	sw	s6,384(sp)
	sw	s7,380(sp)
	addi	s0,sp,416
	lw	a3,24(a0)
	li	a5,20480
	lw	a2, 736(tp)
	sw	a2, -52(s0)
	li	a2, 0
	add	a5,a3,a5
	lbu	a4,-712(a5)
	lw	s5,116(a0)
	lw	s6,120(a0)
	lw	s7,124(a0)
	mv	s1,a0
	mv	s2,a1
	beq	a4,zero,.L1663
	lw	t4,-148(a5)
	lw	t3,-144(a5)
	lw	t1,-140(a5)
	lw	a7,-136(a5)
	lw	a6,-132(a5)
	lw	a0,-128(a5)
	lw	a1,-124(a5)
	lw	a2,-120(a5)
	lw	t5,-152(a5)
	li	a4,8192
	add	a4,a3,a4
	sw	t5,-1320(a4)
	sw	t4,-1316(a4)
	sw	t3,-1312(a4)
	sw	t1,-1308(a4)
	sw	a7,-1304(a4)
	sw	a6,-1300(a4)
	sw	a0,-1296(a4)
	sw	a1,-1292(a4)
	sw	a2,-1288(a4)
	lw	t4,424(a5)
	lw	t3,428(a5)
	lw	t1,432(a5)
	lw	a7,436(a5)
	lw	a6,440(a5)
	lw	a1,448(a5)
	lw	a2,452(a5)
	lw	a0,444(a5)
	lw	a5,456(a5)
	sw	t4,-1284(a4)
	sw	t3,-1280(a4)
	sw	t1,-1276(a4)
	sw	a7,-1272(a4)
	sw	a6,-1268(a4)
	sw	a0,-1264(a4)
	sw	a1,-1260(a4)
	sw	a2,-1256(a4)
	sw	a5,-1252(a4)
.L1663:
	li	a4,8192
	add	a5,a3,a4
	lw	a4,-1316(a5)
	beq	a4,zero,.L1664
	lw	a4,-1280(a5)
	bne	a4,zero,.L1764
.L1664:
	li	s3,16384
	addi	s3,s3,-628
	add	s3,s1,s3
	mv	a0,s3
	li	a2,136
	mv	a1,s2
	li	s4,16384
	call	memcpy
	add	s4,s1,s4
	lw	a5,-504(s4)
	ble	a5,zero,.L1765
.L1665:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,-536(a5)
	bne	a4,zero,.L1667
	li	a4,1
	sw	a4,-536(a5)
.L1667:
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-872(a5)
	bgt	a4,zero,.L1668
	li	a4,3
	sw	a4,-872(a5)
.L1668:
	li	a5,24576
	add	s4,s1,a5
	lw	a5,-888(s4)
	bne	a5,zero,.L1669
	sw	s8,376(sp)
	lw	a0,152(s1)
	call	__floatsisf
	lw	a4,172(s1)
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
	lw	a1,.LC202
	call	__divsf3
	call	__extendsfdf2
	lla	a5,.LC203
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	call	__fixunsdfsi
	li	a5,-1431654400
	addi	a5,a5,-1365
	mulhu	a5,a0,a5
	sw	a0,-888(s4)
	srli	a5,a5,1
	sw	a5,-884(s4)
	lw	s8,376(sp)
.L1669:
	mv	a0,s1
	call	h265CheckDynamicSettingParam
	lw	a2,172(s1)
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,a2,a5
	li	s4,16384
	add	s4,s1,s4
	lw	a3,1204(s4)
	srai	a2,a2,31
	mv	a0,s2
	li	a1,3
	srai	a5,a5,6
	sub	a2,a5,a2
	call	check_soc_limit
	bne	a0,zero,.L1766
	lw	a1,40(s2)
	lw	a0,36(s2)
	call	check_encoder_version
	bne	a0,zero,.L1767
	lw	a5,1204(s4)
	li	a4,135168
	addi	a4,a4,802
	bgtu	a5,a4,.L1676
	li	a4,135168
	addi	a4,a4,783
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	bleu	a5,a4,.L1677
	li	a3,-135168
	addi	a3,a3,-784
	li	a4,327680
	add	a5,a5,a3
	addi	a4,a4,1
	srl	a5,a4,a5
	andi	a5,a5,1
	beq	a5,zero,.L1677
	lw	a5,60(s2)
	beq	a5,zero,.L1679
.L1788:
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L1768
.L1680:
	lw	a5,128(s6)
	li	a1,3
	mv	a0,s7
	jalr	a5
.L1677:
	li	a5,20480
	sb	zero,832(s1)
	add	a5,s1,a5
	li	s2,16384
	sw	zero,-2044(a5)
	add	s2,s1,s2
	lw	a3,-504(s2)
	lw	a2,1232(s2)
	lbu	a0,-580(s2)
	mv	a6,s7
	mv	a5,s6
	mv	a4,s5
	li	a1,0
	call	BitStreamCreate
	sw	a0,1208(s2)
	beq	a0,zero,.L1769
	lw	a5,1232(s2)
	lw	a6,36(a0)
	beq	a5,a6,.L1682
	lw	a3,0(s4)
	li	a4,5
	bleu	a3,a4,.L1770
.L1683:
	li	a5,16384
	add	a5,s1,a5
	sw	a6,1232(a5)
.L1682:
	li	s2,16384
	add	s2,s1,s2
	call	BitStreamBaseAddress
	mv	a5,a0
	lw	a0,1208(s2)
	sw	a5,1224(s2)
	call	BitStreamBasePhyAddress
	mv	a5,a0
	lw	a0,1208(s2)
	srli	a5,a5,8
	sw	a5,1212(s2)
	call	BitStreamEndPhyAddress
	mv	a5,a0
	lw	a0,1208(s2)
	srli	a5,a5,8
	sw	a5,1216(s2)
	call	BitStreamBufferSize
	lw	a5,1224(s2)
	sw	a0,1220(s2)
	add	a5,a5,a0
	sw	a5,1228(s2)
	mv	a0,s1
	call	H265RotSwapDims
	lw	a4,-616(s2)
	lw	a3,-612(s2)
	lw	a7,-624(s2)
	lw	a5,-620(s2)
	mul	t5,a4,a3
	addi	t3,a3,31
	addi	a1,a4,15
	andi	t3,t3,-32
	addi	a6,a3,15
	sw	t3,-428(s2)
	addi	t1,a4,31
	andi	t3,a1,-16
	addi	a0,a4,7
	andi	t1,t1,-32
	sw	t3,-440(s2)
	andi	t3,a6,-16
	addi	a2,a3,7
	sw	t1,-432(s2)
	addi	t4,a7,15
	addi	t1,a5,15
	sw	t3,-436(s2)
	addi	a7,a7,7
	andi	t3,a0,-8
	addi	a5,a5,7
	srli	a5,a5,3
	srli	a0,a0,3
	sw	t3,-448(s2)
	srli	t4,t4,4
	andi	t3,a2,-8
	srli	a7,a7,3
	srli	a2,a2,3
	srli	t1,t1,4
	srli	a1,a1,4
	srli	a6,a6,4
	sw	a0,-456(s2)
	sw	a2,-452(s2)
	sw	t5,-376(s2)
	sw	a1,-476(s2)
	sw	a6,-472(s2)
	sw	t3,-444(s2)
	sw	t4,-484(s2)
	sw	a7,-464(s2)
	sw	t1,-480(s2)
	sw	a5,-460(s2)
	lw	a5,212(s1)
	mv	a2,a4
	remu	a0,a4,a5
	beq	a0,zero,.L1684
	divu	a2,a4,a5
	addi	a2,a2,1
	mul	a2,a2,a5
.L1684:
	li	a0,16384
	add	a0,s1,a0
	sw	a2,-492(a0)
	mv	a2,a3
	remu	a0,a3,a5
	beq	a0,zero,.L1685
	divu	a2,a3,a5
	addi	a2,a2,1
	mul	a2,a2,a5
.L1685:
	li	a5,16384
	add	a5,s1,a5
	sw	a2,-488(a5)
	lw	a2,200(s1)
	lw	a0,196(s1)
	addi	a7,a4,-1
	add	a3,a3,a2
	add	a4,a4,a2
	neg	t1,a2
	addi	a3,a3,-1
	addi	a4,a4,-1
	and	a3,a3,t1
	and	a4,a4,t1
	srl	a3,a3,a0
	srl	a4,a4,a0
	slli	t1,a3,1
	slli	t3,a4,1
	mul	t4,t1,t3
	sw	a3,-424(a5)
	slli	a3,a2,1
	add	a7,a7,a3
	slli	a2,a2,2
	lw	t5,-608(a5)
	neg	a2,a2
	sw	a4,-420(a5)
	neg	a4,a3
	add	a3,a3,a7
	mul	a1,a1,a6
	and	a4,a4,a7
	and	a2,a2,a3
	lw	a6,1204(a5)
	srl	a4,a4,a0
	srl	a2,a2,a0
	sw	t1,-416(a5)
	sw	t1,-408(a5)
	addi	t6,t4,-1
	addi	t1,t1,-1
	addi	a7,t3,-1
	li	a0,1
	li	a3,135168
	sw	a4,-384(a5)
	sw	a1,-372(a5)
	sw	a2,-380(a5)
	sw	t3,-412(a5)
	sw	t3,-404(a5)
	sw	t1,-396(a5)
	sw	t4,-400(a5)
	sw	t6,-388(a5)
	sw	a7,-392(a5)
	sw	t5,-468(a5)
	sw	a0,-644(a5)
	addi	a4,a3,15
	bgtu	a6,a4,.L1771
	li	a4,20480
	sw	zero,232(s1)
	add	a4,s1,a4
	li	a3,2
	sw	a3,-2032(a4)
	sb	zero,1252(a5)
	lw	a0,52(s1)
	lla	s6,kmalloc_caches
	beq	a0,zero,.L1772
.L1688:
	li	a2,252
	li	a1,0
	call	memset
	lw	a0,36(s6)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,388
	call	kmalloc_trace
	li	a4,40960
	add	a4,s1,a4
	sw	a0,-1608(a4)
	beq	a0,zero,.L1773
	li	a2,388
	li	a1,0
	call	memset
	lw	a3,180(s1)
	li	a4,16384
	add	a4,s1,a4
	lw	a5,-440(a4)
	beq	a3,zero,.L1774
.L1690:
	lbu	a4,292(s1)
	bne	a4,zero,.L1698
	li	a4,16384
	add	a4,s1,a4
	lw	a7,728(a4)
	bltu	a7,a5,.L1699
	lw	a3,-436(a4)
	lw	a4,732(a4)
	bgtu	a3,a4,.L1699
.L1698:
	li	a4,95
	bleu	a5,a4,.L1703
	li	a4,16384
	add	a4,s1,a4
	lw	a2,-436(a4)
	li	a3,47
	bleu	a2,a3,.L1703
	lw	a5,-604(a4)
	li	a3,18
	beq	a5,a3,.L1705
	bleu	a5,a3,.L1706
	li	a3,19
	bne	a5,a3,.L1775
	lw	a4,1204(a4)
	li	a5,135168
	addi	a5,a5,271
	bleu	a4,a5,.L1776
.L1706:
	lbu	a5,894(s1)
	beq	a5,zero,.L1777
.L1710:
	li	a5,40960
	add	a5,s1,a5
	lbu	a4,-1612(a5)
	beq	a4,zero,.L1712
	li	a4,16384
	add	a4,s1,a4
	lw	a3,-604(a4)
	li	a2,11
	addi	a1,a3,-8
	bgtu	a1,a2,.L1713
	lw	a4,0(s4)
	li	a5,5
	bleu	a4,a5,.L1778
.L1714:
	li	a5,40960
	add	a5,s1,a5
	sb	zero,-1612(a5)
.L1712:
	lw	s5,888(s1)
	li	s2,16384
	add	s2,s1,s2
	addi	s5,s5,1
	sw	s5,1164(s2)
	li	a2,308
	li	a1,0
	addi	a0,s0,-360
	call	memset
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-1240(a5)
	lw	a5,172(s1)
	li	a0,274878464
	addi	a0,a0,-557
	mulh	a3,a4,a0
	lw	a6,1204(s2)
	li	a1,20480
	add	a1,s1,a1
	srai	a4,a4,31
	li	a2,40960
	lbu	t3,-2040(a1)
	lbu	t4,1252(s2)
	lw	t6,-464(s2)
	lw	t0,-460(s2)
	mulh	a0,a5,a0
	srai	a3,a3,6
	srai	a5,a5,31
	lw	t5,-456(s2)
	lw	t2,-452(s2)
	lw	t1,-468(s2)
	lw	a7,1208(s2)
	lw	a1,1216(s2)
	sub	a3,a3,a4
	sw	a6,-360(s0)
	srai	a0,a0,6
	lw	a6,1212(s2)
	lbu	a4,184(s1)
	sub	a0,a0,a5
	add	a2,s1,a2
	li	a5,40960
	lw	a2,-1368(a2)
	addi	a5,a5,-1944
	add	a5,s1,a5
	sb	t4,-352(s0)
	sb	t3,-351(s0)
	sw	t6,-348(s0)
	sw	t0,-344(s0)
	sw	t5,-340(s0)
	sw	t2,-336(s0)
	sw	t1,-332(s0)
	sw	a7,-324(s0)
	sw	a6,-320(s0)
	sw	a1,-316(s0)
	sw	a3,-64(s0)
	sb	a4,-328(s0)
	sw	a5,-68(s0)
	sw	s5,-356(s0)
	sw	s3,-312(s0)
	sw	a0,-60(s0)
	li	s5,32768
	sw	a2,-56(s0)
	add	s5,s1,s5
	call	__floatsisf
	sw	a0,1520(s5)
	lw	a5,-440(s2)
	li	s3,4096
	add	s3,s5,s3
	sw	a5,-1072(s3)
	lw	a5,-436(s2)
	sw	a5,-1068(s3)
	lw	a0,152(s1)
	call	__floatsisf
	sw	a0,1516(s5)
	lw	a5,1292(s2)
	li	a4,2
	li	a0,32768
	sw	a5,-992(s3)
	lw	a5,1276(s2)
	addi	a0,a0,992
	add	a0,s1,a0
	sw	a5,-1008(s3)
	lw	a5,1272(s2)
	sw	a4,-996(s3)
	sw	a5,-1012(s3)
	lw	a5,864(s1)
	sw	a5,1028(s5)
	call	initRcSequence
	sw	a0,1256(s2)
	lw	a5,28(s1)
	lw	a0,24(s1)
	addi	a1,s0,-360
	lw	a5,4(a5)
	jalr	a5
	mv	s3,a0
	bne	a0,zero,.L1779
	lw	a5,28(s1)
	lla	a0,h265AdapCallback_encodeDone
	lla	a1,h265AdapCallback_checkBitstreamBufIsFull
	lla	a2,h265AdapCallback_updateEncodeParamImmediately
	lla	a3,h265AdapCallback_writeSliceHeader
	lla	a4,h265AdapCallback_insertFrame
	sw	a0,40(s1)
	sw	a1,32(s1)
	sw	a2,36(s1)
	sw	a3,44(s1)
	sw	a4,48(s1)
	lw	a5,24(a5)
	lw	a0,24(s1)
	mv	a2,s1
	addi	a1,s1,32
	jalr	a5
	lw	a0,-352(s2)
	beq	a0,zero,.L1780
.L1718:
	li	s5,256
	mv	a2,s5
	li	a1,0
	li	s2,16384
	add	s2,s1,s2
	call	memset
	lw	a5,-352(s2)
	sw	zero,-340(s2)
	sw	zero,-344(s2)
	add	a4,a5,s5
	sw	a5,-348(s2)
	sw	a5,-360(s2)
	sw	a4,-356(s2)
	mv	a0,s1
	call	H265InitVPS
	sw	a0,696(s2)
	mv	a0,s1
	call	H265InitSPS
	sw	a0,688(s2)
	mv	a0,s1
	call	H265InitPPS
	lw	a5,696(s2)
	lw	a4,688(s2)
	sw	a0,692(s2)
	add	a5,a5,a4
	add	a5,a5,a0
	sw	a5,-340(s2)
	bgtu	a5,s5,.L1781
.L1720:
	mv	a0,s1
	call	h265UpdateSeiInfo
	lw	a5,0(s4)
	li	s2,3
	bleu	a5,s2,.L1782
.L1662:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1783
	lw	ra,412(sp)
	lw	s0,408(sp)
	lw	s1,404(sp)
	lw	s2,400(sp)
	lw	s4,392(sp)
	lw	s5,388(sp)
	lw	s6,384(sp)
	lw	s7,380(sp)
	mv	a0,s3
	lw	s3,396(sp)
	addi	sp,sp,416
	jr	ra
.L1771:
	li	a5,20480
	sw	a0,232(s1)
	add	a5,s1,a5
	li	a4,5
	sw	a4,-2032(a5)
	lw	a0,52(s1)
	lla	s6,kmalloc_caches
	bne	a0,zero,.L1688
.L1772:
	lw	a0,32(s6)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,252
	call	kmalloc_trace
	sw	a0,52(s1)
	bne	a0,zero,.L1688
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L1784
.L1672:
	li	s3,-1
	j	.L1662
.L1764:
	lw	a4,-1292(a5)
	sw	a4,12(s2)
	lw	a5,-1288(a5)
	sw	a5,16(s2)
	j	.L1664
.L1765:
	lw	a4,172(s1)
	li	a3,958464
	addi	a3,a3,1535
	slli	a4,a4,6
	li	a5,64
	ble	a4,a3,.L1666
	li	a5,1172811776
	addi	a5,a5,627
	mulh	a5,a4,a5
	srai	a4,a4,31
	srai	a5,a5,12
	sub	a5,a5,a4
.L1666:
	li	a4,16384
	add	a4,s1,a4
	sw	a5,-504(a4)
	j	.L1665
.L1774:
	lw	a4,-436(a4)
	li	a3,36864
	mul	a4,a5,a4
	ble	a4,a3,.L1785
	li	a3,122880
	bgt	a4,a3,.L1692
	li	a4,60
	sw	a4,180(s1)
	j	.L1690
.L1713:
	lw	a5,-1644(a5)
	bne	a5,zero,.L1712
	lw	a2,-624(a4)
	lw	a5,-620(a4)
	li	a0,40960
	addi	a2,a2,31
	addi	a5,a5,127
	andi	a2,a2,-32
	andi	a5,a5,-128
	addi	a0,a0,-1664
	addi	a3,a3,-4
	li	a4,3
	mul	a2,a2,a5
	add	a0,s1,a0
	bgtu	a3,a4,.L1786
.L1715:
	lla	a7,.LC145
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	addi	a1,s1,116
	call	PallocOneIonBuf
	bne	a0,zero,.L1787
	li	s2,40960
	add	s2,s1,s2
	lw	a2,-1660(s2)
	lw	a0,-1644(s2)
	li	a1,128
	call	memset
	lw	a2,-1656(s2)
	lw	a1,-1644(s2)
	li	a3,4
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a5,24(s1)
	li	a4,16384
	lw	a3,-1656(s2)
	add	a5,a5,a4
	lw	a4,712(a5)
	add	a4,a4,a3
	sw	a4,712(a5)
	j	.L1712
.L1676:
	li	a4,135168
	addi	a4,a4,1040
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	bne	a5,a4,.L1677
	lw	a5,60(s2)
	bne	a5,zero,.L1788
.L1679:
	lw	a5,128(s6)
	li	a1,1
	mv	a0,s7
	jalr	a5
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	j	.L1677
.L1777:
	li	a4,4096
	add	a4,s1,a4
	lbu	a4,1741(a4)
	addi	s2,s1,896
	bne	a4,zero,.L1741
	li	a3,1
	mv	a5,a3
	mv	a2,a3
.L1711:
	li	a4,4096
	sw	a3,888(s1)
	add	a4,s1,a4
	sb	a5,1740(a4)
	lw	a5,872(s1)
	sb	a2,893(s1)
	sb	a2,892(s1)
	mv	a0,s1
	sw	a5,884(s1)
	li	a1,0
	call	h265InitRps
	li	a0,4096
	addi	a0,a0,1744
	li	a2,4096
	mv	a1,s2
	add	a0,s1,a0
	addi	a2,a2,844
	call	memcpy
	j	.L1710
.L1780:
	lw	a0,32(s6)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,256
	call	kmalloc_trace
	sw	a0,-352(s2)
	bne	a0,zero,.L1718
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1720
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1374
	lla	a3,.LANCHOR0+784
	lla	a2,.LC12
	lla	a0,.LC218
	call	_printk
	j	.L1720
.L1705:
	lw	a4,1204(a4)
	li	a5,135168
	addi	a5,a5,15
	bgtu	a4,a5,.L1706
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L1789
.L1701:
	li	s3,3
	j	.L1662
.L1775:
	lw	a3,0(s4)
	li	a4,6
	bgtu	a3,a4,.L1701
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+764
	li	a4,552
	lla	a2,.LC12
	lla	a0,.LC215
	call	_printk
	lw	a4,0(s4)
	j	.L1702
.L1785:
	li	a4,30
	sw	a4,180(s1)
	j	.L1690
.L1741:
	li	a3,2
	mv	a2,a3
	j	.L1711
.L1692:
	li	a3,245760
	ble	a4,a3,.L1790
	li	a3,552960
	bgt	a4,a3,.L1694
	li	a4,90
	sw	a4,180(s1)
	j	.L1690
.L1786:
	srli	a2,a2,1
	j	.L1715
.L1790:
	li	a4,63
	sw	a4,180(s1)
	j	.L1690
.L1766:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L1672
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1417
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC204
	call	_printk
	li	s3,-1
	j	.L1662
.L1694:
	li	a3,983040
	bgt	a4,a3,.L1695
	li	a4,93
	sw	a4,180(s1)
	j	.L1690
.L1703:
	lw	a4,0(s4)
	li	a3,5
	bleu	a4,a3,.L1791
.L1702:
	li	a5,6
	bgtu	a4,a5,.L1701
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1279
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC216
	call	_printk
	li	s3,3
	j	.L1662
.L1767:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L1672
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1411
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC205
	call	_printk
	li	s3,-1
	j	.L1662
.L1699:
	lw	a3,0(s4)
	li	a4,6
	bgtu	a3,a4,.L1701
	li	a4,16384
	add	a4,s1,a4
	lw	a6,-436(a4)
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a4,732(a4)
	lw	a1,24(a3)
	lla	a2,.LC12
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+764
	li	a4,475
	lla	a0,.LC211
	call	_printk
	lw	a4,0(s4)
	j	.L1702
.L1695:
	li	a3,2228224
	bgt	a4,a3,.L1696
	li	a4,120
	sw	a4,180(s1)
	j	.L1690
.L1781:
	lw	a3,0(s4)
	li	a4,6
	bgtu	a3,a4,.L1720
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-1356
	lla	a3,.LANCHOR0+784
	lla	a2,.LC12
	lla	a0,.LC219
	call	_printk
	j	.L1720
.L1696:
	li	a3,8912896
	bgt	a4,a3,.L1697
	li	a4,150
	sw	a4,180(s1)
	j	.L1690
.L1779:
	lw	a0,1208(s2)
	call	BitStreamDestroy
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1672
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1235
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC217
	call	_printk
	li	s3,-1
	j	.L1662
.L1769:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1672
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1382
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC207
	call	_printk
	li	s3,-1
	j	.L1662
.L1697:
	li	a4,180
	sw	a4,180(s1)
	j	.L1690
.L1776:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1701
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,544
	lla	a3,.LANCHOR0+764
	lla	a2,.LC12
	lla	a0,.LC214
	call	_printk
	lw	a4,0(s4)
	j	.L1702
.L1787:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1672
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1256
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC146
	call	_printk
	li	s3,-1
	j	.L1662
.L1783:
	sw	s8,376(sp)
	call	__stack_chk_fail
.L1773:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1672
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1292
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC210
	call	_printk
	li	s3,-1
	j	.L1662
.L1770:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-1377
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC208
	call	_printk
	lw	a0,1208(s2)
	lw	a6,36(a0)
	j	.L1683
.L1791:
	li	a4,16384
	add	a4,s1,a4
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a6,-436(a4)
	lw	a1,20(a3)
	li	a4,483
	lla	a3,.LANCHOR0+764
	lla	a2,.LC12
	lla	a0,.LC212
	call	_printk
	lw	a4,0(s4)
	j	.L1702
.L1778:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1267
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC143
	call	_printk
	j	.L1714
.L1768:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,8192
	addi	a4,a4,-1402
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC206
	call	_printk
	j	.L1680
.L1782:
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,12(s5)
	li	a4,8192
	addi	a4,a4,-1217
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC34
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s2,.L1792
.L1725:
	li	s2,16384
	add	s2,s1,s2
	lw	a4,1448(s2)
	bne	a4,zero,.L1726
	li	s6,3
	bgtu	a5,s6,.L1662
	lw	a1,12(s5)
	li	a4,8192
	addi	a4,a4,-1192
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC221
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s6,.L1793
.L1727:
	li	a4,16384
	add	a4,s1,a4
	lbu	a3,1453(a4)
	bne	a3,zero,.L1662
	lw	a3,1448(a4)
	li	a4,4
	beq	a3,a4,.L1662
.L1733:
	li	a4,3
	bgtu	a5,a4,.L1662
	li	a5,24576
	add	a5,s1,a5
	lw	a7,-1228(a5)
	lw	a6,-1232(a5)
	lw	a1,12(s5)
	lw	a5,-1224(a5)
	li	a4,8192
	addi	a4,a4,-1144
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC228
	call	_printk
	j	.L1662
.L1789:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,534
	lla	a3,.LANCHOR0+764
	lla	a2,.LC12
	lla	a0,.LC213
	call	_printk
	lw	a4,0(s4)
	j	.L1702
.L1784:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1300
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC209
	call	_printk
	li	s3,-1
	j	.L1662
.L1792:
	lw	a7,172(s1)
	li	a5,1000
	lw	a3,152(s1)
	div	a7,a7,a5
	lw	a6,180(s1)
	lw	a5,176(s1)
	lw	a1,12(s5)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-1216
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC35
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s2,.L1725
	li	s7,20480
	add	s7,s1,s7
	lw	a3,-1804(s7)
	lw	a5,864(s1)
	lw	a7,872(s1)
	lw	a6,880(s1)
	lw	a1,12(s5)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-1211
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC36
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s2,.L1725
	li	a5,4096
	add	a5,s1,a5
	li	s6,16384
	lbu	a3,1741(a5)
	add	s6,s1,s6
	lw	a5,1292(s6)
	lw	a7,-2012(s7)
	lw	a1,12(s5)
	lw	a6,-604(s6)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-1206
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC37
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s2,.L1725
	lw	a4,1232(s6)
	lw	a5,-624(s6)
	lw	a7,-616(s6)
	lw	a6,-620(s6)
	sw	a4,4(sp)
	lw	a3,-612(s6)
	lw	a1,12(s5)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-1200
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC220
	call	_printk
	lw	a5,0(s4)
	j	.L1725
.L1726:
	li	a3,4
	beq	a4,a3,.L1728
	li	a4,3
	bgtu	a5,a4,.L1662
	lw	a4,1280(s2)
	lw	a5,1504(s2)
	lw	a7,1512(s2)
	lw	a6,1508(s2)
	sw	a4,16(sp)
	lw	a3,1284(s2)
	lw	a1,12(s5)
	li	a4,8192
	sw	a3,12(sp)
	lw	a3,1272(s2)
	addi	a4,a4,-1180
	lla	a2,.LC12
	sw	a3,8(sp)
	lw	a3,1276(s2)
	sw	a3,4(sp)
	lw	a0,1292(s2)
	lla	a3,.LANCHOR0+752
	sw	a0,0(sp)
	lla	a0,.LC223
	call	_printk
	lw	a5,0(s4)
.L1728:
	li	s6,3
	bgtu	a5,s6,.L1662
	li	s2,16384
	add	s2,s1,s2
	lw	a5,1208(s2)
	lw	a3,160(s1)
	lw	a1,12(s5)
	lw	a6,56(a5)
	lw	a7,44(a5)
	lw	a5,1232(s2)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-1171
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC43
	call	_printk
	lw	a5,0(s4)
	lbu	a6,1453(s2)
	bgtu	a5,s6,.L1727
	lw	a5,1448(s2)
	lw	a1,12(s5)
	li	a4,8192
	addi	a4,a4,-1164
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC224
	call	_printk
	lbu	a4,1453(s2)
	lw	a5,0(s4)
	beq	a4,zero,.L1731
	bgtu	a5,s6,.L1662
	lbu	a4,1465(s2)
	lbu	a5,1454(s2)
	lbu	a7,1456(s2)
	lbu	a6,1455(s2)
	sw	a4,32(sp)
	lbu	a3,1464(s2)
	lw	a1,12(s5)
	li	a4,8192
	sw	a3,28(sp)
	lbu	a3,1463(s2)
	addi	a4,a4,-1161
	lla	a2,.LC12
	sw	a3,24(sp)
	lbu	a3,1462(s2)
	sw	a3,20(sp)
	lbu	a0,1461(s2)
	lla	a3,.LANCHOR0+752
	sw	a0,16(sp)
	lbu	t1,1460(s2)
	lla	a0,.LC225
	sw	t1,12(sp)
	lbu	t1,1459(s2)
	sw	t1,8(sp)
	lbu	t1,1458(s2)
	sw	t1,4(sp)
	lbu	t1,1457(s2)
	sw	t1,0(sp)
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s6,.L1662
	lbu	a4,1477(s2)
	lbu	a5,1466(s2)
	lbu	a7,1468(s2)
	lbu	a6,1467(s2)
	sw	a4,32(sp)
	lbu	a3,1476(s2)
	lw	a1,12(s5)
	li	a4,8192
	sw	a3,28(sp)
	lbu	a3,1475(s2)
	addi	a4,a4,-1156
	lla	a2,.LC12
	sw	a3,24(sp)
	lbu	a3,1474(s2)
	sw	a3,20(sp)
	lbu	a0,1473(s2)
	lla	a3,.LANCHOR0+752
	sw	a0,16(sp)
	lbu	t1,1472(s2)
	lla	a0,.LC226
	sw	t1,12(sp)
	lbu	t1,1471(s2)
	sw	t1,8(sp)
	lbu	t1,1470(s2)
	sw	t1,4(sp)
	lbu	t1,1469(s2)
	sw	t1,0(sp)
	call	_printk
	lw	a5,0(s4)
.L1731:
	li	a4,16384
	add	a4,s1,a4
	lw	a2,1448(a4)
	li	a3,4
	bne	a2,a3,.L1733
	li	a3,3
	bgtu	a5,a3,.L1662
	lw	a5,1504(a4)
	lw	a7,1512(a4)
	lw	a6,1508(a4)
	lw	a1,12(s5)
	li	a4,8192
	addi	a4,a4,-1149
	lla	a3,.LANCHOR0+752
	lla	a2,.LC12
	lla	a0,.LC227
	call	_printk
	lw	a5,0(s4)
	j	.L1733
.L1793:
	lw	a5,1304(s2)
	lw	a7,1244(s2)
	lw	a6,1240(s2)
	sw	a5,20(sp)
	lw	a4,1280(s2)
	lw	a5,152(s1)
	lw	a1,12(s5)
	sw	a4,16(sp)
	lw	a3,1284(s2)
	li	a4,8192
	addi	a4,a4,-1191
	sw	a3,12(sp)
	lw	a3,1272(s2)
	lla	a2,.LC12
	sw	a3,8(sp)
	lw	a0,1276(s2)
	lla	a3,.LANCHOR0+752
	sw	a0,4(sp)
	lw	t1,1248(s2)
	lla	a0,.LC222
	sw	t1,0(sp)
	call	_printk
	lw	a5,0(s4)
	j	.L1728
	.size	H265Init, .-H265Init
	.align	1
	.globl	h265SmartUpdateRcParamToVencRc
	.type	h265SmartUpdateRcParamToVencRc, @function
h265SmartUpdateRcParamToVencRc:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	lw	s2,24(a1)
	li	a5,20480
	li	a4,4096
	add	a5,s2,a5
	lw	a3,-884(a5)
	add	a4,a0,a4
	mv	s3,a0
	sw	a3,-888(a4)
	lw	a4,-876(a5)
	beq	a4,zero,.L1795
	lw	a4,-1348(a5)
	snez	a4,a4
.L1795:
	li	s1,4096
	add	s1,s3,s1
	sw	a4,-884(s1)
	lw	s4,52(a1)
	li	a0,4096
	addi	a0,a0,-800
	addi	a1,s4,88
	add	a0,s3,a0
	li	a2,20
	call	memcpy
	li	a0,4096
	addi	a0,a0,-780
	addi	a1,s4,108
	add	a0,s3,a0
	li	a2,20
	call	memcpy
	li	a5,20480
	add	a5,s2,a5
	lw	a4,-872(a5)
	sw	a4,-900(s1)
	lw	a4,-1288(a5)
	sw	a4,-896(s1)
	lw	a4,-868(a5)
	sw	a4,-904(s1)
	lw	a4,-1252(a5)
	sw	a4,-832(s1)
	lw	a4,-1256(a5)
	sw	a4,-836(s1)
	lw	a4,-1260(a5)
	sw	a4,-840(s1)
	lw	a4,-1264(a5)
	sw	a4,-844(s1)
	lw	a4,-1244(a5)
	sw	a4,-824(s1)
	lw	a4,-1248(a5)
	sw	a4,-828(s1)
	lw	a4,-812(a5)
	sw	a4,-872(s1)
	lw	a4,-808(a5)
	sw	a4,-868(s1)
	lw	a4,-780(a5)
	sw	a4,-864(s1)
	lw	a4,-840(a5)
	sw	a4,-860(s1)
	lw	a4,-800(a5)
	sw	a4,-856(s1)
	lw	a4,-796(a5)
	sw	a4,-848(s1)
	lw	a5,-772(a5)
	sw	a5,-852(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.size	h265SmartUpdateRcParamToVencRc, .-h265SmartUpdateRcParamToVencRc
	.align	1
	.globl	h265VencRcUpdateRcParamToSmart
	.type	h265VencRcUpdateRcParamToSmart, @function
h265VencRcUpdateRcParamToSmart:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a4,4096
	add	a0,a0,a4
	lw	a5,24(a1)
	lw	a4,-876(a0)
	li	a3,20480
	add	a5,a5,a3
	sw	a4,-880(a5)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	h265VencRcUpdateRcParamToSmart, .-h265VencRcUpdateRcParamToSmart
	.align	1
	.globl	H265AdaptiveQpLimitLow
	.type	H265AdaptiveQpLimitLow, @function
H265AdaptiveQpLimitLow:
	addi	sp,sp,-16
	sw	s2,0(sp)
	li	s2,36864
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	add	s2,a0,s2
	mv	s1,a0
	lw	a1,.LC229
	lw	a0,1940(s2)
	call	__mulsf3
	lw	a1,.LC229
	call	__mulsf3
	call	__fixsfsi
	lw	a7,152(s1)
	lw	a5,1416(s2)
	li	a3,1374388224
	li	a4,16384
	mul	a5,a7,a5
	add	a4,s1,a4
	addi	a3,a3,1311
	lw	a6,1308(a4)
	lw	a1,1312(a4)
	mulh	a4,a5,a3
	srai	a5,a5,31
	srai	a4,a4,5
	sub	a5,a4,a5
	ble	a5,a0,.L1803
	lw	a4,1404(s2)
	mul	a4,a7,a4
	mulh	a2,a4,a3
	srai	a4,a4,31
	srai	a2,a2,5
	sub	a4,a2,a4
	ble	a4,a0,.L1804
	lw	a5,1436(s2)
.L1805:
	add	a6,a6,a5
	li	a4,10
	bge	a6,a4,.L1808
	mv	a6,a4
.L1808:
	li	a4,50
	ble	a6,a4,.L1809
	mv	a6,a4
.L1809:
	add	a1,a1,a5
	li	a5,10
	bge	a1,a5,.L1810
	mv	a1,a5
.L1810:
	li	a5,50
	ble	a1,a5,.L1803
	mv	a1,a5
.L1803:
	li	a5,16384
	add	s1,s1,a5
	sw	a6,1276(s1)
	sw	a1,1284(s1)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L1804:
	lw	a5,1408(s2)
	mul	a5,a7,a5
	mulh	a4,a5,a3
	srai	a5,a5,31
	srai	a4,a4,5
	sub	a5,a4,a5
	bgt	a5,a0,.L1813
	lw	a5,1412(s2)
	mul	a5,a7,a5
	mulh	a3,a5,a3
	srai	a5,a5,31
	srai	a3,a3,5
	sub	a3,a3,a5
	ble	a3,a0,.L1807
	lw	a5,1444(s2)
	j	.L1805
.L1813:
	lw	a5,1440(s2)
	j	.L1805
.L1807:
	lw	a5,1448(s2)
	j	.L1805
	.size	H265AdaptiveQpLimitLow, .-H265AdaptiveQpLimitLow
	.align	1
	.globl	H265AdaptiveQpLimitUp
	.type	H265AdaptiveQpLimitUp, @function
H265AdaptiveQpLimitUp:
	addi	sp,sp,-16
	sw	s2,0(sp)
	li	s2,36864
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	add	s2,a0,s2
	mv	s1,a0
	lw	a1,.LC229
	lw	a0,1940(s2)
	call	__mulsf3
	lw	a1,.LC229
	call	__mulsf3
	call	__fixsfsi
	lw	a7,152(s1)
	lw	a5,1420(s2)
	li	a3,1374388224
	li	a4,16384
	mul	a5,a7,a5
	add	a4,s1,a4
	addi	a3,a3,1311
	lw	a6,1316(a4)
	lw	a1,1320(a4)
	mulh	a4,a5,a3
	srai	a5,a5,31
	srai	a4,a4,5
	sub	a5,a4,a5
	bge	a5,a0,.L1815
	lw	a4,1432(s2)
	mul	a4,a7,a4
	mulh	a2,a4,a3
	srai	a4,a4,31
	srai	a2,a2,5
	sub	a4,a2,a4
	bge	a4,a0,.L1816
	lw	a5,1464(s2)
.L1817:
	add	a6,a6,a5
	li	a4,10
	bge	a6,a4,.L1820
	mv	a6,a4
.L1820:
	li	a4,50
	ble	a6,a4,.L1821
	mv	a6,a4
.L1821:
	add	a1,a1,a5
	li	a5,10
	bge	a1,a5,.L1822
	mv	a1,a5
.L1822:
	li	a5,50
	ble	a1,a5,.L1815
	mv	a1,a5
.L1815:
	li	a5,16384
	add	s1,s1,a5
	sw	a6,1272(s1)
	sw	a1,1280(s1)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L1816:
	lw	a5,1428(s2)
	mul	a5,a7,a5
	mulh	a4,a5,a3
	srai	a5,a5,31
	srai	a4,a4,5
	sub	a5,a4,a5
	blt	a5,a0,.L1825
	lw	a5,1424(s2)
	mul	a5,a7,a5
	mulh	a3,a5,a3
	srai	a5,a5,31
	srai	a3,a3,5
	sub	a3,a3,a5
	bge	a3,a0,.L1819
	lw	a5,1456(s2)
	j	.L1817
.L1825:
	lw	a5,1460(s2)
	j	.L1817
.L1819:
	lw	a5,1452(s2)
	j	.L1817
	.size	H265AdaptiveQpLimitUp, .-H265AdaptiveQpLimitUp
	.section	.rodata.str1.4
	.align	2
.LC230:
	.string	"instBRFactor: %d, deltaQp: %d"
	.align	2
.LC231:
	.string	"Frm: %d, scene: %d, moving: %d, i_min_qp: %d, p_min_qp: %d, lastMinQp: %d,%d"
	.text
	.align	1
	.globl	H265SmartQpLimitDown
	.type	H265SmartQpLimitDown, @function
H265SmartQpLimitDown:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	lw	s4,24(a0)
	li	s2,20480
	add	s2,s4,s2
	lw	a5,-1348(s2)
	beq	a5,zero,.L1826
	sw	s1,20(sp)
	lw	a4,-1288(s2)
	li	a5,1
	mv	s1,a0
	bleu	a4,a5,.L1862
	li	a5,36864
	add	a5,a0,a5
	sw	s3,12(sp)
	lw	a0,1940(a5)
	lw	a1,.LC229
	call	__mulsf3
	lw	a1,.LC229
	call	__mulsf3
	mv	s3,a0
	lw	a0,152(s1)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	lw	a1,.LC110
	call	__mulsf3
	call	__fixunssfsi
	lw	a3,-1268(s2)
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1312(a5)
	mv	s3,a0
	bleu	a3,a0,.L1863
	lw	s3,52(s1)
	sw	a4,1284(a5)
	lw	a2,-836(s2)
	lw	a3,1308(a5)
	bne	a2,zero,.L1838
	lw	a1,-1344(s2)
	li	a2,3
	bne	a1,a2,.L1838
	lw	a1,-1312(s2)
	lw	a2,-816(s2)
	mv	a0,a1
	addi	a2,a2,1
	bgtu	a1,a4,.L1864
	bltu	a2,a0,.L1865
.L1840:
	bltu	a1,a4,.L1866
.L1841:
	mv	a4,a2
	bgtu	a2,a1,.L1867
.L1842:
	li	a2,20480
	sw	a4,1284(a5)
	add	a5,s4,a2
	lw	a4,-820(a5)
	lw	a1,108(s3)
	li	a2,1
	lw	a5,-1308(a5)
	add	a4,a4,a2
	bleu	a1,a2,.L1843
.L1861:
	mv	a2,a5
	bgtu	a5,a3,.L1868
	bltu	a2,a4,.L1869
.L1850:
	bltu	a5,a3,.L1870
.L1851:
	mv	a3,a2
	bgtu	a2,a5,.L1871
.L1848:
	li	s2,16384
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	s2,s1,s2
	sw	a3,1276(s2)
	li	a5,2
	bgtu	a4,a5,.L1853
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1108
	lla	a3,.LANCHOR0+804
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	a5,20480
	li	a4,4096
	add	a5,s4,a5
	add	a4,s4,a4
	lw	a3,-840(a5)
	lw	a7,-816(a5)
	lw	a6,-820(a5)
	lw	a1,564(a4)
	lw	a2,108(s3)
	lw	a5,1284(s2)
	lw	a4,1276(s2)
	lla	a0,.LC231
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a3,1276(s2)
	j	.L1853
.L1838:
	li	a5,16384
	add	a5,s1,a5
	sw	a3,1276(a5)
.L1853:
	li	a5,20480
	add	a5,s4,a5
	li	a4,16384
	sw	a3,-820(a5)
	add	s1,s1,a4
	lw	a4,1284(s1)
	sw	a4,-816(a5)
	lw	s1,20(sp)
	lw	s3,12(sp)
.L1826:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1862:
	li	a5,16384
	add	a5,a0,a5
	lw	a4,1276(a5)
	sw	a4,-820(s2)
	lw	a5,1284(a5)
	sw	a5,-816(s2)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1863:
	sw	s5,4(sp)
	beq	a3,a0,.L1872
	addi	a5,a3,1
	beq	a5,a0,.L1873
	addi	a5,a3,2
	beq	a5,a0,.L1874
	addi	a3,a3,3
	li	s5,0
	bgtu	a3,a0,.L1832
	lw	s5,-1228(s2)
	j	.L1832
.L1872:
	lw	s5,-1240(s2)
.L1832:
	add	a4,s5,a4
	li	a5,10
	bge	a4,a5,.L1835
	mv	a4,a5
.L1835:
	li	a5,16384
	add	a5,s1,a5
	lw	a5,1320(a5)
	ble	a4,a5,.L1836
	mv	a4,a5
.L1836:
	li	a3,16384
	add	a3,s1,a3
	li	a5,20480
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	add	a5,s4,a5
	sw	a4,1284(a3)
	sw	a4,-816(a5)
	li	a5,2
	bleu	a2,a5,.L1875
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	lw	s5,4(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1871:
	mv	a3,a5
	j	.L1848
.L1870:
	mv	a5,a3
	j	.L1851
.L1869:
	mv	a2,a4
	bgeu	a5,a3,.L1851
	j	.L1870
.L1868:
	mv	a2,a3
	bgeu	a2,a4,.L1850
	j	.L1869
.L1867:
	mv	a4,a1
	j	.L1842
.L1866:
	mv	a1,a4
	j	.L1841
.L1865:
	mv	a2,a0
	bgeu	a1,a4,.L1841
	j	.L1866
.L1864:
	mv	a0,a4
	bgeu	a2,a0,.L1840
	j	.L1865
.L1874:
	lw	s5,-1232(s2)
	j	.L1832
.L1843:
	addi	a5,a5,-1
	j	.L1861
.L1873:
	lw	s5,-1236(s2)
	j	.L1832
.L1875:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1087
	lla	a3,.LANCHOR0+804
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	mv	a2,s5
	mv	a1,s3
	lla	a0,.LC230
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s1,20(sp)
	lw	s3,12(sp)
	lw	s5,4(sp)
	j	.L1826
	.size	H265SmartQpLimitDown, .-H265SmartQpLimitDown
	.align	1
	.globl	H265AdaptiveQpFunc
	.type	H265AdaptiveQpFunc, @function
H265AdaptiveQpFunc:
	addi	sp,sp,-80
	sw	s2,64(sp)
	li	s2,36864
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	ra,76(sp)
	addi	s0,sp,80
	add	s2,a0,s2
	lw	a5,1392(s2)
	li	a4,1
	mv	s1,a0
	beq	a5,a4,.L1911
	li	a4,2
	beq	a5,a4,.L1912
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	addi	sp,sp,80
	jr	ra
.L1912:
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	lw	a1,.LC229
	lw	a0,1940(s2)
	call	__mulsf3
	lw	a1,.LC229
	call	__mulsf3
	lw	a1,.LC11
	call	__mulsf3
	mv	s3,a0
	lw	a0,152(s1)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	lw	s9,1404(s2)
	mv	s8,a0
	li	s3,16384
	mv	a0,s9
	call	__floatsisf
	add	s3,s1,s3
	mv	a1,s8
	lw	s6,1308(s3)
	lw	s7,1312(s3)
	lw	s4,1316(s3)
	lw	s5,1320(s3)
	mv	s10,a0
	call	__ltsf2
	bge	a0,zero,.L1907
	sw	s11,28(sp)
	lw	a5,1436(s2)
	lw	s3,1464(s2)
	mv	a0,a5
	sw	a5,-68(s0)
	call	__floatsisf
	mv	s11,a0
	mv	a0,s3
	call	__floatsisf
	mv	a1,s11
	call	__subsf3
	lw	a4,1432(s2)
	mv	s2,a0
	sub	a0,a4,s9
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	mv	s2,a0
	mv	a1,s10
	mv	a0,s8
	call	__subsf3
	mv	a1,a0
	mv	a0,s2
	call	__mulsf3
	mv	a1,s11
	call	__addsf3
	call	__fixsfsi
	lw	a5,-68(s0)
	bge	a0,a5,.L1881
	mv	a0,a5
.L1881:
	mv	a5,s3
	ble	s3,a0,.L1882
	mv	a5,a0
.L1882:
	lw	a4,52(s1)
	li	a3,1
	lw	a4,108(a4)
	bleu	a4,a3,.L1913
	li	a3,2
	beq	a4,a3,.L1914
	li	a3,-3
	mv	a4,a5
	blt	a5,a3,.L1915
.L1894:
	li	a3,15
	bgt	a4,a3,.L1916
.L1895:
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
.L1910:
	li	a3,10
	ble	a5,a3,.L1888
	mv	a5,a3
.L1888:
	li	a3,16384
	add	s6,a4,s6
	li	a2,10
	add	a3,s1,a3
	bge	s6,a2,.L1898
	mv	s6,a2
.L1898:
	li	a2,50
	ble	s6,a2,.L1899
	mv	s6,a2
.L1899:
	sw	s6,1276(a3)
	add	a4,a4,s7
	li	a3,16384
	li	a2,10
	add	a3,s1,a3
	bge	a4,a2,.L1900
	mv	a4,a2
.L1900:
	li	a2,50
	ble	a4,a2,.L1901
	mv	a4,a2
.L1901:
	sw	a4,1284(a3)
	add	s4,a5,s4
	li	a4,16384
	li	a3,10
	add	a4,s1,a4
	bge	s4,a3,.L1902
	mv	s4,a3
.L1902:
	li	a3,50
	ble	s4,a3,.L1903
	mv	s4,a3
.L1903:
	sw	s4,1272(a4)
	li	a3,16384
	add	a5,a5,s5
	li	a4,10
	add	s1,s1,a3
	bge	a5,a4,.L1904
	mv	a5,a4
.L1904:
	li	a4,50
	ble	a5,a4,.L1905
	mv	a5,a4
.L1905:
	sw	a5,1280(s1)
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	addi	sp,sp,80
	jr	ra
.L1911:
	call	H265AdaptiveQpLimitLow
	mv	a0,s1
	call	H265AdaptiveQpLimitUp
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	addi	sp,sp,80
	jr	ra
.L1907:
	sw	s6,1276(s3)
	sw	s7,1284(s3)
	sw	s4,1272(s3)
	sw	s5,1280(s3)
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	addi	sp,sp,80
	jr	ra
.L1913:
	li	a3,-10
	mv	a4,a5
	blt	a5,a3,.L1917
.L1884:
	li	a3,15
	bgt	a4,a3,.L1918
.L1885:
	li	a3,-3
	bge	a5,a3,.L1910
	mv	a5,a3
	j	.L1910
.L1918:
	mv	a4,a3
	j	.L1885
.L1917:
	mv	a4,a3
	j	.L1884
.L1916:
	mv	a4,a3
	j	.L1895
.L1915:
	mv	a4,a3
	j	.L1894
.L1914:
	li	a3,-5
	mv	a4,a5
	bge	a5,a3,.L1890
	mv	a4,a3
.L1890:
	li	a3,15
	ble	a4,a3,.L1891
	mv	a4,a3
.L1891:
	bge	a5,zero,.L1910
	li	a5,-1
	j	.L1910
	.size	H265AdaptiveQpFunc, .-H265AdaptiveQpFunc
	.section	.rodata.str1.4
	.align	2
.LC232:
	.string	"** streamLen = %d, offset = %d, out_buffer_offset = %d"
	.align	2
.LC233:
	.string	"the average bitRate:%dKbits, real bitRate:%dKbits\n"
	.align	2
.LC234:
	.string	"avr_frame_rate:%dfps, real_frame_rate:%dfps\n"
	.align	2
.LC235:
	.string	"real_length:%d, qp:%d\n"
	.align	2
.LC236:
	.string	"%s: %s <%s:%u>: \033[40;31mencoder size is error[%d][%d]\033[0m\n"
	.align	2
.LC237:
	.string	"%s: %s <%s:%u>: F%d sliceQp is %d, it can not be rencoded any more!\n"
	.align	2
.LC238:
	.string	"%s: %s <%s:%u>: F%d has be rencoded %d times, can not be rencoded any more!\n"
	.align	2
.LC242:
	.string	"%s: %s <%s:%u>: Ch[%d] F%d %dbytes is larger %d%% than max %c_Slice(%dbytes), last_qp:%d, next_qp:%d\n"
	.text
	.align	1
	.globl	h265SwitchSuperFrame
	.type	h265SwitchSuperFrame, @function
h265SwitchSuperFrame:
	addi	sp,sp,-144
	sw	ra,140(sp)
	sw	s0,136(sp)
	sw	s2,128(sp)
	sw	s3,124(sp)
	sw	s5,116(sp)
	sw	s6,112(sp)
	sw	s7,108(sp)
	sw	s8,104(sp)
	sw	s10,96(sp)
	sw	s1,132(sp)
	sw	s4,120(sp)
	sw	s9,100(sp)
	sw	s11,92(sp)
	addi	s0,sp,144
	lw	s1,884(a0)
	li	a5,76
	li	s2,16384
	mul	s1,s1,a5
	add	s2,a0,s2
	mv	s8,a0
	lw	a0,1208(s2)
	addi	a5,s8,896
	sw	a5,-72(s0)
	mv	s6,a1
	lw	s4,-440(s2)
	lw	s9,-436(s2)
	mv	s5,a2
	add	s1,a5,s1
	lw	s11,0(s1)
	mv	s10,a3
	call	BitStreamWriteOffset
	mv	s7,a0
	lw	a0,1208(s2)
	addi	s2,s11,-1
	seqz	s2,s2
	call	BitStreamFreeBufferSize
	add	a5,s8,s2
	li	s3,20480
	sw	a5,-76(s0)
	add	a5,s3,a5
	sb	zero,-1968(a5)
	sw	a0,-68(s0)
	li	a5,1
	lw	a1,112(s8)
	beq	s11,a5,.L2042
	li	a2,19
	mv	a0,s6
	add	s3,s8,s3
	call	BitstreamUpdatePackInfo
	lw	a5,-2000(s3)
	srli	s3,a5,3
	beq	a5,zero,.L1921
.L1922:
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	s11,0(s4)
	li	a5,2
	bleu	s11,a5,.L2043
.L1924:
	lw	a4,0(s1)
	li	a5,1
	beq	a4,a5,.L1925
	lw	a5,16(s6)
	ori	a5,a5,1
	sw	a5,16(s6)
.L1925:
	li	a5,16384
	add	a5,s8,a5
	lw	a4,4(s6)
	lw	t5,1352(a5)
	lw	a2,1356(a5)
	slli	a4,a4,3
	add	t5,a4,t5
	srai	a3,a4,31
	add	a3,a3,a2
	sltu	a4,t5,a4
	add	a4,a4,a3
	sw	t5,1352(a5)
	sw	a4,1356(a5)
	lw	t4,4(s6)
	lw	a3,1360(a5)
	lw	a0,1336(a5)
	slli	t4,t4,3
	lw	a2,1340(a5)
	lw	a6,1328(a5)
	add	t4,t4,a3
	li	a3,36864
	lw	a7,1344(a5)
	lw	s7,1332(a5)
	sw	t4,1360(a5)
	add	a3,s8,a3
	li	a1,20480
	lw	s9,1348(a5)
	add	a5,s8,a1
	sw	s5,1992(a3)
	sw	s10,1996(a3)
	sub	a3,s5,a0
	lw	t6,-1792(a5)
	sub	s2,s5,a6
	sub	a5,s10,a2
	sgtu	a2,a3,s5
	sub	a7,s5,a7
	sub	s7,s10,s7
	sub	a5,a5,a2
	sgtu	a2,s2,s5
	sub	s9,s10,s9
	sgtu	a1,a7,s5
	sub	s7,s7,a2
	li	a2,1000
	mul	a2,t6,a2
	sub	s9,s9,a1
	blt	a5,zero,.L2006
	beq	a5,zero,.L2044
.L1926:
	li	a2,999424
	addi	a2,a2,576
	li	a3,0
	mv	a0,s2
	mv	a1,s7
	sw	a7,-96(s0)
	sw	t6,-84(s0)
	sw	t4,-80(s0)
	sw	t5,-92(s0)
	sw	a4,-88(s0)
	call	__divdi3
	lw	t5,-92(s0)
	lw	a4,-88(s0)
	mv	a2,a0
	mv	a3,a1
	mv	a0,t5
	mv	a1,a4
	call	__divdi3
	lw	t6,-84(s0)
	li	a4,274878464
	addi	a4,a4,-557
	mulhu	a4,t6,a4
	lw	t4,-80(s0)
	srai	a5,a1,31
	andi	a5,a5,1023
	add	a0,a5,a0
	sltu	a5,a0,a5
	add	a5,a5,a1
	li	t5,16384
	slli	a5,a5,22
	srli	a0,a0,10
	srli	a4,a4,6
	divu	t4,t4,a4
	add	t5,s8,t5
	or	a5,a5,a0
	sw	a5,1368(t5)
	li	a4,2
	lw	a7,-96(s0)
	srli	t4,t4,10
	sw	t4,1364(t5)
	bleu	s11,a4,.L2045
.L1929:
	li	a4,16384
	add	a4,s8,a4
	sw	zero,1360(a4)
	sw	s5,1336(a4)
	sw	s10,1340(a4)
.L1928:
	li	a4,20480
	sw	a5,144(s8)
	sw	zero,148(s8)
	add	a5,s8,a4
	lw	a5,-1788(a5)
	li	a4,1000
	mul	a4,a5,a4
	blt	s9,zero,.L1930
	beq	s9,zero,.L2046
.L2007:
	li	a4,20480
	add	a4,s8,a4
	lw	a4,1644(a4)
	li	a2,999424
	addi	a2,a2,576
	addi	a4,a4,1
	li	a3,0
	mv	a0,s2
	mv	a1,s7
	sw	a5,-84(s0)
	sw	a4,-80(s0)
	call	__divdi3
	lw	a4,-80(s0)
	li	s9,16384
	add	s9,s8,s9
	divu	a7,a4,a0
	li	a0,999424
	addi	a0,a0,576
	mv	a2,s2
	mv	a3,s7
	mulhu	a1,a4,a0
	sw	a7,1388(s9)
	mul	a0,a4,a0
	call	__moddi3
	li	a7,100
	mulhu	a6,a0,a7
	mv	a3,s7
	mv	a2,s2
	mul	a1,a1,a7
	mul	a0,a0,a7
	add	a1,a1,a6
	call	__divdi3
	lw	a5,-84(s0)
	li	a3,274878464
	addi	a3,a3,-557
	mulhu	a5,a5,a3
	lw	a4,-80(s0)
	lw	a3,1380(s9)
	sw	s5,1344(s9)
	sw	a4,1380(s9)
	sub	a3,a4,a3
	sw	s10,1348(s9)
	sw	a0,1392(s9)
	li	a4,2
	srli	a5,a5,6
	divu	a3,a3,a5
	sw	a3,1384(s9)
	bleu	s11,a4,.L2047
.L1933:
	li	a5,20480
	add	a5,s8,a5
	lw	a4,-1964(a5)
	beq	a4,zero,.L1935
	lw	a4,1644(a5)
	bne	a4,zero,.L1936
.L2000:
	mv	a4,s5
	mv	a3,s10
.L1937:
	sw	a4,8(s6)
	lw	a5,4(s6)
	lw	a4,-68(s0)
	sw	a3,12(s6)
	bge	a4,a5,.L1940
	lw	a3,0(s4)
	li	a4,6
	bleu	a3,a4,.L2048
.L1940:
	lw	a2,8(s6)
	lw	a3,12(s6)
	li	a4,20480
	add	a4,s8,a4
	li	a5,24576
	sw	a2,-1920(a4)
	sw	a3,-1916(a4)
	add	a5,s8,a5
	li	s7,16384
	sw	s5,-1256(a5)
	sw	s10,-1252(a5)
	add	s7,s8,s7
	lw	a5,1256(s7)
	lw	a0,1300(s7)
	add	a0,a0,a5
	sw	a0,1300(s7)
	call	__floatsidf
	lw	a5,4(s1)
	mv	s2,a0
	mv	s5,a1
	addi	a0,a5,1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s2
	mv	a1,s5
	call	__divdf3
	lla	a5,.LC107
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__fixdfsi
	sw	a0,28(s6)
	lw	a5,20(s8)
	bgt	a5,zero,.L1941
	lw	a5,1256(s7)
.L1941:
	sw	a5,24(s6)
	lw	a4,188(s8)
	li	a5,16384
	add	a5,s8,a5
	sw	a4,32(s6)
	lw	a4,-632(a5)
	sw	a4,36(s6)
	lw	a4,4(s1)
	sw	a4,40(s6)
	lw	s11,112(s8)
	ble	s11,s3,.L1942
	lw	s10,1256(a5)
	li	a4,49
	ble	s10,a4,.L2049
.L1942:
	li	s1,20480
	add	s1,s8,s1
	lw	a5,-2004(s1)
	beq	a5,zero,.L1946
	lw	a6,-1976(s1)
	lw	a5,-1984(s1)
	bge	a6,a5,.L1947
	li	a5,16384
	add	a5,s8,a5
	lw	a6,1256(a5)
	li	a5,49
	bgt	a6,a5,.L2050
.L1946:
	li	a5,20480
	add	a5,s8,a5
	li	a4,16384
	sw	zero,-1976(a5)
	sw	zero,-1972(a5)
	add	a5,s8,a4
	lw	a0,1208(a5)
	mv	a1,s6
	call	BitStreamAddOneBitstream
	snez	a0,a0
	neg	a0,a0
.L1919:
	lw	ra,140(sp)
	lw	s0,136(sp)
	lw	s1,132(sp)
	lw	s2,128(sp)
	lw	s3,124(sp)
	lw	s4,120(sp)
	lw	s5,116(sp)
	lw	s6,112(sp)
	lw	s7,108(sp)
	lw	s8,104(sp)
	lw	s9,100(sp)
	lw	s10,96(sp)
	lw	s11,92(sp)
	addi	sp,sp,144
	jr	ra
.L1935:
	lw	a4,-1904(a5)
	beq	a4,zero,.L2000
	lw	a4,1644(a5)
	beq	a4,zero,.L2000
	li	a4,24576
	add	a4,s8,a4
	lw	a2,-1236(a4)
	lw	a3,-1920(a5)
	lw	a1,-1916(a5)
	lw	a4,-1912(a5)
	lw	a0,-1908(a5)
	beq	a2,zero,.L1939
	addi	a2,a2,1
	srai	a5,a2,31
	mul	a0,a0,a2
	mul	a5,a5,a4
	mulhu	a6,a2,a4
	add	a5,a5,a0
	mul	a2,a2,a4
	add	a5,a5,a6
	add	a5,a5,a1
	add	a4,a2,a3
	sltu	a2,a4,a2
	add	a3,a2,a5
	j	.L1937
.L2046:
	bleu	a4,a7,.L2007
.L1930:
	li	a5,2
	bgtu	s11,a5,.L1933
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1186
	lla	a3,.LANCHOR0+828
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	a5,16384
	lw	a1,4(s6)
	add	a5,s8,a5
	lw	a2,1256(a5)
	lla	a0,.LC235
	slli	a1,a1,3
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L1933
.L2044:
	bleu	a2,a3,.L1926
.L2006:
	li	a5,16384
	add	a5,s8,a5
	lw	a5,1368(a5)
	j	.L1928
.L2049:
	li	a3,20480
	add	a3,s8,a3
	lw	a6,-1976(a3)
	lw	a4,-1984(a3)
	blt	a6,a4,.L2051
	lw	a5,-2004(a3)
	beq	a5,zero,.L1946
	mv	a5,a4
.L1947:
	ble	a5,zero,.L1946
.L1991:
	lw	a4,0(s4)
	li	a5,3
	bgtu	a4,a5,.L1946
	li	a5,20480
	add	a5,s8,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a5,1644(a5)
	li	a4,4096
	addi	a4,a4,-1142
	lla	a3,.LANCHOR0+828
	lla	a2,.LC12
	lla	a0,.LC238
	call	_printk
	j	.L1946
.L2042:
	mv	a2,s11
	mv	a0,s6
	add	s3,s8,s3
	call	BitstreamUpdatePackInfo
	lw	s3,-1996(s3)
	beq	s3,zero,.L1921
	srli	s3,s3,3
	j	.L1922
.L1921:
	mul	s4,s4,s9
	slli	s3,s4,1
	add	s3,s3,s4
	srli	s3,s3,1
	j	.L1922
.L1936:
	lw	a3,-1920(a5)
	lw	a4,-1912(a5)
	lw	a2,-1916(a5)
	lw	a5,-1908(a5)
	add	a4,a3,a4
	sltu	a3,a4,a3
	add	a5,a2,a5
	add	a3,a3,a5
	j	.L1937
.L2050:
	lw	a4,0(s4)
	li	a5,3
	bgtu	a4,a5,.L1946
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,1644(s1)
	li	a4,4096
	addi	a4,a4,-1146
	lla	a3,.LANCHOR0+828
	lla	a2,.LC12
	lla	a0,.LC237
	call	_printk
	lw	a5,-1984(s1)
	ble	a5,zero,.L1946
	lw	a6,-1976(s1)
	ble	a5,a6,.L1991
	j	.L1946
.L2051:
	lw	a4,884(s8)
	li	a2,76
	li	a3,1
	mul	a4,a4,a2
	lw	a2,-72(s0)
	add	a4,a2,a4
	lw	a2,0(a4)
	addi	a4,a2,-1
	sw	a2,-84(s0)
	seqz	a4,a4
	beq	a2,a3,.L2052
	lw	s9,1272(a5)
.L1951:
	li	a5,50
	sw	a5,-80(s0)
	blt	s10,s9,.L2053
.L1952:
	add	s7,s8,a4
	li	a5,20480
	add	a5,a5,s7
	li	a3,1
	li	s5,16384
	sb	a3,-1968(a5)
	add	s5,s8,s5
	lw	a5,1448(s5)
	sw	a5,-96(s0)
	beq	a5,a3,.L2054
.L1953:
	mv	a0,s11
	call	__floatsidf
	mv	a5,a0
	mv	a0,s3
	mv	s2,a5
	mv	s5,a1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s2
	mv	a1,s5
	call	__divdf3
	lla	a5,.LC239
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	call	__truncdfsf2
	lw	a1,.LC240
	call	__mulsf3
	call	__fixsfsi
.L1964:
	li	a4,20480
	add	a5,s8,a4
	lw	a3,-1988(a5)
	slli	a5,s10,24
	srai	a5,a5,24
	beq	a3,zero,.L2055
	li	a4,1
	beq	a3,a4,.L2041
	addi	a0,a0,1
.L2041:
	li	a4,4
	bge	a0,a4,.L1972
	mv	a0,a4
.L1972:
	lw	a4,-80(s0)
	add	a5,a5,a0
	andi	a5,a5,0xff
	ble	a5,a4,.L1994
	mv	a5,a4
.L1994:
	li	a4,20480
	lw	a2,-84(s0)
	add	s7,a4,s7
	sb	a5,-1966(s7)
	li	a3,1
	beq	a2,a3,.L2056
	add	a4,s8,a4
	lbu	a2,-1966(a4)
	li	a4,36864
	add	a4,s8,a4
	andi	a5,a5,255
	sw	a2,-948(a4)
	bge	s9,a5,.L2057
	li	a4,16384
	add	a4,s8,a4
	lw	a3,1280(a4)
	sw	a5,1272(a4)
	bge	a3,a5,.L1978
	mv	a3,a5
.L1978:
	sw	a3,1280(a4)
	lw	a3,-96(s0)
	li	a4,1
	beq	a3,a4,.L2058
.L1974:
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L2059
.L1985:
	li	a5,20480
	add	a5,s8,a5
	lw	a0,-2004(a5)
	li	a4,1
	beq	a0,a4,.L1987
	li	a3,2
	beq	a0,a3,.L1988
	li	a4,16384
	sw	zero,-1976(a5)
	sw	zero,-1972(a5)
	add	a5,s8,a4
	lw	a0,1208(a5)
	mv	a1,s6
	call	BitStreamAddOneBitstream
	snez	a0,a0
	neg	a0,a0
.L1990:
	li	a5,20480
	add	a5,s8,a5
	lw	a4,-2008(a5)
	addi	a4,a4,1
	sw	a4,-2008(a5)
	j	.L1919
.L2055:
	li	a3,2
	add	a4,a4,s7
	bge	a0,a3,.L1966
	mv	a0,a3
.L1966:
	lw	a3,-80(s0)
	add	a5,a5,a0
	andi	a5,a5,0xff
	ble	a5,a3,.L1967
	mv	a5,a3
.L1967:
	sb	a5,-1966(a4)
	lw	a4,-84(s0)
	li	a5,1
	beq	a4,a5,.L2060
	li	a5,20480
	add	a5,s8,a5
	lbu	a4,-1966(a5)
	li	a5,36864
	add	a5,s8,a5
	sw	a4,-948(a5)
	j	.L1974
.L2053:
	sw	s9,-80(s0)
	j	.L1952
.L1939:
	add	a4,a3,a4
	sltu	a3,a4,a3
	add	a1,a1,a0
	add	a3,a3,a1
	j	.L1937
.L2054:
	li	a5,36864
	add	a5,s8,a5
	lw	a5,648(a5)
	sw	a4,-72(s0)
	beq	a5,zero,.L1953
	addi	a5,s3,-240
	slli	a0,s11,3
	slli	s2,a5,3
	call	__floatsisf
	lw	a3,-472(s5)
	lw	a5,-476(s5)
	mv	s5,a0
	mul	a5,a5,a3
	slli	a0,a5,8
	call	__floatsisf
	mv	a1,a0
	mv	a0,s5
	call	__divsf3
	sub	a5,s2,s11
	mv	a3,a0
	srai	a0,a5,31
	xor	a5,a0,a5
	sub	a0,a5,a0
	sw	a3,-92(s0)
	call	__floatsisf
	mv	a1,s5
	call	__divsf3
	lw	a5,-96(s0)
	sw	a0,-68(s0)
	lw	a4,-72(s0)
	sw	a5,-104(s0)
	bge	s11,s2,.L1954
	li	a5,-1
	sw	a5,-104(s0)
.L1954:
	li	a3,36864
	add	a3,s8,a3
	li	a5,36864
	lw	a3,680(a3)
	addi	a5,a5,648
	slli	a4,a4,5
	add	a5,s8,a5
	mv	a2,a5
	sw	a5,-100(s0)
	addi	s2,a4,200
	addi	a5,a4,136
	addi	a4,a4,264
	sw	a3,-88(s0)
	sw	a4,-108(s0)
	add	a5,a2,a5
	li	s5,0
	bgt	a3,zero,.L1956
	j	.L1955
.L2061:
	lw	a5,-72(s0)
	lw	a4,-88(s0)
	addi	s5,s5,1
	addi	a5,a5,4
	beq	a4,s5,.L1955
.L1956:
	lw	a1,0(a5)
	lw	a0,-92(s0)
	sw	a5,-72(s0)
	call	__ltsf2
	bge	a0,zero,.L2061
.L1955:
	lw	a5,-88(s0)
	addi	a5,a5,-1
	ble	a5,s5,.L1957
	mv	a5,s5
.L1957:
	slli	a4,a5,2
	lw	a5,-100(s0)
	lw	a0,-68(s0)
	sw	a4,-72(s0)
	add	a5,a5,s2
	add	a5,a5,a4
	lw	a5,0(a5)
	li	s2,0
	mv	a1,a5
	mv	s5,a5
	call	__gtsf2
	ble	a0,zero,.L2033
.L1960:
	lw	a0,-68(s0)
	mv	a1,s5
	addi	s2,s2,1
	call	__subsf3
	mv	a1,s5
	sw	a0,-68(s0)
	call	__gtsf2
	bgt	a0,zero,.L1960
	mv	a0,s2
	call	__floatsisf
	mv	s2,a0
.L1958:
	lw	a4,-108(s0)
	lw	a5,-100(s0)
	mv	a1,s2
	add	a5,a5,a4
	lw	a4,-72(s0)
	add	a5,a5,a4
	lw	s5,0(a5)
	mv	a0,s5
	call	__ltsf2
	blt	a0,zero,.L1962
	mv	s5,s2
.L1962:
	mv	a0,s5
	call	__fixsfsi
	lw	a5,-104(s0)
	mul	a0,a0,a5
	j	.L1964
.L2052:
	lw	s9,1280(a5)
	j	.L1951
.L1988:
	li	a3,16384
	add	a3,s8,a3
	sw	zero,1720(a3)
	sb	a4,1716(a3)
	lw	a4,-1976(a5)
	addi	a4,a4,1
	sw	a4,-1976(a5)
	j	.L1990
.L1987:
	lw	a4,-1976(a5)
	sw	a0,-1972(a5)
	addi	a4,a4,1
	sw	a4,-1976(a5)
	j	.L1990
.L2060:
	li	a5,20480
	add	a5,s8,a5
	lbu	a4,-1965(a5)
	li	a5,36864
	add	a5,s8,a5
	sw	a4,-936(a5)
	j	.L1974
.L2056:
	add	a4,s8,a4
	lbu	a3,-1965(a4)
	li	a4,36864
	add	a4,s8,a4
	andi	a5,a5,255
	sw	a3,-936(a4)
	bge	s9,a5,.L2062
	li	a4,16384
	add	a4,s8,a4
	lw	a2,1272(a4)
	bge	a2,a5,.L1975
	mv	a2,a5
.L1975:
	li	a3,16384
	sw	a2,1272(a4)
	add	a4,s8,a3
	lw	a3,-96(s0)
	sw	a5,1280(a4)
	li	a4,1
	bne	a3,a4,.L1974
	li	a4,36864
	add	a4,s8,a4
	lw	a4,648(a4)
	beq	a4,zero,.L1974
.L1980:
	li	a4,16384
	add	a4,s8,a4
	lw	a4,1284(a4)
	li	a3,36864
	add	a3,s8,a3
	bge	a4,a5,.L1981
	mv	a4,a5
.L1981:
	mv	a5,a4
	li	a4,30
	ble	a5,a4,.L1982
	mv	a5,a4
.L1982:
	sw	a5,-344(a3)
	j	.L1974
.L2057:
	lw	a2,-96(s0)
	bne	a2,a3,.L1974
	lw	a4,648(a4)
	beq	a4,zero,.L1974
.L1979:
	li	a4,16384
	add	a4,s8,a4
	lw	a4,1280(a4)
	li	a3,36864
	add	a3,s8,a3
	bge	a4,a5,.L1983
	mv	a4,a5
.L1983:
	mv	a5,a4
	li	a4,30
	ble	a5,a4,.L1984
	mv	a5,a4
.L1984:
	sw	a5,-352(a3)
	j	.L1974
.L2062:
	lw	a3,-96(s0)
	lw	a2,-84(s0)
	bne	a3,a2,.L1974
	lw	a4,648(a4)
	beq	a4,zero,.L1974
	j	.L1980
.L2058:
	li	a4,36864
	add	a4,s8,a4
	lw	a4,648(a4)
	beq	a4,zero,.L1974
	j	.L1979
.L2033:
	mv	s2,zero
	j	.L1958
.L2059:
	li	a4,20480
	add	a4,s8,a4
	lla	a5,CDC_LOG_LEVEL_NAME
	mv	a0,s11
	lw	s5,-1784(a4)
	lw	s2,1644(a4)
	lw	s9,12(a5)
	call	__floatsidf
	mv	a5,a0
	mv	a0,s3
	mv	s4,a5
	mv	s7,a1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s7
	call	__divdf3
	lla	a5,.LC239
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	lla	a5,.LC241
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	call	__fixdfsi
	lw	a4,0(s1)
	li	a5,1
	mv	a3,a0
	li	a2,80
	beq	a4,a5,.L1986
	li	a2,73
.L1986:
	lw	a4,-76(s0)
	li	a5,20480
	mv	a7,s11
	add	a5,a5,a4
	lbu	a0,-1966(a5)
	li	a4,4096
	mv	a6,s2
	mv	a5,s5
	mv	a1,s9
	sw	a0,16(sp)
	sw	s10,12(sp)
	sw	s3,8(sp)
	sw	a2,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,-1130
	lla	a3,.LANCHOR0+828
	lla	a2,.LC12
	lla	a0,.LC242
	call	_printk
	j	.L1985
.L2043:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1234
	lla	a3,.LANCHOR0+828
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a2,0(s6)
	lw	a1,4(s6)
	mv	a3,s7
	lla	a0,.LC232
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s11,0(s4)
	j	.L1924
.L2047:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1191
	lla	a3,.LANCHOR0+828
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a2,1384(s9)
	lw	a1,1388(s9)
	lla	a0,.LC234
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s11,0(s4)
	j	.L1930
.L2048:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a6,-68(s0)
	li	a4,4096
	addi	a4,a4,-1166
	lla	a3,.LANCHOR0+828
	lla	a2,.LC12
	lla	a0,.LC236
	call	_printk
	j	.L1940
.L2045:
	sw	a7,-84(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	t5,-80(s0)
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1213
	lla	a3,.LANCHOR0+828
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	t5,-80(s0)
	lla	a0,.LC233
	lw	a2,1364(t5)
	lw	a1,1368(t5)
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	t5,-80(s0)
	lw	s11,0(s4)
	lw	a7,-84(s0)
	lw	a5,1368(t5)
	j	.L1929
	.size	h265SwitchSuperFrame, .-h265SwitchSuperFrame
	.section	.rodata.str1.4
	.align	2
.LC243:
	.string	"result = %d"
	.align	2
.LC244:
	.string	"%s: %s <%s:%u>: \033[40;31mF%d is super frame, would be discarded! not support now\033[0m\n"
	.align	2
.LC245:
	.string	"%s: %s <%s:%u>: \033[40;31mF%d is super frame, would be reencoded! not support now\033[0m\n"
	.align	2
.LC246:
	.string	"%s: %s <%s:%u>: \033[40;31mcall h265SwitchSuperFrame error\033[0m\n"
	.align	2
.LC247:
	.string	"%s: %s <%s:%u>: \033[40;31mpPSkipStmBuf malloc failed!\033[0m\n"
	.align	2
.LC248:
	.string	"F%d finish Save"
	.text
	.align	1
	.type	h265updateBitstreamData, @function
h265updateBitstreamData:
	addi	sp,sp,-240
	sw	s0,232(sp)
	sw	s1,228(sp)
	sw	s2,224(sp)
	addi	s0,sp,240
	sw	ra,236(sp)
	sw	s3,220(sp)
	sw	s4,216(sp)
	sw	s5,212(sp)
	li	a4,40960
	add	a4,a0,a4
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	addi	a5,a4,-1544
	addi	a3,a4,-1368
	mv	s1,a0
	mv	s2,a1
	addi	a4,s0,-232
.L2064:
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
	bne	a5,a3,.L2064
	li	s3,16384
	add	s3,s1,s3
	lw	a0,1208(s3)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	call	BitStreamWriteOffset
	lw	a0,1208(s3)
	call	BitStreamFreeBufferSize
	lw	a5,4(s2)
	li	a4,40960
	lw	t1,0(s2)
	slli	a3,a5,3
	lw	a7,24(s2)
	lw	a6,36(s2)
	add	a4,s1,a4
	sw	a3,1324(s3)
	lw	a4,-1604(a4)
	addi	a1,s0,-232
	mv	a0,s1
	sub	a4,a5,a4
	sw	a4,112(s1)
	lw	a2,16(s2)
	lw	a3,20(s2)
	sw	a5,-228(s0)
	sw	t1,-232(s0)
	sw	a7,-216(s0)
	sw	a6,-72(s0)
	call	h265SwitchSuperFrame
	lw	a4,0(s4)
	li	a5,2
	mv	s3,a0
	bleu	a4,a5,.L2088
.L2065:
	li	a5,1
	beq	s3,a5,.L2089
	li	a5,2
	beq	s3,a5,.L2090
	li	a5,-1
	beq	s3,a5,.L2091
	lw	s5,24(s1)
	li	a5,20480
	add	a4,s5,a5
	lbu	a4,-1635(a4)
	bne	a4,zero,.L2073
	add	s3,s1,a5
	lw	a5,-1952(s3)
	bne	a5,zero,.L2092
.L2073:
	lw	a0,16(s2)
	lw	a1,20(s2)
	lw	a2,-224(s0)
	lw	a3,-220(s0)
	li	a5,24576
	add	a5,s1,a5
	li	a4,20480
	sw	a0,-1256(a5)
	sw	a1,-1252(a5)
	add	s1,s1,a4
	sw	a2,-1920(s1)
	sw	a3,-1916(s1)
.L2067:
	li	s3,0
.L2063:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2093
	lw	ra,236(sp)
	lw	s0,232(sp)
	lw	s1,228(sp)
	lw	s2,224(sp)
	lw	s4,216(sp)
	lw	s5,212(sp)
	mv	a0,s3
	lw	s3,220(sp)
	addi	sp,sp,240
	jr	ra
.L2089:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L2067
	li	a5,20480
	add	a5,s1,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,1644(a5)
	li	a4,4096
	addi	a4,a4,1818
	lla	a3,.LANCHOR0+852
	lla	a2,.LC12
	lla	a0,.LC244
	call	_printk
	j	.L2067
.L2090:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L2067
	li	a5,20480
	add	a5,s1,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,1644(a5)
	li	a4,4096
	addi	a4,a4,1823
	lla	a3,.LANCHOR0+852
	lla	a2,.LC12
	lla	a0,.LC245
	call	_printk
	j	.L2067
.L2092:
	sw	s6,208(sp)
	sw	s7,204(sp)
	sw	s9,196(sp)
	lw	a5,-1940(s3)
	lw	s7,8(s2)
	lw	s6,12(s2)
	lw	s9,116(s1)
	beq	a5,zero,.L2094
.L2075:
	li	s3,16384
	add	s3,s1,s3
	lw	a1,1224(s3)
	lw	a5,1220(s3)
	add	a4,s7,s6
	add	a1,a1,s7
	bltu	a4,a5,.L2095
	sw	s8,200(sp)
	sub	s8,a5,s7
	mv	a2,s8
	li	a3,0
	mv	a0,s9
	sw	s10,192(sp)
	li	s5,20480
	sub	s10,a4,a5
	call	__EncAdapterMemFlushCache
	lw	a1,1224(s3)
	add	s5,s1,s5
	lw	a0,-1940(s5)
	mv	a2,s8
	add	a1,a1,s7
	call	memcpy
	lw	a1,1224(s3)
	mv	a2,s10
	mv	a0,s9
	li	a3,0
	call	__EncAdapterMemFlushCache
	lw	a0,-1940(s5)
	lw	a1,1224(s3)
	mv	a2,s10
	add	a0,a0,s8
	call	memcpy
	lw	s8,200(sp)
	lw	s10,192(sp)
.L2078:
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L2096
.L2079:
	li	a5,20480
	add	a5,s1,a5
	sw	zero,-1952(a5)
	lw	a4,20(s1)
	bgt	a4,zero,.L2080
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1256(a5)
.L2080:
	li	a5,20480
	add	a5,s1,a5
	sw	a4,-1948(a5)
	sw	s6,-1944(a5)
	lw	s6,208(sp)
	lw	s7,204(sp)
	lw	s9,196(sp)
	j	.L2073
.L2095:
	mv	a0,s9
	mv	a2,s6
	li	a3,0
	call	__EncAdapterMemFlushCache
	li	a5,20480
	lw	a1,1224(s3)
	add	a5,s1,a5
	lw	a0,-1940(a5)
	add	a1,a1,s7
	mv	a2,s6
	call	memcpy
	j	.L2078
.L2094:
	lw	a0,kmalloc_caches+40
	li	a1,4096
	addi	a1,a1,-576
	li	a2,1024
	call	kmalloc_trace
	sw	a0,-1940(s3)
	beq	a0,zero,.L2097
	li	a2,1024
	li	a1,0
	call	memset
	li	a5,16384
	add	s5,s5,a5
	lw	a5,688(s5)
	addi	a5,a5,1024
	sw	a5,688(s5)
	j	.L2075
.L2091:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L2063
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1830
	lla	a3,.LANCHOR0+852
	lla	a2,.LC12
	lla	a0,.LC246
	call	_printk
	j	.L2063
.L2093:
	sw	s6,208(sp)
	sw	s7,204(sp)
	sw	s8,200(sp)
	sw	s9,196(sp)
	sw	s10,192(sp)
	call	__stack_chk_fail
.L2097:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L2098
	lw	s6,208(sp)
	lw	s7,204(sp)
	lw	s9,196(sp)
	j	.L2073
.L2098:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1769
	lla	a3,.LANCHOR0+876
	lla	a2,.LC12
	lla	a0,.LC247
	call	_printk
	lw	s6,208(sp)
	lw	s7,204(sp)
	lw	s9,196(sp)
	j	.L2073
.L2096:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1787
	lla	a3,.LANCHOR0+876
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	a5,20480
	add	a5,s1,a5
	lw	a1,1644(a5)
	lla	a0,.LC248
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2079
.L2088:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1814
	lla	a3,.LANCHOR0+852
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	mv	a1,s3
	lla	a0,.LC243
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2065
	.size	h265updateBitstreamData, .-h265updateBitstreamData
	.section	.rodata.str1.4
	.align	2
.LC260:
	.string	"F%d, RealBits:%d, OldTargetBits:%d, StreamRate:%.2f, NewTargetBits:%d, rencode_level:%d"
	.text
	.align	1
	.globl	h265_rencode_frame
	.type	h265_rencode_frame, @function
h265_rencode_frame:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	sw	s5,84(sp)
	sw	s7,76(sp)
	sw	s10,64(sp)
	sw	ra,108(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s6,80(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	addi	s0,sp,112
	lw	a5,884(a0)
	li	a4,76
	lw	s3,4(a1)
	mul	a5,a5,a4
	mv	s1,a0
	slli	s3,s3,3
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	mv	a0,s3
	mv	s7,a1
	li	s10,1
	add	a5,s1,a5
	lw	s6,896(a5)
	call	__floatsidf
	mv	s5,a0
	mv	s2,a1
	beq	s6,s10,.L2191
	li	a5,24576
	add	a5,s1,a5
	lw	s4,-1184(a5)
	andi	s6,s6,-17
	mv	a0,s4
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s2
	call	__divdf3
	call	__truncdfsf2
	mv	s2,a0
	call	__extendsfdf2
	li	a5,2
	mv	s9,a0
	mv	s8,a1
	bne	s6,a5,.L2182
	lla	a5,.LC188
	lw	s6,0(a5)
	lw	s7,4(a5)
	li	s5,16384
	add	s5,s1,s5
	mv	a2,s6
	mv	a3,s7
	sb	s10,1716(s5)
	sw	zero,1720(s5)
	call	__gtdf2
	ble	a0,zero,.L2173
	lla	a5,.LC253
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s9
	mv	a1,s8
	call	__ltdf2
	bge	a0,zero,.L2104
	mv	a0,s4
	call	__floatunsidf
	mv	a4,a0
	mv	a5,a1
	bge	s4,s3,.L2150
	lla	a3,.LC249
	lw	a2,0(a3)
	lw	a3,4(a3)
.L2106:
	mv	a0,a4
	mv	a1,a5
	call	__muldf3
	call	__fixunsdfsi
	li	a5,24576
	add	a4,s1,a5
	li	a5,16384
	sw	a0,-1184(a4)
	add	a5,s1,a5
	sw	a0,1236(a5)
.L2107:
	mv	a5,s2
.L2110:
	li	s5,16384
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	s5,s1,s5
	sw	a5,1736(s5)
	li	a5,2
	bleu	a4,a5,.L2192
.L2148:
	li	a5,16384
	add	a5,s1,a5
	lw	a3, -68(s0)
	lw	a4, 736(tp)
	xor	a4, a3, a4
	li	a3, 0
	lbu	a0,1716(a5)
	bne	a4,zero,.L2193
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
	addi	sp,sp,112
	jr	ra
.L2182:
	sw	s11,60(sp)
.L2101:
	lla	a5,.LANCHOR0
	lw	a2,900(a5)
	lw	a3,904(a5)
	lw	a4,908(a5)
	lw	a1,896(a5)
	lw	a5,912(a5)
	mv	a0,s2
	sw	a2,-84(s0)
	sw	a3,-80(s0)
	sw	a4,-76(s0)
	sw	a5,-72(s0)
	sw	a1,-88(s0)
	call	__extendsfdf2
	li	a5,24576
	add	a5,s1,a5
	lw	s9,-1192(a5)
	mv	s8,a0
	mv	s6,a1
	slli	a5,s9,2
	add	a5,a5,s0
	lw	a0,-88(a5)
	lla	s5,.LC239
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	mv	s11,a0
	mv	s10,a1
	lw	a0,0(s5)
	lw	a1,4(s5)
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s6
	call	__ltdf2
	bge	a0,zero,.L2111
	beq	s9,zero,.L2111
.L2113:
	li	a5,16384
	add	s10,s1,a5
	lw	a4,1724(s10)
	lw	a2,0(s5)
	lw	a3,4(s5)
	li	a5,1
	addi	a4,a4,1
	sb	a5,1716(s10)
	mv	a0,s8
	mv	a1,s6
	sw	a4,1724(s10)
	call	__subdf3
	lla	a4,.LC254
	lw	a2,0(a4)
	lw	a3,4(a4)
	call	__muldf3
	call	__fixdfsi
	mv	s6,a0
	lw	a0,1236(s10)
	sw	s6,1720(s10)
	call	__floatunsidf
	lw	a4,4(s7)
	mv	s11,a0
	mv	s7,a1
	slli	a0,a4,3
	sw	a1,-100(s0)
	call	__floatunsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s11
	mv	a1,s7
	call	__divdf3
	lw	a2,0(s5)
	lw	a3,4(s5)
	mv	s8,a0
	mv	s7,a1
	call	__gtdf2
	ble	a0,zero,.L2176
	lla	a4,.LC255
	lw	a2,0(a4)
	lw	a3,4(a4)
	mv	a0,s8
	mv	a1,s7
	call	__gtdf2
	bgt	a0,zero,.L2194
	lla	a4,.LC257
	lw	a2,0(a4)
	lw	a3,4(a4)
	mv	a0,s8
	mv	a1,s7
	call	__gtdf2
	bgt	a0,zero,.L2129
	lla	a4,.LC258
	lw	a2,0(a4)
	lw	a3,4(a4)
	mv	a0,s8
	mv	a1,s7
	call	__gtdf2
	ble	a0,zero,.L2179
	li	a4,3
	bgtu	s9,a4,.L2123
	li	a4,-2
	blt	s6,a4,.L2122
	mv	a4,s6
	ble	s6,zero,.L2122
	li	a4,1
.L2122:
	sw	a4,1720(s10)
	beq	s6,zero,.L2123
	li	a5,1
	bleu	s9,a5,.L2133
.L2123:
	lla	a5,.LC251
	lw	a4,0(a5)
	lw	a5,4(a5)
.L2125:
	mv	a3,a5
	mv	a2,a4
	mv	a0,s8
	mv	a1,s7
	call	__muldf3
	mv	a3,a1
	lw	a1,-100(s0)
	mv	a2,a0
	mv	a0,s11
	call	__muldf3
	call	__fixunsdfsi
	li	a5,4194304
	bltu	a0,a5,.L2147
	addi	a0,a5,-1
.L2147:
	li	a4,16384
	add	a4,s1,a4
	li	a5,24576
	sw	a0,1236(a4)
	add	a5,s1,a5
	sw	a0,-1180(a5)
	lw	s11,60(sp)
	mv	a5,s2
	j	.L2110
.L2173:
	mv	a0,s9
	mv	a1,s8
	mv	a2,s6
	mv	a3,s7
	call	__ledf2
	bgt	a0,zero,.L2174
.L2104:
	lla	a5,.LC239
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s9
	mv	a1,s8
	call	__subdf3
	lla	a5,.LC254
	lw	a2,0(a5)
	lw	a3,4(a5)
	li	s5,16384
	add	s5,s1,s5
	call	__muldf3
	call	__fixdfsi
	sw	a0,1720(s5)
	j	.L2107
.L2111:
	lw	a2,0(s5)
	lw	a3,4(s5)
	mv	a0,s11
	mv	a1,s10
	call	__adddf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s6
	call	__gtdf2
	bgt	a0,zero,.L2113
	li	a5,16384
	add	a5,s1,a5
	sb	zero,1716(a5)
	lw	s11,60(sp)
	mv	a5,zero
	j	.L2110
.L2191:
	li	a5,24576
	add	a5,s1,a5
	sw	s11,60(sp)
	lw	s4,-1180(a5)
	mv	a0,s4
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s2
	call	__divdf3
	call	__truncdfsf2
	mv	s2,a0
	j	.L2101
.L2174:
	sb	zero,1716(s5)
	mv	a5,zero
	j	.L2110
.L2176:
	lla	a4,.LC256
	lw	a2,0(a4)
	lw	a3,4(a4)
	mv	a0,s8
	mv	a1,s7
	call	__ltdf2
	blt	a0,zero,.L2126
	lla	a4,.LC107
	lw	a2,0(a4)
	lw	a3,4(a4)
	mv	a0,s8
	mv	a1,s7
	call	__ltdf2
	bge	a0,zero,.L2195
	li	a4,3
	bgtu	s9,a4,.L2133
	li	a3,-3
	mv	a4,s6
	bge	s6,a3,.L2136
	mv	a4,a3
.L2136:
	li	a3,2
	bgt	a4,a3,.L2189
.L2137:
	sw	a4,1720(s10)
	beq	s6,zero,.L2133
	li	a5,1
	bleu	s9,a5,.L2123
.L2133:
	lla	a5,.LC252
	lw	a4,0(a5)
	lw	a5,4(a5)
	j	.L2125
.L2126:
	li	a4,3
	bgtu	s9,a4,.L2133
	li	a3,-4
	mv	a4,s6
	bge	s6,a3,.L2131
	mv	a4,a3
.L2131:
	li	a3,3
	ble	a4,a3,.L2137
.L2189:
	mv	a4,a3
	j	.L2137
.L2194:
	li	a4,3
	bgtu	s9,a4,.L2123
	li	a3,-4
	mv	a4,s6
	bge	s6,a3,.L2121
	mv	a4,a3
.L2121:
	li	a3,3
	ble	a4,a3,.L2122
	mv	a4,a3
	j	.L2122
.L2150:
	lla	a3,.LC250
	lw	a2,0(a3)
	lw	a3,4(a3)
	j	.L2106
.L2129:
	li	a4,3
	bgtu	s9,a4,.L2123
	li	a3,-3
	mv	a4,s6
	bge	s6,a3,.L2134
	mv	a4,a3
.L2134:
	li	a3,2
	ble	a4,a3,.L2122
	mv	a4,a3
	j	.L2122
.L2195:
	lla	a5,.LC252
	lw	a4,0(a5)
	lw	a5,4(a5)
.L2128:
	li	a3,3
	bgtu	s9,a3,.L2125
	lla	a3,.LC259
	lw	a2,0(a3)
	lw	a3,4(a3)
	mv	a0,s8
	mv	a1,s7
	sw	a4,-112(s0)
	sw	a5,-108(s0)
	call	__ltdf2
	slti	a2,a0,0
	not	a3,a2
	lw	a4,-112(s0)
	lw	a5,-108(s0)
	bge	a3,s6,.L2143
	mv	a3,s6
.L2143:
	ble	a3,a2,.L2144
	mv	a3,a2
.L2144:
	li	a2,16384
	add	a2,s1,a2
	sw	a3,1720(a2)
	beq	a3,zero,.L2125
	li	a3,1
	bgtu	s9,a3,.L2125
	lw	a2,0(s5)
	lw	a3,4(s5)
	mv	a0,s8
	mv	a1,s7
	call	__gtdf2
	bgt	a0,zero,.L2133
	j	.L2123
.L2179:
	lla	a5,.LC251
	lw	a4,0(a5)
	lw	a5,4(a5)
	j	.L2128
.L2193:
	sw	s11,60(sp)
	call	__stack_chk_fail
.L2192:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,287
	lla	a3,.LANCHOR0+916
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	mv	a0,s2
	call	__extendsfdf2
	li	a3,20480
	lw	s6,1720(s5)
	lw	s2,1236(s5)
	add	a3,s1,a3
	mv	a5,a1
	lw	a1,1644(a3)
	mv	a4,a0
	mv	a7,s6
	mv	a6,s2
	mv	a3,s4
	mv	a2,s3
	lla	a0,.LC260
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2148
	.size	h265_rencode_frame, .-h265_rencode_frame
	.section	.rodata.str1.4
	.align	2
.LC261:
	.string	"curFrmIdx: %d, intraRatio = %d, interRatio = %d, skipRatio = %d, zeroMvRatio = %d"
	.align	2
.LC262:
	.string	"curFrmIdx: %d, score = %d, bMoveStatus = %d"
	.text
	.align	1
	.globl	h265FrameMoveStatusAnalyse
	.type	h265FrameMoveStatusAnalyse, @function
h265FrameMoveStatusAnalyse:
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
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	sw	s11,12(sp)
	addi	s0,sp,64
	li	a5,24576
	lw	a2,24(a0)
	add	a5,a0,a5
	mv	s1,a0
	li	a3,16384
	li	a0,4096
	li	a4,36864
	lw	a1,-1212(a5)
	add	a4,s1,a4
	add	a2,a2,a0
	add	a3,s1,a3
	lw	s8,-204(a4)
	lw	s9,-212(a4)
	lw	s6,-180(a2)
	lw	s7,-396(a2)
	lw	s5,-472(a3)
	lw	s4,-476(a3)
	lw	a4,52(s1)
	sw	zero,-1208(a5)
	beq	a1,zero,.L2197
	li	a5,3
	beq	a1,a5,.L2197
	li	a5,2
	li	s3,0
	li	s2,0
	beq	a1,a5,.L2199
.L2200:
	li	a5,20480
	add	a5,s1,a5
	lw	a4,1644(a5)
	li	a5,3
	bleu	a4,a5,.L2201
.L2212:
	li	a5,36864
	add	a5,s1,a5
	lw	a2,-80(a5)
	lw	a3,-84(a5)
	li	a4,24576
	sw	a2,-76(a5)
	sw	a3,-80(a5)
	add	a4,s1,a4
	lw	a4,-1192(a4)
	sw	a4,-84(a5)
.L2202:
	lla	s11,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s11)
	li	s10,2
	bleu	a5,s10,.L2211
.L2196:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	lw	s10,16(sp)
	lw	s11,12(sp)
	mv	a0,s3
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
.L2197:
	lw	s2,88(a4)
	li	a5,4
	mv	s3,s2
	bne	s2,a5,.L2200
.L2199:
	li	a5,24576
	add	a5,s1,a5
	lw	a4,-1204(a5)
	li	a3,1
	sw	a3,-1208(a5)
	add	a4,a4,a3
	sw	a4,-1204(a5)
	li	a5,20480
	add	a5,s1,a5
	lw	a4,1644(a5)
	li	s3,4
	li	a5,3
	mv	s2,s3
	bgtu	a4,a5,.L2212
.L2201:
	beq	a4,a5,.L2202
	li	a5,8192
	addi	a5,a5,1002
	sub	a5,a5,a4
	slli	a5,a5,2
	add	a5,s1,a5
	sw	s2,12(a5)
	j	.L2202
.L2211:
	lla	a6,CDC_LOG_LEVEL_NAME
	lw	a1,8(a6)
	li	a4,4096
	addi	a4,a4,1885
	lla	a3,.LANCHOR0+936
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a1,.LC11
	mv	a0,s7
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC11
	mv	s7,a0
	mv	a0,s8
	call	__mulsf3
	call	__fixsfsi
	mv	a5,a0
	mv	a0,s6
	mv	s6,a5
	call	__floatunsisf
	mv	a5,a0
	mul	a0,s5,s4
	mv	s4,a5
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC11
	mv	s4,a0
	mv	a0,s9
	call	__mulsf3
	call	__fixsfsi
	li	a5,20480
	add	s1,s1,a5
	lw	a1,1644(s1)
	mv	a2,a0
	mv	a5,s7
	mv	a4,s6
	mv	a3,s4
	lla	a0,.LC261
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,0(s11)
	lla	a6,CDC_LOG_LEVEL_NAME
	bgtu	a5,s10,.L2196
	lw	a1,8(a6)
	li	a4,4096
	addi	a4,a4,1892
	lla	a3,.LANCHOR0+936
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a1,1644(s1)
	mv	a3,s2
	li	a2,0
	lla	a0,.LC262
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2196
	.size	h265FrameMoveStatusAnalyse, .-h265FrameMoveStatusAnalyse
	.section	.rodata.str1.4
	.align	2
.LC263:
	.string	"NoColorSapce"
	.align	2
.LC264:
	.string	"Full"
	.align	2
.LC265:
	.string	"Part"
	.align	2
.LC266:
	.string	"P"
	.align	2
.LC267:
	.string	"I"
	.align	2
.LC268:
	.string	"Default"
	.align	2
.LC269:
	.string	"Define"
	.align	2
.LC270:
	.string	"ss"
	.align	2
.LC271:
	.string	"ll"
	.align	2
.LC272:
	.string	"onlyP"
	.align	2
.LC273:
	.string	"allP"
	.align	2
.LC274:
	.string	"%s: %s <%s:%u>: bFrameError[%d],bDrop[%d],vbv(Byte) info: %dx%d, ch:%d, Total:%d, Unused:%d, Valid:%d, ValidFrmN:%d, Th:%d\n"
	.align	2
.LC275:
	.string	"%s: %s <%s:%u>: bFrameErrorFlag is 1,setup ForceKeyFrame, drop bitstream, cnt = %d\n"
	.align	2
.LC276:
	.string	"%s: %s <%s:%u>: bFrameDropFlag is 1,setup ForceKeyFrame, drop bitstream, cnt = %d\n"
	.align	2
.LC277:
	.string	"%s: %s <%s:%u>: discard_frame_flag is 1, drop bitstream, cnt = %d\n"
	.align	2
.LC278:
	.string	"must to do about rMad/rTxtBits/rHeaderBits"
	.align	2
.LC279:
	.string	"\n**********Ch[%d] H265 F%d,%d BaseInfo Start**********\n"
	.align	2
.LC280:
	.string	"6fbe906c5dbd1d02c9952b8ee3883a700638801d"
	.align	2
.LC281:
	.string	"Version: %s\n"
	.align	2
.LC282:
	.string	"Profile: %s, Level: %d\n"
	.align	2
.LC283:
	.string	"Link: Isp2Ve:%d Ve2Isp:%d, IspBe:%d(Embed:%d, Sharp:%d, Contrast:%d)\n"
	.align	2
.LC284:
	.string	"Online: Mode:%d, Chan:%d, BufNum:%d, Overwrite:%d, onlineDropNum: %d\n"
	.align	2
.LC285:
	.string	"Input: %s %s%s %d(%d)x%d->(%d,%d)%dx%d->%dx%d, Rot:%d\n"
	.align	2
.LC286:
	.string	"Input: %s %s%s %d(%d)x%d->%dx%d, Rot:%d\n"
	.align	2
.LC287:
	.string	"BaseSpec: %dbps, %d->%dfps, %dKey, PInsert:%d\n"
	.align	2
.LC288:
	.string	"BaseSpec: %dbps, %d->%dfps, %dKey\n"
	.align	2
.LC289:
	.string	"RateCtrl: %s, %s%s%s%s, %s, %s, %s\n"
	.align	2
.LC290:
	.string	"RateCtrl: %s, %s, %s, %s, %s\n"
	.align	2
.LC291:
	.string	"Qp: I:%d P:%d\n"
	.align	2
.LC292:
	.string	"Qp: Limit:%d, Init:%d, I[%d,%d], P[%d,%d], C:%d\n"
	.align	2
.LC293:
	.string	"Roi[%d]: Region(%d,%d)~(%d,%d) %s QP(%d)\n"
	.align	2
.LC294:
	.string	"BitRate(Kbps): Avg:%d, Act:%d\n"
	.align	2
.LC295:
	.string	"FrameRate(fps): Avg:%d.%d, Act:%d\n"
	.align	2
.LC296:
	.string	"CurrPic: %sQp:%d, Bits:%d->%d\n"
	.align	2
.LC297:
	.string	"Drop: total: %d usr: %d, err: %d, sp_frame: %d\n"
	.align	2
.LC298:
	.string	"HwTime(us): IF{min:%lld, Avg:%lld, Max:%lld}, PF{min:%lld, Avg:%lld, Max:%lld}, Empty{Cur:%d, Avg:%d, Max:%d}\n"
	.align	2
.LC299:
	.string	"SwTime(us): Num:%d, Enc{Cur:%lld, Avg:%lld, Max:%lld}, Empty{Cur:%d, Avg:%d, Max:%d}, Sei:%lld, Pskip:%lld\n"
	.align	2
.LC300:
	.string	"MbTime(us): Cur:%lld, Max:%lld, Avg:%lld, Large:%d\n"
	.align	2
.LC301:
	.string	"BinTIme(us): Cur:%lld, Max:%lld, Avg:%lld, Large:%d\n"
	.align	2
.LC302:
	.string	"SVCTime(us): Cur:%lld, Max:%lld, Avg:%lld, Large:%d\n"
	.align	2
.LC303:
	.string	"VBV(Byte): Total:%d, Unused:%d, Valid:%d, FrmNum:%d, Th:%d\n"
	.align	2
.LC304:
	.string	"Ref(Byte): %s, Reduce:%d, Total:%d, Main:%d+%d, Qsub:%d\n"
	.align	2
.LC305:
	.string	"Other(Byte): Total:%d, Reduce:%d, Vcu:%d, Encpp:%d, Encoder:%d\n"
	.align	2
.LC306:
	.string	"MemCost(byte): CPU:%d, ION{Total:%d}\n"
	.align	2
.LC307:
	.string	"Xml: %d, v%d, %s\n"
	.align	2
.LC308:
	.string	"**********Ch[%d] H265 F%d,%d BaseInfo End**********\n\n"
	.align	2
.LC309:
	.string	"%s: %s <%s:%u>: \033[40;31mbase proc info %dbytes is larger than %dbytes\033[0m\n"
	.align	2
.LC310:
	.string	"\n**********Ch[%d] H265 F%d,%d AdvanceInfo Start**********\n"
	.align	2
.LC311:
	.string	"I4x4:%d, IinP:%d, Search: 96x28, "
	.align	2
.LC312:
	.string	"Rt [%d,%d,%d],"
	.align	2
.LC313:
	.string	"MemMode [%d, %d]\n"
	.align	2
.LC314:
	.string	"Lambda: %d, %d, %d, C:%d, Factor: %d, %d, %d, %d, %d\n"
	.align	2
.LC315:
	.string	"SuperFrame: Mode:(%s,%s), MaxBytes[I:%d,P:%d], P2IRatio:%d%%, Times[Max:%d,Total:%d]\n"
	.align	2
.LC316:
	.string	"3DNR(y:%d): MvStatusEn:%d, PixDiffEn:%d, CoefAutoMode:%d, CoefClip[%d~%d]\n"
	.align	2
.LC317:
	.string	"3DNRParam:"
	.align	2
.LC318:
	.string	"StatusTh{%d, %d, %d},"
	.align	2
.LC319:
	.string	"MvTh{%d, %d, %d}\n"
	.align	2
.LC320:
	.string	"AvgTh-RefCoef:[%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], %d\n"
	.align	2
.LC321:
	.string	"AvgTh-RefCoef:[%d-%d], [%d-%d], [%d-%d]\n"
	.align	2
.LC322:
	.string	"3DNR(0)\n"
	.align	2
.LC323:
	.string	"RegionHis(r: %d, w: %d): Size[w: %d, h: %d], ParaMode: %d, AutoMode: %d\n"
	.align	2
.LC324:
	.string	"RegionD3D(1):[lr: %d, ud: %d], [hor: %d, ver: %d], [%dx%d, %d, %d, %d]\n"
	.align	2
.LC325:
	.string	"RegionLut:[%d-%d-%d,%d-%d-%d,%d-%d-%d], [%d-%d-%d,%d-%d-%d,%d-%d-%d], [%d-%d-%d,%d-%d-%d,%d-%d-%d]\n"
	.align	2
.LC326:
	.string	"RegionD3D(0)\n"
	.align	2
.LC327:
	.string	"MbRc(%d): Status[Min:%d,Scene:%s,Move:%s],MoveLevel:%d,[%d,%d,%d,%d]\n"
	.align	2
.LC328:
	.string	"Mad[0][]: %d%% %d%% %d%% %d%% %d%% %d%% %d%% %d%% %d%% %d%% %d%%, Avg:%d\n"
	.align	2
.LC329:
	.string	"ClassifyTh[]: [%d %d %d %d %d %d %d %d] [%d %d %d %d %d %d %d %d], WeakTextTh:%d%%\n"
	.align	2
.LC330:
	.string	"ClassifyDeltaQp[]: [%d %d %d %d %d %d %d %d] [%d %d %d %d %d %d %d %d %d]\n"
	.align	2
.LC331:
	.string	"ClasQp: %s,%s,[%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC332:
	.string	"EnvLv:%d, AeGain:%d, Move [Camera:%d, Lens:%d, Num:%d, MaxQp:%d, %d], IsOverflow:%d\n"
	.align	2
.LC333:
	.string	"RegionLinkEn[%d, %d, %d], InterVal:%d, AdaptEn:%d, Step:(%d,%d), DenoisEn:%d,"
	.align	2
.LC334:
	.string	"Tex:%s, [%d,%d], [%d,%d,%d], %d\n"
	.align	2
.LC335:
	.string	"Motion:%s, [%d,%d,%d],[l:%d,r:%d,u:%d,d:%d], [%d,%d,%d],StiMode:[%d,%d,%s]\n"
	.align	2
.LC336:
	.string	"Recover:[%d,%d,%d,%d], num:[%d,%d], mtb:[%d,%d,%d]\n"
	.align	2
.LC337:
	.string	"WeightEn:[%d,%d], [%d,%d,%d], %d\n"
	.align	2
.LC338:
	.string	"Mcurve1:[%d,%d,%d,%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC339:
	.string	"Mcurve2:[%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC340:
	.string	"RegionLinkEn:%d\n"
	.align	2
.LC341:
	.string	"VbrOptEn: %d,%d,%d,%d,%d,%d,%d,[%d%%,%d%%],[%d%%,%d%%],[%d%%,%d%%],[%d%%,%d%%]\n"
	.align	2
.LC342:
	.string	"AVbrParam: %s,[%d,%d,%d,%d,%d] [%d,%d] [%d,%d,%d,%d,%d] [%d %d]\n"
	.align	2
.LC343:
	.string	"InstaneousBR:%d, %d, %d, %d [%s,%d,%d,%d,%d,%d,%d] [%s,%d] [%d,%d,%d,%d]\n"
	.align	2
.LC344:
	.string	"IMadTh: [%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d],[%d,%d,%d,%d,%d,%d,%d] MadThEn: %d\n"
	.align	2
.LC345:
	.string	"PMadTh: [%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d],[%d,%d,%d,%d,%d,%d,%d],%s\n"
	.align	2
.LC346:
	.string	"ClipQpFunc: %d,%d,%d,%d,%d,%d,[%d,%d,%d],[%d,%d],[%d,%d,%d,%d],[%d,%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC347:
	.string	"Breath: %d,%d,%d,%d,%d,%d,%d,[%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC348:
	.string	"Style: [%s,%d,%d,%d,%d,%s],[%d,%d,%d,%d],[%d,%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC349:
	.string	"AdapQp: %d,%d,[%d,%d,%d,%d],[%d,%d,%d,%d],[%d,%d,%d,%d],[%d,%d,%d,%d],[%d,%d,%d]\n"
	.align	2
.LC350:
	.string	"MotionSearch: %d,%d,%dx%d {%d,%d,%d%%,%d,%d} {%d,%d,%d%%,%d%%}\n"
	.align	2
.LC351:
	.string	"DirMvInfo: %d,%d"
	.align	2
.LC352:
	.string	"DirMvInfo: %d"
	.align	2
.LC353:
	.string	" ParaMode: [Qp:%s, Sao:[%s,%d],LineRc:%s,Lambda:%s]\n"
	.align	2
.LC354:
	.string	"Split1: %s,%d,%d,[%d,%d],%d,%d,%d,[%d,%d,%d,%d,%d,%d],[%d,%d,%d,%d,%d,%d],[%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC355:
	.string	"Split2: [%d,%d,%d,%d,%d,%d],[%d,%d,%d,%d,%d,%d],[%d,%d,%d],[%d,%d],[%d,%s,%s]\n"
	.align	2
.LC356:
	.string	"SVC: [%d,{%d,%d},%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d],[%d,%d,%d,%d,%d,%d],[%d,%d,%d,%d],[%d,%d,%d],[%d,%d,%d,%d,%d],[%d,%d,%d,%d],[%d,%d,%d,%d,%d],[%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d],[%d,%d]\n"
	.align	2
.LC357:
	.string	"Noise: [%d,%d,%d,%d,%d,%d,%s]\n"
	.align	2
.LC358:
	.string	"CbrP0: [%d,%d,%d,%s,%s,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC359:
	.string	"CbrP1: [%d,%d,%d,%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC360:
	.string	"**********Ch[%d] H265 F%d,%d AdvanceInfo End**********\n\n"
	.align	2
.LC361:
	.string	"%s: %s <%s:%u>: \033[40;31madvance proc info %dbytes is larger than %dbytes\033[0m\n"
	.align	2
.LC362:
	.string	"setup proc info: base_data = %p, base_size = %d, id = %d"
	.align	2
.LC363:
	.string	"setup proc info: advance_data = %p, advance_size = %d, id = %d"
	.align	2
.LC364:
	.string	"%s: %s <%s:%u>: \033[40;31mthe pEnc->pCbVencoder is null\033[0m\n"
	.text
	.align	1
	.type	h265AdapCallback_encodeDone, @function
h265AdapCallback_encodeDone:
	addi	sp,sp,-352
	sw	s0,344(sp)
	sw	s1,340(sp)
	sw	s5,324(sp)
	sw	ra,348(sp)
	sw	s3,332(sp)
	sw	s6,320(sp)
	addi	s0,sp,352
	lw	a5,28(a1)
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	li	a4,1
	sw	a2,-116(s0)
	lw	s3,24(a0)
	mv	s1,a1
	mv	s5,a0
	beq	a5,a4,.L2214
	lw	a6,32(a1)
	beq	a6,a4,.L2440
	bne	a5,zero,.L2323
	beq	a6,zero,.L2441
.L2323:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	sw	a5,-120(s0)
	lw	a5,0(a5)
.L2229:
	li	a4,20480
	add	a4,s5,a4
	lw	a3,-1972(a4)
	beq	a3,zero,.L2233
	li	a3,3
	bleu	a5,a3,.L2234
.L2231:
	lw	a5,80(s5)
	addi	a5,a5,1
	sw	a5,80(s5)
.L2232:
	mv	a0,s5
	call	h265UpdateSeiInfo
	li	a5,20480
	add	s6,s5,a5
	lbu	a4,-1800(s6)
	beq	a4,zero,.L2235
	sw	s8,312(sp)
	lw	s8,1644(s6)
	lw	a4,-1796(s6)
	remu	s8,s8,a4
	beq	s8,zero,.L2442
	lw	s8,312(sp)
.L2235:
	lw	a5,884(s5)
	li	a3,76
	li	a4,1
	mul	a5,a5,a3
	add	a5,s5,a5
	lw	a5,896(a5)
	beq	a5,a4,.L2309
	li	a5,20480
	add	a5,s5,a5
	lw	a4,1644(a5)
	sw	a4,1648(a5)
.L2309:
	li	a5,28672
	add	a5,s5,a5
	lbu	a5,420(a5)
	beq	a5,zero,.L2310
	li	a5,20480
	add	a5,s5,a5
	lw	a5,1644(a5)
	beq	a5,zero,.L2310
	li	a5,12288
	add	a5,s3,a5
	lw	a5,-652(a5)
	li	a0,28672
	li	a1,8192
	bne	a5,zero,.L2311
	addi	a0,a0,424
	addi	a1,a1,-1248
	add	a0,s5,a0
	add	a1,s3,a1
	li	a2,1552
	call	memcpy
.L2310:
	li	a5,20480
	add	a4,s5,a5
	lw	a4,-1972(a4)
	bne	a4,zero,.L2312
	lw	a4,28(s1)
	bne	a4,zero,.L2312
	lw	a4,32(s1)
	beq	a4,zero,.L2443
.L2312:
	li	a4,20480
	add	a4,s3,a4
	lbu	a2,-1352(a4)
	li	a5,36864
	add	a5,s5,a5
	li	a3,40960
	sw	a2,-948(a5)
	add	a3,s5,a3
	sw	a2,-1992(a3)
	lbu	a4,-1351(a4)
	sw	a4,-936(a5)
.L2320:
	li	a5,20480
	add	a5,s5,a5
	lw	a5,1644(a5)
	lw	a4,-116(s0)
	sw	a5,0(a4)
	lw	a5,56(s5)
	beq	a5,zero,.L2321
	lw	a5,0(a5)
	lw	a0,60(s5)
	jalr	a5
.L2322:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2444
	lw	ra,348(sp)
	lw	s0,344(sp)
	lw	s1,340(sp)
	lw	s3,332(sp)
	lw	s5,324(sp)
	lw	s6,320(sp)
	li	a0,0
	addi	sp,sp,352
	jr	ra
.L2440:
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	sw	a4,-120(s0)
	lw	a4,0(a4)
	li	a3,5
	bleu	a4,a3,.L2324
	mv	a3,a6
	bne	a5,zero,.L2445
.L2326:
	lw	a5,-120(s0)
	lw	a5,0(a5)
.L2219:
	li	a4,1
	bne	a3,a4,.L2229
.L2224:
	li	a4,3
	bleu	a5,a4,.L2230
.L2227:
	li	a4,16384
	add	a4,s5,a4
	li	a3,1
	li	a5,20480
	sw	a3,-640(a4)
	add	a5,s5,a5
	lw	a5,-1972(a5)
	bne	a5,zero,.L2231
	j	.L2232
.L2214:
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	sw	a4,-120(s0)
	li	a4,5
	bleu	a3,a4,.L2446
.L2325:
	li	a5,16384
	add	a5,s5,a5
	li	a4,1
	sw	a4,-640(a5)
	lw	a5,84(s5)
	add	a5,a5,a4
	sw	a5,84(s5)
	lw	a5,32(s1)
	beq	a5,a4,.L2227
	li	a5,20480
	add	a5,s5,a5
	lw	a5,-1972(a5)
	bne	a5,zero,.L2231
	j	.L2232
.L2321:
	lw	a5,-120(s0)
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L2322
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,2017
	lla	a3,.LANCHOR0+964
	lla	a2,.LC12
	lla	a0,.LC364
	call	_printk
	j	.L2322
.L2234:
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a5,1644(a4)
	lw	a1,12(a3)
	li	a4,4096
	addi	a4,a4,1943
	lla	a3,.LANCHOR0+964
	lla	a2,.LC12
	lla	a0,.LC277
	call	_printk
	lw	a5,-120(s0)
	lw	a4,80(s5)
	lw	a5,0(a5)
	addi	a4,a4,1
	sw	a4,80(s5)
.L2233:
	li	a4,2
	bgtu	a5,a4,.L2232
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1959
	lla	a3,.LANCHOR0+964
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lla	a0,.LC278
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2232
.L2443:
	li	a4,16384
	add	a4,s5,a4
	lw	a2,1324(a4)
	li	a3,36864
	sw	zero,-644(a4)
	add	a3,s5,a3
	sw	a2,-1048(a3)
	add	a5,s3,a5
	lbu	a1,-1352(a5)
	li	a2,40960
	add	a2,s5,a2
	sw	a1,-948(a3)
	sw	a1,-1992(a2)
	lbu	a5,-1351(a5)
	li	a2,2
	sw	a5,-936(a3)
	lw	a5,1448(a4)
	addi	a4,a5,-1
	bleu	a4,a2,.L2313
	addi	a5,a5,-5
	li	a4,1
	bleu	a5,a4,.L2313
	li	a0,32768
	addi	a0,a0,992
	add	a0,s5,a0
	call	CalcInstantaneousBitrate
	j	.L2315
.L2311:
	addi	a0,a0,1976
	addi	a1,a1,304
	li	a2,4096
	add	a0,s5,a0
	add	a1,s3,a1
	addi	a2,a2,-992
	call	memcpy
	j	.L2310
.L2441:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	sw	a5,-120(s0)
.L2218:
	li	a5,20480
	add	a5,s5,a5
	lw	a5,1644(a5)
	bne	a5,zero,.L2220
	lw	a2,16(s1)
	lw	a3,20(s1)
	li	a5,16384
	add	a5,s5,a5
	sw	a2,1328(a5)
	sw	a3,1332(a5)
	sw	a2,1336(a5)
	sw	a3,1340(a5)
	lw	a2,16(s1)
	lw	a3,20(s1)
	sw	a2,1344(a5)
	sw	a3,1348(a5)
.L2220:
	mv	a1,s1
	mv	a0,s5
	call	h265updateBitstreamData
	li	a5,-1
	lw	a4,28(s1)
	beq	a0,a5,.L2221
.L2217:
	lw	a5,-120(s0)
	li	a3,1
	lw	a5,0(a5)
	beq	a4,a3,.L2223
	lw	a6,32(s1)
	mv	a3,a6
	j	.L2219
.L2313:
	li	a3,36864
	li	a5,16384
	add	a3,s5,a3
	add	a5,s5,a5
	lw	a4,-860(a3)
	lw	a2,1256(a5)
	li	a5,4096
	add	a5,s3,a5
	sw	a2,4(a4)
	lw	a2,-420(a5)
	li	a4,4096
	addi	a4,a4,-232
	sw	a2,-204(a3)
	lw	a2,-416(a5)
	add	a4,s3,a4
	li	a5,36864
	sw	a2,-212(a3)
	lbu	t5,0(a4)
	lbu	t4,1(a4)
	lbu	t3,2(a4)
	lbu	a7,3(a4)
	lbu	a6,4(a4)
	lbu	a3,6(a4)
	lbu	a2,5(a4)
	lbu	a4,7(a4)
	addi	a5,a5,-244
	li	a0,36864
	li	a1,4096
	add	a5,s5,a5
	addi	a0,a0,-268
	addi	a1,a1,-288
	sb	t5,0(a5)
	sb	t4,1(a5)
	sb	t3,2(a5)
	sb	a7,3(a5)
	sb	a6,4(a5)
	sb	a2,5(a5)
	sb	a3,6(a5)
	sb	a4,7(a5)
	add	a1,s3,a1
	li	a2,24
	add	a0,s5,a0
	call	memcpy
	li	a1,4096
	li	a0,36864
	addi	a1,a1,-224
	addi	a0,a0,-236
	add	a1,s3,a1
	li	a2,24
	add	a0,s5,a0
	call	memcpy
	mv	a0,s5
	call	h265FrameMoveStatusAnalyse
	li	s1,32768
	li	a5,24576
	addi	s1,s1,992
	add	a5,s5,a5
	add	s1,s5,s1
	sw	a0,-1192(a5)
	mv	a0,s1
	call	VbrOptFrameMovingLevelStat
	mv	a0,s1
	call	VbrOptUpdateInfo
.L2315:
	li	a4,20480
	add	s3,s3,a4
	lw	a5,-1348(s3)
	bne	a5,zero,.L2447
.L2316:
	lw	a5,884(s5)
	li	a4,76
	lw	a3,112(s5)
	mul	a5,a5,a4
	li	a4,16384
	add	a4,s5,a4
	li	a2,1
	lw	a1,1236(a4)
	slli	a3,a3,3
	lw	a4,1256(a4)
	add	a5,s5,a5
	lw	a5,896(a5)
	beq	a5,a2,.L2448
	li	a5,36864
	add	a5,s5,a5
	sw	a3,-956(a5)
	sw	a1,-952(a5)
	sw	a4,-948(a5)
.L2319:
	mv	a0,s5
	call	h265UpdateFrameCount
	j	.L2320
.L2442:
	sw	s7,316(sp)
	sw	s9,308(sp)
	sw	s2,336(sp)
	sw	s4,328(sp)
	sw	s10,304(sp)
	sw	s11,300(sp)
	lw	s4,24(s5)
	li	a3,16384
	add	s7,s5,a3
	add	a3,s4,a3
	lw	a2,712(a3)
	lw	a4,708(a3)
	lw	a0,716(a3)
	lw	a1,720(a3)
	add	a4,a4,a2
	lw	a2,1232(s7)
	lw	s2,1652(s6)
	add	a4,a4,a0
	add	a4,a4,a1
	add	a4,a4,a2
	add	a5,s4,a5
	li	a2,4096
	lw	s10,-2012(a5)
	addi	a2,a2,-2048
	sw	a4,704(a3)
	mv	a0,s2
	li	a1,0
	sw	zero,-104(s0)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	call	memset
	li	a5,36864
	add	a5,s5,a5
	lw	a3,648(a5)
	li	a4,28672
	add	a4,s5,a4
	sw	a3,-608(s6)
	lw	a2,636(a5)
	lw	s9,-1784(s6)
	li	a3,19
	sw	a2,-576(s6)
	lw	a2,1472(a5)
	sw	a2,260(s6)
	lw	a5,1476(a5)
	sw	a5,264(s6)
	lhu	a5,420(a4)
	sw	s9,-1780(s6)
	srli	a4,a5,8
	slli	a5,a5,8
	or	a5,a4,a5
	sh	a5,-612(s6)
	lbu	a5,605(s10)
	sb	a5,-1776(s6)
	lbu	a5,606(s10)
	sb	a5,-1775(s6)
	lw	a5,-560(s7)
	sw	a5,-1772(s6)
	lw	a5,-556(s7)
	sw	a5,-1768(s6)
	lw	a5,-552(s7)
	sw	zero,-1760(s6)
	sw	a5,-1764(s6)
	lw	a5,-604(s7)
	sw	a5,-1756(s6)
	beq	a5,a3,.L2449
.L2236:
	li	a4,16384
	add	a4,s5,a4
	lw	a3,-536(a4)
	li	a5,20480
	add	a5,s5,a5
	sw	a3,-1728(a5)
	lw	a2,-624(a4)
	lw	a3,-2012(a5)
	li	a0,20480
	sw	a2,-1716(a5)
	lw	a2,-620(a4)
	li	a1,8192
	addi	a0,a0,-976
	sw	a2,-1712(a5)
	lw	a2,-616(a4)
	addi	a1,a1,-1284
	add	a0,s5,a0
	sw	a2,-1708(a5)
	lw	a6,-612(a4)
	add	a1,s4,a1
	li	a2,36
	sw	a6,-1704(a5)
	lw	a4,-608(a4)
	sw	a3,-1020(a5)
	sw	a4,-1700(a5)
	call	memcpy
	lw	a5,176(s5)
	li	a3,1
	li	a4,0
	beq	a5,a3,.L2239
	addi	a5,a5,-2
	snez	a5,a5
	add	a4,a5,a3
.L2239:
	li	a5,20480
	add	a5,s5,a5
	sw	a4,-1752(a5)
	lw	a4,180(s5)
	li	a3,24576
	add	a3,s5,a3
	sw	a4,-1748(a5)
	lw	a2,152(s5)
	li	a4,274878464
	addi	a4,a4,-557
	sw	a2,-1740(a5)
	lw	a2,-1240(a3)
	lw	a0,-1964(a5)
	lw	a1,-1960(a5)
	mulh	a3,a2,a4
	srai	a2,a2,31
	srai	a3,a3,6
	sub	a3,a3,a2
	sw	a3,-1736(a5)
	lw	a3,172(s5)
	sw	a0,-1724(a5)
	mulh	a4,a3,a4
	srai	a3,a3,31
	srai	a4,a4,6
	sub	a4,a4,a3
	sw	a4,-1732(a5)
	bgt	a1,zero,.L2240
	lw	a1,-1720(a5)
.L2240:
	li	s6,20480
	add	s6,s5,s6
	sw	a1,-1720(s6)
	lw	a4,88(s5)
	li	a5,24576
	add	a5,s5,a5
	sw	a4,-1632(s6)
	lw	a4,-1288(a5)
	li	s11,16384
	add	s10,s5,s11
	sw	a4,-1072(s6)
	lw	a4,1448(s10)
	li	s7,20480
	addi	s7,s7,-940
	sw	a4,-1076(s6)
	lw	a4,864(s5)
	li	a1,8192
	add	s7,s5,s7
	sw	a4,-1744(s6)
	lw	a4,-1232(a5)
	addi	a1,a1,-1832
	add	a1,s4,a1
	sw	a4,-1628(s6)
	lw	a5,-1224(a5)
	li	a2,256
	mv	a0,s7
	sw	a5,-1624(s6)
	lw	a5,1240(s10)
	add	s11,s4,s11
	sw	a5,-1068(s6)
	lw	a5,1244(s10)
	sw	a5,-1064(s6)
	lw	a5,1248(s10)
	sw	a5,-1060(s6)
	lw	a5,1284(s10)
	sw	a5,-1040(s6)
	lw	a5,1280(s10)
	sw	a5,-1044(s6)
	lw	a5,1276(s10)
	sw	a5,-1048(s6)
	lw	a5,1272(s10)
	sw	a5,-1052(s6)
	lw	a5,1292(s10)
	sw	a5,-1036(s6)
	lw	a5,1288(s10)
	sw	a5,-1032(s6)
	call	memcpy
	lw	a5,1368(s10)
	li	a7,76
	lw	a4,1644(s6)
	sw	a5,-652(s6)
	lw	a5,1364(s10)
	li	a6,4096
	add	a6,s4,a6
	sw	a5,-648(s6)
	lw	a5,1388(s10)
	mv	a2,s9
	lla	a1,.LC279
	sw	a5,-644(s6)
	lw	a5,1392(s10)
	mv	a0,s2
	sw	a5,-640(s6)
	lw	a5,1384(s10)
	sw	a5,-636(s6)
	lw	a5,1208(s10)
	lw	a3,36(a5)
	sw	a3,-632(s6)
	lw	t3,44(a5)
	sub	a3,a3,t3
	sw	a3,-628(s6)
	lw	a3,44(a5)
	sw	a3,-620(s6)
	lw	a5,56(a5)
	sw	a5,-624(s6)
	lw	a5,160(s5)
	sw	a5,-616(s6)
	lw	a5,884(s5)
	mul	a5,a5,a7
	add	a5,s5,a5
	lw	a5,896(a5)
	sw	a5,-1696(s6)
	lw	a5,1256(s10)
	sw	a4,-1684(s6)
	sw	a5,-1692(s6)
	lw	a5,112(s5)
	slli	a5,a5,3
	sw	a5,-1680(s6)
	lw	a5,1236(s10)
	sw	a5,-1676(s6)
	lw	a3,568(a6)
	call	sprintf
	mv	s10,a0
	lla	a2,.LC280
	lla	a1,.LC281
	add	a0,s2,a0
	call	sprintf
	lw	a4,-1752(s6)
	lw	a3,-1748(s6)
	addi	s10,s10,50
	slli	a5,a4,2
	add	a5,a5,a4
	slli	a5,a5,2
	lla	a2,.LANCHOR1
	add	a2,a2,a5
	add	a0,s2,s10
	lla	a1,.LC282
	call	sprintf
	lw	a5,1620(s11)
	lw	a4,1616(s11)
	lbu	a7,-1775(s6)
	lbu	a6,-1776(s6)
	lbu	a3,-611(s6)
	lbu	a2,-612(s6)
	add	s10,a0,s10
	lla	a1,.LC283
	add	a0,s2,s10
	call	sprintf
	lw	a5,-1760(s6)
	lw	a4,-1764(s6)
	lw	a3,-1768(s6)
	lw	a2,-1772(s6)
	lw	a6,724(s11)
	add	s9,a0,s10
	add	a0,s2,s9
	lla	a1,.LC284
	call	sprintf
	lw	a4,-1756(s6)
	lw	a5,-1876(s6)
	lw	a1,-972(s6)
	slli	a4,a4,4
	slli	a5,a5,4
	add	s9,a0,s9
	lla	a2,.LANCHOR1+60
	lla	a3,.LANCHOR1+428
	add	a2,a2,a4
	add	a3,a3,a5
	add	a0,s2,s9
	lbu	a5,-1890(s6)
	lla	a4,.LC263
	beq	a1,zero,.L2241
	bne	a5,zero,.L2450
.L2242:
	li	t3,20480
	add	t3,s5,t3
	lw	a1,-1020(t3)
	lw	a7,-1712(t3)
	lw	a6,-1700(t3)
	lw	a5,-1716(t3)
	sw	a1,24(sp)
	lw	a1,-1704(t3)
	sw	a1,20(sp)
	lw	a1,-1708(t3)
	sw	a1,16(sp)
	lw	a1,-952(t3)
	sw	a1,12(sp)
	lw	t4,-956(t3)
	lla	a1,.LC285
	sw	t4,8(sp)
	lw	t4,-960(t3)
	sw	t4,4(sp)
	lw	t3,-964(t3)
	sw	t3,0(sp)
	call	sprintf
	add	s6,a0,s9
.L2243:
	li	a1,20480
	add	a1,s5,a1
	lw	a6,-1724(a1)
	lw	a2,-1740(a1)
	lw	a3,-1736(a1)
	lw	a4,-1732(a1)
	lw	a5,-1744(a1)
	add	a0,s2,s6
	beq	a6,zero,.L2245
	lw	a6,-1720(a1)
	lla	a1,.LC287
	call	sprintf
	add	s6,a0,s6
.L2246:
	li	a5,20480
	add	a5,s5,a5
	lw	a4,-1632(a5)
	li	a3,7
	lw	a1,-1076(a5)
	add	a0,s2,s6
	lla	a2,.LANCHOR1+604
	bleu	a4,a3,.L2247
	mv	a4,a3
.L2247:
	li	t4,20480
	add	t4,s5,t4
	lw	a5,-1072(t4)
	lw	a3,-1628(t4)
	lw	t3,-1624(t4)
	addi	a5,a5,-1
	slli	a4,a4,4
	slli	a5,a5,4
	slli	a3,a3,4
	lla	t5,.LANCHOR1+892
	lla	a7,.LANCHOR1+796
	slli	t3,t3,3
	add	a2,a2,a4
	lla	a6,.LANCHOR1+924
	add	a7,a7,a5
	lla	t6,.LANCHOR1+732
	add	a5,t5,a3
	li	a4,1
	slli	t5,a1,3
	andi	a1,a1,-3
	add	a6,a6,t3
	add	a3,t6,t5
	beq	a1,a4,.L2451
	mv	a4,a7
	lla	a1,.LC290
	call	sprintf
	add	s9,a0,s6
.L2249:
	li	a2,20480
	add	a2,s5,a2
	lw	a5,-1068(a2)
	add	a0,s2,s9
	beq	a5,zero,.L2250
	lw	a3,-1060(a2)
	lw	a2,-1064(a2)
	lla	a1,.LC291
	call	sprintf
	add	s9,a0,s9
.L2251:
	mv	s6,s7
	lla	s10,.LANCHOR0
	addi	s7,s0,-84
	li	s11,8
	j	.L2253
.L2252:
	addi	s8,s8,1
	addi	s6,s6,32
	beq	s8,s11,.L2452
.L2253:
	lw	a5,0(s6)
	beq	a5,zero,.L2252
	lw	t1,8(s6)
	lbu	a7,12(s6)
	lw	a3,16(s6)
	lw	a5,24(s6)
	lw	a4,20(s6)
	lw	a6,28(s6)
	lw	a2,992(s10)
	lw	a1,996(s10)
	lw	a0,1000(s10)
	sw	t1,0(sp)
	lw	t1,1004(s10)
	slli	a7,a7,3
	sw	a2,-84(s0)
	sw	a1,-80(s0)
	mv	a2,s8
	sw	a0,-76(s0)
	add	a7,s7,a7
	add	a0,s2,s9
	add	a5,a3,a5
	add	a6,a4,a6
	lla	a1,.LC293
	sw	t1,-72(s0)
	addi	s8,s8,1
	call	sprintf
	add	s9,s9,a0
	addi	s6,s6,32
	bne	s8,s11,.L2253
.L2452:
	li	s6,20480
	add	s6,s5,s6
	lw	a3,-648(s6)
	lw	a2,-652(s6)
	lla	a1,.LC294
	add	a0,s2,s9
	call	sprintf
	lw	a4,-636(s6)
	lw	a2,-644(s6)
	lw	a3,-640(s6)
	add	s8,a0,s9
	add	a0,s2,s8
	lla	a1,.LC295
	call	sprintf
	lw	a4,-1696(s6)
	add	s8,a0,s8
	li	a5,1
	add	a0,s2,s8
	lla	a2,.LC267
	bne	a4,a5,.L2255
	lla	a2,.LC266
.L2255:
	li	s7,20480
	li	a3,16384
	add	s7,s5,s7
	add	a3,s5,a3
	lw	a5,-1680(s7)
	lw	a4,-1676(s7)
	lw	a3,1256(a3)
	lla	a1,.LC296
	li	s6,4096
	call	sprintf
	add	s6,s4,s6
	lw	a4,84(s5)
	lw	a5,80(s5)
	lw	a3,576(s6)
	add	s8,a0,s8
	add	a2,a4,a5
	add	a2,a2,a3
	add	a0,s2,s8
	lla	a1,.LC297
	call	sprintf
	lw	a1,500(s6)
	lw	a6,168(s6)
	lw	a7,172(s6)
	lw	a4,176(s6)
	lw	a5,180(s6)
	lw	a2,160(s6)
	lw	a3,164(s6)
	sw	a1,32(sp)
	lw	a1,488(s6)
	add	s8,a0,s8
	add	a0,s2,s8
	sw	a1,28(sp)
	lw	a1,480(s6)
	sw	a1,24(sp)
	lw	t3,456(s6)
	lw	t4,460(s6)
	lla	a1,.LC298
	sw	t3,16(sp)
	sw	t4,20(sp)
	lw	t3,464(s6)
	lw	t4,468(s6)
	sw	t3,8(sp)
	sw	t4,12(sp)
	lw	t3,448(s6)
	lw	t4,452(s6)
	sw	t3,0(sp)
	sw	t4,4(sp)
	call	sprintf
	lw	t3,-24(s6)
	lw	t4,-20(s6)
	lw	a6,56(s6)
	lw	a7,60(s6)
	lw	a4,48(s6)
	lw	a5,52(s6)
	lw	a2,568(s6)
	sw	t3,32(sp)
	sw	t4,36(sp)
	lw	t3,-32(s6)
	lw	t4,-28(s6)
	add	s8,a0,s8
	sw	t3,24(sp)
	sw	t4,28(sp)
	lw	a3,536(s6)
	add	a0,s2,s8
	lla	a1,.LC299
	sw	a3,16(sp)
	lw	a3,524(s6)
	sw	a3,12(sp)
	lw	a3,516(s6)
	sw	a3,8(sp)
	lw	t3,-136(s6)
	lw	t4,-132(s6)
	sw	t3,0(sp)
	sw	t4,4(sp)
	call	sprintf
	lw	a1,-64(s6)
	lw	a6,64(s6)
	lw	a7,68(s6)
	lw	a4,-112(s6)
	lw	a5,-108(s6)
	lw	a2,-48(s6)
	lw	a3,-44(s6)
	add	s8,a0,s8
	sw	a1,0(sp)
	add	a0,s2,s8
	lla	a1,.LC300
	call	sprintf
	lw	a1,-76(s6)
	lw	a5,-124(s6)
	lw	a6,72(s6)
	lw	a7,76(s6)
	lw	a4,-128(s6)
	lw	a2,-40(s6)
	lw	a3,-36(s6)
	add	s8,a0,s8
	sw	a1,0(sp)
	add	a0,s2,s8
	lla	a1,.LC301
	call	sprintf
	lw	a5,1392(s7)
	add	s7,a0,s8
	bne	a5,zero,.L2453
.L2256:
	li	s6,20480
	add	s6,s5,s6
	lw	a6,-616(s6)
	lw	a5,-624(s6)
	lw	a4,-620(s6)
	lw	a3,-628(s6)
	lw	a2,-632(s6)
	lla	a1,.LC303
	add	a0,s2,s7
	call	sprintf
	lw	a2,-1728(s6)
	li	s8,4096
	li	s6,16384
	add	s6,s4,s6
	add	s8,s4,s8
	lw	a7,692(s6)
	lw	a6,700(s6)
	lw	a5,696(s6)
	lw	a4,720(s6)
	lbu	a3,1796(s8)
	add	s7,a0,s7
	lla	a1,.LANCHOR1+1196
	slli	a2,a2,3
	add	a2,a1,a2
	add	a0,s2,s7
	lla	a1,.LC304
	call	sprintf
	lw	a4,708(s6)
	lw	a5,712(s6)
	lw	a6,716(s6)
	lbu	a3,1797(s8)
	add	a2,a4,a5
	add	s7,a0,s7
	add	a2,a2,a6
	add	a0,s2,s7
	lla	a1,.LC305
	call	sprintf
	lw	a2,688(s6)
	lw	a3,704(s6)
	add	s7,a0,s7
	add	a0,s2,s7
	lla	a1,.LC306
	call	sprintf
	lbu	a2,728(s6)
	add	s7,a0,s7
	bne	a2,zero,.L2454
.L2257:
	li	a5,4096
	li	s6,20480
	add	s4,s4,a5
	add	s6,s5,s6
	lw	a4,1644(s6)
	lw	a2,-1780(s6)
	lw	a3,568(s4)
	add	a0,s2,s7
	lla	a1,.LC308
	call	sprintf
	li	a6,4096
	add	a5,a0,s7
	addi	a6,a6,-2048
	bgtu	a5,a6,.L2455
	sw	a5,1656(s6)
.L2259:
	li	s11,20480
	add	s11,s5,s11
	lw	s2,1660(s11)
	li	s9,16384
	li	a2,4096
	add	s9,s5,s9
	addi	a2,a2,-1024
	li	a1,0
	mv	a0,s2
	lw	s7,-472(s9)
	lw	s6,-476(s9)
	lw	s4,24(s5)
	li	s8,36864
	call	memset
	addi	s8,s8,608
	li	a0,20480
	add	s8,s5,s8
	addi	a0,a0,-604
	li	a2,1292
	mv	a1,s8
	add	a0,s5,a0
	call	memcpy
	li	s10,36864
	add	a5,s5,s10
	lw	a3,524(a5)
	addi	a2,s8,1008
	li	a4,6
	sw	a3,1028(s11)
	lw	a5,520(a5)
	sw	a2,-124(s0)
	sw	a5,1024(s11)
	lw	a5,1448(s9)
	beq	a5,a4,.L2261
	addi	a5,s8,1144
	sw	a5,-124(s0)
.L2261:
	li	a0,4096
	li	s8,20480
	mv	a1,a0
	addi	s8,s8,-1780
	add	s8,s5,s8
	addi	a0,a0,-1628
	addi	a1,a1,1852
	add	a1,s4,a1
	li	a2,116
	add	a0,s8,a0
	call	memcpy
	li	a1,12288
	li	a0,4096
	addi	a1,a1,-592
	addi	a0,a0,-1512
	add	a1,s4,a1
	li	a2,138
	add	a0,s8,a0
	call	memcpy
	li	a1,16384
	li	a0,4096
	addi	a1,a1,56
	addi	a0,a0,-1284
	add	a1,s4,a1
	li	a2,360
	add	a0,s8,a0
	call	memcpy
	li	s9,20480
	li	a0,4096
	addi	a0,a0,-924
	addi	a1,s9,-1348
	li	a2,252
	add	a0,s8,a0
	add	a1,s4,a1
	call	memcpy
	add	a4,s5,s9
	lbu	a5,1032(a4)
	li	a2,3
	mv	a3,a5
	bleu	a5,a2,.L2262
	mv	a3,a2
.L2262:
	li	a5,20480
	sb	a3,1032(a4)
	add	a5,s5,a5
	lbu	a1,1228(a5)
	lbu	a2,1336(a5)
	lbu	a3,1280(a5)
	snez	a1,a1
	snez	a2,a2
	snez	a3,a3
	li	a4,4096
	sb	a1,1228(a5)
	sb	a2,1336(a5)
	sb	a3,1280(a5)
	add	a4,s4,a4
	lbu	a3,600(a4)
	li	a2,28672
	add	a2,s5,a2
	sb	a3,960(a5)
	lbu	a0,601(a4)
	li	a3,16384
	add	a1,s4,a3
	sb	a0,961(a5)
	lw	a2,416(a2)
	add	a3,s5,a3
	sw	a2,964(a5)
	lbu	a2,452(a1)
	sb	a2,968(a5)
	lw	a3,1444(a3)
	sw	a3,972(a5)
	lbu	a3,602(a4)
	sb	a3,976(a5)
	beq	a3,zero,.L2263
	mul	a0,s7,s6
	lbu	a4,1136(a4)
	li	s6,4096
	mv	s10,s6
	sb	a4,977(a5)
	li	s9,20480
	addi	s9,s9,-1620
	addi	s6,s6,652
	addi	s10,s10,1180
	add	s9,s5,s9
	call	__floatunsisf
	lw	s8,.LC11
	mv	s7,a0
	add	s6,s4,s6
	add	s10,s4,s10
	sw	s1,-128(s0)
.L2264:
	addi	s11,s6,-44
	mv	s1,s9
.L2265:
	lw	a0,0(s11)
	addi	s11,s11,4
	addi	s1,s1,4
	call	__floatsisf
	mv	a1,s8
	call	__mulsf3
	mv	a1,s7
	call	__divsf3
	sw	a0,-4(s1)
	bne	s6,s11,.L2265
	addi	s6,s6,44
	addi	s9,s9,44
	bne	s10,s6,.L2264
	li	a0,20480
	li	a1,4096
	addi	a0,a0,-1092
	addi	a1,a1,1688
	add	a0,s5,a0
	add	a1,s4,a1
	li	a2,16
	lw	s1,-128(s0)
	call	memcpy
.L2263:
	li	a4,16384
	add	a4,s5,a4
	lw	a3,1504(a4)
	li	a5,20480
	add	a5,s5,a5
	sw	a3,-1672(a5)
	lw	a3,1512(a4)
	li	a2,4
	sw	a3,-1668(a5)
	lw	a3,1516(a4)
	sw	a3,-1664(a5)
	lw	a4,1520(a4)
	sw	a4,-1660(a5)
	lw	a3,52(s5)
	lw	a4,108(a3)
	bleu	a4,a2,.L2267
	mv	a4,a2
.L2267:
	sw	a4,-1656(a5)
	lw	a2,88(a3)
	li	a5,20480
	li	a4,4
	add	a5,s5,a5
	bleu	a2,a4,.L2268
	mv	a2,a4
.L2268:
	li	a4,24576
	sw	a2,-1652(a5)
	add	a4,s5,a4
	lw	a2,-1312(a4)
	li	a5,20480
	add	a5,s5,a5
	sw	a2,-1648(a5)
	lw	a1,108(s5)
	li	a2,28672
	add	a2,s5,a2
	sw	a1,-1640(a5)
	lw	a0,-1220(a4)
	lw	a6,-2008(a5)
	lw	a1,-2004(a5)
	sw	a0,-1636(a5)
	lw	a7,-1212(a4)
	li	a0,2
	sb	a7,978(a5)
	lw	a7,-1208(a4)
	sb	a7,979(a5)
	lw	a7,-1204(a4)
	sw	a7,980(a5)
	lw	a4,-1200(a4)
	sw	a4,984(a5)
	lbu	a4,436(a2)
	sw	a6,988(a5)
	sw	a4,1020(a5)
	bleu	a1,a0,.L2269
	mv	a1,a0
.L2269:
	li	a4,20480
	sw	a1,992(a5)
	add	a5,s5,a4
	lw	a2,-1996(a5)
	lw	a1,-2000(a5)
	lw	a4,-1988(a5)
	sw	a2,1000(a5)
	sw	a1,996(a5)
	li	a2,2
	bleu	a4,a2,.L2270
	mv	a4,a2
.L2270:
	li	s10,20480
	add	s6,s5,s10
	sw	a4,1008(a5)
	lw	a2,-1984(s6)
	lw	a4,-1980(s6)
	li	a5,4096
	sw	a2,1012(s6)
	sw	a4,1016(s6)
	lw	a2,224(a3)
	add	a5,s4,a5
	lw	a4,1644(s6)
	sw	a2,944(s6)
	lw	a0,232(a3)
	lw	a2,-1780(s6)
	lla	a1,.LC310
	sw	a0,956(s6)
	lw	a6,236(a3)
	mv	a0,s2
	li	s8,36864
	sw	a6,948(s6)
	lw	a3,228(a3)
	add	s8,s5,s8
	sw	a3,952(s6)
	lw	a3,568(a5)
	call	sprintf
	lbu	a3,961(s6)
	lbu	a2,960(s6)
	mv	s7,a0
	lla	a1,.LC311
	add	a0,s2,a0
	call	sprintf
	mv	a5,a0
	lw	a1,.LC229
	lw	a0,1940(s8)
	add	s7,s7,a5
	call	__mulsf3
	lw	a1,.LC229
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC229
	mv	s9,a0
	lw	a0,1964(s8)
	call	__mulsf3
	lw	a1,.LC229
	call	__mulsf3
	call	__fixsfsi
	mv	a5,a0
	lw	a1,.LC229
	lw	a0,1960(s8)
	mv	s8,a5
	call	__mulsf3
	lw	a1,.LC229
	call	__mulsf3
	call	__fixsfsi
	mv	a2,a0
	mv	a4,s9
	mv	a3,s8
	add	a0,s2,s7
	lla	a1,.LC312
	call	sprintf
	li	a5,16384
	add	a5,s4,a5
	lbu	a2,992(a5)
	lbu	a3,684(s6)
	add	s7,s7,a0
	add	a0,s2,s7
	lla	a1,.LC313
	call	sprintf
	lw	t3,1332(s6)
	add	a1,s4,s10
	lhu	a7,-1856(a1)
	lhu	a6,-1860(a1)
	lw	a4,952(s6)
	lw	a3,956(s6)
	lw	a2,944(s6)
	lw	a5,948(s6)
	sw	t3,8(sp)
	lw	t3,1320(s6)
	add	s7,s7,a0
	add	a0,s2,s7
	sw	t3,4(sp)
	lhu	a1,-1858(a1)
	sw	a1,0(sp)
	lla	a1,.LC314
	call	sprintf
	mv	a5,a0
	lw	a1,.LC11
	lw	a0,1016(s6)
	add	s7,s7,a5
	lw	s8,1012(s6)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,1008(s6)
	lw	a2,992(s6)
	lw	a5,1000(s6)
	lw	a4,996(s6)
	lw	t4,988(s6)
	slli	a3,a1,2
	add	a3,a3,a1
	lla	t3,.LANCHOR1+1400
	lla	a1,.LANCHOR1+1340
	slli	a2,a2,3
	slli	a3,a3,2
	mv	a6,a0
	srli	a5,a5,3
	add	a3,a1,a3
	add	a0,s2,s7
	mv	a7,s8
	srli	a4,a4,3
	sw	t4,0(sp)
	add	a2,t3,a2
	lla	a1,.LC315
	call	sprintf
	lbu	a5,688(s6)
	add	s7,s7,a0
	beq	a5,zero,.L2271
	lbu	a2,690(s6)
	add	a0,s2,s7
	bne	a2,zero,.L2456
	lbu	a4,.LC322
	lbu	a5,.LC322+1
	lbu	a7,.LC322+2
	lbu	a6,.LC322+3
	lbu	a1,.LC322+4
	lbu	a2,.LC322+5
	lbu	a3,.LC322+6
	sb	a4,0(a0)
	sb	a5,1(a0)
	lbu	a4,.LC322+7
	lbu	a5,.LC322+8
	addi	s7,s7,8
	sb	a7,2(a0)
	sb	a6,3(a0)
	sb	a1,4(a0)
	sb	a2,5(a0)
	sb	a3,6(a0)
	sb	a4,7(a0)
	sb	a5,8(a0)
.L2275:
	li	a3,20480
	add	a3,s5,a3
	lbu	a2,786(a3)
	bne	a2,zero,.L2457
.L2276:
	li	s6,20480
	add	s6,s5,s6
	lbu	a5,780(s6)
	add	a0,s2,s7
	beq	a5,zero,.L2277
	lw	a1,800(s6)
	lbu	a5,790(s6)
	lw	a7,772(s6)
	lw	a6,768(s6)
	lbu	a4,789(s6)
	lbu	a3,782(s6)
	lbu	a2,783(s6)
	sw	a1,8(sp)
	lw	a1,796(s6)
	sw	a1,4(sp)
	lw	a1,792(s6)
	sw	a1,0(sp)
	lla	a1,.LC324
	call	sprintf
	lbu	a5,784(s6)
	add	s7,s7,a0
	beq	a5,zero,.L2271
	lbu	a1,749(s6)
	lbu	a7,737(s6)
	lbu	a6,736(s6)
	lbu	a5,735(s6)
	lbu	a4,734(s6)
	lbu	a3,733(s6)
	lbu	a2,732(s6)
	sw	a1,80(sp)
	lbu	a1,748(s6)
	sw	a1,76(sp)
	lbu	a1,747(s6)
	sw	a1,72(sp)
	lbu	a1,746(s6)
	sw	a1,68(sp)
	lbu	a0,745(s6)
	lla	a1,.LC325
	sw	a0,64(sp)
	lbu	t3,744(s6)
	add	a0,s2,s7
	sw	t3,60(sp)
	lbu	t3,743(s6)
	sw	t3,56(sp)
	lbu	t3,742(s6)
	sw	t3,52(sp)
	lbu	t3,741(s6)
	sw	t3,48(sp)
	lbu	t3,758(s6)
	sw	t3,44(sp)
	lbu	t3,757(s6)
	sw	t3,40(sp)
	lbu	t3,756(s6)
	sw	t3,36(sp)
	lbu	t3,755(s6)
	sw	t3,32(sp)
	lbu	t3,754(s6)
	sw	t3,28(sp)
	lbu	t3,753(s6)
	sw	t3,24(sp)
	lbu	t3,752(s6)
	sw	t3,20(sp)
	lbu	t3,751(s6)
	sw	t3,16(sp)
	lbu	t3,750(s6)
	sw	t3,12(sp)
	lbu	t3,740(s6)
	sw	t3,8(sp)
	lbu	t3,739(s6)
	sw	t3,4(sp)
	lbu	t3,738(s6)
	sw	t3,0(sp)
	call	sprintf
	add	s7,s7,a0
.L2271:
	li	a1,16384
	add	a1,s5,a1
	lw	a0,1320(a1)
	li	s11,20480
	add	s11,s5,s11
	lw	a7,1308(a1)
	lw	a5,-1652(s11)
	lw	a4,-1656(s11)
	lw	a6,-1648(s11)
	lw	a3,972(s11)
	lbu	a2,968(s11)
	sw	a0,8(sp)
	lw	a0,1316(a1)
	lla	t3,.LANCHOR1+1424
	slli	a5,a5,4
	sw	a0,4(sp)
	lw	a1,1312(a1)
	lla	a0,.LANCHOR1+1504
	slli	a4,a4,4
	add	a5,t3,a5
	add	a4,a0,a4
	sw	a1,0(sp)
	add	a0,s2,s7
	lla	a1,.LC327
	call	sprintf
	lbu	a5,976(s11)
	add	s9,s7,a0
	bne	a5,zero,.L2458
.L2278:
	li	a5,16384
	add	a5,s5,a5
	lw	a5,1448(a5)
	beq	a5,zero,.L2459
.L2279:
	li	s6,20480
	add	s6,s5,s6
	lw	a0,1020(s6)
	li	a3,4096
	add	a3,s4,a3
	li	a1,24576
	lw	a2,-1636(s6)
	lw	a7,984(s6)
	lw	a6,980(s6)
	lbu	a5,979(s6)
	lbu	a4,978(s6)
	lw	a3,1800(a3)
	add	a1,s5,a1
	sw	a0,4(sp)
	lw	a1,-1196(a1)
	add	a0,s2,s9
	sw	a1,0(sp)
	lla	a1,.LC332
	call	sprintf
	lbu	a2,905(s6)
	add	s11,s9,a0
	add	a0,s2,s11
	beq	a2,zero,.L2280
	lbu	a5,908(s6)
	lbu	a7,902(s6)
	lbu	a6,909(s6)
	lbu	a4,907(s6)
	lbu	a3,906(s6)
	sw	zero,4(sp)
	lbu	a1,903(s6)
	sw	a1,0(sp)
	lla	a1,.LC333
	call	sprintf
	lbu	a5,906(s6)
	add	s11,s11,a0
	beq	a5,zero,.L2281
	lbu	a5,918(s6)
	lla	a2,.LC269
	bne	a5,zero,.L2282
	lla	a2,.LC268
.L2282:
	li	a1,20480
	add	a1,s5,a1
	lhu	a7,808(a1)
	lhu	a6,806(a1)
	lhu	a5,804(a1)
	lbu	a4,921(a1)
	lbu	a3,920(a1)
	lhu	a1,810(a1)
	add	a0,s2,s11
	sw	a1,0(sp)
	lla	a1,.LC334
	call	sprintf
	add	s11,s11,a0
.L2281:
	li	a5,20480
	add	a5,s5,a5
	lbu	a4,907(a5)
	bne	a4,zero,.L2460
.L2283:
	li	t3,20480
	add	s6,s5,t3
	lw	a5,-608(s6)
	lla	s7,.LANCHOR1+1868
	bne	a5,zero,.L2461
.L2285:
	li	a5,16384
	add	a5,s5,a5
	lw	a4,1448(a5)
	li	a5,4
	beq	a4,a5,.L2290
	li	t3,20480
	add	t3,s5,t3
	lbu	a1,188(t3)
	lw	a7,204(t3)
	lw	a6,200(t3)
	lw	a5,196(t3)
	lw	a4,192(t3)
	lbu	a3,144(t3)
	lw	a2,256(t3)
	sw	a1,56(sp)
	lbu	a1,187(t3)
	sw	a1,52(sp)
	lbu	a1,186(t3)
	sw	a1,48(sp)
	lw	a1,252(t3)
	sw	a1,44(sp)
	lw	a0,248(t3)
	lla	a1,.LC349
	sw	a0,40(sp)
	lw	t5,244(t3)
	add	a0,s2,s11
	sw	t5,36(sp)
	lw	t5,240(t3)
	sw	t5,32(sp)
	lw	t5,236(t3)
	sw	t5,28(sp)
	lw	t5,232(t3)
	sw	t5,24(sp)
	lw	t5,228(t3)
	sw	t5,20(sp)
	lw	t5,224(t3)
	sw	t5,16(sp)
	lw	t5,220(t3)
	sw	t5,12(sp)
	lw	t5,216(t3)
	sw	t5,8(sp)
	lw	t5,212(t3)
	sw	t5,4(sp)
	lw	t3,208(t3)
	sw	t3,0(sp)
	call	sprintf
	add	s11,s11,a0
.L2290:
	li	a5,16384
	add	s6,s4,a5
	lw	a4,528(s6)
	bne	a4,zero,.L2462
.L2291:
	li	a5,12288
	add	a5,s4,a5
	lw	a2,-448(a5)
	add	a0,s2,s11
	beq	a2,zero,.L2292
	lw	a3,-444(a5)
	lla	a1,.LC351
	call	sprintf
	add	s11,s11,a0
.L2293:
	li	s6,20480
	add	s6,s5,s6
	lbu	a3,1228(s6)
	lbu	a0,1280(s6)
	lbu	a4,1336(s6)
	lw	a7,180(s6)
	li	a5,2
	sub	a0,a5,a0
	sub	a4,a5,a4
	sub	a5,a5,a3
	slli	a2,a7,2
	slli	a6,a0,2
	slli	a1,a4,2
	slli	a3,a5,2
	add	a1,a1,a4
	add	a2,a2,a7
	lbu	a4,1229(s6)
	add	a6,a6,a0
	add	a3,a3,a5
	slli	a6,a6,2
	slli	a5,a1,2
	slli	a3,a3,2
	slli	a2,a2,2
	add	a6,s7,a6
	add	a5,s7,a5
	add	a3,s7,a3
	add	a2,s7,a2
	lla	a1,.LC353
	add	a0,s2,s11
	call	sprintf
	lbu	a2,1224(s6)
	lbu	a1,1032(s6)
	lbu	a7,1042(s6)
	lbu	a6,1041(s6)
	lbu	a5,1040(s6)
	lbu	a4,1039(s6)
	lbu	a3,1038(s6)
	sw	a2,80(sp)
	lbu	t3,1223(s6)
	slli	a2,a1,2
	add	a2,a2,a1
	sw	t3,76(sp)
	lbu	a1,1222(s6)
	add	s7,s11,a0
	slli	a2,a2,2
	sw	a1,72(sp)
	lhu	a1,1220(s6)
	lla	a0,.LANCHOR1+1680
	add	a2,a0,a2
	sw	a1,68(sp)
	lhu	a1,1218(s6)
	add	a0,s2,s7
	sw	a1,64(sp)
	lhu	a1,1216(s6)
	sw	a1,60(sp)
	lhu	t3,1214(s6)
	lla	a1,.LC354
	sw	t3,56(sp)
	lw	t3,1124(s6)
	sw	t3,52(sp)
	lw	t3,1120(s6)
	sw	t3,48(sp)
	lw	t3,1116(s6)
	sw	t3,44(sp)
	lw	t3,1112(s6)
	sw	t3,40(sp)
	lw	t3,1108(s6)
	sw	t3,36(sp)
	lw	t3,1104(s6)
	sw	t3,32(sp)
	lw	t3,1100(s6)
	sw	t3,28(sp)
	lw	t3,1096(s6)
	sw	t3,24(sp)
	lw	t3,1092(s6)
	sw	t3,20(sp)
	lw	t3,1088(s6)
	sw	t3,16(sp)
	lw	t3,1084(s6)
	sw	t3,12(sp)
	lw	t3,1080(s6)
	sw	t3,8(sp)
	lbu	t3,1053(s6)
	sw	t3,4(sp)
	lbu	t3,1052(s6)
	sw	t3,0(sp)
	call	sprintf
	lw	a1,1164(s6)
	lbu	t3,1036(s6)
	add	s7,s7,a0
	sw	a1,-128(s0)
	lw	a1,1168(s6)
	lw	a2,1136(s6)
	lw	a3,1140(s6)
	sw	a1,-132(s0)
	lw	a4,1144(s6)
	lw	a5,1148(s6)
	lw	a6,1152(s6)
	lw	a7,1156(s6)
	lw	t1,1160(s6)
	lw	s11,1172(s6)
	lw	s10,1176(s6)
	lw	s9,1180(s6)
	lbu	t4,1210(s6)
	lbu	t5,1211(s6)
	lbu	t6,1212(s6)
	lw	t0,1184(s6)
	lw	t2,1188(s6)
	add	a0,s2,s7
	lhu	s6,1034(s6)
	lla	a1,.LC271
	bne	t3,zero,.L2294
	lla	a1,.LC270
.L2294:
	li	t3,20480
	add	t3,s5,t3
	lbu	s8,1037(t3)
	lla	t3,.LC273
	bne	s8,zero,.L2295
	lla	t3,.LC272
.L2295:
	sw	a1,48(sp)
	lw	a1,-132(s0)
	sw	s6,44(sp)
	sw	s9,20(sp)
	sw	a1,8(sp)
	lw	a1,-128(s0)
	sw	t3,52(sp)
	sw	t2,40(sp)
	sw	a1,4(sp)
	sw	t0,36(sp)
	sw	t6,32(sp)
	sw	t5,28(sp)
	sw	t4,24(sp)
	sw	s10,16(sp)
	sw	s11,12(sp)
	sw	t1,0(sp)
	lla	a1,.LC355
	li	s8,20480
	call	sprintf
	add	s6,s5,s8
	lw	a4,1392(s6)
	add	s9,s7,a0
	bne	a4,zero,.L2463
.L2296:
	li	a5,16384
	add	a5,s5,a5
	lw	a5,1448(a5)
	beq	a5,zero,.L2297
	li	a4,6
	beq	a5,a4,.L2297
.L2298:
	li	a5,4096
	li	s6,20480
	add	s4,s4,a5
	add	s6,s5,s6
	lw	a4,1644(s6)
	lw	a3,568(s4)
	lw	a2,-1780(s6)
	add	a0,s2,s9
	lla	a1,.LC360
	call	sprintf
	lw	a4,-120(s0)
	li	a6,4096
	add	a5,s9,a0
	addi	a6,a6,-1024
	lw	a3,0(a4)
	bgt	a5,a6,.L2464
	sw	a5,1664(s6)
.L2304:
	li	a4,20480
	add	a4,s5,a4
	lw	a4,1656(a4)
	beq	a4,zero,.L2305
.L2301:
	li	a2,20480
	add	a2,s5,a2
	lw	a2,1652(a2)
	sw	a4,-100(s0)
	sw	a2,-104(s0)
.L2305:
	beq	a5,zero,.L2306
.L2302:
	li	a4,20480
	add	a4,s5,a4
	lw	a4,1660(a4)
	sw	a5,-92(s0)
	sw	a4,-96(s0)
.L2306:
	li	a5,20480
	add	a5,s5,a5
	lw	a5,-1784(a5)
	li	s2,2
	sw	a5,-88(s0)
	bleu	a3,s2,.L2465
.L2308:
	li	a5,16384
	add	a5,s5,a5
	lw	a4,-592(a5)
	lw	a0,-588(a5)
	addi	a1,s0,-104
	lw	a5,100(a4)
	jalr	a5
	lw	s2,336(sp)
	lw	s4,328(sp)
	lw	s7,316(sp)
	lw	s8,312(sp)
	lw	s9,308(sp)
	lw	s10,304(sp)
	lw	s11,300(sp)
	j	.L2235
.L2451:
	lw	t3,264(t4)
	lw	a1,260(t4)
	lla	a4,.LANCHOR1+1036
	lla	t4,.LANCHOR1+940
	slli	t3,t3,5
	slli	a1,a1,5
	sw	a6,4(sp)
	sw	a5,0(sp)
	add	a6,t4,t3
	add	a5,a4,a1
	lla	a4,.LANCHOR1+1180
	lla	a1,.LC289
	call	sprintf
	add	s9,a0,s6
	j	.L2249
.L2297:
	li	s6,36864
	add	s6,s5,s6
	lw	a0,-792(s6)
	lw	a1,.LC171
	add	s10,s2,s9
	call	__mulsf3
	call	__fixsfsi
	lw	a2,-124(s0)
	sw	a0,-128(s0)
	lw	a4,12(a2)
	lw	a1,64(a2)
	lw	a3,8(a2)
	lw	a5,4(a2)
	lw	s11,16(a2)
	sw	a4,-136(s0)
	mv	a4,a2
	lw	a2,0(a2)
	sw	a1,56(sp)
	lw	a1,60(a4)
	slli	s8,a3,2
	add	s8,s8,a3
	sw	a1,52(sp)
	lw	a3,56(a4)
	slli	s7,a5,2
	add	s7,s7,a5
	sw	a3,48(sp)
	lw	a5,52(a4)
	lw	a1,.LC171
	lla	a3,.LANCHOR1+1680
	sw	a5,44(sp)
	lw	a5,48(a4)
	slli	s8,s8,2
	slli	s7,s7,2
	sw	a5,40(sp)
	lw	a5,44(a4)
	add	s8,a3,s8
	add	s7,a3,s7
	sw	a5,36(sp)
	lw	a5,40(a4)
	sw	a2,-132(s0)
	sw	a5,32(sp)
	lw	a5,36(a4)
	sw	a5,28(sp)
	lw	a0,-796(s6)
	call	__mulsf3
	call	__fixsfsi
	sw	a0,24(sp)
	lw	a0,-800(s6)
	lw	a1,.LC171
	call	__mulsf3
	call	__fixsfsi
	sw	a0,20(sp)
	lw	a0,-804(s6)
	lw	a1,.LC171
	call	__mulsf3
	call	__fixsfsi
	sw	a0,16(sp)
	lw	a0,-808(s6)
	lw	a1,.LC171
	call	__mulsf3
	call	__fixsfsi
	sw	a0,12(sp)
	lw	a0,-780(s6)
	lw	a1,.LC171
	call	__mulsf3
	call	__fixsfsi
	sw	a0,8(sp)
	lw	a0,-784(s6)
	lw	a1,.LC171
	call	__mulsf3
	call	__fixsfsi
	sw	a0,4(sp)
	lw	a1,.LC171
	lw	a0,-788(s6)
	call	__mulsf3
	call	__fixsfsi
	lw	a2,-132(s0)
	lw	a4,-136(s0)
	lw	a7,-128(s0)
	mv	a6,s8
	mv	a3,s11
	mv	a5,s7
	sw	a0,0(sp)
	lla	a1,.LC358
	mv	a0,s10
	call	sprintf
	lw	a1,.LC171
	mv	s7,a0
	lw	a0,-756(s6)
	add	s7,s9,s7
	add	s11,s2,s7
	call	__mulsf3
	call	__fixsfsi
	mv	a7,a0
	lw	a1,.LC171
	lw	a0,-760(s6)
	sw	a7,-132(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC171
	mv	s10,a0
	lw	a0,-764(s6)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC171
	mv	s9,a0
	lw	a0,-768(s6)
	call	__mulsf3
	call	__fixsfsi
	mv	a4,a0
	lw	a1,.LC171
	lw	a0,-772(s6)
	sw	a4,-128(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC171
	mv	s8,a0
	lw	a0,-776(s6)
	call	__mulsf3
	call	__fixsfsi
	lw	a4,-124(s0)
	lw	a1,.LC171
	sw	a0,-124(s0)
	lbu	a5,69(a4)
	sw	a5,12(sp)
	lbu	a5,68(a4)
	sw	a5,8(sp)
	lw	a0,-748(s6)
	call	__mulsf3
	call	__fixsfsi
	sw	a0,4(sp)
	lw	a1,.LC171
	lw	a0,-752(s6)
	call	__mulsf3
	call	__fixsfsi
	lw	a7,-132(s0)
	lw	a4,-128(s0)
	lw	a2,-124(s0)
	mv	a5,s9
	sw	a0,0(sp)
	mv	a6,s10
	mv	a3,s8
	mv	a0,s11
	lla	a1,.LC359
	call	sprintf
	add	s9,s7,a0
	j	.L2298
.L2221:
	lw	a5,-120(s0)
	li	a3,1
	sw	a3,32(s1)
	lw	a5,0(a5)
	bne	a4,a3,.L2224
.L2223:
	li	a4,3
	bgtu	a5,a4,.L2325
	li	a5,20480
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,s5,a5
	lw	a5,1644(a5)
	lw	a1,12(a4)
	li	a4,4096
	addi	a4,a4,1932
	lla	a3,.LANCHOR0+964
	lla	a2,.LC12
	lla	a0,.LC275
	call	_printk
	li	a5,16384
	add	a5,s5,a5
	li	a4,1
	sw	a4,-640(a5)
	lw	a4,84(s5)
	lw	a5,-120(s0)
	addi	a4,a4,1
	sw	a4,84(s5)
	lw	a5,0(a5)
	lw	a3,32(s1)
	j	.L2219
.L2245:
	lla	a1,.LC288
	call	sprintf
	add	s6,a0,s6
	j	.L2246
.L2241:
	beq	a5,zero,.L2244
	lbu	a5,-1884(s6)
	lla	a4,.LC265
	beq	a5,zero,.L2244
	lla	a4,.LC264
.L2244:
	li	a1,20480
	add	a1,s5,a1
	lw	t3,-1020(a1)
	lw	a7,-1712(a1)
	lw	a6,-1700(a1)
	lw	a5,-1716(a1)
	sw	t3,8(sp)
	lw	t3,-1704(a1)
	sw	t3,4(sp)
	lw	a1,-1708(a1)
	sw	a1,0(sp)
	lla	a1,.LC286
	call	sprintf
	add	s6,a0,s9
	j	.L2243
.L2250:
	li	a5,16384
	add	a5,s5,a5
	lw	a1,120(a5)
	lw	a7,-1044(a2)
	lw	a6,-1040(a2)
	lw	a5,-1052(a2)
	lw	a4,-1048(a2)
	lw	a3,-1036(a2)
	lw	a2,-1032(a2)
	sw	a1,0(sp)
	lla	a1,.LC292
	call	sprintf
	add	s9,a0,s9
	j	.L2251
.L2292:
	li	a2,0
	lla	a1,.LC352
	call	sprintf
	addi	s11,s11,12
	j	.L2293
.L2280:
	li	a2,0
	lla	a1,.LC340
	call	sprintf
	addi	s11,s11,15
	j	.L2283
.L2449:
	lbu	a5,-581(s7)
	bne	a5,zero,.L2466
	lbu	a5,-582(s7)
	beq	a5,zero,.L2238
	li	a5,21
	sw	a5,-1756(s6)
	j	.L2236
.L2459:
	li	a3,20480
	add	a3,s5,a3
	lw	a2,176(a3)
	lw	a0,148(a3)
	lw	t4,152(a3)
	lw	a7,168(a3)
	lw	a6,164(a3)
	lw	a5,160(a3)
	lw	a4,156(a3)
	sw	a2,4(sp)
	lw	t5,172(a3)
	slli	a1,t4,2
	slli	a2,a0,2
	add	a3,a1,t4
	add	a2,a2,a0
	lla	a1,.LANCHOR1+1588
	lla	a0,.LANCHOR1+1568
	slli	a3,a3,1
	slli	a2,a2,2
	add	a3,a0,a3
	add	a2,a1,a2
	add	a0,s2,s9
	sw	t5,0(sp)
	lla	a1,.LC331
	call	sprintf
	add	s9,s9,a0
	j	.L2279
.L2458:
	lw	a0,-1600(s11)
	call	__fixsfsi
	mv	s10,a0
	lw	a0,-1604(s11)
	call	__fixsfsi
	mv	s8,a0
	lw	a0,-1608(s11)
	call	__fixsfsi
	mv	s7,a0
	lw	a0,-1612(s11)
	call	__fixsfsi
	mv	a4,a0
	lw	a0,-1616(s11)
	sw	a4,-132(s0)
	call	__fixsfsi
	mv	s6,a0
	lw	a0,-1620(s11)
	call	__fixsfsi
	lbu	a5,977(s11)
	sw	a0,-128(s0)
	sw	a5,20(sp)
	lw	a0,-1580(s11)
	call	__fixsfsi
	sw	a0,16(sp)
	lw	a0,-1584(s11)
	call	__fixsfsi
	sw	a0,12(sp)
	lw	a0,-1588(s11)
	call	__fixsfsi
	sw	a0,8(sp)
	lw	a0,-1592(s11)
	call	__fixsfsi
	sw	a0,4(sp)
	lw	a0,-1596(s11)
	call	__fixsfsi
	lw	a4,-132(s0)
	lw	a2,-128(s0)
	mv	a7,s10
	mv	a5,s7
	mv	a3,s6
	mv	a6,s8
	lla	a1,.LC328
	sw	a0,0(sp)
	add	a0,s2,s9
	call	sprintf
	lbu	a6,-1088(s11)
	lbu	a4,-1090(s11)
	lbu	a2,-1092(s11)
	mv	t4,a0
	lw	a0,964(s11)
	add	s9,s9,t4
	sw	a6,-136(s0)
	sw	a4,-132(s0)
	sw	a2,-128(s0)
	call	__fixsfsi
	lbu	s10,-1087(s11)
	lbu	s8,-1089(s11)
	lbu	s7,-1091(s11)
	sw	a0,40(sp)
	lbu	a5,-1077(s11)
	lw	a6,-136(s0)
	lw	a4,-132(s0)
	sw	a5,36(sp)
	lbu	a3,-1078(s11)
	lw	a2,-128(s0)
	add	s6,s2,s9
	sw	a3,32(sp)
	lbu	a1,-1079(s11)
	mv	a7,s10
	mv	a5,s8
	sw	a1,28(sp)
	lbu	t3,-1080(s11)
	mv	a3,s7
	lla	a1,.LC329
	sw	t3,24(sp)
	lbu	t3,-1081(s11)
	mv	a0,s6
	sw	t3,20(sp)
	lbu	t3,-1082(s11)
	sw	t3,16(sp)
	lbu	t3,-1083(s11)
	sw	t3,12(sp)
	lbu	t3,-1084(s11)
	sw	t3,8(sp)
	lbu	t3,-1085(s11)
	sw	t3,4(sp)
	lbu	t3,-1086(s11)
	sw	t3,0(sp)
	call	sprintf
	li	t3,4096
	add	t3,s4,t3
	lbu	a1,1736(t3)
	lbu	a7,1725(t3)
	lbu	a6,1724(t3)
	lbu	a5,1723(t3)
	lbu	a4,1722(t3)
	lbu	a3,1721(t3)
	lbu	a2,1720(t3)
	sw	a1,40(sp)
	lbu	a1,1735(t3)
	add	s9,s9,a0
	add	a0,s2,s9
	sw	a1,36(sp)
	lbu	a1,1734(t3)
	sw	a1,32(sp)
	lbu	a1,1733(t3)
	sw	a1,28(sp)
	lbu	a1,1732(t3)
	sw	a1,24(sp)
	lbu	t4,1731(t3)
	lla	a1,.LC330
	sw	t4,20(sp)
	lbu	t4,1730(t3)
	sw	t4,16(sp)
	lbu	t4,1729(t3)
	sw	t4,12(sp)
	lbu	t4,1728(t3)
	sw	t4,8(sp)
	lbu	t4,1727(t3)
	sw	t4,4(sp)
	lbu	t3,1726(t3)
	sw	t3,0(sp)
	call	sprintf
	add	s9,s9,a0
	j	.L2278
.L2461:
	lw	a4,-540(s6)
	lw	a2,-604(s6)
	lw	a0,-432(s6)
	lw	a1,.LC11
	sw	a4,-132(s0)
	sw	a2,-128(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	s10,1028(s6)
	lw	s9,-532(s6)
	lw	s8,-536(s6)
	lw	s7,-600(s6)
	sw	a0,32(sp)
	lw	a0,-436(s6)
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	sw	a0,28(sp)
	lw	a0,-440(s6)
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	sw	a0,24(sp)
	lw	a0,-444(s6)
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	sw	a0,20(sp)
	lw	a0,-448(s6)
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	sw	a0,16(sp)
	lw	a0,-452(s6)
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	sw	a0,12(sp)
	lw	a0,-456(s6)
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	sw	a0,8(sp)
	lw	a0,-460(s6)
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	sw	a0,4(sp)
	lw	a1,1024(s6)
	lw	a4,-132(s0)
	lw	a2,-128(s0)
	mv	a5,s8
	add	a0,s2,s11
	sw	a1,0(sp)
	mv	a7,s10
	mv	a6,s9
	mv	a3,s7
	lla	a1,.LC341
	call	sprintf
	li	a5,16384
	add	a5,s5,a5
	lw	a4,1448(a5)
	li	a5,2
	add	s11,s11,a0
	beq	a4,a5,.L2467
.L2286:
	li	t3,20480
	add	s8,s5,t3
	lw	a4,-592(s8)
	lw	a5,76(s8)
	li	a3,40960
	lbu	a2,-596(s8)
	lbu	a1,82(s8)
	lhu	s10,84(s8)
	lw	s9,-588(s8)
	sw	a4,-136(s0)
	add	a3,s5,a3
	lbu	a4,-584(s8)
	sw	a5,40(sp)
	lw	a6,-2008(a3)
	slli	a5,a1,2
	add	a5,a5,a1
	sw	a6,36(sp)
	lw	a3,-2012(a3)
	lla	a0,.LANCHOR1+1820
	slli	a5,a5,2
	sw	a3,32(sp)
	lbu	a3,70(s8)
	lla	s6,.LANCHOR1+1760
	add	s6,s6,a5
	sw	a3,28(sp)
	lbu	a3,69(s8)
	lw	a1,.LC11
	sw	a4,-128(s0)
	sw	a3,24(sp)
	lbu	a3,68(s8)
	sw	a2,-132(s0)
	add	s7,s2,s11
	slli	a3,a3,4
	add	a5,a0,a3
	sw	a5,20(sp)
	lbu	a5,81(s8)
	sw	a5,16(sp)
	lbu	a5,80(s8)
	sw	a5,12(sp)
	lw	a0,92(s8)
	call	__mulsf3
	call	__fixsfsi
	sw	a0,8(sp)
	lw	a0,88(s8)
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	sw	a0,4(sp)
	lhu	a1,86(s8)
	lw	a4,-136(s0)
	lw	a3,-128(s0)
	lw	a2,-132(s0)
	mv	a0,s7
	sw	a1,0(sp)
	mv	a7,s10
	lla	a1,.LC343
	mv	a6,s6
	mv	a5,s9
	call	sprintf
	lw	a1,-572(s8)
	add	s11,s11,a0
	lla	s7,.LANCHOR1+1868
	bne	a1,zero,.L2468
.L2287:
	li	t3,36864
	add	t3,s5,t3
	lw	a1,524(t3)
	li	s6,20480
	add	s6,s5,s6
	lbu	a2,96(s6)
	lw	a7,112(s6)
	lw	a6,108(s6)
	lw	a5,104(s6)
	lw	a4,100(s6)
	lbu	a3,97(s6)
	sw	a1,64(sp)
	lw	a1,528(t3)
	sw	a1,60(sp)
	lbu	a1,-155(s6)
	sw	a1,56(sp)
	lbu	a1,-156(s6)
	sw	a1,52(sp)
	lbu	a0,-157(s6)
	lla	a1,.LC346
	sw	a0,48(sp)
	lbu	t5,-158(s6)
	add	a0,s2,s11
	sw	t5,44(sp)
	lbu	t5,-154(s6)
	sw	t5,40(sp)
	lbu	t5,-159(s6)
	sw	t5,36(sp)
	lw	t5,-336(t3)
	sw	t5,32(sp)
	lw	t5,-328(t3)
	sw	t5,28(sp)
	lw	t5,-340(t3)
	sw	t5,24(sp)
	lw	t5,-332(t3)
	sw	t5,20(sp)
	lw	t5,-348(t3)
	sw	t5,16(sp)
	lw	t5,-344(t3)
	sw	t5,12(sp)
	lw	t5,-356(t3)
	sw	t5,8(sp)
	lw	t5,-352(t3)
	sw	t5,4(sp)
	lw	t3,-360(t3)
	sw	t3,0(sp)
	call	sprintf
	lbu	a2,116(s6)
	add	s11,s11,a0
	bne	a2,zero,.L2288
	li	a5,40960
	add	a5,s5,a5
	lw	a5,-2012(a5)
	beq	a5,zero,.L2289
.L2288:
	li	t3,20480
	add	t3,s5,t3
	lbu	a0,146(t3)
	li	a1,40960
	add	a1,s5,a1
	lw	a6,128(t3)
	lw	a5,124(t3)
	lw	a4,132(t3)
	lbu	a3,117(t3)
	lw	a7,-2004(a1)
	sw	a0,24(sp)
	lbu	a1,143(t3)
	sw	a1,20(sp)
	lbu	a1,142(t3)
	sw	a1,16(sp)
	lbu	a1,141(t3)
	sw	a1,12(sp)
	lbu	a0,140(t3)
	lla	a1,.LC347
	sw	a0,8(sp)
	lw	t5,136(t3)
	add	a0,s2,s11
	sw	t5,4(sp)
	lw	t3,120(t3)
	sw	t3,0(sp)
	call	sprintf
	add	s11,s11,a0
.L2289:
	li	t3,20480
	add	t3,s5,t3
	lbu	a0,1242(t3)
	lbu	a1,1373(t3)
	lw	a2,1356(t3)
	lbu	a6,1372(t3)
	lw	a5,1368(t3)
	lw	a4,1364(t3)
	lbu	a3,1360(t3)
	sw	a0,44(sp)
	lbu	a0,1241(t3)
	lla	a7,.LANCHOR1+1948
	slli	a2,a2,4
	sw	a0,40(sp)
	lbu	a0,1240(t3)
	add	a2,a7,a2
	slli	a7,a1,2
	sw	a0,36(sp)
	lbu	a0,1239(t3)
	add	a7,a7,a1
	slli	a7,a7,2
	sw	a0,32(sp)
	lbu	a0,1238(t3)
	add	a7,s7,a7
	lla	a1,.LC348
	sw	a0,28(sp)
	lbu	a0,1237(t3)
	sw	a0,24(sp)
	lbu	a0,1236(t3)
	sw	a0,20(sp)
	lbu	t5,1235(t3)
	add	a0,s2,s11
	sw	t5,16(sp)
	lbu	t5,1234(t3)
	sw	t5,12(sp)
	lbu	t5,1233(t3)
	sw	t5,8(sp)
	lbu	t5,1232(t3)
	sw	t5,4(sp)
	lbu	t3,1231(t3)
	sw	t3,0(sp)
	call	sprintf
	add	s11,s11,a0
	j	.L2285
.L2463:
	li	t4,36864
	add	t4,s5,t4
	lw	a1,132(t4)
	lw	a7,1464(s6)
	lw	a6,1460(s6)
	lw	a5,1456(s6)
	lw	a4,1440(s6)
	lw	a3,1444(s6)
	lw	a2,1396(s6)
	sw	a1,192(sp)
	lw	a1,128(t4)
	add	s8,s4,s8
	sw	a1,188(sp)
	lw	a1,1612(s6)
	sw	a1,184(sp)
	lw	a1,1608(s6)
	sw	a1,180(sp)
	lw	a0,1620(s6)
	lla	a1,.LC356
	sw	a0,176(sp)
	lw	t5,1616(s6)
	add	a0,s2,s9
	sw	t5,172(sp)
	lw	t5,1600(s6)
	sw	t5,168(sp)
	lw	t5,1604(s6)
	sw	t5,164(sp)
	lw	t5,1596(s6)
	sw	t5,160(sp)
	lw	t5,1592(s6)
	sw	t5,156(sp)
	lw	t5,1588(s6)
	sw	t5,152(sp)
	lw	t5,1584(s6)
	sw	t5,148(sp)
	lw	t5,1580(s6)
	sw	t5,144(sp)
	lw	t5,1576(s6)
	sw	t5,140(sp)
	lw	t5,1564(s6)
	sw	t5,136(sp)
	lw	t5,1560(s6)
	sw	t5,132(sp)
	lw	t5,1572(s6)
	sw	t5,128(sp)
	lw	t5,1568(s6)
	sw	t5,124(sp)
	lw	t5,1556(s6)
	sw	t5,120(sp)
	lw	t5,1544(s6)
	sw	t5,116(sp)
	lw	t5,1552(s6)
	sw	t5,112(sp)
	lw	t5,1548(s6)
	sw	t5,108(sp)
	lw	t5,1540(s6)
	sw	t5,104(sp)
	lw	t5,1536(s6)
	sw	t5,100(sp)
	lw	t5,1528(s6)
	sw	t5,96(sp)
	lw	t5,1532(s6)
	sw	t5,92(sp)
	lw	t5,1524(s6)
	sw	t5,88(sp)
	lw	t5,1520(s6)
	sw	t5,84(sp)
	lw	t5,144(t4)
	sw	t5,80(sp)
	lw	t5,136(t4)
	sw	t5,76(sp)
	lw	t5,140(t4)
	sw	t5,72(sp)
	lw	t5,1512(s6)
	sw	t5,68(sp)
	lw	t5,1508(s6)
	sw	t5,64(sp)
	lw	t5,1504(s6)
	sw	t5,60(sp)
	lw	t5,1500(s6)
	sw	t5,56(sp)
	lw	t5,1488(s6)
	sw	t5,52(sp)
	lw	t5,1484(s6)
	sw	t5,48(sp)
	lw	t5,1480(s6)
	sw	t5,44(sp)
	lw	t5,1476(s6)
	sw	t5,40(sp)
	lw	t5,1496(s6)
	sw	t5,36(sp)
	lw	t5,1492(s6)
	sw	t5,32(sp)
	lw	t5,124(t4)
	sw	t5,28(sp)
	lw	t4,120(t4)
	sw	t4,24(sp)
	lw	t4,1432(s6)
	sw	t4,20(sp)
	lw	t4,1428(s6)
	sw	t4,16(sp)
	lw	t4,1448(s6)
	sw	t4,12(sp)
	lw	t4,1472(s6)
	sw	t4,8(sp)
	lw	t4,1452(s6)
	sw	t4,4(sp)
	lw	t4,1468(s6)
	sw	t4,0(sp)
	call	sprintf
	mv	s7,a0
	lw	a0,-724(s8)
	add	s9,s9,s7
	call	__fixsfsi
	lw	t3,-744(s8)
	lw	a6,1632(s6)
	lw	a5,1628(s6)
	lw	a4,1640(s6)
	lw	a3,1636(s6)
	lbu	a2,1624(s6)
	slli	t3,t3,4
	lla	a1,.LANCHOR1+2012
	add	a1,a1,t3
	mv	a7,a0
	sw	a1,0(sp)
	add	a0,s2,s9
	lla	a1,.LC357
	call	sprintf
	add	s9,s9,a0
	j	.L2296
.L2462:
	lw	a4,540(s6)
	lw	a3,536(s6)
	lw	a2,532(s6)
	lw	a0,576(s6)
	sw	a4,-136(s0)
	sw	a3,-132(s0)
	sw	a2,-128(s0)
	call	__fixsfsi
	lw	s10,564(s6)
	lw	s9,552(s6)
	lw	s8,544(s6)
	sw	a0,24(sp)
	lw	a0,572(s6)
	call	__fixsfsi
	sw	a0,20(sp)
	lw	a5,560(s6)
	sw	a5,16(sp)
	lw	a5,548(s6)
	sw	a5,12(sp)
	lw	a5,568(s6)
	sw	a5,8(sp)
	lw	a5,556(s6)
	sw	a5,4(sp)
	lw	a0,580(s6)
	call	__fixsfsi
	lw	a4,-136(s0)
	lw	a3,-132(s0)
	lw	a2,-128(s0)
	sw	a0,0(sp)
	mv	a7,s10
	add	a0,s2,s11
	mv	a6,s9
	mv	a5,s8
	lla	a1,.LC350
	call	sprintf
	add	s11,s11,a0
	j	.L2291
.L2454:
	lw	a3,988(s6)
	li	a4,16384
	addi	a4,a4,729
	add	a0,s2,s7
	add	a4,s4,a4
	lla	a1,.LC307
	call	sprintf
	add	s7,s7,a0
	j	.L2257
.L2453:
	lw	a1,-60(s6)
	lw	a6,80(s6)
	lw	a7,84(s6)
	lw	a4,-96(s6)
	lw	a5,-92(s6)
	lw	a2,-56(s6)
	lw	a3,-52(s6)
	add	a0,s2,s7
	sw	a1,0(sp)
	lla	a1,.LC302
	call	sprintf
	add	s7,s7,a0
	j	.L2256
.L2460:
	lbu	a5,919(a5)
	lla	a2,.LC269
	bne	a5,zero,.L2284
	lla	a2,.LC268
.L2284:
	li	a5,12288
	add	a5,s4,a5
	lw	a4,-652(a5)
	lla	a0,.LANCHOR1+1648
	li	s6,20480
	slli	a5,a4,2
	add	a5,a5,a4
	slli	a5,a5,1
	add	s6,s5,s6
	add	a0,a0,a5
	li	a1,16384
	lbu	a7,923(s6)
	lbu	a6,922(s6)
	lbu	a5,912(s6)
	lbu	a4,911(s6)
	lbu	a3,910(s6)
	add	a1,s5,a1
	sw	a0,28(sp)
	lw	a0,-512(a1)
	sw	a0,24(sp)
	lw	a1,-524(a1)
	add	a0,s2,s11
	sw	a1,20(sp)
	lbu	a1,927(s6)
	sw	a1,16(sp)
	lbu	t3,926(s6)
	lla	a1,.LC335
	sw	t3,12(sp)
	lbu	t3,913(s6)
	sw	t3,8(sp)
	lbu	t3,925(s6)
	sw	t3,4(sp)
	lbu	t3,924(s6)
	sw	t3,0(sp)
	call	sprintf
	lhu	a1,816(s6)
	lbu	a7,930(s6)
	lbu	a6,929(s6)
	lbu	a5,931(s6)
	lbu	a4,928(s6)
	lbu	a3,915(s6)
	lbu	a2,914(s6)
	sw	a1,8(sp)
	lhu	a1,814(s6)
	add	s7,s11,a0
	add	a0,s2,s7
	sw	a1,4(sp)
	lhu	a1,812(s6)
	sw	a1,0(sp)
	lla	a1,.LC336
	call	sprintf
	lhu	a7,938(s6)
	lhu	a6,936(s6)
	lhu	a5,934(s6)
	lhu	a4,932(s6)
	lbu	a3,917(s6)
	lbu	a2,916(s6)
	add	s7,s7,a0
	add	a0,s2,s7
	lla	a1,.LC337
	call	sprintf
	lhu	a1,878(s6)
	lhu	a7,870(s6)
	lhu	a6,868(s6)
	lhu	a5,866(s6)
	lhu	a4,864(s6)
	lhu	a3,862(s6)
	lhu	a2,860(s6)
	sw	a1,12(sp)
	lhu	a1,876(s6)
	add	s7,s7,a0
	add	a0,s2,s7
	sw	a1,8(sp)
	lhu	a1,874(s6)
	sw	a1,4(sp)
	lhu	a1,872(s6)
	sw	a1,0(sp)
	lla	a1,.LC338
	call	sprintf
	lhu	a1,900(s6)
	lhu	a7,890(s6)
	lhu	a6,888(s6)
	lhu	a5,886(s6)
	lhu	a4,884(s6)
	lhu	a3,882(s6)
	lhu	a2,880(s6)
	sw	a1,16(sp)
	lhu	a1,898(s6)
	add	s7,s7,a0
	add	a0,s2,s7
	sw	a1,12(sp)
	lhu	a1,896(s6)
	sw	a1,8(sp)
	lhu	a1,894(s6)
	sw	a1,4(sp)
	lhu	a1,892(s6)
	sw	a1,0(sp)
	lla	a1,.LC339
	call	sprintf
	add	s11,s7,a0
	j	.L2283
.L2456:
	lbu	a7,695(s6)
	lbu	a6,696(s6)
	lbu	a5,694(s6)
	lbu	a4,693(s6)
	lbu	a3,692(s6)
	lla	a1,.LC316
	call	sprintf
	lbu	a3,.LC317
	lbu	a4,.LC317+1
	add	s7,s7,a0
	add	a5,s2,s7
	sb	a3,0(a5)
	sb	a4,1(a5)
	lbu	t5,.LC317+2
	lbu	t4,.LC317+3
	lbu	t3,.LC317+4
	lbu	a7,.LC317+5
	lbu	a6,.LC317+6
	lbu	a1,.LC317+7
	lbu	a2,.LC317+8
	lbu	a3,.LC317+9
	lbu	a4,.LC317+10
	sb	t5,2(a5)
	sb	t4,3(a5)
	sb	t3,4(a5)
	sb	a7,5(a5)
	sb	a6,6(a5)
	sb	a1,7(a5)
	sb	a2,8(a5)
	sb	a3,9(a5)
	sb	a4,10(a5)
	lbu	a5,692(s6)
	addi	s7,s7,10
	bne	a5,zero,.L2469
.L2273:
	li	s6,20480
	add	s6,s5,s6
	lbu	a4,710(s6)
	lbu	a3,709(s6)
	lbu	a2,708(s6)
	lla	a1,.LC319
	add	a0,s2,s7
	call	sprintf
	lbu	t3,694(s6)
	add	s7,s7,a0
	li	a1,1
	lbu	a2,711(s6)
	lbu	a3,721(s6)
	lbu	a4,712(s6)
	lbu	a5,722(s6)
	lbu	a6,713(s6)
	lbu	a7,723(s6)
	add	a0,s2,s7
	beq	t3,a1,.L2470
	lla	a1,.LC321
	call	sprintf
	add	s7,s7,a0
	j	.L2275
.L2450:
	lbu	a5,-1884(s6)
	lla	a4,.LC265
	beq	a5,zero,.L2242
	lla	a4,.LC264
	j	.L2242
.L2466:
	li	a5,22
	sw	a5,-1756(s6)
	j	.L2236
.L2468:
	lbu	a7,-217(s8)
	lbu	a6,-218(s8)
	lbu	a5,-219(s8)
	lbu	a4,-220(s8)
	lbu	a3,-221(s8)
	lbu	a2,-222(s8)
	sw	a1,52(sp)
	lw	a1,-128(s8)
	add	a0,s2,s11
	sw	a1,48(sp)
	lw	a1,-132(s8)
	sw	a1,44(sp)
	lw	a1,-136(s8)
	sw	a1,40(sp)
	lw	t5,-140(s8)
	lla	a1,.LC344
	sw	t5,36(sp)
	lw	t5,-144(s8)
	sw	t5,32(sp)
	lw	t5,-148(s8)
	sw	t5,28(sp)
	lw	t5,-152(s8)
	sw	t5,24(sp)
	lbu	t5,-211(s8)
	sw	t5,20(sp)
	lbu	t5,-212(s8)
	sw	t5,16(sp)
	lbu	t5,-213(s8)
	sw	t5,12(sp)
	lbu	t5,-214(s8)
	sw	t5,8(sp)
	lbu	t5,-215(s8)
	sw	t5,4(sp)
	lbu	t5,-216(s8)
	sw	t5,0(sp)
	call	sprintf
	li	a5,4096
	add	a5,s4,a5
	lbu	a4,1677(a5)
	li	a5,2
	lbu	a7,-201(s8)
	sub	a5,a5,a4
	slli	a1,a5,2
	add	a1,a1,a5
	slli	a1,a1,2
	add	a1,s7,a1
	lbu	a6,-202(s8)
	lbu	a5,-203(s8)
	lbu	a4,-204(s8)
	lbu	a3,-205(s8)
	lbu	a2,-206(s8)
	sw	a1,52(sp)
	lw	a1,-100(s8)
	add	s11,s11,a0
	add	a0,s2,s11
	sw	a1,48(sp)
	lw	a1,-104(s8)
	sw	a1,44(sp)
	lw	a1,-108(s8)
	sw	a1,40(sp)
	lw	a1,-112(s8)
	sw	a1,36(sp)
	lw	t5,-116(s8)
	lla	a1,.LC345
	sw	t5,32(sp)
	lw	t5,-120(s8)
	sw	t5,28(sp)
	lw	t5,-124(s8)
	sw	t5,24(sp)
	lbu	t5,-195(s8)
	sw	t5,20(sp)
	lbu	t5,-196(s8)
	sw	t5,16(sp)
	lbu	t5,-197(s8)
	sw	t5,12(sp)
	lbu	t5,-198(s8)
	sw	t5,8(sp)
	lbu	t5,-199(s8)
	sw	t5,4(sp)
	lbu	t3,-200(s8)
	sw	t3,0(sp)
	call	sprintf
	add	s11,s11,a0
	j	.L2287
.L2467:
	lw	a3,312(s6)
	lw	a4,280(s6)
	lw	a5,304(s6)
	lw	s8,296(s6)
	lw	s7,292(s6)
	lw	s9,284(s6)
	lw	s10,268(s6)
	sw	a3,32(sp)
	lbu	a3,308(s6)
	slli	a2,a5,2
	lw	a1,.LC11
	sw	a3,28(sp)
	lw	a0,340(s6)
	add	a2,a2,a5
	slli	a2,a2,2
	lla	a5,.LANCHOR1+1680
	add	a2,a5,a2
	sw	a4,-136(s0)
	sw	a2,-132(s0)
	call	__mulsf3
	call	__fixsfsi
	sw	a0,24(sp)
	lw	a0,336(s6)
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	sw	a0,20(sp)
	lw	a0,332(s6)
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	sw	a0,16(sp)
	lw	a0,328(s6)
	lw	a1,.LC11
	call	__mulsf3
	call	__fixsfsi
	sw	a0,12(sp)
	lw	a1,.LC11
	lw	a0,324(s6)
	call	__mulsf3
	call	__fixsfsi
	li	a5,40960
	add	a5,s5,a5
	sw	a0,8(sp)
	lw	a0,-2044(a5)
	sw	a5,-128(s0)
	call	__fixsfsi
	lw	a5,-128(s0)
	sw	a0,4(sp)
	lw	a0,-2048(a5)
	call	__fixsfsi
	lw	a4,-136(s0)
	lw	a2,-132(s0)
	sw	a0,0(sp)
	mv	a7,s8
	add	a0,s2,s11
	mv	a6,s7
	mv	a5,s9
	mv	a3,s10
	lla	a1,.LC342
	call	sprintf
	add	s11,s11,a0
	j	.L2286
.L2448:
	li	a5,36864
	add	a5,s5,a5
	sw	a3,-944(a5)
	sw	a1,-940(a5)
	sw	a4,-936(a5)
	j	.L2319
.L2447:
	lw	a5,24(s5)
	li	a3,36864
	add	a3,s5,a3
	add	a5,a5,a4
	lw	a4,-844(a5)
	sw	a4,64(a3)
	lw	a4,-848(a5)
	sw	a4,76(a3)
	lw	a4,-1164(a5)
	srli	a4,a4,31
	sw	a4,100(a3)
	lw	a4,-884(a5)
	sw	a4,104(a3)
	lw	a4,-876(a5)
	beq	a4,zero,.L2317
	lw	a4,-1348(a5)
	snez	a4,a4
.L2317:
	li	a5,36864
	add	a5,s5,a5
	sw	a4,108(a5)
	j	.L2316
.L2277:
	li	a2,14
	lla	a1,.LC326
	call	memcpy
	addi	s7,s7,13
	j	.L2271
.L2457:
	lbu	a7,781(a3)
	lbu	a6,784(a3)
	lbu	a5,787(a3)
	lbu	a4,788(a3)
	lbu	a3,785(a3)
	add	a0,s2,s7
	lla	a1,.LC323
	call	sprintf
	add	s7,s7,a0
	j	.L2276
.L2238:
	lbu	a5,-583(s7)
	beq	a5,zero,.L2236
	li	a5,20
	sw	a5,-1756(s6)
	j	.L2236
.L2470:
	lbu	a1,731(s6)
	sw	a1,56(sp)
	lbu	a1,730(s6)
	sw	a1,52(sp)
	lbu	a1,720(s6)
	sw	a1,48(sp)
	lbu	t3,729(s6)
	lla	a1,.LC320
	sw	t3,44(sp)
	lbu	t3,719(s6)
	sw	t3,40(sp)
	lbu	t3,728(s6)
	sw	t3,36(sp)
	lbu	t3,718(s6)
	sw	t3,32(sp)
	lbu	t3,727(s6)
	sw	t3,28(sp)
	lbu	t3,717(s6)
	sw	t3,24(sp)
	lbu	t3,726(s6)
	sw	t3,20(sp)
	lbu	t3,716(s6)
	sw	t3,16(sp)
	lbu	t3,725(s6)
	sw	t3,12(sp)
	lbu	t3,715(s6)
	sw	t3,8(sp)
	lbu	t3,724(s6)
	sw	t3,4(sp)
	lbu	t3,714(s6)
	sw	t3,0(sp)
	call	sprintf
	add	s7,s7,a0
	j	.L2275
.L2469:
	lbu	a4,707(s6)
	lbu	a3,706(s6)
	lbu	a2,705(s6)
	add	a0,s2,s7
	lla	a1,.LC318
	call	sprintf
	add	s7,s7,a0
	j	.L2273
.L2464:
	li	a4,6
	bleu	a3,a4,.L2300
	lw	a4,1656(s6)
	lw	a5,1664(s6)
	bne	a4,zero,.L2301
	bne	a5,zero,.L2302
	lw	a5,-1784(s6)
	sw	a5,-88(s0)
	j	.L2308
.L2455:
	lw	a4,-120(s0)
	lw	a3,0(a4)
	li	a4,6
	bgtu	a3,a4,.L2259
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-597
	lla	a3,.LANCHOR0+1008
	lla	a2,.LC12
	lla	a0,.LC309
	call	_printk
	j	.L2259
.L2444:
	sw	s2,336(sp)
	sw	s4,328(sp)
	sw	s7,316(sp)
	sw	s8,312(sp)
	sw	s9,308(sp)
	sw	s10,304(sp)
	sw	s11,300(sp)
	call	__stack_chk_fail
.L2445:
	mv	a5,a4
	mv	a3,a6
	j	.L2219
.L2465:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,193
	lla	a3,.LANCHOR0+1060
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a3,-88(s0)
	lw	a2,-100(s0)
	lw	a1,-104(s0)
	lla	a0,.LC362
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,-120(s0)
	lw	a5,0(a5)
	bgtu	a5,s2,.L2308
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,195
	lla	a3,.LANCHOR0+1060
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a3,-88(s0)
	lw	a2,-92(s0)
	lw	a1,-96(s0)
	lla	a0,.LC363
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2308
.L2300:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,167
	lla	a3,.LANCHOR0+1032
	lla	a2,.LC12
	lla	a0,.LC361
	call	_printk
	lw	a4,-120(s0)
	lw	a5,1664(s6)
	lw	a3,0(a4)
	j	.L2304
.L2446:
	lw	a6,32(a1)
.L2324:
	li	a4,16384
	add	a4,s5,a4
	lw	a3,1208(a4)
	lw	a0,160(s5)
	lw	a7,-624(a4)
	lw	a2,36(a3)
	lw	a1,44(a3)
	sw	a0,24(sp)
	lw	a0,56(a3)
	sub	t3,a2,a1
	li	a3,20480
	sw	a0,20(sp)
	sw	a2,8(sp)
	sw	t3,12(sp)
	sw	a1,16(sp)
	add	a3,s5,a3
	lw	a3,-1784(a3)
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a1,20(a2)
	sw	a3,4(sp)
	lw	a3,-620(a4)
	li	a4,4096
	addi	a4,a4,1904
	sw	a3,0(sp)
	lla	a2,.LC12
	lla	a3,.LANCHOR0+964
	lla	a0,.LC274
	call	_printk
	lw	a4,28(s1)
	bne	a4,zero,.L2217
	lw	a3,32(s1)
	beq	a3,zero,.L2218
	j	.L2326
.L2230:
	li	a5,20480
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,s5,a5
	lw	a5,1644(a5)
	lw	a1,12(a4)
	li	a4,4096
	addi	a4,a4,1938
	lla	a3,.LANCHOR0+964
	lla	a2,.LC12
	lla	a0,.LC276
	call	_printk
	lw	a5,-120(s0)
	li	a4,16384
	add	a4,s5,a4
	li	a3,1
	lw	a5,0(a5)
	sw	a3,-640(a4)
	j	.L2229
	.size	h265AdapCallback_encodeDone, .-h265AdapCallback_encodeDone
	.section	.rodata.str1.4
	.align	2
.LC372:
	.string	"%s: %s <%s:%u>: \033[40;31mtemporary not support rc mode(%d), modify vbr\033[0m\n"
	.align	2
.LC373:
	.string	"%s: %s <%s:%u>: the set bit_rate is 0, use the encoder default bitRate:%d\n\n"
	.align	2
.LC374:
	.string	"%s: %s <%s:%u>: the set i_qp_max is 0, please check, use default 51\n\n"
	.align	2
.LC375:
	.string	"p_enc->force_key_frame = %d"
	.align	2
.LC376:
	.string	"** no config top reg before write header data"
	.align	2
.LC382:
	.string	"%s: %s <%s:%u>: Ultimate memory compression configuration, idr period exceed 60, will change to 60\n"
	.align	2
.LC383:
	.string	"%s: %s <%s:%u>: Ultimate memory compression configuration, idr period exceed 30, will change to 30\n"
	.align	2
.LC384:
	.string	"%s: %s <%s:%u>: Ultimate memory compression configuration, i_qp_min exceed 30, will change to 30\n"
	.align	2
.LC385:
	.string	"%s: %s <%s:%u>: Ultimate memory compression configuration, p_qp_min exceed 30, will change to 30\n"
	.align	2
.LC386:
	.string	"uDropFrameNum: %d, curStreamLen: %d, nIdrAccuBits: %d, mb_level_idx: %d, en_tight_mb_qp: %d, is_tight_mb_qp_case: %d, uSuperFlimitBits[%d, %d], is_ipc_case:%d, firstFrame: %d"
	.align	2
.LC387:
	.string	"curStreamLen:%d, naluBits: %d"
	.align	2
.LC388:
	.string	"frameIdx: %d, SliceQp:%d, TargetBits:%d (%d Byte)"
	.align	2
.LC389:
	.string	"nCurrFrmIdx:%d, codingType: %d, RtSliceQp: %d, updateFlag: %d, I_lambda[%d, %d, %d],P_lambda[%d, %d, %d]"
	.align	2
.LC390:
	.string	"uMode: %d"
	.align	2
.LC391:
	.string	"ImeResiSadTh[%d,%d,%d,%d,%d,%d], [%d,%d,%d,%d,%d,%d]"
	.align	2
.LC392:
	.string	"curfrmIdx: %d, [%d, %d, %d, %d], movestatus[%d, %d, %d]"
	.align	2
.LC399:
	.string	"Fact0 = %d, useDeltaQpMode = %d, bitrateFact = %d, deltalow = %d, deltaup = %d, sliceqp = %d, "
	.align	2
.LC400:
	.string	"curr_frm_idx: %d, MbDeltaQp[%d-%d-%d-%d-%d-%d-%d-%d],%d,[%d-%d-%d-%d-%d-%d-%d-%d]"
	.align	2
.LC401:
	.string	"Frm[%d], smartEn[%d], dstRate:%d, InsRateFactor:%d"
	.align	2
.LC403:
	.string	"Frm[%d]: InsFactor: %d, StParam[%d, %d, %d], FrontParam[%d, %d], RecParam[%d, %d, %d], NewBacParam[%d, %d, %d]"
	.align	2
.LC404:
	.string	"Frm[%d], lastEnlv: %d, curEnlv: %d, platMad: %d"
	.text
	.align	1
	.globl	h265ComputeEncoderParam
	.type	h265ComputeEncoderParam, @function
h265ComputeEncoderParam:
	addi	sp,sp,-496
	sw	s0,488(sp)
	sw	s3,476(sp)
	sw	s11,444(sp)
	sw	ra,492(sp)
	sw	s1,484(sp)
	sw	s2,480(sp)
	sw	s4,472(sp)
	sw	s5,468(sp)
	sw	s6,464(sp)
	sw	s7,460(sp)
	sw	s8,456(sp)
	sw	s9,452(sp)
	sw	s10,448(sp)
	addi	s0,sp,496
	li	a5,16384
	add	a5,a0,a5
	lw	a3,24(a0)
	lw	a5,1448(a5)
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	li	a4,7
	sw	a3,-392(s0)
	mv	s11,a0
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	beq	a5,a4,.L2894
.L2472:
	li	a5,20480
	add	a5,s11,a5
	lw	a5,1644(a5)
	beq	a5,zero,.L2474
	li	a4,16384
	add	a4,s11,a4
	lbu	a4,1452(a4)
	bne	a4,zero,.L2895
.L2475:
	mv	a0,s11
	call	h265CheckDynamicSettingParam
	li	a5,20480
	add	a5,s11,a5
	lw	a5,1644(a5)
	beq	a5,zero,.L2478
.L2476:
	lw	a4,0(s3)
.L2479:
	li	s1,2
	bleu	a4,s1,.L2896
.L2484:
	addi	a5,s0,-264
	mv	a0,a5
	li	a2,176
	li	a1,0
	sw	a5,-396(s0)
	call	memset
	li	a5,16384
	add	a5,s11,a5
	li	a4,1
	sb	zero,1716(a5)
	sw	zero,1720(a5)
	sw	zero,1728(a5)
	sw	zero,-636(a5)
	sw	a4,1732(a5)
.L2489:
	li	a5,16384
	add	a5,s11,a5
	lw	s1,1448(a5)
	li	s5,4
	beq	s1,s5,.L2491
	li	a3,20480
	lw	a4,864(s11)
	add	a3,s11,a3
	lw	a3,1644(a3)
	slli	a4,a4,1
	bleu	a3,a4,.L2491
	li	s2,36864
	add	s2,s11,s2
	lw	a3,1392(s2)
	andi	a4,s1,-5
	addi	s4,a4,-1
	bne	a3,zero,.L2897
	li	a4,1
	bleu	s4,a4,.L2898
.L2491:
	li	a5,36864
	add	a5,s11,a5
	lbu	a4,1896(a5)
	li	a5,1
	beq	a4,a5,.L2899
.L2499:
	li	s2,32768
	mv	a0,s11
	addi	s2,s2,992
	call	H265SmartQpLimitDown
	add	s2,s11,s2
	mv	a0,s2
	mv	a1,s11
	call	h265SmartUpdateRcParamToVencRc
	li	a4,16384
	add	a4,s11,a4
	lw	a3,-472(a4)
	li	s1,32768
	add	a5,s11,s1
	lw	a1,24(s11)
	sw	a3,1004(a5)
	lw	a2,-476(a4)
	li	a3,20480
	add	a3,s11,a3
	sw	a2,1000(a5)
	lw	a0,-440(a4)
	li	a2,2
	sw	a0,992(a5)
	lw	a0,-376(a4)
	sw	a0,1008(a5)
	lw	s4,1644(a3)
	sw	s4,1016(a5)
	lw	a4,-632(a4)
	sw	a4,1024(a5)
	beq	a4,zero,.L2517
	lbu	a2,1012(a5)
.L2517:
	li	a5,32768
	add	a5,s11,a5
	sb	a2,1013(a5)
	lw	a5,884(s11)
	li	a4,76
	li	a3,18
	mul	a5,a5,a4
	li	a4,2
	add	a5,s11,a5
	lw	a5,896(a5)
	beq	a5,a3,.L2518
	addi	a5,a5,-2
	seqz	a5,a5
	slli	a4,a5,1
.L2518:
	li	s1,32768
	add	s1,s11,s1
	sb	a4,1012(s1)
	lw	a5,864(s11)
	li	a6,24576
	add	a6,s11,a6
	sw	a5,1028(s1)
	lw	a5,152(s11)
	li	a3,20480
	add	a3,s11,a3
	sw	a5,1032(s1)
	lw	a4,172(s11)
	li	a2,4096
	add	a5,s1,a2
	sw	a4,1036(s1)
	lw	a0,-1240(a6)
	add	t4,a1,a2
	li	a4,16384
	sw	a0,1040(s1)
	lw	a0,-1964(a3)
	sh	zero,-4(a5)
	add	a4,s11,a4
	sb	a0,32(a5)
	lw	a2,836(s11)
	li	t5,1
	li	a0,36864
	sw	a2,1240(s1)
	lw	a2,-1784(a3)
	addi	a0,a0,-320
	add	a0,s11,a0
	sw	a2,1020(s1)
	lw	a2,1288(a4)
	sw	a2,-364(a5)
	lw	a2,1292(a4)
	sw	a2,-360(a5)
	lw	t3,1272(a4)
	sw	t3,-356(a5)
	lw	a2,1276(a4)
	sw	a2,-352(a5)
	lw	a7,1280(a4)
	sw	a7,-348(a5)
	lw	a1,1284(a4)
	sw	t3,-340(a5)
	sw	a7,-336(a5)
	sw	a1,-344(a5)
	sw	a1,-328(a5)
	sw	a2,-332(a5)
	lw	a2,1720(a4)
	lw	a7,.LC67
	li	a1,16384
	sw	a2,0(a5)
	lbu	a2,1716(a4)
	addi	a1,a1,1396
	add	a1,s11,a1
	sw	a2,4(a5)
	lw	t3,-1972(a3)
	li	a2,48
	sw	t3,8(a5)
	lw	a3,-1968(a3)
	sw	a3,12(a5)
	lw	a3,572(t4)
	sw	a3,-8(a5)
	lw	a3,112(s11)
	sw	zero,1048(s1)
	sw	zero,1052(s1)
	sw	a3,1044(s1)
	sw	a7,1056(s1)
	sw	zero,-400(a5)
	sh	t5,-368(a5)
	lw	a3,-1232(a6)
	sw	a3,1204(s1)
	lw	a3,-644(a4)
	sw	a3,1208(s1)
	sw	zero,-492(a5)
	lw	a3,876(s11)
	sw	a3,-488(a5)
	lw	a4,1304(a4)
	sw	a4,-324(a5)
	lw	a4,-1312(a6)
	sw	a4,-396(a5)
	call	memcpy
	bne	s4,zero,.L2519
	li	a5,8192
	add	s1,s1,a5
	sw	zero,-2032(s1)
	sw	zero,-2036(s1)
	sw	zero,-2028(s1)
	sw	zero,-2024(s1)
	sw	zero,-2000(s1)
.L2519:
	li	s1,20480
	add	s1,s11,s1
	lw	a0,-2000(s1)
	li	s4,32768
	add	s4,s11,s4
	call	__floatunsidf
	lla	a5,.LC188
	lw	a2,0(a5)
	lw	a3,4(a5)
	li	s5,4096
	add	s5,s4,s5
	call	__muldf3
	call	__fixunsdfsi
	sw	a0,16(s5)
	lw	a5,-1996(s1)
	li	a0,36864
	addi	a0,a0,-388
	sw	a5,20(s5)
	addi	a1,s11,88
	add	a0,s11,a0
	li	a2,20
	call	memcpy
	lw	s6,0(s3)
	li	a5,2
	bleu	s6,a5,.L2900
.L2520:
	li	a5,16384
	add	a5,s11,a5
	lw	a4,1324(a5)
	li	s1,32768
	add	s1,s11,s1
	li	s5,4096
	li	a5,16384
	add	s5,s1,s5
	addi	a5,a5,1240
	sw	a4,-404(s5)
	add	a5,s11,a5
	lbu	t2,0(a5)
	lbu	t6,1(a5)
	lbu	t5,2(a5)
	lbu	t4,3(a5)
	lbu	t3,4(a5)
	lbu	a7,5(a5)
	lbu	a6,6(a5)
	lbu	a0,7(a5)
	lbu	a2,8(a5)
	lbu	a3,9(a5)
	lbu	a4,10(a5)
	lbu	t0,11(a5)
	li	s4,32768
	addi	s4,s4,992
	li	a1,16384
	add	s4,s11,s4
	addi	a1,a1,1448
	sb	t2,228(s4)
	sb	t6,229(s4)
	sb	t5,230(s4)
	sb	t4,231(s4)
	sb	t3,232(s4)
	sb	a7,233(s4)
	sb	a6,234(s4)
	sb	a0,235(s4)
	sb	a2,236(s4)
	sb	a3,237(s4)
	sb	a4,238(s4)
	sb	t0,239(s4)
	add	a1,s11,a1
	li	a2,268
	addi	a0,s4,252
	call	memcpy
	li	a5,24576
	add	a5,s11,a5
	lw	a5,-1192(a5)
	mv	a4,zero
	sw	zero,-92(s5)
	sw	a5,-88(s5)
	sw	a4,-48(s5)
	lw	a1,52(s11)
	li	a0,4096
	addi	a0,a0,-1064
	add	a0,s4,a0
	addi	a1,a1,108
	li	a2,20
	call	memcpy
	li	a5,2
	bleu	s6,a5,.L2901
.L2521:
	mv	a0,s2
	call	vencRateCtrl
	li	a5,40960
	add	a5,s11,a5
	lw	a3,-1976(a5)
	li	a4,16384
	add	a4,s11,a4
	sw	a3,1256(a4)
	lw	a1,-1980(a5)
	li	a2,76
	li	a3,2
	sw	a1,1236(a4)
	lw	a4,884(s11)
	lw	a6,-1972(a5)
	lw	a0,-1968(a5)
	mul	a4,a4,a2
	lw	a1,-1964(a5)
	lw	a2,-1960(a5)
	add	a5,s11,a4
	lw	a5,896(a5)
	andi	a5,a5,-17
	beq	a5,a3,.L2902
	li	a5,24576
	sw	a6,272(s11)
	sw	a0,280(s11)
	sw	a1,284(s11)
	sw	a2,276(s11)
	add	a5,s11,a5
	lw	a2,-1212(a5)
	li	a4,2
	lw	a3,-1232(a5)
	beq	a2,a4,.L2524
.L2914:
	li	a4,36864
	add	a4,s11,a4
	lbu	a4,1052(a4)
	sw	a4,-1196(a5)
	beq	a3,zero,.L2526
	bne	a4,zero,.L2794
.L2526:
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L2903
.L2528:
	li	a4,36864
	lw	a5,24(s11)
	add	a4,s11,a4
	lw	a4,116(a4)
	li	s2,20480
	add	a5,a5,s2
	li	s1,24576
	sw	a4,-880(a5)
	add	s1,s11,s1
	lbu	a5,-1400(s1)
	bne	a5,zero,.L2904
.L2530:
	li	s2,16384
	add	s2,s11,s2
	lw	a5,-592(s2)
	lw	a0,-588(s2)
	lw	a5,16(a5)
	jalr	a5
	lw	a5,-592(s2)
	lw	a0,-588(s2)
	lw	a5,72(a5)
	jalr	a5
	li	a5,16384
	lw	s8,52(s11)
	addi	a5,a5,744
	add	a5,s11,a5
	li	a0,20480
	lw	s1,24(s11)
	lw	a3,884(s11)
	add	a0,s11,a0
	sw	a5,0(s8)
	lw	a5,-2012(a0)
	sw	zero,24(s8)
	li	a2,4096
	sw	a5,20(s8)
	lw	a5,1448(s2)
	add	a2,s1,a2
	li	a1,24576
	sw	a5,212(s8)
	sw	a5,548(a2)
	lw	a5,-484(s2)
	add	a1,s11,a1
	li	a4,-1431654400
	sw	a5,28(s8)
	lw	a5,-480(s2)
	addi	a4,a4,-1365
	li	t4,36864
	sw	a5,32(s8)
	lw	a5,-476(s2)
	add	t4,s11,t4
	addi	a7,s11,896
	sw	a5,36(s8)
	lw	a5,-472(s2)
	li	t5,18
	sw	a5,40(s8)
	lw	a5,-464(s2)
	sw	a5,44(s8)
	lw	a5,-460(s2)
	sw	a5,48(s8)
	lw	a5,-456(s2)
	sw	a5,52(s8)
	lw	a5,-452(s2)
	sw	a5,56(s8)
	lw	a5,-632(s2)
	sw	a5,60(s8)
	lw	a5,864(s11)
	sw	a5,64(s8)
	lw	a6,-1220(a1)
	sw	a6,68(s8)
	lw	a5,1644(a0)
	mulhu	a4,a5,a4
	srli	a0,a4,1
	andi	a4,a4,-2
	add	a4,a4,a0
	sub	a5,a5,a4
	slli	a5,a5,2
	add	a5,s8,a5
	sw	a6,72(a5)
	lw	a5,1468(t4)
	sw	a5,84(s8)
	lw	a5,-1216(a1)
	sw	a5,1800(a2)
	lw	a4,168(s11)
	lw	a5,60(s8)
	sw	a4,128(s8)
	beq	a5,zero,.L2533
	lw	t5,136(s8)
.L2533:
	li	a5,76
	mul	a3,a3,a5
	sw	t5,132(s8)
	li	a2,16384
	add	a2,s11,a2
	li	t4,1
	li	a4,20480
	add	a4,s11,a4
	li	a1,4096
	add	a1,s1,a1
	li	a6,6
	add	a5,a7,a3
	lw	a5,0(a5)
	li	s2,36864
	sw	a5,136(s8)
	lw	a0,1256(a2)
	sw	a0,140(s8)
	lw	a3,836(s11)
	sw	a3,144(s8)
	lw	a3,288(s11)
	sw	a3,148(s8)
	lbu	a3,843(s11)
	slli	a3,a3,2
	sw	a3,156(s8)
	lbu	a3,844(s11)
	sw	t4,164(s8)
	slli	a3,a3,2
	sw	a3,160(s8)
	lbu	a4,-2028(a4)
	sw	a4,168(s8)
	lw	a4,1236(a2)
	sw	a4,172(s8)
	lw	a4,64(s11)
	sw	a4,176(s8)
	lw	a4,68(s11)
	sw	a4,180(s8)
	lw	a4,1156(a2)
	sw	a4,184(s8)
	lw	a4,1160(a2)
	sw	a4,188(s8)
	lw	a4,548(a1)
	beq	a4,a6,.L2534
	addi	s2,s2,1752
	add	s2,s11,s2
.L2535:
	andi	a5,a5,-17
	li	a4,2
	beq	a5,a4,.L2905
	li	a4,16384
	add	a5,s1,a4
	sw	a0,632(a5)
	lw	a3,272(s11)
	li	a1,1
	add	a4,s11,a4
	sw	a3,224(s8)
	sw	a3,656(a5)
	lw	a3,284(s11)
	li	a2,50
	sw	a3,236(s8)
	sw	a3,680(a5)
	lw	a3,276(s11)
	sw	a3,228(s8)
	sw	a3,664(a5)
	lw	a3,280(s11)
	sw	a3,232(s8)
	sw	a3,672(a5)
	sb	a1,684(a5)
	lw	a5,1284(a4)
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	bgt	a5,a2,.L2906
	li	a4,16384
	sb	a5,152(s8)
	add	a4,s11,a4
	lw	a4,1280(a4)
	blt	a4,a5,.L2907
.L2544:
	li	a5,50
	bgt	a4,a5,.L2908
.L2545:
	li	a5,36864
	add	a5,s11,a5
	sb	a4,153(s8)
	lbu	a4,989(a5)
	li	a5,4096
	mv	a0,a5
	li	a1,36864
	add	a5,s1,a5
	addi	a0,a0,1688
	addi	a1,a1,1006
.L2888:
	sb	a4,1677(a5)
	add	a0,s1,a0
	add	a1,s11,a1
	li	a2,16
	call	memcpy
	li	a5,16384
	add	a5,s11,a5
	lw	a5,1448(a5)
	beq	a5,zero,.L2546
	li	a5,4096
	add	a5,s1,a5
	lw	a4,548(a5)
	li	a5,6
	beq	a4,a5,.L2546
.L2547:
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L2909
.L2548:
	li	a4,16384
	add	a4,s11,a4
	lw	a2,-420(a4)
	li	a5,20480
	add	a3,s11,a5
	sw	a2,216(s8)
	lw	a2,-424(a4)
	add	a5,s1,a5
	li	a4,4096
	sw	a2,220(s8)
	lw	a2,-2020(a3)
	add	a4,s1,a4
	sw	a2,240(s8)
	lw	a2,-2024(a3)
	sw	a2,244(s8)
	lw	a2,-1740(a5)
	sb	a2,1798(a4)
	lbu	a4,832(s11)
	sw	a4,248(s8)
	lbu	a4,-1636(a5)
	beq	a4,zero,.L2549
	sw	zero,-1956(a3)
.L2550:
	li	s5,16384
	add	s5,s11,s5
	li	s2,24576
	lw	a2,-436(s5)
	lw	a1,-440(s5)
	addi	s2,s2,-1152
	add	s2,s11,s2
	li	a4,4
	addi	a3,s2,88
	mv	a0,s1
	call	CommonInitMotionSearch
	li	s4,24576
	add	a5,s11,s4
	lbu	a4,-1008(a5)
	lw	s4,24(s11)
	beq	a4,zero,.L2551
	lbu	a5,-1007(a5)
	beq	a5,zero,.L2552
	li	a0,4096
	li	a5,4096
	addi	a0,a0,1852
	addi	a1,s2,144
	add	a0,s4,a0
	add	s2,s4,a5
	li	a2,116
	lw	s6,1932(s2)
	lw	s5,1936(s2)
	call	memcpy
	lw	a5,884(s11)
	li	a3,76
	li	a4,1
	mul	a5,a5,a3
	add	a5,s11,a5
	lw	a5,896(a5)
	beq	a5,a4,.L2553
	lw	a4,1932(s2)
	li	a5,11
	bleu	a4,a5,.L2554
	mv	a4,a5
.L2554:
	li	a5,4096
	sw	a4,1932(s2)
	add	a5,s4,a5
	lw	a4,1936(a5)
	li	a3,11
	bleu	a4,a3,.L2555
	mv	a4,a3
.L2555:
	sw	a4,1936(a5)
	j	.L2556
.L2474:
	lw	a5,880(s11)
	beq	a5,zero,.L2910
.L2478:
	lw	a5,152(s11)
	lw	a4,0(s3)
	ble	a5,zero,.L2911
.L2480:
	li	a5,16384
	add	a5,s11,a5
	lw	a3,1272(a5)
	bne	a3,zero,.L2486
	li	a3,51
	sw	a3,1272(a5)
	li	a5,5
	bleu	a4,a5,.L2488
.L2487:
	li	a4,20480
	add	a4,s11,a4
	li	a5,24576
	sw	zero,-1976(a4)
	add	a5,s11,a5
	sw	zero,-1204(a5)
	j	.L2484
.L2895:
	lw	a4,880(s11)
	li	a3,40
	bgt	a4,a3,.L2912
	bltu	a5,a4,.L2476
.L2940:
	mv	a0,s11
	call	h265CheckDynamicSettingParam
	li	a5,20480
	add	a5,s11,a5
	lw	a5,1644(a5)
	bne	a5,zero,.L2476
	j	.L2478
.L2910:
	li	a5,16384
	add	a5,s11,a5
	lbu	a5,1452(a5)
	bne	a5,zero,.L2475
	lw	a5,152(s11)
	lw	a4,0(s3)
	bgt	a5,zero,.L2480
.L2911:
	li	a5,16384
	add	a5,s11,a5
	lw	a2,-436(a5)
	li	a3,4096
	addi	a3,a3,-1937
	li	a5,10485760
	bleu	a2,a3,.L2913
.L2481:
	sw	a5,152(s11)
	li	a3,5
	bleu	a4,a3,.L2482
	li	a5,16384
	add	a5,s11,a5
	lw	a4,1272(a5)
	bne	a4,zero,.L2487
	li	a4,51
	sw	a4,1272(a5)
	li	a4,20480
	add	a4,s11,a4
	li	a5,24576
	sw	zero,-1976(a4)
	add	a5,s11,a5
	sw	zero,-1204(a5)
	j	.L2484
.L2488:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1829
	lla	a3,.LANCHOR0+1080
	lla	a2,.LC12
	lla	a0,.LC374
	call	_printk
	lw	a4,0(s3)
.L2486:
	li	a3,20480
	add	a3,s11,a3
	li	a5,24576
	sw	zero,-1976(a3)
	add	a5,s11,a5
	sw	zero,-1204(a5)
	j	.L2479
.L2546:
	lw	a4,8(s2)
	li	a5,16384
	add	a5,s1,a5
	sb	a4,685(a5)
	lw	a4,20(s2)
	sw	a4,636(a5)
	lw	a4,24(s2)
	sw	a4,640(a5)
	lw	a4,28(s2)
	sw	a4,644(a5)
	lw	a4,32(s2)
	sw	a4,648(a5)
	j	.L2547
.L2905:
	li	a4,16384
	add	a5,s1,a4
	sw	a0,628(a5)
	lw	a3,252(s11)
	li	a1,1
	add	a4,s11,a4
	sw	a3,224(s8)
	sw	a3,652(a5)
	lw	a3,264(s11)
	li	a2,50
	sw	a3,236(s8)
	sw	a3,676(a5)
	lw	a3,256(s11)
	sw	a3,228(s8)
	sw	a3,660(a5)
	lw	a3,260(s11)
	sw	a3,232(s8)
	sw	a3,668(a5)
	sb	a1,684(a5)
	lw	a5,1276(a4)
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a2,.L2538
	mv	a5,a2
.L2538:
	li	a4,16384
	sb	a5,152(s8)
	add	a4,s11,a4
	lw	a4,1272(a4)
	bge	a4,a5,.L2539
	mv	a4,a5
.L2539:
	li	a5,50
	ble	a4,a5,.L2540
	mv	a4,a5
.L2540:
	li	a5,36864
	add	a5,s11,a5
	sb	a4,153(s8)
	lbu	a4,988(a5)
	li	a5,4096
	mv	a0,a5
	li	a1,36864
	add	a5,s1,a5
	addi	a0,a0,1688
	addi	a1,a1,990
	j	.L2888
.L2902:
	li	a5,24576
	sw	a6,252(s11)
	sw	a0,260(s11)
	sw	a1,264(s11)
	sw	a2,256(s11)
	add	a5,s11,a5
	lw	a2,-1212(a5)
	li	a4,2
	lw	a3,-1232(a5)
	bne	a2,a4,.L2914
.L2524:
	li	a4,1
	sw	a4,-1196(a5)
	beq	a3,zero,.L2526
.L2794:
	li	a5,24576
	add	a5,s11,a5
	lw	a3,-1192(a5)
	li	a4,4
	bne	a3,a4,.L2526
	lw	a4,-1200(a5)
	li	a5,16384
	add	a5,s11,a5
	sw	a4,1256(a5)
	j	.L2526
.L2551:
	li	a5,4096
	add	a0,s4,a5
	sb	zero,1852(a0)
	sh	zero,1854(a0)
	sb	zero,1944(a0)
	sb	zero,1949(a0)
	sb	zero,1950(a0)
.L2556:
	lw	a4,0(s3)
	li	s2,28672
	addi	s2,s2,-224
	li	a5,2
	lw	s9,24(s11)
	add	s2,s11,s2
	bleu	a4,a5,.L2915
.L2559:
	li	s7,28672
	add	s7,s11,s7
	lbu	a5,-224(s7)
	beq	a5,zero,.L2916
	li	s10,1
	beq	a5,s10,.L2917
	mv	a0,s9
	call	h265InitDefaultSplitParam.isra.0
	lhu	a5,-222(s7)
	li	s4,16384
	add	t6,s9,s4
	sh	a5,58(t6)
	lbu	a5,-224(s7)
	lla	s6,.LANCHOR0
	lw	t1,1260(s6)
	sb	a5,56(t6)
	lhu	a5,-42(s7)
	lw	s5,1264(s6)
	lw	t2,1268(s6)
	sh	a5,238(t6)
	lhu	a5,-40(s7)
	lw	a7,1272(s6)
	lw	a6,1276(s6)
	sh	a5,240(t6)
	lhu	a5,-38(s7)
	lw	a0,1280(s6)
	lw	a1,1284(s6)
	sh	a5,242(t6)
	lhu	a5,-36(s7)
	lw	a2,1288(s6)
	lw	a4,1296(s6)
	sh	a5,244(t6)
	lbu	t0,-34(s7)
	lw	a5,1300(s6)
	lw	t5,1292(s6)
	sb	t0,246(t6)
	lbu	t0,-33(s7)
	lw	t4,1304(s6)
	li	a3,20480
	sb	t0,247(t6)
	lbu	t0,-32(s7)
	sb	t0,248(t6)
	lw	t6,52(s11)
	lw	s7,24(s11)
	sw	t6,-388(s0)
	lw	t3,1308(s6)
	sw	t1,-360(s0)
	sw	s5,-356(s0)
	lw	t1,1312(s6)
	lw	s5,1316(s6)
	sw	t2,-352(s0)
	sw	a7,-348(s0)
	lw	t2,1320(s6)
	lw	a7,1324(s6)
	sw	a6,-344(s0)
	sw	a0,-340(s0)
	lw	a6,1328(s6)
	lw	a0,1332(s6)
	sw	a1,-336(s0)
	sw	a2,-332(s0)
	lw	a1,1336(s6)
	lw	a2,1340(s6)
	sw	a4,-324(s0)
	lw	a4,1344(s6)
	sw	a5,-320(s0)
	sw	t3,-312(s0)
	sw	t1,-308(s0)
	sw	s5,-304(s0)
	sw	a7,-296(s0)
	lw	s5,1348(s6)
	sw	a6,-292(s0)
	sw	a0,-288(s0)
	sw	a1,-284(s0)
	sw	a2,-280(s0)
	add	a5,s11,a3
	sw	t5,-328(s0)
	sw	t4,-316(s0)
	sw	t2,-300(s0)
	lw	t2,1352(s6)
	lw	t3,1356(s6)
	lw	a7,1360(s6)
	lw	a6,1364(s6)
	lw	a0,1368(s6)
	lw	a1,1372(s6)
	lw	a2,1376(s6)
	sw	a4,-276(s0)
	lw	t1,1644(a5)
	lw	a4,864(s11)
	sw	a5,-400(s0)
	sw	s5,-272(s0)
	sw	t2,-268(s0)
	sw	t3,-384(s0)
	sw	a7,-380(s0)
	sw	a6,-376(s0)
	sw	a0,-372(s0)
	sw	a1,-368(s0)
	sw	a2,-364(s0)
	bleu	t1,a4,.L2564
	add	s4,s7,s4
	lhu	a0,238(s4)
	call	__floatsisf
	lw	a1,.LC11
	call	__divsf3
	mv	a4,a0
	lhu	a0,240(s4)
	sw	a4,-404(s0)
	call	__floatsisf
	lw	a1,.LC11
	call	__divsf3
	mv	a4,a0
	lhu	a0,242(s4)
	sw	a4,-408(s0)
	call	__floatsisf
	lw	a1,.LC11
	call	__divsf3
	mv	a4,a0
	lhu	a0,244(s4)
	sw	a4,-412(s0)
	call	__floatsisf
	lw	a1,.LC11
	call	__divsf3
	li	a4,36864
	add	a4,s11,a4
	mv	a2,a0
	lw	a1,.LC229
	lw	a0,1940(a4)
	sw	a2,-416(s0)
	call	__mulsf3
	lw	a1,.LC229
	call	__mulsf3
	mv	s5,a0
	lw	a0,152(s11)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s5
	call	__divsf3
	lw	t6,-388(s0)
	mv	s5,a0
	lw	a4,108(t6)
	beq	a4,zero,.L2918
	beq	a4,s10,.L2919
	li	a4,8192
	addi	a4,a4,803
	li	a3,6
	li	a5,4096
	sh	a4,68(s4)
	sb	a3,71(s4)
	lbu	a2,-312(s0)
	lbu	a3,-309(s0)
	addi	a5,a5,-2042
	li	a4,8
	li	s10,16384
	sh	a5,74(s4)
	sb	a4,72(s4)
	li	a5,2
	lbu	a4,-308(s0)
	li	a1,35
	addi	s10,s10,56
	sb	a5,224(s4)
	add	s10,s7,s10
	sb	a1,67(s4)
	sb	zero,65(s4)
	sb	zero,61(s4)
	lbu	a1,-310(s0)
	sb	a2,48(s10)
	sb	a3,51(s10)
	lbu	a2,-307(s0)
	lbu	a3,-288(s0)
	sb	a4,52(s10)
	lbu	a4,-287(s0)
	lbu	a0,-311(s0)
	sb	a1,50(s10)
	sb	a2,53(s10)
	lbu	a1,-286(s0)
	lbu	a2,-285(s0)
	sb	a3,72(s10)
	lbu	a3,-284(s0)
	sb	a4,73(s10)
	lbu	a4,-283(s0)
	sw	t6,-388(s0)
	sb	a3,76(s10)
	sb	a0,49(s10)
	sb	a1,74(s10)
	sb	a2,75(s10)
	li	a1,0
	li	a2,24
	addi	a0,s10,104
	sb	a4,77(s10)
	call	memset
	addi	a0,s10,128
	li	a2,24
	li	a1,0
	call	memset
	lw	t6,-388(s0)
	li	a5,10
	sw	a5,208(s4)
	sw	a5,212(s4)
.L2567:
	li	a5,16384
	add	a5,s7,a5
	lbu	a5,246(a5)
	beq	a5,zero,.L2587
.L2586:
	li	a5,16384
	add	a5,s7,a5
	lbu	a5,248(a5)
	lw	a4,88(t6)
	bgeu	a4,a5,.L2588
	lw	a4,92(t6)
	bgtu	a5,a4,.L2920
.L2588:
	li	s4,16384
	add	s4,s7,s4
	lbu	a5,247(s4)
	beq	a5,zero,.L2590
	lw	a0,-408(s0)
	mv	a1,s5
	sw	t6,-388(s0)
	call	__ltsf2
	lw	t6,-388(s0)
	blt	a0,zero,.L2590
	sb	zero,76(s4)
	j	.L2587
.L2549:
	lbu	a4,-1956(a3)
	sb	a4,-1636(a5)
	beq	a4,zero,.L2550
	li	a4,1
	sb	a4,-1635(a5)
	j	.L2550
.L2590:
	li	a5,16384
	add	a5,s7,a5
	li	a4,1
	sh	zero,62(a5)
	sb	zero,66(a5)
	sb	zero,76(a5)
	sh	a4,64(a5)
.L2587:
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L2921
.L2564:
	li	a0,16384
	addi	a0,a0,56
	add	a0,s9,a0
	call	h265ClipSplitParam
.L2561:
	lw	s5,24(s11)
	li	s4,16384
	li	a4,268828672
	add	s4,s5,s4
	addi	a4,a4,1796
	li	a3,487530496
	li	a5,1646592
	li	a1,16846848
	li	a2,16777216
	addi	a3,a3,1
	addi	a5,a5,-486
	addi	a1,a1,-2047
	sw	a4,256(s4)
	li	a4,336531456
	sw	a2,252(s4)
	addi	a4,a4,-1531
	sw	a3,260(s4)
	sw	a5,264(s4)
	sw	a1,268(s4)
	li	a2,251662336
	li	a3,605753344
	li	a5,807673856
	li	a0,16384
	li	a1,28672
	addi	a5,a5,-2036
	addi	a3,a3,521
	addi	a2,a2,1024
	sw	a4,276(s4)
	addi	a0,a0,252
	li	a4,64
	addi	a1,a1,-28
	sw	a2,272(s4)
	sw	a3,280(s4)
	sw	a5,284(s4)
	sw	a5,288(s4)
	sw	a4,292(s4)
	sw	a4,296(s4)
	sw	a4,300(s4)
	add	a1,s11,a1
	li	a2,52
	add	a0,s5,a0
	call	memcpy
	lbu	a4,252(s4)
	lbu	a5,253(s4)
	lbu	a1,267(s4)
	snez	a4,a4
	snez	a5,a5
	lbu	a6,254(s4)
	lbu	a0,274(s4)
	lbu	a2,268(s4)
	lbu	a3,270(s4)
	sb	a4,252(s4)
	sb	a5,253(s4)
	lbu	a4,271(s4)
	lbu	a5,272(s4)
	snez	a1,a1
	sb	a1,267(s4)
	lw	a1,292(s4)
	snez	a5,a5
	snez	a6,a6
	snez	a0,a0
	snez	a2,a2
	snez	a3,a3
	snez	a4,a4
	sb	a5,272(s4)
	sb	a6,254(s4)
	sb	a0,274(s4)
	sb	a2,268(s4)
	sb	a3,270(s4)
	sb	a4,271(s4)
	li	a5,255
	bleu	a1,a5,.L2594
	mv	a1,a5
.L2594:
	li	a4,16384
	sw	a1,292(s4)
	add	a4,s5,a4
	lw	a3,296(a4)
	li	a5,255
	bleu	a3,a5,.L2595
	mv	a3,a5
.L2595:
	li	a5,16384
	sw	a3,296(a4)
	add	a5,s5,a5
	lw	a3,300(a5)
	li	a4,255
	bleu	a3,a4,.L2596
	mv	a3,a4
.L2596:
	li	a4,16384
	sw	a3,300(a5)
	add	a4,s5,a4
	lbu	a5,269(a4)
	li	a2,15
	mv	a3,a5
	bleu	a5,a2,.L2597
	mv	a3,a2
.L2597:
	li	a5,16384
	sb	a3,269(a4)
	add	a5,s5,a5
	lbu	a4,259(a5)
	li	a2,63
	mv	a3,a4
	bleu	a4,a2,.L2598
	mv	a3,a2
.L2598:
	li	a4,16384
	sb	a3,259(a5)
	add	a4,s5,a4
	lbu	a5,261(a4)
	li	a2,63
	mv	a3,a5
	bleu	a5,a2,.L2599
	mv	a3,a2
.L2599:
	li	a5,16384
	sb	a3,261(a4)
	add	a5,s5,a5
	lbu	a4,263(a5)
	li	a2,63
	mv	a3,a4
	bleu	a4,a2,.L2600
	mv	a3,a2
.L2600:
	li	a4,16384
	sb	a3,263(a5)
	add	a4,s5,a4
	lbu	a5,265(a4)
	li	a2,63
	mv	a3,a5
	bleu	a5,a2,.L2601
	mv	a3,a2
.L2601:
	li	a5,16384
	sb	a3,265(a4)
	add	a5,s5,a5
	lbu	a4,260(a5)
	li	a2,63
	mv	a3,a4
	bleu	a4,a2,.L2602
	mv	a3,a2
.L2602:
	li	a4,16384
	sb	a3,260(a5)
	add	a4,s5,a4
	lbu	a5,262(a4)
	li	a2,63
	mv	a3,a5
	bleu	a5,a2,.L2603
	mv	a3,a2
.L2603:
	li	a5,16384
	sb	a3,262(a4)
	add	a5,s5,a5
	lbu	a4,264(a5)
	li	a2,63
	mv	a3,a4
	bleu	a4,a2,.L2604
	mv	a3,a2
.L2604:
	li	a4,16384
	sb	a3,264(a5)
	add	a4,s5,a4
	lbu	a5,266(a4)
	li	a3,63
	mv	a2,a5
	bleu	a5,a3,.L2605
	mv	a2,a3
.L2605:
	li	a5,16384
	mv	a3,a5
	addi	a3,a3,259
	addi	a5,a5,255
	sb	a2,266(a4)
	add	a5,s5,a5
	li	a4,63
	add	s5,s5,a3
.L2611:
	lbu	a3,21(a5)
	mv	a2,a3
	bleu	a3,a4,.L2606
	li	a2,63
.L2606:
	lbu	a3,25(a5)
	sb	a2,21(a5)
	mv	a2,a3
	bleu	a3,a4,.L2607
	li	a2,63
.L2607:
	lbu	a3,29(a5)
	sb	a2,25(a5)
	mv	a2,a3
	bleu	a3,a4,.L2608
	li	a2,63
.L2608:
	lbu	a3,33(a5)
	sb	a2,29(a5)
	mv	a2,a3
	bleu	a3,a4,.L2609
	li	a2,63
.L2609:
	lbu	a3,0(a5)
	sb	a2,33(a5)
	mv	a2,a3
	bleu	a3,a4,.L2610
	li	a2,63
.L2610:
	sb	a2,0(a5)
	addi	a5,a5,1
	bne	s5,a5,.L2611
	lw	a0,24(s11)
	li	s4,24576
	addi	s4,s4,-1152
	li	a1,4096
	li	a5,16384
	add	s4,s11,s4
	addi	a5,a5,360
	addi	a1,a1,1232
	add	a1,s4,a1
	add	a0,a0,a5
	li	a2,19
	call	memcpy
	li	a5,4096
	addi	a5,a5,1176
	add	a1,s4,a5
	li	s5,16384
	lw	s4,24(s11)
	beq	a1,zero,.L2612
	addi	a0,s5,304
	add	a0,s4,a0
	li	a2,56
	call	memcpy
	li	a5,28672
	add	a5,s11,a5
	lbu	a5,24(a5)
	bne	a5,zero,.L2891
	add	s5,s4,s5
	li	a5,28
	li	a4,64
	li	a0,1
	li	a1,32
	li	a2,2
	li	a3,200
	sb	a0,305(s5)
	sw	a1,320(s5)
	sw	a2,356(s5)
	sw	a3,344(s5)
	sw	a4,328(s5)
	sw	a4,336(s5)
	sw	a5,324(s5)
	sw	a5,332(s5)
	sw	a5,340(s5)
.L2891:
	lw	s4,24(s11)
.L2612:
	li	a0,16384
	add	a0,s4,a0
	li	a6,1
	lw	s5,52(s11)
	lw	a2,656(s6)
	lw	a1,660(s6)
	sb	a6,384(a0)
	li	a6,500
	sw	a6,388(a0)
	lw	a3,664(s6)
	li	a6,300
	lw	a4,668(s6)
	lbu	a5,.LANCHOR0+672
	sw	a6,392(a0)
	li	a6,34
	sw	zero,380(a0)
	sh	a6,396(a0)
	sw	a2,-88(s0)
	sw	a1,-84(s0)
	addi	a0,a0,398
	li	a2,17
	addi	a1,s0,-88
	sw	a3,-80(s0)
	sw	a4,-76(s0)
	sb	a5,-72(s0)
	call	memcpy
	beq	s2,zero,.L2615
	li	a5,28672
	add	a5,s11,a5
	lw	s6,100(a5)
	li	a5,3
	bleu	s6,a5,.L2616
	mv	s6,a5
.L2616:
	li	a5,28672
	add	a5,s11,a5
	lbu	a3,104(a5)
	lw	a4,108(a5)
	sw	s6,100(a5)
	snez	a3,a3
	sb	a3,104(a5)
	li	a3,-1100
	bge	a4,a3,.L2617
	mv	a4,a3
.L2617:
	li	a3,1100
	ble	a4,a3,.L2618
	mv	a4,a3
.L2618:
	li	a3,28672
	sw	a4,108(a5)
	add	a4,s11,a3
	lw	a5,112(a4)
	li	a3,-1100
	bge	a5,a3,.L2619
	mv	a5,a3
.L2619:
	li	a3,1100
	ble	a5,a3,.L2620
	mv	a5,a3
.L2620:
	li	a3,28672
	sw	a5,112(a4)
	add	a3,s11,a3
	lbu	a4,116(a3)
	li	a2,10
	mv	a5,a4
	bgeu	a4,a2,.L2621
	mv	a5,a2
.L2621:
	andi	a2,a5,0xff
	li	a4,45
	bleu	a2,a4,.L2622
	mv	a5,a4
.L2622:
	li	a4,28672
	sb	a5,116(a3)
	add	a5,s11,a4
	lbu	a4,117(a5)
	li	a2,3
	mv	a3,a4
	bleu	a4,a2,.L2623
	mv	a3,a2
.L2623:
	li	a0,28672
	addi	a0,a0,100
	sb	a3,117(a5)
	add	a0,s11,a0
	call	h265ClipMbDeltaQpParam
	li	a5,16384
	add	a5,s4,a5
	li	s2,28672
	add	a4,s11,s2
	sw	s6,380(a5)
	lbu	a1,104(a4)
	sb	a1,384(a5)
	lbu	s2,117(a4)
	sb	s2,397(a5)
	lw	a3,108(a4)
	sw	a3,388(a5)
	lw	a3,112(a4)
	sw	a3,392(a5)
	lbu	a3,116(a4)
	lbu	a2,152(s5)
	mv	a4,a3
	bgeu	a3,a2,.L2624
	mv	a4,a2
.L2624:
	lbu	a3,153(s5)
	andi	a2,a4,0xff
	bleu	a2,a3,.L2625
	mv	a4,a3
.L2625:
	li	a3,28672
	sb	a4,396(a5)
	add	a5,s11,a3
	lw	a4,100(a5)
	li	a3,1
	beq	a4,a3,.L2922
.L2626:
	li	a5,28672
	add	a5,s11,a5
	lbu	a4,117(a5)
	li	a5,1
	beq	a4,a5,.L2923
.L2627:
	li	a5,1
	bleu	s2,a5,.L2615
	lw	s7,24(s11)
	li	a5,16384
	addi	a4,a5,380
	add	a3,s7,a5
	lbu	a2,397(a3)
	add	a4,s7,a4
	li	a3,2
	sw	a4,-412(s0)
	beq	a2,a3,.L2924
	add	a5,s11,a5
	lw	a5,1256(a5)
	mv	a4,a5
	sw	a5,-404(s0)
	li	a5,15
	blt	a4,a5,.L2925
	lw	a4,-404(s0)
	li	a5,50
	bgt	a4,a5,.L2926
.L2634:
	lw	a5,-404(s0)
	addi	a0,a5,-15
	call	__floatsidf
	lla	a5,.LC395
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	s2,a1
	mv	s6,a0
	call	__muldf3
	call	__truncdfsf2
	lla	a5,.LC396
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a1,s2
	mv	s5,a0
	mv	a0,s6
	call	__muldf3
	lla	a5,.LC397
	lw	a2,0(a5)
	lw	a3,4(a5)
	lla	s2,.LC107
	call	__adddf3
	call	__truncdfsf2
	lw	a5,.LC365
	sw	a0,-400(s0)
	sw	a5,-440(s0)
	sw	a5,-436(s0)
.L2632:
	mv	a1,zero
	mv	a0,s5
	call	__gesf2
	mv	a5,s5
	bge	a0,zero,.L2635
	li	a5,-2147483648
	xor	a5,s5,a5
.L2635:
	lw	a1,.LC398
	mv	a0,a5
	call	__mulsf3
	lw	s6,-400(s0)
	mv	a5,a0
	mv	a1,zero
	mv	a0,s6
	sw	a5,-416(s0)
	call	__gesf2
	mv	a5,s6
	bge	a0,zero,.L2636
	li	a5,-2147483648
	xor	a5,s6,a5
.L2636:
	lw	a1,.LC398
	mv	a0,a5
	call	__mulsf3
	mv	s9,a0
	mv	a0,s5
	sw	s9,-420(s0)
	call	__extendsfdf2
	lw	a2,0(s2)
	lw	a3,4(s2)
	call	__subdf3
	call	__fixdfsi
	sw	zero,-408(s0)
	bge	a0,zero,.L2637
	li	a5,-31
	blt	a0,a5,.L2927
.L2638:
	neg	a0,a0
	andi	a5,a0,0xff
	sw	a5,-408(s0)
.L2637:
	lw	a0,-400(s0)
	call	__extendsfdf2
	lw	a2,0(s2)
	lw	a3,4(s2)
	call	__adddf3
	call	__fixdfsi
	not	a4,a0
	srai	a4,a4,31
	and	a5,a0,a4
	li	a4,31
	ble	a5,a4,.L2640
	mv	a5,a4
.L2640:
	li	s2,16384
	li	a4,16384
	sw	s4,-432(s0)
	lw	s4,-400(s0)
	li	s6,1
	addi	s2,s2,413
	addi	a4,a4,398
	sw	s1,-424(s0)
	sw	s8,-428(s0)
	mv	s1,s6
	lw	s8,-420(s0)
	lw	s6,-416(s0)
	add	s2,s7,s2
	sw	a4,-388(s0)
	li	s9,31
	li	s10,8
	sw	a5,-416(s0)
	sw	s11,-420(s0)
.L2645:
	mv	a0,s1
	call	__floatsisf
	mv	a1,a0
	mv	s11,a0
	mv	a0,s6
	call	__mulsf3
	mv	a1,s5
	call	__addsf3
	call	__fixsfsi
	li	a2,0
	bge	a0,zero,.L2641
	li	a5,-31
	bge	a0,a5,.L2642
	mv	a0,a5
.L2642:
	neg	a5,a0
	andi	a2,a5,0xff
.L2641:
	lw	a5,-388(s0)
	mv	a1,s11
	mv	a0,s8
	add	a5,s1,a5
	add	a5,s7,a5
	sb	a2,0(a5)
	call	__mulsf3
	mv	a1,a0
	mv	a0,s4
	call	__subsf3
	call	__fixsfsi
	not	a5,a0
	srai	a5,a5,31
	and	a0,a0,a5
	ble	a0,s9,.L2644
	li	a0,31
.L2644:
	sb	a0,0(s2)
	addi	s1,s1,1
	addi	s2,s2,-1
	bne	s1,s10,.L2645
	lw	a5,-416(s0)
	lw	a4,-408(s0)
	lw	a0,-412(s0)
	li	s2,16384
	add	s2,s7,s2
	sb	a5,414(s2)
	sb	a4,398(s2)
	lw	s1,-424(s0)
	lw	s8,-428(s0)
	lw	s4,-432(s0)
	lw	s11,-420(s0)
	call	h265ClipMbDeltaQpParam
	lw	a5,0(s3)
	li	s7,2
	bleu	a5,s7,.L2928
.L2615:
	li	a0,4096
	li	a1,16384
	addi	a0,a0,1720
	addi	a1,a1,398
	add	a1,s4,a1
	add	a0,s4,a0
	li	a2,17
	call	memcpy
	li	a1,28672
	addi	a1,a1,136
	add	s4,s11,a1
	beq	s4,zero,.L2646
	li	a4,28672
	lw	s2,24(s11)
	add	a4,s11,a4
	lw	a3,136(a4)
	li	a5,20480
	add	a5,s2,a5
	sw	a3,-884(a5)
	lw	a3,200(a4)
	sw	a3,-876(a5)
	lw	a3,216(a4)
	sw	a3,-872(a5)
	lw	a3,212(a4)
	sw	a3,-868(a5)
	lw	a3,136(a4)
	sw	a3,-1348(a5)
	lbu	a3,368(a4)
	sb	a3,-1116(a5)
	lbu	a4,369(a4)
	mv	a3,a4
	bne	a4,zero,.L2647
	li	a3,1
.L2647:
	li	a4,36864
	sb	a3,-1115(a5)
	add	a5,s11,a4
	lw	a0,1940(a5)
	lw	a1,.LC229
	call	__mulsf3
	lw	a1,.LC229
	call	__mulsf3
	mv	s5,a0
	lw	a0,152(s11)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s5
	call	__divsf3
	lw	a4,0(s3)
	li	a5,2
	mv	s5,a0
	bleu	a4,a5,.L2929
.L2648:
	li	a5,28672
	add	a5,s11,a5
	lw	a5,136(a5)
	beq	a5,zero,.L2930
	li	a4,20480
	add	a4,s2,a4
	lw	a5,-788(a4)
	bne	a5,zero,.L2650
	lw	a5,880(s11)
	sw	a5,-788(a4)
.L2650:
	li	a4,20480
	add	a4,s2,a4
	lw	a4,-792(a4)
	beq	a4,zero,.L2653
	slli	a4,a5,1
	li	a3,254
	li	a5,255
	bleu	a4,a3,.L2931
.L2653:
	li	a4,24576
	add	a4,s11,a4
	sw	a5,-1136(a4)
	li	a3,36864
	sw	a5,864(s11)
	sw	a5,880(s11)
	add	a3,s11,a3
	sb	zero,1053(a3)
	lw	a2,152(s11)
	li	s7,20480
	add	a5,s2,s7
	sw	a2,-824(a5)
	lw	a2,-860(a5)
	lw	a1,1940(a3)
	li	s6,28672
	addi	a3,a2,1
	sw	a1,-768(a5)
	sw	a3,-860(a5)
	lw	a5,-1140(a4)
	add	s6,s11,s6
	lw	s9,140(s6)
	bne	a5,zero,.L2654
	li	a5,1
	beq	s9,a5,.L2932
.L2661:
	li	a0,20480
	addi	a0,a0,-1348
	mv	a1,s4
	add	a0,s2,a0
	li	a2,252
	call	memcpy
.L2660:
	li	a4,24576
	add	a4,s11,a4
	li	a3,1
	li	a5,20480
	sw	a3,-1140(a4)
	add	a5,s2,a5
	lw	a4,-1348(a5)
	lw	a3,-1344(a5)
	li	a2,3
	snez	a4,a4
	sw	a4,-1348(a5)
	bleu	a3,a2,.L2712
	mv	a3,a2
.L2712:
	li	a4,20480
	sw	a3,-1344(a5)
	add	a5,s2,a4
	lw	a3,-1296(a5)
	li	a4,255
	bleu	a3,a4,.L2713
	mv	a3,a4
.L2713:
	li	a4,20480
	sw	a3,-1296(a5)
	add	a4,s2,a4
	lw	a3,-1300(a4)
	li	a5,255
	bleu	a3,a5,.L2714
	mv	a3,a5
.L2714:
	li	a5,20480
	sw	a3,-1300(a4)
	add	a5,s2,a5
	lw	a4,-1288(a5)
	li	a3,2
	bleu	a4,a3,.L2715
	mv	a4,a3
.L2715:
	sw	a4,-1288(a5)
	li	a3,20480
	lw	a4,864(s11)
	add	a3,s2,a3
	lw	a5,-1292(a3)
	addi	a4,a4,-1
	bleu	a4,a5,.L2716
	mv	a4,a5
.L2716:
	li	a5,20480
	sw	a4,-1292(a3)
	add	a5,s2,a5
	lw	a3,-1284(a5)
	lw	a4,-1280(a5)
	lw	a2,-1276(a5)
	snez	a3,a3
	snez	a4,a4
	sw	a4,-1280(a5)
	sw	a3,-1284(a5)
	li	a4,100
	bleu	a2,a4,.L2717
	mv	a2,a4
.L2717:
	li	a4,20480
	sw	a2,-1276(a5)
	add	a4,s2,a4
	lw	a3,-1272(a4)
	li	a5,100
	bleu	a3,a5,.L2718
	mv	a3,a5
.L2718:
	li	a5,20480
	sw	a3,-1272(a4)
	add	a5,s2,a5
	lw	a3,-1268(a5)
	li	a4,30
	bleu	a3,a4,.L2719
	mv	a3,a4
.L2719:
	li	a4,20480
	sw	a3,-1268(a5)
	add	a4,s2,a4
	lw	a5,-1312(a4)
	li	a3,4
	bgeu	a5,a3,.L2720
	mv	a5,a3
.L2720:
	li	a3,51
	bleu	a5,a3,.L2721
	mv	a5,a3
.L2721:
	li	a3,20480
	sw	a5,-1312(a4)
	add	a3,s2,a3
	lw	a5,-1308(a3)
	li	a4,4
	bgeu	a5,a4,.L2722
	mv	a5,a4
.L2722:
	li	a4,51
	bleu	a5,a4,.L2723
	mv	a5,a4
.L2723:
	li	a4,20480
	sw	a5,-1308(a3)
	add	a5,s2,a4
	lw	a3,-1340(a5)
	li	a4,100
	bleu	a3,a4,.L2724
	mv	a3,a4
.L2724:
	li	a4,20480
	sw	a3,-1340(a5)
	add	a4,s2,a4
	lw	a3,-1336(a4)
	li	a5,100
	bleu	a3,a5,.L2725
	mv	a3,a5
.L2725:
	li	a5,20480
	sw	a3,-1336(a4)
	add	a5,s2,a5
	lw	a3,-1332(a5)
	li	a4,100
	bleu	a3,a4,.L2726
	mv	a3,a4
.L2726:
	li	a4,20480
	sw	a3,-1332(a5)
	add	a4,s2,a4
	lw	a3,-1328(a4)
	li	a5,100
	bleu	a3,a5,.L2727
	mv	a3,a5
.L2727:
	li	a5,20480
	sw	a3,-1328(a4)
	add	a5,s2,a5
	lw	a3,-1324(a5)
	li	a4,2000
	bleu	a3,a4,.L2728
	mv	a3,a4
.L2728:
	li	a4,20480
	sw	a3,-1324(a5)
	add	a4,s2,a4
	lw	a3,-1320(a4)
	li	a5,1000
	bleu	a3,a5,.L2729
	mv	a3,a5
.L2729:
	li	a5,20480
	sw	a3,-1320(a4)
	add	a5,s2,a5
	lw	a4,-1208(a5)
	lw	a2,-1316(a5)
	li	a1,63
	not	a3,a4
	snez	a2,a2
	srai	a3,a3,31
	sw	a2,-1316(a5)
	and	a4,a4,a3
	ble	a4,a1,.L2731
	mv	a4,a1
.L2731:
	li	a3,20480
	sw	a4,-1208(a5)
	add	a3,s2,a3
	lw	a5,-1212(a3)
	li	a2,63
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a2,.L2733
	mv	a5,a2
.L2733:
	li	a4,20480
	sw	a5,-1212(a3)
	add	a4,s2,a4
	lw	a5,-1220(a4)
	li	a3,-31
	bge	a5,a3,.L2734
	mv	a5,a3
.L2734:
	li	a3,31
	ble	a5,a3,.L2735
	mv	a5,a3
.L2735:
	li	a3,20480
	sw	a5,-1220(a4)
	add	a3,s2,a3
	lw	a5,-1216(a3)
	li	a2,63
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a2,.L2737
	mv	a5,a2
.L2737:
	li	a4,20480
	sw	a5,-1216(a3)
	add	a4,s2,a4
	lw	a5,-1188(a4)
	li	a2,63
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a2,.L2739
	mv	a5,a2
.L2739:
	li	a3,20480
	sw	a5,-1188(a4)
	add	a3,s2,a3
	lw	a5,-1196(a3)
	li	a2,60
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a2,.L2741
	mv	a5,a2
.L2741:
	li	a4,20480
	sw	a5,-1196(a3)
	add	a4,s2,a4
	lw	a5,-1200(a4)
	li	a3,-31
	bge	a5,a3,.L2742
	mv	a5,a3
.L2742:
	li	a3,31
	ble	a5,a3,.L2743
	mv	a5,a3
.L2743:
	li	a3,20480
	sw	a5,-1200(a4)
	add	a3,s2,a3
	lw	a5,-1192(a3)
	li	a2,63
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a2,.L2745
	mv	a5,a2
.L2745:
	li	a4,20480
	sw	a5,-1192(a3)
	add	a4,s2,a4
	lw	a5,-1168(a4)
	li	a2,63
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a2,.L2747
	mv	a5,a2
.L2747:
	li	a3,20480
	sw	a5,-1168(a4)
	add	a3,s2,a3
	lw	a5,-1176(a3)
	li	a2,2
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a2,.L2749
	mv	a5,a2
.L2749:
	li	a4,20480
	sw	a5,-1176(a3)
	add	a4,s2,a4
	lw	a5,-1180(a4)
	li	a2,60
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a2,.L2751
	mv	a5,a2
.L2751:
	li	a3,20480
	sw	a5,-1180(a4)
	add	a3,s2,a3
	lw	a5,-1184(a3)
	li	a4,-31
	bge	a5,a4,.L2752
	mv	a5,a4
.L2752:
	li	a4,31
	ble	a5,a4,.L2753
	mv	a5,a4
.L2753:
	li	a4,20480
	sw	a5,-1184(a3)
	add	a4,s2,a4
	lw	a5,-1172(a4)
	li	a2,63
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a2,.L2755
	mv	a5,a2
.L2755:
	li	a3,20480
	sw	a5,-1172(a4)
	add	a3,s2,a3
	lw	a5,-1148(a3)
	li	a2,3
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a2,.L2757
	mv	a5,a2
.L2757:
	li	a4,20480
	sw	a5,-1148(a3)
	add	a4,s2,a4
	lw	a5,-1144(a4)
	blt	a5,zero,.L2933
	ble	a5,zero,.L2759
	li	a5,1
.L2759:
	li	a3,20480
	sw	a5,-1144(a4)
	add	a3,s2,a3
	lw	a5,-1164(a3)
	li	a4,-31
	bge	a5,a4,.L2760
	mv	a5,a4
.L2760:
	li	a4,31
	ble	a5,a4,.L2761
	mv	a5,a4
.L2761:
	li	a4,20480
	sw	a5,-1164(a3)
	add	a4,s2,a4
	lw	a5,-1160(a4)
	li	a2,63
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a2,.L2763
	mv	a5,a2
.L2763:
	li	a3,20480
	sw	a5,-1160(a4)
	add	a3,s2,a3
	lw	a5,-1136(a3)
	li	a2,255
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a2,.L2765
	mv	a5,a2
.L2765:
	li	a4,20480
	sw	a5,-1136(a3)
	add	a4,s2,a4
	lw	a5,-1140(a4)
	li	a3,-31
	bge	a5,a3,.L2766
	mv	a5,a3
.L2766:
	li	a3,31
	ble	a5,a3,.L2767
	mv	a5,a3
.L2767:
	li	a3,20480
	sw	a5,-1140(a4)
	add	a3,s2,a3
	lw	a5,-1132(a3)
	blt	a5,zero,.L2934
	ble	a5,zero,.L2769
	li	a5,1
.L2769:
	li	a4,20480
	sw	a5,-1132(a3)
	add	a4,s2,a4
	lw	a5,-1128(a4)
	li	a2,32
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a2,.L2771
	mv	a5,a2
.L2771:
	li	a3,16384
	sw	a5,-1128(a4)
	add	a5,s11,a3
	lw	a5,-616(a5)
	li	a4,128
	srli	a5,a5,2
	bleu	a5,a4,.L2772
	mv	a5,a4
.L2772:
	li	a4,16384
	add	a4,s11,a4
	lw	a3,-612(a4)
	li	a2,128
	andi	a4,a5,-16
	srli	a3,a3,2
	bleu	a3,a2,.L2773
	mv	a3,a2
.L2773:
	li	a5,20480
	add	a5,s2,a5
	lbu	a1,-1115(a5)
	andi	a2,a3,-16
	sw	a4,-1104(a5)
	sw	a2,-1100(a5)
	mv	a0,a1
	bne	a1,zero,.L2774
	li	a0,1
.L2774:
	li	a3,20480
	sb	a0,-1115(a5)
	add	a3,s2,a3
	li	a5,16384
	lw	a3,-1112(a3)
	add	a5,s11,a5
	lw	a5,-616(a5)
	not	a1,a3
	srai	a1,a1,31
	srli	a5,a5,2
	and	a3,a3,a1
	sub	a5,a5,a4
	bleu	a5,a3,.L2776
	mv	a5,a3
.L2776:
	li	a4,20480
	add	a4,s2,a4
	li	a1,16384
	lw	a3,-1108(a4)
	sw	a5,-1112(a4)
	add	a4,s11,a1
	lw	a4,-612(a4)
	not	a1,a3
	srai	a1,a1,31
	srli	a4,a4,2
	sub	a4,a4,a2
	and	a3,a3,a1
	bleu	a4,a3,.L2778
	mv	a4,a3
.L2778:
	li	a3,20480
	add	a3,s2,a3
	lw	a2,-828(a3)
	andi	a5,a5,-16
	andi	a4,a4,-16
	sw	a5,-1112(a3)
	sw	a4,-1108(a3)
	beq	a2,zero,.L2779
	li	a5,24576
	add	a5,s11,a5
	lw	a4,-1220(a5)
	li	a5,9
	beq	a2,a4,.L2779
.L2780:
	lw	a4,0(s3)
	li	s3,20480
	add	s3,s2,s3
	li	a3,100
	sw	a5,-804(s3)
	sw	a3,-1204(s3)
	li	a5,2
	bleu	a4,a5,.L2935
.L2782:
	li	a5,24576
	add	a5,s11,a5
	lw	a5,-1220(a5)
	li	a4,20480
	add	s2,s2,a4
	sw	a5,-828(s2)
.L2646:
	li	s2,36864
	add	s2,s11,s2
	lw	a4,724(s2)
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-184(a5)
	lw	a4,688(s2)
	li	a0,4096
	li	a1,36864
	addi	a3,a4,-1
	addi	a0,a0,-264
	addi	a1,a1,692
	sw	a4,-172(a5)
	sw	a3,-188(a5)
	add	a0,s1,a0
	add	a1,s11,a1
	li	a2,32
	call	memcpy
	lw	a5,212(s8)
	li	a4,1
	andi	a5,a5,-5
	addi	a5,a5,-1
	bleu	a5,a4,.L2784
	lw	a5,136(s8)
	sw	zero,200(s8)
	li	a4,2
	andi	a5,a5,-17
	lbu	a3,153(s8)
	beq	a5,a4,.L2936
	sw	a3,208(s8)
.L2792:
	li	a5,28672
	add	a5,s11,a5
	lbu	a5,420(a5)
	bne	a5,zero,.L2793
	li	a5,24576
	add	a5,s11,a5
	sb	zero,-763(a5)
	sh	zero,-762(a5)
.L2793:
	lw	s2,-392(s0)
	lw	a1,52(s11)
	li	a3,16384
	li	a2,24576
	addi	a3,a3,-628
	addi	a2,a2,-864
	add	a3,s11,a3
	add	a2,s11,a2
	addi	a1,a1,28
	mv	a0,s2
	call	CommonInitRegionDetectLink
	lw	a5,28(s11)
	lw	a1,52(s11)
	lw	a2,-396(s0)
	lw	a5,12(a5)
	lw	a0,24(s11)
	li	s1,16384
	jalr	a5
	li	a5,20480
	add	a5,s2,a5
	lw	a3,-744(a5)
	li	a4,36864
	add	a4,s11,a4
	add	a5,s11,s1
	sw	a3,-52(a4)
	lw	a4,-592(a5)
	lw	a0,-588(a5)
	lw	a5,76(a4)
	jalr	a5
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2937
	lw	ra,492(sp)
	lw	s0,488(sp)
	lw	s1,484(sp)
	lw	s2,480(sp)
	lw	s3,476(sp)
	lw	s4,472(sp)
	lw	s5,468(sp)
	lw	s6,464(sp)
	lw	s7,460(sp)
	lw	s8,456(sp)
	lw	s9,452(sp)
	lw	s10,448(sp)
	lw	s11,444(sp)
	li	a0,0
	addi	sp,sp,496
	jr	ra
.L2784:
	lw	a5,1312(s2)
	li	a4,16384
	add	a4,s11,a4
	sw	a5,200(s8)
	lw	a5,1320(s2)
	lw	a4,1276(a4)
	bgeu	a5,a4,.L2787
	mv	a5,a4
.L2787:
	li	a4,16384
	add	a4,s11,a4
	lw	a4,1272(a4)
	bleu	a5,a4,.L2788
	mv	a5,a4
.L2788:
	li	a4,36864
	li	a3,16384
	sw	a5,204(s8)
	add	a4,s11,a4
	add	a3,s11,a3
	lw	a4,1324(a4)
	lw	a3,1284(a3)
	bgeu	a4,a3,.L2789
	mv	a4,a3
.L2789:
	li	a3,16384
	add	a3,s11,a3
	lw	a3,1280(a3)
	bleu	a4,a3,.L2790
	mv	a4,a3
.L2790:
	li	a3,16384
	sw	a4,208(s8)
	add	a4,s11,a3
	lw	a4,1272(a4)
	li	a3,50
	bne	a4,a3,.L2791
	mv	a5,a4
.L2791:
	li	a4,16384
	sw	a5,204(s8)
	add	a5,s11,a4
	lw	a5,1280(a5)
	li	a4,50
	bne	a5,a4,.L2792
	sw	a5,208(s8)
	j	.L2792
.L2779:
	li	a5,20480
	add	a5,s2,a5
	lw	a5,-804(a5)
	ble	a5,zero,.L2782
	addi	a5,a5,-1
	j	.L2780
.L2534:
	addi	s2,s2,1616
	add	s2,s11,s2
	j	.L2535
.L2894:
	lw	a3,0(s3)
	li	a4,6
	bleu	a3,a4,.L2938
.L2473:
	li	a5,16384
	add	a5,s11,a5
	li	a4,1
	sw	a4,1448(a5)
	j	.L2472
.L2916:
	mv	a0,s9
	call	h265InitDefaultSplitParam.isra.0
	lla	s6,.LANCHOR0
	j	.L2561
.L2904:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	add	s2,s11,s2
	sw	a0,-1360(s1)
	sw	a1,-1356(s1)
	lw	a2,1644(s2)
	beq	a2,zero,.L2530
	lw	a5,-1352(s1)
	lw	a4,-1372(s1)
	sub	a5,a0,a5
	sw	a5,-1392(s1)
	bleu	a5,a4,.L2532
	sw	a5,-1372(s1)
	sw	a2,-1368(s1)
.L2532:
	li	s1,24576
	add	s1,s11,s1
	lw	a0,-1336(s1)
	lw	a4,-1332(s1)
	li	a3,0
	add	a0,a5,a0
	sltu	a5,a0,a5
	add	a1,a5,a4
	sw	a0,-1336(s1)
	sw	a1,-1332(s1)
	call	__divdi3
	sw	a0,-1384(s1)
	j	.L2530
.L2654:
	li	a5,2
	bne	s9,a5,.L2661
	lw	s10,24(s11)
	add	s7,s10,s7
	lw	a5,-1288(s7)
	beq	a5,zero,.L2660
	lw	a4,-860(s7)
	lw	a5,-1292(s7)
	bleu	a4,a5,.L2660
	sw	zero,-860(s7)
	mv	a0,s5
	call	__extendsfdf2
	lla	a5,.LC188
	lw	a2,0(a5)
	lw	a3,4(a5)
	sw	a0,-388(s0)
	mv	s4,a1
	call	__ledf2
	bgt	a0,zero,.L2884
	lw	a5,-1220(s7)
	lw	a4,264(s6)
	addi	a5,a5,-1
	bge	a5,a4,.L2666
	mv	a5,a4
.L2666:
	li	a4,7
	ble	a5,a4,.L2667
	mv	a5,a4
.L2667:
	li	a3,20480
	sw	a5,-1220(s7)
	add	a3,s10,a3
	li	a4,28672
	lw	a5,-1216(a3)
	add	a4,s11,a4
	lw	a4,268(a4)
	addi	a5,a5,-1
	bge	a5,a4,.L2668
	mv	a5,a4
.L2668:
	li	a4,63
	ble	a5,a4,.L2669
	mv	a5,a4
.L2669:
	li	a4,20480
	sw	a5,-1216(a3)
	add	a4,s10,a4
	lw	a5,-1208(a4)
	li	a2,28672
	add	a2,s11,a2
	addi	a5,a5,1
	not	a3,a5
	lw	a2,276(a2)
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a2,.L2671
	mv	a5,a2
.L2671:
	li	a3,20480
	sw	a5,-1208(a4)
	add	a3,s10,a3
	li	a4,28672
	lw	a5,-1164(a3)
	add	a4,s11,a4
	lw	a4,320(a4)
	addi	a5,a5,-1
	bge	a5,a4,.L2672
	mv	a5,a4
.L2672:
	li	a4,5
	ble	a5,a4,.L2673
	mv	a5,a4
.L2673:
	li	a4,20480
	sw	a5,-1164(a3)
	add	a4,s10,a4
	li	a3,28672
	lw	a5,-1160(a4)
	add	a3,s11,a3
	lw	a3,324(a3)
	addi	a5,a5,-1
	bge	a5,a3,.L2674
	mv	a5,a3
.L2674:
	li	a3,63
	ble	a5,a3,.L2675
	mv	a5,a3
.L2675:
	li	a3,20480
	sw	a5,-1160(a4)
	add	a3,s10,a3
	li	a4,28672
	lw	a5,-1184(a3)
	add	a4,s11,a4
	lw	a4,300(a4)
	addi	a5,a5,-1
	bge	a5,a4,.L2676
	mv	a5,a4
.L2676:
	slti	a4,a5,1
	neg	a4,a4
	and	a5,a5,a4
	li	a4,20480
	sw	a5,-1184(a3)
	add	a4,s10,a4
	li	a3,28672
	lw	a5,-1172(a4)
	add	a3,s11,a3
	lw	a3,312(a3)
	addi	a5,a5,-1
	bge	a5,a3,.L2678
	mv	a5,a3
.L2678:
	li	a3,63
	ble	a5,a3,.L2679
	mv	a5,a3
.L2679:
	li	a3,20480
	sw	a5,-1172(a4)
	add	a3,s10,a3
	lw	a5,-1168(a3)
	li	a2,28672
	add	a2,s11,a2
	addi	a5,a5,1
	not	a4,a5
	lw	a2,316(a2)
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a2,.L2681
	mv	a5,a2
.L2681:
	li	a4,20480
	sw	a5,-1168(a3)
	add	a4,s10,a4
	li	a3,28672
	lw	a5,-1200(a4)
	add	a3,s11,a3
	lw	a3,284(a3)
	addi	a5,a5,-1
	bge	a5,a3,.L2682
	mv	a5,a3
.L2682:
	slti	a3,a5,1
	neg	a3,a3
	and	a5,a5,a3
	li	a3,20480
	sw	a5,-1200(a4)
	add	a3,s10,a3
	li	a4,28672
	lw	a5,-1192(a3)
	add	a4,s11,a4
	lw	a4,292(a4)
	addi	a5,a5,-1
	bge	a5,a4,.L2684
	mv	a5,a4
.L2684:
	li	a4,63
	ble	a5,a4,.L2685
	mv	a5,a4
.L2685:
	li	a4,20480
	sw	a5,-1192(a3)
	add	a4,s10,a4
	lw	a5,-1188(a4)
	li	a2,28672
	add	a2,s11,a2
	addi	a5,a5,1
	not	a3,a5
	lw	a2,296(a2)
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a2,.L2711
	mv	a5,a2
.L2711:
	sw	a5,-1188(a4)
.L2688:
	lw	a4,0(s3)
	li	a5,2
	bgtu	a4,a5,.L2660
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1242
	lla	a2,.LC12
	lla	a3,.LANCHOR0+1456
	lla	a0,.LC13
	li	s9,20480
	call	_printk
	add	s9,s10,s9
	lw	a5,-1216(s9)
	lw	a3,-1220(s9)
	lw	a1,.LC11
	mv	a0,s5
	sw	a5,-388(s0)
	sw	a3,-400(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a5,-1188(s9)
	li	s4,4096
	add	s10,s10,s4
	lw	s7,-1160(s9)
	lw	s6,-1164(s9)
	lw	s5,-1208(s9)
	lw	a1,564(s10)
	sw	a5,20(sp)
	lw	a5,-1192(s9)
	mv	a2,a0
	lw	a3,-400(s0)
	sw	a5,16(sp)
	lw	a4,-1200(s9)
	mv	a7,s7
	mv	a6,s6
	sw	a4,12(sp)
	lw	a0,-1168(s9)
	lw	a4,-388(s0)
	mv	a5,s5
	sw	a0,8(sp)
	lw	t4,-1172(s9)
	lla	a0,.LC403
	sw	t4,4(sp)
	lw	t4,-1184(s9)
	sw	t4,0(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2660
.L2933:
	li	a5,0
	j	.L2759
.L2934:
	li	a5,0
	j	.L2769
.L2552:
	lw	a2,-436(s5)
	lw	a1,-440(s5)
	mv	a0,s4
	call	h265InitDefault3dParam
	j	.L2556
.L2917:
	li	a5,16384
	addi	a5,a5,56
	add	a5,s9,a5
	mv	a0,a5
	li	a2,196
	mv	a1,s2
	call	memcpy
	call	h265ClipSplitParam
	lla	s6,.LANCHOR0
	j	.L2561
.L2899:
	lw	a5,-392(s0)
	li	s1,16384
	li	a4,2
	add	a5,a5,s1
	sb	a4,992(a5)
	add	s1,s11,s1
	lw	a0,-616(s1)
	call	__floatunsisf
	mv	a5,a0
	lw	a0,-612(s1)
	mv	s1,a5
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s1
	call	__mulsf3
	lw	a1,.LC377
	call	__divsf3
	lw	a1,.LC378
	call	__divsf3
	mv	a1,zero
	mv	s1,a0
	call	__ltsf2
	blt	a0,zero,.L2939
.L2500:
	lw	a0,152(s11)
	call	__floatsisf
	lw	a1,.LC379
	call	__mulsf3
	lw	a1,.LC171
	call	__mulsf3
	mv	s2,a0
	lw	a0,172(s11)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	mv	a1,s1
	call	__divsf3
	lw	a1,.LC19
	li	s2,16384
	call	__mulsf3
	lw	a1,.LC19
	call	__mulsf3
	lw	a5,-392(s0)
	lw	a1,.LC380
	mv	s1,a0
	add	s4,a5,s2
	sw	a0,996(s4)
	call	__gtsf2
	ble	a0,zero,.L2499
	add	s2,s11,s2
	lw	s2,-536(s2)
	li	a5,15
	bgtu	s2,a5,.L2504
	li	a5,3
	beq	s2,a5,.L2504
	lw	a1,.LC381
	mv	a0,s1
	call	__gtsf2
	ble	a0,zero,.L2880
	li	a5,13
	bgtu	s2,a5,.L2507
	li	a5,2
	beq	s2,a5,.L2507
	li	a5,11
	bgtu	s2,a5,.L2511
	li	a5,1
	beq	s2,a5,.L2512
	li	a4,9
	bleu	s2,a4,.L2499
	sb	a5,992(s4)
	j	.L2499
.L2908:
	mv	a4,a5
	j	.L2545
.L2907:
	mv	a4,a5
	li	a5,50
	ble	a4,a5,.L2545
	j	.L2908
.L2906:
	mv	a5,a2
	li	a4,16384
	sb	a5,152(s8)
	add	a4,s11,a4
	lw	a4,1280(a4)
	bge	a4,a5,.L2544
	j	.L2907
.L2931:
	li	a5,1
	beq	a4,zero,.L2653
	mv	a5,a4
	j	.L2653
.L2925:
	sw	a5,-404(s0)
	lw	a4,-404(s0)
	li	a5,50
	ble	a4,a5,.L2634
.L2926:
	sw	a5,-404(s0)
	j	.L2634
.L2912:
	mv	a4,a3
	bltu	a5,a4,.L2476
	j	.L2940
.L2918:
	lw	a4,88(t6)
	bne	a4,zero,.L2567
	mv	a1,a0
	lw	a0,-404(s0)
	call	__gtsf2
	lw	t6,-388(s0)
	lw	a5,-400(s0)
	li	a3,20480
	bgt	a0,zero,.L2941
	lw	a0,-408(s0)
	mv	a1,s5
	sw	t6,-388(s0)
	sw	a5,-400(s0)
	call	__gtsf2
	lw	t6,-388(s0)
	ble	a0,zero,.L2567
	li	a3,20480
	add	a4,s7,a3
	lw	a4,-1348(a4)
	bne	a4,zero,.L2567
	lw	a5,-400(s0)
	li	a4,257
	sh	a4,64(s4)
	lw	a5,1644(a5)
	lhu	a4,58(s4)
	remu	a5,a5,a4
	bne	a5,zero,.L2567
.L2890:
	lbu	a0,77(s4)
	call	__floatsisf
	mv	s10,a0
	lw	a0,-416(s0)
	mv	a1,s5
	call	__subsf3
	mv	a1,a0
	mv	a0,s10
	call	__mulsf3
	call	__fixunssfsi
	lw	t6,-388(s0)
	sb	a0,77(s4)
	j	.L2567
.L2927:
	mv	a0,a5
	j	.L2638
.L2913:
	li	a3,1079
	li	a5,6291456
	bgtu	a2,a3,.L2481
	li	a3,719
	li	a5,4194304
	bgtu	a2,a3,.L2481
	li	a3,479
	li	a5,2097152
	bgtu	a2,a3,.L2481
	li	a5,1048576
	j	.L2481
.L2898:
	lbu	a4,1398(s2)
	beq	a4,zero,.L2491
	li	a4,24576
	add	a4,s11,a4
	lw	a4,-1192(a4)
	beq	a4,s5,.L2496
	lw	a4,-84(s2)
	beq	a4,s5,.L2496
	lw	a4,-80(s2)
	beq	a4,s5,.L2496
	lw	a4,-76(s2)
	beq	a4,s5,.L2496
	lw	a3,1316(a5)
	lw	a4,1320(a5)
	sw	a3,1272(a5)
	sw	a4,1280(a5)
	j	.L2491
.L2553:
	li	a5,11
	bgtu	s6,a5,.L2942
.L2557:
	li	a5,4096
	sw	s6,1932(s2)
	li	a4,11
	add	a5,s4,a5
	bgtu	s5,a4,.L2943
	sw	s5,1936(a5)
	j	.L2556
.L2939:
	lw	s1,.LC365
	j	.L2500
.L2897:
	mv	a0,s11
	call	H265AdaptiveQpFunc
	li	a5,1
	bgtu	s4,a5,.L2491
	lbu	a5,1398(s2)
	beq	a5,zero,.L2491
	li	a5,24576
	add	a5,s11,a5
	lw	a5,-1192(a5)
	beq	a5,s5,.L2496
	lw	a5,-84(s2)
	beq	a5,s5,.L2496
	lw	a5,-80(s2)
	beq	a5,s5,.L2496
	lw	a5,-76(s2)
	beq	a5,s5,.L2496
	li	a5,2
	bne	s1,a5,.L2491
	lw	a0,152(s11)
	call	__floatsisf
	mv	a1,a0
	lw	a0,1940(s2)
	call	__gtsf2
	ble	a0,zero,.L2491
.L2496:
	li	a4,36864
	add	a4,s11,a4
	lbu	a3,1399(a4)
	li	a5,16384
	add	a5,s11,a5
	sw	a3,1272(a5)
	lbu	a4,1400(a4)
	sw	a4,1280(a5)
	j	.L2491
.L2504:
	lw	a4,-392(s0)
	li	a5,16384
	lw	a1,.LC381
	add	a5,a4,a5
	mv	a0,s1
	sb	zero,992(a5)
	call	__ltsf2
	bge	a0,zero,.L2509
	lw	a4,864(s11)
	li	a5,60
	ble	a4,a5,.L2513
	li	a4,20480
	sw	a5,864(s11)
	add	a5,s11,a4
	lw	a4,1644(a5)
	li	a5,2
	bgtu	a4,a5,.L2513
	lw	a4,0(s3)
	li	a5,5
	bleu	a4,a5,.L2944
.L2513:
	li	a5,16384
	add	a5,s11,a5
	lw	a3,1276(a5)
	li	a4,29
	bgt	a3,a4,.L2515
	li	a4,20480
	li	a3,30
	sw	a3,1276(a5)
	add	a5,s11,a4
	lw	a4,1644(a5)
	li	a5,2
	bgtu	a4,a5,.L2515
	lw	a4,0(s3)
	li	a5,5
	bleu	a4,a5,.L2945
.L2515:
	li	a5,16384
	add	a5,s11,a5
	lw	a3,1284(a5)
	li	a4,29
	bgt	a3,a4,.L2499
	li	a4,20480
	li	a3,30
	sw	a3,1284(a5)
	add	a5,s11,a4
	lw	a4,1644(a5)
	li	a5,2
	bgtu	a4,a5,.L2499
	lw	a4,0(s3)
	li	a5,5
	bgtu	a4,a5,.L2499
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1875
	lla	a3,.LANCHOR0+1104
	lla	a2,.LC12
	lla	a0,.LC385
	call	_printk
	j	.L2499
.L2930:
	li	a0,20480
	addi	a0,a0,-1348
	mv	a1,s4
	add	a0,s2,a0
	li	a2,252
	call	memcpy
	li	a5,8192
	add	a5,s2,a5
	sb	zero,-1988(a5)
	j	.L2646
.L2936:
	sw	a3,204(s8)
	j	.L2792
.L2924:
	add	s2,s11,a5
	lw	a0,-616(s2)
	call	__floatunsisf
	mv	a5,a0
	lw	a0,-612(s2)
	mv	s2,a5
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s2
	call	__mulsf3
	lw	a1,.LC377
	call	__divsf3
	lw	a1,.LC378
	call	__divsf3
	mv	a1,zero
	sw	a0,-436(s0)
	call	__ltsf2
	bge	a0,zero,.L2630
	lw	a5,.LC365
	sw	a5,-436(s0)
.L2630:
	lw	a0,152(s11)
	call	__floatsisf
	lw	a1,.LC379
	call	__mulsf3
	lw	a1,.LC171
	call	__mulsf3
	mv	s2,a0
	lw	a0,172(s11)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a1,-436(s0)
	lla	s2,.LC107
	call	__divsf3
	lw	a1,.LC19
	call	__mulsf3
	lw	a1,.LC19
	call	__mulsf3
	sw	a0,-440(s0)
	call	__extendsfdf2
	lw	a2,0(s2)
	lw	a3,4(s2)
	call	__subdf3
	lla	a5,.LC393
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	s9,a0
	mv	s6,a1
	call	__muldf3
	lla	a5,.LC254
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	call	__truncdfsf2
	lla	a5,.LC394
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	s5,a0
	mv	a1,s6
	mv	a0,s9
	call	__muldf3
	lla	a5,.LC158
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__truncdfsf2
	sw	a0,-400(s0)
	sw	zero,-404(s0)
	j	.L2632
.L2932:
	addi	a4,s7,-1348
	add	a4,s2,a4
	mv	a0,a4
	li	a2,252
	mv	a1,s4
	call	memcpy
	lw	a3,24(s11)
	li	a2,733184
	addi	a2,a2,819
	add	a5,a3,s7
	lw	a1,-824(a5)
	mv	a4,a0
	bgtu	a1,a2,.L2656
	li	a2,32
	li	a1,4
	li	a0,48
	li	t4,26
	li	a7,20
	sw	a1,-1220(a5)
	sw	a1,-1172(a5)
	li	a6,14
	sw	a0,-1216(a5)
	sw	a2,-1212(a5)
	li	a0,-6
	sw	a2,-1188(a5)
	sw	a2,-1168(a5)
	li	a1,2
	li	a2,6
	sw	zero,-1200(a5)
	sw	zero,-1196(a5)
	sw	t4,-1208(a5)
	sw	a7,-1204(a5)
	sw	a6,-1192(a5)
	sw	a0,-1184(a5)
	sw	a1,-1176(a5)
	sw	a2,-1180(a5)
.L2657:
	li	a5,20480
	add	a5,a3,a5
	li	a2,1
	li	a3,32
	sw	a2,-1164(a5)
	mv	a1,a4
	mv	a0,s4
	sw	a3,-1160(a5)
	li	a2,252
	call	memcpy
	j	.L2660
.L2923:
	li	a0,16384
	li	a1,28672
	addi	a0,a0,398
	addi	a1,a1,118
	add	a0,s4,a0
	add	a1,s11,a1
	li	a2,17
	call	memcpy
	j	.L2627
.L2922:
	lbu	a3,421(a5)
	beq	a3,zero,.L2626
	li	a3,24576
	add	a3,s11,a3
	lw	a5,108(a5)
	lw	a3,-1220(a3)
	bge	a3,a5,.L2626
	beq	a1,zero,.L2626
	li	a5,16384
	add	a5,s4,a5
	li	a3,65536
	addi	a3,a3,257
	sw	a4,292(a5)
	sw	a4,296(a5)
	sw	a4,300(a5)
	li	a4,134217728
	li	a7,134746112
	li	a6,528384
	li	a0,16846848
	li	a1,838873088
	li	a2,336531456
	sw	a3,252(a5)
	sw	a4,256(a5)
	li	a3,605753344
	li	a4,807673856
	addi	a4,a4,-2036
	addi	a7,a7,-2040
	addi	a6,a6,-2040
	addi	a0,a0,-1024
	addi	a1,a1,513
	addi	a2,a2,-1531
	addi	a3,a3,521
	sw	a7,260(a5)
	sw	a6,264(a5)
	sw	a0,268(a5)
	sw	a1,272(a5)
	sw	a2,276(a5)
	sw	a3,280(a5)
	sw	a4,284(a5)
	sw	a4,288(a5)
	j	.L2626
.L2656:
	li	a2,32
	li	a0,4
	li	a1,48
	li	a7,26
	li	a6,14
	sw	a0,-1220(a5)
	sw	a1,-1216(a5)
	li	a0,-8
	li	a1,8
	sw	a2,-1212(a5)
	sw	a2,-1188(a5)
	sw	a2,-1168(a5)
	li	a2,2
	sw	zero,-1200(a5)
	sw	zero,-1196(a5)
	sw	zero,-1172(a5)
	sw	a7,-1208(a5)
	sw	a6,-1192(a5)
	sw	a0,-1184(a5)
	sw	a1,-1180(a5)
	sw	a2,-1176(a5)
	j	.L2657
.L2943:
	mv	s5,a4
	sw	s5,1936(a5)
	j	.L2556
.L2942:
	mv	s6,a5
	j	.L2557
.L2507:
	sb	zero,992(s4)
.L2509:
	lw	a4,864(s11)
	li	a5,30
	ble	a4,a5,.L2513
	li	a4,20480
	sw	a5,864(s11)
	add	a5,s11,a4
	lw	a4,1644(a5)
	li	a5,2
	bgtu	a4,a5,.L2513
	lw	a4,0(s3)
	li	a5,5
	bgtu	a4,a5,.L2513
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1886
	lla	a3,.LANCHOR0+1104
	lla	a2,.LC12
	lla	a0,.LC383
	call	_printk
	j	.L2513
.L2941:
	add	a4,s7,a3
	lw	a4,-1348(a4)
	bne	a4,zero,.L2567
	li	a4,257
	sh	a4,62(s4)
	sh	a4,64(s4)
	lw	a5,1644(a5)
	lhu	a4,58(s4)
	remu	a5,a5,a4
	bne	a5,zero,.L2567
	j	.L2890
.L2920:
	lw	a4,96(t6)
	bgtu	a5,a4,.L2587
	j	.L2588
.L2880:
	li	a5,11
	bgtu	s2,a5,.L2511
	li	a5,2
	bne	s2,a5,.L2499
.L2511:
	lw	a4,-392(s0)
	li	a5,16384
	add	a5,a4,a5
	li	a4,1
	sb	a4,992(a5)
	j	.L2499
.L2919:
	li	a3,4096
	li	a4,8192
	mv	a5,a3
	addi	a4,a4,803
	add	a3,s7,a3
	lw	a3,1744(a3)
	sh	a4,68(s4)
	li	a4,6
	sb	a4,71(s4)
	addi	a5,a5,-2042
	lbu	a4,-359(s0)
	li	a0,16384
	sh	a5,74(s4)
	li	a1,35
	li	a5,8
	addi	a0,a0,56
	li	s10,2
	sb	a1,67(s4)
	sb	a5,72(s4)
	sb	zero,65(s4)
	sb	zero,61(s4)
	sb	s10,224(s4)
	add	a0,s7,a0
	sb	a4,49(a0)
	lbu	a2,-360(s0)
	lbu	a4,-356(s0)
	sw	a3,-388(s0)
	lbu	a3,-358(s0)
	sb	a2,48(a0)
	sb	a4,52(a0)
	sb	a3,50(a0)
	lbu	a2,-357(s0)
	lbu	a3,-355(s0)
	lbu	a4,-336(s0)
	sb	a2,51(a0)
	sb	a3,53(a0)
	sb	a4,72(a0)
	lbu	a3,-335(s0)
	lbu	a2,-334(s0)
	lbu	a4,-333(s0)
	mv	a5,a0
	sb	a3,73(a5)
	sb	a2,74(a5)
	lbu	a3,-332(s0)
	sw	t6,-400(s0)
	sb	a4,75(a5)
	lbu	a4,-331(s0)
	addi	a0,a0,104
	sb	a3,76(a5)
	sb	a4,77(a5)
	li	a2,24
	addi	a1,s0,-384
	call	memcpy
	lbu	a5,60(s4)
	lw	t6,-400(s0)
	bne	a5,zero,.L2573
	lw	a0,-404(s0)
	mv	a1,s5
	call	__gtsf2
	lw	t6,-400(s0)
	ble	a0,zero,.L2882
	lw	a5,88(t6)
	bgtu	a5,s10,.L2882
	lw	s4,.LC366
	lw	a1,.LC367
.L2574:
	lw	a0,-388(s0)
	sw	t6,-400(s0)
	call	__mulsf3
	mv	a1,s4
	call	__addsf3
	call	__fixsfsi
	li	a4,-8
	lw	t6,-400(s0)
	mv	a5,a0
	bge	a0,a4,.L2576
	mv	a5,a4
.L2576:
	li	a4,2
	bgt	a5,a4,.L2889
.L2578:
	li	s4,16384
	lw	a4,0(s3)
	add	s4,s7,s4
	sw	a5,208(s4)
	sw	a5,212(s4)
	li	a5,2
	bleu	a4,a5,.L2946
	lbu	a5,246(s4)
	beq	a5,zero,.L2564
	j	.L2586
.L2573:
	lw	a0,-404(s0)
	mv	a1,s5
	sw	t6,-400(s0)
	call	__ltsf2
	lw	t6,-400(s0)
	bge	a0,zero,.L2579
	lw	a0,-408(s0)
	mv	a1,s5
	call	__gtsf2
	lw	t6,-400(s0)
	ble	a0,zero,.L2579
	lw	a5,88(t6)
	bgtu	a5,s10,.L2805
	lw	s4,.LC110
	lw	a1,.LC368
.L2582:
	lw	a0,-388(s0)
	sw	t6,-400(s0)
	call	__mulsf3
	mv	a1,s4
	call	__addsf3
	call	__fixsfsi
	lw	t6,-400(s0)
	mv	a5,a0
	bgt	a0,zero,.L2583
	li	a5,1
.L2583:
	li	a4,15
	ble	a5,a4,.L2578
.L2889:
	mv	a5,a4
	j	.L2578
.L2884:
	lla	a5,.LC402
	lw	a0,-388(s0)
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a1,s4
	call	__gedf2
	blt	a0,zero,.L2688
	lw	a5,-1220(s7)
	addi	a5,a5,1
	bge	a5,s9,.L2690
	mv	a5,s9
.L2690:
	li	a4,7
	ble	a5,a4,.L2691
	mv	a5,a4
.L2691:
	li	a3,20480
	sw	a5,-1220(s7)
	add	a3,s10,a3
	lw	a5,-1216(a3)
	li	a4,32
	addi	a5,a5,1
	bge	a5,a4,.L2692
	mv	a5,a4
.L2692:
	li	a4,63
	ble	a5,a4,.L2693
	mv	a5,a4
.L2693:
	li	a4,20480
	sw	a5,-1216(a3)
	add	a4,s10,a4
	lw	a5,-1208(a4)
	li	a3,26
	addi	a5,a5,-1
	bge	a5,a3,.L2694
	mv	a5,a3
.L2694:
	li	a3,32
	ble	a5,a3,.L2695
	mv	a5,a3
.L2695:
	li	a3,20480
	sw	a5,-1208(a4)
	add	a3,s10,a3
	lw	a5,-1164(a3)
	li	a4,-2
	addi	a5,a5,1
	bge	a5,a4,.L2696
	mv	a5,a4
.L2696:
	li	a4,5
	ble	a5,a4,.L2697
	mv	a5,a4
.L2697:
	li	a4,20480
	sw	a5,-1164(a3)
	add	a4,s10,a4
	lw	a5,-1160(a4)
	li	a3,4
	addi	a5,a5,1
	bge	a5,a3,.L2698
	mv	a5,a3
.L2698:
	li	a3,32
	ble	a5,a3,.L2699
	mv	a5,a3
.L2699:
	li	a3,20480
	sw	a5,-1160(a4)
	add	a5,s10,a3
	lw	a5,-1184(a5)
	li	a3,0
	addi	a5,a5,1
	bge	a5,zero,.L2700
	mv	a3,a5
	li	a5,-6
	bge	a3,a5,.L2700
	mv	a3,a5
.L2700:
	li	a4,20480
	add	a4,s10,a4
	lw	a5,-1172(a4)
	sw	a3,-1184(a4)
	li	a2,16
	addi	a5,a5,1
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a2,.L2703
	mv	a5,a2
.L2703:
	li	a3,20480
	sw	a5,-1172(a4)
	add	a4,s10,a3
	lw	a5,-1168(a4)
	li	a3,32
	addi	a5,a5,-1
	bge	a5,a3,.L2704
	mv	a5,a3
.L2704:
	li	a3,63
	ble	a5,a3,.L2705
	mv	a5,a3
.L2705:
	li	a3,20480
	sw	a5,-1168(a4)
	add	a5,s10,a3
	lw	a5,-1200(a5)
	li	a3,0
	addi	a5,a5,1
	bge	a5,zero,.L2706
	mv	a3,a5
	li	a5,-4
	bge	a3,a5,.L2706
	mv	a3,a5
.L2706:
	li	a4,20480
	add	a4,s10,a4
	lw	a5,-1192(a4)
	sw	a3,-1200(a4)
	li	a2,16
	addi	a5,a5,1
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a2,.L2709
	mv	a5,a2
.L2709:
	li	a3,20480
	sw	a5,-1192(a4)
	add	a4,s10,a3
	lw	a5,-1188(a4)
	li	a3,32
	addi	a5,a5,-1
	bge	a5,a3,.L2710
	mv	a5,a3
.L2710:
	li	a3,63
	ble	a5,a3,.L2711
	mv	a5,a3
	j	.L2711
.L2579:
	lw	a0,-412(s0)
	mv	a1,s5
	sw	t6,-400(s0)
	call	__ltsf2
	lw	t6,-400(s0)
	blt	a0,zero,.L2806
	mv	s4,zero
	mv	a1,s4
	j	.L2582
.L2882:
	mv	s4,zero
	mv	a1,s4
	j	.L2574
.L2806:
	lw	s4,.LC370
	lw	a1,.LC371
	j	.L2582
.L2512:
	sb	s2,992(s4)
	j	.L2499
.L2805:
	lw	a1,.LC369
	mv	s4,zero
	j	.L2582
.L2937:
	call	__stack_chk_fail
.L2921:
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	t6,-388(s0)
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,834
	lla	a3,.LANCHOR0+1380
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	t6,-388(s0)
	lw	a1,.LC11
	lw	a0,-416(s0)
	lw	s5,92(t6)
	lw	s4,88(t6)
	sw	t6,-400(s0)
	call	__mulsf3
	call	__fixsfsi
	mv	a5,a0
	lw	a1,.LC11
	lw	a0,-412(s0)
	sw	a5,-388(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC11
	mv	s7,a0
	lw	a0,-408(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC11
	mv	s10,a0
	lw	a0,-404(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	t6,-400(s0)
	li	a5,20480
	add	a5,s11,a5
	lw	t6,96(t6)
	lw	a1,1644(a5)
	lw	a5,-388(s0)
	mv	a2,a0
	mv	a7,s5
	mv	a6,s4
	mv	a4,s7
	mv	a3,s10
	sw	t6,0(sp)
	lla	a0,.LC392
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2564
.L2482:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-1834
	lla	a3,.LANCHOR0+1080
	lla	a2,.LC12
	lla	a0,.LC373
	call	_printk
	lw	a4,0(s3)
	j	.L2480
.L2935:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1506
	lla	a3,.LANCHOR0+1428
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	s4,4096
	li	a5,24576
	add	a5,s11,a5
	add	s4,s2,s4
	lw	a1,564(s4)
	lw	a3,-1220(a5)
	lw	a4,-1204(s3)
	lw	a2,-828(s3)
	lla	a0,.LC404
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2782
.L2944:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1890
	lla	a3,.LANCHOR0+1104
	lla	a2,.LC12
	lla	a0,.LC382
	call	_printk
	j	.L2513
.L2945:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1880
	lla	a3,.LANCHOR0+1104
	lla	a2,.LC12
	lla	a0,.LC384
	call	_printk
	j	.L2515
.L2946:
	sw	t6,-388(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,792
	lla	a3,.LANCHOR0+1380
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a0,148(s4)
	lw	a7,128(s4)
	lw	a6,124(s4)
	lw	a5,120(s4)
	lw	a4,116(s4)
	lw	a3,112(s4)
	lw	a2,108(s4)
	lw	a1,104(s4)
	sw	a0,16(sp)
	lw	a0,144(s4)
	sw	a0,12(sp)
	lw	a0,140(s4)
	sw	a0,8(sp)
	lw	a0,136(s4)
	sw	a0,4(sp)
	lw	t2,132(s4)
	lla	a0,.LC391
	sw	t2,0(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	t6,-388(s0)
	j	.L2567
.L2900:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,865
	lla	a3,.LANCHOR0+1136
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a0,1208(s4)
	lw	a7,16(s5)
	lbu	a6,-367(s5)
	lbu	a5,-368(s5)
	lw	a4,1052(s4)
	lw	a3,1048(s4)
	lw	a2,1044(s4)
	lw	a1,-8(s5)
	sw	a0,8(sp)
	lw	a0,1204(s4)
	sw	a0,4(sp)
	lw	a0,20(s5)
	sw	a0,0(sp)
	lla	a0,.LC386
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	s6,0(s3)
	j	.L2520
.L2901:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,905
	lla	a3,.LANCHOR0+1164
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a2,-404(s5)
	lw	a1,1044(s1)
	lla	a0,.LC387
	srli	a2,a2,3
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2521
.L2915:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,852
	lla	a3,.LANCHOR0+1236
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	a5,28672
	add	a5,s11,a5
	lbu	a1,-224(a5)
	lla	a0,.LC390
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2559
.L2928:
	lla	s9,CDC_LOG_LEVEL_NAME
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,1553
	lla	a3,.LANCHOR0+1400
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a0,-400(s0)
	call	__fixsfsi
	mv	a5,a0
	mv	a0,s5
	mv	s5,a5
	call	__fixsfsi
	lw	a1,.LC11
	mv	s6,a0
	lw	a0,-440(s0)
	call	__mulsf3
	call	__fixsfsi
	mv	a5,a0
	lw	a1,.LC11
	lw	a0,-436(s0)
	sw	a5,-388(s0)
	lbu	s10,397(s2)
	call	__mulsf3
	call	__fixsfsi
	lw	a6,-404(s0)
	lw	a3,-388(s0)
	mv	a1,a0
	mv	a5,s5
	mv	a4,s6
	mv	a2,s10
	lla	a0,.LC399
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	lw	a5,0(s3)
	bgtu	a5,s7,.L2615
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,1561
	lla	a3,.LANCHOR0+1400
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lbu	a0,414(s2)
	li	a5,20480
	add	a5,s11,a5
	lw	a1,1644(a5)
	lbu	a7,403(s2)
	lbu	a6,402(s2)
	lbu	a5,401(s2)
	lbu	a4,400(s2)
	lbu	a3,399(s2)
	lbu	a2,398(s2)
	sw	a0,40(sp)
	lbu	a0,413(s2)
	sw	a0,36(sp)
	lbu	a0,412(s2)
	sw	a0,32(sp)
	lbu	a0,411(s2)
	sw	a0,28(sp)
	lbu	t4,410(s2)
	lla	a0,.LC400
	sw	t4,24(sp)
	lbu	t4,409(s2)
	sw	t4,20(sp)
	lbu	t4,408(s2)
	sw	t4,16(sp)
	lbu	t4,407(s2)
	sw	t4,12(sp)
	lbu	t4,406(s2)
	sw	t4,8(sp)
	lbu	t4,405(s2)
	sw	t4,4(sp)
	lbu	t4,404(s2)
	sw	t4,0(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2615
.L2909:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1698
	lla	a3,.LANCHOR0+1216
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	a0,16384
	add	a0,s1,a0
	lw	t4,672(a0)
	li	s2,4096
	add	s2,s1,s2
	lw	a7,668(a0)
	lw	a6,676(a0)
	lw	a5,660(a0)
	lbu	a4,684(a0)
	lw	a1,564(s2)
	lw	a3,140(s8)
	lw	a2,136(s8)
	sw	t4,8(sp)
	lw	t4,680(a0)
	sw	t4,4(sp)
	lw	a0,664(a0)
	sw	a0,0(sp)
	lla	a0,.LC389
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2548
.L2938:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,8192
	addi	a4,a4,-1859
	lla	a3,.LANCHOR0+1080
	lla	a2,.LC12
	lla	a0,.LC372
	call	_printk
	j	.L2473
.L2896:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1812
	lla	a3,.LANCHOR0+1080
	lla	a2,.LC12
	lla	a0,.LC13
	li	s2,16384
	call	_printk
	add	s2,s11,s2
	lw	a1,-640(s2)
	lla	a0,.LC375
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	addi	a5,s0,-264
	mv	a0,a5
	li	a2,176
	li	a1,0
	sw	a5,-396(s0)
	lw	s5,0(s3)
	call	memset
	li	a5,1
	sb	zero,1716(s2)
	sw	zero,1720(s2)
	sw	zero,1728(s2)
	sw	zero,-636(s2)
	sw	a5,1732(s2)
	bgtu	s5,s1,.L2489
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1794
	lla	a3,.LANCHOR0+1080
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lla	a0,.LC376
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2489
.L2929:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1462
	lla	a3,.LANCHOR0+1428
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	lw	a1,.LC11
	mv	a0,s5
	li	s6,4096
	call	__mulsf3
	call	__fixsfsi
	li	a5,28672
	add	a5,s11,a5
	add	s6,s2,s6
	lw	a1,564(s6)
	lw	a2,136(a5)
	lw	a3,152(s11)
	mv	a4,a0
	lla	a0,.LC401
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2648
.L2903:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,947
	lla	a3,.LANCHOR0+1192
	lla	a2,.LC12
	lla	a0,.LC13
	call	_printk
	li	a5,16384
	add	a5,s11,a5
	li	a4,20480
	lw	a3,1236(a5)
	add	a4,s11,a4
	lw	a1,1644(a4)
	lw	a2,1256(a5)
	srli	a4,a3,3
	lla	a0,.LC388
	call	PRINTK_FLOAT
	lla	a0,.LC15
	call	_printk
	j	.L2528
	.size	h265ComputeEncoderParam, .-h265ComputeEncoderParam
	.align	1
	.globl	H265EncEncode
	.type	H265EncEncode, @function
H265EncEncode:
	addi	sp,sp,-16
	li	a5,16384
	sw	s1,4(sp)
	mv	s1,a0
	addi	a0,a5,744
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	add	a0,s1,a0
	li	a2,384
	mv	s2,a1
	call	memcpy
	mv	a1,s2
	mv	a0,s1
	call	h265ComputeEncoderParam
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	H265EncEncode, .-H265EncEncode
	.globl	video_encoder_h265
	.section	.rodata.str1.4
	.align	2
.LC405:
	.string	"video encoder h265"
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC11:
	.word	1120403456
	.align	2
.LC19:
	.word	981467136
	.align	2
.LC20:
	.word	1060320051
	.align	2
.LC65:
	.word	1051260355
	.align	2
.LC66:
	.word	1109393408
	.align	2
.LC67:
	.word	1101004800
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC107:
	.word	0
	.word	1071644672
	.align	3
.LC108:
	.word	-1610612736
	.word	-1073159865
	.align	3
.LC109:
	.word	0
	.word	1078001664
	.section	.srodata.cst4
	.align	2
.LC110:
	.word	1092616192
	.align	2
.LC153:
	.word	1097859072
	.section	.srodata.cst8
	.align	3
.LC154:
	.word	0
	.word	1076756480
	.align	3
.LC156:
	.word	0
	.word	1077149696
	.align	3
.LC158:
	.word	0
	.word	1076101120
	.section	.srodata.cst4
	.align	2
.LC171:
	.word	1148846080
	.align	2
.LC172:
	.word	1099956224
	.align	2
.LC173:
	.word	1103101952
	.align	2
.LC181:
	.word	1050253722
	.section	.srodata.cst8
	.align	3
.LC188:
	.word	-1717986918
	.word	1072273817
	.section	.srodata.cst4
	.align	2
.LC202:
	.word	1201248666
	.section	.srodata.cst8
	.align	3
.LC203:
	.word	0
	.word	1094893568
	.section	.srodata.cst4
	.align	2
.LC229:
	.word	1149239296
	.section	.srodata.cst8
	.align	3
.LC239:
	.word	0
	.word	1072693248
	.section	.srodata.cst4
	.align	2
.LC240:
	.word	1084227584
	.section	.srodata.cst8
	.align	3
.LC241:
	.word	0
	.word	1079574528
	.align	3
.LC249:
	.word	-858993459
	.word	1072483532
	.align	3
.LC250:
	.word	-1717986918
	.word	1072798105
	.align	3
.LC251:
	.word	-858993459
	.word	1072745676
	.align	3
.LC252:
	.word	1717986918
	.word	1072588390
	.align	3
.LC253:
	.word	858993459
	.word	1072902963
	.align	3
.LC254:
	.word	0
	.word	1075052544
	.align	3
.LC255:
	.word	0
	.word	1074266112
	.align	3
.LC256:
	.word	1374389535
	.word	1070931640
	.align	3
.LC257:
	.word	0
	.word	1073741824
	.align	3
.LC258:
	.word	0
	.word	1073217536
	.align	3
.LC259:
	.word	-687194767
	.word	1072001187
	.section	.srodata.cst4
	.align	2
.LC365:
	.word	1065353216
	.align	2
.LC366:
	.word	-1056964608
	.align	2
.LC367:
	.word	1046711865
	.align	2
.LC368:
	.word	-1100771783
	.align	2
.LC369:
	.word	1049135241
	.align	2
.LC370:
	.word	1086324736
	.align	2
.LC371:
	.word	1045220557
	.align	2
.LC377:
	.word	1156579328
	.align	2
.LC378:
	.word	1149698048
	.align	2
.LC379:
	.word	1106247680
	.align	2
.LC380:
	.word	1056964608
	.align	2
.LC381:
	.word	1090519040
	.section	.srodata.cst8
	.align	3
.LC393:
	.word	1649267442
	.word	1071994896
	.align	3
.LC394:
	.word	549755814
	.word	1073509040
	.align	3
.LC395:
	.word	-1443109011
	.word	-1077030159
	.align	3
.LC396:
	.word	790273982
	.word	-1075698467
	.align	3
.LC397:
	.word	0
	.word	1077411840
	.section	.srodata.cst4
	.align	2
.LC398:
	.word	1040187392
	.section	.srodata.cst8
	.align	3
.LC402:
	.word	858993459
	.word	1073427251
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	profile.34, @object
	.size	profile.34, 60
profile.34:
	.string	"MainProfile"
	.zero	8
	.string	"Main10Profile"
	.zero	6
	.string	"MainStillProfile"
	.zero	3
	.type	input_format.33, @object
	.size	input_format.33, 368
input_format.33:
	.string	"YUV420SP"
	.zero	7
	.string	"YVU420SP"
	.zero	7
	.string	"YUV420P"
	.zero	8
	.string	"YVU420P"
	.zero	8
	.string	"YUV422SP"
	.zero	7
	.string	"YVU422SP"
	.zero	7
	.string	"YUV422P"
	.zero	8
	.string	"YVU422P"
	.zero	8
	.string	"YUYV422"
	.zero	8
	.string	"UYVY422"
	.zero	8
	.string	"YVYU422"
	.zero	8
	.string	"VYUY422"
	.zero	8
	.string	"ARGB"
	.zero	11
	.string	"RGBA"
	.zero	11
	.string	"ABGR"
	.zero	11
	.string	"BGRA"
	.zero	11
	.string	"Tile32x32"
	.zero	6
	.string	"Tile128x32"
	.zero	5
	.string	"AFBC"
	.zero	11
	.string	"LBC1.0X"
	.zero	8
	.string	"LBC1.5X"
	.zero	8
	.string	"LBC2.0X"
	.zero	8
	.string	"LBC2.5X"
	.zero	8
	.type	colour_space.32, @object
	.size	colour_space.32, 176
colour_space.32:
	.string	"Reserved0"
	.zero	6
	.string	"BT709"
	.zero	10
	.string	"Reserved1"
	.zero	6
	.string	"Reserved2"
	.zero	6
	.string	"BT470"
	.zero	10
	.string	"BT601"
	.zero	10
	.string	"SMPTE170M"
	.zero	6
	.string	"SMPTE_240M"
	.zero	5
	.string	"YCC"
	.zero	12
	.string	"BT2020"
	.zero	9
	.string	"ST428"
	.zero	10
	.type	product_mode.31, @object
	.size	product_mode.31, 128
product_mode.31:
	.string	"StaticIPC"
	.zero	6
	.string	"MovingIPC"
	.zero	6
	.string	"Doorbell"
	.zero	7
	.string	"CDR"
	.zero	12
	.string	"SDV"
	.zero	12
	.string	"Projection"
	.zero	5
	.string	"UAV"
	.zero	12
	.string	"Others"
	.zero	9
	.type	rc_mode.30, @object
	.size	rc_mode.30, 64
rc_mode.30:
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
	.type	gop_mode.27, @object
	.size	gop_mode.27, 96
gop_mode.27:
	.string	"NormalP"
	.zero	8
	.string	"AdvancedSingle"
	.zero	1
	.string	"DoubleP"
	.zero	8
	.string	"SpecialDouble"
	.zero	2
	.string	"SpecialSmartP"
	.zero	2
	.string	"SmartP"
	.zero	9
	.type	is_ipc_case.26, @object
	.size	is_ipc_case.26, 32
is_ipc_case.26:
	.string	"NormalCase"
	.zero	5
	.string	"IpcCase"
	.zero	8
	.type	colour_mode.25, @object
	.size	colour_mode.25, 16
colour_mode.25:
	.string	"Colour"
	.zero	1
	.string	"Gray"
	.zero	3
	.type	qualitylevel.28, @object
	.size	qualitylevel.28, 96
qualitylevel.28:
	.string	",lowLevel)"
	.zero	21
	.string	",MidLevel)"
	.zero	21
	.string	",HighLevel)"
	.zero	20
	.type	bitratePriorMode.29, @object
	.size	bitratePriorMode.29, 128
bitratePriorMode.29:
	.string	",BalanceQuality"
	.zero	16
	.string	",BalanceRate"
	.zero	19
	.string	",AveRatePri"
	.zero	20
	.string	",RtRatePri"
	.zero	21
	.type	choceVbrMode.24, @object
	.size	choceVbrMode.24, 32
choceVbrMode.24:
	.string	"(old)"
	.zero	10
	.string	"(new"
	.zero	11
	.type	rec_lbc_mode.23, @object
	.size	rec_lbc_mode.23, 144
rec_lbc_mode.23:
	.string	"Default"
	.string	"LBC1.5X"
	.string	"LBC2.0X"
	.string	"LBC2.5X"
	.string	"NoLossy"
	.string	"LBC1.0X"
	.string	"LBC1.1x"
	.string	"LBC1.2x"
	.string	"LBC1.3x"
	.string	"LBC1.4x"
	.string	"LBC1.6x"
	.string	"LBC1.7x"
	.string	"LBC1.8x"
	.string	"LBC1.9x"
	.string	"LBC2.1x"
	.string	"LBC2.2x"
	.string	"LBC2.3x"
	.string	"LBC2.4x"
	.type	super_frm_priority.20, @object
	.size	super_frm_priority.20, 60
super_frm_priority.20:
	.string	"Balance"
	.zero	12
	.string	"BitRateFirst"
	.zero	7
	.string	"FrameBitFirst"
	.zero	6
	.type	super_frm_mode.21, @object
	.size	super_frm_mode.21, 24
super_frm_mode.21:
	.string	"None"
	.zero	3
	.string	"Discard"
	.string	"Rencode"
	.type	moveStatus.18, @object
	.size	moveStatus.18, 80
moveStatus.18:
	.string	"Static"
	.zero	9
	.string	"Little"
	.zero	9
	.string	"Middle"
	.zero	9
	.string	"Large"
	.zero	10
	.string	"Camera"
	.zero	9
	.type	sceneStatus.19, @object
	.size	sceneStatus.19, 64
sceneStatus.19:
	.string	"Simple"
	.zero	9
	.string	"Normal"
	.zero	9
	.string	"Middle"
	.zero	9
	.string	"Complex"
	.zero	8
	.type	ReverseParaTuningEn.16, @object
	.size	ReverseParaTuningEn.16, 20
ReverseParaTuningEn.16:
	.string	"Close"
	.zero	4
	.string	"Open"
	.zero	5
	.type	ParaUseMode.17, @object
	.size	ParaUseMode.17, 60
ParaUseMode.17:
	.string	"Close"
	.zero	14
	.string	"Define"
	.zero	13
	.string	"Adaptive"
	.zero	11
	.type	stitchMode.15, @object
	.size	stitchMode.15, 30
stitchMode.15:
	.string	"Close"
	.zero	4
	.string	"U-D"
	.zero	6
	.string	"L-R"
	.zero	6
	.zero	2
	.type	splitMode.14, @object
	.size	splitMode.14, 80
splitMode.14:
	.string	"default"
	.zero	12
	.string	"define"
	.zero	13
	.string	"adaptPQ"
	.zero	12
	.string	"adapBalance"
	.zero	8
	.type	clp_mode.13, @object
	.size	clp_mode.13, 60
clp_mode.13:
	.string	"Soft"
	.zero	15
	.string	"Hard"
	.zero	15
	.string	"Close"
	.zero	14
	.type	RtCalcMode.12, @object
	.size	RtCalcMode.12, 48
RtCalcMode.12:
	.string	"period"
	.zero	9
	.string	"window"
	.zero	9
	.string	"second"
	.zero	9
	.type	adapQpMode.11, @object
	.size	adapQpMode.11, 80
adapQpMode.11:
	.string	"default"
	.zero	12
	.string	"define"
	.zero	13
	.string	"adapt"
	.zero	14
	.string	"adaptFollowSq"
	.zero	6
	.type	pqStyle.10, @object
	.size	pqStyle.10, 64
pqStyle.10:
	.string	"close"
	.zero	10
	.string	"clean"
	.zero	10
	.string	"normal"
	.zero	9
	.string	"tex"
	.zero	12
	.type	noiseMode.9, @object
	.size	noiseMode.9, 80
noiseMode.9:
	.string	"Low"
	.zero	12
	.string	"Middle-low"
	.zero	5
	.string	"Middle"
	.zero	9
	.string	"Middle-high"
	.zero	4
	.string	"High"
	.zero	11
	.type	video_encoder_h265, @object
	.size	video_encoder_h265, 80
video_encoder_h265:
	.word	.LC405
	.word	H265EncOpen
	.word	H265Init
	.word	H265UnInit
	.word	H265EncClose
	.word	H265EncEncode
	.word	H265GetParameter
	.word	H265SetParameter
	.word	H265ValidBitStreamFrameNum
	.word	H265GetOneBitstream
	.word	H265FreeOneBitstream
	.word	H265ResetBitStreamFrame
	.word	H265GetBitStreamUnReturnNumVer
	.word	H265GetBitStreamUnReadNumVer
	.word	H265SetCallback
	.word	H265GetVcs
	.word	H265SetFbm
	.word	H265RequestHwStaticBuf
	.word	H265ReturnHwStaticBuf
	.zero	4
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.60, @object
	.size	__FUNCTION__.60, 29
__FUNCTION__.60:
	.string	"h265CheckDynamicSettingParam"
	.zero	3
	.type	__FUNCTION__.59, @object
	.size	__FUNCTION__.59, 24
__FUNCTION__.59:
	.string	"h265_change_ol_fps_info"
	.type	__FUNCTION__.47, @object
	.size	__FUNCTION__.47, 16
__FUNCTION__.47:
	.string	"VbrCtxParamInit"
	.type	__FUNCTION__.39, @object
	.size	__FUNCTION__.39, 41
__FUNCTION__.39:
	.string	"h265AdapCallback_checkBitstreamBufIsFull"
	.zero	3
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 12
__FUNCTION__.6:
	.string	"h265InitGop"
	.type	__FUNCTION__.42, @object
	.size	__FUNCTION__.42, 34
__FUNCTION__.42:
	.string	"h265AdapCallback_writeSliceHeader"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 17
__FUNCTION__.3:
	.string	"H265GetParameter"
	.zero	3
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 20
__FUNCTION__.4:
	.string	"H265GetOneBitstream"
.LC9:
	.word	1057803469
	.word	1055286886
	.word	1052266988
	.word	1050253722
	.word	1045220557
	.word	1038174126
	.word	1036831949
	.word	0
	.word	1057803469
	.word	1055286886
	.word	1050924810
	.word	1045220557
	.word	1042536202
	.word	1039516303
	.word	1036831949
	.word	0
.LC10:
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
	.word	1073741824
	.word	1077936128
	.word	1082130432
	.word	1084227584
	.word	0
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 17
__FUNCTION__.1:
	.string	"h265SetH265Param"
	.zero	3
.LC63:
	.string	""
	.string	""
	.string	"\b\f\022\032$0\377\377\377\377"
	.ascii	"\004\006\n\f\020\030\377\377\377\377\377"
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 17
__FUNCTION__.2:
	.string	"H265SetParameter"
	.zero	3
	.type	gfSuperFrameIRatio, @object
	.size	gfSuperFrameIRatio, 80
gfSuperFrameIRatio:
	.word	1063675494
	.word	1063675494
	.word	1060320051
	.word	1058642330
	.word	1063675494
	.word	1061997773
	.word	1057803469
	.word	1055286886
	.word	1061997773
	.word	1060320051
	.word	1057803469
	.word	1055286886
	.word	1061997773
	.word	1058642330
	.word	1056964608
	.word	1053609165
	.word	1061997773
	.word	1056964608
	.word	1053609165
	.word	1050253722
	.type	gfSuperFrameP2IRatio, @object
	.size	gfSuperFrameP2IRatio, 80
gfSuperFrameP2IRatio:
	.word	1058642330
	.word	1053609165
	.word	1052602532
	.word	1052602532
	.word	1058642330
	.word	1052938076
	.word	1051931443
	.word	1051931443
	.word	1056964608
	.word	1051931443
	.word	1051595899
	.word	1051595899
	.word	1056964608
	.word	1051931443
	.word	1050924810
	.word	1050924810
	.word	1056964608
	.word	1051595899
	.word	1050253722
	.word	1050253722
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 20
__FUNCTION__.0:
	.string	"h265InitProductInfo"
.LC2:
	.word	-2
	.word	-4
	.word	-2
	.word	-4
	.word	-2
	.word	-4
.LC3:
	.word	-1
	.word	-2
	.word	-1
	.word	-2
	.word	-1
	.word	-2
	.type	__FUNCTION__.48, @object
	.size	__FUNCTION__.48, 12
__FUNCTION__.48:
	.string	"H265EncOpen"
	.type	__FUNCTION__.46, @object
	.size	__FUNCTION__.46, 19
__FUNCTION__.46:
	.string	"getH265InterEncApi"
	.zero	1
.LC187:
	.string	"\007\007\006\005\004\003\002\001"
	.ascii	"\001\002\003\004\005\006\007\007"
	.zero	3
	.type	__FUNCTION__.44, @object
	.size	__FUNCTION__.44, 20
__FUNCTION__.44:
	.string	"h265InsertNullFrame"
	.type	__FUNCTION__.41, @object
	.size	__FUNCTION__.41, 15
__FUNCTION__.41:
	.string	"h265SetFlmFlag"
	.zero	1
	.type	__FUNCTION__.40, @object
	.size	__FUNCTION__.40, 15
__FUNCTION__.40:
	.string	"updateTmvpFunc"
	.zero	1
	.type	__FUNCTION__.43, @object
	.size	__FUNCTION__.43, 21
__FUNCTION__.43:
	.string	"h265InsertPSkipFrame"
	.zero	3
	.type	__FUNCTION__.45, @object
	.size	__FUNCTION__.45, 9
__FUNCTION__.45:
	.string	"H265Init"
	.zero	3
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 20
__FUNCTION__.7:
	.string	"h265CheckCapability"
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 19
__FUNCTION__.5:
	.string	"h265InitHeaderInfo"
	.zero	1
	.type	__FUNCTION__.65, @object
	.size	__FUNCTION__.65, 21
__FUNCTION__.65:
	.string	"H265SmartQpLimitDown"
	.zero	3
	.type	__FUNCTION__.64, @object
	.size	__FUNCTION__.64, 21
__FUNCTION__.64:
	.string	"h265SwitchSuperFrame"
	.zero	3
	.type	__FUNCTION__.37, @object
	.size	__FUNCTION__.37, 24
__FUNCTION__.37:
	.string	"h265updateBitstreamData"
	.type	__FUNCTION__.36, @object
	.size	__FUNCTION__.36, 19
__FUNCTION__.36:
	.string	"h265SavePSkipFrame"
	.zero	1
.LC0:
	.word	1051931443
	.word	1049582633
	.word	1045220557
	.word	1045220557
	.word	1045220557
	.type	__FUNCTION__.63, @object
	.size	__FUNCTION__.63, 19
__FUNCTION__.63:
	.string	"h265_rencode_frame"
	.zero	1
	.type	__FUNCTION__.62, @object
	.size	__FUNCTION__.62, 27
__FUNCTION__.62:
	.string	"h265FrameMoveStatusAnalyse"
	.zero	1
	.type	__FUNCTION__.38, @object
	.size	__FUNCTION__.38, 28
__FUNCTION__.38:
	.string	"h265AdapCallback_encodeDone"
.LC8:
	.string	"Offset"
	.zero	1
	.string	"ABS"
	.zero	4
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 23
__FUNCTION__.22:
	.string	"h265UpdateProcInfoBase"
	.zero	1
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 26
__FUNCTION__.8:
	.string	"h265UpdateProcInfoAdvance"
	.zero	2
	.type	__FUNCTION__.35, @object
	.size	__FUNCTION__.35, 19
__FUNCTION__.35:
	.string	"h265UpdateProcInfo"
	.zero	1
	.type	__FUNCTION__.61, @object
	.size	__FUNCTION__.61, 24
__FUNCTION__.61:
	.string	"h265ComputeEncoderParam"
	.type	__FUNCTION__.58, @object
	.size	__FUNCTION__.58, 31
__FUNCTION__.58:
	.string	"h265ChangeBaseParamDepandOnLbc"
	.zero	1
	.type	__FUNCTION__.57, @object
	.size	__FUNCTION__.57, 27
__FUNCTION__.57:
	.string	"h265EncCtxTransferBaseInfo"
	.zero	1
	.type	__FUNCTION__.56, @object
	.size	__FUNCTION__.56, 25
__FUNCTION__.56:
	.string	"h265EncCtxTransferRcInfo"
	.zero	3
	.type	__FUNCTION__.55, @object
	.size	__FUNCTION__.55, 21
__FUNCTION__.55:
	.string	"h265ConfigRcOutParam"
	.zero	3
	.type	__FUNCTION__.54, @object
	.size	__FUNCTION__.54, 18
__FUNCTION__.54:
	.string	"h265ConfigInParam"
	.zero	2
	.type	__FUNCTION__.53, @object
	.size	__FUNCTION__.53, 22
__FUNCTION__.53:
	.string	"h265DynamicSplitParam"
	.zero	2
.LC4:
	.word	6
	.word	12
	.word	9
	.word	19
	.word	15
	.word	32
	.word	9
	.word	13
	.word	10
	.word	21
	.word	15
	.word	35
.LC5:
	.word	14
	.word	17
	.word	14
	.word	24
	.word	20
	.word	37
	.word	14
	.word	18
	.word	15
	.word	26
	.word	20
	.word	40
.LC6:
	.word	-3
	.word	-4
	.word	-3
	.word	-4
	.word	-3
	.word	-4
	.type	__FUNCTION__.52, @object
	.size	__FUNCTION__.52, 20
__FUNCTION__.52:
	.string	"h265AdaptSplitParam"
	.type	__FUNCTION__.51, @object
	.size	__FUNCTION__.51, 28
__FUNCTION__.51:
	.string	"h265AdaptiveClassifyDeltaQp"
	.type	__FUNCTION__.50, @object
	.size	__FUNCTION__.50, 25
__FUNCTION__.50:
	.string	"h265DynamicSmartEncParam"
	.zero	3
	.type	__FUNCTION__.49, @object
	.size	__FUNCTION__.49, 36
__FUNCTION__.49:
	.string	"h265UpdateSmartEncParamByInsBitRate"
	.globl	__gedf2
	.globl	__gesf2
	.globl	__ledf2
	.globl	__gtdf2
	.globl	__moddi3
	.globl	__addsf3
	.globl	__subsf3
	.globl	__fixunsdfsi
	.globl	__fixdfsi
	.globl	__floatunsidf
	.globl	__ltdf2
	.globl	__divdf3
	.globl	__floatsidf
	.globl	__floatdidf
	.globl	__divdi3
	.globl	__gtsf2
	.globl	__ltsf2
	.globl	__truncdfsf2
	.globl	__adddf3
	.globl	__muldf3
	.globl	__subdf3
	.globl	__extendsfdf2
	.globl	__fixunssfsi
	.globl	__divsf3
	.globl	__floatsisf
	.globl	__floatunsisf
	.globl	__fixsfsi
	.globl	__mulsf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
