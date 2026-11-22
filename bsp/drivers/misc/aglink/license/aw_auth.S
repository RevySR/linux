	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"creat sign failed %d\n"
	.text
	.align	1
	.globl	aw_creat_image_sign
	.type	aw_creat_image_sign, @function
aw_creat_image_sign:
	addi	sp,sp,-128
	sw	ra,124(sp)
	sw	s0,120(sp)
	sw	s1,116(sp)
	addi	s0,sp,128
	sw	s2,112(sp)
	li	a2,96
	mv	s2,a0
	li	a1,0
	addi	a0,s0,-116
	lw	a5, 736(tp)
	sw	a5, -20(s0)
	li	a5, 0
	call	memset
	lw	a1,348(s2)
	lw	a0,344(s2)
	sw	zero,-120(s0)
	call	__fixunsdfsi
	mv	a5,a0
	addi	a4,s0,-120
	addi	a2,s0,-116
	addi	a0,s0,-124
	li	a3,96
	li	a1,4
	sw	a5,-124(s0)
	call	aw_license_auth_gen_sign
	mv	s1,a0
	bne	a0,zero,.L7
	addi	a1,s0,-116
	addi	a0,s2,456
	call	strcpy
.L1:
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L8
	lw	ra,124(sp)
	lw	s0,120(sp)
	lw	s2,112(sp)
	mv	a0,s1
	lw	s1,116(sp)
	addi	sp,sp,128
	jr	ra
.L8:
	call	__stack_chk_fail
.L7:
	mv	a1,a0
	lla	a0,.LC0
	call	_printk
	j	.L1
	.size	aw_creat_image_sign, .-aw_creat_image_sign
	.globl	__fixunsdfsi
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
