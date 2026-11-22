	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	jpegInitSize, @function
jpegInitSize:
	addi	sp,sp,-16
	sw	s0,12(sp)
	li	a5,4096
	addi	s0,sp,16
	add	a5,a0,a5
	lw	a4,-1152(a5)
	beqc	a4,90,.L2
	li	a5,270
	bne	a4,a5,.L3
	.align	1
.L2:
	addi	a5,a0,896
	lw	a3,64(a5)
	lw	a2,68(a5)
	sw	a3,68(a5)
	sw	a2,64(a5)
	.align	1
.L3:
	addi	a5,a0,896
	lw	a1,64(a5)
	li	a6,4096
	sw	a1,1060(a0)
	lw	a2,68(a5)
	addi	t1,a1,15
	sw	a2,1064(a0)
	lw	a7,56(a5)
	srli	t1,t1,4
	addi	a3,a7,15
	srli	a3,a3,4
	sw	a3,1084(a0)
	lw	a3,60(a5)
	sw	t1,1092(a0)
	addi	a5,a3,15
	addi	t1,a2,15
	srli	a5,a5,4
	srli	t1,t1,4
	add	a6,a0,a6
	sw	a5,1088(a0)
	sw	t1,1096(a0)
	lw	t3,-316(a6)
	bnec	t3,1,.L4
	addi	a1,a1,7
	addi	a5,a3,7
	srli	a1,a1,3
	addi	a7,a7,7
	addi	a2,a2,7
	andi	a3,a3,7
	srli	a7,a7,3
	srli	a5,a5,3
	srli	a2,a2,3
	sw	a1,-300(a6)
	seqz	a1,a3
	sw	a7,-308(a6)
	sw	a5,-304(a6)
	sw	a2,-296(a6)
	sw	a1,-312(a6)
	beq	a3,zero,.L1
	bne	a4,zero,.L7
	beq	a5,a2,.L1
	addi	a5,a5,-1
	sw	a5,-304(a6)
	.align	1
.L1:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L7:
	beqc	a4,90,.L9
	li	a3,180
	beq	a4,a3,.L9
	li	a3,270
	bne	a4,a3,.L1
	.align	1
.L9:
	li	a4,4096
	add	a0,a0,a4
	addi	a5,a5,-1
	sw	a5,-304(a0)
	j	.L1
	.align	1
.L4:
	andi	a3,a3,15
	seqz	a2,a3
	sw	a2,-488(a6)
	beq	a3,zero,.L1
	bne	a4,zero,.L10
	beq	a5,t1,.L1
	.align	1
.L11:
	addi	a5,a5,-1
	sw	a5,1088(a0)
	j	.L1
	.align	1
.L10:
	beqc	a4,90,.L11
	li	a3,180
	beq	a4,a3,.L11
	li	a3,270
	bne	a4,a3,.L1
	j	.L11
	.size	jpegInitSize, .-jpegInitSize
	.align	1
	.globl	JpegSetCallback
	.type	JpegSetCallback, @function
JpegSetCallback:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	sw	a1,768(a0)
	sw	a2,772(a0)
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	JpegSetCallback, .-JpegSetCallback
	.align	1
	.globl	JpegGetVcs
	.type	JpegGetVcs, @function
JpegGetVcs:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	lw	a0,532(a0)
	addi	sp,sp,16
	jr	ra
	.size	JpegGetVcs, .-JpegGetVcs
	.align	1
	.globl	JpegSetFbm
	.type	JpegSetFbm, @function
JpegSetFbm:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	beq	a1,zero,.L31
	li	a5,4096
	add	a0,a0,a5
	sw	a1,404(a0)
	li	a0,0
	.align	1
.L29:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L31:
	li	a0,-1
	j	.L29
	.size	JpegSetFbm, .-JpegSetFbm
	.align	1
	.globl	JpegRequestHwStaticBuf
	.type	JpegRequestHwStaticBuf, @function
JpegRequestHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	JpegRequestHwStaticBuf, .-JpegRequestHwStaticBuf
	.align	1
	.type	jpegCallback_checkOnlineTakePictureIsUse, @function
jpegCallback_checkOnlineTakePictureIsUse:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a5,69632
	add	a0,a0,a5
	lw	a0,-1912(a0)
	addi	sp,sp,16
	jr	ra
	.size	jpegCallback_checkOnlineTakePictureIsUse, .-jpegCallback_checkOnlineTakePictureIsUse
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"jpegenc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: F%d JpegHeaderLen(%d) is larger than valid_buffer_size(%d)!\n"
	.text
	.align	1
	.type	jpegFlushHeaderToVbv, @function
jpegFlushHeaderToVbv:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	mv	s1,a0
	mv	s5,a1
	mv	s2,a2
	addi	s6,a0,360
	bne	a1,zero,.L39
	addi	s6,a0,392
	.align	1
.L39:
	lw	s4,20(s6)
	lw	a1,8(s6)
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-228(a5)
	add	s3,a1,s4
	bleu	s4,s2,.L40
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,3
	li	s5,-1
	bgtu	a3,a4,.L41
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a5,-420(a5)
	lw	a1,12(a1)
	mv	a7,s2
	mv	a6,s4
	li	a4,838
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L41:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s6,16(sp)
	mv	a0,s5
	lw	s5,20(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L40:
	lw	a2,4(s6)
	bleu	a2,s3,.L42
	lw	s6,0(s6)
	mv	a2,s4
	sub	s3,s3,s6
	call	__EncAdapterMemFlushCache
	.align	1
.L43:
	lw	a5,920(s1)
	slli	a4,s3,3
	addi	a5,a5,136
	sub	s2,s2,s4
	sw	a4,0(a5)
	lw	a5,920(s1)
	add	s2,s2,s3
	slli	s2,s2,3
	addi	a5,a5,128
	beq	s5,zero,.L44
	lw	a4,928(s1)
	sw	a4,0(a5)
	lw	a5,920(s1)
	lw	a4,932(s1)
	addi	a5,a5,132
	sw	a4,0(a5)
	li	a5,268369920
	bleu	s2,a5,.L45
	li	a5,135168
	lw	a4,880(s1)
	addi	a5,a5,271
	bgtu	a4,a5,.L45
	li	s2,268369920
	.align	1
.L45:
	lw	a5,920(s1)
	addi	a5,a5,140
	sw	s2,0(a5)
	beq	s5,zero,.L46
	li	s5,0
	sw	s4,384(s1)
	sw	s3,388(s1)
	j	.L41
	.align	1
.L42:
	sub	s3,s3,a2
	sub	a2,a2,a1
	sw	a0,-36(s0)
	call	__EncAdapterMemFlushCache
	lw	a1,0(s6)
	lw	a0,-36(s0)
	mv	a2,s3
	call	__EncAdapterMemFlushCache
	j	.L43
	.align	1
.L44:
	lw	a4,1112(s1)
	sw	a4,0(a5)
	lw	a5,920(s1)
	lw	a4,1116(s1)
	addi	a5,a5,132
	sw	a4,0(a5)
	j	.L45
	.align	1
.L46:
	sw	s4,416(s1)
	sw	s3,420(s1)
	j	.L41
	.size	jpegFlushHeaderToVbv, .-jpegFlushHeaderToVbv
	.align	1
	.type	jpegCallback_checkBitstreamBufIsFull, @function
jpegCallback_checkBitstreamBufIsFull:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,964(a0)
	lw	a5,960(a0)
	mv	s1,a0
	mul	a5,a5,a4
	li	a4,4096
	add	a4,a0,a4
	lw	a3,-424(a4)
	bne	a3,zero,.L52
	srli	a3,a5,1
	sw	a3,-424(a4)
	.align	1
.L52:
	li	a4,3
	mul	a5,a5,a4
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-424(a4)
	srli	a5,a5,1
	bleu	a3,a5,.L53
	sw	a5,-424(a4)
	.align	1
.L53:
	lw	a0,908(s1)
	call	BitStreamFreeBufferSize
	li	a5,4096
	add	s1,s1,a5
	lw	a5,-424(s1)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	slt	a0,a0,a5
	addi	sp,sp,16
	jr	ra
	.size	jpegCallback_checkBitstreamBufIsFull, .-jpegCallback_checkBitstreamBufIsFull
	.globl	__divdi3
	.section	.rodata.str1.4
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC3:
	.string	"main_sw_vbv_len:%u, stm_len:%u, main_hw_vbv_offset:%u, nStreamLength:%d"
	.align	2
.LC4:
	.string	"\n"
	.text
	.align	1
	.type	jpegUpdateBitstreamData, @function
jpegUpdateBitstreamData:
	addi	sp,sp,-192
	sw	ra,188(sp)
	sw	s0,184(sp)
	sw	s1,180(sp)
	addi	s0,sp,192
	sw	s2,176(sp)
	sw	s3,172(sp)
	sw	s4,168(sp)
	sw	s5,164(sp)
	mv	s1,a0
	li	a2,152
	mv	s5,a1
	addi	a0,s0,-184
	li	a1,0
	call	memset
	lw	a0,908(s1)
	lw	s2,732(s1)
	call	BitStreamWriteOffset
	li	a5,4096
	add	a5,s1,a5
	lw	s3,-228(a5)
	lw	a5,1004(s1)
	mv	s4,a0
	beq	a5,zero,.L56
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sw	a0,8(s5)
	sw	a1,12(s5)
	.align	1
.L56:
	lw	a4,388(s1)
	lw	s2,108(s2)
	lw	a5,384(s1)
	srli	s2,s2,3
	sub	a5,a5,a4
	add	a5,a5,s2
	sw	a5,-180(s0)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L57
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+24)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,162
	addi	a3,a3,%lo(.LANCHOR0+24)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a4,-180(s0)
	lw	a3,388(s1)
	lw	a1,384(s1)
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	mv	a2,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L57:
	lw	a5,440(s1)
	bnec	a5,2,.L58
	sw	zero,440(s1)
	.align	1
.L58:
	li	a5,1
	lw	a4,8(s5)
	lw	s2,-180(s0)
	sw	a5,-168(s0)
	lw	a5,12(s5)
	lw	a2,936(s1)
	sw	a4,-176(s0)
	sw	a5,-172(s0)
	add	a4,s4,s2
	sw	s4,-184(s0)
	lbu	a5,996(s1)
	lw	a1,940(s1)
	blt	a4,a2,.L59
	sub	a2,a2,s4
	sub	s2,s2,a2
	bne	a5,zero,.L61
	add	a1,a1,s4
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	ble	s2,zero,.L61
	lw	a1,940(s1)
	mv	a2,s2
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	.align	1
.L61:
	lw	a5,940(s1)
	li	a4,-1
	add	a5,a5,s2
	sb	a4,0(a5)
	lw	a5,940(s1)
	li	a4,-39
	add	a5,a5,s2
	sb	a4,1(a5)
	lbu	a5,996(s1)
	bne	a5,zero,.L64
	lw	a1,940(s1)
	li	a2,2
	add	a1,a1,s2
	.align	1
.L72:
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	.align	1
.L64:
	lw	a5,-180(s0)
	li	a4,4096
	addi	a5,a5,2
	add	a4,s1,a4
	sw	a5,-180(s0)
	slli	a5,a5,3
	sw	a5,-336(a4)
	lw	a0,908(s1)
	addi	a1,s0,-184
	call	BitStreamAddOneBitstream
	lw	ra,188(sp)
	lw	s0,184(sp)
	lw	s1,180(sp)
	lw	s2,176(sp)
	lw	s3,172(sp)
	lw	s4,168(sp)
	lw	s5,164(sp)
	addi	sp,sp,192
	jr	ra
	.align	1
.L59:
	bne	a5,zero,.L65
	mv	a2,s2
	add	a1,a1,s4
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	.align	1
.L65:
	lw	a4,-180(s0)
	lw	a1,-184(s0)
	lw	a3,936(s1)
	add	a4,a4,a1
	addi	a2,a4,2
	lw	a5,940(s1)
	bgt	a2,a3,.L66
	add	a5,a5,a4
	li	a3,-1
	sb	a3,0(a5)
	lw	a5,940(s1)
	li	a3,-39
	add	a5,a5,a4
	sb	a3,1(a5)
	lbu	a5,996(s1)
	bne	a5,zero,.L64
	lw	a1,940(s1)
	li	a2,2
	add	a1,a1,a4
	j	.L72
	.align	1
.L66:
	add	a5,a5,a3
	li	a4,-1
	sb	a4,-1(a5)
	lw	a5,940(s1)
	li	a4,-39
	sb	a4,0(a5)
	lbu	a5,996(s1)
	bne	a5,zero,.L64
	lw	a5,936(s1)
	lw	a1,940(s1)
	addi	a5,a5,-1
	li	a2,1
	add	a1,a1,a5
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	lw	a1,940(s1)
	li	a2,1
	j	.L72
	.size	jpegUpdateBitstreamData, .-jpegUpdateBitstreamData
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: destroy mutex_overlay\n"
	.text
	.align	1
	.globl	JpegEncClose
	.type	JpegEncClose, @function
JpegEncClose:
	beq	a0,zero,.L80
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	mv	s1,a0
	bgtu	a4,a5,.L75
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+48)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	lw	a1,12(a5)
	addi	a4,a4,-1305
	addi	a3,a3,%lo(.LANCHOR0+48)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	.align	1
.L75:
	mv	a0,s1
	call	vfree
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L80:
	ret
	.size	JpegEncClose, .-JpegEncClose
	.align	1
	.globl	JpegValidBitStreamFrameNum
	.type	JpegValidBitStreamFrameNum, @function
JpegValidBitStreamFrameNum:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,908(a0)
	call	BitStreamFrameNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	JpegValidBitStreamFrameNum, .-JpegValidBitStreamFrameNum
	.align	1
	.globl	JpegGetBitStreamUnReadNum
	.type	JpegGetBitStreamUnReadNum, @function
JpegGetBitStreamUnReadNum:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,908(a0)
	call	BitStreamGetUnReadNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	JpegGetBitStreamUnReadNum, .-JpegGetBitStreamUnReadNum
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"  nUnReadNum = %d"
	.align	2
.LC7:
	.string	"size :%d, %d"
	.align	2
.LC8:
	.string	"pBitsteamFrameInfo->nFlags: %d"
	.align	2
.LC9:
	.string	"pBitsteamFrame ring ring"
	.align	2
.LC10:
	.string	"pBitsteamFrameThumb ring ring"
	.align	2
.LC11:
	.string	"exifAddr = %p, thumbAddr = {%p,%p} len = {%d,%d}, diff = %d"
	.text
	.align	1
	.globl	JpegGetOneBitstream
	.type	JpegGetOneBitstream, @function
JpegGetOneBitstream:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s6,0(sp)
	sw	ra,28(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	li	s4,4096
	add	a5,a0,s4
	mv	s2,a0
	lw	a0,908(a0)
	lw	s5,-228(a5)
	mv	s1,a1
	lui	s6,%hi(CDC_GLOBAL_LOG_LEVEL)
	call	BitStreamGetUnReadNum
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a5,2
	mv	s3,a0
	bgtu	a4,a5,.L88
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+64)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,s4,-835
	addi	a3,a3,%lo(.LANCHOR0+64)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC6)
	addi	a0,a0,%lo(.LC6)
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L88:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-428(a5)
	bne	a4,zero,.L89
	lw	a4,-496(a5)
	bne	a4,zero,.L90
	lw	a5,-440(a5)
	beq	a5,zero,.L89
	.align	1
.L90:
	li	a5,1
	bgt	s3,a5,.L89
	.align	1
.L92:
	li	a0,-1
	.align	1
.L87:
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
	.align	1
.L89:
	lw	a0,908(s2)
	call	BitStreamGetOneBitstream
	mv	s3,a0
	beq	a0,zero,.L92
	li	a2,184
	li	a1,0
	mv	a0,s1
	call	memset
	lw	a5,20(s3)
	sw	a5,0(s1)
	lw	a5,16(s3)
	sw	a5,16(s1)
	lw	a4,8(s3)
	lw	a5,12(s3)
	sw	a4,8(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	sw	a5,12(s1)
	li	a5,2
	bgtu	a4,a5,.L93
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+64)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-812
	addi	a3,a3,%lo(.LANCHOR0+64)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a2,4(s3)
	lw	a1,0(s3)
	lui	a0,%hi(.LC7)
	addi	a0,a0,%lo(.LC7)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L93:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-496(a5)
	bne	a4,zero,.L94
	lw	a5,-440(a5)
	beq	a5,zero,.L95
	.align	1
.L94:
	li	a5,4096
	add	a5,s2,a5
	lw	a5,-428(a5)
	bne	a5,zero,.L95
	lw	a0,908(s2)
	li	s4,0
	call	BitStreamGetOneBitstreamInfo
	beq	a0,zero,.L96
	lw	a5,16(a0)
	andi	s4,a5,4
	bbc	a5,2,.L96
	lw	a5,16(s1)
	li	s4,1
	ori	a5,a5,4
	sw	a5,16(s1)
	.align	1
.L96:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a5,2
	bgtu	a4,a5,.L97
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+64)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-800
	addi	a3,a3,%lo(.LANCHOR0+64)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC8)
	addi	a0,a0,%lo(.LC8)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L97:
	bnec	s4,1,.L95
	lw	a0,908(s2)
	call	BitStreamGetOneBitstream
	mv	s4,a0
	lw	a4,48(s4)
	lw	a0,0(a0)
	lw	a3,936(s2)
	li	a5,4096
	add	a1,a0,a4
	lw	a2,940(s2)
	add	a5,s2,a5
	bltu	a1,a3,.L98
	sub	a4,a4,a3
	add	a4,a4,a0
	add	a4,a2,a4
	sw	a4,-1168(a5)
	.align	1
.L100:
	lw	a4,44(s4)
	sw	zero,-1164(a5)
	sw	a4,-1160(a5)
	sw	zero,-1156(a5)
	j	.L99
	.align	1
.L98:
	add	a1,a2,a1
	sw	a1,-1168(a5)
	lw	a1,0(s4)
	lw	a4,4(s4)
	add	a4,a1,a4
	ble	a4,a3,.L100
	lw	a4,48(s4)
	sw	a2,-1164(a5)
	sub	a0,a3,a4
	sub	a0,a0,a1
	sw	a0,-1160(a5)
	lw	a2,44(s4)
	add	a4,a4,a2
	sub	a4,a4,a3
	add	a4,a4,a1
	sw	a4,-1156(a5)
	.align	1
.L99:
	lw	a5,0(s3)
	lw	a4,4(s3)
	lw	a1,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	add	a5,a5,a4
	ble	a5,a3,.L101
	li	a5,2
	bgtu	a1,a5,.L102
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+64)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-762
	addi	a3,a3,%lo(.LANCHOR0+64)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC9)
	addi	a0,a0,%lo(.LC9)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L102:
	addi	a4,s2,896
	lw	a5,44(a4)
	lw	a3,0(s4)
	add	a5,a5,a3
	sw	a5,28(s1)
	lw	a5,4(s4)
	sw	a5,20(s1)
	lw	a5,44(a4)
	lw	a3,0(s3)
	add	a5,a5,a3
	sw	a5,32(s1)
	lw	a3,40(a4)
	lw	a5,0(s3)
	sub	a2,a3,a5
	sw	a2,24(s1)
	lw	a4,44(a4)
	sw	a4,60(s1)
	lw	a4,4(s3)
	add	a5,a5,a4
	sub	a5,a5,a3
	.align	1
.L140:
	sw	a5,56(s1)
	.align	1
.L103:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a5,2
	bgtu	a4,a5,.L106
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	s3,4096
	lui	a3,%hi(.LANCHOR0+64)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,s3,-720
	addi	a3,a3,%lo(.LANCHOR0+64)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	add	a3,s2,s3
	addi	a3,a3,-1280
	lw	a2,112(a3)
	lw	a1,28(s1)
	lw	a5,124(a3)
	lw	a4,120(a3)
	lui	a0,%hi(.LC11)
	lw	a3,116(a3)
	addi	a0,a0,%lo(.LC11)
	sub	a6,a2,a1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L106:
	lbu	a5,996(s2)
	bne	a5,zero,.L109
	lw	a1,28(s1)
	lw	a2,20(s1)
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a1,32(s1)
	beq	a1,zero,.L110
	lw	a2,24(s1)
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	.align	1
.L110:
	lw	a1,60(s1)
	beq	a1,zero,.L109
	lw	a2,56(s1)
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	.align	1
.L109:
	lw	a5,452(s2)
	beq	a5,zero,.L112
	lw	a4,444(s2)
	beq	a4,zero,.L112
	sw	a5,72(s1)
	lw	a5,444(s2)
	sw	a5,64(s1)
	lw	a5,456(s2)
	sw	a5,76(s1)
	lw	a5,448(s2)
	sw	a5,68(s1)
	.align	1
.L113:
	li	a5,1
	sw	a5,80(s1)
	li	a5,8
	lw	a4,24(s1)
	sw	a5,84(s1)
	lw	a5,20(s1)
	li	a0,0
	add	a5,a5,a4
	lw	a4,56(s1)
	sw	zero,88(s1)
	add	a5,a5,a4
	sw	a5,92(s1)
	j	.L87
	.align	1
.L101:
	lw	a2,0(s4)
	lw	a4,4(s4)
	add	a4,a2,a4
	bge	a3,a4,.L104
	li	a5,2
	bgtu	a1,a5,.L105
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+64)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-745
	addi	a3,a3,%lo(.LANCHOR0+64)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC10)
	addi	a0,a0,%lo(.LC10)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L105:
	addi	a4,s2,896
	lw	a5,44(a4)
	lw	a3,0(s4)
	add	a5,a5,a3
	sw	a5,28(s1)
	lw	a3,40(a4)
	lw	a5,0(s4)
	sub	a2,a3,a5
	sw	a2,20(s1)
	lw	a2,44(a4)
	sw	a2,32(s1)
	lw	a2,4(s4)
	add	a5,a5,a2
	sub	a5,a5,a3
	sw	a5,24(s1)
	lw	a5,44(a4)
	lw	a4,0(s3)
	add	a5,a5,a4
	sw	a5,60(s1)
	lw	a5,4(s3)
	j	.L140
	.align	1
.L104:
	lw	a5,940(s2)
	add	a5,a5,a2
	sw	a5,28(s1)
	lw	a5,4(s4)
	sw	a5,20(s1)
	lw	a5,940(s2)
	lw	a4,0(s3)
	add	a5,a5,a4
	sw	a5,32(s1)
	lw	a5,4(s3)
	sw	a5,24(s1)
	j	.L103
	.align	1
.L95:
	lw	a4,0(s3)
	lw	a3,4(s3)
	lw	a5,940(s2)
	add	a5,a5,a4
	add	a4,a4,a3
	lw	a3,936(s2)
	sw	a5,28(s1)
	ble	a4,a3,.L107
	lw	a5,940(s2)
	sw	a5,32(s1)
	lw	a4,936(s2)
	lw	a5,0(s3)
	sub	a3,a4,a5
	sw	a3,20(s1)
	lw	a3,4(s3)
	add	a5,a5,a3
	sub	a5,a5,a4
	sw	a5,24(s1)
	j	.L106
	.align	1
.L107:
	lw	a5,4(s3)
	sw	a5,20(s1)
	j	.L106
	.align	1
.L112:
	sw	zero,72(s1)
	sw	zero,64(s1)
	sw	zero,76(s1)
	sw	zero,68(s1)
	j	.L113
	.size	JpegGetOneBitstream, .-JpegGetOneBitstream
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"flags: %d, %d, %d"
	.text
	.align	1
	.globl	JpegFreeOneBitstream
	.type	JpegFreeOneBitstream, @function
JpegFreeOneBitstream:
	addi	sp,sp,-192
	sw	s0,184(sp)
	sw	s1,180(sp)
	addi	s0,sp,192
	sw	s2,176(sp)
	sw	ra,188(sp)
	mv	s2,a0
	mv	s1,a1
	li	a2,152
	li	a1,0
	addi	a0,s0,-168
	call	memset
	lbu	a5,996(s2)
	bne	a5,zero,.L143
	li	a5,4096
	add	a5,s2,a5
	lw	a0,-228(a5)
	lw	a1,28(s1)
	lw	a2,20(s1)
	sw	a0,-180(s0)
	call	__EncAdapterMemFlushCache
	lw	a1,32(s1)
	lw	a0,-180(s0)
	beq	a1,zero,.L144
	lw	a2,24(s1)
	call	__EncAdapterMemFlushCache
	lw	a0,-180(s0)
	.align	1
.L144:
	lw	a1,60(s1)
	beq	a1,zero,.L143
	lw	a2,56(s1)
	call	__EncAdapterMemFlushCache
	.align	1
.L143:
	lw	a5,0(s1)
	lw	a0,908(s2)
	addi	a1,s0,-168
	sw	a5,-148(s0)
	call	BitStreamReturnOneBitstream
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-496(a5)
	bne	a4,zero,.L146
	lw	a5,-440(a5)
	beq	a5,zero,.L147
	.align	1
.L146:
	li	a4,4096
	add	a5,s2,a4
	lw	a5,-428(a5)
	bne	a5,zero,.L147
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a3,a5,.L149
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+84)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-641
	addi	a3,a3,%lo(.LANCHOR0+84)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a1,16(s1)
	lui	a0,%hi(.LC12)
	addi	a0,a0,%lo(.LC12)
	bfoz	a3,a1,2,2
	andi	a2,a1,4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L149:
	lw	a5,16(s1)
	bbc	a5,2,.L147
	lw	a5,0(s1)
	lw	a0,908(s2)
	addi	a5,a5,1
	lw	a4,44(a0)
	sw	a5,-148(s0)
	blt	a5,a4,.L150
	sw	zero,-148(s0)
	.align	1
.L150:
	addi	a1,s0,-168
	call	BitStreamReturnOneBitstream
	.align	1
.L147:
	lw	ra,188(sp)
	lw	s0,184(sp)
	lw	s1,180(sp)
	lw	s2,176(sp)
	li	a0,0
	addi	sp,sp,192
	jr	ra
	.size	JpegFreeOneBitstream, .-JpegFreeOneBitstream
	.align	1
	.globl	JpegResetBitStreamFrame
	.type	JpegResetBitStreamFrame, @function
JpegResetBitStreamFrame:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a5,4096
	add	a5,a0,a5
	lw	a1,-228(a5)
	lw	a0,908(a0)
	call	BitStreamReset
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	JpegResetBitStreamFrame, .-JpegResetBitStreamFrame
	.align	1
	.globl	JpegGetBitStreamUnReturnNum
	.type	JpegGetBitStreamUnReturnNum, @function
JpegGetBitStreamUnReturnNum:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,908(a0)
	call	BitStreamGetUnReturnNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	JpegGetBitStreamUnReturnNum, .-JpegGetBitStreamUnReturnNum
	.section	.rodata.str1.4
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: vbv_size:%d, coded_frame_num:%d, coded_size:%d, maxFrameLen:%d, start_addr:%p.\n\n"
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: GetVbvShareFd: %d\n"
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: JpegGetParameter VENC_IndexParamSize..size->nWidth=%d, size->nHeight=%d.\n\n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: VENC_IndexParamGetThumbYUV: param is NULL.\n"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: VENC_IndexParamGetThumbYUV: use sharp and crop mode, cann't get valid buf.\n"
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: VENC_IndexParamGetThumbYUV: use calculate mad, cann't get valid buf.\n"
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamGetEncodeTime is null!\033[0m\n"
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamRegionDetectLinkParam is null!\033[0m\n"
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: jpeg do not support this %d indexType\n"
	.text
	.align	1
	.globl	JpegGetParameter
	.type	JpegGetParameter, @function
JpegGetParameter:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	sw	s3,28(sp)
	li	a4,1296
	mv	s1,a0
	mv	s2,a2
	beq	a1,a4,.L166
	mv	a5,a1
	bgt	a1,a4,.L167
	li	a4,513
	beq	a1,a4,.L168
	bgt	a1,a4,.L169
	beqc	a1,18,.L170
	li	a4,512
	beq	a1,a4,.L171
	beqc	a1,15,.L172
	.align	1
.L173:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,5
	li	s1,-1
	bgtu	a3,a4,.L165
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a1)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+108)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC21)
	addi	a4,a4,-458
	addi	a3,a3,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC21)
	call	printk
	j	.L165
	.align	1
.L169:
	li	a4,1037
	beq	a1,a4,.L180
	li	a4,1281
	bne	a1,a4,.L173
	bne	a2,zero,.L190
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L190
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+108)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC16)
	lw	a1,20(a5)
	addi	a4,a4,-520
	addi	a3,a3,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC16)
	call	printk
	.align	1
.L190:
	lw	a5,876(s1)
	lw	a5,632(a5)
	bnec	a5,1,.L191
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L209
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+108)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC17)
	lw	a1,20(a5)
	addi	a4,a4,-518
	addi	a3,a3,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC17)
	.align	1
.L213:
	call	printk
	j	.L209
	.align	1
.L167:
	li	a4,1304
	beq	a1,a4,.L182
	addi	a4,a1,-1326
	li	a3,10
	bgtu	a4,a3,.L173
	lui	a3,%hi(.L175)
	addi	a3,a3,%lo(.L175)
	lea.w	a4,a3,a4
	lw	a4,0(a4)
	jr	a4
	.section	.rodata
	.align	2
	.align	2
.L175:
	.word	.L179
	.word	.L173
	.word	.L173
	.word	.L173
	.word	.L173
	.word	.L178
	.word	.L177
	.word	.L176
	.word	.L173
	.word	.L173
	.word	.L174
	.text
	.align	1
.L170:
	li	a4,4096
	add	a3,a0,a4
	lw	a5,-436(a3)
	lui	a1,%hi(CDC_GLOBAL_LOG_LEVEL)
	sw	a5,0(a2)
	lw	a2,908(a0)
	lw	a6,48(a2)
	sw	a6,4(s2)
	lw	a2,908(a0)
	lw	a7,36(a2)
	sw	a7,8(s2)
	lw	a3,-424(a3)
	sw	a3,12(s2)
	lw	a2,940(a0)
	lw	a0,%lo(CDC_GLOBAL_LOG_LEVEL)(a1)
	sw	a2,16(s2)
	li	a1,3
	bleu	a0,a1,.L184
	.align	1
.L209:
	li	s1,0
	.align	1
.L165:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	mv	a0,s1
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L184:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a2,4(sp)
	sw	a3,0(sp)
	lui	a2,%hi(.LC0)
	lw	a1,12(a1)
	lui	a3,%hi(.LANCHOR0+108)
	lui	a0,%hi(.LC13)
	addi	a4,a4,-578
	addi	a3,a3,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC13)
	call	printk
	j	.L209
	.align	1
.L177:
	lw	s3,908(s1)
	lw	a5,76(s3)
	bge	a5,zero,.L186
	li	a5,4096
	add	a5,s1,a5
	lw	a1,16(s3)
	lw	a0,-228(a5)
	call	__EncAdapterMemGetFdByVir
	sw	a0,76(s3)
	.align	1
.L186:
	lw	a5,908(s1)
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,76(a5)
	sw	a5,0(s2)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,3
	bgtu	a3,a4,.L209
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a1)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+108)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC14)
	addi	a4,a4,-564
	addi	a3,a3,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC14)
	call	printk
	j	.L209
	.align	1
.L166:
	li	a5,4096
	add	a5,a0,a5
	lw	a4,-424(a5)
	bne	a4,zero,.L188
	lw	a4,960(a0)
	lw	a3,964(a0)
	mul	a4,a4,a3
	sw	a4,-424(a5)
	.align	1
.L188:
	lw	a0,908(s1)
	call	BitStreamFreeBufferSize
	li	a5,4096
	add	s1,s1,a5
	lw	a5,-424(s1)
	bge	a0,a5,.L189
	.align	1
.L194:
	li	a5,1
	.align	1
.L211:
	sw	a5,0(s2)
	j	.L209
	.align	1
.L189:
	sw	zero,0(s2)
	j	.L209
	.align	1
.L172:
	lw	a5,952(a0)
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	sw	a5,0(a2)
	lw	a6,956(a0)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	sw	a6,4(a2)
	li	a4,3
	bgtu	a3,a4,.L209
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a1)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+108)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	addi	a4,a4,-538
	addi	a3,a3,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC15)
	call	printk
	j	.L209
	.align	1
.L168:
	li	a1,4096
	li	a2,832
	addi	a1,a1,-1328
	.align	1
.L212:
	add	a1,s1,a1
	mv	a0,s2
	call	memcpy
	j	.L209
	.align	1
.L171:
	lw	a5,1144(a0)
	j	.L211
	.align	1
.L191:
	lbu	a5,352(s1)
	beq	a5,zero,.L192
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L209
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+108)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC18)
	lw	a1,20(a5)
	addi	a4,a4,-516
	addi	a3,a3,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC18)
	j	.L213
	.align	1
.L192:
	addi	a0,s1,784
	mv	a1,s2
	call	wbYuv_GetValidBuf
	mv	s1,a0
	j	.L165
	.align	1
.L179:
	lw	a5,440(s1)
	j	.L211
	.align	1
.L178:
	sw	zero,0(s2)
	lw	a5,1004(s1)
	bne	a5,zero,.L193
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-428(a5)
	bne	a4,zero,.L193
	lw	a0,404(a5)
	call	VencFbmGetValidBufferNum
	ble	a0,zero,.L209
	.align	1
.L193:
	lw	a5,776(s1)
	bnec	a5,1,.L209
	j	.L194
	.align	1
.L174:
	lbu	a5,352(s1)
	sb	a5,1(s2)
	lbu	a5,353(s1)
	sb	a5,0(s2)
	j	.L209
	.align	1
.L180:
	bne	a2,zero,.L195
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L165
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+108)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC19)
	lw	a1,24(a5)
	addi	a4,a4,-480
	addi	a3,a3,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC19)
	.align	1
.L210:
	call	printk
	j	.L165
	.align	1
.L195:
	li	a1,4096
	li	a2,72
	addi	a1,a1,328
	j	.L212
	.align	1
.L182:
	li	a1,65536
	li	a2,980
	addi	a1,a1,1196
	j	.L212
	.align	1
.L176:
	bne	s2,zero,.L196
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L165
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+108)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC20)
	lw	a1,24(a5)
	addi	a4,a4,-465
	addi	a3,a3,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC20)
	j	.L210
	.align	1
