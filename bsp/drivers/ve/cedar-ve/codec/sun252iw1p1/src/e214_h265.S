	.option nopic
	.text
	.align	1
	.type	h265Callback_checkBitstreamBufIsFull, @function
h265Callback_checkBitstreamBufIsFull:
	addi	sp,sp,-16
	li	a5,20480
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a0,a0,a5
	lw	a5,-1936(a0)
	lw	a0,-1932(a0)
	lw	a5,0(a5)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	h265Callback_checkBitstreamBufIsFull, .-h265Callback_checkBitstreamBufIsFull
	.align	1
	.globl	E214_H265GetVcs
	.type	E214_H265GetVcs, @function
E214_H265GetVcs:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a5,4096
	add	a0,a0,a5
	lw	a0,-1512(a0)
	addi	sp,sp,16
	jr	ra
	.size	E214_H265GetVcs, .-E214_H265GetVcs
	.align	1
	.globl	E214_H265Destroy
	.type	E214_H265Destroy, @function
E214_H265Destroy:
	addi	sp,sp,-32
	li	a5,16384
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	addi	s0,sp,32
	add	a5,a0,a5
	lw	a5,1048(a5)
	li	s3,4096
	addi	s3,s3,-1536
	mv	s1,a0
	lw	s4,32(a5)
	lw	s5,36(a5)
	lw	s6,40(a5)
	add	s3,a0,s3
	call	CommonReleaseMotionSearch
	li	a0,12288
	addi	a0,a0,-688
	add	a0,s1,a0
	li	a1,1
	call	CommonReleaseRegionLinkResult
	li	a0,8192
	addi	a0,a0,-1248
	add	a0,s1,a0
	li	s2,4096
	call	CommonReleaseRegionLinkMtbTable
	add	s2,s1,s2
	lw	a0,-1512(s2)
	beq	a0,zero,.L7
	call	vcsDestroy
.L7:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-2012(s2)
	beq	a0,zero,.L8
	call	IspDestroy
	sw	zero,-2012(s2)
.L8:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1024(s2)
	beq	a0,zero,.L9
	call	kfree
	sw	zero,-1024(s2)
.L9:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1020(s2)
	beq	a0,zero,.L10
	call	kfree
	sw	zero,-1020(s2)
.L10:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1004(s2)
	beq	a0,zero,.L11
	call	kfree
	sw	zero,-1004(s2)
.L11:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1016(s2)
	beq	a0,zero,.L12
	call	kfree
	sw	zero,-1016(s2)
.L12:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1008(s2)
	beq	a0,zero,.L13
	call	kfree
	sw	zero,-1008(s2)
.L13:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1012(s2)
	beq	a0,zero,.L14
	call	kfree
	sw	zero,-1012(s2)
.L14:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1000(s2)
	beq	a0,zero,.L15
	call	kfree
	sw	zero,-1000(s2)
.L15:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-996(s2)
	beq	a0,zero,.L16
	call	kfree
	sw	zero,-996(s2)
.L16:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-992(s2)
	beq	a0,zero,.L17
	call	kfree
	sw	zero,-992(s2)
.L17:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-732(s2)
	beq	a0,zero,.L18
	call	kfree
	sw	zero,-732(s2)
.L18:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-740(s2)
	beq	a0,zero,.L19
	call	kfree
	sw	zero,-740(s2)
.L19:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-736(s2)
	beq	a0,zero,.L20
	call	kfree
	sw	zero,-736(s2)
.L20:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1056(s2)
	beq	a0,zero,.L21
	li	a1,0
	call	filp_close
	sw	zero,-1056(s2)
.L21:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1048(s2)
	beq	a0,zero,.L22
	li	a1,0
	call	filp_close
	sw	zero,-1048(s2)
.L22:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1044(s2)
	beq	a0,zero,.L23
	li	a1,0
	call	filp_close
	sw	zero,-1044(s2)
.L23:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1060(s2)
	beq	a0,zero,.L24
	li	a1,0
	call	filp_close
	sw	zero,-1060(s2)
.L24:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1052(s2)
	beq	a0,zero,.L25
	li	a1,0
	call	filp_close
	sw	zero,-1052(s2)
.L25:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1040(s2)
	beq	a0,zero,.L26
	li	a1,0
	call	filp_close
	sw	zero,-1040(s2)
.L26:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1036(s2)
	beq	a0,zero,.L27
	li	a1,0
	call	filp_close
	sw	zero,-1036(s2)
.L27:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1032(s2)
	beq	a0,zero,.L28
	li	a1,0
	call	filp_close
	sw	zero,-1032(s2)
.L28:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1028(s2)
	beq	a0,zero,.L29
	li	a1,0
	call	filp_close
	sw	zero,-1028(s2)
.L29:
	li	s2,4096
	addi	s2,s2,-464
	li	a5,16384
	add	a5,s1,a5
	add	s2,s1,s2
	sw	zero,440(a5)
	sw	zero,444(a5)
	mv	a1,s2
	addi	a0,s1,1308
	call	PfreeDdrBuf
	mv	a0,s1
	call	HwStaticBuf_destroy
	mv	a0,s3
	li	s3,16384
	mv	a3,s6
	mv	a2,s5
	mv	a1,s4
	addi	s3,s3,1096
	call	vcuUtil_ReleaseFrameRegBuf
	add	s3,s1,s3
	addi	a0,s3,20
	mv	a1,s2
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s3,72
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s3,124
	call	PfreeOneIonBuf
	beq	s1,zero,.L6
	mv	a0,s1
	call	kfree
