	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	enqueue, @function
enqueue:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a5,0(a0)
	bne	a5,zero,.L2
	sw	a1,0(a0)
	.align	1
.L7:
	lw	s0,12(sp)
	sw	zero,132(a1)
	addi	sp,sp,16
	jr	ra
	.align	1
.L2:
	mv	a4,a5
	lw	a5,132(a5)
	bne	a5,zero,.L2
	sw	a1,132(a4)
	j	.L7
	.size	enqueue, .-enqueue
	.align	1
	.type	CheckRegConfIsReady, @function
CheckRegConfIsReady:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a5,0(a0)
	bne	a5,zero,.L9
	lw	a5,192(a0)
	beqc	a5,1,.L12
	lw	a0,328(a0)
	addi	a0,a0,-1
	snez	a0,a0
	.align	1
.L14:
	neg	a0,a0
	.align	1
.L8:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L9:
	lw	a4,100(a0)
	li	a5,-1
	bne	a4,a5,.L12
	lw	a0,236(a0)
	addi	a0,a0,1
	seqz	a0,a0
	j	.L14
	.align	1
.L12:
	li	a0,0
	j	.L8
	.size	CheckRegConfIsReady, .-CheckRegConfIsReady
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"vcs_tag"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31margs invalid\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31mcurrent input phyAddressY = %x\033[0m\n"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: phyAddressOverlayHeader is 0!\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: phyAddressOverlayData is 0!\n"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: phyAddressOverlayInvertFlag is 0!\n"
	.text
	.align	1
	.type	updateOnlineRegConf, @function
updateOnlineRegConf:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	ra,76(sp)
	addi	s0,sp,80
	sw	s1,68(sp)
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
	beq	a1,zero,.L16
	mv	s3,a2
	bne	a2,zero,.L17
	.align	1
.L16:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bleu	a4,a5,.L18
	.align	1
.L42:
	li	a0,-1
	.align	1
.L15:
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
	.align	1
.L18:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	li	a4,470
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	j	.L42
	.align	1
.L17:
	lw	a3,96(a0)
	li	s2,1103163392
	lui	s4,%hi(CDC_LOG_LEVEL_NAME)
	lw	s1,56(a0)
	mv	s11,a1
	li	s5,0
	addi	s9,s2,-1416
	lui	s8,%hi(CDC_GLOBAL_LOG_LEVEL)
	lui	s6,%hi(.LANCHOR0)
	addi	s4,s4,%lo(CDC_LOG_LEVEL_NAME)
	lui	s7,%hi(.LC0)
	lui	s10,%hi(.LC5)
	sw	a3,-68(s0)
	.align	1
.L20:
	lw	a2,-68(s0)
	bltu	s5,a2,.L35
	li	a0,0
	j	.L15
	.align	1
.L35:
	lw	a5,0(s1)
	bne	a5,s9,.L21
	lw	a5,552(s11)
	sw	a5,4(s1)
	bne	a5,zero,.L23
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L42
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a5,0
	li	a4,484
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	j	.L42
	.align	1
.L21:
	addi	a4,s2,-1412
	bne	a5,a4,.L25
	lw	a5,556(s11)
	.align	1
.L40:
	sw	a5,4(s1)
	.align	1
.L23:
	addi	s5,s5,2
	addi	s1,s1,8
	j	.L20
	.align	1
.L25:
	addi	a4,s2,-1408
	bne	a5,a4,.L26
	lw	a5,560(s11)
	j	.L40
	.align	1
.L26:
	addi	a4,s2,-1528
	bne	a5,a4,.L27
	lw	a5,88(s11)
	j	.L40
	.align	1
.L27:
	addi	a4,s2,-1476
	bne	a5,a4,.L28
	lw	a5,64(s11)
	j	.L40
	.align	1
.L28:
	addi	a4,s2,-1468
	bne	a5,a4,.L29
	lbu	a5,152(s3)
	bnec	a5,1,.L23
	lw	a5,168(s3)
	bne	a5,zero,.L40
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	a5,5
	bgtu	a4,a5,.L23
	lui	a0,%hi(.LC3)
	lw	a1,20(s4)
	li	a4,505
	addi	a3,s6,%lo(.LANCHOR0)
	addi	a2,s7,%lo(.LC0)
	addi	a0,a0,%lo(.LC3)
	.align	1
.L41:
	call	printk
	j	.L23
	.align	1
.L29:
	addi	a4,s2,-1464
	bne	a5,a4,.L32
	lbu	a5,152(s3)
	bnec	a5,1,.L23
	lw	a5,172(s3)
	bne	a5,zero,.L40
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	a5,5
	bgtu	a4,a5,.L23
	lui	a0,%hi(.LC4)
	lw	a1,20(s4)
	li	a4,511
	addi	a3,s6,%lo(.LANCHOR0)
	addi	a2,s7,%lo(.LC0)
	addi	a0,a0,%lo(.LC4)
	j	.L41
	.align	1
.L32:
	addi	a4,s2,-1452
	bne	a5,a4,.L23
	lbu	a5,152(s3)
	bnec	a5,1,.L23
	lw	a5,220(s3)
	bne	a5,zero,.L40
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	a5,5
	bgtu	a4,a5,.L23
	lw	a1,20(s4)
	li	a4,517
	addi	a3,s6,%lo(.LANCHOR0)
	addi	a2,s7,%lo(.LC0)
	addi	a0,s10,%lo(.LC5)
	j	.L41
	.size	updateOnlineRegConf, .-updateOnlineRegConf
	.globl	__divdi3
	.align	1
	.type	getNowUs, @function
getNowUs:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	addi	s0,sp,16
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	getNowUs, .-getNowUs
	.align	1
	.type	get_order, @function
get_order:
	addi	sp,sp,-16
	addi	a0,a0,-1
	sw	s0,12(sp)
	addi	s0,sp,16
	srli	a5,a0,12
	li	a0,0
	beq	a5,zero,.L45
	li	a4,-65536
	and	a4,a5,a4
	bne	a4,zero,.L52
	slli	a5,a5,16
	li	a4,-16777216
	and	a4,a5,a4
	li	a0,16
	bne	a4,zero,.L48
	.align	1
.L47:
	slli	a5,a5,8
	addi	a0,a0,-8
	.align	1
.L48:
	li	a4,-268435456
	and	a4,a5,a4
	bne	a4,zero,.L49
	slli	a5,a5,4
	addi	a0,a0,-4
	.align	1
.L49:
	li	a4,-1073741824
	and	a4,a5,a4
	bne	a4,zero,.L50
	slli	a5,a5,2
	addi	a0,a0,-2
	.align	1
.L50:
	blt	a5,zero,.L45
	addi	a0,a0,-1
	.align	1
.L45:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L52:
	li	a0,32
	j	.L47
	.size	get_order, .-get_order
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: had no valid reg-conf\n"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC8:
	.string	"had no valid reg conf"
	.align	2
.LC9:
	.string	"\n"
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
	lw	s2,0(a0)
	addi	s3,a0,340
	mv	s1,a0
	mv	a0,s3
	bne	s2,zero,.L56
	call	mutex_lock
	lw	a5,192(s1)
	beqc	a5,1,.L57
	lw	s2,328(s1)
	beqc	s2,1,.L57
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	li	s2,0
	bgtu	a4,a5,.L62
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+20)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC6)
	lw	a1,12(a5)
	li	a4,807
	addi	a3,a3,%lo(.LANCHOR0+20)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC6)
	call	printk
	.align	1
.L62:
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
	.align	1
.L57:
	li	a5,136
	mul	a5,s2,a5
	addi	s2,a5,64
	add	s2,s1,s2
	add	s1,s1,a5
	li	a5,1
	sw	a5,96(s1)
	j	.L62
	.align	1
.L56:
	call	mutex_lock
	lw	a3,100(s1)
	li	a2,-1
	beq	a3,a2,.L60
	lw	a4,236(s1)
	li	a5,0
	beq	a4,a2,.L61
	slt	a5,a3,a4
	.align	1
.L61:
	li	a4,136
	mul	a5,a5,a4
	li	a4,1
	addi	s2,a5,64
	add	a5,s1,a5
	lw	a3,100(a5)
	sw	a4,96(a5)
	lw	a4,4(s1)
	add	s2,s1,s2
	sub	a4,a4,a3
	seqz	a4,a4
	sw	a4,104(a5)
	sw	a3,4(s1)
	j	.L62
	.align	1
.L60:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	li	s2,0
	bgtu	a4,a5,.L62
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+44)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,860
	addi	a3,a3,%lo(.LANCHOR0+44)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L62
	.size	chooseNewestRegConf, .-chooseNewestRegConf
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: \033[40;31mgetVcuOnlineParam failed\033[0m\n"
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: \033[40;31mupdateOnlineRegConf failed\033[0m\n"
	.text
	.align	1
	.type	updateOnlineInfoFromCsiImageStitching.isra.0, @function
updateOnlineInfoFromCsiImageStitching.isra.0:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	s3,28(a0)
	lw	s2,24(a0)
	lw	a3,16(a0)
	mv	a4,a2
	lw	a2,12(a0)
	mv	s1,a0
	mv	s4,a1
	mv	a0,s2
	mv	a1,s3
	call	getVcuOnlineParamImageStitching
	beq	a0,zero,.L73
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L72
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+64)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC10)
	lw	a1,24(a5)
	li	a4,991
	addi	a3,a3,%lo(.LANCHOR0+64)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC10)
	.align	1
.L83:
	call	printk
	.align	1
.L72:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L73:
	lw	a5,16(s1)
	bne	a5,zero,.L76
	lbu	a5,66(s2)
	sw	a5,0(s4)
	.align	1
.L76:
	lw	a5,16(s1)
	bnec	a5,1,.L77
	lw	a5,0(s4)
	li	a4,-1
	beq	a5,a4,.L77
	sb	a5,66(s2)
	.align	1
.L77:
	mv	a2,s3
	mv	a1,s2
	mv	a0,s1
	call	updateOnlineRegConf
	beq	a0,zero,.L72
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L72
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+64)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC11)
	lw	a1,24(a5)
	li	a4,1002
	addi	a3,a3,%lo(.LANCHOR0+64)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	j	.L83
	.size	updateOnlineInfoFromCsiImageStitching.isra.0, .-updateOnlineInfoFromCsiImageStitching.isra.0
	.align	1
	.type	updateOnlineInfoFromCsi.isra.0, @function
updateOnlineInfoFromCsi.isra.0:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	s3,28(a0)
	lw	s2,24(a0)
	mv	a5,a3
	mv	a4,a2
	lw	a3,16(a0)
	lw	a2,12(a0)
	mv	s1,a0
	mv	s4,a1
	mv	a0,s2
	mv	a1,s3
	call	getVcuOnlineParam
	beq	a0,zero,.L85
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L84
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+104)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC10)
	lw	a1,24(a5)
	li	a4,967
	addi	a3,a3,%lo(.LANCHOR0+104)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC10)
	.align	1
.L95:
	call	printk
	.align	1
.L84:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L85:
	lw	a5,16(s1)
	bne	a5,zero,.L88
	lbu	a5,66(s2)
	sw	a5,0(s4)
	.align	1
.L88:
	lw	a5,16(s1)
	bnec	a5,1,.L89
	lw	a5,0(s4)
	li	a4,-1
	beq	a5,a4,.L89
	sb	a5,66(s2)
	.align	1
.L89:
	mv	a2,s3
	mv	a1,s2
	mv	a0,s1
	call	updateOnlineRegConf
	beq	a0,zero,.L84
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L84
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+104)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC11)
	lw	a1,24(a5)
	li	a4,979
	addi	a3,a3,%lo(.LANCHOR0+104)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	j	.L95
	.size	updateOnlineInfoFromCsi.isra.0, .-updateOnlineInfoFromCsi.isra.0
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"********* cmd = %d, wait reply start"
	.align	2
.LC13:
	.string	"********* cmd = %d, wait reply finish"
	.text
	.align	1
	.type	postMessgaeAndWait.isra.0, @function
postMessgaeAndWait.isra.0:
	addi	sp,sp,-64
	sw	s1,52(sp)
	li	s1,12
	sw	s0,56(sp)
	sw	s2,48(sp)
	addi	s0,sp,64
	sw	s3,44(sp)
	sw	ra,60(sp)
	mul	s1,a1,s1
	lui	a5,%hi(pVcsGloblaCxt)
	lw	a5,%lo(pVcsGloblaCxt)(a5)
	addi	s1,s1,16
	add	s1,a0,s1
	sw	a0,-44(s0)
	lw	a0,340(a5)
	sw	a1,-52(s0)
	mv	s2,a1
	addi	a1,s0,-52
	sw	zero,-36(s0)
	sw	s1,-48(s0)
	sw	a2,-40(s0)
	call	CdcMessageQueuePostMessage
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a4,2
	mv	s3,a5
	bgtu	a3,a4,.L97
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,438
	addi	a3,a3,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC12)
	addi	a0,a0,%lo(.LC12)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L97:
	li	a1,-1
	li	a2,-1
	mv	a0,s1
	call	CdcSemTimedWait
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L96
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,440
	addi	a3,a3,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L96:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
	.size	postMessgaeAndWait.isra.0, .-postMessgaeAndWait.isra.0
	.section	.rodata.str1.4
	.align	2
.LC14:
	.string	"not enable dumpRegInfo function"
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: tail buffer not enouth, turn back, nValidLen = %d\n"
	.align	2
.LC16:
	.string	"copy regInfo data: nEncodeCnt = %d, size = %d, %d"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: \033[40;31mmDumpRegInfoMgr error: pBuffer = %p, size = %d\033[0m\n"
	.text
	.align	1
	.type	dumpRegInfo.isra.0, @function
dumpRegInfo.isra.0:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	a4,436(a0)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	bne	a4,zero,.L101
	li	a5,2
	bgtu	a3,a5,.L100
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,346
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC14)
	addi	a0,a0,%lo(.LC14)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L100:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L101:
	mv	s1,a5
	lw	a5,444(a0)
	mv	s2,a0
	beq	a5,zero,.L103
	lw	a4,440(a0)
	ble	a4,zero,.L103
	lw	a5,448(a0)
	mv	s3,a1
	slli	a5,a5,2
	sub	a5,a4,a5
	lw	a4,96(a1)
	slli	a4,a4,2
	bgeu	a5,a4,.L104
	li	a4,5
	bgtu	a3,a4,.L105
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	lw	a1,20(a1)
	li	a4,356
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC15)
	call	printk
	.align	1
.L105:
	sw	zero,448(s2)
	.align	1
.L104:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	bgtu	a4,a5,.L106
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,361
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a2,96(s3)
	lw	a1,8(s2)
	lui	a0,%hi(.LC16)
	addi	a0,a0,%lo(.LC16)
	slli	a3,a2,2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L106:
	addi	s1,s2,384
	lw	a4,16(s1)
	lw	a5,28(s1)
	slli	a4,a4,16
	or	a4,a4,a5
	lw	a5,20(s1)
	lw	a3,24(s1)
	slli	a5,a5,16
	or	a5,a5,a3
	lw	a3,64(s1)
	lw	a2,60(s1)
	addi	a1,a3,1
	sw	a1,64(s1)
	lea.w	a3,a2,a3
	li	a2,-1
	sw	a2,0(a3)
	lw	a3,64(s1)
	lw	a2,60(s1)
	addi	a1,a3,1
	sw	a1,64(s1)
	lea.w	a3,a2,a3
	sw	a4,0(a3)
	lw	a4,64(s1)
	lw	a3,60(s1)
	addi	a2,a4,1
	sw	a2,64(s1)
	lea.w	a4,a3,a4
	sw	a5,0(a4)
	lw	a5,64(s1)
	lw	a3,60(s1)
	lw	a4,8(s2)
	addi	a2,a5,1
	sw	a2,64(s1)
	lea.w	a5,a3,a5
	sw	a4,0(a5)
	lw	a5,60(s1)
	lw	a0,64(s1)
	lw	a2,96(s3)
	lw	a1,56(s3)
	lea.w	a0,a5,a0
	slli	a2,a2,2
	call	memcpy
	lw	a5,96(s3)
	lw	a4,64(s1)
	addi	a5,a5,3
	andi	a5,a5,-4
	add	a5,a4,a5
	sw	a5,64(s1)
	j	.L100
	.align	1
.L103:
	li	a4,6
	bgtu	a3,a4,.L100
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a6,440(s2)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC17)
	li	a4,396
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC17)
	call	printk
	j	.L100
	.size	dumpRegInfo.isra.0, .-dumpRegInfo.isra.0
	.align	1
	.type	CdcGetCsiOnlineInfo.isra.0, @function
CdcGetCsiOnlineInfo.isra.0:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a5,a0
	mv	a0,a1
	mv	a1,a2
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	CdcGetCsiOnlineInfo.isra.0, .-CdcGetCsiOnlineInfo.isra.0
	.align	1
	.type	CdcGetCsiBkCurInfo.isra.0, @function
CdcGetCsiBkCurInfo.isra.0:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a5,a0
	mv	a0,a1
	mv	a1,a2
	mv	a2,a3
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	CdcGetCsiBkCurInfo.isra.0, .-CdcGetCsiBkCurInfo.isra.0
	.section	.rodata.str1.4
	.align	2
.LC18:
	.string	"**call here , bIsNormalCase = %d"
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: \033[40;31mcannot find match groudId[%d], this is fatal error\033[0m\n"
	.align	2
.LC20:
	.string	"nHoldByHwNum = %d"
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not find the error group as nHoldByHwNum-group[%d] is more than 1\033[0m\n"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: *********** nRegUpdateCnt = %d, bufSize = %d, %d, nCodingType = %d\n"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: in[0x%02x]: %08x %08x %08x %08x\n"
	.align	2
.LC24:
	.string	"pInputBuffer = %p"
	.align	2
.LC25:
	.string	"*** return inputbuffer, pAddrPhy = %p, bIsMainFrame = %d"
	.align	2
.LC26:
	.string	"not return inputbuffer when it is main frame which with thumb frame"
	.align	2
.LC27:
	.string	"nCodingType = %d, pInputBuffer->nFlag = %d"
	.align	2
.LC28:
	.string	"it is ok when pInputBuffer is NULL"
	.align	2
.LC29:
	.string	"%s: %s <%s:%u>: \033[40;31mpInputBuffer is NULL\033[0m\n"
	.align	2
.LC30:
	.string	"frameCnt = %d"
	.align	2
.LC31:
	.string	"%s: %s <%s:%u>: \033[40;31mhad no frame conf, it is fatal error\033[0m\n"
	.text
	.align	1
	.type	processFinishGroup.isra.0, @function
processFinishGroup.isra.0:
	addi	sp,sp,-144
	sw	s0,136(sp)
	sw	s2,128(sp)
	sw	s5,116(sp)
	sw	ra,140(sp)
	sw	s1,132(sp)
	sw	s3,124(sp)
	sw	s4,120(sp)
	sw	s6,112(sp)
	sw	s7,108(sp)
	sw	s8,104(sp)
	sw	s9,100(sp)
	sw	s10,96(sp)
	sw	s11,92(sp)
	addi	s0,sp,144
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	sw	a1,-120(s0)
	lw	s3,4(a0)
	lw	s1,8(a0)
	mv	s5,a0
	bgtu	a4,a5,.L116
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+160)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,571
	addi	a3,a3,%lo(.LANCHOR0+160)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	sub	a1,s3,s1
	lui	a0,%hi(.LC18)
	addi	a0,a0,%lo(.LC18)
	seqz	a1,a1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L116:
	lui	s6,%hi(pVcsGloblaCxt)
	bne	s3,s1,.L117
	lw	a0,%lo(pVcsGloblaCxt)(s6)
	li	s1,0
	addi	a0,a0,4
	call	mutex_lock
	lw	a0,%lo(pVcsGloblaCxt)(s6)
	addi	a5,a0,16
	.align	1
.L120:
	lw	a4,0(a5)
	beq	a4,zero,.L118
	lw	a4,28(a5)
	bnec	a4,1,.L118
	lw	a3,24(a5)
	lw	a4,0(s5)
	bne	a3,a4,.L118
	li	a5,52
	mul	s1,s1,a5
	addi	s1,s1,16
	add	s1,a0,s1
	.align	1
.L184:
	addi	a0,a0,4
	call	mutex_unlock
	lw	s9,0(s1)
	sw	zero,-116(s0)
	beq	s9,zero,.L129
	lw	a5,132(s9)
	li	a2,12
	sw	a5,0(s1)
	sw	a2,-124(s0)
	sw	zero,132(s9)
	lw	a2,-120(s0)
	beqc	a2,12,.L131
	li	a2,-1
	sw	a2,-124(s0)
	.align	1
.L131:
	lui	s7,%hi(.LANCHOR0)
	lui	s4,%hi(CDC_LOG_LEVEL_NAME)
	addi	s7,s7,%lo(.LANCHOR0)
	addi	s4,s4,%lo(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LC0)
	sw	zero,-116(s0)
	.align	1
.L152:
	li	a2,32
	li	a1,0
	addi	a0,s0,-96
	lw	s3,124(s9)
	call	memset
	lw	a3,-116(s0)
	sw	s9,-104(s0)
	addi	a2,a3,1
	sw	s3,-100(s0)
	sw	a2,-116(s0)
	lw	a1,-120(s0)
	bnec	a1,9,.L132
	li	a5,1
	li	s11,9
	sw	a5,-92(s0)
	.align	1
.L133:
	lw	s10,120(s9)
	addi	a1,s10,340
	mv	a0,a1
	sw	a1,-128(s0)
	call	mutex_lock
	lw	a5,20(s5)
	lw	a4,16(s5)
	sw	a5,-84(s0)
	lw	a5,28(s5)
	sw	a4,-88(s0)
	sw	a5,-76(s0)
	lw	a4,24(s5)
	lw	a5,36(s5)
	sw	a4,-80(s0)
	sw	a5,-68(s0)
	lw	a4,32(s5)
	lw	a5,372(s10)
	sw	a4,-72(s0)
	lw	a0,376(s10)
	lw	a5,8(a5)
	addi	a1,s0,-104
	jalr	a5
	lw	a5,-92(s0)
	beqc	a5,1,.L160
	lw	a4,-96(s0)
	or	a5,a5,a4
	bne	a5,zero,.L138
	li	s11,0
	.align	1
.L138:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a6,2
	bgtu	a5,a6,.L139
	lui	a5,%hi(.LC7)
	lw	a1,8(s4)
	addi	a2,s8,%lo(.LC0)
	addi	a3,s7,160
	li	a4,662
	addi	a0,a5,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC24)
	addi	a0,a0,%lo(.LC24)
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a2,%hi(.LC9)
	addi	a0,a2,%lo(.LC9)
	call	printk
	beq	s3,zero,.L140
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lui	a2,%hi(.LANCHOR0+160)
	li	a6,2
	lui	a5,%hi(.LC7)
	addi	a3,a2,%lo(.LANCHOR0+160)
	bgtu	a4,a6,.L142
	lw	a1,8(s4)
	li	a4,665
	addi	a2,s8,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lw	a2,48(s9)
	lw	a1,20(s3)
	lui	a0,%hi(.LC25)
	addi	a0,a0,%lo(.LC25)
	call	PRINTK_FLOAT
	lui	a3,%hi(.LC9)
	addi	a0,a3,%lo(.LC9)
	call	printk
	.align	1
.L142:
	lw	a5,4(s9)
	bnec	a5,1,.L143
	lw	a5,48(s9)
	bnec	a5,1,.L143
	lw	a5,52(s9)
	bnec	a5,1,.L143
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L145
	lw	a1,8(s4)
	lui	a0,%hi(.LC7)
	li	a4,674
	addi	a3,s7,160
	addi	a2,s8,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC26)
	addi	a0,a0,%lo(.LC26)
	.align	1
.L185:
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L145
	.align	1
.L118:
	addi	s1,s1,1
	addi	a5,a5,52
	bnec	s1,6,.L120
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a5,s1,.L156
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+160)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC19)
	lw	a5,0(s5)
	lw	a1,24(a1)
	li	a4,590
	addi	a3,a3,%lo(.LANCHOR0+160)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC19)
	call	printk
	.align	1
.L156:
	lw	a0,%lo(pVcsGloblaCxt)(s6)
	addi	a0,a0,4
	call	mutex_unlock
	.align	1
.L117:
	lw	a0,%lo(pVcsGloblaCxt)(s6)
	li	s1,0
	addi	a0,a0,4
	call	mutex_lock
	lw	a4,%lo(pVcsGloblaCxt)(s6)
	li	s3,0
	addi	a5,a4,16
	addi	a4,a4,328
	.align	1
.L123:
	lw	a3,0(a5)
	beq	a3,zero,.L122
	lw	a3,28(a5)
	bnec	a3,1,.L122
	addi	s3,s3,1
	mv	s1,a5
	.align	1
.L122:
	addi	a5,a5,52
	bne	a5,a4,.L123
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L124
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+160)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,614
	addi	a3,a3,%lo(.LANCHOR0+160)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC20)
	addi	a0,a0,%lo(.LC20)
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L124:
	li	a4,1
	beqc	s3,1,.L125
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	ble	s3,a4,.L126
	li	a4,6
	bgtu	a5,a4,.L186
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+160)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC21)
	lw	a1,24(a1)
	mv	a5,s3
	li	a4,618
	addi	a3,a3,%lo(.LANCHOR0+160)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC21)
	.align	1
.L183:
	call	printk
	.align	1
.L186:
	lw	a0,%lo(pVcsGloblaCxt)(s6)
	addi	a0,a0,4
	call	mutex_unlock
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
	.align	1
.L126:
	li	a4,6
	bgtu	a5,a4,.L186
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+160)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC19)
	lw	a5,0(s5)
	lw	a1,24(a1)
	li	a4,620
	addi	a3,a3,%lo(.LANCHOR0+160)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC19)
	j	.L183
	.align	1
.L125:
	lw	a0,%lo(pVcsGloblaCxt)(s6)
	j	.L184
	.align	1