.L196:
	li	a1,65536
	li	a2,156
	addi	a1,a1,1016
	j	.L212
	.size	JpegGetParameter, .-JpegGetParameter
	.align	1
	.type	emit_2bytes.constprop.0, @function
emit_2bytes.constprop.0:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	mv	s1,a0
	mv	a2,a1
	sw	a1,-20(s0)
	bfoz	a1,a0,15,8
	li	a0,0
	call	EntropyPutByte
	lw	a2,-20(s0)
	andi	a1,s1,0xff
	li	a0,0
	call	EntropyPutByte
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	emit_2bytes.constprop.0, .-emit_2bytes.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC22:
	.string	"copyExifDataToVbv"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: not need do copyExifDataToVbv: thumbBaseAddVir = %p, exifLength = %d\n"
	.align	2
.LC24:
	.string	"%s: %s <%s:%u>: vbv buffer not enought when copy exif-data to vbv: validSize = %d, exifSize = %d\n"
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: finish\n"
	.text
	.align	1
	.type	copyExifDataToVbv.isra.0, @function
copyExifDataToVbv.isra.0:
	addi	sp,sp,-224
	sw	s0,216(sp)
	sw	s1,212(sp)
	sw	s6,192(sp)
	addi	s0,sp,224
	sw	ra,220(sp)
	sw	s2,208(sp)
	sw	s3,204(sp)
	sw	s4,200(sp)
	sw	s5,196(sp)
	sw	s7,188(sp)
	lui	s6,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a5,2
	mv	s1,a0
	bgtu	a4,a5,.L217
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-1202
	addi	a3,a3,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC22)
	addi	a0,a0,%lo(.LC22)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L217:
	li	s7,4096
	li	a2,152
	li	a1,0
	add	s5,s1,s7
	addi	a0,s0,-200
	lw	s2,-228(s5)
	call	memset
	lw	a0,908(s1)
	call	BitStreamWriteOffset
	mv	s4,a0
	lw	a0,908(s1)
	call	BitStreamFreeBufferSize
	lw	s3,1104(s1)
	mv	a5,a0
	beq	s3,zero,.L218
	lw	a2,1120(s1)
	bne	a2,zero,.L219
	.align	1
.L218:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a5,5
	bgtu	a4,a5,.L216
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC23)
	lw	a6,1120(s1)
	lw	a1,20(a1)
	mv	a5,s3
	addi	a4,a4,-1191
	addi	a3,a3,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC23)
	.align	1
.L235:
	call	printk
	.align	1
.L216:
	lw	ra,220(sp)
	lw	s0,216(sp)
	lw	s1,212(sp)
	lw	s2,208(sp)
	lw	s3,204(sp)
	lw	s4,200(sp)
	lw	s5,196(sp)
	lw	s6,192(sp)
	lw	s7,188(sp)
	addi	sp,sp,224
	jr	ra
	.align	1
.L219:
	bgeu	a0,a2,.L222
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a4,5
	bgtu	a3,a4,.L216
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	mv	a6,a2
	lui	a3,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC24)
	lw	a1,20(a1)
	addi	a4,s7,-1185
	addi	a3,a3,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC24)
	j	.L235
	.align	1
.L222:
	lw	a5,104(s5)
	li	a4,-1
	sw	a5,-156(s0)
	lw	a5,100(s5)
	mv	a1,s3
	sub	a5,a5,s3
	sw	a5,-152(s0)
	li	a5,4
	sw	a5,-184(s0)
	li	a5,-1
	sw	a5,-188(s0)
	lw	a5,940(s1)
	mv	a0,s2
	sw	s4,-200(s0)
	sw	a4,-192(s0)
	add	s4,a5,s4
	sw	a2,-196(s0)
	call	__EncAdapterMemFlushCache
	lw	a4,-200(s0)
	lw	s7,-196(s0)
	lw	s5,936(s1)
	add	a3,s7,a4
	lbu	a5,996(s1)
	ble	a3,s5,.L224
	sub	s5,s5,a4
	sub	s7,s7,s5
	bne	a5,zero,.L225
	mv	a2,s5
	mv	a1,s4
	mv	a0,s2
	call	__EncAdapterMemFlushCache
	lw	a1,940(s1)
	mv	a2,s7
	mv	a0,s2
	call	__EncAdapterMemFlushCache
	.align	1
.L225:
	mv	a2,s5
	mv	a1,s3
	mv	a0,s4
	call	memcpy
	lw	a0,940(s1)
	mv	a2,s7
	add	a1,s3,s5
	call	memcpy
	lbu	a5,996(s1)
	bne	a5,zero,.L227
	mv	a2,s5
	mv	a1,s4
	mv	a0,s2
	call	__EncAdapterMemFlushCache
	lw	a1,940(s1)
	mv	a2,s7
	.align	1
.L234:
	mv	a0,s2
	call	__EncAdapterMemFlushCache
	.align	1
.L227:
	lw	a2,-196(s0)
	mv	a1,s3
	mv	a0,s2
	call	__EncAdapterMemFlushCache
	lw	a0,908(s1)
	addi	a1,s0,-200
	call	BitStreamAddOneBitstream
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	li	a5,3
	bgtu	a4,a5,.L216
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+128)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC25)
	addi	a4,a4,-1126
	addi	a3,a3,%lo(.LANCHOR0+128)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC25)
	call	printk
	j	.L216
	.align	1
.L224:
	lw	a2,1120(s1)
	bne	a5,zero,.L228
	mv	a1,s4
	mv	a0,s2
	sw	a2,-212(s0)
	call	__EncAdapterMemFlushCache
	lw	a2,-212(s0)
	.align	1
.L228:
	mv	a1,s3
	mv	a0,s4
	sw	a2,-212(s0)
	call	memcpy
	lbu	a5,996(s1)
	lw	a2,-212(s0)
	bne	a5,zero,.L227
	mv	a1,s4
	j	.L234
	.size	copyExifDataToVbv.isra.0, .-copyExifDataToVbv.isra.0
	.section	.rodata.str1.4
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: the_123, palloc memory, %d %d nThumbSize=%u\n"
	.align	2
.LC27:
	.string	"%s: %s <%s:%u>: the_123, pThumbWbAddrPhyY=%u, pThumbWbAddrPhyC=%u\n"
	.text
	.align	1
	.type	JpegInitMemWbYuv.isra.0, @function
JpegInitMemWbYuv.isra.0:
	lw	a5,1128(a0)
	bne	a5,zero,.L249
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-484(a5)
	li	a3,3
	beqc	a5,1,.L239
	li	a3,1
	beqc	a5,2,.L239
	li	a3,2
	beqc	a5,3,.L239
	li	a3,0
	.align	1
.L239:
	addi	a2,a0,896
	lw	a5,64(a2)
	li	a4,4096
	addi	a5,a5,15
	andi	a5,a5,-16
	add	a1,a0,a4
	srl	a5,a5,a3
	lw	s2,88(a2)
	lw	s5,92(a2)
	sw	a5,-452(a1)
	lw	a6,68(a2)
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	addi	a6,a6,15
	andi	a6,a6,-16
	srl	a6,a6,a3
	mul	a7,a5,a6
	li	a3,3
	sw	a6,-448(a1)
	mul	a7,a7,a3
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	lw	s3,-228(a1)
	srli	a7,a7,1
	sw	a7,1124(a0)
	mv	s1,a0
	bgtu	a2,a3,.L240
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC26)
	lw	a1,12(a1)
	addi	a4,a4,-1250
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC26)
	call	printk
	.align	1
.L240:
	lw	a1,1124(s1)
	mv	a3,s5
	mv	a2,s2
	mv	a0,s3
	call	__EncAdapterMemPalloc
	sw	a0,1128(s1)
	mv	a1,a0
	beq	a0,zero,.L236
	lw	a2,1124(s1)
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	lw	a1,1128(s1)
	mv	a0,s3
	call	__EncAdapterMemGetPhysicAddress
	li	a4,4096
	sw	a0,1136(s1)
	addi	s2,s1,1024
	add	s1,s1,a4
	addi	a2,s1,384
	lw	a3,24(a2)
	lw	a1,100(s2)
	addi	s1,s1,-512
	add	a3,a3,a1
	sw	a3,24(a2)
	lw	a3,64(s1)
	lw	a6,60(s1)
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	mul	a6,a6,a3
	lw	a3,104(s2)
	mv	a5,a0
	add	a3,a3,a6
	add	a6,a0,a6
	sw	a3,108(s2)
	sw	a6,116(s2)
	li	a3,3
	bgtu	a2,a3,.L236
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC27)
	lw	a1,12(a1)
	addi	a4,a4,-1232
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC27)
	call	printk
	.align	1
.L236:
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
.L249:
	ret
	.size	JpegInitMemWbYuv.isra.0, .-JpegInitMemWbYuv.isra.0
	.section	.rodata.str1.4
	.align	2
.LC28:
	.string	"%s: %s <%s:%u>: Crop parameter {%d, %d, %d, %d}error\n"
	.align	2
.LC29:
	.string	"%s: %s <%s:%u>: This colorFormat can not allocate the correct phyAddress of chroma.\n"
	.text
	.align	1
	.type	jpegUpdateInputBufferInfo, @function
jpegUpdateInputBufferInfo:
	addi	sp,sp,-624
	sw	s0,616(sp)
	sw	s1,612(sp)
	addi	s0,sp,624
	sw	s2,608(sp)
	sw	s3,604(sp)
	sw	ra,620(sp)
	mv	s2,a0
	mv	s3,a1
	mv	s1,a2
	li	a1,0
	li	a2,572
	addi	a0,s0,-604
	call	memset
	lbu	a5,896(s2)
	beq	a5,zero,.L253
	lw	a1,904(s2)
	.align	1
.L254:
	lw	a5,460(s2)
	li	a4,90
	divu	a5,a5,a4
	sw	a5,-604(s0)
	lbu	a5,332(s3)
	beq	a5,zero,.L255
	li	a5,4096
	add	a5,s2,a5
	lw	a5,-496(a5)
	bne	a5,zero,.L255
	lw	a3,336(s3)
	.align	1
.L256:
	lw	a5,960(s2)
	sw	a3,-568(s0)
	addi	a5,a5,7
	srli	a5,a5,3
	sw	a5,-592(s0)
	lw	a5,964(s2)
	lw	a6,952(s2)
	addi	a5,a5,7
	srli	a5,a5,3
	sw	a5,-588(s0)
	lw	a5,36(s3)
	beq	a5,zero,.L257
	lw	a7,48(s3)
	bgt	a7,a6,.L258
	lw	a0,52(s3)
	lw	a4,956(s2)
	bgt	a0,a4,.L258
	li	a5,31
	ble	a7,a5,.L258
	ble	a0,a5,.L258
	lw	a2,40(s3)
	blt	a6,a2,.L258
	lw	a5,44(s3)
	bge	a4,a5,.L259
	.align	1
.L258:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	bgtu	a4,a5,.L261
	lw	a5,52(s3)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a5,0(sp)
	lui	a3,%hi(.LANCHOR0+168)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC28)
	lw	a6,44(s3)
	lw	a5,40(s3)
	lw	a1,12(a1)
	li	a4,1196
	addi	a3,a3,%lo(.LANCHOR0+168)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC28)
	call	printk
	.align	1
.L261:
	mv	a2,s1
	addi	a1,s0,-604
	addi	a0,s2,948
	call	UpdateScalerInfo
	lw	a5,-560(s0)
	lw	ra,620(sp)
	sw	a5,4(s1)
	lw	a5,-556(s0)
	lw	s2,608(sp)
	sw	a5,8(s1)
	lw	a5,-552(s0)
	lw	s0,616(sp)
	sw	a5,12(s1)
	lw	s3,604(sp)
	lw	s1,612(sp)
	addi	sp,sp,624
	jr	ra
	.align	1
.L253:
	lw	a1,24(s3)
	j	.L254
	.align	1
.L255:
	lw	a3,972(s2)
	j	.L256
	.align	1
.L259:
	andi	a4,a2,15
	andi	a7,a7,-8
	sw	a4,-540(s0)
	andi	a4,a5,7
	andi	a0,a0,-8
	andi	a2,a2,-16
	andi	a5,a5,-8
	sw	a4,-536(s0)
	srai	a4,a7,3
	sw	a2,40(s3)
	sw	a5,44(s3)
	sw	a7,48(s3)
	sw	a0,52(s3)
	sw	a4,-600(s0)
	sw	a0,-480(s0)
	srai	a4,a0,3
	lw	a0,968(s2)
	lw	a6,20(s3)
	sw	a4,-596(s0)
	mul	a4,a5,a0
	add	a6,a6,a2
	li	t1,1
	add	a6,a6,a4
	sw	a6,-560(s0)
	sw	t1,-504(s0)
	addi	a6,a3,-2
	sw	a2,-492(s0)
	sw	a5,-488(s0)
	sw	a7,-484(s0)
	bgtu	a6,t1,.L262
	li	a3,2
	div	a4,a5,a3
	srli	a5,a0,1
	mul	a4,a4,a5
	div	a5,a2,a3
	lw	a3,956(s2)
	addi	a3,a3,15
	add	a4,a4,a5
	add	a5,a4,a1
	sw	a5,-556(s0)
	andi	a5,a3,-16
	mul	a5,a5,a0
	srli	a5,a5,2
	add	a4,a5,a4
	add	a5,a4,a1
	.align	1
.L273:
	sw	a5,-552(s0)
	j	.L261
	.align	1
.L262:
	bgtu	a3,t1,.L263
	li	a4,2
	div	a5,a5,a4
	mul	a5,a5,a0
	add	a5,a5,a2
	.align	1
.L274:
	add	a5,a1,a5
	sw	a5,-556(s0)
	j	.L273
	.align	1
.L263:
	addi	a6,a3,-6
	bgtu	a6,t1,.L264
	srli	a3,a0,1
	mul	a3,a3,a5
	li	a5,2
	div	a5,a2,a5
	add	a2,a3,a5
	add	a5,a1,a2
	sw	a5,-556(s0)
	lw	a5,956(s2)
	addi	a5,a5,15
	andi	a5,a5,-16
	mul	a5,a5,a0
	srli	a5,a5,1
	add	a5,a5,a2
	add	a5,a5,a1
	j	.L273
	.align	1
.L264:
	addi	a3,a3,-4
	li	a5,1
	bgtu	a3,a5,.L265
	add	a5,a4,a2
	j	.L274
	.align	1
.L265:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L261
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	lui	a3,%hi(.LANCHOR0+168)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC29)
	li	a4,1235
	addi	a3,a3,%lo(.LANCHOR0+168)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC29)
	call	printk
	j	.L261
	.align	1
.L257:
	lw	a5,956(s2)
	srli	a6,a6,3
	srli	a4,a5,3
	sw	a4,-596(s0)
	lw	a4,20(s3)
	addi	a2,a3,-6
	sw	a4,-560(s0)
	lw	a4,24(s3)
	li	a1,1
	sw	zero,-492(s0)
	sw	zero,-488(s0)
	sw	zero,-484(s0)
	sw	zero,-480(s0)
	sw	a6,-600(s0)
	sw	a4,-556(s0)
	bgtu	a2,a1,.L267
	lw	a3,968(s2)
	addi	a5,a5,15
	andi	a5,a5,-16
	mul	a5,a5,a3
	srli	a5,a5,1
	.align	1
.L275:
	add	a5,a5,a4
	j	.L273
	.align	1
.L267:
	addi	a3,a3,-2
	bgtu	a3,a1,.L268
	lw	a3,968(s2)
	addi	a5,a5,15
	andi	a5,a5,-16
	mul	a5,a5,a3
	srli	a5,a5,2
	j	.L275
	.align	1
.L268:
	sw	a4,-552(s0)
	j	.L261
	.size	jpegUpdateInputBufferInfo, .-jpegUpdateInputBufferInfo
	.section	.rodata.str1.4
	.align	2
.LC30:
	.string	"F%d pRegConf->bIsMainFrame:%d, pInputbuffer:%p"
	.text
	.align	1
	.type	jpegCallback_updateEncodeParamImmediately, @function
jpegCallback_updateEncodeParamImmediately:
	addi	sp,sp,-480
	sw	ra,476(sp)
	sw	s0,472(sp)
	sw	s1,468(sp)
	addi	s0,sp,480
	sw	s2,464(sp)
	sw	s3,460(sp)
	sw	s6,448(sp)
	sw	s4,456(sp)
	sw	s5,452(sp)
	mv	s2,a1
	lw	s5,56(a1)
	mv	s1,a0
	li	a1,0
	mv	s3,a2
	addi	a0,s0,-476
	li	a2,444
	call	memset
	lw	a0,532(s1)
	li	a3,0
	li	a2,0
	mv	a1,s2
	call	vcsUpdateRegConfRT
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	lw	s6,96(s2)
	bgtu	a4,a5,.L277
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	s4,4096
	lui	a3,%hi(.LANCHOR0+188)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,s4,506
	addi	a3,a3,%lo(.LANCHOR0+188)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	add	s4,s1,s4
	lw	a2,48(s2)
	lw	a1,-420(s4)
	lui	a0,%hi(.LC30)
	addi	a0,a0,%lo(.LC30)
	mv	a3,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L277:
	lw	a5,48(s2)
	bnec	a5,1,.L278
	beq	s3,zero,.L278
	li	a2,352
	mv	a1,s3
	mv	a0,s1
	call	memcpy
	addi	a2,s0,-476
	mv	a1,s3
	mv	a0,s1
	call	jpegUpdateInputBufferInfo
	mv	a3,s6
	mv	a2,s5
	addi	a1,s0,-476
	addi	a0,s1,500
	call	vcuUtil_RtUpdataFrameRegParam_Jpeg
	.align	1
.L278:
	lw	ra,476(sp)
	lw	s0,472(sp)
	lw	s1,468(sp)
	lw	s2,464(sp)
	lw	s3,460(sp)
	lw	s4,456(sp)
	lw	s5,452(sp)
	lw	s6,448(sp)
	li	a0,0
	addi	sp,sp,480
	jr	ra
	.size	jpegCallback_updateEncodeParamImmediately, .-jpegCallback_updateEncodeParamImmediately
	.section	.rodata.str1.4
	.align	2
.LC31:
	.string	"flag:%x, %02x %02x %02x %02x %02x"
	.align	2
.LC32:
	.string	"%s: %s <%s:%u>: The ValidSize of VBV may be not enouth to save the InsertData!\n"
	.text
	.align	1
	.type	jpegEncHeader, @function
jpegEncHeader:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	mv	s2,a0
	mv	s4,a1
	mv	s5,a2
	mv	s3,a3
	beq	a1,zero,.L284
	addi	s1,a0,360
	li	a2,24
	li	a1,0
	mv	a0,s1
	call	memset
	addi	a4,s2,896
	lw	a3,44(a4)
	addi	a5,s2,256
	sw	a3,104(a5)
	lw	a4,48(a4)
	sw	a4,108(a5)
	.align	1
.L285:
	lw	a2,0(s1)
	li	a1,255
	add	a2,a2,s5
	li	a0,0
	sw	a2,8(s1)
	sw	a2,12(s1)
	mv	a2,s1
	call	EntropyPutByte
	mv	a2,s1
	li	a1,216
	li	a0,0
	call	EntropyPutByte
	sw	zero,452(s2)
	sw	zero,444(s2)
	sw	zero,456(s2)
	sw	zero,448(s2)
	beq	s4,zero,.L287
	lw	a2,440(s2)
	bnec	a2,1,.L288
	li	a4,4096
	lw	s4,432(s2)
	add	a4,s2,a4
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,-424(a4)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	addi	a5,s4,14
	add	a5,a5,a4
	bgeu	a5,s3,.L289
	lw	a4,12(s1)
	addi	a5,s2,384
	sw	a4,68(a5)
	lbu	a4,436(s2)
	li	a1,-1
	sb	a4,-59(s0)
	li	a4,2
	sb	a1,-64(s0)
	sb	zero,-63(s0)
	sb	zero,-62(s0)
	sb	zero,-61(s0)
	sb	a2,-60(s0)
	sb	zero,-58(s0)
	sb	zero,-57(s0)
	sb	zero,-56(s0)
	sb	zero,-55(s0)
	sb	zero,-54(s0)
	sb	zero,-53(s0)
	sb	zero,-52(s0)
	sb	zero,-51(s0)
	sw	a4,56(a5)
	lw	s3,40(a5)
	bgtu	a3,a4,.L290
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+232)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,719
	addi	a3,a3,%lo(.LANCHOR0+232)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lbu	a6,4(s3)
	lbu	a5,3(s3)
	lbu	a4,2(s3)
	lbu	a3,1(s3)
	lbu	a2,0(s3)
	lui	a0,%hi(.LC31)
	addi	a0,a0,%lo(.LC31)
	li	a1,231
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L290:
	li	s6,65536
	li	s5,231
	addi	s6,s6,-13
	.align	1
.L291:
	bne	s4,zero,.L294
	lw	a5,12(s1)
	lw	a4,452(s2)
	sw	a5,456(s2)
	bgeu	a5,a4,.L295
	lw	a3,4(s1)
	sub	a4,a3,a4
	sw	a4,444(s2)
	lw	a4,0(s1)
	sub	a5,a5,a4
	sw	a5,448(s2)
	lw	a5,0(s1)
	sw	a5,456(s2)
	.align	1
.L288:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-496(a5)
	bne	a4,zero,.L287
	lw	a5,-440(a5)
	bne	a5,zero,.L287
	li	a0,65536
	mv	a1,s1
	addi	a0,a0,-32
	call	emit_2bytes.constprop.0
	mv	a1,s1
	li	a0,16
	call	emit_2bytes.constprop.0
	li	s3,20480
	mv	a1,s1
	addi	a0,s3,-1466
	call	emit_2bytes.constprop.0
	mv	a1,s1
	addi	a0,s3,-1722
	call	emit_2bytes.constprop.0
	mv	a2,s1
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a1,s1
	li	a0,257
	call	emit_2bytes.constprop.0
	mv	a2,s1
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a1,s1
	li	a0,1
	call	emit_2bytes.constprop.0
	mv	a1,s1
	li	a0,1
	call	emit_2bytes.constprop.0
	mv	a2,s1
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s1
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	.align	1
.L287:
	mv	a2,s1
	li	a1,0
	mv	a0,s2
	call	emit_dqt
	mv	a2,s1
	li	a1,1
	mv	a0,s2
	call	emit_dqt
	lui	s4,%hi(.LANCHOR0+264)
	mv	a1,s1
	mv	a0,s2
	li	s3,0
	addi	s4,s4,%lo(.LANCHOR0+264)
	li	s5,432
	call	emit_sof
	.align	1
.L297:
	add	a5,s4,s3
	lbu	a1,0(a5)
	mv	a2,s1
	li	a0,0
	addi	s3,s3,1
	call	EntropyPutByte
	bne	s3,s5,.L297
	mv	a1,s1
	mv	a0,s2
	call	emit_sos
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
	.align	1
.L284:
	addi	s1,a0,392
	li	a2,24
	mv	a0,s1
	call	memset
	addi	a4,s2,1024
	lw	a3,80(a4)
	addi	a5,s2,384
	sw	a3,8(a5)
	lw	a4,84(a4)
	sw	a4,12(a5)
	j	.L285
	.align	1
.L294:
	bgtu	s4,s6,.L292
	bfoz	s7,s4,15,0
	li	s4,0
	.align	1
.L293:
	bfos	a5,s7,15,0
	addi	a4,a5,12
	addi	a5,a5,2
	bfoz	a3,a4,15,8
	mv	a2,s1
	li	a1,14
	addi	a0,s0,-64
	sb	a4,-61(s0)
	bfoz	a4,a5,15,8
	sb	s5,-63(s0)
	sb	a3,-62(s0)
	sb	a4,-52(s0)
	sb	a5,-51(s0)
	call	EntropyCopyData
	mv	a0,s3
	mv	a2,s1
	mv	a1,s7
	addi	s5,s5,1
	add	s3,s3,s7
	andi	s5,s5,0xff
	call	EntropyCopyData
	j	.L291
	.align	1
.L292:
	sub	s4,s4,s6
	mv	s7,s6
	j	.L293
	.align	1
.L295:
	sub	a5,a5,a4
	sw	a5,444(s2)
	sw	zero,448(s2)
	sw	zero,456(s2)
	j	.L288
	.align	1
.L289:
	li	a5,5
	bgtu	a3,a5,.L288
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	lui	a3,%hi(.LANCHOR0+248)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC32)
	li	a4,799
	addi	a3,a3,%lo(.LANCHOR0+248)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC32)
	call	printk
	j	.L288
	.size	jpegEncHeader, .-jpegEncHeader
	.section	.rodata.str1.4
	.align	2
.LC33:
	.string	"Default"
	.align	2
.LC34:
	.string	"Define"
	.align	2
.LC35:
	.string	"\n**********Ch[%d] JPEG F%d,%d BaseInfo Start**********\n"
	.align	2
.LC36:
	.string	"cb6c372d494ef3a6dca58883d89588db95f9f555"
	.align	2
.LC37:
	.string	"CommitVersion: %s\n"
	.align	2
.LC38:
	.string	"InputFormat: %s, OutputFormat: %s, ColourSpace: %s\n"
	.align	2
.LC39:
	.string	"Link: Isp2Ve:%d Ve2Isp:%d, Sharp:%d\n"
	.align	2
.LC40:
	.string	"Mode:%d, RcMode: %d, Quality: %d\n"
	.align	2
.LC41:
	.string	"Rotation: %d\n"
	.align	2
.LC42:
	.string	"BitRate(bps): %d\n"
	.globl	__mulsf3
	.globl	__fixsfsi
	.align	2
.LC44:
	.string	"BitRange(bps): Rate[%d,%d], Ratio:%d%%, Th:%d, Step{%d,%d}, Delay{%d,%d}, Quality[%d,%d]\n"
	.align	2
.LC45:
	.string	"PicSize: %u(%u)x%u->(%u,%u)%ux%u->%ux%u\n"
	.align	2
.LC46:
	.string	"PicSize: %u(%u)x%u->%ux%u\n"
	.align	2
.LC47:
	.string	"ThumbSize: %dx%d\n"
	.align	2
.LC48:
	.string	"wb: en:%d, num:%d size:%dx%d\n"
	.align	2
.LC49:
	.string	"VBV(Byte): Main:%d, Th:%d, Thumb:%d\n"
	.align	2
.LC50:
	.string	"DropFrameCnt: %d\n"
	.align	2
.LC51:
	.string	"HwTime(us): Enc{Cur:%lld, Avg:%lld, Max:%lld}, Empty{Curr:%d, Avg:%d, Max:%d}\n"
	.align	2
.LC52:
	.string	"SwTime(us): Num:%d, Enc{Cur:%lld, Avg:%lld, Max:%lld}, Empty{Cur:%d, Avg:%d, Max:%d}\n"
	.align	2
.LC53:
	.string	"MemCost(byte): CPU:%d, ION:%d\n"
	.align	2
.LC54:
	.string	"Texture:%d, %s, [%d,%d], [%d,%d,%d], %d, %lld(us), step[X:%d,Y:%d]\n"
	.align	2
.LC55:
	.string	"Tcurve:[%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC56:
	.string	"**********Ch[%d] JPEG F%d,%d BaseInfo End**********\n\n"
	.align	2
.LC57:
	.string	"%s: %s <%s:%u>: \033[40;31mbase proc info %dbytes is larger than %dbytes\033[0m\n"
	.align	2
.LC58:
	.string	"setup proc info: base_data = %p, base_size = %d, id = %d"
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC43:
	.word	1120403456
	.text
	.align	1
	.type	jpegUpdateProcInfo, @function
jpegUpdateProcInfo:
	addi	sp,sp,-128
	sw	s0,120(sp)
	sw	s3,108(sp)
	addi	s0,sp,128
	sw	s4,104(sp)
	sw	ra,124(sp)
	sw	s1,116(sp)
	sw	s2,112(sp)
	sw	s5,100(sp)
	sw	s6,96(sp)
	sw	s7,92(sp)
	li	a2,4096
	add	a5,a0,a2
	lw	s2,-272(a5)
	mv	s3,a0
	addi	a2,a2,-2048
	li	a1,0
	mv	a0,s2
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	sw	zero,-52(s0)
	call	memset
	lw	a5,972(s3)
	li	s4,0
	bnec	a5,19,.L303
	lbu	a5,995(s3)
	li	s4,3
	bne	a5,zero,.L303
	lbu	a5,994(s3)
	li	s4,2
	bne	a5,zero,.L303
	lbu	s4,993(s3)
	snez	s4,s4
	.align	1
.L303:
	li	s5,4096
	add	s5,s3,s5
	lw	a4,-420(s5)
	lw	a3,-416(s5)
	lw	a2,-276(s5)
	lui	a1,%hi(.LC35)
	addi	a1,a1,%lo(.LC35)
	mv	a0,s2
	call	sprintf
	lui	a2,%hi(.LC36)
	lui	a1,%hi(.LC37)
	mv	s1,a0
	addi	a2,a2,%lo(.LC36)
	addi	a1,a1,%lo(.LC37)
	add	a0,s2,a0
	call	sprintf
	addi	a1,s3,896
	lw	a3,80(a1)
	lw	a1,76(a1)
	lw	a4,-320(s5)
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	add	s4,s4,a1
	addi	a0,a5,176
	addi	a2,a5,240
	addi	s1,s1,56
	slli	a4,a4,4
	slli	a3,a3,4
	slli	s4,s4,4
	lui	a1,%hi(.LC38)
	add	a4,a5,a4
	add	a3,a0,a3
	add	a2,a2,s4
	addi	a1,a1,%lo(.LC38)
	add	a0,s2,s1
	call	sprintf
	lw	a4,-1340(s5)
	lbu	a3,352(s3)
	lbu	a2,353(s3)
	add	s1,a0,s1
	lui	a1,%hi(.LC39)
	addi	a1,a1,%lo(.LC39)
	add	a0,s2,s1
	call	sprintf
	lw	a4,1144(s3)
	lw	a3,-412(s5)
	lw	a2,-428(s5)
	add	s1,a0,s1
	lui	a1,%hi(.LC40)
	addi	a1,a1,%lo(.LC40)
	add	a0,s2,s1
	call	sprintf
	lw	a2,460(s3)
	add	s1,a0,s1
	lui	a1,%hi(.LC41)
	add	a0,s2,s1
	addi	a1,a1,%lo(.LC41)
	call	sprintf
	lw	a5,-412(s5)
	add	s1,a0,s1
	bnec	a5,1,.L304
	lw	a2,-408(s5)
	lui	a1,%hi(.LC42)
	addi	a1,a1,%lo(.LC42)
	add	a0,s2,s1
	call	sprintf
	lw	a7,-376(s5)
	lw	a6,-380(s5)
	lw	a5,-384(s5)
	lui	a4,%hi(.LC43)
	lw	a1,%lo(.LC43)(a4)
	add	s1,a0,s1
	sw	a7,-92(s0)
	lw	a0,-388(s5)
	sw	a6,-88(s0)
	sw	a5,-84(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a4,-360(s5)
	lw	a7,-92(s0)
	sw	a4,12(sp)
	lw	a4,-364(s5)
	lw	a6,-88(s0)
	sw	a4,8(sp)
	lw	a4,-368(s5)
	lw	a5,-84(s0)
	sw	a4,4(sp)
	lw	a4,-372(s5)
	lui	a1,%hi(.LC44)
	sw	a4,0(sp)
	lw	a3,-396(s5)
	lw	a2,-392(s5)
	mv	a4,a0
	addi	a1,a1,%lo(.LC44)
	add	a0,s2,s1
	call	sprintf
	add	s1,a0,s1
	.align	1
.L304:
	addi	a1,s3,896
	lw	a2,56(a1)
	lw	a3,72(a1)
	lw	a4,60(a1)
	lw	a5,64(a1)
	lw	a6,68(a1)
	lw	a1,36(s3)
	add	a0,s2,s1
	beq	a1,zero,.L305
	sw	a5,4(sp)
	lw	a5,52(s3)
	lui	a1,%hi(.LC45)
	sw	a6,8(sp)
	sw	a5,0(sp)
	lw	a7,48(s3)
	lw	a6,44(s3)
	lw	a5,40(s3)
	addi	a1,a1,%lo(.LC45)
	call	sprintf
	.align	1
.L345:
	li	a5,4096
	add	a5,s3,a5
	lw	a2,-1176(a5)
	add	s1,a0,s1
	beq	a2,zero,.L307
	lw	a3,-1172(a5)
	beq	a3,zero,.L307
	lui	a1,%hi(.LC47)
	add	a0,s2,s1
	addi	a1,a1,%lo(.LC47)
	call	sprintf
	add	s1,s1,a0
	.align	1
.L307:
	lw	a2,788(s3)
	beq	a2,zero,.L308
	lw	a5,824(s3)
	lw	a4,820(s3)
	lw	a3,792(s3)
	lui	a1,%hi(.LC48)
	add	a0,s2,s1
	addi	a1,a1,%lo(.LC48)
	call	sprintf
	add	s1,s1,a0
	.align	1
.L308:
	li	s4,4096
	add	s4,s3,s4
	lw	a4,-432(s4)
	lw	a3,-424(s4)
	lw	a2,-436(s4)
	lui	a1,%hi(.LC49)
	addi	a1,a1,%lo(.LC49)
	add	a0,s2,s1
	call	sprintf
	lw	a2,400(s4)
	add	s1,a0,s1
	lui	a1,%hi(.LC50)
	addi	a1,a1,%lo(.LC50)
	add	a0,s2,s1
	call	sprintf
	lw	a5,356(s4)
	add	s1,a0,s1
	sw	a5,8(sp)
	lw	a5,344(s4)
	lui	a1,%hi(.LC51)
	sw	a5,4(sp)
	lw	a5,336(s4)
	addi	a1,a1,%lo(.LC51)
	sw	a5,0(sp)
	lw	a3,244(s4)
	lw	a6,160(s4)
	lw	a7,164(s4)
	lw	a4,304(s4)
	lw	a5,308(s4)
	lw	a2,240(s4)
	add	a0,s2,s1
	call	sprintf
	lw	a5,392(s4)
	add	s1,a0,s1
	sw	a5,16(sp)
	lw	a5,380(s4)
	lui	a1,%hi(.LC52)
	sw	a5,12(sp)
	lw	a5,372(s4)
	addi	a1,a1,%lo(.LC52)
	sw	a5,8(sp)
	lw	a4,152(s4)
	lw	a5,156(s4)
	sw	a4,0(sp)
	sw	a5,4(sp)
	lw	a5,284(s4)
	lw	a6,296(s4)
	lw	a7,300(s4)
	lw	a4,280(s4)
	lw	a2,-416(s4)
	add	a0,s2,s1
	call	sprintf
	lw	a3,408(s4)
	add	s1,a0,s1
	lw	a2,412(s4)
	lui	a1,%hi(.LC53)
	add	a0,s2,s1
	addi	a1,a1,%lo(.LC53)
	call	sprintf
	lw	a5,788(s3)
	add	s1,a0,s1
	beq	a5,zero,.L309
	lbu	a5,352(s3)
	beq	a5,zero,.L309
	li	a5,65536
	add	a5,s3,a5
	lbu	a2,1126(a5)
	beq	a2,zero,.L309
	lbu	a5,1138(a5)
	beq	a5,zero,.L319
	lui	a3,%hi(.LC34)
	addi	a3,a3,%lo(.LC34)
	.align	1
.L310:
	li	s4,65536
	add	s4,s3,s4
	lw	a5,1168(s4)
	lui	a1,%hi(.LC54)
	sw	a5,20(sp)
	lw	a5,1164(s4)
	addi	a1,a1,%lo(.LC54)
	sw	a5,16(sp)
	li	a5,69632
	add	a5,s3,a5
	lw	a4,-1920(a5)
	lw	a5,-1916(a5)
	sw	a4,8(sp)
	sw	a5,12(sp)
	lhu	a5,1022(s4)
	add	a0,s2,s1
	sw	a5,4(sp)
	lhu	a5,1020(s4)
	sw	a5,0(sp)
	lhu	a7,1018(s4)
	lhu	a6,1016(s4)
	lbu	a5,1141(s4)
	lbu	a4,1140(s4)
	call	sprintf
	lhu	a5,1070(s4)
	add	s1,a0,s1
	sw	a5,16(sp)
	lhu	a5,1066(s4)
	lui	a1,%hi(.LC55)
	sw	a5,12(sp)
	lhu	a5,1062(s4)
	add	a0,s2,s1
	sw	a5,8(sp)
	lhu	a5,1058(s4)
	addi	a1,a1,%lo(.LC55)
	sw	a5,4(sp)
	lhu	a5,1054(s4)
	sw	a5,0(sp)
	lhu	a7,1050(s4)
	lhu	a6,1046(s4)
	lhu	a5,1042(s4)
	lhu	a4,1038(s4)
	lhu	a3,1034(s4)
	lhu	a2,1030(s4)
	call	sprintf
	add	s1,a0,s1
	.align	1
.L309:
	li	s4,4096
	add	s5,s3,s4
	lw	a4,-420(s5)
	lw	a3,-416(s5)
	lw	a2,-276(s5)
	lui	a1,%hi(.LC56)
	add	a0,s2,s1
	addi	a1,a1,%lo(.LC56)
	call	sprintf
	addi	a6,s4,-2048
	add	a5,a0,s1
	lui	s1,%hi(CDC_GLOBAL_LOG_LEVEL)
	bleu	a5,a6,.L311
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a4,6
	bgtu	a3,a4,.L312
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+696)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC57)
	lw	a1,24(a1)
	li	a4,337
	addi	a3,a3,%lo(.LANCHOR0+696)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC57)
	call	printk
	.align	1
