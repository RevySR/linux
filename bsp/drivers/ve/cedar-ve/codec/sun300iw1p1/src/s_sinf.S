	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__fixsfsi
	.globl	__extendsfdf2
	.globl	__subdf3
	.globl	__adddf3
	.globl	__subsf3
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	1413754136
	.word	-1073143301
	.align	3
.LC1:
	.word	1413754136
	.word	1074340347
	.align	3
.LC2:
	.word	1413754136
	.word	-1072094725
	.align	3
.LC3:
	.word	1413754136
	.word	1075388923
	.align	3
.LC4:
	.word	1413754136
	.word	1073291771
	.align	3
.LC5:
	.word	2134057426
	.word	1074977148
	.text
	.align	1
	.globl	sinf
	.type	sinf, @function
sinf:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	li	a5,1061752832
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	bfoz	s1,a0,30,0
	addi	a5,a5,-38
	mv	a1,a0
	bgt	s1,a5,.L2
	li	a5,964689920
	bge	s1,a5,.L3
	sw	a0,-52(s0)
	call	__fixsfsi
	lw	a1,-52(s0)
	beq	a0,zero,.L4
	.align	1
.L3:
	mv	a0,a1
	call	__extendsfdf2
	.align	1
.L25:
	call	__kernel_sindf
	j	.L23
	.align	1
.L2:
	li	a5,1081823232
	addi	a5,a5,977
	mv	s3,a0
	li	s2,-2147483648
	bgt	s1,a5,.L5
	call	__extendsfdf2
	li	a5,1075236864
	addi	a5,a5,-1053
	mv	a2,a0
	mv	a3,a1
	bgt	s1,a5,.L6
	lui	a5,%hi(.LC4)
	lw	a2,%lo(.LC4)(a5)
	lw	a3,%lo(.LC4+4)(a5)
	ble	s3,zero,.L7
	call	__subdf3
	.align	1
.L24:
	call	__kernel_cosdf
	.align	1
.L23:
	mv	a1,a0
	.align	1
.L4:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	mv	a0,a1
	addi	sp,sp,64
	jr	ra
	.align	1
.L7:
	call	__adddf3
	.align	1
.L16:
	call	__kernel_cosdf
	xor	a1,s2,a0
	j	.L4
	.align	1
.L6:
	ble	s3,zero,.L17
	lui	a5,%hi(.LC1)
	lw	a0,%lo(.LC1)(a5)
	lw	a1,%lo(.LC1+4)(a5)
	.align	1
.L8:
	call	__subdf3
	j	.L25
	.align	1
.L17:
	lui	a5,%hi(.LC0)
	lw	a0,%lo(.LC0)(a5)
	lw	a1,%lo(.LC0+4)(a5)
	j	.L8
	.align	1
.L5:
	li	a5,1088565248
	addi	a5,a5,469
	bgt	s1,a5,.L9
	call	__extendsfdf2
	li	a5,1085272064
	addi	a5,a5,-545
	mv	a2,a0
	mv	a3,a1
	bgt	s1,a5,.L10
	lui	a5,%hi(.LC5)
	lw	a2,%lo(.LC5)(a5)
	lw	a3,%lo(.LC5+4)(a5)
	ble	s3,zero,.L11
	call	__subdf3
	j	.L16
	.align	1
.L11:
	call	__adddf3
	j	.L24
	.align	1
.L10:
	bgt	s3,zero,.L18
	lui	a5,%hi(.LC3)
	lw	a0,%lo(.LC3)(a5)
	lw	a1,%lo(.LC3+4)(a5)
	.align	1
.L12:
	call	__adddf3
	j	.L25
	.align	1
.L18:
	lui	a5,%hi(.LC2)
	lw	a0,%lo(.LC2)(a5)
	lw	a1,%lo(.LC2+4)(a5)
	j	.L12
	.align	1
.L9:
	li	a5,2139095040
	blt	s1,a5,.L13
	call	__subsf3
	j	.L23
	.align	1
.L13:
	addi	a1,s0,-40
	call	__ieee754_rem_pio2f
	andi	a5,a0,3
	beqc	a5,1,.L14
	beqc	a5,2,.L15
	lw	a0,-40(s0)
	lw	a1,-36(s0)
	bne	a5,zero,.L16
	j	.L25
	.align	1
.L14:
	lw	a0,-40(s0)
	lw	a1,-36(s0)
	j	.L24
	.align	1
.L15:
	lw	a5,-36(s0)
	lw	a4,-40(s0)
	xor	a5,a5,s2
	mv	a0,a4
	mv	a1,a5
	j	.L25
	.size	sinf, .-sinf
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