.L132:
	lw	a5,4(s5)
	lw	a2,-116(s0)
	lw	s11,-120(s0)
	bleu	a2,a5,.L133
	lw	a7,96(s9)
	li	a5,1
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	addi	s10,a7,3
	sw	a5,-96(s0)
	li	a5,3
	lw	s11,56(s9)
	andi	s10,s10,-4
	bgtu	a4,a5,.L134
	lw	a4,44(s9)
	lui	a1,%hi(.LANCHOR0+180)
	lw	a5,36(s9)
	addi	a3,a1,%lo(.LANCHOR0+180)
	lui	a0,%hi(.LC22)
	lw	a1,12(s4)
	sw	a4,0(sp)
	mv	a6,s10
	li	a4,538
	addi	a2,s8,%lo(.LC0)
	addi	a0,a0,%lo(.LC22)
	call	printk
	.align	1
.L134:
	li	a5,0
	li	t3,3
	lui	t4,%hi(.LC23)
	j	.L136
	.align	1
.L137:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a4,t3,.L135
	lw	a4,12(s11)
	lw	a7,4(s11)
	lw	a6,0(s11)
	sw	a4,4(sp)
	lw	a4,8(s11)
	lui	a2,%hi(.LANCHOR0+180)
	lw	a1,12(s4)
	addi	a3,a2,%lo(.LANCHOR0+180)
	addi	a0,t4,%lo(.LC23)
	sw	a4,0(sp)
	addi	a2,s8,%lo(.LC0)
	li	a4,544
	sw	a5,-128(s0)
	call	printk
	lw	a5,-128(s0)
	li	t3,3
	lui	t4,%hi(.LC23)
	.align	1
.L135:
	addi	a5,a5,4
	addi	s11,s11,16
	.align	1
.L136:
	bltu	a5,s10,.L137
	lw	s11,-124(s0)
	j	.L133
	.align	1
.L160:
	li	s11,11
	j	.L138
	.align	1
.L143:
	lw	a5,20(s3)
	beq	a5,zero,.L146
	lw	a0,416(s10)
	mv	a1,s3
	call	VencFbmReturnValidBuffer
	.align	1
.L146:
	lw	a5,44(s9)
	beq	a5,zero,.L147
	lw	a5,16(s3)
	ori	a5,a5,1
	sw	a5,16(s3)
	.align	1
.L147:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L148
	lw	a1,8(s4)
	lui	a0,%hi(.LC7)
	li	a4,686
	addi	a3,s7,160
	addi	a2,s8,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a2,16(s3)
	lw	a1,44(s9)
	lui	a0,%hi(.LC27)
	addi	a0,a0,%lo(.LC27)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L148:
	lw	a5,364(s10)
	lw	a0,368(s10)
	lw	a5,0(a5)
	mv	a2,s3
	mv	a1,s11
	jalr	a5
	.align	1
.L145:
	lw	a0,-128(s0)
	sw	zero,32(s9)
	sw	zero,128(s9)
	call	mutex_unlock
	lw	s9,0(s1)
	beq	s9,zero,.L129
	lw	a5,132(s9)
	sw	a5,0(s1)
	sw	zero,132(s9)
	j	.L152
	.align	1
.L149:
	li	a4,6
	bgtu	a5,a4,.L145
	lw	a1,24(s4)
	lui	a0,%hi(.LC29)
	li	a4,698
	addi	a3,s7,160
	addi	a2,s8,%lo(.LC0)
	addi	a0,a0,%lo(.LC29)
	call	printk
	j	.L145
	.align	1
.L129:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L153
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+160)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,708
	addi	a3,a3,%lo(.LANCHOR0+160)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a1,-116(s0)
	lui	a0,%hi(.LC30)
	addi	a0,a0,%lo(.LC30)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L153:
	lw	a1,-116(s0)
	bne	a1,zero,.L154
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L154
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+160)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC31)
	lw	a1,24(a5)
	li	a4,711
	addi	a3,a3,%lo(.LANCHOR0+160)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC31)
	call	printk
	.align	1
.L154:
	lw	a0,%lo(pVcsGloblaCxt)(s6)
	addi	a0,a0,4
	call	mutex_lock
	li	a5,-1
	sw	zero,0(s1)
	sw	zero,28(s1)
	sw	zero,16(s1)
	sw	a5,24(s1)
	sw	a5,20(s1)
	j	.L186
	.align	1
.L139:
	bne	s3,zero,.L142
	.align	1
.L140:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lw	a4,4(s9)
	bnec	a4,1,.L149
	lw	a4,48(s9)
	bne	a4,zero,.L149
	li	a4,2
	bgtu	a5,a4,.L145
	lw	a1,8(s4)
	lui	a0,%hi(.LC7)
	li	a4,696
	addi	a3,s7,160
	addi	a2,s8,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC28)
	addi	a0,a0,%lo(.LC28)
	j	.L185
	.size	processFinishGroup.isra.0, .-processFinishGroup.isra.0
	.section	.rodata.str1.4
	.align	2
.LC32:
	.string	"%s: %s <%s:%u>: nFrameConfNum[%d] overflow\n"
	.text
	.align	1
	.type	updateRegConfToVcu_new.constprop.0.isra.0, @function
updateRegConfToVcu_new.constprop.0.isra.0:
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
	lw	s2,0(a0)
	sw	zero,-52(s0)
	sw	zero,16(a0)
	mv	s1,a0
	mv	s7,a1
	beq	s2,zero,.L196
	lw	a5,132(s2)
	li	s3,0
	sw	a5,0(a0)
	li	s4,0
	li	s5,0
	li	s6,0
	sw	zero,132(s2)
	.align	1
.L193:
	lw	a5,16(s1)
	lw	a0,8(s1)
	slli	a5,a5,5
	add	a0,a0,a5
	li	a2,32
	addi	a1,s2,88
	call	memcpy
	mv	a1,s2
	addi	a0,s0,-52
	call	enqueue
	lw	a5,16(s1)
	addi	a5,a5,1
	sw	a5,16(s1)
	lw	a5,412(s7)
	bnec	a5,1,.L189
	lw	a5,12(s2)
	bne	a5,zero,.L190
	lw	a5,16(s2)
	beq	a5,zero,.L197
	bnec	a5,1,.L189
	li	s5,1
	.align	1
.L189:
	lw	s2,0(s1)
	beq	s2,zero,.L191
	lw	a5,132(s2)
	sw	a5,0(s1)
	sw	zero,132(s2)
	.align	1
.L191:
	lw	a5,16(s1)
	li	a4,32
	bleu	a5,a4,.L192
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,5
	bgtu	a3,a4,.L188
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+204)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC32)
	lw	a1,20(a1)
	li	a4,930
	addi	a3,a3,%lo(.LANCHOR0+204)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L188:
	lui	s2,%hi(pVcsGloblaCxt)
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a2,12(s1)
	lw	a0,336(a5)
	lw	a1,8(s1)
	call	__EncAdapterMemFlushCache
	lw	a5,-52(s0)
	li	a3,255
	sw	a5,0(s1)
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a4,1488(a5)
	addi	a4,a4,1
	bgtu	a4,a3,.L194
	sw	a4,1488(a5)
	.align	1
.L195:
	li	s2,1
	sw	s2,20(s1)
	lw	a4,1488(a5)
	sw	s6,32(s1)
	sw	s5,36(s1)
	sw	s4,40(s1)
	sw	s3,44(s1)
	sw	a4,24(s1)
	lw	a4,412(s7)
	mv	a1,s1
	sw	a4,48(s1)
	lw	a0,1480(a5)
	call	vcuUpdateGroupFrameConf
	lw	ra,60(sp)
	lw	s0,56(sp)
	sw	s2,28(s1)
	lw	s3,44(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L190:
	bnec	a5,1,.L189
	lw	a5,16(s2)
	beq	a5,zero,.L198
	bnec	a5,1,.L189
	li	s3,1
	j	.L189
	.align	1
.L197:
	li	s6,1
	j	.L189
	.align	1
.L198:
	li	s4,1
	j	.L189
	.align	1
.L192:
	bne	s2,zero,.L193
	j	.L188
	.align	1
.L196:
	li	s3,0
	li	s4,0
	li	s5,0
	li	s6,0
	j	.L188
	.align	1
.L194:
	sw	zero,1488(a5)
	j	.L195
	.size	updateRegConfToVcu_new.constprop.0.isra.0, .-updateRegConfToVcu_new.constprop.0.isra.0
	.section	.rodata.str1.4
	.align	2
.LC33:
	.string	"start"
	.align	2
.LC34:
	.string	"%s: %s <%s:%u>: \033[40;31mhad no empty VcsRegConfGroup, this is fatal error\033[0m\n"
	.align	2
.LC35:
	.string	"sensor0 is %d, sensor 1 is %d"
	.align	2
.LC36:
	.string	"drop num exist."
	.align	2
.LC37:
	.string	"CdcVeWaitInterruptCsi run %d times in one loop\n"
	.align	2
.LC38:
	.string	"2-findcnt"
	.align	2
.LC39:
	.string	"csi cnt long time no update!"
	.align	2
.LC40:
	.string	"nSensorIdx = %d, bSensor0Valid = %d,bSensor1Valid = %d "
	.align	2
.LC41:
	.string	"continue, nSensorIdx = %d, nChannelIdx = %d"
	.align	2
.LC42:
	.string	"%s: %s <%s:%u>: Main stream not ready. Sub-stream encoding not allowed.\n"
	.align	2
.LC43:
	.string	"continue casue bIsExcuting is 0"
	.align	2
.LC44:
	.string	"venc param not ready, will contine."
	.align	2
.LC45:
	.string	"%s: %s <%s:%u>: bitstream is full\n"
	.align	2
.LC46:
	.string	"here"
	.align	2
.LC47:
	.string	"pCurRegConfNode is null"
	.align	2
.LC48:
	.string	"chID[%d], the current nRegUpdateCnt: %d, nCodingType = %d"
	.align	2
.LC49:
	.string	"%s: %s <%s:%u>: chID[%d], use the same nRegUpdateCnt: %d, nCodingType = %d, nEncodeCnt = %d\n"
	.align	2
.LC50:
	.string	"3-regset"
	.align	2
.LC51:
	.string	"wait for interrupt start, nEncodeCnt = %d"
	.align	2
.LC52:
	.string	"4-vcuset"
	.align	2
.LC53:
	.string	"5-hardve"
	.align	2
.LC54:
	.string	"%s: %s <%s:%u>: wait for interrupt finish, nEncodeCnt = %d, time = %lld\n"
	.align	2
.LC55:
	.string	"%s: %s <%s:%u>: \033[40;31mve wait interrupt overtime\033[0m\n"
	.align	2
.LC56:
	.string	"%s: %s <%s:%u>: Detected csi reset,drop current frame.\n"
	.align	2
.LC57:
	.string	"%s: %s <%s:%u>: Detected current frame is not complete ,drop current frame.\n"
	.align	2
.LC58:
	.string	"finishGroupId = %d,  gotTotalFrameNum = %d,  finishFrameNum = %d, groupResult = 0x%x"
	.align	2
.LC59:
	.string	"%s: %s <%s:%u>:  vcu-error: finishGroupId = %d,  gotTotalFrameNum = %d,  finishFrameNum = %d, groupResult = 0x%x\n"
	.align	2
.LC60:
	.string	"%s: %s <%s:%u>:  vcu-error: wait for interrupt nEncodeCnt = %d, time = %lld\n"
	.align	2
.LC61:
	.string	"before"
	.align	2
.LC62:
	.string	"finish"
	.align	2
.LC63:
	.string	"6-finish"
	.text
	.align	1
	.type	doOnlineEncode.isra.0, @function
doOnlineEncode.isra.0:
	addi	sp,sp,-576
	sw	s0,568(sp)
	sw	s1,564(sp)
	addi	s0,sp,576
	sw	s2,560(sp)
	sw	s3,556(sp)
	sw	s6,544(sp)
	sw	ra,572(sp)
	sw	s4,552(sp)
	sw	s5,548(sp)
	sw	s7,540(sp)
	sw	s8,536(sp)
	sw	s9,532(sp)
	sw	s10,528(sp)
	sw	s11,524(sp)
	addi	sp,sp,-640
	li	a5,-1
	lui	s2,%hi(pVcsGloblaCxt)
	addi	s1,sp,8
	li	a2,352
	li	a1,0
	addi	a0,s0,-416
	sw	a5,-500(s0)
	lw	s6,%lo(pVcsGloblaCxt)(s2)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	sw	s1,-528(s0)
	call	memset
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L205
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,2043
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC33)
	addi	a0,a0,%lo(.LC33)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L205:
	li	s1,1
	lw	a4,348(s6)
	sw	s1,-532(s0)
	lw	a5,356(s6)
	bne	a4,zero,.L206
	lw	a4,352(s6)
	bne	a4,zero,.L207
	bne	a5,zero,.L207
	lw	a3,360(s6)
	beq	a3,zero,.L204
	.align	1
.L207:
	snez	s1,a4
	sw	s1,-532(s0)
	.align	1
.L206:
	li	s1,1
	sw	s1,-520(s0)
	bne	a5,zero,.L209
	lw	a5,360(s6)
	snez	s1,a5
	sw	s1,-520(s0)
	.align	1
.L209:
	lw	a0,%lo(pVcsGloblaCxt)(s2)
	addi	a0,a0,4
	call	mutex_lock
	lw	a0,%lo(pVcsGloblaCxt)(s2)
	li	a5,0
	addi	a4,a0,16
	.align	1
.L212:
	lw	s1,0(a4)
	bne	s1,zero,.L210
	li	a4,52
	mul	a5,a5,a4
	li	s7,0
	li	s5,0
	addi	a5,a5,16
	add	a1,a0,a5
	addi	a0,a0,4
	sw	a1,-552(s0)
	call	mutex_unlock
	li	a1,1000
	lui	a5,%hi(.LANCHOR0+228)
	sw	a1,-524(s0)
	addi	a1,a5,%lo(.LANCHOR0+228)
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	s9,0
	li	s4,0
	addi	s10,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	s11,%hi(.LC0)
	sw	zero,-540(s0)
	sw	a1,-516(s0)
	.align	1
.L211:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a0,1600(a5)
	beq	a0,zero,.L214
	call	StiaticTime_GetStartTime
	.align	1
.L214:
	sw	zero,-536(s0)
	j	.L255
	.align	1
.L210:
	addi	a5,a5,1
	addi	a4,a4,52
	bnec	a5,6,.L212
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a4,a5,.L308
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC34)
	lw	a1,24(a5)
	addi	a4,a4,-2030
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC34)
	call	printk
	.align	1
.L308:
	lw	a0,%lo(pVcsGloblaCxt)(s2)
	addi	a0,a0,4
	call	mutex_unlock
	.align	1
.L204:
	addi	sp,s0,-576
	lw	ra,572(sp)
	lw	s0,568(sp)
	lw	s1,564(sp)
	lw	s2,560(sp)
	lw	s3,556(sp)
	lw	s4,552(sp)
	lw	s5,548(sp)
	lw	s6,544(sp)
	lw	s7,540(sp)
	lw	s8,536(sp)
	lw	s9,532(sp)
	lw	s10,528(sp)
	lw	s11,524(sp)
	addi	sp,sp,576
	jr	ra
	.align	1
.L223:
	lw	a4,1576(a5)
	bne	a4,zero,.L225
	lw	a5,1580(a5)
	beq	a5,zero,.L317
	.align	1
.L225:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L220
	lw	a3,-516(s0)
	lw	a1,8(s10)
	li	a4,4096
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1982
	addi	a2,s11,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC36)
	addi	a0,a0,%lo(.LC36)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L220:
	lw	a3,%lo(pVcsGloblaCxt)(s2)
	lw	a5,-456(s0)
	lw	a4,1548(a3)
	beq	a5,a4,.L227
	li	a4,256
	beq	a5,a4,.L227
	li	s9,1
	.align	1
.L227:
	lw	a2,-452(s0)
	lw	a4,1552(a3)
	beq	a2,a4,.L228
	li	a4,256
	bne	a2,a4,.L318
	.align	1
.L228:
	bne	s9,zero,.L229
	beq	s5,zero,.L230
	.align	1
.L229:
	lw	a4,1576(a3)
	bne	a4,zero,.L231
	lw	a4,1580(a3)
	beq	a4,zero,.L230
	.align	1
.L232:
	li	a1,1000
	sw	a1,-524(s0)
	beq	s5,zero,.L224
	lw	a4,1580(a3)
	beq	a4,zero,.L224
	addi	a4,a4,-1
	sw	a5,1548(a3)
	sw	a2,1552(a3)
	sw	a4,1580(a3)
	j	.L413
	.align	1
.L318:
	li	s5,1
	j	.L229
	.align	1
.L230:
	lw	a4,1572(a3)
	bnec	a4,1,.L233
	li	a4,256
	bne	a5,a4,.L234
	bne	a2,a5,.L410
	li	a1,1000
	li	s8,1
	sw	a1,-524(s0)
	.align	1
.L224:
	mv	s4,s8
	j	.L211
	.align	1
.L234:
	bnec	s9,1,.L236
	bne	a2,a4,.L237
	addi	a5,a5,2
	rem	a5,a5,a2
	addi	a4,a5,1
	rem	a4,a4,a2
	sw	a5,-456(s0)
	sw	a4,-452(s0)
	sw	a4,1552(a3)
	.align	1
.L423:
	sw	a5,1548(a3)
	j	.L415
	.align	1
.L410:
	bne	s5,zero,.L239
	bne	s9,zero,.L240
	.align	1
.L310:
	li	a1,256
	addi	a5,a5,2
	addi	a4,a2,2
	rem	a5,a5,a1
	li	s5,0
	rem	a4,a4,a1
	sw	a5,-456(s0)
	sw	a5,1548(a3)
	sw	a4,-452(s0)
	sw	a4,1552(a3)
	.align	1
.L416:
	li	s9,0
	.align	1
.L415:
	li	s4,1
	.align	1
.L238:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a0,1600(a5)
	beq	a0,zero,.L257
	lui	a7,%hi(.LC38)
	li	a3,8192
	li	a1,40960
	addi	a7,a7,%lo(.LC38)
	li	a6,0
	li	a5,2000
	addi	a3,a3,1808
	li	a4,0
	addi	a1,a1,-960
	li	a2,0
	call	StiaticTime_GetEndTime
	.align	1
.L257:
	lw	a1,-524(s0)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a4,2
	bne	a1,zero,.L258
	bgtu	a5,a4,.L204
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1829
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC39)
	addi	a0,a0,%lo(.LC39)
	.align	1
.L421:
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L204
	.align	1
.L240:
	addi	a4,a5,1
	li	a2,256
	rem	a4,a4,a2
	li	s5,0
	sw	a5,1548(a3)
	sw	a4,-452(s0)
	sw	a4,1552(a3)
	.align	1
.L424:
	li	s9,1
	j	.L415
	.align	1
.L233:
	lw	a4,1564(a3)
	bnec	a4,1,.L242
	bnec	s5,1,.L244
	blt	a5,a2,.L245
	sub	a4,a5,a2
	li	a1,8
	ble	a4,a1,.L246
	.align	1
.L245:
	sw	a2,1552(a3)
	j	.L423
	.align	1
.L242:
	bnec	s9,1,.L247
	bne	s5,zero,.L248
	sw	a5,1548(a3)
	li	s4,0
	sw	zero,344(s6)
	j	.L238
	.align	1
.L247:
	bnec	s5,1,.L249
	.align	1
.L309:
	li	a5,1
	sw	a2,1552(a3)
	sw	a5,344(s6)
	j	.L422
	.align	1
.L250:
	bne	s4,zero,.L322
	sw	a5,1548(a3)
	j	.L414
	.align	1
.L249:
	lw	a2,-532(s0)
	bnec	a2,1,.L244
	lw	a1,-520(s0)
	bnec	a1,1,.L244
	lw	a5,344(s6)
	addi	a5,a5,1
	bgt	a5,a1,.L252
	sw	a5,344(s6)
	.align	1
.L244:
	lw	s4,1592(a3)
	bnec	s4,1,.L253
	lw	a5,328(a3)
	lw	a1,1596(a3)
	lw	a5,32(a5)
	lw	a0,332(a3)
	jalr	a5
	lw	a2,-536(s0)
	addi	a1,a2,1
	sw	a1,-536(s0)
	ble	a1,s4,.L254
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L254
	lui	a5,%hi(.LC7)
	lw	a3,-516(s0)
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,-1846
	addi	a2,s11,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lw	a1,-536(s0)
	lui	a0,%hi(.LC37)
	addi	a0,a0,%lo(.LC37)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L254:
	lw	a1,-524(s0)
	mv	s4,s8
	addi	a2,a1,-1
	li	s5,0
	li	s9,0
	sw	a2,-524(s0)
	.align	1
.L255:
	lw	a2,-524(s0)
	beq	a2,zero,.L238
	lw	s8,-520(s0)
	lw	a1,-532(s0)
	bnec	a1,1,.L215
	bnec	s8,1,.L215
	lw	s8,344(s6)
	li	a2,1
	sw	a2,-540(s0)
	.align	1
.L215:
	lw	a0,-528(s0)
	li	a2,640
	li	a1,0
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a2,-528(s0)
	lw	a4,328(a5)
	lw	a1,332(a5)
	lw	a0,112(a4)
	call	CdcGetCsiOnlineInfo.isra.0
	li	a2,40
	li	a1,0
	addi	a0,s0,-456
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a2,-528(s0)
	lw	a4,328(a5)
	lw	a1,332(a5)
	lw	a0,116(a4)
	addi	a3,s0,-456
	call	CdcGetCsiBkCurInfo.isra.0
	lw	a3,-424(s0)
	beq	a3,zero,.L216
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	addi	a5,a5,1536
	lw	a4,40(a5)
	add	a4,a4,a3
	sw	a4,40(a5)
	li	a4,1
	sw	a4,48(a5)
	sw	a4,52(a5)
	.align	1
.L216:
	lw	a3,-420(s0)
	beq	a3,zero,.L217
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	addi	a5,a5,1536
	lw	a4,44(a5)
	add	a4,a4,a3
	sw	a4,44(a5)
	li	a4,1
	sw	a4,48(a5)
	sw	a4,52(a5)
	.align	1
.L217:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L218
	lui	a5,%hi(.LC7)
	lw	a3,-516(s0)
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,-1991
	addi	a2,s11,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lui	a3,%hi(.LC35)
	lw	a2,-452(s0)
	lw	a1,-456(s0)
	addi	a0,a3,%lo(.LC35)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L218:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a1,-540(s0)
	lw	a4,1560(a5)
	or	a4,a1,a4
	beq	a4,zero,.L219
	lw	a4,1564(a5)
	beq	a4,zero,.L220
	lw	a4,1572(a5)
	bne	a4,zero,.L220
	.align	1
.L219:
	lw	a3,-456(s0)
	li	a4,256
	bne	a3,a4,.L221
	lw	a2,-532(s0)
	bne	a2,zero,.L222
	.align	1
.L221:
	lw	a3,-452(s0)
	li	a4,256
	bne	a3,a4,.L223
	lw	a1,-520(s0)
	beq	a1,zero,.L223
	.align	1
.L222:
	lw	a1,-524(s0)
	addi	a2,a1,-1
	sw	a2,-524(s0)
	j	.L224
	.align	1
.L252:
	sw	zero,344(s6)
	j	.L244
	.align	1
.L253:
	li	a1,1010
	li	a0,1000
	call	usleep_range
	j	.L254
	.align	1
.L322:
	mv	s4,s8
	j	.L414
	.align	1
.L258:
	bgtu	a5,a4,.L260
	lw	a3,-516(s0)
	lw	a1,8(s10)
	li	a4,4096
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1826
	addi	a2,s11,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a3,-520(s0)
	lw	a2,-532(s0)
	lui	a0,%hi(.LC40)
	addi	a0,a0,%lo(.LC40)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L260:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a0,1600(a5)
	beq	a0,zero,.L226
	addi	a0,a0,96
	call	StiaticTime_GetStartTime
	.align	1
.L226:
	lea.d	a2,s6,s4
	mv	a5,s1
	lui	s8,%hi(.LC7)
	sw	a2,-548(s0)
	sw	zero,-544(s0)
	sw	zero,-536(s0)
	.align	1
.L279:
	lw	s1,-548(s0)
	lw	s1,348(s1)
	bne	s1,zero,.L261
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a4,2
	mv	s1,a5
	bgtu	a3,a4,.L262
	lw	a1,8(s10)
	lw	a3,-516(s0)
	li	a4,4096
	addi	a2,s11,%lo(.LC0)
	addi	a4,a4,-1817
	addi	a0,s8,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC41)
	lw	a2,-536(s0)
	mv	a1,s4
	addi	a0,a0,%lo(.LC41)
	call	PRINTK_FLOAT
	.align	1
.L417:
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L262:
	lw	a2,-548(s0)
	lw	a1,-536(s0)
	addi	a2,a2,4
	sw	a2,-548(s0)
	bnec	a1,1,.L325
	.align	1
.L269:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a0,1600(a5)
	beq	a0,zero,.L280
	lui	a7,%hi(.LC50)
	li	a5,4096
	addi	a7,a7,%lo(.LC50)
	li	a6,0
	addi	a5,a5,-1996
	li	a3,1000
	li	a4,0
	li	a1,1000
	li	a2,0
	addi	a0,a0,96
	call	StiaticTime_GetEndTime
	.align	1
.L280:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L281
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1723
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC46)
	addi	a0,a0,%lo(.LC46)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L281:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a0,1600(a5)
	beq	a0,zero,.L282
	addi	a0,a0,192
	call	StiaticTime_GetStartTime
	.align	1
.L282:
	lw	a2,-544(s0)
	bne	a2,zero,.L283
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L204
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1716
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	j	.L421
	.align	1
.L317:
	mv	s4,s8
	j	.L226
	.align	1
