	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: startTime is 0\n"
	.text
	.align	1
	.type	compute_stat_time, @function
compute_stat_time:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a4,32(a0)
	lw	a5,36(a0)
	lw	a2,152(a0)
	mv	s1,a0
	or	a3,a4,a5
	beq	a2,zero,.L2
	beq	a3,zero,.L3
.L5:
	sw	s3,12(sp)
	sw	s2,16(sp)
	lw	a3,40(s1)
	lw	s2,44(s1)
	lw	a0,56(s1)
	sub	s3,a3,a4
	lw	a1,60(s1)
	sgtu	a3,s3,a3
	sub	s2,s2,a5
	sub	s2,s2,a3
	add	a0,s3,a0
	add	a5,s2,a1
	sltu	a1,a0,s3
	add	a1,a1,a5
	sw	s3,48(s1)
	sw	s2,52(s1)
	sw	a0,56(s1)
	sw	a1,60(s1)
	srai	a3,a2,31
	call	__divdi3
	lw	a5,68(s1)
	sw	a0,80(s1)
	sw	a1,84(s1)
	blt	a5,s2,.L21
	beq	a5,s2,.L42
.L9:
	lw	a4,72(s1)
	lw	a5,76(s1)
	or	a3,a4,a5
	beq	a3,zero,.L11
	ble	a5,s2,.L43
.L11:
	sw	s3,72(s1)
	sw	s2,76(s1)
.L13:
	lw	a5,136(s1)
	lw	a4,140(s1)
	or	a3,a5,a4
	beq	a3,zero,.L40
	bgt	a4,s2,.L40
	bne	a4,s2,.L22
	bgtu	a5,s3,.L40
.L22:
	lw	a3,96(s1)
	lw	a7,144(s1)
	lw	a0,100(s1)
	lw	a6,148(s1)
	addi	a1,a3,1
	sltu	a3,a1,a3
	add	a2,a5,a7
	add	a3,a3,a0
	sltu	a5,a2,a5
	add	a4,a4,a6
	sw	a3,100(s1)
	sw	a1,96(s1)
	addi	a3,s1,104
	add	a5,a5,a4
	addi	s1,s1,136
.L20:
	add	a4,a2,a7
	sltu	a0,a4,a2
	add	a1,a5,a6
	bgt	a5,s2,.L18
	bne	a5,s2,.L23
	bgtu	a2,s3,.L18
.L23:
	lw	a5,0(a3)
	lw	t1,4(a3)
	addi	a2,a5,1
	sltu	a5,a2,a5
	add	a5,a5,t1
	sw	a2,0(a3)
	sw	a5,4(a3)
.L18:
	addi	a3,a3,8
	mv	a2,a4
	add	a5,a0,a1
	bne	a3,s1,.L20
.L40:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L2:
	beq	a3,zero,.L3
	lw	a2,88(a0)
	bne	a2,zero,.L5
.L3:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L44
.L1:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L42:
	lw	a5,64(s1)
	bgeu	a5,s3,.L9
.L21:
	li	a5,1
	sw	s3,64(s1)
	sw	s2,68(s1)
	sw	a5,184(s1)
	j	.L9
.L43:
	bne	a5,s2,.L13
	bleu	a4,s3,.L13
	j	.L11
.L44:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,239
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	j	.L1
	.size	compute_stat_time, .-compute_stat_time
	.section	.rodata.str1.4
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: %s: cost_time %lld, avrTime = %lld, avr_fps %lld.%lld, maxTime = %lld, min_time = %lld, cnt = %d, peroidCnt = %d\n"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC4:
	.string	"%s: bigCnt[%lld] = %lld, bigCnt[%lld] = %lld, bigCnt[%lld] = %lld, bigCnt[%lld] = %lld, bigCnt[%lld] = %lld"
	.align	2
.LC5:
	.string	"\n"
	.text
	.align	1
	.type	print_stat_info, @function
