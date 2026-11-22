	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.align	1
	.type	put_buffer, @function
put_buffer:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	.align	1
.L2:
	lw	a5,20(a0)
	bge	a5,zero,.L3
	li	a4,7
	.align	1
.L4:
	lw	a5,32(a0)
	bgt	a5,a4,.L5
	lw	s0,12(sp)
	sw	zero,8(a0)
	addi	sp,sp,16
	jr	ra
	.align	1
.L3:
	lw	a1,28(a0)
	addi	a4,a5,-1
	sw	a4,20(a0)
	lw	a2,0(a1)
	lw	a3,8(a0)
	lw	a4,24(a0)
	addi	a6,a2,1
	slli	a5,a5,3
	add	a4,a4,a2
	srl	a5,a3,a5
	sw	a6,0(a1)
	sb	a5,0(a4)
	j	.L2
	.align	1
.L5:
	addi	a5,a5,-8
	sw	a5,32(a0)
	lw	a5,36(a0)
	addi	a5,a5,1
	sw	a5,36(a0)
	j	.L4
	.size	put_buffer, .-put_buffer
	.align	1
	.type	put_one_byte_final, @function
put_one_byte_final:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a3,28(a0)
	lw	a5,24(a0)
	lw	a4,0(a3)
	addi	a2,a4,1
	sw	a2,0(a3)
	add	a5,a5,a4
	sb	a1,0(a5)
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.size	put_one_byte_final, .-put_one_byte_final
	.align	1
	.type	put_one_word, @function
put_one_word:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	lw	a4,20(a0)
	li	a5,2
	mv	s1,a0
	ble	a4,a5,.L10
	sw	a1,-20(s0)
	call	put_buffer
	lw	a1,-20(s0)
	.align	1
.L10:
	lw	a5,8(s1)
	lw	ra,28(sp)
	slli	a5,a5,16
	add	a5,a5,a1
	sw	a5,8(s1)
	lw	a5,20(s1)
	lw	s0,24(sp)
	addi	a5,a5,2
	sw	a5,20(s1)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	put_one_word, .-put_one_word
	.align	1
	.type	propagate_carry, @function
propagate_carry:
	lw	a5,8(a0)
	addi	a5,a5,1
	sw	a5,8(a0)
	lw	a5,16(a0)
	bne	a5,zero,.L17
	ret
	.align	1
.L17:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	.align	1
.L14:
	li	a1,0
	sw	a0,-20(s0)
	call	put_one_word
	lw	a0,-20(s0)
	lw	a5,16(a0)
	addi	a5,a5,-1
	sw	a5,16(a0)
	lw	a5,16(a0)
	bne	a5,zero,.L14
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
	.size	propagate_carry, .-propagate_carry
	.align	1
	.type	put_last_chunk_plus_outstanding, @function
put_last_chunk_plus_outstanding:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	li	s1,65536
	sw	ra,28(sp)
	mv	s2,a1
	addi	s1,s1,-1
	.align	1
.L19:
	lw	a5,16(a0)
	bne	a5,zero,.L20
	mv	a1,s2
	call	put_one_word
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L20:
	mv	a1,s1
	sw	a0,-20(s0)
	call	put_one_word
	lw	a0,-20(s0)
	lw	a5,16(a0)
	addi	a5,a5,-1
	sw	a5,16(a0)
	j	.L19
	.size	put_last_chunk_plus_outstanding, .-put_last_chunk_plus_outstanding
	.align	1
	.type	put_last_chunk_plus_outstanding_final, @function
put_last_chunk_plus_outstanding_final:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	li	s1,65536
	sw	ra,28(sp)
	mv	s2,a1
	addi	s1,s1,-1
	.align	1
.L23:
	lw	a5,16(a0)
	bne	a5,zero,.L24
	lw	a5,20(a0)
	bnec	a5,3,.L25
	sw	a0,-20(s0)
	call	put_buffer
	lw	a0,-20(s0)
	.align	1
.L25:
	lw	a1,8(a0)
	lw	a5,20(a0)
	slli	a1,a1,8
	add	a1,a1,s2
	addi	a5,a5,1
	sw	a1,8(a0)
	sw	a5,20(a0)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L24:
	mv	a1,s1
	sw	a0,-20(s0)
	call	put_one_word
	lw	a0,-20(s0)
	lw	a5,16(a0)
	addi	a5,a5,-1
	sw	a5,16(a0)
	j	.L23
	.size	put_last_chunk_plus_outstanding_final, .-put_last_chunk_plus_outstanding_final
	.align	1
	.globl	writeMBLayerPSlice
	.type	writeMBLayerPSlice, @function
