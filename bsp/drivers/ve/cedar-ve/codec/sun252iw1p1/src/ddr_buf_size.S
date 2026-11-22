	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"bsp/drivers/ve/cedar-ve/codecb/libcedarc/vencoder/libcodec/v2/lowlevel/e214/e214_common/reg_define/ddr_buf_size.c"
	.text
	.align	1
	.type	calcRefRecBufSizeNew, @function
calcRefRecBufSizeNew:
	addi	sp,sp,-160
	sw	ra,156(sp)
	sw	s0,152(sp)
	sw	s2,144(sp)
	addi	s0,sp,160
	sw	s3,140(sp)
	sw	s4,136(sp)
	mv	s3,a1
	sw	s5,132(sp)
	sw	s1,148(sp)
	lw	s1,72(s3)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	li	a1,0
	mv	s2,a0
	mv	s4,a2
	addi	a0,s0,-112
	li	a2,76
	sw	zero,-148(s0)
	sw	zero,-132(s0)
	sw	zero,-128(s0)
	sw	zero,-124(s0)
	sw	zero,-120(s0)
	call	memset
	lw	a2,80(s1)
	lw	a3,12(s3)
	lw	a4,16(s3)
	li	a5,256
	sw	a2,-144(s0)
	sw	a3,-140(s0)
	sw	a4,-136(s0)
	sw	a5,-116(s0)
	lw	a5,0(s1)
	lw	a2,84(s1)
	addi	s5,s0,-148
	addi	a1,s0,-112
	mv	a0,s5
	sw	a5,-148(s0)
	call	ComputeLbcParameter
	lw	a2,-92(s0)
	lw	a5,-112(s0)
	lw	a1,-144(s0)
	lw	a3,-88(s0)
	lw	a4,-108(s0)
	sw	a1,80(s1)
	sw	a2,36(s1)
	sw	a3,56(s1)
	sw	a4,52(s1)
	sw	a5,64(s1)
	lw	a5,0(s3)
	lw	a2,72(s3)
	li	a0,11
	beq	a5,zero,.L2
	li	a4,5
	li	a0,9
	beq	a5,a4,.L2
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
.L2:
	lw	a4,36(a2)
	lw	a5,56(a2)
	srli	a4,a4,3
	srli	a5,a5,3
	mul	a3,a4,a0
	slli	a1,a5,2
	slli	a4,a4,2
	mul	a5,a5,a0
	addi	a3,a3,-1
	addi	a5,a5,-1
	rem	a4,a3,a4
	rem	a1,a5,a1
	sub	a3,a3,a4
	sw	a3,92(a2)
	sub	a5,a5,a1
	sw	a5,88(a2)
	lw	a3,0(s3)
	lw	a5,52(s1)
	lw	a4,64(s1)
	snez	a3,a3
	lw	a2,24(s3)
	neg	a3,a3
	andi	a3,a3,-2
	addi	a3,a3,5
	srli	a5,a5,3
	srli	a4,a4,3
	beq	a2,zero,.L4
	lw	a1,36(s1)
	lw	a2,56(s1)
	lw	a6,92(s1)
	srli	a1,a1,3
	mul	a1,a1,a3
	srli	a2,a2,3
	lw	a0,88(s1)
	add	a5,a5,a6
	add	a4,a4,a0
	mul	a3,a2,a3
	add	a2,a1,a5
	addi	a5,a2,1023
	andi	a5,a5,-1024
	sw	a2,112(s1)
	sw	a5,120(s1)
	sw	a5,116(s1)
	add	a4,a3,a4
	addi	a4,a4,1023
	andi	a4,a4,-1024
.L5:
	sw	a4,636(s2)
	sw	a4,0(s4)
	sw	a5,604(s2)
	sw	a5,4(s4)
	li	a3,1
	sw	a3,616(s2)
	sw	a3,584(s2)
	lw	a2,24(s3)
	sw	a4,700(s2)
	beq	a2,a3,.L15
	sw	a4,8(s4)
	sw	a5,668(s2)
	sw	a5,12(s4)
.L7:
	sw	a3,680(s2)
	sw	a3,648(s2)
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L16
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	lw	s4,136(sp)
	lw	s5,132(sp)
	addi	sp,sp,160
	jr	ra