.L325:
	mv	a5,s1
	li	s1,1
	sw	s1,-536(s0)
	j	.L279
	.align	1
.L261:
	lw	a1,-536(s0)
	bnec	a1,1,.L263
	lw	a2,-544(s0)
	bne	a2,zero,.L263
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a4,3
	mv	s1,a5
	bgtu	a3,a4,.L262
	li	a4,4096
	lui	a0,%hi(.LC42)
	lw	a3,-516(s0)
	lw	a1,12(s10)
	addi	a4,a4,-1813
	addi	a2,s11,%lo(.LC0)
	addi	a0,a0,%lo(.LC42)
	.align	1
.L419:
	call	printk
	j	.L262
	.align	1
.L263:
	lw	a5,12(s1)
	bne	a5,zero,.L264
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L262
	lw	a3,-516(s0)
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,-1807
	addi	a2,s11,%lo(.LC0)
	addi	a0,s8,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC43)
	addi	a0,a0,%lo(.LC43)
	.align	1
.L418:
	call	PRINTK_FLOAT
	j	.L417
	.align	1
.L264:
	mv	a0,s1
	call	CheckRegConfIsReady
	li	a5,-1
	bne	a0,a5,.L265
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L262
	lw	a3,-516(s0)
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,-1802
	addi	a2,s11,%lo(.LC0)
	addi	a0,s8,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC44)
	addi	a0,a0,%lo(.LC44)
	j	.L418
	.align	1
.L265:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a4,1584(a5)
	beq	a4,zero,.L266
	bne	s4,zero,.L266
	lw	a4,420(s1)
	lw	a3,1548(a5)
	sw	a3,528(a4)
	lw	a4,420(s1)
	li	a3,1
	sw	a3,544(a4)
	sw	zero,1584(a5)
	.align	1
.L266:
	lw	a4,1588(a5)
	beq	a4,zero,.L267
	bnec	s4,1,.L267
	lw	a4,420(s1)
	lw	a3,1552(a5)
	sw	a3,528(a4)
	lw	a4,420(s1)
	sw	s4,544(a4)
	sw	zero,1588(a5)
	.align	1
.L267:
	lw	a3,420(s1)
	lw	a5,532(a3)
	bnec	a5,2,.L268
	lw	a5,520(a3)
	beqc	a5,19,.L268
	lw	a5,584(a3)
	beq	a5,zero,.L268
	lw	a4,424(s1)
	li	a5,143360
	lw	a2,84(a4)
	addi	a5,a5,528
	bne	a2,a5,.L268
	lw	a5,-540(s0)
	lw	a2,408(s1)
	lw	a1,404(s1)
	lw	a0,-528(s0)
	call	getCsiBkCurInfo
	lw	a5,24(a0)
	bne	a5,zero,.L268
	lw	a1,-544(s0)
	beqc	a1,1,.L269
	mv	s8,s4
	j	.L224
	.align	1
.L268:
	lw	a5,372(s1)
	lw	a0,376(s1)
	lw	a5,0(a5)
	jalr	a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bnec	a0,1,.L270
	li	a5,3
	bgtu	a4,a5,.L262
	li	a4,4096
	lui	a0,%hi(.LC45)
	lw	a3,-516(s0)
	lw	a1,12(s10)
	addi	a4,a4,-1772
	addi	a2,s11,%lo(.LC0)
	addi	a0,a0,%lo(.LC45)
	j	.L419
	.align	1
.L270:
	li	a5,2
	bgtu	a4,a5,.L271
	lw	a3,-516(s0)
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,-1769
	addi	a2,s11,%lo(.LC0)
	addi	a0,s8,%lo(.LC7)
	call	printk
	lui	a2,%hi(.LC46)
	addi	a0,a2,%lo(.LC46)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L271:
	mv	a0,s1
	call	chooseNewestRegConf
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	mv	s7,a0
	li	a5,2
	bne	a0,zero,.L272
	bgtu	a4,a5,.L262
	lw	a3,-516(s0)
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,-1763
	addi	a2,s11,%lo(.LC0)
	addi	a0,s8,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC47)
	addi	a0,a0,%lo(.LC47)
	j	.L418
	.align	1
.L272:
	bgtu	a4,a5,.L273
	lw	a3,-516(s0)
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,-1759
	addi	a2,s11,%lo(.LC0)
	addi	a0,s8,%lo(.LC7)
	call	printk
	lw	a3,44(s7)
	lw	a2,36(s7)
	lw	a1,400(s1)
	lui	a0,%hi(.LC48)
	addi	a0,a0,%lo(.LC48)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L273:
	lw	a5,40(s7)
	bnec	a5,1,.L274
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L274
	lw	a4,8(s1)
	lw	a7,44(s7)
	lw	a6,36(s7)
	lw	a5,400(s1)
	lui	a0,%hi(.LC49)
	sw	a4,0(sp)
	lw	a3,-516(s0)
	li	a4,4096
	lw	a1,12(s10)
	addi	a4,a4,-1753
	addi	a2,s11,%lo(.LC0)
	addi	a0,a0,%lo(.LC49)
	call	printk
	.align	1
.L274:
	lw	a0,124(s7)
	li	a2,352
	li	a1,0
	call	memset
	lw	a0,-552(s0)
	mv	a1,s7
	call	enqueue
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L275
	lw	a3,-516(s0)
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,-1745
	addi	a2,s11,%lo(.LC0)
	addi	a0,s8,%lo(.LC7)
	call	printk
	lui	a1,%hi(.LC46)
	addi	a0,a1,%lo(.LC46)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L275:
	lw	a5,372(s1)
	lw	a0,376(s1)
	lw	a5,4(a5)
	li	a2,0
	mv	a1,s7
	jalr	a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L276
	lw	a3,-516(s0)
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,-1740
	addi	a2,s11,%lo(.LC0)
	addi	a0,s8,%lo(.LC7)
	call	printk
	lui	a2,%hi(.LC46)
	addi	a0,a2,%lo(.LC46)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L276:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a5,1564(a5)
	bnec	a5,1,.L277
	lw	a1,-536(s0)
	bne	a1,zero,.L277
	addi	a2,s0,-456
	addi	a1,s0,-500
	mv	a0,s7
	call	updateOnlineInfoFromCsiImageStitching.isra.0
	.align	1
.L278:
	mv	a1,s7
	mv	a0,s1
	call	dumpRegInfo.isra.0
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a2,64(s7)
	lw	a1,56(s7)
	lw	a0,336(a5)
	call	__EncAdapterMemFlushCache
	li	a2,1
	sw	a2,-544(s0)
	j	.L262
	.align	1
.L277:
	lw	a3,-540(s0)
	lw	a2,-528(s0)
	addi	a1,s0,-500
	mv	a0,s7
	call	updateOnlineInfoFromCsi.isra.0
	j	.L278
	.align	1
.L283:
	lw	a0,-552(s0)
	mv	a1,s1
	call	updateRegConfToVcu_new.constprop.0.isra.0
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L284
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1710
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a1,8(s1)
	lui	a0,%hi(.LC51)
	addi	a0,a0,%lo(.LC51)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L284:
	lw	a5,8(s1)
	addi	a5,a5,1
	sw	a5,8(s1)
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a0,1600(a5)
	beq	a0,zero,.L285
	lui	a7,%hi(.LC52)
	li	a5,4096
	addi	a7,a7,%lo(.LC52)
	li	a6,0
	addi	a5,a5,-1896
	li	a3,500
	li	a4,0
	li	a1,500
	li	a2,0
	addi	a0,a0,192
	call	StiaticTime_GetEndTime
	.align	1
.L285:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a0,1600(a5)
	beq	a0,zero,.L286
	addi	a0,a0,288
	call	StiaticTime_GetStartTime
	.align	1
.L286:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a0,1480(a5)
	call	vcuTrigger
	call	getNowUs
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	mv	s10,a0
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,28(a4)
	mv	s9,a1
	li	a1,1
	jalr	a4
	lw	s4,124(s7)
	mv	s5,a0
	call	getNowUs
	sw	a0,8(s4)
	sw	a1,12(s4)
	call	getNowUs
	sub	s7,a0,s10
	sgtu	a5,s7,a0
	sub	s4,a1,s9
	sub	s4,s4,a5
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	mv	s8,a0
	lw	a0,1600(a5)
	mv	s11,a1
	beq	a0,zero,.L287
	lui	a7,%hi(.LC53)
	li	a5,4096
	li	a3,4096
	li	a1,16384
	addi	a7,a7,%lo(.LC53)
	li	a6,0
	addi	a5,a5,-1796
	addi	a3,a3,904
	li	a4,0
	addi	a1,a1,-1384
	li	a2,0
	addi	a0,a0,288
	call	StiaticTime_GetEndTime
	.align	1
.L287:
	lw	a5,8(s1)
	li	a4,30
	rem	a4,a5,a4
	bne	a4,zero,.L288
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a4,3
	bgtu	a3,a4,.L288
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC54)
	lw	a1,12(a1)
	mv	a6,s7
	mv	a7,s4
	addi	a4,a4,-1680
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC54)
	call	printk
	.align	1
.L288:
	beq	s5,zero,.L289
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	li	s5,12
	bgtu	a4,a5,.L289
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC55)
	lw	a1,24(a5)
	addi	a4,a4,-1675
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC55)
	call	printk
	.align	1
.L289:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a0,1600(a5)
	beq	a0,zero,.L290
	addi	a0,a0,384
	call	StiaticTime_GetStartTime
	.align	1
.L290:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a4,1572(a5)
	bnec	a4,1,.L291
	lw	a0,-528(s0)
	li	a2,640
	li	a1,0
	sw	a5,-516(s0)
	call	memset
	lw	a5,-516(s0)
	lw	a2,-528(s0)
	lw	a4,328(a5)
	lw	a1,332(a5)
	lw	a0,112(a4)
	call	CdcGetCsiOnlineInfo.isra.0
	li	a2,40
	li	a1,0
	addi	a0,s0,-456
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a2,-528(s0)
	lw	a4,328(a5)
	lw	a1,332(a5)
	lw	a0,116(a4)
	addi	a3,s0,-456
	call	CdcGetCsiBkCurInfo.isra.0
	lw	a5,-456(s0)
	li	a4,256
	beq	a5,a4,.L292
	lw	a3,-452(s0)
	bne	a3,a4,.L293
	.align	1
.L292:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,5
	li	s5,9
	bgtu	a4,a5,.L291
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC56)
	lw	a1,20(a5)
	addi	a4,a4,-1658
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC56)
	.align	1
.L420:
	call	printk
	.align	1
.L291:
	li	a2,40
	li	a1,0
	addi	a0,s0,-496
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	addi	a1,s0,-496
	lw	a0,1480(a5)
	call	vcuGetFinishGroupStatus
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L294
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1648
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a4,-484(s0)
	lw	a3,-492(s0)
	lw	a2,-488(s0)
	lw	a1,-496(s0)
	lui	a0,%hi(.LC58)
	addi	a0,a0,%lo(.LC58)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L294:
	lw	a4,-488(s0)
	lw	a5,-492(s0)
	sw	s10,-480(s0)
	sw	s9,-476(s0)
	sw	s8,-472(s0)
	sw	s11,-468(s0)
	sw	s7,-464(s0)
	sw	s4,-460(s0)
	bleu	a4,a5,.L295
	lw	a4,420(s1)
	lw	a5,588(a4)
	addi	a5,a5,1
	sw	a5,588(a4)
	.align	1
.L295:
	mv	a1,s5
	addi	a0,s0,-496
	call	processFinishGroup.isra.0
	lw	a6,-488(s0)
	lw	a7,-492(s0)
	bne	a6,a7,.L296
	lw	a5,-484(s0)
	li	a4,1073741824
	addi	a4,a4,4
	and	a5,a5,a4
	beq	a5,zero,.L297
	.align	1
.L296:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	s10,5
	bgtu	a5,s10,.L299
	lw	a5,-484(s0)
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	sw	a5,0(sp)
	lui	a3,%hi(.LANCHOR0+228)
	lw	a5,-496(s0)
	lw	a1,20(s5)
	li	s9,4096
	lui	s8,%hi(.LC0)
	lui	a0,%hi(.LC59)
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,s8,%lo(.LC0)
	addi	a4,s9,-1632
	addi	a0,a0,%lo(.LC59)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lui	a2,%hi(.LANCHOR0+228)
	addi	a3,a2,%lo(.LANCHOR0+228)
	bgtu	a5,s10,.L299
	lui	a0,%hi(.LC60)
	lw	a5,8(s1)
	lw	a1,20(s5)
	mv	a6,s7
	mv	a7,s4
	addi	a4,s9,-1627
	addi	a2,s8,%lo(.LC0)
	addi	a0,a0,%lo(.LC60)
	call	printk
	.align	1
.L299:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lui	a1,%hi(.LC61)
	lw	a0,1496(a5)
	addi	a1,a1,%lo(.LC61)
	call	EncAdapterPrintTopVEReg
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a0,1492(a5)
	call	EncAdapterPrintVcuReg
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,16(a4)
	jalr	a4
	.align	1
.L297:
	lw	s1,-532(s0)
	bnec	s1,1,.L302
	lw	s1,-520(s0)
	bnec	s1,1,.L302
	lw	a5,344(s6)
	addi	a5,a5,1
	bgt	a5,s1,.L304
	sw	a5,344(s6)
	.align	1
.L302:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L305
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1612
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC62)
	addi	a0,a0,%lo(.LC62)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L305:
	lw	a5,%lo(pVcsGloblaCxt)(s2)
	lw	a0,1600(a5)
	beq	a0,zero,.L204
	lui	a7,%hi(.LC63)
	li	a5,4096
	addi	a7,a7,%lo(.LC63)
	li	a6,0
	addi	a5,a5,-1696
	li	a3,1000
	li	a4,0
	li	a1,1000
	li	a2,0
	addi	a0,a0,384
	call	StiaticTime_GetEndTime
	j	.L204
	.align	1
.L293:
	lw	a5,420(s1)
	lw	a5,528(a5)
	addi	a5,a5,1
	rem	a5,a5,a4
	beq	a3,a5,.L291
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,5
	li	s5,9
	bgtu	a4,a5,.L291
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC57)
	lw	a1,20(a5)
	addi	a4,a4,-1655
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC57)
	j	.L420
	.align	1
.L304:
	sw	zero,344(s6)
	j	.L302
	.align	1
.L231:
	beq	s9,zero,.L232
	addi	a4,a4,-1
	sw	a2,1552(a3)
	li	a2,1000
	sw	a5,1548(a3)
	sw	a4,1576(a3)
	sw	a2,-524(s0)
	.align	1
.L413:
	li	s5,0
	li	s9,0
	j	.L224
	.align	1
.L246:
	bnec	s9,1,.L309
	.align	1
.L248:
	lw	s4,344(s6)
	bnec	s4,1,.L250
	sw	a2,1552(a3)
	.align	1
.L414:
	li	s5,1
	li	s9,1
	j	.L238
	.align	1
.L236:
	beq	s5,zero,.L310
	addi	a1,a2,1
	rem	a1,a1,a4
	bne	a5,a1,.L241
	addi	a2,a2,2
	rem	a4,a2,a4
	sw	a4,-452(s0)
	.align	1
.L241:
	lw	a4,-452(s0)
	sw	a5,1548(a3)
	sw	a4,1552(a3)
	.align	1
.L422:
	li	s5,1
	j	.L416
	.align	1
.L237:
	beq	s5,zero,.L240
	.align	1
.L312:
	li	a1,256
	addi	a5,a5,2
	addi	a4,a2,2
	rem	a5,a5,a1
	li	s5,1
	rem	a4,a4,a1
	sw	a5,-456(s0)
	sw	a5,1548(a3)
	sw	a4,-452(s0)
	sw	a4,1552(a3)
	j	.L424
	.align	1
.L239:
	bnec	s9,1,.L241
	j	.L312
	.size	doOnlineEncode.isra.0, .-doOnlineEncode.isra.0
	.section	.rodata.str1.4
	.align	2
.LC64:
	.string	"before sensor0 is %d, sensor 1 is %d"
	.align	2
.LC65:
	.string	"continue casue bIsExcuting is 0 || venc param not ready, will contine."
	.align	2
.LC66:
	.string	"pCurChannelCxt->pFbm = %p"
	.align	2
.LC67:
	.string	"have no input fbm buffer"
	.align	2
.LC68:
	.string	"pAddrPhyY: %p, %p, offset = 0x%x"
	.align	2
.LC69:
	.string	"pCurChannelCxt->pSubEncCallback = %p"
	.align	2
.LC70:
	.string	"bitstream is full"
	.align	2
.LC71:
	.string	"chID[%d], bReUseRegConf = %d, nRegUpdateCnt = %d, bIsMainFrame = %d"
	.align	2
.LC72:
	.string	"%s: %s <%s:%u>: chID[%d], use the same nRegUpdateCnt: %d, bIsIFrame = %d\n"
	.align	2
.LC73:
	.string	"%s: %s <%s:%u>: ImageStitching check drop!\n"
	.text
	.align	1
	.type	doToghterlineEncode.isra.0, @function
doToghterlineEncode.isra.0:
	addi	sp,sp,-592
	sw	s0,584(sp)
	sw	s1,580(sp)
	addi	s0,sp,592
	sw	s2,576(sp)
	sw	s10,544(sp)
	sw	ra,588(sp)
	sw	s3,572(sp)
	sw	s4,568(sp)
	sw	s5,564(sp)
	sw	s6,560(sp)
	sw	s7,556(sp)
	sw	s8,552(sp)
	sw	s9,548(sp)
	sw	s11,540(sp)
	lui	s1,%hi(pVcsGloblaCxt)
	lw	s10,%lo(pVcsGloblaCxt)(s1)
	addi	sp,sp,-640
	lw	a0,336(s10)
	li	a5,-1
	addi	a1,sp,8
	sw	a5,-500(s0)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	sw	a1,-516(s0)
	call	__EncAdapterMemGetVeAddrOffset
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	sw	a0,-540(s0)
	bgtu	a4,a5,.L426
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1215
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC33)
	addi	a0,a0,%lo(.LC33)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L426:
	lw	a0,%lo(pVcsGloblaCxt)(s1)
	addi	a0,a0,4
	call	mutex_lock
	lw	a0,%lo(pVcsGloblaCxt)(s1)
	li	a5,0
	addi	a4,a0,16
	.align	1
.L430:
	lw	a3,0(a4)
	bne	a3,zero,.L427
	li	a4,52
	mul	a5,a5,a4
	addi	a5,a5,16
	add	a2,a0,a5
	addi	a0,a0,4
	sw	a2,-544(s0)
	call	mutex_unlock
	addi	a1,s10,368
	lw	a4,348(s10)
	sw	a1,-560(s0)
	lw	a5,356(s10)
	beq	a4,zero,.L428
	li	a2,1
	sw	a2,-524(s0)
	.align	1
.L429:
	li	a2,1
	sw	a2,-520(s0)
	bne	a5,zero,.L435
	lw	a5,360(s10)
	snez	a1,a5
	sw	a1,-520(s0)
	.align	1
.L435:
	addi	a5,s10,368
	addi	a4,s10,432
	.align	1
.L437:
	lw	a3,0(a5)
	bne	a3,zero,.L556
	addi	a5,a5,4
	bne	a4,a5,.L437
	li	a2,1
	sw	a2,-548(s0)
	.align	1
.L436:
	lui	s8,%hi(.LANCHOR0+244)
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	li	a1,1000
	li	s9,0
	li	s11,0
	li	s4,0
	li	s3,0
	addi	s8,s8,%lo(.LANCHOR0+244)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lui	s6,%hi(.LC0)
	sw	a1,-528(s0)
	sw	zero,-536(s0)
	.align	1
.L438:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L439
	call	StiaticTime_GetStartTime
	.align	1
.L439:
	lw	a1,-528(s0)
	beq	a1,zero,.L440
	lw	s7,-520(s0)
	lw	a2,-524(s0)
	bnec	a2,1,.L441
	bnec	s7,1,.L441
	lw	s7,344(s10)
	sw	a2,-536(s0)
	.align	1
.L441:
	lw	a0,-516(s0)
	li	a2,640
	li	a1,0
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a2,-516(s0)
	lw	a4,328(a5)
	lw	a1,332(a5)
	lw	a0,112(a4)
	call	CdcGetCsiOnlineInfo.isra.0
	li	a2,40
	li	a1,0
	addi	a0,s0,-456
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a2,-516(s0)
	lw	a4,328(a5)
	lw	a1,332(a5)
	lw	a0,116(a4)
	addi	a3,s0,-456
	call	CdcGetCsiBkCurInfo.isra.0
	lw	a3,-424(s0)
	beq	a3,zero,.L442
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	addi	a5,a5,1536
	lw	a4,40(a5)
	add	a4,a4,a3
	sw	a4,40(a5)
	li	a4,1
	sw	a4,48(a5)
	sw	a4,52(a5)
	.align	1
.L442:
	lw	a3,-420(s0)
	beq	a3,zero,.L443
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	addi	a5,a5,1536
	lw	a4,44(a5)
	add	a4,a4,a3
	sw	a4,44(a5)
	li	a4,1
	sw	a4,48(a5)
	sw	a4,52(a5)
	.align	1
.L443:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L444
	lw	a1,8(s5)
	lui	a0,%hi(.LC7)
	li	a4,1278
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a2,-452(s0)
	lw	a1,-456(s0)
	lui	a0,%hi(.LC64)
	addi	a0,a0,%lo(.LC64)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L444:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a1,-536(s0)
	lw	a4,1560(a5)
	or	a4,a1,a4
	bne	a4,zero,.L445
	lw	a2,-548(s0)
	bnec	a2,1,.L445
	lw	a4,1572(a5)
	beq	a4,zero,.L446
	.align	1
.L445:
	lw	a4,1564(a5)
	beq	a4,zero,.L447
	lw	a4,1572(a5)
	bne	a4,zero,.L447
	lw	a1,-548(s0)
	bnec	a1,1,.L447
	.align	1
.L446:
	lw	a3,-456(s0)
	li	a4,256
	bne	a3,a4,.L448
	lw	a2,-524(s0)
	bne	a2,zero,.L449
	.align	1
.L448:
	lw	a3,-452(s0)
	li	a4,256
	bne	a3,a4,.L450
	lw	a1,-520(s0)
	beq	a1,zero,.L450
	.align	1
.L449:
	lw	a1,-528(s0)
	addi	a2,a1,-1
	sw	a2,-528(s0)
	j	.L451
	.align	1
.L427:
	addi	a5,a5,1
	addi	a4,a4,52
	bnec	a5,6,.L430
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a4,a5,.L549
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC34)
	lw	a1,24(a5)
	li	a4,1224
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC34)
	call	printk
	.align	1
.L549:
	lw	a0,%lo(pVcsGloblaCxt)(s1)
	addi	a0,a0,4
	call	mutex_unlock
	.align	1
.L425:
	addi	sp,s0,-592
	lw	ra,588(sp)
	lw	s0,584(sp)
	lw	s1,580(sp)
	lw	s2,576(sp)
	lw	s3,572(sp)
	lw	s4,568(sp)
	lw	s5,564(sp)
	lw	s6,560(sp)
	lw	s7,556(sp)
	lw	s8,552(sp)
	lw	s9,548(sp)
	lw	s10,544(sp)
	lw	s11,540(sp)
	addi	sp,sp,592
	jr	ra
	.align	1
.L428:
	lw	a4,352(s10)
	bne	a4,zero,.L433
	bne	a5,zero,.L433
	lw	s9,360(s10)
	beq	s9,zero,.L554
	.align	1
.L433:
	snez	a1,a4
	sw	a1,-524(s0)
	j	.L429
	.align	1
.L556:
	sw	zero,-548(s0)
	j	.L436
	.align	1
.L450:
	lw	a4,1576(a5)
	bne	a4,zero,.L452
	lw	a5,1580(a5)
	beq	a5,zero,.L559
	.align	1
.L452:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L447
	lw	a1,8(s5)
	lui	a0,%hi(.LC7)
	li	a4,1288
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC36)
	addi	a0,a0,%lo(.LC36)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L447:
	lw	a4,%lo(pVcsGloblaCxt)(s1)
	lw	a5,-456(s0)
	lw	a3,1548(a4)
	beq	a5,a3,.L454
	li	a3,256
	beq	a5,a3,.L454
	li	s4,1
	.align	1
.L454:
	lw	a1,-452(s0)
	lw	a3,1552(a4)
	beq	a1,a3,.L455
	li	a3,256
	bne	a1,a3,.L560
	.align	1
.L455:
	bne	s4,zero,.L456
	beq	s11,zero,.L457
	.align	1
.L456:
	lw	a2,1576(a4)
	bne	a2,zero,.L458
	lw	a3,1580(a4)
	beq	a3,zero,.L457
	.align	1
.L459:
	li	a2,1000
	sw	a2,-528(s0)
	beq	s11,zero,.L451
	lw	a3,1580(a4)
	beq	a3,zero,.L451
	addi	a3,a3,-1
	sw	a5,1548(a4)
	sw	a1,1552(a4)
	sw	a3,1580(a4)
	j	.L671
	.align	1
.L560:
	li	s11,1
	j	.L456
	.align	1
.L457:
	lw	a3,1572(a4)
	bnec	a3,1,.L460
	li	a2,256
	bne	a5,a2,.L461
	bne	a1,a5,.L667
	li	a2,1000
	li	s7,1
	sw	a2,-528(s0)
	.align	1
.L451:
	mv	s3,s7
	j	.L438
	.align	1
.L461:
	bnec	s4,1,.L463
	bne	a1,a2,.L464
	lw	a3,-448(s0)
	addi	a5,a5,2
	addi	a3,a3,2
	rem	a5,a5,a1
	rem	a3,a3,a1
	addi	a2,a5,1
	sw	a5,-456(s0)
	rem	a2,a2,a1
	sw	a3,-448(s0)
	addi	a3,a3,1
	rem	a3,a3,a1
	sw	a2,-452(s0)
	sw	a2,1552(a4)
	sw	a3,-444(s0)
	.align	1
