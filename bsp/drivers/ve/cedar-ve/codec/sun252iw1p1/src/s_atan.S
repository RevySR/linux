	.option nopic
	.text
	.align	1
	.globl	atan
	.type	atan, @function
atan:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	slli	a4,a1,1
	srli	a4,a4,1
	li	a3,1141899264
	mv	s5,a1
	mv	s1,a0
	bltu	a4,a3,.L2
	li	a5,2146435072
	bgtu	a4,a5,.L3
	beq	a4,a5,.L21
.L4:
	lla	a5,.LANCHOR0
	ble	s5,zero,.L6
	lw	a0,24(a5)
	lw	a1,28(a5)
	lla	a5,.LC0
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	lw	ra,44(sp)
	lw	s0,40(sp)
	mv	s1,a0
	mv	a5,a1
	lw	s5,20(sp)
	mv	a0,s1
	mv	a1,a5
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
.L2:
	sw	s3,28(sp)
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s8,8(sp)
	li	a5,1071382528
	mv	s3,a1
	bgeu	a4,a5,.L7
	li	a5,1044381696
	bltu	a4,a5,.L22
.L13:
	sw	s6,16(sp)
	sw	s7,12(sp)
	li	s8,-1
.L8:
	mv	a2,s1
	mv	a3,s5
	mv	a0,s1
	mv	a1,s5
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	s4,a0
	mv	s2,a1
	call	__muldf3
	lla	a5,.LC7
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	s7,a0
	mv	s6,a1
	call	__muldf3
	lla	a5,.LC8
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	mv	a2,s7
	mv	a3,s6
	call	__muldf3
	lla	a5,.LC9
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	mv	a2,s7
	mv	a3,s6
	call	__muldf3
	lla	a5,.LC10
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	mv	a2,s7
	mv	a3,s6
	call	__muldf3
	lla	a5,.LC11
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	mv	a2,s7
	mv	a3,s6
	call	__muldf3
	lla	a5,.LC12
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	mv	a2,s4
	mv	a3,s2
	call	__muldf3
	lla	a5,.LC13
	lw	a2,0(a5)
	lw	a3,4(a5)
	mv	s4,a0
	mv	s2,a1
	mv	a0,s7
	mv	a1,s6
	call	__muldf3
	lla	a5,.LC14
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	mv	a2,s7
	mv	a3,s6
	call	__muldf3
	lla	a5,.LC15
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	mv	a2,s7
	mv	a3,s6
	call	__muldf3
	lla	a5,.LC16
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	mv	a2,s7
	mv	a3,s6
	call	__muldf3
	lla	a5,.LC17
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__subdf3
	mv	a2,s7
	mv	a3,s6
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s2
	call	__adddf3
	mv	a3,s5
	mv	a2,s1
	call	__muldf3
	li	a3,-1
	beq	s8,a3,.L23
	slli	s8,s8,3
	lla	s2,.LANCHOR0
	add	s2,s2,s8
	lw	a2,0(s2)
	lw	a3,4(s2)
	call	__subdf3
	mv	a2,s1
	mv	a3,s5
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	lw	a0,32(s2)
	lw	a1,36(s2)
	call	__subdf3
	mv	s1,a0
	mv	a5,a1
	bge	s3,zero,.L19
	li	a5,-2147483648
	xor	a5,a5,a1
.L19:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	lw	s5,20(sp)
	mv	a0,s1
	mv	a1,a5
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
.L7:
	sw	s6,16(sp)
	sw	s7,12(sp)
	li	a5,1072889856
	bgeu	a4,a5,.L9
	li	a5,1072037888
	bgeu	a4,a5,.L10
	mv	a3,a4
	mv	a1,a4
	mv	a2,a0
	mv	s2,a4
	call	__adddf3
	lla	a5,.LC3
	lw	a2,0(a5)
	lw	a3,4(a5)
	li	s8,0
	call	__subdf3
	lla	a3,.LC4
	lw	a2,0(a3)
	lw	a3,4(a3)
	mv	a4,a0
	mv	a5,a1
	mv	a0,s1
	mv	a1,s2
	mv	s1,a5
	mv	s2,a4
	call	__adddf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s2
	mv	a1,s1
	call	__divdf3
	mv	s1,a0
	mv	s5,a1
	j	.L8
.L21:
	beq	a0,zero,.L4
.L3:
	mv	a2,s1
	mv	a0,s1
	mv	a3,s5
	mv	a1,s5
	call	__adddf3
	mv	s1,a0
	mv	a5,a1
.L1:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s5,20(sp)
	mv	a0,s1
	mv	a1,a5
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
.L22:
	lla	a5,.LC2
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	lla	a5,.LC3
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__gtdf2
	ble	a0,zero,.L13
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s8,8(sp)
	mv	a5,s5
	j	.L1
.L9:
	li	a5,1073971200
	bgeu	a4,a5,.L11
	lla	s4,.LC5
	lw	a2,0(s4)
	lw	a3,4(s4)
	mv	a1,a4
	mv	s2,a4
	call	__subdf3
	lw	a2,0(s4)
	lw	a3,4(s4)
	mv	a6,a0
	mv	a5,a1
	mv	a0,s1
	mv	a1,s2
	mv	s1,a5
	mv	s2,a6
	call	__muldf3
	lla	a5,.LC3
	lw	a2,0(a5)
	lw	a3,4(a5)
	li	s8,2
	call	__adddf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s2
	mv	a1,s1
	call	__divdf3
	mv	s1,a0
	mv	s5,a1
	j	.L8
.L6:
	lw	a2,24(a5)
	lw	a3,28(a5)
	lla	a5,.LC1
	lw	a0,0(a5)
	lw	a1,4(a5)
	call	__subdf3
	lw	ra,44(sp)
	lw	s0,40(sp)
	mv	s1,a0
	mv	a5,a1
	lw	s5,20(sp)
	mv	a0,s1
	mv	a1,a5
	lw	s1,36(sp)
	addi	sp,sp,48
	jr	ra
.L23:
	mv	a2,a0
	mv	a3,a1
	mv	a0,s1
	mv	a1,s5
	call	__subdf3
	mv	s1,a0
	mv	a5,a1
	j	.L19
.L11:
	lla	a5,.LC6
	mv	a2,a0
	lw	a1,4(a5)
	lw	a0,0(a5)
	mv	a3,a4
	li	s8,3
	call	__divdf3
	mv	s1,a0
	mv	s5,a1
	j	.L8
.L10:
	lla	s4,.LC3
	lw	a2,0(s4)
	lw	a3,4(s4)
	mv	a1,a4
	mv	s2,a4
	call	__subdf3
	lw	a2,0(s4)
	lw	a3,4(s4)
	mv	a6,a0
	mv	a5,a1
	mv	a0,s1
	mv	a1,s2
	mv	s1,a5
	mv	s2,a6
	call	__adddf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s2
	mv	a1,s1
	call	__divdf3
	mv	s1,a0
	mv	s5,a1
	li	s8,1
	j	.L8
	.size	atan, .-atan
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
	.globl	__muldf3
	.globl	__divdf3
	.globl	__gtdf2
	.globl	__subdf3
	.globl	__adddf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
