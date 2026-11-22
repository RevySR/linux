	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__extendsftf2
	.globl	__addtf3
	.globl	__addsf3
	.globl	__trunctfsf2
	.globl	__subsf3
	.globl	__mulsf3
	.globl	__divsf3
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
	.text
	.align	1
	.globl	atan2f
	.type	atan2f, @function
atan2f:
	addi	sp,sp,-128
	li	a5,-2147483648
	sw	s0,120(sp)
	sw	s1,116(sp)
	addi	s0,sp,128
	xori	a5,a5,-1
	sw	ra,124(sp)
	sw	s2,112(sp)
	sw	s3,108(sp)
	sw	s4,104(sp)
	sw	s5,100(sp)
	and	a4,a5,a1
	li	a3,2139095040
	mv	s1,a0
	bgt	a4,a3,.L2
	and	a5,a5,a0
	mv	a2,a0
	ble	a5,a3,.L3
	.align	1
.L2:
	addi	a0,s0,-48
	call	__extendsftf2
	lw	a2,-48(s0)
	lw	a3,-44(s0)
	lw	a4,-40(s0)
	lw	a5,-36(s0)
	addi	a1,s0,-80
	addi	a0,s0,-64
	sw	a2,-80(s0)
	addi	a2,s0,-96
	sw	a3,-76(s0)
	sw	a4,-72(s0)
	sw	a5,-68(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	call	__addtf3
	mv	a1,zero
	mv	a0,s1
	call	__addsf3
	mv	a1,a0
	addi	a0,s0,-80
	lw	s5,-64(s0)
	lw	s4,-60(s0)
	lw	s3,-56(s0)
	lw	s2,-52(s0)
	call	__extendsftf2
	lw	a2,-80(s0)
	lw	a3,-76(s0)
	lw	a4,-72(s0)
	lw	a5,-68(s0)
	addi	a0,s0,-96
	sw	a2,-128(s0)
	addi	a1,s0,-112
	addi	a2,s0,-128
	sw	a3,-124(s0)
	sw	a4,-120(s0)
	sw	a5,-116(s0)
	sw	s5,-112(s0)
	sw	s4,-108(s0)
	sw	s3,-104(s0)
	sw	s2,-100(s0)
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
	.align	1
.L36:
	mv	s1,a0
	j	.L4
	.align	1
.L3:
	li	a7,1065353216
	bne	a1,a7,.L5
	call	atanf
	j	.L36
	.align	1
.L5:
	srai	s2,a1,30
	andi	s2,s2,2
	srli	a0,a0,31
	or	s2,s2,a0
	bne	a5,zero,.L6
	beqc	s2,2,.L16
	beqc	s2,3,.L17
	.align	1
.L4:
	lw	ra,124(sp)
	lw	s0,120(sp)
	lw	s2,112(sp)
	lw	s3,108(sp)
	lw	s4,104(sp)
	lw	s5,100(sp)
	mv	a0,s1
	lw	s1,116(sp)
	addi	sp,sp,128
	jr	ra
	.align	1
.L6:
	bne	a4,zero,.L9
	.align	1
.L41:
	lui	a5,%hi(tiny)
	bge	a2,zero,.L10
	lw	a1,%lo(tiny)(a5)
	lui	a5,%hi(.LC3)
	lw	a0,%lo(.LC3)(a5)
	j	.L37
	.align	1
.L10:
	lw	a0,%lo(tiny)(a5)
	lui	a5,%hi(.LC4)
	lw	a1,%lo(.LC4)(a5)
	.align	1
.L39:
	call	__addsf3
	j	.L36
	.align	1
.L9:
	bne	a4,a3,.L11
	bne	a5,a4,.L12
	lui	a5,%hi(tiny)
	beqc	s2,2,.L13
	beqc	s2,3,.L14
	beqc	s2,1,.L15
	lw	a0,%lo(tiny)(a5)
	lui	a5,%hi(.LC5)
	lw	a1,%lo(.LC5)(a5)
	j	.L39
	.align	1
.L15:
	lw	a1,%lo(tiny)(a5)
	lui	a5,%hi(.LC6)
	lw	a0,%lo(.LC6)(a5)
	.align	1
.L37:
	call	__subsf3
	j	.L36
	.align	1
.L13:
	lw	a0,%lo(tiny)(a5)
	lui	a5,%hi(.LC7)
	lw	a1,%lo(.LC7)(a5)
	j	.L39
	.align	1
.L14:
	lw	a1,%lo(tiny)(a5)
	lui	a5,%hi(.LC8)
	lw	a0,%lo(.LC8)(a5)
	j	.L37
	.align	1
.L12:
	beqc	s2,2,.L16
	beqc	s2,3,.L17
	mv	s1,zero
	bnec	s2,1,.L4
	lui	a5,%hi(.LC0)
	lw	s1,%lo(.LC0)(a5)
	j	.L4
	.align	1
.L16:
	lui	a5,%hi(tiny)
	lw	a0,%lo(tiny)(a5)
	lui	a5,%hi(.LC1)
	lw	a1,%lo(.LC1)(a5)
	j	.L39
	.align	1
.L17:
	lui	a5,%hi(tiny)
	lw	a1,%lo(tiny)(a5)
	lui	a5,%hi(.LC2)
	lw	a0,%lo(.LC2)(a5)
	j	.L37
	.align	1
.L11:
	beq	a5,a3,.L41
	sub	a5,a5,a4
	srai	a5,a5,23
	li	a4,26
	ble	a5,a4,.L20
	lui	a5,%hi(pi_lo)
	lw	a0,%lo(pi_lo)(a5)
	lui	a5,%hi(.LC9)
	lw	a1,%lo(.LC9)(a5)
	call	__mulsf3
	lui	a5,%hi(.LC4)
	lw	a1,%lo(.LC4)(a5)
	call	__addsf3
	mv	s1,a0
	bbc	s2,0,.L4
	.align	1
.L21:
	li	a5,-2147483648
	xor	s1,a5,s1
	j	.L4
	.align	1
.L20:
	li	a4,-26
	bge	a5,a4,.L22
	blt	a1,zero,.L27
	.align	1
.L22:
	mv	a0,s1
	call	__divsf3
	bfoz	a0,a0,30,0
	call	atanf
	mv	s1,a0
	.align	1
.L23:
	beqc	s2,1,.L21
	beqc	s2,2,.L24
	beq	s2,zero,.L4
	lui	a5,%hi(pi_lo)
	mv	a0,s1
	lw	a1,%lo(pi_lo)(a5)
	call	__subsf3
	lui	a5,%hi(.LC1)
	lw	a1,%lo(.LC1)(a5)
	j	.L37
	.align	1
.L27:
	mv	s1,zero
	j	.L23
	.align	1
.L24:
	lui	a5,%hi(pi_lo)
	mv	a0,s1
	lw	a1,%lo(pi_lo)(a5)
	call	__subsf3
	lui	a5,%hi(.LC1)
	mv	a1,a0
	lw	a0,%lo(.LC1)(a5)
	j	.L37
	.size	atan2f, .-atan2f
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
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