.L683:
	sw	a5,1548(a4)
	j	.L673
	.align	1
.L667:
	bne	s11,zero,.L465
	bne	s4,zero,.L466
	.align	1
.L551:
	lw	a2,-444(s0)
	addi	a3,a1,2
	lw	a1,-448(s0)
	li	a0,256
	addi	a5,a5,2
	addi	a2,a2,2
	addi	a1,a1,2
	rem	a5,a5,a0
	li	s11,0
	rem	a3,a3,a0
	sw	a5,-456(s0)
	sw	a5,1548(a4)
	rem	a1,a1,a0
	sw	a3,-452(s0)
	sw	a3,1552(a4)
	rem	a2,a2,a0
	sw	a1,-448(s0)
	sw	a2,-444(s0)
	.align	1
.L674:
	li	s4,0
	.align	1
.L673:
	li	s3,1
	.align	1
.L440:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L476
	lui	a7,%hi(.LC38)
	li	a3,8192
	li	a1,40960
	addi	a7,a7,%lo(.LC38)
	li	a6,0
	li	a5,2000
	addi	a3,a3,1808
	li	a4,0
	addi	a1,a1,-960
	li	a2,0
	call	StiaticTime_GetEndTime
	.align	1
.L476:
	lw	a1,-528(s0)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,2
	bne	a1,zero,.L477
	bgtu	a5,a4,.L425
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1447
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC39)
	addi	a0,a0,%lo(.LC39)
	.align	1
.L681:
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L425
	.align	1
.L465:
	bnec	s4,1,.L467
	.align	1
.L553:
	lw	a2,-444(s0)
	addi	a3,a1,2
	lw	a1,-448(s0)
	li	a0,256
	addi	a5,a5,2
	addi	a2,a2,2
	addi	a1,a1,2
	rem	a5,a5,a0
	li	s11,1
	rem	a3,a3,a0
	sw	a5,-456(s0)
	sw	a5,1548(a4)
	rem	a1,a1,a0
	sw	a3,-452(s0)
	sw	a3,1552(a4)
	rem	a2,a2,a0
	sw	a1,-448(s0)
	sw	a2,-444(s0)
	j	.L684
	.align	1
.L460:
	lw	a3,1564(a4)
	bnec	a3,1,.L468
	bnec	s11,1,.L434
	blt	a5,a1,.L469
	sub	a3,a5,a1
	li	a2,8
	ble	a3,a2,.L470
	.align	1
.L469:
	sw	a1,1552(a4)
	j	.L683
	.align	1
.L468:
	bnec	s4,1,.L471
	bne	s11,zero,.L472
	sw	a5,1548(a4)
	li	s3,0
	sw	zero,344(s10)
	j	.L440
	.align	1
.L471:
	bnec	s11,1,.L473
	.align	1
.L550:
	li	a5,1
	sw	a1,1552(a4)
	sw	a5,344(s10)
	j	.L682
	.align	1
.L474:
	bne	s3,zero,.L564
	sw	a5,1548(a4)
	j	.L672
	.align	1
.L473:
	lw	a1,-524(s0)
	bnec	a1,1,.L565
	lw	a1,-520(s0)
	bnec	a1,1,.L566
	lw	a5,344(s10)
	addi	a5,a5,1
	bgt	a5,a1,.L475
	sw	a5,344(s10)
	.align	1
.L434:
	lui	s4,%hi(.LANCHOR0+244)
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	lw	s8,-560(s0)
	addi	a1,s10,432
	addi	s4,s4,%lo(.LANCHOR0+244)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lui	s6,%hi(.LC0)
	lui	s7,%hi(.LC7)
	sw	a1,-528(s0)
	.align	1
.L519:
	lw	s3,0(s8)
	beq	s3,zero,.L571
	lw	a5,12(s3)
	lw	s9,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bne	a5,zero,.L507
	li	a5,2
	bgtu	s9,a5,.L506
	lw	a1,8(s5)
	li	a4,1581
	mv	a3,s4
	addi	a2,s6,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC43)
	addi	a0,a0,%lo(.LC43)
	.align	1
.L679:
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L506:
	lw	a1,-528(s0)
	addi	s8,s8,4
	bne	a1,s8,.L572
	bne	s11,zero,.L520
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L425
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1656
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	j	.L681
	.align	1
.L475:
	sw	zero,344(s10)
	j	.L434
	.align	1
.L564:
	mv	s3,s7
	j	.L672
	.align	1
.L477:
	bgtu	a5,a4,.L479
	lw	a1,8(s5)
	lui	a0,%hi(.LC7)
	li	a4,1450
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a3,-520(s0)
	lw	a2,-524(s0)
	lui	a0,%hi(.LC40)
	addi	a0,a0,%lo(.LC40)
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L479:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	sw	s11,-556(s0)
	lw	a0,1600(a5)
	beq	a0,zero,.L453
	addi	a0,a0,96
	call	StiaticTime_GetStartTime
	.align	1
.L453:
	lea.d	a2,s10,s3
	mv	a5,s9
	li	s11,0
	sw	a2,-552(s0)
	sw	zero,-532(s0)
	.align	1
.L504:
	lw	a2,-552(s0)
	lw	s9,348(a2)
	bne	s9,zero,.L480
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,2
	mv	s9,a5
	bgtu	a3,a4,.L481
	lw	a1,8(s5)
	lui	a5,%hi(.LC7)
	addi	a2,s6,%lo(.LC0)
	li	a4,1456
	mv	a3,s8
	addi	a0,a5,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC41)
	lw	a2,-532(s0)
	mv	a1,s3
	addi	a0,a0,%lo(.LC41)
	call	PRINTK_FLOAT
	.align	1
.L676:
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L481:
	lw	a2,-552(s0)
	addi	a2,a2,4
	sw	a2,-552(s0)
	lw	a2,-532(s0)
	bnec	a2,1,.L570
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L505
	lui	a7,%hi(.LC50)
	li	a5,4096
	addi	a7,a7,%lo(.LC50)
	li	a6,0
	addi	a5,a5,-1996
	li	a3,1000
	li	a4,0
	li	a1,1000
	li	a2,0
	addi	a0,a0,96
	call	StiaticTime_GetEndTime
	.align	1
.L505:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L434
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1570
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC46)
	addi	a0,a0,%lo(.LC46)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L434
	.align	1
.L559:
	mv	s3,s7
	sw	s11,-556(s0)
	j	.L453
	.align	1
.L570:
	li	a1,1
	mv	a5,s9
	sw	a1,-532(s0)
	j	.L504
	.align	1
.L480:
	lw	a1,-532(s0)
	bnec	a1,1,.L482
	bne	s11,zero,.L482
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,3
	mv	s9,a5
	bgtu	a3,a4,.L481
	lui	a0,%hi(.LC42)
	lw	a1,12(s5)
	li	a4,1460
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a0,%lo(.LC42)
	.align	1
.L678:
	call	printk
	j	.L481
	.align	1
.L482:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a5,364(a5)
	beq	a5,zero,.L483
	lw	a4,408(a5)
	lw	a2,-532(s0)
	bne	a4,a2,.L483
	lw	a4,372(a5)
	lw	a0,376(a5)
	lw	a4,12(a4)
	jalr	a4
	mv	s7,a0
	bnec	a0,1,.L483
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,364(a5)
	sw	a5,-564(s0)
	lw	a4,12(a0)
	beq	a4,zero,.L484
	call	CheckRegConfIsReady
	li	a4,-1
	lw	a5,-564(s0)
	bne	a0,a4,.L485
	.align	1
.L484:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L483
	lui	a5,%hi(.LC7)
	lw	a1,8(s5)
	li	a4,1469
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC65)
	addi	a0,a0,%lo(.LC65)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L483:
	lw	a5,12(s9)
	bne	a5,zero,.L486
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L481
	lui	a5,%hi(.LC7)
	lw	a1,8(s5)
	li	a4,1478
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC43)
	addi	a0,a0,%lo(.LC43)
	.align	1
.L677:
	call	PRINTK_FLOAT
	j	.L676
	.align	1
.L485:
	lw	a4,420(s9)
	sw	s7,548(a4)
	lw	s9,364(a5)
	lw	a5,420(s9)
	sw	s7,548(a5)
	j	.L483
	.align	1
.L486:
	mv	a0,s9
	call	CheckRegConfIsReady
	li	a5,-1
	bne	a0,a5,.L487
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L481
	lui	a5,%hi(.LC7)
	lw	a1,8(s5)
	li	a4,1483
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC44)
	addi	a0,a0,%lo(.LC44)
	j	.L677
	.align	1
.L487:
	lw	a5,420(s9)
	lw	a4,544(a5)
	bnec	a4,1,.L488
	bne	s3,zero,.L488
	lw	a2,528(a5)
	lw	a4,-456(s0)
	addi	a3,a2,1
	li	a1,256
	rem	a3,a3,a1
	bne	a2,a4,.L668
	.align	1
.L675:
	lw	a4,420(s9)
	li	a6,256
	lw	a5,528(a4)
	lw	a3,-456(s0)
	addi	a5,a5,1
	lw	s7,%lo(pVcsGloblaCxt)(s1)
	rem	a5,a5,a6
	bgt	a5,a3,.L491
	sw	a3,528(a4)
	.align	1
.L488:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a4,1584(a5)
	beq	a4,zero,.L492
	bne	s3,zero,.L492
	lw	a4,420(s9)
	lw	a3,1548(a5)
	sw	a3,528(a4)
	lw	a4,420(s9)
	li	a3,1
	sw	a3,544(a4)
	sw	zero,1584(a5)
	.align	1
.L492:
	lw	a4,1588(a5)
	beq	a4,zero,.L493
	bnec	s3,1,.L493
	lw	a4,420(s9)
	lw	a3,1552(a5)
	sw	a3,528(a4)
	lw	a4,420(s9)
	sw	s3,544(a4)
	sw	zero,1588(a5)
	.align	1
.L493:
	lw	a3,420(s9)
	lw	a5,532(a3)
	bnec	a5,2,.L494
	lw	a5,520(a3)
	beqc	a5,19,.L494
	lw	a5,584(a3)
	beq	a5,zero,.L494
	lw	a4,424(s9)
	li	a5,143360
	lw	a2,84(a4)
	addi	a5,a5,528
	bne	a2,a5,.L494
	lw	a5,-536(s0)
	lw	a2,408(s9)
	lw	a1,404(s9)
	lw	a0,-516(s0)
	call	getCsiBkCurInfo
	lw	a5,24(a0)
	bne	a5,zero,.L494
	beqc	s11,1,.L434
	lw	s11,-556(s0)
	mv	s7,s3
	j	.L451
	.align	1
.L491:
	lw	a0,-516(s0)
	li	a2,640
	li	a1,0
	call	memset
	lw	a5,328(s7)
	lw	a2,-516(s0)
	lw	a0,112(a5)
	lw	a1,332(s7)
	call	CdcGetCsiOnlineInfo.isra.0
	li	a2,40
	li	a1,0
	addi	a0,s0,-456
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a2,-516(s0)
	lw	a4,328(a5)
	lw	a1,332(a5)
	lw	a0,116(a4)
	addi	a3,s0,-456
	call	CdcGetCsiBkCurInfo.isra.0
	j	.L675
	.align	1
.L668:
	bne	a4,a3,.L488
	sw	a4,528(a5)
	j	.L488
	.align	1
.L494:
	lw	a5,372(s9)
	lw	a0,376(s9)
	lw	a5,0(a5)
	jalr	a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bnec	a0,1,.L495
	li	a5,3
	bgtu	a4,a5,.L481
	lui	a0,%hi(.LC45)
	lw	a1,12(s5)
	li	a4,1524
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a0,%lo(.LC45)
	j	.L678
	.align	1
.L495:
	li	a5,2
	bgtu	a4,a5,.L496
	lui	a5,%hi(.LC7)
	lw	a1,8(s5)
	li	a4,1527
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lui	a1,%hi(.LC46)
	addi	a0,a1,%lo(.LC46)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L496:
	mv	a0,s9
	call	chooseNewestRegConf
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	mv	s7,a0
	li	a5,2
	bne	a0,zero,.L497
	bgtu	a4,a5,.L481
	lui	a5,%hi(.LC7)
	lw	a1,8(s5)
	li	a4,1532
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC47)
	addi	a0,a0,%lo(.LC47)
	j	.L677
	.align	1
.L497:
	bgtu	a4,a5,.L498
	lui	a5,%hi(.LC7)
	lw	a1,8(s5)
	li	a4,1536
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lw	a3,44(s7)
	lw	a2,36(s7)
	lw	a1,400(s9)
	lui	a0,%hi(.LC48)
	addi	a0,a0,%lo(.LC48)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L498:
	lw	a5,40(s7)
	bnec	a5,1,.L499
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,3
	bgtu	a4,a5,.L499
	lw	a4,8(s9)
	lw	a7,44(s7)
	lw	a6,36(s7)
	lw	a5,400(s9)
	lui	a0,%hi(.LC49)
	sw	a4,0(sp)
	lw	a1,12(s5)
	li	a4,1541
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a0,%lo(.LC49)
	call	printk
	.align	1
.L499:
	lw	a0,124(s7)
	li	a2,352
	li	a1,0
	call	memset
	lw	s11,124(s7)
	call	getNowUs
	sw	a0,8(s11)
	lw	a0,-544(s0)
	sw	a1,12(s11)
	mv	a1,s7
	call	enqueue
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L500
	lui	a5,%hi(.LC7)
	lw	a1,8(s5)
	li	a4,1549
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lui	a2,%hi(.LC46)
	addi	a0,a2,%lo(.LC46)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L500:
	lw	a5,372(s9)
	lw	a0,376(s9)
	lw	a5,4(a5)
	li	a2,0
	mv	a1,s7
	jalr	a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L501
	lui	a5,%hi(.LC7)
	lw	a1,8(s5)
	li	a4,1553
	mv	a3,s8
	addi	a2,s6,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lui	a1,%hi(.LC46)
	addi	a0,a1,%lo(.LC46)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L501:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a5,1564(a5)
	bnec	a5,1,.L502
	addi	a2,s0,-456
	addi	a1,s0,-500
	mv	a0,s7
	call	updateOnlineInfoFromCsiImageStitching.isra.0
	.align	1
.L503:
	mv	a1,s7
	mv	a0,s9
	call	dumpRegInfo.isra.0
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a2,64(s7)
	lw	a1,56(s7)
	lw	a0,336(a5)
	li	s11,1
	call	__EncAdapterMemFlushCache
	j	.L481
	.align	1
.L502:
	lw	a3,-536(s0)
	lw	a2,-516(s0)
	addi	a1,s0,-500
	mv	a0,s7
	call	updateOnlineInfoFromCsi.isra.0
	j	.L503
	.align	1
.L554:
	li	s11,0
	sw	zero,-520(s0)
	sw	zero,-524(s0)
	j	.L434
	.align	1
.L565:
	lw	s11,-524(s0)
	j	.L434
	.align	1
.L566:
	lw	s11,-520(s0)
	j	.L434
	.align	1
.L572:
	mv	s9,s3
	j	.L519
	.align	1
.L507:
	mv	a0,s3
	call	CheckRegConfIsReady
	li	a5,-1
	bne	a0,a5,.L508
	li	a5,2
	bgtu	s9,a5,.L506
	lw	a1,8(s5)
	li	a4,1585
	mv	a3,s4
	addi	a2,s6,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC44)
	addi	a0,a0,%lo(.LC44)
	j	.L679
	.align	1
.L508:
	li	a2,352
	li	a1,0
	addi	a0,s0,-416
	call	memset
	li	a5,2
	bgtu	s9,a5,.L509
	lw	a1,8(s5)
	li	a4,1591
	mv	a3,s4
	addi	a2,s6,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lw	a1,416(s3)
	lui	a0,%hi(.LC66)
	addi	a0,a0,%lo(.LC66)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L509:
	lw	a0,416(s3)
	addi	a1,s0,-416
	call	VencFbmRequestValidBuffer
	beq	a0,zero,.L510
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L506
	lw	a1,8(s5)
	li	a4,1594
	mv	a3,s4
	addi	a2,s6,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC67)
	addi	a0,a0,%lo(.LC67)
	j	.L679
	.align	1
.L510:
	lw	a5,-396(s0)
	lw	a2,-540(s0)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	sub	a5,a5,a2
	sw	a5,-396(s0)
	lw	a5,-392(s0)
	sub	a5,a5,a2
	sw	a5,-392(s0)
	li	a5,2
	bgtu	a4,a5,.L512
	lw	a1,8(s5)
	li	a4,1600
	mv	a3,s4
	addi	a2,s6,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lw	a3,-540(s0)
	lw	a2,-392(s0)
	lw	a1,-396(s0)
	lui	a0,%hi(.LC68)
	addi	a0,a0,%lo(.LC68)
	call	PRINTK_FLOAT
	lui	s9,%hi(.LC9)
	addi	a0,s9,%lo(.LC9)
	call	printk
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L512
	lw	a1,8(s5)
	li	a4,1602
	mv	a3,s4
	addi	a2,s6,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lw	a1,372(s3)
	lui	a0,%hi(.LC69)
	addi	a0,a0,%lo(.LC69)
	call	PRINTK_FLOAT
	addi	a0,s9,%lo(.LC9)
	call	printk
	.align	1
.L512:
	lw	a5,372(s3)
	lw	a0,376(s3)
	lw	a5,0(a5)
	jalr	a5
	bnec	a0,1,.L514
	lw	a0,416(s3)
	addi	a1,s0,-416
	call	VencFbmReturnValidBuffer
	lw	a5,364(s3)
	lw	a0,368(s3)
	lw	a5,0(a5)
	addi	a2,s0,-416
	li	a1,2
	jalr	a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L506
	lw	a1,8(s5)
	li	a4,1611
	mv	a3,s4
	addi	a2,s6,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC70)
	addi	a0,a0,%lo(.LC70)
	j	.L679
	.align	1
.L514:
	mv	a0,s3
	call	chooseNewestRegConf
	mv	s9,a0
	bne	a0,zero,.L515
	lw	a0,416(s3)
	addi	a1,s0,-416
	call	VencFbmReturnValidBuffer
	lw	a5,364(s3)
	lw	a0,368(s3)
	lw	a5,0(a5)
	addi	a2,s0,-416
	li	a1,10
	jalr	a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L516
	lw	a1,8(s5)
	li	a4,1623
	mv	a3,s4
	addi	a2,s6,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L516:
	lw	a0,%lo(pVcsGloblaCxt)(s1)
	addi	a0,a0,4
	call	mutex_unlock
	j	.L506
	.align	1
.L515:
	mv	a1,a0
	lw	a0,-544(s0)
	call	enqueue
	lw	a0,%lo(pVcsGloblaCxt)(s1)
	addi	a0,a0,4
	call	mutex_unlock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L517
	lw	a1,8(s5)
	li	a4,1630
	mv	a3,s4
	addi	a2,s6,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lw	a3,36(s9)
	lw	a4,48(s9)
	lw	a2,40(s9)
	lw	a1,400(s3)
	lui	a0,%hi(.LC71)
	addi	a0,a0,%lo(.LC71)
	addi	a3,a3,-1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L517:
	lw	a5,40(s9)
	bnec	a5,1,.L518
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,3
	bgtu	a4,a5,.L518
	lw	a6,36(s9)
	li	a7,30
	addi	a6,a6,-1
	rem	a7,a6,a7
	lui	a0,%hi(.LC72)
	lw	a5,400(s3)
	lw	a1,12(s5)
	li	a4,1641
	mv	a3,s4
	addi	a2,s6,%lo(.LC0)
	addi	a0,a0,%lo(.LC72)
	seqz	a7,a7
	call	printk
	.align	1
.L518:
	lw	a0,124(s9)
	li	a2,352
	addi	a1,s0,-416
	call	memcpy
	lw	a5,372(s3)
	lw	a0,376(s3)
	lw	a5,4(a5)
	addi	a2,s0,-416
	mv	a1,s9
	jalr	a5
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	mv	a1,s9
	mv	a0,s3
	lw	s11,336(a5)
	call	dumpRegInfo.isra.0
	lw	a2,64(s9)
	lw	a1,56(s9)
	mv	a0,s11
	call	__EncAdapterMemFlushCache
	li	s11,1
	j	.L506
	.align	1
.L571:
	mv	s3,s9
	j	.L506
	.align	1
.L520:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L522
	addi	a0,a0,192
	call	StiaticTime_GetStartTime
	.align	1
.L522:
	lw	a0,-544(s0)
	mv	a1,s3
	call	updateRegConfToVcu_new.constprop.0.isra.0
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L523
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1664
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a1,8(s3)
	lui	a0,%hi(.LC51)
	addi	a0,a0,%lo(.LC51)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L523:
	lw	a5,8(s3)
	addi	a5,a5,1
	sw	a5,8(s3)
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L524
	lui	a7,%hi(.LC52)
	li	a5,4096
	addi	a7,a7,%lo(.LC52)
	li	a6,0
	addi	a5,a5,-1896
	li	a3,500
	li	a4,0
	li	a1,500
	li	a2,0
	addi	a0,a0,192
	call	StiaticTime_GetEndTime
	.align	1
.L524:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L525
	addi	a0,a0,288
	call	StiaticTime_GetStartTime
	.align	1
.L525:
	lw	s4,%lo(pVcsGloblaCxt)(s1)
	lw	a5,1572(s4)
	bne	a5,zero,.L526
	lw	a5,1564(s4)
	beq	a5,zero,.L526
	lw	a0,-516(s0)
	li	a2,640
	li	a1,0
	lw	s5,-452(s0)
	call	memset
	lw	a5,328(s4)
	lw	a2,-516(s0)
	lw	a0,112(a5)
	lw	a1,332(s4)
	call	CdcGetCsiOnlineInfo.isra.0
	li	a2,40
	li	a1,0
	addi	a0,s0,-456
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a2,-516(s0)
	lw	a4,328(a5)
	lw	a1,332(a5)
	lw	a0,116(a4)
	addi	a3,s0,-456
	call	CdcGetCsiBkCurInfo.isra.0
	lw	a5,-452(s0)
	li	a4,256
	rem	a5,a5,a4
	bne	s5,a5,.L526
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a4,a5,.L527
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC73)
	lw	a1,20(a5)
	li	a4,1685
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC73)
	call	printk
	.align	1
.L527:
	li	a2,40
	li	a1,0
	addi	a0,s0,-496
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	addi	a1,s0,-496
	lw	a0,1480(a5)
	call	vcuGetFinishGroupStatus
	li	a1,9
	addi	a0,s0,-496
	call	processFinishGroup.isra.0
	j	.L425
	.align	1
.L526:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1480(a5)
	call	vcuTrigger
	call	getNowUs
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	sw	a0,-528(s0)
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,28(a4)
	mv	s9,a1
	li	a1,1
	jalr	a4
	mv	s5,a0
	call	getNowUs
	lw	a2,-528(s0)
	sub	s4,a1,s9
	sub	s6,a0,a2
	sgtu	a5,s6,a0
	sub	s4,s4,a5
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	mv	s7,a0
	lw	a0,1600(a5)
	mv	s8,a1
	beq	a0,zero,.L528
	lui	a7,%hi(.LC53)
	li	a5,4096
	li	a3,4096
	li	a1,16384
	addi	a7,a7,%lo(.LC53)
	li	a6,0
	addi	a5,a5,-1796
	addi	a3,a3,904
	li	a4,0
	addi	a1,a1,-1384
	li	a2,0
	addi	a0,a0,288
	call	StiaticTime_GetEndTime
	.align	1
.L528:
	lw	a5,8(s3)
	li	a4,30
	rem	a4,a5,a4
	bne	a4,zero,.L529
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,3
	bgtu	a3,a4,.L529
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC54)
	lw	a1,12(a1)
	mv	a6,s6
	mv	a7,s4
	li	a4,1706
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC54)
	call	printk
	.align	1
.L529:
	beq	s5,zero,.L530
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	li	s5,12
	bgtu	a4,a5,.L530
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC55)
	lw	a1,24(a5)
	li	a4,1710
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC55)
	call	printk
	.align	1
.L530:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L531
	addi	a0,a0,384
	call	StiaticTime_GetStartTime
	.align	1
.L531:
	lw	s11,%lo(pVcsGloblaCxt)(s1)
	lw	a5,1572(s11)
	bnec	a5,1,.L532
	lw	a0,-516(s0)
	li	a2,640
	li	a1,0
	call	memset
	lw	a5,328(s11)
	lw	a1,332(s11)
	lw	a0,112(a5)
	lw	a2,-516(s0)
	call	CdcGetCsiOnlineInfo.isra.0
	li	a2,40
	li	a1,0
	addi	a0,s0,-456
	lw	s11,-452(s0)
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a2,-516(s0)
	lw	a4,328(a5)
	lw	a1,332(a5)
	lw	a0,116(a4)
	addi	a3,s0,-456
	call	CdcGetCsiBkCurInfo.isra.0
	lw	a5,-456(s0)
	li	a4,256
	beq	a5,a4,.L533
	lw	a5,-452(s0)
	bne	a5,a4,.L534
	.align	1
.L533:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	li	s5,9
	bgtu	a4,a5,.L532
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC56)
	lw	a1,20(a5)
	li	a4,1727
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC56)
	.align	1
.L680:
	call	printk
	.align	1
.L532:
	li	a2,40
	li	a1,0
	addi	a0,s0,-496
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	addi	a1,s0,-496
	lw	a0,1480(a5)
	call	vcuGetFinishGroupStatus
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L535
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1735
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a4,-484(s0)
	lw	a3,-492(s0)
	lw	a2,-488(s0)
	lw	a1,-496(s0)
	lui	a0,%hi(.LC58)
	addi	a0,a0,%lo(.LC58)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L535:
	lw	a2,-528(s0)
	lw	a4,-488(s0)
	lw	a5,-492(s0)
	sw	a2,-480(s0)
	sw	s9,-476(s0)
	sw	s7,-472(s0)
	sw	s8,-468(s0)
	sw	s6,-464(s0)
	sw	s4,-460(s0)
	bleu	a4,a5,.L536
	lw	a4,420(s3)
	lw	a5,588(a4)
	addi	a5,a5,1
	sw	a5,588(a4)
	.align	1
