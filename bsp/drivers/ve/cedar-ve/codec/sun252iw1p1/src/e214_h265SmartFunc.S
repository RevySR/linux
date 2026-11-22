	.option nopic
	.text
	.align	1
	.type	setISPRecBackgroundCtuCfg.isra.0, @function
setISPRecBackgroundCtuCfg.isra.0:
	addi	sp,sp,-80
	sw	s6,48(sp)
	li	s6,20480
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s10,32(sp)
	sw	ra,76(sp)
	sw	s9,36(sp)
	addi	s0,sp,80
	add	s6,a2,s6
	lw	s9,-1172(s6)
	mv	s4,a3
	sw	a4,-68(s0)
	mv	s8,a2
	mv	s5,a0
	mv	s3,a1
	andi	s7,a0,0xff
	li	s1,0
	li	a4,1
	li	a3,2
	li	s2,49
	li	s10,4
.L6:
	lw	a0,-1176(s6)
	mv	a1,s7
	mv	a5,s5
	beq	a0,a4,.L14
	bne	a0,a3,.L4
	mv	a0,s5
	sw	s11,28(sp)
	call	__floatsisf
	mv	s11,a0
	lw	a0,-1180(s6)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s11
	call	__divsf3
	mv	s11,a0
	lw	a0,-68(s0)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s11
	call	__mulsf3
	call	__fixsfsi
	sub	a1,s5,a0
	lw	s11,28(sp)
	slli	a5,a1,24
	srai	a5,a5,24
	andi	a1,a1,0xff
	li	a3,2
	li	a4,1
.L4:
	srai	a0,a5,7
	add	a6,s3,s1
	xor	a5,a5,a0
	sub	a5,a5,a0
	lbu	a0,0(a6)
	srli	a1,a1,7
	andi	a5,a5,31
	slli	a1,a1,5
	ori	a5,a5,-128
	or	a5,a5,a1
	andi	a1,a0,64
	or	a5,a5,a1
	addi	s1,s1,1
	sb	a5,0(a6)
	addi	s4,s4,4
	bne	s1,s10,.L6
	li	s1,20480
	add	s1,s8,s1
	lw	a4,-1176(s1)
	li	a5,2
	beq	a4,a5,.L15
.L7:
	lw	a5,4(s3)
	li	a4,-2097152
	addi	a4,a4,-65
	and	a5,a5,a4
	andi	s9,s9,0xff
	ori	a5,a5,64
	li	a4,20480
	sw	a5,4(s3)
	sb	s9,15(s3)
	sb	s9,12(s3)
	sb	s9,14(s3)
	add	s8,s8,a4
	lw	a4,-1168(s8)
	andi	a5,a5,-64
	andi	a4,a4,63
	or	a5,a5,a4
	sw	a5,4(s3)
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
.L14:
	lw	a0,0(s4)
	li	a5,-858992640
	addi	a6,a5,-819
	li	a7,69
	addi	a5,s7,-5
	addi	t1,a0,-90
	bgtu	a0,s2,.L3
	mulhu	a0,a0,a6
	srli	a0,a0,3
	sub	a5,a5,a0
	andi	a1,a5,0xff
	slli	a5,a5,24
	srai	a5,a5,24
	j	.L4
.L3:
	li	a5,160
	li	a6,-858992640
	sub	a0,a5,a0
	addi	a6,a6,-819
	mv	a5,s5
	bgtu	t1,a7,.L4
	mulhu	a5,a0,a6
	srli	a5,a5,3
	sub	a5,s7,a5
	andi	a1,a5,0xff
	slli	a5,a5,24
	srai	a5,a5,24
	j	.L4
.L15:
	lw	a0,-1172(s1)
	li	a5,15
	bgt	a0,a5,.L7
	li	s4,16
	sub	a0,s4,a0
	call	__floatsisf
	mv	a5,a0
	lw	a0,-1180(s1)
	mv	s1,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s1
	call	__divsf3
	mv	s1,a0
	lw	a0,-68(s0)
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s1
	call	__mulsf3
	call	__fixsfsi
	not	a5,a0
	srai	a5,a5,31
	and	s9,a0,a5
	ble	s9,s4,.L7
	mv	s9,s4
	j	.L7
	.size	setISPRecBackgroundCtuCfg.isra.0, .-setISPRecBackgroundCtuCfg.isra.0
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC2:
	.string	"subPic:%x, thumbVirAddr: %x, thumbPhyAddr: %x, curFrm:%d, curPartFrm:%d, pixl[0]:%d"
	.align	2
.LC3:
	.string	"\n"
	.align	2
.LC4:
	.string	"F%d memcpy Time: %d us"
	.text
	.align	1
	.globl	h265CopySubPicFromHw
	.type	h265CopySubPicFromHw, @function
h265CopySubPicFromHw:
	addi	sp,sp,-48
	li	a5,16384
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	addi	s0,sp,48
	add	a5,a0,a5
	lw	a5,1048(a5)
	li	s3,20480
	add	s3,a0,s3
	mv	s1,a0
	li	s2,4096
	lw	s7,32(a5)
	lw	s6,-900(s3)
	add	s2,s1,s2
	call	ktime_get
	mv	s5,a1
	lw	a1,-2040(s2)
	mv	a2,s6
	li	a3,0
	mv	s4,a0
	mv	a0,s7
	call	__EncAdapterMemFlushCache
	lw	a1,-2040(s2)
	lw	a0,-1024(s3)
	mv	a2,s6
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	call	memcpy
	lw	a4,0(s6)
	li	a5,2
	bleu	a4,a5,.L20
.L17:
	call	ktime_get
	lw	a4,0(s6)
	li	a5,2
	mv	s3,a0
	mv	s2,a1
	bleu	a4,a5,.L21
.L16:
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
.L20:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,63
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a1,-1024(s3)
	lw	a5,568(s2)
	lw	a4,564(s2)
	lbu	a6,0(a1)
	lw	a3,-2032(s2)
	lw	a2,-2040(s2)
	lla	a0,.LC2
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L17
.L21:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,68
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a0,s3
	mv	a1,s2
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	s2,a0
	li	a3,0
	mv	a1,s5
	mv	a0,s4
	li	a2,1000
	call	__divdi3
	li	a5,4096
	add	s1,s1,a5
	lw	a1,564(s1)
	sub	a2,s2,a0
	lla	a0,.LC4
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L16
	.size	h265CopySubPicFromHw, .-h265CopySubPicFromHw
	.align	1
	.globl	h265SetHWThumbSubPic
	.type	h265SetHWThumbSubPic, @function
