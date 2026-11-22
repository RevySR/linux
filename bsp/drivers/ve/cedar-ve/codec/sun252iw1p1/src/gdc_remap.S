	.option nopic
	.text
	.align	1
	.globl	InterpLUT
	.type	InterpLUT, @function
InterpLUT:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lhu	a5,50(a1)
	srli	a4,a2,20
	slli	t1,a2,16
	mul	a4,a4,a5
	srli	t1,t1,16
	mv	a6,a2
	srli	a2,t1,4
	lw	a3,56(a1)
	sw	a6,-36(s0)
	srli	a6,a6,16
	add	a4,a4,a2
	add	a5,a5,a4
	slli	a5,a5,2
	slli	a4,a4,2
	add	a5,a3,a5
	add	a3,a3,a4
	lw	t5,0(a5)
	lw	t6,4(a3)
	lw	t0,4(a5)
	lw	a4,0(a3)
	srli	s3,t5,20
	srli	t2,t6,20
	srli	t3,t5,16
	srli	a2,t0,16
	srli	s1,t0,20
	srli	a3,a4,16
	srli	t4,t6,16
	srli	s2,a4,20
	mv	a5,s3
	blt	t2,s3,.L2
	mv	a5,t2
.L2:
	slli	a7,a5,16
	srai	a7,a7,16
	bge	a7,s2,.L3
	mv	a5,s2
.L3:
	slli	a7,a5,16
	srai	a7,a7,16
	bge	a7,s1,.L4
	mv	a5,s1
.L4:
	mv	a7,t2
	ble	t2,s3,.L5
	mv	a7,s3
.L5:
	slli	t2,a7,16
	srai	t2,t2,16
	ble	t2,s2,.L6
	mv	a7,s2
.L6:
	slli	t2,a7,16
	srai	t2,t2,16
	ble	t2,s1,.L7
	mv	a7,s1
.L7:
	lbu	a1,36(a1)
	sub	a5,a5,a7
	slli	a5,a5,16
	snez	a1,a1
	neg	a1,a1
	andi	a1,a1,-61
	srli	a5,a5,16
	addi	a1,a1,120
	bgtu	a5,a1,.L20
	slli	t6,t6,16
	slli	t5,t5,16
	srli	t6,t6,16
	srli	t5,t5,16
	slli	a4,a4,16
	slli	a7,t0,16
	srli	a4,a4,16
	srli	a7,a7,16
	srli	t2,t6,4
	srli	s3,t5,4
	mv	a5,t2
	srli	s2,a4,4
	srli	s1,a7,4
	blt	t2,s3,.L24
	slli	t0,a5,16
	srai	t0,t0,16
	blt	t0,s2,.L25
.L11:
	slli	t0,a5,16
	srai	t0,t0,16
	blt	t0,s1,.L26
.L12:
	mv	t0,t2
	bgt	t2,s3,.L27
.L13:
	slli	t2,t0,16
	srai	t2,t2,16
	bgt	t2,s2,.L28
.L14:
	slli	t2,t0,16
	srai	t2,t2,16
	bgt	t2,s1,.L29
.L15:
	sub	a5,a5,t0
	slli	a5,a5,16
	srli	a5,a5,16
	bleu	a5,a1,.L30
.L20:
	li	a4,0
	li	a5,0
.L9:
	lw	ra,44(sp)
	lw	s0,40(sp)
	sh	a4,0(a0)
	sh	a5,2(a0)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L30:
	andi	a6,a6,15
	andi	t1,t1,15
	mul	a1,t1,a6
	li	a5,16
	sub	a5,a5,a6
	li	t0,65536
	srli	t2,a1,4
	sub	t1,t1,t2
	andi	t1,t1,0xff
	sub	a5,a5,t1
	andi	a5,a5,0xff
	mul	a3,a3,a5
	sub	a6,a6,t2
	andi	a6,a6,0xff
	srai	a1,a1,4
	mul	t4,t4,t1
	addi	a3,a3,8
	mul	t3,t3,a6
	add	a3,a3,t4
	mul	a2,a2,a1
	add	a3,a3,t3
	add	a3,a3,a2
	srli	a3,a3,4
	bgeu	a3,t0,.L31
.L16:
	mul	a5,a4,a5
	li	a2,65536
	slli	a4,a3,16
	srli	a4,a4,16
	mul	t6,t6,t1
	addi	a5,a5,8
	mul	t5,t5,a6
	add	a5,a5,t6
	mul	a7,a7,a1
	add	a5,a5,t5
	add	a5,a5,a7
	srli	a5,a5,4
	bgeu	a5,a2,.L32
	slli	a5,a5,16
	srli	a5,a5,16
	j	.L9