.L536:
	mv	a1,s5
	addi	a0,s0,-496
	call	processFinishGroup.isra.0
	lw	a6,-488(s0)
	lw	a7,-492(s0)
	bne	a6,a7,.L537
	lw	a5,-484(s0)
	li	a4,1073741824
	addi	a4,a4,4
	and	a5,a5,a4
	beq	a5,zero,.L538
	.align	1
.L537:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	s8,5
	bgtu	a5,s8,.L540
	lw	a5,-484(s0)
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	sw	a5,0(sp)
	lui	a3,%hi(.LANCHOR0+244)
	lw	a5,-496(s0)
	lw	a1,20(s5)
	lui	s7,%hi(.LC0)
	lui	a0,%hi(.LC59)
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,s7,%lo(.LC0)
	li	a4,1751
	addi	a0,a0,%lo(.LC59)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lui	a2,%hi(.LANCHOR0+244)
	addi	a3,a2,%lo(.LANCHOR0+244)
	bgtu	a5,s8,.L540
	lui	a0,%hi(.LC60)
	lw	a5,8(s3)
	lw	a1,20(s5)
	mv	a6,s6
	mv	a7,s4
	li	a4,1756
	addi	a2,s7,%lo(.LC0)
	addi	a0,a0,%lo(.LC60)
	call	printk
	.align	1
.L540:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lui	a1,%hi(.LC61)
	lw	a0,1496(a5)
	addi	a1,a1,%lo(.LC61)
	call	EncAdapterPrintTopVEReg
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1492(a5)
	call	EncAdapterPrintVcuReg
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,16(a4)
	jalr	a4
	.align	1
.L538:
	lw	a2,-524(s0)
	bnec	a2,1,.L543
	lw	a1,-520(s0)
	bnec	a1,1,.L543
	lw	a5,344(s10)
	addi	a5,a5,1
	bgt	a5,a1,.L545
	sw	a5,344(s10)
	.align	1
.L543:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L546
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1770
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC62)
	addi	a0,a0,%lo(.LC62)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L546:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L425
	lui	a7,%hi(.LC63)
	li	a5,4096
	addi	a7,a7,%lo(.LC63)
	li	a6,0
	addi	a5,a5,-1696
	li	a3,1000
	li	a4,0
	li	a1,1000
	li	a2,0
	addi	a0,a0,384
	call	StiaticTime_GetEndTime
	j	.L425
	.align	1
.L534:
	ble	s11,a5,.L532
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	li	s5,9
	bgtu	a4,a5,.L532
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+244)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC57)
	lw	a1,20(a5)
	li	a4,1730
	addi	a3,a3,%lo(.LANCHOR0+244)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC57)
	j	.L680
	.align	1
.L545:
	sw	zero,344(s10)
	j	.L543
	.align	1
.L458:
	beq	s4,zero,.L459
	addi	a2,a2,-1
	sw	a2,1576(a4)
	li	a2,1000
	sw	a5,1548(a4)
	sw	a1,1552(a4)
	sw	a2,-528(s0)
	.align	1
.L671:
	li	s11,0
	li	s4,0
	j	.L451
	.align	1
.L470:
	bnec	s4,1,.L550
	.align	1
.L472:
	lw	s3,344(s10)
	bnec	s3,1,.L474
	sw	a1,1552(a4)
	.align	1
.L672:
	li	s11,1
	li	s4,1
	j	.L440
	.align	1
.L463:
	beq	s11,zero,.L551
	addi	a3,a1,1
	rem	a3,a3,a2
	bne	a5,a3,.L467
	addi	a3,a1,2
	rem	a3,a3,a2
	sw	a3,-452(s0)
	lw	a3,-444(s0)
	addi	a3,a3,2
	rem	a2,a3,a2
	sw	a2,-444(s0)
	.align	1
.L467:
	lw	a3,-452(s0)
	sw	a5,1548(a4)
	sw	a3,1552(a4)
	.align	1
.L682:
	li	s11,1
	j	.L674
	.align	1
.L464:
	bne	s11,zero,.L553
	.align	1
.L466:
	lw	a3,-448(s0)
	li	a1,256
	addi	a2,a5,1
	addi	a3,a3,1
	rem	a2,a2,a1
	li	s11,0
	sw	a5,1548(a4)
	rem	a3,a3,a1
	sw	a2,-452(s0)
	sw	a2,1552(a4)
	sw	a3,-444(s0)
	.align	1
.L684:
	li	s4,1
	j	.L673
	.size	doToghterlineEncode.isra.0, .-doToghterlineEncode.isra.0
	.section	.rodata.str1.4
	.align	2
.LC74:
	.string	"break for loop, i = %d"
	.align	2
.LC75:
	.string	"nEncodeFrameCnt[%d] > nMaxEncodeFrameNum[%d]"
	.align	2
.LC76:
	.string	"*** nCodingType = %d"
	.align	2
.LC77:
	.string	"chID[%d], wait for interrupt start, nEncodeCnt = %d"
	.align	2
.LC78:
	.string	"%s: %s <%s:%u>: chID[%d], wait for interrupt finish, nEncodeCnt = %d, time = %lld\n"
	.align	2
.LC79:
	.string	"chID[%d], wait for interrupt finish, nEncodeCnt = %d, time = %lld"
	.align	2
.LC80:
	.string	"nCodecType = %d, bIsMainFrame = %d"
	.text
	.align	1
	.type	doOfflineEncode.isra.0, @function
doOfflineEncode.isra.0:
	addi	sp,sp,-592
	sw	s0,584(sp)
	sw	s1,580(sp)
	addi	s0,sp,592
	sw	s3,572(sp)
	sw	s4,568(sp)
	sw	ra,588(sp)
	sw	s2,576(sp)
	sw	s5,564(sp)
	sw	s6,560(sp)
	sw	s7,556(sp)
	sw	s8,552(sp)
	sw	s9,548(sp)
	sw	s10,544(sp)
	sw	s11,540(sp)
	lui	s4,%hi(pVcsGloblaCxt)
	lw	s1,%lo(pVcsGloblaCxt)(s4)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a0,336(s1)
	sw	s1,-536(s0)
	call	__EncAdapterMemGetVeAddrOffset
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	sw	a0,-540(s0)
	bgtu	a4,a5,.L686
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+264)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1798
	addi	a3,a3,%lo(.LANCHOR0+264)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC33)
	addi	a0,a0,%lo(.LC33)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L686:
	lui	a5,%hi(.LANCHOR0+264)
	lw	s1,-536(s0)
	addi	s7,a5,%lo(.LANCHOR0+264)
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a3,s1,368
	addi	s8,a5,%lo(CDC_LOG_LEVEL_NAME)
	sw	a3,-548(s0)
	sw	zero,-552(s0)
	sw	zero,-532(s0)
	.align	1
.L750:
	lw	a3,-548(s0)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lw	s1,0(a3)
	bne	s1,zero,.L687
	li	a4,2
	bgtu	a5,a4,.L688
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1804
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a1,-532(s0)
	lui	a0,%hi(.LC74)
	addi	a0,a0,%lo(.LC74)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L688:
	lw	s1,-536(s0)
	lw	a3,-552(s0)
	lw	a5,432(s1)
	bne	a5,a3,.L689
	.align	1
.L751:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L685
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+264)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,2011
	addi	a3,a3,%lo(.LANCHOR0+264)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC62)
	addi	a0,a0,%lo(.LC62)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L685
	.align	1
.L687:
	lw	a3,-552(s0)
	lw	a4,12(s1)
	addi	a3,a3,1
	sw	a3,-552(s0)
	bne	a4,zero,.L754
	li	a4,2
	bgtu	a5,a4,.L689
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1815
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC43)
	addi	a0,a0,%lo(.LC43)
	.align	1
.L789:
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L689:
	lw	s1,-532(s0)
	addi	s1,s1,1
	sw	s1,-532(s0)
	lw	s1,-548(s0)
	addi	s1,s1,4
	sw	s1,-548(s0)
	lw	s1,-532(s0)
	bnec	s1,16,.L750
	j	.L751
	.align	1
.L754:
	sw	zero,-544(s0)
	.align	1
.L692:
	lw	a3,-544(s0)
	lw	s2,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	addi	a3,a3,1
	sw	a3,-544(s0)
	bnec	a3,3,.L693
	li	a5,2
	bgtu	s2,a5,.L694
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1828
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC75)
	addi	a0,a0,%lo(.LC75)
	li	a2,2
	li	a1,3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L694:
	lw	a5,%lo(pVcsGloblaCxt)(s4)
	lw	a5,1512(a5)
	bnec	a5,1,.L689
	.align	1
.L685:
	lw	ra,588(sp)
	lw	s0,584(sp)
	lw	s1,580(sp)
	lw	s2,576(sp)
	lw	s3,572(sp)
	lw	s4,568(sp)
	lw	s5,564(sp)
	lw	s6,560(sp)
	lw	s7,556(sp)
	lw	s8,552(sp)
	lw	s9,548(sp)
	lw	s10,544(sp)
	lw	s11,540(sp)
	addi	sp,sp,592
	jr	ra
	.align	1
.L693:
	mv	a0,s1
	call	CheckRegConfIsReady
	li	a5,-1
	bne	a0,a5,.L697
	li	a5,2
	bgtu	s2,a5,.L689
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1836
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC44)
	addi	a0,a0,%lo(.LC44)
	j	.L789
	.align	1
.L697:
	li	a2,352
	li	a1,0
	addi	a0,s0,-416
	call	memset
	li	a5,2
	bgtu	s2,a5,.L699
	lui	a5,%hi(.LC7)
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	li	a4,1842
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lw	a1,416(s1)
	lui	a0,%hi(.LC66)
	addi	a0,a0,%lo(.LC66)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L699:
	lw	a0,416(s1)
	addi	a1,s0,-416
	call	VencFbmRequestValidBuffer
	beq	a0,zero,.L700
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L689
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1847
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC67)
	addi	a0,a0,%lo(.LC67)
	j	.L789
	.align	1
.L700:
	lw	a5,-396(s0)
	lw	a3,-540(s0)
	li	s5,2
	sub	a5,a5,a3
	sw	a5,-396(s0)
	lw	a5,-392(s0)
	sub	a5,a5,a3
	sw	a5,-392(s0)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a5,s5,.L702
	lui	a5,%hi(.LC7)
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	addi	a0,a5,%lo(.LC7)
	li	a4,1853
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	call	printk
	lw	a3,-540(s0)
	lw	a2,-392(s0)
	lw	a1,-396(s0)
	lui	a0,%hi(.LC68)
	addi	a0,a0,%lo(.LC68)
	call	PRINTK_FLOAT
	lui	s2,%hi(.LC9)
	addi	a0,s2,%lo(.LC9)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a5,s5,.L702
	lui	a5,%hi(.LC7)
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	li	a4,1855
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lw	a1,372(s1)
	lui	a0,%hi(.LC69)
	addi	a0,a0,%lo(.LC69)
	call	PRINTK_FLOAT
	addi	a0,s2,%lo(.LC9)
	call	printk
	.align	1
.L702:
	lw	a5,372(s1)
	lw	a0,376(s1)
	lw	a5,0(a5)
	jalr	a5
	beqc	a0,1,.L782
	li	s11,1103163392
	.align	1
.L704:
	lw	a0,%lo(pVcsGloblaCxt)(s4)
	addi	a0,a0,4
	call	mutex_lock
	lw	s5,%lo(pVcsGloblaCxt)(s4)
	li	a5,0
	addi	a4,s5,16
	.align	1
.L708:
	lw	a3,0(a4)
	bne	a3,zero,.L705
	li	a4,52
	mul	a5,a5,a4
	mv	a0,s1
	addi	a5,a5,16
	add	s5,s5,a5
	call	chooseNewestRegConf
	mv	s2,a0
	bne	a0,zero,.L783
	lw	a0,416(s1)
	addi	a1,s0,-416
	call	VencFbmReturnValidBuffer
	lw	a5,364(s1)
	lw	a0,368(s1)
	lw	a5,0(a5)
	addi	a2,s0,-416
	li	a1,10
	jalr	a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L710
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1898
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L710:
	lw	a0,%lo(pVcsGloblaCxt)(s4)
	addi	a0,a0,4
	call	mutex_unlock
	j	.L689
	.align	1
.L782:
	lw	a0,416(s1)
	addi	a1,s0,-416
	call	VencFbmReturnValidBuffer
	lw	a5,364(s1)
	lw	a0,368(s1)
	lw	a5,0(a5)
	addi	a2,s0,-416
	li	a1,2
	jalr	a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L689
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	li	a4,1866
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC70)
	addi	a0,a0,%lo(.LC70)
	j	.L789
	.align	1
.L705:
	addi	a5,a5,1
	addi	a4,a4,52
	bnec	a5,6,.L708
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a4,a5,.L753
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+264)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC34)
	lw	a1,24(a5)
	li	a4,1883
	addi	a3,a3,%lo(.LANCHOR0+264)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC34)
	call	printk
	.align	1
.L753:
	lw	a0,%lo(pVcsGloblaCxt)(s4)
	addi	a0,a0,4
	call	mutex_unlock
	j	.L685
	.align	1
.L783:
	mv	a1,a0
	mv	a0,s5
	call	enqueue
	lw	a0,%lo(pVcsGloblaCxt)(s4)
	lw	a3,52(s2)
	addi	a0,a0,4
	sw	a3,-572(s0)
	call	mutex_unlock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L711
	lui	a1,%hi(.LC0)
	addi	a2,a1,%lo(.LC0)
	lui	a5,%hi(.LC7)
	lw	a1,8(s8)
	li	a4,1906
	mv	a3,s7
	addi	a0,a5,%lo(.LC7)
	call	printk
	lw	a3,36(s2)
	lw	a4,48(s2)
	lw	a2,40(s2)
	lw	a1,400(s1)
	lui	a0,%hi(.LC71)
	addi	a0,a0,%lo(.LC71)
	addi	a3,a3,-1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L711:
	lw	a5,40(s2)
	bnec	a5,1,.L712
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L712
	lw	a6,36(s2)
	li	a7,30
	addi	a6,a6,-1
	rem	a7,a6,a7
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC72)
	lw	a5,400(s1)
	lw	a1,12(s8)
	li	a4,1919
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC72)
	seqz	a7,a7
	call	printk
	.align	1
.L712:
	lw	a5,372(s1)
	lw	a0,376(s1)
	lw	a5,4(a5)
	addi	a2,s0,-416
	mv	a1,s2
	jalr	a5
	lw	a5,%lo(pVcsGloblaCxt)(s4)
	lw	s9,420(s1)
	lw	a3,336(a5)
	lw	a5,632(s9)
	sw	a3,-564(s0)
	beq	a5,zero,.L713
	lw	a0,72(s2)
	li	a1,4096
	addi	a1,a1,-576
	lw	s6,56(s2)
	sw	zero,-516(s0)
	sw	zero,-512(s0)
	sw	zero,-508(s0)
	sw	zero,-504(s0)
	sw	zero,-500(s0)
	call	__kmalloc
	lw	a3,96(s2)
	lw	a2,72(s2)
	mv	a1,s6
	sw	a3,-560(s0)
	sw	a0,-556(s0)
	call	memcpy
	mv	s10,s6
	mv	a5,s6
	li	a1,0
	li	a2,0
	li	a6,0
	li	a0,0
	li	a3,0
	addi	a7,s11,-1424
	addi	t1,s11,-1420
	addi	t3,s11,-1284
	addi	t4,s11,-768
	li	t5,65536
	li	t6,3
	.align	1
.L714:
	lw	a4,-560(s0)
	bgtu	a4,a3,.L720
	beq	a6,zero,.L721
	sw	a0,-516(s0)
	.align	1
.L721:
	beq	a1,zero,.L722
	sw	a2,-512(s0)
	.align	1
.L722:
	lw	a3,-568(s0)
	addi	a4,s11,-1524
	addi	a5,a3,1
	lea.w	a5,s6,a5
	sw	a4,0(a5)
	li	a4,1
	sw	a4,4(a5)
	lw	a0,-564(s0)
	lw	a2,64(s2)
	lw	a1,56(s2)
	addi	a5,a3,3
	sw	a5,96(s2)
	call	__EncAdapterMemFlushCache
	mv	a1,s1
	mv	a0,s5
	call	updateRegConfToVcu_new.constprop.0.isra.0
	lw	a5,%lo(pVcsGloblaCxt)(s4)
	lw	a0,1480(a5)
	call	vcuTrigger
	lw	a5,%lo(pVcsGloblaCxt)(s4)
	li	a1,1
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,28(a4)
	jalr	a4
	li	a2,40
	li	a1,0
	addi	a0,s0,-456
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s4)
	addi	a1,s0,-456
	lw	a0,1480(a5)
	call	vcuGetFinishGroupStatus
	mv	a1,s2
	mv	a0,s5
	call	enqueue
	lw	a2,72(s2)
	lw	a1,-556(s0)
	mv	a0,s6
	call	memcpy
	lw	a3,-556(s0)
	beq	a3,zero,.L723
	mv	a0,a3
	call	kfree
	.align	1
.L723:
	lw	a3,-560(s0)
	li	a4,-134152192
	li	a1,4096
	sw	a3,96(s2)
	li	a2,0
	li	a3,0
	addi	ra,s11,-1424
	addi	s6,s11,-1416
	addi	t2,s11,-1412
	addi	a0,s11,-1408
	addi	a6,s11,-1480
	addi	a7,s11,-1536
	addi	t1,s11,-1532
	addi	t3,s11,-1516
	addi	t4,s11,-1492
	addi	a4,a4,-1
	addi	a1,a1,-1
	li	t5,-4096
	li	t6,2
	.align	1
.L724:
	lw	a5,-560(s0)
	bgtu	a5,a3,.L737
	.align	1
.L713:
	mv	a1,s2
	mv	a0,s1
	call	dumpRegInfo.isra.0
	lw	a2,64(s2)
	lw	a1,56(s2)
	lw	a0,-564(s0)
	li	s6,2
	call	__EncAdapterMemFlushCache
	mv	a1,s1
	mv	a0,s5
	call	updateRegConfToVcu_new.constprop.0.isra.0
	lw	a5,8(s1)
	addi	a5,a5,1
	sw	a5,8(s1)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a5,s6,.L739
	lui	a1,%hi(.LC0)
	lui	a5,%hi(.LC7)
	addi	a2,a1,%lo(.LC0)
	lw	a1,8(s8)
	addi	a0,a5,%lo(.LC7)
	li	a4,1940
	mv	a3,s7
	call	printk
	lw	a1,44(s2)
	lui	a0,%hi(.LC76)
	addi	a0,a0,%lo(.LC76)
	call	PRINTK_FLOAT
	lui	s5,%hi(.LC9)
	addi	a0,s5,%lo(.LC9)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a5,s6,.L739
	lui	a5,%hi(.LC7)
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	li	a4,1942
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lw	a2,8(s1)
	lw	a1,400(s1)
	lui	a0,%hi(.LC77)
	addi	a0,a0,%lo(.LC77)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC9)
	call	printk
	.align	1
.L739:
	lw	a5,%lo(pVcsGloblaCxt)(s4)
	lw	a0,1480(a5)
	call	vcuTrigger
	call	getNowUs
	lw	a5,%lo(pVcsGloblaCxt)(s4)
	sw	a0,-556(s0)
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,28(a4)
	sw	a1,-560(s0)
	li	a1,1
	jalr	a4
	mv	s9,a0
	call	getNowUs
	lw	a3,-556(s0)
	sw	a1,-564(s0)
	sub	s6,a0,a3
	mv	a3,a1
	lw	a1,-560(s0)
	sgtu	a5,s6,a0
	lw	a6,8(s1)
	sub	s5,a3,a1
	sub	s5,s5,a5
	li	a5,30
	rem	a5,a6,a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	mv	s10,a0
	bne	a5,zero,.L741
	li	a5,3
	bgtu	a4,a5,.L742
	lw	a5,400(s1)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC78)
	lw	a1,12(s8)
	li	a4,1959
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC78)
	sw	s6,0(sp)
	sw	s5,4(sp)
	call	printk
	.align	1
.L742:
	beq	s9,zero,.L743
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	li	s9,12
	bgtu	a4,a5,.L743
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC55)
	lw	a1,24(s8)
	li	a4,1970
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC55)
	call	printk
	.align	1
.L743:
	li	a2,40
	li	a1,0
	addi	a0,s0,-496
	call	memset
	lw	a5,%lo(pVcsGloblaCxt)(s4)
	addi	a1,s0,-496
	lw	a0,1480(a5)
	call	vcuGetFinishGroupStatus
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L744
	lui	a5,%hi(.LC7)
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	li	a4,1981
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lw	a2,48(s2)
	lw	a1,4(s2)
	lui	a0,%hi(.LC80)
	addi	a0,a0,%lo(.LC80)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L744:
	lw	a0,124(s2)
	li	a2,352
	addi	a1,s0,-416
	call	memcpy
	lw	a3,-556(s0)
	mv	a1,s9
	sw	a3,-480(s0)
	lw	a3,-560(s0)
	addi	a0,s0,-496
	sw	a3,-476(s0)
	lw	a3,-564(s0)
	sw	s10,-472(s0)
	sw	a3,-468(s0)
	sw	s6,-464(s0)
	sw	s5,-460(s0)
	call	processFinishGroup.isra.0
	lw	a6,-488(s0)
	lw	a7,-492(s0)
	bne	a6,a7,.L745
	lw	a5,-484(s0)
	li	a4,1073741824
	addi	a4,a4,4
	and	a5,a5,a4
	beq	a5,zero,.L746
	.align	1
.L745:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	s2,5
	bgtu	a5,s2,.L748
	lw	a5,-484(s0)
	lw	a1,20(s8)
	sw	a5,0(sp)
	lui	a2,%hi(.LC0)
	lw	a5,-496(s0)
	lui	a0,%hi(.LC59)
	li	a4,1995
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC59)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a5,s2,.L748
	lui	a1,%hi(.LC0)
	addi	a2,a1,%lo(.LC0)
	lui	a0,%hi(.LC60)
	lw	a5,8(s1)
	lw	a1,20(s8)
	mv	a6,s6
	mv	a7,s5
	li	a4,2000
	mv	a3,s7
	addi	a0,a0,%lo(.LC60)
	call	printk
	.align	1
.L748:
	lw	a5,%lo(pVcsGloblaCxt)(s4)
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,16(a4)
	jalr	a4
	.align	1
.L746:
	lw	a3,-572(s0)
	beqc	a3,1,.L704
	j	.L692
	.align	1
.L720:
	li	ra,1103163392
	lw	a4,0(a5)
	addi	t2,ra,-1396
	bne	a4,t2,.L715
	sw	t6,4(a5)
	.align	1
.L716:
	addi	a3,a3,2
	addi	a5,a5,8
	j	.L714
	.align	1
.L715:
	bne	a4,a7,.L717
	lw	a0,4(a5)
	li	a6,1
	j	.L716
	.align	1
.L717:
	bne	a4,t1,.L718
	lw	a2,4(a5)
	li	a1,1
	j	.L716
	.align	1
.L718:
	bne	a4,t3,.L719
	addi	a4,a3,1
	sw	a4,-568(s0)
	j	.L716
	.align	1
.L719:
	bne	a4,t4,.L716
	sw	t5,4(a5)
	j	.L716
	.align	1
.L737:
	li	t0,1103163392
	lw	a5,0(s10)
	addi	t0,t0,-1396
	bne	a5,t0,.L725
	sw	t6,4(s10)
	.align	1
.L726:
	addi	a3,a3,2
	addi	s10,s10,8
	j	.L724
	.align	1
.L725:
	li	t0,1103163392
	addi	t0,t0,-1528
	bne	a5,t0,.L727
	lhu	a5,90(s9)
	andi	a5,a5,1991
	sh	a5,90(s9)
	lw	a5,88(s9)
	.align	1
.L786:
	sw	a5,4(s10)
	j	.L726
	.align	1
.L727:
	bne	a5,ra,.L728
	.align	1
.L788:
	sw	zero,4(s10)
	j	.L726
	.align	1
.L728:
	li	t0,1103163392
	addi	t0,t0,-1420
	beq	a5,t0,.L788
	bne	a5,s6,.L730
	lw	a5,-516(s0)
	sw	a5,4(s10)
	addi	a5,s0,-64
	lea.w	a5,a5,a2
	sw	a3,-452(a5)
	addi	a2,a2,1
	j	.L726
	.align	1
.L730:
	bne	a5,t2,.L731
	.align	1
.L790:
	lw	a5,-512(s0)
	j	.L786
	.align	1
.L731:
	beq	a5,a0,.L790
	beq	a5,a6,.L788
	bne	a5,a7,.L734
	lw	a5,424(s1)
	lw	a5,16(a5)
	andi	t0,a5,2047
	lw	a5,72(s9)
	andi	a5,a5,-2048
	or	a5,a5,t0
	sw	a5,72(s9)
	lw	t0,424(s1)
	and	a5,a5,a4
	lw	t0,12(t0)
	bfoz	t0,t0,16,26
	or	a5,a5,t0
	sw	a5,72(s9)
	j	.L786
	.align	1
.L734:
	bne	a5,t1,.L735
	lw	a5,424(s1)
	lw	t0,12(a5)
	lw	a5,76(s9)
	bfoz	t0,t0,11,1
	slli	t0,t0,16
	and	a5,a5,a4
	or	a5,a5,t0
	sw	a5,76(s9)
	j	.L786
	.align	1
