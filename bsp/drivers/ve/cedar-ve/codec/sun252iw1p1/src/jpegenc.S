	.option nopic
	.text
	.align	1
	.type	jpegCallback_checkOnlineTakePictureIsUse, @function
jpegCallback_checkOnlineTakePictureIsUse:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a5,8192
	add	a0,a0,a5
	lw	a0,-328(a0)
	addi	sp,sp,16
	jr	ra
	.size	jpegCallback_checkOnlineTakePictureIsUse, .-jpegCallback_checkOnlineTakePictureIsUse
	.align	1
	.globl	JpegSetCallback
	.type	JpegSetCallback, @function
JpegSetCallback:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	a1,764(a0)
	sw	a2,768(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	JpegSetCallback, .-JpegSetCallback
	.align	1
	.globl	JpegGetVcs
	.type	JpegGetVcs, @function
JpegGetVcs:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a0,516(a0)
	addi	sp,sp,16
	jr	ra
	.size	JpegGetVcs, .-JpegGetVcs
	.align	1
	.globl	JpegSetFbm
	.type	JpegSetFbm, @function
JpegSetFbm:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a1,zero,.L10
	sw	a1,0(a0)
	li	a0,0
.L8:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L10:
	li	a0,-1
	j	.L8
	.size	JpegSetFbm, .-JpegSetFbm
	.align	1
	.globl	JpegRequestHwStaticBuf
	.type	JpegRequestHwStaticBuf, @function
JpegRequestHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	JpegRequestHwStaticBuf, .-JpegRequestHwStaticBuf
	.align	1
	.globl	jpeg_get_jpg_compute_ready
	.type	jpeg_get_jpg_compute_ready, @function
jpeg_get_jpg_compute_ready:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a5,a0,a5
	lw	a5,612(a5)
	bne	a5,zero,.L16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a0,772(a0)
	addi	sp,sp,16
	jr	ra
.L16:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	jpeg_get_jpg_compute_ready, .-jpeg_get_jpg_compute_ready
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC3:
	.string	"cdc"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC5:
	.string	"nDstWidth: %d, nDstHeight: %d"
	.align	2
.LC6:
	.string	"\n"
	.text
	.align	1
	.type	jpegInitSize, @function
jpegInitSize:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a5,a0,a5
	lw	a5,1360(a5)
	li	a2,1
	lw	a4,888(a0)
	andi	a5,a5,-3
	lw	a3,884(a0)
	mv	s1,a0
	beq	a5,a2,.L33
.L19:
	lw	t1,876(s1)
	lw	a2,880(s1)
	addi	a0,a3,15
	addi	a7,t1,15
	addi	a6,a2,15
	addi	a1,a4,15
	srli	a7,a7,4
	srli	a0,a0,4
	srli	a6,a6,4
	srli	a1,a1,4
	li	a5,4096
	sw	a0,1044(s1)
	sw	a3,1008(s1)
	sw	a4,1012(s1)
	sw	a7,1036(s1)
	sw	a6,1040(s1)
	sw	a1,1048(s1)
	add	a5,s1,a5
	lw	a7,720(a5)
	li	a0,1
	beq	a7,a0,.L34
	andi	a2,a2,15
	seqz	a4,a2
	sw	a4,556(a5)
	beq	a2,zero,.L18
	lw	a5,1360(a5)
	beq	a5,zero,.L35
	addi	a5,a5,-1
	li	a4,2
	bgtu	a5,a4,.L18
.L32:
	addi	a6,a6,-1
	sw	a6,1040(s1)
.L18:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L33:
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	sw	a4,884(a0)
	sw	a3,888(a0)
	li	a5,2
	bleu	a2,a5,.L36
	mv	a5,a3
	mv	a3,a4
	mv	a4,a5
	j	.L19
.L34:
	addi	a1,a2,7
	addi	t1,t1,7
	addi	a3,a3,7
	addi	a4,a4,7
	andi	a2,a2,7
	srli	t1,t1,3
	srli	a3,a3,3
	srli	a4,a4,3
	srli	a1,a1,3
	seqz	a0,a2
	sw	t1,728(a5)
	sw	a3,736(a5)
	sw	a4,740(a5)
	sw	a1,732(a5)
	sw	a0,724(a5)
	beq	a2,zero,.L18
	lw	a3,1360(a5)
	bne	a3,zero,.L23
	beq	a1,a4,.L18
.L31:
	addi	a1,a1,-1
	sw	a1,732(a5)
	j	.L18
.L35:
	bne	a6,a1,.L32
	j	.L18
.L23:
	addi	a3,a3,-1
	li	a4,2
	bgtu	a3,a4,.L18
	j	.L31
.L36:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,408
	lla	a3,.LANCHOR0
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a2,888(s1)
	lw	a1,884(s1)
	lla	a0,.LC5
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a3,884(s1)
	lw	a4,888(s1)
	j	.L19
	.size	jpegInitSize, .-jpegInitSize
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: F%d JpegHeaderLen(%d) is larger than valid_buffer_size(%d)!\n"
	.text
	.align	1
	.type	jpegFlushHeaderToVbv, @function
jpegFlushHeaderToVbv:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	sw	s3,28(sp)
	sw	s6,16(sp)
	addi	s0,sp,48
	mv	s1,a0
	mv	s5,a1
	mv	s2,a2
	addi	s4,a0,392
	bne	a1,zero,.L39
	addi	s4,a0,424
.L39:
	lw	s6,20(s4)
	lw	a1,8(s4)
	li	a5,4096
	add	a5,s1,a5
	lw	a0,940(a5)
	add	s3,a1,s6
	bgtu	s6,s2,.L55
	lw	a5,4(s4)
	bgtu	a5,s3,.L56
	sub	a2,a5,a1
	li	a3,4
	sub	s3,s3,a5
	sw	a0,-36(s0)
	call	__EncAdapterMemFlushCache
	lw	a1,0(s4)
	lw	a0,-36(s0)
	mv	a2,s3
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a4,844(s1)
	slli	a5,s3,3
	sub	s2,s2,s6
	add	s2,s2,s3
	sw	a5,136(a4)
	lw	a5,844(s1)
	slli	s2,s2,3
	beq	s5,zero,.L45
.L57:
	lw	a3,852(s1)
	li	a4,268369920
	sw	a3,128(a5)
	lw	a3,856(s1)
	lw	a5,844(s1)
	sw	a3,132(a5)
	lw	a3,844(s1)
	bleu	s2,a4,.L52
	lw	a2,828(s1)
	li	a5,135168
	addi	a5,a5,271
	bleu	a2,a5,.L47
.L52:
	sw	s2,140(a3)
.L50:
	sw	s6,416(s1)
	sw	s3,420(s1)
.L49:
	li	a0,0
.L37:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	addi	sp,sp,48
	jr	ra
.L56:
	lw	s4,0(s4)
	li	a3,4
	mv	a2,s6
	call	__EncAdapterMemFlushCache
	lw	a4,844(s1)
	sub	s3,s3,s4
	slli	a5,s3,3
	sub	s2,s2,s6
	add	s2,s2,s3
	sw	a5,136(a4)
	lw	a5,844(s1)
	slli	s2,s2,3
	bne	s5,zero,.L57
.L45:
	lw	a4,1064(s1)
	sw	a4,128(a5)
	lw	a5,844(s1)
	lw	a4,1068(s1)
	sw	a4,132(a5)
	lw	a5,844(s1)
	sw	s2,140(a5)
	sw	s6,448(s1)
	sw	s3,452(s1)
	j	.L49
.L47:
	sw	a4,140(a3)
	j	.L50
.L55:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,3
	bleu	a3,a4,.L58
	li	a0,-1
	j	.L37
.L58:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a5,620(a5)
	mv	a7,s2
	mv	a6,s6
	li	a4,1338
	lla	a3,.LANCHOR0+16
	lla	a2,.LC3
	lla	a0,.LC7
	call	_printk
	li	a0,-1
	j	.L37
	.size	jpegFlushHeaderToVbv, .-jpegFlushHeaderToVbv
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: vbv(Byte) full: %dx%d, ch:%d, Total:%d, Unused:%d, Valid:%d, ValidFrmN:%d, Th:%d\n"
	.text
	.align	1
	.type	jpegCallback_checkBitstreamBufIsFull, @function
jpegCallback_checkBitstreamBufIsFull:
	addi	sp,sp,-48
	li	a5,4096
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	add	a5,a0,a5
	lw	a4,884(a0)
	lw	a2,888(a0)
	lw	a3,616(a5)
	mv	s1,a0
	mul	a4,a4,a2
	bne	a3,zero,.L61
	srli	a3,a4,1
	sw	a3,616(a5)
.L61:
	slli	a5,a4,1
	add	a5,a5,a4
	srli	a5,a5,1
	bgeu	a5,a3,.L62
	li	a4,4096
	add	a4,s1,a4
	sw	a5,616(a4)
.L62:
	lw	a0,832(s1)
	call	BitStreamFreeBufferSize
	li	a5,4096
	add	a5,s1,a5
	lw	a3,616(a5)
	li	a4,0
	bge	a0,a3,.L59
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a2,a4,.L67
.L64:
	li	a4,1
.L59:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	mv	a0,a4
	addi	sp,sp,48
	jr	ra
.L67:
	lw	a4,832(s1)
	lw	a7,760(a5)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a2,36(a4)
	lw	a0,44(a4)
	sw	a3,16(sp)
	lw	t1,56(a4)
	lw	a1,20(a5)
	lw	a6,880(s1)
	lw	a5,876(s1)
	sub	a3,a2,a0
	li	a4,4096
	sw	t1,12(sp)
	sw	a0,8(sp)
	sw	a3,4(sp)
	sw	a2,0(sp)
	addi	a4,a4,-1108
	lla	a3,.LANCHOR0+40
	lla	a2,.LC3
	lla	a0,.LC8
	call	_printk
	j	.L64
	.size	jpegCallback_checkBitstreamBufIsFull, .-jpegCallback_checkBitstreamBufIsFull
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: \033[40;31mFailed to calculate cut group: cut_group_w too large\033[0m\n"
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: \033[40;31mFailed to calculate cut group after post-processing\033[0m\n"
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: \033[40;31mFailed to calculate cut group\033[0m\n"
	.align	2
.LC13:
	.string	"src_size:%dx%d"
	.align	2
.LC14:
	.string	"dst_size:%dx%d"
	.align	2
.LC15:
	.string	"src_size_for_ratio:%dx%d"
	.align	2
.LC16:
	.string	"dst_size_for_ratio:%dx%d"
	.align	2
.LC17:
	.string	"Total sub-images: %dx%d"
	.align	2
.LC18:
	.string	"Sub-image %d: sw_crop=(%d,%d,%d,%d), hw_crop=(%d,%d,%d,%d), pos=(%d:%d, %d:%d)"
	.text
	.align	1
	.type	cal_dri_config, @function
cal_dri_config:
	addi	sp,sp,-2016
	sw	ra,2012(sp)
	li	t0,-65536
	sw	s0,2008(sp)
	sw	s1,2004(sp)
	addi	s0,sp,2016
	sw	s2,2000(sp)
	sw	s3,1996(sp)
	sw	s4,1992(sp)
	sw	s6,1984(sp)
	sw	s7,1980(sp)
	sw	s8,1976(sp)
	sw	s9,1972(sp)
	sw	s10,1968(sp)
	sw	s11,1964(sp)
	sw	s5,1988(sp)
	li	s3,-65536
	mv	s4,s3
	addi	a5,s3,-64
	add	sp,sp,t0
	mv	a6,a1
	add	s3,s0,a5
	add	a5,s4,s0
	sw	a6,-1948(a5)
	mv	s2,a0
	mv	s8,a2
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	addi	a0,s3,-1588
	li	a2,528
	li	a1,0
	mv	s1,a4
	mv	s6,a3
	call	memset
	addi	a0,s3,-1060
	li	a2,528
	li	a1,0
	call	memset
	addi	a5,s4,-1908
	add	a0,s0,a5
	li	a2,256
	li	a1,0
	call	memset
	addi	a0,s4,-68
	li	a2,16384
	li	a1,0
	add	a0,a0,s0
	call	memset
	li	a5,-49152
	addi	a5,a5,-68
	add	a0,s0,a5
	li	a2,16384
	li	a1,0
	call	memset
	mv	s3,s4
	li	s4,-32768
	addi	a5,s4,-68
	add	a0,s0,a5
	li	a2,16384
	li	a1,0
	call	memset
	li	a5,-16384
	addi	a5,a5,-68
	add	a0,s0,a5
	li	a2,16384
	li	a1,0
	call	memset
	addi	a4,s3,-1652
	add	a7,s0,a4
	addi	a4,s4,-64
	add	s10,s0,a4
	add	a4,s3,s0
	sw	s8,-1928(a4)
	add	a4,s3,s0
	sw	s2,-1956(a4)
	add	a4,s3,s0
	sw	s8,-1960(a4)
	add	a4,s3,s0
	mv	a5,s2
	li	s7,0
	li	s11,16
	mv	s9,s6
	sw	s1,-1964(a4)
.L96:
	li	a4,-65536
	addi	a4,a4,-1944
	add	a4,a4,s0
	andi	a1,a5,7
	sw	a5,0(a4)
	beq	a1,zero,.L69
	addi	a1,a5,7
	srai	a4,a1,31
	andi	a4,a4,7
	li	a3,-65536
	add	a4,a4,a1
	addi	a3,a3,-1944
	andi	a4,a4,-8
	add	a3,a3,s0
	sw	a4,0(a3)
	sub	a1,a4,a5
.L69:
	li	a4,-65536
	li	a3,-65536
	addi	a4,a4,-1944
	addi	a3,a3,-1928
	add	a4,a4,s0
	add	a3,a3,s0
	lw	a4,0(a4)
	lw	a3,0(a3)
	li	a0,8192
	addi	s8,a4,-1
	addi	s4,a3,-1
	bge	a3,a0,.L160
	li	a4,-65536
	addi	a4,a4,-1944
	add	a4,a4,s0
	lw	a4,0(a4)
	li	a1,1
	sw	zero,128(a7)
	sw	a4,0(a7)
	li	a4,-65536
	addi	a4,a4,-1928
	add	a4,a4,s0
	lw	a4,0(a4)
	sw	zero,256(a7)
	sw	zero,384(a7)
	sw	a4,64(a7)
	sw	a4,192(a7)
	sw	s8,260(a7)
	sw	s4,388(a7)
	sw	zero,524(a7)
	sw	a5,516(a7)
	sw	a4,520(a7)
	sw	a1,512(a7)
.L72:
	li	a4,1
	bne	s7,a4,.L161
	li	a5,-65536
	addi	a5,a5,-1956
	add	a5,a5,s0
	lw	s2,0(a5)
	li	a5,-65536
	addi	a5,a5,-1960
	add	a5,a5,s0
	lw	s8,0(a5)
	li	a5,-65536
	addi	a5,a5,-1964
	add	a5,a5,s0
	lw	s1,0(a5)
	mv	s6,s9
	beq	s9,zero,.L97
	li	a5,-65536
	addi	a5,a5,-64
	add	a4,s0,a5
	lw	s4,-1076(a4)
	li	a5,2
	bgt	s4,a5,.L162
	li	s3,1048576
	divu	s3,s3,s9
	li	a5,63
	slli	s3,s3,4
	bleu	s3,a5,.L101
	lw	a4,-1524(a4)
	j	.L104
.L102:
	addi	s3,s3,-16
	ble	s3,a5,.L101
.L104:
	rem	a3,a4,s3
	bne	a3,zero,.L102
	li	a5,-65536
	addi	a5,a5,-64
	add	a5,s0,a5
	sw	s3,-1064(a5)
	j	.L103
.L160:
	sub	t1,a4,a1
	li	a5,-65536
	li	a4,-65536
	addi	a5,a5,-64
	addi	a4,a4,-1952
	add	s2,s0,a5
	add	a4,a4,s0
	addi	a5,a7,256
	sw	a5,0(a4)
	li	a5,-65536
	addi	a5,a5,-1968
	add	a5,a5,s0
	sw	s7,0(a5)
	li	a5,-65536
	addi	a5,a5,-1972
	add	a5,a5,s0
	sw	s9,0(a5)
	mv	s9,s8
	mv	s8,s4
.L71:
	li	a5,-49152
	addi	a5,a5,-64
	add	s4,s0,a5
	li	a5,-65536
	addi	a5,a5,-1932
	add	a5,a5,s0
	sw	a7,0(a5)
	li	a5,-65536
	addi	a5,a5,-1936
	add	a5,a5,s0
	li	s1,8
	sw	t1,0(a5)
.L94:
	li	s3,-65536
	addi	a0,s3,-1908
	li	a2,256
	li	a1,0
	add	a0,a0,s0
	call	memset
	addi	a0,s3,-68
	li	a2,16384
	li	a1,0
	add	a0,a0,s0
	call	memset
	li	a5,-49152
	addi	a5,a5,-68
	add	a0,s0,a5
	li	a2,16384
	li	a1,0
	call	memset
	li	a5,-32768
	addi	a5,a5,-68
	add	a0,s0,a5
	li	a2,16384
	li	a1,0
	call	memset
	li	a5,-16384
	addi	a5,a5,-68
	add	a0,s0,a5
	li	a2,16384
	li	a1,0
	call	memset
	li	a5,2
	bge	s11,a5,.L73
	mv	s11,a5
.L73:
	li	a5,-65536
	addi	a5,a5,-1936
	add	a5,a5,s0
	lw	a0,0(a5)
	call	__floatsidf
	li	a5,-65536
	addi	a5,a5,-1928
	add	a5,a5,s0
	lw	s3,0(a5)
	mv	s6,a0
	mv	s5,a1
	mv	a0,s3
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s6
	mv	a1,s5
	call	__divdf3
	lla	a5,.LC9
	lw	a2,0(a5)
	lw	a3,4(a5)
	li	s6,0
	call	__muldf3
	call	__fixdfsi
	li	a5,-16384
	addi	a5,a5,-64
	slli	a0,a0,1
	add	a1,s0,a5
	li	a4,32
	li	a2,0
	li	t2,0
	mv	t1,s3
.L76:
	srai	a5,a4,31
	andi	a5,a5,63
	add	a5,a5,a4
	srai	a3,a5,6
	andi	a3,a3,15
	bne	a3,zero,.L74
	srai	a5,a5,10
	andi	a3,a5,1
	beq	a3,zero,.L75
	slli	a3,t2,2
	add	a6,s2,a3
	add	a3,s10,a3
	addi	t2,t2,1
	sw	a5,-4(a6)
	sw	a2,-4(a3)
.L75:
	rem	a3,a5,s11
	bne	a3,zero,.L74
	slli	a3,s6,2
	add	a6,s4,a3
	add	a3,a1,a3
	addi	s6,s6,1
	sw	a5,-4(a6)
	sw	a2,-4(a3)
.L74:
	addi	a2,a2,2
	add	a4,a4,a0
	bgt	t1,a2,.L76
	li	a3,-65536
	li	a2,-65536
	addi	a3,a3,-1908
	addi	a2,a2,-1940
	add	a3,s0,a3
	slli	a5,t2,2
	add	a2,a2,s0
	add	a4,s2,a5
	mv	t6,a3
	add	a5,s10,a5
	sw	a3,0(a2)
	li	a3,-65536
	sw	s8,-4(a5)
	addi	a3,a3,-1924
	li	a5,-16384
	addi	a5,a5,-64
	add	a3,a3,s0
	sw	s9,-4(a4)
	add	t0,s0,a5
	li	t3,0
	li	t4,0
	li	a0,0
	li	a5,0
	addi	a4,s9,1
	li	s5,8192
	li	s7,63
	sw	t2,0(a3)
	mv	a1,s6
.L77:
	li	a3,-65536
	addi	a3,a3,-1924
	add	a3,a3,s0
	lw	a2,0(a3)
	mv	s6,s8
	mv	t5,s9
	mv	s3,a4
.L80:
	sub	t2,s3,a0
	andi	a6,t2,7
	beq	t3,zero,.L81
	lw	a3,-12(t6)
	bleu	t5,a3,.L82
.L81:
	bne	a6,zero,.L83
	addi	a7,s6,8
	sub	a7,a7,t4
	srai	a3,a7,31
	andi	a3,a3,7
	add	a3,a3,a7
	andi	a3,a3,-8
	bge	a3,s5,.L83
	bgt	t2,s7,.L84
.L83:
	or	a3,a2,a5
	blt	a3,zero,.L82
	bgt	a2,a5,.L85
	addi	a5,a5,-1
	slli	a3,a5,2
	add	a0,s4,a3
	add	a3,t0,a3
	lw	a0,-4(a0)
	lw	t4,-4(a3)
	j	.L80
.L82:
	li	a5,-65536
	addi	a5,a5,-1932
	add	a5,a5,s0
	lw	a5,0(a5)
	sw	zero,512(a5)
	li	a5,128
	beq	s1,a5,.L93
	addi	s1,s1,1
	j	.L94
.L85:
	addi	a2,a2,-1
	slli	a3,a2,2
	add	a6,s2,a3
	lw	t5,-4(a6)
	add	a3,s10,a3
	lw	s6,-4(a3)
	addi	s3,t5,1
	j	.L80
.L84:
	sw	a0,0(t6)
	sw	t4,8(t6)
	sw	t5,4(t6)
	sw	s6,12(t6)
	addi	s3,t3,1
	addi	t6,t6,16
	beq	s6,s8,.L87
	addi	a5,a1,-1
	lw	a6,-12(t6)
	blt	a5,zero,.L163
	li	a3,-49152
	slli	a0,a1,2
	addi	a3,a3,-68
	add	a2,s0,a3
	addi	a0,a0,-4
	sub	a6,a6,s1
	add	a2,a2,a0
	li	a7,-1
	j	.L79
.L150:
	addi	a5,a5,-1
	addi	a2,a2,-4
	beq	a5,a7,.L164
.L79:
	lw	a0,0(a2)
	bge	a0,a6,.L150
.L158:
	slli	a6,a5,2
.L78:
	li	a3,-16384
	addi	a3,a3,-64
	add	a2,s0,a3
	add	a2,a2,a6
	lw	t4,-4(a2)
	mv	t3,s3
	j	.L77
.L164:
	lw	a0,-8(s4)
	j	.L158
.L163:
	slli	a6,a5,2
	add	a2,s4,a6
	lw	a0,-4(a2)
	j	.L78
.L93:
	li	a5,-65536
	addi	a5,a5,-1932
	add	a5,a5,s0
	lw	a7,0(a5)
	li	a5,-65536
	addi	a5,a5,-1936
	add	a5,a5,s0
	lw	t1,0(a5)
	addi	t1,t1,-1
	j	.L71
.L87:
	li	a4,-65536
	addi	a4,a4,-1932
	add	a4,a4,s0
	lw	a7,0(a4)
	li	a4,-65536
	addi	a4,a4,-1936
	add	a4,a4,s0
	lw	a4,0(a4)
	li	a5,-65536
	addi	a5,a5,-1940
	sw	a4,516(a7)
	li	a4,-65536
	addi	a4,a4,-1928
	add	a4,a4,s0
	lw	a4,0(a4)
	add	a5,a5,s0
	lw	a3,0(a5)
	slli	a5,s3,4
	add	a5,s2,a5
	sw	a4,-1836(a5)
	sw	a4,520(a7)
	li	a4,-65536
	addi	a4,a4,-1944
	add	a4,a4,s0
	lw	a4,0(a4)
	lw	t5,-1836(s2)
	sw	s3,512(a7)
	sw	a4,-1844(a5)
	li	a5,-65536
	addi	a5,a5,-1952
	add	a5,a5,s0
	lw	a0,0(a5)
	li	t4,0
	j	.L92
.L90:
	andi	a2,a2,63
	add	a5,a2,a5
	andi	a5,a5,-64
.L91:
	addi	t2,a1,6
	addi	a4,a4,8
	add	t2,t2,a5
	sub	a4,a4,t6
	srai	a2,a4,31
	srai	t0,t2,31
	andi	a2,a2,7
	andi	t0,t0,7
	add	a2,a2,a4
	add	t0,t0,t2
	andi	a2,a2,-8
	addi	a4,t6,-1
	add	t2,a5,a6
	andi	t0,t0,-8
	sw	a5,192(a7)
	sw	a2,0(a7)
	sw	t0,64(a7)
	add	a5,a4,a2
	addi	a4,t2,-1
	or	a1,t6,a1
	sw	a5,4(a0)
	sw	a6,128(a0)
	sw	t6,0(a0)
	sw	a4,132(a0)
	blt	a1,zero,.L82
	or	a5,a5,a6
	or	a5,a5,a4
	blt	a5,zero,.L82
	addi	t4,t4,1
	addi	a3,a3,16
	addi	a7,a7,4
	addi	a0,a0,8
	bge	t4,s3,.L165
	mv	a6,t2
.L92:
	lw	a4,12(a3)
	sub	a1,a6,t5
	lw	t5,24(a3)
	addi	a4,a4,1
	sw	a1,128(a7)
	sub	a4,a4,t5
	srli	a5,a4,31
	add	a5,a5,a4
	srai	a5,a5,1
	sub	a4,t5,a6
	add	a5,a5,a4
	lw	t6,0(a3)
	lw	a4,4(a3)
	srai	a2,a5,31
	bne	t3,t4,.L90
	andi	a2,a2,15
	add	a5,a2,a5
	andi	a5,a5,-16
	j	.L91
.L169:
	li	a5,-65536
	addi	a5,a5,-64
	add	a5,s0,a5
	sw	a3,-20(a5)
	sw	a0,-16(a5)
	sw	a1,-12(a5)
	addi	a4,a5,-532
	addi	a3,a5,-1588
	addi	a5,a5,-4
.L130:
	lw	a6,0(a4)
	lw	a0,4(a4)
	lw	a1,8(a4)
	lw	a2,12(a4)
	sw	a6,0(a3)
	sw	a0,4(a3)
	sw	a1,8(a3)
	sw	a2,12(a3)
	addi	a4,a4,16
	addi	a3,a3,16
	bne	a4,a5,.L130
.L97:
	li	a5,-65536
	addi	a5,a5,-64
	add	s3,s0,a5
	lw	a4,-1076(s3)
	ble	a4,zero,.L114
	lw	a5,-548(s3)
	ble	a5,zero,.L114
	mul	a0,a4,a5
	li	a6,-65536
	addi	a6,a6,-1948
	add	a6,a6,s0
	lw	a1,-540(s3)
	lw	a2,-1068(s3)
	lw	a6,0(a6)
	sw	s2,0(s1)
	lla	s11,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s11)
	sw	a6,4(s1)
	sw	s8,16(s1)
	sw	s6,20(s1)
	sw	a4,28(s1)
	sw	a0,24(s1)
	sw	a5,32(s1)
	sw	a1,8(s1)
	sw	a2,12(s1)
	li	s5,2
	bleu	a3,s5,.L166
.L116:
	li	a5,-65536
	addi	a4,a5,-1124
	add	s4,s0,a4
	addi	a4,a5,-1652
	addi	a5,a5,-64
	li	a1,0
	add	s10,s0,a5
	mv	a5,s1
	addi	s7,s4,256
	mv	s1,a1
	add	t3,s0,a4
	li	s5,0
	li	t4,92
	li	s9,1
	li	t1,2
	mv	a1,a5
.L124:
	lw	a5,-1076(s10)
	ble	a5,zero,.L128
	mul	s2,s5,t4
	li	a5,-65536
	addi	a5,a5,-1924
	add	a5,a5,s0
	addi	s6,t3,256
	mv	s3,t3
	li	s8,0
	sw	a1,0(a5)
	addi	s2,s2,36
	add	s2,a1,s2
.L126:
	lw	a5,128(s6)
	lw	t0,0(s7)
	lw	t2,0(s6)
	sw	a5,76(s2)
	lw	a5,132(s6)
	lw	t6,0(s3)
	lw	a7,0(s4)
	lw	a6,64(s4)
	lw	a0,64(s3)
	lw	a1,128(s4)
	lw	a2,128(s3)
	lw	a3,192(s4)
	lw	a4,192(s3)
	sw	a5,80(s2)
	lw	a5,128(s7)
	sw	t0,20(s2)
	lw	t0,132(s7)
	sw	a5,84(s2)
	sw	s5,0(s2)
	sw	s5,4(s2)
	sw	s9,8(s2)
	sw	s5,40(s2)
	sw	s9,44(s2)
	sw	t2,16(s2)
	sw	t6,24(s2)
	sw	a7,28(s2)
	sw	a6,32(s2)
	sw	a0,36(s2)
	sw	a1,52(s2)
	sw	a2,56(s2)
	sw	a3,60(s2)
	sw	a4,64(s2)
	sw	t0,88(s2)
	lw	a5,0(s11)
	bleu	a5,t1,.L167
.L125:
	lw	a5,-1076(s10)
	addi	s8,s8,1
	addi	s5,s5,1
	addi	s2,s2,92
	addi	s6,s6,8
	addi	s3,s3,4
	bgt	a5,s8,.L126
	li	a5,-65536
	addi	a5,a5,-1924
	add	a5,a5,s0
	lw	a1,0(a5)
.L128:
	lw	a5,-548(s10)
	addi	s1,s1,1
	addi	s7,s7,8
	addi	s4,s4,4
	bgt	a5,s1,.L124
.L123:
	li	a0,0
.L68:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L168
	li	t0,65536
	add	sp,sp,t0
	lw	ra,2012(sp)
	lw	s0,2008(sp)
	lw	s1,2004(sp)
	lw	s2,2000(sp)
	lw	s3,1996(sp)
	lw	s4,1992(sp)
	lw	s5,1988(sp)
	lw	s6,1984(sp)
	lw	s7,1980(sp)
	lw	s8,1976(sp)
	lw	s9,1972(sp)
	lw	s10,1968(sp)
	lw	s11,1964(sp)
	addi	sp,sp,2016
	jr	ra
.L161:
	li	a5,-65536
	addi	a5,a5,-1124
	mv	s11,s7
	add	a7,s0,a5
	mv	s7,a4
	li	a5,-65536
	li	a4,-65536
	addi	a5,a5,-1948
	addi	a4,a4,-1928
	add	a5,a5,s0
	add	a4,a4,s0
	lw	a5,0(a5)
	sw	s9,0(a4)
	j	.L96
.L165:
	li	a5,-65536
	addi	a5,a5,-1968
	add	a5,a5,s0
	lw	s7,0(a5)
	li	a5,-65536
	addi	a5,a5,-1972
	add	a5,a5,s0
	lw	s9,0(a5)
	j	.L72
.L101:
	li	a5,-65536
	addi	a5,a5,-64
	add	a5,s0,a5
	lw	s3,-1064(a5)
.L103:
	li	s7,-65536
	addi	a5,s7,-64
	add	s5,s0,a5
	li	a1,0
	addi	a0,s5,-532
	li	a2,528
	call	memset
	lw	a3,-1396(s5)
	lw	a1,-1068(s5)
	lw	a0,-1072(s5)
	div	a3,a3,s3
	ble	a3,zero,.L134
	lw	a7,-1460(s5)
	lw	a4,-1204(s5)
	addi	a5,s7,-596
	lw	t6,-1588(s5)
	lw	t5,-1524(s5)
	lw	t4,-1332(s5)
	lw	t3,-1328(s5)
	add	a5,s0,a5
	slli	a6,a3,2
	addi	a2,a5,256
	add	a6,a6,a5
	sub	a7,a7,a4
	addi	t1,s3,-1
.L106:
	add	t0,a7,a4
	sw	t0,128(a5)
	sw	t6,0(a5)
	sw	t5,64(a5)
	sw	s3,192(a5)
	add	t0,t1,a4
	sw	a4,128(a2)
	sw	t4,0(a2)
	sw	t3,4(a2)
	sw	t0,132(a2)
	addi	a5,a5,4
	add	a4,a4,s3
	addi	a2,a2,8
	bne	a6,a5,.L106
	mv	a4,a3
.L105:
	li	a5,-65536
	addi	a2,s4,47
	addi	a5,a5,-64
	add	a5,s0,a5
	slli	a6,a2,2
	add	a6,a5,a6
	lw	t1,-1588(a6)
	addi	a6,s4,-1
	ble	t1,s3,.L107
	lw	t1,-1196(a5)
	lw	t4,-1392(a5)
	slli	t5,a4,3
	slli	a2,a4,2
	add	t5,a5,t5
	add	t6,t1,s3
	add	a6,a5,a2
	sw	t1,-148(t5)
	slli	t0,a4,3
	add	t1,t1,t4
	lw	a7,-1320(a5)
	sw	s3,-340(a6)
	add	t0,a5,t0
	sub	a6,t4,s3
	addi	t4,t1,-1
	slli	t1,a4,3
	add	t1,a5,t1
	sw	t6,-140(t0)
	addi	t6,t6,-1
	sw	t6,-144(t1)
	slli	t6,a4,3
	lw	t3,-1584(a5)
	sw	a7,-272(t1)
	add	t6,a5,t6
	lw	t1,-1520(a5)
	slli	a2,a4,2
	add	a2,a5,a2
	slli	t5,a4,2
	sw	t4,-136(t6)
	slli	t4,a4,2
	add	t5,a5,t5
	sw	a6,-336(a2)
	add	t4,a5,t4
	slli	a2,a4,2
	add	a6,a5,a2
	sw	t1,-468(t5)
	sw	t3,-532(t4)
	lw	t5,-1456(a5)
	sw	t3,-528(a6)
	sw	a7,-264(t6)
	lw	t3,-1324(a5)
	slli	a7,a4,2
	add	a7,a5,a7
	slli	a2,a4,3
	add	a2,a5,a2
	slli	a6,a4,2
	sw	t5,-404(a7)
	slli	a7,a4,2
	slli	a4,a4,3
	add	a6,a5,a6
	sw	t3,-276(a2)
	add	s3,t5,s3
	add	a2,a5,a7
	add	a5,a5,a4
	addi	a3,a3,2
	sw	t1,-464(a6)
	sw	s3,-400(a2)
	sw	t3,-268(a5)
.L108:
	ble	a3,zero,.L109
	li	a5,-65536
	addi	a5,a5,-404
	add	a5,s0,a5
	slli	a4,a3,2
	li	a6,8192
	add	a4,a4,a5
	addi	a6,a6,-64
	li	a7,16777216
	j	.L110
.L170:
	addi	t1,a2,-64
	bgtu	t1,a6,.L109
	andi	a2,a2,15
	bne	a2,zero,.L109
	addi	a5,a5,4
	beq	a4,a5,.L169
.L110:
	lw	a2,0(a5)
	mul	t1,a2,s6
	bleu	t1,a7,.L170
.L109:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L171
.L100:
	li	a0,-1
	j	.L68
.L107:
	slli	a2,a2,3
	add	a7,a5,a2
	lw	t0,-1588(a7)
	slli	t3,s4,2
	add	t3,a5,t3
	slli	t4,s4,2
	slli	t2,a4,3
	slli	s4,s4,3
	add	t4,a5,t4
	add	a2,a5,s4
	add	a7,a5,t2
	lw	t6,-1528(t3)
	slli	t3,a6,2
	lw	t5,-1464(t4)
	sw	t0,-148(a7)
	lw	t4,-1340(a2)
	slli	a7,a4,2
	slli	a2,a6,3
	add	a6,a5,t3
	add	a7,a5,a7
	lw	t3,-1588(a6)
	slli	a6,a4,2
	add	a2,a5,a2
	add	a6,a5,a6
	sw	t6,-468(a7)
	slli	a7,a4,2
	lw	t0,-1200(a2)
	sw	t1,-340(a6)
	add	a6,a5,a7
	lw	t1,-1328(a2)
	sw	t5,-404(a6)
	slli	a2,a4,3
	slli	a6,a4,2
	slli	a4,a4,3
	add	a2,a5,a2
	add	a6,a5,a6
	add	a5,a5,a4
	addi	a3,a3,1
	sw	t4,-276(a2)
	sw	t3,-532(a6)
	sw	t1,-272(a5)
	sw	t0,-144(a5)
	j	.L108
.L134:
	li	a4,0
	j	.L105
.L162:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L100
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,525
	lla	a3,.LANCHOR0+80
	lla	a2,.LC3
	lla	a0,.LC10
	call	_printk
	li	a0,-1
	j	.L68
.L168:
	call	__stack_chk_fail
.L114:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L100
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,603
	lla	a3,.LANCHOR0+80
	lla	a2,.LC3
	lla	a0,.LC12
	call	_printk
	li	a0,-1
	j	.L68
.L167:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,650
	lla	a3,.LANCHOR0+80
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,88(s2)
	lw	a5,28(s2)
	lw	a7,56(s2)
	lw	a6,52(s2)
	lw	a4,24(s2)
	lw	a3,20(s2)
	lw	a2,16(s2)
	sw	a1,20(sp)
	lw	a1,84(s2)
	lla	a0,.LC18
	sw	a1,16(sp)
	lw	a1,80(s2)
	sw	a1,12(sp)
	lw	a1,76(s2)
	sw	a1,8(sp)
	lw	t6,64(s2)
	mv	a1,s5
	sw	t6,4(sp)
	lw	t6,60(s2)
	sw	t6,0(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	li	a5,-65536
	addi	t3,a5,-1652
	li	t1,2
	add	t3,t3,s0
	li	t4,92
	j	.L125
.L166:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,617
	lla	a3,.LANCHOR0+80
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	a5,-65536
	addi	a5,a5,-1948
	add	a5,a5,s0
	lw	a2,0(a5)
	mv	a1,s2
	lla	a0,.LC13
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,0(s11)
	bleu	a5,s5,.L117
.L159:
	lw	a5,-548(s3)
	bgt	a5,zero,.L116
	j	.L123
.L171:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,595
	lla	a3,.LANCHOR0+80
	lla	a2,.LC3
	lla	a0,.LC11
	call	_printk
	li	a0,-1
	j	.L68
.L117:
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,618
	lla	a3,.LANCHOR0+80
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	mv	a2,s8
	mv	a1,s6
	lla	a0,.LC14
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,0(s11)
	bgtu	a5,s5,.L159
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,619
	lla	a3,.LANCHOR0+80
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a2,-544(s3)
	lw	a1,-1072(s3)
	lla	a0,.LC15
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,0(s11)
	bgtu	a5,s5,.L159
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,620
	lla	a3,.LANCHOR0+80
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a2,-1068(s3)
	lw	a1,-540(s3)
	lla	a0,.LC16
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,0(s11)
	bgtu	a5,s5,.L159
	lw	a1,8(s4)
	li	a4,4096
	addi	a4,a4,621
	lla	a3,.LANCHOR0+80
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a2,-548(s3)
	lw	a1,-1076(s3)
	lla	a0,.LC17
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L159
	.size	cal_dri_config, .-cal_dri_config
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: destroy mutex_overlay\n"
	.text
	.align	1
	.globl	JpegEncClose
	.type	JpegEncClose, @function
JpegEncClose:
	beq	a0,zero,.L179
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	mv	s1,a0
	bleu	a4,a5,.L182
.L174:
	mv	a0,s1
	call	kfree
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L179:
	ret
.L182:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-1645
	lla	a3,.LANCHOR0+96
	lla	a2,.LC3
	lla	a0,.LC19
	call	_printk
	j	.L174
	.size	JpegEncClose, .-JpegEncClose
	.section	.rodata.str1.4
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: \033[40;31mCreate jpegContext error.\033[0m\n"
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: \033[40;31mMUTEX_INIT failed.\033[0m\n"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: init mutex_overlay\n"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: \033[40;31mjpegContext->isp is NULL\033[0m\n"
	.text
	.align	1
	.globl	JpegEncOpen
	.type	JpegEncOpen, @function
JpegEncOpen:
	addi	sp,sp,-32
	li	a5,4096
	li	a4,8192
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s4,8(sp)
	sw	s6,0(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	mv	s2,a0
	mv	s6,a1
	addi	a0,a4,896
	addi	a1,a5,-576
	call	kmalloc_large
	mv	s1,a0
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	beq	a0,zero,.L197
.L184:
	li	s3,8192
	addi	s3,s3,896
	mv	a2,s3
	li	a1,0
	mv	a0,s1
	call	memset
	li	s5,8192
	li	a0,4096
	add	s5,s1,s5
	addi	a0,a0,1340
	sw	s3,-992(s5)
	add	a0,s1,a0
	call	kernel_mutex_init
	lw	a5,0(s4)
	bne	a0,zero,.L198
	li	a4,3
	bleu	a5,a4,.L199
.L189:
	li	a5,4096
	add	a5,s1,a5
	lw	a2,32(s2)
	lw	a3,36(s2)
	lw	a4,40(s2)
	li	a1,8388608
	sw	a1,604(a5)
	li	a1,95
	sw	a1,1188(s1)
	sb	zero,952(a5)
	sw	a2,940(a5)
	sw	a3,944(a5)
	sw	a4,948(a5)
	sw	s6,828(s1)
	call	IspCreate
	sw	a0,824(s1)
	beq	a0,zero,.L200
.L183:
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
.L200:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L183
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1954
	lla	a3,.LANCHOR0+112
	lla	a2,.LC3
	lla	a0,.LC23
	call	_printk
	j	.L183
.L198:
	li	a4,6
	bleu	a5,a4,.L201
.L186:
	beq	s1,zero,.L187
	mv	a0,s1
	call	kfree
.L187:
	li	s1,0
	j	.L183
.L197:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L184
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1980
	lla	a3,.LANCHOR0+112
	lla	a2,.LC3
	lla	a0,.LC20
	call	_printk
	j	.L184
.L201:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1971
	lla	a3,.LANCHOR0+112
	lla	a2,.LC3
	lla	a0,.LC21
	call	_printk
	j	.L186
.L199:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-1967
	lla	a3,.LANCHOR0+112
	lla	a2,.LC3
	lla	a0,.LC22
	call	_printk
	j	.L189
	.size	JpegEncOpen, .-JpegEncOpen
	.section	.rodata.str1.4
	.align	2
.LC24:
	.string	"part:%d hasenc:%d"
	.align	2
.LC25:
	.string	"rst_marker[%d]:%02x %02x"
	.align	2
.LC26:
	.string	"last frame 0xFF 0xD9 idx:%d"
	.align	2
.LC27:
	.string	"%s: %s <%s:%u>: pInputBuffer is null\n"
	.text
	.align	1
	.type	jpegUpdateBitstreamData, @function
jpegUpdateBitstreamData:
	addi	sp,sp,-256
	sw	ra,252(sp)
	sw	s0,248(sp)
	sw	s1,244(sp)
	addi	s0,sp,256
	sw	s2,240(sp)
	sw	s3,236(sp)
	sw	s4,232(sp)
	sw	s5,228(sp)
	sw	s6,224(sp)
	sw	s7,220(sp)
	sw	s10,208(sp)
	sw	s8,216(sp)
	sw	s9,212(sp)
	mv	s1,a0
	li	a2,176
	mv	s2,a1
	li	a1,0
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	addi	a0,s0,-232
	call	memset
	lw	a0,832(s1)
	lw	s7,720(s1)
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	call	BitStreamWriteOffset
	li	a1,-771764224
	lw	s3,4(s2)
	li	a2,-738209792
	li	a3,-704655360
	li	a4,-671100928
	lw	a6,0(s10)
	addi	a4,a4,1791
	addi	a1,a1,255
	addi	a2,a2,767
	addi	a3,a3,1279
	li	a5,4096
	sw	a4,-236(s0)
	add	a5,s1,a5
	sw	a1,-248(s0)
	sw	a2,-244(s0)
	sw	a3,-240(s0)
	li	a4,2
	lw	s6,380(s3)
	lw	s5,940(a5)
	mv	s4,a0
	bleu	a6,a4,.L245
.L203:
	li	a5,8192
	add	a5,s1,a5
	lw	a5,-292(a5)
	beq	a5,zero,.L229
	lw	a5,376(s3)
	lw	a3,0(s10)
	addi	a5,a5,-1
	beq	s6,a5,.L205
	srai	a4,s6,31
	srli	a4,a4,29
	add	a5,s6,a4
	andi	a5,a5,7
	sub	a5,a5,a4
	slli	a5,a5,1
	add	a2,a5,s0
	li	a4,2
	lbu	s8,-248(a2)
	lbu	s9,-247(a2)
	bleu	a3,a4,.L246
	bne	s6,zero,.L204
.L226:
	li	a5,8192
	add	a5,s1,a5
	li	a4,1
	sw	a4,-320(a5)
.L209:
	lw	a5,376(s3)
	addi	a5,a5,-1
	beq	s6,a5,.L227
	lw	a5,944(s1)
	beq	a5,zero,.L210
.L248:
	call	ktime_get
	li	a3,0
	li	a2,1000
	call	__divdi3
	li	a4,8192
	add	a4,s1,a4
	lw	a5,288(s7)
	lw	a4,-292(a4)
	lw	a3,420(s1)
	srli	a5,a5,3
	bne	a4,zero,.L247
.L214:
	lw	a4,416(s1)
	sub	a4,a4,a3
	add	a5,a4,a5
	j	.L215
.L229:
	li	s9,217
	li	s8,255
.L204:
	lw	a5,944(s1)
	bne	a5,zero,.L248
.L210:
	beq	s3,zero,.L212
	lw	a0,8(s3)
	lw	a1,12(s3)
.L211:
	li	a4,8192
	add	a4,s1,a4
	lw	a5,288(s7)
	lw	a4,-292(a4)
	lw	a3,420(s1)
	srli	a5,a5,3
	beq	a4,zero,.L214
.L247:
	beq	s6,zero,.L214
	sub	a5,a5,a3
.L215:
	lw	a3,472(s1)
	sw	a5,-228(s0)
	li	a4,2
	bne	a3,a4,.L216
	sw	zero,472(s1)
.L216:
	lw	a3,40(s2)
	lw	a2,860(s1)
	li	a4,1
	sw	a3,-72(s0)
	sw	a1,-220(s0)
	sw	a4,-216(s0)
	sw	s4,-232(s0)
	sw	a0,-224(s0)
	add	a4,s4,a5
	lbu	a3,920(s1)
	lw	a1,864(s1)
	blt	a4,a2,.L217
	sub	a2,a2,s4
	sub	s2,a5,a2
	beq	a3,zero,.L249
.L219:
	add	a1,a1,s2
	sb	s8,0(a1)
	lw	a5,864(s1)
	add	a5,a5,s2
	sb	s9,1(a5)
	lbu	a5,920(s1)
	beq	a5,zero,.L250
.L222:
	lw	a5,-228(s0)
	li	a4,4096
	add	a4,s1,a4
	addi	a5,a5,2
	slli	a3,a5,3
	sw	a3,700(a4)
	lw	a4,376(s3)
	lw	a3,360(s3)
	lw	a0,832(s1)
	addi	a1,s0,-232
	sw	a5,-228(s0)
	sw	a4,-64(s0)
	sw	s6,-60(s0)
	sw	a3,-68(s0)
	call	BitStreamAddOneBitstream
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L251
	lw	ra,252(sp)
	lw	s0,248(sp)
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
	addi	sp,sp,256
	jr	ra
.L212:
	lw	a4,0(s10)
	li	a5,5
	bleu	a4,a5,.L252
.L213:
	li	a0,0
	li	a1,0
	j	.L211
.L217:
	beq	a3,zero,.L253
.L223:
	addi	a5,a4,2
	bgt	a5,a2,.L224
	add	a1,a1,a4
	sb	s8,0(a1)
	lw	a5,864(s1)
	add	a5,a5,a4
	sb	s9,1(a5)
	lbu	a5,920(s1)
	bne	a5,zero,.L222
	lw	a1,864(s1)
	mv	a0,s5
	li	a3,4
	add	a1,a1,a4
	li	a2,2
	call	__EncAdapterMemFlushCache
	j	.L222
.L224:
	add	a1,a1,a2
	sb	s8,-1(a1)
	lw	a5,864(s1)
	sb	s9,0(a5)
	lbu	a5,920(s1)
	bne	a5,zero,.L222
	lw	a5,860(s1)
	lw	a1,864(s1)
	mv	a0,s5
	addi	a5,a5,-1
	add	a1,a1,a5
	li	a3,4
	li	a2,1
	call	__EncAdapterMemFlushCache
	lw	a1,864(s1)
	mv	a0,s5
	li	a3,4
	li	a2,1
	call	__EncAdapterMemFlushCache
	j	.L222
.L205:
	li	a5,2
	bleu	a3,a5,.L254
	li	s9,217
	li	s8,255
	beq	s6,zero,.L226
.L227:
	li	a5,8192
	add	a5,s1,a5
	sw	zero,-320(a5)
	j	.L204
.L253:
	mv	a2,a5
	add	a1,a1,s4
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a4,-228(s0)
	lw	a5,-232(s0)
	lw	a2,860(s1)
	lw	a1,864(s1)
	add	a4,a4,a5
	j	.L223
.L250:
	lw	a1,864(s1)
	mv	a0,s5
	li	a3,4
	add	a1,a1,s2
	li	a2,2
	call	__EncAdapterMemFlushCache
	j	.L222
.L249:
	add	a1,a1,s4
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a1,864(s1)
	ble	s2,zero,.L219
	li	a3,0
	mv	a2,s2
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a1,864(s1)
	j	.L219
.L251:
	call	__stack_chk_fail
.L254:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1451
	lla	a3,.LANCHOR0+124
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	mv	a1,s6
	lla	a0,.LC26
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	li	s9,217
	li	s8,255
	bne	s6,zero,.L209
	j	.L226
.L246:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1455
	lla	a3,.LANCHOR0+124
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lla	a0,.LC25
	mv	a3,s9
	mv	a2,s8
	mv	a1,s6
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	bne	s6,zero,.L209
	j	.L226
.L252:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1428
	lla	a3,.LANCHOR0+124
	lla	a2,.LC3
	lla	a0,.LC27
	call	_printk
	j	.L213
.L245:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1460
	lla	a3,.LANCHOR0+124
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	a5,8192
	add	a5,s1,a5
	lw	a2,-320(a5)
	lw	a1,380(s3)
	lla	a0,.LC24
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L203
	.size	jpegUpdateBitstreamData, .-jpegUpdateBitstreamData
	.section	.rodata.str1.4
	.align	2
.LC28:
	.string	"F%d pRegConf->bIsMainFrame:%d, pInputbuffer:%p"
	.align	2
.LC29:
	.string	"pAddrPhyY = %p, pAddrPhyC = %p"
	.align	2
.LC30:
	.string	"%s: %s <%s:%u>: Unsupported color format: %d\n"
	.text
	.align	1
	.type	jpegCallback_updateEncodeParamImmediately, @function
jpegCallback_updateEncodeParamImmediately:
	addi	sp,sp,-336
	sw	ra,332(sp)
	sw	s0,328(sp)
	sw	s1,324(sp)
	sw	s2,320(sp)
	sw	s3,316(sp)
	sw	s5,308(sp)
	sw	s6,304(sp)
	sw	s7,300(sp)
	addi	s0,sp,336
	sw	s4,312(sp)
	mv	s2,a1
	mv	s1,a0
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	li	a1,0
	mv	s3,a2
	addi	a0,s0,-304
	li	a2,252
	lw	s4,64(s2)
	call	memset
	lw	a0,516(s1)
	mv	a1,s2
	li	a3,0
	li	a2,0
	call	vcsUpdateRegConfRT
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s7)
	li	s6,2
	lw	s5,164(s2)
	bleu	a5,s6,.L306
.L257:
	lw	a4,36(s2)
	li	a3,1
	beq	a4,a3,.L307
	li	a5,8192
	add	a5,s1,a5
	lw	a5,-292(a5)
	bne	a5,zero,.L308
.L260:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L309
	lw	ra,332(sp)
	lw	s0,328(sp)
	lw	s1,324(sp)
	lw	s2,320(sp)
	lw	s3,316(sp)
	lw	s4,312(sp)
	lw	s5,308(sp)
	lw	s6,304(sp)
	lw	s7,300(sp)
	li	a0,0
	addi	sp,sp,336
	jr	ra
.L308:
	bne	a4,zero,.L260
	lw	a2,20(s3)
	lw	a4,24(s3)
	lw	a5,896(s1)
	sw	a2,-300(s0)
	sw	a4,-296(s0)
	bleu	a5,a3,.L283
	lw	a5,876(s1)
	lw	a3,880(s1)
	addi	a5,a5,15
	addi	a3,a3,15
	andi	a5,a5,-16
	andi	a3,a3,-16
	mul	a5,a5,a3
	srli	a5,a5,2
	add	a4,a4,a5
.L283:
	mv	a3,s5
	mv	a2,s4
	addi	a1,s0,-304
	addi	a0,s1,492
	sw	a4,-292(s0)
	call	vcuUtil_RtUpdataFrameRegParam_Jpeg_thumb
	j	.L260
.L307:
	beq	s3,zero,.L260
	mv	a1,s3
	li	a2,384
	addi	a0,s1,8
	call	memcpy
	li	a5,4096
	add	a5,s1,a5
	lw	a3,1244(a5)
	li	s2,4096
	li	a5,8192
	add	a5,s1,a5
	addi	s2,s2,-1868
	lbu	t3,-1064(a5)
	lw	a6,-1032(a5)
	lw	s6,824(s1)
	lw	a5,896(s1)
	lw	a1,892(s1)
	lw	a4,880(s1)
	add	s2,s1,s2
	beq	a3,zero,.L265
	lw	a3,64(s3)
	lw	t1,876(s1)
	bleu	a4,a3,.L310
.L264:
	li	a3,4096
	add	a3,s1,a3
	lw	a7,1256(a3)
	lw	a0,1252(a3)
	lw	a2,1260(a3)
	lw	a3,1264(a3)
	sw	a0,-320(s0)
	sw	a7,-316(s0)
	sub	t5,a4,a7
	sw	a2,-312(s0)
	bgtu	t5,a3,.L311
.L266:
	lw	a3,-312(s0)
	sub	t1,t1,a0
	bgtu	t1,a3,.L312
.L267:
	srai	a2,a7,31
	andi	a2,a2,7
	add	a2,a2,a7
	srai	a2,a2,3
	mul	a2,a2,a1
	srai	t6,t1,31
	srai	t4,a0,31
	andi	t4,t4,15
	andi	t6,t6,7
	lw	a3,20(s3)
	add	t6,t6,t1
	add	t4,t4,a0
	srai	t1,t5,31
	andi	t4,t4,-16
	slli	a2,a2,3
	andi	t1,t1,7
	add	a2,a2,t4
	add	t1,t1,t5
	li	t5,4096
	add	a3,a3,a2
	add	t5,s1,t5
	andi	a2,t1,-8
	andi	t4,t6,-8
	sw	a2,-308(s0)
	sw	a3,-1668(t5)
	sw	t4,-312(s0)
	mv	a2,a6
	beq	t3,zero,.L313
.L269:
	li	a6,5
	bgtu	a5,a6,.L274
	li	a6,3
	bgtu	a5,a6,.L275
	li	a6,1
	bgtu	a5,a6,.L314
	srli	a5,a7,31
	add	a5,a5,a7
	srai	a5,a5,1
	mul	a5,a5,a1
	add	a5,a5,a0
	add	a5,a2,a5
	mv	a6,a5
.L277:
	li	s7,4096
	add	s7,s1,s7
	li	a4,8192
	sw	a6,-1664(s7)
	sw	a5,-1660(s7)
	add	a4,s1,a4
	lw	a4,-292(a4)
	bne	a4,zero,.L273
	lw	a4,-1636(s7)
	bne	a4,zero,.L273
	addi	a3,s0,-324
	addi	a2,s0,-304
	mv	a1,s2
	addi	a0,s0,-320
	sw	zero,-324(s0)
	call	update_crop_reg_param
	lw	a3,-1668(s7)
	lw	a6,-1664(s7)
	lw	a5,-1660(s7)
	j	.L273
.L310:
	lw	a3,60(s3)
	bgtu	t1,a3,.L264
.L265:
	lw	a3,20(s3)
	li	a2,4096
	add	a2,s1,a2
	sw	zero,-320(s0)
	sw	zero,-316(s0)
	sw	zero,-312(s0)
	sw	zero,-308(s0)
	sw	a3,-1668(a2)
	bne	t3,zero,.L263
	lw	a6,24(s3)
.L263:
	li	a2,4096
	add	a2,s1,a2
	sw	a6,-1664(a2)
	li	a0,3
	bleu	a5,a0,.L315
	addi	a5,a5,-6
	li	a0,1
	bgtu	a5,a0,.L272
	addi	a5,a4,15
	andi	a5,a5,-16
	mul	a5,a5,a1
	srli	a5,a5,1
	add	a5,a5,a6
	sw	a5,-1660(a2)
.L273:
	li	a4,4096
	add	a4,s1,a4
	lw	a4,-1556(a4)
	sw	a3,-300(s0)
	sw	a6,-296(s0)
	sw	a5,-292(s0)
	bne	a4,zero,.L316
.L281:
	lw	a5,1004(s1)
	beq	a5,zero,.L282
	lw	a5,1016(s1)
	beq	a5,zero,.L282
	lw	a5,368(s3)
	beq	a5,zero,.L282
	lw	a5,832(s1)
	lw	a4,844(s1)
	lw	a2,852(s1)
	lw	a5,36(a5)
	lw	a1,136(a4)
	lw	a3,856(s1)
	slli	a5,a5,3
	li	a4,1
	sw	a5,-268(s0)
	sw	a1,-280(s0)
	sw	a2,-276(s0)
	sw	a3,-272(s0)
	sw	a4,-56(s0)
.L282:
	mv	a3,s5
	mv	a2,s4
	addi	a1,s0,-304
	addi	a0,s1,492
	call	vcuUtil_RtUpdataFrameRegParam_Jpeg
	j	.L260
.L315:
	li	a0,1
	bleu	a5,a0,.L272
	addi	a5,a4,15
	andi	a5,a5,-16
	mul	a5,a5,a1
	srli	a5,a5,2
	add	a5,a5,a6
	sw	a5,-1660(a2)
	j	.L273
.L313:
	lw	a2,24(s3)
	j	.L269
.L311:
	mv	t5,a3
	j	.L266
.L312:
	mv	t1,a3
	j	.L267
.L275:
	mul	a1,a1,a7
	add	a1,a1,a0
	add	a5,a2,a1
	mv	a6,a5
	j	.L277
.L316:
	mv	a1,s2
	mv	a0,s6
	mv	a2,s3
	call	ProcessIspbeEmbedInfo
	j	.L281
.L272:
	li	a5,4096
	add	a5,s1,a5
	sw	a6,-1660(a5)
	mv	a5,a6
	j	.L273
.L274:
	addi	t1,a5,-6
	li	t3,1
	bgtu	t1,t3,.L317
	addi	a5,a4,15
	andi	a5,a5,-16
	srli	a6,a1,1
	mul	a5,a5,a1
	srli	a4,a0,31
	add	a4,a4,a0
	srai	a4,a4,1
	mul	a6,a6,a7
	srli	a5,a5,1
	add	a6,a6,a4
	add	a5,a5,a6
	add	a5,a2,a5
	add	a6,a2,a6
	j	.L277
.L314:
	srli	a6,a7,31
	addi	a5,a4,15
	add	a6,a6,a7
	andi	a5,a5,-16
	srli	a7,a1,1
	srai	a6,a6,1
	mul	a5,a5,a1
	srli	a4,a0,31
	add	a4,a4,a0
	srai	a4,a4,1
	mul	a6,a6,a7
	srli	a5,a5,2
	add	a6,a6,a4
	add	a5,a5,a6
	add	a5,a2,a5
	add	a6,a2,a6
	j	.L277
.L317:
	lw	a4,0(s7)
	bleu	a4,a6,.L318
.L280:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1660(a5)
	sw	zero,-1664(a5)
	li	a6,0
	li	a5,0
	j	.L273
.L309:
	sw	s8,296(sp)
	sw	s9,292(sp)
	call	__stack_chk_fail
.L306:
	sw	s8,296(sp)
	sw	s9,292(sp)
	lla	s9,CDC_LOG_LEVEL_NAME
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-951
	lla	a3,.LANCHOR0+148
	lla	a2,.LC3
	lla	a0,.LC4
	li	s8,4096
	call	_printk
	add	s8,s1,s8
	lw	a1,620(s8)
	lw	a2,36(s2)
	mv	a3,s3
	lla	a0,.LC28
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,0(s7)
	bleu	a5,s6,.L319
	lw	s8,296(sp)
	lw	s9,292(sp)
	j	.L257
.L318:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	lla	a3,.LANCHOR0+192
	addi	a4,a4,-1147
	lla	a2,.LC3
	lla	a0,.LC30
	li	s7,4096
	call	_printk
	add	s7,s1,s7
	lw	a3,-1668(s7)
	j	.L280
.L319:
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-950
	lla	a3,.LANCHOR0+148
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a2,24(s3)
	lw	a1,20(s3)
	lla	a0,.LC29
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	s8,296(sp)
	lw	s9,292(sp)
	j	.L257
	.size	jpegCallback_updateEncodeParamImmediately, .-jpegCallback_updateEncodeParamImmediately
	.align	1
	.globl	JpegValidBitStreamFrameNum
	.type	JpegValidBitStreamFrameNum, @function
JpegValidBitStreamFrameNum:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,832(a0)
	call	BitStreamFrameNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	JpegValidBitStreamFrameNum, .-JpegValidBitStreamFrameNum
	.section	.rodata.str1.4
	.align	2
.LC31:
	.string	"pBitsteamFrame ring ring"
	.align	2
.LC32:
	.string	"pBitsteamFrameThumb ring ring"
	.align	2
.LC33:
	.string	"exifAddr = %p, thumbAddr = %p, len = %d, diff = %d"
	.align	2
.LC34:
	.string	"pBitsteamFrameInfo->nFlags: %d"
	.text
	.align	1
	.globl	JpegGetOneBitstream
	.type	JpegGetOneBitstream, @function
JpegGetOneBitstream:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s3,a0
	lw	a0,832(a0)
	mv	s1,a1
	call	BitStreamGetOneBitstream
	beq	a0,zero,.L350
	sw	s2,16(sp)
	li	a2,200
	mv	s2,a0
	li	a1,0
	mv	a0,s1
	sw	s4,8(sp)
	call	memset
	lw	a4,20(s2)
	li	a5,4096
	add	a5,s3,a5
	sw	a4,0(s1)
	lw	a4,16(s2)
	sw	a4,16(s1)
	lw	a2,8(s2)
	lw	a3,12(s2)
	sw	a2,8(s1)
	sw	a3,12(s1)
	lw	a4,160(s2)
	sw	a4,184(s1)
	lw	a4,164(s2)
	sw	a4,188(s1)
	lw	a4,544(a5)
	beq	a4,zero,.L374
	li	a5,4096
	add	a5,s3,a5
	lw	s4,612(a5)
	beq	s4,zero,.L375
.L348:
	lw	a3,0(s2)
	lw	a4,864(s3)
	lw	a5,4(s2)
	lw	a2,860(s3)
	add	a4,a4,a3
	add	a5,a3,a5
	sw	a4,28(s1)
	bgt	a5,a2,.L376
.L342:
	lw	a2,4(s2)
	sw	a2,20(s1)
.L341:
	lbu	a5,920(s3)
	beq	a5,zero,.L377
.L343:
	lw	a5,484(s3)
	beq	a5,zero,.L346
.L378:
	lw	a4,476(s3)
	beq	a4,zero,.L346
	sw	a5,76(s1)
	lw	a5,476(s3)
	sw	a5,68(s1)
	lw	a5,488(s3)
	sw	a5,80(s1)
	lw	a1,480(s3)
.L347:
	lw	a0,60(s1)
	lw	a5,24(s1)
	li	a3,1
	li	a4,8
	add	a5,a5,a0
	add	a5,a5,a2
	sw	a1,72(s1)
	sw	zero,92(s1)
	sw	a5,96(s1)
	sw	a3,84(s1)
	sw	a4,88(s1)
	lw	a5,168(s2)
	li	a0,0
	sw	a5,192(s1)
	lw	a5,172(s2)
	sw	a5,196(s1)
	lw	s2,16(sp)
	lw	s4,8(sp)
.L322:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L374:
	lw	a5,600(a5)
	beq	a5,zero,.L348
	li	a5,4096
	add	a5,s3,a5
	lw	s4,612(a5)
	bne	s4,zero,.L348
	j	.L375
.L376:
	lw	a5,864(s3)
	sw	a5,32(s1)
	lw	a4,860(s3)
	lw	a5,0(s2)
	sub	a2,a4,a5
	sw	a2,20(s1)
	lw	a3,4(s2)
	add	a5,a5,a3
	sub	a5,a5,a4
	sw	a5,24(s1)
	lbu	a5,920(s3)
	bne	a5,zero,.L343
.L377:
	li	a5,4096
	add	a5,s3,a5
	lw	s4,940(a5)
	lw	a1,28(s1)
	li	a3,0
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a1,32(s1)
	beq	a1,zero,.L344
	lw	a2,24(s1)
	li	a3,0
	mv	a0,s4
	call	__EncAdapterMemFlushCache
.L344:
	lw	a1,64(s1)
	beq	a1,zero,.L371
	lw	a2,60(s1)
	mv	a0,s4
	li	a3,0
	call	__EncAdapterMemFlushCache
.L371:
	lw	a5,484(s3)
	lw	a2,20(s1)
	bne	a5,zero,.L378
.L346:
	sw	zero,76(s1)
	sw	zero,68(s1)
	sw	zero,80(s1)
	li	a1,0
	j	.L347
.L375:
	sw	s6,0(sp)
	lw	a0,832(s3)
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	call	BitStreamGetOneBitstreamInfo
	lw	a4,0(s6)
	beq	a0,zero,.L373
	lw	a5,16(a0)
	andi	a5,a5,4
	beq	a5,zero,.L373
	lw	a5,16(s1)
	li	a3,2
	ori	a5,a5,4
	sw	a5,16(s1)
	bleu	a4,a3,.L329
.L349:
	li	a5,8192
	add	a5,s3,a5
	lw	a5,-292(a5)
	beq	a5,zero,.L330
	lw	a5,172(s2)
	bne	a5,zero,.L369
.L330:
	sw	s5,4(sp)
	lw	a0,832(s3)
	call	BitStreamGetOneBitstream
	lw	a4,48(a0)
	li	a5,4096
	add	a5,s3,a5
	sw	a4,-144(a5)
	mv	s5,a0
	lw	a5,52(s5)
	lw	a0,0(a0)
	lw	a1,864(s3)
	lw	a4,860(s3)
	add	a2,a0,a5
	add	a3,a1,a2
	bleu	a2,a4,.L332
	sub	a5,a5,a4
	add	a5,a5,a0
	add	a3,a1,a5
.L332:
	li	a5,4096
	add	a5,s3,a5
	sw	a3,-152(a5)
	lw	a0,56(s5)
	lw	a2,868(s3)
	add	a6,a3,a0
	bgtu	a2,a6,.L379
	sub	a2,a2,a3
	sw	a2,-136(a5)
	lw	s4,56(s5)
	sub	s4,s4,a2
.L334:
	li	a5,4096
	add	a5,s3,a5
	sw	s4,-132(a5)
	lw	a5,0(s2)
	lw	a2,4(s2)
	lw	a3,0(s6)
	add	a5,a5,a2
	ble	a5,a4,.L335
	li	a5,2
	bleu	a3,a5,.L380
.L336:
	lw	a4,0(s5)
	lw	a5,864(s3)
	add	a5,a5,a4
	sw	a5,28(s1)
	lw	a5,4(s5)
	sw	a5,20(s1)
	lw	a4,0(s2)
	lw	a5,864(s3)
	add	a5,a5,a4
	sw	a5,32(s1)
	lw	a4,860(s3)
	lw	a5,0(s2)
	sub	a2,a4,a5
	sw	a2,24(s1)
	lw	a2,864(s3)
	sw	a2,64(s1)
	lw	a2,4(s2)
	add	a5,a5,a2
	sub	a5,a5,a4
	sw	a5,60(s1)
.L337:
	li	a5,2
	bleu	a3,a5,.L340
.L370:
	lw	a2,20(s1)
	lw	s5,4(sp)
	lw	s6,0(sp)
	j	.L341
.L373:
	li	a5,2
	bleu	a4,a5,.L381
.L369:
	lw	a3,0(s2)
	lw	a4,864(s3)
	lw	a5,4(s2)
	lw	a2,860(s3)
	add	a4,a4,a3
	lw	s6,0(sp)
	add	a5,a3,a5
	sw	a4,28(s1)
	ble	a5,a2,.L342
	j	.L376
.L379:
	sw	a0,-136(a5)
	j	.L334
.L335:
	lw	a2,0(s5)
	lw	a5,4(s5)
	add	a5,a2,a5
	bge	a4,a5,.L338
	li	a5,2
	bleu	a3,a5,.L382
.L339:
	lw	a5,864(s3)
	add	a5,a5,a2
	sw	a5,28(s1)
	lw	a4,860(s3)
	lw	a5,0(s5)
	sub	a2,a4,a5
	sw	a2,20(s1)
	lw	a2,864(s3)
	sw	a2,32(s1)
	lw	a2,4(s5)
	add	a5,a5,a2
	sub	a5,a5,a4
	sw	a5,24(s1)
	lw	a5,864(s3)
	lw	a4,0(s2)
	add	a5,a5,a4
	sw	a5,64(s1)
	lw	a5,4(s2)
	sw	a5,60(s1)
	j	.L337
.L338:
	add	a1,a1,a2
	sw	a1,28(s1)
	lw	a5,4(s5)
	sw	a5,20(s1)
	lw	a5,864(s3)
	lw	a4,0(s2)
	add	a5,a5,a4
	sw	a5,32(s1)
	lw	a5,4(s2)
	sw	a5,24(s1)
	j	.L337
.L350:
	li	a0,-1
	j	.L322
.L329:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-668
	lla	a3,.LANCHOR0+220
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	a1,1
	lla	a0,.LC34
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L349
.L380:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	lla	a3,.LANCHOR0+220
	addi	a4,a4,-627
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lla	a0,.LC31
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a3,0(s6)
	j	.L336
.L382:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	lla	a3,.LANCHOR0+220
	lla	a2,.LC3
	addi	a4,a4,-610
	lla	a0,.LC4
	call	_printk
	lla	a0,.LC32
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a3,0(s6)
	lw	a2,0(s5)
	j	.L339
.L340:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-585
	lla	a3,.LANCHOR0+220
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	s4,4096
	add	a5,s3,s4
	lw	a4,-152(a5)
	lw	a1,28(s1)
	lw	a3,-144(a5)
	mv	a2,a4
	lla	a0,.LC33
	sub	a4,a4,a1
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L370
.L381:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-668
	lla	a3,.LANCHOR0+220
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	a1,0
	lla	a0,.LC34
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	s6,0(sp)
	j	.L348
	.size	JpegGetOneBitstream, .-JpegGetOneBitstream
	.section	.rodata.str1.4
	.align	2
.LC35:
	.string	"flags: %d, %d, %d"
	.text
	.align	1
	.globl	JpegFreeOneBitstream
	.type	JpegFreeOneBitstream, @function
JpegFreeOneBitstream:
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
	lbu	a5,920(s1)
	bne	a5,zero,.L385
	sw	s3,204(sp)
	lw	a2,20(s2)
	li	a5,4096
	add	a5,s1,a5
	lw	s3,940(a5)
	bne	a2,zero,.L413
	lw	a1,32(s2)
	beq	a1,zero,.L387
.L417:
	lw	a2,24(s2)
	li	a3,4
	mv	a0,s3
	call	__EncAdapterMemFlushCache
.L387:
	lw	a1,64(s2)
	beq	a1,zero,.L412
	lw	a2,60(s2)
	bne	a2,zero,.L414
.L412:
	lw	s3,204(sp)
.L385:
	lw	a5,0(s2)
	lw	a0,832(s1)
	addi	a1,s0,-216
	sw	a5,-196(s0)
	call	BitStreamReturnOneBitstream
	li	a5,4096
	add	a5,s1,a5
	lw	a4,544(a5)
	bne	a4,zero,.L389
	lw	a5,600(a5)
	bne	a5,zero,.L389
.L390:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L415
	lw	ra,220(sp)
	lw	s0,216(sp)
	lw	s1,212(sp)
	lw	s2,208(sp)
	li	a0,0
	addi	sp,sp,224
	jr	ra
.L389:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,612(a5)
	bne	a5,zero,.L390
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L416
.L392:
	lw	a5,16(s2)
	andi	a5,a5,4
	beq	a5,zero,.L390
	lw	a0,832(s1)
	lw	a5,0(s2)
	addi	a1,s0,-216
	lw	a4,52(a0)
	addi	a5,a5,1
	slt	a4,a5,a4
	neg	a4,a4
	and	a5,a5,a4
	sw	a5,-196(s0)
	call	BitStreamReturnOneBitstream
	j	.L390
.L413:
	lw	a1,28(s2)
	li	a3,4
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	lw	a1,32(s2)
	bne	a1,zero,.L417
	j	.L387
.L414:
	mv	a0,s3
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	s3,204(sp)
	j	.L385
.L415:
	sw	s3,204(sp)
	call	__stack_chk_fail
.L416:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-500
	lla	a3,.LANCHOR0+240
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,16(s2)
	lla	a0,.LC35
	andi	a2,a1,4
	srli	a3,a2,2
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L392
	.size	JpegFreeOneBitstream, .-JpegFreeOneBitstream
	.align	1
	.globl	JpegResetBitStreamFrame
	.type	JpegResetBitStreamFrame, @function
JpegResetBitStreamFrame:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a5,a0,a5
	lw	a1,940(a5)
	lw	a0,832(a0)
	call	BitStreamReset
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	JpegResetBitStreamFrame, .-JpegResetBitStreamFrame
	.section	.rodata.str1.4
	.align	2
.LC36:
	.string	"%s: %s <%s:%u>: vbv_size:%d, coded_frame_num:%d, coded_size:%d, maxFrameLen:%d, start_addr:%p.\n\n"
	.align	2
.LC37:
	.string	"bsp/drivers/ve/cedar-ve/codecb/libcedarc/include/sc_interface.h"
	.align	2
.LC38:
	.string	"GetVbvShareFd: %d"
	.align	2
.LC39:
	.string	"%s: %s <%s:%u>: JpegGetParameter VENC_IndexParamSize..size->nWidth=%d, size->nHeight=%d.\n\n"
	.align	2
.LC40:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set thumb wb yuv buf is null, size is 0 please check\n\033[0m\n"
	.align	2
.LC41:
	.string	"jpeg do not support this %d indexType"
	.text
	.align	1
	.globl	JpegGetParameter
	.type	JpegGetParameter, @function
JpegGetParameter:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	li	a5,1308
	mv	s2,a0
	mv	s3,a2
	beq	a1,a5,.L421
	sw	s1,36(sp)
	mv	s1,a1
	ble	a1,a5,.L465
	li	a5,1056964608
	addi	a5,a5,26
	beq	a1,a5,.L430
	bgt	a1,a5,.L431
	li	a5,1317
	beq	a1,a5,.L432
	li	a5,1056964608
	addi	a5,a5,21
	bne	a1,a5,.L427
	li	a5,4096
	add	a5,a0,a5
	lw	a4,616(a5)
	bne	a4,zero,.L442
	lw	a4,884(a0)
	lw	a3,888(a0)
	mul	a4,a4,a3
	sw	a4,616(a5)
.L442:
	lw	a0,832(s2)
	call	BitStreamFreeBufferSize
	li	a5,4096
	add	a5,s2,a5
	lw	a5,616(a5)
	bge	a0,a5,.L443
.L445:
	li	a5,1
	sw	a5,0(s3)
	lw	s1,36(sp)
.L436:
	li	a0,0
.L420:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L465:
	li	a5,513
	beq	a1,a5,.L423
	bgt	a1,a5,.L424
	li	a5,14
	beq	a1,a5,.L425
	li	a5,17
	bne	a1,a5,.L427
	li	a4,4096
	add	a4,a0,a4
	lw	a5,604(a4)
	li	a1,3
	sw	a5,0(a2)
	lw	a3,832(a0)
	lw	a0,CDC_GLOBAL_LOG_LEVEL
	lw	a6,56(a3)
	sw	a6,4(a2)
	lw	a3,832(s2)
	lw	a7,44(a3)
	sw	a7,8(a2)
	lw	a3,616(a4)
	sw	a3,12(a2)
	lw	a2,864(s2)
	sw	a2,16(s3)
	bleu	a0,a1,.L466
.L462:
	lw	s1,36(sp)
	j	.L436
.L424:
	li	a5,516
	beq	a1,a5,.L428
	li	a5,1281
	bne	a1,a5,.L427
	li	a5,8192
	add	a5,a0,a5
	lw	a4,-1168(a5)
	beq	a4,zero,.L446
	lw	a5,-1172(a5)
	beq	a5,zero,.L446
	li	a0,8192
	addi	a0,a0,-1176
	mv	a1,a2
	add	a0,s2,a0
	call	wbYuv_GetValidBuf
	lw	s1,36(sp)
	j	.L420
.L431:
	li	a5,1056964608
	addi	a5,a5,28
	beq	a1,a5,.L434
	li	a5,1056964608
	addi	a5,a5,36
	bne	a1,a5,.L427
	sw	zero,0(a2)
	lw	a5,944(a0)
	bne	a5,zero,.L444
	li	a5,4096
	add	a5,a0,a5
	lw	a5,612(a5)
	bne	a5,zero,.L444
	lw	a0,0(a0)
	call	VencFbmGetValidBufferNum
	ble	a0,zero,.L462
.L444:
	lw	a4,772(s2)
	li	a5,1
	beq	a4,a5,.L445
	lw	s1,36(sp)
	j	.L436
.L446:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L462
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-382
	lla	a3,.LANCHOR0+264
	lla	a2,.LC3
	lla	a0,.LC40
	call	_printk
	lw	s1,36(sp)
	j	.L436
.L423:
	li	a1,4096
	addi	a1,a1,-312
	mv	a0,a2
	add	a1,s2,a1
	li	a2,856
	call	memcpy
	lw	s1,36(sp)
	j	.L436
.L434:
	li	a5,4096
	add	a5,a0,a5
	lbu	a4,1364(a5)
	sb	a4,1(a2)
	lbu	a5,1365(a5)
	sb	a5,0(a2)
	lw	s1,36(sp)
	j	.L436
.L427:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L447
.L448:
	lw	s1,36(sp)
	li	a0,-1
	j	.L420
.L428:
	li	a1,8192
	addi	a1,a1,-316
	mv	a0,a2
	add	a1,s2,a1
	li	a2,24
	call	memcpy
	lw	s1,36(sp)
	j	.L436
.L425:
	lw	a5,876(a0)
	li	a4,3
	sw	a5,0(a2)
	lw	a6,880(a0)
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sw	a6,4(a2)
	bgtu	a3,a4,.L462
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	addi	a4,a4,-413
	lla	a3,.LANCHOR0+264
	lla	a2,.LC3
	lla	a0,.LC39
	call	_printk
	lw	s1,36(sp)
	j	.L436
.L432:
	lw	s1,832(a0)
	lw	a5,88(s1)
	blt	a5,zero,.L467
.L439:
	sw	a5,0(s3)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L462
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-439
	lla	a3,.LANCHOR0+264
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,0(s3)
	lla	a0,.LC38
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	s1,36(sp)
	j	.L436
.L430:
	li	a5,4096
	mv	a1,a5
	li	a4,256
	add	a5,a0,a5
	addi	a1,a1,1368
	mv	a0,a2
	sb	zero,1380(a5)
	sw	a4,1368(a5)
	sw	a4,1372(a5)
	sw	a4,1376(a5)
	add	a1,s2,a1
	li	a2,1552
	call	memcpy
	lw	s1,36(sp)
	j	.L436
.L421:
	lw	a5,472(a0)
	sw	a5,0(a2)
	j	.L436
.L443:
	sw	zero,0(s3)
	lw	s1,36(sp)
	j	.L436
.L467:
	li	a5,4096
	add	a5,a0,a5
	lw	a5,940(a5)
	lw	a0,24(s1)
	beq	a5,zero,.L468
.L440:
	lw	a5,100(a5)
	jalr	a5
	sw	a0,88(s1)
	lw	a5,832(s2)
	lw	a5,88(a5)
	j	.L439
.L468:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L440
.L466:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	sw	a2,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,-454
	lla	a3,.LANCHOR0+264
	lla	a2,.LC3
	lla	a0,.LC36
	call	_printk
	lw	s1,36(sp)
	j	.L436
.L447:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-356
	lla	a3,.LANCHOR0+264
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	mv	a1,s1
	lla	a0,.LC41
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L448
	.size	JpegGetParameter, .-JpegGetParameter
	.align	1
	.globl	JpegGetBitStreamUnReturnNumVer
	.type	JpegGetBitStreamUnReturnNumVer, @function
JpegGetBitStreamUnReturnNumVer:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,832(a0)
	call	BitStreamGetUnReturnNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	JpegGetBitStreamUnReturnNumVer, .-JpegGetBitStreamUnReturnNumVer
	.align	1
	.globl	JpegGetBitStreamUnReadNumVer
	.type	JpegGetBitStreamUnReadNumVer, @function
JpegGetBitStreamUnReadNumVer:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,832(a0)
	call	BitStreamGetUnReadNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	JpegGetBitStreamUnReadNumVer, .-JpegGetBitStreamUnReadNumVer
	.section	.rodata.str1.4
	.align	2
.LC42:
	.string	"%s: %s <%s:%u>: pCurBufferInfo = %p\n"
	.text
	.align	1
	.type	jpegSetEncppParam.constprop.0.isra.0, @function
jpegSetEncppParam.constprop.0.isra.0:
	addi	sp,sp,-224
	sw	s0,216(sp)
	sw	s1,212(sp)
	sw	s5,196(sp)
	sw	ra,220(sp)
	sw	s2,208(sp)
	sw	s3,204(sp)
	sw	s4,200(sp)
	sw	s6,192(sp)
	sw	s7,188(sp)
	sw	s8,184(sp)
	sw	s9,180(sp)
	sw	s10,176(sp)
	addi	s0,sp,224
	li	a5,4096
	add	a5,a0,a5
	li	a3,1
	li	a4,8192
	add	a4,a0,a4
	lw	s4,824(a0)
	lw	a2, 736(tp)
	sw	a2, -52(s0)
	li	a2, 0
	sw	a3,-1140(a5)
	lw	a3,-1168(a4)
	lw	s3,880(a0)
	lw	a4,544(a5)
	mv	s1,a0
	mv	s5,a1
	beq	a3,zero,.L474
	bne	a4,zero,.L475
	lw	a5,600(a5)
	beq	a5,zero,.L509
.L475:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,612(a5)
	bne	a4,zero,.L479
	lw	a4,560(a5)
	li	a3,1
	sw	a3,-1464(a5)
	sw	a4,-1460(a5)
	lw	a4,1112(s1)
	sw	a4,-1456(a5)
	lw	a4,1164(s1)
	sw	a4,-1452(a5)
.L480:
	mv	s6,s3
.L478:
	lw	a4,896(s1)
	li	a5,4096
	add	s2,s1,a5
	sw	a4,-1868(s2)
	li	a2,144
	li	a1,0
	addi	a0,s0,-196
	call	memset
	lw	t1,876(s1)
	lw	a7,884(s1)
	lw	a6,888(s1)
	li	a3,4
	li	a4,5
	li	a0,1
	li	a1,2
	li	a2,3
	sw	a3,-180(s0)
	sw	a4,-176(s0)
	sw	s6,-208(s0)
	addi	a5,s2,-1828
	sw	t1,-212(s0)
	sw	a7,-204(s0)
	sw	a6,-200(s0)
	sw	a0,-192(s0)
	sw	a1,-188(s0)
	sw	a2,-184(s0)
	addi	a4,s0,-212
	addi	a3,s0,-52
.L481:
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
	bne	a4,a3,.L481
	li	a0,4096
	addi	a0,a0,-1828
	add	a0,s1,a0
	call	pipeline_calculate_sizes
	lw	a5,892(s1)
	li	s7,4096
	add	s7,s1,s7
	addi	a5,a5,15
	andi	a5,a5,-16
	sw	a5,-1860(s7)
	lw	s6,876(s1)
	lw	a4,1244(s7)
	addi	a5,s6,7
	andi	a5,a5,-8
	sw	a5,-1856(s7)
	lw	s8,880(s1)
	addi	a5,s8,7
	andi	a5,a5,-8
	sw	a5,-1852(s7)
	lw	s9,884(s1)
	addi	a5,s9,15
	andi	a5,a5,-16
	sw	a5,-1848(s7)
	lw	s10,888(s1)
	addi	a5,s10,15
	andi	a5,a5,-16
	sw	a5,-1844(s7)
	bne	a4,zero,.L510
	sw	zero,-1628(s7)
	sw	zero,-1636(s7)
.L483:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,1280(a5)
	bne	a4,zero,.L511
	sw	zero,-1592(a5)
	sw	zero,-1636(a5)
.L485:
	addi	a5,s3,7
	andi	a5,a5,-8
	beq	s3,a5,.L486
	beq	s10,s3,.L486
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1592(a5)
	bne	a4,zero,.L486
	addi	s9,s9,7
	addi	s10,s10,7
	li	a4,1
	andi	s9,s9,-8
	andi	s10,s10,-8
	sw	s9,-1576(a5)
	sw	s10,-1572(a5)
	sw	zero,-1584(a5)
	sw	zero,-1580(a5)
	sw	a4,-1592(a5)
	sw	a4,-1636(a5)
.L486:
	lw	a5,496(s1)
	bne	a5,zero,.L487
	addi	s6,s6,15
	addi	s8,s8,15
	andi	s6,s6,-16
	andi	s8,s8,-16
	lw	a4,20(s5)
	mul	s6,s6,s8
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-1668(a5)
	lw	a4,24(s5)
	sw	a4,-1664(a5)
	lw	a4,24(s5)
	srli	s6,s6,2
	add	a4,a4,s6
	sw	a4,-1660(a5)
.L487:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,960(a5)
	li	a5,1
	beq	a4,a5,.L512
.L488:
	li	s3,4096
	add	s2,s1,s3
	lw	a5,1360(s2)
	sw	a5,-1640(s2)
	call	CdcIonGetMemType
	lw	a3,580(s2)
	lw	a4,708(s2)
	lw	a5,712(s2)
	lw	a2,-1132(s2)
	sw	a0,-1152(s2)
	sw	a3,-1552(s2)
	sw	a4,-1148(s2)
	sw	a5,-1144(s2)
	beq	a2,zero,.L489
	add	s3,a2,s3
	lw	a5,-1124(s3)
	bne	a5,zero,.L513
.L489:
	lw	a5,1584(s4)
	beq	a5,zero,.L490
	li	s2,4096
	add	s2,s4,s2
	lw	a5,-1536(s2)
	bne	a5,zero,.L514
.L490:
	lw	a4,976(s1)
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-1116(a5)
	lw	a4,972(s1)
	sw	a4,-1112(a5)
	lw	a4,988(s1)
	sw	zero,-1096(a5)
	sw	a4,-1108(a5)
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L515
	lw	ra,220(sp)
	lw	s0,216(sp)
	lw	s1,212(sp)
	lw	s2,208(sp)
	lw	s3,204(sp)
	lw	s4,200(sp)
	lw	s5,196(sp)
	lw	s6,192(sp)
	lw	s7,188(sp)
	lw	s8,184(sp)
	lw	s9,180(sp)
	lw	s10,176(sp)
	addi	sp,sp,224
	jr	ra
.L474:
	bne	a4,zero,.L475
	lw	a5,600(a5)
	bne	a5,zero,.L475
.L479:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1464(a5)
	j	.L480
.L511:
	li	a0,4096
	mv	a1,a0
	addi	a1,a1,1276
	addi	a0,a0,-1596
	add	a0,s1,a0
	add	a1,s1,a1
	li	a2,36
	call	memcpy
	j	.L485
.L510:
	li	a0,4096
	mv	a1,a0
	addi	a1,a1,1240
	addi	a0,a0,-1632
	add	a0,s1,a0
	add	a1,s1,a1
	li	a2,36
	call	memcpy
	lw	s3,1264(s7)
	j	.L483
.L513:
	li	a1,4096
	addi	a1,a1,-1868
	sw	a2,1580(s4)
	add	a1,s1,a1
	addi	a2,a2,956
	mv	a0,s4
	call	IspSetGdcConfig
	j	.L489
.L512:
	li	s2,4096
	addi	s2,s2,960
	li	a0,4096
	add	s2,s1,s2
	addi	a0,a0,-1440
	mv	a1,s2
	add	a0,s1,a0
	li	a2,280
	call	memcpy
	mv	a0,s2
	addi	a1,s1,624
	call	common_cal_roi_thumb_param
	j	.L488
.L509:
	li	a0,8192
	addi	a0,a0,-1176
	add	a0,s1,a0
	call	wbYuv_RequestEmptyBuf
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	mv	s2,a0
	bleu	a4,a5,.L516
.L476:
	li	a5,4096
	add	a5,s1,a5
	beq	s2,zero,.L477
	li	a3,1
	li	a4,8192
	sw	a3,-1464(a5)
	add	a4,s1,a4
	lw	a4,-1140(a4)
	sw	a4,-1460(a5)
	lw	a4,8(s2)
	sw	a4,-1456(a5)
	lw	a4,12(s2)
	sw	a4,-1452(a5)
	lw	s6,880(s1)
	j	.L478
.L514:
	addi	s5,s4,1584
	addi	s3,s5,956
	mv	a0,s3
	call	mutex_lock
	mv	a1,s5
	mv	a0,s4
	call	init_bounding_box_mem
	mv	a0,s3
	sw	zero,-1536(s2)
	call	mutex_unlock
	j	.L490
.L477:
	sw	zero,-1464(a5)
	sw	zero,-1440(a5)
	sw	zero,-1460(a5)
	sw	zero,-1456(a5)
	sw	zero,-1452(a5)
	lw	s6,880(s1)
	j	.L478
.L515:
	call	__stack_chk_fail
.L516:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,966
	mv	a5,a0
	lla	a3,.LANCHOR0+284
	lla	a2,.LC3
	lla	a0,.LC42
	call	_printk
	j	.L476
	.size	jpegSetEncppParam.constprop.0.isra.0, .-jpegSetEncppParam.constprop.0.isra.0
	.section	.rodata.str1.4
	.align	2
.LC43:
	.string	"inputS = %d, inputW = %d, inputH = %d, outputW = %d, outputH = %d"
	.align	2
.LC44:
	.string	"rotateAngle = %d, Orientation = %d"
	.text
	.align	1
	.type	jpegSetEncppParamThumb.constprop.0.isra.0, @function
jpegSetEncppParamThumb.constprop.0.isra.0:
	addi	sp,sp,-224
	li	a5,8192
	sw	s0,216(sp)
	sw	s1,212(sp)
	sw	ra,220(sp)
	sw	s2,208(sp)
	sw	s3,204(sp)
	sw	s4,200(sp)
	sw	s5,196(sp)
	sw	s6,192(sp)
	sw	s7,188(sp)
	addi	s0,sp,224
	add	a5,a0,a5
	lw	s3,-292(a5)
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	lw	s4,884(a0)
	lw	s5,888(a0)
	mv	s1,a0
	beq	s3,zero,.L518
	lw	a5,876(a0)
	li	a4,4096
	add	a4,a0,a4
	addi	a3,a5,15
	addi	a5,a5,7
	andi	a5,a5,-8
	andi	a3,a3,-16
	sw	a3,-1860(a4)
	sw	a5,-1856(a4)
	lw	a5,880(a0)
	li	s3,0
	addi	a5,a5,7
	andi	a5,a5,-8
.L519:
	li	s2,4096
	add	s2,s1,s2
	lw	s7,-160(s2)
	lw	s6,-156(s2)
	sw	a5,-1852(s2)
	addi	a4,s7,7
	addi	a5,s6,7
	andi	a4,a4,-8
	andi	a5,a5,-8
	sw	a4,-1848(s2)
	sw	a5,-1844(s2)
	li	a2,144
	li	a1,0
	addi	a0,s0,-196
	call	memset
	li	a4,4
	li	a5,5
	li	a1,1
	li	a2,2
	li	a3,3
	sw	a4,-180(s0)
	sw	a5,-176(s0)
	sw	s4,-212(s0)
	sw	s5,-208(s0)
	sw	s7,-204(s0)
	sw	s6,-200(s0)
	addi	s2,s2,-1828
	sw	a1,-192(s0)
	sw	a2,-188(s0)
	sw	a3,-184(s0)
	addi	a5,s0,-212
	addi	a4,s0,-52
.L523:
	lw	a0,0(a5)
	lw	a1,4(a5)
	lw	a2,8(a5)
	lw	a3,12(a5)
	sw	a0,0(s2)
	sw	a1,4(s2)
	sw	a2,8(s2)
	sw	a3,12(s2)
	addi	a5,a5,16
	addi	s2,s2,16
	bne	a5,a4,.L523
	li	a0,4096
	addi	a0,a0,-1828
	add	a0,s1,a0
	call	pipeline_calculate_sizes
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s2)
	li	a5,2
	li	s4,4096
	bleu	a4,a5,.L537
.L524:
	li	a4,4096
	add	a4,s1,a4
	li	a5,8192
	sw	zero,-1464(a4)
	add	a5,s1,a5
	lw	a5,-292(a5)
	beq	a5,zero,.L525
	lw	a3,-128(a4)
	li	a5,-1240768512
	addi	a5,a5,183
	addi	a3,a3,90
	mulh	a5,a3,a5
	srai	a1,a3,31
	li	a2,1
	add	a5,a5,a3
	srai	a5,a5,6
	sub	a5,a5,a1
	sw	a5,-1640(a4)
	andi	a5,a5,-3
	bne	a5,a2,.L526
	lw	a3,-1848(a4)
	lw	a5,-1844(a4)
	sw	a3,-1844(a4)
	sw	a5,-1848(a4)
.L526:
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L538
.L527:
	lw	a4,896(s1)
.L529:
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-1868(a5)
	beq	s3,zero,.L530
	lw	a2,-1848(a5)
	lw	a3,-1844(a5)
	li	a4,1
	sw	zero,-1580(a5)
	sw	zero,-1584(a5)
	sw	a2,-1576(a5)
	sw	a3,-1572(a5)
	sw	a4,-1592(a5)
.L530:
	li	a5,4096
	add	s1,s1,a5
	li	a5,1
	sw	a5,-1096(s1)
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L539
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
.L518:
	li	a4,4096
	add	a4,a0,a4
	lw	a5,560(a4)
	beq	a5,zero,.L520
	li	a4,1
	beq	a5,a4,.L540
	addi	a5,a5,-1
	srl	a4,s4,a5
	addi	a1,a4,7
	andi	a1,a1,-8
	sub	s3,a4,a1
	addi	a3,a4,15
	snez	s3,s3
	srl	a4,s5,a5
	andi	a3,a3,-16
.L522:
	addi	a5,a4,7
	andi	a5,a5,-8
	sub	a4,a4,a5
	li	a2,4096
	add	a2,s1,a2
	snez	a4,a4
	or	s3,a4,s3
	sw	a3,-1860(a2)
	sw	a1,-1856(a2)
	j	.L519
.L520:
	addi	a2,s4,15
	addi	a3,s4,7
	andi	a2,a2,-16
	andi	a3,a3,-8
	addi	a5,s5,7
	sw	a2,-1860(a4)
	sw	a3,-1856(a4)
	andi	a5,a5,-8
	j	.L519
.L525:
	sw	zero,-1592(a4)
	sw	zero,-1640(a4)
.L528:
	lw	a4,1112(s1)
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-1668(a5)
	lw	a2,1164(s1)
	lw	a4,-1444(a5)
	lw	a3,-1448(a5)
	sw	a2,-1664(a5)
	sw	a4,-1652(a5)
	sw	a3,-1656(a5)
	li	a4,0
	j	.L529
.L540:
	srli	a3,s4,3
	addi	a1,a3,7
	andi	a1,a1,-8
	sub	s3,a3,a1
	addi	a3,a3,15
	snez	s3,s3
	andi	a3,a3,-16
	srli	a4,s5,3
	j	.L522
.L539:
	call	__stack_chk_fail
.L537:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1161
	lla	a3,.LANCHOR0+304
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	add	s4,s1,s4
	lw	a5,-1844(s4)
	lw	a4,-1848(s4)
	lw	a3,-1852(s4)
	lw	a2,-1856(s4)
	lw	a1,-1860(s4)
	lla	a0,.LC43
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L524
.L538:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1173
	lla	a3,.LANCHOR0+304
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	a5,4096
	add	a5,s1,a5
	lw	a2,-128(a5)
	lw	a1,-1640(a5)
	lla	a0,.LC44
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	li	a5,8192
	add	a5,s1,a5
	lw	a5,-292(a5)
	bne	a5,zero,.L527
	j	.L528
	.size	jpegSetEncppParamThumb.constprop.0.isra.0, .-jpegSetEncppParamThumb.constprop.0.isra.0
	.section	.rodata.str1.4
	.align	2
.LC45:
	.string	"copyExifDataToVbv"
	.align	2
.LC46:
	.string	"%s: %s <%s:%u>: not need do copyExifDataToVbv: thumbBaseAddVir = %p, exifLength = %d\n"
	.align	2
.LC47:
	.string	"%s: %s <%s:%u>: vbv buffer not enought when copy exif-data to vbv: validSize = %d, exifSize = %d\n"
	.text
	.align	1
	.type	copyExifDataToVbv.isra.0, @function
copyExifDataToVbv.isra.0:
	addi	sp,sp,-224
	sw	s0,216(sp)
	sw	s1,212(sp)
	sw	s6,192(sp)
	sw	ra,220(sp)
	sw	s2,208(sp)
	sw	s3,204(sp)
	sw	s4,200(sp)
	sw	s5,196(sp)
	addi	s0,sp,224
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s6)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	li	a5,2
	mv	s1,a0
	bleu	a4,a5,.L557
.L542:
	li	s2,4096
	li	a2,176
	li	a1,0
	add	s2,s1,s2
	addi	a0,s0,-216
	lw	s5,940(s2)
	call	memset
	lw	a0,832(s1)
	call	BitStreamWriteOffset
	mv	s4,a0
	lw	a0,832(s1)
	call	BitStreamFreeBufferSize
	lw	s3,1056(s1)
	beq	s3,zero,.L543
	lw	a2,1072(s1)
	beq	a2,zero,.L543
	bltu	a0,a2,.L558
	lw	a5,1328(s2)
	lw	t3,1332(s2)
	lw	t1,1336(s2)
	lw	a4,864(s1)
	li	s6,4
	sub	a5,a5,s3
	li	a6,-1
	li	a7,-1
	mv	a3,s6
	mv	a1,s3
	mv	a0,s5
	sw	a2,-212(s0)
	sw	s4,-216(s0)
	sw	a5,-164(s0)
	add	s4,a4,s4
	sw	t3,-168(s0)
	sw	t1,-160(s0)
	sw	s6,-200(s0)
	sw	a6,-208(s0)
	sw	a7,-204(s0)
	call	__EncAdapterMemFlushCache
	lw	a2,-212(s0)
	lw	a5,-216(s0)
	lw	s2,860(s1)
	add	a4,a2,a5
	blt	a4,s2,.L547
	lbu	a4,920(s1)
	sub	s2,s2,a5
	sub	s6,a2,s2
	beq	a4,zero,.L559
.L548:
	mv	a2,s2
	mv	a1,s3
	mv	a0,s4
	call	memcpy
	lw	a0,864(s1)
	mv	a2,s6
	add	a1,s3,s2
	call	memcpy
	lbu	a5,920(s1)
	beq	a5,zero,.L560
.L550:
	lw	a2,-212(s0)
	mv	a1,s3
	mv	a0,s5
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a0,832(s1)
	addi	a1,s0,-216
	call	BitStreamAddOneBitstream
.L541:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L561
	lw	ra,220(sp)
	lw	s0,216(sp)
	lw	s1,212(sp)
	lw	s2,208(sp)
	lw	s3,204(sp)
	lw	s4,200(sp)
	lw	s5,196(sp)
	lw	s6,192(sp)
	addi	sp,sp,224
	jr	ra
.L560:
	mv	a2,s2
	mv	a1,s4
	mv	a0,s5
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a1,864(s1)
	mv	a2,s6
	mv	a0,s5
	li	a3,4
	call	__EncAdapterMemFlushCache
	j	.L550
.L559:
	mv	a2,s2
	mv	a1,s4
	mv	a0,s5
	li	a3,0
	call	__EncAdapterMemFlushCache
	lw	a1,864(s1)
	mv	a2,s6
	mv	a0,s5
	li	a3,0
	call	__EncAdapterMemFlushCache
	j	.L548
.L547:
	lw	s2,1072(s1)
	mv	a1,s3
	mv	a0,s4
	mv	a2,s2
	call	memcpy
	lbu	a5,920(s1)
	bne	a5,zero,.L550
	mv	a3,s6
	mv	a2,s2
	mv	a1,s4
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lbu	a5,920(s1)
	bne	a5,zero,.L550
	mv	a3,s6
	mv	a2,s2
	mv	a1,s4
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	j	.L550
.L558:
	lw	a4,0(s6)
	li	a5,5
	bgtu	a4,a5,.L541
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	mv	a6,a2
	mv	a5,a0
	addi	a4,a4,-1536
	lla	a3,.LANCHOR0+328
	lla	a2,.LC3
	lla	a0,.LC47
	call	_printk
	j	.L541
.L543:
	lw	a4,0(s6)
	li	a5,5
	bgtu	a4,a5,.L541
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	lw	a6,1072(s1)
	li	a4,4096
	mv	a5,s3
	addi	a4,a4,-1542
	lla	a3,.LANCHOR0+328
	lla	a2,.LC3
	lla	a0,.LC46
	call	_printk
	j	.L541
.L561:
	call	__stack_chk_fail
.L557:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1554
	lla	a3,.LANCHOR0+328
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lla	a0,.LC45
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L542
	.size	copyExifDataToVbv.isra.0, .-copyExifDataToVbv.isra.0
	.section	.rodata.str1.4
	.align	2
.LC48:
	.string	"/tmp/thumb_%u_%ux%u.yuv"
	.align	2
.LC49:
	.string	"\0013sunxi:sunxi_ve filp_open failed for %s: %ld\n"
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: open thumb data file failed: %s\n"
	.align	2
.LC51:
	.string	"%s: %s <%s:%u>: param error: fp = %p, y_vir = %p, c_vir = %p, thumb_w = %d, thumb_h = %d\n"
	.text
	.align	1
	.type	saveThumbPicData.isra.0, @function
saveThumbPicData.isra.0:
	addi	sp,sp,-208
	sw	s0,200(sp)
	sw	s1,196(sp)
	sw	s2,192(sp)
	sw	s3,188(sp)
	addi	s0,sp,208
	sw	ra,204(sp)
	mv	s1,a0
	li	a2,128
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	addi	a0,s0,-164
	li	a1,0
	li	s2,4096
	call	memset
	add	s2,s1,s2
	lw	a5,1324(s2)
	lw	s3,940(s2)
	beq	a5,zero,.L586
.L567:
	lw	a1,1104(s1)
	beq	a1,zero,.L585
	lw	a4,1156(s1)
	beq	a4,zero,.L585
	lw	a4,1076(s1)
	beq	a4,zero,.L585
	lw	a4,1080(s1)
	beq	a4,zero,.L585
	lw	a2,1092(s1)
	li	a3,0
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	lw	a2,1144(s1)
	lw	a1,1156(s1)
	mv	a0,s3
	li	a3,0
	li	s2,4096
	call	__EncAdapterMemFlushCache
	add	s2,s1,s2
	lw	a0,1324(s2)
	beq	a0,zero,.L562
	lw	a2,1076(s1)
	lw	a1,1104(s1)
	addi	a3,a0,40
	call	kernel_write
	lw	a0,1324(s2)
	beq	a0,zero,.L562
	lw	a2,1080(s1)
	lw	a1,1156(s1)
	addi	a3,a0,40
	call	kernel_write
.L562:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L587
	lw	ra,204(sp)
	lw	s0,200(sp)
	lw	s1,196(sp)
	lw	s2,192(sp)
	lw	s3,188(sp)
	addi	sp,sp,208
	jr	ra
.L586:
	lw	a4,592(s2)
	lw	a3,588(s2)
	lw	a2,928(s1)
	lla	a1,.LC48
	addi	a0,s0,-164
	call	sprintf
	addi	a0,s0,-164
	li	a2,420
	li	a1,577
	call	filp_open
	li	a4,-4096
	mv	a5,a0
	bgtu	a0,a4,.L588
	sw	a0,1324(s2)
	bne	a0,zero,.L567
	sw	s4,184(sp)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,5
	bleu	a4,a5,.L589
	lw	s4,184(sp)
	j	.L562
.L585:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
.L568:
	li	a3,5
	bgtu	a4,a3,.L562
	li	a4,4096
	add	a4,s1,a4
	lw	a3,592(a4)
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a1,20(a2)
	sw	a3,4(sp)
	lw	a3,588(a4)
	lw	a7,1156(s1)
	lw	a6,1104(s1)
	li	a4,4096
	sw	a3,0(sp)
	addi	a4,a4,-1620
	lla	a3,.LANCHOR0+348
	lla	a2,.LC3
	lla	a0,.LC51
	call	_printk
	j	.L562
.L587:
	sw	s4,184(sp)
	call	__stack_chk_fail
.L589:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a5,s0,-164
	addi	a4,a4,-1626
	lla	a3,.LANCHOR0+348
	lla	a2,.LC3
	lla	a0,.LC50
	call	_printk
	lw	a5,1324(s2)
	beq	a5,zero,.L590
	lw	s4,184(sp)
	j	.L567
.L588:
	mv	a2,a0
	sw	a0,-180(s0)
	addi	a1,s0,-164
	lla	a0,.LC49
	call	_printk
	lw	a5,-180(s0)
	sw	a5,1324(s2)
	j	.L567
.L590:
	lw	a4,0(s4)
	lw	s4,184(sp)
	j	.L568
	.size	saveThumbPicData.isra.0, .-saveThumbPicData.isra.0
	.section	.rodata.str1.4
	.align	2
.LC52:
	.string	"%s: %s <%s:%u>: \033[40;31mvcsCreate failed\033[0m\n"
	.align	2
.LC53:
	.string	"%s: %s <%s:%u>: \033[40;31mEncAdapterMemPalloc pBufVirAddr_OutputFrameReg fail\n\033[0m\n"
	.text
	.align	1
	.type	jpegInitVcs.isra.0, @function
jpegInitVcs.isra.0:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s1,148(sp)
	addi	s0,sp,160
	sw	s2,144(sp)
	sw	s3,140(sp)
	sw	ra,156(sp)
	li	a5,4096
	lw	a4,824(a0)
	addi	a5,a5,-1868
	add	a5,a0,a5
	addi	s2,a0,492
	mv	s1,a0
	lw	a3, 736(tp)
	sw	a3, -36(s0)
	li	a3, 0
	li	a2,96
	sw	a4,776(a0)
	sw	a5,780(a0)
	sw	s2,784(a0)
	li	a1,0
	addi	a0,s0,-132
	call	memset
	lw	a2,944(s1)
	li	a4,8192
	lw	t6,948(s1)
	lw	t5,956(s1)
	lw	t4,960(s1)
	mv	a5,a4
	li	s3,4096
	lw	t0,952(s1)
	lw	t3,984(s1)
	lw	t1,924(s1)
	lw	a7,832(s1)
	lw	a6,1016(s1)
	lw	a0,884(s1)
	lw	a1,1004(s1)
	add	a3,s1,s3
	addi	a4,a4,-992
	addi	a5,a5,-1004
	add	a4,s1,a4
	add	a5,s1,a5
	sw	a2,-144(s0)
	lw	a2,612(a3)
	sw	t6,-140(s0)
	sw	t5,-124(s0)
	lla	t6,ispSetupPause
	lla	t5,ispGetOnlineParam
	sw	t4,-120(s0)
	sw	a4,-116(s0)
	lla	t4,ispUpdateOnlineParam
	addi	a4,s1,776
	sw	a5,-112(s0)
	li	a5,1
	sw	t0,-108(s0)
	sw	t6,-104(s0)
	sw	t5,-100(s0)
	sw	t4,-96(s0)
	sw	t3,-92(s0)
	sw	a4,-88(s0)
	sw	t1,-84(s0)
	sw	a7,-56(s0)
	sw	a6,-52(s0)
	sw	a0,-48(s0)
	sw	a1,-44(s0)
	sw	a5,-136(s0)
	sw	a5,-128(s0)
	beq	a2,zero,.L593
	lw	a4,876(s1)
	lw	a1,880(s1)
	lw	a2,704(a3)
	sw	a5,-76(s0)
	mul	a4,a4,a1
	li	a3,73728000
	mul	a4,a4,a2
	bge	a4,a3,.L606
.L593:
	lw	a5,976(s1)
	beq	a5,zero,.L595
	li	a5,1
	sw	a5,-80(s0)
.L595:
	addi	a0,s0,-144
	call	vcsCreate
	sw	a0,516(s1)
	beq	a0,zero,.L607
.L596:
	lla	a3,jpegCallback_encodeDone
	lla	a4,jpegCallback_checkOnlineTakePictureIsUse
	lla	a5,JpegResetupBsAddr
	lla	a1,jpegCallback_checkBitstreamBufIsFull
	lla	a2,jpegCallback_updateEncodeParamImmediately
	sw	a1,740(s1)
	sw	a2,744(s1)
	sw	a3,748(s1)
	sw	a4,752(s1)
	sw	a5,760(s1)
	mv	a2,s1
	addi	a1,s1,740
	call	vcsSetCallbackSubEnc
	lw	a2,908(s1)
	lw	a3,912(s1)
	lw	a1,904(s1)
	li	a5,1
	li	a4,512
	sw	a4,508(s1)
	sw	a5,504(s1)
	sw	a5,492(s1)
	mv	a0,s2
	call	vcuUtil_CreatFrameRegBuf
	li	a5,4096
	lw	a4,700(s1)
	addi	a5,a5,1536
	sw	a5,704(s1)
	mv	a2,a5
	beq	a4,zero,.L608
.L597:
	lw	a1,576(s1)
	lw	a0,516(s1)
	call	vcsSetFrameRegBufSize
	li	a5,1
	sw	a5,772(s1)
.L591:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L609
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	addi	sp,sp,160
	jr	ra
.L606:
	sw	a5,-72(s0)
	j	.L593
.L608:
	lw	a0,kmalloc_caches+52
	li	a1,4096
	addi	a1,a1,-576
	call	kmalloc_trace
	mv	s2,a0
	beq	a0,zero,.L610
	lw	a2,704(s1)
	li	a1,0
	sw	a2,-148(s0)
	call	memset
	li	a1,4096
	mv	a3,a1
	mv	a4,a1
	mv	a5,a1
	addi	a3,a3,-1536
	addi	a1,a1,-2048
	addi	a4,a4,-1024
	addi	a5,a5,-512
	add	a4,s2,a4
	add	a5,s2,a5
	addi	t1,s2,512
	addi	a7,s2,1024
	addi	a6,s2,1536
	add	a1,s2,a1
	add	a3,s2,a3
	li	a0,8192
	sw	a5,736(s1)
	sw	s2,700(s1)
	sw	s2,708(s1)
	sw	t1,712(s1)
	sw	a7,716(s1)
	sw	a6,720(s1)
	sw	a1,724(s1)
	sw	a3,728(s1)
	sw	a4,732(s1)
	add	a5,s1,a0
	lw	a4,-992(a5)
	lw	a2,-148(s0)
	add	a4,a4,a2
	sw	a4,-992(a5)
	j	.L597
.L607:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L596
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-2039
	lla	a3,.LANCHOR0+368
	lla	a2,.LC3
	lla	a0,.LC52
	call	_printk
	lw	a0,516(s1)
	j	.L596
.L609:
	call	__stack_chk_fail
.L610:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L591
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-2013
	lla	a3,.LANCHOR0+368
	lla	a2,.LC3
	lla	a0,.LC53
	call	_printk
	j	.L591
	.size	jpegInitVcs.isra.0, .-jpegInitVcs.isra.0
	.section	.rodata.str1.4
	.align	2
.LC54:
	.string	"\n**********Ch[%d] JPEG F%d,%d BaseInfo Start**********\n"
	.align	2
.LC55:
	.string	"6fbe906c5dbd1d02c9952b8ee3883a700638801d"
	.align	2
.LC56:
	.string	"CommitVersion: %s\n"
	.align	2
.LC57:
	.string	"InputFormat: %s, OutputFormat: %s, ColourSpace: %s\n"
	.align	2
.LC58:
	.string	"Link: Isp2Ve:%d Ve2Isp:%d, IspBe:%d(Embed:%d, Sharp:%d, Contrast:%d)\n"
	.align	2
.LC59:
	.string	"Mode:%d, RcMode: %d, Quality: %d, Rotation: %d\n"
	.align	2
.LC60:
	.string	"BitRate(bps): %d\n"
	.align	2
.LC62:
	.string	"BitRange(bps): Rate[%d,%d], Ratio:%d%%, Th:%d, Step{%d,%d}, Delay{%d,%d}, Quality[%d,%d]\n"
	.align	2
.LC63:
	.string	"PicSize: %u(%u)x%u->(%u,%u)%ux%u->%ux%u\n"
	.align	2
.LC64:
	.string	"PicSize: %u(%u)x%u->%ux%u\n"
	.align	2
.LC65:
	.string	"ThumbSize: %dx%d\n"
	.align	2
.LC66:
	.string	"DropFrameCnt: %d\n"
	.align	2
.LC67:
	.string	"HwTime(us): enc{min:%lld, Avg:%lld, Max:%lld}, Empty{Cur:%d, Avg:%d, Max:%d}\n"
	.align	2
.LC68:
	.string	"SwTime(us): Num:%d, Enc{Cur:%lld, Avg:%lld, Max:%lld}, Empty{Cur:%d, Avg:%d, Max:%d}\n"
	.align	2
.LC69:
	.string	"VBV(Byte): Main:%d, Th:%d, Thumb:%d\n"
	.align	2
.LC70:
	.string	"MemCost(byte): CPU:%d, ION{Vcu:%d, Encpp:%d, Total:%d}\n"
	.align	2
.LC71:
	.string	"**********Ch[%d] JPEG F%d,%d BaseInfo End**********\n\n"
	.align	2
.LC72:
	.string	"%s: %s <%s:%u>: \033[40;31mbase proc info %dbytes is larger than %dbytes\033[0m\n"
	.align	2
.LC73:
	.string	"setup proc info: base_data = %p, base_size = %d, id = %d"
	.text
	.align	1
	.type	jpegUpdateProcInfo, @function
jpegUpdateProcInfo:
	addi	sp,sp,-112
	li	a5,4096
	sw	s0,104(sp)
	sw	s1,100(sp)
	addi	s0,sp,112
	sw	s6,80(sp)
	sw	ra,108(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	add	a5,a0,a5
	lw	s3,764(a5)
	li	a2,4096
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	mv	s1,a0
	addi	a2,a2,-2048
	mv	a0,s3
	li	a1,0
	lw	s5,824(s1)
	sw	zero,-72(s0)
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	call	memset
	lw	a4,896(s1)
	li	a5,19
	li	s6,0
	beq	a4,a5,.L642
.L612:
	li	a4,8192
	li	s2,4096
	add	s2,s1,s2
	add	a4,s1,a4
	lw	a5,608(s2)
	lw	a1,-1000(a4)
	lw	a2,-1004(a4)
	lw	a3,604(s2)
	mv	a0,s3
	add	a2,a2,a1
	add	a3,a3,a5
	add	a3,a3,a2
	sw	a3,-1008(a4)
	lw	a4,620(s2)
	lw	a3,624(s2)
	lw	a2,760(s2)
	lla	a1,.LC54
	call	sprintf
	mv	s4,a0
	lla	a2,.LC55
	lla	a1,.LC56
	add	a0,s3,a0
	call	sprintf
	lw	a5,896(s1)
	lw	a4,716(s2)
	lw	a3,900(s1)
	add	a5,s6,a5
	slli	a5,a5,4
	addi	s4,s4,56
	lla	a0,.LANCHOR1
	lla	a1,.LANCHOR1+176
	lla	a2,.LANCHOR1+240
	slli	a4,a4,4
	slli	a3,a3,4
	add	a2,a2,a5
	add	a4,a0,a4
	add	a3,a1,a3
	add	a0,s3,s4
	lla	a1,.LC57
	call	sprintf
	lbu	a7,606(s5)
	lbu	a6,605(s5)
	lw	a5,-1556(s2)
	lw	a4,-1560(s2)
	lbu	a3,1364(s2)
	lbu	a2,1365(s2)
	add	s4,a0,s4
	add	a0,s3,s4
	lla	a1,.LC58
	call	sprintf
	lw	a5,1360(s2)
	lw	a4,1188(s1)
	lw	a3,632(s2)
	lw	a2,612(s2)
	add	s4,a0,s4
	add	a0,s3,s4
	lla	a1,.LC59
	call	sprintf
	lw	a4,632(s2)
	li	a5,1
	add	s4,a0,s4
	beq	a4,a5,.L643
.L613:
	li	a1,4096
	add	a1,s1,a1
	lw	a7,1244(a1)
	lw	a2,876(s1)
	lw	a3,892(s1)
	lw	a4,880(s1)
	lw	a5,884(s1)
	lw	a6,888(s1)
	add	a0,s3,s4
	beq	a7,zero,.L614
	lw	t3,1256(a1)
	lw	t1,1252(a1)
	lw	a7,1260(a1)
	sw	a6,8(sp)
	sw	a5,4(sp)
	lw	a5,1264(a1)
	mv	a6,t3
	lla	a1,.LC63
	sw	a5,0(sp)
	mv	a5,t1
	call	sprintf
	add	s5,a0,s4
.L615:
	li	a5,4096
	add	a5,s1,a5
	lw	a2,-160(a5)
	beq	a2,zero,.L616
	lw	a3,-156(a5)
	bne	a3,zero,.L644
.L616:
	li	s4,4096
	add	s4,s1,s4
	lw	a2,628(s4)
	lla	a1,.LC66
	add	a0,s3,s5
	li	s2,8192
	add	s2,s1,s2
	call	sprintf
	lw	a1,-380(s2)
	lw	a6,-424(s2)
	lw	a7,-420(s2)
	lw	a4,-416(s2)
	lw	a5,-412(s2)
	lw	a2,-432(s2)
	lw	a3,-428(s2)
	sw	a1,8(sp)
	lw	a1,-392(s2)
	add	s5,a0,s5
	add	a0,s3,s5
	sw	a1,4(sp)
	lw	a1,-400(s2)
	sw	a1,0(sp)
	lla	a1,.LC67
	call	sprintf
	lw	a3,-344(s2)
	lw	a6,-824(s2)
	lw	a7,-820(s2)
	lw	a5,-828(s2)
	lw	a4,-832(s2)
	lw	a2,624(s4)
	sw	a3,16(sp)
	lw	a3,-356(s2)
	add	s5,a0,s5
	add	a0,s3,s5
	sw	a3,12(sp)
	lw	a3,-364(s2)
	lla	a1,.LC68
	sw	a3,8(sp)
	lw	t1,-952(s2)
	lw	t2,-948(s2)
	sw	t1,0(sp)
	sw	t2,4(sp)
	call	sprintf
	lw	a4,608(s4)
	lw	a3,616(s4)
	lw	a2,604(s4)
	add	s5,a0,s5
	lla	a1,.LC69
	add	a0,s3,s5
	call	sprintf
	lw	a5,-1008(s2)
	lw	a4,-1000(s2)
	lw	a3,-1004(s2)
	lw	a2,-992(s2)
	add	s2,a0,s5
	add	a0,s3,s2
	lla	a1,.LC70
	call	sprintf
	lw	a4,620(s4)
	lw	a3,624(s4)
	lw	a2,760(s4)
	add	s2,a0,s2
	add	a0,s3,s2
	lla	a1,.LC71
	call	sprintf
	li	a6,4096
	add	a0,a0,s2
	addi	a6,a6,-2048
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s2)
	bgtu	a0,a6,.L645
	sw	a0,768(s4)
	beq	a0,zero,.L623
.L619:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,764(a5)
	sw	a0,-68(s0)
	sw	a5,-72(s0)
.L623:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,776(a5)
	bne	a5,zero,.L620
.L624:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,760(a5)
	li	a5,2
	sw	a3,-56(s0)
	bleu	a4,a5,.L646
.L621:
	lw	a5,908(s1)
	lw	a0,912(s1)
	addi	a1,s0,-72
	lw	a5,100(a5)
	jalr	a5
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L647
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	addi	sp,sp,112
	jr	ra
.L620:
	li	a3,4096
	add	a3,s1,a3
	lw	a3,772(a3)
	sw	a5,-60(s0)
	sw	a3,-64(s0)
	j	.L624
.L614:
	lla	a1,.LC64
	call	sprintf
	add	s5,a0,s4
	j	.L615
.L642:
	lbu	a5,919(s1)
	li	s6,3
	bne	a5,zero,.L612
	lbu	a5,918(s1)
	li	s6,2
	bne	a5,zero,.L612
	lbu	a5,917(s1)
	snez	s6,a5
	j	.L612
.L643:
	sw	s7,76(sp)
	lw	a2,636(s2)
	lla	a1,.LC60
	add	a0,s3,s4
	call	sprintf
	lw	a1,.LC61
	mv	s5,a0
	lw	a0,648(s2)
	lw	s7,660(s2)
	lw	s6,656(s2)
	call	__mulsf3
	call	__fixsfsi
	lw	a5,676(s2)
	lw	a3,640(s2)
	lw	a2,644(s2)
	add	s5,s5,s4
	lw	s4,652(s2)
	sw	a5,12(sp)
	lw	a5,672(s2)
	mv	a4,a0
	mv	a7,s7
	sw	a5,8(sp)
	lw	a1,668(s2)
	mv	a5,s4
	mv	a6,s6
	sw	a1,4(sp)
	lw	a1,664(s2)
	add	a0,s3,s5
	sw	a1,0(sp)
	lla	a1,.LC62
	call	sprintf
	lw	s7,76(sp)
	add	s4,a0,s5
	j	.L613
.L644:
	add	a0,s3,s5
	lla	a1,.LC65
	call	sprintf
	add	s5,s5,a0
	j	.L616
.L645:
	li	a5,6
	bleu	a4,a5,.L618
	lw	a0,768(s4)
	bne	a0,zero,.L619
	lw	a5,776(s4)
	bne	a5,zero,.L620
	lw	a5,760(s4)
	sw	a5,-56(s0)
	j	.L621
.L647:
	sw	s7,76(sp)
	call	__stack_chk_fail
.L646:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,396
	lla	a3,.LANCHOR0+404
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a3,-56(s0)
	lw	a2,-68(s0)
	lw	a1,-72(s0)
	lla	a0,.LC73
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L621
.L618:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,370
	mv	a5,a0
	lla	a3,.LANCHOR0+380
	lla	a2,.LC3
	lla	a0,.LC72
	call	_printk
	lw	a0,768(s4)
	lw	a4,0(s2)
	beq	a0,zero,.L623
	j	.L619
	.size	jpegUpdateProcInfo, .-jpegUpdateProcInfo
	.section	.rodata.str1.4
	.align	2
.LC74:
	.string	"%s: %s <%s:%u>: \033[40;31mpRegConf->mBufInfo.nOutBufSize is overflow: %d, %d\033[0m\n"
	.align	2
.LC75:
	.string	"wbyuv: encoding_list[%p]->valid_list"
	.align	2
.LC76:
	.string	"%s: %s <%s:%u>: bFrameError[%d],bDrop[%d],vbv(Byte) info: %dx%d, ch:%d, Total:%d, Unused:%d, Valid:%d, ValidFrmN:%d, Th:%d\n"
	.align	2
.LC77:
	.string	"%s: %s <%s:%u>: bFrameErrorFlag is 1, make next frame to ForceKeyFrame\n"
	.align	2
.LC78:
	.string	"part:%d hasenc:%d bOnlyExif:%d bIsMainFrame:%d"
	.align	2
.LC79:
	.string	"pRegConf->bIsMainFrame = %d, bEnableThumb = %d, bOnlineChannel = %d"
	.align	2
.LC80:
	.string	"first frame exif"
	.align	2
.LC81:
	.string	"sencod jpg not exif"
	.align	2
.LC82:
	.string	"thumb_sw_vbv_len:%u, stm_len:%u, thumb_hw_vbv_offset:%u, thumbnail_length:%d"
	.align	2
.LC83:
	.string	"%s: %s <%s:%u>: note: jpg thumbnail no buffer turn back, thumb buffer not enough.\n"
	.align	2
.LC84:
	.string	"%x,%x,%x,%x,"
	.align	2
.LC85:
	.string	"thumbnail_length: %d"
	.align	2
.LC86:
	.string	"%s: %s <%s:%u>: \033[40;31mthumbnail_length %d is too large, drop it.\033[0m\n"
	.align	2
.LC87:
	.string	"exifLength = %d, out_buffer_offset = %d, thumbnail_length = %d"
	.align	2
.LC88:
	.string	"out_buffer_offset = %d, thumbLen = %d"
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: \033[40;31mF%d exif_thumb_total_size is larger than 65536, it would cause syntax error!\033[0m\n"
	.align	2
.LC90:
	.string	"first frame exif cur_part_num:%d"
	.align	2
.LC91:
	.string	"sencod jpg not exif cur_part_num:%d"
	.align	2
.LC92:
	.string	"bIsMainFrame:%d, cur_part_num:%d"
	.align	2
.LC93:
	.string	"%s: %s <%s:%u>: \033[40;31mthe pEnc->pCbVencoder is null\033[0m\n"
	.align	2
.LC94:
	.string	"HW(%d) empty:%lld. SW(%d) par:%lld, empyt:%lld."
	.align	2
.LC95:
	.string	"here: should do someting"
	.text
	.align	1
	.type	jpegCallback_encodeDone, @function
jpegCallback_encodeDone:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	ra,108(sp)
	sw	s2,96(sp)
	sw	s7,76(sp)
	addi	s0,sp,112
	lw	s2,0(a1)
	lw	a6,704(a0)
	li	a4,4096
	lw	a5,108(s2)
	add	a4,a0,a4
	mv	s1,a0
	lw	s7,4(a1)
	lw	a0,940(a4)
	bgtu	a5,a6,.L747
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	lw	a2,112(s2)
	mv	s3,a1
	lw	a1,124(s2)
	li	a3,0
	li	s5,8192
	call	__EncAdapterMemFlushCache
	lw	a2,108(s2)
	lw	a1,124(s2)
	lw	a0,700(s1)
	add	s5,s1,s5
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	call	memcpy
	lw	a5,-1168(s5)
	beq	a5,zero,.L651
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L748
.L652:
	li	a0,8192
	addi	a0,a0,-1176
	add	a0,s1,a0
	call	wbYuv_UpdateList
.L651:
	lw	a5,8(s3)
	li	a4,1
	lw	a3,0(s4)
	beq	a5,a4,.L653
	lw	a6,12(s3)
	beq	a6,a4,.L749
.L655:
	li	s5,2
	bleu	a3,s5,.L750
.L659:
	lw	a4,36(s2)
	li	a5,1
	beq	a4,a5,.L751
	li	a5,8192
	add	a5,s1,a5
	lw	a5,-292(a5)
	beq	a5,zero,.L665
	lw	a5,380(s7)
	bne	a5,zero,.L666
.L665:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-316(a5)
	lw	s5,720(s1)
	lw	s10,940(a5)
	call	GetThumbNailOffset
	lw	a5,452(s1)
	lw	s6,288(s5)
	lw	s8,448(s1)
	lw	a4,0(s4)
	srli	s6,s6,3
	sub	s8,s8,a5
	li	a5,2
	mv	s5,a0
	add	s8,s8,s6
	bleu	a4,a5,.L752
.L667:
	li	s9,4096
	add	s9,s1,s9
	lw	a5,608(s9)
	add	s6,s5,s8
	bltu	s6,a5,.L753
	lw	a4,612(s9)
	beq	a4,zero,.L754
.L670:
	lw	a1,1056(s1)
	li	a3,0
	sub	a2,a5,s5
	add	a1,a1,s5
	mv	a0,s10
	sub	s9,s6,a5
	call	__EncAdapterMemFlushCache
	lw	a1,1056(s1)
	mv	a2,s9
	mv	a0,s10
	li	a3,0
	call	__EncAdapterMemFlushCache
.L669:
	lw	a5,0(s4)
	li	s9,2
	bleu	a5,s9,.L755
	lw	a5,1056(s1)
	add	s6,a5,s6
.L673:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,544(a5)
	bne	a4,zero,.L756
.L675:
	li	a5,65536
	addi	a5,a5,-3
	sub	a5,a5,s5
	bltu	a5,s8,.L757
	add	a5,s5,s8
	sw	a5,1072(s1)
.L678:
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L679
.L745:
	lw	a4,1072(s1)
.L677:
	li	a5,4096
	addi	s6,a5,-1
	add	s6,a4,s6
	add	a5,s1,a5
	li	a3,-4096
	sw	s8,1336(a5)
	and	s6,s6,a3
	beq	s6,a4,.L680
	lw	a0,1056(s1)
	sub	a2,s6,a4
	li	a1,0
	add	a0,a0,a4
	call	memset
	sw	s6,1072(s1)
.L680:
	lw	a5,1056(s1)
	li	s8,4096
	lw	a4,0(s4)
	add	a5,a5,s5
	add	s8,s1,s8
	sub	a3,s6,s5
	sw	a5,1328(s8)
	sw	a3,1332(s8)
	li	a5,2
	bleu	a4,a5,.L758
.L681:
	li	a5,65536
	bleu	s6,a5,.L682
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L759
.L682:
	li	s5,4096
	add	s5,s1,s5
	lw	a0,-316(s5)
	addi	a1,s6,-2
	call	SetAPP1Size
	lw	a0,-316(s5)
	call	UnInitExif
	mv	a0,s1
	sw	zero,-316(s5)
	call	copyExifDataToVbv.isra.0
	lw	a4,0(s4)
	li	a5,2
	bgtu	a4,a5,.L657
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1025
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,380(s7)
	lla	a0,.LC90
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L657
.L749:
	li	a4,5
	bgtu	a3,a4,.L659
.L712:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,832(s1)
	lw	a7,616(a4)
	lw	a0,880(s1)
	lw	a2,36(a3)
	lw	a1,44(a3)
	sw	a7,24(sp)
	lw	a7,56(a3)
	sub	a3,a2,a1
	sw	a2,8(sp)
	sw	a1,16(sp)
	sw	a7,20(sp)
	sw	a3,12(sp)
	lw	a3,760(a4)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,20(s5)
	lw	a7,876(s1)
	li	a4,4096
	sw	a3,4(sp)
	sw	a0,0(sp)
	addi	a4,a4,-1066
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC76
	call	_printk
	lw	a4,8(s3)
	li	a5,1
	lw	a3,0(s4)
	bne	a4,a5,.L655
	li	a5,5
	bgtu	a3,a5,.L657
	lw	a1,20(s5)
	li	a4,4096
	addi	a4,a4,-1052
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC77
	call	_printk
	j	.L657
.L653:
	li	a4,5
	bleu	a3,a4,.L760
.L657:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,612(a5)
	li	a4,1
	beq	a3,a4,.L689
	lw	a5,544(a5)
	beq	a5,zero,.L746
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L761
.L686:
	lw	a5,36(s2)
	bne	a5,zero,.L687
.L746:
	li	a5,8192
	add	a5,s1,a5
	lw	a5,-328(a5)
	beq	a5,zero,.L689
	li	a5,8192
	add	a5,s1,a5
	sw	zero,-328(a5)
.L689:
	li	a4,1
.L684:
	lw	a5,764(s1)
	sw	a4,772(s1)
	beq	a5,zero,.L691
	lw	a5,0(a5)
	lw	a0,768(s1)
	jalr	a5
.L692:
	li	s2,8192
	add	s2,s1,s2
	lw	a2,-896(s2)
	lw	a3,-892(s2)
	lw	a4,-888(s2)
	sw	a2,-880(s2)
	sw	a3,-876(s2)
	lw	a2,16(s3)
	lw	a3,20(s3)
	lw	a5,-884(s2)
	sw	a4,-872(s2)
	sw	a2,-896(s2)
	sw	a5,-868(s2)
	sw	a3,-892(s2)
	lw	a4,24(s3)
	lw	a5,28(s3)
	li	a0,8192
	sw	a4,-888(s2)
	sw	a5,-884(s2)
	lw	a1,32(s3)
	lw	a2,36(s3)
	addi	a0,a0,-696
	add	a0,s1,a0
	call	updatePFrameHwTime
	lw	a5,-868(s2)
	lw	s7,-892(s2)
	lw	a4,-896(s2)
	lw	s11,-872(s2)
	bgt	s7,a5,.L721
	bne	s7,a5,.L716
	bgtu	a4,s11,.L721
.L716:
	li	s9,0
	li	s11,0
	sw	zero,-72(s0)
.L693:
	li	a5,8192
	add	a5,s1,a5
	lw	s6,-860(a5)
	lw	a4,-836(a5)
	lw	a3,-864(a5)
	lw	s10,-840(a5)
	bgt	s6,a4,.L723
	bne	s6,a4,.L718
	bgtu	a3,s10,.L723
.L718:
	li	s5,0
	li	s10,0
	li	s6,0
.L696:
	li	s2,8192
	add	s2,s1,s2
	lw	a4,-968(s2)
	lw	a5,-960(s2)
	lw	s8,-832(s2)
	lw	a0,-976(s2)
	lw	a1,-964(s2)
	lw	t1,-72(s0)
	lw	a7,-828(s2)
	lw	a2,-956(s2)
	lw	a3,-972(s2)
	add	a6,a4,s11
	add	a0,s8,a0
	sltu	a4,a6,a4
	add	a1,a1,t1
	add	t1,a5,s10
	add	a3,a7,a3
	add	a4,a4,a1
	add	a2,a2,s6
	sltu	a5,t1,a5
	sltu	a1,a0,s8
	add	a5,a5,a2
	add	a1,a1,a3
	li	a3,4096
	sw	a6,-968(s2)
	sw	a5,-956(s2)
	sw	a4,-964(s2)
	add	a5,s1,a3
	sw	t1,-960(s2)
	sw	a0,-976(s2)
	sw	a1,-972(s2)
	lw	s7,624(a5)
	sw	a7,-68(s0)
	addi	a2,s7,1
	srai	a3,a2,31
	call	__divdi3
	lw	a5,-948(s2)
	lw	a7,-68(s0)
	sw	a0,-824(s2)
	sw	a1,-820(s2)
	lw	a3,-952(s2)
	mv	a6,a0
	bgt	a7,a5,.L700
	beq	a7,a5,.L762
.L699:
	lw	a2,0(s4)
	sw	a5,-948(s2)
	sw	a3,-952(s2)
	li	a5,2
	bleu	a2,a5,.L763
.L701:
	li	a5,4096
	add	a5,s1,a5
	lw	s2,620(a5)
	li	a5,8192
	add	a5,s1,a5
	sw	s2,-408(a5)
	sw	s9,-400(a5)
	li	a0,0
	beq	s2,zero,.L702
	lw	a0,-968(a5)
	lw	a1,-964(a5)
	mv	a2,s2
	srai	a3,s2,31
	sw	a6,-68(s0)
	call	__divdi3
	lw	a6,-68(s0)
.L702:
	li	a5,8192
	add	a5,s1,a5
	lw	a3,-380(a5)
	sw	a0,-392(a5)
	bgtu	a3,s9,.L703
	sw	s9,-380(a5)
	sw	s2,-376(a5)
.L703:
	li	a5,8192
	add	a5,s1,a5
	sw	s7,-372(a5)
	sw	s8,-368(a5)
	sw	s5,-364(a5)
	sw	a6,-360(a5)
	li	a0,0
	beq	s7,zero,.L704
	lw	a0,-960(a5)
	lw	a1,-956(a5)
	mv	a2,s7
	srai	a3,s7,31
	call	__divdi3
.L704:
	li	a5,8192
	add	a5,s1,a5
	lw	a3,-352(a5)
	sw	a0,-356(a5)
	bltu	s8,a3,.L705
	sw	s8,-352(a5)
	sw	s7,-348(a5)
.L705:
	li	a5,8192
	add	a5,s1,a5
	lw	a3,-344(a5)
	bgtu	a3,s5,.L706
	sw	s5,-344(a5)
	sw	s7,-340(a5)
.L706:
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,744(a5)
	bne	a5,zero,.L764
.L707:
	lw	a5,8(s3)
	bne	a5,zero,.L708
	lw	a5,12(s3)
	bne	a5,zero,.L708
	li	a5,4096
	add	a5,s1,a5
	lw	a4,620(a5)
	addi	a4,a4,1
	sw	a4,620(a5)
.L708:
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L709
.L711:
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s8,72(sp)
	lw	s9,68(sp)
	lw	s10,64(sp)
	lw	s11,60(sp)
	li	a0,0
.L648:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s7,76(sp)
	addi	sp,sp,112
	jr	ra
.L723:
	ble	a4,zero,.L765
.L724:
	sub	s10,a3,s10
	sgtu	a3,s10,a3
	sub	s6,s6,a4
	sub	s6,s6,a3
	mv	s5,s10
	j	.L696
.L721:
	ble	a5,zero,.L766
.L722:
	sub	s11,a4,s11
	sgtu	a4,s11,a4
	sub	s7,s7,a5
	sub	a5,s7,a4
	sw	a5,-72(s0)
	mv	s9,s11
	j	.L693
.L762:
	bleu	s8,a3,.L699
.L700:
	mv	a5,a7
	mv	a3,s8
	j	.L699
.L764:
	mv	a0,s1
	call	jpegUpdateProcInfo
	j	.L707
.L691:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L692
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-987
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC93
	call	_printk
	j	.L692
.L765:
	bne	a4,zero,.L718
	bne	s10,zero,.L724
	j	.L718
.L766:
	bne	a5,zero,.L716
	bne	s11,zero,.L722
	j	.L716
.L666:
	lw	a4,0(s4)
	li	a5,2
	bgtu	a4,a5,.L657
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1023
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,380(s7)
	lla	a0,.LC91
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L657
.L757:
	lw	a3,0(s4)
	sw	s5,1072(s1)
	li	a5,6
	mv	a4,s5
	bgtu	a3,a5,.L677
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1268
	mv	a5,s8
	lla	a3,.LANCHOR0+448
	lla	a2,.LC3
	lla	a0,.LC86
	call	_printk
	j	.L678
.L687:
	li	a5,8192
	add	a5,s1,a5
	lw	a5,-292(a5)
	li	a4,0
	beq	a5,zero,.L684
	lw	a5,380(s7)
	bne	a5,zero,.L689
	j	.L684
.L754:
	lw	a3,0(s4)
	li	a4,5
	bgtu	a3,a4,.L670
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1295
	lla	a3,.LANCHOR0+448
	lla	a2,.LC3
	lla	a0,.LC83
	call	_printk
	lw	a5,608(s9)
	j	.L670
.L751:
	mv	a1,s3
	mv	a0,s1
	call	jpegUpdateBitstreamData
	li	a5,4096
	add	a5,s1,a5
	lw	a5,600(a5)
	beq	a5,zero,.L657
	li	a5,8192
	add	a5,s1,a5
	lw	a5,-292(a5)
	beq	a5,zero,.L663
	lw	a5,380(s7)
	beq	a5,zero,.L767
	lw	a4,0(s4)
	li	a5,2
	bgtu	a4,a5,.L657
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1036
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lla	a0,.LC81
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L657
.L753:
	lw	a1,1056(s1)
	mv	a0,s10
	li	a3,0
	add	a1,a1,s5
	mv	a2,s8
	call	__EncAdapterMemFlushCache
	j	.L669
.L756:
	li	a3,-1
	li	a4,-39
	sb	a3,0(s6)
	sb	a4,1(s6)
	lw	a0,-316(a5)
	addi	s8,s8,2
	mv	a1,s8
	call	SetThumbNailSize
	j	.L675
.L663:
	mv	a0,s1
	call	copyExifDataToVbv.isra.0
	j	.L657
.L747:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L768
	li	a0,-1
	j	.L648
.L767:
	mv	a0,s1
	call	copyExifDataToVbv.isra.0
	lw	a4,0(s4)
	li	a5,2
	bgtu	a4,a5,.L657
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1038
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lla	a0,.LC80
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L657
.L763:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,207
	lla	a3,.LANCHOR0+484
	lla	a2,.LC3
	lla	a0,.LC4
	li	s2,8192
	li	s8,4096
	call	_printk
	add	s2,s1,s2
	add	s8,s1,s8
	lw	a1,620(s8)
	lw	a6,-832(s2)
	lw	a4,624(s8)
	lw	a7,-828(s2)
	lw	a3,-72(s0)
	mv	a2,s11
	lla	a0,.LC94
	sw	s10,0(sp)
	sw	s6,4(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a6,-824(s2)
	lw	s7,624(s8)
	lw	s8,-832(s2)
	j	.L701
.L709:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-969
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lla	a0,.LC95
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L711
.L768:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-1087
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC74
	call	_printk
	li	a0,-1
	j	.L648
.L748:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1076
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,-1104(s5)
	lla	a0,.LC75
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L652
.L750:
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,8(s8)
	li	a4,4096
	addi	a4,a4,-1048
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	s6,4096
	li	a5,8192
	add	a5,s1,a5
	add	s6,s1,s6
	lw	a2,-320(a5)
	lw	a3,600(s6)
	lw	a4,36(s2)
	lw	a1,380(s7)
	lla	a0,.LC78
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s5,.L659
	lw	a1,8(s8)
	li	a4,4096
	addi	a4,a4,-1046
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a2,544(s6)
	lw	a3,944(s1)
	lw	a1,36(s2)
	lla	a0,.LC79
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L659
.L755:
	lla	s10,CDC_LOG_LEVEL_NAME
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,-1287
	lla	a3,.LANCHOR0+448
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a5,1056(s1)
	lla	a0,.LC84
	lbu	a4,3(a5)
	lbu	a3,2(a5)
	lbu	a2,1(a5)
	lbu	a1,0(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a4,1056(s1)
	lw	a5,0(s4)
	add	s6,a4,s6
	bgtu	a5,s9,.L673
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,-1282
	lla	a3,.LANCHOR0+448
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	mv	a1,s8
	lla	a0,.LC85
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L673
.L759:
	li	a5,4096
	add	a5,s1,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,620(a5)
	li	a4,4096
	addi	a4,a4,-1245
	lla	a3,.LANCHOR0+448
	lla	a2,.LC3
	lla	a0,.LC89
	call	_printk
	j	.L682
.L758:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1248
	lla	a3,.LANCHOR0+448
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a2,1332(s8)
	mv	a1,s5
	lla	a0,.LC88
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L681
.L679:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1264
	lla	a3,.LANCHOR0+448
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,1072(s1)
	mv	a3,s8
	mv	a2,s5
	lla	a0,.LC87
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L745
.L760:
	lw	a6,12(s3)
	j	.L712
.L761:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1012
	lla	a3,.LANCHOR0+424
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a2,380(s7)
	lw	a1,36(s2)
	lla	a0,.LC92
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L686
.L752:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1306
	lla	a3,.LANCHOR0+448
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a3,452(s1)
	lw	a1,448(s1)
	mv	a4,s8
	mv	a2,s6
	lla	a0,.LC82
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L667
	.size	jpegCallback_encodeDone, .-jpegCallback_encodeDone
	.align	1
	.globl	JpegReturnHwStaticBuf
	.type	JpegReturnHwStaticBuf, @function
JpegReturnHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	JpegReturnHwStaticBuf, .-JpegReturnHwStaticBuf
	.section	.rodata.str1.4
	.align	2
.LC96:
	.string	"flag:%x, %02x %02x %02x %02x %02x"
	.align	2
.LC97:
	.string	"%s: %s <%s:%u>: The ValidSize of VBV may be not enouth to save the InsertData!\n"
	.align	2
.LC98:
	.string	"dri_interval:%d"
	.text
	.align	1
	.type	jpegEncHeader, @function
jpegEncHeader:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	ra,76(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	addi	s0,sp,80
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	mv	s5,a1
	mv	s4,a0
	mv	s1,a2
	beq	a1,zero,.L772
	addi	s2,a0,392
	li	a2,24
	li	a1,0
	mv	a0,s2
	mv	s3,a3
	call	memset
	lw	a5,864(s4)
	lw	a4,868(s4)
	mv	a2,s2
	add	s1,a5,s1
	sw	a4,396(s4)
	sw	a5,392(s4)
	li	a1,255
	li	a0,0
	sw	s1,400(s4)
	sw	s1,404(s4)
	call	EntropyPutByte
	mv	a2,s2
	li	a1,216
	li	a0,0
	call	EntropyPutByte
	lw	a5,472(s4)
	sw	zero,484(s4)
	sw	zero,476(s4)
	sw	zero,488(s4)
	sw	zero,480(s4)
	li	a4,1
	beq	a5,a4,.L803
.L774:
	li	a5,4096
	add	a5,s4,a5
	lw	a4,544(a5)
	beq	a4,zero,.L804
.L775:
	mv	a2,s2
	li	a1,0
	mv	a0,s4
	call	emit_dqt
	mv	a2,s2
	mv	a0,s4
	li	a1,1
	call	emit_dqt
	mv	a1,s2
	mv	a0,s4
	call	emit_sof
	lla	s1,.LANCHOR0+529
	lla	s3,.LANCHOR0+960
	li	a1,255
	j	.L786
.L805:
	lbu	a1,0(s1)
	addi	s1,s1,1
.L786:
	mv	a2,s2
	li	a0,0
	call	EntropyPutByte
	bne	s1,s3,.L805
	beq	s5,zero,.L787
	li	s1,8192
	add	s1,s4,s1
	lw	a5,-292(s1)
	bne	a5,zero,.L806
.L787:
	mv	a1,s2
	mv	a0,s4
	call	emit_sos
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L807
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	addi	sp,sp,80
	jr	ra
.L772:
	addi	s2,a0,424
	li	a2,24
	mv	a0,s2
	call	memset
	lw	a5,1056(s4)
	lw	a4,1060(s4)
	mv	a2,s2
	add	s1,a5,s1
	sw	a4,428(s4)
	sw	a5,424(s4)
	li	a1,255
	li	a0,0
	sw	s1,432(s4)
	sw	s1,436(s4)
	call	EntropyPutByte
	mv	a2,s2
	li	a1,216
	li	a0,0
	call	EntropyPutByte
	sw	zero,484(s4)
	sw	zero,476(s4)
	sw	zero,488(s4)
	sw	zero,480(s4)
	j	.L775
.L806:
	lw	a1,-272(s1)
	beq	a1,zero,.L787
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L808
.L788:
	mv	a2,s2
	mv	a0,s4
	call	emit_dri
	j	.L787
.L804:
	lw	a5,600(a5)
	bne	a5,zero,.L775
	mv	a2,s2
	li	a1,255
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,224
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,16
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,74
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,70
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,73
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,70
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,1
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,1
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,1
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,1
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	mv	a2,s2
	li	a1,0
	li	a0,0
	call	EntropyPutByte
	j	.L775
.L803:
	li	a4,4096
	add	a4,s4,a4
	lw	s1,464(s4)
	lw	a2,616(a4)
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	addi	a4,s1,14
	add	a4,a4,a2
	bltu	a4,s3,.L809
	li	a5,5
	bgtu	a3,a5,.L774
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1293
	lla	a3,.LANCHOR0+512
	lla	a2,.LC3
	lla	a0,.LC97
	call	_printk
	j	.L774
.L809:
	sw	s6,48(sp)
	lw	a0,404(s4)
	lbu	a1,468(s4)
	li	a2,255
	li	a4,2
	sb	a5,-64(s0)
	sh	zero,-62(s0)
	sw	zero,-60(s0)
	sh	zero,-56(s0)
	sw	a0,484(s4)
	sb	a1,-63(s0)
	sw	a2,-68(s0)
	sw	a4,472(s4)
	lw	s3,456(s4)
	bleu	a3,a4,.L810
.L777:
	li	s6,231
	beq	s1,zero,.L782
	sw	s7,44(sp)
	sw	s8,40(sp)
	li	s7,65536
	li	s8,-4096
	sw	s9,36(sp)
	addi	s7,s7,-13
	addi	s8,s8,1535
	li	s9,-1
.L778:
	bgtu	s1,s7,.L781
	slli	a5,s1,16
	srai	a5,a5,16
	addi	a1,a5,12
	addi	a5,a5,2
	slli	a3,a1,16
	slli	a4,a5,16
	srli	a3,a3,16
	srli	a4,a4,16
	srli	a4,a4,8
	slli	a1,a1,8
	srli	a3,a3,8
	slli	a5,a5,8
	or	a3,a3,a1
	or	a5,a4,a5
	addi	a0,s0,-68
	mv	a2,s2
	li	a1,14
	sh	a3,-66(s0)
	sh	a5,-56(s0)
	sb	s6,-67(s0)
	call	EntropyCopyData
	mv	a2,s2
	mv	a1,s1
	mv	a0,s3
	call	EntropyCopyData
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
.L782:
	lw	a5,404(s4)
	lw	a4,484(s4)
	sw	a5,488(s4)
	bgeu	a5,a4,.L811
	lw	a2,392(s4)
	lw	a3,396(s4)
	sub	a5,a5,a2
	sub	a4,a3,a4
	sw	a4,476(s4)
	sw	a5,480(s4)
	sw	a2,488(s4)
	lw	s6,48(sp)
	j	.L774
.L811:
	sub	a5,a5,a4
	sw	a5,476(s4)
	sw	zero,480(s4)
	sw	zero,488(s4)
	lw	s6,48(sp)
	j	.L774
.L781:
	mv	a2,s2
	li	a1,14
	addi	a0,s0,-68
	sb	s6,-67(s0)
	sh	s9,-66(s0)
	sh	s8,-56(s0)
	call	EntropyCopyData
	mv	a0,s3
	mv	a2,s2
	mv	a1,s7
	addi	s6,s6,1
	sub	s1,s1,s7
	call	EntropyCopyData
	andi	s6,s6,0xff
	add	s3,s3,s7
	j	.L778
.L807:
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	call	__stack_chk_fail
.L810:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1213
	lla	a3,.LANCHOR0+496
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lbu	a6,4(s3)
	lbu	a5,3(s3)
	lbu	a4,2(s3)
	lbu	a3,1(s3)
	lbu	a2,0(s3)
	li	a1,231
	lla	a0,.LC96
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L777
.L808:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1318
	lla	a3,.LANCHOR0+512
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,-272(s1)
	lla	a0,.LC98
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a1,-272(s1)
	j	.L788
	.size	jpegEncHeader, .-jpegEncHeader
	.section	.rodata.str1.4
	.align	2
.LC99:
	.string	"%s: %s <%s:%u>:  F%d main sw data flush to vbv is error! \n"
	.text
	.align	1
	.type	JpegResetupBsAddr, @function
JpegResetupBsAddr:
	lw	a4,1016(a0)
	li	a5,1
	beq	a4,a5,.L813
	li	a0,0
	ret
.L813:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	a2,364(a1)
	lw	a5,28(a1)
	lw	a4,832(a0)
	lw	a3,1020(a0)
	sub	a5,a5,a2
	sw	a5,1024(a0)
	lw	a5,20(a1)
	lw	a2,364(a1)
	mv	s1,a0
	mv	s2,a1
	sub	a5,a5,a2
	sw	a5,1028(a0)
	sw	a3,36(a4)
	lw	a5,1024(a0)
	lw	a4,832(a0)
	beq	a5,zero,.L815
	sw	a5,24(a4)
	lw	a4,832(a0)
	lw	a5,1028(a0)
.L822:
	sw	a5,32(a4)
	lw	a4,1020(s1)
	lw	a3,832(s1)
	li	s3,1
	addi	a4,a4,-1
	add	a5,a5,a4
	sw	a5,28(a3)
	lw	a0,832(s1)
	call	BitStreamBaseAddress
	mv	a5,a0
	lw	a0,832(s1)
	sw	a5,864(s1)
	call	BitStreamBasePhyAddress
	mv	a5,a0
	lw	a0,832(s1)
	sw	a5,852(s1)
	call	BitStreamEndPhyAddress
	mv	a5,a0
	lw	a0,832(s1)
	sw	a5,856(s1)
	call	BitStreamBufferSize
	lw	a4,852(s1)
	lw	a5,856(s1)
	lw	a3,864(s1)
	srli	a4,a4,8
	srli	a5,a5,8
	add	a3,a3,a0
	sw	a5,856(s1)
	sw	a4,852(s1)
	sw	a3,868(s1)
	sw	a0,860(s1)
	sw	s3,368(s2)
	lw	a0,832(s1)
	call	BitStreamWriteOffset
	mv	s2,a0
	lw	a0,832(s1)
	call	BitStreamFreeBufferSize
	mv	a3,a0
	mv	a2,s2
	mv	a1,s3
	mv	a0,s1
	call	jpegEncHeader
	lw	a0,832(s1)
	call	BitStreamFreeBufferSize
	mv	a2,a0
	mv	a1,s3
	mv	a0,s1
	call	jpegFlushHeaderToVbv
	li	a5,-1
	beq	a0,a5,.L823
	li	a0,0
.L812:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L815:
	li	a5,8192
	add	a5,a0,a5
	lw	a3,-336(a5)
	sw	a3,24(a4)
	lw	a5,-332(a5)
	lw	a4,832(a0)
	j	.L822
.L823:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L824
	li	a0,2
	j	.L812
.L824:
	li	a5,4096
	lla	a4,CDC_LOG_LEVEL_NAME
	add	s1,s1,a5
	lw	a1,12(a4)
	lw	a5,620(s1)
	li	a4,1998
	lla	a3,.LANCHOR0+960
	lla	a2,.LC3
	lla	a0,.LC99
	call	_printk
	li	a0,2
	j	.L812
	.size	JpegResetupBsAddr, .-JpegResetupBsAddr
	.align	1
	.globl	JpegUnInit
	.type	JpegUnInit, @function
JpegUnInit:
	beq	a0,zero,.L868
	addi	sp,sp,-48
	sw	s2,32(sp)
	li	s2,4096
	addi	s2,s2,940
	add	s2,a0,s2
	li	a5,4096
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	mv	s1,a0
	add	a5,a0,a5
	addi	s0,sp,48
	mv	a1,s2
	addi	a0,a0,1084
	lw	s3,940(a5)
	lw	s4,944(a5)
	lw	s5,948(a5)
	lw	s6,904(s1)
	lw	s7,908(s1)
	lw	s8,912(s1)
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,1136
	call	PfreeOneIonBuf
	lw	a1,1056(s1)
	beq	a1,zero,.L828
	mv	a3,s8
	mv	a2,s7
	mv	a0,s6
	call	__EncAdapterMemPfree
	sw	zero,1056(s1)
	sw	zero,1064(s1)
.L828:
	lw	a0,824(s1)
	beq	a0,zero,.L829
	call	IspDestroy
	sw	zero,824(s1)
.L829:
	lw	a5,1016(s1)
	beq	a5,zero,.L830
	li	a5,8192
	add	a5,s1,a5
	lw	a1,-336(a5)
	beq	a1,zero,.L830
	mv	a0,s3
	call	__EncAdapterMemPfreeImport
.L830:
	lw	a0,832(s1)
	beq	a0,zero,.L831
	call	BitStreamDestroy
	sw	zero,832(s1)
.L831:
	li	a5,4096
	add	a5,s1,a5
	lbu	a4,744(a5)
	beq	a4,zero,.L832
	lw	a4,908(s1)
	lbu	a1,760(a5)
	lw	a0,912(s1)
	lw	a5,104(a4)
	jalr	a5
.L832:
	li	a0,4096
	addi	a0,a0,764
	add	a0,s1,a0
	call	procInfo_DestroyMem
	li	a0,4096
	addi	a0,a0,784
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	li	a0,4096
	addi	a0,a0,836
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	li	a0,4096
	addi	a0,a0,888
	mv	a1,s2
	add	a0,s1,a0
	call	PfreeOneIonBuf
	li	a0,8192
	addi	a0,a0,-1060
	add	a0,s1,a0
	mv	a1,s2
	call	PfreeOneIonBuf
	lw	a0,516(s1)
	beq	a0,zero,.L833
	call	vcsDestroy
.L833:
	addi	a0,s1,492
	mv	a3,s5
	mv	a2,s4
	mv	a1,s3
	li	s2,4096
	call	vcuUtil_ReleaseFrameRegBuf
	add	s2,s1,s2
	lw	a0,1324(s2)
	beq	a0,zero,.L834
	li	a1,0
	call	filp_close
	sw	zero,1324(s2)
.L834:
	lw	a0,700(s1)
	beq	a0,zero,.L835
	call	kfree
	sw	zero,700(s1)
.L835:
	li	a5,4096
	add	s1,s1,a5
	lw	a0,-316(s1)
	beq	a0,zero,.L827
	call	UnInitExif
.L827:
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
	li	a0,0
	addi	sp,sp,48
	jr	ra
.L868:
	li	a0,0
	ret
	.size	JpegUnInit, .-JpegUnInit
	.section	.rodata.str1.4
	.align	2
.LC100:
	.string	"%s: %s <%s:%u>: set vcu enc\n"
	.align	2
.LC101:
	.string	"%s: %s <%s:%u>: \033[40;31mjpegContext->pBSMamager == NULL\033[0m\n"
	.align	2
.LC102:
	.string	"%s: %s <%s:%u>: Enc->vbv_size(%d) != nStreamBufferSize(%d) Set the vbv_size to the actual palloc size\n"
	.align	2
.LC103:
	.string	"MainVbvBuf Len{%d,%d}, Vir[%d,%d], Phy[0x%08x,0x%08x]"
	.align	2
.LC104:
	.string	"%s: %s <%s:%u>: \033[40;31mjpegCtx->isp is NULL\033[0m\n"
	.align	2
.LC105:
	.string	"jpg_dri_en = %d, dri_in_width = %d, dri_in_height = %d, dri_out_width = %d, dri_out_height = %d"
	.align	2
.LC106:
	.string	"IspfeBuf"
	.align	2
.LC107:
	.string	"%s: %s <%s:%u>: \033[40;31mIspfeBuf palloc failed!\n\033[0m\n"
	.align	2
.LC108:
	.string	"IspbeSaveBuf"
	.align	2
.LC109:
	.string	"%s: %s <%s:%u>: \033[40;31mIspbeSaveBuf palloc failed!\n\033[0m\n"
	.align	2
.LC111:
	.string	"%s: %s <%s:%u>: eInputFormat is %d, don't support Color2Gray!\n"
	.align	2
.LC112:
	.string	"CGrayBuf"
	.align	2
.LC113:
	.string	"%s: %s <%s:%u>: \033[40;31mCGrayBuf palloc failed!\n\033[0m\n"
	.align	2
.LC114:
	.string	"%s: %s <%s:%u>: The crop function is incompatible with the scaler function,crop is preferred.\n"
	.align	2
.LC115:
	.string	"%s: %s <%s:%u>: size %dx%d -> %d %d, fps %d\n"
	.text
	.align	1
	.globl	JpegInit
	.type	JpegInit, @function
JpegInit:
	addi	sp,sp,-48
	sw	s3,28(sp)
	li	s3,4096
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	add	s3,a0,s3
	addi	s0,sp,48
	mv	s1,a0
	li	a2,136
	addi	a0,a0,872
	mv	s2,a1
	lw	s4,940(s3)
	lw	s6,944(s3)
	lw	s5,948(s3)
	call	memcpy
	lw	a5,996(s1)
	ble	a5,zero,.L936
	lw	a5,828(s1)
	li	a4,135168
	addi	a4,a4,802
	bgtu	a5,a4,.L874
.L950:
	li	a4,135168
	addi	a4,a4,783
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	bleu	a5,a4,.L875
	li	a3,-135168
	addi	a3,a3,-784
	li	a4,327680
	add	a5,a5,a3
	addi	a4,a4,1
	srl	a5,a4,a5
	andi	a5,a5,1
	beq	a5,zero,.L875
.L876:
	lw	a5,932(s1)
	beq	a5,zero,.L877
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a5,1
	sw	a5,496(s1)
	li	a5,3
	bleu	a4,a5,.L937
.L878:
	lw	a5,128(s6)
	mv	a0,s5
	li	a1,3
	jalr	a5
.L875:
	lw	a5,36(s2)
	lw	a0,40(s2)
	li	a2,0
	lw	a5,36(a5)
	li	a1,0
	jalr	a5
	sw	a0,836(s1)
	lw	a5,36(s2)
	lw	a0,40(s2)
	li	a2,0
	lw	a5,36(a5)
	li	a1,12
	jalr	a5
	sw	a0,840(s1)
	lw	a5,36(s2)
	lw	a0,40(s2)
	li	a2,0
	lw	a5,36(a5)
	li	a1,13
	jalr	a5
	sw	a0,844(s1)
	lw	a5,36(s2)
	lw	a0,40(s2)
	li	a1,24
	lw	a5,36(a5)
	li	a2,0
	jalr	a5
	lw	a1,1016(s1)
	sw	a0,848(s1)
	li	a5,1
	lbu	a0,920(s1)
	beq	a1,a5,.L879
	li	a5,4096
	add	a5,s1,a5
	lw	a2,604(a5)
	lw	a3,996(s1)
	li	a6,0
	li	a5,0
	mv	a4,s4
	call	BitStreamCreate
	sw	a0,832(s1)
	beq	a0,zero,.L938
.L881:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,604(a5)
	lw	a6,36(a0)
	beq	a5,a6,.L884
	lw	a3,0(s3)
	li	a4,5
	bleu	a3,a4,.L939
.L885:
	li	a5,4096
	add	a5,s1,a5
	sw	a6,604(a5)
.L884:
	lw	a4,1016(s1)
	li	a5,1
	beq	a4,a5,.L940
.L886:
	call	BitStreamBaseAddress
	mv	a5,a0
	lw	a0,832(s1)
	sw	a5,864(s1)
	call	BitStreamBasePhyAddress
	mv	a5,a0
	lw	a0,832(s1)
	sw	a5,852(s1)
	call	BitStreamEndPhyAddress
	mv	a5,a0
	lw	a0,832(s1)
	sw	a5,856(s1)
	call	BitStreamBufferSize
	lw	a5,864(s1)
	lw	a4,0(s3)
	sw	a0,860(s1)
	add	a5,a5,a0
	sw	a5,868(s1)
	li	a5,2
	bleu	a4,a5,.L941
.L888:
	lw	a4,828(s1)
	li	a5,4096
	addi	a5,a5,1799
	li	a3,4096
	bgtu	a4,a5,.L942
.L889:
	lw	a5,824(s1)
	beq	a5,zero,.L943
	sw	a4,132(a5)
	lw	a4,824(s1)
	lw	a3,840(s1)
	li	a5,8192
	add	a5,s1,a5
	sw	a3,4(a4)
	lw	a4,824(s1)
	lw	a2,32(s2)
	li	s5,4096
	li	a3,2
	sw	a2,120(a4)
	lw	a4,824(s1)
	lw	a2,36(s2)
	sw	a2,124(a4)
	lw	a2,40(s2)
	lw	a4,824(s1)
	sw	a2,128(a4)
	lw	a4,824(s1)
	lw	a2,932(s1)
	sw	a2,564(a4)
	lw	a4,824(s1)
	lw	a2,948(s1)
	sw	a2,576(a4)
	lw	a4,824(s1)
	lw	a2,944(s1)
	sw	a2,568(a4)
	lw	a4,824(s1)
	lw	a2,-292(a5)
	add	a4,a4,s5
	sw	a2,-1368(a4)
	lw	a4,824(s1)
	lw	a2,-288(a5)
	add	a4,a4,s5
	sw	a2,-1364(a4)
	lw	a4,824(s1)
	lw	a2,-284(a5)
	add	a4,a4,s5
	sw	a2,-1360(a4)
	lw	a4,824(s1)
	lw	a1,-280(a5)
	lw	a2,0(s3)
	add	a4,a4,s5
	sw	a1,-1356(a4)
	lw	a4,824(s1)
	lw	a1,-276(a5)
	add	a5,a4,s5
	sw	a1,-1352(a5)
	bleu	a2,a3,.L944
.L892:
	lw	a1,848(s1)
	lw	a0,824(s1)
	li	s2,4096
	addi	s2,s2,940
	call	SetIspbeBaseAddress
	li	a5,4096
	add	a5,s1,a5
	lw	a4,916(a5)
	add	s2,s1,s2
	li	a2,4096
	sw	a4,-1488(a5)
	lbu	a4,917(s1)
	mv	a1,s2
	addi	a2,a2,-2048
	sb	a4,-1476(a5)
	lbu	a4,918(s1)
	lla	a7,.LC106
	li	a6,0
	sb	a4,-1475(a5)
	lbu	a4,919(s1)
	li	a3,0
	sb	a4,-1474(a5)
	lw	a0,824(s1)
	li	a5,1
	li	a4,0
	addi	a0,a0,296
	call	PallocOneIonBuf
	bne	a0,zero,.L945
	lw	a0,824(s1)
	li	a5,8192
	add	a5,s1,a5
	lw	a4,-1000(a5)
	lw	a3,304(a0)
	add	a4,a4,a3
	sw	a4,-1000(a5)
.L895:
	li	a2,4096
	addi	a0,a0,348
	addi	a2,a2,-2048
	lla	a7,.LC106
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s2
	call	PallocOneIonBuf
	beq	a0,zero,.L896
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L897
.L934:
	lw	a0,824(s1)
.L898:
	li	a2,32768
	addi	a0,a0,400
	addi	a2,a2,-2048
	lla	a7,.LC108
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s2
	call	PallocOneIonBuf
	beq	a0,zero,.L899
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L900
.L935:
	lw	a5,824(s1)
.L901:
	sw	zero,1572(a5)
	mv	a0,s1
	li	s5,4096
	call	jpegInitSize
	add	s5,s1,s5
	lw	a5,612(s5)
	li	a4,1
	beq	a5,a4,.L946
.L902:
	li	a4,8192
	add	a4,s1,a4
	lbu	a5,-1064(a4)
	beq	a5,zero,.L903
	lw	a5,896(s1)
	li	a3,11
	addi	a2,a5,-8
	bgtu	a2,a3,.L904
	lw	a3,0(s3)
	li	a4,5
	bleu	a3,a4,.L947
.L905:
	li	a5,8192
	add	a5,s1,a5
	sb	zero,-1064(a5)
.L903:
	lw	a4,496(s1)
	li	a5,1
	beq	a4,a5,.L948
.L909:
	li	a5,8192
	add	a5,s1,a5
	lw	a4,-1168(a5)
	beq	a4,zero,.L910
	lw	a4,-1172(a5)
	beq	a4,zero,.L949
.L910:
	li	a5,8192
	lw	a4,0(s3)
	add	a5,s1,a5
	li	a3,-1
	sw	a3,892(a5)
	li	a5,3
	bleu	a4,a5,.L913
	li	a0,0
	j	.L871
.L942:
	add	a3,s1,a3
	li	a5,1
	sw	a5,720(a3)
	lw	a3,852(s1)
	lw	a5,856(s1)
	srli	a3,a3,8
	srli	a5,a5,8
	sw	a3,852(s1)
	sw	a5,856(s1)
	j	.L889
.L945:
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L894
	lw	a0,824(s1)
	j	.L895
.L899:
	lw	a5,824(s1)
	li	a4,8192
	add	a4,s1,a4
	lw	a3,-1000(a4)
	lw	a2,408(a5)
	add	a3,a3,a2
	sw	a3,-1000(a4)
	j	.L901
.L936:
	lw	a4,704(s3)
	li	a3,959
	li	a5,64
	slli	a4,a4,6
	ble	a4,a3,.L873
	li	a5,-2004316160
	addi	a5,a5,-1911
	mulh	a5,a4,a5
	srai	a3,a4,31
	add	a5,a5,a4
	srai	a5,a5,3
	sub	a5,a5,a3
.L873:
	sw	a5,996(s1)
	lw	a5,828(s1)
	li	a4,135168
	addi	a4,a4,802
	bleu	a5,a4,.L950
.L874:
	li	a4,135168
	addi	a4,a4,1040
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	bne	a5,a4,.L875
	j	.L876
.L879:
	lw	a2,1020(s1)
	li	a5,4096
	add	a5,s1,a5
	sw	a2,604(a5)
	lw	a3,996(s1)
	li	a6,0
	li	a5,0
	mv	a4,s4
	call	BitStreamCreate
	sw	a0,832(s1)
	bne	a0,zero,.L881
.L938:
	lw	a4,0(s3)
	li	a5,6
	bleu	a4,a5,.L951
.L882:
	li	a5,4096
	add	a5,s1,a5
	li	a4,-1
	sw	a4,1312(a5)
.L883:
	li	a0,6
.L871:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	addi	sp,sp,48
	jr	ra
.L940:
	lw	a5,1020(s1)
	sw	a5,36(a0)
	lw	a5,1024(s1)
	lw	a4,832(s1)
	beq	a5,zero,.L887
	sw	a5,24(a4)
	lw	a4,832(s1)
	lw	a5,1028(s1)
.L932:
	sw	a5,32(a4)
	lw	a4,1020(s1)
	lw	a3,832(s1)
	addi	a4,a4,-1
	add	a5,a5,a4
	sw	a5,28(a3)
	lw	a0,832(s1)
	j	.L886
.L946:
	lw	a4,632(s5)
	bne	a4,a5,.L902
	lw	s6,704(s5)
	lw	a0,636(s5)
	lw	a5,1188(s1)
	sw	zero,700(s5)
	div	a0,a0,s6
	sw	a5,696(s5)
	sw	a0,680(s5)
	call	__floatsidf
	lla	a5,.LC110
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	call	__fixdfsi
	lw	a4,640(s5)
	lw	a5,644(s5)
	sw	a0,692(s5)
	div	a4,a4,s6
	div	a5,a5,s6
	sw	a4,684(s5)
	sw	a5,688(s5)
	j	.L902
.L896:
	lw	a5,824(s1)
	li	a1,255
	lw	a2,352(a5)
	lw	a0,368(a5)
	call	memset
	lw	a5,824(s1)
	mv	a0,s4
	li	a3,4
	lw	a2,356(a5)
	lw	a1,368(a5)
	call	__EncAdapterMemFlushCache
	lw	a0,824(s1)
	li	a5,8192
	add	a5,s1,a5
	lw	a3,356(a0)
	lw	a4,-1000(a5)
	add	a4,a4,a3
	sw	a4,-1000(a5)
	j	.L898
.L877:
	sw	zero,496(s1)
	lw	a5,128(s6)
	mv	a0,s5
	li	a1,1
	jalr	a5
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	j	.L875
.L904:
	lw	a4,-1040(a4)
	bne	a4,zero,.L903
	lw	a4,876(s1)
	lw	a3,880(s1)
	addi	a5,a5,-4
	addi	a2,a4,31
	addi	a3,a3,127
	andi	a2,a2,-32
	andi	a3,a3,-128
	li	a4,3
	mul	a2,a2,a3
	bgtu	a5,a4,.L952
.L906:
	li	a0,8192
	addi	a0,a0,-1060
	add	a0,s1,a0
	lla	a7,.LC112
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	mv	a1,s2
	li	s5,8192
	call	PallocOneIonBuf
	bne	a0,zero,.L953
	add	s5,s1,s5
	lw	a2,-1052(s5)
	lw	a0,-1040(s5)
	li	a1,128
	call	memset
	lw	a2,-1052(s5)
	lw	a1,-1040(s5)
	mv	a0,s4
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a5,-1000(s5)
	lw	a4,-1052(s5)
	add	a5,a5,a4
	sw	a5,-1000(s5)
	j	.L903
.L948:
	mv	a0,s1
	call	jpegInitVcs.isra.0
	j	.L909
.L949:
	lbu	t0,0(s2)
	lbu	t6,1(s2)
	lbu	t5,2(s2)
	lbu	t4,3(s2)
	lbu	t3,4(s2)
	lbu	t1,5(s2)
	lbu	a7,6(s2)
	lbu	a6,7(s2)
	lbu	a0,8(s2)
	lbu	a1,9(s2)
	lbu	a2,10(s2)
	lbu	a3,11(s2)
	li	a4,8192
	addi	a4,a4,-1176
	add	a4,s1,a4
	sb	t0,100(a4)
	sb	t6,101(a4)
	sb	t5,102(a4)
	sb	t4,103(a4)
	sb	t3,104(a4)
	sb	t1,105(a4)
	sb	a7,106(a4)
	sb	a6,107(a4)
	sb	a0,108(a4)
	sb	a1,109(a4)
	sb	a2,110(a4)
	sb	a3,111(a4)
	lw	a4,-1160(a5)
	beq	a4,zero,.L911
	lw	a5,-1140(a5)
	beq	a5,zero,.L911
	lw	a4,0(s3)
	li	a5,3
	bleu	a4,a5,.L954
.L912:
	li	a5,8192
	add	a5,s1,a5
	sw	zero,-1140(a5)
.L911:
	lw	a3,888(s1)
	lw	a2,884(s1)
	lw	a1,900(s1)
	li	a0,8192
	addi	a3,a3,15
	addi	a2,a2,15
	addi	a0,a0,-1176
	andi	a3,a3,-16
	andi	a2,a2,-16
	add	a0,s1,a0
	call	wbYuv_InitMem
	li	s2,8192
	add	a5,s1,s2
	lw	a3,-992(a5)
	lw	a4,-1008(a5)
	lw	a1,-1116(a5)
	lw	a2,-1120(a5)
	add	a3,a3,a1
	add	a4,a4,a2
	sw	a3,-992(a5)
	sw	a4,-1008(a5)
	j	.L910
.L887:
	li	a5,8192
	add	a5,s1,a5
	lw	a3,-336(a5)
	sw	a3,24(a4)
	lw	a5,-332(a5)
	lw	a4,832(s1)
	j	.L932
.L952:
	srli	a2,a2,1
	j	.L906
.L953:
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L883
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1785
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC113
	call	_printk
	j	.L883
.L943:
	lw	a0,832(s1)
	call	BitStreamDestroy
	lw	a4,0(s3)
	li	a5,6
	bgtu	a4,a5,.L883
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1849
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC104
	call	_printk
	j	.L883
.L951:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1899
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC101
	call	_printk
	j	.L882
.L937:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-1924
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC100
	call	_printk
	j	.L878
.L897:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1818
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC107
	call	_printk
	j	.L934
.L900:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1809
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC109
	call	_printk
	j	.L935
.L947:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,-1794
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC111
	call	_printk
	j	.L905
.L913:
	li	a5,4096
	add	a5,s1,a5
	lw	a2,704(a5)
	lw	a3,888(s1)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,884(s1)
	lw	a6,880(s1)
	lw	a5,876(s1)
	li	a4,4096
	sw	a2,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,-1750
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC115
	call	_printk
	li	a0,0
	j	.L871
.L894:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1825
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC107
	call	_printk
	lw	a0,824(s1)
	j	.L895
.L939:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,-1893
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC102
	call	_printk
	lw	a0,832(s1)
	lw	a6,36(a0)
	j	.L885
.L941:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1867
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	s5,4096
	lw	a2,860(s1)
	lw	a5,852(s1)
	lw	a3,864(s1)
	add	s5,s1,s5
	lw	a1,604(s5)
	add	a6,a2,a5
	add	a4,a3,a2
	lla	a0,.LC103
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L888
.L954:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-1761
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC114
	call	_printk
	j	.L912
.L944:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	addi	a4,s5,-1832
	lla	a3,.LANCHOR0+980
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,824(s1)
	lla	a0,.LC105
	add	a1,a1,s5
	lw	a5,-1352(a1)
	lw	a4,-1356(a1)
	lw	a3,-1360(a1)
	lw	a2,-1364(a1)
	lw	a1,-1368(a1)
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L892
	.size	JpegInit, .-JpegInit
	.align	1
	.globl	jpegInitRC
	.type	jpegInitRC, @function
jpegInitRC:
	addi	sp,sp,-16
	sw	s1,4(sp)
	li	s1,4096
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s2,0(sp)
	add	s1,a0,s1
	addi	s0,sp,16
	lw	s2,704(s1)
	lw	a5,636(s1)
	lw	a4,1188(a0)
	sw	zero,700(s1)
	div	a0,a5,s2
	sw	a4,696(s1)
	sw	a0,680(s1)
	call	__floatsidf
	lla	a5,.LC110
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	call	__fixdfsi
	lw	a4,640(s1)
	lw	a5,644(s1)
	sw	a0,692(s1)
	div	a4,a4,s2
	div	a5,a5,s2
	sw	a4,684(s1)
	sw	a5,688(s1)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	jpegInitRC, .-jpegInitRC
	.section	.rodata.str1.4
	.align	2
.LC116:
	.string	"%s: %s <%s:%u>: \033[40;31mbitrate is error! bitrate=%d, bitrate_max=%d, bitrate_min=%d\n\033[0m\n"
	.align	2
.LC117:
	.string	"last frame size %dbits, quality:%d\n"
	.text
	.align	1
	.globl	jpegUpdateRC
	.type	jpegUpdateRC, @function
jpegUpdateRC:
	addi	sp,sp,-16
	li	a4,4096
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a4,a0,a4
	lw	a3,700(a4)
	mv	s1,a0
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	beq	a3,zero,.L959
	lw	a6,640(a4)
	lw	a7,644(a4)
	lw	a5,636(a4)
	beq	a6,a7,.L980
	ble	a6,a5,.L961
	bge	a7,a5,.L961
	lw	a2,684(a4)
	lw	a5,696(a4)
	bgt	a3,a2,.L978
	lw	a4,688(a4)
	bge	a3,a4,.L969
	addi	a5,a5,2
	sw	a5,1188(a0)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	j	.L965
.L961:
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s2)
	li	a4,6
	bleu	a3,a4,.L970
.L979:
	lw	a5,1188(s1)
.L965:
	li	a4,99
	ble	a5,a4,.L971
.L974:
	li	a5,100
	sw	a5,1188(s1)
.L959:
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L981
.L973:
	lw	a4,1188(s1)
	li	a5,4096
	add	a5,s1,a5
	sw	a4,696(a5)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L980:
	bne	a6,a5,.L961
	lw	a2,680(a4)
	lw	a5,696(a4)
	li	a1,85
	lw	a4,692(a4)
	sub	a3,a2,a3
	bgt	a5,a1,.L962
	ble	a3,a4,.L963
	addi	a5,a5,2
.L964:
	sw	a5,1188(s1)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
.L971:
	li	a4,9
	bgt	a5,a4,.L959
	li	a5,10
	sw	a5,1188(s1)
	j	.L959
.L963:
	neg	a4,a4
	ble	a4,a3,.L964
.L978:
	addi	a5,a5,-2
	sw	a5,1188(s1)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	j	.L965
.L962:
	ble	a3,a4,.L966
	addi	a5,a5,1
	sw	a5,1188(a0)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	j	.L965
.L969:
	sw	a5,1188(a0)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	j	.L965
.L966:
	neg	a4,a4
	sgt	a4,a4,a3
	sub	a5,a5,a4
	sw	a5,1188(a0)
	li	a4,99
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	bgt	a5,a4,.L974
	j	.L959
.L970:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+992
	li	a4,173
	lla	a2,.LC3
	lla	a0,.LC116
	call	_printk
	j	.L979
.L981:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,188
	lla	a3,.LANCHOR0+992
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	a5,4096
	add	a5,s1,a5
	lw	a1,700(a5)
	lw	a2,1188(s1)
	lla	a0,.LC117
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L973
	.size	jpegUpdateRC, .-jpegUpdateRC
	.section	.rodata.str1.4
	.align	2
.LC118:
	.string	"ThumbYBuf"
	.align	2
.LC119:
	.string	"%s: %s <%s:%u>: \033[40;31mThumbYBuf palloc failed!\n\033[0m\n"
	.align	2
.LC120:
	.string	"ThumbCBuf"
	.align	2
.LC121:
	.string	"%s: %s <%s:%u>: \033[40;31mThumbCBuf palloc failed!\n\033[0m\n"
	.align	2
.LC122:
	.string	"%s: %s <%s:%u>: nScale_factor %d  %dx%d thumb_vbv_size %d eOutputFormat %d\n"
	.align	2
.LC123:
	.string	"%s: %s <%s:%u>: \033[40;31mThumbVbvBuf palloc %dbyte fialed!\n\033[0m\n"
	.align	2
.LC124:
	.string	"ThumbVbvBuf Len:{%d,%d} Vir[%p,%p], Phy[0x%08x,0x%08x]"
	.align	2
.LC125:
	.string	"%s: %s <%s:%u>: memory is not available, switch to OnlyExif mode and retry.\n"
	.text
	.align	1
	.globl	JpegEncAllocThumbBuffer
	.type	JpegEncAllocThumbBuffer, @function
JpegEncAllocThumbBuffer:
	addi	sp,sp,-64
	li	a5,4096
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
	addi	s0,sp,64
	add	a5,a0,a5
	lw	a4,-160(a5)
	lw	s2,904(a0)
	lw	s3,908(a0)
	lw	s4,912(a0)
	mv	s1,a0
	beq	a4,zero,.L1034
	lw	a4,-156(a5)
	beq	a4,zero,.L1034
	lw	a4,560(a5)
	li	a3,1
	lw	a5,884(a0)
	lw	a1,888(a0)
	beq	a4,a3,.L1036
	li	a3,2
	beq	a4,a3,.L1037
	li	a3,3
	beq	a4,a3,.L1038
	addi	a5,a5,15
	addi	a3,a1,15
	andi	a5,a5,-16
	andi	a3,a3,-16
.L987:
	mul	a2,a5,a3
	li	a4,4096
	add	a4,s1,a4
	sw	a5,588(a4)
	sw	a3,592(a4)
	sw	a1,596(a4)
	lw	a5,900(s1)
	li	a4,2
	sw	a2,1076(s1)
	beq	a5,a4,.L1039
	li	a3,3
	mv	a4,a2
	beq	a5,a3,.L991
	srli	a4,a2,1
.L991:
	li	s5,8192
	sw	a4,1080(s1)
	add	s5,s1,s5
	lw	a4,1092(s1)
	lw	a5,-1000(s5)
	li	s6,4096
	addi	s6,s6,940
	sub	a5,a5,a4
	add	s6,s1,s6
	addi	s9,s1,1084
	sw	a5,-1000(s5)
	mv	a1,s6
	mv	a0,s9
	lla	a7,.LC118
	li	a6,0
	li	a5,0
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	li	s10,4096
	mv	s7,a0
	beq	a0,zero,.L992
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s6)
	li	a5,6
	bleu	a4,a5,.L993
.L1035:
	addi	s8,s1,1136
.L994:
	lw	a5,1104(s1)
	beq	a5,zero,.L1007
	li	a5,8192
	add	a5,s1,a5
	lw	a4,-1000(a5)
	lw	a3,1092(s1)
	sub	a4,a4,a3
	sw	a4,-1000(a5)
.L1007:
	li	s5,4096
	addi	s5,s5,940
	add	s5,s1,s5
	mv	a0,s9
	mv	a1,s5
	call	PfreeOneIonBuf
	lw	a5,1156(s1)
	beq	a5,zero,.L1008
	li	a5,8192
	add	a5,s1,a5
	lw	a4,-1000(a5)
	lw	a3,1144(s1)
	sub	a4,a4,a3
	sw	a4,-1000(a5)
.L1008:
	mv	a1,s5
	mv	a0,s8
	call	PfreeOneIonBuf
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-160(a5)
	beq	a4,zero,.L1009
	lw	a5,-156(a5)
	beq	a5,zero,.L1009
	lw	a4,0(s6)
	li	a5,5
	bleu	a4,a5,.L1040
.L1010:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-160(a5)
	sw	zero,-156(a5)
	sw	zero,1312(a5)
.L985:
	li	a5,65536
.L984:
	lw	a3,900(s1)
	li	a4,2
	beq	a3,a4,.L1041
	li	a4,3
	bne	a3,a4,.L999
	slli	a5,a5,1
.L999:
	li	a4,4096
	addi	a2,a4,-1
	add	a5,a5,a2
	li	a1,-4096
	lw	a2,0(s6)
	add	s5,s1,a4
	and	a4,a5,a1
	sw	a4,608(s5)
	li	a5,3
	bleu	a2,a5,.L1042
.L1000:
	lw	a1,1056(s1)
	beq	a1,zero,.L1043
.L1001:
	add	a4,a1,a4
	sw	a4,1060(s1)
	mv	a0,s2
	call	__EncAdapterMemGetPhysicAddress
	li	s3,4096
	sw	a0,1064(s1)
	add	s3,s1,s3
	lw	a2,608(s3)
	mv	a5,a0
	lw	a1,1056(s1)
	addi	a4,a2,-1
	add	a5,a4,a5
	sw	a5,1068(s1)
	mv	a0,s2
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a4,0(s6)
	li	a5,2
	bleu	a4,a5,.L1044
.L1004:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,720(a5)
	li	a5,1
	beq	a4,a5,.L1045
.L1005:
	li	s7,0
.L982:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	lw	s10,16(sp)
	mv	a0,s7
	lw	s7,28(sp)
	addi	sp,sp,64
	jr	ra
.L1045:
	lw	a4,1064(s1)
	lw	a5,1068(s1)
	srli	a4,a4,8
	srli	a5,a5,8
	sw	a4,1064(s1)
	sw	a5,1068(s1)
	j	.L1005
.L1034:
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	j	.L985
.L1041:
	li	a4,-1431654400
	slli	a5,a5,2
	addi	a4,a4,-1365
	mulhu	a5,a5,a4
	srli	a5,a5,1
	j	.L999
.L1043:
	mv	a1,a4
	mv	a3,s4
	mv	a2,s3
	mv	a0,s2
	call	__EncAdapterMemPalloc
	sw	a0,1056(s1)
	mv	a1,a0
	bne	a0,zero,.L1002
	lw	a4,0(s6)
	li	a5,6
	bleu	a4,a5,.L1046
.L1003:
	li	s7,-1
	addi	s9,s1,1084
	addi	s8,s1,1136
	j	.L994
.L992:
	lw	a3,1144(s1)
	lw	a5,-1000(s5)
	lw	a4,1092(s1)
	addi	s8,s1,1136
	sub	a5,a5,a3
	add	a5,a5,a4
	sw	a5,-1000(s5)
	lw	a2,1080(s1)
	mv	a1,s6
	mv	a0,s8
	lla	a7,.LC120
	li	a6,0
	li	a5,0
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	mv	s7,a0
	bne	a0,zero,.L1047
	lw	a4,-1000(s5)
	lw	a3,1144(s1)
	add	a5,s1,s10
	add	a4,a4,a3
	sw	a4,-1000(s5)
	lw	a4,-160(a5)
	beq	a4,zero,.L1034
	lw	a5,-156(a5)
	beq	a5,zero,.L1034
	mul	a4,a4,a5
	li	a3,65536
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	slli	a5,a4,1
	add	a5,a5,a4
	srli	a5,a5,2
	add	a5,a5,a3
	j	.L984
.L1036:
	srli	a5,a5,3
	srli	a1,a1,3
	addi	a5,a5,15
	addi	a3,a1,15
	andi	a5,a5,-16
	andi	a3,a3,-16
	j	.L987
.L1039:
	slli	a4,a2,1
	j	.L991
.L1009:
	li	a5,4096
	add	s1,s1,a5
	li	a5,-1
	sw	a5,1312(s1)
	j	.L982
.L1037:
	srli	a5,a5,1
	srli	a1,a1,1
	addi	a5,a5,15
	addi	a3,a1,15
	andi	a5,a5,-16
	andi	a3,a3,-16
	j	.L987
.L1047:
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s6)
	li	a5,6
	bgtu	a4,a5,.L994
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,540
	lla	a3,.LANCHOR0+1008
	lla	a2,.LC3
	lla	a0,.LC121
	call	_printk
	j	.L994
.L1038:
	srli	a5,a5,2
	srli	a1,a1,2
	addi	a5,a5,15
	addi	a3,a1,15
	andi	a5,a5,-16
	andi	a3,a3,-16
	j	.L987
.L1002:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,608(a5)
	j	.L1001
.L1044:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,576
	lla	a3,.LANCHOR0+1008
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a2,608(s3)
	lw	a6,1068(s1)
	lw	a5,1064(s1)
	lw	a4,1060(s1)
	lw	a3,1056(s1)
	mv	a1,a2
	lla	a0,.LC124
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1004
.L1046:
	li	a5,4096
	add	a5,s1,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,608(a5)
	li	a4,567
	lla	a3,.LANCHOR0+1008
	lla	a2,.LC3
	lla	a0,.LC123
	call	_printk
	j	.L1003
.L993:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,531
	lla	a3,.LANCHOR0+1008
	lla	a2,.LC3
	lla	a0,.LC119
	call	_printk
	j	.L1035
.L1042:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,592(s5)
	lw	a6,588(s5)
	lw	a5,560(s5)
	lla	a2,.LC3
	sw	a3,4(sp)
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+1008
	li	a4,559
	lla	a0,.LC122
	call	_printk
	lw	a4,608(s5)
	j	.L1000
.L1040:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,596
	lla	a3,.LANCHOR0+1008
	lla	a2,.LC3
	lla	a0,.LC125
	call	_printk
	j	.L1010
	.size	JpegEncAllocThumbBuffer, .-JpegEncAllocThumbBuffer
	.section	.rodata.str1.4
	.align	2
.LC126:
	.string	"%s: %s <%s:%u>: only support jpg\n"
	.align	2
.LC130:
	.string	"%s: %s <%s:%u>: change Scale_factor to %d\n"
	.align	2
.LC131:
	.string	"%s: %s <%s:%u>: \033[40;31mPlease check size, after scaler must be 4-byte\033[0m\n"
	.align	2
.LC132:
	.string	"%s: %s <%s:%u>: \033[40;31mnow change mode to OnlyExif\033[0m\n"
	.align	2
.LC133:
	.string	"%s: %s <%s:%u>: bEnableThumb %d bOnlyExif %d\n"
	.text
	.align	1
	.type	jpegPrepareThumbInfo, @function
jpegPrepareThumbInfo:
	addi	sp,sp,-96
	li	a5,4096
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	ra,92(sp)
	sw	s2,80(sp)
	addi	s0,sp,96
	add	a5,a0,a5
	lw	a4,612(a5)
	lw	a3, 736(tp)
	sw	a3, -52(s0)
	li	a3, 0
	mv	s1,a0
	bne	a4,zero,.L1106
	lw	s2,884(a0)
	bne	s2,zero,.L1052
.L1054:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	li	s2,0
.L1053:
	li	a4,3
	bleu	a5,a4,.L1107
.L1048:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1108
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	mv	a0,s2
	lw	s2,80(sp)
	addi	sp,sp,96
	jr	ra
.L1052:
	sw	s3,76(sp)
	lw	s3,888(a0)
	beq	s3,zero,.L1100
	sw	s4,72(sp)
	lw	s4,-160(a5)
	beq	s4,zero,.L1055
	sw	s5,68(sp)
	lw	s5,-156(a5)
	bne	s5,zero,.L1056
	lw	s5,68(sp)
.L1055:
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	zero,560(a5)
	sw	zero,544(a5)
	sw	a4,600(a5)
	mv	a0,s1
	call	JpegEncAllocThumbBuffer
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	blt	a0,zero,.L1101
	lw	s3,76(sp)
	lw	s4,72(sp)
	li	s2,0
	j	.L1053
.L1100:
	lw	s3,76(sp)
	j	.L1054
.L1056:
	mv	a0,s2
	sw	s6,64(sp)
	call	__floatunsidf
	mv	s6,a0
	mv	a0,s4
	mv	s4,a1
	call	__floatunsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s6
	mv	a1,s4
	call	__divdf3
	call	__truncdfsf2
	lw	s6,.LC127
	mv	s4,a0
	mv	a1,s6
	call	__gtsf2
	ble	a0,zero,.L1097
	lw	a4,828(s1)
	li	a5,4096
	addi	a5,a5,1587
	li	a3,3
	bleu	a4,a5,.L1059
	li	a5,4096
	addi	a5,a5,1617
	li	a3,1
	bne	a4,a5,.L1059
	li	a3,3
.L1059:
	li	a5,3
	li	a1,1
	li	a0,2
	slli	a4,a3,2
	sw	zero,-84(s0)
	sw	a5,-80(s0)
	sw	a1,-76(s0)
	sw	a0,-72(s0)
	add	a4,a4,s0
	lw	a4,-84(a4)
	or	s2,s2,s3
	li	a2,4096
	srl	a4,s2,a4
	add	a2,s1,a2
	and	a4,a4,a5
	sw	a3,560(a2)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	beq	a4,zero,.L1063
	sw	zero,-68(s0)
	sw	a0,-64(s0)
	sw	a5,-60(s0)
	sw	a1,-56(s0)
	li	a3,-1
.L1067:
	srl	a4,s2,a5
	andi	a4,a4,3
	beq	a4,zero,.L1109
	addi	a5,a5,-1
	bne	a5,a3,.L1067
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s3)
	li	s2,6
	bleu	a5,s2,.L1068
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-160(a5)
	sw	zero,-156(a5)
.L1063:
	mv	a0,s1
	call	JpegEncAllocThumbBuffer
	blt	a0,zero,.L1110
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-160(a5)
	beq	a4,zero,.L1084
	lw	a5,-156(a5)
	beq	a5,zero,.L1084
	li	a2,1
	li	a3,0
.L1071:
	li	a4,4096
	add	a4,s1,a4
	sw	a2,544(a4)
	sw	a3,600(a4)
	lw	a5,0(s3)
	lw	s4,72(sp)
	lw	s3,76(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	li	s2,0
	j	.L1053
.L1097:
	mv	a0,s3
	sw	s7,60(sp)
	call	__floatunsidf
	mv	s7,a0
	mv	a0,s5
	mv	s5,a1
	call	__floatunsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s7
	mv	a1,s5
	call	__divdf3
	call	__truncdfsf2
	mv	a1,s6
	mv	s5,a0
	call	__gtsf2
	ble	a0,zero,.L1098
	lw	a4,828(s1)
	li	a5,4096
	addi	a5,a5,1587
	li	a3,3
	bleu	a4,a5,.L1105
	li	a5,4096
	addi	a5,a5,1617
	li	a3,1
	beq	a4,a5,.L1080
.L1105:
	lw	s7,60(sp)
	j	.L1059
.L1080:
	lw	s7,60(sp)
	li	a3,3
	j	.L1059
.L1084:
	li	a2,0
	li	a3,1
	j	.L1071
.L1098:
	lw	s6,.LC128
	mv	a0,s4
	mv	a1,s6
	call	__gtsf2
	bgt	a0,zero,.L1080
	mv	a1,s6
	mv	a0,s5
	call	__gtsf2
	li	a3,3
	bgt	a0,zero,.L1105
	lw	s6,.LC129
	mv	a0,s4
	mv	a1,s6
	call	__gtsf2
	li	a3,2
	bgt	a0,zero,.L1105
	mv	a1,s6
	mv	a0,s5
	call	__gtsf2
	sgt	a3,a0,zero
	lw	s7,60(sp)
	slli	a3,a3,1
	j	.L1059
.L1106:
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s2)
	li	a4,5
	bleu	a3,a4,.L1111
	sw	zero,544(a5)
	sw	zero,600(a5)
	li	s2,-1
	j	.L1048
.L1109:
	slli	a5,a5,2
	add	a5,a5,s0
	lw	a5,-68(a5)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	li	a4,4096
	lw	a3,0(s3)
	add	a4,s1,a4
	sw	a5,560(a4)
	li	a4,5
	bgtu	a3,a4,.L1063
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+1032
	li	a4,667
	lla	a2,.LC3
	lla	a0,.LC130
	call	_printk
	j	.L1063
.L1101:
	lw	s3,76(sp)
	lw	s4,72(sp)
.L1051:
	li	a4,4096
	add	a4,s1,a4
	sw	zero,544(a4)
	sw	zero,600(a4)
	li	s2,-1
	j	.L1053
.L1110:
	lw	a5,0(s3)
	lw	s4,72(sp)
	lw	s3,76(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	j	.L1051
.L1108:
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	call	__stack_chk_fail
.L1068:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,24(s4)
	li	a4,672
	lla	a3,.LANCHOR0+1032
	lla	a2,.LC3
	lla	a0,.LC131
	call	_printk
	li	a5,4096
	lw	a4,0(s3)
	add	a5,s1,a5
	sw	zero,-160(a5)
	sw	zero,-156(a5)
	bgtu	a4,s2,.L1063
	lw	a1,24(s4)
	li	a4,675
	lla	a3,.LANCHOR0+1032
	lla	a2,.LC3
	lla	a0,.LC132
	call	_printk
	j	.L1063
.L1111:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,615
	lla	a3,.LANCHOR0+1032
	lla	a2,.LC3
	lla	a0,.LC126
	call	_printk
	lw	a5,0(s2)
	j	.L1051
.L1107:
	li	a5,4096
	add	s1,s1,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a6,600(s1)
	lw	a5,544(s1)
	li	a4,697
	lla	a3,.LANCHOR0+1032
	lla	a2,.LC3
	lla	a0,.LC133
	call	_printk
	j	.L1048
	.size	jpegPrepareThumbInfo, .-jpegPrepareThumbInfo
	.section	.rodata.str1.4
	.align	2
.LC134:
	.string	"%s: %s <%s:%u>: ExifInfo set, but preserving Orientation=%d from VENC_IndexParamRotation\n"
	.align	2
.LC135:
	.string	"%s: %s <%s:%u>: ThumbWidth %d %d\n"
	.align	2
.LC136:
	.string	"%s: %s <%s:%u>: jpg_dri_en min width is %d, 1/16 in_w\n"
	.align	2
.LC137:
	.string	"%s: %s <%s:%u>: jpg_dri_en min height is %d, 1/16 in_h\n"
	.align	2
.LC138:
	.string	"%s: %s <%s:%u>: display_width divided by thumbWidth more than 32 times limit\n"
	.align	2
.LC139:
	.string	"%s: %s <%s:%u>: display_height divided by thumbHeight more than 32 times limit\n"
	.align	2
.LC140:
	.string	"%s: %s <%s:%u>: result %d bEnableThumb = %d, bOnlyExif = %d, thumbW = %d, thumbH = %d\n"
	.align	2
.LC141:
	.string	"%s: %s <%s:%u>: jpg not init, exif will init in cal param state\n"
	.align	2
.LC142:
	.string	"%s: %s <%s:%u>: recreate bitstream, cur_vbv_size = %d, old_vbv_size = %d\n"
	.align	2
.LC143:
	.string	"%s: %s <%s:%u>: \033[40;31mBitStreamCreate failed, vbv_size = %d\033[0m\n"
	.align	2
.LC144:
	.string	"%s: %s <%s:%u>: cur_vbv_size(%d) != nStreamBufferSize(%d) Set the vbv_size to the actual palloc size\n"
	.align	2
.LC145:
	.string	"%s: %s <%s:%u>: VENC_IndexParamSetVbvBuf: setvbv_enable= %d,set vbvbuf is %p\n"
	.align	2
.LC146:
	.string	"%s: %s <%s:%u>: \033[40;31mGet MemOpsS failed\n\033[0m\n"
	.align	2
.LC147:
	.string	"%s: %s <%s:%u>: \033[40;31mFailed to import vbv buffer fd=%d\033[0m\n"
	.align	2
.LC148:
	.string	"Imported: vir=%p, phy=%p, size=%zu"
	.align	2
.LC149:
	.string	"the set mjpeg bitRate is %d\n"
	.align	2
.LC150:
	.string	"the set mjpeg bitRate_max is %d, bitRate_min is %d,\n"
	.align	2
.LC151:
	.string	"set frameRate: frameRate=%d...\n"
	.align	2
.LC152:
	.string	"%s: %s <%s:%u>: jpg_dri_en:%d, width:%d, height:%d, dst_width:%d, dst_height:%d\n"
	.align	2
.LC153:
	.string	"dri_in_width %d %d dri_out_width %d dri_out_height %d"
	.align	2
.LC154:
	.string	"dri sw crop[%d]: %d %d %d %d %d"
	.align	2
.LC155:
	.string	"dri hw crop[%d]: %d %d %d %d %d"
	.align	2
.LC156:
	.string	"%s: %s <%s:%u>: JPEG resolution: %ux%u, mcu_interval: %u\n"
	.align	2
.LC157:
	.string	"%s: %s <%s:%u>: \033[40;31mFailed to calculate DRI config\033[0m\n"
	.align	2
.LC158:
	.string	"%s: %s <%s:%u>: jpg_dri_en: %d, crop set count: %d\n"
	.align	2
.LC159:
	.string	"set JPEG DRI interval: %u\n"
	.align	2
.LC160:
	.string	"the set jpeg proc enable is :%d, proc info update freq:%d\n"
	.align	2
.LC161:
	.string	"%s: %s <%s:%u>: \033[40;31mthe jpeg set channel num is %d, is bigger than max num %d\n\033[0m\n"
	.align	2
.LC162:
	.string	"the set jpeg encoder channel is :%d\n"
	.align	2
.LC163:
	.string	"%s: %s <%s:%u>: \033[40;31mthe current encoder version do not support overlay\n\033[0m\n"
	.align	2
.LC164:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set overlay num[%d] is large than MAX_OVERLAY_SIZE[%d]\n\033[0m\n"
	.align	2
.LC165:
	.string	"OlDataBuf"
	.align	2
.LC166:
	.string	"OlInfoBuf"
	.align	2
.LC167:
	.string	"OlFlagBuf"
	.align	2
.LC168:
	.string	"Overlay blk_num:%d, argb_type:%d, OlData(%p,%d), OlInfo(%p,%d), OlFlag(%p,%d)\n"
	.align	2
.LC169:
	.string	"%s: %s <%s:%u>: ROI:bEnable=%d, num=%d\n"
	.align	2
.LC170:
	.string	"%s: %s <%s:%u>: sRect[%d]:nTop=%d, nLeft=%d, nWidth=%d, nHeight=%d\n"
	.align	2
.LC171:
	.string	"%s: %s <%s:%u>: DRI rotation: base=%d, user angle=%d, final Orientation=%d\n"
	.align	2
.LC172:
	.string	"%s: %s <%s:%u>: GDC: LBC format requires zoomH/V=100, forced reset\n"
	.align	2
.LC173:
	.string	"%s: %s <%s:%u>: GDC: Invalid zoomH %d (range 0-200), reset to %d\n"
	.align	2
.LC174:
	.string	"%s: %s <%s:%u>: GDC: Invalid zoomV %d (range 0-200), reset to %d\n"
	.align	2
.LC175:
	.string	"crop %d %d %d %d %d"
	.align	2
.LC176:
	.string	"%s: %s <%s:%u>: gray_len is 0, CGrayBuf may be palloced before VencInit()!\n"
	.align	2
.LC177:
	.string	"%s: %s <%s:%u>: jpegCtx->nChmoraGrayflag %d\n"
	.align	2
.LC178:
	.string	"bEnable %d box_width %d"
	.align	2
.LC179:
	.string	"line_width  %d"
	.align	2
.LC180:
	.string	"%s: %s <%s:%u>: exist jpeg frame, flush, we need newest jpeg\n"
	.align	2
.LC181:
	.string	"%s: %s <%s:%u>: flush jpeg bitstream failed.\n"
	.align	2
.LC182:
	.string	"set OnlineTakePictureEnable: %d"
	.align	2
.LC183:
	.string	"%s: %s <%s:%u>: VENC_IndexParamInsertData: param is NULL!\n"
	.align	2
.LC184:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamInsertData: invalid input param! %d,%p,%d\033[0m\n"
	.text
	.align	1
	.globl	JpegSetParameter
	.type	JpegSetParameter, @function
JpegSetParameter:
	addi	sp,sp,-1584
	sw	s0,1576(sp)
	sw	s2,1568(sp)
	sw	s3,1564(sp)
	sw	ra,1580(sp)
	sw	s1,1572(sp)
	addi	s0,sp,1584
	li	a4,1028
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	mv	s2,a0
	mv	s3,a2
	beq	a1,a4,.L1113
	mv	s1,a1
	bgt	a1,a4,.L1114
	li	a5,520
	bgt	a1,a5,.L1115
	li	a5,511
	bgt	a1,a5,.L1116
	li	a5,22
	bgt	a1,a5,.L1117
	blt	a1,zero,.L1119
	bgtu	a1,a5,.L1119
	lla	a4,.L1147
	slli	a5,a1,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L1147:
	.word	.L1152-.L1147
	.word	.L1151-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1150-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1149-.L1147
	.word	.L1148-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1119-.L1147
	.word	.L1146-.L1147
	.text
.L1114:
	sw	s4,1560(sp)
	li	a5,1320
	addi	s4,a0,872
	ble	a1,a5,.L1375
	li	a4,-1056964608
	addi	a4,a4,-12
	add	a4,a1,a4
	li	a5,16
	bgtu	a4,a5,.L1344
	lla	a3,.L1121
	slli	a4,a4,2
	add	a4,a4,a3
	lw	a5,0(a4)
	add	a5,a5,a3
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L1121:
	.word	.L1130-.L1121
	.word	.L1129-.L1121
	.word	.L1128-.L1121
	.word	.L1127-.L1121
	.word	.L1126-.L1121
	.word	.L1125-.L1121
	.word	.L1124-.L1121
	.word	.L1123-.L1121
	.word	.L1122-.L1121
	.word	.L1344-.L1121
	.word	.L1344-.L1121
	.word	.L1344-.L1121
	.word	.L1344-.L1121
	.word	.L1344-.L1121
	.word	.L1344-.L1121
	.word	.L1344-.L1121
	.word	.L1120-.L1121
	.text
.L1344:
	lw	s4,1560(sp)
.L1119:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L1376
.L1187:
	li	s1,-1
.L1112:
	lw	a5, -52(s0)
	lw	a4, 736(tp)
	xor	a4, a5, a4
	li	a5, 0
	bne	a4,zero,.L1377
	lw	ra,1580(sp)
	lw	s0,1576(sp)
	lw	s2,1568(sp)
	lw	s3,1564(sp)
	mv	a0,s1
	lw	s1,1572(sp)
	addi	sp,sp,1584
	jr	ra
.L1116:
	addi	a5,a1,-512
	li	a4,8
	bgtu	a5,a4,.L1119
	lla	a4,.L1139
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L1139:
	.word	.L1145-.L1139
	.word	.L1144-.L1139
	.word	.L1143-.L1139
	.word	.L1142-.L1139
	.word	.L1141-.L1139
	.word	.L1119-.L1139
	.word	.L1140-.L1139
	.word	.L1119-.L1139
	.word	.L1138-.L1139
	.text
.L1375:
	li	a5,1283
	ble	a1,a5,.L1344
	addi	a5,s1,-1284
	li	a4,36
	bgtu	a5,a4,.L1344
	lla	a4,.L1132
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L1132:
	.word	.L1137-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1136-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1135-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1134-.L1132
	.word	.L1344-.L1132
	.word	.L1344-.L1132
	.word	.L1133-.L1132
	.word	.L1344-.L1132
	.word	.L1131-.L1132
	.text
.L1115:
	li	a5,1026
	beq	a1,a5,.L1154
	li	a5,1027
	bne	a1,a5,.L1119
	li	a0,4096
	addi	a0,a0,744
	mv	a1,a2
	add	a0,s2,a0
	li	a2,16
	call	memcpy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	li	s1,4096
	bleu	a4,a5,.L1378
.L1213:
	li	a5,4096
	add	a5,s2,a5
	lbu	a5,744(a5)
	bne	a5,zero,.L1379
.L1177:
	li	s1,0
	j	.L1112
.L1117:
	li	a5,269
	bne	a1,a5,.L1119
	lw	a5,896(a0)
	li	a4,11
	addi	a3,a5,-8
	bgtu	a3,a4,.L1250
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s1)
	li	a4,5
	bleu	a3,a4,.L1251
	li	a5,8192
	add	a5,a0,a5
	sb	zero,-1064(a5)
	li	s1,0
	j	.L1112
.L1154:
	sw	s4,1560(sp)
	lw	a5,0(a2)
	li	a4,4096
	add	a4,a0,a4
	sw	a5,760(a4)
	li	a6,16
	bleu	a5,a6,.L1272
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s4)
	li	a4,6
	bleu	a3,a4,.L1380
.L1353:
	lw	s4,1560(sp)
	j	.L1187
.L1138:
	li	a0,4096
	addi	a0,a0,640
	mv	a1,a2
	add	a0,s2,a0
	li	a2,40
	call	memcpy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	li	s1,4096
	bgtu	a4,a5,.L1177
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	addi	a4,s1,-209
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	add	s1,s2,s1
	lw	a2,640(s1)
	lla	a0,.LC150
	li	s1,0
	mv	a1,a2
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1112
.L1140:
	lw	a4,0(a2)
	li	a5,4096
	add	a5,a0,a5
	sw	a4,616(a5)
	li	s1,0
	j	.L1112
.L1141:
	li	a0,8192
	addi	a0,a0,-316
	mv	a1,a2
	add	a0,s2,a0
	li	a2,24
	li	s1,8192
	add	s1,s2,s1
	sw	s4,1560(sp)
	sw	s5,1556(sp)
	sw	s6,1552(sp)
	sw	s7,1548(sp)
	call	memcpy
	lw	a5,-316(s1)
	lw	s3,-312(s1)
	lw	s5,-308(s1)
	lw	s6,-304(s1)
	lw	s7,-300(s1)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s4)
	sw	a5,-292(s1)
	sw	s3,-288(s1)
	sw	s5,-284(s1)
	sw	s6,-280(s1)
	sw	s7,-276(s1)
	li	a4,3
	bleu	a3,a4,.L1381
	bne	a5,zero,.L1270
.L1364:
	li	a5,4096
	add	a5,s2,a5
	li	a4,1
	sw	a4,1360(a5)
	lw	s4,1560(sp)
	lw	s5,1556(sp)
	lw	s6,1552(sp)
	lw	s7,1548(sp)
	li	s1,0
	j	.L1112
.L1142:
	lw	a5,0(a2)
	li	a4,5
	beq	a5,a4,.L1382
	li	a3,8
	beq	a5,a3,.L1383
.L1196:
	li	a5,4096
	add	a5,s2,a5
	sw	zero,712(a5)
	li	s1,0
	j	.L1112
.L1143:
	lw	a4,0(a2)
	li	a5,4096
	add	a5,a0,a5
	sw	a4,612(a5)
	li	s1,0
	j	.L1112
.L1144:
	li	a0,4096
	addi	a0,a0,-312
	li	s1,4096
	sw	s4,1560(sp)
	mv	a1,a2
	add	a0,s2,a0
	add	s1,s2,s1
	li	a2,856
	lw	s3,-128(s1)
	call	memcpy
	li	a5,8192
	add	a5,s2,a5
	lw	a3,-292(a5)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	beq	a3,zero,.L1159
	lbu	a3,548(s1)
	beq	a3,zero,.L1159
	sw	s3,-128(s1)
	li	a3,3
	bleu	a4,a3,.L1160
	li	a4,1
	sw	a4,-324(a5)
	lw	a4,-160(s1)
.L1161:
	beq	a4,zero,.L1164
	lw	a5,876(s2)
	srli	a5,a5,6
	bleu	a5,a4,.L1164
	lw	a3,0(s4)
	li	a4,5
	bleu	a3,a4,.L1384
.L1165:
	addi	a5,a5,15
	li	a4,4096
	andi	a5,a5,-16
	add	a4,s2,a4
	sw	a5,-160(a4)
.L1164:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-156(a5)
	beq	a4,zero,.L1167
	lw	a5,880(s2)
	srli	a5,a5,6
	bgeu	a4,a5,.L1167
	lw	a3,0(s4)
	li	a4,5
	bleu	a3,a4,.L1385
.L1363:
	addi	a5,a5,15
	li	a4,4096
	andi	a5,a5,-16
	add	a4,s2,a4
	sw	a5,-156(a4)
.L1167:
	lw	a5,884(s2)
	beq	a5,zero,.L1173
	lw	a5,888(s2)
	bne	a5,zero,.L1386
.L1173:
	lw	a4,0(s4)
	li	a5,5
	bleu	a4,a5,.L1176
.L1362:
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1145:
	lw	a5,0(a2)
	li	a4,99
	ble	a5,a4,.L1178
	sw	a4,1188(a0)
	li	s1,0
	j	.L1112
.L1122:
	lw	a0,824(s2)
	mv	a1,s3
	li	s1,0
	call	IspSetIspbeLdciConfig
	lw	s4,1560(sp)
	j	.L1112
.L1120:
	lbu	a4,1(s3)
	li	a5,4096
	add	a5,s2,a5
	sb	a4,1364(a5)
	lbu	a4,0(s3)
	li	s1,0
	sb	a4,1365(a5)
	lw	s4,1560(sp)
	j	.L1112
.L1130:
	li	a0,8192
	addi	a0,a0,-1168
	mv	a1,s3
	add	a0,s2,a0
	li	a2,32
	call	memcpy
	li	s1,8192
	add	a5,s2,s1
	lw	a4,-1168(a5)
	beq	a4,zero,.L1245
	lw	a4,-1172(a5)
	beq	a4,zero,.L1387
.L1245:
	li	a0,8192
	addi	a0,a0,-1176
	add	a0,s2,a0
	call	wbYuv_Destroy
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1129:
	li	s1,4096
	sw	s5,1556(sp)
	add	s1,s2,s1
	lw	a0,-1132(s1)
	beq	a0,zero,.L1388
	lw	s5,1924(a0)
	lw	s4,1928(a0)
.L1237:
	li	a2,1372
	mv	a1,s3
	addi	a0,a0,956
	li	s1,4096
	call	memcpy
	add	s1,s2,s1
	lw	a4,-1132(s1)
	lw	a2,-1868(s1)
	li	a3,19
	lw	a5,1924(a4)
	beq	a2,a3,.L1389
	li	a3,200
	bleu	a5,a3,.L1242
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,5
	bleu	a2,a3,.L1390
.L1243:
	li	a5,4096
	sw	s5,1924(a4)
	add	a5,s2,a5
	lw	a4,-1132(a5)
.L1242:
	lw	a5,1928(a4)
	li	a3,200
	bleu	a5,a3,.L1240
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,5
	bleu	a2,a3,.L1391
.L1244:
	li	a5,4096
	sw	s4,1928(a4)
	add	a5,s2,a5
	lw	a4,-1132(a5)
.L1240:
	li	a5,4096
	add	a4,a4,a5
	li	a5,1
	sw	a5,-1124(a4)
.L1368:
	lw	s4,1560(sp)
	lw	s5,1556(sp)
	li	s1,0
	j	.L1112
.L1128:
	li	a0,4096
	addi	a0,a0,1240
	add	a0,s2,a0
	li	a2,36
	mv	a1,s3
	li	s1,4096
	call	memcpy
	beq	s4,zero,.L1248
	add	a5,s2,s1
	lw	a4,1268(a5)
	beq	a4,zero,.L1249
	lw	a5,1272(a5)
	bne	a5,zero,.L1248
.L1249:
	lw	a4,884(s2)
	li	a5,4096
	add	a5,s2,a5
	sw	a4,1268(a5)
	lw	a4,888(s2)
	sw	a4,1272(a5)
.L1248:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L1362
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,132
.L1366:
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a5,24(s3)
	lw	a4,20(s3)
	lw	a3,16(s3)
	lw	a2,12(s3)
	lw	a1,4(s3)
	lla	a0,.LC175
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	s4,1560(sp)
	j	.L1112
.L1127:
	li	a0,4096
	addi	a0,a0,1276
	add	a0,s2,a0
	li	a2,36
	mv	a1,s3
	call	memcpy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L1362
	lla	a5,CDC_LOG_LEVEL_NAME
	li	a4,4096
	lw	a1,8(a5)
	addi	a4,a4,138
	j	.L1366
.L1126:
	lw	a2,0(s3)
	lw	a0,824(s2)
	li	a1,4096
	addi	a1,a1,-1868
	add	a1,s2,a1
	call	IspSetIspbeEnable
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1124:
	lw	a0,824(s2)
	mv	a1,s3
	li	s1,0
	call	IspSetIspbeTopConfig
	lw	s4,1560(sp)
	j	.L1112
.L1123:
	lw	a0,824(s2)
	mv	a1,s3
	li	s1,0
	call	IspSetIspbeSharpConfig
	lw	s4,1560(sp)
	j	.L1112
.L1125:
	lw	a2,0(s3)
	lw	a0,824(s2)
	li	a1,4096
	addi	a1,a1,-1868
	add	a1,s2,a1
	call	IspSetIspbeEmbedEnable
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1379:
	li	a0,4096
	addi	a0,a0,764
	add	a0,s2,a0
	call	procInfo_initMem
	li	s1,0
	j	.L1112
.L1151:
	lw	a5,0(a2)
	li	s1,4096
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	s1,a0,s1
	sw	a5,704(s1)
	li	a5,2
	bgtu	a4,a5,.L1177
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-203
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,704(s1)
	lla	a0,.LC151
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1112
.L1152:
	lw	a5,0(a2)
	li	s1,4096
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	add	s1,a0,s1
	sw	a5,636(s1)
	li	a4,2
	bleu	a3,a4,.L1392
.L1194:
	ble	a5,zero,.L1177
	li	a5,4096
	add	a5,s2,a5
	li	a4,1
	sw	a4,632(a5)
	li	s1,0
	j	.L1112
.L1146:
	lw	a4,0(a2)
	li	a5,4096
	add	a5,a0,a5
	sw	a4,580(a5)
	li	s1,0
	j	.L1112
.L1148:
	mv	a1,a2
	addi	a0,a0,1016
	li	a2,20
	sw	s4,1560(sp)
	call	memcpy
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L1393
.L1189:
	lw	a5,1016(s2)
	beq	a5,zero,.L1190
	lw	a5,1024(s2)
	beq	a5,zero,.L1394
.L1190:
	li	a5,8192
	add	a5,s2,a5
	sw	zero,-336(a5)
	sw	zero,-332(a5)
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1149:
	li	a5,4096
	lw	a4,0(a2)
	add	a3,a0,a5
	lw	a6,604(a3)
	addi	a5,a5,-1
	add	a5,a4,a5
	li	a4,-4096
	and	s1,a5,a4
	beq	a6,zero,.L1183
	beq	a6,s1,.L1183
	lw	a0,832(a0)
	beq	a0,zero,.L1183
	sw	s4,1560(sp)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L1395
.L1184:
	call	BitStreamDestroy
	lw	a6,912(s2)
	lw	a5,908(s2)
	lw	a4,904(s2)
	lw	a3,996(s2)
	lw	a1,1016(s2)
	lbu	a0,920(s2)
	mv	a2,s1
	call	BitStreamCreate
	sw	a0,832(s2)
	beq	a0,zero,.L1396
	lw	a6,36(a0)
	beq	a6,s1,.L1347
	lw	a4,0(s4)
	li	a5,5
	bleu	a4,a5,.L1397
.L1188:
	lw	s4,1560(sp)
	mv	s1,a6
.L1183:
	li	a5,4096
	add	a5,s2,a5
	sw	s1,604(a5)
	li	s1,0
	j	.L1112
.L1150:
	li	a5,8192
	add	a5,a0,a5
	lw	a5,-292(a5)
	lw	a6,0(a2)
	beq	a5,zero,.L1235
	addi	a4,a6,270
	li	a5,381775872
	addi	a5,a5,-1001
	srli	a7,a4,3
	mulhu	a7,a7,a5
	li	a1,360
	li	a5,4096
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	add	a5,a0,a5
	li	a3,1
	sb	a3,548(a5)
	li	a3,3
	srli	a7,a7,2
	mul	a7,a7,a1
	sub	a7,a4,a7
	sw	a7,-128(a5)
	bgtu	a2,a3,.L1177
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,44
	li	a5,270
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC171
	call	_printk
	li	s1,0
	j	.L1112
.L1131:
	li	a0,8192
	addi	a0,a0,-1176
	mv	a1,s3
	add	a0,s2,a0
	call	wbYuv_ReturnBufferToEmptyList
	lw	s4,1560(sp)
	mv	s1,a0
	j	.L1112
.L1134:
	lw	s1,824(s2)
	addi	s4,s1,1584
	addi	s2,s4,956
	mv	a0,s2
	call	mutex_lock
	mv	a1,s3
	mv	a0,s4
	li	a2,956
	call	memcpy
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	li	a5,4096
	lw	a4,0(s4)
	add	a5,s1,a5
	li	a3,1
	sw	a3,-1536(a5)
	li	s3,2
	bleu	a4,s3,.L1398
.L1261:
	mv	a0,s2
	call	mutex_unlock
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1135:
	beq	s3,zero,.L1399
	lw	a6,0(s3)
	beq	a6,zero,.L1268
	lw	a4,8(s3)
	li	a5,196608
	addi	a5,a5,-40
	addi	a4,a4,-1
	bgtu	a4,a5,.L1268
	sw	a6,456(s2)
	lw	a5,4(s3)
	li	a4,1
	li	s1,0
	sw	a5,460(s2)
	lw	a5,8(s3)
	sw	a5,464(s2)
	lw	a5,12(s3)
	sw	a4,472(s2)
	sw	a5,468(s2)
	lw	s4,1560(sp)
	j	.L1112
.L1136:
	li	a0,4096
	addi	a0,a0,960
	mv	a1,s3
	add	a0,s2,a0
	li	a2,280
	call	memcpy
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s4)
	li	s1,4096
	add	a5,s2,s1
	li	a4,3
	lw	s3,964(a5)
	bleu	a3,a4,.L1400
.L1232:
	ble	s3,zero,.L1362
	li	a5,4096
	addi	a5,a5,968
	sw	s5,1556(sp)
	add	s2,s2,a5
	li	s1,0
	li	s5,3
	j	.L1234
.L1233:
	addi	s1,s1,1
	addi	s2,s2,16
	beq	s3,s1,.L1368
.L1234:
	lw	a5,0(s4)
	bgtu	a5,s5,.L1233
	lw	a5,12(s2)
	lw	a7,0(s2)
	lw	a6,4(s2)
	sw	a5,4(sp)
	lw	a5,8(s2)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	sw	a5,0(sp)
	addi	a4,a4,26
	mv	a5,s1
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC170
	call	_printk
	j	.L1233
.L1137:
	mv	a1,s3
	li	a2,136
	mv	a0,s4
	sw	s5,1556(sp)
	call	memcpy
	mv	a0,s2
	call	jpegInitSize
	li	s1,4096
	mv	a5,s1
	addi	s1,s1,940
	add	a5,s2,a5
	add	s1,s2,s1
	sw	zero,544(a5)
	sw	zero,600(a5)
	mv	a1,s1
	addi	a0,s2,1084
	lw	s3,904(s2)
	lw	s4,908(s2)
	lw	s5,912(s2)
	call	PfreeOneIonBuf
	mv	a1,s1
	addi	a0,s2,1136
	call	PfreeOneIonBuf
	lw	a1,1056(s2)
	beq	a1,zero,.L1368
	mv	a3,s5
	mv	a2,s4
	mv	a0,s3
	call	__EncAdapterMemPfree
	sw	zero,1056(s2)
	sw	zero,1064(s2)
	lw	s4,1560(sp)
	lw	s5,1556(sp)
	li	s1,0
	j	.L1112
.L1133:
	li	a5,8192
	add	a5,s2,a5
	lw	a5,-328(a5)
	bne	a5,zero,.L1263
	lw	a5,CDC_GLOBAL_LOG_LEVEL
.L1264:
	lw	a4,0(s3)
	li	s1,8192
	add	s1,s2,s1
	sw	a4,-328(s1)
	li	a4,2
	bgtu	a5,a4,.L1362
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,199
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,-328(s1)
	lla	a0,.LC182
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	s4,1560(sp)
	j	.L1112
.L1113:
	lw	a4,828(a0)
	li	a5,135168
	addi	a5,a5,15
	bleu	a4,a5,.L1401
	lbu	a5,0(a2)
	li	s1,64
	bgtu	a5,s1,.L1402
	sw	s4,1560(sp)
	li	s4,4096
	addi	s4,s4,1340
	sw	s6,1552(sp)
	add	s4,a0,s4
	li	s6,4096
	sw	s5,1556(sp)
	add	s6,s2,s6
	mv	a0,s4
	lw	s5,940(s6)
	call	mutex_lock
	li	a5,1
	sw	a5,956(s6)
	lbu	a5,0(s3)
	beq	a5,zero,.L1273
	slli	a3,a5,2
	add	a3,a3,a5
	slli	a3,a3,3
	addi	a4,s3,32
	mv	a2,s1
	add	a3,a4,a3
.L1220:
	lw	a5,0(a4)
	addi	a4,a4,40
	addi	a5,a5,255
	andi	a5,a5,-256
	add	a2,a2,a5
	bne	a3,a4,.L1220
.L1219:
	li	a5,4096
	add	a5,s2,a5
	lw	a3,840(a5)
	lw	a4,856(a5)
	bltu	a3,a2,.L1221
	beq	a4,zero,.L1222
.L1223:
	li	s1,4096
	add	s1,s2,s1
	lw	a5,804(s1)
	beq	a5,zero,.L1403
.L1225:
	li	s1,4096
	add	s1,s2,s1
	lw	a5,908(s1)
	beq	a5,zero,.L1404
.L1227:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L1405
.L1229:
	li	s6,4096
	add	s6,s2,s6
	lw	a3,812(s6)
	lw	a5,864(s6)
	lw	a6,916(s6)
	lw	a7,840(s6)
	lw	a4,856(s6)
	lw	a2,804(s6)
	li	a0,4096
	addi	a0,a0,-1868
	mv	a1,s3
	sw	a3,-1536(s6)
	sw	a5,-1532(s6)
	sw	a6,-1488(s6)
	add	a0,s2,a0
	call	UpdateIspOverlayInfo
	mv	s1,a0
	blt	a0,zero,.L1374
	lw	a2,844(s6)
	lw	a1,856(s6)
	li	a3,4
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a2,792(s6)
	lw	a1,804(s6)
	mv	a0,s5
	li	a3,4
	call	__EncAdapterMemFlushCache
.L1374:
	mv	a0,s4
	call	mutex_unlock
	lw	s4,1560(sp)
	lw	s5,1556(sp)
	lw	s6,1552(sp)
	j	.L1112
.L1160:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-324
	mv	a5,s3
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC134
	call	_printk
	lw	a4,0(s4)
.L1159:
	li	a5,8192
	add	a5,s2,a5
	li	a3,1
	sw	a3,-324(a5)
	li	a5,3
	bleu	a4,a5,.L1406
.L1162:
	li	a5,8192
	add	a5,s2,a5
	lw	a3,-292(a5)
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-160(a5)
	bne	a3,zero,.L1161
	beq	a4,zero,.L1170
	lw	a5,1008(s2)
	slli	a4,a4,5
	bgeu	a4,a5,.L1170
	lw	a3,0(s4)
	li	a4,5
	bleu	a3,a4,.L1407
.L1171:
	srli	a5,a5,5
	addi	a5,a5,15
	li	a4,4096
	andi	a5,a5,-16
	add	a4,s2,a4
	sw	a5,-160(a4)
.L1170:
	li	a5,4096
	add	a5,s2,a5
	lw	a5,-156(a5)
	beq	a5,zero,.L1167
	lw	a4,1012(s2)
	slli	a5,a5,5
	bgeu	a5,a4,.L1167
	lw	a3,0(s4)
	li	a5,5
	bleu	a3,a5,.L1408
	srli	a5,a4,5
	j	.L1363
.L1221:
	beq	a4,zero,.L1222
	li	a4,8192
	add	a4,s2,a4
	lw	a3,844(a5)
	lw	a5,-1000(a4)
	sub	a5,a5,a3
	sw	a5,-1000(a4)
.L1222:
	li	a1,4096
	mv	a0,a1
	addi	a0,a0,836
	addi	a1,a1,940
	add	a1,s2,a1
	add	a0,s2,a0
	lla	a7,.LC165
	li	a6,8
	li	a5,0
	li	a4,0
	li	a3,0
	li	s1,4096
	call	PallocOneIonBuf
	bne	a0,zero,.L1371
	li	a5,8192
	add	a5,s2,a5
	add	s1,s2,s1
	lw	a3,844(s1)
	lw	a4,-1000(a5)
	add	a4,a4,a3
	sw	a4,-1000(a5)
	j	.L1223
.L1268:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L1362
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a7,8(s3)
	lw	a5,16(s3)
	li	a4,4096
	addi	a4,a4,209
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC184
	call	_printk
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1235:
	li	a4,-1240768512
	addi	a4,a4,183
	srli	a5,a6,1
	mulhu	a5,a5,a4
	li	a4,4096
	add	a4,a0,a4
	li	s1,0
	srli	a5,a5,5
	sw	a5,1360(a4)
	j	.L1112
.L1178:
	li	a4,9
	bgt	a5,a4,.L1367
	li	a5,10
.L1367:
	sw	a5,1188(s2)
	li	s1,0
	j	.L1112
.L1250:
	lbu	s1,0(a2)
	beq	s1,zero,.L1373
	li	a4,8192
	add	a4,a0,a4
	lw	a4,-1040(a4)
	beq	a4,zero,.L1254
.L1373:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
.L1252:
	li	a5,8192
	add	a5,s2,a5
	sb	s1,-1064(a5)
	li	a5,3
	bgtu	a4,a5,.L1177
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	mv	a5,s1
	addi	a4,a4,168
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC177
	call	_printk
	li	s1,0
	j	.L1112
.L1272:
	li	s1,0
	lla	s4,CDC_GLOBAL_LOG_LEVEL
.L1214:
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L1409
.L1354:
	lw	s4,1560(sp)
	j	.L1112
.L1382:
	lw	a4,4(a2)
	li	a5,8
	bne	a4,a5,.L1196
	li	a5,4096
	add	a5,a0,a5
	li	a4,1
	sw	a4,712(a5)
	li	s1,0
	j	.L1112
.L1389:
	li	a3,100
	beq	a5,a3,.L1410
.L1239:
	li	a5,100
	li	s1,4096
	sw	a5,1924(a4)
	add	s1,s2,s1
	lw	a2,-1132(s1)
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	sw	a5,1928(a2)
	bleu	a3,a4,.L1241
	lw	a4,-1132(s1)
	j	.L1240
.L1381:
	sw	s8,1544(sp)
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,12(s8)
	li	a4,4096
	sw	s7,4(sp)
	sw	s6,0(sp)
	mv	a7,s5
	mv	a6,s3
	addi	a4,a4,-181
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC152
	call	_printk
	lw	a5,-292(s1)
	beq	a5,zero,.L1370
	lw	s3,-288(s1)
	lw	s5,-284(s1)
	lw	s6,-280(s1)
	lw	s7,-276(s1)
	lw	s8,1544(sp)
.L1270:
	li	a2,1508
	li	a1,0
	addi	a0,s0,-1560
	call	memset
	addi	a4,s0,-1560
	mv	a3,s7
	mv	a2,s6
	mv	a1,s5
	mv	a0,s3
	call	cal_dri_config
	lw	a5,0(s4)
	bne	a0,zero,.L1200
	lw	a4,-1536(s0)
	lw	a6,-1560(s0)
	lw	a0,-1556(s0)
	lw	a1,-1544(s0)
	lw	a2,-1540(s0)
	li	s1,8192
	add	s1,s2,s1
	li	a3,1
	sw	a3,888(s1)
	sw	a6,-288(s1)
	sw	a0,-284(s1)
	sw	a1,-280(s1)
	sw	a2,-276(s1)
	sw	a4,308(s1)
	sw	a4,-296(s1)
	li	a3,2
	bleu	a5,a3,.L1411
.L1201:
	beq	a4,zero,.L1208
	li	a5,8192
	addi	a5,a5,312
	li	s5,8192
	sw	s8,1544(sp)
	add	s5,s2,s5
	add	s8,s2,a5
	addi	s3,s0,-1520
	li	s1,0
	li	s6,2
	li	s7,16
.L1209:
	li	a2,36
	mv	a1,s3
	mv	a0,s8
	call	memcpy
	addi	a1,s3,36
	addi	a0,s8,-580
	li	a2,36
	call	memcpy
	lw	a5,0(s4)
	bleu	a5,s6,.L1412
.L1206:
	lw	a5,308(s5)
	addi	s1,s1,1
	bleu	a5,s1,.L1351
	addi	s8,s8,36
	addi	s3,s3,92
	bne	s1,s7,.L1209
.L1351:
	lw	s8,1544(sp)
.L1208:
	li	a4,8192
	add	a4,s2,a4
	lw	a2,-244(a4)
	lw	a3,-248(a4)
	lw	a1,0(s4)
	addi	a2,a2,15
	addi	a3,a3,15
	srai	a7,a2,31
	srai	a5,a3,31
	andi	a7,a7,15
	andi	a5,a5,15
	add	a7,a7,a2
	add	a5,a5,a3
	srai	a5,a5,4
	srai	a7,a7,4
	mul	a7,a7,a5
	li	a5,3
	sw	a7,-272(a4)
	bgtu	a1,a5,.L1364
	sw	s8,1544(sp)
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a6,-276(a4)
	lw	a5,-280(a4)
	lw	a1,12(s8)
	li	a4,4096
	addi	a4,a4,-144
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC156
	call	_printk
.L1370:
	lw	a4,0(s4)
.L1199:
	li	a5,3
	bleu	a4,a5,.L1212
	lw	s8,1544(sp)
	j	.L1364
.L1263:
	lw	a0,832(s2)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	call	BitStreamGetUnReturnNum
	lw	a5,0(s4)
	bne	a0,zero,.L1264
	li	a4,3
	bleu	a5,a4,.L1413
.L1265:
	li	a5,4096
	add	a5,s2,a5
	lw	a1,940(a5)
	lw	a0,832(s2)
	call	BitStreamReset
	lw	a5,0(s4)
	beq	a0,zero,.L1264
	li	a4,5
	bleu	a5,a4,.L1266
	lw	a4,0(s3)
	li	a5,8192
	add	a5,s2,a5
	sw	a4,-328(a5)
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1399:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L1362
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,206
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC183
	call	_printk
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1383:
	lw	a5,4(a2)
	bne	a5,a4,.L1196
	li	a5,4096
	add	a5,a0,a5
	li	a4,2
	sw	a4,712(a5)
	li	s1,0
	j	.L1112
.L1387:
	li	a3,4096
	addi	a3,a3,940
	add	a3,s2,a3
	lbu	t0,0(a3)
	lbu	t6,1(a3)
	lbu	t5,2(a3)
	lbu	t4,3(a3)
	lbu	t3,4(a3)
	lbu	t1,5(a3)
	lbu	a7,6(a3)
	lbu	a6,7(a3)
	lbu	a0,8(a3)
	lbu	a1,9(a3)
	lbu	a2,10(a3)
	lbu	a3,11(a3)
	add	a4,s2,s1
	sb	t0,-1076(a4)
	sb	t6,-1075(a4)
	sb	t5,-1074(a4)
	sb	t4,-1073(a4)
	sb	t3,-1072(a4)
	sb	t1,-1071(a4)
	sb	a7,-1070(a4)
	sb	a6,-1069(a4)
	sb	a0,-1068(a4)
	sb	a1,-1067(a4)
	sb	a2,-1066(a4)
	sb	a3,-1065(a4)
	lw	a4,-1160(a5)
	beq	a4,zero,.L1246
	lw	a5,-1140(a5)
	beq	a5,zero,.L1246
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L1414
.L1247:
	li	a5,8192
	add	a5,s2,a5
	sw	zero,-1140(a5)
.L1246:
	lw	a3,884(s2)
	lw	a1,900(s2)
	li	a0,8192
	addi	a3,a3,15
	andi	a3,a3,-16
	addi	a0,a0,-1176
	mv	a2,a3
	add	a0,s2,a0
	call	wbYuv_InitMem
	li	s1,8192
	add	a5,s2,s1
	lw	a3,-992(a5)
	lw	a4,-1000(a5)
	lw	a1,-1116(a5)
	lw	a2,-1120(a5)
	li	s1,0
	add	a3,a3,a1
	add	a4,a4,a2
	sw	a3,-992(a5)
	sw	a4,-1000(a5)
	lw	s4,1560(sp)
	j	.L1112
.L1388:
	lw	a0,kmalloc_caches+52
	li	a2,8192
	li	a1,4096
	addi	a2,a2,-1964
	addi	a1,a1,-576
	call	kmalloc_trace
	sw	a0,-1132(s1)
	li	s4,0
	li	s5,0
	j	.L1237
.L1403:
	li	a1,4096
	mv	a0,a1
	addi	a0,a0,784
	addi	a1,a1,940
	add	a1,s2,a1
	add	a0,s2,a0
	lla	a7,.LC166
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	li	a2,1024
	call	PallocOneIonBuf
	bne	a0,zero,.L1371
	li	a5,8192
	add	a5,s2,a5
	lw	a3,792(s1)
	lw	a4,-1000(a5)
	add	a4,a4,a3
	sw	a4,-1000(a5)
	j	.L1225
.L1200:
	li	a4,6
	bleu	a5,a4,.L1211
	li	a5,8192
	add	a5,s2,a5
	sw	zero,-292(a5)
	sw	zero,-316(a5)
	j	.L1364
.L1386:
	mv	a0,s2
	call	jpegPrepareThumbInfo
	lw	a4,0(s4)
	li	a5,3
	mv	s1,a0
	bgtu	a4,a5,.L1354
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-156(a5)
	lw	a7,600(a5)
	lw	a6,544(a5)
	sw	a4,4(sp)
	lw	a5,-160(a5)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	sw	a5,0(sp)
	addi	a4,a4,-296
	mv	a5,a0
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC140
	call	_printk
	lw	s4,1560(sp)
	j	.L1112
.L1404:
	lw	a2,888(s2)
	li	a1,4096
	mv	a0,a1
	addi	a2,a2,15
	srli	a2,a2,4
	addi	a1,a1,940
	addi	a0,a0,888
	slli	a2,a2,5
	add	a1,s2,a1
	add	a0,s2,a0
	lla	a7,.LC167
	li	a6,8
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	bne	a0,zero,.L1371
	li	a5,8192
	add	a5,s2,a5
	lw	a3,896(s1)
	lw	a4,-1000(a5)
	add	a4,a4,a3
	sw	a4,-1000(a5)
	j	.L1227
.L1394:
	li	a5,4096
	add	a5,s2,a5
	lw	s1,940(a5)
	beq	s1,zero,.L1415
	sw	s5,1556(sp)
	lw	s5,1032(s2)
	lw	a2,1020(s2)
	mv	a0,s1
	mv	a1,s5
	call	__EncAdapterMemImport
	mv	s3,a0
	beq	a0,zero,.L1416
	mv	a0,s1
	mv	a1,s3
	call	__EncAdapterMemGetPhysicAddressCpu
	li	s1,8192
	lw	a4,0(s4)
	add	s1,s2,s1
	sw	s3,-336(s1)
	sw	a0,-332(s1)
	li	a5,2
	bgtu	a4,a5,.L1368
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-231
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a3,1020(s2)
	lw	a2,-332(s1)
	lw	a1,-336(s1)
	lla	a0,.LC148
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1368
.L1410:
	lw	a3,1928(a4)
	bne	a3,a5,.L1239
	j	.L1240
.L1273:
	mv	a2,s1
	j	.L1219
.L1347:
	lw	s4,1560(sp)
	j	.L1183
.L1254:
	lw	a2,876(a0)
	lw	a4,880(a0)
	li	a3,1
	addi	a2,a2,31
	addi	a4,a4,31
	andi	a2,a2,-32
	andi	a4,a4,-32
	mul	a2,a2,a4
	bleu	a2,a3,.L1417
	sw	s4,1560(sp)
	addi	a5,a5,-4
	li	a4,3
	bleu	a5,a4,.L1257
	srli	a2,a2,1
.L1257:
	li	a1,4096
	li	a0,8192
	addi	a1,a1,940
	addi	a0,a0,-1060
	add	a1,s2,a1
	add	a0,s2,a0
	lla	a7,.LC112
	li	a6,0
	li	a5,0
	li	a4,0
	li	a3,0
	li	s4,4096
	li	s3,8192
	call	PallocOneIonBuf
	beq	a0,zero,.L1258
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s1)
	li	a5,6
	bleu	a4,a5,.L1259
	add	s3,s2,s3
	sb	zero,-1064(s3)
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1415:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1362
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-242
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC146
	call	_printk
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1416:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L1418
.L1193:
	sw	zero,1016(s2)
	lw	s4,1560(sp)
	lw	s5,1556(sp)
	li	s1,0
	j	.L1112
.L1417:
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a5,5
	bleu	a4,a5,.L1256
	li	a5,8192
	add	a5,a0,a5
	sb	s1,-1064(a5)
	li	s1,0
	j	.L1112
.L1402:
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	li	a4,6
	bgtu	a3,a4,.L1187
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	mv	a6,s1
	addi	a4,a4,-85
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC164
	call	_printk
	j	.L1187
.L1377:
	sw	s4,1560(sp)
	sw	s5,1556(sp)
	sw	s6,1552(sp)
	sw	s7,1548(sp)
	sw	s8,1544(sp)
	sw	s9,1540(sp)
	call	__stack_chk_fail
.L1258:
	add	s3,s2,s3
	lw	a2,-1056(s3)
	lw	a0,-1040(s3)
	li	a1,128
	add	s4,s2,s4
	lw	s4,940(s4)
	call	memset
	lw	a2,-1052(s3)
	lw	a1,-1040(s3)
	mv	a0,s4
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a5,-1000(s3)
	lw	a3,-1052(s3)
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a4)
	add	a5,a5,a3
	sw	a5,-1000(s3)
	lw	s4,1560(sp)
	j	.L1252
.L1401:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L1187
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-92
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC163
	call	_printk
	j	.L1187
.L1371:
	mv	a0,s4
	call	mutex_unlock
	lw	s4,1560(sp)
	lw	s5,1556(sp)
	lw	s6,1552(sp)
	j	.L1187
.L1396:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1353
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,s1
	addi	a4,a4,-266
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC143
	call	_printk
	lw	s4,1560(sp)
	j	.L1187
.L1398:
	sw	s5,1556(sp)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,183
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a2,1612(s1)
	lw	a1,1584(s1)
	lla	a0,.LC178
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s3,.L1419
	lw	s5,1556(sp)
	j	.L1261
.L1419:
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,184
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,1592(s1)
	lla	a0,.LC179
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	s5,1556(sp)
	j	.L1261
.L1408:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-303
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC139
	call	_printk
	lw	a4,1012(s2)
	srli	a5,a4,5
	j	.L1363
.L1406:
	li	a5,4096
	add	a5,s2,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a6,-156(a5)
	lw	a1,12(a4)
	lw	a5,-160(a5)
	li	a4,4096
	addi	a4,a4,-321
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC135
	call	_printk
	j	.L1162
.L1407:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-307
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC138
	call	_printk
	lw	a5,1008(s2)
	j	.L1171
.L1256:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,150
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC176
	call	_printk
	lw	a4,0(s3)
	j	.L1252
.L1395:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-272
	mv	a5,s1
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC142
	call	_printk
	lw	a0,832(s2)
	j	.L1184
.L1397:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	mv	a5,s1
	addi	a4,a4,-262
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC144
	call	_printk
	lw	a5,832(s2)
	lw	a6,36(a5)
	j	.L1188
.L1411:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-168
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a4,-276(s1)
	lw	a3,-280(s1)
	lw	a2,-284(s1)
	lw	a1,-288(s1)
	lla	a0,.LC153
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a4,308(s1)
	j	.L1201
.L1393:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a6,1024(s2)
	lw	a5,1016(s2)
	li	a4,4096
	addi	a4,a4,-250
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC145
	call	_printk
	j	.L1189
.L1376:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,227
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	mv	a1,s1
	lla	a0,.LC41
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1187
.L1384:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,-318
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC136
	call	_printk
	lw	a5,876(s2)
	srli	a5,a5,6
	j	.L1165
.L1409:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-106
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	li	s3,4096
	call	_printk
	add	s3,s2,s3
	lw	a1,760(s3)
	lla	a0,.LC162
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	s4,1560(sp)
	j	.L1112
.L1380:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-111
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC161
	call	_printk
	li	s1,-1
	j	.L1214
.L1378:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	addi	a4,s1,-124
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	add	s1,s2,s1
	lw	a2,748(s1)
	lbu	a1,744(s1)
	lla	a0,.LC160
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1213
.L1392:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-216
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,636(s1)
	lla	a0,.LC149
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,636(s1)
	j	.L1194
.L1405:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-27
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	s1,4096
	add	a2,s2,s1
	lw	a0,892(a2)
	lw	a7,908(a2)
	lw	a6,788(a2)
	lw	a5,804(a2)
	lw	a4,840(a2)
	lw	a3,856(a2)
	lbu	a1,0(s3)
	lw	a2,4(s3)
	sw	a0,0(sp)
	lla	a0,.LC168
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1229
.L1390:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,72
	mv	a6,s5
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC173
	call	_printk
	lw	a4,-1132(s1)
	j	.L1243
.L1414:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,111
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC114
	call	_printk
	j	.L1247
.L1251:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,144
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC111
	call	_printk
	lw	a4,0(s1)
	li	s1,0
	j	.L1252
.L1418:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,s5
	addi	a4,a4,-237
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC147
	call	_printk
	j	.L1193
.L1259:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,157
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC113
	call	_printk
	lw	a4,0(s1)
	lw	s4,1560(sp)
	li	s1,0
	j	.L1252
.L1391:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,76
	mv	a6,s4
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC174
	li	s1,4096
	call	_printk
	add	s1,s2,s1
	lw	a4,-1132(s1)
	j	.L1244
.L1241:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,68
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC172
	call	_printk
	lw	a4,-1132(s1)
	j	.L1240
.L1266:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,195
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC181
	call	_printk
	lw	a5,0(s4)
	j	.L1264
.L1413:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,191
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC180
	call	_printk
	j	.L1265
.L1400:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a5,960(a5)
	addi	a4,s1,23
	mv	a6,s3
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC169
	call	_printk
	j	.L1232
.L1176:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-292
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC141
	call	_printk
	lw	s4,1560(sp)
	li	s1,0
	j	.L1112
.L1412:
	sw	s9,1540(sp)
	lla	s9,CDC_LOG_LEVEL_NAME
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-161
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a5,20(s8)
	lw	a6,24(s8)
	lw	a4,16(s8)
	lw	a3,12(s8)
	lw	a2,4(s8)
	mv	a1,s1
	lla	a0,.LC154
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s6,.L1420
	lw	s9,1540(sp)
	j	.L1206
.L1420:
	lw	a1,8(s9)
	li	a4,4096
	addi	a4,a4,-155
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a6,-556(s8)
	lw	a5,-560(s8)
	lw	a4,-564(s8)
	lw	a3,-568(s8)
	lw	a2,-576(s8)
	mv	a1,s1
	lla	a0,.LC155
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	s9,1540(sp)
	j	.L1206
.L1385:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,-314
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC137
	call	_printk
	lw	a5,880(s2)
	srli	a5,a5,6
	j	.L1363
.L1211:
	sw	s8,1544(sp)
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,24(s8)
	li	a4,4096
	addi	a4,a4,-140
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC157
	call	_printk
	li	a5,8192
	add	a5,s2,a5
	lw	a4,0(s4)
	sw	zero,-292(a5)
	sw	zero,-316(a5)
	j	.L1199
.L1212:
	li	s1,8192
	add	s1,s2,s1
	lw	a5,-292(s1)
	lw	a6,308(s1)
	lw	a1,12(s8)
	li	a4,4096
	addi	a4,a4,-134
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC158
	call	_printk
	li	s3,4096
	lw	a4,0(s4)
	li	a5,1
	add	s3,s2,s3
	sw	a5,1360(s3)
	li	a5,2
	bgtu	a4,a5,.L1369
	lw	a1,8(s8)
	li	a4,4096
	addi	a4,a4,-132
	lla	a3,.LANCHOR0+1056
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,-272(s1)
	lla	a0,.LC159
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
.L1369:
	lw	s4,1560(sp)
	lw	s5,1556(sp)
	lw	s6,1552(sp)
	lw	s7,1548(sp)
	lw	s8,1544(sp)
	li	s1,0
	j	.L1112
	.size	JpegSetParameter, .-JpegSetParameter
	.section	.rodata.str1.4
	.align	2
.LC185:
	.string	"jpg_dri_en: %d, rst_cnt: %d, prev_crop_idx: %d"
	.align	2
.LC186:
	.string	"SwCrop left %d top %d width %d height %d"
	.align	2
.LC187:
	.string	"HwCrop left %d top %d width %d height %d"
	.align	2
.LC188:
	.string	"%s: %s <%s:%u>: [%s,%d],the crop parameter error!\n"
	.align	2
.LC189:
	.string	"jpg_dri_en:%d part_0_has_enc:%d"
	.align	2
.LC190:
	.string	"first frame has header"
	.align	2
.LC191:
	.string	"second frame not has header"
	.align	2
.LC192:
	.string	"top reg overtime"
	.align	2
.LC193:
	.string	"enc reg overtime"
	.align	2
.LC194:
	.string	"encpp reg overtime"
	.align	2
.LC195:
	.string	"%s: %s <%s:%u>: \033[40;31mjpeg encoder wait interrupt overtime\033[0m\n"
	.align	2
.LC196:
	.string	"%s: %s <%s:%u>: \033[40;31mencoder size is [%d] large than valid size[%d]\n\033[0m\n"
	.align	2
.LC197:
	.string	"%s: %s <%s:%u>: \033[40;31mencoder mblevel encode overflow\n\033[0m\n"
	.text
	.align	1
	.globl	JpegEncMainFrame
	.type	JpegEncMainFrame, @function
JpegEncMainFrame:
	addi	sp,sp,-240
	sw	ra,236(sp)
	sw	s0,232(sp)
	sw	s1,228(sp)
	addi	s0,sp,240
	sw	s2,224(sp)
	sw	s3,220(sp)
	sw	s4,216(sp)
	sw	s5,212(sp)
	sw	s7,204(sp)
	sw	s6,208(sp)
	mv	s1,a0
	li	a2,176
	mv	s2,a1
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	li	a1,0
	addi	a0,s0,-232
	lw	s6,844(s1)
	call	memset
	lw	a0,832(s1)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	call	BitStreamWriteOffset
	mv	s7,a0
	lw	a0,832(s1)
	call	BitStreamFreeBufferSize
	lw	a3,0(s4)
	li	a5,4096
	add	a5,s1,a5
	li	a4,2
	lw	s5,940(a5)
	mv	s3,a0
	bleu	a3,a4,.L1493
.L1422:
	li	a5,8192
	add	a4,s1,a5
	lw	a3,-292(a4)
	beq	a3,zero,.L1424
	lw	a2,308(a4)
	bne	a2,zero,.L1494
.L1424:
	lw	a5,888(s1)
	lw	a4,884(s1)
	lw	a1,1188(s1)
	sw	a5,1012(s1)
	sw	a4,1008(s1)
	mv	a0,s1
	call	jpeg_set_quant_tbl
	lw	a5,48(s2)
	beq	a5,zero,.L1426
	lw	a1,60(s2)
	lw	a3,876(s1)
	bgt	a1,a3,.L1427
	lw	a2,64(s2)
	lw	a4,880(s1)
	bgt	a2,a4,.L1427
	li	a5,31
	ble	a1,a5,.L1427
	ble	a2,a5,.L1427
	lw	a5,52(s2)
	blt	a3,a5,.L1427
	lw	a3,56(s2)
	blt	a4,a3,.L1427
	li	a4,4096
	add	a4,s1,a4
	lw	a2,720(a4)
	andi	a5,a5,-16
	sw	a5,564(a4)
	li	a3,1
	lw	a5,56(s2)
	beq	a2,a3,.L1495
	andi	a5,a5,-16
	sw	a5,568(a4)
	lw	a5,60(s2)
	lw	a3,556(a4)
	addi	a5,a5,15
	andi	a5,a5,-16
	sw	a5,572(a4)
	lw	a5,64(s2)
	beq	a3,zero,.L1433
	addi	a5,a5,15
	andi	a5,a5,-16
	sw	a5,576(a4)
.L1426:
	li	a4,65536
	li	a5,4096
	add	a5,s1,a5
	sw	a4,24(s6)
	li	a4,1
	sw	a4,-1832(a5)
	mv	a1,s2
	mv	a0,s1
	call	jpegSetEncppParam.constprop.0.isra.0
	lw	a0,824(s1)
	li	a1,4096
	addi	a1,a1,-1868
	add	a1,s1,a1
	call	SetIspRegister
	li	a5,15
	lw	a4,20(s6)
	sw	a5,20(s6)
	lw	a3,28(s6)
	slli	a4,s7,3
	add	a5,s7,s3
	ori	a3,a3,7
	sw	a3,28(s6)
	sw	a4,136(s6)
	lw	a3,852(s1)
	slli	a5,a5,3
	li	a4,268369920
	sw	a3,128(s6)
	lw	a3,856(s1)
	sw	a3,132(s6)
	bgtu	a5,a4,.L1496
.L1434:
	sw	a5,140(s6)
	li	a5,-2147483648
	sw	a5,4(s6)
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L1497
.L1435:
	li	a5,8192
	add	a5,s1,a5
	lw	a4,-292(a5)
	beq	a4,zero,.L1436
	lw	a5,-320(a5)
	bne	a5,zero,.L1437
.L1436:
	mv	a2,s7
	mv	a3,s3
	li	a1,1
	mv	a0,s1
	call	jpegEncHeader
	mv	a2,s3
	mv	a0,s1
	li	a1,1
	call	jpegFlushHeaderToVbv
	li	a4,-1
	lw	a5,0(s4)
	beq	a0,a4,.L1498
	li	a4,2
	bleu	a5,a4,.L1499
.L1442:
	lhu	a4,1192(s1)
	li	a2,4096
	add	a2,s1,a2
	srli	a5,a4,1
	addi	a5,a5,1024
	div	a5,a5,a4
	li	a3,1073741824
	li	a0,-2147483648
	li	a1,4096
	addi	a1,a1,1634
	sw	a5,-1880(a2)
	lhu	a4,1448(s1)
	andi	a5,a5,2047
	or	a5,a5,a3
	srli	a3,a4,1
	addi	a3,a3,1024
	div	a3,a3,a4
	andi	a4,a3,2047
	slli	a4,a4,16
	or	a5,a4,a5
	sw	a3,-1876(a2)
	sw	a3,-1872(a2)
	or	a5,a5,a0
	sw	a5,4(s6)
	lw	a5,828(s1)
	bleu	a5,a1,.L1444
	lbu	a5,952(a2)
	beq	a5,zero,.L1445
	lw	a4,1188(s1)
	li	a5,79
	bgt	a4,a5,.L1445
	li	a3,69
	li	a5,1304
	ble	a4,a3,.L1447
	li	a5,1292
.L1447:
	sw	a5,8(s6)
.L1444:
	li	a3,4096
	addi	a3,a3,-1880
	addi	a1,s1,1704
	sw	zero,224(s6)
	add	a3,s1,a3
	mv	a5,a1
	addi	a2,s6,228
.L1449:
	lw	a4,0(a5)
	addi	a5,a5,4
	sw	a4,0(a2)
	bne	a3,a5,.L1449
	li	a5,65536
	addi	a5,a5,8
	sw	a5,24(s6)
	lw	a4,496(s1)
	li	a5,1
	beq	a4,a5,.L1500
	lw	a5,908(s1)
	lw	a0,912(s1)
	lw	a5,24(a5)
	jalr	a5
	bne	a0,zero,.L1501
	sw	s8,200(sp)
	lw	a0,832(s1)
	call	BitStreamWriteOffset
	lw	a4,144(s6)
	lw	a5,416(s1)
	lw	a3,420(s1)
	srli	a4,a4,3
	mv	s8,a0
	sub	a5,a5,a3
	add	a5,a5,a4
	sw	a5,-228(s0)
	lw	s7,28(s6)
	andi	a4,s7,2
	beq	a4,zero,.L1454
	lw	a3,0(s4)
	li	a4,6
	bleu	a3,a4,.L1502
.L1455:
	sw	s7,28(s6)
	lw	a1,12(s2)
	lw	a0,8(s2)
	lw	a2,-228(s0)
	lw	a5,860(s1)
	li	a3,1
	sw	a1,-220(s0)
	sw	a3,-216(s0)
	sw	s8,-232(s0)
	sw	a0,-224(s0)
	add	a4,s8,a2
	lbu	a3,920(s1)
	lw	a1,864(s1)
	blt	a4,a5,.L1456
	sub	a5,a5,s8
	sub	s2,a2,a5
	beq	a3,zero,.L1503
.L1458:
	li	a5,-1
	add	a1,a1,s2
	sb	a5,0(a1)
	lw	a5,864(s1)
	li	a4,-39
	add	a5,a5,s2
	sb	a4,1(a5)
	lbu	a5,920(s1)
	beq	a5,zero,.L1504
.L1461:
	lw	a5,-228(s0)
	li	a4,4096
	add	a4,s1,a4
	addi	a5,a5,2
	slli	a3,a5,3
	sw	a3,700(a4)
	lw	a0,832(s1)
	addi	a1,s0,-232
	sw	a5,-228(s0)
	call	BitStreamAddOneBitstream
	lw	s8,200(sp)
.L1451:
	li	a5,8192
	add	a5,s1,a5
	lw	a4,-292(a5)
	beq	a4,zero,.L1465
	lw	a4,308(a5)
	li	a3,1
	bleu	a4,a3,.L1465
	li	a3,4096
	add	s1,s1,a3
	lw	a3,1240(s1)
	remu	a4,a3,a4
	sw	a4,892(a5)
.L1465:
	li	a0,0
.L1421:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1505
	lw	ra,236(sp)
	lw	s0,232(sp)
	lw	s1,228(sp)
	lw	s2,224(sp)
	lw	s3,220(sp)
	lw	s4,216(sp)
	lw	s5,212(sp)
	lw	s6,208(sp)
	lw	s7,204(sp)
	addi	sp,sp,240
	jr	ra
.L1496:
	lw	a2,828(s1)
	li	a3,135168
	addi	a3,a3,271
	bgtu	a2,a3,.L1434
	mv	a5,a4
	j	.L1434
.L1454:
	andi	a5,s7,4
	beq	a5,zero,.L1455
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1455
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1638
	lla	a3,.LANCHOR0+1076
	lla	a2,.LC3
	lla	a0,.LC197
	call	_printk
	j	.L1455
.L1437:
	li	a4,1
	bne	a5,a4,.L1442
	lw	a4,0(s4)
	sw	s7,420(s1)
	li	a5,2
	bgtu	a4,a5,.L1442
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1523
	lla	a3,.LANCHOR0+1076
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lla	a0,.LC191
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1442
.L1494:
	sw	s8,200(sp)
	sw	s9,196(sp)
	lw	a3,892(a4)
	li	s8,4096
	add	s8,s1,s8
	addi	a3,a3,1
	remu	a3,a3,a2
	li	s9,2
	slli	a4,a3,3
	add	a4,a4,a3
	slli	a4,a4,2
	add	a4,s1,a4
	add	a5,a5,a4
	lw	t3,312(a5)
	lw	t1,316(a5)
	lw	a7,320(a5)
	lw	a6,324(a5)
	lw	a0,328(a5)
	lw	a1,332(a5)
	lw	a2,336(a5)
	lw	a3,340(a5)
	lw	a4,344(a5)
	sw	t3,1240(s8)
	sw	t1,1244(s8)
	sw	a7,1248(s8)
	sw	a6,1252(s8)
	sw	a0,1256(s8)
	sw	a1,1260(s8)
	sw	a2,1264(s8)
	sw	a3,1268(s8)
	sw	a4,1272(s8)
	lw	t3,-268(a5)
	lw	t1,-264(a5)
	lw	a7,-260(a5)
	lw	a6,-256(a5)
	lw	a0,-252(a5)
	lw	a1,-248(a5)
	lw	a2,-244(a5)
	lw	a3,-240(a5)
	lw	a4,-236(a5)
	sw	t3,1276(s8)
	sw	t1,1280(s8)
	sw	a7,1284(s8)
	lw	a5,0(s4)
	sw	a6,1288(s8)
	sw	a0,1292(s8)
	sw	a1,1296(s8)
	sw	a2,1300(s8)
	sw	a3,1304(s8)
	sw	a4,1308(s8)
	bleu	a5,s9,.L1506
	lw	s8,200(sp)
	lw	s9,196(sp)
	j	.L1424
.L1495:
	andi	a5,a5,-8
	sw	a5,568(a4)
	lw	a5,60(s2)
	lw	a3,724(a4)
	addi	a5,a5,7
	andi	a5,a5,-8
	sw	a5,572(a4)
	lw	a5,64(s2)
	beq	a3,zero,.L1432
	addi	a5,a5,7
	andi	a5,a5,-8
	sw	a5,576(a4)
	j	.L1426
.L1445:
	li	a5,-1073741824
	sw	a5,8(s6)
	j	.L1444
.L1456:
	beq	a3,zero,.L1507
.L1462:
	addi	a3,a4,2
	bgt	a3,a5,.L1463
	add	a5,a1,a4
	li	a3,-1
	sb	a3,0(a5)
	lw	a5,864(s1)
	li	a3,-39
	add	a5,a5,a4
	sb	a3,1(a5)
	lbu	a5,920(s1)
	bne	a5,zero,.L1461
	lw	a1,864(s1)
	mv	a0,s5
	li	a3,4
	add	a1,a1,a4
	li	a2,2
	call	__EncAdapterMemFlushCache
	j	.L1461
.L1433:
	andi	a5,a5,-16
	sw	a5,576(a4)
	j	.L1426
.L1463:
	add	a1,a1,a5
	li	a5,-1
	sb	a5,-1(a1)
	lw	a5,864(s1)
	li	a4,-39
	sb	a4,0(a5)
	lbu	a5,920(s1)
	bne	a5,zero,.L1461
	lw	a5,860(s1)
	lw	a1,864(s1)
	mv	a0,s5
	addi	a5,a5,-1
	add	a1,a1,a5
	li	a3,4
	li	a2,1
	call	__EncAdapterMemFlushCache
	lw	a1,864(s1)
	mv	a0,s5
	li	a3,4
	li	a2,1
	call	__EncAdapterMemFlushCache
	j	.L1461
.L1432:
	andi	a5,a5,-8
	sw	a5,576(a4)
	j	.L1426
.L1500:
	li	a5,4096
	sw	a1,512(s1)
	sw	zero,580(s1)
	add	a5,s1,a5
	lw	a2,-1560(a5)
	lw	a4,848(s1)
	lw	a3,844(s1)
	sw	a2,500(s1)
	lw	a5,940(a5)
	lw	a2,840(s1)
	lw	a1,836(s1)
	addi	a0,s1,492
	call	vcuUtil_transformFrameRegInfoJpg
	j	.L1451
.L1507:
	add	a1,a1,s8
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a4,-228(s0)
	lw	a3,-232(s0)
	lw	a5,860(s1)
	lw	a1,864(s1)
	add	a4,a4,a3
	j	.L1462
.L1504:
	lw	a1,864(s1)
	mv	a0,s5
	li	a3,4
	add	a1,a1,s2
	li	a2,2
	call	__EncAdapterMemFlushCache
	j	.L1461
.L1503:
	add	a1,a1,s8
	mv	a2,a5
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a1,864(s1)
	ble	s2,zero,.L1458
	li	a3,0
	mv	a2,s2
	mv	a0,s5
	call	__EncAdapterMemFlushCache
	lw	a1,864(s1)
	j	.L1458
.L1498:
	li	a4,3
	bleu	a5,a4,.L1508
	li	a0,2
	j	.L1421
.L1427:
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L1509
.L1430:
	li	a0,-1
	j	.L1421
.L1501:
	lw	a0,836(s1)
	lla	a1,.LC192
	call	EncAdapterPrintReg
	lw	a0,844(s1)
	lla	a1,.LC193
	call	EncAdapterPrintReg
	lw	a0,840(s1)
	lla	a1,.LC194
	call	EncAdapterPrintReg
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1430
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1614
	lla	a3,.LANCHOR0+1076
	lla	a2,.LC3
	lla	a0,.LC195
	call	_printk
	li	a0,-1
	j	.L1421
.L1505:
	sw	s8,200(sp)
	sw	s9,196(sp)
	sw	s10,192(sp)
	call	__stack_chk_fail
.L1493:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1410
	lla	a3,.LANCHOR0+1076
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	a5,8192
	add	a5,s1,a5
	lw	a3,892(a5)
	lw	a2,308(a5)
	lw	a1,-292(a5)
	lla	a0,.LC185
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1422
.L1499:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1520
	lla	a3,.LANCHOR0+1076
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lla	a0,.LC190
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1442
.L1497:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1510
	lla	a3,.LANCHOR0+1076
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	a5,8192
	add	a5,s1,a5
	lw	a2,-320(a5)
	lw	a1,-292(a5)
	lla	a0,.LC189
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1435
.L1502:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	mv	a6,s3
	li	a4,1633
	lla	a3,.LANCHOR0+1076
	lla	a2,.LC3
	lla	a0,.LC196
	call	_printk
	j	.L1455
.L1506:
	sw	s10,192(sp)
	lla	s10,CDC_LOG_LEVEL_NAME
	lw	a1,8(s10)
	li	a4,1416
	lla	a3,.LANCHOR0+1076
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a4,1264(s8)
	lw	a3,1260(s8)
	lw	a2,1256(s8)
	lw	a1,1252(s8)
	lla	a0,.LC186
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s9,.L1510
	lw	s8,200(sp)
	lw	s9,196(sp)
	lw	s10,192(sp)
	j	.L1424
.L1508:
	li	a5,4096
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,s1,a5
	lw	a1,12(a4)
	lw	a5,620(a5)
	li	a4,1517
	lla	a3,.LANCHOR0+1076
	lla	a2,.LC3
	lla	a0,.LC99
	call	_printk
	li	a0,2
	j	.L1421
.L1509:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a6,1442
	lla	a5,.LANCHOR0+1076
	mv	a4,a6
	mv	a3,a5
	lla	a2,.LC3
	lla	a0,.LC188
	call	_printk
	li	a0,-1
	j	.L1421
.L1510:
	lw	a1,8(s10)
	li	a4,1418
	lla	a3,.LANCHOR0+1076
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a4,1300(s8)
	lw	a3,1296(s8)
	lw	a2,1292(s8)
	lw	a1,1288(s8)
	lla	a0,.LC187
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	s8,200(sp)
	lw	s9,196(sp)
	lw	s10,192(sp)
	j	.L1424
	.size	JpegEncMainFrame, .-JpegEncMainFrame
	.align	1
	.globl	JpegEncFreeThumbBuffer
	.type	JpegEncFreeThumbBuffer, @function
JpegEncFreeThumbBuffer:
	addi	sp,sp,-32
	sw	s2,16(sp)
	li	s2,4096
	addi	s2,s2,940
	add	s2,a0,s2
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	mv	s1,a0
	sw	s4,8(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	mv	a1,s2
	addi	a0,a0,1084
	lw	s3,904(s1)
	lw	s4,908(s1)
	lw	s5,912(s1)
	call	PfreeOneIonBuf
	mv	a1,s2
	addi	a0,s1,1136
	call	PfreeOneIonBuf
	lw	a1,1056(s1)
	beq	a1,zero,.L1511
	mv	a3,s5
	mv	a2,s4
	mv	a0,s3
	call	__EncAdapterMemPfree
	sw	zero,1056(s1)
	sw	zero,1064(s1)
.L1511:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
	.size	JpegEncFreeThumbBuffer, .-JpegEncFreeThumbBuffer
	.section	.rodata.str1.4
	.align	2
.LC198:
	.string	"jpegCtx->thumbBaseAddVir: %p"
	.align	2
.LC199:
	.string	"out_buffer_offset %d, valid_buffer_size: %d"
	.align	2
.LC200:
	.string	"%s: %s <%s:%u>:  F%d thumb sw data flush to vbv is error! \n"
	.align	2
.LC201:
	.string	"interrupt overtime,so UnInitExif !!!"
	.align	2
.LC202:
	.string	"out_buffer_offset: %d, thumbnail_length: %d, thumbLen: %d"
	.text
	.align	1
	.globl	JpegEncThumbFrame
	.type	JpegEncThumbFrame, @function
JpegEncThumbFrame:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s5,52(sp)
	sw	s9,36(sp)
	sw	ra,76(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s7,44(sp)
	addi	s0,sp,80
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s5)
	li	a5,4096
	add	a5,a0,a5
	li	a4,2
	lw	s7,940(a5)
	lw	s3,844(a0)
	mv	s9,a0
	bleu	a3,a4,.L1559
.L1518:
	lw	a0,1056(s9)
	li	s2,4096
	add	s2,s9,s2
	call	InitExif
	sw	a0,-316(s2)
	beq	a0,zero,.L1520
	sw	s1,68(sp)
	sw	s8,40(sp)
	sw	s4,56(sp)
	lw	a4,888(s9)
	lw	a5,700(s2)
	li	a1,4096
	sh	a4,532(s2)
	lw	a4,884(s9)
	srai	a5,a5,3
	addi	a1,a1,-312
	sh	a4,530(s2)
	sw	a5,284(a0)
	lw	a2,544(s2)
	lw	a0,-316(s2)
	add	a1,s9,a1
	call	WriteExifInfo
	lw	a0,-316(s2)
	call	GetThumbNailOffset
	lw	a1,1056(s9)
	mv	s1,a0
	mv	a2,s1
	mv	a0,s7
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	s8,608(s2)
	lw	a5,0(s5)
	li	s2,2
	sub	a4,s8,s1
	sw	a4,-72(s0)
	bleu	a5,s2,.L1560
.L1522:
	li	a5,4096
	add	a5,s9,a5
	lw	a1,536(a5)
	li	a4,80
	addi	a3,a1,-20
	bleu	a3,a4,.L1524
	li	a1,60
	sw	a1,536(a5)
.L1524:
	mv	a0,s9
	call	jpeg_set_quant_tbl
	li	a5,4096
	add	a5,s9,a5
	lw	s2,592(a5)
	lw	a4,596(a5)
	bgtu	s2,a4,.L1561
	li	s2,4096
	add	s2,s9,s2
	lw	a5,544(s2)
	bne	a5,zero,.L1562
.L1531:
	lw	a5,496(s9)
	li	a4,1
	beq	a5,a4,.L1563
.L1537:
	lw	a5,908(s9)
	lw	a0,912(s9)
	lw	a5,24(a5)
	jalr	a5
	bne	a0,zero,.L1564
	lw	a5,28(s3)
	li	a3,0
	mv	a0,s7
	sw	a5,28(s3)
	lw	a5,144(s3)
	lw	a4,452(s9)
	lw	s3,448(s9)
	lw	a1,1056(s9)
	srli	a5,a5,3
	sub	s3,s3,a4
	add	s3,s3,a5
	mv	a2,s3
	add	a1,a1,s1
	call	__EncAdapterMemFlushCache
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L1565
.L1541:
	li	s2,4096
	add	s2,s9,s2
	lw	a5,544(s2)
	lw	a0,1056(s9)
	add	a2,s1,s3
	bne	a5,zero,.L1566
.L1542:
	li	s2,4096
	addi	s2,s2,-1
	li	a5,-4096
	add	s2,a2,s2
	and	s2,s2,a5
	sw	a2,1072(s9)
	mv	a5,s3
	bne	s2,a2,.L1567
.L1543:
	li	s4,4096
	lw	a4,0(s5)
	add	s4,s9,s4
	add	a0,a0,s1
	sw	a5,1332(s4)
	sw	a0,1328(s4)
	li	a5,2
	bleu	a4,a5,.L1568
.L1544:
	li	a5,4096
	add	s1,s9,a5
	lw	a0,-316(s1)
	addi	a1,s2,-2
	call	SetAPP1Size
	lw	a0,-316(s1)
	call	UnInitExif
	sw	zero,-316(s1)
.L1545:
	lw	s1,68(sp)
	lw	s4,56(sp)
	lw	s8,40(sp)
	li	a0,0
.L1517:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s5,52(sp)
	lw	s7,44(sp)
	lw	s9,36(sp)
	addi	sp,sp,80
	jr	ra
.L1561:
	sw	s6,48(sp)
	sw	s10,32(sp)
	sw	s11,28(sp)
	lw	s8,588(a5)
	addi	a1,a4,-1
	srli	a3,a4,1
	mul	a1,a1,s8
	addi	a3,a3,-1
	sub	s2,s2,a4
	lw	a5,1156(s9)
	lw	s4,1104(s9)
	li	s11,0
	mul	a4,a3,s8
	add	s10,s8,a1
	srli	a3,s10,1
	add	s6,a5,a3
	add	s10,s4,s10
	sw	s6,-80(s0)
	sw	s10,-76(s0)
	add	s4,s4,a1
	add	a5,a5,a4
	sw	a5,-68(s0)
	bgt	s2,zero,.L1526
	j	.L1530
.L1528:
	addi	s11,s11,1
	beq	s2,s11,.L1530
.L1526:
	lw	a4,904(s9)
	beq	a4,zero,.L1569
.L1527:
	lw	a4,60(a4)
	mv	a0,s10
	mv	a2,s8
	mv	a1,s4
	jalr	a4
	andi	a4,s11,1
	add	s10,s10,s8
	bne	a4,zero,.L1528
	lw	a4,904(s9)
	beq	a4,zero,.L1570
.L1529:
	lw	a4,60(a4)
	lw	a1,-68(s0)
	mv	a0,s6
	mv	a2,s8
	addi	s11,s11,1
	jalr	a4
	add	s6,s6,s8
	bne	s2,s11,.L1526
.L1530:
	mul	s2,s2,s8
	lw	a1,-76(s0)
	li	a3,4
	mv	a0,s7
	mv	a2,s2
	call	__EncAdapterMemFlushCache
	srli	a5,s2,31
	lw	a1,-80(s0)
	add	a2,a5,s2
	srai	a2,a2,1
	mv	a0,s7
	li	a3,4
	li	s2,4096
	call	__EncAdapterMemFlushCache
	add	s2,s9,s2
	lw	a5,544(s2)
	lw	s6,48(sp)
	lw	s10,32(sp)
	lw	s11,28(sp)
	beq	a5,zero,.L1531
.L1562:
	li	a5,65536
	sw	s6,48(sp)
	sw	a5,24(s3)
	mv	a0,s9
	sw	zero,-1832(s2)
	call	jpegSetEncppParamThumb.constprop.0.isra.0
	lw	a0,824(s9)
	li	a1,4096
	addi	a1,a1,-1868
	add	a1,s9,a1
	call	SetIspRegister
	lw	a5,-1640(s2)
	li	a2,1
	lw	a4,-160(s2)
	andi	a5,a5,-3
	lw	a3,-156(s2)
	beq	a5,a2,.L1532
	mv	a5,a4
	mv	a4,a3
	mv	a3,a5
.L1532:
	sw	a3,1008(s9)
	sw	a4,1012(s9)
	li	a5,15
	lw	a4,20(s3)
	sw	a5,20(s3)
	lw	a4,28(s3)
	slli	a5,s1,3
	li	s2,4096
	ori	a4,a4,7
	sw	a4,28(s3)
	sw	a5,136(s3)
	lw	a5,1064(s9)
	add	s2,s9,s2
	lw	s6,-72(s0)
	sw	a5,128(s3)
	lw	a2,608(s2)
	slli	a4,s6,3
	li	s4,-2147483648
	add	a5,a5,a2
	addi	a5,a5,-1
	sw	a5,132(s3)
	sw	a4,140(s3)
	mv	a3,s6
	mv	a2,s1
	li	a1,0
	mv	a0,s9
	sw	s4,4(s3)
	call	jpegEncHeader
	mv	a2,s6
	mv	a0,s9
	li	a1,0
	call	jpegFlushHeaderToVbv
	li	a5,-1
	beq	a0,a5,.L1571
	lhu	a5,1192(s9)
	li	a0,1073741824
	li	a3,4096
	srli	a4,a5,1
	addi	a4,a4,1024
	div	a4,a4,a5
	addi	a3,a3,-1880
	add	a3,s9,a3
	addi	a2,s3,228
	addi	a5,s9,1704
	sw	a4,-1880(s2)
	lhu	a1,1448(s9)
	andi	a4,a4,2047
	or	a4,a4,a0
	srli	a0,a1,1
	addi	a0,a0,1024
	div	a0,a0,a1
	andi	a1,a0,2047
	slli	a1,a1,16
	or	a4,a1,a4
	sw	a0,-1876(s2)
	sw	a0,-1872(s2)
	or	a4,a4,s4
	sw	a4,4(s3)
	sw	zero,224(s3)
.L1536:
	lw	a4,0(a5)
	addi	a5,a5,4
	sw	a4,0(a2)
	bne	a3,a5,.L1536
	li	a5,65536
	addi	a5,a5,8
	sw	a5,24(s3)
	lw	a5,496(s9)
	li	a4,1
	lw	s6,48(sp)
	bne	a5,a4,.L1537
.L1563:
	addi	a3,s9,1704
	li	a4,4096
	sw	a5,580(s9)
	sw	a3,512(s9)
	add	a5,s9,a4
	lw	a5,940(a5)
	lw	a4,848(s9)
	lw	a3,844(s9)
	lw	a2,840(s9)
	lw	a1,836(s9)
	addi	a0,s9,492
	call	vcuUtil_transformFrameRegInfoJpg
	j	.L1545
.L1567:
	add	a0,a0,a2
	li	a1,0
	sub	a2,s2,a2
	call	memset
	lw	a0,1056(s9)
	sw	s2,1072(s9)
	sub	a5,s2,s1
	j	.L1543
.L1569:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L1527
.L1566:
	add	a1,a0,a2
	li	a4,-1
	li	a5,-39
	sb	a4,0(a1)
	sb	a5,1(a1)
	li	a2,2
	mv	a0,s7
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a0,-316(s2)
	addi	s3,s3,2
	mv	a1,s3
	call	SetThumbNailSize
	lw	a0,1056(s9)
	add	a2,s1,s3
	j	.L1542
.L1570:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L1529
.L1571:
	lw	a4,0(s5)
	li	a5,3
	bleu	a4,a5,.L1572
.L1534:
	lw	s1,68(sp)
	lw	s4,56(sp)
	lw	s6,48(sp)
	lw	s8,40(sp)
	li	a0,2
	j	.L1517
.L1564:
	lw	a0,836(s9)
	lla	a1,.LC192
	call	EncAdapterPrintReg
	lw	a0,844(s9)
	lla	a1,.LC193
	call	EncAdapterPrintReg
	lw	a0,840(s9)
	lla	a1,.LC194
	call	EncAdapterPrintReg
	lw	a4,0(s5)
	li	a5,6
	bleu	a4,a5,.L1573
.L1539:
	li	a5,4096
	add	a5,s9,a5
	lw	a0,-316(a5)
	call	UnInitExif
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L1574
	lw	s1,68(sp)
	lw	s4,56(sp)
	lw	s8,40(sp)
.L1520:
	li	a0,-1
	j	.L1517
.L1572:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a5,620(s2)
	li	a4,1859
	lla	a3,.LANCHOR0+1096
	lla	a2,.LC3
	lla	a0,.LC200
	call	_printk
	j	.L1534
.L1574:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1913
	lla	a3,.LANCHOR0+1096
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lla	a0,.LC201
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	s1,68(sp)
	lw	s4,56(sp)
	lw	s8,40(sp)
	li	a0,-1
	j	.L1517
.L1573:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1910
	lla	a3,.LANCHOR0+1096
	lla	a2,.LC3
	lla	a0,.LC195
	call	_printk
	j	.L1539
.L1560:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,1771
	lla	a3,.LANCHOR0+1096
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a2,-72(s0)
	mv	a1,s1
	lla	a0,.LC199
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s2,.L1522
	lw	a1,8(s4)
	li	a4,1772
	lla	a3,.LANCHOR0+1096
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a5,1056(s9)
	lla	a0,.LC84
	lbu	a4,3(a5)
	lbu	a3,2(a5)
	lbu	a2,1(a5)
	lbu	a1,0(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1522
.L1565:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1927
	lla	a3,.LANCHOR0+1096
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a5,1056(s9)
	lla	a0,.LC84
	lbu	a4,3(a5)
	lbu	a3,2(a5)
	lbu	a2,1(a5)
	lbu	a1,0(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1541
.L1559:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1752
	lla	a3,.LANCHOR0+1096
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a1,1056(s9)
	lla	a0,.LC198
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1518
.L1568:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1952
	lla	a3,.LANCHOR0+1096
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	lw	a3,1332(s4)
	mv	a2,s3
	mv	a1,s1
	lla	a0,.LC202
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1544
	.size	JpegEncThumbFrame, .-JpegEncThumbFrame
	.section	.rodata.str1.4
	.align	2
.LC203:
	.string	"%s: %s <%s:%u>: \033[40;31mjpeg encoder status is error: %d\033[0m\n"
	.align	2
.LC204:
	.string	"%s: %s <%s:%u>: \033[40;31mJpegEncMainFrame() failed!\033[0m\n"
	.align	2
.LC205:
	.string	"enc_mode = %d, bEnableThumb = %d, bOnlyExif = %d"
	.align	2
.LC206:
	.string	"thumb enc part0, part_0_has_enc = %d"
	.align	2
.LC207:
	.string	"save bOnlineChannel=%d, change to offline for thumb RegConf generation"
	.align	2
.LC208:
	.string	"%s: %s <%s:%u>: \033[40;31mJpegEncThumbFrame() failed!\033[0m\n"
	.align	2
.LC209:
	.string	"restore bOnlineChannel to %d after thumb RegConf prepared"
	.text
	.align	1
	.globl	JpegEncEncode
	.type	JpegEncEncode, @function
JpegEncEncode:
	addi	sp,sp,-112
	sw	s3,92(sp)
	li	s3,8192
	sw	s1,100(sp)
	sw	ra,108(sp)
	sw	s0,104(sp)
	sw	s2,96(sp)
	addi	s0,sp,112
	sw	s4,88(sp)
	add	s3,a0,s3
	lw	a5,-860(s3)
	lw	a4,-864(s3)
	addi	s1,s0,-112
	lw	a3, 736(tp)
	sw	a3, -52(s0)
	li	a3, 0
	sw	zero,-112(s0)
	sw	a5,-844(s3)
	sw	a4,-848(s3)
	mv	s2,a0
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,12(s1)
	sw	zero,16(s1)
	sw	zero,20(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	sw	zero,32(s1)
	sw	zero,36(s1)
	sw	zero,40(s1)
	sw	zero,44(s1)
	sw	zero,48(s1)
	sw	zero,52(s1)
	sw	zero,56(s1)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	li	a5,4096
	sw	a0,-864(s3)
	sw	a1,-860(s3)
	add	a5,s2,a5
	lw	s4,1312(a5)
	sw	zero,-112(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,12(s1)
	sw	zero,16(s1)
	sw	zero,20(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	sw	zero,32(s1)
	sw	zero,36(s1)
	sw	zero,40(s1)
	sw	zero,44(s1)
	sw	zero,48(s1)
	sw	zero,52(s1)
	sw	zero,56(s1)
	bne	s4,zero,.L1688
	lw	a4,772(s2)
	beq	a4,zero,.L1586
	lw	a4,944(s2)
	beq	a4,zero,.L1582
.L1585:
	lw	a5,908(s2)
	lw	a0,912(s2)
	lw	a5,16(a5)
	jalr	a5
	lw	a5,908(s2)
	lw	a0,912(s2)
	lw	a5,72(a5)
	jalr	a5
	lw	a5,496(s2)
	bne	a5,zero,.L1689
.L1584:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,612(a5)
	li	a3,1
	beq	a4,a3,.L1690
.L1587:
	li	a5,8192
	add	a5,s2,a5
	lw	a5,-324(a5)
	beq	a5,zero,.L1591
	lw	a5,1056(s2)
	beq	a5,zero,.L1691
.L1591:
	li	a5,4096
	sw	s5,84(sp)
	sw	s6,80(sp)
	add	a5,s2,a5
	lw	a3,1320(a5)
	li	a4,1
	bne	a3,a4,.L1593
	lw	a4,544(a5)
	bne	a4,zero,.L1593
	lw	a5,600(a5)
	bne	a5,zero,.L1593
	lw	a5,1104(s2)
	beq	a5,zero,.L1594
	lw	a5,1156(s2)
	beq	a5,zero,.L1594
.L1593:
	li	s3,4096
	addi	s3,s3,1340
	add	s3,s2,s3
	mv	a0,s3
	call	mutex_lock
	addi	a1,s2,8
	mv	a0,s2
	call	JpegEncMainFrame
	mv	s5,a0
	mv	a0,s3
	call	mutex_unlock
	lbu	a5,-100(s0)
	lw	a4,-56(s0)
	lw	a3,568(s2)
	li	s6,4096
	lw	a0,552(s2)
	add	s6,s2,s6
	li	a1,1
	andi	a5,a5,-4
	lw	a2,1320(s6)
	slli	a3,a3,2
	ori	a5,a5,3
	add	a4,a4,a1
	sw	zero,-104(s0)
	sw	zero,-96(s0)
	sw	zero,-88(s0)
	sw	a0,-112(s0)
	sw	a3,-108(s0)
	sb	a5,-100(s0)
	sw	a1,-92(s0)
	sw	a4,-56(s0)
	bne	a2,zero,.L1692
	li	a5,-1
	beq	s5,a5,.L1606
.L1700:
	li	s6,2
	beq	s5,s6,.L1693
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s5)
	bleu	a5,s6,.L1694
	li	a5,4096
	add	a5,s2,a5
	lw	a5,612(a5)
	bne	a5,zero,.L1626
.L1613:
	li	a5,4096
	add	a5,s2,a5
	lw	a5,544(a5)
	bne	a5,zero,.L1695
.L1614:
	li	s3,4096
	add	s5,s2,s3
	lw	a5,600(s5)
	beq	a5,zero,.L1626
	lw	a0,1056(s2)
	lw	s6,940(s5)
	call	InitExif
	sw	a0,-316(s5)
	beq	a0,zero,.L1696
	lw	a5,700(s5)
	li	a1,4096
	addi	a1,a1,-312
	srai	a5,a5,3
	sw	a5,284(a0)
	lw	a2,544(s5)
	lw	a0,-316(s5)
	add	a1,s2,a1
	addi	s3,s3,-1
	call	WriteExifInfo
	lw	a0,-316(s5)
	call	GetThumbNailOffset
	lw	a1,1056(s2)
	mv	s5,a0
	mv	a2,s5
	mv	a0,s6
	li	a3,4
	call	__EncAdapterMemFlushCache
	add	s3,s5,s3
	li	a5,-4096
	sw	s5,1072(s2)
	and	s3,s3,a5
	bne	s5,s3,.L1697
.L1631:
	li	s5,4096
	add	s5,s2,s5
	lw	a0,-316(s5)
	addi	a1,s3,-2
	call	SetAPP1Size
	lw	a0,-316(s5)
	call	UnInitExif
	sw	zero,-316(s5)
.L1626:
	lw	a0,516(s2)
	sw	zero,772(s2)
	mv	a1,s1
	call	vcsUpdateRegConf
	li	a5,4096
	add	a5,s2,a5
	lbu	a5,744(a5)
	bne	a5,zero,.L1698
	lw	s5,84(sp)
	lw	s6,80(sp)
.L1604:
	lw	a5,908(s2)
	lw	a0,912(s2)
	li	s1,8192
	lw	a5,76(a5)
	add	s1,s2,s1
	jalr	a5
	lw	a4,-856(s1)
	lw	a5,-852(s1)
	sw	a4,-840(s1)
	sw	a5,-836(s1)
	call	ktime_get
	li	a3,0
	li	a2,1000
	call	__divdi3
	lw	a3,-864(s1)
	lw	a5,-860(s1)
	sw	a0,-856(s1)
	sub	a3,a0,a3
	sgtu	a4,a3,a0
	sub	a5,a1,a5
	sub	a5,a5,a4
	li	a4,4096
	sw	a5,-828(s1)
	sw	a1,-852(s1)
	sw	a3,-832(s1)
	add	a5,s2,a4
	lw	a4,624(a5)
	addi	a4,a4,1
	sw	a4,624(a5)
.L1575:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1699
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	mv	a0,s4
	lw	s4,88(sp)
	addi	sp,sp,112
	jr	ra
.L1582:
	lw	a5,612(a5)
	bne	a5,zero,.L1585
	lw	a0,0(s2)
	call	VencFbmGetValidBufferNum
	bgt	a0,zero,.L1585
.L1586:
	li	s4,10
	j	.L1575
.L1690:
	lw	a5,632(a5)
	bne	a5,a4,.L1587
	mv	a0,s2
	call	jpegUpdateRC
	j	.L1587
.L1692:
	mv	a0,s2
	call	saveThumbPicData.isra.0
	li	a5,-1
	bne	s5,a5,.L1700
.L1606:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1701
	lw	s5,84(sp)
	lw	s6,80(sp)
.L1592:
	li	s4,-1
	j	.L1604
.L1689:
	addi	a0,s2,492
	call	vcuUtil_InitFrameRegBuf
	j	.L1584
.L1693:
	mv	s4,s5
	lw	s6,80(sp)
	lw	s5,84(sp)
	j	.L1604
.L1695:
	li	a5,8192
	add	a5,s2,a5
	lw	a4,-292(a5)
	bne	a4,zero,.L1702
.L1615:
	sw	s7,76(sp)
	sw	s8,72(sp)
	lw	s6,944(s2)
	lw	s8,896(s2)
	beq	s6,zero,.L1616
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L1703
.L1617:
	lw	a5,824(s2)
	sw	zero,944(s2)
	sw	zero,568(a5)
.L1616:
	lw	a5,496(s2)
	bne	a5,zero,.L1704
.L1618:
	li	a5,8192
	add	a5,s2,a5
	lw	a5,-292(a5)
	beq	a5,zero,.L1705
.L1619:
	li	a5,4096
	add	a5,s2,a5
	lw	a3,-1868(a5)
	lw	a2,-1548(a5)
	addi	a4,a5,-1828
	sw	a3,-1092(a5)
	sw	a2,-772(a5)
	addi	a3,a5,-1052
	addi	a5,a5,-1668
.L1620:
	lw	a6,0(a4)
	lw	a0,4(a4)
	lw	a1,8(a4)
	lw	a2,12(a4)
	sw	a6,0(a3)
	sw	a0,4(a3)
	sw	a1,8(a3)
	sw	a2,12(a3)
	addi	a4,a4,16
	addi	a3,a3,16
	bne	a4,a5,.L1620
	li	s7,4096
	add	s7,s2,s7
	mv	a0,s3
	sw	zero,-1548(s7)
	call	mutex_lock
	mv	a0,s2
	call	JpegEncThumbFrame
	mv	s4,a0
	mv	a0,s3
	call	mutex_unlock
	li	a5,-1
	beq	s4,a5,.L1706
	sw	s8,896(s2)
	lw	a1,-772(s7)
	lbu	a5,-72(s0)
	lw	a3,572(s2)
	lw	a4,-56(s0)
	li	a2,8192
	lw	a0,556(s2)
	add	a2,s2,a2
	sw	a1,-1548(s7)
	andi	a5,a5,-4
	lw	a2,-292(a2)
	slli	a3,a3,2
	ori	a5,a5,3
	addi	a4,a4,1
	li	a1,1
	sw	zero,-76(s0)
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	a3,-80(s0)
	sw	a0,-84(s0)
	sb	a5,-72(s0)
	sw	a4,-56(s0)
	sw	a1,-88(s0)
	bne	a2,zero,.L1623
	lw	a5,-1092(s7)
	sw	a5,-1868(s7)
.L1623:
	li	a5,4096
	add	a5,s2,a5
	addi	a4,a5,-1052
	addi	a3,a5,-1828
	addi	a5,a5,-892
.L1624:
	lw	a6,0(a4)
	lw	a0,4(a4)
	lw	a1,8(a4)
	lw	a2,12(a4)
	sw	a6,0(a3)
	sw	a0,4(a3)
	sw	a1,8(a3)
	sw	a2,12(a3)
	addi	a4,a4,16
	addi	a3,a3,16
	bne	a4,a5,.L1624
	bne	s6,zero,.L1707
.L1685:
	lw	s7,76(sp)
	lw	s8,72(sp)
	j	.L1626
.L1691:
	mv	a0,s2
	call	jpegPrepareThumbInfo
	li	a5,-1
	bne	a0,a5,.L1591
	j	.L1592
.L1698:
	mv	a0,s2
	call	jpegUpdateProcInfo
	lw	s5,84(sp)
	lw	s6,80(sp)
	j	.L1604
.L1702:
	lw	a4,892(a5)
	bne	a4,zero,.L1614
	lw	a5,-320(a5)
	bne	a5,zero,.L1614
	j	.L1615
.L1705:
	sw	zero,896(s2)
	j	.L1619
.L1697:
	lw	a0,1056(s2)
	sub	a2,s3,s5
	li	a1,0
	add	a0,a0,s5
	call	memset
	sw	s3,1072(s2)
	j	.L1631
.L1594:
	sw	s7,76(sp)
	sw	s8,72(sp)
	lw	a2,884(s2)
	li	a4,4096
	add	a4,s2,a4
	addi	a2,a2,15
	andi	a2,a2,-16
	sw	a2,588(a4)
	lw	a5,888(s2)
	li	a3,2
	addi	a5,a5,15
	andi	a5,a5,-16
	mul	a2,a2,a5
	sw	a5,592(a4)
	lw	a4,900(s2)
	sw	a2,1076(s2)
	mv	a5,a2
	bne	a4,a3,.L1595
	slli	a5,a2,1
.L1595:
	li	s7,8192
	sw	a5,1080(s2)
	add	s7,s2,s7
	lw	a4,1092(s2)
	lw	a5,-1000(s7)
	li	s3,4096
	addi	s3,s3,940
	sub	a5,a5,a4
	add	s3,s2,s3
	addi	s6,s2,1084
	sw	a5,-1000(s7)
	mv	a1,s3
	mv	a0,s6
	lla	a7,.LC118
	li	a6,0
	li	a5,0
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	mv	s5,a0
	beq	a0,zero,.L1596
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1597
.L1687:
	addi	s8,s2,1136
.L1598:
	lw	a5,1104(s2)
	beq	a5,zero,.L1602
	li	a5,8192
	add	a5,s2,a5
	lw	a4,-1000(a5)
	lw	a3,1092(s2)
	sub	a4,a4,a3
	sw	a4,-1000(a5)
.L1602:
	mv	a0,s6
	mv	a1,s3
	call	PfreeOneIonBuf
	lw	a5,1156(s2)
	beq	a5,zero,.L1603
	li	a5,8192
	add	a5,s2,a5
	lw	a4,-1000(a5)
	lw	a3,1144(s2)
	sub	a4,a4,a3
	sw	a4,-1000(a5)
.L1603:
	mv	a1,s3
	mv	a0,s8
	call	PfreeOneIonBuf
	li	a5,4096
	add	a5,s2,a5
	li	a4,-1
	sw	a4,1312(a5)
	bge	s5,zero,.L1708
	mv	s4,s5
	lw	s6,80(sp)
	lw	s5,84(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	j	.L1604
.L1704:
	addi	a0,s2,492
	call	vcuUtil_InitFrameRegBuf
	j	.L1618
.L1706:
	lw	a4,0(s5)
	li	a5,6
	bleu	a4,a5,.L1709
.L1622:
	beq	s6,zero,.L1684
	lw	a5,824(s2)
	sw	s6,944(s2)
	li	s4,-1
	sw	s6,568(a5)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	j	.L1604
.L1707:
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L1710
.L1627:
	lw	a5,824(s2)
	sw	s6,944(s2)
	sw	s6,568(a5)
	lw	s7,76(sp)
	lw	s8,72(sp)
	j	.L1626
.L1596:
	lw	a3,1144(s2)
	lw	a5,-1000(s7)
	lw	a4,1092(s2)
	addi	s8,s2,1136
	sub	a5,a5,a3
	add	a5,a5,a4
	sw	a5,-1000(s7)
	lw	a2,1080(s2)
	mv	a0,s8
	lla	a7,.LC120
	li	a6,0
	li	a5,0
	li	a4,0
	li	a3,0
	mv	a1,s3
	call	PallocOneIonBuf
	mv	s5,a0
	bne	a0,zero,.L1711
	lw	a5,-1000(s7)
	lw	a4,1144(s2)
	add	a5,a5,a4
	sw	a5,-1000(s7)
	lw	s7,76(sp)
	lw	s8,72(sp)
	j	.L1593
.L1684:
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	li	s4,-1
	j	.L1604
.L1688:
	lw	a5,1316(a5)
	beq	a5,zero,.L1577
	li	a4,-286330880
	addi	a4,a4,-273
	mul	a4,a5,a4
	li	a3,143167488
	addi	a3,a3,-1912
	add	a4,a4,a3
	srli	a2,a4,1
	slli	a4,a4,31
	or	a4,a2,a4
	bgtu	a4,a3,.L1578
.L1577:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L1712
.L1578:
	li	a4,4096
	addi	a5,a5,1
	add	a4,s2,a4
	sw	a5,1316(a4)
	li	s4,-1
	j	.L1575
.L1708:
	lw	s7,76(sp)
	lw	s8,72(sp)
	j	.L1593
.L1711:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L1598
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1577
	lla	a3,.LANCHOR0+1132
	lla	a2,.LC3
	lla	a0,.LC121
	call	_printk
	j	.L1598
.L1696:
	lw	s5,84(sp)
	lw	s6,80(sp)
	li	s4,-1
	j	.L1575
.L1699:
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	call	__stack_chk_fail
.L1701:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-826
	lla	a3,.LANCHOR0+1116
	lla	a2,.LC3
	lla	a0,.LC204
	call	_printk
	lw	s5,84(sp)
	lw	s6,80(sp)
	li	s4,-1
	j	.L1604
.L1709:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-789
	lla	a3,.LANCHOR0+1116
	lla	a2,.LC3
	lla	a0,.LC208
	call	_printk
	j	.L1622
.L1712:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,s4
	addi	a4,a4,-900
	lla	a3,.LANCHOR0+1116
	lla	a2,.LC3
	lla	a0,.LC203
	li	s1,4096
	call	_printk
	add	s1,s2,s1
	lw	a5,1316(s1)
	j	.L1578
.L1694:
	sw	s7,76(sp)
	sw	s8,72(sp)
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,8(s8)
	li	a4,4096
	addi	a4,a4,-821
	lla	a3,.LANCHOR0+1116
	lla	a2,.LC3
	lla	a0,.LC4
	li	s7,4096
	call	_printk
	add	s7,s2,s7
	lw	a3,600(s7)
	lw	a2,544(s7)
	lw	a1,612(s7)
	lla	a0,.LC205
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	a5,612(s7)
	bne	a5,zero,.L1685
	lw	a5,0(s5)
	bleu	a5,s6,.L1713
	lw	s7,76(sp)
	lw	s8,72(sp)
	j	.L1613
.L1597:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1586
	lla	a3,.LANCHOR0+1132
	lla	a2,.LC3
	lla	a0,.LC119
	call	_printk
	j	.L1687
.L1703:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-808
	lla	a3,.LANCHOR0+1116
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	mv	a1,s6
	lla	a0,.LC207
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1617
.L1710:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-761
	lla	a3,.LANCHOR0+1116
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	mv	a1,s6
	lla	a0,.LC209
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L1627
.L1713:
	lw	a1,8(s8)
	li	a4,4096
	addi	a4,a4,-816
	lla	a3,.LANCHOR0+1116
	lla	a2,.LC3
	lla	a0,.LC4
	call	_printk
	li	a5,8192
	add	a5,s2,a5
	lw	a1,-320(a5)
	lla	a0,.LC206
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	lw	s7,76(sp)
	lw	s8,72(sp)
	j	.L1613
	.size	JpegEncEncode, .-JpegEncEncode
	.globl	video_encoder_jpeg
	.section	.rodata.str1.4
	.align	2
.LC210:
	.string	"video encoder jpeg"
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC9:
	.word	0
	.word	1083179008
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC61:
	.word	1120403456
	.section	.srodata.cst8
	.align	3
.LC110:
	.word	-1717986918
	.word	1068079513
	.section	.srodata.cst4
	.align	2
.LC127:
	.word	1082130432
	.align	2
.LC128:
	.word	1073741824
	.align	2
.LC129:
	.word	1065353216
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	colour_space.14, @object
	.size	colour_space.14, 176
colour_space.14:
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
	.type	output_format.15, @object
	.size	output_format.15, 64
output_format.15:
	.string	"SameAsInput"
	.zero	4
	.string	"YUV420"
	.zero	9
	.string	"YUV444"
	.zero	9
	.string	"YUV422"
	.zero	9
	.type	input_format.16, @object
	.size	input_format.16, 368
input_format.16:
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
	.type	video_encoder_jpeg, @object
	.size	video_encoder_jpeg, 80
video_encoder_jpeg:
	.word	.LC210
	.word	JpegEncOpen
	.word	JpegInit
	.word	JpegUnInit
	.word	JpegEncClose
	.word	JpegEncEncode
	.word	JpegGetParameter
	.word	JpegSetParameter
	.word	JpegValidBitStreamFrameNum
	.word	JpegGetOneBitstream
	.word	JpegFreeOneBitstream
	.word	JpegResetBitStreamFrame
	.word	JpegGetBitStreamUnReturnNumVer
	.word	JpegGetBitStreamUnReadNumVer
	.word	JpegSetCallback
	.word	JpegGetVcs
	.word	JpegSetFbm
	.word	JpegRequestHwStaticBuf
	.word	JpegReturnHwStaticBuf
	.word	jpeg_get_jpg_compute_ready
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.25, @object
	.size	__FUNCTION__.25, 13
__FUNCTION__.25:
	.string	"jpegInitSize"
	.zero	3
	.type	__FUNCTION__.30, @object
	.size	__FUNCTION__.30, 21
__FUNCTION__.30:
	.string	"jpegFlushHeaderToVbv"
	.zero	3
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 37
__FUNCTION__.10:
	.string	"jpegCallback_checkBitstreamBufIsFull"
	.zero	3
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 15
__FUNCTION__.0:
	.string	"cal_dri_config"
	.zero	1
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 13
__FUNCTION__.9:
	.string	"JpegEncClose"
	.zero	3
	.type	__FUNCTION__.27, @object
	.size	__FUNCTION__.27, 12
__FUNCTION__.27:
	.string	"JpegEncOpen"
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 24
__FUNCTION__.21:
	.string	"jpegUpdateBitstreamData"
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 42
__FUNCTION__.12:
	.string	"jpegCallback_updateEncodeParamImmediately"
	.zero	2
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 26
__FUNCTION__.11:
	.string	"jpegUpdateInputBufferInfo"
	.zero	2
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 20
__FUNCTION__.4:
	.string	"JpegGetOneBitstream"
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 21
__FUNCTION__.3:
	.string	"JpegFreeOneBitstream"
	.zero	3
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 17
__FUNCTION__.2:
	.string	"JpegGetParameter"
	.zero	3
	.type	__FUNCTION__.33, @object
	.size	__FUNCTION__.33, 18
__FUNCTION__.33:
	.string	"jpegSetEncppParam"
	.zero	2
	.type	__FUNCTION__.28, @object
	.size	__FUNCTION__.28, 23
__FUNCTION__.28:
	.string	"jpegSetEncppParamThumb"
	.zero	1
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 18
__FUNCTION__.19:
	.string	"copyExifDataToVbv"
	.zero	2
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 17
__FUNCTION__.5:
	.string	"saveThumbPicData"
	.zero	3
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 12
__FUNCTION__.24:
	.string	"jpegInitVcs"
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 23
__FUNCTION__.13:
	.string	"jpegUpdateProcInfoBase"
	.zero	1
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 19
__FUNCTION__.17:
	.string	"jpegUpdateProcInfo"
	.zero	1
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 24
__FUNCTION__.22:
	.string	"jpegCallback_encodeDone"
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 35
__FUNCTION__.20:
	.string	"jpegUpdateBitstreamData_thumbFrame"
	.zero	1
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 12
__FUNCTION__.18:
	.string	"jpegCalTime"
	.type	__FUNCTION__.31, @object
	.size	__FUNCTION__.31, 15
__FUNCTION__.31:
	.string	"jpegInsertData"
	.zero	1
	.type	__FUNCTION__.32, @object
	.size	__FUNCTION__.32, 14
__FUNCTION__.32:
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
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 18
__FUNCTION__.23:
	.string	"JpegResetupBsAddr"
	.zero	2
	.type	__FUNCTION__.26, @object
	.size	__FUNCTION__.26, 9
__FUNCTION__.26:
	.string	"JpegInit"
	.zero	3
	.type	__FUNCTION__.36, @object
	.size	__FUNCTION__.36, 13
__FUNCTION__.36:
	.string	"jpegUpdateRC"
	.zero	3
	.type	__FUNCTION__.35, @object
	.size	__FUNCTION__.35, 24
__FUNCTION__.35:
	.string	"JpegEncAllocThumbBuffer"
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 21
__FUNCTION__.7:
	.string	"jpegPrepareThumbInfo"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 17
__FUNCTION__.1:
	.string	"JpegSetParameter"
	.zero	3
	.type	__FUNCTION__.34, @object
	.size	__FUNCTION__.34, 17
__FUNCTION__.34:
	.string	"JpegEncMainFrame"
	.zero	3
	.type	__FUNCTION__.29, @object
	.size	__FUNCTION__.29, 18
__FUNCTION__.29:
	.string	"JpegEncThumbFrame"
	.zero	2
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 14
__FUNCTION__.8:
	.string	"JpegEncEncode"
	.zero	2
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 23
__FUNCTION__.6:
	.string	"prepareSaveThumbWbData"
	.globl	__gtsf2
	.globl	__truncdfsf2
	.globl	__floatunsidf
	.globl	__fixsfsi
	.globl	__mulsf3
	.globl	__divdi3
	.globl	__fixdfsi
	.globl	__muldf3
	.globl	__divdf3
	.globl	__floatsidf
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