.L4:
	addi	a4,a4,1023
	addi	a5,a5,1023
	andi	a4,a4,-1024
	andi	a5,a5,-1024
	j	.L5
.L15:
	sw	a5,668(s2)
	sw	zero,12(s4)
	sw	zero,8(s4)
	li	a3,0
	j	.L7
.L16:
	call	__stack_chk_fail
	.size	calcRefRecBufSizeNew, .-calcRefRecBufSizeNew
	.align	1
	.globl	setDdrCfg
	.type	setDdrCfg, @function
setDdrCfg:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	addi	a0,a0,1056
	li	a2,76
	call	memcpy
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	setDdrCfg, .-setDdrCfg
	.align	1
	.globl	resetAddrBuf
	.type	resetAddrBuf, @function
resetAddrBuf:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s3,a0
	mv	s4,a1
	mv	a5,a0
	li	s1,0
	li	s2,33
.L20:
	mv	a0,a5
	li	a2,32
	li	a1,0
	call	memset
	sw	s1,0(a0)
	addi	s1,s1,1
	addi	a5,a0,32
	bne	s1,s2,.L20
	lw	a5,68(s4)
	sw	a5,1132(s3)
	sw	a5,1136(s3)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.size	resetAddrBuf, .-resetAddrBuf
	.align	1
	.globl	getAddrNode
	.type	getAddrNode, @function
getAddrNode:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	slli	a1,a1,5
	add	a0,a0,a1
	addi	sp,sp,16
	jr	ra
	.size	getAddrNode, .-getAddrNode
	.align	1
	.globl	calcVEBufSize
	.type	calcVEBufSize, @function
calcVEBufSize:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	lw	a5,20(a1)
	li	a4,1
	lw	a3, 736(tp)
	sw	a3, -36(s0)
	li	a3, 0
	slli	a5,a5,2
	addi	a5,a5,63
	andi	a5,a5,-64
	sw	a5,476(a0)
	sw	a4,456(a0)
	sw	a5,56(a2)
	lw	a5,4(a1)
	sw	a4,488(a0)
	mv	s1,a1
	addi	a5,a5,63
	slli	a5,a5,3
	andi	a5,a5,-512
	sw	a5,508(a0)
	sw	a5,60(a2)
	lw	a5,0(a1)
	mv	s2,a0
	mv	s3,a2
	beq	a5,zero,.L26
	li	a4,5
	beq	a5,a4,.L27
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
.L27:
	lw	a5,20(s1)
	srli	a5,a5,8
.L28:
	sw	a5,796(s2)
	lw	a4,36(s1)
	sw	a4,776(s2)
	sw	a5,96(s3)
	lw	a5,0(s1)
	bne	a5,zero,.L29
	lw	a5,12(s1)
	lw	a4,16(s1)
	addi	a5,a5,31
	andi	a5,a5,-32
	mul	a5,a5,a4
	srli	a5,a5,8
.L30:
	sw	a5,924(s2)
	lw	a4,40(s1)
	sw	a4,904(s2)
	sw	a5,112(s3)
	lw	a5,0(s1)
	beq	a5,zero,.L31
	li	a4,5
	beq	a5,a4,.L32
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
.L32:
	lw	a4,20(s1)
	srli	a4,a4,10
	slli	a5,a4,1
	add	a5,a5,a4
	slli	a5,a5,3
.L33:
	sw	a5,956(s2)
	lw	a4,44(s1)
	sw	a4,936(s2)
	sw	a5,116(s3)
	lw	a5,12(s1)
	lw	a4,16(s1)
	lw	a3,0(s1)
	addi	a5,a5,35
	andi	a5,a5,-32
	mul	a5,a5,a4
	srli	a5,a5,8
	slli	a4,a5,3
	beq	a3,zero,.L36
	li	a4,5
	beq	a3,a4,.L35
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
.L35:
	slli	a4,a5,2
