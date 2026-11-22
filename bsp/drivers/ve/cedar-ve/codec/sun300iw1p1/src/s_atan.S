	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__adddf3
	.globl	__subdf3
	.globl	__gtdf2
	.globl	__divdf3
	.globl	__muldf3
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	1413754136
	.word	1073291771
	.align	3
.LC1:
	.word	1413754136
	.word	-1074191877
	.align	3
.LC2:
	.word	-2013235812
	.word	2117592124
	.align	3
.LC3:
	.word	0
	.word	1072693248
	.align	3
.LC4:
	.word	0
	.word	1073741824
	.align	3
.LC5:
	.word	0
	.word	1073217536
	.align	3
.LC6:
	.word	0
	.word	-1074790400
	.align	3
.LC7:
	.word	-484255215
	.word	1066446138
	.align	3
.LC8:
	.word	611716587
	.word	1068071755
	.align	3
.LC9:
	.word	-1596965551
	.word	1068567910
	.align	3
.LC10:
	.word	-984866706
	.word	1068975565
	.align	3
.LC11:
	.word	-1845459969
	.word	1069697316
	.align	3
.LC12:
	.word	1431655693
	.word	1070945621
	.align	3
.LC13:
	.word	745172015
	.word	-1079856060
	.align	3
.LC14:
	.word	1390345626
	.word	1068359213
	.align	3
.LC15:
	.word	-1351312787
	.word	1068740850
	.align	3
.LC16:
	.word	-31254927
	.word	1069314502
	.align	3
.LC17:
	.word	-1718031420
	.word	1070176665
	.text
	.align	1
	.globl	atan
	.type	atan, @function
atan:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	sw	s8,12(sp)
	sw	s9,8(sp)
	bfoz	a5,a1,30,0
	li	a4,1141899264
	mv	s1,a0
	mv	s2,a1
	blt	a5,a4,.L2
	li	a4,2146435072
	bgt	a5,a4,.L3
	bne	a5,a4,.L4
	beq	a0,zero,.L4
	.align	1
.L3:
	mv	a2,s1
	mv	a3,s2
	mv	a0,s1
	mv	a1,s2
	.align	1
.L18:
	call	__adddf3
	.align	1
.L19:
	mv	s1,a0
	mv	s2,a1
	.align	1
.L5:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s8,12(sp)
	lw	s9,8(sp)
	mv	a0,s1
	mv	a1,s2
	lw	s1,36(sp)
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L4:
	lui	a5,%hi(.LANCHOR0)
	addi	a5,a5,%lo(.LANCHOR0)
	ble	s2,zero,.L6
	lw	a0,24(a5)
	lw	a1,28(a5)
	lui	a5,%hi(.LC0)
	lw	a2,%lo(.LC0)(a5)
	lw	a3,%lo(.LC0+4)(a5)
	j	.L18
	.align	1
.L6:
	lw	a2,24(a5)
	lw	a3,28(a5)
	lui	a5,%hi(.LC1)
	lw	a0,%lo(.LC1)(a5)
	lw	a1,%lo(.LC1+4)(a5)
	.align	1
.L20:
	call	__subdf3
	j	.L19
	.align	1
.L2:
	li	a4,1071382528
	mv	s6,a1
	bge	a5,a4,.L7
	li	a4,1044381696
	bge	a5,a4,.L13
	lui	a5,%hi(.LC2)
	lw	a2,%lo(.LC2)(a5)
	lw	a3,%lo(.LC2+4)(a5)
	call	__adddf3
	lui	a5,%hi(.LC3)
	lw	a2,%lo(.LC3)(a5)
	lw	a3,%lo(.LC3+4)(a5)
	call	__gtdf2
	bgt	a0,zero,.L5
	.align	1
.L13:
	li	s3,-1
	j	.L8
	.align	1
.L7:
	li	a4,1072889856
	bge	a5,a4,.L9
	li	a4,1072037888
	lui	s4,%hi(.LC3)
	bge	a5,a4,.L10
	mv	a3,a5
	mv	a1,a5
	mv	a2,a0
	mv	s2,a5
	call	__adddf3
	lw	a2,%lo(.LC3)(s4)
	lw	a3,%lo(.LC3+4)(s4)
	li	s3,0
	call	__subdf3
	lui	a5,%hi(.LC4)
	lw	a2,%lo(.LC4)(a5)
	lw	a3,%lo(.LC4+4)(a5)
	mv	s4,a0
	mv	s5,a1
	mv	a0,s1
	mv	a1,s2
	call	__adddf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s5
	call	__divdf3
	mv	s1,a0
	mv	s2,a1
	.align	1