.L312:
	li	a5,4096
	add	a5,s3,a5
	lw	a4,-268(a5)
	beq	a4,zero,.L313
	lw	a5,-272(a5)
	sw	a4,-64(s0)
	sw	a5,-68(s0)
	.align	1
.L313:
	li	a5,4096
	add	a5,s3,a5
	lw	a4,-260(a5)
	beq	a4,zero,.L314
	lw	a5,-264(a5)
	sw	a4,-56(s0)
	sw	a5,-60(s0)
	.align	1
.L314:
	li	a5,4096
	add	a5,s3,a5
	lw	a5,-276(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	sw	a5,-52(s0)
	li	a5,2
	bgtu	a4,a5,.L315
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+720)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,365
	addi	a3,a3,%lo(.LANCHOR0+720)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a3,-52(s0)
	lw	a2,-64(s0)
	lw	a1,-68(s0)
	lui	a0,%hi(.LC58)
	addi	a0,a0,%lo(.LC58)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L315:
	lw	a5,984(s3)
	lw	a0,988(s3)
	lw	a5,104(a5)
	addi	a1,s0,-68
	jalr	a5
	lw	ra,124(sp)
	lw	s0,120(sp)
	lw	s1,116(sp)
	lw	s2,112(sp)
	lw	s3,108(sp)
	lw	s4,104(sp)
	lw	s5,100(sp)
	lw	s6,96(sp)
	lw	s7,92(sp)
	addi	sp,sp,128
	jr	ra
	.align	1
.L305:
	lui	a1,%hi(.LC46)
	addi	a1,a1,%lo(.LC46)
	call	sprintf
	j	.L345
	.align	1
.L319:
	lui	a3,%hi(.LC33)
	addi	a3,a3,%lo(.LC33)
	j	.L310
	.align	1
.L311:
	sw	a5,-268(s5)
	j	.L312
	.size	jpegUpdateProcInfo, .-jpegUpdateProcInfo
	.section	.rodata.str1.4
	.align	2
.LC59:
	.string	"%s: %s <%s:%u>: \033[40;31mpRegConf->mBufInfo.nOutBufSize is overflow: %d, %d\033[0m\n"
	.align	2
.LC60:
	.string	"wbyuv: encoding_list[%p]->valid_list"
	.align	2
.LC61:
	.string	"Reg01C:%08x, CurPos:(%d,%d)"
	.align	2
.LC62:
	.string	"%s: %s <%s:%u>: The frame is complete, ready to output the bitstream.\n"
	.align	2
.LC63:
	.string	"%s: %s <%s:%u>: bFrameErrorFlag is 1, make next frame to ForceKeyFrame\n"
	.align	2
.LC64:
	.string	"pRegConf->bIsMainFrame = %d"
	.align	2
.LC65:
	.string	"thumb_sw_vbv_len:%u, stm_len:%u, thumb_hw_vbv_offset:%u, thumbnail_length:%d"
	.align	2
.LC66:
	.string	"%x,%x,%x,%x,"
	.align	2
.LC67:
	.string	"thumbnail_length: %d"
	.align	2
.LC68:
	.string	"out_buffer_offset = %d, thumbLen = %d"
	.align	2
.LC69:
	.string	"%s: %s <%s:%u>: \033[40;31mF%d exif_thumb_total_size is larger than 65536, it would cause syntax error!\033[0m\n"
	.align	2
.LC70:
	.string	"%s: %s <%s:%u>: \033[40;31mthe pEnc->pCbVencoder is null\033[0m\n"
	.align	2
.LC71:
	.string	"HW(%d) int:%lld, empty:%lld. SW(%d) par:%lld, empyt:%lld."
	.align	2
.LC72:
	.string	"here: should do someting"
	.text
	.align	1
	.type	jpegCallback_encodeDone, @function
jpegCallback_encodeDone:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	sw	s5,84(sp)
	sw	ra,108(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	addi	s0,sp,112
	lw	s4,0(a1)
	li	s2,4096
	mv	s1,a0
	add	a5,a0,s2
	lw	a0,-228(a5)
	lw	a6,724(s1)
	lw	a5,84(s4)
	lui	s5,%hi(CDC_GLOBAL_LOG_LEVEL)
	bleu	a5,a6,.L347
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a4,6
	li	s1,-1
	bgtu	a3,a4,.L346
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+740)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC59)
	lw	a1,24(a1)
	addi	a4,s2,366
	addi	a3,a3,%lo(.LANCHOR0+740)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC59)
	call	printk
	.align	1
.L346:
	lw	ra,108(sp)
	lw	s0,104(sp)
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
	mv	a0,s1
	lw	s1,100(sp)
	addi	sp,sp,112
	jr	ra
	.align	1
.L347:
	mv	s6,a1
	lw	a1,76(s4)
	mv	a2,a5
	call	__EncAdapterMemFlushCache
	lw	a2,84(s4)
	lw	a1,76(s4)
	lw	a0,720(s1)
	call	memcpy
	lw	a2,84(s4)
	lw	a0,76(s4)
	li	a1,0
	call	memset
	lw	a5,788(s1)
	beq	a5,zero,.L350
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,2
	bgtu	a4,a5,.L351
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+740)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,s2,377
	addi	a3,a3,%lo(.LANCHOR0+740)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a1,840(s1)
	lui	a0,%hi(.LC60)
	addi	a0,a0,%lo(.LC60)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L351:
	addi	a0,s1,784
	sw	a0,-68(s0)
	call	wbYuv_UpdateList
	lw	a5,876(s1)
	lw	a0,-68(s0)
	lw	a5,632(a5)
	beqc	a5,1,.L352
	lbu	a5,352(s1)
	beq	a5,zero,.L350
	.align	1
.L352:
	li	a1,0
	call	wbYuv_GetValidBuf
	.align	1
.L350:
	lw	a5,720(s1)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	lw	s2,488(a5)
	li	a4,2
	bfoz	s3,s2,23,16
	bgtu	a3,a4,.L354
	lw	s7,480(a5)
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+740)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,386
	addi	a3,a3,%lo(.LANCHOR0+740)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC61)
	addi	a0,a0,%lo(.LC61)
	mv	a3,s3
	srli	a2,s2,24
	mv	a1,s7
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L354:
	lw	a5,876(s1)
	lw	a3,8(s6)
	lw	a5,516(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	srli	a5,a5,4
	bltu	s3,a5,.L355
	srli	s2,s2,24
	beq	s2,zero,.L355
	bnec	a3,1,.L356
	li	a5,5
	bgtu	a4,a5,.L357
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+740)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC62)
	lw	a1,20(a5)
	addi	a4,a4,388
	addi	a3,a3,%lo(.LANCHOR0+740)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC62)
	call	printk
	.align	1
.L357:
	sw	zero,8(s6)
	.align	1
.L356:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,2
	bgtu	a4,a5,.L393
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+740)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,399
	addi	a3,a3,%lo(.LANCHOR0+740)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a1,48(s4)
	lui	a0,%hi(.LC64)
	addi	a0,a0,%lo(.LC64)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L393:
	lw	a5,48(s4)
	bnec	a5,1,.L359
	lw	a1,4(s6)
	mv	a0,s1
	call	jpegUpdateBitstreamData
	j	.L358
	.align	1
.L355:
	bnec	a3,1,.L356
	li	a5,5
	bgtu	a4,a5,.L358
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+740)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC63)
	lw	a1,20(a5)
	addi	a4,a4,395
	addi	a3,a3,%lo(.LANCHOR0+740)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC63)
	call	printk
	.align	1
.L358:
	li	a5,69632
	add	a5,s1,a5
	lw	a4,-1912(a5)
	bnec	a4,1,.L369
	sw	zero,-1912(a5)
	.align	1
.L369:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-428(a5)
	bnec	a4,1,.L370
	.align	1
.L372:
	li	a5,1
	sw	a5,776(s1)
	.align	1
.L371:
	lw	a5,768(s1)
	beq	a5,zero,.L373
	lw	a5,0(a5)
	lw	a0,772(s1)
	jalr	a5
	.align	1
.L374:
	li	a0,4096
	add	a0,s1,a0
	lw	a5,212(a0)
	lw	a4,208(a0)
	sw	a5,228(a0)
	addi	a5,a0,128
	sw	a4,224(a0)
	lw	a4,16(s6)
	lw	s7,20(s6)
	lw	s2,88(a5)
	lw	a1,92(a5)
	sw	a4,80(a5)
	sw	s7,84(a5)
	sw	s2,104(a5)
	sw	a1,108(a5)
	lw	a2,24(s6)
	lw	a3,28(s6)
	sw	a2,216(a0)
	sw	a3,220(a0)
	lw	s10,32(s6)
	lw	s9,36(s6)
	sw	s10,112(a5)
	sw	s9,116(a5)
	bgt	s7,a1,.L400
	bne	s7,a1,.L396
	bleu	a4,s2,.L396
	.align	1
.L400:
	bgt	a1,zero,.L401
	bne	a1,zero,.L396
	beq	s2,zero,.L396
	.align	1
.L401:
	sub	s2,a4,s2
	sgtu	a4,s2,a4
	sub	s7,s7,a1
	sub	s7,s7,a4
	.align	1
.L375:
	li	a5,4096
	add	a5,s1,a5
	addi	a3,a5,128
	addi	a5,a5,256
	lw	s3,16(a5)
	lw	s8,124(a3)
	lw	a5,20(a5)
	lw	a4,120(a3)
	bgt	s8,a5,.L402
	bne	s8,a5,.L398
	bleu	a4,s3,.L398
	.align	1
.L402:
	bgt	a5,zero,.L403
	bne	a5,zero,.L398
	beq	s3,zero,.L398
	.align	1
.L403:
	sub	s3,a4,s3
	sgtu	a4,s3,a4
	sub	s8,s8,a5
	sub	s8,s8,a4
	.align	1
.L378:
	li	a5,4096
	add	s11,s1,a5
	lw	a0,120(s11)
	lw	a1,124(s11)
	add	a0,s10,a0
	sltu	a4,a0,s10
	add	a1,s9,a1
	add	a1,a4,a1
	addi	a5,s11,256
	sw	a0,120(s11)
	sw	a1,124(s11)
	lw	a4,128(s11)
	lw	a7,24(a5)
	lw	a6,28(a5)
	lw	a5,132(s11)
	add	a4,a7,a4
	sltu	t1,a4,a7
	add	a5,a6,a5
	add	t1,t1,a5
	lw	a5,136(s11)
	lw	a3,140(s11)
	add	a2,a5,s2
	sltu	a5,a2,a5
	add	a3,a3,s7
	add	a5,a5,a3
	sw	a5,140(s11)
	lw	a5,144(s11)
	lw	a3,148(s11)
	sw	a2,136(s11)
	add	a2,a5,s3
	sltu	a5,a2,a5
	add	a3,a3,s8
	add	a5,a5,a3
	sw	a5,148(s11)
	addi	a5,s11,-512
	sw	a4,128(s11)
	sw	t1,132(s11)
	sw	a2,144(s11)
	lw	a2,92(a5)
	sw	a7,-84(s0)
	addi	a2,a2,1
	srai	a3,a2,31
	sw	a6,-80(s0)
	sw	a4,-76(s0)
	sw	t1,-72(s0)
	sw	a5,-68(s0)
	call	__divdi3
	lw	a5,-68(s0)
	sw	a0,304(s11)
	sw	a1,308(s11)
	lw	a2,96(a5)
	lw	a4,-76(s0)
	lw	t1,-72(s0)
	addi	a2,a2,1
	mv	a0,a4
	srai	a3,a2,31
	mv	a1,t1
	call	__divdi3
	lw	a5,164(s11)
	sw	a0,296(s11)
	sw	a1,300(s11)
	lw	a4,160(s11)
	lw	a6,-80(s0)
	lw	a7,-84(s0)
	bgt	s9,a5,.L382
	bne	s9,a5,.L381
	bleu	s10,a4,.L381
	.align	1
.L382:
	mv	a4,s10
	mv	a5,s9
	.align	1
.L381:
	sw	a5,164(s11)
	li	a5,4096
	add	a5,s1,a5
	sw	a4,160(s11)
	lw	a4,156(a5)
	lw	a3,152(a5)
	bgt	a6,a4,.L384
	bne	a6,a4,.L383
	bleu	a7,a3,.L383
	.align	1
.L384:
	mv	a3,a7
	mv	a4,a6
	.align	1
.L383:
	sw	a4,156(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	sw	a3,152(a5)
	li	a5,2
	bgtu	a4,a5,.L385
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	s4,4096
	lui	a3,%hi(.LANCHOR0+800)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,s4,-1810
	addi	a3,a3,%lo(.LANCHOR0+800)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	add	a1,s1,s4
	sw	s3,8(sp)
	sw	s8,12(sp)
	lw	a4,280(a1)
	lw	a5,284(a1)
	lui	a0,%hi(.LC71)
	sw	a4,0(sp)
	sw	a5,4(sp)
	lw	a6,-416(a1)
	lw	a2,240(a1)
	lw	a3,244(a1)
	lw	a1,-420(a1)
	addi	a0,a0,%lo(.LC71)
	mv	a4,s2
	mv	a5,s7
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L385:
	li	s4,4096
	add	s4,s1,s4
	lw	s8,-420(s4)
	lw	a5,304(s4)
	lw	s9,240(s4)
	lw	a0,136(s4)
	lw	a1,140(s4)
	mv	a2,s8
	srai	a3,s8,31
	sw	a5,340(s4)
	sw	s8,328(s4)
	sw	s9,332(s4)
	sw	s2,336(s4)
	call	__divdi3
	lw	a5,348(s4)
	sw	a0,344(s4)
	bltu	s9,a5,.L386
	sw	s9,348(s4)
	sw	s8,352(s4)
	.align	1
.L386:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,356(a5)
	bltu	s2,a4,.L387
	sw	s2,356(a5)
	sw	s8,360(a5)
	.align	1
.L387:
	li	s2,4096
	add	s2,s1,s2
	lw	s7,-416(s2)
	lw	a5,296(s2)
	lw	s8,280(s2)
	lw	a0,144(s2)
	lw	a1,148(s2)
	mv	a2,s7
	srai	a3,s7,31
	sw	a5,376(s2)
	sw	s7,364(s2)
	sw	s8,368(s2)
	sw	s3,372(s2)
	call	__divdi3
	lw	a5,384(s2)
	sw	a0,380(s2)
	bltu	s8,a5,.L388
	sw	s8,384(s2)
	sw	s7,388(s2)
	.align	1
.L388:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,392(a5)
	bltu	s3,a4,.L389
	sw	s3,392(a5)
	sw	s7,396(a5)
	.align	1
.L389:
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,-292(a5)
	beq	a5,zero,.L390
	mv	a0,s1
	call	jpegUpdateProcInfo
	.align	1
.L390:
	lw	a5,8(s6)
	bne	a5,zero,.L391
	lw	a5,12(s6)
	bne	a5,zero,.L391
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-420(a5)
	addi	a4,a4,1
	sw	a4,-420(a5)
	lw	a4,876(s1)
	lw	a5,596(a4)
	addi	a5,a5,1
	sw	a5,596(a4)
	.align	1
.L391:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,2
	li	s1,0
	bgtu	a4,a5,.L346
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+740)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,448
	addi	a3,a3,%lo(.LANCHOR0+740)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC72)
	addi	a0,a0,%lo(.LC72)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	j	.L346
	.align	1
.L359:
	li	s8,4096
	add	a5,s1,s8
	lw	a0,-1336(a5)
	lw	s2,732(s1)
	lw	s9,-228(a5)
	call	GetThumbNailOffset
	lw	s3,108(s2)
	mv	s7,a0
	lw	s2,416(s1)
	lw	a0,420(s1)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	srli	s3,s3,3
	sub	s2,s2,a0
	li	a5,2
	add	s2,s2,s3
	bgtu	a4,a5,.L360
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+764)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,s8,282
	addi	a3,a3,%lo(.LANCHOR0+764)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a3,420(s1)
	lw	a1,416(s1)
	lui	a0,%hi(.LC65)
	addi	a0,a0,%lo(.LC65)
	mv	a4,s2
	mv	a2,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L360:
	li	a5,4096
	add	a5,s1,a5
	lw	a1,1104(s1)
	lw	a2,-432(a5)
	add	s8,s7,s2
	add	a1,a1,s7
	bgeu	s8,a2,.L361
	mv	a2,s2
	.align	1
.L426:
	mv	a0,s9
	call	__EncAdapterMemFlushCache
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,2
	bgtu	a4,a5,.L363
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+764)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,297
	addi	a3,a3,%lo(.LANCHOR0+764)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a5,1104(s1)
	lui	a0,%hi(.LC66)
	lbu	a4,3(a5)
	lbu	a3,2(a5)
	lbu	a2,1(a5)
	lbu	a1,0(a5)
	addi	a0,a0,%lo(.LC66)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L363:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,2
	lw	s3,1104(s1)
	bgtu	a4,a5,.L364
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+764)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,302
	addi	a3,a3,%lo(.LANCHOR0+764)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC67)
	addi	a0,a0,%lo(.LC67)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L364:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-496(a5)
	beq	a4,zero,.L365
	add	a4,s3,s8
	li	a3,-1
	sb	a3,0(a4)
	li	a3,-39
	addi	s2,s2,2
	sb	a3,1(a4)
	lw	a0,-1336(a5)
	mv	a1,s2
	call	SetThumbNailSize
	.align	1
.L365:
	li	s3,4096
	add	s2,s7,s2
	addi	s3,s3,-1
	add	s3,s2,s3
	li	a5,-4096
	and	s3,s3,a5
	sw	s2,1120(s1)
	beq	s2,s3,.L366
	lw	a0,1104(s1)
	sub	a2,s3,s2
	li	a1,0
	add	a0,a0,s2
	call	memset
	sw	s3,1120(s1)
	.align	1
.L366:
	lw	a5,1104(s1)
	li	a4,4096
	add	s2,s1,a4
	add	a5,a5,s7
	sw	a5,100(s2)
	lw	a5,1120(s1)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	sub	a5,a5,s7
	sw	a5,104(s2)
	li	a5,2
	bgtu	a3,a5,.L367
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+764)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,328
	addi	a3,a3,%lo(.LANCHOR0+764)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a2,104(s2)
	lui	a0,%hi(.LC68)
	addi	a0,a0,%lo(.LC68)
	mv	a1,s7
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L367:
	li	a5,65536
	bleu	s3,a5,.L368
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,6
	bgtu	a4,a5,.L368
	li	a4,4096
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	add	a5,s1,a4
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+764)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC69)
	lw	a5,-420(a5)
	lw	a1,24(a1)
	addi	a4,a4,331
	addi	a3,a3,%lo(.LANCHOR0+764)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC69)
	call	printk
	.align	1
.L368:
	li	s2,4096
	add	s2,s1,s2
	lw	a0,-1336(s2)
	addi	a1,s3,-2
	call	SetAPP1Size
	lw	a0,-1336(s2)
	call	UnInitExif
	mv	a0,s1
	sw	zero,-1336(s2)
	call	copyExifDataToVbv.isra.0
	j	.L358
	.align	1
.L361:
	sub	s3,s2,a2
	mv	a0,s9
	sub	a2,a2,s7
	call	__EncAdapterMemFlushCache
	add	s3,s3,s7
	lw	a1,1104(s1)
	mv	a2,s3
	j	.L426
	.align	1
.L370:
	lw	a5,-496(a5)
	beq	a5,zero,.L372
	lw	a5,48(s4)
	beq	a5,zero,.L372
	sw	zero,776(s1)
	j	.L371
	.align	1
.L373:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,6
	bgtu	a4,a5,.L374
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+740)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC70)
	addi	a4,a4,431
	addi	a3,a3,%lo(.LANCHOR0+740)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC70)
	call	printk
	j	.L374
	.align	1
.L396:
	li	s2,0
	li	s7,0
	j	.L375
	.align	1
.L398:
	li	s3,0
	li	s8,0
	j	.L378
	.size	jpegCallback_encodeDone, .-jpegCallback_encodeDone
	.align	1
	.type	CdcVeGetGroupRegAddr.isra.0, @function
CdcVeGetGroupRegAddr.isra.0:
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
	.size	CdcVeGetGroupRegAddr.isra.0, .-CdcVeGetGroupRegAddr.isra.0
	.align	1
	.globl	JpegReturnHwStaticBuf
	.type	JpegReturnHwStaticBuf, @function
JpegReturnHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	JpegReturnHwStaticBuf, .-JpegReturnHwStaticBuf
	.globl	__nesf2
	.globl	__floatsisf
	.section	.srodata.cst4
	.align	2
.LC73:
	.word	1028443341
	.text
	.align	1
	.globl	jpegInitRC
	.type	jpegInitRC, @function
jpegInitRC:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	li	a5,4096
	add	a5,a0,a5
	lw	s2,-364(a5)
	mv	s1,a0
	bne	s2,zero,.L432
	li	s2,10
	.align	1
.L432:
	li	a5,4096
	add	a5,s1,a5
	lw	s3,-360(a5)
	sw	s2,-364(a5)
	bne	s3,zero,.L433
	li	s3,100
	.align	1
.L433:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-384(a5)
	sw	s3,-360(a5)
	bne	a4,zero,.L434
	li	a4,85
	.align	1
.L434:
	li	a5,4096
	add	a5,s1,a5
	lw	s4,-388(a5)
	mv	a1,zero
	mv	a0,s4
	sw	a4,-384(a5)
	call	__nesf2
	bne	a0,zero,.L435
	lui	a5,%hi(.LC73)
	lw	s4,%lo(.LC73)(a5)
	.align	1
.L435:
	li	a5,4096
	add	a5,s1,a5
	sw	s4,-388(a5)
	li	a5,85
	bge	s2,a5,.L437
	li	s2,85
	.align	1
.L437:
	ble	s2,s3,.L438
	mv	s2,s3
	.align	1
.L438:
	li	a5,4096
	sw	s2,1144(s1)
	add	s1,s1,a5
	sw	s2,-340(s1)
	sw	zero,-336(s1)
	lw	s2,-332(s1)
	addi	s3,s1,-384
	addi	s1,s1,-512
	lw	a0,104(s1)
	div	a0,a0,s2
	sw	a0,28(s3)
	call	__floatsisf
	mv	a1,s4
	call	__mulsf3
	call	__fixsfsi
	sw	a0,40(s3)
	lw	a5,116(s1)
	div	a5,a5,s2
	sw	a5,32(s3)
	lw	a5,120(s1)
	div	a5,a5,s2
	sw	a5,36(s3)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.size	jpegInitRC, .-jpegInitRC
	.section	.rodata.str1.4
	.align	2
.LC74:
	.string	"%s: %s <%s:%u>: inputW&H = %d, %d, dstW&H = %d, %d\n"
	.align	2
.LC75:
	.string	"%s: %s <%s:%u>: IcVersion:0x%x\n"
	.align	2
.LC76:
	.string	"%s: %s <%s:%u>: \033[40;31mjpegContext->pBSMamager == NULL\033[0m\n"
	.align	2
.LC77:
	.string	"%s: %s <%s:%u>: \033[40;31mjpegCtx->isp is NULL\033[0m\n"
	.align	2
.LC78:
	.string	"%s: %s <%s:%u>: share buf num = %d\n"
	.align	2
.LC79:
	.string	"%s: %s <%s:%u>: \033[40;31mvcsCreate failed\033[0m\n"
	.align	2
.LC80:
	.string	"init jpegCtx->nDstHeight = %d"
	.align	2
.LC81:
	.string	"%s: %s <%s:%u>: \033[40;31mjpegCtx->pOverlayHeaderVir == NULL, close overlay function\033[0m\n"
	.align	2
.LC82:
	.string	"%s: %s <%s:%u>: InvertFlagBufSize size:%d\n"
	.align	2
.LC83:
	.string	"%s: %s <%s:%u>: ChmoraGray size:%d\n"
	.align	2
.LC84:
	.string	"%s: %s <%s:%u>: \033[40;31mmalloc pBufVirAddr_OutputFrameReg fail\n\033[0m\n"
	.text
	.align	1
	.globl	JpegInit
	.type	JpegInit, @function
JpegInit:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s1,148(sp)
	sw	s9,116(sp)
	sw	ra,156(sp)
	sw	s2,144(sp)
	sw	s3,140(sp)
	sw	s4,136(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	sw	s7,124(sp)
	sw	s8,120(sp)
	sw	s10,112(sp)
	sw	s11,108(sp)
	addi	a6,a0,948
	addi	s0,sp,160
	li	a5,4096
	add	a5,a0,a5
	mv	s1,a0
	li	a2,112
	mv	a0,a6
	lw	s5,-228(a5)
	lw	s6,-224(a5)
	lw	s8,-220(a5)
	mv	s9,a1
	call	memcpy
	lw	a4,972(s1)
	li	a3,11
	lw	a5,976(s1)
	mv	a6,a0
	bgtu	a4,a3,.L445
	li	a3,3
	bgtu	a4,a3,.L446
	.align	1
.L483:
	li	a5,1
	j	.L447
	.align	1
.L445:
	addi	a4,a4,-12
	li	a3,3
	bgtu	a4,a3,.L483
	beqc	a5,1,.L447
	beqc	a5,3,.L447
	li	a5,2
	j	.L447
	.align	1
.L446:
	bnec	a5,1,.L484
	.align	1
.L447:
	sw	a5,976(s1)
	lw	a5,460(s1)
	beqc	a5,90,.L449
	li	a4,270
	bne	a5,a4,.L450
	.align	1
.L449:
	addi	a5,s1,896
	lw	a4,64(a5)
	lw	a3,68(a5)
	sw	a4,68(a5)
	sw	a3,64(a5)
	.align	1
.L450:
	li	s2,4096
	add	a5,s1,s2
	lw	a2,-332(a5)
	li	a5,1000
	div	a2,a2,a5
	lw	a3,880(s1)
	li	a1,2
	mv	a0,a6
	call	check_soc_ability
	mv	s4,a0
	bne	a0,zero,.L486
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L452
	addi	a5,s1,896
	lw	a4,68(a5)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a4,0(sp)
	lui	a3,%hi(.LANCHOR0+812)
	lw	a7,64(a5)
	lw	a6,60(a5)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC74)
	lw	a5,56(a5)
	lw	a1,12(a1)
	addi	a4,s2,-1645
	addi	a3,a3,%lo(.LANCHOR0+812)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC74)
	call	printk
	.align	1
.L452:
	lw	a5,84(s9)
	beq	a5,zero,.L453
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L454
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+812)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC75)
	lw	a5,880(s1)
	lw	a1,12(a1)
	addi	a4,a4,-1639
	addi	a3,a3,%lo(.LANCHOR0+812)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC75)
	call	printk
	.align	1
.L454:
	li	a4,135168
	lw	a5,880(s1)
	addi	a4,a4,784
	beq	a5,a4,.L455
	li	a4,14815232
	addi	a4,a4,802
	beq	a5,a4,.L455
	li	a4,-143360
	addi	a4,a4,-528
	add	a5,a5,a4
	li	a4,1
	bgtu	a5,a4,.L456
	.align	1
.L455:
	li	a5,1
	sw	a5,516(s1)
	sw	a5,652(s1)
	lw	a5,140(s6)
	li	a1,3
	.align	1
.L496:
	mv	a0,s8
	jalr	a5
	.align	1
.L456:
	lw	a5,984(s1)
	lw	a1,988(s1)
	lw	a0,44(a5)
	li	a2,0
	call	CdcVeGetGroupRegAddr.isra.0
	sw	a0,912(s1)
	lw	a5,36(s9)
	lw	a1,40(s9)
	lw	a0,44(a5)
	li	a2,9
	call	CdcVeGetGroupRegAddr.isra.0
	sw	a0,916(s1)
	lw	a5,36(s9)
	lw	a1,40(s9)
	lw	a0,44(a5)
	li	a2,10
	call	CdcVeGetGroupRegAddr.isra.0
	sw	a0,920(s1)
	lw	a5,36(s9)
	lw	a1,40(s9)
	lw	a0,44(a5)
	li	a2,13
	call	CdcVeGetGroupRegAddr.isra.0
	lw	a3,980(s1)
	li	a2,4096
	sw	a0,924(s1)
	add	a2,s1,a2
	sw	a3,-228(a2)
	lw	a4,984(s1)
	lw	a5,988(s1)
	lbu	a0,996(s1)
	lw	a1,1068(s1)
	bnec	a1,1,.L457
	lw	a6,1072(s1)
	sw	a6,-436(a2)
	.align	1
.L457:
	li	s2,4096
	add	a2,s1,s2
	lw	a2,-436(a2)
	call	BitStreamCreate
	sw	a0,908(s1)
	bne	a0,zero,.L458
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L460
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+812)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC76)
	lw	a1,24(a5)
	addi	a4,s2,-1600
	addi	a3,a3,%lo(.LANCHOR0+812)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC76)
	.align	1
.L497:
	call	printk
	.align	1
.L460:
	li	a5,4096
	add	s1,s1,a5
	li	s4,6
	li	a5,-1
	sw	a5,84(s1)
	.align	1
.L444:
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	lw	s5,132(sp)
	lw	s6,128(sp)
	lw	s7,124(sp)
	lw	s8,120(sp)
	lw	s9,116(sp)
	lw	s10,112(sp)
	lw	s11,108(sp)
	mv	a0,s4
	lw	s4,136(sp)
	addi	sp,sp,160
	jr	ra
	.align	1
.L484:
	li	a5,3
	j	.L447
	.align	1
.L453:
	sw	zero,516(s1)
	li	a1,1
	lw	a5,140(s6)
	j	.L496
	.align	1
.L458:
	lw	a5,1068(s1)
	bnec	a5,1,.L461
	addi	a4,s1,1024
	lw	a5,52(a4)
	addi	a3,s1,896
	sw	a5,16(a0)
	lw	a2,56(a4)
	lw	a5,12(a3)
	sw	a2,24(a5)
	lw	a5,48(a4)
	lw	a2,12(a3)
	sw	a5,28(a2)
	lw	a4,56(a4)
	lw	a3,12(a3)
	addi	a5,a5,-1
	add	a5,a4,a5
	sw	a5,20(a3)
	.align	1
.L461:
	lw	a0,908(s1)
	li	s11,4096
	call	BitStreamBaseAddress
	sw	a0,940(s1)
	lw	a0,908(s1)
	addi	s10,s1,768
	call	BitStreamBasePhyAddress
	sw	a0,928(s1)
	lw	a0,908(s1)
	addi	s7,s1,500
	call	BitStreamEndPhyAddress
	sw	a0,932(s1)
	lw	a0,908(s1)
	addi	s2,s1,896
	call	BitStreamBufferSize
	lw	a5,44(s2)
	sw	a0,40(s2)
	add	a5,a5,a0
	sw	a5,48(s2)
	add	a5,s1,s11
	lw	a4,408(a5)
	sw	a5,-132(s0)
	add	a4,a4,a0
	sw	a4,408(a5)
	call	IspCreate
	sw	a0,108(s10)
	sw	s7,0(a0)
	lw	a1,20(s2)
	lw	a0,108(s10)
	call	SetIspBaseAddress
	lw	a3,108(s10)
	lw	a5,-132(s0)
	bne	a3,zero,.L462
	lw	a0,908(s1)
	li	s4,6
	call	BitStreamDestroy
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a5,s4,.L444
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+812)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC77)
	addi	a4,s11,-1573
	addi	a3,a3,%lo(.LANCHOR0+812)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC77)
	call	printk
	j	.L444
	.align	1
