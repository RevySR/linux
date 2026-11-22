	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__adddf3
	.globl	__gtdf2
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC0:
	.word	-2013235812
	.word	2117592124
	.text
	.align	1
	.globl	floor
	.type	floor, @function
floor:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s6,0(sp)
	addi	s0,sp,32
	bfoz	s4,a1,30,20
	sw	ra,28(sp)
	sw	s5,4(sp)
	addi	s3,s4,-1023
	li	a3,19
	mv	a4,a0
	mv	a5,a1
	mv	s1,a1
	mv	s6,a0
	mv	s2,a0
	bgt	s3,a3,.L2
	bge	s3,zero,.L3
	lui	a5,%hi(.LC0)
	lw	a2,%lo(.LC0)(a5)
	lw	a3,%lo(.LC0+4)(a5)
	call	__adddf3
	li	a2,0
	li	a3,0
	call	__gtdf2
	ble	a0,zero,.L4
	bge	s1,zero,.L13
	bfoz	a5,s1,30,0
	or	s2,s6,a5
	beq	s2,zero,.L4
	li	s2,0
	li	s1,-1074790400
	.align	1
.L4:
	mv	a4,s2
	mv	a5,s1
	j	.L6
	.align	1
.L3:
	li	s5,1048576
	addi	s4,s5,-1
	sra	s4,s4,s3
	and	a3,a1,s4
	or	a3,a3,a0
	beq	a3,zero,.L6
	lui	a5,%hi(.LC0)
	lw	a2,%lo(.LC0)(a5)
	lw	a3,%lo(.LC0+4)(a5)
	call	__adddf3
	li	a2,0
	li	a3,0
	call	__gtdf2
	ble	a0,zero,.L4
	bge	s1,zero,.L8
	sra	s3,s5,s3
	add	s1,s1,s3
	.align	1
.L8:
	not	s4,s4
	and	s1,s4,s1
	li	s2,0
	j	.L4
	.align	1
.L2:
	li	a3,51
	ble	s3,a3,.L9
	li	a3,1024
	bne	s3,a3,.L6
	mv	a2,a0
	mv	a3,a1
	call	__adddf3
	mv	a4,a0
	mv	a5,a1
	.align	1
.L6:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	mv	a0,a4
	mv	a1,a5
	addi	sp,sp,32
	jr	ra
	.align	1
.L9:
	addi	a3,s4,-1043
	li	s4,-1
	srl	s4,s4,a3
	and	a3,s4,a0
	beq	a3,zero,.L6
	lui	a5,%hi(.LC0)
	lw	a2,%lo(.LC0)(a5)
	lw	a3,%lo(.LC0+4)(a5)
	call	__adddf3
	li	a2,0
	li	a3,0
	call	__gtdf2
	ble	a0,zero,.L4
	bge	s1,zero,.L11
	bnec	s3,20,.L12
	.align	1
.L27:
	addi	s1,s1,1
	j	.L11
	.align	1
.L12:
	li	a5,52
	sub	a5,a5,s3
	li	s3,1
	sll	s3,s3,a5
	add	s2,s6,s3
	bltu	s2,s6,.L27
	.align	1
.L11:
	not	s4,s4
	and	s2,s4,s2
	j	.L4
	.align	1
.L13:
	li	s2,0
	li	s1,0
	j	.L4
	.size	floor, .-floor
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
