	.option nopic
	.text
	.align	1
	.type	put_buffer, @function
put_buffer:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,20(a0)
	blt	a5,zero,.L5
.L2:
	lw	a1,28(a0)
	addi	a4,a5,-1
	sw	a4,20(a0)
	lw	a2,0(a1)
	lw	a3,8(a0)
	lw	a4,24(a0)
	slli	a5,a5,3
	addi	a6,a2,1
	srl	a3,a3,a5
	sw	a6,0(a1)
	add	a5,a4,a2
	sb	a3,0(a5)
	lw	a5,20(a0)
	bge	a5,zero,.L2
.L5:
	lw	a5,32(a0)
	li	a4,7
	ble	a5,a4,.L4
	lw	a3,36(a0)
	srli	a4,a5,3
	slli	a2,a4,3
	sub	a5,a5,a2
	add	a4,a4,a3
	sw	a5,32(a0)
	sw	a4,36(a0)
.L4:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	zero,8(a0)
	addi	sp,sp,16
	jr	ra
	.size	put_buffer, .-put_buffer
	.align	1
	.globl	writeMBLayerPSlice
	.type	writeMBLayerPSlice, @function
writeMBLayerPSlice:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	lbu	a6,782(a0)
	lw	a4, 736(tp)
	sw	a4, -20(s0)
	li	a4, 0
	li	a3,1
	sw	zero,-52(s0)
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	sw	zero,-36(s0)
	sw	zero,-32(s0)
	sw	zero,-28(s0)
	sw	zero,-24(s0)
	li	a0,0
	bne	a6,a3,.L10
	lw	a3,20(a1)
	mv	a4,a1
	addi	a5,s0,-52
	li	a0,2
	sw	a0,-52(s0)
	mv	a1,a5
	mv	a0,a4
	jalr	a3
	lw	a0,-40(s0)
.L10:
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L16
	lw	ra,60(sp)
	lw	s0,56(sp)
	addi	sp,sp,64
	jr	ra
.L16:
	call	__stack_chk_fail
	.size	writeMBLayerPSlice, .-writeMBLayerPSlice
	.align	1
	.globl	biari_encode_symbol_final
	.type	biari_encode_symbol_final, @function
biari_encode_symbol_final:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	lw	a4,32(a0)
	lw	a5,4(a0)
	lw	s4,0(a0)
	addi	a4,a4,1
	sw	a4,32(a0)
	lw	s3,12(a0)
	mv	s1,a0
	addi	a5,a5,-2
	bne	a1,zero,.L18
	li	a4,255
	bgtu	a5,a4,.L42
	addi	s3,s3,-1
	slli	s2,a5,1
	bgt	s3,zero,.L43
.L21:
	sw	s5,4(sp)
	srli	s5,s4,10
	andi	s4,s4,1023
	slli	s4,s4,16
	li	a5,65536
	slli	s5,s5,16
	sw	s4,0(s1)
	srli	s5,s5,16
	addi	s4,a5,-1
	lw	a5,16(s1)
	beq	s5,s4,.L26
	lw	a3,20(s1)
	beq	a5,zero,.L27
	sw	s6,0(sp)
	li	s6,2
.L29:
	bgt	a3,s6,.L44
.L28:
	lw	a4,8(s1)
	addi	a3,a3,2
	addi	a5,a5,-1
	slli	a4,a4,16
	add	a4,a4,s4
	sw	a3,20(s1)
	sw	a5,16(s1)
	sw	a4,8(s1)
	bne	a5,zero,.L29
	lw	s6,0(sp)
.L27:
	li	a5,2
	bgt	a3,a5,.L45
.L30:
	lw	a5,8(s1)
	addi	a3,a3,2
	sw	a3,20(s1)
	slli	a5,a5,16
	add	a5,a5,s5
	sw	a5,8(s1)