.L462:
	lw	a4,412(a5)
	addi	a4,a4,644
	sw	a4,412(a5)
	lw	a5,76(s2)
	sw	a5,520(a3)
	lw	a5,108(s10)
	lw	a4,56(s2)
	sw	a4,504(a5)
	lw	a5,108(s10)
	lw	a4,60(s2)
	sw	a4,508(a5)
	lw	a5,108(s10)
	lw	a4,64(s2)
	sw	a4,512(a5)
	lw	a5,108(s10)
	lw	a4,68(s2)
	sw	a4,516(a5)
	lw	a5,108(s10)
	lw	a4,88(s2)
	sw	a4,492(a5)
	lw	a5,108(s10)
	lw	a4,92(s2)
	sw	a4,496(a5)
	lw	a5,108(s10)
	lw	a4,84(s2)
	sw	a4,500(a5)
	lw	a5,108(s10)
	lw	a4,108(s2)
	sw	a4,524(a5)
	lw	a5,108(s10)
	lw	a4,1052(s1)
	sw	a4,636(a5)
	lw	a5,112(s2)
	li	a4,1
	addi	a5,a5,-1
	bleu	a5,a4,.L463
	sw	a4,1008(s1)
	.align	1
.L463:
	lw	a5,876(s1)
	lw	a4,1008(s1)
	sw	a4,532(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L464
	lw	a5,876(s1)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+812)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC78)
	lw	a5,532(a5)
	lw	a1,12(a1)
	addi	a4,a4,-1553
	addi	a3,a3,%lo(.LANCHOR0+812)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC78)
	call	printk
	.align	1
.L464:
	lw	a5,516(s1)
	bnec	a5,1,.L465
	sw	a5,-112(s0)
	lw	a5,64(s9)
	li	s2,4096
	sw	a5,-108(s0)
	lw	a5,68(s9)
	lw	a3,56(s9)
	sw	a5,-104(s0)
	lw	a5,72(s9)
	lw	a4,876(s1)
	sw	a5,-100(s0)
	lw	a5,108(s9)
	sw	a3,-120(s0)
	sw	a5,-88(s0)
	addi	a5,s2,-1912
	add	a5,s1,a5
	sw	a5,-76(s0)
	addi	a5,s2,412
	add	a5,s1,a5
	lw	a3,88(s9)
	sw	a5,-72(s0)
	addi	a5,s2,408
	add	a5,s1,a5
	addi	a0,s0,-120
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-84(s0)
	sw	a3,-116(s0)
	sw	a4,-80(s0)
	sw	a5,-68(s0)
	call	vcsCreate
	sw	a0,532(s1)
	bne	a0,zero,.L466
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L466
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+812)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC79)
	lw	a1,24(a5)
	addi	a4,s2,-1534
	addi	a3,a3,%lo(.LANCHOR0+812)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC79)
	call	printk
	.align	1
.L466:
	lw	a0,532(s1)
	call	vcsInit
	lui	a4,%hi(jpegCallback_encodeDone)
	addi	a5,s1,640
	addi	a4,a4,%lo(jpegCallback_encodeDone)
	sw	a4,120(a5)
	lui	a4,%hi(jpegCallback_updateEncodeParamImmediately)
	addi	a4,a4,%lo(jpegCallback_updateEncodeParamImmediately)
	sw	a4,116(a5)
	lui	a4,%hi(jpegCallback_checkBitstreamBufIsFull)
	addi	a4,a4,%lo(jpegCallback_checkBitstreamBufIsFull)
	sw	a4,112(a5)
	lui	a4,%hi(jpegCallback_checkOnlineTakePictureIsUse)
	addi	a4,a4,%lo(jpegCallback_checkOnlineTakePictureIsUse)
	sw	a4,124(a5)
	lw	a0,532(s1)
	mv	a2,s1
	addi	a1,s1,752
	call	vcsSetCallbackSubEnc
	.align	1
.L465:
	li	a5,4096
	lw	a3,880(s1)
	addi	a4,a5,1799
	bleu	a3,a4,.L467
	add	a5,s1,a5
	li	a4,1
	sw	a4,-316(a5)
	sw	a4,-1764(a5)
	addi	a5,s1,896
	lw	a4,32(a5)
	srli	a4,a4,8
	sw	a4,32(a5)
	lw	a4,36(a5)
	srli	a4,a4,8
	sw	a4,36(a5)
	.align	1
.L467:
	lw	a5,876(s1)
	lw	a4,1004(s1)
	mv	a0,s1
	sw	a4,524(a5)
	call	jpegInitSize
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-428(a5)
	bnec	a4,1,.L468
	lw	a5,-412(a5)
	bnec	a5,1,.L468
	mv	a0,s1
	call	jpegInitRC
	.align	1
.L468:
	li	a4,4096
	add	a5,s1,a4
	lbu	a3,-1760(a5)
	bnec	a3,1,.L470
	lw	a5,-212(a5)
	bne	a5,zero,.L470
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a3,a5,.L472
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+812)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-1504
	addi	a3,a3,%lo(.LANCHOR0+812)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a1,964(s1)
	lui	a0,%hi(.LC80)
	addi	a0,a0,%lo(.LC80)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L472:
	lw	a1,964(s1)
	li	s9,4096
	addi	a1,a1,15
	srli	a1,a1,4
	slli	a1,a1,5
	add	s2,s1,s9
	mv	a3,s8
	mv	a2,s6
	mv	a0,s5
	sw	a1,-204(s2)
	call	__EncAdapterMemPalloc
	sw	a0,-212(s2)
	mv	a1,a0
	bne	a0,zero,.L473
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L474
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+812)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC81)
	lw	a1,24(a5)
	addi	a4,s9,-1498
	addi	a3,a3,%lo(.LANCHOR0+812)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC81)
	call	printk
	.align	1
.L474:
	li	a5,4096
	add	a5,s1,a5
	sb	zero,-1760(a5)
	.align	1
.L475:
	li	a4,4096
	add	a3,s1,a4
	lw	a2,408(a3)
	lw	a5,-204(a3)
	add	a2,a2,a5
	sw	a2,408(a3)
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a3,3
	bgtu	a2,a3,.L470
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+812)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC82)
	lw	a1,12(a1)
	addi	a4,a4,-1486
	addi	a3,a3,%lo(.LANCHOR0+812)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC82)
	call	printk
	.align	1
.L470:
	lbu	a5,896(s1)
	beq	a5,zero,.L477
	lw	s2,952(s1)
	lw	a5,956(s1)
	addi	s2,s2,31
	addi	a5,a5,127
	andi	a5,a5,-128
	andi	s2,s2,-32
	lw	a4,972(s1)
	mul	s2,s2,a5
	li	a5,3
	bgtu	a4,a5,.L478
	srli	s2,s2,1
	.align	1
.L478:
	mv	a3,s8
	mv	a2,s6
	mv	a1,s2
	mv	a0,s5
	call	__EncAdapterMemPalloc
	mv	a2,s2
	li	a1,128
	sw	a0,900(s1)
	call	memset
	lw	a1,900(s1)
	mv	a2,s2
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a1,900(s1)
	mv	a0,s5
	call	__EncAdapterMemGetPhysicAddress
	li	a4,4096
	add	a3,s1,a4
	sw	a0,904(s1)
	lw	a5,408(a3)
	add	a5,a5,s2
	sw	a5,408(a3)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a3,a5,.L477
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+812)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC83)
	lw	a1,12(a1)
	mv	a5,s2
	addi	a4,a4,-1468
	addi	a3,a3,%lo(.LANCHOR0+812)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC83)
	call	printk
	.align	1
.L477:
	lbu	a5,993(s1)
	li	s8,4096
	add	s6,s1,s8
	sw	zero,788(s1)
	sb	a5,-1680(s6)
	lbu	a5,994(s1)
	sb	a5,-1679(s6)
	lbu	a5,995(s1)
	sb	a5,-1678(s6)
	lw	a5,516(s1)
	bnec	a5,1,.L444
	li	a5,512
	sw	a5,524(s1)
	addi	a5,s1,896
	lw	a4,20(a5)
	mv	a0,s7
	sw	a4,668(s1)
	lw	a4,24(a5)
	addi	s2,s1,640
	sw	a4,32(s2)
	lw	a4,28(a5)
	sw	a4,36(s2)
	lw	a3,92(a5)
	lw	a2,88(a5)
	lw	a1,-228(s6)
	call	vcuUtil_CreateRegBuf
	addi	a3,s6,384
	lw	a4,48(s2)
	lw	a5,28(a3)
	add	a5,a5,a4
	lw	a4,64(s2)
	add	a5,a5,a4
	sw	a5,28(a3)
	lw	a4,24(a3)
	lw	a5,592(s1)
	lea.h	a5,a4,a5
	sw	a5,24(a3)
	li	a5,1152
	sw	a5,84(s2)
	lw	a5,80(s2)
	bne	a5,zero,.L480
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,44(a5)
	addi	a1,s8,-576
	call	kmem_cache_alloc
	mv	s5,a0
	bne	a0,zero,.L481
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L460
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+812)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC84)
	lw	a1,24(a5)
	addi	a4,s8,-1423
	addi	a3,a3,%lo(.LANCHOR0+812)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC84)
	j	.L497
	.align	1
.L473:
	lw	a2,-204(s2)
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a1,-212(s2)
	mv	a0,s5
	call	__EncAdapterMemGetPhysicAddress
	srli	a0,a0,8
	sw	a0,-208(s2)
	sw	a0,-1692(s2)
	j	.L475
	.align	1
.L481:
	lw	s3,84(s2)
	li	a1,0
	mv	a2,s3
	call	memset
	addi	a5,s5,256
	sw	a5,92(s2)
	addi	a5,s5,512
	sw	a5,96(s2)
	addi	a5,s5,592
	sw	s5,80(s2)
	sw	s5,88(s2)
	sw	a5,100(s2)
	addi	a5,s5,848
	addi	s5,s5,896
	sw	a5,104(s2)
	sw	s5,108(s2)
	lw	a5,412(s6)
	add	a5,a5,s3
	sw	a5,412(s6)
	.align	1
.L480:
	addi	a5,s1,512
	lw	a1,80(a5)
	lw	a0,20(a5)
	lw	a2,724(s1)
	call	vcsSetFrameRegBufSize
	li	a5,1
	sw	a5,776(s1)
	j	.L444
	.align	1
.L486:
	li	s4,-1
	j	.L444
	.size	JpegInit, .-JpegInit
	.globl	__gtsf2
	.globl	__ltsf2
	.section	.rodata.str1.4
	.align	2
.LC86:
	.string	"%s: %s <%s:%u>: \033[40;31mbitrate is error! bitrate=%d, bitrate_max=%d, bitrate_min=%d\n\033[0m\n"
	.align	2
.LC87:
	.string	"last frame size %dbits, quality:%d\n"
	.section	.srodata.cst4
	.align	2
.LC85:
	.word	1065353216
	.text
	.align	1
	.globl	jpegUpdateRC
	.type	jpegUpdateRC, @function
jpegUpdateRC:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	addi	s0,sp,48
	li	a5,4096
	add	a5,a0,a5
	lw	s7,-336(a5)
	mv	s1,a0
	lui	s5,%hi(CDC_GLOBAL_LOG_LEVEL)
	beq	s7,zero,.L499
	lw	s3,-340(a5)
	lw	a3,-384(a5)
	li	s2,2
	ble	s3,a3,.L500
	li	s2,1
	.align	1
.L500:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-376(a5)
	ble	a4,zero,.L501
	lw	a5,-380(a5)
	bgt	a4,a5,.L501
	li	a2,99
	bgt	a5,a2,.L501
	mv	s2,a5
	ble	s3,a3,.L501
	mv	s2,a4
	.align	1
.L501:
	li	s4,4096
	add	s4,s1,s4
	lw	a6,-396(s4)
	lw	a7,-392(s4)
	lw	a5,-408(s4)
	bne	a6,a7,.L502
	bne	a6,a5,.L502
	lw	s8,-388(s4)
	mv	a1,zero
	mv	a0,s8
	lw	s6,-356(s4)
	call	__gtsf2
	ble	a0,zero,.L503
	lui	a5,%hi(.LC85)
	mv	a0,s8
	lw	a1,%lo(.LC85)(a5)
	call	__ltsf2
	bge	a0,zero,.L503
	mv	a0,s6
	call	__floatsisf
	mv	a1,s8
	call	__mulsf3
	call	__fixsfsi
	sw	a0,-344(s4)
	.align	1
.L503:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-344(a5)
	sub	s6,s6,s7
	ble	s6,a4,.L506
	.align	1
.L531:
	lw	a4,-400(a5)
	lw	a3,-368(a5)
	addi	a4,a4,1
	sw	zero,-404(a5)
	sw	a4,-400(a5)
	ble	a4,a3,.L508
	add	s2,s3,s2
	sw	s2,1144(s1)
	j	.L525
	.align	1
.L506:
	neg	a4,a4
	bge	s6,a4,.L509
	.align	1
.L529:
	lw	a4,-404(a5)
	lw	a3,-372(a5)
	addi	a4,a4,1
	sw	zero,-400(a5)
	sw	a4,-404(a5)
	ble	a4,a3,.L508
	sub	s2,s3,s2
	sw	s2,1144(s1)
	sw	zero,-404(a5)
	j	.L508
	.align	1
.L502:
	ble	a6,a5,.L511
	bge	a7,a5,.L511
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-352(a5)
	bgt	s7,a4,.L529
	lw	a4,-348(a5)
	blt	s7,a4,.L531
	.align	1
.L509:
	sw	s3,1144(s1)
	sw	zero,-404(a5)
	.align	1
.L525:
	sw	zero,-400(a5)
	.align	1
.L508:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-364(a5)
	lw	a5,1144(s1)
	bge	a5,a4,.L514
	mv	a5,a4
	.align	1
.L514:
	li	a4,4096
	add	a4,s1,a4
	lw	a4,-360(a4)
	ble	a5,a4,.L515
	mv	a5,a4
	.align	1
.L515:
	sw	a5,1144(s1)
	.align	1
.L499:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,2
	bgtu	a4,a5,.L516
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+824)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,212
	addi	a3,a3,%lo(.LANCHOR0+824)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	li	a5,4096
	add	a5,s1,a5
	lw	a2,1144(s1)
	lw	a1,-336(a5)
	lui	a0,%hi(.LC87)
	addi	a0,a0,%lo(.LC87)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L516:
	lw	a4,1144(s1)
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-340(a5)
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
	.align	1
.L511:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a4,6
	bgtu	a3,a4,.L508
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+824)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC86)
	li	a4,204
	addi	a3,a3,%lo(.LANCHOR0+824)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC86)
	call	printk
	j	.L508
	.size	jpegUpdateRC, .-jpegUpdateRC
	.section	.rodata.str1.4
	.align	2
.LC88:
	.string	"%s: %s <%s:%u>: \033[40;31mpalloc failed for thumbWBbufferVir_y\033[0m\n"
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: \033[40;31mpalloc failed for thumbWBbufferVir_c\033[0m\n"
	.align	2
.LC90:
	.string	"%s: %s <%s:%u>: \033[40;31mpalloc failed for thumbBaseAddVir\033[0m\n"
	.align	2
.LC91:
	.string	"%s: %s <%s:%u>: thumb WBbuf_size:%d, thumb vbv_size:%d\n"
	.text
	.align	1
	.globl	JpegEncAllocThumbBuffer
	.type	JpegEncAllocThumbBuffer, @function
JpegEncAllocThumbBuffer:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s4,24(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	addi	s0,sp,48
	li	a4,4096
	add	a4,a0,a4
	lw	s7,-496(a4)
	lw	s2,-228(a4)
	lw	s3,984(a0)
	lw	s5,988(a0)
	mv	s1,a0
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	beq	s7,zero,.L557
	lw	a2,-484(a4)
	lw	a5,960(a0)
	lw	a3,964(a0)
	bnec	a2,1,.L534
	addi	a5,a5,7
	srli	a5,a5,3
	addi	a5,a5,31
	andi	a5,a5,-32
	srli	a3,a3,3
	sw	a5,-452(a4)
	.align	1
.L576:
	addi	a5,a3,31
	andi	a5,a5,-32
	sw	a5,-448(a4)
	li	a5,4096
	add	a5,s1,a5
	sw	a3,-444(a4)
	lw	s8,-452(a5)
	lw	a5,-448(a5)
	mul	s8,s8,a5
	li	a5,16384
	add	s8,s8,a5
	mv	s7,s8
	lw	a5,976(s1)
	mv	s6,s8
	beqc	a5,3,.L538
	srai	s6,s8,1
	bnec	a5,2,.L538
	slli	s6,s8,1
	.align	1
.L538:
	lw	a5,1128(s1)
	bne	a5,zero,.L540
	mv	a3,s5
	mv	a2,s3
	mv	a1,s8
	mv	a0,s2
	call	__EncAdapterMemPalloc
	sw	a0,1128(s1)
	.align	1
.L540:
	lw	a1,1128(s1)
	bne	a1,zero,.L541
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L543
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+840)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC88)
	lw	a1,24(a5)
	li	a4,497
	addi	a3,a3,%lo(.LANCHOR0+840)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC88)
	.align	1
.L577:
	call	printk
	.align	1
.L543:
	li	a5,4096
	add	s1,s1,a5
	li	s2,-1
	li	a5,-1
	sw	a5,84(s1)
	.align	1
.L532:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	mv	a0,s2
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L534:
	bnec	a2,2,.L536
	srli	a5,a5,1
	addi	a5,a5,31
	andi	a5,a5,-32
	srli	a3,a3,1
	sw	a5,-452(a4)
	j	.L576
	.align	1
.L536:
	bnec	a2,3,.L537
	addi	a5,a5,3
	srli	a5,a5,2
	addi	a5,a5,31
	andi	a5,a5,-32
	srli	a3,a3,2
	sw	a5,-452(a4)
	j	.L576
	.align	1
.L537:
	addi	a5,a5,31
	andi	a5,a5,-32
	sw	a5,-452(a4)
	j	.L576
	.align	1
.L541:
	mv	a0,s2
	call	__EncAdapterMemGetPhysicAddress
	li	a5,4096
	add	a5,s1,a5
	sw	a0,1136(s1)
	lw	a4,408(a5)
	add	s8,a4,s8
	sw	s8,408(a5)
	lw	a5,1132(s1)
	bne	a5,zero,.L545
	mv	a3,s5
	mv	a2,s3
	mv	a1,s6
	mv	a0,s2
	call	__EncAdapterMemPalloc
	sw	a0,1132(s1)
	.align	1
.L545:
	lw	a1,1132(s1)
	bne	a1,zero,.L546
	lw	a1,1128(s1)
	mv	a3,s5
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	sw	zero,1128(s1)
	bgtu	a4,a5,.L543
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+840)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC89)
	lw	a1,24(a5)
	li	a4,513
	addi	a3,a3,%lo(.LANCHOR0+840)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC89)
	j	.L577
	.align	1
.L546:
	mv	a0,s2
	call	__EncAdapterMemGetPhysicAddress
	li	a5,4096
	add	a5,s1,a5
	sw	a0,1140(s1)
	lw	a4,408(a5)
	add	a4,a4,s6
	sw	a4,408(a5)
	.align	1
.L533:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1172(a4)
	lw	a5,-1176(a4)
	mul	a5,a5,a3
	li	a3,3
	mul	a5,a5,a3
	li	a3,65536
	srli	a5,a5,2
	add	a5,a5,a3
	sw	a5,-432(a4)
	lw	a3,976(s1)
	bnec	a3,3,.L548
	slli	a5,a5,2
	divu	a5,a5,a3
	.align	1
.L578:
	sw	a5,-432(a4)
	.align	1
.L549:
	li	a5,4096
	add	a5,s1,a5
	lw	a1,-432(a5)
	addi	a1,a1,1023
	andi	a1,a1,-1024
	sw	a1,-432(a5)
	lw	a5,1104(s1)
	bne	a5,zero,.L550
	mv	a3,s5
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPalloc
	sw	a0,1104(s1)
	.align	1
.L550:
	lw	a1,1104(s1)
	bne	a1,zero,.L551
	lw	a1,1128(s1)
	beq	a1,zero,.L552
	mv	a3,s5
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
	sw	zero,1128(s1)
	.align	1
.L552:
	lw	a1,1132(s1)
	beq	a1,zero,.L553
	mv	a3,s5
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
	sw	zero,1132(s1)
	.align	1
.L553:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L543
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+840)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC90)
	lw	a1,24(a5)
	li	a4,545
	addi	a3,a3,%lo(.LANCHOR0+840)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC90)
	j	.L577
	.align	1
.L557:
	li	s6,0
	j	.L533
	.align	1
.L548:
	bnec	a3,2,.L549
	slli	a5,a5,1
	j	.L578
	.align	1
.L551:
	li	s3,4096
	add	s3,s1,s3
	lw	a5,-432(s3)
	mv	a0,s2
	add	a5,a1,a5
	sw	a5,1108(s1)
	call	__EncAdapterMemGetPhysicAddress
	sw	a0,1112(s1)
	lw	a2,-432(s3)
	addi	a5,a2,-1
	add	a5,a5,a0
	sw	a5,1116(s1)
	lw	a5,408(s3)
	add	a5,a5,a2
	sw	a5,408(s3)
	lw	a1,1104(s1)
	beq	a1,zero,.L554
	mv	a0,s2
	call	__EncAdapterMemFlushCache
	.align	1
.L554:
	lw	a1,1128(s1)
	beq	a1,zero,.L555
	mv	a2,s7
	mv	a0,s2
	call	__EncAdapterMemFlushCache
	.align	1
.L555:
	lw	a1,1132(s1)
	beq	a1,zero,.L556
	mv	a2,s6
	mv	a0,s2
	call	__EncAdapterMemFlushCache
	.align	1
.L556:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,3
	li	s2,0
	bgtu	a4,a5,.L532
	li	a5,4096
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	add	s1,s1,a5
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a6,-432(s1)
	lw	a1,12(a1)
	lui	a3,%hi(.LANCHOR0+840)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC91)
	add	a5,s7,s6
	li	a4,564
	addi	a3,a3,%lo(.LANCHOR0+840)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC91)
	call	printk
	j	.L532
	.size	JpegEncAllocThumbBuffer, .-JpegEncAllocThumbBuffer
	.globl	__floatunsidf
	.globl	__divdf3
	.globl	__truncdfsf2
	.section	.srodata.cst4
	.align	2
.LC92:
	.word	1082130432
	.align	2
.LC93:
	.word	1073741824
	.align	2
.LC94:
	.word	1065353216
	.text
	.align	1
	.type	jpegPrepareThumbInfo, @function
jpegPrepareThumbInfo:
	lw	a5,952(a0)
	bne	a5,zero,.L580
	.align	1
.L609:
	li	a5,0
	mv	a0,a5
	ret
	.align	1
.L580:
	lw	a5,956(a0)
	beq	a5,zero,.L609
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	li	s2,4096
	add	s2,a0,s2
	lw	a4,-496(s2)
	mv	s1,a0
	beq	a4,zero,.L583
	lw	a5,-428(s2)
	bne	a5,zero,.L583
	lw	a0,960(a0)
	call	__floatunsidf
	mv	s4,a0
	lw	a0,-1176(s2)
	mv	s5,a1
	call	__floatunsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s5
	call	__divdf3
	call	__truncdfsf2
	mv	s3,a0
	lw	a0,964(s1)
	call	__floatunsidf
	mv	s4,a0
	lw	a0,-1172(s2)
	mv	s5,a1
	call	__floatunsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s5
	call	__divdf3
	call	__truncdfsf2
	lui	a5,%hi(.LC92)
	mv	s2,a0
	mv	a0,s3
	lw	a1,%lo(.LC92)(a5)
	call	__gtsf2
	bgt	a0,zero,.L584
	lui	a2,%hi(.LC92)
	mv	a0,s2
	lw	a1,%lo(.LC92)(a2)
	call	__gtsf2
	ble	a0,zero,.L585
	.align	1
.L584:
	li	a5,4096
	lw	a4,880(s1)
	addi	a3,a5,1587
	bleu	a4,a3,.L585
	addi	a3,a5,1617
	beq	a4,a3,.L585
	add	a5,s1,a5
	li	a4,1
	.align	1
.L612:
	sw	a4,-484(a5)
	.align	1
.L587:
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	a4,-1888(a5)
	.align	1
.L594:
	lbu	a5,352(s1)
	bne	a5,zero,.L613
	mv	a0,s1
	call	JpegEncAllocThumbBuffer
	li	a5,-1
	blt	a0,zero,.L579
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-484(a5)
	addi	a4,a5,-1920
	sw	a3,40(a4)
	lw	a3,1136(s1)
	sw	a3,64(a4)
	lw	a3,1140(s1)
	sw	a3,68(a4)
	lw	a5,-316(a5)
	bnec	a5,1,.L613
	lw	a5,1112(s1)
	srli	a5,a5,8
	sw	a5,1112(s1)
	j	.L613
	.align	1
.L585:
	lui	a5,%hi(.LC93)
	mv	a0,s3
	lw	a1,%lo(.LC93)(a5)
	call	__gtsf2
	bgt	a0,zero,.L588
	lui	a2,%hi(.LC93)
	mv	a0,s2
	lw	a1,%lo(.LC93)(a2)
	call	__gtsf2
	ble	a0,zero,.L606
	.align	1
.L588:
	li	a5,4096
	add	a5,s1,a5
	li	a4,3
	j	.L612
	.align	1
.L606:
	lui	a5,%hi(.LC94)
	mv	a0,s3
	lw	a1,%lo(.LC94)(a5)
	call	__gtsf2
	bgt	a0,zero,.L591
	lui	a2,%hi(.LC94)
	mv	a0,s2
	lw	a1,%lo(.LC94)(a2)
	call	__gtsf2
	ble	a0,zero,.L607
	.align	1
.L591:
	li	a5,4096
	add	a5,s1,a5
	li	a4,2
	j	.L612
	.align	1
.L607:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-484(a5)
	j	.L587
	.align	1
.L583:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1888(a5)
	bne	a4,zero,.L595
	lw	a5,-440(a5)
	beq	a5,zero,.L613
	.align	1
.L595:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-428(a5)
	beq	a5,zero,.L594
	.align	1
.L613:
	li	a5,0
	.align	1
.L579:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	mv	a0,a5
	addi	sp,sp,32
	jr	ra
	.size	jpegPrepareThumbInfo, .-jpegPrepareThumbInfo
	.section	.rodata.str1.4
	.align	2
.LC95:
	.string	"F%d,%d SwWbY:%08x"
	.align	2
.LC96:
	.string	"F%d,%d HwWbY:%08x\n"
	.text
	.align	1
	.globl	jpegPrepareWbInfo
	.type	jpegPrepareWbInfo, @function
jpegPrepareWbInfo:
	lw	a5,952(a0)
	beq	a5,zero,.L635
	lw	a5,956(a0)
	beq	a5,zero,.L635
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	sw	s2,0(sp)
	mv	s1,a0
	beq	a1,zero,.L618
	lbu	a5,352(a0)
	beq	a5,zero,.L614
	lw	a4,792(a0)
	li	a5,1
	bleu	a4,a5,.L614
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-420(a5)
	bgtu	a4,a5,.L614
	addi	a0,a0,784
	call	wbYuv_RequestEmptyBuf
	beq	a0,zero,.L619
	lw	a4,0(a0)
	li	a5,65536
	add	a5,s1,a5
	sw	a4,1184(a5)
	lw	a4,8(a0)
	sw	a4,1188(a5)
	.align	1
.L620:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L614
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+864)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a3,a3,%lo(.LANCHOR0+864)
	addi	a2,a2,%lo(.LC0)
	li	a4,591
	addi	a0,a0,%lo(.LC2)
	call	printk
	li	a0,4096
	li	a5,65536
	add	a5,s1,a5
	add	s1,s1,a0
	lw	a3,1188(a5)
	lui	a0,%hi(.LC95)
	lw	a2,-420(s1)
	lw	a1,-416(s1)
	addi	a0,a0,%lo(.LC95)
	.align	1
.L638:
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L614:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L619:
	li	a5,65536
	add	a5,s1,a5
	sw	zero,1184(a5)
	sw	zero,1188(a5)
	j	.L620
	.align	1
.L618:
	addi	a0,a0,784
	call	wbYuv_RequestEmptyBuf
	beq	a0,zero,.L614
	lbu	a4,352(s1)
	beq	a4,zero,.L621
	lw	a5,792(s1)
	bnec	a5,1,.L621
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-420(a5)
	ble	a5,zero,.L621
	lw	a3,0(a0)
	li	a5,65536
	add	a5,s1,a5
	sw	a3,1184(a5)
	lw	a3,8(a0)
	sw	a3,1188(a5)
	.align	1
.L621:
	li	s2,4096
	add	s2,s1,s2
	addi	a5,s2,-1920
	seqz	a4,a4
	li	a3,1
	sw	a3,32(a5)
	sw	a4,36(a5)
	lw	a4,796(s1)
	sw	a4,40(a5)
	lw	a4,8(a0)
	sw	a4,64(a5)
	lw	a4,12(a0)
	sw	a4,68(a5)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L614
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+864)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a3,a3,%lo(.LANCHOR0+864)
	addi	a2,a2,%lo(.LC0)
	li	a4,607
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC96)
	lw	a3,-1856(s2)
	lw	a2,-420(s2)
	lw	a1,-416(s2)
	addi	a0,a0,%lo(.LC96)
	j	.L638
	.align	1
.L635:
	ret
	.size	jpegPrepareWbInfo, .-jpegPrepareWbInfo
	.align	1
	.globl	jpegReleaseRegionTexResult
	.type	jpegReleaseRegionTexResult, @function
jpegReleaseRegionTexResult:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	li	s1,65536
	add	s1,a0,s1
	lw	a5,1192(s1)
	mv	s3,a0
	li	s2,0
	bne	a5,zero,.L640
	.align	1
.L641:
	li	a5,65536
	add	s3,s3,a5
	sw	zero,1172(s3)
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L643:
	lea.w	a0,a0,s2
	lw	a0,0(a0)
	slli	s4,s2,2
	beq	a0,zero,.L642
	sw	a1,-36(s0)
	call	kfree
	lw	a5,1192(s1)
	lw	a1,-36(s0)
	add	a5,a5,s4
	sw	zero,0(a5)
	.align	1
.L642:
	addi	s2,s2,1
	.align	1
.L640:
	lw	a0,1192(s1)
	blt	s2,a1,.L643
	beq	a0,zero,.L641
	call	kfree
	sw	zero,1192(s1)
	j	.L641
	.size	jpegReleaseRegionTexResult, .-jpegReleaseRegionTexResult
	.align	1
	.globl	jpegInitRegionTextParam
	.type	jpegInitRegionTextParam, @function
jpegInitRegionTextParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a4,65536
	li	a5,16384
	add	s1,a0,a4
	addi	a5,a5,1536
	sh	a5,1140(s1)
	li	a5,655360
	sb	zero,1126(s1)
	sb	zero,1138(s1)
	addi	a3,s1,896
	addi	a5,a5,6
	sw	a5,120(a3)
	lui	a1,%hi(.LANCHOR1+608)
	li	a5,196608000
	addi	a5,a5,18
	addi	a0,s1,1030
	li	a2,42
	addi	a1,a1,%lo(.LANCHOR1+608)
	sw	a5,124(a3)
	call	memcpy
	addi	s1,s1,1152
	li	a5,1
	sw	a5,12(s1)
	sw	a5,16(s1)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	jpegInitRegionTextParam, .-jpegInitRegionTextParam
	.section	.rodata.str1.4
	.align	2
.LC97:
	.string	"%s: %s <%s:%u>: \033[40;31mCreate jpegContext error.\033[0m\n"
	.align	2
.LC98:
	.string	"%s: %s <%s:%u>: \033[40;31mMUTEX_INIT failed.\033[0m\n"
	.align	2
.LC99:
	.string	"%s: %s <%s:%u>: init mutex_overlay\n"
	.text
	.align	1
	.globl	JpegEncOpen
	.type	JpegEncOpen, @function
JpegEncOpen:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	mv	s4,a0
	li	a0,69632
	addi	a0,a0,-1904
	mv	s3,a1
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	call	vmalloc
	mv	s1,a0
	bne	a0,zero,.L658
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L658
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+884)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC97)
	lw	a1,24(a5)
	addi	a4,a4,-1724
	addi	a3,a3,%lo(.LANCHOR0+884)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC97)
	call	printk
	.align	1
.L658:
	li	s6,69632
	addi	s6,s6,-1904
	mv	a2,s6
	li	a1,0
	mv	a0,s1
	call	memset
	li	s5,4096
	addi	a0,s5,108
	add	a5,s1,s5
	add	a0,s1,a0
	sw	s6,412(a5)
	call	kernel_mutex_init
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	beq	a0,zero,.L659
	li	a5,6
	bgtu	a4,a5,.L665
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a4,s5,-1715
	.align	1
.L676:
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+884)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC98)
	lw	a1,24(a5)
	addi	a3,a3,%lo(.LANCHOR0+884)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC98)
	call	printk
	.align	1
.L665:
	beq	s1,zero,.L675
	mv	a0,s1
	call	kfree
	.align	1
.L675:
	li	s1,0
	.align	1
.L657:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L659:
	li	a5,3
	bgtu	a4,a5,.L663
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+884)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC99)
	lw	a1,12(a5)
	addi	a4,s5,-1711
	addi	a3,a3,%lo(.LANCHOR0+884)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC99)
	call	printk
	.align	1
.L663:
	addi	a0,s1,488
	call	kernel_mutex_init
	beq	a0,zero,.L664
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L665
	li	a4,4096
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a4,a4,-1706
	j	.L676
	.align	1
