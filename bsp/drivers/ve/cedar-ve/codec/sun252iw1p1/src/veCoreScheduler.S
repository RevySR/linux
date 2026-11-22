	.option nopic
	.text
	.align	1
	.type	CheckRegConfIsReady, @function
CheckRegConfIsReady:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,8(a0)
	mv	a5,a0
	bne	a4,zero,.L2
	lw	a3,300(a0)
	li	a4,1
	beq	a3,a4,.L12
	lw	a3,504(a5)
	li	a4,1
	li	a0,-1
	bne	a3,a4,.L1
.L13:
	lw	a0,328(a5)
	lw	ra,12(sp)
	lw	s0,8(sp)
	snez	a0,a0
	neg	a0,a0
	addi	sp,sp,16
	jr	ra
.L2:
	lw	a3,128(a0)
	li	a4,-1
	bne	a3,a4,.L6
	lw	a0,332(a0)
	addi	a0,a0,1
	seqz	a0,a0
	neg	a0,a0
.L1:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L12:
	lw	a0,124(a0)
	beq	a0,zero,.L1
	lw	a3,504(a5)
	li	a4,1
	li	a0,-1
	bne	a3,a4,.L1
	j	.L13
.L6:
	li	a0,0
	j	.L1
	.size	CheckRegConfIsReady, .-CheckRegConfIsReady
	.align	1
	.type	setupPauseToGetingOnlineInfo, @function
setupPauseToGetingOnlineInfo:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	lw	s4,pVcsGloblaCxt
	mv	s3,a0
	addi	s2,s4,16
	addi	s4,s4,80
.L15:
	addi	s1,s2,-16
.L17:
	lw	a5,880(s1)
	mv	a2,s3
	addi	a1,a5,628
	mv	a0,a5
	beq	a5,zero,.L16
	lw	a5,668(a5)
	jalr	a5
.L16:
	addi	s1,s1,4
	bne	s1,s2,.L17
	addi	s2,s1,16
	bne	s2,s4,.L15
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.size	setupPauseToGetingOnlineInfo, .-setupPauseToGetingOnlineInfo
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC2:
	.string	"had no valid reg-conf"
	.align	2
.LC3:
	.string	"\n"
	.align	2
.LC4:
	.string	"had no valid reg conf"
	.text
	.align	1
	.type	chooseNewestRegConf, @function
chooseNewestRegConf:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	lw	a5,8(a0)
	addi	s3,a0,516
	mv	s1,a0
	mv	a0,s3
	beq	a5,zero,.L25
	lw	a5,512(s1)
	li	s2,2
	bgt	a5,s2,.L26
.L25:
	call	mutex_lock
	lw	a4,300(s1)
	li	a5,1
	beq	a4,a5,.L46
.L27:
	lw	a5,504(s1)
	li	a4,1
	beq	a5,a4,.L47
.L29:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L48
.L37:
	li	s2,0
.L38:
	mv	a0,s3
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L26:
	call	mutex_lock
	lw	a5,128(s1)
	li	a4,-1
	beq	a5,a4,.L33
	lw	a2,332(s1)
	beq	a2,a4,.L41
	slt	a4,a5,a2
	li	a3,204
	mul	a3,a4,a3
	addi	a5,a4,-1
	andi	a5,a5,-204
	addi	s2,a5,308
	add	a5,s1,a3
	lw	a5,128(a5)
.L34:
	li	a3,204
	mul	a4,a4,a3
	li	a3,1
	add	s2,s1,s2
	add	a4,s1,a4
	sw	a3,124(a4)
	lw	a3,12(s1)
	sub	a3,a3,a5
	seqz	a3,a3
	sw	a3,132(a4)
	sw	a5,12(s1)
	j	.L38
.L46:
	lw	a5,124(s1)
	bne	a5,zero,.L27
	li	s2,104
	li	a5,0
.L28:
	li	a4,204
	mul	a5,a5,a4
	li	a4,1
	add	s2,s1,s2
	add	a5,s1,a5
	sw	a4,124(a5)
	j	.L38
.L47:
	lw	a4,328(s1)
	bne	a4,zero,.L29
	li	s2,308
	j	.L28
.L33:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	bgtu	a5,s2,.L37
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1392
	lla	a3,.LANCHOR0+24
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC4
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L37
.L41:
	li	s2,104
	li	a4,0
	j	.L34
.L48:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1338
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC2
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L37
	.size	chooseNewestRegConf, .-chooseNewestRegConf
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s"
	.text
	.align	1
	.type	trace_record, @function
trace_record:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a5,pVcsGloblaCxt
	li	s1,4096
	add	a5,a5,s1
	lw	a5,-1692(a5)
	beq	a5,zero,.L49
	sw	s4,8(sp)
	addi	s4,s1,-888
	sw	s2,16(sp)
	add	s4,a0,s4
	mv	s2,a0
	add	s1,s2,s1
	mv	a0,s4
	sw	s3,12(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	mv	s5,a1
	call	mutex_lock
	lw	s6,-896(s1)
	call	ktime_get
	li	a2,1000
	slli	s3,s6,2
	add	s3,s3,s6
	li	a3,0
	slli	s3,s3,4
	call	__divdi3
	add	s3,s2,s3
	sw	a0,0(s3)
	sw	a1,4(s3)
	lw	a5,-896(s1)
	mv	a3,s5
	lla	a2,.LC5
	slli	a0,a5,2
	add	a0,a0,a5
	slli	a0,a0,4
	addi	a0,a0,8
	li	a1,64
	add	a0,s2,a0
	call	snprintf
	lw	a4,-896(s1)
	li	a5,1717985280
	addi	a5,a5,1639
	addi	a4,a4,1
	mulh	a5,a4,a5
	srai	a3,a4,31
	lw	a2,-892(s1)
	li	a1,39
	srai	a5,a5,4
	sub	a5,a5,a3
	slli	a3,a5,2
	add	a5,a3,a5
	slli	a5,a5,3
	sub	a4,a4,a5
	sw	a4,-896(s1)
	ble	a2,a1,.L56
.L51:
	mv	a0,s4
	call	mutex_unlock
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
.L49:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L56:
	addi	a2,a2,1
	sw	a2,-892(s1)
	j	.L51
	.size	trace_record, .-trace_record
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"have no valied offline group_num"
	.text
	.align	1
	.type	offlineGroupNum_check.part.0, @function
offlineGroupNum_check.part.0:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L60
.L58:
	li	a0,1000
	li	a2,2
	li	a1,1010
	call	usleep_range_state
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
.L60:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,511
	lla	a3,.LANCHOR0+44
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC6
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L58
	.size	offlineGroupNum_check.part.0, .-offlineGroupNum_check.part.0
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: ch%ds%db%dF%d config to vcu reg begin\n"
	.align	2
.LC8:
	.string	"encpp config to vcu"
	.align	2
.LC9:
	.string	"ahb0 config to vcu"
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: ch%ds%db%dF%d config to vcu reg end\n"
	.text
	.align	1
	.type	print_before_enc_reg.part.0, @function
print_before_enc_reg.part.0:
	lw	a3,16(a0)
	li	a5,2
	bgt	a3,a5,.L76
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s7,28(sp)
	addi	s0,sp,64
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s6)
	li	a5,5
	mv	s5,a0
	mv	s1,a1
	bleu	a4,a5,.L81
.L64:
	lla	s3,pVcsGloblaCxt
	lw	a5,0(s3)
	li	s2,4096
	add	a5,a5,s2
	lw	a0,-1944(a5)
	call	EncAdapterPrintTopVEReg
	lw	a5,0(s3)
	add	a5,a5,s2
	lw	a0,-1948(a5)
	call	EncAdapterPrintVcuReg
	lw	s2,48(s1)
	lw	s7,64(s1)
	srli	s2,s2,2
	beq	s2,zero,.L65
	li	a3,29421568
	sw	s4,40(sp)
	addi	a3,a3,-1536
	mv	a5,s7
	li	s1,0
	j	.L67
.L83:
	addi	s1,s1,1
	beq	s2,s1,.L82
.L67:
	lw	a4,0(a5)
	mv	a0,a5
	addi	a5,a5,4
	bne	a4,a3,.L83
	slli	s4,s1,2
	add	s3,s7,s4
.L68:
	lla	a1,.LC8
	call	print_dst_reg
	bleu	s2,s1,.L80
	li	a4,29421568
	addi	a4,a4,-1280
	j	.L70
.L85:
	bleu	s2,s1,.L84
.L70:
	add	s3,s7,s4
	lw	a5,0(s3)
	addi	s1,s1,1
	slli	s4,s1,2
	bne	a5,a4,.L85
.L80:
	lw	s4,40(sp)
.L69:
	mv	a0,s3
	lla	a1,.LC9
	call	print_dst_reg
	lw	a4,0(s6)
	li	a5,5
	bleu	a4,a5,.L86
.L61:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	addi	sp,sp,64
	jr	ra
.L76:
	ret
.L82:
	slli	s4,s2,2
	add	a0,s7,s4
	mv	s3,a0
	j	.L68
.L84:
	add	s3,s7,s4
	lw	s4,40(sp)
	j	.L69
.L65:
	lla	a1,.LC8
	mv	a0,s7
	call	print_dst_reg
	mv	s3,s7
	j	.L69
.L81:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	lw	a7,596(a0)
	lw	a6,592(a0)
	lw	a5,588(a0)
	li	a4,4096
	sw	a3,0(sp)
	addi	a4,a4,-1775
	lla	a3,.LANCHOR0+68
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	j	.L64
.L86:
	lw	a3,16(s5)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	lw	a7,596(s5)
	lw	a6,592(s5)
	lw	a5,588(s5)
	li	a4,4096
	sw	a3,0(sp)
	addi	a4,a4,-1753
	lla	a3,.LANCHOR0+68
	lla	a2,.LC0
	lla	a0,.LC10
	call	_printk
	j	.L61
	.size	print_before_enc_reg.part.0, .-print_before_enc_reg.part.0
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: g[%d],Cnt[%d],inVbv:startA[0x%x],endA[0x%x],ost[%d],validS[%d],d[%d];out: 0x%x,0x%x,%d,%d,%d,%d\n"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: g[%d],Cnt[%d],nEncppOnlineCfg[0x%x,0x%x],firstCnt[%d],firstBkId[%d],time[%lld us]\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: g[%d],Cnt[%d], nOutIntEn0x14[0x%x], ctuX[%d],ctuY[%d];cof0[0x%x,0x%x],sTyle[%d],encCnt[%d]\n"
	.text
	.align	1
	.type	showRegInDdr.isra.0, @function
showRegInDdr.isra.0:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s1,148(sp)
	sw	ra,156(sp)
	addi	s0,sp,160
	lla	s1,pVcsGloblaCxt
	lw	a4,0(s1)
	li	a5,4096
	add	a5,a4,a5
	lw	a5,-1684(a5)
	bne	a5,zero,.L118
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	addi	sp,sp,160
	jr	ra
.L118:
	sw	s2,144(sp)
	sw	s6,128(sp)
	sw	s7,124(sp)
	sw	s8,120(sp)
	sw	s9,116(sp)
	sw	s11,108(sp)
	sw	s3,140(sp)
	lw	a5,856(a4)
	addi	a0,a4,4
	li	s2,29421568
	sw	a5,-72(s0)
	call	mutex_lock
	mv	a4,s2
	lw	t5,0(s1)
	addi	a5,a4,-1476
	li	s9,0
	li	s8,0
	addi	s2,s2,-1152
	addi	s11,a4,-1276
	sw	a5,-68(s0)
	li	a7,0
	mv	s7,s8
	mv	s6,s9
.L104:
	li	a5,104
	mul	s3,a7,a5
	add	s3,t5,s3
	lw	s1,24(s3)
	beq	s1,zero,.L89
	lw	a5,92(s3)
	li	a4,1
	beq	a5,a4,.L119
.L89:
	addi	a7,a7,1
	li	a5,7
	ble	a7,a5,.L104
	addi	a0,t5,4
	call	mutex_unlock
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	lw	s6,128(sp)
	lw	s7,124(sp)
	lw	s8,120(sp)
	lw	s9,116(sp)
	lw	s11,108(sp)
	lw	s1,148(sp)
	addi	sp,sp,160
	jr	ra
.L119:
	sw	s4,136(sp)
	sw	s10,112(sp)
	sw	s5,132(sp)
	lw	a5,200(s1)
	li	s4,29421568
	mv	t1,s4
	sw	a5,24(s3)
	mv	s9,s7
	sw	zero,200(s1)
	addi	s4,s4,-1148
	addi	s10,t1,-1140
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	sw	a7,-76(s0)
	sw	t5,-80(s0)
	mv	s7,s3
.L103:
	lw	s5,-72(s0)
	lw	a2,52(s1)
	lw	a1,64(s1)
	li	a3,0
	mv	a0,s5
	lw	s3,188(s1)
	call	__EncAdapterMemFlushCache
	lw	a2,112(s1)
	lw	a1,124(s1)
	li	a3,0
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a3,52(s1)
	li	a4,29421568
	lw	a5,64(s1)
	srli	a3,a3,2
	addi	t1,a4,-1144
	beq	a3,zero,.L106
	slli	a1,a3,2
	add	a1,a5,a1
	li	s5,0
	li	t3,0
	li	a0,0
	li	a7,0
	li	a2,0
	li	t4,0
	j	.L97
.L91:
	bne	a4,s4,.L93
	lw	a0,4(a5)
.L92:
	addi	a5,a5,4
	beq	a5,a1,.L120
.L97:
	lw	a4,0(a5)
	bne	a4,s2,.L91
	lw	a7,4(a5)
	addi	a5,a5,4
	bne	a5,a1,.L97
.L120:
	mv	t6,a3
	srli	a2,a2,3
	srli	a3,t4,3
.L90:
	lw	a5,0(s8)
	li	t4,5
	bleu	a5,t4,.L121
.L105:
	addi	s9,s9,1
	beq	s6,zero,.L107
	mv	a5,s6
.L101:
	mv	a4,a5
	lw	a5,200(a5)
	bne	a5,zero,.L101
	sw	s1,200(a4)
	sw	zero,200(s1)
	lw	s1,24(s7)
	beq	s1,zero,.L102
.L124:
	lw	a5,200(s1)
	sw	a5,24(s7)
	sw	zero,200(s1)
	j	.L103
.L93:
	bne	a4,t1,.L94
	lw	t4,4(a5)
	j	.L92
.L94:
	beq	a4,s10,.L122
	beq	a4,s11,.L123
	lw	a6,-68(s0)
	bne	a4,a6,.L92
	lw	t3,4(a5)
	j	.L92
.L122:
	lw	a2,4(a5)
	j	.L92
.L123:
	lw	s5,4(a5)
	j	.L92
.L107:
	sw	zero,200(s1)
	mv	s6,s1
	lw	s1,24(s7)
	bne	s1,zero,.L124
.L102:
	mv	s3,s7
	sw	s6,24(s3)
	lla	a5,pVcsGloblaCxt
	lw	t5,0(a5)
	lw	s4,136(sp)
	lw	s5,132(sp)
	lw	s10,112(sp)
	mv	s7,s9
	mv	a7,t6
	j	.L89
.L106:
	li	a2,0
	li	s5,0
	li	t3,0
	li	a0,0
	li	a7,0
	li	t6,0
	j	.L90