.L31:
	addi	s3,s3,16
	sw	s3,12(s1)
	sw	s2,4(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s5,4(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L18:
	sll	a5,a5,s3
	add	s4,s4,a5
	li	a5,67108864
	bgeu	s4,a5,.L46
.L22:
	addi	s3,s3,-7
	li	s2,256
	ble	s3,zero,.L21
	sw	s2,4(s1)
	sw	s4,0(s1)
	sw	s3,12(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L44:
	mv	a0,s1
	call	put_buffer
	lw	a3,20(s1)
	lw	a5,16(s1)
	j	.L28
.L26:
	addi	a5,a5,1
	sw	a5,16(s1)
	j	.L31
.L42:
	sw	a5,4(a0)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L46:
	lw	a3,8(a0)
	lw	a5,16(a0)
	addi	a3,a3,1
	sw	a3,8(a0)
	beq	a5,zero,.L23
	lw	a4,20(a0)
	li	s2,2
.L25:
	bgt	a4,s2,.L47
.L24:
	addi	a4,a4,2
	slli	a3,a3,16
	addi	a5,a5,-1
	sw	a3,8(s1)
	sw	a4,20(s1)
	sw	a5,16(s1)
	bne	a5,zero,.L25
.L23:
	li	a5,-67108864
	add	s4,s4,a5
	j	.L22
.L43:
	sw	s2,4(a0)
	sw	s3,12(a0)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L45:
	mv	a0,s1
	call	put_buffer
	lw	a3,20(s1)
	j	.L30
.L47:
	mv	a0,s1
	call	put_buffer
	lw	a4,20(s1)
	lw	a3,8(s1)
	lw	a5,16(s1)
	j	.L24
	.size	biari_encode_symbol_final, .-biari_encode_symbol_final
	.align	1
	.globl	arienco_reset_EC
	.type	arienco_reset_EC, @function
arienco_reset_EC:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	zero,36(a0)
	sw	zero,32(a0)
	addi	sp,sp,16
	jr	ra
	.size	arienco_reset_EC, .-arienco_reset_EC
	.align	1
	.globl	write_terminating_bit
	.type	write_terminating_bit, @function
write_terminating_bit:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	call	biari_encode_symbol_final
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	write_terminating_bit, .-write_terminating_bit
	.align	1
	.globl	arienco_start_encoding
	.type	arienco_start_encoding, @function
arienco_start_encoding:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a3,-1
	li	a4,17
	li	a5,510
	sw	zero,0(a0)
	sw	zero,16(a0)
	sw	zero,8(a0)
	sw	a1,24(a0)
	sw	a2,28(a0)
	sw	a3,20(a0)
	sw	a4,12(a0)
	sw	a5,4(a0)
	addi	sp,sp,16
	jr	ra
	.size	arienco_start_encoding, .-arienco_start_encoding
	.align	1
	.globl	arienco_done_encoding
	.type	arienco_done_encoding, @function
arienco_done_encoding:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	lw	s3,12(a0)
	li	s2,16
	li	a3,5
	sub	s2,s2,s3
	lw	s4,0(a0)
	lw	a4,16(a0)
	lw	a5,20(a0)
	mv	s1,a0
	ble	s2,a3,.L85
	li	a3,13
	bgt	s2,a3,.L61
	sw	s6,16(sp)
	srli	s6,s4,18
	andi	s6,s6,255
	beq	a4,zero,.L62
	sw	s5,20(sp)
	li	s5,65536
	sw	s7,12(sp)
	addi	s5,s5,-1
	li	s7,2
.L64:
	bgt	a5,s7,.L86
.L63:
	lw	a3,8(s1)
	addi	a5,a5,2
	addi	a4,a4,-1
	slli	a3,a3,16
	add	a3,a3,s5
	sw	a5,20(s1)
	sw	a4,16(s1)
	sw	a3,8(s1)
	bne	a4,zero,.L64
	lw	s5,20(sp)
	lw	s7,12(sp)
.L62:
	li	a4,3
	beq	a5,a4,.L87
.L65:
	lw	a4,8(s1)
	addi	a5,a5,1
	sw	a5,20(s1)
	slli	a5,a4,8
	add	a5,a5,s6
	sw	a5,8(s1)
	mv	a0,s1
	call	put_buffer
	lw	a2,28(s1)
	lw	a5,24(s1)
	li	a3,6
	lw	a4,0(a2)
	addi	a1,a4,1
	add	a4,a5,a4
	beq	s2,a3,.L66
	addi	s3,s3,-2
	li	a5,-1
	sll	a5,a5,s3
	srli	s4,s4,10
	andi	a5,a5,0xff
	li	a3,8192
	and	a5,a5,s4
	sra	a3,a3,s2
	sw	a1,0(a2)
	add	a5,a3,a5
	sb	a5,0(a4)
	lw	s6,16(sp)
.L60:
	li	a5,8
	sw	a5,12(s1)
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
.L61:
	sw	s5,20(sp)
	srli	s5,s4,10
	slli	s5,s5,16
	srli	s5,s5,16
	beq	a4,zero,.L67
	sw	s6,16(sp)
	li	s6,65536
	sw	s7,12(sp)
	addi	s6,s6,-1
	li	s7,2
.L69:
	bgt	a5,s7,.L88
.L68:
	lw	a3,8(s1)
	addi	a5,a5,2
	addi	a4,a4,-1
	slli	a3,a3,16
	add	a3,a3,s6
	sw	a5,20(s1)
	sw	a4,16(s1)
	sw	a3,8(s1)
	bne	a4,zero,.L69
	lw	s6,16(sp)
	lw	s7,12(sp)
.L67:
	li	a4,2
	bgt	a5,a4,.L89
.L70:
	lw	a4,8(s1)
	addi	a5,a5,2
	sw	a5,20(s1)
	slli	a5,a4,16
	add	a5,a5,s5
	sw	a5,8(s1)
	mv	a0,s1
	call	put_buffer
	lw	a2,28(s1)
	lw	a5,24(s1)
	li	a3,14
	lw	a4,0(a2)
	addi	a1,a4,1
	add	a4,a5,a4
	beq	s2,a3,.L71
	addi	s3,s3,6
	li	a5,-1
	sll	a5,a5,s3
	srli	s4,s4,2
	andi	a5,a5,0xff
	li	a3,2097152
	and	a5,a5,s4
	sra	a3,a3,s2
	sw	a1,0(a2)
	add	a5,a3,a5
	sb	a5,0(a4)
	lw	s5,20(sp)
	j	.L60
.L86:
	mv	a0,s1
	call	put_buffer
	lw	a5,20(s1)
	lw	a4,16(s1)
	j	.L63
.L88:
	mv	a0,s1
	call	put_buffer
	lw	a5,20(s1)
	lw	a4,16(s1)
	j	.L68
.L85:
	addi	s3,s3,-10
	li	a3,-1
	sll	a3,a3,s3
	sw	s5,20(sp)
	srli	s4,s4,18
	andi	a3,a3,0xff
	li	s5,32
	and	s4,a3,s4
	sra	s5,s5,s2
	beq	a4,zero,.L56
	li	s2,65536
	addi	s2,s2,-1
	li	s3,2
.L58:
	bgt	a5,s3,.L90
.L57:
	lw	a3,8(s1)
	addi	a5,a5,2
	addi	a4,a4,-1
	slli	a3,a3,16
	add	a3,a3,s2
	sw	a5,20(s1)
	sw	a4,16(s1)
	sw	a3,8(s1)
	bne	a4,zero,.L58
.L56:
	li	a4,3
	beq	a5,a4,.L91
.L59:
	lw	a4,8(s1)
	addi	a5,a5,1
	sw	a5,20(s1)
	slli	a5,a4,8
	add	a5,a5,s5
	add	a5,a5,s4
	sw	a5,8(s1)
	mv	a0,s1
	call	put_buffer
	lw	s5,20(sp)
	j	.L60
.L90:
	mv	a0,s1
	call	put_buffer
	lw	a5,20(s1)
	lw	a4,16(s1)
	j	.L57
.L66:
	sw	a1,0(a2)
	li	a5,-128
	sb	a5,0(a4)
	lw	s6,16(sp)
	j	.L60
.L71:
	sw	a1,0(a2)
	li	a5,-128
	sb	a5,0(a4)
	lw	s5,20(sp)
	j	.L60
.L89:
	mv	a0,s1
	call	put_buffer
	lw	a5,20(s1)
	j	.L70
.L87:
	mv	a0,s1
	call	put_buffer
	lw	a5,20(s1)
	j	.L65
.L91:
	mv	a0,s1
	call	put_buffer
	lw	a5,20(s1)
	j	.L59
	.size	arienco_done_encoding, .-arienco_done_encoding
	.align	1
	.globl	biari_encode_symbol
	.type	biari_encode_symbol, @function
biari_encode_symbol:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	lw	a4,4(a0)
	lhu	a5,4(a2)
	lw	a6,32(a0)
	mv	s1,a0
	slli	a5,a5,2
	srli	a0,a4,6
	lla	a3,.LANCHOR0
	addi	a6,a6,1
	andi	a0,a0,3
	add	a5,a3,a5
	add	a5,a5,a0
	sw	a6,32(s1)
	lbu	s2,0(a5)
	lbu	a6,6(a2)
	snez	a1,a1
	lhu	a0,4(a2)
	lw	s4,0(s1)
	lw	a5,12(s1)
	sub	a4,a4,s2
	beq	a1,a6,.L117
	srli	a1,s2,3
	add	a1,a3,a1
	lbu	a1,320(a1)
	sll	a4,a4,a5
	add	s4,s4,a4
	sub	s5,a5,a1
	sll	s2,s2,a1
	mv	s3,s5
	bne	a0,zero,.L97
	xori	a6,a6,1
	sb	a6,6(a2)
.L97:
	add	a3,a3,a0
	lbu	a4,352(a3)
	li	a5,67108864
	sh	a4,4(a2)
	bgeu	s4,a5,.L118
	bgt	s5,zero,.L119
.L96:
	srli	s5,s4,10
	andi	s4,s4,1023
	slli	s4,s4,16
	li	a5,65536
	slli	s5,s5,16
	sw	s4,0(s1)
	srli	s5,s5,16
	addi	s4,a5,-1
	lw	a5,16(s1)
	bne	s5,s4,.L120
	addi	a5,a5,1
	sw	a5,16(s1)
.L107:
	addi	s3,s3,16
	sw	s3,12(s1)
	sw	s2,4(s1)
	j	.L92
.L119:
	sw	s4,0(s1)
	sw	s2,4(s1)
	sw	s5,12(s1)
.L92:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L120:
	lw	a3,20(s1)
	beq	a5,zero,.L103
	sw	s6,0(sp)
	li	s6,2
.L105:
	bgt	a3,s6,.L121
.L104:
	lw	a4,8(s1)
	addi	a3,a3,2
	addi	a5,a5,-1
	slli	a4,a4,16
	add	a4,a4,s4
	sw	a3,20(s1)
	sw	a5,16(s1)
	sw	a4,8(s1)
	bne	a5,zero,.L105
	lw	s6,0(sp)
.L103:
	li	a5,2
	bgt	a3,a5,.L122
.L106:
	lw	a5,8(s1)
	addi	a3,a3,2
	sw	a3,20(s1)
	slli	a5,a5,16
	add	a5,a5,s5
	sw	a5,8(s1)
	j	.L107
.L118:
	lw	a3,8(s1)
	lw	a5,16(s1)
	addi	a3,a3,1
	sw	a3,8(s1)
	beq	a5,zero,.L99
	sw	s6,0(sp)
	lw	a4,20(s1)
	li	s6,2
.L101:
	bgt	a4,s6,.L123
.L100:
	addi	a4,a4,2
	slli	a3,a3,16
	addi	a5,a5,-1
	sw	a3,8(s1)
	sw	a4,20(s1)
	sw	a5,16(s1)
	bne	a5,zero,.L101
	lw	s6,0(sp)
.L99:
	li	a5,-67108864
	add	s4,s4,a5
	ble	s5,zero,.L96
	j	.L119
.L121:
	mv	a0,s1
	call	put_buffer
	lw	a3,20(s1)
	lw	a5,16(s1)
	j	.L104
.L117:
	add	a0,a3,a0
	lbu	a1,256(a0)
	li	a3,255
	sh	a1,4(a2)
	bgtu	a4,a3,.L124
	addi	s3,a5,-1
	slli	s2,a4,1
	ble	s3,zero,.L96
	sw	s2,4(s1)
	sw	s3,12(s1)
	j	.L92
.L122:
	mv	a0,s1
	call	put_buffer
	lw	a3,20(s1)
	j	.L106
.L123:
	mv	a0,s1
	call	put_buffer
	lw	a4,20(s1)
	lw	a3,8(s1)
	lw	a5,16(s1)
	j	.L100
.L124:
	sw	a4,4(s1)
	j	.L92
	.size	biari_encode_symbol, .-biari_encode_symbol
	.align	1
	.globl	writeMB_Pskip_flagInfo_CABAC
	.type	writeMB_Pskip_flagInfo_CABAC, @function
writeMB_Pskip_flagInfo_CABAC:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	lw	a5,28(a2)
	mv	s1,a2
	lw	s2,20(a2)
	lw	a4,4(a0)
	lw	a2,0(a5)
	lw	a5,16(s1)
	lw	a3,12(s1)
	addi	s2,s2,1
	snez	a4,a4
	add	s2,s2,a2
	slli	a5,a5,4
	mv	s4,a1
	mv	s3,a0
	sub	a5,a5,a3
	sw	a4,16(a0)
	addi	a2,a0,120
	slli	s2,s2,3
	mv	a0,s1
	li	a1,1
	add	s2,s2,a5
	call	biari_encode_symbol
	li	a5,1
	sw	a5,8(s3)
	sw	zero,24(s4)
	lw	a4,8(s3)
	sub	a5,a5,a4
	sw	a5,4(s4)
	lw	a3,28(s1)
	lw	a5,20(s1)
	lw	a4,16(s1)
	lw	a2,0(a3)
	lw	a3,12(s1)
	addi	a5,a5,1
	add	a5,a5,a2
	slli	a4,a4,4
	slli	a5,a5,3
	sub	a4,a4,a3
	add	a5,a5,a4
	sub	a5,a5,s2
	sw	a5,12(s4)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.size	writeMB_Pskip_flagInfo_CABAC, .-writeMB_Pskip_flagInfo_CABAC
	.align	1
	.globl	ue_linfo
	.type	ue_linfo, @function
ue_linfo:
	addi	sp,sp,-16
	addi	a0,a0,1
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	srai	a4,a0,1
	li	a5,0
	li	a3,31
.L128:
	beq	a4,zero,.L133
	addi	a5,a5,1
	srai	a4,a4,1
	bne	a5,a3,.L128
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a5,-2147483648
	li	a3,63
	sw	a3,0(a1)
	sub	a0,a0,a5
	sw	a0,0(a2)
	addi	sp,sp,16
	jr	ra
.L133:
	slli	a3,a5,1
	li	a4,1
	lw	ra,12(sp)
	lw	s0,8(sp)
	add	a3,a3,a4
	sll	a5,a4,a5
	sw	a3,0(a1)
	sub	a0,a0,a5
	sw	a0,0(a2)
	addi	sp,sp,16
	jr	ra
	.size	ue_linfo, .-ue_linfo
	.align	1
	.globl	symbol2uvlc
	.type	symbol2uvlc, @function
symbol2uvlc:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,12(a0)
	lw	a3,16(a0)
	li	a4,1
	srai	a5,a5,1
	sll	a4,a4,a5
	addi	a5,a4,-1
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,20(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	symbol2uvlc, .-symbol2uvlc
	.align	1
	.globl	writeUVLC2buffer
	.type	writeUVLC2buffer, @function
writeUVLC2buffer:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,12(a0)
	li	a4,32
	bgt	a5,a4,.L149
	ble	a5,zero,.L136
	addi	a5,a5,-1
	li	a3,1
	sll	a3,a3,a5
	li	a2,0
	li	t1,8
	j	.L142
.L160:
	sw	a5,8(a1)
	lw	a5,12(a0)
	addi	a2,a2,1
	ble	a5,a2,.L136
.L142:
	lbu	a5,12(a1)
	slli	a5,a5,1
	andi	a5,a5,0xff
	sb	a5,12(a1)
	lw	a4,20(a0)
	ori	a5,a5,1
	and	a4,a3,a4
	beq	a4,zero,.L139
	sb	a5,12(a1)
.L139:
	lw	a5,8(a1)
	srli	a3,a3,1
	addi	a5,a5,-1
	bne	a5,zero,.L160
	lw	a4,4(a1)
	lw	a5,16(a1)
	lbu	a6,12(a1)
	addi	a7,a4,1
	sw	t1,8(a1)
	sw	a7,4(a1)
	add	a5,a5,a4
	sb	a6,0(a5)
	sb	zero,12(a1)
	lw	a5,12(a0)
	addi	a2,a2,1
	bgt	a5,a2,.L142
.L136:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L149:
	li	a3,0
	li	a7,8
	j	.L137
.L162:
	sw	a4,8(a1)
	lw	a5,12(a0)
	addi	a3,a3,1
	addi	a5,a5,-32
	ble	a5,a3,.L161
.L137:
	lbu	a5,12(a1)
	lw	a4,8(a1)
	slli	a5,a5,1
	andi	a5,a5,0xff
	sb	a5,12(a1)
	addi	a4,a4,-1
	bne	a4,zero,.L162
	lw	a2,4(a1)
	lw	a4,16(a1)
	sw	a7,8(a1)
	addi	a6,a2,1
	sw	a6,4(a1)
	add	a4,a4,a2
	sb	a5,0(a4)
	sb	zero,12(a1)
	lw	a5,12(a0)
	addi	a3,a3,1
	addi	a5,a5,-32
	bgt	a5,a3,.L137
.L161:
	li	a2,0
	li	a3,-2147483648
	li	t3,8
	li	a6,32
	j	.L148
.L163:
	sw	a5,8(a1)
.L147:
	addi	a2,a2,1
	beq	a2,a6,.L136
.L148:
	lbu	a5,12(a1)
	slli	a5,a5,1
	andi	a5,a5,0xff
	sb	a5,12(a1)
	lw	a4,20(a0)
	ori	a5,a5,1
	and	a4,a3,a4
	beq	a4,zero,.L145
	sb	a5,12(a1)
.L145:
	lw	a5,8(a1)
	srli	a3,a3,1
	addi	a5,a5,-1
	bne	a5,zero,.L163
	lw	a4,4(a1)
	lw	a5,16(a1)
	lbu	a7,12(a1)
	addi	t1,a4,1
	sw	t3,8(a1)
	sw	t1,4(a1)
	add	a5,a5,a4
	sb	a7,0(a5)
	sb	zero,12(a1)
	j	.L147
	.size	writeUVLC2buffer, .-writeUVLC2buffer
	.align	1
	.globl	writeSE_UVLC
	.type	writeSE_UVLC, @function
writeSE_UVLC:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,4(a0)
	li	a3,31
	addi	a2,a5,1
	srai	a4,a2,1
	li	a5,0
.L165:
	beq	a4,zero,.L170
	addi	a5,a5,1
	srai	a4,a4,1
	bne	a5,a3,.L165
	li	a5,-2147483648
	addi	a4,a5,-1
	mv	a6,a5
	li	a3,63
	j	.L166
.L170:
	slli	a3,a5,1
	li	a4,1
	srai	a6,a3,1
	sll	a6,a4,a6
	add	a3,a3,a4
	sll	a5,a4,a5
	addi	a4,a6,-1
.L166:
	sub	a5,a2,a5
	and	a4,a5,a4
	or	a4,a4,a6
	sw	a4,20(a0)
	sw	a5,16(a0)
	sw	a3,12(a0)
	call	writeUVLC2buffer
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	writeSE_UVLC, .-writeSE_UVLC
	.align	1
	.globl	writeMBLayerPslice_CAVLC
	.type	writeMBLayerPslice_CAVLC, @function
writeMBLayerPslice_CAVLC:
	addi	sp,sp,-64
	li	a5,4096
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	add	s1,a0,a5
	lw	a5,76(s1)
	lw	a4, 736(tp)
	sw	a4, -20(s0)
	li	a4, 0
	li	a4,1
	addi	a5,a5,1
	sw	a5,76(s1)
	sw	a4,8(a1)
	lw	a5,-1684(s1)
	lw	a4,0(a1)
	addi	a0,s0,-52
	sw	zero,-52(s0)
	srli	a5,a5,4
	addi	a5,a5,-1
	sw	zero,4(a0)
	sw	zero,8(a0)
	sw	zero,12(a0)
	sw	zero,16(a0)
	sw	zero,20(a0)
	sw	zero,24(a0)
	sw	zero,28(a0)
	beq	a4,a5,.L178
.L172:
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L179
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	li	a0,0
	addi	sp,sp,64
	jr	ra
.L178:
	lw	a4,-1580(s1)
	lw	a5,-1680(s1)
	lw	a3,4(a1)
	addi	a4,a4,4
	srl	a5,a5,a4
	addi	a5,a5,-1
	bne	a3,a5,.L172
	lw	a5,76(s1)
	beq	a5,zero,.L172
	mv	a1,a2
	sw	a5,-48(s0)
	call	writeSE_UVLC
	sw	zero,76(s1)
	j	.L172
.L179:
	call	__stack_chk_fail
	.size	writeMBLayerPslice_CAVLC, .-writeMBLayerPslice_CAVLC
	.align	1
	.globl	biari_init_context
	.type	biari_init_context, @function
biari_init_context:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lbu	a5,0(a2)
	lbu	a3,1(a2)
	li	a4,63
	mul	a5,a5,a0
	srai	a5,a5,4
	add	a0,a5,a3
	ble	a0,a4,.L181
	li	a5,126
	bgt	a0,a5,.L186
.L182:
	addi	a0,a0,-64
	lw	ra,12(sp)
	lw	s0,8(sp)
	slli	a5,a0,16
	srli	a5,a5,16
	li	a4,1
	sh	a5,4(a1)
	sb	a4,6(a1)
	sw	zero,0(a1)
	addi	sp,sp,16
	jr	ra
.L181:
	ble	a0,zero,.L187
	li	a5,63
	sub	a5,a5,a0
	slli	a5,a5,16
	srli	a5,a5,16
	li	a4,0
.L188:
	lw	ra,12(sp)
	lw	s0,8(sp)
	sh	a5,4(a1)
	sb	a4,6(a1)
	sw	zero,0(a1)
	addi	sp,sp,16
	jr	ra
.L186:
	mv	a0,a5
	j	.L182
.L187:
	li	a0,1
	li	a5,63
	sub	a5,a5,a0
	slli	a5,a5,16
	srli	a5,a5,16
	li	a4,0
	j	.L188
	.size	biari_init_context, .-biari_init_context
	.align	1
	.globl	p_skip_mb_encode
	.type	p_skip_mb_encode, @function
p_skip_mb_encode:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lbu	a4,782(a0)
	li	a5,1
	mv	s1,a2
	mv	s2,a0
	mv	a2,a1
	beq	a4,a5,.L196
.L190:
	lw	a5,24(s1)
	mv	a0,s2
	mv	a1,s1
	jalr	a5
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L196:
	lw	a5,0(s1)
	bne	a5,zero,.L191
	lw	a5,4(s1)
	beq	a5,zero,.L190
.L191:
	mv	a0,a2
	li	a1,0
	sw	a2,-20(s0)
	call	biari_encode_symbol_final
	lw	a2,-20(s0)
	j	.L190
	.size	p_skip_mb_encode, .-p_skip_mb_encode
	.align	1
	.globl	put_bit_sw
	.type	put_bit_sw, @function
put_bit_sw:
	addi	sp,sp,-64
	sw	s0,56(sp)
	addi	s0,sp,64
	sw	s1,52(sp)
	sw	ra,60(sp)
	addi	a5,s0,-52
	mv	a4,a0
	lw	a3, 736(tp)
	sw	a3, -20(s0)
	li	a3, 0
	mv	s1,a1
	mv	a0,a5
	mv	a1,a2
	sw	a4,-32(s0)
	sw	s1,-40(s0)
	sw	zero,-52(s0)
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-36(s0)
	sw	zero,-28(s0)
	sw	zero,-24(s0)
	call	writeUVLC2buffer
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L200
	lw	ra,60(sp)
	lw	s0,56(sp)
	mv	a0,s1
	lw	s1,52(sp)
	addi	sp,sp,64
	jr	ra
.L200:
	call	__stack_chk_fail
	.size	put_bit_sw, .-put_bit_sw
	.align	1
	.globl	put_byte
	.type	put_byte, @function
put_byte:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a6,a0
	li	a3,128
	li	a0,0
	li	a2,8
	j	.L205
.L212:
	sw	a5,8(a1)
	addi	a0,a0,1
	beq	a0,a2,.L211
.L205:
	lbu	a5,12(a1)
	and	a4,a6,a3
	srli	a3,a3,1
	slli	a5,a5,1
	andi	a5,a5,0xff
	beq	a4,zero,.L202
	ori	a5,a5,1
.L202:
	lw	a4,8(a1)
	sb	a5,12(a1)
	addi	a5,a4,-1
	bne	a5,zero,.L212
	lw	a4,4(a1)
	lw	a5,16(a1)
	lbu	a7,12(a1)
	addi	t1,a4,1
	sw	a2,8(a1)
	sw	t1,4(a1)
	add	a5,a5,a4
	sb	a7,0(a5)
	sb	zero,12(a1)
	addi	a0,a0,1
	bne	a0,a2,.L205
.L211:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	put_byte, .-put_byte
	.align	1
	.globl	PutVlcUE_sw
	.type	PutVlcUE_sw, @function
PutVlcUE_sw:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	sw	s1,52(sp)
	addi	a3,a0,1
	lw	a5, 736(tp)
	sw	a5, -20(s0)
	li	a5, 0
	addi	a0,s0,-52
	sw	zero,-52(s0)
	srli	a5,a3,1
	sw	zero,4(a0)
	sw	zero,8(a0)
	sw	zero,16(a0)
	sw	zero,24(a0)
	sw	zero,28(a0)
	beq	a5,zero,.L217
	li	a4,0
.L215:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L215
	slli	a4,a4,1
	srai	a5,a4,1
	li	a2,1
	sll	a2,a2,a5
	addi	a5,a2,-1
	and	a5,a5,a3
	addi	s1,a4,1
	or	a5,a5,a2
.L214:
	sw	a5,-32(s0)
	sw	s1,-40(s0)
	call	writeUVLC2buffer
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L220
	lw	ra,60(sp)
	lw	s0,56(sp)
	mv	a0,s1
	lw	s1,52(sp)
	addi	sp,sp,64
	jr	ra
.L217:
	li	a5,1
	mv	s1,a5
	j	.L214
.L220:
	call	__stack_chk_fail
	.size	PutVlcUE_sw, .-PutVlcUE_sw
	.align	1
	.globl	PutVlcSE_sw
	.type	PutVlcSE_sw, @function
PutVlcSE_sw:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	sw	s1,52(sp)
	mv	a5,a0
	lw	a4, 736(tp)
	sw	a4, -20(s0)
	li	a4, 0
	addi	a0,s0,-52
	sw	zero,-52(s0)
	sw	zero,4(a0)
	sw	zero,8(a0)
	sw	zero,16(a0)
	sw	zero,24(a0)
	sw	zero,28(a0)
	slli	a2,a5,1
	ble	a5,zero,.L231
.L224:
	li	a4,0
.L225:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L225
	slli	a4,a4,1
	srai	a5,a4,1
	li	a3,1
	sll	a3,a3,a5
	addi	a5,a3,-1
	and	a5,a5,a2
	addi	s1,a4,1
	or	a5,a5,a3
.L223:
	sw	a5,-32(s0)
	sw	s1,-40(s0)
	call	writeUVLC2buffer
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L232
	lw	ra,60(sp)
	lw	s0,56(sp)
	mv	a0,s1
	lw	s1,52(sp)
	addi	sp,sp,64
	jr	ra
.L231:
	neg	a2,a5
	slli	a4,a2,1
	srli	a5,a4,1
	beq	a4,zero,.L227
	addi	a2,a4,1
	j	.L224
.L227:
	li	a5,1
	mv	s1,a5
	j	.L223
.L232:
	call	__stack_chk_fail
	.size	PutVlcSE_sw, .-PutVlcSE_sw
	.align	1
	.globl	initPrefixNAL_sw
	.type	initPrefixNAL_sw, @function
initPrefixNAL_sw:
	addi	sp,sp,-80
	sw	s1,68(sp)
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s2,64(sp)
	addi	s0,sp,80
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	addi	s1,s0,-68
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	sw	zero,-68(s0)
	sw	zero,-48(s0)
	li	s3,8
	mv	s4,a0
	sw	zero,4(s1)
	mv	a0,s1
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	s2,a1
	sw	s3,-56(s0)
	call	writeUVLC2buffer
	sw	zero,-68(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s2
	mv	a0,s1
	sw	zero,-48(s0)
	sw	s3,-56(s0)
	call	writeUVLC2buffer
	sw	zero,-68(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s2
	mv	a0,s1
	sw	zero,-48(s0)
	sw	s3,-56(s0)
	call	writeUVLC2buffer
	sw	zero,-68(s0)
	li	a5,1
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s2
	mv	a0,s1
	sw	a5,-48(s0)
	sw	s3,-56(s0)
	call	writeUVLC2buffer
	sw	zero,-68(s0)
	li	a5,14
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s2
	mv	a0,s1
	sw	a5,-48(s0)
	sw	s3,-56(s0)
	call	writeUVLC2buffer
	sw	zero,-68(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s2
	mv	a0,s1
	li	s5,128
	sw	s3,-56(s0)
	sw	s5,-48(s0)
	call	writeUVLC2buffer
	sw	zero,-68(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s2
	mv	a0,s1
	sw	s5,-48(s0)
	sw	s3,-56(s0)
	call	writeUVLC2buffer
	li	a5,4096
	add	s4,s4,a5
	lw	a5,392(s4)
	sw	zero,-68(s0)
	sw	zero,4(s1)
	slli	a5,a5,5
	addi	a5,a5,7
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s2
	mv	a0,s1
	sw	a5,-48(s0)
	sw	s3,-56(s0)
	call	writeUVLC2buffer
	sw	zero,-68(s0)
	li	a5,32
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s2
	mv	a0,s1
	sw	a5,-48(s0)
	sw	s3,-56(s0)
	call	writeUVLC2buffer
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L236
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s5,52(sp)
	li	a0,72
	addi	sp,sp,80
	jr	ra
.L236:
	call	__stack_chk_fail
	.size	initPrefixNAL_sw, .-initPrefixNAL_sw
	.align	1
	.globl	SliceHeader_sw
	.type	SliceHeader_sw, @function
SliceHeader_sw:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s3,76(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	ra,92(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s4,72(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	addi	s0,sp,96
	li	a3,256
	li	a4,1
	li	a5,4096
	lw	a6, 736(tp)
	sw	a6, -52(s0)
	li	a6, 0
	add	a5,a0,a5
	sh	a3,824(a0)
	sb	a4,826(a0)
	lw	a5,392(a5)
	mv	s3,a0
	mv	s6,a1
	mv	s5,a2
	li	s7,40
	bne	a5,zero,.L314
.L238:
	addi	s1,s0,-84
	sw	zero,-84(s0)
	sw	zero,-64(s0)
	li	s2,8
	mv	a0,s1
	mv	a1,s5
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	sw	s2,-72(s0)
	call	writeUVLC2buffer
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	zero,-64(s0)
	sw	s2,-72(s0)
	call	writeUVLC2buffer
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	zero,-64(s0)
	sw	s2,-72(s0)
	call	writeUVLC2buffer
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	li	s4,1
	sw	s2,-72(s0)
	sw	s4,-64(s0)
	call	writeUVLC2buffer
	lw	a4,820(s3)
	li	a5,18
	beq	a4,a5,.L315
	lbu	a5,824(s3)
	bne	a5,zero,.L316
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	s4,-64(s0)
	sw	s2,-72(s0)
	call	writeUVLC2buffer
.L240:
	sw	zero,-84(s0)
	li	a5,1
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	a5,-72(s0)
	sw	a5,-64(s0)
	call	writeUVLC2buffer
	lbu	a5,816(s3)
	sw	zero,-84(s0)
	sw	zero,4(s1)
	srli	s2,a5,1
	addi	a3,a5,6
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	addi	s2,s2,3
	li	a5,0
.L242:
	srli	s2,s2,1
	addi	a5,a5,1
	bne	s2,zero,.L242
	slli	s8,a5,1
	addi	a2,s8,1
	srai	a4,a2,1
	li	s4,1
	sll	a4,s4,a4
	addi	a5,a4,-1
	and	a5,a5,a3
	or	a5,a5,a4
	mv	a1,s5
	mv	a0,s1
	sw	a5,-64(s0)
	sw	a2,-72(s0)
	call	writeUVLC2buffer
	lbu	a3,508(s3)
	sw	zero,-84(s0)
	sw	zero,4(s1)
	add	a3,a3,s4
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	srli	a5,a3,1
	beq	a5,zero,.L278
	li	a4,0
.L244:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L244
	slli	a4,a4,1
	addi	s4,a4,1
	srai	a5,s4,1
	li	a4,1
	sll	a4,a4,a5
	addi	a5,a4,-1
	and	a5,a5,a3
	or	a5,a5,a4
	mv	a4,s4
.L243:
	mv	a1,s5
	mv	a0,s1
	sw	a4,-72(s0)
	sw	a5,-64(s0)
	call	writeUVLC2buffer
	lw	a5,836(s3)
	lbu	s9,227(s3)
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	a5,-64(s0)
	sw	s9,-72(s0)
	call	writeUVLC2buffer
	addi	a5,s8,2
	lbu	a4,240(s3)
	add	a5,a5,s9
	add	a5,a5,s7
	add	s4,a5,s4
	beq	a4,zero,.L317
	lw	a4,820(s3)
	li	a5,18
	beq	a4,a5,.L247
.L253:
	lbu	a5,228(s3)
	bne	a5,zero,.L249
	li	a5,1
	beq	s6,a5,.L252
	li	a5,2
	beq	s6,a5,.L251
.L252:
	lbu	s6,229(s3)
	lw	a4,828(s3)
	li	a5,1
.L312:
	sll	a5,a5,s6
	addi	a5,a5,-1
	sw	zero,-84(s0)
	and	a5,a5,a4
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	sw	a5,800(s3)
	mv	a1,s5
	mv	a0,s1
	sw	s6,-72(s0)
	sw	a5,-64(s0)
	add	s4,s4,s6
	call	writeUVLC2buffer
.L249:
	lbu	s7,816(s3)
	li	a5,1
	beq	s7,a5,.L318
.L255:
	li	a5,2
	beq	s7,a5,.L266
	lbu	s6,825(s3)
	lbu	a5,512(s3)
	sub	s6,s6,a5
	snez	s6,s6
.L257:
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	li	s7,1
	mv	a1,s5
	mv	a0,s1
	sw	s6,-64(s0)
	sw	s7,-72(s0)
	add	s4,s4,s7
	call	writeUVLC2buffer
	bne	s6,zero,.L258
	lbu	a5,816(s3)
.L259:
	li	s6,1
	bleu	a5,s6,.L319
.L266:
	lbu	a5,824(s3)
	beq	a5,zero,.L267
	lw	a4,820(s3)
	li	a5,18
	beq	a4,a5,.L320
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	li	a5,1
	mv	a1,s5
	mv	a0,s1
	sw	zero,-64(s0)
	sw	a5,-72(s0)
	addi	s4,s4,1
	call	writeUVLC2buffer
.L267:
	lbu	a5,510(s3)
	beq	a5,zero,.L269
	lbu	a4,816(s3)
	li	a5,2
	beq	a4,a5,.L269
	lbu	a3,805(s3)
	sw	zero,-84(s0)
	sw	zero,4(s1)
	addi	a3,a3,1
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	srli	a5,a3,1
	beq	a5,zero,.L281
	li	a4,0
.L271:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L271
	slli	a4,a4,1
	addi	s6,a4,1
	srai	a5,s6,1
	li	a4,1
	sll	a4,a4,a5
	addi	a5,a4,-1
	and	a5,a5,a3
	or	a5,a5,a4
	mv	a4,s6
.L270:
	mv	a1,s5
	mv	a0,s1
	sw	a4,-72(s0)
	sw	a5,-64(s0)
	add	s4,s4,s6
	call	writeUVLC2buffer
.L269:
	lbu	a5,516(s3)
	li	a0,30
	mv	a1,s5
	sub	a0,a0,a5
	call	PutVlcSE_sw
	lbu	a5,525(s3)
	add	s4,a0,s4
	bne	a5,zero,.L321
.L272:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L322
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	mv	a0,s4
	lw	s4,72(sp)
	addi	sp,sp,96
	jr	ra
.L316:
	li	a5,65
.L311:
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	s2,-72(s0)
	sw	a5,-64(s0)
	call	writeUVLC2buffer
	j	.L240
.L317:
	sw	zero,-84(s0)
	li	s7,1
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	s7,-64(s0)
	sw	s7,-72(s0)
	call	writeUVLC2buffer
	beq	s6,s7,.L323
	li	a5,2
	beq	s6,a5,.L324
	lw	a4,820(s3)
	li	a5,18
	addi	s4,s4,1
	beq	a4,a5,.L247
.L313:
	lbu	a5,228(s3)
	beq	a5,zero,.L252
	lbu	s7,816(s3)
	li	a5,1
	bne	s7,a5,.L255
.L318:
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	zero,-64(s0)
	sw	s7,-72(s0)
	call	writeUVLC2buffer
	lbu	a5,816(s3)
	li	a4,2
	addi	s4,s4,1
	beq	a5,a4,.L266
	lbu	s6,825(s3)
	lbu	a4,512(s3)
	sub	s6,s6,a4
	snez	s6,s6
	bne	a5,s7,.L257
	lbu	a5,826(s3)
	lbu	a4,513(s3)
	sub	a5,a5,a4
	snez	a5,a5
	or	s6,s6,a5
	j	.L257
.L323:
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	zero,-64(s0)
	sw	s6,-72(s0)
	call	writeUVLC2buffer
	lw	a4,820(s3)
	li	a5,18
	addi	s4,s4,2
	bne	a4,a5,.L313
.L247:
	sw	zero,-84(s0)
	li	a5,1
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	a5,-72(s0)
	sw	a5,-64(s0)
	addi	s4,s4,1
	call	writeUVLC2buffer
	j	.L253
.L314:
	mv	a1,a2
	call	initPrefixNAL_sw
	li	s7,112
	j	.L238
.L321:
	lbu	a4,806(s3)
	sw	zero,-84(s0)
	sw	zero,4(s1)
	addi	a4,a4,1
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	srli	a5,a4,1
	beq	a5,zero,.L282
.L274:
	srli	a5,a5,1
	addi	s2,s2,1
	bne	a5,zero,.L274
	slli	s2,s2,1
	addi	s2,s2,1
	srai	a5,s2,1
	li	a3,1
	sll	a3,a3,a5
	addi	a5,a3,-1
	and	a5,a5,a4
	or	a5,a5,a3
	mv	a4,s2
.L273:
	mv	a0,s1
	mv	a1,s5
	sw	a4,-72(s0)
	sw	a5,-64(s0)
	call	writeUVLC2buffer
	lbu	a4,806(s3)
	li	a5,1
	add	s4,s4,s2
	beq	a4,a5,.L272
	lw	a0,808(s3)
	mv	a1,s5
	call	PutVlcSE_sw
	mv	s1,a0
	lw	a0,812(s3)
	mv	a1,s5
	call	PutVlcSE_sw
	add	s1,s1,a0
	add	s4,s4,s1
	j	.L272
.L319:
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	zero,-64(s0)
	sw	s6,-72(s0)
	call	writeUVLC2buffer
	lbu	a5,816(s3)
	bne	a5,s6,.L325
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	zero,-64(s0)
	sw	a5,-72(s0)
	addi	s4,s4,2
	call	writeUVLC2buffer
	j	.L266
.L258:
	lbu	a3,825(s3)
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	srli	a5,a3,1
	beq	a5,zero,.L279
	li	a4,0
.L261:
	srli	a5,a5,1
	addi	a4,a4,1
	bne	a5,zero,.L261
	slli	a4,a4,1
	addi	s6,a4,1
	srai	a4,s6,1
	li	a5,1
	sll	a5,a5,a4
	addi	s7,a5,-1
	and	s7,s7,a3
	or	s7,s7,a5
	mv	a5,s6
.L260:
	mv	a1,s5
	mv	a0,s1
	sw	a5,-72(s0)
	sw	s7,-64(s0)
	call	writeUVLC2buffer
	lbu	a5,816(s3)
	li	a4,1
	add	s4,s4,s6
	bne	a5,a4,.L259
	lbu	a3,826(s3)
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	srli	a4,a3,1
	beq	a4,zero,.L280
	li	a5,0
.L263:
	srli	a4,a4,1
	addi	a5,a5,1
	bne	a4,zero,.L263
	slli	a5,a5,1
	addi	s6,a5,1
	srai	a5,s6,1
	li	a4,1
	sll	a4,a4,a5
	addi	a5,a4,-1
	and	a5,a5,a3
	or	a5,a5,a4
	mv	a4,s6
.L262:
	mv	a1,s5
	mv	a0,s1
	sw	a5,-64(s0)
	sw	a4,-72(s0)
	call	writeUVLC2buffer
	lbu	a5,816(s3)
	add	s4,s4,s6
	j	.L259
.L315:
	li	a5,101
	j	.L311
.L324:
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	s7,-64(s0)
	sw	s7,-72(s0)
	call	writeUVLC2buffer
	lw	a4,820(s3)
	li	a5,18
	addi	s4,s4,2
	beq	a4,a5,.L247
	lbu	a5,228(s3)
	bne	a5,zero,.L249
.L251:
	lbu	s6,229(s3)
	lw	a4,832(s3)
	li	a5,1
	j	.L312
.L320:
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	li	s6,1
	mv	a1,s5
	mv	a0,s1
	sw	zero,-64(s0)
	sw	s6,-72(s0)
	call	writeUVLC2buffer
	sw	zero,-84(s0)
	sw	zero,4(s1)
	sw	zero,8(s1)
	sw	zero,16(s1)
	sw	zero,24(s1)
	sw	zero,28(s1)
	mv	a1,s5
	mv	a0,s1
	sw	zero,-64(s0)
	sw	s6,-72(s0)
	addi	s4,s4,2
	call	writeUVLC2buffer
	j	.L267
.L278:
	mv	a5,s4
	mv	a4,s4
	j	.L243
.L325:
	add	s4,s4,s6
	j	.L266
.L279:
	mv	a5,s7
	mv	s6,s7
	j	.L260
.L282:
	li	a5,1
	mv	a4,a5
	mv	s2,a5
	j	.L273
.L281:
	li	a5,1
	mv	a4,a5
	mv	s6,a5
	j	.L270
.L280:
	mv	a4,a5
	mv	s6,a5
	j	.L262
.L322:
	call	__stack_chk_fail
	.size	SliceHeader_sw, .-SliceHeader_sw
	.align	1
	.globl	writeVlcByteAlign
	.type	writeVlcByteAlign, @function
writeVlcByteAlign:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,8(a0)
	li	a5,7
	bgt	a4,a5,.L326
	lbu	a5,12(a0)
	li	a2,8
	lw	a1,4(a0)
	sub	a6,a2,a4
	li	a3,255
	sra	a3,a3,a6
	sll	a5,a5,a4
	lw	a4,16(a0)
	or	a5,a5,a3
	andi	a5,a5,0xff
	addi	a3,a1,1
	sb	a5,12(a0)
	sw	a3,4(a0)
	add	a4,a4,a1
	sb	a5,0(a4)
	sw	a2,8(a0)
.L326:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	writeVlcByteAlign, .-writeVlcByteAlign
	.align	1
	.globl	SODBtoRBSP
	.type	SODBtoRBSP, @function
SODBtoRBSP:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lbu	a5,12(a0)
	lw	a2,4(a0)
	lw	a3,8(a0)
	lw	a4,16(a0)
	slli	a5,a5,1
	ori	a5,a5,1
	addi	a1,a2,1
	andi	a5,a5,0xff
	addi	a3,a3,-1
	sw	a1,4(a0)
	sll	a5,a5,a3
	add	a4,a4,a2
	sb	a5,0(a4)
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a5,8
	sb	zero,12(a0)
	sw	a5,8(a0)
	addi	sp,sp,16
	jr	ra
	.size	SODBtoRBSP, .-SODBtoRBSP
	.align	1
	.globl	RBSPtoEBSP
	.type	RBSPtoEBSP, @function
RBSPtoEBSP:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s3,a2
	mv	s2,a3
	mv	a2,a3
	mv	s4,a0
	mv	s1,a1
	call	memcpy
	bge	s2,s3,.L338
	add	a2,s1,s3
	add	a1,s1,s2
	mv	a0,s2
	li	a3,0
	li	t1,2
	li	a7,3
.L336:
	lbu	a4,0(a1)
	add	a5,s4,a0
	addi	a6,a0,1
	sb	a4,0(a5)
	addi	a1,a1,1
	beq	a4,zero,.L335
	mv	a0,a6
	li	a3,0
	bne	a1,a2,.L336
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L335:
	addi	a3,a3,1
	beq	a1,a2,.L341
	bne	a3,t1,.L334
	lbu	a5,0(a1)
	add	a4,s4,a6
	bgtu	a5,a7,.L334
	sb	a7,0(a4)
	addi	a6,a0,2
	li	a3,0
.L334:
	mv	a0,a6
	j	.L336
.L341:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	mv	a0,a6
	addi	sp,sp,32
	jr	ra
.L338:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	mv	a0,s2
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.size	RBSPtoEBSP, .-RBSPtoEBSP
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: currMB MALLOC error!\n\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: eep MALLOC error!\n\n"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: code_buffer MALLOC error!\n\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: output_buf MALLOC error!\n\n"
	.text
	.align	1
	.globl	_PskipFrameEncode
	.type	_PskipFrameEncode, @function
_PskipFrameEncode:
	addi	sp,sp,-112
	sw	s3,92(sp)
	li	s3,4096
	add	s3,a0,s3
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	ra,108(sp)
	sw	s4,88(sp)
	sw	s7,76(sp)
	sw	s11,60(sp)
	addi	s0,sp,112
	mv	s1,a0
	lw	a0,-948(s3)
	call	BitStreamWriteOffset
	lw	a3,-392(s3)
	lw	s2,-1684(s3)
	lw	a5,-1680(s3)
	lw	a4,-1580(s3)
	sw	a3,-96(s0)
	mv	s6,a0
	srli	s2,s2,4
	srli	s5,a5,4
	beq	a4,zero,.L344
	srli	s5,a5,5
.L344:
	lla	s7,kmalloc_caches
	lw	a0,36(s7)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,296
	call	kmalloc_trace
	li	s4,4096
	mv	s11,a0
	beq	a0,zero,.L446
	lw	a0,24(s7)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,40
	call	kmalloc_trace
	mv	s3,a0
	beq	a0,zero,.L447
	lw	a0,40(s7)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,1024
	sw	zero,0(s3)
	sw	zero,4(s3)
	sw	zero,8(s3)
	sw	zero,12(s3)
	sw	zero,16(s3)
	sw	zero,20(s3)
	sw	zero,24(s3)
	sw	zero,28(s3)
	sw	zero,32(s3)
	sw	zero,36(s3)
	call	kmalloc_trace
	sw	a0,-84(s0)
	beq	a0,zero,.L448
	li	a2,1024
	li	a1,0
	sw	s10,64(sp)
	call	memset
	lw	a0,20(s7)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,20
	call	kmalloc_trace
	mv	s10,a0
	beq	a0,zero,.L449
	lw	a0,40(s7)
	li	a1,4096
	sw	zero,0(s10)
	sw	zero,4(s10)
	sw	zero,8(s10)
	sw	zero,12(s10)
	sw	zero,16(s10)
	addi	a1,a1,-576
	li	a2,1024
	call	kmalloc_trace
	mv	s7,a0
	beq	a0,zero,.L450
	li	a2,1024
	li	a1,0
	sw	s8,72(sp)
	call	memset
	lw	a5,-84(s0)
	lbu	a1,844(s1)
	li	s8,8
	sw	a5,16(s10)
	sb	zero,12(s10)
	sw	s8,8(s10)
	mv	a2,s10
	mv	a0,s1
	call	SliceHeader_sw
	add	a4,s1,s4
	lw	s4,392(a4)
	lbu	t3,782(s1)
	li	a3,1
	snez	s4,s4
	neg	s4,s4
	andi	a5,s4,9
	addi	a5,a5,4
	sw	a5,-88(s0)
	beq	t3,a3,.L451
	lla	a3,writeMBLayerPslice_CAVLC
	sw	zero,76(a4)
	sw	a3,28(s11)
	beq	s5,zero,.L381
	sw	s9,68(sp)
	li	s9,0
	beq	s2,zero,.L452
.L387:
	li	s4,0
.L386:
	lw	a5,28(s11)
	sw	s4,0(s11)
	sw	s9,4(s11)
	mv	a2,s10
	mv	a1,s11
	mv	a0,s1
	addi	s4,s4,1
	jalr	a5
	bne	s2,s4,.L386
	addi	s9,s9,1
	bne	s5,s9,.L387
	sw	zero,-100(s0)
.L378:
	lbu	t3,782(s1)
	li	a4,1
	beq	t3,a4,.L453
	lw	s9,68(sp)
.L381:
	bne	t3,zero,.L389
.L455:
	lbu	a4,12(s10)
	lw	a1,4(s10)
	lw	a2,8(s10)
	lw	a3,16(s10)
	slli	a4,a4,1
	ori	a4,a4,1
	addi	a0,a1,1
	addi	a2,a2,-1
	andi	a4,a4,0xff
	sw	a0,4(s10)
	sll	a4,a4,a2
	add	a3,a3,a1
	sb	a4,0(a3)
	lw	a2,4(s10)
	lw	a3,-88(s0)
	lw	a1,16(s10)
	li	a4,8
	sw	a4,8(s10)
	sb	zero,12(s10)
	mv	a0,s7
	call	RBSPtoEBSP
	li	a4,4096
	add	s1,s1,a4
	lw	a3,-948(s1)
	mv	s2,a0
	lw	a0,-964(s1)
	lw	a3,36(a3)
	add	a4,s2,s6
	add	a0,a0,s6
	bleu	a4,a3,.L393
.L456:
	sub	s4,a3,s6
	mv	a2,s4
	sub	a3,s6,a3
	mv	a1,s7
	add	s5,a3,s2
	call	memcpy
	lw	a0,-964(s1)
	mv	a2,s5
	add	a1,s7,s4
	call	memcpy
	lbu	a4,-1772(s1)
	beq	a4,zero,.L454
.L396:
	mv	a0,s11
	call	kfree
.L395:
	mv	a0,s3
	call	kfree
	mv	a0,s10
	call	kfree
	lw	a0,-84(s0)
	call	kfree
	mv	a0,s7
	call	kfree
	lw	s8,72(sp)
	lw	s10,64(sp)
.L426:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s7,76(sp)
	lw	s11,60(sp)
	mv	a0,s6
	mv	a1,s2
	lw	s6,80(sp)
	lw	s2,96(sp)
	addi	sp,sp,112
	jr	ra
.L452:
	lbu	t3,782(s1)
	lw	s9,68(sp)
	beq	t3,zero,.L455
.L389:
	li	a1,1
	mv	a0,s3
	call	biari_encode_symbol_final
	mv	a0,s3
	call	arienco_done_encoding
	lw	a4,12(s3)
	lw	a3,-88(s0)
	lw	a2,4(s10)
	lw	a1,16(s10)
	sw	a4,8(s10)
	sb	zero,12(s10)
	mv	a0,s7
	call	RBSPtoEBSP
	li	a4,4096
	add	s1,s1,a4
	lw	a3,-948(s1)
	mv	s2,a0
	lw	a0,-964(s1)
	lw	a3,36(a3)
	add	a4,s2,s6
	add	a0,a0,s6
	bgtu	a4,a3,.L456
.L393:
	mv	a2,s2
	mv	a1,s7
	call	memcpy
	lbu	a4,-1772(s1)
	bne	a4,zero,.L396
	lw	a1,-964(s1)
	lw	a0,-96(s0)
	li	a3,4
	add	a1,a1,s6
	mv	a2,s2
	call	__EncAdapterMemFlushCache
	mv	a0,s11
	call	kfree
	j	.L395
.L453:
	li	a4,12288
	add	a4,s1,a4
	lw	a4,-1660(a4)
	beq	a4,zero,.L457
	lw	s9,68(sp)
.L384:
	ble	a4,zero,.L389
	li	a4,12288
	add	a4,s1,a4
	li	a1,4096
	lw	a3,-1672(a4)
	lw	t1,-1680(a4)
	lw	a7,-1676(a4)
	lw	a0,-1664(a4)
	lw	a2,-1668(a4)
	add	a1,s1,a1
	lw	a4,-1072(a1)
	sw	a3,16(s3)
	sw	t1,4(s3)
	sw	a7,12(s3)
	sw	a0,20(s3)
	sw	a2,0(s3)
	li	a3,0
	beq	a4,zero,.L391
	lw	a2,-100(s0)
.L390:
	lw	a4,-1076(a1)
	lw	a5,16(s10)
	add	a4,a4,a3
	lbu	a4,0(a4)
	add	a5,a5,a2
	add	a5,a5,a3
	sb	a4,0(a5)
	lw	a5,-1072(a1)
	addi	a3,a3,1
	bgtu	a5,a3,.L390
.L391:
	li	a4,12288
	add	a4,s1,a4
	lw	a3,-1660(a4)
	addi	a3,a3,1
	sw	a3,-1660(a4)
	lbu	t3,782(s1)
	beq	t3,zero,.L455
	j	.L389
.L451:
	lw	a3,8(s10)
	li	a4,7
	ble	a3,a4,.L458
.L363:
	lbu	a4,805(s1)
	lw	a1,4(s10)
	lw	s8,16(s10)
	slli	a7,a4,5
	add	a7,a7,a4
	li	t5,-1
	li	t1,17
	addi	a0,s10,4
	slli	a7,a7,1
	li	a2,510
	lla	a3,writeMB_Pskip_flagInfo_CABAC
	lla	a4,writeMBLayerPSlice
	sw	t5,20(s3)
	sw	t1,12(s3)
	sw	a0,28(s3)
	sw	zero,0(s3)
	sw	zero,16(s3)
	sw	zero,8(s3)
	sw	zero,36(s3)
	sw	zero,32(s3)
	neg	t4,a7
	sw	a1,-100(s0)
	sw	s8,24(s3)
	sw	a2,4(s3)
	sw	a3,20(s11)
	sw	a4,24(s11)
	addi	t1,s11,88
	addi	t0,s11,352
	lla	t6,.LANCHOR0+436
	li	a0,63
	li	t5,126
.L364:
	add	a2,t6,a7
	addi	a4,t1,-88
	j	.L369
.L460:
	ble	a5,t5,.L366
	li	a6,126
.L366:
	addi	a6,a6,-64
	slli	a3,a6,16
	srli	a3,a3,16
	mv	a5,t3
	sb	a5,38(a4)
	sh	a3,36(a4)
	sw	zero,32(a4)
	addi	a4,a4,8
	addi	a2,a2,2
	beq	t1,a4,.L459
.L369:
	lbu	a6,0(a2)
	add	a3,t4,a2
	add	a3,a3,a7
	lbu	a3,1(a3)
	slli	a5,a6,4
	sub	a5,a5,a6
	srai	a5,a5,3
	add	a5,a5,a3
	mv	a6,a5
	mv	a3,a5
	bgt	a5,a0,.L460
	bgt	a5,zero,.L368
	li	a3,1
.L368:
	sub	a3,a0,a3
	slli	a3,a3,16
	srli	a3,a3,16
	li	a5,0
	sb	a5,38(a4)
	sh	a3,36(a4)
	sw	zero,32(a4)
	addi	a4,a4,8
	addi	a2,a2,2
	bne	t1,a4,.L369
.L459:
	addi	t1,t1,88
	addi	t4,t4,-22
	addi	a7,a7,22
	bne	t0,t1,.L364
	li	a4,12288
	add	a4,s1,a4
	lw	a4,-1660(a4)
	bne	a4,zero,.L371
	beq	s5,zero,.L461
	beq	s2,zero,.L462
	sw	s9,68(sp)
	sw	zero,0(s11)
	sw	zero,4(s11)
	sw	zero,-92(s0)
	li	s4,0
	li	s9,0
	li	s8,1
.L377:
	lw	a5,24(s11)
	mv	a2,s3
	mv	a1,s11
	mv	a0,s1
	addi	s4,s4,1
	jalr	a5
	beq	s2,s4,.L375
.L463:
	lbu	a5,782(s1)
	sw	s4,0(s11)
	sw	s9,4(s11)
	bne	a5,s8,.L377
	li	a1,0
	mv	a0,s3
	call	biari_encode_symbol_final
.L464:
	lw	a5,24(s11)
	mv	a2,s3
	mv	a1,s11
	mv	a0,s1
	addi	s4,s4,1
	jalr	a5
	bne	s2,s4,.L463
.L375:
	lw	a5,-92(s0)
	addi	a4,a5,1
	sw	a4,-92(s0)
	beq	s5,a4,.L378
	lbu	a5,782(s1)
	sw	zero,0(s11)
	sw	a4,4(s11)
	mv	s9,a4
	li	s4,0
	bne	a5,s8,.L377
	li	a1,0
	mv	a0,s3
	call	biari_encode_symbol_final
	j	.L464
.L457:
	lw	s8,16(s10)
	lw	a1,4(s10)
	lw	s9,68(sp)
.L380:
	lw	a5,-100(s0)
	lw	a4,4(s3)
	lw	a0,12(s3)
	sub	a2,a1,a5
	lw	s5,0(s3)
	lw	a1,20(s3)
	lw	a3,16(s3)
.L402:
	li	s2,12288
	add	s2,s1,s2
	sw	a4,-1680(s2)
	li	a4,4096
	sw	a1,-1664(s2)
	add	a4,s1,a4
	sw	a0,-1676(s2)
	sw	s5,-1668(s2)
	sw	a3,-1672(s2)
	lw	a5,-100(s0)
	lw	a0,-1076(a4)
	sw	a2,-1072(a4)
	add	a1,s8,a5
	call	memcpy
	lw	a4,-1660(s2)
	addi	a4,a4,1
	sw	a4,-1660(s2)
	lbu	t3,782(s1)
	beq	t3,zero,.L455
	j	.L389
.L458:
	lbu	a4,12(s10)
	lw	a1,4(s10)
	sub	a0,s8,a3
	li	a2,255
	sll	a4,a4,a3
	sra	a2,a2,a0
	lw	a3,16(s10)
	or	a4,a4,a2
	andi	a4,a4,0xff
	addi	a2,a1,1
	sb	a4,12(s10)
	sw	a2,4(s10)
	add	a3,a3,a1
	sb	a4,0(a3)
	sw	s8,8(s10)
	j	.L363
.L371:
	li	a3,4096
	add	a3,s1,a3
	lw	a3,-1072(a3)
	lbu	t3,782(s1)
	li	a2,1
	add	a3,a3,a1
	sw	a3,4(s10)
	beq	t3,a2,.L384
	beq	t3,zero,.L455
	j	.L389
.L454:
	lw	a1,-964(s1)
	mv	a2,s4
	lw	s4,-96(s0)
	add	a1,a1,s6
	li	a3,4
	mv	a0,s4
	call	__EncAdapterMemFlushCache
	lw	a1,-964(s1)
	mv	a0,s4
	mv	a2,s5
	li	a3,4
	call	__EncAdapterMemFlushCache
	mv	a0,s11
	call	kfree
	j	.L395
.L462:
	lbu	t3,782(s1)
	li	a4,1
	beq	t3,a4,.L380
	beq	t3,zero,.L455
	j	.L389
.L461:
	lbu	t3,782(s1)
	li	a4,1
	bne	t3,a4,.L381
	li	a2,0
	li	a3,0
	li	a1,-1
	li	a0,17
	li	a4,510
	j	.L402
.L446:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,3
	bleu	a4,a5,.L465
.L347:
	li	s6,0
	li	s2,0
	j	.L426
.L450:
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	li	a4,3
	bleu	a3,a4,.L359
	mv	a0,s11
	call	kfree
	mv	a0,s3
	call	kfree
	mv	a0,s10
	call	kfree
	lw	a0,-84(s0)
	call	kfree
	lw	s10,64(sp)
.L354:
	li	s2,0
	li	s6,0
	j	.L426
.L448:
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	li	a4,3
	bleu	a3,a4,.L353
	mv	a0,s11
	call	kfree
	mv	a0,s3
	call	kfree
	j	.L354
.L449:
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	li	a4,3
	bleu	a3,a4,.L466
	mv	a0,s11
	call	kfree
	mv	a0,s3
	call	kfree
	lw	a0,-84(s0)
	call	kfree
	lw	s10,64(sp)
	j	.L354
.L447:
	lla	a4,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(a4)
	li	a4,3
	bleu	a3,a4,.L467
	mv	a0,s11
	call	kfree
	j	.L347
.L465:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1083
	lla	a3,.LANCHOR0+416
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	j	.L347
.L359:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+416
	li	a4,1116
	lla	a2,.LC0
	lla	a0,.LC4
	call	_printk
.L357:
	mv	a0,s11
	call	kfree
	bne	s3,zero,.L468
	bne	s10,zero,.L469
	lw	a5,-84(s0)
	beq	a5,zero,.L439
	mv	a0,a5
	call	kfree
	lw	s10,64(sp)
	j	.L347
.L466:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+416
	li	a4,1107
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	j	.L357
.L468:
	mv	a0,s3
	call	kfree
	bne	s10,zero,.L399
	lw	a0,-84(s0)
	beq	a0,zero,.L441
.L442:
	call	kfree
	lw	s10,64(sp)
	j	.L354
.L469:
	mv	a0,s10
	call	kfree
	lw	a0,-84(s0)
	bne	a0,zero,.L442
.L439:
	lw	s10,64(sp)
	j	.L347
.L353:
	lla	a4,CDC_LOG_LEVEL_NAME
	sw	s10,64(sp)
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+416
	li	a4,1098
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
.L351:
	sw	zero,-84(s0)
	li	s10,0
	j	.L357
.L467:
	sw	s10,64(sp)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+416
	li	a4,1090
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	j	.L351
.L399:
	mv	a0,s10
	call	kfree
	lw	a5,-84(s0)
	beq	a5,zero,.L441
	mv	a0,a5
	j	.L442
.L441:
	lw	s10,64(sp)
	j	.L354
	.size	_PskipFrameEncode, .-_PskipFrameEncode
	.globl	assignSE2partition_DP
	.globl	assignSE2partition_NoDP
	.globl	assignSE2partition
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	rLPS_table_64x4, @object
	.size	rLPS_table_64x4, 256
rLPS_table_64x4:
	.ascii	"\200\260\320\360"
	.ascii	"\200\247\305\343"
	.ascii	"\200\236\273\330"
	.ascii	"{\226\262\315"
	.ascii	"t\216\251\303"
	.ascii	"o\207\240\271"
	.ascii	"i\200\230\257"
	.ascii	"dz\220\246"
	.ascii	"_t\211\236"
	.ascii	"Zn\202\226"
	.ascii	"Uh{\216"
	.ascii	"Qcu\207"
	.ascii	"M^o\200"
	.ascii	"IYiz"
	.ascii	"EUdt"
	.ascii	"BP_n"
	.ascii	">LZh"
	.ascii	";HVc"
	.ascii	"8EQ^"
	.ascii	"5AMY"
	.ascii	"3>IU"
	.ascii	"0;EP"
	.ascii	".8BL"
	.ascii	"+5?H"
	.ascii	")2;E"
	.ascii	"'08A"
	.ascii	"%-6>"
	.ascii	"#+3;"
	.ascii	"!)08"
	.ascii	" '.5"
	.ascii	"\036%+2"
	.ascii	"\035#)0"
	.ascii	"\033!'-"
	.ascii	"\032\037%+"
	.ascii	"\030\036#)"
	.ascii	"\027\034!'"
	.ascii	"\026\033 %"
	.ascii	"\025\032\036#"
	.ascii	"\024\030\035!"
	.ascii	"\023\027\033\037"
	.ascii	"\022\026\032\036"
	.ascii	"\021\025\031\034"
	.ascii	"\020\024\027\033"
	.ascii	"\017\023\026\031"
	.ascii	"\016\022\025\030"
	.ascii	"\016\021\024\027"
	.ascii	"\r\020\023\026"
	.ascii	"\f\017\022\025"
	.ascii	"\f\016\021\024"
	.ascii	"\013\016\020\023"
	.ascii	"\013\r\017\022"
	.ascii	"\n\f\017\021"
	.ascii	"\n\f\016\020"
	.ascii	"\t\013\r\017"
	.ascii	"\t\013\f\016"
	.ascii	"\b\n\f\016"
	.ascii	"\b\t\013\r"
	.ascii	"\007\t\013\f"
	.ascii	"\007\t\n\f"
	.ascii	"\007\b\n\013"
	.ascii	"\006\b\t\013"
	.ascii	"\006\007\t\n"
	.ascii	"\006\007\b\t"
	.ascii	"\002\002\002\002"
	.type	AC_next_state_MPS_64, @object
	.size	AC_next_state_MPS_64, 64
AC_next_state_MPS_64:
	.ascii	"\001\002\003\004\005\006\007\b\t\n\013\f\r\016\017\020\021\022"
	.ascii	"\023\024\025\026\027\030\031\032\033\034\035\036\037 !\"#$%&"
	.ascii	"'()*+,-./0123456789:;<=>>?"
	.type	renorm_table_32, @object
	.size	renorm_table_32, 32
renorm_table_32:
	.ascii	"\006\005\004\004\003\003\003\003\002\002\002\002\002\002\002"
	.ascii	"\002\001\001\001\001\001\001\001\001\001\001\001\001\001\001"
	.ascii	"\001\001"
	.type	AC_next_state_LPS_64, @object
	.size	AC_next_state_LPS_64, 64
AC_next_state_LPS_64:
	.string	""
	.string	""
	.ascii	"\001\002\002\004\004\005\006\007\b\t\t\013\013\f\r\r\017\017"
	.ascii	"\020\020\022\022\023\023\025\025\026\026\027\030\030\031\032"
	.ascii	"\032\033\033\034\035\035\036\036\036\037  !!!\"\"###$$$%%%&&"
	.ascii	"?"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 18
__FUNCTION__.0:
	.string	"_PskipFrameEncode"
	.zero	2
	.type	INIT_MB_TYPE_P, @object
	.size	INIT_MB_TYPE_P, 198
INIT_MB_TYPE_P:
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.ascii	"\027!"
	.ascii	"\027\002"
	.string	"\025"
	.string	""
	.ascii	"@"
	.ascii	"\001\t"
	.string	""
	.ascii	"1"
	.ascii	"\333v"
	.ascii	"\0059"
	.ascii	"\363N"
	.ascii	"\365A"
	.ascii	"\001>"
	.ascii	"\032C"
	.ascii	"\020Z"
	.ascii	"\th"
	.string	""
	.ascii	"@"
	.ascii	"\322\177"
	.ascii	"\354h"
	.ascii	"\001C"
	.ascii	"\022@"
	.ascii	"\t+"
	.string	"\035"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.ascii	"\026\031"
	.string	"\""
	.string	"\020"
	.string	""
	.ascii	"@"
	.ascii	"\376\t"
	.ascii	"\004)"
	.ascii	"\343v"
	.ascii	"\002A"
	.ascii	"\372G"
	.ascii	"\363O"
	.ascii	"\0054"
	.ascii	"9\002"
	.ascii	")$"
	.ascii	"\032E"
	.string	""
	.ascii	"@"
	.ascii	"\323\177"
	.ascii	"\361e"
	.ascii	"\374L"
	.ascii	"\032\""
	.ascii	"\023\026"
	.string	"("
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.string	""
	.ascii	"@"
	.ascii	"\035\020"
	.string	"\031"
	.string	"\016"
	.string	""
	.ascii	"@"
	.ascii	"\3663"
	.ascii	"\375>"
	.ascii	"\345c"
	.ascii	"\032\020"
	.ascii	"\374U"
	.ascii	"\350f"
	.ascii	"\0059"
	.string	"6"
	.ascii	"%*"
	.ascii	"\fa"
	.string	""
	.ascii	"@"
	.ascii	"\340\177"
	.ascii	"\352u"
	.ascii	"\376J"
	.ascii	"\024("
	.ascii	"\024\n"
	.string	"\035"
	.string	""
	.ascii	"@"
	.zero	2
	.type	assignSE2partition_DP, @object
	.size	assignSE2partition_DP, 80
assignSE2partition_DP:
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	1
	.word	1
	.word	1
	.word	1
	.word	2
	.word	2
	.word	2
	.word	2
	.word	0
	.word	0
	.word	0
	.zero	8
	.type	assignSE2partition_NoDP, @object
	.size	assignSE2partition_NoDP, 80
assignSE2partition_NoDP:
	.zero	80
	.section	.sbss,"aw",@nobits
	.align	2
	.type	assignSE2partition, @object
	.size	assignSE2partition, 8
assignSE2partition:
	.zero	8
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
