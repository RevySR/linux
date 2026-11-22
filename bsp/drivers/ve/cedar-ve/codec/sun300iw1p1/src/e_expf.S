	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__addsf3
	.globl	__gtsf2
	.globl	__mulsf3
	.globl	__ltsf2
	.globl	__subsf3
	.globl	__fixsfsi
	.globl	__floatsisf
	.globl	__divsf3
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	1118925184
	.align	2
.LC1:
	.word	-1026559563
	.align	2
.LC2:
	.word	1069066811
	.align	2
.LC3:
	.word	1060205056
	.align	2
.LC4:
	.word	901758606
	.align	2
.LC5:
	.word	1065353216
	.align	2
.LC6:
	.word	-1154133483
	.align	2
.LC7:
	.word	1042983567
	.align	2
.LC8:
	.word	1073741824
	.align	2
.LC9:
	.word	2130706432
	.text
	.align	1
	.globl	expf
	.type	expf, @function
expf:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	addi	s0,sp,48
	li	a4,1118924800
	sw	ra,44(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	sw	s8,8(sp)
	bfoz	a5,a0,30,0
	addi	a4,a4,535
	mv	s1,a0
	srli	s2,a0,31
	bleu	a5,a4,.L2
	li	a4,2139095040
	mv	a1,a0
	bgtu	a5,a4,.L33
	bne	a5,a4,.L5
	beq	s2,zero,.L4
	mv	s1,zero
	.align	1
.L4:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	mv	a0,s1
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L5:
	lui	a5,%hi(.LC0)
	lw	a1,%lo(.LC0)(a5)
	call	__gtsf2
	ble	a0,zero,.L27
	lui	a5,%hi(huge)
	lw	a0,%lo(huge)(a5)
	lw	a1,%lo(huge)(a5)
	.align	1
.L32:
	call	__mulsf3
	j	.L31
	.align	1
.L27:
	lui	a5,%hi(.LC1)
	mv	a0,s1
	lw	a1,%lo(.LC1)(a5)
	call	__ltsf2
	bge	a0,zero,.L8
	lui	a5,%hi(twom100)
	lw	a0,%lo(twom100)(a5)
	lw	a1,%lo(twom100)(a5)
	j	.L32
	.align	1
.L2:
	li	a4,1051815936
	addi	a4,a4,536
	bleu	a5,a4,.L10
	li	a4,1065684992
	addi	a4,a4,1425
	bgtu	a5,a4,.L8
	lui	a4,%hi(ln2HI)
	addi	a4,a4,%lo(ln2HI)
	lea.w	a4,a4,s2
	lw	a1,0(a4)
	call	__subsf3
	lui	a5,%hi(ln2LO)
	slli	s1,s2,2
	addi	a5,a5,%lo(ln2LO)
	add	a5,a5,s1
	lw	s5,0(a5)
	li	a5,-2
	mul	s2,s2,a5
	mv	s4,a0
	addi	s2,s2,1
	.align	1
.L11:
	mv	a1,s5
	mv	a0,s4
	call	__subsf3
	mv	s1,a0
	.align	1
.L12:
	mv	a1,s1
	mv	a0,s1
	call	__mulsf3
	li	a5,-125
	mv	s6,a0
	slli	s3,s2,23
	bge	s2,a5,.L30
	addi	s3,s2,100
	slli	s3,s3,23
	.align	1
.L30:
	li	a5,1065353216
	mv	a0,s6
	add	s3,s3,a5
	lui	a5,%hi(.LC6)
	lw	a1,%lo(.LC6)(a5)
	call	__mulsf3
	lui	a5,%hi(.LC7)
	lw	a1,%lo(.LC7)(a5)
	call	__addsf3
	mv	a1,s6
	call	__mulsf3
	mv	a1,a0
	mv	a0,s1
	call	__subsf3
	mv	a1,a0
	mv	s6,a0
	mv	a0,s1
	call	__mulsf3
	lui	s7,%hi(.LC5)
	mv	s8,a0
	lui	a5,%hi(.LC8)
	bne	s2,zero,.L16
	mv	a0,s6
	lw	a1,%lo(.LC8)(a5)
	call	__subsf3
	mv	a1,a0
	mv	a0,s8
	call	__divsf3
	mv	a1,s1
	call	__subsf3
	mv	a1,a0
	lw	a0,%lo(.LC5)(s7)
	call	__subsf3
	j	.L31
	.align	1
.L8:
	lui	a5,%hi(.LC2)
	mv	a0,s1
	lw	a1,%lo(.LC2)(a5)
	call	__mulsf3
	lui	a5,%hi(halF)
	addi	a5,a5,%lo(halF)
	lea.w	s2,a5,s2
	lw	a1,0(s2)
	call	__addsf3
	call	__fixsfsi
	mv	s2,a0
	call	__floatsisf
	lui	a5,%hi(.LC3)
	lw	a1,%lo(.LC3)(a5)
	mv	s3,a0
	call	__mulsf3
	mv	a1,a0
	mv	a0,s1
	call	__subsf3
	lui	a5,%hi(.LC4)
	mv	s4,a0
	mv	a0,s3
	lw	a1,%lo(.LC4)(a5)
	call	__mulsf3
	mv	s5,a0
	j	.L11
	.align	1
.L10:
	li	a4,956301312
	bgeu	a5,a4,.L28
	lui	a5,%hi(huge)
	mv	a1,s1
	lw	a0,%lo(huge)(a5)
	call	__addsf3
	lui	a5,%hi(.LC5)
	lw	a1,%lo(.LC5)(a5)
	call	__gtsf2
	ble	a0,zero,.L28
	lui	a3,%hi(.LC5)
	mv	a0,s1
	lw	a1,%lo(.LC5)(a3)
	.align	1
.L33:
	call	__addsf3
	.align	1
.L31:
	mv	s1,a0
	j	.L4
	.align	1
.L28:
	mv	s5,zero
	li	s2,0
	mv	s4,s5
	j	.L12
	.align	1
.L16:
	mv	a1,s6
	lw	a0,%lo(.LC8)(a5)
	call	__subsf3
	mv	a1,a0
	mv	a0,s8
	call	__divsf3
	mv	a1,a0
	mv	a0,s5
	call	__subsf3
	mv	a1,s4
	call	__subsf3
	mv	a1,a0
	lw	a0,%lo(.LC5)(s7)
	call	__subsf3
	li	a5,-125
	mv	a1,a0
	blt	s2,a5,.L17
	li	a5,128
	bne	s2,a5,.L18
	call	__addsf3
	lui	a5,%hi(.LC9)
	lw	a1,%lo(.LC9)(a5)
	j	.L32
	.align	1
.L18:
	mv	a0,s3
	j	.L32
	.align	1
.L17:
	lui	a5,%hi(twom100)
	mv	a0,s3
	lw	s1,%lo(twom100)(a5)
	call	__mulsf3
	mv	a1,s1
	j	.L32
	.size	expf, .-expf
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
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
