	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: \033[40;31mgroup num max %d, set %d\033[0m\n"
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: \033[40;31merror: the channel had setup to offline\033[0m\n"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC4:
	.string	"online %u, 0x74-0x%x, 0x94-0x%x, 0x98-0x%x, groupNum = %d"
	.align	2
.LC5:
	.string	"\n"
	.text
	.align	1
	.globl	vcuInit
	.type	vcuInit, @function
vcuInit:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a6,12(a1)
	li	a5,7
	bgtu	a6,a5,.L20
	slli	a6,a6,2
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s5,4(sp)
	add	a6,a0,a6
	lw	a5,56(a6)
	lw	a4,0(a1)
	mv	s2,a1
	mv	s1,a0
	addi	a5,a5,1
	bne	a4,zero,.L21
	sw	s4,8(sp)
	sw	s3,12(sp)
	sw	a5,56(a6)
	lw	a5,8(a0)
	lw	a4,12(a1)
	li	s4,1
	lw	s3,148(a5)
	addi	a4,a4,16
	sll	s4,s4,a4
	and	a4,s3,s4
	addi	a5,a5,148
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	beq	a4,zero,.L7
	lw	a3,0(s5)
	li	a4,6
	bleu	a3,a4,.L22
.L7:
	or	s3,s3,s4
	sw	s3,0(a5)
	sw	s3,292(s1)
	lw	a3,8(s1)
	lw	a4,12(s2)
	li	a5,1
	lw	a2,152(a3)
	addi	a4,a4,16
	sll	a5,a5,a4
	or	a5,a5,a2
	sw	a5,152(a3)
	sw	a5,296(s1)
	lw	s3,12(sp)
	lw	s4,8(sp)
.L5:
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L8
.L10:
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s5,4(sp)
	li	a0,0
.L1:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L21:
	sw	a5,56(a6)
	lw	a4,12(a1)
	li	a3,1
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	slli	a5,a4,2
	add	a5,a0,a5
	lw	a5,56(a5)
	bne	a5,a3,.L5
	lw	a2,8(a0)
	lw	a5,16(a1)
	lw	a3,152(a2)
	beq	a5,zero,.L6
	ori	a5,a3,15
	andi	a5,a5,0xff
	andi	a3,a3,-256
	or	a3,a3,a5
.L6:
	li	a5,1
	addi	a4,a4,16
	sll	a4,a5,a4
	or	a4,a4,a3
	sw	a4,152(a2)
	lw	a3,8(s1)
	sw	a4,296(s1)
	li	a4,1755
	sw	a4,112(a3)
	sw	a4,284(s1)
	lw	a4,4(s2)
	lw	a3,8(s1)
	lw	a1,8(s2)
	slli	a4,a4,2
	lw	a2,116(a3)
	add	a4,a4,a1
	sll	a5,a5,a4
	or	a5,a5,a2
	sw	a5,116(a3)
	sw	a5,288(s1)
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	j	.L5
.L20:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L23
	li	a0,-1
	j	.L1
.L23:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,282
	li	a5,8
	lla	a3,__FUNCTION__.19
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	li	a0,-1
	j	.L1
.L22:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,321
	lla	a3,__FUNCTION__.19
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	a5,8(s1)
	addi	a5,a5,148
	j	.L7
.L8:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,333
	lla	a3,__FUNCTION__.19
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a4,8(s1)
	lw	a5,12(s2)
	lw	a1,0(s2)
	addi	a3,a4,148
	addi	a0,a4,152
	lw	a2,116(a4)
	lw	a3,0(a3)
	lw	a4,0(a0)
	lla	a0,.LC4
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L10
	.size	vcuInit, .-vcuInit
	.align	1
	.globl	vcuExit
	.type	vcuExit, @function
vcuExit:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a6,12(a1)
	li	a5,7
	bgtu	a6,a5,.L35
	slli	a6,a6,2
	sw	s1,4(sp)
	sw	s2,0(sp)
	add	a6,a0,a6
	lw	a5,56(a6)
	lw	a4,0(a1)
	mv	s1,a1
	addi	a5,a5,-1
	sw	a5,56(a6)
	lw	a5,12(a1)
	mv	s2,a0
	beq	a4,zero,.L28
	slli	a4,a5,2
	add	a4,a0,a4
	lw	a4,56(a4)
	beq	a4,zero,.L36
.L30:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L37
	lw	s1,4(sp)
	lw	s2,0(sp)
.L24:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L28:
	slli	a4,a5,2
	add	a4,a0,a4
	lw	a4,56(a4)
	bne	a4,zero,.L30
	lw	a3,8(a0)
	li	a4,1
	addi	a5,a5,16
	lw	a2,152(a3)
	sll	a5,a4,a5
	not	a5,a5
	and	a5,a5,a2
	sw	a5,152(a3)
	sw	a5,296(a0)
	lw	a5,12(a1)
	lw	a3,8(a0)
	addi	a5,a5,16
	lw	a2,148(a3)
	sll	a5,a4,a5
	not	a5,a5
	and	a5,a5,a2
	sw	a5,148(a3)
	sw	a5,292(a0)
	j	.L30
.L35:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L24
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,351
	li	a5,8
	lla	a3,__FUNCTION__.18
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	j	.L24
.L36:
	lw	a3,8(a0)
	li	a4,1
	addi	a5,a5,16
	lw	a2,152(a3)
	sll	a5,a4,a5
	not	a5,a5
	and	a5,a5,a2
	sw	a5,152(a3)
	sw	a5,296(a0)
	lw	a5,4(a1)
	lw	a2,8(a1)
	lw	a3,8(a0)
	slli	a5,a5,2
	add	a5,a5,a2
	lw	a2,116(a3)
	sll	a5,a4,a5
	not	a5,a5
	and	a5,a5,a2
	sw	a5,116(a3)
	sw	a5,288(a0)
	j	.L30
.L37:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,386
	lla	a3,__FUNCTION__.18
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a4,8(s2)
	lw	a5,12(s1)
	lw	a1,0(s1)
	addi	a3,a4,148
	addi	a0,a4,152
	lw	a2,116(a4)
	lw	a3,0(a3)
	lw	a4,0(a0)
	lla	a0,.LC4
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s1,4(sp)
	lw	s2,0(sp)
	j	.L24
	.size	vcuExit, .-vcuExit
	.section	.rodata.str1.4
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: in param is null\n"
	.text
	.align	1
	.globl	vcuDestroy
	.type	vcuDestroy, @function
vcuDestroy:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L42
	call	kfree
.L38:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L42:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L38
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,397
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	j	.L38
	.size	vcuDestroy, .-vcuDestroy
	.align	1
	.globl	vcuNeedTrigger
	.type	vcuNeedTrigger, @function
vcuNeedTrigger:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a5,1
	sw	a5,52(a0)
	addi	sp,sp,16
	jr	ra
	.size	vcuNeedTrigger, .-vcuNeedTrigger
	.align	1
	.globl	vcuTrigger
	.type	vcuTrigger, @function
vcuTrigger:
	beq	a0,zero,.L55
	lw	a5,52(a0)
	beq	a5,zero,.L52
	lw	a4,8(a0)
	sw	zero,52(a0)
	lw	a5,16(a4)
	ori	a5,a5,1
	sw	a5,16(a4)
	ret
.L55:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L56
.L52:
	ret
.L56:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,443
	lla	a3,.LANCHOR0+12
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	vcuTrigger, .-vcuTrigger
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: check frame_info_ready failed\n"
	.text
	.align	1
	.globl	vcuStop
	.type	vcuStop, @function
vcuStop:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	beq	a0,zero,.L69
	sw	s1,20(sp)
	sw	s2,16(sp)
	lw	a4,8(a0)
	li	s1,1
	mv	s2,a0
	lw	a5,20(a4)
	and	a5,a5,s1
	beq	a5,zero,.L62
	sw	s4,8(sp)
	li	s4,8192
	sw	s3,12(sp)
	mv	s3,s4
	sw	s5,4(sp)
	addi	s4,s4,1818
	addi	s3,s3,1808
	li	s5,101
	j	.L61
.L63:
	beq	s1,s5,.L70
.L61:
	li	a2,2
	mv	a1,s4
	mv	a0,s3
	call	usleep_range_state
	lw	a4,8(s2)
	addi	s1,s1,1
	lw	a5,20(a4)
	andi	a5,a5,1
	bne	a5,zero,.L63
.L68:
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
.L62:
	lw	a5,16(a4)
	ori	a5,a5,2
	sw	a5,16(a4)
	lw	s1,20(sp)
	lw	s2,16(sp)
.L57:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L69:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L57
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,487
	lla	a3,__FUNCTION__.15
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	j	.L57
.L70:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a3,a5,.L68
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,502
	lla	a3,__FUNCTION__.15
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	a4,8(s2)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	j	.L62
	.size	vcuStop, .-vcuStop
	.align	1
	.globl	vcuStopDebug
	.type	vcuStopDebug, @function
vcuStopDebug:
	beq	a0,zero,.L79
	lw	a4,8(a0)
	li	a3,1
	lw	a5,16(a4)
	ori	a5,a5,2
	sw	a5,16(a4)
	sw	a3,48(a0)
	ret
.L79:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L80
	ret
.L80:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,524
	lla	a3,.LANCHOR0+24
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	vcuStopDebug, .-vcuStopDebug
	.align	1
	.globl	vcuCheckIsReadyUpdateGroupFrameInfo
	.type	vcuCheckIsReadyUpdateGroupFrameInfo, @function
vcuCheckIsReadyUpdateGroupFrameInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,8(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a0,20(a5)
	not	a0,a0
	andi	a0,a0,1
	addi	sp,sp,16
	jr	ra
	.size	vcuCheckIsReadyUpdateGroupFrameInfo, .-vcuCheckIsReadyUpdateGroupFrameInfo
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: pVcuCxt is null\n"
	.align	2
.LC9:
	.string	"VcuReg24_Status0: 0x%x"
	.text
	.align	1
	.globl	vcuDebugGetFinishFrameNum
	.type	vcuDebugGetFinishFrameNum, @function
vcuDebugGetFinishFrameNum:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L89
	sw	s1,4(sp)
	mv	s1,a1
	sw	s2,0(sp)
	li	a2,104
	mv	s2,a0
	li	a1,0
	mv	a0,s1
	call	memset
	lw	a3,8(s2)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	lw	s2,36(a3)
	bleu	a4,a5,.L90
.L87:
	srli	a4,s2,8
	srli	a5,s2,16
	andi	a4,a4,0xff
	srli	s2,s2,24
	andi	a5,a5,0xff
	sw	a4,0(s1)
	sw	a5,4(s1)
	sw	s2,8(s1)
	lw	s1,4(sp)
	lw	s2,0(sp)
	li	a0,0
.L83:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L89:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L91
	li	a0,-1
	j	.L83
.L91:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,952
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	li	a0,-1
	j	.L83
.L90:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,961
	lla	a3,.LANCHOR0+40
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a1,s2
	lla	a0,.LC9
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L87
	.size	vcuDebugGetFinishFrameNum, .-vcuDebugGetFinishFrameNum
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: before clean: frame_info_ready = %d\n"
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: before clean: frame_info_ready = %d, value = 0x%x\n"
	.text
	.align	1
	.globl	vcuDebugCleanFrameReady
	.type	vcuDebugCleanFrameReady, @function
vcuDebugCleanFrameReady:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s2)
	beq	a0,zero,.L100
	sw	s1,20(sp)
	lw	a5,8(a0)
	li	a3,3
	mv	s1,a0
	lw	a6,20(a5)
	addi	a5,a5,20
	bleu	a4,a3,.L101
.L95:
	andi	a6,a6,-2
	sw	a6,0(a5)
	lw	a3,8(s1)
	lw	a4,0(s2)
	li	a5,3
	lw	a6,20(a3)
	bleu	a4,a5,.L96
.L98:
	lw	s1,20(sp)
	li	a0,0
.L92:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L100:
	li	a5,5
	bleu	a4,a5,.L102
	li	a0,-1
	j	.L92
.L102:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,979
	lla	a3,.LANCHOR0+68
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	li	a0,-1
	j	.L92
.L96:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,994
	andi	a5,a6,1
	lla	a3,.LANCHOR0+68
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	j	.L98
.L101:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,988
	andi	a5,a6,1
	lla	a3,.LANCHOR0+68
	lla	a2,.LC0
	lla	a0,.LC10
	sw	a6,-20(s0)
	call	_printk
	lw	a5,8(s1)
	lw	a6,-20(s0)
	addi	a5,a5,20
	j	.L95
	.size	vcuDebugCleanFrameReady, .-vcuDebugCleanFrameReady
	.align	1
	.globl	vcuDebugResetEncoder
	.type	vcuDebugResetEncoder, @function
vcuDebugResetEncoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	lw	a4,16(a0)
	li	a5,16777216
	mv	s2,a0
	lw	s1,4(a4)
	li	a2,2
	li	a1,1010
	or	a5,s1,a5
	sw	a5,4(a4)
	li	a0,1000
	call	usleep_range_state
	lw	a4,16(s2)
	li	a5,-16777216
	addi	a5,a5,-1
	and	s1,s1,a5
	sw	s1,4(a4)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	vcuDebugResetEncoder, .-vcuDebugResetEncoder
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"restore: 0x70 = 0x%x, 0x74 = 0x%x, 0x94 = 0x%x, 0x98 = 0x%x"
	.text
	.align	1
	.globl	vcuRestore
	.type	vcuRestore, @function
vcuRestore:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	mv	s1,a0
	bleu	a4,a5,.L108
.L106:
	lw	a4,284(s1)
	lw	a5,8(s1)
	sw	a4,112(a5)
	lw	a4,288(s1)
	lw	a5,8(s1)
	sw	a4,116(a5)
	lw	a4,292(s1)
	lw	a5,8(s1)
	sw	a4,148(a5)
	lw	a4,296(s1)
	lw	a5,8(s1)
	sw	a4,152(a5)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L108:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1022
	lla	a3,.LANCHOR0+92
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a4,296(s1)
	lw	a3,292(s1)
	lw	a2,288(s1)
	lw	a1,284(s1)
	lla	a0,.LC12
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L106
	.size	vcuRestore, .-vcuRestore
	.section	.rodata.str1.4
	.align	2
.LC13:
	.string	"%s: %s <%s:%u>: just reset vcu_ctrl_reset_enable\n"
	.text
	.align	1
	.globl	vcuReset_justVcu
	.type	vcuReset_justVcu, @function
vcuReset_justVcu:
	lw	a4,8(a0)
	li	a3,5
	lw	a5,12(a4)
	ori	a5,a5,16
	sw	a5,12(a4)
	lw	a5,CDC_GLOBAL_LOG_LEVEL
	bleu	a5,a3,.L115
	ret
.L115:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1039
	lla	a3,.LANCHOR0+104
	lla	a2,.LC0
	lla	a0,.LC13
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	vcuReset_justVcu, .-vcuReset_justVcu
	.section	.rodata.str1.4
	.align	2
.LC14:
	.string	"%s: %s <%s:%u>: \033[40;31mvcu busy 0x%x\033[0m\n"
	.text
	.align	1
	.globl	vcuReset
	.type	vcuReset, @function
vcuReset:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s5,4(sp)
	sw	ra,28(sp)
	sw	s4,8(sp)
	sw	s6,0(sp)
	addi	s0,sp,32
	lw	s4,8(a0)
	mv	s5,a0
	li	s1,0
	lw	s6,152(s4)
	li	s3,20
	addi	s2,s4,40
	sb	zero,154(s4)
	j	.L118
.L127:
	addi	s1,s1,1
	call	usleep_range_state
	beq	s1,s3,.L126
.L118:
	lw	a5,0(s2)
	li	a2,2
	li	a1,1010
	li	a0,1000
	blt	a5,zero,.L127
	lw	a4,12(s4)
	li	a5,16777216
	li	a2,2
	ori	a4,a4,16
	sw	a4,12(s4)
	lw	a4,16(s5)
	li	a1,1010
	li	a0,1000
	lw	s1,4(a4)
	or	a5,s1,a5
	sw	a5,4(a4)
	call	usleep_range_state
	lw	a4,16(s5)
	li	a5,-16777216
	addi	a5,a5,-1
	and	s1,s1,a5
	sw	s1,4(a4)
	li	a2,2
	li	a1,1010
	li	a0,1000
	call	usleep_range_state
	lw	a5,12(s4)
	andi	a5,a5,-17
	sw	a5,12(s4)
	j	.L121
.L126:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L128
.L121:
	sw	s6,152(s4)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	addi	sp,sp,32
	jr	ra
.L128:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a5,40(s4)
	li	a4,1083
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC14
	call	_printk
	j	.L121
	.size	vcuReset, .-vcuReset
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC failed, size = %x\033[0m\n"
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: initconfig: coreIndex = %d, bVcuAutoMode = %d\n"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: vcu_version = 0x%x\n"
	.text
	.align	1
	.globl	vcuCreate
	.type	vcuCreate, @function
vcuCreate:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s2,a0
	lw	a0,kmalloc_caches+36
	li	a1,4096
	addi	a1,a1,-576
	li	a2,304
	call	kmalloc_trace
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s3)
	mv	s1,a0
	beq	a0,zero,.L136
	li	a4,3
	bleu	a5,a4,.L137
.L133:
	li	a2,304
	li	a1,0
	mv	a0,s1
	call	memset
	mv	a1,s2
	li	a2,36
	addi	a0,s1,12
	call	memcpy
	lw	a5,8(s2)
	mv	a0,s1
	sw	a5,8(s1)
	call	vcuReset
	lw	a5,8(s1)
	lw	a3,0(s3)
	li	a4,3
	lw	a5,0(a5)
	bleu	a3,a4,.L138
.L129:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L136:
	li	a4,6
	bgtu	a5,a4,.L129
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,251
	li	a5,304
	lla	a3,.LANCHOR0+136
	lla	a2,.LC0
	lla	a0,.LC15
	call	_printk
	j	.L129
.L138:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+136
	li	a4,266
	lla	a2,.LC0
	lla	a0,.LC17
	call	_printk
	j	.L129
.L137:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a6,12(s2)
	lw	a5,0(s2)
	li	a4,255
	lla	a3,.LANCHOR0+136
	lla	a2,.LC0
	lla	a0,.LC16
	call	_printk
	j	.L133
	.size	vcuCreate, .-vcuCreate
	.section	.rodata.str1.4
	.align	2
.LC18:
	.string	"%s: %s <%s:%u>: bAutoMode = %d\n"
	.text
	.align	1
	.globl	vcuDebugSetAutoMode
	.type	vcuDebugSetAutoMode, @function
vcuDebugSetAutoMode:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,3
	mv	s1,a0
	mv	a5,a1
	bleu	a3,a4,.L142
.L140:
	sw	a5,24(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L142:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+148
	li	a4,1092
	lla	a2,.LC0
	lla	a0,.LC18
	sw	a5,-20(s0)
	call	_printk
	lw	a5,-20(s0)
	j	.L140
	.size	vcuDebugSetAutoMode, .-vcuDebugSetAutoMode
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: \033[40;31mno b_err\033[0m\n"
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: mDebugInfo.irq_cnt = %d\n"
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: \033[40;31mirq_cnt %d ahb0_00_size 0x%x ahb0_1c_ve_sta 0x%x vcu_sta0 0x%x vcu_sta1 0x%x, group_num[%d]\033[0m\n"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: [%d]ahb0: 0x00 0x%x val_ahb0_14 0x%x  val_ahb0_1c 0x%x\n"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: [%d]top_5c: 0x%x, irq_20: 0x%x, sta0_24: 0x%x, sta1_28: 0x%x\n"
	.align	2
.LC24:
	.string	"%s: %s <%s:%u>: [%d]csi: 0x70: 0x%x, 0x74: 0x%x, 0x78: 0x%x, 0x7c: 0x%x\n"
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: [%d]csi: 0x80: 0x%x, 0x84: 0x%x, 0x88: 0x%x, 0x8c: 0x%x\n"
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: [%d]chSta0_90: 0x%x, chMode_94: 0x%x, chEn_98: 0x%x, chSta1_9c: 0x%x\n"
	.align	2
.LC27:
	.string	"%s: %s <%s:%u>: pVcuCxt->mInitConfig.veFreq is 0\n"
	.align	2
.LC28:
	.string	"%s: %s <%s:%u>: [%d]vcu_cycle: 0x30: 0x%x, cycleTime = %d us, int_time = %lld us\n"
	.align	2
.LC29:
	.string	"%s: %s <%s:%u>: cur: i %d s%db%d csiCurFAddr 0x%x s_cnt %d bk_cnt %d valid %d\n"
	.align	2
.LC30:
	.string	"%s: %s <%s:%u>: \033[40;31mencode bitstream is exceed vbv size\033[0m\n"
	.align	2
.LC31:
	.string	"%s: %s <%s:%u>: \033[40;31monline-error: csi err war\033[0m\n"
	.align	2
.LC32:
	.string	"%s: %s <%s:%u>: \033[40;31monline-error: csi err int\033[0m\n"
	.align	2
.LC33:
	.string	"%s: %s <%s:%u>: \033[40;31monline-error: csi close war\033[0m\n"
	.align	2
.LC34:
	.string	"%s: %s <%s:%u>: \033[40;31monline-error: csi close int\033[0m\n"
	.align	2
.LC35:
	.string	"%s: %s <%s:%u>: \033[40;31monline-error: csi reset\033[0m\n"
	.align	2
.LC36:
	.string	"%s: %s <%s:%u>: \033[40;31monline-error: overwrite\033[0m\n"
	.align	2
.LC37:
	.string	"vcu counter0: %d, value 0x%x"
	.align	2
.LC38:
	.string	"vcu counter1: %d, value 0x%x"
	.align	2
.LC39:
	.string	"finishGroupId = %d, curGroupId = %d, gotTotalFrameNum = %d,  finishFrameNum = %d, groupResult = 0x%x, nRegCnt = %d"
	.text
	.align	1
	.globl	vcu_get_err_finish_status
	.type	vcu_get_err_finish_status, @function
vcu_get_err_finish_status:
	addi	sp,sp,-464
	sw	s0,456(sp)
	sw	s5,436(sp)
	sw	s6,432(sp)
	addi	s0,sp,464
	sw	ra,460(sp)
	mv	s6,a0
	mv	s5,a1
	addi	a0,s0,-424
	li	a2,352
	li	a1,0
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	call	memset
	beq	s6,zero,.L218
	sw	s3,444(sp)
	sw	s9,420(sp)
	lw	s9,20(s5)
	li	s3,0
	li	a3,8
	addi	a5,s9,344
.L147:
	lw	a4,0(a5)
	bne	a4,zero,.L146
	addi	s3,s3,1
	addi	a5,a5,40
	bne	s3,a3,.L147
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L219
	lw	s3,444(sp)
	lw	s9,420(sp)
.L145:
	li	a0,-1
	j	.L143
.L146:
	sw	s7,428(sp)
	slli	s7,s3,2
	add	a5,s7,s3
	slli	a5,a5,3
	sw	s8,424(sp)
	addi	s8,a5,324
	sw	s4,440(sp)
	add	a5,s9,a5
	sw	s1,452(sp)
	sw	s2,448(sp)
	sw	s10,416(sp)
	sw	s11,412(sp)
	add	s8,s9,s8
	sw	zero,344(a5)
	mv	a1,s8
	li	a2,40
	addi	a0,s5,64
	call	memcpy
	lw	a5,32(s6)
	lw	a0,36(s6)
	addi	a1,s0,-424
	lw	a5,168(a5)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	jalr	a5
	lw	a4,0(s4)
	li	a5,5
	bleu	a4,a5,.L220
.L150:
	li	a5,6
	bleu	a4,a5,.L221
.L152:
	addi	s1,s0,-424
	mv	s2,s1
	li	a5,7
	li	s11,5
	li	s10,-1
.L160:
	lw	a3,68(s2)
	bleu	a4,s11,.L222
.L159:
	addi	a5,a5,-1
	addi	s2,s2,-4
	bne	a5,s10,.L160
	li	s11,7
	li	s10,5
	li	s2,-1
	j	.L163
.L224:
	lw	a4,0(s4)
.L163:
	lw	a3,132(s1)
	bleu	a4,s10,.L223
.L161:
	addi	s11,s11,-1
	addi	s1,s1,-4
	bne	s11,s2,.L224
	add	a5,s7,s3
	slli	a5,a5,3
	add	a5,s9,a5
	lw	a5,352(a5)
	andi	a5,a5,2
	beq	a5,zero,.L164
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L225
.L165:
	li	a5,1
	sw	a5,56(s5)
.L164:
	add	s7,s7,s3
	slli	s7,s7,3
	add	s7,s9,s7
	lw	a5,360(s7)
	andi	a4,a5,1
	beq	a4,zero,.L166
	lw	a3,0(s4)
	li	a4,6
	bleu	a3,a4,.L226
.L166:
	andi	a4,a5,2
	beq	a4,zero,.L167
	lw	a3,0(s4)
	li	a4,6
	bleu	a3,a4,.L227
.L167:
	andi	a4,a5,4
	beq	a4,zero,.L168
	lw	a3,0(s4)
	li	a4,6
	bleu	a3,a4,.L228
.L168:
	andi	a4,a5,8
	beq	a4,zero,.L169
	lw	a3,0(s4)
	li	a4,6
	bleu	a3,a4,.L229
.L169:
	andi	a4,a5,16
	bne	a4,zero,.L230
.L170:
	andi	a5,a5,32
	beq	a5,zero,.L173
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L231
.L175:
	li	a5,1
	sw	a5,60(s5)
.L173:
	li	a5,1
	sw	a5,12(s5)
	sw	zero,0(s5)
	lw	a5,16(s8)
	andi	a5,a5,2
	seqz	a5,a5
	neg	a5,a5
	andi	a5,a5,-2
	addi	a5,a5,3
	sw	a5,12(s5)
	lw	a4,16(s8)
	andi	a3,a4,4
	beq	a3,zero,.L177
	ori	a5,a5,4
	sw	a5,12(s5)
	lw	a4,16(s8)
.L177:
	andi	a3,a4,8
	beq	a3,zero,.L178
	ori	a5,a5,8
	sw	a5,12(s5)
	lw	a4,16(s8)
	andi	a4,a4,16
	bne	a4,zero,.L180
.L179:
	ori	a5,a5,1
	sw	a5,12(s5)
.L180:
	li	a5,1
	sw	a5,52(s6)
	sw	zero,4(s5)
	lw	a5,8(s6)
	lw	a4,0(s4)
	li	s1,2
	lw	s2,44(a5)
	bleu	a4,s1,.L232
	lw	a5,48(a5)
.L184:
	lw	s1,452(sp)
	lw	s2,448(sp)
	lw	s3,444(sp)
	lw	s4,440(sp)
	lw	s7,428(sp)
	lw	s8,424(sp)
	lw	s9,420(sp)
	lw	s10,416(sp)
	lw	s11,412(sp)
	li	a0,0
.L143:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L233
	lw	ra,460(sp)
	lw	s0,456(sp)
	lw	s5,436(sp)
	lw	s6,432(sp)
	addi	sp,sp,464
	jr	ra
.L230:
	lw	a3,0(s4)
	li	a4,6
	bleu	a3,a4,.L234
	andi	a5,a5,32
	bne	a5,zero,.L175
	j	.L173
.L178:
	andi	a4,a4,16
	bne	a4,zero,.L180
	j	.L179
.L218:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L145
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1108
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	li	a0,-1
	j	.L143
.L233:
	sw	s1,452(sp)
	sw	s2,448(sp)
	sw	s3,444(sp)
	sw	s4,440(sp)
	sw	s7,428(sp)
	sw	s8,424(sp)
	sw	s9,420(sp)
	sw	s10,416(sp)
	sw	s11,412(sp)
	call	__stack_chk_fail
.L229:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1188
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC34
	call	_printk
	li	a5,40
	mul	a5,s3,a5
	add	a5,s9,a5
	lw	a5,360(a5)
	j	.L169
.L228:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1185
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC33
	call	_printk
	li	a5,40
	mul	a5,s3,a5
	add	a5,s9,a5
	lw	a5,360(a5)
	j	.L168
.L227:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1182
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC32
	call	_printk
	li	a5,40
	mul	a5,s3,a5
	add	a5,s9,a5
	lw	a5,360(a5)
	j	.L167
.L226:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1179
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC31
	call	_printk
	li	a5,40
	mul	a5,s3,a5
	add	a5,s9,a5
	lw	a5,360(a5)
	j	.L166
.L231:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1194
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC36
	call	_printk
	j	.L175
.L232:
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,8(s3)
	li	a4,1216
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s2
	slli	a1,s2,4
	lla	a0,.LC37
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a4,8(s6)
	lw	a5,0(s4)
	lw	s2,48(a4)
	bgtu	a5,s1,.L184
	lw	a1,8(s3)
	li	a4,1220
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s2
	slli	a1,s2,4
	lla	a0,.LC38
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s1,.L184
	lw	a1,8(s3)
	li	a4,1223
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a6,4(s6)
	lw	a5,12(s5)
	lw	a4,4(s5)
	lw	a3,8(s5)
	lw	a1,0(s5)
	li	a2,0
	lla	a0,.LC39
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L184
.L234:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1191
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC35
	call	_printk
	li	a5,40
	mul	s3,s3,a5
	add	s9,s9,s3
	lw	a5,360(s9)
	j	.L170
.L221:
	li	s1,40
	mul	s1,s3,s1
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,24(s2)
	li	a4,1132
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC21
	li	s10,5
	add	s1,s9,s1
	lw	t1,332(s1)
	lw	a7,352(s1)
	lw	a6,348(s1)
	lw	a5,356(s1)
	sw	t1,8(sp)
	lw	t1,340(s1)
	sw	t1,4(sp)
	lw	t1,336(s1)
	sw	t1,0(sp)
	call	_printk
	lw	a4,0(s4)
	bgtu	a4,s10,.L152
	lw	a4,352(s1)
	lw	a1,20(s2)
	lw	a6,348(s1)
	lw	a5,356(s1)
	lw	a7,-284(s0)
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+168
	li	a4,1135
	lla	a2,.LC0
	lla	a0,.LC22
	call	_printk
	lw	a4,0(s4)
	bgtu	a4,s10,.L152
	lw	a3,-240(s0)
	lw	a4,-244(s0)
	lw	a1,20(s2)
	lw	a5,356(s1)
	lw	a7,-248(s0)
	lw	a6,-288(s0)
	sw	a3,4(sp)
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+168
	li	a4,1137
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	lw	a4,0(s4)
	bgtu	a4,s10,.L152
	lw	a3,-156(s0)
	lw	a4,-160(s0)
	lw	a1,20(s2)
	lw	a5,356(s1)
	lw	a7,-164(s0)
	lw	a6,-168(s0)
	sw	a3,4(sp)
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+168
	li	a4,1139
	lla	a2,.LC0
	lla	a0,.LC24
	call	_printk
	lw	a4,0(s4)
	bgtu	a4,s10,.L152
	lw	a3,-140(s0)
	lw	a4,-144(s0)
	lw	a1,20(s2)
	lw	a5,356(s1)
	lw	a7,-148(s0)
	lw	a6,-152(s0)
	sw	a3,4(sp)
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+168
	li	a4,1141
	lla	a2,.LC0
	lla	a0,.LC25
	call	_printk
	lw	a4,0(s4)
	bgtu	a4,s10,.L152
	lw	a3,-124(s0)
	lw	a4,-128(s0)
	lw	a5,356(s1)
	lw	a1,20(s2)
	lw	a7,-132(s0)
	lw	a6,-136(s0)
	sw	a3,4(sp)
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+168
	li	a4,1143
	lla	a2,.LC0
	lla	a0,.LC26
	call	_printk
	lw	s1,44(s6)
	lw	a4,0(s4)
	beq	s1,zero,.L157
	li	a5,999424
	addi	a5,a5,576
	divu	a5,s1,a5
	lw	a3,-232(s0)
	slli	a3,a3,4
	divu	s1,a3,a5
.L158:
	li	a5,5
	bgtu	a4,a5,.L152
	li	a5,40
	mul	a5,s3,a5
	lw	a0,-80(s0)
	lw	a1,-76(s0)
	lw	s2,20(s2)
	lw	s10,-232(s0)
	li	a2,1000
	li	a3,0
	add	a5,s9,a5
	lw	s11,356(a5)
	call	__divdi3
	sw	a0,0(sp)
	sw	a1,4(sp)
	li	a4,1152
	mv	a7,s1
	mv	a6,s10
	mv	a5,s11
	mv	a1,s2
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC28
	call	_printk
	lw	a4,0(s4)
	j	.L152
.L220:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	lw	a5,-420(s0)
	li	a4,1130
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC20
	call	_printk
	lw	a4,0(s4)
	j	.L150
.L219:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1123
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC19
	call	_printk
	lw	s3,444(sp)
	lw	s9,420(sp)
	li	a0,-1
	j	.L143
.L223:
	lw	a0,100(s1)
	lla	a1,CDC_LOG_LEVEL_NAME
	lw	a1,20(a1)
	srli	a2,a3,20
	srli	a4,a3,8
	slli	a0,a0,2
	andi	a2,a2,1
	andi	a4,a4,0xff
	srli	a6,a3,16
	andi	a3,a3,255
	sw	a0,0(sp)
	sw	a2,12(sp)
	sw	a4,4(sp)
	andi	a6,a6,15
	sw	a3,8(sp)
	li	a7,1
	mv	a5,s11
	li	a4,1168
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC29
	call	_printk
	j	.L161
.L225:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1174
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC30
	call	_printk
	j	.L165
.L222:
	lw	a0,36(s2)
	lla	a1,CDC_LOG_LEVEL_NAME
	lw	a1,20(a1)
	srli	a2,a3,20
	srli	a4,a3,8
	slli	a0,a0,2
	andi	a2,a2,1
	andi	a4,a4,0xff
	srli	a6,a3,16
	andi	a3,a3,255
	sw	a0,0(sp)
	sw	a2,12(sp)
	sw	a4,4(sp)
	sw	a3,8(sp)
	li	a4,1160
	andi	a6,a6,15
	li	a7,0
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC29
	sw	a5,-436(s0)
	call	_printk
	lw	a4,0(s4)
	lw	a5,-436(s0)
	j	.L159
.L157:
	bgtu	a4,s10,.L152
	lw	a1,20(s2)
	li	a4,1150
	lla	a3,.LANCHOR0+168
	lla	a2,.LC0
	lla	a0,.LC27
	call	_printk
	lw	a4,0(s4)
	j	.L158
	.size	vcu_get_err_finish_status, .-vcu_get_err_finish_status
	.section	.rodata.str1.4
	.align	2
.LC40:
	.string	"%s: %s <%s:%u>: \033[40;31m[dbytest] un pending\033[0m\n"
	.align	2
.LC41:
	.string	"vcu_sta0 = 0x%x, vcu_sta1 = 0x%x, groupNum = %d"
	.text
	.align	1
	.globl	vcuGetFinishGroupStatus
	.type	vcuGetFinishGroupStatus, @function
vcuGetFinishGroupStatus:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s6,16(sp)
	sw	ra,44(sp)
	sw	s7,12(sp)
	addi	s0,sp,48
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	lw	s7,8(a0)
	lw	a2,0(s6)
	beq	a0,zero,.L265
	sw	s1,36(sp)
	sw	s2,32(sp)
	sw	s5,20(sp)
	sw	s4,24(sp)
	lw	s4,20(a1)
	li	a3,8
	mv	s5,a0
	mv	s2,a1
	li	s1,0
	add	a5,s4,a3
.L239:
	lw	a4,0(a5)
	addi	a5,a5,40
	bne	a4,zero,.L238
	addi	s1,s1,1
	bne	s1,a3,.L239
	li	a5,6
	bleu	a2,a5,.L266
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
.L237:
	li	a0,-1
	j	.L235
.L238:
	sw	s3,28(sp)
	slli	s3,s1,2
	add	s3,s3,s1
	slli	s3,s3,3
	sw	s8,8(sp)
	add	s8,s4,s3
	sw	zero,8(s8)
	sw	s1,16(s2)
	li	a5,2
	bleu	a2,a5,.L267
.L242:
	lla	a0,.LANCHOR1
	call	mutex_lock
	slli	s1,s1,4
	sw	s1,224(s7)
	addi	s3,s3,4
	lla	a0,.LANCHOR1
	add	s4,s4,s3
	lw	s1,228(s7)
	call	mutex_unlock
	sw	zero,12(s2)
	sw	zero,0(s2)
	lw	a3,16(s4)
	andi	a3,a3,2
	sw	a3,12(s2)
	lw	a2,16(s4)
	mv	a4,a3
	andi	a5,a2,4
	bne	a5,zero,.L268
	srli	a5,s1,8
	andi	a1,a2,8
	andi	a5,a5,0xff
	bne	a1,zero,.L245
	andi	a2,a2,16
	beq	a2,zero,.L246
	bne	a3,zero,.L249
	mv	a4,a5
.L251:
	sw	a4,8(s2)
	sw	a5,4(s2)
	lw	a5,8(s5)
	lw	a4,0(s6)
	li	s1,2
	lw	s3,44(a5)
	bleu	a4,s1,.L269
	lw	a5,48(a5)
	sw	zero,52(s2)
	slli	a5,a5,4
	sw	a5,48(s2)
.L254:
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s8,8(sp)
	li	a0,0
.L235:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	addi	sp,sp,48
	jr	ra
.L268:
	ori	a4,a3,4
	sw	a4,12(s2)
	lw	a3,16(s4)
	srli	a5,s1,8
	andi	a5,a5,0xff
	andi	a2,a3,8
	bne	a2,zero,.L245
	andi	a3,a3,16
	beq	a3,zero,.L246
.L249:
	li	a3,1
	mv	a4,a5
	sw	a3,52(s5)
	li	a5,0
	j	.L251
.L245:
	ori	a4,a4,8
	sw	a4,12(s2)
	lw	a3,16(s4)
	andi	a3,a3,16
	bne	a3,zero,.L249
.L246:
	ori	a4,a4,1
	sw	a4,12(s2)
	j	.L249
.L265:
	li	a5,5
	bgtu	a2,a5,.L237
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1249
	lla	a3,.LANCHOR0+196
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	li	a0,-1
	j	.L235
.L269:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	li	a4,1354
	lla	a3,.LANCHOR0+196
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s3
	slli	a1,s3,4
	lla	a0,.LC37
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a4,8(s5)
	lw	a5,0(s6)
	lw	s7,48(a4)
	slli	s3,s7,4
	bleu	a5,s1,.L270
	sw	s3,48(s2)
	sw	zero,52(s2)
	j	.L254
.L270:
	lw	a1,8(s4)
	li	a4,1358
	lla	a3,.LANCHOR0+196
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s7
	mv	a1,s3
	lla	a0,.LC38
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s6)
	sw	s3,48(s2)
	sw	zero,52(s2)
	bgtu	a5,s1,.L254
	lw	a1,8(s4)
	li	a4,1363
	lla	a3,.LANCHOR0+196
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a6,4(s5)
	lw	a5,12(s2)
	lw	a4,4(s2)
	lw	a3,8(s2)
	lw	a1,0(s2)
	li	a2,0
	lla	a0,.LC39
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L254
.L267:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1324
	lla	a3,.LANCHOR0+196
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	li	a5,40
	mul	a5,s1,a5
	lw	a1,16(s8)
	lw	a3,16(s2)
	lla	a0,.LC41
	add	a5,s4,a5
	lw	a2,20(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s1,16(s2)
	j	.L242
.L266:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1320
	lla	a3,.LANCHOR0+196
	lla	a2,.LC0
	lla	a0,.LC40
	call	_printk
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	li	a0,-1
	j	.L235
	.size	vcuGetFinishGroupStatus, .-vcuGetFinishGroupStatus
	.align	1
	.globl	vcuPrintCsiOnlineInfo
	.type	vcuPrintCsiOnlineInfo, @function
vcuPrintCsiOnlineInfo:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s3,44(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s4,40(sp)
	sw	s8,24(sp)
	addi	s0,sp,64
	lw	s4,8(a0)
	slli	s1,a1,7
	mv	s9,a1
	addi	s5,s4,224
	addi	s1,s1,368
	addi	s4,s4,228
	li	s3,7
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	li	s7,5
	li	s6,-1
.L273:
	lla	a0,.LANCHOR1
	call	mutex_lock
	lla	a0,.LANCHOR1
	sw	s1,0(s5)
	lw	s8,0(s4)
	call	mutex_unlock
	lla	a0,.LANCHOR1
	call	mutex_lock
	addi	s2,s1,8
	sw	s2,0(s5)
	lla	a0,.LANCHOR1
	lw	s2,0(s4)
	call	mutex_unlock
	lw	a5,0(s10)
	bleu	a5,s7,.L276
.L272:
	addi	s3,s3,-1
	addi	s1,s1,-16
	bne	s3,s6,.L273
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	lw	s10,16(sp)
	li	a0,0
	addi	sp,sp,64
	jr	ra
.L276:
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,20(a3)
	srli	a4,s2,20
	srli	a5,s2,8
	slli	s8,s8,2
	andi	a4,a4,1
	andi	a5,a5,0xff
	srli	a6,s2,16
	andi	s2,s2,255
	sw	s8,0(sp)
	sw	a4,12(sp)
	sw	a5,4(sp)
	andi	a6,a6,15
	sw	s2,8(sp)
	mv	a7,s9
	mv	a5,s3
	li	a4,1390
	lla	a3,.LANCHOR0+220
	lla	a2,.LC0
	lla	a0,.LC29
	call	_printk
	j	.L272
	.size	vcuPrintCsiOnlineInfo, .-vcuPrintCsiOnlineInfo
	.section	.rodata.str1.4
	.align	2
.LC42:
	.string	"%s: %s <%s:%u>: \033[40;31mloopReadCnt[%d] exceeds max value\033[0m\n"
	.align	2
.LC43:
	.string	"i %d s%db%d csiCurFrameAddr 0x%x bkFrmCnt %d historyValid %d sensorFrmCnt %d sensor_id %d"
	.align	2
.LC44:
	.string	"%s: %s <%s:%u>: addr or sensorInfo read twice are not the same: 0x%x, 0x%x, 0x%x, 0x%x\n"
	.align	2
.LC45:
	.string	"%s: %s <%s:%u>: maxLoopReadCnt = %d\n"
	.align	2
.LC46:
	.string	"%s: %s <%s:%u>: \033[40;31mi%d s%db%d cur 0x%x prev 0x%x csicur 0x%x\033[0m\n"
	.align	2
.LC47:
	.string	"%s: %s <%s:%u>: bkFrmCnt %d historyValid %d sensorFrmCnt %d sensor_id %d\n"
	.text
	.align	1
	.globl	vcuGetCsiOnlineInfo
	.type	vcuGetCsiOnlineInfo, @function
vcuGetCsiOnlineInfo:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s3,92(sp)
	addi	s0,sp,112
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	sw	ra,108(sp)
	sw	s1,100(sp)
	sw	s2,96(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s8,72(sp)
	lw	a5,4(a1)
	lw	s2,8(a0)
	mv	s11,a1
	slli	s9,a5,7
	sw	a5,-80(s0)
	addi	a5,s9,368
	sw	a5,-76(s0)
	li	a5,1
	addi	s3,s2,224
	sw	a0,-72(s0)
	sw	a2,-84(s0)
	addi	s2,s2,228
	sw	a5,-68(s0)
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	li	s6,2
	li	s7,-1
.L278:
	lw	a4,-72(s0)
	lw	a3,-68(s0)
	lw	a5,300(a4)
	bgeu	a5,a3,.L281
	sw	a3,300(a4)
.L281:
	lw	s1,-76(s0)
	li	s8,7
	j	.L296
.L283:
	addi	s8,s8,-1
	addi	s1,s1,-16
	beq	s8,s7,.L280
.L296:
	lla	a0,.LANCHOR1
	call	mutex_lock
	lla	a0,.LANCHOR1
	sw	s1,0(s3)
	lw	s5,0(s2)
	call	mutex_unlock
	lla	a0,.LANCHOR1
	call	mutex_lock
	addi	s4,s1,8
	sw	s4,0(s3)
	lla	a0,.LANCHOR1
	lw	s9,0(s2)
	call	mutex_unlock
	lw	a5,0(s10)
	srli	t1,s9,16
	andi	t1,t1,15
	bleu	a5,s6,.L308
.L282:
	lw	a5,0(s11)
	bne	t1,a5,.L283
	beq	s5,zero,.L283
	slli	a5,s9,11
	bge	a5,zero,.L283
	lla	a0,.LANCHOR1
	sw	t1,-88(s0)
	call	mutex_lock
	lla	a0,.LANCHOR1
	sw	s1,0(s3)
	lw	s1,0(s2)
	call	mutex_unlock
	lla	a0,.LANCHOR1
	call	mutex_lock
	sw	s4,0(s3)
	lw	a5,0(s2)
	lla	a0,.LANCHOR1
	mv	s4,a5
	sw	a5,-92(s0)
	call	mutex_unlock
	bne	s5,s1,.L284
	lw	t1,-88(s0)
	bne	s9,s4,.L284
	lw	a5,-72(s0)
	srli	s2,s9,8
	srli	s1,s9,20
	andi	s2,s2,0xff
	andi	s1,s1,1
	slli	a4,s5,2
	sw	t1,12(s11)
	sw	zero,20(s11)
	sw	s2,8(s11)
	sw	s1,16(s11)
	sw	a4,24(s11)
	lw	a5,40(a5)
	bne	a5,zero,.L288
	lw	a3,-84(s0)
	li	a5,1
	beq	a3,a5,.L309
.L288:
	lw	a5,0(s11)
	lw	a4,4(s11)
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a4,-72(s0)
	slli	a5,a5,2
	add	s8,a4,a5
	lw	a5,220(s8)
	bne	a5,zero,.L294
	li	a5,1
	sw	a5,220(s8)
	lw	a5,8(s11)
	sw	a5,156(s8)
.L294:
	lw	a5,8(s11)
	li	a0,0
	sw	a5,156(s8)
.L277:
	lw	ra,108(sp)
	lw	s0,104(sp)
	lw	s1,100(sp)
	lw	s2,96(sp)
	lw	s3,92(sp)
	lw	s4,88(sp)
	lw	s5,84(sp)
	lw	s6,80(sp)
	lw	s7,76(sp)
	lw	s8,72(sp)
	lw	s9,68(sp)
	lw	s10,64(sp)
	lw	s11,60(sp)
	addi	sp,sp,112
	jr	ra
.L284:
	lw	a5,0(s10)
	li	s4,3
	bleu	a5,s4,.L310
.L287:
	lw	a5,-68(s0)
	addi	a5,a5,1
	mv	a4,a5
	sw	a5,-68(s0)
	li	a5,1001
	bne	a4,a5,.L278
	lw	a4,0(s10)
	li	a5,6
	bleu	a4,a5,.L311
.L280:
	li	a0,-1
	j	.L277
.L309:
	lw	a6,0(s11)
	lw	a7,4(s11)
	lw	a3,-72(s0)
	slli	a5,a6,2
	add	a5,a5,a7
	slli	a5,a5,2
	add	a5,a3,a5
	lw	a3,88(a5)
	bne	a3,zero,.L289
	sw	a4,88(a5)
	lw	a7,4(s11)
	lw	a6,0(s11)
.L289:
	slli	a5,a6,2
	lw	a4,-72(s0)
	add	a5,a5,a7
	addi	a5,a5,20
	slli	a5,a5,2
	add	a5,a4,a5
	lw	a5,8(a5)
	lw	a4,24(s11)
	beq	a5,a4,.L290
	lw	a2,0(s10)
	li	a3,6
	bleu	a2,a3,.L312
.L292:
	lw	a1,-80(s0)
	lw	a0,-72(s0)
	call	vcuPrintCsiOnlineInfo
	lw	a7,4(s11)
	lw	a6,0(s11)
	lw	a4,24(s11)
.L290:
	slli	a6,a6,2
	lw	a3,-72(s0)
	add	a5,a6,a7
	addi	a5,a5,20
	slli	a5,a5,2
	add	a5,a3,a5
	sw	a4,8(a5)
	j	.L288
.L312:
	sw	t1,-68(s0)
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,24(s3)
	lla	a3,.LANCHOR0+244
	sw	a5,4(sp)
	sw	a4,0(sp)
	mv	a5,s8
	li	a4,1453
	sw	s5,8(sp)
	lla	a2,.LC0
	lla	a0,.LC46
	call	_printk
	lw	a4,0(s10)
	li	a5,5
	lw	t1,-68(s0)
	bgtu	a4,a5,.L292
	lw	a1,20(s3)
	mv	a7,s2
	sw	t1,0(sp)
	mv	a6,s1
	andi	a5,s9,0xff
	li	a4,1455
	lla	a3,.LANCHOR0+244
	lla	a2,.LC0
	lla	a0,.LC47
	call	_printk
	j	.L292
.L310:
	lw	a5,-92(s0)
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,12(s8)
	slli	a7,s1,2
	sw	a5,0(sp)
	mv	a6,s9
	slli	a5,s5,2
	li	a4,1436
	lla	a3,.LANCHOR0+244
	lla	a2,.LC0
	lla	a0,.LC44
	call	_printk
	lw	a5,0(s10)
	bgtu	a5,s4,.L287
	lw	a5,-72(s0)
	lw	a1,12(s8)
	li	a4,1438
	lw	a5,300(a5)
	lla	a3,.LANCHOR0+244
	lla	a2,.LC0
	lla	a0,.LC45
	call	_printk
	j	.L287
.L311:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	lw	a5,-68(s0)
	li	a4,1413
	lla	a3,.LANCHOR0+244
	lla	a2,.LC0
	lla	a0,.LC42
	call	_printk
	li	a0,-1
	j	.L277
.L308:
	sw	t1,-88(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1424
	lla	a3,.LANCHOR0+244
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	t1,-88(s0)
	lw	a3,-80(s0)
	srli	a5,s9,20
	srli	a7,s9,8
	sw	t1,0(sp)
	andi	a6,a5,1
	mv	a2,t1
	andi	a7,a7,0xff
	andi	a5,s9,0xff
	mv	a4,s5
	mv	a1,s8
	lla	a0,.LC43
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	t1,-88(s0)
	j	.L282
	.size	vcuGetCsiOnlineInfo, .-vcuGetCsiOnlineInfo
	.section	.rodata.str1.4
	.align	2
.LC48:
	.string	"read reg_0x08 = 0x%x"
	.align	2
.LC49:
	.string	"read reg_0x14 = 0x%x"
	.align	2
.LC50:
	.string	"read reg_0x20 = 0x%x"
	.align	2
.LC51:
	.string	"vcu_group_timeout_cycles = %d"
	.align	2
.LC52:
	.string	"groupBufPhyAddr = 0x%x, virAddr = %p"
	.align	2
.LC53:
	.string	"reg = 0x%x, val = 0x%x"
	.align	2
.LC54:
	.string	"frame info: input addr = 0x%x 0x%x, input size = %d, output addr = 0x%x 0x%x, cycle = %d"
	.align	2
.LC55:
	.string	"frame config: output_read_info = %u, reset_ve_core = %u"
	.align	2
.LC56:
	.string	"sensorCfg.val 0x%x"
	.align	2
.LC57:
	.string	"bEnable = %d, bValied = %d"
	.align	2
.LC58:
	.string	"%s: %s <%s:%u>: \033[40;31mget online info failed, [csiCurFrameAddr == 0]\033[0m\n"
	.align	2
.LC59:
	.string	"%s: %s <%s:%u>: bit-nReadyDiffTime = %lld us, nUpdateDiffTime = %lld us\n"
	.align	2
.LC60:
	.string	"%s: %s <%s:%u>: rt-ud-online[%d]: bk0: %d, %d, %d, 0x%x; bk1: %d, %d, %d, 0x%x; nDiffCnt: %d, %d; diffTime: %lld us, %lld us\n"
	.align	2
.LC61:
	.string	"%s: %s <%s:%u>: had big diffTime: nRtUpdateCnt = %d, nUpdateDiffTimeBig = %lld us\n"
	.align	2
.LC62:
	.string	"group %u,90-0x%x,0x98-0x%x,9c-0x%x,%x-0x%x, cfgCnt = %d\n"
	.text
	.align	1
	.globl	vcuUpdateGroupFrameConf
	.type	vcuUpdateGroupFrameConf, @function
vcuUpdateGroupFrameConf:
	addi	sp,sp,-256
	sw	s0,248(sp)
	sw	s1,244(sp)
	sw	s5,228(sp)
	sw	s6,224(sp)
	sw	s10,208(sp)
	sw	s11,204(sp)
	sw	ra,252(sp)
	sw	s2,240(sp)
	sw	s3,236(sp)
	sw	s4,232(sp)
	sw	s7,220(sp)
	sw	s8,216(sp)
	sw	s9,212(sp)
	addi	s0,sp,256
	lw	a5,8(a0)
	lw	a4, 736(tp)
	sw	a4, -68(s0)
	li	a4, 0
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s6)
	lw	s2,8(a5)
	li	s1,2
	mv	s11,a0
	mv	s10,a1
	mv	s5,a2
	bleu	a4,s1,.L386
	lw	a4,20(a5)
.L315:
	lw	a5,32(a5)
.L316:
	beq	s11,zero,.L387
	lw	a4,8(s11)
	li	a5,2
	sw	zero,8(a4)
	lw	a4,0(s6)
	bleu	a4,a5,.L388
.L320:
	lw	a5,8(s11)
	li	a3,1
	lw	a4,12(a5)
	ori	a2,a4,8
	sw	a2,12(a5)
	lw	a2,24(s11)
	bne	a2,a3,.L321
	ori	a4,a4,9
	sw	a4,12(a5)
.L321:
	lw	a5,8(s11)
	li	a4,123
	sw	a4,32(a5)
.L319:
	lw	a5,0(s6)
	li	s4,2
	bleu	a5,s4,.L389
.L318:
	lw	s1,84(s10)
	lw	s2,8(s11)
	lw	s3,32(s10)
	slli	s1,s1,4
	addi	s1,s1,8
.L323:
	lla	a0,.LANCHOR1
	call	mutex_lock
	sw	s1,224(s2)
	sw	s3,228(s2)
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	s1,84(s10)
	lw	a4,0(s6)
	li	a5,2
	slli	s1,s1,4
	lw	s2,8(s11)
	addi	s1,s1,12
	bleu	a4,a5,.L390
.L325:
	lla	a0,.LANCHOR1
	call	mutex_lock
	sw	s1,224(s2)
	sw	zero,228(s2)
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	a5,0(s6)
	li	s3,2
	bleu	a5,s3,.L326
.L328:
	lw	a5,88(s10)
	sw	a5,4(s11)
	lbu	a5,56(s10)
	lbu	a4,80(s10)
	slli	a5,a5,8
	or	a5,a5,a4
	sw	a5,-188(s0)
.L327:
	lw	s1,84(s10)
	lw	s2,8(s11)
	slli	s1,s1,4
	addi	s1,s1,4
.L330:
	lla	a0,.LANCHOR1
	call	mutex_lock
	sw	s1,224(s2)
	sw	zero,228(s2)
	lla	a0,.LANCHOR1
	call	mutex_unlock
	lw	a5,84(s10)
	li	a4,7
	bgtu	a5,a4,.L332
	lla	a4,.L334
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L334:
	.word	.L367-.L334
	.word	.L340-.L334
	.word	.L339-.L334
	.word	.L338-.L334
	.word	.L337-.L334
	.word	.L336-.L334
	.word	.L335-.L334
	.word	.L333-.L334
	.text
.L367:
	li	a5,1
	sw	a5,-196(s0)
.L341:
	lw	a4,0(s6)
	li	a5,2
	bleu	a4,a5,.L391
.L342:
	addi	s3,s0,-128
	sw	zero,-128(s0)
	sw	zero,4(s3)
	sw	zero,8(s3)
	sw	zero,12(s3)
	sw	zero,16(s3)
	sw	zero,20(s3)
	sw	zero,24(s3)
	sw	zero,28(s3)
	sw	zero,32(s3)
	sw	zero,36(s3)
	sw	zero,40(s3)
	sw	zero,44(s3)
	sw	zero,48(s3)
	sw	zero,52(s3)
	sw	zero,56(s3)
	sw	zero,-180(s0)
	sw	zero,-184(s0)
	li	s4,0
	addi	s7,s0,-160
	sw	s11,-164(s0)
	sw	s10,-192(s0)
.L343:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a5,-164(s0)
	sw	zero,0(s7)
	sw	zero,4(s7)
	lw	a5,28(a5)
	sw	zero,8(s7)
	sw	zero,12(s7)
	sw	zero,16(s7)
	sw	zero,20(s7)
	sw	zero,24(s7)
	sw	zero,28(s7)
	sw	a5,-172(s0)
	addi	s4,s4,1
	mv	s1,a0
	mv	s2,a1
	beq	s5,zero,.L368
	lw	a5,96(s5)
	li	s8,0
	beq	a5,zero,.L344
	li	s10,0
	mv	a6,a0
	sw	a1,-176(s0)
	mv	s2,s3
	mv	s9,s5
.L354:
	lw	a5,0(s9)
	mv	s1,s9
	beq	a5,zero,.L348
	mv	a7,s2
	addi	s11,s0,-152
	mv	s2,a6
.L352:
	lw	a4,4(s1)
	lw	a5,8(s1)
	lw	a0,-164(s0)
	li	a2,1
	mv	a1,s7
	sw	a7,-168(s0)
	sw	a4,-160(s0)
	sw	a5,-156(s0)
	sw	zero,0(s11)
	sw	zero,4(s11)
	sw	zero,8(s11)
	sw	zero,12(s11)
	sw	zero,16(s11)
	sw	zero,20(s11)
	call	vcuGetCsiOnlineInfo
	lw	a4,-152(s0)
	lw	a7,-168(s0)
	lw	a5,-136(s0)
	sw	a4,48(a7)
	beq	a5,zero,.L392
	addi	a5,a4,1
	li	a3,255
	bleu	a5,a3,.L349
	addi	a5,a4,-255
.L349:
	lw	a3,20(s1)
	sw	a5,-152(s0)
	sub	a4,a5,a3
	blt	a4,zero,.L393
	bne	a4,zero,.L394
.L383:
	mv	a6,s2
	mv	s2,a7
.L348:
	addi	s10,s10,1
	li	a5,3
	beq	s10,a5,.L384
.L396:
	addi	s9,s9,32
	addi	s2,s2,4
	j	.L354
.L393:
	addi	a4,a4,256
	beq	a4,zero,.L383
.L394:
	lw	s8,16(s1)
	li	a2,-16711680
	lw	a1,12(s1)
	addi	a2,a2,-1
	and	s8,s8,a2
	lw	a2,24(s1)
	sw	a4,0(a7)
	andi	a4,a5,0xff
	slli	a1,a1,2
	slli	a4,a4,16
	sw	a3,36(a7)
	sw	a5,24(a7)
	sw	a5,20(s1)
	or	s8,s8,a4
	add	a5,a2,a1
	sw	s8,0(a5)
	lw	a2,28(s1)
	lw	a1,24(s1)
	lw	a0,-172(s0)
	li	a3,4
	sw	a7,-168(s0)
	call	__EncAdapterMemFlushCache
	lw	a7,-168(s0)
	sw	s8,12(a7)
	beq	s10,zero,.L395
	addi	s10,s10,1
	li	a5,3
	mv	a6,s2
	li	s8,1
	mv	s2,a7
	bne	s10,a5,.L396
.L384:
	lw	s2,-176(s0)
	mv	s1,a6
.L344:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sub	s9,a0,s1
	sub	t1,a1,s2
	sgtu	a0,s9,a0
	sub	t1,t1,a0
	ble	t1,zero,.L397
.L373:
	li	a5,5
	beq	s4,a5,.L355
	sw	s9,-180(s0)
	sw	t1,-184(s0)
	j	.L343
.L340:
	li	a5,2
	sw	a5,-196(s0)
	j	.L341
.L339:
	li	a5,4
	sw	a5,-196(s0)
	j	.L341
.L338:
	li	a5,8
	sw	a5,-196(s0)
	j	.L341
.L337:
	li	a5,16
	sw	a5,-196(s0)
	j	.L341
.L336:
	li	a5,32
	sw	a5,-196(s0)
	j	.L341
.L335:
	li	a5,64
	sw	a5,-196(s0)
	j	.L341
.L333:
	li	a5,128
	sw	a5,-196(s0)
	j	.L341
.L392:
	lw	a4,0(s6)
	li	a5,6
	mv	a6,s2
	mv	s2,a7
	bgtu	a4,a5,.L348
	sw	a6,-168(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,653
	lla	a3,.LANCHOR0+320
	lla	a2,.LC0
	lla	a0,.LC58
	call	_printk
	lw	a6,-168(s0)
	j	.L348
.L397:
	bne	t1,zero,.L355
	li	a5,2000
	bgtu	s9,a5,.L373
.L355:
	lw	s10,-192(s0)
	lw	a3,-188(s0)
	li	a5,-16711680
	lbu	a4,76(s10)
	addi	a5,a5,-1
	and	a5,a3,a5
	slli	a4,a4,16
	or	a5,a5,a4
	lw	s11,-164(s0)
	sw	a5,-188(s0)
	sw	t1,-164(s0)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a4,0(s6)
	lw	s3,84(s10)
	sw	a0,96(s10)
	sw	a1,100(s10)
	li	a5,2
	lw	s5,8(s11)
	lw	t1,-164(s0)
	slli	s3,s3,4
	bleu	a4,a5,.L398
.L357:
	lla	a0,.LANCHOR1
	sw	t1,-164(s0)
	call	mutex_lock
	lw	a5,-188(s0)
	sw	s3,224(s5)
	lla	a0,.LANCHOR1
	sw	a5,228(s5)
	call	mutex_unlock
	lw	a5,8(s11)
	lw	a4,-196(s0)
	sw	a4,144(a5)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sub	s1,a0,s1
	sub	s2,a1,s2
	sgtu	a0,s1,a0
	sub	s2,s2,a0
	lw	t1,-164(s0)
	bgt	s2,zero,.L374
	bne	s2,zero,.L358
	li	a5,2000
	bleu	s1,a5,.L358
.L374:
	lw	a4,0(s6)
	li	a5,5
	bleu	a4,a5,.L399
	bne	s8,zero,.L363
.L361:
	li	a5,1
	beq	s4,a5,.L363
	lw	a4,0(s6)
	li	a5,5
	bleu	a4,a5,.L400
.L363:
	lw	a5,0(s11)
	li	a4,2
	addi	a5,a5,1
	sw	a5,0(s11)
	lw	a5,0(s6)
	bleu	a5,a4,.L401
.L365:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L402
	lw	ra,252(sp)
	lw	s0,248(sp)
	lw	s1,244(sp)
	lw	s2,240(sp)
	lw	s3,236(sp)
	lw	s4,232(sp)
	lw	s5,228(sp)
	lw	s6,224(sp)
	lw	s7,220(sp)
	lw	s8,216(sp)
	lw	s9,212(sp)
	lw	s10,208(sp)
	lw	s11,204(sp)
	li	a0,0
	addi	sp,sp,256
	jr	ra
.L368:
	li	s8,0
	j	.L344
.L399:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	mv	a6,s1
	sw	t1,4(sp)
	sw	s9,0(sp)
	mv	a7,s2
	li	a4,880
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC59
	sw	t1,-164(s0)
	call	_printk
	lw	t1,-164(s0)
.L358:
	beq	s8,zero,.L361
	lw	a4,0(s6)
	li	a5,5
	bgtu	a4,a5,.L363
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	lw	a3,-124(s0)
	lw	a4,-128(s0)
	lw	a6,-112(s0)
	lw	a0,-76(s0)
	lw	a2,-88(s0)
	lw	a5,-100(s0)
	sw	a3,28(sp)
	sw	a4,24(sp)
	lw	a3,-116(s0)
	lw	a4,-80(s0)
	sw	a6,20(sp)
	sw	a0,16(sp)
	sw	a2,12(sp)
	sw	a5,8(sp)
	lw	a5,84(s10)
	lw	a7,-92(s0)
	lw	a6,-104(s0)
	sw	a3,4(sp)
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+264
	li	a4,884
	lla	a2,.LC0
	lla	a0,.LC60
	sw	s1,40(sp)
	sw	s2,44(sp)
	sw	s9,32(sp)
	sw	t1,36(sp)
	call	_printk
	j	.L361
.L395:
	lw	a5,20(s5)
	lw	a4,-192(s0)
	li	s10,1
	mv	s8,s10
	sw	a5,76(a4)
	lw	a5,32(s9)
	addi	a4,a7,4
	addi	s1,s9,32
	bne	a5,zero,.L371
	mv	a6,s2
	addi	s9,s9,64
	addi	s2,a7,8
	li	s10,2
	j	.L354
.L387:
	lw	a4,0(s6)
	li	a5,5
	bgtu	a4,a5,.L318
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,213
	lla	a3,.LANCHOR0+288
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	j	.L319
.L371:
	mv	a7,a4
	mv	s9,s1
	j	.L352
.L402:
	call	__stack_chk_fail
.L332:
	sw	zero,-196(s0)
	j	.L341
.L386:
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,8(s3)
	li	a4,718
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a1,s2
	lla	a0,.LC48
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,8(s11)
	lw	a4,0(s6)
	lw	s2,20(a5)
	bgtu	a4,s1,.L315
	lw	a1,8(s3)
	li	a4,721
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a1,s2
	lla	a0,.LC49
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a4,8(s11)
	lw	a5,0(s6)
	lw	s2,32(a4)
	bgtu	a5,s1,.L316
	lw	a1,8(s3)
	li	a4,729
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a1,s2
	lla	a0,.LC50
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L316
.L391:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,829
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a2,0(s5)
	lw	a1,96(s5)
	lla	a0,.LC57
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L342
.L398:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,67
	lla	a3,.LANCHOR0+304
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a2,-188(s0)
	mv	a1,s3
	lla	a0,.LC53
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	t1,-164(s0)
	j	.L357
.L401:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	lla	a2,.LC0
	li	a4,896
	lla	a3,.LANCHOR0+264
	lla	a0,.LC3
	call	_printk
	lw	s1,8(s11)
	lw	s2,84(s10)
	lla	a0,.LANCHOR1
	addi	a3,s1,144
	addi	a4,s1,152
	addi	a5,s1,156
	lw	s4,0(a3)
	lw	s5,0(a4)
	lw	s6,0(a5)
	call	mutex_lock
	addi	a5,s1,224
	slli	s3,s2,4
	sw	s3,0(a5)
	lla	a0,.LANCHOR1
	addi	s1,s1,228
	lw	s1,0(s1)
	call	mutex_unlock
	lw	a7,0(s11)
	mv	a6,s1
	mv	a5,s3
	mv	a4,s6
	mv	a3,s5
	mv	a2,s4
	mv	a1,s2
	lla	a0,.LC62
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L365
.L326:
	lla	s4,CDC_LOG_LEVEL_NAME
	lw	a1,8(s4)
	lw	s1,24(s10)
	li	a4,747
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a5,20(s1)
	lw	a6,28(s1)
	lw	a4,16(s1)
	lw	a3,8(s1)
	lw	a2,4(s1)
	lw	a1,0(s1)
	lla	a0,.LC54
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,0(s6)
	bgtu	a5,s3,.L328
	lw	a1,8(s4)
	li	a4,751
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a1,12(s1)
	lla	a0,.LC55
	srli	a2,a1,1
	andi	a2,a2,1
	andi	a1,a1,1
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a5,88(s10)
	lw	a4,0(s6)
	sw	a5,4(s11)
	lbu	a5,56(s10)
	lbu	a3,80(s10)
	slli	a5,a5,8
	or	a5,a5,a3
	sw	a5,-188(s0)
	bgtu	a4,s3,.L327
	lw	a1,8(s4)
	li	a4,790
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a1,-188(s0)
	lla	a0,.LC56
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s1,84(s10)
	lw	a5,0(s6)
	lw	s2,8(s11)
	slli	s1,s1,4
	addi	s1,s1,4
	bgtu	a5,s3,.L330
	lw	a1,8(s4)
	li	a4,67
	lla	a3,.LANCHOR0+304
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a1,s1
	li	a2,0
	lla	a0,.LC53
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L330
.L390:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,67
	lla	a3,.LANCHOR0+304
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a1,s1
	li	a2,0
	lla	a0,.LC53
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L325
.L389:
	lla	s7,CDC_LOG_LEVEL_NAME
	lw	a1,8(s7)
	li	a4,734
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a2,24(s10)
	lw	a1,32(s10)
	lla	a0,.LC52
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s1,84(s10)
	lw	a5,0(s6)
	lw	s2,8(s11)
	slli	s1,s1,4
	lw	s3,32(s10)
	addi	s1,s1,8
	bgtu	a5,s4,.L323
	lw	a1,8(s7)
	li	a4,67
	lla	a3,.LANCHOR0+304
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s3
	mv	a1,s1
	lla	a0,.LC53
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L323
.L388:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,221
	lla	a3,.LANCHOR0+288
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	li	a1,0
	lla	a0,.LC51
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L320
.L400:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	lw	a6,-180(s0)
	lw	a7,-184(s0)
	mv	a5,s4
	li	a4,891
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC61
	call	_printk
	j	.L363
	.size	vcuUpdateGroupFrameConf, .-vcuUpdateGroupFrameConf
	.globl	VcuSramMutex
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	VcuSramMutex, @object
	.size	VcuSramMutex, 20
VcuSramMutex:
	.word	0
	.word	0
	.zero	4
	.word	VcuSramMutex+12
	.word	VcuSramMutex+12
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 11
__FUNCTION__.17:
	.string	"vcuDestroy"
	.zero	1
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 11
__FUNCTION__.16:
	.string	"vcuTrigger"
	.zero	1
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 13
__FUNCTION__.14:
	.string	"vcuStopDebug"
	.zero	3
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 26
__FUNCTION__.9:
	.string	"vcuDebugGetFinishFrameNum"
	.zero	2
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 24
__FUNCTION__.8:
	.string	"vcuDebugCleanFrameReady"
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 11
__FUNCTION__.7:
	.string	"vcuRestore"
	.zero	1
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 17
__FUNCTION__.6:
	.string	"vcuReset_justVcu"
	.zero	3
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 9
__FUNCTION__.5:
	.string	"vcuReset"
	.zero	3
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 10
__FUNCTION__.20:
	.string	"vcuCreate"
	.zero	2
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 20
__FUNCTION__.4:
	.string	"vcuDebugSetAutoMode"
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 26
__FUNCTION__.3:
	.string	"vcu_get_err_finish_status"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 24
__FUNCTION__.2:
	.string	"vcuGetFinishGroupStatus"
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 22
__FUNCTION__.1:
	.string	"vcuPrintCsiOnlineInfo"
	.zero	2
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 20
__FUNCTION__.0:
	.string	"vcuGetCsiOnlineInfo"
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 24
__FUNCTION__.13:
	.string	"vcuUpdateGroupFrameConf"
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 14
__FUNCTION__.12:
	.string	"configBaseReg"
	.zero	2
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 16
__FUNCTION__.10:
	.string	"vcuWriteSramReg"
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 22
__FUNCTION__.11:
	.string	"vcuRtUpdateOnlineInfo"
	.section	.srodata,"a"
	.align	2
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 8
__FUNCTION__.15:
	.string	"vcuStop"
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 8
__FUNCTION__.18:
	.string	"vcuExit"
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 8
__FUNCTION__.19:
	.string	"vcuInit"
	.globl	__divdi3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
