	.option nopic
	.text
	.align	1
	.type	h264UpdateSeiInfo, @function
h264UpdateSeiInfo:
	addi	sp,sp,-48
	li	a5,4096
	sw	s0,40(sp)
	sw	s4,24(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	add	a5,a0,a5
	addi	s0,sp,48
	lw	s3,-1660(a5)
	lw	a2,-1656(a5)
	lw	a3,-1748(a5)
	li	a4,28672
	add	a4,a0,a4
	mul	s3,s3,a2
	lw	s1,-1832(a4)
	lw	s2,20(a0)
	mv	s4,a0
	beq	a3,zero,.L2
	lw	a3,-1744(a5)
.L2:
	li	a5,4096
	sw	a3,128(s1)
	add	a5,s4,a5
	lw	a4,-1796(a5)
	li	a3,19
	sw	a4,132(s1)
	beq	a4,a3,.L24
.L3:
	li	a5,16384
	sw	zero,136(s1)
	add	a5,s2,a5
	lw	a5,2044(a5)
	beq	a5,zero,.L6
	lw	a5,1540(a5)
	sw	a5,136(s1)
.L6:
	li	a5,4096
	sw	zero,140(s1)
	add	a5,s4,a5
	lw	a4,-1728(a5)
	li	a5,20480
	add	a5,s4,a5
	sw	a4,144(s1)
	lw	a4,756(a5)
	li	a5,24576
	add	a5,s4,a5
	sw	a4,148(s1)
	lw	a4,1732(s4)
	sw	a4,152(s1)
	lw	a5,1824(a5)
	beq	a5,zero,.L7
	li	a5,1
	beq	a4,a5,.L25
.L7:
	li	a5,12288
	add	a5,s4,a5
	lw	a5,-1600(a5)
	li	a4,274878464
	addi	a4,a4,-557
	sw	a5,156(s1)
	lw	a5,1796(s4)
	lw	a1,.LC4
	sw	a5,160(s1)
	lw	a5,1804(s4)
	sw	a5,164(s1)
	lw	a5,1400(s4)
	sw	a5,168(s1)
	lw	a5,1404(s4)
	sw	a5,172(s1)
	lw	a5,1408(s4)
	sw	a5,176(s1)
	lw	a5,1412(s4)
	sw	a5,180(s1)
	lw	a5,1416(s4)
	sw	a5,188(s1)
	lw	a5,1588(s4)
	sw	a5,192(s1)
	lw	a5,1592(s4)
	mulhu	a5,a5,a4
	srli	a5,a5,9
	sw	a5,196(s1)
	lw	a5,1596(s4)
	mulhu	a5,a5,a4
	srli	a5,a5,9
	sw	a5,200(s1)
	lw	a5,1608(s4)
	sw	a5,204(s1)
	lw	a0,1612(s4)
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
	add	a5,s2,a5
	sw	a0,208(s1)
	sw	zero,280(s1)
	sw	zero,284(s1)
	sw	zero,288(s1)
	sw	zero,292(s1)
	lbu	a4,1854(a5)
	mv	a0,s3
	addi	s3,s1,84
	sw	a4,296(s1)
	lbu	a4,1855(a5)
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
	sw	a5,384(s1)
	lbu	a5,48(s2)
	sw	a5,36(s1)
	lbu	a5,49(s2)
	sw	a5,40(s1)
	lbu	a5,50(s2)
	sw	a5,44(s1)
	lbu	a5,51(s2)
	sw	a5,48(s1)
	lbu	a5,52(s2)
	sw	a5,52(s1)
	lbu	a5,53(s2)
	sw	a5,56(s1)
	lbu	a5,54(s2)
	sw	a5,60(s1)
	lbu	a5,55(s2)
	sw	a5,64(s1)
	lbu	a5,56(s2)
	sw	a5,68(s1)
	lbu	a5,57(s2)
	sw	a5,72(s1)
	lbu	a5,58(s2)
	sw	a5,76(s1)
	lbu	a5,59(s2)
	li	s2,4096
	mv	s5,s2
	sw	a5,80(s1)
	call	__floatunsisf
	lw	s6,.LC4
	addi	s2,s2,1012
	addi	s5,s5,1056
	mv	s7,a0
	add	s2,s4,s2
	add	s5,s4,s5
.L8:
	lw	a0,0(s2)
	addi	s2,s2,4
	addi	s3,s3,4
	call	__floatsisf
	mv	a1,s6
	call	__mulsf3
	mv	a1,s7
	call	__divsf3
	call	__fixsfsi
	sw	a0,-4(s3)
	bne	s2,s5,.L8
	li	a5,12288
	add	a5,s4,a5
	lw	a4,-1540(a5)
	li	a3,16384
	add	s4,s4,a3
	sw	a4,4(s1)
	lw	a4,-1536(a5)
	sw	a4,8(s1)
	lw	a4,-1548(a5)
	sw	a4,12(s1)
	lw	a4,196(s4)
	sw	a4,16(s1)
	lw	a4,200(s4)
	sw	a4,20(s1)
	lw	a4,-1580(a5)
	sw	a4,24(s1)
	lw	a4,-1576(a5)
	sw	a4,28(s1)
	lw	a5,-1568(a5)
	sw	a5,32(s1)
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
.L24:
	lbu	a4,-1773(a5)
	bne	a4,zero,.L26
	lbu	a4,-1774(a5)
	beq	a4,zero,.L5
	li	a5,21
	sw	a5,132(s1)
	j	.L3
.L26:
	li	a5,22
	sw	a5,132(s1)
	j	.L3
.L25:
	li	a5,5
	sw	a5,152(s1)
	j	.L7
.L5:
	lbu	a5,-1775(a5)
	beq	a5,zero,.L3
	li	a5,20
	sw	a5,132(s1)
	j	.L3
	.size	h264UpdateSeiInfo, .-h264UpdateSeiInfo
	.align	1
	.type	h264ClipMbDeltaQpParam, @function
h264ClipMbDeltaQpParam:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lbu	a5,18(a0)
	li	a3,31
	mv	a4,a3
	bgtu	a5,a3,.L28
	mv	a4,a5
.L28:
	lbu	a5,19(a0)
	sb	a4,18(a0)
	li	a3,31
	mv	a4,a5
	bleu	a5,a3,.L29
	mv	a4,a3
.L29:
	lbu	a5,20(a0)
	sb	a4,19(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L30
	mv	a4,a3
.L30:
	lbu	a5,21(a0)
	sb	a4,20(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L31
	mv	a4,a3
.L31:
	lbu	a5,22(a0)
	sb	a4,21(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L32
	mv	a4,a3
.L32:
	lbu	a5,23(a0)
	sb	a4,22(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L33
	mv	a4,a3
.L33:
	lbu	a5,24(a0)
	sb	a4,23(a0)
	li	a3,7
	mv	a4,a5
	bleu	a5,a3,.L34
	mv	a4,a3
.L34:
	lbu	a5,25(a0)
	sb	a4,24(a0)
	li	a3,7
	mv	a4,a5
	bleu	a5,a3,.L35
	mv	a4,a3
.L35:
	lbu	a5,27(a0)
	sb	a4,25(a0)
	sb	zero,26(a0)
	li	a3,7
	mv	a4,a5
	bleu	a5,a3,.L36
	mv	a4,a3
.L36:
	lbu	a5,28(a0)
	sb	a4,27(a0)
	li	a3,7
	mv	a4,a5
	bleu	a5,a3,.L37
	mv	a4,a3
.L37:
	lbu	a5,29(a0)
	sb	a4,28(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L38
	mv	a4,a3
.L38:
	lbu	a5,30(a0)
	sb	a4,29(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L39
	mv	a4,a3
.L39:
	lbu	a5,31(a0)
	sb	a4,30(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L40
	mv	a4,a3
.L40:
	lbu	a5,32(a0)
	sb	a4,31(a0)
	li	a3,15
	mv	a4,a5
	bleu	a5,a3,.L41
	mv	a4,a3
.L41:
	lbu	a5,33(a0)
	sb	a4,32(a0)
	li	a3,31
	mv	a4,a5
	bleu	a5,a3,.L42
	mv	a4,a3
.L42:
	lbu	a5,34(a0)
	sb	a4,33(a0)
	li	a3,31
	mv	a4,a5
	bleu	a5,a3,.L43
	mv	a4,a3
.L43:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sb	a4,34(a0)
	addi	sp,sp,16
	jr	ra
	.size	h264ClipMbDeltaQpParam, .-h264ClipMbDeltaQpParam
	.align	1
	.type	H264RotSwapDims, @function
H264RotSwapDims:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a0,a0,a5
	lw	a5,-1576(a0)
	li	a4,1
	andi	a5,a5,-3
	beq	a5,a4,.L49
.L46:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L49:
	lw	a3,-1808(a0)
	lw	a5,-1816(a0)
	lw	a2,-1804(a0)
	lw	a4,-1812(a0)
	addi	a6,a3,15
	addi	a5,a5,15
	addi	a1,a2,15
	addi	a4,a4,15
	xor	a4,a4,a1
	xor	a5,a5,a6
	or	a5,a5,a4
	li	a4,15
	bgtu	a5,a4,.L46
	sw	a2,-1808(a0)
	sw	a3,-1804(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H264RotSwapDims, .-H264RotSwapDims
	.align	1
	.globl	H264SetCallback
	.type	H264SetCallback, @function
H264SetCallback:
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
	.size	H264SetCallback, .-H264SetCallback
	.align	1
	.globl	H264GetVcs
	.type	H264GetVcs, @function
H264GetVcs:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,24(a0)
	lw	a0,20(a0)
	lw	a5,36(a5)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H264GetVcs, .-H264GetVcs
	.align	1
	.globl	H264SetFbm
	.type	H264SetFbm, @function
H264SetFbm:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a1,zero,.L56
	li	a5,16384
	add	a0,a0,a5
	sw	a1,188(a0)
	li	a0,0
.L54:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L56:
	li	a0,-1
	j	.L54
	.size	H264SetFbm, .-H264SetFbm
	.align	1
	.globl	H264RequestHwStaticBuf
	.type	H264RequestHwStaticBuf, @function
H264RequestHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,24(a0)
	lw	a0,20(a0)
	lw	a5,28(a5)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H264RequestHwStaticBuf, .-H264RequestHwStaticBuf
	.align	1
	.globl	H264ReturnHwStaticBuf
	.type	H264ReturnHwStaticBuf, @function
H264ReturnHwStaticBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,24(a0)
	lw	a0,20(a0)
	lw	a5,32(a5)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H264ReturnHwStaticBuf, .-H264ReturnHwStaticBuf
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC5:
	.string	"cdc"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC7:
	.string	"PqpMax: %d, PqpMin: %d\n"
	.align	2
.LC8:
	.string	"\n"
	.align	2
.LC9:
	.string	"maxKeyItl: %d, bitRate: %d, frameRate: %d\n"
	.align	2
.LC10:
	.string	"dstWidthMB: %d, eProductMode: %d, envlv: %d\n"
	.align	2
.LC11:
	.string	"CodecType:%d\n"
	.text
	.align	1
	.type	VbrCtxParamInit, @function
VbrCtxParamInit:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	li	a5,20480
	lw	a4,1408(a0)
	add	a5,a0,a5
	li	a3,4096
	add	a2,a5,a3
	sw	a4,-580(a2)
	lw	a1,1400(a0)
	add	a3,a0,a3
	li	a4,12288
	sw	a1,-588(a2)
	lw	a1,1412(a0)
	add	a4,a0,a4
	sw	a1,-576(a2)
	lw	a1,1404(a0)
	sw	a1,-584(a2)
	lw	a1,-1600(a3)
	sw	a1,796(a5)
	lw	a1,-1588(a4)
	sw	a1,800(a5)
	lw	a1,-1584(a4)
	sw	a1,804(a5)
	lw	a5,-1600(a4)
	sw	a5,-620(a2)
	lw	a5,-1596(a4)
	addi	a5,a5,15
	srli	a5,a5,4
	sw	a5,-1660(a3)
	lw	a4,-1592(a4)
	addi	a4,a4,15
	srli	a4,a4,4
	sw	a4,-1656(a3)
	bne	a5,zero,.L63
	li	a5,120
.L63:
	li	s2,20480
	add	s2,a0,s2
	li	a3,12288
	sw	a5,768(s2)
	sw	a4,772(s2)
	add	s1,a0,a3
	lw	a4,-1548(s1)
	li	s3,4096
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	add	s3,s2,s3
	lw	a5,0(s5)
	sw	a4,-196(s3)
	sw	zero,828(s2)
	li	s4,2
	bleu	a5,s4,.L72
.L62:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L72:
	sw	s6,0(sp)
	lla	s6,CDC_LOG_LEVEL_NAME
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,-1351
	lla	a3,.LANCHOR0
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,-576(s3)
	lw	a1,-580(s3)
	lla	a0,.LC7
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s5)
	bleu	a5,s4,.L73
.L71:
	lw	s6,0(sp)
	j	.L62
.L73:
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,-1350
	lla	a3,.LANCHOR0
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a3,804(s2)
	lw	a2,800(s2)
	lw	a1,796(s2)
	lla	a0,.LC9
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s4,.L71
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,-1349
	lla	a3,.LANCHOR0
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a3,-196(s3)
	lw	a2,-1600(s1)
	lw	a1,768(s2)
	lla	a0,.LC10
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s4,.L71
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,-1348
	lla	a3,.LANCHOR0
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,828(s2)
	lla	a0,.LC11
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s6,0(sp)
	j	.L62
	.size	VbrCtxParamInit, .-VbrCtxParamInit
	.align	1
	.type	h264InitDefault3dParam, @function
h264InitDefault3dParam:
	li	a5,-1171353600
	addi	a5,a5,-1117
	mulhu	t1,a1,a5
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	t3,4096
	li	a7,268500992
	add	a4,a0,t3
	addi	a3,t3,-16
	mulhu	a6,a2,a5
	srli	t1,t1,3
	addi	a7,a7,1
	addi	t1,t1,15
	sw	a7,1856(a4)
	and	t4,t1,a3
	li	t6,1
	li	t5,64
	add	a5,a0,t3
	sb	t5,1868(a4)
	srli	a6,a6,3
	addi	a6,a6,15
	and	a7,a6,a3
	div	a2,a2,a7
	sh	zero,1860(a4)
	sw	zero,1864(a4)
	sb	t6,1852(a4)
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
	sb	zero,1890(a5)
	li	t5,16842752
	sb	zero,1891(a5)
	li	a7,256
	sb	zero,1892(a5)
	sb	zero,1893(a5)
	sb	zero,1894(a5)
	sb	zero,1895(a5)
	div	a1,a1,t4
	add	a3,a2,t6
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
	sb	zero,1921(a5)
	srli	t1,t1,4
	sb	zero,1922(a5)
	add	t4,a1,t6
	mul	a3,t4,a3
	srli	a6,a6,4
	sb	t1,1952(a4)
	sb	a6,1951(a4)
	sw	a1,1932(a4)
	sw	a2,1936(a4)
	add	a0,a0,t3
	li	a5,2
	sw	a3,1940(a4)
	sb	a5,1953(a0)
	sb	a5,1954(a0)
	sw	a7,1956(a4)
	sw	a7,1960(a4)
	sw	a7,1964(a4)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	h264InitDefault3dParam, .-h264InitDefault3dParam
	.section	.rodata.str1.4
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: online need change fps %d\n"
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: need adt drop frame src %d dst %d.\n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: Notice dst fps[%d] > src[%d]\n"
	.text
	.align	1
	.type	h264CheckDynamicSettingParam, @function
h264CheckDynamicSettingParam:
	addi	sp,sp,-32
	li	a4,12288
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	add	a4,a0,a4
	lw	a5,-1340(a4)
	lw	a2,852(a0)
	mv	s1,a0
	ble	a5,zero,.L79
	lw	a4,-1344(a4)
	ble	a5,a4,.L128
.L79:
	lw	a5,1404(s1)
.L78:
	li	a4,12288
	add	a4,s1,a4
	lw	a3,-1332(a4)
	ble	a3,zero,.L80
	lw	a4,-1336(a4)
	ble	a3,a4,.L129
.L80:
	li	a4,12288
	add	a4,s1,a4
	lw	a4,-1328(a4)
	blt	a4,a5,.L81
	lw	a5,1400(s1)
	ble	a4,a5,.L130
.L81:
	li	a5,12288
	add	a5,s1,a5
	lw	a4,-1324(a5)
	sw	a4,1416(s1)
	lw	a4,-1392(a5)
	bne	a4,zero,.L82
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1600(a5)
	li	a5,12288
	add	a5,s1,a5
	rem	a3,a2,a4
	lw	a1,-1384(a5)
	ble	a3,zero,.L84
.L133:
	blt	a3,a4,.L85
.L127:
	sw	a1,-1580(a5)
.L86:
	li	a5,12288
	add	a5,s1,a5
	sw	zero,-1340(a5)
	sw	zero,-1344(a5)
	sw	zero,-1332(a5)
	sw	zero,-1336(a5)
.L87:
	li	s2,12288
	mv	a1,s2
	li	a5,3
	add	s2,s1,s2
	addi	a1,a1,-1148
	sw	zero,-1400(s2)
	sw	a5,-1384(s2)
	add	a1,s1,a1
	li	a2,28
	addi	a0,s1,1588
	call	memcpy
	lw	a0,-1408(s2)
	beq	a0,zero,.L88
	li	a5,4096
	add	a5,s1,a5
	sw	s3,12(sp)
	sw	a0,-1592(a5)
	call	__floatsisf
	lw	a1,.LC12
	li	s3,24576
	add	s3,s1,s3
	call	__mulsf3
	call	__fixunssfsi
	sw	a0,388(s3)
	call	__floatunsisf
	lw	a1,.LC13
	call	__mulsf3
	lw	a1,.LC13
	call	__mulsf3
	sw	a0,-624(s3)
	sw	zero,-1408(s2)
	lw	s3,12(sp)
.L88:
	li	a5,12288
	add	a5,s1,a5
	lw	a5,-1404(a5)
	beq	a5,zero,.L96
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1748(a4)
	sw	a5,-1588(a4)
	beq	a3,zero,.L89
	li	a4,274878464
	addi	a4,a4,-557
	mulh	a4,a5,a4
	sw	s4,8(sp)
	sw	s3,12(sp)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	srai	a5,a5,31
	li	s2,28672
	lw	a2,0(s4)
	add	s2,s1,s2
	li	a3,3
	srai	a4,a4,6
	sub	a5,a4,a5
	sw	a5,-1744(s2)
	bleu	a2,a3,.L131
.L90:
	lw	s3,20(s1)
	li	s2,16384
	li	a4,4096
	add	s2,s3,s2
	add	a4,s1,a4
	sw	a5,1304(s2)
	lw	a3,-1700(a4)
	lw	a4,1296(s2)
	beq	a3,zero,.L91
	beq	a5,zero,.L91
	bge	a5,a4,.L91
	lw	a2,0(s4)
	li	a3,3
	bleu	a2,a3,.L132
.L92:
	li	a3,20480
	add	a3,s3,a3
	li	a6,1
	li	a0,-1
	li	a1,-1
	li	a2,16384
	sw	a6,-1992(a3)
	sw	a0,-1968(a3)
	sw	a1,-1964(a3)
	add	a2,s3,a2
	lw	a2,1300(a2)
	sw	a4,-1980(a3)
	sw	a5,-1984(a3)
	sw	a2,-1988(a3)
	lw	s3,12(sp)
	lw	s4,8(sp)
.L89:
	li	a5,12288
	add	a5,s1,a5
	lw	a0,-1408(a5)
	sw	zero,-1404(a5)
	lw	a3,1732(s1)
	beq	a0,zero,.L96
	li	a4,4096
	add	a4,s1,a4
	sw	a0,-1592(a4)
	sw	zero,-1408(a5)
	li	a5,2
	beq	a3,a5,.L97
	call	__floatsisf
	lw	a1,.LC12
	li	s2,24576
	add	s2,s1,s2
	call	__mulsf3
	call	__fixunssfsi
	sw	a0,388(s2)
	call	__floatunsisf
	lw	a1,.LC13
	call	__mulsf3
	lw	a1,.LC13
	call	__mulsf3
	sw	a0,-624(s2)
.L96:
	lbu	a5,1736(s1)
	beq	a5,zero,.L100
	lw	a5,852(s1)
	bne	a5,zero,.L101
	li	a5,12288
	add	a5,s1,a5
	lw	a5,-1616(a5)
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1592(a4)
	seqz	a5,a5
	addi	a5,a5,2
	div	a5,a3,a5
	sw	a5,-1592(a4)
.L100:
	li	a5,12288
	add	a5,s1,a5
	lw	a5,-1388(a5)
	beq	a5,zero,.L76
	li	a4,4096
	add	a4,s1,a4
	sw	a5,-1728(a4)
.L76:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L82:
	li	a3,4096
	add	a3,s1,a3
	sw	a4,-1600(a3)
	rem	a3,a2,a4
	sw	zero,-1392(a5)
	li	a5,12288
	add	a5,s1,a5
	lw	a1,-1384(a5)
	bgt	a3,zero,.L133
.L84:
	sw	a1,-1580(a5)
	ble	a2,zero,.L87
	j	.L86
.L85:
	lw	a4,-1400(a5)
	sw	a4,1644(s1)
	j	.L127
.L129:
	li	a1,51
	bgt	a4,a1,.L80
	sw	a3,1412(s1)
	sw	a3,1456(s1)
	sw	a4,1408(s1)
	sw	a4,1464(s1)
	j	.L80
.L128:
	li	a3,51
	bgt	a4,a3,.L79
	sw	a5,1404(a0)
	sw	a5,1452(a0)
	sw	a4,1400(a0)
	sw	a4,1460(a0)
	j	.L78
.L130:
	sw	a4,1424(s1)
	j	.L81
.L101:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1600(a4)
	bne	a5,a3,.L100
	li	a5,12288
	add	a5,s1,a5
	lw	a5,-1616(a5)
	lw	a3,-1592(a4)
	seqz	a5,a5
	addi	a5,a5,2
	mul	a5,a5,a3
	sw	a5,-1592(a4)
	j	.L100
.L91:
	ble	a5,a4,.L93
	lw	a2,0(s4)
	li	a3,5
	bleu	a2,a3,.L134
.L94:
	li	a5,20480
	add	a5,s3,a5
	sw	zero,-1992(a5)
	lw	s3,12(sp)
	lw	s4,8(sp)
	j	.L89
.L97:
	li	a5,24576
	add	a5,s1,a5
	lw	a5,1284(a5)
	bne	a5,zero,.L96
	sw	s3,12(sp)
	sw	s4,8(sp)
	lw	a5,1788(s1)
	bgeu	a5,a0,.L99
	sw	a0,1788(s1)
	mv	a5,a0
.L99:
	mv	a0,a5
	li	s2,24576
	call	__floatunsisf
	add	s2,s1,s2
	mv	s3,a0
	lw	a0,1248(s2)
	sw	s3,1820(s2)
	call	__floatsisf
	mv	a1,s3
	call	__mulsf3
	mv	s4,a0
	lw	a0,1260(s2)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s4
	call	__mulsf3
	lw	a1,.LC4
	call	__divsf3
	lw	a1,.LC4
	call	__divsf3
	lw	a1,.LC12
	sw	a0,1816(s2)
	mv	a0,s3
	call	__mulsf3
	call	__fixunssfsi
	sw	a0,388(s2)
	call	__floatunsisf
	lw	a1,.LC13
	call	__mulsf3
	lw	a1,.LC13
	call	__mulsf3
	sw	a0,-624(s2)
	lw	s3,12(sp)
	lw	s4,8(sp)
	j	.L96
.L93:
	li	a5,20480
	add	s3,s3,a5
	sw	zero,-1992(s3)
	lw	s3,12(sp)
	lw	s4,8(sp)
	j	.L89
.L131:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+16
	li	a4,509
	lla	a2,.LC5
	lla	a0,.LC14
	call	_printk
	lw	a5,-1744(s2)
	j	.L90
.L134:
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,20(a3)
	mv	a6,a4
	lla	a3,.LANCHOR0+48
	li	a4,444
	lla	a2,.LC5
	lla	a0,.LC16
	call	_printk
	j	.L94
.L132:
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,12(a3)
	mv	a6,a5
	lla	a3,.LANCHOR0+48
	mv	a5,a4
	lla	a2,.LC5
	li	a4,437
	lla	a0,.LC15
	call	_printk
	lw	a4,1296(s2)
	lw	a5,1304(s2)
	j	.L92
	.size	h264CheckDynamicSettingParam, .-h264CheckDynamicSettingParam
	.section	.rodata.str1.4
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: vbv(Byte) full: %dx%d, ch:%d, Total:%d, Unused:%d, Valid:%d, ValidFrmN:%d, Th:%d\n"
	.text
	.align	1
	.type	h264AdapCallback_checkBitstreamBufIsFull, @function
h264AdapCallback_checkBitstreamBufIsFull:
	addi	sp,sp,-48
	li	a5,4096
	sw	s0,40(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	add	a5,a0,a5
	addi	s0,sp,48
	lw	a4,-1684(a5)
	lw	a2,-1680(a5)
	lw	a3,-932(a5)
	mul	a4,a4,a2
	bne	a3,zero,.L137
	srli	a3,a4,1
	sw	a3,-932(a5)
.L137:
	slli	a5,a4,1
	add	a5,a5,a4
	srli	a5,a5,1
	bgeu	a5,a3,.L138
	li	a4,4096
	add	a4,a0,a4
	sw	a5,-932(a4)
.L138:
	li	a5,4096
	add	s1,a0,a5
	lw	a0,-948(s1)
	call	BitStreamFreeBufferSize
	lw	a4,-932(s1)
	li	a5,0
	bge	a0,a4,.L135
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a3,a5,.L143
.L140:
	li	a5,1
.L135:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	mv	a0,a5
	addi	sp,sp,48
	jr	ra
.L143:
	lw	a3,-948(s1)
	lw	a7,1680(s1)
	lw	a6,-1812(s1)
	lw	a2,36(a3)
	lw	a0,44(a3)
	lw	a5,-1816(s1)
	sw	a4,16(sp)
	lw	a3,56(a3)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	sub	t1,a2,a0
	li	a4,4096
	sw	t1,4(sp)
	sw	a3,12(sp)
	sw	a0,8(sp)
	sw	a2,0(sp)
	addi	a4,a4,720
	lla	a3,.LANCHOR0+72
	lla	a2,.LC5
	lla	a0,.LC17
	call	_printk
	j	.L140
	.size	h264AdapCallback_checkBitstreamBufIsFull, .-h264AdapCallback_checkBitstreamBufIsFull
	.align	1
	.globl	H264EncCloseVer2
	.type	H264EncCloseVer2, @function
H264EncCloseVer2:
	beq	a0,zero,.L150
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	vfree
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L150:
	ret
	.size	H264EncCloseVer2, .-H264EncCloseVer2
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: \033[40;31mh264_null_frm_chking:%d-%lld-%lld-%lld-%lld-%d\033[0m\n"
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: \033[40;31mthe src_frame_rate is error: %d\033[0m\n"
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: \033[40;31mh264_null_frm_back_to_normal:%d-%d-%d-%d\033[0m\n"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: \033[40;31mh264_null_frm_inst:%d-%lld-%lld-%lld-%lld-%d-%d\033[0m\n"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: \033[40;31mh24_null_frm_rst:%d-%lld-%d-%d-%d-%d\033[0m\n"
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: \033[40;31madd skip frame error\n\033[0m\n"
	.text
	.align	1
	.type	insert_null_frame_ver2, @function
insert_null_frame_ver2:
	addi	sp,sp,-304
	sw	s0,296(sp)
	sw	ra,300(sp)
	addi	s0,sp,304
	lw	a5,852(a0)
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	bne	a5,zero,.L191
.L155:
	li	a0,0
.L153:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L192
	lw	ra,300(sp)
	lw	s0,296(sp)
	addi	sp,sp,304
	jr	ra
.L191:
	sw	s1,292(sp)
	li	s1,4096
	sw	s2,288(sp)
	sw	s3,284(sp)
	sw	s4,280(sp)
	sw	s5,276(sp)
	sw	s6,272(sp)
	sw	s7,268(sp)
	sw	s8,264(sp)
	sw	s10,256(sp)
	sw	s11,252(sp)
	add	s1,a0,s1
	lw	s10,56(s1)
	mv	s2,a0
	lw	a0,96(s1)
	lw	s11,60(s1)
	lw	a5,100(s1)
	add	a0,s10,a0
	mv	s3,a1
	add	a5,s11,a5
	sltu	a1,a0,s10
	add	a1,a1,a5
	sub	a0,s3,a0
	sub	a1,a2,a1
	sgtu	a5,a0,s3
	sub	a1,a1,a5
	sw	a0,80(s1)
	sw	a1,84(s1)
	mv	s5,a2
	call	__floatdidf
	mv	s6,a0
	lw	a0,-1588(s1)
	li	a5,1000001536
	addi	a5,a5,-1536
	div	a0,a5,a0
	mv	s4,a1
	li	s8,12288
	add	s8,s2,s8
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
	lla	a5,.LC18
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s7
	mv	a1,s6
	call	__ltdf2
	not	a0,a0
	srli	a0,a0,31
	lw	a5,-1648(s8)
	add	s4,s4,a0
	sw	s4,-1636(s8)
	bne	a5,zero,.L193
	li	a5,10
	ble	s4,a5,.L165
.L200:
	li	s1,4096
	add	s1,s2,s1
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lw	a3,-948(s1)
	lw	a5,0(s7)
	li	s6,6
	lw	a1,56(a3)
	bleu	a5,s6,.L194
	lw	a2,-1588(s1)
	li	a5,274878464
	addi	a5,a5,-557
	slli	a4,a2,2
	add	a4,a4,a2
	mulh	a5,a4,a5
	srai	a4,a4,31
	lw	a3,52(a3)
	srai	a5,a5,6
	sub	a5,a5,a4
	add	a5,a5,a1
	add	a5,a5,s4
	blt	a3,a5,.L170
.L190:
	sw	s9,260(sp)
	li	s1,4096
	li	s9,12288
	add	s1,s2,s1
	add	s9,s2,s9
	li	s3,0
	lla	s5,.LC24
	j	.L168
.L172:
	addi	s3,s3,1
	bgeu	s3,s4,.L187
.L168:
	lw	a5,-1580(s1)
	bne	a5,zero,.L172
	li	a2,176
	li	a1,0
	addi	a0,s0,-248
	call	memset
	lw	a0,-948(s1)
	call	BitStreamWriteOffset
	lw	a5,56(s1)
	lw	a4,96(s1)
	lw	a2,100(s1)
	lw	a3,60(s1)
	add	a4,a5,a4
	sltu	a5,a4,a5
	add	a3,a3,a2
	add	a5,a5,a3
	sw	a4,56(s1)
	sw	a5,60(s1)
	lw	a3,-944(s1)
	lw	s10,1432(s2)
	sw	a0,-248(s0)
	sw	a4,-240(s0)
	add	a0,s10,a3
	sw	a0,-944(s1)
	lw	s8,852(s2)
	sw	a5,-236(s0)
	sw	zero,-244(s0)
	call	__floatsidf
	mv	s7,a0
	addi	a0,s8,1
	mv	s6,a1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s7
	mv	a1,s6
	call	__divdf3
	lw	a2,0(s5)
	lw	a3,4(s5)
	call	__adddf3
	call	__fixdfsi
	lw	a4,-940(s1)
	lw	a5,848(s2)
	mv	a3,a0
	li	a1,0
	addi	a0,s0,-248
	li	a2,1
	sw	s10,-224(s0)
	sw	s8,-208(s0)
	sw	a3,-220(s0)
	sw	a4,-216(s0)
	sw	a5,-212(s0)
	call	BitstreamUpdatePackInfo
	lw	a0,-948(s1)
	addi	a1,s0,-248
	call	BitStreamAddOneBitstream
	bne	a0,zero,.L195
	lw	a5,-1636(s9)
	addi	s3,s3,1
	addi	a5,a5,-1
	sw	a5,-1636(s9)
	bltu	s3,s4,.L168
.L187:
	lw	s1,292(sp)
	lw	s2,288(sp)
	lw	s3,284(sp)
	lw	s4,280(sp)
	lw	s5,276(sp)
	lw	s6,272(sp)
	lw	s7,268(sp)
	lw	s8,264(sp)
	lw	s9,260(sp)
	lw	s10,256(sp)
	lw	s11,252(sp)
	j	.L155
.L193:
	sw	s9,260(sp)
	lla	s9,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s9)
	li	t1,6
	bleu	a5,t1,.L196
.L189:
	lw	s6,-1640(s8)
.L159:
	li	s1,999424
	addi	s1,s1,576
	div	s1,s1,s6
	li	a5,12288
	add	a5,s2,a5
	lw	a0,-1656(a5)
	lw	a5,-1652(a5)
	li	a2,1000
	sub	a0,s3,a0
	sub	a5,s5,a5
	sgtu	a1,a0,s3
	sub	a1,a5,a1
	li	a3,0
	call	__divdi3
	slli	a5,s1,1
	add	a5,a5,s1
	srai	a4,a5,31
	andi	a4,a4,3
	add	a4,a4,a5
	srai	a5,a4,31
	srai	a4,a4,2
	ble	a1,a5,.L197
.L180:
	slli	a4,s1,2
	add	a4,a4,s1
	srai	a5,a4,31
	andi	a5,a5,3
	add	a5,a5,a4
	srai	a4,a5,31
	srai	a5,a5,2
	bgt	a4,a1,.L181
	beq	a4,a1,.L198
.L179:
	li	a6,0
.L160:
	li	a4,274878464
	addi	a4,a4,-557
	mulh	a4,s6,a4
	srai	a5,s6,31
	li	a3,12288
	add	a3,s2,a3
	sw	a6,-1644(a3)
	srai	a4,a4,6
	sub	a4,a4,a5
	slli	a5,a4,2
	add	a5,a5,a4
	bge	a5,a6,.L187
	lw	a4,0(s9)
	li	a5,6
	bleu	a4,a5,.L199
.L164:
	li	a5,12288
	add	a5,s2,a5
	sw	zero,-1648(a5)
	sw	zero,-1644(a5)
	li	a5,10
	lw	s9,260(sp)
	bgt	s4,a5,.L200
.L165:
	bgt	s4,zero,.L190
.L188:
	lw	s1,292(sp)
	lw	s2,288(sp)
	lw	s3,284(sp)
	lw	s4,280(sp)
	lw	s5,276(sp)
	lw	s6,272(sp)
	lw	s7,268(sp)
	lw	s8,264(sp)
	lw	s10,256(sp)
	lw	s11,252(sp)
	j	.L155
.L197:
	bne	a1,a5,.L179
	bleu	a0,a4,.L179
	j	.L180
.L194:
	li	a5,12288
	add	a5,s2,a5
	lw	a7,-1656(a5)
	lw	a0,-1652(a5)
	lw	a5,-1816(s1)
	sw	a1,28(sp)
	sw	s4,24(sp)
	lw	a2,56(s1)
	lw	a3,60(s1)
	sub	a6,s3,a7
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,24(s8)
	sgtu	t1,a6,s3
	sub	a4,s5,a0
	sub	a4,a4,t1
	sw	a7,0(sp)
	sw	a6,8(sp)
	sw	a0,4(sp)
	sw	a4,12(sp)
	sw	a2,16(sp)
	sw	a3,20(sp)
	li	a4,600
	lla	a3,.LANCHOR0+116
	lla	a2,.LC5
	mv	a6,s3
	mv	a7,s5
	lla	a0,.LC22
	call	_printk
	lw	a5,-1588(s1)
	li	a4,5
	li	a1,1000
	mul	a5,a5,a4
	lw	a4,-948(s1)
	lw	a3,56(a4)
	lw	a2,52(a4)
	div	a5,a5,a1
	add	a5,a5,a3
	add	a5,a5,s4
	bge	a2,a5,.L190
	lw	a5,0(s7)
	bleu	a5,s6,.L201
.L170:
	li	a5,12288
	add	a5,s2,a5
	li	a4,1
	sw	a4,-1648(a5)
	j	.L188
.L198:
	bleu	a5,a0,.L179
.L181:
	li	a5,12288
	add	a5,s2,a5
	lw	a6,-1644(a5)
	addi	a6,a6,1
	j	.L160
.L195:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L202
.L174:
	lw	s1,292(sp)
	lw	s2,288(sp)
	lw	s3,284(sp)
	lw	s4,280(sp)
	lw	s5,276(sp)
	lw	s6,272(sp)
	lw	s7,268(sp)
	lw	s8,264(sp)
	lw	s9,260(sp)
	lw	s10,256(sp)
	lw	s11,252(sp)
	li	a0,-1
	j	.L153
.L192:
	sw	s1,292(sp)
	sw	s2,288(sp)
	sw	s3,284(sp)
	sw	s4,280(sp)
	sw	s5,276(sp)
	sw	s6,272(sp)
	sw	s7,268(sp)
	sw	s8,264(sp)
	sw	s9,260(sp)
	sw	s10,256(sp)
	sw	s11,252(sp)
	call	__stack_chk_fail
.L196:
	lw	a4,-1656(s8)
	lw	s6,-1652(s8)
	lla	s7,CDC_LOG_LEVEL_NAME
	sw	a4,-264(s0)
	lw	a5,24(s7)
	lw	a6,-328(s1)
	lw	a7,-324(s1)
	sub	a0,s3,a4
	sgtu	a3,a0,s3
	sub	a1,s5,s6
	sub	a1,a1,a3
	li	a2,1000
	li	a3,0
	lw	s1,-1816(s1)
	sw	a5,-260(s0)
	sw	a6,-272(s0)
	sw	a7,-268(s0)
	sw	s4,24(sp)
	sw	s10,16(sp)
	sw	s11,20(sp)
	call	__divdi3
	lw	a4,-264(s0)
	sw	a1,12(sp)
	lw	a6,-272(s0)
	lw	a7,-268(s0)
	lw	a1,-260(s0)
	sw	a4,0(sp)
	sw	s6,4(sp)
	sw	a0,8(sp)
	mv	a5,s1
	li	a4,566
	lla	a3,.LANCHOR0+116
	lla	a2,.LC5
	lla	a0,.LC19
	call	_printk
	lw	s6,-1640(s8)
	bgt	s6,zero,.L159
	lw	a5,0(s9)
	li	t1,6
	bgtu	a5,t1,.L159
	lw	a1,24(s7)
	mv	a5,s6
	li	a4,572
	lla	a3,.LANCHOR0+116
	lla	a2,.LC5
	lla	a0,.LC20
	call	_printk
	j	.L189
.L201:
	lw	a5,-1816(s1)
	sw	s4,12(sp)
	sw	a2,8(sp)
	lw	a4,60(a4)
	lw	a1,24(s8)
	mv	a6,s3
	sw	a4,4(sp)
	sw	a3,0(sp)
	mv	a7,s5
	li	a4,605
	lla	a3,.LANCHOR0+116
	lla	a2,.LC5
	lla	a0,.LC23
	call	_printk
	j	.L170
.L199:
	li	a4,4096
	add	a4,s2,a4
	lw	a5,-1816(a4)
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a4,-1588(a4)
	lw	a1,24(a3)
	mv	a7,s6
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+116
	li	a4,587
	lla	a2,.LC5
	lla	a0,.LC21
	call	_printk
	j	.L164
.L202:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,643
	lla	a3,.LANCHOR0+116
	lla	a2,.LC5
	lla	a0,.LC25
	call	_printk
	j	.L174
	.size	insert_null_frame_ver2, .-insert_null_frame_ver2
	.section	.rodata.str1.4
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: \033[40;31mencoder size is error[%d][%d]\033[0m\n"
	.text
	.align	1
	.type	insert_p_skip_ver2, @function
insert_p_skip_ver2:
	addi	sp,sp,-256
	sw	s0,248(sp)
	sw	ra,252(sp)
	addi	s0,sp,256
	lw	a4,852(a0)
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	bne	a4,zero,.L204
.L218:
	li	a0,0
.L203:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L237
	lw	ra,252(sp)
	lw	s0,248(sp)
	addi	sp,sp,256
	jr	ra
.L204:
	sw	s4,232(sp)
	li	s4,4096
	add	s4,a0,s4
	sw	s1,244(sp)
	sw	s2,240(sp)
	sw	s3,236(sp)
	sw	s5,228(sp)
	mv	s1,a0
	lw	a0,56(s4)
	lw	a4,60(s4)
	mv	a5,a2
	sub	a0,a1,a0
	sub	a5,a5,a4
	sgtu	a1,a0,a1
	sub	a1,a5,a1
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	s2,a0
	mv	s3,a1
	lw	a0,96(s4)
	lw	a1,100(s4)
	li	a2,-1000
	li	a3,-1
	call	__divdi3
	add	a0,s2,a0
	sltu	s2,a0,s2
	add	s3,s3,a1
	add	a1,s2,s3
	sw	a0,80(s4)
	sw	a1,84(s4)
	call	__floatdidf
	mv	s3,a0
	lw	a0,-1588(s4)
	li	a5,999424
	addi	a5,a5,576
	div	a0,a5,a0
	mv	s2,a1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s3
	mv	a1,s2
	call	__divdf3
	call	__truncdfsf2
	mv	s2,a0
	call	__fixsfsi
	mv	s3,a0
	mv	a0,s2
	call	__extendsfdf2
	mv	s5,a0
	mv	a0,s3
	mv	s2,a1
	call	__floatsidf
	lla	a5,.LC18
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s2
	call	__ltdf2
	not	a0,a0
	srli	a0,a0,31
	add	s3,s3,a0
	beq	s3,zero,.L235
	lw	a5,388(s4)
	beq	a5,zero,.L208
	lw	a5,848(s1)
	andi	a5,a5,1
	bne	a5,zero,.L208
	lw	a5,88(s4)
	beq	a5,zero,.L235
.L208:
	sw	s6,224(sp)
	sw	s7,220(sp)
	sw	s8,216(sp)
	sw	s9,212(sp)
	sw	s10,208(sp)
	sw	s11,204(sp)
	lw	a4,820(s1)
	li	a5,18
	beq	a4,a5,.L238
.L209:
	li	s2,4096
	sw	zero,820(s1)
	sb	zero,816(s1)
	add	s2,s1,s2
	li	s7,0
	li	s8,1
	li	s5,18
	j	.L216
.L210:
	sw	zero,844(s1)
	bne	a5,zero,.L211
	li	a2,176
	li	a1,0
	addi	a0,s0,-248
	call	memset
	lw	a0,-948(s2)
	call	BitStreamFreeBufferSize
	lbu	a1,844(s1)
	mv	s10,a0
	mv	a0,s1
	call	_H264GetSkipPoc
	mv	a0,s1
	call	_PskipFrameEncode
	lw	a5,820(s1)
	sw	a1,-252(s0)
	sw	a1,-244(s0)
	sw	a0,-256(s0)
	sw	a0,-248(s0)
	lw	a2,-320(s2)
	mv	s9,a1
	bne	a5,s5,.L212
	ori	a2,a2,1
.L212:
	lw	a4,56(s2)
	lw	a3,96(s2)
	lw	a5,60(s2)
	lw	a1,100(s2)
	add	a3,a4,a3
	sltu	a4,a3,a4
	add	a5,a5,a1
	add	a4,a4,a5
	sw	a2,-232(s0)
	sw	a3,-240(s0)
	sw	a3,56(s2)
	sw	a4,-236(s0)
	sw	a4,60(s2)
	bge	s10,s9,.L213
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L239
.L213:
	lw	s6,1432(s1)
	lw	a0,-944(s2)
	add	a0,s6,a0
	sw	a0,-944(s2)
	lw	s10,852(s1)
	call	__floatsidf
	mv	s4,a0
	addi	a0,s10,1
	mv	s11,a1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s11
	call	__divdf3
	lla	a5,.LC24
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__fixdfsi
	lw	a3,-940(s2)
	lw	a5,848(s1)
	mv	a6,a0
	mv	a1,s9
	addi	a0,s0,-248
	li	a2,1
	sw	s6,-224(s0)
	sw	s10,-208(s0)
	sw	a6,-220(s0)
	sw	a3,-216(s0)
	sw	a5,-212(s0)
	call	BitstreamUpdatePackInfo
	lw	a0,-948(s2)
	addi	a1,s0,-248
	call	BitStreamAddOneBitstream
	bne	a0,zero,.L240
.L211:
	lw	a5,848(s1)
	addi	s7,s7,1
	addi	a5,a5,1
	sw	a5,848(s1)
	lw	a4,88(s2)
	addi	a4,a4,1
	sw	a4,88(s2)
	lw	a4,852(s1)
	addi	a4,a4,1
	sw	a4,852(s1)
	lw	a4,92(s2)
	addi	a4,a4,1
	sw	a4,92(s2)
	beq	s3,s7,.L241
.L216:
	lw	a5,-1580(s2)
	bne	a5,s8,.L210
	sw	s8,844(s1)
	j	.L211
.L235:
	lw	s1,244(sp)
	lw	s2,240(sp)
	lw	s3,236(sp)
	lw	s4,232(sp)
	lw	s5,228(sp)
	j	.L218
.L238:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1600(a5)
	sw	a5,848(s1)
	j	.L209
.L241:
	lw	a4,-1600(s2)
	blt	a5,a4,.L217
	li	a5,18
	sw	zero,848(s1)
	sw	a5,820(s1)
.L236:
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
	lw	s11,204(sp)
	j	.L218
.L217:
	sw	zero,820(s1)
	j	.L236
.L240:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L242
.L215:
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
	lw	s11,204(sp)
	li	a0,-1
	j	.L203
.L237:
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
	sw	s11,204(sp)
	call	__stack_chk_fail
.L239:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	mv	a6,s10
	mv	a5,s9
	li	a4,717
	lla	a3,.LANCHOR0+140
	lla	a2,.LC5
	lla	a0,.LC26
	call	_printk
	lw	s9,-244(s0)
	j	.L213
.L242:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,732
	lla	a3,.LANCHOR0+140
	lla	a2,.LC5
	lla	a0,.LC25
	call	_printk
	j	.L215
	.size	insert_p_skip_ver2, .-insert_p_skip_ver2
	.align	1
	.type	h264AdapCallback_insertFrame, @function
h264AdapCallback_insertFrame:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	addi	s0,sp,32
	mv	s2,a0
	mv	s4,a2
	mv	s5,a1
	lw	s6,20(a0)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	li	a5,4096
	add	a5,s2,a5
	lw	a4,104(a5)
	mv	s1,a0
	mv	s3,a1
	bne	a4,zero,.L253
.L244:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,72(a5)
	bne	a4,zero,.L246
.L248:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sub	s1,a0,s1
	sgtu	a0,s1,a0
	li	s2,4096
	sub	a1,a1,s3
	add	s2,s6,s2
	sub	a1,a1,a0
	sw	a1,-20(s2)
	sw	s1,-24(s2)
	li	a0,0
.L243:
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
.L246:
	lw	a3,-1588(a5)
	li	a4,1000001536
	addi	a4,a4,-1536
	div	a4,a4,a3
	mv	a1,s5
	mv	a2,s4
	mv	a0,s2
	srai	a3,a4,31
	sw	a4,96(a5)
	sw	a3,100(a5)
	call	insert_p_skip_ver2
	li	a5,-1
	bne	a0,a5,.L248
	li	a0,-1
	j	.L243
.L253:
	lw	a3,-1588(a5)
	li	a4,1000001536
	addi	a4,a4,-1536
	div	a4,a4,a3
	mv	a1,s5
	mv	a2,s4
	mv	a0,s2
	srai	a3,a4,31
	sw	a4,96(a5)
	sw	a3,100(a5)
	call	insert_null_frame_ver2
	li	a5,-1
	bne	a0,a5,.L244
	li	a5,12288
	add	a5,s2,a5
	sw	zero,-1636(a5)
	li	a0,-1
	j	.L243
	.size	h264AdapCallback_insertFrame, .-h264AdapCallback_insertFrame
	.align	1
	.type	h264AdapCallback_writeSliceHeader, @function
h264AdapCallback_writeSliceHeader:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	a1,52(a0)
	mv	s1,a0
	mv	s2,a2
	call	mutex_lock
	lbu	a1,844(s1)
	mv	a0,s1
	li	a2,0
	call	_StartSlice
	mv	a0,s1
	call	mutex_unlock
	lw	a5,64(s1)
	li	a0,0
	sw	a5,8(s2)
	lw	a5,68(s1)
	sw	a5,12(s2)
	lw	a5,76(s1)
	sw	a5,20(s2)
	lbu	a5,72(s1)
	sb	a5,16(s2)
	lw	a5,108(s1)
	sw	a5,0(s2)
	lw	a5,112(s1)
	sw	a5,4(s2)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	h264AdapCallback_writeSliceHeader, .-h264AdapCallback_writeSliceHeader
	.section	.rodata.str1.4
	.align	2
.LC27:
	.string	"bsp/drivers/ve/cedar-ve/codecb/libcedarc/include/sc_interface.h"
	.align	2
.LC28:
	.string	"GetVbvShareFd: %d"
	.align	2
.LC29:
	.string	"get sps_pps_data: nLength=%d...\n"
	.align	2
.LC30:
	.string	"H264SetParameter VENC_IndexParamSize..size->nWidth=%d, size->nHeight=%d.\n"
	.align	2
.LC31:
	.string	"vbv_size:%d, coded_frame_num:%d, coded_size:%d, maxFrameLen:%d.\n"
	.align	2
.LC32:
	.string	"%s: %s <%s:%u>: *******basconfig params********\n"
	.align	2
.LC33:
	.string	"%s: %s <%s:%u>: input_size[%dx%d],output_size[%dx%d],virtual_period:%d,color_format:%d\n\n"
	.align	2
.LC34:
	.string	"%s: %s <%s:%u>: *******h264 params********\n"
	.align	2
.LC35:
	.string	"%s: %s <%s:%u>: profile:%d,level:%d,frameRate:%d,bitRate:%d,idr:%d,i_qp[%d~%d],p_qp[%d~%d],lt:%d\n\n"
	.align	2
.LC36:
	.string	"%s: %s <%s:%u>: *******vbv params********\n"
	.align	2
.LC37:
	.string	"%s: %s <%s:%u>: vbv_size:%d, coded_frame_num:%d, coded_size:%d, maxFrameLen:%d.\n\n"
	.align	2
.LC38:
	.string	"%s: %s <%s:%u>: *******svc params********\n"
	.align	2
.LC39:
	.string	"%s: %s <%s:%u>: TemporalSVC=%d, SkipFrame=%d...\n\n"
	.align	2
.LC40:
	.string	"%s: %s <%s:%u>: *******vui params********\n"
	.align	2
.LC41:
	.string	"%s: %s <%s:%u>: vui_flag:%d, video_signal_flag:%d, full_range_flag:%d,src:%d, dst:%dtiming_flag:%d, time_scale:%ld, num_units_in_tick:%ld, fixed_frame_rate_flag:%daspect_flag:%d, aspect_ratio_idc:%d, sar_width:%d, sar_height:%d\n\n"
	.align	2
.LC42:
	.string	"%s: %s <%s:%u>: *******basic params********\n"
	.align	2
.LC43:
	.string	"%s: %s <%s:%u>: slice_height:%d, rotage:%d, rgb2yuv:%d, yuv2yuv:%dfixQp_flag:%d, fix_qp_i;%d, fix_qp_p:%d\n\n"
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
	.string	"%s: %s <%s:%u>: VENC_IndexParamVe2IspMultiSensorStitchResult mStitchPicture0 back to isp moving_level_table[%d-%d-%d], [%d-%d-%d], [%d-%d-%d]\n"
	.align	2
.LC49:
	.string	"%s: %s <%s:%u>: VENC_IndexParamVe2IspMultiSensorStitchResult mStitchPicture1 back to isp moving_level_table[%d-%d-%d], [%d-%d-%d], [%d-%d-%d]\n"
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamPQuality: param == NULL\033[0m\n"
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
	.text
	.align	1
	.globl	H264GetParameterVer2
	.type	H264GetParameterVer2, @function
H264GetParameterVer2:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	ra,92(sp)
	sw	s1,84(sp)
	addi	s0,sp,96
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	li	a5,1317
	lw	s1,20(a0)
	mv	s2,a0
	mv	s3,a2
	bgt	a1,a5,.L257
	li	a5,1305
	bgt	a1,a5,.L258
	li	a5,257
	beq	a1,a5,.L259
	bgt	a1,a5,.L260
	li	a5,14
	beq	a1,a5,.L261
	li	a5,17
	beq	a1,a5,.L262
	li	a5,8
	bne	a1,a5,.L264
	li	a5,4096
	add	a5,a0,a5
	lw	a5,160(a5)
	sw	a5,0(a2)
.L285:
	li	a0,0
	j	.L256
.L258:
	addi	a5,a1,-1306
	li	a4,11
	bgtu	a5,a4,.L264
	lla	a4,.L273
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L273:
	.word	.L278-.L273
	.word	.L264-.L273
	.word	.L264-.L273
	.word	.L264-.L273
	.word	.L277-.L273
	.word	.L264-.L273
	.word	.L276-.L273
	.word	.L264-.L273
	.word	.L275-.L273
	.word	.L264-.L273
	.word	.L274-.L273
	.word	.L272-.L273
	.text
.L257:
	li	a5,-1056964608
	addi	a5,a5,-10
	add	a5,a1,a5
	li	a4,18
	bgtu	a5,a4,.L264
	lla	a4,.L266
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L266:
	.word	.L271-.L266
	.word	.L270-.L266
	.word	.L264-.L266
	.word	.L264-.L266
	.word	.L264-.L266
	.word	.L264-.L266
	.word	.L264-.L266
	.word	.L264-.L266
	.word	.L264-.L266
	.word	.L264-.L266
	.word	.L264-.L266
	.word	.L269-.L266
	.word	.L264-.L266
	.word	.L264-.L266
	.word	.L264-.L266
	.word	.L264-.L266
	.word	.L268-.L266
	.word	.L267-.L266
	.word	.L265-.L266
	.text
.L264:
	lw	a5,24(s2)
	mv	a2,s3
	mv	a0,s1
	lw	a5,16(a5)
	jalr	a5
.L256:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L359
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	addi	sp,sp,96
	jr	ra
.L260:
	li	a5,1029
	beq	a1,a5,.L279
	li	a5,1038
	bne	a1,a5,.L264
	beq	a2,zero,.L303
	li	a1,12288
	addi	a1,a1,-1264
	mv	a0,a2
	add	a1,s2,a1
	li	a2,116
	call	memcpy
	li	a0,0
	j	.L256
.L277:
	beq	a2,zero,.L299
	li	a1,24576
	addi	a1,a1,376
	mv	a0,a2
	add	a1,s2,a1
	li	a2,1292
	call	memcpy
	li	a0,0
	j	.L256
.L278:
	li	a5,28672
	sw	s6,64(sp)
	add	a5,a0,a5
	lw	s6,-1832(a5)
	beq	s6,zero,.L360
	beq	a2,zero,.L361
	sw	s4,72(sp)
	sw	s5,68(sp)
	lw	a5,0(a2)
	andi	a4,a5,4
	beq	a4,zero,.L310
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	addi	s1,a2,128
	addi	s4,s6,128
	addi	s5,a2,384
.L311:
	lw	a2,0(s4)
	mv	a0,s1
	lla	a1,.LC56
	addi	s1,s1,4
	call	sprintf
	addi	s4,s4,4
	bne	s1,s5,.L311
	lw	a2,384(s6)
	addi	s4,s0,-44
	mv	a0,s4
	lla	a1,.LC56
	call	sprintf
	lbu	a2,-44(s0)
	lbu	a5,-41(s0)
	lbu	a3,-43(s0)
	lbu	a4,-42(s0)
	sb	a2,384(s3)
	sb	a3,1(s1)
	sb	a4,2(s1)
	sb	a5,3(s1)
	lw	a5,0(s3)
.L310:
	andi	a4,a5,2
	beq	a4,zero,.L312
	li	a5,28672
	add	a5,s2,a5
	lw	s6,-1832(a5)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	addi	s4,s6,36
	addi	s1,s3,36
	addi	s5,s3,128
.L313:
	lw	a2,0(s4)
	mv	a0,s1
	lla	a1,.LC56
	addi	s1,s1,4
	call	sprintf
	addi	s4,s4,4
	bne	s1,s5,.L313
	lw	a2,128(s6)
	addi	s4,s0,-44
	mv	a0,s4
	lla	a1,.LC56
	call	sprintf
	lbu	a2,-44(s0)
	lbu	a5,-41(s0)
	lbu	a3,-43(s0)
	lbu	a4,-42(s0)
	sb	a2,128(s3)
	sb	a3,1(s1)
	sb	a4,2(s1)
	sb	a5,3(s1)
	lw	a5,0(s3)
.L312:
	andi	a5,a5,1
	beq	a5,zero,.L356
	li	a5,28672
	add	a5,s2,a5
	lw	s5,-1832(a5)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	addi	s2,s5,4
	addi	s1,s3,4
	addi	s4,s3,32
.L314:
	lw	a2,0(s2)
	mv	a0,s1
	lla	a1,.LC56
	addi	s1,s1,4
	call	sprintf
	addi	s2,s2,4
	bne	s4,s1,.L314
	lw	a2,32(s5)
	addi	s1,s0,-44
	mv	a0,s1
	lla	a1,.LC56
	call	sprintf
	lbu	a2,-44(s0)
	lbu	a3,-43(s0)
	lbu	a4,-42(s0)
	lbu	a5,-41(s0)
	sb	a2,32(s3)
	sb	a3,1(s4)
	sb	a4,2(s4)
	sb	a5,3(s4)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	li	a0,0
	j	.L256
.L272:
	li	a5,4096
	add	a5,a0,a5
	lw	s1,-948(a5)
	lw	a4,88(s1)
	blt	a4,zero,.L362
.L282:
	sw	a4,0(s3)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L285
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1737
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,0(s3)
	lla	a0,.LC28
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	li	a0,0
	j	.L256
.L274:
	beq	a2,zero,.L304
	li	a1,16384
	addi	a1,a1,-480
	mv	a0,a2
	add	a1,s2,a1
	li	a2,360
	call	memcpy
	li	a0,0
	j	.L256
.L275:
	beq	a2,zero,.L363
	li	a1,12288
	addi	a1,a1,-968
	li	a2,4096
	mv	a0,s3
	add	a1,s2,a1
	addi	a2,a2,488
	call	memcpy
	li	a0,0
	j	.L256
.L276:
	beq	a2,zero,.L364
	li	a1,12288
	addi	a1,a1,-592
	mv	a0,a2
	add	a1,s1,a1
	li	a2,138
	call	memcpy
	li	a0,0
	j	.L256
.L265:
	li	a5,16384
	add	a5,s2,a5
	lbu	a4,192(a5)
	li	a0,0
	sb	a4,1(s3)
	lbu	a5,193(a5)
	sb	a5,0(s3)
	j	.L256
.L267:
	sw	s5,68(sp)
	li	s5,16384
	sw	s4,72(sp)
	li	a5,256
	add	s5,s2,s5
	li	s4,20480
	li	a1,16384
	sw	a5,1748(s5)
	sw	a5,1752(s5)
	sw	a5,1756(s5)
	add	s4,s2,s4
	addi	a1,a1,1748
	li	a2,4096
	sw	a5,-796(s4)
	sw	a5,-792(s4)
	sw	a5,-788(s4)
	mv	a0,s3
	add	a1,s2,a1
	addi	a2,a2,-992
	call	memcpy
	li	a5,12288
	add	a5,s1,a5
	lbu	a4,-491(a5)
	beq	a4,zero,.L358
	lbu	a5,-492(a5)
	beq	a5,zero,.L358
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s2)
	li	s1,5
	bleu	a5,s1,.L365
.L358:
	lw	s4,72(sp)
	lw	s5,68(sp)
	li	a0,0
	j	.L256
.L268:
	li	a5,16384
	mv	a1,a5
	li	a4,256
	add	a5,s2,a5
	addi	a1,a1,196
	mv	a0,s3
	sw	a4,196(a5)
	sw	a4,200(a5)
	sw	a4,204(a5)
	add	a1,s2,a1
	li	a2,1552
	call	memcpy
	li	a0,0
	j	.L256
.L269:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-932(a5)
	bne	a4,zero,.L286
	lw	a4,-1684(a5)
	lw	a3,-1680(a5)
	mul	a4,a4,a3
	srli	a4,a4,1
	sw	a4,-932(a5)
.L286:
	li	s1,4096
	add	s1,s2,s1
	lw	a0,-948(s1)
	call	BitStreamFreeBufferSize
	lw	a5,-932(s1)
	bge	a0,a5,.L287
	li	a5,1
	sw	a5,0(s3)
	li	a0,0
	j	.L256
.L270:
	beq	s3,zero,.L366
	li	s2,16384
	add	s2,s1,s2
	lw	a5,604(s2)
	beq	a5,zero,.L367
	li	a5,16384
	addi	a5,a5,608
	add	s1,s1,a5
	mv	a0,s1
	call	mutex_lock
	lw	a2,596(s2)
	lw	a0,8(s3)
	sw	a2,0(s3)
	lw	a5,600(s2)
	slli	a2,a2,6
	sw	a5,4(s3)
	lw	a1,604(s2)
	call	memcpy
	mv	a0,s1
	call	mutex_unlock
	li	a0,0
	j	.L256
.L271:
	beq	s3,zero,.L305
	li	a1,16384
	addi	a1,a1,528
	mv	a0,s3
	add	a1,s1,a1
	li	a2,56
	call	memcpy
	li	a0,0
	j	.L256
.L262:
	li	a5,4096
	add	a5,a0,a5
	lw	a3,-980(a5)
	li	a4,2
	sw	a3,0(a2)
	lw	a2,-948(a5)
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	lw	a2,56(a2)
	sw	a2,4(s3)
	lw	a2,-948(a5)
	lw	a2,44(a2)
	sw	a2,8(s3)
	lw	a2,-932(a5)
	sw	a2,12(s3)
	lw	a5,-964(a5)
	sw	a5,16(s3)
	bgtu	a3,a4,.L285
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1787
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a4,12(s3)
	lw	a3,8(s3)
	lw	a2,4(s3)
	lw	a1,0(s3)
	lla	a0,.LC31
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	li	a0,0
	j	.L256
.L261:
	li	a5,4096
	add	a5,a0,a5
	lw	a3,-1816(a5)
	li	a4,2
	sw	a3,0(a2)
	lw	a3,-1812(a5)
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	sw	a3,4(a2)
	bgtu	a5,a4,.L285
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1775
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,4(s3)
	lw	a1,0(s3)
	lla	a0,.LC30
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	li	a0,0
	j	.L256
.L259:
	lw	a4,204(a0)
	li	a5,2
	sw	a4,0(a2)
	lw	a3,208(a0)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	a3,4(a2)
	bgtu	a4,a5,.L285
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1766
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a5,216(s2)
	lw	a1,212(s2)
	lla	a0,.LC29
	add	a1,a1,a5
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	li	a0,0
	j	.L256
.L279:
	lbu	a5,0(a2)
	beq	a5,zero,.L285
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s1)
	li	s3,3
	bgtu	a5,s3,.L285
	sw	s4,72(sp)
	sw	s5,68(sp)
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,12(s4)
	li	a4,4096
	addi	a4,a4,1799
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC32
	call	_printk
	lw	a5,0(s1)
	li	s5,4096
	bgtu	a5,s3,.L358
	add	a3,s2,s5
	lw	a4,-1796(a3)
	lw	a5,-1816(a3)
	lw	a7,-1808(a3)
	lw	a6,-1812(a3)
	sw	a4,8(sp)
	lw	a2,512(a3)
	lw	a1,12(s4)
	addi	a4,s5,1800
	sw	a2,4(sp)
	lw	a3,-1804(a3)
	lla	a2,.LC5
	lla	a0,.LC33
	sw	a3,0(sp)
	lla	a3,.LANCHOR0+160
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s3,.L358
	lw	a1,12(s4)
	addi	a4,s5,1807
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC34
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s3,.L358
	add	s3,s2,s5
	lw	a7,-1588(s3)
	li	a5,1000
	lw	a1,-1572(s3)
	div	a7,a7,a5
	lw	a2,1408(s2)
	lw	a3,1412(s2)
	lw	a4,1400(s2)
	lw	a5,1404(s2)
	sw	a2,20(sp)
	sw	a1,24(sp)
	sw	a3,16(sp)
	sw	a4,12(sp)
	sw	a5,8(sp)
	lw	a4,-1600(s3)
	lw	a5,772(s2)
	lw	a6,776(s2)
	sw	a4,4(sp)
	lw	a3,-1592(s3)
	lw	a1,12(s4)
	addi	a4,s5,1808
	sw	a3,0(sp)
	lla	a2,.LC5
	lla	a3,.LANCHOR0+160
	lla	a0,.LC35
	li	s5,3
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L358
	lw	a1,12(s4)
	li	a4,4096
	addi	a4,a4,1820
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC36
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L358
	lw	a5,-948(s3)
	lw	a3,-932(s3)
	lw	a1,12(s4)
	lw	a7,44(a5)
	lw	a6,56(a5)
	lw	a5,-980(s3)
	li	a4,4096
	sw	a3,0(sp)
	addi	a4,a4,1821
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC37
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L358
	lw	a1,12(s4)
	li	a4,4096
	addi	a4,a4,1827
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC38
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L358
	lw	a5,392(s3)
	lw	a6,388(s3)
	lw	a1,12(s4)
	li	a4,4096
	addi	a4,a4,1828
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC39
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L358
	lw	a1,12(s4)
	li	a4,4096
	addi	a4,a4,1830
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC40
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L358
	lhu	a4,426(s3)
	lw	a5,416(s3)
	lbu	a7,436(s3)
	lbu	a6,429(s3)
	sw	a4,36(sp)
	lhu	a3,424(s3)
	lw	a1,12(s4)
	li	a4,4096
	sw	a3,32(sp)
	lbu	a3,422(s3)
	addi	a4,a4,1831
	lla	a2,.LC5
	sw	a3,28(sp)
	lbu	a3,420(s3)
	sw	a3,24(sp)
	lw	a0,468(s3)
	lla	a3,.LANCHOR0+160
	sw	a0,20(sp)
	lw	t1,460(s3)
	lla	a0,.LC41
	sw	t1,16(sp)
	lw	t1,464(s3)
	sw	t1,12(sp)
	lbu	t1,457(s3)
	sw	t1,8(sp)
	lw	t1,444(s3)
	sw	t1,4(sp)
	lw	t1,440(s3)
	sw	t1,0(sp)
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L358
	lw	a1,12(s4)
	li	a4,4096
	addi	a4,a4,1849
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC42
	call	_printk
	lw	a5,0(s1)
	bgtu	a5,s5,.L358
	lw	a0,1440(s2)
	lw	a2,1436(s2)
	lw	a3,200(s2)
	lw	t1,1444(s2)
	lw	a1,12(s4)
	lw	a6,-1576(s3)
	lw	a7,196(s2)
	lw	a5,840(s2)
	li	a4,4096
	sw	a0,8(sp)
	sw	a2,4(sp)
	sw	a3,0(sp)
	sw	t1,12(sp)
	addi	a4,a4,1850
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC43
	call	_printk
	lw	s4,72(sp)
	lw	s5,68(sp)
	li	a0,0
	j	.L256
.L287:
	sw	zero,0(s3)
	li	a0,0
	j	.L256
.L304:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L285
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1958
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC50
	call	_printk
	li	a0,0
	j	.L256
.L303:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L285
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1907
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC47
	call	_printk
	li	a0,0
	j	.L256
.L305:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L285
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1968
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC51
	call	_printk
	li	a0,0
	j	.L256
.L366:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L285
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1979
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC52
	call	_printk
	li	a0,0
	j	.L256
.L360:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L368
.L357:
	lw	s6,64(sp)
.L370:
	li	a0,0
	j	.L256
.L362:
	lw	a5,-392(a5)
	lw	a0,24(s1)
	beq	a5,zero,.L369
.L283:
	lw	a5,100(a5)
	jalr	a5
	li	a5,4096
	sw	a0,88(s1)
	add	a5,s2,a5
	lw	a5,-948(a5)
	lw	a4,88(a5)
	j	.L282
.L361:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L357
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1996
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC55
	call	_printk
	lw	s6,64(sp)
	li	a0,0
	j	.L256
.L367:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L285
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1981
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC53
	call	_printk
	li	a0,0
	j	.L256
.L356:
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	j	.L370
.L369:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L283
.L299:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L371
.L300:
	li	a0,-1
	j	.L256
.L364:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L300
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1885
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC45
	call	_printk
	li	a0,-1
	j	.L256
.L363:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L300
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1895
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC46
	call	_printk
	li	a0,-1
	j	.L256
.L359:
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	call	__stack_chk_fail
.L365:
	lhu	a4,-1368(s4)
	lhu	a5,1762(s5)
	lhu	a7,1802(s5)
	lhu	a6,1784(s5)
	sw	a4,20(sp)
	lhu	a4,-1388(s4)
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,20(s3)
	sw	a4,16(sp)
	lhu	a3,-1410(s4)
	li	a4,4096
	addi	a4,a4,1929
	sw	a3,12(sp)
	lhu	a3,-1810(s4)
	lla	a0,.LC48
	sw	a3,8(sp)
	lhu	a2,-1828(s4)
	lla	a3,.LANCHOR0+160
	sw	a2,4(sp)
	lhu	t1,-1850(s4)
	lla	a2,.LC5
	sw	t1,0(sp)
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s1,.L358
	lhu	a4,184(s4)
	lhu	a7,-742(s4)
	lhu	a6,-760(s4)
	lhu	a5,-782(s4)
	sw	a4,20(sp)
	lhu	a3,164(s4)
	lw	a1,20(s3)
	li	a4,4096
	sw	a3,16(sp)
	lhu	a3,142(s4)
	addi	a4,a4,1939
	lla	a2,.LC5
	sw	a3,12(sp)
	lhu	a3,-258(s4)
	sw	a3,8(sp)
	lhu	a0,-276(s4)
	lla	a3,.LANCHOR0+160
	sw	a0,4(sp)
	lhu	t1,-298(s4)
	lla	a0,.LC49
	sw	t1,0(sp)
	call	_printk
	j	.L358
.L371:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1869
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC44
	call	_printk
	li	a0,-1
	j	.L256
.L368:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1994
	lla	a3,.LANCHOR0+160
	lla	a2,.LC5
	lla	a0,.LC54
	call	_printk
	lw	s6,64(sp)
	li	a0,0
	j	.L256
	.size	H264GetParameterVer2, .-H264GetParameterVer2
	.align	1
	.globl	H264UnInitVer2
	.type	H264UnInitVer2, @function
H264UnInitVer2:
	beq	a0,zero,.L424
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	lw	a5,24(a0)
	mv	s1,a0
	lw	a0,20(a0)
	lw	a5,8(a5)
	jalr	a5
	li	a5,4096
	sw	zero,24(s1)
	add	a5,s1,a5
	lbu	a4,1664(a5)
	beq	a4,zero,.L375
	lw	a4,-1784(a5)
	lbu	a1,1680(a5)
	lw	a0,-1780(a5)
	lw	a5,104(a4)
	jalr	a5
.L375:
	li	a0,8192
	addi	a0,a0,1012
	add	a0,s1,a0
	li	s2,4096
	call	procInfo_DestroyMem
	add	s2,s1,s2
	lw	a0,-948(s2)
	beq	a0,zero,.L376
	call	BitStreamDestroy
	sw	zero,-948(s2)
.L376:
	lw	a0,48(s1)
	beq	a0,zero,.L377
	call	kfree
	sw	zero,48(s1)
.L377:
	li	s2,4096
	add	s2,s1,s2
	lw	a0,-1076(s2)
	beq	a0,zero,.L378
	call	kfree
	sw	zero,-1076(s2)
.L378:
	lw	a0,204(s1)
	beq	a0,zero,.L379
	call	kfree
	sw	zero,204(s1)
	sw	zero,208(s1)
.L379:
	li	a1,4096
	li	a0,28672
	addi	a1,a1,-392
	addi	a0,a0,-1888
	add	a0,s1,a0
	add	a1,s1,a1
	li	s2,24576
	call	PfreeOneIonBuf
	add	s2,s1,s2
	lw	a0,-1108(s2)
	beq	a0,zero,.L380
	call	kfree
	sw	zero,-1108(s2)
.L380:
	li	s2,24576
	add	s2,s1,s2
	lw	a0,-1104(s2)
	beq	a0,zero,.L381
	call	kfree
	sw	zero,-1104(s2)
.L381:
	li	s2,24576
	add	s2,s1,s2
	lw	a0,1804(s2)
	beq	a0,zero,.L382
	call	kfree
	sw	zero,1804(s2)
.L382:
	li	a5,24576
	add	a5,s1,a5
	lw	a0,1800(a5)
	beq	a0,zero,.L383
	call	kfree
.L383:
	li	s2,24576
	add	s2,s1,s2
	lw	a0,1920(s2)
	sw	zero,-1100(s2)
	sw	zero,-1096(s2)
	sw	zero,1804(s2)
	sw	zero,1800(s2)
	beq	a0,zero,.L384
	call	vfree
	sw	zero,1920(s2)
.L384:
	li	s2,24576
	add	s2,s1,s2
	lw	a0,1924(s2)
	beq	a0,zero,.L385
	call	vfree
	sw	zero,1924(s2)
.L385:
	li	a5,28672
	add	s1,s1,a5
	lw	a0,-1832(s1)
	beq	a0,zero,.L374
	call	kfree
	sw	zero,-1832(s1)
.L374:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
.L424:
	li	a0,0
	ret
	.size	H264UnInitVer2, .-H264UnInitVer2
	.align	1
	.globl	H264ValidBitStreamFrameNumVer2
	.type	H264ValidBitStreamFrameNumVer2, @function
H264ValidBitStreamFrameNumVer2:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a0,a0,a5
	lw	a0,-948(a0)
	call	BitStreamFrameNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H264ValidBitStreamFrameNumVer2, .-H264ValidBitStreamFrameNumVer2
	.section	.rodata.str1.4
	.align	2
.LC57:
	.string	"aaaa CurrQp=%d, avQp=%d, nGopIndex=%d, nFrameIndex=%d, nTotalIndex=%d\n"
	.align	2
.LC58:
	.string	"pEnc->baseConfig.bIsVbvNoCache = %d"
	.align	2
.LC59:
	.string	"pEnc->baseConfig.bIsVbvNoCache = %d, pData = %p, size = %d"
	.align	2
.LC60:
	.string	"%s: %s <%s:%u>: big bitstream data: %d\n"
	.text
	.align	1
	.globl	H264GetOneBitstreamVer2
	.type	H264GetOneBitstreamVer2, @function
H264GetOneBitstreamVer2:
	addi	sp,sp,-32
	li	a5,4096
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	add	a5,a0,a5
	mv	s3,a0
	lw	a0,-948(a5)
	lw	s5,-392(a5)
	mv	s2,a1
	call	BitStreamGetOneBitstream
	beq	a0,zero,.L442
	sw	s1,20(sp)
	sw	s6,0(sp)
	sw	s4,8(sp)
	lw	a5,20(a0)
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	li	a3,2
	sw	a5,0(s2)
	lw	a5,16(a0)
	lw	a1,0(s6)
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
	bleu	a1,a3,.L446
.L431:
	li	s4,4096
	add	s4,s3,s4
	lw	a3,0(s1)
	lw	a5,-964(s4)
	lw	a4,4(s1)
	lw	a2,-968(s4)
	add	a5,a5,a3
	add	a4,a3,a4
	sw	a5,28(s2)
	ble	a4,a2,.L432
	lw	a5,-964(s4)
	li	a3,2
	sw	a5,32(s2)
	lw	a4,-968(s4)
	lw	a5,0(s1)
	sub	a2,a4,a5
	sw	a2,20(s2)
	lw	a2,4(s1)
	add	a5,a5,a2
	sub	a5,a5,a4
	sw	a5,24(s2)
	bleu	a1,a3,.L447
.L433:
	li	a5,4096
	add	a5,s3,a5
	lbu	a5,-1772(a5)
	bne	a5,zero,.L435
	lw	a5,4(s1)
	bgt	a5,zero,.L448
.L435:
	lw	a5,20(s2)
	lw	a3,24(s2)
	li	a4,716800
	add	a5,a5,a3
	bltu	a5,a4,.L438
	lw	a3,0(s6)
	li	a4,3
	bleu	a3,a4,.L449
.L438:
	lw	a5,60(s1)
	sw	a5,84(s2)
	beq	a5,zero,.L441
	slli	a4,a5,1
	add	a4,a4,a5
	addi	a0,s1,64
	slli	a4,a4,2
	addi	a1,s2,88
	add	a4,a0,a4
.L440:
	lw	a5,0(a0)
	addi	a0,a0,12
	addi	a1,a1,12
	sw	a5,-12(a1)
	lw	a5,-8(a0)
	sw	a5,-8(a1)
	lw	a5,-4(a0)
	sw	a5,-4(a1)
	bne	a4,a0,.L440
.L441:
	lw	s1,20(sp)
	lw	s4,8(sp)
	lw	s6,0(sp)
	li	a0,0
.L429:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L432:
	lw	a4,4(s1)
	li	a5,2
	sw	zero,24(s2)
	sw	a4,20(s2)
	sw	zero,32(s2)
	bleu	a1,a5,.L450
.L437:
	li	a5,4096
	add	a5,s3,a5
	lbu	a5,-1772(a5)
	bne	a5,zero,.L435
	lw	a5,4(s1)
	ble	a5,zero,.L435
	mv	a0,s3
	call	mutex_lock
	lw	a2,20(s2)
	lw	a1,28(s2)
	j	.L445
.L448:
	mv	a0,s3
	call	mutex_lock
	lw	a2,20(s2)
	lw	a1,28(s2)
	mv	a0,s5
	li	a3,0
	call	__EncAdapterMemFlushCache
	lw	a2,24(s2)
	lw	a1,32(s2)
.L445:
	mv	a0,s5
	li	a3,0
	call	__EncAdapterMemFlushCache
	mv	a0,s3
	call	mutex_unlock
	j	.L435
.L442:
	li	a0,-1
	j	.L429
.L446:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1630
	lla	a3,.LANCHOR0+184
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,36(s2)
	lw	a5,52(s2)
	lw	a4,48(s2)
	lw	a3,44(s2)
	lw	a2,40(s2)
	lla	a0,.LC57
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a1,0(s6)
	j	.L431
.L450:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1661
	lla	a3,.LANCHOR0+184
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a1,-1772(s4)
	lw	a3,20(s2)
	lw	a2,28(s2)
	lla	a0,.LC59
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L437
.L449:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	addi	a4,a4,1672
	lla	a3,.LANCHOR0+184
	lla	a2,.LC5
	lla	a0,.LC60
	call	_printk
	j	.L438
.L447:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1646
	lla	a3,.LANCHOR0+184
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a1,-1772(s4)
	lla	a0,.LC58
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L433
	.size	H264GetOneBitstreamVer2, .-H264GetOneBitstreamVer2
	.section	.rodata.str1.4
	.align	2
.LC61:
	.string	"*pData1 = %p, size1 = %d"
	.text
	.align	1
	.globl	H264FreeOneBitstreamVer2
	.type	H264FreeOneBitstreamVer2, @function
H264FreeOneBitstreamVer2:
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
	li	a5,4096
	add	a5,s1,a5
	lbu	a4,-1772(a5)
	bne	a4,zero,.L452
	lw	a4,20(s2)
	bne	a4,zero,.L470
.L452:
	li	a5,4096
	add	s1,s1,a5
	lw	a0,-948(s1)
	lw	a5,0(s2)
	addi	a1,s0,-216
	sw	a5,-196(s0)
	call	BitStreamReturnOneBitstream
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L471
	lw	ra,220(sp)
	lw	s0,216(sp)
	lw	s1,212(sp)
	lw	s2,208(sp)
	li	a0,0
	addi	sp,sp,224
	jr	ra
.L470:
	sw	s3,204(sp)
	mv	a0,s1
	lw	s3,-392(a5)
	call	mutex_lock
	lw	a2,20(s2)
	bne	a2,zero,.L472
.L453:
	lw	a1,32(s2)
	beq	a1,zero,.L454
	lw	a2,24(s2)
	beq	a2,zero,.L454
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L473
.L455:
	mv	a0,s3
	li	a3,4
	call	__EncAdapterMemFlushCache
.L454:
	mv	a0,s1
	call	mutex_unlock
	lw	s3,204(sp)
	j	.L452
.L472:
	lw	a1,28(s2)
	li	a3,4
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	j	.L453
.L471:
	sw	s3,204(sp)
	call	__stack_chk_fail
.L473:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1697
	lla	a3,.LANCHOR0+208
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,24(s2)
	lw	a1,32(s2)
	lla	a0,.LC61
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a1,32(s2)
	lw	a2,24(s2)
	j	.L455
	.size	H264FreeOneBitstreamVer2, .-H264FreeOneBitstreamVer2
	.align	1
	.globl	H264ResetBitStreamFrameVer2
	.type	H264ResetBitStreamFrameVer2, @function
H264ResetBitStreamFrameVer2:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a0,a0,a5
	lw	a1,-392(a0)
	lw	a0,-948(a0)
	call	BitStreamReset
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H264ResetBitStreamFrameVer2, .-H264ResetBitStreamFrameVer2
	.section	.rodata.str1.4
	.align	2
.LC62:
	.string	"frameRate %d src_frame_rate %d"
	.align	2
.LC65:
	.string	"%s: %s <%s:%u>: Reduce RefBuf case, don't support bAdvancedRefEn\n"
	.align	2
.LC66:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set base:%d, enhance:%d is error,so disable advanced ref\n\033[0m\n"
	.align	2
.LC67:
	.string	"%s: %s <%s:%u>: bRefBaseEn is %d, nBase > 1 is meaningless.\n"
	.align	2
.LC68:
	.string	"%s: %s <%s:%u>: **********H264SetParameter**********\n\n"
	.align	2
.LC69:
	.string	"%s: %s <%s:%u>: profile:%d, level:%d, frameRate:%d, bitRate:%d, idr_period:%d, init_qp:%d, i_qp[%d~%d], p_qp[%d~%d]\n"
	.align	2
.LC70:
	.string	"%s: %s <%s:%u>: 3d_filter:%d, lt:%d, hpf_flag:%d, hpf_level:%d\n\n"
	.align	2
.LC71:
	.string	"%s: %s <%s:%u>: vbr info: maxBitRate = %d, movingTh = %d, quality = %d\n"
	.align	2
.LC63:
	.string	"\t\f\017\022\024\030\036&06\377\377\t\f\017\022\024\030\036&06\377\377"
	.align	2
.LC64:
	.string	"\004\006\b\n\f\016\020\022\024\026\030\032\004\006\b\n\f\016\020\022\024\026\030\032"
	.text
	.align	1
	.type	h264SetH264Param, @function
h264SetH264Param:
	addi	sp,sp,-208
	sw	s0,200(sp)
	sw	s1,196(sp)
	sw	s2,192(sp)
	sw	s6,176(sp)
	sw	ra,204(sp)
	sw	s3,188(sp)
	sw	s4,184(sp)
	sw	s5,180(sp)
	addi	s0,sp,208
	lbu	a4,783(a0)
	lw	a5,56(a1)
	li	s6,12288
	addi	s6,s6,-1344
	lw	a3, 736(tp)
	sw	a3, -36(s0)
	li	a3, 0
	mv	s1,a0
	mv	s2,a1
	add	s6,a0,s6
	bge	a5,a4,.L477
	mv	a5,a4
.L477:
	li	a4,16
	ble	a5,a4,.L478
	mv	a5,a4
.L478:
	sb	a5,783(s1)
	lw	a5,60(s2)
	lbu	a4,780(s1)
	bge	a5,a4,.L479
	mv	a5,a4
.L479:
	li	a4,16
	ble	a5,a4,.L480
	mv	a5,a4
.L480:
	andi	a5,a5,0xff
	sb	a5,780(s1)
	sb	a5,781(s1)
	lw	a4,0(s2)
	li	a3,77
	sw	a4,772(s1)
	lw	a5,4(s2)
	sw	a5,776(s1)
	beq	a4,a3,.L481
	li	a2,100
	beq	a4,a2,.L481
	li	a2,66
	beq	a4,a2,.L481
	sw	a3,772(s1)
.L481:
	li	a4,22
	bgtu	a5,a4,.L563
	li	a4,7356416
	addi	a4,a4,-1023
	srl	a5,a4,a5
	andi	a5,a5,1
	beq	a5,zero,.L485
.L484:
	lw	a5,64(s2)
	li	s3,4096
	add	s3,s1,s3
	sw	a5,-1580(s3)
	lw	a4,36(s2)
	li	a3,1000
	li	s5,12288
	mul	a4,a4,a3
	add	s5,s1,s5
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	li	a5,28672
	lw	a1,0(s4)
	add	a5,s1,a5
	li	a2,2
	sw	a4,-1588(s3)
	lw	a4,40(s2)
	mul	a4,a4,a3
	sw	a4,-1640(s5)
	lw	a4,44(s2)
	sw	a4,-1744(a5)
	bleu	a1,a2,.L564
.L487:
	lw	s3,48(s2)
	li	a5,4096
	add	a5,s1,a5
	sw	s3,-1592(a5)
	lw	s5,52(s2)
	addi	a4,s0,-164
	lla	a3,.LANCHOR0+320
	sw	s5,-1600(a5)
	lla	a5,.LANCHOR0+256
.L488:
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
	bne	a5,a3,.L488
	addi	a4,s0,-100
	lla	a5,.LANCHOR0+320
	lla	a3,.LANCHOR0+384
.L489:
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
	bne	a5,a3,.L489
	li	a2,24
	mv	a0,s6
	addi	a1,s2,12
	call	memcpy
	li	a5,12288
	add	a5,s1,a5
	lw	a2,-1344(a5)
	li	a4,50
	addi	a3,a2,-1
	bleu	a3,a4,.L490
	li	a2,45
	sw	a2,-1344(a5)
.L490:
	li	a5,12288
	add	a5,s1,a5
	lw	a4,-1340(a5)
	ble	a4,zero,.L491
	ble	a4,a2,.L492
.L491:
	li	a5,25
	mv	a4,a2
	ble	a2,a5,.L493
	mv	a4,a5
.L493:
	li	a5,12288
	add	a5,s1,a5
	sw	a4,-1340(a5)
.L492:
	li	a5,12288
	add	a5,s1,a5
	lw	a3,-1336(a5)
	li	a1,50
	addi	a0,a3,-1
	bleu	a0,a1,.L494
	li	a3,45
	sw	a3,-1336(a5)
.L494:
	li	a5,12288
	add	a5,s1,a5
	lw	a0,-1332(a5)
	ble	a0,zero,.L495
	ble	a0,a3,.L496
.L495:
	li	a5,25
	mv	a0,a3
	ble	a3,a5,.L497
	mv	a0,a5
.L497:
	li	a5,12288
	add	a5,s1,a5
	sw	a0,-1332(a5)
.L496:
	li	a5,12288
	add	a5,s1,a5
	lw	a5,-1328(a5)
	blt	a5,a4,.L498
	ble	a5,a2,.L499
.L498:
	li	a1,35
	mv	a5,a4
	bge	a4,a1,.L500
	mv	a5,a1
.L500:
	ble	a5,a2,.L501
	mv	a5,a2
.L501:
	li	a1,12288
	add	a1,s1,a1
	sw	a5,-1328(a1)
.L499:
	li	a1,1000
	mul	a1,s3,a1
	li	a6,12288
	sw	a2,1400(s1)
	sw	a3,1408(s1)
	sw	a5,1424(s1)
	sw	a4,1404(s1)
	sw	a0,1412(s1)
	add	a5,s1,a6
	lw	a4,-1324(a5)
	li	a5,4096
	add	a5,s1,a5
	sw	a4,1416(s1)
	lw	s6,-1588(a5)
	lw	a2,772(s1)
	li	a3,66
	div	a5,a1,s6
	li	a4,0
	sw	a5,1384(s1)
	beq	a2,a3,.L502
	lw	a4,8(s2)
	snez	a4,a4
.L502:
	sb	a4,782(s1)
	lbu	a5,68(s2)
	bne	a5,zero,.L565
.L503:
	li	a2,268
	addi	a1,s2,100
	addi	a0,s1,1732
	call	memcpy
	lbu	a5,1737(s1)
	bne	a5,zero,.L566
	li	a5,12288
	add	a5,s1,a5
	lw	a5,-1616(a5)
	li	a0,4096
	addi	a0,a0,1596
	add	a0,s1,a0
	li	a2,24
	beq	a5,zero,.L506
	lla	a1,.LC63
	call	memcpy
.L505:
	lw	a4,1732(s1)
	li	a5,6
	bgtu	a4,a5,.L507
	lla	a3,.L509
	slli	a5,a4,2
	add	a5,a5,a3
	lw	a5,0(a5)
	add	a5,a5,a3
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L509:
	.word	.L507-.L509
	.word	.L512-.L509
	.word	.L513-.L509
	.word	.L512-.L509
	.word	.L511-.L509
	.word	.L510-.L509
	.word	.L508-.L509
	.text
.L563:
	addi	a5,a5,-30
	bgtu	a5,a4,.L485
	li	a4,7348224
	addi	a4,a4,-1017
	srl	a5,a4,a5
	andi	a5,a5,1
	bne	a5,zero,.L484
.L485:
	li	a5,51
	sw	a5,776(s1)
	j	.L484
.L512:
	addi	a1,s2,156
	li	a2,20
	addi	a0,s1,1788
	call	memcpy
	lw	a5,1788(s1)
	bne	a5,zero,.L518
	sw	s3,1788(s1)
.L518:
	lw	a5,1792(s1)
	bne	a5,zero,.L519
	li	a5,20
	sw	a5,1792(s1)
.L520:
	lw	a4,1796(s1)
	ble	a4,zero,.L567
	li	a3,20
	bgt	a4,a3,.L568
.L522:
	lw	a4,1804(s1)
	li	a2,49
	lw	a3,1800(s1)
	addi	a1,a4,-1
	bleu	a1,a2,.L523
	li	a4,10
	sw	a4,1804(s1)
	ble	a3,zero,.L524
.L525:
	li	a4,4096
	add	a4,s1,a4
	li	a3,1
	sw	a5,804(a4)
	sb	a3,801(a4)
.L576:
	lw	a4,124(s1)
	li	a5,135168
	addi	a5,a5,15
	bgtu	a4,a5,.L569
.L527:
	li	a5,12288
	add	a5,s1,a5
	li	a3,1
	li	a4,4096
	sw	a3,-2032(a5)
.L561:
	add	a4,s1,a4
	sw	zero,-1572(a4)
	lw	a3,-2028(a5)
	sw	zero,-2024(a5)
	li	s2,12288
	sw	a3,512(a4)
	add	s2,s1,s2
	lbu	a5,-2020(s2)
	lw	a4,0(s4)
	bne	a5,zero,.L570
.L532:
	li	s2,3
	bgtu	a4,s2,.L543
.L577:
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,12(s5)
	li	a4,329
	lla	a3,.LANCHOR0+236
	lla	a2,.LC5
	lla	a0,.LC68
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s2,.L543
	li	s3,4096
	add	s3,s1,s3
	lw	a7,-1588(s3)
	li	a5,1000
	lw	a1,1408(s1)
	div	a7,a7,a5
	lw	a2,1412(s1)
	lw	a3,1400(s1)
	lw	a4,1404(s1)
	lw	a5,1424(s1)
	sw	a2,20(sp)
	sw	a1,24(sp)
	sw	a3,16(sp)
	sw	a4,12(sp)
	sw	a5,8(sp)
	lw	a4,-1600(s3)
	lw	a5,772(s1)
	lw	a6,776(s1)
	sw	a4,4(sp)
	lw	a3,-1592(s3)
	lw	a1,12(s5)
	li	a4,330
	sw	a3,0(sp)
	lla	a2,.LC5
	lla	a3,.LANCHOR0+236
	lla	a0,.LC69
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s2,.L543
	lw	a4,820(s3)
	lw	a5,-348(s3)
	lbu	a7,818(s3)
	lw	a6,-1572(s3)
	lw	a1,12(s5)
	lla	a3,.LANCHOR0+236
	sw	a4,0(sp)
	lla	a2,.LC5
	li	a4,341
	lla	a0,.LC70
	call	_printk
	lw	a5,1732(s1)
	li	a4,1
	bne	a5,a4,.L544
.L547:
	lw	a4,0(s4)
	li	a5,3
	bgtu	a4,a5,.L476
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,1796(s1)
	lw	a6,1792(s1)
	lw	a5,1788(s1)
	li	a4,347
	lla	a3,.LANCHOR0+236
	lla	a2,.LC5
	lla	a0,.LC71
	call	_printk
	j	.L476
.L508:
	li	a5,20480
	add	a5,s1,a5
	sw	s5,796(a5)
	sw	s6,804(a5)
	sw	s3,800(a5)
	lw	a5,1788(s1)
	bne	a5,zero,.L517
	sw	s3,1788(s1)
.L517:
	li	s2,20480
	addi	s2,s2,760
	add	s2,s1,s2
	mv	a0,s2
	call	SetCvbrDefalutParam
	mv	a0,s2
	call	SetCvbrDefalutAdvanceParam
	mv	a0,s2
	call	InitCvbrStatInfo
.L507:
	lw	a4,124(s1)
	li	a5,135168
	addi	a5,a5,15
	bleu	a4,a5,.L527
.L569:
	li	a5,12288
	add	a5,s1,a5
	lw	a4,-2032(a5)
	li	a3,1
	beq	a4,a3,.L571
	li	a2,3
	beq	a4,a2,.L572
	li	a2,6
	beq	a4,a2,.L573
	li	s2,12288
	add	s2,s1,s2
	lbu	a5,-2020(s2)
	lw	a4,0(s4)
	beq	a5,zero,.L532
.L570:
	lw	a5,20(s1)
	li	a3,4096
	add	a5,a5,a3
	lbu	a5,1796(a5)
	beq	a5,zero,.L533
	li	a5,5
	bleu	a4,a5,.L534
.L562:
	sb	zero,-2020(s2)
.L543:
	lw	a5,1732(s1)
	li	a4,1
	beq	a5,a4,.L476
.L544:
	li	a4,3
	beq	a5,a4,.L547
.L476:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L574
	lw	ra,204(sp)
	lw	s0,200(sp)
	lw	s1,196(sp)
	lw	s2,192(sp)
	lw	s3,188(sp)
	lw	s4,184(sp)
	lw	s5,180(sp)
	lw	s6,176(sp)
	addi	sp,sp,208
	jr	ra
.L511:
	lbu	a5,1808(s1)
	lbu	t5,1809(s1)
	lbu	t4,1810(s1)
	lbu	t3,1811(s1)
	lbu	t1,1812(s1)
	lbu	a7,1813(s1)
	lbu	a6,1814(s1)
	lbu	a0,1815(s1)
	lbu	a1,1816(s1)
	lbu	a2,1817(s1)
	lbu	a3,1818(s1)
	lbu	a4,1819(s1)
	sb	a5,1436(s1)
	sb	t5,1437(s1)
	sb	t4,1438(s1)
	sb	t3,1439(s1)
	sb	t1,1440(s1)
	sb	a7,1441(s1)
	sb	a6,1442(s1)
	sb	a0,1443(s1)
	sb	a1,1444(s1)
	sb	a2,1445(s1)
	sb	a3,1446(s1)
	sb	a4,1447(s1)
	j	.L507
.L513:
	li	a5,24576
	add	a5,s1,a5
	lw	a5,1284(a5)
	beq	a5,zero,.L575
.L514:
	lw	a0,1788(s1)
	bne	a0,zero,.L515
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-1592(a5)
	sw	a0,1788(s1)
.L515:
	li	a5,20480
	add	a5,s1,a5
	sw	a4,1012(a5)
	li	s2,24576
	call	__floatunsisf
	add	s2,s1,s2
	mv	s3,a0
	lw	a0,1248(s2)
	sw	s3,1820(s2)
	call	__floatsisf
	mv	a1,s3
	call	__mulsf3
	mv	s3,a0
	lw	a0,1260(s2)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__mulsf3
	lw	a1,.LC4
	li	s3,24576
	addi	s3,s3,376
	call	__divsf3
	lw	a1,.LC4
	add	s3,s1,s3
	call	__divsf3
	addi	a1,s0,-100
	sw	a0,1816(s2)
	li	a2,64
	addi	a0,s3,304
	call	memcpy
	addi	a1,s0,-164
	addi	a0,s3,240
	li	a2,64
	call	memcpy
	sb	zero,1126(s2)
	j	.L507
.L510:
	lw	a5,1788(s1)
	bne	a5,zero,.L516
	sw	s3,1788(s1)
.L516:
	li	a0,20480
	addi	a0,a0,760
	add	a0,s1,a0
	call	SetAbrDefalutParam
	j	.L507
.L523:
	ble	a3,zero,.L524
	li	a3,20
	ble	a4,a3,.L525
.L524:
	li	a4,10
	sw	a4,1800(s1)
	li	a4,4096
	add	a4,s1,a4
	li	a3,1
	sw	a5,804(a4)
	sb	a3,801(a4)
	j	.L576
.L506:
	lla	a1,.LC64
	call	memcpy
	j	.L505
.L566:
	lbu	t6,1738(s1)
	lbu	t5,1739(s1)
	lbu	t4,1740(s1)
	lbu	t3,1741(s1)
	lbu	t1,1742(s1)
	lbu	a7,1743(s1)
	lbu	a6,1744(s1)
	lbu	a0,1745(s1)
	lbu	a2,1747(s1)
	lbu	a3,1748(s1)
	lbu	a4,1749(s1)
	lbu	a1,1746(s1)
	li	a5,4096
	addi	a5,a5,1596
	add	a5,s1,a5
	sb	a2,9(a5)
	sb	a3,10(a5)
	sb	a4,11(a5)
	sb	t6,0(a5)
	sb	t5,1(a5)
	sb	t4,2(a5)
	sb	t3,3(a5)
	sb	t1,4(a5)
	sb	a7,5(a5)
	sb	a6,6(a5)
	sb	a0,7(a5)
	sb	a1,8(a5)
	lbu	t6,1750(s1)
	lbu	t5,1751(s1)
	lbu	t4,1752(s1)
	lbu	t3,1753(s1)
	lbu	t1,1754(s1)
	lbu	a7,1755(s1)
	lbu	a6,1756(s1)
	lbu	a0,1757(s1)
	li	a5,4096
	lbu	a1,1758(s1)
	lbu	a2,1759(s1)
	lbu	a3,1760(s1)
	lbu	a4,1761(s1)
	addi	a5,a5,1608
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
	j	.L505
.L565:
	li	a0,12288
	addi	a0,a0,-2036
	add	a0,s1,a0
	li	a2,32
	addi	a1,s2,68
	call	memcpy
	j	.L503
.L533:
	lw	a5,-2016(s2)
	bne	a5,zero,.L536
	li	a3,6
	bgtu	a4,a3,.L562
.L537:
	li	s2,12288
	add	s2,s1,s2
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a6,-2012(s2)
	li	a4,318
	lla	a3,.LANCHOR0+236
	lla	a2,.LC5
	lla	a0,.LC66
	call	_printk
	lw	a4,0(s4)
	sb	zero,-2020(s2)
.L539:
	li	a5,12288
	add	a5,s1,a5
	lbu	a3,-2008(a5)
	bne	a3,zero,.L532
	lw	a2,-2016(a5)
	li	a3,1
	bleu	a2,a3,.L532
	sw	a3,-2016(a5)
	li	a5,5
	bgtu	a4,a5,.L543
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,324
	li	a5,0
	lla	a3,.LANCHOR0+236
	lla	a2,.LC5
	lla	a0,.LC67
	call	_printk
	lw	a4,0(s4)
	j	.L532
.L571:
	li	a4,4096
	j	.L561
.L536:
	lw	a3,-2012(s2)
	bne	a3,zero,.L539
	li	a3,6
	bleu	a4,a3,.L537
	lbu	a4,-2008(s2)
	sb	zero,-2020(s2)
	bne	a4,zero,.L543
	li	a4,1
	beq	a5,a4,.L543
	sw	a4,-2016(s2)
	j	.L543
.L572:
	li	a5,4096
	add	a5,s1,a5
	sw	a3,-1572(a5)
.L531:
	li	a5,12288
	lw	a4,0(s4)
	add	a5,s1,a5
	sw	zero,-2024(a5)
	sb	zero,-2020(a5)
	li	s2,3
	bgtu	a4,s2,.L543
	j	.L577
.L519:
	li	a4,31
	bleu	a5,a4,.L520
	sw	a4,1792(s1)
	mv	a5,a4
	j	.L520
.L573:
	li	a4,4096
	add	a4,s1,a4
	sw	a3,-1572(a4)
	lw	a5,-2028(a5)
	sw	a5,512(a4)
	j	.L531
.L567:
	li	a4,5
	sw	a4,1796(s1)
	j	.L522
.L575:
	li	a5,20480
	mv	a0,a5
	addi	a0,a0,760
	add	a5,s1,a5
	sw	s5,796(a5)
	sw	s6,804(a5)
	add	a0,s1,a0
	call	SetAvbrDefalutAdvanceParam
	lw	a4,1732(s1)
	j	.L514
.L568:
	li	a4,10
	sw	a4,1796(s1)
	j	.L522
.L574:
	call	__stack_chk_fail
.L534:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,313
	lla	a3,.LANCHOR0+236
	lla	a2,.LC5
	lla	a0,.LC65
	call	_printk
	lw	a4,0(s4)
	sb	zero,-2020(s2)
	j	.L532
.L564:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,146
	lla	a3,.LANCHOR0+236
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,-1640(s5)
	lw	a1,-1588(s3)
	lla	a0,.LC62
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L487
	.size	h264SetH264Param, .-h264SetH264Param
	.align	1
	.globl	H264GetBitStreamUnReturnNumVer2
	.type	H264GetBitStreamUnReturnNumVer2, @function
H264GetBitStreamUnReturnNumVer2:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a0,a0,a5
	lw	a0,-948(a0)
	call	BitStreamGetUnReturnNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H264GetBitStreamUnReturnNumVer2, .-H264GetBitStreamUnReturnNumVer2
	.align	1
	.globl	H264GetBitStreamUnReadNumVer2
	.type	H264GetBitStreamUnReadNumVer2, @function
H264GetBitStreamUnReadNumVer2:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a0,a0,a5
	lw	a0,-948(a0)
	call	BitStreamGetUnReadNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	H264GetBitStreamUnReadNumVer2, .-H264GetBitStreamUnReadNumVer2
	.align	1
	.type	h264UpdateParam.part.0, @function
h264UpdateParam.part.0:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a5,a0,a5
	lw	a4,388(a5)
	lw	a3,836(a0)
	beq	a4,zero,.L592
	lw	a4,848(a0)
	andi	a4,a4,1
	bne	a4,zero,.L585
.L592:
	addi	a3,a3,1
.L584:
	lbu	a1,780(a0)
	lw	a4,852(a0)
	lw	a2,876(a0)
	li	a5,1
	sll	a5,a5,a1
	addi	a5,a5,-1
	and	a5,a5,a3
	addi	a4,a4,1
	li	a3,4096
	addi	a2,a2,1
	sw	a5,836(a0)
	sw	a4,852(a0)
	sw	a2,876(a0)
	add	a5,a0,a3
	lw	a3,-1600(a5)
	beq	a3,zero,.L586
	rem	a4,a4,a3
	beq	a4,zero,.L593
.L586:
	lw	a5,848(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	a5,a5,1
	sw	zero,820(a0)
	sw	a5,848(a0)
	addi	sp,sp,16
	jr	ra
.L593:
	li	a4,18
	sw	zero,848(a0)
	sw	a4,820(a0)
	lw	a4,-940(a5)
	addi	a4,a4,1
	sw	a4,-940(a5)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L585:
	lw	a5,88(a5)
	sgt	a5,a5,zero
	add	a3,a3,a5
	j	.L584
	.size	h264UpdateParam.part.0, .-h264UpdateParam.part.0
	.section	.rodata.str1.4
	.align	2
.LC75:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support VENC_IndexParamH264SVCSkip\033[0m\n"
	.align	2
.LC76:
	.string	"set nStride: nStride=%d...\n"
	.align	2
.LC77:
	.string	"%s: %s <%s:%u>: \033[40;31mthe setting bitrate[%d] is not right\033[0m\n"
	.align	2
.LC78:
	.string	"* set bitRate: bitRate=%d...\n"
	.align	2
.LC79:
	.string	"set entropyCodingModeFlag = %d...\n"
	.align	2
.LC80:
	.string	"%s: %s <%s:%u>: \033[40;31mset frameRate: invalid frameRate = %d\033[0m\n"
	.align	2
.LC81:
	.string	"set frameRate: frameRate=%d...\n"
	.align	2
.LC82:
	.string	"set maxKeyItl: maxKeyItl=%d...\n"
	.align	2
.LC83:
	.string	"%s: %s <%s:%u>: VENC_IndexParamForceKeyFrame: set F%d ForceKeyFrame...\n\n"
	.align	2
.LC84:
	.string	"set I_filter_enable: %d...\n"
	.align	2
.LC85:
	.string	"set slice height: pEnc->nSliceHeight = %d...\n"
	.align	2
.LC86:
	.string	"%s: %s <%s:%u>: Unsupport rotate angle\n"
	.align	2
.LC87:
	.string	"%s: %s <%s:%u>: set rot angle: pEnc->rot_angle = %d...\n\n"
	.align	2
.LC88:
	.string	"%s: %s <%s:%u>: save bs filename:%s, save_start_time:%d, save_end_time:%d\n\n"
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: \033[40;31mI frame nMinqp[%d] or nMaxqp[%d] is not right \033[0m\n"
	.align	2
.LC90:
	.string	"%s: %s <%s:%u>: \033[40;31mP frame nMinqp[%d] or nMaxqp[%d] is not right \033[0m\n"
	.align	2
.LC91:
	.string	"%s: %s <%s:%u>: \033[40;31mError: nQpInit:%d\033[0m\n"
	.align	2
.LC92:
	.string	"%s: %s <%s:%u>: VENC_IndexParamH264QPRange: qp_init:%d, i_qp = %d~%d, p_qp = %d~%d\n"
	.align	2
.LC93:
	.string	"%s: %s <%s:%u>: chroma_qp_offset: %d\n"
	.align	2
.LC94:
	.string	"%s: %s <%s:%u>: VENC_IndexParamEnCameraMove: *param=%d is out of [0,2]\n"
	.align	2
.LC95:
	.string	"set profile_level: profileIdc=%d, levelIdc=%d...\n"
	.align	2
.LC96:
	.string	"set color_space convert ,use color_space=%d...\n"
	.align	2
.LC97:
	.string	"%s: %s <%s:%u>: \033[40;31merror: the ic %04x do not support to config color_space\n\033[0m\n"
	.align	2
.LC98:
	.string	"set color_space convert ,use color_space=%d\n"
	.align	2
.LC99:
	.string	"%s: %s <%s:%u>: VENC_IndexParamH264FixQP: nIQp:%d, nPQp:%d\n"
	.align	2
.LC100:
	.string	"pEnc->baseConfig.eInputFormat=%d\n"
	.align	2
.LC101:
	.string	"%s: %s <%s:%u>: \033[40;31mtime_scale error\n\033[0m\n"
	.align	2
.LC102:
	.string	"time_scale is %ld\n"
	.align	2
.LC103:
	.string	"%s: %s <%s:%u>: \033[40;31mnum_units error\n\033[0m\n"
	.align	2
.LC104:
	.string	"num_units_in_tick is %ld\n"
	.align	2
.LC105:
	.string	"%s: %s <%s:%u>: eInputFormat is %d, don't support Color2Gray!\n"
	.align	2
.LC106:
	.string	"%s: %s <%s:%u>: gray_len is 0, CGrayBuf may be palloced before VencInit()!\n"
	.align	2
.LC107:
	.string	"CGrayBuf"
	.align	2
.LC108:
	.string	"%s: %s <%s:%u>: \033[40;31mCGrayBuf palloc failed!\n\033[0m\n"
	.align	2
.LC109:
	.string	"VENC_IndexParamSetVbvSize: vbv_size = %d"
	.align	2
.LC110:
	.string	"%s: %s <%s:%u>: \033[40;31m264 is not support import vbvBuf\033[0m\n"
	.align	2
.LC111:
	.string	"%s: %s <%s:%u>: vbv_size %d maxFrameLen %d\n"
	.align	2
.LC112:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamSuperFrameConfig: MaxRencodeTimes is %d, will be change to be 3\033[0m\n"
	.align	2
.LC113:
	.string	"%s: %s <%s:%u>: \033[40;31mMaxFrameBits can not be larger than 2^24\033[0m\n"
	.align	2
.LC114:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamSuperFrameConfig: eSuperFrameMode(%d) is illegal value(right range[0,2]), will be change to be 0\033[0m\n"
	.align	2
.LC115:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamSuperFrameConfig: eSuperPriority[%d] is illegal value(right range[0,2]), will be change to be 2\033[0m\n"
	.align	2
.LC116:
	.string	"%s: %s <%s:%u>: AlterFrame or qp map has been used, SmartFuntion can't be enable\n\n"
	.align	2
.LC117:
	.string	"%s: %s <%s:%u>: VENC_IndexParamPFrameIntraEn : use_intra_in_p_flag = %d\n"
	.align	2
.LC118:
	.string	"the set proc enable is :%d, proc info update freq:%d\n"
	.align	2
.LC119:
	.string	"nStatisBitRateTime:%dms, nStatisFrRateTime:%dms"
	.align	2
.LC120:
	.string	"VENC_IndexParam3DFilter: e3dFilterEn[%d, luma: %d]\n"
	.align	2
.LC121:
	.string	"e3dMoveStatusEn:%d, e3dPixDiffEn: %d, e3dCoefAutoMode: %d\n"
	.align	2
.LC122:
	.string	"e3dMovestatusTh[%d, %d, %d]\n"
	.align	2
.LC123:
	.string	"e3dMoveStrengthMvTh[%d, %d, %d]\n"
	.align	2
.LC124:
	.string	"e3dAutoMode[AvgTh-RefCoef]: [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], %d\n"
	.align	2
.LC125:
	.string	"e3dAutoMode[AvgTh-RefCoef]: [%d-%d], [%d-%d], [%d-%d]\n"
	.align	2
.LC126:
	.string	"e3dCoefClip[%d, %d]\n"
	.align	2
.LC127:
	.string	"histogramRegion[r: %d, w: %d]\n"
	.align	2
.LC128:
	.string	"regionSizeDiv16[w: %d, h: %d]\n"
	.align	2
.LC129:
	.string	"e3dRegionEnable: %d, e3dRegionAutoMode: %d\n"
	.align	2
.LC130:
	.string	"expandEn[lr: %d, ud: %d]\n"
	.align	2
.LC131:
	.string	"smallmvLevelNum[hor: %d, ver: %d]\n"
	.align	2
.LC132:
	.string	"regionMvRatioTh[%d, %d, %d]\n"
	.align	2
.LC133:
	.string	"%s: %s <%s:%u>: VENC_IndexParam3DFilter: p3DfliterParam is NULL!\n"
	.align	2
.LC134:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set channel num is %d, is bigger than max num %d\n\033[0m\n"
	.align	2
.LC135:
	.string	"the set hevc encoder channel is :%d\n"
	.align	2
.LC136:
	.string	"%s: %s <%s:%u>: VENC_IndexParamIsNightCaseFlag: is_night_case = %d\n"
	.align	2
.LC137:
	.string	"%s: %s <%s:%u>: ProductType %d make no sense!\n"
	.align	2
.LC138:
	.string	"%s: %s <%s:%u>: VENC_IndexParamProductCase: %d\n"
	.align	2
.LC139:
	.string	"%s: %s <%s:%u>: VENC_IndexParamSensorType: sensor_type = %d\n"
	.align	2
.LC140:
	.string	"%s: %s <%s:%u>: VENC_IndexParamEnableGetBinImage: enable = %d, moving_th = %d, use_img_bin_flag = %d\n"
	.align	2
.LC141:
	.string	"VENC_IndexParamSetEnvLvTh: range:%d~%d, coef:%d"
	.align	2
.LC142:
	.string	"VENC_IndexParamSetVbrParam: uMaxBitRate:%d, nMovingTh:%d, nQuality:%d, nPFrmBitCoef:%d"
	.align	2
.LC143:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamRegionDetectLinkParam: param is NULL!\033[0m\n"
	.align	2
.LC144:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamDirMvInfo: updateInterVal exceed range [0,20], will be change to be 20\033[0m\n"
	.align	2
.LC145:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamDirMvInfo: param is NULL!\033[0m\n"
	.align	2
.LC146:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceFgProject is null!\033[0m\n"
	.align	2
.LC147:
	.string	"add VENC_IndexParamAdvanceFgProject"
	.align	2
.LC148:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceCuPred is null!\033[0m\n"
	.align	2
.LC149:
	.string	"add VENC_IndexParamAdvanceCuPred"
	.align	2
.LC150:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceSkipBias is null!\033[0m\n"
	.align	2
.LC151:
	.string	"add VENC_IndexParamAdvanceSkipBias"
	.align	2
.LC152:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceHierarchicalQp is null!\033[0m\n"
	.align	2
.LC153:
	.string	"add VENC_IndexParamAdvanceHierarchicalQp"
	.align	2
.LC154:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceSvcParam is null!\033[0m\n"
	.align	2
.LC155:
	.string	"add VENC_IndexParamAdvanceSvcParam"
	.align	2
.LC156:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamAdvanceDeblur is null!\033[0m\n"
	.align	2
.LC157:
	.string	"add VENC_IndexParamAdvanceDeblur"
	.align	2
.LC158:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamPQuality: sQualityParam is NULL!\033[0m\n"
	.align	2
.LC159:
	.string	"%s: %s <%s:%u>: update_interval should be [1, inf), now force be 1.\n"
	.align	2
.LC160:
	.string	"%s: %s <%s:%u>: hor_region_num should be [2, PicWidth16Align/32), now force be %d\n"
	.align	2
.LC161:
	.string	"%s: %s <%s:%u>: ver_region_num should be [2, PicHeight16Align/32), now force be %d\n"
	.align	2
.LC162:
	.string	"%s: %s <%s:%u>: large_mv_th should be [0, 511], now force be %d\n"
	.align	2
.LC163:
	.string	"%s: %s <%s:%u>: large_mad_th should be [0, 511], now force be %d\n"
	.align	2
.LC166:
	.string	"%s: %s <%s:%u>: large_mv_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC168:
	.string	"%s: %s <%s:%u>: non_zero_mv_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC171:
	.string	"%s: %s <%s:%u>: large_mad_ratio_th should be [0, 100.0f], now force be %.1f\n"
	.align	2
.LC172:
	.string	"%s: %s <%s:%u>: background_weight should be [0, 15], now force be %d\n"
	.align	2
.LC173:
	.string	"%s: %s <%s:%u>: WbYuv is be used, now en_check_mad force be 0\n"
	.align	2
.LC174:
	.string	"%s: %s <%s:%u>: en_check_mv and en_check_mad can not all be 0, now en_check_mv force be 1\n"
	.align	2
.LC175:
	.string	"%s: %s <%s:%u>: en_check_mv and en_check_mad can not all be 0, now en_check_mad force be 1\n"
	.align	2
.LC176:
	.string	"%s: %s <%s:%u>: nSeiNum(%d) is too large, it would be change to %d.\n"
	.align	2
.LC177:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC failed, size = %d\033[0m\n"
	.align	2
.LC178:
	.string	"MALLOC buf %p %d"
	.align	2
.LC179:
	.string	"%s: %s <%s:%u>: \033[40;31mVENC_IndexParamXmlBaseParam: pxmlBaseParm is NULL!\033[0m\n"
	.align	2
.LC180:
	.string	"%s: %s <%s:%u>: GDC: LBC format requires zoomH/V=100, forced reset\n"
	.align	2
.LC181:
	.string	"%s: %s <%s:%u>: GDC: Invalid zoomH %d (range 0-200), reset to %d\n"
	.align	2
.LC182:
	.string	"%s: %s <%s:%u>: GDC: Invalid zoomV %d (range 0-200), reset to %d\n"
	.align	2
.LC183:
	.string	"isp->nGdcTopBufferIdxW = %d"
	.align	2
.LC184:
	.string	"soft cal CalHMatAndLut cost %dus"
	.text
	.align	1
	.globl	H264SetParameterVer2
	.type	H264SetParameterVer2, @function
H264SetParameterVer2:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	ra,108(sp)
	sw	s1,100(sp)
	addi	s0,sp,112
	li	a5,1039
	mv	s2,a0
	mv	s3,a2
	bgt	a1,a5,.L595
	li	a5,1024
	bgt	a1,a5,.L596
	li	a5,21
	bgt	a1,a5,.L597
	blt	a1,zero,.L599
	bgtu	a1,a5,.L599
	lla	a4,.L660
	slli	a5,a1,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L660:
	.word	.L675-.L660
	.word	.L674-.L660
	.word	.L673-.L660
	.word	.L672-.L660
	.word	.L671-.L660
	.word	.L670-.L660
	.word	.L669-.L660
	.word	.L599-.L660
	.word	.L599-.L660
	.word	.L668-.L660
	.word	.L667-.L660
	.word	.L599-.L660
	.word	.L666-.L660
	.word	.L665-.L660
	.word	.L599-.L660
	.word	.L664-.L660
	.word	.L663-.L660
	.word	.L599-.L660
	.word	.L662-.L660
	.word	.L661-.L660
	.word	.L599-.L660
	.word	.L659-.L660
	.text
.L595:
	li	a5,1319
	ble	a1,a5,.L1073
	li	a5,-1056964608
	addi	a5,a5,-2
	add	a5,a1,a5
	li	a4,48
	bgtu	a5,a4,.L599
	lla	a4,.L601
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	sw	s4,88(sp)
	lw	s4,20(s2)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L601:
	.word	.L619-.L601
	.word	.L618-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L617-.L601
	.word	.L616-.L601
	.word	.L615-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L614-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L613-.L601
	.word	.L1023-.L601
	.word	.L612-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L611-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L1023-.L601
	.word	.L610-.L601
	.word	.L609-.L601
	.word	.L608-.L601
	.word	.L607-.L601
	.word	.L1023-.L601
	.word	.L606-.L601
	.word	.L1023-.L601
	.word	.L605-.L601
	.word	.L604-.L601
	.word	.L1023-.L601
	.word	.L603-.L601
	.word	.L602-.L601
	.word	.L600-.L601
	.text
.L597:
	li	a5,270
	bgt	a1,a5,.L676
	li	a5,255
	ble	a1,a5,.L599
	addi	a5,a1,-256
	li	a4,14
	bgtu	a5,a4,.L599
	lla	a4,.L647
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L647:
	.word	.L658-.L647
	.word	.L599-.L647
	.word	.L657-.L647
	.word	.L656-.L647
	.word	.L655-.L647
	.word	.L599-.L647
	.word	.L654-.L647
	.word	.L653-.L647
	.word	.L652-.L647
	.word	.L651-.L647
	.word	.L650-.L647
	.word	.L649-.L647
	.word	.L599-.L647
	.word	.L648-.L647
	.word	.L646-.L647
	.text
.L596:
	addi	a5,a1,-1025
	li	a4,14
	bgtu	a5,a4,.L599
	lla	a4,.L636
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L636:
	.word	.L645-.L636
	.word	.L644-.L636
	.word	.L643-.L636
	.word	.L599-.L636
	.word	.L599-.L636
	.word	.L599-.L636
	.word	.L642-.L636
	.word	.L641-.L636
	.word	.L640-.L636
	.word	.L639-.L636
	.word	.L638-.L636
	.word	.L599-.L636
	.word	.L599-.L636
	.word	.L637-.L636
	.word	.L635-.L636
	.text
.L1023:
	lw	s4,88(sp)
.L599:
	lw	a5,24(s2)
	mv	a2,s3
	addi	a0,s2,20
	lw	a5,20(a5)
	jalr	a5
	mv	s1,a0
.L594:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	mv	a0,s1
	lw	s1,100(sp)
	addi	sp,sp,112
	jr	ra
.L1073:
	li	a5,1279
	ble	a1,a5,.L599
	addi	a5,a1,-1280
	li	a4,39
	bgtu	a5,a4,.L599
	lla	a4,.L621
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L621:
	.word	.L634-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L633-.L621
	.word	.L599-.L621
	.word	.L632-.L621
	.word	.L631-.L621
	.word	.L630-.L621
	.word	.L629-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L628-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L627-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L626-.L621
	.word	.L625-.L621
	.word	.L624-.L621
	.word	.L599-.L621
	.word	.L623-.L621
	.word	.L599-.L621
	.word	.L622-.L621
	.word	.L599-.L621
	.word	.L599-.L621
	.word	.L620-.L621
	.text
.L676:
	li	a5,519
	beq	a1,a5,.L678
	li	a5,786
	beq	a1,a5,.L679
	li	a5,518
	bne	a1,a5,.L599
	lw	a6,0(a2)
	li	a5,4096
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	add	a5,a0,a5
	sw	a6,-932(a5)
	li	a4,3
	bleu	a3,a4,.L1074
.L686:
	li	s1,0
.L1075:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	mv	a0,s1
	lw	s1,100(sp)
	addi	sp,sp,112
	jr	ra
.L646:
	lw	a5,0(s3)
	li	s1,0
	sw	a5,1448(s2)
	j	.L1075
.L648:
	li	a4,4096
	add	a4,s2,a4
	lw	a5,-1796(a4)
	li	a3,11
	addi	a2,a5,-8
	bgtu	a2,a3,.L723
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L1076
.L725:
	li	s1,0
.L729:
	li	a5,28672
	add	a5,s2,a5
	sb	s1,-1836(a5)
	li	s1,0
	j	.L1075
.L649:
	lbu	a4,11(s3)
	lbu	t6,0(s3)
	lbu	t5,1(s3)
	lbu	t4,2(s3)
	lbu	t3,3(s3)
	lbu	t1,4(s3)
	lbu	a7,5(s3)
	lbu	a6,6(s3)
	lbu	a0,7(s3)
	lbu	a1,8(s3)
	lbu	a2,9(s3)
	lbu	a3,10(s3)
	li	a5,4096
	addi	a5,a5,460
	add	a5,s2,a5
	li	s1,4096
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
	add	s1,s2,s1
	lw	a4,464(s1)
	li	a5,1
	sw	a5,416(s1)
	sb	a5,457(s1)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s2)
	bne	a4,zero,.L720
	li	a4,6
	bgtu	a5,a4,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1781
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC101
	call	_printk
	li	s1,0
	j	.L1075
.L650:
	li	a0,4096
	addi	a0,a0,432
	li	a2,24
	mv	a1,s3
	add	a0,s2,a0
	call	memcpy
	li	s1,4096
	add	a5,s2,s1
	li	a4,1
	sw	a4,416(a5)
	sb	a4,429(a5)
	lw	a2,148(s2)
	lw	a3,444(a5)
	beq	a2,zero,.L715
	lw	a5,440(a5)
	li	a2,5
	beq	a5,a2,.L1077
	li	a4,8
	beq	a5,a4,.L1078
.L719:
	sw	zero,200(s2)
.L715:
	li	a5,8
	bne	a3,a5,.L686
.L718:
	li	a5,4096
	add	a5,s2,a5
	li	a4,5
	sw	a4,444(a5)
	li	s1,0
	j	.L1075
.L651:
	lw	a4,0(s3)
	li	a5,4096
	add	a5,s2,a5
	sw	a4,500(a5)
	li	s1,0
	j	.L1075
.L652:
	lbu	a7,0(s3)
	lbu	a6,1(s3)
	lbu	a0,2(s3)
	lbu	a1,3(s3)
	lbu	a2,4(s3)
	lbu	a3,5(s3)
	li	a5,4096
	addi	a5,a5,422
	add	a5,s2,a5
	li	a4,4096
	sb	a7,0(a5)
	sb	a6,1(a5)
	sb	a0,2(a5)
	sb	a1,3(a5)
	sb	a2,4(a5)
	sb	a3,5(a5)
	add	a5,s2,a4
	li	a4,1
	sw	a4,416(a5)
	sb	a4,420(a5)
	li	s1,0
	j	.L1075
.L653:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,2026
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC75
	call	_printk
	li	s1,0
	j	.L1075
.L654:
	lbu	a5,0(s3)
	lbu	t6,1(s3)
	lbu	t5,2(s3)
	lbu	t4,3(s3)
	lbu	t3,4(s3)
	lbu	t1,5(s3)
	lbu	a7,6(s3)
	lbu	a6,7(s3)
	lbu	a0,8(s3)
	lbu	a1,9(s3)
	lbu	a2,10(s3)
	lbu	a3,11(s3)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sb	a5,1436(s2)
	sb	t6,1437(s2)
	sb	t5,1438(s2)
	sb	t4,1439(s2)
	sb	t3,1440(s2)
	sb	t1,1441(s2)
	sb	a7,1442(s2)
	sb	a6,1443(s2)
	sb	a0,1444(s2)
	sb	a1,1445(s2)
	sb	a2,1446(s2)
	sb	a3,1447(s2)
	li	a5,3
	bgtu	a4,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a6,1444(s2)
	lw	a5,1440(s2)
	li	a4,8192
	addi	a4,a4,-1835
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC99
	call	_printk
	li	s1,0
	j	.L1075
.L656:
	lw	a3,0(s3)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	sw	a3,772(s2)
	lw	a3,4(s3)
	sw	a3,776(s2)
	bgtu	a4,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1874
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,776(s2)
	lw	a1,772(s2)
	lla	a0,.LC95
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1075
.L655:
	lw	a3,772(s2)
	li	a4,66
	lw	s1,0(s3)
	li	a5,0
	beq	a3,a4,.L691
	snez	a5,s1
.L691:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sb	a5,782(s2)
	li	a5,2
	bgtu	a4,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-2033
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	mv	a1,s1
	lla	a0,.LC79
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	li	s1,0
	j	.L1075
.L658:
	mv	a1,s3
	mv	a0,s2
	call	h264SetH264Param
	li	s1,0
	j	.L1075
.L657:
	sw	s5,84(sp)
	lw	a3,4(s3)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	li	a4,50
	addi	a5,a3,-1
	lw	a2,0(s5)
	bgtu	a5,a4,.L704
	lw	a5,0(s3)
	addi	a1,a5,-1
	bgtu	a1,a4,.L704
	bgt	a3,a5,.L704
	lw	a5,12(s3)
	addi	a1,a5,-1
	bgtu	a1,a4,.L707
	lw	a1,8(s3)
	addi	a0,a1,-1
	bgtu	a0,a4,.L707
	bgt	a5,a1,.L707
	lw	a5,16(s3)
	addi	a1,a5,-1
	bleu	a1,a4,.L710
	li	a4,6
	bleu	a2,a4,.L1079
.L1044:
	lw	s5,84(sp)
.L688:
	li	s1,-1
	j	.L594
.L659:
	addi	a0,a0,2000
	li	a2,268
	mv	a1,s3
	call	memcpy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bgtu	a4,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a7,264(s3)
	lw	a6,260(s3)
	li	a4,8192
	addi	a4,a4,-1954
	mv	a5,s3
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC88
	call	_printk
	li	s1,0
	j	.L1075
.L661:
	lw	a4,0(a2)
	li	a5,4096
	add	a5,a0,a5
	sw	a4,72(a5)
	beq	a4,zero,.L686
	lw	a4,388(a5)
	lbu	a5,783(a0)
	beq	a4,zero,.L744
	slli	a5,a5,1
	andi	a5,a5,0xff
.L744:
	sb	a5,783(s2)
	li	s1,0
	j	.L1075
.L669:
	lw	a3,0(a2)
	li	a5,12288
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	a3,1652(a0)
	add	a5,a0,a5
	li	a3,1
	sw	a3,-1400(a5)
	li	a5,3
	bgtu	a4,a5,.L686
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a5,852(a0)
	lw	a1,12(a4)
	li	a4,8192
	addi	a4,a4,-1997
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC83
	call	_printk
	li	s1,0
	j	.L1075
.L665:
	lw	a5,0(a2)
	li	s1,4096
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	s1,a0,s1
	sw	a5,-1796(s1)
	li	a5,2
	bgtu	a4,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1829
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,-1796(s1)
	lla	a0,.LC100
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1075
.L673:
	lw	a5,0(a2)
	bgt	a5,zero,.L697
	li	a5,1
.L697:
	li	a4,255
	ble	a5,a4,.L698
	mv	a5,a4
.L698:
	li	a4,12288
	add	a4,s2,a4
	li	s1,4096
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sw	a5,-1392(a4)
	add	s1,s2,s1
	sw	a5,-1600(s1)
	li	a5,2
	bgtu	a3,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-2007
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,-1600(s1)
	lla	a0,.LC82
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1075
.L663:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1080
.L732:
	li	a5,4096
	add	a5,s2,a5
	sw	zero,-1000(a5)
	li	s1,0
	j	.L1075
.L671:
	sw	s5,84(sp)
	lw	a5,0(a2)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	li	a4,180
	lw	s1,0(s5)
	beq	a5,a4,.L912
	bgtu	a5,a4,.L700
	beq	a5,zero,.L699
	li	a4,90
	bne	a5,a4,.L701
	li	a5,1
.L699:
	li	a4,4096
	add	a4,s2,a4
	sw	a5,-1576(a4)
.L702:
	mv	a0,s2
	call	H264RotSwapDims
	li	a5,3
	bleu	s1,a5,.L1081
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L667:
	lw	a4,148(a0)
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	a4,zero,.L714
	lw	a3,0(a2)
	li	a4,2
	sw	a3,200(a0)
	bgtu	a5,a4,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1849
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,200(s2)
	lla	a0,.LC98
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1075
.L675:
	sw	s5,84(sp)
	lw	s3,0(a2)
	li	a4,104857600
	addi	a4,a4,-1024
	addi	a5,s3,-1024
	bleu	a5,a4,.L687
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	li	a5,6
	bgtu	a4,a5,.L1044
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,2040
	mv	a5,s3
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC77
	call	_printk
	li	s1,-1
	j	.L689
.L662:
	li	a0,12288
	addi	a0,a0,-1148
	mv	a1,a2
	add	a0,s2,a0
	li	a2,28
	call	memcpy
	li	s1,12288
	add	a4,s2,s1
	lw	a5,-1148(a4)
	beq	a5,zero,.L733
	lw	a3,-1128(a4)
	ble	a3,zero,.L1082
	lw	a2,-1144(a4)
	li	a3,16777216
	bgeu	a2,a3,.L736
	lw	a4,-1140(a4)
	bgeu	a4,a3,.L736
	li	a4,2
	bgtu	a5,a4,.L1083
.L737:
	li	a5,12288
	add	a5,s2,a5
	lw	a5,-1132(a5)
	li	a4,2
	bleu	a5,a4,.L686
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	li	a4,6
	bleu	a3,a4,.L1084
.L743:
	li	a5,12288
	add	a5,s2,a5
	li	a4,2
	sw	a4,-1132(a5)
	li	s1,-1
	j	.L594
.L670:
	lw	a3,0(a2)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	sw	a3,840(a0)
	bgtu	a4,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1985
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,840(s2)
	lla	a0,.LC85
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1075
.L674:
	sw	s5,84(sp)
	lw	s3,0(a2)
	li	a5,199
	addi	a4,s3,-1
	bleu	a4,a5,.L692
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	li	a5,6
	bgtu	a4,a5,.L1044
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-2025
	mv	a5,s3
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC80
	call	_printk
	li	s1,-1
	j	.L693
.L666:
	lw	a5,0(a2)
	li	s1,4096
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	s1,a0,s1
	sw	a5,-1604(s1)
	li	a5,2
	bgtu	a4,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,2032
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,-1604(s1)
	lla	a0,.LC76
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1075
.L672:
	lw	a5,0(a2)
	li	s1,4096
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	s1,a0,s1
	sw	a5,-380(s1)
	li	a5,2
	bgtu	a4,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1991
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,-380(s1)
	lla	a0,.LC84
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1075
.L664:
	lw	a5,0(a2)
	li	a4,4096
	addi	a3,a4,-1
	add	a5,a5,a3
	li	a2,-4096
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	and	a5,a5,a2
	add	s2,a0,a4
	sw	a5,-980(s2)
	li	a5,2
	bgtu	a3,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1717
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,-980(s2)
	lla	a0,.LC109
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1075
.L668:
	lw	a4,148(a0)
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	a4,zero,.L713
	lw	a3,0(a2)
	li	a4,2
	sw	a3,196(a0)
	bgtu	a5,a4,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1865
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,196(s2)
	lla	a0,.LC96
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1075
.L635:
	lbu	a5,0(a2)
	li	a4,12288
	add	a4,a0,a4
	li	a3,4096
	sb	a5,-2039(a4)
	add	a3,a0,a3
	lw	a4,-1556(a3)
	li	a2,-16384
	seqz	a5,a5
	addi	a2,a2,-1
	slli	a5,a5,14
	and	a4,a4,a2
	or	a5,a4,a5
	sw	a5,-1556(a3)
	li	s1,0
	j	.L1075
.L639:
	lbu	a4,0(a2)
	li	a5,4096
	add	a5,a0,a5
	sb	a4,818(a5)
	beq	a4,zero,.L686
	lw	a4,4(a2)
	li	s1,0
	sw	a4,824(a5)
	lw	a4,8(a2)
	sw	a4,828(a5)
	lw	a4,12(a2)
	sw	a4,836(a5)
	lw	a4,16(a2)
	sw	a4,832(a5)
	j	.L1075
.L640:
	lbu	a4,0(a2)
	li	a5,4096
	add	a5,a0,a5
	sb	a4,816(a5)
	li	s1,0
	j	.L1075
.L641:
	lbu	a4,0(a2)
	li	a5,4096
	add	a5,a0,a5
	sb	a4,788(a5)
	lw	a4,4(a2)
	li	s1,0
	sw	a4,792(a5)
	lw	a4,8(a2)
	sw	a4,796(a5)
	j	.L1075
.L642:
	lbu	a4,0(a2)
	beq	a4,zero,.L686
	li	a5,4096
	add	a5,a0,a5
	lbu	a3,516(a5)
	bne	a3,zero,.L745
	lbu	a3,864(a5)
	bne	a3,zero,.L745
	sb	a4,801(a5)
	sb	a4,800(a5)
	lw	a4,4(a2)
	li	s1,0
	sw	a4,804(a5)
	lw	a4,8(a2)
	sw	a4,808(a5)
	j	.L1075
.L637:
	sw	s5,84(sp)
	sw	s4,88(sp)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	s4,0(s5)
	beq	a2,zero,.L752
	li	a0,12288
	addi	a0,a0,-1264
	mv	a1,a2
	add	a0,s2,a0
	li	a2,116
	li	s1,12288
	call	memcpy
	add	s1,s2,s1
	lw	a5,-1184(s1)
	lw	a4,-1180(s1)
	li	s3,2
	addi	a5,a5,1
	addi	a4,a4,1
	mul	a5,a5,a4
	sw	a5,-1176(s1)
	bleu	s4,s3,.L1085
.L761:
	li	s1,12288
	add	s1,s2,s1
	lbu	a5,-1166(s1)
	beq	a5,zero,.L1038
	lw	a5,0(s5)
	li	s3,2
	bleu	a5,s3,.L1086
.L904:
	li	s1,12288
	add	s1,s2,s1
	lbu	a5,-1172(s1)
	beq	a5,zero,.L1039
	lw	a5,0(s5)
	li	s3,2
	bleu	a5,s3,.L1087
	lw	s4,88(sp)
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L638:
	lbu	a5,0(a2)
	li	a4,12288
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	add	a4,a0,a4
	sb	a5,-2040(a4)
	li	a4,3
	bgtu	a3,a4,.L686
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,8192
	addi	a4,a4,-1589
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC117
	call	_printk
	li	s1,0
	j	.L1075
.L643:
	li	a0,4096
	addi	a0,a0,1664
	mv	a1,a2
	add	a0,s2,a0
	li	a2,16
	sw	s4,88(sp)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	call	memcpy
	lw	a5,0(s3)
	li	s1,2
	li	s4,4096
	bleu	a5,s1,.L1088
.L748:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,1672(a5)
	bne	a4,zero,.L750
	li	a4,1000
	sw	a4,1672(a5)
.L750:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,1676(a5)
	bne	a4,zero,.L751
	li	a4,1000
	sw	a4,1676(a5)
.L751:
	li	a5,4096
	add	a5,s2,a5
	lbu	a5,1664(a5)
	bne	a5,zero,.L1089
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L645:
	lw	a4,0(a2)
	li	a5,4096
	add	a5,a0,a5
	sw	a4,512(a5)
	li	s1,0
	j	.L1075
.L644:
	sw	s5,84(sp)
	lw	a5,0(a2)
	li	a4,4096
	add	a4,a0,a4
	sw	a5,1680(a4)
	li	a6,16
	bleu	a5,a6,.L914
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s5)
	li	a4,6
	bgtu	a3,a4,.L1044
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,8192
	addi	a4,a4,-1494
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC134
	call	_printk
	li	s1,-1
	j	.L766
.L614:
	li	s1,16384
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	add	s1,s4,s1
	lw	a0,2044(s1)
	li	a5,20480
	add	a5,s4,a5
	lw	s7,-2012(a5)
	beq	a0,zero,.L1090
	lw	s6,1924(a0)
	lw	s5,1928(a0)
.L890:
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
	beq	a2,a3,.L1091
	li	a3,200
	bleu	a5,a3,.L895
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,5
	bleu	a2,a3,.L1092
.L896:
	li	a5,16384
	sw	s6,1924(a4)
	add	a5,s4,a5
	lw	a4,2044(a5)
.L895:
	lw	a5,1928(a4)
	li	a3,200
	bleu	a5,a3,.L893
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,5
	bleu	a2,a3,.L1093
	sw	s5,1928(a4)
.L893:
	beq	s7,zero,.L898
	lw	a5,120(s7)
	beq	a5,zero,.L1094
.L899:
	li	s1,16384
	add	s1,s4,s1
	lw	a5,2044(s1)
	li	a1,16384
	addi	a1,a1,1308
	sw	a5,1580(s7)
	mv	a0,s7
	add	a1,s4,a1
	mv	a2,s3
	call	IspSetGdcConfig
	lw	a5,2044(s1)
	li	a3,4096
	li	a4,1
	add	a5,a5,a3
	sw	a4,-1124(a5)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	li	s1,0
	j	.L1075
.L611:
	lbu	a4,1(s3)
	li	a5,16384
	add	a5,s2,a5
	sb	a4,192(a5)
	lbu	a4,0(s3)
	li	s1,0
	sb	a4,193(a5)
	lw	s4,88(sp)
	j	.L1075
.L609:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	s3,zero,.L1095
	li	a4,2
	bleu	a5,a4,.L1096
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L608:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	s3,zero,.L1097
	li	a4,2
	bleu	a5,a4,.L1098
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L613:
	lw	a4,0(s3)
	li	a5,12288
	add	a5,s2,a5
	sw	a4,-1548(a5)
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L612:
	lw	a5,0(s3)
	li	a4,12288
	add	a4,s2,a4
	sw	a5,-1384(a4)
	li	a4,3
	bleu	a5,a4,.L1033
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L1099
.L712:
	li	a5,12288
	add	a5,s2,a5
	li	a4,3
	sw	a4,-1384(a5)
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L603:
	beq	s3,zero,.L888
	li	a0,16384
	addi	a0,a0,728
	add	a0,s4,a0
	mv	a1,s3
	li	a2,264
	call	memcpy
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L602:
	li	a5,20480
	add	a5,s4,a5
	lw	a0,-2012(a5)
	li	a1,16384
	addi	a1,a1,1308
	add	a1,s4,a1
	mv	a2,s3
	call	IspSetEisParam
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L607:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	s3,zero,.L1100
	li	a4,2
	bleu	a5,a4,.L1101
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L606:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	s3,zero,.L1102
	li	a4,2
	bleu	a5,a4,.L1103
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L618:
	lw	a5,0(s3)
	li	a4,1
	beq	a5,a4,.L1104
.L795:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L1105
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L617:
	lw	a4,4(s3)
	li	a5,12288
	add	a5,s2,a5
	sw	a4,-1560(a5)
	lw	a3,0(s3)
	li	a4,15
	sw	a3,-1556(a5)
	lw	a5,8(s3)
	bleu	a5,a4,.L797
	li	a5,7
.L797:
	li	s1,12288
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	s1,s2,s1
	sw	a5,-1552(s1)
	li	a5,2
	bleu	a4,a5,.L1106
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L610:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	s3,zero,.L1107
	li	a4,2
	bleu	a5,a4,.L1108
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L600:
	li	a5,20480
	add	a5,s4,a5
	sw	s6,80(sp)
	sw	s7,76(sp)
	lw	s1,-2012(a5)
	li	s7,4096
	call	ktime_get
	add	s6,s1,s7
	lw	a3,-1468(s6)
	mv	s4,a0
	mv	s2,a1
	lw	a4,0(a3)
	lw	a5,116(a4)
	lw	a4,100(a4)
	addi	a5,a5,1
	bge	a4,a5,.L900
	mv	a2,s3
	mv	a0,a3
	li	a1,16
	call	EIS_Cal_HMat
	lw	a5,-1468(s6)
	lw	s4,88(sp)
	lw	s6,80(sp)
	lw	a5,0(a5)
	lw	s7,76(sp)
	lw	s1,100(a5)
	j	.L594
.L619:
	lw	a5,0(s3)
	li	a4,12288
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	add	a4,s2,a4
	sw	a5,-1608(a4)
	li	a4,3
	bleu	a3,a4,.L1109
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L605:
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	beq	s3,zero,.L1110
	li	a4,2
	bleu	a5,a4,.L1111
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L616:
	li	a2,20
	mv	a1,s3
	addi	a0,s2,1788
	call	memcpy
	lw	a5,1788(s2)
	bne	a5,zero,.L798
	li	a5,4096
	add	a5,s2,a5
	lw	a5,-1592(a5)
	sw	a5,1788(s2)
.L798:
	lw	a5,1792(s2)
	bne	a5,zero,.L799
	li	a5,20
	sw	a5,1792(s2)
.L800:
	lw	a5,1796(s2)
	ble	a5,zero,.L1112
	li	a4,20
	ble	a5,a4,.L802
	li	a5,10
	sw	a5,1796(s2)
.L802:
	lw	a5,1804(s2)
	li	a4,49
	lw	a2,1800(s2)
	addi	a3,a5,-1
	bleu	a3,a4,.L803
	li	a5,10
	sw	a5,1804(s2)
	ble	a2,zero,.L804
.L805:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L1113
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L615:
	lw	a5,4(s3)
	ble	a5,zero,.L1114
.L825:
	lw	s1,8(s3)
	beq	s1,zero,.L827
	li	a5,4096
	sw	s5,84(sp)
	add	a5,s2,a5
	lw	a4,-1684(a5)
	lw	a5,12(s3)
	li	a3,1
	srli	a4,a4,5
	ble	a5,a3,.L828
	li	s1,0
	bleu	a5,a4,.L829
.L828:
	li	a3,2
	bge	a5,a3,.L830
	mv	a5,a3
.L830:
	bltu	a5,a4,.L831
	mv	a5,a4
.L831:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sw	a5,12(s3)
	li	a4,5
	bleu	a3,a4,.L832
	li	s1,-1
.L829:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-1680(a5)
	lw	a5,16(s3)
	li	a3,1
	srli	a4,a4,5
	ble	a5,a3,.L834
	bleu	a5,a4,.L835
.L834:
	li	a3,2
	bge	a5,a3,.L836
	mv	a5,a3
.L836:
	bltu	a5,a4,.L837
	mv	a5,a4
.L837:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sw	a5,16(s3)
	li	a4,5
	bleu	a3,a4,.L838
	li	s1,-1
.L835:
	lw	a4,32(s3)
	li	a5,511
	bleu	a4,a5,.L841
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,20
	sw	a5,32(s3)
	li	a4,5
	bleu	a3,a4,.L1115
.L841:
	lw	a4,36(s3)
	li	a5,255
	bleu	a4,a5,.L844
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,10
	sw	a5,36(s3)
	li	a4,5
	bleu	a3,a4,.L1116
.L844:
	lw	s5,44(s3)
	mv	a1,zero
	mv	a0,s5
	call	__ltsf2
	blt	a0,zero,.L846
	lw	a1,.LC4
	mv	a0,s5
	call	__gtsf2
	ble	a0,zero,.L847
.L846:
	lw	a3,.LC164
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	sw	a3,44(s3)
	bleu	a4,a5,.L1117
.L847:
	lw	s5,48(s3)
	mv	a1,zero
	mv	a0,s5
	call	__ltsf2
	blt	a0,zero,.L849
	lw	a1,.LC4
	mv	a0,s5
	call	__gtsf2
	ble	a0,zero,.L850
.L849:
	lw	a3,.LC74
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	sw	a3,48(s3)
	bleu	a4,a5,.L1118
.L850:
	lw	s5,52(s3)
	mv	a1,zero
	mv	a0,s5
	call	__ltsf2
	blt	a0,zero,.L852
	lw	a1,.LC4
	mv	a0,s5
	call	__gtsf2
	ble	a0,zero,.L853
.L852:
	lw	a3,.LC169
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	sw	a3,52(s3)
	bleu	a4,a5,.L1119
.L853:
	lw	a4,40(s3)
	li	a5,15
	bleu	a4,a5,.L856
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	zero,40(s3)
	li	a5,5
	bleu	a4,a5,.L1120
.L856:
	lw	a5,24(s3)
	beq	a5,zero,.L858
	li	a5,20480
	add	a5,s4,a5
	lw	a5,-1920(a5)
	beq	a5,zero,.L1071
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	sw	zero,24(s3)
	li	a5,5
	bleu	a4,a5,.L1121
.L858:
	lw	a5,20(s3)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	beq	a5,zero,.L860
.L1071:
	lw	s5,84(sp)
.L827:
	li	a0,12288
	addi	a0,a0,-1320
	mv	a1,s3
	add	a0,s2,a0
	li	a2,56
	call	memcpy
	lw	s4,88(sp)
	j	.L594
.L604:
	lw	a4,0(s3)
	li	a5,12288
	add	a5,s2,a5
	sw	a4,-1544(a5)
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L620:
	lw	a4,0(s3)
	li	a5,4096
	add	a5,s2,a5
	sw	a4,-1700(a5)
	li	s1,0
	j	.L1075
.L634:
	lw	a4,0(s3)
	li	a5,4096
	add	a5,s2,a5
	sw	a4,104(a5)
	li	s1,0
	j	.L1075
.L622:
	beq	s3,zero,.L823
	li	a0,16384
	addi	a0,a0,-480
	mv	a1,s3
	add	a0,s2,a0
	li	a2,360
	call	memcpy
	li	s1,0
	j	.L1075
.L623:
	beq	s3,zero,.L815
	lw	a4,0(s3)
	li	a5,12288
	add	a5,s2,a5
	sw	a4,-976(a5)
	lw	a3,4(s3)
	sw	a3,-972(a5)
	beq	a4,zero,.L686
	li	a5,20
	ble	a3,a5,.L686
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1122
.L816:
	li	a5,12288
	add	a5,s2,a5
	li	a4,20
	sw	a4,-972(a5)
	li	s1,-1
	j	.L594
.L630:
	li	a5,12288
	add	a5,s2,a5
	lw	a4,-1612(a5)
	lw	a5,0(s3)
	bne	a4,zero,.L1123
	beq	a5,zero,.L770
	lw	a4,1424(s2)
	addi	a4,a4,-12
	sw	a4,1424(s2)
.L770:
	li	a4,12288
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	add	a4,s2,a4
	sw	a5,-1612(a4)
	li	a4,3
	bgtu	a3,a4,.L686
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,8192
	addi	a4,a4,-1454
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC136
	call	_printk
	li	s1,0
	j	.L1075
.L631:
	lw	a4,0(s3)
	li	a5,12288
	add	a5,s2,a5
	sw	a4,-1628(a5)
	li	s1,0
	j	.L1075
.L626:
	beq	s3,zero,.L807
	li	a0,24576
	addi	a0,a0,376
	li	a2,1292
	mv	a1,s3
	add	a0,s2,a0
	call	memcpy
	li	s1,24576
	addi	a1,s1,1520
	addi	a0,s1,1384
	li	a2,136
	add	a1,s2,a1
	add	a0,s2,a0
	call	memcpy
	li	a0,20480
	addi	a0,a0,760
	add	a0,s2,a0
	call	clipVbrOptParamRange
	lw	a0,12(s3)
	add	s1,s2,s1
	call	__floatunsisf
	lw	a1,.LC13
	call	__mulsf3
	lw	a1,.LC13
	call	__mulsf3
	sw	a0,-624(s1)
	li	s1,0
	j	.L1075
.L627:
	sw	s4,88(sp)
	li	s4,28672
	addi	s4,s4,-1780
	add	s4,s2,s4
	mv	a0,s4
	sw	s5,84(sp)
	call	mutex_lock
	lw	a5,0(s3)
	li	s5,28672
	bne	a5,zero,.L862
	add	s5,s2,s5
	sw	zero,-1796(s5)
.L863:
	mv	a0,s4
	call	mutex_unlock
	lw	s4,88(sp)
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L628:
	lw	a5,0(s3)
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,3
	sw	a5,788(s2)
	bgtu	a3,a4,.L686
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,8192
	addi	a4,a4,-1903
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC93
	call	_printk
	li	s1,0
	j	.L1075
.L632:
	li	a0,24576
	addi	a0,a0,1928
	mv	a1,s3
	add	a0,s2,a0
	li	a2,280
	call	memcpy
	li	s1,0
	j	.L1075
.L624:
	beq	s3,zero,.L809
	li	a0,12288
	addi	a0,a0,-1120
	li	a2,138
	mv	a1,s3
	add	a0,s2,a0
	call	memcpy
	li	s1,12288
	add	a5,s2,s1
	lbu	a4,-1016(a5)
	li	a3,10
	mv	a2,a4
	bleu	a4,a3,.L810
	mv	a2,a3
.L810:
	li	a3,12288
	sb	a2,-1016(a5)
	add	a3,s2,a3
	lbu	a4,-1022(a3)
	mv	a5,a4
	bne	a4,zero,.L811
	li	a5,1
.L811:
	andi	a2,a5,0xff
	li	a4,16
	bleu	a2,a4,.L812
	mv	a5,a4
.L812:
	li	a4,12288
	sb	a5,-1022(a3)
	add	a4,s2,a4
	lbu	a3,-1021(a4)
	mv	a5,a3
	bne	a3,zero,.L813
	li	a5,1
.L813:
	andi	a2,a5,0xff
	li	a3,16
	bleu	a2,a3,.L814
	mv	a5,a3
.L814:
	sb	a5,-1021(a4)
	li	s1,0
	j	.L1075
.L625:
	lw	a4,0(s3)
	li	a5,12288
	add	a5,s2,a5
	sw	a4,-1568(a5)
	li	s1,0
	j	.L1075
.L629:
	li	a0,12288
	addi	a0,a0,-1600
	mv	a1,s3
	add	a0,s2,a0
	li	a2,20
	sw	s4,88(sp)
	li	s1,12288
	sw	s5,84(sp)
	call	memcpy
	add	a4,s2,s1
	lw	s1,-1596(a4)
	lw	s3,-1592(a4)
	lw	s4,-1600(a4)
	addi	s1,s1,15
	addi	s3,s3,15
	li	a5,2
	andi	s1,s1,-16
	andi	s3,s3,-16
	bgtu	s4,a5,.L1124
	li	a5,1
	sw	a5,-1604(a4)
	sw	a5,1732(s2)
	li	a2,4096
	sw	a5,-1616(a4)
	add	a2,s2,a2
	sb	a5,801(a2)
	sb	a5,1004(a2)
	lw	a0,-1584(a4)
	sw	a5,-1728(a2)
	mv	a4,a5
	slli	a3,a0,1
	sw	a3,-1600(a2)
	bne	s4,a5,.L774
	li	a4,10
.L774:
	li	a2,10
	li	a5,12288
	sw	a4,1796(s2)
	add	a5,s2,a5
	sw	a2,1800(s2)
	sw	a2,1804(s2)
	lw	a1,-1588(a5)
	li	a5,3145728
	li	a4,36
	blt	a1,a5,.L775
	li	a4,5242880
	slt	a4,a1,a4
	neg	a4,a4
	andi	a4,a4,5
	addi	a4,a4,25
.L775:
	li	a5,12288
	addi	a2,s4,-1
	add	a5,s2,a5
	snez	a2,a2
	li	a6,45
	li	t3,37
	li	t1,2
	li	a7,1
	sw	a2,-1324(a5)
	sw	a4,-1340(a5)
	sw	a4,-1332(a5)
	sw	zero,-1148(a5)
	sw	t3,-1328(a5)
	sw	t1,-1132(a5)
	sw	a7,-1128(a5)
	sw	a6,-1344(a5)
	sw	a6,-1336(a5)
	mv	a2,zero
	beq	s4,zero,.L776
	lw	a2,.LC72
.L776:
	div	a3,a3,a0
	li	a4,12288
	add	a4,s2,a4
	li	a5,4096
	sw	a2,-1124(a4)
	addi	a5,a5,-257
	mul	a0,a3,a1
	bgt	s1,a5,.L777
	li	a5,4096
	addi	a5,a5,-1537
	bgt	s1,a5,.L919
	li	a5,4096
	addi	a5,a5,-1793
	bgt	s1,a5,.L920
	li	a5,1919
	ble	s1,a5,.L1125
	sw	s6,80(sp)
	li	s5,3
.L778:
	li	a5,5001216
	addi	a5,a5,-1217
	ble	a1,a5,.L908
	slli	s5,s5,4
	lla	s6,.LANCHOR0
	add	s6,s6,s5
	call	__floatunsisf
	lw	a1,420(s6)
	call	__mulsf3
	call	__fixunssfsi
	mv	s5,a0
	call	__floatunsisf
	lw	a1,500(s6)
	call	__mulsf3
	call	__fixunssfsi
	lw	s6,80(sp)
.L906:
	li	a3,274878464
	addi	a3,a3,-557
	mulh	a3,s1,a3
	srai	s1,s1,31
	srai	a3,a3,6
	sub	a3,a3,s1
	andi	a3,a3,0xff
.L781:
	li	a5,16384
	addi	a5,a5,-385
	li	a4,16
	bgt	s3,a5,.L782
	li	a5,999
	li	a4,1
	ble	s3,a5,.L782
	li	a4,274878464
	addi	a4,a4,-557
	mulh	a4,s3,a4
	srai	s3,s3,31
	srai	a4,a4,6
	sub	a4,a4,s3
	andi	a4,a4,0xff
.L782:
	li	a5,1
	beq	s4,a5,.L928
	lw	a1,.LC74
	li	a6,3
.L783:
	li	a5,12288
	add	a5,s2,a5
	li	a2,24576
	sw	s5,-1144(a5)
	sb	a4,-1021(a5)
	sw	a0,-1140(a5)
	sh	zero,-1006(a5)
	sb	zero,-1019(a5)
	sh	zero,-1018(a5)
	sb	zero,-1016(a5)
	sb	a3,-1022(a5)
	add	a4,s2,a2
	sw	zero,1244(a4)
	li	a4,4096
	sw	a6,1468(s2)
	add	a4,s2,a4
	sw	a1,1008(a4)
	li	a4,3
	sw	a4,-1384(a5)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
.L784:
	mv	a0,s2
	call	VbrCtxParamInit
	lw	a5,1732(s2)
	li	a4,2
	addi	a3,a5,-1
	bleu	a3,a4,.L789
	addi	a5,a5,-5
	li	a4,1
	bleu	a5,a4,.L789
	li	a5,24576
	add	a5,s2,a5
	lw	a5,1824(a5)
	bne	a5,zero,.L791
	li	s1,20480
	addi	s1,s1,760
	add	s1,s2,s1
	mv	a0,s1
	call	SetAdaptQpLitDefaultParam
	mv	a0,s1
	call	SetCbrDefalutAdvanceParam
.L793:
	lw	a4,0(s5)
	li	a5,3
	bleu	a4,a5,.L1126
	lw	s4,88(sp)
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L633:
	lw	a4,0(s3)
	li	a5,4096
	add	a5,s2,a5
	sb	a4,817(a5)
	li	s1,0
	j	.L1075
.L1078:
	bne	a3,a2,.L719
	li	a5,2
	sw	a5,200(s2)
	li	s1,0
	j	.L1075
.L679:
	li	a0,4096
	addi	a0,a0,476
	mv	a1,a2
	add	a0,s2,a0
	li	a2,24
	call	memcpy
	li	s1,4096
	add	a5,s2,s1
	li	a4,1
	sw	a4,416(a5)
	sb	a4,475(a5)
	li	s1,0
	j	.L1075
.L678:
	lw	a4,0(a2)
	li	a5,4096
	add	a5,a0,a5
	sw	a4,504(a5)
	li	s1,0
	j	.L1075
.L704:
	li	a5,6
	bgtu	a2,a5,.L1044
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a6,0(s3)
	li	a4,8192
	mv	a5,a3
	addi	a4,a4,-1939
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC89
	call	_printk
	li	s1,-1
	j	.L709
.L789:
	li	a5,24576
	add	a5,s2,a5
	li	a4,1
	sw	a4,1824(a5)
.L791:
	li	a0,20480
	addi	a0,a0,760
	add	a0,s2,a0
	call	VbrOptSetDefault
	j	.L793
.L803:
	ble	a2,zero,.L804
	li	a4,20
	ble	a5,a4,.L805
.L804:
	li	a5,10
	sw	a5,1800(s2)
	j	.L805
.L799:
	li	a4,31
	bleu	a5,a4,.L800
	sw	a4,1792(s2)
	j	.L800
.L720:
	li	s3,2
	bleu	a5,s3,.L1127
	lw	a4,460(s1)
	bne	a4,zero,.L686
.L903:
	li	a4,6
	bgtu	a5,a4,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1771
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC103
	call	_printk
	li	s1,0
	j	.L1075
.L1033:
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L733:
	lw	a3,-1144(a4)
	li	a5,16777216
	bgeu	a3,a5,.L736
	lw	a4,-1140(a4)
	bltu	a4,a5,.L737
.L736:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1128
.L739:
	li	a4,12288
	add	a4,s2,a4
	lw	a3,-1144(a4)
	li	a5,16777216
	bltu	a3,a5,.L740
	addi	a3,a5,-1
.L740:
	li	a5,12288
	sw	a3,-1144(a4)
	add	a5,s2,a5
	lw	a4,-1140(a5)
	li	a3,16777216
	bltu	a4,a3,.L741
	addi	a4,a3,-1
.L741:
	sw	a4,-1140(a5)
	li	s1,-1
	j	.L594
.L687:
	li	a5,12288
	add	a5,a0,a5
	mv	s1,a1
	sw	s3,-1408(a5)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
.L689:
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L1129
.L1045:
	lw	s5,84(sp)
	j	.L594
.L692:
	li	a4,1000
	mul	a4,s3,a4
	li	a3,12288
	add	a3,a0,a3
	li	a5,4096
	add	a5,a0,a5
	sw	a4,-1404(a3)
	lw	a3,-1588(a5)
	bgt	a3,zero,.L695
	sw	a4,-1588(a5)
.L695:
	li	s1,0
	lla	s5,CDC_GLOBAL_LOG_LEVEL
.L693:
	lw	a4,0(s5)
	li	a5,2
	bgtu	a4,a5,.L1045
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-2016
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	mv	a1,s3
	lla	a0,.LC81
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s5,84(sp)
	j	.L594
.L900:
	mv	a0,a3
	mv	a2,s3
	li	a1,16
	sw	s5,84(sp)
	sw	s8,72(sp)
	call	EIS_Cal_HMat
	lw	a5,-1436(s6)
	lw	a4,-1468(s6)
	li	a2,0
	addi	a5,a5,660
	lw	a4,0(a4)
	slli	a5,a5,2
	add	a5,s1,a5
	lw	s8,8(a5)
	lw	a3,260(a4)
	li	a1,0
	mv	a0,s8
	call	GDC_InitLUT
	lw	a4,1620(s3)
	li	a5,8192
	li	a0,4096
	add	a5,s8,a5
	addi	a0,a0,-1424
	sw	a4,-1968(a5)
	add	a0,s1,a0
	call	down
	lw	a4,1580(s1)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a1,0(s5)
	add	a4,a4,s7
	lw	a3,-1116(a4)
	add	a5,s8,s7
	li	a2,2
	addi	a3,a3,1
	sw	a3,-1116(a4)
	lw	a4,1580(s1)
	add	a4,a4,s7
	lw	a4,-1116(a4)
	sw	a4,-1116(a5)
	bleu	a1,a2,.L1130
.L901:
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
	bleu	a4,a5,.L1131
.L1070:
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	j	.L594
.L723:
	lbu	s1,0(s3)
	beq	s1,zero,.L725
	li	a3,28672
	add	a3,s2,a3
	lw	a3,-1868(a3)
	bne	a3,zero,.L729
	lw	a2,-1816(a4)
	lw	a4,-1812(a4)
	li	a3,1
	addi	a2,a2,31
	addi	a4,a4,127
	andi	a2,a2,-32
	andi	a4,a4,-128
	mul	a2,a2,a4
	bleu	a2,a3,.L1132
	sw	s4,88(sp)
	addi	a5,a5,-4
	li	a4,3
	bleu	a5,a4,.L730
	srli	a2,a2,1
.L730:
	li	a1,4096
	li	a0,28672
	addi	a1,a1,-392
	addi	a0,a0,-1888
	add	a1,s2,a1
	add	a0,s2,a0
	lla	a7,.LC107
	li	a6,0
	li	a5,0
	li	a4,0
	li	a3,0
	li	s4,4096
	li	s3,28672
	call	PallocOneIonBuf
	beq	a0,zero,.L731
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1133
	lw	s4,88(sp)
	j	.L725
.L1124:
	addi	a5,s4,-3
	li	a3,3
	bgtu	a5,a3,.L1134
	li	a5,1
	sw	a5,-1604(a4)
	sw	zero,1732(s2)
	li	a5,4096
	sw	zero,-1616(a4)
	add	a5,s2,a5
	sb	zero,801(a5)
	sb	zero,1004(a5)
	lw	a2,-1584(a4)
	li	a3,24576
	add	a3,s2,a3
	sw	a2,-1600(a5)
	sb	zero,1096(a3)
	li	a3,4
	sw	a3,-1728(a5)
	lw	a5,-1588(a4)
	li	a3,45
	li	a2,35
	sw	a3,-1344(a4)
	sw	a3,-1336(a4)
	sw	zero,-1324(a4)
	sw	a2,-1328(a4)
	li	a3,3145728
	li	a4,36
	blt	a5,a3,.L785
	li	a4,5242880
	slt	a5,a5,a4
	neg	a5,a5
	andi	a4,a5,5
	addi	a4,a4,25
.L785:
	li	a5,12288
	add	a5,s2,a5
	li	a3,4096
	sw	a4,-1340(a5)
	sw	a4,-1332(a5)
	li	a1,2
	mv	a4,zero
	li	a2,1
	sw	a4,-1124(a5)
	sw	zero,-1148(a5)
	sw	a1,-1132(a5)
	sw	a2,-1128(a5)
	add	a5,s2,a3
	lw	a4,-1684(a5)
	addi	a5,a3,-257
	bgtu	a4,a5,.L931
	addi	a5,a3,-1537
	bgtu	a4,a5,.L932
	addi	a5,a3,-1793
	bgtu	a4,a5,.L933
	li	a5,1919
	bgtu	a4,a5,.L934
	li	a2,1228800
	li	a4,409600
.L786:
	li	a5,12288
	add	a5,s2,a5
	li	a3,16384
	sw	a4,-1140(a5)
	sw	a2,-1144(a5)
	sb	zero,-1019(a5)
	sh	zero,-1018(a5)
	addi	a4,a3,-385
	li	a5,16
	bgt	s1,a4,.L787
	li	a4,999
	li	a5,1
	ble	s1,a4,.L787
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,s1,a5
	srai	s1,s1,31
	srai	a5,a5,6
	sub	a5,a5,s1
	andi	a5,a5,0xff
.L787:
	li	a3,12288
	add	a3,s2,a3
	li	a4,16384
	sb	a5,-1022(a3)
	addi	a4,a4,-385
	li	a5,16
	bgt	s3,a4,.L788
	li	a4,999
	li	a5,1
	ble	s3,a4,.L788
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,s3,a5
	srai	s3,s3,31
	srai	a5,a5,6
	sub	a5,a5,s3
	andi	a5,a5,0xff
.L788:
	li	a4,12288
	add	a4,s2,a4
	li	a2,1
	li	a3,24576
	sb	a5,-1021(a4)
	sw	a2,-1384(a4)
	add	a5,s2,a3
	li	a4,2
	sw	a4,1244(a5)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	j	.L784
.L862:
	sw	s6,80(sp)
	sw	s7,76(sp)
	li	a6,6
	lw	s1,4(s3)
	bgtu	a5,a6,.L864
	add	s5,s2,s5
	lw	a4,-1796(s5)
	lw	s6,-1792(s5)
	bleu	a5,a4,.L866
	sw	s8,72(sp)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
.L865:
	beq	s6,zero,.L868
	mv	a0,s6
	call	kfree
	li	a5,28672
	add	a5,s2,a5
	sw	zero,-1792(a5)
	lw	a5,0(s3)
.L868:
	li	a1,4096
	slli	a0,a5,4
	addi	a1,a1,-576
	li	s7,28672
	call	__kmalloc
	add	s7,s2,s7
	sw	a0,-1792(s7)
	lw	s8,0(s5)
	mv	s6,a0
	beq	a0,zero,.L1135
	lw	s5,0(s3)
	li	a1,0
	slli	a2,s5,4
	call	memset
	li	a5,2
	bleu	s8,a5,.L1136
.L871:
	beq	s5,zero,.L872
	lw	s8,72(sp)
.L866:
	mv	a5,s1
	li	a2,0
	li	a1,0
	li	a0,0
.L874:
	lw	a4,0(a5)
	beq	a4,zero,.L873
	lw	a4,8(a5)
	beq	a4,zero,.L873
	slli	a3,a1,4
	add	a3,s6,a3
	sw	a4,4(a3)
	sw	a4,8(a3)
	lw	a6,12(a5)
	add	a0,a0,a4
	addi	a1,a1,1
	sw	a6,12(a3)
.L873:
	lw	a4,0(s3)
	addi	a2,a2,1
	addi	a5,a5,16
	bgtu	a4,a2,.L874
	li	s5,28672
	add	s5,s2,s5
	lw	a5,-1788(s5)
	sw	a1,-1796(s5)
	bleu	a0,a5,.L876
	lw	a5,-1784(s5)
	sw	a0,-1788(s5)
	beq	a5,zero,.L878
	mv	a0,a5
	call	kfree
	lw	a0,-1788(s5)
	sw	zero,-1784(s5)
.L878:
	li	a1,4096
	addi	a1,a1,-576
	li	s5,28672
	call	__kmalloc
	add	s5,s2,s5
	sw	a0,-1784(s5)
	lw	s7,CDC_GLOBAL_LOG_LEVEL
	beq	a0,zero,.L1137
	lw	a2,-1788(s5)
	li	a1,0
	call	memset
	li	a5,2
	bleu	s7,a5,.L1138
.L876:
	lw	a4,0(s3)
	li	s5,28672
	add	s5,s2,s5
	li	s7,0
	li	s2,0
	bne	a4,zero,.L885
	j	.L1072
.L1139:
	lw	a5,-1784(s5)
	sw	a5,0(s6)
	lw	a0,0(a4)
.L884:
	lw	a2,8(a4)
	lw	a1,0(s1)
	addi	s7,s7,1
	call	memcpy
	lw	a4,0(s3)
.L882:
	addi	s2,s2,1
	addi	s1,s1,16
	bleu	a4,s2,.L1072
.L885:
	lw	a5,0(s1)
	beq	a5,zero,.L882
	lw	a5,8(s1)
	beq	a5,zero,.L882
	slli	a5,s7,4
	add	a4,s6,a5
	beq	s7,zero,.L1139
	add	a5,s6,a5
	lw	a0,-16(a5)
	lw	a5,-8(a5)
	add	a0,a0,a5
	sw	a0,0(a4)
	j	.L884
.L1072:
	lw	s6,80(sp)
	lw	s7,76(sp)
	j	.L863
.L914:
	li	s1,0
	lla	s5,CDC_GLOBAL_LOG_LEVEL
.L766:
	lw	a4,0(s5)
	li	a5,2
	bgtu	a4,a5,.L1045
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1489
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	li	a5,4096
	add	a5,s2,a5
	lw	a1,1680(a5)
	lla	a0,.LC135
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s5,84(sp)
	j	.L594
.L1121:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1197
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC173
	call	_printk
	lw	a5,20(s3)
	bne	a5,zero,.L1071
	lw	a5,24(s3)
	bne	a5,zero,.L1071
.L860:
	li	a5,20480
	add	a5,s4,a5
	lw	a4,-1920(a5)
	lw	a5,0(s5)
	beq	a4,zero,.L861
	li	a4,1
	sw	a4,20(s3)
	li	a4,5
	bgtu	a5,a4,.L1071
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1192
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC174
	call	_printk
	lw	s5,84(sp)
	j	.L827
.L1123:
	bne	a5,zero,.L770
	lw	a4,1424(s2)
	addi	a4,a4,12
	sw	a4,1424(s2)
	j	.L770
.L752:
	li	a5,5
	bleu	s4,a5,.L1140
	lw	s4,88(sp)
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L823:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1251
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC158
	call	_printk
	li	s1,0
	j	.L1075
.L1112:
	li	a5,5
	sw	a5,1796(s2)
	j	.L802
.L1114:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,1
	sw	a5,4(s3)
	li	a5,3
	bgtu	a4,a5,.L825
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,8192
	addi	a4,a4,-1236
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC159
	call	_printk
	j	.L825
.L745:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L686
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1629
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC116
	call	_printk
	li	s1,0
	j	.L1075
.L1091:
	li	a3,100
	beq	a5,a3,.L1141
.L892:
	li	a3,100
	li	a5,16384
	sw	a3,1924(a4)
	add	a5,s4,a5
	lw	a2,2044(a5)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	sw	a3,1928(a2)
	bgtu	a4,a5,.L893
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1073
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC180
	call	_printk
	j	.L893
.L1104:
	li	a4,4096
	add	a4,s2,a4
	sb	a5,801(a4)
	lw	a5,4(s3)
	li	a3,30
	addi	a2,a5,-1
	bgtu	a2,a3,.L795
	sw	a5,804(a4)
	j	.L795
.L1089:
	li	a0,8192
	addi	a0,a0,1012
	add	a0,s2,a0
	call	procInfo_initMem
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L1134:
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s5)
	sw	zero,-1604(a4)
	li	a5,5
	bgtu	a3,a5,.L784
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	mv	a5,s4
	addi	a4,a4,1236
	lla	a3,.LANCHOR0+568
	lla	a2,.LC5
	lla	a0,.LC137
	call	_printk
	j	.L784
.L700:
	li	a4,270
	bne	a5,a4,.L701
	li	a5,3
	j	.L699
.L898:
	li	a5,16384
	add	a5,s4,a5
	lw	a5,2044(a5)
	li	a3,4096
	li	a4,1
	add	a5,a5,a3
	sw	a4,-1124(a5)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	li	s1,0
	j	.L1075
.L1038:
	lw	s4,88(sp)
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L864:
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s5)
	li	a4,5
	bleu	a3,a4,.L1142
.L867:
	li	a5,6
	li	a4,28672
	sw	a5,0(s3)
	add	a4,s2,a4
	lw	a2,-1796(a4)
	li	a3,5
	lw	s6,-1792(a4)
	bgtu	a2,a3,.L866
	sw	s8,72(sp)
	j	.L865
.L1094:
	li	a5,4096
	add	a5,s2,a5
	lw	a4,-392(a5)
	sw	a4,120(s7)
	lw	a4,-388(a5)
	sw	a4,124(s7)
	lw	a5,-384(a5)
	sw	a5,128(s7)
	j	.L899
.L912:
	li	a5,2
	j	.L699
.L701:
	li	a5,5
	bleu	s1,a5,.L703
	mv	a0,s2
	call	H264RotSwapDims
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L1077:
	li	a5,8
	beq	a3,a5,.L1143
	sw	zero,200(s2)
	li	s1,0
	j	.L1075
.L1090:
	lw	a0,kmalloc_caches+52
	li	a2,8192
	li	a1,4096
	addi	a2,a2,-1964
	addi	a1,a1,-576
	call	kmalloc_trace
	sw	a0,2044(s1)
	li	s5,0
	li	s6,0
	j	.L890
.L931:
	li	a4,2183168
	addi	a4,a4,1365
	li	a2,6553600
	j	.L786
.L777:
	li	a5,5001216
	sw	s6,80(sp)
	addi	a5,a5,-1217
	li	s5,0
	li	a4,3
	bgt	a1,a5,.L780
.L908:
	li	a5,1998848
	addi	a5,a5,1151
	li	a4,2
	bgt	a1,a5,.L780
	li	a4,598016
	addi	a4,a4,1983
	sgt	a4,a1,a4
.L780:
	slli	a5,s5,2
	add	a5,a5,a4
	slli	a5,a5,2
	lla	s6,.LANCHOR0
	add	s6,s6,a5
	call	__floatunsisf
	lw	a1,408(s6)
	call	__mulsf3
	call	__fixunssfsi
	mv	s5,a0
	call	__floatunsisf
	lw	a1,488(s6)
	call	__mulsf3
	call	__fixunssfsi
	li	a5,16384
	addi	a5,a5,-385
	lw	s6,80(sp)
	li	a3,16
	bgt	s1,a5,.L781
.L909:
	li	a5,999
	li	a3,1
	ble	s1,a5,.L781
	j	.L906
.L1039:
	lw	s4,88(sp)
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L928:
	lw	a1,.LC73
	li	a6,0
	j	.L783
.L1141:
	lw	a3,1928(a4)
	bne	a3,a5,.L892
	j	.L893
.L919:
	sw	s6,80(sp)
	li	s5,1
	j	.L778
.L932:
	li	a4,954368
	addi	a4,a4,1365
	li	a2,2867200
	j	.L786
.L707:
	li	a4,6
	bgtu	a2,a4,.L1044
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a6,8(s3)
	li	a4,8192
	addi	a4,a4,-1932
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC90
	call	_printk
	li	s1,-1
	j	.L709
.L861:
	li	a4,1
	sw	a4,24(s3)
	li	a4,5
	bgtu	a5,a4,.L1071
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1189
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC175
	call	_printk
	lw	s5,84(sp)
	j	.L827
.L1143:
	sw	a4,200(s2)
	j	.L718
.L872:
	li	a5,28672
	add	a5,s2,a5
	sw	zero,-1796(a5)
	lw	s8,72(sp)
	j	.L876
.L933:
	li	a2,2359296
	li	a4,786432
	j	.L786
.L920:
	sw	s6,80(sp)
	li	s5,2
	j	.L778
.L1132:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,5
	bgtu	a4,a5,.L729
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1743
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC106
	call	_printk
	j	.L729
.L1125:
	li	a5,5001216
	addi	a5,a5,-1217
	bgt	a1,a5,.L910
	sw	s6,80(sp)
	li	s5,4
	j	.L908
.L713:
	li	a4,6
	bgtu	a5,a4,.L688
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a5,124(a0)
	lw	a1,24(a4)
	li	a4,8192
	addi	a4,a4,-1860
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC97
	call	_printk
	li	s1,-1
	j	.L594
.L714:
	li	a4,6
	bgtu	a5,a4,.L688
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a5,124(a0)
	lw	a1,24(a4)
	li	a4,8192
	addi	a4,a4,-1844
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC97
	call	_printk
	li	s1,-1
	j	.L594
.L934:
	li	a4,544768
	addi	a4,a4,1365
	li	a2,1638400
	j	.L786
.L809:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L688
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1348
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC143
	call	_printk
	li	s1,-1
	j	.L594
.L807:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L688
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1371
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC44
	call	_printk
	li	s1,-1
	j	.L594
.L731:
	add	s3,s2,s3
	lw	a2,-1884(s3)
	lw	a0,-1868(s3)
	li	a1,128
	add	s4,s2,s4
	lw	s4,-392(s4)
	call	memset
	lw	a2,-1880(s3)
	lw	a1,-1868(s3)
	mv	a0,s4
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	a5,20(s2)
	li	a4,16384
	lw	a3,-1880(s3)
	add	a5,a5,a4
	lw	a4,712(a5)
	add	a4,a4,a3
	sw	a4,712(a5)
	lw	s4,88(sp)
	j	.L729
.L888:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1144
.L1069:
	lw	s4,88(sp)
	li	s1,-1
	j	.L594
.L1083:
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	li	a4,6
	bleu	a3,a4,.L1145
.L742:
	li	a5,12288
	add	a5,s2,a5
	sw	zero,-1148(a5)
	li	s1,-1
	j	.L594
.L1102:
	li	a4,6
	bgtu	a5,a4,.L1069
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1276
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC154
	call	_printk
	lw	s4,88(sp)
	li	s1,-1
	j	.L594
.L1107:
	li	a4,6
	bgtu	a5,a4,.L1069
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1320
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC146
	call	_printk
	lw	s4,88(sp)
	li	s1,-1
	j	.L594
.L1110:
	li	a4,6
	bgtu	a5,a4,.L1069
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1265
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC156
	call	_printk
	lw	s4,88(sp)
	li	s1,-1
	j	.L594
.L815:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L688
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1329
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC145
	call	_printk
	li	s1,-1
	j	.L594
.L910:
	call	__floatunsisf
	lw	a1,.LC185
	call	__mulsf3
	call	__fixunssfsi
	mv	s5,a0
	call	__floatunsisf
	lw	a1,.LC185
	call	__mulsf3
	call	__fixunssfsi
	j	.L909
.L1097:
	li	a4,6
	bgtu	a5,a4,.L1069
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1298
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC150
	call	_printk
	lw	s4,88(sp)
	li	s1,-1
	j	.L594
.L1095:
	li	a4,6
	bgtu	a5,a4,.L1069
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1309
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC148
	call	_printk
	lw	s4,88(sp)
	li	s1,-1
	j	.L594
.L1100:
	li	a4,6
	bgtu	a5,a4,.L1069
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1287
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC152
	call	_printk
	lw	s4,88(sp)
	li	s1,-1
	j	.L594
.L1082:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1146
.L735:
	li	a5,12288
	add	a5,s2,a5
	li	a4,3
	sw	a4,-1128(a5)
	li	s1,-1
	j	.L594
.L1137:
	li	a5,6
	bleu	s7,a5,.L1147
.L880:
	mv	a0,s4
	call	mutex_unlock
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	li	s1,0
	j	.L1075
.L710:
	li	a5,12288
	add	a5,s2,a5
	sw	a3,-1340(a5)
	lw	a4,0(s3)
	li	s1,0
	sw	a4,-1344(a5)
	lw	a4,12(s3)
	sw	a4,-1332(a5)
	lw	a4,8(s3)
	sw	a4,-1336(a5)
	lw	a4,16(s3)
	sw	a4,-1328(a5)
	lw	a4,20(s3)
	sw	a4,-1324(a5)
	lw	a5,4(s3)
	sw	a5,1452(s2)
	lw	a5,12(s3)
	sw	a5,1456(s2)
	lw	a5,0(s3)
	sw	a5,1460(s2)
	lw	a5,8(s3)
	sw	a5,1464(s2)
.L709:
	lw	a4,0(s5)
	li	a5,3
	bgtu	a4,a5,.L1045
	li	a4,12288
	add	a4,s2,a4
	lw	a3,-1336(a4)
	lw	a7,-1344(a4)
	lw	a6,-1340(a4)
	lw	a5,-1328(a4)
	sw	a3,4(sp)
	lw	a3,-1332(a4)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,8192
	sw	a3,0(sp)
	addi	a4,a4,-1910
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC92
	call	_printk
	lw	s5,84(sp)
	j	.L594
.L1135:
	li	a5,6
	bleu	s8,a5,.L1148
.L870:
	mv	a0,s4
	call	mutex_unlock
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	li	s1,0
	j	.L1075
.L1098:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1295
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC151
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L1148:
	lw	a5,0(s3)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,8192
	slli	a5,a5,4
	addi	a4,a4,-1158
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC177
	call	_printk
	j	.L870
.L1113:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1384
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a4,16(s3)
	lw	a3,8(s3)
	lw	a2,4(s3)
	lw	a1,0(s3)
	lla	a0,.LC142
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s4,88(sp)
	j	.L1075
.L1106:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1413
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a3,-1552(s1)
	lw	a2,-1556(s1)
	lw	a1,-1560(s1)
	lla	a0,.LC141
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s4,88(sp)
	j	.L1075
.L1093:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-1065
	mv	a6,s5
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC182
	call	_printk
	li	a5,16384
	add	a5,s4,a5
	lw	a4,2044(a5)
	sw	s5,1928(a4)
	j	.L893
.L832:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-1231
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC160
	call	_printk
	li	s1,-1
	j	.L829
.L1127:
	sw	s4,88(sp)
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1776
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,464(s1)
	lla	a0,.LC102
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a4,460(s1)
	lw	a5,0(s2)
	bne	a4,zero,.L722
	lw	s4,88(sp)
	j	.L903
.L1108:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1317
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC147
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L722:
	bleu	a5,s3,.L1149
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L1149:
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1766
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,460(s1)
	lla	a0,.LC104
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s4,88(sp)
	j	.L1075
.L1103:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1273
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC155
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L1145:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,8192
	addi	a4,a4,-1675
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC114
	call	_printk
	j	.L742
.L1111:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1262
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC157
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L1126:
	li	a5,12288
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,s2,a5
	lw	a1,12(a4)
	lw	a5,-1600(a5)
	li	a4,8192
	addi	a4,a4,-1446
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC138
	call	_printk
	lw	s4,88(sp)
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L1087:
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,8192
	addi	a4,a4,-1520
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a2,-1170(s1)
	lbu	a1,-1169(s1)
	lla	a0,.LC130
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s5)
	bleu	a5,s3,.L1150
	lw	s4,88(sp)
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L1150:
	lw	a1,8(s2)
	li	a4,8192
	addi	a4,a4,-1518
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a2,-1162(s1)
	lbu	a1,-1163(s1)
	lla	a0,.LC131
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s5)
	bleu	a5,s3,.L1151
	lw	s4,88(sp)
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L1151:
	lw	a1,8(s2)
	li	a4,8192
	addi	a4,a4,-1516
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a3,-1152(s1)
	lw	a2,-1156(s1)
	lw	a1,-1160(s1)
	lla	a0,.LC132
	li	s1,0
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s4,88(sp)
	lw	s5,84(sp)
	j	.L1075
.L1084:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,8192
	addi	a4,a4,-1669
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC115
	call	_printk
	j	.L743
.L1080:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1712
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC110
	call	_printk
	j	.L732
.L1129:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,2047
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	mv	a1,s3
	lla	a0,.LC78
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s5,84(sp)
	j	.L594
.L1144:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1096
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC179
	call	_printk
	lw	s4,88(sp)
	li	s1,-1
	j	.L594
.L1128:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1681
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC113
	call	_printk
	j	.L739
.L1099:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-1895
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC94
	call	_printk
	j	.L712
.L1120:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1201
	li	a5,0
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC172
	call	_printk
	j	.L856
.L1118:
	lla	a4,.LC167
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a6,0(a4)
	lw	a7,4(a4)
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1209
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC168
	call	_printk
	j	.L850
.L1119:
	lla	a4,.LC170
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a6,0(a4)
	lw	a7,4(a4)
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1205
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC171
	call	_printk
	j	.L853
.L1115:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-1221
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC162
	call	_printk
	j	.L841
.L1116:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-1217
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC163
	call	_printk
	j	.L844
.L1117:
	lla	a4,.LC165
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a6,0(a4)
	lw	a7,4(a4)
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1213
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC166
	call	_printk
	j	.L847
.L1085:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1559
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a2,-1262(s1)
	lbu	a1,-1264(s1)
	lla	a0,.LC120
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s5)
	bleu	a5,s3,.L1152
	lbu	a4,-1260(s1)
	bne	a4,zero,.L761
.L755:
	li	s3,2
	bgtu	a5,s3,.L761
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1552
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	li	s1,12288
	call	_printk
	add	s1,s2,s1
	lbu	a3,-1242(s1)
	lbu	a2,-1243(s1)
	lbu	a1,-1244(s1)
	lla	a0,.LC123
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lbu	a3,-1258(s1)
	li	a4,1
	lw	a5,0(s5)
	beq	a3,a4,.L1153
	bgtu	a5,s3,.L761
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1534
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a6,-1229(s1)
	lbu	a5,-1239(s1)
	lbu	a4,-1230(s1)
	lbu	a3,-1240(s1)
	lbu	a2,-1231(s1)
	lbu	a1,-1241(s1)
	lla	a0,.LC125
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
.L762:
	lw	a4,0(s5)
	li	a5,2
	bgtu	a4,a5,.L761
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1530
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	li	a5,12288
	add	a5,s2,a5
	lbu	a2,-1257(a5)
	lbu	a1,-1256(a5)
	lla	a0,.LC126
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L761
.L1086:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1528
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a2,-1167(s1)
	lbu	a1,-1166(s1)
	lla	a0,.LC127
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s3,.L904
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1525
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a2,-1165(s1)
	lbu	a1,-1164(s1)
	lla	a0,.LC128
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s5)
	bgtu	a5,s3,.L904
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1523
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a2,-1171(s1)
	lbu	a1,-1172(s1)
	lla	a0,.LC129
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L904
.L1142:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-1166
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC176
	call	_printk
	j	.L867
.L1152:
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1557
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a3,-1258(s1)
	lbu	a2,-1259(s1)
	lbu	a1,-1260(s1)
	lla	a0,.LC121
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lbu	a4,-1260(s1)
	lw	a5,0(s5)
	beq	a4,zero,.L755
	bgtu	a5,s3,.L761
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1554
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a3,-1245(s1)
	lbu	a2,-1246(s1)
	lbu	a1,-1247(s1)
	lla	a0,.LC122
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s5)
	j	.L755
.L1153:
	bgtu	a5,s3,.L761
	lw	a1,8(s4)
	li	a4,8192
	addi	a4,a4,-1547
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a0,-1221(s1)
	lbu	a7,-1238(s1)
	lbu	a6,-1229(s1)
	lbu	a5,-1239(s1)
	lbu	a4,-1230(s1)
	lbu	a3,-1240(s1)
	lbu	a2,-1231(s1)
	lbu	a1,-1241(s1)
	sw	a0,52(sp)
	lbu	a0,-1222(s1)
	sw	a0,48(sp)
	lbu	a0,-1232(s1)
	sw	a0,44(sp)
	lbu	a0,-1223(s1)
	sw	a0,40(sp)
	lbu	t1,-1233(s1)
	lla	a0,.LC124
	sw	t1,36(sp)
	lbu	t1,-1224(s1)
	sw	t1,32(sp)
	lbu	t1,-1234(s1)
	sw	t1,28(sp)
	lbu	t1,-1225(s1)
	sw	t1,24(sp)
	lbu	t1,-1235(s1)
	sw	t1,20(sp)
	lbu	t1,-1226(s1)
	sw	t1,16(sp)
	lbu	t1,-1236(s1)
	sw	t1,12(sp)
	lbu	t1,-1227(s1)
	sw	t1,8(sp)
	lbu	t1,-1237(s1)
	sw	t1,4(sp)
	lbu	t1,-1228(s1)
	sw	t1,0(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L762
.L1105:
	li	a5,4096
	add	a5,s2,a5
	lla	a4,CDC_LOG_LEVEL_NAME
	lbu	a7,801(a5)
	lw	a1,12(a4)
	lw	a6,4(s3)
	lw	a5,0(s3)
	li	a4,8192
	addi	a4,a4,-1425
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC140
	call	_printk
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L1131:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1011
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	mv	a0,s5
	mv	a1,s3
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	a5,a0
	mv	s3,a1
	mv	a0,s4
	mv	a1,s2
	li	a2,1000
	li	a3,0
	mv	s2,a5
	call	__divdi3
	sub	a2,s2,a0
	sgtu	s2,a2,s2
	sub	a3,s3,a1
	sub	a3,a3,s2
	lla	a0,.LC184
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1070
.L1130:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1019
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,-1436(s6)
	lla	a0,.LC183
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L901
.L1133:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1736
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC108
	call	_printk
	lw	s4,88(sp)
	j	.L725
.L1109:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,8192
	addi	a4,a4,-1440
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC139
	call	_printk
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L1101:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1284
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC153
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L1096:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1306
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC149
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s4,88(sp)
	li	s1,0
	j	.L1075
.L1079:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,8192
	addi	a4,a4,-1927
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC91
	call	_printk
	li	s1,-1
	j	.L709
.L1147:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,-1788(s5)
	li	a4,8192
	addi	a4,a4,-1131
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC177
	call	_printk
	j	.L880
.L1092:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-1069
	mv	a6,s6
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC181
	call	_printk
	lw	a4,2044(s1)
	j	.L896
.L1140:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1509
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC133
	call	_printk
	lw	s4,88(sp)
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L838:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-1226
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC161
	call	_printk
	li	s1,-1
	j	.L835
.L1122:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	addi	a4,a4,-1335
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC144
	call	_printk
	j	.L816
.L1088:
	sw	s5,84(sp)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,8(s5)
	li	a4,8192
	addi	a4,a4,-1582
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	add	s4,s2,s4
	lw	a2,1668(s4)
	lbu	a1,1664(s4)
	lla	a0,.LC118
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s3)
	bleu	a5,s1,.L1154
	lw	s5,84(sp)
	j	.L748
.L1154:
	lw	a1,8(s5)
	li	a4,8192
	addi	a4,a4,-1579
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,1676(s4)
	lw	a1,1672(s4)
	lla	a0,.LC119
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s5,84(sp)
	j	.L748
.L1074:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a5,-980(a5)
	li	a4,8192
	addi	a4,a4,-1700
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC111
	call	_printk
	li	s1,0
	j	.L1075
.L703:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,8192
	addi	a4,a4,-1965
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC86
	call	_printk
	lw	s1,0(s5)
	j	.L702
.L1081:
	li	a5,4096
	lla	a4,CDC_LOG_LEVEL_NAME
	add	a5,s2,a5
	lw	a1,12(a4)
	lw	a5,-1576(a5)
	li	a4,8192
	addi	a4,a4,-1961
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC87
	call	_printk
	lw	s5,84(sp)
	li	s1,0
	j	.L1075
.L1076:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,8192
	addi	a4,a4,-1749
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC105
	call	_printk
	j	.L725
.L1138:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1126
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,-1788(s5)
	lw	a1,-1784(s5)
	lla	a0,.LC178
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L876
.L1146:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,8192
	mv	a5,a3
	addi	a4,a4,-1687
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC112
	call	_printk
	j	.L735
.L1136:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-1153
	lla	a3,.LANCHOR0+384
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,0(s3)
	lw	a1,-1792(s7)
	lla	a0,.LC178
	slli	a2,a2,4
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s6,-1792(s7)
	lw	s5,0(s3)
	j	.L871
	.size	H264SetParameterVer2, .-H264SetParameterVer2
	.align	1
	.globl	get_time_start
	.type	get_time_start, @function
get_time_start:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	mv	s1,a0
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lla	s2,time1
	li	a5,-2147483648
	sw	a0,0(s2)
	sw	a1,4(s2)
	sw	a5,8(s1)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	get_time_start, .-get_time_start
	.section	.rodata.str1.4
	.align	2
.LC186:
	.string	"encode one frame cycle is %d\n"
	.align	2
.LC187:
	.string	"H264 enc use time: %lld(ms)"
	.text
	.align	1
	.globl	get_time_end
	.type	get_time_end, @function
get_time_end:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	sw	s2,0(sp)
	addi	s0,sp,16
	sw	zero,8(a0)
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s1)
	lw	s2,8(a0)
	li	a5,2
	bleu	a4,a5,.L1161
.L1158:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a4,0(s1)
	lla	s2,time2
	sw	a0,0(s2)
	sw	a1,4(s2)
	li	a5,2
	bleu	a4,a5,.L1162
.L1157:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L1161:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,81
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	slli	a1,s2,1
	srli	a1,a1,1
	lla	a0,.LC186
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1158
.L1162:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,84
	lla	a3,.LANCHOR0+588
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a4,time1
	lw	a5,0(s2)
	lw	a2,0(a4)
	lw	a3,4(s2)
	lw	a4,4(a4)
	sub	a2,a5,a2
	sgtu	a5,a2,a5
	sub	a3,a3,a4
	sub	a3,a3,a5
	lla	a0,.LC187
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1157
	.size	get_time_end, .-get_time_end
	.section	.rodata.str1.4
	.align	2
.LC188:
	.string	"smart_mb16_num:%d, mb16_num:%d, ratio:%f"
	.text
	.align	1
	.globl	init_mv_state
	.type	init_mv_state, @function
init_mv_state:
	addi	sp,sp,-32
	sw	s2,16(sp)
	li	s2,4096
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	add	s2,a0,s2
	lbu	a5,800(s2)
	mv	s1,a0
	beq	a5,zero,.L1164
	lw	a4,848(a0)
	li	a5,2
	ble	a4,a5,.L1164
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	s3,12(sp)
	sw	s4,8(sp)
	bleu	a4,a5,.L1178
.L1165:
	li	s2,4096
	add	s2,s1,s2
	lw	a0,1656(s2)
	call	__floatunsidf
	mv	s4,a0
	lw	a0,-1636(s2)
	mv	s3,a1
	call	__floatunsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s3
	call	__divdf3
	lla	a5,.LC24
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__gtdf2
	ble	a0,zero,.L1175
	lw	a5,1632(s2)
	sw	zero,1636(s2)
	addi	a5,a5,1
	sw	a5,1632(s2)
	lw	s3,12(sp)
	lw	s4,8(sp)
.L1164:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,1640(a5)
	bne	a4,zero,.L1168
	lw	a3,1632(a5)
	li	a4,2
	bleu	a3,a4,.L1163
	li	a4,1
	sw	a4,1640(a5)
.L1163:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L1175:
	lw	a5,1636(s2)
	lw	a4,1640(s2)
	sw	zero,1632(s2)
	addi	a5,a5,1
	sw	a5,1636(s2)
	lw	s3,12(sp)
	lw	s4,8(sp)
	beq	a4,zero,.L1163
.L1168:
	li	a5,1
	bne	a4,a5,.L1163
	li	a5,4096
	add	s1,s1,a5
	lw	a4,1636(s1)
	li	a5,9
	bleu	a4,a5,.L1163
	sw	zero,1640(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L1178:
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	s5,4(sp)
	lw	a1,8(a5)
	li	a4,761
	lla	a3,.LANCHOR0+604
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	s4,1656(s2)
	lw	s5,-1636(s2)
	mv	a0,s4
	call	__floatunsidf
	mv	s3,a0
	mv	a0,s5
	mv	s2,a1
	call	__floatunsidf
	mv	a3,a1
	mv	a2,a0
	mv	a1,s2
	mv	a0,s3
	call	__divdf3
	mv	a4,a0
	mv	a5,a1
	mv	a2,s5
	mv	a1,s4
	lla	a0,.LC188
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s5,4(sp)
	j	.L1165
	.size	init_mv_state, .-init_mv_state
	.align	1
	.globl	flm_flag_advanced_ref
	.type	flm_flag_advanced_ref, @function
flm_flag_advanced_ref:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a1,848(a0)
	li	a5,4096
	addi	a5,a5,-1064
	mv	s1,a0
	add	a5,a0,a5
	bne	a1,zero,.L1180
	li	a4,12288
	sw	s2,0(sp)
	add	a4,a0,a4
	sw	zero,-1992(a4)
	sw	zero,-1988(a4)
	sh	zero,-1984(a4)
	lw	a3,1392(a0)
	li	s2,4096
	bne	a3,zero,.L1181
	add	s2,a0,s2
	lw	a4,-1068(s2)
	ble	a4,zero,.L1277
	lw	a2,-1064(s2)
	andi	a2,a2,8
	bne	a2,zero,.L1185
	sw	zero,-1064(s2)
	li	a2,1
	beq	a4,a2,.L1192
.L1186:
	li	a4,4096
	add	a4,s1,a4
	lw	a2,-1060(a4)
	andi	a2,a2,8
	beq	a2,zero,.L1189
	li	a2,1
	sw	a2,-1040(a4)
.L1190:
	li	a4,4096
	add	a4,s1,a4
	lw	a2,-1064(a4)
	beq	a2,zero,.L1192
	lw	a4,-1060(a4)
	beq	a4,zero,.L1278
.L1188:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1036(a4)
.L1193:
	li	a4,4096
	add	a4,s1,a4
	lw	a2,-1040(a4)
	slli	a1,a2,2
	add	a4,a4,a1
	sw	zero,-1064(a4)
	lw	s2,0(sp)
	j	.L1184
.L1180:
	li	a4,12288
	add	a4,a0,a4
	lw	t1,-2012(a4)
	addi	a3,t1,1
	remu	a3,a1,a3
	bne	a3,zero,.L1194
	lw	a3,-1992(a4)
	li	a2,1
	lw	a0,-2016(a4)
	add	a3,a3,a2
	sw	a3,-1992(a4)
	sh	a2,-1984(a4)
	bgtu	a3,a0,.L1279
.L1195:
	li	a4,4096
	add	a4,s1,a4
	lw	t3,-1068(a4)
	li	a6,0
	ble	t3,zero,.L1280
.L1196:
	li	a7,12288
	add	a7,s1,a7
	mv	a2,a5
	li	a0,0
	li	a3,0
	li	a4,0
.L1221:
	beq	a6,zero,.L1207
	bne	a3,zero,.L1208
.L1263:
	lw	a3,0(a2)
	andi	a3,a3,1
	bne	a3,zero,.L1273
	beq	a0,zero,.L1210
	addi	a4,a4,1
	addi	a2,a2,4
	bne	t3,a4,.L1263
	j	.L1216
.L1194:
	lw	a3,-1988(a4)
	li	a2,256
	sh	a2,-1984(a4)
	addi	a3,a3,1
	sw	a3,-1988(a4)
	bgeu	t1,a3,.L1200
	li	a3,1
	sw	a3,-1988(a4)
.L1200:
	li	a4,4096
	add	a4,s1,a4
	lw	t3,-1068(a4)
	li	a6,1
	bgt	t3,zero,.L1196
	lw	a2,-1040(a4)
	beq	a1,a6,.L1271
	li	a3,12288
	add	a3,s1,a3
	lbu	a0,-2008(a3)
	bne	a0,zero,.L1233
	lbu	a3,-1984(a3)
	bne	a3,zero,.L1271
	slli	a3,a2,2
	add	a4,a4,a3
	sw	zero,-1064(a4)
	j	.L1202
.L1181:
	li	a2,32
	mv	a0,a5
	li	a1,0
	call	memset
	add	s2,s1,s2
	li	a4,3
	sw	a4,-1064(s2)
	lw	a2,-1040(s2)
	lw	a3,-1036(s2)
	lw	s2,0(sp)
	mv	a5,a0
.L1184:
	li	a4,4096
	mv	a0,a4
	addi	a0,a0,-1032
	add	a4,s1,a4
	sw	a2,-1056(a4)
	add	a0,s1,a0
	mv	a1,a5
	sw	a3,-1052(a4)
	li	a2,32
	call	memcpy
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1279:
	sw	a2,-1992(a4)
	j	.L1195
.L1185:
	sw	zero,-1040(s2)
	li	a2,1
	beq	a4,a2,.L1188
	j	.L1186
.L1214:
	beq	a0,zero,.L1210
	addi	a4,a4,1
	beq	t3,a4,.L1216
	addi	a2,a2,4
	li	a0,1
.L1207:
	lbu	t4,-1984(a7)
	beq	t4,zero,.L1214
	bne	a3,zero,.L1208
	lw	a3,0(a2)
	andi	a3,a3,2
	beq	a3,zero,.L1214
.L1273:
	li	a3,4096
	add	a3,s1,a3
	sw	a4,-1040(a3)
.L1208:
	mv	a3,a0
	bne	a0,zero,.L1211
	li	a3,1
.L1210:
	lw	t4,0(a2)
	li	a0,0
	bne	t4,zero,.L1220
	li	a0,4096
	add	a0,s1,a0
	sw	a4,-1036(a0)
.L1211:
	li	a0,1
.L1220:
	addi	a4,a4,1
	addi	a2,a2,4
	bne	a4,t3,.L1221
.L1216:
	li	a4,4096
	add	a4,s1,a4
	li	a3,1
	lw	a2,-1040(a4)
	beq	a1,a3,.L1281
	li	a4,12288
	add	a4,s1,a4
	lbu	a0,-2008(a4)
	lbu	a3,-1984(a4)
	beq	a0,zero,.L1222
	beq	a3,zero,.L1223
	lw	a3,-1992(a4)
	lw	a4,-2016(a4)
	sltu	a3,a3,a4
	slli	a3,a3,1
.L1205:
	li	a4,4096
	add	a4,s1,a4
	slli	a0,a2,2
	add	a4,a4,a0
	sw	a3,-1064(a4)
	beq	a6,zero,.L1204
.L1202:
	li	a4,12288
	add	a4,s1,a4
	lw	a4,-1988(a4)
.L1230:
	beq	t1,a4,.L1282
.L1204:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1036(a4)
	li	a1,1
	slli	a0,a3,2
	add	a4,a4,a0
	sw	a1,-1064(a4)
	j	.L1184
.L1278:
	li	a3,1
.L1192:
	li	a4,4096
	add	a4,s1,a4
	slli	a2,a3,2
	add	a2,a4,a2
	sw	a3,-1036(a4)
	li	a4,3
	sw	a4,-1064(a2)
	j	.L1193
.L1281:
	li	a3,2
	j	.L1205
.L1222:
	snez	a3,a3
	slli	a3,a3,1
	j	.L1205
.L1277:
	lw	a3,-1036(s2)
	j	.L1193
.L1282:
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1600(a4)
	addi	a3,a3,-1
	beq	a1,a3,.L1204
	lw	a3,-1036(a4)
	slli	a1,a3,2
	add	a4,a4,a1
	sw	zero,-1064(a4)
	j	.L1184
.L1223:
	beq	a6,zero,.L1204
.L1233:
	li	a3,12288
	add	a3,s1,a3
	lw	a4,-1988(a3)
	li	a6,1
	li	a0,0
	bne	a4,a6,.L1225
	lw	a0,-1992(a3)
	lw	a3,-2016(a3)
	sub	a0,a0,a3
	seqz	a0,a0
	slli	a0,a0,1
.L1225:
	li	a3,4096
	add	a3,s1,a3
	slli	a6,a2,2
	add	a3,a3,a6
	sw	a0,-1064(a3)
	j	.L1230
.L1189:
	sw	zero,-1060(a4)
	j	.L1190
.L1280:
	li	a3,1
	lw	a2,-1040(a4)
	beq	a1,a3,.L1272
	li	a3,12288
	add	a3,s1,a3
	lbu	a1,-2008(a3)
	beq	a1,zero,.L1231
	lw	a1,-1992(a3)
	lw	a3,-2016(a3)
	bltu	a1,a3,.L1272
.L1232:
	slli	a3,a2,2
	add	a4,a4,a3
	sw	zero,-1064(a4)
	j	.L1204
.L1231:
	lbu	a3,-1984(a3)
	beq	a3,zero,.L1232
.L1272:
	slli	a3,a2,2
	add	a4,a4,a3
	li	a3,2
	sw	a3,-1064(a4)
	j	.L1204
.L1271:
	slli	a3,a2,2
	add	a4,a4,a3
	li	a3,2
	sw	a3,-1064(a4)
	j	.L1202
	.size	flm_flag_advanced_ref, .-flm_flag_advanced_ref
	.align	1
	.globl	flm_flag_double_p
	.type	flm_flag_double_p, @function
flm_flag_double_p:
	addi	sp,sp,-32
	li	a5,12288
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	add	a5,a0,a5
	mv	s1,a0
	lw	a0,-2024(a5)
	lw	a1,848(s1)
	beq	a0,zero,.L1284
	beq	a1,zero,.L1285
	remu	a4,a1,a0
	bne	a4,zero,.L1286
	li	a4,1
	sw	a0,-1996(a5)
	sb	a4,-2004(a5)
	sw	a4,-2000(a5)
	li	a5,4096
	add	a5,s1,a5
	lw	a2,-1068(a5)
	bgt	a2,zero,.L1291
.L1354:
	li	a5,12288
	add	a5,s1,a5
	lbu	a6,-2004(a5)
.L1316:
	li	a5,4096
	add	a3,s1,a5
	lw	a4,-1008(a3)
	li	a2,8
	slli	a4,a4,2
	add	a4,s1,a4
	add	a5,a4,a5
	sw	a2,-1032(a5)
	lw	a5,-1004(a3)
	bne	a0,zero,.L1319
	bne	a6,zero,.L1320
.L1322:
	addi	a5,a5,764
	slli	a5,a5,2
	add	a5,s1,a5
	li	a4,1
	sw	a4,8(a5)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L1285:
	sw	s2,16(sp)
	li	a3,1
	li	a4,2
	li	s2,4096
	sb	zero,-2004(a5)
	sw	a3,-2000(a5)
	sw	a4,-1996(a5)
	add	s2,s1,s2
	lw	a5,-368(s2)
	bne	a5,zero,.L1352
.L1289:
	li	a2,4096
	add	a2,s1,a2
	lw	a1,-1068(a2)
	ble	a1,zero,.L1294
	li	a5,4096
	addi	a5,a5,-1032
	add	a5,s1,a5
	li	a4,0
	li	a6,8
.L1298:
	lw	a3,0(a5)
	andi	a3,a3,1
	beq	a3,zero,.L1296
	sw	a4,-1040(a2)
	sw	a4,-1008(a2)
	sw	a6,-32(a5)
	sw	a6,0(a5)
	li	a3,10
	bne	a0,zero,.L1353
.L1297:
	addi	a4,a4,1
	addi	a5,a5,4
	bne	a1,a4,.L1298
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1032(a5)
	beq	a4,zero,.L1330
	li	a4,2
	bne	a1,a4,.L1294
	lw	a5,-1028(a5)
	li	a3,1
	beq	a5,zero,.L1299
.L1294:
	li	a4,4096
	add	a5,s1,a4
	lw	a5,-1008(a5)
	slli	a5,a5,2
	add	a5,s1,a5
	add	a5,a5,a4
	sw	zero,-1064(a5)
	sw	zero,-1032(a5)
	lw	s2,16(sp)
.L1283:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L1284:
	sw	s2,16(sp)
	li	a4,2
	li	s2,1
	sb	zero,-2004(a5)
	sw	s2,-2000(a5)
	sw	a4,-1996(a5)
	beq	a1,zero,.L1290
	lw	s2,16(sp)
.L1287:
	li	a5,4096
	add	a5,s1,a5
	lw	a2,-1068(a5)
	ble	a2,zero,.L1354
.L1291:
	li	a7,4096
	addi	a7,a7,-1032
	add	a7,s1,a7
	mv	a4,a7
	mv	a6,a7
	li	t1,0
	li	a5,0
	li	t4,2
.L1301:
	lw	a3,0(a6)
	li	t3,0
	andi	a3,a3,1
	beq	a3,zero,.L1302
	li	a3,4096
	add	a3,s1,a3
	sw	a5,-1040(a3)
	sw	a5,-1008(a3)
	li	t3,1
.L1302:
	bne	t1,zero,.L1303
.L1315:
	bgt	a1,t4,.L1355
.L1304:
	lw	a3,0(a6)
	beq	a3,zero,.L1347
	addi	a5,a5,1
	beq	a2,a5,.L1309
	addi	a6,a6,4
	bne	t3,zero,.L1315
.L1334:
	li	t1,0
	j	.L1301
.L1355:
	li	a3,12288
	add	a3,s1,a3
.L1305:
	lbu	t1,-2004(a3)
	bne	t1,zero,.L1304
	lw	t1,0(a6)
	andi	t5,t1,4
	andi	t1,t1,2
	beq	t5,zero,.L1313
	bne	t1,zero,.L1313
.L1347:
	li	a3,4096
	add	a3,s1,a3
	sw	a5,-1036(a3)
	sw	a5,-1004(a3)
.L1303:
	addi	a5,a5,1
	beq	a2,a5,.L1309
	bne	t3,zero,.L1309
	addi	a6,a6,4
	li	t1,1
	j	.L1301
.L1309:
	li	a5,12288
	add	a5,s1,a5
	li	a3,1
	lbu	a6,-2004(a5)
	ble	a1,a3,.L1316
	lw	a5,0(a7)
	li	a3,0
	beq	a6,zero,.L1317
	andi	a5,a5,2
	bne	a5,zero,.L1356
.L1318:
	addi	a3,a3,1
	addi	a4,a4,4
	beq	a2,a3,.L1316
	lw	a5,0(a4)
	andi	a5,a5,2
	beq	a5,zero,.L1318
.L1356:
	li	a7,4096
	addi	a5,a3,764
	add	a2,s1,a7
	slli	a5,a5,2
	sw	a3,-1044(a2)
	sw	a3,-1012(a2)
	add	a5,s1,a5
	li	a4,4
	sw	a4,8(a5)
	lw	a4,-1008(a2)
	li	a5,8
	slli	a4,a4,2
	add	a4,s1,a4
	add	a7,a4,a7
	sw	a5,-1032(a7)
	lw	a5,-1004(a2)
	beq	a0,zero,.L1320
.L1319:
	remu	a3,a1,a0
	li	a2,1
	beq	a3,a2,.L1357
.L1351:
	addi	a5,a5,764
	slli	a5,a5,2
	add	a5,s1,a5
	bne	a6,zero,.L1348
	li	a3,1
	sw	a3,8(a5)
.L1327:
	addi	a1,a1,1
	remu	a1,a1,a0
	bne	a1,zero,.L1283
	li	a5,4096
	add	a4,a4,a5
	sw	zero,-1032(a4)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L1321:
	addi	a3,a3,1
	addi	a4,a4,4
	beq	a2,a3,.L1316
	lw	a5,0(a4)
.L1317:
	andi	a5,a5,8
	beq	a5,zero,.L1321
	li	a2,4096
	slli	a5,a3,2
	add	a7,s1,a2
	add	a5,s1,a5
	sw	a3,-1044(a7)
	sw	a3,-1012(a7)
	add	a5,a5,a2
	lw	a4,-1032(a5)
	li	a3,8
	andi	a4,a4,-9
	ori	a4,a4,4
	sw	a4,-1032(a5)
	lw	a4,-1008(a7)
	slli	a4,a4,2
	add	a4,s1,a4
	add	a2,a4,a2
	sw	a3,-1032(a2)
	lw	a5,-1004(a7)
	bne	a0,zero,.L1319
	j	.L1322
.L1296:
	sw	zero,-32(a5)
	sw	zero,0(a5)
	j	.L1297
.L1290:
	sw	s3,12(sp)
	li	s3,4096
	add	s3,s1,s3
	lw	a5,-368(s3)
	bne	a5,zero,.L1358
	lw	s3,12(sp)
	j	.L1289
.L1353:
	sw	a3,-32(a5)
	sw	a3,0(a5)
	j	.L1297
.L1286:
	li	a3,1
	li	a4,2
	sb	zero,-2004(a5)
	sw	a3,-2000(a5)
	sw	a4,-1996(a5)
	j	.L1287
.L1348:
	li	a3,3
	sw	a3,8(a5)
	j	.L1327
.L1357:
	li	a3,4096
	add	a3,a4,a3
	li	a2,10
	sw	a2,-1032(a3)
	j	.L1351
.L1352:
	li	a0,4096
	addi	a0,a0,-1060
	li	a2,28
	li	a1,0
	add	a0,s1,a0
	call	memset
	li	a0,4096
	addi	a0,a0,-1028
	add	a0,s1,a0
	li	a2,28
	li	a1,0
	call	memset
	li	a5,3
	sw	a5,-1064(s2)
	sw	a5,-1032(s2)
	lw	s2,16(sp)
	j	.L1283
.L1358:
	li	a0,4096
	addi	a0,a0,-1060
	li	a2,28
	li	a1,0
	add	a0,s1,a0
	call	memset
	li	a0,4096
	addi	a0,a0,-1028
	add	a0,s1,a0
	li	a2,28
	li	a1,0
	call	memset
	sw	s2,-1064(s3)
	sw	s2,-1032(s3)
	lw	s2,16(sp)
	lw	s3,12(sp)
	j	.L1283
.L1320:
	addi	a5,a5,764
	slli	a5,a5,2
	add	a5,s1,a5
	li	a4,3
	sw	a4,8(a5)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L1313:
	addi	a5,a5,1
	beq	a2,a5,.L1309
	addi	a6,a6,4
	beq	t3,zero,.L1334
	li	t3,1
	j	.L1305
.L1330:
	li	a3,0
.L1299:
	li	a4,4096
	addi	a5,a3,764
	add	a4,s1,a4
	slli	a5,a5,2
	sw	a3,-1036(a4)
	sw	a3,-1004(a4)
	add	a5,s1,a5
	li	a4,1
	sw	a4,8(a5)
	j	.L1294
	.size	flm_flag_double_p, .-flm_flag_double_p
	.align	1
	.globl	flm_flag_smart_p
	.type	flm_flag_smart_p, @function
flm_flag_smart_p:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a3,848(a0)
	mv	s1,a0
	beq	a3,zero,.L1360
	li	a5,4096
	add	a5,a0,a5
	lw	a1,-1068(a5)
	ble	a1,zero,.L1385
	li	a4,4096
	addi	a4,a4,-1032
	add	a4,a0,a4
	li	a2,0
	li	a5,0
	li	a6,1
.L1372:
	lw	a7,0(a4)
	li	a0,0
	beq	a7,a6,.L1399
.L1373:
	bne	a2,zero,.L1374
	lw	a2,796(s1)
	addi	a7,a2,2
.L1383:
	li	t1,8
	beq	a3,a7,.L1375
	lw	t3,0(a4)
	beq	t3,t1,.L1377
.L1376:
	addi	a5,a5,1
	beq	a5,a1,.L1379
	addi	a4,a4,4
	bne	a0,zero,.L1383
	li	a2,0
	j	.L1372
.L1375:
	lw	t1,0(a4)
	bne	t1,zero,.L1376
.L1377:
	li	a2,4096
	add	a2,s1,a2
	sw	a5,-1036(a2)
	sw	a5,-1004(a2)
.L1374:
	addi	a5,a5,1
	beq	a1,a5,.L1398
	beq	a0,zero,.L1393
.L1398:
	lw	a2,796(s1)
.L1379:
	addi	a2,a2,2
	beq	a3,a2,.L1400
.L1385:
	li	a4,4096
	add	a4,s1,a4
	lw	a5,-1008(a4)
	li	a2,8
	li	a3,1
	addi	a5,a5,764
	slli	a5,a5,2
	add	a5,s1,a5
	sw	a2,8(a5)
	lw	a5,-1004(a4)
	addi	a5,a5,764
	slli	a5,a5,2
	add	a5,s1,a5
	sw	a3,8(a5)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1360:
	sw	s2,0(sp)
	li	s2,4096
	add	s2,a0,s2
	lw	a5,-368(s2)
	bne	a5,zero,.L1363
	lw	a4,-1068(s2)
	ble	a4,zero,.L1397
	lw	a2,-1032(s2)
	li	a3,1
	beq	a2,a3,.L1366
	sw	zero,-1064(s2)
	sw	zero,-1032(s2)
	beq	a4,a3,.L1371
	lw	a4,-1028(s2)
	bne	a4,a3,.L1401
	li	a3,8
	sw	a4,-1040(s2)
	sw	a4,-1008(s2)
	sw	a3,-1060(s2)
	sw	a3,-1028(s2)
.L1371:
	addi	a4,a5,764
	li	a3,4096
	add	a3,s1,a3
	slli	a4,a4,2
	sw	a5,-1036(a3)
	sw	a5,-1004(a3)
	add	a5,s1,a4
	li	a4,1
	sw	a4,8(a5)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1399:
	li	a0,4096
	add	a0,s1,a0
	sw	a5,-1040(a0)
	sw	a5,-1008(a0)
	mv	a0,a6
	j	.L1373
.L1366:
	li	a5,8
	sw	zero,-1040(s2)
	sw	zero,-1008(s2)
	sw	a5,-1064(s2)
	sw	a5,-1032(s2)
	bne	a4,a2,.L1402
.L1397:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1393:
	addi	a4,a4,4
	li	a2,1
	j	.L1372
.L1363:
	li	a0,4096
	addi	a0,a0,-1056
	add	a0,s1,a0
	li	a2,24
	li	a1,0
	call	memset
	li	a0,4096
	addi	a0,a0,-1024
	add	a0,s1,a0
	li	a2,24
	li	a1,0
	call	memset
	li	a5,1
	li	a4,8
	sw	a5,-1064(s2)
	sw	a5,-1032(s2)
	sw	a5,-1040(s2)
	sw	a5,-1008(s2)
	sw	a4,-1060(s2)
	sw	a4,-1028(s2)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1400:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1032(a5)
	li	a3,8
	beq	a4,a3,.L1391
	li	a4,1
	beq	a1,a4,.L1385
	lw	a5,-1028(a5)
	bne	a5,a3,.L1385
.L1384:
	addi	a5,a4,764
	li	a3,4096
	add	a3,s1,a3
	slli	a5,a5,2
	sw	a4,-1044(a3)
	sw	a4,-1012(a3)
	add	a5,s1,a5
	li	a4,4
	sw	a4,8(a5)
	j	.L1385
.L1402:
	lw	a1,-1028(s2)
	li	a3,0
	li	a4,0
	beq	a1,a2,.L1403
.L1370:
	li	a5,4096
	add	a5,s1,a5
	sw	a3,-1060(a5)
	sw	a4,-1028(a5)
	bne	a4,zero,.L1397
	li	a5,1
	j	.L1371
.L1391:
	li	a4,0
	j	.L1384
.L1401:
	sw	zero,-1060(s2)
	sw	zero,-1028(s2)
	j	.L1371
.L1403:
	mv	a3,a5
	sw	a1,-1040(s2)
	sw	a1,-1008(s2)
	mv	a4,a5
	j	.L1370
	.size	flm_flag_smart_p, .-flm_flag_smart_p
	.align	1
	.globl	flm_flag_normal_p
	.type	flm_flag_normal_p, @function
flm_flag_normal_p:
	addi	sp,sp,-32
	li	a5,12288
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	add	a5,a0,a5
	lbu	a5,-2020(a5)
	bne	a5,zero,.L1485
	sw	s2,16(sp)
	li	s2,4096
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	add	s2,a0,s2
	lw	s3,88(s2)
	lw	s4,848(a0)
	lw	a5,-368(s2)
	mv	s1,a0
	sub	s3,s4,s3
	bne	a5,zero,.L1486
	lw	a4,124(a0)
	bne	s4,zero,.L1409
	lw	a5,-1060(s2)
	lw	a3,-1064(s2)
	lw	a1,-1028(s2)
	lw	a2,-1032(s2)
	sgtu	a3,a3,a5
	addi	a5,a3,756
	sgtu	a2,a2,a1
	seqz	a0,a3
	slli	a5,a5,2
	seqz	a1,a2
	sw	a3,-1052(s2)
	add	a5,s1,a5
	andi	s3,s3,255
	sw	a0,-1056(s2)
	sw	a2,-1020(s2)
	sw	a1,-1024(s2)
	li	a3,4096
	sw	s3,8(a5)
	addi	a5,a3,1593
	beq	a4,a5,.L1487
.L1410:
	li	a5,4096
	addi	a5,a5,1616
	beq	a4,a5,.L1449
.L1451:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1020(a5)
	addi	a5,a5,764
	slli	a5,a5,2
	add	a5,s1,a5
	sw	s3,8(a5)
.L1449:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1600(a5)
	bge	s4,a5,.L1411
.L1450:
	beq	s4,zero,.L1412
.L1466:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1486:
	li	a0,4096
	addi	a0,a0,-1064
	li	a2,32
	li	a1,0
	add	a0,s1,a0
	call	memset
	li	a0,4096
	addi	a0,a0,-1032
	add	a0,s1,a0
	li	a2,32
	li	a1,0
	call	memset
	lw	a5,512(s2)
	lw	a4,124(s1)
	beq	a5,zero,.L1408
	li	a5,2
	sw	a5,-1056(s2)
	sw	a5,-1052(s2)
	sw	a5,-1024(s2)
	sw	a5,-1020(s2)
.L1408:
	addi	a5,a5,756
	slli	a5,a5,2
	add	a5,s1,a5
	andi	s3,s3,255
	li	a3,4096
	sw	s3,8(a5)
	addi	a5,a3,1593
	bne	a4,a5,.L1410
	j	.L1449
.L1487:
	lw	a5,-1600(s2)
	bgt	a5,zero,.L1412
.L1411:
	beq	a5,zero,.L1450
.L1439:
	li	a5,4096
	sw	zero,848(s1)
	add	a5,s1,a5
	sw	zero,88(a5)
.L1412:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,92(a5)
	sw	zero,92(a5)
	sw	a4,1744(a5)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1485:
	call	flm_flag_advanced_ref
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L1409:
	lw	a5,388(s2)
	li	a3,4
	beq	a5,a3,.L1413
	li	a3,8
	beq	a5,a3,.L1414
	li	a3,2
	beq	a5,a3,.L1415
	lw	a5,512(s2)
	beq	a5,zero,.L1446
	li	a2,1
	beq	s4,a2,.L1488
	remu	a5,s4,a5
	bne	a5,zero,.L1448
	andi	s3,s3,255
	li	a5,4096
	sw	s3,-1064(s2)
	sw	a3,-1056(s2)
	sw	zero,-1052(s2)
	sw	a3,-1024(s2)
	sw	zero,-1020(s2)
	addi	a5,a5,1593
	bne	a4,a5,.L1410
.L1476:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1600(a5)
	blt	s4,a5,.L1466
	beq	a5,zero,.L1450
	j	.L1439
.L1413:
	slli	a5,s3,24
	andi	a3,s3,3
	lw	a2,-1064(s2)
	srai	a5,a5,24
	beq	a3,zero,.L1489
	andi	a3,s3,1
	bne	a3,zero,.L1434
	addi	a5,a5,-2
	andi	a3,a5,0xff
	sub	a2,a2,a3
	snez	a1,a2
	seqz	a5,a2
	li	a2,4096
	sw	a1,-1056(s2)
	sw	a5,-1052(s2)
	addi	a2,a2,1593
	beq	a4,a2,.L1468
	li	a2,4096
	addi	a2,a2,1616
	bne	a4,a2,.L1429
	addi	a5,a5,756
	slli	a5,a5,2
	add	a5,a0,a5
	andi	s3,s3,255
	sw	s3,8(a5)
	lw	a5,-1600(s2)
	blt	s4,a5,.L1466
	bne	a5,zero,.L1439
	j	.L1466
.L1415:
	slli	a3,s3,24
	andi	a2,s3,1
	lw	a5,-1064(s2)
	srai	a3,a3,24
	beq	a2,zero,.L1490
	addi	a3,a3,-1
.L1481:
	andi	a3,a3,0xff
	sub	a5,a5,a3
	snez	a1,a5
	seqz	a5,a5
	j	.L1482
.L1414:
	slli	a3,s3,24
	andi	a2,s3,7
	lw	a5,-1064(s2)
	srai	a3,a3,24
	beq	a2,zero,.L1491
	andi	a2,s3,3
	bne	a2,zero,.L1421
	addi	a3,a3,-4
	andi	a3,a3,0xff
	sub	a5,a3,a5
	snez	a1,a5
	seqz	a5,a5
.L1482:
	li	a2,4096
	sw	a1,-1056(s2)
	sw	a5,-1052(s2)
	addi	a2,a2,1593
	beq	a4,a2,.L1468
	li	a2,4096
	addi	a2,a2,1616
	beq	a4,a2,.L1468
.L1429:
	lw	a4,-1032(s2)
	sub	a3,a3,a4
	snez	a4,a3
	seqz	a3,a3
	sw	a4,-1024(s2)
	sw	a3,-1020(s2)
.L1430:
	addi	a5,a5,756
	slli	a5,a5,2
	add	a5,s1,a5
	andi	s3,s3,255
	sw	s3,8(a5)
	j	.L1451
.L1491:
	addi	a3,a3,-8
	andi	a3,a3,0xff
	sub	a5,a3,a5
	snez	a1,a5
	seqz	a5,a5
	j	.L1482
.L1490:
	addi	a3,a3,-2
	j	.L1481
.L1489:
	addi	a5,a5,-4
	andi	a3,a5,0xff
	sub	a2,a2,a3
	snez	a1,a2
	seqz	a5,a2
	j	.L1482
.L1446:
	lw	a3,-1064(s2)
	addi	a5,s3,-1
	lw	a2,-1032(s2)
	andi	a5,a5,0xff
	sub	a3,a3,a5
	seqz	a1,a3
	sub	a5,a5,a2
	addi	a2,a1,756
	snez	a0,a5
	slli	a2,a2,2
	seqz	a5,a5
	snez	a3,a3
	sw	a5,-1020(s2)
	andi	s3,s3,255
	sw	a1,-1052(s2)
	add	a2,s1,a2
	sw	a3,-1056(s2)
	sw	a0,-1024(s2)
	li	a5,4096
	sw	s3,8(a2)
	addi	a5,a5,1593
	bne	a4,a5,.L1410
.L1478:
	lw	a5,-1600(s2)
	blt	s4,a5,.L1466
	beq	a5,zero,.L1450
	j	.L1439
.L1468:
	addi	a5,a5,756
	slli	a5,a5,2
	add	a5,s1,a5
	andi	s3,s3,255
	sw	s3,8(a5)
.L1419:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1600(a5)
	blt	s4,a5,.L1466
	bne	a5,zero,.L1439
	j	.L1466
.L1434:
	addi	a5,a5,-1
	andi	a3,a5,0xff
	sub	a2,a2,a3
	snez	a2,a2
	li	a5,2
	li	a1,4096
	sw	a2,-1056(s2)
	sw	a5,-1052(s2)
	addi	a2,a1,1593
	beq	a4,a2,.L1469
	li	a2,4096
	addi	a2,a2,1616
	beq	a4,a2,.L1469
	lw	a4,-1032(s2)
	sw	a5,-1020(s2)
	sub	a4,a4,a3
	snez	a4,a4
	sw	a4,-1024(s2)
	j	.L1430
.L1421:
	andi	a2,s3,1
	bne	a2,zero,.L1423
	addi	a3,a3,-2
	andi	a2,a3,0xff
	sub	a5,a2,a5
	snez	a5,a5
	li	a1,2
	li	a2,4096
	sw	a5,-1056(s2)
	sw	a1,-1052(s2)
	addi	a5,a2,1593
	beq	a4,a5,.L1469
	li	a5,4096
	addi	a5,a5,1616
	beq	a4,a5,.L1492
	li	a4,4096
	add	a4,a0,a4
	lw	a2,-1032(a4)
	andi	a5,a3,0xff
	li	a3,2
	sub	a5,a5,a2
	snez	a5,a5
	sw	a5,-1024(a4)
	sw	a3,-1020(a4)
	lw	a5,-1052(a4)
	j	.L1430
.L1469:
	andi	s3,s3,255
	sw	s3,-1056(s2)
	j	.L1419
.L1488:
	andi	s3,s3,255
	li	a5,4096
	sw	s3,-1064(s2)
	sw	a3,-1056(s2)
	sw	zero,-1052(s2)
	sw	a3,-1024(s2)
	sw	zero,-1020(s2)
	addi	a5,a5,1593
	bne	a4,a5,.L1410
	j	.L1478
.L1448:
	lw	a3,-1064(s2)
	addi	a5,s3,-1
	lw	a2,-1032(s2)
	andi	a5,a5,0xff
	sub	a3,a3,a5
	seqz	a1,a3
	sub	a5,a5,a2
	addi	a2,a1,756
	snez	a0,a5
	slli	a2,a2,2
	seqz	a5,a5
	snez	a3,a3
	sw	a5,-1020(s2)
	andi	s3,s3,255
	sw	a1,-1052(s2)
	add	a2,s1,a2
	sw	a3,-1056(s2)
	sw	a0,-1024(s2)
	li	a5,4096
	sw	s3,8(a2)
	addi	a5,a5,1593
	bne	a4,a5,.L1410
	j	.L1476
.L1423:
	addi	a3,a3,-1
	andi	a2,a3,0xff
	li	a1,0
	beq	a2,a5,.L1425
	lw	a5,-1060(s2)
	sub	a5,a2,a5
	snez	a5,a5
	addi	a1,a5,1
.L1425:
	li	a5,4096
	add	a5,s1,a5
	li	a0,3
	li	a2,4096
	sw	a1,-1056(a5)
	sw	a0,-1052(a5)
	addi	a2,a2,1593
	beq	a4,a2,.L1470
	li	a2,4096
	addi	a2,a2,1616
	beq	a4,a2,.L1470
	lw	a4,-1032(a5)
	andi	a3,a3,0xff
	beq	a3,a4,.L1493
	lw	a5,-1028(a5)
	sub	a5,a3,a5
	snez	a5,a5
	addi	a5,a5,1
.L1431:
	li	a4,4096
	add	a4,s1,a4
	li	a3,3
	sw	a5,-1024(a4)
	sw	a3,-1020(a4)
	lw	a5,-1052(a4)
	j	.L1430
.L1470:
	andi	s3,s3,255
	sw	s3,-1052(a5)
	j	.L1419
.L1492:
	li	a5,4096
	andi	s3,s3,255
	add	a5,a0,a5
	sw	s3,-1056(a5)
	j	.L1419
.L1493:
	li	a5,0
	j	.L1431
	.size	flm_flag_normal_p, .-flm_flag_normal_p
	.section	.rodata.str1.4
	.align	2
.LC189:
	.string	"bPreDropFrameFlag = %d"
	.text
	.align	1
	.type	h264AdapCallback_updateEncodeParamImmediately, @function
h264AdapCallback_updateEncodeParamImmediately:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,1644(a0)
	li	a5,4096
	add	a5,a0,a5
	lw	a3,-1600(a5)
	mv	s1,a0
	lw	a5,852(a0)
	mv	s2,a1
	beq	a4,zero,.L1495
.L1498:
	lw	a4,848(s1)
	ble	a4,zero,.L1497
	lw	a4,1648(s1)
	lw	a3,1652(s1)
	addi	a2,a4,1
	sw	a2,1648(s1)
	bne	a3,zero,.L1528
.L1499:
	li	a3,18
	li	a4,4096
	sw	zero,1644(s1)
.L1527:
	sw	a3,820(s1)
	add	a4,s1,a4
	lw	a3,-940(a4)
	addi	a3,a3,1
	sw	a3,-940(a4)
.L1500:
	lw	a4,864(s1)
	blt	a4,a5,.L1529
	sw	a4,864(s1)
	sw	a5,860(s1)
	li	a4,2
	j	.L1512
.L1495:
	bgt	a5,zero,.L1530
.L1497:
	lw	a4,1648(s1)
	bne	a4,zero,.L1531
.L1501:
	lw	a4,820(s1)
	li	a3,18
	beq	a4,a3,.L1500
	andi	a4,a4,0xff
.L1512:
	li	a5,4096
	sb	a4,816(s1)
	add	a5,s1,a5
	lbu	a1,-1580(a5)
	mv	a0,s1
	call	_H264GetPoc
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L1532
.L1502:
	lw	a4,80(s1)
	lw	a5,1624(s1)
	or	a5,a4,a5
	bne	a5,zero,.L1503
	li	a5,12288
	add	a5,s1,a5
	lw	a4,-2032(a5)
	li	a5,3
	beq	a4,a5,.L1533
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1572(a5)
	mv	a0,s1
	bne	a5,zero,.L1505
	call	flm_flag_normal_p
.L1506:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1056(a5)
	sw	a4,0(s2)
	lw	a5,-1052(a5)
	j	.L1510
.L1533:
	mv	a0,s1
	call	flm_flag_double_p
	lw	a4,80(s1)
.L1503:
	li	a5,1
	beq	a4,a5,.L1508
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1572(a5)
.L1509:
	beq	a5,zero,.L1506
.L1507:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1040(a5)
	sw	a4,0(s2)
	lw	a5,-1036(a5)
.L1510:
	sw	a5,4(s2)
	lw	a5,820(s1)
	li	a0,0
	sw	a5,8(s2)
	lw	a5,852(s1)
	sw	a5,12(s2)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L1531:
	lw	a4,848(s1)
	rem	a4,a4,a3
	bne	a4,zero,.L1501
	li	a3,18
	li	a4,4096
	sw	zero,1648(s1)
	sw	zero,848(s1)
	j	.L1527
.L1508:
	li	a5,4096
	sw	zero,80(s1)
	add	a5,s1,a5
	lw	a5,-1572(a5)
	j	.L1509
.L1530:
	rem	a4,a5,a3
	beq	a4,zero,.L1497
	ble	a3,a4,.L1497
	li	a4,12288
	add	a4,a0,a4
	lw	a2,-1400(a4)
	sw	a2,1644(a0)
	sw	zero,-1400(a4)
	beq	a2,zero,.L1497
	j	.L1498
.L1529:
	mv	a4,a5
	sw	a4,864(s1)
	sw	a5,860(s1)
	li	a4,2
	j	.L1512
.L1528:
	sw	zero,1652(s1)
	sw	zero,848(s1)
	sw	a4,1648(s1)
	j	.L1499
.L1505:
	call	flm_flag_smart_p
	j	.L1507
.L1532:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,672
	lla	a3,.LANCHOR0+620
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,80(s1)
	lla	a0,.LC189
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1502
	.size	h264AdapCallback_updateEncodeParamImmediately, .-h264AdapCallback_updateEncodeParamImmediately
	.align	1
	.globl	h264GetVeCapability
	.type	h264GetVeCapability, @function
h264GetVeCapability:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	s2,SIZE_OF_CORE_AW_H264
	beq	s2,zero,.L1538
	sw	s1,4(sp)
	lla	a1,h264_capatility
	lw	a3,124(a0)
	mv	a5,a1
	li	s1,0
	j	.L1539
.L1537:
	addi	s1,s1,1
	beq	s1,s2,.L1542
.L1539:
	lw	a4,0(a5)
	addi	a5,a5,36
	bne	a3,a4,.L1537
	slli	a5,s1,3
	add	a5,a5,s1
	slli	a5,a5,2
	addi	a0,a0,144
	add	a1,a1,a5
	li	a2,36
	call	memcpy
	beq	s2,s1,.L1542
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	li	a0,1
	addi	sp,sp,16
	jr	ra
.L1542:
	lw	s1,4(sp)
.L1538:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	h264GetVeCapability, .-h264GetVeCapability
	.section	.rodata.str1.4
	.align	2
.LC190:
	.string	"%s: %s <%s:%u>: \033[40;31merror: the request size is %ux%u, but the ve support max size is %ux%u...\n\033[0m\n"
	.align	2
.LC191:
	.string	"%s: %s <%s:%u>: warning: the request size is %ux%u, maybe less than ve support min size ...\n\n"
	.align	2
.LC192:
	.string	"%s: %s <%s:%u>: \033[40;31mthe ic do not support the format VENC_PIXEL_AFBC_AW\n\033[0m\n"
	.align	2
.LC193:
	.string	"%s: %s <%s:%u>: \033[40;31mthe ic do not support the format VENC_PIXEL_LBC_AW\n\033[0m\n"
	.align	2
.LC194:
	.string	"%s: %s <%s:%u>: \033[40;31merror: ve do not support the color_format %d...\n\033[0m\n"
	.text
	.align	1
	.globl	h264CheckCapability
	.type	h264CheckCapability, @function
h264CheckCapability:
	addi	sp,sp,-32
	li	a4,4096
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	add	a4,a0,a4
	lw	a5,-1684(a4)
	lw	a7,172(a0)
	bgtu	a5,a7,.L1544
	lw	a6,-1680(a4)
	lw	a3,176(a0)
	bgtu	a6,a3,.L1544
	li	a3,95
	bleu	a5,a3,.L1547
	li	a3,47
	bleu	a6,a3,.L1547
	lw	a5,-1796(a4)
	li	a3,18
	beq	a5,a3,.L1549
	bleu	a5,a3,.L1550
	li	a4,19
	bne	a5,a4,.L1558
	lw	a4,124(a0)
	li	a5,135168
	addi	a5,a5,271
	bleu	a4,a5,.L1559
.L1553:
	li	a5,4096
	add	a0,a0,a5
	li	a5,1
	sw	a5,508(a0)
.L1555:
	lw	ra,28(sp)
	lw	s0,24(sp)
	li	a0,0
	addi	sp,sp,32
	jr	ra
.L1550:
	lw	a3,124(a0)
	li	a5,4096
	addi	a5,a5,1799
	bgtu	a3,a5,.L1553
	sw	zero,508(a4)
	j	.L1555
.L1549:
	lw	a4,124(a0)
	li	a5,135168
	addi	a5,a5,15
	bgtu	a4,a5,.L1553
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1560
.L1546:
	li	a0,-1
.L1561:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L1558:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bgtu	a3,a4,.L1546
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-1391
	lla	a3,.LANCHOR0+668
	lla	a2,.LC5
	lla	a0,.LC194
	call	_printk
	li	a0,-1
	j	.L1561
.L1544:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bgtu	a3,a4,.L1546
	li	a4,4096
	add	a4,a0,a4
	lw	a3,176(a0)
	lw	a6,-1680(a4)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	sw	a3,0(sp)
	addi	a4,a4,-1468
	lla	a3,.LANCHOR0+668
	lla	a2,.LC5
	lla	a0,.LC190
	call	_printk
	li	a0,-1
	j	.L1561
.L1547:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bgtu	a3,a4,.L1546
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,-1457
	lla	a3,.LANCHOR0+668
	lla	a2,.LC5
	lla	a0,.LC191
	call	_printk
	li	a0,-1
	j	.L1561
.L1559:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L1546
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1399
	lla	a3,.LANCHOR0+668
	lla	a2,.LC5
	lla	a0,.LC193
	call	_printk
	li	a0,-1
	j	.L1561
.L1560:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1408
	lla	a3,.LANCHOR0+668
	lla	a2,.LC5
	lla	a0,.LC192
	call	_printk
	li	a0,-1
	j	.L1561
	.size	h264CheckCapability, .-h264CheckCapability
	.align	1
	.globl	h264InitDefaultParam
	.type	h264InitDefaultParam, @function
h264InitDefaultParam:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	li	a3,4096
	li	a5,18
	li	a2,28672
	sw	a5,820(a0)
	sw	zero,848(a0)
	add	a5,a0,a3
	li	a1,2097152
	addi	a2,a2,1328
	li	a4,69632
	sw	a2,-1588(a5)
	sw	a1,-1592(a5)
	sw	a1,-932(a5)
	addi	a4,a4,273
	sw	a4,1384(a0)
	li	a2,16846848
	li	a4,25
	mv	s1,a0
	sw	a4,-1600(a5)
	sw	zero,-1596(a5)
	li	a4,1
	addi	a2,a2,-1012
	li	a6,45
	li	t3,2
	li	t1,77
	li	a7,41
	li	a0,10
	li	a1,30
	sw	a2,780(s1)
	sw	zero,192(s1)
	sw	zero,1644(s1)
	sh	zero,804(s1)
	sb	zero,806(s1)
	sw	zero,808(s1)
	sw	zero,812(s1)
	sw	zero,788(s1)
	sb	zero,792(s1)
	sw	t3,1420(s1)
	sw	t1,772(s1)
	sw	a7,776(s1)
	sw	a4,1388(s1)
	sb	a4,825(s1)
	sb	a4,826(s1)
	sw	a6,1400(s1)
	sw	a6,1408(s1)
	sw	a0,1404(s1)
	sw	a0,1412(s1)
	sw	a1,1424(s1)
	sw	a1,1432(s1)
	sw	a3,-1612(a5)
	sw	a3,-1608(a5)
	sw	zero,-1576(a5)
	lw	a2,124(s1)
	li	a3,131072
	sw	zero,1588(s1)
	sw	a4,1472(s1)
	addi	a3,a3,16
	bgtu	a2,a3,.L1571
	sw	zero,-1572(a5)
	sb	zero,1656(s1)
	sw	zero,796(s1)
	li	a3,0
.L1564:
	li	a5,4096
	sb	a3,784(s1)
	add	a5,s1,a5
	li	a3,1
	li	a1,80
	li	a2,200
	li	s2,12288
	add	s2,s1,s2
	sw	a1,840(a5)
	sw	a2,844(a5)
	sw	a3,-368(a5)
	sb	a3,1004(a5)
	sw	zero,512(a5)
	li	s3,257
	sh	s3,-2040(s2)
	li	a1,1000
	li	a2,32
	sw	a1,1672(a5)
	sw	a1,1676(a5)
	sw	a2,856(a5)
	sw	a2,860(a5)
	sw	a4,-2032(s2)
	sb	zero,-2036(s2)
	sw	zero,-2024(s2)
	li	a1,3
	li	a2,5
	li	a4,20
	sw	a1,824(a5)
	sw	a2,828(a5)
	sw	a4,804(a5)
	sw	zero,-1828(a5)
	sb	zero,818(a5)
	sw	zero,836(a5)
	sw	zero,832(a5)
	sb	zero,817(a5)
	li	a4,402722816
	sb	zero,-1412(s2)
	li	a2,12
	addi	a4,a4,518
	sw	a3,1648(a5)
	sb	a2,1540(a5)
	sw	a4,1592(a5)
	li	a1,800
	li	a4,7
	li	a5,35
	li	a2,300
	li	a3,500
	sw	a4,-1552(s2)
	sw	a5,-1568(s2)
	sw	a1,-1548(s2)
	sw	a2,-1560(s2)
	sw	a3,-1556(s2)
	mv	a0,s1
	sw	zero,-1564(s2)
	call	VbrCtxParamInit
	li	a0,20480
	addi	a0,a0,760
	add	a0,s1,a0
	call	VbrOptSetDefault
	li	a5,16384
	sh	zero,-1006(s2)
	sb	zero,-1019(s2)
	sh	zero,-1018(s2)
	sb	zero,-1016(s2)
	sh	s3,-1022(s2)
	add	a5,s1,a5
	li	a4,256
	li	s4,20480
	sb	zero,208(a5)
	sb	zero,1760(a5)
	sw	a4,196(a5)
	sw	a4,200(a5)
	sw	a4,204(a5)
	sw	a4,1748(a5)
	sw	a4,1752(a5)
	sw	a4,1756(a5)
	add	s1,s1,s4
	sw	a4,-796(s1)
	sw	a4,-792(s1)
	sw	a4,-788(s1)
	sb	zero,-784(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L1571:
	li	a3,135168
	sw	zero,-1572(a5)
	addi	a5,a3,800
	andi	a3,a2,-3
	beq	a3,a5,.L1572
	li	a5,135168
	addi	a5,a5,1040
	mv	a3,a4
	li	a4,3
	bne	a2,a5,.L1564
	mv	a4,a3
	j	.L1564
.L1572:
	mv	a3,a4
	mv	a4,a3
	j	.L1564
	.size	h264InitDefaultParam, .-h264InitDefaultParam
	.section	.rodata.str1.4
	.align	2
.LC195:
	.string	"%s: %s <%s:%u>: \033[40;31mCreate h264Context error.\033[0m\n"
	.align	2
.LC196:
	.string	"%s: %s <%s:%u>: \033[40;31mMUTEX_INIT failed.\033[0m\n"
	.align	2
.LC197:
	.string	"%s: %s <%s:%u>: \033[40;31mmutex_sei init failed.\033[0m\n"
	.align	2
.LC198:
	.string	"%s: %s <%s:%u>: \033[40;31merror: the driver do not support the ic %04x\033[0m\n"
	.align	2
.LC199:
	.string	"get the inter h264 encoder api **********************************"
	.text
	.align	1
	.globl	H264EncOpenVer2
	.type	H264EncOpenVer2, @function
H264EncOpenVer2:
	addi	sp,sp,-32
	li	a5,28672
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	mv	s1,a0
	addi	a0,a5,-1736
	mv	s3,a1
	call	vmalloc
	beq	a0,zero,.L1596
	li	a2,28672
	addi	a2,a2,-1736
	li	a1,0
	mv	s2,a0
	call	memset
	mv	a0,s2
	call	kernel_mutex_init
	bne	a0,zero,.L1597
	li	a0,28672
	addi	a0,a0,-1780
	add	a0,s2,a0
	call	kernel_mutex_init
	bne	a0,zero,.L1598
	sw	s4,8(sp)
	lw	a2,32(s1)
	lw	a3,36(s1)
	lw	a4,40(s1)
	li	a5,4096
	add	a5,s2,a5
	lw	s4,SIZE_OF_CORE_AW_H264
	sw	a2,-392(a5)
	sw	a3,-388(a5)
	sw	a4,-384(a5)
	lla	a1,h264_capatility
	sw	s3,124(s2)
	mv	a5,a1
	li	s1,0
	bne	s4,zero,.L1588
	j	.L1586
.L1585:
	addi	s1,s1,1
	beq	s1,s4,.L1586
.L1588:
	lw	a4,0(a5)
	addi	a5,a5,36
	bne	s3,a4,.L1585
	slli	a5,s1,3
	add	a5,a5,s1
	slli	a5,a5,2
	add	a1,a1,a5
	li	a2,36
	addi	a0,s2,144
	call	memcpy
	beq	s1,s4,.L1586
	mv	a0,s2
	call	h264InitDefaultParam
	li	a5,4096
	add	a5,s2,a5
	li	a4,8388608
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	sw	a4,-980(a5)
	lla	a5,e214_h264_api
	sw	a5,24(s2)
	li	a4,2
	bleu	a3,a4,.L1589
.L1590:
	lw	a5,0(a5)
	li	s1,4096
	add	s1,s2,s1
	jalr	a5
	li	a5,16384
	sw	a0,20(s2)
	add	a5,a0,a5
	sb	zero,728(a5)
	lw	a2,-1680(s1)
	lw	a1,-1684(s1)
	mv	s3,a0
	call	h264InitDefault3dParam
	li	a1,4096
	li	a0,12288
	addi	a1,a1,1852
	addi	a0,a0,-1264
	add	a1,s3,a1
	add	a0,s2,a0
	li	a2,116
	call	memcpy
	lw	a2,-1680(s1)
	lw	a1,-1684(s1)
	mv	a0,s3
	li	a4,4
	li	a3,0
	call	CommonInitMotionSearch
	li	a1,16384
	li	a0,12288
	addi	a1,a1,528
	addi	a0,a0,-1320
	add	a1,s3,a1
	add	a0,s2,a0
	li	a2,56
	call	memcpy
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s4,8(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L1598:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1599
.L1581:
	mv	a0,s2
	call	vfree
.L1576:
	li	s2,0
.L1601:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L1597:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L1581
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1022
	lla	a3,.LANCHOR0+688
	lla	a2,.LC5
	lla	a0,.LC196
	call	_printk
	j	.L1581
.L1586:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1600
	lw	s4,8(sp)
	li	s2,0
	j	.L1601
.L1596:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L1576
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1014
	lla	a3,.LANCHOR0+688
	lla	a2,.LC5
	lla	a0,.LC195
	call	_printk
	li	s2,0
	j	.L1601
.L1600:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,s3
	addi	a4,a4,1041
	lla	a3,.LANCHOR0+688
	lla	a2,.LC5
	lla	a0,.LC198
	call	_printk
	lw	s4,8(sp)
	li	s2,0
	j	.L1601
.L1599:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1028
	lla	a3,.LANCHOR0+688
	lla	a2,.LC5
	lla	a0,.LC197
	call	_printk
	j	.L1581
.L1589:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,8192
	addi	a4,a4,-932
	lla	a3,.LANCHOR0+704
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC199
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,24(s2)
	j	.L1590
	.size	H264EncOpenVer2, .-H264EncOpenVer2
	.section	.rodata.str1.4
	.align	2
.LC200:
	.string	"%s: %s <%s:%u>: \033[40;31mh264Context->pBSMamager == NULL\033[0m\n"
	.align	2
.LC201:
	.string	"%s: %s <%s:%u>: Enc->vbv_size(%d) != nStreamBufferSize(%d) Set the vbv_size to the actual palloc size\n"
	.align	2
.LC202:
	.string	"%s: %s <%s:%u>: \033[40;31mpSeiInfo malloc failed!\033[0m\n"
	.text
	.align	1
	.globl	h264InitMemory
	.type	h264InitMemory, @function
h264InitMemory:
	addi	sp,sp,-32
	li	a4,4096
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	add	a4,a0,a4
	addi	s0,sp,32
	lw	a1,-1000(a4)
	li	a3,1
	mv	s1,a0
	lw	s3,-1788(a4)
	lw	a5,-1784(a4)
	lw	a6,-1780(a4)
	lbu	a0,-1772(a4)
	beq	a1,a3,.L1603
	lw	a2,-980(a4)
.L1604:
	li	s2,4096
	add	s2,s1,s2
	lw	a3,-1696(s2)
	mv	a4,s3
	call	BitStreamCreate
	sw	a0,-948(s2)
	beq	a0,zero,.L1651
	lw	a5,-980(s2)
	lw	a6,36(a0)
	beq	a5,a6,.L1609
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L1652
.L1610:
	li	a5,4096
	add	a5,s1,a5
	sw	a6,-980(a5)
.L1609:
	li	s2,4096
	add	s2,s1,s2
	call	BitStreamBaseAddress
	mv	a5,a0
	lw	a0,-948(s2)
	sw	a5,-964(s2)
	call	BitStreamBasePhyAddress
	mv	a5,a0
	lw	a0,-948(s2)
	srli	a5,a5,8
	sw	a5,-976(s2)
	call	BitStreamEndPhyAddress
	mv	a5,a0
	lw	a0,-948(s2)
	srli	a5,a5,8
	sw	a5,-972(s2)
	call	BitStreamBufferSize
	lw	a4,-964(s2)
	lw	a5,388(s2)
	sw	a0,-968(s2)
	add	a4,a4,a0
	sw	a4,-960(s2)
	li	a3,8
	li	a4,4
	beq	a5,a3,.L1611
	addi	a5,a5,-4
	seqz	a5,a5
	addi	a4,a5,2
.L1611:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-1572(a5)
	sw	a4,-1068(a5)
	beq	a3,zero,.L1612
	addi	a4,a4,1
	sw	a4,-1068(a5)
.L1612:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,512(a5)
	beq	a4,zero,.L1613
	lw	a4,-1068(a5)
	addi	a4,a4,1
	sw	a4,-1068(a5)
.L1613:
	li	a5,12288
	add	a5,s1,a5
	lw	a4,-2024(a5)
	beq	a4,zero,.L1614
	lw	a4,-2032(a5)
	li	a5,3
	beq	a4,a5,.L1653
.L1614:
	li	a5,12288
	add	a5,s1,a5
	lbu	a5,-2020(a5)
	bne	a5,zero,.L1654
.L1615:
	li	a5,28672
	add	a5,s1,a5
	lbu	a4,-1836(a5)
	beq	a4,zero,.L1616
	li	a4,4096
	add	a4,s1,a4
	lw	a3,-1796(a4)
	li	a2,11
	addi	a1,a3,-8
	bgtu	a1,a2,.L1617
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L1655
.L1618:
	li	a5,28672
	add	a5,s1,a5
	sb	zero,-1836(a5)
.L1616:
	lw	a0,kmalloc_caches+36
	li	a1,4096
	addi	a1,a1,-576
	li	a2,388
	call	kmalloc_trace
	li	a4,28672
	add	a4,s1,a4
	sw	a0,-1832(a4)
	li	s2,4096
	beq	a0,zero,.L1656
	li	a2,388
	li	a1,0
	call	memset
	li	a0,0
.L1602:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L1654:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1068(a5)
	addi	a4,a4,1
	sw	a4,-1068(a5)
	j	.L1615
.L1617:
	lw	a5,-1868(a5)
	bne	a5,zero,.L1616
	lw	a2,-1816(a4)
	lw	a5,-1812(a4)
	li	a0,28672
	addi	a2,a2,31
	addi	a5,a5,127
	andi	a2,a2,-32
	andi	a5,a5,-128
	addi	a0,a0,-1888
	addi	a3,a3,-4
	li	a4,3
	mul	a2,a2,a5
	add	a0,s1,a0
	bleu	a3,a4,.L1619
	srli	a2,a2,1
.L1619:
	li	a1,4096
	addi	a1,a1,-392
	add	a1,s1,a1
	lla	a7,.LC107
	li	a6,0
	li	a5,1
	li	a4,0
	li	a3,0
	call	PallocOneIonBuf
	bne	a0,zero,.L1657
	li	s2,28672
	add	s2,s1,s2
	lw	a2,-1884(s2)
	lw	a0,-1868(s2)
	li	a1,128
	call	memset
	lw	a2,-1880(s2)
	lw	a1,-1868(s2)
	li	a3,4
	mv	a0,s3
	call	__EncAdapterMemFlushCache
	lw	a5,20(s1)
	li	a4,16384
	lw	a3,-1880(s2)
	add	a5,a5,a4
	lw	a4,712(a5)
	add	a4,a4,a3
	sw	a4,712(a5)
	j	.L1616
.L1603:
	lw	a2,-996(a4)
	sw	a2,-980(a4)
	j	.L1604
.L1653:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1068(a5)
	addi	a4,a4,1
	sw	a4,-1068(a5)
	li	a5,12288
	add	a5,s1,a5
	lbu	a5,-2020(a5)
	beq	a5,zero,.L1615
	j	.L1654
.L1651:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1606
	li	a5,12288
	add	a5,s1,a5
	li	a4,-1
	sw	a4,-1968(a5)
.L1607:
	li	a1,4096
	li	a0,28672
	addi	a1,a1,-392
	addi	a0,a0,-1888
	add	a0,s1,a0
	add	a1,s1,a1
	li	s2,28672
	call	PfreeOneIonBuf
	add	s1,s1,s2
	lw	a0,-1832(s1)
	beq	a0,zero,.L1622
	call	kfree
	sw	zero,-1832(s1)
.L1622:
	li	a0,-1
	j	.L1602
.L1657:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L1622
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1053
	lla	a3,.LANCHOR0+724
	lla	a2,.LC5
	lla	a0,.LC108
	call	_printk
	li	a0,-1
	j	.L1602
.L1656:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1658
	add	s2,s1,s2
	lw	a0,-948(s2)
.L1608:
	beq	a0,zero,.L1607
	call	BitStreamDestroy
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-948(a5)
	j	.L1607
.L1658:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	addi	a4,s2,-1040
	lla	a3,.LANCHOR0+724
	lla	a2,.LC5
	lla	a0,.LC202
	call	_printk
	add	s2,s1,s2
	lw	a0,-948(s2)
	j	.L1608
.L1606:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1116
	lla	a3,.LANCHOR0+724
	lla	a2,.LC5
	lla	a0,.LC200
	call	_printk
	li	a5,12288
	add	a5,s1,a5
	li	a4,-1
	lw	a0,-948(s2)
	sw	a4,-1968(a5)
	j	.L1608
.L1655:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1064
	lla	a3,.LANCHOR0+724
	lla	a2,.LC5
	lla	a0,.LC105
	call	_printk
	j	.L1618
.L1652:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,-1110
	lla	a3,.LANCHOR0+724
	lla	a2,.LC5
	lla	a0,.LC201
	call	_printk
	lw	a0,-948(s2)
	lw	a6,36(a0)
	j	.L1610
	.size	h264InitMemory, .-h264InitMemory
	.align	1
	.globl	h264InitRegInfo
	.type	h264InitRegInfo, @function
h264InitRegInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	lw	a4,772(a0)
	li	a5,100
	beq	a4,a5,.L1672
	sb	zero,784(a0)
	li	t6,1
.L1661:
	li	a6,4096
	add	a3,a0,a6
	lw	a5,-1660(a3)
	li	a4,-1431654400
	addi	a4,a4,-1365
	addi	a5,a5,47
	mulhu	a5,a5,a4
	lw	s1,1432(a0)
	lw	t0,788(a0)
	lbu	a4,782(a0)
	lbu	t3,1656(a0)
	lbu	t2,805(a0)
	lbu	t5,806(a0)
	li	t4,1
	andi	s1,s1,63
	li	a2,12288
	andi	a5,a5,480
	slli	a5,a5,5
	andi	t0,t0,31
	lw	t1,808(a0)
	add	a2,a0,a2
	or	a5,a5,s1
	slli	t0,t0,16
	andi	a4,a4,1
	and	t3,t3,t4
	lbu	a1,-2040(a2)
	li	s1,-2147483648
	or	a5,a5,t0
	slli	t3,t3,21
	slli	a4,a4,8
	andi	t2,t2,3
	lbu	a2,-2039(a2)
	lw	a7,812(a0)
	sw	t4,1392(a0)
	slli	t2,t2,10
	or	a4,a4,s1
	slli	t6,t6,27
	or	a5,a5,t3
	andi	t5,t5,3
	slli	t5,t5,12
	or	a4,a4,t2
	or	a5,a5,t6
	andi	t1,t1,15
	lw	t6,-1564(a3)
	lw	t2,-1568(a3)
	seqz	a1,a1
	slli	t1,t1,16
	or	a4,a4,t5
	addi	t0,a6,512
	lw	t5,-1556(a3)
	or	a4,a4,t1
	or	t0,a1,t0
	lw	t1,-1560(a3)
	li	a1,-138412032
	seqz	a2,a2
	andi	a7,a7,15
	li	t3,1593835520
	slli	a7,a7,20
	and	t6,t6,a1
	slli	a2,a2,14
	addi	t3,t3,32
	li	s1,-3604480
	li	a1,536870912
	or	a4,a4,a7
	and	t3,t2,t3
	or	a2,a2,t0
	and	a7,t5,s1
	addi	a1,a1,-256
	or	a5,a5,t6
	and	a1,t1,a1
	or	a4,a4,t3
	or	a2,a2,a7
	sw	a1,-1560(a3)
	sw	a5,-1564(a3)
	sw	zero,-364(a3)
	sw	a4,-1568(a3)
	sw	a2,-1556(a3)
	lw	a5,1436(a0)
	sw	t4,1472(a0)
	seqz	a1,a5
	sw	a1,1480(a0)
	bne	a5,zero,.L1662
	lw	a5,-1680(a3)
	bgtu	a5,a6,.L1662
.L1663:
	li	a4,4096
	add	a4,a0,a4
	lw	a3,-348(a4)
	li	a5,0
	bne	a3,zero,.L1664
	lw	a5,-1684(a4)
	sltiu	a5,a5,193
	seqz	a5,a5
.L1664:
	li	a4,4096
	sw	a5,1580(a0)
	add	a4,a0,a4
	li	a5,32
	sb	a5,-1527(a4)
	sw	zero,-1100(a4)
	lbu	a2,1657(a0)
	lbu	a5,818(a4)
	lbu	a3,1004(a4)
	slli	a2,a2,1
	slli	a5,a5,2
	lbu	a6,-1545(a4)
	andi	a2,a2,2
	andi	a5,a5,4
	slli	a3,a3,3
	or	a5,a5,a2
	andi	a3,a3,8
	or	a5,a5,a3
	slli	a1,a1,7
	or	a5,a5,a1
	andi	a3,a6,113
	lw	a2,500(a4)
	or	a5,a5,a3
	sw	zero,-1552(a4)
	sb	a5,-1545(a4)
	beq	a2,zero,.L1665
	li	a5,12288
	add	a5,a0,a5
	sb	zero,-2039(a5)
	lw	a5,-1556(a4)
	li	a3,1064960
	addi	a3,a3,16
	or	a5,a5,a3
	sw	a5,-1556(a4)
.L1665:
	li	a5,4096
	add	a5,a0,a5
	lw	a4,808(a5)
	lbu	a2,800(a5)
	lbu	a3,788(a5)
	lw	a7,792(a5)
	lw	a6,796(a5)
	slli	a4,a4,9
	andi	a2,a2,1
	slli	a2,a2,8
	lbu	a1,816(a5)
	andi	a4,a4,1536
	andi	a3,a3,1
	or	a4,a4,a2
	slli	a3,a3,11
	lbu	a2,864(a5)
	andi	a7,a7,255
	or	a4,a4,a3
	slli	a7,a7,12
	lw	a3,828(a5)
	andi	a6,a6,15
	or	a4,a4,a7
	slli	a6,a6,20
	andi	a1,a1,1
	or	a4,a4,a6
	slli	a1,a1,24
	lw	a6,824(a5)
	andi	a2,a2,1
	or	a4,a4,a1
	slli	a2,a2,25
	lw	t1,804(a5)
	andi	a3,a3,7
	or	a4,a4,a2
	slli	a3,a3,26
	or	a4,a4,a3
	lw	a1,844(a5)
	slli	a3,a6,29
	lw	a2,840(a5)
	or	a4,a4,a3
	andi	a7,t1,0xff
	or	a4,a4,a7
	sw	a4,-1532(a5)
	sh	zero,-1512(a5)
	sb	a1,-1510(a5)
	sb	a2,-1509(a5)
	lw	a3,124(a0)
	li	a4,135168
	addi	a4,a4,15
	bleu	a3,a4,.L1666
	lhu	a4,-1522(a5)
	lw	a1,836(a5)
	lw	a2,832(a5)
	li	a0,-16384
	li	a3,4096
	and	a4,a4,a0
	addi	a3,a3,-994
	or	a4,a4,a3
	sh	a4,-1522(a5)
	sb	a1,-1524(a5)
	sb	a2,-1523(a5)
.L1666:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
.L1662:
	sw	zero,1472(a0)
	j	.L1663
.L1672:
	lbu	t6,784(a0)
	seqz	t6,t6
	j	.L1661
	.size	h264InitRegInfo, .-h264InitRegInfo
	.section	.rodata.str1.4
	.align	2
.LC203:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC sps pps buffer failed\033[0m\n"
	.align	2
.LC204:
	.string	"%s: %s <%s:%u>: swpb spsLen = %d, ppsLen = %d\n"
	.align	2
.LC205:
	.string	"%s: %s <%s:%u>: sw spspps data = %x %x %x %x %x %x %x %x\n"
	.align	2
.LC206:
	.string	"%s: %s <%s:%u>: \033[40;31msps pps is too long :%d\033[0m\n"
	.align	2
.LC207:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC sps pExtraData failed\033[0m\n"
	.text
	.align	1
	.globl	h264InitSpsPps
	.type	h264InitSpsPps, @function
h264InitSpsPps:
	addi	sp,sp,-96
	sw	s2,80(sp)
	li	s2,4096
	sw	ra,92(sp)
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	addi	s0,sp,96
	add	s2,a0,s2
	mv	s1,a0
	lw	a0,-948(s2)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	lw	s3,136(s1)
	call	BitStreamWriteOffset
	lw	a0,-948(s2)
	call	BitStreamFreeBufferSize
	lw	a0,204(s1)
	beq	a0,zero,.L1693
.L1674:
	li	a2,128
	li	a1,0
	call	memset
	lw	a5,204(s1)
	mv	a2,s3
	mv	a1,s1
	addi	a4,a5,128
	addi	a0,s0,-60
	sw	a5,-52(s0)
	sw	a5,-48(s0)
	sw	a5,-60(s0)
	sw	a4,-56(s0)
	sw	zero,-40(s0)
	sw	zero,-44(s0)
	call	_InitSPS
	sw	a0,212(s1)
	mv	a2,s3
	addi	a0,s0,-60
	mv	a1,s1
	call	_InitPPS
	lw	a3,212(s1)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	add	a5,a0,a3
	sw	a0,216(s1)
	sw	a5,208(s1)
	li	s2,3
	bleu	a4,s2,.L1694
.L1681:
	li	a4,128
	bleu	a5,a4,.L1695
	lw	a3,0(s4)
	li	a4,6
	bleu	a3,a4,.L1696
.L1683:
	li	s2,4096
	add	s2,s1,s2
	lw	a4,-948(s2)
	li	a5,1
	lbu	s3,0(a4)
	beq	s3,a5,.L1684
.L1688:
	li	a0,0
.L1673:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1697
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	addi	sp,sp,96
	jr	ra
.L1684:
	lw	a5,204(s1)
	beq	a5,zero,.L1698
	li	a2,128
	li	a1,0
	mv	a0,a5
	call	memset
	lw	a1,-948(s2)
	li	a2,100
	li	a3,51
	li	a4,-1
	lw	s2,24(a1)
	sb	a4,4(a0)
	sb	s3,0(a0)
	sb	s3,5(a0)
	sb	a2,1(a0)
	sb	a3,3(a0)
	lw	a3,212(s1)
	mv	a5,a0
	addi	a4,a0,8
	addi	a3,a3,-4
	srai	a3,a3,8
	sb	a3,6(a0)
	lw	a3,212(s1)
	addi	a1,s2,4
	mv	a0,a4
	addi	a3,a3,-4
	sb	a3,7(a5)
	lw	a2,212(s1)
	addi	a2,a2,-4
	call	memcpy
	lw	a1,212(s1)
	addi	a5,a1,-4
	add	a5,a0,a5
	sb	s3,0(a5)
	lw	a4,216(s1)
	addi	a1,a1,4
	addi	a0,a5,3
	addi	a4,a4,-4
	srai	a4,a4,8
	sb	a4,1(a5)
	lw	a4,216(s1)
	add	a1,s2,a1
	addi	a4,a4,-4
	sb	a4,2(a5)
	lw	a2,216(s1)
	addi	a2,a2,-4
	call	memcpy
	lw	a5,216(s1)
	lw	a4,212(s1)
	add	a5,a5,a4
	addi	a5,a5,3
	sw	a5,208(s1)
	j	.L1688
.L1695:
	addi	a1,s1,204
	mv	a0,s1
	call	_H264CheckHeaderIntervalFlag
	j	.L1683
.L1693:
	lw	a0,kmalloc_caches+28
	li	a1,4096
	addi	a1,a1,-576
	li	a2,128
	call	kmalloc_trace
	sw	a0,204(s1)
	bne	a0,zero,.L1674
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L1699
.L1676:
	li	a0,-1
	j	.L1673
.L1698:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L1676
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-816
	lla	a3,.LANCHOR0+740
	lla	a2,.LC5
	lla	a0,.LC207
	call	_printk
	li	a0,-1
	j	.L1673
.L1697:
	call	__stack_chk_fail
.L1696:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-827
	lla	a3,.LANCHOR0+740
	lla	a2,.LC5
	lla	a0,.LC206
	call	_printk
	j	.L1683
.L1694:
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,12(s3)
	li	a4,4096
	mv	a5,a3
	mv	a6,a0
	addi	a4,a4,-847
	lla	a3,.LANCHOR0+740
	lla	a2,.LC5
	lla	a0,.LC204
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s2,.L1678
.L1692:
	lw	a5,208(s1)
	j	.L1681
.L1699:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-864
	lla	a3,.LANCHOR0+740
	lla	a2,.LC5
	lla	a0,.LC203
	call	_printk
	li	a0,-1
	j	.L1673
.L1678:
	lw	a0,204(s1)
	lw	a1,12(s3)
	li	a4,4096
	lbu	a3,7(a0)
	lbu	a5,0(a0)
	lbu	a7,2(a0)
	lbu	a6,1(a0)
	sw	a3,16(sp)
	lbu	a3,6(a0)
	addi	a4,a4,-846
	lla	a2,.LC5
	sw	a3,12(sp)
	lbu	a3,5(a0)
	sw	a3,8(sp)
	lbu	t1,4(a0)
	lla	a3,.LANCHOR0+740
	sw	t1,4(sp)
	lbu	t1,3(a0)
	lla	a0,.LC205
	sw	t1,0(sp)
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s2,.L1692
	lw	a0,204(s1)
	lw	a1,12(s3)
	li	a4,4096
	lbu	a3,15(a0)
	lbu	a5,8(a0)
	lbu	a7,10(a0)
	lbu	a6,9(a0)
	sw	a3,16(sp)
	lbu	a3,14(a0)
	addi	a4,a4,-841
	lla	a2,.LC5
	sw	a3,12(sp)
	lbu	a3,13(a0)
	sw	a3,8(sp)
	lbu	t1,12(a0)
	lla	a3,.LANCHOR0+740
	sw	t1,4(sp)
	lbu	t1,11(a0)
	lla	a0,.LC205
	sw	t1,0(sp)
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s2,.L1692
	lw	a0,204(s1)
	lw	a1,12(s3)
	li	a4,4096
	lbu	a3,23(a0)
	lbu	a5,16(a0)
	lbu	a7,18(a0)
	lbu	a6,17(a0)
	sw	a3,16(sp)
	lbu	a3,22(a0)
	addi	a4,a4,-836
	lla	a2,.LC5
	sw	a3,12(sp)
	lbu	a3,21(a0)
	sw	a3,8(sp)
	lbu	t1,20(a0)
	lla	a3,.LANCHOR0+740
	sw	t1,4(sp)
	lbu	t1,19(a0)
	lla	a0,.LC205
	sw	t1,0(sp)
	call	_printk
	lw	a5,208(s1)
	j	.L1681
	.size	h264InitSpsPps, .-h264InitSpsPps
	.section	.rodata.str1.4
	.align	2
.LC208:
	.string	"debug_show_vcs_thread_static_time"
	.align	2
.LC211:
	.string	"rcMode = %d"
	.align	2
.LC212:
	.string	"%s: %s <%s:%u>: \033[40;31mpskip_output_buf MALLOC error!\n\033[0m\n"
	.align	2
.LC213:
	.string	"%s: %s <%s:%u>: \033[40;31mpEncFrmInPara malloc failed!\033[0m\n"
	.align	2
.LC214:
	.string	"%s: %s <%s:%u>: \033[40;31mE214_H264Init failed!\033[0m\n"
	.align	2
.LC215:
	.string	"%s: %s <%s:%u>: h264Init: input_size[%dx%d], output_size[%dx%d], virtual_period:%d, color_format:%d vbv_size %d\n\n"
	.align	2
.LC216:
	.string	"%s: %s <%s:%u>: h264Init: hp_filter_flag = %d, coef_shift = %d, coef_th = %d, contrast_th = %d, mad_th = %d\n"
	.align	2
.LC217:
	.string	"%s: %s <%s:%u>: h264Init: eRcMode = %d, is_night_case = %d, is_ipc_case = %d\n"
	.align	2
.LC218:
	.string	"%s: %s <%s:%u>: h264Init: initQp:%d, IQp[%d~%d], PQp[%d~%d]\n"
	.text
	.align	1
	.globl	H264InitVer2
	.type	H264InitVer2, @function
H264InitVer2:
	addi	sp,sp,-384
	sw	ra,380(sp)
	sw	s0,376(sp)
	sw	s1,372(sp)
	sw	s2,368(sp)
	sw	s3,364(sp)
	sw	s4,360(sp)
	sw	s5,356(sp)
	sw	s6,352(sp)
	sw	s7,348(sp)
	sw	s8,344(sp)
	addi	s0,sp,384
	li	s3,4096
	li	s4,4096
	add	s3,a0,s3
	mv	s1,a0
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	mv	s2,a1
	lla	a0,.LC208
	li	a1,0
	addi	s4,s4,-1820
	lw	s7,-388(s3)
	lw	s6,-384(s3)
	add	s4,s1,s4
	call	CdcGetConfigParamterInt
	mv	s5,a0
	mv	a1,s2
	mv	a0,s4
	li	a2,136
	call	memcpy
	lw	a5,-1696(s3)
	ble	a5,zero,.L1789
.L1701:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1728(a5)
	bne	a4,zero,.L1703
	li	a4,1
	sw	a4,-1728(a5)
.L1703:
	li	a5,12288
	add	a5,s1,a5
	lw	a4,-1128(a5)
	bgt	a4,zero,.L1704
	li	a4,3
	sw	a4,-1128(a5)
.L1704:
	li	s3,12288
	add	s3,s1,s3
	lw	a5,-1144(s3)
	bne	a5,zero,.L1705
	li	s8,4096
	add	s8,s1,s8
	lw	a0,-1592(s8)
	call	__floatsisf
	lw	a4,-1588(s8)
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
	lw	a1,.LC209
	call	__divsf3
	call	__extendsfdf2
	lla	a5,.LC210
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	call	__fixunsdfsi
	li	a5,-1431654400
	addi	a5,a5,-1365
	mulhu	a5,a0,a5
	sw	a0,-1144(s3)
	srli	a5,a5,1
	sw	a5,-1140(s3)
.L1705:
	mv	a0,s1
	call	h264CheckDynamicSettingParam
	li	a5,4096
	add	a5,s1,a5
	lw	a2,-1588(a5)
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,a2,a5
	lw	a3,124(s1)
	srai	a2,a2,31
	mv	a0,s2
	li	a1,2
	srai	a5,a5,6
	sub	a2,a5,a2
	call	check_soc_limit
	bne	a0,zero,.L1707
	lw	a1,40(s2)
	lw	a0,36(s2)
	call	check_encoder_version
	bne	a0,zero,.L1707
	lw	a5,124(s1)
	li	a4,135168
	addi	a4,a4,802
	bgtu	a5,a4,.L1709
	li	a4,135168
	addi	a4,a4,783
	bleu	a5,a4,.L1710
	li	a3,-135168
	addi	a3,a3,-784
	li	a4,327680
	add	a5,a5,a3
	addi	a4,a4,1
	srl	a5,a4,a5
	andi	a5,a5,1
	beq	a5,zero,.L1710
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1760(a5)
	mv	a0,s6
	lw	a5,128(s7)
	beq	a4,zero,.L1712
.L1802:
	li	a1,3
	jalr	a5
.L1710:
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s6)
	li	a5,2
	bleu	a4,a5,.L1790
.L1713:
	li	s7,4096
	add	s7,s1,s7
	lw	a5,-1812(s7)
	mv	a0,s1
	lla	s3,kmalloc_caches
	andi	a5,a5,7
	seqz	a5,a5
	sw	a5,184(s1)
	call	H264RotSwapDims
	lw	a0,40(s3)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,1024
	call	kmalloc_trace
	sw	a0,-1076(s7)
	beq	a0,zero,.L1791
.L1714:
	li	a2,1024
	li	a1,0
	call	memset
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-1808(a5)
	lw	a1,-1804(a5)
	lw	a3,-1816(a5)
	addi	a7,a0,15
	addi	a6,a1,15
	srli	t4,a7,4
	srli	t1,a6,4
	mul	t3,t4,t1
	andi	a7,a7,-16
	andi	a6,a6,-16
	addi	a2,a3,15
	lw	a4,-1812(a5)
	addi	a3,a3,7
	srli	a3,a3,3
	sw	a3,-1652(a5)
	andi	a3,a2,-16
	sw	a3,-1676(a5)
	mul	t5,a7,a6
	addi	a3,a4,15
	srli	a2,a2,4
	addi	a4,a4,7
	sw	a2,-1668(a5)
	srli	a4,a4,3
	lw	a2,-1800(a5)
	sw	a4,-1648(a5)
	addi	a0,a0,7
	andi	a4,a3,-16
	addi	a1,a1,7
	srli	a3,a3,4
	sw	a4,-1672(a5)
	sw	a3,-1664(a5)
	srli	a0,a0,3
	srli	a1,a1,3
	addi	a3,t3,-1
	li	a4,12288
	sw	a0,-1644(a5)
	sw	a1,-1640(a5)
	sw	a2,-1604(a5)
	sw	a7,-1684(a5)
	sw	t4,-1660(a5)
	sw	t3,-1636(a5)
	sw	a3,-1632(a5)
	sw	t5,-1628(a5)
	sw	a6,-1680(a5)
	sw	t1,-1656(a5)
	add	a4,s1,a4
	lw	a4,-1616(a4)
	bne	a4,zero,.L1792
	call	CdcIonGetMemType
	li	a5,12288
	add	a5,s1,a5
	sw	a0,-1980(a5)
	lw	a5,776(s1)
	beq	a5,zero,.L1793
.L1716:
	mv	a0,s1
	call	h264CheckCapability
	li	s8,-1
	li	s7,3
	beq	a0,s8,.L1700
	mv	a0,s1
	call	h264InitMemory
	beq	a0,s8,.L1765
	lw	a0,48(s1)
	beq	a0,zero,.L1794
.L1744:
	li	a2,232
	li	a1,0
	sw	s9,340(sp)
	call	memset
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-948(a5)
	lbu	a3,0(s2)
	sb	a3,0(a4)
	lw	a5,-1572(a5)
	beq	a5,zero,.L1745
	lbu	a3,783(s1)
	lbu	a4,825(s1)
	lbu	a5,826(s1)
	addi	a3,a3,1
	addi	a4,a4,1
	addi	a5,a5,1
	sb	a3,783(s1)
	sb	a4,825(s1)
	sb	a5,826(s1)
.L1745:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,512(a5)
	li	a5,12288
	add	a5,s1,a5
	lbu	a3,-2020(a5)
	lw	a2,-2024(a5)
	beq	a4,zero,.L1795
	lbu	a6,783(s1)
	lbu	a0,825(s1)
	lbu	a1,826(s1)
	addi	a6,a6,1
	addi	a0,a0,1
	addi	a1,a1,1
	sb	a6,783(s1)
	sb	a0,825(s1)
	sb	a1,826(s1)
	beq	a2,zero,.L1751
	lw	a2,-2032(a5)
	li	a5,3
	bne	a2,a5,.L1751
.L1748:
	lbu	a1,783(s1)
	lbu	a2,825(s1)
	lbu	a5,826(s1)
	addi	a1,a1,1
	addi	a2,a2,1
	addi	a5,a5,1
	sb	a1,783(s1)
	sb	a2,825(s1)
	sb	a5,826(s1)
.L1751:
	bne	a3,zero,.L1749
	addi	a5,a4,-1
	li	a3,3
	bgtu	a5,a3,.L1750
.L1801:
	li	a5,4096
	add	a5,s1,a5
	li	a4,5
	sw	a4,512(a5)
.L1754:
	lw	a4,1732(s1)
	li	a5,3
	bne	a4,a5,.L1755
	li	a5,4096
	add	a5,s1,a5
	sb	zero,516(a5)
	sb	zero,800(a5)
.L1755:
	li	s3,4096
	mv	a0,s1
	call	h264InitRegInfo
	add	s2,s1,s3
	lw	a5,-1588(s2)
	li	s8,274878464
	addi	s8,s8,-557
	mulh	a0,a5,s8
	srai	a5,a5,31
	li	s7,20480
	add	s7,s1,s7
	add	s3,s7,s3
	li	s9,16384
	srai	a0,a0,6
	sub	a0,a0,a5
	call	__floatsisf
	sw	a0,1288(s7)
	lw	a5,-1684(s2)
	sw	a5,-1304(s3)
	lw	a5,-1680(s2)
	sw	a5,-1300(s3)
	lw	a0,-1592(s2)
	call	__floatsisf
	sw	a0,1284(s7)
	lw	a5,1424(s1)
	li	a0,20480
	addi	a0,a0,760
	sw	a5,-1224(s3)
	lw	a5,1404(s1)
	add	a0,s1,a0
	sw	a5,-1240(s3)
	lw	a5,1400(s1)
	sw	a5,-1244(s3)
	lw	a5,1420(s1)
	sw	a5,-1228(s3)
	lw	a5,-1600(s2)
	sw	a5,796(s7)
	call	initRcSequence
	sw	a0,1432(s1)
	sw	a0,1424(s1)
	mv	a0,s1
	call	_H264InitPoc
	mv	a0,s1
	call	h264InitSpsPps
	mv	a0,s1
	call	h264UpdateSeiInfo
	li	a2,308
	li	a1,0
	sw	zero,852(s1)
	addi	a0,s0,-360
	call	memset
	lbu	a3,1004(s2)
	lw	a7,124(s1)
	lw	a6,-948(s2)
	lw	a0,-976(s2)
	lw	a1,-972(s2)
	lw	a2,-1068(s2)
	add	a5,s1,s9
	lw	a4,188(a5)
	lw	a5,-1648(s2)
	sb	a3,-352(s0)
	li	a3,1
	lw	t1,-1652(s2)
	sw	a7,-360(s0)
	sw	a6,-324(s0)
	lw	a7,-1644(s2)
	lw	a6,-1640(s2)
	sw	a0,-320(s0)
	sw	a1,-316(s0)
	lw	a0,-1604(s2)
	lbu	a1,805(s1)
	sw	a2,-356(s0)
	sb	a3,-351(s0)
	lbu	a2,782(s1)
	lbu	a3,784(s1)
	sw	a5,-344(s0)
	li	a5,24576
	addi	a5,a5,1928
	sw	t1,-348(s0)
	sw	a7,-340(s0)
	sw	a6,-336(s0)
	sb	a3,-327(s0)
	sw	a4,-304(s0)
	add	a5,s1,a5
	sw	a0,-332(s0)
	sb	a1,-308(s0)
	sb	a2,-328(s0)
	addi	a1,s1,1556
	li	a2,16
	sw	s4,-312(s0)
	addi	a0,s0,-88
	sw	a5,-68(s0)
	call	memcpy
	addi	a1,s9,144
	add	a1,s1,a1
	li	a2,36
	addi	a0,s0,-300
	call	memcpy
	li	a5,12288
	add	a5,s1,a5
	lw	a3,-1640(a5)
	lw	a5,-1588(s2)
	li	a2,28672
	mulh	a4,a3,s8
	srai	a6,a5,31
	add	a2,s1,a2
	lw	a1,-1744(a2)
	srai	a3,a3,31
	lw	a2,24(s1)
	sw	a1,-56(s0)
	lw	a0,20(s1)
	addi	a1,s0,-360
	mulh	a5,a5,s8
	srai	a4,a4,6
	sub	a4,a4,a3
	sw	a4,-64(s0)
	srai	a5,a5,6
	sub	a5,a5,a6
	sw	a5,-60(s0)
	lw	a5,4(a2)
	jalr	a5
	mv	s7,a0
	bne	a0,zero,.L1796
	lw	a5,20(s1)
	lla	a0,h264AdapCallback_encodeDone
	lla	a1,h264AdapCallback_checkBitstreamBufIsFull
	add	a5,a5,s9
	lw	a4,688(a5)
	lla	a2,h264AdapCallback_updateEncodeParamImmediately
	lla	a3,h264AdapCallback_writeSliceHeader
	addi	a4,a4,1024
	sw	a4,688(a5)
	lw	a5,24(s1)
	lla	a4,h264AdapCallback_insertFrame
	sw	a0,36(s1)
	sw	a1,28(s1)
	sw	a2,32(s1)
	sw	a3,40(s1)
	sw	a4,44(s1)
	lw	a5,24(a5)
	lw	a0,20(s1)
	mv	a2,s1
	addi	a1,s1,28
	jalr	a5
	bne	s5,zero,.L1797
.L1757:
	lw	a5,0(s6)
	li	s2,3
	bleu	a5,s2,.L1798
.L1784:
	lw	s9,340(sp)
.L1700:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1799
	lw	ra,380(sp)
	lw	s0,376(sp)
	lw	s1,372(sp)
	lw	s2,368(sp)
	lw	s3,364(sp)
	lw	s4,360(sp)
	lw	s5,356(sp)
	lw	s6,352(sp)
	lw	s8,344(sp)
	mv	a0,s7
	lw	s7,348(sp)
	addi	sp,sp,384
	jr	ra
.L1792:
	li	a4,1
	sb	a4,801(a5)
	sb	a4,1004(a5)
	call	CdcIonGetMemType
	li	a5,12288
	add	a5,s1,a5
	sw	a0,-1980(a5)
	lw	a5,776(s1)
	bne	a5,zero,.L1716
.L1793:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-1660(a5)
	lw	a2,-1656(a5)
	lw	a5,-1588(a5)
	li	a4,1486848
	mul	a3,a3,a2
	addi	a4,a4,-849
	mul	a5,a3,a5
	ble	a5,a4,.L1800
	li	a4,3002368
	addi	a4,a4,-1369
	ble	a5,a4,.L1718
	li	a4,6000640
	addi	a4,a4,359
	bgt	a5,a4,.L1725
	li	a5,-2147483648
	addi	a5,a5,-794
	addi	a4,a3,-793
	bleu	a4,a5,.L1778
.L1721:
	li	a5,20
	sw	a5,776(s1)
	j	.L1716
.L1795:
	beq	a2,zero,.L1747
	lw	a2,-2032(a5)
	li	a5,3
	beq	a2,a5,.L1748
.L1747:
	beq	a3,zero,.L1750
.L1749:
	lbu	a2,783(s1)
	lbu	a3,825(s1)
	lbu	a5,826(s1)
	addi	a2,a2,1
	addi	a3,a3,1
	addi	a5,a5,1
	sb	a3,825(s1)
	sb	a5,826(s1)
	sb	a2,783(s1)
	addi	a5,a4,-1
	li	a3,3
	bleu	a5,a3,.L1801
.L1750:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-1600(a5)
	bltu	a4,a3,.L1754
	sw	zero,512(a5)
	j	.L1754
.L1789:
	lw	a4,-1588(s3)
	li	a3,958464
	addi	a3,a3,1535
	slli	a4,a4,6
	li	a5,64
	ble	a4,a3,.L1702
	li	a5,1172811776
	addi	a5,a5,627
	mulh	a5,a4,a5
	srai	a4,a4,31
	srai	a5,a5,12
	sub	a5,a5,a4
.L1702:
	li	a4,4096
	add	a4,s1,a4
	sw	a5,-1696(a4)
	j	.L1701
.L1709:
	li	a4,135168
	addi	a4,a4,1040
	bne	a5,a4,.L1710
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1760(a5)
	mv	a0,s6
	lw	a5,128(s7)
	bne	a4,zero,.L1802
.L1712:
	li	a1,1
	jalr	a5
	j	.L1710
.L1797:
	li	a0,576
	call	vmalloc
	li	a2,576
	li	a1,0
	sw	a0,1920(s3)
	call	memset
	li	a0,384
	call	vmalloc
	sw	a0,1924(s3)
	li	a2,384
	li	a1,0
	call	memset
	j	.L1757
.L1794:
	lw	a0,32(s3)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,232
	call	kmalloc_trace
	sw	a0,48(s1)
	bne	a0,zero,.L1744
	lw	a4,0(s6)
	li	a5,6
	bleu	a4,a5,.L1803
.L1707:
	li	s7,-1
	j	.L1700
.L1800:
	li	a5,99
	bgt	a3,a5,.L1718
	li	a5,10
	sw	a5,776(s1)
	j	.L1716
.L1718:
	li	a5,396
	ble	a3,a5,.L1804
.L1724:
	li	a5,792
	ble	a3,a5,.L1721
.L1778:
	li	a5,1620
	bgt	a3,a5,.L1723
	li	a5,22
	sw	a5,776(s1)
	j	.L1716
.L1765:
	li	s7,6
	j	.L1700
.L1725:
	li	a4,11882496
	addi	a4,a4,-1497
	bgt	a5,a4,.L1726
	li	a5,396
	bgt	a3,a5,.L1724
	li	a5,13
	sw	a5,776(s1)
	j	.L1716
.L1726:
	li	a4,19800064
	addi	a4,a4,935
	ble	a5,a4,.L1724
	li	a4,20250624
	addi	a4,a4,375
	ble	a5,a4,.L1778
	li	a4,40501248
	addi	a4,a4,-249
	bgt	a5,a4,.L1731
	li	a5,1620
	bgt	a3,a5,.L1723
	li	a5,30
	sw	a5,776(s1)
	j	.L1716
.L1804:
	li	a5,11
	sw	a5,776(s1)
	j	.L1716
.L1731:
	li	a4,107999232
	addi	a4,a4,1767
	ble	a5,a4,.L1723
	li	a4,216002560
	addi	a4,a4,-1561
	ble	a5,a4,.L1733
	li	a4,245760000
	addi	a4,a4,999
	ble	a5,a4,.L1735
	li	a4,522240000
	addi	a4,a4,999
	ble	a5,a4,.L1737
	li	a4,589824000
	addi	a4,a4,999
	ble	a5,a4,.L1739
	li	a4,983040000
	addi	a4,a4,999
	ble	a5,a4,.L1741
.L1742:
	li	a5,52
	sw	a5,776(s1)
	j	.L1716
.L1723:
	li	a5,4096
	addi	a5,a5,-496
	bgt	a3,a5,.L1733
	li	a5,31
	sw	a5,776(s1)
	j	.L1716
.L1733:
	li	a5,4096
	addi	a5,a5,1024
	bgt	a3,a5,.L1735
	li	a5,32
	sw	a5,776(s1)
	j	.L1716
.L1735:
	li	a5,8192
	bgt	a3,a5,.L1737
	li	a5,40
	sw	a5,776(s1)
	j	.L1716
.L1737:
	li	a5,8192
	addi	a5,a5,512
	bgt	a3,a5,.L1739
	li	a5,42
	sw	a5,776(s1)
	j	.L1716
.L1739:
	li	a5,20480
	addi	a5,a5,1600
	bgt	a3,a5,.L1741
	li	a5,50
	sw	a5,776(s1)
	j	.L1716
.L1741:
	li	a5,36864
	bgt	a3,a5,.L1742
	li	a5,51
	sw	a5,776(s1)
	j	.L1716
.L1796:
	lw	a0,-948(s2)
	call	BitStreamDestroy
	lw	a4,0(s6)
	li	a5,6
	bleu	a4,a5,.L1805
	lw	s9,340(sp)
	li	s7,-1
	j	.L1700
.L1799:
	sw	s9,340(sp)
	call	__stack_chk_fail
.L1791:
	lw	a4,0(s6)
	li	a5,6
	bgtu	a4,a5,.L1714
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1325
	lla	a3,.LANCHOR0+756
	lla	a2,.LC5
	lla	a0,.LC212
	call	_printk
	lw	a0,-1076(s7)
	j	.L1714
.L1805:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1450
	lla	a3,.LANCHOR0+756
	lla	a2,.LC5
	lla	a0,.LC214
	call	_printk
	lw	s9,340(sp)
	li	s7,-1
	j	.L1700
.L1790:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1309
	lla	a3,.LANCHOR0+756
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a1,1732(s1)
	lla	a0,.LC211
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1713
.L1803:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,1374
	lla	a3,.LANCHOR0+756
	lla	a2,.LC5
	lla	a0,.LC213
	call	_printk
	li	s7,-1
	j	.L1700
.L1798:
	li	s3,4096
	add	s3,s1,s3
	lw	a4,-980(s3)
	lw	a5,-1816(s3)
	lw	a7,-1808(s3)
	lw	a6,-1812(s3)
	sw	a4,12(sp)
	lw	a4,-1796(s3)
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,12(s4)
	sw	a4,8(sp)
	lw	a3,512(s3)
	li	a4,4096
	addi	a4,a4,1473
	sw	a3,4(sp)
	lw	a3,-1804(s3)
	lla	a2,.LC5
	lla	a0,.LC215
	sw	a3,0(sp)
	lla	a3,.LANCHOR0+756
	call	_printk
	lw	a5,0(s6)
	bgtu	a5,s2,.L1784
	lw	a4,832(s3)
	lbu	a5,818(s3)
	lw	a7,828(s3)
	lw	a6,824(s3)
	sw	a4,4(sp)
	lw	a3,836(s3)
	lw	a1,12(s4)
	li	a4,4096
	sw	a3,0(sp)
	addi	a4,a4,1477
	lla	a3,.LANCHOR0+756
	lla	a2,.LC5
	lla	a0,.LC216
	call	_printk
	lw	a5,0(s6)
	bgtu	a5,s2,.L1784
	li	a5,12288
	add	a5,s1,a5
	lw	a7,-1616(a5)
	lw	a6,-1612(a5)
	lw	a1,12(s4)
	lw	a5,1732(s1)
	li	a4,4096
	addi	a4,a4,1481
	lla	a3,.LANCHOR0+756
	lla	a2,.LC5
	lla	a0,.LC217
	call	_printk
	lw	a5,0(s6)
	bgtu	a5,s2,.L1784
	lw	a2,1408(s1)
	lw	a3,1412(s1)
	lw	a1,12(s4)
	lw	a7,1400(s1)
	lw	a6,1404(s1)
	lw	a5,1424(s1)
	li	a4,4096
	sw	a2,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,1483
	lla	a3,.LANCHOR0+756
	lla	a2,.LC5
	lla	a0,.LC218
	call	_printk
	lw	s9,340(sp)
	j	.L1700
	.size	H264InitVer2, .-H264InitVer2
	.align	1
	.globl	h264UpdateParam
	.type	h264UpdateParam, @function
h264UpdateParam:
	lw	a5,1616(a0)
	bne	a5,zero,.L1809
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	h264UpdateParam.part.0
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L1809:
	ret
	.size	h264UpdateParam, .-h264UpdateParam
	.section	.rodata.str1.4
	.align	2
.LC219:
	.string	"%s: %s <%s:%u>: I, stream_info.nStreamLength(bits): %d\n"
	.align	2
.LC220:
	.string	"%s: %s <%s:%u>: p, stream_info.nStreamLength(bits):%d, nMaxPFrameBits:%d\n\n"
	.text
	.align	1
	.globl	h264_discard_frame
	.type	h264_discard_frame, @function
h264_discard_frame:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a3,820(a0)
	li	a4,18
	lw	a5,4(a1)
	beq	a3,a4,.L1820
	lw	a6,1596(a0)
	srli	a4,a6,3
	bgt	a4,a5,.L1814
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,1
	sw	a5,1616(a0)
	li	a5,3
	bleu	a4,a5,.L1821
.L1816:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,1
	addi	sp,sp,16
	jr	ra
.L1820:
	lw	a4,1592(a0)
	srli	a4,a4,3
	ble	a4,a5,.L1822
.L1814:
	li	a5,4096
	add	a0,a0,a5
	lw	a0,-948(a0)
	call	BitStreamAddOneBitstream
	lw	ra,12(sp)
	lw	s0,8(sp)
	snez	a0,a0
	neg	a0,a0
	addi	sp,sp,16
	jr	ra
.L1822:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,1
	sw	a5,1616(a0)
	li	a5,3
	bgtu	a4,a5,.L1816
	lw	a5,4(a1)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	slli	a5,a5,3
	addi	a4,a4,-700
	lla	a3,.LANCHOR0+772
	lla	a2,.LC5
	lla	a0,.LC219
	call	_printk
	j	.L1816
.L1821:
	lw	a5,4(a1)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	slli	a5,a5,3
	addi	a4,a4,-683
	lla	a3,.LANCHOR0+772
	lla	a2,.LC5
	lla	a0,.LC220
	call	_printk
	j	.L1816
	.size	h264_discard_frame, .-h264_discard_frame
	.section	.rodata.str1.4
	.align	2
.LC221:
	.string	"%s: %s <%s:%u>:  stream_info.nStreamLength, %d, %d\n"
	.align	2
.LC222:
	.string	"%s: %s <%s:%u>: No. %d frame, I, nStreamLength(bits): %d, nRencodelevel: %d\n"
	.align	2
.LC223:
	.string	"%s: %s <%s:%u>: No. %d frame, P, nStreamLength(bits): %d, nRencodelevel: %d\n"
	.text
	.align	1
	.globl	h264_check_rencode_super_frame
	.type	h264_check_rencode_super_frame, @function
h264_check_rencode_super_frame:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lw	a5,1624(a0)
	mv	s1,a0
	bne	a5,zero,.L1840
	sw	s2,32(sp)
	lw	a3,820(a0)
	li	a4,18
	lw	a5,4(a1)
	mv	s2,a1
	beq	a3,a4,.L1841
	lw	a4,1596(a0)
	srli	a4,a4,3
	ble	a4,a5,.L1842
.L1827:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-948(a5)
	mv	a1,s2
	call	BitStreamAddOneBitstream
	lw	s2,32(sp)
.L1834:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	li	a0,0
	addi	sp,sp,48
	jr	ra
.L1841:
	lw	a6,1592(a0)
	srli	a6,a6,3
	bgt	a6,a5,.L1827
	sw	s3,28(sp)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a3,3
	bleu	a4,a3,.L1828
	li	a4,1
	sw	a4,1624(a0)
	lw	a5,4(a1)
	div	a5,a5,a6
	beq	a5,a4,.L1839
	addi	a5,a5,-2
	bgtu	a5,a4,.L1843
	li	a5,2
.L1839:
	sw	a5,1620(s1)
	lw	s3,28(sp)
.L1833:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s1,36(sp)
	li	a0,2
	addi	sp,sp,48
	jr	ra
.L1840:
	li	a5,4096
	add	a5,a0,a5
	sw	zero,1624(a0)
	lw	a0,-948(a5)
	call	BitStreamAddOneBitstream
	j	.L1834
.L1842:
	li	a5,1
	sw	a5,1624(a0)
	lw	a5,1384(a0)
	lw	a7,4(a1)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	srai	a5,a5,3
	div	a7,a7,a5
	li	a5,3
	sw	a7,1620(a0)
	bgtu	a4,a5,.L1833
	lw	a6,4(a1)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a5,852(a0)
	lw	a1,12(a4)
	li	a4,4096
	slli	a6,a6,3
	addi	a4,a4,-609
	lla	a3,.LANCHOR0+792
	lla	a2,.LC5
	lla	a0,.LC223
	call	_printk
	j	.L1833
.L1843:
	sw	a3,1620(a0)
	lw	s3,28(sp)
	j	.L1833
.L1828:
	sw	s4,24(sp)
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,12(s4)
	li	a4,4096
	addi	a4,a4,-652
	lla	a3,.LANCHOR0+792
	lla	a2,.LC5
	lla	a0,.LC221
	sw	a6,-36(s0)
	call	_printk
	li	a5,1
	sw	a5,1624(s1)
	lw	a7,4(s2)
	lw	a6,-36(s0)
	lw	a4,0(s3)
	div	a7,a7,a6
	beq	a7,a5,.L1831
	addi	a7,a7,-2
	sgtu	a7,a7,a5
	addi	a7,a7,2
.L1831:
	sw	a7,1620(s1)
	li	a5,3
	bleu	a4,a5,.L1844
	lw	s3,28(sp)
	lw	s4,24(sp)
	j	.L1833
.L1844:
	lw	a6,4(s2)
	lw	a1,12(s4)
	lw	a5,852(s1)
	li	a4,4096
	slli	a6,a6,3
	addi	a4,a4,-625
	lla	a3,.LANCHOR0+792
	lla	a2,.LC5
	lla	a0,.LC222
	call	_printk
	lw	s3,28(sp)
	lw	s4,24(sp)
	j	.L1833
	.size	h264_check_rencode_super_frame, .-h264_check_rencode_super_frame
	.section	.rodata.str1.4
	.align	2
.LC232:
	.string	"F%d, RealBits:%d, OldTargetBits:%d, StreamRate:%.2f, NewTargetBits:%d, nRencodelevel:%d"
	.text
	.align	1
	.globl	h264_check_rencode_every_frame
	.type	h264_check_rencode_every_frame, @function
h264_check_rencode_every_frame:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lw	a5,1624(a0)
	mv	s1,a0
	mv	s2,a1
	beq	a5,zero,.L1846
	lw	a5,1628(a0)
	ble	a5,zero,.L1876
.L1846:
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s3,28(sp)
	sw	s6,16(sp)
	sw	s8,8(sp)
	lw	s3,4(s2)
	lw	s6,820(s1)
	slli	s3,s3,3
	mv	a0,s3
	call	__floatsidf
	li	a5,18
	mv	s5,a0
	mv	s4,a1
	beq	s6,a5,.L1877
	li	a5,12288
	add	a5,s1,a5
	lw	s8,-1424(a5)
	mv	a0,s8
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s4
	call	__divdf3
	call	__truncdfsf2
	mv	s4,a0
	bne	s6,zero,.L1871
	lw	a1,.LC229
	call	__lesf2
	bgt	a0,zero,.L1878
.L1860:
	li	a5,1
	sw	a5,1624(s1)
	mv	a0,s4
	call	__extendsfdf2
	lla	a5,.LC227
	lw	a2,0(a5)
	lw	a3,4(a5)
	li	s2,2
	call	__subdf3
	lla	a5,.LC231
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	call	__fixdfsi
	sw	a0,1620(s1)
	sw	s8,1552(s1)
.L1856:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L1879
.L1875:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s8,8(sp)
	lw	s1,36(sp)
	mv	a0,s2
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L1878:
	lw	a1,.LC230
	mv	a0,s4
	call	__gesf2
	bge	a0,zero,.L1860
.L1871:
	li	a5,4096
	sw	zero,1624(s1)
	add	a5,s1,a5
	lw	a0,-948(a5)
	mv	a1,s2
	li	s2,0
	call	BitStreamAddOneBitstream
	j	.L1856
.L1877:
	li	a5,12288
	add	a5,s1,a5
	sw	s7,12(sp)
	sw	s9,4(sp)
	lw	s8,-1428(a5)
	mv	a0,s8
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s4
	call	__divdf3
	call	__truncdfsf2
	li	a5,1
	sw	a5,1624(s1)
	sw	zero,1620(s1)
	mv	s4,a0
	call	__extendsfdf2
	lla	a5,.LC18
	lw	s6,0(a5)
	lw	s7,4(a5)
	mv	s9,a0
	mv	a2,s6
	mv	a3,s7
	mv	s5,a1
	call	__gtdf2
	ble	a0,zero,.L1880
	lla	a5,.LC226
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s9
	mv	a1,s5
	call	__ltdf2
	bge	a0,zero,.L1853
	mv	a0,s8
	call	__floatunsidf
	mv	a4,a0
	mv	a5,a1
	bgt	s3,s8,.L1881
	lla	a3,.LC225
	lw	a2,0(a3)
	lw	a3,4(a3)
.L1855:
	mv	a1,a5
	mv	a0,a4
	call	__muldf3
	call	__fixunsdfsi
	li	a5,12288
	add	a5,s1,a5
	sw	a0,-1428(a5)
	sw	a0,1552(s1)
	j	.L1859
.L1880:
	mv	a0,s9
	mv	a1,s5
	mv	a2,s6
	mv	a3,s7
	call	__ledf2
	ble	a0,zero,.L1853
	li	a5,4096
	sw	zero,1624(s1)
	add	a5,s1,a5
	lw	a0,-948(a5)
	mv	a1,s2
	li	s2,0
	call	BitStreamAddOneBitstream
	lw	s7,12(sp)
	lw	s9,4(sp)
	j	.L1856
.L1876:
	li	a5,4096
	sw	zero,1624(a0)
	add	a5,a0,a5
	lw	a0,-948(a5)
	li	s2,0
	call	BitStreamAddOneBitstream
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	mv	a0,s2
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L1853:
	lla	a5,.LC227
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a0,s9
	mv	a1,s5
	call	__subdf3
	lla	a5,.LC228
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	call	__fixdfsi
	sw	a0,1620(s1)
	sw	s8,1552(s1)
.L1859:
	lw	s7,12(sp)
	lw	s9,4(sp)
	li	s2,2
	j	.L1856
.L1881:
	lla	a3,.LC224
	lw	a2,0(a3)
	lw	a3,4(a3)
	j	.L1855
.L1879:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-538
	lla	a3,.LANCHOR0+824
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	mv	a0,s4
	call	__extendsfdf2
	lw	s5,1620(s1)
	lw	s4,1552(s1)
	mv	a5,a1
	lw	a1,852(s1)
	mv	a4,a0
	mv	a7,s5
	mv	a6,s4
	mv	a3,s8
	mv	a2,s3
	lla	a0,.LC232
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1875
	.size	h264_check_rencode_every_frame, .-h264_check_rencode_every_frame
	.align	1
	.globl	h264SuperFrameStrategy
	.type	h264SuperFrameStrategy, @function
h264SuperFrameStrategy:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s2,80(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	sw	ra,92(sp)
	sw	s1,84(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	addi	s0,sp,96
	lbu	s3,816(a0)
	mv	s10,a0
	mv	s2,a1
	seqz	s11,s3
	bne	s3,zero,.L1883
	lw	s5,1464(a0)
.L1884:
	lw	s1,1432(s10)
	li	s9,50
	bge	s1,s5,.L1885
	mv	s9,s5
.L1885:
	add	s8,s10,s11
	li	a4,1
	sb	a4,1636(s8)
	lw	a5,1732(s10)
	lw	s7,120(s10)
	sw	a5,-68(s0)
	beq	a5,a4,.L1940
.L1886:
	mv	a0,s7
	call	__floatsidf
	mv	s4,a0
	mv	a0,s2
	mv	s2,a1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s2
	call	__divdf3
	lla	a4,.LC227
	lw	a2,0(a4)
	lw	a3,4(a4)
	call	__subdf3
	call	__truncdfsf2
	lw	a1,.LC233
	call	__mulsf3
	call	__fixsfsi
.L1897:
	lw	a4,1604(s10)
	slli	s1,s1,24
	srai	s1,s1,24
	bne	a4,zero,.L1898
	li	a4,2
	blt	a0,a4,.L1941
	add	s1,s1,a0
	andi	s1,s1,0xff
	bgt	s1,s9,.L1942
.L1900:
	sb	s1,1638(s8)
	beq	s3,zero,.L1901
.L1947:
	lbu	a3,1638(s10)
	li	a4,24576
	add	a5,s10,a4
	sw	a3,-1180(a5)
.L1882:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	lw	s11,44(sp)
	addi	sp,sp,96
	jr	ra
.L1898:
	li	a3,1
	beq	a4,a3,.L1939
	addi	a0,a0,1
.L1939:
	li	a4,4
	blt	a0,a4,.L1943
	add	s1,s1,a0
	andi	s1,s1,0xff
	bgt	s1,s9,.L1944
.L1907:
	sb	s1,1638(s8)
	andi	s1,s1,255
	beq	s3,zero,.L1908
.L1946:
	lbu	a3,1638(s10)
	li	a4,24576
	add	a4,s10,a4
	sw	a3,-1180(a4)
	bge	s5,s1,.L1909
	lw	a4,1408(s10)
	sw	s1,1400(s10)
	bge	a4,s1,.L1910
	mv	a4,s1
.L1910:
	lw	a5,-68(s0)
	sw	a4,1408(s10)
	li	a4,1
	bne	a5,a4,.L1882
	li	a4,24576
	add	a4,s10,a4
	lw	a4,416(a4)
	beq	a4,zero,.L1882
.L1915:
	lw	a4,1404(s10)
	li	a3,24576
	add	a3,s10,a3
	bge	a4,s1,.L1918
	mv	a4,s1
.L1918:
	mv	a5,a4
	li	a4,30
	ble	a5,a4,.L1919
	mv	a5,a4
.L1919:
	sw	a5,-584(a3)
	j	.L1882
.L1883:
	lw	s5,1460(a0)
	j	.L1884
.L1908:
	lbu	a3,1639(s10)
	li	a4,24576
	add	a4,s10,a4
	sw	a3,-1168(a4)
	bge	s5,s1,.L1945
	lw	a4,1400(s10)
	bge	a4,s1,.L1913
	mv	a4,s1
.L1913:
	lw	a5,-68(s0)
	sw	a4,1400(s10)
	sw	s1,1408(s10)
	li	a4,1
	bne	a5,a4,.L1882
	li	a4,24576
	add	a4,s10,a4
	lw	a4,416(a4)
	beq	a4,zero,.L1882
.L1914:
	lw	a4,1412(s10)
	li	a3,24576
	add	a3,s10,a3
	bge	a4,s1,.L1916
	mv	a4,s1
.L1916:
	mv	a5,a4
	li	a4,30
	ble	a5,a4,.L1917
	mv	a5,a4
.L1917:
	sw	a5,-576(a3)
	j	.L1882
.L1944:
	mv	s1,s9
	sb	s1,1638(s8)
	andi	s1,s1,255
	beq	s3,zero,.L1908
	j	.L1946
.L1943:
	mv	a0,a4
	add	s1,s1,a0
	andi	s1,s1,0xff
	ble	s1,s9,.L1907
	j	.L1944
.L1942:
	mv	s1,s9
	sb	s1,1638(s8)
	beq	s3,zero,.L1901
	j	.L1947
.L1941:
	mv	a0,a4
	add	s1,s1,a0
	andi	s1,s1,0xff
	ble	s1,s9,.L1900
	j	.L1942
.L1940:
	li	a4,24576
	add	a4,s10,a4
	lw	a4,416(a4)
	beq	a4,zero,.L1886
	slli	a0,s7,3
	sw	s6,64(sp)
	call	__floatsisf
	li	a4,4096
	add	a4,s10,a4
	lw	a3,-1660(a4)
	lw	a4,-1656(a4)
	addi	s2,s2,-240
	slli	s6,s2,3
	mv	s2,a0
	mul	a0,a3,a4
	slli	a0,a0,8
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	sub	a4,s6,s7
	mv	s4,a0
	srai	a0,a4,31
	xor	a4,a0,a4
	sub	a0,a4,a0
	call	__floatsisf
	mv	a1,s2
	call	__divsf3
	lw	a5,-68(s0)
	mv	s2,a0
	sw	a5,-76(s0)
	ble	s6,s7,.L1887
	li	a5,-1
	sw	a5,-76(s0)
.L1887:
	li	a3,24576
	add	a3,s10,a3
	li	a4,24576
	lw	s7,448(a3)
	slli	a3,s11,5
	addi	s11,a4,416
	add	a5,s10,s11
	addi	a4,a3,136
	sw	a5,-72(s0)
	add	a4,a5,a4
	addi	a5,a3,200
	sw	a5,-84(s0)
	addi	a5,a3,264
	sw	a5,-80(s0)
	ble	s7,zero,.L1924
	mv	s11,a4
	li	s6,0
	j	.L1889
.L1948:
	addi	s6,s6,1
	addi	s11,s11,4
	beq	s7,s6,.L1888
.L1889:
	lw	a0,0(s11)
	mv	a1,s4
	call	__gtsf2
	ble	a0,zero,.L1948
.L1888:
	addi	s7,s7,-1
	ble	s7,s6,.L1890
	mv	s7,s6
.L1890:
	lw	a5,-72(s0)
	slli	s7,s7,2
	mv	a0,s2
	add	a4,a5,s7
	lw	a5,-84(s0)
	li	s6,0
	add	a4,a4,a5
	lw	s4,0(a4)
	mv	a1,s4
	call	__gtsf2
	ble	a0,zero,.L1935
.L1893:
	mv	a0,s2
	mv	a1,s4
	call	__subsf3
	mv	a1,s4
	addi	s6,s6,1
	mv	s2,a0
	call	__gtsf2
	bgt	a0,zero,.L1893
	mv	a0,s6
	call	__floatsisf
	mv	s4,a0
.L1891:
	lw	a5,-72(s0)
	lw	a4,-80(s0)
	mv	a1,s4
	add	s11,a5,a4
	add	s11,s11,s7
	lw	s2,0(s11)
	mv	a0,s2
	call	__ltsf2
	blt	a0,zero,.L1895
	mv	s2,s4
.L1895:
	mv	a0,s2
	call	__fixsfsi
	lw	a5,-76(s0)
	lw	s6,64(sp)
	mul	a0,a0,a5
	j	.L1897
.L1901:
	lbu	a3,1639(s10)
	li	a4,24576
	add	a5,s10,a4
	sw	a3,-1168(a5)
	j	.L1882
.L1945:
	lw	a5,-68(s0)
	li	a3,1
	bne	a5,a3,.L1882
	lw	a4,416(a4)
	bne	a4,zero,.L1914
	j	.L1882
.L1909:
	lw	a5,-68(s0)
	li	a3,1
	bne	a5,a3,.L1882
	lw	a4,416(a4)
	bne	a4,zero,.L1915
	j	.L1882
.L1935:
	mv	s4,zero
	j	.L1891
.L1924:
	li	s6,0
	j	.L1888
	.size	h264SuperFrameStrategy, .-h264SuperFrameStrategy
	.section	.rodata.str1.4
	.align	2
.LC234:
	.string	"%s: %s <%s:%u>: F%d sliceQp is %d, it can not be rencoded any more!\n"
	.align	2
.LC235:
	.string	"%s: %s <%s:%u>: F%d has be rencoded %d times, can not be rencoded any more!\n"
	.align	2
.LC237:
	.string	"%s: %s <%s:%u>: Ch[%d] F%d %dbytes is larger %d%% than max %c_Slice(%dbytes), last_qp:%d, next_qp:%d\n"
	.text
	.align	1
	.globl	h264SwitchSuperFrame
	.type	h264SwitchSuperFrame, @function
h264SwitchSuperFrame:
	addi	sp,sp,-112
	li	a4,4096
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	ra,108(sp)
	sw	s4,88(sp)
	sw	s7,76(sp)
	add	a4,a0,a4
	addi	s0,sp,112
	lw	a5,-1684(a4)
	lw	a4,-1680(a4)
	lbu	s7,816(a0)
	mv	s1,a0
	mul	a5,a5,a4
	seqz	s3,s7
	add	s3,a0,s3
	sb	zero,1636(s3)
	mv	s5,a1
	mv	s6,a2
	slli	s2,a5,1
	add	s2,s2,a5
	srli	s2,s2,1
	bne	s7,zero,.L1950
	lw	a5,1596(a0)
	bne	a5,zero,.L1979
.L1951:
	lw	s4,120(s1)
	ble	s4,s2,.L1952
	sw	s8,72(sp)
	lw	s8,1432(s1)
	li	a5,49
	ble	s8,a5,.L1980
	lw	s8,72(sp)
.L1952:
	lw	a5,1588(s1)
	beq	a5,zero,.L1956
	lw	a6,1640(s1)
	lw	a5,1608(s1)
	bge	a6,a5,.L1957
	lw	a6,1432(s1)
	li	a5,49
	bgt	a6,a5,.L1981
.L1956:
	li	a5,4096
	sw	zero,1640(s1)
	sw	zero,1616(s1)
	add	a5,s1,a5
	lw	a0,-948(a5)
	mv	a1,s5
	call	BitStreamAddOneBitstream
	snez	a0,a0
	neg	a0,a0
.L1949:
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
.L1950:
	lw	a5,1592(a0)
	beq	a5,zero,.L1951
.L1979:
	srli	s2,a5,3
	j	.L1951
.L1980:
	lw	a6,1640(s1)
	lw	a5,1608(s1)
	blt	a6,a5,.L1982
	lw	a4,1588(s1)
	lw	s8,72(sp)
	beq	a4,zero,.L1956
.L1957:
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	ble	a5,zero,.L1956
.L1965:
	lw	a4,0(s2)
	li	a5,3
	bgtu	a4,a5,.L1956
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,852(s1)
	li	a4,4096
	addi	a4,a4,-427
	lla	a3,.LANCHOR0+856
	lla	a2,.LC5
	lla	a0,.LC235
	call	_printk
	j	.L1956
.L1981:
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s2)
	li	a5,3
	bgtu	a4,a5,.L1956
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,852(s1)
	li	a4,4096
	addi	a4,a4,-431
	lla	a3,.LANCHOR0+856
	lla	a2,.LC5
	lla	a0,.LC234
	call	_printk
	lw	a5,1608(s1)
	ble	a5,zero,.L1956
	lw	a6,1640(s1)
	ble	a5,a6,.L1965
	j	.L1956
.L1982:
	mv	a1,s2
	mv	a0,s1
	call	h264SuperFrameStrategy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L1983
.L1960:
	lw	a0,1588(s1)
	li	a5,1
	beq	a0,a5,.L1962
	li	a4,2
	bne	a0,a4,.L1963
	li	a4,3
	sw	a4,1620(s1)
	sw	a5,0(s6)
	lw	a5,1640(s1)
	addi	a5,a5,1
	sw	a5,1640(s1)
.L1964:
	lw	a5,1584(s1)
	addi	a5,a5,1
	sw	a5,1584(s1)
	lw	s8,72(sp)
	j	.L1949
.L1963:
	li	a5,4096
	sw	zero,1640(s1)
	sw	zero,1616(s1)
	add	a5,s1,a5
	lw	a0,-948(a5)
	mv	a1,s5
	call	BitStreamAddOneBitstream
	snez	a0,a0
	neg	a0,a0
	j	.L1964
.L1962:
	lw	a5,1640(s1)
	sw	a0,1616(s1)
	addi	a5,a5,1
	sw	a5,1640(s1)
	j	.L1964
.L1983:
	li	a5,4096
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	add	a5,s1,a5
	lw	a5,1680(a5)
	lw	a6,852(s1)
	lla	a4,CDC_LOG_LEVEL_NAME
	sw	a5,-72(s0)
	mv	a0,s4
	lw	s11,12(a4)
	sw	a6,-68(s0)
	call	__floatsidf
	mv	s10,a0
	mv	a0,s2
	mv	s9,a1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s10
	mv	a1,s9
	call	__divdf3
	lla	a4,.LC227
	lw	a2,0(a4)
	lw	a3,4(a4)
	call	__subdf3
	lla	a4,.LC236
	lw	a2,0(a4)
	lw	a3,4(a4)
	call	__muldf3
	call	__fixdfsi
	snez	a3,s7
	lbu	a2,1638(s3)
	neg	a3,a3
	lw	a6,-68(s0)
	lw	a5,-72(s0)
	andi	a3,a3,-7
	addi	a3,a3,80
	li	a4,4096
	sw	a3,4(sp)
	sw	a2,16(sp)
	mv	a1,s11
	sw	a0,0(sp)
	sw	s8,12(sp)
	sw	s2,8(sp)
	mv	a7,s4
	addi	a4,a4,-415
	lla	a3,.LANCHOR0+856
	lla	a2,.LC5
	lla	a0,.LC237
	call	_printk
	lw	s9,68(sp)
	lw	s10,64(sp)
	lw	s11,60(sp)
	j	.L1960
	.size	h264SwitchSuperFrame, .-h264SwitchSuperFrame
	.section	.rodata.str1.4
	.align	2
.LC238:
	.string	"the average bitRate:%dKbits, real bitRate:%dKbits\n"
	.align	2
.LC239:
	.string	"avr_frame_rate:%dfps, real_frame_rate:%dfps\n"
	.text
	.align	1
	.globl	H264_config_streamInfo
	.type	H264_config_streamInfo, @function
H264_config_streamInfo:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s6,48(sp)
	sw	ra,76(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	sw	s11,28(sp)
	addi	s0,sp,80
	lw	a4,820(a0)
	li	a5,18
	mv	s1,a0
	mv	s2,a1
	mv	s3,a2
	mv	s6,a3
	bne	a4,a5,.L1985
	lw	a5,16(a1)
	ori	a5,a5,1
	sw	a5,16(a1)
.L1985:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,72(a5)
	beq	a4,zero,.L1986
	lw	a4,852(s1)
	bne	a4,zero,.L1987
.L1998:
	mv	a5,s3
	mv	a4,s6
.L1988:
	sw	a4,12(s2)
	sw	a5,8(s2)
	lw	a5,1380(s1)
	lw	a3,4(s2)
	li	a4,4096
	addi	a5,a5,224
	slli	a5,a5,2
	add	a5,s1,a5
	slli	a3,a3,3
	sw	a3,4(a5)
	lw	a5,4(s2)
	lw	s8,1688(s1)
	lw	a2,1692(s1)
	slli	a5,a5,3
	srai	a3,a5,31
	add	s8,a5,s8
	add	a3,a3,a2
	sltu	a5,s8,a5
	add	s4,a5,a3
	sw	s4,1692(s1)
	sw	s8,1688(s1)
	lw	s5,4(s2)
	lw	a5,1696(s1)
	lw	a3,1672(s1)
	slli	s5,s5,3
	add	s5,s5,a5
	lw	s9,1664(s1)
	lw	a5,1676(s1)
	lw	s10,1680(s1)
	lw	s7,1668(s1)
	lw	s11,1684(s1)
	sw	s5,1696(s1)
	add	a4,s1,a4
	lw	a4,1672(a4)
	sub	a3,s3,a3
	sgtu	a1,a3,s3
	sub	a5,s6,a5
	sub	s9,s3,s9
	sub	s10,s3,s10
	li	a2,1000
	sub	a5,a5,a1
	sgtu	a0,s9,s3
	sub	s7,s6,s7
	sub	s11,s6,s11
	sgtu	a1,s10,s3
	mul	a2,a4,a2
	sub	s7,s7,a0
	sub	s11,s11,a1
	blt	a5,zero,.L1991
	beq	a5,zero,.L2001
.L1999:
	li	a2,999424
	addi	a2,a2,576
	li	a3,0
	mv	a0,s9
	mv	a1,s7
	sw	a4,-68(s0)
	call	__divdi3
	mv	a3,a1
	mv	a2,a0
	mv	a1,s4
	mv	a0,s8
	call	__divdi3
	lw	a4,-68(s0)
	li	a5,274878464
	addi	a5,a5,-557
	mulhu	a4,a4,a5
	srai	a5,a1,31
	andi	a5,a5,1023
	add	a0,a5,a0
	sltu	a5,a0,a5
	add	a5,a5,a1
	slli	a5,a5,22
	srli	a0,a0,10
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	or	a0,a5,a0
	srli	a4,a4,6
	divu	s5,s5,a4
	sw	a0,1704(s1)
	li	a5,2
	srli	s5,s5,10
	sw	s5,1700(s1)
	bleu	a3,a5,.L2002
.L1993:
	sw	zero,1696(s1)
	sw	s3,1672(s1)
	sw	s6,1676(s1)
.L1991:
	li	a5,4096
	add	a5,s1,a5
	lw	s8,1676(a5)
	lw	s4,852(s1)
	li	a5,1000
	mul	a5,s8,a5
	addi	s5,s4,1
	blt	s11,zero,.L1996
	beq	s11,zero,.L2003
.L1994:
	li	a2,999424
	addi	a2,a2,576
	li	a3,0
	mv	a0,s9
	mv	a1,s7
	call	__divdi3
	srai	s10,s5,31
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s10
	call	__divdi3
	li	a5,999424
	addi	a5,a5,576
	mulh	a1,s5,a5
	sw	a0,1724(s1)
	mv	a2,s9
	mv	a3,s7
	mul	a0,s5,a5
	call	__moddi3
	li	a5,100
	mulhu	a4,a0,a5
	mv	a2,s9
	mv	a3,s7
	mul	a1,a1,a5
	mul	a0,a0,a5
	add	a1,a1,a4
	call	__divdi3
	li	a5,274878464
	addi	a5,a5,-557
	mulhu	s8,s8,a5
	lw	a5,1716(s1)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	s3,1680(s1)
	sub	s4,s4,a5
	addi	s4,s4,1
	sw	s6,1684(s1)
	sw	a0,1728(s1)
	sw	s5,1716(s1)
	li	a5,2
	srli	s8,s8,6
	divu	s4,s4,s8
	sw	s4,1720(s1)
	bleu	a4,a5,.L2004
.L1996:
	li	s3,4096
	add	s3,s1,s3
	lw	a5,1432(s1)
	lw	a0,-944(s3)
	add	a0,a0,a5
	sw	a0,-944(s3)
	call	__floatsidf
	mv	a5,a0
	mv	a0,s5
	mv	s4,a1
	mv	s5,a5
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s5
	mv	a1,s4
	call	__divdf3
	lla	a5,.LC24
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__fixdfsi
	sw	a0,28(s2)
	lw	a5,1432(s1)
	sw	a5,24(s2)
	lw	a5,-940(s3)
	sw	a5,32(s2)
	lw	a5,848(s1)
	sw	a5,36(s2)
	lw	a5,852(s1)
	sw	a5,40(s2)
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
.L1986:
	lw	a4,104(a5)
	beq	a4,zero,.L1998
	lw	a4,852(s1)
	beq	a4,zero,.L1998
	li	a4,12288
	add	a4,s1,a4
	lw	a2,-1636(a4)
	lw	a3,56(a5)
	lw	a1,60(a5)
	lw	a4,96(a5)
	lw	a0,100(a5)
	beq	a2,zero,.L1990
	addi	a2,a2,1
	srai	a5,a2,31
	mul	a0,a0,a2
	mul	a5,a5,a4
	mulhu	a6,a2,a4
	add	a5,a5,a0
	mul	a2,a2,a4
	add	a4,a5,a6
	add	a4,a4,a1
	add	a5,a2,a3
	sltu	a2,a5,a2
	add	a4,a2,a4
	j	.L1988
.L2003:
	bgtu	a5,s10,.L1996
	j	.L1994
.L2001:
	bgtu	a2,a3,.L1991
	j	.L1999
.L1987:
	lw	a3,56(a5)
	lw	a4,96(a5)
	lw	a2,60(a5)
	lw	a1,100(a5)
	add	a5,a3,a4
	sltu	a4,a5,a3
	add	a3,a2,a1
	add	a4,a4,a3
	j	.L1988
.L1990:
	add	a5,a3,a4
	sltu	a4,a5,a3
	add	a1,a1,a0
	add	a4,a4,a1
	j	.L1988
.L2004:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-275
	lla	a3,.LANCHOR0+880
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,1720(s1)
	lw	a1,1724(s1)
	lla	a0,.LC239
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s5,852(s1)
	addi	s5,s5,1
	j	.L1996
.L2002:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-295
	lla	a3,.LANCHOR0+880
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,1700(s1)
	lw	a1,1704(s1)
	lla	a0,.LC238
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L1993
	.size	H264_config_streamInfo, .-H264_config_streamInfo
	.section	.rodata.str1.4
	.align	2
.LC240:
	.string	"nStreamLength = %d, idx = %d"
	.align	2
.LC241:
	.string	"frame:%d, qp:%d, filling_bytes_threshold:%d, filling_bits:%d\n"
	.text
	.align	1
	.type	h264updateBitstreamData, @function
h264updateBitstreamData:
	addi	sp,sp,-240
	sw	ra,236(sp)
	sw	s0,232(sp)
	sw	s1,228(sp)
	addi	s0,sp,240
	sw	s2,224(sp)
	sw	s3,220(sp)
	sw	s4,216(sp)
	sw	s5,212(sp)
	mv	s2,a1
	mv	s1,a0
	li	a2,176
	li	a1,0
	addi	a0,s0,-232
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	li	s3,4096
	call	memset
	add	s3,s1,s3
	lw	a0,-948(s3)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	call	BitStreamWriteOffset
	mv	a5,a0
	lw	a0,-948(s3)
	mv	s3,a5
	call	BitStreamFreeBufferSize
	li	a2,168
	li	a1,0
	mv	s4,a0
	addi	a0,s0,-224
	call	memset
	li	a5,28672
	add	a5,s1,a5
	lw	a4,4(s2)
	lw	a5,-1800(a5)
	lw	a0,0(s2)
	lw	a1,16(s2)
	lw	a2,28(s2)
	lw	a3,0(s5)
	sub	a5,a4,a5
	sw	a5,120(s1)
	sw	a0,-232(s0)
	sw	a1,-216(s0)
	sw	a2,-72(s0)
	sw	a4,-228(s0)
	li	a5,2
	bleu	a3,a5,.L2021
.L2006:
	lw	a3,12(s2)
	lw	a2,8(s2)
	addi	a1,s0,-232
	mv	a0,s1
	call	H264_config_streamInfo
	lw	a4,-228(s0)
	li	a5,4096
	add	a5,s1,a5
	slli	a3,a4,3
	sw	a3,1548(s1)
	lbu	a3,817(a5)
	beq	a3,zero,.L2007
	lw	a2,1432(s1)
	li	a3,2
	ble	a2,a3,.L2022
.L2007:
	addi	a2,s1,1624
	addi	a1,s0,-232
	mv	a0,s1
	call	h264SwitchSuperFrame
	lw	a2,8(s2)
	lw	a3,12(s2)
	li	a5,24576
	add	a5,s1,a5
	sw	a2,1760(a5)
	sw	a3,1764(a5)
	bne	a0,zero,.L2005
	lw	a4,-224(s0)
	lw	a5,-220(s0)
	li	a1,12288
	add	a1,s1,a1
	li	a6,4096
	sw	a2,-1656(a1)
	sw	a3,-1652(a1)
	add	s1,s1,a6
	sw	a4,56(s1)
	sw	a5,60(s1)
.L2005:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2023
	lw	ra,236(sp)
	lw	s0,232(sp)
	lw	s1,228(sp)
	lw	s2,224(sp)
	lw	s3,220(sp)
	lw	s4,216(sp)
	lw	s5,212(sp)
	addi	sp,sp,240
	jr	ra
.L2022:
	sw	s6,208(sp)
	lw	a2,-1588(a5)
	li	a3,274878464
	addi	a3,a3,-557
	mulh	a3,a2,a3
	lw	s6,-1592(a5)
	srai	a2,a2,31
	srai	a3,a3,6
	sub	a3,a3,a2
	div	s6,s6,a3
	srai	s6,s6,3
	bgeu	a4,s6,.L2020
	sw	s8,200(sp)
	sw	s7,204(sp)
	sw	s9,196(sp)
	lw	s7,-392(a5)
	sub	s8,s4,a4
	bgeu	s4,s6,.L2024
.L2009:
	li	a5,4096
	add	a5,s1,a5
	lw	s4,-968(a5)
	add	s3,s3,a4
	bleu	s3,s4,.L2010
	sub	s3,s3,s4
.L2010:
	li	s9,4096
	add	s9,s1,s9
	lw	a5,-964(s9)
	add	a4,s3,s8
	add	a5,a5,s3
	bltu	s4,a4,.L2025
	mv	a2,s8
	li	a1,0
	mv	a0,a5
	call	memset
	mv	a1,a0
	mv	a2,s8
	mv	a0,s7
	li	a3,4
	call	__EncAdapterMemFlushCache
.L2012:
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L2026
.L2013:
	lw	a5,-228(s0)
	lw	s6,208(sp)
	lw	s7,204(sp)
	add	a5,a5,s8
	lw	s9,196(sp)
	lw	s8,200(sp)
	sw	a5,-228(s0)
	j	.L2007
.L2020:
	lw	s6,208(sp)
	j	.L2007
.L2025:
	sw	s10,192(sp)
	sub	s10,s4,s3
	mv	a2,s10
	mv	a0,a5
	li	a1,0
	call	memset
	mv	a2,s10
	mv	a1,a0
	li	a3,4
	mv	a0,s7
	call	__EncAdapterMemFlushCache
	lw	a5,-964(s9)
	sub	s4,s8,s4
	add	s4,s4,s3
	mv	a2,s4
	mv	a0,a5
	li	a1,0
	call	memset
	mv	a1,a0
	mv	a2,s4
	mv	a0,s7
	li	a3,4
	call	__EncAdapterMemFlushCache
	lw	s10,192(sp)
	j	.L2012
.L2024:
	sub	s8,s6,a4
	j	.L2009
.L2023:
	sw	s6,208(sp)
	sw	s7,204(sp)
	sw	s8,200(sp)
	sw	s9,196(sp)
	sw	s10,192(sp)
	call	__stack_chk_fail
.L2026:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1708
	lla	a3,.LANCHOR0+928
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,1432(s1)
	lw	a1,852(s1)
	mv	a4,s8
	mv	a3,s6
	lla	a0,.LC241
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L2013
.L2021:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,451
	lla	a3,.LANCHOR0+904
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,852(s1)
	lw	a1,-228(s0)
	lla	a0,.LC240
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L2006
	.size	h264updateBitstreamData, .-h264updateBitstreamData
	.section	.rodata.str1.4
	.align	2
.LC242:
	.string	"NoColorSapce"
	.align	2
.LC243:
	.string	"Full"
	.align	2
.LC244:
	.string	"Part"
	.align	2
.LC245:
	.string	"P"
	.align	2
.LC246:
	.string	"I"
	.align	2
.LC247:
	.string	"Default"
	.align	2
.LC248:
	.string	"Define"
	.align	2
.LC249:
	.string	"%s: %s <%s:%u>: bFrameError[%d],bDrop[%d],vbv(Byte) info: %dx%d, ch:%d, Total:%d, Unused:%d, Valid:%d, ValidFrmN:%d, Th:%d\n"
	.align	2
.LC250:
	.string	"%s: %s <%s:%u>: bFrameErrorFlag is 1,setup ForceKeyFrame, drop bitstream, cnt = %d\n"
	.align	2
.LC251:
	.string	"%s: %s <%s:%u>: bFrameDropFlag is 1,setup ForceKeyFrame, drop bitstream, cnt = %d\n"
	.align	2
.LC252:
	.string	"%s: %s <%s:%u>: discard_frame_flag is 1, drop bitstream, cnt = %d\n"
	.align	2
.LC253:
	.string	"must to do about rMad/rTxtBits/rHeaderBits"
	.align	2
.LC254:
	.string	"\n**********Ch[%d] H264 F%d,%d BaseInfo Start**********\n"
	.align	2
.LC255:
	.string	"6fbe906c5dbd1d02c9952b8ee3883a700638801d"
	.align	2
.LC256:
	.string	"Version: %s\n"
	.align	2
.LC257:
	.string	"Profile: %s, Level: %d\n"
	.align	2
.LC258:
	.string	"Link: Isp2Ve:%d Ve2Isp:%d, IspBe:%d(Embed:%d, Sharp:%d, Contrast:%d)\n"
	.align	2
.LC259:
	.string	"Online: Mode:%d, Chan:%d, BufNum:%d, Overwrite:%d, onlineDropNum: %d\n"
	.align	2
.LC260:
	.string	"Input: %s %s%s %d(%d)x%d->(%d,%d)%dx%d->%dx%d, Rot:%d\n"
	.align	2
.LC261:
	.string	"Input: %s %s%s %d(%d)x%d->%dx%d, Rot:%d\n"
	.align	2
.LC262:
	.string	"BaseSpec: %dbps, %d->%dfps, %dKey, PInsert:%d\n"
	.align	2
.LC263:
	.string	"BaseSpec: %dbps, %d->%dfps, %dKey\n"
	.align	2
.LC264:
	.string	"RateCtrl: %s, %s%s%s%s, %s, %s, %s\n"
	.align	2
.LC265:
	.string	"RateCtrl: %s, %s%s, %s, %s, %s\n"
	.align	2
.LC266:
	.string	"RateCtrl: %s, %s, %s, %s, %s\n"
	.align	2
.LC267:
	.string	"Qp: I:%d P:%d\n"
	.align	2
.LC268:
	.string	"Qp: Limit:%d, Init:%d, I[%d,%d], P[%d,%d], C:%d\n"
	.align	2
.LC269:
	.string	"Roi[%d]: Region(%d,%d)~(%d,%d) %s QP(%d)\n"
	.align	2
.LC270:
	.string	"BitRate(Kbps): Avg:%d, Act:%d\n"
	.align	2
.LC271:
	.string	"FrameRate(fps): Avg:%d.%d Act:%d\n"
	.align	2
.LC272:
	.string	"CurrPic: %sQp:%d, Bits:%d->%d\n"
	.align	2
.LC273:
	.string	"Drop: total: %d usr: %d, err: %d, sp_frame: %d\n"
	.align	2
.LC274:
	.string	"HwTime(us): IF{min:%lld, Avg:%lld, Max:%lld}, PF{min:%lld, Avg:%lld, Max:%lld}, Empty{Cur:%d, Avg:%d, Max:%d}\n"
	.align	2
.LC275:
	.string	"SwTime(us): Num:%d, Enc{Cur:%lld, Avg:%lld, Max:%lld}, Empty{Cur:%d, Avg:%d, Max:%d}, Sei:%lld, Pskip:%lld\n"
	.align	2
.LC276:
	.string	"MbTime(us): Cur:%lld, Max:%lld, Avg:%lld, Large:%d\n"
	.align	2
.LC277:
	.string	"BinTIme(us): Cur:%lld, Max:%lld, Avg:%lld, Large:%d\n"
	.align	2
.LC278:
	.string	"VBV(Byte): Total:%d, Unused:%d, Valid:%d, FrmNum:%d, Th:%d\n"
	.align	2
.LC279:
	.string	"Ref(Byte): %s, Reduce:%d, Total:%d, Main:%d+%d, Qsub:%d\n"
	.align	2
.LC280:
	.string	"Other(Byte): Total:%d, Reduce:%d, Vcu:%d, Encpp:%d, Encoder:%d\n"
	.align	2
.LC281:
	.string	"MemCost(byte): CPU:%d, ION{Total:%d}\n"
	.align	2
.LC282:
	.string	"Xml: %d, v%d, %s\n"
	.align	2
.LC283:
	.string	"**********Ch[%d] H264 F%d,%d BaseInfo End**********\n\n"
	.align	2
.LC284:
	.string	"%s: %s <%s:%u>: \033[40;31mbase proc info %dbytes is larger than %dbytes\033[0m\n"
	.align	2
.LC285:
	.string	"\n**********Ch[%d] H264 F%d,%d AdvanceInfo Start**********\n"
	.align	2
.LC286:
	.string	"I4x4:%d, IinP:%d, Search: 128x24,"
	.align	2
.LC288:
	.string	"Rt [%d,%d,%d],"
	.align	2
.LC289:
	.string	"MemMode [%d, %d]\n"
	.align	2
.LC290:
	.string	"SuperFrame: Mode:(%s,%s), MaxBytes[I:%d,P:%d], P2IRatio:%d%%, Times[Max:%d,Total:%d]\n"
	.align	2
.LC291:
	.string	"3DNR(y:%d): MvStatusEn:%d, PixDiffEn:%d, CoefAutoMode:%d, CoefClip[%d~%d]\n"
	.align	2
.LC292:
	.string	"3DNRParam:"
	.align	2
.LC293:
	.string	"StatusTh{%d, %d, %d},"
	.align	2
.LC294:
	.string	"MvTh{%d, %d, %d}\n"
	.align	2
.LC295:
	.string	"AvgTh-RefCoef:[%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], [%d-%d], %d\n"
	.align	2
.LC296:
	.string	"AvgTh-RefCoef:[%d-%d], [%d-%d], [%d-%d]\n"
	.align	2
.LC297:
	.string	"3DNR(0)\n"
	.align	2
.LC298:
	.string	"RegionHis(r: %d, w: %d): Size[w: %d, h: %d], ParaMode: %d, AutoMode: %d\n"
	.align	2
.LC299:
	.string	"RegionD3D(1):[lr: %d, ud: %d], [hor: %d, ver: %d], [%dx%d, %d, %d, %d]\n"
	.align	2
.LC300:
	.string	"RegionLut:[%d-%d-%d,%d-%d-%d,%d-%d-%d], [%d-%d-%d,%d-%d-%d,%d-%d-%d], [%d-%d-%d,%d-%d-%d,%d-%d-%d]\n"
	.align	2
.LC301:
	.string	"RegionD3D(0)\n"
	.align	2
.LC302:
	.string	"MbRc(%d): Status[Min:%d,Scene:%s,Move:%s],MoveLevel:%d,[%d,%d,%d,%d]\n"
	.align	2
.LC303:
	.string	"Mad[0][]: %d%% %d%% %d%% %d%% %d%% %d%% %d%% %d%% %d%% %d%% %d%%, Avg:%d\n"
	.align	2
.LC304:
	.string	"ClassifyTh[]: [%d %d %d %d %d %d %d %d] [%d %d %d %d %d %d %d %d], WeakTextTh:%d%%\n"
	.align	2
.LC305:
	.string	"ClassifyDeltaQp[]: [%d %d %d %d %d %d %d %d] [%d %d %d %d %d %d %d %d %d] [%s,%d,%d,%d,%d,%d]\n"
	.align	2
.LC306:
	.string	"ClasQp: %s,%s,[%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC307:
	.string	"EnvLv:%d, AeGain:%d, Move [Camera:%d, Lens:%d, Num:%d, MaxQp:%d, %d], IsOverflow:%d\n"
	.align	2
.LC308:
	.string	"RegionLinkEn[%d, %d, %d], InterVal:%d, AdaptEn:%d, Step:(%d,%d), DenoisEn:%d,"
	.align	2
.LC309:
	.string	"Tex:%s, [%d,%d], [%d,%d,%d], %d\n"
	.align	2
.LC310:
	.string	"Motion:%s, [%d,%d,%d],[l:%d,r:%d,u:%d,d:%d], [%d,%d,%d],StiMode:[%d,%d,%s]\n"
	.align	2
.LC311:
	.string	"Recover:[%d,%d,%d,%d], num:[%d,%d], mtb:[%d,%d,%d]\n"
	.align	2
.LC312:
	.string	"WeightEn:[%d,%d], [%d,%d,%d], %d\n"
	.align	2
.LC313:
	.string	"Mcurve1:[%d,%d,%d,%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC314:
	.string	"Mcurve2:[%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC315:
	.string	"RegionLinkEn:%d\n"
	.align	2
.LC316:
	.string	"VbrOptEn: %d,%d,%d,%d,%d,%d,%d, [%d%%,%d%%], [%d%%,%d%%], [%d%%,%d%%], [%d%%,%d%%]\n"
	.align	2
.LC317:
	.string	"AVbrParam: %s,[%d,%d,%d,%d,%d] [%d,%d] [%d,%d,%d,%d,%d] [%d %d]\n"
	.align	2
.LC318:
	.string	"InstaneousBR:%d, %d, %d, %d [%s,%d,%d,%d,%d,%d,%d] [%s,%d] [%d,%d,%d,%d]\n"
	.align	2
.LC319:
	.string	"IMadTh: [%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d],MadThEn: %d\n"
	.align	2
.LC320:
	.string	"PMadTh: [%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d] %s\n"
	.align	2
.LC321:
	.string	"ClipQpFunc: %d,%d,%d,%d,%d,%d,[%d,%d,%d],[%d,%d],[%d,%d,%d,%d],%d\n"
	.align	2
.LC322:
	.string	"Breath: %d,%d,%d,%d,%d,%d,%d,[%d,%d,%d,%d,%d]\n"
	.align	2
.LC323:
	.string	"AdapQp: %s %d,%d [%d,%d,%d,%d],[%d,%d,%d,%d],[%d,%d,%d,%d],[%d,%d,%d,%d],[%d,%d,%d]\n"
	.align	2
.LC325:
	.string	"CbrP0: [%d,%d,%d,%s,%s,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d]\n"
	.align	2
.LC326:
	.string	"MotionSearch: %d,%d,%dx%d {%d,%d,%d%%,%d,%d} {%d,%d,%d%%,%d%%}\n"
	.align	2
.LC327:
	.string	"DirMvInfo: %d,%d\n"
	.align	2
.LC328:
	.string	"DirMvInfo: %d\n"
	.align	2
.LC329:
	.string	"**********Ch[%d] H264 F%d,%d AdvanceInfo End**********\n\n"
	.align	2
.LC330:
	.string	"%s: %s <%s:%u>: \033[40;31madvance proc info %dbytes is larger than %dbytes\033[0m\n"
	.align	2
.LC331:
	.string	"setup proc info: base_data = %p, base_size = %d, id = %d"
	.align	2
.LC332:
	.string	"setup proc info: advance_data = %p, advance_size = %d, id = %d"
	.align	2
.LC333:
	.string	"%s: %s <%s:%u>: \033[40;31mthe pEnc->pCbVencoder is null\033[0m\n"
	.text
	.align	1
	.type	h264AdapCallback_encodeDone, @function
h264AdapCallback_encodeDone:
	addi	sp,sp,-240
	sw	s0,232(sp)
	sw	s4,216(sp)
	sw	s5,212(sp)
	sw	ra,236(sp)
	sw	s1,228(sp)
	sw	s2,224(sp)
	sw	s3,220(sp)
	sw	s8,200(sp)
	addi	s0,sp,240
	lw	a5,20(a1)
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	li	a4,1
	sw	a2,-116(s0)
	lw	s1,20(a0)
	mv	s4,a1
	mv	s5,a0
	beq	a5,a4,.L2028
	lw	a6,24(a1)
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	beq	a6,a4,.L2237
	bne	a5,zero,.L2131
	beq	a6,zero,.L2033
.L2131:
	lw	a5,0(s8)
.L2053:
	lw	a4,1616(s5)
	beq	a4,zero,.L2057
	li	a4,3
	bleu	a5,a4,.L2058
.L2055:
	li	a5,12288
	add	a5,s5,a5
	lw	a4,-1624(a5)
	addi	a4,a4,1
	sw	a4,-1624(a5)
.L2056:
	li	a5,4096
	add	a5,s5,a5
	sw	zero,-368(a5)
	lbu	a5,816(s5)
	beq	a5,zero,.L2059
	lw	a5,852(s5)
	sw	a5,856(s5)
.L2059:
	li	s3,4096
	add	s3,s5,s3
	lw	a3,-1588(s3)
	li	a5,274878464
	addi	a5,a5,-557
	mulh	a5,a3,a5
	lw	a4,1380(s5)
	srai	a3,a3,31
	addi	a4,a4,1
	srai	a5,a5,6
	sub	a5,a5,a3
	slt	a5,a4,a5
	neg	a5,a5
	and	a4,a4,a5
	sw	a4,1380(s5)
	lbu	a5,1664(s3)
	beq	a5,zero,.L2061
	sw	s10,192(sp)
	lw	s10,852(s5)
	lw	a5,1668(s3)
	remu	s10,s10,a5
	beq	s10,zero,.L2238
	lw	s10,192(sp)
.L2061:
	lw	a5,1616(s5)
	sw	zero,1392(s5)
	bne	a5,zero,.L2128
	lw	a5,20(s4)
	bne	a5,zero,.L2128
	lw	a5,24(s4)
	beq	a5,zero,.L2239
.L2128:
	lw	a5,852(s5)
	lw	a4,-116(s0)
	sw	a5,0(a4)
	lw	a5,56(s5)
	beq	a5,zero,.L2129
	lw	a5,0(a5)
	lw	a0,60(s5)
	jalr	a5
.L2130:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2240
	lw	ra,236(sp)
	lw	s0,232(sp)
	lw	s1,228(sp)
	lw	s2,224(sp)
	lw	s3,220(sp)
	lw	s4,216(sp)
	lw	s5,212(sp)
	lw	s8,200(sp)
	li	a0,0
	addi	sp,sp,240
	jr	ra
.L2237:
	lw	a4,0(s8)
	li	a3,5
	bleu	a4,a3,.L2132
	mv	s2,a6
	bne	a5,zero,.L2241
.L2134:
	lw	a5,0(s8)
.L2034:
	li	a4,1
	bne	s2,a4,.L2053
	li	a4,3
	bleu	a5,a4,.L2054
.L2051:
	lw	a5,1616(s5)
	li	a4,1
	sw	a4,1644(s5)
	bne	a5,zero,.L2055
	j	.L2056
.L2245:
	lw	a6,24(a1)
.L2132:
	li	a4,4096
	add	a4,s5,a4
	lw	a3,-948(a4)
	lw	a0,-932(a4)
	lw	a7,-1816(a4)
	lw	a2,36(a3)
	lw	a1,44(a3)
	sw	a0,24(sp)
	lw	a3,56(a3)
	sub	a0,a2,a1
	sw	a0,12(sp)
	sw	a2,8(sp)
	sw	a3,20(sp)
	sw	a1,16(sp)
	lw	a3,1680(a4)
	lla	a2,CDC_LOG_LEVEL_NAME
	lw	a1,20(a2)
	sw	a3,4(sp)
	lw	a3,-1812(a4)
	li	a4,4096
	addi	a4,a4,557
	sw	a3,0(sp)
	lla	a2,.LC5
	lla	a3,.LANCHOR0+952
	lla	a0,.LC249
	call	_printk
	lw	s2,20(s4)
	bne	s2,zero,.L2236
	lw	s2,24(s4)
	bne	s2,zero,.L2134
.L2033:
	lw	a5,852(s5)
	bne	a5,zero,.L2035
	lw	a4,8(s4)
	lw	a5,12(s4)
	sw	a4,1664(s5)
	sw	a5,1668(s5)
	sw	a4,1672(s5)
	sw	a5,1676(s5)
	lw	a4,8(s4)
	lw	a5,12(s4)
	sw	a4,1680(s5)
	sw	a5,1684(s5)
.L2035:
	mv	a1,s4
	mv	a0,s5
	call	h264updateBitstreamData
	addi	a0,a0,1
	li	a5,13
	srl	a5,a5,a0
	andi	a5,a5,1
	bne	a5,zero,.L2242
	lw	a5,1732(s5)
	li	a4,2
	addi	a3,a5,-1
	bleu	a3,a4,.L2037
.L2246:
	addi	a5,a5,-5
	li	a4,1
	bleu	a5,a4,.L2037
	li	a0,20480
	addi	a0,a0,760
	add	a0,s5,a0
	call	CalcInstantaneousBitrate
	lw	a4,120(s5)
	lw	a3,820(s5)
	li	a5,24576
	add	a5,s5,a5
	lw	a2,-1408(a5)
	lw	a1,1432(s5)
	slli	a4,a4,3
	bne	a3,zero,.L2044
.L2244:
	sw	a4,-1176(a5)
	sw	a2,-1172(a5)
	sw	a1,-1168(a5)
.L2045:
	li	a1,12288
	add	a3,s5,a1
	lw	a4,-1420(a3)
	li	a5,16384
	add	a5,s5,a5
	add	a4,a4,a2
	sw	a4,-1420(a3)
	lbu	a5,192(a5)
	beq	a5,zero,.L2235
	lw	a5,852(s5)
	ble	a5,zero,.L2235
	add	a1,s1,a1
	lw	a5,-652(a1)
	li	a0,16384
	li	a1,8192
	bne	a5,zero,.L2048
	addi	a0,a0,196
	addi	a1,a1,-1248
	add	a0,s5,a0
	add	a1,s1,a1
	li	a2,1552
	call	memcpy
	lw	a5,0(s8)
	lw	s2,20(s4)
	j	.L2032
.L2037:
	lw	a5,1548(s5)
	li	a3,24576
	add	a3,s5,a3
	sw	a5,-1280(a3)
	lw	a2,1432(s5)
	lw	a4,-1092(a3)
	li	a5,4096
	add	a5,s1,a5
	sw	a2,4(a4)
	lw	a2,-420(a5)
	li	a4,4096
	addi	a4,a4,-232
	sw	a2,-436(a3)
	lw	a2,-416(a5)
	add	a4,s1,a4
	li	a5,24576
	sw	a2,-444(a3)
	lbu	a3,6(a4)
	lbu	t5,0(a4)
	lbu	t4,1(a4)
	lbu	t1,2(a4)
	lbu	a7,3(a4)
	lbu	a6,4(a4)
	lbu	a2,5(a4)
	lbu	a4,7(a4)
	addi	a5,a5,-476
	li	a0,24576
	li	a1,4096
	add	a5,s5,a5
	addi	a0,a0,-500
	addi	a1,a1,-288
	sb	a2,5(a5)
	sb	a3,6(a5)
	sb	a4,7(a5)
	sb	t5,0(a5)
	sb	t4,1(a5)
	sb	t1,2(a5)
	sb	a7,3(a5)
	sb	a6,4(a5)
	add	a1,s1,a1
	li	a2,24
	add	a0,s5,a0
	call	memcpy
	li	a1,4096
	li	a0,24576
	addi	a1,a1,-224
	addi	a0,a0,-468
	add	a1,s1,a1
	add	a0,s5,a0
	li	a2,24
	call	memcpy
	li	a5,12288
	add	a5,s5,a5
	lw	a3,-1580(a5)
	lw	a4,48(s5)
	sw	zero,-1576(a5)
	bne	a3,zero,.L2243
.L2039:
	lw	a4,88(a4)
	li	a5,4
	beq	a4,a5,.L2041
.L2042:
	li	s2,20480
	addi	s2,s2,760
	li	a5,12288
	add	a5,s5,a5
	add	s2,s5,s2
	sw	a4,-1536(a5)
	mv	a0,s2
	call	VbrOptFrameMovingLevelStat
	mv	a0,s2
	call	VbrOptUpdateInfo
	lw	a4,120(s5)
	lw	a3,820(s5)
	li	a5,24576
	add	a5,s5,a5
	lw	a2,-1408(a5)
	lw	a1,1432(s5)
	slli	a4,a4,3
	beq	a3,zero,.L2244
.L2044:
	sw	a4,-1188(a5)
	sw	a2,-1184(a5)
	sw	a1,-1180(a5)
	j	.L2045
.L2028:
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s8)
	li	a4,5
	bleu	a3,a4,.L2245
.L2133:
	li	a3,1
	li	a5,12288
	sw	a3,1644(s5)
	add	a5,s5,a5
	lw	a4,-1620(a5)
	add	a4,a4,a3
	sw	a4,-1620(a5)
	lw	a5,24(s4)
	beq	a5,a3,.L2051
	lw	a5,1616(s5)
	bne	a5,zero,.L2055
	j	.L2056
.L2129:
	lw	a4,0(s8)
	li	a5,6
	bgtu	a4,a5,.L2130
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,658
	lla	a3,.LANCHOR0+952
	lla	a2,.LC5
	lla	a0,.LC333
	call	_printk
	j	.L2130
.L2058:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,852(s5)
	li	a4,4096
	addi	a4,a4,621
	lla	a3,.LANCHOR0+952
	lla	a2,.LC5
	lla	a0,.LC252
	call	_printk
	li	a4,12288
	add	a4,s5,a4
	lw	a3,-1624(a4)
	lw	a5,0(s8)
	addi	a3,a3,1
	sw	a3,-1624(a4)
.L2057:
	li	a4,2
	bgtu	a5,a4,.L2056
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,631
	lla	a3,.LANCHOR0+952
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC253
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L2056
.L2243:
	li	a5,3
	beq	a3,a5,.L2039
	li	a5,2
	li	a4,0
	bne	a3,a5,.L2042
.L2041:
	li	a5,12288
	add	a5,s5,a5
	lw	a4,-1572(a5)
	li	a3,1
	sw	a3,-1576(a5)
	add	a4,a4,a3
	sw	a4,-1572(a5)
	li	a4,4
	j	.L2042
.L2242:
	li	a5,1
	sw	a5,24(s4)
	lw	a5,1732(s5)
	li	a4,2
	addi	a3,a5,-1
	bgtu	a3,a4,.L2246
	j	.L2037
.L2239:
	mv	a0,s5
	call	h264UpdateParam.part.0
	j	.L2128
.L2048:
	addi	a0,a0,1748
	addi	a1,a1,304
	li	a2,4096
	add	a0,s5,a0
	add	a1,s1,a1
	addi	a2,a2,-992
	call	memcpy
.L2235:
	lw	s2,20(s4)
.L2236:
	lw	a5,0(s8)
.L2032:
	li	a4,1
	beq	s2,a4,.L2049
	lw	a6,24(s4)
	mv	s2,a6
	j	.L2034
.L2238:
	sw	s6,208(sp)
	sw	s7,204(sp)
	sw	s9,196(sp)
	sw	s11,188(sp)
	lw	s2,20(s5)
	li	s7,16384
	li	s6,8192
	add	a4,s2,s7
	lw	a2,712(a4)
	lw	a5,708(a4)
	lw	a1,716(a4)
	lw	a3,720(a4)
	add	s6,s5,s6
	add	a5,a5,a2
	lw	a2,-980(s3)
	lw	s1,1012(s6)
	add	a5,a5,a1
	add	a5,a5,a3
	li	a3,20480
	add	a5,a5,a2
	add	a3,s2,a3
	li	a2,4096
	lw	s11,-2012(a3)
	addi	a2,a2,-2048
	sw	a5,704(a4)
	li	a1,0
	mv	a0,s1
	sw	zero,-104(s0)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	call	memset
	li	a5,24576
	add	a5,s5,a5
	lw	a2,416(a5)
	add	a4,s5,s7
	li	a3,19
	sw	a2,-1240(s6)
	lw	a2,404(a5)
	sw	a2,-1208(s6)
	lw	a2,1240(a5)
	sw	a2,-372(s6)
	lw	a5,1244(a5)
	sw	a5,-368(s6)
	lhu	a5,192(a4)
	srli	a4,a5,8
	slli	a5,a5,8
	or	a5,a4,a5
	sh	a5,-1244(s6)
	lw	s9,1680(s3)
	lw	a0,-1752(s3)
	lw	a2,-1748(s3)
	sw	s9,1684(s3)
	lbu	a1,605(s11)
	lw	a4,-1744(s3)
	lw	a5,-1796(s3)
	sb	a1,1688(s3)
	lbu	a1,606(s11)
	sw	zero,1704(s3)
	sw	a0,1692(s3)
	sb	a1,1689(s3)
	sw	a2,1696(s3)
	sw	a4,1700(s3)
	sw	a5,1708(s3)
	beq	a5,a3,.L2247
.L2062:
	li	a4,4096
	add	a5,s5,a4
	lw	a3,-1728(a5)
	lw	a0,-1816(a5)
	lw	a1,-1812(a5)
	lw	a2,-1800(a5)
	lw	a7,-1808(a5)
	lw	a6,-1804(a5)
	sw	a3,1736(a5)
	lw	a3,-1576(a5)
	sw	a0,1748(a5)
	sw	a1,1752(a5)
	li	a0,8192
	li	a1,16384
	add	a4,a5,a4
	sw	a2,1764(a5)
	sw	a7,1756(a5)
	sw	a6,1760(a5)
	addi	a0,a0,-1608
	addi	a1,a1,144
	sw	a3,-1652(a4)
	add	a0,s5,a0
	add	a1,s5,a1
	li	a2,36
	call	memcpy
	lw	a5,772(s5)
	li	a3,66
	li	a4,0
	beq	a5,a3,.L2065
	addi	a5,a5,-77
	snez	a5,a5
	addi	a4,a5,1
.L2065:
	li	a5,4096
	add	a5,s5,a5
	sw	a4,1712(a5)
	lw	a2,776(s5)
	lw	a3,-1592(a5)
	li	a4,12288
	add	a4,s5,a4
	sw	a3,1724(a5)
	sw	a2,1716(a5)
	lw	a2,-1640(a4)
	lw	a4,-1588(a5)
	li	a1,274878464
	addi	a1,a1,-557
	mulh	a3,a2,a1
	srai	a6,a4,31
	lw	a0,72(a5)
	srai	a2,a2,31
	sw	a0,1740(a5)
	lw	a0,92(a5)
	mulh	a4,a4,a1
	srai	a3,a3,6
	sub	a3,a3,a2
	sw	a3,1728(a5)
	srai	a4,a4,6
	sub	a4,a4,a6
	sw	a4,1732(a5)
	bgt	a0,zero,.L2066
	lw	a0,1744(a5)
.L2066:
	li	s11,4096
	add	s6,s5,s11
	li	a5,12288
	sw	a0,1744(s6)
	add	a5,s5,a5
	lw	a4,-1600(a5)
	add	s7,s6,s11
	li	s3,8192
	sw	a4,1832(s6)
	lw	a4,-2032(a5)
	addi	s3,s3,-1572
	addi	a1,s11,-1356
	sw	a4,-1704(s7)
	lw	a4,1732(s5)
	add	s3,s5,s3
	add	a1,s5,a1
	sw	a4,-1708(s7)
	lw	a4,-1600(s6)
	li	a2,256
	mv	a0,s3
	sw	a4,1720(s6)
	lw	a4,-1616(a5)
	add	s11,s2,s11
	sw	a4,1836(s6)
	lw	a5,-1612(a5)
	sw	a5,1840(s6)
	lw	a5,1436(s5)
	sw	a5,-1700(s7)
	lw	a5,1440(s5)
	sw	a5,-1696(s7)
	lw	a5,1444(s5)
	sw	a5,-1692(s7)
	lw	a5,1412(s5)
	sw	a5,-1672(s7)
	lw	a5,1408(s5)
	sw	a5,-1676(s7)
	lw	a5,1404(s5)
	sw	a5,-1680(s7)
	lw	a5,1400(s5)
	sw	a5,-1684(s7)
	lw	a5,1424(s5)
	sw	a5,-1668(s7)
	lw	a5,1416(s5)
	sw	a5,-1664(s7)
	call	memcpy
	lw	a5,1704(s5)
	mv	a2,s9
	lla	a1,.LC254
	sw	a5,-1284(s7)
	lw	a5,1700(s5)
	mv	a0,s1
	sw	a5,-1280(s7)
	lw	a5,1724(s5)
	sw	a5,-1276(s7)
	lw	a5,1728(s5)
	sw	a5,-1272(s7)
	lw	a5,1720(s5)
	sw	a5,-1268(s7)
	lw	a5,-948(s6)
	lw	a4,36(a5)
	sw	a4,-1264(s7)
	lw	a3,44(a5)
	sub	a4,a4,a3
	sw	a4,-1260(s7)
	lw	a4,44(a5)
	sw	a4,-1252(s7)
	lw	a5,56(a5)
	sw	a5,-1256(s7)
	lw	a5,-932(s6)
	sw	a5,-1248(s7)
	lbu	a5,816(s5)
	sw	a5,1768(s6)
	lw	a5,1432(s5)
	sw	a5,1772(s6)
	lw	a4,852(s5)
	sw	a4,1780(s6)
	lw	a5,120(s5)
	slli	a5,a5,3
	sw	a5,1784(s6)
	lw	a5,1552(s5)
	sw	a5,1788(s6)
	lw	a3,568(s11)
	li	s11,16384
	add	s11,s2,s11
	call	sprintf
	mv	s9,a0
	lla	a2,.LC255
	lla	a1,.LC256
	add	a0,s1,a0
	call	sprintf
	lw	a5,1712(s6)
	lw	a3,1716(s6)
	addi	s9,s9,50
	slli	a5,a5,4
	lla	a2,.LANCHOR1
	add	a2,a2,a5
	add	a0,s1,s9
	lla	a1,.LC257
	call	sprintf
	lw	a5,1620(s11)
	lw	a4,1616(s11)
	lbu	a7,1689(s6)
	lbu	a6,1688(s6)
	lbu	a3,-1243(s7)
	lbu	a2,-1244(s7)
	add	s9,a0,s9
	add	a0,s1,s9
	lla	a1,.LC258
	call	sprintf
	lw	a5,1704(s6)
	lw	a4,1700(s6)
	lw	a3,1696(s6)
	lw	a2,1692(s6)
	lw	a6,724(s11)
	add	s9,a0,s9
	add	a0,s1,s9
	lla	a1,.LC259
	call	sprintf
	lw	a4,1708(s6)
	lw	a5,444(s6)
	lw	a1,-1604(s7)
	slli	a4,a4,4
	slli	a5,a5,4
	add	s9,a0,s9
	lla	a2,.LANCHOR1+48
	lla	a3,.LANCHOR1+416
	add	a2,a2,a4
	add	a3,a3,a5
	add	a0,s1,s9
	lbu	a5,429(s6)
	lla	a4,.LC242
	beq	a1,zero,.L2067
	bne	a5,zero,.L2248
.L2068:
	li	a5,4096
	add	a1,s5,a5
	add	t1,a1,a5
	lw	t4,-1652(t1)
	lw	a7,1752(a1)
	lw	a6,1764(a1)
	lw	a5,1748(a1)
	sw	t4,24(sp)
	lw	t4,1760(a1)
	sw	t4,20(sp)
	lw	a1,1756(a1)
	sw	a1,16(sp)
	lw	a1,-1584(t1)
	sw	a1,12(sp)
	lw	t4,-1588(t1)
	lla	a1,.LC260
	sw	t4,8(sp)
	lw	t4,-1592(t1)
	sw	t4,4(sp)
	lw	t1,-1596(t1)
	sw	t1,0(sp)
	call	sprintf
	add	s6,a0,s9
.L2069:
	li	a1,4096
	add	a1,s5,a1
	lw	a6,1740(a1)
	lw	a2,1724(a1)
	lw	a3,1728(a1)
	lw	a4,1732(a1)
	lw	a5,1720(a1)
	add	a0,s1,s6
	beq	a6,zero,.L2071
	lw	a6,1744(a1)
	lla	a1,.LC262
	call	sprintf
	add	s6,a0,s6
.L2072:
	li	a3,4096
	add	a5,s5,a3
	lw	a4,1832(a5)
	add	a5,a5,a3
	li	a3,7
	lw	a1,-1708(a5)
	add	a0,s1,s6
	lla	a2,.LANCHOR1+592
	bleu	a4,a3,.L2073
	mv	a4,a3
.L2073:
	li	a5,4096
	add	a3,s5,a5
	add	a7,a3,a5
	lw	a5,-1704(a7)
	lw	a6,1836(a3)
	lw	a3,1840(a3)
	addi	a5,a5,-1
	slli	a4,a4,4
	slli	a5,a5,4
	lla	t5,.LANCHOR1+784
	slli	a6,a6,4
	slli	a3,a3,3
	lla	t4,.LANCHOR1+880
	lla	t1,.LANCHOR1+912
	add	a2,a2,a4
	add	a4,t5,a5
	add	a5,t4,a6
	lla	t5,.LANCHOR1+720
	slli	t4,a1,3
	add	a6,t1,a3
	andi	a1,a1,-3
	li	t1,1
	add	a3,t5,t4
	beq	a1,t1,.L2249
	lla	a1,.LC266
	call	sprintf
	add	s6,a0,s6
.L2076:
	li	a2,8192
	add	a2,s5,a2
	lw	a5,-1700(a2)
	add	a0,s1,s6
	beq	a5,zero,.L2077
	lw	a3,-1692(a2)
	lw	a2,-1696(a2)
	lla	a1,.LC267
	call	sprintf
	add	s6,a0,s6
.L2078:
	lla	s9,.LANCHOR0
	addi	s7,s0,-84
	li	s11,8
	j	.L2080
.L2079:
	addi	s10,s10,1
	addi	s3,s3,32
	beq	s10,s11,.L2250
.L2080:
	lw	a5,0(s3)
	beq	a5,zero,.L2079
	lw	t1,8(s3)
	lbu	a7,12(s3)
	lw	a3,16(s3)
	lw	a5,24(s3)
	lw	a4,20(s3)
	lw	a6,28(s3)
	lw	a2,980(s9)
	lw	a1,984(s9)
	lw	a0,988(s9)
	sw	t1,0(sp)
	lw	t1,992(s9)
	slli	a7,a7,3
	sw	a2,-84(s0)
	sw	a1,-80(s0)
	mv	a2,s10
	sw	a0,-76(s0)
	add	a7,s7,a7
	add	a0,s1,s6
	add	a5,a3,a5
	add	a6,a4,a6
	lla	a1,.LC269
	sw	t1,-72(s0)
	addi	s10,s10,1
	call	sprintf
	add	s6,s6,a0
	addi	s3,s3,32
	bne	s10,s11,.L2080
.L2250:
	li	s3,4096
	add	s7,s5,s3
	add	s3,s7,s3
	lw	a3,-1280(s3)
	lw	a2,-1284(s3)
	lla	a1,.LC270
	add	a0,s1,s6
	call	sprintf
	lw	a2,-1276(s3)
	lw	a4,-1268(s3)
	lw	a3,-1272(s3)
	add	s6,a0,s6
	add	a0,s1,s6
	lla	a1,.LC271
	call	sprintf
	lw	a5,1768(s7)
	add	s9,a0,s6
	add	a0,s1,s9
	lla	a2,.LC246
	bne	a5,zero,.L2081
	lla	a2,.LC245
.L2081:
	li	s6,4096
	add	s7,s5,s6
	lw	a5,1784(s7)
	lw	a4,1788(s7)
	lw	a3,1432(s5)
	lla	a1,.LC272
	add	s3,s2,s6
	call	sprintf
	li	a5,12288
	add	a5,s5,a5
	lw	a4,-1620(a5)
	lw	a5,-1624(a5)
	lw	a3,576(s3)
	add	s9,a0,s9
	add	a2,a4,a5
	add	a2,a2,a3
	add	a0,s1,s9
	lla	a1,.LC273
	call	sprintf
	lw	a1,500(s3)
	lw	a6,168(s3)
	lw	a7,172(s3)
	lw	a4,176(s3)
	lw	a5,180(s3)
	lw	a2,160(s3)
	lw	a3,164(s3)
	sw	a1,32(sp)
	lw	a1,488(s3)
	add	s9,a0,s9
	add	a0,s1,s9
	sw	a1,28(sp)
	lw	a1,480(s3)
	add	s6,s7,s6
	sw	a1,24(sp)
	lw	t1,456(s3)
	lw	t2,460(s3)
	lla	a1,.LC274
	sw	t1,16(sp)
	sw	t2,20(sp)
	lw	t1,464(s3)
	lw	t2,468(s3)
	sw	t1,8(sp)
	sw	t2,12(sp)
	lw	t1,448(s3)
	lw	t2,452(s3)
	sw	t1,0(sp)
	sw	t2,4(sp)
	call	sprintf
	lw	t1,-24(s3)
	lw	t2,-20(s3)
	lw	a6,56(s3)
	lw	a7,60(s3)
	lw	a4,48(s3)
	lw	a5,52(s3)
	lw	a2,568(s3)
	sw	t1,32(sp)
	sw	t2,36(sp)
	lw	t1,-32(s3)
	lw	t2,-28(s3)
	add	s9,a0,s9
	sw	t1,24(sp)
	sw	t2,28(sp)
	lw	a3,536(s3)
	add	a0,s1,s9
	lla	a1,.LC275
	sw	a3,16(sp)
	lw	a3,524(s3)
	sw	a3,12(sp)
	lw	a3,516(s3)
	sw	a3,8(sp)
	lw	t1,-136(s3)
	lw	t2,-132(s3)
	sw	t1,0(sp)
	sw	t2,4(sp)
	call	sprintf
	lw	a1,-64(s3)
	lw	a6,64(s3)
	lw	a7,68(s3)
	lw	a4,-112(s3)
	lw	a5,-108(s3)
	lw	a2,-48(s3)
	lw	a3,-44(s3)
	add	s9,a0,s9
	sw	a1,0(sp)
	add	a0,s1,s9
	lla	a1,.LC276
	call	sprintf
	lw	a1,-76(s3)
	lw	a7,76(s3)
	lw	a6,72(s3)
	lw	a4,-128(s3)
	lw	a5,-124(s3)
	lw	a2,-40(s3)
	lw	a3,-36(s3)
	add	s9,a0,s9
	sw	a1,0(sp)
	add	a0,s1,s9
	lla	a1,.LC277
	call	sprintf
	lw	a6,-1248(s6)
	lw	a5,-1256(s6)
	lw	a4,-1252(s6)
	lw	a3,-1260(s6)
	lw	a2,-1264(s6)
	add	s9,a0,s9
	add	a0,s1,s9
	lla	a1,.LC278
	call	sprintf
	lw	a2,1736(s7)
	li	s6,16384
	add	s6,s2,s6
	lw	a7,692(s6)
	lbu	a3,1796(s3)
	lw	a6,700(s6)
	lw	a5,696(s6)
	lw	a4,720(s6)
	add	s9,a0,s9
	lla	a1,.LANCHOR1+1184
	slli	a2,a2,3
	add	a2,a1,a2
	add	a0,s1,s9
	lla	a1,.LC279
	call	sprintf
	lw	a4,708(s6)
	lw	a5,712(s6)
	lw	a6,716(s6)
	lbu	a3,1797(s3)
	add	a2,a4,a5
	add	s3,a0,s9
	add	a2,a2,a6
	add	a0,s1,s3
	lla	a1,.LC280
	call	sprintf
	lw	a2,688(s6)
	lw	a3,704(s6)
	add	s3,a0,s3
	add	a0,s1,s3
	lla	a1,.LC281
	call	sprintf
	lbu	a2,728(s6)
	add	s3,a0,s3
	bne	a2,zero,.L2251
.L2082:
	li	a5,4096
	add	s2,s2,a5
	add	a5,s5,a5
	lw	a2,1684(a5)
	lw	a3,568(s2)
	lw	a4,852(s5)
	add	a0,s1,s3
	lla	a1,.LC283
	call	sprintf
	li	a6,4096
	add	a5,a0,s3
	addi	a6,a6,-2048
	bgtu	a5,a6,.L2252
	li	a4,8192
	add	a4,s5,a4
	sw	a5,1016(a4)
.L2084:
	li	s6,8192
	add	s6,s5,s6
	li	a5,4096
	lw	s7,1020(s6)
	mv	a2,a5
	add	a5,s5,a5
	lw	s2,-1660(a5)
	lw	s1,-1656(a5)
	lw	a5,20(s5)
	addi	a2,a2,-1024
	li	a1,0
	mv	a0,s7
	sw	a5,-120(s0)
	li	s3,24576
	call	memset
	addi	s3,s3,376
	li	a0,8192
	add	s3,s5,s3
	addi	a0,a0,-1236
	mv	a1,s3
	add	a0,s5,a0
	li	a2,1292
	call	memcpy
	li	s10,24576
	add	a5,s5,s10
	lw	a3,292(a5)
	li	a4,6
	addi	s10,s3,1008
	sw	a3,396(s6)
	lw	a5,288(a5)
	sw	a5,392(s6)
	lw	a5,1732(s5)
	beq	a5,a4,.L2086
	addi	s10,s3,1144
.L2086:
	lw	s9,-120(s0)
	li	a0,4096
	li	s3,4096
	mv	a1,a0
	addi	s3,s3,1684
	add	s3,s5,s3
	addi	a0,a0,-1628
	addi	a1,a1,1852
	add	a1,s9,a1
	li	a2,116
	add	a0,s3,a0
	call	memcpy
	li	s11,4096
	li	a1,12288
	addi	a1,a1,-592
	addi	a0,s11,-1512
	add	a1,s9,a1
	li	a2,138
	add	a0,s3,a0
	call	memcpy
	li	a1,16384
	addi	a0,s11,-1284
	addi	a1,a1,56
	li	s6,12288
	add	a0,s3,a0
	add	a1,s9,a1
	li	a2,360
	call	memcpy
	add	s6,s5,s6
	lhu	a4,-2040(s6)
	li	a5,8192
	add	a5,s5,a5
	srli	a3,a4,8
	slli	a4,a4,8
	or	a4,a3,a4
	sh	a4,328(a5)
	add	a4,s5,s11
	lw	a4,1008(a4)
	sw	a4,332(a5)
	lw	a4,1472(s5)
	sb	a4,336(a5)
	lw	a4,1468(s5)
	sw	a4,340(a5)
	lbu	a4,1480(s5)
	sb	a4,344(a5)
	beq	a4,zero,.L2087
	mul	a0,s2,s1
	add	s11,s9,s11
	lbu	a4,1136(s11)
	li	s6,4096
	mv	s11,s6
	sb	a4,345(a5)
	mv	s1,s6
	addi	s11,s11,1180
	addi	s6,s6,1844
	addi	s1,s1,652
	call	__floatunsisf
	lw	s3,.LC4
	add	a5,s9,s11
	mv	s2,a0
	add	s6,s5,s6
	add	s1,s9,s1
	sw	a5,-124(s0)
.L2088:
	addi	s9,s1,-44
	mv	s11,s6
.L2089:
	lw	a0,0(s9)
	addi	s9,s9,4
	addi	s11,s11,4
	call	__floatsisf
	mv	a1,s3
	call	__mulsf3
	mv	a1,s2
	call	__divsf3
	sw	a0,-4(s11)
	bne	s1,s9,.L2089
	lw	a5,-124(s0)
	addi	s1,s1,44
	addi	s6,s6,44
	bne	a5,s1,.L2088
	lw	a5,-120(s0)
	li	a0,8192
	li	a1,4096
	addi	a0,a0,-1724
	addi	a1,a1,1688
	add	a0,s5,a0
	add	a1,a5,a1
	li	a2,16
	call	memcpy
.L2087:
	lw	a4,1788(s5)
	li	a5,4096
	add	a5,s5,a5
	sw	a4,1792(a5)
	lw	a4,1796(s5)
	li	a2,4
	sw	a4,1796(a5)
	lw	a4,1800(s5)
	sw	a4,1800(a5)
	lw	a4,1804(s5)
	sw	a4,1804(a5)
	lw	a3,48(s5)
	lw	a4,108(a3)
	bleu	a4,a2,.L2091
	mv	a4,a2
.L2091:
	sw	a4,1808(a5)
	lw	a3,88(a3)
	li	a4,4096
	li	a5,4
	add	a4,s5,a4
	bleu	a3,a5,.L2092
	mv	a3,a5
.L2092:
	li	a5,4096
	sw	a3,1812(a4)
	add	a3,s5,a5
	lw	a2,1648(a3)
	li	a4,12288
	add	a4,s5,a4
	sw	a2,1816(a3)
	lw	a1,116(s5)
	add	a5,a3,a5
	li	a2,16384
	sw	a1,1824(a3)
	lw	a0,-1548(a4)
	add	a2,s5,a2
	li	a1,2
	sw	a0,1828(a3)
	lw	a3,-1580(a4)
	sb	a3,346(a5)
	lw	a3,-1576(a4)
	sb	a3,347(a5)
	lw	a3,-1572(a4)
	sw	a3,348(a5)
	lw	a4,-1568(a4)
	sw	a4,352(a5)
	lbu	a4,208(a2)
	sw	a4,388(a5)
	lw	a4,1584(s5)
	sw	a4,356(a5)
	lw	a4,1588(s5)
	bleu	a4,a1,.L2093
	mv	a4,a1
.L2093:
	sw	a4,360(a5)
	lw	a4,1592(s5)
	li	a5,8192
	add	a5,s5,a5
	sw	a4,364(a5)
	lw	a4,1596(s5)
	li	a3,2
	sw	a4,368(a5)
	lw	a4,1604(s5)
	bleu	a4,a3,.L2094
	mv	a4,a3
.L2094:
	sw	a4,376(a5)
	lw	a3,1608(s5)
	li	a5,4096
	add	a4,s5,a5
	add	s1,a4,a5
	sw	a3,380(s1)
	lw	a3,1612(s5)
	lw	s9,-120(s0)
	lla	a1,.LC285
	sw	a3,384(s1)
	add	a5,s9,a5
	lw	a3,568(a5)
	lw	a2,1684(a4)
	lw	a4,852(s5)
	mv	a0,s7
	li	s3,24576
	call	sprintf
	lbu	a2,328(s1)
	lbu	a3,329(s1)
	mv	s2,a0
	lla	a1,.LC286
	add	a0,s7,a0
	call	sprintf
	add	s3,s5,s3
	mv	a5,a0
	lw	a1,.LC287
	lw	a0,1708(s3)
	add	s2,s2,a5
	call	__mulsf3
	lw	a1,.LC287
	call	__mulsf3
	call	__fixsfsi
	lw	a1,.LC287
	mv	s6,a0
	lw	a0,1732(s3)
	call	__mulsf3
	lw	a1,.LC287
	call	__mulsf3
	call	__fixsfsi
	mv	a3,a0
	lw	a1,.LC287
	lw	a0,1728(s3)
	mv	s3,a3
	call	__mulsf3
	lw	a1,.LC287
	call	__mulsf3
	call	__fixsfsi
	mv	a4,s6
	mv	a2,a0
	mv	a3,s3
	add	a0,s7,s2
	lla	a1,.LC288
	call	sprintf
	li	a5,16384
	add	a5,s9,a5
	lbu	a2,992(a5)
	lbu	a3,52(s1)
	add	s2,s2,a0
	add	a0,s7,s2
	lla	a1,.LC289
	call	sprintf
	mv	a5,a0
	lw	a1,.LC4
	lw	a0,384(s1)
	add	s2,s2,a5
	lw	s3,380(s1)
	call	__mulsf3
	call	__fixsfsi
	lw	a1,376(s1)
	lw	a2,360(s1)
	lw	a5,368(s1)
	lw	a4,364(s1)
	lw	t4,356(s1)
	slli	a3,a1,2
	add	a3,a3,a1
	lla	t1,.LANCHOR1+1388
	lla	a1,.LANCHOR1+1328
	slli	a2,a2,3
	slli	a3,a3,2
	mv	a6,a0
	srli	a5,a5,3
	add	a3,a1,a3
	mv	a7,s3
	srli	a4,a4,3
	sw	t4,0(sp)
	add	a2,t1,a2
	add	a0,s7,s2
	lla	a1,.LC290
	call	sprintf
	lbu	a5,56(s1)
	add	s6,s2,a0
	beq	a5,zero,.L2095
	lbu	a2,58(s1)
	add	a0,s7,s6
	bne	a2,zero,.L2253
	lbu	a5,.LC297
	lbu	t1,.LC297+1
	lbu	a7,.LC297+2
	lbu	a6,.LC297+3
	lbu	a1,.LC297+4
	lbu	a2,.LC297+5
	lbu	a3,.LC297+6
	lbu	a4,.LC297+7
	sb	a5,0(a0)
	lbu	a5,.LC297+8
	addi	s6,s6,8
	sb	t1,1(a0)
	sb	a7,2(a0)
	sb	a6,3(a0)
	sb	a1,4(a0)
	sb	a2,5(a0)
	sb	a3,6(a0)
	sb	a4,7(a0)
	sb	a5,8(a0)
.L2099:
	li	a3,8192
	add	a3,s5,a3
	lbu	a2,154(a3)
	bne	a2,zero,.L2254
.L2100:
	li	a5,8192
	add	s2,s5,a5
	lbu	a5,148(s2)
	add	a0,s7,s6
	beq	a5,zero,.L2101
	lw	a1,168(s2)
	lbu	a5,158(s2)
	lw	a7,140(s2)
	lw	a6,136(s2)
	lbu	a4,157(s2)
	lbu	a3,150(s2)
	lbu	a2,151(s2)
	sw	a1,8(sp)
	lw	a1,164(s2)
	sw	a1,4(sp)
	lw	a1,160(s2)
	sw	a1,0(sp)
	lla	a1,.LC299
	call	sprintf
	lbu	a5,152(s2)
	add	s6,s6,a0
	beq	a5,zero,.L2095
	lbu	a1,117(s2)
	lbu	a7,105(s2)
	lbu	a6,104(s2)
	lbu	a5,103(s2)
	lbu	a4,102(s2)
	lbu	a3,101(s2)
	lbu	a2,100(s2)
	sw	a1,80(sp)
	lbu	a1,116(s2)
	sw	a1,76(sp)
	lbu	a1,115(s2)
	sw	a1,72(sp)
	lbu	a1,114(s2)
	sw	a1,68(sp)
	lbu	a0,113(s2)
	lla	a1,.LC300
	sw	a0,64(sp)
	lbu	t1,112(s2)
	add	a0,s7,s6
	sw	t1,60(sp)
	lbu	t1,111(s2)
	sw	t1,56(sp)
	lbu	t1,110(s2)
	sw	t1,52(sp)
	lbu	t1,109(s2)
	sw	t1,48(sp)
	lbu	t1,126(s2)
	sw	t1,44(sp)
	lbu	t1,125(s2)
	sw	t1,40(sp)
	lbu	t1,124(s2)
	sw	t1,36(sp)
	lbu	t1,123(s2)
	sw	t1,32(sp)
	lbu	t1,122(s2)
	sw	t1,28(sp)
	lbu	t1,121(s2)
	sw	t1,24(sp)
	lbu	t1,120(s2)
	sw	t1,20(sp)
	lbu	t1,119(s2)
	sw	t1,16(sp)
	lbu	t1,118(s2)
	sw	t1,12(sp)
	lbu	t1,108(s2)
	sw	t1,8(sp)
	lbu	t1,107(s2)
	sw	t1,4(sp)
	lbu	t1,106(s2)
	sw	t1,0(sp)
	call	sprintf
	add	s6,s6,a0
.L2095:
	li	s3,4096
	add	s11,s5,s3
	lw	a5,1812(s11)
	lw	a4,1808(s11)
	lla	a3,.LANCHOR1+1412
	slli	a5,a5,4
	lw	a0,1460(s5)
	lw	a1,1456(s5)
	lw	t1,1464(s5)
	add	s2,s11,s3
	add	a5,a3,a5
	slli	a4,a4,4
	lla	a3,.LANCHOR1+1492
	lbu	a2,336(s2)
	lw	a7,1452(s5)
	lw	a6,1816(s11)
	add	a4,a3,a4
	lw	a3,340(s2)
	sw	a0,4(sp)
	sw	a1,0(sp)
	sw	t1,8(sp)
	lla	a1,.LC302
	add	a0,s7,s6
	call	sprintf
	lbu	a5,344(s2)
	add	s1,s6,a0
	bne	a5,zero,.L2255
.L2102:
	lw	a5,1732(s5)
	beq	a5,zero,.L2256
.L2103:
	li	a5,4096
	add	a4,s5,a5
	add	s2,a4,a5
	lw	a3,-120(s0)
	lw	a0,388(s2)
	li	a1,12288
	add	a5,a3,a5
	lw	a2,1828(a4)
	lw	a3,1800(a5)
	lw	a7,352(s2)
	lw	a6,348(s2)
	lbu	a5,347(s2)
	lbu	a4,346(s2)
	add	a1,s5,a1
	sw	a0,4(sp)
	lw	a1,-1564(a1)
	add	a0,s7,s1
	sw	a1,0(sp)
	lla	a1,.LC307
	call	sprintf
	lbu	a2,273(s2)
	add	s1,s1,a0
	add	a0,s7,s1
	beq	a2,zero,.L2104
	lbu	a5,276(s2)
	lbu	a7,270(s2)
	lbu	a6,277(s2)
	lbu	a4,275(s2)
	lbu	a3,274(s2)
	sw	zero,4(sp)
	lbu	a1,271(s2)
	sw	a1,0(sp)
	lla	a1,.LC308
	call	sprintf
	lbu	a5,274(s2)
	add	s1,s1,a0
	beq	a5,zero,.L2105
	lbu	a5,286(s2)
	lla	a2,.LC248
	bne	a5,zero,.L2106
	lla	a2,.LC247
.L2106:
	li	a1,8192
	add	a1,s5,a1
	lhu	a7,176(a1)
	lhu	a6,174(a1)
	lhu	a5,172(a1)
	lbu	a4,289(a1)
	lbu	a3,288(a1)
	lhu	a1,178(a1)
	add	a0,s7,s1
	sw	a1,0(sp)
	lla	a1,.LC309
	call	sprintf
	add	s1,s1,a0
.L2105:
	li	a5,8192
	add	a5,s5,a5
	lbu	a4,275(a5)
	bne	a4,zero,.L2257
.L2107:
	li	a5,8192
	add	s2,s5,a5
	lw	a5,-1240(s2)
	bne	a5,zero,.L2258
.L2109:
	lw	a4,1732(s5)
	li	a5,4
	beq	a4,a5,.L2113
	li	t1,8192
	add	t1,s5,t1
	lbu	a1,-444(t1)
	lw	a5,-440(t1)
	lw	a7,-432(t1)
	lw	a6,-436(t1)
	lbu	a4,-488(t1)
	lw	a3,-376(t1)
	lw	a2,-452(t1)
	sw	a1,60(sp)
	lbu	a1,-445(t1)
	lla	a0,.LANCHOR1+1920
	slli	a2,a2,4
	sw	a1,56(sp)
	lbu	a1,-446(t1)
	add	a2,a0,a2
	sw	a1,52(sp)
	lw	a1,-380(t1)
	sw	a1,48(sp)
	lw	a1,-384(t1)
	sw	a1,44(sp)
	lw	a0,-388(t1)
	lla	a1,.LC323
	sw	a0,40(sp)
	lw	t4,-392(t1)
	add	a0,s7,s1
	sw	t4,36(sp)
	lw	t4,-396(t1)
	sw	t4,32(sp)
	lw	t4,-400(t1)
	sw	t4,28(sp)
	lw	t4,-404(t1)
	sw	t4,24(sp)
	lw	t4,-408(t1)
	sw	t4,20(sp)
	lw	t4,-412(t1)
	sw	t4,16(sp)
	lw	t4,-416(t1)
	sw	t4,12(sp)
	lw	t4,-420(t1)
	sw	t4,8(sp)
	lw	t4,-424(t1)
	sw	t4,4(sp)
	lw	t1,-428(t1)
	sw	t1,0(sp)
	call	sprintf
	lw	a5,1732(s5)
	add	s1,s1,a0
	bne	a5,zero,.L2259
.L2114:
	li	s2,24576
	add	s2,s5,s2
	lw	a0,-1024(s2)
	lw	a1,.LC324
	lla	s3,.LANCHOR1+1732
	add	s6,s7,s1
	call	__mulsf3
	call	__fixsfsi
	lw	a6,64(s10)
	lw	a4,12(s10)
	lw	a3,16(s10)
	lw	a2,0(s10)
	lw	a5,8(s10)
	lw	a1,4(s10)
	sw	a6,56(sp)
	lw	a7,60(s10)
	mv	s11,a0
	slli	a6,a5,2
	sw	a7,52(sp)
	lw	a7,56(s10)
	add	a6,a6,a5
	slli	a5,a1,2
	sw	a7,48(sp)
	lw	a7,52(s10)
	add	a5,a5,a1
	slli	a5,a5,2
	sw	a7,44(sp)
	lw	a7,48(s10)
	slli	a6,a6,2
	add	a6,s3,a6
	sw	a7,40(sp)
	lw	a0,44(s10)
	add	s3,s3,a5
	lw	a1,.LC324
	sw	a0,36(sp)
	lw	a0,40(s10)
	sw	a4,-136(s0)
	sw	a3,-132(s0)
	sw	a0,32(sp)
	lw	a5,36(s10)
	sw	a2,-128(s0)
	sw	a6,-124(s0)
	sw	a5,28(sp)
	lw	a0,-1028(s2)
	call	__mulsf3
	call	__fixsfsi
	sw	a0,24(sp)
	lw	a0,-1032(s2)
	lw	a1,.LC324
	call	__mulsf3
	call	__fixsfsi
	sw	a0,20(sp)
	lw	a1,.LC324
	lw	a0,-1036(s2)
	call	__mulsf3
	call	__fixsfsi
	sw	a0,16(sp)
	lw	a1,.LC324
	lw	a0,-1040(s2)
	call	__mulsf3
	call	__fixsfsi
	sw	a0,12(sp)
	lw	a0,-1012(s2)
	lw	a1,.LC324
	call	__mulsf3
	call	__fixsfsi
	sw	a0,8(sp)
	lw	a0,-1016(s2)
	lw	a1,.LC324
	call	__mulsf3
	call	__fixsfsi
	sw	a0,4(sp)
	lw	a1,.LC324
	lw	a0,-1020(s2)
	call	__mulsf3
	call	__fixsfsi
	lw	a6,-124(s0)
	lw	a4,-136(s0)
	lw	a3,-132(s0)
	lw	a2,-128(s0)
	sw	a0,0(sp)
	mv	a7,s11
	mv	a5,s3
	mv	a0,s6
	lla	a1,.LC325
	call	sprintf
	add	s1,s1,a0
.L2113:
	lw	a4,-120(s0)
	li	a5,16384
	add	s2,a4,a5
	lw	a4,528(s2)
	bne	a4,zero,.L2260
.L2115:
	lw	a4,-120(s0)
	li	a5,12288
	add	a0,s7,s1
	add	a5,a4,a5
	lw	a2,-448(a5)
	beq	a2,zero,.L2116
	lw	a3,-444(a5)
	lla	a1,.LC327
	call	sprintf
	add	s1,s1,a0
.L2117:
	lw	a4,-120(s0)
	li	a5,4096
	add	s2,s5,a5
	add	s9,a4,a5
	lw	a3,568(s9)
	lw	a2,1684(s2)
	lw	a4,852(s5)
	add	a0,s7,s1
	lla	a1,.LC329
	call	sprintf
	li	a6,4096
	add	a5,s1,a0
	addi	a6,a6,-1024
	lw	a3,0(s8)
	bgt	a5,a6,.L2261
	li	a4,8192
	add	a4,s5,a4
	sw	a5,1024(a4)
.L2123:
	li	a4,8192
	add	a4,s5,a4
	lw	a4,1016(a4)
	beq	a4,zero,.L2124
.L2120:
	li	a2,8192
	add	a2,s5,a2
	lw	a2,1012(a2)
	sw	a4,-100(s0)
	sw	a2,-104(s0)
.L2124:
	beq	a5,zero,.L2125
.L2121:
	li	a4,8192
	add	a4,s5,a4
	lw	a4,1020(a4)
	sw	a5,-92(s0)
	sw	a4,-96(s0)
.L2125:
	li	a5,4096
	add	a5,s5,a5
	lw	a5,1680(a5)
	li	s1,2
	sw	a5,-88(s0)
	bleu	a3,s1,.L2262
.L2127:
	li	a5,4096
	add	a5,s5,a5
	lw	a4,-1784(a5)
	lw	a0,-1780(a5)
	addi	a1,s0,-104
	lw	a5,100(a4)
	jalr	a5
	lw	s6,208(sp)
	lw	s7,204(sp)
	lw	s9,196(sp)
	lw	s10,192(sp)
	lw	s11,188(sp)
	j	.L2061
.L2249:
	lw	a1,-1240(a7)
	beq	a1,zero,.L2075
	lw	t4,-368(a7)
	lw	t1,-372(a7)
	slli	a1,a1,4
	lla	t5,.LANCHOR1+1152
	slli	t4,t4,5
	slli	t1,t1,5
	mv	a7,a4
	add	a4,t5,a1
	lla	t5,.LANCHOR1+928
	lla	a1,.LANCHOR1+1024
	sw	a6,4(sp)
	sw	a5,0(sp)
	add	a6,t5,t4
	add	a5,a1,t1
	lla	a1,.LC264
	call	sprintf
	add	s6,a0,s6
	j	.L2076
.L2077:
	lw	a1,520(s5)
	lw	a7,-1676(a2)
	lw	a6,-1672(a2)
	lw	a5,-1684(a2)
	lw	a4,-1680(a2)
	lw	a3,-1668(a2)
	lw	a2,-1664(a2)
	sw	a1,0(sp)
	lla	a1,.LC268
	call	sprintf
	add	s6,a0,s6
	j	.L2078
.L2104:
	li	a2,0
	lla	a1,.LC315
	call	sprintf
	addi	s1,s1,15
	j	.L2107
.L2071:
	lla	a1,.LC263
	call	sprintf
	add	s6,a0,s6
	j	.L2072
.L2067:
	beq	a5,zero,.L2070
	lbu	a5,436(s6)
	lla	a4,.LC244
	beq	a5,zero,.L2070
	lla	a4,.LC243
.L2070:
	li	a5,4096
	add	a1,s5,a5
	add	a5,a1,a5
	lw	t1,-1652(a5)
	lw	a7,1752(a1)
	lw	a6,1764(a1)
	lw	a5,1748(a1)
	sw	t1,8(sp)
	lw	t1,1760(a1)
	sw	t1,4(sp)
	lw	a1,1756(a1)
	sw	a1,0(sp)
	lla	a1,.LC261
	call	sprintf
	add	s6,a0,s9
	j	.L2069
.L2116:
	li	a2,0
	lla	a1,.LC328
	call	sprintf
	addi	s1,s1,13
	j	.L2117
.L2049:
	li	a4,3
	bgtu	a5,a4,.L2133
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,852(s5)
	li	a4,4096
	addi	a4,a4,610
	lla	a3,.LANCHOR0+952
	lla	a2,.LC5
	lla	a0,.LC250
	call	_printk
	li	a4,12288
	sw	s2,1644(s5)
	add	a4,s5,a4
	lw	a3,-1620(a4)
	lw	a5,0(s8)
	addi	a3,a3,1
	sw	a3,-1620(a4)
	lw	s2,24(s4)
	j	.L2034
.L2247:
	lbu	a5,-1773(s3)
	bne	a5,zero,.L2263
	lbu	a5,-1774(s3)
	beq	a5,zero,.L2064
	li	a5,21
	sw	a5,1708(s3)
	j	.L2062
.L2075:
	mv	a7,a6
	lla	a1,.LC265
	mv	a6,a5
	mv	a5,a4
	lla	a4,.LANCHOR1+1152
	call	sprintf
	add	s6,a0,s6
	j	.L2076
.L2256:
	li	a3,8192
	add	a3,s5,a3
	lw	a2,-456(a3)
	lw	a0,-484(a3)
	lw	t1,-480(a3)
	lw	a7,-464(a3)
	lw	a6,-468(a3)
	lw	a5,-472(a3)
	lw	a4,-476(a3)
	sw	a2,4(sp)
	lw	t4,-460(a3)
	slli	a1,t1,2
	slli	a2,a0,2
	add	a3,a1,t1
	add	a2,a2,a0
	lla	a1,.LANCHOR1+1640
	lla	a0,.LANCHOR1+1620
	slli	a3,a3,1
	slli	a2,a2,2
	add	a3,a0,a3
	add	a2,a1,a2
	add	a0,s7,s1
	sw	t4,0(sp)
	lla	a1,.LC306
	call	sprintf
	add	s1,s1,a0
	j	.L2103
.L2260:
	lw	a3,536(s2)
	lw	a2,532(s2)
	lw	a0,576(s2)
	sw	a3,-128(s0)
	sw	a2,-124(s0)
	call	__fixsfsi
	lw	s11,564(s2)
	lw	s10,552(s2)
	lw	s6,544(s2)
	lw	s3,540(s2)
	sw	a0,24(sp)
	lw	a0,572(s2)
	add	s9,s7,s1
	call	__fixsfsi
	sw	a0,20(sp)
	lw	a4,560(s2)
	sw	a4,16(sp)
	lw	a4,548(s2)
	sw	a4,12(sp)
	lw	a4,568(s2)
	sw	a4,8(sp)
	lw	a4,556(s2)
	sw	a4,4(sp)
	lw	a0,580(s2)
	call	__fixsfsi
	lw	a3,-128(s0)
	lw	a2,-124(s0)
	sw	a0,0(sp)
	mv	a7,s11
	mv	a6,s10
	mv	a5,s6
	mv	a4,s3
	mv	a0,s9
	lla	a1,.LC326
	call	sprintf
	add	s1,s1,a0
	j	.L2115
.L2258:
	lw	a6,-1164(s2)
	lw	a4,-1172(s2)
	lw	a3,-1232(s2)
	lw	a2,-1236(s2)
	lw	a0,-1064(s2)
	lw	a1,.LC4
	sw	a6,-136(s0)
	sw	a4,-132(s0)
	sw	a3,-128(s0)
	sw	a2,-124(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	s6,-1168(s2)
	lw	s11,396(s2)
	sw	a0,32(sp)
	lw	a0,-1068(s2)
	lw	a1,.LC4
	add	s3,s7,s1
	call	__mulsf3
	call	__fixsfsi
	sw	a0,28(sp)
	lw	a0,-1072(s2)
	lw	a1,.LC4
	call	__mulsf3
	call	__fixsfsi
	sw	a0,24(sp)
	lw	a0,-1076(s2)
	lw	a1,.LC4
	call	__mulsf3
	call	__fixsfsi
	sw	a0,20(sp)
	lw	a0,-1080(s2)
	lw	a1,.LC4
	call	__mulsf3
	call	__fixsfsi
	sw	a0,16(sp)
	lw	a0,-1084(s2)
	lw	a1,.LC4
	call	__mulsf3
	call	__fixsfsi
	sw	a0,12(sp)
	lw	a0,-1088(s2)
	lw	a1,.LC4
	call	__mulsf3
	call	__fixsfsi
	sw	a0,8(sp)
	lw	a0,-1092(s2)
	lw	a1,.LC4
	call	__mulsf3
	call	__fixsfsi
	sw	a0,4(sp)
	lw	a1,392(s2)
	lw	a4,-132(s0)
	lw	a6,-136(s0)
	lw	a3,-128(s0)
	lw	a2,-124(s0)
	mv	a5,s6
	sw	a1,0(sp)
	mv	a7,s11
	mv	a0,s3
	lla	a1,.LC316
	call	sprintf
	lw	a4,1732(s5)
	li	a5,2
	add	s6,s1,a0
	beq	a4,a5,.L2264
.L2110:
	li	s3,4096
	add	s2,s5,s3
	add	s2,s2,s3
	lw	a5,-556(s2)
	li	a1,24576
	lw	a4,-1224(s2)
	lbu	a3,-1216(s2)
	lbu	a2,-1228(s2)
	lbu	a0,-550(s2)
	lhu	s11,-548(s2)
	lw	s9,-1220(s2)
	add	a1,s5,a1
	sw	a5,40(sp)
	lw	a7,1856(a1)
	slli	a5,a0,2
	add	a5,a5,a0
	sw	a7,36(sp)
	lw	a7,1852(a1)
	lla	a6,.LANCHOR1+1872
	slli	a5,a5,2
	sw	a7,32(sp)
	lbu	a0,-562(s2)
	lla	s1,.LANCHOR1+1812
	add	s1,s1,a5
	sw	a0,28(sp)
	lbu	a0,-563(s2)
	lw	a1,.LC4
	sw	a4,-132(s0)
	sw	a0,24(sp)
	lbu	a0,-564(s2)
	sw	a3,-128(s0)
	sw	a2,-124(s0)
	slli	a0,a0,4
	add	a5,a6,a0
	sw	a5,20(sp)
	lbu	a5,-551(s2)
	sw	a5,16(sp)
	lbu	a5,-552(s2)
	sw	a5,12(sp)
	lw	a0,-540(s2)
	call	__mulsf3
	call	__fixsfsi
	sw	a0,8(sp)
	lw	a0,-544(s2)
	lw	a1,.LC4
	call	__mulsf3
	call	__fixsfsi
	sw	a0,4(sp)
	lhu	a1,-546(s2)
	lw	a4,-132(s0)
	lw	a3,-128(s0)
	lw	a2,-124(s0)
	mv	a6,s1
	sw	a1,0(sp)
	mv	a7,s11
	lla	a1,.LC318
	mv	a5,s9
	add	a0,s7,s6
	call	sprintf
	lw	a1,-1204(s2)
	add	s1,s6,a0
	bne	a1,zero,.L2265
.L2111:
	li	s3,8192
	add	s3,s5,s3
	lbu	a1,-791(s3)
	li	s2,24576
	lbu	a2,-536(s3)
	lw	a7,-520(s3)
	lw	a6,-524(s3)
	lw	a5,-528(s3)
	lw	a4,-532(s3)
	lbu	a3,-535(s3)
	add	s2,s5,s2
	sw	a1,36(sp)
	lw	a1,-568(s2)
	add	a0,s7,s1
	sw	a1,32(sp)
	lw	a1,-560(s2)
	sw	a1,28(sp)
	lw	a1,-572(s2)
	sw	a1,24(sp)
	lw	t1,-564(s2)
	lla	a1,.LC321
	sw	t1,20(sp)
	lw	t1,-580(s2)
	sw	t1,16(sp)
	lw	t1,-576(s2)
	sw	t1,12(sp)
	lw	t1,-588(s2)
	sw	t1,8(sp)
	lw	t1,-584(s2)
	sw	t1,4(sp)
	lw	t1,-592(s2)
	sw	t1,0(sp)
	call	sprintf
	lbu	a2,-516(s3)
	add	s1,s1,a0
	bne	a2,zero,.L2112
	lw	a5,1852(s2)
	beq	a5,zero,.L2109
.L2112:
	li	a0,8192
	add	a0,s5,a0
	lbu	t1,-489(a0)
	li	a1,24576
	add	a1,s5,a1
	lw	a6,-504(a0)
	lw	a5,-508(a0)
	lw	a4,-500(a0)
	lbu	a3,-515(a0)
	lw	a7,1860(a1)
	sw	t1,20(sp)
	lbu	a1,-490(a0)
	sw	a1,16(sp)
	lbu	a1,-491(a0)
	sw	a1,12(sp)
	lbu	a1,-492(a0)
	sw	a1,8(sp)
	lw	t1,-496(a0)
	lla	a1,.LC322
	sw	t1,4(sp)
	lw	t1,-512(a0)
	add	a0,s7,s1
	sw	t1,0(sp)
	call	sprintf
	add	s1,s1,a0
	j	.L2109
.L2255:
	lw	a0,1864(s11)
	add	s6,s7,s1
	call	__fixsfsi
	mv	a7,a0
	lw	a0,1860(s11)
	sw	a7,-144(s0)
	call	__fixsfsi
	mv	a6,a0
	lw	a0,1856(s11)
	sw	a6,-140(s0)
	call	__fixsfsi
	mv	a5,a0
	lw	a0,1852(s11)
	sw	a5,-136(s0)
	call	__fixsfsi
	mv	a4,a0
	lw	a0,1848(s11)
	sw	a4,-132(s0)
	call	__fixsfsi
	mv	a3,a0
	lw	a0,1844(s11)
	sw	a3,-128(s0)
	call	__fixsfsi
	lbu	a1,345(s2)
	sw	a0,-124(s0)
	sw	a1,20(sp)
	lw	a0,1884(s11)
	call	__fixsfsi
	sw	a0,16(sp)
	lw	a0,1880(s11)
	call	__fixsfsi
	sw	a0,12(sp)
	lw	a0,1876(s11)
	call	__fixsfsi
	sw	a0,8(sp)
	lw	a0,1872(s11)
	call	__fixsfsi
	sw	a0,4(sp)
	lw	a0,1868(s11)
	call	__fixsfsi
	lw	a7,-144(s0)
	lw	a6,-140(s0)
	lw	a5,-136(s0)
	lw	a4,-132(s0)
	lw	a3,-128(s0)
	lw	a2,-124(s0)
	lla	a1,.LC303
	sw	a0,0(sp)
	mv	a0,s6
	call	sprintf
	lbu	a6,-1720(s2)
	lbu	a5,-1721(s2)
	lbu	a4,-1722(s2)
	lbu	a3,-1723(s2)
	lbu	a2,-1724(s2)
	mv	s6,a0
	lw	a0,332(s2)
	sw	a6,-140(s0)
	sw	a5,-136(s0)
	sw	a4,-132(s0)
	sw	a3,-128(s0)
	sw	a2,-124(s0)
	call	__fixsfsi
	lbu	s11,-1719(s2)
	sw	a0,40(sp)
	lbu	a1,-1709(s2)
	lw	a6,-140(s0)
	lw	a5,-136(s0)
	sw	a1,36(sp)
	lbu	a1,-1710(s2)
	lw	a4,-132(s0)
	lw	a3,-128(s0)
	sw	a1,32(sp)
	lbu	a1,-1711(s2)
	lw	a2,-124(s0)
	add	s6,s1,s6
	sw	a1,28(sp)
	lbu	t1,-1712(s2)
	add	s1,s7,s6
	mv	a7,s11
	sw	t1,24(sp)
	lbu	t1,-1713(s2)
	mv	a0,s1
	lla	a1,.LC304
	sw	t1,20(sp)
	lbu	t1,-1714(s2)
	sw	t1,16(sp)
	lbu	t1,-1715(s2)
	sw	t1,12(sp)
	lbu	t1,-1716(s2)
	sw	t1,8(sp)
	lbu	t1,-1717(s2)
	sw	t1,4(sp)
	lbu	t1,-1718(s2)
	sw	t1,0(sp)
	call	sprintf
	lw	a5,-120(s0)
	lbu	a1,741(s2)
	lla	t1,.LANCHOR1+1556
	add	s3,a5,s3
	lbu	a7,1725(s3)
	lbu	a6,1724(s3)
	lbu	a5,1723(s3)
	lbu	a4,1722(s3)
	lbu	a3,1721(s3)
	lbu	a2,1720(s3)
	sw	a1,64(sp)
	lbu	a1,740(s2)
	add	s6,s6,a0
	add	a0,s7,s6
	sw	a1,60(sp)
	lw	a1,736(s2)
	sw	a1,56(sp)
	lw	a1,732(s2)
	sw	a1,52(sp)
	lbu	a1,728(s2)
	sw	a1,48(sp)
	lw	t4,724(s2)
	lla	a1,.LC305
	slli	t4,t4,4
	add	t1,t1,t4
	sw	t1,44(sp)
	lbu	t1,1736(s3)
	sw	t1,40(sp)
	lbu	t1,1735(s3)
	sw	t1,36(sp)
	lbu	t1,1734(s3)
	sw	t1,32(sp)
	lbu	t1,1733(s3)
	sw	t1,28(sp)
	lbu	t1,1732(s3)
	sw	t1,24(sp)
	lbu	t1,1731(s3)
	sw	t1,20(sp)
	lbu	t1,1730(s3)
	sw	t1,16(sp)
	lbu	t1,1729(s3)
	sw	t1,12(sp)
	lbu	t1,1728(s3)
	sw	t1,8(sp)
	lbu	t1,1727(s3)
	sw	t1,4(sp)
	lbu	t1,1726(s3)
	sw	t1,0(sp)
	call	sprintf
	add	s1,s6,a0
	j	.L2102
.L2251:
	lw	a3,988(s6)
	li	a4,16384
	addi	a4,a4,729
	add	a0,s1,s3
	add	a4,s2,a4
	lla	a1,.LC282
	call	sprintf
	add	s3,s3,a0
	j	.L2082
.L2257:
	lbu	a5,287(a5)
	lla	a2,.LC248
	bne	a5,zero,.L2108
	lla	a2,.LC247
.L2108:
	lw	a4,-120(s0)
	li	a5,12288
	li	s2,4096
	add	a5,a4,a5
	lw	a4,-652(a5)
	add	a1,s5,s2
	lla	a0,.LANCHOR1+1700
	slli	a5,a4,2
	add	a5,a5,a4
	slli	a5,a5,1
	add	s2,a1,s2
	add	a0,a0,a5
	lbu	a7,291(s2)
	lbu	a6,290(s2)
	lbu	a5,280(s2)
	lbu	a4,279(s2)
	lbu	a3,278(s2)
	sw	a0,28(sp)
	lw	a0,-1704(a1)
	sw	a0,24(sp)
	lw	a1,-1716(a1)
	add	a0,s7,s1
	sw	a1,20(sp)
	lbu	a1,295(s2)
	sw	a1,16(sp)
	lbu	t1,294(s2)
	lla	a1,.LC310
	sw	t1,12(sp)
	lbu	t1,281(s2)
	sw	t1,8(sp)
	lbu	t1,293(s2)
	sw	t1,4(sp)
	lbu	t1,292(s2)
	sw	t1,0(sp)
	call	sprintf
	lhu	a1,184(s2)
	lbu	a7,298(s2)
	lbu	a6,297(s2)
	lbu	a5,299(s2)
	lbu	a4,296(s2)
	lbu	a3,283(s2)
	lbu	a2,282(s2)
	sw	a1,8(sp)
	lhu	a1,182(s2)
	add	s1,s1,a0
	add	a0,s7,s1
	sw	a1,4(sp)
	lhu	a1,180(s2)
	sw	a1,0(sp)
	lla	a1,.LC311
	call	sprintf
	lhu	a7,306(s2)
	lhu	a6,304(s2)
	lhu	a5,302(s2)
	lhu	a4,300(s2)
	lbu	a3,285(s2)
	lbu	a2,284(s2)
	add	s1,s1,a0
	add	a0,s7,s1
	lla	a1,.LC312
	call	sprintf
	lhu	a1,246(s2)
	lhu	a7,238(s2)
	lhu	a6,236(s2)
	lhu	a5,234(s2)
	lhu	a4,232(s2)
	lhu	a3,230(s2)
	lhu	a2,228(s2)
	sw	a1,12(sp)
	lhu	a1,244(s2)
	add	s1,s1,a0
	add	a0,s7,s1
	sw	a1,8(sp)
	lhu	a1,242(s2)
	sw	a1,4(sp)
	lhu	a1,240(s2)
	sw	a1,0(sp)
	lla	a1,.LC313
	call	sprintf
	lhu	a1,268(s2)
	lhu	a7,258(s2)
	lhu	a6,256(s2)
	lhu	a5,254(s2)
	lhu	a4,252(s2)
	lhu	a3,250(s2)
	lhu	a2,248(s2)
	sw	a1,16(sp)
	lhu	a1,266(s2)
	add	s1,s1,a0
	add	a0,s7,s1
	sw	a1,12(sp)
	lhu	a1,264(s2)
	sw	a1,8(sp)
	lhu	a1,262(s2)
	sw	a1,4(sp)
	lhu	a1,260(s2)
	sw	a1,0(sp)
	lla	a1,.LC314
	call	sprintf
	add	s1,s1,a0
	j	.L2107
.L2253:
	lbu	a7,63(s1)
	lbu	a6,64(s1)
	lbu	a5,62(s1)
	lbu	a4,61(s1)
	lbu	a3,60(s1)
	lla	a1,.LC291
	call	sprintf
	lbu	a3,.LC292
	lbu	a4,.LC292+1
	add	s2,s6,a0
	add	a5,s7,s2
	sb	a3,0(a5)
	sb	a4,1(a5)
	lbu	t5,.LC292+2
	lbu	t4,.LC292+3
	lbu	t1,.LC292+4
	lbu	a7,.LC292+5
	lbu	a6,.LC292+6
	lbu	a1,.LC292+7
	lbu	a2,.LC292+8
	lbu	a3,.LC292+9
	lbu	a4,.LC292+10
	sb	t5,2(a5)
	sb	t4,3(a5)
	sb	t1,4(a5)
	sb	a7,5(a5)
	sb	a6,6(a5)
	sb	a1,7(a5)
	sb	a2,8(a5)
	sb	a3,9(a5)
	sb	a4,10(a5)
	lbu	a5,60(s1)
	addi	s2,s2,10
	bne	a5,zero,.L2266
.L2097:
	li	s1,8192
	add	s1,s5,s1
	lbu	a4,78(s1)
	lbu	a3,77(s1)
	lbu	a2,76(s1)
	lla	a1,.LC294
	add	a0,s7,s2
	call	sprintf
	lbu	t1,62(s1)
	add	s6,s2,a0
	li	a1,1
	lbu	a2,79(s1)
	lbu	a3,89(s1)
	lbu	a4,80(s1)
	lbu	a5,90(s1)
	lbu	a6,81(s1)
	lbu	a7,91(s1)
	add	a0,s7,s6
	beq	t1,a1,.L2267
	lla	a1,.LC296
	call	sprintf
	add	s6,s6,a0
	j	.L2099
.L2248:
	lbu	a5,436(s6)
	lla	a4,.LC244
	beq	a5,zero,.L2068
	lla	a4,.LC243
	j	.L2068
.L2263:
	li	a5,22
	sw	a5,1708(s3)
	j	.L2062
.L2265:
	lbu	a7,-849(s2)
	lbu	a6,-850(s2)
	lbu	a5,-851(s2)
	lbu	a4,-852(s2)
	lbu	a3,-853(s2)
	lbu	a2,-854(s2)
	sw	a1,24(sp)
	lbu	a1,-843(s2)
	add	a0,s7,s1
	sw	a1,20(sp)
	lbu	a1,-844(s2)
	sw	a1,16(sp)
	lbu	a1,-845(s2)
	sw	a1,12(sp)
	lbu	t1,-846(s2)
	lla	a1,.LC319
	sw	t1,8(sp)
	lbu	t1,-847(s2)
	sw	t1,4(sp)
	lbu	t1,-848(s2)
	sw	t1,0(sp)
	call	sprintf
	lw	a5,-120(s0)
	lla	a1,.LANCHOR1+1920
	lbu	a7,-833(s2)
	add	t4,a5,s3
	lbu	a4,1677(t4)
	li	a5,2
	lbu	a6,-834(s2)
	sub	a5,a5,a4
	slli	a5,a5,4
	add	a1,a1,a5
	lbu	a4,-836(s2)
	lbu	a5,-835(s2)
	lbu	a3,-837(s2)
	lbu	a2,-838(s2)
	sw	a1,24(sp)
	lbu	a1,-827(s2)
	add	s1,s1,a0
	add	a0,s7,s1
	sw	a1,20(sp)
	lbu	a1,-828(s2)
	sw	a1,16(sp)
	lbu	a1,-829(s2)
	sw	a1,12(sp)
	lbu	a1,-830(s2)
	sw	a1,8(sp)
	lbu	t1,-831(s2)
	lla	a1,.LC320
	sw	t1,4(sp)
	lbu	t1,-832(s2)
	sw	t1,0(sp)
	call	sprintf
	add	s1,s1,a0
	j	.L2111
.L2264:
	lw	a5,-320(s2)
	lw	a4,-352(s2)
	lw	a3,-364(s2)
	lw	a2,-328(s2)
	lw	s9,-336(s2)
	lw	s11,-340(s2)
	lw	s3,-348(s2)
	sw	a5,32(sp)
	lbu	a0,-324(s2)
	slli	a5,a2,2
	lw	a1,.LC4
	sw	a0,28(sp)
	lw	a0,-292(s2)
	add	a5,a5,a2
	slli	a5,a5,2
	lla	a2,.LANCHOR1+1732
	add	a2,a2,a5
	sw	a4,-132(s0)
	sw	a3,-128(s0)
	sw	a2,-124(s0)
	call	__mulsf3
	call	__fixsfsi
	sw	a0,24(sp)
	lw	a0,-296(s2)
	lw	a1,.LC4
	add	s1,s7,s6
	call	__mulsf3
	call	__fixsfsi
	sw	a0,20(sp)
	lw	a0,-300(s2)
	lw	a1,.LC4
	call	__mulsf3
	call	__fixsfsi
	sw	a0,16(sp)
	lw	a0,-304(s2)
	lw	a1,.LC4
	call	__mulsf3
	call	__fixsfsi
	sw	a0,12(sp)
	lw	a0,-308(s2)
	lw	a1,.LC4
	li	s2,24576
	add	s2,s5,s2
	call	__mulsf3
	call	__fixsfsi
	sw	a0,8(sp)
	lw	a0,1820(s2)
	call	__fixsfsi
	sw	a0,4(sp)
	lw	a0,1816(s2)
	call	__fixsfsi
	lw	a4,-132(s0)
	lw	a3,-128(s0)
	lw	a2,-124(s0)
	sw	a0,0(sp)
	mv	a7,s9
	mv	a6,s11
	mv	a5,s3
	mv	a0,s1
	lla	a1,.LC317
	call	sprintf
	add	s6,s6,a0
	j	.L2110
.L2101:
	li	a2,14
	lla	a1,.LC301
	call	memcpy
	addi	s6,s6,13
	j	.L2095
.L2259:
	li	a4,6
	beq	a5,a4,.L2114
	j	.L2113
.L2254:
	lbu	a7,149(a3)
	lbu	a6,152(a3)
	lbu	a5,155(a3)
	lbu	a4,156(a3)
	lbu	a3,153(a3)
	add	a0,s7,s6
	lla	a1,.LC298
	call	sprintf
	add	s6,s6,a0
	j	.L2100
.L2064:
	lbu	a5,-1775(s3)
	beq	a5,zero,.L2062
	li	a5,20
	sw	a5,1708(s3)
	j	.L2062
.L2267:
	lbu	a1,99(s1)
	sw	a1,56(sp)
	lbu	a1,98(s1)
	sw	a1,52(sp)
	lbu	a1,88(s1)
	sw	a1,48(sp)
	lbu	t1,97(s1)
	lla	a1,.LC295
	sw	t1,44(sp)
	lbu	t1,87(s1)
	sw	t1,40(sp)
	lbu	t1,96(s1)
	sw	t1,36(sp)
	lbu	t1,86(s1)
	sw	t1,32(sp)
	lbu	t1,95(s1)
	sw	t1,28(sp)
	lbu	t1,85(s1)
	sw	t1,24(sp)
	lbu	t1,94(s1)
	sw	t1,20(sp)
	lbu	t1,84(s1)
	sw	t1,16(sp)
	lbu	t1,93(s1)
	sw	t1,12(sp)
	lbu	t1,83(s1)
	sw	t1,8(sp)
	lbu	t1,92(s1)
	sw	t1,4(sp)
	lbu	t1,82(s1)
	sw	t1,0(sp)
	call	sprintf
	add	s6,s6,a0
	j	.L2099
.L2266:
	lbu	a4,75(s1)
	lbu	a3,74(s1)
	lbu	a2,73(s1)
	add	a0,s7,s2
	lla	a1,.LC293
	call	sprintf
	add	s2,s2,a0
	j	.L2097
.L2261:
	li	a4,6
	bleu	a3,a4,.L2119
	li	a5,8192
	add	a5,s5,a5
	lw	a4,1016(a5)
	lw	a5,1024(a5)
	bne	a4,zero,.L2120
	bne	a5,zero,.L2121
	lw	a5,1680(s2)
	sw	a5,-88(s0)
	j	.L2127
.L2252:
	lw	a3,0(s8)
	li	a4,6
	bgtu	a3,a4,.L2084
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+996
	li	a4,1059
	lla	a2,.LC5
	lla	a0,.LC284
	call	_printk
	j	.L2084
.L2241:
	mv	a5,a4
	mv	s2,a6
	j	.L2034
.L2240:
	sw	s6,208(sp)
	sw	s7,204(sp)
	sw	s9,196(sp)
	sw	s10,192(sp)
	sw	s11,188(sp)
	call	__stack_chk_fail
.L2119:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+1020
	li	a4,1630
	lla	a2,.LC5
	lla	a0,.LC330
	call	_printk
	li	a5,8192
	add	a5,s5,a5
	lw	a5,1024(a5)
	lw	a3,0(s8)
	j	.L2123
.L2262:
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,1654
	lla	a3,.LANCHOR0+1048
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a3,-88(s0)
	lw	a2,-100(s0)
	lw	a1,-104(s0)
	lla	a0,.LC331
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s8)
	bgtu	a5,s1,.L2127
	lw	a1,8(s2)
	li	a4,1656
	lla	a3,.LANCHOR0+1048
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a3,-88(s0)
	lw	a2,-92(s0)
	lw	a1,-96(s0)
	lla	a0,.LC332
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L2127
.L2054:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,852(s5)
	li	a4,4096
	addi	a4,a4,616
	lla	a3,.LANCHOR0+952
	lla	a2,.LC5
	lla	a0,.LC251
	call	_printk
	lw	a5,0(s8)
	sw	s2,1644(s5)
	j	.L2053
	.size	h264AdapCallback_encodeDone, .-h264AdapCallback_encodeDone
	.align	1
	.globl	H264AdaptiveQpLimitLow
	.type	H264AdaptiveQpLimitLow, @function
H264AdaptiveQpLimitLow:
	addi	sp,sp,-16
	sw	s2,0(sp)
	li	s2,24576
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	add	s2,a0,s2
	mv	s1,a0
	lw	a1,.LC287
	lw	a0,1708(s2)
	call	__mulsf3
	lw	a1,.LC287
	call	__mulsf3
	call	__fixsfsi
	li	a5,4096
	add	a5,s1,a5
	lw	a7,-1592(a5)
	lw	a5,1184(s2)
	li	a3,1374388224
	addi	a3,a3,1311
	mul	a5,a7,a5
	lw	a6,1452(s1)
	lw	a1,1456(s1)
	mulh	a4,a5,a3
	srai	a5,a5,31
	srai	a4,a4,5
	sub	a5,a4,a5
	ble	a5,a0,.L2269
	lw	a4,1172(s2)
	mul	a4,a7,a4
	mulh	a2,a4,a3
	srai	a4,a4,31
	srai	a2,a2,5
	sub	a4,a2,a4
	ble	a4,a0,.L2270
	lw	a5,1204(s2)
.L2271:
	add	a6,a6,a5
	li	a4,10
	bge	a6,a4,.L2274
	mv	a6,a4
.L2274:
	li	a4,50
	ble	a6,a4,.L2275
	mv	a6,a4
.L2275:
	add	a1,a1,a5
	li	a5,10
	bge	a1,a5,.L2276
	mv	a1,a5
.L2276:
	li	a5,50
	ble	a1,a5,.L2269
	mv	a1,a5
.L2269:
	sw	a6,1404(s1)
	sw	a1,1412(s1)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L2270:
	lw	a5,1176(s2)
	mul	a5,a7,a5
	mulh	a4,a5,a3
	srai	a5,a5,31
	srai	a4,a4,5
	sub	a5,a4,a5
	bgt	a5,a0,.L2279
	lw	a5,1180(s2)
	mul	a5,a7,a5
	mulh	a3,a5,a3
	srai	a5,a5,31
	srai	a3,a3,5
	sub	a3,a3,a5
	ble	a3,a0,.L2273
	lw	a5,1212(s2)
	j	.L2271
.L2279:
	lw	a5,1208(s2)
	j	.L2271
.L2273:
	lw	a5,1216(s2)
	j	.L2271
	.size	H264AdaptiveQpLimitLow, .-H264AdaptiveQpLimitLow
	.align	1
	.globl	H264AdaptiveQpLimitUp
	.type	H264AdaptiveQpLimitUp, @function
H264AdaptiveQpLimitUp:
	addi	sp,sp,-16
	sw	s2,0(sp)
	li	s2,24576
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	add	s2,a0,s2
	mv	s1,a0
	lw	a1,.LC287
	lw	a0,1708(s2)
	call	__mulsf3
	lw	a1,.LC287
	call	__mulsf3
	call	__fixsfsi
	li	a5,4096
	add	a5,s1,a5
	lw	a7,-1592(a5)
	lw	a5,1188(s2)
	li	a3,1374388224
	addi	a3,a3,1311
	mul	a5,a7,a5
	lw	a6,1460(s1)
	lw	a1,1464(s1)
	mulh	a4,a5,a3
	srai	a5,a5,31
	srai	a4,a4,5
	sub	a5,a4,a5
	bge	a5,a0,.L2281
	lw	a4,1200(s2)
	mul	a4,a7,a4
	mulh	a2,a4,a3
	srai	a4,a4,31
	srai	a2,a2,5
	sub	a4,a2,a4
	bge	a4,a0,.L2282
	lw	a5,1232(s2)
.L2283:
	add	a6,a6,a5
	li	a4,10
	bge	a6,a4,.L2286
	mv	a6,a4
.L2286:
	li	a4,50
	ble	a6,a4,.L2287
	mv	a6,a4
.L2287:
	add	a1,a1,a5
	li	a5,10
	bge	a1,a5,.L2288
	mv	a1,a5
.L2288:
	li	a5,50
	ble	a1,a5,.L2281
	mv	a1,a5
.L2281:
	sw	a6,1400(s1)
	sw	a1,1408(s1)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L2282:
	lw	a5,1196(s2)
	mul	a5,a7,a5
	mulh	a4,a5,a3
	srai	a5,a5,31
	srai	a4,a4,5
	sub	a5,a4,a5
	blt	a5,a0,.L2291
	lw	a5,1192(s2)
	mul	a5,a7,a5
	mulh	a3,a5,a3
	srai	a5,a5,31
	srai	a3,a3,5
	sub	a3,a3,a5
	bge	a3,a0,.L2285
	lw	a5,1224(s2)
	j	.L2283
.L2291:
	lw	a5,1228(s2)
	j	.L2283
.L2285:
	lw	a5,1220(s2)
	j	.L2283
	.size	H264AdaptiveQpLimitUp, .-H264AdaptiveQpLimitUp
	.align	1
	.globl	H264AdaptiveQpFunc
	.type	H264AdaptiveQpFunc, @function
H264AdaptiveQpFunc:
	addi	sp,sp,-80
	sw	s2,64(sp)
	li	s2,24576
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	ra,76(sp)
	addi	s0,sp,80
	add	s2,a0,s2
	lw	a5,1160(s2)
	li	a4,1
	mv	s1,a0
	beq	a5,a4,.L2327
	li	a4,2
	beq	a5,a4,.L2328
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	addi	sp,sp,80
	jr	ra
.L2328:
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	lw	a1,.LC287
	lw	a0,1708(s2)
	call	__mulsf3
	lw	a1,.LC287
	call	__mulsf3
	lw	a1,.LC4
	call	__mulsf3
	li	a5,4096
	add	a5,s1,a5
	mv	s3,a0
	lw	a0,-1592(a5)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	lw	s10,1172(s2)
	mv	s7,a0
	mv	a0,s10
	call	__floatsisf
	mv	a1,s7
	lw	s5,1452(s1)
	lw	s8,1456(s1)
	lw	s4,1460(s1)
	lw	s6,1464(s1)
	mv	s9,a0
	call	__ltsf2
	bge	a0,zero,.L2323
	sw	s11,28(sp)
	lw	a5,1204(s2)
	lw	s3,1232(s2)
	mv	a0,a5
	sw	a5,-68(s0)
	call	__floatsisf
	mv	s11,a0
	mv	a0,s3
	call	__floatsisf
	mv	a1,s11
	call	__subsf3
	lw	a4,1200(s2)
	mv	s2,a0
	sub	a0,a4,s10
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	mv	s2,a0
	mv	a1,s9
	mv	a0,s7
	call	__subsf3
	mv	a1,a0
	mv	a0,s2
	call	__mulsf3
	mv	a1,s11
	call	__addsf3
	call	__fixsfsi
	lw	a5,-68(s0)
	bge	a0,a5,.L2297
	mv	a0,a5
.L2297:
	mv	a5,s3
	ble	s3,a0,.L2298
	mv	a5,a0
.L2298:
	lw	a4,48(s1)
	li	a3,1
	lw	a4,108(a4)
	bleu	a4,a3,.L2329
	li	a3,2
	beq	a4,a3,.L2330
	li	a3,-3
	mv	a4,a5
	blt	a5,a3,.L2331
.L2310:
	li	a3,15
	bgt	a4,a3,.L2332
.L2311:
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
.L2326:
	li	a3,10
	ble	a5,a3,.L2304
	mv	a5,a3
.L2304:
	add	s5,a4,s5
	li	a3,10
	bge	s5,a3,.L2314
	mv	s5,a3
.L2314:
	li	a3,50
	ble	s5,a3,.L2315
	mv	s5,a3
.L2315:
	sw	s5,1404(s1)
	add	a4,a4,s8
	li	a3,10
	bge	a4,a3,.L2316
	mv	a4,a3
.L2316:
	li	a3,50
	ble	a4,a3,.L2317
	mv	a4,a3
.L2317:
	sw	a4,1412(s1)
	add	s4,a5,s4
	li	a4,10
	bge	s4,a4,.L2318
	mv	s4,a4
.L2318:
	li	a4,50
	ble	s4,a4,.L2319
	mv	s4,a4
.L2319:
	sw	s4,1400(s1)
	add	a5,a5,s6
	li	a4,10
	bge	a5,a4,.L2320
	mv	a5,a4
.L2320:
	li	a4,50
	ble	a5,a4,.L2321
	mv	a5,a4
.L2321:
	sw	a5,1408(s1)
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
.L2327:
	call	H264AdaptiveQpLimitLow
	mv	a0,s1
	call	H264AdaptiveQpLimitUp
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	addi	sp,sp,80
	jr	ra
.L2323:
	sw	s5,1404(s1)
	sw	s8,1412(s1)
	sw	s4,1400(s1)
	sw	s6,1408(s1)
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
.L2329:
	li	a3,-10
	mv	a4,a5
	blt	a5,a3,.L2333
.L2300:
	li	a3,15
	bgt	a4,a3,.L2334
.L2301:
	li	a3,-3
	bge	a5,a3,.L2326
	mv	a5,a3
	j	.L2326
.L2334:
	mv	a4,a3
	j	.L2301
.L2333:
	mv	a4,a3
	j	.L2300
.L2332:
	mv	a4,a3
	j	.L2311
.L2331:
	mv	a4,a3
	j	.L2310
.L2330:
	li	a3,-5
	mv	a4,a5
	bge	a5,a3,.L2306
	mv	a4,a3
.L2306:
	li	a3,15
	ble	a4,a3,.L2307
	mv	a4,a3
.L2307:
	bge	a5,zero,.L2326
	li	a5,-1
	j	.L2326
	.size	H264AdaptiveQpFunc, .-H264AdaptiveQpFunc
	.section	.rodata.str1.4
	.align	2
.LC335:
	.string	"here"
	.align	2
.LC336:
	.string	"high_h264_param"
	.align	2
.LC337:
	.string	"%s: %s <%s:%u>: \033[40;31mtemporary not support rc mode(%d), modify vbr\033[0m\n"
	.align	2
.LC338:
	.string	"%s: %s <%s:%u>: \033[40;31mencoder status is error: %d\033[0m\n"
	.align	2
.LC339:
	.string	"%s: %s <%s:%u>: the set bit_rate is 0, use the encoder default bitRate:%d\n\n"
	.align	2
.LC340:
	.string	"%s: %s <%s:%u>: the set IqpMax is 0, please check, use default 51\n\n"
	.align	2
.LC346:
	.string	"%s: %s <%s:%u>: Ultimate memory compression configuration, idr period exceed 60, will change to 60\n"
	.align	2
.LC347:
	.string	"%s: %s <%s:%u>: Ultimate memory compression configuration, idr period exceed 30, will change to 30\n"
	.align	2
.LC348:
	.string	"%s: %s <%s:%u>: Ultimate memory compression configuration, i_qp_min exceed 30, will change to 30\n"
	.align	2
.LC349:
	.string	"%s: %s <%s:%u>: Ultimate memory compression configuration, p_qp_min exceed 30, will change to 30\n"
	.align	2
.LC350:
	.string	"uDropFrameNum: %d, curStreamLen: %d, nIdrAccuBits: %d, mb_level_idx: %d, en_tight_mb_qp: %d, is_tight_mb_qp_case: %d, uSuperFlimitBits[%d, %d], is_ipc_case:%d, firstFrame: %d"
	.align	2
.LC351:
	.string	"curStreamLen:%d, naluBits: %d"
	.align	2
.LC352:
	.string	"frameIdx: %d, SliceQp:%d, TargetBits:%d (%d Byte)"
	.align	2
.LC360:
	.string	"Fact0 = %d, useDeltaQpMode = %d, bitrateFact = %d, deltalow = %d, deltaup = %d, sliceqp = %d, "
	.align	2
.LC361:
	.string	"curr_frm_idx: %d, MbDeltaQp[%d-%d-%d-%d-%d-%d-%d-%d],%d,[%d-%d-%d-%d-%d-%d-%d-%d]"
	.align	2
.LC362:
	.string	"finish"
	.text
	.align	1
	.globl	H264EncEncodeVer2
	.type	H264EncEncodeVer2, @function
H264EncEncodeVer2:
	addi	sp,sp,-192
	sw	s4,168(sp)
	li	s4,4096
	addi	s4,s4,-336
	sw	s0,184(sp)
	sw	s2,176(sp)
	sw	s3,172(sp)
	sw	s11,140(sp)
	sw	ra,188(sp)
	sw	s1,180(sp)
	sw	s9,148(sp)
	addi	s0,sp,192
	add	s4,a0,s4
	mv	s11,a0
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	mv	a0,s4
	li	a2,384
	mv	s2,a1
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	call	memcpy
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L2557
.L2336:
	li	a5,24576
	add	a5,s11,a5
	lw	a0,1920(a5)
	beq	a0,zero,.L2337
	li	a3,8192
	addi	a3,a3,1808
	li	a4,0
	mv	a1,a3
	mv	a2,a4
	lla	a5,.LC336
	call	create_and_set_time
.L2337:
	li	s1,4096
	add	s1,s11,s1
	lw	a0,-948(s1)
	call	BitStreamWriteOffset
	lw	a0,-948(s1)
	call	BitStreamFreeBufferSize
	lw	a3,20(s11)
	lw	a5,1732(s11)
	sw	zero,844(s11)
	li	a4,7
	sw	a3,-112(s0)
	beq	a5,a4,.L2558
.L2338:
	li	a5,12288
	add	a5,s11,a5
	lw	s9,-1968(a5)
	bne	s9,zero,.L2559
	sw	s5,164(sp)
	sw	s6,160(sp)
	sw	s7,156(sp)
	sw	s8,152(sp)
	lw	a4,820(s11)
	li	a5,4096
	add	a5,s11,a5
	li	a2,18
	lw	a3,-1600(a5)
	lw	a5,852(s11)
	beq	a4,a2,.L2346
	andi	a4,a4,0xff
.L2347:
	sb	a4,816(s11)
	ble	a5,zero,.L2349
	lbu	a4,1736(s11)
	bne	a4,zero,.L2560
.L2350:
	mv	a0,s11
	call	h264CheckDynamicSettingParam
	lw	a5,852(s11)
.L2353:
	bne	a5,zero,.L2352
	li	a5,4096
	add	a5,s11,a5
	lw	a4,-1592(a5)
	ble	a4,zero,.L2561
.L2356:
	lw	a5,1400(s11)
	bne	a5,zero,.L2360
	lw	a4,0(s3)
	li	a5,51
	sw	a5,1400(s11)
	li	a5,5
	bleu	a4,a5,.L2562
.L2360:
	li	a5,12288
	add	a5,s11,a5
	sw	zero,1640(s11)
	sw	zero,-1572(a5)
	lw	a5,852(s11)
	bne	a5,zero,.L2352
	lw	a2,8(s2)
	lw	a3,12(s2)
	sw	a2,888(s11)
	sw	a3,892(s11)
	sw	a2,1664(s11)
	sw	a3,1668(s11)
	lw	a2,8(s2)
	lw	a3,12(s2)
	sw	a2,1672(s11)
	sw	a3,1676(s11)
	sw	a2,1680(s11)
	sw	a3,1684(s11)
.L2352:
	lw	s1,1732(s11)
	li	s2,4
	beq	s1,s2,.L2365
	li	a4,4096
	add	a4,s11,a4
	lw	a4,-1600(a4)
	slli	a4,a4,1
	bge	a4,a5,.L2365
	li	s5,24576
	add	s5,s11,s5
	lw	a4,1160(s5)
	andi	a5,s1,-5
	addi	s6,a5,-1
	bne	a4,zero,.L2563
	li	a5,1
	bleu	s6,a5,.L2564
.L2365:
	li	a5,24576
	add	a5,s11,a5
	lbu	a4,1664(a5)
	li	a5,1
	lw	s2,0(s3)
	beq	a4,a5,.L2372
.L2547:
	lw	s5,852(s11)
.L2373:
	li	a4,4096
	add	a4,s11,a4
	lw	a3,-1656(a4)
	li	a5,20480
	add	a5,s11,a5
	lw	a6,20(s11)
	sw	a3,772(a5)
	lw	a2,-1660(a4)
	li	a3,2
	sw	a2,768(a5)
	lw	a2,-1684(a4)
	sw	a2,760(a5)
	lw	a4,-1628(a4)
	sw	s5,784(a5)
	sw	a4,776(a5)
	lw	a4,848(s11)
	sw	a4,792(a5)
	beq	a4,zero,.L2414
	lbu	a3,780(a5)
.L2414:
	li	a4,20480
	add	a4,s11,a4
	sb	a3,781(a4)
	lbu	a3,816(s11)
	li	a5,4096
	add	a2,s11,a5
	sb	a3,780(a4)
	lw	a0,-1600(a2)
	li	a1,12288
	add	a1,s11,a1
	slli	a3,a0,2
	add	a3,a3,a0
	slli	a3,a3,1
	rem	a3,s5,a3
	sw	a0,796(a4)
	lw	a0,-1592(a2)
	add	a5,a4,a5
	sw	a0,800(a4)
	lw	a0,-1588(a2)
	sw	a0,804(a4)
	lw	a1,-1640(a1)
	sw	a1,808(a4)
	lw	a4,72(a2)
	sh	zero,-236(a5)
	sb	a4,-200(a5)
	lw	a4,1416(s11)
	sw	a4,-596(a5)
	lw	a4,1424(s11)
	sw	a4,-592(a5)
	bne	a3,zero,.L2415
	lw	a3,1400(s11)
	sw	a3,-588(a5)
	lw	a4,1404(s11)
	sw	a4,-584(a5)
	lw	a4,1408(s11)
	sw	a4,-580(a5)
	lw	a2,1412(s11)
	sw	a3,-572(a5)
	sw	a4,-568(a5)
	sw	a2,-576(a5)
.L2415:
	lw	a3,1620(s11)
	li	a5,20480
	add	a5,s11,a5
	li	a4,4096
	add	s1,a5,a4
	sw	a3,-232(s1)
	lw	a1,1624(s11)
	add	a2,a6,a4
	li	a3,12288
	sw	a1,-228(s1)
	lw	a1,1616(s11)
	add	a3,s11,a3
	lw	a7,.LC74
	sw	a1,-224(s1)
	lw	a1,1636(s11)
	li	a6,1
	add	a4,s11,a4
	sw	a1,-220(s1)
	lw	a2,572(a2)
	li	a0,24576
	li	a1,4096
	sw	a2,-240(s1)
	lw	a2,120(s11)
	addi	a0,a0,-552
	addi	a1,a1,1544
	sw	a2,812(a5)
	lw	a2,-1420(a3)
	sw	zero,820(a5)
	sw	a7,824(a5)
	sw	a2,816(a5)
	sh	a6,-600(s1)
	lw	a2,-1096(a4)
	add	a0,s11,a0
	add	a1,s11,a1
	sw	a2,-632(s1)
	lw	a3,-1616(a3)
	li	a2,48
	sw	a3,972(a5)
	lw	a3,1392(s11)
	sw	a3,976(a5)
	lw	a5,-1596(a4)
	sw	a5,-724(s1)
	lw	a5,1448(s11)
	sw	a5,-556(s1)
	lw	a5,1648(a4)
	sw	a5,-628(s1)
	call	memcpy
	bne	s5,zero,.L2416
	lw	a5,1404(s11)
	sw	a5,-564(s1)
	lw	a5,1412(s11)
	sw	zero,1832(s1)
	sw	zero,1828(s1)
	sw	a5,-560(s1)
	sw	zero,1836(s1)
	sw	zero,1840(s1)
	sw	zero,1864(s1)
.L2416:
	lw	a0,1592(s11)
	li	s1,20480
	add	s1,s11,s1
	call	__floatunsidf
	lla	a5,.LC18
	lw	a2,0(a5)
	lw	a3,4(a5)
	li	s5,4096
	add	s5,s1,s5
	call	__muldf3
	call	__fixunsdfsi
	sw	a0,-216(s5)
	lw	a5,1596(s11)
	li	a1,12288
	li	a0,24576
	addi	a1,a1,-1600
	addi	a0,a0,-620
	sw	a5,-212(s5)
	add	a1,s11,a1
	add	a0,s11,a0
	li	a2,20
	call	memcpy
	li	a5,2
	bleu	s2,a5,.L2565
.L2417:
	lw	a5,1548(s11)
	li	s6,20480
	li	s7,4096
	add	s6,s11,s6
	add	s8,s6,s7
	li	s1,12288
	sw	a5,-636(s8)
	add	s1,s11,s1
	sw	zero,-1680(s1)
	sw	zero,-1676(s1)
	sw	zero,-1672(s1)
	sw	zero,-1668(s1)
	sw	zero,-1664(s1)
	sw	zero,-1660(s1)
	lbu	a5,1436(s11)
	lbu	t6,1437(s11)
	lbu	t5,1438(s11)
	lbu	t4,1439(s11)
	lbu	t3,1440(s11)
	lbu	a7,1441(s11)
	lbu	a6,1442(s11)
	lbu	a0,1443(s11)
	lbu	a1,1444(s11)
	lbu	a2,1445(s11)
	lbu	a3,1446(s11)
	lbu	a4,1447(s11)
	li	s5,20480
	addi	s5,s5,760
	add	s5,s11,s5
	sb	a5,228(s5)
	sb	t6,229(s5)
	sb	t5,230(s5)
	sb	t4,231(s5)
	sb	t3,232(s5)
	sb	a7,233(s5)
	sb	a6,234(s5)
	sb	a0,235(s5)
	sb	a1,236(s5)
	sb	a2,237(s5)
	sb	a3,238(s5)
	sb	a4,239(s5)
	li	a2,268
	addi	a1,s11,1732
	addi	a0,s5,252
	call	memcpy
	lw	a4,-1536(s1)
	add	a5,s11,s7
	addi	a0,s7,-1064
	sw	a4,-320(s8)
	lw	a4,364(a5)
	add	a0,s5,a0
	li	a2,20
	sw	a4,-324(s8)
	lw	a5,372(a5)
	sw	a5,-280(s8)
	lw	a1,48(s11)
	addi	a1,a1,108
	call	memcpy
	li	a5,2
	bleu	s2,a5,.L2566
.L2418:
	li	a0,20480
	addi	a0,a0,760
	add	a0,s11,a0
	call	vencRateCtrl
	li	a5,24576
	add	a5,s11,a5
	lw	a3,1888(a5)
	li	a4,12288
	add	a4,s11,a4
	sw	a3,1432(s11)
	lw	a2,1884(a5)
	li	a3,2
	sw	a2,1552(s11)
	lw	a2,1892(a5)
	sw	a2,896(s11)
	lw	a2,-1580(a4)
	lw	a1,-1616(a4)
	beq	a2,a3,.L2419
	lbu	a5,820(a5)
	sw	a5,-1564(a4)
	beq	a1,zero,.L2421
	bne	a5,zero,.L2492
.L2421:
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L2567
.L2423:
	lw	s2,48(s11)
	li	a5,4096
	lw	s1,20(s11)
	add	a4,s11,a5
	sw	s4,0(s2)
	lw	a3,-1576(a4)
	add	a6,s1,a5
	li	a7,12288
	sw	a3,20(s2)
	lw	a2,1572(s11)
	add	a7,s11,a7
	li	a3,1431654400
	sw	a2,24(s2)
	lw	a2,1732(s11)
	addi	a3,a3,1366
	li	a1,24576
	sw	a2,212(s2)
	lw	a2,848(s11)
	add	a1,s11,a1
	li	t3,18
	sw	a2,60(s2)
	lw	a5,-1600(a4)
	sw	a5,64(s2)
	lw	a0,-1548(a7)
	sw	a0,68(s2)
	lw	a5,852(s11)
	mulh	a3,a5,a3
	srai	a2,a5,31
	sub	a3,a3,a2
	slli	a2,a3,1
	add	a3,a2,a3
	sub	a5,a5,a3
	slli	a5,a5,2
	add	a5,s2,a5
	sw	a0,72(a5)
	lw	a5,1236(a1)
	sw	a5,84(s2)
	lw	a5,-1544(a7)
	sw	a5,1800(a6)
	lw	a5,-1668(a4)
	sw	a5,28(s2)
	lw	a5,-1664(a4)
	sw	a5,32(s2)
	lw	a5,-1660(a4)
	sw	a5,36(s2)
	lw	a5,-1656(a4)
	sw	a5,40(s2)
	lw	a5,-1652(a4)
	sw	a5,44(s2)
	lw	a5,-1648(a4)
	sw	a5,48(s2)
	lw	a3,-1644(a4)
	lw	a5,60(s2)
	sw	a3,52(s2)
	lw	a4,-1640(a4)
	sw	a4,56(s2)
	beq	a5,zero,.L2424
	lw	t3,136(s2)
.L2424:
	sw	t3,132(s2)
	lw	a5,820(s11)
	li	a4,4096
	add	a3,s11,a4
	sw	a5,136(s2)
	lw	a5,1432(s11)
	li	a2,20480
	add	a2,s1,a2
	sw	a5,140(s2)
	lw	a5,788(s11)
	add	a4,s1,a4
	li	a1,6
	sw	a5,144(s2)
	lw	a5,896(s11)
	li	s5,24576
	sw	a5,192(s2)
	lw	a5,812(s11)
	sw	a5,156(s2)
	lw	a5,808(s11)
	sw	a5,160(s2)
	lbu	a5,806(s11)
	seqz	a5,a5
	sw	a5,164(s2)
	lbu	a5,792(s11)
	sw	a5,168(s2)
	lw	a5,1552(s11)
	sw	a5,172(s2)
	lw	a5,64(s11)
	sw	a5,176(s2)
	lw	a5,68(s11)
	sw	a5,180(s2)
	lw	a5,-1040(a3)
	sw	a5,184(s2)
	lw	a5,-1036(a3)
	sw	a5,188(s2)
	lw	a5,76(s11)
	sw	a5,224(s2)
	lbu	a5,72(s11)
	sw	s4,0(s2)
	sw	a5,220(s2)
	lw	a5,896(s11)
	sb	a5,228(s2)
	lw	a3,-1920(a2)
	lw	a5,548(a4)
	sb	a3,1798(a4)
	beq	a5,a1,.L2425
	addi	s5,s5,1520
	add	s5,s11,s5
.L2426:
	li	a5,12288
	add	a5,s11,a5
	lbu	a4,-1264(a5)
	lw	s4,20(s11)
	beq	a4,zero,.L2427
	lbu	a5,-1263(a5)
	beq	a5,zero,.L2428
	li	a0,4096
	li	a1,12288
	addi	a0,a0,1852
	addi	a1,a1,-1264
	li	s6,4096
	add	s6,s4,s6
	add	a0,s4,a0
	add	a1,s11,a1
	li	a2,116
	lw	s8,1932(s6)
	lw	s7,1936(s6)
	call	memcpy
	lbu	a4,816(s11)
	li	a5,2
	beq	a4,a5,.L2568
	li	a4,11
	mv	a5,s8
	bleu	s8,a4,.L2433
	mv	a5,a4
.L2433:
	sw	a5,1932(s6)
	li	a4,4096
	li	a3,11
	mv	a5,s7
	add	a4,s4,a4
	bleu	s7,a3,.L2434
	mv	a5,a3
.L2434:
	sw	a5,1936(a4)
	j	.L2432
.L2560:
	li	a4,40
	bgt	a3,a4,.L2569
	blt	a5,a3,.L2352
.L2556:
	mv	a0,s11
	call	h264CheckDynamicSettingParam
	lw	a5,852(s11)
	j	.L2353
.L2427:
	li	a5,4096
	add	a0,s4,a5
	sb	zero,1852(a0)
	sh	zero,1854(a0)
	sb	zero,1944(a0)
	sb	zero,1949(a0)
	sb	zero,1950(a0)
.L2432:
	li	a5,4096
	add	a5,s11,a5
	lw	a2,-1680(a5)
	lw	a1,-1684(a5)
	li	a3,12288
	addi	a3,a3,-1320
	li	a4,4
	add	a3,s11,a3
	mv	a0,s1
	call	CommonInitMotionSearch
	lw	a5,136(s2)
	li	a4,2
	andi	a5,a5,-17
	beq	a5,a4,.L2570
	lw	a5,1412(s11)
	li	a3,50
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	bgt	a5,a3,.L2571
	sb	a5,152(s2)
	lw	a4,1408(s11)
	blt	a4,a5,.L2572
.L2443:
	li	a5,50
	bgt	a4,a5,.L2573
.L2444:
	li	a5,24576
	add	a5,s11,a5
	sb	a4,153(s2)
	lbu	a4,757(a5)
	li	a5,4096
	mv	a0,a5
	li	a1,24576
	add	a5,s1,a5
	addi	a0,a0,1688
	addi	a1,a1,774
.L2550:
	sb	a4,1677(a5)
	add	a0,s1,a0
	add	a1,s11,a1
	li	a2,16
	call	memcpy
	lw	a5,1732(s11)
	beq	a5,zero,.L2445
	li	a5,4096
	add	a5,s1,a5
	lw	a4,548(a5)
	li	a5,6
	beq	a4,a5,.L2445
.L2446:
	li	a4,24576
	add	a4,s11,a4
	lw	a3,492(a4)
	li	a5,4096
	add	a5,s1,a5
	sw	a3,-184(a5)
	lw	a4,456(a4)
	li	a0,4096
	li	a1,24576
	addi	a3,a4,-1
	addi	a0,a0,-264
	addi	a1,a1,460
	sw	a4,-172(a5)
	sw	a3,-188(a5)
	add	a0,s1,a0
	add	a1,s11,a1
	li	a2,32
	call	memcpy
	lw	a5,212(s2)
	li	a4,5
	beq	a5,a4,.L2447
	li	a4,2
	beq	a5,a4,.L2447
	lw	a5,136(s2)
	sw	zero,196(s2)
	sw	zero,200(s2)
	andi	a5,a5,-17
	lbu	a3,153(s2)
	beq	a5,a4,.L2574
	sw	a3,208(s2)
.L2454:
	lw	s7,20(s11)
	lla	a5,.LANCHOR0
	li	s4,16384
	add	a0,s7,s4
	lw	a7,1220(a5)
	lw	a6,1224(a5)
	lw	a3,1228(a5)
	lw	a4,1232(a5)
	li	a1,1
	lbu	a5,.LANCHOR0+1236
	li	a2,500
	lw	s2,48(s11)
	sb	a1,384(a0)
	sw	a2,388(a0)
	li	a1,300
	li	a2,34
	sw	a1,392(a0)
	sh	a2,396(a0)
	sw	zero,380(a0)
	li	a2,17
	addi	a0,a0,398
	addi	a1,s0,-88
	sb	a5,-72(s0)
	sw	a7,-88(s0)
	sw	a6,-84(s0)
	sw	a3,-80(s0)
	sw	a4,-76(s0)
	call	memcpy
	addi	a5,s4,-480
	add	a5,s11,a5
	beq	a5,zero,.L2457
	add	s4,s11,s4
	lw	a4,-156(s4)
	li	a5,3
	bleu	a4,a5,.L2458
	mv	a4,a5
.L2458:
	li	a5,16384
	sw	a4,-156(s4)
	add	a5,s11,a5
	lbu	a3,-152(a5)
	lw	a4,-148(a5)
	li	a2,-1100
	snez	a3,a3
	sb	a3,-152(a5)
	bge	a4,a2,.L2459
	mv	a4,a2
.L2459:
	li	a3,1100
	ble	a4,a3,.L2460
	mv	a4,a3
.L2460:
	li	a3,16384
	sw	a4,-148(a5)
	add	a4,s11,a3
	lw	a5,-144(a4)
	li	a3,-1100
	bge	a5,a3,.L2461
	mv	a5,a3
.L2461:
	li	a3,1100
	ble	a5,a3,.L2462
	mv	a5,a3
.L2462:
	li	a3,16384
	sw	a5,-144(a4)
	add	a3,s11,a3
	lbu	a4,-140(a3)
	li	a2,10
	mv	a5,a4
	bgeu	a4,a2,.L2463
	mv	a5,a2
.L2463:
	andi	a2,a5,0xff
	li	a4,45
	bleu	a2,a4,.L2464
	mv	a5,a4
.L2464:
	li	a4,16384
	sb	a5,-140(a3)
	add	a5,s11,a4
	lbu	a4,-139(a5)
	li	a2,3
	mv	a3,a4
	bleu	a4,a2,.L2465
	mv	a3,a2
.L2465:
	li	a0,16384
	addi	a0,a0,-156
	sb	a3,-139(a5)
	add	a0,s11,a0
	call	h264ClipMbDeltaQpParam
	li	s4,16384
	add	a4,s7,s4
	sw	zero,380(a4)
	add	a5,s11,s4
	lbu	a3,-152(a5)
	sb	a3,384(a4)
	lbu	s4,-139(a5)
	sb	s4,397(a4)
	lw	a3,-148(a5)
	sw	a3,388(a4)
	lw	a3,-144(a5)
	sw	a3,392(a4)
	lbu	a3,-140(a5)
	lbu	a2,152(s2)
	mv	a5,a3
	bgeu	a3,a2,.L2466
	mv	a5,a2
.L2466:
	lbu	a3,153(s2)
	andi	a2,a5,0xff
	bleu	a2,a3,.L2467
	mv	a5,a3
.L2467:
	li	a3,16384
	sb	a5,396(a4)
	add	a5,s11,a3
	lbu	a4,-139(a5)
	li	a5,1
	beq	a4,a5,.L2575
.L2468:
	li	a5,1
	bleu	s4,a5,.L2457
	sw	s10,144(sp)
	lw	s6,20(s11)
	li	a4,16384
	mv	a5,a4
	add	a4,s6,a4
	lbu	a3,397(a4)
	addi	a5,a5,380
	add	a5,s6,a5
	li	a4,2
	sw	a5,-124(s0)
	beq	a3,a4,.L2576
	lw	s9,1432(s11)
	li	a5,15
	blt	s9,a5,.L2577
	li	a5,50
	bgt	s9,a5,.L2578
.L2475:
	addi	a0,s9,-15
	call	__floatsidf
	lla	a5,.LC356
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	s2,a1
	mv	s5,a0
	call	__muldf3
	call	__truncdfsf2
	lla	a5,.LC357
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	a1,s2
	mv	s4,a0
	mv	a0,s5
	call	__muldf3
	lla	a5,.LC358
	lw	a2,0(a5)
	lw	a3,4(a5)
	lla	s2,.LC24
	call	__adddf3
	call	__truncdfsf2
	lw	a5,.LC334
	sw	a0,-100(s0)
	sw	a5,-132(s0)
	sw	a5,-128(s0)
.L2473:
	mv	a1,zero
	mv	a0,s4
	call	__gesf2
	mv	a5,s4
	bge	a0,zero,.L2476
	li	a5,-2147483648
	xor	a5,s4,a5
.L2476:
	lw	a1,.LC359
	mv	a0,a5
	call	__mulsf3
	lw	s5,-100(s0)
	mv	a5,a0
	mv	a1,zero
	mv	a0,s5
	sw	a5,-104(s0)
	call	__gesf2
	mv	a5,s5
	bge	a0,zero,.L2477
	li	a5,-2147483648
	xor	a5,s5,a5
.L2477:
	lw	a1,.LC359
	mv	a0,a5
	call	__mulsf3
	mv	a5,a0
	mv	a0,s4
	sw	a5,-108(s0)
	call	__extendsfdf2
	lw	a2,0(s2)
	lw	a3,4(s2)
	call	__subdf3
	call	__fixdfsi
	sw	zero,-120(s0)
	bge	a0,zero,.L2478
	li	a5,-31
	blt	a0,a5,.L2579
.L2479:
	neg	a0,a0
	andi	a5,a0,0xff
	sw	a5,-120(s0)
.L2478:
	lw	a0,-100(s0)
	call	__extendsfdf2
	lw	a2,0(s2)
	lw	a3,4(s2)
	call	__adddf3
	call	__fixdfsi
	not	a5,a0
	srai	a5,a5,31
	and	a5,a0,a5
	mv	a4,a5
	sw	a5,-116(s0)
	li	a5,31
	ble	a4,a5,.L2481
	sw	a5,-116(s0)
.L2481:
	li	s2,16384
	addi	s2,s2,413
	li	s8,16384
	add	s2,s6,s2
	addi	s8,s8,398
	li	s5,1
.L2486:
	mv	a0,s5
	call	__floatsisf
	mv	a1,a0
	mv	s10,a0
	lw	a0,-104(s0)
	call	__mulsf3
	mv	a1,s4
	call	__addsf3
	call	__fixsfsi
	li	a2,0
	bge	a0,zero,.L2482
	li	a5,-31
	bge	a0,a5,.L2483
	mv	a0,a5
.L2483:
	neg	a5,a0
	andi	a2,a5,0xff
.L2482:
	lw	a0,-108(s0)
	add	a5,s5,s8
	add	a5,s6,a5
	sb	a2,0(a5)
	mv	a1,s10
	call	__mulsf3
	mv	a1,a0
	lw	a0,-100(s0)
	call	__subsf3
	call	__fixsfsi
	not	a5,a0
	srai	a5,a5,31
	and	a0,a0,a5
	li	a5,31
	ble	a0,a5,.L2485
	mv	a0,a5
.L2485:
	sb	a0,0(s2)
	addi	s5,s5,1
	li	a5,8
	addi	s2,s2,-1
	bne	s5,a5,.L2486
	lw	a5,-120(s0)
	li	s2,16384
	add	s2,s6,s2
	sb	a5,398(s2)
	lw	a5,-116(s0)
	lw	a0,-124(s0)
	li	s6,2
	sb	a5,414(s2)
	call	h264ClipMbDeltaQpParam
	lw	a5,0(s3)
	bleu	a5,s6,.L2580
.L2543:
	lw	s10,144(sp)
.L2457:
	li	a0,4096
	li	a1,16384
	li	s2,16384
	addi	a0,a0,1720
	addi	a1,a1,398
	add	s1,s1,s2
	add	a0,s7,a0
	add	a1,s7,a1
	li	a2,17
	call	memcpy
	add	s2,s11,s2
	sw	zero,380(s1)
	lbu	a5,192(s2)
	bne	a5,zero,.L2487
	li	a5,12288
	add	a5,s11,a5
	sb	zero,-1019(a5)
	sh	zero,-1018(a5)
.L2487:
	lw	a1,48(s11)
	lw	a0,-112(s0)
	li	a3,4096
	li	a2,12288
	addi	a3,a3,-1820
	addi	a2,a2,-1120
	add	a3,s11,a3
	add	a2,s11,a2
	addi	a1,a1,28
	li	s1,4096
	call	CommonInitRegionDetectLink
	add	s1,s11,s1
	lw	a5,-1784(s1)
	lw	a0,-1780(s1)
	lw	a5,16(a5)
	jalr	a5
	lw	a5,-1784(s1)
	lw	a0,-1780(s1)
	lw	a5,72(a5)
	jalr	a5
	lw	a5,24(s11)
	lw	a1,48(s11)
	lw	a0,20(s11)
	lw	a5,12(a5)
	jalr	a5
	lw	a4,-1784(s1)
	mv	a5,a0
	lw	a0,-1780(s1)
	mv	s1,a5
	lw	a5,76(a4)
	jalr	a5
	li	a5,9
	beq	s1,a5,.L2581
	mv	a0,s11
	call	h264UpdateSeiInfo
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L2582
	lw	s5,164(sp)
	lw	s6,160(sp)
	lw	s7,156(sp)
	lw	s8,152(sp)
.L2490:
	li	a5,24576
	add	a5,s11,a5
	lw	a0,1920(a5)
	beq	a0,zero,.L2491
	li	a1,100
	call	set_end_time_and_print
.L2491:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L2583
	lw	ra,188(sp)
	lw	s0,184(sp)
	lw	s1,180(sp)
	lw	s2,176(sp)
	lw	s3,172(sp)
	lw	s4,168(sp)
	lw	s9,148(sp)
	lw	s11,140(sp)
	li	a0,0
	addi	sp,sp,192
	jr	ra
.L2445:
	lw	a4,8(s5)
	li	a5,16384
	add	a5,s1,a5
	sb	a4,685(a5)
	lw	a4,20(s5)
	sw	a4,636(a5)
	lw	a4,24(s5)
	sw	a4,640(a5)
	lw	a4,28(s5)
	sw	a4,644(a5)
	lw	a4,32(s5)
	sw	a4,648(a5)
	j	.L2446
.L2570:
	lw	a5,1404(s11)
	li	a3,50
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	ble	a5,a3,.L2437
	mv	a5,a3
.L2437:
	sb	a5,152(s2)
	lw	a4,1400(s11)
	bge	a4,a5,.L2438
	mv	a4,a5
.L2438:
	li	a5,50
	ble	a4,a5,.L2439
	mv	a4,a5
.L2439:
	li	a5,24576
	add	a5,s11,a5
	sb	a4,153(s2)
	lbu	a4,756(a5)
	li	a5,4096
	mv	a0,a5
	li	a1,24576
	add	a5,s1,a5
	addi	a0,a0,1688
	addi	a1,a1,758
	j	.L2550
.L2447:
	li	a5,24576
	add	a5,s11,a5
	lbu	a4,821(a5)
	sw	a4,196(s2)
	lw	a4,1080(a5)
	sw	a4,200(s2)
	lw	a5,1088(a5)
	lw	a4,1404(s11)
	bgeu	a5,a4,.L2449
	mv	a5,a4
.L2449:
	lw	a4,1400(s11)
	bleu	a5,a4,.L2450
	mv	a5,a4
.L2450:
	li	a4,24576
	sw	a5,204(s2)
	add	a4,s11,a4
	lw	a4,1092(a4)
	lw	a3,1412(s11)
	bgeu	a4,a3,.L2451
	mv	a4,a3
.L2451:
	lw	a3,1408(s11)
	bleu	a4,a3,.L2452
	mv	a4,a3
.L2452:
	sw	a4,208(s2)
	lw	a4,1400(s11)
	li	a3,50
	bne	a4,a3,.L2453
	mv	a5,a4
.L2453:
	sw	a5,204(s2)
	lw	a5,1408(s11)
	li	a4,50
	bne	a5,a4,.L2454
	sw	a5,208(s2)
	j	.L2454
.L2349:
	li	a4,40
	ble	a3,a4,.L2354
	mv	a3,a4
.L2354:
	bgt	a3,a5,.L2353
	lbu	a4,1736(s11)
	beq	a4,zero,.L2353
	j	.L2350
.L2558:
	lw	a3,0(s3)
	li	a4,6
	bleu	a3,a4,.L2584
.L2339:
	li	a5,1
	sw	a5,1732(s11)
	j	.L2338
.L2419:
	li	a5,1
	sw	a5,-1564(a4)
	beq	a1,zero,.L2421
.L2492:
	li	a5,12288
	add	a5,s11,a5
	lw	a3,-1536(a5)
	li	a4,4
	bne	a3,a4,.L2421
	lw	a5,-1568(a5)
	sw	a5,1432(s11)
	j	.L2421
.L2346:
	lw	a4,864(s11)
	blt	a4,a5,.L2585
	sw	a4,864(s11)
	sw	a5,860(s11)
	li	a4,2
	j	.L2347
.L2425:
	addi	s5,s5,1384
	add	s5,s11,s5
	j	.L2426
.L2428:
	li	a5,4096
	add	a5,s11,a5
	lw	a2,-1680(a5)
	lw	a1,-1684(a5)
	mv	a0,s4
	call	h264InitDefault3dParam
	j	.L2432
.L2574:
	sw	a3,204(s2)
	j	.L2454
.L2581:
	li	a4,1
	sw	a4,80(s11)
	lw	a5,0(s3)
	lw	s5,164(sp)
	lw	s6,160(sp)
	lw	s7,156(sp)
	lw	s8,152(sp)
.L2345:
	li	a4,2
	bgtu	a5,a4,.L2490
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1593
	lla	a3,.LANCHOR0+1068
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC335
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L2490
.L2561:
	lw	a3,-1680(a5)
	li	a4,4096
	addi	a4,a4,-1937
	li	a5,10485760
	bgtu	a3,a4,.L2357
	li	a4,1079
	li	a5,6291456
	bgtu	a3,a4,.L2357
	li	a4,719
	li	a5,4194304
	bgtu	a3,a4,.L2357
	li	a4,479
	li	a5,2097152
	bgtu	a3,a4,.L2357
	li	a5,1048576
.L2357:
	li	a4,4096
	lw	a3,0(s3)
	add	a4,s11,a4
	sw	a5,-1592(a4)
	li	a4,5
	bgtu	a3,a4,.L2356
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,900
	lla	a3,.LANCHOR0+1088
	lla	a2,.LC5
	lla	a0,.LC339
	call	_printk
	j	.L2356
.L2372:
	lw	a4,-112(s0)
	li	a5,16384
	li	s1,4096
	add	a5,a4,a5
	li	a4,2
	sb	a4,992(a5)
	add	s1,s11,s1
	lw	a0,-1808(s1)
	call	__floatunsisf
	mv	a5,a0
	lw	a0,-1804(s1)
	mv	s1,a5
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s1
	call	__mulsf3
	lw	a1,.LC341
	call	__divsf3
	lw	a1,.LC342
	call	__divsf3
	mv	a1,zero
	mv	s1,a0
	call	__ltsf2
	bge	a0,zero,.L2374
	lw	s1,.LC334
.L2374:
	li	s5,4096
	add	s5,s11,s5
	lw	a0,-1592(s5)
	call	__floatsisf
	lw	a1,.LC343
	call	__mulsf3
	lw	a1,.LC324
	call	__mulsf3
	mv	s6,a0
	lw	a0,-1588(s5)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	mv	a1,s1
	call	__divsf3
	lw	a1,.LC13
	li	s6,16384
	call	__mulsf3
	lw	a1,.LC13
	call	__mulsf3
	lw	a5,-112(s0)
	lw	a1,.LC344
	mv	s1,a0
	add	s6,a5,s6
	sw	a0,996(s6)
	call	__gtsf2
	ble	a0,zero,.L2547
	lw	s5,-1728(s5)
	li	a5,15
	bgtu	s5,a5,.L2377
	li	a5,3
	beq	s5,a5,.L2377
	lw	a1,.LC345
	mv	a0,s1
	call	__gtsf2
	ble	a0,zero,.L2539
	li	a5,13
	bgtu	s5,a5,.L2380
	li	a5,2
	beq	s5,a5,.L2380
	li	a5,11
	bgtu	s5,a5,.L2384
	li	a5,1
	beq	s5,a5,.L2385
	li	a4,9
	bleu	s5,a4,.L2547
	sb	a5,992(s6)
	j	.L2547
.L2573:
	mv	a4,a5
	j	.L2444
.L2572:
	mv	a4,a5
	li	a5,50
	ble	a4,a5,.L2444
	j	.L2573
.L2571:
	mv	a5,a3
	sb	a5,152(s2)
	lw	a4,1408(s11)
	bge	a4,a5,.L2443
	j	.L2572
.L2585:
	mv	a4,a5
	sw	a4,864(s11)
	sw	a5,860(s11)
	li	a4,2
	j	.L2347
.L2569:
	mv	a3,a4
	bge	a5,a3,.L2556
	j	.L2352
.L2578:
	mv	s9,a5
	j	.L2475
.L2577:
	mv	s9,a5
	li	a5,50
	ble	s9,a5,.L2475
	j	.L2578
.L2579:
	mv	a0,a5
	j	.L2479
.L2564:
	lbu	a5,1166(s5)
	beq	a5,zero,.L2365
	li	a5,12288
	add	a5,s11,a5
	lw	a5,-1536(a5)
	beq	a5,s2,.L2370
	lw	a5,-316(s5)
	beq	a5,s2,.L2370
	lw	a5,-312(s5)
	beq	a5,s2,.L2370
	lw	a5,-308(s5)
	beq	a5,s2,.L2370
	lw	a4,1460(s11)
	lw	a5,1464(s11)
	sw	a4,1400(s11)
	sw	a5,1408(s11)
	j	.L2365
.L2568:
	lw	a4,1932(s6)
	li	a5,11
	bgtu	a4,a5,.L2586
.L2430:
	li	a5,4096
	sw	a4,1932(s6)
	add	a5,s4,a5
	lw	a4,1936(a5)
	li	a3,11
	bgtu	a4,a3,.L2587
	sw	a4,1936(a5)
	j	.L2432
.L2377:
	lw	a4,-112(s0)
	li	a5,16384
	lw	a1,.LC345
	add	a5,a4,a5
	mv	a0,s1
	sb	zero,992(a5)
	call	__ltsf2
	blt	a0,zero,.L2588
.L2382:
	li	a5,4096
	add	a5,s11,a5
	lw	a3,-1600(a5)
	li	a4,30
	lw	s5,852(s11)
	ble	a3,a4,.L2387
	sw	a4,-1600(a5)
	li	a5,2
	bgt	s5,a5,.L2555
	li	a5,5
	bleu	s2,a5,.L2401
.L2555:
	lw	a3,1404(s11)
	li	a5,29
	ble	a3,a5,.L2399
	lw	a3,1412(s11)
	bgt	a3,a5,.L2373
	sw	a4,1412(s11)
	j	.L2373
.L2563:
	mv	a0,s11
	call	H264AdaptiveQpFunc
	li	a5,1
	bgtu	s6,a5,.L2365
	lbu	a5,1166(s5)
	beq	a5,zero,.L2365
	li	a5,12288
	add	a5,s11,a5
	lw	a5,-1536(a5)
	beq	a5,s2,.L2370
	lw	a5,-316(s5)
	beq	a5,s2,.L2370
	lw	a5,-312(s5)
	beq	a5,s2,.L2370
	lw	a5,-308(s5)
	beq	a5,s2,.L2370
	li	a5,2
	bne	s1,a5,.L2365
	li	a5,4096
	add	a5,s11,a5
	lw	a0,-1592(a5)
	call	__floatsisf
	mv	a1,a0
	lw	a0,1708(s5)
	call	__gtsf2
	ble	a0,zero,.L2365
.L2370:
	li	a5,24576
	add	a5,s11,a5
	lbu	a4,1167(a5)
	sw	a4,1400(s11)
	lbu	a5,1168(a5)
	sw	a5,1408(s11)
	j	.L2365
.L2576:
	li	s2,4096
	add	s2,s11,s2
	lw	a0,-1808(s2)
	call	__floatunsisf
	mv	a5,a0
	lw	a0,-1804(s2)
	mv	s2,a5
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s2
	call	__mulsf3
	lw	a1,.LC341
	call	__divsf3
	lw	a1,.LC342
	call	__divsf3
	mv	a1,zero
	sw	a0,-128(s0)
	call	__ltsf2
	bge	a0,zero,.L2471
	lw	a5,.LC334
	sw	a5,-128(s0)
.L2471:
	li	s2,4096
	add	s2,s11,s2
	lw	a0,-1592(s2)
	call	__floatsisf
	lw	a1,.LC343
	call	__mulsf3
	lw	a1,.LC324
	call	__mulsf3
	mv	a5,a0
	lw	a0,-1588(s2)
	mv	s2,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a1,-128(s0)
	lla	s2,.LC24
	call	__divsf3
	lw	a1,.LC13
	call	__mulsf3
	lw	a1,.LC13
	call	__mulsf3
	sw	a0,-132(s0)
	call	__extendsfdf2
	lw	a2,0(s2)
	lw	a3,4(s2)
	call	__subdf3
	lla	a5,.LC354
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	s8,a0
	mv	s5,a1
	call	__muldf3
	lla	a5,.LC228
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	call	__truncdfsf2
	lla	a5,.LC355
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	s4,a0
	mv	a1,s5
	mv	a0,s8
	call	__muldf3
	lla	a5,.LC170
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	call	__truncdfsf2
	sw	a0,-100(s0)
	j	.L2473
.L2575:
	addi	a0,a3,398
	addi	a1,a3,-138
	add	a0,s7,a0
	add	a1,s11,a1
	li	a2,17
	call	memcpy
	j	.L2468
.L2587:
	mv	a4,a3
	sw	a4,1936(a5)
	j	.L2432
.L2586:
	mv	a4,a5
	j	.L2430
.L2588:
	li	a5,4096
	add	a5,s11,a5
	lw	a3,-1600(a5)
	li	a4,60
	lw	s5,852(s11)
	ble	a3,a4,.L2387
	sw	a4,-1600(a5)
	li	a5,2
	ble	s5,a5,.L2388
	lw	a4,1404(s11)
	li	a5,29
	ble	a4,a5,.L2389
	lw	a4,1412(s11)
	bgt	a4,a5,.L2373
.L2548:
	li	a5,30
	sw	a5,1412(s11)
	j	.L2373
.L2539:
	li	a5,11
	bgtu	s5,a5,.L2384
	li	a5,2
	bne	s5,a5,.L2547
.L2384:
	lw	a4,-112(s0)
	li	a5,16384
	add	a5,a4,a5
	li	a4,1
	sb	a4,992(a5)
	lw	s5,852(s11)
	j	.L2373
.L2401:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,829
	lla	a3,.LANCHOR0+1108
	lla	a2,.LC5
	lla	a0,.LC347
	call	_printk
.L2397:
	lw	s5,852(s11)
	lw	s2,0(s3)
.L2387:
	lw	a4,1404(s11)
	li	a5,29
	bgt	a4,a5,.L2404
	li	a5,30
	sw	a5,1404(s11)
	li	a5,2
	bgt	s5,a5,.L2396
	li	a5,5
	bleu	s2,a5,.L2409
.L2396:
	lw	a4,1412(s11)
	li	a5,29
	bgt	a4,a5,.L2373
	j	.L2548
.L2409:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,835
	lla	a3,.LANCHOR0+1108
	lla	a2,.LC5
	lla	a0,.LC348
	call	_printk
	lw	s5,852(s11)
	lw	s2,0(s3)
.L2404:
	lw	a4,1412(s11)
	li	a5,29
	bgt	a4,a5,.L2373
	li	a5,30
	sw	a5,1412(s11)
	li	a5,2
	bgt	s5,a5,.L2373
.L2395:
	li	a5,5
	bgtu	s2,a5,.L2373
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,840
	lla	a3,.LANCHOR0+1108
	lla	a2,.LC5
	lla	a0,.LC349
	call	_printk
	lw	s5,852(s11)
	lw	s2,0(s3)
	j	.L2373
.L2559:
	lw	a3,-1964(a5)
	lw	a5,0(s3)
	beq	a3,zero,.L2341
	li	a4,-286330880
	addi	a4,a4,-273
	mul	a4,a3,a4
	li	a2,143167488
	addi	a2,a2,-1912
	add	a4,a4,a2
	srli	a1,a4,1
	slli	a4,a4,31
	or	a4,a1,a4
	bleu	a4,a2,.L2341
.L2342:
	li	a4,12288
	addi	a3,a3,1
	add	a4,s11,a4
	sw	a3,-1964(a4)
	j	.L2345
.L2341:
	li	a4,6
	bleu	a5,a4,.L2343
	li	a5,12288
	addi	a3,a3,1
	add	a5,s11,a5
	sw	a3,-1964(a5)
	j	.L2490
.L2380:
	sb	zero,992(s6)
	j	.L2382
.L2389:
	li	a5,30
	sw	a5,1404(s11)
	j	.L2396
.L2388:
	li	a5,5
	bleu	s2,a5,.L2393
	lw	a4,1404(s11)
	li	a5,29
	ble	a4,a5,.L2389
	lw	a4,1412(s11)
	bgt	a4,a5,.L2373
	li	a5,30
	sw	a5,1412(s11)
	j	.L2395
.L2399:
	sw	a4,1404(s11)
	j	.L2396
.L2385:
	sb	s5,992(s6)
	lw	s5,852(s11)
	j	.L2373
.L2583:
	sw	s5,164(sp)
	sw	s6,160(sp)
	sw	s7,156(sp)
	sw	s8,152(sp)
	sw	s10,144(sp)
	call	__stack_chk_fail
.L2343:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a5,s9
	addi	a4,a4,870
	lla	a3,.LANCHOR0+1088
	lla	a2,.LC5
	lla	a0,.LC338
	call	_printk
	li	a4,12288
	add	a4,s11,a4
	lw	a5,0(s3)
	lw	a3,-1964(a4)
	j	.L2342
.L2557:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1583
	lla	a3,.LANCHOR0+1068
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC335
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L2336
.L2565:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,85
	lla	a3,.LANCHOR0+1140
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a0,976(s1)
	lw	a7,-216(s5)
	lbu	a6,-599(s5)
	lbu	a5,-600(s5)
	lw	a4,820(s1)
	lw	a3,816(s1)
	lw	a2,812(s1)
	lw	a1,-240(s5)
	sw	a0,8(sp)
	lw	a0,972(s1)
	sw	a0,4(sp)
	lw	a0,-212(s5)
	sw	a0,0(sp)
	lla	a0,.LC350
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s2,0(s3)
	j	.L2417
.L2566:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	addi	a4,s7,126
	lla	a3,.LANCHOR0+1168
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a2,-636(s8)
	lw	a1,812(s6)
	lla	a0,.LC351
	srli	a2,a2,3
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L2418
.L2393:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,825
	lla	a3,.LANCHOR0+1108
	lla	a2,.LC5
	lla	a0,.LC346
	call	_printk
	j	.L2397
.L2562:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,905
	lla	a3,.LANCHOR0+1088
	lla	a2,.LC5
	lla	a0,.LC340
	call	_printk
	j	.L2360
.L2567:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,157
	lla	a3,.LANCHOR0+1196
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a3,1552(s11)
	lw	a2,1432(s11)
	lw	a1,852(s11)
	srli	a4,a3,3
	lla	a0,.LC352
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	j	.L2423
.L2580:
	lla	s10,CDC_LOG_LEVEL_NAME
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,274
	lla	a3,.LANCHOR0+1240
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lw	a0,-100(s0)
	call	__fixsfsi
	mv	s5,a0
	mv	a0,s4
	call	__fixsfsi
	lw	a1,.LC4
	mv	s8,a0
	lw	a0,-132(s0)
	call	__mulsf3
	call	__fixsfsi
	lbu	a2,397(s2)
	lw	a1,.LC4
	mv	s4,a0
	lw	a0,-128(s0)
	sw	a2,-100(s0)
	call	__mulsf3
	call	__fixsfsi
	lw	a2,-100(s0)
	mv	a1,a0
	mv	a5,s5
	mv	a6,s9
	mv	a4,s8
	mv	a3,s4
	lla	a0,.LC360
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s3)
	bgtu	a5,s6,.L2543
	lw	a1,8(s10)
	li	a4,4096
	addi	a4,a4,282
	lla	a3,.LANCHOR0+1240
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lbu	a1,414(s2)
	lbu	a7,403(s2)
	lbu	a6,402(s2)
	lbu	a5,401(s2)
	lbu	a4,400(s2)
	lbu	a3,399(s2)
	lbu	a2,398(s2)
	sw	a1,40(sp)
	lbu	a0,413(s2)
	lw	a1,852(s11)
	sw	a0,36(sp)
	lbu	a0,412(s2)
	sw	a0,32(sp)
	lbu	a0,411(s2)
	sw	a0,28(sp)
	lbu	t3,410(s2)
	lla	a0,.LC361
	sw	t3,24(sp)
	lbu	t3,409(s2)
	sw	t3,20(sp)
	lbu	t3,408(s2)
	sw	t3,16(sp)
	lbu	t3,407(s2)
	sw	t3,12(sp)
	lbu	t3,406(s2)
	sw	t3,8(sp)
	lbu	t3,405(s2)
	sw	t3,4(sp)
	lbu	t3,404(s2)
	sw	t3,0(sp)
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	s10,144(sp)
	j	.L2457
.L2582:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,1003
	lla	a3,.LANCHOR0+1088
	lla	a2,.LC5
	lla	a0,.LC6
	call	_printk
	lla	a0,.LC362
	call	PRINTK_FLOAT
	lla	a0,.LC8
	call	_printk
	lw	a5,0(s3)
	lw	s5,164(sp)
	lw	s6,160(sp)
	lw	s7,156(sp)
	lw	s8,152(sp)
	j	.L2345
.L2584:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,862
	lla	a3,.LANCHOR0+1088
	lla	a2,.LC5
	lla	a0,.LC337
	call	_printk
	j	.L2339
	.size	H264EncEncodeVer2, .-H264EncEncodeVer2
	.align	1
	.globl	h264FrameMoveStatusAnalyse
	.type	h264FrameMoveStatusAnalyse, @function
h264FrameMoveStatusAnalyse:
	addi	sp,sp,-16
	li	a4,12288
	sw	s0,8(sp)
	sw	ra,12(sp)
	add	a4,a0,a4
	addi	s0,sp,16
	lw	a3,-1580(a4)
	lw	a2,48(a0)
	sw	zero,-1576(a4)
	mv	a5,a0
	beq	a3,zero,.L2590
	li	a4,3
	beq	a3,a4,.L2590
	li	a4,2
	li	a0,0
	beq	a3,a4,.L2592
.L2589:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L2590:
	lw	a0,88(a2)
	li	a4,4
	bne	a0,a4,.L2589
.L2592:
	li	a4,12288
	add	a5,a5,a4
	lw	a4,-1572(a5)
	li	a3,1
	sw	a3,-1576(a5)
	add	a4,a4,a3
	sw	a4,-1572(a5)
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,4
	addi	sp,sp,16
	jr	ra
	.size	h264FrameMoveStatusAnalyse, .-h264FrameMoveStatusAnalyse
	.globl	video_encoder_h264_ver2
	.section	.rodata.str1.4
	.align	2
.LC363:
	.string	"video encoder h264 version2"
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC4:
	.word	1120403456
	.align	2
.LC12:
	.word	1060320051
	.align	2
.LC13:
	.word	981467136
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC18:
	.word	-1717986918
	.word	1072273817
	.align	3
.LC24:
	.word	0
	.word	1071644672
	.section	.srodata.cst4
	.align	2
.LC72:
	.word	1051260355
	.align	2
.LC73:
	.word	1109393408
	.align	2
.LC74:
	.word	1101004800
	.align	2
.LC164:
	.word	1097859072
	.section	.srodata.cst8
	.align	3
.LC165:
	.word	0
	.word	1076756480
	.align	3
.LC167:
	.word	0
	.word	1077149696
	.section	.srodata.cst4
	.align	2
.LC169:
	.word	1092616192
	.section	.srodata.cst8
	.align	3
.LC170:
	.word	0
	.word	1076101120
	.section	.srodata.cst4
	.align	2
.LC185:
	.word	1050253722
	.align	2
.LC209:
	.word	1201248666
	.section	.srodata.cst8
	.align	3
.LC210:
	.word	0
	.word	1094893568
	.align	3
.LC224:
	.word	-858993459
	.word	1072483532
	.align	3
.LC225:
	.word	-1717986918
	.word	1072798105
	.align	3
.LC226:
	.word	858993459
	.word	1072902963
	.align	3
.LC227:
	.word	0
	.word	1072693248
	.align	3
.LC228:
	.word	0
	.word	1075052544
	.section	.srodata.cst4
	.align	2
.LC229:
	.word	1061158912
	.align	2
.LC230:
	.word	1067450368
	.section	.srodata.cst8
	.align	3
.LC231:
	.word	0
	.word	1074790400
	.section	.srodata.cst4
	.align	2
.LC233:
	.word	1084227584
	.section	.srodata.cst8
	.align	3
.LC236:
	.word	0
	.word	1079574528
	.section	.srodata.cst4
	.align	2
.LC287:
	.word	1149239296
	.align	2
.LC324:
	.word	1148846080
	.align	2
.LC334:
	.word	1065353216
	.align	2
.LC341:
	.word	1156579328
	.align	2
.LC342:
	.word	1149698048
	.align	2
.LC343:
	.word	1106247680
	.align	2
.LC344:
	.word	1056964608
	.align	2
.LC345:
	.word	1090519040
	.section	.srodata.cst8
	.align	3
.LC354:
	.word	1649267442
	.word	1071994896
	.align	3
.LC355:
	.word	549755814
	.word	1073509040
	.align	3
.LC356:
	.word	-1443109011
	.word	-1077030159
	.align	3
.LC357:
	.word	790273982
	.word	-1075698467
	.align	3
.LC358:
	.word	0
	.word	1077411840
	.section	.srodata.cst4
	.align	2
.LC359:
	.word	1040187392
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	profile.40, @object
	.size	profile.40, 48
profile.40:
	.string	"BaseProfile"
	.zero	4
	.string	"MainProfile"
	.zero	4
	.string	"HighProfile"
	.zero	4
	.type	input_format.39, @object
	.size	input_format.39, 368
input_format.39:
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
	.type	colour_space.38, @object
	.size	colour_space.38, 176
colour_space.38:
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
	.type	product_mode.37, @object
	.size	product_mode.37, 128
product_mode.37:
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
	.type	rc_mode.36, @object
	.size	rc_mode.36, 64
rc_mode.36:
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
	.type	gop_mode.32, @object
	.size	gop_mode.32, 96
gop_mode.32:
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
	.type	is_ipc_case.31, @object
	.size	is_ipc_case.31, 32
is_ipc_case.31:
	.string	"NormalCase"
	.zero	5
	.string	"IpcCase"
	.zero	8
	.type	colour_mode.30, @object
	.size	colour_mode.30, 16
colour_mode.30:
	.string	"Colour"
	.zero	1
	.string	"Gray"
	.zero	3
	.type	qualitylevel.33, @object
	.size	qualitylevel.33, 96
qualitylevel.33:
	.string	",lowLevel)"
	.zero	21
	.string	",MidLevel)"
	.zero	21
	.string	",HighLevel)"
	.zero	20
	.type	bitratePriorMode.34, @object
	.size	bitratePriorMode.34, 128
bitratePriorMode.34:
	.string	",BalanceQuality"
	.zero	16
	.string	",BalanceRate"
	.zero	19
	.string	",AveRatePri"
	.zero	20
	.string	",RtRatePri"
	.zero	21
	.type	choceVbrMode.35, @object
	.size	choceVbrMode.35, 32
choceVbrMode.35:
	.string	"(old)"
	.zero	10
	.string	"(new"
	.zero	11
	.type	rec_lbc_mode.29, @object
	.size	rec_lbc_mode.29, 144
rec_lbc_mode.29:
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
	.type	super_frm_priority.26, @object
	.size	super_frm_priority.26, 60
super_frm_priority.26:
	.string	"Balance"
	.zero	12
	.string	"BitRateFirst"
	.zero	7
	.string	"FrameBitFirst"
	.zero	6
	.type	super_frm_mode.27, @object
	.size	super_frm_mode.27, 24
super_frm_mode.27:
	.string	"None"
	.zero	3
	.string	"Discard"
	.string	"Rencode"
	.type	moveStatus.24, @object
	.size	moveStatus.24, 80
moveStatus.24:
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
	.type	sceneStatus.25, @object
	.size	sceneStatus.25, 64
sceneStatus.25:
	.string	"Simple"
	.zero	9
	.string	"Normal"
	.zero	9
	.string	"Middle"
	.zero	9
	.string	"Complex"
	.zero	8
	.type	pqStyle.23, @object
	.size	pqStyle.23, 64
pqStyle.23:
	.string	"close"
	.zero	10
	.string	"clean"
	.zero	10
	.string	"normal"
	.zero	9
	.string	"tex"
	.zero	12
	.type	ReverseParaTuningEn.21, @object
	.size	ReverseParaTuningEn.21, 20
ReverseParaTuningEn.21:
	.string	"Close"
	.zero	4
	.string	"Open"
	.zero	5
	.type	ParaUseMode.22, @object
	.size	ParaUseMode.22, 60
ParaUseMode.22:
	.string	"Close"
	.zero	14
	.string	"Define"
	.zero	13
	.string	"Adaptive"
	.zero	11
	.type	stitchMode.20, @object
	.size	stitchMode.20, 30
stitchMode.20:
	.string	"Close"
	.zero	4
	.string	"U-D"
	.zero	6
	.string	"L-R"
	.zero	6
	.zero	2
	.type	splitMode.19, @object
	.size	splitMode.19, 80
splitMode.19:
	.string	"default"
	.zero	12
	.string	"define"
	.zero	13
	.string	"adaptPQ"
	.zero	12
	.string	"adapBalance"
	.zero	8
	.type	clp_mode.18, @object
	.size	clp_mode.18, 60
clp_mode.18:
	.string	"Soft"
	.zero	15
	.string	"Hard"
	.zero	15
	.string	"Close"
	.zero	14
	.type	RtCalcMode.17, @object
	.size	RtCalcMode.17, 48
RtCalcMode.17:
	.string	"period"
	.zero	9
	.string	"window"
	.zero	9
	.string	"second"
	.zero	9
	.type	adapQpMode.16, @object
	.size	adapQpMode.16, 48
adapQpMode.16:
	.string	"default"
	.zero	8
	.string	"define"
	.zero	9
	.string	"adapt"
	.zero	10
	.type	video_encoder_h264_ver2, @object
	.size	video_encoder_h264_ver2, 80
video_encoder_h264_ver2:
	.word	.LC363
	.word	H264EncOpenVer2
	.word	H264InitVer2
	.word	H264UnInitVer2
	.word	H264EncCloseVer2
	.word	H264EncEncodeVer2
	.word	H264GetParameterVer2
	.word	H264SetParameterVer2
	.word	H264ValidBitStreamFrameNumVer2
	.word	H264GetOneBitstreamVer2
	.word	H264FreeOneBitstreamVer2
	.word	H264ResetBitStreamFrameVer2
	.word	H264GetBitStreamUnReturnNumVer2
	.word	H264GetBitStreamUnReadNumVer2
	.word	H264SetCallback
	.word	H264GetVcs
	.word	H264SetFbm
	.word	H264RequestHwStaticBuf
	.word	H264ReturnHwStaticBuf
	.zero	4
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.59, @object
	.size	__FUNCTION__.59, 16
__FUNCTION__.59:
	.string	"VbrCtxParamInit"
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 29
__FUNCTION__.14:
	.string	"h264CheckDynamicSettingParam"
	.zero	3
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 24
__FUNCTION__.13:
	.string	"h264_change_ol_fps_info"
	.type	__FUNCTION__.45, @object
	.size	__FUNCTION__.45, 41
__FUNCTION__.45:
	.string	"h264AdapCallback_checkBitstreamBufIsFull"
	.zero	3
	.type	__FUNCTION__.48, @object
	.size	__FUNCTION__.48, 23
__FUNCTION__.48:
	.string	"insert_null_frame_ver2"
	.zero	1
	.type	__FUNCTION__.47, @object
	.size	__FUNCTION__.47, 19
__FUNCTION__.47:
	.string	"insert_p_skip_ver2"
	.zero	1
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 21
__FUNCTION__.3:
	.string	"H264GetParameterVer2"
	.zero	3
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 24
__FUNCTION__.5:
	.string	"H264GetOneBitstreamVer2"
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 25
__FUNCTION__.4:
	.string	"H264FreeOneBitstreamVer2"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 17
__FUNCTION__.1:
	.string	"h264SetH264Param"
	.zero	3
.LC2:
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
.LC3:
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
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 21
__FUNCTION__.2:
	.string	"H264SetParameterVer2"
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
	.string	"h264InitProductInfo"
	.type	__FUNCTION__.62, @object
	.size	__FUNCTION__.62, 13
__FUNCTION__.62:
	.string	"get_time_end"
	.zero	3
	.type	__FUNCTION__.61, @object
	.size	__FUNCTION__.61, 14
__FUNCTION__.61:
	.string	"init_mv_state"
	.zero	2
	.type	__FUNCTION__.46, @object
	.size	__FUNCTION__.46, 46
__FUNCTION__.46:
	.string	"h264AdapCallback_updateEncodeParamImmediately"
	.zero	2
	.type	__FUNCTION__.60, @object
	.size	__FUNCTION__.60, 20
__FUNCTION__.60:
	.string	"h264CheckCapability"
	.type	__FUNCTION__.51, @object
	.size	__FUNCTION__.51, 16
__FUNCTION__.51:
	.string	"H264EncOpenVer2"
	.type	__FUNCTION__.50, @object
	.size	__FUNCTION__.50, 19
__FUNCTION__.50:
	.string	"getH264InterEncApi"
	.zero	1
	.type	__FUNCTION__.58, @object
	.size	__FUNCTION__.58, 15
__FUNCTION__.58:
	.string	"h264InitMemory"
	.zero	1
	.type	__FUNCTION__.57, @object
	.size	__FUNCTION__.57, 15
__FUNCTION__.57:
	.string	"h264InitSpsPps"
	.zero	1
	.type	__FUNCTION__.49, @object
	.size	__FUNCTION__.49, 13
__FUNCTION__.49:
	.string	"H264InitVer2"
	.zero	3
	.type	__FUNCTION__.56, @object
	.size	__FUNCTION__.56, 19
__FUNCTION__.56:
	.string	"h264_discard_frame"
	.zero	1
	.type	__FUNCTION__.55, @object
	.size	__FUNCTION__.55, 31
__FUNCTION__.55:
	.string	"h264_check_rencode_super_frame"
	.zero	1
	.type	__FUNCTION__.54, @object
	.size	__FUNCTION__.54, 31
__FUNCTION__.54:
	.string	"h264_check_rencode_every_frame"
	.zero	1
	.type	__FUNCTION__.53, @object
	.size	__FUNCTION__.53, 21
__FUNCTION__.53:
	.string	"h264SwitchSuperFrame"
	.zero	3
	.type	__FUNCTION__.52, @object
	.size	__FUNCTION__.52, 23
__FUNCTION__.52:
	.string	"H264_config_streamInfo"
	.zero	1
	.type	__FUNCTION__.43, @object
	.size	__FUNCTION__.43, 24
__FUNCTION__.43:
	.string	"h264updateBitstreamData"
	.type	__FUNCTION__.42, @object
	.size	__FUNCTION__.42, 21
__FUNCTION__.42:
	.string	"h264UpdateFillingCbr"
	.zero	3
	.type	__FUNCTION__.44, @object
	.size	__FUNCTION__.44, 28
__FUNCTION__.44:
	.string	"h264AdapCallback_encodeDone"
.LC0:
	.string	"Offset"
	.zero	1
	.string	"ABS"
	.zero	4
	.type	__FUNCTION__.28, @object
	.size	__FUNCTION__.28, 23
__FUNCTION__.28:
	.string	"h264UpdateProcInfoBase"
	.zero	1
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 26
__FUNCTION__.15:
	.string	"h264UpdateProcInfoAdvance"
	.zero	2
	.type	__FUNCTION__.41, @object
	.size	__FUNCTION__.41, 19
__FUNCTION__.41:
	.string	"h264UpdateProcInfo"
	.zero	1
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 18
__FUNCTION__.12:
	.string	"H264EncEncodeVer2"
	.zero	2
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 20
__FUNCTION__.11:
	.string	"computeEncoderParam"
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 31
__FUNCTION__.10:
	.string	"h264ChangeBaseParamDepandOnLbc"
	.zero	1
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 27
__FUNCTION__.9:
	.string	"h264EncCtxTransferBaseInfo"
	.zero	1
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 25
__FUNCTION__.8:
	.string	"h264EncCtxTransferRcInfo"
	.zero	3
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 21
__FUNCTION__.7:
	.string	"h264ConfigRcOutParam"
	.zero	3
.LC353:
	.string	"\007\007\006\005\004\003\002\001"
	.ascii	"\001\002\003\004\005\006\007\007"
	.zero	3
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 28
__FUNCTION__.6:
	.string	"h264AdaptiveClassifyDeltaQp"
	.section	.sbss,"aw",@nobits
	.align	3
	.type	time2, @object
	.size	time2, 8
time2:
	.zero	8
	.type	time1, @object
	.size	time1, 8
time1:
	.zero	8
	.globl	__addsf3
	.globl	__moddi3
	.globl	__subsf3
	.globl	__gesf2
	.globl	__lesf2
	.globl	__subdf3
	.globl	__ledf2
	.globl	__fixunsdfsi
	.globl	__muldf3
	.globl	__gtdf2
	.globl	__floatunsidf
	.globl	__gtsf2
	.globl	__ltsf2
	.globl	__fixdfsi
	.globl	__divdi3
	.globl	__ltdf2
	.globl	__adddf3
	.globl	__extendsfdf2
	.globl	__truncdfsf2
	.globl	__divdf3
	.globl	__floatsidf
	.globl	__floatdidf
	.globl	__fixunssfsi
	.globl	__divsf3
	.globl	__floatsisf
	.globl	__floatunsisf
	.globl	__fixsfsi
	.globl	__mulsf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