print_stat_info:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	s4,88(sp)
	sw	ra,108(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	addi	s0,sp,112
	lw	s5,152(a0)
	mv	s1,a0
	mv	s4,a1
	bne	s5,zero,.L46
	lw	s5,88(a0)
.L46:
	lw	s2,80(s1)
	lw	s3,84(s1)
	or	a5,s2,s3
	beq	a5,zero,.L54
	li	a0,999424
	mv	a2,s2
	mv	a3,s3
	addi	a0,a0,576
	li	a1,0
	call	__divdi3
	addi	a4,s2,999
	sltu	a5,a4,s2
	add	a5,a5,s3
	mv	s7,a0
	mv	s6,a1
	beq	a5,zero,.L70
.L56:
	li	a2,1000
	li	a3,0
	mv	a0,s2
	mv	a1,s3
	call	__divdi3
	mv	a3,a1
	mv	a2,a0
	li	a1,0
	li	a0,1000
	call	__moddi3
	rem	a3,s5,s4
	mv	a4,a0
	mv	a5,a1
	bne	a3,zero,.L71
.L50:
	sw	s8,72(sp)
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	lw	a2,0(s8)
	li	a3,5
	bleu	a2,a3,.L72
.L52:
	sw	zero,184(s1)
	lw	s8,72(sp)
.L45:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	addi	sp,sp,112
	jr	ra
.L54:
	mv	a4,s2
	mv	a5,s3
	mv	s7,s2
	mv	s6,s3
.L47:
	rem	a3,s5,s4
	beq	a3,zero,.L50
.L71:
	lw	a3,184(s1)
	beq	a3,zero,.L45
	j	.L50
.L70:
	li	a5,1998
	bgtu	a4,a5,.L56
	li	a4,0
	li	a5,0
	j	.L47
.L72:
	sw	s9,68(sp)
	lla	s9,CDC_LOG_LEVEL_NAME
	lw	a2,64(s1)
	lw	a3,68(s1)
	lw	t1,72(s1)
	lw	t2,76(s1)
	lw	a1,20(s9)
	sw	s4,44(sp)
	lw	a6,48(s1)
	lw	a7,52(s1)
	lla	a0,.LC2
	sw	a4,16(sp)
	sw	a5,20(sp)
	sw	a2,24(sp)
	sw	a3,28(sp)
	sw	s5,40(sp)
	sw	s7,8(sp)
	sw	s6,12(sp)
	sw	s2,0(sp)
	sw	s3,4(sp)
	sw	t1,32(sp)
	sw	t2,36(sp)
	mv	a5,s1
	li	a4,282
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lw	s2,144(s1)
	lw	s3,148(s1)
	call	_printk
	lw	a5,136(s1)
	lw	a4,140(s1)
	or	a5,a5,a4
	bne	a5,zero,.L73
.L69:
	lw	s9,68(sp)
	j	.L52
.L73:
	lw	a4,0(s8)
	li	a5,2
	bgtu	a4,a5,.L69
	lw	a1,8(s9)
	li	a4,287
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a2,136(s1)
	lw	a3,140(s1)
	lw	a4,128(s1)
	add	a6,a2,s2
	add	a0,a3,s3
	sltu	a7,a6,a2
	add	a1,a6,s2
	add	a7,a7,a0
	lw	a5,132(s1)
	add	a0,a7,s3
	sltu	t0,a1,a6
	add	s4,a1,s2
	add	t0,t0,a0
	add	t1,t0,s3
	sltu	a0,s4,a1
	lw	t2,124(s1)
	lw	t3,112(s1)
	lw	t4,116(s1)
	add	a0,a0,t1
	add	s2,s4,s2
	lw	t1,120(s1)
	sw	a4,48(sp)
	sw	a5,52(sp)
	lw	t5,104(s1)
	lw	t6,108(s1)
	sw	a1,8(sp)
	sw	s2,40(sp)
	lw	a4,96(s1)
	lw	a5,100(s1)
	add	s3,a0,s3
	sltu	s2,s2,s4
	add	a1,s2,s3
	sw	t0,12(sp)
	sw	a1,44(sp)
	sw	a0,28(sp)
	sw	t1,32(sp)
	sw	t2,36(sp)
	sw	t3,16(sp)
	sw	t4,20(sp)
	sw	t5,0(sp)
	sw	t6,4(sp)
	mv	a1,s1
	lla	a0,.LC4
	sw	s4,24(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s9,68(sp)
	j	.L52
	.size	print_stat_info, .-print_stat_info
	.align	1
	.globl	ComputeLcm
	.type	ComputeLcm, @function
ComputeLcm:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a1,zero,.L77
	mv	a5,a1
	mv	a3,a0
.L76:
	mv	a4,a5
	remu	a5,a3,a5
	mv	a3,a4
	bne	a5,zero,.L76
	mul	a0,a0,a1
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	divu	a0,a0,a4
	jr	ra
.L77:
	mv	a4,a0
	mul	a0,a0,a1
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	divu	a0,a0,a4
	jr	ra
	.size	ComputeLcm, .-ComputeLcm
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"lbcmode:%u bReduceBuf:%d nWidht:%d nHeight:%d encodeType:%d\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: lbc mode is %s, please recommended to change it to LBC1.5x\n"
	.align	2
.LC8:
	.string	"in: w&h = %d,%d, lbcMode = %d"
	.align	2
.LC9:
	.string	"out: frame_data_bits = %d, seg_data_bits = %d, segline_data_bits = %d, is_lossy = %d, seg_rc_en = %d"
	.align	2
.LC10:
	.string	"out: frame_info_bits = %d segline_info_bits = %d, seg_num_in_frm_hgt = %d"
	.text
	.align	1
	.globl	ComputeLbcParameter
	.type	ComputeLbcParameter, @function
ComputeLbcParameter:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	ra,44(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	addi	s0,sp,48
	lw	a5,12(a0)
	lw	a4,8(a0)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	addi	a5,a5,15
	lw	a3,0(s2)
	andi	a5,a5,-16
	addi	a4,a4,31
	addi	s4,a5,11
	andi	s6,a4,-32
	li	a5,2
	mv	s1,a0
	mv	s3,a1
	srli	s5,s4,3
	mv	s7,s6
	bleu	a3,a5,.L111
.L81:
	lw	a2,4(s1)
	li	a5,17
	bgtu	a2,a5,.L82
	lla	a4,.L84
	slli	a5,a2,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L84:
	.word	.L101-.L84
	.word	.L105-.L84
	.word	.L99-.L84
	.word	.L98-.L84
	.word	.L97-.L84
	.word	.L96-.L84
	.word	.L95-.L84
	.word	.L94-.L84
	.word	.L93-.L84
	.word	.L92-.L84
	.word	.L91-.L84
	.word	.L90-.L84
	.word	.L89-.L84
	.word	.L88-.L84
	.word	.L106-.L84
	.word	.L86-.L84
	.word	.L85-.L84
	.word	.L83-.L84
	.text
.L106:
	li	s8,1464
	li	s9,488
.L87:
	lw	a5,12(s1)
	beq	a5,zero,.L102
	lw	a4,0(s2)
	li	a5,5
	bleu	a4,a5,.L112
.L102:
	li	a2,1
.L100:
	lw	a5,32(s1)
	sw	a2,28(s3)
	mul	a1,s6,s9
	addi	a6,a5,-1
	neg	a3,a5
	addi	a4,s7,255
	andi	a4,a4,-256
	sw	a4,24(s3)
	li	a0,1
	sw	zero,8(s3)
	sw	zero,12(s3)
	sw	a0,32(s3)
	remu	a2,s8,a5
	slli	a5,a1,1
	add	a5,a5,a1
	slli	a5,a5,6
	srli	a5,a5,11
	add	a5,a5,a6
	and	a5,a3,a5
	sw	a5,20(s3)
	li	s7,2
	mul	a4,s5,a4
	sub	s8,s8,a2
	sw	s8,16(s3)
	mul	a5,s5,a5
	sw	a4,0(s3)
	lw	a4,0(s2)
	sw	a5,4(s3)
	bleu	a4,s7,.L113
.L101:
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
.L105:
	li	s8,4096
	addi	s8,s8,-2047
	li	s9,683
	j	.L100
.L96:
	li	s8,4096
	addi	s8,s8,-1024
	li	s9,1024
	li	a2,1
	j	.L100
.L83:
	li	s8,1281
	li	s9,427
	j	.L87
.L97:
	li	s8,4096
	addi	s8,s8,-1024
	li	s9,1024
	li	a2,0
	j	.L100
.L86:
	li	s8,1395
	li	s9,465
	j	.L87
.L85:
	li	s8,1335
	li	s9,445
	j	.L87
.L99:
	li	s8,1536
	li	s9,512
	li	a2,1
	j	.L100
.L98:
	li	s8,1230
	li	s9,410
	j	.L87
.L93:
	li	s8,4096
	addi	s8,s8,-1732
	li	s9,788
	li	a2,1
	j	.L100
.L92:
	li	s8,4096
	addi	s8,s8,-1900
	li	s9,732
	li	a2,1
	j	.L100
.L91:
	li	s8,1920
	li	s9,640
	li	a2,1
	j	.L100
.L90:
	li	s8,1809
	li	s9,603
	li	a2,1
	j	.L100
.L95:
	li	s8,4096
	addi	s8,s8,-1303
	li	s9,931
	li	a2,1
	j	.L100
.L94:
	li	s8,4096
	addi	s8,s8,-1534
	li	s9,854
	li	a2,1
	j	.L100
.L89:
	li	s8,1707
	li	s9,569
	li	a2,1
	j	.L100
.L88:
	li	s8,1617
	li	s9,539
	li	a2,1
	j	.L100
.L82:
	li	s8,4096
	addi	s8,s8,-2047
	li	s9,683
	j	.L87
.L113:
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,8(s8)
	li	a4,161
	lla	a3,.LANCHOR0+36
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a3,4(s1)
	andi	a2,s4,-8
	mv	a1,s6
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s7,.L101
	lw	a1,8(s8)
	li	a4,163
	lla	a3,.LANCHOR0+36
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a5,32(s3)
	lw	a4,28(s3)
	lw	a3,20(s3)
	lw	a2,16(s3)
	lw	a1,4(s3)
	lla	a0,.LC9
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s7,.L101
	lw	a1,8(s8)
	li	a4,165
	lla	a3,.LANCHOR0+36
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a2,24(s3)
	lw	a1,0(s3)
	mv	a3,s5
	lla	a0,.LC10
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L101
.L112:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	slli	a2,a2,3
	lla	a5,.LANCHOR1
	add	a5,a5,a2
	li	a4,130
	lla	a3,.LANCHOR0+36
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	j	.L102
.L111:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	mv	s8,a2
	li	a4,88
	lla	a3,.LANCHOR0+36
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a5,0(s1)
	lw	a4,12(s1)
	lw	a3,8(s1)
	lw	a1,4(s1)
	mv	a2,s8
	lla	a0,.LC6
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L81
	.size	ComputeLbcParameter, .-ComputeLbcParameter
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: \033[40;31mparam error\033[0m\n"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: \033[40;31mmalloc failed, size = %d\033[0m\n"
	.text
	.align	1
	.globl	procInfo_initMem
	.type	procInfo_initMem, @function
procInfo_initMem:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L128
	sw	s1,4(sp)
	lw	a5,0(a0)
	mv	s1,a0
	beq	a5,zero,.L118
.L123:
	lw	s1,4(sp)
	li	a0,0
.L114:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L118:
	sw	s2,0(sp)
	lla	s2,kmalloc_caches
	li	a2,4096
	lw	a0,44(s2)
	mv	a1,a2
	addi	a1,a1,-576
	addi	a2,a2,-2048
	call	kmalloc_trace
	sw	a0,0(s1)
	beq	a0,zero,.L129
	li	a2,4096
	addi	a2,a2,-2048
	li	a1,0
	call	memset
	li	a2,4096
	lw	a0,48(s2)
	mv	a1,a2
	addi	a1,a1,-576
	addi	a2,a2,-1024
	call	kmalloc_trace
	sw	a0,8(s1)
	beq	a0,zero,.L130
	li	a2,4096
	addi	a2,a2,-1024
	li	a1,0
	call	memset
	lw	s2,0(sp)
	j	.L123
.L128:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L131
	li	a0,-1
	j	.L114
.L130:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L132
.L126:
	lw	s1,4(sp)
	lw	s2,0(sp)
	li	a0,-1
	j	.L114
.L129:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L126
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a5,4096
	addi	a5,a5,-2048
	li	a4,185
.L127:
	lla	a3,.LANCHOR0+56
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	s1,4(sp)
	lw	s2,0(sp)
	li	a0,-1
	j	.L114
.L131:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,176
	lla	a3,.LANCHOR0+56
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	li	a0,-1
	j	.L114
.L132:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a5,4096
	addi	a5,a5,-1024
	li	a4,192
	j	.L127
	.size	procInfo_initMem, .-procInfo_initMem
	.align	1
	.globl	procInfo_DestroyMem
	.type	procInfo_DestroyMem, @function
procInfo_DestroyMem:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L147
	sw	s1,4(sp)
	mv	s1,a0
	lw	a0,0(a0)
	beq	a0,zero,.L137
	call	kfree
	sw	zero,0(s1)
.L137:
	lw	a0,8(s1)
	beq	a0,zero,.L146
	call	kfree
	sw	zero,8(s1)
	lw	s1,4(sp)
.L133:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L146:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L147:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L133
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,204
	lla	a3,.LANCHOR0+76
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	j	.L133
	.size	procInfo_DestroyMem, .-procInfo_DestroyMem
	.align	1
	.globl	create_and_set_time
	.type	create_and_set_time, @function
create_and_set_time:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s5,a1
	mv	s4,a2
	mv	s3,a3
	mv	s2,a4
	mv	s1,a0
	beq	a5,zero,.L149
	mv	a1,a5
	li	a2,31
	call	strncpy
.L149:
	sw	s5,136(s1)
	sw	s4,140(s1)
	sw	s3,144(s1)
	sw	s2,148(s1)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sw	a0,32(s1)
	sw	a1,36(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
	.size	create_and_set_time, .-create_and_set_time
	.align	1
	.globl	set_end_time_and_print
	.type	set_end_time_and_print, @function
set_end_time_and_print:
	lw	a5,32(a0)
	lw	a4,36(a0)
	or	a5,a5,a4
	bne	a5,zero,.L164
	ret
.L164:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	lw	a5,88(a0)
	lw	a3,92(a0)
	mv	s1,a0
	addi	a4,a5,1
	sltu	a5,a4,a5
	add	a5,a5,a3
	sw	a4,88(a0)
	sw	a5,92(a0)
	mv	s2,a1
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sw	a0,40(s1)
	sw	a1,44(s1)
	mv	a0,s1
	call	compute_stat_time
	mv	a1,s2
	mv	a0,s1
	call	print_stat_info
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	set_end_time_and_print, .-set_end_time_and_print
	.align	1
	.globl	stat_time_interval
	.type	stat_time_interval, @function
stat_time_interval:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a7,32(a0)
	lw	t1,36(a0)
	mv	s1,a0
	or	a7,a7,t1
	beq	a7,zero,.L166
	sw	s6,0(sp)
	mv	s6,a5
	lw	a5,88(a0)
	lw	a3,92(a0)
	addi	a4,a5,1
	sltu	a5,a4,a5
	add	a5,a5,a3
	sw	a4,88(a0)
	sw	a5,92(a0)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sw	a0,40(s1)
	sw	a1,44(s1)
	mv	a0,s1
	call	compute_stat_time
	mv	a1,s6
	mv	a0,s1
	call	print_stat_info
	lw	s6,0(sp)
.L168:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sw	a0,32(s1)
	sw	a1,36(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L166:
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	mv	s4,a2
	mv	s5,a1
	mv	s3,a3
	mv	s2,a4
	beq	a6,zero,.L169
	mv	a1,a6
	li	a2,31
	call	strncpy
.L169:
	sw	s5,136(s1)
	sw	s4,140(s1)
	sw	s3,144(s1)
	sw	s2,148(s1)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	j	.L168
	.size	stat_time_interval, .-stat_time_interval
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	rec_lbc_mode.4, @object
	.size	rec_lbc_mode.4, 144
rec_lbc_mode.4:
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
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 18
__FUNCTION__.1:
	.string	"compute_stat_time"
	.zero	2
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 16
__FUNCTION__.0:
	.string	"print_stat_info"
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 20
__FUNCTION__.5:
	.string	"ComputeLbcParameter"
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 17
__FUNCTION__.3:
	.string	"procInfo_initMem"
	.zero	3
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 20
__FUNCTION__.2:
	.string	"procInfo_DestroyMem"
	.globl	__moddi3
	.globl	__divdi3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
