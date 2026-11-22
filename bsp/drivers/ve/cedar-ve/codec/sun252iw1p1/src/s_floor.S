	.option nopic
	.text
	.align	1
	.globl	floor
	.type	floor, @function
floor:
	addi	sp,sp,-48
	srai	a5,a1,20
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	andi	a5,a5,2047
	addi	s4,a5,-1023
	li	a4,19
	mv	s1,a1
	mv	s2,a0
	mv	s5,a1
	mv	s3,a0
	bgt	s4,a4,.L2
	blt	s4,zero,.L30
	sw	s8,8(sp)
	li	s8,1048576
	sw	s6,16(sp)
	addi	s6,s8,-1
	sra	s6,s6,s4
	and	a3,s6,a1
	or	a3,a3,a0
	mv	a4,a0
	mv	a5,a1
	beq	a3,zero,.L24
	lla	a5,.LC0
	lw	a2,0(a5)
	lw	a3,4(a5)
	sw	s7,12(sp)
	mv	s7,a1
	call	__adddf3
	li	a2,0
	li	a3,0
	call	__gtdf2
	ble	a0,zero,.L25
	bge	s1,zero,.L8
	sra	s8,s8,s4
	add	s7,s8,s1
.L8:
	not	s6,s6
	and	s5,s6,s7
	lw	s8,8(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	li	s3,0
.L4:
	mv	a4,s3
	mv	a5,s5
.L1:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	mv	a0,a4
	mv	a1,a5
	addi	sp,sp,48
	jr	ra
.L2:
	li	a4,51
	ble	s4,a4,.L9
	li	a3,1024
	mv	a4,a0
	mv	a5,a1
	bne	s4,a3,.L1
	mv	a2,a0
	mv	a3,a1
	call	__adddf3
	mv	a4,a0
	mv	a5,a1
	j	.L1
.L9:
	addi	a5,a5,-1043
	sw	s6,16(sp)
	li	s6,-1
	srl	s6,s6,a5
	and	a3,s6,a0
	mv	a4,a0
	mv	a5,a1
	beq	a3,zero,.L26
	lla	a5,.LC0
	lw	a2,0(a5)
	lw	a3,4(a5)
	sw	s8,8(sp)
	call	__adddf3
	li	a2,0
	li	a3,0
	call	__gtdf2
	ble	a0,zero,.L27
	blt	s1,zero,.L31
.L11:
	not	s6,s6
	and	s3,s6,s3
	lw	s8,8(sp)
	lw	s6,16(sp)
	j	.L4
.L30:
	lla	a5,.LC0
	lw	a2,0(a5)
	lw	a3,4(a5)
	call	__adddf3
	li	a2,0
	li	a3,0
	call	__gtdf2
	ble	a0,zero,.L4
	blt	s1,zero,.L32
	li	s3,0
	li	s5,0
	j	.L4
.L24:
	lw	s6,16(sp)
	lw	s8,8(sp)
	j	.L1
.L26:
	lw	s6,16(sp)
	j	.L1
.L25:
	lw	s6,16(sp)
	lw	s7,12(sp)
	lw	s8,8(sp)
	j	.L4
.L27:
	lw	s6,16(sp)
	lw	s8,8(sp)
	j	.L4
.L32:
	li	a1,-2147483648
	addi	s3,a1,-1
	and	s3,s3,s1
	or	s3,s3,s2
	mv	s5,a1
	beq	s3,zero,.L4
	li	s3,0
	li	s5,-1074790400
	j	.L4
.L31:
	li	a5,20
	beq	s4,a5,.L28
	li	a5,52
	sub	a5,a5,s4
	li	s3,1
	sll	s3,s3,a5
	add	s3,s3,s2
	bleu	s2,s3,.L11
.L28:
	addi	s5,s1,1
	j	.L11
	.size	floor, .-floor
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	-2013235812
	.word	2117592124
	.globl	__gtdf2
	.globl	__adddf3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