.L664:
	li	s2,4096
	add	s2,s1,s2
	li	a5,8388608
	sw	a5,-436(s2)
	li	a5,95
	sw	a5,1144(s1)
	sb	zero,-216(s2)
	lw	a4,36(s4)
	addi	a5,s2,-256
	sw	a4,32(a5)
	lw	a4,40(s4)
	li	a2,0
	sw	a4,36(a5)
	lw	a4,32(s4)
	sw	a4,28(a5)
	lw	a5,36(s4)
	lw	a1,40(s4)
	lw	a0,44(a5)
	call	CdcVeGetGroupRegAddr.isra.0
	li	a5,143360
	sw	s3,880(s1)
	addi	a5,a5,16
	sw	s3,-1828(s2)
	bne	s3,a5,.L667
	li	a5,1
	sw	a5,884(s1)
	.align	1
.L668:
	lw	a4,884(s1)
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-1824(a5)
	lw	a4,888(s1)
	mv	a0,s1
	sw	a4,-1820(a5)
	lw	a4,892(s1)
	sw	a4,-1816(a5)
	call	jpegInitRegionTextParam
	j	.L657
	.align	1
.L667:
	li	a5,-143360
	addi	a5,a5,-528
	add	a5,s3,a5
	li	a4,1
	bgtu	a5,a4,.L669
	sw	a4,888(s1)
	.align	1
.L669:
	li	a5,143360
	addi	a5,a5,529
	bne	s3,a5,.L668
	li	a5,1
	sw	a5,892(s1)
	j	.L668
	.size	JpegEncOpen, .-JpegEncOpen
	.section	.rodata.str1.4
	.align	2
.LC100:
	.string	"tex_detect_en:%d"
	.text
	.align	1
	.globl	jpegInitRegionDetectLink
	.type	jpegInitRegionDetectLink, @function
jpegInitRegionDetectLink:
	addi	sp,sp,-32
	sw	s3,12(sp)
	li	s3,65536
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	add	s3,a0,s3
	addi	s0,sp,32
	addi	a5,s3,896
	li	a4,22
	lw	s1,1192(s3)
	sw	a4,48(a5)
	sw	a4,52(a5)
	li	a4,484
	sw	a4,56(a5)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	mv	s2,a0
	bgtu	a4,a5,.L678
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+896)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,973
	addi	a3,a3,%lo(.LANCHOR0+896)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lbu	a1,1126(s3)
	lui	a0,%hi(.LC100)
	addi	a0,a0,%lo(.LC100)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L678:
	li	s3,65536
	add	s3,s2,s3
	lbu	a5,1126(s3)
	beq	a5,zero,.L679
	bne	s1,zero,.L680
	li	a1,1
	mv	a0,s2
	call	jpegReleaseRegionTexResult
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,24(a5)
	li	a1,4096
	addi	a1,a1,-576
	call	kmem_cache_alloc
	mv	s1,a0
	sw	a0,1192(s3)
	sw	zero,0(a0)
	.align	1
.L680:
	li	a5,65536
	add	s2,s2,a5
	sw	s1,1172(s2)
	lw	a5,0(s1)
	bne	a5,zero,.L677
	lw	a5,952(s2)
	li	a0,12
	mul	a0,a0,a5
	li	a1,4096
	addi	a1,a1,-576
	call	__kmalloc
	sw	a0,0(s1)
	sw	zero,0(a0)
	sw	zero,4(a0)
	sw	zero,8(a0)
	.align	1
.L677:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L679:
	li	a1,1
	mv	a0,s2
	call	jpegReleaseRegionTexResult
	j	.L677
	.size	jpegInitRegionDetectLink, .-jpegInitRegionDetectLink
	.section	.rodata.str1.4
	.align	2
.LC101:
	.string	"table_cnt:%d, regionYIdx:%d, regionXIdx:%d"
	.align	2
.LC102:
	.string	"ms_cnt = %d, uFlatTexNum = %d, uNormalTexNum = %d, uComplexTexNum = %d, madSum: %d"
	.text
	.align	1
	.globl	jpegSoftCalcTextureRatio
	.type	jpegSoftCalcTextureRatio, @function
jpegSoftCalcTextureRatio:
	addi	sp,sp,-96
	li	a5,65536
	sw	s0,88(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s9,52(sp)
	sw	ra,92(sp)
	sw	s1,84(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s8,56(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	addi	s0,sp,96
	li	a4,4096
	add	a5,a0,a5
	addi	a5,a5,1152
	addi	s9,a4,424
	add	a4,a0,a4
	mv	s3,a3
	lw	a7,24(a5)
	lw	a3,20(a5)
	lw	a4,416(a4)
	lw	s1,0(a3)
	mul	a4,s3,a4
	mul	a3,a2,a7
	mv	s7,a1
	lw	s4,12(a5)
	add	a1,a4,a3
	sw	a1,-68(s0)
	lw	a1,32(a5)
	mv	s6,a0
	sw	a1,-72(s0)
	mv	s2,a2
	add	s9,a0,s9
	bne	s4,zero,.L684
	li	s4,1
	.align	1
.L684:
	li	a5,4
	bleu	s4,a5,.L685
	li	s4,4
	.align	1
.L685:
	li	a5,65536
	add	a5,s6,a5
	lw	s5,1168(a5)
	sw	s4,1164(a5)
	bne	s5,zero,.L686
	li	s5,1
	.align	1
.L686:
	li	a5,4
	bleu	s5,a5,.L687
	li	s5,4
	.align	1
.L687:
	li	a5,65536
	lui	s8,%hi(CDC_GLOBAL_LOG_LEVEL)
	add	a5,s6,a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	sw	s5,1168(a5)
	li	a5,2
	bgtu	a4,a5,.L688
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	sw	a7,-76(s0)
	lui	a3,%hi(.LANCHOR0+924)
	lw	a1,8(a5)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,1012
	addi	a3,a3,%lo(.LANCHOR0+924)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC101)
	mv	a3,s3
	mv	a2,s2
	mv	a1,s7
	addi	a0,a0,%lo(.LC101)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	lw	a7,-76(s0)
	.align	1
.L688:
	slli	a5,s7,6
	add	s9,s9,a5
	li	a5,12
	mul	a5,s7,a5
	li	a6,4096
	lui	t3,%hi(.LANCHOR0+924)
	lui	t4,%hi(CDC_LOG_LEVEL_NAME)
	add	s1,s1,a5
	li	s10,0
	add	a6,s6,a6
	addi	t3,t3,%lo(.LANCHOR0+924)
	addi	t4,t4,%lo(CDC_LOG_LEVEL_NAME)
	.align	1
.L689:
	lw	s2,420(a6)
	bgtu	s2,s10,.L704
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
	addi	sp,sp,96
	jr	ra
	.align	1
.L704:
	mul	t5,a7,s10
	lw	a1,-68(s0)
	sub	s2,s2,s10
	li	a5,16
	add	t5,t5,a1
	bleu	s2,a5,.L690
	li	s2,16
	.align	1
.L690:
	li	t1,65536
	li	s11,0
	add	t1,s6,t1
	.align	1
.L691:
	lw	s3,416(a6)
	bgtu	s3,s11,.L703
	add	s10,s10,s2
	j	.L689
	.align	1
.L703:
	sub	s3,s3,s11
	li	a5,16
	bleu	s3,a5,.L692
	li	s3,16
	.align	1
.L692:
	lw	a1,-72(s0)
	add	a3,s11,t5
	add	a3,a1,a3
	mv	a0,a3
	li	a5,0
	li	a1,0
	li	a2,0
	.align	1
.L693:
	li	a4,0
	.align	1
.L694:
	add	t6,a0,a4
	lbu	t6,0(t6)
	add	a4,s4,a4
	add	a1,a1,t6
	addi	a5,a5,1
	bgt	s3,a4,.L694
	add	a2,a2,s5
	add	a0,a0,a7
	bgt	s2,a2,.L693
	srai	a4,a5,1
	add	a1,a4,a1
	div	a1,a1,a5
	li	t6,0
	li	t0,0
	.align	1
.L696:
	li	a0,0
	.align	1
.L697:
	add	a2,a3,a0
	lbu	a2,0(a2)
	add	a0,s4,a0
	sub	a2,a1,a2
	srai	t2,a2,31
	xor	a2,t2,a2
	sub	a2,a2,t2
	add	t6,t6,a2
	bgt	s3,a0,.L697
	add	t0,t0,s5
	add	a3,a3,a7
	bgt	s2,t0,.L696
	add	a4,a4,t6
	div	a5,a4,a5
	lw	a4,0(s9)
	addi	a4,a4,1
	sw	a4,0(s9)
	lhu	a4,1016(t1)
	blt	a4,a5,.L699
	lw	a4,0(s1)
	addi	a4,a4,1
	sw	a4,0(s1)
	.align	1
.L700:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	a4,2
	bgtu	a3,a4,.L702
	lw	a1,8(t4)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	mv	a3,t3
	li	a4,1051
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	sw	t1,-92(s0)
	sw	a6,-88(s0)
	sw	t5,-80(s0)
	sw	a7,-76(s0)
	sw	a5,-84(s0)
	call	printk
	lw	a3,4(s1)
	lw	a5,-84(s0)
	lw	a4,8(s1)
	lw	a2,0(s1)
	lui	a0,%hi(.LC102)
	mv	a1,s7
	addi	a0,a0,%lo(.LC102)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	lui	a3,%hi(.LANCHOR0+924)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lw	t1,-92(s0)
	lw	a6,-88(s0)
	lw	t5,-80(s0)
	lw	a7,-76(s0)
	addi	t3,a3,%lo(.LANCHOR0+924)
	addi	t4,a1,%lo(CDC_LOG_LEVEL_NAME)
	.align	1
.L702:
	add	s11,s11,s3
	j	.L691
	.align	1
.L699:
	lhu	a4,1018(t1)
	blt	a4,a5,.L701
	lw	a4,4(s1)
	addi	a4,a4,1
	sw	a4,4(s1)
	j	.L700
	.align	1
.L701:
	lw	a4,8(s1)
	addi	a4,a4,1
	sw	a4,8(s1)
	j	.L700
	.size	jpegSoftCalcTextureRatio, .-jpegSoftCalcTextureRatio
	.globl	__floatunsisf
	.globl	__divsf3
	.globl	__gesf2
	.globl	__fixunssfsi
	.globl	__subsf3
	.globl	__addsf3
	.section	.rodata.str1.4
	.align	2
.LC107:
	.string	"step = %d, curveIdx = %d, typeTexRatio[0] = %d, curveIdx = %d, k = %d, delta = %d"
	.align	2
.LC108:
	.string	"textureType = %d, tex_mtb_max_val = %d"
	.align	2
.LC109:
	.string	"ms_cnt = %d, uFlatTexNum = %d, uNormalTexNum = %d, uComplexTexNum = %d, total_num = %d, mtbValue:%d"
	.section	.srodata.cst4
	.align	2
.LC103:
	.word	1120403456
	.align	2
.LC104:
	.word	1065353216
	.align	2
.LC105:
	.word	1166012416
	.align	2
.LC106:
	.word	1084227584
	.text
	.align	1
	.globl	jpegCalcRegionLinkTextureThr
	.type	jpegCalcRegionLinkTextureThr, @function
jpegCalcRegionLinkTextureThr:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s5,68(sp)
	sw	ra,92(sp)
	sw	s4,72(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	addi	s0,sp,96
	li	a5,65536
	add	a5,a0,a5
	lw	a4,1172(a5)
	li	s1,4096
	lw	a3,0(a4)
	addi	s1,s1,424
	sw	a3,-68(s0)
	mv	a3,zero
	sw	a3,996(a5)
	add	s1,a0,s1
	slli	a5,a1,6
	add	s1,s1,a5
	lw	s6,0(s1)
	mv	s2,a0
	mv	s5,a1
	mv	s3,a3
	beq	s6,zero,.L709
	li	a5,12
	mul	a5,a1,a5
	lw	a3,-68(s0)
	li	a0,100
	add	a5,a3,a5
	lw	a5,0(a5)
	mul	a0,a0,a5
	call	__floatunsisf
	mv	s3,a0
	mv	a0,s6
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	mv	a1,zero
	mv	s3,a0
	call	__ltsf2
	blt	a0,zero,.L724
	lui	a5,%hi(.LC103)
	lw	s6,%lo(.LC103)(a5)
	mv	a0,s3
	mv	a1,s6
	call	__ltsf2
	bge	a0,zero,.L732
	.align	1
.L709:
	li	s8,65536
	add	s6,s2,s8
	lbu	a0,1140(s6)
	call	__floatsisf
	mv	a1,s3
	call	__gesf2
	blt	a0,zero,.L733
	mv	a3,zero
	sb	zero,58(s1)
	mv	s7,a3
	sw	a3,996(s6)
	.align	1
.L737:
	lui	a5,%hi(.LC104)
	li	s6,0
	lw	s8,%lo(.LC104)(a5)
	j	.L713
	.align	1
.L724:
	mv	s3,zero
	j	.L709
	.align	1
.L732:
	mv	s3,s6
	j	.L709
	.align	1
.L733:
	lbu	a0,1141(s6)
	call	__floatsisf
	mv	a1,s3
	call	__gesf2
	blt	a0,zero,.L734
	li	a5,1
	lui	s7,%hi(.LC106)
	mv	a0,s3
	lw	a1,%lo(.LC106)(s7)
	sb	a5,58(s1)
	call	__divsf3
	call	__fixunssfsi
	lea.h	a5,s2,a0
	add	a5,a5,s8
	lhu	s10,1030(a5)
	mv	s6,a0
	lhu	a0,1032(a5)
	sub	a0,a0,s10
	call	__floatsisf
	lw	a1,%lo(.LC106)(s7)
	call	__divsf3
	mv	s8,a0
	li	a0,5
	mul	a0,s6,a0
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s3
	call	__subsf3
	mv	a1,zero
	mv	s7,a0
	call	__ltsf2
	bge	a0,zero,.L716
	mv	s7,zero
	.align	1
.L716:
	mv	a1,s8
	mv	a0,s7
	call	__mulsf3
	mv	s11,a0
	mv	a0,s10
	call	__floatsisf
	li	s9,65536
	mv	a1,a0
	add	s9,s2,s9
	mv	a0,s11
	call	__addsf3
	sw	a0,996(s9)
	.align	1
.L713:
	li	a5,65536
	add	a5,s2,a5
	lw	s9,996(a5)
	mv	a1,zero
	mv	a0,s9
	sw	s3,1000(a5)
	call	__ltsf2
	blt	a0,zero,.L727
	lui	a5,%hi(.LC105)
	lw	s10,%lo(.LC105)(a5)
	mv	a0,s9
	mv	a1,s10
	call	__ltsf2
	blt	a0,zero,.L717
	mv	s9,s10
	j	.L717
	.align	1
.L734:
	li	a5,2
	sb	a5,58(s1)
	lhu	a0,1022(s6)
	mv	s7,zero
	call	__floatunsisf
	sw	a0,996(s6)
	j	.L737
	.align	1
.L727:
	mv	s9,zero
	.align	1
.L717:
	li	a5,65536
	add	a5,s2,a5
	mv	a0,s9
	sw	s9,996(a5)
	call	__fixunssfsi
	bfoz	a0,a0,15,0
	li	a4,4096
	sh	a0,52(s1)
	mv	a5,a0
	bltu	a0,a4,.L719
	li	a5,4096
	addi	a5,a5,-1
	.align	1
.L719:
	li	a4,65536
	add	a3,s2,a4
	lea.h	s2,s2,s5
	sh	a5,956(a3)
	sw	a3,-76(s0)
	add	a3,s2,a4
	sh	a5,1206(a3)
	lui	t4,%hi(CDC_GLOBAL_LOG_LEVEL)
	sh	a5,56(s1)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(t4)
	li	s2,2
	sw	a3,-72(s0)
	bgtu	a5,s2,.L708
	lui	s10,%hi(CDC_LOG_LEVEL_NAME)
	lui	s11,%hi(.LANCHOR0+952)
	addi	s10,s10,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s10)
	addi	s11,s11,%lo(.LANCHOR0+952)
	lui	s9,%hi(.LC0)
	lui	s4,%hi(.LC2)
	mv	a3,s11
	addi	a2,s9,%lo(.LC0)
	li	a4,1098
	addi	a0,s4,%lo(.LC2)
	call	printk
	lui	a4,%hi(.LC103)
	lw	a1,%lo(.LC103)(a4)
	mv	a0,s7
	call	__mulsf3
	call	__fixsfsi
	lui	a4,%hi(.LC103)
	lw	a1,%lo(.LC103)(a4)
	sw	a0,-84(s0)
	mv	a0,s8
	call	__mulsf3
	call	__fixsfsi
	lui	a4,%hi(.LC103)
	lw	a1,%lo(.LC103)(a4)
	sw	a0,-80(s0)
	mv	a0,s3
	call	__mulsf3
	call	__fixsfsi
	lw	a5,-80(s0)
	mv	a3,a0
	lw	a6,-84(s0)
	lui	a0,%hi(.LC107)
	mv	a4,s6
	mv	a2,s6
	li	a1,5
	addi	a0,a0,%lo(.LC107)
	call	PRINTK_FLOAT
	lui	s3,%hi(.LC4)
	addi	a0,s3,%lo(.LC4)
	call	printk
	lui	t4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(t4)
	bgtu	a5,s2,.L708
	lw	a1,8(s10)
	li	a4,1100
	mv	a3,s11
	addi	a2,s9,%lo(.LC0)
	addi	a0,s4,%lo(.LC2)
	call	printk
	lw	a3,-76(s0)
	lbu	a1,58(s1)
	lhu	a2,1022(a3)
	lui	a0,%hi(.LC108)
	addi	a0,a0,%lo(.LC108)
	call	PRINTK_FLOAT
	addi	a0,s3,%lo(.LC4)
	call	printk
	lui	t4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(t4)
	bgtu	a5,s2,.L708
	lw	a1,8(s10)
	li	a4,1102
	mv	a3,s11
	addi	a2,s9,%lo(.LC0)
	addi	a0,s4,%lo(.LC2)
	call	printk
	li	a2,12
	mul	a2,s5,a2
	lw	a3,-68(s0)
	lw	a4,-72(s0)
	add	a2,a3,a2
	lhu	a6,1206(a4)
	lw	a3,4(a2)
	lw	a4,8(a2)
	lw	a5,0(s1)
	lw	a2,0(a2)
	lui	a0,%hi(.LC109)
	addi	a0,a0,%lo(.LC109)
	mv	a1,s5
	call	PRINTK_FLOAT
	addi	a0,s3,%lo(.LC4)
	call	printk
	.align	1
.L708:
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
	addi	sp,sp,96
	jr	ra
	.size	jpegCalcRegionLinkTextureThr, .-jpegCalcRegionLinkTextureThr
	.section	.rodata.str1.4
	.align	2
.LC110:
	.string	"%s: %s <%s:%u>: get wb data error\n"
	.align	2
.LC111:
	.string	"picW x picH = %d x %d, isp_motion_width = %d, isp_motion_height: %d, en_isp_motion:%d"
	.align	2
.LC112:
	.string	"%s: %s <%s:%u>: \033[40;31mresult null\033[0m\n"
	.align	2
.LC113:
	.string	"%s: %s <%s:%u>: \033[40;31mregion null\033[0m\n"
	.text
	.align	1
	.globl	jpegSoftTextureRegionLink
	.type	jpegSoftTextureRegionLink, @function
jpegSoftTextureRegionLink:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s2,48(sp)
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	addi	s0,sp,64
	li	a5,65536
	add	a5,a0,a5
	lw	a4,1184(a5)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a1,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bne	a4,zero,.L739
	li	a5,5
	bgtu	a1,a5,.L738
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+984)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC110)
	lw	a1,20(a5)
	li	a4,1123
	addi	a3,a3,%lo(.LANCHOR0+984)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC110)
	call	printk
	.align	1
.L738:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L739:
	lw	s5,1176(a5)
	lw	s6,1180(a5)
	li	a4,22
	div	a3,s5,a4
	li	a2,4096
	add	a2,a0,a2
	lw	s3,1172(a5)
	mv	s1,a0
	div	a4,s6,a4
	sw	a3,416(a2)
	srli	a3,a3,4
	sw	a4,420(a2)
	beq	a3,zero,.L741
	srli	a4,a4,4
	beq	a4,zero,.L741
	lbu	s4,1126(a5)
	li	a5,2
	bgtu	a1,a5,.L742
	.align	1
.L750:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+984)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,1135
	addi	a3,a3,%lo(.LANCHOR0+984)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	li	a3,4096
	add	a3,s1,a3
	lw	a4,420(a3)
	lui	a0,%hi(.LC111)
	lw	a3,416(a3)
	addi	a0,a0,%lo(.LC111)
	mv	a5,s4
	mv	a2,s6
	mv	a1,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L742:
	beq	s4,zero,.L743
	bne	s3,zero,.L744
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L745
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+984)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC112)
	lw	a1,24(a5)
	li	a4,1139
	addi	a3,a3,%lo(.LANCHOR0+984)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC112)
	.align	1
.L766:
	call	printk
	.align	1
.L745:
	li	a0,4096
	li	a2,32768
	addi	a0,a0,424
	addi	a2,a2,-1792
	li	a1,0
	add	a0,s1,a0
	call	memset
	beq	s3,zero,.L743
	li	a5,65536
	add	a5,s1,a5
	lw	a5,1172(a5)
	li	s3,0
	lw	s7,0(a5)
	li	s8,264
	li	s6,22
	.align	1
.L747:
	mul	s2,s3,s8
	mul	s5,s3,s6
	li	s4,0
	add	s2,s7,s2
	.align	1
.L748:
	add	a1,s4,s5
	mv	a3,s4
	mv	a2,s3
	mv	a0,s1
	sw	zero,0(s2)
	sw	zero,4(s2)
	sw	zero,8(s2)
	sw	a1,-52(s0)
	call	jpegSoftCalcTextureRatio
	lw	a1,-52(s0)
	mv	a0,s1
	addi	s4,s4,1
	addi	s2,s2,12
	call	jpegCalcRegionLinkTextureThr
	bnec	s4,22,.L748
	addi	s3,s3,1
	bnec	s3,22,.L747
	li	a5,65536
	add	s1,s1,a5
	lbu	a5,1126(s1)
	sb	a5,1204(s1)
	j	.L738
	.align	1
.L744:
	lw	a5,0(s3)
	bne	a5,zero,.L746
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L745
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+984)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC113)
	lw	a1,24(a5)
	li	a4,1141
	addi	a3,a3,%lo(.LANCHOR0+984)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC113)
	j	.L766
	.align	1
.L746:
	li	a5,65536
	add	a5,s1,a5
	lw	s3,1172(a5)
	j	.L745
	.align	1
.L743:
	li	a5,65536
	add	s1,s1,a5
	sb	zero,1126(s1)
	sb	zero,1204(s1)
	j	.L738
	.align	1
.L741:
	li	a5,2
	bgtu	a1,a5,.L743
	li	s4,0
	j	.L750
	.size	jpegSoftTextureRegionLink, .-jpegSoftTextureRegionLink
	.section	.rodata.str1.4
	.align	2
.LC114:
	.string	"bEnableCorp = %d, crop Info = %d, %d, %d, %d"
	.align	2
.LC115:
	.string	"%s: %s <%s:%u>: BitStreamFreeBufferSize %d is too small, total[%d]KB\n"
	.align	2
.LC116:
	.string	"MainQuality:%d"
	.align	2
.LC117:
	.string	"%s: %s <%s:%u>: [%s,%d],the crop parameter error!\n"
	.align	2
.LC118:
	.string	"%s: %s <%s:%u>: this colorFormat can't allocate the correct phyAddress of chroma\n"
	.align	2
.LC119:
	.string	"%s: %s <%s:%u>: \033[40;31mIspJudgeScalerEn failed\033[0m\n"
	.align	2
.LC120:
	.string	"F%d,%d softRegionLinkTime:%lldus"
	.align	2
.LC121:
	.string	"%s: %s <%s:%u>: \033[40;31mSetIspRegister error\033[0m\n"
	.align	2
.LC122:
	.string	"%s: %s <%s:%u>:  F%d main sw data flush to vbv is error! \n"
	.align	2
.LC123:
	.string	"main-before"
	.align	2
.LC124:
	.string	"%s: %s <%s:%u>: drop the frame\n"
	.align	2
.LC125:
	.string	"main-timeout"
	.align	2
.LC126:
	.string	"%s: %s <%s:%u>: \033[40;31mjpeg encoder wait interrupt overtime\033[0m\n"
	.align	2
.LC127:
	.string	"%s: %s <%s:%u>: csi reset when wait interrupt\n"
	.align	2
.LC128:
	.string	"main-after"
	.align	2
.LC129:
	.string	"%s: %s <%s:%u>: \033[40;31mencoder size is [%d] large than valid size[%d]\n\033[0m\n"
	.align	2
.LC130:
	.string	"%s: %s <%s:%u>: \033[40;31mencoder mblevel encode overflow\n\033[0m\n"
	.text
	.align	1
	.globl	JpegEncMainFrame
	.type	JpegEncMainFrame, @function
JpegEncMainFrame:
	addi	sp,sp,-288
	sw	s0,280(sp)
	sw	s1,276(sp)
	sw	s4,264(sp)
	addi	s0,sp,288
	sw	ra,284(sp)
	sw	s2,272(sp)
	sw	s3,268(sp)
	sw	s5,260(sp)
	sw	s6,256(sp)
	sw	s7,252(sp)
	sw	s8,248(sp)
	sw	s9,244(sp)
	sw	s10,240(sp)
	sw	s11,236(sp)
	lw	s3,920(a0)
	mv	s1,a0
	mv	s4,a1
	li	a2,152
	li	a1,0
	addi	a0,s0,-216
	call	memset
	lbu	a5,896(s1)
	beq	a5,zero,.L768
	lw	s8,904(s1)
	.align	1
.L769:
	lw	a0,908(s1)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	call	BitStreamWriteOffset
	mv	s6,a0
	lw	a0,908(s1)
	call	BitStreamFreeBufferSize
	li	a5,4096
	add	a5,s1,a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lw	s5,-228(a5)
	li	a5,2
	mv	s7,a0
	bgtu	a4,a5,.L770
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,1276
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a5,52(s4)
	lw	a4,48(s4)
	lw	a3,40(s4)
	lw	a2,44(s4)
	lw	a1,36(s4)
	lui	a0,%hi(.LC114)
	addi	a0,a0,%lo(.LC114)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L770:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-424(a5)
	bne	a4,zero,.L771
	lw	a4,960(s1)
	lw	a3,964(s1)
	mul	a4,a4,a3
	sw	a4,-424(a5)
	.align	1
.L771:
	lw	a0,908(s1)
	call	BitStreamFreeBufferSize
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-424(a5)
	bge	a0,a4,.L772
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bleu	a4,a5,.L773
	.align	1
.L909:
	li	s8,2
	.align	1
.L767:
	lw	ra,284(sp)
	lw	s0,280(sp)
	lw	s1,276(sp)
	lw	s2,272(sp)
	lw	s3,268(sp)
	lw	s4,264(sp)
	lw	s5,260(sp)
	lw	s6,256(sp)
	lw	s7,252(sp)
	lw	s9,244(sp)
	lw	s10,240(sp)
	lw	s11,236(sp)
	mv	a0,s8
	lw	s8,248(sp)
	addi	sp,sp,288
	jr	ra
	.align	1
.L768:
	lw	s8,24(s4)
	j	.L769
	.align	1
.L773:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	lw	a0,908(s1)
	sw	a1,-276(s0)
	call	BitStreamFreeBufferSize
	lw	a5,908(s1)
	lw	a1,-276(s0)
	lw	a6,28(a5)
	li	a5,1024
	div	a6,a6,a5
	lui	a3,%hi(.LANCHOR0+1012)
	mv	a5,a0
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC115)
	li	a4,1288
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC115)
	call	printk
	j	.L909
	.align	1
.L772:
	addi	a3,s1,896
	lw	a2,64(a3)
	addi	a4,s1,1024
	sw	a2,36(a4)
	lw	a3,68(a3)
	sw	a3,40(a4)
	lw	a4,-496(a5)
	beq	a4,zero,.L775
	li	a4,1
	sw	a4,-1888(a5)
	.align	1
.L775:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,92(a5)
	beq	a4,zero,.L776
	sw	a4,-1888(a5)
	.align	1
.L776:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L777
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,1306
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a1,1144(s1)
	lui	a0,%hi(.LC116)
	addi	a0,a0,%lo(.LC116)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L777:
	lw	a1,1144(s1)
	mv	a0,s1
	call	jpeg_set_quant_tbl
	lbu	a5,332(s4)
	beq	a5,zero,.L778
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-496(a5)
	bne	a5,zero,.L778
	lw	s10,336(s4)
	.align	1
.L779:
	li	a5,4096
	add	a5,s1,a5
	addi	a4,a5,-1920
	sw	s10,44(a4)
	lw	a3,976(s1)
	sw	a3,48(a4)
	lw	a3,968(s1)
	srli	a3,a3,4
	sw	a3,28(a4)
	addi	a3,a5,-384
	lw	a7,68(a3)
	bnec	a7,1,.L780
	lw	a5,84(a3)
	sw	a5,20(a4)
	lw	a5,88(a3)
	sw	a5,24(a4)
	.align	1
.L781:
	lw	a5,36(s1)
	beq	a5,zero,.L782
	lw	a5,48(s1)
	lw	a0,952(s1)
	addi	a1,s1,40
	bgt	a5,a0,.L783
	lw	a2,52(s1)
	lw	a4,956(s1)
	bgt	a2,a4,.L783
	li	a3,31
	ble	a5,a3,.L783
	ble	a2,a3,.L783
	lw	a6,40(s1)
	blt	a0,a6,.L783
	lw	a3,44(s1)
	bge	a4,a3,.L784
	.align	1
.L783:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,3
	bleu	a4,a5,.L785
	.align	1
.L910:
	li	s8,-1
	j	.L767
	.align	1
.L778:
	lw	s10,972(s1)
	j	.L779
	.align	1
.L780:
	lw	a4,1092(s1)
	sw	a4,-1900(a5)
	lw	a4,1096(s1)
	sw	a4,-1896(a5)
	j	.L781
	.align	1
.L785:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a5,%hi(.LANCHOR0+1012)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(.LANCHOR0+1012)
	lw	a1,12(a1)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC117)
	li	a6,1345
	li	a4,1345
	mv	a3,a5
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC117)
	call	printk
	j	.L910
	.align	1
.L784:
	andi	t1,a6,15
	andi	a6,a6,-16
	bnec	a7,1,.L786
	li	a7,4096
	add	a7,s1,a7
	sw	t1,-1848(a7)
	addi	a5,a5,7
	andi	t1,a3,7
	sw	t1,-1844(a7)
	andi	a3,a3,-8
	andi	a5,a5,-8
	sw	a3,44(s1)
	sw	a6,40(s1)
	sw	a5,48(s1)
	lw	a6,-312(a7)
	andi	a3,a2,-8
	beq	a6,zero,.L788
	addi	a2,a2,7
	andi	a3,a2,-8
	.align	1
.L788:
	sw	a3,52(s1)
	li	a3,4096
	add	a3,s1,a3
	srli	a4,a4,3
	sw	a4,-1904(a3)
	srli	a0,a0,3
	addi	a4,s1,768
	sw	a0,-1908(a3)
	lw	a3,108(a4)
	sw	a5,504(a3)
	lw	a5,108(a4)
	lw	a4,52(s1)
	sw	a4,508(a5)
	.align	1
.L789:
	li	a0,4096
	add	s9,s1,a0
	addi	a0,a0,-1800
	li	a2,16
	li	s11,1
	add	a0,s1,a0
	sw	s11,-1812(s9)
	call	memcpy
	lw	a4,44(s1)
	lw	a1,968(s1)
	lw	a0,40(s1)
	lw	a2,20(s4)
	mul	a3,a4,a1
	add	a2,a2,a0
	addi	a5,s10,-2
	add	a2,a2,a3
	sw	a2,-1868(s9)
	bgtu	a5,s11,.L792
	li	a2,2
	div	a4,a4,a2
	srli	a5,a1,1
	div	a2,a0,a2
	mul	a4,a4,a5
	add	a4,a4,a2
	add	a5,s8,a4
	sw	a5,-1864(s9)
	lw	a5,956(s1)
	addi	a5,a5,15
	andi	a5,a5,-16
	mul	a5,a5,a1
	srli	a5,a5,2
	.align	1
.L911:
	add	a5,a5,a4
	add	a5,a5,s8
	.align	1
.L904:
	sw	a5,-1860(s9)
	.align	1
.L793:
	li	a1,4096
	add	a5,s1,a1
	lw	a5,-200(a5)
	bnec	a5,1,.L801
	addi	a0,a1,-1664
	addi	a1,a1,-200
	li	a2,284
	add	a1,s1,a1
	add	a0,s1,a0
	call	memcpy
	.align	1
.L801:
	li	a5,65536
	sw	a5,24(s3)
	lw	a5,460(s1)
	li	a4,90
	divu	a5,a5,a4
	li	s8,4096
	add	s9,s1,s8
	addi	s10,s9,-1920
	addi	s8,s8,-1912
	add	s8,s1,s8
	sw	a5,-1912(s9)
	call	CdcIonGetMemType
	addi	a5,s1,768
	sw	a0,-1380(s9)
	lw	a4,112(a5)
	mv	a1,s8
	sw	a4,-1828(s9)
	addi	a4,s9,-512
	lw	a3,52(a4)
	sw	a3,-1756(s9)
	lw	a3,-328(s9)
	sw	a3,-1840(s9)
	lw	a3,-324(s9)
	sw	a3,84(s10)
	lw	a3,108(a5)
	lw	a4,92(a4)
	sw	a4,596(a3)
	lw	a0,108(a5)
	call	IspJudgeScalerEn
	sw	a0,116(s10)
	bge	a0,zero,.L802
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L910
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC119)
	lw	a1,24(a5)
	li	a4,1500
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC119)
	.align	1
.L912:
	call	printk
	j	.L910
	.align	1
.L786:
	andi	a5,a5,-16
	andi	a2,a2,-16
	li	a7,4096
	sw	a5,48(s1)
	add	a7,s1,a7
	sw	a2,52(s1)
	sw	t1,-1848(a7)
	andi	t1,a3,15
	sw	t1,-1844(a7)
	andi	a3,a3,-16
	add	a5,a5,a6
	sw	a6,40(s1)
	sw	a3,44(s1)
	bge	a0,a5,.L790
	sub	a0,a0,a6
	andi	a0,a0,-16
	sw	a0,48(s1)
	.align	1
