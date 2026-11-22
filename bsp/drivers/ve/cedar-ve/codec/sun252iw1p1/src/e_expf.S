	.option nopic
	.text
	.align	1
	.globl	expf
	.type	expf, @function
expf:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	slli	a5,a0,1
	li	a4,1118924800
	srli	a5,a5,1
	addi	a4,a4,535
	mv	s1,a0
	srli	s2,a0,31
	bleu	a5,a4,.L2
	li	a4,2139095040
	bgtu	a5,a4,.L33
	beq	a5,a4,.L34
	lw	a1,.LC0
	call	__gtsf2
	bgt	a0,zero,.L35
	lw	a1,.LC1
	mv	a0,s1
	call	__ltsf2
	blt	a0,zero,.L36
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
.L8:
	lw	a1,.LC6
	mv	a0,s1
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	call	__mulsf3
	slli	s2,s2,2
	lla	a5,halF
	add	a5,a5,s2
	lw	a1,0(a5)
	call	__addsf3
	call	__fixsfsi
	mv	s3,a0
	call	__floatsisf
	lw	a1,.LC7
	mv	s2,a0
	call	__mulsf3
	mv	a1,a0
	mv	a0,s1
	call	__subsf3
	lw	a1,.LC8
	mv	s6,a0
	mv	a0,s2
	call	__mulsf3
	mv	s7,a0
	mv	a1,s7
	mv	a0,s6
	call	__subsf3
	mv	a1,a0
	mv	s1,a0
	call	__mulsf3
	lw	a1,.LC2
	mv	s2,a0
	call	__mulsf3
	lw	a1,.LC3
	call	__addsf3
	mv	a1,s2
	call	__mulsf3
	mv	a1,a0
	mv	a0,s1
	call	__subsf3
	mv	a1,s1
	mv	s5,a0
	mv	s4,a0
	call	__mulsf3
	li	a5,-125
	mv	s8,a0
	bge	s3,a5,.L37
	lw	a0,.LC4
	mv	a1,s5
	addi	s3,s3,100
	call	__subsf3
	mv	a1,a0
	mv	a0,s8
	call	__divsf3
	mv	a1,a0
	mv	a0,s7
	call	__subsf3
	mv	a1,s6
	call	__subsf3
	mv	a1,a0
	lw	a0,.LC5
	lw	s1,twom100
	slli	s3,s3,23
	call	__subsf3
	li	a1,1065353216
	add	a1,s3,a1
	call	__mulsf3
	mv	a1,s1
.L31:
	call	__mulsf3
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
.L1:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L2:
	li	a4,1051815936
	addi	a4,a4,536
	bgtu	a5,a4,.L38
	li	a4,956301312
	bgeu	a5,a4,.L14
	lw	a0,huge
	mv	a1,s1
	call	__addsf3
	lw	s2,.LC5
	mv	a1,s2
	call	__gtsf2
	ble	a0,zero,.L14
	mv	a1,s2
	mv	a0,s1
	call	__addsf3
	j	.L1
.L14:
	mv	a1,s1
	mv	a0,s1
	sw	s4,24(sp)
	call	__mulsf3
	lw	a1,.LC2
	mv	s2,a0
	call	__mulsf3
	lw	a1,.LC3
	call	__addsf3
	mv	a1,s2
	call	__mulsf3
	mv	a1,a0
	mv	a0,s1
	call	__subsf3
	mv	s4,a0
