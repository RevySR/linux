	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC1:
	.string	"cdc"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: p_fps_info->target_fps %d > p_fps_info->src_fps %d\n"
	.text
	.align	1
	.type	get_increment, @function
get_increment:
	lw	a3,24(a0)
	lw	a1,28(a0)
	lw	a5,8(a0)
	addi	a2,a3,1
	mv	a4,a0
	sltu	a3,a2,a3
	lw	a0,12(a0)
	add	a3,a3,a1
	sw	a2,24(a4)
	sw	a3,28(a4)
	bge	a5,a0,.L2
	rem	a3,a0,a5
	lw	a2,16(a4)
	add	a3,a3,a2
	div	a0,a0,a5
	bgt	a5,a3,.L12
	sub	a3,a3,a5
	sw	a3,16(a4)
	addi	a0,a0,1
	ret
.L2:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L13
	li	a0,0
	ret
.L12:
	sw	a3,16(a4)
	ret
.L13:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	mv	a6,a0
	li	a4,1921
	lla	a3,.LANCHOR0
	lla	a2,.LC1
	lla	a0,.LC2
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	get_increment, .-get_increment
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC4:
	.string	"bSC_en %d"
	.align	2
.LC5:
	.string	"\n"
	.align	2
.LC6:
	.string	"input_width %d input_height %d gdc output_width %d output_height %d"
	.text
	.align	1
	.type	GDC_InitPara, @function
GDC_InitPara:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	mv	s1,a0
	call	GDC_Config
	lw	a5,176(s1)
	beq	a5,zero,.L21
.L15:
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s3)
	li	s2,2
	bleu	a5,s2,.L22
.L14:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L21:
	mv	a0,s1
	call	GDC_AllocMemory
	j	.L15
.L22:
	sw	s4,8(sp)
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,270
	lla	a3,.LANCHOR0+16
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a1,1516(s1)
	lla	a0,.LC4
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s3)
	bleu	a5,s2,.L23
	lw	s4,8(sp)
	j	.L14
