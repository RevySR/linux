	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__adddf3
	.globl	__gtdf2
	.globl	__muldf3
	.globl	__ltdf2
	.globl	__subdf3
	.globl	__fixdfsi
	.globl	__floatsidf
	.globl	__divdf3
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	-17155601
	.word	1082535490
	.align	3
.LC1:
	.word	-718458799
	.word	-1064875760
	.align	3
.LC2:
	.word	1697350398
	.word	1073157447
	.align	3
.LC3:
	.word	-18874368
	.word	1072049730
	.align	3
.LC4:
	.word	897137782
	.word	1038760431
	.align	3
.LC5:
	.word	0
	.word	1072693248
	.align	3
.LC6:
	.word	1925096656
	.word	1046886249
	.align	3
.LC7:
	.word	-976065551
	.word	1052491073
	.align	3
.LC8:
	.word	-1356472788
	.word	1058100842
	.align	3
.LC9:
	.word	381599123
	.word	1063698796
	.align	3
.LC10:
	.word	1431655742
	.word	1069897045
	.align	3
.LC11:
	.word	0
	.word	1073741824
	.align	3
.LC12:
	.word	0
	.word	2145386496
	.text
	.align	1
	.globl	exp
	.type	exp, @function
exp:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s6,48(sp)
	sw	s10,32(sp)
	addi	s0,sp,80
	li	a3,1082535936
	sw	ra,76(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s11,28(sp)
	bfoz	a5,a1,30,0
	addi	a3,a3,-447
	mv	s10,a0
	mv	s1,a1
	srli	s6,a1,31
	bleu	a5,a3,.L2
	li	a3,2146435072
	bltu	a5,a3,.L3
	bfoz	a5,a1,19,0
	or	a5,a5,a0
	beq	a5,zero,.L4
	mv	a2,a0
	mv	a3,a1
	.align	1
.L33:
	call	__adddf3
	.align	1
.L31:
	mv	s10,a0
	mv	s1,a1
	j	.L5
	.align	1
.L4:
	beq	s6,zero,.L5
	li	s10,0
	li	s1,0
	.align	1
.L5:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	lw	s9,36(sp)
	lw	s11,28(sp)
	mv	a0,s10
	mv	a1,s1
	lw	s10,32(sp)
	lw	s1,68(sp)
	addi	sp,sp,80
	jr	ra
	.align	1
.L3:
	lui	a5,%hi(.LC0)
	lw	a2,%lo(.LC0)(a5)
	lw	a3,%lo(.LC0+4)(a5)
	call	__gtdf2
	ble	a0,zero,.L27
	lui	a5,%hi(huge)
	lw	a0,%lo(huge)(a5)
	lw	a1,%lo(huge+4)(a5)
	lw	a2,%lo(huge)(a5)
	lw	a3,%lo(huge+4)(a5)
	.align	1
.L32:
	call	__muldf3
	j	.L31
	.align	1
.L27:
	lui	a5,%hi(.LC1)
	lw	a2,%lo(.LC1)(a5)
	lw	a3,%lo(.LC1+4)(a5)
	mv	a0,s10
	mv	a1,s1
	call	__ltdf2
	bge	a0,zero,.L8
	lui	a5,%hi(twom1000)
	lw	a0,%lo(twom1000)(a5)
	lw	a1,%lo(twom1000+4)(a5)
	lw	a2,%lo(twom1000)(a5)
	lw	a3,%lo(twom1000+4)(a5)
	j	.L32
	.align	1
.L2:
	li	a4,1071001600
	addi	a4,a4,-446
	bleu	a5,a4,.L10
	li	a4,1072734208
	addi	a4,a4,689
	bgtu	a5,a4,.L8
	lui	s1,%hi(.LANCHOR0)
	addi	s1,s1,%lo(.LANCHOR0)
	lea.d	s1,s1,s6
	lw	a2,0(s1)
	lw	a3,4(s1)
	call	__subdf3
	li	a6,-2
	mul	a6,s6,a6
	lw	s4,16(s1)
	lw	s5,20(s1)
	mv	s2,a0
	mv	s3,a1
	addi	s11,a6,1
	.align	1
.L11:
	mv	a2,s4
	mv	a3,s5
	mv	a0,s2
	mv	a1,s3
	call	__subdf3
	mv	s10,a0
	mv	s1,a1
	.align	1
.L12:
	mv	a2,s10
	mv	a3,s1
	mv	a0,s10
	mv	a1,s1
	call	__muldf3
	li	a5,-1021
	mv	s6,a0
	mv	s7,a1
	slli	a4,s11,20
	bge	s11,a5,.L30
	addi	a4,s11,1000
	slli	a4,a4,20
	.align	1
.L30:
	li	a5,1072693248
	add	a5,a4,a5
	li	a3,0
	mv	s9,a5
	lui	a5,%hi(.LC6)
	lw	a2,%lo(.LC6)(a5)
	mv	s8,a3
	lw	a3,%lo(.LC6+4)(a5)
	mv	a0,s6
	mv	a1,s7
	call	__muldf3
	lui	a5,%hi(.LC7)
	lw	a2,%lo(.LC7)(a5)
	lw	a3,%lo(.LC7+4)(a5)
	call	__subdf3
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	lui	a5,%hi(.LC8)
	lw	a2,%lo(.LC8)(a5)
	lw	a3,%lo(.LC8+4)(a5)
	call	__adddf3
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	lui	a5,%hi(.LC9)
	lw	a2,%lo(.LC9)(a5)
	lw	a3,%lo(.LC9+4)(a5)
	call	__subdf3
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	lui	a5,%hi(.LC10)
	lw	a2,%lo(.LC10)(a5)
	lw	a3,%lo(.LC10+4)(a5)
	call	__adddf3
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s10
	mv	a1,s1
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	sw	a0,-72(s0)
	sw	a1,-68(s0)
	mv	a0,s10
	mv	a1,s1
	call	__muldf3
	lw	a4,-72(s0)
	mv	s7,a1
	lw	a5,-68(s0)
	mv	s6,a0
	lui	a1,%hi(.LC11)
	bne	s11,zero,.L16
	lw	a2,%lo(.LC11)(a1)
	lw	a3,%lo(.LC11+4)(a1)
	mv	a0,a4
	mv	a1,a5
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s6
	mv	a1,s7
	call	__divdf3
	mv	a2,s10
	mv	a3,s1
	call	__subdf3
	mv	a3,a1
	lui	a1,%hi(.LC5)
	mv	a2,a0
	lw	a0,%lo(.LC5)(a1)
	lw	a1,%lo(.LC5+4)(a1)
	call	__subdf3
	j	.L31
	.align	1
.L8:
	lui	a5,%hi(.LC2)
	lw	a2,%lo(.LC2)(a5)
	lw	a3,%lo(.LC2+4)(a5)
	lui	a6,%hi(.LANCHOR0)
	addi	a6,a6,%lo(.LANCHOR0)
	mv	a0,s10
	mv	a1,s1
	lea.d	s6,a6,s6
	call	__muldf3
	lw	a2,32(s6)
	lw	a3,36(s6)
	call	__adddf3
	call	__fixdfsi
	mv	s11,a0
	call	__floatsidf
	lui	a5,%hi(.LC3)
	lw	a2,%lo(.LC3)(a5)
	lw	a3,%lo(.LC3+4)(a5)
	mv	s4,a0
	mv	s5,a1
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s10
	mv	a1,s1
	call	__subdf3
	lui	a5,%hi(.LC4)
	lw	a2,%lo(.LC4)(a5)
	lw	a3,%lo(.LC4+4)(a5)
	mv	s2,a0
	mv	s3,a1
	mv	a0,s4
	mv	a1,s5
	call	__muldf3
	mv	s4,a0
	mv	s5,a1
	j	.L11
	.align	1
.L10:
	li	a4,1043333120
	bgeu	a5,a4,.L28
	lui	a5,%hi(huge)
	lw	a0,%lo(huge)(a5)
	lw	a1,%lo(huge+4)(a5)
	mv	a2,s10
	mv	a3,s1
	call	__adddf3
	lui	a5,%hi(.LC5)
	lw	s2,%lo(.LC5)(a5)
	lw	s3,%lo(.LC5+4)(a5)
	mv	a2,s2
	mv	a3,s3
	call	__gtdf2
	ble	a0,zero,.L28
	mv	a2,s2
	mv	a3,s3
	mv	a0,s10
	mv	a1,s1
	j	.L33
	.align	1
.L28:
	li	s4,0
	li	s5,0
	li	s11,0
	mv	s2,s4
	mv	s3,s5
	j	.L12
	.align	1
.L16:
	lw	a0,%lo(.LC11)(a1)
	lw	a1,%lo(.LC11+4)(a1)
	mv	a3,a5
	mv	a2,a4
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s6
	mv	a1,s7
	call	__divdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s5
	call	__subdf3
	mv	a2,s2
	mv	a3,s3
	call	__subdf3
	mv	a3,a1
	lui	a1,%hi(.LC5)
	mv	a2,a0
	lw	a0,%lo(.LC5)(a1)
	lw	a1,%lo(.LC5+4)(a1)
	call	__subdf3
	li	a5,-1021
	mv	a2,a0
	mv	a3,a1
	blt	s11,a5,.L17
	li	a5,1024
	bne	s11,a5,.L18
	call	__adddf3
	lui	a5,%hi(.LC12)
	lw	a2,%lo(.LC12)(a5)
	lw	a3,%lo(.LC12+4)(a5)
	j	.L32
	.align	1
.L18:
	mv	a0,s8
	mv	a1,s9
	j	.L32
	.align	1
.L17:
	lui	a5,%hi(twom1000)
	lw	s2,%lo(twom1000)(a5)
	mv	a0,s8
	lw	s3,%lo(twom1000+4)(a5)
	mv	a1,s9
	call	__muldf3
	mv	a2,s2
	mv	a3,s3
	j	.L32
	.size	exp, .-exp
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
	.type	ln2HI, @object
	.size	ln2HI, 16
ln2HI:
	.word	-18874368
	.word	1072049730
	.word	-18874368
	.word	-1075433918
	.type	ln2LO, @object
	.size	ln2LO, 16
ln2LO:
	.word	897137782
	.word	1038760431
	.word	897137782
	.word	-1108723217
	.type	halF, @object
	.size	halF, 16
halF:
	.word	0
	.word	1071644672
	.word	0
	.word	-1075838976
	.section	.sdata,"aw"
	.align	3
	.type	twom1000, @object
	.size	twom1000, 8
twom1000:
	.word	0
	.word	24117248
	.type	huge, @object
	.size	huge, 8
huge:
	.word	-2013235812
	.word	2117592124
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
