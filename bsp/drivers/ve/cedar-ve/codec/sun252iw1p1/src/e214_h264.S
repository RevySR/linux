	.option nopic
	.text
	.align	1
	.type	h264Callback_checkBitstreamBufIsFull, @function
h264Callback_checkBitstreamBufIsFull:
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
	.size	h264Callback_checkBitstreamBufIsFull, .-h264Callback_checkBitstreamBufIsFull
	.align	1
	.globl	E214_H264GetVcs
	.type	E214_H264GetVcs, @function
E214_H264GetVcs:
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
	.size	E214_H264GetVcs, .-E214_H264GetVcs
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mAlterFrame Function only allowed to be enabled after initialization!\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC3:
	.string	"src_fr:%d, dst_fr:%d, frame_num:%d, frameRateRatio:%d\n"
	.align	2
.LC4:
	.string	"\n"
	.text
	.align	1
	.type	h264UpdateAlterFrameRate, @function
h264UpdateAlterFrameRate:
	addi	sp,sp,-64
	li	a5,16384
	sw	s0,56(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	add	a5,a0,a5
	lw	a5,1048(a5)
	lw	a4, 736(tp)
	sw	a4, -52(s0)
	li	a4, 0
	beq	a5,zero,.L50
	sw	s4,40(sp)
	li	s4,20480
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s6,32(sp)
	add	s4,a0,s4
	lbu	a5,-1796(s4)
	mv	s3,a0
	mv	s6,a1
	li	s2,0
	li	s1,0
	bne	a5,zero,.L51
.L11:
	bne	s6,zero,.L52
.L48:
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s6,32(sp)
.L6:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L53
	lw	ra,60(sp)
	lw	s0,56(sp)
	addi	sp,sp,64
	jr	ra
.L51:
	sw	s5,36(sp)
	sw	s7,28(sp)
	lw	s7,-1792(s4)
	lw	a3,-1788(s4)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	div	s7,s7,a3
	mv	s5,a2
	bleu	a4,a5,.L54
.L12:
	beq	s7,zero,.L47
	li	a5,4096
	add	a5,s3,a5
	lw	a5,564(a5)
	li	a4,20480
	add	a4,s3,a4
	remu	a5,a5,s7
	beq	a5,zero,.L14
	lw	a5,60(s5)
	beq	a5,zero,.L14
	li	a3,1
	li	a5,8192
	sb	a3,-1800(a4)
	add	a5,s3,a5
	sb	a3,-1988(a5)
	lw	s5,36(sp)
	lw	s7,28(sp)
	beq	s6,zero,.L48
.L52:
	li	s6,16384
	sw	s5,36(sp)
	add	s6,s3,s6
	lw	a5,1048(s6)
	li	s4,20480
	add	s4,s3,s4
	lw	s5,12(a5)
	lw	a5,16(a5)
	lw	a0,-1804(s4)
	addi	s5,s5,15
	addi	a5,a5,15
	srli	a5,a5,4
	srli	s5,s5,4
	mul	s5,s5,a5
	li	a1,0
	mv	a2,s5
	call	memset
	li	a5,8192
	li	a4,1
	add	a5,s3,a5
	sb	a4,-1988(a5)
	lw	a2,1020(s6)
	sb	zero,-56(s0)
	li	a7,0
	add	a2,a2,a4
	srli	a2,a2,1
	beq	s5,zero,.L49
	li	a1,20480
	addi	a1,a1,-1528
	li	a0,20480
	add	a1,s3,a1
	addi	a0,a0,-1784
.L17:
	remu	a3,a7,a2
	add	a5,s3,a0
	li	t1,0
	divu	a6,a7,a2
	slli	a3,a3,4
	slli	a6,a6,4
	j	.L19
.L56:
	lw	t1,24(a5)
	add	a4,a4,t1
	bleu	a4,a3,.L26
	lw	a4,20(a5)
	bgtu	a4,a6,.L26
	lw	t1,28(a5)
	add	a4,a4,t1
	bleu	a4,a6,.L26
	li	s1,0
	li	t1,1
	li	s2,0
.L18:
	addi	a5,a5,32
	beq	a5,a1,.L55
.L19:
	lw	a4,0(a5)
	beq	a4,zero,.L18
	lw	a4,16(a5)
	bleu	a4,a3,.L56
.L26:
	li	s1,1
	addi	a5,a5,32
	mv	t1,s1
	mv	s2,s1
	bne	a5,a1,.L19
.L55:
	beq	t1,zero,.L20
	lbu	a5,-56(s0)
	slli	a3,s1,6
	slli	a4,s2,7
	andi	a5,a5,32
	or	a5,a5,a3
	or	a5,a5,a4
	sb	a5,-56(s0)
.L20:
	lw	a5,-1804(s4)
	lbu	a4,-56(s0)
	add	a5,a5,a7
	sb	a4,0(a5)
	addi	a7,a7,1
	bne	s5,a7,.L17
.L49:
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	j	.L6
.L47:
	lw	s5,36(sp)
	lw	s7,28(sp)
	j	.L11
.L14:
	li	a5,8192
	sb	zero,-1800(a4)
	add	a5,s3,a5
	sb	zero,-1988(a5)
	lw	s5,36(sp)
	lw	s7,28(sp)
	j	.L11
.L50:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L6
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,184
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	j	.L6
.L53:
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	call	__stack_chk_fail
.L54:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,190
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	li	a5,4096
	add	a5,s3,a5
	lw	a3,564(a5)
	lw	a2,-1788(s4)
	lw	a1,-1792(s4)
	mv	a4,s7
	lla	a0,.LC3
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L12
	.size	h264UpdateAlterFrameRate, .-h264UpdateAlterFrameRate
	.align	1
	.globl	E214_H264Destroy
	.type	E214_H264Destroy, @function
E214_H264Destroy:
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
	beq	a0,zero,.L58
	call	vcsDestroy
.L58:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-2012(s2)
	beq	a0,zero,.L59
	call	IspDestroy
	sw	zero,-2012(s2)
.L59:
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
	mv	a0,s3
	mv	a3,s6
	mv	a2,s5
	mv	a1,s4
	call	vcuUtil_ReleaseFrameRegBuf
	mv	a0,s1
	li	s3,20480
	call	HwStaticBuf_destroy
	add	s3,s1,s3
	lw	a0,-1804(s3)
	beq	a0,zero,.L60
	call	kfree
	sw	zero,-1804(s3)
	sb	zero,-1800(s3)
.L60:
	li	s3,16384
	addi	s3,s3,1096
	add	s3,s1,s3
	mv	a1,s2
	addi	a0,s3,20
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s3,72
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s3,124
	li	s2,20480
	call	PfreeOneIonBuf
	add	s2,s1,s2
	lw	a0,-1816(s2)
	beq	a0,zero,.L61
	call	vfree
	sw	zero,-1816(s2)
.L61:
	li	s2,20480
	add	s2,s1,s2
	lw	a0,-1812(s2)
	beq	a0,zero,.L62
	call	vfree
	sw	zero,-1812(s2)
.L62:
	beq	s1,zero,.L57
	mv	a0,s1
	call	vfree
.L57:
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
	.size	E214_H264Destroy, .-E214_H264Destroy
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC filed, size = %d\033[0m\n"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mp_inter_enc->isp is NULL\033[0m\n"
	.text
	.align	1
	.globl	E214_H264Create
	.type	E214_H264Create, @function
E214_H264Create:
	addi	sp,sp,-16
	li	a0,20480
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	addi	a0,a0,-1520
	call	vmalloc
	li	s2,20480
	mv	s1,a0
	beq	a0,zero,.L88
	li	a2,20480
	addi	a2,a2,-1520
	li	a1,0
	call	memset
	call	IspCreate
	add	s2,s1,s2
	sw	a0,-2012(s2)
	beq	a0,zero,.L89
.L86:
	li	a0,16384
	addi	a0,a0,608
	add	a0,s1,a0
	call	kernel_mutex_init
.L83:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L89:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L86
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1700
	lla	a3,.LANCHOR0+28
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	j	.L86
.L88:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L83
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1693
	addi	a5,s2,-1520
	lla	a3,.LANCHOR0+28
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	j	.L83
	.size	E214_H264Create, .-E214_H264Create
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"should return statis buffer."
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: \033[40;31mcannot find HwStaticBufNode_holdByHw\033[0m\n"
	.text
	.align	1
	.type	h264Callback_ReturnHwStaticBuf, @function
h264Callback_ReturnHwStaticBuf:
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
	bleu	a4,a5,.L96
.L91:
	li	a5,4096
	addi	a5,a5,-1328
	add	s1,s1,a5
	mv	a0,s1
	call	mutex_lock
	addi	a0,s1,848
	call	HwStaticBuf_dequeue
	mv	a1,a0
	beq	a0,zero,.L97
	addi	a0,s1,852
	call	HwStaticBuf_enqueue
	mv	a0,s1
	call	mutex_unlock
	li	a0,0
.L90:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L97:
	lw	a4,0(s2)
	li	a5,6
	bleu	a4,a5,.L98
.L93:
	mv	a0,s1
	call	mutex_unlock
	li	a0,-1
	j	.L90
.L96:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,557
	lla	a3,.LANCHOR0+44
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lla	a0,.LC7
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L91
.L98:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,561
	lla	a3,.LANCHOR0+44
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	j	.L93
	.size	h264Callback_ReturnHwStaticBuf, .-h264Callback_ReturnHwStaticBuf
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"%s: %s <%s:%u>: \033[40;31mpRegConf->mBufInfo.nOutBufSize is overflow: %d, %d\033[0m\n"
	.align	2
.LC10:
	.string	"wbyuv: encoding_list[%p]->valid_list"
	.align	2
.LC11:
	.string	"vbv info: startAddr = 0x%08x, endAddr = 0x%08x, offset = 0x%08x, validSize = %d, hwOffset = %d"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: AHB0: 0x%x, 0x%x, 0x%x\n"
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: pInputBuffer is null\n"
	.align	2
.LC14:
	.string	"stream info: len = %d, offset = %d; %d, %d, %d"
	.text
	.align	1
	.type	h264Callback_encodeDone, @function
h264Callback_encodeDone:
	addi	sp,sp,-128
	sw	s3,108(sp)
	li	s3,16384
	sw	ra,124(sp)
	sw	s0,120(sp)
	sw	s1,116(sp)
	addi	s0,sp,128
	sw	s2,112(sp)
	sw	s4,104(sp)
	sw	s7,92(sp)
	sw	s5,100(sp)
	sw	s6,96(sp)
	sw	s8,88(sp)
	sw	s9,84(sp)
	sw	s10,80(sp)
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
	lw	s10,36(s6)
	lw	s9,40(s6)
	call	BitStreamWriteOffset
	mv	s7,a0
	lw	a0,1036(s3)
	li	s4,4096
	addi	s4,s4,-1328
	call	BitStreamFreeBufferSize
	add	s4,s1,s4
	mv	a0,s4
	sw	zero,-104(s0)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-112(s0)
	call	mutex_lock
	addi	a0,s4,848
	call	HwStaticBuf_dequeue
	beq	a0,zero,.L153
	lw	a5,108(s5)
	lw	a6,372(a0)
	mv	s3,a0
	bgtu	a5,a6,.L154
	lw	a2,112(s5)
	lw	a1,124(s5)
	mv	a0,s8
	li	a3,0
	call	__EncAdapterMemFlushCache
	lw	a2,108(s5)
	lw	a1,124(s5)
	lw	a0,368(s3)
	li	s5,20480
	add	s5,s1,s5
	call	memcpy
	lw	a5,-1920(s5)
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	beq	a5,zero,.L106
	lw	a4,0(s8)
	li	a5,2
	bleu	a4,a5,.L155
.L107:
	li	a0,20480
	addi	a0,a0,-1928
	add	a0,s1,a0
	call	wbYuv_UpdateList
.L106:
	lw	a5,72(s6)
	beq	a5,zero,.L156
	lw	s5,4(s2)
	beq	s5,zero,.L110
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sw	a0,8(s5)
	sw	a1,12(s5)
.L110:
	lw	a5,0(s2)
	lw	a4,140(s10)
	sw	zero,-108(s0)
	lw	a2,8(a5)
	lw	a1,12(a5)
	mv	a0,s9
	addi	a3,s0,-108
	jalr	a4
	li	a4,4096
	add	a4,s1,a4
	lw	a5,572(a4)
	bne	a0,zero,.L111
	lw	a3,-108(s0)
	beq	a3,zero,.L111
	add	a5,a5,a3
	sw	a5,572(a4)
.L111:
	lw	a4,40(s2)
	sw	a4,-76(s0)
	beq	a5,zero,.L112
.L161:
	li	a4,4096
	addi	a5,a5,-1
	add	a4,s1,a4
	sw	a5,572(a4)
	li	a5,1
	sw	a5,12(s2)
.L113:
	lw	a4,0(s8)
	li	a5,2
	lw	s5,388(s3)
	bleu	a4,a5,.L157
.L114:
	lw	a7,56(s5)
	srli	a5,a7,18
	andi	a5,a5,7
	beq	a5,zero,.L115
	lw	a5,40(s5)
	lhu	a2,0(s5)
	srli	a3,a5,16
	andi	a3,a3,255
	slli	a3,a3,4
	slli	a2,a2,3
	bleu	a2,a3,.L115
	li	a3,5
	bleu	a4,a3,.L116
	lw	a2,8(s2)
	lw	a3,12(s2)
	lw	a5,4(s2)
	sw	a2,-84(s0)
	sw	a3,-80(s0)
	beq	a5,zero,.L118
.L117:
	lw	a2,8(a5)
	lw	a3,12(a5)
	sw	a2,-96(s0)
	sw	a3,-92(s0)
.L120:
	li	s6,4096
	add	s6,s1,s6
	lw	s5,288(s5)
	lw	a5,580(s6)
	lw	a3,584(s6)
	srli	s5,s5,3
	sw	s7,-104(s0)
	sub	a5,a5,a3
	add	a5,a5,s5
	sw	a5,-100(s0)
	li	a5,2
	bleu	a4,a5,.L158
.L121:
	li	s5,16384
	add	s5,s1,s5
	lw	a5,528(s5)
	beq	a5,zero,.L122
.L163:
	lw	a5,552(s5)
	beq	a5,zero,.L122
	lw	a5,384(s3)
	lw	a5,16(a5)
	slli	a4,a5,12
	blt	a4,zero,.L159
.L124:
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
	li	a0,4096
	sw	a2,-8(a5)
	sw	a3,-4(a5)
	lw	a5,0(s2)
	lw	a1,32(s2)
	lw	a2,36(s2)
	lw	a5,32(a5)
	bne	a5,zero,.L129
	addi	a0,a0,184
	add	a0,s1,a0
	call	updatePFrameHwTime
.L130:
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
	addi	a2,s0,-112
	sw	a3,724(a4)
	lw	a4,-1936(a5)
	lw	a0,-1932(a5)
	addi	a1,s0,-104
	lw	a5,8(a4)
	add	s2,s1,s2
	jalr	a5
	lw	a5,-112(s0)
	mv	a0,s4
	sw	a5,564(s2)
	call	mutex_unlock
	li	a0,0
.L99:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L160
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
	addi	sp,sp,128
	jr	ra
.L156:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,572(a5)
	bne	a5,zero,.L161
.L112:
	lw	a5,8(s2)
	bne	a5,zero,.L113
	lw	a5,12(s2)
	bne	a5,zero,.L113
	addi	a1,s3,376
	mv	a0,s1
	call	HwStaticBuf_updateRegInfo
	j	.L113
.L116:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lw	a6,48(s5)
	li	a4,685
	lla	a3,.LANCHOR0+76
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	a4,0(s8)
.L115:
	lw	a2,8(s2)
	lw	a3,12(s2)
	lw	a5,4(s2)
	sw	a2,-84(s0)
	sw	a3,-80(s0)
	bne	a5,zero,.L117
	li	a5,5
	bleu	a4,a5,.L162
.L118:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,288(s5)
	lw	a5,580(a4)
	lw	a2,584(a4)
	li	s5,16384
	srli	a4,a3,3
	sub	a5,a5,a2
	add	a5,a5,a4
	add	s5,s1,s5
	sw	a5,-100(s0)
	lw	a5,528(s5)
	sw	s7,-104(s0)
	bne	a5,zero,.L163
.L122:
	li	a5,16384
	add	a5,s1,a5
	sw	zero,488(a5)
	j	.L124
.L129:
	addi	a0,a0,88
	add	a0,s1,a0
	call	updateIFrameHwTime
	j	.L130
.L159:
	srli	a5,a5,25
	li	a0,4
	andi	s6,a5,3
	call	ThumbRatioToFactor
	bne	s6,a0,.L124
	lw	a5,488(s5)
	addi	a5,a5,1
	sw	a5,488(s5)
	j	.L124
.L154:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L164
.L104:
	mv	a0,s4
	call	mutex_unlock
	li	a0,-1
	j	.L99
.L153:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L104
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,595
	lla	a3,.LANCHOR0+76
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	j	.L104
.L160:
	sw	s11,76(sp)
	call	__stack_chk_fail
.L164:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+76
	li	a4,601
	lla	a2,.LC0
	lla	a0,.LC9
	call	_printk
	j	.L104
.L162:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,697
	lla	a3,.LANCHOR0+76
	lla	a2,.LC0
	lla	a0,.LC13
	call	_printk
	lw	a4,0(s8)
	j	.L120
.L158:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,705
	lla	a3,.LANCHOR0+76
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a5,584(s6)
	lw	a4,580(s6)
	lw	a2,-104(s0)
	lw	a1,-100(s0)
	mv	a3,s5
	lla	a0,.LC14
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L121
.L155:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,616
	lla	a3,.LANCHOR0+76
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a1,-1856(s5)
	lla	a0,.LC10
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L107
.L157:
	sw	s11,76(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	lw	a5,288(s5)
	li	a4,669
	lla	a3,.LANCHOR0+76
	lla	a2,.LC0
	lla	a0,.LC2
	lw	s11,280(s5)
	lw	s6,256(s5)
	lw	s9,264(s5)
	lw	s10,272(s5)
	sw	a5,-116(s0)
	call	_printk
	lw	a5,-116(s0)
	mv	a4,s11
	mv	a3,s10
	mv	a2,s9
	mv	a1,s6
	lla	a0,.LC11
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	lw	a4,0(s8)
	lw	s11,76(sp)
	j	.L114
	.size	h264Callback_encodeDone, .-h264Callback_encodeDone
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support VENC_IndexParamGetMvInfoData now\033[0m\n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: \033[40;31mget wbyuv err, bEnableWbYuv %d bHadInitFlag %d\n\033[0m\n"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamMBSumInfoOutput: F%d param is NULL!\033[0m\n"
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: VENC_IndexParamMBSumInfoOutput: p_mb_mad_qp_sse:%p->%p\n"
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: VENC_IndexParamMBSumInfoOutput: p_mb_mv:%p->%p\n"
	.align	2
.LC20:
	.string	"h264 do not support this %d indexType"
	.text
	.align	1
	.globl	E214_H264GetParameter
	.type	E214_H264GetParameter, @function
E214_H264GetParameter:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	li	a5,1056964608
	addi	a5,a5,6
	beq	a1,a5,.L166
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s1,a1
	mv	s3,a0
	mv	s2,a2
	bgt	a1,a5,.L167
	li	a5,780
	beq	a1,a5,.L168
	li	a5,1281
	bne	a1,a5,.L170
	li	a4,20480
	add	a4,a0,a4
	lw	a5,-1920(a4)
	beq	a5,zero,.L174
	lw	a4,-1924(a4)
	beq	a4,zero,.L174
	li	a0,20480
	addi	a0,a0,-1928
	add	a0,s3,a0
	mv	a1,a2
	call	wbYuv_GetValidBuf
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L167:
	li	a5,1056964608
	addi	a5,a5,36
	bne	a1,a5,.L170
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
.L172:
	lw	ra,28(sp)
	lw	s0,24(sp)
	li	a0,0
	addi	sp,sp,32
	jr	ra
.L170:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L196
.L176:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	li	a0,-1
	addi	sp,sp,32
	jr	ra
.L166:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L172
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,2012
	lla	a3,.LANCHOR0+100
	lla	a2,.LC0
	lla	a0,.LC15
	call	_printk
	j	.L172
.L168:
	beq	a2,zero,.L197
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
	beq	a0,zero,.L179
	lw	a1,440(s1)
	beq	a1,zero,.L179
	li	a5,4096
	add	a5,s3,a5
	lw	a2,-1796(a5)
	call	memcpy
	lw	a0,28(s2)
	beq	a0,zero,.L181
	lw	a1,444(s1)
	beq	a1,zero,.L181
	lw	a2,1520(s3)
	call	memcpy
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	j	.L172
.L174:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bgtu	a3,a4,.L176
	li	a4,20480
	add	a4,s3,a4
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a6,-1924(a4)
	lw	a1,24(a3)
	li	a4,2037
	lla	a3,.LANCHOR0+100
	lla	a2,.LC0
	lla	a0,.LC16
	call	_printk
	j	.L176
.L197:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L176
	li	a5,4096
	add	a5,a0,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,564(a5)
	li	a4,2045
	lla	a3,.LANCHOR0+100
	lla	a2,.LC0
	lla	a0,.LC17
	call	_printk
	j	.L176
.L179:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L176
	li	a5,16384
	add	a5,s3,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lw	a5,440(a5)
	li	a4,4096
	mv	a6,a0
	addi	a4,a4,-2042
	lla	a3,.LANCHOR0+100
	lla	a2,.LC0
	lla	a0,.LC18
	call	_printk
	j	.L176
.L181:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L176
	li	a5,16384
	add	a5,s3,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lw	a5,444(a5)
	li	a4,4096
	mv	a6,a0
	addi	a4,a4,-2034
	lla	a3,.LANCHOR0+100
	lla	a2,.LC0
	lla	a0,.LC19
	call	_printk
	j	.L176
.L196:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-2024
	lla	a3,.LANCHOR0+100
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	mv	a1,s1
	lla	a0,.LC20
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L176
	.size	E214_H264GetParameter, .-E214_H264GetParameter
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"bEnable %d box_width %d"
	.align	2
.LC22:
	.string	"line_width  %d"
	.align	2
.LC23:
	.string	"crop %d %d %d %d %d %d"
	.align	2
.LC24:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support VENC_IndexParamMotionDetectStatus now\033[0m\n"
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support VENC_IndexParamMotionDetectEnable now\033[0m\n"
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support VENC_IndexParamEnableMvInfo now\033[0m\n"
	.align	2
.LC27:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamROIConfig: param is NULL!\n\033[0m\n"
	.align	2
.LC28:
	.string	"%s: %s <%s:%u>: \033[40;31mRoi[%d] Rect out of range, Rect left: %d top: %d size: %dx%d, dst size %dx%d\n\033[0m\n"
	.align	2
.LC29:
	.string	"Set Roi[%d] success.\n"
	.align	2
.LC30:
	.string	"%s: %s <%s:%u>: \033[40;31mSet Roi[%d] failed!\n\033[0m\n"
	.align	2
.LC31:
	.string	"the set srcFrameRate:%d is not large than \t\t\t\t\t\t\tdstFrameRate:%d, do not use alterFrame\n"
	.align	2
.LC32:
	.string	"%s: %s <%s:%u>: Map and AlterFrame functions conflict. Disable AlterFrame.\n\n"
	.align	2
.LC33:
	.string	"%s: %s <%s:%u>: The crop function is incompatible with the scaler function,crop is preferred.\n"
	.align	2
.LC34:
	.string	"%s: %s <%s:%u>: page buf mode is invalid! use default.\n"
	.align	2
.LC35:
	.string	"%s: %s <%s:%u>: other buf mode is invalid! use default 0.\n"
	.align	2
.LC36:
	.string	"%s: %s <%s:%u>: \033[40;31mpointer of VencMBInfo can't be NULL\033[0m\n"
	.text
	.align	1
	.globl	E214_H264SetParameter
	.type	E214_H264SetParameter, @function
E214_H264SetParameter:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	ra,44(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	lw	s3,0(a0)
	li	a5,16384
	li	a4,1056964608
	add	a5,s3,a5
	addi	a4,a4,37
	lw	s4,1048(a5)
	mv	s1,a1
	bgt	a1,a4,.L199
	li	a4,1056964608
	sw	s2,32(sp)
	addi	a4,a4,4
	mv	s2,a2
	ble	a1,a4,.L298
	li	a5,-1056964608
	addi	a5,a5,-5
	add	a5,a1,a5
	li	a4,32
	bgtu	a5,a4,.L294
	lla	a4,.L208
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L208:
	.word	.L219-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L218-.L208
	.word	.L294-.L208
	.word	.L217-.L208
	.word	.L216-.L208
	.word	.L215-.L208
	.word	.L214-.L208
	.word	.L213-.L208
	.word	.L212-.L208
	.word	.L211-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L294-.L208
	.word	.L210-.L208
	.word	.L209-.L208
	.word	.L294-.L208
	.word	.L207-.L208
	.text
.L298:
	li	a4,779
	beq	a1,a4,.L201
	bgt	a1,a4,.L202
	li	a5,11
	beq	a1,a5,.L203
	bgt	a1,a5,.L204
	li	a5,7
	beq	a1,a5,.L205
	li	a5,8
	bne	a1,a5,.L294
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L231
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1940
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC24
	call	_printk
	j	.L231
.L294:
	lw	s2,32(sp)
.L199:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L299
	li	a0,-1
	j	.L198
.L202:
	li	a4,1028
	beq	a1,a4,.L222
	bgt	a1,a4,.L223
	li	a4,781
	beq	a1,a4,.L224
	li	a5,1024
	bne	a1,a5,.L294
	lw	a4,8(a2)
	lw	a5,4(a2)
	blt	a4,a5,.L244
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L300
.L248:
	li	a5,20480
	add	a5,s3,a5
	sb	zero,-1796(a5)
	j	.L231
.L223:
	li	a5,1315
	beq	a1,a5,.L226
	li	a5,1320
	bne	a1,a5,.L294
	li	a0,20480
	addi	a0,a0,-1928
	mv	a1,a2
	add	a0,s3,a0
	call	wbYuv_ReturnBufferToEmptyList
	lw	s2,32(sp)
	j	.L198
.L204:
	li	a5,22
	beq	a1,a5,.L220
	li	a5,261
	bne	a1,a5,.L294
	li	a0,8192
	addi	a0,a0,-1848
	mv	a1,a2
	add	a0,s3,a0
	li	a2,16
	call	memcpy
.L231:
	lw	s2,32(sp)
	li	a0,0
.L198:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
.L205:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L231
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1935
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC25
	call	_printk
	j	.L231
.L203:
	beq	a2,zero,.L301
	lw	a6,16(a2)
	lw	a3,24(a2)
	lw	a2,12(s4)
	add	a5,a6,a3
	bgtu	a5,a2,.L241
	lw	a5,20(s2)
	lw	a1,28(s2)
	lw	a4,16(s4)
	add	a5,a5,a1
	bgtu	a5,a4,.L241
	lw	a5,4(s2)
	li	a4,7
	bleu	a5,a4,.L302
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bgtu	a3,a4,.L231
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-1887
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC30
	call	_printk
	j	.L231
.L220:
	lw	a4,0(a2)
	li	a5,4096
	add	a5,s3,a5
	sb	a4,588(a5)
	j	.L231
.L222:
	lw	a4,1188(a5)
	beq	a4,zero,.L237
	lw	a4,712(a5)
	lw	a3,1176(a5)
	sub	a4,a4,a3
	sw	a4,712(a5)
.L237:
	li	a5,16384
	add	a5,s3,a5
	lw	a4,1136(a5)
	beq	a4,zero,.L238
	lw	a4,712(a5)
	lw	a3,1124(a5)
	sub	a4,a4,a3
	sw	a4,712(a5)
.L238:
	li	a5,16384
	add	a5,s3,a5
	lw	a4,1240(a5)
	beq	a4,zero,.L239
	lw	a4,712(a5)
	lw	a3,1228(a5)
	sub	a4,a4,a3
	sw	a4,712(a5)
.L239:
	li	a1,16384
	mv	a0,a1
	addi	a0,a0,1000
	addi	a1,a1,1308
	mv	a2,s2
	add	a1,s3,a1
	add	a0,s3,a0
	li	s1,16384
	call	set_overlay_info
	bne	a0,zero,.L231
	add	a5,s3,s1
	lw	a4,1176(a5)
	lw	a1,1124(a5)
	lw	a2,1228(a5)
	lw	a3,712(a5)
	add	a4,a4,a1
	add	a4,a4,a2
	add	a4,a4,a3
	sw	a4,712(a5)
	j	.L231
.L226:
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
	bleu	a4,s2,.L303
.L229:
	mv	a0,s3
	call	mutex_unlock
	j	.L231
.L224:
	beq	a2,zero,.L304
	sw	a2,448(a5)
	j	.L231
.L214:
	li	a5,20480
	add	a5,s3,a5
	lw	a2,0(a2)
	lw	a0,-2012(a5)
	li	a1,16384
	addi	a1,a1,1308
	add	a1,s3,a1
	call	IspSetIspbeEmbedEnable
	j	.L231
.L207:
	li	a5,4096
	add	a5,s3,a5
	lw	a2,0(a2)
	lw	a4,572(a5)
	lw	a3,576(a5)
	add	a4,a4,a2
	add	a3,a3,a4
	sw	a4,572(a5)
	sw	a3,576(a5)
	j	.L231
.L219:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L231
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1930
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC26
	call	_printk
	j	.L231
.L212:
	li	a5,20480
	add	a5,s3,a5
	lw	a0,-2012(a5)
	mv	a1,a2
	call	IspSetIspbeSharpConfig
	j	.L231
.L216:
	li	a0,8192
	addi	a0,a0,-1284
	add	a0,s3,a0
	li	a2,36
	mv	a1,s2
	call	memcpy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L231
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1981
.L297:
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a5,24(s2)
	lw	a4,20(s2)
	lw	a3,16(s2)
	lw	a2,12(s2)
	lw	a1,4(s2)
	lla	a0,.LC23
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L231
.L215:
	li	a5,20480
	add	a5,s3,a5
	lw	a2,0(a2)
	lw	a0,-2012(a5)
	li	a1,16384
	addi	a1,a1,1308
	add	a1,s3,a1
	call	IspSetIspbeEnable
	j	.L231
.L210:
	lbu	a4,0(a2)
	li	a5,4096
	add	a5,s3,a5
	sb	a4,1796(a5)
	li	a5,1
	bleu	a4,a5,.L231
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L305
.L257:
	li	a5,4096
	add	a5,s3,a5
	li	a4,1
	sb	a4,1796(a5)
	j	.L231
.L209:
	lbu	a4,0(a2)
	li	a5,4096
	add	a5,s3,a5
	sb	a4,1797(a5)
	li	a5,1
	bleu	a4,a5,.L231
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L306
.L258:
	li	a5,4096
	add	a5,s3,a5
	sb	zero,1797(a5)
	j	.L231
.L211:
	li	a5,20480
	add	a5,s3,a5
	lw	a0,-2012(a5)
	mv	a1,a2
	call	IspSetIspbeLdciConfig
	j	.L231
.L218:
	li	a0,20480
	addi	a0,a0,-1920
	mv	a1,a2
	add	a0,s3,a0
	li	a2,32
	call	memcpy
	li	a4,16384
	add	a4,s3,a4
	li	s1,20480
	add	a5,s3,s1
	sw	zero,528(a4)
	lw	a4,-1920(a5)
	bne	a4,zero,.L307
	li	a0,20480
	addi	a0,a0,-1928
	add	a0,s3,a0
	call	wbYuv_Destroy
	j	.L231
.L217:
	li	a0,8192
	addi	a0,a0,-1320
	add	a0,s3,a0
	li	a2,36
	mv	a1,s2
	li	s1,8192
	call	memcpy
	beq	s4,zero,.L232
	add	a5,s3,s1
	lw	a4,-1292(a5)
	beq	a4,zero,.L233
	lw	a5,-1288(a5)
	bne	a5,zero,.L232
.L233:
	lw	a4,12(s4)
	li	a5,8192
	add	a5,s3,a5
	sw	a4,-1292(a5)
	lw	a4,16(s4)
	sw	a4,-1288(a5)
.L232:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L231
	lla	a5,CDC_LOG_LEVEL_NAME
	li	a4,4096
	lw	a1,8(a5)
	addi	a4,a4,-1988
	j	.L297
.L213:
	li	a5,20480
	add	a5,s3,a5
	lw	a0,-2012(a5)
	mv	a1,a2
	call	IspSetIspbeTopConfig
	j	.L231
.L201:
	li	a5,20480
	add	a5,s3,a5
	lbu	a4,-1800(a5)
	li	a5,1
	beq	a4,a5,.L308
.L252:
	li	a0,8192
	addi	a0,a0,-1988
	mv	a1,s2
	add	a0,s3,a0
	li	a2,140
	call	memcpy
	j	.L231
.L241:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L231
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
	addi	a4,a4,-1898
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC28
	call	_printk
	j	.L231
.L307:
	lw	a4,-1924(a5)
	bne	a4,zero,.L231
	beq	s4,zero,.L231
	lw	a3,32(s4)
	lw	a4,-1912(a5)
	sw	a3,-1828(a5)
	lw	a3,36(s4)
	sw	a3,-1824(a5)
	lw	a3,40(s4)
	sw	a3,-1820(a5)
	beq	a4,zero,.L255
	lw	a5,-1892(a5)
	beq	a5,zero,.L255
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L309
.L256:
	li	a5,20480
	add	a5,s3,a5
	sw	zero,-1892(a5)
.L255:
	lw	a3,16(s4)
	lw	a2,12(s4)
	lw	a1,28(s4)
	li	a0,20480
	addi	a3,a3,15
	addi	a2,a2,15
	addi	a0,a0,-1928
	andi	a3,a3,-16
	andi	a2,a2,-16
	add	a0,s3,a0
	call	wbYuv_InitMem
	li	s1,20480
	li	a5,16384
	add	a5,s3,a5
	add	a4,s3,s1
	lw	a1,-1868(a4)
	lw	a2,688(a5)
	lw	a3,712(a5)
	add	a2,a2,a1
	sw	a2,688(a5)
	lw	a4,-1872(a4)
	add	a4,a3,a4
	sw	a4,712(a5)
	j	.L231
.L244:
	li	a5,20480
	add	a5,s3,a5
	lbu	a5,-1800(a5)
	bne	a5,zero,.L246
	li	a5,8192
	add	a5,s3,a5
	lbu	a5,-1988(a5)
	beq	a5,zero,.L247
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L248
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1871
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC32
	call	_printk
	j	.L248
.L308:
	lbu	a5,0(a2)
	beq	a5,zero,.L252
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L310
.L253:
	li	a5,20480
	add	a5,s3,a5
	sb	zero,-1800(a5)
	sb	zero,-1796(a5)
	j	.L252
.L301:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L231
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1903
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC27
	call	_printk
	j	.L231
.L246:
	lbu	a4,0(a2)
	bne	a4,zero,.L250
	li	a4,1
	bne	a5,a4,.L231
	li	a0,20480
	addi	a0,a0,-1796
	li	s1,20480
	mv	a1,a2
	add	a0,s3,a0
	li	a2,268
	add	s1,s3,s1
	call	memcpy
	sb	zero,-1800(s1)
	j	.L231
.L247:
	lbu	a4,0(a2)
	beq	a4,zero,.L231
	li	a5,20480
	add	a5,s3,a5
	lw	a3,-1804(a5)
	beq	a3,zero,.L311
.L251:
	li	a5,20480
	mv	a0,a5
	li	a4,1
	add	a5,s3,a5
	addi	a0,a0,-1796
	mv	a1,s2
	sb	a4,-1798(a5)
	add	a0,s3,a0
	li	a2,268
	call	memcpy
	j	.L231
.L250:
	li	a5,20480
	add	a5,s3,a5
	lw	a5,-1804(a5)
	beq	a5,zero,.L231
	j	.L251
.L302:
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
	bgtu	a4,a5,.L231
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1889
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a1,4(s2)
	lla	a0,.LC29
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L231
.L311:
	li	a0,20480
	addi	a0,a0,-1796
	mv	a1,a2
	sb	a4,-1800(a5)
	add	a0,s3,a0
	li	a2,268
	call	memcpy
	j	.L231
.L304:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L312
	lw	s2,32(sp)
	li	a0,-1
	j	.L198
.L312:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1794
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC36
	call	_printk
	lw	s2,32(sp)
	li	a0,-1
	j	.L198
.L300:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1879
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a2,8(s2)
	lw	a1,4(s2)
	lla	a0,.LC31
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L248
.L305:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1809
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC34
	call	_printk
	j	.L257
.L299:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1780
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	mv	a1,s1
	lla	a0,.LC20
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	li	a0,-1
	j	.L198
.L303:
	sw	s5,20(sp)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,-2001
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a2,1612(s1)
	lw	a1,1584(s1)
	lla	a0,.LC21
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s2,.L313
	lw	s5,20(sp)
	j	.L229
.L313:
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,-2000
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a1,1592(s1)
	lla	a0,.LC22
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	lw	s5,20(sp)
	j	.L229
.L309:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-1826
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC33
	call	_printk
	j	.L256
.L306:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1801
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC35
	call	_printk
	j	.L258
.L310:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1848
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC32
	call	_printk
	j	.L253
	.size	E214_H264SetParameter, .-E214_H264SetParameter
	.align	1
	.globl	E214_H264RequestHwStaticBuf
	.type	E214_H264RequestHwStaticBuf, @function
E214_H264RequestHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	HwStaticBuf_requestValidBuf
	beq	a0,zero,.L314
	li	a0,10
.L314:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	E214_H264RequestHwStaticBuf, .-E214_H264RequestHwStaticBuf
	.align	1
	.globl	E214_H264ReturnHwStaticBuf
	.type	E214_H264ReturnHwStaticBuf, @function
E214_H264ReturnHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	HwStaticBuf_returnValidBuf
	beq	a0,zero,.L320
	li	a0,10
.L320:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	E214_H264ReturnHwStaticBuf, .-E214_H264ReturnHwStaticBuf
	.section	.rodata.str1.4
	.align	2
.LC37:
	.string	"%s: %s <%s:%u>: \033[40;31mvalid param: %p, %p\033[0m\n"
	.text
	.align	1
	.globl	E214_H264SetCbLowToAdap
	.type	E214_H264SetCbLowToAdap, @function
E214_H264SetCbLowToAdap:
	mv	a6,a1
	beq	a0,zero,.L327
	beq	a1,zero,.L327
	li	a5,20480
	add	a0,a0,a5
	sw	a1,-1936(a0)
	sw	a2,-1932(a0)
	li	a0,0
	ret
.L327:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L339
	li	a0,-1
	ret
.L339:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1985
	mv	a5,a0
	lla	a3,.LANCHOR0+148
	lla	a2,.LC0
	lla	a0,.LC37
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	E214_H264SetCbLowToAdap, .-E214_H264SetCbLowToAdap
	.section	.rodata.str1.4
	.align	2
.LC38:
	.string	"debug_show_vcs_thread_static_time"
	.align	2
.LC39:
	.string	"%s: %s <%s:%u>: \033[40;31mp_inter_enc has not been created before Init()\033[0m\n"
	.align	2
.LC40:
	.string	"%s: %s <%s:%u>: \033[40;31mcreate e214-h264-ctx failed\033[0m\n"
	.align	2
.LC41:
	.string	"%s: %s <%s:%u>: need adt drop frame src %d dst %d.\n"
	.align	2
.LC42:
	.string	"%s: %s <%s:%u>: Notice dst fps[%d] > src[%d]\n"
	.align	2
.LC43:
	.string	"IspfeBuf"
	.align	2
.LC44:
	.string	"IspbeBuf"
	.align	2
.LC45:
	.string	"IspbeSaveBuf"
	.align	2
.LC46:
	.string	"%s: %s <%s:%u>: \033[40;31mvcsCreate failed\033[0m\n"
	.text
	.align	1
	.globl	E214_H264Init
	.type	E214_H264Init, @function
E214_H264Init:
	addi	sp,sp,-352
	sw	s0,344(sp)
	sw	s2,336(sp)
	sw	s4,328(sp)
	sw	s7,316(sp)
	sw	ra,348(sp)
	sw	s1,340(sp)
	sw	s3,332(sp)
	addi	s0,sp,352
	mv	s7,a0
	mv	s4,a1
	lla	a0,.LC38
	li	a1,0
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	call	CdcGetConfigParamterInt
	mv	s2,a0
	beq	s7,zero,.L408
	sw	s5,324(sp)
	sw	s6,320(sp)
	sw	s8,312(sp)
	sw	s9,308(sp)
	mv	s1,s7
.L341:
	bne	s2,zero,.L409
.L345:
	li	s2,4096
	add	s2,s1,s2
	li	s8,1
	li	s3,16384
	li	a5,20480
	sb	s8,561(s2)
	add	s3,s1,s3
	addi	a5,a5,-1520
	sw	a5,688(s3)
	sw	zero,544(s2)
	sw	zero,592(s2)
	li	a5,16842752
	sb	s8,452(s3)
	li	a4,11
	addi	a5,a5,257
	li	a0,4096
	sw	a4,1756(s2)
	sw	a4,1752(s2)
	sw	a5,600(s2)
	sb	zero,604(s2)
	li	a5,100
	sb	s8,606(s2)
	sb	s8,1748(s2)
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
	mv	a1,s4
	li	a2,308
	add	a0,s1,a0
	call	memcpy
	li	a0,16384
	addi	a0,a0,1096
	add	a0,s1,a0
	call	kernel_mutex_init
	lw	s3,1048(s3)
	lbu	a5,1797(s2)
	lw	s9,32(s3)
	lw	s5,36(s3)
	lw	s6,40(s3)
	sw	s9,-464(s2)
	lw	a4,36(s3)
	seqz	a3,a5
	sw	a4,-460(s2)
	lw	a4,40(s3)
	sb	a3,552(s2)
	sw	a4,-456(s2)
	beq	a5,zero,.L410
.L346:
	lw	a4,60(s3)
	li	a5,4096
	add	a5,s1,a5
	snez	a4,a4
	sw	a4,-1532(a5)
	lw	a5,36(s5)
	li	a2,0
	li	a1,0
	mv	a0,s6
	jalr	a5
	sw	a0,1280(s1)
	lw	a5,36(s5)
	li	a2,0
	li	a1,12
	mv	a0,s6
	jalr	a5
	sw	a0,1284(s1)
	lw	a5,36(s5)
	li	a2,0
	li	a1,14
	mv	a0,s6
	jalr	a5
	sw	a0,1288(s1)
	lw	a5,36(s5)
	li	a2,0
	li	a1,17
	mv	a0,s6
	jalr	a5
	sw	a0,1292(s1)
	lw	a5,36(s5)
	li	a2,0
	li	a1,23
	mv	a0,s6
	jalr	a5
	sw	a0,1296(s1)
	lw	a5,36(s5)
	mv	a0,s6
	li	a2,0
	li	a1,24
	jalr	a5
	li	s8,20480
	sw	a0,1300(s1)
	add	s8,s1,s8
	lw	s2,-2012(s8)
	beq	s2,zero,.L411
	li	a5,16384
	sw	s10,304(sp)
	sw	s11,300(sp)
	add	a5,s1,a5
	lw	a5,1000(a5)
	mv	a0,s2
	sw	a5,132(s2)
	lw	a5,1284(s1)
	sw	a5,4(s2)
	lw	a5,32(s3)
	sw	a5,120(s2)
	lw	a5,36(s3)
	sw	a5,124(s2)
	lw	a5,40(s3)
	sw	a5,128(s2)
	lw	a5,60(s3)
	sw	a5,564(s2)
	lw	a5,76(s3)
	sw	a5,576(s2)
	lw	a5,72(s3)
	sw	a5,568(s2)
	lw	a1,1300(s1)
	call	SetIspbeBaseAddress
	lw	a5,296(s4)
	sw	a5,-2024(s8)
	lw	a5,300(s4)
	sw	a5,-2020(s8)
	lw	a3,120(s3)
	lw	a5,304(s4)
	lw	a4,296(s4)
	beq	a3,zero,.L350
	beq	a5,zero,.L350
	bge	a5,a4,.L350
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,3
	bleu	a2,a3,.L412
.L351:
	li	a5,20480
	add	a5,s1,a5
	li	a4,1
	li	a2,-1
	li	a3,-1
	sw	a4,-1992(a5)
	sw	a2,-1968(a5)
	sw	a3,-1964(a5)
	lw	a4,300(s4)
	sw	a4,-1988(a5)
	lw	a4,296(s4)
	sw	a4,-1980(a5)
	lw	a4,304(s4)
	sw	a4,-1984(a5)
	j	.L352
.L350:
	bgt	a5,a4,.L413
.L353:
	li	a5,20480
	add	a5,s1,a5
	sw	zero,-1992(a5)
.L352:
	lbu	a5,45(s3)
	li	t1,16384
	add	s10,s1,t1
	sb	a5,1700(s10)
	lbu	a5,46(s3)
	li	s4,4096
	addi	s4,s4,-464
	sb	a5,1701(s10)
	lbu	a5,47(s3)
	add	s4,s1,s4
	li	a2,4096
	sb	a5,1702(s10)
	mv	a1,s4
	addi	a2,a2,-2048
	lla	a7,.LC43
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	addi	a0,s2,296
	li	s11,4096
	call	PallocOneIonBuf
	beq	a0,zero,.L414
.L406:
	lw	s10,304(sp)
	lw	s11,300(sp)
.L349:
	li	s2,-1
.L361:
	mv	a0,s1
	call	E214_H264Destroy
	lw	s5,324(sp)
	lw	s6,320(sp)
	lw	s8,312(sp)
	lw	s9,308(sp)
.L340:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L415
	lw	ra,348(sp)
	lw	s0,344(sp)
	lw	s1,340(sp)
	lw	s3,332(sp)
	lw	s4,328(sp)
	lw	s7,316(sp)
	mv	a0,s2
	lw	s2,336(sp)
	addi	sp,sp,352
	jr	ra
.L410:
	li	a5,257
	sb	s8,553(s2)
	sb	s8,556(s2)
	sb	s8,558(s2)
	sh	a5,554(s2)
	j	.L346
.L414:
	lw	a4,304(s2)
	lw	a5,712(s10)
	addi	a2,s11,-2048
	lla	a7,.LC44
	add	a5,a5,a4
	sw	a5,712(s10)
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s4
	addi	a0,s2,348
	call	PallocOneIonBuf
	bne	a0,zero,.L406
	lw	a2,352(s2)
	lw	a0,368(s2)
	li	a1,255
	call	memset
	lw	a2,356(s2)
	lw	a1,368(s2)
	mv	a0,s9
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a4,356(s2)
	lw	a5,712(s10)
	li	a2,32768
	mv	a1,s4
	add	a5,a5,a4
	sw	a5,712(s10)
	addi	a0,s2,400
	addi	a2,a2,-2048
	lla	a7,.LC45
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	bne	a0,zero,.L406
	lw	a5,712(s10)
	lw	a4,408(s2)
	mv	a0,s1
	add	a5,a5,a4
	sw	a5,712(s10)
	sw	zero,1572(s2)
	call	HwStaticBuf_init
	add	a5,s1,s11
	lw	a5,-1532(a5)
	bne	a5,zero,.L356
	addi	a5,s0,-336
	sw	a5,-340(s0)
.L357:
	mv	a0,s1
	call	H264RegCfgInitAhb0
	mv	a0,s1
	call	H264RegCfgInitAhb1
	mv	a0,s1
	li	s2,16384
	call	H264RegCfgInitAhb2
	add	s2,s1,s2
	lw	a1,1004(s2)
	mv	a0,s1
	call	h264regConfig_ahb0_getDdrBufSize
	sw	zero,-332(s0)
	sw	zero,-328(s0)
	sw	zero,-324(s0)
	sw	zero,-320(s0)
	sw	zero,-316(s0)
	sw	zero,-312(s0)
	sw	zero,-308(s0)
	sw	zero,-304(s0)
	sw	zero,-292(s0)
	sw	zero,-336(s0)
	sw	zero,-300(s0)
	sw	zero,-296(s0)
	sw	zero,-288(s0)
	lw	a5,1004(s2)
	li	a4,4096
	add	a4,s1,a4
	sw	a5,-332(s0)
	lbu	a3,552(a4)
	li	a5,1
	sw	a5,-324(s0)
	sw	a3,-328(s0)
	lbu	a3,1008(s2)
	sw	a5,-316(s0)
	sw	a5,-312(s0)
	sw	a3,-320(s0)
	sw	a5,-308(s0)
	sw	a5,-304(s0)
	sw	a5,-292(s0)
	lbu	a4,1796(a4)
	lw	a1,-340(s0)
	mv	a3,s4
	mv	a2,s1
	addi	a0,s1,1308
	call	PallocDdrBuf
	li	a5,20480
	add	a5,s7,a5
	lw	a4,-1920(a5)
	mv	s2,a0
	beq	a4,zero,.L363
	lw	a4,-1924(a5)
	bne	a4,zero,.L363
	beq	s3,zero,.L363
	lw	a3,32(s3)
	lw	a4,-1912(a5)
	sw	a3,-1828(a5)
	lw	a3,36(s3)
	sw	a3,-1824(a5)
	lw	a3,40(s3)
	sw	a3,-1820(a5)
	beq	a4,zero,.L364
	lw	a5,-1892(a5)
	beq	a5,zero,.L364
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L416
.L365:
	li	a5,20480
	add	a5,s7,a5
	sw	zero,-1892(a5)
.L364:
	lw	a3,16(s3)
	lw	a2,12(s3)
	lw	a1,28(s3)
	li	a0,20480
	addi	a3,a3,15
	addi	a2,a2,15
	addi	a0,a0,-1928
	andi	a3,a3,-16
	andi	a2,a2,-16
	add	a0,s1,a0
	call	wbYuv_InitMem
	li	s4,20480
	li	a5,16384
	add	a5,s1,a5
	add	s7,s7,s4
	lw	a2,-1868(s7)
	lw	a3,688(a5)
	lw	a4,712(a5)
	add	a3,a3,a2
	sw	a3,688(a5)
	lw	a3,-1872(s7)
	add	a4,a4,a3
	sw	a4,712(a5)
.L363:
	li	a2,144
	li	a1,0
	addi	a0,s0,-212
	call	memset
	lw	t3,4(s3)
	lw	t1,8(s3)
	lw	a7,12(s3)
	lw	a6,16(s3)
	li	a5,16384
	li	a3,4
	li	a4,5
	li	a0,1
	li	a1,2
	li	a2,3
	addi	a5,a5,1348
	sw	a3,-196(s0)
	sw	a4,-192(s0)
	sw	t3,-228(s0)
	sw	t1,-224(s0)
	sw	a7,-220(s0)
	sw	a6,-216(s0)
	sw	a0,-208(s0)
	sw	a1,-204(s0)
	sw	a2,-200(s0)
	addi	a4,s0,-228
	add	a5,s1,a5
	addi	a3,s0,-68
.L366:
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
	bne	a4,a3,.L366
	li	a0,16384
	addi	a0,a0,1348
	add	a0,s1,a0
	call	pipeline_calculate_sizes
	beq	s2,zero,.L407
	lw	s10,304(sp)
	lw	s11,300(sp)
	j	.L361
.L413:
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,5
	bgtu	a2,a3,.L353
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,20(a3)
	mv	a6,a4
	lla	a3,.LANCHOR0+172
	li	a4,1810
	lla	a2,.LC0
	lla	a0,.LC42
	call	_printk
	j	.L353
.L409:
	li	a0,576
	li	s2,20480
	call	vmalloc
	add	s2,s1,s2
	li	a2,576
	li	a1,0
	sw	a0,-1816(s2)
	call	memset
	li	a0,576
	call	vmalloc
	sw	a0,-1812(s2)
	li	a2,576
	li	a1,0
	call	memset
	j	.L345
.L411:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L349
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1784
	lla	a3,.LANCHOR0+172
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	j	.L349
.L408:
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L417
.L342:
	call	E214_H264Create
	mv	s1,a0
	beq	a0,zero,.L418
	sw	s5,324(sp)
	sw	s6,320(sp)
	sw	s8,312(sp)
	sw	s9,308(sp)
	j	.L341
.L356:
	li	a5,20480
	add	a5,s1,a5
	lw	a3,-2012(a5)
	li	a4,16384
	li	s8,4096
	addi	a4,a4,1308
	addi	s8,s8,-1536
	add	a4,s1,a4
	add	s8,s1,s8
	sw	a3,-2008(a5)
	sw	a4,-2004(a5)
	addi	a0,s0,-336
	sw	s8,-2000(a5)
	li	a2,108
	li	a1,0
	sw	a5,-344(s0)
	sw	a0,-340(s0)
	call	memset
	lw	a4,72(s3)
	li	a1,1
	li	a2,2
	sw	a4,-336(s0)
	lw	a4,76(s3)
	sw	a1,-328(s0)
	sw	a2,-320(s0)
	sw	a4,-332(s0)
	lw	a4,84(s3)
	li	a3,16384
	addi	a3,a3,688
	sw	a4,-316(s0)
	lw	a0,88(s3)
	li	a4,16384
	addi	a4,a4,708
	add	a3,s1,a3
	add	a4,s1,a4
	sw	a4,-304(s0)
	sw	a0,-312(s0)
	sw	a3,-308(s0)
	lw	a3,80(s3)
	li	a4,20480
	addi	a4,a4,-2008
	sw	a3,-300(s0)
	lla	a3,ispSetupPause
	sw	a3,-296(s0)
	lla	a3,ispGetOnlineParam
	sw	a3,-292(s0)
	add	a4,s1,a4
	lla	a3,ispUpdateOnlineParam
	sw	a3,-288(s0)
	sw	a4,-280(s0)
	lw	a4,1048(s10)
	add	s2,s2,s11
	lw	a5,-344(s0)
	lw	a4,52(a4)
	sw	a4,-276(s0)
	lw	a4,12(s3)
	sw	a4,-240(s0)
	lw	a4,-1464(s2)
	sw	a4,-232(s0)
	lw	a4,-1992(a5)
	beq	a4,zero,.L358
	lw	a5,-1984(a5)
	bgt	a5,a2,.L358
	sw	a1,-260(s0)
.L358:
	lw	a0,-340(s0)
	li	s2,4096
	add	s2,s1,s2
	call	vcsCreate
	sw	a0,-1512(s2)
	beq	a0,zero,.L419
	li	a5,20480
	mv	a1,a5
	lla	a4,h264Callback_checkBitstreamBufIsFull
	add	a5,s1,a5
	sw	a4,-1960(a5)
	lla	a2,h264Callback_updateEncodeParamImmediately
	lla	a3,h264Callback_encodeDone
	lla	a4,h264Callback_ReturnHwStaticBuf
	addi	a1,a1,-1960
	sw	a2,-1956(a5)
	sw	a3,-1952(a5)
	sw	a4,-1944(a5)
	add	a1,s1,a1
	mv	a2,s1
	call	vcsSetCallbackSubEnc
	lw	a5,-1532(s2)
	beq	a5,zero,.L357
	mv	a3,s6
	mv	a2,s5
	mv	a1,s9
	sw	zero,-1536(s2)
	mv	a0,s8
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
	j	.L357
.L419:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L406
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1877
	lla	a3,.LANCHOR0+172
	lla	a2,.LC0
	lla	a0,.LC46
	call	_printk
	lw	s10,304(sp)
	lw	s11,300(sp)
	j	.L349
.L407:
	lw	s5,324(sp)
	lw	s6,320(sp)
	lw	s8,312(sp)
	lw	s9,308(sp)
	lw	s10,304(sp)
	lw	s11,300(sp)
	j	.L340
.L418:
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L420
	li	s2,-1
	j	.L340
.L415:
	sw	s5,324(sp)
	sw	s6,320(sp)
	sw	s8,312(sp)
	sw	s9,308(sp)
	sw	s10,304(sp)
	sw	s11,300(sp)
	call	__stack_chk_fail
.L420:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1729
	lla	a3,.LANCHOR0+172
	lla	a2,.LC0
	lla	a0,.LC40
	call	_printk
	li	s2,-1
	j	.L340
.L417:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1726
	lla	a3,.LANCHOR0+172
	lla	a2,.LC0
	lla	a0,.LC39
	call	_printk
	j	.L342
.L412:
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,12(a3)
	mv	a6,a5
	lla	a3,.LANCHOR0+172
	mv	a5,a4
	lla	a2,.LC0
	li	a4,1803
	lla	a0,.LC41
	call	_printk
	j	.L351
.L416:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1925
	lla	a3,.LANCHOR0+172
	lla	a2,.LC0
	lla	a0,.LC33
	call	_printk
	j	.L365
	.size	E214_H264Init, .-E214_H264Init
	.section	.rodata.str1.4
	.align	2
.LC47:
	.string	"input_cfg_size = %d, nInputFrameRegBufCmdNum = %d"
	.align	2
.LC48:
	.string	"%s: %s <%s:%u>: Unsupported color format: %d\n"
	.align	2
.LC49:
	.string	"chID[%d], bReUseRegConf = %d, nCodingType = %d, %d, idx = %d"
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: chID[%d], is bReUseRegConf = %d, nCodingType = %d, %d\n"
	.align	2
.LC51:
	.string	"nNewCmdCnt = %d, nCurRegCnt = %d, diff = %d"
	.text
	.align	1
	.type	h264RtUpdataFrameRegParam.isra.0, @function
h264RtUpdataFrameRegParam.isra.0:
	addi	sp,sp,-400
	sw	s0,392(sp)
	sw	s1,388(sp)
	addi	s0,sp,400
	sw	s2,384(sp)
	sw	s3,380(sp)
	sw	s4,376(sp)
	sw	s6,368(sp)
	sw	s7,364(sp)
	sw	s9,356(sp)
	sw	ra,396(sp)
	sw	s5,372(sp)
	sw	s8,360(sp)
	sw	s10,352(sp)
	sw	s11,348(sp)
	mv	s1,a0
	mv	s2,a1
	mv	s9,a2
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	addi	a0,s0,-320
	li	a2,252
	li	a1,0
	mv	s4,a3
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	call	memset
	lw	a4,0(s6)
	li	s3,4096
	addi	s3,s3,-1536
	sw	zero,-360(s0)
	sw	zero,-356(s0)
	sw	zero,-352(s0)
	sw	zero,-348(s0)
	li	a5,2
	lw	s7,64(s2)
	add	s3,s1,s3
	bleu	a4,a5,.L519
.L422:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1048(a5)
	lw	a3,72(a4)
	sw	a3,-320(s0)
	beq	s4,zero,.L423
	lw	a2,1292(a5)
	li	a5,20480
	li	a3,8192
	add	a5,s1,a5
	add	a3,s1,a3
	lw	a5,-2012(a5)
	li	s8,16384
	addi	s8,s8,1308
	lw	a1,-1316(a3)
	add	a3,s1,s8
	sw	a3,-380(s0)
	sw	a5,-384(s0)
	lbu	a7,332(a2)
	lw	s10,308(a2)
	lw	a6,20(a4)
	lw	s5,8(a4)
	lw	s8,24(a4)
	li	s11,0
	beq	a1,zero,.L424
	lw	a2,64(s4)
	li	s11,1
	bleu	s5,a2,.L520
.L424:
	li	a0,8192
	addi	a0,a0,-1832
	li	a2,256
	addi	a1,s4,80
	add	a0,s1,a0
	sw	a6,-376(s0)
	sw	a7,-372(s0)
	call	memcpy
	mv	a0,s1
	li	a1,0
	call	CommonRoiCfg
	lw	a4,112(s1)
	lw	t3,204(s1)
	lw	a0,152(s1)
	lw	a1,208(s1)
	lw	a2,212(s1)
	sw	a4,-132(s0)
	lw	a4,216(s1)
	sw	t3,-128(s0)
	sw	a0,-124(s0)
	lw	t3,220(s1)
	lw	a0,232(s1)
	sw	a1,-120(s0)
	sw	a2,-116(s0)
	lw	a1,236(s1)
	lw	a2,240(s1)
	sw	a4,-112(s0)
	lw	a4,244(s1)
	sw	t3,-108(s0)
	sw	a0,-104(s0)
	sw	a4,-92(s0)
	sw	a1,-100(s0)
	sw	a2,-96(s0)
	lw	a4,20(s4)
	lw	a7,-372(s0)
	lw	a6,-376(s0)
	beq	s11,zero,.L521
	li	a5,8192
	add	s11,s1,a5
	lw	a0,-1304(s11)
	lw	a1,-1308(s11)
	li	t3,16384
	srai	a3,a0,31
	andi	a3,a3,7
	add	a3,a3,a0
	srai	a3,a3,3
	mul	a3,a3,a6
	srai	t1,a1,31
	andi	t1,t1,15
	add	t1,t1,a1
	andi	t1,t1,-16
	add	t3,s1,t3
	mv	a2,s10
	slli	a3,a3,3
	add	a3,a3,t1
	add	a4,a4,a3
	sw	a4,1508(t3)
	bne	a7,zero,.L428
	lw	a2,24(s4)
.L428:
	li	a3,5
	bgtu	s8,a3,.L433
	li	a3,3
	bgtu	s8,a3,.L434
	li	a3,1
	bgtu	s8,a3,.L522
	srli	a3,a0,31
	add	a3,a3,a0
	srai	a3,a3,1
	mul	a3,a3,a6
	li	a5,16384
	add	a5,s1,a5
	add	a3,a3,a1
	add	s10,a2,a3
	sw	s10,1512(a5)
	sw	s10,1516(a5)
	mv	a5,s10
.L432:
	li	a2,16384
	add	a2,s1,a2
	lw	a2,1620(a2)
	sw	a4,-316(s0)
	sw	s10,-312(s0)
	sw	a5,-308(s0)
	bne	a2,zero,.L523
.L439:
	li	s5,20480
	add	s5,s1,s5
	lw	a5,-1936(s5)
	lw	a1,8(s4)
	lw	a2,12(s4)
	lw	a5,16(a5)
	lw	a0,-1932(s5)
	jalr	a5
	lw	a5,-1936(s5)
	lw	a0,-1932(s5)
	addi	a1,s0,-360
	lw	a5,4(a5)
	jalr	a5
	lw	a0,-2012(s5)
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-1464(a5)
	beq	a5,zero,.L441
	lw	a2,372(s4)
	lw	a1,-380(s0)
	call	IspEisSkipStaleGyroFrame
	j	.L441
.L521:
	li	a2,16384
	add	a2,s1,a2
	sw	a4,1508(a2)
	bne	a7,zero,.L426
	lw	s10,24(s4)
.L426:
	li	a2,16384
	add	a2,s1,a2
	sw	s10,1512(a2)
	li	a1,3
	bleu	s8,a1,.L524
	addi	a5,s8,-6
	li	a1,1
	bgtu	a5,a1,.L431
	addi	a5,s5,15
	andi	a5,a5,-16
	mul	a5,a5,a6
	srli	a5,a5,1
	add	a5,a5,s10
	sw	a5,1516(a2)
	j	.L432
.L423:
	li	a1,0
	li	a2,0
	bne	a3,zero,.L525
.L442:
	li	s4,20480
	add	s4,s1,s4
	lw	a5,-1936(s4)
	lw	a0,-1932(s4)
	lw	a5,16(a5)
	jalr	a5
	lw	a5,-1936(s4)
	lw	a0,-1932(s4)
	addi	a1,s0,-360
	lw	a5,4(a5)
	jalr	a5
.L441:
	lw	a4,0(s6)
	li	a5,2
	bleu	a4,a5,.L526
.L443:
	lw	a6,28(s2)
	li	a5,1
	bne	a6,a5,.L444
	lw	a7,32(s2)
	lw	a4,-352(s0)
	beq	a7,a4,.L444
	lw	a3,-348(s0)
	li	a5,2
	bgtu	a3,a5,.L527
.L444:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-1512(a5)
	li	a3,0
	li	a2,0
	mv	a1,s2
	call	vcsUpdateRegConfRT
.L446:
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,1796(a5)
	lw	s8,164(s2)
	bne	a5,zero,.L528
.L447:
	lw	a2,-356(s0)
	lw	a1,-360(s0)
	mv	a0,s1
	call	h264regConfig_setupAddr
	li	a5,4096
	lw	t1,120(s1)
	lw	a7,124(s1)
	lw	a6,160(s1)
	lw	a0,164(s1)
	lw	a1,176(s1)
	lw	a2,180(s1)
	lw	a3,184(s1)
	lw	a4,188(s1)
	add	a5,s1,a5
	lbu	a5,553(a5)
	sw	t1,-208(s0)
	sw	a7,-204(s0)
	sw	a6,-200(s0)
	sw	a0,-196(s0)
	sw	a1,-192(s0)
	sw	a2,-188(s0)
	sw	a3,-184(s0)
	sw	a4,-180(s0)
	beq	a5,zero,.L448
	lw	a4,236(s9)
.L449:
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,554(a5)
	sw	a4,-176(s0)
	beq	a5,zero,.L450
	lw	a2,288(s9)
.L451:
	li	a5,4096
	lw	a3,100(s1)
	lw	a4,200(s1)
	add	a5,s1,a5
	lbu	a5,556(a5)
	sw	a2,-172(s0)
	sw	a3,-164(s0)
	sw	a4,-160(s0)
	beq	a5,zero,.L452
	lw	a2,184(s9)
.L453:
	li	a5,4096
	lw	a3,448(s1)
	lw	a4,452(s1)
	add	a5,s1,a5
	lbu	a5,555(a5)
	sw	a2,-156(s0)
	sw	a3,-152(s0)
	sw	a4,-148(s0)
	beq	a5,zero,.L454
	lw	a3,132(s9)
.L455:
	li	a5,16384
	add	a5,s1,a5
	lw	a4,528(a5)
	sw	a3,-144(s0)
	beq	a4,zero,.L456
	lw	a5,552(a5)
	beq	a5,zero,.L456
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,558(a5)
	beq	a5,zero,.L457
	lw	a4,28(s9)
	lw	a5,80(s9)
	sw	a4,-304(s0)
	j	.L458
.L456:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1616(a5)
	lw	a5,-1564(a5)
	sw	a4,-304(s0)
.L458:
	mv	a2,s8
	mv	a1,s7
	mv	a0,s3
	sw	a5,-300(s0)
	call	vcuUtil_GetSliceQpFromFrameRegParam
	li	a5,4096
	add	a5,s1,a5
	sw	a0,-1416(a5)
	lw	a4,504(s1)
	lw	a2,108(s1)
	lw	a3,112(s1)
	lw	a5,1284(s1)
	sw	zero,-364(s0)
	sw	zero,-344(s0)
	sw	zero,-340(s0)
	sw	zero,-336(s0)
	sw	zero,-332(s0)
	sw	zero,-328(s0)
	sw	zero,-324(s0)
	sw	a2,-248(s0)
	sw	a3,-244(s0)
	sw	a4,-228(s0)
	lw	a4,8(a5)
	lw	s5,8(s1)
	lw	a5,-352(s0)
	sw	a4,-364(s0)
	andi	s5,s5,-64
	andi	a4,a0,63
	or	s5,s5,a4
	lw	s11,4(s1)
	lw	a7,16(s1)
	lw	a6,44(s1)
	lw	a4,64(s1)
	lw	s4,256(s1)
	lw	s10,580(s1)
	mv	a1,a0
	bne	a5,zero,.L459
	li	a5,16384
	add	a5,s1,a5
	lbu	a5,1052(a5)
	li	a3,-4096
	addi	a3,a3,1007
	andi	a5,a5,3
	slli	a5,a5,10
	and	a3,s11,a3
	ori	a5,a5,16
	or	a5,a5,a3
	slli	a5,a5,16
	li	a3,-65536
	srli	a5,a5,16
	and	a3,s11,a3
	or	s11,a3,a5
.L460:
	lw	a5,-304(s0)
	beq	a5,zero,.L461
	lw	a5,-300(s0)
	bne	a5,zero,.L462
.L461:
	lw	a5,-364(s0)
	li	a3,-524288
	addi	a3,a3,-1
	and	a5,a5,a3
	sw	a5,-364(s0)
.L462:
	li	a5,16384
	add	a5,s1,a5
	lw	a3,1712(a5)
	beq	a3,zero,.L463
	lw	a3,1720(a5)
	beq	a3,zero,.L463
	lw	a5,1724(a5)
	bne	a5,zero,.L529
.L463:
	li	a5,8192
	add	a5,s1,a5
	lw	a3,-1316(a5)
	li	a5,1
	beq	a3,a5,.L530
.L464:
	lw	a5,-156(s0)
	beq	a5,zero,.L465
	lw	a5,-352(s0)
	bne	a5,zero,.L465
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,556(a5)
	bne	a5,zero,.L531
.L467:
	lw	a5,-176(s0)
	bne	a5,zero,.L468
	slli	a3,a6,8
	li	a5,-184549376
	and	a5,a6,a5
	srli	a3,a3,8
	or	a6,a3,a5
.L468:
	lw	a5,-172(s0)
	li	a3,1
	beq	a5,zero,.L469
	srli	a3,a7,16
	andi	a3,a3,1
.L469:
	li	a5,-65536
	lw	a2,-144(s0)
	addi	a5,a5,-1
	and	a5,a7,a5
	slli	a3,a3,16
	or	a7,a5,a3
	li	a5,0
	beq	a2,zero,.L470
	srli	a5,s4,6
	andi	a5,a5,1
.L470:
	li	a3,20480
	add	a3,s1,a3
	lw	a2,-364(s0)
	slli	a5,a5,6
	andi	s4,s4,-65
	or	s4,s4,a5
	lw	a5,-1936(a3)
	sw	a7,-260(s0)
	sw	a6,-256(s0)
	sw	a4,-252(s0)
	sw	a2,-272(s0)
	sw	s4,-240(s0)
	sw	s11,-268(s0)
	sw	s5,-264(s0)
	sw	s10,-212(s0)
	lw	a0,-1932(a3)
	lw	a5,12(a5)
	addi	a2,s0,-344
	jalr	a5
	li	a4,16384
	li	a5,4096
	add	a5,s1,a5
	add	a4,s1,a4
	lw	a3,-340(s0)
	lw	t6,-344(s0)
	lw	a7,1040(a4)
	lw	a6,1044(a4)
	lw	t5,-336(s0)
	lw	a4,564(a5)
	lw	t4,-332(s0)
	lw	t3,-324(s0)
	lbu	t1,-328(s0)
	sw	a3,584(a5)
	sw	t6,580(a5)
	mv	a2,s7
	addi	a1,s0,-320
	mv	a0,s3
	mv	a3,s8
	sw	t5,-296(s0)
	sw	t4,-284(s0)
	sw	t3,-276(s0)
	sb	t1,-280(s0)
	sw	a7,-292(s0)
	sw	a6,-288(s0)
	call	vcuUtil_RtUpdataFrameRegParam
	lw	a4,0(s6)
	li	a5,2
	mv	s1,a0
	bleu	a4,a5,.L532
.L471:
	bgeu	s8,s1,.L472
	sw	s1,164(s2)
.L472:
	lw	a5,-352(s0)
	sw	a5,32(s2)
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L533
	lw	ra,396(sp)
	lw	s0,392(sp)
	lw	s1,388(sp)
	lw	s2,384(sp)
	lw	s3,380(sp)
	lw	s4,376(sp)
	lw	s5,372(sp)
	lw	s6,368(sp)
	lw	s7,364(sp)
	lw	s8,360(sp)
	lw	s9,356(sp)
	lw	s10,352(sp)
	lw	s11,348(sp)
	addi	sp,sp,400
	jr	ra
.L465:
	li	a5,-33554432
	addi	a5,a5,-1
	and	a4,a4,a5
	j	.L467
.L459:
	li	a5,-1224736768
	and	a5,s10,a5
	li	a3,-4096
	slli	s10,s10,8
	addi	a3,a3,1007
	srli	s10,s10,8
	and	s11,a3,s11
	or	s10,s10,a5
	j	.L460
.L454:
	lw	a3,480(s1)
	j	.L455
.L452:
	lw	a2,252(s1)
	j	.L453
.L450:
	lw	a2,96(s1)
	j	.L451
.L448:
	lw	a4,60(s1)
	j	.L449
.L530:
	li	a5,16384
	add	a5,s1,a5
	lw	a5,1548(a5)
	bne	a5,zero,.L464
	li	a1,16384
	li	a0,8192
	addi	a1,a1,1308
	addi	a0,a0,-1308
	add	a1,s1,a1
	add	a0,s1,a0
	addi	a3,s0,-364
	addi	a2,s0,-320
	sw	a7,-380(s0)
	sw	a4,-376(s0)
	sw	a6,-372(s0)
	call	update_crop_reg_param
	li	a5,4096
	add	a5,s1,a5
	lw	a1,-1416(a5)
	lw	a7,-380(s0)
	lw	a4,-376(s0)
	lw	a6,-372(s0)
	j	.L464
.L528:
	lw	a1,-352(s0)
	mv	a0,s1
	seqz	a1,a1
	call	CommonLbcBufOstCfg
	j	.L447
.L527:
	lw	a3,0(s6)
	li	a5,3
	bleu	a3,a5,.L534
.L445:
	seqz	a5,a4
	slli	a5,a5,2
	add	a5,s1,a5
	li	s5,4096
	add	a5,a5,s5
	lw	s4,-1460(a5)
	lw	s8,-1476(a5)
	slli	s4,s4,2
	mv	a1,s4
	mv	a0,s8
	call	checkRegConfIsNull
	bne	a0,zero,.L444
	beq	s8,zero,.L444
	addi	s10,s5,-1436
	add	s10,s1,s10
	mv	a0,s10
	call	mutex_lock
	add	s5,s1,s5
	lw	a0,-1512(s5)
	mv	a3,s4
	mv	a2,s8
	mv	a1,s2
	call	vcsUpdateRegConfRT
	mv	a0,s10
	call	mutex_unlock
	j	.L446
.L524:
	li	a1,1
	bleu	s8,a1,.L431
	addi	a5,s5,15
	andi	a5,a5,-16
	mul	a5,a5,a6
	srli	a5,a5,2
	add	a5,a5,s10
	sw	a5,1516(a2)
	j	.L432
.L520:
	lw	t1,4(a4)
	lw	a4,60(s4)
	sgtu	s11,t1,a4
	j	.L424
.L531:
	lbu	a5,364(s9)
	li	a3,-33554432
	addi	a3,a3,-1
	andi	a5,a5,1
	slli	a5,a5,25
	and	a4,a4,a3
	or	a4,a4,a5
	j	.L467
.L529:
	lw	a5,-364(s0)
	li	a3,524288
	or	a5,a5,a3
	sw	a5,-364(s0)
	j	.L463
.L457:
	lw	a4,1960(s1)
	lw	a5,2012(s1)
	sw	a4,-304(s0)
	j	.L458
.L433:
	addi	a7,s8,-6
	li	t1,1
	bgtu	a7,t1,.L535
	addi	a5,s5,15
	srli	a3,a6,1
	andi	a5,a5,-16
	mul	a5,a5,a6
	srli	a6,a1,31
	add	a1,a6,a1
	srai	a1,a1,1
	li	a6,16384
	add	a6,s1,a6
	mul	a3,a3,a0
	srli	a5,a5,1
	add	a3,a3,a1
	add	a5,a5,a3
	add	a5,a2,a5
	add	s10,a2,a3
	sw	a5,1516(a6)
	sw	s10,1512(a6)
	j	.L432
.L523:
	lw	a0,-384(s0)
	lw	a1,-380(s0)
	mv	a2,s4
	call	ProcessIspbeEmbedInfo
	j	.L439
.L525:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	a2,a1
	mv	a1,a0
	j	.L442
.L431:
	li	a5,16384
	add	a5,s1,a5
	sw	s10,1516(a5)
	mv	a5,s10
	j	.L432
.L522:
	srli	a3,a0,31
	add	a3,a3,a0
	addi	a5,s5,15
	andi	a5,a5,-16
	srli	a7,a6,1
	srai	a3,a3,1
	mul	a5,a5,a6
	srli	a0,a1,31
	add	a1,a0,a1
	srai	a1,a1,1
	li	a0,16384
	add	a0,s1,a0
	mul	a3,a3,a7
	srli	a5,a5,2
	add	a3,a3,a1
	add	a5,a5,a3
	add	a5,a2,a5
	add	s10,a2,a3
	sw	a5,1516(a0)
	sw	s10,1512(a0)
	j	.L432
.L434:
	mul	a0,a0,a6
	li	a5,16384
	add	a5,s1,a5
	add	a0,a0,a1
	add	s10,a2,a0
	sw	s10,1512(a5)
	sw	s10,1516(a5)
	mv	a5,s10
	j	.L432
.L535:
	lw	a2,0(s6)
	bleu	a2,a3,.L536
.L438:
	li	a5,16384
	add	a5,s1,a5
	sw	zero,1516(a5)
	sw	zero,1512(a5)
	li	s10,0
	li	a5,0
	j	.L432
.L533:
	call	__stack_chk_fail
.L536:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	mv	a5,s8
	li	a4,159
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC48
	call	_printk
	li	a5,16384
	add	a5,s1,a5
	lw	a4,1508(a5)
	j	.L438
.L534:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,0(s2)
	lla	a3,.LANCHOR0+188
	sw	a4,0(sp)
	lla	a2,.LC0
	li	a4,372
	lla	a0,.LC50
	call	_printk
	lw	a4,-352(s0)
	j	.L445
.L526:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,358
	lla	a3,.LANCHOR0+188
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	li	a5,4096
	add	a5,s1,a5
	lw	a5,564(a5)
	lw	a4,-352(s0)
	lw	a3,32(s2)
	lw	a2,28(s2)
	lw	a1,0(s2)
	lla	a0,.LC49
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L443
.L519:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,332
	lla	a3,.LANCHOR0+188
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a1,164(s2)
	addi	a2,s3,76
	lla	a0,.LC47
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L422
.L532:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,525
	lla	a3,.LANCHOR0+188
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	sub	a3,s1,s8
	mv	a2,s8
	mv	a1,s1
	lla	a0,.LC51
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L471
	.size	h264RtUpdataFrameRegParam.isra.0, .-h264RtUpdataFrameRegParam.isra.0
	.section	.rodata.str1.4
	.align	2
.LC52:
	.string	"%s: %s <%s:%u>: had no empty queue, replace the valid queue\n"
	.align	2
.LC53:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not find pEmptyHwStaticBufNode\033[0m\n"
	.align	2
.LC54:
	.string	"%s: %s <%s:%u>: \033[40;31mqueue cnt info: emptyNum = %d, HoldByHwNum = %d, validNum = %d, HoldBySwNum = %d\033[0m\n"
	.align	2
.LC55:
	.string	"here: you should update hw-static-buf to frame-reg-conf"
	.text
	.align	1
	.type	h264Callback_updateEncodeParamImmediately, @function
h264Callback_updateEncodeParamImmediately:
	addi	sp,sp,-64
	sw	s1,52(sp)
	li	s1,4096
	addi	s1,s1,-1328
	add	s1,a0,s1
	sw	ra,60(sp)
	sw	s0,56(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	addi	s0,sp,64
	mv	s3,a0
	mv	a0,s1
	mv	s6,a1
	mv	s5,a2
	call	mutex_lock
	addi	a0,s1,844
	call	HwStaticBuf_dequeue
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	mv	s2,a0
	beq	a0,zero,.L566
.L538:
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
	call	h264RtUpdataFrameRegParam.isra.0
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L556
	li	a0,0
	j	.L537
.L566:
	sw	s7,28(sp)
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L567
.L539:
	li	a0,4096
	addi	a0,a0,-476
	add	a0,s3,a0
	call	HwStaticBuf_dequeue
	li	s7,4096
	mv	s2,a0
	beq	a0,zero,.L568
	lw	s7,28(sp)
	j	.L538
.L568:
	lw	a5,0(s4)
	li	s2,6
	bleu	a5,s2,.L569
.L541:
	mv	a0,s1
	call	mutex_unlock
	lw	s7,28(sp)
	li	a0,-1
.L537:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	addi	sp,sp,64
	jr	ra
.L569:
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,24(s5)
	li	a4,773
	lla	a3,.LANCHOR0+244
	lla	a2,.LC0
	lla	a0,.LC53
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s2,.L541
	add	s7,s3,s7
	lw	a4,-484(s7)
	beq	a4,zero,.L558
	li	a5,1
.L544:
	lw	a4,408(a4)
	beq	a4,zero,.L543
	addi	a5,a5,1
	j	.L544
.L556:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,792
	lla	a3,.LANCHOR0+244
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lla	a0,.LC55
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	li	a0,0
	j	.L537
.L567:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,769
	lla	a3,.LANCHOR0+244
	lla	a2,.LC0
	lla	a0,.LC52
	call	_printk
	j	.L539
.L558:
	li	a5,0
.L543:
	li	a4,4096
	add	a4,s3,a4
	lw	a4,-480(a4)
	beq	a4,zero,.L559
	li	a6,1
.L547:
	lw	a4,408(a4)
	beq	a4,zero,.L546
	addi	a6,a6,1
	j	.L547
.L559:
	li	a6,0
.L546:
	li	a4,4096
	add	a4,s3,a4
	lw	a4,-476(a4)
	beq	a4,zero,.L560
	li	a7,1
.L550:
	lw	a4,408(a4)
	beq	a4,zero,.L549
	addi	a7,a7,1
	j	.L550
.L560:
	li	a7,0
.L549:
	li	a4,4096
	add	a4,s3,a4
	lw	a3,-472(a4)
	beq	a3,zero,.L561
	li	a4,1
.L553:
	lw	a3,408(a3)
	beq	a3,zero,.L552
	addi	a4,a4,1
	j	.L553
.L561:
	li	a4,0
.L552:
	lw	a1,24(s5)
	lla	a3,.LANCHOR0+244
	sw	a4,0(sp)
	lla	a2,.LC0
	li	a4,774
	lla	a0,.LC54
	call	_printk
	j	.L541
	.size	h264Callback_updateEncodeParamImmediately, .-h264Callback_updateEncodeParamImmediately
	.section	.rodata.str1.4
	.align	2
.LC57:
	.string	"%s: %s <%s:%u>: \033[40;31mhave no valid HwStaticBuf\033[0m\n"
	.align	2
.LC58:
	.string	"%s: %s <%s:%u>: pCurBufferInfo = %p\n"
	.align	2
.LC59:
	.string	"bcrop %d %d %d %d %d"
	.align	2
.LC60:
	.string	"%s: %s <%s:%u>: \033[40;31mAlterFrame Malloc Buffer Err\033[0m\n"
	.align	2
.LC61:
	.string	"h264 init alterFrame successfully!"
	.align	2
.LC62:
	.string	"ColMvBuf[%d]"
	.align	2
.LC63:
	.string	"%s: %s <%s:%u>: \033[40;31m%s palloc failed!\n\033[0m\n"
	.align	2
.LC64:
	.string	"QpMadSseBuf[%d]"
	.align	2
.LC65:
	.string	"%s: %s <%s:%u>: \033[40;31mRefRecColMv[0].pAddrVir is NULL!\033[0m\n"
	.align	2
.LC66:
	.string	"%s: %s <%s:%u>: \033[40;31mmQpMadSseOut.pAddrVir is NULL!\033[0m\n"
	.align	2
.LC67:
	.string	"pMvBufInfo size: %d, pMbBufInfo size: %d, step(%d, %d)"
	.align	2
.LC68:
	.string	"uLinkRegionW: %d, uLinkRegionH: %d, nStRefIdx: %d"
	.align	2
.LC69:
	.string	"frameIdx:%d, mb(%d,%d), nMbIdx: %d, HorMv:%d, VerMv:%d, Intra:%d, ResiMad:%d, Qp:%d, Move:%d, Mad:%d, Sse:%d"
	.align	2
.LC70:
	.string	"nLineNum:%d, nTabY:%d, nTabX:%d, nTabIdx:%d"
	.align	2
.LC74:
	.string	"curFrmIdx: %d, sliceType: %d, Ratio[Intra: %d, Inter: %d, Skip: %d]"
	.align	2
.LC75:
	.string	"MapBuf[%d]"
	.align	2
.LC76:
	.string	"%s: %s <%s:%u>: \033[40;31mInputMap is bigger than HW buffer size!\033[0m\n"
	.align	2
.LC77:
	.string	"p_map_info is NULL!"
	.align	2
.LC78:
	.string	"MapInput.pAddrVir is NULL!"
	.align	2
.LC79:
	.string	"%s: %s <%s:%u>: F%d before trigger ve start\n"
	.align	2
.LC80:
	.string	"ve-top"
	.align	2
.LC81:
	.string	"ve-encpp"
	.align	2
.LC82:
	.string	"ve-ahb0"
	.align	2
.LC83:
	.string	"ve-ahb1"
	.align	2
.LC84:
	.string	"ve-ahb2"
	.align	2
.LC85:
	.string	"%s: %s <%s:%u>: F%d before trigger ve finish\n"
	.align	2
.LC86:
	.string	"trans_reg_inter"
	.align	2
.LC87:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support no-vcu mode, it must be error\033[0m\n"
	.align	2
.LC88:
	.string	"wait for ve start"
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: \033[40;31mwait interrupt overtime, show reg: Start, frame_idx = %d\033[0m\n"
	.align	2
.LC90:
	.string	"%s: %s <%s:%u>: \033[40;31mwait interrupt overtime, show reg: Finish, frame_idx = %d\033[0m\n"
	.align	2
.LC91:
	.string	"wait for ve finish"
	.text
	.align	1
	.globl	e214H264ComputeEncoderParam
	.type	e214H264ComputeEncoderParam, @function
e214H264ComputeEncoderParam:
	addi	sp,sp,-368
	sw	s1,356(sp)
	li	s1,16384
	sw	s0,360(sp)
	sw	s5,340(sp)
	sw	ra,364(sp)
	sw	s3,348(sp)
	addi	s0,sp,368
	add	s1,a0,s1
	lw	s3,1048(s1)
	lw	a3, 736(tp)
	sw	a3, -68(s0)
	li	a3, 0
	li	s5,4096
	lw	a3,32(s3)
	add	s5,a0,s5
	li	a5,4096
	sw	a3,-300(s0)
	lw	a3,36(s3)
	addi	a5,a5,-1536
	lw	a4,-468(s5)
	sw	a3,-280(s0)
	lw	a3,40(s3)
	add	a5,a0,a5
	sw	a5,-268(s0)
	sw	a3,-276(s0)
	lw	a3,92(s3)
	sw	a3,-296(s0)
	lw	a3,12(s3)
	sw	a3,-292(s0)
	beq	a4,zero,.L868
	sw	s9,324(sp)
	mv	s9,a0
	lw	a0,-268(s0)
	sw	s2,352(sp)
	sw	s4,344(sp)
	sw	s6,336(sp)
	sw	s10,320(sp)
	sw	s11,316(sp)
	sw	s7,332(sp)
	sw	s8,328(sp)
	mv	s4,a1
	call	vcuUtil_InitFrameRegBuf
	lw	a4,564(s5)
	lw	s11,1048(s1)
	lw	s5,1292(s1)
	li	a5,20480
	add	a5,s9,a5
	lw	s6,-2012(a5)
	lw	a6,8(s11)
	sw	a4,2040(s1)
	sw	zero,2036(s1)
	lw	a4,0(s5)
	li	s1,16384
	addi	s1,s1,1308
	li	a5,1
	li	s2,0
	li	s10,0
	add	s1,s9,s1
	beq	a4,a5,.L869
.L574:
	li	a5,20480
	add	a5,s9,a5
	lw	a5,-1920(a5)
	bne	a5,zero,.L870
	li	a5,16384
	add	a5,s9,a5
	lw	a4,528(a5)
	bne	a4,zero,.L871
	sw	zero,1712(a5)
	lla	s8,CDC_GLOBAL_LOG_LEVEL
.L581:
	li	a5,16384
	add	a5,s9,a5
	sw	zero,1716(a5)
	sw	zero,1720(a5)
	li	a5,0
.L578:
	li	s7,16384
	add	s7,s9,s7
	sw	a5,1724(s7)
	lw	a3,24(s11)
	lw	a4,1388(s7)
	lw	a5,1392(s7)
	sw	a3,1308(s7)
	lw	a2,20(s11)
	lw	a3,1476(s7)
	sw	a4,1320(s7)
	lw	a4,1480(s7)
	sw	a5,1324(s7)
	li	a5,8192
	sw	a2,1316(s7)
	sw	a3,1328(s7)
	sw	a4,1332(s7)
	add	a5,s9,a5
	lw	a5,-1316(a5)
	bne	a5,zero,.L872
	sw	zero,1548(s7)
	sw	zero,1540(s7)
.L583:
	li	a5,8192
	add	a5,s9,a5
	lw	a5,-1280(a5)
	bne	a5,zero,.L873
	li	a5,16384
	add	a5,s9,a5
	sw	zero,1584(a5)
	sw	zero,1540(a5)
.L585:
	addi	a5,a6,7
	andi	a5,a5,-8
	beq	a6,a5,.L586
	lw	a5,16(s11)
	beq	a5,a6,.L586
	li	a5,16384
	add	a5,s9,a5
	lw	a5,2044(a5)
	beq	a5,zero,.L587
	lw	a5,1540(a5)
	beq	a5,zero,.L587
.L586:
	lw	a4,0(s8)
	li	a5,2
	bleu	a4,a5,.L874
.L588:
	lw	a5,20(s4)
	li	s7,16384
	add	s7,s9,s7
	sw	a5,1536(s7)
	call	CdcIonGetMemType
	li	a5,4096
	sw	a0,2024(s7)
	add	a4,s9,a5
	lbu	a4,588(a4)
	lw	a2,2044(s7)
	sw	a4,1624(s7)
	beq	a2,zero,.L589
	add	a5,a2,a5
	lw	a5,-1124(a5)
	bne	a5,zero,.L875
.L589:
	lw	a5,1584(s6)
	beq	a5,zero,.L590
	li	s7,4096
	add	s7,s6,s7
	lw	a5,-1536(s7)
	bne	a5,zero,.L876
.L590:
	lbu	a5,332(s5)
	beq	a5,zero,.L591
	li	a4,20480
	add	a4,s9,a4
	sb	a5,-2040(a4)
	lw	a5,308(s5)
	sw	a5,-2044(a4)
.L591:
	lw	a5,104(s11)
	li	s6,16384
	add	s6,s9,s6
	li	s5,4096
	add	s5,s6,s5
	sw	a5,-2036(s5)
	lw	a5,100(s11)
	lw	a0,-2012(s5)
	mv	a1,s1
	sw	a5,-2032(s5)
	lw	a5,116(s11)
	sw	a5,-2028(s5)
	call	SetIspRegister
	lbu	a5,-1796(s5)
	addi	a4,s4,28
	sw	a4,-216(s0)
	bne	a5,zero,.L877
.L592:
	lw	a5,36(s4)
	lw	s1,-216(s0)
	li	s2,4096
	sw	a5,-284(s0)
	lw	a5,40(s4)
	add	s2,s9,s2
	mv	a1,s1
	sw	a5,-288(s0)
	mv	a5,zero
	sw	a5,-396(s2)
	sw	a5,-420(s2)
	sw	a5,-436(s2)
	sw	a5,-416(s2)
	mv	a0,s9
	call	CommonReadFrmStat
	mv	a1,s1
	mv	a0,s9
	call	CommonReadFrmHist
	li	a5,16384
	add	a5,s9,a5
	lw	a4,1048(a5)
	lw	t1,448(a5)
	addi	a5,s9,1308
	addi	s11,a5,988
	lw	a5,-1780(s2)
	lw	s6,-468(s2)
	lw	s1,32(a4)
	sw	a5,-256(s0)
	lw	a5,1536(s9)
	addi	s2,s9,1516
	sw	a5,-252(s0)
	beq	t1,zero,.L606
	lw	t1,4(t1)
.L606:
	li	a5,16384
	add	a5,s9,a5
	lw	a3,592(a5)
	lw	a4,528(a5)
	sw	zero,-144(s0)
	sw	a3,-212(s0)
	lw	a3,40(s4)
	sw	a4,-180(s0)
	sw	zero,-140(s0)
	sw	a3,-156(s0)
	lw	a3,36(s4)
	sw	zero,-136(s0)
	sw	zero,-132(s0)
	sw	zero,-128(s0)
	sw	zero,-124(s0)
	sw	zero,-120(s0)
	sw	a3,-152(s0)
	beq	a4,zero,.L607
	lw	a5,548(a5)
	snez	a5,a5
	sw	a5,-180(s0)
.L607:
	sw	t1,-148(s0)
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
	call	ktime_get
	li	t5,4096
	add	t5,s9,t5
	lw	a5,552(t5)
	sw	a0,-304(s0)
	sw	a1,-308(s0)
	slli	a4,a5,8
	srli	a4,a4,16
	lw	t1,-148(s0)
	beq	a4,zero,.L608
	li	s5,4096
	mv	a5,t5
	addi	s5,s5,-1100
	addi	t3,s6,260
	addi	t4,s6,208
	mv	t5,s4
	add	s5,s9,s5
	mv	s4,s1
	li	a4,0
	mv	s1,s6
	li	s7,0
	li	s10,2
	mv	s6,a5
.L617:
	lbu	a5,554(s6)
	beq	a5,zero,.L609
	lw	a5,72(s5)
	beq	a5,zero,.L878
.L610:
	lw	a5,280(s1)
	mv	s2,t3
	sw	a5,-252(s0)
.L609:
	lbu	a5,553(s6)
	beq	a5,zero,.L613
	lw	a5,20(s5)
	beq	a5,zero,.L879
.L614:
	lw	a5,228(s1)
	mv	s11,t4
	sw	a5,-256(s0)
.L613:
	addi	a5,s7,1
	addi	s5,s5,412
	li	s7,1
	bne	a5,s10,.L617
	mv	s1,s4
	mv	s4,t5
	bne	a4,zero,.L618
.L608:
	li	s5,4096
	add	s5,s9,s5
	lw	a5,564(s5)
	beq	a5,zero,.L675
	lw	a5,-252(s0)
	beq	a5,zero,.L880
	lw	a5,-256(s0)
	beq	a5,zero,.L881
	lw	a4,-156(s0)
	lw	a3,-152(s0)
	li	a5,16384
	sw	a4,-164(s0)
	mul	a4,a4,a3
	add	a5,s9,a5
	lw	a5,448(a5)
	sw	a4,-312(s0)
	beq	a5,zero,.L627
	sw	a4,0(a5)
.L627:
	li	a5,12288
	add	a5,s9,a5
	lw	a4,36(s4)
	lw	a3,-680(a5)
	lw	a1,-676(a5)
	slli	a4,a4,4
	divu	a4,a4,a3
	li	a2,15
	sw	zero,-168(s0)
	sw	a4,-600(a5)
	lw	a3,40(s4)
	slli	a3,a3,4
	divu	a3,a3,a1
	sw	a3,-596(a5)
	bleu	a4,a2,.L628
	bleu	a3,a2,.L628
	lbu	a4,-491(a5)
	lw	a5,-448(a5)
	or	a5,a4,a5
	sw	a5,-168(s0)
.L628:
	li	a5,8192
	add	a5,s9,a5
	sb	zero,-2011(a5)
	lw	a5,212(s4)
	li	a4,1
	addi	a3,a5,-1
	bleu	a3,a4,.L629
	addi	a5,a5,-5
	li	a4,2
	bleu	a5,a4,.L629
.L630:
	lw	a1,-216(s0)
	mv	a0,s9
	sw	t1,-148(s0)
	call	CommonRegionLinkCfg
	lw	a5,-168(s0)
	lw	t1,-148(s0)
	beq	a5,zero,.L735
	li	a5,12288
	add	a5,s9,a5
	lbu	a5,-494(a5)
	andi	t3,a5,0xff
	bne	a5,zero,.L632
	li	t3,1
.L632:
	li	a5,16
	bleu	t3,a5,.L633
	mv	t3,a5
.L633:
	li	a5,12288
	add	a5,s9,a5
	lbu	a5,-493(a5)
	li	a4,15
	mv	s6,t3
	li	t3,16
	bgtu	a5,a4,.L631
	mv	a4,a5
	beq	a5,zero,.L882
	andi	t3,a4,0xff
	j	.L631
.L871:
	li	a3,3
	li	a2,1
	li	a4,4096
	sw	zero,1736(a5)
	sw	a2,1712(a5)
	sw	a3,1716(a5)
	add	a4,s9,a4
	lbu	a3,558(a4)
	beq	a3,zero,.L580
	lw	a4,-468(a4)
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	lw	a3,28(a4)
	sw	a3,1720(a5)
	lw	a5,80(a4)
	j	.L578
.L587:
	li	a3,16384
	add	a3,s9,a3
	lw	a5,1584(a3)
	bne	a5,zero,.L586
	li	a5,1
	sw	a5,1584(a3)
	sw	zero,1592(a3)
	sw	zero,1596(a3)
	lw	a2,16(s11)
	addi	a5,a4,8
	andi	a5,a5,-8
	sw	a2,1604(a3)
	lw	a4,12(s11)
	sw	a5,1332(a3)
	sw	a4,1600(a3)
	j	.L586
.L629:
	lw	a5,136(s4)
	bne	a5,zero,.L630
	li	s5,4096
	add	s5,s9,s5
	lw	a2,-172(s5)
	li	a1,4096
	addi	a1,a1,-264
	addi	a2,a2,-1
	slli	a2,a2,2
	add	a1,s9,a1
	sw	zero,-196(s5)
	sw	zero,-192(s5)
	sw	zero,-176(s5)
	sw	zero,-180(s5)
	addi	a0,s0,-116
	sw	t1,-148(s0)
	call	memcpy
	lw	a2,-188(s5)
	li	a0,4096
	addi	a0,a0,-288
	addi	a2,a2,1
	slli	a2,a2,2
	add	a0,s9,a0
	li	a1,0
	call	memset
	lw	t1,-148(s0)
	j	.L630
.L914:
	mv	s9,s4
	lw	a5,-236(s0)
	mv	s4,s11
	lw	t5,-240(s0)
	lw	a6,-228(s0)
	lw	t4,-232(s0)
	lw	a2,-248(s0)
	lw	s11,-244(s0)
	lw	a3,-208(s0)
	mv	s7,s10
	mv	s10,s5
.L646:
	lw	a4,-260(s0)
	sub	a2,a2,s11
	add	t4,t4,a4
	bgt	a5,t5,.L664
	lw	s3,-316(s0)
	lw	s2,-320(s0)
	lw	s11,-324(s0)
	lw	s9,-200(s0)
	lw	s8,-264(s0)
	mv	a5,s4
	mv	s4,s10
	mv	s10,a5
.L640:
	lw	a5,212(s4)
	li	a4,1
	addi	a3,a5,-1
	bleu	a3,a4,.L665
	addi	a5,a5,-5
	li	a4,2
	bleu	a5,a4,.L665
.L666:
	lw	a5,-168(s0)
	bne	a5,zero,.L883
.L667:
	lw	a5,-312(s0)
	lw	a4,-152(s0)
	li	s7,16384
	add	s7,s9,s7
	divu	s6,a4,a5
	lw	a4,-156(s0)
	mv	a2,a5
	srai	a3,a5,31
	mv	a0,s10
	mv	a1,s1
	divu	s5,a4,a5
	sw	s6,416(s7)
	sw	s5,424(s7)
	call	__udivdi3
	sw	a0,420(s7)
	or	a5,s10,s1
	bne	a5,zero,.L884
	lla	a5,.LC56
	lw	a0,0(a5)
	lw	a1,4(a5)
.L668:
	li	a5,16384
	add	a5,s9,a5
	sw	a0,432(a5)
	sw	a1,436(a5)
	lw	a4,20(s11)
	sw	a4,440(a5)
	lw	a4,20(s2)
	sw	a4,444(a5)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	s1,a0
	mv	s2,a1
	lw	a0,-304(s0)
	lw	a1,-308(s0)
	li	a2,1000
	li	a3,0
	call	__divdi3
	li	a5,4096
	add	a5,s9,a5
	sub	a3,s1,a0
	sub	s2,s2,a1
	sgtu	s1,a3,s1
	lw	a2,-108(a5)
	sub	s2,s2,s1
	sw	s2,-44(a5)
	sw	a3,-48(a5)
	lw	a1,-112(a5)
	bgt	s2,a2,.L671
	beq	s2,a2,.L885
.L670:
	li	a4,4096
	sw	a1,-112(a5)
	sw	a2,-108(a5)
	add	a4,s9,a4
	lw	a5,-104(a4)
	lw	a1,-100(a4)
	lw	a2,-72(a4)
	add	a0,a5,a3
	sltu	a5,a0,a5
	add	a1,a1,s2
	addi	a2,a2,1
	add	a5,a5,a1
	sw	a2,-72(a4)
	sw	a0,-104(a4)
	sw	a5,-100(a4)
	li	a2,1
	ble	s2,zero,.L886
.L672:
	lw	a3,-64(a4)
	li	a5,4096
	add	a5,s9,a5
	add	a3,a3,a2
	sw	a3,-64(a4)
	lw	a5,564(a5)
.L674:
	beq	a5,zero,.L675
.L623:
	lw	a4,-288(s0)
	lw	a5,-284(s0)
	li	s2,4096
	add	s2,s9,s2
	mul	s5,a5,a4
	mv	a0,s5
	call	__floatsisf
	mv	s1,a0
	lw	a0,-320(s2)
	call	__floatunsisf
	mv	a1,s1
	call	__divsf3
	mv	a5,a0
	lw	a0,-316(s2)
	sw	a5,-396(s2)
	call	__floatunsisf
	mv	a1,s1
	call	__divsf3
	sw	a0,-420(s2)
	slli	a0,s5,2
	li	s5,4096
	mv	s1,s5
	call	__floatsisf
	addi	s5,s5,-412
	addi	s1,s1,-396
	mv	s2,a0
	add	s5,s9,s5
	add	s1,s9,s1
.L676:
	lw	a0,100(s5)
	addi	s5,s5,4
	call	__floatunsisf
	mv	a1,s2
	call	__divsf3
	sw	a0,-4(s5)
	bne	s1,s5,.L676
	lw	a4,0(s8)
	li	a5,2
	bleu	a4,a5,.L887
.L677:
	li	s5,16384
	add	s5,s9,s5
	lw	a5,528(s5)
	beq	a5,zero,.L675
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a5,552(s5)
	mv	s1,a0
	mv	s2,a1
	bne	a5,zero,.L888
.L678:
	mv	a0,s9
	call	CommonUpdateMotionSearchReuslt
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	li	a3,4096
	add	a3,s9,a3
	sub	s1,a0,s1
	sub	a4,a1,s2
	sgtu	a0,s1,a0
	lw	a2,-124(a3)
	sub	a4,a4,a0
	sw	a4,-36(a3)
	sw	s1,-40(a3)
	lw	a1,-128(a3)
	bgt	a4,a2,.L680
	beq	a4,a2,.L889
.L679:
	li	a5,4096
	sw	a1,-128(a3)
	sw	a2,-124(a3)
	add	a5,s9,a5
	lw	a3,-120(a5)
	lw	a1,-116(a5)
	lw	a2,-80(a5)
	add	a0,a3,s1
	sltu	a3,a0,a3
	add	a1,a1,a4
	add	a3,a3,a1
	addi	a2,a2,1
	sw	a3,-116(a5)
	sw	a0,-120(a5)
	sw	a2,-80(a5)
	li	a3,1
	ble	a4,zero,.L890
.L681:
	lw	a4,-76(a5)
	add	a4,a4,a3
	sw	a4,-76(a5)
.L675:
	lw	s1,-216(s0)
	mv	a0,s9
	mv	a1,s1
	call	CommonIntraRefreshCfg
	mv	a1,s1
	mv	a0,s9
	call	CommonDynamicMeCfg
	mv	a1,s1
	mv	a0,s9
	call	Common3DFilterCfg
	mv	a1,s1
	mv	a0,s9
	call	CommonClassifyCfg
	mv	a1,s1
	mv	a0,s9
	call	CommonLineRcCfg
	li	a5,16384
	add	a5,s9,a5
	lw	a3,1048(a5)
	li	a4,20480
	add	a4,s9,a4
	lw	s5,16(a3)
	lw	a5,12(a3)
	lbu	a2,-1796(a4)
	addi	s5,s5,15
	addi	a5,a5,15
	li	a4,4096
	add	a4,s9,a4
	srli	a5,a5,4
	srli	s5,s5,4
	lw	s6,-468(a4)
	mul	s5,s5,a5
	lbu	a5,556(a4)
	lw	a4,64(s9)
	lw	s1,32(a3)
	li	a3,-33554432
	addi	a3,a3,-1
	and	a4,a4,a3
	sw	a4,64(s9)
	beq	a2,zero,.L683
	bne	a5,zero,.L684
	li	s2,4096
	addi	s2,s2,-1748
	add	s2,s9,s2
.L685:
	lw	a5,4(s2)
	bgeu	a5,s5,.L691
	lw	a3,0(s8)
	li	a4,6
	bleu	a3,a4,.L891
.L692:
	mv	s5,a5
.L691:
	li	a5,8192
	add	a5,s9,a5
	lbu	a5,-1988(a5)
	andi	a5,a5,1
	beq	a5,zero,.L689
	li	a5,20480
	add	a5,s9,a5
	lw	a1,-1804(a5)
	beq	a1,zero,.L892
	lw	a4,20(s2)
	beq	a4,zero,.L893
	lw	a3,136(s4)
	beq	a3,zero,.L697
	lbu	a5,-1800(a5)
	bne	a5,zero,.L711
.L697:
	mv	a2,s5
	mv	a0,a4
	call	memcpy
	lw	a2,8(s2)
	mv	a1,a0
	li	a3,4
	mv	a0,s1
	call	__EncAdapterMemFlushCache
	li	a5,4096
	add	a5,s9,a5
	lbu	a5,556(a5)
	bne	a5,zero,.L894
.L698:
	lw	a5,64(s9)
	li	a4,33554432
	or	a5,a5,a4
	sw	a5,64(s9)
.L689:
	li	a5,16384
	add	a5,s9,a5
	lw	a5,1048(a5)
	lw	a5,72(a5)
	bne	a5,zero,.L895
.L712:
	lw	a1,-216(s0)
	mv	a0,s9
	call	CommonDeblockCfg
	mv	a1,s4
	mv	a0,s9
	call	h264regConfig_setupReg
	li	a5,4096
	lw	a4,52(s3)
	add	a5,s9,a5
	lw	a5,564(a5)
	addi	a4,a4,-1
	beq	a5,a4,.L896
.L714:
	li	s1,4096
	add	s1,s9,s1
	lw	a5,-1532(s1)
	beq	a5,zero,.L717
	lw	a5,136(s4)
	lbu	a3,1796(s1)
	lw	a2,-292(s0)
	seqz	a5,a5
	sw	a5,-1448(s1)
	lw	a5,224(s4)
	lw	a1,-296(s0)
	lw	a0,-276(s0)
	sw	a5,-1440(s1)
	lw	a6,220(s4)
	li	s2,4096
	addi	a5,s9,1172
	sb	a6,-1444(s1)
	lw	a6,-280(s0)
	addi	a4,s9,1168
	addi	s2,s2,-1436
	lw	a6,132(a6)
	add	s2,s9,s2
	jalr	a6
	mv	a0,s2
	call	mutex_lock
	li	a5,16384
	add	a5,s9,a5
	lw	a5,1616(a5)
	lw	a2,-300(s0)
	lw	a0,-268(s0)
	sw	a5,-1528(s1)
	mv	a1,s9
	call	vcuUtil_transformFrameRegInfoH264
	li	a5,20480
	add	a5,s9,a5
	lw	a0,-1812(a5)
	beq	a0,zero,.L718
	li	a3,8192
	addi	a3,a3,1808
	li	a4,0
	mv	a1,a3
	mv	a2,a4
	lla	a6,.LC86
	li	a5,1
	call	stat_time_interval
.L718:
	mv	a0,s2
	call	mutex_unlock
.L726:
	lw	s2,352(sp)
	lw	s4,344(sp)
	lw	s6,336(sp)
	lw	s7,332(sp)
	lw	s8,328(sp)
	lw	s9,324(sp)
	lw	s10,320(sp)
	lw	s11,316(sp)
	li	a0,0
.L570:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L897
	lw	ra,364(sp)
	lw	s0,360(sp)
	lw	s1,356(sp)
	lw	s3,348(sp)
	lw	s5,340(sp)
	addi	sp,sp,368
	jr	ra
.L717:
	lw	a4,0(s8)
	li	a5,6
	bleu	a4,a5,.L898
.L720:
	mv	a1,s4
	mv	a0,s9
	call	h264regConfig_transformReg
	mv	a0,s9
	call	h264regConfig_StartTriggerVE
	lw	a4,0(s8)
	li	a5,2
	bleu	a4,a5,.L899
.L721:
	lw	a5,-280(s0)
	lw	a0,-276(s0)
	lw	a5,24(a5)
	jalr	a5
	lw	a5,0(s8)
	bne	a0,zero,.L900
	li	a4,2
	bleu	a5,a4,.L901
.L725:
	mv	a0,s9
	call	h264regConfig_getStreamBufHwOffset
	li	a5,16384
	add	a5,s9,a5
	lw	a0,1036(a5)
	call	BitStreamWriteOffset
	mv	a0,s9
	call	h264regConfig_clearStatus
	j	.L726
.L683:
	li	s2,4096
	bne	a5,zero,.L699
	addi	s2,s2,-1748
	add	s2,s9,s2
.L700:
	lw	a5,4(s2)
	bgeu	a5,s5,.L706
	lw	a3,0(s8)
	li	a4,6
	bleu	a3,a4,.L902
.L707:
	mv	s5,a5
.L706:
	li	a5,8192
	add	a5,s9,a5
	lbu	a4,-1988(a5)
	andi	a4,a4,1
	beq	a4,zero,.L689
	lw	a1,-1984(a5)
	beq	a1,zero,.L903
	lw	a5,20(s2)
	beq	a5,zero,.L904
	lw	a4,136(s4)
	beq	a4,zero,.L710
	li	a4,20480
	add	a4,s9,a4
	lbu	a4,-1800(a4)
	bne	a4,zero,.L711
.L710:
	mv	a0,a5
	mv	a2,s5
	call	memcpy
	lw	a2,8(s2)
	mv	a1,a0
	li	a3,4
	mv	a0,s1
	call	__EncAdapterMemFlushCache
	li	a5,4096
	add	a5,s9,a5
	lbu	a5,556(a5)
	beq	a5,zero,.L698
.L894:
	li	a5,1
	sb	a5,364(s6)
	li	a5,16384
	add	a5,s9,a5
	lw	a5,1048(a5)
	lw	a5,72(a5)
	beq	a5,zero,.L712
.L895:
	lw	a1,-216(s0)
	mv	a0,s9
	call	CommonRoiCfg
	j	.L712
.L896:
	lw	a3,0(s8)
	li	a4,5
	bleu	a3,a4,.L905
.L715:
	lw	a0,1280(s9)
	lla	a1,.LC80
	call	EncAdapterPrintReg
	lw	a0,1284(s9)
	lla	a1,.LC81
	call	EncAdapterPrintReg
	mv	a0,s9
	lla	a1,.LC82
	call	EncAdapterPrintReg
	addi	a0,s9,256
	lla	a1,.LC83
	call	EncAdapterPrintReg
	addi	a0,s9,512
	lla	a1,.LC84
	call	EncAdapterPrintReg
	lw	a4,0(s8)
	li	a5,5
	bgtu	a4,a5,.L714
	li	a5,4096
	add	a5,s9,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lw	a5,564(a5)
	li	a4,1489
	lla	a3,.LANCHOR0+288
	lla	a2,.LC0
	lla	a0,.LC85
	call	_printk
	j	.L714
.L870:
	li	a0,20480
	addi	a0,a0,-1928
	add	a0,s9,a0
	sw	a6,-148(s0)
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	call	wbYuv_RequestEmptyBuf
	lw	a4,0(s8)
	li	a5,3
	lw	a6,-148(s0)
	mv	s7,a0
	bleu	a4,a5,.L906
.L576:
	beq	s7,zero,.L577
	li	a4,16384
	add	a4,s9,a4
	li	a3,1
	li	a5,20480
	sw	a3,1712(a4)
	add	a5,s9,a5
	lw	a5,-1892(a5)
	sw	a5,1716(a4)
	lw	a5,8(s7)
	sw	a5,1720(a4)
	lw	a5,12(s7)
	j	.L578
.L873:
	li	a0,16384
	li	a1,8192
	addi	a0,a0,1580
	addi	a1,a1,-1284
	add	a0,s9,a0
	add	a1,s9,a1
	li	a2,36
	sw	a4,-152(s0)
	sw	a6,-148(s0)
	call	memcpy
	lw	a6,-148(s0)
	lw	a4,-152(s0)
	j	.L585
.L872:
	li	a0,16384
	li	a1,8192
	addi	a0,a0,1544
	addi	a1,a1,-1320
	add	a0,s9,a0
	add	a1,s9,a1
	li	a2,36
	sw	a4,-148(s0)
	call	memcpy
	lw	a6,1568(s7)
	lw	a4,-148(s0)
	j	.L583
.L877:
	lw	a5,1048(s6)
	beq	a5,zero,.L907
	lw	a4,-1804(s5)
	beq	a4,zero,.L908
.L595:
	li	s1,20480
	add	s1,s9,s1
	lbu	a5,-1798(s1)
	mv	a2,s4
	bne	a5,zero,.L909
	li	a1,0
	mv	a0,s9
	call	h264UpdateAlterFrameRate
.L605:
	li	a5,20480
	add	a5,s9,a5
	li	a4,1
	sw	a4,-1528(a5)
	j	.L592
.L684:
	li	s7,4096
	addi	s7,s7,-1152
	add	s7,s9,s7
	li	s10,0
	addi	s11,s0,-84
	li	s2,2
.L690:
	mv	a2,s10
	lla	a1,.LC75
	mv	a0,s11
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	sprintf
	lw	a5,20(s7)
	beq	a5,zero,.L910
.L686:
	addi	a5,s10,1
	addi	s7,s7,412
	li	s10,1
	bne	a5,s2,.L690
	sb	zero,364(s6)
	addi	s2,s6,156
	j	.L685
.L699:
	addi	s2,s2,-1152
	add	s2,s9,s2
	lw	a5,20(s2)
	li	s7,0
	beq	a5,zero,.L705
.L701:
	li	a5,1
	addi	s2,s2,412
	beq	s7,a5,.L704
	lw	a4,20(s2)
	mv	s7,a5
	beq	a4,zero,.L705
.L704:
	sb	zero,364(s6)
	addi	s2,s6,156
	j	.L700
.L875:
	sw	a2,1580(s6)
	mv	a1,s1
	addi	a2,a2,956
	mv	a0,s6
	call	IspSetGdcConfig
	j	.L589
.L869:
	li	a2,280
	mv	a1,s5
	addi	a0,s1,428
	sw	a6,-148(s0)
	call	memcpy
	lw	a5,-268(s0)
	mv	a0,s5
	addi	a1,a5,132
	call	common_cal_roi_thumb_param
	lw	a6,-148(s0)
	j	.L574
.L735:
	li	t3,1
	mv	s6,t3
.L631:
	lw	a2,8(s2)
	lw	a1,-252(s0)
	li	a3,0
	mv	a0,s1
	sw	t1,-160(s0)
	sw	t3,-148(s0)
	call	__EncAdapterMemFlushCache
	lw	a2,8(s11)
	lw	a1,-256(s0)
	li	a3,0
	mv	a0,s1
	call	__EncAdapterMemFlushCache
	li	a5,4096
	add	a5,s9,a5
	lw	a4,564(a5)
	li	a3,1
	lw	t3,-148(s0)
	lw	t1,-160(s0)
	ble	a4,a3,.L737
	li	a4,16384
	add	a4,s9,a4
	lw	a5,568(a5)
	lw	a2,532(a4)
	sw	zero,-148(s0)
	rem	a5,a5,a2
	bne	a5,zero,.L862
	lw	a5,-180(s0)
	beq	a5,zero,.L635
	lw	a5,584(a4)
	sw	zero,588(a4)
	ble	a5,zero,.L740
	lw	a5,-212(s0)
	li	a3,0
	addi	a5,a5,36
.L636:
	sw	zero,4(a5)
	sw	zero,8(a5)
	sw	zero,12(a5)
	sw	zero,16(a5)
	sw	zero,24(a5)
	sw	zero,0(a5)
	lw	a2,584(a4)
	addi	a3,a3,1
	addi	a5,a5,64
	blt	a3,a2,.L636
	li	a5,1
	sw	a3,-180(s0)
	sw	a5,-148(s0)
.L635:
	lw	a5,0(s8)
	li	s1,2
	bleu	a5,s1,.L911
.L638:
	li	a0,16384
	add	a0,s9,a0
	lbu	a5,1008(a0)
	beq	a5,zero,.L742
	lw	a2,-156(s0)
	ble	a2,zero,.L742
	lw	a4,-152(s0)
	li	s7,0
	li	s10,0
	mul	a5,a4,t3
	li	a3,12288
	mv	t5,s7
	mv	s7,s6
	add	a3,s9,a3
	sw	s11,-324(s0)
	sw	s9,-200(s0)
	li	t4,0
	sw	zero,-192(s0)
	sw	zero,-224(s0)
	sw	a5,-260(s0)
	slli	a5,s6,1
	add	a5,a5,s6
	slli	a5,a5,1
	sw	a5,-188(s0)
	lw	a5,-164(s0)
	mv	s6,a4
	mv	a4,s10
	sw	zero,-220(s0)
	mv	s10,s4
	li	a6,0
	sw	zero,-204(s0)
	li	s1,0
	sw	zero,-156(s0)
	sw	zero,-152(s0)
	sw	s3,-316(s0)
	sw	s2,-320(s0)
	mv	s11,t3
	mv	s9,t1
	sw	a0,-196(s0)
	sw	s8,-264(s0)
	mv	s4,a4
.L664:
	mv	t3,t5
	mv	a4,t5
	add	t5,t5,s11
	mv	t1,s11
	bgt	a5,t5,.L641
	mv	t1,a2
.L641:
	lw	a1,-148(s0)
	beq	a1,zero,.L642
	lw	a7,-196(s0)
	sw	zero,-204(s0)
	lw	a1,476(a7)
	bgt	a1,t3,.L642
	lw	a0,472(a7)
	sub	a1,t3,a1
	lw	a7,544(a7)
	div	a0,a1,a0
	addi	a1,a7,-1
	sw	a0,-204(s0)
	ble	a0,a1,.L642
	sw	a1,-204(s0)
.L642:
	lw	a1,-168(s0)
	beq	a1,zero,.L644
	lw	a1,-596(a3)
	slli	a4,a4,4
	lw	a0,-676(a3)
	divu	a6,a4,a1
	addi	a0,a0,-1
	bleu	a6,a0,.L645
	mv	a6,a0
.L645:
	lw	a4,-680(a3)
	mul	a4,a6,a4
	sw	a4,-220(s0)
.L644:
	ble	s6,zero,.L646
	lw	a1,-256(s0)
	slli	s2,t4,1
	add	s2,s2,t4
	slli	s2,s2,1
	add	s2,a1,s2
	lw	a1,-252(s0)
	slli	a4,t4,3
	sw	a5,-236(s0)
	add	a4,a1,a4
	mv	a5,s10
	sw	s11,-244(s0)
	mv	s10,s7
	mv	s11,s4
	sw	a4,-172(s0)
	mv	s4,s9
	li	s8,0
	lw	s9,-264(s0)
	addi	s3,s0,-144
	sw	t5,-240(s0)
	sw	t1,-176(s0)
	sw	a6,-228(s0)
	sw	t4,-232(s0)
	sw	a2,-248(s0)
	sw	t3,-272(s0)
	mv	s7,s6
	sw	a3,-208(s0)
	mv	s5,a5
	j	.L663
.L915:
	addi	a5,a5,-5
	li	a3,2
	bleu	a5,a3,.L652
.L653:
	lw	a5,-148(s0)
	beq	a5,zero,.L654
	lw	a5,-180(s0)
	lw	a3,-212(s0)
	slli	a5,a5,6
	add	a5,a3,a5
	lw	a3,36(a5)
	add	a3,a3,a4
	sw	a3,36(a5)
	lw	a3,-136(s0)
	beq	a3,zero,.L655
	lw	a3,40(a5)
	add	a3,a3,a4
	sw	a3,40(a5)
.L654:
	lw	a5,-168(s0)
	bne	a5,zero,.L912
.L658:
	lw	a5,0(s9)
	li	a4,2
	bleu	a5,a4,.L913
.L661:
	lw	a5,-188(s0)
	sub	s7,s7,s10
	add	s2,s2,a5
	ble	s6,s8,.L914
.L663:
	lw	a4,-172(s0)
	slli	a5,s8,3
	sw	s8,-160(s0)
	sw	s8,-164(s0)
	add	s8,s8,s10
	add	a5,a5,a4
	mv	a4,s10
	bgt	s6,s8,.L647
	mv	a4,s7
.L647:
	lw	a3,-176(s0)
	mul	a4,a3,a4
	lw	a3,-148(s0)
	beq	a3,zero,.L648
	lw	a0,-196(s0)
	lw	a6,-160(s0)
	li	a2,0
	lw	a1,484(a0)
	lw	a3,540(a0)
	bgt	a1,a6,.L649
	lw	a2,480(a0)
	sub	a1,a6,a1
	addi	a0,a3,-1
	div	a2,a1,a2
	ble	a2,a0,.L649
	mv	a2,a0
.L649:
	lw	a1,-204(s0)
	mul	a3,a1,a3
	add	a3,a3,a2
	sw	a3,-180(s0)
.L648:
	sw	zero,0(s3)
	sw	zero,4(s3)
	sw	zero,8(s3)
	sw	zero,12(s3)
	sw	zero,16(s3)
	sw	zero,20(s3)
	sw	zero,24(s3)
	lw	a3,4(a5)
	slli	a3,a3,8
	srai	a3,a3,20
	sw	a3,-144(s0)
	lw	a3,4(a5)
	slli	a3,a3,22
	srai	a3,a3,22
	sw	a3,-140(s0)
	lw	a3,0(a5)
	srli	a3,a3,31
	sw	a3,-136(s0)
	lbu	a5,3(a5)
	andi	a5,a5,127
	sw	a5,-132(s0)
	lbu	a3,1(s2)
	andi	a3,a3,63
	sb	a3,-123(s0)
	lbu	a5,1(s2)
	srli	a5,a5,6
	andi	a5,a5,1
	sb	a5,-124(s0)
	lbu	a2,0(s2)
	sb	a2,-121(s0)
	lbu	a5,3(s2)
	lbu	a1,4(s2)
	lbu	a0,5(s2)
	slli	a5,a5,16
	slli	a1,a1,8
	or	a5,a5,a1
	or	a5,a5,a0
	sw	a5,-120(s0)
	beq	s4,zero,.L651
	li	a2,28
	mv	a0,s4
	mv	a1,s3
	sw	a4,-184(s0)
	call	memcpy
	lbu	a2,-121(s0)
	lbu	a3,-123(s0)
	lw	a5,-120(s0)
	lw	a4,-184(s0)
	addi	s4,s4,28
.L651:
	mul	a1,a5,a4
	mulhsu	a5,a4,a5
	add	a1,s11,a1
	sltu	a0,a1,s11
	mv	s11,a1
	li	a1,1
	mul	a2,a2,a4
	add	a5,s1,a5
	add	s1,a0,a5
	lw	a0,-152(s0)
	lw	a5,212(s5)
	mul	a3,a3,a4
	add	a2,a0,a2
	lw	a0,-156(s0)
	sw	a2,-152(s0)
	addi	a2,a5,-1
	add	a3,a0,a3
	sw	a3,-156(s0)
	bgtu	a2,a1,.L915
.L652:
	lw	a5,136(s5)
	bne	a5,zero,.L653
	lw	a0,-200(s0)
	mv	a2,a4
	mv	a1,s3
	sw	a4,-184(s0)
	call	CommonMbMvStatInfo
	lw	a4,-184(s0)
	j	.L653
.L580:
	lw	a4,1960(s9)
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	sw	a4,1720(a5)
	lw	a5,2012(s9)
	j	.L578
.L909:
	li	a1,1
	mv	a0,s9
	call	h264UpdateAlterFrameRate
	sb	zero,-1798(s1)
	j	.L605
.L908:
	lw	s1,16(a5)
	lw	a5,12(a5)
	li	a1,4096
	addi	s1,s1,15
	addi	a5,a5,15
	srli	a5,a5,4
	srli	s1,s1,4
	mul	s1,s1,a5
	addi	a1,a1,-576
	mv	a0,s1
	call	__kmalloc
	sw	a0,-1804(s5)
	beq	a0,zero,.L916
	mv	a2,s1
	li	a1,0
	call	memset
	li	a5,8192
	li	a4,1
	add	a5,s9,a5
	sb	a4,-1988(a5)
	lw	a2,1020(s6)
	sb	zero,-144(s0)
	li	a6,0
	add	a2,a2,a4
	srli	a2,a2,1
	beq	s1,zero,.L602
	li	a1,20480
	addi	a1,a1,-1528
	li	t3,20480
	add	a1,s9,a1
	addi	t3,t3,-1784
.L597:
	remu	a3,a6,a2
	add	a5,s9,t3
	li	a7,0
	divu	a0,a6,a2
	slli	a3,a3,4
	slli	a0,a0,4
	j	.L600
.L918:
	lw	a7,24(a5)
	add	a4,a4,a7
	bgeu	a3,a4,.L731
	lw	a4,20(a5)
	bltu	a0,a4,.L731
	lw	a7,28(a5)
	add	a4,a4,a7
	bgeu	a0,a4,.L731
	li	s10,0
	li	a7,1
	li	s2,0
.L599:
	addi	a5,a5,32
	beq	a1,a5,.L917
.L600:
	lw	a4,0(a5)
	beq	a4,zero,.L599
	lw	a4,16(a5)
	bgeu	a3,a4,.L918
.L731:
	li	s10,1
	addi	a5,a5,32
	mv	a7,s10
	mv	s2,s10
	bne	a1,a5,.L600
.L917:
	beq	a7,zero,.L601
	lbu	a5,-144(s0)
	slli	a3,s10,6
	slli	a4,s2,7
	andi	a5,a5,32
	or	a5,a5,a3
	or	a5,a5,a4
	sb	a5,-144(s0)
.L601:
	lw	a5,-1804(s5)
	lbu	a4,-144(s0)
	add	a5,a5,a6
	sb	a4,0(a5)
	addi	a6,a6,1
	bne	s1,a6,.L597
.L602:
	lw	a4,0(s8)
	li	a5,2
	bgtu	a4,a5,.L595
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,288
	lla	a3,.LANCHOR0+336
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lla	a0,.LC61
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L595
.L705:
	mv	a2,s7
	lla	a1,.LC75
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
	bne	a0,zero,.L919
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,8(s2)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L701
.L912:
	lw	a5,-208(s0)
	lw	a3,-164(s0)
	lw	a2,-600(a5)
	slli	a3,a3,4
	lw	a5,-680(a5)
	divu	a3,a3,a2
	addi	a5,a5,-1
	sw	a3,-192(s0)
	bleu	a3,a5,.L659
	sw	a5,-192(s0)
.L659:
	lw	a3,-220(s0)
	lw	a5,-192(s0)
	lw	a1,-216(s0)
	lw	a0,-200(s0)
	add	a5,a5,a3
	mv	a3,a5
	mv	a2,s3
	sw	a5,-224(s0)
	call	CommonRegionLinkStat
	j	.L658
.L655:
	lw	a3,-144(s0)
	lw	a2,-140(s0)
	or	a1,a3,a2
	bne	a1,zero,.L656
	lw	a3,52(a5)
	add	a3,a3,a4
	sw	a3,52(a5)
	j	.L654
.L656:
	lw	a1,-196(s0)
	mul	a3,a3,a3
	lw	a1,560(a1)
	mul	a2,a2,a2
	mul	a1,a1,a1
	add	a3,a3,a2
	ble	a3,a1,.L657
	lw	a3,44(a5)
	add	a3,a3,a4
	sw	a3,44(a5)
	j	.L654
.L657:
	lw	a3,48(a5)
	add	a3,a3,a4
	sw	a3,48(a5)
	j	.L654
.L665:
	lw	a5,136(s4)
	bne	a5,zero,.L666
	lw	a1,-216(s0)
	mv	a0,s9
	call	CommonFrameMvStatInfo
	j	.L666
.L885:
	bleu	a3,a1,.L670
.L671:
	mv	a1,a3
	mv	a2,s2
	j	.L670
.L742:
	li	s10,0
	li	s1,0
	sw	zero,-156(s0)
	sw	zero,-152(s0)
	j	.L640
.L618:
	li	a5,4096
	add	a5,s9,a5
	lw	a5,564(a5)
	j	.L674
.L876:
	addi	a1,s6,1584
	addi	a5,a1,956
	mv	a0,a5
	sw	a5,-148(s0)
	sw	a1,-152(s0)
	call	mutex_lock
	lw	a1,-152(s0)
	mv	a0,s6
	call	init_bounding_box_mem
	lw	a5,-148(s0)
	sw	zero,-1536(s7)
	mv	a0,a5
	call	mutex_unlock
	j	.L590
.L737:
	sw	zero,-148(s0)
	sw	zero,-180(s0)
	j	.L635
.L886:
	bne	s2,zero,.L673
	li	a5,8192
	addi	a5,a5,1808
	bgtu	a3,a5,.L672
.L673:
	li	a2,0
	j	.L672
.L889:
	bleu	s1,a1,.L679
.L680:
	mv	a1,s1
	mv	a2,a4
	j	.L679
.L884:
	lw	a5,-312(s0)
	slli	a0,a5,8
	call	__floatsidf
	lla	a5,.LC71
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	mv	a5,a1
	mv	s5,a0
	mv	a1,s1
	mv	a0,s10
	mv	s1,a5
	call	__floatundidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s1
	call	__divdf3
	call	log10
	lla	a5,.LC72
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	j	.L668
.L883:
	lw	a1,-216(s0)
	mv	a0,s9
	call	CommonRegionLinkCal
	j	.L667
.L740:
	sw	a3,-148(s0)
.L862:
	sw	zero,-180(s0)
	j	.L635
.L880:
	lw	a4,0(s8)
	li	a5,6
	bgtu	a4,a5,.L623
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1019
	lla	a3,.LANCHOR0+360
	lla	a2,.LC0
	lla	a0,.LC65
	call	_printk
	lw	a5,564(s5)
	j	.L674
.L711:
	lw	a5,64(s9)
	li	a4,-33554432
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,64(s9)
	j	.L689
.L577:
	li	a5,16384
	add	a5,s9,a5
	sw	zero,1712(a5)
	sw	zero,1736(a5)
	j	.L581
.L890:
	beq	a4,zero,.L920
	li	a3,0
	j	.L681
.L878:
	addi	a7,s0,-84
	mv	a0,a7
	mv	a2,s7
	lla	a1,.LC62
	sw	t4,-172(s0)
	sw	t3,-168(s0)
	sw	t5,-164(s0)
	sw	t1,-160(s0)
	sw	a7,-148(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	sprintf
	lw	a2,56(s5)
	lw	a7,-148(s0)
	li	a1,4096
	addi	a1,a1,-464
	add	a1,s9,a1
	addi	a0,s5,52
	li	a6,8
	li	a5,0
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	lw	t1,-160(s0)
	lw	t5,-164(s0)
	lw	t3,-168(s0)
	lw	t4,-172(s0)
	beq	a0,zero,.L611
	lw	a4,0(s8)
	li	a5,6
	lw	a7,-148(s0)
	bleu	a4,a5,.L921
	li	a4,1
	j	.L610
.L879:
	addi	a7,s0,-84
	mv	a0,a7
	mv	a2,s7
	lla	a1,.LC64
	sw	t4,-172(s0)
	sw	t3,-168(s0)
	sw	t5,-164(s0)
	sw	t1,-160(s0)
	sw	a7,-148(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	call	sprintf
	lw	a2,4(s5)
	lw	a7,-148(s0)
	li	a1,4096
	addi	a1,a1,-464
	add	a1,s9,a1
	mv	a0,s5
	li	a6,8
	li	a5,0
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	lw	t1,-160(s0)
	lw	t5,-164(s0)
	lw	t3,-168(s0)
	lw	t4,-172(s0)
	beq	a0,zero,.L615
	lw	a4,0(s8)
	li	a5,6
	bleu	a4,a5,.L922
	li	a4,1
	j	.L614
.L910:
	li	a1,4096
	lw	a2,4(s7)
	addi	a1,a1,-464
	add	a1,s9,a1
	mv	a7,s11
	li	a6,8
	li	a4,0
	li	a3,0
	mv	a0,s7
	call	PallocOneIonBuf
	bne	a0,zero,.L923
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,8(s7)
	add	a4,a4,a3
	sw	a4,716(a5)
	j	.L686
.L881:
	lw	a4,0(s8)
	li	a5,6
	bgtu	a4,a5,.L623
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1024
	lla	a3,.LANCHOR0+360
	lla	a2,.LC0
	lla	a0,.LC66
	call	_printk
	lw	a5,564(s5)
	j	.L674
.L888:
	mv	a0,s9
	call	CommonProcessMotionSearchMad
	j	.L678
.L903:
	lw	a4,0(s8)
	li	a5,2
	bgtu	a4,a5,.L689
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1380
	lla	a3,.LANCHOR0+416
.L864:
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lla	a0,.LC77
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L689
.L907:
	lw	a4,0(s8)
	li	a5,6
	bgtu	a4,a5,.L595
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,247
	lla	a3,.LANCHOR0+336
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	j	.L595
.L892:
	lw	a4,0(s8)
	li	a5,2
	bgtu	a4,a5,.L689
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1304
	lla	a3,.LANCHOR0+396
	j	.L864
.L920:
	li	a4,20480
	addi	a4,a4,-481
	bgtu	s1,a4,.L681
	li	a3,0
	j	.L681
.L882:
	li	a4,1
	andi	t3,a4,0xff
	j	.L631
.L615:
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,8(s5)
	add	a4,a4,a3
	sw	a4,716(a5)
	li	a4,1
	j	.L614
.L611:
	li	a5,16384
	add	a5,s9,a5
	lw	a4,716(a5)
	lw	a3,60(s5)
	add	a4,a4,a3
	sw	a4,716(a5)
	li	a4,1
	j	.L610
.L904:
	lw	a4,0(s8)
	li	a5,2
	bgtu	a4,a5,.L689
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1385
	lla	a3,.LANCHOR0+416
.L863:
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lla	a0,.LC78
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L689
.L893:
	lw	a4,0(s8)
	li	a5,2
	bgtu	a4,a5,.L689
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1309
	lla	a3,.LANCHOR0+396
	j	.L863
.L868:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L924
	li	a0,-1
	j	.L570
.L900:
	li	a4,6
	bleu	a5,a4,.L925
.L723:
	mv	a0,s9
	call	h264regConfig_showEncPos
	lw	a0,1280(s9)
	lla	a1,.LC80
	call	EncAdapterPrintReg
	lw	a0,1284(s9)
	lla	a1,.LC81
	call	EncAdapterPrintReg
	mv	a0,s9
	lla	a1,.LC82
	call	EncAdapterPrintReg
	addi	a0,s9,256
	lla	a1,.LC83
	call	EncAdapterPrintReg
	addi	a0,s9,512
	lla	a1,.LC84
	call	EncAdapterPrintReg
	lw	a4,0(s8)
	li	a5,6
	bleu	a4,a5,.L926
.L861:
	lw	s2,352(sp)
	lw	s4,344(sp)
	lw	s6,336(sp)
	lw	s7,332(sp)
	lw	s8,328(sp)
	lw	s9,324(sp)
	lw	s10,320(sp)
	lw	s11,316(sp)
	li	a0,-1
	j	.L570
.L923:
	lw	a4,0(s8)
	li	a5,6
	bgtu	a4,a5,.L689
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1283
	mv	a5,s11
	lla	a3,.LANCHOR0+396
	lla	a2,.LC0
	lla	a0,.LC63
	call	_printk
	j	.L689
.L919:
	lw	a4,0(s8)
	li	a5,6
	bgtu	a4,a5,.L689
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1358
	addi	a5,s0,-84
	lla	a3,.LANCHOR0+416
	lla	a2,.LC0
	lla	a0,.LC63
	call	_printk
	j	.L689
.L916:
	lw	a4,0(s8)
	li	a5,6
	bgtu	a4,a5,.L595
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,256
	lla	a3,.LANCHOR0+336
	lla	a2,.LC0
	lla	a0,.LC60
	call	_printk
	j	.L595
.L897:
	sw	s2,352(sp)
	sw	s4,344(sp)
	sw	s6,336(sp)
	sw	s7,332(sp)
	sw	s8,328(sp)
	sw	s9,324(sp)
	sw	s10,320(sp)
	sw	s11,316(sp)
	call	__stack_chk_fail
.L921:
	sw	t4,-168(s0)
	sw	t3,-164(s0)
	sw	t5,-160(s0)
	sw	t1,-148(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,984
	mv	a5,a7
	lla	a3,.LANCHOR0+360
	lla	a2,.LC0
	lla	a0,.LC63
	call	_printk
	lw	t4,-168(s0)
	lw	t3,-164(s0)
	lw	t5,-160(s0)
	lw	t1,-148(s0)
	li	a4,1
	j	.L610
.L924:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1464
	lla	a3,.LANCHOR0+288
	lla	a2,.LC0
	lla	a0,.LC57
	call	_printk
	li	a0,-1
	j	.L570
.L922:
	sw	t4,-168(s0)
	sw	t3,-164(s0)
	sw	t5,-160(s0)
	sw	t1,-148(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1000
	lla	a3,.LANCHOR0+360
	lla	a2,.LC0
	lla	a0,.LC63
	call	_printk
	lw	t4,-168(s0)
	lw	t3,-164(s0)
	lw	t5,-160(s0)
	lw	t1,-148(s0)
	li	a4,1
	j	.L614
.L887:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1224
	lla	a3,.LANCHOR0+380
	lla	a2,.LC0
	lla	a0,.LC2
	li	s1,4096
	call	_printk
	add	s1,s9,s1
	lw	a1,.LC73
	lw	a0,-420(s1)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC73
	mv	s2,a0
	lw	a0,-436(s1)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC73
	mv	s5,a0
	lw	a0,-416(s1)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,564(s1)
	lw	a2,136(s4)
	mv	a3,a0
	mv	a5,s2
	mv	a4,s5
	lla	a0,.LC74
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L677
.L913:
	lla	t1,CDC_LOG_LEVEL_NAME
	lw	a1,8(t1)
	li	a4,1158
	lla	a3,.LANCHOR0+360
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a4,-200(s0)
	lbu	a3,-123(s0)
	li	a5,4096
	add	a5,a4,a5
	lw	a1,564(a5)
	lw	a6,-120(s0)
	lbu	a5,-121(s0)
	lw	a2,-164(s0)
	lw	a4,-232(s0)
	sw	a3,4(sp)
	lw	a3,-132(s0)
	lbu	a0,-122(s0)
	add	a4,a4,a2
	lw	a7,-136(s0)
	lw	a2,-160(s0)
	sw	a6,16(sp)
	sw	a5,12(sp)
	lw	a6,-140(s0)
	lw	a5,-144(s0)
	sw	a3,0(sp)
	lw	a3,-272(s0)
	sw	a0,8(sp)
	lla	a0,.LC69
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	lw	a5,0(s9)
	li	a4,2
	lla	t1,CDC_LOG_LEVEL_NAME
	bgtu	a5,a4,.L661
	lw	a1,8(t1)
	li	a4,1162
	lla	a3,.LANCHOR0+360
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a4,-224(s0)
	lw	a3,-192(s0)
	lw	a2,-228(s0)
	lw	a1,-220(s0)
	lla	a0,.LC70
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L661
.L911:
	sw	t1,-172(s0)
	sw	t3,-160(s0)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,1076
	lla	a3,.LANCHOR0+360
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	t3,-160(s0)
	lw	a2,4(s11)
	lw	a1,4(s2)
	mv	a4,t3
	mv	a3,s6
	lla	a0,.LC67
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	lw	a5,0(s8)
	lw	t3,-160(s0)
	lw	t1,-172(s0)
	bgtu	a5,s1,.L638
	lw	a1,8(s5)
	li	a4,1078
	lla	a3,.LANCHOR0+360
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	li	a5,12288
	add	a5,s9,a5
	lw	a2,-596(a5)
	lw	a1,-600(a5)
	lw	a3,184(s4)
	lla	a0,.LC68
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	lw	t1,-172(s0)
	lw	t3,-160(s0)
	j	.L638
.L926:
	li	a5,4096
	add	a5,s9,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,564(a5)
	li	a4,1550
	lla	a3,.LANCHOR0+288
	lla	a2,.LC0
	lla	a0,.LC90
	call	_printk
	j	.L861
.L925:
	li	a5,4096
	add	a5,s9,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,564(a5)
	li	a4,1542
	lla	a3,.LANCHOR0+288
	lla	a2,.LC0
	lla	a0,.LC89
	call	_printk
	j	.L723
.L901:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1565
	lla	a3,.LANCHOR0+288
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lla	a0,.LC91
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L725
.L902:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1370
	lla	a3,.LANCHOR0+416
	lla	a2,.LC0
	lla	a0,.LC76
	call	_printk
	lw	a5,4(s2)
	j	.L707
.L899:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1535
	lla	a3,.LANCHOR0+288
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lla	a0,.LC88
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L721
.L906:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,831
	mv	a5,a0
	lla	a3,.LANCHOR0+316
	lla	a2,.LC0
	lla	a0,.LC58
	call	_printk
	lw	a6,-148(s0)
	j	.L576
.L874:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,895
	lla	a3,.LANCHOR0+316
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	li	a1,16384
	add	a1,s9,a1
	lw	a5,1568(a1)
	lw	a4,1564(a1)
	lw	a3,1560(a1)
	lw	a2,1556(a1)
	lw	a1,1540(a1)
	lla	a0,.LC59
	call	PRINTK_FLOAT
	lla	a0,.LC4
	call	_printk
	j	.L588
.L891:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1294
	lla	a3,.LANCHOR0+396
	lla	a2,.LC0
	lla	a0,.LC76
	call	_printk
	lw	a5,4(s2)
	j	.L692
.L905:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+288
	li	a4,1483
	lla	a2,.LC0
	lla	a0,.LC79
	call	_printk
	j	.L715
.L898:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1519
	lla	a3,.LANCHOR0+288
	lla	a2,.LC0
	lla	a0,.LC87
	call	_printk
	j	.L720
	.size	e214H264ComputeEncoderParam, .-e214H264ComputeEncoderParam
	.section	.rodata.str1.4
	.align	2
.LC92:
	.string	"compute_time"
	.text
	.align	1
	.globl	E214_H264EncFrame
	.type	E214_H264EncFrame, @function
E214_H264EncFrame:
	addi	sp,sp,-96
	sw	s1,84(sp)
	li	s1,4096
	sw	ra,92(sp)
	sw	s0,88(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	add	s1,a0,s1
	addi	s0,sp,96
	lw	a5,20(s1)
	lw	a4,16(s1)
	lw	a3, 736(tp)
	sw	a3, -36(s0)
	li	a3, 0
	sw	a5,36(s1)
	sw	a4,32(s1)
	mv	s2,a0
	mv	s3,a1
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	li	a5,20480
	sw	a0,16(s1)
	sw	a1,20(s1)
	add	a5,s2,a5
	lw	a0,-1816(a5)
	beq	a0,zero,.L928
	li	a3,8192
	lla	a5,.LC92
	addi	a3,a3,1808
	li	a4,0
	li	a1,1000
	li	a2,0
	call	create_and_set_time
.L928:
	mv	a1,s3
	mv	a0,s2
	call	e214H264ComputeEncoderParam
	li	a5,20480
	add	a5,s2,a5
	lw	a0,-1816(a5)
	beq	a0,zero,.L929
	li	a1,100
	call	set_end_time_and_print
.L929:
	li	a4,4096
	add	s1,s2,a4
	lw	a5,-1448(s1)
	lw	a6,136(s3)
	lw	a0,-1512(s1)
	slli	a5,a5,2
	add	a5,s2,a5
	add	a5,a5,a4
	lw	a4,-1460(a5)
	lw	a2,-1476(a5)
	li	a3,3
	slli	a5,a4,2
	sw	zero,-84(s0)
	li	a4,1
	addi	a1,s0,-96
	sw	a6,-80(s0)
	sw	a2,-96(s0)
	sb	a3,-84(s0)
	sw	a5,-92(s0)
	sw	a4,-76(s0)
	sw	a4,-40(s0)
	sw	zero,-88(s0)
	sw	zero,-72(s0)
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	sw	zero,-52(s0)
	sw	zero,-48(s0)
	sw	zero,-44(s0)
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
	mv	a0,s2
	sw	a1,28(s1)
	sw	a3,48(s1)
	call	CommonCalSwTime
	lw	a5,568(s1)
	addi	a5,a5,1
	sw	a5,568(s1)
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L938
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	li	a0,0
	addi	sp,sp,96
	jr	ra
.L938:
	call	__stack_chk_fail
	.size	E214_H264EncFrame, .-E214_H264EncFrame
	.globl	e214_h264_api
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC56:
	.word	687194767
	.word	1079574364
	.align	3
.LC71:
	.word	0
	.word	1089454112
	.align	3
.LC72:
	.word	0
	.word	1076101120
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC73:
	.word	1120403456
	.data
	.align	2
	.type	e214_h264_api, @object
	.size	e214_h264_api, 40
e214_h264_api:
	.word	E214_H264Create
	.word	E214_H264Init
	.word	E214_H264Destroy
	.word	E214_H264EncFrame
	.word	E214_H264GetParameter
	.word	E214_H264SetParameter
	.word	E214_H264SetCbLowToAdap
	.word	E214_H264RequestHwStaticBuf
	.word	E214_H264ReturnHwStaticBuf
	.word	E214_H264GetVcs
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 25
__FUNCTION__.14:
	.string	"h264UpdateAlterFrameRate"
	.zero	3
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 16
__FUNCTION__.9:
	.string	"E214_H264Create"
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 31
__FUNCTION__.7:
	.string	"h264Callback_ReturnHwStaticBuf"
	.zero	1
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 24
__FUNCTION__.6:
	.string	"h264Callback_encodeDone"
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 22
__FUNCTION__.1:
	.string	"E214_H264GetParameter"
	.zero	2
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 22
__FUNCTION__.0:
	.string	"E214_H264SetParameter"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 24
__FUNCTION__.2:
	.string	"E214_H264SetCbLowToAdap"
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 14
__FUNCTION__.8:
	.string	"E214_H264Init"
	.zero	2
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 26
__FUNCTION__.4:
	.string	"h264RtUpdataFrameRegParam"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 26
__FUNCTION__.3:
	.string	"h264updateInputBufferInfo"
	.zero	2
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 42
__FUNCTION__.5:
	.string	"h264Callback_updateEncodeParamImmediately"
	.zero	2
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 28
__FUNCTION__.17:
	.string	"e214H264ComputeEncoderParam"
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 18
__FUNCTION__.16:
	.string	"h264SetEncppParam"
	.zero	2
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 23
__FUNCTION__.15:
	.string	"h264InitAlterFrameRate"
	.zero	1
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 17
__FUNCTION__.12:
	.string	"h264ParcelMbInfo"
	.zero	3
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 16
__FUNCTION__.13:
	.string	"h264FrmStatInfo"
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 18
__FUNCTION__.11:
	.string	"h264AlterFRMapCfg"
	.zero	2
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 11
__FUNCTION__.10:
	.string	"h264MapCfg"
	.globl	__fixsfsi
	.globl	__mulsf3
	.globl	__divsf3
	.globl	__floatunsisf
	.globl	__floatsisf
	.globl	__divdf3
	.globl	__floatundidf
	.globl	__muldf3
	.globl	__floatsidf
	.globl	__udivdi3
	.globl	__divdi3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
