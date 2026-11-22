	.option nopic
	.text
	.align	1
	.globl	scalbn
	.type	scalbn, @function
scalbn:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	srai	a5,a1,20
	andi	a5,a5,2047
	mv	s1,a2
	bne	a5,zero,.L2
	slli	a5,a1,1
	srli	a5,a5,1
	or	a5,a5,a0
	beq	a5,zero,.L1
	lla	a3,.LC0
	lw	a2,0(a3)
	lw	a3,4(a3)
	call	__muldf3
	li	a3,-49152
	addi	a3,a3,-848
	mv	a4,a1
	blt	s1,a3,.L28
	srai	a5,a1,20
	andi	a5,a5,2047
	addi	a5,a5,-54
.L5:
	add	a5,s1,a5
	li	a3,2046
	bgt	a5,a3,.L26
	bgt	a5,zero,.L29
	li	a3,-53
	bge	a5,a3,.L9
	li	a5,49152
	addi	a5,a5,848
	bgt	s1,a5,.L26
	lla	a5,.LC1
	lw	a2,0(a5)
	lw	a3,4(a5)
	blt	a1,zero,.L30
.L24:
	mv	a0,a2
	mv	a1,a3
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
.L1:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L2:
	li	a3,2047
	mv	a4,a1
	bne	a5,a3,.L5
	mv	a2,a0
	mv	a3,a1
	call	__adddf3
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L26:
	lla	a5,.LC2
	lw	a2,0(a5)
	lw	a3,4(a5)
	bge	a1,zero,.L24
	lla	a4,.LC3
	lw	a2,0(a4)
	lw	a3,4(a4)
	mv	a0,a2
	mv	a1,a3
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	j	.L1
.L9:
	li	a3,-2146435072
	addi	a3,a3,-1
	addi	a5,a5,54
	and	a4,a4,a3
	slli	a5,a5,20
	or	a5,a5,a4
	mv	a3,a5
	mv	a2,a0
	lla	a5,.LC5
	mv	a0,a2
	mv	a1,a3
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	j	.L1
.L29:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a3,-2146435072
	addi	a3,a3,-1
	slli	a5,a5,20
	and	a4,a4,a3
	lw	s1,4(sp)
	or	a1,a4,a5
	addi	sp,sp,16
	jr	ra
.L28:
	lla	a5,.LC1
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__muldf3
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L30:
	lla	a4,.LC4
	lw	a2,0(a4)
	lw	a3,4(a4)
	j	.L24
	.size	scalbn, .-scalbn
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	0
	.word	1129316352
	.align	3
.LC1:
	.word	-1023872167
	.word	27618847
	.align	3
.LC2:
	.word	-2013235812
	.word	2117592124
	.align	3
.LC3:
	.word	-2013235812
	.word	-29891524
	.align	3
.LC4:
	.word	-1023872167
	.word	-2119864801
	.align	3
.LC5:
	.word	0
	.word	1016070144
	.globl	__adddf3
	.globl	__muldf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