.L790:
	add	a2,a2,a3
	bge	a4,a2,.L791
	sub	a4,a4,a3
	andi	a4,a4,-16
	sw	a4,52(s1)
	.align	1
.L791:
	lw	a4,48(s1)
	li	a5,4096
	add	a5,s1,a5
	srai	a4,a4,4
	sw	a4,-1908(a5)
	lw	a4,52(s1)
	srai	a4,a4,4
	sw	a4,-1904(a5)
	j	.L789
	.align	1
.L792:
	bgtu	s10,s11,.L794
	li	a5,2
	div	a5,a4,a5
	mul	a5,a5,a1
	add	a5,a5,a0
	.align	1
.L906:
	add	a5,s8,a5
	sw	a5,-1864(s9)
	j	.L904
	.align	1
.L794:
	addi	a5,s10,-6
	bgtu	a5,s11,.L795
	li	a5,2
	div	a5,a0,a5
	srli	a2,a1,1
	mul	a4,a2,a4
	add	a4,a4,a5
	add	a5,s8,a4
	sw	a5,-1864(s9)
	lw	a5,956(s1)
	addi	a5,a5,15
	andi	a5,a5,-16
	mul	a5,a5,a1
	srli	a5,a5,1
	j	.L911
	.align	1
.L795:
	addi	s10,s10,-4
	bgtu	s10,s11,.L796
	add	a5,a3,a0
	j	.L906
	.align	1
.L796:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a4,a5,.L793
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC118)
	li	a4,1439
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC118)
	call	printk
	j	.L793
	.align	1
.L782:
	li	a0,4096
	add	s9,s1,a0
	addi	a0,a0,-1800
	li	a2,16
	li	a1,0
	add	a0,s1,a0
	sw	zero,-1812(s9)
	call	memset
	addi	a4,s1,768
	addi	a5,s1,896
	lw	a2,56(a5)
	lw	a3,108(a4)
	sw	a2,504(a3)
	lw	a4,108(a4)
	lw	a5,60(a5)
	sw	a5,508(a4)
	lw	a4,-316(s9)
	bnec	a4,1,.L797
	addi	a4,s9,-384
	lw	a3,76(a4)
	sw	a3,-1908(s9)
	lw	a4,80(a4)
	.align	1
.L913:
	sw	a4,-1904(s9)
	li	a3,4096
	lw	a4,20(s4)
	add	a3,s1,a3
	sw	a4,-1868(a3)
	li	a2,1
	addi	a4,s10,-6
	sw	s8,-1864(a3)
	bgtu	a4,a2,.L799
	lw	a4,952(s1)
	addi	a5,a5,15
	andi	a5,a5,-16
	mul	a5,a5,a4
	srli	a5,a5,1
	.align	1
.L905:
	add	a5,a5,s8
	sw	a5,-1860(a3)
	j	.L793
	.align	1
.L797:
	lw	a4,1084(s1)
	sw	a4,-1908(s9)
	lw	a4,1088(s1)
	j	.L913
	.align	1
.L799:
	addi	s10,s10,-2
	bgtu	s10,a2,.L800
	lw	a4,952(s1)
	addi	a5,a5,15
	andi	a5,a5,-16
	mul	a5,a5,a4
	srli	a5,a5,2
	j	.L905
	.align	1
.L800:
	sw	s8,-1860(a3)
	j	.L793
	.align	1
.L802:
	addi	s9,s1,488
	mv	a0,s9
	call	mutex_lock
	lw	a5,468(s1)
	bnec	a5,1,.L804
	lw	a2,464(s1)
	lw	a0,876(s1)
	mv	a1,s8
	call	IspSetGdcParam
	sw	zero,468(s1)
	.align	1
.L804:
	lw	a5,480(s1)
	bnec	a5,1,.L805
	addi	a5,s1,384
	lw	a3,100(a5)
	lw	a2,92(a5)
	lw	a1,88(a5)
	lw	a0,876(s1)
	call	IspSetSharpParam
	lw	a4,876(s1)
	sw	zero,480(s1)
	li	a5,4096
	lw	a4,572(a4)
	add	a5,s1,a5
	sw	a4,-1340(a5)
	.align	1
.L805:
	mv	a0,s9
	li	s9,4096
	call	mutex_unlock
	add	s9,s1,s9
	lw	a5,876(s1)
	lw	a4,-1340(s9)
	mv	a1,s8
	sw	a4,572(a5)
	lw	a0,876(s1)
	call	IspIsGssNewChannel
	sw	a0,-1808(s9)
	lw	a5,788(s1)
	beq	a5,zero,.L806
	li	a1,1
	mv	a0,s1
	call	jpegPrepareWbInfo
	.align	1
.L806:
	lbu	a5,352(s1)
	beq	a5,zero,.L807
	li	a1,65536
	lw	a5,788(s1)
	add	s9,s1,a1
	sb	zero,1204(s9)
	beq	a5,zero,.L809
	lw	a5,820(s1)
	addi	a1,a1,1016
	sw	a5,1176(s9)
	lw	a5,824(s1)
	add	a1,s1,a1
	mv	a0,s1
	sw	a5,1180(s9)
	call	jpegInitRegionDetectLink
	lw	a5,1184(s9)
	beq	a5,zero,.L809
	lbu	a5,1126(s9)
	beq	a5,zero,.L812
	call	ktime_get
	mv	s10,a0
	mv	a0,s1
	mv	s11,a1
	call	jpegSoftTextureRegionLink
	call	ktime_get
	li	a6,69632
	li	a2,1000
	li	a3,0
	add	s9,s1,a6
	call	__divdi3
	li	a2,1000
	sw	a0,-280(s0)
	sw	a1,-276(s0)
	li	a3,0
	mv	a0,s10
	mv	a1,s11
	call	__divdi3
	lw	a5,-280(s0)
	lw	a4,-276(s0)
	sub	a0,a5,a0
	sgtu	a5,a0,a5
	sub	a1,a4,a1
	sub	a1,a1,a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	sw	a0,-1920(s9)
	sw	a1,-1916(s9)
	bgtu	a4,a5,.L812
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,1538
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	li	a3,4096
	add	a3,s1,a3
	lw	a4,-1920(s9)
	lw	a5,-1916(s9)
	lw	a2,-420(a3)
	lw	a1,-416(a3)
	lui	a0,%hi(.LC120)
	addi	a0,a0,%lo(.LC120)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L812:
	addi	a0,s1,784
	sw	a0,-276(s0)
	call	wbYuv_UpdateList
	lw	a0,-276(s0)
	li	a1,0
	call	wbYuv_GetValidBuf
	.align	1
.L809:
	li	a5,65536
	add	a5,s1,a5
	li	a4,256
	sw	a4,1196(a5)
	sw	a4,1200(a5)
	.align	1
.L807:
	lw	a5,788(s1)
	beq	a5,zero,.L814
	li	a1,0
	mv	a0,s1
	call	jpegPrepareWbInfo
	.align	1
.L814:
	li	a5,135168
	lw	a4,880(s1)
	addi	a5,a5,272
	bne	a4,a5,.L815
	li	a5,4096
	add	a5,s1,a5
	li	a4,2
	sw	a4,-1668(a5)
	.align	1
.L816:
	lw	a0,876(s1)
	mv	a1,s8
	call	SetIspRegister
	j	.L818
	.align	1
.L815:
	li	a5,4096
	addi	a3,a5,1617
	beq	a4,a3,.L817
	addi	a5,a5,1587
	bgtu	a4,a5,.L816
	.align	1
.L817:
	lw	a0,876(s1)
	mv	a1,s8
	call	SetIspRegister_old_version
	.align	1
.L818:
	beq	a0,zero,.L819
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L910
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC121)
	lw	a1,24(a5)
	li	a4,1568
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC121)
	j	.L912
	.align	1
.L819:
	lw	a5,20(s3)
	mv	a3,s7
	ori	a5,a5,134
	sw	a5,20(s3)
	lw	a5,28(s3)
	mv	a2,s6
	ori	a5,a5,511
	sw	a5,28(s3)
	li	a1,1
	mv	a0,s1
	li	s9,-2147483648
	sw	s9,4(s3)
	call	jpegEncHeader
	mv	a2,s7
	li	a1,1
	mv	a0,s1
	call	jpegFlushHeaderToVbv
	mv	s8,a0
	bge	a0,zero,.L820
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,3
	bgtu	a4,a5,.L909
	li	a5,4096
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	add	s1,s1,a5
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a5,-420(s1)
	lw	a1,12(a1)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC122)
	li	a4,1594
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC122)
	call	printk
	j	.L909
	.align	1
.L820:
	lhu	a4,1148(s1)
	li	a5,1024
	div	a4,a5,a4
	li	a2,4096
	add	a3,s1,a2
	addi	a2,a2,1634
	sw	a4,-1924(a3)
	lhu	a1,1404(s1)
	div	a5,a5,a1
	li	a1,1073741824
	or	a4,a4,a1
	sw	a5,-1920(a3)
	sw	a5,-1916(a3)
	slli	a5,a5,16
	or	a5,a5,a4
	or	a5,a5,s9
	sw	a5,4(s3)
	lw	a5,880(s1)
	bleu	a5,a2,.L822
	lbu	a5,-216(a3)
	beq	a5,zero,.L823
	lw	a4,1144(s1)
	li	a5,79
	ble	a4,a5,.L824
	.align	1
.L823:
	li	a5,-1073741824
	.align	1
.L825:
	sw	a5,8(s3)
	.align	1
.L822:
	lw	a5,516(s1)
	addi	s11,s1,1660
	beq	a5,zero,.L827
	mv	s10,s11
	li	s9,0
	addi	a0,s1,500
	.align	1
.L828:
	lw	a2,0(s10)
	mv	a1,s9
	sw	a0,-276(s0)
	call	vcuUtil_WriteEncoder0SramVal
	addi	s9,s9,1
	li	a5,128
	lw	a0,-276(s0)
	addi	s10,s10,4
	bne	s9,a5,.L828
	.align	1
.L832:
	lw	a5,1024(s1)
	bbs	a5,0,.L829
	.align	1
.L830:
	lw	a4,920(s1)
	li	a5,65536
	addi	a5,a5,8
	sw	a5,24(a4)
	lw	a5,516(s1)
	bnec	a5,1,.L833
	addi	a5,s1,896
	sw	zero,596(s1)
	sw	s11,528(s1)
	lw	a4,28(a5)
	lw	a3,24(a5)
	lw	a2,20(a5)
	lw	a1,16(a5)
	addi	a0,s1,500
	call	vcuUtil_transformFrameRegInfo
	beq	s8,zero,.L767
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a4,a5,.L910
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC124)
	lw	a1,20(a5)
	li	a4,1699
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC124)
	j	.L912
	.align	1
.L824:
	li	a3,69
	li	a5,1304
	ble	a4,a3,.L825
	li	a5,1292
	j	.L825
	.align	1
.L827:
	mv	a4,s11
	li	a5,0
	li	a2,128
	.align	1
.L831:
	addi	a3,s3,224
	sw	a5,0(a3)
	lw	a1,0(a4)
	addi	a3,s3,228
	addi	a5,a5,1
	sw	a1,0(a3)
	addi	a4,a4,4
	bne	a5,a2,.L831
	j	.L832
	.align	1
.L829:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-420(a5)
	li	a5,2
	bgt	a4,a5,.L830
	lui	s9,%hi(.LC123)
	lw	a0,912(s1)
	addi	a1,s9,%lo(.LC123)
	call	EncAdapterPrintTopVEReg
	lw	a0,912(s1)
	addi	a1,s9,%lo(.LC123)
	call	EncAdapterPrintEncReg
	lw	a0,912(s1)
	addi	a1,s9,%lo(.LC123)
	call	EncAdapterPrintIspReg
	j	.L830
	.align	1
.L833:
	lw	a5,984(s1)
	lw	a0,988(s1)
	lw	a5,24(a5)
	jalr	a5
	bne	a0,zero,.L834
	lui	s3,%hi(.LC125)
	lw	a0,912(s1)
	addi	a1,s3,%lo(.LC125)
	call	EncAdapterPrintTopVEReg
	lw	a0,912(s1)
	addi	a1,s3,%lo(.LC125)
	call	EncAdapterPrintEncReg
	lw	a0,912(s1)
	addi	a1,s3,%lo(.LC125)
	call	EncAdapterPrintIspReg
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L835
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC126)
	lw	a1,24(a5)
	li	a4,1713
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC126)
	call	printk
	.align	1
.L835:
	li	a5,4096
	add	s1,s1,a5
	lw	a5,-224(s1)
	lw	a0,-220(s1)
	lw	a5,20(a5)
	jalr	a5
	j	.L910
	.align	1
.L834:
	li	a4,2
	bnec	a0,2,.L836
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bleu	a4,a5,.L837
	.align	1
.L908:
	li	s8,9
	j	.L767
	.align	1
.L837:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC127)
	li	a4,1719
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC127)
	call	printk
	j	.L908
	.align	1
.L836:
	lw	a5,1024(s1)
	bbc	a5,1,.L838
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-420(a5)
	bgt	a5,a4,.L838
	lui	s8,%hi(.LC128)
	lw	a0,912(s1)
	addi	a1,s8,%lo(.LC128)
	call	EncAdapterPrintTopVEReg
	lw	a0,912(s1)
	addi	a1,s8,%lo(.LC128)
	call	EncAdapterPrintEncReg
	lw	a0,912(s1)
	addi	a1,s8,%lo(.LC128)
	call	EncAdapterPrintIspReg
	.align	1
.L838:
	lw	a5,1004(s1)
	beq	a5,zero,.L839
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sw	a0,8(s4)
	sw	a1,12(s4)
	.align	1
.L839:
	addi	s3,s3,144
	lw	s3,0(s3)
	lw	a4,388(s1)
	lw	a5,384(s1)
	srli	s3,s3,3
	sub	a5,a5,a4
	add	a5,a5,s3
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	sw	a5,-212(s0)
	li	a5,2
	bgtu	a4,a5,.L840
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,1738
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a4,-212(s0)
	lw	a3,388(s1)
	lw	a1,384(s1)
	lui	a0,%hi(.LC3)
	addi	a0,a0,%lo(.LC3)
	mv	a2,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L840:
	lw	a5,920(s1)
	lw	a4,916(s1)
	lw	s3,28(a5)
	lw	a4,16(a4)
	sw	s3,28(a5)
	lw	a5,916(s1)
	sw	a4,16(a5)
	bbc	s3,1,.L841
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L908
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a5,-212(s0)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC129)
	mv	a6,s7
	li	a4,1745
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC129)
	call	printk
	j	.L908
	.align	1
.L841:
	bbc	s3,2,.L843
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L843
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1012)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC130)
	lw	a1,24(a1)
	li	a4,1751
	addi	a3,a3,%lo(.LANCHOR0+1012)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC130)
	call	printk
	.align	1
.L843:
	lw	a5,1004(s1)
	beq	a5,zero,.L844
	li	a2,40
	li	a1,0
	addi	a0,s0,-256
	sw	s3,-260(s0)
	call	memset
	lw	a5,876(s1)
	sw	zero,536(a5)
	lw	a5,876(s1)
	sw	zero,540(a5)
	li	a5,12288
	and	a5,s3,a5
	beq	a5,zero,.L844
	lw	a5,984(s1)
	lw	a0,988(s1)
	lw	a5,16(a5)
	jalr	a5
	li	a2,40
	li	a1,0
	addi	a0,s0,-256
	call	memset
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-224(a5)
	lw	a0,-220(a5)
	lw	a4,112(a4)
	addi	a1,s0,-256
	jalr	a4
	lw	a5,-260(s0)
	bbc	a5,13,.L846
	lw	a4,876(s1)
	li	a3,1
	sw	a3,536(a4)
	.align	1
.L846:
	bbc	a5,12,.L908
	lw	a5,876(s1)
	li	a4,1
	sw	a4,540(a5)
	j	.L908
	.align	1
.L844:
	lw	a5,440(s1)
	bnec	a5,2,.L848
	sw	zero,440(s1)
	.align	1
.L848:
	li	a5,1
	lw	a4,8(s4)
	lw	s2,-212(s0)
	sw	a5,-200(s0)
	lw	a5,12(s4)
	lw	a2,936(s1)
	sw	a4,-208(s0)
	sw	a5,-204(s0)
	add	a4,s6,s2
	sw	s6,-216(s0)
	lbu	a5,996(s1)
	lw	a1,940(s1)
	blt	a4,a2,.L849
	sub	a2,a2,s6
	sub	s2,s2,a2
	bne	a5,zero,.L851
	add	a1,a1,s6
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	ble	s2,zero,.L851
	lw	a1,940(s1)
	mv	a2,s2
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	.align	1
.L851:
	lw	a5,940(s1)
	li	a4,-1
	add	a5,a5,s2
	sb	a4,0(a5)
	lw	a5,940(s1)
	li	a4,-39
	add	a5,a5,s2
	sb	a4,1(a5)
	lbu	a5,996(s1)
	bne	a5,zero,.L854
	lw	a1,940(s1)
	li	a2,2
	add	a1,a1,s2
	.align	1
.L907:
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	.align	1
.L854:
	lw	a5,-212(s0)
	li	a4,4096
	addi	a5,a5,2
	add	a4,s1,a4
	sw	a5,-212(s0)
	slli	a5,a5,3
	sw	a5,-336(a4)
	lw	a0,908(s1)
	addi	a1,s0,-216
	li	s8,0
	call	BitStreamAddOneBitstream
	j	.L767
	.align	1
.L849:
	bne	a5,zero,.L855
	mv	a2,s2
	add	a1,a1,s6
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	.align	1
.L855:
	lw	a4,-212(s0)
	lw	a1,-216(s0)
	lw	a3,936(s1)
	add	a4,a4,a1
	addi	a2,a4,2
	lw	a5,940(s1)
	bgt	a2,a3,.L856
	add	a5,a5,a4
	li	a3,-1
	sb	a3,0(a5)
	lw	a5,940(s1)
	li	a3,-39
	add	a5,a5,a4
	sb	a3,1(a5)
	lbu	a5,996(s1)
	bne	a5,zero,.L854
	lw	a1,940(s1)
	li	a2,2
	add	a1,a1,a4
	j	.L907
	.align	1
.L856:
	add	a5,a5,a3
	li	a4,-1
	sb	a4,-1(a5)
	lw	a5,940(s1)
	li	a4,-39
	sb	a4,0(a5)
	lbu	a5,996(s1)
	bne	a5,zero,.L854
	lw	a5,936(s1)
	lw	a1,940(s1)
	addi	a5,a5,-1
	li	a2,1
	add	a1,a1,a5
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a1,940(s1)
	li	a2,1
	j	.L907
	.size	JpegEncMainFrame, .-JpegEncMainFrame
	.align	1
	.globl	JpegEncFreeThumbBuffer
	.type	JpegEncFreeThumbBuffer, @function
JpegEncFreeThumbBuffer:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	li	a5,4096
	lw	a1,1128(s1)
	add	a5,a0,a5
	lw	a0,-228(a5)
	lw	a2,984(s1)
	lw	a3,988(s1)
	beq	a1,zero,.L915
	sw	a3,-28(s0)
	sw	a2,-24(s0)
	sw	a0,-20(s0)
	call	__EncAdapterMemPfree
	lw	a3,-28(s0)
	lw	a2,-24(s0)
	lw	a0,-20(s0)
	sw	zero,1128(s1)
	.align	1
.L915:
	lw	a1,1132(s1)
	beq	a1,zero,.L916
	li	a5,4096
	add	a5,s1,a5
	lw	a5,92(a5)
	bne	a5,zero,.L916
	sw	a3,-28(s0)
	sw	a2,-24(s0)
	sw	a0,-20(s0)
	call	__EncAdapterMemPfree
	lw	a3,-28(s0)
	lw	a2,-24(s0)
	lw	a0,-20(s0)
	sw	zero,1132(s1)
	.align	1
.L916:
	lw	a1,1104(s1)
	beq	a1,zero,.L914
	call	__EncAdapterMemPfree
	sw	zero,1104(s1)
	sw	zero,1112(s1)
	.align	1
.L914:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	JpegEncFreeThumbBuffer, .-JpegEncFreeThumbBuffer
	.align	1
	.globl	JpegUnInit
	.type	JpegUnInit, @function
JpegUnInit:
	beq	a0,zero,.L984
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	li	a5,4096
	add	a5,a0,a5
	lw	s3,984(a0)
	lw	s4,988(a0)
	mv	s1,a0
	lw	s2,-228(a5)
	call	JpegEncFreeThumbBuffer
	lw	a0,876(s1)
	beq	a0,zero,.L931
	call	IspDestroy
	sw	zero,876(s1)
	.align	1
.L931:
	lw	a0,908(s1)
	beq	a0,zero,.L932
	call	BitStreamDestroy
	sw	zero,908(s1)
	.align	1
.L932:
	li	a5,4096
	add	a5,s1,a5
	lbu	a4,-292(a5)
	beq	a4,zero,.L933
	lw	a4,984(s1)
	lbu	a1,-276(a5)
	lw	a4,108(a4)
	lw	a0,988(s1)
	jalr	a4
	.align	1
.L933:
	li	s5,4096
	addi	a0,s5,-272
	add	a0,s1,a0
	add	s5,s1,s5
	call	procInfo_DestroyMem
	lw	a1,-244(s5)
	beq	a1,zero,.L934
	mv	a3,s4
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
	sw	zero,-244(s5)
	.align	1
.L934:
	li	s5,4096
	add	s5,s1,s5
	lw	a1,-252(s5)
	beq	a1,zero,.L935
	mv	a3,s4
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
	sw	zero,-252(s5)
	.align	1
.L935:
	li	s5,4096
	add	s5,s1,s5
	lw	a1,-212(s5)
	beq	a1,zero,.L936
	mv	a3,s4
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
	sw	zero,-212(s5)
	.align	1
.L936:
	lw	a1,900(s1)
	beq	a1,zero,.L937
	mv	a3,s4
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPfree
	sw	zero,900(s1)
	.align	1
.L937:
	addi	a0,s1,784
	call	wbYuv_Destroy
	lw	a0,532(s1)
	beq	a0,zero,.L938
	call	vcsDestroy
	.align	1
.L938:
	addi	a0,s1,500
	mv	a3,s4
	mv	a2,s3
	mv	a1,s2
	call	vcuUtil_ReleaseRegBuf
	lw	a0,464(s1)
	beq	a0,zero,.L939
	call	kfree
	sw	zero,464(s1)
	.align	1
.L939:
	lw	a0,472(s1)
	beq	a0,zero,.L940
	call	kfree
	sw	zero,472(s1)
	.align	1
.L940:
	lw	a0,476(s1)
	beq	a0,zero,.L941
	call	kfree
	sw	zero,476(s1)
	.align	1
.L941:
	lw	a0,720(s1)
	beq	a0,zero,.L942
	call	kfree
	sw	zero,720(s1)
	.align	1
.L942:
	li	a5,4096
	add	s1,s1,a5
	lw	a0,-1336(s1)
	beq	a0,zero,.L930
	call	UnInitExif
	.align	1
.L930:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	li	a0,0
	addi	sp,sp,32
	jr	ra
	.align	1
.L984:
	li	a0,0
	ret
	.size	JpegUnInit, .-JpegUnInit
	.section	.rodata.str1.4
	.align	2
.LC131:
	.string	"VENC_IndexParamColorFormat: %d"
	.align	2
.LC132:
	.string	"VENC_IndexParamOutputFormat: %d"
	.align	2
.LC133:
	.string	"%s: %s <%s:%u>: display_width divided by thumbWidth more than 32 times limit\n"
	.align	2
.LC134:
	.string	"%s: %s <%s:%u>: display_height divided by thumbHeight more than 32 times limit\n"
	.align	2
.LC135:
	.string	"%s: %s <%s:%u>: bEnableThumb = %d, bOnlyExif = %d, thumbW = %d, thumbH = %d\n"
	.align	2
.LC136:
	.string	"%s: %s <%s:%u>: recreate bitstream, cur_vbv_size = %d, old_vbv_size = %d\n"
	.align	2
.LC137:
	.string	"%s: %s <%s:%u>: \033[40;31mBitStreamCreate failed, vbv_size = %d\033[0m\n"
	.align	2
.LC138:
	.string	"%s: %s <%s:%u>: VENC_IndexParamSetVbvBuf: setvbv_enable= %d,set vbvbuf is %p\n"
	.align	2
.LC139:
	.string	"the set mjpeg bitRate is %d\n"
	.align	2
.LC140:
	.string	"%s: %s <%s:%u>: VENC_IndexParamSetBitRateRange: nMinQuality should be in the range [10,100]\n"
	.align	2
.LC141:
	.string	"%s: %s <%s:%u>: VENC_IndexParamSetBitRateRange: nMaxQuality should be in the range [10,100]\n"
	.align	2
.LC142:
	.string	"%s: %s <%s:%u>: VENC_IndexParamSetBitRateRange: nMinQuality can not be larger than nMaxQuality\n"
	.align	2
.LC143:
	.string	"%s: %s <%s:%u>: VENC_IndexParamSetBitRateRange: nQualityTh can not be out of [%d,%d]\n"
	.align	2
.LC144:
	.string	"the set mjpeg bitRate_max is %d, bitRate_min is %d,\n"
	.align	2
.LC145:
	.string	"set frameRate: frameRate=%d...\n"
	.align	2
.LC146:
	.string	"%s: %s <%s:%u>: the set jpeg proc enable is :%d, proc info update freq:%d\n\n"
	.align	2
.LC147:
	.string	"%s: %s <%s:%u>: \033[40;31mthe jpeg set channel num is %d, is bigger than max num %d\n\033[0m\n"
	.align	2
.LC148:
	.string	"the set jpeg encoder channel is :%d\n"
	.align	2
.LC149:
	.string	"%s: %s <%s:%u>: \033[40;31mthe current encoder version do not support overlay\n\033[0m\n"
	.align	2
.LC150:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set overlay num[%d] is large than MAX_OVERLAY_SIZE[%d]\n\033[0m\n"
	.align	2
.LC151:
	.string	"%s: %s <%s:%u>: \033[40;31mpEnc->pOverlayBlkVir == NULL\033[0m\n"
	.align	2
.LC152:
	.string	"%s: %s <%s:%u>: OverlayBufSize:%d\n"
	.align	2
.LC153:
	.string	"%s: %s <%s:%u>: \033[40;31mjpegCtx->pOverlayHeaderVir == NULL\033[0m\n"
	.align	2
.LC154:
	.string	"%s: %s <%s:%u>: OverlayHeaderSize:%d\n"
	.align	2
.LC155:
	.string	"jpegCtx->nDstHeight = %d"
	.align	2
.LC156:
	.string	"%s: %s <%s:%u>: InvertFlagBufSize:%d\n"
	.align	2
.LC157:
	.string	"blk_num:%d, argb_type:%d, nOverlayBufSize:%d, pOverlayBlkVir:%p, pOverlayHeaderVir:%p, head_size:%d\n"
	.align	2
.LC158:
	.string	"%s: %s <%s:%u>: ROI:bEnable=%d, num=%d\n"
	.align	2
.LC159:
	.string	"%s: %s <%s:%u>: sRect[%d]:nTop=%d, nLeft=%d, nWidth=%d, nHeight=%d\n"
	.align	2
.LC160:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC failed, size = %d\033[0m\n"
	.align	2
.LC161:
	.string	"%s: %s <%s:%u>: The crop function is incompatible with the scaler function,crop is preferred.\n"
	.align	2
.LC162:
	.string	"%s: %s <%s:%u>: nDstWidth:%d, nDstHeight:%d\n"
	.align	2
.LC166:
	.string	"%s: %s <%s:%u>: set rot angle: p_enc->rot_angle = %d...\n\n"
	.align	2
.LC167:
	.string	"%s: %s <%s:%u>: VENC_IndexParamInsertData: param is NULL!\n"
	.align	2
.LC168:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamInsertData: invalid input params! %d,%p,%d\033[0m\n"
	.align	2
.LC169:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamRegionDetectLinkParam: param is NULL!\033[0m\n"
	.align	2
.LC170:
	.string	"%s: %s <%s:%u>: F%d jpeg do not support this %d indexType\n"
	.section	.srodata.cst4
	.align	2
.LC163:
	.word	1151336448
	.align	2
.LC164:
	.word	1056964608
	.align	2
.LC165:
	.word	1144258560
	.text
	.align	1
	.globl	JpegSetParameter
	.type	JpegSetParameter, @function
JpegSetParameter:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s3,44(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	li	a5,1026
	mv	s1,a0
	mv	s3,a2
	beq	a1,a5,.L988
	mv	s2,a1
	bgt	a1,a5,.L989
	li	a5,23
	bgt	a1,a5,.L990
	bge	a1,zero,.L991
	.align	1
.L992:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L1155
	li	a4,4096
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	add	s1,s1,a4
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC170)
	lw	a5,-420(s1)
	lw	a1,20(a1)
	mv	a6,s2
	addi	a4,a4,94
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC170)
	j	.L1158
	.align	1
.L1025:
	addi	a5,s2,-1297
	li	a4,14
	bgtu	a5,a4,.L992
	lui	a4,%hi(.L1001)
	addi	a4,a4,%lo(.L1001)
	lea.w	a5,a4,a5
	lw	a5,0(a5)
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L1001:
	.word	.L1005
	.word	.L1004
	.word	.L1003
	.word	.L1002
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L1116
	.word	.L1116
	.word	.L1116
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L1116
	.text
	.align	1
.L991:
	bgtu	a1,a5,.L992
	lui	a5,%hi(.L1014)
	addi	a5,a5,%lo(.L1014)
	lea.w	a5,a5,a1
	lw	a5,0(a5)
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L1014:
	.word	.L1021
	.word	.L1020
	.word	.L992
	.word	.L992
	.word	.L1019
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L1018
	.word	.L1017
	.word	.L992
	.word	.L1016
	.word	.L1015
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L1013
	.text
	.align	1
.L990:
	li	a5,269
	beq	a1,a5,.L1022
	addi	a5,a1,-512
	li	a4,7
	bgtu	a5,a4,.L992
	lui	a4,%hi(.L1007)
	addi	a4,a4,%lo(.L1007)
	lea.w	a5,a4,a5
	lw	a5,0(a5)
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L1007:
	.word	.L1012
	.word	.L1011
	.word	.L1010
	.word	.L1009
	.word	.L992
	.word	.L1008
	.word	.L992
	.word	.L1006
	.text
	.align	1
.L989:
	li	a5,1311
	bgt	a1,a5,.L1024
	li	a5,1296
	bgt	a1,a5,.L1025
	li	a5,1283
	beq	a1,a5,.L1026
	bgt	a1,a5,.L1027
	li	a5,1027
	beq	a1,a5,.L1028
	li	a5,1028
	bne	a1,a5,.L992
	li	a5,135168
	lw	a4,880(a0)
	addi	a5,a5,15
	bgtu	a4,a5,.L1067
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L1155
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC149)
	lw	a1,24(a5)
	addi	a4,a4,-266
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC149)
	.align	1
.L1157:
	call	printk
	j	.L1155
	.align	1
.L1027:
	li	a5,1285
	bne	a1,a5,.L992
	li	s2,4096
	addi	a0,s2,-200
	mv	a1,s3
	li	a2,284
	add	a0,s1,a0
	call	memcpy
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	add	a5,s1,s2
	li	a4,3
	lw	s6,-196(a5)
	bgtu	a3,a4,.L1091
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC158)
	lw	a5,-200(a5)
	lw	a1,12(a1)
	mv	a6,s6
	addi	a4,s2,-113
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC158)
	call	printk
	.align	1
.L1091:
	li	a5,4096
	addi	a5,a5,-192
	lui	s4,%hi(.LANCHOR0+1032)
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	add	s1,s1,a5
	li	s2,0
	li	s7,3
	addi	s4,s4,%lo(.LANCHOR0+1032)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LC0)
	lui	s9,%hi(.LC159)
	.align	1
.L1092:
	bge	s2,s6,.L1116
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	bgtu	a5,s7,.L1093
	lw	a5,12(s1)
	lw	a6,4(s1)
	sw	a5,4(sp)
	lw	a5,8(s1)
	li	a4,4096
	sw	a5,0(sp)
	lw	a7,0(s1)
	lw	a1,12(s5)
	mv	a5,s2
	addi	a4,a4,-110
	mv	a3,s4
	addi	a2,s8,%lo(.LC0)
	addi	a0,s9,%lo(.LC159)
	call	printk
	.align	1
.L1093:
	addi	s2,s2,1
	addi	s1,s1,16
	j	.L1092
	.align	1
.L1024:
	addi	a5,a1,-1325
	li	a4,15
	bgtu	a5,a4,.L992
	lui	a4,%hi(.L994)
	addi	a4,a4,%lo(.L994)
	lea.w	a5,a4,a5
	lw	a5,0(a5)
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L994:
	.word	.L999
	.word	.L992
	.word	.L998
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L997
	.word	.L996
	.word	.L992
	.word	.L995
	.word	.L992
	.word	.L992
	.word	.L992
	.word	.L993
	.text
	.align	1
.L1018:
	lw	a5,0(a2)
	sw	a5,972(a0)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bleu	a4,a5,.L1032
	.align	1
.L1116:
	li	s2,0
	j	.L1000
	.align	1
.L1032:
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-441
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC131)
	lw	a1,972(s1)
	addi	a0,a0,%lo(.LC131)
	.align	1
.L1165:
	call	PRINTK_FLOAT
	j	.L1161
	.align	1
.L1017:
	lw	a5,0(a2)
	sw	a5,976(a0)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L1116
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-436
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC132)
	lw	a1,976(s1)
	addi	a0,a0,%lo(.LC132)
	j	.L1165
	.align	1
.L1011:
	li	s2,4096
	addi	a0,s2,-1328
	li	a2,832
	mv	a1,s3
	add	a0,s1,a0
	call	memcpy
	add	a5,s1,s2
	lw	a3,-1176(a5)
	sw	zero,-440(a5)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	beq	a3,zero,.L1034
	lw	a4,-1172(a5)
	bne	a4,zero,.L1035
	.align	1
.L1034:
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	zero,-496(a5)
	sw	a4,-440(a5)
	.align	1