.L735:
	bne	a5,t3,.L736
	lw	a5,424(s1)
	lw	t0,12(a5)
	lw	a5,92(s9)
	and	t0,t0,a1
	and	a5,a5,t5
	or	a5,a5,t0
	sw	a5,92(s9)
	lw	a5,76(s9)
	j	.L786
	.align	1
.L736:
	bne	a5,t4,.L726
	lw	a5,424(s1)
	lw	a5,12(a5)
	andi	t0,a5,2047
	lw	a5,120(s9)
	andi	a5,a5,-2048
	or	a5,a5,t0
	sw	a5,120(s9)
	lw	t0,424(s1)
	and	a5,a5,a4
	lw	t0,16(t0)
	bfoz	t0,t0,16,26
	or	a5,a5,t0
	sw	a5,120(s9)
	j	.L786
	.align	1
.L741:
	li	a5,2
	bgtu	a4,a5,.L742
	lui	a1,%hi(.LC0)
	addi	a2,a1,%lo(.LC0)
	lui	a5,%hi(.LC7)
	lw	a1,8(s8)
	mv	a3,s7
	li	a4,1964
	addi	a0,a5,%lo(.LC7)
	call	printk
	lw	a2,8(s1)
	lw	a1,400(s1)
	lui	a0,%hi(.LC79)
	mv	a4,s6
	mv	a5,s5
	addi	a0,a0,%lo(.LC79)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L742
	.size	doOfflineEncode.isra.0, .-doOfflineEncode.isra.0
	.section	.rodata.str1.4
	.align	2
.LC81:
	.string	"%s: %s <%s:%u>: start threadProcess_scheduler\n"
	.align	2
.LC82:
	.string	"get msg"
	.align	2
.LC83:
	.string	"%s: %s <%s:%u>: \033[40;31mmalloc failed, size = %d\033[0m\n"
	.align	2
.LC84:
	.string	"%s: %s <%s:%u>: malloc buffer for dump regInfo: pBuffer = %p, size = %d\n"
	.align	2
.LC85:
	.string	"%s: %s <%s:%u>: disable dump regInfo: nRegInfoDataSize = %d\n"
	.align	2
.LC86:
	.string	"%s: %s <%s:%u>: GetRegInfoData: nBufferSize = %d, user must make sure dstBufSize is enough\n"
	.align	2
.LC87:
	.string	"%s: %s <%s:%u>: \033[40;31mGetRegInfoData failed: bEnable = %d, pBuffer = %p, nBufferSize = %d\033[0m\n"
	.align	2
.LC88:
	.string	"pReplySem = %p, pCurChannelCxt = %p, cmd = %d"
	.align	2
.LC89:
	.string	"1-GetMsg"
	.align	2
.LC90:
	.string	"had no valid channelCxt"
	.align	2
.LC91:
	.string	"here, pEncCallback = %p"
	.align	2
.LC92:
	.string	"******** bIsReady = %d"
	.align	2
.LC93:
	.string	"**** wait msg time = %lld us, %lld ms"
	.align	2
.LC94:
	.string	"0-EncTotal"
	.align	2
.LC95:
	.string	"%s: %s <%s:%u>: exit the thread\n"
	.text
	.align	1
	.type	threadProcess_scheduler, @function
threadProcess_scheduler:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s2,80(sp)
	addi	s0,sp,96
	sw	ra,92(sp)
	sw	s1,84(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,3
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	sw	zero,-68(s0)
	bgtu	a4,a5,.L792
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+280)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC81)
	lw	a1,12(a5)
	addi	a4,a4,-1542
	addi	a3,a3,%lo(.LANCHOR0+280)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC81)
	call	printk
	.align	1
.L792:
	lui	s6,%hi(.LANCHOR0)
	addi	s6,s6,%lo(.LANCHOR0)
	lui	s3,%hi(CDC_LOG_LEVEL_NAME)
	addi	s8,s6,280
	addi	s3,s3,%lo(CDC_LOG_LEVEL_NAME)
	lui	s5,%hi(.LC0)
	.align	1
.L832:
	lui	s7,%hi(.LC7)
	lui	s9,%hi(.LC82)
	.align	1
.L831:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L793
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,-1539
	mv	a3,s8
	addi	a2,s5,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	addi	a0,s9,%lo(.LC82)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L793:
	lui	s1,%hi(pVcsGloblaCxt)
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L794
	addi	a0,a0,576
	call	StiaticTime_GetStartTime
	.align	1
.L794:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L795
	addi	a0,a0,480
	call	StiaticTime_GetStartTime
	.align	1
.L795:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	li	a2,0
	lw	a0,340(a5)
	li	a3,0
	addi	a1,s0,-84
	call	CdcMessageQueueTryGetMessage
	bne	a0,zero,.L797
	lw	a5,-84(s0)
	lw	s4,-76(s0)
	bne	a5,zero,.L798
	lw	a5,-72(s0)
	bnec	a5,1,.L865
	sw	a5,12(s4)
	.align	1
.L800:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	lw	s10,-80(s0)
	bgtu	a4,a5,.L812
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,-1497
	mv	a3,s8
	addi	a2,s5,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lw	a3,-84(s0)
	lui	a0,%hi(.LC88)
	addi	a0,a0,%lo(.LC88)
	mv	a2,s4
	mv	a1,s10
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L812:
	beq	s10,zero,.L797
	mv	a0,s10
	call	up
	.align	1
.L797:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L814
	lui	a7,%hi(.LC89)
	addi	a7,a7,%lo(.LC89)
	li	a6,0
	li	a5,2000
	li	a3,1000
	li	a4,0
	li	a1,1000
	li	a2,0
	addi	a0,a0,480
	call	StiaticTime_GetEndTime
	.align	1
.L814:
	lw	a4,%lo(pVcsGloblaCxt)(s1)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lw	a4,1464(a4)
	beqc	a4,1,.L815
	li	a4,2
	bgtu	a5,a4,.L816
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,-1488
	mv	a3,s8
	addi	a2,s5,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC46)
	addi	a0,a0,%lo(.LC46)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L816:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a5,1568(a5)
	lw	a4,8(a4)
	bne	a5,zero,.L817
	jalr	a4
	call	doOfflineEncode.isra.0
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,12(a4)
	jalr	a4
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L818
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,-1481
	mv	a3,s8
	addi	a2,s5,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC46)
	addi	a0,a0,%lo(.LC46)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L818:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,8(a4)
	jalr	a4
	call	doOnlineEncode.isra.0
	.align	1
.L867:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,12(a4)
	jalr	a4
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L821
	lw	a1,8(s3)
	li	s11,4096
	addi	a4,s11,-1470
	mv	a3,s8
	addi	a2,s5,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lui	s10,%hi(.LC46)
	addi	a0,s10,%lo(.LC46)
	call	PRINTK_FLOAT
	lui	s4,%hi(.LC9)
	addi	a0,s4,%lo(.LC9)
	call	printk
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L821
	lw	a1,8(s3)
	addi	a4,s11,-1599
	addi	a3,s6,340
	addi	a2,s5,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	addi	a0,s10,%lo(.LC46)
	call	PRINTK_FLOAT
	addi	a0,s4,%lo(.LC9)
	call	printk
	.align	1
.L821:
	lw	a4,%lo(pVcsGloblaCxt)(s1)
	addi	a5,a4,436
	addi	a4,a4,1460
	.align	1
.L825:
	lw	s4,0(a5)
	beq	s4,zero,.L823
	lw	a3,12(s4)
	beqc	a3,1,.L824
	.align	1
.L823:
	addi	a5,a5,4
	bne	a4,a5,.L825
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L837
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,-1583
	addi	a3,s6,340
	addi	a2,s5,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC90)
	addi	a0,a0,%lo(.LC90)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L837:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	li	a1,20
	lw	a0,340(a5)
	li	a2,0
	call	CdcMessageQueueWaitMessage
	.align	1
.L827:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L831
	lui	a7,%hi(.LC94)
	li	a5,4096
	li	a3,20480
	li	a1,49152
	addi	a7,a7,%lo(.LC94)
	li	a6,0
	addi	a5,a5,-1496
	addi	a3,a3,-480
	li	a4,0
	addi	a1,a1,848
	li	a2,0
	addi	a0,a0,576
	call	StiaticTime_GetEndTime
	j	.L832
	.align	1
.L798:
	bnec	a5,3,.L801
	.align	1
.L865:
	sw	zero,12(s4)
	j	.L800
	.align	1
.L801:
	bnec	a5,1,.L802
	lw	a0,444(s4)
	lw	s10,-72(s0)
	beq	a0,zero,.L803
	call	kfree
	.align	1
.L803:
	li	a2,16
	li	a1,0
	addi	a0,s4,436
	call	memset
	beq	s10,zero,.L804
	li	a1,4096
	addi	a1,a1,-576
	mv	a0,s10
	call	__kmalloc
	sw	a0,444(s4)
	mv	a5,a0
	bne	a0,zero,.L805
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L800
	lui	a0,%hi(.LC83)
	lw	a1,24(s3)
	mv	a5,s10
	li	a4,307
	addi	a3,s6,304
	addi	a2,s5,%lo(.LC0)
	addi	a0,a0,%lo(.LC83)
	.align	1
.L866:
	call	printk
	j	.L800
	.align	1
.L805:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,5
	bgtu	a3,a4,.L807
	lui	a0,%hi(.LC84)
	lw	a1,20(s3)
	mv	a6,s10
	li	a4,310
	addi	a3,s6,304
	addi	a2,s5,%lo(.LC0)
	addi	a0,a0,%lo(.LC84)
	call	printk
	.align	1
.L807:
	lw	a0,444(s4)
	mv	a2,s10
	li	a1,0
	call	memset
	li	a5,1
	sw	a5,436(s4)
	sw	s10,440(s4)
	j	.L800
	.align	1
.L804:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a4,a5,.L800
	lui	a0,%hi(.LC85)
	lw	a1,20(s3)
	li	a5,0
	li	a4,318
	addi	a3,s6,304
	addi	a2,s5,%lo(.LC0)
	addi	a0,a0,%lo(.LC85)
	j	.L866
	.align	1
.L802:
	bnec	a5,2,.L809
	lw	a5,436(s4)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bnec	a5,1,.L810
	lw	a3,444(s4)
	beq	a3,zero,.L810
	lw	a3,440(s4)
	ble	a3,zero,.L810
	li	a5,5
	lw	s10,-72(s0)
	bgtu	a4,a5,.L811
	lui	a0,%hi(.LC86)
	lw	a1,20(s3)
	mv	a5,a3
	li	a4,327
	addi	a3,s6,324
	addi	a2,s5,%lo(.LC0)
	addi	a0,a0,%lo(.LC86)
	call	printk
	.align	1
.L811:
	lw	a2,440(s4)
	lw	a1,444(s4)
	mv	a0,s10
	call	memcpy
	j	.L800
	.align	1
.L810:
	li	a3,6
	bgtu	a4,a3,.L800
	lw	a7,440(s4)
	lw	a6,444(s4)
	lw	a1,24(s3)
	lui	a0,%hi(.LC87)
	li	a4,333
	addi	a3,s6,324
	addi	a2,s5,%lo(.LC0)
	addi	a0,a0,%lo(.LC87)
	call	printk
	j	.L800
	.align	1
.L809:
	bnec	a5,4,.L800
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	li	a4,1
	sw	a4,0(a5)
	j	.L800
	.align	1
.L817:
	jalr	a4
	call	doToghterlineEncode.isra.0
	j	.L867
	.align	1
.L815:
	li	a4,3
	bgtu	a5,a4,.L846
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+280)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC95)
	lw	a1,12(a5)
	addi	a4,a4,-1463
	addi	a3,a3,%lo(.LANCHOR0+280)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC95)
	call	printk
	.align	1
.L846:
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
	li	a0,0
	addi	sp,sp,96
	jr	ra
	.align	1
.L824:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L835
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,-1578
	addi	a3,s6,340
	addi	a2,s5,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lw	a1,364(s4)
	lui	a0,%hi(.LC91)
	addi	a0,a0,%lo(.LC91)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L835:
	lw	a5,364(s4)
	lw	a0,368(s4)
	lw	a5,4(a5)
	jalr	a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	mv	s4,a0
	bgtu	a4,a5,.L828
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,-1575
	addi	a3,s6,340
	addi	a2,s5,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC92)
	addi	a0,a0,%lo(.LC92)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L828:
	bne	s4,zero,.L827
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	sw	zero,0(a5)
	call	getNowUs
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	mv	s10,a0
	lw	a0,340(a5)
	li	a2,0
	mv	s4,a1
	li	a1,100
	call	CdcMessageQueueWaitMessage
	call	getNowUs
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L827
	sub	s10,a0,s10
	sgtu	a0,s10,a0
	sub	a1,a1,s4
	sub	s4,a1,a0
	li	a4,4096
	lw	a1,8(s3)
	addi	a4,a4,-1567
	addi	a3,s6,340
	addi	a2,s5,%lo(.LC0)
	addi	a0,s7,%lo(.LC7)
	call	printk
	li	a2,1000
	li	a3,0
	mv	a0,s10
	mv	a1,s4
	call	__divdi3
	mv	a4,a0
	lui	a0,%hi(.LC93)
	mv	a5,a1
	mv	a2,s10
	mv	a3,s4
	addi	a0,a0,%lo(.LC93)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L827
	.size	threadProcess_scheduler, .-threadProcess_scheduler
	.section	.rodata.str1.4
	.align	2
.LC96:
	.string	"%s: %s <%s:%u>: \033[40;31mVcsCreateInfo invalid\033[0m\n"
	.align	2
.LC97:
	.string	"%s: %s <%s:%u>: OnlineChannel(%u), VcuAutoMode(%u), CodecType(%u), SensorId(%u), BkId(%u), ispCtx(%p), pIspinfo(%p)\n"
	.align	2
.LC98:
	.string	"%s: %s <%s:%u>: vcsCreate start\n"
	.align	2
.LC99:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC failed, size = %zx\033[0m\n"
	.align	2
.LC100:
	.string	"groupCollectThread"
	.align	2
.LC101:
	.string	"%s: %s <%s:%u>: \033[40;31mcreate message queue failed\033[0m\n"
	.align	2
.LC102:
	.string	"bVcuAutoMode = %d, nFrameNumInGroup = %d"
	.align	2
.LC103:
	.string	"%s: %s <%s:%u>: \033[40;31mget ve ops failed , type = %d\033[0m\n"
	.align	2
.LC104:
	.string	"%s: %s <%s:%u>: \033[40;31minit ve ops failed\033[0m\n"
	.align	2
.LC105:
	.string	"%s: %s <%s:%u>: \033[40;31mMemAdapterGetOpsS failed\n\033[0m\n"
	.align	2
.LC106:
	.string	"%s: %s <%s:%u>: \033[40;31mMUTEX_INIT failed.\033[0m\n"
	.align	2
.LC107:
	.string	"%s: %s <%s:%u>: \033[40;31mpalloc failed, size = %d\033[0m\n"
	.align	2
.LC108:
	.string	"groupBufVirAddr = %p, phy = 0x%x, groupBufSize = %d, i = %d"
	.align	2
.LC109:
	.string	"check_online_bk_info_by_csi_interrupt"
	.align	2
.LC110:
	.string	"wait_for_csi_interrupt_timeout"
	.align	2
.LC111:
	.string	"%s: %s <%s:%u>: bCheckOnlineBkInfoByCsiInt = %d, nWaitCsiIntTimeout = %d\n"
	.align	2
.LC112:
	.string	"debug_show_vcs_thread_static_time"
	.align	2
.LC113:
	.string	"%s: %s <%s:%u>: bEnableShowStaticTime = %d\n"
	.align	2
.LC114:
	.string	"nFrameNumInGroupS0 %u"
	.align	2
.LC115:
	.string	"nFrameNumInGroupS1 %u"
	.align	2
.LC116:
	.string	"%s: %s <%s:%u>: \033[40;31munsupport sensor id %u\033[0m\n"
	.align	2
.LC117:
	.string	"nFrameNumInGroup %u"
	.align	2
.LC118:
	.string	"%s: %s <%s:%u>: \033[40;31mchannel of vcs overflow, max_ch_num = %d\033[0m\n"
	.align	2
.LC119:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support the sensor_id = %d\033[0m\n"
	.align	2
.LC120:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support the bk_id  = %d\033[0m\n"
	.align	2
.LC121:
	.string	"%s: %s <%s:%u>: \033[40;31mpPictureChCxt[%d][%d] is not null when init it: %p\033[0m\n"
	.align	2
.LC122:
	.string	"%s: %s <%s:%u>: \033[40;31mpOnlineChCxt[%d][%d] is not null when init it: %p\033[0m\n"
	.align	2
.LC123:
	.string	"%s: %s <%s:%u>: \033[40;31moffline-mScheduleCxt of vcs overflow, max_ch_num = %d\033[0m\n"
	.align	2
.LC124:
	.string	"%s: %s <%s:%u>: pVcsGloblaCxt->channelCnt = %d\n"
	.align	2
.LC125:
	.string	"%s: %s <%s:%u>: ***************** priority of thread-vcs: normal\n"
	.align	2
.LC126:
	.string	"vcs_process"
	.align	2
.LC127:
	.string	"%s: %s <%s:%u>: vcsCreate finish\n"
	.text
	.align	1
	.globl	vcsCreate
	.type	vcsCreate, @function
vcsCreate:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s3,140(sp)
	addi	s0,sp,160
	sw	ra,156(sp)
	sw	s1,148(sp)
	sw	s2,144(sp)
	sw	s4,136(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	sw	s7,124(sp)
	sw	s8,120(sp)
	sw	s9,116(sp)
	sw	s10,112(sp)
	sw	s11,108(sp)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bne	a0,zero,.L869
	li	a4,6
	bleu	a5,a4,.L870
	.align	1
.L970:
	li	s5,0
	.align	1
.L868:
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	lw	s4,136(sp)
	lw	s6,128(sp)
	lw	s7,124(sp)
	lw	s8,120(sp)
	lw	s9,116(sp)
	lw	s10,112(sp)
	lw	s11,108(sp)
	mv	a0,s5
	lw	s5,132(sp)
	addi	sp,sp,160
	jr	ra
	.align	1
.L870:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC96)
	addi	a4,a4,-1449
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC96)
	call	printk
	j	.L970
	.align	1
.L869:
	li	a4,3
	mv	s2,a0
	bgtu	a5,a4,.L872
	lw	a5,44(a0)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	sw	a5,12(sp)
	lw	a5,40(a0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a5,8(sp)
	lw	a5,20(a0)
	li	a4,4096
	sw	a5,4(sp)
	lw	a5,16(a0)
	lui	a3,%hi(.LANCHOR0+364)
	sw	a5,0(sp)
	lui	a2,%hi(.LC0)
	lw	a7,8(a0)
	lw	a6,4(a0)
	lw	a5,0(a0)
	lw	a1,12(a1)
	lui	a0,%hi(.LC97)
	addi	a4,a4,-1444
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC97)
	call	printk
	.align	1
.L872:
	lui	s4,%hi(.LANCHOR1)
	addi	a0,s4,%lo(.LANCHOR1)
	call	mutex_lock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L873
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC98)
	lw	a1,12(a5)
	addi	a4,a4,-1435
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC98)
	call	printk
	.align	1
.L873:
	lui	s7,%hi(pVcsGloblaCxt)
	lw	s5,%lo(pVcsGloblaCxt)(s7)
	mv	s1,s7
	li	s8,0
	bne	s5,zero,.L874
	li	a0,1604
	call	vmalloc
	sw	a0,%lo(pVcsGloblaCxt)(s7)
	mv	s6,a0
	bne	a0,zero,.L875
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L971
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC99)
	lw	a1,24(a1)
	li	a5,1604
	addi	a4,a4,-1428
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC99)
	.align	1
.L967:
	call	printk
	.align	1
.L971:
	addi	a0,s4,%lo(.LANCHOR1)
	call	mutex_unlock
	j	.L868
	.align	1
.L875:
	li	a2,1604
	li	a1,0
	call	memset
	addi	a5,s6,1408
	addi	a4,s6,1520
	lui	a1,%hi(.LC100)
	sw	a4,112(a5)
	sw	a4,116(a5)
	addi	a1,a1,%lo(.LC100)
	addi	a4,s6,1528
	li	a0,256
	sw	a4,120(a5)
	sw	a4,124(a5)
	call	CdcMessageQueueCreate
	lw	a5,%lo(pVcsGloblaCxt)(s7)
	sw	a0,340(s6)
	lw	a4,340(a5)
	bne	a4,zero,.L879
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L971
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC101)
	lw	a1,24(a5)
	addi	a4,a4,-1418
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC101)
	.align	1
.L968:
	call	printk
	j	.L971
	.align	1
.L879:
	lw	a3,4(s2)
	li	a4,1
	bgtu	a3,a4,.L881
	sw	a3,1508(a5)
	.align	1
.L882:
	li	a4,-1
	sw	a4,1548(a5)
	sw	a4,1552(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	sw	zero,1536(a5)
	li	a5,2
	bgtu	a4,a5,.L883
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1402
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lui	a0,%hi(.LC102)
	lw	a2,1536(a5)
	lw	a1,1508(a5)
	addi	a0,a0,%lo(.LC102)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L883:
	lw	s6,%lo(pVcsGloblaCxt)(s1)
	li	a0,0
	addi	a5,s6,1472
	sw	zero,1468(s6)
	sw	a5,1472(s6)
	sw	a5,1476(s6)
	call	GetVeOpsS
	sw	a0,328(s6)
	lw	s6,%lo(pVcsGloblaCxt)(s1)
	lw	s7,328(s6)
	bne	s7,zero,.L884
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L971
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC103)
	lw	a1,24(a1)
	li	a5,0
	addi	a4,a4,-1391
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC103)
	j	.L967
	.align	1
.L881:
	sw	a4,1508(a5)
	j	.L882
	.align	1
.L884:
	li	a2,32
	li	a1,0
	addi	a0,s0,-100
	call	memset
	li	a5,1
	li	a4,2
	sw	a5,-96(s0)
	sw	a4,-92(s0)
	sw	a5,-68(s0)
	lw	a5,0(s7)
	addi	a0,s0,-100
	jalr	a5
	sw	a0,332(s6)
	lw	s6,%lo(pVcsGloblaCxt)(s1)
	lw	a5,332(s6)
	bne	a5,zero,.L885
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L886
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC104)
	lw	a1,24(a5)
	addi	a4,a4,-1374
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC104)
	call	printk
	.align	1
.L886:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,4(a4)
	jalr	a4
	j	.L971
	.align	1
.L885:
	call	MemAdapterGetOpsS
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	sw	a0,336(s6)
	lw	a5,336(a5)
	bne	a5,zero,.L887
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L971
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC105)
	lw	a1,24(a5)
	addi	a4,a4,-1364
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC105)
	j	.L968
	.align	1
.L887:
	lw	a5,0(a5)
	jalr	a5
	lw	a0,%lo(pVcsGloblaCxt)(s1)
	addi	a0,a0,4
	call	kernel_mutex_init
	mv	s6,a0
	beq	a0,zero,.L888
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L971
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC106)
	lw	a1,24(a5)
	addi	a4,a4,-1356
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC106)
	j	.L968
	.align	1
.L888:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lui	s8,%hi(CDC_LOG_LEVEL_NAME)
	lw	a2,328(a5)
	lw	s7,336(a5)
	sw	a2,-132(s0)
	lw	a2,332(a5)
	lui	a5,%hi(.LANCHOR0+364)
	sw	a2,-136(s0)
	addi	s8,s8,%lo(CDC_LOG_LEVEL_NAME)
	addi	a2,a5,%lo(.LANCHOR0+364)
	lui	s11,%hi(.LC108)
	sw	a2,-140(s0)
	.align	1
.L891:
	lw	a3,-136(s0)
	lw	a2,-132(s0)
	li	a1,1024
	mv	a0,s7
	call	__EncAdapterMemPalloc
	mv	s10,a0
	bne	a0,zero,.L889
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L971
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC107)
	lw	a1,24(a1)
	li	a5,1024
	addi	a4,a4,-1340
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC107)
	j	.L967
	.align	1
.L889:
	li	a2,1024
	li	a1,0
	call	memset
	li	a2,1024
	mv	a1,s10
	mv	a0,s7
	call	__EncAdapterMemFlushCache
	li	a5,52
	mul	s9,s6,a5
	lw	a3,%lo(pVcsGloblaCxt)(s1)
	mv	a1,s10
	add	a5,a3,s9
	mv	a0,s7
	sw	s10,24(a5)
	call	__EncAdapterMemGetPhysicAddress
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	li	a4,1024
	add	a5,a5,s9
	sw	a4,28(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	sw	a0,20(a5)
	li	a5,2
	bgtu	a4,a5,.L890
	lw	a3,-140(s0)
	lw	a1,8(s8)
	li	a4,4096
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1330
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	addi	a0,s11,%lo(.LC108)
	add	a5,a5,s9
	lw	a3,28(a5)
	lw	a2,20(a5)
	lw	a1,24(a5)
	mv	a4,s6
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L890:
	addi	s6,s6,1
	bnec	s6,6,.L891
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	li	a1,0
	lw	a4,328(a5)
	lw	a0,332(a5)
	lw	a4,44(a4)
	jalr	a4
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	li	a1,8
	lw	a4,328(a5)
	sw	a0,1496(a5)
	lw	a0,332(a5)
	lw	a4,44(a4)
	jalr	a4
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	sw	a0,-120(s0)
	sw	a0,1492(a5)
	addi	s6,a5,1408
	addi	a5,a5,256
	lw	a4,80(a5)
	addi	a0,s0,-128
	sw	a4,-112(s0)
	lw	a4,72(a5)
	lw	a5,76(a5)
	sw	a4,-108(s0)
	sw	a5,-104(s0)
	li	a5,1
	sw	a5,-128(s0)
	lw	a5,88(s6)
	sw	a5,-124(s0)
	lw	a5,100(s6)
	sw	a5,-116(s0)
	call	vcuCreate
	sw	a0,72(s6)
	lui	a0,%hi(.LC109)
	li	a1,0
	addi	a0,a0,%lo(.LC109)
	call	CdcGetConfigParamterInt
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	li	a1,100
	sw	a0,1592(a5)
	lui	a0,%hi(.LC110)
	addi	a0,a0,%lo(.LC110)
	call	CdcGetConfigParamterInt
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	beq	a0,zero,.L892
	sw	a0,1596(a5)
	.align	1
.L893:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a4,3
	bgtu	a3,a4,.L894
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a6,1596(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC111)
	lw	a5,1592(a5)
	lw	a1,12(a1)
	addi	a4,a4,-1299
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC111)
	call	printk
	.align	1