.L6:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	addi	sp,sp,32
	jr	ra
	.size	E214_H265Destroy, .-E214_H265Destroy
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC1:
	.string	"cdc"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC filed, size = %d\033[0m\n"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: \033[40;31mp_enc->isp is NULL\033[0m\n"
	.text
	.align	1
	.globl	E214_H265Create
	.type	E214_H265Create, @function
E214_H265Create:
	addi	sp,sp,-16
	li	a1,4096
	li	a0,20480
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	addi	a1,a1,-576
	addi	a0,a0,1000
	call	kmalloc_large
	li	s2,20480
	mv	s1,a0
	beq	a0,zero,.L109
	li	a2,20480
	addi	a2,a2,1000
	li	a1,0
	call	memset
	call	IspCreate
	add	s2,s1,s2
	sw	a0,-2012(s2)
	beq	a0,zero,.L110
.L107:
	li	a5,20480
	li	a0,16384
	add	a5,s1,a5
	li	a4,-1
	addi	a0,a0,608
	sw	a4,-716(a5)
	add	a0,s1,a0
	call	kernel_mutex_init
.L104:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L110:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L107
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-889
	lla	a3,.LANCHOR0
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	j	.L107
.L109:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L104
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a5,s2,1000
	addi	a4,a4,-895
	lla	a3,.LANCHOR0
	lla	a2,.LC1
	lla	a0,.LC2
	call	_printk
	j	.L104
	.size	E214_H265Create, .-E214_H265Create
	.section	.rodata.str1.4
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: \033[40;31mAlterFrame Function only allowed to be enabled after initialization!\033[0m\n"
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mAlterFrame Malloc Buffer Err\033[0m\n"
	.text
	.align	1
	.type	h265InitAlterFrameRate, @function
h265InitAlterFrameRate:
	addi	sp,sp,-48
	sw	s4,24(sp)
	li	s4,16384
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	add	s4,a0,s4
	lw	a5,1048(s4)
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	beq	a5,zero,.L135
	sw	s2,32(sp)
	li	s2,20480
	sw	s1,36(sp)
	add	s2,a0,s2
	lw	a4,-1632(s2)
	mv	s1,a0
	beq	a4,zero,.L136
	lw	s1,36(sp)
	lw	s2,32(sp)
.L111:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L137
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
.L136:
	sw	s5,20(sp)
	sw	s3,28(sp)
	lw	s3,16(a5)
	lw	a5,12(a5)
	li	a1,4096
	addi	s3,s3,31
	addi	a5,a5,31
	srli	a5,a5,5
	srli	s3,s3,5
	mul	s3,s3,a5
	addi	a1,a1,-576
	slli	s5,s3,2
	mv	a0,s5
	call	__kmalloc
	sw	a0,-1632(s2)
	beq	a0,zero,.L138
	mv	a2,s5
	li	a1,0
	call	memset
	li	a5,8192
	add	a5,s1,a5
	li	a4,1
	sb	a4,-1988(a5)
	lw	s4,1020(s4)
	sw	zero,-40(s0)
	addi	s4,s4,3
	srli	s4,s4,2
	beq	s3,zero,.L134
	li	a1,20480
	addi	a1,a1,-1356
	li	t0,20480
	add	a1,s1,a1
	addi	t0,t0,-1612
	li	t6,0
	addi	a0,s0,-40
	li	t2,4
.L121:
	remu	a7,t6,s4
	lla	a6,b16XCoorMap
	lla	t4,b16YCoorMap
	li	t1,0
	divu	t5,t6,s4
	slli	a7,a7,5
	slli	t5,t5,5
.L116:
	add	a5,s1,t0
	add	a2,a0,t1
	j	.L119
.L140:
	lw	t3,24(a5)
	add	a3,a3,t3
	bgeu	a4,a3,.L118
	lbu	a4,0(t4)
	lw	a3,20(a5)
	add	a4,a4,t5
	bltu	a4,a3,.L118
	lw	t3,28(a5)
	add	a3,a3,t3
	bgeu	a4,a3,.L118
	add	a3,a0,t1
	lbu	a4,0(a3)
	andi	a4,a4,63
	sb	a4,0(a3)
.L117:
	addi	a5,a5,32
	beq	a5,a1,.L139
.L119:
	lw	a4,0(a5)
	beq	a4,zero,.L117
	lbu	a4,0(a6)
	lw	a3,16(a5)
	add	a4,a4,a7
	bgeu	a4,a3,.L140
.L118:
	lbu	a4,0(a2)
	addi	a5,a5,32
	ori	a4,a4,-64
	sb	a4,0(a2)
	bne	a5,a1,.L119
.L139:
	addi	t1,t1,1
	addi	a6,a6,1
	addi	t4,t4,1
	bne	t1,t2,.L116
	lw	a5,-1632(s2)
	lbu	a6,-40(s0)
	lbu	a2,-39(s0)
	lbu	a3,-38(s0)
	lbu	a4,-37(s0)
	slli	a7,t6,2
	add	a5,a5,a7
	addi	t6,t6,1
	sb	a6,0(a5)
	sb	a2,1(a5)
	sb	a3,2(a5)
	sb	a4,3(a5)
	bne	s3,t6,.L121
.L134:
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s5,20(sp)
	j	.L111
.L135:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L111
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,398
	lla	a3,.LANCHOR0+16
	lla	a2,.LC1
	lla	a0,.LC4
	call	_printk
	j	.L111
.L138:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L134
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,407
	lla	a3,.LANCHOR0+16
	lla	a2,.LC1
	lla	a0,.LC5
	call	_printk
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s5,20(sp)
	j	.L111
.L137:
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s5,20(sp)
	call	__stack_chk_fail
	.size	h265InitAlterFrameRate, .-h265InitAlterFrameRate
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC7:
	.string	"h265 SmartEnc start!!! subOrgPicHeight: %d, subOrgPicWidth:%d, ctuMum:%d"
	.align	2
.LC8:
	.string	"\n"
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: \033[40;31msubOrgPic MALLOC filed, size = %d\033[0m\n"
	.align	2
.LC10:
	.string	"malloc: subOrgPic[%d] : %x"
	.align	2
.LC11:
	.string	"SmeThumbYBuf"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: \033[40;31mSmeThumbYBuf palloc failed!\n\033[0m\n"
	.align	2
.LC13:
	.string	"SmeThumbCBuf"
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: \033[40;31mSmeThumbCBuf palloc failed!\n\033[0m\n"
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: \033[40;31morgPicBuf MALLOC filed, size = %d\033[0m\n"
	.text
	.align	1
	.type	h265SmartFuncInit, @function
h265SmartFuncInit:
	addi	sp,sp,-48
	sw	s1,36(sp)
	li	s1,20480
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	add	s1,a0,s1
	lw	a5,-1348(s1)
	beq	a5,zero,.L141
	lw	a5,-1016(s1)
	beq	a5,zero,.L185
.L141:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
.L185:
	sw	s6,16(sp)
	li	s6,16384
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s7,12(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s8,8(sp)
	sw	s9,4(sp)
	sw	s10,0(sp)
	add	s6,a0,s6
	lw	s4,1048(s6)
	li	a1,4096
	mv	s2,a0
	lw	s5,12(s4)
	lw	a5,16(s4)
	addi	a1,a1,-576
	addi	s5,s5,31
	addi	a5,a5,31
	andi	a5,a5,-32
	srli	s5,s5,5
	mul	s5,s5,a5
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	srli	s5,s5,5
	slli	s7,s5,4
	mv	a0,s7
	sw	s5,-896(s1)
	call	__kmalloc
	sw	a0,-992(s1)
	lw	a0,688(s6)
	li	a5,1
	lw	a4,0(s3)
	add	a0,a0,s7
	sw	a0,688(s6)
	lw	s7,16(s4)
	lw	s4,12(s4)
	sb	a5,-1752(s1)
	addi	s7,s7,31
	addi	s4,s4,31
	sb	zero,452(s6)
	li	a5,2
	srli	s7,s7,5
	srli	s4,s4,5
	bleu	a4,a5,.L186
.L145:
	li	s1,20480
	addi	s1,s1,-1024
	li	s5,20480
	li	s10,4096
	li	s6,16384
	add	s1,s2,s1
	add	s5,s2,s5
	addi	s10,s10,-576
	add	s6,s2,s6
	li	s8,0
	li	s9,2
.L148:
	lw	a0,-900(s5)
	mv	a1,s10
	call	__kmalloc
	sw	a0,0(s1)
	lw	a4,0(s3)
	beq	a0,zero,.L187
	lw	a2,-900(s5)
	lw	a5,688(s6)
	add	a5,a5,a2
	sw	a5,688(s6)
	bleu	a4,s9,.L188
.L147:
	sw	a2,36(s1)
	li	a1,0
	call	memset
	addi	a5,s8,1
	addi	s1,s1,4
	li	s8,1
	bne	a5,s9,.L148
	mul	s4,s7,s4
	li	a1,4096
	addi	a1,a1,-576
	li	s5,20480
	add	s5,s2,s5
	mv	a0,s4
	call	__kmalloc
	sw	a0,-1016(s5)
	mv	a4,a0
	beq	a0,zero,.L189
	li	a5,16384
	add	a5,s2,a5
	lw	a3,688(a5)
	add	a3,a3,s4
	sw	a3,688(a5)
	beq	s4,zero,.L150
	li	s1,0
	li	a5,2
	j	.L152
.L190:
	mv	s1,a4
	lw	a4,-1016(s5)
.L152:
	add	a4,a4,s1
	sb	a5,0(a4)
	addi	a4,s1,1
	bne	s4,a4,.L190
	li	s5,20480
	add	s5,s2,s5
	li	a1,4096
	sw	s4,-976(s5)
	addi	a1,a1,-576
	mv	a0,s4
	call	__kmalloc
	sw	a0,-1012(s5)
	mv	a4,a0
	beq	a0,zero,.L168
	li	a5,16384
	add	a5,s2,a5
	lw	a1,688(a5)
	li	a3,0
	li	a2,2
	add	a1,a1,s4
	sw	a1,688(a5)
	j	.L155
.L191:
	lw	a4,-1012(s5)
	mv	a3,a5
.L155:
	add	a4,a4,a3
	sb	a2,0(a4)
	addi	a5,a3,1
	bne	s1,a3,.L191
.L154:
	li	s1,20480
	add	s1,s2,s1
	li	a1,4096
	sw	s4,-972(s1)
	addi	a1,a1,-576
	mv	a0,s4
	call	__kmalloc
	sw	a0,-1008(s1)
	li	s6,4096
	beq	a0,zero,.L192
	li	s5,16384
	add	s5,s2,s5
	lw	a5,688(s5)
	mv	a2,s4
	li	a1,0
	add	a5,a5,s4
	sw	a5,688(s5)
	call	memset
	add	a5,s2,s6
	sw	s4,-968(s1)
	lbu	a4,558(a5)
	beq	a4,zero,.L158
	lw	a5,-2040(a5)
	beq	a5,zero,.L193
.L160:
	li	s1,4096
	add	s1,s2,s1
	lw	a5,-1988(s1)
	beq	a5,zero,.L194
.L158:
	li	s1,20480
	add	s1,s2,s1
	lbu	a5,-1116(s1)
	beq	a5,zero,.L184
	lw	s4,-1104(s1)
	lw	a5,-1100(s1)
	li	a1,4096
	addi	a1,a1,-576
	mul	s4,s4,a5
	mv	a0,s4
	call	__kmalloc
	sw	a0,-732(s1)
	beq	a0,zero,.L195
	mv	a2,s4
	li	a1,0
	call	memset
	li	a5,16384
	add	s2,s2,a5
	lw	a5,688(s2)
	li	a1,4096
	mv	a0,s4
	add	a5,a5,s4
	sw	a5,688(s2)
	addi	a1,a1,-576
	call	__kmalloc
	sw	a0,-740(s1)
	beq	a0,zero,.L196
	lw	a5,688(s2)
	li	a1,4096
	addi	a1,a1,-576
	add	a5,a5,s4
	sw	a5,688(s2)
	mv	a0,s4
	call	__kmalloc
	sw	a0,-736(s1)
	beq	a0,zero,.L197
	lw	a5,688(s2)
	add	a5,a5,s4
	sw	a5,688(s2)
.L184:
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
	lw	s10,0(sp)
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
.L194:
	li	a1,4096
	lw	a2,-2004(s1)
	addi	a1,a1,-464
	addi	a0,s2,1308
	add	a1,s2,a1
	addi	a0,a0,780
	lla	a7,.LC13
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	beq	a0,zero,.L164
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L158
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,139
	lla	a3,.LANCHOR0+40
	lla	a2,.LC1
	lla	a0,.LC14
	call	_printk
	j	.L158
.L150:
	li	a1,4096
	sw	zero,-976(s5)
	addi	a1,a1,-576
	li	a0,0
	call	__kmalloc
	sw	a0,-1012(s5)
	bne	a0,zero,.L154
.L168:
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L184
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,106
	mv	a5,s4
	lla	a3,.LANCHOR0+40
	lla	a2,.LC1
	lla	a0,.LC2
	call	_printk
	j	.L184
.L193:
	li	a1,4096
	lw	a2,2040(s2)
	addi	a1,a1,-464
	add	a1,s2,a1
	lla	a7,.LC11
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	addi	a0,s2,2036
	call	PallocOneIonBuf
	beq	a0,zero,.L161
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L160
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,130
	lla	a3,.LANCHOR0+40
	lla	a2,.LC1
	lla	a0,.LC12
	call	_printk
	j	.L160
.L164:
	li	a5,16384
	add	a5,s2,a5
	lw	a3,-2000(s1)
	lw	a4,716(a5)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L158
.L161:
	lw	a5,716(s5)
	lw	a4,2044(s2)
	add	a5,a5,a4
	sw	a5,716(s5)
	j	.L160
.L187:
	li	a5,6
	bgtu	a4,a5,.L184
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,-900(s5)
	li	a4,84
	lla	a3,.LANCHOR0+40
	lla	a2,.LC1
	lla	a0,.LC9
	call	_printk
	j	.L184
.L192:
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L184
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,118
	mv	a5,s4
	lla	a3,.LANCHOR0+40
	lla	a2,.LC1
	lla	a0,.LC2
	call	_printk
	j	.L184
.L197:
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L184
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,165
	mv	a5,s4
	lla	a3,.LANCHOR0+40
	lla	a2,.LC1
	lla	a0,.LC15
	call	_printk
	j	.L184
.L195:
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L184
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,150
	mv	a5,s4
	lla	a3,.LANCHOR0+40
	lla	a2,.LC1
	lla	a0,.LC15
	call	_printk
	j	.L184
.L196:
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L184
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,158
	mv	a5,s4
	lla	a3,.LANCHOR0+40
	lla	a2,.LC1
	lla	a0,.LC15
	call	_printk
	j	.L184
.L189:
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L184
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,95
	mv	a5,s4
	lla	a3,.LANCHOR0+40
	lla	a2,.LC1
	lla	a0,.LC2
	call	_printk
	j	.L184
.L188:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,88
	lla	a3,.LANCHOR0+40
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a2,0(s1)
	mv	a1,s8
	lla	a0,.LC10
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a2,-900(s5)
	lw	a0,0(s1)
	j	.L147
.L186:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,79
	lla	a3,.LANCHOR0+40
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a2,-920(s1)
	lw	a1,-916(s1)
	mv	a3,s5
	lla	a0,.LC7
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L145
	.size	h265SmartFuncInit, .-h265SmartFuncInit
	.section	.rodata.str1.4
	.align	2
.LC16:
	.string	"src_fr:%d, dst_fr:%d, frame_num:%d, frameRateRatio:%d\n"
	.text
	.align	1
	.type	h265UpdateAlterFrameRate, @function
h265UpdateAlterFrameRate:
	addi	sp,sp,-48
	li	a5,16384
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	add	a5,a0,a5
	lw	a5,1048(a5)
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	beq	a5,zero,.L238
	sw	s2,32(sp)
	li	s2,20480
	sw	s1,36(sp)
	sw	s4,24(sp)
	add	s2,a0,s2
	lbu	a5,-1624(s2)
	mv	s1,a0
	mv	s4,a1
	bne	a5,zero,.L239
.L203:
	bne	s4,zero,.L240
.L236:
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s4,24(sp)
.L198:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L241
	lw	ra,44(sp)
	lw	s0,40(sp)
	addi	sp,sp,48
	jr	ra
.L239:
	sw	s3,28(sp)
	sw	s5,20(sp)
	lw	s5,-1620(s2)
	lw	a3,-1616(s2)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	div	s5,s5,a3
	mv	s3,a2
	bleu	a4,a5,.L242
.L204:
	beq	s5,zero,.L235
	li	a5,4096
	add	a5,s1,a5
	lw	a5,564(a5)
	li	a4,20480
	add	a4,s1,a4
	remu	a5,a5,s5
	beq	a5,zero,.L206
	lw	a5,60(s3)
	beq	a5,zero,.L206
	li	a3,1
	li	a5,8192
	sb	a3,-1633(a4)
	add	a5,s1,a5
	sb	a3,-1988(a5)
	lw	s3,28(sp)
	lw	s5,20(sp)
	beq	s4,zero,.L236
.L240:
	li	s4,16384
	sw	s3,28(sp)
	add	s4,s1,s4
	lw	a5,1048(s4)
	li	s3,20480
	add	s3,s1,s3
	lw	s2,12(a5)
	lw	a5,16(a5)
	lw	a0,-1632(s3)
	addi	s2,s2,31
	addi	a5,a5,31
	srli	a5,a5,5
	srli	s2,s2,5
	mul	s2,s2,a5
	li	a1,0
	slli	a2,s2,2
	call	memset
	li	a5,8192
	add	a5,s1,a5
	li	a4,1
	sb	a4,-1988(a5)
	lw	s4,1020(s4)
	sw	zero,-40(s0)
	addi	s4,s4,3
	srli	s4,s4,2
	beq	s2,zero,.L237
	li	a1,20480
	addi	a1,a1,-1356
	li	t0,20480
	add	a1,s1,a1
	addi	t0,t0,-1612
	li	a0,0
	addi	t6,s0,-40
	li	t2,4
.L215:
	remu	a7,a0,s4
	lla	a6,b16XCoorMap
	lla	t4,b16YCoorMap
	li	t1,0
	divu	t5,a0,s4
	slli	a7,a7,5
	slli	t5,t5,5
.L210:
	add	a5,s1,t0
	add	a2,t6,t1
	j	.L213
.L244:
	lw	t3,24(a5)
	add	a3,a3,t3
	bgeu	a4,a3,.L212
	lbu	a4,0(t4)
	lw	a3,20(a5)
	add	a4,a4,t5
	bltu	a4,a3,.L212
	lw	t3,28(a5)
	add	a3,a3,t3
	bgeu	a4,a3,.L212
	add	a3,t6,t1
	lbu	a4,0(a3)
	andi	a4,a4,63
	sb	a4,0(a3)
.L211:
	addi	a5,a5,32
	beq	a5,a1,.L243
.L213:
	lw	a4,0(a5)
	beq	a4,zero,.L211
	lbu	a4,0(a6)
	lw	a3,16(a5)
	add	a4,a4,a7
	bgeu	a4,a3,.L244
.L212:
	lbu	a4,0(a2)
	addi	a5,a5,32
	ori	a4,a4,-64
	sb	a4,0(a2)
	bne	a5,a1,.L213
.L243:
	addi	t1,t1,1
	addi	a6,a6,1
	addi	t4,t4,1
	bne	t1,t2,.L210
	lw	a5,-1632(s3)
	lbu	a6,-40(s0)
	lbu	a2,-39(s0)
	lbu	a3,-38(s0)
	lbu	a4,-37(s0)
	slli	a7,a0,2
	add	a5,a5,a7
	addi	a0,a0,1
	sb	a6,0(a5)
	sb	a2,1(a5)
	sb	a3,2(a5)
	sb	a4,3(a5)
	bne	s2,a0,.L215
.L237:
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	j	.L198
.L235:
	lw	s3,28(sp)
	lw	s5,20(sp)
	j	.L203
.L206:
	li	a5,8192
	sb	zero,-1633(a4)
	add	a5,s1,a5
	sb	zero,-1988(a5)
	lw	s3,28(sp)
	lw	s5,20(sp)
	j	.L203
.L238:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L198
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,334
	lla	a3,.LANCHOR0+60
	lla	a2,.LC1
	lla	a0,.LC4
	call	_printk
	j	.L198
.L241:
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	call	__stack_chk_fail
.L242:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,340
	lla	a3,.LANCHOR0+60
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	li	a5,4096
	add	a5,s1,a5
	lw	a3,564(a5)
	lw	a2,-1616(s2)
	lw	a1,-1620(s2)
	mv	a4,s5
	lla	a0,.LC16
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L204
	.size	h265UpdateAlterFrameRate, .-h265UpdateAlterFrameRate
	.section	.rodata.str1.4
	.align	2
.LC17:
	.string	"should return statis buffer."
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: \033[40;31mcannot find HwStaticBufNode_holdByHw\033[0m\n"
	.text
	.align	1
	.type	h265Callback_ReturnHwStaticBuf, @function
h265Callback_ReturnHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s2)
	li	a5,2
	mv	s1,a0
	bleu	a4,a5,.L251
.L246:
	li	a5,4096
	addi	a5,a5,-1328
	add	s1,s1,a5
	mv	a0,s1
	call	mutex_lock
	addi	a0,s1,848
	call	HwStaticBuf_dequeue
	mv	a1,a0
	beq	a0,zero,.L252
	addi	a0,s1,852
	call	HwStaticBuf_enqueue
	mv	a0,s1
	call	mutex_unlock
	li	a0,0
.L245:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L252:
	lw	a4,0(s2)
	li	a5,6
	bleu	a4,a5,.L253
.L248:
	mv	a0,s1
	call	mutex_unlock
	li	a0,-1
	j	.L245
.L251:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1012
	lla	a3,.LANCHOR0+88
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC17
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L246
.L253:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1016
	lla	a3,.LANCHOR0+88
	lla	a2,.LC1
	lla	a0,.LC18
	call	_printk
	j	.L248
	.size	h265Callback_ReturnHwStaticBuf, .-h265Callback_ReturnHwStaticBuf
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: \033[40;31mpRegConf->mBufInfo.nOutBufSize is overflow: %d, %d\033[0m\n"
	.align	2
.LC20:
	.string	"wbyuv: encoding_list[%p]->valid_list"
	.align	2
.LC21:
	.string	"pEncodeDoneInfo->pInputBuffer = %p"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: \033[40;31mpColMvBufVir is null, nColMvBufPhy = 0x%x\033[0m\n"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: AHB0: 0x%x, 0x%x, 0x%x; h: %d < %d\n"
	.align	2
.LC24:
	.string	"stream info: len = %d, offset = %d; %d, %d, %d"
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: [%dx%d]stream info: big-len = %d, offset = %d; %d, %d, %d\n"
	.text
	.align	1
	.type	h265Callback_encodeDone, @function
h265Callback_encodeDone:
	addi	sp,sp,-144
	sw	s3,124(sp)
	li	s3,16384
	sw	ra,140(sp)
	sw	s0,136(sp)
	sw	s1,132(sp)
	addi	s0,sp,144
	sw	s2,128(sp)
	sw	s4,120(sp)
	sw	s7,108(sp)
	sw	s11,92(sp)
	sw	s5,116(sp)
	sw	s6,112(sp)
	sw	s8,104(sp)
	sw	s9,100(sp)
	sw	s10,96(sp)
	add	s3,a0,s3
	mv	s1,a0
	lw	s6,1048(s3)
	lw	a0,1036(s3)
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	lw	s5,0(a1)
	mv	s2,a1
	lw	s8,32(s6)
	lw	s9,36(s6)
	lw	s10,40(s6)
	call	BitStreamWriteOffset
	mv	s7,a0
	lw	a0,1036(s3)
	li	s4,4096
	addi	s4,s4,-1328
	call	BitStreamFreeBufferSize
	add	s4,s1,s4
	mv	a0,s4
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
	sw	zero,-120(s0)
	call	mutex_lock
	addi	a0,s4,848
	call	HwStaticBuf_dequeue
	mv	s3,a0
	lla	s11,CDC_GLOBAL_LOG_LEVEL
	beq	a0,zero,.L323
.L255:
	lw	a5,108(s5)
	lw	a6,372(s3)
	bgtu	a5,a6,.L324
.L257:
	lw	a2,112(s5)
	lw	a1,124(s5)
	li	a3,0
	mv	a0,s8
	call	__EncAdapterMemFlushCache
	lw	a2,108(s5)
	lw	a1,124(s5)
	lw	a0,368(s3)
	li	s5,20480
	add	s5,s1,s5
	call	memcpy
	lw	a5,-1740(s5)
	beq	a5,zero,.L261
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L325
.L262:
	li	a0,20480
	addi	a0,a0,-1748
	add	a0,s1,a0
	call	wbYuv_UpdateList
.L261:
	li	a5,20480
	add	a5,s1,a5
	lw	a5,-1348(a5)
	bne	a5,zero,.L326
.L263:
	lw	a5,72(s6)
	beq	a5,zero,.L327
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L328
.L266:
	lw	s5,4(s2)
	beq	s5,zero,.L267
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sw	a0,8(s5)
	sw	a1,12(s5)
.L267:
	lw	a5,0(s2)
	lw	a4,140(s9)
	sw	zero,-116(s0)
	lw	a2,8(a5)
	lw	a1,12(a5)
	mv	a0,s10
	addi	a3,s0,-116
	jalr	a4
	li	a4,4096
	add	a4,s1,a4
	lw	a5,572(a4)
	bne	a0,zero,.L268
	lw	a3,-116(s0)
	beq	a3,zero,.L268
	add	a5,a5,a3
	sw	a5,572(a4)
.L268:
	lw	a4,40(s2)
	sw	a4,-76(s0)
	beq	a5,zero,.L269
.L335:
	li	a4,4096
	addi	a5,a5,-1
	add	a4,s1,a4
	sw	a5,572(a4)
	lw	a5,8(s2)
	li	a4,1
	sw	a4,12(s2)
	beq	a5,zero,.L270
.L271:
	lw	s6,388(s3)
	lw	a1,0(s11)
.L273:
	lw	a7,56(s6)
	srli	a5,a7,18
	andi	a5,a5,7
	beq	a5,zero,.L279
	lw	a5,40(s6)
	lhu	a3,0(s6)
	srli	a4,a5,16
	andi	a4,a4,255
	slli	a4,a4,4
	slli	a3,a3,3
	bleu	a3,a4,.L279
	li	a2,5
	bleu	a1,a2,.L329
.L279:
	li	s5,4096
	lw	a4,288(s6)
	add	s5,s1,s5
	lw	a5,584(s5)
	lw	a2,8(s2)
	lw	a3,12(s2)
	srli	s6,a4,3
	lw	a4,4(s2)
	sub	a7,s6,a5
	sw	a7,-100(s0)
	sw	a5,-104(s0)
	sw	a2,-84(s0)
	lw	a5,580(s5)
	sw	a3,-80(s0)
	lw	a2,8(a4)
	lw	a3,12(a4)
	add	a7,a7,a5
	sw	s7,-112(s0)
	sw	a7,-108(s0)
	sw	a2,-96(s0)
	sw	a3,-92(s0)
	li	a5,2
	bleu	a1,a5,.L330
.L280:
	li	a5,307200
	ble	a7,a5,.L281
	lw	a5,8(s2)
	bne	a5,zero,.L281
	lw	a5,12(s2)
	beq	a5,zero,.L331
.L281:
	li	s5,16384
	add	s5,s1,s5
	lw	a5,528(s5)
	beq	a5,zero,.L282
	lw	a5,552(s5)
	beq	a5,zero,.L282
	lw	a5,384(s3)
	lw	a5,16(a5)
	slli	a4,a5,12
	blt	a4,zero,.L332
.L284:
	li	a0,4096
	addi	a0,a0,-476
	mv	a1,s3
	add	a0,s1,a0
	call	HwStaticBuf_enqueue
	li	a5,4096
	add	a5,s1,a5
	lw	a6,-16(a5)
	lw	a7,-12(a5)
	lw	a2,-8(a5)
	sw	a6,0(a5)
	sw	a7,4(a5)
	lw	a0,16(s2)
	lw	a1,20(s2)
	lw	a3,-4(a5)
	sw	a0,-16(a5)
	sw	a2,8(a5)
	sw	a3,12(a5)
	sw	a1,-12(a5)
	lw	a2,24(s2)
	lw	a3,28(s2)
	li	a4,1
	sw	a2,-8(a5)
	sw	a3,-4(a5)
	lw	a5,0(s2)
	lw	a1,32(s2)
	lw	a2,36(s2)
	lw	a5,32(a5)
	li	a0,4096
	beq	a5,a4,.L333
	addi	a0,a0,88
	add	a0,s1,a0
	call	updateIFrameHwTime
.L290:
	mv	a0,s1
	call	CommonCalHwTime
	li	a5,20480
	add	a5,s1,a5
	lw	a3,-2012(a5)
	li	s2,4096
	li	a4,16384
	add	a3,a3,s2
	lw	a3,-1480(a3)
	add	a4,s1,a4
	addi	a2,s0,-120
	sw	a3,724(a4)
	lw	a4,-1936(a5)
	lw	a0,-1932(a5)
	addi	a1,s0,-112
	lw	a5,8(a4)
	add	s2,s1,s2
	jalr	a5
	lw	a5,-120(s0)
	mv	a0,s4
	sw	a5,564(s2)
	call	mutex_unlock
	li	a0,0
.L254:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L334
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
.L327:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,572(a5)
	bne	a5,zero,.L335
.L269:
	lw	a5,8(s2)
	bne	a5,zero,.L271
	lw	a5,12(s2)
	bne	a5,zero,.L270
	addi	a1,s3,376
	mv	a0,s1
	call	HwStaticBuf_updateRegInfo
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,554(a5)
	lw	s6,388(s3)
	beq	a5,zero,.L322
	lw	a5,8(s2)
	bne	a5,zero,.L322
	lw	a5,12(s2)
	bne	a5,zero,.L322
	lw	a5,32(s6)
	slli	a4,a5,8
	blt	a4,zero,.L322
	lw	a5,280(s3)
	beq	a5,zero,.L322
	lw	a1,344(s6)
	slli	a1,a1,8
	bne	a1,zero,.L336
	lw	a1,0(s11)
	li	a5,6
	bgtu	a1,a5,.L273
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1151
	li	a5,0
	lla	a3,.LANCHOR0+120
	lla	a2,.LC1
	lla	a0,.LC22
	call	_printk
.L322:
	lw	a1,0(s11)
	j	.L273
.L270:
	lw	s6,388(s3)
	lw	a1,0(s11)
	j	.L273
.L282:
	li	a5,16384
	add	a5,s1,a5
	sw	zero,488(a5)
	j	.L284
.L333:
	addi	a0,a0,184
	add	a0,s1,a0
	call	updatePFrameHwTime
	j	.L290
.L326:
	mv	a0,s1
	call	h265CopySubPicFromHw
	j	.L263
.L323:
	lw	a4,0(s11)
	li	a5,6
	bleu	a4,a5,.L337
	lw	a4,108(s5)
	lw	a5,372(zero)
	bleu	a4,a5,.L257
.L259:
	mv	a0,s4
	call	mutex_unlock
	li	a0,-1
	j	.L254
.L331:
	lw	a4,0(s11)
	li	a5,3
	bgtu	a4,a5,.L281
	li	a5,16384
	li	a4,4096
	add	a4,s1,a4
	add	a5,s1,a5
	lw	a5,1048(a5)
	lw	a3,580(a4)
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a6,16(a5)
	lw	a5,12(a5)
	sw	a3,12(sp)
	lw	a3,584(a4)
	lw	a4,-112(s0)
	lw	a1,12(a2)
	lla	a0,.LC25
	sw	a3,8(sp)
	sw	s6,4(sp)
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+120
	li	a4,1199
	lla	a2,.LC1
	call	_printk
	j	.L281
.L332:
	srli	a5,a5,25
	li	a0,4
	andi	s6,a5,3
	call	ThumbRatioToFactor
	bne	s6,a0,.L284
	lw	a5,488(s5)
	addi	a5,a5,1
	sw	a5,488(s5)
	j	.L284
.L324:
	lw	a3,0(s11)
	li	a4,6
	bgtu	a3,a4,.L259
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+120
	li	a4,1055
	lla	a2,.LC1
	lla	a0,.LC19
	call	_printk
	j	.L259
.L336:
	mv	a0,s8
	call	__EncAdapterMemGetVirtualAddress
	lw	a2,268(s3)
	mv	s5,a0
	mv	a1,s5
	mv	a0,s8
	li	a3,0
	call	__EncAdapterMemFlushCache
	lw	a2,264(s3)
	lw	a0,280(s3)
	mv	a1,s5
	call	memcpy
	lw	a1,0(s11)
	j	.L273
.L334:
	call	__stack_chk_fail
.L325:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1071
	lla	a3,.LANCHOR0+120
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a1,-1676(s5)
	lla	a0,.LC20
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L262
.L328:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1110
	lla	a3,.LANCHOR0+120
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a1,4(s2)
	lla	a0,.LC21
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L266
.L337:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1051
	lla	a3,.LANCHOR0+120
	lla	a2,.LC1
	lla	a0,.LC18
	call	_printk
	j	.L255
.L329:
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a1,20(a2)
	lw	a6,48(s6)
	lla	a2,.LC1
	sw	a3,4(sp)
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+120
	li	a4,1174
	lla	a0,.LC23
	call	_printk
	lw	a1,0(s11)
	j	.L279
.L330:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1193
	lla	a3,.LANCHOR0+120
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a5,580(s5)
	lw	a4,584(s5)
	lw	a2,-112(s0)
	lw	a1,-108(s0)
	mv	a3,s6
	lla	a0,.LC24
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a7,-108(s0)
	j	.L280
	.size	h265Callback_encodeDone, .-h265Callback_encodeDone
	.section	.rodata.str1.4
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: User open WBYuv, SmartEnc is closing!!!!!\n"
	.align	2
.LC27:
	.string	"enable: %d, updateInterval:%d, nCurrFrmIdx: %d"
	.align	2
.LC29:
	.string	"updateCurFrameCfg Times: %d"
	.align	2
.LC30:
	.string	"smartEnc Times: %d"
	.text
	.align	1
	.type	h265SmartCalParamPerFrm, @function
h265SmartCalParamPerFrm:
	addi	sp,sp,-80
	sw	s3,60(sp)
	li	s3,4096
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	ra,76(sp)
	addi	s0,sp,80
	add	s3,a0,s3
	lbu	a5,1798(s3)
	mv	s1,a0
	beq	a5,zero,.L339
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L355
.L340:
	li	a5,20480
	add	a5,s1,a5
	li	a4,8192
	sw	zero,-1348(a5)
	sw	zero,-884(a5)
	add	a5,s1,a4
	sb	zero,-1988(a5)
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s3,60(sp)
	addi	sp,sp,80
	jr	ra
.L339:
	sw	s2,64(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s11,28(sp)
	mv	s2,a1
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	s5,a0
	mv	s4,a1
	mv	a0,s1
	mv	a1,s2
	call	initSmartEncParam
	lla	s11,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s11)
	li	a5,2
	bleu	a4,a5,.L356
.L342:
	li	a5,20480
	add	a5,s1,a5
	lbu	a4,-1116(a5)
	beq	a4,zero,.L343
	li	a4,4096
	add	a4,s1,a4
	lw	a4,564(a4)
	li	a3,2
	bgt	a4,a3,.L357
.L343:
	li	s3,20480
	add	s3,s1,s3
	lw	a0,-896(s3)
	slli	a0,a0,4
	call	__floatunsisf
	mv	s6,a0
	lw	a0,-1324(s3)
	call	__floatunsisf
	lw	a1,.LC28
	call	__divsf3
	mv	a1,s6
	call	__mulsf3
	call	__fixunssfsi
	mv	a5,a0
	lw	a0,-1320(s3)
	sw	a5,-800(s3)
	call	__floatunsisf
	lw	a1,.LC28
	call	__divsf3
	mv	a1,s6
	call	__mulsf3
	call	__fixunssfsi
	sw	a0,-796(s3)
	call	ktime_get
	mv	s3,a0
	mv	s6,a1
	call	ktime_get
	mv	s7,a0
	mv	s8,a1
	mv	a0,s1
	mv	a1,s2
	call	updateCurFrameCfg
	call	ktime_get
	mv	s10,a0
	mv	s9,a1
	call	ktime_get
	lw	a4,0(s11)
	li	a6,2
	mv	s2,a1
	bleu	a4,a6,.L358
.L345:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	li	a5,4096
	add	a5,s1,a5
	sub	a4,a0,s5
	sub	a1,a1,s4
	sgtu	a0,a4,a0
	lw	a3,-92(a5)
	sub	a1,a1,a0
	sw	a1,-52(a5)
	sw	a4,-56(a5)
	lw	a2,-96(a5)
	bgt	a1,a3,.L348
	beq	a1,a3,.L359
.L347:
	li	a0,4096
	add	s1,s1,a0
	sw	a2,-96(a5)
	sw	a3,-92(a5)
	lw	a5,-88(s1)
	lw	a2,-84(s1)
	lw	a3,-68(s1)
	add	a0,a5,a4
	sltu	a5,a0,a5
	add	a2,a2,a1
	addi	a3,a3,1
	add	a5,a5,a2
	sw	a3,-68(s1)
	sw	a0,-88(s1)
	sw	a5,-84(s1)
	li	a3,1
	ble	a1,zero,.L360
.L349:
	lw	a5,-60(s1)
	add	a5,a5,a3
	sw	a5,-60(s1)
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s2,64(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
	lw	s1,68(sp)
	lw	s3,60(sp)
	addi	sp,sp,80
	jr	ra
.L359:
	bleu	a4,a2,.L347
.L348:
	mv	a2,a4
	mv	a3,a1
	j	.L347
.L360:
	beq	a1,zero,.L361
	li	a3,0
	j	.L349
.L357:
	lbu	a5,-1115(a5)
	addi	a5,a5,1
	rem	a4,a4,a5
	bne	a4,zero,.L343
	mv	a1,s2
	mv	a0,s1
	call	RvvCalSpatialNoiseLevel
	j	.L343
.L361:
	li	a5,8192
	addi	a5,a5,1808
	bgtu	a4,a5,.L349
	li	a3,0
	j	.L349
.L355:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,289
	lla	a3,.LANCHOR0+144
	lla	a2,.LC1
	lla	a0,.LC26
	call	_printk
	j	.L340
.L356:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,299
	lla	a3,.LANCHOR0+144
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	li	a5,20480
	add	a5,s1,a5
	lw	a3,564(s3)
	lbu	a2,-1115(a5)
	lbu	a1,-1116(a5)
	lla	a0,.LC27
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L342
.L358:
	lla	a7,CDC_LOG_LEVEL_NAME
	sw	a0,-68(s0)
	lw	a1,8(a7)
	li	a4,315
	lla	a3,.LANCHOR0+144
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	li	a2,1000
	li	a3,0
	mv	a0,s10
	mv	a1,s9
	call	__divdi3
	mv	a4,a0
	li	a2,1000
	li	a3,0
	mv	a0,s7
	mv	a1,s8
	mv	s7,a4
	call	__divdi3
	sub	a1,s7,a0
	lla	a0,.LC29
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a4,0(s11)
	li	a6,2
	lla	a7,CDC_LOG_LEVEL_NAME
	bgtu	a4,a6,.L345
	lw	a1,8(a7)
	li	a4,316
	lla	a3,.LANCHOR0+144
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a5,-68(s0)
	mv	a1,s2
	li	a2,1000
	mv	a0,a5
	li	a3,0
	call	__divdi3
	mv	s2,a0
	li	a2,1000
	li	a3,0
	mv	a1,s6
	mv	a0,s3
	call	__divdi3
	sub	a1,s2,a0
	lla	a0,.LC30
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L345
	.size	h265SmartCalParamPerFrm, .-h265SmartCalParamPerFrm
	.section	.rodata.str1.4
	.align	2
.LC31:
	.string	"VENC_IndexParamIspVeLinkParam: not support now"
	.align	2
.LC32:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set thumb wb yuv buf is null, size is 0 please check\n\033[0m\n"
	.align	2
.LC33:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamMBSumInfoOutput: F%d param is NULL!\033[0m\n"
	.align	2
.LC34:
	.string	"%s: %s <%s:%u>: VENC_IndexParamMBSumInfoOutput: p_mb_mad_qp_sse:%p->%p\n"
	.align	2
.LC35:
	.string	"%s: %s <%s:%u>: VENC_IndexParamMBSumInfoOutput: p_mb_mv:%p->%p\n"
	.align	2
.LC36:
	.string	"h265 do not support this %d indexType"
	.text
	.align	1
	.globl	E214_H265GetParameter
	.type	E214_H265GetParameter, @function
E214_H265GetParameter:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	li	a5,1056964608
	addi	a5,a5,28
	beq	a1,a5,.L363
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s1,a1
	mv	s3,a0
	mv	s2,a2
	bgt	a1,a5,.L364
	li	a5,780
	beq	a1,a5,.L365
	li	a5,1281
	bne	a1,a5,.L367
	li	a5,20480
	add	a5,a0,a5
	lw	a4,-1740(a5)
	bne	a4,zero,.L393
.L370:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L394
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
.L368:
	li	a0,0
.L362:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L364:
	li	a5,1056964608
	addi	a5,a5,36
	bne	a1,a5,.L367
	li	s1,4096
	addi	s1,s1,-1328
	add	s1,a0,s1
	sw	s4,8(sp)
	mv	a0,s1
	li	s4,4096
	call	mutex_lock
	add	s4,s3,s4
	lw	a5,-476(s4)
	mv	a0,s1
	snez	a5,a5
	sw	a5,0(s2)
	call	mutex_unlock
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	j	.L368
.L367:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L395
.L373:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	li	a0,-1
	addi	sp,sp,32
	jr	ra
.L363:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L368
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-578
	lla	a3,.LANCHOR0+168
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC31
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L368
.L365:
	beq	a2,zero,.L396
	li	s1,16384
	add	s1,a0,s1
	lw	a5,416(s1)
	lw	a0,24(a2)
	sw	a5,0(a2)
	lw	a5,420(s1)
	sw	a5,4(a2)
	lw	a5,424(s1)
	sw	a5,8(a2)
	lw	a4,432(s1)
	lw	a5,436(s1)
	sw	a4,16(a2)
	sw	a5,20(a2)
	beq	a0,zero,.L374
	lw	a1,440(s1)
	beq	a1,zero,.L374
	li	a5,4096
	add	a5,s3,a5
	lw	a2,-1796(a5)
	call	memcpy
	lw	a0,28(s2)
	beq	a0,zero,.L377
	lw	a1,444(s1)
	beq	a1,zero,.L377
	lw	a2,1520(s3)
	call	memcpy
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	j	.L368
.L393:
	lw	a5,-1744(a5)
	beq	a5,zero,.L370
	li	a0,20480
	addi	a0,a0,-1748
	add	a0,s3,a0
	mv	a1,a2
	call	wbYuv_GetValidBuf
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	j	.L362
.L396:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L373
	li	a5,4096
	add	a5,a0,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,564(a5)
	li	a4,4096
	addi	a4,a4,-563
	lla	a3,.LANCHOR0+168
	lla	a2,.LC1
	lla	a0,.LC33
	call	_printk
	j	.L373
.L374:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L373
	li	a5,16384
	add	a5,s3,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lw	a5,440(a5)
	li	a4,4096
	mv	a6,a0
	addi	a4,a4,-554
	lla	a3,.LANCHOR0+168
	lla	a2,.LC1
	lla	a0,.LC34
	call	_printk
	j	.L373
.L377:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L373
	li	a5,16384
	add	a5,s3,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lw	a5,444(a5)
	li	a4,4096
	mv	a6,a0
	addi	a4,a4,-546
	lla	a3,.LANCHOR0+168
	lla	a2,.LC1
	lla	a0,.LC35
	call	_printk
	j	.L373
.L395:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-536
	lla	a3,.LANCHOR0+168
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	mv	a1,s1
	lla	a0,.LC36
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L373
.L394:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-570
	lla	a3,.LANCHOR0+168
	lla	a2,.LC1
	lla	a0,.LC32
	call	_printk
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	j	.L368
	.size	E214_H265GetParameter, .-E214_H265GetParameter
	.section	.rodata.str1.4
	.align	2
.LC37:
	.string	"%s: %s <%s:%u>: tiles_count %d\n"
	.align	2
.LC38:
	.string	"%s: %s <%s:%u>: tile %d bEnCrop %d swcrop %d %d %d %d ori %d %d\n"
	.align	2
.LC39:
	.string	"%s: %s <%s:%u>: tile %d bEnCrop %d hwcrop %d %d %d %d ori %d %d\n"
	.align	2
.LC40:
	.string	"%s: %s <%s:%u>: crop %d %d %d %d %d\n"
	.align	2
.LC41:
	.string	"%s: %s <%s:%u>: VENC_IndexParamPFrameIntraEn: use_intra_in_p_flag:%d\n"
	.align	2
.LC42:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamROIConfig: param is NULL!\n\033[0m\n"
	.align	2
.LC43:
	.string	"%s: %s <%s:%u>: \033[40;31mRoi[%d] Rect out of range, Rect left: %d top: %d size: %dx%d, dst size %dx%d\n\033[0m\n"
	.align	2
.LC44:
	.string	"Set Roi[%d] success.\n"
	.align	2
.LC45:
	.string	"%s: %s <%s:%u>: \033[40;31mSet Roi[%d] failed!\n\033[0m\n"
	.align	2
.LC46:
	.string	"%s: %s <%s:%u>: User define map and SmartEnc functions conflict. Disable SmartEnc.\n\n"
	.align	2
.LC47:
	.string	"%s: %s <%s:%u>: Map and AlterFrame functions conflict. Disable AlterFrame.\n\n"
	.align	2
.LC48:
	.string	"%s: %s <%s:%u>: the set srcFrameRate:%d is not large than \t\t\t\t\t\t\tdstFrameRate:%d, do not use alterFrame\n\n"
	.align	2
.LC49:
	.string	"%s: %s <%s:%u>: SmartEnc and AlterFrame functions conflict. Disable AlterFrame.\n\n"
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: The crop function is incompatible with the scaler function,crop is preferred.\n"
	.align	2
.LC51:
	.string	"%s: %s <%s:%u>: page buf mode is invalid! use default.\n"
	.align	2
.LC52:
	.string	"%s: %s <%s:%u>: page buf mode is invalid! use default 0.\n"
	.align	2
.LC53:
	.string	"bEnable %d box_width %d"
	.align	2
.LC54:
	.string	"line_width  %d"
	.align	2
.LC55:
	.string	"%s: %s <%s:%u>: \033[40;31mpointer of VencMBInfo can't be NULL\033[0m\n"
	.text
	.align	1
	.globl	E214_H265SetParameter
	.type	E214_H265SetParameter, @function
E214_H265SetParameter:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	ra,60(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	addi	s0,sp,64
	lw	s3,0(a0)
	li	a5,16384
	li	a4,1056964608
	add	a5,s3,a5
	addi	a4,a4,51
	lw	s4,1048(a5)
	mv	s1,a1
	bgt	a1,a4,.L398
	li	a4,1056964608
	sw	s2,48(sp)
	addi	a4,a4,11
	mv	s2,a2
	bgt	a1,a4,.L399
	li	a4,1039
	bgt	a1,a4,.L400
	li	a4,1023
	bgt	a1,a4,.L401
	li	a4,265
	beq	a1,a4,.L402
	bgt	a1,a4,.L403
	li	a5,22
	beq	a1,a5,.L404
	li	a5,261
	beq	a1,a5,.L405
	li	a5,11
	bne	a1,a5,.L515
	beq	a2,zero,.L520
	lw	a6,16(a2)
	lw	a3,24(a2)
	lw	a2,12(s4)
	add	a5,a6,a3
	bgtu	a5,a2,.L446
	lw	a5,20(s2)
	lw	a1,28(s2)
	lw	a4,16(s4)
	add	a5,a5,a1
	bgtu	a5,a4,.L446
	lw	a5,4(s2)
	li	a4,7
	bleu	a5,a4,.L521
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L522
.L436:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s2,48(sp)
	lw	s1,52(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	li	a0,0
	addi	sp,sp,64
	jr	ra
.L399:
	li	a5,-1056964608
	addi	a5,a5,-12
	add	a5,a1,a5
	li	a4,39
	bgtu	a5,a4,.L515
	lla	a4,.L408
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L408:
	.word	.L420-.L408
	.word	.L515-.L408
	.word	.L419-.L408
	.word	.L418-.L408
	.word	.L417-.L408
	.word	.L416-.L408
	.word	.L415-.L408
	.word	.L414-.L408
	.word	.L413-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L412-.L408
	.word	.L411-.L408
	.word	.L515-.L408
	.word	.L410-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L409-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L515-.L408
	.word	.L407-.L408
	.text
.L515:
	lw	s2,48(sp)
.L398:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L523
	li	a0,-1
	j	.L397
.L401:
	addi	a5,a1,-1024
	li	a4,15
	bgtu	a5,a4,.L515
	lla	a4,.L422
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L422:
	.word	.L426-.L422
	.word	.L515-.L422
	.word	.L515-.L422
	.word	.L515-.L422
	.word	.L425-.L422
	.word	.L515-.L422
	.word	.L515-.L422
	.word	.L515-.L422
	.word	.L515-.L422
	.word	.L424-.L422
	.word	.L515-.L422
	.word	.L423-.L422
	.word	.L515-.L422
	.word	.L515-.L422
	.word	.L515-.L422
	.word	.L421-.L422
	.text
.L400:
	li	a5,1315
	beq	a1,a5,.L429
	li	a5,1320
	bne	a1,a5,.L515
	li	a0,20480
	addi	a0,a0,-1748
	mv	a1,a2
	add	a0,s3,a0
	call	wbYuv_ReturnBufferToEmptyList
	lw	s2,48(sp)
.L397:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	addi	sp,sp,64
	jr	ra
.L403:
	li	a4,779
	beq	a1,a4,.L427
	li	a4,781
	bne	a1,a4,.L515
	beq	a2,zero,.L524
	sw	a2,448(a5)
	j	.L436
.L429:
	li	a5,20480
	add	a5,s3,a5
	lw	s1,-2012(a5)
	addi	s4,s1,1584
	addi	s3,s4,956
	mv	a0,s3
	call	mutex_lock
	mv	a1,s2
	mv	a0,s4
	li	a2,956
	call	memcpy
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	li	a5,4096
	lw	a4,0(s4)
	add	a5,s1,a5
	li	a3,1
	sw	a3,-1536(a5)
	li	s2,2
	bleu	a4,s2,.L525
.L469:
	mv	a0,s3
	call	mutex_unlock
	j	.L436
.L427:
	lbu	a4,0(a2)
	li	a5,20480
	add	a5,s3,a5
	lw	a3,-1348(a5)
	snez	a2,a4
	sb	a2,-720(a5)
	li	a5,1
	beq	a3,a5,.L526
.L449:
	li	a5,20480
	add	a5,s3,a5
	lbu	a4,-1633(a5)
	li	a5,1
	beq	a4,a5,.L527
.L451:
	li	a0,8192
	addi	a0,a0,-1988
	mv	a1,s2
	add	a0,s3,a0
	li	a2,140
	call	memcpy
	j	.L436
.L402:
	lw	a4,0(a2)
	li	a5,20480
	add	a5,s3,a5
	sb	a4,-1753(a5)
	j	.L436
.L405:
	li	a0,8192
	addi	a0,a0,-1848
	mv	a1,a2
	add	a0,s3,a0
	li	a2,16
	call	memcpy
	j	.L436
.L409:
	li	a0,20480
	addi	a0,a0,-1096
	mv	a1,a2
	add	a0,s3,a0
	li	a2,36
	call	memcpy
	j	.L436
.L407:
	li	a0,20480
	addi	a0,a0,-172
	add	a0,s3,a0
	li	a2,1172
	mv	a1,s2
	sw	s5,36(sp)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	call	memcpy
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L528
.L431:
	lw	a4,0(s2)
	addi	s3,s2,24
	li	s1,0
	li	s5,3
	beq	a4,zero,.L519
.L435:
	lw	a5,0(s4)
	bleu	a5,s5,.L529
.L433:
	addi	s1,s1,1
	addi	s3,s3,36
	bgtu	a4,s1,.L435
.L519:
	lw	s5,36(sp)
	j	.L436
.L413:
	li	a5,20480
	add	a5,s3,a5
	lw	a0,-2012(a5)
	mv	a1,a2
	call	IspSetIspbeLdciConfig
	j	.L436
.L412:
	lbu	a4,0(a2)
	li	a5,4096
	add	a5,s3,a5
	sb	a4,1796(a5)
	li	a5,1
	bleu	a4,a5,.L436
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L530
.L466:
	li	a5,4096
	add	a5,s3,a5
	li	a4,1
	sb	a4,1796(a5)
	j	.L436
.L411:
	lbu	a4,0(a2)
	li	a5,4096
	add	a5,s3,a5
	sb	a4,1797(a5)
	li	a5,1
	bleu	a4,a5,.L436
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L531
.L467:
	li	a5,4096
	add	a5,s3,a5
	sb	zero,1797(a5)
	j	.L436
.L410:
	li	a5,4096
	add	a5,s3,a5
	lw	a2,0(a2)
	lw	a4,572(a5)
	lw	a3,576(a5)
	add	a4,a4,a2
	add	a3,a3,a4
	sw	a4,572(a5)
	sw	a3,576(a5)
	j	.L436
.L420:
	li	a0,20480
	addi	a0,a0,-1740
	mv	a1,a2
	add	a0,s3,a0
	li	a2,32
	call	memcpy
	li	a4,16384
	add	a4,s3,a4
	li	s1,20480
	add	a5,s3,s1
	sw	zero,528(a4)
	lw	a4,-1740(a5)
	bne	a4,zero,.L532
	li	a0,20480
	addi	a0,a0,-1748
	add	a0,s3,a0
	call	wbYuv_Destroy
	j	.L436
.L417:
	li	a5,20480
	add	a5,s3,a5
	lw	a2,0(a2)
	lw	a0,-2012(a5)
	li	a1,16384
	addi	a1,a1,1308
	add	a1,s3,a1
	call	IspSetIspbeEnable
	j	.L436
.L419:
	li	a0,8192
	addi	a0,a0,-1320
	add	a0,s3,a0
	li	a2,36
	mv	a1,s2
	li	s1,8192
	call	memcpy
	beq	s4,zero,.L439
	add	a5,s3,s1
	lw	a4,-1292(a5)
	beq	a4,zero,.L440
	lw	a5,-1288(a5)
	bne	a5,zero,.L439
.L440:
	lw	a4,12(s4)
	li	a5,8192
	add	a5,s3,a5
	sw	a4,-1292(a5)
	lw	a4,16(s4)
	sw	a4,-1288(a5)
.L439:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bgtu	a4,a5,.L436
	lw	a2,24(s2)
	lw	a3,20(s2)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,16(s2)
	lw	a6,12(s2)
	lw	a5,4(s2)
	li	a4,4096
	sw	a2,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,-494
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC40
	call	_printk
	j	.L436
.L418:
	li	a0,8192
	addi	a0,a0,-1284
	add	a0,s3,a0
	li	a2,36
	mv	a1,s2
	call	memcpy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bgtu	a4,a5,.L436
	lw	a2,24(s2)
	lw	a3,20(s2)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,16(s2)
	lw	a6,12(s2)
	lw	a5,4(s2)
	li	a4,4096
	sw	a2,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,-487
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC40
	call	_printk
	j	.L436
.L415:
	li	a5,20480
	add	a5,s3,a5
	lw	a0,-2012(a5)
	mv	a1,a2
	call	IspSetIspbeTopConfig
	j	.L436
.L416:
	li	a5,20480
	add	a5,s3,a5
	lw	a2,0(a2)
	lw	a0,-2012(a5)
	li	a1,16384
	addi	a1,a1,1308
	add	a1,s3,a1
	call	IspSetIspbeEmbedEnable
	j	.L436
.L414:
	li	a5,20480
	add	a5,s3,a5
	lw	a0,-2012(a5)
	mv	a1,a2
	call	IspSetIspbeSharpConfig
	j	.L436
.L425:
	li	a5,16384
	add	a5,s3,a5
	lw	a4,1188(a5)
	beq	a4,zero,.L442
	lw	a4,712(a5)
	lw	a3,1176(a5)
	sub	a4,a4,a3
	sw	a4,712(a5)
.L442:
	li	a5,16384
	add	a5,s3,a5
	lw	a4,1136(a5)
	beq	a4,zero,.L443
	lw	a4,712(a5)
	lw	a3,1124(a5)
	sub	a4,a4,a3
	sw	a4,712(a5)
.L443:
	li	a5,16384
	add	a5,s3,a5
	lw	a4,1240(a5)
	beq	a4,zero,.L444
	lw	a4,712(a5)
	lw	a3,1228(a5)
	sub	a4,a4,a3
	sw	a4,712(a5)
.L444:
	li	a1,16384
	mv	a0,a1
	addi	a0,a0,1000
	addi	a1,a1,1308
	mv	a2,s2
	add	a1,s3,a1
	add	a0,s3,a0
	li	s1,16384
	call	set_overlay_info
	bne	a0,zero,.L436
	add	a5,s3,s1
	lw	a4,1176(a5)
	lw	a1,1124(a5)
	lw	a2,1228(a5)
	lw	a3,712(a5)
	add	a4,a4,a1
	add	a4,a4,a2
	add	a4,a4,a3
	sw	a4,712(a5)
	j	.L436
.L426:
	lw	a6,8(a2)
	lw	a5,4(a2)
	blt	a6,a5,.L453
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L533
.L459:
	li	a5,20480
	add	a5,s3,a5
	sb	zero,-1624(a5)
	j	.L436
.L423:
	lw	a5,0(a2)
	li	a4,4096
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	add	a4,s3,a4
	sb	a5,601(a4)
	li	a4,3
	bgtu	a3,a4,.L436
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	andi	a5,a5,0xff
	addi	a4,a4,-430
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC41
	call	_printk
	j	.L436
.L424:
	lw	a4,0(a2)
	li	a5,20480
	add	a5,s3,a5
	sb	a4,-1754(a5)
	j	.L436
.L421:
	lw	a4,0(a2)
	li	a5,4096
	add	a5,s3,a5
	sb	a4,600(a5)
	j	.L436
.L404:
	lw	a4,0(a2)
	li	a5,4096
	add	a5,s3,a5
	sb	a4,588(a5)
	j	.L436
.L446:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L436
	lw	a0,28(s2)
	lw	t1,16(s4)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a7,20(s2)
	lw	a5,4(s2)
	li	a4,4096
	sw	t1,12(sp)
	sw	a2,8(sp)
	sw	a3,0(sp)
	sw	a0,4(sp)
	addi	a4,a4,-398
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC43
	call	_printk
	j	.L436
.L532:
	lw	a4,-1744(a5)
	bne	a4,zero,.L436
	beq	s4,zero,.L436
	lw	a3,32(s4)
	lw	a4,-1732(a5)
	sw	a3,-1648(a5)
	lw	a3,36(s4)
	sw	a3,-1644(a5)
	lw	a3,40(s4)
	sw	a3,-1640(a5)
	beq	a4,zero,.L464
	lw	a5,-1712(a5)
	beq	a5,zero,.L464
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L534
.L465:
	li	a5,20480
	add	a5,s3,a5
	sw	zero,-1712(a5)
.L464:
	lw	a3,16(s4)
	lw	a2,12(s4)
	lw	a1,28(s4)
	li	a0,20480
	addi	a3,a3,15
	addi	a2,a2,15
	addi	a0,a0,-1748
	andi	a3,a3,-16
	andi	a2,a2,-16
	add	a0,s3,a0
	call	wbYuv_InitMem
	li	s1,20480
	li	a5,16384
	add	a5,s3,a5
	add	a4,s3,s1
	lw	a1,-1688(a4)
	lw	a2,688(a5)
	lw	a3,712(a5)
	add	a2,a2,a1
	sw	a2,688(a5)
	lw	a4,-1692(a4)
	add	a4,a3,a4
	sw	a4,712(a5)
	j	.L436
.L453:
	li	a5,20480
	add	a5,s3,a5
	lbu	a4,-1633(a5)
	beq	a4,zero,.L535
	lbu	a3,0(a2)
	beq	a3,zero,.L536
	lw	a5,-1632(a5)
	beq	a5,zero,.L436
.L462:
	li	a0,20480
	addi	a0,a0,-1624
	mv	a1,s2
	add	a0,s3,a0
	li	a2,268
	call	memcpy
	li	s1,20480
	add	s1,s3,s1
	li	a5,1
	sb	a5,-1627(s1)
	j	.L436
.L527:
	lbu	a5,0(s2)
	beq	a5,zero,.L451
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L537
.L452:
	li	a5,20480
	add	a5,s3,a5
	sb	zero,-1633(a5)
	sb	zero,-1624(a5)
	j	.L451
.L526:
	beq	a4,zero,.L449
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L538
.L450:
	li	a5,20480
	add	a5,s3,a5
	sw	zero,-1348(a5)
	sw	zero,-884(a5)
	j	.L449
.L520:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L436
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-403
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC42
	call	_printk
	j	.L436
.L535:
	li	a4,8192
	add	a4,s3,a4
	lbu	a4,-1988(a4)
	beq	a4,zero,.L456
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L459
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-351
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC47
	call	_printk
	j	.L459
.L456:
	lw	a4,-1348(a5)
	beq	a4,zero,.L458
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L459
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-346
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC49
	call	_printk
	j	.L459
.L536:
	li	a3,1
	bne	a4,a3,.L436
	li	a0,20480
	addi	a0,a0,-1624
	mv	a1,a2
	sb	zero,-1633(a5)
	add	a0,s3,a0
	li	a2,268
	call	memcpy
	j	.L436
.L458:
	lbu	a4,0(a2)
	beq	a4,zero,.L436
	lw	a3,-1632(a5)
	bne	a3,zero,.L462
	li	a0,20480
	addi	a0,a0,-1624
	mv	a1,a2
	sb	a4,-1633(a5)
	add	a0,s3,a0
	li	a2,268
	call	memcpy
	j	.L436
.L521:
	li	a4,8192
	slli	a5,a5,5
	addi	a4,a4,-1832
	add	a0,a5,a4
	add	a0,s3,a0
	li	a2,32
	mv	a1,s2
	call	memcpy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L436
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-389
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a1,4(s2)
	lla	a0,.LC44
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L436
.L524:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L539
	lw	s2,48(sp)
	li	a0,-1
	j	.L397
.L522:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-387
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC45
	call	_printk
	j	.L436
.L539:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-267
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC55
	call	_printk
	lw	s2,48(sp)
	li	a0,-1
	j	.L397
.L538:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-375
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC46
	call	_printk
	j	.L450
.L534:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-310
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC50
	call	_printk
	j	.L465
.L533:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,-359
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC48
	call	_printk
	j	.L459
.L523:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-247
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	mv	a1,s1
	lla	a0,.LC36
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	li	a0,-1
	j	.L397
.L525:
	sw	s5,36(sp)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,-274
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a2,1612(s1)
	lw	a1,1584(s1)
	lla	a0,.LC53
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s2,.L540
	lw	s5,36(sp)
	j	.L469
.L528:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,0(s2)
	li	a4,4096
	addi	a4,a4,-515
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC37
	call	_printk
	j	.L431
.L529:
	sw	s6,32(sp)
	lw	a0,24(s3)
	lw	a2,20(s3)
	lw	a3,16(s3)
	lw	a5,12(s3)
	lw	t1,28(s3)
	lla	s6,CDC_LOG_LEVEL_NAME
	lw	a1,12(s6)
	lw	a7,8(s3)
	lw	a6,0(s3)
	li	a4,4096
	sw	a0,12(sp)
	sw	a2,8(sp)
	sw	a3,4(sp)
	sw	a5,0(sp)
	sw	t1,16(sp)
	mv	a5,s1
	addi	a4,a4,-513
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC38
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s5,.L509
.L518:
	lw	a4,0(s2)
	lw	s6,32(sp)
	j	.L433
.L540:
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,-273
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a1,1592(s1)
	lla	a0,.LC54
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s5,36(sp)
	j	.L469
.L509:
	lw	a0,600(s3)
	lw	a2,596(s3)
	lw	a3,592(s3)
	lw	a5,588(s3)
	lw	t1,604(s3)
	lw	a1,12(s6)
	lw	a7,584(s3)
	lw	a6,576(s3)
	li	a4,4096
	sw	t1,16(sp)
	sw	a0,12(sp)
	sw	a2,8(sp)
	sw	a3,4(sp)
	sw	a5,0(sp)
	addi	a4,a4,-509
	mv	a5,s1
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC39
	call	_printk
	j	.L518
.L530:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-293
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC51
	call	_printk
	j	.L466
.L531:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-285
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC52
	call	_printk
	j	.L467
.L537:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-370
	lla	a3,.LANCHOR0+192
	lla	a2,.LC1
	lla	a0,.LC47
	call	_printk
	j	.L452
	.size	E214_H265SetParameter, .-E214_H265SetParameter
	.align	1
	.globl	E214_H265RequestHwStaticBuf
	.type	E214_H265RequestHwStaticBuf, @function
E214_H265RequestHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	HwStaticBuf_requestValidBuf
	beq	a0,zero,.L541
	li	a0,10
.L541:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	E214_H265RequestHwStaticBuf, .-E214_H265RequestHwStaticBuf
	.align	1
	.globl	E214_H265ReturnHwStaticBuf
	.type	E214_H265ReturnHwStaticBuf, @function
E214_H265ReturnHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	HwStaticBuf_returnValidBuf
	beq	a0,zero,.L547
	li	a0,10
.L547:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	E214_H265ReturnHwStaticBuf, .-E214_H265ReturnHwStaticBuf
	.section	.rodata.str1.4
	.align	2
.LC56:
	.string	"%s: %s <%s:%u>: \033[40;31mvalid param: %p, %p\033[0m\n"
	.text
	.align	1
	.globl	E214_H265SetCbLowToAdap
	.type	E214_H265SetCbLowToAdap, @function
E214_H265SetCbLowToAdap:
	mv	a6,a1
	beq	a0,zero,.L554
	beq	a1,zero,.L554
	li	a5,20480
	add	a0,a0,a5
	sw	a1,-1936(a0)
	sw	a2,-1932(a0)
	li	a0,0
	ret
.L554:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L566
	li	a0,-1
	ret
.L566:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,a0
	addi	a4,a4,-230
	lla	a3,.LANCHOR0+216
	lla	a2,.LC1
	lla	a0,.LC56
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	E214_H265SetCbLowToAdap, .-E214_H265SetCbLowToAdap
	.section	.rodata.str1.4
	.align	2
.LC57:
	.string	"%s: %s <%s:%u>: \033[40;31mp_inter_enc has not been created before Init()\033[0m\n"
	.align	2
.LC58:
	.string	"%s: %s <%s:%u>: \033[40;31mcreate e214-h265-ctx failed\033[0m\n"
	.align	2
.LC59:
	.string	"%s: %s <%s:%u>: [dbytest]set vcu enc\n"
	.align	2
.LC60:
	.string	"%s: %s <%s:%u>: ic_version = 0x%x, bVcuOn = %d, bEnableVcuFuncFlag = %d\n"
	.align	2
.LC61:
	.string	"%s: %s <%s:%u>: need adt drop frame src %d dst %d.\n"
	.align	2
.LC62:
	.string	"%s: %s <%s:%u>: Notice dst fps[%d] > src[%d]\n"
	.align	2
.LC63:
	.string	"IspfeBuf"
	.align	2
.LC64:
	.string	"IspbeBuf"
	.align	2
.LC65:
	.string	"IspbeSaveBuf"
	.align	2
.LC66:
	.string	"%s: %s <%s:%u>: \033[40;31mvcsCreate failed\033[0m\n"
	.text
	.align	1
	.globl	E214_H265Init
	.type	E214_H265Init, @function
E214_H265Init:
	addi	sp,sp,-352
	sw	s0,344(sp)
	sw	s6,320(sp)
	sw	s9,308(sp)
	sw	ra,348(sp)
	sw	s1,340(sp)
	sw	s2,336(sp)
	sw	s7,316(sp)
	addi	s0,sp,352
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	mv	s6,a0
	mv	s9,a1
	beq	a0,zero,.L635
	sw	s3,332(sp)
	sw	s4,328(sp)
	sw	s5,324(sp)
	sw	s8,312(sp)
	sw	s10,304(sp)
	mv	s1,a0
	lla	s7,CDC_GLOBAL_LOG_LEVEL
.L568:
	li	s2,4096
	add	s2,s1,s2
	li	s5,1
	li	s3,16384
	li	a5,20480
	sb	s5,561(s2)
	add	s3,s1,s3
	addi	a5,a5,1000
	li	a4,16842752
	sw	a5,688(s3)
	li	a3,11
	addi	a4,a4,257
	li	a2,3
	li	a5,20480
	sw	a4,600(s2)
	sw	a3,1756(s2)
	sw	a3,1752(s2)
	sw	a2,544(s2)
	sw	zero,592(s2)
	sb	zero,604(s2)
	sb	s5,606(s2)
	sb	s5,1748(s2)
	add	a5,s1,a5
	sh	zero,-1754(a5)
	li	a0,4096
	li	a5,100
	sw	zero,568(s2)
	addi	a0,a0,-168
	sw	a5,988(s3)
	sb	zero,728(s3)
	li	a2,712
	li	a1,0
	add	a0,s1,a0
	call	memset
	li	a0,16384
	addi	a0,a0,1000
	mv	a1,s9
	li	a2,308
	add	a0,s1,a0
	call	memcpy
	li	a0,16384
	addi	a0,a0,1096
	add	a0,s1,a0
	call	kernel_mutex_init
	lw	s10,1048(s3)
	lbu	a5,1797(s2)
	lw	s8,32(s10)
	lw	s3,36(s10)
	lw	s4,40(s10)
	sw	s8,-464(s2)
	lw	a4,36(s10)
	seqz	a3,a5
	sw	a4,-460(s2)
	lw	a4,40(s10)
	sw	a4,-456(s2)
	lw	a4,4(s9)
	sb	a3,552(s2)
	sb	a4,560(s2)
	bne	a5,zero,.L572
	li	a5,16842752
	add	a5,a5,s5
	li	a4,257
	sb	s5,553(s2)
	sw	a5,556(s2)
	sh	a4,554(s2)
.L572:
	lw	a5,60(s10)
	bne	a5,zero,.L636
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1532(a5)
.L576:
	lw	a4,0(s7)
	li	a5,3
	bleu	a4,a5,.L637
.L575:
	lw	a5,36(s3)
	li	a2,0
	li	a1,0
	mv	a0,s4
	jalr	a5
	sw	a0,1280(s1)
	lw	a5,36(s3)
	li	a2,0
	li	a1,12
	mv	a0,s4
	jalr	a5
	sw	a0,1284(s1)
	lw	a5,36(s3)
	li	a2,0
	li	a1,15
	mv	a0,s4
	jalr	a5
	sw	a0,1288(s1)
	lw	a5,36(s3)
	li	a2,0
	li	a1,16
	mv	a0,s4
	jalr	a5
	sw	a0,1292(s1)
	lw	a5,36(s3)
	li	a2,0
	li	a1,22
	mv	a0,s4
	jalr	a5
	sw	a0,1296(s1)
	lw	a5,36(s3)
	mv	a0,s4
	li	a2,0
	li	a1,24
	jalr	a5
	li	s5,20480
	sw	a0,1300(s1)
	add	s5,s1,s5
	lw	s2,-2012(s5)
	beq	s2,zero,.L638
	sw	s11,300(sp)
	lw	a4,0(s9)
	li	a5,4096
	add	a5,s2,a5
	sw	a4,132(s2)
	lw	a4,1284(s1)
	sw	s8,120(s2)
	sw	s3,124(s2)
	sw	a4,4(s2)
	sw	s4,128(s2)
	lw	a4,60(s10)
	mv	a0,s2
	sw	a4,564(s2)
	lw	a4,76(s10)
	sw	a4,576(s2)
	lw	a4,72(s10)
	sw	a4,568(s2)
	lbu	a4,-712(s5)
	sw	a4,-1392(a5)
	lw	a4,-168(s5)
	sw	a4,-1388(a5)
	lw	a4,-164(s5)
	sw	a4,-1384(a5)
	lw	a4,-160(s5)
	sw	a4,-1380(a5)
	lw	a4,-156(s5)
	sw	a4,-1376(a5)
	lw	a1,1300(s1)
	call	SetIspbeBaseAddress
	lw	a5,296(s9)
	sw	a5,-2024(s5)
	lw	a5,300(s9)
	sw	a5,-2020(s5)
	lw	a4,120(s10)
	lw	a5,304(s9)
	lw	a3,296(s9)
	beq	a4,zero,.L581
	bne	a5,zero,.L639
.L581:
	bge	a3,a5,.L584
	lw	a2,0(s7)
	li	a4,5
	bleu	a2,a4,.L640
.L584:
	li	a5,20480
	add	a5,s1,a5
	sw	zero,-1992(a5)
.L583:
	li	s5,4096
	addi	s5,s5,-464
	add	s5,s1,s5
	li	a2,4096
	mv	a1,s5
	addi	a2,a2,-2048
	lla	a7,.LC63
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	addi	a0,s2,296
	li	s11,4096
	call	PallocOneIonBuf
	bne	a0,zero,.L633
	li	t3,16384
	add	s9,s1,t3
	lw	a4,304(s2)
	lw	a5,712(s9)
	addi	a2,s11,-2048
	lla	a7,.LC64
	add	a5,a5,a4
	sw	a5,712(s9)
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s5
	addi	a0,s2,348
	call	PallocOneIonBuf
	beq	a0,zero,.L641
.L633:
	lw	s11,300(sp)
.L580:
	li	s2,-1
.L592:
	mv	a0,s1
	call	E214_H265Destroy
	lw	s3,332(sp)
	lw	s4,328(sp)
	lw	s5,324(sp)
	lw	s8,312(sp)
	lw	s10,304(sp)
.L567:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L642
	lw	ra,348(sp)
	lw	s0,344(sp)
	lw	s1,340(sp)
	lw	s6,320(sp)
	lw	s7,316(sp)
	lw	s9,308(sp)
	mv	a0,s2
	lw	s2,336(sp)
	addi	sp,sp,352
	jr	ra
.L636:
	li	a5,4096
	lw	a4,0(s7)
	add	a5,s1,a5
	li	a3,1
	sw	a3,-1532(a5)
	li	a5,3
	bgtu	a4,a5,.L575
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-826
	lla	a3,.LANCHOR0+240
	lla	a2,.LC1
	lla	a0,.LC59
	call	_printk
	j	.L576
.L635:
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s7)
	li	a5,6
	bleu	a4,a5,.L643
.L569:
	call	E214_H265Create
	mv	s1,a0
	beq	a0,zero,.L644
	sw	s3,332(sp)
	sw	s4,328(sp)
	sw	s5,324(sp)
	sw	s8,312(sp)
	sw	s10,304(sp)
	j	.L568
.L638:
	lw	a4,0(s7)
	li	a5,6
	bgtu	a4,a5,.L580
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-809
	lla	a3,.LANCHOR0+240
	lla	a2,.LC1
	lla	a0,.LC3
	call	_printk
	j	.L580
.L639:
	ble	a3,a5,.L581
	lw	a2,0(s7)
	li	a4,3
	bleu	a2,a4,.L645
.L582:
	li	a5,20480
	add	a5,s1,a5
	li	a4,1
	li	a2,-1
	li	a3,-1
	sw	a4,-1992(a5)
	sw	a2,-1968(a5)
	sw	a3,-1964(a5)
	lw	a4,300(s9)
	sw	a4,-1988(a5)
	lw	a4,296(s9)
	sw	a4,-1980(a5)
	lw	a4,304(s9)
	sw	a4,-1984(a5)
	j	.L583
.L641:
	lw	a2,352(s2)
	lw	a0,368(s2)
	li	a1,255
	call	memset
	lw	a2,356(s2)
	lw	a1,368(s2)
	mv	a0,s8
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a4,356(s2)
	lw	a5,712(s9)
	li	a2,32768
	mv	a1,s5
	add	a5,a5,a4
	sw	a5,712(s9)
	addi	a0,s2,400
	addi	a2,a2,-2048
	lla	a7,.LC65
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	bne	a0,zero,.L633
	lw	a5,712(s9)
	lw	a4,408(s2)
	mv	a0,s1
	add	a5,a5,a4
	sw	a5,712(s9)
	sw	zero,1572(s2)
	call	HwStaticBuf_init
	add	a5,s1,s11
	lw	a5,-1532(a5)
	bne	a5,zero,.L587
	addi	a5,s0,-336
	sw	a5,-340(s0)
.L588:
	mv	a0,s1
	call	H265RegCfgInitAhb0
	mv	a0,s1
	call	H265RegCfgInitAhb1
	mv	a0,s1
	li	s2,16384
	call	H265RegCfgInitAhb2
	add	s2,s1,s2
	lw	a1,1004(s2)
	mv	a0,s1
	li	s3,3
	call	h265regConfig_getDdrBufSize
	sw	zero,-324(s0)
	sw	zero,-320(s0)
	sw	zero,-316(s0)
	sw	zero,-312(s0)
	sw	zero,-308(s0)
	sw	zero,-304(s0)
	sw	zero,-292(s0)
	sw	zero,-328(s0)
	sw	zero,-300(s0)
	sw	zero,-296(s0)
	sw	zero,-288(s0)
	sw	s3,-336(s0)
	lw	a4,1004(s2)
	li	a5,1
	sw	a5,-324(s0)
	sw	a4,-332(s0)
	lbu	a3,1008(s2)
	li	a4,4096
	sw	a5,-316(s0)
	sw	a3,-320(s0)
	sw	a5,-312(s0)
	sw	a5,-308(s0)
	sw	a5,-304(s0)
	sw	a5,-292(s0)
	add	a5,s1,a4
	lbu	a4,1796(a5)
	lw	a1,-340(s0)
	mv	a3,s5
	mv	a2,s1
	addi	a0,s1,1308
	call	PallocDdrBuf
	li	a5,20480
	add	a5,s6,a5
	lw	a4,-1740(a5)
	mv	s2,a0
	beq	a4,zero,.L594
	lw	a4,-1744(a5)
	bne	a4,zero,.L594
	beq	s10,zero,.L594
	lw	a3,32(s10)
	lw	a4,-1732(a5)
	sw	a3,-1648(a5)
	lw	a3,36(s10)
	sw	a3,-1644(a5)
	lw	a3,40(s10)
	sw	a3,-1640(a5)
	beq	a4,zero,.L595
	lw	a5,-1712(a5)
	beq	a5,zero,.L595
	lw	a5,0(s7)
	bleu	a5,s3,.L646
.L596:
	li	a5,20480
	add	a5,s6,a5
	sw	zero,-1712(a5)
.L595:
	lw	a3,16(s10)
	lw	a2,12(s10)
	lw	a1,28(s10)
	li	a0,20480
	addi	a3,a3,15
	addi	a2,a2,15
	addi	a0,a0,-1748
	andi	a3,a3,-16
	andi	a2,a2,-16
	add	a0,s1,a0
	call	wbYuv_InitMem
	li	s3,20480
	li	a5,16384
	add	a5,s1,a5
	add	s6,s6,s3
	lw	a2,-1688(s6)
	lw	a3,688(a5)
	lw	a4,712(a5)
	add	a3,a3,a2
	sw	a3,688(a5)
	lw	a3,-1692(s6)
	add	a4,a4,a3
	sw	a4,712(a5)
.L594:
	li	a2,144
	li	a1,0
	addi	a0,s0,-212
	call	memset
	lw	t4,4(s10)
	lw	t3,8(s10)
	lw	a7,12(s10)
	lw	a6,16(s10)
	li	a5,16384
	li	a3,4
	li	a4,5
	li	a0,1
	li	a1,2
	li	a2,3
	addi	a5,a5,1348
	sw	a3,-196(s0)
	sw	a4,-192(s0)
	sw	t4,-228(s0)
	sw	t3,-224(s0)
	sw	a7,-220(s0)
	sw	a6,-216(s0)
	sw	a0,-208(s0)
	sw	a1,-204(s0)
	sw	a2,-200(s0)
	addi	a4,s0,-228
	add	a5,s1,a5
	addi	a3,s0,-68
.L597:
	lw	a6,0(a4)
	lw	a0,4(a4)
	lw	a1,8(a4)
	lw	a2,12(a4)
	sw	a6,0(a5)
	sw	a0,4(a5)
	sw	a1,8(a5)
	sw	a2,12(a5)
	addi	a4,a4,16
	addi	a5,a5,16
	bne	a4,a3,.L597
	li	a0,16384
	addi	a0,a0,1348
	add	a0,s1,a0
	call	pipeline_calculate_sizes
	beq	s2,zero,.L634
	lw	s11,300(sp)
	j	.L592
.L587:
	li	a5,20480
	add	a5,s1,a5
	lw	a2,-2012(a5)
	li	a4,16384
	li	a3,4096
	addi	a4,a4,1308
	addi	a3,a3,-1536
	add	a3,s1,a3
	add	a4,s1,a4
	sw	a2,-2008(a5)
	sw	a4,-2004(a5)
	sw	a3,-2000(a5)
	addi	a0,s0,-336
	li	a2,108
	li	a1,0
	sw	a3,-348(s0)
	sw	a5,-344(s0)
	sw	a0,-340(s0)
	call	memset
	lw	a4,72(s10)
	li	a3,3
	li	a2,1
	sw	a4,-336(s0)
	lw	a4,76(s10)
	sw	a3,-320(s0)
	sw	a2,-328(s0)
	sw	a4,-332(s0)
	lw	a4,84(s10)
	li	a3,16384
	addi	a3,a3,688
	sw	a4,-316(s0)
	lw	a1,88(s10)
	li	a4,16384
	addi	a4,a4,708
	add	a3,s1,a3
	add	a4,s1,a4
	sw	a3,-308(s0)
	sw	a4,-304(s0)
	sw	a1,-312(s0)
	lw	a1,80(s10)
	li	a4,20480
	lla	a3,ispSetupPause
	addi	a4,a4,-2008
	sw	a1,-300(s0)
	sw	a3,-296(s0)
	add	a4,s1,a4
	lla	a1,ispGetOnlineParam
	lla	a3,ispUpdateOnlineParam
	sw	a1,-292(s0)
	sw	a3,-288(s0)
	sw	a4,-280(s0)
	lw	a4,1048(s9)
	add	s2,s2,s11
	lw	a5,-344(s0)
	lw	a4,52(a4)
	sw	a4,-276(s0)
	lw	a4,12(s10)
	sw	a4,-240(s0)
	lw	a4,-1464(s2)
	sw	a4,-232(s0)
	lw	a4,-1992(a5)
	beq	a4,zero,.L589
	lw	a4,-1984(a5)
	li	a5,2
	bgt	a4,a5,.L589
	sw	a2,-260(s0)
.L589:
	lw	a0,-340(s0)
	li	s2,4096
	add	s2,s1,s2
	call	vcsCreate
	sw	a0,-1512(s2)
	beq	a0,zero,.L647
	li	a5,20480
	mv	a1,a5
	lla	a3,h265Callback_checkBitstreamBufIsFull
	add	a5,s1,a5
	lla	a4,h265Callback_updateEncodeParamImmediately
	sw	a3,-1960(a5)
	sw	a4,-1956(a5)
	lla	a3,h265Callback_encodeDone
	lla	a4,h265Callback_ReturnHwStaticBuf
	addi	a1,a1,-1960
	sw	a3,-1952(a5)
	sw	a4,-1944(a5)
	add	a1,s1,a1
	mv	a2,s1
	call	vcsSetCallbackSubEnc
	lw	a5,-1532(s2)
	beq	a5,zero,.L588
	lw	a0,-348(s0)
	li	a5,3
	mv	a3,s4
	sw	a5,-1536(s2)
	mv	a2,s3
	mv	a1,s8
	call	vcuUtil_CreatFrameRegBuf
	lw	a2,-936(s2)
	lw	a1,-1452(s2)
	lw	a0,-1512(s2)
	call	vcsSetFrameRegBufSize
	li	a4,16384
	lw	a5,-1452(s2)
	add	a4,s1,a4
	lw	a3,688(a4)
	slli	a5,a5,1
	add	a5,a5,a3
	sw	a5,688(a4)
	j	.L588
.L647:
	lw	a4,0(s7)
	li	a5,6
	bgtu	a4,a5,.L633
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-713
	lla	a3,.LANCHOR0+240
	lla	a2,.LC1
	lla	a0,.LC66
	call	_printk
	lw	s11,300(sp)
	j	.L580
.L634:
	lw	s3,332(sp)
	lw	s4,328(sp)
	lw	s5,324(sp)
	lw	s8,312(sp)
	lw	s10,304(sp)
	lw	s11,300(sp)
	j	.L567
.L644:
	lw	a4,0(s7)
	li	a5,6
	bleu	a4,a5,.L648
	li	s2,-1
	j	.L567
.L642:
	sw	s3,332(sp)
	sw	s4,328(sp)
	sw	s5,324(sp)
	sw	s8,312(sp)
	sw	s10,304(sp)
	sw	s11,300(sp)
	call	__stack_chk_fail
.L648:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-861
	lla	a3,.LANCHOR0+240
	lla	a2,.LC1
	lla	a0,.LC58
	call	_printk
	li	s2,-1
	j	.L567
.L646:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-654
	lla	a3,.LANCHOR0+240
	lla	a2,.LC1
	lla	a0,.LC50
	call	_printk
	j	.L596
.L640:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	mv	a6,a3
	addi	a4,a4,-776
	lla	a3,.LANCHOR0+240
	lla	a2,.LC1
	lla	a0,.LC62
	call	_printk
	j	.L584
.L643:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-864
	lla	a3,.LANCHOR0+240
	lla	a2,.LC1
	lla	a0,.LC57
	call	_printk
	j	.L569
.L645:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	mv	a6,a5
	addi	a4,a4,-783
	mv	a5,a3
	lla	a2,.LC1
	lla	a3,.LANCHOR0+240
	lla	a0,.LC61
	call	_printk
	j	.L582
.L637:
	li	a4,4096
	li	a5,16384
	add	a4,s1,a4
	add	a5,s1,a5
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a7,-1532(a4)
	lw	a1,12(a3)
	lw	a5,1000(a5)
	lw	a6,60(s10)
	li	a4,4096
	addi	a4,a4,-822
	lla	a3,.LANCHOR0+240
	lla	a2,.LC1
	lla	a0,.LC60
	call	_printk
	j	.L575
	.size	E214_H265Init, .-E214_H265Init
	.section	.rodata.str1.4
	.align	2
.LC68:
	.string	"input_cfg_size = %d, nInputFrameRegBufCmdNum = %d"
	.align	2
.LC69:
	.string	"%s: %s <%s:%u>: Unsupported color format: %d\n"
	.align	2
.LC70:
	.string	"chID[%d], bReUseRegConf = %d, nCodingType = %d, %d, idx = %d"
	.align	2
.LC71:
	.string	"chID[%d], is bReUseRegConf = %d, nCodingType = %d, %d"
	.align	2
.LC72:
	.string	"nCurrFrmIdx:%d, codingType: %d, RtSliceQp: %d, updateFlag: %d, lambda[%d, %d, %d], deltaI:%d, deltaP: %d"
	.align	2
.LC74:
	.string	"frmIdx = %d, nLastISliceDistFrmNum = %d, lambdafactor: %d-%d-%d, curveVal = %d"
	.align	2
.LC75:
	.string	"F%d,%d finish Set"
	.align	2
.LC76:
	.string	"nNewCmdCnt = %d, nCurRegCnt = %d, diff = %d"
	.align	2
.LC77:
	.string	"crop %d %d %d %d"
	.text
	.align	1
	.type	h265RtUpdataFrameRegParam.isra.0, @function
h265RtUpdataFrameRegParam.isra.0:
	addi	sp,sp,-464
	sw	s0,456(sp)
	sw	s1,452(sp)
	addi	s0,sp,464
	sw	s2,448(sp)
	sw	s5,436(sp)
	sw	s7,428(sp)
	sw	s8,424(sp)
	sw	s11,412(sp)
	sw	ra,460(sp)
	sw	s3,444(sp)
	sw	s4,440(sp)
	sw	s6,432(sp)
	sw	s9,420(sp)
	sw	s10,416(sp)
	mv	s1,a0
	mv	s5,a1
	mv	s11,a2
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	addi	a0,s0,-320
	li	a2,252
	li	a1,0
	mv	s2,a3
	call	memset
	lw	a3,64(s5)
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s8)
	li	s7,4096
	addi	s7,s7,-1536
	sw	zero,-344(s0)
	sw	zero,-340(s0)
	sw	zero,-336(s0)
	sw	zero,-332(s0)
	sw	zero,-328(s0)
	sw	zero,-324(s0)
	li	a5,2
	sw	a3,-388(s0)
	add	s7,s1,s7
	bleu	a4,a5,.L822
.L650:
	li	a2,252
	li	a1,0
	addi	a0,s0,-320
	call	memset
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1048(a5)
	lw	a3,72(a4)
	sw	a3,-320(s0)
	beq	s2,zero,.L651
	lw	a2,1292(a5)
	li	a5,20480
	add	a5,s1,a5
	lw	a5,-2012(a5)
	li	a3,8192
	add	a3,s1,a3
	li	s3,16384
	sw	a5,-400(s0)
	lw	a5,4(a4)
	addi	s3,s3,1308
	lw	a3,-1316(a3)
	add	a1,s1,s3
	sw	a1,-396(s0)
	sw	a5,-404(s0)
	lbu	s6,332(a2)
	lw	a7,308(a2)
	lw	s9,20(a4)
	lw	s10,8(a4)
	lw	s3,24(a4)
	li	s4,0
	beq	a3,zero,.L652
	lw	a3,64(s2)
	li	s4,1
	bleu	s10,a3,.L823
.L652:
	li	a0,8192
	addi	a0,a0,-1832
	li	a2,256
	addi	a1,s2,80
	add	a0,s1,a0
	sw	a7,-392(s0)
	call	memcpy
	mv	a0,s1
	li	a1,0
	call	CommonRoiCfg
	lw	a3,112(s1)
	lw	t3,204(s1)
	lw	a0,152(s1)
	lw	a1,208(s1)
	lw	a2,212(s1)
	sw	a3,-132(s0)
	lw	a3,216(s1)
	sw	t3,-128(s0)
	sw	a0,-124(s0)
	lw	t3,220(s1)
	lw	a0,232(s1)
	sw	a1,-120(s0)
	sw	a2,-116(s0)
	lw	a1,236(s1)
	lw	a2,240(s1)
	sw	a3,-112(s0)
	lw	a3,244(s1)
	sw	t3,-108(s0)
	sw	a0,-104(s0)
	sw	a3,-92(s0)
	sw	a1,-100(s0)
	sw	a2,-96(s0)
	lw	a3,0(s8)
	lw	a7,-392(s0)
	bne	s4,zero,.L653
	li	a4,2
	bleu	a3,a4,.L654
.L656:
	lw	a3,20(s2)
	li	a4,16384
	add	a4,s1,a4
	sw	a3,1508(a4)
	bne	s6,zero,.L666
	lw	a7,24(s2)
.L666:
	li	a4,16384
	add	a4,s1,a4
	sw	a7,1512(a4)
	li	a3,3
	bleu	s3,a3,.L824
	addi	a5,s3,-6
	li	a3,1
	bgtu	a5,a3,.L672
	addi	a5,s10,15
	andi	a5,a5,-16
	mul	a5,a5,s9
	srli	a5,a5,1
	add	a5,a5,a7
	sw	a5,1516(a4)
.L673:
	li	a4,16384
	add	a4,s1,a4
	lw	a3,1508(a4)
	lw	a4,1620(a4)
	sw	a7,-312(s0)
	sw	a5,-308(s0)
	sw	a3,-316(s0)
	bne	a4,zero,.L825
.L680:
	li	s4,20480
	add	s4,s1,s4
	lw	a5,-1936(s4)
	lw	a1,8(s2)
	lw	a2,12(s2)
	lw	a5,16(a5)
	lw	a0,-1932(s4)
	jalr	a5
	lw	a5,-1936(s4)
	mv	s10,a0
	lw	a0,-1932(s4)
	lw	a5,4(a5)
	addi	a1,s0,-344
	jalr	a5
	lw	a0,-2012(s4)
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-1464(a5)
	beq	a5,zero,.L682
	lw	a2,372(s2)
	lw	a1,-396(s0)
	call	IspEisSkipStaleGyroFrame
	j	.L682
.L653:
	li	a4,20480
	add	a4,s1,a4
	lbu	a4,-712(a4)
	li	a5,8192
	add	s4,s1,a5
	lw	t4,-1308(s4)
	lw	t3,-1304(s4)
	lw	t5,-1300(s4)
	lw	s4,-1296(s4)
	beq	a4,zero,.L657
	li	a4,2
	bleu	a3,a4,.L658
.L659:
	mul	a4,t3,s9
	lw	a2,20(s2)
	li	a3,16384
	add	a3,s1,a3
	add	a4,a4,t4
	add	a4,a2,a4
	sw	a4,1508(a3)
	beq	s6,zero,.L668
.L667:
	li	a4,5
	bgtu	s3,a4,.L674
	li	a4,3
	bgtu	s3,a4,.L675
	li	a4,1
	bgtu	s3,a4,.L826
	srli	a5,t3,31
	add	a5,a5,t3
	srai	a5,a5,1
	mul	a5,a5,s9
	li	a4,16384
	add	a4,s1,a4
	add	a5,a5,t4
	add	a7,a7,a5
	sw	a7,1512(a4)
	sw	a7,1516(a4)
	mv	a5,a7
	j	.L673
.L651:
	li	a1,0
	li	a2,0
	bne	a3,zero,.L827
.L683:
	li	s2,20480
	add	s2,s1,s2
	lw	a5,-1936(s2)
	lw	a0,-1932(s2)
	lw	a5,16(a5)
	jalr	a5
	lw	a5,-1936(s2)
	mv	s10,a0
	lw	a0,-1932(s2)
	lw	a5,4(a5)
	addi	a1,s0,-344
	jalr	a5
.L682:
	lw	a4,0(s8)
	li	a5,2
	bleu	a4,a5,.L828
.L685:
	lw	a5,-336(s0)
	lw	a4,32(s5)
	beq	a4,a5,.L686
	lw	a3,-332(s0)
	li	a4,2
	bleu	a3,a4,.L686
	lw	a3,0(s8)
	bleu	a3,a4,.L829
.L687:
	addi	a5,a5,-1
	seqz	a5,a5
	slli	a5,a5,2
	add	a5,s1,a5
	li	s3,4096
	add	a5,a5,s3
	lw	s2,-1460(a5)
	lw	s4,-1476(a5)
	slli	s2,s2,2
	mv	a1,s2
	mv	a0,s4
	call	checkRegConfIsNull
	beq	a0,zero,.L830
.L686:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-1512(a5)
	li	a3,0
	li	a2,0
	mv	a1,s5
	call	vcsUpdateRegConfRT
.L688:
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,1796(a5)
	lw	s9,164(s5)
	bne	a5,zero,.L831
.L689:
	lw	a2,-340(s0)
	lw	a1,-344(s0)
	mv	a0,s1
	call	h265regConfig_setupAddr
	lw	a4,120(s1)
	li	a5,4096
	lw	a7,124(s1)
	lw	a6,160(s1)
	lw	a0,164(s1)
	lw	a1,176(s1)
	lw	a2,180(s1)
	lw	a3,184(s1)
	add	a5,s1,a5
	sw	a4,-208(s0)
	lw	a4,188(s1)
	lbu	a5,553(a5)
	sw	a7,-204(s0)
	sw	a6,-200(s0)
	sw	a0,-196(s0)
	sw	a1,-192(s0)
	sw	a2,-188(s0)
	sw	a3,-184(s0)
	sw	a4,-180(s0)
	beq	a5,zero,.L690
	lw	a0,236(s11)
.L691:
	li	a5,4096
	lw	a1,96(s1)
	lw	a2,172(s1)
	lw	a3,100(s1)
	lw	a4,200(s1)
	add	a5,s1,a5
	lbu	a5,556(a5)
	sw	a0,-176(s0)
	sw	a1,-172(s0)
	sw	a2,-168(s0)
	sw	a3,-164(s0)
	sw	a4,-160(s0)
	beq	a5,zero,.L692
	lw	a2,184(s11)
.L693:
	li	a5,4096
	lw	a3,448(s1)
	lw	a4,452(s1)
	add	a5,s1,a5
	lbu	a5,555(a5)
	sw	a2,-156(s0)
	sw	a3,-152(s0)
	sw	a4,-148(s0)
	beq	a5,zero,.L694
	lw	a2,132(s11)
.L695:
	li	a5,20480
	lw	a3,648(s1)
	lw	a4,652(s1)
	add	a5,s1,a5
	lw	a5,-1348(a5)
	sw	a2,-144(s0)
	sw	a3,-140(s0)
	sw	a4,-136(s0)
	beq	a5,zero,.L696
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-2032(a5)
	lw	a5,-1980(a5)
	sw	a4,-304(s0)
.L697:
	lw	a1,-388(s0)
	mv	a2,s9
	mv	a0,s7
	sw	a5,-300(s0)
	call	vcuUtil_GetSliceQpFromFrameRegParam
	li	a5,4096
	add	a5,s1,a5
	lw	t4,-336(s0)
	lw	a4,548(a5)
	sw	a0,-1416(a5)
	addi	s2,t4,-1
	lw	s3,108(s1)
	lw	s4,112(s1)
	lw	s6,504(s1)
	seqz	s2,s2
	beq	a4,zero,.L700
	li	a5,4
	beq	a4,a5,.L701
	li	a5,1
	beq	t4,a5,.L832
.L702:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,564(a5)
	li	a5,4
	mv	a1,s3
	mv	a2,s4
	mv	a3,s6
	ble	a0,a5,.L701
	li	a5,6
	beq	a4,a5,.L761
.L701:
	li	t1,6
	mv	t3,t1
	li	t5,0
.L762:
	lw	a4,0(s8)
	li	a5,2
	bleu	a4,a5,.L833
.L726:
	lw	a3,1284(s1)
	li	a5,4096
	sw	s3,-248(s0)
	sw	s4,-244(s0)
	sw	s6,-228(s0)
	sw	zero,-376(s0)
	add	a5,s1,a5
	sw	zero,-372(s0)
	sw	zero,-368(s0)
	sw	zero,-364(s0)
	sw	zero,-360(s0)
	sw	zero,-356(s0)
	sw	zero,-352(s0)
	sw	zero,-348(s0)
	lw	a4,-1416(a5)
	lw	a2,8(a3)
	lw	t1,8(s1)
	lw	a5,-304(s0)
	andi	a3,a4,63
	andi	t1,t1,-64
	sw	a2,-376(s0)
	lw	s2,4(s1)
	lw	s4,16(s1)
	lw	t6,44(s1)
	lw	t5,64(s1)
	lw	s3,256(s1)
	lw	s6,312(s1)
	lw	t3,336(s1)
	lw	t0,516(s1)
	lw	t4,520(s1)
	lw	a7,580(s1)
	or	t1,t1,a3
	beq	a5,zero,.L727
	lw	a5,-300(s0)
	bne	a5,zero,.L728
.L727:
	lw	a5,-376(s0)
	li	a3,-524288
	addi	a3,a3,-1
	and	a5,a5,a3
	sw	a5,-376(s0)
.L728:
	li	a5,16384
	add	a5,s1,a5
	lw	a3,1712(a5)
	beq	a3,zero,.L729
	lw	a3,1720(a5)
	beq	a3,zero,.L729
	lw	a5,1724(a5)
	bne	a5,zero,.L834
.L729:
	li	a5,8192
	add	a5,s1,a5
	lw	a3,-1316(a5)
	li	a5,1
	beq	a3,a5,.L835
.L730:
	li	a3,1
	bne	s10,zero,.L731
	lw	a3,-324(s0)
	andi	a3,a3,1
.L731:
	lw	a5,-328(s0)
	srli	a2,s4,16
	slli	a3,a3,6
	slli	a5,a5,7
	or	a5,a5,a3
	andi	a3,a2,63
	or	a5,a5,a3
	lw	a2,-336(s0)
	li	a3,-16711680
	andi	a5,a5,0xff
	addi	a3,a3,-1
	slli	a5,a5,16
	and	a3,s4,a3
	li	a1,1
	andi	a4,a4,0xff
	or	s4,a3,a5
	beq	a2,a1,.L836
	li	a3,16384
	add	a3,s1,a3
	li	a5,4096
	lbu	a2,64(a3)
	add	a5,s1,a5
	lbu	a0,605(a5)
	li	a1,20480
	add	a1,s1,a1
	sb	a4,-1352(a1)
	andi	a4,a2,1
	slli	a4,a4,8
	slli	a0,a0,5
	andi	s3,s3,-257
	andi	a0,a0,32
	li	a5,-4096
	or	s3,s3,a4
	andi	a4,s2,207
	or	a4,a4,a0
	and	a5,t3,a5
	li	a2,-117899264
	andi	s2,s2,-256
	ori	a5,a5,1170
	addi	a2,a2,-1800
	or	s2,s2,a4
	lbu	a1,305(a3)
	li	a4,-1224736768
	and	a2,s6,a2
	and	a4,a7,a4
	slli	a5,a5,16
	li	a0,-65536
	li	s6,67371008
	slli	a7,a7,8
	srli	a5,a5,16
	and	a0,t3,a0
	addi	s6,s6,1028
	srli	a7,a7,8
	or	t3,a0,a5
	or	s6,a2,s6
	or	a7,a7,a4
	beq	a1,zero,.L743
	lw	a5,336(a3)
	li	a4,511
	bgtu	a5,a4,.L837
	li	a4,16384
	add	a4,s1,a4
	lw	a4,328(a4)
	li	a3,511
	slli	a5,a5,12
	bgtu	a4,a3,.L838
.L745:
	or	a5,a5,a4
	li	a3,-6295552
	li	a4,6295552
	addi	a3,a3,511
	addi	a4,a4,-512
	and	a5,a5,a3
	and	a4,t4,a4
	or	t4,a5,a4
.L743:
	li	a5,20480
	add	a5,s1,a5
	sw	zero,-1356(a5)
.L734:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,548(a5)
	bne	a5,zero,.L746
	li	a5,6295552
	addi	a5,a5,-512
	li	a4,268566528
	and	a5,t4,a5
	addi	a4,a4,32
	or	t4,a5,a4
.L746:
	li	a5,16384
	add	a5,s1,a5
	lbu	a4,1032(a5)
	srli	a5,s2,8
	andi	a5,a5,242
	andi	a4,a4,1
	or	a5,a5,a4
	li	a3,-65536
	lw	a4,-156(s0)
	addi	a3,a3,255
	slli	a5,a5,8
	and	s2,s2,a3
	or	s2,s2,a5
	beq	a4,zero,.L747
	lw	a4,-336(s0)
	li	a5,1
	beq	a4,a5,.L748
.L747:
	li	a5,-33554432
	andi	a4,s3,248
	addi	a5,a5,-1
	andi	s3,s3,-256
	and	t5,t5,a5
	or	s3,s3,a4
.L749:
	lw	a5,-176(s0)
	bne	a5,zero,.L756
	slli	a4,t6,8
	li	a5,-184549376
	and	a5,t6,a5
	srli	a4,a4,8
	or	t6,a4,a5
.L756:
	lw	a4,-144(s0)
	li	a5,0
	beq	a4,zero,.L757
	srli	a5,s3,6
	andi	a5,a5,1
.L757:
	slli	a5,a5,6
	li	a4,20480
	andi	s3,s3,-65
	add	a4,s1,a4
	or	s3,s3,a5
	lw	a5,-376(s0)
	lw	a3,-1936(a4)
	sw	s3,-240(s0)
	li	s3,4096
	add	s3,s1,s3
	sw	s2,-268(s0)
	sw	t1,-264(s0)
	sw	s4,-260(s0)
	sw	t6,-256(s0)
	sw	t5,-252(s0)
	sw	t3,-232(s0)
	sw	t0,-224(s0)
	sw	t4,-220(s0)
	sw	a7,-212(s0)
	sw	a5,-272(s0)
	sw	s6,-236(s0)
	sw	zero,-216(s0)
	srli	a5,s2,14
	srli	s4,s4,22
	srli	s2,s2,15
	lw	a0,-1932(a4)
	lw	a1,-1416(s3)
	lw	a4,12(a3)
	andi	s4,s4,1
	andi	a5,a5,1
	andi	s2,s2,1
	xori	a5,a5,1
	xori	s4,s4,1
	xori	s2,s2,1
	sw	a5,-372(s0)
	addi	a3,s0,-360
	addi	a2,s0,-372
	sw	s4,-364(s0)
	sw	s2,-368(s0)
	jalr	a4
	li	a5,16384
	add	a5,s1,a5
	lw	a3,-356(s0)
	lw	t3,-360(s0)
	lw	t1,1040(a5)
	lw	a7,1044(a5)
	lw	a4,564(s3)
	lw	a5,-348(s0)
	lw	a6,-352(s0)
	lw	a2,-388(s0)
	sw	a3,584(s3)
	addi	a1,s0,-320
	mv	a0,s7
	sw	t3,580(s3)
	mv	a3,s9
	sw	a5,-284(s0)
	sw	zero,-276(s0)
	sb	zero,-280(s0)
	sw	t1,-292(s0)
	sw	a7,-288(s0)
	sw	a6,-296(s0)
	call	vcuUtil_RtUpdataFrameRegParam
	lw	a4,0(s8)
	li	a5,2
	mv	s1,a0
	bleu	a4,a5,.L839
.L758:
	bgeu	s9,s1,.L759
	sw	s1,164(s5)
.L759:
	lw	a5,-336(s0)
	sw	a5,32(s5)
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L840
	lw	ra,460(sp)
	lw	s0,456(sp)
	lw	s1,452(sp)
	lw	s2,448(sp)
	lw	s3,444(sp)
	lw	s4,440(sp)
	lw	s5,436(sp)
	lw	s6,432(sp)
	lw	s7,428(sp)
	lw	s8,424(sp)
	lw	s9,420(sp)
	lw	s10,416(sp)
	lw	s11,412(sp)
	addi	sp,sp,464
	jr	ra
.L700:
	lw	a4,564(a5)
	li	a5,4
	mv	a1,s3
	mv	a2,s4
	mv	a3,s6
	ble	a4,a5,.L701
.L761:
	li	a4,16384
	add	a5,s1,a4
	lbu	a0,685(a5)
	lbu	t5,684(a5)
	bne	a0,zero,.L841
	li	a5,1
	beq	t4,a5,.L842
	beq	t5,zero,.L713
	li	t1,4
	li	t3,3
.L709:
	slli	a4,s2,2
	li	a5,16384
	add	a4,s1,a4
	add	a4,a4,a5
	lw	a0,676(a4)
	lw	a5,668(a4)
	li	a6,8388608
	addi	a6,a6,-1
	lw	a7,660(a4)
	srli	a0,a0,1
	li	a3,-8388608
	and	a0,a0,a6
	and	a1,a0,a6
	and	a2,s4,a3
	srli	a5,a5,1
	or	a2,a2,a1
	and	a5,a5,a6
	slli	a7,a7,12
	li	a1,-1048576
	and	a3,s6,a3
	and	t0,a5,a6
	srli	a7,a7,12
	and	a1,s3,a1
	and	t6,a2,a6
	lw	a4,628(a4)
	or	a3,a3,t0
	or	a1,a1,a7
	bne	t6,a6,.L714
	mv	a0,t6
.L714:
	li	a6,8388608
	addi	a6,a6,-1
	li	a7,-8388608
	and	a2,a2,a7
	and	a0,a0,a6
	and	a7,a3,a6
	or	a2,a2,a0
	bne	a7,a6,.L715
	mv	a5,a7
.L715:
	slli	a5,a5,9
	li	a6,-8388608
	li	a0,16384
	srli	a5,a5,9
	and	a3,a3,a6
	add	a0,s1,a0
	or	a3,a3,a5
	sb	zero,684(a0)
.L710:
	li	a5,1
	beq	t4,a5,.L712
.L716:
	li	a5,20480
	add	a5,s1,a5
	lbu	a6,-1352(a5)
	lbu	a0,-1351(a5)
	sub	a5,a6,t3
	bge	a5,a4,.L720
	mv	a5,a4
.L720:
	add	a6,a6,t3
	ble	a5,a6,.L721
	mv	a5,a6
.L721:
	sub	a4,a0,t1
	bge	a5,a4,.L722
	mv	a5,a4
.L722:
	add	a0,a0,t1
	mv	a4,a5
	bgt	a5,a0,.L820
.L717:
	not	a5,a4
	srai	a5,a5,31
	and	a5,a4,a5
	li	a0,51
	li	a4,4096
	add	a4,s1,a4
	ble	a5,a0,.L725
	mv	a5,a0
.L725:
	sw	a5,-1416(a4)
	mv	s3,a1
	mv	s4,a2
	mv	s6,a3
	j	.L762
.L690:
	lw	a0,60(s1)
	j	.L691
.L696:
	li	a4,16384
	add	a4,s1,a4
	lw	a3,528(a4)
	beq	a3,zero,.L698
	lw	a4,552(a4)
	beq	a4,zero,.L698
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,558(a5)
	beq	a5,zero,.L699
	lw	a4,28(s11)
	lw	a5,80(s11)
	sw	a4,-304(s0)
	j	.L697
.L698:
	sw	zero,-304(s0)
	j	.L697
.L694:
	lw	a2,480(s1)
	j	.L695
.L692:
	lw	a2,252(s1)
	j	.L693
.L836:
	li	a3,20480
	add	a3,s1,a3
	li	a5,16384
	lw	a6,-1356(a3)
	sb	a4,-1351(a3)
	add	a4,s1,a5
	lbu	a2,65(a4)
	li	a5,-4096
	add	a1,a6,a1
	and	a5,t3,a5
	sw	a1,-1356(a3)
	andi	a2,a2,1
	li	a3,-117899264
	slli	a2,a2,8
	ori	a5,a5,585
	addi	a3,a3,-1800
	andi	s3,s3,-257
	lbu	a0,305(a4)
	and	a3,s6,a3
	slli	a5,a5,16
	li	t2,-65536
	li	s6,16908288
	or	s3,s3,a2
	andi	a2,s2,207
	srli	a5,a5,16
	and	t3,t3,t2
	addi	s6,s6,772
	ori	a2,a2,16
	andi	s2,s2,-256
	sw	a6,-396(s0)
	or	t3,t3,a5
	or	s6,a3,s6
	or	s2,s2,a2
	beq	a0,zero,.L734
	li	a5,4096
	add	a5,s1,a5
	lw	a0,332(a4)
	lw	a2,564(a5)
	li	a3,3
	sw	a0,-392(s0)
	lw	a5,324(a4)
	lw	t2,340(a4)
	ble	a2,a3,.L735
	lw	s10,356(a4)
	bgtu	a1,s10,.L769
	lw	a4,344(a4)
	sw	t4,-440(s0)
	sw	t3,-436(s0)
	mv	a0,a4
	sw	t1,-432(s0)
	sw	t5,-428(s0)
	sw	a7,-424(s0)
	sw	t2,-420(s0)
	sw	a5,-416(s0)
	sw	t0,-412(s0)
	sw	t6,-408(s0)
	sw	a4,-404(s0)
	call	__floatunsisf
	mv	a3,a0
	lw	a0,.LC28
	mv	a1,a3
	sw	a3,-400(s0)
	call	__subsf3
	mv	a3,a0
	addi	a0,s10,-1
	mv	s10,a3
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s10
	call	__divsf3
	lw	a6,-396(s0)
	mv	s10,a0
	mv	a0,a6
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s10
	call	__mulsf3
	lw	a1,-400(s0)
	call	__addsf3
	call	__fixsfsi
	li	a3,100
	lw	a4,-404(s0)
	lw	t6,-408(s0)
	lw	t0,-412(s0)
	lw	a5,-416(s0)
	lw	t2,-420(s0)
	lw	a7,-424(s0)
	lw	t5,-428(s0)
	lw	t1,-432(s0)
	lw	t3,-436(s0)
	lw	t4,-440(s0)
	bge	a0,a3,.L737
	mv	a0,a3
.L737:
	bleu	a4,a0,.L738
	sw	t4,-432(s0)
	sw	t3,-428(s0)
	sw	t1,-424(s0)
	sw	t5,-420(s0)
	sw	a7,-416(s0)
	sw	t2,-412(s0)
	sw	a5,-408(s0)
	sw	t0,-404(s0)
	sw	t6,-396(s0)
	call	__floatunsisf
	lw	t4,-432(s0)
	lw	t3,-428(s0)
	lw	t1,-424(s0)
	lw	t5,-420(s0)
	lw	a7,-416(s0)
	lw	t2,-412(s0)
	lw	a5,-408(s0)
	lw	t0,-404(s0)
	lw	t6,-396(s0)
	sw	a0,-400(s0)
.L738:
	lw	a0,-400(s0)
	sw	t4,-440(s0)
	sw	t3,-436(s0)
	sw	t1,-432(s0)
	sw	t5,-428(s0)
	sw	a7,-424(s0)
	sw	t0,-420(s0)
	sw	t6,-416(s0)
	sw	t2,-408(s0)
	sw	a5,-396(s0)
	call	__extendsfdf2
	lw	a5,-396(s0)
	mv	a4,a0
	sw	a4,-396(s0)
	mv	a0,a5
	mv	s10,a1
	call	__floatunsidf
	lw	a2,-396(s0)
	mv	a3,s10
	sw	s10,-404(s0)
	call	__muldf3
	lla	s10,.LC73
	lw	a2,0(s10)
	lw	a3,4(s10)
	call	__divdf3
	call	__fixunsdfsi
	lw	t2,-408(s0)
	mv	a5,a0
	sw	a5,-412(s0)
	mv	a0,t2
	call	__floatunsidf
	lw	a2,-396(s0)
	lw	a3,-404(s0)
	call	__muldf3
	lw	a2,0(s10)
	lw	a3,4(s10)
	call	__divdf3
	call	__fixunsdfsi
	mv	t2,a0
	lw	a0,-392(s0)
	sw	t2,-408(s0)
	call	__floatunsidf
	lw	a2,-396(s0)
	lw	a3,-404(s0)
	call	__muldf3
	lw	a2,0(s10)
	lw	a3,4(s10)
	call	__divdf3
	call	__fixunsdfsi
	lw	t2,-408(s0)
	lw	a5,-412(s0)
	lw	t6,-416(s0)
	sw	a0,-392(s0)
	lw	t0,-420(s0)
	lw	a7,-424(s0)
	lw	t5,-428(s0)
	lw	t1,-432(s0)
	lw	t3,-436(s0)
	lw	t4,-440(s0)
	j	.L736
.L835:
	li	a5,16384
	add	a5,s1,a5
	lw	a5,1540(a5)
	bne	a5,zero,.L730
	li	a1,16384
	li	a0,8192
	addi	a1,a1,1308
	addi	a0,a0,-1308
	add	a1,s1,a1
	add	a0,s1,a0
	addi	a3,s0,-376
	addi	a2,s0,-320
	sw	t4,-416(s0)
	sw	t3,-412(s0)
	sw	t1,-408(s0)
	sw	t5,-404(s0)
	sw	a7,-400(s0)
	sw	t0,-396(s0)
	sw	t6,-392(s0)
	call	update_crop_reg_param
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1416(a5)
	lw	t4,-416(s0)
	lw	t3,-412(s0)
	lw	t1,-408(s0)
	lw	t5,-404(s0)
	lw	a7,-400(s0)
	lw	t0,-396(s0)
	lw	t6,-392(s0)
	j	.L730
.L831:
	lw	a1,-336(s0)
	mv	a0,s1
	addi	a1,a1,-1
	seqz	a1,a1
	call	CommonLbcBufOstCfg
	j	.L689
.L830:
	beq	s4,zero,.L686
	addi	s6,s3,-1436
	add	s6,s1,s6
	mv	a0,s6
	call	mutex_lock
	add	s3,s1,s3
	lw	a0,-1512(s3)
	mv	a3,s2
	mv	a2,s4
	mv	a1,s5
	call	vcsUpdateRegConfRT
	mv	a0,s6
	call	mutex_unlock
	j	.L688
.L841:
	slli	a5,s2,3
	add	a5,s1,a5
	add	a5,a5,a4
	lw	t3,636(a5)
	lw	t1,640(a5)
	bne	t5,zero,.L709
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1416(a5)
	j	.L710
.L838:
	mv	a4,a3
	j	.L745
.L837:
	mv	a5,a4
	li	a4,16384
	add	a4,s1,a4
	lw	a4,328(a4)
	li	a3,511
	slli	a5,a5,12
	bleu	a4,a3,.L745
	j	.L838
.L842:
	bne	t5,zero,.L767
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1416(a5)
	li	t1,6
	mv	t3,t1
.L712:
	li	a0,20480
	add	a0,s1,a0
	lw	a5,-1356(a0)
	li	a6,2
	bgtu	a5,a6,.L716
	lbu	a0,-1352(a0)
	addi	a5,a5,3
	add	a5,a5,a0
	bgeu	a4,a5,.L717
	addi	a5,a0,-2
	bge	a5,a4,.L718
	mv	a5,a4
.L718:
	addi	a0,a0,6
	mv	a4,a5
	ble	a5,a0,.L717
.L820:
	mv	a4,a0
	j	.L717
.L824:
	li	a3,1
	bleu	s3,a3,.L672
	addi	a5,s10,15
	andi	a5,a5,-16
	mul	a5,a5,s9
	srli	a5,a5,2
	add	a5,a5,a7
	sw	a5,1516(a4)
	j	.L673
.L823:
	lw	a4,60(s2)
	sgtu	s4,a5,a4
	j	.L652
.L657:
	li	a4,2
	bleu	a3,a4,.L843
.L660:
	srai	a4,t3,31
	andi	a4,a4,7
	add	a4,a4,t3
	srai	a4,a4,3
	mul	a4,a4,s9
	srai	a3,t4,31
	andi	a3,a3,15
	lw	a1,20(s2)
	add	a3,a3,t4
	andi	a3,a3,-16
	li	a2,16384
	add	a2,s1,a2
	slli	a4,a4,3
	add	a4,a4,a3
	add	a4,a1,a4
	sw	a4,1508(a2)
	bne	s6,zero,.L667
.L668:
	lw	a7,24(s2)
	j	.L667
.L834:
	lw	a5,-376(s0)
	li	a3,524288
	or	a5,a5,a3
	sw	a5,-376(s0)
	j	.L729
.L825:
	lw	a0,-400(s0)
	lw	a1,-396(s0)
	mv	a2,s2
	call	ProcessIspbeEmbedInfo
	j	.L680
.L748:
	li	s10,4096
	add	s10,s1,s10
	lbu	a5,556(s10)
	beq	a5,zero,.L750
	lbu	a5,364(s11)
	beq	a5,zero,.L749
	srli	a4,a5,1
	srai	a1,a5,1
	srli	a2,a5,1
	andi	a4,a4,2
	andi	a1,a1,1
	andi	a2,a2,4
	or	a4,a4,a1
	or	a4,a4,a2
	andi	a2,s3,248
	or	a4,a2,a4
	li	a6,-33554432
	lbu	a2,365(s11)
	andi	a5,a5,1
	addi	a6,a6,-1
	slli	a5,a5,25
	andi	s3,s3,-256
	and	a6,t5,a6
	or	s3,s3,a4
	or	t5,a6,a5
	beq	a2,zero,.L749
	srli	a4,s2,8
	ori	a4,a4,-64
	lbu	a2,366(s11)
	andi	a4,a4,0xff
	and	a5,s2,a3
	slli	a4,a4,8
	or	s2,a5,a4
	beq	a2,zero,.L749
	li	a5,20480
	lw	a4,0(s8)
	add	a5,s1,a5
	sb	zero,-1635(a5)
	li	a5,2
	bgtu	a4,a5,.L749
	sw	t4,-416(s0)
	sw	t3,-412(s0)
	sw	t5,-408(s0)
	sw	t1,-404(s0)
	sw	a7,-400(s0)
	sw	t0,-396(s0)
	sw	t6,-392(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,936
	lla	a3,.LANCHOR0+256
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a2,564(s10)
	lw	a1,568(s10)
	lla	a0,.LC75
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	t5,-408(s0)
	lw	t6,-392(s0)
	lw	t0,-396(s0)
	lw	a7,-400(s0)
	lw	t1,-404(s0)
	lw	t3,-412(s0)
	lw	t4,-416(s0)
	j	.L749
.L827:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	a2,a1
	mv	a1,a0
	j	.L683
.L832:
	li	a3,20480
	add	a3,s1,a3
	lw	a5,-1356(a3)
	li	a2,2
	bgtu	a5,a2,.L703
	lbu	a3,-1352(a3)
	addi	a5,a5,3
	add	a5,a5,a3
	bgeu	a0,a5,.L703
	addi	a5,a3,-2
	bge	a5,a0,.L704
	mv	a5,a0
.L704:
	addi	a3,a3,6
	mv	a0,a5
	ble	a5,a3,.L703
	mv	a0,a3
.L703:
	not	a5,a0
	srai	a5,a5,31
	and	a0,a0,a5
	li	a3,51
	li	a5,4096
	add	a5,s1,a5
	ble	a0,a3,.L707
	mv	a0,a3
.L707:
	sw	a0,-1416(a5)
	j	.L702
.L672:
	li	a5,16384
	add	a5,s1,a5
	sw	a7,1516(a5)
	mv	a5,a7
	j	.L673
.L735:
	lw	a4,-392(s0)
	slli	a5,a5,1
	slli	t2,t2,1
	slli	a4,a4,1
	sw	a4,-392(s0)
	lw	a4,.LC67
	sw	a4,-400(s0)
.L736:
	mv	s10,a5
	li	a5,511
	bleu	s10,a5,.L739
	mv	s10,a5
.L739:
	li	a5,511
	bleu	t2,a5,.L740
	mv	t2,a5
.L740:
	lw	a5,-392(s0)
	li	a4,511
	bleu	a5,a4,.L741
	mv	a5,a4
.L741:
	slli	a4,t2,12
	slli	a3,s10,23
	or	a4,a4,a5
	or	a4,a4,a3
	li	a2,-6295552
	li	a3,6295552
	lw	a1,0(s8)
	addi	a2,a2,511
	addi	a3,a3,-512
	and	a4,a4,a2
	and	a3,t4,a3
	li	a2,2
	or	t4,a4,a3
	bgtu	a1,a2,.L734
	sw	t4,-428(s0)
	sw	t3,-424(s0)
	sw	t1,-420(s0)
	sw	t5,-416(s0)
	sw	a7,-412(s0)
	sw	t0,-396(s0)
	sw	t6,-392(s0)
	sw	a5,-408(s0)
	sw	t2,-404(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	lla	a3,.LANCHOR0+256
	li	a4,881
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a0,-400(s0)
	call	__fixsfsi
	li	a3,20480
	li	a4,4096
	lw	t2,-404(s0)
	add	a3,s1,a3
	add	a4,s1,a4
	lw	a2,-1356(a3)
	lw	a1,564(a4)
	lw	a5,-408(s0)
	mv	a6,a0
	mv	a4,t2
	mv	a3,s10
	lla	a0,.LC74
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	t6,-392(s0)
	lw	t0,-396(s0)
	lw	a7,-412(s0)
	lw	t5,-416(s0)
	lw	t1,-420(s0)
	lw	t3,-424(s0)
	lw	t4,-428(s0)
	j	.L734
.L750:
	li	a5,20480
	add	a5,s1,a5
	lbu	a4,-1751(a5)
	beq	a4,zero,.L749
	slli	a4,t5,6
	bge	a4,zero,.L749
	sb	zero,-1635(a5)
	j	.L749
.L674:
	addi	a3,s3,-6
	li	a2,1
	bgtu	a3,a2,.L844
	addi	a5,s10,15
	andi	a5,a5,-16
	srli	a4,s9,1
	mul	a5,a5,s9
	srli	a3,t4,31
	add	a3,a3,t4
	srai	a3,a3,1
	li	a2,16384
	add	a2,s1,a2
	mul	a4,a4,t3
	srli	a5,a5,1
	add	a4,a4,a3
	add	a5,a5,a4
	add	a5,a7,a5
	add	a7,a7,a4
	sw	a5,1516(a2)
	sw	a7,1512(a2)
	j	.L673
.L826:
	addi	a5,s10,15
	andi	a5,a5,-16
	srli	a3,t3,31
	mul	a5,a5,s9
	add	a3,a3,t3
	srli	t1,s9,1
	srai	a3,a3,1
	srli	a4,t4,31
	add	a4,a4,t4
	srai	a4,a4,1
	li	a2,16384
	add	a2,s1,a2
	mul	a3,a3,t1
	srli	a5,a5,2
	add	a5,a5,a4
	add	a5,a5,a3
	add	a4,a4,a3
	add	a5,a7,a5
	add	a7,a7,a4
	sw	a5,1516(a2)
	sw	a7,1512(a2)
	j	.L673
.L699:
	lw	a4,1960(s1)
	lw	a5,2012(s1)
	sw	a4,-304(s0)
	j	.L697
.L713:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1416(a5)
	li	t1,4
	li	t3,3
	li	t5,0
	j	.L716
.L844:
	lw	a3,0(s8)
	bleu	a3,a4,.L845
.L679:
	li	a5,16384
	add	a5,s1,a5
	sw	zero,1516(a5)
	sw	zero,1512(a5)
	li	a7,0
	li	a5,0
	j	.L673
.L675:
	mul	t3,t3,s9
	li	a5,16384
	add	a5,s1,a5
	add	t3,t3,t4
	add	a7,a7,t3
	sw	a7,1512(a5)
	sw	a7,1516(a5)
	mv	a5,a7
	j	.L673
.L769:
	lw	a4,.LC67
	sw	a4,-400(s0)
	j	.L736
.L767:
	li	t1,6
	mv	t3,t1
	j	.L709
.L840:
	call	__stack_chk_fail
.L845:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	mv	a5,s3
	li	a4,557
	lla	a3,.LANCHOR0+284
	lla	a2,.LC1
	lla	a0,.LC69
	call	_printk
	j	.L679
.L843:
	lw	a5,-404(s0)
	sub	a5,a5,t4
	bleu	a5,t5,.L661
	mv	a5,t5
.L661:
	li	a4,8
	div	a5,a5,a4
	sub	a4,s10,t3
	slli	t5,a5,3
	bleu	a4,s4,.L662
	mv	a4,s4
.L662:
	li	a3,8
	div	a4,a4,a3
	slli	s4,a4,3
.L658:
	sw	a7,-408(s0)
	sw	t3,-404(s0)
	sw	t4,-412(s0)
	sw	t5,-392(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	lla	a3,.LANCHOR0+284
	li	a4,490
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	t4,-412(s0)
	lw	t5,-392(s0)
	lw	t3,-404(s0)
	mv	a4,s4
	mv	a1,t4
	mv	a2,t3
	mv	a3,t5
	lla	a0,.LC77
	sw	t4,-392(s0)
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	li	a4,20480
	add	a4,s1,a4
	lbu	a4,-712(a4)
	lw	t4,-392(s0)
	lw	t3,-404(s0)
	lw	a7,-408(s0)
	bne	a4,zero,.L659
	j	.L660
.L839:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,996
	lla	a3,.LANCHOR0+256
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	sub	a3,s1,s9
	mv	a2,s9
	mv	a1,s1
	lla	a0,.LC76
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L758
.L654:
	sw	a7,-392(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	lla	a3,.LANCHOR0+284
	li	a4,490
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	li	a4,0
	li	a3,0
	li	a2,0
	li	a1,0
	lla	a0,.LC77
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a7,-392(s0)
	j	.L656
.L828:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,697
	lla	a3,.LANCHOR0+256
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	li	a5,4096
	add	a5,s1,a5
	lw	a5,564(a5)
	lw	a4,-336(s0)
	lw	a3,32(s5)
	lw	a2,28(s5)
	lw	a1,0(s5)
	lla	a0,.LC70
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L685
.L829:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,711
	lla	a3,.LANCHOR0+256
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a4,-336(s0)
	lw	a3,32(s5)
	lw	a2,28(s5)
	lw	a1,0(s5)
	lla	a0,.LC71
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,-336(s0)
	j	.L687
.L822:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,670
	lla	a3,.LANCHOR0+256
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a1,164(s5)
	addi	a2,s7,76
	lla	a0,.LC68
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L650
.L833:
	sw	t4,-404(s0)
	sw	t1,-400(s0)
	sw	t3,-396(s0)
	sw	t5,-392(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,632
	lla	a3,.LANCHOR0+312
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	slli	a5,s2,2
	add	a5,s1,a5
	li	a3,16384
	li	a4,4096
	add	a5,a5,a3
	add	a4,s1,a4
	lw	t5,-392(s0)
	lw	t4,-404(s0)
	lw	t1,-400(s0)
	lw	t3,-396(s0)
	lw	a7,668(a5)
	lw	a6,676(a5)
	lw	a3,-1416(a4)
	lw	a1,564(a4)
	lw	a5,660(a5)
	mv	a4,t5
	mv	a2,t4
	sw	t1,4(sp)
	sw	t3,0(sp)
	lla	a0,.LC72
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L726
	.size	h265RtUpdataFrameRegParam.isra.0, .-h265RtUpdataFrameRegParam.isra.0
	.section	.rodata.str1.4
	.align	2
.LC78:
	.string	"%s: %s <%s:%u>: had no empty queue, replace the valid queue\n"
	.align	2
.LC79:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not find pEmptyHwStaticBufNode\033[0m\n"
	.align	2
.LC80:
	.string	"here: you should update hw-static-buf to frame-reg-conf"
	.text
	.align	1
	.type	h265Callback_updateEncodeParamImmediately, @function
h265Callback_updateEncodeParamImmediately:
	addi	sp,sp,-32
	sw	s1,20(sp)
	li	s1,4096
	addi	s1,s1,-1328
	add	s1,a0,s1
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	addi	s0,sp,32
	mv	s3,a0
	mv	a0,s1
	mv	s6,a1
	mv	s5,a2
	call	mutex_lock
	addi	a0,s1,844
	call	HwStaticBuf_dequeue
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	mv	s2,a0
	beq	a0,zero,.L856
.L847:
	li	a0,4096
	addi	a0,a0,-480
	mv	a1,s2
	add	a0,s3,a0
	call	HwStaticBuf_enqueue
	mv	a0,s1
	call	mutex_unlock
	mv	a3,s5
	mv	a2,s2
	mv	a1,s6
	mv	a0,s3
	call	h265RtUpdataFrameRegParam.isra.0
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L851
	li	a0,0
	j	.L846
.L856:
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L857
.L848:
	li	a0,4096
	addi	a0,a0,-476
	add	a0,s3,a0
	call	HwStaticBuf_dequeue
	mv	s2,a0
	bne	a0,zero,.L847
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L858
.L849:
	mv	a0,s1
	call	mutex_unlock
	li	a0,-1
.L846:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	addi	sp,sp,32
	jr	ra
.L858:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1271
	lla	a3,.LANCHOR0+332
	lla	a2,.LC1
	lla	a0,.LC79
	call	_printk
	j	.L849
.L851:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1284
	lla	a3,.LANCHOR0+332
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC80
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	li	a0,0
	j	.L846
.L857:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1267
	lla	a3,.LANCHOR0+332
	lla	a2,.LC1
	lla	a0,.LC78
	call	_printk
	j	.L848
	.size	h265Callback_updateEncodeParamImmediately, .-h265Callback_updateEncodeParamImmediately
	.section	.rodata.str1.4
	.align	2
.LC81:
	.string	"LastFrmPlatMad : %d"
	.text
	.align	1
	.type	h265CalLastFramePlatAreaMad, @function
h265CalLastFramePlatAreaMad:
	addi	sp,sp,-160
	sw	s0,152(sp)
	addi	s0,sp,160
	sw	s2,144(sp)
	sw	s3,140(sp)
	sw	ra,156(sp)
	addi	s3,s0,-132
	mv	s2,a0
	li	a2,96
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	mv	a0,s3
	li	a1,0
	call	memset
	li	a5,4096
	add	a5,s2,a5
	lw	a4,564(a5)
	sw	zero,-152(s0)
	sw	zero,-148(s0)
	sw	zero,-144(s0)
	sw	zero,-140(s0)
	sw	zero,-136(s0)
	beq	a4,zero,.L859
	sw	s4,136(sp)
	sw	s1,148(sp)
	sw	s5,132(sp)
	lw	a3,-360(a5)
	mv	s4,s3
	mv	a4,s3
	addi	a3,a3,2
	li	a5,1
	li	a1,13
.L861:
	lhu	a2,0(a3)
	sw	a5,0(a4)
	addi	a5,a5,1
	sw	a2,4(a4)
	addi	a3,a3,2
	addi	a4,a4,8
	bne	a5,a1,.L861
	lla	s1,kmalloc_caches
	lw	a0,12(s1)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,8
	call	kmalloc_trace
	addi	a1,s3,88
.L862:
	mv	a5,s3
.L864:
	lw	a3,12(a5)
	lw	a2,4(a5)
	mv	a4,a5
	addi	a5,a5,8
	sub	a3,a3,a2
	bgt	a3,zero,.L892
	bne	a1,a5,.L864
.L896:
	addi	a1,a1,-8
	bne	s3,a1,.L862
	beq	a0,zero,.L866
	call	kfree
.L866:
	lw	a2,-132(s0)
	lw	a7,-128(s0)
	addi	a6,s3,32
	sw	a2,-152(s0)
	srai	a7,a7,2
	li	a1,1
	addi	s5,s0,-152
	li	a0,6
.L868:
	lw	a3,8(s4)
	sub	a5,a3,a2
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	bgt	a5,a0,.L867
	lw	a5,12(s4)
	bge	a7,a5,.L867
	slli	a5,a1,2
	add	a5,s5,a5
	addi	a1,a1,1
	sw	a3,0(a5)
	andi	a1,a1,0xff
.L867:
	addi	s4,s4,8
	bne	a6,s4,.L868
	lw	a0,12(s1)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,4
	call	kmalloc_trace
	addi	s1,s0,-136
.L869:
	mv	a5,s5
.L871:
	lw	a3,4(a5)
	lw	a4,0(a5)
	sub	a2,a3,a4
	ble	a2,zero,.L870
	sw	a4,0(a0)
	sw	a3,0(a5)
	sw	a4,4(a5)
.L870:
	addi	a5,a5,4
	bne	s1,a5,.L871
	addi	s1,s1,-4
	bne	s5,s1,.L869
	beq	a0,zero,.L873
	call	kfree
.L873:
	li	a5,0
	li	a3,5
.L874:
	lw	a4,0(s1)
	beq	a4,zero,.L893
	addi	a5,a5,1
	andi	a5,a5,0xff
	addi	s1,s1,4
	bne	a5,a3,.L874
	li	a5,2
.L875:
	slli	a5,a5,3
	add	s3,s3,a5
	lw	a5,0(s3)
	li	a3,4096
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	addi	a5,a5,3
	srai	a5,a5,2
	add	s2,s2,a3
	sb	a5,1673(s2)
	li	a5,2
	bleu	a4,a5,.L894
	lw	s1,148(sp)
	lw	s4,136(sp)
	lw	s5,132(sp)
.L859:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L895
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	addi	sp,sp,160
	jr	ra
.L892:
	lw	a6,0(a5)
	lw	a3,0(a4)
	sw	a2,4(a0)
	sw	a6,0(a4)
	lw	a6,4(a5)
	sw	a3,0(a0)
	sw	a6,4(a4)
	sw	a3,0(a5)
	sw	a2,4(a5)
	bne	a1,a5,.L864
	j	.L896
.L893:
	srli	a5,a5,1
	j	.L875
.L895:
	sw	s1,148(sp)
	sw	s4,136(sp)
	sw	s5,132(sp)
	call	__stack_chk_fail
.L894:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1842
	lla	a3,.LANCHOR0+376
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lbu	a1,1673(s2)
	lla	a0,.LC81
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s1,148(sp)
	lw	s4,136(sp)
	lw	s5,132(sp)
	j	.L859
	.size	h265CalLastFramePlatAreaMad, .-h265CalLastFramePlatAreaMad
	.section	.rodata.str1.4
	.align	2
.LC83:
	.string	"SwCrop left %d top %d width %d height %d"
	.align	2
.LC84:
	.string	"HwCrop left %d top %d width %d height %d"
	.align	2
.LC85:
	.string	"%s: %s <%s:%u>: \033[40;31mhave no valid HwStaticBuf\033[0m\n"
	.align	2
.LC86:
	.string	"Frm[%d], SmartEncEn: %d"
	.align	2
.LC87:
	.string	"Frm[%d], ThumbEn: %d, ThumbAddr: %x"
	.align	2
.LC88:
	.string	"bcrop %d %d %d %d %d"
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: pCurBufferInfo = %p\n"
	.align	2
.LC90:
	.string	"ColMvWrBuf[%d]"
	.align	2
.LC91:
	.string	"%s: %s <%s:%u>: \033[40;31m%s palloc failed!\n\033[0m\n"
	.align	2
.LC92:
	.string	"QpMadSseBuf[%d]"
	.align	2
.LC93:
	.string	"%s: %s <%s:%u>: \033[40;31mRefRecColMv[%d].pAddrVir is NULL!\033[0m\n"
	.align	2
.LC94:
	.string	"%s: %s <%s:%u>: \033[40;31mmQpMadSseOut.pAddrVir is NULL!\033[0m\n"
	.align	2
.LC95:
	.string	"pMvBufInfo size: %d, pMbBufInfo size: %d, step(%d, %d)"
	.align	2
.LC96:
	.string	"nCtuHeight : %d, nCtuWidth : %d, nMbWxh(%d, %d)"
	.align	2
.LC97:
	.string	"frameIdx:%d, ctux_y(%d,%d), nCtuIdx:%d, Nidx: %d, Zidx: %d, HorMv:%d, VerMv:%d, Intra:%d, ResiMad:%d, Qp:%d, Move:%d, Mad:%d, Sse:%d"
	.align	2
.LC98:
	.string	"frameIdx:%d, mb(%d,%d), nCtuIdx:%d, nMbIdx: %d"
	.align	2
.LC99:
	.string	"nLineNum:%d, nTabY:%d, nTabX:%d, nTabIdx:%d"
	.align	2
.LC102:
	.string	"nFrmCnt: %d, nLastFrmSliceType: %d, sliceType: %d"
	.align	2
.LC103:
	.string	"SaoLumaLambdaFactor: %d, SaoChromaLambdaFactor: %d"
	.align	2
.LC104:
	.string	"%s: %s <%s:%u>: smartEncCuMapInfo is NULL!\n"
	.align	2
.LC105:
	.string	"%s: %s <%s:%u>: MapInput.pAddrVir is NULL!\n"
	.align	2
.LC106:
	.string	"MapBuf[%d]"
	.align	2
.LC107:
	.string	"F%d,%d finish Cfg"
	.align	2
.LC108:
	.string	"%s: %s <%s:%u>: p_map_info is NULL!\n"
	.align	2
.LC109:
	.string	"%s: %s <%s:%u>: F%d before trigger ve start\n"
	.align	2
.LC110:
	.string	"ve-top"
	.align	2
.LC111:
	.string	"ve-encpp"
	.align	2
.LC112:
	.string	"ve-ahb0"
	.align	2
.LC113:
	.string	"ve-ahb1"
	.align	2
.LC114:
	.string	"ve-ahb2"
	.align	2
.LC115:
	.string	"%s: %s <%s:%u>: F%d before trigger ve finish\n"
	.align	2
.LC116:
	.string	"%s: %s <%s:%u>: \033[40;31mh265 encoder wait interrupt overtime S, curr_frm_idx = %d\033[0m\n"
	.align	2
.LC117:
	.string	"%s: %s <%s:%u>: \033[40;31mh265 encoder wait interrupt overtime F, curr_frm_idx = %d\033[0m\n"
	.text
	.align	1
	.globl	E214_H265EncFrame
	.type	E214_H265EncFrame, @function
E214_H265EncFrame:
	addi	sp,sp,-432
	sw	s1,420(sp)
	li	s1,4096
	sw	ra,428(sp)
	sw	s0,424(sp)
	sw	s7,396(sp)
	sw	s9,388(sp)
	sw	s10,384(sp)
	addi	s0,sp,432
	add	s1,a0,s1
	sw	s2,416(sp)
	sw	s3,412(sp)
	lw	a4,16(s1)
	lw	a5,20(s1)
	lw	a3, 736(tp)
	sw	a3, -68(s0)
	li	a3, 0
	sw	a4,32(s1)
	sw	a5,36(s1)
	mv	s9,a0
	mv	s10,a1
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	li	a4,16384
	sw	a1,20(s1)
	sw	a0,16(s1)
	add	a4,s9,a4
	lw	s1,1048(a4)
	li	a5,20480
	add	a3,s9,a5
	lw	a1,36(s1)
	lbu	a2,-712(a3)
	li	a4,4096
	sw	a1,-352(s0)
	lw	a1,40(s1)
	addi	a4,a4,-1536
	add	s7,s9,a4
	sw	a1,-356(s0)
	lw	a1,92(s1)
	sw	a1,-360(s0)
	lw	a1,12(s1)
	sw	a1,-364(s0)
	bne	a2,zero,.L898
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	sw	a5,-208(s0)
.L899:
	li	s2,16384
	add	s2,s9,s2
	lw	a0,1036(s2)
	li	s3,4096
	add	s3,s9,s3
	call	BitStreamWriteOffset
	lw	a0,1036(s2)
	call	BitStreamFreeBufferSize
	lw	a5,-468(s3)
	beq	a5,zero,.L1488
	mv	a0,s7
	sw	s4,408(sp)
	sw	s5,404(sp)
	sw	s6,400(sp)
	sw	s8,392(sp)
	sw	s11,380(sp)
	call	vcuUtil_InitFrameRegBuf
	lw	a5,-208(s0)
	li	s4,2
	lw	a5,0(a5)
	bleu	a5,s4,.L1489
.L905:
	li	a5,20480
	add	a5,s9,a5
	lw	a5,-1348(a5)
	bne	a5,zero,.L1490
.L907:
	li	s5,16384
	add	s5,s9,s5
	lw	s6,1048(s5)
	li	a5,20480
	add	a5,s9,a5
	lbu	a4,45(s6)
	lw	s4,-2012(a5)
	lw	a1,8(s6)
	lw	s8,0(s10)
	sb	a4,1700(s5)
	lbu	a4,46(s6)
	li	a5,4096
	add	a5,s9,a5
	sb	a4,1701(s5)
	lbu	a3,47(s6)
	li	a4,3
	lw	a0,1388(s5)
	sb	a3,1702(s5)
	lw	a5,564(a5)
	sw	a4,2036(s5)
	lw	a3,1392(s5)
	sw	a5,2040(s5)
	lw	a5,24(s6)
	lw	a4,1500(s5)
	lw	s11,1504(s5)
	sw	a5,1308(s5)
	lw	a2,20(s6)
	li	a5,8192
	sw	a0,1320(s5)
	sw	a2,1316(s5)
	sw	a3,1324(s5)
	sw	a4,1328(s5)
	sw	s11,1332(s5)
	add	a5,s9,a5
	lw	a5,-1316(a5)
	li	s2,16384
	addi	s2,s2,1308
	lw	s3,1292(s5)
	add	s2,s9,s2
	bne	a5,zero,.L1491
	mv	a4,a1
	sw	zero,1548(s5)
	sw	zero,1540(s5)
.L909:
	li	a5,8192
	add	a5,s9,a5
	lw	a5,-1280(a5)
	bne	a5,zero,.L1492
	li	a5,16384
	add	a5,s9,a5
	sw	zero,1584(a5)
	sw	zero,1540(a5)
.L911:
	addi	a5,a4,7
	andi	a5,a5,-8
	beq	a4,a5,.L912
	lw	a5,16(s6)
	beq	a5,a4,.L912
	li	a5,16384
	add	a5,s9,a5
	lw	a5,2044(a5)
	beq	a5,zero,.L913
	lw	a5,1540(a5)
	beq	a5,zero,.L913
.L912:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,2
	bleu	a4,a5,.L1493
.L914:
	li	a5,4096
	add	a5,s9,a5
	lw	a5,-1532(a5)
	beq	a5,zero,.L1494
	li	a5,20480
	add	a5,s9,a5
	lw	a4,-1740(a5)
	bne	a4,zero,.L1495
.L916:
	lw	a5,-1348(a5)
	beq	a5,zero,.L920
	li	a5,16384
	add	a5,s9,a5
	li	a3,3
	li	a2,1
	li	a4,4096
	sw	zero,1736(a5)
	sw	a2,1712(a5)
	sw	a3,1716(a5)
	add	a4,s9,a4
	lw	a3,-2032(a4)
	sw	a3,1720(a5)
	lw	a4,-1980(a4)
.L919:
	li	a5,16384
	add	a5,s9,a5
	sw	a4,1724(a5)
	lw	a4,0(s3)
	li	a5,1
	beq	a4,a5,.L1496
.L924:
	lw	a5,20(s10)
	li	s5,16384
	add	s5,s9,s5
	sw	a5,1536(s5)
	call	CdcIonGetMemType
	li	a5,4096
	sw	a0,2024(s5)
	add	a4,s9,a5
	lbu	a4,588(a4)
	lw	a2,2044(s5)
	sw	a4,1624(s5)
	beq	a2,zero,.L925
	add	a5,a2,a5
	lw	a5,-1124(a5)
	bne	a5,zero,.L1497
.L925:
	lw	a5,1584(s4)
	beq	a5,zero,.L926
	li	s5,4096
	add	s5,s4,s5
	lw	a5,-1536(s5)
	bne	a5,zero,.L1498
.L926:
	lbu	a4,332(s3)
	beq	a4,zero,.L927
	li	a5,20480
	add	a5,s9,a5
	sb	a4,-2040(a5)
	lw	a4,308(s3)
	sw	a4,-2044(a5)
.L927:
	lw	a5,104(s6)
	li	s3,20480
	add	s3,s9,s3
	sw	a5,-2036(s3)
	lw	a5,100(s6)
	lw	a0,-2012(s3)
	mv	a1,s2
	sw	a5,-2032(s3)
	lw	a5,116(s6)
	sw	a5,-2028(s3)
	call	SetIspRegister
	lbu	a5,-1624(s3)
	addi	a4,s10,28
	sw	a4,-288(s0)
	bne	a5,zero,.L1499
.L928:
	lw	a5,36(s10)
	li	s3,4096
	add	s3,s9,s3
	sw	a5,-368(s0)
	lw	a5,40(s10)
	addi	s2,s10,28
	mv	a1,s2
	sw	a5,-372(s0)
	mv	a5,zero
	sw	a5,-396(s3)
	sw	a5,-420(s3)
	mv	a0,s9
	call	CommonReadFrmStat
	mv	a1,s2
	mv	a0,s9
	call	CommonReadFrmHist
	mv	a0,s9
	call	h265CalLastFramePlatAreaMad
	lw	a5,184(s10)
	li	a3,52
	li	a4,16384
	mul	a5,a5,a3
	add	a4,s9,a4
	lw	a3,1048(a4)
	lw	t2,448(a4)
	addi	a4,s9,1308
	addi	s6,a4,988
	lw	a4,-1780(s3)
	lw	s4,32(a3)
	lw	s5,-468(s3)
	sw	a4,-304(s0)
	addi	a4,a5,1516
	add	a5,s9,a5
	lw	a5,1536(a5)
	add	a4,s9,a4
	sw	a4,-348(s0)
	sw	a5,-220(s0)
	beq	t2,zero,.L931
	lw	t2,4(t2)
.L931:
	li	a4,16384
	add	a4,s9,a4
	lw	a3,592(a4)
	lw	a5,528(a4)
	sw	zero,-172(s0)
	sw	a3,-260(s0)
	lw	a3,40(s10)
	sw	a5,-224(s0)
	sw	zero,-168(s0)
	sw	a3,-228(s0)
	lw	a3,36(s10)
	sw	zero,-164(s0)
	sw	zero,-160(s0)
	sw	zero,-156(s0)
	sw	zero,-152(s0)
	sw	zero,-148(s0)
	sw	zero,-144(s0)
	sw	zero,-140(s0)
	sw	zero,-136(s0)
	sw	zero,-132(s0)
	sw	zero,-128(s0)
	sw	zero,-124(s0)
	sw	zero,-120(s0)
	sw	zero,-116(s0)
	sw	a3,-256(s0)
	lw	s11,220(s10)
	lw	a6,216(s10)
	beq	a5,zero,.L932
	lw	a4,548(a4)
	snez	a5,a4
	sw	a5,-224(s0)
.L932:
	sw	t2,-184(s0)
	sw	a6,-180(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	ktime_get
	li	t3,4096
	add	t3,s9,t3
	lw	a4,552(t3)
	sw	a0,-376(s0)
	sw	a1,-380(s0)
	slli	a3,a4,8
	srli	a3,a3,16
	lw	a6,-180(s0)
	lw	t2,-184(s0)
	beq	a3,zero,.L933
	addi	a5,s5,260
	li	s8,4096
	addi	s8,s8,-1100
	sw	a5,-180(s0)
	addi	a5,s5,208
	sw	s1,-188(s0)
	mv	t4,s6
	sw	t2,-192(s0)
	add	s8,s9,s8
	li	a3,0
	li	s3,0
	sw	a5,-184(s0)
	li	s2,2
	mv	s6,a6
	mv	t2,s5
	mv	s1,t3
.L942:
	lbu	a5,554(s1)
	beq	a5,zero,.L934
	lw	a5,72(s8)
	beq	a5,zero,.L1500
.L935:
	lw	a5,280(t2)
	sw	a5,-220(s0)
	lw	a5,-180(s0)
	sw	a5,-348(s0)
.L934:
	lbu	a5,553(s1)
	beq	a5,zero,.L938
	lw	a5,20(s8)
	beq	a5,zero,.L1501
.L939:
	lw	a5,228(t2)
	lw	t4,-184(s0)
	sw	a5,-304(s0)
.L938:
	addi	a5,s3,1
	addi	s8,s8,412
	li	s3,1
	bne	a5,s2,.L942
	mv	a6,s6
	lw	s1,-188(s0)
	lw	t2,-192(s0)
	mv	s6,t4
	bne	a3,zero,.L943
.L933:
	li	a5,4096
	add	s2,s9,a5
	lw	a4,564(s2)
	beq	a4,zero,.L1502
	lw	a5,-220(s0)
	beq	a5,zero,.L1503
	lw	a5,-304(s0)
	beq	a5,zero,.L1504
	lw	a5,-228(s0)
	lw	a3,-256(s0)
	li	a4,16384
	add	a4,s9,a4
	mul	a5,a5,a3
	lw	a4,448(a4)
	sw	a5,-384(s0)
	beq	a4,zero,.L952
	sw	a5,0(a4)
.L952:
	li	a4,12288
	add	a4,s9,a4
	lw	a3,36(s10)
	lw	a2,-680(a4)
	lw	a0,-676(a4)
	slli	a3,a3,4
	divu	a3,a3,a2
	li	a1,15
	sw	zero,-200(s0)
	sw	a3,-600(a4)
	lw	a2,40(s10)
	slli	a2,a2,4
	divu	a2,a2,a0
	sw	a2,-596(a4)
	bleu	a3,a1,.L953
	bleu	a2,a1,.L953
	lbu	a3,-491(a4)
	lw	a4,-448(a4)
	or	a5,a3,a4
	sw	a5,-200(s0)
.L953:
	li	a4,8192
	add	a4,s9,a4
	sb	zero,-2011(a4)
	lw	a4,212(s10)
	li	a3,1
	addi	a2,a4,-1
	bleu	a2,a3,.L954
	addi	a5,s0,-144
	addi	a4,a4,-5
	li	a3,2
	sw	a5,-340(s0)
	bleu	a4,a3,.L954
.L955:
	lw	a1,-288(s0)
	mv	a0,s9
	sw	t2,-184(s0)
	sw	a6,-180(s0)
	call	CommonRegionLinkCfg
	lw	a5,-200(s0)
	lw	a6,-180(s0)
	lw	t2,-184(s0)
	beq	a5,zero,.L1292
	li	a4,12288
	add	a4,s9,a4
	lbu	a4,-494(a4)
	li	a3,31
	li	s8,16
	bgtu	a4,a3,.L957
	li	s8,1
	bleu	a4,s8,.L957
	srli	s8,a4,1
.L957:
	li	a4,12288
	add	a4,s9,a4
	lbu	a4,-493(a4)
	li	a3,31
	li	s3,16
	bgtu	a4,a3,.L956
	li	s3,1
	bleu	a4,s3,.L956
	srli	s3,a4,1
	j	.L956
.L898:
	lw	a3,-716(a3)
	li	s2,8192
	add	s2,s9,s2
	addi	a3,a3,1
	slli	a4,a3,3
	add	a4,a4,a3
	slli	a4,a4,2
	add	a4,s9,a4
	add	a5,a5,a4
	lw	t3,-152(a5)
	lw	t1,-148(a5)
	lw	a7,-144(a5)
	lw	a6,-140(a5)
	lw	a0,-136(a5)
	lw	a1,-132(a5)
	lw	a2,-128(a5)
	lw	a3,-124(a5)
	lw	a4,-120(a5)
	sw	t3,-1320(s2)
	sw	t1,-1316(s2)
	sw	a7,-1312(s2)
	sw	a6,-1308(s2)
	sw	a0,-1304(s2)
	sw	a1,-1300(s2)
	sw	a2,-1296(s2)
	sw	a3,-1292(s2)
	sw	a4,-1288(s2)
	lw	t3,424(a5)
	lw	t1,428(a5)
	lw	a7,432(a5)
	lw	a6,436(a5)
	lw	a0,440(a5)
	lw	a1,444(a5)
	lw	a2,448(a5)
	lw	a3,452(a5)
	lw	a4,456(a5)
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	sw	a5,-208(s0)
	sw	t3,-1284(s2)
	sw	t1,-1280(s2)
	sw	a7,-1276(s2)
	sw	a6,-1272(s2)
	lw	a5,0(a5)
	sw	a0,-1268(s2)
	sw	a1,-1264(s2)
	sw	a2,-1260(s2)
	sw	a3,-1256(s2)
	sw	a4,-1252(s2)
	li	s3,2
	bgtu	a5,s3,.L899
	sw	s4,408(sp)
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,-1115
	lla	a3,.LANCHOR0+404
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a4,-1296(s2)
	lw	a3,-1300(s2)
	lw	a2,-1304(s2)
	lw	a1,-1308(s2)
	lla	a0,.LC83
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,-208(s0)
	lw	a5,0(a5)
	bleu	a5,s3,.L1505
	lw	s4,408(sp)
	j	.L899
.L1494:
	lw	a5,20(s8)
	li	a2,16384
	add	a2,s9,a2
	sw	a5,1508(a2)
	lw	a5,24(s8)
	sw	a5,1512(a2)
	lw	a5,4(s6)
	lw	a4,8(s6)
	lw	a3,24(s8)
	addi	a5,a5,15
	addi	a4,a4,15
	andi	a4,a4,-16
	andi	a5,a5,-16
	mul	a5,a5,a4
	srli	a5,a5,2
	add	a5,a3,a5
	sw	a5,1516(a2)
	li	a5,20480
	add	a5,s9,a5
	lw	a4,-1740(a5)
	beq	a4,zero,.L916
.L1495:
	li	a0,20480
	addi	a0,a0,-1748
	add	a0,s9,a0
	call	wbYuv_RequestEmptyBuf
	lw	a5,-208(s0)
	mv	s5,a0
	lw	a4,0(a5)
	li	a5,3
	bleu	a4,a5,.L1506
.L917:
	li	a5,16384
	add	a5,s9,a5
	beq	s5,zero,.L918
	li	a3,1
	li	a4,20480
	sw	a3,1712(a5)
	add	a4,s9,a4
	lw	a4,-1712(a4)
	sw	a4,1716(a5)
	lw	a4,8(s5)
	sw	a4,1720(a5)
	lw	a4,12(s5)
	li	a5,16384
	add	a5,s9,a5
	sw	a4,1724(a5)
	lw	a4,0(s3)
	li	a5,1
	bne	a4,a5,.L924
.L1496:
	li	a0,16384
	addi	a0,a0,1736
	mv	a1,s3
	add	a0,s9,a0
	li	a2,280
	call	memcpy
	li	a1,4096
	addi	a1,a1,-1404
	add	a1,s9,a1
	mv	a0,s3
	call	common_cal_roi_thumb_param
	j	.L924
.L920:
	li	a5,16384
	add	a5,s9,a5
	lw	a4,528(a5)
	beq	a4,zero,.L921
	li	a3,3
	li	a2,1
	li	a4,4096
	sw	zero,1736(a5)
	sw	a2,1712(a5)
	sw	a3,1716(a5)
	add	a4,s9,a4
	lbu	a3,558(a4)
	beq	a3,zero,.L922
	lw	a4,-468(a4)
	lw	a3,28(a4)
	sw	a3,1720(a5)
	lw	a4,80(a4)
	j	.L919
.L913:
	li	a4,16384
	add	a4,s9,a4
	lw	a5,1584(a4)
	bne	a5,zero,.L912
	li	a5,1
	sw	a5,1584(a4)
	sw	zero,1592(a4)
	sw	zero,1596(a4)
	lw	a3,12(s6)
	addi	a5,s11,8
	andi	a5,a5,-8
	sw	a3,1600(a4)
	lw	a3,16(s6)
	sw	a5,1332(a4)
	sw	a3,1604(a4)
	j	.L912
.L954:
	lw	a3,136(s10)
	addi	a5,s0,-144
	li	a4,1
	sw	a5,-340(s0)
	bne	a3,a4,.L955
	li	s3,4096
	add	s3,s9,s3
	lw	a2,-172(s3)
	li	a1,4096
	addi	a1,a1,-264
	addi	a2,a2,-1
	slli	a2,a2,2
	add	a1,s9,a1
	mv	a0,a5
	sw	zero,-196(s3)
	sw	zero,-192(s3)
	sw	zero,-176(s3)
	sw	zero,-180(s3)
	sw	t2,-184(s0)
	sw	a6,-180(s0)
	call	memcpy
	lw	a2,-188(s3)
	li	a0,4096
	addi	a0,a0,-288
	addi	a2,a2,1
	slli	a2,a2,2
	add	a0,s9,a0
	li	a1,0
	call	memset
	lw	t2,-184(s0)
	lw	a6,-180(s0)
	j	.L955
.L1499:
	mv	a0,s9
	call	h265InitAlterFrameRate
	lbu	a5,-1627(s3)
	mv	a2,s10
	bne	a5,zero,.L1507
	li	a1,0
	mv	a0,s9
	call	h265UpdateAlterFrameRate
.L930:
	li	a5,20480
	add	a5,s9,a5
	li	a4,1
	sb	a4,-1752(a5)
	j	.L928
.L1492:
	li	a0,16384
	li	a1,8192
	addi	a0,a0,1580
	addi	a1,a1,-1284
	add	a0,s9,a0
	add	a1,s9,a1
	li	a2,36
	sw	a4,-180(s0)
	call	memcpy
	lw	a4,-180(s0)
	j	.L911
.L1491:
	li	a1,8192
	addi	a1,a1,-1320
	add	a1,s9,a1
	li	a2,36
	addi	a0,s2,236
	call	memcpy
	lw	a4,1568(s5)
	j	.L909
.L1490:
	mv	a0,s9
	call	h265SmartFuncInit
	j	.L907
.L1502:
	addi	a5,s0,-144
	sw	a5,-340(s0)
.L1006:
	li	a5,20480
	add	a5,s9,a5
	lw	a5,-1348(a5)
	bne	a5,zero,.L1508
.L1013:
	lw	a4,140(s10)
	lw	a5,144(s10)
	li	a1,57
	lla	a3,.LANCHOR0
	add	a5,a4,a5
	not	a2,a5
	srai	a2,a2,31
	and	a5,a5,a2
	ble	a5,a1,.L1015
	mv	a5,a1
.L1015:
	slli	a5,a5,2
	add	a5,a3,a5
	lw	a5,472(a5)
	lw	a1,136(s10)
	li	a2,1
	sub	a5,a4,a5
	beq	a1,a2,.L1509
	li	a1,4096
	add	a1,s9,a1
	li	a4,20480
	sb	a2,600(a1)
	add	a4,s9,a4
	sb	a2,-1928(a4)
.L1017:
	li	a4,20480
	add	a4,s9,a4
	lbu	a2,-1753(a4)
	li	a1,1
	sb	zero,-1926(a4)
	sb	a1,-1810(a4)
	beq	a2,zero,.L1018
	li	a4,4096
	add	a4,s9,a4
	sb	zero,600(a4)
.L1018:
	addi	a5,a5,12
	li	a4,28
	bgtu	a5,a4,.L1019
	slli	a5,a5,1
	lla	a4,gChromaSatdWeight
	add	a4,a4,a5
	lhu	a1,0(a4)
	add	a5,a3,a5
	li	a2,20480
	lhu	a4,704(a5)
	add	a2,s9,a2
	sh	a1,-1922(a2)
.L1020:
	li	a6,20480
	add	a6,s9,a6
	li	a5,16384
	sh	a4,-1924(a6)
	add	a5,s9,a5
	lbu	a2,56(a5)
	li	a4,4096
	add	a4,s9,a4
	li	a0,3
	lw	a1,564(a4)
	beq	a2,a0,.L1510
	lbu	a4,63(a5)
	li	a3,31
	snez	a4,a4
	sb	a4,-1916(a6)
	lbu	a4,62(a5)
	snez	a4,a4
	sb	a4,-1803(a6)
	lbu	a5,83(a5)
	mv	a4,a5
	bleu	a5,a3,.L1043
	mv	a4,a3
.L1043:
	li	a5,16384
	sb	a4,-1912(a6)
	add	a5,s9,a5
	lbu	a5,82(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1044
	mv	a3,a0
.L1044:
	li	a5,16384
	sb	a3,-1911(a4)
	add	a5,s9,a5
	lbu	a5,81(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1045
	mv	a3,a0
.L1045:
	li	a5,16384
	sb	a3,-1910(a4)
	add	a5,s9,a5
	lbu	a5,86(a5)
	li	a4,20480
	li	a0,63
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1046
	mv	a3,a0
.L1046:
	li	a5,16384
	sb	a3,-1909(a4)
	add	a5,s9,a5
	lbu	a5,85(a5)
	li	a4,20480
	li	a0,63
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1047
	mv	a3,a0
.L1047:
	li	a5,16384
	sb	a3,-1908(a4)
	add	a5,s9,a5
	lbu	a5,84(a5)
	li	a4,20480
	li	a0,63
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1048
	mv	a3,a0
.L1048:
	li	a5,16384
	sb	a3,-1907(a4)
	add	a5,s9,a5
	lbu	a5,221(a5)
	li	a4,20480
	li	a0,127
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1049
	mv	a3,a0
.L1049:
	li	a5,16384
	sb	a3,-1906(a4)
	add	a5,s9,a5
	lbu	a5,220(a5)
	li	a4,20480
	li	a0,127
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1050
	mv	a3,a0
.L1050:
	li	a5,16384
	sb	a3,-1905(a4)
	add	a5,s9,a5
	lbu	a5,219(a5)
	li	a4,20480
	li	a0,127
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1051
	mv	a3,a0
.L1051:
	li	a5,16384
	sb	a3,-1904(a4)
	add	a5,s9,a5
	lbu	a5,224(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1052
	mv	a3,a0
.L1052:
	li	a5,16384
	sb	a3,-1903(a4)
	add	a5,s9,a5
	lbu	a5,223(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1053
	mv	a3,a0
.L1053:
	li	a5,16384
	sb	a3,-1902(a4)
	add	a5,s9,a5
	lbu	a5,222(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1054
	mv	a3,a0
.L1054:
	li	a5,16384
	sb	a3,-1901(a4)
	add	a5,s9,a5
	lbu	a5,89(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1055
	mv	a3,a0
.L1055:
	li	a5,16384
	sb	a3,-1900(a4)
	add	a5,s9,a5
	lbu	a5,88(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1056
	mv	a3,a0
.L1056:
	li	a5,16384
	sb	a3,-1899(a4)
	add	a5,s9,a5
	lbu	a5,87(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1057
	mv	a3,a0
.L1057:
	li	a5,16384
	sb	a3,-1898(a4)
	add	a5,s9,a5
	lbu	a5,233(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1058
	mv	a3,a0
.L1058:
	li	a5,16384
	sb	a3,-1891(a4)
	add	a5,s9,a5
	lbu	a5,232(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1059
	mv	a3,a0
.L1059:
	li	a5,16384
	sb	a3,-1890(a4)
	add	a5,s9,a5
	lbu	a5,231(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1060
	mv	a3,a0
.L1060:
	li	a5,16384
	sb	a3,-1889(a4)
	add	a5,s9,a5
	lbu	a5,218(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1061
	mv	a3,a0
.L1061:
	li	a5,16384
	sb	a3,-1915(a4)
	add	a5,s9,a5
	lbu	a5,217(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1062
	mv	a3,a0
.L1062:
	li	a5,16384
	sb	a3,-1914(a4)
	add	a5,s9,a5
	lbu	a5,216(a5)
	li	a4,20480
	li	a0,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1063
	mv	a3,a0
.L1063:
	li	a5,16384
	sb	a3,-1913(a4)
	add	a5,s9,a5
	lbu	a5,227(a5)
	li	a4,20480
	li	a0,15
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1064
	mv	a3,a0
.L1064:
	li	a5,16384
	sb	a3,-1897(a4)
	add	a5,s9,a5
	lbu	a5,226(a5)
	li	a4,20480
	li	a0,15
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1065
	mv	a3,a0
.L1065:
	li	a5,16384
	sb	a3,-1896(a4)
	add	a5,s9,a5
	lbu	a5,225(a5)
	li	a4,20480
	li	a0,15
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1066
	mv	a3,a0
.L1066:
	li	a5,16384
	sb	a3,-1895(a4)
	add	a5,s9,a5
	lbu	a5,92(a5)
	li	a4,20480
	li	a0,127
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1067
	mv	a3,a0
.L1067:
	li	a5,16384
	sb	a3,-1894(a4)
	add	a5,s9,a5
	lbu	a5,91(a5)
	li	a4,20480
	li	a0,127
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1068
	mv	a3,a0
.L1068:
	li	a5,16384
	sb	a3,-1893(a4)
	add	a5,s9,a5
	lbu	a5,90(a5)
	li	a4,20480
	li	a0,127
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1069
	mv	a3,a0
.L1069:
	li	a5,16384
	sb	a3,-1892(a4)
	add	a5,s9,a5
	lbu	a5,230(a5)
	li	a4,20480
	li	a0,15
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1070
	mv	a3,a0
.L1070:
	li	a5,16384
	sb	a3,-1888(a4)
	add	a5,s9,a5
	lbu	a5,229(a5)
	li	a4,20480
	li	a0,15
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a0,.L1071
	mv	a3,a0
.L1071:
	li	a5,16384
	sb	a3,-1887(a4)
	add	a5,s9,a5
	lbu	a4,228(a5)
	li	a0,15
	li	a5,20480
	mv	a3,a4
	add	a5,s9,a5
	bleu	a4,a0,.L1072
	mv	a3,a0
.L1072:
	sb	a3,-1886(a5)
	li	a5,1
	beq	a1,a5,.L1075
.L1073:
	lw	a4,136(s10)
	li	a5,1
	beq	a4,a5,.L1511
	li	a5,16384
	add	a5,s9,a5
	lbu	a3,64(a5)
.L1101:
	li	a5,20480
	add	a5,s9,a5
	li	a4,16384
	sb	a3,-1885(a5)
	add	a4,s9,a4
	lbu	a4,93(a4)
	li	a2,63
	mv	a3,a4
	bleu	a4,a2,.L1102
	mv	a3,a2
.L1102:
	li	a4,16384
	sb	a3,-1884(a5)
	add	a5,s9,a4
	lbu	a5,94(a5)
	li	a4,20480
	li	a2,63
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1103
	mv	a3,a2
.L1103:
	li	a5,16384
	sb	a3,-1883(a4)
	add	a5,s9,a5
	lbu	a5,95(a5)
	li	a4,20480
	li	a2,63
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1104
	mv	a3,a2
.L1104:
	li	a5,16384
	sb	a3,-1882(a4)
	add	a5,s9,a5
	lbu	a5,70(a5)
	li	a4,20480
	li	a2,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1105
	mv	a3,a2
.L1105:
	li	a5,16384
	sb	a3,-1878(a4)
	add	a5,s9,a5
	lbu	a5,71(a5)
	li	a4,20480
	li	a2,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1106
	mv	a3,a2
.L1106:
	li	a5,16384
	sb	a3,-1877(a4)
	add	a5,s9,a5
	lbu	a5,72(a5)
	li	a4,20480
	li	a2,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1107
	mv	a3,a2
.L1107:
	li	a5,16384
	sb	a3,-1876(a4)
	add	a5,s9,a5
	lbu	a5,67(a5)
	li	a4,20480
	li	a2,127
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1108
	mv	a3,a2
.L1108:
	li	a5,16384
	sb	a3,-1881(a4)
	add	a5,s9,a5
	lbu	a5,68(a5)
	li	a4,20480
	li	a2,127
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1109
	mv	a3,a2
.L1109:
	li	a5,16384
	sb	a3,-1880(a4)
	add	a5,s9,a5
	lbu	a5,69(a5)
	li	a4,20480
	li	a2,127
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1110
	mv	a3,a2
.L1110:
	li	a5,16384
	sb	a3,-1879(a4)
	add	a5,s9,a5
	lbu	a5,73(a5)
	li	a4,20480
	li	a2,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1111
	mv	a3,a2
.L1111:
	li	a5,16384
	sb	a3,-1875(a4)
	add	a5,s9,a5
	lbu	a5,74(a5)
	li	a4,20480
	li	a2,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1112
	mv	a3,a2
.L1112:
	li	a5,16384
	sb	a3,-1874(a4)
	add	a5,s9,a5
	lbu	a4,75(a5)
	li	a2,31
	li	a5,20480
	mv	a3,a4
	add	a5,s9,a5
	bleu	a4,a2,.L1113
	mv	a3,a2
.L1113:
	li	a2,20480
	li	a4,134750208
	sb	a3,-1873(a5)
	add	a2,s9,a2
	li	a3,31
	addi	a4,a4,32
	li	a1,8
	li	a5,16384
	lla	s3,.LANCHOR1
	sw	a4,-1784(a2)
	sb	a1,-1780(a2)
	add	a5,s9,a5
	sb	a3,-1799(a2)
	sb	a3,-1798(a2)
	lw	a1,-1460(s3)
	lw	a4,-1456(s3)
	lbu	a3,77(a5)
	lw	a5,-1452(s3)
	sw	a1,-144(s0)
	sw	a4,-140(s0)
	lw	a1,-1448(s3)
	lw	a4,-1444(s3)
	sw	a5,-136(s0)
	lw	a5,-1440(s3)
	sw	a1,-132(s0)
	sw	a4,-128(s0)
	lw	a1,-1436(s3)
	lw	a4,-1432(s3)
	sw	a5,-124(s0)
	lw	a5,-1428(s3)
	sw	a1,-120(s0)
	sw	a4,-116(s0)
	lw	a1,-1424(s3)
	lw	a4,-1420(s3)
	sw	a5,-112(s0)
	lw	a5,-1416(s3)
	sw	a4,-104(s0)
	sw	a1,-108(s0)
	sw	a5,-100(s0)
	li	a5,63
	mv	a4,a3
	bleu	a3,a5,.L1114
	mv	a4,a5
.L1114:
	li	a5,16384
	sb	a4,-1809(a2)
	add	a5,s9,a5
	lbu	a5,101(a5)
	li	a4,20480
	li	a2,63
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1115
	mv	a3,a2
.L1115:
	li	a5,16384
	sb	a3,-1808(a4)
	add	a5,s9,a5
	lbu	a4,102(a5)
	li	a2,15
	li	a5,20480
	mv	a3,a4
	add	a5,s9,a5
	bleu	a4,a2,.L1116
	mv	a3,a2
.L1116:
	li	a4,16384
	sb	a3,-1807(a5)
	add	a4,s9,a4
	lbu	a3,80(a4)
	li	a5,20480
	add	a5,s9,a5
	sb	a3,-1806(a5)
	lbu	a4,103(a4)
	li	a2,15
	mv	a3,a4
	bleu	a4,a2,.L1117
	mv	a3,a2
.L1117:
	li	a4,16384
	sb	a3,-1805(a5)
	add	a4,s9,a4
	lbu	a3,76(a4)
	li	a5,20480
	add	a5,s9,a5
	snez	a3,a3
	sb	a3,-1804(a5)
	lbu	a3,66(a4)
	li	a2,15
	snez	a3,a3
	sb	a3,-1801(a5)
	lbu	a4,234(a4)
	mv	a3,a4
	bleu	a4,a2,.L1118
	mv	a3,a2
.L1118:
	li	a4,16384
	sb	a3,-1795(a5)
	add	a5,s9,a4
	lbu	a5,235(a5)
	li	a4,20480
	li	a2,15
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1119
	mv	a3,a2
.L1119:
	li	a5,16384
	sb	a3,-1794(a4)
	add	a5,s9,a5
	lbu	a5,236(a5)
	li	a4,20480
	li	a2,15
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1120
	mv	a3,a2
.L1120:
	li	a5,16384
	sb	a3,-1793(a4)
	add	a5,s9,a5
	lw	a5,152(a5)
	li	a3,20480
	li	a4,-8
	add	a3,s9,a3
	bge	a5,a4,.L1121
	mv	a5,a4
.L1121:
	li	a4,7
	ble	a5,a4,.L1122
	mv	a5,a4
.L1122:
	li	a4,16384
	sb	a5,-1792(a3)
	add	a5,s9,a4
	lw	a5,156(a5)
	li	a3,20480
	li	a4,-8
	add	a3,s9,a3
	bge	a5,a4,.L1123
	mv	a5,a4
.L1123:
	li	a4,7
	ble	a5,a4,.L1124
	mv	a5,a4
.L1124:
	li	a4,16384
	sb	a5,-1791(a3)
	add	a5,s9,a4
	lbu	a5,98(a5)
	li	a4,20480
	li	a2,63
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1125
	mv	a3,a2
.L1125:
	li	a5,16384
	sb	a3,-1788(a4)
	add	a5,s9,a5
	lbu	a5,99(a5)
	li	a4,20480
	li	a2,63
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1126
	mv	a3,a2
.L1126:
	li	a5,16384
	sb	a3,-1787(a4)
	add	a5,s9,a5
	lbu	a5,78(a5)
	li	a4,20480
	li	a2,63
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1127
	mv	a3,a2
.L1127:
	li	a5,16384
	sb	a3,-1797(a4)
	add	a5,s9,a5
	lbu	a5,79(a5)
	li	a4,20480
	li	a2,63
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1128
	mv	a3,a2
.L1128:
	li	a5,16384
	sb	a3,-1796(a4)
	add	a5,s9,a5
	lbu	a5,96(a5)
	li	a4,20480
	li	a2,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1129
	mv	a3,a2
.L1129:
	li	a5,16384
	sb	a3,-1790(a4)
	add	a5,s9,a5
	lbu	a5,97(a5)
	li	a4,20480
	li	a2,31
	mv	a3,a5
	add	a4,s9,a4
	bleu	a5,a2,.L1130
	mv	a3,a2
.L1130:
	li	a5,16384
	add	a5,s9,a5
	sb	a3,-1789(a4)
	lbu	a4,61(a5)
	li	a5,1
	beq	a4,a5,.L1133
	lw	a4,132(s10)
	beq	a4,a5,.L1512
.L1133:
	li	a5,16384
	add	a5,s9,a5
	lw	s5,208(a5)
	lw	s4,212(a5)
.L1132:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,2
	bleu	a4,a5,.L1513
.L1134:
	li	a5,16384
	add	a5,s9,a5
	lw	a5,104(a5)
	li	a3,20480
	add	a3,s9,a3
	add	a5,s5,a5
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	li	a4,127
	ble	a5,a4,.L1136
	mv	a5,a4
.L1136:
	li	a4,16384
	sb	a5,-1779(a3)
	add	a5,s9,a4
	lw	a5,108(a5)
	li	a3,20480
	add	a3,s9,a3
	add	a5,s5,a5
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	li	a4,127
	ble	a5,a4,.L1138
	mv	a5,a4
.L1138:
	li	a4,16384
	sb	a5,-1778(a3)
	add	a5,s9,a4
	lw	a5,112(a5)
	li	a3,20480
	add	a3,s9,a3
	add	a5,s5,a5
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	li	a4,127
	ble	a5,a4,.L1140
	mv	a5,a4
.L1140:
	li	a4,16384
	sb	a5,-1777(a3)
	add	a5,s9,a4
	lw	a5,116(a5)
	li	a3,20480
	add	a3,s9,a3
	add	a5,s5,a5
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	li	a4,127
	ble	a5,a4,.L1142
	mv	a5,a4
.L1142:
	li	a4,16384
	sb	a5,-1776(a3)
	add	a5,s9,a4
	lw	a5,120(a5)
	li	a3,20480
	add	a3,s9,a3
	add	a5,s5,a5
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	li	a4,127
	ble	a5,a4,.L1144
	mv	a5,a4
.L1144:
	li	a4,16384
	sb	a5,-1775(a3)
	add	a5,s9,a4
	lw	a5,124(a5)
	li	a4,20480
	add	a4,s9,a4
	add	s5,s5,a5
	not	a5,s5
	srai	a5,a5,31
	and	s5,s5,a5
	li	a5,127
	ble	s5,a5,.L1146
	mv	s5,a5
.L1146:
	li	a5,16384
	sb	s5,-1774(a4)
	add	a5,s9,a5
	lw	a5,128(a5)
	li	a3,20480
	add	a3,s9,a3
	add	a5,s4,a5
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	li	a4,127
	ble	a5,a4,.L1148
	mv	a5,a4
.L1148:
	li	a4,16384
	sb	a5,-1773(a3)
	add	a5,s9,a4
	lw	a5,132(a5)
	li	a3,20480
	add	a3,s9,a3
	add	a5,s4,a5
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	li	a4,127
	ble	a5,a4,.L1150
	mv	a5,a4
.L1150:
	li	a4,16384
	sb	a5,-1772(a3)
	add	a5,s9,a4
	lw	a5,136(a5)
	li	a3,20480
	add	a3,s9,a3
	add	a5,s4,a5
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	li	a4,127
	ble	a5,a4,.L1152
	mv	a5,a4
.L1152:
	li	a4,16384
	sb	a5,-1771(a3)
	add	a5,s9,a4
	lw	a5,140(a5)
	li	a3,20480
	add	a3,s9,a3
	add	a5,s4,a5
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	li	a4,127
	ble	a5,a4,.L1154
	mv	a5,a4
.L1154:
	li	a4,16384
	sb	a5,-1770(a3)
	add	a5,s9,a4
	lw	a5,144(a5)
	li	a3,20480
	add	a3,s9,a3
	add	a5,s4,a5
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	li	a4,127
	ble	a5,a4,.L1156
	mv	a5,a4
.L1156:
	li	a4,16384
	sb	a5,-1769(a3)
	add	a5,s9,a4
	lw	a5,148(a5)
	li	a4,20480
	add	a4,s9,a4
	add	s4,s4,a5
	not	a5,s4
	srai	a5,a5,31
	and	s4,s4,a5
	li	a5,127
	ble	s4,a5,.L1158
	mv	s4,a5
.L1158:
	li	a5,16384
	sb	s4,-1768(a4)
	add	a5,s9,a5
	lw	a5,160(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1159
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1159:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1761(a4)
	add	a5,s9,a5
	lw	a5,164(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1160
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1160:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1760(a4)
	add	a5,s9,a5
	lw	a5,168(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1161
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1161:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1759(a4)
	add	a5,s9,a5
	lw	a5,172(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1162
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1162:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1758(a4)
	add	a5,s9,a5
	lw	a5,176(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1163
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1163:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1757(a4)
	add	a5,s9,a5
	lw	a5,180(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1164
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1164:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1756(a4)
	add	a5,s9,a5
	lw	a5,184(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1165
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1165:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1767(a4)
	add	a5,s9,a5
	lw	a5,188(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1166
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1166:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1766(a4)
	add	a5,s9,a5
	lw	a5,192(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1167
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1167:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1765(a4)
	add	a5,s9,a5
	lw	a5,196(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1168
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1168:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1764(a4)
	add	a5,s9,a5
	lw	a5,200(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1169
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1169:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1763(a4)
	add	a5,s9,a5
	lw	a5,204(a5)
	li	a4,28
	li	a3,15
	addi	a2,a5,14
	bgtu	a2,a4,.L1170
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	andi	a3,a5,0xff
.L1170:
	li	a4,20480
	add	a4,s9,a4
	li	a5,16384
	sb	a3,-1762(a4)
	add	a5,s9,a5
	lbu	a5,100(a5)
	li	a3,63
	andi	a4,a5,0xff
	bleu	a5,a3,.L1099
	andi	a4,a3,0xff
.L1099:
	li	a5,20480
	li	a3,4096
	add	a5,s9,a5
	sb	a4,-1755(a5)
	add	a4,s9,a3
	lw	a3,564(a4)
	li	a4,1
	bne	a3,a4,.L1172
	li	a2,15
	li	a3,14
	li	a4,1028
	sb	a2,-1797(a5)
	sb	a3,-1796(a5)
	li	a2,4
	li	a3,30
	sh	a4,-1774(a5)
	li	a4,5
	sb	a2,-1772(a5)
	sb	a3,-1770(a5)
	sb	a4,-1768(a5)
.L1172:
	lw	a4,140(s10)
	li	a5,-736280576
	addi	a5,a5,469
	mulhu	a5,a4,a5
	li	a3,-1541783552
	addi	a3,a3,421
	li	a2,799064064
	addi	a2,a2,-381
	li	a1,-1307164672
	addi	a1,a1,713
	lw	s2,-288(s0)
	li	s4,20480
	add	s4,s9,s4
	mulhu	a3,a4,a3
	sub	a0,a4,a5
	srli	a0,a0,1
	add	a5,a5,a0
	srli	a5,a5,5
	sub	a0,a4,a3
	srli	a0,a0,1
	mulhu	a2,a4,a2
	add	a3,a3,a0
	li	a0,1402437632
	addi	a0,a0,669
	srli	a3,a3,5
	add	a5,a5,a3
	addi	a5,a5,2
	mulhu	a1,a4,a1
	srli	a3,a2,3
	add	a5,a5,a3
	li	a2,538976256
	addi	a2,a2,32
	sw	a2,-1872(s4)
	mulhu	a4,a4,a0
	srli	a3,a1,5
	add	a5,a5,a3
	li	a3,8192
	addi	a3,a3,32
	sh	a3,-1868(s4)
	mv	a1,s2
	mv	a0,s9
	srli	a4,a4,4
	add	a5,a5,a4
	sb	a5,-1785(s4)
	call	CommonIntraRefreshCfg
	mv	a1,s2
	mv	a0,s9
	call	CommonDynamicMeCfg
	mv	a1,s2
	mv	a0,s9
	call	Common3DFilterCfg
	mv	a1,s2
	mv	a0,s9
	call	CommonClassifyCfg
	mv	a1,s2
	mv	a0,s9
	call	CommonLineRcCfg
	li	a5,16384
	add	a5,s9,a5
	lbu	a4,304(a5)
	bne	a4,zero,.L1173
	li	a4,2097152
	addi	a4,a4,32
	li	a5,32
	sw	a4,-1864(s4)
	sw	a4,-1860(s4)
	sh	a5,-1866(s4)
	sh	a5,-1856(s4)
	lw	a3,136(s10)
	li	a4,1
	sh	a5,-1854(s4)
	beq	a3,a4,.L1514
.L1179:
	li	a3,20480
	add	a3,s9,a3
	li	a4,16384
	sh	a5,-1852(a3)
	add	a5,s9,a4
	lw	a2,324(a5)
	li	a4,1
	sh	a2,-1860(a3)
	lw	a2,136(s10)
	beq	a2,a4,.L1515
	lw	a4,336(a5)
	sh	a4,-1858(a3)
	lhu	a5,328(a5)
.L1181:
	lw	a4,-208(s0)
	li	s4,20480
	add	s4,s9,s4
	lw	a4,0(a4)
	sh	a5,-1856(s4)
	li	a5,2
	bleu	a4,a5,.L1516
.L1182:
	li	a5,16384
	add	a5,s9,a5
	lw	a2,1048(a5)
	li	a4,20480
	add	a4,s9,a4
	lw	s6,16(a2)
	lw	a5,12(a2)
	lw	s8,-1348(a4)
	addi	s6,s6,31
	addi	a5,a5,31
	srli	a5,a5,5
	srli	s6,s6,5
	mul	s6,s6,a5
	lw	a5,32(a2)
	li	a3,4096
	add	a3,s9,a3
	sw	a5,-180(s0)
	lw	s4,-468(a3)
	lbu	a3,556(a3)
	bne	s8,zero,.L1517
	lbu	a5,-1636(a4)
	beq	a5,zero,.L1197
	lw	s11,136(s10)
	li	a2,1
	beq	s11,a2,.L1518
.L1197:
	li	a5,8192
	add	a5,s9,a5
	lbu	a5,-1988(a5)
	li	a4,20480
	add	a4,s9,a4
	lbu	a6,-1624(a4)
	srai	a0,a5,1
	srai	a1,a5,2
	srai	a2,a5,3
	andi	t4,a0,1
	andi	s11,a5,1
	andi	t1,a1,1
	andi	t3,a2,1
	add	s5,s11,t4
	add	a7,t1,t3
	sb	zero,-1751(a4)
	sw	t4,-188(s0)
	sw	t1,-192(s0)
	sw	t3,-196(s0)
	sw	s11,-184(s0)
	lw	a4,64(s9)
	add	s5,s5,a7
	beq	a6,zero,.L1209
	beq	a3,zero,.L1210
	lbu	a5,256(s9)
	li	a3,-33554432
	addi	a3,a3,-1
	li	a2,4096
	and	a4,a4,a3
	andi	a5,a5,-8
	addi	a3,a2,-1152
	sw	a4,64(s9)
	sb	a5,256(s9)
	add	s2,s9,a3
	lw	a5,20(s2)
	addi	a4,s4,365
	sw	a4,-200(s0)
	li	s11,0
	beq	a5,zero,.L1211
.L1212:
	li	a5,1
	addi	s2,s2,412
	beq	s11,a5,.L1214
	lw	a4,20(s2)
	mv	s11,a5
	beq	a4,zero,.L1211
.L1214:
	li	a5,8192
	sh	zero,364(s4)
	sb	zero,366(s4)
	add	a5,s9,a5
	lbu	a5,-1988(a5)
	addi	s2,s4,156
.L1213:
	beq	a5,zero,.L1189
	beq	s5,zero,.L1189
	li	a5,20480
	add	a5,s9,a5
	lw	a1,-1632(a5)
	beq	a1,zero,.L1519
	lw	a0,20(s2)
	beq	a0,zero,.L1520
	lw	a4,136(s10)
	li	a3,2
	andi	a4,a4,-17
	beq	a4,a3,.L1521
.L1220:
	mul	a2,s5,s6
	slli	a2,a2,2
	call	memcpy
	lw	a1,20(s2)
	beq	s6,zero,.L1221
	li	a3,1077952512
	addi	a3,a3,64
	mv	a4,a1
	j	.L1223
.L1222:
	addi	s8,s8,1
	addi	a4,a4,4
	beq	s8,s6,.L1221
.L1223:
	lw	a5,0(a4)
	and	a5,a5,a3
	beq	a5,zero,.L1222
	lw	a4,-200(s0)
	li	a5,1
	sb	a5,0(a4)
	lw	a1,20(s2)
.L1221:
	lw	a2,8(s2)
	lw	a0,-180(s0)
	li	a3,4
	call	__EncAdapterMemFlushCache
	li	a5,4096
	add	a5,s9,a5
	lbu	a5,556(a5)
	beq	a5,zero,.L1224
.L1486:
	li	a5,8192
	add	a5,s9,a5
	lbu	a5,-1988(a5)
	sb	a5,364(s4)
.L1189:
	li	a5,16384
	add	a5,s9,a5
	lw	a5,1048(a5)
	lw	a5,72(a5)
	bne	a5,zero,.L1522
.L1260:
	lw	a1,-288(s0)
	mv	a0,s9
	call	CommonDeblockCfg
	li	a5,16384
	add	a5,s9,a5
	lbu	a4,252(a5)
	beq	a4,zero,.L1523
	lbu	a4,253(a5)
	li	a3,20480
	add	a3,s9,a3
	sb	a4,-1850(a3)
	lbu	a4,274(a5)
	sb	a4,-1831(a3)
	lbu	a4,271(a5)
	lbu	a1,267(a5)
	lbu	a2,270(a5)
	sb	a4,-1834(a3)
	lbu	a4,272(a5)
	sb	a4,-1833(a3)
	lbu	a4,273(a5)
	sb	a4,-1832(a3)
	lw	a4,292(a5)
	sb	a4,-1813(a3)
	lw	a4,296(a5)
	sb	a4,-1812(a3)
	lw	a4,300(a5)
	sb	a4,-1811(a3)
	lbu	a4,275(a5)
	sb	a1,-1841(a3)
	sb	a4,-1830(a3)
	lhu	a4,268(a5)
	sb	a2,-1838(a3)
	sh	a4,-1840(a3)
	lbu	a4,255(a5)
	bne	a4,zero,.L1269
	lbu	a4,259(a5)
	sb	a4,-1849(a3)
	lbu	a5,260(a5)
.L1270:
	li	a4,20480
	add	a4,s9,a4
	li	a3,16384
	sb	a5,-1848(a4)
	add	a3,s9,a3
	lbu	a5,256(a3)
	bne	a5,zero,.L1271
	lbu	a5,261(a3)
	sb	a5,-1847(a4)
	lbu	a5,262(a3)
.L1272:
	li	a4,20480
	add	a4,s9,a4
	li	a3,16384
	sb	a5,-1846(a4)
	add	a3,s9,a3
	lbu	a5,257(a3)
	bne	a5,zero,.L1273
	lbu	a5,263(a3)
	sb	a5,-1845(a4)
	lbu	a3,264(a3)
.L1274:
	li	a5,20480
	add	a5,s9,a5
	li	a4,16384
	sb	a3,-1844(a5)
	add	a4,s9,a4
	lbu	a3,258(a4)
	bne	a3,zero,.L1275
	lbu	a3,265(a4)
	sb	a3,-1843(a5)
	lbu	a4,266(a4)
.L1276:
	li	a3,20480
	li	a5,16384
	add	a3,s9,a3
	addi	a5,a5,276
	sb	a4,-1842(a3)
	add	a5,s9,a5
	lbu	a6,0(a5)
	lbu	a1,1(a5)
	lbu	a2,2(a5)
	lbu	a4,3(a5)
	li	a0,20480
	addi	a0,a0,-1829
	li	a5,16384
	add	a0,s9,a0
	addi	a5,a5,280
	sb	a4,3(a0)
	sb	a6,0(a0)
	sb	a1,1(a0)
	sb	a2,2(a0)
	add	a5,s9,a5
	lbu	a7,0(a5)
	lbu	a6,1(a5)
	lbu	a1,2(a5)
	lbu	a2,3(a5)
	li	a4,20480
	addi	a4,a4,-1825
	li	a5,16384
	add	a4,s9,a4
	addi	a5,a5,284
	sb	a7,0(a4)
	sb	a6,1(a4)
	sb	a1,2(a4)
	sb	a2,3(a4)
	add	a5,s9,a5
	lbu	a7,0(a5)
	lbu	a6,1(a5)
	lbu	a1,2(a5)
	lbu	a2,3(a5)
	li	a5,20480
	addi	a5,a5,-1821
	li	a4,16384
	add	a5,s9,a5
	addi	a4,a4,288
	sb	a7,0(a5)
	sb	a6,1(a5)
	sb	a1,2(a5)
	sb	a2,3(a5)
	add	a4,s9,a4
	lbu	a7,0(a4)
	lbu	a6,1(a4)
	lbu	a1,2(a4)
	li	a5,20480
	lbu	a2,3(a4)
	addi	a5,a5,-1817
	add	a5,s9,a5
	li	a4,16384
	sb	a7,0(a5)
	sb	a6,1(a5)
	sb	a1,2(a5)
	add	a4,s9,a4
	sb	a2,3(a5)
	lbu	a5,254(a4)
	beq	a5,zero,.L1268
	lw	a5,136(s10)
	li	a4,2
	andi	a5,a5,-17
	bne	a5,a4,.L1268
	li	a4,353701888
	li	a5,4096
	li	a1,21
	li	a2,-56
	addi	a4,a4,1301
	addi	a5,a5,1301
	sb	a1,-1849(a3)
	sb	a1,-1842(a3)
	sb	a2,-1830(a3)
	sb	a2,-1832(a3)
	sh	zero,-1834(a3)
	sw	a4,-1848(a3)
	sh	a5,-1844(a3)
	li	a2,16
	li	a1,255
	call	memset
.L1268:
	mv	a1,s10
	mv	a0,s9
	call	h265regConfig_setupReg
	li	a5,4096
	lw	a4,52(s1)
	add	a5,s9,a5
	lw	a5,564(a5)
	addi	a4,a4,-1
	beq	a5,a4,.L1524
.L1279:
	li	a5,4096
	add	s4,s9,a5
	lw	a5,-1532(s4)
	beq	a5,zero,.L1282
	lw	a5,136(s10)
	lbu	a3,1796(s4)
	lw	a2,-364(s0)
	addi	a5,a5,-1
	seqz	a5,a5
	sw	a5,-1448(s4)
	lw	a5,-352(s0)
	lw	a1,-360(s0)
	lw	a0,-356(s0)
	lw	a6,132(a5)
	li	s3,4096
	addi	a5,s9,1172
	addi	a4,s9,1168
	addi	s3,s3,-1436
	jalr	a6
	add	s3,s9,s3
	mv	a0,s3
	call	mutex_lock
	li	a5,16384
	add	a5,s9,a5
	lw	a5,1616(a5)
	mv	a0,s7
	mv	a1,s9
	sw	a5,-1528(s4)
	lw	a2,32(s1)
	call	vcuUtil_transformFrameRegInfoH265
	mv	a0,s3
	call	mutex_unlock
.L1283:
	li	a5,20480
	add	a5,s9,a5
	lbu	a4,-712(a5)
	beq	a4,zero,.L1478
	li	a4,8192
	add	a4,s9,a4
	lw	a4,-1320(a4)
	lw	a3,-172(a5)
	remu	a4,a4,a3
	sw	a4,-716(a5)
.L1478:
	lw	s4,408(sp)
	lw	s5,404(sp)
	lw	s6,400(sp)
	lw	s8,392(sp)
	lw	s11,380(sp)
.L903:
	li	a4,4096
	add	s1,s9,a4
	lw	a5,-1448(s1)
	lw	a6,136(s10)
	lw	a1,-340(s0)
	slli	a5,a5,2
	add	a5,s9,a5
	add	a5,a5,a4
	lw	a4,-1460(a5)
	lw	a2,-1476(a5)
	lw	a0,-1512(s1)
	slli	a5,a4,2
	li	a3,3
	li	a4,1
	sw	zero,-132(s0)
	sw	a6,-128(s0)
	sw	a2,-144(s0)
	sb	a3,-132(s0)
	sw	a5,-140(s0)
	sw	a4,-124(s0)
	sw	a4,-88(s0)
	sw	zero,-136(s0)
	sw	zero,-120(s0)
	sw	zero,-116(s0)
	sw	zero,-112(s0)
	sw	zero,-108(s0)
	sw	zero,-104(s0)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	call	vcsUpdateRegConf
	lw	a4,24(s1)
	lw	a5,28(s1)
	sw	a4,40(s1)
	sw	a5,44(s1)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a3,16(s1)
	lw	a5,20(s1)
	mv	a4,a0
	sub	a3,a0,a3
	sgtu	a2,a3,a0
	sub	a5,a1,a5
	sub	a5,a5,a2
	sw	a4,24(s1)
	sw	a5,52(s1)
	mv	a0,s9
	sw	a1,28(s1)
	sw	a3,48(s1)
	call	CommonCalSwTime
	lw	a5,568(s1)
	addi	a5,a5,1
	sw	a5,568(s1)
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1525
	lw	ra,428(sp)
	lw	s0,424(sp)
	lw	s1,420(sp)
	lw	s2,416(sp)
	lw	s3,412(sp)
	lw	s7,396(sp)
	lw	s9,388(sp)
	lw	s10,384(sp)
	li	a0,0
	addi	sp,sp,432
	jr	ra
.L1173:
	lw	a4,308(a5)
	sh	a4,-1866(s4)
	lw	a4,312(a5)
	sh	a4,-1864(s4)
	lw	a4,316(a5)
	sh	a4,-1862(s4)
	lw	a4,348(a5)
	sh	a4,-1854(s4)
	lhu	a5,352(a5)
	j	.L1179
.L1019:
	li	a5,20480
	add	a5,s9,a5
	sh	zero,-1922(a5)
	li	a4,0
	j	.L1020
.L1515:
	lw	a4,340(a5)
	sh	a4,-1858(a3)
	lhu	a5,332(a5)
	j	.L1181
.L1510:
	lw	a5,136(s10)
	lw	a0,140(s10)
	sb	zero,-1803(a6)
	addi	a5,a5,-1
	snez	a5,a5
	sb	a5,-1916(a6)
	beq	a1,zero,.L1526
	lbu	a5,1673(a4)
	li	a6,31
	slli	a4,a5,1
	add	t1,a4,a5
	slli	t1,t1,1
	ble	t1,a6,.L1025
	mv	t1,a6
.L1025:
	add	a4,a4,a5
	li	a6,31
	andi	s4,t1,0xff
	ble	a4,a6,.L1026
	mv	a4,a6
.L1026:
	slli	t2,t1,1
	slli	t5,a4,1
	addi	t2,t2,3
	addi	t5,t5,3
	addi	t4,t1,4
	addi	t3,a4,4
	slli	a6,a5,2
	li	a7,154
	andi	s6,t2,0xff
	andi	t5,t5,0xff
	andi	s5,t4,0xff
	andi	t2,t3,0xff
	andi	s3,a4,0xff
	ble	a6,a7,.L1027
	li	a6,31
	andi	t3,a5,0xff
	bgtu	a5,a6,.L1527
.L1028:
	li	t4,31
	addi	a5,a5,4
	mv	a7,t4
.L1029:
	li	a6,20480
	add	a6,s9,a6
	sb	s4,-1912(a6)
	sb	s3,-1911(a6)
	sb	s3,-1910(a6)
	sb	s5,-1909(a6)
	sb	t2,-1908(a6)
	sb	t2,-1907(a6)
	sb	s6,-1906(a6)
	sb	t5,-1905(a6)
	sb	t5,-1904(a6)
	sb	t4,-1903(a6)
	sb	t3,-1902(a6)
	sb	t3,-1901(a6)
	sb	a7,-1900(a6)
	li	a6,31
	ble	a5,a6,.L1031
	mv	a5,a6
.L1031:
	li	a6,20480
	andi	a5,a5,0xff
	add	a6,s9,a6
	sb	a5,-1899(a6)
	sb	a5,-1898(a6)
	addi	t1,t1,2
	li	a5,31
	ble	t1,a5,.L1032
	mv	t1,a5
.L1032:
	sb	t1,-1891(a6)
	addi	a4,a4,2
	li	a5,31
	ble	a4,a5,.L1033
	mv	a4,a5
.L1033:
	li	a5,20480
	andi	a4,a4,0xff
	add	a5,s9,a5
	sb	a4,-1890(a5)
	sb	a4,-1889(a5)
.L1024:
	add	a3,a3,a0
	lbu	a3,1700(a3)
	li	a4,20480
	addi	a4,a4,-1915
	li	a5,20480
	li	a7,31
	mv	a6,a3
	add	a4,s9,a4
	add	a5,s9,a5
	bleu	a3,a7,.L1041
	mv	a6,a7
.L1041:
	sb	a6,-1915(a5)
	li	a7,0
	li	a6,0
	mv	a5,a0
	lla	s4,.LANCHOR0+1856
	lla	s3,.LANCHOR0+2012
	lla	t2,.LANCHOR1-1928
	li	t1,31
	li	t5,127
	li	t4,15
	li	t3,3
	lla	s6,.LANCHOR0+1700
.L1042:
	add	a3,s4,a5
	lbu	a3,0(a3)
	mv	t6,a3
	bleu	a3,t1,.L1036
	li	t6,31
.L1036:
	sb	t6,15(a4)
	add	a3,s3,a5
	lbu	a3,0(a3)
	mv	t6,a3
	bleu	a3,t5,.L1037
	li	t6,127
.L1037:
	sb	t6,21(a4)
	add	a5,t2,a5
	lbu	a5,0(a5)
	mv	a3,a5
	bleu	a5,t4,.L1038
	li	a3,15
.L1038:
	sb	a3,27(a4)
	addi	a6,a6,1
	beq	a6,t3,.L1528
	addi	a7,a7,52
	add	a5,a0,a7
	add	a3,s6,a5
	lbu	a3,0(a3)
	addi	a4,a4,1
	addi	a3,a3,-2
	not	t6,a3
	srai	t6,t6,31
	and	a3,a3,t6
	ble	a3,t1,.L1035
	li	a3,31
.L1035:
	sb	a3,0(a4)
	j	.L1042
.L1528:
	li	a5,1
	bne	a1,a5,.L1074
.L1075:
	li	a5,20480
	li	a4,8192
	li	a1,185274368
	add	a5,s9,a5
	addi	a4,a4,-1246
	addi	a1,a1,1044
	li	a3,369692672
	addi	a3,a3,-1774
	sh	a4,-1894(a5)
	sw	a1,-1892(a5)
	li	a4,354881536
	li	a1,771
	addi	a4,a4,-755
	sh	a1,-1888(a5)
	sw	a3,-1912(a5)
	li	a1,21
	li	a3,3
	sw	a4,-1908(a5)
	sb	a1,-1904(a5)
	sb	a3,-1886(a5)
	bne	a2,a3,.L1073
.L1074:
	lw	a0,140(s10)
	li	a5,44
	li	a4,0
	bgt	a0,a5,.L1077
	lw	a4,136(s10)
	addi	a4,a4,-1
	snez	a4,a4
.L1077:
	li	a5,20480
	add	a5,s9,a5
	sb	a4,-1885(a5)
	lbu	a3,153(s10)
	li	a4,48
	bgtu	a3,a4,.L1078
	lw	a4,136(s10)
	li	a3,2
	andi	a4,a4,-17
	bne	a4,a3,.L1078
	li	a4,1
	sb	a4,-1885(a5)
.L1078:
	lla	s3,.LANCHOR1
	add	a3,s3,a0
	lbu	a4,-1668(a3)
	li	a5,20480
	li	a2,8192
	add	a5,s9,a5
	addi	a2,a2,32
	li	a1,32
	sh	a2,-1884(a5)
	sb	a1,-1882(a5)
	addi	a4,a4,2
	li	a5,31
	lbu	a1,-1772(a3)
	lbu	a2,-1720(a3)
	bgt	a4,a5,.L1529
.L1079:
	lw	a3,136(s10)
	add	a5,s3,a0
	li	a6,2
	andi	a3,a3,-17
	lbu	t3,-1616(a5)
	lbu	t1,-1564(a5)
	lbu	a7,-1512(a5)
	andi	a4,a4,0xff
	beq	a3,a6,.L1530
.L1080:
	lla	a6,gIntraNoEdgeMagnTh
	add	a5,a6,a0
	lbu	t4,0(a5)
	lbu	a3,52(a5)
	li	a5,20480
	add	a5,s9,a5
	sb	a4,-1876(a5)
	addi	a3,a3,1
	sb	t4,-1875(a5)
	sb	a1,-1878(a5)
	sb	a2,-1877(a5)
	sb	t3,-1881(a5)
	sb	t1,-1880(a5)
	sb	a7,-1879(a5)
	li	a4,31
	bgt	a3,a4,.L1531
	add	a4,a6,a0
	lbu	a4,104(a4)
	sb	a3,-1874(a5)
	li	a2,31
	li	a3,20480
	addi	a5,a4,2
	add	a4,s9,a3
	bgt	a5,a2,.L1532
.L1091:
	li	a1,20480
	sb	a5,-1873(a4)
	add	a1,s9,a1
	li	a5,31
	sb	a5,-1799(a1)
	sb	a5,-1798(a1)
	lw	a2,140(s10)
	li	a5,-1541783552
	addi	a5,a5,421
	mulhu	a5,a2,a5
	li	a3,-736280576
	addi	a3,a3,469
	li	a6,799064064
	addi	a6,a6,-381
	li	t4,134750208
	addi	t4,t4,32
	lw	t1,-1460(s3)
	lw	a7,-1456(s3)
	lw	s4,-1452(s3)
	mulhu	a3,a2,a3
	sub	t5,a2,a5
	lw	t2,-1448(s3)
	srli	t5,t5,1
	sw	t4,-1784(a1)
	li	a0,-1307164672
	li	t4,8
	li	a4,1402437632
	li	t3,251924480
	add	a5,a5,t5
	mulhu	a6,a2,a6
	addi	t3,t3,-768
	sub	t5,a2,a3
	sb	t4,-1780(a1)
	addi	a0,a0,713
	li	t4,26
	addi	a4,a4,669
	srli	t5,t5,1
	sb	t4,-1809(a1)
	sw	t3,-1808(a1)
	lw	t4,-1440(s3)
	lw	t3,-1436(s3)
	mulhu	a0,a2,a0
	lw	s5,-1424(s3)
	add	a3,a3,t5
	sw	t1,-144(s0)
	lw	t5,-1444(s3)
	lw	t1,-1432(s3)
	sw	a7,-140(s0)
	sw	s4,-136(s0)
	lw	a7,-1428(s3)
	lw	s4,-1420(s3)
	mulhu	a4,a2,a4
	sw	t2,-132(s0)
	lw	t2,-1416(s3)
	srli	a5,a5,5
	srli	a6,a6,3
	sw	t4,-124(s0)
	sw	t3,-120(s0)
	srli	a3,a3,5
	andi	t3,a6,255
	andi	t4,a5,255
	sw	t5,-128(s0)
	sw	t1,-116(s0)
	sw	a7,-112(s0)
	sw	s4,-104(s0)
	sw	t2,-100(s0)
	add	a7,t3,t4
	sw	s5,-108(s0)
	andi	t1,a3,255
	lw	t3,132(s10)
	li	t5,16
	slli	t2,a7,1
	sub	t5,t5,t1
	add	t5,t5,t2
	not	t2,t5
	addi	t3,t3,-1
	seqz	t3,t3
	srai	t2,t2,31
	li	s4,1
	sb	t3,-1804(a1)
	and	t5,t5,t2
	sb	s4,-1801(a1)
	li	t2,63
	andi	t3,a5,0xff
	srli	a0,a0,5
	srli	a4,a4,4
	bgt	t5,t2,.L1533
.L1093:
	sub	a7,a7,t1
	addi	a7,a7,15
	not	t2,a7
	srai	t2,t2,31
	sb	t5,-1797(a1)
	li	s4,20480
	and	a7,a7,t2
	li	a1,63
	add	s4,s9,s4
	bgt	a7,a1,.L1534
.L1095:
	add	a1,s3,a2
	lbu	t2,-1412(a1)
	li	t5,4096
	li	a1,20480
	sb	a7,-1796(s4)
	add	a1,s9,a1
	addi	a7,t5,-2038
	li	s4,12
	li	t5,1026
	sh	a7,-1794(a1)
	sh	t5,-1792(a1)
	sb	s4,-1795(a1)
	li	a7,31
	mv	t5,t2
	bgtu	t2,a7,.L1535
.L1096:
	add	a2,s3,a2
	lbu	a7,-1360(a2)
	sb	t5,-1790(a1)
	li	t5,20480
	addi	a7,a7,-2
	not	a2,a7
	srai	a2,a2,31
	and	a7,a7,a2
	li	a2,31
	add	t5,s9,t5
	bgt	a7,a2,.L1536
.L1098:
	add	a1,a0,a4
	slli	a2,a6,24
	slli	a1,a1,24
	srai	a1,a1,24
	srai	a2,a2,24
	add	a3,t3,a3
	andi	a4,a4,255
	andi	a0,a0,255
	slli	t2,a3,24
	add	a3,a4,a0
	add	a4,a2,a1
	slli	a4,a4,1
	slli	a0,a2,1
	slli	a4,a4,24
	srai	a4,a4,24
	add	a0,a2,a0
	add	t1,t4,t1
	srai	t2,t2,24
	add	a5,a4,a5
	slli	t4,a3,1
	slli	a0,a0,24
	add	t3,t3,a6
	srai	a0,a0,24
	add	a4,t2,a4
	add	a3,a3,t4
	addi	a2,a2,2
	slli	t4,a5,24
	slli	s4,a1,1
	addi	a5,a1,1
	sb	a7,-1789(t5)
	add	a6,a1,a2
	add	a7,t3,a5
	add	a3,a0,a3
	add	s4,a1,s4
	addi	a0,a0,3
	slli	a4,a4,24
	li	a2,20480
	li	t3,8192
	add	a2,s9,a2
	add	a1,s4,a0
	srai	a4,a4,24
	addi	s4,t1,13
	addi	t3,t3,-994
	slli	a3,a3,24
	sh	t3,-1788(a2)
	srai	t4,t4,24
	srai	a3,a3,24
	slli	a5,t1,1
	addi	t3,a4,2
	addi	a0,t1,1
	addi	t5,t1,14
	addi	a4,a4,3
	slli	s4,s4,1
	sb	a4,-1772(a2)
	add	a6,t2,a6
	add	t1,a3,s4
	add	a1,a1,a5
	addi	a4,t4,24
	slli	t5,t5,1
	slli	a0,a0,1
	sb	a7,-1779(a2)
	sb	t3,-1778(a2)
	sb	a6,-1773(a2)
	sb	a4,-1777(a2)
	sb	t1,-1776(a2)
	sb	a1,-1768(a2)
	lbu	a7,-126(s0)
	lbu	a1,-121(s0)
	lbu	t3,-125(s0)
	lbu	a6,-123(s0)
	lbu	t1,-122(s0)
	add	a0,a3,a0
	addi	a4,t4,1
	add	a3,a3,t5
	li	a5,20480
	lbu	t5,-124(s0)
	sb	a4,-1775(a2)
	sb	a0,-1774(a2)
	addi	a4,t4,2
	addi	t2,t4,26
	addi	a5,a5,-1743
	li	a0,20480
	sb	a4,-1769(a2)
	sb	a3,-1770(a2)
	sb	t2,-1771(a2)
	add	a5,s9,a5
	addi	a0,a0,-1767
	sb	a1,5(a5)
	sb	a7,0(a5)
	sb	t3,1(a5)
	sb	t5,2(a5)
	sb	a6,3(a5)
	sb	t1,4(a5)
	add	a0,s9,a0
	li	a2,24
	addi	a1,s0,-120
	call	memcpy
	li	a4,31
	j	.L1099
.L1509:
	slti	a4,a4,39
	li	a0,4096
	xor	a4,a4,a2
	add	a0,s9,a0
	li	a2,20480
	sb	a4,600(a0)
	add	a2,s9,a2
	li	a0,3
	sb	a4,-1920(a2)
	li	a4,771
	sb	a1,-1927(a2)
	sb	a0,-1919(a2)
	sh	a4,-1918(a2)
	j	.L1017
.L1517:
	li	a5,8192
	add	a5,s9,a5
	lbu	s8,-1988(a5)
	sb	zero,-1751(a4)
	lw	a4,64(s9)
	lbu	a5,256(s9)
	li	a2,-33554432
	addi	a2,a2,-1
	and	a4,a4,a2
	andi	a5,a5,-8
	sw	a4,64(s9)
	sb	a5,256(s9)
	beq	a3,zero,.L1537
	li	s5,4096
	mv	a5,s5
	addi	a5,a5,-328
	addi	s5,s5,-1152
	add	s5,s9,s5
	add	s2,s9,a5
.L1190:
	lw	a5,20(s5)
	beq	a5,zero,.L1538
.L1186:
	addi	s5,s5,412
	bne	s5,s2,.L1190
	li	a5,8192
	sh	zero,364(s4)
	sb	zero,366(s4)
	add	a5,s9,a5
	lbu	a5,-1988(a5)
	addi	s2,s4,156
.L1185:
	beq	a5,zero,.L1189
	srai	a5,s8,2
	srai	a4,s8,1
	srai	s11,s8,3
	andi	s5,a5,1
	andi	a4,a4,1
	andi	s8,s8,1
	andi	s11,s11,1
	add	a5,s8,a4
	add	a3,s5,s11
	add	a5,a5,a3
	beq	a5,zero,.L1189
	li	a3,20480
	add	a3,s9,a3
	lw	a1,-992(a3)
	beq	a1,zero,.L1539
	lw	a0,20(s2)
	beq	a0,zero,.L1540
	mul	a5,a5,s6
	sw	a4,-184(s0)
	slli	a2,a5,2
	call	memcpy
	lw	a2,8(s2)
	lw	a1,20(s2)
	lw	a0,-180(s0)
	li	a3,4
	call	__EncAdapterMemFlushCache
	li	a5,4096
	add	a5,s9,a5
	lbu	a5,556(a5)
	lw	a4,-184(s0)
	bne	a5,zero,.L1541
	slli	a5,s5,1
	lbu	a3,256(s9)
	or	a5,a5,a4
	lw	a4,64(s9)
	li	a2,-33554432
	slli	s11,s11,2
	addi	a2,a2,-1
	or	a5,a5,s11
	slli	s8,s8,25
	andi	a3,a3,-8
	and	a4,a4,a2
	or	a5,a5,a3
	or	a4,a4,s8
	sb	a5,256(s9)
	sw	a4,64(s9)
.L1196:
	li	a4,20480
	add	a4,s9,a4
	li	a3,1
	li	a5,16384
	sb	a3,-1752(a4)
	add	a5,s9,a5
	sb	zero,452(a5)
	j	.L1189
.L1508:
	mv	a1,s10
	mv	a0,s9
	call	h265SmartCalParamPerFrm
	j	.L1013
.L1209:
	beq	a3,zero,.L1225
	lbu	a5,256(s9)
	li	a3,-33554432
	addi	a3,a3,-1
	li	a2,4096
	and	a4,a4,a3
	andi	a5,a5,-8
	addi	a3,a2,-1152
	sw	a4,64(s9)
	sb	a5,256(s9)
	add	s2,s9,a3
	lw	a5,20(s2)
	addi	t5,s4,365
	li	t2,0
	beq	a5,zero,.L1226
.L1227:
	li	a5,1
	addi	s2,s2,412
	beq	t2,a5,.L1229
	lw	a4,20(s2)
	mv	t2,a5
	beq	a4,zero,.L1226
.L1229:
	li	a5,8192
	sh	zero,364(s4)
	sb	zero,366(s4)
	add	a5,s9,a5
	lbu	a5,-1988(a5)
	addi	s2,s4,156
.L1228:
	beq	a5,zero,.L1189
	beq	s5,zero,.L1189
	li	a5,8192
	add	a5,s9,a5
	lw	a1,-1984(a5)
	beq	a1,zero,.L1542
	lw	a0,20(s2)
	beq	a0,zero,.L1543
	lw	a5,136(s10)
	li	a4,2
	andi	a5,a5,-17
	beq	a5,a4,.L1544
.L1235:
	mul	a5,s5,s6
	sw	t3,-216(s0)
	sw	t1,-212(s0)
	sw	t4,-204(s0)
	sw	t5,-200(s0)
	slli	a2,a5,2
	call	memcpy
	li	a5,1
	lw	t5,-200(s0)
	lw	t4,-204(s0)
	lw	t1,-212(s0)
	lw	t3,-216(s0)
	beq	s5,a5,.L1545
	li	a5,2
	beq	s5,a5,.L1546
	li	a5,3
	beq	s5,a5,.L1547
	lw	a1,20(s2)
	beq	s6,zero,.L1238
	li	a4,1077952512
	addi	a4,a4,64
	mv	a5,a1
	j	.L1258
.L1257:
	addi	s8,s8,1
	addi	a5,a5,16
	beq	s8,s6,.L1238
.L1258:
	lw	a3,0(a5)
	and	a3,a3,a4
	beq	a3,zero,.L1257
.L1485:
	li	a5,1
	sb	a5,0(t5)
.L1484:
	lw	a1,20(s2)
.L1238:
	lw	a2,8(s2)
	lw	a0,-180(s0)
	li	a3,4
	call	__EncAdapterMemFlushCache
	li	a5,4096
	add	a5,s9,a5
	lbu	a5,556(a5)
	bne	a5,zero,.L1486
	lw	a5,-192(s0)
	lw	a4,-188(s0)
	lbu	a2,256(s9)
	slli	a5,a5,1
	or	a5,a5,a4
	lw	a4,-196(s0)
	lw	a3,64(s9)
	li	a1,-33554432
	slli	a4,a4,2
	or	a5,a5,a4
	lw	a4,-184(s0)
	addi	a1,a1,-1
	andi	a2,a2,-8
	slli	a4,a4,25
	and	a3,a3,a1
	or	a5,a5,a2
	or	a4,a3,a4
	sb	a5,256(s9)
	sw	a4,64(s9)
	j	.L1189
.L1511:
	li	a5,16384
	add	a5,s9,a5
	lbu	a3,65(a5)
	j	.L1101
.L1497:
	sw	a2,1580(s4)
	mv	a1,s2
	addi	a2,a2,956
	mv	a0,s4
	call	IspSetGdcConfig
	j	.L925
.L1292:
	li	s3,1
	mv	s8,s3
.L956:
	lw	a5,-348(s0)
	lw	a1,-220(s0)
	li	a3,0
	lw	a2,8(a5)
	mv	a0,s4
	sw	t2,-184(s0)
	sw	a6,-180(s0)
	call	__EncAdapterMemFlushCache
	lw	a1,-304(s0)
	lw	a2,8(s6)
	li	a3,0
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	li	a4,4096
	add	a4,s9,a4
	lw	a3,564(a4)
	li	a1,1
	lw	a6,-180(s0)
	lw	t2,-184(s0)
	ble	a3,a1,.L1297
	li	a2,16384
	add	a2,s9,a2
	lw	a4,568(a4)
	lw	a3,532(a2)
	li	s2,0
	rem	a4,a4,a3
	bne	a4,zero,.L1479
	lw	a5,-224(s0)
	beq	a5,zero,.L958
	lw	a4,584(a2)
	sw	zero,588(a2)
	ble	a4,zero,.L1300
	lw	a5,-260(s0)
	addi	a4,a5,36
	li	a5,0
.L959:
	sw	zero,4(a4)
	sw	zero,8(a4)
	sw	zero,12(a4)
	sw	zero,16(a4)
	sw	zero,24(a4)
	sw	zero,0(a4)
	lw	a3,584(a2)
	addi	a5,a5,1
	addi	a4,a4,64
	blt	a5,a3,.L959
	sw	a5,-224(s0)
	li	s2,1
.L958:
	lw	a5,-208(s0)
	li	s4,2
	lw	a4,0(a5)
	bleu	a4,s4,.L1548
.L961:
	li	a5,16384
	add	a4,s9,a5
	lbu	a4,1008(a4)
	beq	a4,zero,.L1302
	ble	s11,zero,.L1302
	mul	a5,a6,s3
	li	s4,0
	li	t6,0
	sw	s6,-396(s0)
	sw	s9,-196(s0)
	mv	s6,s4
	mv	t5,s10
	li	a0,0
	sw	zero,-236(s0)
	sw	zero,-292(s0)
	sw	a5,-332(s0)
	slli	a5,s3,1
	sw	a5,-336(s0)
	sw	zero,-240(s0)
	sw	zero,-248(s0)
	sw	zero,-296(s0)
	li	s5,0
	sw	zero,-180(s0)
	sw	zero,-188(s0)
	sw	zero,-184(s0)
	li	t4,1
	sw	s1,-388(s0)
	sw	s7,-392(s0)
	mv	t1,t6
	mv	s4,s3
	mv	s9,s11
	mv	s10,s11
.L995:
	add	s7,t1,s4
	mv	a3,s4
	bgtu	s9,s7,.L964
	mv	a3,s10
.L964:
	ble	a6,zero,.L965
	lw	a5,-196(s0)
	li	s11,4096
	li	t0,0
	add	a5,a5,s11
	sw	s9,-312(s0)
	sw	s10,-320(s0)
	sw	a5,-216(s0)
	mv	s10,s8
	mv	a7,s6
	mv	s8,s2
	addi	s1,s0,-172
	sw	s4,-316(s0)
	sw	a3,-300(s0)
	mv	t3,t0
	sw	t1,-344(s0)
	mv	s9,t2
	mv	a2,a6
	sw	s7,-324(s0)
	sw	s6,-328(s0)
	sw	a0,-252(s0)
	mv	s2,t5
.L994:
	add	a5,s10,t3
	mv	s6,a2
	bleu	a6,a5,.L966
	mv	s6,s10
.L966:
	lw	a4,-300(s0)
	slli	s4,a7,1
	add	s4,s4,a7
	mul	s6,s6,a4
	lw	a4,-304(s0)
	slli	s4,s4,3
	li	a1,16384
	add	s4,a4,s4
	slli	a4,t3,1
	sw	a4,-244(s0)
	lw	a4,-196(s0)
	sw	s10,-276(s0)
	slli	s3,a7,2
	add	s11,a4,a1
	mv	s10,s9
	li	a3,0
	mv	s9,s2
	li	s7,2
	mv	s2,s8
	sw	a6,-272(s0)
	sw	t3,-308(s0)
	sw	a2,-280(s0)
	sw	a5,-284(s0)
	sw	a7,-264(s0)
	mv	s8,s11
.L993:
	lw	a5,-244(s0)
	lw	a4,-256(s0)
	mv	s11,a3
	add	a5,a5,a3
	mv	a2,a4
	ble	a4,a5,.L967
	mv	a2,a5
.L967:
	lw	a5,-200(s0)
	beq	a5,zero,.L968
	lw	a4,-196(s0)
	li	a5,12288
	add	a5,a4,a5
	lw	a1,-600(a5)
	slli	a4,a2,4
	lw	a5,-680(a5)
	divu	a4,a4,a1
	addi	a5,a5,-1
	sw	a4,-248(s0)
	bleu	a4,a5,.L968
	sw	a5,-248(s0)
.L968:
	beq	s2,zero,.L970
	lw	a5,484(s8)
	sw	zero,-236(s0)
	blt	a2,a5,.L970
	lw	a1,480(s8)
	sub	a5,a2,a5
	lw	a4,540(s8)
	div	a1,a5,a1
	addi	a5,a4,-1
	sw	a1,-236(s0)
	ble	a1,a5,.L970
	sw	a5,-236(s0)
.L970:
	lw	a5,-252(s0)
	sw	a2,-268(s0)
	sw	a3,-232(s0)
	sub	a5,a5,s3
	sw	a5,-204(s0)
	addi	a5,s3,2
	sw	a5,-192(s0)
	mv	a5,s8
	mv	s8,s9
	mv	s9,s2
	mv	s2,a5
.L992:
	lw	a5,-204(s0)
	lw	a4,-228(s0)
	add	a5,a5,s3
	mv	t3,a4
	ble	a4,a5,.L972
	mv	t3,a5
.L972:
	beq	s9,zero,.L973
	lw	a4,476(s2)
	li	a5,0
	blt	t3,a4,.L974
	lw	a5,472(s2)
	sub	a4,t3,a4
	lw	a3,544(s2)
	div	a5,a4,a5
	addi	a4,a3,-1
	ble	a5,a4,.L974
	mv	a5,a4
.L974:
	lw	a4,540(s2)
	mul	a5,a5,a4
	lw	a4,-236(s0)
	add	a5,a5,a4
	sw	a5,-224(s0)
.L973:
	lw	a4,-220(s0)
	slli	a5,s3,2
	sw	zero,0(s1)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,12(s1)
	sw	zero,16(s1)
	sw	zero,20(s1)
	sw	zero,24(s1)
	add	a5,a4,a5
	lw	a4,0(a5)
	slli	a4,a4,21
	srai	a4,a4,21
	sw	a4,-172(s0)
	lw	a4,0(a5)
	slli	a4,a4,11
	srai	a4,a4,22
	sw	a4,-168(s0)
	lw	a4,0(a5)
	srli	a4,a4,21
	andi	a4,a4,1
	sw	a4,-164(s0)
	lw	a4,0(a5)
	srli	a4,a4,23
	andi	a4,a4,127
	sw	a4,-160(s0)
	lw	a5,0(a5)
	srli	a5,a5,30
	sw	a5,-156(s0)
	lw	a5,8(s4)
	srli	a5,a5,12
	slli	a5,a5,4
	sw	a5,-148(s0)
	lw	a4,0(s4)
	beq	s11,zero,.L1549
	beq	s11,t4,.L1550
	beq	s11,s7,.L1551
	srli	a4,a4,18
	andi	a4,a4,63
	sb	a4,-151(s0)
	lw	a4,0(s4)
	srli	a4,a4,30
	sb	a4,-150(s0)
	lbu	a4,7(s4)
.L977:
	sb	a4,-149(s0)
	beq	s10,zero,.L980
	mv	a0,s10
	li	a2,28
	mv	a1,s1
	sw	t3,-212(s0)
	call	memcpy
	lw	a5,-148(s0)
	lw	t3,-212(s0)
	addi	s10,s10,28
	li	t4,1
.L980:
	mul	a5,s6,a5
	lbu	a3,-149(s0)
	lbu	a4,-151(s0)
	lw	a2,-180(s0)
	mul	a3,a3,s6
	add	a5,s5,a5
	sltu	s5,a5,s5
	add	a2,s5,a2
	mv	s5,a5
	sw	a2,-180(s0)
	mul	a5,a4,s6
	lw	a4,-184(s0)
	add	a4,a4,a3
	sw	a4,-184(s0)
	lw	a4,-188(s0)
	add	a5,a4,a5
	sw	a5,-188(s0)
	beq	s9,zero,.L981
	lw	a5,-224(s0)
	lw	a4,-260(s0)
	lw	a3,-164(s0)
	slli	a5,a5,6
	add	a5,a4,a5
	lw	a4,36(a5)
	add	a4,a4,s6
	sw	a4,36(a5)
	beq	a3,zero,.L982
	lw	a4,40(a5)
	add	a4,a4,s6
	sw	a4,40(a5)
.L981:
	lw	a5,212(s8)
	addi	a4,a5,-1
	bleu	a4,t4,.L985
	addi	a5,a5,-5
	bleu	a5,s7,.L985
.L986:
	lw	a5,-200(s0)
	bne	a5,zero,.L1552
.L987:
	lw	a5,-216(s0)
	lw	a4,564(a5)
	li	a5,4
	beq	a4,a5,.L1553
.L989:
	lw	a5,-208(s0)
	lw	a5,0(a5)
	bleu	a5,s7,.L1554
.L1288:
	lw	a5,-192(s0)
	addi	s3,s3,1
	addi	s11,s11,2
	bne	a5,s3,.L992
	lw	a3,-232(s0)
	mv	a5,s2
	mv	s2,s9
	mv	s9,s8
	mv	s8,a5
	addi	a5,a3,1
	li	a3,1
	bne	a5,s7,.L1307
	lw	a2,-280(s0)
	lw	a5,-284(s0)
	lw	a7,-264(s0)
	mv	s8,s2
	lw	a6,-272(s0)
	mv	s2,s9
	mv	s9,s10
	lw	s10,-276(s0)
	mv	t3,a5
	add	a7,a7,s10
	sub	a2,a2,s10
	bgt	a6,a5,.L994
	mv	t2,s9
	mv	t5,s2
	lw	s4,-316(s0)
	mv	s2,s8
	lw	s9,-312(s0)
	mv	s8,s10
	lw	s7,-324(s0)
	lw	s6,-328(s0)
	lw	a0,-252(s0)
	lw	s10,-320(s0)
.L965:
	lw	a5,-336(s0)
	mv	t1,s7
	sub	s10,s10,s4
	add	a0,a0,a5
	lw	a5,-332(s0)
	add	s6,s6,a5
	bgt	s9,s7,.L995
	lw	s1,-388(s0)
	lw	s7,-392(s0)
	lw	s6,-396(s0)
	lw	s9,-196(s0)
	mv	s10,t5
.L963:
	lw	a5,212(s10)
	li	a4,1
	addi	a3,a5,-1
	bleu	a3,a4,.L996
	addi	a5,a5,-5
	li	a4,2
	bleu	a5,a4,.L996
.L997:
	lw	a5,-200(s0)
	bne	a5,zero,.L1555
.L998:
	lw	a5,-384(s0)
	lw	a1,-188(s0)
	lw	a4,-184(s0)
	mv	a2,a5
	srai	a3,a5,31
	divu	a4,a4,a5
	lw	s2,-180(s0)
	li	s3,16384
	add	s3,s9,s3
	mv	a0,s5
	divu	a5,a1,a5
	sw	a4,416(s3)
	mv	a1,s2
	sw	a5,424(s3)
	call	__udivdi3
	sw	a0,420(s3)
	or	a5,s5,s2
	bne	a5,zero,.L1556
	lla	a4,.LC82
	lw	a5,0(a4)
	lw	a4,4(a4)
.L999:
	mv	a2,a5
	li	a5,16384
	add	a5,s9,a5
	sw	a2,432(a5)
	sw	a4,436(a5)
	lw	a4,20(s6)
	sw	a4,440(a5)
	lw	a4,-348(s0)
	lw	a4,20(a4)
	sw	a4,444(a5)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	s3,a0
	mv	s4,a1
	lw	a0,-376(s0)
	lw	a1,-380(s0)
	li	a2,1000
	li	a3,0
	call	__divdi3
	li	a5,4096
	add	a5,s9,a5
	sub	a2,s3,a0
	sub	a4,s4,a1
	sgtu	s3,a2,s3
	lw	a1,-108(a5)
	sub	a4,a4,s3
	sw	a4,-44(a5)
	sw	a2,-48(a5)
	lw	a0,-112(a5)
	bgt	a4,a1,.L1002
	beq	a4,a1,.L1557
.L1001:
	li	a3,4096
	sw	a0,-112(a5)
	sw	a1,-108(a5)
	add	a3,s9,a3
	lw	a5,-104(a3)
	lw	a0,-100(a3)
	lw	a1,-72(a3)
	add	a6,a5,a2
	sltu	a5,a6,a5
	add	a0,a0,a4
	addi	a1,a1,1
	add	a5,a5,a0
	sw	a1,-72(a3)
	sw	a6,-104(a3)
	sw	a5,-100(a3)
	li	a1,1
	ble	a4,zero,.L1558
.L1003:
	lw	a4,-64(a3)
	li	a5,4096
	add	a5,s9,a5
	add	a4,a4,a1
	sw	a4,-64(a3)
	lw	a5,564(a5)
.L1005:
	beq	a5,zero,.L1006
.L948:
	lw	a4,-372(s0)
	lw	a5,-368(s0)
	li	s6,4096
	add	s6,s9,s6
	mul	a0,a5,a4
	li	s5,4096
	mv	s3,s5
	addi	s3,s3,-396
	addi	s5,s5,-412
	add	s5,s9,s5
	add	s3,s9,s3
	call	__floatsisf
	mv	s4,a0
	lw	a0,-320(s6)
	call	__floatunsisf
	mv	a1,s4
	call	__divsf3
	mv	a5,a0
	lw	a0,-316(s6)
	sw	a5,-396(s6)
	call	__floatunsisf
	mv	a1,s4
	call	__divsf3
	sw	a0,-420(s6)
.L1007:
	lw	a0,100(s5)
	addi	s5,s5,4
	call	__floatunsisf
	mv	a1,s4
	call	__divsf3
	sw	a0,-4(s5)
	bne	s3,s5,.L1007
	li	s5,16384
	add	s5,s9,s5
	lw	a5,528(s5)
	beq	a5,zero,.L1006
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a5,552(s5)
	mv	s3,a0
	mv	s4,a1
	bne	a5,zero,.L1559
.L1008:
	mv	a0,s9
	call	CommonUpdateMotionSearchReuslt
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	li	a4,4096
	add	a4,s9,a4
	sub	s3,a0,s3
	sgtu	a3,s3,a0
	sub	a5,a1,s4
	lw	a2,-124(a4)
	sub	a5,a5,a3
	sw	a5,-36(a4)
	sw	s3,-40(a4)
	lw	a3,-128(a4)
	bgt	a5,a2,.L1010
	beq	a5,a2,.L1560
.L1009:
	li	a1,4096
	sw	a3,-128(a4)
	sw	a2,-124(a4)
	add	a1,s9,a1
	lw	a4,-120(a1)
	lw	a2,-116(a1)
	lw	a3,-80(a1)
	add	a0,a4,s3
	sltu	a4,a0,a4
	add	a2,a2,a5
	add	a4,a4,a2
	addi	a3,a3,1
	sw	a4,-116(a1)
	sw	a0,-120(a1)
	sw	a3,-80(a1)
	li	a4,1
	ble	a5,zero,.L1561
.L1011:
	lw	a5,-76(a1)
	add	a5,a5,a4
	sw	a5,-76(a1)
	j	.L1006
.L921:
	sw	zero,1712(a5)
.L923:
	li	a5,16384
	add	a5,s9,a5
	sw	zero,1716(a5)
	sw	zero,1720(a5)
	li	a4,0
	j	.L919
.L1536:
	mv	a7,a2
	j	.L1098
.L1526:
	li	a5,20480
	addi	a5,a5,-1912
	add	a5,s9,a5
	li	a6,0
	lla	s5,.LANCHOR0+764
	lla	s4,.LANCHOR0+920
	lla	s3,.LANCHOR0+1076
	lla	t2,.LANCHOR0+1232
	lla	t5,.LANCHOR0+1388
	lla	t4,.LANCHOR0+1544
	li	t3,156
.L1023:
	add	a4,a0,a6
	add	a7,s5,a4
	lbu	t1,0(a7)
	add	a7,s4,a4
	addi	a6,a6,52
	sb	t1,0(a5)
	lbu	t1,0(a7)
	add	a7,s3,a4
	addi	a5,a5,1
	sb	t1,2(a5)
	lbu	t1,0(a7)
	add	a7,t2,a4
	sb	t1,5(a5)
	lbu	t1,0(a7)
	add	a7,t5,a4
	add	a4,t4,a4
	sb	t1,8(a5)
	lbu	a7,0(a7)
	sb	a7,11(a5)
	lbu	a4,0(a4)
	sb	a4,20(a5)
	bne	a6,t3,.L1023
	j	.L1024
.L1532:
	mv	a5,a2
	j	.L1091
.L1531:
	mv	a3,a4
	add	a4,a6,a0
	lbu	a4,104(a4)
	sb	a3,-1874(a5)
	li	a2,31
	li	a3,20480
	addi	a5,a4,2
	add	a4,s9,a3
	ble	a5,a2,.L1091
	j	.L1532
.L1529:
	mv	a4,a5
	j	.L1079
.L1534:
	mv	a7,a1
	j	.L1095
.L1533:
	mv	t5,t2
	j	.L1093
.L1535:
	mv	t5,a7
	j	.L1096
.L1537:
	li	a5,4096
	addi	a5,a5,-1748
	add	s2,s9,a5
	mv	a5,s8
	j	.L1185
.L1507:
	li	a1,1
	mv	a0,s9
	call	h265UpdateAlterFrameRate
	sb	zero,-1627(s3)
	j	.L930
.L1210:
	li	a2,-33554432
	addi	a2,a2,-1
	and	a4,a4,a2
	lbu	a3,256(s9)
	sw	a4,64(s9)
	li	a4,20480
	li	a2,4096
	addi	a4,a4,-1751
	andi	a3,a3,-8
	addi	a2,a2,-1748
	add	a4,s9,a4
	sb	a3,256(s9)
	add	s2,s9,a2
	sw	a4,-200(s0)
	j	.L1213
.L1225:
	li	a2,-33554432
	lbu	a3,256(s9)
	addi	a2,a2,-1
	and	a4,a4,a2
	sw	a4,64(s9)
	li	a2,4096
	li	a4,20480
	andi	a3,a3,-8
	addi	a2,a2,-1748
	addi	a4,a4,-1751
	sb	a3,256(s9)
	add	s2,s9,a2
	add	t5,s9,a4
	j	.L1228
.L1211:
	mv	a2,s11
	lla	a1,.LC106
	addi	a0,s0,-84
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	sprintf
	li	a1,4096
	lw	a2,4(s2)
	addi	a1,a1,-464
	addi	a7,s0,-84
	add	a1,s9,a1
	mv	a0,s2
	li	a6,8
	li	a5,0
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	bne	a0,zero,.L1562
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,8(s2)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L1212
.L1226:
	mv	a2,t2
	lla	a1,.LC106
	addi	a0,s0,-84
	sw	t3,-220(s0)
	sw	t1,-216(s0)
	sw	t4,-212(s0)
	sw	t5,-204(s0)
	sw	t2,-200(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	sprintf
	lw	a2,4(s2)
	li	a1,4096
	addi	a1,a1,-464
	addi	a7,s0,-84
	add	a1,s9,a1
	mv	a0,s2
	li	a6,8
	li	a5,0
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	lw	t2,-200(s0)
	lw	t5,-204(s0)
	lw	t4,-212(s0)
	lw	t1,-216(s0)
	lw	t3,-220(s0)
	bne	a0,zero,.L1563
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,8(s2)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L1227
.L985:
	lw	a5,136(s8)
	bne	a5,t4,.L986
	lw	a0,-196(s0)
	mv	a2,s6
	mv	a1,s1
	sw	t3,-212(s0)
	call	CommonMbMvStatInfo
	lw	a5,-200(s0)
	lw	t3,-212(s0)
	li	t4,1
	beq	a5,zero,.L987
.L1552:
	lw	a4,-196(s0)
	li	a5,12288
	add	a5,a4,a5
	lw	a3,-596(a5)
	slli	a4,t3,4
	lw	a5,-676(a5)
	divu	a4,a4,a3
	addi	a5,a5,-1
	sw	a4,-240(s0)
	bleu	a4,a5,.L988
	sw	a5,-240(s0)
.L988:
	lw	a0,-196(s0)
	li	a5,12288
	lw	a3,-240(s0)
	add	a5,a0,a5
	lw	a5,-680(a5)
	lw	a1,-288(s0)
	mv	a4,s6
	mul	a5,a3,a5
	lw	a3,-248(s0)
	mv	a2,s1
	sw	t3,-212(s0)
	sw	a5,-292(s0)
	add	a5,a5,a3
	mv	a3,a5
	sw	a5,-296(s0)
	call	CommonRegionLinkStat
	lw	a5,-216(s0)
	lw	t3,-212(s0)
	li	t4,1
	lw	a4,564(a5)
	li	a5,4
	bne	a4,a5,.L989
.L1553:
	lw	a5,-208(s0)
	lw	a5,0(a5)
	bgtu	a5,s7,.L1288
	sw	t3,-400(s0)
	lla	t2,CDC_LOG_LEVEL_NAME
	lw	a1,8(t2)
	li	a4,1736
	lla	a3,.LANCHOR0+452
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a5,-216(s0)
	lbu	a2,-150(s0)
	lbu	a3,-151(s0)
	lw	a5,564(a5)
	lw	a4,-160(s0)
	lw	a6,-148(s0)
	sw	a5,-212(s0)
	lw	a5,-164(s0)
	lbu	a0,-149(s0)
	lw	a7,-172(s0)
	sw	a5,4(sp)
	lw	a5,-168(s0)
	lw	a1,-212(s0)
	sw	a2,16(sp)
	sw	a3,12(sp)
	lw	a2,-308(s0)
	lw	a3,-344(s0)
	sw	a4,8(sp)
	lw	a4,-264(s0)
	sw	a6,24(sp)
	sw	a0,20(sp)
	sw	a5,0(sp)
	mv	a6,s11
	mv	a5,s3
	lla	a0,.LC97
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,-208(s0)
	lw	t3,-400(s0)
	lla	t2,CDC_LOG_LEVEL_NAME
	lw	a5,0(a5)
	li	t4,1
	bgtu	a5,s7,.L1288
	sw	t3,-212(s0)
	lw	a1,8(t2)
	li	a4,1740
	lla	a3,.LANCHOR0+452
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	t3,-212(s0)
	lw	a5,-256(s0)
	lw	a4,-216(s0)
	lw	a2,-268(s0)
	mul	a5,a5,t3
	lw	a1,564(a4)
	lw	a4,-264(s0)
	mv	a3,t3
	lla	a0,.LC98
	add	a5,a5,a2
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	li	t4,1
	j	.L989
.L1549:
	andi	a4,a4,63
	sb	a4,-151(s0)
	lbu	a4,3(s4)
	andi	a4,a4,3
	sb	a4,-150(s0)
	lbu	a4,4(s4)
	j	.L977
.L1307:
	lw	s3,-192(s0)
	j	.L993
.L982:
	lw	a4,-172(s0)
	lw	a3,-168(s0)
	or	a2,a4,a3
	bne	a2,zero,.L983
	lw	a4,52(a5)
	add	a4,a4,s6
	sw	a4,52(a5)
	j	.L981
.L983:
	lw	a2,-196(s0)
	li	a1,16384
	mul	a4,a4,a4
	add	a2,a2,a1
	lw	a2,560(a2)
	mul	a3,a3,a3
	mul	a2,a2,a2
	add	a4,a4,a3
	ble	a4,a2,.L984
	lw	a4,44(a5)
	add	a4,a4,s6
	sw	a4,44(a5)
	j	.L981
.L1550:
	srli	a4,a4,6
	andi	a4,a4,63
	sb	a4,-151(s0)
	lw	a4,0(s4)
	srli	a4,a4,26
	andi	a4,a4,3
	sb	a4,-150(s0)
	lbu	a4,5(s4)
	j	.L977
.L1551:
	srli	a4,a4,12
	andi	a4,a4,63
	sb	a4,-151(s0)
	lw	a4,0(s4)
	srli	a4,a4,28
	andi	a4,a4,3
	sb	a4,-150(s0)
	lbu	a4,6(s4)
	j	.L977
.L984:
	lw	a4,48(a5)
	add	a4,a4,s6
	sw	a4,48(a5)
	j	.L981
.L1524:
	lw	a4,-208(s0)
	lw	a3,0(a4)
	li	a4,5
	bleu	a3,a4,.L1564
.L1280:
	lw	a0,1280(s9)
	lla	a1,.LC110
	call	EncAdapterPrintReg
	lw	a0,1284(s9)
	lla	a1,.LC111
	call	EncAdapterPrintReg
	mv	a0,s9
	lla	a1,.LC112
	call	EncAdapterPrintReg
	addi	a0,s9,256
	lla	a1,.LC113
	call	EncAdapterPrintReg
	addi	a0,s9,512
	lla	a1,.LC114
	call	EncAdapterPrintReg
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,5
	bgtu	a4,a5,.L1279
	li	a5,4096
	add	a5,s9,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lw	a5,564(a5)
	li	a4,4096
	addi	a4,a4,-1068
	lla	a3,.LANCHOR0+404
	lla	a2,.LC1
	lla	a0,.LC115
	call	_printk
	j	.L1279
.L1282:
	mv	a0,s9
	call	h265regConfig_transformReg
	mv	a0,s9
	call	h265regConfig_StartTriggerVE
	lw	a5,36(s1)
	lw	a0,40(s1)
	lw	a5,24(a5)
	jalr	a5
	bne	a0,zero,.L1565
	mv	a0,s9
	call	h265regConfig_getStreamBufHwOffset
	li	a5,16384
	add	a5,s9,a5
	lw	a0,1036(a5)
	call	BitStreamWriteOffset
	mv	a0,s9
	call	h265regConfig_clearStatus
	j	.L1283
.L1275:
	addi	a4,a3,-1
	slli	a4,a4,1
	add	s3,s3,a4
	lbu	a3,-1204(s3)
	lbu	a4,-1203(s3)
	sb	a3,-1843(a5)
	j	.L1276
.L1273:
	addi	a5,a5,-1
	slli	a5,a5,1
	add	a5,s3,a5
	lbu	a2,-1204(a5)
	lbu	a3,-1203(a5)
	sb	a2,-1845(a4)
	j	.L1274
.L1271:
	addi	a5,a5,-1
	slli	a5,a5,1
	add	a5,s3,a5
	lbu	a3,-1204(a5)
	lbu	a5,-1203(a5)
	sb	a3,-1847(a4)
	j	.L1272
.L1269:
	addi	a5,a4,-1
	slli	a5,a5,1
	add	a5,s3,a5
	lbu	a4,-1204(a5)
	lbu	a5,-1203(a5)
	sb	a4,-1849(a3)
	j	.L1270
.L1523:
	lw	a4,136(s10)
	li	a5,1
	beq	a4,a5,.L1566
.L1262:
	li	a5,20480
	add	a5,s9,a5
	sb	zero,-1850(a5)
	j	.L1268
.L1522:
	lw	a1,-288(s0)
	mv	a0,s9
	call	CommonRoiCfg
	j	.L1260
.L996:
	lw	a4,136(s10)
	li	a5,1
	bne	a4,a5,.L997
	lw	a1,-288(s0)
	mv	a0,s9
	call	CommonFrameMvStatInfo
	j	.L997
.L1557:
	bleu	a2,a0,.L1001
.L1002:
	mv	a0,a2
	mv	a1,a4
	j	.L1001
.L1530:
	neg	a5,a1
	srai	a5,a5,31
	addi	a1,a1,-1
	and	a1,a1,a5
	li	a5,31
	ble	a1,a5,.L1082
	mv	a1,a5
.L1082:
	neg	a5,a2
	srai	a5,a5,31
	addi	a2,a2,-1
	and	a2,a2,a5
	li	a5,31
	andi	a1,a1,0xff
	ble	a2,a5,.L1084
	mv	a2,a5
.L1084:
	addi	t3,t3,-6
	not	a5,t3
	srai	a5,a5,31
	and	t3,t3,a5
	li	a5,127
	andi	a2,a2,0xff
	ble	t3,a5,.L1086
	mv	t3,a5
.L1086:
	addi	a5,t1,-3
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	li	a3,127
	andi	t3,t3,0xff
	ble	a5,a3,.L1088
	mv	a5,a3
.L1088:
	li	a3,127
	andi	t1,a5,0xff
	mv	a5,a7
	bleu	a7,a3,.L1089
	mv	a5,a3
.L1089:
	andi	a7,a5,0xff
	j	.L1080
.L1302:
	li	s5,0
	sw	zero,-180(s0)
	sw	zero,-188(s0)
	sw	zero,-184(s0)
	j	.L963
.L1514:
	sh	a5,-1852(s4)
	lw	a4,88(s10)
	li	a3,2
	beq	a4,a3,.L1567
	li	a3,3
	beq	a4,a3,.L1568
	li	a3,4
	beq	a4,a3,.L1569
.L1176:
	lw	a1,140(s10)
	li	a4,-770891776
	li	a3,-1370734592
	addi	a4,a4,211
	addi	a3,a3,349
	mulh	a4,a1,a4
	srai	a0,a1,31
	li	a2,96
	mulh	a3,a1,a3
	add	a4,a4,a1
	srai	a4,a4,5
	sub	a4,a0,a4
	add	a3,a3,a1
	srai	a3,a3,5
	sub	a3,a3,a0
	sub	a4,a4,a3
	slli	a4,a4,2
	add	a5,a5,a4
	slli	a4,a5,16
	srli	a4,a4,16
	bleu	a4,a2,.L1178
	mv	a5,a2
.L1178:
	li	a4,20480
	add	a4,s9,a4
	sh	a5,-1854(a4)
	slli	a5,a5,16
	srli	a5,a5,16
	j	.L1179
.L1512:
	li	s4,0
	li	s5,0
	j	.L1132
.L943:
	li	a5,4096
	add	a5,s9,a5
	addi	a4,s0,-144
	lw	a5,564(a5)
	sw	a4,-340(s0)
	j	.L1005
.L1498:
	addi	s11,s4,1584
	addi	s8,s11,956
	mv	a0,s8
	call	mutex_lock
	mv	a1,s11
	mv	a0,s4
	call	init_bounding_box_mem
	mv	a0,s8
	sw	zero,-1536(s5)
	call	mutex_unlock
	j	.L926
.L1297:
	li	s2,0
	sw	zero,-224(s0)
	j	.L958
.L1558:
	bne	a4,zero,.L1004
	li	a5,8192
	addi	a5,a5,1808
	bgtu	a2,a5,.L1003
.L1004:
	li	a1,0
	j	.L1003
.L1560:
	bleu	s3,a3,.L1009
.L1010:
	mv	a3,s3
	mv	a2,a5
	j	.L1009
.L1300:
	mv	s2,a1
.L1479:
	sw	zero,-224(s0)
	j	.L958
.L1566:
	lw	a4,140(s10)
	li	a5,20480
	add	a5,s9,a5
	slti	a4,a4,44
	sb	a4,-1850(a5)
	lw	a3,140(s10)
	li	a4,30
	bgt	a3,a4,.L1263
	sb	zero,-1850(a5)
.L1263:
	li	a4,20480
	li	a1,503783424
	li	a3,991232
	add	a4,s9,a4
	addi	a1,a1,-1024
	addi	a3,a3,25
	li	a6,1025
	li	a0,257
	li	a2,1
	li	a5,4096
	sw	a1,-1848(a4)
	sw	a3,-1844(a4)
	sh	a6,-1840(a4)
	sh	a0,-1834(a4)
	sb	zero,-1849(a4)
	sb	zero,-1831(a4)
	sb	a2,-1838(a4)
	add	a5,s9,a5
	lbu	a5,1673(a5)
	li	a0,101847040
	li	a1,202903552
	slli	a6,a5,1
	add	a5,a5,a6
	sb	a5,-1832(a4)
	sb	a6,-1830(a4)
	li	a3,204480512
	li	a6,3
	li	a5,8192
	addi	a0,a0,-504
	addi	a1,a1,524
	addi	a3,a3,1048
	addi	a5,a5,1048
	sb	a6,-1829(a4)
	li	a6,48
	sw	a0,-1828(a4)
	sw	a1,-1824(a4)
	sw	a3,-1820(a4)
	sh	a5,-1816(a4)
	sb	a6,-1814(a4)
	lw	a6,140(s10)
	li	a5,-368140288
	li	a3,-770891776
	addi	a5,a5,235
	addi	a3,a3,211
	mulh	a5,a6,a5
	li	a1,799064064
	addi	a1,a1,-381
	srai	a0,a6,31
	mulh	a3,a6,a3
	add	a5,a5,a6
	srai	a5,a5,5
	sub	a5,a5,a0
	mulh	a1,a6,a1
	add	a3,a3,a6
	srai	a3,a3,5
	sub	a3,a3,a0
	add	a5,a5,a3
	srai	a3,a1,3
	sub	a3,a3,a0
	add	a5,a5,a3
	andi	a5,a5,0xff
	bleu	a5,a2,.L1570
	li	a3,2
	beq	a5,a3,.L1571
	li	a5,16384
	addi	a5,a5,64
	li	a3,64
	sh	a5,-1812(a4)
	sb	a3,-1813(a4)
.L1266:
	lw	a4,88(s10)
	li	a5,1
	bgtu	a4,a5,.L1262
	j	.L1268
.L1556:
	lw	a5,-384(s0)
	slli	a0,a5,8
	call	__floatsidf
	lla	a5,.LC100
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	mv	s4,a0
	mv	s3,a1
	mv	a0,s5
	mv	a1,s2
	call	__floatundidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s3
	call	__divdf3
	call	log10
	lla	a5,.LC101
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	mv	a5,a0
	mv	a4,a1
	j	.L999
.L1555:
	lw	a1,-288(s0)
	mv	a0,s9
	call	CommonRegionLinkCal
	j	.L998
.L918:
	sw	zero,1712(a5)
	sw	zero,1736(a5)
	j	.L923
.L1503:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L947
.L1480:
	addi	a5,s0,-144
	sw	a5,-340(s0)
	j	.L948
.L1504:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L1480
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1580
	lla	a3,.LANCHOR0+452
	lla	a2,.LC1
	lla	a0,.LC94
	call	_printk
	addi	a4,s0,-144
	lw	a5,564(s2)
	sw	a4,-340(s0)
	j	.L1005
.L922:
	lw	a4,1960(s9)
	sw	a4,1720(a5)
	lw	a4,2012(s9)
	j	.L919
.L1501:
	addi	s5,s0,-84
	mv	a2,s3
	lla	a1,.LC92
	mv	a0,s5
	sw	t2,-196(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	sprintf
	lw	a2,4(s8)
	li	a1,4096
	addi	a1,a1,-464
	mv	a7,s5
	add	a1,s9,a1
	mv	a0,s8
	li	a6,8
	li	a5,0
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	lw	t2,-196(s0)
	beq	a0,zero,.L940
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1572
	li	a3,1
	j	.L939
.L1500:
	addi	s5,s0,-84
	mv	a2,s3
	lla	a1,.LC90
	mv	a0,s5
	sw	t4,-200(s0)
	sw	t2,-196(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	sprintf
	lw	a2,56(s8)
	li	a1,4096
	addi	a1,a1,-464
	mv	a7,s5
	add	a1,s9,a1
	addi	a0,s8,52
	li	a6,8
	li	a5,0
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	lw	t2,-196(s0)
	lw	t4,-200(s0)
	beq	a0,zero,.L936
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1573
	li	a3,1
	j	.L935
.L1561:
	beq	a5,zero,.L1574
	li	a4,0
	j	.L1011
.L1027:
	li	t4,-858992640
	addi	t4,t4,-819
	mulhu	t4,a6,t4
	li	a7,31
	andi	t3,a5,0xff
	srli	t4,t4,2
	bgtu	a5,a7,.L1575
.L1030:
	addi	a6,a6,16
	li	a7,154
	addi	a5,a5,4
	bgt	a6,a7,.L1309
	li	a7,-858992640
	addi	a7,a7,-819
	mulhu	a7,a6,a7
	srli	a7,a7,2
	andi	a7,a7,0xff
	j	.L1029
.L1518:
	sb	zero,-1751(a4)
	lw	a2,64(s9)
	lbu	a4,256(s9)
	li	a1,-33554432
	addi	a1,a1,-1
	and	a2,a2,a1
	andi	a4,a4,-8
	sw	zero,-144(s0)
	sw	a2,64(s9)
	sb	a4,256(s9)
	beq	a3,zero,.L1576
	li	a5,4096
	addi	a5,a5,-1152
	add	s5,s9,a5
	addi	a5,s0,-84
	sw	a5,-184(s0)
	li	s2,2
.L1203:
	lw	a0,-184(s0)
	mv	a2,s8
	lla	a1,.LC106
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	sprintf
	lw	a5,20(s5)
	beq	a5,zero,.L1577
.L1200:
	addi	s8,s8,1
	addi	s5,s5,412
	bne	s8,s2,.L1324
	addi	a3,s4,156
	j	.L1199
.L1559:
	mv	a0,s9
	call	CommonProcessMotionSearchMad
	j	.L1008
.L1567:
	li	a5,48
	sh	a5,-1854(s4)
	sh	a5,-1852(s4)
	j	.L1176
.L1538:
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	li	a1,4096
	lw	a2,4(s5)
	addi	a1,a1,-464
	add	a1,s9,a1
	addi	a7,s0,-84
	li	a6,8
	li	a4,0
	li	a3,0
	mv	a0,s5
	call	PallocOneIonBuf
	bne	a0,zero,.L1578
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,8(s5)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L1186
.L1575:
	andi	t3,a7,0xff
	j	.L1030
.L1574:
	li	a5,20480
	addi	a5,a5,-481
	bgtu	s3,a5,.L1011
	li	a4,0
	j	.L1011
.L936:
	li	a5,16384
	add	a5,s9,a5
	lw	a3,60(s8)
	lw	a4,716(a5)
	add	a4,a4,a3
	sw	a4,716(a5)
	li	a3,1
	j	.L935
.L940:
	li	a5,16384
	add	a5,s9,a5
	lw	a3,8(s8)
	lw	a4,716(a5)
	add	a4,a4,a3
	sw	a4,716(a5)
	li	a3,1
	j	.L939
.L1541:
	li	a5,8192
	add	a5,s9,a5
	lbu	a5,-1988(a5)
	sb	a5,364(s4)
	j	.L1196
.L1527:
	andi	t3,a6,0xff
	j	.L1028
.L1545:
	lw	a1,20(s2)
	beq	s11,zero,.L1238
	beq	s6,zero,.L1238
	li	a4,1077952512
	addi	a4,a4,64
	mv	a5,a1
	j	.L1240
.L1239:
	addi	s8,s8,1
	addi	a5,a5,4
	beq	s8,s6,.L1238
.L1240:
	lw	a3,0(a5)
	and	a3,a3,a4
	beq	a3,zero,.L1239
	j	.L1485
.L1576:
	li	a3,4096
	addi	a3,a3,-1748
	add	a3,s9,a3
.L1199:
	lw	a1,20(a3)
	beq	s6,zero,.L1204
	mv	a4,a1
	slli	a0,s6,2
	li	a1,1061109760
	li	a2,-1061109760
	add	a0,a4,a0
	addi	a1,a1,-193
	addi	a2,a2,192
.L1205:
	lw	a5,-144(s0)
	addi	a4,a4,4
	and	a5,a5,a1
	or	a5,a5,a2
	sw	a5,-144(s0)
	srli	a7,a5,8
	srli	a6,a5,16
	sb	a5,-4(a4)
	srli	a5,a5,24
	sb	a7,-3(a4)
	sb	a6,-2(a4)
	sb	a5,-1(a4)
	bne	a4,a0,.L1205
	lw	a1,20(a3)
.L1204:
	lw	a2,8(a3)
	lw	a0,-180(s0)
	li	a3,4
	call	__EncAdapterMemFlushCache
	li	a5,4096
	add	a5,s9,a5
	lbu	a5,556(a5)
	beq	a5,zero,.L1206
	li	a4,257
	li	a5,1
	sh	a4,364(s4)
	sb	a5,366(s4)
.L1207:
	lw	a4,-208(s0)
	li	a5,20480
	add	a5,s9,a5
	lw	a4,0(a4)
	li	a3,1
	sb	zero,-1636(a5)
	sb	a3,-1752(a5)
	li	a5,2
	bgtu	a4,a5,.L1189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1728
	lla	a3,.LANCHOR1-1252
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	li	s4,4096
	add	a5,s9,s4
	lw	a2,564(a5)
	lw	a1,568(a5)
	lla	a0,.LC107
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1189
.L1571:
	li	a5,16384
	addi	a5,a5,-984
	li	a3,60
	sh	a5,-1812(a4)
	sb	a3,-1813(a4)
	j	.L1266
.L1224:
	lw	a5,-192(s0)
	lw	a4,-188(s0)
	lw	a2,-196(s0)
	slli	a5,a5,1
	lbu	a3,256(s9)
	or	a5,a5,a4
	slli	a2,a2,2
	lw	a4,64(s9)
	lw	a1,-184(s0)
	or	a5,a5,a2
	li	a2,-33554432
	addi	a2,a2,-1
	slli	a1,a1,25
	andi	a3,a3,-8
	and	a4,a4,a2
	or	a5,a5,a3
	or	a4,a4,a1
	sb	a5,256(s9)
	sw	a4,64(s9)
	j	.L1189
.L1569:
	li	a5,72
	sh	a5,-1854(s4)
	sh	a5,-1852(s4)
	j	.L1176
.L1521:
	lbu	a5,-1633(a5)
	beq	a5,zero,.L1220
.L1236:
	lw	a4,64(s9)
	lbu	a5,256(s9)
	li	a3,-33554432
	addi	a3,a3,-1
	and	a4,a4,a3
	andi	a5,a5,-8
	sw	a4,64(s9)
	sb	a5,256(s9)
	j	.L1189
.L1568:
	li	a5,64
	sh	a5,-1854(s4)
	sh	a5,-1852(s4)
	j	.L1176
.L1540:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,5
	bgtu	a4,a5,.L1189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1662
	lla	a3,.LANCHOR1-1272
	lla	a2,.LC1
	lla	a0,.LC105
	call	_printk
	j	.L1189
.L1570:
	lw	a3,-1356(a4)
	li	a5,4
	bgtu	a3,a5,.L1265
	li	a5,52
	sub	a5,a5,a3
	li	a1,32
	li	a3,64
	li	a2,15
	sb	a5,-1812(a4)
	sb	a3,-1813(a4)
	sb	a3,-1811(a4)
	sb	a1,-1847(a4)
	sb	a2,-1846(a4)
	j	.L1266
.L1544:
	li	a5,20480
	add	a5,s9,a5
	lbu	a5,-1633(a5)
	beq	a5,zero,.L1235
	j	.L1236
.L1206:
	lw	a4,64(s9)
	li	a3,33554432
	li	a5,20480
	or	a4,a4,a3
	sw	a4,64(s9)
	add	a5,s9,a5
	li	a4,1
	sb	a4,-1751(a5)
	j	.L1207
.L1542:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,5
	bgtu	a4,a5,.L1189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1485
	lla	a3,.LANCHOR1-1216
	lla	a2,.LC1
	lla	a0,.LC108
	call	_printk
	j	.L1189
.L1324:
	mv	s8,s11
	j	.L1203
.L1539:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,5
	bgtu	a4,a5,.L1189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1667
	lla	a3,.LANCHOR1-1272
	lla	a2,.LC1
	lla	a0,.LC104
	call	_printk
	j	.L1189
.L1519:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,5
	bgtu	a4,a5,.L1189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1586
	lla	a3,.LANCHOR1-1236
	lla	a2,.LC1
	lla	a0,.LC108
	call	_printk
	j	.L1189
.L1265:
	li	a5,16384
	addi	a5,a5,60
	li	a3,64
	sb	zero,-1847(a4)
	sh	zero,-1846(a4)
	sb	zero,-1844(a4)
	sh	a5,-1812(a4)
	sb	a3,-1813(a4)
	j	.L1266
.L1520:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,5
	bgtu	a4,a5,.L1189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1581
	lla	a3,.LANCHOR1-1236
	lla	a2,.LC1
	lla	a0,.LC105
	call	_printk
	j	.L1189
.L1577:
	li	a1,4096
	lw	a2,4(s5)
	lw	a7,-184(s0)
	addi	a1,a1,-464
	add	a1,s9,a1
	li	a6,8
	li	a4,0
	li	a3,0
	mv	a0,s5
	call	PallocOneIonBuf
	bne	a0,zero,.L1579
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,8(s5)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L1200
.L1488:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L902
.L1487:
	addi	a5,s0,-144
	sw	a5,-340(s0)
	j	.L903
.L1543:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,5
	bgtu	a4,a5,.L1189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1480
	lla	a3,.LANCHOR1-1216
	lla	a2,.LC1
	lla	a0,.LC105
	call	_printk
	j	.L1189
.L1547:
	beq	t3,zero,.L1482
	beq	t1,zero,.L1482
	li	a5,0
	beq	t4,zero,.L1482
.L1251:
	beq	s11,zero,.L1484
	li	a4,1077952512
	addi	a4,a4,64
	bne	s6,zero,.L1256
	j	.L1484
.L1255:
	addi	s8,s8,1
	addi	a5,a5,12
	beq	s8,s6,.L1484
.L1256:
	lw	a3,0(a5)
	and	a3,a3,a4
	beq	a3,zero,.L1255
	j	.L1485
.L1546:
	beq	s11,zero,.L1484
	bne	t4,zero,.L1481
	bne	t1,zero,.L1481
	li	a5,0
	bne	t3,zero,.L1481
.L1244:
	li	a4,1077952512
	addi	a4,a4,64
	bne	s6,zero,.L1248
	j	.L1484
.L1247:
	addi	s8,s8,1
	addi	a5,a5,8
	beq	s8,s6,.L1484
.L1248:
	lw	a3,0(a5)
	and	a3,a3,a4
	beq	a3,zero,.L1247
	j	.L1485
.L1482:
	lw	a5,20(s2)
	j	.L1251
.L1481:
	lw	a5,20(s2)
	j	.L1244
.L1578:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L1189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a5,s0,-84
	addi	a4,a4,-1685
	lla	a3,.LANCHOR1-1272
	lla	a2,.LC1
	lla	a0,.LC91
	call	_printk
	j	.L1189
.L1579:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L1189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a5,-184(s0)
	li	a4,4096
	addi	a4,a4,-1759
	lla	a3,.LANCHOR1-1252
	lla	a2,.LC1
	lla	a0,.LC91
	call	_printk
	j	.L1189
.L1563:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L1189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a5,s0,-84
	addi	a4,a4,-1503
	lla	a3,.LANCHOR1-1216
	lla	a2,.LC1
	lla	a0,.LC91
	call	_printk
	j	.L1189
.L1562:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L1189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a5,s0,-84
	addi	a4,a4,-1604
	lla	a3,.LANCHOR1-1236
	lla	a2,.LC1
	lla	a0,.LC91
	call	_printk
	j	.L1189
.L1309:
	li	a7,31
	j	.L1029
.L1565:
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1580
.L1285:
	mv	a0,s9
	call	h265regConfig_showEncPos
	lw	a0,1280(s9)
	lla	a1,.LC110
	call	EncAdapterPrintReg
	lw	a0,1284(s9)
	lla	a1,.LC111
	call	EncAdapterPrintReg
	mv	a0,s9
	lla	a1,.LC112
	call	EncAdapterPrintReg
	addi	a0,s9,256
	lla	a1,.LC113
	call	EncAdapterPrintReg
	addi	a0,s9,512
	lla	a1,.LC114
	call	EncAdapterPrintReg
	lw	a5,-208(s0)
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L1478
	li	a5,4096
	add	a5,s9,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,564(a5)
	li	a4,4096
	addi	a4,a4,-1033
	lla	a3,.LANCHOR0+404
	lla	a2,.LC1
	lla	a0,.LC117
	call	_printk
	j	.L1478
.L1525:
	sw	s4,408(sp)
	sw	s5,404(sp)
	sw	s6,400(sp)
	sw	s8,392(sp)
	sw	s11,380(sp)
	call	__stack_chk_fail
.L1548:
	sw	t2,-184(s0)
	sw	a6,-180(s0)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,1631
	lla	a3,.LANCHOR0+452
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a5,-348(s0)
	lw	a2,4(s6)
	mv	a4,s3
	lw	a1,4(a5)
	mv	a3,s8
	lla	a0,.LC95
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,-208(s0)
	lw	a6,-180(s0)
	lw	t2,-184(s0)
	lw	a4,0(a5)
	bgtu	a4,s4,.L961
	lw	a1,8(s5)
	li	a4,1633
	lla	a3,.LANCHOR0+452
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a6,-180(s0)
	lw	a4,-228(s0)
	lw	a3,-256(s0)
	mv	a2,a6
	mv	a1,s11
	lla	a0,.LC96
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	t2,-184(s0)
	lw	a6,-180(s0)
	j	.L961
.L1516:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1807
	lla	a3,.LANCHOR1-1288
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lhu	a2,-1852(s4)
	lhu	a1,-1854(s4)
	lla	a0,.LC103
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1182
.L1513:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1952
	lla	a3,.LANCHOR1-1308
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a3,136(s10)
	lw	a2,132(s10)
	lw	a1,60(s10)
	lla	a0,.LC102
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1134
.L1493:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1385
	lla	a3,.LANCHOR0+432
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	li	a1,16384
	add	a1,s9,a1
	lw	a5,1568(a1)
	lw	a4,1564(a1)
	lw	a3,1560(a1)
	lw	a2,1556(a1)
	lw	a1,1540(a1)
	lla	a0,.LC88
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L914
.L1489:
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,-1096
	lla	a3,.LANCHOR0+404
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	li	a5,20480
	add	a5,s9,a5
	lw	a2,-1348(a5)
	lw	a1,564(s3)
	lla	a0,.LC86
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,-208(s0)
	lw	a5,0(a5)
	bgtu	a5,s4,.L905
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,-1095
	lla	a3,.LANCHOR0+404
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a1,564(s3)
	lw	a3,1720(s2)
	lw	a2,1712(s2)
	lla	a0,.LC87
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L905
.L1506:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1400
	mv	a5,a0
	lla	a3,.LANCHOR0+432
	lla	a2,.LC1
	lla	a0,.LC89
	call	_printk
	j	.L917
.L1505:
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,-1113
	lla	a3,.LANCHOR0+404
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a4,-1260(s2)
	lw	a3,-1264(s2)
	lw	a2,-1268(s2)
	lw	a1,-1272(s2)
	lla	a0,.LC84
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s4,408(sp)
	j	.L899
.L902:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1105
	lla	a3,.LANCHOR0+404
	lla	a2,.LC1
	lla	a0,.LC85
	call	_printk
	j	.L1487
.L1573:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lla	a3,.LANCHOR0+452
	li	a4,1540
	lla	a2,.LC1
	lla	a0,.LC91
	call	_printk
	lw	t4,-200(s0)
	lw	t2,-196(s0)
	li	a3,1
	j	.L935
.L947:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a5,184(s10)
	li	a4,1575
	lla	a3,.LANCHOR0+452
	lla	a2,.LC1
	lla	a0,.LC93
	call	_printk
	addi	a4,s0,-144
	lw	a5,564(s2)
	sw	a4,-340(s0)
	j	.L1005
.L1572:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lla	a3,.LANCHOR0+452
	mv	a5,s5
	li	a4,1556
	lla	a2,.LC1
	lla	a0,.LC91
	call	_printk
	lw	t2,-196(s0)
	li	a3,1
	j	.L939
.L1554:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1743
	lla	a3,.LANCHOR0+452
	lla	a2,.LC1
	lla	a0,.LC6
	call	_printk
	lw	a4,-296(s0)
	lw	a3,-248(s0)
	lw	a2,-240(s0)
	lw	a1,-292(s0)
	lla	a0,.LC99
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	li	t4,1
	j	.L1288
.L1564:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,-1075
	lla	a3,.LANCHOR0+404
	lla	a2,.LC1
	lla	a0,.LC109
	call	_printk
	j	.L1280
.L1580:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,564(s4)
	li	a4,4096
	addi	a4,a4,-1043
	lla	a3,.LANCHOR0+404
	lla	a2,.LC1
	lla	a0,.LC116
	call	_printk
	j	.L1285
	.size	E214_H265EncFrame, .-E214_H265EncFrame
	.globl	e214_h265_api
	.set	gIntraNoEdgeMagnTh,gIntraMinMaxEdgeMagnTh
	.set	gChromaSatdWeight,gChromaSseWeight
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC28:
	.word	1120403456
	.align	2
.LC67:
	.word	1065353216
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC73:
	.word	0
	.word	1079574528
	.align	3
.LC82:
	.word	687194767
	.word	1079574364
	.align	3
.LC100:
	.word	0
	.word	1089454112
	.align	3
.LC101:
	.word	0
	.word	1076101120
	.data
	.align	2
	.type	e214_h265_api, @object
	.size	e214_h265_api, 40
e214_h265_api:
	.word	E214_H265Create
	.word	E214_H265Init
	.word	E214_H265Destroy
	.word	E214_H265EncFrame
	.word	E214_H265GetParameter
	.word	E214_H265SetParameter
	.word	E214_H265SetCbLowToAdap
	.word	E214_H265RequestHwStaticBuf
	.word	E214_H265ReturnHwStaticBuf
	.word	E214_H265GetVcs
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.set	.LANCHOR1,. + 4096
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 16
__FUNCTION__.24:
	.string	"E214_H265Create"
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 23
__FUNCTION__.13:
	.string	"h265InitAlterFrameRate"
	.zero	1
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 18
__FUNCTION__.15:
	.string	"h265SmartFuncInit"
	.zero	2
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 25
__FUNCTION__.12:
	.string	"h265UpdateAlterFrameRate"
	.zero	3
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 31
__FUNCTION__.22:
	.string	"h265Callback_ReturnHwStaticBuf"
	.zero	1
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 24
__FUNCTION__.21:
	.string	"h265Callback_encodeDone"
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 24
__FUNCTION__.9:
	.string	"h265SmartCalParamPerFrm"
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 22
__FUNCTION__.2:
	.string	"E214_H265GetParameter"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 22
__FUNCTION__.1:
	.string	"E214_H265SetParameter"
	.zero	2
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 24
__FUNCTION__.0:
	.string	"E214_H265SetCbLowToAdap"
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 14
__FUNCTION__.23:
	.string	"E214_H265Init"
	.zero	2
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 26
__FUNCTION__.19:
	.string	"h265RtUpdataFrameRegParam"
	.zero	2
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 26
__FUNCTION__.18:
	.string	"h265updateInputBufferInfo"
	.zero	2
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 20
__FUNCTION__.17:
	.string	"h265RtUpdataRcParam"
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 42
__FUNCTION__.20:
	.string	"h265Callback_updateEncodeParamImmediately"
	.zero	2
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 28
__FUNCTION__.11:
	.string	"h265CalLastFramePlatAreaMad"
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 28
__FUNCTION__.16:
	.string	"e214H265ComputeEncoderParam"
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 18
__FUNCTION__.14:
	.string	"h265SetEncppParam"
	.zero	2
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 17
__FUNCTION__.10:
	.string	"h265ParcelMbInfo"
	.zero	3
	.type	gChromaScale, @object
	.size	gChromaScale, 232
gChromaScale:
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
	.type	gChromaSseWeight, @object
	.size	gChromaSseWeight, 58
gChromaSseWeight:
	.half	1
	.half	1
	.half	1
	.half	2
	.half	2
	.half	3
	.half	4
	.half	5
	.half	6
	.half	8
	.half	10
	.half	12
	.half	16
	.half	20
	.half	25
	.half	32
	.half	40
	.half	50
	.half	64
	.half	80
	.half	101
	.half	128
	.half	161
	.half	203
	.half	256
	.half	322
	.half	406
	.half	512
	.half	645
	.zero	2
	.type	gTexPredMadMinTh, @object
	.size	gTexPredMadMinTh, 156
gTexPredMadMinTh:
	.ascii	"\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\f\016\016\016\016\016"
	.ascii	"\020\020\020\020\020\022\022\022\022\024\024\024\026\026\026"
	.ascii	"\030\030\030\032\032\032\034\034\034\036\036\036"
	.ascii	"\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006"
	.ascii	"\006\006\006\006\006\007\007\007\007\007\b\b\b\b\b\t\t\t\t\n"
	.ascii	"\n\n\013\013\013\f\f\f\r\r\r\016\016\016\017\017\017"
	.ascii	"\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006"
	.ascii	"\006\006\006\006\006\007\007\007\007\007\b\b\b\b\b\t\t\t\t\n"
	.ascii	"\n\n\013\013\013\f\f\f\r\r\r\016\016\016\017\017\017"
	.type	gTexPredMadMaxTh, @object
	.size	gTexPredMadMaxTh, 156
gTexPredMadMaxTh:
	.ascii	"\n\n\n\n\n\n\n\n\n\n\n\n\n\013\013\013\013\f\f\f\f\f\r\r\r\r"
	.ascii	"\r\016\016\016\016\017\017\017\020\020\020\020\020\021\021\021"
	.ascii	"\021\021\022\022\022\022\023\023\023\023"
	.ascii	"\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\b\t\t\t\t\t\n\n\n\n\n\013\013"
	.ascii	"\013\013\f\f\f\f\f\f\f\f\r\r\r\r\r\016\016\016\016\017\017\017"
	.ascii	"\017"
	.ascii	"\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006"
	.ascii	"\006\006\007\007\007\007\007\007\007\007\007\007\b\b\b\b\t\t"
	.ascii	"\t\t\t\t\t\t\n\n\n\n\n\n\n\n\n\013\013\013\013"
	.type	gTexPredMadTexTh, @object
	.size	gTexPredMadTexTh, 156
gTexPredMadTexTh:
	.ascii	"\t\t\t\t\t\n\n\n\n\n\n\n\n\013\013\013\f\f\f\f\f\f\r\r\r\r\r"
	.ascii	"\r\016\016\016\017\017\017\017\020\020\020\020\021\021\022\022"
	.ascii	"\022\022\023\023\023\023\024\024\025"
	.ascii	"\f\f\f\f\f\r\r\r\r\r\016\016\016\017\017\017\020\020\020\020"
	.ascii	"\020\020\021\021\021\022\022\022\023\023\023\024\024\024\024"
	.ascii	"\025\025\026\026\027\027\030\030\030\030\031\031\032\032\033"
	.ascii	"\033\034"
	.ascii	"\020\020\020\020\020\021\021\021\021\021\022\022\022\023\023"
	.ascii	"\023\024\024\024\025\025\025\026\026\026\027\027\027\030\030"
	.ascii	"\030\031\031\032\032\033\033\034\034\035\035\036\036\037\037"
	.ascii	"  !!\"\"#"
	.type	gTexPredMadPlatTh, @object
	.size	gTexPredMadPlatTh, 156
gTexPredMadPlatTh:
	.ascii	"\001\001\001\001\001\001\001\001\001\001\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\001\001\001\001\001\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\003\003\003\003\004\004\004\004\004\004"
	.ascii	"\004\004\005\005\005\005\005"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\003\003\003\003\003"
	.ascii	"\003\003\003\003\003\002\002\002\002\002\003\003\003\003\003"
	.ascii	"\003\003\003\003\003\004\004\004\004\005\005\005\005\006\006"
	.ascii	"\006\006\007\007\007\007\007"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\003\003\003\003\003"
	.ascii	"\003\003\003\003\003\002\002\002\002\002\003\003\003\003\003"
	.ascii	"\003\003\003\003\003\004\004\004\004\005\005\005\005\006\006"
	.ascii	"\006\006\007\007\007\007\007"
	.type	gTexPredMadNoiseTh, @object
	.size	gTexPredMadNoiseTh, 156
gTexPredMadNoiseTh:
	.ascii	"\004\004\004\004\004\004\004\004\004\004\004\004\004\004\004"
	.ascii	"\004\004\004\004\004\004\004\004\004\004\005\005\005\005\005"
	.ascii	"\006\006\006\006\007\007\007\007\007\b\b\b\b\b\b\b\b\t\t\t\t"
	.ascii	"\t"
	.ascii	"\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006"
	.ascii	"\006\006\006\006\006\006\006\006\006\006\007\007\007\007\007"
	.ascii	"\b\b\b\b\t\t\t\t\t\n\n\n\n\013\013\013\013\f\f\f\f\f"
	.ascii	"\006\006\006\006\006\006\006\006\006\006\006\006\006\006\006"
	.ascii	"\006\006\006\006\006\006\006\006\006\006\007\007\007\007\007"
	.ascii	"\b\b\b\b\t\t\t\t\t\n\n\n\n\013\013\013\013\f\f\f\f\f"
	.type	gTexPredMadAngleTh, @object
	.size	gTexPredMadAngleTh, 156
gTexPredMadAngleTh:
	.ascii	"\004\004\004\004\004\005\005\005\005\006\006\006\006\006\006"
	.ascii	"\006\006\007\007\007\007\007\007\007\b\b\b\t\t\t\t\t\t\n\n\n"
	.ascii	"\n\n\n\013\013\013\f\f\f\f\f\f\r\r\r\r"
	.ascii	"\006\006\006\006\006\007\007\007\007\b\b\b\b\b\b\b\b\t\t\t\t"
	.ascii	"\n\n\n\013\013\013\f\f\f\f\f\f\r\r\r\016\016\016\017\017\017"
	.ascii	"\020\020\020\020\020\020\021\021\021\022"
	.ascii	"\b\b\b\b\b\t\t\t\t\n\n\n\n\013\013\013\013\f\f\f\f\r\r\r\016"
	.ascii	"\016\016\017\017\017\020\020\020\021\021\021\022\022\022\023"
	.ascii	"\023\023\024\024\024\025\025\025\026\026\026\027"
	.type	gTexMadMagnTh, @object
	.size	gTexMadMagnTh, 156
gTexMadMagnTh:
	.ascii	"\004\004\004\004\004\004\004\004\004\004\004\004\004\004\004"
	.ascii	"\004\004\004\004\004\005\005\005\005\005\005\005\005\005\005"
	.ascii	"\005\005\005\005\005\005\005\005\005\005\006\006\006\006\006"
	.ascii	"\006\006\006\006\006\007\007"
	.ascii	"\003\003\003\003\003\003\003\003\003\003\003\003\003\003\003"
	.ascii	"\003\003\003\003\003\004\004\004\004\004\004\004\004\004\004"
	.ascii	"\004\004\004\004\004\004\004\004\004\004\005\005\005\005\005"
	.ascii	"\005\005\005\005\005\006\006"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\003\003\003\003\003\003\003\003\003\003"
	.ascii	"\003\003\003\003\003\003\003\003\003\003\004\004\004\004\004"
	.ascii	"\004\004\004\004\004\005\005"
	.type	gTexPredMagnNoiseTh, @object
	.size	gTexPredMagnNoiseTh, 156
gTexPredMagnNoiseTh:
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\003\003\003\003\003"
	.ascii	"\003\003\003\003\003\004\004"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\003\003\003\003\003"
	.ascii	"\003\003\003\003\003\004\004"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\003\003\003\003\003"
	.ascii	"\003\003\003\003\003\004\004"
	.type	gTexPredCostNoiseTh, @object
	.size	gTexPredCostNoiseTh, 156
gTexPredCostNoiseTh:
	.ascii	"\033\033\033\033\033\034\034\034\034\034\035\035\035\035\035"
	.ascii	"\036\036\036\036\036\037\037\037\037\037     !!!!!\"\"\"###$"
	.ascii	"$$%%%&&&''"
	.ascii	"\025\025\025\025\025\026\026\026\026\026\027\027\027\027\027"
	.ascii	"\030\030\030\030\030\030\030\030\030\030\031\031\031\031\031"
	.ascii	"\032\032\032\032\032\033\033\033\034\034\034\034\034\034\035"
	.ascii	"\035\035\036\036\036\037\037"
	.ascii	"\020\020\020\020\020\020\020\020\020\020\021\021\021\021\021"
	.ascii	"\022\022\022\022\022\022\022\022\022\022\023\023\023\023\023"
	.ascii	"\023\023\023\023\023\024\024\024\025\025\025\025\025\025\026"
	.ascii	"\026\026\026\026\026\027\027"
	.type	gTexPredMagnAngleTh, @object
	.size	gTexPredMagnAngleTh, 156
gTexPredMagnAngleTh:
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\003\003\003\003\004\004\004\004\004\005"
	.ascii	"\005\005\005\005\005\005\005"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\003\003\003\003\004\004\004\004\004\005"
	.ascii	"\005\005\005\005\005\005\005"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\003\003\003\003\004\004\004\004\004\005"
	.ascii	"\005\005\005\005\005\005\005"
	.type	gIntraMinMaxEdgeMagnTh, @object
	.size	gIntraMinMaxEdgeMagnTh, 156
gIntraMinMaxEdgeMagnTh:
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\003\003\003"
	.ascii	"\003\003\003\003\003\003\003\003\004\004\004\004\004\004\004"
	.ascii	"\005\005\005\005\005\005\005"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\003\003\003"
	.ascii	"\003\003\003\003\003\003\003\003\004\004\004\004\004\004\004"
	.ascii	"\005\005\005\005\005\005\005"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\003\003\003"
	.ascii	"\003\003\003\003\003\003\003\003\004\004\004\004\004\004\004"
	.ascii	"\005\005\005\005\005\005\005"
	.type	gIntraMinMaxNoEdgeMagnTh, @object
	.size	gIntraMinMaxNoEdgeMagnTh, 156
gIntraMinMaxNoEdgeMagnTh:
	.ascii	"\020\020\020\020\020\020\020\020\020\020\020\020\020\020\020"
	.ascii	"\020\020\020\020\020\020\020\020\020\020\020\020\030\030\030"
	.ascii	"\030\030\030\030\030\030\030\030       ((((((("
	.ascii	"\020\020\020\020\020\020\020\020\020\020\020\020\020\020\020"
	.ascii	"\020\020\020\020\020\020\020\020\020\020\020\020\030\030\030"
	.ascii	"\030\030\030\030\030\030\030\030       ((((((("
	.ascii	"\020\020\020\020\020\020\020\020\020\020\020\020\020\020\020"
	.ascii	"\020\020\020\020\020\020\020\020\020\020\020\020\030\030\030"
	.ascii	"\030\030\030\030\030\030\030\030       ((((((("
.LC0:
	.word	2
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	1
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.type	gInterMinMaxMagnTh, @object
	.size	gInterMinMaxMagnTh, 104
gInterMinMaxMagnTh:
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\003\003\003\003\003\003\003\003\004\004\004\004\004\004\004"
	.ascii	"\005\005\005\006\006\006\006"
	.ascii	"\002\002\002\002\002\002\002\002\002\002\002\002\002\002\002"
	.ascii	"\002\002\002\002\002\003\003\003\003\003\003\003\003\003\003"
	.ascii	"\004\004\004\004\004\004\004\004\005\005\005\005\005\006\006"
	.ascii	"\006\006\006\007\007\007\007"
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 18
__FUNCTION__.8:
	.string	"h265InterSplitCfg"
	.zero	2
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 14
__FUNCTION__.7:
	.string	"h265LambdaCfg"
	.zero	2
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 19
__FUNCTION__.6:
	.string	"h265SmartEncMapCfg"
	.zero	1
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 16
__FUNCTION__.5:
	.string	"h265PSkipMapCfg"
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 18
__FUNCTION__.4:
	.string	"h265AlterFRMapCfg"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 11
__FUNCTION__.3:
	.string	"h265MapCfg"
	.zero	1
	.type	gSaoDenoiseFilStr, @object
	.size	gSaoDenoiseFilStr, 16
gSaoDenoiseFilStr:
	.ascii	"\020\001"
	.ascii	"\034\007"
	.ascii	" \017"
	.ascii	" \023"
	.ascii	"\037\030"
	.ascii	"\036\031"
	.ascii	"\035\032"
	.string	""
	.string	""
	.section	.srodata,"a"
	.align	2
	.type	b16YCoorMap, @object
	.size	b16YCoorMap, 4
b16YCoorMap:
	.string	""
	.string	""
	.ascii	"\020\020"
	.type	b16XCoorMap, @object
	.size	b16XCoorMap, 4
b16XCoorMap:
	.string	""
	.string	"\020"
	.ascii	"\020"
	.globl	__floatsisf
	.globl	__floatundidf
	.globl	__floatsidf
	.globl	__udivdi3
	.globl	__fixunsdfsi
	.globl	__divdf3
	.globl	__muldf3
	.globl	__floatunsidf
	.globl	__extendsfdf2
	.globl	__fixsfsi
	.globl	__addsf3
	.globl	__subsf3
	.globl	__fixunssfsi
	.globl	__mulsf3
	.globl	__divsf3
	.globl	__floatunsisf
	.globl	__divdi3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
