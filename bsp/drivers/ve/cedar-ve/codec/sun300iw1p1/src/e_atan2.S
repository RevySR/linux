	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__extenddftf2
	.globl	__addtf3
	.globl	__adddf3
	.globl	__trunctfdf2
	.globl	__subdf3
	.globl	__muldf3
	.globl	__divdf3
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC1:
	.word	1413754136
	.word	1074340347
	.align	3
.LC2:
	.word	1413754136
	.word	-1073143301
	.align	3
.LC3:
	.word	1413754136
	.word	-1074191877
	.align	3
.LC4:
	.word	1413754136
	.word	1073291771
	.align	3
.LC5:
	.word	1413754136
	.word	1072243195
	.align	3
.LC6:
	.word	1413754136
	.word	-1075240453
	.align	3
.LC7:
	.word	2134057426
	.word	1073928572
	.align	3
.LC8:
	.word	2134057426
	.word	-1073555076
	.align	3
.LC9:
	.word	0
	.word	1071644672
	.text
	.align	1
	.globl	atan2
	.type	atan2, @function
atan2:
	li	a5,-2147483648
	neg	a4,a2
	addi	sp,sp,-128
	xori	a5,a5,-1
	or	a4,a4,a2
	sw	s0,120(sp)
	sw	s1,116(sp)
	sw	s2,112(sp)
	addi	s0,sp,128
	mv	s1,a1
	srli	a4,a4,31
	and	a1,a5,a3
	sw	ra,124(sp)
	sw	s3,108(sp)
	sw	s4,104(sp)
	sw	s5,100(sp)
	sw	s6,96(sp)
	mv	s2,a0
	or	a4,a4,a1
	li	a0,2146435072
	bgtu	a4,a0,.L2
	neg	a4,s2
	or	a4,a4,s2
	and	a5,s1,a5
	srli	a4,a4,31
	or	a4,a4,a5
	bleu	a4,a0,.L3
	.align	1