.L894:
	lui	a0,%hi(.LC112)
	li	a1,0
	addi	a0,a0,%lo(.LC112)
	call	CdcGetConfigParamterInt
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	mv	s6,a0
	bgtu	a4,a5,.L895
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a0
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC113)
	lw	a1,12(a1)
	addi	a4,a4,-1294
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC113)
	call	printk
	.align	1
.L895:
	bnec	s6,1,.L896
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,40(a5)
	li	s6,4096
	addi	a1,s6,-576
	lw	s7,%lo(pVcsGloblaCxt)(s1)
	call	kmem_cache_alloc
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	sw	a0,1600(s7)
	lw	a0,1600(a5)
	bne	a0,zero,.L897
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L971
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC83)
	lw	a1,24(a1)
	li	a5,672
	addi	a4,s6,-1290
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC83)
	j	.L967
	.align	1
.L892:
	li	a4,100
	sw	a4,1596(a5)
	j	.L893
	.align	1
.L897:
	li	a2,672
	li	a1,0
	call	memset
	.align	1
.L896:
	li	s8,1024
	.align	1
.L874:
	lw	a5,0(s2)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	beq	a5,zero,.L898
	lw	a5,24(s2)
	beq	a5,zero,.L899
	lw	a3,%lo(pVcsGloblaCxt)(s1)
	sw	a5,1560(a3)
	.align	1
.L899:
	lw	a5,28(s2)
	beq	a5,zero,.L900
	lw	a3,%lo(pVcsGloblaCxt)(s1)
	sw	a5,1564(a3)
	.align	1
.L900:
	lw	a5,36(s2)
	beq	a5,zero,.L901
	lw	a3,%lo(pVcsGloblaCxt)(s1)
	sw	a5,1572(a3)
	.align	1
.L901:
	lw	a5,32(s2)
	beq	a5,zero,.L902
	lw	a3,8(s2)
	bnec	a3,1,.L902
	lw	a3,%lo(pVcsGloblaCxt)(s1)
	sw	a5,1568(a3)
	.align	1
.L902:
	lw	a5,16(s2)
	bne	a5,zero,.L903
	lw	a3,%lo(pVcsGloblaCxt)(s1)
	lw	a5,1540(a3)
	addi	a5,a5,1
	sw	a5,1540(a3)
	li	a5,2
	bgtu	a4,a5,.L905
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1272
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lui	a0,%hi(.LC114)
	lw	a1,1540(a5)
	addi	a0,a0,%lo(.LC114)
	.align	1
.L969:
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L905:
	lui	s7,%hi(kmalloc_caches)
	addi	a5,s7,%lo(kmalloc_caches)
	lw	a0,36(a5)
	li	s5,4096
	addi	a1,s5,-576
	call	kmem_cache_alloc
	addi	s7,s7,%lo(kmalloc_caches)
	mv	s6,a0
	bne	a0,zero,.L909
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L972
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC99)
	lw	a1,24(a1)
	li	a5,452
	addi	a4,s5,-1256
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC99)
	call	printk
	.align	1
.L972:
	addi	a0,s4,%lo(.LANCHOR1)
	call	mutex_unlock
	j	.L970
	.align	1
.L903:
	bnec	a5,1,.L906
	lw	a3,%lo(pVcsGloblaCxt)(s1)
	lw	a5,1544(a3)
	addi	a5,a5,1
	sw	a5,1544(a3)
	li	a5,2
	bgtu	a4,a5,.L905
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1269
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lui	a0,%hi(.LC115)
	lw	a1,1544(a5)
	addi	a0,a0,%lo(.LC115)
	j	.L969
	.align	1
.L906:
	li	a3,6
	bgtu	a4,a3,.L970
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC116)
	addi	a4,a4,-1267
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC116)
	call	printk
	j	.L970
	.align	1
.L898:
	lw	a3,%lo(pVcsGloblaCxt)(s1)
	lw	a5,1536(a3)
	addi	a5,a5,1
	sw	a5,1536(a3)
	li	a5,2
	bgtu	a4,a5,.L905
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1262
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lui	a0,%hi(.LC117)
	lw	a1,1536(a5)
	addi	a0,a0,%lo(.LC117)
	j	.L969
	.align	1
.L909:
	li	a2,452
	li	a1,0
	call	memset
	lw	a4,20(s2)
	addi	a5,s6,384
	sw	a4,24(a5)
	lw	a4,40(s2)
	lw	a3,52(s2)
	sw	a4,36(a5)
	lw	a4,44(s2)
	sw	a3,48(a5)
	sw	a4,40(a5)
	lw	a4,8(s2)
	sw	a4,12(a5)
	lw	a4,12(s2)
	sw	a4,16(a5)
	lw	a4,16(s2)
	sw	a4,20(a5)
	lw	a4,0(s2)
	sw	a4,28(a5)
	lw	a4,48(s2)
	sw	a4,44(a5)
	lw	a5,0(a4)
	addi	a5,a5,452
	sw	a5,0(a4)
	beq	s8,zero,.L912
	lw	a4,428(s6)
	lw	a5,0(a4)
	addi	a5,a5,1604
	sw	a5,0(a4)
	li	a5,6
	lw	a4,432(s6)
	mul	s8,s8,a5
	lw	a5,0(a4)
	add	s8,a5,s8
	sw	s8,0(a4)
	.align	1
.L912:
	lw	a5,396(s6)
	li	s8,4096
	addi	a5,a5,-1
	snez	a5,a5
	addi	s2,s6,64
	addi	s9,s6,336
	li	s10,-1
	addi	s8,s8,-576
	sw	a5,0(s6)
	.align	1
.L913:
	sw	s10,36(s2)
	lw	a5,360(s6)
	lw	a0,36(s7)
	sw	a5,0(s2)
	lw	a5,396(s6)
	mv	a1,s8
	sw	a5,4(s2)
	lw	a5,400(s6)
	addi	s2,s2,136
	sw	a5,-128(s2)
	lw	a5,404(s6)
	addi	s5,s6,384
	sw	a5,-124(s2)
	lw	a5,408(s6)
	sw	a5,-120(s2)
	lw	a5,412(s6)
	sw	a5,-116(s2)
	lw	a5,420(s6)
	sw	a5,-112(s2)
	lw	a5,424(s6)
	sw	a5,-108(s2)
	call	kmem_cache_alloc
	sw	a0,-12(s2)
	bne	s9,s2,.L913
	sw	zero,380(s6)
	sw	s5,0(s5)
	sw	s5,4(s5)
	addi	a5,s6,20
	sw	a5,20(s6)
	sw	a5,24(s6)
	addi	a5,s6,32
	lw	a4,%lo(pVcsGloblaCxt)(s1)
	sw	a5,32(s6)
	sw	a5,36(s6)
	addi	a5,s6,44
	sw	a5,44(s6)
	sw	a5,48(s6)
	addi	a5,s6,56
	sw	a5,56(s6)
	sw	a5,60(s6)
	addi	a3,a4,436
	li	a5,0
	li	a2,256
	sw	zero,16(s6)
	sw	zero,28(s6)
	sw	zero,40(s6)
	sw	zero,52(s6)
	.align	1
.L917:
	lw	s5,0(a3)
	bne	s5,zero,.L914
	sw	a5,360(s6)
	lea.w	a5,a4,a5
	sw	s6,436(a5)
	lw	a5,1556(a4)
	addi	a0,s6,340
	addi	a5,a5,1
	sw	a5,1556(a4)
	call	kernel_mutex_init
	beq	a0,zero,.L963
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L972
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC106)
	addi	a4,a4,-1182
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC106)
	call	printk
	j	.L972
	.align	1
.L914:
	addi	a5,a5,1
	addi	a3,a3,4
	bne	a5,a2,.L917
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L941
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC118)
	lw	a1,24(a1)
	li	a5,256
	addi	a4,a4,-1190
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC118)
	call	printk
	.align	1
.L941:
	mv	a0,s6
	call	kfree
	j	.L972
	.align	1
.L963:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lw	a3,412(s6)
	bnec	a3,1,.L920
	lw	a5,404(s6)
	lw	a6,408(s6)
	ble	a5,a3,.L921
	li	a3,6
	bgtu	a4,a3,.L939
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC119)
	lw	a1,24(a1)
	addi	a4,a4,-1170
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC119)
	.align	1
.L974:
	call	printk
	j	.L939
	.align	1
.L921:
	ble	a6,a3,.L923
	li	a5,6
	bgtu	a4,a5,.L939
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC120)
	lw	a1,24(a1)
	mv	a5,a6
	addi	a4,a4,-1163
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC120)
	j	.L974
	.align	1
.L923:
	lw	a2,%lo(pVcsGloblaCxt)(s1)
	lw	a3,1568(a2)
	bnec	a3,1,.L925
	lw	a3,396(s6)
	bnec	a3,1,.L925
	lw	a7,364(a2)
	bne	a7,zero,.L926
	sw	s6,364(a2)
	.align	1
.L927:
	li	a5,3
	bgtu	a4,a5,.L934
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC124)
	lw	a5,1556(a5)
	lw	a1,12(a1)
	addi	a4,a4,-1117
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC124)
	call	printk
	.align	1
.L934:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a4,1556(a5)
	li	a5,1
	bgtu	a4,a5,.L935
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L936
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC125)
	lw	a1,12(a5)
	addi	a4,a4,-1101
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC125)
	call	printk
	.align	1
.L936:
	lui	a3,%hi(.LC126)
	lui	a0,%hi(threadProcess_scheduler)
	addi	a3,a3,%lo(.LC126)
	li	a2,-1
	li	a1,0
	addi	a0,a0,%lo(threadProcess_scheduler)
	call	kthread_create_on_node
	li	a5,-4096
	mv	s2,a0
	bgtu	a0,a5,.L937
	call	wake_up_process
	.align	1
.L937:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	sw	s2,1460(a5)
	.align	1
.L935:
	addi	a0,s4,%lo(.LANCHOR1)
	call	mutex_unlock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	mv	s5,s6
	bgtu	a4,a5,.L868
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC127)
	addi	a4,a4,-1093
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC127)
	call	printk
	j	.L868
	.align	1
.L926:
	li	a3,6
	bgtu	a4,a3,.L939
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC121)
	lw	a1,24(a1)
	addi	a4,a4,-1154
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC121)
	.align	1
.L973:
	call	printk
	.align	1
.L939:
	mv	a0,s6
	call	kfree
	j	.L971
	.align	1
.L925:
	lea.h	a3,a6,a5
	lea.w	a3,a2,a3
	lw	a7,348(a3)
	beq	a7,zero,.L929
	li	a3,6
	bgtu	a4,a3,.L939
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC122)
	lw	a1,24(a1)
	addi	a4,a4,-1147
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC122)
	j	.L973
	.align	1
.L929:
	sw	s6,348(a3)
	j	.L927
	.align	1
.L920:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	addi	a3,a5,368
	.align	1
.L932:
	lw	a2,0(a3)
	bne	a2,zero,.L931
	lea.w	a0,a5,a0
	sw	s6,368(a0)
	lw	a3,432(a5)
	addi	a3,a3,1
	sw	a3,432(a5)
	j	.L927
	.align	1
.L931:
	addi	a0,a0,1
	addi	a3,a3,4
	bnec	a0,16,.L932
	li	a5,6
	bgtu	a4,a5,.L939
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+364)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC123)
	lw	a1,24(a1)
	li	a5,16
	addi	a4,a4,-1124
	addi	a3,a3,%lo(.LANCHOR0+364)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC123)
	j	.L974
	.size	vcsCreate, .-vcsCreate
	.section	.rodata.str1.4
	.align	2
.LC128:
	.string	"%s: %s <%s:%u>: vcsInit\n"
	.text
	.align	1
	.globl	vcsInit
	.type	vcsInit, @function
vcsInit:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	bgtu	a4,a5,.L978
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a5)
	li	a4,4096
	lui	a3,%hi(__FUNCTION__.11)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC128)
	addi	a4,a4,-1085
	addi	a3,a3,%lo(__FUNCTION__.11)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC128)
	call	printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.align	1
.L978:
	li	a0,0
	ret
	.size	vcsInit, .-vcsInit
	.section	.rodata.str1.4
	.align	2
.LC129:
	.string	"%s: %s <%s:%u>: vcsStart: bStart = %d, sensor_id = %d bk_id = %d\n"
	.text
	.align	1
	.globl	vcsStart
	.type	vcsStart, @function
vcsStart:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	mv	s1,a0
	mv	s2,a1
	bgtu	a4,a5,.L982
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a7,408(a0)
	lw	a6,404(a0)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+376)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC129)
	lw	a1,12(a1)
	mv	a5,s2
	addi	a4,a4,-1077
	addi	a3,a3,%lo(.LANCHOR0+376)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC129)
	call	printk
	.align	1
.L982:
	mv	a0,s1
	mv	a2,s2
	li	a1,0
	call	postMessgaeAndWait.isra.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	vcsStart, .-vcsStart
	.section	.rodata.str1.4
	.align	2
.LC130:
	.string	"** pRegConf->mBufInfo.nInBufSize = %d, nInBufSizeTmp = %d"
	.align	2
.LC131:
	.string	"%s: %s <%s:%u>: **** use replace reg conf, buf = %p, size = %d\n"
	.align	2
.LC132:
	.string	"%s: %s <%s:%u>: \033[40;31m01 nReplaceRegConfBufSize is overflow: %d > %d\033[0m\n"
	.align	2
.LC133:
	.string	"%s: %s <%s:%u>: \033[40;31m02 nReplaceRegConfBufSize is overflow: %d > %d\033[0m\n"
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
	lui	a5,%hi(pVcsGloblaCxt)
	lw	a5,%lo(pVcsGloblaCxt)(a5)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lw	s5,336(a5)
	li	a5,2
	mv	s1,a1
	mv	s4,a2
	mv	s2,a3
	bgtu	a4,a5,.L985
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+388)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-1063
	addi	a3,a3,%lo(.LANCHOR0+388)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a2,72(s1)
	lw	a1,64(s1)
	lui	a0,%hi(.LC130)
	addi	a0,a0,%lo(.LC130)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L985:
	lw	a2,64(s1)
	lw	a0,56(s1)
	li	a1,0
	call	memset
	beq	s4,zero,.L986
	beq	s2,zero,.L986
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L987
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+388)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC131)
	lw	a1,12(a1)
	mv	a6,s2
	mv	a5,s4
	addi	a4,a4,-1056
	addi	a3,a3,%lo(.LANCHOR0+388)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC131)
	call	printk
	.align	1
.L987:
	lw	a6,64(s1)
	bgeu	a6,s2,.L988
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bleu	a4,a5,.L989
	.align	1
.L1002:
	li	a0,-1
	.align	1
.L984:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L989:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+388)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC132)
	lw	a1,24(a1)
	mv	a5,s2
	addi	a4,a4,-1052
	addi	a3,a3,%lo(.LANCHOR0+388)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC132)
	.align	1
.L1001:
	call	printk
	j	.L1002
	.align	1
.L988:
	lw	a0,56(s1)
	mv	a2,s2
	mv	a1,s4
	call	memcpy
	srli	a5,s2,2
	lw	a6,72(s1)
	sw	a5,96(s1)
	bgeu	a6,s2,.L991
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L1002
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+388)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC133)
	lw	a1,24(a1)
	mv	a5,s2
	addi	a4,a4,-1042
	addi	a3,a3,%lo(.LANCHOR0+388)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC133)
	j	.L1001
	.align	1
.L991:
	lw	a0,68(s1)
	mv	a2,s2
	mv	a1,s4
	call	memcpy
	sw	s2,72(s1)
	.align	1
.L993:
	lw	a2,64(s1)
	lw	a1,56(s1)
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	li	a0,0
	j	.L984
	.align	1
.L986:
	lw	a2,72(s1)
	lw	a1,68(s1)
	lw	a0,56(s1)
	call	memcpy
	lw	a5,72(s1)
	srli	a5,a5,2
	sw	a5,96(s1)
	j	.L993
	.size	vcsUpdateRegConfRT, .-vcsUpdateRegConfRT
	.section	.rodata.str1.4
	.align	2
.LC134:
	.string	"* i = %d, nMatchNum = %d, bHoldByVeHw = %d, cnt = %d"
	.text
	.align	1
	.globl	selectDstRegConfIdx
	.type	selectDstRegConfIdx, @function
selectDstRegConfIdx:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	sw	s10,0(sp)
	addi	s0,sp,48
	lw	a5,0(a0)
	bne	a5,zero,.L1004
	lw	a5,192(a0)
	bne	a5,zero,.L1005
	.align	1
.L1012:
	li	s2,0
	.align	1
.L1003:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	lw	s9,4(sp)
	lw	s10,0(sp)
	mv	a0,s2
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L1005:
	lw	a5,328(a0)
	li	s2,2
	bne	a5,zero,.L1003
	.align	1
.L1007:
	li	s2,1
	j	.L1003
	.align	1
.L1004:
	lui	s6,%hi(.LANCHOR0+408)
	lui	s7,%hi(CDC_LOG_LEVEL_NAME)
	mv	s1,a0
	addi	s4,a0,96
	li	s2,-1
	li	s5,0
	li	s3,0
	lui	s8,%hi(CDC_GLOBAL_LOG_LEVEL)
	addi	s6,s6,%lo(.LANCHOR0+408)
	addi	s7,s7,%lo(CDC_LOG_LEVEL_NAME)
	lui	s9,%hi(.LC0)
	lui	s10,%hi(.LC7)
	.align	1
.L1010:
	lw	a5,0(s4)
	bne	a5,zero,.L1008
	addi	s5,s5,1
	mv	s2,s3
	.align	1
.L1008:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	a5,2
	bgtu	a4,a5,.L1009
	lw	a1,8(s7)
	li	a4,4096
	addi	a4,a4,-1000
	mv	a3,s6
	addi	a2,s9,%lo(.LC0)
	addi	a0,s10,%lo(.LC7)
	call	printk
	lw	a4,4(s4)
	lw	a3,0(s4)
	lui	a0,%hi(.LC134)
	addi	a0,a0,%lo(.LC134)
	mv	a2,s5
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L1009:
	addi	s4,s4,136
	bnec	s3,1,.L1013
	ble	s5,s3,.L1003
	lw	a5,96(s1)
	bne	a5,zero,.L1014
	lw	a5,100(s1)
	li	a4,-1
	li	s2,0
	beq	a5,a4,.L1012
	.align	1
.L1011:
	lw	a4,232(s1)
	bne	a4,zero,.L1003
	lw	a4,236(s1)
	li	a3,-1
	beq	a4,a3,.L1007
	beq	a5,a3,.L1007
	ble	a5,a4,.L1003
	j	.L1007
	.align	1
.L1013:
	li	s3,1
	j	.L1010
	.align	1
.L1014:
	li	a5,-1
	li	s2,-1
	j	.L1011
	.size	selectDstRegConfIdx, .-selectDstRegConfIdx
	.section	.rodata.str1.4
	.align	2
.LC135:
	.string	"%s: %s <%s:%u>: \033[40;31mvalid param: %p, %p\033[0m\n"
	.align	2
.LC136:
	.string	"%s: %s <%s:%u>: \033[40;31mnUpdateNum[%d] is error\033[0m\n"
	.align	2
.LC137:
	.string	"pRegConfParam->nUpdateNum = %d, nRegUpdateCnt = %d, idx = %d"
	.align	2
.LC138:
	.string	"%s: %s <%s:%u>: \033[40;31merror: can not find regCong buffer\033[0m\n"
	.align	2
.LC139:
	.string	"%s: %s <%s:%u>: \033[40;31mupdate info error: pRegConfBuf = %p, nRegConfBufSize = %d\033[0m\n"
	.align	2
.LC140:
	.string	"nInRegFrameConfBufSize = %d, nInBufSize = %d"
	.align	2
.LC141:
	.string	"%s: %s <%s:%u>: \033[40;31mnInRegFrameConfBufSize is overflow: %d, %d\033[0m\n"
	.align	2
.LC142:
	.string	"%s: %s <%s:%u>: \033[40;31mnRegUpdateCnt[%d] maybe overflow\033[0m\n"
	.align	2
.LC143:
	.string	"chID[%d], pCurRegConf->nRegUpdateCnt = %d, idx = %d, bIsMainFrame = %d"
	.text
	.align	1
	.globl	vcsUpdateRegConf
	.type	vcsUpdateRegConf, @function
vcsUpdateRegConf:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	addi	s0,sp,80
	sw	ra,76(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	sw	s11,28(sp)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	mv	s1,a0
	mv	s3,a1
	bgtu	a4,a5,.L1020
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+428)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-946
	addi	a3,a3,%lo(.LANCHOR0+428)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC33)
	addi	a0,a0,%lo(.LC33)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L1020:
	beq	s1,zero,.L1021
	bne	s3,zero,.L1022
	.align	1
.L1021:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	li	s2,-1
	bgtu	a4,a5,.L1019
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+428)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC135)
	lw	a1,24(a1)
	mv	a6,s3
	mv	a5,s1
	addi	a4,a4,-943
	addi	a3,a3,%lo(.LANCHOR0+428)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC135)
	call	printk
	.align	1
.L1019:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
	mv	a0,s2
	lw	s2,64(sp)
	addi	sp,sp,80
	jr	ra
	.align	1
.L1022:
	lw	a5,56(s3)
	li	a4,1
	addi	a3,a5,-1
	bleu	a3,a4,.L1024
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,6
	li	s2,-1
	bgtu	a3,a4,.L1019
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+428)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC136)
	addi	a4,a4,-937
	addi	a3,a3,%lo(.LANCHOR0+428)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC136)
	call	printk
	j	.L1019
	.align	1
.L1024:
	addi	s7,s1,340
	lui	s4,%hi(.LANCHOR0+428)
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	mv	a0,s7
	mv	s11,s3
	li	s8,0
	addi	s4,s4,%lo(.LANCHOR0+428)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lui	s9,%hi(.LC0)
	lui	s10,%hi(.LC7)
	call	mutex_lock
	.align	1
.L1025:
	lw	a5,56(s3)
	bgtu	a5,s8,.L1037
	mv	a0,s7
	call	mutex_unlock
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	li	s2,0
	bgtu	a4,a5,.L1019
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+428)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-854
	addi	a3,a3,%lo(.LANCHOR0+428)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC62)
	addi	a0,a0,%lo(.LC62)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L1019
	.align	1
.L1037:
	mv	a0,s1
	call	selectDstRegConfIdx
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	mv	s6,a0
	bgtu	a4,a5,.L1026
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,-920
	mv	a3,s4
	addi	a2,s9,%lo(.LC0)
	addi	a0,s10,%lo(.LC7)
	call	printk
	lui	a5,%hi(.LC137)
	lw	a2,336(s1)
	lw	a1,56(s3)
	addi	a0,a5,%lo(.LC137)
	mv	a3,s6
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L1026:
	li	a5,1
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bleu	s6,a5,.L1027
	li	a5,6
	bgtu	a4,a5,.L1034
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+428)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC138)
	lw	a1,24(a5)
	addi	a4,a4,-914
	addi	a3,a3,%lo(.LANCHOR0+428)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC138)
	call	printk
	.align	1
.L1034:
	mv	a0,s7
	li	s2,-1
	call	mutex_unlock
	j	.L1019
	.align	1
.L1027:
	lw	a5,0(s11)
	beq	a5,zero,.L1029
	lw	a3,4(s11)
	bne	a3,zero,.L1030
	.align	1
.L1029:
	li	a3,6
	bgtu	a4,a3,.L1034
	li	a4,28
	mul	s8,s8,a4
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	add	s3,s3,s8
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+428)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC139)
	lw	a6,4(s3)
	lw	a1,24(a1)
	addi	a4,a4,-906
	addi	a3,a3,%lo(.LANCHOR0+428)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC139)
	.align	1
.L1048:
	call	printk
	j	.L1034
	.align	1
.L1030:
	li	a5,2
	bgtu	a4,a5,.L1032
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,-900
	mv	a3,s4
	addi	a2,s9,%lo(.LC0)
	addi	a0,s10,%lo(.LC7)
	call	printk
	li	a5,136
	mul	a5,s6,a5
	lw	a1,4(s11)
	lui	a0,%hi(.LC140)
	add	a5,s1,a5
	lw	a2,128(a5)
	addi	a0,a0,%lo(.LC140)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L1032:
	li	a4,136
	mul	a4,s6,a4
	lw	a5,4(s11)
	add	t1,s1,a4
	lw	a6,128(t1)
	bleu	a5,a6,.L1033
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,6
	bgtu	a3,a4,.L1034
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+428)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC141)
	lw	a1,24(a1)
	addi	a4,a4,-897
	addi	a3,a3,%lo(.LANCHOR0+428)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC141)
	j	.L1048
	.align	1
