	.option nopic
	.text
	.align	1
	.globl	atanf
	.type	atanf, @function
atanf:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	slli	s2,a0,1
	srli	s2,s2,1
	li	a5,1283457024
	mv	s1,a0
	bltu	s2,a5,.L2
	li	a5,2139095040
	bgtu	s2,a5,.L16
	ble	a0,zero,.L5
	lw	a1,.LC3
	lw	a0,.LANCHOR0+12
	call	__addsf3
.L1:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L2:
	li	a5,1054867456
	bgeu	s2,a5,.L6
	li	a5,964689920
	bgeu	s2,a5,.L7
	lw	a1,.LC9
	call	__addsf3
	lw	a1,.LC10
	call	__gtsf2
	mv	a5,a0
	mv	a0,s1
	bgt	a5,zero,.L1
.L7:
	mv	a1,s1
	mv	a0,s1
	sw	s3,12(sp)
	call	__mulsf3
	mv	a1,a0
	mv	s3,a0
	call	__mulsf3
	lw	a1,.LC14
	mv	s2,a0
	call	__mulsf3
	lw	a1,.LC15
	call	__addsf3
	mv	a1,s2
	call	__mulsf3
	lw	a1,.LC16
	call	__addsf3
	mv	a1,s3
	call	__mulsf3
	lw	a1,.LC17
	mv	s3,a0
	mv	a0,s2
	call	__mulsf3
	lw	a1,.LC18
	call	__subsf3
	mv	a1,s2
	call	__mulsf3
	mv	a1,a0
	mv	a0,s3
	call	__addsf3
	mv	a1,s1
	call	__mulsf3
	mv	a1,a0
	mv	a0,s1
	call	__subsf3
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s3,12(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L6:
	sw	s4,8(sp)
	sw	s3,12(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	li	a5,1066926080
	mv	s4,a0
	bgeu	s2,a5,.L8
	li	a5,1060110336
	bgeu	s2,a5,.L9
	mv	a1,s2
	mv	a0,s2
	call	__addsf3
	lw	a1,.LC10
	call	__subsf3
	lw	a1,.LC11
	mv	s1,a0
	mv	a0,s2
	call	__addsf3
	mv	a1,a0
	mv	a0,s1
	call	__divsf3
	lw	s6,.LC0
	lw	s5,.LC1
	mv	s1,a0
.L10:
	mv	a1,s1
	mv	a0,s1
	call	__mulsf3
	mv	a1,a0
	mv	s3,a0
	call	__mulsf3
	lw	a1,.LC14
	mv	s2,a0
	call	__mulsf3
	lw	a1,.LC15
	call	__addsf3
	mv	a1,s2
	call	__mulsf3
	lw	a1,.LC16
	call	__addsf3
	mv	a1,s3
	call	__mulsf3
	lw	a1,.LC17
	mv	s3,a0
	mv	a0,s2
	call	__mulsf3
	lw	a1,.LC18
	call	__subsf3
	mv	a1,s2
	call	__mulsf3
	mv	a1,a0
	mv	a0,s3
	call	__addsf3
	mv	a1,s1
	call	__mulsf3
	mv	a1,s6
	call	__subsf3
	mv	a1,s1
	call	__subsf3
	mv	a1,a0
	mv	a0,s5
	call	__subsf3
	blt	s4,zero,.L12
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L16:
	mv	a1,a0
	call	__addsf3
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L5:
	lw	a1,.LANCHOR0+12
	lw	a0,.LC8
	call	__subsf3
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L8:
	li	a5,1075576832
	bgeu	s2,a5,.L11
	lw	a1,.LC12
	mv	a0,s2
	call	__subsf3
	lw	a1,.LC12
	mv	s1,a0
	mv	a0,s2
	call	__mulsf3
	lw	a1,.LC10
	call	__addsf3
	mv	a1,a0
	mv	a0,s1
	call	__divsf3
	mv	s1,a0
	lw	s6,.LC4
	lw	s5,.LC5
	j	.L10
.L12:
	lw	ra,28(sp)
	lw	s0,24(sp)
	li	a5,-2147483648
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	xor	a0,a5,a0
	addi	sp,sp,32
	jr	ra
.L9:
	lw	a1,.LC10
	mv	a0,s2
	call	__subsf3
	lw	a1,.LC10
	mv	s1,a0
	mv	a0,s2
	call	__addsf3
	mv	a1,a0
	mv	a0,s1
	call	__divsf3
	mv	s1,a0
	lw	s6,.LC6
	lw	s5,.LC7
	j	.L10
.L11:
	lw	a0,.LC13
	mv	a1,s2
	call	__divsf3
	mv	s1,a0
	lw	s6,.LC2
	lw	s5,.LC3
	j	.L10
	.size	atanf, .-atanf
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	833369961
	.align	2
.LC1:
	.word	1055744824
	.align	2
.LC2:
	.word	866263400
	.align	2
.LC3:
	.word	1070141402
	.align	2
.LC4:
	.word	856952756
	.align	2
.LC5:
	.word	1065064542
	.align	2
.LC6:
	.word	857874792
	.align	2
.LC7:
	.word	1061752794
	.align	2
.LC8:
	.word	-1077342246
	.align	2
.LC9:
	.word	1900671690
	.align	2
.LC10:
	.word	1065353216
	.align	2
.LC11:
	.word	1073741824
	.align	2
.LC12:
	.word	1069547520
	.align	2
.LC13:
	.word	-1082130432
	.align	2
.LC14:
	.word	1031580709
	.align	2
.LC15:
	.word	1041364237
	.align	2
.LC16:
	.word	1051372201
	.align	2
.LC17:
	.word	-1109781945
	.align	2
.LC18:
	.word	1045219992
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
	.globl	__mulsf3
	.globl	__divsf3
	.globl	__gtsf2
	.globl	__subsf3
	.globl	__addsf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