.L36:
	addi	a5,a4,63
	andi	a5,a5,-64
	sw	a5,540(s2)
	lw	a4,32(s1)
	sw	a4,520(s2)
	sw	a5,64(s3)
	lw	a5,0(s1)
	snez	a5,a5
	slli	a5,a5,8
	addi	a5,a5,856
	sw	a5,828(s2)
	lw	a4,48(s1)
	sw	a4,808(s2)
	sw	a5,100(s3)
	lw	a4,0(s1)
	lw	a5,12(s1)
	bne	a4,zero,.L38
	srli	a4,a5,4
	slli	a5,a4,1
	add	a5,a5,a4
	slli	a5,a5,7
	addi	a5,a5,1152
.L39:
	sw	a5,860(s2)
	lw	a4,56(s1)
	sw	a4,840(s2)
	sw	a5,104(s3)
	lw	a4,0(s1)
	lw	a5,12(s1)
	bne	a4,zero,.L40
	srli	a4,a5,4
	slli	a5,a4,1
	add	a5,a5,a4
	slli	a5,a5,7
	addi	a5,a5,1152
.L41:
	sw	a5,892(s2)
	lw	a4,52(s1)
	addi	a2,s0,-52
	sw	zero,-52(s0)
	sw	a4,872(s2)
	sw	a5,108(s3)
	mv	a1,s1
	mv	a0,s2
	sw	zero,4(a2)
	sw	zero,8(a2)
	sw	zero,12(a2)
	call	calcRefRecBufSizeNew
	lw	a5,-40(s0)
	lw	a2,-52(s0)
	lw	a3,-48(s0)
	lw	a4,-44(s0)
	sw	a2,76(s3)
	sw	a3,72(s3)
	sw	a4,84(s3)
	sw	a5,80(s3)
	lw	a5,0(s1)
	beq	a5,zero,.L42
	li	a4,5
	beq	a5,a4,.L42
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
.L42:
	lw	a5,12(s1)
	slli	a5,a5,6
	addi	a5,a5,1023
	andi	a5,a5,-1024
	sw	a5,1052(s2)
	lw	a4,0(s1)
	seqz	a4,a4
	sw	a4,1032(s2)
	sw	a5,128(s3)
	lw	a5,12(s1)
	lw	a4,16(s1)
	lw	a3,0(s1)
	addi	a5,a5,35
	andi	a5,a5,-32
	mul	a5,a5,a4
	srli	a5,a5,8
	slli	a4,a5,3
	beq	a3,zero,.L45
	li	a4,5
	beq	a3,a4,.L44
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
.L44:
	slli	a4,a5,2
.L45:
	addi	a5,a4,63
	andi	a5,a5,-64
	sw	a5,572(s2)
	lw	a4,32(s1)
	li	a3,1073741824
	addi	a3,a3,-8
	sw	a4,552(s2)
	sw	a5,68(s3)
	lw	a5,16(s1)
	lw	a4,12(s1)
	li	a2,1
	addi	a5,a5,35
	srli	a4,a4,2
	srli	a5,a5,2
	addi	a4,a4,7
	andi	a4,a4,-8
	and	a5,a5,a3
	mul	a5,a5,a4
	sw	a2,712(s2)
	addi	a4,a5,64
	sw	a4,732(s2)
	sw	a5,88(s3)
	lw	a5,16(s1)
	lw	a4,12(s1)
	sw	a2,744(s2)
	addi	a5,a5,35
	srli	a4,a4,2
	srli	a5,a5,2
	addi	a4,a4,7
	andi	a4,a4,-8
	and	a5,a5,a3
	mul	a5,a5,a4
	addi	a4,a5,64
	sw	a4,764(s2)
	sw	a5,92(s3)
	lw	a5,12(s1)
	lw	a4,16(s1)
	srli	a5,a5,5
	srli	a4,a4,5
	mul	a5,a5,a4
	slli	a5,a5,1
	sw	a5,988(s2)
	lw	a4,60(s1)
	sw	a4,968(s2)
	sw	a5,120(s3)
	lw	a5,12(s1)
	lw	a4,16(s1)
	srli	a5,a5,5
	srli	a4,a4,5
	mul	a5,a5,a4
	slli	a5,a5,1
	sw	a5,1020(s2)
	lw	a4,60(s1)
	sw	a4,1000(s2)
	sw	a5,124(s3)
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L54
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
.L40:
	srli	a4,a5,5
	slli	a5,a4,1
	add	a5,a5,a4
	slli	a5,a5,7
	addi	a5,a5,1152
	j	.L41