.L8:
	mv	a2,s1
	mv	a3,s2
	mv	a0,s1
	mv	a1,s2
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	s8,a0
	mv	s9,a1
	call	__muldf3
	lui	a5,%hi(.LC7)
	lw	a2,%lo(.LC7)(a5)
	lw	a3,%lo(.LC7+4)(a5)
	mv	s4,a0
	mv	s5,a1
	call	__muldf3
	lui	a5,%hi(.LC8)
	lw	a2,%lo(.LC8)(a5)
	lw	a3,%lo(.LC8+4)(a5)
	call	__adddf3
	mv	a2,s4
	mv	a3,s5
	call	__muldf3
	lui	a5,%hi(.LC9)
	lw	a2,%lo(.LC9)(a5)
	lw	a3,%lo(.LC9+4)(a5)
	call	__adddf3
	mv	a2,s4
	mv	a3,s5
	call	__muldf3
	lui	a5,%hi(.LC10)
	lw	a2,%lo(.LC10)(a5)
	lw	a3,%lo(.LC10+4)(a5)
	call	__adddf3
	mv	a2,s4
	mv	a3,s5
	call	__muldf3
	lui	a5,%hi(.LC11)
	lw	a2,%lo(.LC11)(a5)
	lw	a3,%lo(.LC11+4)(a5)
	call	__adddf3
	mv	a2,s4
	mv	a3,s5
	call	__muldf3
	lui	a5,%hi(.LC12)
	lw	a2,%lo(.LC12)(a5)
	lw	a3,%lo(.LC12+4)(a5)
	call	__adddf3
	mv	a2,s8
	mv	a3,s9
	call	__muldf3
	lui	a5,%hi(.LC13)
	lw	a2,%lo(.LC13)(a5)
	lw	a3,%lo(.LC13+4)(a5)
	mv	s8,a0
	mv	s9,a1
	mv	a0,s4
	mv	a1,s5
	call	__muldf3
	lui	a5,%hi(.LC14)
	lw	a2,%lo(.LC14)(a5)
	lw	a3,%lo(.LC14+4)(a5)
	call	__subdf3
	mv	a2,s4
	mv	a3,s5
	call	__muldf3
	lui	a5,%hi(.LC15)
	lw	a2,%lo(.LC15)(a5)
	lw	a3,%lo(.LC15+4)(a5)
	call	__subdf3
	mv	a2,s4
	mv	a3,s5
	call	__muldf3
	lui	a5,%hi(.LC16)
	lw	a2,%lo(.LC16)(a5)
	lw	a3,%lo(.LC16+4)(a5)
	call	__subdf3
	mv	a2,s4
	mv	a3,s5
	call	__muldf3
	lui	a5,%hi(.LC17)
	lw	a2,%lo(.LC17)(a5)
	lw	a3,%lo(.LC17+4)(a5)
	call	__subdf3
	mv	a2,s4
	mv	a3,s5
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s9
	call	__adddf3
	mv	a2,s1
	mv	a3,s2
	call	__muldf3
	li	a5,-1
	mv	a2,a0
	mv	a3,a1
	bne	s3,a5,.L12
	mv	a0,s1
	mv	a1,s2
	j	.L20
	.align	1
.L10:
	lw	a2,%lo(.LC3)(s4)
	lw	a3,%lo(.LC3+4)(s4)
	mv	a1,a5
	mv	s2,a5
	call	__subdf3
	lw	a2,%lo(.LC3)(s4)
	lw	a3,%lo(.LC3+4)(s4)
	mv	s8,a0
	mv	s9,a1
	mv	a0,s1
	mv	a1,s2
	call	__adddf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s9
	call	__divdf3
	li	s3,1
	mv	s1,a0
	mv	s2,a1
	j	.L8
	.align	1
.L9:
	li	a4,1073971200
	bge	a5,a4,.L11
	lui	s8,%hi(.LC5)
	lw	a2,%lo(.LC5)(s8)
	lw	a3,%lo(.LC5+4)(s8)
	mv	a1,a5
	mv	s2,a5
	call	__subdf3
	lw	a2,%lo(.LC5)(s8)
	lw	a3,%lo(.LC5+4)(s8)
	mv	s4,a0
	mv	s5,a1
	mv	a0,s1
	mv	a1,s2
	call	__muldf3
	lui	a5,%hi(.LC3)
	lw	a2,%lo(.LC3)(a5)
	lw	a3,%lo(.LC3+4)(a5)
	li	s3,2
	call	__adddf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s5
	call	__divdf3
	mv	s1,a0
	mv	s2,a1
	j	.L8
	.align	1
.L11:
	mv	a3,a5
	lui	a5,%hi(.LC6)
	mv	a2,a0
	lw	a1,%lo(.LC6+4)(a5)
	lw	a0,%lo(.LC6)(a5)
	li	s3,3
	call	__divdf3
	mv	s1,a0
	mv	s2,a1
	j	.L8
	.align	1
.L12:
	lui	a5,%hi(.LANCHOR0)
	addi	a5,a5,%lo(.LANCHOR0)
	lea.d	s3,a5,s3
	lw	a2,0(s3)
	lw	a3,4(s3)
	call	__subdf3
	mv	a2,s1
	mv	a3,s2
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,32(s3)
	lw	a1,36(s3)
	call	__subdf3
	mv	s1,a0
	mv	s2,a1
	bge	s6,zero,.L5
	li	s2,-2147483648
	xor	s2,s2,a1
	j	.L5
	.size	atan, .-atan
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
	.type	atanlo, @object
	.size	atanlo, 32
atanlo:
	.word	573531618
	.word	1014639487
	.word	856972295
	.word	1015129638
	.word	2062601149
	.word	1013974920
	.word	856972295
	.word	1016178214
	.type	atanhi, @object
	.size	atanhi, 32
atanhi:
	.word	90291023
	.word	1071492199
	.word	1413754136
	.word	1072243195
	.word	-763234661
	.word	1072657163
	.word	1413754136
	.word	1073291771
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