.L1033:
	addi	a3,t1,128
	lw	a1,0(s11)
	lw	a0,4(a3)
	mv	a2,a5
	sw	a4,-76(s0)
	sw	t1,-72(s0)
	sw	a3,-68(s0)
	call	memcpy
	lw	a5,4(s11)
	lw	a3,-68(s0)
	lw	t1,-72(s0)
	sw	a5,8(a3)
	lw	a5,124(t1)
	lw	a4,-76(s0)
	sw	a5,28(a3)
	addi	a0,a4,164
	sw	zero,152(t1)
	lw	a5,8(s11)
	li	a2,4
	addi	a1,s11,12
	add	a0,s1,a0
	sw	a5,52(a3)
	call	memcpy
	lw	a5,336(s1)
	li	a4,-2147483648
	addi	a5,a5,1
	xori	a4,a4,-1
	sw	a5,336(s1)
	bne	a5,a4,.L1035
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,6
	bgtu	a3,a4,.L1035
	li	a4,4096
	lui	a0,%hi(.LC142)
	lw	a1,24(s5)
	addi	a4,a4,-868
	mv	a3,s4
	addi	a2,s9,%lo(.LC0)
	addi	a0,a0,%lo(.LC142)
	call	printk
	.align	1
.L1035:
	li	a5,136
	mul	a5,s6,a5
	li	a4,1
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	add	a5,s1,a5
	sw	a4,192(a5)
	lw	a4,336(s1)
	sw	a4,100(a5)
	lw	a4,16(s11)
	sw	a4,108(a5)
	lw	a4,20(s11)
	sw	a4,112(a5)
	lw	a4,24(s11)
	sw	a4,116(a5)
	li	a4,2
	bgtu	a3,a4,.L1036
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,-859
	mv	a3,s4
	addi	a2,s9,%lo(.LC0)
	addi	a0,s10,%lo(.LC7)
	sw	a5,-68(s0)
	call	printk
	lw	a5,-68(s0)
	lw	a1,400(s1)
	lw	a4,112(a5)
	lw	a2,100(a5)
	lui	a0,%hi(.LC143)
	addi	a0,a0,%lo(.LC143)
	mv	a3,s6
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L1036:
	addi	s8,s8,1
	addi	s11,s11,28
	j	.L1025
	.size	vcsUpdateRegConf, .-vcsUpdateRegConf
	.align	1
	.globl	vcsSetCallbackEnc
	.type	vcsSetCallbackEnc, @function
vcsSetCallbackEnc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	beq	a0,zero,.L1050
	bne	a1,zero,.L1051
	.align	1
.L1050:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L1049
	mv	a6,a1
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a0
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+448)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC135)
	lw	a1,24(a1)
	addi	a4,a4,-844
	addi	a3,a3,%lo(.LANCHOR0+448)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC135)
	call	printk
	.align	1
.L1049:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L1051:
	li	s1,0
	sw	a1,364(a0)
	sw	a2,368(a0)
	j	.L1049
	.size	vcsSetCallbackEnc, .-vcsSetCallbackEnc
	.align	1
	.globl	vcsSetCallbackSubEnc
	.type	vcsSetCallbackSubEnc, @function
vcsSetCallbackSubEnc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	beq	a0,zero,.L1059
	bne	a1,zero,.L1060
	.align	1
.L1059:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L1058
	mv	a6,a1
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a0
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+468)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC135)
	lw	a1,24(a1)
	addi	a4,a4,-828
	addi	a3,a3,%lo(.LANCHOR0+468)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC135)
	call	printk
	.align	1
.L1058:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L1060:
	li	s1,0
	sw	a1,372(a0)
	sw	a2,376(a0)
	j	.L1058
	.size	vcsSetCallbackSubEnc, .-vcsSetCallbackSubEnc
	.section	.rodata.str1.4
	.align	2
.LC144:
	.string	"%s: %s <%s:%u>: start: nInFrameRegBufSize = %d, outSize = %d\n"
	.align	2
.LC145:
	.string	"%s: %s <%s:%u>: \033[40;31mparam is null, pVcs = %p\033[0m\n"
	.align	2
.LC146:
	.string	"%s: %s <%s:%u>: should not set in-frame-reg-buf-size again\n"
	.align	2
.LC147:
	.string	"%s: %s <%s:%u>: should not set out-frame-reg-buf-size again\n"
	.align	2
.LC148:
	.string	"in-frame-reg-buf: VirAddr = %p, phy = 0x%x, BufSize = %d, i = %d"
	.align	2
.LC149:
	.string	"out-frame-reg-buf: VirAddr = %p, phy = 0x%x, BufSize = %d, i = %d"
	.text
	.align	1
	.globl	vcsSetFrameRegBufSize
	.type	vcsSetFrameRegBufSize, @function
vcsSetFrameRegBufSize:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	sw	s11,12(sp)
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	mv	s2,a0
	mv	s4,a1
	mv	s1,a2
	bgtu	a4,a5,.L1068
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a6,a2
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+492)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC144)
	lw	a1,12(a1)
	mv	a5,s4
	addi	a4,a4,-813
	addi	a3,a3,%lo(.LANCHOR0+492)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC144)
	call	printk
	.align	1
.L1068:
	bne	s2,zero,.L1069
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bleu	a4,a5,.L1070
	.align	1
.L1102:
	li	s1,-1
	.align	1
.L1067:
	lw	ra,60(sp)
	lw	s0,56(sp)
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
	mv	a0,s1
	lw	s1,52(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L1070:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+492)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC145)
	lw	a1,24(a1)
	li	a5,0
	addi	a4,a4,-809
	addi	a3,a3,%lo(.LANCHOR0+492)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC145)
	.align	1
.L1103:
	call	printk
	j	.L1102
	.align	1
.L1069:
	lw	a5,352(s2)
	beq	a5,zero,.L1072
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,5
	bgtu	a4,a5,.L1072
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+492)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC146)
	lw	a1,20(a5)
	addi	a4,a4,-803
	addi	a3,a3,%lo(.LANCHOR0+492)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC146)
	call	printk
	.align	1
.L1072:
	lw	a5,356(s2)
	beq	a5,zero,.L1073
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,5
	bgtu	a4,a5,.L1073
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+492)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC147)
	lw	a1,20(a5)
	addi	a4,a4,-799
	addi	a3,a3,%lo(.LANCHOR0+492)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC147)
	call	printk
	.align	1
.L1073:
	lui	a5,%hi(pVcsGloblaCxt)
	lw	a5,%lo(pVcsGloblaCxt)(a5)
	sw	s1,356(s2)
	sw	s4,352(s2)
	lui	s8,%hi(.LANCHOR0+492)
	lui	s9,%hi(CDC_LOG_LEVEL_NAME)
	lw	s4,336(a5)
	lw	s6,328(a5)
	lw	s7,332(a5)
	addi	s1,s2,120
	li	s5,0
	addi	s8,s8,%lo(.LANCHOR0+492)
	addi	s9,s9,%lo(CDC_LOG_LEVEL_NAME)
	.align	1
.L1083:
	lw	a0,12(s1)
	beq	a0,zero,.L1074
	call	kfree
	sw	zero,12(s1)
	.align	1
.L1074:
	lw	a0,352(s2)
	li	s10,4096
	addi	a1,s10,-576
	call	__kmalloc
	sw	a0,12(s1)
	bne	a0,zero,.L1075
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a3,a5,.L1102
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+492)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC83)
	lw	a5,352(s2)
	lw	a1,24(a1)
	addi	a4,s10,-776
	addi	a3,a3,%lo(.LANCHOR0+492)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC83)
	j	.L1103
	.align	1
.L1084:
	li	s5,1
	j	.L1083
	.align	1
.L1075:
	lw	s10,352(s2)
	li	a1,0
	mv	a2,s10
	call	memset
	lw	a4,428(s2)
	lw	a5,0(a4)
	add	a5,a5,s10
	sw	a5,0(a4)
	lw	a1,0(s1)
	beq	a1,zero,.L1077
	mv	a3,s7
	mv	a2,s6
	mv	a0,s4
	call	__EncAdapterMemPfree
	.align	1
.L1077:
	sw	zero,0(s1)
	lw	a1,352(s2)
	mv	a3,s7
	mv	a2,s6
	mv	a0,s4
	call	__EncAdapterMemPalloc
	mv	s11,a0
	bne	a0,zero,.L1078
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L1102
	li	a4,4096
	lw	a5,352(s2)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a4,a4,-762
	.align	1
.L1104:
	lui	a3,%hi(.LANCHOR0+492)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC107)
	lw	a1,24(a1)
	addi	a3,a3,%lo(.LANCHOR0+492)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC107)
	j	.L1103
	.align	1
.L1078:
	lw	a2,352(s2)
	li	a1,0
	call	memset
	lw	a2,352(s2)
	mv	a1,s11
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a2,432(s2)
	lw	a1,352(s2)
	lw	a3,0(a2)
	mv	a0,s4
	add	a3,a3,a1
	sw	a3,0(a2)
	mv	a1,s11
	sw	s11,0(s1)
	call	__EncAdapterMemGetPhysicAddress
	sw	a0,4(s1)
	lw	a5,352(s2)
	sw	a0,36(s1)
	sw	a5,8(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L1079
	lui	a5,%hi(.LC7)
	lw	a1,8(s9)
	li	a4,4096
	lui	a2,%hi(.LC0)
	addi	a4,a4,-749
	mv	a3,s8
	addi	a2,a2,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lui	a5,%hi(.LC148)
	lw	a3,8(s1)
	lw	a2,4(s1)
	lw	a1,0(s1)
	addi	a0,a5,%lo(.LC148)
	mv	a4,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L1079:
	lw	a1,20(s1)
	beq	a1,zero,.L1080
	mv	a3,s7
	mv	a2,s6
	mv	a0,s4
	call	__EncAdapterMemPfree
	.align	1
.L1080:
	sw	zero,20(s1)
	lw	a1,356(s2)
	mv	a3,s7
	mv	a2,s6
	mv	a0,s4
	call	__EncAdapterMemPalloc
	mv	s11,a0
	bne	a0,zero,.L1081
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L1102
	li	a4,4096
	lw	a5,356(s2)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a4,a4,-736
	j	.L1104
	.align	1
.L1081:
	lw	a2,356(s2)
	li	a1,0
	call	memset
	lw	a2,356(s2)
	mv	a1,s11
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a2,432(s2)
	lw	a1,356(s2)
	lw	a3,0(a2)
	mv	a0,s4
	add	a3,a3,a1
	sw	a3,0(a2)
	mv	a1,s11
	sw	s11,20(s1)
	call	__EncAdapterMemGetPhysicAddress
	sw	a0,24(s1)
	lw	a5,356(s2)
	sw	a0,52(s1)
	sw	a5,28(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L1082
	lui	a5,%hi(.LC7)
	lw	a1,8(s9)
	li	a4,4096
	lui	a2,%hi(.LC0)
	addi	a4,a4,-723
	mv	a3,s8
	addi	a2,a2,%lo(.LC0)
	addi	a0,a5,%lo(.LC7)
	call	printk
	lw	a3,28(s1)
	lw	a2,24(s1)
	lw	a1,20(s1)
	lui	a0,%hi(.LC149)
	addi	a0,a0,%lo(.LC149)
	mv	a4,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L1082:
	sw	s2,64(s1)
	addi	s1,s1,136
	bnec	s5,1,.L1084
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	li	s1,0
	bgtu	a4,a5,.L1067
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+492)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-716
	addi	a3,a3,%lo(.LANCHOR0+492)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC62)
	addi	a0,a0,%lo(.LC62)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L1067
	.size	vcsSetFrameRegBufSize, .-vcsSetFrameRegBufSize
	.align	1
	.globl	vcsSetFbm
	.type	vcsSetFbm, @function
vcsSetFbm:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a3,2
	mv	a5,a0
	mv	a6,a1
	mv	s1,a4
	bgtu	a2,a3,.L1106
	sw	a1,-24(s0)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a0,-20(s0)
	li	a4,4096
	lw	a1,8(a1)
	lui	a3,%hi(.LANCHOR0+516)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-707
	addi	a3,a3,%lo(.LANCHOR0+516)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC33)
	addi	a0,a0,%lo(.LC33)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	lw	a6,-24(s0)
	lw	a5,-20(s0)
	.align	1
.L1106:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	beq	a5,zero,.L1107
	bne	a6,zero,.L1108
	.align	1
.L1107:
	li	a3,6
	li	s1,-1
	bgtu	a4,a3,.L1105
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+516)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC135)
	lw	a1,24(a1)
	addi	a4,a4,-704
	addi	a3,a3,%lo(.LANCHOR0+516)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC135)
	call	printk
	.align	1
.L1105:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L1108:
	sw	a6,416(a5)
	li	a5,2
	li	s1,0
	bgtu	a4,a5,.L1105
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+516)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-699
	addi	a3,a3,%lo(.LANCHOR0+516)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lui	a0,%hi(.LC62)
	addi	a0,a0,%lo(.LC62)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	j	.L1105
	.size	vcsSetFbm, .-vcsSetFbm
	.align	1
	.globl	vcsNotifyReadyToEncode
	.type	vcsNotifyReadyToEncode, @function
vcsNotifyReadyToEncode:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	li	a5,4
	sw	a5,-36(s0)
	lui	a5,%hi(pVcsGloblaCxt)
	lw	a5,%lo(pVcsGloblaCxt)(a5)
	addi	a1,s0,-36
	lw	a0,340(a5)
	sw	zero,-32(s0)
	sw	zero,-28(s0)
	sw	zero,-24(s0)
	sw	zero,-20(s0)
	call	CdcMessageQueuePostMessage
	lw	ra,44(sp)
	lw	s0,40(sp)
	li	a0,0
	addi	sp,sp,48
	jr	ra
	.size	vcsNotifyReadyToEncode, .-vcsNotifyReadyToEncode
	.section	.rodata.str1.4
	.align	2
.LC150:
	.string	"%s: %s <%s:%u>: valid_off_cxt_num %d is err.\n"
	.align	2
.LC151:
	.string	"%s: %s <%s:%u>: \033[40;31mcannot match the channel cxt\033[0m\n"
	.align	2
.LC152:
	.string	"%s: %s <%s:%u>: scheThreadExitFlag = %d\n"
	.align	2
.LC153:
	.string	"%s: %s <%s:%u>: exit schedulerThread ok\n"
	.text
	.align	1
	.globl	vcsDestroy
	.type	vcsDestroy, @function
vcsDestroy:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s3,28(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	addi	s0,sp,48
	lui	s1,%hi(pVcsGloblaCxt)
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lui	s5,%hi(.LANCHOR1)
	mv	s2,a0
	addi	a0,s5,%lo(.LANCHOR1)
	lw	s6,336(a5)
	lw	s7,328(a5)
	lw	s8,332(a5)
	call	mutex_lock
	li	a2,0
	li	a1,3
	mv	a0,s2
	call	postMessgaeAndWait.isra.0
	lw	a5,412(s2)
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	beq	a5,zero,.L1119
	lw	a5,404(s2)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	bne	a5,zero,.L1120
	lw	a2,%lo(pVcsGloblaCxt)(s1)
	lw	a4,1540(a2)
	beq	a4,zero,.L1121
	addi	a4,a4,-1
	li	a5,2
	sw	a4,1540(a2)
	bgtu	a3,a5,.L1123
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+528)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-662
	addi	a3,a3,%lo(.LANCHOR0+528)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lui	a0,%hi(.LC114)
	lw	a1,1540(a5)
	addi	a0,a0,%lo(.LC114)
	.align	1
.L1214:
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	printk
	.align	1
.L1123:
	addi	s3,s2,120
	addi	s9,s2,392
	.align	1
.L1130:
	lw	a0,12(s3)
	beq	a0,zero,.L1126
	call	kfree
	sw	zero,12(s3)
	.align	1
.L1126:
	lw	a1,0(s3)
	beq	a1,zero,.L1127
	mv	a3,s8
	mv	a2,s7
	mv	a0,s6
	call	__EncAdapterMemPfree
	.align	1
.L1127:
	lw	a1,20(s3)
	beq	a1,zero,.L1128
	mv	a3,s8
	mv	a2,s7
	mv	a0,s6
	call	__EncAdapterMemPfree
	.align	1
.L1128:
	lw	a0,68(s3)
	beq	a0,zero,.L1129
	call	kfree
	sw	zero,68(s3)
	.align	1
.L1129:
	addi	s3,s3,136
	bne	s3,s9,.L1130
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	li	s3,0
	addi	a4,a5,436
	li	a3,256
	.align	1
.L1144:
	lw	a2,0(a4)
	bne	a2,s2,.L1131
	lw	a4,412(s2)
	bne	a4,zero,.L1132
	addi	a3,a5,368
	.align	1
.L1137:
	lw	a2,0(a3)
	bne	a2,s2,.L1133
	lea.w	a4,a5,a4
	sw	zero,368(a4)
	lw	a4,432(a5)
	beq	a4,zero,.L1134
	addi	a4,a4,-1
	sw	a4,432(a5)
	.align	1
.L1135:
	lw	a0,444(s2)
	beq	a0,zero,.L1140
	call	kfree
	sw	zero,444(s2)
	.align	1
.L1140:
	beq	s2,zero,.L1141
	mv	a0,s2
	call	kfree
	.align	1
.L1141:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lea.w	s3,a5,s3
	sw	zero,436(s3)
	lw	a4,1556(a5)
	addi	a4,a4,-1
	sw	a4,1556(a5)
	beq	a4,zero,.L1142
	.align	1
.L1143:
	addi	a0,s5,%lo(.LANCHOR1)
	li	s1,0
	call	mutex_unlock
	j	.L1118
	.align	1
.L1120:
	bnec	a5,1,.L1121
	lw	a2,%lo(pVcsGloblaCxt)(s1)
	lw	a4,1544(a2)
	beq	a4,zero,.L1121
	addi	a4,a4,-1
	li	a5,2
	sw	a4,1544(a2)
	bgtu	a3,a5,.L1123
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+528)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-657
	addi	a3,a3,%lo(.LANCHOR0+528)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lui	a0,%hi(.LC115)
	lw	a1,1544(a5)
	addi	a0,a0,%lo(.LC115)
	j	.L1214
	.align	1
.L1121:
	li	a4,6
	li	s1,-1
	bgtu	a3,a4,.L1118
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+528)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC116)
	lw	a1,24(a1)
	addi	a4,a4,-653
	addi	a3,a3,%lo(.LANCHOR0+528)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC116)
	call	printk
	.align	1
.L1118:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	lw	s9,4(sp)
	mv	a0,s1
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L1119:
	lw	a4,%lo(pVcsGloblaCxt)(s1)
	lw	a5,1536(a4)
	addi	a5,a5,-1
	sw	a5,1536(a4)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L1123
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+528)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC7)
	addi	a4,a4,-646
	addi	a3,a3,%lo(.LANCHOR0+528)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC7)
	call	printk
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lui	a0,%hi(.LC117)
	lw	a1,1536(a5)
	addi	a0,a0,%lo(.LC117)
	j	.L1214
	.align	1
.L1134:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,5
	bgtu	a4,a5,.L1135
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a1)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+528)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC150)
	li	a5,0
	addi	a4,a4,-605
	addi	a3,a3,%lo(.LANCHOR0+528)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC150)
	call	printk
	j	.L1135
	.align	1
.L1133:
	addi	a4,a4,1
	addi	a3,a3,4
	bnec	a4,16,.L1137
	j	.L1135
	.align	1
.L1132:
	bnec	a4,1,.L1135
	lw	a3,408(s2)
	lw	a4,404(s2)
	lea.h	a4,a3,a4
	lea.w	a4,a5,a4
	lw	a3,348(a4)
	bne	a3,s2,.L1139
	sw	zero,348(a4)
	.align	1
.L1139:
	lw	a4,364(a5)
	bne	a4,s2,.L1135
	sw	zero,364(a5)
	sw	zero,1568(a5)
	j	.L1135
	.align	1
.L1131:
	addi	s3,s3,1
	addi	a4,a4,4
	bne	s3,a3,.L1144
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L1158
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+528)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC151)
	lw	a1,24(a5)
	addi	a4,a4,-574
	addi	a3,a3,%lo(.LANCHOR0+528)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC151)
	call	printk
	.align	1
.L1158:
	addi	a0,s5,%lo(.LANCHOR1)
	li	s1,-1
	call	mutex_unlock
	j	.L1118
	.align	1
.L1142:
	lw	a0,1480(a5)
	beq	a0,zero,.L1146
	call	vcuStop
	.align	1
.L1146:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	li	a4,1
	sw	a4,1464(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,3
	bgtu	a4,a5,.L1147
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+528)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC152)
	lw	a1,12(a1)
	li	a5,1
	addi	a4,a4,-561
	addi	a3,a3,%lo(.LANCHOR0+528)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC152)
	call	printk
	.align	1
.L1147:
	lw	a0,%lo(pVcsGloblaCxt)(s1)
	addi	a0,a0,1516
	call	up
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1460(a5)
	call	kthread_stop
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,3
	bgtu	a4,a5,.L1148
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+528)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC153)
	lw	a1,12(a5)
	addi	a4,a4,-558
	addi	a3,a3,%lo(.LANCHOR0+528)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC153)
	call	printk
	.align	1
.L1148:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,340(a5)
	beq	a0,zero,.L1149
	call	CdcMessageQueueDestroy
	.align	1
.L1149:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a4,328(a5)
	beq	a4,zero,.L1150
	lw	a4,4(a4)
	lw	a0,332(a5)
	jalr	a4
	.align	1
.L1150:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1480(a5)
	beq	a0,zero,.L1151
	call	vcuDestroy
	.align	1
.L1151:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	li	s2,0
	lw	s3,336(a5)
	lw	s4,328(a5)
	lw	s6,332(a5)
	li	s7,52
	.align	1
.L1153:
	mul	a4,s2,s7
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	add	a5,a5,a4
	lw	a1,24(a5)
	beq	a1,zero,.L1152
	mv	a3,s6
	mv	a2,s4
	mv	a0,s3
	call	__EncAdapterMemPfree
	.align	1
.L1152:
	addi	s2,s2,1
	bnec	s2,6,.L1153
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a5,336(a5)
	beq	a5,zero,.L1154
	lw	a5,8(a5)
	jalr	a5
	.align	1
.L1154:
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	lw	a0,1600(a5)
	beq	a0,zero,.L1155
	call	kfree
	lw	a5,%lo(pVcsGloblaCxt)(s1)
	sw	zero,1600(a5)
	.align	1
.L1155:
	lw	a0,%lo(pVcsGloblaCxt)(s1)
	beq	a0,zero,.L1156
	call	vfree
	.align	1
.L1156:
	sw	zero,%lo(pVcsGloblaCxt)(s1)
	j	.L1143
	.size	vcsDestroy, .-vcsDestroy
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
.LC154:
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
	sw	s1,4(sp)
	mv	a5,a0
	mv	a2,a1
	beq	a0,zero,.L1218
	bne	a1,zero,.L1219
	.align	1
.L1218:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	li	s1,1
	bgtu	a3,a4,.L1217
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a6,a2
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+540)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC154)
	lw	a1,24(a1)
	addi	a4,a4,-501
	addi	a3,a3,%lo(.LANCHOR0+540)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC154)
	call	printk
	.align	1
.L1217:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L1219:
	li	a1,2
	li	s1,0
	call	postMessgaeAndWait.isra.0
	j	.L1217
	.size	vcsDebug_GetRegInfoData, .-vcsDebug_GetRegInfoData
	.globl	VcsMutex
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 20
__FUNCTION__.15:
	.string	"updateOnlineRegConf"
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 22
__FUNCTION__.22:
	.string	"chooseNewestRegConf_1"
	.zero	2
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 20
__FUNCTION__.23:
	.string	"chooseNewestRegConf"
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 38
__FUNCTION__.16:
	.string	"updateOnlineInfoFromCsiImageStitching"
	.zero	2
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 24
__FUNCTION__.14:
	.string	"updateOnlineInfoFromCsi"
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 19
__FUNCTION__.9:
	.string	"postMessgaeAndWait"
	.zero	1
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 12
__FUNCTION__.21:
	.string	"dumpRegInfo"
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 19
__FUNCTION__.19:
	.string	"processFinishGroup"
	.zero	1
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 23
__FUNCTION__.18:
	.string	"showInFrameRegConfInfo"
	.zero	1
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 23
__FUNCTION__.20:
	.string	"updateRegConfToVcu_new"
	.zero	1
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 15
__FUNCTION__.17:
	.string	"doOnlineEncode"
	.zero	1
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 20
__FUNCTION__.13:
	.string	"doToghterlineEncode"
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 16
__FUNCTION__.24:
	.string	"doOfflineEncode"
	.type	__FUNCTION__.27, @object
	.size	__FUNCTION__.27, 24
__FUNCTION__.27:
	.string	"threadProcess_scheduler"
	.type	__FUNCTION__.26, @object
	.size	__FUNCTION__.26, 17
__FUNCTION__.26:
	.string	"setupDumpRegInfo"
	.zero	3
	.type	__FUNCTION__.25, @object
	.size	__FUNCTION__.25, 15
__FUNCTION__.25:
	.string	"getRegInfoData"
	.zero	1
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 23
__FUNCTION__.12:
	.string	"checkIsReadyToDoEncode"
	.zero	1
	.type	__FUNCTION__.28, @object
	.size	__FUNCTION__.28, 10
__FUNCTION__.28:
	.string	"vcsCreate"
	.zero	2
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 9
__FUNCTION__.10:
	.string	"vcsStart"
	.zero	3
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 19
__FUNCTION__.8:
	.string	"vcsUpdateRegConfRT"
	.zero	1
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 20
__FUNCTION__.7:
	.string	"selectDstRegConfIdx"
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 17
__FUNCTION__.6:
	.string	"vcsUpdateRegConf"
	.zero	3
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
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	VcsMutex, @object
	.size	VcsMutex, 12
VcsMutex:
	.word	0
	.word	VcsMutex+4
	.word	VcsMutex+4
	.section	.sbss,"aw",@nobits
	.align	2
	.type	pVcsGloblaCxt, @object
	.size	pVcsGloblaCxt, 4
pVcsGloblaCxt:
	.zero	4
	.section	.srodata,"a"
	.align	2
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 8
__FUNCTION__.11:
	.string	"vcsInit"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
