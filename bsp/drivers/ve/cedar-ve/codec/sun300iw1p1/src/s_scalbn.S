	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__muldf3
	.globl	__adddf3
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
	.text
	.align	1
	.globl	scalbn
	.type	scalbn, @function
scalbn:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	bfoz	a5,a1,30,20
	mv	s1,a2
	bne	a5,zero,.L2
	bfoz	a5,a1,30,0
	or	a5,a5,a0
	beq	a5,zero,.L3
	lui	a5,%hi(.LC0)
	lw	a2,%lo(.LC0)(a5)
	lw	a3,%lo(.LC0+4)(a5)
	call	__muldf3
	li	a4,-49152
	addi	a4,a4,-848
	bge	s1,a4,.L4
	lui	a4,%hi(.LC1)
	lw	a2,%lo(.LC1)(a4)
	lw	a3,%lo(.LC1+4)(a4)
	.align	1
.L26:
	call	__muldf3
	j	.L3
	.align	1
.L2:
	li	a3,2047
	mv	a4,a1
	bne	a5,a3,.L5
	mv	a2,a0
	mv	a3,a1
	call	__adddf3
	.align	1
.L3:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L4:
	bfoz	a5,a1,30,20
	mv	a4,a1
	addi	a5,a5,-54
	.align	1
.L5:
	add	a5,s1,a5
	li	a3,2046
	ble	a5,a3,.L6
	.align	1
.L29:
	lui	a5,%hi(.LC2)
	lw	a6,%lo(.LC2)(a5)
	lw	a7,%lo(.LC2+4)(a5)
	bge	a1,zero,.L11
	lui	a4,%hi(.LC3)
	lw	a6,%lo(.LC3)(a4)
	lw	a7,%lo(.LC3+4)(a4)
	.align	1
.L11:
	lw	a2,%lo(.LC2)(a5)
	lw	a3,%lo(.LC2+4)(a5)
	.align	1
.L27:
	mv	a0,a6
	mv	a1,a7
	j	.L26
	.align	1
.L6:
	ble	a5,zero,.L8
	li	a1,-2146435072
	addi	a1,a1,-1
	and	a4,a4,a1
	slli	a1,a5,20
	or	a1,a4,a1
	j	.L3
	.align	1
.L8:
	li	a3,-53
	bge	a5,a3,.L9
	li	a5,49152
	addi	a5,a5,848
	bgt	s1,a5,.L29
	lui	a5,%hi(.LC1)
	lw	a6,%lo(.LC1)(a5)
	lw	a7,%lo(.LC1+4)(a5)
	bge	a1,zero,.L12
	lui	a4,%hi(.LC4)
	lw	a6,%lo(.LC4)(a4)
	lw	a7,%lo(.LC4+4)(a4)
	.align	1
.L12:
	lw	a2,%lo(.LC1)(a5)
	lw	a3,%lo(.LC1+4)(a5)
	j	.L27
	.align	1
.L9:
	li	a3,-2146435072
	addi	a3,a3,-1
	addi	a5,a5,54
	slli	a5,a5,20
	and	a4,a4,a3
	or	a6,a5,a4
	lui	a5,%hi(.LC5)
	lw	a2,%lo(.LC5)(a5)
	lw	a3,%lo(.LC5+4)(a5)
	mv	a1,a6
	j	.L26
	.size	scalbn, .-scalbn
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