.L16:
	mv	a1,s1
	mv	a0,s4
	call	__mulsf3
	lw	a1,.LC4
	mv	s2,a0
	mv	a0,s4
	call	__subsf3
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	mv	a1,s1
	call	__subsf3
	mv	a1,a0
	lw	a0,.LC5
	call	__subsf3
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s4,24(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L38:
	li	a4,1065684992
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	addi	a4,a4,1425
	bgtu	a5,a4,.L8
	slli	s3,s2,2
	lla	a5,ln2HI
	add	a5,a5,s3
	lw	a1,0(a5)
	neg	s2,s2
	ori	s2,s2,1
	call	__subsf3
	lla	a5,ln2LO
	add	a5,a5,s3
	lw	s5,0(a5)
	mv	s1,a0
	slli	s2,s2,23
	mv	a1,s5
	call	__subsf3
	mv	a1,a0
	mv	s4,a0
	call	__mulsf3
	lw	a1,.LC2
	li	a5,1065353216
	add	s2,s2,a5
	mv	s3,a0
	call	__mulsf3
	lw	a1,.LC3
	call	__addsf3
	mv	a1,s3
	call	__mulsf3
	mv	a1,a0
	mv	a0,s4
	call	__subsf3
	mv	a1,s4
	mv	s4,a0
	call	__mulsf3
	mv	s3,a0
	lw	a0,.LC4
	mv	a1,s4
	call	__subsf3
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	mv	a1,a0
	mv	a0,s5
	call	__subsf3
	mv	a1,s1
	call	__subsf3
	mv	a1,a0
	lw	a0,.LC5
	call	__subsf3
	mv	a1,a0
.L11:
	mv	a0,s2
	call	__mulsf3
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L33:
	mv	a1,a0
	call	__addsf3
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L35:
	lla	a5,huge
	lw	a0,0(a5)
	lw	a1,0(a5)
	call	__mulsf3
	j	.L1
.L34:
	mv	a0,zero
	bne	s2,zero,.L1
	mv	a0,s1
	j	.L1
.L36:
	lla	a5,twom100
	lw	a0,0(a5)
	lw	a1,0(a5)
	call	__mulsf3
	j	.L1
.L37:
	slli	s2,s3,23
	li	a5,1065353216
	add	s2,s2,a5
	beq	s3,zero,.L39
	lw	a0,.LC4
	mv	a1,s5
	call	__subsf3
	mv	a1,a0
	mv	a0,s8
	call	__divsf3
	mv	a1,a0
	mv	a0,s7
	call	__subsf3
	mv	a1,s6
	call	__subsf3
	mv	a1,a0
	lw	a0,.LC5
	call	__subsf3
	li	a4,128
	mv	a5,a0
	mv	a1,a0
	bne	s3,a4,.L40
	mv	a1,a5
	call	__addsf3
	lw	a1,.LC9
	j	.L31
.L40:
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	j	.L11
.L39:
	lw	s3,28(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	j	.L16
	.size	expf, .-expf
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	1118925184
	.align	2
.LC1:
	.word	-1026559563
	.align	2
.LC2:
	.word	-1154133483
	.align	2
.LC3:
	.word	1042983567
	.align	2
.LC4:
	.word	1073741824
	.align	2
.LC5:
	.word	1065353216
	.align	2
.LC6:
	.word	1069066811
	.align	2
.LC7:
	.word	1060205056
	.align	2
.LC8:
	.word	901758606
	.align	2
.LC9:
	.word	2130706432
	.section	.sdata,"aw"
	.align	2
	.type	twom100, @object
	.size	twom100, 4
twom100:
	.word	226492416
	.type	huge, @object
	.size	huge, 4
huge:
	.word	1900671690
	.section	.srodata,"a"
	.align	2
	.type	ln2LO, @object
	.size	ln2LO, 8
ln2LO:
	.word	901758606
	.word	-1245725042
	.type	ln2HI, @object
	.size	ln2HI, 8
ln2HI:
	.word	1060205056
	.word	-1087278592
	.type	halF, @object
	.size	halF, 8
halF:
	.word	1056964608
	.word	-1090519040
	.globl	__floatsisf
	.globl	__fixsfsi
	.globl	__divsf3
	.globl	__subsf3
	.globl	__ltsf2
	.globl	__mulsf3
	.globl	__gtsf2
	.globl	__addsf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