writeMBLayerPSlice:
	li	a5,4096
	add	a0,a0,a5
	lbu	a5,-1946(a0)
	bnec	a5,1,.L29
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	li	a5,2
	sw	a5,-48(s0)
	lw	a5,20(a1)
	mv	a0,a1
	addi	a1,s0,-48
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	jalr	a5
	lw	a0,-36(s0)
	lw	ra,44(sp)
	lw	s0,40(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L29:
	li	a0,0
	ret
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
	lw	a5,32(a0)
	lw	s2,4(a0)
	addi	a5,a5,1
	sw	a5,32(a0)
	lw	s3,0(a0)
	lw	s4,12(a0)
	mv	s1,a0
	addi	s2,s2,-2
	bne	a1,zero,.L35
	li	a5,255
	bleu	s2,a5,.L36
	sw	s2,4(a0)
	.align	1
.L34:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L36:
	addi	s4,s4,-1
	slli	s2,s2,1
	ble	s4,zero,.L38
	sw	s2,4(a0)
	.align	1
.L44:
	sw	s4,12(s1)
	j	.L34
	.align	1
.L35:
	sll	s2,s2,s4
	add	s3,s3,s2
	li	a5,67108864
	bltu	s3,a5,.L39
	sub	s3,s3,a5
	call	propagate_carry
	.align	1
.L39:
	addi	s4,s4,-7
	li	s2,256
	ble	s4,zero,.L38
	sw	s2,4(s1)
	sw	s3,0(s1)
	j	.L44
	.align	1
.L38:
	bfoz	a5,s3,16,25
	sw	a5,0(s1)
	li	a5,65536
	srli	a1,s3,10
	addi	a5,a5,-1
	and	a1,a1,a5
	beq	a1,a5,.L40
	mv	a0,s1
	call	put_last_chunk_plus_outstanding
	.align	1
.L41:
	addi	s4,s4,16
	sw	s2,4(s1)
	j	.L44
	.align	1
.L40:
	lw	a5,16(s1)
	addi	a5,a5,1
	sw	a5,16(s1)
	j	.L41
	.size	biari_encode_symbol_final, .-biari_encode_symbol_final
	.align	1
	.globl	arienco_reset_EC
	.type	arienco_reset_EC, @function
arienco_reset_EC:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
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
	sw	s0,12(sp)
	addi	s0,sp,16
	li	a5,-1
	sw	a5,20(a0)
	li	a5,17
	lw	s0,12(sp)
	sw	a5,12(a0)
	li	a5,510
	sw	zero,0(a0)
	sw	zero,16(a0)
	sw	zero,8(a0)
	sw	a1,24(a0)
	sw	a2,28(a0)
	sw	a5,4(a0)
	addi	sp,sp,16
	jr	ra
	.size	arienco_start_encoding, .-arienco_start_encoding
	.align	1
	.globl	arienco_done_encoding
	.type	arienco_done_encoding, @function
arienco_done_encoding:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	addi	s0,sp,32
	lw	s2,12(a0)
	li	s4,16
	sub	s4,s4,s2
	li	a5,5
	lw	s1,0(a0)
	mv	s3,a0
	bgt	s4,a5,.L52
	li	a1,-1
	addi	s2,s2,-10
	sll	s2,a1,s2
	srli	s1,s1,18
	andi	s2,s2,0xff
	li	a1,32
	and	s1,s2,s1
	sra	a1,a1,s4
	add	a1,a1,s1
	call	put_last_chunk_plus_outstanding_final
	mv	a0,s3
	call	put_buffer
	.align	1
.L53:
	lw	ra,28(sp)
	lw	s0,24(sp)
	li	a5,8
	sw	a5,12(s3)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L52:
	li	a5,13
	bgt	s4,a5,.L54
	bfoz	a1,s1,25,18
	call	put_last_chunk_plus_outstanding_final
	mv	a0,s3
	call	put_buffer
	beqc	s4,6,.L55
	li	a1,-1
	addi	s2,s2,-2
	sll	s2,a1,s2
	srli	s1,s1,10
	andi	s2,s2,0xff
	and	s1,s2,s1
	li	a1,8192
	.align	1
.L63:
	sra	a1,a1,s4
	add	a1,a1,s1
	j	.L64
	.align	1
.L55:
	li	a1,128
	.align	1
.L64:
	mv	a0,s3
	call	put_one_byte_final
	j	.L53
	.align	1
.L54:
	bfoz	a1,s1,25,10
	call	put_last_chunk_plus_outstanding
	mv	a0,s3
	call	put_buffer
	beqc	s4,14,.L55
	li	a1,-1
	addi	s2,s2,6
	sll	s2,a1,s2
	srli	s1,s1,2
	andi	s2,s2,0xff
	and	s1,s2,s1
	li	a1,2097152
	j	.L63
	.size	arienco_done_encoding, .-arienco_done_encoding
	.align	1
	.globl	biari_encode_symbol
	.type	biari_encode_symbol, @function
biari_encode_symbol:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s2,32(sp)
	sw	ra,44(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	lw	a5,4(a0)
	lhu	a3,4(a2)
	lui	a4,%hi(.LANCHOR0)
	addi	a6,a4,%lo(.LANCHOR0)
	bfoz	a7,a5,7,6
	lea.w	a3,a6,a3
	add	a3,a3,a7
	lbu	s2,0(a3)
	lw	a3,32(a0)
	snez	a1,a1
	addi	a3,a3,1
	sw	a3,32(a0)
	lbu	a3,6(a2)
	lw	s1,0(a0)
	lw	s3,12(a0)
	lhu	a7,4(a2)
	sub	a5,a5,s2
	bne	a1,a3,.L66
	add	a6,a6,a7
	lbu	a4,256(a6)
	sh	a4,4(a2)
	li	a4,255
	bleu	a5,a4,.L67
	sw	a5,4(a0)
	.align	1
.L65:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L67:
	addi	s4,s3,-1
	slli	s2,a5,1
	ble	s4,zero,.L69
	sw	s2,4(a0)
	sw	s4,12(a0)
	j	.L65
	.align	1
.L66:
	srli	a1,s2,3
	addi	a4,a4,%lo(.LANCHOR0)
	add	a1,a4,a1
	lbu	a1,320(a1)
	sll	a5,a5,s3
	sub	s3,s3,a1
	add	s1,s1,a5
	sll	s2,s2,a1
	mv	s4,s3
	bne	a7,zero,.L70
	xori	a3,a3,1
	sb	a3,6(a2)
	.align	1
.L70:
	add	a4,a4,a7
	lbu	a5,352(a4)
	sh	a5,4(a2)
	li	a5,67108864
	bltu	s1,a5,.L71
	sw	a0,-36(s0)
	sub	s1,s1,a5
	call	propagate_carry
	lw	a0,-36(s0)
	.align	1
.L71:
	ble	s3,zero,.L69
	sw	s1,0(a0)
	sw	s2,4(a0)
	.align	1
.L75:
	sw	s3,12(a0)
	j	.L65
	.align	1
.L69:
	bfoz	a5,s1,16,25
	sw	a5,0(a0)
	li	a5,65536
	srli	a1,s1,10
	addi	a5,a5,-1
	and	a1,a1,a5
	beq	a1,a5,.L72
	sw	a0,-36(s0)
	call	put_last_chunk_plus_outstanding
	lw	a0,-36(s0)
	.align	1
.L73:
	addi	s3,s4,16
	sw	s2,4(a0)
	j	.L75
	.align	1
.L72:
	lw	a5,16(a0)
	addi	a5,a5,1
	sw	a5,16(a0)
	j	.L73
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
	lw	a4,28(a2)
	lw	a5,20(a2)
	lw	s2,0(a4)
	addi	a5,a5,1
	add	a5,a5,s2
	lw	s2,16(a2)
	lw	a4,12(a2)
	slli	s2,s2,4
	sub	s2,s2,a4
	lea.d	s2,s2,a5
	lw	a5,4(a0)
	mv	s1,a2
	snez	a5,a5
	mv	s4,a1
	mv	s3,a0
	sw	a5,16(a0)
	addi	a2,a0,120
	li	a1,1
	mv	a0,s1
	call	biari_encode_symbol
	li	a5,1
	sw	a5,8(s3)
	sw	zero,24(s4)
	lw	a4,8(s3)
	lw	ra,28(sp)
	sub	a5,a5,a4
	sw	a5,4(s4)
	lw	a4,28(s1)
	lw	a5,20(s1)
	lw	a4,0(a4)
	addi	a5,a5,1
	add	a5,a5,a4
	lw	a4,16(s1)
	lw	a3,12(s1)
	slli	a4,a4,4
	sub	a4,a4,a3
	lea.d	a5,a4,a5
	lw	s0,24(sp)
	sub	a5,a5,s2
	sw	a5,12(s4)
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
	sw	s0,12(sp)
	addi	a0,a0,1
	addi	s0,sp,16
	srai	a4,a0,1
	li	a5,0
	.align	1
.L79:
	beq	a4,zero,.L80
	addi	a5,a5,1
	srai	a4,a4,1
	bnec	a5,31,.L79
	.align	1
.L80:
	slli	a4,a5,1
	addi	a4,a4,1
	sw	a4,0(a1)
	li	a4,1
	sll	a5,a4,a5
	lw	s0,12(sp)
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
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a4,12(a0)
	li	a5,1
	srai	a4,a4,1
	lw	a3,16(a0)
	sll	a4,a5,a4
	addi	a5,a4,-1
	and	a5,a5,a3
	or	a5,a5,a4
	sw	a5,20(a0)
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	symbol2uvlc, .-symbol2uvlc
	.align	1
	.globl	writeUVLC2buffer
	.type	writeUVLC2buffer, @function
writeUVLC2buffer:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a4,12(a0)
	li	a5,32
	bgt	a4,a5,.L103
	addi	a5,a4,-1
	li	a4,1
	sll	a4,a4,a5
	li	a3,0
	li	a6,8
	.align	1
.L90:
	lw	a5,12(a0)
	bgt	a5,a3,.L94
	.align	1
.L88:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L94:
	lbu	a5,12(a1)
	bfoz	a5,a5,1,7
	sb	a5,12(a1)
	lw	a2,20(a0)
	and	a2,a4,a2
	beq	a2,zero,.L91
	ori	a5,a5,1
	sb	a5,12(a1)
	.align	1
.L91:
	lw	a5,8(a1)
	srli	a4,a4,1
	addi	a5,a5,-1
	beq	a5,zero,.L92
	sw	a5,8(a1)
	.align	1
.L93:
	addi	a3,a3,1
	j	.L90
	.align	1
.L92:
	lw	a2,4(a1)
	lw	a5,16(a1)
	addi	a7,a2,1
	sw	a7,4(a1)
	lbu	a7,12(a1)
	add	a5,a5,a2
	sw	a6,8(a1)
	sb	a7,0(a5)
	sb	zero,12(a1)
	j	.L93
	.align	1
.L97:
	sb	a4,12(a1)
	beq	a5,zero,.L95
	sw	a5,8(a1)
	.align	1
.L96:
	addi	a3,a3,1
	.align	1
.L89:
	lw	a2,12(a0)
	lbu	a4,12(a1)
	lw	a5,8(a1)
	addi	a2,a2,-32
	bfoz	a4,a4,1,7
	addi	a5,a5,-1
	bgt	a2,a3,.L97
	li	a4,32
	li	a3,-2147483648
	li	a6,8
	.align	1
.L101:
	lbu	a5,12(a1)
	bfoz	a5,a5,1,7
	sb	a5,12(a1)
	lw	a2,20(a0)
	and	a2,a3,a2
	beq	a2,zero,.L98
	ori	a5,a5,1
	sb	a5,12(a1)
	.align	1
.L98:
	lw	a5,8(a1)
	srli	a3,a3,1
	addi	a5,a5,-1
	beq	a5,zero,.L99
	sw	a5,8(a1)
	.align	1
.L100:
	addi	a4,a4,-1
	bne	a4,zero,.L101
	j	.L88
	.align	1
.L95:
	lw	a2,4(a1)
	lw	a5,16(a1)
	addi	a7,a2,1
	add	a5,a5,a2
	sw	a6,8(a1)
	sw	a7,4(a1)
	sb	a4,0(a5)
	sb	zero,12(a1)
	j	.L96
	.align	1
.L103:
	li	a3,0
	li	a6,8
	j	.L89
	.align	1
.L99:
	lw	a2,4(a1)
	lw	a5,16(a1)
	addi	a7,a2,1
	sw	a7,4(a1)
	lbu	a7,12(a1)
	add	a5,a5,a2
	sw	a6,8(a1)
	sb	a7,0(a5)
	sb	zero,12(a1)
	j	.L100
	.size	writeUVLC2buffer, .-writeUVLC2buffer
	.align	1
	.globl	writeSE_UVLC
	.type	writeSE_UVLC, @function
writeSE_UVLC:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	s2,0(sp)
	mv	s1,a0
	addi	a2,a0,16
	mv	s2,a1
	addi	a1,a0,12
	lw	a0,4(a0)
	call	ue_linfo
	mv	a0,s1
	call	symbol2uvlc
	mv	a1,s2
	mv	a0,s1
	call	writeUVLC2buffer
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	writeSE_UVLC, .-writeSE_UVLC
	.align	1
	.globl	writeMBLayerPslice_CAVLC
	.type	writeMBLayerPslice_CAVLC, @function
writeMBLayerPslice_CAVLC:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	li	s1,8192
	add	s1,a0,s1
	lw	a5,-524(s1)
	addi	a5,a5,1
	sw	a5,-524(s1)
	li	a5,1
	sw	a5,8(a1)
	li	a5,4096
	add	a0,a0,a5
	lw	a5,1320(a0)
	lw	a4,0(a1)
	srli	a5,a5,4
	addi	a5,a5,-1
	bne	a4,a5,.L115
	lw	a5,1444(a0)
	addi	a4,a5,4
	lw	a5,1324(a0)
	srl	a5,a5,a4
	lw	a4,4(a1)
	addi	a5,a5,-1
	bne	a4,a5,.L115
	lw	a5,-524(s1)
	beq	a5,zero,.L115
	sw	a5,-44(s0)
	mv	a1,a2
	li	a5,2
	addi	a0,s0,-48
	sw	zero,-40(s0)
	sw	a5,-48(s0)
	call	writeSE_UVLC
	sw	zero,-524(s1)
	.align	1
.L115:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	li	a0,0
	addi	sp,sp,48
	jr	ra
	.size	writeMBLayerPslice_CAVLC, .-writeMBLayerPslice_CAVLC
	.align	1
	.globl	biari_init_context
	.type	biari_init_context, @function
biari_init_context:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lbu	a5,0(a2)
	mul	a0,a5,a0
	lbu	a5,1(a2)
	srai	a0,a0,4
	add	a0,a0,a5
	li	a5,63
	ble	a0,a5,.L121
	li	a5,126
	ble	a0,a5,.L122
	li	a0,126
	.align	1
.L122:
	addi	a0,a0,-64
	li	a5,1
	sh	a0,4(a1)
	sb	a5,6(a1)
	.align	1
.L123:
	lw	s0,12(sp)
	sw	zero,0(a1)
	addi	sp,sp,16
	jr	ra
	.align	1
.L121:
	bgt	a0,zero,.L124
	li	a0,1
	.align	1
.L124:
	li	a5,63
	sub	a0,a5,a0
	sh	a0,4(a1)
	sb	zero,6(a1)
	j	.L123
	.size	biari_init_context, .-biari_init_context
	.align	1
	.globl	p_skip_mb_encode
	.type	p_skip_mb_encode, @function
p_skip_mb_encode:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	li	a5,4096
	add	a5,a0,a5
	lbu	a5,-1946(a5)
	mv	s2,a0
	mv	s3,a1
	mv	s1,a2
	bnec	a5,1,.L127
	lw	a5,0(a2)
	bne	a5,zero,.L128
	lw	a5,4(a2)
	beq	a5,zero,.L127
	.align	1
.L128:
	li	a1,0
	mv	a0,s3
	call	biari_encode_symbol_final
	.align	1
.L127:
	lw	a5,24(s1)
	mv	a2,s3
	mv	a1,s1
	mv	a0,s2
	jalr	a5
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
	.size	p_skip_mb_encode, .-p_skip_mb_encode
	.align	1
	.globl	put_bit_sw
	.type	put_bit_sw, @function
put_bit_sw:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	sw	a0,-28(s0)
	sw	a0,-44(s0)
	sw	a1,-36(s0)
	addi	a0,s0,-48
	mv	a1,a2
	call	writeUVLC2buffer
	lw	a0,-36(s0)
	lw	ra,44(sp)
	lw	s0,40(sp)
	addi	sp,sp,48
	jr	ra
	.size	put_bit_sw, .-put_bit_sw
	.align	1
	.globl	put_byte
	.type	put_byte, @function
put_byte:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	sw	a0,-28(s0)
	sw	a0,-44(s0)
	li	a5,8
	addi	a0,s0,-48
	sw	a5,-36(s0)
	call	writeUVLC2buffer
	lw	a0,-36(s0)
	lw	ra,44(sp)
	lw	s0,40(sp)
	addi	sp,sp,48
	jr	ra
	.size	put_byte, .-put_byte
	.align	1
	.globl	PutVlcUE_sw
	.type	PutVlcUE_sw, @function
PutVlcUE_sw:
	addi	sp,sp,-64
	sw	s0,56(sp)
	addi	a0,a0,1
	addi	s0,sp,64
	sw	ra,60(sp)
	srli	a4,a0,1
	li	a5,0
	.align	1
.L138:
	beq	a4,zero,.L139
	addi	a5,a5,1
	srli	a4,a4,1
	bnec	a5,33,.L138
	.align	1
.L139:
	slli	a5,a5,1
	addi	a5,a5,1
	sw	a0,-32(s0)
	addi	a0,s0,-48
	sw	a1,-52(s0)
	sw	a5,-36(s0)
	call	symbol2uvlc
	lw	a1,-52(s0)
	addi	a0,s0,-48
	call	writeUVLC2buffer
	lw	a0,-36(s0)
	lw	ra,60(sp)
	lw	s0,56(sp)
	addi	sp,sp,64
	jr	ra
	.size	PutVlcUE_sw, .-PutVlcUE_sw
	.align	1
	.globl	PutVlcSE_sw
	.type	PutVlcSE_sw, @function
PutVlcSE_sw:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	bgt	a0,zero,.L146
	neg	a0,a0
	slli	a0,a0,1
	li	a4,1
	.align	1
.L147:
	srli	a3,a0,1
	li	a5,0
	.align	1
.L148:
	beq	a3,zero,.L149
	addi	a5,a5,1
	srli	a3,a3,1
	bnec	a5,33,.L148
	.align	1
.L149:
	add	a0,a4,a0
	slli	a5,a5,1
	addi	a5,a5,1
	sw	a0,-32(s0)
	addi	a0,s0,-48
	sw	a1,-52(s0)
	sw	a5,-36(s0)
	call	symbol2uvlc
	lw	a1,-52(s0)
	addi	a0,s0,-48
	call	writeUVLC2buffer
	lw	a0,-36(s0)
	lw	ra,60(sp)
	lw	s0,56(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L146:
	slli	a0,a0,1
	li	a4,0
	j	.L147
	.size	PutVlcSE_sw, .-PutVlcSE_sw
	.align	1
	.globl	initPrefixNAL_sw
	.type	initPrefixNAL_sw, @function
initPrefixNAL_sw:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	s2,16(sp)
	sw	s3,12(sp)
	mv	s3,a0
	li	a0,0
	mv	s2,a1
	call	put_byte
	mv	a1,s2
	mv	s1,a0
	li	a0,0
	call	put_byte
	mv	a1,s2
	add	s1,s1,a0
	li	a0,0
	call	put_byte
	mv	a1,s2
	add	s1,a0,s1
	li	a0,1
	call	put_byte
	mv	a1,s2
	add	s1,a0,s1
	li	a0,14
	call	put_byte
	mv	a1,s2
	add	s1,a0,s1
	li	a0,128
	call	put_byte
	mv	a1,s2
	add	s1,a0,s1
	li	a0,128
	call	put_byte
	li	a5,8192
	add	s3,s3,a5
	add	s1,a0,s1
	lw	a0,-40(s3)
	mv	a1,s2
	slli	a0,a0,5
	addi	a0,a0,7
	call	put_byte
	mv	a1,s2
	add	s1,a0,s1
	li	a0,32
	call	put_byte
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	add	a0,a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.size	initPrefixNAL_sw, .-initPrefixNAL_sw
	.align	1
	.globl	SliceHeader_sw
	.type	SliceHeader_sw, @function
SliceHeader_sw:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s6,0(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	sw	s5,4(sp)
	addi	s0,sp,32
	li	a5,4096
	add	a5,a0,a5
	li	a4,256
	sh	a4,-1904(a5)
	li	a4,1
	sb	a4,-1902(a5)
	li	a5,8192
	add	a5,a0,a5
	lw	a5,-40(a5)
	mv	s3,a0
	mv	s4,a1
	mv	s2,a2
	li	s6,0
	beq	a5,zero,.L158
	mv	a1,a2
	call	initPrefixNAL_sw
	mv	s6,a0
	.align	1
.L158:
	mv	a1,s2
	li	a0,0
	call	put_byte
	mv	a1,s2
	mv	s1,a0
	li	a0,0
	call	put_byte
	mv	a1,s2
	add	s1,s1,a0
	li	a0,0
	call	put_byte
	add	s1,s1,s6
	add	s1,a0,s1
	mv	a1,s2
	li	a0,1
	call	put_byte
	li	a5,4096
	add	a5,s3,a5
	lw	a4,-1908(a5)
	add	s1,a0,s1
	bnec	a4,18,.L159
	mv	a1,s2
	li	a0,101
	.align	1
.L201:
	call	put_byte
	mv	a1,s2
	add	s1,a0,s1
	li	s6,4096
	li	a0,0
	call	PutVlcUE_sw
	add	s6,s3,s6
	mv	s5,a0
	lbu	a0,-1912(s6)
	mv	a1,s2
	addi	a0,a0,5
	call	PutVlcUE_sw
	add	a0,s5,a0
	add	s1,a0,s1
	lbu	a0,1792(s3)
	mv	a1,s2
	call	PutVlcUE_sw
	lbu	a1,1501(s3)
	add	s1,a0,s1
	lw	a0,-1892(s6)
	mv	a2,s2
	call	put_bit_sw
	lbu	a5,1516(s3)
	add	s1,a0,s1
	bne	a5,zero,.L162
	mv	a2,s2
	li	a1,1
	li	a0,1
	call	put_bit_sw
	add	s1,s1,a0
	bnec	s4,1,.L163
	mv	a2,s2
	li	a1,1
	li	a0,0
	.align	1
.L202:
	call	put_bit_sw
	add	s1,s1,a0
	.align	1
.L162:
	li	a5,4096
	add	a5,s3,a5
	lw	a5,-1908(a5)
	bnec	a5,18,.L164
	mv	a1,s2
	li	a0,0
	call	PutVlcUE_sw
	add	s1,s1,a0
	.align	1
.L164:
	lbu	a5,1502(s3)
	bne	a5,zero,.L165
	lbu	a1,1503(s3)
	li	a0,1
	sll	a0,a0,a1
	li	a5,4096
	addi	a0,a0,-1
	add	a5,s3,a5
	bnec	s4,1,.L166
	.align	1
.L167:
	lw	a4,-1900(a5)
	j	.L203
	.align	1
.L159:
	lbu	a5,-1904(a5)
	mv	a1,s2
	li	a0,65
	bne	a5,zero,.L201
	li	a0,1
	j	.L201
	.align	1
.L163:
	bnec	s4,2,.L162
	mv	a2,s2
	li	a1,1
	li	a0,1
	j	.L202
	.align	1
.L166:
	bnec	s4,2,.L167
	lw	a4,-1896(a5)
	.align	1
.L203:
	and	a0,a0,a4
	mv	a2,s2
	sw	a0,-1928(a5)
	call	put_bit_sw
	add	s1,s1,a0
	.align	1
.L165:
	li	a5,4096
	add	a5,s3,a5
	lbu	a5,-1912(a5)
	bnec	a5,1,.L168
	mv	a2,s2
	li	a1,1
	li	a0,0
	call	put_bit_sw
	add	s1,s1,a0
	.align	1
.L168:
	li	a5,4096
	add	a5,s3,a5
	lbu	a4,-1912(a5)
	beqc	a4,2,.L169
	lbu	s4,-1903(a5)
	lbu	a3,1796(s3)
	sub	s4,s4,a3
	snez	s4,s4
	bnec	a4,1,.L170
	lbu	a5,-1902(a5)
	lbu	a4,1797(s3)
	sub	a5,a5,a4
	snez	a5,a5
	or	s4,s4,a5
	.align	1
.L170:
	mv	a2,s2
	li	a1,1
	mv	a0,s4
	call	put_bit_sw
	add	s1,s1,a0
	beq	s4,zero,.L169
	li	s4,4096
	add	s4,s3,s4
	lbu	a0,-1903(s4)
	mv	a1,s2
	addi	a0,a0,-1
	call	PutVlcUE_sw
	lbu	a5,-1912(s4)
	add	s1,s1,a0
	bnec	a5,1,.L169
	lbu	a0,-1902(s4)
	mv	a1,s2
	addi	a0,a0,-1
	call	PutVlcUE_sw
	add	s1,s1,a0
	.align	1
.L169:
	li	s4,4096
	add	s4,s3,s4
	lbu	a4,-1912(s4)
	li	a5,1
	bgtu	a4,a5,.L171
	mv	a2,s2
	li	a1,1
	li	a0,0
	call	put_bit_sw
	lbu	a5,-1912(s4)
	add	s1,s1,a0
	bnec	a5,1,.L171
	mv	a2,s2
	li	a1,1
	li	a0,0
	call	put_bit_sw
	add	s1,s1,a0
	.align	1
.L171:
	li	a5,4096
	add	a5,s3,a5
	lbu	a4,-1904(a5)
	beq	a4,zero,.L172
	lw	a5,-1908(a5)
	mv	a2,s2
	li	a1,1
	li	a0,0
	bnec	a5,18,.L173
	call	put_bit_sw
	mv	a2,s2
	mv	s4,a0
	li	a1,1
	li	a0,0
	call	put_bit_sw
	add	a0,s4,a0
	.align	1
.L204:
	add	s1,s1,a0
	.align	1
.L172:
	lbu	a5,1794(s3)
	beq	a5,zero,.L174
	li	a5,4096
	add	a5,s3,a5
	lbu	a4,-1912(a5)
	beqc	a4,2,.L174
	lbu	a0,-1923(a5)
	mv	a1,s2
	call	PutVlcUE_sw
	add	s1,s1,a0
	.align	1
.L174:
	lbu	a5,1800(s3)
	li	a0,30
	sub	a0,a0,a5
	mv	a1,s2
	call	PutVlcSE_sw
	lbu	a5,1812(s3)
	add	s1,a0,s1
	beq	a5,zero,.L175
	li	a5,4096
	add	s3,s3,a5
	lbu	a0,-1922(s3)
	mv	a1,s2
	call	PutVlcUE_sw
	lbu	a5,-1922(s3)
	add	s1,s1,a0
	beqc	a5,1,.L175
	lw	a0,-1920(s3)
	mv	a1,s2
	call	PutVlcSE_sw
	mv	s4,a0
	lw	a0,-1916(s3)
	mv	a1,s2
	call	PutVlcSE_sw
	add	a0,s4,a0
	add	s1,s1,a0
	.align	1
.L175:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L173:
	call	put_bit_sw
	j	.L204
	.size	SliceHeader_sw, .-SliceHeader_sw
	.align	1
	.globl	writeVlcByteAlign
	.type	writeVlcByteAlign, @function
writeVlcByteAlign:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a4,8(a0)
	li	a5,7
	bgt	a4,a5,.L205
	lbu	a5,12(a0)
	li	a2,8
	sll	a5,a5,a4
	li	a3,255
	sub	a4,a2,a4
	sra	a4,a3,a4
	lw	a3,4(a0)
	or	a5,a5,a4
	lw	a4,16(a0)
	andi	a5,a5,0xff
	addi	a1,a3,1
	add	a4,a4,a3
	sb	a5,12(a0)
	sw	a1,4(a0)
	sb	a5,0(a4)
	sw	a2,8(a0)
	.align	1
.L205:
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.size	writeVlcByteAlign, .-writeVlcByteAlign
	.align	1
	.globl	SODBtoRBSP
	.type	SODBtoRBSP, @function
SODBtoRBSP:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lbu	a5,12(a0)
	lw	a4,8(a0)
	bfoz	a5,a5,1,7
	lw	a3,4(a0)
	addi	a4,a4,-1
	ori	a5,a5,1
	sll	a5,a5,a4
	lw	a4,16(a0)
	addi	a2,a3,1
	sw	a2,4(a0)
	add	a4,a4,a3
	sb	a5,0(a4)
	li	a5,8
	lw	s0,12(sp)
	sw	a5,8(a0)
	sb	zero,12(a0)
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
	addi	s0,sp,32
	sw	s2,16(sp)
	sw	ra,28(sp)
	mv	s1,a2
	mv	a2,a3
	mv	s2,a1
	sw	a3,-20(s0)
	call	memcpy
	lw	a3,-20(s0)
	mv	a6,a0
	mv	a4,a3
	li	a5,0
	li	a1,3
	.align	1
.L211:
	blt	a4,s1,.L214
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	mv	a0,a3
	addi	sp,sp,32
	jr	ra
	.align	1
.L214:
	add	a0,s2,a4
	bnec	a5,2,.L212
	lbu	a2,0(a0)
	andi	a2,a2,252
	bne	a2,zero,.L212
	add	a5,a6,a3
	sb	a1,0(a5)
	addi	a3,a3,1
	li	a5,0
	.align	1
.L212:
	lbu	a2,0(a0)
	add	a0,a6,a3
	sb	a2,0(a0)
	addi	a5,a5,1
	beq	a2,zero,.L213
	li	a5,0
	.align	1
.L213:
	addi	a3,a3,1
	addi	a4,a4,1
	j	.L211
	.size	RBSPtoEBSP, .-RBSPtoEBSP
	.align	1
	.globl	H264PskipFrameEncode
	.type	H264PskipFrameEncode, @function
H264PskipFrameEncode:
	addi	sp,sp,-448
	sw	ra,444(sp)
	sw	s7,412(sp)
	sw	s0,440(sp)
	sw	s1,436(sp)
	addi	s0,sp,448
	sw	s2,432(sp)
	sw	s3,428(sp)
	sw	s4,424(sp)
	sw	s5,420(sp)
	sw	s6,416(sp)
	sw	s9,404(sp)
	sw	s8,408(sp)
	sw	s10,400(sp)
	sw	s11,396(sp)
	mv	s1,a0
	li	a2,40
	li	a1,0
	addi	a0,s0,-400
	call	memset
	li	s2,8192
	add	s2,s1,s2
	li	a2,296
	li	a1,0
	addi	a0,s0,-360
	lw	s3,-1740(s2)
	sw	zero,-420(s0)
	sw	zero,-416(s0)
	sw	zero,-412(s0)
	sw	zero,-408(s0)
	sw	zero,-404(s0)
	call	memset
	lw	a0,-1052(s2)
	addi	s7,s2,-1792
	call	BitStreamWriteOffset
	lw	s6,-956(s2)
	mv	s4,a0
	li	s2,4096
	lw	a0,52(s7)
	addi	a2,s2,-2048
	li	a1,0
	call	memset
	add	a5,s1,s2
	lw	s2,1320(a5)
	lw	a4,1444(a5)
	lw	a5,1324(a5)
	addi	s5,s3,1024
	srli	s2,s2,4
	srli	s9,a5,4
	beq	a4,zero,.L219
	srli	s9,a5,5
	.align	1
.L219:
	li	a5,8
	sw	a5,-412(s0)
	li	a5,4096
	add	a5,s1,a5
	lbu	a1,-1884(a5)
	addi	a2,s0,-420
	mv	a0,s1
	sw	s3,-404(s0)
	sb	zero,-408(s0)
	call	SliceHeader_sw
	li	a5,8192
	add	a5,s1,a5
	lw	a5,-40(a5)
	li	s7,4
	beq	a5,zero,.L220
	li	s7,13
	.align	1
.L220:
	li	s8,4096
	add	s8,s1,s8
	lbu	a5,-1946(s8)
	bnec	a5,1,.L221
	addi	a0,s0,-420
	call	writeVlcByteAlign
	lw	a5,-404(s0)
	li	a4,-1
	sw	a5,-376(s0)
	addi	a5,s0,-416
	sw	a5,-372(s0)
	li	a5,510
	sw	a5,-396(s0)
	lui	a5,%hi(writeMB_Pskip_flagInfo_CABAC)
	addi	a5,a5,%lo(writeMB_Pskip_flagInfo_CABAC)
	sw	a4,-380(s0)
	sw	a5,-340(s0)
	li	a4,17
	lui	a5,%hi(writeMBLayerPSlice)
	addi	a5,a5,%lo(writeMBLayerPSlice)
	sw	a4,-388(s0)
	lw	s3,-416(s0)
	lui	a4,%hi(.LANCHOR0+416)
	sw	a5,-336(s0)
	li	s11,0
	addi	a5,s0,-328
	addi	a4,a4,%lo(.LANCHOR0+416)
	li	a3,33
	sw	zero,-400(s0)
	sw	zero,-384(s0)
	sw	zero,-392(s0)
	sw	zero,-364(s0)
	sw	zero,-368(s0)
	.align	1
.L222:
	mv	a1,a5
	li	s10,0
	.align	1
.L223:
	lbu	a2,-1923(s8)
	li	a0,30
	mul	a2,a2,a3
	sw	a5,-440(s0)
	sw	a1,-436(s0)
	add	a2,a2,s11
	add	a2,a2,s10
	lea.h	a2,a4,a2
	call	biari_init_context
	lw	a1,-436(s0)
	lui	a3,%hi(.LANCHOR0+416)
	addi	s10,s10,1
	addi	a4,a3,%lo(.LANCHOR0+416)
	lw	a5,-440(s0)
	addi	a1,a1,8
	li	a3,33
	bnec	s10,11,.L223
	addi	s11,s11,11
	addi	a5,a5,88
	bnec	s11,33,.L222
	li	a5,8192
	add	a5,s1,a5
	lw	a4,-1724(a5)
	beq	a4,zero,.L242
	lw	a4,-1728(a5)
	lw	a5,-416(s0)
	add	a5,a5,a4
	sw	a5,-416(s0)
	j	.L229
	.align	1
.L227:
	sw	s10,-360(s0)
	addi	a2,s0,-360
	addi	a1,s0,-400
	mv	a0,s1
	addi	s10,s10,1
	sw	s8,-356(s0)
	call	p_skip_mb_encode
	.align	1
.L228:
	blt	s10,s2,.L227
	addi	s8,s8,1
	.align	1
.L225:
	bne	s9,s8,.L243
	.align	1
.L229:
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,-1946(a5)
	bnec	a5,1,.L233
	li	a1,8192
	add	s2,s1,a1
	lw	a5,-1724(s2)
	bne	a5,zero,.L234
	addi	a0,a1,-1720
	li	a2,40
	addi	a1,s0,-400
	add	a0,s1,a0
	call	memcpy
	lw	a2,-416(s0)
	lw	a1,-404(s0)
	lw	a0,-1736(s2)
	sub	a2,a2,s3
	add	a1,a1,s3
	sw	a2,-1728(s2)
	.align	1
.L250:
	call	memcpy
	.align	1
.L233:
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,-1946(a5)
	bne	a5,zero,.L235
	addi	a0,s0,-420
	call	SODBtoRBSP
	.align	1
.L251:
	lw	a2,-416(s0)
	lw	a1,-404(s0)
	mv	a3,s7
	mv	a0,s5
	li	s2,8192
	call	RBSPtoEBSP
	add	s2,s1,s2
	lw	a5,-1724(s2)
	mv	s3,a0
	ble	a5,zero,.L238
	lw	a5,-1052(s2)
	lw	a0,-1068(s2)
	lw	a2,28(a5)
	add	a5,s4,s3
	add	a0,a0,s4
	bleu	a5,a2,.L239
	sub	s8,a2,s4
	sub	a2,s4,a2
	add	s7,a2,s3
	mv	a1,s5
	mv	a2,s8
	call	memcpy
	lw	a0,-1068(s2)
	mv	a2,s7
	add	a1,s5,s8
	call	memcpy
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,1236(a5)
	bne	a5,zero,.L238
	lw	a1,-1068(s2)
	mv	a2,s8
	add	a1,a1,s4
	mv	a0,s6
	call	__EncAdapterMemFlushCache
	lw	a1,-1068(s2)
	mv	a2,s7
	.align	1
.L252:
	mv	a0,s6
	call	__EncAdapterMemFlushCache
	.align	1
.L238:
	li	a5,8192
	add	s1,s1,a5
	lw	a5,-1724(s1)
	sw	s3,-1732(s1)
	addi	a5,a5,1
	sw	a5,-1724(s1)
	lw	ra,444(sp)
	lw	s0,440(sp)
	lw	s1,436(sp)
	lw	s2,432(sp)
	lw	s5,420(sp)
	lw	s6,416(sp)
	lw	s7,412(sp)
	lw	s8,408(sp)
	lw	s9,404(sp)
	lw	s10,400(sp)
	lw	s11,396(sp)
	mv	a0,s4
	mv	a1,s3
	lw	s4,424(sp)
	lw	s3,428(sp)
	addi	sp,sp,448
	jr	ra
	.align	1
.L243:
	li	s10,0
	j	.L228
	.align	1
.L242:
	li	s8,0
	j	.L225
	.align	1
.L221:
	li	a5,8192
	add	a5,s1,a5
	sw	zero,-524(a5)
	lui	a5,%hi(writeMBLayerPslice_CAVLC)
	addi	a5,a5,%lo(writeMBLayerPslice_CAVLC)
	li	s3,0
	sw	a5,-332(s0)
	.align	1
.L230:
	bne	s9,s3,.L244
	li	s3,0
	j	.L229
	.align	1
.L231:
	lw	a5,-332(s0)
	sw	s8,-360(s0)
	addi	a2,s0,-420
	addi	a1,s0,-360
	mv	a0,s1
	addi	s8,s8,1
	sw	s3,-356(s0)
	jalr	a5
	.align	1
.L232:
	blt	s8,s2,.L231
	addi	s3,s3,1
	j	.L230
	.align	1
.L244:
	li	s8,0
	j	.L232
	.align	1
.L234:
	ble	a5,zero,.L235
	lw	a5,-376(s0)
	addi	a1,a1,-1720
	sw	a5,-1696(s2)
	lw	a5,-372(s0)
	li	a2,40
	add	a1,s1,a1
	addi	a0,s0,-400
	sw	a5,-1692(s2)
	call	memcpy
	lw	a0,-404(s0)
	lw	a2,-1728(s2)
	lw	a1,-1736(s2)
	add	a0,a0,s3
	j	.L250
	.align	1
.L235:
	li	a1,1
	addi	a0,s0,-400
	call	biari_encode_symbol_final
	addi	a0,s0,-400
	call	arienco_done_encoding
	lw	a5,-388(s0)
	sb	zero,-408(s0)
	sw	a5,-412(s0)
	j	.L251
	.align	1
.L239:
	mv	a2,s3
	mv	a1,s5
	call	memcpy
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,1236(a5)
	bne	a5,zero,.L238
	lw	a1,-1068(s2)
	mv	a2,s3
	add	a1,a1,s4
	j	.L252
	.size	H264PskipFrameEncode, .-H264PskipFrameEncode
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
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