.L121:
	lw	a4,-76(s0)
	li	a5,104
	sw	t6,-104(s0)
	mul	t5,a4,a5
	lw	a5,124(s1)
	sw	t3,-100(s0)
	lw	a6,1808(a5)
	lw	t1,1576(a5)
	lw	a4,1816(a5)
	lw	a1,1824(a5)
	srli	t2,a6,3
	lw	a6,-80(s0)
	sw	t1,-84(s0)
	lw	t1,1544(a5)
	srli	a4,a4,3
	sub	t0,a4,t2
	add	t5,a6,t5
	srli	a1,a1,3
	lw	a6,108(t5)
	sw	t1,-88(s0)
	lw	t1,1144(a5)
	sw	a1,36(sp)
	sw	t2,24(sp)
	sw	t0,32(sp)
	sw	a4,28(sp)
	lw	a4,1800(a5)
	sw	t5,-96(s0)
	sw	t1,-92(s0)
	lla	a1,CDC_LOG_LEVEL_NAME
	lw	a1,20(a1)
	sw	a4,20(sp)
	lw	a5,1792(a5)
	li	a4,4096
	sub	t2,a2,a3
	sw	a5,16(sp)
	sw	a2,8(sp)
	mv	a5,a6
	sw	a3,4(sp)
	sw	a0,0(sp)
	addi	a4,a4,-1937
	mv	a6,s9
	lla	a3,.LANCHOR0+92
	lla	a2,.LC0
	lla	a0,.LC11
	sw	t2,12(sp)
	call	_printk
	lw	a5,0(s8)
	li	t4,5
	lw	t5,-96(s0)
	lw	t3,-100(s0)
	lw	t6,-104(s0)
	bgtu	a5,t4,.L105
	lw	a2,120(t5)
	lw	a3,124(t5)
	sw	t6,-100(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a5,108(t5)
	lw	a1,20(a4)
	sw	a2,16(sp)
	sw	a3,20(sp)
	lw	a3,104(t5)
	lw	a2,-92(s0)
	li	a4,4096
	sw	a3,8(sp)
	lw	a3,100(t5)
	mv	a7,t3
	sw	a2,0(sp)
	sw	a3,4(sp)
	addi	a4,a4,-1932
	mv	a6,s9
	lla	a3,.LANCHOR0+92
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	a5,0(s8)
	li	t4,5
	lw	t5,-96(s0)
	lw	t6,-100(s0)
	bgtu	a5,t4,.L105
	lw	a7,-84(s0)
	lw	a4,16(s3)
	lw	a6,-88(s0)
	sw	t6,-92(s0)
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,20(a3)
	lw	a5,108(t5)
	srli	a3,a7,16
	srli	a2,s5,4
	srli	a0,a7,24
	andi	a2,a2,1
	andi	a3,a3,255
	sw	a4,20(sp)
	li	a4,4096
	sw	a6,12(sp)
	sw	a2,16(sp)
	sw	a3,4(sp)
	sw	a0,0(sp)
	sw	s5,8(sp)
	addi	a4,a4,-1929
	mv	a6,s9
	lla	a3,.LANCHOR0+92
	lla	a2,.LC0
	lla	a0,.LC13
	call	_printk
	lw	t6,-92(s0)
	j	.L105
	.size	showRegInDdr.isra.0, .-showRegInDdr.isra.0
	.section	.rodata.str1.4
	.align	2
.LC14:
	.string	"********* cmd = %d, wait reply start"
	.align	2
.LC15:
	.string	"********* cmd = %d, wait reply finish"
	.text
	.align	1
	.type	postMessgaeAndWait.isra.0, @function
postMessgaeAndWait.isra.0:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	ra,60(sp)
	lw	a4,pVcsGloblaCxt
	mv	a5,a0
	slli	s1,a1,4
	lw	a0,868(a4)
	addi	s1,s1,24
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	add	s1,a5,s1
	mv	s2,a1
	addi	a1,s0,-56
	sw	a5,-48(s0)
	sw	s2,-56(s0)
	sw	a2,-44(s0)
	sw	zero,-40(s0)
	sw	s1,-52(s0)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	call	CdcMessageQueuePostMessage
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L130
.L126:
	mv	a0,s1
	li	a1,-1
	li	a2,-1
	call	CdcSemTimedWait
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L131
.L125:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L132
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
.L132:
	call	__stack_chk_fail
.L131:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,936
	lla	a3,.LANCHOR0+108
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s2
	lla	a0,.LC15
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L125
.L130:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,934
	lla	a3,.LANCHOR0+108
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s2
	lla	a0,.LC14
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L126
	.size	postMessgaeAndWait.isra.0, .-postMessgaeAndWait.isra.0
	.section	.rodata.str1.4
	.align	2
.LC16:
	.string	"********* cmd = %d, wait reply start, bPause = %d"
	.align	2
.LC17:
	.string	"********* cmd = %d, wait reply finish, bPause = %d"
	.text
	.align	1
	.type	postMsgPauseSchedulerThread.isra.0, @function
postMsgPauseSchedulerThread.isra.0:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	ra,60(sp)
	lla	s3,pVcsGloblaCxt
	lw	a5,0(s3)
	mv	s1,a0
	li	a4,4096
	lw	a0,868(a5)
	addi	a4,a4,-2000
	lw	a3, 736(tp)
	sw	a3, -36(s0)
	li	a3, 0
	add	a5,a5,a4
	addi	a1,s0,-56
	li	a4,6
	sw	a5,-52(s0)
	sw	a4,-56(s0)
	sw	s1,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	call	CdcMessageQueuePostMessage
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L138
.L134:
	lw	a0,0(s3)
	li	a5,4096
	addi	a5,a5,-2000
	add	a0,a0,a5
	li	a1,-1
	li	a2,-1
	call	CdcSemTimedWait
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L139
.L133:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L140
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
.L140:
	call	__stack_chk_fail
.L139:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,911
	lla	a3,.LANCHOR0+128
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,-56(s0)
	mv	a2,s1
	lla	a0,.LC17
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L133
.L138:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,909
	lla	a3,.LANCHOR0+128
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,-56(s0)
	mv	a2,s1
	lla	a0,.LC16
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L134
	.size	postMsgPauseSchedulerThread.isra.0, .-postMsgPauseSchedulerThread.isra.0
	.section	.rodata.str1.4
	.align	2
.LC18:
	.string	"not enable dumpRegInfo function"
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: tail buffer not enouth, turn back, nValidLen = %d\n"
	.align	2
.LC20:
	.string	"copy regInfo data: nEncodeCnt = %d, size = %d, %d"
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: \033[40;31mmDumpRegInfoMgr error: pBuffer = %p, size = %d\033[0m\n"
	.text
	.align	1
	.type	dumpRegInfo.isra.0, @function
dumpRegInfo.isra.0:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a5,736(a0)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s3)
	beq	a5,zero,.L156
	sw	s1,20(sp)
	lw	a4,744(a0)
	mv	s1,a0
	beq	a4,zero,.L144
	lw	a5,740(a0)
	ble	a5,zero,.L144
	sw	s2,16(sp)
	mv	s2,a1
	lw	a1,748(a0)
	lw	a2,164(s2)
	slli	a1,a1,2
	sub	a5,a5,a1
	slli	a2,a2,2
	bgeu	a5,a2,.L145
	li	a2,5
	bleu	a3,a2,.L146
	sw	zero,748(a0)
	j	.L147
.L144:
	li	a5,6
	bleu	a3,a5,.L157
	lw	s1,20(sp)
.L141:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L156:
	li	a5,2
	bgtu	a3,a5,.L141
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,790
	lla	a3,.LANCHOR0+156
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC18
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L141
.L146:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+156
	li	a4,800
	lla	a2,.LC0
	lla	a0,.LC19
	call	_printk
	lw	a3,0(s3)
	sw	zero,748(s1)
.L145:
	li	a5,2
	bleu	a3,a5,.L152
.L155:
	lw	a4,744(s1)
.L147:
	lw	a5,748(s1)
	li	a2,-1
	lw	a3,588(s1)
	addi	a1,a5,1
	slli	a5,a5,2
	sw	a1,748(s1)
	add	a4,a4,a5
	lw	a1,596(s1)
	lw	a6,604(s1)
	lw	a5,592(s1)
	sw	a2,0(a4)
	lw	a4,748(s1)
	lw	a2,744(s1)
	slli	a3,a3,16
	addi	a0,a4,1
	slli	a4,a4,2
	sw	a0,748(s1)
	or	a3,a3,a6
	add	a4,a2,a4
	sw	a3,0(a4)
	lw	a4,748(s1)
	lw	a3,744(s1)
	slli	a5,a5,16
	addi	a2,a4,1
	slli	a4,a4,2
	sw	a2,748(s1)
	or	a5,a5,a1
	add	a4,a3,a4
	sw	a5,0(a4)
	lw	a5,748(s1)
	lw	a4,744(s1)
	lw	a3,16(s1)
	addi	a2,a5,1
	slli	a5,a5,2
	sw	a2,748(s1)
	add	a5,a4,a5
	sw	a3,0(a5)
	lw	a5,748(s1)
	lw	a0,744(s1)
	lw	a2,164(s2)
	lw	a1,64(s2)
	slli	a5,a5,2
	add	a0,a0,a5
	slli	a2,a2,2
	call	memcpy
	lw	a5,164(s2)
	lw	a4,748(s1)
	addi	a5,a5,3
	andi	a5,a5,-4
	add	a5,a4,a5
	sw	a5,748(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L152:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,805
	lla	a3,.LANCHOR0+156
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,164(s2)
	lw	a1,16(s1)
	lla	a0,.LC20
	slli	a3,a2,2
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L155
.L157:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a6,740(s1)
	lw	a1,24(a5)
	lla	a3,.LANCHOR0+156
	mv	a5,a4
	lla	a2,.LC0
	li	a4,840
	lla	a0,.LC21
	call	_printk
	lw	s1,20(sp)
	j	.L141
	.size	dumpRegInfo.isra.0, .-dumpRegInfo.isra.0
	.section	.rodata.str1.4
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: \033[40;31merror: had no valid offline group num\033[0m\n"
	.text
	.align	1
	.type	offlineGroupNum_reqeust.isra.0, @function
offlineGroupNum_reqeust.isra.0:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	s2,pVcsGloblaCxt
	lw	a4,0(s2)
	li	a5,4096
	add	a5,a4,a5
	lw	a5,-1776(a5)
	bne	a5,zero,.L167
.L158:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L167:
	sw	s1,4(sp)
	mv	s1,a0
	li	a0,4096
	addi	a0,a0,-1796
	add	a0,a4,a0
	call	mutex_lock
	lw	a2,0(s2)
	li	a4,4096
	addi	a4,a4,-1768
	add	a4,a2,a4
	li	a5,0
	li	a1,4
.L162:
	lw	a3,0(a4)
	addi	a4,a4,8
	beq	a3,zero,.L168
	addi	a5,a5,1
	bne	a5,a1,.L162
	li	a0,4096
	addi	a0,a0,-1796
	add	a0,a2,a0
	call	mutex_unlock
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L169
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L168:
	slli	a5,a5,3
	li	a4,4096
	add	a5,a2,a5
	add	a5,a5,a4
	lw	s2,-1772(a5)
	mv	a0,a4
	addi	a0,a0,-1796
	li	a4,1
	sw	a4,-1768(a5)
	add	a0,a2,a0
	call	mutex_unlock
	sw	s2,600(s1)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L169:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,540
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC22
	call	_printk
	lw	s1,4(sp)
	j	.L158
	.size	offlineGroupNum_reqeust.isra.0, .-offlineGroupNum_reqeust.isra.0
	.section	.rodata.str1.4
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: \033[40;31mpCurRegConfGroup is NULL.\033[0m\n"
	.align	2
.LC24:
	.string	"vcu int finish-0, nRegCnt = %d, pCurRegConfGroup = %p, queueNum = %d"
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: group queue conf cnt %d finishNum %d bErrorFlag %d, groupN %d\n"
	.align	2
.LC26:
	.string	"reset reg conf: vcs_ch_idx = %d"
	.align	2
.LC27:
	.string	"online-intOk-S%dB%d-W[%d]-CsiCnt[%d]"
	.align	2
.LC28:
	.string	"offline-intOk-offId[%d]-W[%d]-cnt[%d]"
	.align	2
.LC29:
	.string	"cnt_cycle: %lld, veFreq: %d"
	.align	2
.LC30:
	.string	"pInputBuffer = %p"
	.align	2
.LC31:
	.string	"*** return inputbuffer, pAddrPhy = %p, bIsMainFrame = %d"
	.align	2
.LC32:
	.string	"not return inputbuffer when it is main frame which with thumb frame"
	.align	2
.LC33:
	.string	"nCodingType = %d, pInputBuffer->nFlag = %d"
	.align	2
.LC34:
	.string	"it is ok when pInputBuffer is NULL"
	.align	2
.LC35:
	.string	"%s: %s <%s:%u>: \033[40;31mpInputBuffer is NULL\033[0m\n"
	.align	2
.LC36:
	.string	"%s: %s <%s:%u>: have wait ch, post sem vcs_ch_idx %d\n"
	.align	2
.LC37:
	.string	"vcs_ch_idx %d bOnlineChannel %d bHadConfigRegToVcu %d"
	.align	2
.LC38:
	.string	"frameCnt = %d"
	.align	2
.LC39:
	.string	"%s: %s <%s:%u>: \033[40;31mhad no frame conf, it is fatal error\033[0m\n"
	.align	2
.LC40:
	.string	"vcu int finish-1, nRegCnt = %d, pCurRegConfGroup = %p"
	.text
	.align	1
	.type	processFinishGroup.isra.0, @function
processFinishGroup.isra.0:
	addi	sp,sp,-256
	sw	s0,248(sp)
	sw	s2,240(sp)
	addi	s0,sp,256
	sw	ra,252(sp)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	sw	a2,-216(s0)
	sw	a3,-220(s0)
	lw	a5,0(s2)
	beq	a1,zero,.L259
	sw	s3,236(sp)
	sw	s8,216(sp)
	sw	s1,244(sp)
	sw	s6,224(sp)
	sw	s9,212(sp)
	sw	s10,208(sp)
	sw	s11,204(sp)
	li	a4,2
	mv	s8,a1
	mv	s3,a0
	bleu	a5,a4,.L260
	lw	s10,0(a1)
	beq	s10,zero,.L229
.L178:
	sw	s4,232(sp)
	sw	s7,220(sp)
	sw	s5,228(sp)
	lw	a5,200(s10)
	li	a4,999424
	addi	a4,a4,576
	sw	a5,0(s8)
	sw	a4,-224(s0)
	sw	zero,200(s10)
	li	s6,0
	addi	s1,s0,-192
	lla	s9,pVcsGloblaCxt
	li	s4,1
	li	s7,2
.L216:
	lw	s5,192(s10)
	lw	a6,4(s3)
	sw	zero,0(s1)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,12(s1)
	sw	zero,16(s1)
	sw	zero,20(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	sw	zero,32(s1)
	sw	zero,36(s1)
	sw	s10,-200(s0)
	addi	s6,s6,1
	sw	s5,-196(s0)
	bgtu	s6,a6,.L181
	lw	a5,-220(s0)
	beq	a5,s4,.L181
	lw	s11,188(s10)
	lw	a5,1176(s11)
	addi	a4,s11,516
	sw	a4,-212(s0)
	sw	a5,-160(s0)
.L182:
	lw	a0,-212(s0)
	call	mutex_lock
	lw	a1,0(s9)
	li	a0,4096
	lw	a2,24(s3)
	lw	a3,28(s3)
	lw	a4,32(s3)
	lw	a5,36(s3)
	add	a0,a1,a0
	lw	a0,-1692(a0)
	sw	a2,-184(s0)
	sw	a3,-180(s0)
	sw	a4,-176(s0)
	sw	a5,-172(s0)
	beq	a0,zero,.L187
	li	a2,64
	addi	a0,s0,-132
	li	a1,0
	call	memset
	lw	a5,628(s11)
	lw	a2,724(s11)
	beq	a5,s4,.L261
	lw	a5,16(s11)
	lw	a3,584(s11)
	mv	a4,a2
	li	a1,64
	lla	a2,.LC28
	addi	a0,s0,-132
	call	snprintf
.L256:
	lw	a5,0(s9)
	li	a4,4096
	addi	a1,s0,-132
	add	a5,a5,a4
	lw	a0,-1692(a5)
	call	trace_record
	lw	a1,0(s9)
.L187:
	lw	a4,0(s2)
	li	a5,4096
	add	a1,a1,a5
	lw	a5,-1708(a1)
	bleu	a4,s7,.L262
.L190:
	li	a0,0
	li	a1,0
	beq	a5,zero,.L191
	lw	a4,-224(s0)
	lw	a1,52(s3)
	lw	a0,48(s3)
	mv	a2,a5
	mul	a5,a1,a4
	li	a3,0
	mulhu	a1,a0,a4
	mul	a0,a0,a4
	add	a1,a5,a1
	call	__divdi3
.L191:
	sw	a0,-168(s0)
	sw	a1,-164(s0)
	lw	a5,0(s11)
	bne	a5,zero,.L192
	lw	a5,552(s11)
	lw	a0,556(s11)
	addi	a1,s0,-200
	lw	a5,8(a5)
	jalr	a5
	lw	a5,-188(s0)
	bne	a5,s4,.L193
	li	a5,11
	sw	a5,-216(s0)
.L193:
	lw	a5,0(s2)
	bleu	a5,s7,.L263
	beq	s5,zero,.L195
.L197:
	lw	a5,4(s10)
	beq	a5,s4,.L264
	lw	a4,20(s5)
	beq	a4,zero,.L202
.L227:
	lw	a0,608(s11)
	mv	a1,s5
	call	VencFbmReturnValidBuffer
	lw	a5,4(s10)
.L202:
	beq	a5,s7,.L265
	li	a4,3
	beq	a5,a4,.L266
.L205:
	lw	a5,0(s2)
	bleu	a5,s7,.L267
.L207:
	lw	a5,544(s11)
	lw	a0,548(s11)
	lw	a1,-216(s0)
	lw	a5,0(a5)
	mv	a2,s5
	jalr	a5
	sw	zero,624(s11)
.L201:
	sw	zero,192(s10)
	sw	zero,20(s10)
	sw	zero,196(s10)
	lw	a5,1136(s11)
	bne	a5,zero,.L268
.L209:
	lw	a5,0(s11)
	beq	a5,s4,.L225
.L211:
	lw	a5,0(s2)
	bleu	a5,s7,.L269
.L213:
	lw	a0,-212(s0)
	call	mutex_unlock
	lw	s10,0(s8)
	beq	s10,zero,.L270
	lw	a5,200(s10)
	sw	a5,0(s8)
	sw	zero,200(s10)
	j	.L216
.L181:
	lw	a5,0(s2)
	li	a4,5
	bleu	a5,a4,.L271
.L183:
	lw	a5,-216(s0)
	sw	s4,-192(s0)
	li	a4,12
	lw	s11,188(s10)
	beq	a5,a4,.L184
	li	a5,-1
	sw	a5,-216(s0)
	lw	a5,1176(s11)
.L185:
	lw	a4,0(s2)
	sw	a5,-160(s0)
	bleu	a4,s7,.L272
.L186:
	addi	a5,s11,516
	mv	a0,a5
	sw	a5,-212(s0)
	call	mutex_lock
	lw	a0,-212(s0)
	li	a4,-1
	sw	zero,300(s11)
	sw	a4,128(s11)
	sw	zero,504(s11)
	sw	a4,332(s11)
	call	mutex_unlock
	j	.L182
.L192:
	sw	zero,624(s11)
	sw	zero,192(s10)
	sw	zero,20(s10)
	sw	zero,196(s10)
	lw	a5,1136(s11)
	beq	a5,zero,.L209
.L268:
	addi	a0,s11,560
	call	up
	lw	a4,0(s2)
	sw	zero,1136(s11)
	li	a5,3
	bleu	a4,a5,.L273
	lw	a5,0(s11)
	bne	a5,s4,.L213
.L225:
	addi	a0,s11,88
	call	up
	j	.L211
.L270:
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L274
	lw	s4,232(sp)
	lw	s5,228(sp)
	lw	s7,220(sp)
	beq	s6,zero,.L275
.L217:
	lw	a0,0(s9)
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-1776(a5)
	beq	a5,zero,.L220
	lw	s1,604(s11)
	beq	s1,zero,.L276
.L220:
	addi	a0,a0,4
	call	mutex_lock
	lw	a0,0(s9)
	li	a5,-1
	sw	a5,64(s8)
	sw	a5,60(s8)
	addi	a0,a0,4
	sw	zero,0(s8)
	sw	zero,68(s8)
	sw	zero,56(s8)
	call	mutex_unlock
	lw	a3,0(s9)
	li	a4,4
	addi	a1,s0,-152
	lw	a0,868(a3)
	sw	a4,-152(s0)
	sw	zero,-148(s0)
	sw	zero,-144(s0)
	sw	zero,-140(s0)
	sw	zero,-136(s0)
	call	CdcMessageQueuePostMessage
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L277
.L255:
	lw	s1,244(sp)
	lw	s3,236(sp)
	lw	s6,224(sp)
	lw	s8,216(sp)
	lw	s9,212(sp)
	lw	s10,208(sp)
	lw	s11,204(sp)
.L170:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L278
	lw	ra,252(sp)
	lw	s0,248(sp)
	lw	s2,240(sp)
	addi	sp,sp,256
	jr	ra
.L261:
	lw	a6,1184(s11)
	lw	a4,652(s11)
	lw	a3,648(s11)
	mv	a5,a2
	li	a1,64
	lla	a2,.LC27
	addi	a0,s0,-132
	call	snprintf
	j	.L256
.L184:
	lw	a5,1176(s11)
	j	.L185
.L263:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1079
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC30
	mv	a1,s5
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	bne	s5,zero,.L279
.L195:
	lw	a5,16(s10)
	bne	a5,zero,.L201
	lw	a3,4(s10)
	li	a4,1
	lw	a5,0(s2)
	beq	a3,a4,.L280
.L208:
	li	a4,6
	bgtu	a5,a4,.L201
	lla	t3,CDC_LOG_LEVEL_NAME
	lw	a1,24(t3)
	li	a4,1125
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC35
	call	_printk
	j	.L201
.L264:
	lw	a5,36(s10)
	beq	a5,s4,.L281
.L199:
	lw	a5,20(s5)
	bne	a5,zero,.L227
	j	.L205
.L265:
	lw	a5,32(s10)
	beq	a5,zero,.L205
	lw	a5,16(s5)
	ori	a5,a5,1
	sw	a5,16(s5)
	j	.L205
.L266:
	lw	a4,32(s10)
	li	a5,1
	beq	a4,a5,.L205
	lw	a5,16(s5)
	ori	a5,a5,1
	sw	a5,16(s5)
	j	.L205
.L276:
	li	a5,4096
	addi	a5,a5,-1796
	add	a0,a0,a5
	lw	s3,84(s8)
	call	mutex_lock
	lw	a0,0(s9)
	li	a5,4096
	addi	a5,a5,-1772
	add	a5,a0,a5
	li	a3,1
	li	a2,4
.L222:
	lw	a4,4(a5)
	beq	a4,a3,.L282
.L221:
	addi	s1,s1,1
	addi	a5,a5,8
	bne	s1,a2,.L222
	li	a5,4096
	addi	a5,a5,-1796
	add	a0,a0,a5
	call	mutex_unlock
	lw	a4,0(s2)
	li	a5,6
	bleu	a4,a5,.L223
	lw	a0,0(s9)
	j	.L220
.L280:
	lw	a4,36(s10)
	bne	a4,zero,.L208
	li	a4,2
	bgtu	a5,a4,.L201
	lla	t3,CDC_LOG_LEVEL_NAME
	lw	a1,8(t3)
	li	a4,1123
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC34
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L201
.L281:
	lw	a5,40(s10)
	bne	a5,s4,.L199
	lw	a4,0(s2)
	li	a5,2
	bgtu	a4,a5,.L201
	lla	t3,CDC_LOG_LEVEL_NAME
	lw	a1,8(t3)
	li	a4,1091
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC32
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L201
.L260:
	lla	t3,CDC_LOG_LEVEL_NAME
	lw	a1,8(t3)
	lla	a3,.LANCHOR0+192
	li	a4,1003
	lla	a2,.LC0
	lla	a0,.LC1
	sw	t3,-212(s0)
	call	_printk
	lw	a5,0(s8)
	lw	a1,88(s8)
	lw	t3,-212(s0)
	li	a3,1
	bne	a5,zero,.L176
	li	a3,0
.L175:
	mv	a2,s8
	lla	a0,.LC24
	sw	t3,-212(s0)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s10,0(s8)
	lw	t3,-212(s0)
	bne	s10,zero,.L178
	lw	a5,0(s2)
	li	a4,2
	bleu	a5,a4,.L232
.L229:
	lla	s9,pVcsGloblaCxt
.L180:
	li	a4,6
	bleu	a5,a4,.L218
	mv	s11,s10
	j	.L217
.L282:
	lw	a4,0(a5)
	bne	a4,s3,.L221
	addi	a5,s1,288
	slli	a5,a5,3
	li	a4,4096
	add	a5,a0,a5
	addi	a4,a4,-1796
	add	a0,a0,a4
	sw	zero,24(a5)
	call	mutex_unlock
	lw	a0,0(s9)
	j	.L220
.L275:
	lw	a5,0(s2)
	mv	s10,s11
	j	.L180
.L259:
	li	a4,6
	bgtu	a5,a4,.L170
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1000
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	j	.L170
.L278:
	sw	s1,244(sp)
	sw	s3,236(sp)
	sw	s4,232(sp)
	sw	s5,228(sp)
	sw	s6,224(sp)
	sw	s7,220(sp)
	sw	s8,216(sp)
	sw	s9,212(sp)
	sw	s10,208(sp)
	sw	s11,204(sp)
	call	__stack_chk_fail
.L218:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1160
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC39
	call	_printk
	mv	s11,s10
	j	.L217
.L223:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,568
	lla	a3,.LANCHOR0+228
	lla	a2,.LC0
	lla	a0,.LC22
	call	_printk
	lw	a0,0(s9)
	j	.L220
.L277:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1174
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,88(s8)
	mv	a2,s8
	lla	a0,.LC40
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L255
.L262:
	lla	t3,CDC_LOG_LEVEL_NAME
	sw	a5,-228(s0)
	lw	a1,8(t3)
	li	a4,1060
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,-228(s0)
	lw	a2,48(s3)
	lw	a3,52(s3)
	mv	a4,a5
	lla	a0,.LC29
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,-228(s0)
	j	.L190
.L283:
	addi	a3,a3,1
.L176:
	lw	a5,200(a5)
	bne	a5,zero,.L283
	j	.L175
.L271:
	lw	a5,84(s8)
	lla	t3,CDC_LOG_LEVEL_NAME
	lw	a1,20(t3)
	lw	a7,-220(s0)
	sw	a5,0(sp)
	li	a4,1022
	mv	a5,s6
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC25
	call	_printk
	j	.L183
.L269:
	lla	t3,CDC_LOG_LEVEL_NAME
	lw	a1,8(t3)
	li	a4,1152
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a3,624(s11)
	lw	a2,604(s11)
	lw	a1,588(s11)
	lla	a0,.LC37
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L213
.L267:
	lla	t3,CDC_LOG_LEVEL_NAME
	lw	a1,8(t3)
	li	a4,1111
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,16(s5)
	lw	a1,32(s10)
	lla	a0,.LC33
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L207
.L273:
	lla	t3,CDC_LOG_LEVEL_NAME
	lw	a1,12(t3)
	lw	a5,588(s11)
	li	a4,1147
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC36
	call	_printk
	j	.L209
.L274:
	lw	s4,232(sp)
	lw	s5,228(sp)
	lw	s7,220(sp)
	mv	s10,s11
	lla	t3,CDC_LOG_LEVEL_NAME
.L179:
	lw	a1,8(t3)
	li	a4,1157
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s6
	lla	a0,.LC38
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	mv	s11,s10
	bne	s6,zero,.L217
	j	.L275
.L232:
	li	s6,0
	lla	s9,pVcsGloblaCxt
	j	.L179
.L272:
	lla	t3,CDC_LOG_LEVEL_NAME
	lw	a1,8(t3)
	li	a4,1313
	lla	a3,.LANCHOR0+212
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,588(s11)
	lla	a0,.LC26
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L186
.L279:
	lw	a4,0(s2)
	lla	a5,CDC_LOG_LEVEL_NAME
	bgtu	a4,s7,.L197
	lw	a1,8(a5)
	li	a4,1082
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,36(s10)
	lw	a1,20(s5)
	lla	a0,.LC31
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L197
	.size	processFinishGroup.isra.0, .-processFinishGroup.isra.0
	.section	.rodata.str1.4
	.align	2
.LC41:
	.string	"%s: %s <%s:%u>: [%d]doResetVe start\n"
	.align	2
.LC42:
	.string	"reset intSta->info and err_info, size = %d"
	.align	2
.LC43:
	.string	"%s: %s <%s:%u>: had error irq: do reset ve again, loop_reset_cnt[%d]\n"
	.align	2
.LC44:
	.string	"%s: %s <%s:%u>: \033[40;31mloop_reset_cnt[%d] is overflow\033[0m\n"
	.align	2
.LC45:
	.string	"%s: %s <%s:%u>: [%d]doResetVe finish\n"
	.text
	.align	1
	.type	doResetVe, @function
doResetVe:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s2,144(sp)
	sw	s4,136(sp)
	sw	ra,156(sp)
	sw	s1,148(sp)
	sw	s3,140(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	sw	s7,124(sp)
	sw	s8,120(sp)
	addi	s0,sp,160
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	li	a5,5
	lla	s2,pVcsGloblaCxt
	bleu	a4,a5,.L313
.L285:
	li	s3,0
	li	s5,4096
	li	s8,2
	li	s7,1
	li	s6,5
.L286:
	lw	s1,0(s2)
	addi	s3,s3,1
	add	a5,s1,s5
	lw	a0,-1848(a5)
	beq	a0,zero,.L287
	lw	a5,0(s4)
	bleu	a5,s8,.L314
.L288:
	li	a2,320
	li	a1,0
	addi	a0,a0,4
	call	memset
	add	s1,s1,s5
	lw	a0,-1848(s1)
	li	a2,320
	li	a1,0
	addi	a0,a0,324
	call	memset
.L287:
	li	a0,1
	call	setupPauseToGetingOnlineInfo
	li	a0,1
	call	postMsgPauseSchedulerThread.isra.0
	lw	a5,0(s2)
	add	a5,a5,s5
	lw	a0,-1960(a5)
	call	vcuReset_justVcu
	lw	a5,0(s2)
	lw	a4,860(a5)
	lw	a0,864(a5)
	lw	a5,20(a4)
	jalr	a5
	bne	a0,s7,.L289
	lw	a5,0(s4)
	beq	s3,s6,.L290
	bgtu	a5,s6,.L286
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,2001
	mv	a5,s3
	lla	a3,.LANCHOR0+252
	lla	a2,.LC0
	lla	a0,.LC43
	call	_printk
	j	.L286
.L290:
	li	a4,6
	bleu	a5,a4,.L315
.L289:
	lw	a5,0(s2)
	li	s1,4096
	li	s3,24
	add	a5,a5,s1
	lw	a0,-1960(a5)
	li	s7,104
	li	s8,1
	call	vcuRestore
	lw	a5,0(s2)
	li	s6,8
	add	a5,a5,s1
	lw	a0,-1960(a5)
	li	s1,0
	call	vcuNeedTrigger
	li	a2,104
	li	a1,0
	addi	a0,s0,-160
	call	memset
	lw	a0,0(s2)
	addi	a0,a0,4
	call	mutex_lock
	lw	s5,0(s2)
	j	.L293
.L292:
	addi	s1,s1,1
	addi	s3,s3,104
	beq	s1,s6,.L316
.L293:
	mul	a5,s1,s7
	add	a5,s5,a5
	lw	a4,24(a5)
	beq	a4,zero,.L292
	lw	a5,92(a5)
	bne	a5,s8,.L292
	addi	a0,s5,4
	call	mutex_unlock
	add	s5,s5,s3
	mv	a1,s5
	mv	a3,s8
	addi	a0,s0,-160
	li	a2,12
	call	processFinishGroup.isra.0
	lw	a0,0(s2)
	addi	s1,s1,1
	addi	s3,s3,104
	addi	a0,a0,4
	call	mutex_lock
	lw	s5,0(s2)
	bne	s1,s6,.L293
.L316:
	addi	a0,s5,4
	call	mutex_unlock
	lw	a1,0(s2)
	li	a2,1
	addi	a3,a1,16
	addi	a1,a1,80
.L294:
	addi	a5,a3,-16
.L296:
	lw	a4,880(a5)
	beq	a4,zero,.L295
	sw	a2,1160(a4)
.L295:
	addi	a5,a5,4
	bne	a5,a3,.L296
	addi	a3,a5,16
	bne	a3,a1,.L294
	li	a0,0
	call	setupPauseToGetingOnlineInfo
	li	a0,0
	call	postMsgPauseSchedulerThread.isra.0
	lw	a4,0(s4)
	li	a5,5
	bleu	a4,a5,.L317
.L284:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L318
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
.L318:
	call	__stack_chk_fail
.L317:
	lw	a5,0(s2)
	li	a3,4096
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,a5,a3
	lw	a1,20(a4)
	lw	a5,-1832(a5)
	li	a4,2032
	lla	a3,.LANCHOR0+252
	lla	a2,.LC0
	lla	a0,.LC45
	call	_printk
	j	.L284
.L314:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1972
	lla	a3,.LANCHOR0+252
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a1,320
	lla	a0,.LC42
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s1,0(s2)
	add	a5,s1,s5
	lw	a0,-1848(a5)
	j	.L288
.L313:
	lw	a5,0(s2)
	li	a3,4096
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,a5,a3
	lw	a1,20(a4)
	lw	a5,-1832(a5)
	li	a4,1962
	lla	a3,.LANCHOR0+252
	lla	a2,.LC0
	lla	a0,.LC41
	call	_printk
	j	.L285
.L315:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,2004
	mv	a5,s3
	lla	a3,.LANCHOR0+252
	lla	a2,.LC0
	lla	a0,.LC44
	call	_printk
	j	.L289
	.size	doResetVe, .-doResetVe
	.section	.rodata.str1.4
	.align	2
.LC46:
	.string	"%s: %s <%s:%u>: invalid_reg_config\n"
	.text
	.align	1
	.type	invalid_reg_config, @function
invalid_reg_config:
	addi	sp,sp,-128
	sw	s0,120(sp)
	sw	s1,116(sp)
	sw	ra,124(sp)
	addi	s0,sp,128
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a5, 736(tp)
	sw	a5, -20(s0)
	li	a5, 0
	li	a5,5
	mv	s1,a0
	bleu	a4,a5,.L323
.L320:
	li	a2,104
	li	a1,0
	addi	a0,s0,-128
	call	memset
	mv	a1,s1
	addi	a0,s0,-128
	li	a3,1
	li	a2,-1
	call	processFinishGroup.isra.0
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L324
	lw	ra,124(sp)
	lw	s0,120(sp)
	lw	s1,116(sp)
	addi	sp,sp,128
	jr	ra
.L324:
	call	__stack_chk_fail
.L323:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1450
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC46
	call	_printk
	j	.L320
	.size	invalid_reg_config, .-invalid_reg_config
	.section	.rodata.str1.4
	.align	2
.LC47:
	.string	"%s: %s <%s:%u>: \033[40;31monline group unsupport offline conf\033[0m\n"
	.align	2
.LC48:
	.string	"%s: %s <%s:%u>: \033[40;31mgetOnlineParam failed\033[0m\n"
	.align	2
.LC49:
	.string	"cnt[%d], frameCnt = %d, senId = %d, bk_id = %d"
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: \033[40;31mupdateOnlineParam failed\033[0m\n"
	.align	2
.LC51:
	.string	"onine[0x%8x]: Sid = %d, Bid = %d, num = %d; ctx: Sid = %d, Bid = %d"
	.align	2
.LC52:
	.string	"%s: %s <%s:%u>: \033[40;31merror-onine[0x%8x]: Sid = %d, Bid = %d, num = %d; ctx: Sid = %d, Bid = %d\033[0m\n"
	.align	2
.LC53:
	.string	"%s: %s <%s:%u>: \033[40;31merror addrY: 0x%x, 0x%x, ch %d s%db%d\033[0m\n"
	.align	2
.LC54:
	.string	"%s: %s <%s:%u>: \033[40;31merror addrC0: 0x%x, 0x%x, ch %d s%db%d\033[0m\n"
	.align	2
.LC55:
	.string	"%s: %s <%s:%u>: \033[40;31merror addrC1: 0x%x, 0x%x, ch %d s%db%d\033[0m\n"
	.align	2
.LC56:
	.string	"addr info[%d][%d]: 0x%x, 0x%x, 0x%x, 0x%x"
	.align	2
.LC57:
	.string	"%s: %s <%s:%u>: \033[40;31minvalid %u\033[0m\n"
	.align	2
.LC58:
	.string	"%s: %s <%s:%u>: \033[40;31mgroupBufSize is not enough: %d, %d\033[0m\n"
	.align	2
.LC59:
	.string	"%s: %s <%s:%u>: \033[40;31mnRtUpdateOnlineNum[%d] is overflow\033[0m\n"
	.align	2
.LC60:
	.string	"shareBufNum = %d, codecType = %d, nFrameConfNum = %d"
	.align	2
.LC61:
	.string	"%s: %s <%s:%u>: nFrameConfNum[%d] overflow\n"
	.align	2
.LC62:
	.string	"%s: %s <%s:%u>: [%d]duration-time of RegConf to vcu is unnormal: %lld ms > 200 ms, sId: %d, bkId: %d\n"
	.align	2
.LC63:
	.string	"online-confVcu-S%dB%d-W[%d]-CsiCnt[%d]"
	.align	2
.LC64:
	.string	"%s: %s <%s:%u>: \033[40;31m[%d]big nDiffOnlineInfoTime = %lld us, %lld ms, sId: %d, bkId: %d\033[0m\n"
	.text
	.align	1
	.type	updateRegConfToVcuOnline.constprop.0, @function
updateRegConfToVcuOnline.constprop.0:
	addi	sp,sp,-320
	sw	s0,312(sp)
	sw	s1,308(sp)
	sw	s3,300(sp)
	sw	s6,288(sp)
	sw	s9,276(sp)
	sw	ra,316(sp)
	sw	s2,304(sp)
	sw	s4,296(sp)
	sw	s5,292(sp)
	sw	s10,272(sp)
	addi	s0,sp,320
	lla	s9,pVcsGloblaCxt
	lw	s2,0(s9)
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	mv	s3,a0
	lw	a5,856(s2)
	addi	a0,s0,-232
	sw	zero,56(s3)
	sw	zero,72(s3)
	li	a2,96
	li	a1,0
	sw	a5,-272(s0)
	call	memset
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-1740(a5)
	li	s6,1
	sw	s6,-136(s0)
	add	a4,a4,s6
	sw	a4,-1740(a5)
	lw	s1,0(s3)
	beq	s1,zero,.L400
	sw	s7,284(sp)
	sw	s8,280(sp)
	sw	s11,268(sp)
	lw	a5,200(s1)
	li	a2,29421568
	li	s5,0
	sw	a5,0(s3)
	addi	a3,a2,-1416
	addi	a4,a2,-1412
	addi	a5,a2,-1408
	sw	s5,-256(s0)
	sw	zero,200(s1)
	addi	s11,a2,-1476
	sw	a3,-252(s0)
	sw	a4,-264(s0)
	sw	a5,-268(s0)
	li	s10,0
	li	s7,0
	li	s8,0
	sw	zero,-244(s0)
	li	s4,0
	sw	s6,-248(s0)
	mv	s5,s3
.L390:
	lw	a5,16(s1)
	lw	s6,188(s1)
	beq	a5,zero,.L451
	lw	a4,12(s1)
	li	a5,3
	bgtu	a4,a5,.L332
	lw	a5,672(s6)
	li	a4,-1
	lw	s2,684(s6)
	addi	s8,s6,628
	mv	a1,s8
	sw	a4,708(s6)
	sw	zero,712(s6)
	mv	a0,s6
	jalr	a5
	lw	a5,0(s2)
	li	s3,4096
	mv	s7,a0
	add	a5,a5,s3
	lw	a5,-1476(a5)
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	sw	a5,1176(s6)
	call	ktime_get
	sw	a0,-256(s0)
	sw	a1,-260(s0)
	lw	a5,0(s10)
	blt	s7,zero,.L452
	li	a4,2
	bleu	a5,a4,.L453
.L335:
	lw	a5,-248(s0)
	beq	a5,zero,.L336
	sw	s7,76(s5)
	lw	a5,12(s1)
	sw	a5,80(s5)
.L336:
	sw	s7,1184(s6)
	lw	s3,48(s1)
	lw	s2,64(s1)
	lw	a4,36(s1)
	lw	a5,676(s6)
	srli	s3,s3,2
	mv	a3,s3
	mv	a2,s2
	mv	a1,s8
	mv	a0,s6
	jalr	a5
	sw	a0,-248(s0)
	bne	a0,zero,.L454
	lw	a5,0(s9)
	li	a4,4096
	add	a5,a5,a4
	lw	t1,-1712(a5)
	beq	t1,zero,.L455
.L339:
	lw	a5,8(s1)
	lw	a3,12(s1)
	lw	a4,72(s5)
	slli	a5,a5,2
	add	a5,a5,a3
	li	a3,1
	sll	a5,a3,a5
	or	a5,a4,a5
	sw	a5,72(s5)
	lw	a5,8(s1)
	li	a4,2
	beq	a5,a4,.L407
	snez	s3,a5
	bgtu	a5,a4,.L456
.L365:
	lw	a0,-256(s0)
	lw	a1,-260(s0)
	li	a2,1000
	li	a3,0
	call	__divdi3
	sw	a0,-256(s0)
	sw	s3,84(s5)
	mv	s10,a1
.L332:
	lw	a4,56(s5)
	lw	a6,8(s5)
	slli	a4,a4,5
	addi	a5,a4,32
	bgtu	a5,a6,.L457
	lw	a0,24(s5)
	li	a2,32
	addi	a1,s1,156
	add	a0,a0,a4
	call	memcpy
	beq	s4,zero,.L408
	mv	a5,s4
.L369:
	mv	a4,a5
	lw	a5,200(a5)
	bne	a5,zero,.L369
	sw	s1,200(a4)
.L368:
	sw	zero,200(s1)
	lw	a4,56(s5)
	lw	a5,0(s9)
	li	a3,1
	addi	a4,a4,1
	sw	a4,56(s5)
	lw	a4,16(s6)
	li	a2,4096
	add	a5,a5,a2
	add	a4,a4,a3
	sw	a4,16(s6)
	sw	a3,624(s6)
	lw	a5,-1828(a5)
	and	a5,a5,a3
	beq	a5,zero,.L370
	mv	a1,s1
	mv	a0,s6
	call	print_before_enc_reg.part.0
.L370:
	lw	a5,4(s8)
	li	a4,1
	beq	a5,a4,.L458
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L459
.L375:
	sw	zero,-136(s0)
.L374:
	lw	s1,0(s5)
	beq	s1,zero,.L376
	lw	a5,200(s1)
	sw	a5,0(s5)
	sw	zero,200(s1)
.L376:
	lw	a5,56(s5)
	li	a4,32
	bgtu	a5,a4,.L460
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a4,1168(s6)
	lw	a5,1172(s6)
	lw	t5,684(s6)
	mv	s2,a0
	or	a2,a4,a5
	lw	a3,16(t5)
	mv	s3,a1
	beq	a2,zero,.L379
	sub	a4,a0,a4
	sub	a5,a1,a5
	sgtu	a2,a4,a0
	sub	a2,a5,a2
	bgt	a2,zero,.L409
	bne	a2,zero,.L379
	li	a5,200704
	addi	a5,a5,-704
	bleu	a4,a5,.L379
.L409:
	beq	a3,zero,.L382
	lw	a3,24(t5)
	li	a5,10
	ble	a3,a5,.L389
	lw	a3,580(s6)
	li	a5,1
	beq	a3,a5,.L461
.L388:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a3,a5,.L387
.L389:
	sw	zero,-136(s0)
.L384:
	lw	a5,16(s6)
	sw	s2,1168(s6)
	sw	s3,1172(s6)
	sw	a5,88(s5)
	bne	s1,zero,.L390
	mv	s3,s5
	lw	s5,-256(s0)
	mv	s2,s6
.L448:
	mv	s1,s2
	lw	s7,284(sp)
	lw	s2,0(s9)
	lw	s8,280(sp)
	lw	s11,268(sp)
	j	.L326
.L382:
	lw	a3,580(s6)
	li	a5,1
	beq	a3,a5,.L462
.L386:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a3,a5,.L384
.L387:
	mv	a0,a4
	mv	a1,a2
	li	a3,0
	li	a2,1000
	sw	t5,-260(s0)
	call	__divdi3
	lw	a4,596(s6)
	lw	a5,16(s6)
	lla	a3,CDC_LOG_LEVEL_NAME
	sw	a4,4(sp)
	lw	a4,592(s6)
	mv	a7,a1
	lw	a1,20(a3)
	mv	a6,a0
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+284
	li	a4,1749
	lla	a2,.LC0
	lla	a0,.LC62
	call	_printk
	lw	t5,-260(s0)
	lw	a3,16(t5)
.L379:
	beq	a3,zero,.L384
	sw	zero,-136(s0)
	j	.L384
.L458:
	lw	a3,-244(s0)
	li	a4,2
	bleu	a3,a4,.L372
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L463
.L373:
	lw	a5,-244(s0)
	addi	a5,a5,1
	sw	a5,-244(s0)
	j	.L374
.L408:
	mv	s4,s1
	j	.L368
.L456:
	li	a4,3
	bne	a5,a4,.L464
.L407:
	mv	s3,a5
	j	.L365
.L455:
	lw	a5,684(s6)
	lw	a4,0(s10)
	lw	a5,0(a5)
	lw	t0,576(a5)
	beq	s3,zero,.L402
	slli	s3,s3,2
	add	t5,s2,s3
	li	t6,0
	li	s3,0
	li	t2,2
	li	t4,6
	j	.L363
.L341:
	lw	a3,-252(s0)
	beq	a5,a3,.L465
	lw	a3,-264(s0)
	beq	a5,a3,.L466
	lw	a3,-268(s0)
	beq	a5,a3,.L467
.L345:
	addi	s2,s2,4
	beq	t5,s2,.L340
.L363:
	lw	a5,0(s2)
	bne	a5,s11,.L341
	lw	t3,4(s2)
	srli	a7,t3,12
	andi	a7,a7,15
	bleu	a4,t2,.L468
.L342:
	lw	a5,592(s6)
	beq	a7,a5,.L469
.L343:
	bgtu	a4,t4,.L345
.L470:
	lw	a2,596(s6)
	sw	t5,-288(s0)
	sw	t6,-284(s0)
	sw	t1,-280(s0)
	sw	t0,-276(s0)
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,24(a3)
	srli	a4,t3,16
	srli	a3,t3,8
	andi	a4,a4,0xff
	mv	a6,a7
	sw	a4,0(sp)
	sw	a2,8(sp)
	sw	a5,4(sp)
	andi	a7,a3,15
	li	a4,596
	mv	a5,t3
	lla	a3,.LANCHOR0+312
	lla	a2,.LC0
	lla	a0,.LC52
	call	_printk
	lw	a4,0(s10)
	lw	t0,-276(s0)
	lw	t1,-280(s0)
	lw	t6,-284(s0)
	lw	t5,-288(s0)
	li	t2,2
	li	t4,6
	j	.L345
.L469:
	lw	a2,596(s6)
	srli	a3,t3,8
	andi	a3,a3,15
	bne	a3,a2,.L343
	bne	t3,zero,.L345
	bgtu	a4,t4,.L345
	j	.L470
.L465:
	lw	a6,1144(s6)
	lw	t1,4(s2)
	bne	a6,zero,.L347
	sw	t1,1144(s6)
	li	a5,1
	beq	t0,a5,.L471
.L351:
	sw	t1,1144(s6)
.L473:
	addi	s2,s2,4
	bne	t5,s2,.L363
.L340:
	li	a5,2
	bgtu	a4,a5,.L339
	sw	t6,-280(s0)
	sw	t1,-276(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,637
	lla	a3,.LANCHOR0+312
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	t6,-280(s0)
	lw	t1,-276(s0)
	lw	a2,596(s6)
	lw	a1,592(s6)
	mv	a5,t6
	mv	a4,s3
	mv	a3,t1
	li	a6,0
	lla	a0,.LC56
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L339
.L466:
	lw	a6,1148(s6)
	lw	s3,4(s2)
	bne	a6,zero,.L353
	sw	s3,1148(s6)
	li	a5,1
	beq	t0,a5,.L472
.L357:
	sw	s3,1148(s6)
	j	.L345
.L372:
	lw	a4,-244(s0)
	slli	a4,a4,5
	addi	a4,a4,-64
	add	a4,a4,s0
	sw	a5,-168(a4)
	lw	a5,8(s1)
	sw	a5,-164(a4)
	lw	a5,12(s1)
	sw	a5,-160(a4)
	lw	a5,80(s8)
	sw	a5,-156(a4)
	lw	a5,84(s8)
	sw	s7,-148(a4)
	sw	a5,-152(a4)
	lw	a5,64(s1)
	sw	a5,-144(a4)
	lw	a5,48(s1)
	sw	a5,-140(a4)
	j	.L373
.L347:
	li	a5,1
	bne	t0,a5,.L351
	beq	t1,a6,.L351
.L349:
	li	a5,6
	bgtu	a4,a5,.L351
	lw	a5,596(s6)
	lw	a7,588(s6)
	sw	t5,-288(s0)
	sw	a5,4(sp)
	lw	a5,592(s6)
	sw	t6,-284(s0)
	sw	t0,-280(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+312
	sw	a5,0(sp)
	li	a4,606
	mv	a5,t1
	lla	a2,.LC0
	lla	a0,.LC53
	sw	t1,-276(s0)
	call	_printk
	lw	t1,-276(s0)
	lw	a4,0(s10)
	lw	t5,-288(s0)
	lw	t6,-284(s0)
	lw	t0,-280(s0)
	li	t4,6
	li	t2,2
	sw	t1,1144(s6)
	j	.L473
.L467:
	lw	a6,1152(s6)
	lw	t6,4(s2)
	bne	a6,zero,.L358
	sw	t6,1152(s6)
	li	a5,1
	beq	t0,a5,.L474
.L362:
	sw	t6,1152(s6)
	j	.L345
.L353:
	li	a5,1
	bne	t0,a5,.L357
	beq	s3,a6,.L357
.L355:
	li	a5,6
	bgtu	a4,a5,.L357
	lw	a5,596(s6)
	lw	a7,588(s6)
	sw	t5,-288(s0)
	sw	a5,4(sp)
	lw	a5,592(s6)
	sw	t6,-284(s0)
	sw	t1,-280(s0)
	sw	t0,-276(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+312
	sw	a5,0(sp)
	li	a4,615
	mv	a5,s3
	lla	a2,.LC0
	lla	a0,.LC54
	call	_printk
	lw	a4,0(s10)
	lw	t5,-288(s0)
	lw	t6,-284(s0)
	lw	t1,-280(s0)
	lw	t0,-276(s0)
	li	t4,6
	li	t2,2
	sw	s3,1148(s6)
	j	.L345
.L358:
	li	a5,1
	bne	t0,a5,.L362
	beq	t6,a6,.L362
.L360:
	li	a5,6
	bgtu	a4,a5,.L362
	lw	a5,596(s6)
	lw	a7,588(s6)
	sw	t5,-288(s0)
	sw	a5,4(sp)
	lw	a5,592(s6)
	sw	t1,-284(s0)
	sw	t0,-280(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+312
	sw	a5,0(sp)
	li	a4,624
	mv	a5,t6
	lla	a2,.LC0
	lla	a0,.LC55
	sw	t6,-276(s0)
	call	_printk
	lw	t6,-276(s0)
	lw	a4,0(s10)
	lw	t5,-288(s0)
	lw	t1,-284(s0)
	lw	t0,-280(s0)
	li	t4,6
	li	t2,2
	sw	t6,1152(s6)
	j	.L345
.L464:
	lw	a3,0(s10)
	li	a4,6
	mv	s3,s5
	bleu	a3,a4,.L475
.L329:
	bne	s4,zero,.L331
	sw	zero,200(s1)
	mv	s4,s1
	lw	s1,0(s3)
	beq	s1,zero,.L476
.L397:
	lw	a5,200(s1)
	sw	a5,0(s3)
	sw	zero,200(s1)
.L331:
	mv	a5,s4
.L396:
	mv	a4,a5
	lw	a5,200(a5)
	bne	a5,zero,.L396
	sw	s1,200(a4)
	sw	zero,200(s1)
	lw	s1,0(s3)
	bne	s1,zero,.L397
.L476:
	mv	a0,s3
	sw	s4,0(s3)
	call	invalid_reg_config
	lw	s7,284(sp)
	lw	s8,280(sp)
	lw	s11,268(sp)
	li	a0,-1
.L325:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L477
	lw	ra,316(sp)
	lw	s0,312(sp)
	lw	s1,308(sp)
	lw	s2,304(sp)
	lw	s3,300(sp)
	lw	s4,296(sp)
	lw	s5,292(sp)
	lw	s6,288(sp)
	lw	s9,276(sp)
	lw	s10,272(sp)
	addi	sp,sp,320
	jr	ra
.L400:
	li	s4,0
	li	s5,0
	li	s10,0
.L326:
	li	a5,4096
	sw	s4,0(s3)
	add	a5,s2,a5
	lw	a5,-1952(a5)
	li	a4,255
	addi	a5,a5,1
	bgtu	a5,a4,.L478
.L391:
	li	s4,4096
	add	s2,s2,s4
	sw	a5,-1952(s2)
	li	a5,1
	sw	a5,60(s3)
	lw	a4,-1952(s2)
	lw	a2,12(s3)
	lw	a1,24(s3)
	lw	a0,-272(s0)
	sw	a4,64(s3)
	sw	a5,68(s3)
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a5,0(s9)
	mv	a1,s3
	addi	a2,s0,-232
	add	a5,a5,s4
	lw	a0,-1960(a5)
	call	vcuUpdateGroupFrameConf
	call	ktime_get
	mv	s3,a0
	mv	s2,a1
	beq	s1,zero,.L398
	lw	a5,0(s9)
	add	a5,a5,s4
	lw	a5,-1692(a5)
	beq	a5,zero,.L393
	li	a2,64
	li	a1,0
	addi	a0,s0,-132
	call	memset
	lw	a5,724(s1)
	lw	a6,1184(s1)
	lw	a4,652(s1)
	lw	a3,648(s1)
	li	a1,64
	addi	a0,s0,-132
	lla	a2,.LC63
	call	snprintf
	lw	a5,0(s9)
	addi	a1,s0,-132
	add	a5,a5,s4
	lw	a0,-1692(a5)
	call	trace_record
.L393:
	mv	a1,s2
	mv	a0,s3
	li	a2,1000
	li	a3,0
	call	__divdi3
	sub	s5,a0,s5
	sub	s2,a1,s10
	sgtu	a0,s5,a0
	sub	s2,s2,a0
	bgt	s2,zero,.L410
	beq	s2,zero,.L479
.L398:
	li	a0,0
	j	.L325
.L462:
	lw	a5,68(s8)
	bne	a5,zero,.L386
	j	.L384
.L471:
	beq	t1,zero,.L349
	sw	t1,1144(s6)
	j	.L473
.L472:
	beq	s3,zero,.L355
	sw	s3,1148(s6)
	j	.L345
.L478:
	li	a5,0
	j	.L391
.L461:
	lw	a5,68(s8)
	beq	a5,zero,.L389
	j	.L388
.L474:
	beq	t6,zero,.L360
	sw	t6,1152(s6)
	j	.L345
.L451:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	mv	s3,s5
	bgtu	a4,a5,.L329
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1633
	lla	a3,.LANCHOR0+284
	lla	a2,.LC0
	lla	a0,.LC47
	call	_printk
	j	.L329
.L460:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	mv	s3,s5
	mv	s2,s6
	lw	s5,-256(s0)
	bgtu	a3,a4,.L448
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+284
	li	a4,1739
	lla	a2,.LC0
	lla	a0,.LC61
	call	_printk
	j	.L448
.L402:
	li	t6,0
	j	.L340
.L457:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	mv	s3,s5
	bgtu	a3,a4,.L329
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+284
	li	a4,1700
	lla	a2,.LC0
	lla	a0,.LC58
	call	_printk
	j	.L329
.L479:
	li	a5,53248
	addi	a5,a5,-2048
	bleu	s5,a5,.L398
.L410:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L398
	lw	a4,596(s1)
	lw	s3,16(s1)
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	a4,12(sp)
	lw	a4,592(s1)
	li	a2,1000
	li	a3,0
	sw	a4,8(sp)
	lw	s1,24(a5)
	mv	a0,s5
	mv	a1,s2
	call	__divdi3
	sw	a0,0(sp)
	sw	a1,4(sp)
	mv	a6,s5
	mv	a7,s2
	mv	a5,s3
	mv	a1,s1
	li	a4,1787
	lla	a3,.LANCHOR0+284
	lla	a2,.LC0
	lla	a0,.LC64
	call	_printk
	li	a0,0
	j	.L325
.L452:
	li	a4,6
	mv	s3,s5
	bgtu	a5,a4,.L329
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1647
	lla	a3,.LANCHOR0+284
	lla	a2,.LC0
	lla	a0,.LC48
	call	_printk
	j	.L329
.L454:
	lw	a4,0(s10)
	li	a5,6
	mv	s3,s5
	bgtu	a4,a5,.L329
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1670
	lla	a3,.LANCHOR0+284
	lla	a2,.LC0
	lla	a0,.LC50
	call	_printk
	j	.L329
.L477:
	sw	s7,284(sp)
	sw	s8,280(sp)
	sw	s11,268(sp)
	call	__stack_chk_fail
.L463:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1717
	mv	a5,a3
	lla	a2,.LC0
	lla	a3,.LANCHOR0+284
	lla	a0,.LC59
	call	_printk
	j	.L373
.L468:
	sw	t5,-296(s0)
	sw	t6,-292(s0)
	sw	t1,-288(s0)
	sw	t0,-284(s0)
	sw	a7,-280(s0)
	sw	t3,-276(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,591
	lla	a3,.LANCHOR0+312
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	t3,-276(s0)
	lw	a7,-280(s0)
	lw	a6,596(s6)
	lw	a5,592(s6)
	srli	a4,t3,16
	srli	a3,t3,8
	andi	a4,a4,0xff
	mv	a2,a7
	mv	a1,t3
	andi	a3,a3,15
	lla	a0,.LC51
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a4,0(s10)
	lw	t5,-296(s0)
	lw	t6,-292(s0)
	lw	t1,-288(s0)
	lw	t0,-284(s0)
	lw	a7,-280(s0)
	lw	t3,-276(s0)
	li	t4,6
	li	t2,2
	j	.L342
.L453:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1657
	lla	a3,.LANCHOR0+284
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,0(s9)
	lw	a4,12(s1)
	lw	a3,8(s1)
	add	a5,a5,s3
	lw	a1,-1740(a5)
	mv	a2,s7
	lla	a0,.LC49
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L335
.L475:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+284
	li	a4,1693
	lla	a2,.LC0
	lla	a0,.LC57
	call	_printk
	j	.L329
.L459:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1731
	lla	a3,.LANCHOR0+284
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a3,56(s5)
	lw	a2,580(s6)
	lw	a1,4(s8)
	lla	a0,.LC60
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L375
	.size	updateRegConfToVcuOnline.constprop.0, .-updateRegConfToVcuOnline.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC65:
	.string	"in 0x%x out 0x%x size %d"
	.align	2
.LC66:
	.string	"**cId[%d]: config reg to vcu, nFrameConfNum = %d, nRegCnt = %d, pCurGroup = %p, groupNum = %d, HoldByHwGroupNum = %d"
	.align	2
.LC67:
	.string	"offline-confVcu-offId[%d]-W[%d]-cnt[%d]"
	.align	2
.LC68:
	.string	"hw_ve"
	.text
	.align	1
	.type	updateRegConfToVcuOffline.constprop.0, @function
updateRegConfToVcuOffline.constprop.0:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s2,144(sp)
	sw	s7,124(sp)
	sw	ra,156(sp)
	sw	s9,116(sp)
	addi	s0,sp,160
	lla	s7,pVcsGloblaCxt
	lw	a5,0(s7)
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	sw	a1,-148(s0)
	lw	s9,856(a5)
	mv	s2,a0
	beq	a0,zero,.L481
	sw	s1,148(sp)
	sw	s3,140(sp)
	sw	s8,120(sp)
	sw	s10,112(sp)
	sw	s11,108(sp)
	lw	s1,0(a0)
	sw	zero,56(a0)
	beq	s1,zero,.L505
	sw	s4,136(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	lw	a5,200(s1)
	li	s10,0
	lla	s11,CDC_GLOBAL_LOG_LEVEL
	sw	a5,0(a0)
	sw	zero,200(s1)
	lw	a0,56(a0)
	li	s6,32
	li	s5,2
	li	s4,1
.L495:
	lw	a6,8(s2)
	slli	a0,a0,5
	addi	a5,a0,32
	lw	s3,188(s1)
	bgtu	a5,a6,.L527
	lw	a5,24(s2)
	li	a2,32
	addi	a1,s1,156
	add	a0,a5,a0
	call	memcpy
	lw	a5,0(s11)
	bleu	a5,s5,.L528
.L489:
	beq	s10,zero,.L507
	mv	a5,s10
.L491:
	mv	a4,a5
	lw	a5,200(a5)
	bne	a5,zero,.L491
	sw	s1,200(a4)
	sw	zero,200(s1)
	lw	a5,56(s2)
	addi	a5,a5,1
	sw	a5,56(s2)
	lw	s8,24(s1)
	sw	s4,624(s3)
	lw	s1,0(s2)
	beq	s1,zero,.L529
.L492:
	lw	a5,200(s1)
	sw	a5,0(s2)
	sw	zero,200(s1)
	lw	a0,56(s2)
	mv	a5,a0
	bleu	a0,s6,.L495
.L493:
	lw	a3,0(s11)
	li	a4,5
	bgtu	a3,a4,.L526
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+332
	li	a4,1506
	lla	a2,.LC0
	lla	a0,.LC61
	call	_printk
	lw	s4,136(sp)
	lw	s5,132(sp)
	lw	s6,128(sp)
	j	.L482
.L507:
	sw	zero,200(s1)
	lw	a5,56(s2)
	mv	s10,s1
	addi	a5,a5,1
	sw	a5,56(s2)
	lw	s8,24(s1)
	sw	s4,624(s3)
	lw	s1,0(s2)
	bne	s1,zero,.L492
.L529:
	lw	a5,56(s2)
	li	a4,32
	bgtu	a5,a4,.L493
.L526:
	lw	s4,136(sp)
	lw	s5,132(sp)
	lw	s6,128(sp)
.L482:
	lw	a0,0(s7)
	li	a5,4096
	sw	s10,0(s2)
	add	a5,a0,a5
	lw	a5,-1952(a5)
	li	a4,255
	addi	a5,a5,1
	bgtu	a5,a4,.L530
.L497:
	li	a4,4096
	add	a4,a0,a4
	sw	a5,-1952(a4)
	li	a5,1
	sw	a5,60(s2)
	lw	a4,-1952(a4)
	addi	a0,a0,4
	sw	a5,68(s2)
	sw	a4,64(s2)
	sw	zero,72(s2)
	sw	s8,88(s2)
	call	mutex_lock
	lw	a0,0(s7)
	li	s1,0
	addi	a5,a0,24
	addi	a3,a0,856
.L499:
	lw	a4,0(a5)
	beq	a4,zero,.L498
	lw	a4,68(a5)
	addi	a4,a4,-1
	seqz	a4,a4
	add	s1,s1,a4
.L498:
	addi	a5,a5,104
	bne	a5,a3,.L499
	addi	a0,a0,4
	call	mutex_unlock
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L531
.L500:
	lw	a2,12(s2)
	lw	a1,24(s2)
	mv	a0,s9
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a5,0(s7)
	li	s1,4096
	mv	a1,s2
	add	a5,a5,s1
	lw	a0,-1960(a5)
	li	a2,0
	call	vcuUpdateGroupFrameConf
	lw	a5,0(s7)
	add	a4,a5,s1
	lw	a4,-1692(a4)
	beq	a4,zero,.L501
	li	a2,64
	li	a1,0
	addi	a0,s0,-132
	call	memset
	lw	a5,16(s3)
	lw	a4,724(s3)
	lw	a3,584(s3)
	lla	a2,.LC67
	li	a1,64
	addi	a0,s0,-132
	call	snprintf
	lw	a5,0(s7)
	addi	a1,s0,-132
	add	a5,a5,s1
	lw	a0,-1692(a5)
	call	trace_record
	lw	a5,0(s7)
.L501:
	li	a4,4096
	add	a5,a5,a4
	lw	a0,-1856(a5)
	beq	a0,zero,.L502
	li	a3,8192
	addi	a3,a3,1808
	li	a4,0
	addi	a0,a0,576
	mv	a1,a3
	mv	a2,a4
	lla	a5,.LC68
	call	create_and_set_time
.L502:
	lw	s1,148(sp)
	lw	s3,140(sp)
	lw	s8,120(sp)
	lw	s10,112(sp)
	lw	s11,108(sp)
	li	a0,0
.L480:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L532
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s2,144(sp)
	lw	s7,124(sp)
	lw	s9,116(sp)
	addi	sp,sp,160
	jr	ra
.L530:
	li	a5,0
	j	.L497
.L534:
	sw	s10,0(s2)
	lw	s1,148(sp)
	lw	s3,140(sp)
	lw	s4,136(sp)
	lw	s5,132(sp)
	lw	s6,128(sp)
	lw	s8,120(sp)
	lw	s10,112(sp)
	lw	s11,108(sp)
.L481:
	mv	a0,s2
	call	invalid_reg_config
	li	a0,-1
	j	.L480
.L527:
	lw	a3,0(s11)
	li	a4,6
	bleu	a3,a4,.L533
.L484:
	bne	s10,zero,.L488
	mv	s10,s1
.L485:
	sw	zero,200(s1)
	lw	s1,0(s2)
	beq	s1,zero,.L534
	lw	a5,200(s1)
	sw	a5,0(s2)
	sw	zero,200(s1)
.L488:
	mv	a5,s10
.L486:
	mv	a4,a5
	lw	a5,200(a5)
	bne	a5,zero,.L486
	sw	s1,200(a4)
	j	.L485
.L505:
	li	s10,0
	li	s3,0
	li	s8,0
	lla	s11,CDC_GLOBAL_LOG_LEVEL
	j	.L482
.L532:
	sw	s1,148(sp)
	sw	s3,140(sp)
	sw	s4,136(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	sw	s8,120(sp)
	sw	s10,112(sp)
	sw	s11,108(sp)
	call	__stack_chk_fail
.L533:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+332
	li	a4,1482
	lla	a2,.LC0
	lla	a0,.LC58
	call	_printk
	j	.L484
.L528:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1495
	lla	a3,.LANCHOR0+332
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a3,164(s1)
	lw	a2,176(s1)
	lw	a1,160(s1)
	lla	a0,.LC65
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L489
.L531:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1525
	lla	a3,.LANCHOR0+332
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,84(s2)
	lw	a2,56(s2)
	lw	a1,-148(s0)
	mv	a6,s1
	mv	a3,s8
	mv	a4,s2
	lla	a0,.LC66
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L500
	.size	updateRegConfToVcuOffline.constprop.0, .-updateRegConfToVcuOffline.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC69:
	.string	"%s: %s <%s:%u>: as error group to process, group[%d]\n"
	.text
	.align	1
	.type	post_all_wait_ch, @function
post_all_wait_ch:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s2,144(sp)
	sw	s3,140(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	sw	s7,124(sp)
	sw	s8,120(sp)
	sw	s9,116(sp)
	sw	s10,112(sp)
	sw	ra,156(sp)
	sw	s1,148(sp)
	sw	s4,136(sp)
	addi	s0,sp,160
	li	s3,24
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	li	s2,0
	lla	s9,pVcsGloblaCxt
	li	s8,104
	li	s10,1
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	li	s5,5
	li	s7,8
	j	.L538
.L536:
	addi	s2,s2,1
	addi	s3,s3,104
	beq	s2,s7,.L545
.L538:
	mul	s1,s2,s8
	lw	a5,0(s9)
	add	s1,a5,s1
	lw	a4,24(s1)
	beq	a4,zero,.L536
	lw	a4,92(s1)
	bne	a4,s10,.L536
	li	a2,104
	li	a1,0
	addi	a0,s0,-160
	add	s4,a5,s3
	call	memset
	lw	a5,0(s6)
	bleu	a5,s5,.L546
.L537:
	mv	a1,s4
	li	a3,1
	li	a2,-1
	addi	a0,s0,-160
	addi	s2,s2,1
	call	processFinishGroup.isra.0
	addi	s3,s3,104
	bne	s2,s7,.L538
.L545:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L547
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
	lw	s9,116(sp)
	lw	s10,112(sp)
	addi	sp,sp,160
	jr	ra
.L547:
	call	__stack_chk_fail
.L546:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lw	a5,108(s1)
	li	a4,4096
	addi	a4,a4,-2029
	lla	a3,.LANCHOR0+360
	lla	a2,.LC0
	lla	a0,.LC69
	call	_printk
	j	.L537
	.size	post_all_wait_ch, .-post_all_wait_ch
	.section	.rodata.str1.4
	.align	2
.LC70:
	.string	"%s: %s <%s:%u>: stop, dont wait interrup\n"
	.align	2
.LC71:
	.string	"end interrupt, diffTime = %lld us, %lld ms"
	.align	2
.LC72:
	.string	"big-diffTime = %lld us, %lld ms"
	.align	2
.LC73:
	.string	"done_finish"
	.align	2
.LC74:
	.string	"IntCnt %d ve wait interrupt normal"
	.align	2
.LC75:
	.string	"%s: %s <%s:%u>: \033[40;31mIntCnt[%d], finishFrameNum is 0, error case, do reset, groupNum[%d]\033[0m\n"
	.align	2
.LC76:
	.string	"%s: %s <%s:%u>: had frame in group not encode finish: finishNum[%d] < totalNum[%d]\n"
	.align	2
.LC77:
	.string	"%s: %s <%s:%u>: \033[40;31mcannot find match groudId[%d], groupNum[%d], this is fatal error, diffTime: %lld us, %lld ms, intCnt = %d\033[0m\n"
	.align	2
.LC78:
	.string	"%s: %s <%s:%u>: \033[40;31mmRegConfGroup[%d].groupQueue = %p\033[0m\n"
	.align	2
.LC79:
	.string	"%s: %s <%s:%u>: \033[40;31mbHoldByHwFlag[%d] = %d, groupNum = %d\033[0m\n"
	.align	2
.LC80:
	.string	"%s: %s <%s:%u>: \033[40;31mnHoldByHwNum = %d\033[0m\n"
	.align	2
.LC81:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not find the error group as nHoldByHwNum-group[%d] is more than 1\033[0m\n"
	.align	2
.LC82:
	.string	"%s: %s <%s:%u>: \033[40;31mcannot find match groudId[%d], this is fatal error\033[0m\n"
	.align	2
.LC83:
	.string	"%s: %s <%s:%u>: \033[40;31merr-IntCnt %d ve wait interrupt error: vbv_overflow[%d], overwrite[%d], bNoFrameConfig[%d]\033[0m\n"
	.align	2
.LC84:
	.string	"%s: %s <%s:%u>: \033[40;31mhave no loger\033[0m\n"
	.align	2
.LC85:
	.string	"%s: %s <%s:%u>: i = %03d, time = %lld us, diffT = %08lld us, name  = %s\n"
	.align	2
.LC86:
	.string	"ve-top"
	.align	2
.LC87:
	.string	"ve-vcu"
	.align	2
.LC88:
	.string	"ve-encpp"
	.align	2
.LC89:
	.string	"ve-ahb0"
	.align	2
.LC90:
	.string	"ve-ahb1"
	.align	2
.LC91:
	.string	"ve-ahb2"
	.align	2
.LC92:
	.string	"%s: %s <%s:%u>: \033[40;31m%d ve wait interrupt timeout and had frameConfigNum, do reset, time = %lld ms\033[0m\n"
	.align	2
.LC93:
	.string	"%s: %s <%s:%u>: interrupt unknown err ret %d\n"
	.text
	.align	1
	.type	waitInerruptAndProcessGroup.isra.0, @function
waitInerruptAndProcessGroup.isra.0:
	addi	sp,sp,-208
	sw	ra,204(sp)
	sw	s0,200(sp)
	sw	s1,196(sp)
	sw	s2,192(sp)
	sw	s6,176(sp)
	addi	s0,sp,208
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lla	s6,pVcsGloblaCxt
	lw	a5,0(s6)
	li	s2,4096
	add	s1,a5,s2
	lw	a4,-1820(s1)
	beq	a4,zero,.L632
	sw	s3,188(sp)
	sw	s4,184(sp)
	sw	s5,180(sp)
	sw	s7,172(sp)
	sw	s8,168(sp)
	sw	s9,164(sp)
	sw	s10,160(sp)
	lw	a4,860(a5)
	mv	s5,a0
	lw	a0,864(a5)
	lw	a5,124(a4)
	mv	s4,a1
	li	a1,1
	jalr	a5
	sw	a0,-1848(s1)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	s1,0(s6)
	sub	s9,a0,s5
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	sgtu	a5,s9,a0
	sub	s8,a1,s4
	lw	a4,0(s10)
	sub	s8,s8,a5
	add	s2,s1,s2
	sw	s8,-1836(s2)
	sw	s9,-1840(s2)
	li	a5,2
	mv	s3,a0
	mv	s7,a1
	bleu	a4,a5,.L633
.L552:
	li	s2,4096
	add	a5,s1,s2
	lw	a0,-1856(a5)
	beq	a0,zero,.L556
	li	a3,8192
	addi	a3,a3,1808
	li	a4,0
	addi	a0,a0,768
	mv	a1,a3
	mv	a2,a4
	lla	a5,.LC73
	call	create_and_set_time
	lw	s1,0(s6)
	add	s2,s1,s2
	lw	a0,-1856(s2)
	beq	a0,zero,.L556
	addi	a0,a0,576
	li	a1,1
	call	set_end_time_and_print
	lw	s1,0(s6)
.L556:
	addi	a0,s0,-176
	li	a2,104
	li	a1,0
	call	memset
	li	s2,4096
	add	a5,s1,s2
	lw	a4,-1832(a5)
	lw	a3,-1848(a5)
	sw	s5,-152(s0)
	addi	a4,a4,1
	sw	s4,-148(s0)
	sw	s3,-144(s0)
	sw	s7,-140(s0)
	sw	a4,-1832(a5)
	beq	a3,zero,.L557
	lw	a4,0(a3)
	li	a5,1
	beq	a4,a5,.L634
.L557:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1820(a5)
	bne	a5,zero,.L577
	call	post_all_wait_ch
.L630:
	lw	s3,188(sp)
	lw	s4,184(sp)
	lw	s5,180(sp)
	lw	s7,172(sp)
	lw	s8,168(sp)
	lw	s9,164(sp)
	lw	s10,160(sp)
.L548:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L635
	lw	ra,204(sp)
	lw	s0,200(sp)
	lw	s1,196(sp)
	lw	s2,192(sp)
	lw	s6,176(sp)
	addi	sp,sp,208
	jr	ra
.L632:
	call	post_all_wait_ch
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bgtu	a4,a5,.L548
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	addi	a4,s2,-1894
	lla	a3,.LANCHOR0+380
	lla	a2,.LC0
	lla	a0,.LC70
	call	_printk
	j	.L548
.L634:
	lw	a4,0(s10)
	li	a5,2
	bleu	a4,a5,.L636
.L558:
	li	s2,4096
	sw	zero,0(a3)
	add	s1,s1,s2
	lw	a5,-1848(s1)
	lw	a0,-1960(s1)
	addi	a1,s0,-176
	sw	a5,-156(s0)
	call	vcuGetFinishGroupStatus
	lw	a5,-172(s0)
	bne	a5,zero,.L559
	lw	a4,0(s10)
	li	a5,6
	bleu	a4,a5,.L637
.L560:
	call	showRegInDdr.isra.0
	call	doResetVe
.L561:
	lw	a5,0(s6)
	li	a4,4096
	add	a5,a5,a4
	lw	a0,-1856(a5)
	beq	a0,zero,.L630
	addi	a0,a0,768
	li	a1,100
	call	set_end_time_and_print
	j	.L630
.L559:
	lw	a6,-168(s0)
	beq	a5,a6,.L562
	lw	a3,0(s10)
	li	a4,5
	bleu	a3,a4,.L638
.L562:
	lw	a0,0(s6)
	addi	a0,a0,4
	call	mutex_lock
	lw	a0,0(s6)
	lw	s1,-160(s0)
	li	a4,0
	addi	a5,a0,24
	li	a1,1
	li	a2,8
	j	.L565
.L563:
	addi	a4,a4,1
	addi	a5,a5,104
	beq	a4,a2,.L639
.L565:
	lw	a3,0(a5)
	beq	a3,zero,.L563
	lw	a3,68(a5)
	bne	a3,a1,.L563
	lw	a3,84(a5)
	bne	a3,s1,.L563
	li	a5,104
	mul	s1,a4,a5
	li	s9,0
	addi	s1,s1,24
	add	s1,a0,s1
.L564:
	addi	a0,a0,4
	call	mutex_unlock
	mv	a3,s9
	mv	a1,s1
	addi	a0,s0,-176
	li	a2,0
	call	processFinishGroup.isra.0
	j	.L561
.L639:
	sw	s11,156(sp)
	lw	a3,0(s10)
	li	a5,6
	bleu	a3,a5,.L640
.L566:
	li	s9,0
	li	s1,0
	li	s11,0
	li	s2,0
	li	s3,104
	li	s8,6
	li	s5,8
	li	s7,1
.L572:
	mul	s4,s2,s3
	add	a5,a0,s4
	lw	a6,24(a5)
	bleu	a3,s8,.L641
.L567:
	beq	a6,zero,.L642
.L569:
	mul	a5,s2,s3
	add	a4,a0,a5
	lw	a4,92(a4)
	bne	a4,s7,.L568
	addi	a5,a5,24
	add	s1,a0,a5
	addi	s11,s11,1
	mv	s9,s7
.L568:
	addi	s2,s2,1
	beq	s2,s5,.L571
	lw	a0,0(s6)
	j	.L572
.L642:
	addi	s2,s2,1
	beq	s2,s5,.L571
	mul	a5,s2,s3
	lw	a0,0(s6)
	add	a5,a0,a5
	lw	a6,24(a5)
	j	.L567
.L571:
	li	a5,6
	bleu	a3,a5,.L643
.L573:
	li	a5,1
	bne	s11,a5,.L644
	lw	a0,0(s6)
	lw	s11,156(sp)
	j	.L564
.L577:
	addi	a0,s1,4
	call	mutex_lock
	lw	a0,0(s6)
	li	a2,1
	addi	a5,a0,24
	addi	a3,a0,856
.L580:
	lw	a4,0(a5)
	beq	a4,zero,.L578
	lw	a4,68(a5)
	beq	a4,a2,.L595
.L578:
	addi	a5,a5,104
	bne	a5,a3,.L580
	li	s3,1
	li	s1,0
.L579:
	addi	a0,a0,4
	call	mutex_unlock
	call	showRegInDdr.isra.0
	lw	a5,0(s6)
	li	s2,4096
	add	a3,a5,s2
	lw	a4,-1848(a3)
	beq	a4,zero,.L581
	lw	a0,-1960(a3)
	addi	a1,s0,-176
	sw	a4,-156(s0)
	call	vcu_get_err_finish_status
	lw	a4,0(s10)
	li	a5,6
	bleu	a4,a5,.L645
.L582:
	lw	a5,0(s6)
	li	s3,4096
	add	a4,a5,s3
	lw	s2,-1692(a4)
	beq	s2,zero,.L583
	addi	s1,s3,-888
	add	s1,s2,s1
	mv	a0,s1
	call	mutex_lock
	add	s3,s2,s3
	lw	a5,-892(s3)
	beq	a5,zero,.L646
	li	a4,39
	ble	a5,a4,.L586
	lw	s3,-896(s3)
.L587:
	li	s5,1717985280
	addi	s5,s5,1639
	mulh	a4,s3,s5
	srai	a5,s3,31
	li	s4,4096
	add	s4,s2,s4
	li	s8,0
	li	a2,0
	li	a0,0
	li	s7,5
	srai	a4,a4,4
	sub	a4,a4,a5
	slli	a5,a4,2
	add	a5,a5,a4
	slli	a5,a5,3
	sub	a5,s3,a5
	slli	a4,a5,2
	add	a4,a4,a5
	slli	a4,a4,4
	add	s9,s2,a4
	lw	a6,0(s9)
	lw	a7,4(s9)
	j	.L590
.L648:
	add	a4,s8,s3
	mulh	a3,a4,s5
	srai	a5,a4,31
	srai	a3,a3,4
	sub	a3,a3,a5
	slli	a5,a3,2
	add	a5,a5,a3
	slli	a5,a5,3
	sub	a3,a4,a5
	slli	a4,a3,2
	add	a4,a4,a3
	slli	a4,a4,4
	add	s9,s2,a4
	lw	a5,0(s9)
	lw	a3,4(s9)
	sub	a2,a5,a6
	sub	a0,a3,a7
	sgtu	a1,a2,a5
	mv	a6,a5
	sub	a0,a0,a1
	mv	a7,a3
.L590:
	lw	a5,0(s10)
	bleu	a5,s7,.L647
.L588:
	lw	a5,-892(s4)
	addi	s8,s8,1
	blt	s8,a5,.L648
.L589:
	mv	a0,s1
	call	mutex_unlock
	lw	a5,0(s6)
.L583:
	li	s1,4096
	add	a5,a5,s1
	lw	a0,-1960(a5)
	li	a1,0
	call	vcuPrintCsiOnlineInfo
	lw	a5,0(s6)
	lla	a1,.LC86
	add	a5,a5,s1
	lw	a0,-1944(a5)
	call	EncAdapterPrintReg
	lw	a5,0(s6)
	lla	a1,.LC87
	add	a5,a5,s1
	lw	a0,-1944(a5)
	addi	a0,a0,256
	call	EncAdapterPrintReg
	lw	a5,0(s6)
	lla	a1,.LC88
	add	a5,a5,s1
	lw	a0,-1944(a5)
	addi	a0,a0,512
	call	EncAdapterPrintReg
	lw	a5,0(s6)
	lla	a1,.LC89
	add	a5,a5,s1
	lw	a0,-1944(a5)
	addi	a0,a0,768
	call	EncAdapterPrintReg
	lw	a5,0(s6)
	lla	a1,.LC90
	add	a5,a5,s1
	lw	a0,-1944(a5)
	addi	a0,a0,1024
	call	EncAdapterPrintReg
	lw	a5,0(s6)
	lla	a1,.LC91
	add	a5,a5,s1
	lw	a0,-1944(a5)
	addi	a0,a0,1792
	call	EncAdapterPrintReg
	call	doResetVe
	j	.L630
.L581:
	lw	a4,860(a5)
	lw	a0,864(a5)
	lw	a5,164(a4)
	jalr	a5
	li	a4,-1
	beq	a0,a4,.L649
	lw	a3,0(s10)
	li	a4,5
	bgtu	a3,a4,.L630
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	mv	a5,a0
	addi	a4,a4,-1790
	lla	a3,.LANCHOR0+380
	lla	a2,.LC0
	lla	a0,.LC93
	call	_printk
	j	.L630
.L595:
	mv	s1,a2
	li	s3,0
	j	.L579
.L649:
	beq	s1,zero,.L630
	lw	a4,0(s10)
	li	a5,6
	bleu	a4,a5,.L650
.L593:
	call	doResetVe
	j	.L630
.L646:
	lw	a4,0(s10)
	li	a5,6
	bgtu	a4,a5,.L589
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,409
	lla	a3,.LANCHOR0+436
	lla	a2,.LC0
	lla	a0,.LC84
	call	_printk
	j	.L589
.L586:
	li	s3,0
	bgt	a5,zero,.L587
	j	.L589
.L644:
	lw	a4,0(s10)
	ble	s11,a5,.L575
	li	a5,6
	bleu	a4,a5,.L651
.L576:
	lw	a0,0(s6)
	addi	a0,a0,4
	call	mutex_unlock
	lw	s11,156(sp)
	j	.L561
.L635:
	sw	s3,188(sp)
	sw	s4,184(sp)
	sw	s5,180(sp)
	sw	s7,172(sp)
	sw	s8,168(sp)
	sw	s9,164(sp)
	sw	s10,160(sp)
	sw	s11,156(sp)
	call	__stack_chk_fail
.L575:
	li	a5,6
	bgtu	a4,a5,.L576
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a5,-176(s0)
	li	a4,1248
	lla	a3,.LANCHOR0+408
	lla	a2,.LC0
	lla	a0,.LC82
	call	_printk
	j	.L576
.L641:
	lla	a7,CDC_LOG_LEVEL_NAME
	lw	a1,24(a7)
	mv	a5,s2
	lla	a3,.LANCHOR0+408
	li	a4,1226
	lla	a2,.LC0
	lla	a0,.LC78
	call	_printk
	lw	a0,0(s6)
	lw	a3,0(s10)
	add	s4,a0,s4
	lw	a5,24(s4)
	beq	a5,zero,.L568
	lla	a7,CDC_LOG_LEVEL_NAME
	bgtu	a3,s8,.L569
	lw	a1,24(a7)
	lw	a6,92(s4)
	lw	a7,108(s4)
	lla	a3,.LANCHOR0+408
	mv	a5,s2
	li	a4,1229
	lla	a2,.LC0
	lla	a0,.LC79
	call	_printk
	lw	a0,0(s6)
	lw	a3,0(s10)
	j	.L569
.L651:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1246
	mv	a5,s11
	lla	a3,.LANCHOR0+408
	lla	a2,.LC0
	lla	a0,.LC81
	call	_printk
	j	.L576
.L647:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	addi	a4,a4,8
	add	a4,s2,a4
	sw	a4,8(sp)
	sw	a2,0(sp)
	sw	a0,4(sp)
	mv	a5,s8
	li	a4,436
	lla	a3,.LANCHOR0+436
	lla	a2,.LC0
	lla	a0,.LC85
	call	_printk
	lw	a6,0(s9)
	lw	a7,4(s9)
	j	.L588
.L650:
	mv	a0,s9
	mv	a1,s8
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a5,0(s6)
	lla	a4,CDC_LOG_LEVEL_NAME
	mv	a7,a1
	add	a5,a5,s2
	lw	a1,24(a4)
	lw	a5,-1832(a5)
	li	a4,4096
	mv	a6,a0
	addi	a4,a4,-1795
	lla	a3,.LANCHOR0+380
	lla	a2,.LC0
	lla	a0,.LC92
	call	_printk
	j	.L593
.L645:
	lw	a5,0(s6)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	add	a5,a5,s2
	lw	a5,-1832(a5)
	lw	a7,-116(s0)
	lw	a6,-120(s0)
	sw	s3,0(sp)
	addi	a4,s2,-1834
	lla	a3,.LANCHOR0+380
	lla	a2,.LC0
	lla	a0,.LC83
	call	_printk
	j	.L582
.L643:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1242
	mv	a5,s11
	lla	a3,.LANCHOR0+408
	lla	a2,.LC0
	lla	a0,.LC80
	call	_printk
	j	.L573
.L640:
	li	a5,4096
	add	a5,a0,a5
	lw	a4,-1832(a5)
	lw	s2,-1840(a5)
	lw	s3,-1836(a5)
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	a4,16(sp)
	lw	s4,24(a5)
	lw	s5,-176(s0)
	li	a2,1000
	li	a3,0
	mv	a0,s2
	mv	a1,s3
	call	__divdi3
	sw	a0,8(sp)
	sw	a1,12(sp)
	lla	a3,.LANCHOR0+408
	sw	s2,0(sp)
	sw	s3,4(sp)
	mv	a6,s1
	mv	a5,s5
	mv	a1,s4
	li	a4,1220
	lla	a2,.LC0
	lla	a0,.LC77
	call	_printk
	lw	a3,0(s10)
	lw	a0,0(s6)
	j	.L566
.L638:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+408
	li	a4,1191
	lla	a2,.LC0
	lla	a0,.LC76
	call	_printk
	j	.L562
.L637:
	lw	a5,0(s6)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	add	a5,a5,s2
	lw	a5,-1832(a5)
	lw	a6,-160(s0)
	addi	a4,s2,-1856
	lla	a3,.LANCHOR0+380
	lla	a2,.LC0
	lla	a0,.LC75
	call	_printk
	j	.L560
.L636:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	addi	a4,s2,-1861
	lla	a3,.LANCHOR0+380
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,0(s6)
	lla	a0,.LC74
	add	a5,a5,s2
	lw	a1,-1832(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s1,0(s6)
	add	s2,s1,s2
	lw	a3,-1848(s2)
	j	.L558
.L633:
	sw	s11,156(sp)
	lla	s11,CDC_LOG_LEVEL_NAME
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,-1883
	lla	a3,.LANCHOR0+380
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a2,1000
	li	a3,0
	mv	a0,s9
	mv	a1,s8
	call	__divdi3
	mv	a4,a0
	mv	s2,a0
	mv	a2,s9
	lla	a0,.LC71
	mv	a3,s8
	mv	a5,a1
	mv	s1,a1
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	ble	s8,zero,.L652
.L553:
	lw	a4,0(s10)
	li	a5,2
	bleu	a4,a5,.L653
.L631:
	lw	s1,0(s6)
	lw	s11,156(sp)
	j	.L552
.L652:
	bne	s8,zero,.L631
	li	a5,20480
	addi	a5,a5,-480
	bgtu	s9,a5,.L553
	j	.L631
.L653:
	lw	a1,8(s11)
	li	a4,4096
	addi	a4,a4,-1881
	lla	a3,.LANCHOR0+380
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a4,s2
	mv	a5,s1
	mv	a2,s9
	mv	a3,s8
	lla	a0,.LC72
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L631
	.size	waitInerruptAndProcessGroup.isra.0, .-waitInerruptAndProcessGroup.isra.0
	.section	.rodata.str1.4
	.align	2
.LC94:
	.string	"start"
	.align	2
.LC95:
	.string	"venc param not ready, will contine."
	.align	2
.LC96:
	.string	"pCurChannelCxt->pFbm = %p"
	.align	2
.LC97:
	.string	"have no input fbm buffer"
	.align	2
.LC98:
	.string	"pAddrPhyY: %p, %p, offset = 0x%x"
	.align	2
.LC99:
	.string	"pCurChannelCxt->pSubEncCallback = %p"
	.align	2
.LC100:
	.string	"%s: %s <%s:%u>: stream buffer is full, it maybe effect encode speed, please check app bitstream related code.\n"
	.align	2
.LC101:
	.string	"%s: %s <%s:%u>: \033[40;31mhad no empty VcsRegConfGroup, this is fatal error\033[0m\n"
	.align	2
.LC102:
	.string	"chID[%d], bReUseRegConf = %d, nRegUpdateCnt = %d, bIsMainFrame = %d"
	.align	2
.LC103:
	.string	"chID[%d], use the same nRegUpdateCnt: %d, bIsIFrame = %d"
	.align	2
.LC104:
	.string	"*** nCodingType = %d, bHadThumbFrameRegConf = %d"
	.align	2
.LC105:
	.string	"off_ch_id = %d, groupNum = %d, pCurChannelCxt = %p"
	.align	2
.LC106:
	.string	"finish"
	.text
	.align	1
	.type	doOfflineEncodeSingle, @function
doOfflineEncodeSingle:
	addi	sp,sp,-480
	sw	ra,476(sp)
	sw	s0,472(sp)
	sw	s1,468(sp)
	addi	s0,sp,480
	sw	s2,464(sp)
	sw	s4,456(sp)
	sw	s5,452(sp)
	sw	s3,460(sp)
	lla	s2,pVcsGloblaCxt
	lw	s3,0(s2)
	li	a2,384
	li	a1,0
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	mv	s1,a0
	addi	a0,s0,-456
	call	memset
	lw	a5,856(s3)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	mv	a0,a5
	sw	a5,-468(s0)
	call	__EncAdapterMemGetVeAddrOffset
	lw	a4,0(s4)
	li	a5,2
	mv	s5,a0
	bleu	a4,a5,.L722
.L655:
	beq	s1,zero,.L656
	mv	a0,s1
	call	CheckRegConfIsReady
	li	a5,-1
	lw	s3,0(s4)
	beq	a0,a5,.L723
	li	a2,384
	li	a1,0
	addi	a0,s0,-456
	call	memset
	li	a5,2
	bleu	s3,a5,.L724
.L660:
	lw	a0,608(s1)
	addi	a1,s0,-456
	call	VencFbmRequestValidBuffer
	mv	s3,a0
	bne	a0,zero,.L725
	lw	a4,580(s1)
	li	a5,1
	bne	a4,a5,.L717
	lw	a5,0(s2)
	li	a4,4096
	add	a5,a5,a4
	lw	a5,-1688(a5)
	bne	a5,zero,.L726
.L717:
	sw	s6,448(sp)
	sw	s9,436(sp)
.L667:
	lw	a4,-436(s0)
	lw	a5,-432(s0)
	addi	s9,s1,752
	sub	a4,a4,s5
	sub	a5,a5,s5
	mv	a0,s9
	li	a2,384
	addi	a1,s0,-456
	sw	a5,-432(s0)
	sw	a4,-436(s0)
	call	memcpy
	lw	a5,0(s4)
	li	s6,2
	bleu	a5,s6,.L727
.L669:
	lw	a5,552(s1)
	lw	a0,556(s1)
	lw	a5,0(a5)
	jalr	a5
	li	a5,1
	beq	a0,a5,.L728
	lw	a0,0(s2)
	addi	a0,a0,4
	call	mutex_lock
	lw	a5,0(s2)
	li	a3,8
	sw	a5,-472(s0)
	addi	a5,a5,24
	j	.L676
.L673:
	addi	s3,s3,1
	addi	a5,a5,104
	beq	s3,a3,.L729
.L676:
	lw	a4,0(a5)
	bne	a4,zero,.L673
	lw	a4,68(a5)
	bne	a4,zero,.L673
	li	s5,104
	mul	s5,s3,s5
	lw	a5,-472(s0)
	addi	s5,s5,24
	add	s5,a5,s5
	beq	s5,zero,.L674
	lw	a5,-472(s0)
	sw	s10,432(sp)
	sw	s11,428(sp)
	addi	a0,a5,4
	sw	s7,444(sp)
	sw	s8,440(sp)
	li	s6,2
	call	mutex_unlock
	li	s11,4096
	li	s10,1
.L678:
	lw	a0,0(s2)
	addi	a0,a0,4
	call	mutex_lock
	mv	a0,s1
	call	chooseNewestRegConf
	mv	s8,a0
	beq	a0,zero,.L730
	lw	a5,0(s5)
	beq	a5,zero,.L731
.L681:
	mv	a4,a5
	lw	a5,200(a5)
	bne	a5,zero,.L681
	sw	s8,200(a4)
.L682:
	lw	a0,0(s2)
	sw	zero,200(s8)
	lw	s7,40(s8)
	addi	a0,a0,4
	call	mutex_unlock
	lw	a5,0(s4)
	bleu	a5,s6,.L732
.L683:
	lw	a5,552(s1)
	lw	a0,556(s1)
	addi	a2,s0,-456
	lw	a5,4(a5)
	mv	a1,s8
	jalr	a5
	mv	a1,s8
	mv	a0,s1
	call	dumpRegInfo.isra.0
	lw	a2,52(s8)
	lw	a1,64(s8)
	lw	a0,-468(s0)
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a5,0(s2)
	sw	s9,192(s8)
	add	a5,a5,s11
	lw	a5,-1828(a5)
	andi	a5,a5,1
	beq	a5,zero,.L684
	mv	a1,s8
	mv	a0,s1
	call	print_before_enc_reg.part.0
.L684:
	lw	a5,0(s4)
	bleu	a5,s6,.L733
	beq	s7,s10,.L678
.L744:
	mv	a0,s1
	call	offlineGroupNum_reqeust.isra.0
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L734
.L686:
	li	a5,104
	mul	s3,s3,a5
	lw	a5,-472(s0)
	lw	a4,600(s1)
	mv	a0,s5
	add	a5,a5,s3
	sw	a4,108(a5)
	lw	a1,588(s1)
	call	updateRegConfToVcuOffline.constprop.0
	lw	a5,16(s1)
	addi	a5,a5,1
	sw	a5,16(s1)
	beq	a0,zero,.L735
.L687:
	lw	a5,0(s2)
	li	a4,4096
	add	a5,a5,a4
	lw	a5,-1932(a5)
	beq	a5,zero,.L736
.L688:
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L737
.L720:
	lw	s6,448(sp)
	lw	s7,444(sp)
	lw	s8,440(sp)
	lw	s9,436(sp)
	lw	s10,432(sp)
	lw	s11,428(sp)
.L663:
	li	a0,0
.L654:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L738
	lw	ra,476(sp)
	lw	s0,472(sp)
	lw	s1,468(sp)
	lw	s2,464(sp)
	lw	s3,460(sp)
	lw	s4,456(sp)
	lw	s5,452(sp)
	addi	sp,sp,480
	jr	ra
.L731:
	sw	a0,0(s5)
	j	.L682
.L725:
	lw	a4,0(s4)
	li	a5,2
	bgtu	a4,a5,.L663
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1713
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC97
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L663
.L730:
	lw	a0,608(s1)
	addi	a1,s0,-456
	call	VencFbmReturnValidBuffer
	lw	a5,544(s1)
	lw	a0,548(s1)
	addi	a2,s0,-456
	lw	a5,0(a5)
	li	a1,10
	jalr	a5
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L739
.L680:
	lw	a0,0(s2)
	addi	a0,a0,4
	call	mutex_unlock
	j	.L720
.L726:
	lw	a5,720(s1)
	beq	a5,zero,.L717
	lw	a4,1180(s1)
	lw	a5,-96(s0)
	sw	zero,-88(s0)
	beq	a4,a5,.L717
	lw	a0,612(s1)
	call	BitStreamFrameNum
	bne	a0,zero,.L665
	sw	s6,448(sp)
	sw	s9,436(sp)
	lw	a5,0(s2)
	lw	a0,612(s1)
	lw	a1,856(a5)
	call	BitStreamReset
	lw	a5,552(s1)
	beq	a5,zero,.L666
	lw	a5,20(a5)
	beq	a5,zero,.L666
	lw	a0,556(s1)
	addi	a1,s0,-456
	jalr	a5
.L666:
	lw	a5,-96(s0)
	sw	a5,1180(s1)
	j	.L667
.L736:
	call	waitInerruptAndProcessGroup.isra.0
	j	.L688
.L735:
	lw	a5,0(s2)
	li	a4,4096
	add	a5,a5,a4
	lw	a0,-1960(a5)
	call	vcuTrigger
	j	.L687
.L728:
	lw	a0,608(s1)
	addi	a1,s0,-456
	call	VencFbmReturnValidBuffer
	lw	a5,544(s1)
	lw	a0,548(s1)
	addi	a2,s0,-456
	lw	a5,0(a5)
	li	a1,2
	jalr	a5
	lw	a4,0(s4)
	li	a5,5
	bleu	a4,a5,.L740
.L721:
	lw	s6,448(sp)
	lw	s9,436(sp)
	j	.L663
.L665:
	li	a1,4096
	mv	a0,a1
	addi	a0,a0,-1096
	addi	a1,a1,-1086
	li	a2,2
	call	usleep_range_state
	j	.L663
.L723:
	li	a5,2
	bleu	s3,a5,.L741
	li	a0,-2
	j	.L654
.L729:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L742
.L674:
	lw	a5,-472(s0)
	addi	a0,a5,4
	call	mutex_unlock
	lw	s6,448(sp)
	lw	s9,436(sp)
.L656:
	li	a0,-1
	j	.L654
.L738:
	sw	s6,448(sp)
	sw	s7,444(sp)
	sw	s8,440(sp)
	sw	s9,436(sp)
	sw	s10,432(sp)
	sw	s11,428(sp)
	call	__stack_chk_fail
.L722:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1730
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC94
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L655
.L739:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1640
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC4
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L680
.L727:
	sw	s7,444(sp)
	lla	s7,CDC_LOG_LEVEL_NAME
	lw	a1,8(s7)
	li	a4,4096
	addi	a4,a4,-1689
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,-432(s0)
	lw	a1,-436(s0)
	mv	a3,s5
	lla	a0,.LC98
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s6,.L743
	lw	s7,444(sp)
	j	.L669
.L734:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1594
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,600(s1)
	lw	a1,584(s1)
	mv	a3,s1
	lla	a0,.LC105
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L686
.L732:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1631
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a3,24(s8)
	lw	a4,36(s8)
	lw	a2,28(s8)
	lw	a1,588(s1)
	addi	a3,a3,-1
	lla	a0,.LC102
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a3,28(s8)
	li	a4,1
	lla	a5,CDC_LOG_LEVEL_NAME
	bne	a3,a4,.L683
	lw	a4,0(s4)
	bgtu	a4,s6,.L683
	lw	a1,8(a5)
	lw	a5,24(s8)
	li	a4,4096
	addi	a4,a4,-1618
	addi	a5,a5,-1
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	sw	a5,-476(s0)
	call	_printk
	lw	a5,-476(s0)
	li	a3,30
	lw	a1,588(s1)
	rem	a3,a5,a3
	mv	a2,a5
	lla	a0,.LC103
	seqz	a3,a3
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L683
.L724:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1717
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,608(s1)
	lla	a0,.LC96
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L660
.L733:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1601
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,32(s8)
	lla	a0,.LC104
	mv	a2,s7
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	beq	s7,s10,.L678
	j	.L744
.L740:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1677
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC100
	call	_printk
	j	.L721
.L743:
	lw	a1,8(s7)
	li	a4,4096
	addi	a4,a4,-1687
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,552(s1)
	lla	a0,.LC99
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s7,444(sp)
	j	.L669
.L741:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1723
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC95
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	li	a0,-2
	j	.L654
.L742:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1661
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC101
	call	_printk
	lw	a5,0(s2)
	sw	a5,-472(s0)
	j	.L674
.L737:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1580
	lla	a3,.LANCHOR0+448
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC106
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L720
	.size	doOfflineEncodeSingle, .-doOfflineEncodeSingle
	.section	.rodata.str1.4
	.align	2
.LC107:
	.string	"%s: %s <%s:%u>: start threadProcess_interruptListen1\n"
	.align	2
.LC108:
	.string	"%s: %s <%s:%u>: cmd: do reset\n"
	.align	2
.LC109:
	.string	"pReplySem = %p, cmd = %d"
	.align	2
.LC110:
	.string	"wait finish"
	.align	2
.LC111:
	.string	"%s: %s <%s:%u>: exit the thread\n"
	.text
	.align	1
	.type	threadProcess_interruptListen, @function
threadProcess_interruptListen:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	addi	s0,sp,80
	sw	ra,76(sp)
	sw	s1,68(sp)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	addi	s4,s0,-72
	sw	zero,-72(s0)
	li	a5,3
	sw	zero,4(s4)
	sw	zero,8(s4)
	sw	zero,12(s4)
	sw	zero,16(s4)
	bleu	a4,a5,.L770
	lla	s1,pVcsGloblaCxt
	lw	a5,0(s1)
	li	a4,4096
	li	a3,1
	add	a4,a5,a4
	lw	a4,-1980(a4)
	beq	a4,a3,.L758
	sw	s2,64(sp)
.L760:
	sw	s8,40(sp)
	li	s8,8192
	sw	s7,44(sp)
	mv	s7,s8
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	addi	s8,s8,1818
	addi	s7,s7,1808
	li	s5,1
	li	s6,2
	li	s9,5
	li	s2,4096
.L748:
	lw	a0,872(a5)
	li	a2,0
	li	a3,0
	mv	a1,s4
	call	CdcMessageQueueTryGetMessage
	bne	a0,zero,.L750
	lw	a5,-72(s0)
	beq	a5,s5,.L771
.L751:
	lw	a5,0(s3)
	lw	s10,-68(s0)
	bleu	a5,s6,.L772
.L753:
	bne	s10,zero,.L773
.L750:
	lw	a5,0(s1)
	add	a5,a5,s2
	lw	a5,-1820(a5)
	beq	a5,zero,.L774
	call	waitInerruptAndProcessGroup.isra.0
	lw	a5,0(s3)
	bleu	a5,s6,.L775
.L756:
	lw	a5,0(s1)
	add	a4,a5,s2
	lw	a4,-1980(a4)
	bne	a4,s5,.L748
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
.L747:
	lw	a4,0(s3)
	li	a5,3
	bleu	a4,a5,.L776
	lw	s2,64(sp)
.L758:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L777
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	li	a0,0
	addi	sp,sp,80
	jr	ra
.L774:
	call	post_all_wait_ch
	mv	a1,s8
	mv	a0,s7
	li	a2,2
	call	usleep_range_state
	j	.L756
.L771:
	lw	a5,0(s3)
	bleu	a5,s9,.L778
.L752:
	call	doResetVe
	j	.L751
.L773:
	mv	a0,s10
	call	up
	j	.L750
.L777:
	sw	s2,64(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	call	__stack_chk_fail
.L776:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-749
	lla	a3,.LANCHOR0+472
	lla	a2,.LC0
	lla	a0,.LC111
	call	_printk
	lw	s2,64(sp)
	j	.L758
.L775:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-752
	lla	a3,.LANCHOR0+472
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC110
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L756
.L772:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-764
	lla	a3,.LANCHOR0+472
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,-72(s0)
	mv	a1,s10
	lla	a0,.LC109
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L753
.L770:
	sw	s2,64(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-776
	lla	a3,.LANCHOR0+472
	lla	a2,.LC0
	lla	a0,.LC107
	call	_printk
	lla	s1,pVcsGloblaCxt
	lw	a5,0(s1)
	li	s2,4096
	li	a4,1
	add	s2,a5,s2
	lw	a3,-1980(s2)
	bne	a3,a4,.L760
	j	.L747
.L778:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-768
	lla	a3,.LANCHOR0+472
	lla	a2,.LC0
	lla	a0,.LC108
	call	_printk
	j	.L752
	.size	threadProcess_interruptListen, .-threadProcess_interruptListen
	.section	.rodata.str1.4
	.align	2
.LC112:
	.string	"%s: %s <%s:%u>: start threadProcess_scheduler\n"
	.align	2
.LC113:
	.string	"get msg"
	.align	2
.LC114:
	.string	"enc_total"
	.align	2
.LC115:
	.string	"vcs_inter"
	.align	2
.LC116:
	.string	"vcs_msg"
	.align	2
.LC117:
	.string	"bStart %d bIsExcuting %d vcs_ch_idx %d"
	.align	2
.LC118:
	.string	"%s: %s <%s:%u>: valid_off_cxt_num %d is err.\n"
	.align	2
.LC119:
	.string	"%s: %s <%s:%u>: valid_on_cxt_num %d is err.\n"
	.align	2
.LC120:
	.string	"setup pVcsGloblaCxt->pChannelCxt[%d] to NULL"
	.align	2
.LC121:
	.string	"%s: %s <%s:%u>: \033[40;31mmalloc failed, size = %d\033[0m\n"
	.align	2
.LC122:
	.string	"%s: %s <%s:%u>: malloc buffer for dump regInfo: pBuffer = %p, size = %d\n"
	.align	2
.LC123:
	.string	"%s: %s <%s:%u>: disable dump regInfo: nRegInfoDataSize = %d\n"
	.align	2
.LC124:
	.string	"%s: %s <%s:%u>: GetRegInfoData: nBufferSize = %d, user must make sure dstBufSize is enough\n"
	.align	2
.LC125:
	.string	"%s: %s <%s:%u>: \033[40;31mGetRegInfoData failed: bEnable = %d, pBuffer = %p, nBufferSize = %d\033[0m\n"
	.align	2
.LC126:
	.string	"setup pause cmd: %d"
	.align	2
.LC127:
	.string	"pReplySem = %p, pCurChannelCxt = %p, cmd = %d"
	.align	2
.LC128:
	.string	"senId = %d, bHadConfigRegToVcu = %d"
	.align	2
.LC129:
	.string	"start, senId = %d"
	.align	2
.LC130:
	.string	"continue, nSensorIdx = %d, nChannelIdx = %d"
	.align	2
.LC131:
	.string	"s%db%d catch one jpeg pCurChannelCxt %p"
	.align	2
.LC132:
	.string	"online_reg_set"
	.align	2
.LC133:
	.string	"continue casue bIsExcuting is 0"
	.align	2
.LC134:
	.string	"here"
	.align	2
.LC135:
	.string	"pCurRegConfNode is null"
	.align	2
.LC136:
	.string	"chID[%d], the current nRegUpdateCnt: %d, nCodingType = %d"
	.align	2
.LC137:
	.string	"chID[%d], use the same nRegUpdateCnt: %d, nCodingType = %d, nEncodeCnt = %d"
	.align	2
.LC138:
	.string	"main frame has thumb, pThumbChCxt=%p, bIsMainFrame=%d, senId=%d, bkId=%d"
	.align	2
.LC139:
	.string	"online_vcu_set"
	.align	2
.LC140:
	.string	"%s: %s <%s:%u>: \033[40;31mfailed to get thumb RegConf from double-buffer, no valid conf\033[0m\n"
	.align	2
.LC141:
	.string	"got thumb RegConf: bIsMainFrame=%d, nRegUpdateCnt=%d, bOnlineChannel=%d"
	.align	2
.LC142:
	.string	"thumb RegConf enqueued into SAME online group, nFrameConfNum will be 2"
	.align	2
.LC143:
	.string	"wait for interrupt start, nEncodeCnt = %d"
	.align	2
.LC144:
	.string	"dec ch[%d] param not ready, will continue."
	.align	2
.LC145:
	.string	"dec ch[%d] had no valid reg conf"
	.align	2
.LC146:
	.string	"dec ch[%d], chID[%d], bReUseRegConf = %d, nRegUpdateCnt = %d, bIsMainFrame = %d"
	.align	2
.LC147:
	.string	"dec ch[%d] finish, nCodingType = %d"
	.align	2
.LC148:
	.string	"**** wait msg time = %lld us, %lld ms"
	.align	2
.LC149:
	.string	"had no valid channelCxt"
	.align	2
.LC150:
	.string	"wait msg start"
	.align	2
.LC151:
	.string	"wait msg finish"
	.align	2
.LC152:
	.string	"here, pEncCallback = %p"
	.align	2
.LC153:
	.string	"******** bIsReady = %d"
	.text
	.align	1
	.type	threadProcess_scheduler, @function
threadProcess_scheduler:
	addi	sp,sp,-144
	sw	s0,136(sp)
	sw	s6,112(sp)
	addi	s0,sp,144
	sw	s11,92(sp)
	sw	ra,140(sp)
	sw	s1,132(sp)
	sw	s2,128(sp)
	sw	s3,124(sp)
	sw	s4,120(sp)
	sw	s5,116(sp)
	sw	s7,108(sp)
	sw	s8,104(sp)
	sw	s9,100(sp)
	sw	s10,96(sp)
	lla	s11,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s11)
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	lla	s6,pVcsGloblaCxt
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	li	a4,3
	lw	s2,0(s6)
	bleu	a5,a4,.L1077
.L780:
	sw	zero,-140(s0)
	li	s9,4096
	li	s10,1
.L781:
	li	a4,2
	bleu	a5,a4,.L1078
.L782:
	lw	a5,0(s6)
	add	a4,a5,s9
	lw	a0,-1856(a4)
	beq	a0,zero,.L783
	li	a3,20480
	li	a1,49152
	addi	a0,a0,1152
	lla	a5,.LC114
	li	a4,0
	addi	a3,a3,-480
	addi	a1,a1,848
	li	a2,0
	call	create_and_set_time
	lw	a5,0(s6)
	add	a4,a5,s9
	lw	a0,-1852(a4)
	beq	a0,zero,.L784
.L931:
	li	a3,8192
	addi	a3,a3,1808
	li	a4,0
	li	a5,1
	mv	a1,a3
	mv	a2,a4
	lla	a6,.LC115
	call	stat_time_interval
	lw	a5,0(s6)
.L784:
	add	a4,a5,s9
	lw	a0,-1856(a4)
	beq	a0,zero,.L785
	li	a3,1000
	li	a4,0
	lla	a5,.LC116
	addi	a0,a0,960
	mv	a1,a3
	mv	a2,a4
	call	create_and_set_time
	lw	a5,0(s6)
.L785:
	lw	a0,868(a5)
	li	a2,0
	li	a3,0
	addi	a1,s0,-88
	call	CdcMessageQueueTryGetMessage
	mv	s1,a0
	bne	a0,zero,.L786
	lw	a5,-88(s0)
	li	a4,6
	lw	s3,-80(s0)
	bgtu	a5,a4,.L1070
	lla	a4,.L789
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L789:
	.word	.L794-.L789
	.word	.L793-.L789
	.word	.L792-.L789
	.word	.L791-.L789
	.word	.L790-.L789
	.word	.L1070-.L789
	.word	.L788-.L789
	.text
.L788:
	lw	a4,0(s11)
	li	a5,2
	sw	s3,-140(s0)
	bleu	a4,a5,.L1079
.L822:
	lw	s1,-84(s0)
.L824:
	bne	s1,zero,.L1080
.L786:
	lw	a5,0(s6)
	add	a4,a5,s9
	lw	a0,-1856(a4)
	beq	a0,zero,.L827
	addi	a0,a0,960
	li	a1,100
	call	set_end_time_and_print
	lw	a5,0(s6)
.L827:
	add	a5,a5,s9
	lw	a5,-2004(a5)
	beq	a5,s10,.L828
	lw	a5,-140(s0)
	beq	a5,s10,.L1081
	lw	a5,860(s2)
	lw	a0,864(s2)
	lw	a5,8(a5)
	jalr	a5
	lw	a4,0(s11)
	li	a5,2
	lw	s8,0(s6)
	bleu	a4,a5,.L1082
.L831:
	li	s3,4096
	addi	s3,s3,-1768
	addi	s1,s8,948
	addi	s4,s8,1012
	li	s5,0
	li	s7,4
.L838:
	lw	a0,0(s1)
	beq	a0,zero,.L834
	lw	a5,20(a0)
	beq	a5,zero,.L834
	lw	a5,624(a0)
	beq	a5,s10,.L834
	lw	a5,0(s6)
	add	a4,a5,s9
	lw	a4,-1776(a4)
	beq	a4,zero,.L835
	add	a5,a5,s3
	li	a4,0
.L836:
	lw	a3,0(a5)
	beq	a3,zero,.L835
	addi	a4,a4,1
	addi	a5,a5,8
	bne	a4,s7,.L836
	call	offlineGroupNum_check.part.0
.L834:
	addi	s1,s1,4
	bne	s4,s1,.L838
.L1117:
	xori	a2,s5,1
	sw	a2,1048(s8)
	lw	a5,860(s2)
	lw	a0,864(s2)
	lw	a5,12(a5)
	jalr	a5
	lw	a5,860(s2)
	lw	a0,864(s2)
	lw	a5,8(a5)
	jalr	a5
	lw	a4,0(s11)
	li	a5,2
	lw	s1,0(s6)
	bleu	a4,a5,.L1083
.L840:
	addi	a6,s1,16
	li	a3,0
	li	s7,0
	li	s8,8
	sw	s2,-132(s0)
	sw	a3,-128(s0)
	sw	s1,-136(s0)
	mv	s5,a6
.L887:
	addi	a5,s5,-16
	li	s1,0
	li	t1,0
.L842:
	lw	a4,880(a5)
	beq	a4,zero,.L841
	lw	a4,624(a4)
	li	t1,1
	addi	a4,a4,-1
	seqz	a4,a4
	or	s1,s1,a4
.L841:
	addi	a5,a5,4
	bne	s5,a5,.L842
	beq	t1,zero,.L846
	lw	a5,0(s11)
	li	s2,2
	bleu	a5,s2,.L1084
	beq	s1,s10,.L846
	lw	s1,0(s6)
	mv	a0,s1
.L847:
	addi	a0,a0,4
	sw	t1,-100(s0)
	call	mutex_lock
	lw	s4,0(s6)
	lw	t1,-100(s0)
	li	a5,0
	addi	a4,s4,24
	j	.L850
.L848:
	addi	a5,a5,1
	addi	a4,a4,104
	beq	a5,s8,.L1085
.L850:
	lw	t3,0(a4)
	bne	t3,zero,.L848
	lw	a3,68(a4)
	bne	a3,zero,.L848
	li	a4,104
	mul	a5,a5,a4
	addi	a0,s4,4
	sw	t1,-112(s0)
	sw	t3,-116(s0)
	addi	s3,s7,248
	slli	s3,s3,2
	li	s2,0
	addi	a5,a5,24
	add	a5,s4,a5
	sw	a5,-100(s0)
	call	mutex_unlock
	lw	t1,-112(s0)
	lw	t3,-116(s0)
	slli	a5,s7,4
	add	s1,s1,a5
	sw	zero,-120(s0)
	sw	zero,-108(s0)
	sw	zero,-104(s0)
	sw	t1,-124(s0)
	sw	s5,-112(s0)
.L849:
	lw	s4,880(s1)
	beq	s4,zero,.L1086
	lw	a5,0(s6)
	add	a4,a5,s3
	lw	s5,24(a4)
	beq	s5,zero,.L855
	lw	a4,552(s5)
	beq	a4,zero,.L855
	lw	a4,12(a4)
	beq	a4,zero,.L855
	lw	a0,556(s5)
	jalr	a4
	lw	a5,0(s6)
	beq	a0,s10,.L1087
.L855:
	add	a5,a5,s9
	lw	a5,-1856(a5)
	beq	a5,zero,.L856
	lw	a0,1140(s4)
	li	a3,1000
	li	a4,0
	mv	a1,a3
	mv	a2,a4
	addi	a0,a0,192
	lla	a5,.LC132
	call	create_and_set_time
.L856:
	lw	a5,20(s4)
	beq	a5,zero,.L1088
	mv	a0,s4
	call	CheckRegConfIsReady
	li	a5,-1
	beq	a0,a5,.L1089
	lw	a5,552(s4)
	lw	a0,556(s4)
	lw	a5,0(a5)
	jalr	a5
	lw	a5,0(s11)
	bne	a0,zero,.L1090
	li	a4,2
	bleu	a5,a4,.L1091
.L861:
	mv	a0,s4
	call	chooseNewestRegConf
	lw	a5,0(s11)
	mv	s5,a0
	li	a4,2
	beq	a0,zero,.L1092
	bleu	a5,a4,.L1093
.L863:
	lw	a5,28(s5)
	beq	a5,s10,.L1094
.L864:
	lw	a5,40(s5)
	sw	a5,-104(s0)
	beq	a5,s10,.L1095
.L866:
	addi	a5,s4,752
	sw	a5,192(s5)
	lw	a5,-100(s0)
	lw	a5,0(a5)
	beq	a5,zero,.L1096
.L868:
	mv	a4,a5
	lw	a5,200(a5)
	bne	a5,zero,.L868
	sw	s5,200(a4)
.L869:
	lw	a4,0(s11)
	sw	zero,200(s5)
	li	a5,2
	bleu	a4,a5,.L1097
.L870:
	lw	a5,552(s4)
	lw	a0,556(s4)
	li	a2,0
	lw	a5,4(a5)
	mv	a1,s5
	jalr	a5
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L1098
.L871:
	mv	a1,s5
	mv	a0,s4
	call	dumpRegInfo.isra.0
	lw	a5,0(s6)
	lw	a2,52(s5)
	lw	a1,64(s5)
	lw	a0,856(a5)
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a0,1140(s4)
	beq	a0,zero,.L872
	addi	a0,a0,192
	li	a1,100
	call	set_end_time_and_print
.L872:
	lw	a5,-124(s0)
	mv	t3,s4
	sw	a5,-108(s0)
.L854:
	li	a5,4
	addi	s2,s2,1
	add	s1,s1,a5
	bne	s2,a5,.L849
	lw	a5,0(s6)
	lw	s5,-112(s0)
	add	a5,a5,s9
	lw	a0,-1856(a5)
	beq	a0,zero,.L873
	li	a3,1000
	li	a4,0
	addi	a0,a0,384
	mv	a1,a3
	mv	a2,a4
	lla	a5,.LC139
	sw	t3,-112(s0)
	call	create_and_set_time
	lw	t3,-112(s0)
.L873:
	lw	a5,-104(s0)
	beq	a5,s10,.L1099
.L874:
	lw	a5,-108(s0)
	beq	a5,zero,.L1100
	lw	a0,-100(s0)
	sw	t3,-104(s0)
	call	updateRegConfToVcuOnline.constprop.0
	lw	t3,-104(s0)
	beq	a0,zero,.L1101
.L882:
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L1102
.L883:
	lw	a5,0(s6)
	add	a4,a5,s9
	lw	a0,-1856(a4)
	beq	a0,zero,.L884
	addi	a0,a0,384
	li	a1,100
	call	set_end_time_and_print
	lw	a5,0(s6)
.L884:
	add	a5,a5,s9
	lw	a5,-1932(a5)
	beq	a5,zero,.L1103
.L885:
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L886
.L1071:
	li	a5,1
	sw	a5,-128(s0)
.L846:
	addi	s7,s7,1
	li	a5,4
	addi	s5,s5,16
	bne	s7,a5,.L887
	lw	a3,-128(s0)
	lw	s1,-136(s0)
	lw	s2,-132(s0)
	xori	a3,a3,1
	sw	a3,1052(s1)
	lw	a5,860(s2)
	lw	a0,864(s2)
	li	s3,0
	lw	a5,12(a5)
	jalr	a5
	lw	a5,860(s2)
	lw	a0,864(s2)
	lw	a5,8(a5)
	jalr	a5
	lw	s8,0(s6)
	addi	s5,s8,1040
	addi	s1,s8,1048
	mv	s7,s5
.L909:
	lw	s4,0(s7)
	beq	s4,zero,.L889
	lw	a5,20(s4)
	beq	a5,zero,.L889
	lw	a5,624(s4)
	beq	a5,s10,.L1104
	lw	s5,0(s6)
	add	a5,s5,s9
	lw	a5,-1776(a5)
	beq	a5,zero,.L892
	li	a5,4096
	addi	a5,a5,-1768
	add	a5,s5,a5
	li	a4,0
	li	a2,4
.L893:
	lw	a3,0(a5)
	beq	a3,zero,.L892
	addi	a4,a4,1
	addi	a5,a5,8
	bne	a4,a2,.L893
	call	offlineGroupNum_check.part.0
.L1072:
	li	s3,1
.L889:
	addi	s7,s7,4
	bne	s1,s7,.L909
	xori	a5,s3,1
	sw	a5,1056(s8)
	lw	a5,860(s2)
	lw	a0,864(s2)
	lw	a5,12(a5)
	jalr	a5
	lw	s1,0(s6)
	lw	a5,1012(s1)
	beq	a5,zero,.L910
	lw	a5,1048(s1)
	beq	a5,zero,.L911
.L910:
	lw	a5,944(s1)
	beq	a5,zero,.L1074
	lw	a5,1052(s1)
	beq	a5,zero,.L911
.L1074:
	lw	a5,1032(s1)
	bne	a5,zero,.L914
.L913:
	call	ktime_get
	lw	a3,0(s6)
	sw	s10,1060(s1)
	mv	s3,a0
	lw	a0,868(a3)
	mv	a5,a1
	li	a2,0
	li	a1,10
	mv	s1,a5
	call	CdcMessageQueueWaitMessage
	call	ktime_get
	lw	a6,0(s11)
	li	a5,2
	bleu	a6,a5,.L1105
.L915:
	lw	a2,0(s6)
	li	a3,4096
	addi	a3,a3,-2008
	add	a3,a2,a3
	addi	a5,a2,1064
	j	.L919
.L917:
	addi	a5,a5,4
	beq	a3,a5,.L1106
.L919:
	lw	s1,0(a5)
	beq	s1,zero,.L917
	lw	a4,20(s1)
	bne	a4,s10,.L917
	lw	a4,0(s1)
	bne	a4,zero,.L917
	li	a5,2
	bleu	a6,a5,.L1107
.L933:
	lw	a5,544(s1)
	lw	a0,548(s1)
	lw	a5,4(a5)
	jalr	a5
	lw	a4,0(s11)
	li	a5,2
	mv	s1,a0
	bleu	a4,a5,.L1108
.L925:
	beq	s1,zero,.L1109
.L924:
	lw	a5,0(s6)
	lw	a3,1032(a5)
	lw	a4,1036(a5)
	beq	a4,a3,.L1110
.L927:
	add	a5,a5,s9
	lw	a0,-1856(a5)
	beq	a0,zero,.L830
	addi	a0,a0,1152
	li	a1,100
	call	set_end_time_and_print
.L830:
	lw	a5,0(s11)
	j	.L781
.L790:
	lw	a5,0(s6)
	li	a4,1
	sw	a4,0(a5)
	lw	a5,0(s11)
.L795:
	li	a4,2
	lw	s1,-84(s0)
	bgtu	a5,a4,.L824
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-844
	lla	a3,.LANCHOR0+504
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a3,-88(s0)
	lla	a0,.LC127
	mv	a2,s3
	mv	a1,s1
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	beq	s1,zero,.L786
.L1080:
	mv	a0,s1
	call	up
	j	.L786
.L791:
	lw	a2,0(s6)
	sw	zero,20(s3)
	li	a3,256
	addi	a5,a2,1064
	j	.L815
.L797:
	addi	s1,s1,1
	addi	a5,a5,4
	beq	s1,a3,.L1070
.L815:
	lw	a4,0(a5)
	bne	a4,s3,.L797
	lw	a1,0(s3)
	li	a4,1
	lw	a3,0(s11)
	beq	a1,a4,.L1111
	lw	a5,604(s3)
	beq	a5,zero,.L1112
	beq	a5,a4,.L1113
.L807:
	li	a5,2
	bleu	a3,a5,.L814
	lw	a5,0(s6)
	slli	a4,s1,2
	li	a3,4096
	add	a4,a5,a4
	sw	zero,1064(a4)
	add	a5,a5,a3
	lw	a4,-1888(a5)
	lw	s1,-84(s0)
	addi	a4,a4,-1
	sw	a4,-1888(a5)
	j	.L824
.L794:
	lw	s1,-76(s0)
	lw	a3,0(s11)
	li	a4,2
	addi	a5,s1,-1
	seqz	a5,a5
	sw	a5,20(s3)
	bgtu	a3,a4,.L822
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-931
	lla	a3,.LANCHOR0+504
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a3,588(s3)
	lw	a2,20(s3)
	mv	a1,s1
	lla	a0,.LC117
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,0(s11)
	j	.L795
.L792:
	lw	a5,736(s3)
	li	a3,1
	lw	a4,0(s11)
	beq	a5,a3,.L1114
.L820:
	li	a3,6
	bgtu	a4,a3,.L822
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a7,740(s3)
	lw	a6,744(s3)
	li	a4,777
	lla	a3,.LANCHOR0+548
	lla	a2,.LC0
	lla	a0,.LC125
	call	_printk
	lw	a5,0(s11)
	j	.L795
.L793:
	lw	a0,744(s3)
	lw	s1,-76(s0)
	beq	a0,zero,.L816
	call	kfree
.L816:
	li	a2,16
	li	a1,0
	addi	a0,s3,736
	call	memset
	beq	s1,zero,.L817
	li	a1,4096
	addi	a1,a1,-576
	mv	a0,s1
	call	__kmalloc
	sw	a0,744(s3)
	lw	a4,0(s11)
	beq	a0,zero,.L1115
	li	a3,5
	bleu	a4,a3,.L1116
.L819:
	mv	a2,s1
	li	a1,0
	call	memset
	li	a5,1
	sw	a5,736(s3)
	sw	s1,740(s3)
	lw	a5,0(s11)
	j	.L795
.L1079:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-852
	lla	a3,.LANCHOR0+504
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC126
	mv	a1,s3
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
.L1070:
	lw	a5,0(s11)
	j	.L795
.L835:
	call	doOfflineEncodeSingle
	addi	a0,a0,2
	snez	a0,a0
	addi	s1,s1,4
	or	s5,s5,a0
	bne	s4,s1,.L838
	j	.L1117
.L1088:
	lw	a5,0(s11)
	li	a4,2
	bleu	a5,a4,.L1118
.L858:
	mv	t3,s4
	j	.L854
.L1086:
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L854
	sw	t3,-116(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1532
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a2,s2
	mv	a1,s7
	lla	a0,.LC130
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	t3,-116(s0)
	j	.L854
.L1090:
	li	a4,5
	bgtu	a5,a4,.L858
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1500
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC100
	call	_printk
	mv	t3,s4
	j	.L854
.L1089:
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L858
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1507
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC95
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	mv	t3,s4
	j	.L854
.L914:
	lw	a5,1056(s1)
	bne	a5,zero,.L913
.L911:
	sw	zero,1060(s1)
.L916:
	lw	a6,0(s11)
	li	a5,2
	bgtu	a6,a5,.L915
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1139
	lla	a3,.LANCHOR0+664
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC134
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a6,0(s11)
	j	.L915
.L1087:
	lw	a4,596(s5)
	bne	s2,a4,.L855
	lw	a2,0(s11)
	add	a4,a5,s3
	li	a3,2
	lw	s4,24(a4)
	bgtu	a2,a3,.L855
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1520
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,596(s5)
	mv	a3,s4
	mv	a1,s7
	lla	a0,.LC131
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,0(s6)
	j	.L855
.L1099:
	lw	a0,-120(s0)
	beq	a0,zero,.L874
	sw	t3,-104(s0)
	call	chooseNewestRegConf
	lw	a5,0(s11)
	lw	t3,-104(s0)
	mv	s1,a0
	beq	a0,zero,.L1119
	li	a4,2
	bleu	a5,a4,.L1120
.L877:
	lw	a5,-120(s0)
	addi	a5,a5,752
	sw	a5,192(s1)
	lw	a5,-100(s0)
	lw	a5,0(a5)
	beq	a5,zero,.L1121
.L878:
	mv	a4,a5
	lw	a5,200(a5)
	bne	a5,zero,.L878
	sw	s1,200(a4)
.L879:
	lw	s2,-120(s0)
	sw	zero,200(s1)
	li	a2,0
	lw	a5,552(s2)
	lw	a0,556(s2)
	mv	a1,s1
	lw	a5,4(a5)
	sw	t3,-104(s0)
	jalr	a5
	mv	a1,s1
	mv	a0,s2
	call	dumpRegInfo.isra.0
	lw	a5,0(s6)
	lw	a2,52(s1)
	lw	a1,64(s1)
	lw	a0,856(a5)
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a4,0(s11)
	li	a5,2
	lw	t3,-104(s0)
	bleu	a4,a5,.L1122
.L876:
	lw	a5,-108(s0)
	beq	a5,zero,.L846
	lw	a0,-100(s0)
	sw	t3,-104(s0)
	call	updateRegConfToVcuOnline.constprop.0
	lw	t3,-104(s0)
	bne	a0,zero,.L882
.L1101:
	lw	a5,0(s6)
	sw	t3,-100(s0)
	add	a5,a5,s9
	lw	a0,-1960(a5)
	call	vcuTrigger
	lw	t3,-100(s0)
	j	.L882
.L783:
	lw	a0,-1852(a4)
	bne	a0,zero,.L931
	j	.L785
.L1094:
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L1123
	lw	a5,40(s5)
	sw	a5,-104(s0)
	bne	a5,s10,.L866
.L867:
	lw	a5,-124(s0)
	sw	s4,-120(s0)
	sw	a5,-104(s0)
	addi	a5,s4,752
	sw	a5,192(s5)
	lw	a5,-100(s0)
	lw	a5,0(a5)
	bne	a5,zero,.L868
.L1096:
	lw	a5,-100(s0)
	sw	s5,0(a5)
	j	.L869
.L1103:
	call	waitInerruptAndProcessGroup.isra.0
	j	.L885
.L1095:
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L867
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1473
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a4,596(s4)
	lw	a3,592(s4)
	lw	a2,36(s5)
	mv	a1,s4
	lla	a0,.LC138
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L867
.L1092:
	bgtu	a5,a4,.L858
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1491
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC135
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	mv	t3,s4
	j	.L854
.L892:
	mv	a0,s4
	call	CheckRegConfIsReady
	li	a5,-1
	beq	a0,a5,.L1124
	addi	a0,s5,4
	call	mutex_lock
	lw	a5,0(s6)
	li	s5,0
	li	a3,8
	sw	a5,-100(s0)
	addi	a5,a5,24
	j	.L900
.L897:
	addi	s5,s5,1
	addi	a5,a5,104
	beq	s5,a3,.L1125
.L900:
	lw	a4,0(a5)
	bne	a4,zero,.L897
	lw	a4,68(a5)
	bne	a4,zero,.L897
	li	s3,104
	mul	s3,s5,s3
	lw	a5,-100(s0)
	mv	a0,s4
	addi	s3,s3,24
	add	a5,a5,s3
	sw	a5,-104(s0)
	call	chooseNewestRegConf
	mv	s3,a0
	beq	a0,zero,.L1126
	lw	a5,-104(s0)
	lw	a5,0(a5)
	beq	a5,zero,.L1127
.L903:
	mv	a4,a5
	lw	a5,200(a5)
	bne	a5,zero,.L903
	sw	s3,200(a4)
.L904:
	lw	a0,0(s6)
	sw	zero,200(s3)
	addi	a0,a0,4
	call	mutex_unlock
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L1128
.L905:
	mv	a1,s3
	mv	a0,s4
	call	dumpRegInfo.isra.0
	mv	a0,s4
	call	offlineGroupNum_reqeust.isra.0
	li	a5,104
	mul	a6,s5,a5
	lw	a4,-100(s0)
	lw	a5,600(s4)
	sw	s10,624(s4)
	lw	a0,-104(s0)
	add	s5,a4,a6
	sw	a5,108(s5)
	lw	a1,588(s4)
	call	updateRegConfToVcuOffline.constprop.0
	lw	a5,0(s6)
	mv	s5,a0
	add	a4,a5,s9
	lw	a4,-1828(a4)
	andi	a4,a4,1
	beq	a4,zero,.L906
	mv	a1,s3
	mv	a0,s4
	call	print_before_enc_reg.part.0
	lw	a5,0(s6)
.L906:
	lw	a4,16(s4)
	addi	a4,a4,1
	sw	a4,16(s4)
	beq	s5,zero,.L1129
.L907:
	add	a5,a5,s9
	lw	a5,-1932(a5)
	beq	a5,zero,.L1130
.L908:
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L1072
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1180
	lla	a3,.LANCHOR0+620
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,32(s3)
	lw	a1,4(s4)
	lla	a0,.LC147
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1072
.L1110:
	beq	a4,zero,.L927
	li	a1,4096
	mv	a0,a1
	addi	a0,a0,-1096
	addi	a1,a1,-1086
	li	a2,2
	call	usleep_range_state
	lw	a5,0(s6)
	j	.L927
.L1106:
	li	s1,2
	bleu	a6,s1,.L1131
.L922:
	lw	a0,868(a2)
	li	a1,20
	li	a2,0
	call	CdcMessageQueueWaitMessage
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L924
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1119
	lla	a3,.LANCHOR0+664
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC151
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L924
.L1109:
	lw	a5,0(s6)
	sw	zero,0(a5)
	call	ktime_get
	lw	a4,0(s6)
	mv	s3,a0
	li	a2,0
	lw	a0,868(a4)
	mv	s1,a1
	li	a1,100
	call	CdcMessageQueueWaitMessage
	call	ktime_get
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L924
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	a4,a0
	mv	a5,a1
	mv	a0,s3
	mv	a1,s1
	li	a2,1000
	li	a3,0
	mv	s3,a4
	mv	s1,a5
	call	__divdi3
	lla	a4,CDC_LOG_LEVEL_NAME
	mv	a5,a1
	lw	a1,8(a4)
	sub	s4,s3,a0
	li	a4,4096
	sub	s1,s1,a5
	addi	a4,a4,-1104
	sgtu	s3,s4,s3
	lla	a3,.LANCHOR0+664
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	sub	s1,s1,s3
	mv	a0,s4
	mv	a1,s1
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	a4,a0
	mv	a5,a1
	mv	a2,s4
	mv	a3,s1
	lla	a0,.LC148
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L924
.L1104:
	li	a2,2
	li	a1,1010
	li	a0,1000
	call	usleep_range_state
	j	.L1072
.L828:
	lw	a4,0(s11)
	li	a5,3
	bleu	a4,a5,.L1132
.L928:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1133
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
	li	a0,0
	addi	sp,sp,144
	jr	ra
.L1081:
	li	a1,4096
	mv	a0,a1
	addi	a0,a0,-1096
	addi	a1,a1,-1086
	li	a2,2
	call	usleep_range_state
	lw	a5,0(s11)
	j	.L781
.L1119:
	li	a4,6
	bgtu	a5,a4,.L876
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1442
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC140
	call	_printk
	lw	t3,-104(s0)
	j	.L874
.L1130:
	call	waitInerruptAndProcessGroup.isra.0
	j	.L908
.L1129:
	li	a4,4096
	add	a5,a5,a4
	lw	a0,-1960(a5)
	call	vcuTrigger
	lw	a5,0(s6)
	j	.L907
.L1127:
	lw	a5,-104(s0)
	sw	a0,0(a5)
	j	.L904
.L817:
	lw	a4,0(s11)
	li	a5,5
	bgtu	a4,a5,.L822
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,762
	li	a5,0
	lla	a3,.LANCHOR0+528
	lla	a2,.LC0
	lla	a0,.LC123
	call	_printk
	lw	a5,0(s11)
	j	.L795
.L1114:
	lw	a1,744(s3)
	beq	a1,zero,.L820
	lw	a2,740(s3)
	ble	a2,zero,.L820
	li	a5,5
	lw	s1,-76(s0)
	bleu	a4,a5,.L1134
.L821:
	mv	a0,s1
	call	memcpy
	lw	a5,0(s11)
	j	.L795
.L1121:
	lw	a5,-100(s0)
	sw	s1,0(a5)
	j	.L879
.L1126:
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L1135
.L902:
	lw	a0,0(s6)
	addi	a0,a0,4
	call	mutex_unlock
	j	.L1072
.L1100:
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L846
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1415
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC4
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L846
.L1111:
	lw	a5,4(s3)
	bgtu	a5,a1,.L799
	slli	a5,a5,2
	add	a5,a2,a5
	sw	zero,1040(a5)
.L799:
	li	a5,-1
	sw	a5,4(s3)
	lw	a4,1036(a2)
	lw	a5,1032(a2)
	addi	a4,a4,-1
	addi	a5,a5,-1
	sw	a4,1036(a2)
	sw	a5,1032(a2)
	j	.L807
.L1113:
	lw	a5,592(s3)
	lw	a1,596(s3)
	slli	a4,a5,2
	add	a4,a4,a1
	slli	a4,a4,2
	add	a4,a2,a4
	lw	a1,880(a4)
	beq	a1,s3,.L1136
.L809:
	addi	a5,a5,248
	slli	a5,a5,2
	add	a5,a2,a5
	lw	a4,24(a5)
	lw	a3,0(s11)
	bne	a4,s3,.L807
	sw	zero,24(a5)
	j	.L807
.L1085:
	lw	a4,0(s11)
	li	a5,6
	bleu	a4,a5,.L1137
.L851:
	addi	a0,s4,4
	call	mutex_unlock
	j	.L1071
.L1112:
	addi	a4,a2,948
	li	a0,16
.L808:
	lw	a1,0(a4)
	beq	a1,s3,.L1138
	addi	a5,a5,1
	addi	a4,a4,4
	bne	a5,a0,.L808
	j	.L807
.L1136:
	sw	zero,880(a4)
	lw	a5,944(a2)
	beq	a5,zero,.L810
	addi	a5,a5,-1
	sw	a5,944(a2)
	lw	a5,592(s3)
	j	.L809
.L1124:
	lw	a4,0(s11)
	li	a5,2
	bgtu	a4,a5,.L889
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1231
	lla	a3,.LANCHOR0+620
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,4(s4)
	lla	a0,.LC144
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L889
.L1138:
	slli	a5,a5,2
	add	a5,a2,a5
	sw	zero,948(a5)
	lw	a5,1012(a2)
	beq	a5,zero,.L803
	lw	a4,1036(a2)
	addi	a5,a5,-1
	sw	a5,1012(a2)
	addi	a5,a4,-1
	sw	a5,1036(a2)
	j	.L807
.L1125:
	lw	a4,0(s11)
	li	a5,6
	bleu	a4,a5,.L1139
.L901:
	lw	a5,-100(s0)
	addi	a0,a5,4
	call	mutex_unlock
	j	.L1072
.L803:
	li	a5,5
	bleu	a3,a5,.L805
.L930:
	slli	a5,s1,2
	add	a5,a2,a5
	li	a4,4096
	sw	zero,1064(a5)
	add	a5,a2,a4
	lw	a4,-1888(a5)
	lw	s1,-84(s0)
	addi	a4,a4,-1
	sw	a4,-1888(a5)
	j	.L824
.L1115:
	li	a5,6
	bgtu	a4,a5,.L822
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,751
	mv	a5,s1
	lla	a3,.LANCHOR0+528
	lla	a2,.LC0
	lla	a0,.LC121
	call	_printk
	lw	a5,0(s11)
	j	.L795
.L810:
	li	a5,5
	bleu	a3,a5,.L1140
	lw	a4,592(s3)
	addi	a4,a4,248
	slli	a4,a4,2
	add	a4,a2,a4
	lw	a5,24(a4)
	bne	a5,s3,.L930
	slli	a5,s1,2
	sw	zero,24(a4)
	add	a5,a2,a5
	li	a4,4096
	sw	zero,1064(a5)
	add	a2,a2,a4
	lw	a5,-1888(a2)
	lw	s1,-84(s0)
	addi	a5,a5,-1
	sw	a5,-1888(a2)
	j	.L824
.L1133:
	call	__stack_chk_fail
.L1134:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,771
	mv	a5,a2
	lla	a3,.LANCHOR0+548
	lla	a2,.LC0
	lla	a0,.LC124
	call	_printk
	lw	a1,744(s3)
	lw	a2,740(s3)
	j	.L821
.L1093:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1487
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a3,32(s5)
	lw	a2,24(s5)
	lw	a1,588(s4)
	lla	a0,.LC136
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L863
.L1091:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1497
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC134
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L861
.L1084:
	sw	t1,-100(s0)
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,-1276
	lla	a3,.LANCHOR0+580
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a2,s1
	mv	a1,s7
	lla	a0,.LC128
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	li	a5,1
	beq	s1,a5,.L846
	lw	s1,0(s6)
	lw	a5,0(s11)
	lw	t1,-100(s0)
	mv	a0,s1
	bgtu	a5,s2,.L847
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,-1557
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s7
	lla	a0,.LC129
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a0,0(s6)
	lw	t1,-100(s0)
	j	.L847
.L1132:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-798
	lla	a3,.LANCHOR0+504
	lla	a2,.LC0
	lla	a0,.LC111
	call	_printk
	j	.L928
.L1078:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-954
	lla	a3,.LANCHOR0+504
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC113
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L782
.L1083:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1297
	lla	a3,.LANCHOR0+580
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC94
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L840
.L1077:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-957
	lla	a3,.LANCHOR0+504
	lla	a2,.LC0
	lla	a0,.LC112
	call	_printk
	lw	a5,0(s11)
	j	.L780
.L1131:
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,-1122
	lla	a3,.LANCHOR0+664
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC149
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,0(s11)
	bleu	a5,s1,.L921
	lw	a2,0(s6)
	j	.L922
.L1128:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1203
	lla	a3,.LANCHOR0+620
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a4,24(s3)
	lw	a5,36(s3)
	lw	a3,28(s3)
	lw	a2,588(s4)
	lw	a1,4(s4)
	addi	a4,a4,-1
	lla	a0,.LC146
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L905
.L921:
	lw	a1,8(s3)
	li	a4,4096
	lla	a2,.LC0
	addi	a4,a4,-1121
	lla	a3,.LANCHOR0+664
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC150
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a2,0(s6)
	j	.L922
.L1102:
	sw	t3,-100(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1400
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	t3,-100(s0)
	lla	a0,.LC143
	lw	a1,16(t3)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L883
.L1105:
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	a4,a0
	mv	a5,a1
	mv	a0,s3
	mv	a1,s1
	li	a2,1000
	li	a3,0
	mv	s3,a4
	mv	s1,a5
	call	__divdi3
	lla	a4,CDC_LOG_LEVEL_NAME
	mv	a5,a1
	lw	a1,8(a4)
	sub	s4,s3,a0
	li	a4,4096
	sub	s1,s1,a5
	addi	a4,a4,-1009
	sgtu	s3,s4,s3
	lla	a3,.LANCHOR0+636
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	sub	s1,s1,s3
	mv	a0,s4
	mv	a1,s1
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	a4,a0
	mv	a5,a1
	mv	a2,s4
	mv	a3,s1
	lla	a0,.LC148
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L916
.L886:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1391
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC106
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1071
.L1118:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1512
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC133
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	mv	t3,s4
	j	.L854
.L1108:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1112
	lla	a3,.LANCHOR0+664
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s1
	lla	a0,.LC153
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L925
.L1107:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1115
	lla	a3,.LANCHOR0+664
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,544(s1)
	lla	a0,.LC152
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L933
.L1082:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1380
	lla	a3,.LANCHOR0+564
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC94
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L831
.L1120:
	sw	t3,-104(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1440
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a3,16(s1)
	lw	a2,24(s1)
	lw	a1,36(s1)
	lla	a0,.LC141
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	t3,-104(s0)
	j	.L877
.L1123:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1482
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a4,16(s4)
	lw	a3,32(s5)
	lw	a2,24(s5)
	lw	a1,588(s4)
	lla	a0,.LC137
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L864
.L1122:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1420
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC142
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	t3,-104(s0)
	j	.L874
.L1116:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	mv	a5,a0
	mv	a6,s1
	li	a4,754
	lla	a3,.LANCHOR0+528
	lla	a2,.LC0
	lla	a0,.LC122
	call	_printk
	lw	a0,744(s3)
	j	.L819
.L814:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-877
	lla	a3,.LANCHOR0+504
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s1
	lla	a0,.LC120
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a4,0(s6)
	addi	a5,s1,264
	slli	a5,a5,2
	add	a5,a4,a5
	li	s4,4096
	sw	zero,8(a5)
	add	a4,a4,s4
	lw	a3,-1888(a4)
	lw	a5,0(s11)
	addi	a3,a3,-1
	sw	a3,-1888(a4)
	j	.L795
.L1135:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1211
	lla	a3,.LANCHOR0+620
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,4(s4)
	lla	a0,.LC145
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L902
.L1098:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1462
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC134
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L871
.L1137:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1543
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC101
	call	_printk
	lw	s4,0(s6)
	j	.L851
.L1139:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1219
	lla	a3,.LANCHOR0+620
	lla	a2,.LC0
	lla	a0,.LC101
	call	_printk
	lw	a5,0(s6)
	sw	a5,-100(s0)
	j	.L901
.L1097:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1467
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC134
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L870
.L805:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	lla	a3,.LANCHOR0+504
	addi	a4,a4,-901
	li	a5,0
	lla	a2,.LC0
	lla	a0,.LC118
	call	_printk
	lw	a3,0(s11)
	j	.L807
.L1140:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	li	a5,0
	lla	a2,.LC0
	addi	a4,a4,-885
	lla	a3,.LANCHOR0+504
	lla	a0,.LC119
	call	_printk
	lw	a2,0(s6)
	lw	a5,592(s3)
	j	.L809
	.size	threadProcess_scheduler, .-threadProcess_scheduler
	.section	.rodata.str1.4
	.align	2
.LC154:
	.string	"* i = %d, nMatchNum = %d, bVcuUsed = %d, cnt = %d"
	.text
	.align	1
	.globl	selectDstRegConfIdx
	.type	selectDstRegConfIdx, @function
selectDstRegConfIdx:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	ra,44(sp)
	sw	s3,28(sp)
	addi	s0,sp,48
	lw	a5,8(a0)
	mv	s1,a0
	bne	a5,zero,.L1142
	lw	a5,300(a0)
	beq	a5,zero,.L1150
	lw	a5,504(a0)
	li	s3,2
	beq	a5,zero,.L1149
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	mv	a0,s3
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L1142:
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	addi	s2,a0,124
	li	s3,-1
	li	s6,0
	li	s4,0
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	li	s5,2
	li	s8,1
.L1147:
	lw	a4,0(s2)
	lw	a5,0(s7)
	bne	a4,zero,.L1145
	addi	s6,s6,1
	mv	s3,s4
.L1145:
	bleu	a5,s5,.L1162
.L1146:
	addi	a5,s4,1
	addi	s2,s2,204
	li	s4,1
	bne	a5,s5,.L1147
	ble	s6,s8,.L1157
	lw	a5,124(s1)
	bne	a5,zero,.L1163
	lw	s3,128(s1)
	li	a5,-1
	beq	s3,a5,.L1160
	lw	a4,328(s1)
	bne	a4,zero,.L1160
	lw	a4,332(s1)
	beq	a4,a5,.L1161
	sgt	s3,s3,a4
.L1157:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	lw	s1,36(sp)
	mv	a0,s3
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L1163:
	lw	a5,328(s1)
	li	s3,-1
	bne	a5,zero,.L1157
.L1161:
	lw	s2,32(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
.L1149:
	lw	ra,44(sp)
	lw	s0,40(sp)
	li	s3,1
	lw	s1,36(sp)
	mv	a0,s3
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L1160:
	lw	s2,32(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
.L1150:
	lw	ra,44(sp)
	lw	s0,40(sp)
	li	s3,0
	lw	s1,36(sp)
	mv	a0,s3
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L1162:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1073
	lla	a3,.LANCHOR0+692
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a4,4(s2)
	lw	a3,0(s2)
	mv	a2,s6
	mv	a1,s4
	lla	a0,.LC154
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1146
	.size	selectDstRegConfIdx, .-selectDstRegConfIdx
	.section	.rodata.str1.4
	.align	2
.LC155:
	.string	"%s: %s <%s:%u>: \033[40;31mVcsCreateInfo invalid\033[0m\n"
	.align	2
.LC156:
	.string	"%s: %s <%s:%u>: OnlineChannel(%u), VcuAutoMode(%u), CodecType(%u), SensorId(%u), BkId(%u)\n"
	.align	2
.LC157:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC failed, size = %zx\033[0m\n"
	.align	2
.LC158:
	.string	"vcs_debug_enable_trace"
	.align	2
.LC159:
	.string	"disable trace-debug"
	.align	2
.LC160:
	.string	"%s: %s <%s:%u>: \033[40;31mMUTEX_INIT failed.\033[0m\n"
	.align	2
.LC161:
	.string	"vcsSchedulerThread"
	.align	2
.LC162:
	.string	"%s: %s <%s:%u>: \033[40;31mcreate message queue failed\033[0m\n"
	.align	2
.LC163:
	.string	"vcsIntListThread"
	.align	2
.LC164:
	.string	"bVcuAutoMode = %d, nFrameNumInGroup = %d"
	.align	2
.LC165:
	.string	"%s: %s <%s:%u>: \033[40;31mget ve ops failed , type = %d\033[0m\n"
	.align	2
.LC166:
	.string	"%s: %s <%s:%u>: \033[40;31minit ve ops failed\033[0m\n"
	.align	2
.LC167:
	.string	"%s: %s <%s:%u>: The previous channel is MJPEG and has been set to the maximum frequency(%d);\t\t\t\tother encoders may not be able to handle such a high frequency, leading to unstable encoding.\n"
	.align	2
.LC168:
	.string	"%s: %s <%s:%u>: \033[40;31mMemAdapterGetOpsS failed\n\033[0m\n"
	.align	2
.LC169:
	.string	"GroupBuf[%d]"
	.align	2
.LC170:
	.string	"groupBufVirAddr = %p, phy = 0x%x, groupBufSize = %d, i = %d"
	.align	2
.LC171:
	.string	"%s: %s <%s:%u>: \033[40;31mVE get current freq falid\033[0m\n"
	.align	2
.LC172:
	.string	"debug_show_vcs_thread_static_time"
	.align	2
.LC173:
	.string	"check_online_bk_info_by_csi_interrupt"
	.align	2
.LC174:
	.string	"vcs_debug_show_reg_in_ddr"
	.align	2
.LC175:
	.string	"wait_for_csi_interrupt_timeout"
	.align	2
.LC176:
	.string	"vcs_enable_dynamic_config_offline_group_num"
	.align	2
.LC177:
	.string	"%s: %s <%s:%u>: ** bEnableDynamicConfig = %d\n"
	.align	2
.LC178:
	.string	"%s: %s <%s:%u>: bCheckOnlineBkInfoByCsiInt = %d, nWaitCsiIntTimeout = %d\n"
	.align	2
.LC179:
	.string	"%s: %s <%s:%u>: lower adt fps need more interrupt timeou time\n"
	.align	2
.LC180:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC failed, size = %x\033[0m\n"
	.align	2
.LC181:
	.string	"vcs_ch_idx %d pChannelCxt %p"
	.align	2
.LC182:
	.string	"%s: %s <%s:%u>: \033[40;31mchannel of vcs overflow, max_ch_num = %d\033[0m\n"
	.align	2
.LC183:
	.string	"%s: %s <%s:%u>: \033[40;31mdecoder channel overflow, max_dec_ch_num = %d\033[0m\n"
	.align	2
.LC184:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support the sensor_id = %d\033[0m\n"
	.align	2
.LC185:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support the bk_id  = %d\033[0m\n"
	.align	2
.LC186:
	.string	"%s: %s <%s:%u>: \033[40;31mpPictureChCxt[%d][%d] is not null when init it: %p\033[0m\n"
	.align	2
.LC187:
	.string	"%s: %s <%s:%u>: \033[40;31mpOnlineChCxt[%d][%d] is not null when init it: %p\033[0m\n"
	.align	2
.LC188:
	.string	"%s: %s <%s:%u>: \033[40;31moffline-mScheduleCxt of vcs overflow, max_ch_num = %d\033[0m\n"
	.align	2
.LC189:
	.string	"%s: %s <%s:%u>: valid_on_cxt_num = %d, valid_off_cxt_num = %d\n"
	.align	2
.LC190:
	.string	"%s: %s <%s:%u>: off_ch_id = %d, groupNum = %d\n"
	.align	2
.LC191:
	.string	"%s: %s <%s:%u>: \033[40;31minvalid dec_ch_idx: %d\033[0m\n"
	.align	2
.LC192:
	.string	"%s: %s <%s:%u>: decoder dec_ch_idx[%d] assigned groupNum = %d\n"
	.align	2
.LC193:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support off_ch_id[%d] when had online channel\033[0m\n"
	.align	2
.LC194:
	.string	"%s: %s <%s:%u>: \033[40;31minvalid off_ch_id: %d\033[0m\n"
	.align	2
.LC195:
	.string	"ch %d online %d s%db%d g_num %d"
	.align	2
.LC196:
	.string	"bOnlineChannel = %d, valid_offAndDec_cxt_num = %d"
	.align	2
.LC197:
	.string	"%s: %s <%s:%u>: pChannelCxt->bAllowReuseTheSameRegConf = %d\n"
	.align	2
.LC198:
	.string	"%s: %s <%s:%u>: pVcsGloblaCxt->channelCnt = %d\n"
	.align	2
.LC199:
	.string	"vcs_process"
	.align	2
.LC200:
	.string	"listen"
	.text
	.align	1
	.globl	vcsCreate
	.type	vcsCreate, @function
vcsCreate:
	addi	sp,sp,-192
	sw	s0,184(sp)
	sw	s4,168(sp)
	sw	ra,188(sp)
	sw	s1,180(sp)
	addi	s0,sp,192
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	lw	a5,0(s4)
	beq	a0,zero,.L1362
	sw	s2,176(sp)
	sw	s3,172(sp)
	sw	s5,164(sp)
	sw	s6,160(sp)
	li	a4,3
	mv	s2,a0
	bleu	a5,a4,.L1363
.L1168:
	lla	a0,.LANCHOR1
	call	mutex_lock
	lla	s3,pVcsGloblaCxt
	lw	a5,0(s3)
	li	s5,0
	lla	s1,kmalloc_caches
	beq	a5,zero,.L1364
.L1169:
	lw	a4,16(s2)
	li	a5,1
	bne	a4,a5,.L1210
	lw	a5,0(s3)
	lw	a4,100(s2)
	li	a3,4096
	add	a5,a5,a3
	sw	a4,-1688(a5)
.L1210:
	lw	a5,76(s2)
	bne	a5,zero,.L1365
.L1211:
	lw	a0,44(s1)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,1192
	call	kmalloc_trace
	mv	s1,a0
	beq	a0,zero,.L1366
	li	a2,1192
	li	a1,0
	call	memset
	lw	a5,28(s2)
	beq	a5,zero,.L1216
	lw	a4,0(a5)
	addi	a4,a4,1192
	sw	a4,0(a5)
	lw	a5,28(s2)
.L1216:
	lw	a0,20(s2)
	lw	a1,0(s2)
	lw	a2,32(s2)
	lw	t1,12(s2)
	lw	a7,24(s2)
	lw	a6,16(s2)
	lw	a3,88(s2)
	li	a4,-1
	sw	a0,592(s1)
	sw	a1,604(s1)
	sw	a2,620(s1)
	sw	a5,616(s1)
	sw	t1,0(s1)
	sw	a7,596(s1)
	sw	a6,580(s1)
	sw	a3,612(s1)
	sw	a4,4(s1)
	li	a2,108
	mv	a1,s2
	addi	a0,s1,628
	call	memcpy
	bne	s5,zero,.L1217
	lw	s5,0(s3)
.L1218:
	addi	a4,s5,1064
	li	s6,0
	li	a2,256
	j	.L1225
.L1223:
	addi	s6,s6,1
	addi	a4,a4,4
	beq	s6,a2,.L1367
.L1225:
	lw	a3,0(a4)
	bne	a3,zero,.L1223
	slli	a4,s6,2
	sw	s6,588(s1)
	add	a4,s5,a4
	li	a3,4096
	add	s5,s5,a3
	sw	s1,1064(a4)
	lw	a4,-1888(s5)
	lw	a1,0(s4)
	li	a3,2
	addi	a4,a4,1
	sw	a4,-1888(s5)
	bleu	a1,a3,.L1368
.L1224:
	lw	a4,0(s1)
	li	a5,1
	beq	a4,a5,.L1369
	lw	a4,604(s1)
	beq	a4,a5,.L1370
	lw	a0,0(s3)
	li	a5,0
	li	a2,16
	addi	a4,a0,948
.L1243:
	lw	a3,0(a4)
	beq	a3,zero,.L1371
	addi	a5,a5,1
	addi	a4,a4,4
	bne	a5,a2,.L1243
	li	a4,6
	bleu	a1,a4,.L1372
.L1226:
	mv	a0,s1
.L1358:
	call	kfree
.L1357:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	s2,176(sp)
	lw	s3,172(sp)
	lw	s5,164(sp)
	lw	s6,160(sp)
.L1167:
	li	s1,0
.L1164:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1373
	lw	ra,188(sp)
	lw	s0,184(sp)
	lw	s4,168(sp)
	mv	a0,s1
	lw	s1,180(sp)
	addi	sp,sp,192
	jr	ra
.L1365:
	lw	a4,0(s4)
	li	a5,5
	bleu	a4,a5,.L1374
.L1212:
	lw	a5,0(s3)
	li	a1,2
	lw	a4,860(a5)
	lw	a0,864(a5)
	lw	a5,144(a4)
	jalr	a5
	lw	a5,0(s3)
	li	a4,4096
	add	a5,a5,a4
	lw	a4,-1700(a5)
	addi	a4,a4,1
	sw	a4,-1700(a5)
	j	.L1211
.L1369:
	lw	a5,0(s3)
	lw	a3,1040(a5)
	beq	a3,zero,.L1289
	lw	a3,1044(a5)
	beq	a3,zero,.L1228
	li	a4,6
	bleu	a1,a4,.L1375
.L1229:
	lw	a4,588(s1)
	li	a3,4096
	add	a3,a5,a3
	slli	a4,a4,2
	add	a5,a5,a4
	sw	zero,1064(a5)
	lw	a5,-1888(a3)
	mv	a0,s1
	addi	a5,a5,-1
	sw	a5,-1888(a3)
	j	.L1358
.L1217:
	li	a0,1920
	call	vmalloc
	sw	a0,1140(s1)
	li	a2,1920
	li	a1,0
	call	memset
	lw	a5,28(s2)
	beq	a5,zero,.L1219
	lw	a4,0(a5)
	addi	a4,a4,1920
	sw	a4,0(a5)
.L1219:
	lw	s5,0(s3)
	li	a0,1920
	call	vmalloc
	lw	s6,0(s3)
	li	a5,4096
	add	s5,s5,a5
	sw	a0,-1856(s5)
	add	a5,s6,a5
	lw	a0,-1856(a5)
	li	a2,1920
	li	a1,0
	call	memset
	lw	a5,28(s2)
	beq	a5,zero,.L1220
	lw	a4,0(a5)
	addi	a4,a4,1920
	sw	a4,0(a5)
.L1220:
	li	a0,192
	call	vmalloc
	lw	s5,0(s3)
	li	a5,4096
	add	s6,s6,a5
	sw	a0,-1852(s6)
	add	a5,s5,a5
	lw	a0,-1852(a5)
	li	a2,192
	li	a1,0
	call	memset
	lw	a5,28(s2)
	beq	a5,zero,.L1218
	lw	a4,0(a5)
	addi	a4,a4,192
	sw	a4,0(a5)
	j	.L1218
.L1289:
	li	a4,0
.L1228:
	slli	a3,a4,2
	sw	a4,4(s1)
	add	a4,a5,a3
	sw	s1,1040(a4)
	lw	a3,1036(a5)
	lw	a4,1032(a5)
	addi	a3,a3,1
	addi	a4,a4,1
	sw	a3,1036(a5)
	sw	a4,1032(a5)
.L1230:
	lw	a4,604(s1)
	lw	a5,592(s1)
	lw	a2,596(s1)
	lw	a3,36(s2)
	sw	zero,-120(s0)
	sw	a4,-132(s0)
	sw	a5,-128(s0)
	sw	a2,-124(s0)
	sw	a3,-116(s0)
	beq	a4,zero,.L1246
	li	a4,2
	beq	a5,a4,.L1262
	bgtu	a5,a4,.L1248
	snez	a4,a5
.L1247:
	sw	a4,600(s1)
.L1252:
	li	s5,2
	bleu	a1,s5,.L1376
.L1360:
	lw	a5,604(s1)
	lw	a4,0(s3)
	bne	a5,zero,.L1271
.L1257:
	li	a5,4096
	add	a5,a4,a5
	lw	a3,-1776(a5)
	li	a5,1
	beq	a3,a5,.L1251
.L1271:
	lw	a3,600(s1)
	li	a5,4096
	add	a5,a4,a5
	sw	a3,-120(s0)
	lw	a0,-1960(a5)
	addi	a1,s0,-132
	call	vcuInit
.L1273:
	lw	a3,0(s1)
	li	a4,1
	li	a5,0
	beq	a3,a4,.L1275
	lw	a5,580(s1)
	addi	a5,a5,-1
	snez	a5,a5
.L1275:
	lw	a4,104(s2)
	lw	a2,0(s4)
	li	a3,3
	seqz	a4,a4
	neg	a4,a4
	and	a5,a5,a4
	sw	a5,8(s1)
	bleu	a2,a3,.L1377
.L1277:
	lw	a6,588(s1)
	lw	a0,580(s1)
	lw	a1,592(s1)
	lw	a2,596(s1)
	lw	a3,604(s1)
	li	a4,-1
	addi	a5,s1,568
	sw	a4,128(s1)
	sw	a4,332(s1)
	sw	a5,568(s1)
	sw	a5,572(s1)
	sw	zero,560(s1)
	sw	zero,564(s1)
	sw	a6,104(s1)
	sw	a6,308(s1)
	sw	a0,108(s1)
	sw	a0,312(s1)
	sw	a1,112(s1)
	sw	a1,316(s1)
	sw	a2,116(s1)
	sw	a2,320(s1)
	sw	a3,120(s1)
	sw	a3,324(s1)
	addi	a5,s1,32
	addi	a4,s1,96
.L1278:
	sw	zero,-8(a5)
	sw	zero,-4(a5)
	sw	a5,0(a5)
	sw	a5,4(a5)
	addi	a5,a5,16
	bne	a4,a5,.L1278
	sw	zero,88(s1)
	sw	zero,92(s1)
	sw	a4,96(s1)
	sw	a4,100(s1)
	addi	a0,s1,516
	call	kernel_mutex_init
	lw	a5,0(s4)
	bne	a0,zero,.L1378
	li	a4,3
	bleu	a5,a4,.L1379
.L1281:
	lw	a5,0(s3)
	li	a3,4096
	li	a4,1
	add	a5,a5,a3
	lw	a5,-1888(a5)
	bleu	a5,a4,.L1380
.L1283:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	s2,176(sp)
	lw	s3,172(sp)
	lw	s5,164(sp)
	lw	s6,160(sp)
	j	.L1164
.L1246:
	lw	a4,0(s3)
	li	a5,4096
	li	a3,1
	add	a5,a4,a5
	lw	a5,-1776(a5)
	beq	a5,a3,.L1381
	lw	a2,0(s1)
	beq	a2,a3,.L1382
	lw	a4,944(a4)
	lw	a5,584(s1)
	beq	a4,zero,.L1258
	li	a4,3
	bgtu	a5,a4,.L1383
.L1258:
	li	a4,7
	bgtu	a5,a4,.L1259
	lla	a4,.L1261
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L1261:
	.word	.L1267-.L1261
	.word	.L1297-.L1261
	.word	.L1266-.L1261
	.word	.L1265-.L1261
	.word	.L1264-.L1261
	.word	.L1263-.L1261
	.word	.L1262-.L1261
	.word	.L1260-.L1261
	.text
.L1381:
	li	a5,3
	bleu	a1,a5,.L1384
.L1251:
	lw	a3,1036(a4)
	li	a5,1
	bne	a3,a5,.L1273
	sw	s7,156(sp)
	sw	s8,152(sp)
	addi	s5,s0,-132
	li	s8,0
	li	s7,4096
	li	s6,4
.L1272:
	addi	a5,s8,288
	slli	a5,a5,3
	add	a5,a4,a5
	lw	a5,20(a5)
	add	a4,a4,s7
	mv	a1,s5
	sw	a5,-120(s0)
	lw	a0,-1960(a4)
	addi	s8,s8,1
	call	vcuInit
	beq	s8,s6,.L1354
	lw	a4,0(s3)
	j	.L1272
.L1248:
	li	a3,3
	mv	a4,a5
	beq	a5,a3,.L1247
	li	a4,6
	bleu	a1,a4,.L1385
.L1353:
	lw	s2,176(sp)
	lw	s3,172(sp)
	lw	s5,164(sp)
	lw	s6,160(sp)
	j	.L1167
.L1262:
	li	a4,2
	j	.L1247
.L1370:
	lw	a5,592(s1)
	li	a3,3
	lw	a6,596(s1)
	bgt	a5,a3,.L1386
	bgt	a6,a3,.L1387
	lw	a2,52(s2)
	lw	a3,0(s3)
	beq	a2,zero,.L1236
	lw	a2,580(s1)
	beq	a2,a4,.L1388
.L1236:
	slli	a4,a5,2
	add	a4,a4,a6
	slli	a4,a4,2
	add	a4,a3,a4
	lw	a7,880(a4)
	bne	a7,zero,.L1389
	sw	s1,880(a4)
	lw	a5,944(a3)
	addi	a5,a5,1
	sw	a5,944(a3)
.L1238:
	li	a5,3
	bgtu	a1,a5,.L1230
	lw	a5,0(s3)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a6,1012(a5)
	lw	a5,944(a5)
	li	a4,4096
	addi	a4,a4,-400
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC189
	call	_printk
	lw	a1,0(s4)
	j	.L1230
.L1364:
	lw	a0,48(s1)
	li	s5,4096
	addi	s5,s5,-1680
	li	a1,4096
	mv	a2,s5
	addi	a1,a1,-576
	call	kmalloc_trace
	sw	a0,0(s3)
	mv	s6,a0
	beq	a0,zero,.L1390
	mv	a2,s5
	li	a1,0
	sw	s7,156(sp)
	sw	s8,152(sp)
	call	memset
	lw	a5,28(s2)
	beq	a5,zero,.L1174
	lw	a4,0(a5)
	add	a4,a4,s5
	sw	a4,0(a5)
.L1174:
	li	a1,0
	lla	a0,.LC158
	call	CdcGetConfigParamterInt
	li	a5,1
	lw	s7,0(s3)
	beq	a0,a5,.L1175
	li	a5,4096
	lw	a4,0(s4)
	add	a5,s7,a5
	sw	zero,-1692(a5)
	li	a5,2
	bleu	a4,a5,.L1391
.L1176:
	li	a5,4096
	addi	a5,a5,-1916
	li	s5,4096
	add	a4,s7,s5
	add	a5,s7,a5
	sw	a5,-1916(a4)
	sw	a5,-1912(a4)
	sw	zero,-1924(a4)
	sw	zero,-1920(a4)
	lla	a1,.LC161
	li	a0,256
	call	CdcMessageQueueCreate
	lw	s8,0(s3)
	sw	a0,868(s7)
	lw	a5,868(s8)
	beq	a5,zero,.L1392
	lla	a1,.LC163
	li	a0,256
	call	CdcMessageQueueCreate
	lw	a5,0(s3)
	sw	a0,872(s8)
	lw	a2,0(s4)
	lw	a4,872(a5)
	beq	a4,zero,.L1393
	lw	a3,8(s2)
	add	a4,a5,s5
	sw	a3,-1932(a4)
	lw	a1,60(s2)
	sw	a1,-1828(a4)
	beq	a3,zero,.L1183
	li	a3,1
.L1183:
	li	s5,4096
	sw	a3,-1932(a4)
	add	a4,a5,s5
	li	a3,-1
	sw	a3,-1896(a4)
	sw	a3,-1892(a4)
	sw	zero,-1908(a4)
	lw	a1,64(s2)
	li	a3,2
	sw	a1,-1712(a4)
	bleu	a2,a3,.L1394
.L1184:
	li	a3,4096
	mv	a2,a3
	mv	s7,a2
	addi	a3,a3,-1992
	addi	a2,a2,-1968
	add	a4,a5,s7
	add	a3,a5,a3
	add	a5,a5,a2
	sw	a3,-1992(a4)
	sw	a3,-1988(a4)
	sw	zero,-2000(a4)
	sw	zero,-1996(a4)
	sw	zero,-1976(a4)
	sw	zero,-1972(a4)
	sw	a5,-1968(a4)
	sw	a5,-1964(a4)
	li	a0,0
	call	GetVeOpsS
	sw	a0,860(s6)
	beq	a0,zero,.L1395
	sw	zero,-132(s0)
	lw	a4,16(s2)
	li	a5,1
	sw	zero,-120(s0)
	sw	zero,-116(s0)
	sw	zero,-112(s0)
	sw	zero,-108(s0)
	sw	zero,-104(s0)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-88(s0)
	sw	a5,-128(s0)
	sw	a5,-92(s0)
	addi	s5,s0,-132
	beq	a4,a5,.L1396
.L1186:
	sw	a4,-124(s0)
.L1188:
	lw	a5,0(a0)
	mv	a0,s5
	jalr	a5
	sw	a0,864(s6)
	mv	a5,a0
	beq	a0,zero,.L1397
	lw	a5,0(s3)
	li	a4,4096
	add	a5,a5,a4
	lw	a4,-1704(a5)
	bne	a4,zero,.L1398
.L1192:
	call	MemAdapterGetOpsS
	sw	a0,856(s6)
	beq	a0,zero,.L1399
	lw	a5,0(a0)
	jalr	a5
	lw	a0,0(s3)
	addi	a0,a0,4
	call	kernel_mutex_init
	mv	s5,a0
	bne	a0,zero,.L1400
	sw	s9,148(sp)
	sw	s10,144(sp)
	sw	s11,140(sp)
	lw	a0,0(s3)
	li	a5,4096
	addi	a5,a5,-1816
	add	a0,a0,a5
	call	kernel_mutex_init
	lw	a0,0(s3)
	li	a5,4096
	addi	a5,a5,-1732
	add	a0,a0,a5
	addi	s8,s6,856
	call	kernel_mutex_init
	li	s7,28
	li	s11,104
	li	s10,2
	li	s9,8
.L1199:
	mv	a2,s5
	lla	a1,.LC169
	addi	a0,s0,-84
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	sprintf
	lw	a0,0(s3)
	addi	a7,s0,-84
	mv	a1,s8
	add	a0,a0,s7
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	li	a2,1024
	call	PallocOneIonBuf
	bne	a0,zero,.L1401
	lw	a5,32(s2)
	beq	a5,zero,.L1197
	mul	a2,s5,s11
	lw	a3,0(s3)
	lw	a4,0(a5)
	add	a3,a3,a2
	lw	a3,36(a3)
	add	a4,a4,a3
	sw	a4,0(a5)
.L1197:
	lw	a5,0(s4)
	bleu	a5,s10,.L1402
.L1198:
	addi	s5,s5,1
	addi	s7,s7,104
	bne	s5,s9,.L1199
	lw	a5,0(s3)
	lw	a4,860(a5)
	lw	a0,864(a5)
	lw	a5,60(a4)
	jalr	a5
	lw	a5,0(s3)
	li	a4,4096
	add	a5,a5,a4
	sw	a0,-1708(a5)
	bne	a0,zero,.L1200
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L1403
.L1200:
	lw	a5,860(s6)
	lw	a0,864(s6)
	li	a2,0
	lw	a5,36(a5)
	li	a1,0
	li	s8,4096
	jalr	a5
	lw	a5,0(s3)
	li	a2,0
	li	a1,11
	add	a5,a5,s8
	sw	a0,-1944(a5)
	lw	a5,860(s6)
	lw	a0,864(s6)
	lw	a5,36(a5)
	jalr	a5
	lw	a5,0(s3)
	mv	a4,a0
	li	a1,0
	add	a5,a5,s8
	sw	a4,-1948(a5)
	lla	a0,.LC172
	call	CdcGetConfigParamterInt
	lw	s7,0(s3)
	lw	t3,856(s6)
	lw	t1,860(s6)
	add	s7,s7,s8
	lw	a7,864(s6)
	lw	a2,-1948(s7)
	lw	a3,-1932(s7)
	lw	a4,-1712(s7)
	lw	a5,-1708(s7)
	lw	a1,-1944(s7)
	li	a6,1
	mv	s5,a0
	addi	a0,s0,-168
	sw	t3,-152(s0)
	sw	t1,-148(s0)
	sw	a7,-144(s0)
	sw	a6,-168(s0)
	sw	a2,-160(s0)
	sw	a3,-156(s0)
	sw	a4,-140(s0)
	sw	a5,-136(s0)
	sw	a1,-164(s0)
	call	vcuCreate
	sw	a0,-1960(s7)
	li	a1,0
	lla	a0,.LC173
	call	CdcGetConfigParamterInt
	lw	a5,0(s3)
	mv	a4,a0
	li	a1,0
	add	a5,a5,s8
	sw	a4,-1864(a5)
	lla	a0,.LC174
	call	CdcGetConfigParamterInt
	lw	a5,0(s3)
	mv	a4,a0
	li	a1,100
	add	a5,a5,s8
	sw	a4,-1684(a5)
	lla	a0,.LC175
	call	CdcGetConfigParamterInt
	lw	a5,0(s3)
	bne	a0,zero,.L1201
	li	a0,100
.L1201:
	li	s6,4096
	add	a5,a5,s6
	sw	a0,-1860(a5)
	sw	zero,-1776(a5)
	li	a1,0
	lla	a0,.LC176
	call	CdcGetConfigParamterInt
	mv	a5,a0
	li	a4,1
	lw	a0,0(s3)
	bne	a5,a4,.L1202
	add	s6,a0,s6
	sw	a5,-1776(s6)
.L1202:
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L1404
.L1203:
	li	a5,4096
	addi	a5,a5,-1796
	add	a0,a0,a5
	li	s6,4096
	call	kernel_mutex_init
	bne	a0,zero,.L1405
	lw	a5,0(s3)
	li	a1,4
	li	a2,5
	add	a5,a5,s6
	li	a3,6
	li	a4,7
	sw	a1,-1772(a5)
	sw	a2,-1764(a5)
	sw	a3,-1756(a5)
	sw	a4,-1748(a5)
.L1207:
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L1406
.L1349:
	lw	s7,156(sp)
	lw	s8,152(sp)
	lw	s9,148(sp)
	lw	s10,144(sp)
	lw	s11,140(sp)
	j	.L1169
.L1371:
	slli	a4,a5,2
	add	a4,a0,a4
	sw	s1,948(a4)
	lw	a3,1012(a0)
	lw	a4,1036(a0)
	addi	a3,a3,1
	addi	a4,a4,1
	sw	a3,1012(a0)
	sw	a4,1036(a0)
	sw	a5,584(s1)
	j	.L1238
.L1367:
	lw	a3,0(s4)
	li	a4,6
	bgtu	a3,a4,.L1226
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	mv	a5,s6
	addi	a4,a4,-496
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC182
	call	_printk
	mv	a0,s1
	j	.L1358
.L1380:
	lla	a3,.LC199
	li	a2,-1
	li	a1,0
	lla	a0,threadProcess_scheduler
	call	kthread_create_on_node
	li	a5,-4096
	mv	s2,a0
	bgtu	a0,a5,.L1284
	call	wake_up_process
.L1284:
	lw	a5,0(s3)
	li	a3,4096
	li	a4,1
	add	a5,a5,a3
	lw	a3,-1932(a5)
	sw	s2,-2008(a5)
	bne	a3,a4,.L1283
	lla	a3,.LC200
	li	a2,-1
	li	a1,0
	lla	a0,threadProcess_interruptListen
	call	kthread_create_on_node
	li	a5,-4096
	mv	s2,a0
	bgtu	a0,a5,.L1286
	call	wake_up_process
.L1286:
	lw	a5,0(s3)
	li	a4,4096
	add	a5,a5,a4
	sw	s2,-1984(a5)
	j	.L1283
.L1378:
	li	a4,6
	bgtu	a5,a4,.L1357
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-234
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC160
	call	_printk
	j	.L1357
.L1362:
	li	a4,6
	bgtu	a5,a4,.L1167
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-733
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC155
	call	_printk
	j	.L1167
.L1382:
	lw	a5,4(s1)
	li	a3,2
	beq	a5,a3,.L1293
	bgt	a5,a3,.L1255
	beq	a5,zero,.L1294
	li	a6,4
	bne	a5,a2,.L1256
.L1254:
	sw	a6,600(s1)
	li	a3,3
	bgtu	a1,a3,.L1257
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	addi	a4,a4,-342
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC192
	call	_printk
	lw	a1,0(s4)
	j	.L1252
.L1175:
	li	a2,4096
	lw	a0,48(s1)
	mv	a1,a2
	addi	a1,a1,-576
	addi	a2,a2,-864
	call	kmalloc_trace
	li	s5,4096
	add	a5,s7,s5
	lw	s7,0(s3)
	sw	a0,-1692(a5)
	add	s8,s7,s5
	lw	a0,-1692(s8)
	beq	a0,zero,.L1407
	li	a2,4096
	addi	a2,a2,-864
	li	a1,0
	call	memset
	lw	a4,-1692(s8)
	li	a5,4096
	addi	a5,a5,-888
	add	a4,a4,s5
	sw	zero,-896(a4)
	lw	a4,-1692(s8)
	add	a4,a4,s5
	sw	zero,-892(a4)
	lw	a0,-1692(s8)
	add	a0,a0,a5
	call	kernel_mutex_init
	bne	a0,zero,.L1178
.L1356:
	lw	s7,0(s3)
	j	.L1176
.L1398:
	lw	a5,-1888(a5)
	beq	a5,zero,.L1192
	lw	a4,16(s2)
	li	a5,1
	beq	a4,a5,.L1192
	lw	a5,860(s6)
	lw	a5,60(a5)
	jalr	a5
	li	a4,656
	mv	a5,a0
	bne	a0,a4,.L1192
	lw	a3,0(s4)
	li	a4,5
	bgtu	a3,a4,.L1192
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,-634
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC167
	call	_printk
	j	.L1192
.L1396:
	lw	a5,68(s2)
	beq	a5,zero,.L1186
	lw	a5,72(s2)
	li	a3,257
	sw	a3,-124(s0)
	beq	a5,zero,.L1188
	lw	a5,0(s3)
	sw	a4,-88(s0)
	add	a5,a5,s7
	sw	a4,-1704(a5)
	lw	a0,860(s6)
	j	.L1188
.L1255:
	li	a3,3
	li	a6,6
	beq	a5,a3,.L1254
.L1256:
	li	a4,6
	bgtu	a1,a4,.L1353
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-345
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC191
.L1359:
	call	_printk
	lw	s2,176(sp)
	lw	s3,172(sp)
	lw	s5,164(sp)
	lw	s6,160(sp)
	j	.L1167
.L1388:
	slli	a4,a5,2
	add	a3,a3,a4
	lw	a7,1016(a3)
	bne	a7,zero,.L1237
	sw	s1,1016(a3)
	j	.L1238
.L1407:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1176
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,355
	addi	a5,s5,-864
	lla	a3,.LANCHOR0+724
	lla	a2,.LC0
	lla	a0,.LC121
	call	_printk
	lw	s7,0(s3)
	j	.L1176
.L1297:
	li	a4,5
	j	.L1247
.L1260:
	li	a4,3
	j	.L1247
.L1267:
	li	a4,4
	j	.L1247
.L1265:
	li	a4,7
	j	.L1247
.L1266:
	li	a4,6
	j	.L1247
.L1263:
	li	a4,1
	j	.L1247
.L1264:
	li	a4,0
	j	.L1247
.L1178:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1356
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,363
	lla	a3,.LANCHOR0+724
	lla	a2,.LC0
	lla	a0,.LC160
	call	_printk
	lw	s7,0(s3)
	j	.L1176
.L1354:
	lw	s7,156(sp)
	lw	s8,152(sp)
	j	.L1273
.L1389:
	li	a4,6
	bgtu	a1,a4,.L1226
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-435
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC187
	call	_printk
	mv	a0,s1
	j	.L1358
.L1386:
	li	a4,6
	bgtu	a1,a4,.L1226
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-459
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC184
	call	_printk
	mv	a0,s1
	j	.L1358
.L1400:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L1408
.L1361:
	lw	s7,156(sp)
	lw	s8,152(sp)
	j	.L1357
.L1392:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1361
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	addi	a4,s5,-702
.L1355:
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC162
	call	_printk
	j	.L1361
.L1387:
	li	a5,6
	bgtu	a1,a5,.L1226
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,a6
	addi	a4,a4,-453
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC185
	call	_printk
	mv	a0,s1
	j	.L1358
.L1395:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1361
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	addi	a4,s7,-666
	li	a5,0
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC165
	call	_printk
	lw	s7,156(sp)
	lw	s8,152(sp)
	j	.L1357
.L1401:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	s2,176(sp)
	lw	s3,172(sp)
	lw	s5,164(sp)
	lw	s6,160(sp)
	lw	s7,156(sp)
	lw	s8,152(sp)
	lw	s9,148(sp)
	lw	s10,144(sp)
	lw	s11,140(sp)
	j	.L1167
.L1399:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1361
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-628
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC168
	call	_printk
	lw	s7,156(sp)
	lw	s8,152(sp)
	j	.L1357
.L1259:
	li	a4,6
	bgtu	a1,a4,.L1353
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-306
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC194
	j	.L1359
.L1293:
	li	a6,5
	j	.L1254
.L1294:
	li	a6,7
	j	.L1254
.L1383:
	li	a4,6
	bgtu	a1,a4,.L1353
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-337
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC193
	j	.L1359
.L1393:
	li	a5,6
	bgtu	a2,a5,.L1361
	lla	a5,CDC_LOG_LEVEL_NAME
	li	a4,4096
	lw	a1,24(a5)
	addi	a4,a4,-694
	j	.L1355
.L1397:
	lw	a3,0(s4)
	li	a4,6
	bleu	a3,a4,.L1409
.L1190:
	lw	a4,860(s6)
	mv	a0,a5
	lw	a5,4(a4)
	jalr	a5
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	s2,176(sp)
	lw	s3,172(sp)
	lw	s5,164(sp)
	lw	s6,160(sp)
	lw	s7,156(sp)
	lw	s8,152(sp)
	j	.L1167
.L1237:
	li	a4,6
	bgtu	a1,a4,.L1226
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-443
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC186
	call	_printk
	mv	a0,s1
	j	.L1358
.L1373:
	sw	s2,176(sp)
	sw	s3,172(sp)
	sw	s5,164(sp)
	sw	s6,160(sp)
	sw	s7,156(sp)
	sw	s8,152(sp)
	sw	s9,148(sp)
	sw	s10,144(sp)
	sw	s11,140(sp)
	call	__stack_chk_fail
.L1405:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1349
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,463
	lla	a3,.LANCHOR0+736
	lla	a2,.LC0
	lla	a0,.LC160
	call	_printk
	j	.L1207
.L1390:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1357
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,s5
	addi	a4,a4,-717
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC157
	call	_printk
	j	.L1357
.L1366:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1357
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-545
	li	a5,1192
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC180
	call	_printk
	j	.L1357
.L1404:
	li	a5,4096
	add	a0,a0,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a5,-1776(a0)
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+736
	li	a4,459
	lla	a2,.LC0
	lla	a0,.LC177
	call	_printk
	lw	a0,0(s3)
	j	.L1203
.L1384:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a6,600(s1)
	lw	a5,584(s1)
	li	a4,4096
	addi	a4,a4,-363
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC190
	call	_printk
	lw	a1,0(s4)
	j	.L1252
.L1406:
	lw	a5,0(s3)
	li	a3,4096
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,a5,a3
	lw	a6,-1860(a5)
	lw	a1,12(a4)
	lw	a5,-1864(a5)
	addi	a4,a3,-561
	lla	a2,.LC0
	lla	a3,.LANCHOR0+712
	lla	a0,.LC178
	call	_printk
	j	.L1349
.L1385:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-371
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC57
	j	.L1359
.L1379:
	lw	a5,0(s3)
	li	a3,4096
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,a5,a3
	lw	a1,12(a4)
	lw	a5,-1888(a5)
	addi	a4,a3,-229
	lla	a2,.LC0
	lla	a3,.LANCHOR0+712
	lla	a0,.LC198
	call	_printk
	j	.L1281
.L1375:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	li	a5,2
	addi	a4,a4,-479
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC183
	call	_printk
	lw	a5,0(s3)
	j	.L1229
.L1402:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-601
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a3,104
	mul	a3,s5,a3
	lw	a5,0(s3)
	mv	a4,s5
	lla	a0,.LC170
	add	a5,a5,a3
	lw	a3,32(a5)
	lw	a2,56(a5)
	lw	a1,48(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1198
.L1376:
	lla	s6,CDC_LOG_LEVEL_NAME
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,-300
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,600(s1)
	lw	a4,596(s1)
	lw	a3,592(s1)
	lw	a2,604(s1)
	lw	a1,588(s1)
	lla	a0,.LC195
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s5,.L1360
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,-297
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,0(s3)
	lw	a1,604(s1)
	lla	a0,.LC196
	lw	a2,1036(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1360
.L1372:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-406
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC188
	call	_printk
	mv	a0,s1
	j	.L1358
.L1403:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-593
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC171
	call	_printk
	j	.L1200
.L1409:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-642
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC166
	call	_printk
	lw	a5,864(s6)
	j	.L1190
.L1394:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	addi	a4,s5,-678
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,0(s3)
	lla	a0,.LC164
	add	a5,a5,s5
	lw	a2,-1908(a5)
	lw	a1,-1932(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,0(s3)
	j	.L1184
.L1408:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-620
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC160
	call	_printk
	lw	s7,156(sp)
	lw	s8,152(sp)
	j	.L1357
.L1391:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,349
	lla	a3,.LANCHOR0+724
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC159
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s7,0(s3)
	j	.L1176
.L1374:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-553
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC179
	call	_printk
	j	.L1212
.L1363:
	lw	a2,24(a0)
	lw	a3,20(a0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,16(a0)
	lw	a6,8(a0)
	lw	a5,0(a0)
	li	a4,4096
	sw	a2,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,-730
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC156
	call	_printk
	j	.L1168
.L1368:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	li	a4,4096
	addi	a4,a4,-503
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s6
	mv	a2,s1
	lla	a0,.LC181
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a1,0(s4)
	j	.L1224
.L1377:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	addi	a4,a4,-257
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC197
	call	_printk
	j	.L1277
	.size	vcsCreate, .-vcsCreate
	.section	.rodata.str1.4
	.align	2
.LC201:
	.string	"%s: %s <%s:%u>: listen should stop.\n"
	.align	2
.LC202:
	.string	"%s: %s <%s:%u>: vcs_ch_idx %d %d hold by hw, wait hw start.**\n"
	.align	2
.LC203:
	.string	"%s: %s <%s:%u>: vcs_ch_idx %d %d hold by hw, wait hw timeout. do reset\n"
	.align	2
.LC204:
	.string	"wait doResetSem start"
	.align	2
.LC205:
	.string	"wait doResetSem finish"
	.align	2
.LC206:
	.string	"%s: %s <%s:%u>: vcs_ch_idx %d %d hold by hw, wait hw finish.*\n"
	.align	2
.LC207:
	.string	"%s: %s <%s:%u>: CdcVeForceWakeUp s%db%d\n"
	.align	2
.LC208:
	.string	"%s: %s <%s:%u>: vcs_ch_idx %d vcsStart: bStart = %d, sensor_id = %d bk_id = %d, pChannelCxt = %px\n"
	.text
	.align	1
	.globl	vcsStart
	.type	vcsStart, @function
vcsStart:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s3,60(sp)
	sw	ra,76(sp)
	addi	s0,sp,80
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	li	a5,1
	mv	s1,a1
	mv	s3,a0
	beq	a1,a5,.L1456
	bne	a1,zero,.L1412
	lw	a5,20(a0)
	beq	a5,zero,.L1413
	sw	s5,52(sp)
	sw	s2,64(sp)
	sw	s4,56(sp)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	li	a5,3
	bleu	a4,a5,.L1416
	li	a2,0
	call	postMessgaeAndWait.isra.0
.L1417:
	lla	s4,pVcsGloblaCxt
	lw	a0,0(s4)
	li	a5,4096
	addi	a5,a5,-1816
	add	a0,a0,a5
	call	mutex_lock
	lw	a0,0(s4)
	li	s2,4096
	add	a5,a0,s2
	lw	a4,-1824(a5)
	addi	a4,a4,-1
	sw	a4,-1824(a5)
	beq	a4,zero,.L1457
.L1423:
	li	a5,4096
	addi	a5,a5,-1816
	add	a0,a0,a5
	call	mutex_unlock
	addi	s2,s3,516
	mv	a0,s2
	call	mutex_lock
	lw	a5,124(s3)
	bne	a5,zero,.L1426
	mv	a0,s2
	call	mutex_unlock
	mv	a0,s2
	call	mutex_lock
	lw	a5,328(s3)
	bne	a5,zero,.L1435
	mv	a0,s2
	call	mutex_unlock
.L1427:
	lw	a4,0(s4)
	li	a5,4096
	add	a5,a4,a5
	lw	a3,-1932(a5)
	beq	a3,zero,.L1453
	lw	a3,-1824(a5)
	bne	a3,zero,.L1453
	lw	a5,-1696(a5)
	bne	a5,zero,.L1453
	lw	a3,0(s5)
	li	a5,3
	bleu	a3,a5,.L1458
.L1433:
	lw	a5,860(a4)
	lw	a0,864(a4)
	li	a1,1
	lw	a5,148(a5)
	jalr	a5
	lw	a5,0(s4)
	li	a3,4096
	li	a4,1
	add	a5,a5,a3
	sw	a4,-1696(a5)
	lw	s2,64(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	j	.L1413
.L1456:
	lw	a5,20(a0)
	beq	a5,a1,.L1413
.L1412:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	s2,64(sp)
	li	a5,3
	bleu	a4,a5,.L1459
	mv	a2,s1
	li	a1,0
	call	postMessgaeAndWait.isra.0
.L1419:
	lla	s2,pVcsGloblaCxt
	lw	a0,0(s2)
	li	a5,4096
	addi	a5,a5,-1816
	add	a0,a0,a5
	call	mutex_lock
	lw	a0,0(s2)
	li	s1,4096
	add	a5,a0,s1
	lw	a4,-1824(a5)
	addi	a4,a4,1
	sw	a4,-1824(a5)
	beq	a4,zero,.L1421
	sw	zero,-1696(a5)
.L1421:
	li	a5,4096
	add	a5,a0,a5
	lw	a4,-1820(a5)
	beq	a4,zero,.L1460
.L1422:
	li	a5,4096
	addi	a5,a5,-1816
	add	a0,a0,a5
	call	mutex_unlock
	lw	s2,64(sp)
.L1413:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1461
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s3,60(sp)
	li	a0,0
	addi	sp,sp,80
	jr	ra
.L1453:
	lw	s2,64(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	j	.L1413
.L1460:
	li	a4,1
	sw	a4,-1820(a5)
	j	.L1422
.L1457:
	lw	a4,-1932(a5)
	sw	zero,-1820(a5)
	beq	a4,zero,.L1424
	lw	a5,860(a0)
	lw	a0,864(a0)
	lw	a5,136(a5)
	jalr	a5
.L1424:
	lw	a4,0(s5)
	li	a5,3
	bleu	a4,a5,.L1425
	lw	a0,0(s4)
	j	.L1423
.L1435:
	li	s1,1
.L1426:
	li	a5,1
	sw	a5,1136(s3)
	mv	a0,s2
	call	mutex_unlock
	lw	a4,0(s5)
	li	a5,3
	bleu	a4,a5,.L1462
.L1428:
	li	a1,1000
	li	a2,0
	addi	a0,s3,560
	call	CdcSemTimedWait
	lw	a5,0(s5)
	beq	a0,zero,.L1429
	li	a4,5
	bleu	a5,a4,.L1463
.L1430:
	lw	a5,0(s4)
	li	a4,4096
	addi	a4,a4,-1976
	lw	a0,872(a5)
	addi	a1,s0,-56
	add	a5,a5,a4
	li	a4,1
	sw	a5,-52(s0)
	sw	a4,-56(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	sw	s3,-48(s0)
	call	CdcMessageQueuePostMessage
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L1464
.L1431:
	lw	a0,0(s4)
	li	a5,4096
	addi	a5,a5,-1976
	add	a0,a0,a5
	li	a1,-1
	li	a2,-1
	call	CdcSemTimedWait
	lw	a4,0(s5)
	li	a5,2
	bgtu	a4,a5,.L1427
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,893
	lla	a3,.LANCHOR0+772
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC205
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1427
.L1429:
	li	a4,3
	bgtu	a5,a4,.L1427
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,588(s3)
	li	a4,4096
	mv	a6,s1
	addi	a4,a4,-134
	lla	a3,.LANCHOR0+760
	lla	a2,.LC0
	lla	a0,.LC206
	call	_printk
	j	.L1427
.L1461:
	sw	s2,64(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	call	__stack_chk_fail
.L1462:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,588(s3)
	li	a4,4096
	addi	a4,a4,-141
	mv	a6,s1
	lla	a3,.LANCHOR0+760
	lla	a2,.LC0
	lla	a0,.LC202
	call	_printk
	j	.L1428
.L1459:
	lw	a3,596(s3)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,592(s3)
	lw	a5,588(s3)
	li	a4,4096
	sw	s3,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,-179
	mv	a6,s1
	lla	a3,.LANCHOR0+760
	lla	a2,.LC0
	lla	a0,.LC208
	call	_printk
	mv	a2,s1
	mv	a0,s3
	li	a1,0
	call	postMessgaeAndWait.isra.0
	j	.L1419
.L1416:
	lw	a3,596(a0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,592(a0)
	lw	a5,588(a0)
	li	a4,4096
	sw	a0,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,-179
	li	a6,0
	lla	a3,.LANCHOR0+760
	lla	a2,.LC0
	lla	a0,.LC208
	call	_printk
	mv	a0,s3
	li	a2,0
	li	a1,0
	call	postMessgaeAndWait.isra.0
	j	.L1417
.L1464:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,891
	lla	a3,.LANCHOR0+772
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC204
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1431
.L1463:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	lw	a5,588(s3)
	li	a4,4096
	mv	a6,s1
	addi	a4,a4,-138
	lla	a3,.LANCHOR0+760
	lla	a2,.LC0
	lla	a0,.LC203
	call	_printk
	j	.L1430
.L1425:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-155
	lla	a3,.LANCHOR0+760
	lla	a2,.LC0
	lla	a0,.LC201
	call	_printk
	lw	a0,0(s4)
	j	.L1423
.L1458:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a6,596(s3)
	lw	a5,592(s3)
	li	a4,4096
	addi	a4,a4,-127
	lla	a3,.LANCHOR0+760
	lla	a2,.LC0
	lla	a0,.LC207
	call	_printk
	lw	a4,0(s4)
	j	.L1433
	.size	vcsStart, .-vcsStart
	.section	.rodata.str1.4
	.align	2
.LC209:
	.string	"** pRegConf->mBufInfo.nInBufSize = %d, nInBufSizeTmp = %d"
	.align	2
.LC210:
	.string	"%s: %s <%s:%u>: **** use replace reg conf, buf = %p, size = %d\n"
	.align	2
.LC211:
	.string	"%s: %s <%s:%u>: \033[40;31m01 nReplaceRegConfBufSize is overflow: %d > %d\033[0m\n"
	.align	2
.LC212:
	.string	"%s: %s <%s:%u>: \033[40;31m02 nReplaceRegConfBufSize is overflow: %d > %d\033[0m\n"
	.align	2
.LC213:
	.string	"flush cache: pInBufVirAddr = %p, size = %d"
	.text
	.align	1
	.globl	vcsUpdateRegConfRT
	.type	vcsUpdateRegConfRT, @function
vcsUpdateRegConfRT:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a0,pVcsGloblaCxt
	lw	a4,0(s3)
	li	a5,2
	lw	s5,856(a0)
	mv	s1,a1
	mv	s4,a2
	mv	s2,a3
	bleu	a4,a5,.L1484
.L1466:
	lw	a2,48(s1)
	lw	a0,64(s1)
	li	a1,0
	call	memset
	beq	s4,zero,.L1467
	beq	s2,zero,.L1467
	lw	a4,0(s3)
	li	a5,3
	bleu	a4,a5,.L1485
.L1468:
	lw	a6,48(s1)
	bltu	a6,s2,.L1486
	lw	a0,64(s1)
	mv	a2,s2
	mv	a1,s4
	call	memcpy
	lw	a6,100(s1)
	srli	a5,s2,2
	sw	a5,164(s1)
	bltu	a6,s2,.L1487
	lw	a0,96(s1)
	mv	a1,s4
	mv	a2,s2
	call	memcpy
	sw	s2,100(s1)
	j	.L1475
.L1467:
	lw	a2,100(s1)
	lw	a1,96(s1)
	lw	a0,64(s1)
	call	memcpy
	lw	a5,100(s1)
	srli	a5,a5,2
	sw	a5,164(s1)
.L1475:
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L1488
.L1476:
	lw	a2,52(s1)
	lw	a1,64(s1)
	mv	a0,s5
	li	a3,4
	call	__EncAdapterMemFlushCache
	li	a0,0
.L1465:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L1486:
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L1489
.L1471:
	li	a0,-1
	j	.L1465
.L1487:
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L1471
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,s2
	addi	a4,a4,-93
	lla	a3,.LANCHOR0+796
	lla	a2,.LC0
	lla	a0,.LC212
	call	_printk
	li	a0,-1
	j	.L1465
.L1489:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,s2
	addi	a4,a4,-103
	lla	a3,.LANCHOR0+796
	lla	a2,.LC0
	lla	a0,.LC211
	call	_printk
	li	a0,-1
	j	.L1465
.L1488:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-81
	lla	a3,.LANCHOR0+796
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,48(s1)
	lw	a1,64(s1)
	lla	a0,.LC213
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1476
.L1485:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-106
	mv	a6,s2
	mv	a5,s4
	lla	a3,.LANCHOR0+796
	lla	a2,.LC0
	lla	a0,.LC210
	call	_printk
	j	.L1468
.L1484:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-113
	lla	a3,.LANCHOR0+796
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,100(s1)
	lw	a1,48(s1)
	lla	a0,.LC209
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1466
	.size	vcsUpdateRegConfRT, .-vcsUpdateRegConfRT
	.section	.rodata.str1.4
	.align	2
.LC214:
	.string	"%s: %s <%s:%u>: \033[40;31mvalid param: %p, %p\033[0m\n"
	.align	2
.LC215:
	.string	"%s: %s <%s:%u>: \033[40;31mnUpdateNum[%d] is error\033[0m\n"
	.align	2
.LC216:
	.string	"pRegConfParam->nUpdateNum = %d, nRegUpdateCnt = %d, idx = %d"
	.align	2
.LC217:
	.string	"%s: %s <%s:%u>: \033[40;31merror: can not find regCong buffer\033[0m\n"
	.align	2
.LC218:
	.string	"%s: %s <%s:%u>: \033[40;31m[%d]error: bValidFlag = %d, bVcuUsed = %d, pInBuf = %p, cnt = %d\033[0m\n"
	.align	2
.LC219:
	.string	"%s: %s <%s:%u>: \033[40;31mupdate info error: pRegConfBuf = %p, nRegConfBufSize = %d\033[0m\n"
	.align	2
.LC220:
	.string	"nInRegFrameConfBufSize = %d, nInBufSize = %d"
	.align	2
.LC221:
	.string	"%s: %s <%s:%u>: \033[40;31mnInRegFrameConfBufSize is overflow: %d, %d\033[0m\n"
	.align	2
.LC222:
	.string	"pCurUpdateInfo->nFrameLimitCycle = 0x%x"
	.align	2
.LC223:
	.string	"%s: %s <%s:%u>: \033[40;31mnRegUpdateCnt[%d] maybe overflow\033[0m\n"
	.align	2
.LC224:
	.string	"chID[%d], pCurRegConf->nRegUpdateCnt = %d, idx = %d, bIsMainFrame = %d"
	.text
	.align	1
	.globl	vcsUpdateRegConf
	.type	vcsUpdateRegConf, @function
vcsUpdateRegConf:
	addi	sp,sp,-128
	sw	s0,120(sp)
	sw	s4,104(sp)
	sw	s5,100(sp)
	sw	s9,84(sp)
	sw	s11,76(sp)
	sw	ra,124(sp)
	addi	s0,sp,128
	lla	s5,pVcsGloblaCxt
	lw	a3,0(s5)
	lla	s11,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s11)
	lw	a3,856(a3)
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	li	a5,2
	sw	a3,-100(s0)
	mv	s9,a0
	mv	s4,a1
	bleu	a4,a5,.L1533
.L1491:
	beq	s9,zero,.L1492
	beq	s4,zero,.L1492
	sw	s6,96(sp)
	lw	a5,56(s4)
	li	s6,1
	addi	a4,a5,-1
	bgtu	a4,s6,.L1534
	addi	a5,s9,516
	mv	a0,a5
	sw	s3,108(sp)
	sw	s10,80(sp)
	sw	a5,-108(s0)
	call	mutex_lock
	lw	a5,56(s4)
	addi	s10,s4,12
	li	s3,0
	beq	a5,zero,.L1516
	sw	s7,92(sp)
	li	s7,-2147483648
	addi	a5,s7,-1
	sw	s1,116(sp)
	sw	s2,112(sp)
	sw	s8,88(sp)
	sw	a5,-104(s0)
	li	s1,2
	li	s2,204
	j	.L1515
.L1512:
	mul	a5,s7,s2
	lw	a3,0(s5)
	add	a5,s9,a5
	sw	s6,300(a5)
	sw	a4,128(a5)
	lw	a4,4(s10)
	sw	a4,136(a5)
	lw	a4,8(s10)
	sw	a4,140(a5)
	lw	a4,12(s10)
	sw	a4,144(a5)
	lw	a5,1060(a3)
	beq	a5,zero,.L1513
	lw	a5,0(s9)
	beq	a5,zero,.L1535
.L1513:
	lw	a5,0(s11)
	bleu	a5,s1,.L1536
.L1514:
	lw	a5,56(s4)
	addi	s3,s3,1
	addi	s10,s10,28
	bleu	a5,s3,.L1537
.L1515:
	mv	a0,s9
	call	selectDstRegConfIdx
	lw	a4,0(s11)
	mv	s7,a0
	bleu	a4,s1,.L1538
.L1499:
	li	a5,1
	bgtu	s7,a5,.L1539
	lw	a3,-12(s10)
	beq	a3,zero,.L1505
	lw	a5,-8(s10)
	beq	a5,zero,.L1505
	bleu	a4,s1,.L1540
.L1508:
	mul	t1,s7,s2
	add	s8,s9,t1
	lw	a2,152(s8)
	bltu	a2,a5,.L1541
	lw	a0,168(s8)
	li	a1,0
	call	memset
	lw	a2,-8(s10)
	lw	a1,-12(s10)
	lw	a0,168(s8)
	call	memcpy
	lw	a2,156(s8)
	lw	a1,168(s8)
	lw	a0,-100(s0)
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a5,-8(s10)
	lw	a0,200(s8)
	srli	a5,a5,2
	sw	a5,268(s8)
	lw	a2,-8(s10)
	lw	a1,-12(s10)
	call	memcpy
	lw	a3,-8(s10)
	lw	a4,176(s8)
	lw	a5,0(s11)
	sw	a3,204(s8)
	li	a3,536870912
	sw	zero,260(s8)
	sw	a3,288(s8)
	sw	a4,264(s8)
	bleu	a5,s1,.L1542
.L1511:
	mul	a5,s7,s2
	lbu	a4,3(s10)
	lbu	a1,0(s10)
	lbu	a2,1(s10)
	lbu	a3,2(s10)
	add	a5,s9,a5
	sb	a1,272(a5)
	sb	a2,273(a5)
	sb	a3,274(a5)
	sb	a4,275(a5)
	lw	a4,512(s9)
	lw	a5,-104(s0)
	addi	a4,a4,1
	sw	a4,512(s9)
	bne	a4,a5,.L1512
	lw	a3,0(s11)
	li	a5,6
	bgtu	a3,a5,.L1512
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a5,-104(s0)
	li	a4,4096
	addi	a4,a4,27
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC223
	call	_printk
	lw	a4,512(s9)
	j	.L1512
.L1535:
	lw	a0,868(a3)
	li	a4,4
	addi	a1,s0,-88
	sw	zero,-84(s0)
	sw	a4,-88(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	CdcMessageQueuePostMessage
	lw	a5,0(s5)
	sw	zero,1060(a5)
	j	.L1513
.L1505:
	li	a5,6
	bleu	a4,a5,.L1543
.L1510:
	lw	a0,-108(s0)
	call	mutex_unlock
	lw	s1,116(sp)
	lw	s2,112(sp)
	lw	s3,108(sp)
	lw	s6,96(sp)
	lw	s7,92(sp)
	lw	s8,88(sp)
	lw	s10,80(sp)
.L1494:
	li	a0,-1
.L1490:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1544
	lw	ra,124(sp)
	lw	s0,120(sp)
	lw	s4,104(sp)
	lw	s5,100(sp)
	lw	s9,84(sp)
	lw	s11,76(sp)
	addi	sp,sp,128
	jr	ra
.L1537:
	lw	s1,116(sp)
	lw	s2,112(sp)
	lw	s7,92(sp)
	lw	s8,88(sp)
.L1516:
	lw	a0,-108(s0)
	call	mutex_unlock
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L1497
.L1517:
	lw	s3,108(sp)
	lw	s6,96(sp)
	lw	s10,80(sp)
	li	a0,0
	j	.L1490
.L1539:
	li	a5,6
	bleu	a4,a5,.L1545
.L1501:
	li	a5,6
	addi	s1,s9,124
	li	s2,0
	bleu	a4,a5,.L1504
.L1502:
	li	a5,1
	beq	s2,a5,.L1510
	lw	a3,0(s11)
	li	a4,6
	addi	s1,s1,204
	mv	s2,a5
	bgtu	a3,a4,.L1510
.L1504:
	lw	a3,4(s1)
	lw	a5,172(s1)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a7,0(s1)
	lw	a6,176(s1)
	li	a4,4096
	sw	a3,4(sp)
	sw	a5,0(sp)
	addi	a4,a4,-27
	mv	a5,s2
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC218
	call	_printk
	j	.L1502
.L1541:
	lw	a3,0(s11)
	li	a4,6
	bgtu	a3,a4,.L1510
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	mv	a6,a2
	addi	a4,a4,-5
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC221
	call	_printk
	j	.L1510
.L1534:
	lw	a3,0(s11)
	li	a4,6
	bleu	a3,a4,.L1546
	lw	s6,96(sp)
	j	.L1494
.L1492:
	lw	a4,0(s11)
	li	a5,6
	bgtu	a4,a5,.L1494
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a6,s4
	mv	a5,s9
	addi	a4,a4,-60
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC214
	call	_printk
	j	.L1494
.L1544:
	sw	s1,116(sp)
	sw	s2,112(sp)
	sw	s3,108(sp)
	sw	s6,96(sp)
	sw	s7,92(sp)
	sw	s8,88(sp)
	sw	s10,80(sp)
	call	__stack_chk_fail
.L1545:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-31
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC217
	call	_printk
	lw	a4,0(s11)
	j	.L1501
.L1536:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,39
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a5,204
	mul	a5,s7,a5
	lw	a1,588(s9)
	mv	a3,s7
	lla	a0,.LC224
	add	a5,s9,a5
	lw	a4,140(a5)
	lw	a2,128(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1514
.L1542:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,20
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,288(s8)
	lla	a0,.LC222
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1511
.L1538:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-37
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,512(s9)
	lw	a1,56(s4)
	mv	a3,s7
	lla	a0,.LC216
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a4,0(s11)
	j	.L1499
.L1533:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-63
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC94
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1491
.L1540:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-8
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a5,204
	mul	a5,s7,a5
	lw	a1,-8(s10)
	lla	a0,.LC220
	add	a5,s9,a5
	lw	a2,152(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,-8(s10)
	j	.L1508
.L1543:
	li	a5,28
	mul	s3,s3,a5
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,a3
	addi	a4,a4,-14
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC219
	add	s4,s4,s3
	lw	a6,4(s4)
	call	_printk
	j	.L1510
.L1497:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,44
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC106
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1517
.L1546:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-54
	lla	a3,.LANCHOR0+816
	lla	a2,.LC0
	lla	a0,.LC215
	call	_printk
	lw	s6,96(sp)
	j	.L1494
	.size	vcsUpdateRegConf, .-vcsUpdateRegConf
	.section	.rodata.str1.4
	.align	2
.LC225:
	.string	"wait for dec_sem start"
	.align	2
.LC226:
	.string	"wait for dec_sem finish"
	.text
	.align	1
	.globl	vcsUpdateRegConfAndWait
	.type	vcsUpdateRegConfAndWait, @function
vcsUpdateRegConfAndWait:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	call	vcsUpdateRegConf
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L1551
.L1548:
	addi	a0,s1,88
	li	a1,-1
	li	a2,-1
	call	CdcSemTimedWait
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L1552
.L1549:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
.L1551:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,56
	lla	a3,.LANCHOR0+836
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC225
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1548
.L1552:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,58
	lla	a3,.LANCHOR0+836
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC226
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1549
	.size	vcsUpdateRegConfAndWait, .-vcsUpdateRegConfAndWait
	.align	1
	.globl	vcsSetCallbackEnc
	.type	vcsSetCallbackEnc, @function
vcsSetCallbackEnc:
	mv	a6,a1
	beq	a0,zero,.L1554
	beq	a1,zero,.L1554
	sw	a1,544(a0)
	sw	a2,548(a0)
	li	a0,0
	ret
.L1554:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1566
	li	a0,-1
	ret
.L1566:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,a0
	addi	a4,a4,68
	lla	a3,.LANCHOR0+860
	lla	a2,.LC0
	lla	a0,.LC214
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	vcsSetCallbackEnc, .-vcsSetCallbackEnc
	.align	1
	.globl	vcsSetCallbackSubEnc
	.type	vcsSetCallbackSubEnc, @function
vcsSetCallbackSubEnc:
	mv	a6,a1
	beq	a0,zero,.L1568
	beq	a1,zero,.L1568
	sw	a1,552(a0)
	sw	a2,556(a0)
	li	a0,0
	ret
.L1568:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1580
	li	a0,-1
	ret
.L1580:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,a0
	addi	a4,a4,84
	lla	a3,.LANCHOR0+880
	lla	a2,.LC0
	lla	a0,.LC214
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	vcsSetCallbackSubEnc, .-vcsSetCallbackSubEnc
	.section	.rodata.str1.4
	.align	2
.LC227:
	.string	"%s: %s <%s:%u>: start: nInFrameRegBufSize = %d, outSize = %d\n"
	.align	2
.LC228:
	.string	"%s: %s <%s:%u>: \033[40;31mparam is null, pVcs = %p\033[0m\n"
	.align	2
.LC229:
	.string	"%s: %s <%s:%u>: should not set in-frame-reg-buf-size again\n"
	.align	2
.LC230:
	.string	"%s: %s <%s:%u>: should not set out-frame-reg-buf-size again\n"
	.align	2
.LC231:
	.string	"VcsInRegBuf[%d]"
	.align	2
.LC232:
	.string	"in-frame-reg-buf: VirAddr = %p, phy = 0x%x, BufSize = %d, i = %d"
	.align	2
.LC233:
	.string	"VcsOutRegBuf[%d]"
	.align	2
.LC234:
	.string	"out-frame-reg-buf: VirAddr = %p, phy = 0x%x, BufSize = %d, i = %d"
	.text
	.align	1
	.globl	vcsSetFrameRegBufSize
	.type	vcsSetFrameRegBufSize, @function
vcsSetFrameRegBufSize:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s6,48(sp)
	sw	ra,76(sp)
	sw	s4,56(sp)
	addi	s0,sp,80
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s6)
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	li	a4,3
	mv	s2,a0
	mv	s1,a1
	mv	s3,a2
	bleu	a3,a4,.L1625
.L1582:
	beq	s2,zero,.L1626
	sw	s5,52(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	lw	a5,536(s2)
	bne	a5,zero,.L1627
.L1586:
	lw	a5,540(s2)
	beq	a5,zero,.L1587
	lw	a4,0(s6)
	li	a5,5
	bleu	a4,a5,.L1628
.L1587:
	lw	s8,pVcsGloblaCxt
	li	s9,4096
	sw	s1,536(s2)
	sw	s3,540(s2)
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	addi	s8,s8,856
	addi	s9,s9,-576
	addi	s1,s2,148
	li	s5,0
	addi	s3,s0,-68
	li	s7,2
.L1596:
	lw	a0,52(s1)
	beq	a0,zero,.L1588
	call	kfree
	sw	zero,52(s1)
.L1588:
	lw	a0,536(s2)
	mv	a1,s9
	call	__kmalloc
	sw	a0,52(s1)
	beq	a0,zero,.L1629
	lw	s4,536(s2)
	li	a1,0
	mv	a2,s4
	call	memset
	lw	a5,616(s2)
	beq	a5,zero,.L1591
	lw	a4,0(a5)
	add	a4,a4,s4
	sw	a4,0(a5)
.L1591:
	mv	a2,s5
	lla	a1,.LC231
	mv	a0,s3
	sw	zero,0(s3)
	sw	zero,4(s3)
	sw	zero,8(s3)
	sw	zero,12(s3)
	call	sprintf
	lw	a2,536(s2)
	mv	a7,s3
	mv	a1,s8
	mv	a0,s1
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	bne	a0,zero,.L1623
	lw	a5,620(s2)
	beq	a5,zero,.L1592
	lw	a4,0(a5)
	lw	a3,8(s1)
	add	a4,a4,a3
	sw	a4,0(a5)
.L1592:
	lw	a5,28(s1)
	sw	a5,116(s1)
	lw	a5,0(s6)
	bleu	a5,s7,.L1630
.L1593:
	mv	a2,s5
	lla	a1,.LC233
	mv	a0,s3
	sw	zero,0(s3)
	sw	zero,4(s3)
	sw	zero,8(s3)
	sw	zero,12(s3)
	call	sprintf
	lw	a2,540(s2)
	mv	a7,s3
	mv	a1,s8
	addi	a0,s1,60
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	mv	s4,a0
	bne	a0,zero,.L1623
	lw	a5,620(s2)
	beq	a5,zero,.L1594
	lw	a4,0(a5)
	lw	a3,68(s1)
	add	a4,a4,a3
	sw	a4,0(a5)
.L1594:
	lw	a5,88(s1)
	sw	a5,132(s1)
	lw	a5,0(s6)
	bleu	a5,s7,.L1631
.L1595:
	sw	s2,144(s1)
	addi	a5,s5,1
	addi	s1,s1,204
	li	s5,1
	bne	a5,s7,.L1596
	lw	a5,0(s6)
	bleu	a5,s7,.L1632
	lw	s5,52(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
.L1581:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1633
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s6,48(sp)
	mv	a0,s4
	lw	s4,56(sp)
	addi	sp,sp,80
	jr	ra
.L1627:
	lw	a4,0(s6)
	li	a5,5
	bgtu	a4,a5,.L1587
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,109
	lla	a3,.LANCHOR0+904
	lla	a2,.LC0
	lla	a0,.LC229
	call	_printk
	j	.L1586
.L1629:
	lw	a4,0(s6)
	li	a5,6
	bleu	a4,a5,.L1634
.L1623:
	lw	s5,52(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
.L1585:
	li	s4,-1
	j	.L1581
.L1626:
	lw	a4,0(s6)
	li	a5,6
	bgtu	a4,a5,.L1585
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,103
	li	a5,0
	lla	a3,.LANCHOR0+904
	lla	a2,.LC0
	lla	a0,.LC228
	call	_printk
	li	s4,-1
	j	.L1581
.L1633:
	sw	s5,52(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	call	__stack_chk_fail
.L1630:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,156
	lla	a3,.LANCHOR0+904
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a3,4(s1)
	lw	a2,28(s1)
	lw	a1,20(s1)
	mv	a4,s5
	lla	a0,.LC232
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1593
.L1631:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,173
	lla	a3,.LANCHOR0+904
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a3,64(s1)
	lw	a2,88(s1)
	lw	a1,80(s1)
	mv	a4,s5
	lla	a0,.LC234
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L1595
.L1632:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,180
	lla	a3,.LANCHOR0+904
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC106
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s5,52(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	j	.L1581
.L1625:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	mv	a6,a2
	addi	a4,a4,99
	mv	a5,s1
	lla	a3,.LANCHOR0+904
	lla	a2,.LC0
	lla	a0,.LC227
	call	_printk
	j	.L1582
.L1628:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,113
	lla	a3,.LANCHOR0+904
	lla	a2,.LC0
	lla	a0,.LC230
	call	_printk
	j	.L1587
.L1634:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,536(s2)
	li	a4,4096
	addi	a4,a4,138
	lla	a3,.LANCHOR0+904
	lla	a2,.LC0
	lla	a0,.LC121
	call	_printk
	lw	s5,52(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	li	s4,-1
	j	.L1581
	.size	vcsSetFrameRegBufSize, .-vcsSetFrameRegBufSize
	.align	1
	.globl	vcsSetFbm
	.type	vcsSetFbm, @function
vcsSetFbm:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s2)
	li	s1,2
	mv	a5,a0
	mv	a6,a1
	bleu	a4,s1,.L1636
	beq	a0,zero,.L1637
	beq	a1,zero,.L1637
	sw	a1,608(a5)
.L1638:
	li	a0,0
.L1635:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L1636:
	sw	s3,28(sp)
	sw	a0,-36(s0)
	sw	a1,-40(s0)
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,189
	lla	a3,.LANCHOR0+928
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC94
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,-36(s0)
	lw	a4,0(s2)
	lw	a6,-40(s0)
	bne	a5,zero,.L1654
.L1653:
	lw	s3,28(sp)
.L1637:
	li	a3,6
	bleu	a4,a3,.L1655
	li	a0,-1
	j	.L1635
.L1655:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,192
	lla	a3,.LANCHOR0+928
	lla	a2,.LC0
	lla	a0,.LC214
	call	_printk
	li	a0,-1
	j	.L1635
.L1654:
	beq	a6,zero,.L1653
	sw	a6,608(a5)
	bleu	a4,s1,.L1641
	lw	s3,28(sp)
	j	.L1638
.L1641:
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,197
	lla	a3,.LANCHOR0+928
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC106
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s3,28(sp)
	j	.L1638
	.size	vcsSetFbm, .-vcsSetFbm
	.align	1
	.globl	vcsNotifyReadyToEncode
	.type	vcsNotifyReadyToEncode, @function
vcsNotifyReadyToEncode:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lw	a3,pVcsGloblaCxt
	li	a4,4
	addi	a1,s0,-40
	lw	a0,868(a3)
	lw	a3, 736(tp)
	sw	a3, -20(s0)
	li	a3, 0
	sw	a4,-40(s0)
	sw	zero,-36(s0)
	sw	zero,-32(s0)
	sw	zero,-28(s0)
	sw	zero,-24(s0)
	call	CdcMessageQueuePostMessage
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1659
	lw	ra,44(sp)
	lw	s0,40(sp)
	li	a0,0
	addi	sp,sp,48
	jr	ra
.L1659:
	call	__stack_chk_fail
	.size	vcsNotifyReadyToEncode, .-vcsNotifyReadyToEncode
	.section	.rodata.str1.4
	.align	2
.LC235:
	.string	"%s: %s <%s:%u>: scheThreadExitFlag = %d\n"
	.align	2
.LC236:
	.string	"%s: %s <%s:%u>: exit schedulerThread ok\n"
	.text
	.align	1
	.globl	vcsDestroy
	.type	vcsDestroy, @function
vcsDestroy:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	addi	s0,sp,80
	mv	s1,a0
	lla	s2,pVcsGloblaCxt
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	lla	a0,.LANCHOR1
	lw	s4,0(s2)
	call	mutex_lock
	li	a2,0
	mv	a0,s1
	li	a1,3
	call	postMessgaeAndWait.isra.0
	lw	a4,0(s2)
	lw	a2,704(s1)
	li	a5,4096
	add	a5,a4,a5
	lw	a3,-1700(a5)
	addi	s3,s4,856
	beq	a2,zero,.L1661
	bne	a3,zero,.L1662
.L1664:
	lw	a5,860(a4)
	lw	a0,864(a4)
	li	a1,1
	lw	a5,144(a5)
	jalr	a5
.L1663:
	lw	a5,596(s1)
	lw	s5,604(s1)
	lw	a3,592(s1)
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s6)
	sw	a5,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	sw	s5,-72(s0)
	sw	a3,-68(s0)
	li	a5,2
	bleu	a4,a5,.L1753
.L1665:
	lw	a5,0(s2)
	bne	s5,zero,.L1666
	sw	s8,40(sp)
	li	s8,4096
	add	a4,a5,s8
	lw	a3,-1776(a4)
	li	a4,1
	beq	a3,a4,.L1754
	lw	s8,40(sp)
.L1666:
	li	a4,4096
	add	a5,a5,a4
	lw	a0,-1960(a5)
	lw	a5,600(s1)
	addi	a1,s0,-72
	sw	a5,-60(s0)
	call	vcuExit
.L1668:
	lw	a0,200(s1)
	beq	a0,zero,.L1670
	call	kfree
	sw	zero,200(s1)
.L1670:
	mv	a1,s3
	addi	a0,s1,148
	sw	zero,204(s1)
	call	PfreeOneIonBuf
	addi	a0,s1,208
	mv	a1,s3
	call	PfreeOneIonBuf
	lw	a0,404(s1)
	beq	a0,zero,.L1671
	call	kfree
	sw	zero,404(s1)
.L1671:
	mv	a1,s3
	addi	a0,s1,352
	sw	zero,408(s1)
	call	PfreeOneIonBuf
	addi	a0,s1,412
	mv	a1,s3
	call	PfreeOneIonBuf
	lw	a0,1140(s1)
	beq	a0,zero,.L1672
	call	vfree
	sw	zero,1140(s1)
.L1672:
	lw	a0,744(s1)
	beq	a0,zero,.L1673
	call	kfree
	sw	zero,744(s1)
.L1673:
	beq	s1,zero,.L1674
	mv	a0,s1
	call	kfree
.L1674:
	lw	a4,0(s2)
	li	a5,4096
	add	a5,a4,a5
	lw	a3,-1888(a5)
	bne	a3,zero,.L1675
	lw	a3,-1932(a5)
	li	a2,1
	beq	a3,a2,.L1755
	li	a5,4096
	add	a5,a4,a5
	lw	a0,-1960(a5)
	beq	a0,zero,.L1677
.L1760:
	call	vcuStop
	lw	a4,0(s2)
.L1677:
	li	a3,4096
	lw	a2,0(s6)
	add	a3,a4,a3
	li	a5,1
	sw	a5,-2004(a3)
	li	a3,3
	bleu	a2,a3,.L1756
.L1678:
	li	a5,4096
	add	a4,a4,a5
	lw	a0,-2008(a4)
	call	kthread_stop
	lw	a4,0(s6)
	li	a5,3
	bleu	a4,a5,.L1757
.L1679:
	lw	a5,0(s2)
	lw	a0,868(a5)
	beq	a0,zero,.L1680
	call	CdcMessageQueueDestroy
	lw	a5,0(s2)
.L1680:
	lw	a0,872(a5)
	beq	a0,zero,.L1681
	call	CdcMessageQueueDestroy
	lw	a5,0(s2)
.L1681:
	li	a4,4096
	add	a4,a5,a4
	lw	a4,-1696(a4)
	beq	a4,zero,.L1682
	lw	a4,860(a5)
	lw	a0,864(a5)
	li	a1,0
	lw	a5,148(a4)
	jalr	a5
.L1682:
	lw	a5,860(s4)
	beq	a5,zero,.L1683
	lw	a5,4(a5)
	lw	a0,864(s4)
	jalr	a5
.L1683:
	lw	a5,0(s2)
	li	a4,4096
	add	a4,a5,a4
	lw	a0,-1960(a4)
	beq	a0,zero,.L1684
	call	vcuDestroy
	lw	a5,0(s2)
.L1684:
	li	s1,28
	li	s5,860
	j	.L1686
.L1758:
	lw	a5,0(s2)
.L1686:
	add	a0,a5,s1
	mv	a1,s3
	addi	s1,s1,104
	call	PfreeOneIonBuf
	bne	s1,s5,.L1758
	lw	a5,856(s4)
	beq	a5,zero,.L1687
	lw	a5,8(a5)
	jalr	a5
.L1687:
	lw	a5,0(s2)
	li	s1,4096
	add	a4,a5,s1
	lw	a0,-1856(a4)
	beq	a0,zero,.L1688
	call	vfree
	lw	a5,0(s2)
	add	s1,a5,s1
	sw	zero,-1856(s1)
.L1688:
	li	s1,4096
	add	a4,a5,s1
	lw	a0,-1852(a4)
	beq	a0,zero,.L1689
	call	vfree
	lw	a5,0(s2)
	add	s1,a5,s1
	sw	zero,-1852(s1)
.L1689:
	li	s1,4096
	add	a4,a5,s1
	lw	a0,-1692(a4)
	beq	a0,zero,.L1690
	call	kfree
	lw	a5,0(s2)
	add	s1,a5,s1
	sw	zero,-1692(s1)
.L1690:
	beq	a5,zero,.L1691
	mv	a0,a5
	call	kfree
.L1691:
	sw	zero,pVcsGloblaCxt,a5
.L1675:
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1759
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	li	a0,0
	addi	sp,sp,80
	jr	ra
.L1662:
	addi	a3,a3,-1
	sw	a3,-1700(a5)
.L1661:
	bne	a3,zero,.L1663
	j	.L1664
.L1754:
	lw	a4,1036(a5)
	bne	a4,zero,.L1752
	sw	s7,44(sp)
	li	s7,4
.L1667:
	addi	a4,s5,288
	slli	a4,a4,3
	add	a4,a5,a4
	add	a5,a5,s8
	lw	a4,20(a4)
	lw	a0,-1960(a5)
	addi	a1,s0,-72
	addi	s5,s5,1
	sw	a4,-60(s0)
	call	vcuExit
	beq	s5,s7,.L1751
	lw	a5,0(s2)
	j	.L1667
.L1751:
	lw	s7,44(sp)
.L1752:
	lw	s8,40(sp)
	j	.L1668
.L1755:
	lw	a0,-1984(a5)
	sw	a3,-1980(a5)
	call	kthread_stop
	lw	a4,0(s2)
	li	a5,4096
	add	a5,a4,a5
	lw	a0,-1960(a5)
	bne	a0,zero,.L1760
	j	.L1677
.L1759:
	sw	s7,44(sp)
	sw	s8,40(sp)
	call	__stack_chk_fail
.L1753:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,242
	lla	a3,.LANCHOR0+940
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a5,0(s2)
	lw	a1,604(s1)
	lla	a0,.LC196
	lw	a2,1036(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s5,604(s1)
	j	.L1665
.L1757:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,309
	lla	a3,.LANCHOR0+940
	lla	a2,.LC0
	lla	a0,.LC236
	call	_printk
	j	.L1679
.L1756:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	addi	a4,a4,306
	lla	a3,.LANCHOR0+940
	lla	a2,.LC0
	lla	a0,.LC235
	call	_printk
	lw	a4,0(s2)
	j	.L1678
	.size	vcsDestroy, .-vcsDestroy
	.align	1
	.globl	vcsGetCsiOnlineInfo
	.type	vcsGetCsiOnlineInfo, @function
vcsGetCsiOnlineInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,1160(a0)
	li	a4,1
	bne	a5,a4,.L1762
	sw	a5,28(a1)
	sw	zero,1160(a0)
.L1762:
	lw	a5,pVcsGloblaCxt
	li	a4,4096
	add	a5,a5,a4
	lw	a0,-1960(a5)
	call	vcuGetCsiOnlineInfo
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	vcsGetCsiOnlineInfo, .-vcsGetCsiOnlineInfo
	.align	1
	.globl	vcsDebug_SetupDumpRegInfo
	.type	vcsDebug_SetupDumpRegInfo, @function
vcsDebug_SetupDumpRegInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a2,a1
	li	a1,1
	call	postMessgaeAndWait.isra.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	vcsDebug_SetupDumpRegInfo, .-vcsDebug_SetupDumpRegInfo
	.section	.rodata.str1.4
	.align	2
.LC237:
	.string	"%s: %s <%s:%u>: \033[40;31minvalid param: %p, %p\033[0m\n"
	.text
	.align	1
	.globl	vcsDebug_GetRegInfoData
	.type	vcsDebug_GetRegInfoData, @function
vcsDebug_GetRegInfoData:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a5,a0
	mv	a2,a1
	beq	a0,zero,.L1767
	beq	a1,zero,.L1767
	li	a1,2
	call	postMessgaeAndWait.isra.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
.L1767:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L1775
	li	a0,1
.L1776:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L1775:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	mv	a6,a2
	addi	a4,a4,390
	lla	a3,.LANCHOR0+952
	lla	a2,.LC0
	lla	a0,.LC237
	call	_printk
	li	a0,1
	j	.L1776
	.size	vcsDebug_GetRegInfoData, .-vcsDebug_GetRegInfoData
	.globl	VcsMutex
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	VcsMutex, @object
	.size	VcsMutex, 20
VcsMutex:
	.word	0
	.word	0
	.zero	4
	.word	VcsMutex+12
	.word	VcsMutex+12
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.26, @object
	.size	__FUNCTION__.26, 22
__FUNCTION__.26:
	.string	"chooseNewestRegConf_1"
	.zero	2
	.type	__FUNCTION__.27, @object
	.size	__FUNCTION__.27, 20
__FUNCTION__.27:
	.string	"chooseNewestRegConf"
	.type	__FUNCTION__.29, @object
	.size	__FUNCTION__.29, 22
__FUNCTION__.29:
	.string	"offlineGroupNum_check"
	.zero	2
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 21
__FUNCTION__.24:
	.string	"print_before_enc_reg"
	.zero	3
	.type	__FUNCTION__.35, @object
	.size	__FUNCTION__.35, 13
__FUNCTION__.35:
	.string	"showRegInDdr"
	.zero	3
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 19
__FUNCTION__.10:
	.string	"postMessgaeAndWait"
	.zero	1
	.type	__FUNCTION__.39, @object
	.size	__FUNCTION__.39, 28
__FUNCTION__.39:
	.string	"postMsgPauseSchedulerThread"
	.type	__FUNCTION__.25, @object
	.size	__FUNCTION__.25, 12
__FUNCTION__.25:
	.string	"dumpRegInfo"
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 24
__FUNCTION__.23:
	.string	"offlineGroupNum_reqeust"
	.type	__FUNCTION__.42, @object
	.size	__FUNCTION__.42, 19
__FUNCTION__.42:
	.string	"processFinishGroup"
	.zero	1
	.type	__FUNCTION__.41, @object
	.size	__FUNCTION__.41, 13
__FUNCTION__.41:
	.string	"resetRegConf"
	.zero	3
	.type	__FUNCTION__.40, @object
	.size	__FUNCTION__.40, 23
__FUNCTION__.40:
	.string	"offlineGroupNum_return"
	.zero	1
	.type	__FUNCTION__.44, @object
	.size	__FUNCTION__.44, 10
__FUNCTION__.44:
	.string	"doResetVe"
	.zero	2
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 19
__FUNCTION__.21:
	.string	"invalid_reg_config"
	.zero	1
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 25
__FUNCTION__.18:
	.string	"updateRegConfToVcuOnline"
	.zero	3
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 20
__FUNCTION__.17:
	.string	"checkRegConfIsRight"
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 26
__FUNCTION__.22:
	.string	"updateRegConfToVcuOffline"
	.zero	2
	.type	__FUNCTION__.38, @object
	.size	__FUNCTION__.38, 17
__FUNCTION__.38:
	.string	"post_all_wait_ch"
	.zero	3
	.type	__FUNCTION__.37, @object
	.size	__FUNCTION__.37, 28
__FUNCTION__.37:
	.string	"waitInerruptAndProcessGroup"
	.type	__FUNCTION__.36, @object
	.size	__FUNCTION__.36, 25
__FUNCTION__.36:
	.string	"processFinishGroupNormal"
	.zero	3
	.type	__FUNCTION__.34, @object
	.size	__FUNCTION__.34, 11
__FUNCTION__.34:
	.string	"trace_show"
	.zero	1
	.type	__FUNCTION__.28, @object
	.size	__FUNCTION__.28, 22
__FUNCTION__.28:
	.string	"doOfflineEncodeSingle"
	.zero	2
	.type	__FUNCTION__.45, @object
	.size	__FUNCTION__.45, 30
__FUNCTION__.45:
	.string	"threadProcess_interruptListen"
	.zero	2
	.type	__FUNCTION__.33, @object
	.size	__FUNCTION__.33, 24
__FUNCTION__.33:
	.string	"threadProcess_scheduler"
	.type	__FUNCTION__.32, @object
	.size	__FUNCTION__.32, 17
__FUNCTION__.32:
	.string	"setupDumpRegInfo"
	.zero	3
	.type	__FUNCTION__.31, @object
	.size	__FUNCTION__.31, 15
__FUNCTION__.31:
	.string	"getRegInfoData"
	.zero	1
	.type	__FUNCTION__.30, @object
	.size	__FUNCTION__.30, 16
__FUNCTION__.30:
	.string	"doOfflineEncode"
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 15
__FUNCTION__.20:
	.string	"doOnlineEncode"
	.zero	1
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 21
__FUNCTION__.19:
	.string	"doOnlineEncodeSingle"
	.zero	3
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 16
__FUNCTION__.16:
	.string	"doDecoderSingle"
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 26
__FUNCTION__.15:
	.string	"vcs_wait_reg_config_ready"
	.zero	2
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 26
__FUNCTION__.14:
	.string	"vcsCheckIsReadyToDoEncode"
	.zero	2
	.type	__FUNCTION__.47, @object
	.size	__FUNCTION__.47, 20
__FUNCTION__.47:
	.string	"selectDstRegConfIdx"
	.type	__FUNCTION__.46, @object
	.size	__FUNCTION__.46, 10
__FUNCTION__.46:
	.string	"vcsCreate"
	.zero	2
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 11
__FUNCTION__.13:
	.string	"trace_init"
	.zero	1
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 21
__FUNCTION__.12:
	.string	"offlineGroupNum_init"
	.zero	3
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 9
__FUNCTION__.11:
	.string	"vcsStart"
	.zero	3
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 21
__FUNCTION__.9:
	.string	"postMsgListenDoReset"
	.zero	3
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 19
__FUNCTION__.8:
	.string	"vcsUpdateRegConfRT"
	.zero	1
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 17
__FUNCTION__.7:
	.string	"vcsUpdateRegConf"
	.zero	3
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 24
__FUNCTION__.6:
	.string	"vcsUpdateRegConfAndWait"
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 18
__FUNCTION__.5:
	.string	"vcsSetCallbackEnc"
	.zero	2
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 21
__FUNCTION__.4:
	.string	"vcsSetCallbackSubEnc"
	.zero	3
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 22
__FUNCTION__.3:
	.string	"vcsSetFrameRegBufSize"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 10
__FUNCTION__.2:
	.string	"vcsSetFbm"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 11
__FUNCTION__.1:
	.string	"vcsDestroy"
	.zero	1
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 24
__FUNCTION__.0:
	.string	"vcsDebug_GetRegInfoData"
	.section	.sbss,"aw",@nobits
	.align	2
	.type	pVcsGloblaCxt, @object
	.size	pVcsGloblaCxt, 4
pVcsGloblaCxt:
	.zero	4
	.globl	__divdi3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