.L38:
	srli	a4,a5,5
	slli	a5,a4,1
	add	a5,a5,a4
	slli	a5,a5,7
	addi	a5,a5,1152
	j	.L39
.L31:
	lw	a4,12(s1)
	lw	a5,16(s1)
	addi	a4,a4,31
	andi	a4,a4,-32
	mul	a4,a4,a5
	srli	a4,a4,8
	slli	a5,a4,1
	add	a5,a5,a4
	slli	a5,a5,1
	j	.L33
.L29:
	lw	a5,20(s1)
	srli	a5,a5,10
	slli	a5,a5,4
	j	.L30
.L26:
	lw	a5,12(a1)
	lw	a4,16(a1)
	addi	a5,a5,31
	andi	a5,a5,-32
	mul	a5,a5,a4
	srli	a5,a5,8
	slli	a5,a5,2
	j	.L28
.L54:
	call	__stack_chk_fail
	.size	calcVEBufSize, .-calcVEBufSize
	.align	1
	.globl	calcVEBufAddr
	.type	calcVEBufAddr, @function
calcVEBufAddr:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	mv	s4,a0
	mv	s5,a1
	addi	s1,a0,452
	addi	s3,a0,1060
	li	s6,1
	j	.L57
.L56:
	addi	s1,s1,32
	beq	s1,s3,.L63
.L57:
	lw	a5,4(s1)
	beq	a5,zero,.L56
	lw	a0,24(s1)
	lw	s2,1136(s4)
	addi	s1,s1,32
	call	__floatunsisf
	lw	a1,64(s5)
	call	__mulsf3
	call	__fixunssfsi
	addi	a5,s2,1023
	andi	a5,a5,-1024
	add	s2,s2,a0
	sw	s6,-32(s1)
	sw	a5,-16(s1)
	sw	s2,-12(s1)
	sw	s2,1136(s4)
	bne	s1,s3,.L57
.L63:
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
	.size	calcVEBufAddr, .-calcVEBufAddr
	.align	1
	.globl	zeroVEBufMem
	.type	zeroVEBufMem, @function
zeroVEBufMem:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	zeroVEBufMem, .-zeroVEBufMem
	.align	1
	.globl	getBufStartAddr
	.type	getBufStartAddr, @function
getBufStartAddr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	slli	a1,a1,5
	add	a0,a0,a1
	lw	a0,20(a0)
	addi	sp,sp,16
	jr	ra
	.size	getBufStartAddr, .-getBufStartAddr
	.align	1
	.globl	getBufEndAddr
	.type	getBufEndAddr, @function
getBufEndAddr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	slli	a1,a1,5
	add	a0,a0,a1
	lw	a0,24(a0)
	addi	sp,sp,16
	jr	ra
	.size	getBufEndAddr, .-getBufEndAddr
	.align	1
	.globl	getBufferSize
	.type	getBufferSize, @function
getBufferSize:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	slli	a1,a1,5
	add	a0,a0,a1
	lw	a0,28(a0)
	addi	sp,sp,16
	jr	ra
	.size	getBufferSize, .-getBufferSize
	.align	1
	.globl	getTotalUsedBuffer
	.type	getTotalUsedBuffer, @function
getTotalUsedBuffer:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,1136(a0)
	lw	a0,1132(a0)
	bleu	a4,a0,.L75
	lw	ra,12(sp)
	lw	s0,8(sp)
	sub	a0,a4,a0
	addi	sp,sp,16
	jr	ra
.L75:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	lw	ra,12(sp)
	lw	s0,8(sp)
	sub	a0,a4,a0
	addi	sp,sp,16
	jr	ra
	.size	getTotalUsedBuffer, .-getTotalUsedBuffer
	.align	1
	.globl	getCurUsedBufferNum
	.type	getCurUsedBufferNum, @function
getCurUsedBufferNum:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	addi	a5,a0,4
	addi	a3,a0,1060
	li	a0,0
.L78:
	lw	a4,0(a5)
	addi	a5,a5,32
	snez	a4,a4
	add	a0,a0,a4
	bne	a5,a3,.L78
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	getCurUsedBufferNum, .-getCurUsedBufferNum
	.globl	__fixunssfsi
	.globl	__mulsf3
	.globl	__floatunsisf
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