.L1036:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,3
	bgtu	a4,a5,.L1042
	li	a4,4096
	add	a5,s1,a4
	addi	a3,a5,-1280
	lw	a2,108(a3)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,-512
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a2,0(sp)
	lui	a0,%hi(.LC135)
	lw	a7,104(a3)
	lw	a6,72(a5)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lw	a5,16(a5)
	lw	a1,12(a1)
	addi	a4,a4,-409
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC135)
	call	printk
	.align	1
.L1042:
	mv	a0,s1
	call	jpegPrepareThumbInfo
	j	.L1116
	.align	1
.L1035:
	li	a2,1
	sw	a2,-496(a5)
	lw	a5,460(s1)
	beqc	a5,90,.L1037
	li	a2,270
	bne	a5,a2,.L1038
	.align	1
.L1037:
	li	a5,4096
	add	a5,s1,a5
	sw	a3,-1172(a5)
	sw	a4,-1176(a5)
	.align	1
.L1038:
	li	a4,4096
	add	a5,s1,a4
	lw	a5,-1176(a5)
	lw	a3,1060(s1)
	slli	a5,a5,5
	bgeu	a5,a3,.L1039
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a3,a5,.L1040
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC133)
	lw	a1,20(a5)
	addi	a4,a4,-417
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC133)
	call	printk
	.align	1
.L1040:
	lw	a5,1060(s1)
	li	a4,4096
	srli	a5,a5,5
	addi	a5,a5,15
	add	a4,s1,a4
	andi	a5,a5,-16
	sw	a5,-1176(a4)
	.align	1
.L1039:
	li	a4,4096
	add	a5,s1,a4
	lw	a5,-1172(a5)
	lw	a3,1064(s1)
	slli	a5,a5,5
	bgeu	a5,a3,.L1036
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a3,a5,.L1041
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC134)
	lw	a1,20(a5)
	addi	a4,a4,-413
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC134)
	call	printk
	.align	1
.L1041:
	lw	a5,1064(s1)
	li	a4,4096
	srli	a5,a5,5
	addi	a5,a5,15
	add	a4,s1,a4
	andi	a5,a5,-16
	sw	a5,-1172(a4)
	j	.L1036
	.align	1
.L1012:
	lw	a5,0(s3)
	li	a4,99
	ble	a5,a4,.L1043
	sw	a4,1144(s1)
	j	.L1116
	.align	1
.L1043:
	li	a4,9
	ble	a5,a4,.L1044
	.align	1
.L1167:
	sw	a5,1144(s1)
	j	.L1116
	.align	1
.L1044:
	li	a5,10
	j	.L1167
	.align	1
.L1016:
	li	a4,4096
	add	a5,a0,a4
	lw	a5,-436(a5)
	lw	s2,0(a2)
	beq	a5,zero,.L1045
	beq	a5,s2,.L1045
	lw	a3,908(a0)
	beq	a3,zero,.L1045
	lui	a3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a1,%lo(CDC_GLOBAL_LOG_LEVEL)(a3)
	li	a2,3
	mv	s5,a3
	bgtu	a1,a2,.L1046
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC136)
	lw	a1,12(a1)
	mv	a6,s2
	addi	a4,a4,-385
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC136)
	call	printk
	.align	1
.L1046:
	lw	a0,908(s1)
	li	s4,4096
	call	BitStreamDestroy
	add	a3,s1,s4
	lw	a5,988(s1)
	lw	a4,984(s1)
	lw	a3,-228(a3)
	lw	a1,1068(s1)
	lbu	a0,996(s1)
	mv	a2,s2
	call	BitStreamCreate
	sw	a0,908(s1)
	bne	a0,zero,.L1045
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,6
	bleu	a4,a5,.L1047
	.align	1
.L1155:
	li	s2,-1
	j	.L1000
	.align	1
.L1047:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC137)
	mv	a5,s2
	addi	a4,s4,-378
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC137)
	call	printk
	j	.L1155
	.align	1
.L1045:
	li	a5,4096
	add	s1,s1,a5
	sw	s2,-436(s1)
	j	.L1116
	.align	1
.L1015:
	li	a2,16
	mv	a1,s3
	addi	a0,a0,1068
	call	memcpy
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	bgtu	a4,a5,.L1116
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a6,1076(s1)
	lw	a5,1068(s1)
	lw	a1,12(a1)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC138)
	addi	a4,a4,-367
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC138)
	call	printk
	j	.L1116
	.align	1
.L1010:
	lw	a4,0(s3)
	li	a5,4096
	add	s1,s1,a5
	sw	a4,-428(s1)
	j	.L1116
	.align	1
.L1021:
	lw	a5,0(a2)
	li	a4,4096
	add	s3,a0,a4
	sw	a5,-408(s3)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a3,a5,.L1048
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-357
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a1,-408(s3)
	lui	a0,%hi(.LC139)
	addi	a0,a0,%lo(.LC139)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L1048:
	li	a5,4096
	add	s1,s1,a5
	lw	a5,-408(s1)
	ble	a5,zero,.L1116
	li	a5,1
	sw	a5,-412(s1)
	.align	1
.L1000:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	lw	s10,16(sp)
	mv	a0,s2
	lw	s2,48(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L1006:
	li	s4,4096
	addi	a0,s4,-396
	li	a2,40
	mv	a1,s3
	add	a0,s1,a0
	call	memcpy
	add	a4,s1,s4
	lw	a5,-364(a4)
	li	a3,90
	addi	a5,a5,-10
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	bleu	a5,a3,.L1050
	li	a5,10
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	sw	a5,-364(a4)
	li	a5,5
	bgtu	a3,a5,.L1050
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC140)
	lw	a1,20(a5)
	addi	a4,s4,-345
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC140)
	call	printk
	.align	1
.L1050:
	li	a4,4096
	add	a3,s1,a4
	lw	a5,-360(a3)
	li	a2,90
	addi	a5,a5,-10
	bleu	a5,a2,.L1053
	li	a5,100
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	sw	a5,-360(a3)
	li	a5,5
	bgtu	a2,a5,.L1053
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC141)
	lw	a1,20(a5)
	addi	a4,a4,-340
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC141)
	call	printk
	.align	1
.L1053:
	li	a4,4096
	add	a5,s1,a4
	lw	a3,-364(a5)
	lw	a2,-360(a5)
	ble	a3,a2,.L1056
	lw	a1,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	sw	a2,-364(a5)
	sw	a3,-360(a5)
	li	a5,5
	bgtu	a1,a5,.L1056
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC142)
	lw	a1,20(a5)
	addi	a4,a4,-333
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC142)
	call	printk
	.align	1
.L1056:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-384(a4)
	lw	a5,-364(a4)
	lw	a6,-360(a4)
	blt	a3,a5,.L1058
	ble	a3,a6,.L1059
	.align	1
.L1058:
	li	a2,85
	sub	a4,a6,a5
	mul	a4,a4,a2
	li	a2,100
	li	a3,4096
	div	a4,a4,a2
	add	a3,s1,a3
	add	a4,a4,a5
	bge	a4,a5,.L1060
	mv	a4,a5
	.align	1
.L1060:
	ble	a4,a6,.L1061
	mv	a4,a6
	.align	1
.L1061:
	sw	a4,-384(a3)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,5
	bgtu	a3,a4,.L1059
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC143)
	lw	a1,20(a1)
	addi	a4,a4,-327
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC143)
	call	printk
	.align	1
.L1059:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L1116
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	s2,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a2,a2,%lo(.LC0)
	addi	a4,s2,-324
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a0,a0,%lo(.LC2)
	call	printk
	add	s1,s1,s2
	lw	a2,-396(s1)
	lui	a0,%hi(.LC144)
	mv	a1,a2
	addi	a0,a0,%lo(.LC144)
	call	PRINTK_FLOAT
	.align	1
.L1161:
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	j	.L1116
	.align	1
.L1020:
	lw	a5,0(a2)
	li	a4,4096
	add	s1,a0,a4
	sw	a5,-332(s1)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a3,a5,.L1116
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-317
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC145)
	lw	a1,-332(s1)
	addi	a0,a0,%lo(.LC145)
	j	.L1165
	.align	1
.L1009:
	lw	a4,4(s3)
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-320(a5)
	lw	a3,0(s3)
	bnec	a3,5,.L1063
	bnec	a4,8,.L1064
	li	a4,1
	.align	1
.L1166:
	sw	a4,-324(a5)
	j	.L1116
	.align	1
.L1063:
	bnec	a3,8,.L1064
	bnec	a4,5,.L1064
	li	a4,2
	j	.L1166
	.align	1
.L1064:
	li	a5,4096
	add	s1,s1,a5
	sw	zero,-324(s1)
	j	.L1116
	.align	1
.L1028:
	li	s2,4096
	addi	a0,s2,-292
	li	a2,16
	mv	a1,s3
	add	a0,s1,a0
	call	memcpy
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	bgtu	a4,a5,.L1065
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	add	a5,s1,s2
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a6,-288(a5)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC146)
	lbu	a5,-292(a5)
	lw	a1,12(a1)
	addi	a4,s2,-298
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC146)
	call	printk
	.align	1
.L1065:
	li	a0,4096
	add	a5,s1,a0
	lbu	a5,-292(a5)
	beq	a5,zero,.L1116
	addi	a0,a0,-272
	add	a0,s1,a0
	call	procInfo_initMem
	j	.L1116
	.align	1
.L988:
	lw	a5,0(a2)
	li	a4,4096
	add	a3,a0,a4
	sw	a5,-276(a3)
	li	a3,16
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	li	s2,0
	bleu	a5,a3,.L1066
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a3,6
	li	s2,-1
	bgtu	a2,a3,.L1066
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC147)
	lw	a1,24(a1)
	li	a6,16
	addi	a4,a4,-285
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC147)
	call	printk
	.align	1
.L1066:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L1000
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	s3,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,s3,-280
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	add	s1,s1,s3
	lw	a1,-276(s1)
	lui	a0,%hi(.LC148)
	addi	a0,a0,%lo(.LC148)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	j	.L1000
	.align	1
.L1008:
	lw	a4,0(s3)
	li	a5,4096
	add	s1,s1,a5
	sw	a4,-424(s1)
	j	.L1116
	.align	1
.L1067:
	lbu	a5,0(a2)
	li	a4,64
	bleu	a5,a4,.L1069
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L1155
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC150)
	lw	a1,24(a1)
	li	a6,64
	addi	a4,a4,-259
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC150)
	.align	1
.L1158:
	call	printk
	j	.L1155
	.align	1
.L1069:
	li	s5,4096
	add	a5,a0,s5
	addi	s5,s5,108
	add	s5,a0,s5
	lw	s6,984(a0)
	lw	s7,988(a0)
	mv	a0,s5
	lw	s4,-228(a5)
	call	mutex_lock
	lbu	a2,0(s3)
	addi	a3,s3,32
	li	s8,0
	li	a5,0
	.align	1
.L1070:
	bne	a2,a5,.L1071
	li	s9,4096
	add	s9,s1,s9
	lw	a5,-232(s9)
	lw	a1,-244(s9)
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	bltu	a5,s8,.L1072
	bne	a1,zero,.L1074
	.align	1
.L1073:
	li	s9,4096
	add	a1,s8,s9
	mv	a3,s7
	add	s8,s1,s9
	mv	a2,s6
	mv	a0,s4
	sw	a1,-232(s8)
	call	__EncAdapterMemPalloc
	sw	a0,-244(s8)
	mv	a1,a0
	bne	a0,zero,.L1075
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L1088
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC151)
	lw	a1,24(a5)
	addi	a4,s9,-220
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC151)
	.align	1
.L1160:
	call	printk
	.align	1
.L1088:
	mv	a0,s5
	call	mutex_unlock
	j	.L1155
	.align	1
.L1071:
	lw	a4,0(a3)
	addi	a5,a5,1
	addi	a4,a4,255
	andi	a4,a4,-256
	add	s8,s8,a4
	andi	a5,a5,0xff
	addi	a3,a3,40
	j	.L1070
	.align	1
.L1072:
	beq	a1,zero,.L1073
	mv	a3,s7
	mv	a2,s6
	mv	a0,s4
	call	__EncAdapterMemPfree
	sw	zero,-244(s9)
	j	.L1073
	.align	1
.L1075:
	lw	a2,-232(s8)
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a1,-244(s8)
	mv	a0,s4
	call	__EncAdapterMemGetPhysicAddress
	lw	a4,408(s8)
	lw	a5,-232(s8)
	srli	a0,a0,8
	add	a4,a4,a5
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	sw	a4,408(s8)
	sw	a0,-240(s8)
	li	a4,3
	bgtu	a3,a4,.L1074
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC152)
	lw	a1,12(a1)
	addi	a4,s9,-211
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC152)
	call	printk
	.align	1
.L1074:
	li	s10,4096
	add	s8,s1,s10
	lw	a5,-252(s8)
	bne	a5,zero,.L1079
	li	a5,1024
	li	a1,1024
	mv	a3,s7
	mv	a2,s6
	mv	a0,s4
	sw	a5,-236(s8)
	call	__EncAdapterMemPalloc
	sw	a0,-252(s8)
	mv	a1,a0
	bne	a0,zero,.L1080
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L1088
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a4,s10,-200
	.align	1
.L1159:
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC153)
	lw	a1,24(a5)
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC153)
	j	.L1160
	.align	1
.L1080:
	lw	a2,-236(s8)
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a1,-252(s8)
	mv	a0,s4
	call	__EncAdapterMemGetPhysicAddress
	lw	a3,408(s8)
	lw	a5,-236(s8)
	srli	a0,a0,8
	add	a3,a3,a5
	sw	a3,408(s8)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,3
	sw	a0,-248(s8)
	bgtu	a3,a4,.L1079
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC154)
	lw	a1,12(a1)
	addi	a4,s10,-191
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC154)
	call	printk
	.align	1
.L1079:
	li	a4,4096
	add	a5,s1,a4
	lw	a5,-212(a5)
	bne	a5,zero,.L1084
	lw	a5,964(s1)
	beq	a5,zero,.L1084
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a3,a5,.L1086
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-187
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a1,964(s1)
	lui	a0,%hi(.LC155)
	addi	a0,a0,%lo(.LC155)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L1086:
	lw	a1,964(s1)
	li	s9,4096
	addi	a1,a1,15
	srli	a1,a1,4
	slli	a1,a1,5
	add	s8,s1,s9
	mv	a3,s7
	mv	a2,s6
	mv	a0,s4
	sw	a1,-204(s8)
	call	__EncAdapterMemPalloc
	sw	a0,-212(s8)
	mv	a1,a0
	bne	a0,zero,.L1087
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L1088
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a4,s9,-181
	j	.L1159
	.align	1
.L1087:
	lw	a2,-204(s8)
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a1,-212(s8)
	mv	a0,s4
	call	__EncAdapterMemGetPhysicAddress
	lw	a3,408(s8)
	lw	a5,-204(s8)
	srli	a0,a0,8
	add	a3,a3,a5
	sw	a3,408(s8)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,3
	sw	a0,-208(s8)
	bgtu	a3,a4,.L1084
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC156)
	lw	a1,12(a1)
	addi	a4,s9,-171
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC156)
	call	printk
	.align	1
.L1084:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L1089
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	s2,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,s2,-168
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	add	a3,s1,s2
	addi	a3,a3,-256
	lw	a6,20(a3)
	lw	a5,4(a3)
	lw	a4,12(a3)
	lw	a2,4(s3)
	lw	a3,24(a3)
	lbu	a1,0(s3)
	lui	a0,%hi(.LC157)
	addi	a0,a0,%lo(.LC157)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L1089:
	li	a0,4096
	add	a5,s1,a0
	lw	a4,-248(a5)
	addi	s6,a5,-256
	addi	a5,a5,-1792
	sw	a4,48(a5)
	lw	a4,16(s6)
	addi	a0,a0,-1912
	sw	a4,52(a5)
	lw	a4,48(s6)
	mv	a1,s3
	sw	a4,100(a5)
	lw	a4,24(s6)
	lw	a3,12(s6)
	lw	a2,4(s6)
	add	a0,s1,a0
	call	UpdateIspOverlayInfo
	mv	s2,a0
	bge	a0,zero,.L1090
	.align	1
.L1156:
	mv	a0,s5
	call	mutex_unlock
	j	.L1000
	.align	1
.L1090:
	lw	a2,24(s6)
	lw	a1,12(s6)
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a2,20(s6)
	lw	a1,4(s6)
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	j	.L1156
	.align	1
.L1026:
	li	a2,112
	mv	a1,s3
	addi	a0,a0,948
	call	memcpy
	mv	a0,s1
	call	jpegInitSize
	li	a5,4096
	add	a5,s1,a5
	mv	a0,s1
	sw	zero,-496(a5)
	sw	zero,-440(a5)
	call	JpegEncFreeThumbBuffer
	j	.L1116
	.align	1
.L1013:
	lw	a4,0(a2)
	li	a5,4096
	add	s1,a0,a5
	sw	a4,-460(s1)
	j	.L1116
	.align	1
.L1005:
	addi	s4,s1,488
	mv	a0,s4
	call	mutex_lock
	lw	a5,464(s1)
	bne	a5,zero,.L1095
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,32(a5)
	li	s2,4096
	addi	a1,s2,-576
	call	kmem_cache_alloc
	sw	a0,464(s1)
	bne	a0,zero,.L1096
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L1116
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC160)
	lw	a1,24(a1)
	li	a5,252
	addi	a4,s2,-88
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC160)
	.align	1
.L1162:
	call	printk
	j	.L1116
	.align	1
.L1096:
	li	a2,252
	li	a1,0
	add	s2,s1,s2
	call	memset
	lw	a5,412(s2)
	addi	a5,a5,252
	sw	a5,412(s2)
	.align	1
.L1095:
	lw	a0,464(s1)
	li	a2,252
	mv	a1,s3
	call	memcpy
	li	a5,1
	sw	a5,468(s1)
	.align	1
.L1163:
	mv	a0,s4
	call	mutex_unlock
	j	.L1116
	.align	1
.L1004:
	addi	s4,s1,488
	mv	a0,s4
	call	mutex_lock
	lw	a5,472(s1)
	bne	a5,zero,.L1097
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,28(a5)
	li	s2,4096
	addi	a1,s2,-576
	call	kmem_cache_alloc
	sw	a0,472(s1)
	bne	a0,zero,.L1098
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L1163
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a5,126
	addi	a4,s2,-64
	.align	1
.L1168:
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC160)
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC160)
	call	printk
	j	.L1163
	.align	1
.L1098:
	li	a2,126
	li	a1,0
	add	s2,s1,s2
	call	memset
	lw	a5,412(s2)
	addi	a5,a5,126
	sw	a5,412(s2)
	.align	1
.L1097:
	lw	a5,476(s1)
	bne	a5,zero,.L1100
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	lw	a0,32(a5)
	li	s2,4096
	addi	a1,s2,-576
	call	kmem_cache_alloc
	sw	a0,476(s1)
	bne	a0,zero,.L1101
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L1163
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a5,240
	addi	a4,s2,-51
	j	.L1168
	.align	1
.L1101:
	li	a2,240
	li	a1,0
	add	s2,s1,s2
	call	memset
	lw	a5,412(s2)
	addi	a5,a5,240
	sw	a5,412(s2)
	.align	1
.L1100:
	lw	a0,472(s1)
	li	a2,126
	mv	a1,s3
	call	memcpy
	lw	a0,476(s1)
	li	a2,240
	addi	a1,s3,126
	call	memcpy
	li	a5,1
	sw	a5,480(s1)
	j	.L1163
	.align	1
.L1002:
	lw	a5,0(s3)
	sw	a5,484(s1)
	li	a5,1
	sw	a5,480(s1)
	j	.L1116
	.align	1
.L1003:
	lw	a5,0(s3)
	addi	s2,s1,784
	beq	a5,zero,.L1103
	li	s5,4096
	add	a3,s1,s5
	lw	a4,-228(a3)
	sw	zero,-496(a3)
	addi	a5,s1,768
	sw	a4,92(a5)
	lw	a4,-224(a3)
	li	a2,16
	sw	a4,96(a5)
	lw	a4,-220(a3)
	addi	a1,s3,12
	sw	a4,100(a5)
	lw	a4,4(s3)
	addi	a0,s1,804
	sw	a4,24(a5)
	lw	a4,28(s3)
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	sw	a4,28(a5)
	lw	a4,8(s3)
	sw	a4,32(a5)
	call	memcpy
	lw	a5,8(s3)
	beq	a5,zero,.L1104
	lw	a5,28(s3)
	beq	a5,zero,.L1104
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,3
	bgtu	a4,a5,.L1105
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC161)
	lw	a1,12(a5)
	addi	a4,s5,-13
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC161)
	call	printk
	.align	1
.L1105:
	sw	zero,28(s3)
	.align	1
.L1104:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,3
	bgtu	a4,a5,.L1106
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC162)
	lw	a6,964(s1)
	lw	a5,960(s1)
	lw	a1,12(a1)
	addi	a4,a4,-10
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC162)
	call	printk
	.align	1
.L1106:
	addi	a5,s1,896
	lw	a2,68(a5)
	lw	a1,64(a5)
	mv	a0,s2
	call	wbYuv_InitMem
	addi	a5,s1,768
	lw	a0,52(a5)
	li	s2,65536
	add	s2,s1,s2
	sw	a0,1176(s2)
	lw	s3,56(a5)
	li	a5,1280
	sw	s3,1180(s2)
	bleu	a0,a5,.L1107
	call	__floatunsisf
	lui	a5,%hi(.LC163)
	lw	a1,%lo(.LC163)(a5)
	call	__divsf3
	lui	a5,%hi(.LC164)
	lw	a1,%lo(.LC164)(a5)
	call	__addsf3
	call	__fixsfsi
	sw	a0,1164(s2)
	bgt	a0,zero,.L1108
	li	a0,1
	.align	1
.L1108:
	li	a5,4
	ble	a0,a5,.L1109
	li	a0,4
	.align	1
.L1109:
	sw	a0,1164(s2)
	.align	1
.L1107:
	li	a5,720
	bleu	s3,a5,.L1116
	li	a5,65536
	mv	a0,s3
	add	s1,s1,a5
	call	__floatunsisf
	lui	a5,%hi(.LC165)
	lw	a1,%lo(.LC165)(a5)
	call	__divsf3
	lui	a5,%hi(.LC164)
	lw	a1,%lo(.LC164)(a5)
	call	__addsf3
	call	__fixsfsi
	sw	a0,1168(s1)
	bgt	a0,zero,.L1110
	li	a0,1
	.align	1
.L1110:
	li	a5,4
	ble	a0,a5,.L1111
	li	a0,4
	.align	1
.L1111:
	sw	a0,1168(s1)
	j	.L1116
	.align	1
.L1103:
	mv	a0,s2
	call	wbYuv_Destroy
	j	.L1116
	.align	1
.L1019:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,0(a2)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	sw	a5,460(a0)
	li	a4,3
	bgtu	a3,a4,.L1116
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC166)
	lw	a1,12(a1)
	addi	a4,a4,12
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC166)
	j	.L1162
	.align	1
.L999:
	bne	s3,zero,.L1112
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L1116
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC167)
	addi	a4,a4,20
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC167)
	call	printk
	j	.L1116
	.align	1
.L1112:
	lw	a6,0(s3)
	beq	a6,zero,.L1113
	lw	a4,8(s3)
	li	a5,196608
	addi	a4,a4,-1
	addi	a5,a5,-40
	bleu	a4,a5,.L1114
	.align	1
.L1113:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L1155
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a7,8(s3)
	lw	a5,16(s3)
	lw	a1,24(a1)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC168)
	addi	a4,a4,28
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC168)
	call	printk
	j	.L1155
	.align	1
.L1114:
	addi	s1,s1,384
	sw	a6,40(s1)
	lw	a5,4(s3)
	sw	a5,44(s1)
	lw	a5,8(s3)
	sw	a5,48(s1)
	lw	a5,12(s3)
	sw	a5,52(s1)
	li	a5,1
	sw	a5,56(s1)
	j	.L1116
	.align	1
.L998:
	lw	a5,0(s3)
	sw	a5,356(s1)
	j	.L1116
	.align	1
.L1022:
	lbu	a5,0(a2)
	sb	a5,896(a0)
	j	.L1116
	.align	1
.L996:
	li	a0,4096
	li	a2,20
	mv	a1,s3
	addi	a0,a0,-480
	.align	1
.L1164:
	add	a0,s1,a0
	call	memcpy
	j	.L1116
	.align	1
.L995:
	lbu	a5,1(s3)
	sb	a5,352(s1)
	lbu	a5,0(s3)
	sb	a5,353(s1)
	j	.L1116
	.align	1
.L993:
	lw	a3,0(s3)
	bnec	a3,1,.L1116
	li	a5,69632
	add	a5,s1,a5
	lw	a4,-1908(a5)
	addi	a4,a4,1
	sw	a4,-1908(a5)
	sw	a3,776(s1)
	j	.L1116
	.align	1
.L997:
	beq	s3,zero,.L1115
	li	a0,65536
	li	a2,156
	mv	a1,s3
	addi	a0,a0,1016
	j	.L1164
	.align	1
.L1115:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L1155
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1032)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC169)
	lw	a1,24(a5)
	addi	a4,a4,87
	addi	a3,a3,%lo(.LANCHOR0+1032)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC169)
	j	.L1157
	.size	JpegSetParameter, .-JpegSetParameter
	.section	.rodata.str1.4
	.align	2
.LC171:
	.string	"%s: %s <%s:%u>: jpegCtx->thumbBaseAddVir: %p\n"
	.align	2
.LC172:
	.string	"ThumbQuality:%d"
	.align	2
.LC173:
	.string	"valid_buffer_size: %d"
	.align	2
.LC174:
	.string	"%s: %s <%s:%u>: thumbWBbuffer_height = %d, thumb_Real_height = %d, diff = %d\n"
	.align	2
.LC175:
	.string	"%s: %s <%s:%u>: \033[40;31mCurrent version JpegEnc don't support input YUV444SP!\033[0m\n"
	.align	2
.LC176:
	.string	"%s: %s <%s:%u>:  F%d thumb sw data flush to vbv is error! \n"
	.align	2
.LC177:
	.string	"thumb-before"
	.align	2
.LC178:
	.string	"thumb-timeout"
	.align	2
.LC179:
	.string	"thumb-after"
	.text
	.align	1
	.globl	JpegEncThumbFrame
	.type	JpegEncThumbFrame, @function
JpegEncThumbFrame:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s3,60(sp)
	sw	ra,76(sp)
	sw	s2,64(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	sw	s11,28(sp)
	addi	s0,sp,80
	li	a5,4096
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	add	a5,a0,a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lw	s5,-228(a5)
	li	a5,4
	lw	s2,920(a0)
	mv	s1,a0
	bgtu	a4,a5,.L1170
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a5,1104(a0)
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC171)
	lw	a1,16(a1)
	li	a4,1883
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC171)
	call	printk
	.align	1
.L1170:
	lw	a0,1104(s1)
	call	InitExif
	li	a5,4096
	add	s4,s1,a5
	sw	a0,-1336(s4)
	bne	a0,zero,.L1171
	.align	1
.L1263:
	li	s5,-1
	.align	1
.L1169:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
	mv	a0,s5
	lw	s5,52(sp)
	addi	sp,sp,80
	jr	ra
	.align	1
.L1171:
	addi	a0,a5,-1800
	li	a2,16
	li	a1,0
	add	a0,s1,a0
	sw	zero,-1812(s4)
	call	memset
	lw	a5,-504(s4)
	li	a4,80
	addi	a5,a5,-20
	bleu	a5,a4,.L1173
	li	a5,60
	sw	a5,-504(s4)
	.align	1
.L1173:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L1174
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	li	a4,1896
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	li	a5,4096
	add	a5,s1,a5
	lw	a1,-504(a5)
	lui	a0,%hi(.LC172)
	addi	a0,a0,%lo(.LC172)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L1174:
	li	s7,4096
	add	s4,s1,s7
	lw	a1,-504(s4)
	mv	a0,s1
	call	jpeg_set_quant_tbl
	sw	zero,-1152(s4)
	lw	a5,960(s1)
	lw	a4,-1336(s4)
	sh	a5,-510(s4)
	lw	a5,964(s1)
	addi	s6,s4,-1408
	sh	a5,-508(s4)
	lw	a5,-336(s4)
	addi	s8,s4,-512
	srai	a5,a5,3
	sw	a5,284(a4)
	lw	a5,-1336(s4)
	lw	a4,-320(s4)
	addi	a1,s7,-1328
	sw	a4,92(a5)
	lw	a2,16(s8)
	lw	a0,72(s6)
	add	a1,s1,a1
	call	WriteExifInfo
	lw	a0,72(s6)
	li	s11,2
	call	GetThumbNailOffset
	lw	a1,1104(s1)
	mv	s4,a0
	mv	a2,a0
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lw	s6,80(s8)
	sub	s6,s6,s4
	bgtu	a5,s11,.L1176
	lui	s7,%hi(CDC_LOG_LEVEL_NAME)
	addi	s7,s7,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s7)
	lui	a3,%hi(.LANCHOR0+1052)
	lui	s10,%hi(.LC0)
	lui	s9,%hi(.LC2)
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,s10,%lo(.LC0)
	li	a4,1913
	addi	a0,s9,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC173)
	mv	a1,s6
	addi	a0,a0,%lo(.LC173)
	call	PRINTK_FLOAT
	lui	s8,%hi(.LC4)
	addi	a0,s8,%lo(.LC4)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lui	a2,%hi(.LANCHOR0+1052)
	addi	a3,a2,%lo(.LANCHOR0+1052)
	bgtu	a5,s11,.L1176
	lw	a1,8(s7)
	li	a4,1915
	addi	a2,s10,%lo(.LC0)
	addi	a0,s9,%lo(.LC2)
	call	printk
	lw	a5,1104(s1)
	lui	a0,%hi(.LC66)
	lbu	a4,3(a5)
	lbu	a3,2(a5)
	lbu	a2,1(a5)
	lbu	a1,0(a5)
	addi	a0,a0,%lo(.LC66)
	call	PRINTK_FLOAT
	addi	a0,s8,%lo(.LC4)
	call	printk
	.align	1
.L1176:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	bgtu	a4,a5,.L1178
	li	a4,4096
	add	a4,s1,a4
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lw	a5,-448(a4)
	lw	a6,-444(a4)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC174)
	lw	a1,12(a1)
	sub	a7,a5,a6
	li	a4,1918
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC174)
	call	printk
	.align	1
.L1178:
	li	a4,4096
	add	a4,s1,a4
	lw	s7,-448(a4)
	lw	a5,-444(a4)
	bleu	s7,a5,.L1179
	lw	a2,-452(a4)
	addi	s11,a5,-1
	srli	s8,a5,1
	mul	s11,s11,a2
	addi	s8,s8,-1
	mul	s8,s8,a2
	mul	a4,a5,a2
	lw	s10,1128(s1)
	lw	s9,1132(s1)
	add	a1,s10,s11
	sw	a1,-72(s0)
	add	s10,s10,a4
	add	a1,s9,s8
	srli	a4,a4,1
	sw	a1,-76(s0)
	add	a1,s9,a4
	sub	s7,s7,a5
	mv	s11,a1
	mv	s9,s10
	li	s8,0
	sw	a1,-68(s0)
	.align	1
.L1180:
	blt	s8,s7,.L1182
	mul	s7,s7,a2
	mv	a1,s10
	mv	a0,s5
	mv	a2,s7
	call	__EncAdapterMemFlushCache
	li	a2,2
	div	a2,s7,a2
	lw	a1,-68(s0)
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	.align	1
.L1179:
	li	a3,4096
	add	a3,s1,a3
	lw	a5,-496(a3)
	bne	a5,zero,.L1183
	.align	1
.L1219:
	li	s2,0
	.align	1
.L1184:
	lw	a5,516(s1)
	li	s5,0
	bne	a5,zero,.L1169
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	lw	s5,1104(s1)
	bgtu	a4,a5,.L1227
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-1867
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lui	a0,%hi(.LC67)
	addi	a0,a0,%lo(.LC67)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L1227:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-496(a5)
	beq	a4,zero,.L1228
	add	a4,s2,s4
	add	a4,s5,a4
	li	a3,-1
	sb	a3,0(a4)
	li	a3,-39
	addi	s2,s2,2
	sb	a3,1(a4)
	lw	a0,-1336(a5)
	mv	a1,s2
	call	SetThumbNailSize
	.align	1
.L1228:
	li	s5,4096
	add	s2,s2,s4
	addi	s5,s5,-1
	add	s5,s2,s5
	li	a5,-4096
	and	s5,s5,a5
	sw	s2,1120(s1)
	beq	s2,s5,.L1229
	lw	a0,1104(s1)
	sub	a2,s5,s2
	li	a1,0
	add	a0,a0,s2
	call	memset
	sw	s5,1120(s1)
	.align	1
.L1229:
	lw	a5,1104(s1)
	li	a4,4096
	add	s2,s1,a4
	add	a5,a5,s4
	sw	a5,100(s2)
	lw	a5,1120(s1)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	sub	a5,a5,s4
	sw	a5,104(s2)
	li	a5,2
	bgtu	a3,a5,.L1230
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-1841
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a2,104(s2)
	lui	a0,%hi(.LC68)
	addi	a0,a0,%lo(.LC68)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L1230:
	li	a5,65536
	bleu	s5,a5,.L1231
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L1231
	li	a4,4096
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	add	a5,s1,a4
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC69)
	lw	a5,-420(a5)
	lw	a1,24(a1)
	addi	a4,a4,-1838
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC69)
	call	printk
	.align	1
.L1231:
	li	a5,4096
	add	s1,s1,a5
	lw	a0,-1336(s1)
	addi	a1,s5,-2
	call	SetAPP1Size
	lw	a0,-1336(s1)
	li	s5,0
	call	UnInitExif
	sw	zero,-1336(s1)
	j	.L1169
	.align	1
.L1182:
	lw	a1,980(s1)
	mv	a0,s9
	lw	a6,52(a1)
	lw	a1,-72(s0)
	sw	a2,-80(s0)
	jalr	a6
	lw	a2,-80(s0)
	add	s9,s9,a2
	bbs	s8,0,.L1181
	lw	a1,980(s1)
	mv	a0,s11
	lw	a6,52(a1)
	lw	a1,-76(s0)
	jalr	a6
	lw	a2,-80(s0)
	add	s11,s11,a2
	.align	1
.L1181:
	addi	s8,s8,1
	j	.L1180
	.align	1
