	.option nopic
	.text
	.align	1
	.globl	atan2f
	.type	atan2f, @function
atan2f:
	addi	sp,sp,-128
	li	a5,-2147483648
	sw	s0,120(sp)
	sw	s1,116(sp)
	sw	ra,124(sp)
	addi	s0,sp,128
	addi	a5,a5,-1
	and	a3,a5,a1
	li	a4,2139095040
	mv	s1,a0
	bgtu	a3,a4,.L2
	and	a5,a5,a0
	mv	a7,a0
	bgtu	a5,a4,.L2
	li	a6,1065353216
	beq	a1,a6,.L38
	sw	s2,112(sp)
	srai	s2,a1,30
	andi	s2,s2,2
	srli	a0,a0,31
	or	s2,s2,a0
	beq	a5,zero,.L39
	beq	a3,zero,.L36
	beq	a3,a4,.L40
	beq	a5,a4,.L36
	sub	a5,a5,a3
	srai	a5,a5,23
	li	a4,26
	bgt	a5,a4,.L41
	li	a4,-26
	bge	a5,a4,.L22
	mv	a0,zero
	blt	a1,zero,.L23
.L22:
	mv	a0,s1
	call	__divsf3
	slli	a0,a0,1
	srli	a0,a0,1
	call	atanf
.L23:
	li	a5,1
	beq	s2,a5,.L21
	li	a5,2
	bne	s2,a5,.L42
	lw	a1,pi_lo
	call	__subsf3
	mv	a1,a0
	lw	a0,.LC1
	call	__subsf3
	lw	s2,112(sp)
	j	.L1
.L2:
	addi	a0,s0,-48
	sw	s2,112(sp)
	sw	s3,108(sp)
	sw	s4,104(sp)
	call	__extendsftf2
	lw	a2,-48(s0)
	lw	a3,-44(s0)
	lw	a4,-40(s0)
	lw	a5,-36(s0)
	sw	a2,-80(s0)
	addi	a1,s0,-80
	addi	a2,s0,-96
	addi	a0,s0,-64
	sw	a3,-76(s0)
	sw	a4,-72(s0)
	sw	a5,-68(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	call	__addtf3
	mv	a0,s1
	mv	a1,zero
	call	__addsf3
	mv	a1,a0
	addi	a0,s0,-80
	lw	s4,-64(s0)
	lw	s3,-60(s0)
	lw	s2,-56(s0)
	lw	s1,-52(s0)
	call	__extendsftf2
	lw	a2,-80(s0)
	lw	a3,-76(s0)
	lw	a4,-72(s0)
	lw	a5,-68(s0)
	addi	a0,s0,-96
	sw	a2,-128(s0)
	addi	a1,s0,-112
	addi	a2,s0,-128
	sw	s4,-112(s0)
	sw	s3,-108(s0)
	sw	s2,-104(s0)
	sw	a3,-124(s0)
	sw	a4,-120(s0)
	sw	a5,-116(s0)
	sw	s1,-100(s0)
	call	__addtf3
	lw	a2,-96(s0)
	lw	a3,-92(s0)
	lw	a4,-88(s0)
	lw	a5,-84(s0)
	addi	a0,s0,-112
	sw	a2,-112(s0)
	sw	a3,-108(s0)
	sw	a4,-104(s0)
	sw	a5,-100(s0)
	call	__trunctfsf2
	lw	s2,112(sp)
	lw	s3,108(sp)
	lw	s4,104(sp)
.L1:
	lw	ra,124(sp)
	lw	s0,120(sp)
	lw	s1,116(sp)
	addi	sp,sp,128
	jr	ra
.L39:
	li	a5,2
	beq	s2,a5,.L16
	li	a5,3
	beq	s2,a5,.L17
	lw	s2,112(sp)
	mv	a0,s1
	j	.L1
.L38:
	call	atanf
	j	.L1
.L36:
	blt	a7,zero,.L43
	lw	a1,.LC4
	lw	a0,tiny
	call	__addsf3
	lw	s2,112(sp)
	j	.L1
.L17:
	lw	a1,tiny
	lw	a0,.LC2
	call	__subsf3
	lw	s2,112(sp)
	j	.L1
.L16:
	lw	a1,.LC1
	lw	a0,tiny
	call	__addsf3
	lw	s2,112(sp)
	j	.L1
.L43:
	lw	a1,tiny
	lw	a0,.LC3
	call	__subsf3
	lw	s2,112(sp)
	j	.L1
.L41:
	lw	a1,.LC9
	lw	a0,pi_lo
	andi	s2,s2,1
	call	__mulsf3
	lw	a1,.LC4
	call	__addsf3
	bne	s2,zero,.L21
.L33:
	lw	s2,112(sp)
	j	.L1
.L21:
	li	a5,-2147483648
	lw	s2,112(sp)
	xor	a0,a5,a0
	j	.L1
.L40:
	beq	a5,a3,.L44
	li	a5,2
	beq	s2,a5,.L16
	li	a5,3
	beq	s2,a5,.L17
	li	a5,1
	beq	s2,a5,.L26
	lw	s2,112(sp)
	mv	a0,zero
	j	.L1
.L42:
	beq	s2,zero,.L33
	lw	a1,pi_lo
	call	__subsf3
	lw	a1,.LC1
	call	__subsf3
	lw	s2,112(sp)
	j	.L1
.L44:
	li	a5,2
	beq	s2,a5,.L13
	li	a5,3
	beq	s2,a5,.L14
	li	a5,1
	beq	s2,a5,.L15
	lw	a1,.LC5
	lw	a0,tiny
	call	__addsf3
	lw	s2,112(sp)
	j	.L1
.L26:
	lw	a0,.LC0
	lw	s2,112(sp)
	j	.L1
.L15:
	lw	a1,tiny
	lw	a0,.LC6
	call	__subsf3
	lw	s2,112(sp)
	j	.L1
.L14:
	lw	a1,tiny
	lw	a0,.LC8
	call	__subsf3
	lw	s2,112(sp)
	j	.L1
.L13:
	lw	a1,.LC7
	lw	a0,tiny
	call	__addsf3
	lw	s2,112(sp)
	j	.L1
	.size	atan2f, .-atan2f
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	-2147483648
	.align	2
.LC1:
	.word	1078530011
	.align	2
.LC2:
	.word	-1068953637
	.align	2
.LC3:
	.word	-1077342245
	.align	2
.LC4:
	.word	1070141403
	.align	2
.LC5:
	.word	1061752795
	.align	2
.LC6:
	.word	-1085730853
	.align	2
.LC7:
	.word	1075235812
	.align	2
.LC8:
	.word	-1072247836
	.align	2
.LC9:
	.word	1056964608
	.section	.sdata,"aw"
	.align	2
	.type	pi_lo, @object
	.size	pi_lo, 4
pi_lo:
	.word	-1279541970
	.type	tiny, @object
	.size	tiny, 4
tiny:
	.word	228737632
	.globl	__divsf3
	.globl	__mulsf3
	.globl	__subsf3
	.globl	__trunctfsf2
	.globl	__addsf3
	.globl	__addtf3
	.globl	__extendsftf2
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