.L2:
	mv	a1,a2
	addi	a0,s0,-48
	mv	a2,a3
	call	__extenddftf2
	lw	a2,-48(s0)
	lw	a4,-40(s0)
	lw	a5,-36(s0)
	lw	a3,-44(s0)
	addi	a1,s0,-80
	addi	a0,s0,-64
	sw	a2,-80(s0)
	addi	a2,s0,-96
	sw	a4,-72(s0)
	sw	a5,-68(s0)
	sw	a3,-76(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	call	__addtf3
	li	a3,0
	li	a2,0
	mv	a0,s2
	mv	a1,s1
	call	__adddf3
	mv	a2,a1
	mv	a1,a0
	addi	a0,s0,-80
	lw	s6,-64(s0)
	lw	s5,-60(s0)
	lw	s4,-56(s0)
	lw	s3,-52(s0)
	call	__extenddftf2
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
	sw	s6,-112(s0)
	sw	s5,-108(s0)
	sw	s4,-104(s0)
	sw	s3,-100(s0)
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
	call	__trunctfdf2
	.align	1
.L37:
	mv	s2,a0
	mv	s1,a1
	j	.L4
	.align	1
.L3:
	li	a4,1072693248
	mv	a6,a3
	bne	a3,a4,.L5
	bne	a2,zero,.L5
	mv	a0,s2
	mv	a1,s1
	call	atan
	j	.L37
	.align	1
.L5:
	srai	s3,a3,30
	srli	a4,s1,31
	andi	s3,s3,2
	or	s3,s3,a4
	or	a4,a5,s2
	bne	a4,zero,.L6
	beqc	s3,2,.L16
	beqc	s3,3,.L17
	.align	1
.L4:
	lw	ra,124(sp)
	lw	s0,120(sp)
	lw	s3,108(sp)
	lw	s4,104(sp)
	lw	s5,100(sp)
	lw	s6,96(sp)
	mv	a0,s2
	mv	a1,s1
	lw	s2,112(sp)
	lw	s1,116(sp)
	addi	sp,sp,128
	jr	ra
	.align	1
.L6:
	or	a4,a1,a2
	bne	a4,zero,.L9
	.align	1
.L41:
	lui	a5,%hi(tiny)
	bge	s1,zero,.L10
	lw	a2,%lo(tiny)(a5)
	lw	a3,%lo(tiny+4)(a5)
	lui	a5,%hi(.LC3)
	lw	a0,%lo(.LC3)(a5)
	lw	a1,%lo(.LC3+4)(a5)
	j	.L36
	.align	1
.L10:
	lw	a0,%lo(tiny)(a5)
	lw	a1,%lo(tiny+4)(a5)
	lui	a5,%hi(.LC4)
	lw	a2,%lo(.LC4)(a5)
	lw	a3,%lo(.LC4+4)(a5)
	.align	1
.L39:
	call	__adddf3
	j	.L37
	.align	1
.L9:
	li	a4,2146435072
	bne	a1,a4,.L11
	bne	a5,a1,.L12
	lui	a5,%hi(tiny)
	beqc	s3,2,.L13
	beqc	s3,3,.L14
	beqc	s3,1,.L15
	lw	a0,%lo(tiny)(a5)
	lw	a1,%lo(tiny+4)(a5)
	lui	a5,%hi(.LC5)
	lw	a2,%lo(.LC5)(a5)
	lw	a3,%lo(.LC5+4)(a5)
	j	.L39
	.align	1
.L15:
	lw	a2,%lo(tiny)(a5)
	lw	a3,%lo(tiny+4)(a5)
	lui	a5,%hi(.LC6)
	lw	a0,%lo(.LC6)(a5)
	lw	a1,%lo(.LC6+4)(a5)
	.align	1
.L36:
	call	__subdf3
	j	.L37
	.align	1
.L13:
	lw	a0,%lo(tiny)(a5)
	lw	a1,%lo(tiny+4)(a5)
	lui	a5,%hi(.LC7)
	lw	a2,%lo(.LC7)(a5)
	lw	a3,%lo(.LC7+4)(a5)
	j	.L39
	.align	1
.L14:
	lw	a2,%lo(tiny)(a5)
	lw	a3,%lo(tiny+4)(a5)
	lui	a5,%hi(.LC8)
	lw	a0,%lo(.LC8)(a5)
	lw	a1,%lo(.LC8+4)(a5)
	j	.L36
	.align	1
.L12:
	beqc	s3,2,.L16
	beqc	s3,3,.L17
	li	s2,0
	li	s1,-2147483648
	beqc	s3,1,.L4
	li	s1,0
	j	.L4
	.align	1
.L16:
	lui	a5,%hi(tiny)
	lw	a0,%lo(tiny)(a5)
	lw	a1,%lo(tiny+4)(a5)
	lui	a5,%hi(.LC1)
	lw	a2,%lo(.LC1)(a5)
	lw	a3,%lo(.LC1+4)(a5)
	j	.L39
	.align	1
.L17:
	lui	a5,%hi(tiny)
	lw	a2,%lo(tiny)(a5)
	lw	a3,%lo(tiny+4)(a5)
	lui	a5,%hi(.LC2)
	lw	a0,%lo(.LC2)(a5)
	lw	a1,%lo(.LC2+4)(a5)
	j	.L36
	.align	1
.L11:
	beq	a5,a4,.L41
	sub	a5,a5,a1
	srai	a5,a5,20
	li	a4,60
	ble	a5,a4,.L20
	lui	a5,%hi(pi_lo)
	lw	a0,%lo(pi_lo)(a5)
	lw	a1,%lo(pi_lo+4)(a5)
	lui	a5,%hi(.LC9)
	lw	a2,%lo(.LC9)(a5)
	lw	a3,%lo(.LC9+4)(a5)
	call	__muldf3
	lui	a5,%hi(.LC4)
	lw	a2,%lo(.LC4)(a5)
	lw	a3,%lo(.LC4+4)(a5)
	call	__adddf3
	mv	s2,a0
	mv	s1,a1
	bbc	s3,0,.L4
	.align	1
.L21:
	li	a5,-2147483648
	xor	s1,a5,s1
	j	.L4
	.align	1
.L20:
	bge	a6,zero,.L22
	li	a4,-60
	blt	a5,a4,.L27
	.align	1
.L22:
	mv	a0,s2
	mv	a1,s1
	call	__divdf3
	bfoz	a5,a1,30,0
	mv	a1,a5
	call	atan
	mv	s2,a0
	mv	s1,a1
	.align	1
.L23:
	beqc	s3,1,.L21
	beqc	s3,2,.L24
	beq	s3,zero,.L4
	lui	a5,%hi(pi_lo)
	lw	a2,%lo(pi_lo)(a5)
	lw	a3,%lo(pi_lo+4)(a5)
	mv	a0,s2
	mv	a1,s1
	call	__subdf3
	lui	a5,%hi(.LC1)
	lw	a2,%lo(.LC1)(a5)
	lw	a3,%lo(.LC1+4)(a5)
	j	.L36
	.align	1
.L27:
	li	s2,0
	li	s1,0
	j	.L23
	.align	1
.L24:
	lui	a5,%hi(pi_lo)
	lw	a2,%lo(pi_lo)(a5)
	lw	a3,%lo(pi_lo+4)(a5)
	mv	a0,s2
	mv	a1,s1
	call	__subdf3
	lui	a5,%hi(.LC1)
	mv	a2,a0
	mv	a3,a1
	lw	a0,%lo(.LC1)(a5)
	lw	a1,%lo(.LC1+4)(a5)
	j	.L36
	.size	atan2, .-atan2
	.section	.sdata,"aw"
	.align	3
	.type	pi_lo, @object
	.size	pi_lo, 8
pi_lo:
	.word	856972295
	.word	1017226790
	.type	tiny, @object
	.size	tiny, 8
tiny:
	.word	-1023872167
	.word	27618847
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
