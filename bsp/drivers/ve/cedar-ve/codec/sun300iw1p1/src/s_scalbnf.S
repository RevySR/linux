	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__mulsf3
	.globl	__addsf3
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	1275068416
	.align	2
.LC1:
	.word	228737632
	.align	2
.LC2:
	.word	1900671690
	.align	2
.LC3:
	.word	-246811958
	.align	2
.LC4:
	.word	-1918746016
	.align	2
.LC5:
	.word	855638016
	.text
	.align	1
	.globl	scalbnf
	.type	scalbnf, @function
scalbnf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	bfoz	a4,a0,30,23
	mv	a5,a0
	mv	s1,a1
	bne	a4,zero,.L2
	slli	a2,a0,1
	beq	a2,zero,.L3
	lui	a5,%hi(.LC0)
	lw	a1,%lo(.LC0)(a5)
	call	__mulsf3
	li	a4,-49152
	addi	a4,a4,-848
	mv	a5,a0
	bge	s1,a4,.L4
	lui	a5,%hi(.LC1)
	lw	a1,%lo(.LC1)(a5)
	.align	1
.L26:
	call	__mulsf3
	j	.L27
	.align	1
.L2:
	li	a2,255
	mv	a3,a0
	bne	a4,a2,.L5
	mv	a1,a0
	call	__addsf3
	.align	1
.L27:
	mv	a5,a0
	j	.L3
	.align	1
.L4:
	mv	a3,a0
	bfoz	a0,a0,30,23
	addi	a4,a0,-25
	.align	1
.L5:
	add	a0,s1,a4
	li	a4,254
	ble	a0,a4,.L6
	.align	1
.L29:
	lui	a4,%hi(.LC2)
	lw	a0,%lo(.LC2)(a4)
	bge	a5,zero,.L11
	lui	a5,%hi(.LC3)
	lw	a0,%lo(.LC3)(a5)
	.align	1
.L11:
	lw	a1,%lo(.LC2)(a4)
	j	.L26
	.align	1
.L6:
	ble	a0,zero,.L8
	li	a5,-2139095040
	addi	a5,a5,-1
	and	a5,a3,a5
	slli	a0,a0,23
	or	a5,a5,a0
	.align	1
.L3:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	mv	a0,a5
	addi	sp,sp,16
	jr	ra
	.align	1
.L8:
	li	a4,-24
	bge	a0,a4,.L9
	li	a4,49152
	addi	a4,a4,848
	bgt	s1,a4,.L29
	lui	a4,%hi(.LC1)
	lw	a0,%lo(.LC1)(a4)
	bge	a5,zero,.L12
	lui	a5,%hi(.LC4)
	lw	a0,%lo(.LC4)(a5)
	.align	1
.L12:
	lw	a1,%lo(.LC1)(a4)
	j	.L26
	.align	1
.L9:
	li	a5,-2139095040
	addi	a5,a5,-1
	addi	a0,a0,25
	and	a3,a3,a5
	slli	a0,a0,23
	lui	a5,%hi(.LC5)
	or	a0,a0,a3
	lw	a1,%lo(.LC5)(a5)
	j	.L26
	.size	scalbnf, .-scalbnf
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