h265SetHWThumbSubPic:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	li	a0,20480
	add	s2,s1,a0
	li	a5,3
	li	s3,1
	addi	a0,a0,-1748
	sw	a5,-1712(s2)
	sw	s3,-1740(s2)
	add	a0,s1,a0
	call	wbYuv_RequestEmptyBuf
	li	a5,16384
	add	a5,s1,a5
	sw	s3,1712(a5)
	lw	a4,-1712(s2)
	li	a3,4096
	add	s1,s1,a3
	sw	a4,1716(a5)
	lw	a4,-1616(s1)
	sw	a4,1720(a5)
	lw	a4,-1564(s1)
	sw	a4,1724(a5)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.size	h265SetHWThumbSubPic, .-h265SetHWThumbSubPic
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mcsi data buffer is NULL!\033[0m\n"
	.text
	.align	1
	.globl	h265GenerateSubOrgPic
	.type	h265GenerateSubOrgPic, @function
h265GenerateSubOrgPic:
	addi	sp,sp,-32
	li	a5,16384
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	add	a5,a0,a5
	addi	s0,sp,32
	lw	a4,1320(a5)
	lw	a2,0(a1)
	lw	a3,1308(a5)
	li	a5,1
	lw	s1,28(a2)
	mv	a6,a0
	andi	a7,a4,-4
	bleu	a3,a5,.L26
	andi	a7,a4,-8
.L26:
	beq	s1,zero,.L40
.L27:
	li	a2,16384
	add	a2,a6,a2
	lw	a5,1324(a2)
	li	a4,20480
	add	a6,a6,a4
	lw	a1,-1024(a6)
	beq	a5,zero,.L24
	slli	a7,a7,2
	li	a0,0
.L29:
	lw	a4,1320(a2)
	li	a5,0
	beq	a4,zero,.L31
.L30:
	add	a4,s1,a5
	lbu	a3,0(a4)
	srli	a4,a5,2
	add	a4,a1,a4
	sb	a3,0(a4)
	lw	a4,1320(a2)
	addi	a5,a5,4
	bgtu	a4,a5,.L30
.L31:
	lw	a4,-912(a6)
	lw	a5,1324(a2)
	addi	a0,a0,4
	add	s1,s1,a7
	add	a1,a1,a4
	bgtu	a5,a0,.L29
.L24:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L40:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L27
	sw	a6,-24(s0)
	sw	a7,-20(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,115
	lla	a3,.LANCHOR0+24
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	lw	a6,-24(s0)
	lw	a7,-20(s0)
	j	.L27
	.size	h265GenerateSubOrgPic, .-h265GenerateSubOrgPic
	.align	1
	.globl	motionMadCalNormal
	.type	motionMadCalNormal, @function
motionMadCalNormal:
	addi	sp,sp,-112
	li	a5,16384
	sw	s0,104(sp)
	sw	ra,108(sp)
	sw	s2,96(sp)
	sw	s5,84(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	addi	s0,sp,112
	add	a5,a0,a5
	lw	a5,1048(a5)
	li	a4,20480
	add	t4,a0,a4
	lw	a5,12(a5)
	lw	t5,-916(t4)
	li	a4,536870912
	addi	a5,a5,31
	addi	a4,a4,-4
	srli	a5,a5,3
	and	a5,a5,a4
	lw	t1,-912(t4)
	lw	a4,-1024(t4)
	lw	s5,-1020(t4)
	lw	s2,-1004(t4)
	lw	s9,-1016(t4)
	beq	t5,zero,.L57
	slli	a3,t1,3
	sw	s6,80(sp)
	sw	s7,76(sp)
	li	a1,0
	slli	s7,t1,1
	li	s6,0
	sw	s1,100(sp)
	mv	t3,a3
	sw	a5,-84(s0)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	mv	t2,a2
	li	s8,0
	li	t0,2
	li	s1,32
	sw	s2,-68(s0)
	sw	s9,-100(s0)
	mv	a3,s6
	mv	a0,a1
	mv	a5,s7
.L43:
	lw	t6,-920(t4)
	addi	a3,a3,8
	beq	t6,zero,.L56
	srai	a6,a0,31
	lw	a2,-84(s0)
	andi	a6,a6,7
	add	a6,a6,a0
	srai	a6,a6,3
	mul	s9,a6,a2
	lw	a2,-100(s0)
	sw	t3,-96(s0)
	addi	s4,a1,1
	mv	t3,a5
	add	a7,a2,a1
	li	s6,0
	li	a6,0
	sw	a4,-72(s0)
	sw	s5,-76(s0)
	sw	s9,-92(s0)
	mv	s3,a3
	mv	s11,a0
	mv	a5,t6
	mv	s9,s8
	j	.L54
.L44:
	sb	t0,0(a7)
	lw	a5,-920(t4)
	mv	a1,s4
	lw	t5,-916(t4)
	addi	s4,s4,1
	addi	a7,a7,1
	addi	s6,s6,32
	bleu	a5,a6,.L69
.L54:
	mv	a1,a6
	addi	a6,a6,8
	bgtu	s3,t5,.L44
	bltu	a5,a6,.L44
	srai	a5,s6,31
	lw	a4,-92(s0)
	andi	a5,a5,7
	add	a5,a5,s6
	srai	a5,a5,3
	add	a5,a5,a4
	mv	a2,a6
	li	a0,0
	li	s8,1
	sw	a5,-80(s0)
	sw	s3,-88(s0)
	mv	a6,a7
	mv	t5,s4
.L47:
	lw	a5,-84(s0)
	srai	s10,a0,3
	mv	s4,a1
	mul	s10,s10,a5
	lw	a5,-80(s0)
	li	s7,0
	mv	a3,s11
	add	s10,s10,a5
	lw	a5,-68(s0)
	add	s10,a5,s10
	mv	a5,a2
.L51:
	lw	a4,-72(s0)
	li	s11,0
	li	a2,0
	add	t6,a4,s4
	lw	a4,-76(s0)
	add	a7,a4,s4
.L48:
	lbu	s5,0(a7)
	lbu	s3,1(a7)
	lbu	a4,0(t6)
	lbu	s2,1(t6)
	add	a7,a7,t1
	sub	a4,a4,s5
	sub	s2,s2,s3
	srai	s3,s2,31
	srai	s5,a4,31
	xor	s2,s3,s2
	xor	a4,s5,a4
	sub	s2,s2,s3
	sub	a4,a4,s5
	addi	s3,s11,1
	add	a4,a4,s2
	add	t6,t6,t1
	add	a2,a2,a4
	li	s11,1
	bne	s3,t0,.L48
	lw	a7,-772(t4)
	addi	a2,a2,2
	srai	a2,a2,2
	lw	a4,-68(s0)
	add	a7,a7,a2
	sw	a7,-772(t4)
	beq	a4,zero,.L49
	andi	a7,a2,255
	sgt	a7,t2,a7
	addi	a7,a7,-1
	srai	t6,s7,3
	and	a7,a2,a7
	add	t6,s10,t6
	sb	a7,0(t6)
.L49:
	slt	a2,a2,t2
	addi	s7,s7,8
	and	s8,s8,a2
	addi	s4,s4,2
	bne	s7,s1,.L51
	addi	a0,a0,8
	mv	a2,a5
	mv	s11,a3
	add	a1,a1,t3
	bne	a0,s1,.L47
	mv	a7,a6
	lw	s3,-88(s0)
	mv	a6,a5
	mv	s4,t5
	bne	s8,zero,.L59
	addi	s9,s9,1
.L53:
	sb	s8,0(a7)
	lw	a5,-920(t4)
	mv	a1,s4
	lw	t5,-916(t4)
	addi	s4,s4,1
	addi	a7,a7,1
	addi	s6,s6,32
	bgtu	a5,a6,.L54
.L69:
	mv	a5,t3
	lw	a4,-72(s0)
	lw	s5,-76(s0)
	lw	t3,-96(s0)
	mv	a3,s3
	mv	a0,s11
	mv	s8,s9
.L56:
	add	a4,a4,t3
	add	s5,s5,t3
	addi	a0,a0,32
	bltu	a3,t5,.L43
	lw	s1,100(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s10,64(sp)
	lw	s11,60(sp)
.L41:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s2,96(sp)
	lw	s5,84(sp)
	lw	s9,68(sp)
	mv	a0,s8
	lw	s8,72(sp)
	addi	sp,sp,112
	jr	ra
.L59:
	li	s8,2
	j	.L53
.L57:
	li	s8,0
	j	.L41
	.size	motionMadCalNormal, .-motionMadCalNormal
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"curFrm[%d], gop[%d], %d, moveStatus:%d, SadSum:%d, SadSumTh:%d, MoDeState:%d, moRa:%d, movingTh:[%d,%d], exStaticTh: %d"
	.align	2
.LC8:
	.string	"SceneChange!!!! Frm: %d, enLV: %d, intraRatio:%d, smartScemeType: [%d], lastFrmMoveSta: [%d], movingRatio: [%d]"
	.align	2
.LC9:
	.string	"generateBackgroudMap Times : %d"
	.align	2
.LC10:
	.string	"outputWidth : %d, outputHeight : %d"
	.text
	.align	1
	.type	updateBackgroudMap.part.0, @function
updateBackgroudMap.part.0:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s4,88(sp)
	addi	s0,sp,112
	sw	ra,108(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	mv	s4,a0
	sw	a1,-72(s0)
	call	ktime_get
	li	a5,20480
	add	a5,s4,a5
	lw	a4,-812(a5)
	sw	zero,-772(a5)
	sw	a0,-80(s0)
	sw	a1,-84(s0)
	lw	a2,-1296(a5)
	bne	a4,zero,.L71
	lw	a4,-808(a5)
	beq	a4,zero,.L216
.L71:
	li	a5,20480
	add	a5,s4,a5
	lw	a4,-780(a5)
	bne	a4,zero,.L72
.L225:
	lw	a3,-1328(a5)
	lw	a4,-1332(a5)
	sw	a3,-812(a5)
.L73:
	lw	a1,-72(s0)
	li	s5,20480
	add	s5,s4,s5
	sw	a4,-808(s5)
	mv	a0,s4
	call	motionMadCalNormal
	lw	s2,-920(s5)
	lw	s3,-916(s5)
	call	__floatsisf
	addi	s2,s2,7
	addi	s3,s3,7
	srli	s2,s2,3
	srli	s3,s3,3
	mv	s6,a0
	mul	a0,s2,s3
	lw	s1,-1016(s5)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	lw	a1,.LC6
	call	__mulsf3
	call	__fixsfsi
	lw	a5,-812(s5)
	lw	a4,-808(s5)
	sw	a0,-840(s5)
	mv	s6,a0
	beq	a5,a4,.L217
	lw	a3,-836(s5)
	bne	a3,zero,.L77
	bgeu	a0,a4,.L218
.L76:
	li	a5,4096
	add	a5,s4,a5
	lw	a2,564(a5)
	li	a5,20480
	add	a5,s4,a5
	li	a3,3
	lw	a4,-772(a5)
	bgt	a2,a3,.L82
.L90:
	li	a5,20480
	add	a5,s4,a5
	lw	a3,-796(a5)
	sw	zero,-780(a5)
	bltu	a3,a4,.L88
.L83:
	li	a5,20480
	add	a5,s4,a5
	lw	a4,-784(a5)
	lw	a3,-72(s0)
	addi	a4,a4,1
	sw	a4,-784(a5)
	lw	a3,64(a3)
	bltu	a4,a3,.L91
	lw	a4,-1316(a5)
	beq	a4,zero,.L91
	li	a4,1
	sw	a4,-792(a5)
.L91:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,2
	bleu	a4,a5,.L219
.L92:
	beq	s3,zero,.L94
	beq	s2,zero,.L94
	li	s10,1
	sub	a5,s10,s2
	li	s7,-1
	sw	a5,-68(s0)
	add	a5,s1,s10
	sw	s4,-76(s0)
	li	s5,0
	add	s11,s2,s10
	li	s6,2
	add	s8,s3,s7
	add	s9,s2,s7
	mv	s4,a5
.L118:
	add	a2,s4,s7
	lw	a4,-68(s0)
	lbu	a5,0(a2)
	add	t5,s11,s7
	add	t2,a4,s7
	addi	t3,s7,2
	beq	a5,s6,.L165
	mv	a5,t2
	bne	s5,zero,.L96
	mv	a5,t5
.L96:
	mv	a1,t3
	beq	s2,s10,.L220
	addi	a6,a5,1
	beq	s5,s8,.L221
	mv	t6,t5
	mv	a0,s7
	mv	t1,t3
	mv	a7,a5
	mv	a4,t5
	li	a3,0
.L103:
	addi	t4,a4,1
.L101:
	add	a5,s1,a5
	add	a1,s1,a1
	lbu	a5,0(a5)
	lbu	a1,0(a1)
	add	t1,s1,t1
	lbu	t1,0(t1)
	add	a4,s1,a4
	lbu	a4,0(a4)
	add	a7,s1,a7
	lbu	a7,0(a7)
	addi	a5,a5,-2
	addi	a1,a1,-2
	add	a6,s1,a6
	seqz	a5,a5
	lbu	a6,0(a6)
	seqz	a1,a1
	addi	t1,t1,-2
	add	t6,s1,t6
	and	a1,a5,a1
	seqz	t1,t1
	lbu	a5,0(t6)
	addi	a4,a4,-2
	and	t1,t1,a1
	seqz	a4,a4
	addi	a7,a7,-2
	and	a4,a4,t1
	seqz	a7,a7
	addi	a6,a6,-2
	and	a7,a7,a4
	seqz	a6,a6
	addi	a5,a5,-2
	and	a6,a6,a7
	seqz	a5,a5
	and	a5,a5,a6
	beq	a5,zero,.L114
	add	t4,s1,t4
	lbu	a5,0(t4)
	addi	a5,a5,-2
	bne	a5,zero,.L114
	sb	s6,0(a2)
.L114:
	addi	a3,a3,1
	addi	a2,a2,1
	addi	a0,a0,1
	addi	t3,t3,1
	addi	t6,t5,1
	addi	t0,t2,1
	beq	s2,a3,.L113
.L227:
	lbu	a5,0(a2)
	beq	a5,s6,.L171
	beq	s5,zero,.L222
	mv	a5,t0
	mv	a1,a0
	beq	a3,s9,.L223
	addi	a6,t2,2
	mv	t1,t3
	mv	a4,t6
	beq	s5,s8,.L168
.L107:
	mv	t5,t6
	addi	a7,a5,-1
	mv	t2,t0
	addi	t6,a4,-1
	j	.L103
.L77:
	li	a4,1
	bne	a3,a4,.L76
	bgtu	a0,a5,.L76
	lw	a5,-832(s5)
	beq	a5,zero,.L76
	addi	a5,a5,-1
	sw	a5,-832(s5)
	bne	a5,zero,.L76
.L81:
	li	a5,20480
	add	a5,s4,a5
	sw	zero,-836(a5)
	li	a5,4096
	add	a5,s4,a5
	lw	a2,564(a5)
	li	a5,20480
	add	a5,s4,a5
	li	a3,3
	lw	a4,-772(a5)
	ble	a2,a3,.L90
.L82:
	lw	a3,-800(a5)
	bleu	a3,a4,.L85
	lw	a2,-836(a5)
	li	a3,1
	beq	a2,a3,.L85
	lw	a3,-776(a5)
	beq	a3,zero,.L89
	beq	a2,zero,.L224
.L89:
	li	a5,20480
	add	a5,s4,a5
	lw	a3,-796(a5)
	bltu	a3,a4,.L88
	lw	a4,-780(a5)
	li	a5,1
	bne	a4,a5,.L83
.L88:
	li	a5,20480
	add	a5,s4,a5
	sw	zero,-784(a5)
	sw	zero,-792(a5)
.L238:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,2
	bgtu	a4,a5,.L92
	j	.L219
.L216:
	lw	a4,-1340(a5)
	sw	a4,-808(a5)
	li	a5,20480
	add	a5,s4,a5
	lw	a4,-780(a5)
	beq	a4,zero,.L225
.L72:
	lw	a3,-1336(a5)
	lw	a2,-1300(a5)
	lw	a4,-1340(a5)
	sw	a3,-812(a5)
	j	.L73
.L222:
	mv	a5,t6
	mv	a1,a0
	beq	s9,a3,.L226
	addi	a6,t5,2
	mv	t1,t3
	mv	a4,t6
	bne	s8,zero,.L107
.L168:
	mv	a4,t0
	j	.L107
.L171:
	mv	t5,t6
	mv	t2,t0
	addi	a3,a3,1
	addi	a2,a2,1
	addi	a0,a0,1
	addi	t3,t3,1
	addi	t6,t5,1
	addi	t0,t2,1
	bne	s2,a3,.L227
.L113:
	addi	s5,s5,1
	add	s7,s7,s2
	bne	s3,s5,.L118
	lw	s4,-76(s0)
.L94:
	li	s5,20480
	add	s5,s4,s5
	lw	a3,-932(s5)
	lw	a4,-928(s5)
	lw	s8,-924(s5)
	lw	s7,-840(s5)
	lw	s6,-852(s5)
	li	a5,4096
	add	a5,s4,a5
	sw	a3,-936(s5)
	sw	a4,-932(s5)
	sw	s8,-928(s5)
	sw	s7,-924(s5)
	sw	s6,-856(s5)
	lw	a0,-416(a5)
	lw	a1,.LC6
	call	__mulsf3
	call	__fixsfsi
	lw	a5,-1280(s5)
	mv	s9,a0
	beq	a5,zero,.L119
	lw	a5,-864(s5)
	beq	a5,zero,.L120
	addi	a5,a5,-1
	li	a4,1
	sw	a5,-864(s5)
	sw	zero,-884(s5)
	sw	a4,-880(s5)
.L119:
	bne	s6,zero,.L123
.L126:
	li	a5,20480
	add	a5,s4,a5
	lw	a5,-1148(a5)
	beq	a5,zero,.L127
	beq	s3,zero,.L127
	beq	s2,zero,.L127
	li	t2,1
	li	s6,-1
	add	a5,s1,t2
	sw	s4,-68(s0)
	sub	s10,t2,s2
	li	s5,0
	add	s11,s2,t2
	li	s7,3
	add	s8,s3,s6
	add	s9,s2,s6
	mv	s4,a5
.L147:
	add	a6,s4,s6
	lbu	a5,0(a6)
	add	a7,s11,s6
	add	t4,s10,s6
	addi	t1,s6,2
	bleu	a5,t2,.L174
	beq	a5,s7,.L174
	mv	t5,t4
	bne	s5,zero,.L130
	mv	t5,a7
.L130:
	mv	a1,t1
	beq	s2,t2,.L228
	addi	a5,t5,1
	beq	s5,s8,.L229
	mv	t6,a7
	mv	t3,s6
	mv	a0,t1
	mv	a3,t5
	mv	a2,a7
	li	a4,0
.L135:
	addi	t0,a2,1
.L133:
	add	t5,s1,t5
	add	a0,s1,a0
	lbu	t5,0(t5)
	lbu	a0,0(a0)
	add	a1,s1,a1
	lbu	a1,0(a1)
	add	a2,s1,a2
	lbu	a2,0(a2)
	add	a3,s1,a3
	seqz	t5,t5
	add	a5,s1,a5
	lbu	a3,0(a3)
	seqz	a0,a0
	or	a0,t5,a0
	seqz	a1,a1
	lbu	t5,0(a5)
	add	t6,s1,t6
	lbu	a5,0(t6)
	or	a1,a1,a0
	seqz	a2,a2
	or	a2,a2,a1
	seqz	a3,a3
	or	a3,a3,a2
	seqz	t5,t5
	or	t5,t5,a3
	seqz	a5,a5
	or	a5,a5,t5
	bne	a5,zero,.L141
	add	t0,s1,t0
	lbu	a5,0(t0)
	beq	a5,zero,.L141
.L198:
	addi	a4,a4,1
	addi	a6,a6,1
	addi	a7,a7,1
	addi	t4,t4,1
	addi	t3,t3,1
	addi	t1,t1,1
	beq	s2,a4,.L143
.L232:
	lbu	a5,0(a6)
	bleu	a5,t2,.L198
	beq	a5,s7,.L198
	mv	a5,a7
	beq	s5,zero,.L146
	mv	a5,t4
.L146:
	mv	t5,a5
	mv	a0,t3
	beq	a4,s9,.L230
	mv	a1,t1
	addi	a5,a5,1
	mv	a2,a7
	addi	a3,t5,-1
	beq	s5,s8,.L231
	addi	t6,a2,-1
	j	.L135
.L231:
	mv	a2,t4
	addi	t6,a2,-1
	j	.L135
.L141:
	sb	t2,0(a6)
	addi	a4,a4,1
	addi	a6,a6,1
	addi	a7,a7,1
	addi	t4,t4,1
	addi	t3,t3,1
	addi	t1,t1,1
	bne	s2,a4,.L232
.L143:
	addi	s5,s5,1
	add	s6,s6,s2
	bne	s3,s5,.L147
	lw	s4,-68(s0)
.L127:
	call	ktime_get
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	li	s3,2
	mv	s2,a0
	mv	s1,a1
	bleu	a5,s3,.L233
	li	a5,4096
	add	a5,s4,a5
	lw	a4,564(a5)
	li	a5,1
	ble	a4,a5,.L70
	li	a5,16384
	add	a5,s4,a5
	lw	a0,1332(a5)
	lw	a5,1328(a5)
	addi	a0,a0,31
	addi	a5,a5,31
	srli	a0,a0,5
	srli	a5,a5,5
	mul	s5,a0,a5
.L152:
	li	a5,20480
	add	s4,s4,a5
	lw	s1,-1016(s4)
	lw	s3,-1012(s4)
	lw	s2,-1008(s4)
	call	ktime_get
	beq	s5,zero,.L160
	mv	a4,s1
	add	a0,s1,s5
	mv	a3,s2
	mv	a1,s3
	li	a7,2
	li	t1,1
	li	t3,15
	j	.L159
.L155:
	andi	a2,a5,-16
	andi	a5,a5,15
	addi	a6,a5,-1
	or	a2,a2,a6
	beq	a5,zero,.L158
	sb	a2,0(a3)
.L158:
	addi	a4,a4,1
	addi	a3,a3,1
	addi	a1,a1,1
	beq	a4,a0,.L160
.L159:
	lbu	a2,0(a4)
	lbu	a5,0(a3)
	bne	a2,a7,.L155
	lbu	a2,0(a1)
	andi	a6,a5,-16
	bgtu	a2,t1,.L155
	lw	a2,-1196(s4)
	lw	a5,-1180(s4)
	add	a5,a5,a2
	not	a2,a5
	srai	a2,a2,31
	and	a5,a5,a2
	ble	a5,t3,.L157
	li	a5,15
.L157:
	or	a5,a5,a6
	sb	a5,0(a3)
	addi	a4,a4,1
	addi	a3,a3,1
	addi	a1,a1,1
	bne	a4,a0,.L159
.L160:
	call	ktime_get
.L70:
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
.L220:
	mv	t1,s7
	beq	s5,s8,.L234
	mv	t4,t5
	mv	a0,s7
	mv	t6,t5
	mv	a6,a5
	mv	a7,a5
	mv	a4,t5
	li	a3,0
	j	.L101
.L226:
	mv	t4,t6
	beq	s8,zero,.L167
.L105:
	mv	t5,t6
	addi	a7,a5,-1
	mv	t1,a0
	mv	a6,a5
	mv	t2,t0
	addi	t6,t4,-1
	mv	a1,a0
	mv	a4,t4
	j	.L101
.L223:
	mv	t4,t6
	bne	s5,s8,.L105
.L167:
	mv	t4,t0
	j	.L105
.L221:
	mv	t6,t2
	mv	a0,s7
	mv	t1,t3
	mv	a7,a5
	mv	a4,t2
	li	a3,0
	j	.L103
.L230:
	mv	t0,a7
	addi	a3,a5,-1
	beq	s5,s8,.L235
.L138:
	addi	t6,t0,-1
	mv	a1,t3
	mv	a2,t0
	j	.L133
.L228:
	beq	s5,s8,.L236
	mv	t0,a7
	mv	t3,s6
	mv	a0,t1
	mv	t6,a7
	mv	a5,t5
	mv	a3,t5
	mv	a1,s6
	mv	a2,a7
	li	a4,0
	j	.L133
.L174:
	mv	t3,s6
	li	a4,0
	j	.L198
.L165:
	mv	a0,s7
	li	a3,0
	j	.L114
.L229:
	mv	t6,t4
	mv	t3,s6
	mv	a0,t1
	mv	a3,t5
	mv	a2,t4
	li	a4,0
	j	.L135
.L234:
	mv	t4,t2
	mv	a0,s7
	mv	t6,t2
	mv	a6,a5
	mv	a7,a5
	mv	a4,t2
	li	a3,0
	j	.L101
.L235:
	mv	t0,t4
	j	.L138
.L85:
	li	a5,20480
	li	a4,1
	add	a5,s4,a5
	sw	a4,-780(a5)
	lw	a4,-72(s0)
	li	a3,15
	lw	a4,64(a4)
	bgtu	a4,a3,.L237
	sw	a4,-776(a5)
.L240:
	li	a5,20480
	add	a5,s4,a5
	sw	zero,-784(a5)
	sw	zero,-792(a5)
	j	.L238
.L120:
	li	a5,50
	ble	a0,a5,.L239
.L121:
	li	a5,20480
	add	a5,s4,a5
	li	a2,3
	li	a3,5
	li	a4,1
	sw	zero,-884(a5)
	sw	a2,-852(a5)
	sw	a3,-864(a5)
	sw	a4,-880(a5)
.L123:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,2
	bgtu	a4,a5,.L126
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,910
	lla	a3,.LANCHOR0+48
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a4,-72(s0)
	li	a5,20480
	li	a3,4096
	add	a5,s4,a5
	add	a3,s4,a3
	lw	a2,68(a4)
	lw	a6,-840(a5)
	lw	a4,-852(a5)
	lw	a1,564(a3)
	lw	a5,1740(a3)
	lla	a0,.LC8
	mv	a3,s9
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L126
.L236:
	mv	t0,t4
	mv	t3,s6
	mv	a0,t1
	mv	t6,t4
	mv	a5,t5
	mv	a3,t5
	mv	a1,s6
	mv	a2,t4
	li	a4,0
	j	.L133
.L217:
	bltu	a0,a5,.L81
	li	a5,1
	sw	a5,-836(s5)
	j	.L76
.L237:
	mv	a4,a3
	sw	a4,-776(a5)
	j	.L240
.L218:
	li	a5,1
	sw	a5,-836(s5)
	lw	a5,-72(s0)
	li	a4,15
	lw	a5,64(a5)
	bleu	a5,a4,.L79
	mv	a5,a4
.L79:
	sw	a5,-832(s5)
	j	.L76
.L239:
	lw	a5,-1276(s5)
	bltu	s7,a5,.L122
	li	a5,19
	bleu	s8,a5,.L121
.L122:
	li	a5,69
	bgtu	s7,a5,.L124
	li	a5,4096
	add	a5,s4,a5
	lw	a4,1740(a5)
	li	a5,3
	bgtu	a4,a5,.L124
	li	a5,20480
	add	a5,s4,a5
	lw	a4,-1348(a5)
	sw	zero,-852(a5)
	sw	a4,-884(a5)
	j	.L126
.L124:
	li	a5,20480
	add	a5,s4,a5
	li	a4,1
	sw	zero,-884(a5)
	sw	a4,-852(a5)
	sw	a4,-880(a5)
	j	.L123
.L224:
	addi	a3,a3,-1
	sw	a3,-776(a5)
	beq	a3,zero,.L90
	j	.L89
.L219:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,836
	lla	a3,.LANCHOR0+48
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	t1,-72(s0)
	li	a5,4096
	add	a5,s4,a5
	lw	a1,564(a5)
	lw	a2,64(t1)
	li	a3,20480
	add	a3,s4,a3
	remu	a2,a1,a2
	lw	a0,-796(a3)
	lw	a7,-780(a3)
	lw	a6,-800(a3)
	lw	a5,-772(a3)
	lw	a4,-836(a3)
	sw	a0,12(sp)
	lw	a0,-808(a3)
	sw	a0,8(sp)
	lw	a0,-812(a3)
	lw	a3,136(t1)
	sw	s6,0(sp)
	sw	a0,4(sp)
	lla	a0,.LC7
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L92
.L233:
	lla	s6,CDC_LOG_LEVEL_NAME
	lw	a1,8(s6)
	li	a4,985
	lla	a3,.LANCHOR0+76
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s1
	li	a2,1000
	li	a3,0
	mv	a0,s2
	call	__divdi3
	lw	a1,-84(s0)
	mv	s1,a0
	lw	a0,-80(s0)
	li	a2,1000
	li	a3,0
	call	__divdi3
	sub	a1,s1,a0
	lla	a0,.LC9
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	li	a5,4096
	add	a5,s4,a5
	lw	a4,564(a5)
	li	a5,1
	ble	a4,a5,.L70
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(a5)
	li	s2,16384
	add	s2,s4,s2
	lw	s1,1328(s2)
	lw	s5,1332(s2)
	bgtu	a5,s3,.L153
	lw	a1,8(s6)
	li	a4,994
	lla	a3,.LANCHOR0+76
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,1332(s2)
	lw	a1,1328(s2)
	lla	a0,.LC10
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
.L153:
	addi	a5,s5,31
	addi	a0,s1,31
	srli	a0,a0,5
	srli	a5,a5,5
	mul	s5,a0,a5
	j	.L152
	.size	updateBackgroudMap.part.0, .-updateBackgroudMap.part.0
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"w:%d, h:%d, left:%d, right:%d"
	.text
	.align	1
	.globl	RvvCalSpatialNoiseLevel
	.type	RvvCalSpatialNoiseLevel, @function
RvvCalSpatialNoiseLevel:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a4,.LC6
	li	s2,20480
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	add	s2,a0,s2
	sw	a4,-724(s2)
	li	s3,2
	mv	s1,a0
	bleu	a5,s3,.L249
.L242:
	li	a5,4
.L243:
	li	a4,20480
	add	s1,s1,a4
	sw	a5,-744(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L249:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,689
	lla	a3,.LANCHOR0+96
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a4,-1108(s2)
	lw	a3,-1112(s2)
	lw	a2,-1100(s2)
	lw	a1,-1104(s2)
	lla	a0,.LC11
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s2,-724(s2)
	lw	a1,.LC12
	mv	a0,s2
	call	__ltsf2
	li	a5,0
	blt	a0,zero,.L243
	lw	a1,.LC13
	mv	a0,s2
	call	__ltsf2
	li	a5,1
	blt	a0,zero,.L243
	lw	a1,.LC14
	mv	a0,s2
	call	__ltsf2
	mv	a5,s3
	blt	a0,zero,.L243
	lw	a1,.LC15
	mv	a0,s2
	call	__ltsf2
	li	a5,3
	blt	a0,zero,.L243
	j	.L242
	.size	RvvCalSpatialNoiseLevel, .-RvvCalSpatialNoiseLevel
	.align	1
	.globl	updateBackgroudMap
	.type	updateBackgroudMap, @function
updateBackgroudMap:
	li	a5,4096
	add	a5,a0,a5
	lw	a4,564(a5)
	li	a5,1
	ble	a4,a5,.L253
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	updateBackgroudMap.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L253:
	ret
	.size	updateBackgroudMap, .-updateBackgroudMap
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"Frm[%d], FrmCnt[%d], sliceType:[%d], envLv:[%d], changeFlag:[%d], staticTh: %d"
	.align	2
.LC20:
	.string	"Frm[%d], FrmCnt[%d], sliceType:[%d], init smartEnc buffer!!!"
	.align	2
.LC21:
	.string	"updateBackgroudMap Times: %d"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: \033[40;31mmQpMadSseOut.pAddrVir is NULL!\033[0m\n"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: \033[40;31mmColMv pAddrVir is NULL!\033[0m\n"
	.align	2
.LC24:
	.string	"Frm[%d], recCtuRatio:%d, frontCtuRatio:%d"
	.align	2
.LC25:
	.string	"cuTypeDecision Times: %d"
	.align	2
.LC26:
	.string	"updateCtuMapCfg Times: %d"
	.align	2
.LC27:
	.string	"Frm[%d], pBackgroundMapCur:%x, backgroundMapLast:%x"
	.text
	.align	1
	.globl	updateCurFrameCfg
	.type	updateCurFrameCfg, @function
updateCurFrameCfg:
	addi	sp,sp,-192
	li	a5,4096
	sw	s0,184(sp)
	sw	s1,180(sp)
	sw	s2,176(sp)
	sw	ra,188(sp)
	sw	s3,172(sp)
	sw	s4,168(sp)
	sw	s5,164(sp)
	sw	s6,160(sp)
	sw	s7,156(sp)
	sw	s11,140(sp)
	addi	s0,sp,192
	add	a5,a0,a5
	lw	a5,564(a5)
	li	a4,715829248
	addi	a4,a4,-1365
	mulh	a4,a5,a4
	srai	a6,a5,31
	li	a3,4096
	mv	s2,a1
	addi	a1,a3,780
	lw	a3, 736(tp)
	sw	a3, -68(s0)
	li	a3, 0
	mv	s1,a0
	lw	a0,68(s2)
	li	a2,20480
	add	a2,s1,a2
	sub	a4,a4,a6
	slli	a3,a4,1
	add	a4,a3,a4
	slli	a4,a4,1
	sub	a5,a5,a4
	add	a5,a5,a1
	slli	a5,a5,2
	add	a5,s1,a5
	li	a4,20480
	sw	a0,16(a5)
	lw	a1,-960(a2)
	mv	a2,a4
	addi	a2,a2,-936
	addi	a4,a4,-956
	add	a4,s1,a4
	add	a2,s1,a2
	li	a3,0
.L257:
	lw	a5,0(a4)
	addi	a4,a4,4
	sub	a5,a5,a1
	snez	a5,a5
	or	a3,a3,a5
	bne	a2,a4,.L257
	li	a5,20480
	add	a5,s1,a5
	sw	a3,-888(a5)
	beq	a3,zero,.L258
	lw	a5,68(s2)
	li	a4,799
	ble	a5,a4,.L375
	lw	s4,.LC16
.L259:
	li	s3,20480
	add	s3,s1,s3
	lw	a0,-896(s3)
	slli	a0,a0,4
	call	__floatunsisf
	mv	a1,s4
	call	__mulsf3
	call	__fixunssfsi
	sw	a0,-796(s3)
.L258:
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L376
.L261:
	lw	a5,60(s2)
	beq	a5,zero,.L377
.L262:
	li	a4,1
	sgtu	a5,a5,a4
	neg	a5,a5
	li	a4,8192
	andi	a5,a5,15
	add	a4,s1,a4
	li	a3,20480
	sb	a5,-1988(a4)
	add	a5,s1,a3
	lw	a5,-880(a5)
	beq	a5,zero,.L265
	sb	zero,-1988(a4)
.L265:
	call	ktime_get
	li	a5,4096
	add	a5,s1,a5
	lw	a4,564(a5)
	li	a5,1
	mv	s4,a0
	mv	s5,a1
	ble	a4,a5,.L266
	mv	a1,s2
	mv	a0,s1
	call	updateBackgroudMap.part.0
.L266:
	call	ktime_get
	lw	a4,0(s3)
	li	a5,2
	mv	s7,a0
	mv	s6,a1
	bleu	a4,a5,.L378
.L267:
	call	ktime_get
	li	a5,16384
	add	a5,s1,a5
	lw	a5,1048(a5)
	li	a6,20480
	add	s5,s1,a6
	lw	a2,12(a5)
	lw	a3,16(a5)
	sw	zero,-848(s5)
	sw	zero,-844(s5)
	lw	a5,136(s2)
	li	a4,1
	sw	a0,-160(s0)
	mv	s11,a1
	bne	a5,a4,.L270
	lw	a4,60(s2)
	bleu	a4,a5,.L270
	lw	a5,-884(s5)
	bne	a5,zero,.L269
	li	a5,8192
	add	a5,s1,a5
	sb	zero,-1988(a5)
.L270:
	call	ktime_get
	lw	a5,0(s3)
	li	s5,2
	mv	s4,a0
	mv	s2,a1
	bleu	a5,s5,.L309
	li	a5,20480
	add	a5,s1,a5
	lw	a3,-1016(a5)
	lw	a4,-1012(a5)
	sw	a3,-1012(a5)
	sw	a4,-1016(a5)
.L310:
	li	a5,20480
	add	s1,s1,a5
	lw	a4,-1020(s1)
	lw	a5,-1024(s1)
	sw	a4,-1024(s1)
	sw	a5,-1020(s1)
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L379
	lw	ra,188(sp)
	lw	s0,184(sp)
	lw	s1,180(sp)
	lw	s2,176(sp)
	lw	s3,172(sp)
	lw	s4,168(sp)
	lw	s5,164(sp)
	lw	s6,160(sp)
	lw	s7,156(sp)
	lw	s11,140(sp)
	addi	sp,sp,192
	jr	ra
.L375:
	not	a0,a5
	srai	a0,a0,31
	and	a0,a5,a0
	call	__floatsisf
	call	__extendsfdf2
	lla	a5,.LC17
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	lla	a5,.LC18
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__truncdfsf2
	mv	s4,a0
	j	.L259
.L377:
	li	s4,20480
	add	s4,s1,s4
	lw	a2,-896(s4)
	lw	a0,-992(s4)
	li	a1,0
	slli	a2,a2,4
	call	memset
	lw	a2,-896(s4)
	lw	a0,-1008(s4)
	li	a1,0
	call	memset
	lw	a2,-896(s4)
	lw	a0,-1012(s4)
	li	a1,2
	call	memset
	lw	a2,-896(s4)
	lw	a0,-1016(s4)
	li	a1,2
	call	memset
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L263
	lw	a5,60(s2)
	j	.L262
.L269:
	addi	s4,a2,31
	addi	a3,a3,31
	srli	a3,a3,5
	srli	s4,s4,5
	mul	s4,s4,a3
	sw	s10,144(sp)
	lw	a5,-1016(s5)
	lw	s10,-1008(s5)
	sw	a5,-136(s0)
	call	ktime_get
	sw	a0,-180(s0)
	sw	zero,-116(s0)
	sw	zero,-112(s0)
	sw	zero,-108(s0)
	sw	zero,-104(s0)
	sw	a1,-184(s0)
	lw	a7,-1204(s5)
	beq	s4,zero,.L316
	li	s6,4096
	add	a4,s1,s6
	sw	s9,148(sp)
	li	s9,-4161536
	sw	s8,152(sp)
	sw	a4,-140(s0)
	li	s8,1048576
	addi	a4,s9,-256
	li	s7,1090785280
	sw	a4,-144(s0)
	addi	a4,s8,32
	li	a5,269488128
	sw	a4,-148(s0)
	addi	a4,s7,-2016
	li	s6,0
	li	s7,0
	sw	a4,-152(s0)
	addi	a5,a5,16
	li	a4,0
	sw	s1,-168(s0)
	sw	s11,-172(s0)
	mv	s1,s6
	mv	s11,s7
	mv	s6,s5
	sw	a5,-156(s0)
	li	s9,0
	li	s8,0
	sw	zero,-164(s0)
	sw	zero,-132(s0)
	addi	s2,s0,-100
	sw	a7,-176(s0)
	mv	s5,a4
	mv	s7,s10
.L307:
	lbu	s10,0(s7)
	srli	t1,s10,4
	beq	t1,zero,.L272
	addi	t1,t1,-1
	andi	t1,t1,0xff
.L272:
	lw	a5,-140(s0)
	lw	a3,-468(a5)
	lw	a4,228(a3)
	beq	a4,zero,.L380
	add	a4,a4,s1
	lbu	a5,5(a4)
	lbu	a2,4(a4)
	lbu	t0,6(a4)
	lbu	a1,7(a4)
	sw	a5,-112(s0)
	lbu	a0,6(a4)
	add	s5,a2,a5
	add	s5,s5,t0
	sw	a0,-108(s0)
	lbu	a5,7(a4)
	add	s5,s5,a1
	srli	s5,s5,2
	sw	a2,-116(s0)
	andi	s5,s5,0xff
	sw	a5,-104(s0)
.L275:
	lw	a0,280(a3)
	beq	a0,zero,.L381
.L276:
	add	a0,a0,s8
	sw	zero,0(s2)
	sw	zero,4(s2)
	sw	zero,8(s2)
	sw	zero,12(s2)
	sw	zero,16(s2)
	sw	zero,20(s2)
	sw	zero,24(s2)
	sw	zero,28(s2)
	lw	a3,0(a0)
	li	a5,1073741824
	bgeu	a3,a5,.L279
	srli	a3,a3,21
	andi	a3,a3,1
.L278:
	sw	zero,0(s2)
	sw	zero,4(s2)
	li	a5,0
	li	a2,4
.L281:
	add	a4,a5,s0
	sb	zero,-100(a4)
	addi	a5,a5,1
	bne	a5,a2,.L281
	lw	a4,-152(s0)
	lw	a5,-96(s0)
	sw	a4,-92(s0)
	lw	a4,-156(s0)
	sw	a4,-88(s0)
	lw	a4,-144(s0)
	and	a5,a5,a4
	lw	a4,-148(s0)
	or	a5,a5,a4
	sw	a5,-96(s0)
	lw	a5,-136(s0)
	li	a4,1
	add	a5,a5,s11
	lbu	a5,0(a5)
	bleu	a5,a4,.L282
	li	a4,3
	beq	a5,a4,.L382
	lw	a4,-1148(s6)
	ble	a5,a4,.L383
.L286:
	lw	a2,-1180(s6)
	andi	a4,s10,15
	bgt	a4,a2,.L384
	beq	a4,zero,.L291
	bne	t1,zero,.L385
.L291:
	li	a4,2
	li	s10,8
	beq	a5,a4,.L386
.L285:
	lw	a0,-992(s6)
	li	a2,16
	mv	a1,s2
	add	a0,a0,s8
	call	memcpy
	lw	a5,-1000(s6)
	beq	a5,zero,.L305
	add	a5,a5,s11
	sb	s10,0(a5)
.L305:
	lw	a5,-996(s6)
	beq	a5,zero,.L306
	add	a5,a5,s11
	sb	s9,0(a5)
.L306:
	addi	s11,s11,1
	addi	s7,s7,1
	addi	s8,s8,16
	addi	s1,s1,24
	bne	s11,s4,.L307
	lw	a0,-164(s0)
	lw	s1,-168(s0)
	lw	s11,-172(s0)
	call	__floatunsisf
	mv	s2,a0
	lw	a0,-132(s0)
	call	__floatunsisf
	lw	s8,152(sp)
	lw	s9,148(sp)
	mv	s5,a0
.L271:
	mv	a0,s4
	call	__floatunsisf
	mv	s4,a0
	mv	a1,s4
	mv	a0,s2
	call	__divsf3
	lw	a1,.LC6
	li	s2,20480
	add	s2,s1,s2
	call	__mulsf3
	call	__fixunssfsi
	mv	a1,s4
	sw	a0,-844(s2)
	mv	a0,s5
	call	__divsf3
	lw	a1,.LC6
	call	__mulsf3
	call	__fixunssfsi
	lw	a4,0(s3)
	sw	a0,-848(s2)
	li	a5,2
	bleu	a4,a5,.L387
.L308:
	call	ktime_get
	lw	a4,0(s3)
	li	a5,2
	mv	s4,a0
	mv	s2,a1
	bleu	a4,a5,.L388
	lw	s10,144(sp)
	j	.L270
.L282:
	lw	a4,-132(s0)
	addi	a4,a4,1
	sw	a4,-132(s0)
	lw	a4,-1148(s6)
	bgt	a5,a4,.L286
.L383:
	lb	s9,-1164(s6)
	lw	a1,-1160(s6)
	lw	t1,-1144(s6)
	addi	a2,s0,-116
	li	a4,0
	li	a0,4
.L288:
	mv	a3,s9
	beq	t1,zero,.L287
	lw	a6,0(a2)
	lw	a5,-1136(s6)
	bgeu	a6,a5,.L287
	lb	a3,-1140(s6)
	li	a1,16
.L287:
	srai	a7,a3,7
	xor	a5,a3,a7
	add	a6,s2,a4
	sub	a5,a5,a7
	lbu	a7,0(a6)
	andi	a5,a5,31
	srli	a3,a3,2
	andi	a3,a3,32
	ori	a5,a5,-128
	or	a5,a5,a3
	andi	a3,a7,64
	or	a5,a5,a3
	addi	a4,a4,1
	sb	a5,0(a6)
	addi	a2,a2,4
	bne	a4,a0,.L288
	andi	a1,a1,0xff
	sb	a1,-85(s0)
	sb	a1,-88(s0)
	sb	a1,-86(s0)
	sb	a1,-87(s0)
	lbu	a5,0(s7)
	li	s10,3
	andi	a5,a5,15
	ori	a5,a5,-96
	sb	a5,0(s7)
	j	.L285
.L279:
	mv	a1,a0
	mv	a2,s2
	addi	t2,s0,-68
	li	t0,0
.L280:
	lw	a4,0(a1)
	addi	a2,a2,8
	addi	a1,a1,4
	slli	a3,a4,21
	srai	a5,a3,21
	srai	a3,a3,31
	xor	a5,a3,a5
	sub	a5,a5,a3
	slli	a5,a5,16
	srli	a5,a5,16
	sw	a5,-8(a2)
	srli	a4,a4,21
	andi	a3,a4,1
	lw	a4,-4(a1)
	or	t0,t0,a3
	slli	a4,a4,11
	srai	a5,a4,22
	srai	a4,a4,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	slli	a5,a5,16
	srli	a5,a5,16
	sw	a5,-4(a2)
	bne	t2,a2,.L280
	lw	a3,12(a0)
	li	a5,-1073741824
	and	a3,a3,a5
	add	a3,a3,a5
	seqz	a3,a3
	and	a3,t0,a3
	j	.L278
.L381:
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L389
	li	a3,0
	j	.L278
.L382:
	lw	a5,-132(s0)
	li	a2,4
	addi	a5,a5,1
	sw	a5,-132(s0)
	li	a5,0
.L284:
	add	a3,s2,a5
	lbu	a4,0(a3)
	addi	a5,a5,1
	andi	a4,a4,64
	sb	a4,0(a3)
	bne	a5,a2,.L284
	li	s10,6
	li	s9,0
	j	.L285
.L380:
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L390
	lw	a0,280(a3)
	li	a3,0
	bne	a0,zero,.L276
	j	.L278
.L384:
	lw	a5,-1200(s6)
	li	a4,0
	li	a1,4
	slli	s9,a5,24
	srai	s9,s9,24
	srai	a2,s9,7
	xor	a3,s9,a2
	sub	a3,a3,a2
	srli	a5,a5,2
	andi	a3,a3,31
	andi	a5,a5,32
	ori	a3,a3,-128
	or	a3,a3,a5
.L290:
	add	a2,s2,a4
	lbu	a5,0(a2)
	addi	a4,a4,1
	andi	a5,a5,64
	or	a5,a3,a5
	sb	a5,0(a2)
	bne	a4,a1,.L290
	lw	a5,-1188(s6)
	lbu	a3,-96(s0)
	lbu	a4,-1192(s6)
	andi	a5,a5,63
	andi	a3,a3,-128
	ori	a5,a5,64
	or	a5,a5,a3
	lw	a3,-164(s0)
	sb	a5,-96(s0)
	sb	a4,-85(s0)
	addi	a3,a3,1
	sw	a3,-164(s0)
	sb	a4,-88(s0)
	sb	a4,-86(s0)
	li	s10,0
	j	.L285
.L386:
	lw	a4,-168(s0)
	li	a5,20480
	lw	a1,-116(s0)
	add	a5,a4,a5
	lw	a4,-1220(a5)
	lw	a5,-176(s0)
	li	a0,1
	slli	s9,a4,24
	andi	a5,a5,255
	srai	s9,s9,24
	bleu	a1,a5,.L292
	lw	a1,-112(s0)
	bgeu	a5,a1,.L292
	lw	a1,-108(s0)
	bgeu	a5,a1,.L292
	lw	a1,-104(s0)
	sltu	a5,a5,a1
	xor	a0,a5,a0
.L292:
	lw	a1,-168(s0)
	li	a5,20480
	add	a5,a1,a5
	lw	t1,-1344(a5)
	li	a1,3
	beq	t1,a1,.L391
.L293:
	beq	a3,zero,.L297
.L311:
	li	a5,99
	bgtu	s5,a5,.L297
	lw	a3,-168(s0)
	li	a5,20480
	add	a5,a3,a5
	lw	a5,-1132(a5)
	beq	a5,zero,.L297
.L296:
	li	a4,2
	beq	a5,a4,.L392
	lw	a4,-168(s0)
	li	a5,20480
	li	a2,4
	add	a5,a4,a5
	lw	a3,-1128(a5)
	li	a4,0
.L299:
	add	a1,s2,a4
	lbu	a5,0(a1)
	addi	a4,a4,1
	andi	a5,a5,64
	ori	a5,a5,-94
	sb	a5,0(a1)
	bne	a4,a2,.L299
	lbu	a5,-96(s0)
	andi	a4,a3,0xff
	sb	a4,-85(s0)
	andi	a5,a5,-128
	ori	a5,a5,98
	sb	a4,-88(s0)
	sb	a4,-86(s0)
	sb	a5,-96(s0)
	li	s10,7
	j	.L285
.L391:
	lw	a1,-836(a5)
	bne	a1,zero,.L293
	lw	a1,-888(a5)
	bne	a1,zero,.L294
	beq	a3,zero,.L295
	li	a3,99
	bgtu	s5,a3,.L295
	lw	a5,-1132(a5)
	bne	a5,zero,.L296
.L295:
	srai	a5,s9,7
	xor	a3,s9,a5
	sub	a3,a3,a5
	andi	a3,a3,31
	srli	a5,a4,2
	andi	a5,a5,32
	ori	a3,a3,-128
	or	a3,a3,a5
	li	a4,0
	li	a1,4
.L303:
	add	a2,s2,a4
	lbu	a5,0(a2)
	addi	a4,a4,1
	andi	a5,a5,64
	or	a5,a3,a5
	sb	a5,0(a2)
	bne	a4,a1,.L303
	lw	a5,-168(s0)
	li	a3,20480
	li	a2,2097152
	add	a3,a5,a3
	lw	a5,-1212(a3)
	lw	a4,-1208(a3)
	addi	a2,a2,64
	andi	a5,a5,63
	andi	a4,a4,63
	or	a4,a4,a2
	slli	a5,a5,15
	lw	a2,-96(s0)
	or	a5,a5,a4
	li	a4,-4161536
	lbu	a3,-1216(a3)
	addi	a4,a4,-128
	and	a4,a2,a4
	or	a5,a5,a4
	sb	a3,-85(s0)
	sb	a3,-88(s0)
	sb	a3,-86(s0)
	sb	a3,-87(s0)
	sw	a5,-96(s0)
	li	s10,4
	j	.L285
.L297:
	lw	a3,-168(s0)
	li	a5,20480
	add	a5,a3,a5
	lw	a5,-888(a5)
	beq	a5,zero,.L300
.L374:
	li	a4,0
	li	a2,4
.L301:
	add	a3,s2,a4
	lbu	a5,0(a3)
	addi	a4,a4,1
	andi	a5,a5,64
	ori	a5,a5,-128
	sb	a5,0(a3)
	bne	a4,a2,.L301
	li	a5,48
	sb	a5,-87(s0)
	li	s10,4
	j	.L285
.L385:
	lb	s9,-1184(s6)
	lw	a2,-168(s0)
	addi	a3,s0,-116
	mv	a0,s9
	mv	a1,s2
	call	setISPRecBackgroundCtuCfg.isra.0
	lw	a5,-164(s0)
	li	s10,1
	addi	a5,a5,1
	sw	a5,-164(s0)
	j	.L285
.L300:
	beq	a0,zero,.L295
	li	s10,0
	li	a3,4
.L302:
	add	a4,s2,s10
	lbu	a5,0(a4)
	addi	s10,s10,1
	andi	a5,a5,64
	ori	a5,a5,-128
	sb	a5,0(a4)
	bne	s10,a3,.L302
	lw	a5,-168(s0)
	li	a4,20480
	li	a3,-2064384
	add	a4,a5,a4
	lw	a5,-1212(a4)
	lw	a2,-1208(a4)
	lw	a4,-96(s0)
	andi	a5,a5,63
	slli	a5,a5,15
	andi	a2,a2,63
	addi	a3,a3,-64
	or	a5,a5,a2
	and	a4,a4,a3
	or	a5,a5,a4
	sw	a5,-96(s0)
	j	.L285
.L316:
	mv	s5,zero
	mv	s2,s5
	j	.L271
.L294:
	bne	a3,zero,.L311
	j	.L374
.L392:
	lw	a1,-168(s0)
	lbu	a5,0(s7)
	li	a4,20480
	add	a4,a1,a4
	lb	s9,-1184(a4)
	andi	a5,a5,-16
	or	a5,a5,a2
	andi	a4,a2,0xff
	mv	a0,s9
	mv	a2,a1
	sb	a5,0(s7)
	addi	a3,s0,-116
	mv	a1,s2
	call	setISPRecBackgroundCtuCfg.isra.0
	li	s10,7
	j	.L285
.L379:
	sw	s8,152(sp)
	sw	s9,148(sp)
	sw	s10,144(sp)
	call	__stack_chk_fail
.L378:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1677
	lla	a3,.LANCHOR0+120
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a0,s7
	mv	a1,s6
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	a5,a0
	li	a2,1000
	li	a3,0
	mv	a1,s5
	mv	a0,s4
	mv	s4,a5
	call	__divdi3
	sub	a1,s4,a0
	lla	a0,.LC21
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L267
.L263:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1660
	lla	a3,.LANCHOR0+120
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a5,4096
	add	a5,s1,a5
	lw	a1,564(a5)
	lw	a3,136(s2)
	lw	a2,60(s2)
	lla	a0,.LC20
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	a5,60(s2)
	j	.L262
.L376:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1647
	lla	a3,.LANCHOR0+120
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a5,20480
	li	a4,4096
	add	a5,s1,a5
	add	a4,s1,a4
	lw	a6,-796(a5)
	lw	a1,564(a4)
	lw	a5,-888(a5)
	lw	a4,68(s2)
	lw	a3,136(s2)
	lw	a2,60(s2)
	lla	a0,.LC19
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L261
.L309:
	lla	s6,CDC_LOG_LEVEL_NAME
	lw	a1,8(s6)
	li	a4,1681
	lla	a3,.LANCHOR0+120
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s2
	li	a2,1000
	li	a3,0
	mv	a0,s4
	call	__divdi3
	mv	s2,a0
	lw	a0,-160(s0)
	li	a3,0
	li	a2,1000
	mv	a1,s11
	call	__divdi3
	sub	a1,s2,a0
	lla	a0,.LC26
	call	PRINTK_FLOAT
	lla	a0,.LC3
	li	s2,20480
	call	_printk
	add	s2,s1,s2
	lw	a3,-1016(s2)
	lw	a4,-1012(s2)
	lw	a5,0(s3)
	sw	a3,-1012(s2)
	sw	a4,-1016(s2)
	bgtu	a5,s5,.L310
	lw	a1,8(s6)
	li	a4,1329
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a5,4096
	add	a5,s1,a5
	lw	a1,564(a5)
	lw	a3,-1012(s2)
	lw	a2,-1016(s2)
	lla	a0,.LC27
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L310
.L390:
	sw	t1,-188(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lla	a3,.LANCHOR0+140
	li	a4,138
	lla	a2,.LC0
	lla	a0,.LC22
	call	_printk
	lw	a5,-140(s0)
	lw	t1,-188(s0)
	lw	a3,-468(a5)
	j	.L275
.L388:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1460
	lla	a3,.LANCHOR0+176
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s2
	li	a2,1000
	li	a3,0
	mv	a0,s4
	call	__divdi3
	lw	a1,-184(s0)
	mv	s2,a0
	lw	a0,-180(s0)
	li	a2,1000
	li	a3,0
	call	__divdi3
	sub	a1,s2,a0
	lla	a0,.LC25
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s10,144(sp)
	j	.L270
.L387:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1455
	lla	a3,.LANCHOR0+176
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a5,4096
	add	a5,s1,a5
	lw	a1,564(a5)
	lw	a3,-848(s2)
	lw	a2,-844(s2)
	lla	a0,.LC24
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L308
.L389:
	sw	t1,-188(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lla	a3,.LANCHOR0+160
	li	a4,1065
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	lw	t1,-188(s0)
	li	a3,0
	j	.L278
	.size	updateCurFrameCfg, .-updateCurFrameCfg
	.align	1
	.globl	initSmartEncParam
	.type	initSmartEncParam, @function
initSmartEncParam:
	addi	sp,sp,-16
	li	a5,20480
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a0,a0,a5
	lw	a5,-1348(a0)
	sw	zero,-844(a0)
	sw	zero,-848(a0)
	sb	zero,-1116(a0)
	sw	a5,-884(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	initSmartEncParam, .-initSmartEncParam
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC6:
	.word	1120403456
	.align	2
.LC12:
	.word	1092616192
	.align	2
.LC13:
	.word	1101004800
	.align	2
.LC14:
	.word	1108082688
	.align	2
.LC15:
	.word	1112014848
	.align	2
.LC16:
	.word	1064849900
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC17:
	.word	1979120930
	.word	-1086219040
	.align	3
.LC18:
	.word	1717986918
	.word	1073112678
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 21
__FUNCTION__.9:
	.string	"h265CopySubPicFromHw"
	.zero	3
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 22
__FUNCTION__.8:
	.string	"h265GenerateSubOrgPic"
	.zero	2
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 28
__FUNCTION__.5:
	.string	"generateBackgroudMapFromPic"
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 19
__FUNCTION__.6:
	.string	"updateBackgroudMap"
	.zero	1
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 24
__FUNCTION__.7:
	.string	"RvvCalSpatialNoiseLevel"
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 18
__FUNCTION__.4:
	.string	"updateCurFrameCfg"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 17
__FUNCTION__.2:
	.string	"getLastFrmCtuMad"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 14
__FUNCTION__.1:
	.string	"calCtuIsIntra"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 16
__FUNCTION__.3:
	.string	"updateCtuMapCfg"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 18
__FUNCTION__.0:
	.string	"swapBackgroundMap"
	.globl	__fixunssfsi
	.globl	__truncdfsf2
	.globl	__adddf3
	.globl	__muldf3
	.globl	__extendsfdf2
	.globl	__ltsf2
	.globl	__divdi3
	.globl	__fixsfsi
	.globl	__mulsf3
	.globl	__floatunsisf
	.globl	__divsf3
	.globl	__floatsisf
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