.L23:
	lw	a1,8(s4)
	li	a4,271
	lla	a3,.LANCHOR0+16
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a4,1492(s1)
	lw	a3,1488(s1)
	lw	a2,1484(s1)
	lw	a1,1480(s1)
	lla	a0,.LC6
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s4,8(sp)
	j	.L14
	.size	GDC_InitPara, .-GDC_InitPara
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: \033[40;31merror shareBufNum[%d] != 2\033[0m\n"
	.align	2
.LC8:
	.string	"had update"
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: \033[40;31merror: more than 2 validCsiFrameAddr: 0x%x \033[0m\n"
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: \033[40;31mvalidCsiFrameAddr[%d] = 0x%x\033[0m\n"
	.text
	.align	1
	.type	updateOnlineValidCsiFrameAddr, @function
updateOnlineValidCsiFrameAddr:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a4,576(a0)
	li	a3,2
	beq	a4,a3,.L25
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a3,a5,.L42
.L24:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L25:
	sw	s1,20(sp)
	lw	a4,588(a0)
	mv	s1,a0
	mv	a5,a1
	beq	a1,a4,.L28
	lw	a3,592(a0)
	beq	a1,a3,.L28
	beq	a4,zero,.L43
	beq	a3,zero,.L31
	sw	s2,16(sp)
	sw	s3,12(sp)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	s2,6
	bleu	a4,s2,.L44
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L31:
	sw	a1,592(s1)
	li	a4,1
	sw	a4,596(a0)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L28:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L45
	lw	s1,20(sp)
	j	.L24
.L43:
	sw	a1,588(s1)
	lw	s1,20(sp)
	j	.L24
.L42:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lla	a3,.LANCHOR0+32
	mv	a5,a4
	lla	a2,.LC1
	li	a4,1931
	lla	a0,.LC7
	call	_printk
	j	.L24
.L44:
	sw	s4,8(sp)
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,24(s4)
	li	a4,1953
	lla	a3,.LANCHOR0+32
	lla	a2,.LC1
	lla	a0,.LC9
	call	_printk
	lw	a5,0(s3)
	bleu	a5,s2,.L46
.L40:
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	j	.L24
.L45:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1937
	lla	a3,.LANCHOR0+32
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s1,20(sp)
	j	.L24
.L46:
	lw	a6,588(s1)
	lw	a1,24(s4)
	li	a5,0
	li	a4,1955
	lla	a3,.LANCHOR0+32
	lla	a2,.LC1
	lla	a0,.LC10
	call	_printk
	lw	a5,0(s3)
	bgtu	a5,s2,.L40
	lw	a6,592(s1)
	lw	a1,24(s4)
	li	a5,1
	li	a4,1955
	lla	a3,.LANCHOR0+32
	lla	a2,.LC1
	lla	a0,.LC10
	call	_printk
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	j	.L24
	.size	updateOnlineValidCsiFrameAddr, .-updateOnlineValidCsiFrameAddr
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: \033[40;31misp->gdcTopBuffer[i] calloc failed!\033[0m\n"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: \033[40;31misp->gdcTopBuffer[i] is NULL\033[0m\n"
	.text
	.align	1
	.globl	IspSetGdcConfig
	.type	IspSetGdcConfig, @function
IspSetGdcConfig:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	addi	s0,sp,48
	lw	a5,1580(a0)
	mv	s1,a0
	mv	s3,a1
	mv	s2,a2
	beq	a5,zero,.L83
.L48:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1464(a5)
	beq	a5,zero,.L52
	li	s4,4096
	addi	s4,s4,-1448
	sw	s6,16(sp)
	add	s4,s1,s4
	li	s5,0
	li	s6,3
.L53:
	lw	a5,0(s4)
	beq	a5,zero,.L84
.L50:
	addi	s5,s5,1
	addi	s4,s4,4
	bne	s5,s6,.L53
	lw	s6,16(sp)
.L52:
	li	a5,1
	sw	a5,740(s3)
	lw	a4,1580(s1)
	lw	a3,120(s1)
	li	a5,4096
	add	a4,a4,a5
	sw	a3,-1128(a4)
	lw	a4,1580(s1)
	lw	a2,124(s1)
	add	a3,s1,a5
	add	a4,a4,a5
	sw	a2,-1136(a4)
	lw	a4,1580(s1)
	lw	a2,128(s1)
	add	a5,a4,a5
	sw	a2,-1132(a5)
	lw	a5,-1464(a3)
	bne	a5,zero,.L54
	sw	zero,512(s2)
	sw	zero,516(s2)
	sw	zero,520(s2)
	lw	a5,104(s3)
	li	a4,2
	sw	a5,524(s2)
	lw	a5,108(s3)
	sw	a5,528(s2)
	lw	a5,120(s3)
	sw	a5,532(s2)
	lw	a5,124(s3)
	sw	zero,540(s2)
	sw	a5,536(s2)
	lw	a5,228(s3)
	sw	a5,544(s2)
	lw	a5,316(s3)
	sw	a5,548(s2)
	lw	a5,0(s3)
	addi	a5,a5,-19
	seqz	a5,a5
	sw	a5,552(s2)
	lw	a5,240(s3)
	sw	a5,564(s2)
	lw	a5,248(s3)
	sw	a5,568(s2)
	lw	a5,252(s3)
	sw	a5,572(s2)
	lw	a5,256(s3)
	sw	a5,576(s2)
	lw	a5,260(s3)
	sw	a4,588(s2)
	sw	a5,580(s2)
.L54:
	lw	a4,592(s2)
	li	a5,7
	bne	a4,a5,.L55
	lw	a4,532(s2)
	lw	a5,536(s2)
	sw	a4,1292(s2)
	sw	a5,1296(s2)
.L55:
	lw	a5,728(s3)
	bne	a5,zero,.L56
	lw	a5,308(s3)
	beq	a5,zero,.L57
	li	a5,1
	sw	a5,1340(s2)
.L58:
	li	s3,4096
	add	s3,s1,s3
	lw	a1,-1372(s3)
	lw	a0,1580(s1)
	call	GDC_InitPara
	lw	a5,-1372(s3)
	beq	a5,zero,.L60
	sw	zero,-1372(s3)
.L60:
	li	s3,4096
	add	s3,s1,s3
	lw	a5,-1464(s3)
	beq	a5,zero,.L64
	li	a5,4096
	addi	a5,a5,-1448
	add	s1,s1,a5
	li	s4,0
	li	s5,3
.L65:
	lw	a5,0(s1)
	li	a2,1372
	mv	a1,s2
	addi	a0,a5,956
	beq	a5,zero,.L62
	call	memcpy
	lw	a1,-1372(s3)
	lw	a0,0(s1)
	call	GDC_InitPara
	lw	a5,-1372(s3)
	beq	a5,zero,.L63
	sw	zero,-1372(s3)
.L63:
	addi	s4,s4,1
	addi	s1,s1,4
	bne	s4,s5,.L65
.L64:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	li	a0,0
	addi	sp,sp,48
	jr	ra
.L56:
	li	a4,3
	bne	a5,a4,.L58
	lw	a4,308(s3)
	bne	a4,zero,.L82
	li	a5,2
.L82:
	sw	a5,1340(s2)
	j	.L58
.L57:
	sw	zero,1340(s2)
	j	.L58
.L84:
	lw	a0,kmalloc_caches+52
	li	a2,8192
	li	a1,4096
	addi	a2,a2,-1964
	addi	a1,a1,-576
	sw	s7,12(sp)
	call	kmalloc_trace
	li	s7,4096
	sw	a0,0(s4)
	add	a5,a0,s7
	beq	a0,zero,.L85
	lw	a2,120(s1)
	lw	a3,124(s1)
	lw	a4,128(s1)
	sw	a2,-1128(a5)
	sw	a3,-1136(a5)
	sw	a4,-1132(a5)
	lw	s7,12(sp)
	j	.L50
.L83:
	lw	a0,kmalloc_caches+52
	li	a2,8192
	li	a1,4096
	addi	a2,a2,-1964
	addi	a1,a1,-576
	call	kmalloc_trace
	sw	a0,1580(s1)
	j	.L48
.L62:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L64
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,371
	mv	a5,s4
	lla	a3,.LANCHOR0+64
	lla	a2,.LC1
	lla	a0,.LC12
	call	_printk
	j	.L64
.L85:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L86
	lw	s6,16(sp)
	lw	s7,12(sp)
	j	.L52
.L86:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,289
	mv	a5,s5
	lla	a3,.LANCHOR0+64
	lla	a2,.LC1
	lla	a0,.LC11
	call	_printk
	lw	s6,16(sp)
	lw	s7,12(sp)
	j	.L52
	.size	IspSetGdcConfig, .-IspSetGdcConfig
	.section	.rodata.str1.4
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: isp->bEnableEis %d\n"
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: \033[40;31meisCtx malloc failed!\033[0m\n"
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: \033[40;31mcfgInput malloc failed!\033[0m\n"
	.align	2
.LC16:
	.string	"EIS_Init ret = %d  license_file = %s"
	.text
	.align	1
	.globl	IspSetEisParam
	.type	IspSetEisParam, @function
IspSetEisParam:
	addi	sp,sp,-144
	sw	s0,136(sp)
	sw	s1,132(sp)
	sw	s2,128(sp)
	sw	ra,140(sp)
	sw	s3,124(sp)
	sw	s4,120(sp)
	addi	s0,sp,144
	lw	a5,0(a2)
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	li	a4,1
	mv	s1,a2
	mv	s2,a0
	bne	a5,a4,.L88
	li	a4,4096
	add	a4,a0,a4
	sw	a5,-1464(a4)
.L88:
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L104
.L89:
	li	s3,4096
	add	s3,s2,s3
	lw	a5,-1468(s3)
	beq	a5,zero,.L105
.L90:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L106
	lw	ra,140(sp)
	lw	s0,136(sp)
	lw	s1,132(sp)
	lw	s2,128(sp)
	lw	s3,124(sp)
	lw	s4,120(sp)
	li	a0,0
	addi	sp,sp,144
	jr	ra
.L105:
	lw	a5,-1464(s3)
	beq	a5,zero,.L90
	sw	s5,116(sp)
	lla	s5,kmalloc_caches
	lw	a0,16(s5)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,16
	call	kmalloc_trace
	sw	a0,-1468(s3)
	beq	a0,zero,.L107
.L91:
	lw	a3,260(s1)
	lw	a4,264(s1)
	lw	a5,268(s1)
	lw	t4,276(s1)
	lw	t3,280(s1)
	lw	t1,284(s1)
	lw	a7,288(s1)
	lw	a6,292(s1)
	lw	a0,296(s1)
	lw	a1,300(s1)
	lw	a2,308(s1)
	lw	t5,0(s1)
	lw	t6,272(s1)
	sw	a3,-140(s0)
	sw	a4,-136(s0)
	lw	a3,304(s1)
	lw	a4,312(s1)
	sw	a5,-132(s0)
	lw	a5,316(s1)
	sw	t4,-124(s0)
	sw	t3,-120(s0)
	sw	t1,-116(s0)
	sw	a7,-112(s0)
	sw	a6,-108(s0)
	sw	a0,-104(s0)
	sw	a1,-100(s0)
	sw	a2,-92(s0)
	sw	a3,-96(s0)
	sw	a4,-88(s0)
	sw	t5,-144(s0)
	sw	t6,-128(s0)
	sw	a5,-84(s0)
	lw	a5,320(s1)
	li	s3,4096
	lw	t4,324(s1)
	lw	t3,328(s1)
	lw	t1,332(s1)
	lw	a7,336(s1)
	lw	a6,340(s1)
	lw	a0,344(s1)
	lw	a1,348(s1)
	lw	a2,352(s1)
	lw	a3,356(s1)
	lw	a4,360(s1)
	add	s3,s2,s3
	sw	a5,-80(s0)
	lw	a5,-1460(s3)
	sw	t4,-76(s0)
	sw	t3,-72(s0)
	sw	t1,-68(s0)
	sw	a7,-64(s0)
	sw	a6,-60(s0)
	sw	a0,-56(s0)
	sw	a1,-52(s0)
	sw	a2,-48(s0)
	sw	a3,-44(s0)
	sw	a4,-40(s0)
	beq	a5,zero,.L108
.L92:
	li	a5,1
	beq	t5,a5,.L109
.L103:
	lw	s5,116(sp)
	j	.L90
.L109:
	li	a5,4096
	add	s2,s2,a5
	lw	a0,-1468(s2)
	li	a2,16
	addi	a1,s0,-144
	call	EIS_Init
	lw	a4,0(s4)
	li	a5,2
	mv	s2,a0
	bgtu	a4,a5,.L103
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,446
	lla	a3,.LANCHOR0+80
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	addi	a2,s1,364
	mv	a1,s2
	lla	a0,.LC16
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s5,116(sp)
	j	.L90
.L108:
	lw	a0,36(s5)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,492
	call	kmalloc_trace
	sw	a0,-1460(s3)
	beq	a0,zero,.L110
.L93:
	addi	a1,s1,4
	addi	a0,a0,4
	call	strcpy
	li	a5,4096
	add	a5,s2,a5
	lw	a0,-1460(a5)
	addi	a1,s1,132
	addi	a0,a0,132
	call	strcpy
	lw	t5,-144(s0)
	j	.L92
.L106:
	sw	s5,116(sp)
	call	__stack_chk_fail
.L107:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L91
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,425
	lla	a3,.LANCHOR0+80
	lla	a2,.LC1
	lla	a0,.LC14
	call	_printk
	j	.L91
.L110:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L93
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,434
	lla	a3,.LANCHOR0+80
	lla	a2,.LC1
	lla	a0,.LC15
	call	_printk
	lw	a0,-1460(s3)
	j	.L93
.L104:
	li	a5,4096
	add	a5,s2,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a5,-1464(a5)
	li	a4,421
	lla	a3,.LANCHOR0+80
	lla	a2,.LC1
	lla	a0,.LC13
	call	_printk
	j	.L89
	.size	IspSetEisParam, .-IspSetEisParam
	.section	.rodata.str1.4
	.align	2
.LC17:
	.string	"BoxBuf"
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: \033[40;31mBoxBuf palloc failed!\n\033[0m\n"
	.align	2
.LC19:
	.string	"%d w %d h %d x %d y %d color_id %d line_width %d"
	.align	2
.LC20:
	.string	"%d yuv[%d %d %d]"
	.text
	.align	1
	.globl	init_bounding_box_mem
	.type	init_bounding_box_mem, @function
init_bounding_box_mem:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s4,72(sp)
	sw	ra,92(sp)
	sw	s5,68(sp)
	addi	s0,sp,96
	li	s1,4096
	add	s1,a0,s1
	lw	t3,120(a0)
	lw	a4,124(a0)
	lw	a5,128(a0)
	lw	s5,-1512(s1)
	lw	a3, 736(tp)
	sw	a3, -68(s0)
	li	a3, 0
	sw	t3,-80(s0)
	sw	a4,-76(s0)
	sw	a5,-72(s0)
	mv	t1,a0
	mv	s4,a1
	beq	s5,zero,.L127
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
.L112:
	li	s11,-1048576
	li	s10,1073741824
	li	s7,4096
	li	s9,-1073479680
	li	s8,-262144
	addi	s11,s11,511
	addi	s10,s10,-1
	addi	s7,s7,-1
	addi	s9,s9,-1
	addi	s8,s8,63
	mv	s1,s5
	addi	s2,s4,8
	li	s3,0
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	j	.L119
.L130:
	lw	a3,0(s2)
	lw	a5,0(s1)
	lw	a4,4(s1)
	srli	a3,a3,1
	addi	a3,a3,-1
	andi	a3,a3,3
	andi	a5,a5,-4
	or	a5,a5,a3
	sw	a5,0(s1)
	lw	a2,0(s2)
	lw	a3,20(s2)
	and	a4,a4,s11
	and	a5,a5,s10
	sub	a3,a3,a2
	srli	a3,a3,1
	andi	a3,a3,2047
	slli	a3,a3,9
	or	a4,a4,a3
	sw	a4,4(s1)
	lw	a2,0(s2)
	lw	a3,16(s2)
	andi	a4,a4,-512
	sub	a3,a3,a2
	srli	a2,a3,1
	srli	a3,a3,3
	slli	a2,a2,30
	andi	a3,a3,511
	or	a5,a5,a2
	or	a4,a4,a3
	sw	a5,0(s1)
	sw	a4,4(s1)
	lw	a4,12(s2)
	and	a5,a5,s9
	srli	a4,a4,1
	and	a4,a4,s7
	slli	a4,a4,18
	or	a5,a5,a4
	sw	a5,0(s1)
	lw	a4,8(s2)
	and	a5,a5,s8
	srli	a4,a4,1
	and	a4,a4,s7
	slli	a4,a4,6
	or	a5,a5,a4
	sw	a5,0(s1)
	lw	a4,4(s2)
	andi	a4,a4,15
.L117:
	lw	a5,0(s1)
	slli	a4,a4,2
	li	a3,2
	andi	a5,a5,-61
	or	a5,a5,a4
	sw	a5,0(s1)
	lw	a5,0(s6)
	bleu	a5,a3,.L128
.L118:
	addi	s3,s3,1
	li	a5,32
	addi	s1,s1,8
	addi	s2,s2,24
	beq	s3,a5,.L129
.L119:
	lw	a5,4(s4)
	bgtu	a5,s3,.L130
	lw	a4,0(s1)
	lw	a5,4(s1)
	li	a3,-1048576
	andi	a4,a4,60
	and	a5,a5,a3
	sw	a4,0(s1)
	sw	a5,4(s1)
	li	a4,0
	j	.L117
.L129:
	addi	s4,s4,776
	addi	s5,s5,256
	li	s1,0
	li	s3,2
	li	s2,15
.L121:
	lw	a5,0(s4)
	sb	a5,0(s5)
	lw	a5,4(s4)
	sb	a5,1(s5)
	lw	a5,8(s4)
	sb	a5,2(s5)
	lw	a5,0(s6)
	bleu	a5,s3,.L131
.L120:
	addi	s1,s1,1
	addi	s4,s4,12
	addi	s5,s5,4
	bne	s1,s2,.L121
	li	a5,4096
	add	t1,t1,a5
	lw	a2,-1524(t1)
	lw	a1,-1512(t1)
	mv	a0,t3
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	lw	s11,44(sp)
	li	a0,0
.L111:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L132
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	addi	sp,sp,96
	jr	ra
.L127:
	addi	a0,a0,1584
	addi	a0,a0,980
	lla	a7,.LC17
	li	a6,8
	li	a5,0
	li	a4,0
	li	a2,384
	addi	a1,s0,-80
	sw	t3,-88(s0)
	sw	t1,-84(s0)
	call	PallocOneIonBuf
	bne	a0,zero,.L113
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	lw	s5,-1512(s1)
	lw	t1,-84(s0)
	lw	t3,-88(s0)
	j	.L112
.L113:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L133
	li	a0,-1
	j	.L111
.L132:
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	call	__stack_chk_fail
.L128:
	sw	t1,-88(s0)
	sw	t3,-84(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,494
	lla	a3,.LANCHOR0+96
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a7,0(s1)
	lw	a2,4(s1)
	li	a4,4096
	srli	a5,a7,6
	addi	a4,a4,-1
	and	a5,a5,a4
	andi	a3,a2,511
	srli	a0,a7,18
	srli	a1,a7,30
	srli	a6,a7,2
	slli	a5,a5,16
	slli	a3,a3,2
	srli	a2,a2,9
	and	a4,a0,a4
	or	a3,a3,a1
	srli	a5,a5,16
	andi	a2,a2,2047
	andi	a6,a6,15
	andi	a7,a7,3
	mv	a1,s3
	lla	a0,.LC19
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	t1,-88(s0)
	lw	t3,-84(s0)
	j	.L118
.L133:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,469
	lla	a3,.LANCHOR0+96
	lla	a2,.LC1
	lla	a0,.LC18
	call	_printk
	li	a0,-1
	j	.L111
.L131:
	sw	t1,-88(s0)
	sw	t3,-84(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,504
	lla	a3,.LANCHOR0+96
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lbu	a4,2(s5)
	lbu	a3,1(s5)
	lbu	a2,0(s5)
	mv	a1,s1
	lla	a0,.LC20
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	t1,-88(s0)
	lw	t3,-84(s0)
	j	.L120
	.size	init_bounding_box_mem, .-init_bounding_box_mem
	.align	1
	.globl	ThumbRatioToFactor
	.type	ThumbRatioToFactor, @function
ThumbRatioToFactor:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	addi	a0,a0,-2
	li	a5,6
	bgtu	a0,a5,.L136
	lw	ra,12(sp)
	lw	s0,8(sp)
	slli	a0,a0,2
	lla	a5,.LANCHOR0
	add	a5,a5,a0
	lw	a0,120(a5)
	addi	sp,sp,16
	jr	ra
.L136:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	ThumbRatioToFactor, .-ThumbRatioToFactor
	.align	1
	.globl	ThumbFactorToRatio
	.type	ThumbFactorToRatio, @function
ThumbFactorToRatio:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	addi	a0,a0,-1
	li	a5,2
	bgtu	a0,a5,.L140
	lw	ra,12(sp)
	lw	s0,8(sp)
	slli	a0,a0,2
	lla	a5,.LANCHOR0
	add	a5,a5,a0
	lw	a0,148(a5)
	addi	sp,sp,16
	jr	ra
.L140:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,1
	addi	sp,sp,16
	jr	ra
	.size	ThumbFactorToRatio, .-ThumbFactorToRatio
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC isp context error\033[0m\n"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: \033[40;31minit bounding_box_mutex failed\033[0m\n"
	.text
	.align	1
	.globl	IspCreate
	.type	IspCreate, @function
IspCreate:
	addi	sp,sp,-16
	li	a0,4096
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	addi	a0,a0,-1348
	call	vmalloc
	mv	s1,a0
	beq	a0,zero,.L150
	li	a2,4096
	addi	a2,a2,-1348
	li	a1,0
	sw	s2,0(sp)
	call	memset
	li	a5,-1
	li	s2,4096
	li	a0,4096
	sw	a5,572(s1)
	add	s2,s1,s2
	li	a5,1
	addi	a0,a0,-1556
	sw	a5,-1372(s2)
	add	a0,s1,a0
	call	kernel_mutex_init
	bne	a0,zero,.L151
.L145:
	li	a3,4096
	mv	a4,a3
	mv	a5,a4
	addi	a3,a3,-1416
	addi	a4,a4,-1400
	add	a5,s1,a5
	add	a3,s1,a3
	add	a4,s1,a4
	li	a2,3
	sw	a3,-1416(a5)
	sw	a3,-1412(a5)
	sw	zero,-1424(a5)
	sw	zero,-1408(a5)
	sw	zero,-1404(a5)
	sw	a2,-1420(a5)
	sw	a4,-1400(a5)
	sw	a4,-1396(a5)
	lw	s2,0(sp)
.L142:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L151:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L145
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,556
	lla	a3,.LANCHOR0+160
	lla	a2,.LC1
	lla	a0,.LC22
	call	_printk
	j	.L145
.L150:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L142
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,545
	lla	a3,.LANCHOR0+160
	lla	a2,.LC1
	lla	a0,.LC21
	call	_printk
	j	.L142
	.size	IspCreate, .-IspCreate
	.section	.rodata.str1.4
	.align	2
.LC23:
	.string	"free gdc palloc lut data."
	.align	2
.LC24:
	.string	"bsp/drivers/ve/cedar-ve/codecb/libcedarc/include/sc_interface.h"
	.text
	.align	1
	.globl	IspDestroy
	.type	IspDestroy, @function
IspDestroy:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	beq	a0,zero,.L152
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	lw	s2,120(a0)
	lw	s3,124(a0)
	lw	s4,128(a0)
	lw	a1,452(a0)
	sw	s2,-48(s0)
	sw	s3,-44(s0)
	sw	s4,-40(s0)
	mv	s1,a0
	beq	a1,zero,.L154
	mv	a3,s4
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
.L154:
	lw	a1,476(s1)
	beq	a1,zero,.L155
	mv	a3,s4
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
.L155:
	lw	s2,1580(s1)
	beq	s2,zero,.L156
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L207
.L157:
	lw	a0,176(s2)
	beq	a0,zero,.L158
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-1128(a5)
	lw	a1,-1136(a5)
	lw	a2,-1132(a5)
	beq	a4,zero,.L208
.L159:
	lw	a5,28(a4)
	jalr	a5
	sw	zero,176(s2)
.L158:
	lw	a0,188(s2)
	beq	a0,zero,.L160
	lw	a5,1580(s1)
	li	a4,4096
	add	a5,a5,a4
	lw	a4,-1128(a5)
	lw	a1,-1136(a5)
	lw	a2,-1132(a5)
	beq	a4,zero,.L209
.L161:
	lw	a5,28(a4)
	jalr	a5
	sw	zero,188(s2)
.L160:
	lw	a0,332(s2)
	beq	a0,zero,.L162
	lw	a5,1580(s1)
	li	a4,4096
	add	a5,a5,a4
	lw	a4,-1128(a5)
	lw	a1,-1136(a5)
	lw	a2,-1132(a5)
	beq	a4,zero,.L210
.L163:
	lw	a5,28(a4)
	jalr	a5
	sw	zero,332(s2)
.L162:
	li	s3,4096
	add	s3,s2,s3
	lw	a0,-1796(s3)
	beq	a0,zero,.L164
	call	kfree
	sw	zero,-1796(s3)
.L164:
	li	a5,4096
	add	s2,s2,a5
	lw	a0,-1792(s2)
	beq	a0,zero,.L165
	call	kfree
	sw	zero,-1792(s2)
.L165:
	lw	a0,1580(s1)
	beq	a0,zero,.L166
	call	kfree
.L166:
	sw	zero,1580(s1)
.L156:
	addi	a1,s0,-48
	addi	a0,s1,348
	call	PfreeOneIonBuf
	addi	a1,s0,-48
	addi	a0,s1,400
	call	PfreeOneIonBuf
	addi	a1,s0,-48
	addi	a0,s1,296
	call	PfreeOneIonBuf
	li	a0,4096
	addi	a0,a0,-1532
	addi	a1,s0,-48
	add	a0,s1,a0
	li	s2,4096
	call	PfreeOneIonBuf
	add	s2,s1,s2
	lw	a5,-1468(s2)
	beq	a5,zero,.L167
	li	a0,4096
	addi	a0,a0,-1468
	add	a0,s1,a0
	call	EIS_Release
	lw	a0,-1468(s2)
	beq	a0,zero,.L168
	call	kfree
.L168:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1468(a5)
.L167:
	mv	a0,s1
	call	vfree
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
.L152:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L211
	lw	ra,44(sp)
	lw	s0,40(sp)
	addi	sp,sp,48
	jr	ra
.L210:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L163
.L209:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L161
.L208:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L159
.L211:
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	call	__stack_chk_fail
.L207:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,587
	lla	a3,.LANCHOR0+172
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC23
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s2,1580(s1)
	j	.L157
	.size	IspDestroy, .-IspDestroy
	.align	1
	.globl	SetIspbeBaseAddress
	.type	SetIspbeBaseAddress, @function
SetIspbeBaseAddress:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	a1,8(a0)
	addi	sp,sp,16
	jr	ra
	.size	SetIspbeBaseAddress, .-SetIspbeBaseAddress
	.section	.rodata.str1.4
	.align	2
.LC26:
	.string	"hw crop bEnCrop %d %d %d %d %d"
	.align	2
.LC27:
	.string	"sw crop bEnCrop %d %d %d %d %d"
	.align	2
.LC28:
	.string	"regScalarCtrl->bits.outMbWidth 0x%x regScalarCtrl->bits.outMbHeight 0x%x outputWidth %d"
	.align	2
.LC29:
	.string	"%s: %s <%s:%u>: Please check if the format is correct.\n"
	.align	2
.LC30:
	.string	"%s: %s <%s:%u>: \033[40;31mLBC mode unsupport sw srop\033[0m\n"
	.align	2
.LC33:
	.string	"%s: %s <%s:%u>: get ValPrecropDstHeight failed, please check the input param\n"
	.align	2
.LC34:
	.string	"outHeightPreCrop %d addSrcHeight %d pIspinfo->outputHeight %d inputHeight %d cropHeight %d"
	.align	2
.LC35:
	.string	"tile_in_width %d tile_out_width %d tile_in_height %d tile_out_height %d"
	.align	2
.LC36:
	.string	"dri_in_width %d dri_out_width %d dri_in_height %d dri_out_height %d"
	.align	2
.LC37:
	.string	"srInputWidth %d srOutputWidth %d srInputHeight %d srOutputHeight %d"
	.align	2
.LC38:
	.string	"lutScalerRatioX 0x%x lutScalerRatioY 0x%x"
	.align	2
.LC44:
	.string	"%s: %s <%s:%u>: \033[40;31mp_gdcTop is null\033[0m\n"
	.align	2
.LC45:
	.string	"%s: %s <%s:%u>: \033[40;31meisCnt still 0 after %dms!!!!!\033[0m\n"
	.align	2
.LC46:
	.string	"%s: %s <%s:%u>: \033[40;31msemFilled unavailable after %dms!!!\033[0m\n"
	.align	2
.LC47:
	.string	"in isp isp->nGdcTopBufferIdxR = %d"
	.align	2
.LC48:
	.string	"gdcLutSize %d gdcLutOffsetSize %d gdcLutStride %d"
	.align	2
.LC49:
	.string	"inputWidth %d sw crop bEnCrop %d %d %d %d %d"
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: this colorFormat can't allocate the correct phyAddress of chroma\n"
	.align	2
.LC51:
	.string	"tmpPhyAddressY 0x%x tmpPhyAddressC0 0x%x tmpPhyAddressC1 0x%x"
	.align	2
.LC52:
	.string	"cropAddPhyAddressY %d cropAddPhyAddressC0 %d cropAddPhyAddressC1 %d"
	.align	2
.LC53:
	.string	"cropDstWth %d cropDstHgt %d outputWidth %d outputHeight %d"
	.align	2
.LC54:
	.string	"in w%u h%u, out w%u h%u, rotate %u"
	.align	2
.LC55:
	.string	"sr %u, in w%u h%u, out w%u h%u, RatioW %f, RatioH %f"
	.align	2
.LC56:
	.string	"crop %u, t%u,l%u,w%u,h%u"
	.align	2
.LC57:
	.string	"pIspinfo->bOverlay = %d, phy = %lx, %lx, %lx"
	.text
	.align	1
	.globl	SetIspRegister
	.type	SetIspRegister, @function
SetIspRegister:
	addi	sp,sp,-304
	sw	s0,296(sp)
	sw	s2,288(sp)
	sw	s3,284(sp)
	sw	s8,264(sp)
	sw	ra,300(sp)
	sw	s1,292(sp)
	sw	s4,280(sp)
	sw	s5,276(sp)
	sw	s6,272(sp)
	addi	s0,sp,304
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	lw	a4,248(a1)
	lw	a5,772(a1)
	lw	s1,4(a0)
	sw	a4,-236(s0)
	lw	a4,252(a1)
	mv	s3,a1
	mv	s8,a0
	sw	a4,-228(s0)
	lw	a4,256(a1)
	addi	s2,a0,12
	sw	a4,-248(s0)
	lw	a4,260(a1)
	sw	a4,-244(s0)
	lw	a4,264(a1)
	sw	a4,-276(s0)
	lw	a4,268(a1)
	sw	a4,-272(s0)
	lw	a4,284(a1)
	sw	a4,-256(s0)
	lw	a4,288(a1)
	sw	a4,-252(s0)
	lw	a4,292(a1)
	sw	a4,-240(s0)
	lw	a4,296(a1)
	sw	a4,-232(s0)
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a4)
	beq	a5,zero,.L215
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-1368(a5)
	beq	a5,zero,.L215
	li	a5,2
	bleu	a4,a5,.L391
	li	a5,0
	sw	zero,-188(s0)
.L217:
	sw	a5,232(s3)
	lw	a5,568(s8)
	mv	a0,s2
	li	a2,60
	sw	a5,-212(s0)
	lw	a5,200(s3)
	li	a1,0
	sw	a5,-196(s0)
	lw	a5,204(s3)
	sw	a5,-200(s0)
	lw	a5,208(s3)
	sw	a5,-204(s0)
	addi	a5,s8,488
	sw	a5,-208(s0)
	call	memset
	lw	a4,728(s3)
	li	a5,1
	beq	a4,a5,.L478
.L222:
	sw	zero,-180(s0)
.L227:
	lw	a5,12(s3)
	sw	a5,-168(s0)
	lw	a5,16(s3)
	sw	a5,-184(s0)
	j	.L228
.L215:
	lw	a3,240(s3)
	li	a5,2
	sw	a3,-180(s0)
	lw	a3,276(s3)
	sw	a3,-188(s0)
	bleu	a4,a5,.L216
.L218:
	lw	a5,-180(s0)
	beq	a5,zero,.L479
	li	s4,1
	sw	s4,232(s3)
	lw	a5,568(s8)
	mv	a0,s2
	li	a2,60
	sw	a5,-212(s0)
	lw	a5,200(s3)
	li	a1,0
	sw	a5,-196(s0)
	lw	a5,204(s3)
	sw	a5,-200(s0)
	lw	a5,208(s3)
	sw	a5,-204(s0)
	addi	a5,s8,488
	sw	a5,-208(s0)
	call	memset
	lw	a5,728(s3)
	beq	a5,s4,.L480
.L224:
	lw	a4,-180(s0)
	li	a5,1
	bne	a4,a5,.L227
	lw	a5,-248(s0)
	addi	a4,a5,7
	lw	a5,-244(s0)
	andi	a4,a4,-8
	sw	a4,-168(s0)
	addi	a5,a5,7
	andi	a5,a5,-8
	sw	a5,-184(s0)
.L228:
	lw	a5,-168(s0)
	lw	a4,-184(s0)
	lw	a3,12(s8)
	li	a2,134152192
	slli	a5,a5,13
	and	a5,a5,a2
	srli	a4,a4,3
	li	a2,-134152192
	andi	a4,a4,2047
	addi	a2,a2,-2048
	or	a5,a5,a4
	and	a4,a3,a2
	or	a5,a5,a4
	sw	a5,12(s8)
	lw	a4,20(s3)
	lw	a5,28(s8)
	li	a3,-134152192
	srli	a4,a4,3
	andi	a4,a4,2047
	andi	a5,a5,-2048
	or	a5,a5,a4
	sw	a5,28(s8)
	lw	a4,24(s3)
	addi	a3,a3,-1
	and	a5,a5,a3
	srli	a4,a4,3
	andi	a4,a4,2047
	lla	a3,CDC_GLOBAL_LOG_LEVEL
	slli	a4,a4,16
	lw	a3,0(a3)
	or	a5,a5,a4
	sw	a5,28(s8)
	li	a5,2
	bleu	a3,a5,.L481
.L229:
	lw	a5,20(s8)
	li	a4,-25165824
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,20(s8)
	lw	a4,0(s3)
	li	a3,19
	bgtu	a4,a3,.L230
	lla	a3,.L232
	slli	a4,a4,2
	add	a4,a4,a3
	lw	a4,0(a4)
	add	a4,a4,a3
	jr	a4
	.section	.rodata
	.align	2
	.align	2
.L232:
	.word	.L236-.L232
	.word	.L236-.L232
	.word	.L235-.L232
	.word	.L235-.L232
	.word	.L236-.L232
	.word	.L236-.L232
	.word	.L235-.L232
	.word	.L235-.L232
	.word	.L234-.L232
	.word	.L234-.L232
	.word	.L234-.L232
	.word	.L234-.L232
	.word	.L233-.L232
	.word	.L233-.L232
	.word	.L233-.L232
	.word	.L233-.L232
	.word	.L230-.L232
	.word	.L230-.L232
	.word	.L230-.L232
	.word	.L231-.L232
	.text
.L479:
	lw	a5,-188(s0)
	snez	a5,a5
	j	.L217
.L233:
	lw	a3,8(s3)
	lw	a4,16(s8)
	li	a2,-1073676288
	slli	a3,a3,18
	addi	a2,a2,-1
	srli	a3,a3,2
	and	a4,a4,a2
	or	a4,a4,a3
	sw	a4,16(s8)
.L237:
	lw	a4,732(s3)
	li	a3,-131072
	addi	a3,a3,-1
	seqz	a4,a4
	slli	a4,a4,17
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,20(s8)
	lw	a5,0(s3)
	li	a4,19
	bgtu	a5,a4,.L244
	lla	a4,.L246
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L246:
	.word	.L244-.L246
	.word	.L263-.L246
	.word	.L262-.L246
	.word	.L261-.L246
	.word	.L260-.L246
	.word	.L259-.L246
	.word	.L258-.L246
	.word	.L257-.L246
	.word	.L256-.L246
	.word	.L255-.L246
	.word	.L254-.L246
	.word	.L253-.L246
	.word	.L252-.L246
	.word	.L251-.L246
	.word	.L250-.L246
	.word	.L249-.L246
	.word	.L248-.L246
	.word	.L247-.L246
	.word	.L244-.L246
	.word	.L245-.L246
	.text
.L234:
	lw	a4,8(s3)
	lw	a3,16(s8)
	li	a2,-1073676288
	andi	a4,a4,-2
	slli	a4,a4,17
	addi	a2,a2,-1
	srli	a4,a4,2
	and	a3,a3,a2
	or	a4,a3,a4
	sw	a4,16(s8)
	j	.L237
.L235:
	lw	a4,8(s3)
	lw	a3,16(s8)
	li	a2,-1073676288
	slli	a4,a4,16
	addi	a2,a2,-1
	srli	a4,a4,18
	and	a3,a3,a2
	slli	a4,a4,16
	or	a4,a3,a4
	sw	a4,16(s8)
	lw	a3,8(s3)
	lw	a4,24(s8)
	li	a2,-4096
	slli	a3,a3,17
	srli	a3,a3,20
	and	a4,a4,a2
	or	a4,a4,a3
	sw	a4,24(s8)
	j	.L237
.L236:
	lw	a4,8(s3)
	lw	a3,16(s8)
	li	a2,-1073676288
	slli	a4,a4,16
	addi	a2,a2,-1
	srli	a4,a4,18
	and	a3,a3,a2
	slli	a4,a4,16
	or	a4,a3,a4
	sw	a4,16(s8)
	lw	a3,8(s3)
	lw	a4,24(s8)
	li	a2,-4096
	slli	a3,a3,18
	srli	a3,a3,20
	and	a4,a4,a2
	or	a4,a4,a3
	sw	a4,24(s8)
	j	.L237
.L478:
	lw	a5,36(s3)
	beq	a5,zero,.L222
	lw	a4,20(s3)
	lw	a5,24(s3)
	sw	zero,-180(s0)
	sw	a4,28(s3)
	sw	a5,32(s3)
	j	.L227
.L230:
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	li	a4,5
	bgtu	a3,a4,.L237
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,787
	lla	a3,.LANCHOR0+200
	lla	a2,.LC1
	lla	a0,.LC29
	call	_printk
	lw	a5,20(s8)
	j	.L237
.L244:
	lw	a5,20(s8)
	slli	a5,a5,5
	srli	a5,a5,5
	sw	a5,20(s8)
.L265:
	lw	a5,228(s3)
	lw	a2,-184(s0)
	li	a4,1
	andi	a3,a5,-3
	sw	a2,-172(s0)
	beq	a3,a4,.L266
	lw	a4,-168(s0)
	sw	a2,-168(s0)
	sw	a4,-172(s0)
.L266:
	lw	a4,20(s8)
	li	a3,-3145728
	addi	a3,a3,-1
	andi	a5,a5,3
	and	a4,a4,a3
	slli	a5,a5,20
	or	a5,a4,a5
	sw	a5,20(s8)
	lw	a5,20(s3)
	mv	a0,a5
	sw	a5,-176(s0)
	call	__floatunsisf
	lw	a5,24(s3)
	mv	s4,a0
	mv	a0,a5
	sw	a5,-192(s0)
	call	__floatunsisf
	lw	a5,-188(s0)
	mv	s2,a0
	beq	a5,zero,.L267
	li	a5,4096
	add	a5,s8,a5
	lw	a4,-1392(a5)
	bne	a4,zero,.L267
	sw	s7,268(sp)
	lw	s7,-1368(a5)
	bne	s7,zero,.L470
	lw	a0,-240(s0)
	sw	s9,260(sp)
	sw	s10,256(sp)
	sw	s11,252(sp)
	call	__floatsisf
	mv	s5,a0
	lw	a0,-232(s0)
	call	__floatsisf
	lw	a5,228(s3)
	li	a3,1
	mv	s6,a0
	andi	a5,a5,-3
	beq	a5,a3,.L482
	mv	a1,s5
	mv	a0,s4
	call	__divsf3
	mv	a5,a0
	mv	a1,s6
	mv	a0,s2
	sw	a5,-220(s0)
	call	__divsf3
	sw	a0,-224(s0)
.L269:
	lw	s4,16(s3)
	lw	s2,-192(s0)
	li	s5,8
	mv	a0,s4
	call	__floatsisf
	lw	a5,-232(s0)
	sw	s1,-136(s0)
	sw	s3,-140(s0)
	addi	s6,a5,-1
	mv	s1,s5
	mv	s3,s7
	lw	s9,.LC31
	mv	s7,s6
	addi	s10,s2,-1
	addi	s4,s4,-1
	li	s11,20
	mv	s5,s2
	mv	s6,a0
	j	.L272
.L484:
	addi	s3,s3,1
	addi	s1,s1,8
	beq	s3,s11,.L483
.L272:
	add	s2,s1,s5
	mv	a0,s2
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	mv	a1,s9
	call	__mulsf3
	lla	a5,.LC32
	lw	a1,0(a5)
	call	__subsf3
	call	__fixunssfsi
	addi	a5,a0,1
	mul	a5,a5,s10
	addi	a5,a5,32
	srli	a5,a5,10
	bleu	a5,s4,.L271
	mv	a5,s4
.L271:
	addi	a5,a5,2
	bgtu	a5,s7,.L484
	lw	s1,-136(s0)
	lw	s3,-140(s0)
	sw	s2,-192(s0)
.L389:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,2
	bleu	a4,a5,.L485
.L475:
	lw	s7,268(sp)
	lw	s9,260(sp)
	lw	s10,256(sp)
	lw	s11,252(sp)
.L275:
	li	a5,1
	sw	a5,-216(s0)
	lw	a4,-176(s0)
	lw	a5,-172(s0)
	beq	a5,a4,.L486
.L277:
	lw	a4,0(s3)
	li	a5,19
	beq	a4,a5,.L487
	li	s4,4096
	add	s4,s8,s4
	lw	a5,-1392(s4)
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	s6,0(a4)
	beq	a5,zero,.L281
	lw	a0,-1388(s4)
	call	__floatsisf
	lw	a1,.LC31
	call	__mulsf3
	mv	s2,a0
	lw	a0,-1380(s4)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a1,.LC32
	call	__subsf3
	call	__fixunssfsi
	mv	a5,a0
	lw	a0,-1384(s4)
	slli	s5,a5,16
	call	__floatsisf
	lw	a1,.LC31
	call	__mulsf3
	mv	s2,a0
	lw	a0,-1376(s4)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a1,.LC32
	call	__subsf3
	call	__fixunssfsi
	lw	a4,48(s8)
	slli	a5,a0,16
	srli	a5,a5,16
	li	a3,1073692672
	or	a5,s5,a5
	addi	a3,a3,-1
	li	a2,-1073692672
	and	a5,a5,a3
	and	a4,a4,a2
	or	a5,a5,a4
	sw	a5,48(s8)
	li	a5,2
	bleu	s6,a5,.L488
.L280:
	lw	a5,-192(s0)
	li	a3,8192
	addi	a3,a3,-1
	addi	a4,a5,-1
	lw	a5,-176(s0)
	and	a4,a4,a3
	slli	a4,a4,16
	addi	a5,a5,-1
	and	a5,a5,a3
	lw	a3,68(s8)
	srli	a4,a4,16
	li	a2,536813568
	slli	a5,a5,16
	or	a5,a5,a4
	addi	a4,a2,-1
	li	a2,-536813568
	and	a5,a5,a4
	and	a4,a3,a2
	or	a5,a5,a4
	sw	a5,68(s8)
	lw	a5,148(s1)
	lw	s4,-224(s0)
	lw	s2,-220(s0)
	andi	a5,a5,-2
	mv	a1,s4
	mv	a0,s2
	sw	a5,52(s8)
	call	__gtsf2
	bgt	a0,zero,.L289
	mv	s2,s4
.L289:
	lw	a1,.LC32
	mv	a0,s2
	sw	zero,-104(s0)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-120(s0)
	sw	zero,-116(s0)
	sw	zero,-112(s0)
	sw	zero,-108(s0)
	call	__gesf2
	bge	a0,zero,.L489
	mv	a0,s2
	sw	s7,268(sp)
	sw	s9,260(sp)
	sw	s10,256(sp)
	sw	s11,252(sp)
	call	__extendsfdf2
	lla	a5,.LC40
	lw	a6,4(a5)
	lw	a5,0(a5)
	li	s10,-2147483648
	sw	a6,-132(s0)
	sw	a5,-136(s0)
	lw	a5,-208(s0)
	addi	s9,s0,-72
	addi	s10,s10,-1
	sw	a5,-148(s0)
	sw	zero,-144(s0)
	sw	zero,-140(s0)
	li	s11,127
	sw	s1,-260(s0)
	sw	s8,-264(s0)
	sw	s3,-268(s0)
	mv	s6,a0
	mv	s7,a1
.L311:
	lw	a0,-140(s0)
	lla	s5,.LC25
	addi	s8,s0,-104
	call	__floatunsisf
	lla	a5,.LC39
	lw	a1,0(a5)
	call	__mulsf3
	call	__extendsfdf2
	lw	a2,0(s5)
	lw	a3,4(s5)
	mv	s4,a0
	mv	s3,a1
	call	__adddf3
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	mv	s1,a0
	mv	s2,a1
	mv	a0,s4
	mv	a1,s3
	li	a2,0
	li	a3,0
	sw	s1,-104(s0)
	sw	s2,-100(s0)
	call	__adddf3
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	mv	a4,a0
	mv	a5,a1
	lw	a0,0(s5)
	lw	a1,4(s5)
	mv	a2,s4
	mv	a3,s3
	sw	a4,-96(s0)
	sw	a5,-92(s0)
	call	__subdf3
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	mv	a4,a0
	mv	a5,a1
	lw	a0,-136(s0)
	lw	a1,-132(s0)
	mv	a2,s4
	mv	a3,s3
	sw	a4,-88(s0)
	sw	a5,-84(s0)
	call	__subdf3
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	lw	a2,-136(s0)
	lw	a3,-132(s0)
	sw	s6,-156(s0)
	and	s6,s2,s10
	sw	a0,-80(s0)
	sw	a1,-76(s0)
	mv	a0,s1
	mv	a1,s6
	mv	s3,s8
	li	s4,0
	li	s5,0
	sw	s8,-152(s0)
	call	__ltdf2
	bge	a0,zero,.L464
.L490:
	mv	a0,s1
	mv	a1,s2
	li	a2,0
	li	a3,0
	call	__nedf2
	bne	a0,zero,.L296
	lla	a5,.LC25
	lw	s8,0(a5)
	lw	s6,4(a5)
.L298:
	mv	a0,s4
	mv	a1,s5
	sw	s8,0(s3)
	sw	s6,4(s3)
	mv	a2,s8
	mv	a3,s6
	call	__adddf3
	addi	s3,s3,8
	mv	s4,a0
	mv	s5,a1
	beq	s9,s3,.L397
	lw	s2,4(s3)
	lw	s1,0(s3)
	lw	a2,-136(s0)
	lw	a3,-132(s0)
	and	s6,s2,s10
	mv	a0,s1
	mv	a1,s6
	call	__ltdf2
	blt	a0,zero,.L490
.L464:
	li	s8,0
	li	s6,0
.L294:
	mv	a0,s1
	mv	a1,s2
	li	a2,0
	li	a3,0
	call	__gedf2
	blt	a0,zero,.L298
	mv	a1,s2
	mv	a0,s1
	call	__fixdfsi
	call	__floatsidf
	mv	a2,s1
	mv	a3,s2
	call	__eqdf2
	bne	a0,zero,.L298
	mv	a0,s1
	mv	a1,s2
	li	a2,0
	li	a3,0
	call	__gtdf2
	ble	a0,zero,.L298
	li	s8,0
	li	s6,0
	j	.L298
.L231:
	lw	a5,12(s3)
	lbu	a3,392(s3)
	li	a4,1
	addi	a5,a5,31
	andi	a5,a5,-32
	beq	a3,a4,.L491
	lbu	a3,393(s3)
	beq	a3,a4,.L492
	lbu	a3,394(s3)
	beq	a3,a4,.L493
	srli	a4,a5,3
	slli	a5,a5,3
	add	a5,a4,a5
	slli	a4,a5,1
	addi	a4,a4,511
	addi	a5,a5,511
	li	a3,536870912
	addi	a3,a3,-64
	srli	a4,a4,3
	srli	a5,a5,3
	and	a4,a4,a3
	and	a5,a5,a3
	j	.L239
.L248:
	lw	a5,20(s8)
	li	a4,1342177280
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L245:
	lw	a5,20(s8)
	li	a3,-1476395008
	li	a4,1
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a3
	sw	a5,20(s8)
	lw	a5,240(s3)
	bne	a5,a4,.L265
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L265
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,700
	lla	a3,.LANCHOR0+220
	lla	a2,.LC1
	lla	a0,.LC30
	call	_printk
	j	.L265
.L262:
	lw	a5,20(s8)
	li	a4,-1073741824
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L263:
	lw	a5,20(s8)
	li	a4,536870912
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L258:
	lw	a5,20(s8)
	li	a4,-536870912
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L259:
	lw	a5,20(s8)
	li	a4,805306368
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L260:
	lw	a5,20(s8)
	li	a4,268435456
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L261:
	lw	a5,20(s8)
	li	a4,-805306368
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L250:
	lw	a5,20(s8)
	li	a4,-1610612736
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L251:
	lw	a5,20(s8)
	li	a4,-1879048192
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L252:
	lw	a5,20(s8)
	li	a4,-2147483648
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L253:
	lw	a5,20(s8)
	li	a4,939524096
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L254:
	lw	a5,20(s8)
	li	a4,671088640
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L255:
	lw	a5,20(s8)
	li	a4,402653184
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L256:
	lw	a5,20(s8)
	li	a4,134217728
	addi	a3,a4,-1
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L257:
	lw	a5,20(s8)
	li	a4,-268435456
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L247:
	lw	a5,20(s8)
	li	a4,1610612736
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L249:
	lw	a5,20(s8)
	li	a4,-1342177280
	slli	a5,a5,5
	srli	a5,a5,5
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L265
.L397:
	lw	s8,-152(s0)
	lw	s6,-156(s0)
	addi	s1,s0,-104
.L304:
	lw	a0,0(s1)
	lw	a1,4(s1)
	mv	a2,s4
	mv	a3,s5
	call	__divdf3
	sw	a0,0(s1)
	sw	a1,4(s1)
	addi	s1,s1,8
	bne	s9,s1,.L304
	addi	s2,s0,-120
	li	s4,0
	li	s3,128
	li	s1,0
	sw	s6,-152(s0)
.L309:
	lla	a5,.LC43
	lw	a2,0(a5)
	lw	a3,4(a5)
	lw	a0,0(s8)
	lw	a1,4(s8)
	call	__muldf3
	li	a2,0
	li	a3,0
	mv	s6,a0
	mv	s5,a1
	call	__gedf2
	bge	a0,zero,.L306
	lla	a5,.LC25
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s6
	mv	a1,s5
	call	__subdf3
	mv	s6,a0
	mv	s5,a1
.L306:
	mv	a0,s6
	mv	a1,s5
	call	__fixdfsi
	ble	a0,s11,.L307
	li	a0,127
.L307:
	sw	a0,0(s2)
	bge	a0,s3,.L308
	sw	s1,-144(s0)
	mv	s3,a0
.L308:
	addi	s1,s1,1
	li	a5,4
	add	s4,s4,a0
	addi	s8,s8,8
	addi	s2,s2,4
	bne	s1,a5,.L309
	li	a5,128
	sub	a5,a5,s4
	lw	s6,-152(s0)
	ble	a5,zero,.L310
	lw	a4,-144(s0)
	slli	a4,a4,2
	add	a4,s0,a4
	lw	a3,-120(a4)
	add	a5,a3,a5
	sw	a5,-120(a4)
.L310:
	lw	a2,-108(s0)
	lw	a3,-116(s0)
	lbu	a5,-120(s0)
	lw	a4,-112(s0)
	slli	a2,a2,24
	andi	a3,a3,255
	slli	a3,a3,8
	or	a5,a5,a2
	or	a5,a5,a3
	slli	a4,a4,16
	li	a3,16711680
	and	a4,a4,a3
	or	a5,a5,a4
	lw	a3,-148(s0)
	lw	a4,-140(s0)
	sw	a5,0(a3)
	addi	a4,a4,1
	addi	a5,a3,4
	sw	a5,-148(s0)
	sw	a4,-140(s0)
	li	a5,16
	bne	a4,a5,.L311
	lw	s1,-260(s0)
	lw	s8,-264(s0)
	lw	s3,-268(s0)
	lw	s7,268(sp)
	lw	s9,260(sp)
	lw	s10,256(sp)
	lw	s11,252(sp)
.L293:
	lw	a5,564(s8)
	bne	a5,zero,.L312
	lw	a5,-208(s0)
	sw	zero,224(s1)
	addi	a3,s1,228
	addi	a2,a5,64
.L313:
	lw	a4,0(a5)
	addi	a5,a5,4
	sw	a4,0(a3)
	bne	a5,a2,.L313
	lw	a4,0(s3)
	li	a5,19
	beq	a4,a5,.L316
.L319:
	lw	a5,740(s3)
	beq	a5,zero,.L327
.L317:
	li	a5,4096
	add	a5,s8,a5
	lw	a4,-1464(a5)
	beq	a4,zero,.L328
	lw	a5,-1432(a5)
	addi	a5,a5,660
	slli	a5,a5,2
	add	a5,s8,a5
	lw	s4,8(a5)
	beq	s4,zero,.L494
.L330:
	li	a5,4096
	add	a5,s4,a5
	lw	a5,-1124(a5)
	bne	a5,zero,.L331
	lbu	a5,952(s4)
	beq	a5,zero,.L332
.L331:
	li	s6,4096
	add	a5,s8,s6
	lw	a5,-1464(a5)
	li	a4,1
	beq	a5,a4,.L495
.L333:
	li	a5,4096
	add	a5,s4,a5
	sb	zero,952(s4)
	lw	a2,-1792(a5)
	lw	a1,-1796(a5)
	li	a3,0
	mv	a0,s4
	call	GDC_InitLUT
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
.L338:
	li	a5,4096
	add	a5,s4,a5
	sw	zero,-1124(a5)
	li	a5,2
	bleu	a4,a5,.L496
.L337:
	lw	a4,0(s3)
	li	a5,19
	beq	a4,a5,.L497
	lw	a5,56(s8)
	andi	a5,a5,-512
	sw	a5,56(s8)
	lw	a4,1548(s4)
	li	a5,7
	beq	a4,a5,.L498
.L344:
	lw	a5,180(s4)
	sw	a5,156(s1)
	lhu	a4,170(s4)
	andi	a4,a4,2047
.L345:
	lw	a5,56(s8)
	li	a3,-134152192
	addi	a3,a3,-1
	slli	a4,a4,16
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,56(s8)
	sw	a5,152(s1)
.L332:
	lw	a4,740(s3)
	li	a5,2
	beq	a4,zero,.L327
.L346:
	lw	a4,20(s8)
	andi	a5,a5,3
	slli	a5,a5,9
	andi	a4,a4,-1537
	or	a5,a4,a5
	sw	a5,20(s8)
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,2
	bleu	a4,a5,.L499
.L347:
	lw	a4,-180(s0)
	li	a5,1
	beq	a4,a5,.L348
	lw	a4,-188(s0)
	beq	a4,a5,.L500
.L349:
	lw	a5,20(s8)
	lw	a4,36(s8)
	li	a3,-16384
	addi	a3,a3,-1
	li	a2,-16384
	and	a5,a5,a3
	and	a4,a4,a2
	sw	a5,20(s8)
	sw	a4,36(s8)
.L366:
	lw	a4,1584(s8)
	beq	a4,zero,.L367
	li	a4,4096
	add	a4,s8,a4
	lw	a3,-1512(a4)
	beq	a3,zero,.L367
	li	a3,32768
	or	a5,a5,a3
	sw	a5,20(s8)
	lw	a5,-1504(a4)
	sw	a5,140(s1)
.L368:
	lw	a4,316(s3)
	lw	a5,20(s8)
	li	a3,-4194304
	addi	a3,a3,-1
	andi	a4,a4,1
	slli	a4,a4,22
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,20(s8)
	lw	a4,320(s3)
	li	a3,-262144
	addi	a3,a3,-1
	andi	a4,a4,1
	and	a5,a5,a3
	slli	a4,a4,18
	or	a5,a5,a4
	sw	a5,20(s8)
	lw	a4,324(s3)
	li	a3,-8192
	addi	a3,a3,2047
	andi	a4,a4,3
	and	a5,a5,a3
	slli	a4,a4,11
	or	a5,a5,a4
	sw	a5,20(s8)
	lw	a5,320(s3)
	beq	a5,zero,.L369
	lbu	a4,340(s3)
	lw	a5,24(s8)
	li	a3,-4128768
	addi	a4,a4,-1
	addi	a3,a3,-1
	andi	a4,a4,63
	slli	a4,a4,16
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,24(s8)
	lw	a4,384(s3)
	li	a3,-12582912
	addi	a3,a3,-1
	andi	a4,a4,3
	and	a5,a5,a3
	slli	a4,a4,22
	or	a5,a5,a4
	sw	a5,24(s8)
	lw	a5,388(s3)
	sb	a5,27(s8)
.L369:
	lw	a4,720(s3)
	lw	a5,20(s8)
	andi	a4,a4,3
	slli	a4,a4,1
	andi	a5,a5,-7
	or	a5,a5,a4
	sw	a5,20(s8)
	lw	a4,404(s3)
	beq	a4,zero,.L370
	lw	a4,412(s3)
	beq	a4,zero,.L370
	lw	a4,416(s3)
	beq	a4,zero,.L370
	li	a4,524288
	or	a5,a5,a4
	sw	a5,20(s8)
	lw	a4,408(s3)
	li	a3,-100663296
	addi	a3,a3,-1
	andi	a4,a4,3
	slli	a4,a4,25
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,20(s8)
	lw	a4,408(s3)
	lw	a5,20(s3)
	beq	a4,zero,.L371
	li	a3,1
	beq	a4,a3,.L501
	li	a3,2
	beq	a4,a3,.L502
	srli	a5,a5,2
	addi	a5,a5,15
	srli	a5,a5,4
	andi	a5,a5,2047
	j	.L373
.L296:
	lla	a5,.LC41
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a1,s6
	mv	a0,s1
	call	__muldf3
	mv	s8,a1
	sw	a0,-160(s0)
	call	sin
	lw	a5,-160(s0)
	mv	a3,s8
	mv	a2,a5
	call	__divdf3
	lla	a3,.LC42
	lw	a2,0(a3)
	lw	a3,4(a3)
	mv	a4,a1
	mv	s8,a0
	mv	a1,s6
	mv	a0,s1
	mv	s6,a4
	call	__muldf3
	li	a2,0
	li	a3,0
	sw	a0,-164(s0)
	sw	a1,-160(s0)
	call	__nedf2
	beq	a0,zero,.L294
	lw	a5,-160(s0)
	lw	a4,-164(s0)
	mv	a1,a5
	lla	a5,.LC41
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,a4
	call	__muldf3
	sw	a0,-164(s0)
	sw	a1,-160(s0)
	call	sin
	lw	a4,-164(s0)
	lw	a5,-160(s0)
	mv	a2,a4
	mv	a3,a5
	call	__divdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s6
	call	__muldf3
	mv	s8,a0
	mv	s6,a1
	j	.L294
.L470:
	lw	s7,268(sp)
.L267:
	lw	a0,-172(s0)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	mv	a5,a0
	lw	a0,-168(s0)
	sw	a5,-220(s0)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	li	a5,1
	sw	a5,-216(s0)
	lw	a4,-176(s0)
	lw	a5,-172(s0)
	sw	a0,-224(s0)
	bne	a5,a4,.L277
.L486:
	lw	a5,-168(s0)
	lw	a4,-192(s0)
	bne	a5,a4,.L277
	lw	a5,740(s3)
	sw	a5,-216(s0)
	beq	a5,zero,.L278
	sw	zero,-216(s0)
	j	.L277
.L370:
	lw	a4,428(s3)
	li	a5,1
	beq	a4,a5,.L503
.L375:
	lw	a5,-212(s0)
	beq	a5,zero,.L378
	lbu	a5,20(s8)
	ori	a5,a5,-64
	sb	a5,20(s8)
.L378:
	lw	a5,712(s3)
	beq	a5,zero,.L379
	lw	a5,20(s8)
	ori	a5,a5,1
	sw	a5,20(s8)
.L379:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	li	s2,2
	bleu	a5,s2,.L504
.L386:
	lw	a5,12(s8)
	sw	a5,0(s1)
	lw	a5,16(s8)
	sw	a5,4(s1)
	lw	a5,24(s8)
	sw	a5,20(s1)
	lw	a5,28(s8)
	sw	a5,44(s1)
	lw	a5,48(s8)
	sw	a5,144(s1)
	lw	a5,64(s8)
	sw	a5,204(s1)
	lw	a5,68(s8)
	sw	a5,208(s1)
	lw	a5,60(s8)
	sw	a5,160(s1)
	lw	a4,308(s3)
	lw	a5,20(s8)
	andi	a4,a4,1
	slli	a4,a4,8
	andi	a5,a5,-257
	or	a5,a5,a4
	sw	a5,20(s8)
	sw	a5,8(s1)
	andi	a5,a5,256
	bne	a5,zero,.L505
	sw	zero,1572(s8)
.L383:
	lw	a5,-196(s0)
	sw	a5,120(s1)
	lw	a5,-200(s0)
	sw	a5,124(s1)
	lw	a5,-204(s0)
	sw	a5,128(s1)
	lw	a4,212(s3)
	li	a5,2
	sb	a4,46(s8)
	lw	a4,216(s3)
	sb	a4,45(s8)
	lw	a4,220(s3)
	sb	a4,44(s8)
	lw	a4,44(s8)
	sw	a4,136(s1)
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a4)
	bleu	a4,a5,.L506
.L384:
	lw	a5,320(s3)
	beq	a5,zero,.L385
	lw	a5,332(s3)
	sw	a5,68(s1)
	lw	a5,336(s3)
	sw	a5,72(s1)
	lw	a5,380(s3)
	sw	a5,84(s1)
.L385:
	lw	a5,36(s8)
	sw	a5,64(s1)
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L507
	lw	ra,300(sp)
	lw	s0,296(sp)
	lw	s1,292(sp)
	lw	s2,288(sp)
	lw	s3,284(sp)
	lw	s4,280(sp)
	lw	s5,276(sp)
	lw	s6,272(sp)
	lw	s8,264(sp)
	addi	sp,sp,304
	jr	ra
.L367:
	li	a4,-32768
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,20(s8)
	j	.L368
.L327:
	lw	a3,-216(s0)
	li	a4,1
	mv	a5,a3
	beq	a3,a4,.L346
.L318:
	sw	zero,-216(s0)
	li	a5,0
	j	.L346
.L312:
	lw	a4,-208(s0)
	addi	a2,s1,260
	sw	zero,256(s1)
	mv	a5,a4
	addi	a1,a4,64
	sub	a2,a2,a4
.L315:
	lw	a3,0(a5)
	add	a4,a2,a5
	addi	a5,a5,4
	sw	a3,0(a4)
	bne	a1,a5,.L315
	lw	a4,0(s3)
	li	a5,19
	bne	a4,a5,.L319
.L316:
	lw	a5,308(s3)
	lw	a3,728(s3)
	li	a4,3
	seqz	a5,a5
	neg	a5,a5
	andi	a5,a5,-4
	beq	a3,a4,.L508
	addi	a5,a5,20
	li	a3,16
.L322:
	sw	a5,468(s8)
	sw	a3,472(s8)
	lw	a4,740(s3)
	lw	a2,-216(s0)
	or	a4,a2,a4
	bne	a4,zero,.L324
	andi	a5,a5,60
.L325:
	lw	a4,-184(s0)
	li	a1,-4128768
	addi	a1,a1,-1
	sub	a2,a4,a5
	remu	a2,a2,a3
	lw	a4,60(s8)
	slli	a5,a5,16
	and	a4,a4,a1
	li	a1,-16384
	or	a5,a4,a5
	addi	a4,a1,255
	and	a5,a5,a4
	slli	a4,a3,8
	or	a5,a5,a4
	andi	a5,a5,-64
	andi	a3,a3,63
	or	a5,a5,a2
	sw	a5,60(s8)
	andi	a4,a5,63
	bne	a4,zero,.L319
	andi	a5,a5,-64
	or	a5,a5,a3
	sw	a5,60(s8)
	j	.L319
.L281:
	lw	a5,-1368(s4)
	beq	a5,zero,.L284
	lw	a5,772(s3)
	beq	a5,zero,.L285
	lw	a0,12(s3)
	call	__floatunsisf
	lw	a1,.LC31
	call	__mulsf3
	mv	s4,a0
	lw	a0,-176(s0)
	call	__floatunsisf
	mv	s2,a0
	lw	a0,-192(s0)
	call	__floatunsisf
	lw	a5,228(s3)
	li	a4,1
	mv	s5,a0
	andi	a5,a5,-3
	beq	a5,a4,.L509
	mv	a1,s2
	mv	a0,s4
	call	__divsf3
	lw	a1,.LC32
	li	s4,16384
	addi	s4,s4,-1
	call	__subsf3
	call	__fixunssfsi
	lw	a5,48(s8)
	li	a3,-1073676288
	addi	a3,a3,-1
	and	a4,a0,s4
	and	a5,a5,a3
	slli	a4,a4,16
	or	s2,a5,a4
	sw	s2,48(s8)
	lw	a0,16(s3)
	call	__floatunsisf
	lw	a1,.LC31
	call	__mulsf3
	mv	a1,s5
	call	__divsf3
	lw	a1,.LC32
	call	__subsf3
	call	__fixunssfsi
	slli	a4,a0,16
	srli	a4,a4,16
	li	a5,-16384
	and	a5,s2,a5
	and	a4,a4,s4
	or	a5,a5,a4
	sw	a5,48(s8)
.L283:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,2
	bgtu	a4,a5,.L280
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	lla	a3,.LANCHOR0+184
	li	a4,1045
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a4,48(s8)
	li	a5,16384
	addi	a5,a5,-1
	and	a2,a4,a5
	slli	a2,a2,16
	srli	a4,a4,16
	srli	a2,a2,16
	and	a1,a4,a5
	lla	a0,.LC38
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L280
.L348:
	lw	a5,-212(s0)
	beq	a5,zero,.L352
	lw	a4,-228(s0)
	lw	a5,36(s8)
	li	a3,-16384
	slli	a4,a4,18
	and	a5,a5,a3
	srli	a4,a4,18
	or	a5,a5,a4
	sw	a5,36(s8)
.L352:
	lw	a5,12(s3)
	lw	a1,-228(s0)
	lw	a0,-236(s0)
	li	a4,1
	mul	a5,a1,a5
	add	a5,a5,a0
	sw	a5,552(s8)
	lw	a3,0(s3)
	addi	a2,a3,-2
	bleu	a2,a4,.L510
	bleu	a3,a4,.L511
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	li	a4,5
	bleu	a3,a4,.L512
.L356:
	lw	a2,-196(s0)
	lw	a3,556(s8)
	lw	a4,560(s8)
	add	a5,a2,a5
	sw	a5,-196(s0)
	lw	a5,-200(s0)
	add	a5,a5,a3
	sw	a5,-200(s0)
	lw	a5,-204(s0)
	add	a5,a5,a4
	sw	a5,-204(s0)
.L387:
	lw	a4,-188(s0)
	li	a5,1
	bne	a4,a5,.L349
	lw	a5,20(s8)
	li	a4,16384
	or	a5,a5,a4
	sw	a5,20(s8)
	lw	a5,-212(s0)
	bne	a5,zero,.L360
	lw	a4,-252(s0)
	li	a5,8192
	addi	a5,a5,-1
	and	a3,a4,a5
	lw	a4,-256(s0)
	slli	a3,a3,16
	srli	a3,a3,16
	and	a5,a4,a5
	slli	a5,a5,16
	srli	a5,a5,16
.L361:
	lw	a4,-272(s0)
	li	a1,8192
	addi	a1,a1,-1
	addi	a2,a4,-1
	lw	a4,-276(s0)
	and	a2,a2,a1
	slli	a2,a2,16
	addi	a4,a4,-1
	and	a4,a4,a1
	slli	a5,a5,16
	lw	a1,68(s8)
	lw	a0,64(s8)
	or	a5,a5,a3
	srli	a2,a2,16
	slli	a4,a4,16
	li	a3,536813568
	addi	a3,a3,-1
	or	a4,a4,a2
	and	a4,a4,a3
	and	a5,a5,a3
	li	a3,-536813568
	and	a1,a1,a3
	and	a3,a0,a3
	or	a5,a5,a3
	sw	a5,64(s8)
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	or	a4,a4,a1
	lw	a1,0(a5)
	sw	a4,68(s8)
.L362:
	lw	a3,-240(s0)
	lw	a5,-232(s0)
	lw	a4,28(s8)
	srai	a2,a3,3
	slli	a5,a5,13
	li	a3,134152192
	and	a5,a5,a3
	li	a3,-134152192
	andi	a2,a2,2047
	addi	a3,a3,-2048
	or	a5,a5,a2
	and	a4,a4,a3
	or	a5,a5,a4
	sw	a5,28(s8)
	li	a5,2
	bleu	a1,a5,.L465
	lw	a5,20(s8)
	j	.L366
.L505:
	mv	a1,s3
	mv	a0,s8
	call	IspBeSetRegister
	j	.L383
.L503:
	lw	a5,20(s8)
	li	a3,65536
	li	a4,15
	or	a5,a5,a3
	sw	a5,20(s8)
	lw	a5,432(s3)
	addi	a5,a5,-1
	ble	a5,a4,.L376
	mv	a5,a4
.L377:
	lw	a4,28(s8)
	li	a3,-2013265920
	andi	a5,a5,15
	addi	a3,a3,-1
	slli	a5,a5,27
	and	a4,a4,a3
	or	a5,a4,a5
	sw	a5,28(s8)
	lw	a5,700(s3)
	sw	a5,112(s1)
	lw	a5,704(s3)
	sw	a5,116(s1)
	j	.L375
.L376:
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	j	.L377
.L489:
	lw	a0,-208(s0)
	li	a2,64
	lla	a1,.LANCHOR1
	call	memcpy
	j	.L293
.L328:
	lw	s4,1580(s8)
	bne	s4,zero,.L330
.L494:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L330
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1121
	li	a5,0
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC44
	call	_printk
	j	.L330
.L500:
	lw	a5,20(s8)
	li	a4,16384
	or	a5,a5,a4
	sw	a5,20(s8)
	lw	a3,-212(s0)
	bne	a3,zero,.L350
	lw	a3,-252(s0)
	lw	a2,-256(s0)
	li	a4,8192
	addi	a4,a4,-1
	and	a3,a3,a4
	and	a4,a2,a4
	slli	a3,a3,16
	slli	a4,a4,16
	srli	a3,a3,16
	srli	a4,a4,16
.L351:
	lw	a2,64(s8)
	li	a1,536813568
	slli	a4,a4,16
	or	a4,a4,a3
	addi	a3,a1,-1
	li	a1,-536813568
	and	a4,a4,a3
	and	a3,a2,a1
	or	a4,a4,a3
	sw	a4,64(s8)
	lw	a3,20(s3)
	lw	a4,68(s8)
	li	s2,8192
	addi	s2,s2,-1
	addi	a3,a3,-1
	li	a2,-536805376
	addi	a2,a2,-1
	and	a3,a3,s2
	slli	a3,a3,16
	and	a4,a4,a2
	or	a4,a4,a3
	sw	a4,68(s8)
	lw	a3,24(s3)
	li	a2,-8192
	and	a4,a4,a2
	addi	a3,a3,-1
	slli	a3,a3,16
	srli	a3,a3,16
	and	a3,a3,s2
	or	a4,a4,a3
	sw	a4,68(s8)
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a4)
	li	a2,2
	bleu	a4,a2,.L363
	lw	a2,-240(s0)
	lw	a4,-232(s0)
	lw	a3,28(s8)
	srai	a1,a2,3
	slli	a4,a4,13
	li	a2,134152192
	and	a4,a4,a2
	li	a2,-134152192
	andi	a1,a1,2047
	addi	a2,a2,-2048
	or	a4,a4,a1
	and	a3,a3,a2
	or	a4,a4,a3
	sw	a4,28(s8)
	j	.L366
.L487:
	lw	a0,-172(s0)
	li	s5,1
	sw	s5,4(s3)
	call	__floatunsisf
	mv	s2,a0
	lw	a0,-176(s0)
	lw	s4,728(s3)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	mv	a2,s4
	mv	a1,s5
	call	getLbcScalerRatio
	mv	s2,a0
	lw	a0,-168(s0)
	lw	s6,728(s3)
	lw	s5,4(s3)
	call	__floatunsisf
	mv	s4,a0
	lw	a0,-192(s0)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	mv	a2,s6
	mv	a1,s5
	call	getLbcScalerRatio
	lw	a1,.LC31
	mv	a5,a0
	mv	a0,s2
	mv	s2,a5
	call	__mulsf3
	lw	a1,.LC32
	call	__subsf3
	call	__fixunssfsi
	lw	a1,.LC31
	mv	a5,a0
	mv	a0,s2
	slli	s2,a5,16
	call	__mulsf3
	lw	a1,.LC32
	call	__subsf3
	call	__fixunssfsi
	lw	a4,48(s8)
	slli	a5,a0,16
	srli	a5,a5,16
	li	a3,1073692672
	or	a5,s2,a5
	addi	a3,a3,-1
	li	a2,-1073692672
	and	a5,a5,a3
	and	a4,a4,a2
	or	a5,a5,a4
	sw	a5,48(s8)
	j	.L280
.L284:
	lw	a0,-172(s0)
	call	__floatunsisf
	lw	a1,.LC31
	call	__mulsf3
	mv	s2,a0
	lw	a0,-176(s0)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a1,.LC32
	call	__subsf3
	call	__fixunssfsi
	mv	s4,a0
	lw	a0,-168(s0)
	slli	s4,s4,16
	call	__floatunsisf
	lw	a1,.LC31
	call	__mulsf3
	mv	s2,a0
	lw	a0,-192(s0)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a1,.LC32
	call	__subsf3
	call	__fixunssfsi
	lw	a4,48(s8)
	slli	a5,a0,16
	srli	a5,a5,16
	li	a3,1073692672
	or	a5,s4,a5
	addi	a3,a3,-1
	li	a2,-1073692672
	and	a5,a5,a3
	and	a4,a4,a2
	or	a5,a5,a4
	sw	a5,48(s8)
	li	a5,2
	bgtu	s6,a5,.L280
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1042
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a4,-192(s0)
	lw	a3,-168(s0)
	lw	a2,-176(s0)
	lw	a1,-172(s0)
	lla	a0,.LC37
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L283
.L480:
	lw	a5,36(s3)
	beq	a5,zero,.L224
	lw	a4,20(s3)
	lw	a5,24(s3)
	sw	a4,28(s3)
	sw	a5,32(s3)
	j	.L224
.L324:
	lw	a4,48(s8)
	addi	a5,a5,-1
	addi	a3,a3,-1
	slli	a4,a4,18
	srli	a4,a4,18
	addi	a4,a4,1
	mul	a5,a5,a4
	mul	a3,a3,a4
	addi	a5,a5,32
	srli	a5,a5,10
	addi	a5,a5,1
	andi	a5,a5,63
	addi	a3,a3,32
	srli	a3,a3,10
	addi	a3,a3,1
	andi	a3,a3,63
	j	.L325
.L495:
	lbu	a4,952(s4)
	bne	a4,a5,.L333
	lw	a5,1580(s8)
	add	a5,a5,s6
	lw	a5,-1116(a5)
	bne	a5,zero,.L334
	li	s5,0
	li	s2,2000
.L335:
	li	a2,2
	li	a1,2010
	li	a0,2000
	call	usleep_range_state
	lw	a5,1580(s8)
	addi	s5,s5,2
	add	a5,a5,s6
	lw	a5,-1116(a5)
	bne	a5,zero,.L334
	bne	s5,s2,.L335
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L336
	add	s6,s4,s6
	sw	zero,-1124(s6)
	j	.L337
.L510:
	lw	a5,12(s3)
	srai	a3,a1,1
	srai	a4,a0,1
	srli	a5,a5,1
	mul	a5,a5,a3
	add	a5,a5,a4
	sw	a5,556(s8)
	sw	a5,560(s8)
.L354:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	li	s2,2
	bleu	a5,s2,.L357
	lw	a5,552(s8)
	j	.L356
.L508:
	addi	a5,a5,36
	li	a3,32
	j	.L322
.L350:
	lw	a2,36(s8)
	lw	a0,-252(s0)
	li	a1,-16384
	and	a2,a2,a1
	lw	a1,-256(s0)
	addi	a3,a4,-1
	li	a4,8192
	and	a3,a0,a3
	addi	a4,a4,-1
	or	a2,a2,a3
	and	a3,a0,a4
	and	a4,a1,a4
	slli	a3,a3,16
	slli	a4,a4,16
	sw	a2,36(s8)
	srli	a3,a3,16
	srli	a4,a4,16
	j	.L351
.L497:
	lw	a4,184(s4)
	lw	a5,56(s8)
	srli	a4,a4,1
	andi	a4,a4,511
	andi	a5,a5,-512
	or	a5,a5,a4
	sw	a5,56(s8)
	lw	a5,192(s4)
	sw	a5,164(s1)
	lw	a4,1548(s4)
	li	a5,7
	bne	a4,a5,.L344
.L498:
	lw	a5,336(s4)
	sw	a5,156(s1)
	lhu	a4,326(s4)
	andi	a4,a4,2047
	j	.L345
.L285:
	lw	a0,-1364(s4)
	call	__floatsisf
	lw	a1,.LC31
	call	__mulsf3
	mv	s2,a0
	lw	a0,-1356(s4)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a1,.LC32
	call	__subsf3
	call	__fixunssfsi
	mv	a5,a0
	lw	a0,-1360(s4)
	slli	s5,a5,16
	call	__floatsisf
	lw	a1,.LC31
	call	__mulsf3
	mv	s2,a0
	lw	a0,-1352(s4)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a1,.LC32
	call	__subsf3
	call	__fixunssfsi
	lw	a4,48(s8)
	slli	a5,a0,16
	srli	a5,a5,16
	li	a3,1073692672
	or	a5,s5,a5
	addi	a3,a3,-1
	li	a2,-1073692672
	and	a5,a5,a3
	and	a4,a4,a2
	or	a5,a5,a4
	sw	a5,48(s8)
	li	a5,2
	bgtu	s6,a5,.L280
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1037
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a4,-1352(s4)
	lw	a3,-1360(s4)
	lw	a2,-1356(s4)
	lw	a1,-1364(s4)
	lla	a0,.LC36
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L283
.L511:
	lw	a5,12(s3)
	lw	a4,-228(s0)
	srli	a5,a5,1
	mul	a5,a5,a4
	lw	a4,-236(s0)
	add	a5,a5,a4
	sw	a5,556(s8)
	sw	a5,560(s8)
	j	.L354
.L482:
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	mv	a5,a0
	mv	a1,s5
	mv	a0,s2
	sw	a5,-220(s0)
	call	__divsf3
	sw	a0,-224(s0)
	j	.L269
.L483:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,5
	lw	s1,-136(s0)
	lw	s3,-140(s0)
	bgtu	a4,a5,.L475
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,216
	lla	a3,.LANCHOR0+240
	lla	a2,.LC1
	lla	a0,.LC33
	call	_printk
	lw	a5,20(s3)
	sw	a5,-176(s0)
	j	.L389
.L371:
	addi	a5,a5,15
	srli	a5,a5,4
	andi	a5,a5,2047
.L373:
	lw	a4,16(s8)
	andi	a4,a4,-2048
	or	a5,a4,a5
	sw	a5,16(s8)
	lw	a5,420(s3)
	sb	a5,41(s8)
	lw	a5,424(s3)
	sb	a5,40(s8)
	lw	a5,412(s3)
	sw	a5,112(s1)
	lw	a5,416(s3)
	sw	a5,116(s1)
	lw	a5,40(s8)
	sw	a5,132(s1)
	j	.L375
.L509:
	mv	a1,a0
	mv	a0,s4
	call	__divsf3
	lw	a1,.LC32
	call	__subsf3
	call	__fixunssfsi
	lw	a5,48(s8)
	li	a4,16384
	addi	s5,a4,-1
	li	a3,-1073676288
	addi	a3,a3,-1
	and	a4,a0,s5
	and	a5,a5,a3
	slli	a4,a4,16
	or	s4,a5,a4
	sw	s4,48(s8)
	lw	a0,16(s3)
	call	__floatunsisf
	lw	a1,.LC31
	call	__mulsf3
	mv	a1,s2
	call	__divsf3
	lw	a1,.LC32
	call	__subsf3
	call	__fixunssfsi
	slli	a4,a0,16
	srli	a4,a4,16
	li	a5,-16384
	and	a5,s4,a5
	and	a4,a4,s5
	or	a5,a5,a4
	sw	a5,48(s8)
	j	.L283
.L491:
	li	a2,4096
	mv	a4,a2
	addi	a4,a4,1168
	addi	a2,a2,1264
.L476:
	mul	a4,a5,a4
	li	a1,274878464
	addi	a1,a1,-557
	li	a3,536870912
	addi	a3,a3,-64
	mul	a2,a5,a2
	mulhu	a4,a4,a1
	mulhu	a5,a2,a1
	srli	a4,a4,5
	addi	a4,a4,511
	srli	a4,a4,3
	and	a4,a4,a3
	srli	a5,a5,6
	addi	a5,a5,511
	srli	a5,a5,3
	and	a5,a5,a3
.L239:
	sw	a5,396(s3)
	sw	a4,400(s3)
	li	a0,16384
	lw	a1,16(s8)
	srli	a3,a5,4
	addi	a5,a0,-4
	and	a3,a3,a5
	li	a5,-1073676288
	addi	a5,a5,-1
	lw	a2,24(s8)
	and	a1,a1,a5
	li	a5,4096
	srli	a4,a4,3
	addi	a5,a5,-8
	and	a5,a4,a5
	li	a4,-4096
	and	a4,a2,a4
	slli	a3,a3,16
	or	a5,a4,a5
	or	a3,a1,a3
	sw	a5,24(s8)
	sw	a3,16(s8)
	lbu	a4,393(s3)
	li	a5,1
	beq	a4,a5,.L242
	lbu	a4,394(s3)
	beq	a4,a5,.L242
	lbu	a4,392(s3)
	beq	a4,a5,.L242
	lw	a5,20(s8)
	li	a4,-8192
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,20(s8)
	j	.L237
.L242:
	lw	a5,20(s8)
	li	a4,8192
	or	a5,a5,a4
	sw	a5,20(s8)
	j	.L237
.L278:
	lw	a5,48(s8)
	li	a3,-1073692672
	li	a4,67043328
	addi	a4,a4,1023
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,48(s8)
	lw	a4,0(s3)
	li	a5,19
	beq	a4,a5,.L316
	lw	a5,740(s3)
	bne	a5,zero,.L317
	j	.L318
.L357:
	sw	s7,268(sp)
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,1190
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	s7,-204(s0)
	lw	s6,-200(s0)
	lw	s5,-196(s0)
	mv	a3,s7
	mv	a2,s6
	mv	a1,s5
	lla	a0,.LC51
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a2,552(s8)
	lw	a3,556(s8)
	lw	a4,560(s8)
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	add	a1,s5,a2
	add	a4,s7,a4
	add	a2,s6,a3
	sw	a1,-196(s0)
	sw	a2,-200(s0)
	sw	a4,-204(s0)
	bgtu	a5,s2,.L472
	lw	a1,8(s4)
	li	a4,1194
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a3,560(s8)
	lw	a2,556(s8)
	lw	a1,552(s8)
	lla	a0,.LC52
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	bgtu	a5,s2,.L472
	lw	a1,8(s4)
	li	a4,1196
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a3,-204(s0)
	lw	a2,-200(s0)
	lw	a1,-196(s0)
	lla	a0,.LC51
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a4,-188(s0)
	li	a5,1
	bne	a4,a5,.L473
	lw	a5,20(s8)
	li	a3,16384
	lw	a2,-252(s0)
	or	a3,a5,a3
	lw	a5,-256(s0)
	li	a4,8192
	addi	a4,a4,-1
	sw	a3,20(s8)
	and	a5,a5,a4
	and	a4,a2,a4
	slli	a3,a4,16
	lw	a4,-212(s0)
	slli	a5,a5,16
	lw	s7,268(sp)
	srli	a5,a5,16
	srli	a3,a3,16
	beq	a4,zero,.L361
.L360:
	lw	a2,-252(s0)
	lw	a4,36(s8)
	li	a5,-16384
	slli	a3,a2,18
	and	a4,a4,a5
	li	a5,8192
	srli	a3,a3,18
	addi	a5,a5,-1
	or	a4,a4,a3
	and	a3,a2,a5
	lw	a2,-256(s0)
	slli	a3,a3,16
	sw	a4,36(s8)
	and	a5,a2,a5
	slli	a5,a5,16
	srli	a3,a3,16
	srli	a5,a5,16
	j	.L361
.L501:
	srli	a5,a5,3
	addi	a5,a5,15
	srli	a5,a5,4
	andi	a5,a5,2047
	j	.L373
.L493:
	li	a2,4096
	mv	a4,a2
	addi	a4,a4,-1056
	addi	a2,a2,-576
	j	.L476
.L492:
	li	a2,4096
	mv	a4,a2
	addi	a4,a4,-496
	addi	a2,a2,704
	j	.L476
.L334:
	li	a0,4096
	addi	a0,a0,-1408
	li	a2,0
	add	a0,s8,a0
	li	a1,200
	call	CdcSemTimedWait
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a2,0(a5)
	li	s2,4096
	beq	a0,zero,.L339
	li	a5,6
	bleu	a2,a5,.L340
	add	s2,s4,s2
	sw	zero,-1124(s2)
	j	.L337
.L502:
	srli	a5,a5,1
	addi	a5,a5,15
	srli	a5,a5,4
	andi	a5,a5,2047
	j	.L373
.L339:
	add	s2,s8,s2
	lw	a4,-1432(s2)
	li	a5,1431654400
	addi	a5,a5,1366
	addi	a4,a4,1
	mulh	a5,a4,a5
	li	a3,8192
	add	a3,s4,a3
	lw	a3,-1968(a3)
	srai	a0,a4,31
	li	a1,2
	sw	a3,-1428(s2)
	sub	a5,a5,a0
	slli	a3,a5,1
	add	a5,a3,a5
	sub	a4,a4,a5
	sw	a4,-1432(s2)
	bleu	a2,a1,.L513
.L341:
	li	a0,4096
	addi	a0,a0,-1424
	add	a0,s8,a0
	call	up
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	j	.L338
.L507:
	sw	s7,268(sp)
	sw	s9,260(sp)
	sw	s10,256(sp)
	sw	s11,252(sp)
	call	__stack_chk_fail
.L340:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,858
	li	a5,200
	lla	a3,.LANCHOR0+264
	lla	a2,.LC1
	lla	a0,.LC46
	call	_printk
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	j	.L338
.L391:
	sw	zero,-188(s0)
	sw	zero,-180(s0)
.L216:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,905
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a5,-232(s0)
	lw	a4,-240(s0)
	lw	a3,-252(s0)
	lw	a2,-256(s0)
	lw	a1,-188(s0)
	lla	a0,.LC26
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,2
	bgtu	a4,a5,.L218
	lw	a1,8(s4)
	li	a4,908
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a5,-244(s0)
	lw	a4,-248(s0)
	lw	a3,-228(s0)
	lw	a2,-236(s0)
	lw	a1,-180(s0)
	lla	a0,.LC27
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L218
.L481:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,952
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a1,28(s8)
	lw	a3,20(s3)
	lla	a0,.LC28
	srli	a2,a1,16
	andi	a2,a2,2047
	andi	a1,a1,2047
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L229
.L485:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,993
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a5,-232(s0)
	lw	a4,16(s3)
	lw	a3,24(s3)
	lw	a1,-192(s0)
	sub	a2,a4,a5
	lla	a0,.LC34
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s7,268(sp)
	lw	s9,260(sp)
	lw	s10,256(sp)
	lw	s11,252(sp)
	j	.L275
.L488:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1024
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a4,-1376(s4)
	lw	a3,-1384(s4)
	lw	a2,-1380(s4)
	lw	a1,-1388(s4)
	lla	a0,.LC35
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L283
.L496:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1134
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lhu	a3,170(s4)
	lw	a2,184(s4)
	lw	a1,172(s4)
	lla	a0,.LC48
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L337
.L499:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1169
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a6,-244(s0)
	lw	a5,-248(s0)
	lw	a4,-228(s0)
	lw	a3,-236(s0)
	lw	a2,-180(s0)
	lw	a1,12(s3)
	lla	a0,.LC49
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L347
.L336:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,855
	mv	a5,s5
	lla	a3,.LANCHOR0+264
	lla	a2,.LC1
	lla	a0,.LC45
	call	_printk
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	j	.L338
.L504:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,1302
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a5,228(s3)
	lw	a4,24(s3)
	lw	a3,20(s3)
	lw	a2,16(s3)
	lw	a1,12(s3)
	lla	a0,.LC54
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	bgtu	a5,s2,.L386
	lw	a1,8(s4)
	li	a4,1305
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a0,-220(s0)
	call	__extendsfdf2
	mv	s6,a0
	lw	a0,-224(s0)
	mv	s5,a1
	call	__extendsfdf2
	lw	a5,-192(s0)
	lw	a4,-176(s0)
	lw	a3,-168(s0)
	lw	a2,-172(s0)
	sw	a1,4(sp)
	lw	a1,-216(s0)
	mv	a6,s6
	mv	a7,s5
	sw	a0,0(sp)
	lla	a0,.LC55
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	bgtu	a5,s2,.L386
	lw	a1,8(s4)
	li	a4,1308
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a5,-244(s0)
	lw	a4,-248(s0)
	lw	a3,-236(s0)
	lw	a2,-228(s0)
	lw	a1,-180(s0)
	lla	a0,.LC56
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L386
.L472:
	lw	s7,268(sp)
	j	.L387
.L363:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1212
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a5,68(s8)
	lw	a4,24(s3)
	lw	a3,20(s3)
	and	a2,a5,s2
	slli	a2,a2,16
	srli	a5,a5,16
	and	a1,a5,s2
	srli	a2,a2,16
	lla	a0,.LC53
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a1,0(a5)
	j	.L362
.L512:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1188
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC50
	call	_printk
	j	.L354
.L506:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1345
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a4,380(s3)
	lw	a3,336(s3)
	lw	a2,332(s3)
	lw	a1,320(s3)
	lla	a0,.LC57
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L384
.L513:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,863
	lla	a3,.LANCHOR0+264
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a1,-1432(s2)
	lla	a0,.LC47
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L341
.L465:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1218
	lla	a3,.LANCHOR0+184
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a1,28(s8)
	lw	a3,20(s3)
	lla	a0,.LC28
	srli	a2,a1,16
	andi	a2,a2,2047
	andi	a1,a1,2047
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,20(s8)
	j	.L366
.L473:
	lw	s7,268(sp)
	j	.L349
	.size	SetIspRegister, .-SetIspRegister
	.align	1
	.globl	IspSetIspbeEnable
	.type	IspSetIspbeEnable, @function
IspSetIspbeEnable:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,308(a1)
	beq	a5,a2,.L515
	lw	a5,736(a1)
	beq	a5,zero,.L515
	li	a4,4096
	add	a5,a5,a4
	li	a4,1
	sw	a4,-1124(a5)
.L515:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	a2,308(a1)
	addi	sp,sp,16
	jr	ra
	.size	IspSetIspbeEnable, .-IspSetIspbeEnable
	.align	1
	.globl	IspSetIspbeEmbedEnable
	.type	IspSetIspbeEmbedEnable, @function
IspSetIspbeEmbedEnable:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	a2,312(a1)
	addi	sp,sp,16
	jr	ra
	.size	IspSetIspbeEmbedEnable, .-IspSetIspbeEmbedEnable
	.section	.rodata.str1.4
	.align	2
.LC58:
	.string	"%s: %s <%s:%u>: \033[40;31minput param invalid: %p\033[0m\n"
	.text
	.align	1
	.globl	IspSetIspbeTopConfig
	.type	IspSetIspbeTopConfig, @function
IspSetIspbeTopConfig:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L523
	beq	a1,zero,.L523
	addi	a0,a0,600
	li	a2,42
	call	memcpy
.L522:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L523:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L522
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1381
	mv	a5,a0
	lla	a3,.LANCHOR0+288
	lla	a2,.LC1
	lla	a0,.LC58
	call	_printk
	j	.L522
	.size	IspSetIspbeTopConfig, .-IspSetIspbeTopConfig
	.align	1
	.globl	IspSetIspbeSharpConfig
	.type	IspSetIspbeSharpConfig, @function
IspSetIspbeSharpConfig:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L531
	beq	a1,zero,.L531
	addi	a0,a0,642
	li	a2,770
	call	memcpy
.L530:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L531:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L530
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1395
	mv	a5,a0
	lla	a3,.LANCHOR0+312
	lla	a2,.LC1
	lla	a0,.LC58
	call	_printk
	j	.L530
	.size	IspSetIspbeSharpConfig, .-IspSetIspbeSharpConfig
	.align	1
	.globl	IspSetIspbeLdciConfig
	.type	IspSetIspbeLdciConfig, @function
IspSetIspbeLdciConfig:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L539
	beq	a1,zero,.L539
	addi	a0,a0,1412
	li	a2,156
	call	memcpy
.L538:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L539:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L538
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1409
	mv	a5,a0
	lla	a3,.LANCHOR0+336
	lla	a2,.LC1
	lla	a0,.LC58
	call	_printk
	j	.L538
	.size	IspSetIspbeLdciConfig, .-IspSetIspbeLdciConfig
	.section	.rodata.str1.4
	.align	2
.LC59:
	.string	"pIspInfo->colorFormat: %d, bLbcLossyComEnFlag1_5x: %d, 2x: %d, 2x5: %d"
	.align	2
.LC60:
	.string	"line_tar_bits_y: %u, line_tar_bits_c: %u, lbc_data_bytes: %u, buf_payload_est: %u"
	.text
	.align	1
	.globl	ProcessIspbeEmbedInfo
	.type	ProcessIspbeEmbedInfo, @function
ProcessIspbeEmbedInfo:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	addi	s0,sp,48
	lla	s9,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s9)
	li	a5,2
	lw	s2,120(a0)
	lw	s1,40(a1)
	lw	s5,44(a1)
	lw	s7,0(a1)
	mv	s4,a0
	mv	s3,a1
	mv	s8,a2
	bleu	a4,a5,.L559
.L547:
	li	a5,3
	bleu	s7,a5,.L560
	addi	a4,s7,-4
	bleu	a4,a5,.L561
	li	a5,19
	li	s6,0
	bne	s7,a5,.L549
	lbu	a5,394(s3)
	addi	s1,s1,31
	andi	s1,s1,-32
	beq	a5,zero,.L551
	li	a4,4096
	mv	a5,a4
	addi	a5,a5,-1056
	addi	a4,a4,-576
.L558:
	mul	a4,s1,a4
	li	a3,274878464
	addi	a3,a3,-557
	mul	a5,s1,a5
	srai	a2,a4,31
	mulh	s1,a4,a3
	srai	a4,a5,31
	mulh	s6,a5,a3
	srai	s1,s1,6
	sub	s1,s1,a2
	addi	s1,s1,511
	andi	s1,s1,-512
	srai	s6,s6,5
	sub	s6,s6,a4
	addi	s6,s6,511
	andi	s6,s6,-512
.L552:
	add	a5,s6,s1
	mul	s5,a5,s5
	lw	a4,0(s9)
	li	a5,2
	srli	s5,s5,4
	addi	s7,s5,1024
	bleu	a4,a5,.L562
.L555:
	lw	s6,28(s8)
	add	s6,s6,s7
	j	.L549
.L560:
	addi	s1,s1,15
	addi	s5,s5,15
	andi	s1,s1,-16
	andi	s5,s5,-16
	mul	s1,s1,s5
	lw	s6,32(s8)
	srli	s1,s1,1
	add	s6,s6,s1
.L549:
	lw	a0,316(s4)
	li	a2,4096
	addi	a2,a2,-2048
	li	a1,0
	call	memset
	lw	a0,316(s4)
	mv	a1,s6
	li	a2,1664
	call	memcpy
	lw	a3,232(s3)
	lw	a2,228(s3)
	lw	a1,316(s3)
	lw	a0,316(s4)
	call	IspBeEmbedApplyTransform
	lw	a2,304(s4)
	lw	a1,316(s4)
	mv	a0,s2
	li	a3,4
	call	__EncAdapterMemFlushCache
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
	li	a0,0
	addi	sp,sp,48
	jr	ra
.L561:
	addi	s1,s1,15
	addi	s5,s5,15
	andi	s1,s1,-16
	andi	s5,s5,-16
	mul	s1,s1,s5
	lw	s6,32(s8)
	add	s6,s6,s1
	j	.L549
.L551:
	lbu	a5,393(s3)
	beq	a5,zero,.L553
	li	a4,4096
	mv	a5,a4
	addi	a5,a5,-496
	addi	a4,a4,704
	j	.L558
.L553:
	lbu	a5,392(s3)
	beq	a5,zero,.L554
	li	a4,4096
	mv	a5,a4
	addi	a5,a5,1168
	addi	a4,a4,1264
	j	.L558
.L554:
	srai	a5,s1,3
	slli	s1,s1,3
	add	a5,a5,s1
	slli	s6,a5,1
	addi	s6,s6,511
	addi	a5,a5,511
	andi	s6,s6,-512
	andi	s1,a5,-512
	j	.L552
.L559:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1427
	lla	a3,.LANCHOR0+360
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lbu	a4,394(s3)
	lbu	a3,393(s3)
	lbu	a2,392(s3)
	lw	a1,0(s3)
	lla	a0,.LC59
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L547
.L562:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1459
	lla	a3,.LANCHOR0+360
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	mv	a4,s7
	mv	a3,s5
	mv	a2,s6
	mv	a1,s1
	lla	a0,.LC60
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L555
	.size	ProcessIspbeEmbedInfo, .-ProcessIspbeEmbedInfo
	.section	.rodata.str1.4
	.align	2
.LC61:
	.string	"UpdateIspOverlayInfo new"
	.align	2
.LC62:
	.string	"overlay info: blk_num = %d, argb_type = %d, invert_mode = %d, invert_threshold = %d"
	.align	2
.LC63:
	.string	"%s: %s <%s:%u>: \033[40;31mthe encoder do not support the set overlay argb[%d]\n\033[0m\n"
	.align	2
.LC64:
	.string	"reverse_unit_mb_w_minus1 = 0x%x, 0x%x"
	.align	2
.LC65:
	.string	"OverlayHeader[%d]: sx[%d],ex[%d],sy[%d],ey[%d],alpha_f[%d],alpha[%d]"
	.align	2
.LC66:
	.string	"OverlayHeader[%d]: cover_yuv[%d,%d,%d,%d],ol_type[%d],ol_addr[%p],bm_size[%d],force_reverse[%d], mb_w[%d,mb_h[%d]"
	.align	2
.LC67:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set start_mb[%d,%d, end_mb[%d, %d] is illegal\n\033[0m\n"
	.align	2
.LC68:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set extar_alpha[%d] is large than max extra_alpha[15]\n\033[0m\n"
	.align	2
.LC69:
	.string	"%s: %s <%s:%u>: \033[40;31mthe blk data buf is overrided at blk[%d]: %d+%d > %d, please check the total blk data\n\033[0m\n"
	.align	2
.LC70:
	.string	"copy the overlay data, size = %d"
	.align	2
.LC71:
	.string	"ol point info[%d]: startX[%d],endX[%d],startY[%d],endY[%d]"
	.align	2
.LC72:
	.string	"ol ctrl  info[%d]: offset[%d],bForceReverse[%d],bAlpha[%d],alpha[%d],bReverse[%d],bCover[%d],bLastBlk[%d]"
	.align	2
.LC73:
	.string	"ol fill  info[%d]: fillY[%d],fillU[%d],fillV[%d], revese_unit_w&h[%d, %d]"
	.text
	.align	1
	.globl	UpdateIspOverlayInfo_new
	.type	UpdateIspOverlayInfo_new, @function
UpdateIspOverlayInfo_new:
	addi	sp,sp,-144
	sw	s0,136(sp)
	sw	s2,128(sp)
	sw	s6,112(sp)
	sw	s9,100(sp)
	sw	s10,96(sp)
	addi	s0,sp,144
	sw	ra,140(sp)
	sw	s1,132(sp)
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s10)
	lw	a6, 736(tp)
	sw	a6, -68(s0)
	li	a6, 0
	li	s2,2
	sw	a3,-104(s0)
	sw	a4,-108(s0)
	mv	t1,a0
	mv	s9,a1
	mv	s6,a2
	bleu	a5,s2,.L564
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	li	s1,0
.L565:
	lbu	a5,0(s9)
	beq	a5,zero,.L613
	lw	a5,4(s9)
	li	a4,2
	bgtu	a5,a4,.L614
	sw	s7,108(sp)
	sw	a5,324(t1)
	sw	zero,328(t1)
	lbu	a4,0(s9)
	li	a5,4096
	add	a5,s9,a5
	sb	a4,340(t1)
	lw	a4,-1528(a5)
	sw	a4,384(t1)
	lw	a5,-1524(a5)
	sw	a5,388(t1)
	lbu	a5,0(s9)
	beq	a5,zero,.L602
	sw	s11,92(sp)
	li	a3,-16711680
	li	s11,-65536
	li	a4,16777216
	li	a5,-4194304
	addi	a2,s11,255
	addi	a3,a3,-1
	addi	a4,a4,-1
	addi	a5,a5,-1
	sw	s8,104(sp)
	addi	s2,s9,8
	mv	s11,s9
	lw	t3,-104(s0)
	sw	s3,124(sp)
	sw	s4,120(sp)
	sw	s5,116(sp)
	sw	a2,-88(s0)
	sw	a3,-92(s0)
	sw	a4,-96(s0)
	sw	a5,-100(s0)
	li	s7,0
	li	s8,0
	mv	s9,t1
	j	.L598
.L588:
	lw	a5,-72(s0)
	li	t5,2
	addi	s6,s6,16
	sw	a5,-4(s6)
	lw	a5,0(s10)
	bleu	a5,t5,.L615
.L599:
	lbu	a5,0(s11)
	addi	s8,s8,1
	addi	s2,s2,40
	ble	a5,s8,.L616
.L598:
	lw	a5,0(s10)
	li	s3,2
	bleu	a5,s3,.L617
.L600:
	lhu	s3,0(s2)
	li	a4,1023
	bgtu	s3,a4,.L574
	lhu	s4,2(s2)
	bgtu	s4,a4,.L574
	lhu	s5,4(s2)
	bgtu	s5,a4,.L574
	lhu	a5,6(s2)
	bgtu	a5,a4,.L574
	bgtu	s3,s4,.L574
	bgtu	s5,a5,.L574
	lw	a4,-88(s0)
	andi	s3,s3,0xff
	andi	s1,s1,-256
	or	s1,s1,s3
	andi	s4,s4,0xff
	and	s1,s1,a4
	slli	a4,s4,8
	or	s1,s1,a4
	lw	a4,-92(s0)
	andi	s5,s5,0xff
	slli	a5,a5,24
	and	s1,s1,a4
	slli	a4,s5,16
	or	s1,s1,a4
	lw	a4,-96(s0)
	and	s1,s1,a4
	or	s1,s1,a5
	sw	s1,0(s6)
	lbu	a5,0(s11)
	lbu	a4,8(s2)
	sw	zero,-72(s0)
	addi	a5,a5,-1
	sub	a5,a5,s8
	seqz	a5,a5
	slli	a5,a5,31
	sw	a5,-76(s0)
	beq	a4,zero,.L578
	lbu	a5,9(s2)
	li	a4,15
	bgtu	a5,a4,.L618
	lbu	a4,-73(s0)
	andi	a5,a5,15
	ori	a5,a5,16
	andi	a4,a4,-32
	or	a5,a5,a4
	sb	a5,-73(s0)
.L578:
	lw	a5,16(s2)
	li	a4,1
	beq	a5,a4,.L580
	li	a4,2
	beq	a5,a4,.L581
	bne	a5,zero,.L583
.L584:
	lw	a7,24(s2)
	lw	a4,-108(s0)
	lw	a5,0(s10)
	add	a6,s7,a7
	bgtu	a6,a4,.L619
	li	a4,2
	bleu	a5,a4,.L620
.L587:
	lw	a1,20(s2)
	mv	a0,t3
	mv	a2,a7
	sw	a6,-84(s0)
	call	memcpy
	lw	a5,-76(s0)
	slli	a4,s7,2
	li	a3,-4194304
	lw	a6,-84(s0)
	srli	a4,a4,10
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,-76(s0)
	lw	a5,-104(s0)
	addi	a6,a6,255
	andi	s7,a6,-256
	add	t3,a5,s7
.L583:
	lw	a4,28(s2)
	lw	a5,-76(s0)
	lw	a2,-100(s0)
	li	a3,1
	and	a4,a4,a3
	and	a5,a5,a2
	slli	a4,a4,22
	or	a5,a5,a4
	sw	a5,8(s6)
	lw	a2,16(s2)
	sw	a5,-76(s0)
	bne	a2,a3,.L588
	lbu	a5,10(s2)
	beq	a5,zero,.L589
	lbu	a3,11(s2)
	lbu	a4,12(s2)
	lbu	a5,13(s2)
	sb	a3,-72(s0)
	sb	a4,-71(s0)
	sb	a5,-70(s0)
	j	.L588
.L581:
	lw	a5,-76(s0)
	li	a4,536870912
	or	a5,a5,a4
	sw	a5,-76(s0)
	j	.L584
.L580:
	lw	a5,-76(s0)
	li	a4,1073741824
	or	a5,a5,a4
	sw	a5,-76(s0)
	j	.L583
.L574:
	lw	a4,0(s10)
	li	a5,6
	bleu	a4,a5,.L621
.L612:
	lw	s3,124(sp)
	lw	s4,120(sp)
	lw	s5,116(sp)
	lw	s7,108(sp)
	lw	s8,104(sp)
	lw	s11,92(sp)
.L570:
	li	a0,-1
.L563:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L622
	lw	ra,140(sp)
	lw	s0,136(sp)
	lw	s1,132(sp)
	lw	s2,128(sp)
	lw	s6,112(sp)
	lw	s9,100(sp)
	lw	s10,96(sp)
	addi	sp,sp,144
	jr	ra
.L589:
	lbu	a5,341(s9)
	beq	a5,zero,.L590
	lw	a0,364(s9)
	lw	t1,368(s9)
	lw	t2,372(s9)
	lw	a3,344(s9)
	lw	a7,348(s9)
	lw	a6,352(s9)
	lw	a4,356(s9)
	lw	t5,360(s9)
	lw	t0,376(s9)
.L591:
	lbu	a2,13(s2)
	lbu	a5,11(s2)
	lbu	a1,12(s2)
	mul	a0,a2,a0
	li	t6,4096
	addi	t6,t6,-2048
	mul	a4,a5,a4
	srai	a0,a0,6
	add	a0,a0,t6
	mul	a3,a5,a3
	srai	a4,a4,6
	sub	a4,a0,a4
	li	a0,255
	mul	t5,a1,t5
	srai	a3,a3,6
	mul	a7,a1,a7
	srai	t5,t5,6
	sub	a4,a4,t5
	srai	a4,a4,4
	not	t5,a4
	srai	t5,t5,31
	and	a4,a4,t5
	mul	a6,a2,a6
	srai	a7,a7,6
	add	a3,a3,a7
	addi	a3,a3,256
	srai	a6,a6,6
	add	a3,a3,a6
	srai	a3,a3,4
	sb	a3,-72(s0)
	ble	a4,a0,.L593
	mv	a4,a0
.L593:
	mul	a5,a5,t1
	li	a3,4096
	addi	a3,a3,-2048
	sb	a4,-71(s0)
	li	a4,255
	mul	a1,a1,t2
	srai	a5,a5,6
	add	a5,a5,a3
	mul	a2,a2,t0
	srai	a1,a1,6
	sub	a5,a5,a1
	srai	a2,a2,6
	sub	a5,a5,a2
	srai	a5,a5,4
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	ble	a5,a4,.L595
	mv	a5,a4
.L595:
	sb	a5,-70(s0)
	j	.L588
.L613:
	sw	zero,320(t1)
	li	a0,0
	j	.L563
.L590:
	li	a5,450
	li	a3,263
	li	a7,516
	li	a6,100
	li	a4,152
	li	t5,298
	li	t2,377
	li	t0,73
	mv	t1,a5
	sb	a2,341(s9)
	sw	a5,364(s9)
	sw	a5,368(s9)
	mv	a0,a5
	sw	a3,344(s9)
	sw	a7,348(s9)
	sw	a6,352(s9)
	sw	a4,356(s9)
	sw	t5,360(s9)
	sw	t2,372(s9)
	sw	t0,376(s9)
	j	.L591
.L616:
	lw	s3,124(sp)
	lw	s4,120(sp)
	lw	s5,116(sp)
	lw	s8,104(sp)
	lw	s11,92(sp)
	mv	t1,s9
.L571:
	li	a5,1
	sw	s7,328(t1)
	sw	a5,320(t1)
	lw	s7,108(sp)
	li	a0,0
	j	.L563
.L619:
	li	a4,6
	bgtu	a5,a4,.L612
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a5,-108(s0)
	mv	a6,s7
	li	a4,1656
	sw	a5,0(sp)
	lla	a3,.LANCHOR0+384
	mv	a5,s8
	lla	a2,.LC1
	lla	a0,.LC69
	call	_printk
	j	.L612
.L618:
	lw	a3,0(s10)
	li	a4,6
	bgtu	a3,a4,.L612
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+384
	li	a4,1620
	lla	a2,.LC1
	lla	a0,.LC68
	call	_printk
	j	.L612
.L602:
	li	s7,0
	j	.L571
.L614:
	lw	a3,0(s10)
	li	a4,6
	bgtu	a3,a4,.L570
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+384
	li	a4,1544
	lla	a2,.LC1
	lla	a0,.LC63
	call	_printk
	j	.L570
.L622:
	sw	s3,124(sp)
	sw	s4,120(sp)
	sw	s5,116(sp)
	sw	s7,108(sp)
	sw	s8,104(sp)
	sw	s11,92(sp)
	call	__stack_chk_fail
.L620:
	sw	t3,-116(s0)
	sw	a6,-112(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	a7,-84(s0)
	lw	a1,8(a5)
	li	a4,1660
	lla	a3,.LANCHOR0+384
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a7,-84(s0)
	lla	a0,.LC70
	mv	a1,a7
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	t3,-116(s0)
	lw	a6,-112(s0)
	lw	a7,-84(s0)
	j	.L587
.L564:
	sw	s3,124(sp)
	sw	a0,-84(s0)
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,8(s3)
	li	a4,1522
	lla	a3,.LANCHOR0+384
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC61
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s10)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	lw	t1,-84(s0)
	li	s1,0
	bleu	a5,s2,.L623
	lw	s3,124(sp)
	j	.L565
.L617:
	sw	t3,-84(s0)
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,1565
	lla	a3,.LANCHOR0+384
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a2,36(s2)
	lw	a1,32(s2)
	lla	a0,.LC64
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s10)
	lw	t3,-84(s0)
	bgtu	a5,s3,.L600
	lw	a1,8(s4)
	li	a4,1567
	lla	a3,.LANCHOR0+384
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lhu	a5,6(s2)
	lbu	a7,9(s2)
	lbu	a6,8(s2)
	lhu	a4,4(s2)
	lhu	a3,2(s2)
	lhu	a2,0(s2)
	mv	a1,s8
	lla	a0,.LC65
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s10)
	lw	t3,-84(s0)
	bgtu	a5,s3,.L600
	lw	a1,8(s4)
	li	a4,1571
	lla	a3,.LANCHOR0+384
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a2,36(s2)
	lw	t5,32(s2)
	lw	a0,28(s2)
	lw	a1,24(s2)
	lw	a7,20(s2)
	lw	a6,16(s2)
	lbu	a5,13(s2)
	lbu	a4,12(s2)
	lbu	a3,11(s2)
	sw	a2,12(sp)
	lbu	a2,10(s2)
	sw	t5,8(sp)
	sw	a0,4(sp)
	sw	a1,0(sp)
	lla	a0,.LC66
	mv	a1,s8
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	t3,-84(s0)
	j	.L600
.L621:
	li	a6,40
	mul	a6,s8,a6
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1585
	mv	a5,s3
	lla	a3,.LANCHOR0+384
	lla	a2,.LC1
	lla	a0,.LC67
	add	s9,s11,a6
	lhu	t1,14(s9)
	lhu	a7,10(s9)
	lhu	a6,12(s9)
	sw	t1,0(sp)
	call	_printk
	j	.L612
.L623:
	lw	a1,8(s3)
	li	a4,1532
	lla	a3,.LANCHOR0+384
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	li	a5,4096
	add	a5,s9,a5
	lw	a4,-1524(a5)
	lw	a3,-1528(a5)
	lw	a2,4(s9)
	lbu	a1,0(s9)
	lla	a0,.LC62
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	t1,-84(s0)
	lw	s3,124(sp)
	j	.L565
.L615:
	sw	t3,-84(s0)
	lla	t6,CDC_LOG_LEVEL_NAME
	lw	a1,8(t6)
	li	a4,1692
	lla	a3,.LANCHOR0+384
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	mv	a5,s5
	mv	a4,s5
	mv	a3,s4
	mv	a2,s3
	mv	a1,s8
	lla	a0,.LC71
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s10)
	li	t5,2
	lw	t3,-84(s0)
	lla	t6,CDC_LOG_LEVEL_NAME
	bgtu	a5,t5,.L599
	lw	a1,8(t6)
	li	a4,1695
	lla	a3,.LANCHOR0+384
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a2,-76(s0)
	mv	a1,s8
	lla	a0,.LC72
	srli	t0,a2,31
	srli	a7,a2,30
	srli	a6,a2,29
	srli	a5,a2,28
	srli	a4,a2,24
	srli	a3,a2,22
	slli	a2,a2,10
	andi	a5,a5,1
	sw	t0,0(sp)
	andi	a7,a7,1
	andi	a6,a6,1
	andi	a4,a4,15
	andi	a3,a3,1
	srli	a2,a2,10
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s10)
	li	t5,2
	lw	t3,-84(s0)
	lla	t6,CDC_LOG_LEVEL_NAME
	bgtu	a5,t5,.L599
	lw	a1,8(t6)
	li	a4,1699
	lla	a3,.LANCHOR0+384
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a6,-72(s0)
	lbu	a4,-70(s0)
	lbu	a3,-71(s0)
	lbu	a2,-72(s0)
	srli	a5,a6,24
	andi	a5,a5,15
	srli	a6,a6,28
	mv	a1,s8
	lla	a0,.LC73
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	t3,-84(s0)
	j	.L599
	.size	UpdateIspOverlayInfo_new, .-UpdateIspOverlayInfo_new
	.align	1
	.globl	UpdateIspOverlayInfo
	.type	UpdateIspOverlayInfo, @function
UpdateIspOverlayInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	t3,a3
	sw	t3,332(a0)
	mv	a3,a4
	sw	a5,336(a0)
	mv	a4,a7
	sw	a6,380(a0)
	call	UpdateIspOverlayInfo_new
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	UpdateIspOverlayInfo, .-UpdateIspOverlayInfo
	.section	.rodata.str1.4
	.align	2
.LC74:
	.string	"%s: %s <%s:%u>: \033[40;31merror param, bPause = %d\033[0m\n"
	.align	2
.LC75:
	.string	"isp->bPause = %d"
	.text
	.align	1
	.globl	ispSetupPause
	.type	ispSetupPause, @function
ispSetupPause:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	lw	a4,56(a1)
	li	a5,1
	lw	s2,0(a4)
	bleu	a2,a5,.L633
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s1)
	li	a5,6
	bleu	a4,a5,.L634
.L630:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
.L633:
	li	a5,4096
	add	a5,s2,a5
	sw	a2,-1472(a5)
	lla	s1,CDC_GLOBAL_LOG_LEVEL
.L628:
	lw	a4,0(s1)
	li	a5,2
	bgtu	a4,a5,.L630
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-2022
	lla	a3,.LANCHOR0+412
	lla	a2,.LC1
	li	s1,4096
	lla	a0,.LC3
	call	_printk
	add	s2,s2,s1
	lw	a1,-1472(s2)
	lla	a0,.LC75
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L630
.L634:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,a2
	addi	a4,a4,-2024
	lla	a3,.LANCHOR0+412
	lla	a2,.LC1
	lla	a0,.LC74
	call	_printk
	j	.L628
	.size	ispSetupPause, .-ispSetupPause
	.section	.rodata.str1.4
	.align	2
.LC76:
	.string	"%s: %s <%s:%u>: \033[40;31mtime out when wait [csiCurFrameAddr == 0]\033[0m\n"
	.align	2
.LC77:
	.string	"%s: %s <%s:%u>: force exit when wait [csiCurFrameAddr == 0] as the status is pause, loopCnt = %d\n"
	.align	2
.LC78:
	.string	"csi online info: senId = %d, bk_id = %d, frameCnt = %d, addr = 0x%x"
	.align	2
.LC79:
	.string	"csi online info: csiSensorId = %d, csiBkDone = %d, csiBkError = %d"
	.align	2
.LC80:
	.string	"reset frameCnt: senId = %d, bk_id = %d, frameCnt = %d, addr = 0x%x"
	.align	2
.LC81:
	.string	"addr 0x%x frame cnt(ve%u-csi%u)"
	.align	2
.LC82:
	.string	"%s: %s <%s:%u>: stitch startup: frame cnt +%d, start from cnt=%u, addr=0x%x\n"
	.align	2
.LC83:
	.string	"%s: %s <%s:%u>: stitch tearing risk: use safe frame! s%d_diffCnt=%d(cnt=%u), s%d_diffCnt=%d(cnt=%u), preVeCnt=%d, veCurEnc=%u, addr=0x%x\n"
	.align	2
.LC84:
	.string	"%s: %s <%s:%u>: maybe some error case, diffCnt = %d, preVeCnt = %d, csiCnt = %d, shareBufNum = %d\n"
	.align	2
.LC85:
	.string	"get new csi frame addr"
	.align	2
.LC86:
	.string	"%s: %s <%s:%u>: \033[40;31mtime out when get new CsiFrameAddr, cnt = %d, %d\033[0m\n"
	.align	2
.LC87:
	.string	"csiCnt = %d, preVeCnt = %d, diffCnt = %d"
	.align	2
.LC88:
	.string	"s-%d,bk-%d: csiCnt = %d, oriCnt = %d, preVeCnt = %d"
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: nOnlineDropFrameNum = %d, curCnt = %d, preVeCnt = %d, diffCnt = %d\n"
	.align	2
.LC90:
	.string	"%s: %s <%s:%u>: \033[40;31m[s%u-bk%u]error case: ve_addr is null: 0x%x, please debug it\033[0m\n"
	.align	2
.LC91:
	.string	"isp->ol_exp_time %d"
	.text
	.align	1
	.globl	ispGetOnlineParam
	.type	ispGetOnlineParam, @function
ispGetOnlineParam:
	addi	sp,sp,-192
	sw	s0,184(sp)
	sw	s2,176(sp)
	addi	s0,sp,192
	sw	s3,172(sp)
	sw	s6,160(sp)
	sw	s8,152(sp)
	sw	s9,148(sp)
	sw	ra,188(sp)
	sw	s1,180(sp)
	sw	s4,168(sp)
	sw	s5,164(sp)
	sw	s7,156(sp)
	sw	s10,144(sp)
	lw	s5,56(a1)
	lw	a2, 736(tp)
	sw	a2, -68(s0)
	li	a2, 0
	lw	a3,20(a1)
	lw	s1,0(s5)
	lw	a4,24(a1)
	mv	s2,a0
	lw	a2,576(s1)
	li	s6,1000
	mv	s3,a1
	li	s8,4096
	addi	a1,s0,-132
	mv	a0,s2
	addi	s6,s6,-1
	lw	s7,4(s1)
	lw	s4,4(s5)
	sw	a3,-132(s0)
	sw	zero,-124(s0)
	sw	a4,-128(s0)
	sw	zero,-120(s0)
	sw	zero,-116(s0)
	sw	zero,-112(s0)
	sw	zero,-108(s0)
	sw	zero,-104(s0)
	add	s8,s1,s8
	li	s9,1
	call	vcsGetCsiOnlineInfo
	beq	s6,zero,.L811
.L636:
	lw	a5,-1472(s8)
	beq	a5,s9,.L812
	lw	a5,-108(s0)
	beq	a5,zero,.L642
.L646:
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s10)
	li	s6,2
	bleu	a5,s6,.L813
.L647:
	lw	s9,572(s1)
	lw	a5,-104(s0)
	li	a4,1
	sw	s9,-148(s0)
	beq	a5,a4,.L814
.L648:
	lw	a2,576(s1)
	li	a5,1
	lw	s8,-124(s0)
	beq	a2,a5,.L650
	lw	a4,752(s4)
	bne	a4,zero,.L815
	lw	a3,-148(s0)
	li	a4,-1
	lw	a5,580(s1)
	beq	a3,a4,.L745
	sub	s6,s8,a3
	sw	s6,-152(s0)
.L676:
	bge	s6,zero,.L672
	addi	a4,s6,256
	sw	a4,-152(s0)
	j	.L672
.L642:
	li	a2,2
	li	a1,1010
	li	a0,1000
	call	usleep_range_state
	lw	a5,-108(s0)
	bne	a5,zero,.L646
	lw	a2,576(s1)
	addi	a1,s0,-132
	mv	a0,s2
	addi	s6,s6,-1
	call	vcsGetCsiOnlineInfo
	bne	s6,zero,.L636
.L811:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L816
.L638:
	li	a0,-1
.L635:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L817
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
	addi	sp,sp,192
	jr	ra
.L812:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L638
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	mv	a5,s6
	addi	a4,a4,-1886
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC77
	call	_printk
	j	.L638
.L814:
	lw	a3,0(s10)
	li	a1,-1
	sw	a1,572(s1)
	li	a4,2
	bleu	a3,a4,.L649
	lw	a2,576(s1)
	lw	s8,-124(s0)
	beq	a2,a5,.L650
	lw	a5,752(s4)
	bne	a5,zero,.L651
	lw	a5,580(s1)
	sw	a1,-148(s0)
	sw	zero,-152(s0)
.L672:
	li	s6,1
	beq	a5,s6,.L666
	lw	a5,584(s1)
	beq	a5,s6,.L666
	lw	a1,-108(s0)
	mv	a0,s1
	call	updateOnlineValidCsiFrameAddr
	lw	a5,-152(s0)
	beq	a5,zero,.L818
	lw	a5,-152(s0)
	beq	a5,s6,.L692
	lw	a4,-152(s0)
	li	a5,2
	beq	a4,a5,.L819
	lw	a5,16(s3)
	beq	a5,s6,.L700
	lw	a4,0(s10)
	li	a5,5
	bleu	a4,a5,.L820
.L700:
	lw	s6,-108(s0)
	mv	t3,s8
.L695:
	lw	a5,16(s5)
	beq	a5,zero,.L689
	lw	a5,596(s1)
	bne	a5,zero,.L821
.L689:
	lw	a4,0(s10)
	li	a5,2
	bgtu	a4,a5,.L708
	sw	t3,-156(s0)
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,4096
	addi	a4,a4,-1762
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a3,-152(s0)
	lw	a2,-148(s0)
	mv	a1,s8
	lla	a0,.LC87
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	t3,-156(s0)
.L658:
	lw	a4,0(s10)
	li	a5,2
	bgtu	a4,a5,.L708
	sw	t3,-148(s0)
	lw	a1,8(s2)
	li	a4,4096
	addi	a4,a4,-1760
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	t3,-148(s0)
	lw	a5,572(s1)
	lw	a4,-124(s0)
	lw	a2,24(s3)
	lw	a1,20(s3)
	mv	a3,t3
	lla	a0,.LC88
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	t3,-148(s0)
	j	.L708
.L650:
	lw	a5,16(s5)
	addi	t3,s8,1
	bne	a5,zero,.L822
.L655:
	li	a5,255
	bleu	t3,a5,.L656
	addi	t3,t3,-256
.L656:
	lw	a4,0(s10)
	li	a5,2
	lw	s6,-108(s0)
	bleu	a4,a5,.L823
.L708:
	lw	a5,576(s1)
	lbu	a4,119(s1)
	li	a3,4
	addi	a5,a5,-1
	andi	a4,a4,-16
	andi	a5,a5,7
	or	a5,a5,a4
	sb	a3,116(s1)
	sb	t3,118(s1)
	sb	a5,119(s1)
	lw	a4,64(s3)
	lw	a5,116(s1)
	li	a3,-268435456
	addi	a3,a3,-1
	andi	a4,a4,1
	slli	a4,a4,28
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,116(s1)
	lw	a4,20(s3)
	li	a3,-61440
	addi	a3,a3,-1
	andi	a4,a4,15
	and	a5,a5,a3
	slli	a4,a4,12
	or	a5,a5,a4
	sw	a5,116(s1)
	lw	a4,24(s3)
	li	a3,-4096
	addi	a3,a3,255
	andi	a4,a4,15
	and	a5,a5,a3
	slli	a4,a4,8
	or	a5,a5,a4
	sw	a5,116(s1)
	sw	a5,60(s7)
	li	a5,-1
	beq	s9,a5,.L711
	sub	a3,t3,s9
	bge	a3,zero,.L712
	addi	a3,a3,256
.L712:
	li	a4,1
	ble	a3,a4,.L711
	lw	a5,16(s5)
	bne	a5,zero,.L711
	li	a2,4096
	add	a2,s1,a2
	lw	a5,-1480(a2)
	addi	a5,a5,-1
	add	a5,a5,a3
	sw	a5,-1480(a2)
	lw	a2,16(s3)
	beq	a2,a4,.L824
.L714:
	lw	a2,0(s10)
	li	a4,5
	bleu	a2,a4,.L825
.L711:
	sw	t3,572(s1)
	beq	s6,zero,.L826
	lw	a5,24(s3)
	lw	a0,20(s3)
	li	a1,0
	slli	a5,a5,2
	add	a0,a5,a0
	call	vin_isp_get_exp_time_special
	li	s2,4096
	lw	a4,0(s10)
	add	s2,s1,s2
	sw	a0,-1476(s2)
	li	a5,2
	bleu	a4,a5,.L827
.L716:
	lw	a5,12(s4)
	lw	a4,16(s4)
	lw	a1,0(s3)
	addi	a3,a5,15
	addi	a4,a4,15
	andi	a3,a3,-16
	andi	a4,a4,-16
	mul	a4,a4,a3
	lw	a2,0(s4)
	srli	a0,a4,2
	beq	a1,zero,.L717
	lw	a1,64(s3)
	lw	a3,752(s4)
	beq	a1,zero,.L718
	addi	a6,a2,-2
	beq	a3,zero,.L719
	lw	t1,760(s4)
	li	a7,1
	beq	t1,a7,.L828
	srli	a1,a5,1
	neg	a3,a1
	sw	a3,200(s4)
	bleu	a6,a7,.L829
	sub	a5,a4,a1
	mv	a1,a5
	bleu	a2,a7,.L722
.L724:
	sw	zero,200(s4)
	li	a1,0
	li	a5,0
	li	a3,0
	j	.L722
.L717:
	sw	s6,200(s4)
	addi	a5,a2,-6
	li	a6,1
	add	a1,s6,a4
	bleu	a5,a6,.L830
	addi	a2,a2,-2
	mv	a5,a1
	mv	a3,s6
	bgtu	a2,a6,.L722
	add	a5,a1,a0
.L722:
	lbu	a4,748(s4)
	sw	a1,204(s4)
	sw	a5,208(s4)
	beq	a4,zero,.L732
	lw	a5,744(s4)
	sub	a5,a5,s6
	sw	a5,204(s4)
	sw	a5,208(s4)
.L732:
	lw	a2,232(s4)
	li	a4,1
	bne	a2,a4,.L733
	lw	a2,552(s1)
	lw	a4,204(s4)
	add	a3,a3,a2
	sw	a3,200(s4)
	lw	a2,556(s1)
	add	a4,a4,a2
	sw	a4,204(s4)
	lw	a4,560(s1)
	add	a5,a5,a4
	sw	a5,208(s4)
.L733:
	add	a5,a5,a0
	srli	a5,a5,2
	sw	a5,224(s4)
	sw	a3,120(s7)
	lw	a5,204(s4)
	sw	a5,124(s7)
	lw	a5,208(s4)
	sw	a5,128(s7)
	lbu	a0,118(s1)
	j	.L635
.L718:
	beq	a3,zero,.L717
	lw	a6,760(s4)
	li	a1,1
	addi	a7,a2,-2
	beq	a6,a1,.L831
	srli	a5,a5,1
	sub	a3,s6,a5
	sw	a3,200(s4)
	bleu	a7,a1,.L832
	bleu	a2,a1,.L833
.L729:
	sw	s6,200(s4)
	mv	a1,s6
	mv	a5,s6
	mv	a3,s6
	j	.L722
.L815:
	lw	a3,-148(s0)
	li	a4,-1
	beq	a3,a4,.L651
	lw	a4,580(s1)
	beq	a4,a5,.L666
	lw	a4,584(s1)
	bne	a4,a5,.L794
.L666:
	lw	a1,-108(s0)
	mv	a0,s1
	call	updateOnlineValidCsiFrameAddr
.L692:
	li	a5,1
	lw	s6,-108(s0)
	mv	t3,s8
	sw	a5,-152(s0)
	j	.L695
.L818:
	lw	s6,588(s1)
	lw	a5,-108(s0)
	addi	t3,s8,1
	bne	s6,zero,.L809
.L699:
	lw	s6,592(s1)
	beq	s6,zero,.L696
	bne	a5,s6,.L695
.L696:
	sw	s11,140(sp)
	lw	a4,0(s10)
	li	a5,2
	bleu	a4,a5,.L834
.L701:
	li	s11,4096
	add	s11,s1,s11
	li	s6,1000
	j	.L705
.L837:
	lw	a5,-1472(s11)
	li	a4,1
	beq	a5,a4,.L835
	li	a2,2
	li	a1,1010
	li	a0,1000
	call	usleep_range_state
.L705:
	lw	a2,576(s1)
	addi	a1,s0,-132
	mv	a0,s2
	addi	s6,s6,-1
	call	vcsGetCsiOnlineInfo
	beq	s6,zero,.L836
	lw	t3,-124(s0)
	beq	t3,s8,.L837
	lw	s6,-108(s0)
	mv	a0,s1
	sw	t3,-156(s0)
	mv	a1,s6
	call	updateOnlineValidCsiFrameAddr
	lw	t3,-156(s0)
	lw	s11,140(sp)
	j	.L695
.L819:
	lw	s6,588(s1)
	lw	a5,-108(s0)
	addi	t3,s8,-1
	beq	s6,zero,.L699
.L809:
	beq	a5,s6,.L699
	j	.L695
.L830:
	srli	a4,a4,1
	add	a5,a4,a1
	mv	a3,s6
	j	.L722
.L719:
	li	a5,1
	bleu	a6,a5,.L838
	bleu	a2,a5,.L839
	sw	zero,200(s4)
	li	a1,0
	li	a5,0
	j	.L722
.L822:
	addi	a0,s5,16
	call	get_increment
	add	t3,a0,s8
	j	.L655
.L794:
	lw	a5,-148(s0)
	sw	s11,140(sp)
	sub	s6,s8,a5
	sw	s6,-152(s0)
	mv	s11,s6
	bge	s6,zero,.L671
	addi	s11,s6,256
.L671:
	lw	a5,20(s3)
	lw	a3,24(s3)
	addi	a1,s0,-100
	xori	a4,a5,1
	mv	a0,s2
	sw	a3,-96(s0)
	sw	zero,-92(s0)
	sw	a4,-100(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	vcsGetCsiOnlineInfo
	mv	a3,a0
	beq	a0,zero,.L840
	li	a5,1
	li	a3,0
	ble	s11,a5,.L803
.L673:
	mv	a5,a3
	bge	a3,s11,.L682
	mv	a5,s11
.L682:
	li	a4,2
	beq	a5,a4,.L681
.L679:
	lw	a2,-148(s0)
	li	a4,255
	addi	a5,a2,2
	bleu	a5,a4,.L683
	addi	a5,a2,-254
.L683:
	mv	t3,s8
	bgeu	s8,a5,.L680
	mv	t3,a5
.L680:
	lw	a1,-108(s0)
	mv	a0,s1
	sw	t3,-156(s0)
	sw	a3,-152(s0)
	call	updateOnlineValidCsiFrameAddr
	lw	t3,-156(s0)
	lw	s6,-108(s0)
	lw	a3,-152(s0)
	xor	a5,s8,t3
	andi	a5,a5,1
	beq	a5,zero,.L687
	lw	a5,588(s1)
	beq	a5,zero,.L688
	bne	a5,s6,.L744
.L688:
	lw	a5,592(s1)
	bne	a5,zero,.L744
.L687:
	lw	a4,0(s10)
	li	a5,3
	bleu	a4,a5,.L841
	lw	s11,140(sp)
	j	.L708
.L831:
	srli	a5,a4,1
	sub	a3,s6,a5
	sw	a3,200(s4)
	bleu	a7,a6,.L842
	bgtu	a2,a6,.L729
.L806:
	add	a5,a5,s6
	mv	a1,a5
	j	.L722
.L838:
	sw	zero,200(s4)
	add	a5,a4,a0
	mv	a1,a4
	j	.L722
.L828:
	srli	a1,a4,1
	neg	a3,a1
	sw	a3,200(s4)
	bleu	a6,t1,.L843
	mv	a5,a1
	bgtu	a2,t1,.L724
	j	.L722
.L744:
	mv	s6,a5
	j	.L687
.L824:
	lw	a4,68(s3)
	beq	a4,zero,.L711
	j	.L714
.L821:
	addi	a0,s5,16
	sw	t3,-156(s0)
	call	get_increment
	addi	a4,a0,-1
	srli	a3,a4,31
	lw	t3,-156(s0)
	add	a5,a4,a3
	andi	a5,a5,1
	addi	a5,a5,-1
	lw	s6,-108(s0)
	add	t3,t3,a4
	bne	a5,a3,.L689
	lw	a5,588(s1)
	beq	a5,zero,.L706
	bne	a5,s6,.L746
.L706:
	lw	a5,592(s1)
	beq	a5,zero,.L747
	sub	s6,a5,s6
	snez	s6,s6
	neg	s6,s6
	and	s6,a5,s6
	j	.L689
.L651:
	li	a5,2
	beq	a2,a5,.L844
	lw	a4,580(s1)
	li	a5,1
	beq	a4,a5,.L740
	lw	a4,584(s1)
	beq	a4,a5,.L740
	lw	a4,20(s3)
	lw	a3,24(s3)
	addi	a1,s0,-100
	xori	a4,a4,1
	mv	a0,s2
	sw	zero,-92(s0)
	sw	a4,-100(s0)
	sw	a3,-96(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	vcsGetCsiOnlineInfo
	sw	a0,-152(s0)
	beq	a0,zero,.L845
	li	a4,-1
	lw	a5,580(s1)
	sw	a4,-148(s0)
	sw	zero,-152(s0)
	j	.L672
.L835:
	lw	a4,0(s10)
	li	a5,5
	bleu	a4,a5,.L846
.L802:
	lw	s11,140(sp)
	j	.L638
.L681:
	lw	a4,-148(s0)
	li	a5,255
	addi	t3,a4,1
	bleu	t3,a5,.L684
	addi	t3,a4,-255
.L684:
	li	a5,2
	bne	s11,a5,.L680
	bne	a3,s11,.L680
	bgeu	t3,s8,.L680
	mv	t3,s8
	j	.L680
.L832:
	slli	a2,a4,2
	add	a2,a2,a4
	srli	a2,a2,2
	sub	a1,a4,a5
	sub	a2,a2,a5
	add	a5,a2,s6
	add	a1,a1,s6
	j	.L722
.L840:
	lw	a5,-76(s0)
	bne	a5,zero,.L675
	li	a5,1
	bgt	s11,a5,.L673
	lw	a5,580(s1)
	lw	s11,140(sp)
	j	.L676
.L829:
	slli	a5,a4,2
	add	a5,a5,a4
	srli	a5,a5,2
	sub	a5,a5,a1
	sub	a1,a4,a1
	j	.L722
.L839:
	mv	a1,a4
	sw	zero,200(s4)
	mv	a5,a4
	j	.L722
.L833:
	sub	a5,a4,a5
	j	.L806
.L842:
	slli	a2,a4,1
	add	a4,a2,a4
	srli	a4,a4,2
	add	a1,s6,a5
	add	a5,a4,s6
	j	.L722
.L675:
	lw	a3,-92(s0)
	lw	a5,-148(s0)
	sub	a3,a3,a5
	bge	a3,zero,.L677
	addi	a3,a3,256
.L677:
	li	a5,1
	bgt	s11,a5,.L673
	ble	a3,a5,.L803
	li	a5,2
	bne	a3,a5,.L679
	lw	a4,-148(s0)
	li	a5,255
	addi	t3,a4,1
	bleu	t3,a5,.L680
	addi	t3,a4,-255
	j	.L680
.L740:
	li	a5,-1
	sw	a5,-148(s0)
	j	.L666
.L836:
	lw	a4,0(s10)
	li	a5,6
	bgtu	a4,a5,.L802
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a5,-124(s0)
	li	a4,4096
	mv	a6,s8
	addi	a4,a4,-1790
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC86
	call	_printk
	lw	s11,140(sp)
	j	.L638
.L826:
	lw	a4,0(s10)
	li	a5,6
	bgtu	a4,a5,.L638
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a6,24(s3)
	lw	a5,20(s3)
	li	a4,4096
	addi	a4,a4,-1723
	li	a7,0
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC90
	call	_printk
	j	.L638
.L844:
	add	t3,s8,a5
	li	a5,255
	bleu	t3,a5,.L662
	addi	t3,s8,-254
.L662:
	lw	a1,-108(s0)
	mv	a0,s1
	sw	t3,-148(s0)
	call	updateOnlineValidCsiFrameAddr
	lw	a4,0(s10)
	li	a5,5
	lw	s6,-108(s0)
	lw	t3,-148(s0)
	bgtu	a4,a5,.L708
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	mv	a6,t3
	li	a5,2
	addi	a4,a4,-2000
	mv	a7,s6
	lla	a3,.LANCHOR0+448
	lla	a2,.LC1
	lla	a0,.LC82
	sw	t3,-152(s0)
	call	_printk
	li	a5,-1
	lw	t3,-152(s0)
	sw	a5,-148(s0)
	sw	zero,-152(s0)
	j	.L689
.L843:
	slli	a5,a4,1
	add	a5,a5,a4
	srli	a5,a5,2
	j	.L722
.L747:
	li	s6,0
	j	.L689
.L845:
	li	a4,-1
	lw	a5,580(s1)
	sw	a4,-148(s0)
	j	.L672
.L745:
	sw	zero,-152(s0)
	j	.L672
.L803:
	lw	a5,580(s1)
	lw	s11,140(sp)
	sw	s6,-152(s0)
	j	.L676
.L817:
	sw	s11,140(sp)
	call	__stack_chk_fail
.L746:
	mv	s6,a5
	j	.L689
.L841:
	lw	a0,-92(s0)
	lw	a2,-100(s0)
	lw	a6,-148(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,20(s3)
	li	a4,4096
	sw	t3,16(sp)
	sw	a6,12(sp)
	sw	a3,4(sp)
	mv	a6,s11
	sw	a0,8(sp)
	sw	a2,0(sp)
	sw	s6,20(sp)
	addi	a4,a4,-1931
	mv	a7,s8
	lla	a3,.LANCHOR0+448
	lla	a2,.LC1
	lla	a0,.LC83
	sw	t3,-152(s0)
	call	_printk
	lw	t3,-152(s0)
	lw	s11,140(sp)
	sw	zero,-152(s0)
	j	.L689
.L816:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1890
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC76
	call	_printk
	j	.L638
.L825:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	sw	a3,0(sp)
	mv	a6,t3
	mv	a7,s9
	addi	a4,a4,-1730
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC89
	sw	t3,-148(s0)
	call	_printk
	lw	t3,-148(s0)
	j	.L711
.L823:
	sw	t3,-148(s0)
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,4096
	addi	a4,a4,-1841
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	t3,-148(s0)
	lw	a3,-124(s0)
	mv	a1,s7
	mv	a2,t3
	lla	a0,.LC81
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	t3,-148(s0)
	j	.L658
.L820:
	lw	a5,576(s1)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lw	a6,-148(s0)
	sw	a5,0(sp)
	lw	a5,-152(s0)
	li	a4,4096
	addi	a4,a4,-1804
	mv	a7,s8
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC84
	call	_printk
	j	.L700
.L813:
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,8(s8)
	li	a4,4096
	addi	a4,a4,-1880
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a4,-108(s0)
	lw	a3,-124(s0)
	lw	a2,-128(s0)
	lw	a1,-132(s0)
	lla	a0,.LC78
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s10)
	bgtu	a5,s6,.L647
	lw	a1,8(s8)
	li	a4,4096
	addi	a4,a4,-1878
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a3,-112(s0)
	lw	a2,-116(s0)
	lw	a1,-120(s0)
	lla	a0,.LC79
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L647
.L834:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1796
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC85
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L701
.L846:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	mv	a5,s6
	addi	a4,a4,-1783
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC77
	call	_printk
	lw	s11,140(sp)
	j	.L638
.L827:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1717
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a1,-1476(s2)
	lla	a0,.LC91
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L716
.L649:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1871
	lla	a3,.LANCHOR0+428
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a4,-108(s0)
	lw	a3,-124(s0)
	lw	a2,-128(s0)
	lw	a1,-132(s0)
	lla	a0,.LC80
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,572(s1)
	sw	a5,-148(s0)
	j	.L648
	.size	ispGetOnlineParam, .-ispGetOnlineParam
	.section	.rodata.str1.4
	.align	2
.LC92:
	.string	"** encpp online-cfg : 0x%x"
	.align	2
.LC93:
	.string	"%s: %s <%s:%u>: \033[40;31mencpp reg invalid\033[0m\n"
	.text
	.align	1
	.globl	ispUpdateOnlineParam
	.type	ispUpdateOnlineParam, @function
ispUpdateOnlineParam:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	ra,76(sp)
	sw	s6,48(sp)
	addi	s0,sp,80
	lw	a5,56(a1)
	lw	t1,0(a5)
	lw	s6,4(a5)
	lw	t5,120(t1)
	beq	a3,zero,.L848
	sw	s5,52(sp)
	li	s5,29421568
	mv	a6,s5
	sw	s8,40(sp)
	sw	s10,32(sp)
	mv	s8,s5
	mv	s10,s5
	sw	s11,28(sp)
	mv	s11,s5
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s7,44(sp)
	sw	s9,36(sp)
	mv	s4,a3
	mv	s9,a1
	mv	a7,a2
	mv	s7,a4
	addi	s5,s5,-1416
	addi	s8,s8,-1412
	addi	s10,s10,12
	addi	s11,s11,-1408
	addi	a6,a6,-1476
	addi	s1,a2,4
	li	s2,0
	li	s3,0
	lla	t4,CDC_GLOBAL_LOG_LEVEL
	li	t3,2
	j	.L859
.L849:
	beq	a5,s8,.L877
	beq	a5,s10,.L878
	beq	a5,s11,.L879
	beq	a5,a6,.L880
.L852:
	addi	s2,s2,2
	addi	s1,s1,8
	bleu	s4,s2,.L881
.L859:
	lw	a5,-4(s1)
	bne	a5,s5,.L849
	lw	a5,200(s6)
	sw	a5,0(s1)
	bne	s7,zero,.L857
	lw	a4,16(s9)
	li	a5,1
	bne	a4,a5,.L857
	lw	a5,412(s6)
	sw	a5,0(s1)
.L857:
	addi	s3,s3,1
	li	a5,4
	bleu	s3,a5,.L852
.L863:
	slli	a2,s4,2
	mv	a0,t5
	mv	a1,a7
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
	li	a0,0
.L847:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s6,48(sp)
	addi	sp,sp,80
	jr	ra
.L877:
	lw	a5,204(s6)
	sw	a5,0(s1)
	bne	s7,zero,.L857
.L875:
	lw	a4,16(s9)
	li	a5,1
	bne	a4,a5,.L857
	lw	a5,416(s6)
	sw	a5,0(s1)
	j	.L857
.L878:
	lw	a4,224(s6)
	addi	s3,s3,1
	li	a5,4
	sw	a4,0(s1)
	bgtu	s3,a5,.L863
	addi	s2,s2,2
	addi	s1,s1,8
	bgtu	s4,s2,.L859
.L881:
	li	a5,3
	bgtu	s3,a5,.L863
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
.L848:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L882
	li	a0,-1
	j	.L847
.L879:
	lw	a5,208(s6)
	sw	a5,0(s1)
	bne	s7,zero,.L857
	j	.L875
.L880:
	lw	a5,0(t4)
	bleu	a5,t3,.L883
.L858:
	addi	a5,s2,1
	sw	a5,80(s9)
	lw	a5,116(t1)
	addi	s3,s3,1
	li	a4,4
	sw	a5,84(s9)
	sw	a5,0(s1)
	bleu	s3,a4,.L852
	j	.L863
.L882:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1591
	lla	a3,.LANCHOR0+472
	lla	a2,.LC1
	lla	a0,.LC93
	call	_printk
	li	a0,-1
	j	.L847
.L883:
	sw	a7,-76(s0)
	sw	t5,-72(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	t1,-68(s0)
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1606
	lla	a3,.LANCHOR0+472
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	t1,-68(s0)
	lla	a0,.LC92
	lw	a1,116(t1)
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	li	a5,29421568
	lw	a7,-76(s0)
	lw	t5,-72(s0)
	lw	t1,-68(s0)
	li	t3,2
	lla	t4,CDC_GLOBAL_LOG_LEVEL
	addi	a6,a5,-1476
	j	.L858
	.size	ispUpdateOnlineParam, .-ispUpdateOnlineParam
	.section	.rodata.str1.4
	.align	2
.LC94:
	.string	"input_cnt_true=%d gyro_cnt=%d"
	.align	2
.LC95:
	.string	"err, ret %d\n"
	.align	2
.LC96:
	.string	"%s: %s <%s:%u>: \033[40;31mSkip: no semFilled, gyro_cnt=%d still behind input_cnt_true=%d\033[0m\n"
	.align	2
.LC97:
	.string	"after skip nGdcTopBufferIdxR = %d"
	.align	2
.LC98:
	.string	"%s: %s <%s:%u>: input_cnt_true is behind gyro_cnt, please check!\n"
	.text
	.align	1
	.globl	IspEisSkipStaleGyroFrame
	.type	IspEisSkipStaleGyroFrame, @function
IspEisSkipStaleGyroFrame:
	li	a5,4096
	add	a5,a0,a5
	lw	a4,-1464(a5)
	beq	a4,zero,.L900
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s5,4(sp)
	sw	ra,28(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	lw	a4,-1468(a5)
	mv	s1,a2
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a2,0(a4)
	lw	a3,0(s5)
	addi	a6,s1,1
	lw	a2,116(a2)
	li	a4,2
	lw	s4,-1428(a5)
	mv	s2,a0
	add	s3,a6,a2
	bleu	a3,a4,.L903
	beq	s1,zero,.L884
.L907:
	beq	s4,zero,.L884
	beq	s4,s3,.L884
	blt	s4,s3,.L904
	lw	a4,0(s5)
	li	a5,5
	bleu	a4,a5,.L905
.L884:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L900:
	ret
.L904:
	li	a0,4096
	addi	a0,a0,-1408
	add	a0,s2,a0
	li	s1,4096
	call	down_trylock
	bne	a0,zero,.L890
	add	s1,s2,s1
	lw	a4,-1432(s1)
	li	a5,1431654400
	addi	a5,a5,1366
	addi	a4,a4,1
	mulh	a5,a4,a5
	srai	a3,a4,31
	lw	a1,0(s5)
	li	a2,2
	sub	a5,a5,a3
	slli	a3,a5,1
	add	a5,a3,a5
	sub	a4,a4,a5
	sw	a4,-1432(s1)
	bleu	a1,a2,.L906
.L892:
	li	a0,4096
	addi	a0,a0,-1424
	add	a0,s2,a0
	call	up
	j	.L884
.L905:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1557
	lla	a3,.LANCHOR0+496
	lla	a2,.LC1
	lla	a0,.LC98
	call	_printk
	j	.L884
.L903:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1572
	lla	a3,.LANCHOR0+496
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC94
	mv	a2,s4
	mv	a1,s3
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	bne	s1,zero,.L907
	j	.L884
.L906:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1560
	lla	a3,.LANCHOR0+496
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	lw	a1,-1432(s1)
	lla	a0,.LC97
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L892
.L890:
	mv	a1,a0
	lla	a0,.LC95
	call	_printk
	lw	a4,0(s5)
	li	a5,6
	bgtu	a4,a5,.L884
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a6,s3
	mv	a5,s4
	addi	a4,a4,-1565
	lla	a3,.LANCHOR0+496
	lla	a2,.LC1
	lla	a0,.LC96
	call	_printk
	j	.L884
	.size	IspEisSkipStaleGyroFrame, .-IspEisSkipStaleGyroFrame
	.globl	upScarlerflut
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC25:
	.word	0
	.word	1072693248
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC31:
	.word	1149239296
	.align	2
.LC32:
	.word	1065353216
	.align	2
.LC39:
	.word	1031798784
	.section	.srodata.cst8
	.align	3
.LC40:
	.word	0
	.word	1073741824
	.align	3
.LC41:
	.word	1413754136
	.word	1074340347
	.align	3
.LC42:
	.word	0
	.word	1071644672
	.align	3
.LC43:
	.word	0
	.word	1080033280
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	upScarlerflut, @object
	.size	upScarlerflut, 64
upScarlerflut:
	.word	32513
	.word	-33062916
	.word	-82870281
	.word	-115770381
	.word	-165382416
	.word	-198217746
	.word	-247765011
	.word	-280601106
	.word	-313371921
	.word	-295876881
	.word	-312001551
	.word	-294703116
	.word	-260692746
	.word	-210036231
	.word	-142667781
	.word	-58783746
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 14
__FUNCTION__.2:
	.string	"get_increment"
	.zero	2
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 13
__FUNCTION__.21:
	.string	"GDC_InitPara"
	.zero	3
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 30
__FUNCTION__.3:
	.string	"updateOnlineValidCsiFrameAddr"
	.zero	2
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 16
__FUNCTION__.22:
	.string	"IspSetGdcConfig"
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 15
__FUNCTION__.20:
	.string	"IspSetEisParam"
	.zero	1
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 22
__FUNCTION__.19:
	.string	"init_bounding_box_mem"
	.zero	2
	.type	CSWTCH.185, @object
	.size	CSWTCH.185, 28
CSWTCH.185:
	.word	2
	.word	0
	.word	3
	.word	0
	.word	0
	.word	0
	.word	1
	.type	CSWTCH.187, @object
	.size	CSWTCH.187, 12
CSWTCH.187:
	.word	8
	.word	2
	.word	4
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 10
__FUNCTION__.18:
	.string	"IspCreate"
	.zero	2
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 11
__FUNCTION__.17:
	.string	"IspDestroy"
	.zero	1
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 15
__FUNCTION__.16:
	.string	"SetIspRegister"
	.zero	1
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 20
__FUNCTION__.15:
	.string	"setCsiStrideControl"
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 20
__FUNCTION__.14:
	.string	"setInputColorFormat"
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 23
__FUNCTION__.13:
	.string	"getValPrecropDstHeight"
	.zero	1
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 24
__FUNCTION__.12:
	.string	"SetIspRegisterHandleEis"
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 21
__FUNCTION__.11:
	.string	"IspSetIspbeTopConfig"
	.zero	3
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 23
__FUNCTION__.10:
	.string	"IspSetIspbeSharpConfig"
	.zero	1
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 22
__FUNCTION__.9:
	.string	"IspSetIspbeLdciConfig"
	.zero	2
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 22
__FUNCTION__.8:
	.string	"ProcessIspbeEmbedInfo"
	.zero	2
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 25
__FUNCTION__.7:
	.string	"UpdateIspOverlayInfo_new"
	.zero	3
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 14
__FUNCTION__.6:
	.string	"ispSetupPause"
	.zero	2
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 18
__FUNCTION__.5:
	.string	"ispGetOnlineParam"
	.zero	2
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 22
__FUNCTION__.4:
	.string	"ispCheckStitchTearing"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 21
__FUNCTION__.1:
	.string	"ispUpdateOnlineParam"
	.zero	3
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 25
__FUNCTION__.0:
	.string	"IspEisSkipStaleGyroFrame"
	.globl	__gtdf2
	.globl	__gedf2
	.globl	__divdf3
	.globl	__eqdf2
	.globl	__floatsidf
	.globl	__fixdfsi
	.globl	__nedf2
	.globl	__ltdf2
	.globl	__subdf3
	.globl	__muldf3
	.globl	__adddf3
	.globl	__extendsfdf2
	.globl	__gesf2
	.globl	__gtsf2
	.globl	__fixunssfsi
	.globl	__subsf3
	.globl	__mulsf3
	.globl	__divsf3
	.globl	__floatsisf
	.globl	__floatunsisf
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