.L1183:
	lw	a4,-1176(a3)
	sw	a4,1060(s1)
	lw	a5,-1172(a3)
	sw	a5,1064(s1)
	lw	a2,-316(a3)
	bnec	a2,1,.L1185
	srli	a3,a4,3
	andi	a4,a4,7
	beq	a4,zero,.L1186
	addi	a3,a3,1
	.align	1
.L1186:
	li	a4,4096
	add	a4,s1,a4
	sw	a3,-1900(a4)
	srli	a4,a5,3
	andi	a5,a5,7
	.align	1
.L1268:
	beq	a5,zero,.L1190
	addi	a4,a4,1
	.align	1
.L1190:
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-1896(a5)
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-484(a5)
	beq	a4,zero,.L1191
	lw	a5,960(s1)
	bnec	a4,1,.L1192
	srli	a5,a5,3
	.align	1
.L1193:
	srli	a3,a5,4
	bnec	a2,1,.L1195
	srli	a3,a5,3
	.align	1
.L1195:
	li	a5,4096
	add	a5,s1,a5
	sw	a3,-1908(a5)
	lw	a3,-452(a5)
	addi	a3,a3,15
	srli	a3,a3,4
	sw	a3,-1892(a5)
	lw	a5,964(s1)
	bnec	a4,1,.L1196
	srli	a5,a5,3
	.align	1
.L1197:
	li	a4,4096
	srli	a3,a5,4
	add	a4,s1,a4
	sw	a3,-1904(a4)
	bnec	a2,1,.L1198
	srli	a5,a5,3
	lw	a3,-312(a4)
	sw	a5,-1904(a4)
	bne	a3,zero,.L1200
	addi	a5,a5,-1
	sw	a5,-1904(a4)
	.align	1
.L1200:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1888(a5)
	sw	zero,-1912(a5)
	lw	a5,976(s1)
	bnec	a5,2,.L1203
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	li	s5,3
	bgtu	a4,a5,.L1169
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC175)
	lw	a1,24(a5)
	li	a4,2036
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC175)
	.align	1
.L1264:
	call	printk
	j	.L1169
	.align	1
.L1185:
	srli	a3,a4,4
	andi	a4,a4,15
	beq	a4,zero,.L1189
	addi	a3,a3,1
	.align	1
.L1189:
	li	a4,4096
	add	a4,s1,a4
	sw	a3,-1900(a4)
	srli	a4,a5,4
	andi	a5,a5,15
	j	.L1268
	.align	1
.L1192:
	addi	a3,a4,-1
	srl	a5,a5,a3
	j	.L1193
	.align	1
.L1196:
	addi	a4,a4,-1
	srl	a5,a5,a4
	j	.L1197
	.align	1
.L1198:
	lw	a5,-488(a4)
	bne	a5,zero,.L1200
	addi	a3,a3,-1
	sw	a3,-1904(a4)
	j	.L1200
	.align	1
.L1191:
	lw	a4,1092(s1)
	bnec	a2,1,.L1202
	addi	a3,a5,-384
	lw	a2,84(a3)
	addi	a5,a5,-1920
	sw	a2,12(a5)
	lw	a3,88(a3)
	sw	a4,28(a5)
	sw	a3,16(a5)
	j	.L1200
	.align	1
.L1202:
	sw	a4,-1908(a5)
	lw	a3,1096(s1)
	sw	a4,-1892(a5)
	sw	a3,-1904(a5)
	j	.L1200
	.align	1
.L1203:
	li	a3,4
	beqc	a5,3,.L1204
	li	a3,0
	.align	1
.L1204:
	li	a5,4096
	add	a5,s1,a5
	addi	a4,a5,-1920
	sw	a3,44(a4)
	li	a3,65536
	sw	a3,24(s2)
	lw	a3,1136(s1)
	sw	a3,52(a4)
	lw	a3,1140(s1)
	sw	a3,56(a4)
	lw	a4,-316(a5)
	bnec	a4,1,.L1205
	addi	a5,a5,-1792
	lw	a4,8(a5)
	sw	a4,16(a5)
	lw	a4,12(a5)
	sw	a4,20(a5)
	.align	1
.L1205:
	lw	a5,880(s1)
	li	s8,4096
	add	s10,s1,s8
	sw	a5,-1828(s10)
	addi	a1,s8,-1912
	lw	a0,876(s1)
	add	a1,s1,a1
	sw	a1,-68(s0)
	call	IspJudgeScalerEn
	sw	a0,-1804(s10)
	lw	a5,876(s1)
	lw	a1,-68(s0)
	sw	zero,568(a5)
	lw	a5,876(s1)
	sw	zero,572(a5)
	lw	a0,876(s1)
	call	IspIsGssNewChannel
	li	a5,1
	sw	a0,-1808(s10)
	sw	a5,-1356(s10)
	lw	a5,880(s1)
	addi	a4,s8,1617
	lw	a0,876(s1)
	lw	a1,-68(s0)
	beq	a5,a4,.L1206
	addi	s8,s8,1587
	bgtu	a5,s8,.L1207
	.align	1
.L1206:
	call	SetIspRegister_old_version
	.align	1
.L1261:
	mv	s7,a0
	beq	a0,zero,.L1209
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L1263
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC121)
	lw	a1,24(a5)
	addi	a4,a4,-2022
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC121)
	.align	1
.L1265:
	call	printk
	j	.L1263
	.align	1
.L1207:
	call	SetIspRegister
	j	.L1261
	.align	1
.L1209:
	lw	a5,20(s2)
	li	a5,15
	sw	a5,20(s2)
	lw	a5,28(s2)
	mv	a3,s6
	ori	a5,a5,7
	sw	a5,28(s2)
	mv	a2,s4
	li	a1,0
	mv	a0,s1
	li	s8,-2147483648
	sw	s8,4(s2)
	call	jpegEncHeader
	mv	a2,s6
	li	a1,0
	mv	a0,s1
	call	jpegFlushHeaderToVbv
	mv	s6,a0
	bge	a0,zero,.L1211
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	li	s5,2
	bgtu	a4,a5,.L1169
	li	a4,4096
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	add	s1,s1,a4
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a5,-420(s1)
	lw	a1,12(a1)
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC176)
	addi	a4,a4,-1995
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC176)
	call	printk
	j	.L1169
	.align	1
.L1211:
	lhu	a4,1148(s1)
	li	a5,1024
	div	a4,a5,a4
	li	a3,4096
	add	a3,s1,a3
	sw	a4,-1924(a3)
	lhu	a2,1404(s1)
	div	a5,a5,a2
	sw	a5,-1920(a3)
	sw	a5,-1916(a3)
	li	a3,1073741824
	slli	a5,a5,16
	or	a4,a4,a3
	or	a5,a5,a4
	or	s8,a5,s8
	sw	s8,4(s2)
	lw	a5,516(s1)
	addi	s8,s1,1660
	beq	a5,zero,.L1212
	mv	s9,s8
	addi	s11,s1,500
	li	s10,128
	.align	1
.L1213:
	lw	a2,0(s9)
	mv	a1,s7
	mv	a0,s11
	addi	s7,s7,1
	addi	s9,s9,4
	call	vcuUtil_WriteEncoder0SramVal
	bne	s7,s10,.L1213
	.align	1
.L1217:
	lw	a5,1024(s1)
	bbs	a5,0,.L1214
	.align	1
.L1215:
	lw	a4,920(s1)
	li	a5,65536
	addi	a5,a5,8
	sw	a5,24(a4)
	lw	a4,516(s1)
	bnec	a4,1,.L1218
	addi	a5,s1,512
	sw	a4,84(a5)
	sw	s8,16(a5)
	addi	a5,s1,896
	lw	a4,28(a5)
	lw	a3,24(a5)
	lw	a2,20(a5)
	lw	a1,16(a5)
	addi	a0,s1,500
	call	vcuUtil_transformFrameRegInfo
	beq	s6,zero,.L1219
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,5
	bgtu	a4,a5,.L1263
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC124)
	lw	a1,20(a5)
	addi	a4,a4,-1930
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC124)
	j	.L1265
	.align	1
.L1212:
	mv	a5,s8
	li	a3,128
	.align	1
.L1216:
	addi	a4,s2,224
	sw	s7,0(a4)
	lw	a2,0(a5)
	addi	a4,s2,228
	addi	s7,s7,1
	sw	a2,0(a4)
	addi	a5,a5,4
	bne	s7,a3,.L1216
	j	.L1217
	.align	1
.L1214:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-420(a5)
	li	a5,2
	bgt	a4,a5,.L1215
	lui	s7,%hi(.LC177)
	lw	a0,912(s1)
	addi	a1,s7,%lo(.LC177)
	call	EncAdapterPrintTopVEReg
	lw	a0,912(s1)
	addi	a1,s7,%lo(.LC177)
	call	EncAdapterPrintEncReg
	lw	a0,912(s1)
	addi	a1,s7,%lo(.LC177)
	call	EncAdapterPrintIspReg
	j	.L1215
	.align	1
.L1218:
	lw	a5,984(s1)
	lw	a0,988(s1)
	lw	a5,24(a5)
	jalr	a5
	bne	a0,zero,.L1220
	lui	s2,%hi(.LC178)
	lw	a0,912(s1)
	addi	a1,s2,%lo(.LC178)
	call	EncAdapterPrintTopVEReg
	lw	a0,912(s1)
	addi	a1,s2,%lo(.LC178)
	call	EncAdapterPrintEncReg
	lw	a0,912(s1)
	addi	a1,s2,%lo(.LC178)
	call	EncAdapterPrintIspReg
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,6
	bgtu	a4,a5,.L1221
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC126)
	lw	a1,24(a5)
	addi	a4,a4,-1916
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC126)
	call	printk
	.align	1
.L1221:
	li	a5,4096
	add	s1,s1,a5
	lw	a5,-224(s1)
	lw	a0,-220(s1)
	lw	a5,20(a5)
	jalr	a5
	j	.L1263
	.align	1
.L1220:
	li	a4,2
	bnec	a0,2,.L1222
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,5
	li	s5,9
	bgtu	a4,a5,.L1169
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC127)
	lw	a1,20(a5)
	addi	a4,a4,-1910
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC127)
	j	.L1264
	.align	1
.L1222:
	lw	a5,1024(s1)
	bbc	a5,1,.L1223
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-420(a5)
	bgt	a5,a4,.L1223
	lui	s6,%hi(.LC179)
	lw	a0,912(s1)
	addi	a1,s6,%lo(.LC179)
	call	EncAdapterPrintTopVEReg
	lw	a0,912(s1)
	addi	a1,s6,%lo(.LC179)
	call	EncAdapterPrintEncReg
	lw	a0,912(s1)
	addi	a1,s6,%lo(.LC179)
	call	EncAdapterPrintIspReg
	.align	1
.L1223:
	addi	a5,s1,896
	lw	a4,24(a5)
	lw	a3,20(a5)
	lw	a2,28(a4)
	lw	a3,16(a3)
	sw	a2,28(a4)
	lw	a5,20(a5)
	sw	a3,16(a5)
	addi	a5,s1,384
	lw	s6,144(s2)
	lw	a0,36(a5)
	lw	s2,32(a5)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	srli	s6,s6,3
	sub	s2,s2,a0
	li	a5,2
	add	s2,s2,s6
	bgtu	a4,a5,.L1224
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-1895
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a3,420(s1)
	lw	a1,416(s1)
	lui	a0,%hi(.LC65)
	addi	a0,a0,%lo(.LC65)
	mv	a4,s2
	mv	a2,s6
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L1224:
	li	a5,4096
	add	a5,s1,a5
	lw	a2,-432(a5)
	lw	a1,1104(s1)
	add	a5,s4,s2
	add	a1,a1,s4
	bgeu	a5,a2,.L1225
	mv	a2,s2
	.align	1
.L1262:
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L1184
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1052)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,a4,-1880
	addi	a3,a3,%lo(.LANCHOR0+1052)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a5,1104(s1)
	lui	a0,%hi(.LC66)
	lbu	a4,3(a5)
	lbu	a3,2(a5)
	lbu	a2,1(a5)
	lbu	a1,0(a5)
	addi	a0,a0,%lo(.LC66)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	j	.L1184
	.align	1
.L1225:
	sub	s6,s2,a2
	mv	a0,s5
	sub	a2,a2,s4
	call	__EncAdapterMemFlushCache
	add	s6,s6,s4
	lw	a1,1104(s1)
	mv	a2,s6
	j	.L1262
	.size	JpegEncThumbFrame, .-JpegEncThumbFrame
	.section	.rodata.str1.4
	.align	2
.LC180:
	.string	"bReadyToComputeEncodeParam = %d"
	.align	2
.LC181:
	.string	"%s: %s <%s:%u>: current jpeg encoder is coding!\n"
	.align	2
.LC182:
	.string	"*2 enc_mode = %d. enable_thumb = %d, onlyExif = %d"
	.text
	.align	1
	.globl	JpegEncEncode_new
	.type	JpegEncEncode_new, @function
JpegEncEncode_new:
	addi	sp,sp,-96
	sw	ra,92(sp)
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	addi	s0,sp,96
	li	s3,4096
	add	s2,a0,s3
	lw	a4,248(s2)
	lw	a5,252(s2)
	sw	a4,264(s2)
	sw	a5,268(s2)
	mv	s1,a0
	mv	s4,a1
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	li	a2,60
	sw	a0,248(s2)
	sw	a1,252(s2)
	addi	a0,s0,-92
	li	a1,0
	call	memset
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L1270
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+1072)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,s3,-974
	addi	a3,a3,%lo(.LANCHOR0+1072)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	lw	a1,776(s1)
	lui	a0,%hi(.LC180)
	addi	a0,a0,%lo(.LC180)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L1270:
	lw	a5,776(s1)
	bne	a5,zero,.L1271
	.align	1
.L1306:
	li	a5,10
	.align	1
.L1269:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	mv	a0,a5
	addi	sp,sp,96
	jr	ra
	.align	1
.L1271:
	lw	a5,1004(s1)
	beq	a5,zero,.L1273
	.align	1
.L1276:
	li	a5,69632
	add	a5,s1,a5
	lw	a4,1004(s1)
	lw	a5,-1912(a5)
	bnec	a5,1,.L1275
	bnec	a4,1,.L1275
	lw	a5,1056(s1)
	bnec	a5,1,.L1275
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	sw	zero,776(s1)
	bgtu	a4,a5,.L1306
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1072)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC181)
	addi	a4,a4,-957
	addi	a3,a3,%lo(.LANCHOR0+1072)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC181)
	call	printk
	j	.L1306
	.align	1
.L1273:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-428(a5)
	bne	a4,zero,.L1276
	lw	a0,404(a5)
	call	VencFbmGetValidBufferNum
	bgt	a0,zero,.L1276
	j	.L1306
	.align	1
.L1275:
	li	a5,69632
	add	a5,s1,a5
	lw	a3,-1908(a5)
	beq	a3,zero,.L1278
	bnec	a4,1,.L1279
	lw	a2,1056(s1)
	bnec	a2,1,.L1279
	addi	a3,a3,-1
	sw	a4,-1912(a5)
	sw	a3,-1908(a5)
	.align	1
.L1280:
	li	a5,69632
	add	a5,s1,a5
	lw	a5,-1912(a5)
	bne	a5,zero,.L1279
	sw	zero,776(s1)
	j	.L1306
	.align	1
.L1278:
	bnec	a4,1,.L1279
	lw	a5,1056(s1)
	beqc	a5,1,.L1280
	.align	1
.L1279:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L1282
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	s2,4096
	lui	a3,%hi(.LANCHOR0+1072)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC2)
	addi	a4,s2,-944
	addi	a3,a3,%lo(.LANCHOR0+1072)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC2)
	call	printk
	add	a5,s1,s2
	lw	a3,-440(a5)
	lw	a2,-496(a5)
	lw	a1,-428(a5)
	lui	a0,%hi(.LC182)
	addi	a0,a0,%lo(.LC182)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC4)
	addi	a0,a0,%lo(.LC4)
	call	printk
	.align	1
.L1282:
	lw	a5,516(s1)
	beq	a5,zero,.L1283
	addi	a0,s1,500
	call	vcuUtil_InitFrameRegBuf
	.align	1
.L1283:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-428(a5)
	bnec	a4,1,.L1284
	lw	a5,-412(a5)
	bnec	a5,1,.L1284
	mv	a0,s1
	call	jpegUpdateRC
	.align	1
.L1284:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-496(a5)
	bne	a4,zero,.L1285
	lw	a5,-440(a5)
	bne	a5,zero,.L1285
	.align	1
.L1288:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,92(s2)
	bnec	a5,1,.L1289
	lw	a4,-496(s2)
	bne	a4,zero,.L1289
	lw	a4,-440(s2)
	bne	a4,zero,.L1289
	lw	a4,1128(s1)
	bne	a4,zero,.L1289
	sw	a5,-1888(s2)
	lw	a5,-484(s2)
	mv	a0,s1
	sw	a5,-1880(s2)
	call	JpegInitMemWbYuv.isra.0
	lw	a5,1136(s1)
	sw	a5,-1856(s2)
	lw	a5,1140(s1)
	sw	a5,-1852(s2)
	lw	a5,-316(s2)
	bnec	a5,1,.L1289
	lw	a5,1112(s1)
	srli	a5,a5,8
	sw	a5,1112(s1)
	.align	1
.L1289:
	mv	a1,s4
	mv	a0,s1
	call	JpegEncMainFrame
	lw	a5,568(s1)
	sw	zero,-84(s0)
	sw	a5,-92(s0)
	lw	a5,584(s1)
	sw	zero,-76(s0)
	slli	a5,a5,2
	sw	a5,-88(s0)
	lbu	a5,-80(s0)
	sw	zero,-68(s0)
	ori	a5,a5,3
	sb	a5,-80(s0)
	li	a5,1
	sw	a5,-72(s0)
	lw	a5,-36(s0)
	addi	a5,a5,1
	sw	a5,-36(s0)
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-428(a5)
	bne	a4,zero,.L1290
	lw	a4,-496(a5)
	bne	a4,zero,.L1291
	lw	a5,-440(a5)
	beq	a5,zero,.L1290
	.align	1
.L1291:
	li	a5,4096
	add	a5,s1,a5
	lbu	s2,-1760(a5)
	sb	zero,-1760(a5)
	lw	a5,516(s1)
	beq	a5,zero,.L1292
	addi	a0,s1,500
	call	vcuUtil_InitFrameRegBuf
	.align	1
.L1292:
	mv	a0,s1
	call	JpegEncThumbFrame
	lw	a5,572(s1)
	sw	zero,-56(s0)
	sw	a5,-64(s0)
	lw	a5,588(s1)
	sw	zero,-48(s0)
	slli	a5,a5,2
	sw	a5,-60(s0)
	lbu	a5,-52(s0)
	sw	zero,-44(s0)
	ori	a5,a5,3
	sb	a5,-52(s0)
	li	a5,1
	sw	a5,-68(s0)
	lw	a5,-36(s0)
	addi	a5,a5,1
	sw	a5,-36(s0)
	li	a5,4096
	add	a5,s1,a5
	sb	s2,-1760(a5)
	.align	1
.L1290:
	lw	a0,532(s1)
	addi	a1,s0,-92
	li	s2,4096
	add	s2,s1,s2
	sw	zero,776(s1)
	call	vcsUpdateRegConf
	lw	a4,256(s2)
	lw	a5,260(s2)
	sw	a4,272(s2)
	sw	a5,276(s2)
	call	ktime_get
	li	a3,0
	li	a2,1000
	call	__divdi3
	addi	a5,s2,256
	addi	a3,s2,128
	sw	a0,0(a5)
	sw	a1,4(a5)
	lw	a4,120(a3)
	lw	a3,124(a3)
	sub	a4,a0,a4
	sgtu	a0,a4,a0
	sub	a1,a1,a3
	sub	a1,a1,a0
	sw	a4,24(a5)
	sw	a1,28(a5)
	lw	a5,-416(s2)
	addi	a5,a5,1
	sw	a5,-416(s2)
	lw	a4,876(s1)
	lw	a5,592(a4)
	addi	a5,a5,1
	sw	a5,592(a4)
	li	a5,0
	j	.L1269
	.align	1
.L1285:
	lw	a5,1104(s1)
	bne	a5,zero,.L1288
	mv	a0,s1
	call	jpegPrepareThumbInfo
	li	a5,-1
	bge	a0,zero,.L1288
	j	.L1269
	.size	JpegEncEncode_new, .-JpegEncEncode_new
	.section	.rodata.str1.4
	.align	2
.LC183:
	.string	"%s: %s <%s:%u>: \033[40;31mjpeg encoder status is error: %d\033[0m\n"
	.align	2
.LC184:
	.string	"%s: %s <%s:%u>: \033[40;31mJpegEncMainFrame() failed!\033[0m\n"
	.align	2
.LC185:
	.string	"%s: %s <%s:%u>: enc_mode = %d. enable_thumb = %d, onlyExif = %d\n"
	.align	2
.LC186:
	.string	"%s: %s <%s:%u>: \033[40;31mJpegEncThumbFrame() failed!\033[0m\n"
	.text
	.align	1
	.globl	JpegEncEncode
	.type	JpegEncEncode, @function
JpegEncEncode:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	addi	s0,sp,32
	li	a4,4096
	add	a4,a0,a4
	lw	a5,84(a4)
	mv	s1,a0
	beq	a5,zero,.L1308
	lw	a4,88(a4)
	beq	a4,zero,.L1309
	li	a3,30
	rem	a4,a4,a3
	bne	a4,zero,.L1310
	.align	1
.L1309:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L1310
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1092)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC183)
	lw	a1,24(a1)
	addi	a4,a4,-1093
	addi	a3,a3,%lo(.LANCHOR0+1092)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC183)
	call	printk
	.align	1
.L1310:
	li	a5,4096
	add	s1,s1,a5
	lw	a5,88(s1)
	li	s2,-1
	addi	a5,a5,1
	sw	a5,88(s1)
	.align	1
.L1307:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L1308:
	lw	a5,984(a0)
	lw	a0,988(a0)
	lw	a5,16(a5)
	jalr	a5
	lw	a5,984(s1)
	lw	a0,988(s1)
	lw	a5,76(a5)
	jalr	a5
	lw	a5,516(s1)
	beq	a5,zero,.L1312
	addi	a0,s1,500
	call	vcuUtil_InitFrameRegBuf
	.align	1
.L1312:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-428(a5)
	bnec	a4,1,.L1313
	lw	a5,-412(a5)
	bnec	a5,1,.L1313
	mv	a0,s1
	call	jpegUpdateRC
	.align	1
.L1313:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-496(a5)
	bne	a4,zero,.L1314
	lw	a5,-440(a5)
	bne	a5,zero,.L1314
	.align	1
.L1317:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,92(s2)
	bnec	a5,1,.L1319
	lw	a4,-496(s2)
	bne	a4,zero,.L1319
	lw	a4,-440(s2)
	bne	a4,zero,.L1319
	lw	a4,1128(s1)
	bne	a4,zero,.L1319
	sw	a5,-1888(s2)
	lw	a5,-484(s2)
	mv	a0,s1
	sw	a5,-1880(s2)
	call	JpegInitMemWbYuv.isra.0
	lw	a5,1136(s1)
	sw	a5,-1856(s2)
	lw	a5,1140(s1)
	sw	a5,-1852(s2)
	lw	a5,-316(s2)
	bnec	a5,1,.L1319
	lw	a5,1112(s1)
	srli	a5,a5,8
	sw	a5,1112(s1)
	.align	1
.L1319:
	li	s4,4096
	addi	s3,s4,108
	add	s3,s1,s3
	mv	a0,s3
	call	mutex_lock
	mv	a1,s1
	mv	a0,s1
	call	JpegEncMainFrame
	mv	s2,a0
	bnec	a0,9,.L1320
	add	s4,s1,s4
	lw	a5,400(s4)
	addi	a5,a5,1
	sw	a5,400(s4)
	.align	1
.L1320:
	mv	a0,s3
	call	mutex_unlock
	blt	s2,zero,.L1321
	beqc	s2,2,.L1318
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,3
	bgtu	a4,a5,.L1323
	li	a4,4096
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	add	a5,s1,a4
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a7,-440(a5)
	lw	a6,-496(a5)
	lui	a3,%hi(.LANCHOR0+1092)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC185)
	lw	a5,-428(a5)
	lw	a1,12(a1)
	addi	a4,a4,-1031
	addi	a3,a3,%lo(.LANCHOR0+1092)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC185)
	call	printk
	.align	1
.L1323:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-428(a5)
	bne	a4,zero,.L1324
	lw	a4,-496(a5)
	bne	a4,zero,.L1325
	lw	a5,-440(a5)
	beq	a5,zero,.L1324
	.align	1
.L1325:
	li	a5,4096
	add	a5,s1,a5
	lbu	s5,-1760(a5)
	lw	s6,972(s1)
	sw	zero,972(s1)
	sb	zero,-1760(a5)
	lw	a5,516(s1)
	beq	a5,zero,.L1326
	addi	a0,s1,500
	call	vcuUtil_InitFrameRegBuf
	.align	1
.L1326:
	mv	a0,s3
	call	mutex_lock
	mv	a0,s1
	call	JpegEncThumbFrame
	mv	s2,a0
	mv	a0,s3
	call	mutex_unlock
	bge	s2,zero,.L1327
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L1318
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1092)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC186)
	lw	a1,24(a5)
	addi	a4,a4,-1005
	addi	a3,a3,%lo(.LANCHOR0+1092)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC186)
	j	.L1348
	.align	1
.L1314:
	lw	a5,1104(s1)
	bne	a5,zero,.L1317
	mv	a0,s1
	call	jpegPrepareThumbInfo
	mv	s2,a0
	bge	a0,zero,.L1317
	.align	1
.L1318:
	lw	a5,984(s1)
	lw	a0,988(s1)
	lw	a5,80(a5)
	jalr	a5
	li	a5,4096
	add	s1,s1,a5
	lw	a5,-420(s1)
	addi	a5,a5,1
	sw	a5,-420(s1)
	j	.L1307
	.align	1
.L1321:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L1318
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+1092)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC184)
	lw	a1,24(a5)
	addi	a4,a4,-1036
	addi	a3,a3,%lo(.LANCHOR0+1092)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC184)
	.align	1
.L1348:
	call	printk
	j	.L1318
	.align	1
.L1327:
	mv	a0,s1
	call	copyExifDataToVbv.isra.0
	li	a5,4096
	add	a5,s1,a5
	sw	s6,972(s1)
	sb	s5,-1760(a5)
	.align	1
.L1324:
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,-292(a5)
	beq	a5,zero,.L1318
	mv	a0,s1
	call	jpegUpdateProcInfo
	j	.L1318
	.size	JpegEncEncode, .-JpegEncEncode
	.globl	video_encoder_jpeg
	.section	.rodata.str1.4
	.align	2
.LC187:
	.string	"video encoder jpeg"
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	colour_space.9, @object
	.size	colour_space.9, 176
colour_space.9:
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
	.type	output_format.10, @object
	.size	output_format.10, 64
output_format.10:
	.string	"SameAsInput"
	.zero	4
	.string	"YUV420"
	.zero	9
	.string	"YUV444"
	.zero	9
	.string	"YUV422"
	.zero	9
	.type	input_format.11, @object
	.size	input_format.11, 368
input_format.11:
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
	.type	tex_mtb_curve, @object
	.size	tex_mtb_curve, 42
tex_mtb_curve:
	.half	195
	.half	390
	.half	585
	.half	780
	.half	975
	.half	1170
	.half	1365
	.half	1560
	.half	1755
	.half	1950
	.half	2145
	.half	2340
	.half	2535
	.half	2730
	.half	2925
	.half	3120
	.half	3315
	.half	3510
	.half	3705
	.half	3900
	.half	4095
	.zero	2
	.type	video_encoder_jpeg, @object
	.size	video_encoder_jpeg, 76
video_encoder_jpeg:
	.word	.LC187
	.word	JpegEncOpen
	.word	JpegInit
	.word	JpegUnInit
	.word	JpegEncClose
	.word	JpegEncEncode_new
	.word	JpegGetParameter
	.word	JpegSetParameter
	.word	JpegValidBitStreamFrameNum
	.word	JpegGetOneBitstream
	.word	JpegFreeOneBitstream
	.word	JpegResetBitStreamFrame
	.word	JpegGetBitStreamUnReturnNum
	.word	JpegGetBitStreamUnReadNum
	.word	JpegSetCallback
	.word	JpegGetVcs
	.word	JpegSetFbm
	.word	JpegRequestHwStaticBuf
	.word	JpegReturnHwStaticBuf
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 21
__FUNCTION__.23:
	.string	"jpegFlushHeaderToVbv"
	.zero	3
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 24
__FUNCTION__.16:
	.string	"jpegUpdateBitstreamData"
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 13
__FUNCTION__.7:
	.string	"JpegEncClose"
	.zero	3
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 20
__FUNCTION__.3:
	.string	"JpegGetOneBitstream"
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 21
__FUNCTION__.2:
	.string	"JpegFreeOneBitstream"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 17
__FUNCTION__.1:
	.string	"JpegGetParameter"
	.zero	3
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 18
__FUNCTION__.14:
	.string	"copyExifDataToVbv"
	.zero	2
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 17
__FUNCTION__.5:
	.string	"JpegInitMemWbYuv"
	.zero	3
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 19
__FUNCTION__.18:
	.string	"jpegUpdateCropInfo"
	.zero	1
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 42
__FUNCTION__.19:
	.string	"jpegCallback_updateEncodeParamImmediately"
	.zero	2
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 15
__FUNCTION__.24:
	.string	"jpegInsertData"
	.zero	1
	.type	__FUNCTION__.25, @object
	.size	__FUNCTION__.25, 14
__FUNCTION__.25:
	.string	"jpegEncHeader"
	.zero	2
	.type	huf_tbl_wr, @object
	.size	huf_tbl_wr, 432
huf_tbl_wr:
	.string	"\377\304"
	.string	"\037"
	.string	""
	.string	"\001\005\001\001\001\001\001\001"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	"\001\002\003\004\005\006\007\b\t\n\013\377\304"
	.string	"\265\020"
	.string	"\002\001\003\003\002\004\003\005\005\004\004"
	.string	""
	.string	"\001}\001\002\003"
	.string	"\004\021\005\022!1A\006\023Qa\007\"q\0242\201\221\241\b#B\261\301\025R\321\360$3br\202\t\n\026\027\030\031\032%&'()*456789:CDEFGHIJSTUVWXYZcdefghijstuvwxyz\203\204\205\206\207\210\211\212\222\223\224\225\226\227\230\231\232\242\243\244\245\246\247\250\251\252\262\263\264\265\266\267\270\271\272\302\303\304\305\306\307\310\311\312\322\323\324\325\326\327\330\331\332\341\342\343\344\345\346\347\350\351\352\361\362\363\364\365\366\367\370\371\372\377\304"
	.string	"\037\001"
	.string	"\003\001\001\001\001\001\001\001\001\001"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	"\001\002\003\004\005\006\007\b\t\n\013\377\304"
	.string	"\265\021"
	.string	"\002\001\002\004\004\003\004\007\005\004\004"
	.string	"\001\002w"
	.ascii	"\001\002\003\021\004\005!1\006\022AQ\007aq\023\"2\201\b\024B"
	.ascii	"\221\241\261\301\t#3R\360\025br\321\n\026$4\341%\361\027\030"
	.ascii	"\031\032&'()*56789:CDEFGHIJSTUVWXYZcdefghijstuvwxyz\202\203\204"
	.ascii	"\205\206\207\210\211\212\222\223\224\225\226\227\230\231\232"
	.ascii	"\242\243\244\245\246\247\250\251\252\262\263\264\265\266\267"
	.ascii	"\270\271\272\302\303\304\305\306\307\310\311\312\322\323\324"
	.ascii	"\325\326\327\330\331\332\342\343\344\345\346\347\350\351\352"
	.ascii	"\362\363\364\365\366\367\370\371\372"
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 23
__FUNCTION__.8:
	.string	"jpegUpdateProcInfoBase"
	.zero	1
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 19
__FUNCTION__.12:
	.string	"jpegUpdateProcInfo"
	.zero	1
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 24
__FUNCTION__.17:
	.string	"jpegCallback_encodeDone"
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 35
__FUNCTION__.15:
	.string	"jpegUpdateBitstreamData_thumbFrame"
	.zero	1
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 12
__FUNCTION__.13:
	.string	"jpegCalTime"
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 9
__FUNCTION__.20:
	.string	"JpegInit"
	.zero	3
	.type	__FUNCTION__.33, @object
	.size	__FUNCTION__.33, 13
__FUNCTION__.33:
	.string	"jpegUpdateRC"
	.zero	3
	.type	__FUNCTION__.32, @object
	.size	__FUNCTION__.32, 24
__FUNCTION__.32:
	.string	"JpegEncAllocThumbBuffer"
	.type	__FUNCTION__.31, @object
	.size	__FUNCTION__.31, 18
__FUNCTION__.31:
	.string	"jpegPrepareWbInfo"
	.zero	2
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 12
__FUNCTION__.21:
	.string	"JpegEncOpen"
	.type	__FUNCTION__.30, @object
	.size	__FUNCTION__.30, 25
__FUNCTION__.30:
	.string	"jpegInitRegionDetectLink"
	.zero	3
	.type	__FUNCTION__.29, @object
	.size	__FUNCTION__.29, 25
__FUNCTION__.29:
	.string	"jpegSoftCalcTextureRatio"
	.zero	3
	.type	__FUNCTION__.28, @object
	.size	__FUNCTION__.28, 29
__FUNCTION__.28:
	.string	"jpegCalcRegionLinkTextureThr"
	.zero	3
	.type	__FUNCTION__.27, @object
	.size	__FUNCTION__.27, 26
__FUNCTION__.27:
	.string	"jpegSoftTextureRegionLink"
	.zero	2
	.type	__FUNCTION__.26, @object
	.size	__FUNCTION__.26, 17
__FUNCTION__.26:
	.string	"JpegEncMainFrame"
	.zero	3
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 17
__FUNCTION__.0:
	.string	"JpegSetParameter"
	.zero	3
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 18
__FUNCTION__.22:
	.string	"JpegEncThumbFrame"
	.zero	2
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 18
__FUNCTION__.4:
	.string	"JpegEncEncode_new"
	.zero	2
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 14
__FUNCTION__.6:
	.string	"JpegEncEncode"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
