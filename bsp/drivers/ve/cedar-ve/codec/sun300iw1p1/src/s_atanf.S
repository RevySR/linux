	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__addsf3
	.globl	__subsf3
	.globl	__gtsf2
	.globl	__divsf3
	.globl	__mulsf3
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	1070141402
	.align	2
.LC1:
	.word	-1077342246
	.align	2
.LC2:
	.word	1900671690
	.align	2
.LC3:
	.word	1065353216
	.align	2
.LC4:
	.word	1073741824
	.align	2
.LC5:
	.word	1069547520
	.align	2
.LC6:
	.word	-1082130432
	.align	2
.LC7:
	.word	1031580709
	.align	2
.LC8:
	.word	1041364237
	.align	2
.LC9:
	.word	1051372201
	.align	2
.LC10:
	.word	-1109781945
	.align	2
.LC11:
	.word	1045219992
	.text
	.align	1
	.globl	atanf
	.type	atanf, @function
atanf:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	sw	s3,12(sp)
	sw	s5,4(sp)
	bfoz	s2,a0,30,0
	li	a5,1283457024
	mv	s1,a0
	mv	s4,a0
	blt	s2,a5,.L2
	li	a5,2139095040
	mv	a1,a0
	bgt	s2,a5,.L14
	lui	a5,%hi(.LANCHOR0)
	addi	a5,a5,%lo(.LANCHOR0)
	ble	a0,zero,.L5
	lw	a0,12(a5)
	lui	a5,%hi(.LC0)
	lw	a1,%lo(.LC0)(a5)
	.align	1
.L14:
	call	__addsf3
	.align	1
.L15:
	mv	s1,a0
	.align	1
.L4:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L5:
	lw	a1,12(a5)
	lui	a5,%hi(.LC1)
	lw	a0,%lo(.LC1)(a5)
	.align	1
.L16:
	call	__subsf3
	j	.L15
	.align	1
.L2:
	li	a5,1054867456
	bge	s2,a5,.L6
	li	a5,964689920
	bge	s2,a5,.L12
	lui	a5,%hi(.LC2)
	lw	a1,%lo(.LC2)(a5)
	call	__addsf3
	lui	a5,%hi(.LC3)
	lw	a1,%lo(.LC3)(a5)
	call	__gtsf2
	bgt	a0,zero,.L4
	.align	1
.L12:
	li	s2,-1
	j	.L7
	.align	1
.L6:
	li	a5,1066926080
	bge	s2,a5,.L8
	li	a5,1060110336
	lui	s1,%hi(.LC3)
	bge	s2,a5,.L9
	mv	a1,s2
	mv	a0,s2
	call	__addsf3
	lw	a1,%lo(.LC3)(s1)
	call	__subsf3
	lui	a5,%hi(.LC4)
	mv	s1,a0
	mv	a0,s2
	lw	a1,%lo(.LC4)(a5)
	call	__addsf3
	mv	a1,a0
	mv	a0,s1
	call	__divsf3
	li	s2,0
	mv	s1,a0
	.align	1
.L7:
	mv	a1,s1
	mv	a0,s1
	call	__mulsf3
	mv	a1,a0
	mv	s5,a0
	call	__mulsf3
	lui	a5,%hi(.LC7)
	mv	s3,a0
	lw	a1,%lo(.LC7)(a5)
	call	__mulsf3
	lui	a5,%hi(.LC8)
	lw	a1,%lo(.LC8)(a5)
	call	__addsf3
	mv	a1,s3
	call	__mulsf3
	lui	a5,%hi(.LC9)
	lw	a1,%lo(.LC9)(a5)
	call	__addsf3
	mv	a1,s5
	call	__mulsf3
	lui	a5,%hi(.LC10)
	mv	s5,a0
	mv	a0,s3
	lw	a1,%lo(.LC10)(a5)
	call	__mulsf3
	lui	a5,%hi(.LC11)
	lw	a1,%lo(.LC11)(a5)
	call	__subsf3
	mv	a1,s3
	call	__mulsf3
	mv	a1,a0
	mv	a0,s5
	call	__addsf3
	mv	a1,s1
	call	__mulsf3
	li	a5,-1
	mv	a1,a0
	bne	s2,a5,.L11
	mv	a0,s1
	j	.L16
	.align	1
.L9:
	mv	a0,s2
	lw	a1,%lo(.LC3)(s1)
	call	__subsf3
	mv	s3,a0
	mv	a0,s2
	lw	a1,%lo(.LC3)(s1)
	call	__addsf3
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	li	s2,1
	mv	s1,a0
	j	.L7
	.align	1
.L8:
	li	a5,1075576832
	bge	s2,a5,.L10
	lui	s1,%hi(.LC5)
	mv	a0,s2
	lw	a1,%lo(.LC5)(s1)
	call	__subsf3
	mv	s3,a0
	mv	a0,s2
	lw	a1,%lo(.LC5)(s1)
	call	__mulsf3
	lui	a5,%hi(.LC3)
	lw	a1,%lo(.LC3)(a5)
	call	__addsf3
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	li	s2,2
	mv	s1,a0
	j	.L7
	.align	1
.L10:
	mv	a1,s2
	lui	a5,%hi(.LC6)
	lw	a0,%lo(.LC6)(a5)
	li	s2,3
	call	__divsf3
	mv	s1,a0
	j	.L7
	.align	1
.L11:
	lui	a5,%hi(.LANCHOR0)
	addi	a5,a5,%lo(.LANCHOR0)
	lea.w	s2,a5,s2
	lw	a1,0(s2)
	call	__subsf3
	mv	a1,s1
	call	__subsf3
	mv	a1,a0
	lw	a0,16(s2)
	call	__subsf3
	mv	s1,a0
	bge	s4,zero,.L4
	li	a5,-2147483648
	xor	s1,a5,a0
	j	.L4
	.size	atanf, .-atanf
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	atanlo, @object
	.size	atanlo, 16
atanlo:
	.word	833369961
	.word	857874792
	.word	856952756
	.word	866263400
	.type	atanhi, @object
	.size	atanhi, 16
atanhi:
	.word	1055744824
	.word	1061752794
	.word	1065064542
	.word	1070141402
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