.L32:
	addi	a5,a2,-1
	slli	a5,a5,16
	srli	a5,a5,16
	j	.L9
.L31:
	addi	a3,t0,-1
	j	.L16
.L29:
	mv	t0,s1
	sub	a5,a5,t0
	slli	a5,a5,16
	srli	a5,a5,16
	bgtu	a5,a1,.L20
	j	.L30
.L28:
	mv	t0,s2
	slli	t2,t0,16
	srai	t2,t2,16
	ble	t2,s1,.L15
	j	.L29
.L27:
	mv	t0,s3
	slli	t2,t0,16
	srai	t2,t2,16
	ble	t2,s2,.L14
	j	.L28
.L26:
	mv	a5,s1
	mv	t0,t2
	ble	t2,s3,.L13
	j	.L27
.L25:
	mv	a5,s2
	slli	t0,a5,16
	srai	t0,t0,16
	bge	t0,s1,.L12
	j	.L26
.L24:
	mv	a5,s3
	slli	t0,a5,16
	srai	t0,t0,16
	bge	t0,s2,.L11
	j	.L25
	.size	InterpLUT, .-InterpLUT
	.align	1
	.globl	InitLutBlockFormat
	.type	InitLutBlockFormat, @function
InitLutBlockFormat:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,88(a0)
	li	a4,5
	bgtu	a5,a4,.L33
	lla	a4,.L36
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L36:
	.word	.L41-.L36
	.word	.L40-.L36
	.word	.L39-.L36
	.word	.L38-.L36
	.word	.L37-.L36
	.word	.L35-.L36
	.text
.L35:
	li	a5,524288
	addi	a5,a5,8
	sw	a5,76(a0)
	sw	a5,80(a0)
.L33:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L37:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a5,524288
	addi	a5,a5,16
	sw	a5,76(a0)
	sw	a5,80(a0)
	addi	sp,sp,16
	jr	ra
.L41:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a5,1048576
	addi	a5,a5,16
	sw	a5,76(a0)
	sw	a5,80(a0)
	addi	sp,sp,16
	jr	ra
.L40:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a4,1048576
	li	a5,1310720
	addi	a4,a4,16
	addi	a5,a5,20
	sw	a4,76(a0)
	sw	a5,80(a0)
	addi	sp,sp,16
	jr	ra
.L39:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a5,2097152
	addi	a5,a5,32
	sw	a5,76(a0)
	sw	a5,80(a0)
	addi	sp,sp,16
	jr	ra
.L38:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a4,2097152
	li	a5,2359296
	addi	a4,a4,32
	addi	a5,a5,36
	sw	a4,76(a0)
	sw	a5,80(a0)
	addi	sp,sp,16
	jr	ra
	.size	InitLutBlockFormat, .-InitLutBlockFormat
	.align	1
	.globl	InitBlockInfo
	.type	InitBlockInfo, @function
InitBlockInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,24(a3)
	sw	a5,176(a0)
	lw	a5,36(a1)
	sw	a5,180(a0)
	lw	a4,36(a2)
	sw	a4,184(a0)
	lw	a5,36(a1)
	sub	a5,a5,a4
	snez	a5,a5
	sb	a5,188(a0)
	lhu	a5,4(a2)
	lhu	a4,76(a3)
	lhu	a1,80(a3)
	addi	a5,a5,-1
	add	a5,a5,a4
	sub	a5,a5,a1
	div	a5,a5,a4
	addi	a5,a5,1
	sh	a5,0(a0)
	lhu	a5,6(a2)
	lhu	a4,78(a3)
	lhu	a1,82(a3)
	addi	a5,a5,-1
	add	a5,a5,a4
	sub	a5,a5,a1
	div	a5,a5,a4
	addi	a5,a5,1
	sh	a5,2(a0)
	lhu	a5,4(a2)
	lhu	a1,80(a3)
	lhu	a4,76(a3)
	sub	a5,a5,a1
	rem	a5,a5,a4
	bne	a5,zero,.L45
	mv	a5,a4
.L45:
	sw	a5,20(a0)
	lhu	a5,6(a2)
	lhu	a2,82(a3)
	lhu	a4,78(a3)
	sub	a5,a5,a2
	rem	a5,a5,a4
	bne	a5,zero,.L47
	mv	a5,a4
.L47:
	li	a4,4096
	addi	a4,a4,-1
	sw	a5,24(a0)
	sw	zero,164(a0)
	sw	a4,168(a0)
	lbu	a5,36(a3)
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	zero,32(a0)
	sw	zero,36(a0)
	sb	a5,28(a0)
	sw	zero,172(a0)
	addi	sp,sp,16
	jr	ra
	.size	InitBlockInfo, .-InitBlockInfo
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
