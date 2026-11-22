	.option nopic
	.text
	.section ".export_symbol","a" ; __export_symbol_SetVeSuspend: ; .asciz "" ; .asciz "" ; .balign 4 ; .long SetVeSuspend ; .previous
	.section ".export_symbol","a" ; __export_symbol_SetVeResume: ; .asciz "" ; .asciz "" ; .balign 4 ; .long SetVeResume ; .previous
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: ch %d bs exceed, check vbv info. vbv_size %d free_size %d valid_size %d coded_frame %d maxFrameLen %d\n"
	.text
	.align	1
	.type	cbVcs_check_bs_exceed_vbv_info, @function
cbVcs_check_bs_exceed_vbv_info:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	addi	s0,sp,96
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	ra,92(sp)
	addi	s8,s0,-72
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	sw	zero,-72(s0)
	mv	s4,a0
	mv	s7,a1
	li	s1,0
	sw	zero,4(s8)
	sw	zero,8(s8)
	sw	zero,12(s8)
	sw	zero,16(s8)
	lla	s3,pOnlineCxt
	li	s6,4096
	lla	s9,CDC_GLOBAL_LOG_LEVEL
	li	s5,5
	li	s2,16
	j	.L5
.L3:
	addi	s1,s1,1
	beq	s1,s2,.L10
.L5:
	lw	a5,0(s3)
	slli	a4,s1,2
	add	a5,a5,a4
	lw	a4,0(a5)
	beq	a4,zero,.L3
	add	a4,a4,s6
	lw	a5,-1464(a4)
	bne	a5,s4,.L3
	lw	a5,-1460(a4)
	bne	a5,s7,.L3
	lw	a5,-1480(a4)
	lw	a0,-1476(a4)
	mv	a2,s8
	lw	a5,24(a5)
	li	a1,17
	jalr	a5
	lw	a5,0(s9)
	bgtu	a5,s5,.L3
	lw	a7,-64(s0)
	lw	a4,-60(s0)
	lw	a5,-68(s0)
	lw	a6,-72(s0)
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,20(a3)
	lla	a2,.LC0
	sw	a7,0(sp)
	sw	a4,8(sp)
	sub	a7,a6,a7
	sw	a5,4(sp)
	li	a4,667
	mv	a5,s1
	lla	a3,.LANCHOR0
	lla	a0,.LC1
	call	_printk
	j	.L3
.L10:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L11
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	li	a0,0
	addi	sp,sp,96
	jr	ra
.L11:
	call	__stack_chk_fail
	.size	cbVcs_check_bs_exceed_vbv_info, .-cbVcs_check_bs_exceed_vbv_info
	.align	1
	.type	cbSubEnc_notifyReadyToComputeParam, @function
cbSubEnc_notifyReadyToComputeParam:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lla	s1,pOnlineCxt
	lw	a0,0(s1)
	lw	a5, 736(tp)
	sw	a5, -20(s0)
	li	a5, 0
	addi	a0,a0,124
	call	mutex_lock
	lw	a0,0(s1)
	lw	a5,120(a0)
	beq	a5,zero,.L16
.L13:
	addi	a0,a0,124
	call	mutex_unlock
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L17
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	li	a0,0
	addi	sp,sp,48
	jr	ra
.L16:
	lw	a0,144(a0)
	li	a4,8
	addi	a1,s0,-40
	sw	zero,-36(s0)
	sw	zero,-32(s0)
	sw	zero,-28(s0)
	sw	zero,-24(s0)
	sw	a4,-40(s0)
	call	CdcMessageQueuePostMessage
	lw	a0,0(s1)
	li	a5,1
	sw	a5,120(a0)
	j	.L13
.L17:
	call	__stack_chk_fail
	.size	cbSubEnc_notifyReadyToComputeParam, .-cbSubEnc_notifyReadyToComputeParam
	.section	.rodata.str1.4
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: no inputbuffer break!\n"
	.text
	.align	1
	.type	flushInputBuffer, @function
flushInputBuffer:
	addi	sp,sp,-48
	sw	s1,36(sp)
	li	s1,4096
	sw	s0,40(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	add	s1,a0,s1
	lw	a5,-1396(s1)
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	addi	s4,s0,-44
	sw	zero,-44(s0)
	sw	zero,4(s4)
	mv	s3,a0
	bne	a5,zero,.L20
	sw	s2,32(sp)
	li	s2,4096
	addi	s2,s2,-1320
	add	s2,a0,s2
	j	.L23
.L24:
	mv	a0,a5
	mv	a1,s2
	call	VencFbmRequestValidBuffer
	bne	a0,zero,.L31
	lw	a0,-1472(s1)
	mv	a1,s2
	call	VencFbmReturnValidBuffer
	lw	a5,-676(s1)
	lw	a4,4(a5)
	bne	a4,zero,.L32
.L23:
	lw	a0,-1472(s1)
	call	VencFbmGetValidBufferNum
	lw	a5,-1472(s1)
	bne	a0,zero,.L24
.L30:
	lw	s2,32(sp)
.L20:
	li	a5,4096
	add	s3,s3,a5
	lw	a0,-1472(s3)
	call	VencFbmReset
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L33
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
.L31:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L30
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,589
	lla	a3,.LANCHOR0+32
	lla	a2,.LC0
	lla	a0,.LC2
	call	_printk
	lw	s2,32(sp)
	j	.L20
.L32:
	sw	s2,-40(s0)
	lw	a5,4(a5)
	lw	a1,-672(s1)
	li	a4,11
	sw	a4,-44(s0)
	mv	a2,s4
	mv	a0,s3
	jalr	a5
	j	.L23
.L33:
	sw	s2,32(sp)
	call	__stack_chk_fail
	.size	flushInputBuffer, .-flushInputBuffer
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"6fbe906c5dbd1d02c9952b8ee3883a700638801d"
	.align	2
.LC4:
	.string	"tina-v861-dev-v2.0"
	.align	2
.LC5:
	.string	"ipc-v861-tina-v1.0-release"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \n>>>>>>>>>>>>>>>>>>>>>>>>>>>>> Cedar Codec <<<<<<<<<<<<<<<<<<<<<<<<<<<<\ntag   : %s\nbranch: %s\ncommit: %s\ndate  : %s\nauthor: %s\npatch : %s\n----------------------------------------------------------------------\n\n"
	.align	2
.LC7:
	.string	""
	.align	2
.LC8:
	.string	"huangyeshu"
	.align	2
.LC9:
	.string	"2026-06-05 14:56:55 +0800"
	.section	.text.unlikely,"ax",@progbits
	.align	1
	.type	LogVersionInfo.part.0, @function
LogVersionInfo.part.0:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lla	a3,.LC7
	lla	a4,.LC8
	lla	a5,.LC9
	sw	a3,8(sp)
	sw	a4,4(sp)
	sw	a5,0(sp)
	lla	a7,.LC3
	lla	a6,.LC4
	lla	a5,.LC5
	li	a4,34
	lla	a3,.LANCHOR0+52
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
	.size	LogVersionInfo.part.0, .-LogVersionInfo.part.0
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: callback is null\n"
	.text
	.align	1
	.type	cbVcs_inc_input_ref, @function
cbVcs_inc_input_ref:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a5,a0,a5
	lw	a4,-676(a5)
	beq	a4,zero,.L37
	lw	a4,8(a4)
	beq	a4,zero,.L37
	mv	a2,a1
	lw	a1,-672(a5)
	jalr	a4
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
.L37:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L46
.L38:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
.L46:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,652
	lla	a3,.LANCHOR0+68
	lla	a2,.LC0
	lla	a0,.LC10
	call	_printk
	j	.L38
	.size	cbVcs_inc_input_ref, .-cbVcs_inc_input_ref
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: the venc_ctx->pCallbacks->InputBufferDone is null\n"
	.text
	.align	1
	.type	cbVcs_inputBufferDone, @function
cbVcs_inputBufferDone:
	addi	sp,sp,-32
	li	a5,4096
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	add	a5,a0,a5
	lw	a3,-676(a5)
	lw	a4, 736(tp)
	sw	a4, -20(s0)
	li	a4, 0
	sw	zero,-28(s0)
	sw	zero,-24(s0)
	beq	a3,zero,.L48
	mv	a4,a1
	lw	a1,4(a3)
	beq	a1,zero,.L48
	sw	a2,-24(s0)
	lw	a3,4(a3)
	lw	a1,-672(a5)
	addi	a6,s0,-28
	sw	a4,-28(s0)
	mv	a2,a6
	jalr	a3
	li	a0,0
.L47:
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L59
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L48:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L60
	li	a0,-1
	j	.L47
.L59:
	call	__stack_chk_fail
.L60:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,640
	lla	a3,.LANCHOR0+88
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	li	a0,-1
	j	.L47
	.size	cbVcs_inputBufferDone, .-cbVcs_inputBufferDone
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC13:
	.string	"********* cmd = %d, wait reply start"
	.align	2
.LC14:
	.string	"\n"
	.align	2
.LC15:
	.string	"********* cmd = %d, wait reply finish"
	.text
	.align	1
	.type	postMessgaeAndWait.constprop.0.isra.0, @function
postMessgaeAndWait.constprop.0.isra.0:
	li	a4,4096
	addi	sp,sp,-64
	mv	a5,a4
	sw	s0,56(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	sw	s2,48(sp)
	sw	ra,60(sp)
	sw	s3,44(sp)
	addi	a4,a4,-828
	slli	s1,a1,4
	add	a5,a0,a5
	add	s1,s1,a4
	lw	a4,-1400(a5)
	add	s1,a0,s1
	lw	a3, 736(tp)
	sw	a3, -36(s0)
	li	a3, 0
	sw	a1,-56(s0)
	sw	a0,-48(s0)
	sw	a2,-44(s0)
	sw	zero,-40(s0)
	sw	s1,-52(s0)
	mv	s2,a1
	bne	a4,zero,.L62
	lw	a0,-832(a5)
	addi	a1,s0,-56
	call	CdcMessageQueuePostMessage
.L63:
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L68
.L64:
	mv	a0,s1
	li	a1,-1
	li	a2,-1
	call	CdcSemTimedWait
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L69
.L61:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L70
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
.L62:
	lw	a5,pOnlineCxt
	addi	a1,s0,-56
	lw	a0,144(a5)
	call	CdcMessageQueuePostMessage
	j	.L63
.L70:
	call	__stack_chk_fail
.L69:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,314
	lla	a3,.LANCHOR0+112
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	mv	a1,s2
	lla	a0,.LC15
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L61
.L68:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,312
	lla	a3,.LANCHOR0+112
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	mv	a1,s2
	lla	a0,.LC13
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L64
	.size	postMessgaeAndWait.constprop.0.isra.0, .-postMessgaeAndWait.constprop.0.isra.0
	.section	.rodata.str1.4
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: SetVeSuspend\n"
	.text
	.align	1
	.globl	SetVeSuspend
	.type	SetVeSuspend, @function
SetVeSuspend:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lla	s2,pOnlineCxt
	lw	a5,0(s2)
	beq	a5,zero,.L77
	sw	s1,20(sp)
	sw	s3,12(sp)
	sw	zero,156(a5)
	li	s1,0
	li	s3,16
	j	.L75
.L82:
	lw	a5,0(s2)
.L75:
	slli	a4,s1,2
	add	a5,a5,a4
	lw	a0,0(a5)
	li	a2,0
	li	a1,2
	beq	a0,zero,.L73
	call	postMessgaeAndWait.constprop.0.isra.0
.L73:
	addi	s1,s1,1
	bne	s1,s3,.L82
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L83
.L76:
	lw	s1,20(sp)
	lw	s3,12(sp)
	li	a0,0
.L71:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L77:
	li	a0,-1
	j	.L71
.L83:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1338
	lla	a3,.LANCHOR0+132
	lla	a2,.LC0
	lla	a0,.LC16
	call	_printk
	j	.L76
	.size	SetVeSuspend, .-SetVeSuspend
	.section	.rodata.str1.4
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: SetVeResume\n"
	.text
	.align	1
	.globl	SetVeResume
	.type	SetVeResume, @function
SetVeResume:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lla	s2,pOnlineCxt
	lw	a5,0(s2)
	beq	a5,zero,.L90
	sw	s1,20(sp)
	sw	s3,12(sp)
	li	a4,1
	sw	a4,156(a5)
	li	s1,0
	li	s3,16
	j	.L88
.L95:
	lw	a5,0(s2)
.L88:
	slli	a4,s1,2
	add	a5,a5,a4
	lw	a0,0(a5)
	li	a2,0
	li	a1,1
	beq	a0,zero,.L86
	call	postMessgaeAndWait.constprop.0.isra.0
.L86:
	addi	s1,s1,1
	bne	s1,s3,.L95
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L96
.L89:
	lw	s1,20(sp)
	lw	s3,12(sp)
	li	a0,0
.L84:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L90:
	li	a0,-1
	j	.L84
.L96:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1355
	lla	a3,.LANCHOR0+148
	lla	a2,.LC0
	lla	a0,.LC17
	call	_printk
	j	.L89
	.size	SetVeResume, .-SetVeResume
	.section	.rodata.str1.4
	.align	2
.LC18:
	.string	"** need wait for inputframe"
	.align	2
.LC19:
	.string	"bHadInFrame %d bHadOutFrame %d"
	.align	2
.LC20:
	.string	"bIsReadyToEncode = %d, bHadInFrame = %d, bHadOutFrame = %d, i = %d"
	.text
	.align	1
	.type	cbVcs_checkIsReadyToDoEncode, @function
cbVcs_checkIsReadyToDoEncode:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	sw	s1,68(sp)
	sw	s11,28(sp)
	addi	s0,sp,80
	lla	s3,pOnlineCxt
	lw	a0,0(s3)
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	sw	zero,-72(s0)
	lw	a5,172(a0)
	sw	zero,72(a0)
	sw	zero,96(a0)
	addi	a5,a5,1
	sw	a5,172(a0)
	addi	a0,a0,76
	call	mutex_lock
	lw	a5,0(s3)
	li	s5,1056964608
	addi	s5,s5,21
	lw	a4,176(a5)
	addi	a0,a5,100
	li	s7,0
	addi	a4,a4,1
	sw	a4,176(a5)
	call	mutex_lock
	li	s4,0
	li	s2,0
	lla	s6,CDC_GLOBAL_LOG_LEVEL
	li	s10,4096
	li	s9,2
	li	s8,16
	j	.L106
.L98:
	addi	s2,s2,1
	beq	s2,s8,.L122
.L106:
	lw	a5,0(s3)
	slli	a4,s2,2
	add	a5,a5,a4
	lw	a5,0(a5)
	beq	a5,zero,.L98
	add	s1,a5,s10
	lw	a5,-836(s1)
	li	s7,0
	li	s4,0
	bne	a5,s9,.L98
	lw	a5,-1480(s1)
	lw	a0,-1476(s1)
	addi	a2,s0,-72
	lw	a5,24(a5)
	mv	a1,s5
	jalr	a5
	lw	s11,-72(s0)
	lw	s4,-1396(s1)
	seqz	s7,s11
	beq	s4,zero,.L99
	lw	a5,0(s6)
	bleu	a5,s9,.L100
.L110:
	beq	s11,zero,.L105
	addi	s2,s2,1
	li	s7,0
	li	s4,1
	bne	s2,s8,.L106
.L122:
	lw	a5,0(s6)
	li	s1,2
	bleu	a5,s1,.L123
.L108:
	lw	a0,0(s3)
	li	a5,1
	li	s1,0
	sw	a5,72(a0)
	sw	a5,96(a0)
.L111:
	addi	a0,a0,100
	call	mutex_unlock
	lw	a0,0(s3)
	addi	a0,a0,76
	call	mutex_unlock
	lw	a4,0(s3)
	lw	a5,180(a4)
	addi	a5,a5,1
	sw	a5,180(a4)
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L124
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
	lw	s10,32(sp)
	lw	s11,28(sp)
	mv	a0,s1
	lw	s1,68(sp)
	addi	sp,sp,80
	jr	ra
.L99:
	lw	a0,-1472(s1)
	call	VencFbmGetValidBufferNum
	lw	a5,0(s6)
	ble	a0,zero,.L102
	bgtu	a5,s9,.L110
.L100:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,718
	lla	a3,.LANCHOR0+160
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	mv	a4,s2
	mv	a3,s7
	li	a2,1
	li	a1,0
	lla	a0,.LC20
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L110
.L105:
	lw	a0,0(s3)
	li	s1,1
	j	.L111
.L102:
	bgtu	a5,s9,.L98
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,718
	lla	a3,.LANCHOR0+160
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	mv	a4,s2
	mv	a3,s7
	li	a2,0
	li	a1,0
	lla	a0,.LC20
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L98
.L124:
	call	__stack_chk_fail
.L123:
	lla	s2,CDC_LOG_LEVEL_NAME
	lw	a1,8(s2)
	li	a4,732
	lla	a3,.LANCHOR0+160
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lla	a0,.LC18
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	lw	a5,0(s6)
	bgtu	a5,s1,.L108
	lw	a1,8(s2)
	li	a4,733
	lla	a3,.LANCHOR0+160
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	mv	a2,s7
	mv	a1,s4
	lla	a0,.LC19
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L108
	.size	cbVcs_checkIsReadyToDoEncode, .-cbVcs_checkIsReadyToDoEncode
	.align	1
	.globl	CdcGetConfigParamterInt
	.type	CdcGetConfigParamterInt, @function
CdcGetConfigParamterInt:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcGetConfigParamterInt, .-CdcGetConfigParamterInt
	.align	1
	.globl	VEncoderRegister
	.type	VEncoderRegister, @function
VEncoderRegister:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VEncoderRegister, .-VEncoderRegister
	.align	1
	.globl	CdcGetConfigParamterString
	.type	CdcGetConfigParamterString, @function
CdcGetConfigParamterString:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcGetConfigParamterString, .-CdcGetConfigParamterString
	.align	1
	.globl	CdcGetSpecifyFilePathLogLevel
	.type	CdcGetSpecifyFilePathLogLevel, @function
CdcGetSpecifyFilePathLogLevel:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcGetSpecifyFilePathLogLevel, .-CdcGetSpecifyFilePathLogLevel
	.section	.rodata.str1.4
	.align	2
.LC21:
	.string	"%s: %s <%s:%u>: now cedarc log level:%d\n"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC VencContext fail!\033[0m\n"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: \033[40;31minit mutex failed\033[0m\n"
	.align	2
.LC24:
	.string	"%s: %s <%s:%u>: \033[40;31mget ve ops failed , type = %d\033[0m\n"
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: \033[40;31minit ve ops failed\033[0m\n"
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: \033[40;31mVencoderDeviceCreate failed\n\033[0m\n"
	.align	2
.LC27:
	.string	"%s: %s <%s:%u>: \033[40;31mMemAdapterGetOpsS failed\n\033[0m\n"
	.align	2
.LC28:
	.string	"%s: %s <%s:%u>: \033[40;31mcan not set up memory runtime environment.\033[0m\n"
	.align	2
.LC29:
	.string	"%s: %s <%s:%u>: open VEncDevice error\n\n"
	.align	2
.LC30:
	.string	"venc_thread"
	.text
	.align	1
	.globl	VencCreate
	.type	VencCreate, @function
VencCreate:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s3,76(sp)
	sw	s5,68(sp)
	sw	ra,92(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s4,72(sp)
	addi	s0,sp,96
	lla	s5,gVencoderRegCnt
	lw	a4,0(s5)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	li	a5,-1
	mv	s3,a0
	bne	a4,a5,.L134
	sw	zero,gVencoderRegCnt,a5
.L134:
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L171
.L135:
	li	a0,3
	call	cdc_log_set_level
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L172
.L136:
	li	a1,4096
	li	a0,8192
	addi	a1,a1,-576
	addi	a0,a0,904
	call	kmalloc_large
	li	s2,4096
	mv	s1,a0
	beq	a0,zero,.L173
	li	a2,8192
	addi	a2,a2,904
	li	a1,0
	call	memset
	li	a0,4096
	add	s2,s1,s2
	addi	a0,a0,-728
	sw	s3,-936(s2)
	add	a0,s1,a0
	call	kernel_mutex_init
	bne	a0,zero,.L174
	li	a0,4096
	addi	a0,a0,-704
	add	a0,s1,a0
	call	kernel_mutex_init
	bne	a0,zero,.L175
	li	a0,4096
	addi	a0,a0,-1504
	add	a0,s1,a0
	call	kernel_mutex_init
	bne	a0,zero,.L176
	call	GetVeOpsS
	sw	a0,-920(s2)
	mv	a5,a0
	beq	a0,zero,.L177
	sw	zero,-84(s0)
	li	a4,1
	sw	zero,-72(s0)
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	sw	zero,-52(s0)
	sw	s3,-76(s0)
	sw	a4,-80(s0)
	sw	a4,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	lw	a5,0(a5)
	addi	a0,s0,-84
	jalr	a5
	sw	a0,-916(s2)
	mv	a5,a0
	beq	a0,zero,.L178
	sw	s6,64(sp)
	lw	a5,-920(s2)
	li	a2,0
	li	a1,0
	lw	a5,36(a5)
	jalr	a5
	lw	a5,-920(s2)
	lw	a0,-916(s2)
	lw	a5,32(a5)
	jalr	a5
	slli	a0,a0,8
	srli	a0,a0,8
	sw	a0,-932(s2)
	beq	s3,zero,.L179
.L150:
	lw	a0,kmalloc_caches+4
	li	a1,4096
	addi	a1,a1,-832
	li	a2,80
	call	kmalloc_trace
	li	s2,4096
	mv	s6,a0
	beq	a0,zero,.L180
	slli	s3,s3,2
	lla	a5,.LANCHOR1
	add	a5,a5,s3
	lw	a1,0(a5)
	li	a2,80
	add	s2,s1,s2
	call	memcpy
	sw	s6,-1480(s2)
	call	MemAdapterGetOpsS
	sw	a0,-924(s2)
	beq	a0,zero,.L181
	call	EncAdapterInitializeMem
	bne	a0,zero,.L182
	lw	a2,-920(s2)
	lw	a3,-916(s2)
	lw	a4,-924(s2)
	lw	a5,-1480(s2)
	sw	a2,-1432(s2)
	sw	a3,-1428(s2)
	sw	a4,-1436(s2)
	lw	a5,4(a5)
	lw	a1,-932(s2)
	li	a0,4096
	addi	a0,a0,-1468
	add	a0,s1,a0
	jalr	a5
	sw	a0,-1476(s2)
	beq	a0,zero,.L183
	lla	a1,.LC30
	li	a0,16
	call	CdcMessageQueueCreate
	li	a5,4096
	mv	a4,a5
	addi	a4,a4,-724
	addi	a5,a5,-820
	sw	a0,-832(s2)
	add	a5,s1,a5
	add	a4,s1,a4
.L162:
	sw	zero,-8(a5)
	sw	zero,-4(a5)
	sw	a5,0(a5)
	sw	a5,4(a5)
	addi	a5,a5,16
	bne	a5,a4,.L162
	lw	a4,0(s5)
	li	a5,4096
	add	a5,s1,a5
	addi	a4,a4,1
	sw	a4,0(s5)
	sw	zero,-836(a5)
	lw	s6,64(sp)
	j	.L133
.L175:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L184
.L140:
	mv	a0,s1
	call	kfree
.L138:
	li	s1,0
.L133:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L185
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	mv	a0,s1
	lw	s1,84(sp)
	addi	sp,sp,96
	jr	ra
.L174:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L140
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,787
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	j	.L140
.L179:
	li	a5,4096
	addi	a5,a5,1799
	sgtu	a0,a0,a5
	slli	s3,a0,1
	j	.L150
.L176:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L140
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,799
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	j	.L140
.L177:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L140
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,808
	li	a5,0
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC24
	call	_printk
	j	.L140
.L182:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L186
.L170:
	mv	a0,s1
	call	kfree
	lw	s6,64(sp)
	j	.L138
.L180:
	lw	a4,0(s4)
	add	s2,s1,s2
	sw	zero,-1480(s2)
	li	a5,6
	bgtu	a4,a5,.L170
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,844
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC26
	call	_printk
	j	.L170
.L181:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L170
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,852
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC27
	call	_printk
	j	.L170
.L183:
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L187
.L160:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-1480(a5)
	beq	a0,zero,.L161
	call	kfree
.L161:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1480(a5)
	j	.L170
.L178:
	lw	a3,0(s4)
	li	a4,6
	bleu	a3,a4,.L188
.L149:
	li	a4,4096
	add	a4,s1,a4
	lw	a4,-920(a4)
	mv	a0,a5
	lw	a5,4(a4)
	jalr	a5
	mv	a0,s1
	call	kfree
	j	.L138
.L185:
	sw	s6,64(sp)
	call	__stack_chk_fail
.L173:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L138
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,776
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC22
	call	_printk
	j	.L138
.L184:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,793
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	j	.L140
.L187:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,872
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC29
	call	_printk
	j	.L160
.L188:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,825
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC25
	call	_printk
	lw	a5,-916(s2)
	j	.L149
.L171:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+192
	li	a4,764
	lla	a2,.LC0
	lla	a0,.LC21
	call	_printk
	j	.L135
.L172:
	call	LogVersionInfo.part.0
	j	.L136
.L186:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,859
	lla	a3,.LANCHOR0+192
	lla	a2,.LC0
	lla	a0,.LC28
	call	_printk
	j	.L170
	.size	VencCreate, .-VencCreate
	.section	.rodata.str1.4
	.align	2
.LC31:
	.string	"%s: %s <%s:%u>: \033[40;31mpEncoder is NULL.\033[0m\n"
	.align	2
.LC32:
	.string	"%s: %s <%s:%u>: nRealValidChannelNum = %d\n"
	.align	2
.LC33:
	.string	"%s: %s <%s:%u>: VeUninitEncoderPerformance\n"
	.text
	.align	1
	.globl	VencDestroy
	.type	VencDestroy, @function
VencDestroy:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	beq	a0,zero,.L245
	sw	s2,16(sp)
	li	s2,4096
	sw	s1,20(sp)
	add	s2,a0,s2
	lw	a5,-836(s2)
	mv	s1,a0
	beq	a5,zero,.L192
	lw	a5,-1400(s2)
	bne	a5,zero,.L193
	li	a2,0
	li	a1,5
	call	postMessgaeAndWait.constprop.0.isra.0
	lw	a0,-840(s2)
	call	kthread_stop
.L194:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-1480(s2)
	lw	a0,-1476(s2)
	lw	a5,12(a5)
	jalr	a5
	lw	a4,-932(s2)
	li	a5,4096
	addi	a5,a5,1593
	beq	a4,a5,.L246
.L204:
	mv	a0,s1
	li	s2,4096
	call	flushInputBuffer
	add	s2,s1,s2
	lw	a0,-1472(s2)
	beq	a0,zero,.L208
	call	VencFbmDestroy
	sw	zero,-1472(s2)
.L208:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-836(a5)
.L192:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-832(a5)
	beq	a0,zero,.L209
	call	CdcMessageQueueDestroy
.L209:
	lw	a0,8(s1)
	beq	a0,zero,.L210
	call	vfree
	sw	zero,8(s1)
.L210:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-1480(s2)
	beq	a5,zero,.L211
	lw	a0,-1476(s2)
	lw	a5,16(a5)
	jalr	a5
	lw	a0,-1480(s2)
	beq	a0,zero,.L212
	call	kfree
.L212:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1480(a5)
	sw	zero,-1476(a5)
.L211:
	li	s2,4096
	add	s2,s1,s2
	lw	a0,-924(s2)
	call	EncAdpaterRelease
	lw	a5,-920(s2)
	beq	a5,zero,.L213
	lw	a5,4(a5)
	lw	a0,-916(s2)
	jalr	a5
.L213:
	lla	a4,gVencoderRegCnt
	lw	a5,0(a4)
	mv	a0,s1
	addi	a5,a5,-1
	sw	a5,0(a4)
	call	kfree
	lw	s1,20(sp)
	lw	s2,16(sp)
.L189:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L193:
	lla	a0,.LANCHOR1+20
	sw	s3,12(sp)
	call	mutex_lock
	lla	s3,pOnlineCxt
	lw	a5,0(s3)
	beq	a5,zero,.L196
	li	a2,0
	li	a1,5
	mv	a0,s1
	call	postMessgaeAndWait.constprop.0.isra.0
	lw	a4,0(s3)
	li	s2,0
	addi	a5,a4,64
.L198:
	lw	a3,0(a4)
	addi	a4,a4,4
	snez	a3,a3
	add	s2,s2,a3
	bne	a4,a5,.L198
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L247
	beq	s2,zero,.L248
.L196:
	lla	a0,.LANCHOR1+20
	call	mutex_unlock
	lw	s3,12(sp)
	j	.L194
.L245:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L189
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,903
	lla	a3,.LANCHOR0+204
	lla	a2,.LC0
	lla	a0,.LC31
	call	_printk
	j	.L189
.L246:
	lw	a4,-1432(s2)
	lw	a3,-1456(s2)
	li	a5,4096
	addi	a5,a5,-257
	lw	a4,84(a4)
	lw	a0,-1428(s2)
	bgtu	a3,a5,.L205
	lw	a3,-1452(s2)
	li	a5,4096
	addi	a5,a5,-1937
	bleu	a3,a5,.L206
.L205:
	li	a1,1
	jalr	a4
	j	.L204
.L248:
	lw	a5,0(s3)
	lw	a0,64(a5)
	call	kthread_stop
	lw	a5,0(s3)
	lw	a0,144(a5)
	beq	a0,zero,.L201
	call	CdcMessageQueueDestroy
	lw	a5,0(s3)
.L201:
	beq	a5,zero,.L202
	mv	a0,a5
	call	kfree
.L202:
	sw	zero,pOnlineCxt,a5
	j	.L196
.L206:
	li	a1,0
	jalr	a4
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bgtu	a4,a5,.L204
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,961
	lla	a3,.LANCHOR0+204
	lla	a2,.LC0
	lla	a0,.LC33
	call	_printk
	j	.L204
.L247:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,931
	mv	a5,s2
	lla	a3,.LANCHOR0+204
	lla	a2,.LC0
	lla	a0,.LC32
	call	_printk
	bne	s2,zero,.L196
	j	.L248
	.size	VencDestroy, .-VencDestroy
	.section	.rodata.str1.4
	.align	2
.LC34:
	.string	"%s: %s <%s:%u>: \033[40;31mInitVideoEncoder, param is NULL\033[0m\n"
	.align	2
.LC35:
	.string	"%s: %s <%s:%u>: the state[%d] is not idle when call init\n"
	.align	2
.LC36:
	.string	"%s: %s <%s:%u>: \033[40;31mV861 no support NoCache!! Please Check bIsVbvNoCache\033[0m\n"
	.align	2
.LC37:
	.string	"%s: %s <%s:%u>: bOnlineMode = %d, bOnlineChannel = %d, sensor_id = %d, bk_id = %d\n"
	.align	2
.LC38:
	.string	"%s: %s <%s:%u>: *lbc2.5 = %d, 2.0 = %d, 1.5 = %d, format = %d\n"
	.align	2
.LC39:
	.string	"%s: %s <%s:%u>: \033[40;31mvenc_ctx->pFBM == NULL\033[0m\n"
	.align	2
.LC40:
	.string	"here"
	.align	2
.LC41:
	.string	"%s: %s <%s:%u>: VeInitEncoderPerformance\n"
	.align	2
.LC42:
	.string	"pVEncDevice->init start"
	.align	2
.LC43:
	.string	"pVEncDevice->init finish"
	.align	2
.LC44:
	.string	"b_is_ag_link_project = %d"
	.align	2
.LC45:
	.string	"%s: %s <%s:%u>: \033[40;31mvenc_init_fail\033[0m\n"
	.align	2
.LC46:
	.string	"%s: %s <%s:%u>: \033[40;31mthe venc_ctx->pVEncDevice->SetCallback is null, please implement it\033[0m\n"
	.align	2
.LC47:
	.string	"%s: %s <%s:%u>: \033[40;31mthe venc_ctx->pVcS is null\033[0m\n"
	.align	2
.LC48:
	.string	"%s: %s <%s:%u>: pConfig->bOnlineMode = %d\n"
	.align	2
.LC49:
	.string	"%s: %s <%s:%u>: \033[40;31mCALLOC failed, size = %d\033[0m\n"
	.align	2
.LC50:
	.string	"vencOn_thread"
	.align	2
.LC51:
	.string	"%s: %s <%s:%u>: pOnlineCxt[%d] nValidChannelNum(%d) nOnlineChannelIndex(%d)\n"
	.align	2
.LC52:
	.string	"%s: %s <%s:%u>: \033[40;31mcannot find empty pVencCxt: %d\033[0m\n"
	.align	2
.LC53:
	.string	"%s: %s <%s:%u>: pOnlineCxt->eOnlineBufNum = %d\n"
	.align	2
.LC54:
	.string	"ven_param"
	.align	2
.LC55:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support OfflineThreadProcess\033[0m\n"
	.text
	.align	1
	.globl	VencInit
	.type	VencInit, @function
VencInit:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s4,40(sp)
	sw	ra,60(sp)
	sw	s5,36(sp)
	addi	s0,sp,64
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	beq	a0,zero,.L250
	sw	s2,48(sp)
	mv	s2,a1
	beq	a1,zero,.L335
	li	a5,4096
	sw	s1,52(sp)
	sw	s6,32(sp)
	add	a5,a0,a5
	lw	s6,-928(a5)
	mv	s1,a0
	bne	s6,zero,.L341
	lw	a5,-836(a5)
	bne	a5,zero,.L342
	sw	s3,44(sp)
	lbu	a3,48(a1)
	li	a5,1
	beq	a3,a5,.L343
.L257:
	li	s3,3
	bleu	a4,s3,.L344
.L261:
	li	s3,4096
	add	s3,s1,s3
	lw	a1,-924(s3)
	li	a0,32
	sw	a1,32(s2)
	lw	a5,-920(s3)
	sw	a5,36(s2)
	lw	a3,-916(s3)
	sw	a3,40(s2)
	lw	a2,-920(s3)
	call	VencFbmCreate
	sw	a0,-1472(s3)
	lw	a5,0(s4)
	beq	a0,zero,.L345
	sw	s7,28(sp)
	li	a4,2
	bleu	a5,a4,.L346
	lw	a4,-932(s3)
	li	a5,4096
	addi	a5,a5,1593
	beq	a4,a5,.L312
.L269:
	li	s5,4096
	addi	s5,s5,-1468
	add	s5,s1,s5
	li	a2,136
	mv	a1,s2
	mv	a0,s5
	call	memcpy
	li	s3,4096
	add	a5,s1,s3
	lw	a2,-920(a5)
	lw	a3,-916(a5)
	lw	a4,-1480(a5)
	li	a1,1
	sw	a1,-1408(a5)
	sw	a2,-1432(a5)
	sw	a3,-1428(a5)
	lw	a4,64(a4)
	lw	a1,-1472(a5)
	lw	a0,-1476(a5)
	jalr	a4
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L347
.L271:
	li	s3,4096
	add	s3,s1,s3
	lw	a5,-1480(s3)
	lw	a0,-1476(s3)
	mv	a1,s5
	lw	a5,8(a5)
	li	s7,2
	jalr	a5
	lw	a5,0(s4)
	mv	s5,a0
	bleu	a5,s7,.L348
.L273:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1340(a5)
	beq	a4,zero,.L275
	lw	a4,-1432(a5)
	lw	a0,-1428(a5)
	li	a1,2
	lw	a5,144(a4)
	jalr	a5
.L275:
	bne	s5,zero,.L276
	li	a5,4096
	add	a5,s1,a5
	li	a4,1
	sw	a4,-928(a5)
.L277:
	li	s3,4096
	add	s3,s1,s3
	lw	a5,-1480(s3)
	lla	a4,cbSubEnc_notifyReadyToComputeParam
	sw	a4,-668(s3)
	lw	a4,56(a5)
	beq	a4,zero,.L278
	lw	a0,-1476(s3)
	li	a1,4096
	addi	a1,a1,-668
	add	a1,s1,a1
	mv	a2,s1
	jalr	a4
	lw	a5,-1480(s3)
.L279:
	li	s3,4096
	add	s3,s1,s3
	lw	a5,60(a5)
	lw	a0,-1476(s3)
	jalr	a5
	sw	a0,-648(s3)
	beq	a0,zero,.L349
.L280:
	li	s3,4096
	mv	a1,s3
	lla	a4,cbVcs_check_bs_exceed_vbv_info
	lla	a5,cbVcs_inc_input_ref
	add	s3,s1,s3
	lla	a3,cbVcs_checkIsReadyToDoEncode
	lla	a2,cbVcs_inputBufferDone
	addi	a1,a1,-664
	sw	a4,-656(s3)
	sw	a5,-652(s3)
	sw	a3,-660(s3)
	sw	a2,-664(s3)
	add	a1,s1,a1
	mv	a2,s1
	call	vcsSetCallbackEnc
	lw	a1,-1472(s3)
	lw	a0,-648(s3)
	call	vcsSetFbm
	li	a0,4096
	addi	a0,a0,-644
	li	a2,984
	li	a1,0
	add	a0,s1,a0
	call	memset
	li	a0,4096
	addi	a0,a0,340
	li	a2,1552
	li	a1,0
	add	a0,s1,a0
	call	memset
	li	a0,4096
	addi	a0,a0,1892
	li	a2,4096
	add	a0,s1,a0
	addi	a2,a2,-992
	li	a1,0
	call	memset
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L350
.L281:
	lw	a4,68(s2)
	li	a5,1
	beq	a4,a5,.L351
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L352
.L310:
	mv	a0,s1
	li	a2,0
	li	a1,0
	call	postMessgaeAndWait.constprop.0.isra.0
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
.L249:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s4,40(sp)
	mv	a0,s5
	lw	s5,36(sp)
	addi	sp,sp,64
	jr	ra
.L343:
	li	a5,6
	bleu	a4,a5,.L258
	sb	zero,48(a1)
	j	.L261
.L341:
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s6,32(sp)
.L250:
	li	a5,6
	bleu	a4,a5,.L353
	li	s5,8
.L366:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s4,40(sp)
	mv	a0,s5
	lw	s5,36(sp)
	addi	sp,sp,64
	jr	ra
.L276:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L277
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1100
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC45
	call	_printk
	j	.L277
.L346:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1060
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lla	a0,.LC40
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	lw	a4,-932(s3)
	li	a5,4096
	addi	a5,a5,1593
	bne	a4,a5,.L265
.L312:
	lw	a4,36(s2)
	lw	a3,12(s2)
	li	a5,4096
	addi	a5,a5,-257
	lw	a4,80(a4)
	lw	a0,40(s2)
	bgtu	a3,a5,.L266
	lw	a3,16(s2)
	li	a5,4096
	addi	a5,a5,-1937
	bleu	a3,a5,.L267
.L266:
	li	a1,1
	jalr	a4
.L265:
	lw	a4,0(s4)
	li	a5,2
	bgtu	a4,a5,.L269
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1077
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lla	a0,.LC40
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L269
.L349:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L280
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1113
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC47
	call	_printk
	lw	a0,-648(s3)
	j	.L280
.L278:
	lw	a3,0(s4)
	li	a4,6
	bgtu	a3,a4,.L279
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1109
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC46
	call	_printk
	lw	a5,-1480(s3)
	j	.L279
.L351:
	lla	a0,.LANCHOR1+20
	call	mutex_lock
	lla	s3,pOnlineCxt
	lw	a2,0(s3)
	li	s7,0
	beq	a2,zero,.L354
.L283:
	mv	a5,a2
	li	a3,16
.L300:
	lw	a4,0(a5)
	addi	a5,a5,4
	beq	a4,zero,.L355
	addi	s6,s6,1
	bne	s6,a3,.L300
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L356
	lw	s3,44(sp)
	lw	s7,28(sp)
.L256:
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s6,32(sp)
	li	s5,-1
	j	.L249
.L335:
	lw	s2,48(sp)
	j	.L250
.L345:
	li	a4,6
	bleu	a5,a4,.L357
.L263:
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s6,32(sp)
	li	s5,6
	j	.L249
.L267:
	li	a1,0
	jalr	a4
	lw	a4,0(s4)
	li	a5,3
	bgtu	a4,a5,.L269
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1072
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC41
	call	_printk
	j	.L265
.L355:
	li	a4,4096
	sw	s6,4(s1)
	add	a4,s1,a4
	slli	a5,s6,2
	sw	s6,-1412(a4)
	add	a5,a2,a5
	sw	s1,0(a5)
	lw	a6,68(a2)
	li	a5,1
	add	a6,a6,a5
	sw	a6,68(a2)
	lw	a4,-1396(a4)
	bne	a4,a5,.L296
	sw	s6,148(a2)
.L296:
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L358
	lw	a5,72(s2)
	beq	a5,zero,.L307
.L302:
	lw	a5,76(s2)
	li	a4,1
	bne	a5,a4,.L306
	lw	a4,0(s3)
	sw	a5,152(a4)
	lw	a5,76(s2)
.L306:
	li	a4,2
	bne	a5,a4,.L305
	lw	a4,0(s3)
	sw	a5,152(a4)
.L305:
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L303
.L307:
	bne	s7,zero,.L304
.L308:
	lla	a0,.LANCHOR1+20
	call	mutex_unlock
	j	.L310
.L354:
	lw	a0,kmalloc_caches+8
	li	a1,4096
	addi	a1,a1,-576
	li	a2,188
	call	kmalloc_trace
	sw	a0,0(s3)
	mv	s7,a0
	beq	a0,zero,.L359
.L284:
	li	a5,-1
	sw	a5,148(s7)
	sw	zero,152(s7)
	lla	a1,.LC50
	li	a0,32
	call	CdcMessageQueueCreate
	lw	a5,0(s3)
	sw	a0,144(s7)
	addi	a0,a5,76
	call	kernel_mutex_init
	bne	a0,zero,.L360
	lw	a0,0(s3)
	addi	a0,a0,100
	call	kernel_mutex_init
	bne	a0,zero,.L361
	lw	a0,0(s3)
	addi	a0,a0,124
	call	kernel_mutex_init
	bne	a0,zero,.L292
	lw	a2,0(s3)
	bne	a2,zero,.L362
	lw	a5,72(s2)
	bne	a5,zero,.L315
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L363
.L304:
	lla	a3,.LC54
	li	a2,-1
	mv	a1,s1
	lla	a0,OnlineThreadProcess_new
	call	kthread_create_on_node
	li	a5,-4096
	mv	s2,a0
	bgtu	a0,a5,.L309
	call	wake_up_process
.L309:
	lw	a5,0(s3)
	sw	s2,64(a5)
	j	.L308
.L362:
	li	s7,1
	j	.L283
.L342:
	li	a3,5
	bgtu	a4,a3,.L256
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+216
	li	a4,1031
	lla	a2,.LC0
	lla	a0,.LC35
	call	_printk
	j	.L256
.L315:
	li	s7,1
	j	.L302
.L361:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L364
.L286:
	lw	a0,0(s3)
	beq	a0,zero,.L288
	call	kfree
	sw	zero,pOnlineCxt,a5
.L288:
	lla	a0,.LANCHOR1+20
	call	mutex_unlock
	lw	s3,44(sp)
	lw	s7,28(sp)
	j	.L256
.L360:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L286
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1146
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	j	.L286
.L292:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L286
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1161
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	j	.L286
.L359:
	lw	a4,0(s4)
	li	a5,6
	bgtu	a4,a5,.L284
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1137
	li	a5,188
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC49
	call	_printk
	lw	s7,0(s3)
	j	.L284
.L356:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1190
	mv	a5,s6
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC52
	call	_printk
	lw	s3,44(sp)
	lw	s7,28(sp)
	j	.L256
.L363:
	li	s7,1
.L303:
	lw	a5,0(s3)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a5,152(a5)
	li	a4,1202
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC53
	call	_printk
	j	.L307
.L348:
	sw	s8,24(sp)
	lla	s8,CDC_LOG_LEVEL_NAME
	lw	a1,8(s8)
	li	a4,1089
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lla	a0,.LC43
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	lw	a5,0(s4)
	bleu	a5,s7,.L365
	lw	s8,24(sp)
	j	.L273
.L353:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1026
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC34
	call	_printk
	li	s5,8
	j	.L366
.L365:
	lw	a1,8(s8)
	li	a4,1090
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	a1,-1340(s3)
	lla	a0,.LC44
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	lw	s8,24(sp)
	j	.L273
.L350:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,68(s2)
	li	a4,1127
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC48
	call	_printk
	j	.L281
.L352:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1224
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC55
	call	_printk
	j	.L310
.L258:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1036
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC36
	call	_printk
	lw	a4,0(s4)
	sb	zero,48(s2)
	j	.L257
.L344:
	lw	a4,88(s2)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a5,68(s2)
	lw	a1,12(s5)
	lw	a7,84(s2)
	lw	a6,72(s2)
	lla	a3,.LANCHOR0+216
	sw	a4,0(sp)
	lla	a2,.LC0
	li	a4,1040
	lla	a0,.LC37
	call	_printk
	lw	a5,0(s4)
	bgtu	a5,s3,.L261
	lw	a4,24(s2)
	lw	a1,12(s5)
	lbu	a7,45(s2)
	lbu	a6,46(s2)
	lbu	a5,47(s2)
	lla	a3,.LANCHOR0+216
	sw	a4,0(sp)
	lla	a2,.LC0
	li	a4,1043
	lla	a0,.LC38
	call	_printk
	j	.L261
.L358:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a7,148(a2)
	lw	a1,12(a5)
	li	a4,1183
	mv	a5,s6
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC51
	call	_printk
	lw	a5,72(s2)
	bne	a5,zero,.L302
	j	.L305
.L357:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1057
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC39
	call	_printk
	j	.L263
.L364:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1153
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	j	.L286
.L347:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1087
	lla	a3,.LANCHOR0+216
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lla	a0,.LC42
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L271
	.size	VencInit, .-VencInit
	.section	.rodata.str1.4
	.align	2
.LC56:
	.string	"%s: %s <%s:%u>: \033[40;31mVencoderStart, param is NULL\033[0m\n"
	.align	2
.LC57:
	.string	"%s: %s <%s:%u>: Be careful! VeChn[%d] same state\n"
	.align	2
.LC58:
	.string	"%s: %s <%s:%u>: the state[%d] is not inited or pause when call start\n"
	.text
	.align	1
	.globl	VencStart
	.type	VencStart, @function
VencStart:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L376
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-836(a5)
	li	a3,2
	beq	a5,a3,.L377
	andi	a1,a5,-3
	li	a4,1
	beq	a1,a4,.L373
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L378
	li	a0,-1
	j	.L367
.L373:
	li	a2,0
	call	postMessgaeAndWait.constprop.0.isra.0
.L372:
	li	a0,0
.L367:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L377:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a3,a5,.L372
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a5,4(a0)
	lw	a1,20(a3)
	li	a4,1243
	lla	a3,.LANCHOR0+228
	lla	a2,.LC0
	lla	a0,.LC57
	call	_printk
	j	.L372
.L376:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L379
	li	a0,8
.L380:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L378:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+228
	li	a4,1248
	lla	a2,.LC0
	lla	a0,.LC58
	call	_printk
	li	a0,-1
	j	.L367
.L379:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1238
	lla	a3,.LANCHOR0+228
	lla	a2,.LC0
	lla	a0,.LC56
	call	_printk
	li	a0,8
	j	.L380
	.size	VencStart, .-VencStart
	.section	.rodata.str1.4
	.align	2
.LC59:
	.string	"%s: %s <%s:%u>: \033[40;31mVencoderPause, param is NULL\033[0m\n"
	.align	2
.LC60:
	.string	"%s: %s <%s:%u>: the state[%d] is not excuting when call pause\n"
	.text
	.align	1
	.globl	VencPause
	.type	VencPause, @function
VencPause:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L390
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-836(a5)
	li	a3,3
	beq	a5,a3,.L391
	li	a4,2
	bne	a5,a4,.L392
	mv	a1,a5
	li	a2,0
	call	postMessgaeAndWait.constprop.0.isra.0
.L386:
	li	a0,0
.L381:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L391:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a3,a5,.L386
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a5,4(a0)
	lw	a1,20(a3)
	li	a4,1268
	lla	a3,.LANCHOR0+240
	lla	a2,.LC0
	lla	a0,.LC57
	call	_printk
	j	.L386
.L390:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L393
	li	a0,8
.L395:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L392:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L394
	li	a0,-1
	j	.L381
.L394:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+240
	li	a4,1273
	lla	a2,.LC0
	lla	a0,.LC60
	call	_printk
	li	a0,-1
	j	.L381
.L393:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1263
	lla	a3,.LANCHOR0+240
	lla	a2,.LC0
	lla	a0,.LC59
	call	_printk
	li	a0,8
	j	.L395
	.size	VencPause, .-VencPause
	.section	.rodata.str1.4
	.align	2
.LC61:
	.string	"%s: %s <%s:%u>: \033[40;31mVencReset, param is NULL\033[0m\n"
	.align	2
.LC62:
	.string	"%s: %s <%s:%u>: the state[%d] is not excuting or pause when call reset\n"
	.text
	.align	1
	.globl	VencReset
	.type	VencReset, @function
VencReset:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L403
	li	a4,4096
	add	a5,a0,a4
	lw	a5,-836(a5)
	li	a4,1
	addi	a3,a5,-2
	bgtu	a3,a4,.L404
	li	a2,0
	li	a1,3
	call	postMessgaeAndWait.constprop.0.isra.0
	li	a0,0
.L396:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L403:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L405
	li	a0,8
.L407:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L404:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,5
	bleu	a3,a4,.L406
	li	a0,-1
	j	.L396
.L406:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	lla	a3,.LANCHOR0+252
	li	a4,1294
	lla	a2,.LC0
	lla	a0,.LC62
	call	_printk
	li	a0,-1
	j	.L396
.L405:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1288
	lla	a3,.LANCHOR0+252
	lla	a2,.LC0
	lla	a0,.LC61
	call	_printk
	li	a0,8
	j	.L407
	.size	VencReset, .-VencReset
	.section	.rodata.str1.4
	.align	2
.LC63:
	.string	"%s: %s <%s:%u>: flush invalid when state is idle\n"
	.text
	.align	1
	.globl	VencFlush
	.type	VencFlush, @function
VencFlush:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L415
	li	a4,4096
	add	a5,a0,a4
	lw	a5,-836(a5)
	beq	a5,zero,.L416
	mv	a2,a1
	li	a1,4
	call	postMessgaeAndWait.constprop.0.isra.0
	li	a0,0
.L408:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L415:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L417
	li	a0,8
.L419:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L416:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L418
	li	a0,-1
	j	.L408
.L418:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1315
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC63
	call	_printk
	li	a0,-1
	j	.L408
.L417:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1309
	lla	a3,.LANCHOR0+264
	lla	a2,.LC0
	lla	a0,.LC61
	call	_printk
	li	a0,8
	j	.L419
	.size	VencFlush, .-VencFlush
	.section	.rodata.str1.4
	.align	2
.LC64:
	.string	"%s: %s <%s:%u>: \033[40;31mType(%d) pEncoder is NULL!\033[0m\n"
	.text
	.align	1
	.globl	VencGetParameter
	.type	VencGetParameter, @function
VencGetParameter:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a5,a1
	beq	a0,zero,.L426
	li	a4,1056964608
	addi	a4,a4,32
	beq	a1,a4,.L427
	li	a5,4096
	add	a0,a0,a5
	lw	a5,-1480(a0)
	lw	a0,-1476(a0)
	lw	a5,24(a5)
	jalr	a5
.L420:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L427:
	li	a5,4096
	add	a0,a0,a5
	lw	a0,-648(a0)
	mv	a1,a2
	call	vcsDebug_GetRegInfoData
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L426:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L428
	li	a0,-1
	j	.L420
.L428:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR0+276
	li	a4,1411
	lla	a2,.LC0
	lla	a0,.LC64
	call	_printk
	li	a0,-1
	j	.L420
	.size	VencGetParameter, .-VencGetParameter
	.section	.rodata.str1.4
	.align	2
.LC65:
	.string	"%s: %s <%s:%u>: venc_ctx invailed\n"
	.align	2
.LC66:
	.string	"indexType = %d, gdcIndex = %d"
	.align	2
.LC67:
	.string	"%s: %s <%s:%u>: no need setup the VENC_IndexParamEncAndDecCase\n"
	.align	2
.LC68:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC failed, size = %d\033[0m\n"
	.align	2
.LC69:
	.string	"%s: %s <%s:%u>: The encoder has been initialized, Please use this interface before initialization.\n"
	.text
	.align	1
	.globl	VencSetParameter
	.type	VencSetParameter, @function
VencSetParameter:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	beq	a0,zero,.L471
	sw	s1,20(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	li	a5,256
	mv	s4,a0
	mv	s1,a1
	mv	s5,a2
	beq	a1,a5,.L472
	li	a5,768
	beq	a1,a5,.L473
	li	a5,781
	beq	a1,a5,.L474
	li	a5,1056964608
	addi	a5,a5,33
	beq	a1,a5,.L475
	li	a5,1056964608
	addi	a5,a5,31
	beq	a1,a5,.L476
	li	a5,1028
	beq	a1,a5,.L477
	li	a5,1056964608
	addi	a5,a5,34
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	beq	a1,a5,.L478
	li	a5,2
	bleu	a3,a5,.L437
.L435:
	li	a5,4096
	add	a5,s4,a5
	lw	a3,-1480(a5)
	li	a4,1056964608
	addi	a4,a4,13
	lw	a3,28(a3)
	lw	a0,-1476(a5)
	bne	s1,a4,.L434
	mv	a2,s5
	mv	a1,s1
	jalr	a3
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L473:
	lw	a3,68(a2)
.L468:
	li	a5,4096
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	add	a5,s4,a5
	sw	a3,-684(a5)
.L470:
	li	a5,2
	bleu	a4,a5,.L437
.L434:
	li	a5,4096
	add	a0,s4,a5
	lw	a5,-1480(a0)
	lw	a0,-1476(a0)
	mv	a2,s5
	lw	a5,28(a5)
	mv	a1,s1
	jalr	a5
	lw	s1,20(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
.L429:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L472:
	lw	a3,100(a2)
	j	.L468
.L477:
	sw	s6,0(sp)
	li	s6,4096
	addi	s6,s6,-1504
	add	s6,a0,s6
	mv	a0,s6
	call	mutex_lock
	lbu	a5,0(s5)
	beq	a5,zero,.L466
	slli	a3,a5,2
	add	a3,a3,a5
	slli	a3,a3,3
	addi	a4,s5,32
	add	a3,a4,a3
	li	s1,0
.L446:
	lw	a5,0(a4)
	addi	a4,a4,40
	add	s1,s1,a5
	bne	a4,a3,.L446
	lw	a5,12(s4)
	bleu	s1,a5,.L466
	lw	a0,8(s4)
	beq	a0,zero,.L447
	call	vfree
	sw	zero,8(s4)
.L447:
	mv	a0,s1
	call	vmalloc
	sw	a0,8(s4)
	beq	a0,zero,.L479
	mv	a2,s1
	li	a1,0
	sw	s2,16(sp)
	sw	s3,12(sp)
	call	memset
	sw	s1,12(s4)
.L445:
	li	a2,4096
	addi	a2,a2,-1520
	mv	a1,s5
	addi	a0,s4,16
	call	memcpy
	lbu	a4,0(s5)
	lw	a5,8(s4)
	addi	s2,s4,44
	addi	s1,s5,32
	li	s3,0
	beq	a4,zero,.L452
.L451:
	lw	a2,0(s1)
	lw	a1,-4(s1)
	mv	a0,a5
	addi	s3,s3,1
	call	memcpy
	sw	a0,0(s2)
	lw	a4,0(s1)
	addi	s2,s2,40
	addi	s1,s1,40
	sw	a4,-36(s2)
	lbu	a3,0(s5)
	add	a5,a0,a4
	blt	s3,a3,.L451
.L452:
	li	a5,4096
	add	a5,s4,a5
	li	a4,1
	mv	a0,s6
	sw	a4,-1484(a5)
	call	mutex_unlock
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s6,0(sp)
.L442:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	li	a0,0
	addi	sp,sp,32
	jr	ra
.L478:
	li	a5,4096
	add	a5,a0,a5
	lw	a4,-928(a5)
	li	a5,1
	beq	a4,a5,.L480
	li	a5,2
	bgtu	a3,a5,.L434
.L437:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1475
	lla	a3,.LANCHOR0+296
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	li	a2,1056964608
	mv	a1,s1
	addi	a2,a2,13
	lla	a0,.LC66
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L435
.L474:
	lw	a5,0(a2)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	beq	a5,zero,.L470
	lw	a5,4(a2)
	beq	a5,zero,.L440
	li	a5,4096
	add	a5,a0,a5
	li	a3,1
	sw	a3,-680(a5)
	li	a5,2
	bgtu	a4,a5,.L434
	j	.L437
.L475:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L442
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1453
	lla	a3,.LANCHOR0+296
	lla	a2,.LC0
	lla	a0,.LC67
	call	_printk
	j	.L442
.L480:
	li	a5,5
	bgtu	a3,a5,.L442
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1470
	lla	a3,.LANCHOR0+296
	lla	a2,.LC0
	lla	a0,.LC69
	call	_printk
	j	.L442
.L466:
	sw	s2,16(sp)
	sw	s3,12(sp)
	j	.L445
.L476:
	li	a5,4096
	add	a5,a0,a5
	lw	a0,-648(a5)
	mv	a1,a2
	call	vcsDebug_SetupDumpRegInfo
	lw	s1,20(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	j	.L429
.L440:
	li	a5,2
	bleu	a4,a5,.L437
	j	.L434
.L471:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,4
	bleu	a4,a5,.L481
	li	a0,-1
	j	.L429
.L479:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L482
.L449:
	mv	a0,s6
	call	mutex_unlock
	lw	s1,20(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s6,0(sp)
	li	a0,-1
	j	.L429
.L481:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,16(a5)
	li	a4,1431
	lla	a3,.LANCHOR0+296
	lla	a2,.LC0
	lla	a0,.LC65
	call	_printk
	li	a0,-1
	j	.L429
.L482:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1381
	mv	a5,s1
	lla	a3,.LANCHOR0+316
	lla	a2,.LC0
	lla	a0,.LC68
	call	_printk
	j	.L449
	.size	VencSetParameter, .-VencSetParameter
	.section	.rodata.str1.4
	.align	2
.LC70:
	.string	"pAddrPhyY = %p, pAddrPhyC = %p"
	.align	2
.LC72:
	.string	"%s: %s <%s:%u>:  hardware_speed = %0.2f fps, real_speed = %0.2f fps, maxTime = %0.2f ms, minTime = %0.2f ms\n"
	.text
	.align	1
	.type	encodeOneFrame_new, @function
encodeOneFrame_new:
	addi	sp,sp,-240
	sw	ra,236(sp)
	sw	s0,232(sp)
	sw	s1,228(sp)
	addi	s0,sp,240
	sw	s2,224(sp)
	sw	s3,220(sp)
	sw	s4,216(sp)
	li	s2,4096
	mv	s1,a0
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	li	a2,140
	li	a1,0
	addi	a0,s0,-192
	addi	s2,s2,-1504
	sw	zero,-200(s0)
	sw	zero,-196(s0)
	add	s2,s1,s2
	call	memset
	mv	a0,s2
	li	s3,4096
	call	mutex_lock
	add	s3,s1,s3
	lw	a5,-1484(s3)
	beq	a5,zero,.L484
	lw	a5,-1480(s3)
	lw	a0,-1476(s3)
	addi	a2,s1,16
	lw	a5,28(a5)
	li	a1,1028
	jalr	a5
	sw	zero,-1484(s3)
.L484:
	mv	a0,s2
	li	s2,4096
	call	mutex_unlock
	add	s2,s1,s2
	lw	a4,-912(s2)
	li	a5,1
	beq	a4,a5,.L556
.L486:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-676(s2)
	lw	a5,0(a5)
	beq	a5,zero,.L488
	lw	a5,-1480(s2)
	lw	a0,-1476(s2)
	li	a1,1056964608
	lw	a5,24(a5)
	sh	zero,-208(s0)
	addi	a1,a1,28
	addi	a2,s0,-208
	jalr	a5
	lbu	a5,-208(s0)
	beq	a5,zero,.L490
	lw	a5,-676(s2)
	li	s3,4096
	addi	s3,s3,-644
	lw	a6,0(a5)
	lw	a1,-672(s2)
	add	s3,s1,s3
	mv	a5,s3
	li	a4,0
	li	a3,0
	li	a2,3
	mv	a0,s1
	jalr	a6
	bne	a0,zero,.L490
	lw	a5,-636(s2)
	sw	a5,-204(s0)
	bne	a5,zero,.L557
.L493:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-936(a5)
	li	a4,3
	beq	a5,a4,.L496
	bne	a5,zero,.L490
.L496:
	li	a1,1056964608
	mv	a2,s3
	addi	a1,a1,24
	mv	a0,s1
	li	s2,4096
	call	VencSetParameter
	addi	s2,s2,-644
	add	s2,s1,s2
	li	a1,1056964608
	addi	a2,s2,4
	addi	a1,a1,22
	mv	a0,s1
	call	VencSetParameter
	li	a1,1056964608
	addi	a2,s2,980
	mv	a0,s1
	addi	a1,a1,46
	call	VencSetParameter
.L490:
	li	a5,4096
	add	a5,s1,a5
	lw	a3,-684(a5)
	li	a4,3
	beq	a3,a4,.L558
.L499:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-676(a5)
	lw	a1,-672(a5)
	li	a3,0
	lw	a6,0(a4)
	li	a5,0
	li	a4,0
	li	a2,4
	mv	a0,s1
	jalr	a6
.L488:
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L559
.L501:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-1480(s2)
	lw	a0,-1476(s2)
	lw	a5,68(a5)
	jalr	a5
	mv	s3,a0
	bne	a0,zero,.L560
	lw	a5,-1480(s2)
	lw	a0,-1476(s2)
	li	a1,4096
	lw	a5,20(a5)
	addi	a1,a1,-1320
	add	a1,s1,a1
	jalr	a5
	lw	a5,-676(s2)
	mv	s3,a0
	lw	a6,0(a5)
	beq	a6,zero,.L505
	lw	a4,-680(s2)
	li	a5,1
	bne	a4,a5,.L505
	lw	a1,-672(s2)
	li	a5,0
	li	a4,0
	li	a3,0
	li	a2,2
	mv	a0,s1
	jalr	a6
.L505:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-1480(s2)
	lw	a0,-1476(s2)
	lw	a5,72(a5)
	jalr	a5
	lw	a5,-676(s2)
	lw	a5,0(a5)
	bne	a5,zero,.L503
.L506:
	li	s2,4096
	add	s2,s1,s2
	lw	a4,-912(s2)
	li	a5,1
	beq	a4,a5,.L561
.L483:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L562
	lw	ra,236(sp)
	lw	s0,232(sp)
	lw	s1,228(sp)
	lw	s2,224(sp)
	lw	s4,216(sp)
	mv	a0,s3
	lw	s3,220(sp)
	addi	sp,sp,240
	jr	ra
.L560:
	lw	a5,-676(s2)
	lw	a5,0(a5)
	beq	a5,zero,.L483
.L503:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-936(a5)
	li	a4,3
	beq	a5,a4,.L507
	beq	a5,zero,.L507
	li	a4,1
	bne	a5,a4,.L506
.L508:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-1480(s2)
	sh	zero,-204(s0)
	lw	a0,-1476(s2)
	lw	a5,24(a5)
	li	a1,1056964608
	addi	a1,a1,28
	addi	a2,s0,-204
	jalr	a5
	lbu	a5,-203(s0)
	beq	a5,zero,.L506
	sw	s5,212(sp)
	lw	a5,-1480(s2)
	li	s5,4096
	addi	s5,s5,340
	lw	a5,24(a5)
	lw	a0,-1476(s2)
	add	s5,s1,s5
	li	a1,1056964608
	mv	a2,s5
	addi	a1,a1,26
	jalr	a5
	bne	a0,zero,.L552
.L555:
	lw	a4,-676(s2)
	lw	a1,-672(s2)
	mv	a5,s5
	lw	a6,0(a4)
	li	a3,0
	li	a4,0
	li	a2,5
	mv	a0,s1
	li	s2,4096
	jalr	a6
	add	s2,s1,s2
	lw	a4,-912(s2)
	li	a5,1
	lw	s5,212(sp)
	bne	a4,a5,.L483
.L561:
	bne	s3,zero,.L483
	sw	s5,212(sp)
	lw	a5,-864(s2)
	lw	a3,-860(s2)
	addi	a4,a5,1
	sltu	a5,a4,a5
	add	a5,a5,a3
	sw	a4,-864(s2)
	sw	a5,-860(s2)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sw	a0,-896(s2)
	sw	a1,-892(s2)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a4,-896(s2)
	lw	a2,-904(s2)
	lw	a7,-900(s2)
	lw	a5,-892(s2)
	lw	a6,-872(s2)
	lw	a3,-868(s2)
	sub	a2,a4,a2
	sgtu	a4,a2,a4
	sub	a5,a5,a7
	add	a6,a2,a6
	sub	a5,a5,a4
	add	a4,a5,a3
	lw	a7,-852(s2)
	sltu	a3,a6,a2
	add	a3,a3,a4
	sw	a0,-880(s2)
	sw	a1,-876(s2)
	sw	a6,-872(s2)
	sw	a3,-868(s2)
	lw	a4,-856(s2)
	bgt	a5,a7,.L516
	beq	a5,a7,.L563
.L527:
	or	a4,a4,a7
	beq	a4,zero,.L516
.L518:
	li	a4,4096
	add	a4,s1,a4
	lw	a7,-844(a4)
	lw	a4,-848(a4)
	bgt	a7,a5,.L519
	beq	a7,a5,.L564
.L528:
	or	a4,a4,a7
	beq	a4,zero,.L519
.L521:
	li	a5,4096
	add	a5,s1,a5
	lw	s5,-888(a5)
	lw	a5,-884(a5)
	sub	s5,a0,s5
	sgtu	a0,s5,a0
	sub	s2,a1,a5
	sub	s2,s2,a0
	bgt	s2,zero,.L522
	beq	s2,zero,.L565
.L554:
	lw	s5,212(sp)
	j	.L483
.L507:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-1364(s2)
	li	a4,1
	bne	a5,a4,.L508
	lw	a4,-1352(s2)
	bgtu	a4,a5,.L508
	lw	a5,-1480(s2)
	lw	a0,-1476(s2)
	li	a1,1056964608
	lw	a5,24(a5)
	addi	a1,a1,28
	sh	zero,-204(s0)
	addi	a2,s0,-204
	jalr	a5
	lbu	a5,-203(s0)
	beq	a5,zero,.L506
	sw	s5,212(sp)
	lw	a5,-1480(s2)
	li	s5,4096
	addi	s5,s5,1892
	lw	a5,24(a5)
	lw	a0,-1476(s2)
	add	s5,s1,s5
	li	a1,1056964608
	mv	a2,s5
	addi	a1,a1,27
	jalr	a5
	beq	a0,zero,.L555
.L552:
	lw	s5,212(sp)
	j	.L506
.L556:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	a5,-888(s2)
	lw	a4,-884(s2)
	sw	a0,-904(s2)
	sw	a1,-900(s2)
	or	a5,a5,a4
	bne	a5,zero,.L486
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	sw	a0,-888(s2)
	sw	a1,-884(s2)
	j	.L486
.L558:
	lw	a4,-676(a5)
	lw	a1,-672(a5)
	li	a3,0
	lw	a6,0(a4)
	addi	a5,s0,-192
	li	a4,0
	li	a2,1
	mv	a0,s1
	jalr	a6
	lbu	a4,-192(s0)
	li	a5,1
	bne	a4,a5,.L499
	addi	a2,s0,-192
	li	a1,779
	mv	a0,s1
	call	VencSetParameter
	j	.L499
.L563:
	bleu	a2,a4,.L527
.L516:
	li	a4,4096
	add	a4,s1,a4
	sw	a2,-856(a4)
	sw	a5,-852(a4)
	j	.L518
.L564:
	bleu	a4,a2,.L528
.L519:
	li	a4,4096
	add	a4,s1,a4
	sw	a2,-848(a4)
	sw	a5,-844(a4)
	j	.L521
.L565:
	li	a5,999424
	addi	a5,a5,576
	bleu	s5,a5,.L554
.L522:
	lw	a4,0(s4)
	li	a5,3
	bleu	a4,a5,.L566
.L524:
	li	a5,4096
	add	s1,s1,a5
	li	a6,0
	li	a5,0
	sw	a5,-904(s1)
	sw	a6,-900(s1)
	sw	a5,-896(s1)
	sw	a6,-892(s1)
	sw	a5,-888(s1)
	sw	a6,-884(s1)
	sw	a5,-880(s1)
	sw	a6,-876(s1)
	sw	a5,-872(s1)
	sw	a6,-868(s1)
	sw	a5,-864(s1)
	sw	a6,-860(s1)
	sw	a5,-856(s1)
	sw	a6,-852(s1)
	sw	a5,-848(s1)
	sw	a6,-844(s1)
	lw	s5,212(sp)
	j	.L483
.L557:
	li	a1,1056964608
	addi	a1,a1,16
	addi	a2,s0,-204
	mv	a0,s1
	li	s4,4096
	call	VencSetParameter
	addi	s4,s4,-636
	add	s4,s1,s4
	li	a1,1056964608
	addi	a2,s4,4
	mv	a0,s1
	addi	a1,a1,18
	call	VencSetParameter
	lbu	a5,-627(s2)
	bne	a5,zero,.L567
.L494:
	li	a5,4096
	add	a5,s1,a5
	lbu	a5,-626(a5)
	beq	a5,zero,.L493
	li	a2,4096
	addi	a2,a2,180
	li	a1,1056964608
	add	a2,s1,a2
	addi	a1,a1,20
	mv	a0,s1
	call	VencSetParameter
	j	.L493
.L567:
	li	a1,1056964608
	addi	a2,s4,46
	addi	a1,a1,19
	mv	a0,s1
	call	VencSetParameter
	j	.L494
.L562:
	sw	s5,212(sp)
	sw	s6,208(sp)
	sw	s7,204(sp)
	sw	s8,200(sp)
	sw	s9,196(sp)
	sw	s10,192(sp)
	call	__stack_chk_fail
.L559:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,483
	lla	a3,.LANCHOR0+336
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	li	a5,4096
	add	a5,s1,a5
	lw	a2,-1296(a5)
	lw	a1,-1300(a5)
	lla	a0,.LC70
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L501
.L566:
	li	s4,4096
	sw	s8,200(sp)
	sw	s9,196(sp)
	sw	s10,192(sp)
	sw	s6,208(sp)
	sw	s7,204(sp)
	add	s4,s1,s4
	lw	s6,-864(s4)
	lw	s7,-860(s4)
	mv	a0,a6
	mv	a2,s6
	mv	a1,a3
	mv	a3,s7
	call	__divdi3
	call	__floatdisf
	mv	a1,a0
	lw	a0,.LC71
	call	__divsf3
	call	__extendsfdf2
	mv	s9,a0
	mv	s8,a1
	lw	a0,-848(s4)
	lw	a1,-844(s4)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	s10,12(a5)
	call	__floatdisf
	lw	a1,.LC73
	call	__divsf3
	call	__extendsfdf2
	sw	a0,16(sp)
	sw	a1,20(sp)
	lw	a1,-852(s4)
	lw	a0,-856(s4)
	call	__floatdisf
	lw	a1,.LC73
	call	__divsf3
	call	__extendsfdf2
	mv	a4,a0
	mv	a5,a1
	mv	a2,s6
	mv	a3,s7
	mv	a0,s5
	mv	a1,s2
	sw	a4,8(sp)
	sw	a5,12(sp)
	call	__divdi3
	call	__floatdisf
	mv	a1,a0
	lw	a0,.LC71
	call	__divsf3
	call	__extendsfdf2
	mv	a6,s9
	mv	a7,s8
	sw	a0,0(sp)
	sw	a1,4(sp)
	li	a4,381
	mv	a1,s10
	lla	a3,.LANCHOR0+356
	lla	a2,.LC0
	lla	a0,.LC72
	call	_printk
	lw	s6,208(sp)
	lw	s7,204(sp)
	lw	s8,200(sp)
	lw	s9,196(sp)
	lw	s10,192(sp)
	j	.L524
	.size	encodeOneFrame_new, .-encodeOneFrame_new
	.section	.rodata.str1.4
	.align	2
.LC74:
	.string	"%s: %s <%s:%u>: online thread start(%u-%p)\n"
	.align	2
.LC75:
	.string	"%s: %s <%s:%u>: \033[40;31mflush output buffer failed as caller not return all output buffer to vencoder, nOutputUnReturnNum = %d\033[0m\n"
	.align	2
.LC76:
	.string	"pReplySem = %p, pCurVencCxt = %p, cmd = %d, cnt = %d"
	.align	2
.LC77:
	.string	"nRealValidChannelNum = %d"
	.align	2
.LC78:
	.string	"%s: %s <%s:%u>: exit the loop process, nRealValidChannelNum = %d\n"
	.align	2
.LC79:
	.string	"pCurVencCxt = %p, i  = %d"
	.align	2
.LC80:
	.string	"offline[%d] encoder, ret = %d, time = %lld ms, cnt = %d"
	.align	2
.LC81:
	.string	"*cnt info: cnt1 = %d, cnt2 = %d, cnt3 = %d; cntTmp = %d, %d, %d"
	.align	2
.LC82:
	.string	"mInputFrameLock = %p, pInputFrameLock = %p"
	.align	2
.LC83:
	.string	"pOnlineCxt->bReadyToEncodeFlag = %d"
	.align	2
.LC84:
	.string	"**** wait msg time = %lld us, %lld ms"
	.align	2
.LC85:
	.string	"%s: %s <%s:%u>: exit the thread\n"
	.text
	.align	1
	.globl	OnlineThreadProcess_new
	.type	OnlineThreadProcess_new, @function
OnlineThreadProcess_new:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s2,96(sp)
	sw	s4,88(sp)
	addi	s0,sp,112
	sw	ra,108(sp)
	sw	s1,100(sp)
	sw	s3,92(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s9,68(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s2)
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	addi	s4,s0,-88
	sw	zero,-88(s0)
	li	a5,3
	sw	zero,4(s4)
	sw	zero,8(s4)
	sw	zero,12(s4)
	sw	zero,16(s4)
	bleu	a4,a5,.L661
.L569:
	lla	s9,pOnlineCxt
	lw	a5,0(s9)
	li	s5,1056964608
	addi	s5,s5,36
	li	s3,0
	li	s10,2
	li	s8,4096
	li	s1,16
.L570:
	lw	a0,144(a5)
	li	a2,0
	li	a3,0
	mv	a1,s4
	call	CdcMessageQueueTryGetMessage
	addi	s3,s3,1
	mv	s6,a0
	bne	a0,zero,.L572
	lw	a5,-88(s0)
	li	a4,8
	lw	s7,-80(s0)
	bgtu	a5,a4,.L573
	lla	a4,.L575
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L575:
	.word	.L583-.L575
	.word	.L582-.L575
	.word	.L581-.L575
	.word	.L580-.L575
	.word	.L579-.L575
	.word	.L578-.L575
	.word	.L577-.L575
	.word	.L576-.L575
	.word	.L574-.L575
	.text
.L580:
	li	s6,4096
	add	s6,s7,s6
	lw	a0,-1472(s6)
	call	VencFbmReset
	bne	a0,zero,.L573
.L658:
	lw	a5,-1480(s6)
	lw	a0,-1476(s6)
	lw	a5,44(a5)
	jalr	a5
.L573:
	lw	a5,0(s2)
	lw	s6,-84(s0)
	bleu	a5,s10,.L662
.L599:
	bne	s6,zero,.L663
.L572:
	lw	a3,0(s9)
	li	s6,0
	li	s7,0
	addi	a5,a3,64
.L603:
	lw	a4,0(a3)
	beq	a4,zero,.L602
	add	a4,a4,s8
	lw	a4,-836(a4)
	addi	s6,s6,1
	addi	a4,a4,-2
	seqz	a4,a4
	or	s7,s7,a4
.L602:
	addi	a3,a3,4
	bne	a5,a3,.L603
	lw	a5,0(s2)
	bleu	a5,s10,.L664
.L604:
	ble	s6,zero,.L665
	li	a5,1
	beq	s7,a5,.L666
	lw	a5,0(s9)
	li	a1,200
	li	a2,0
	lw	a0,144(a5)
	call	CdcMessageQueueWaitMessage
	lw	a5,0(s9)
	j	.L570
.L663:
	mv	a0,s6
	call	up
	j	.L572
.L666:
	lw	a3,0(s2)
	li	s6,0
.L617:
	lw	a5,0(s9)
	slli	a4,s6,2
	add	a5,a5,a4
	lw	s7,0(a5)
	beq	s7,zero,.L611
	bleu	a3,s10,.L667
.L616:
	add	a5,s7,s8
	lw	a5,-836(a5)
	beq	a5,s10,.L613
.L659:
	lw	a3,0(s2)
.L611:
	addi	s6,s6,1
	bne	s6,s1,.L617
	bleu	a3,s10,.L668
.L619:
	sw	zero,-92(s0)
	li	s7,0
	li	s6,1
	j	.L623
.L620:
	addi	s7,s7,1
	beq	s7,s1,.L622
.L623:
	lw	a5,0(s9)
	slli	a4,s7,2
	add	a5,a5,a4
	lw	a5,0(a5)
	beq	a5,zero,.L620
	add	a5,a5,s8
	lw	a4,-836(a5)
	bne	a4,s10,.L620
	lw	a4,-1480(a5)
	lw	a0,-1476(a5)
	addi	a2,s0,-92
	lw	a5,24(a4)
	mv	a1,s5
	sw	zero,-92(s0)
	jalr	a5
	lw	a0,0(s9)
	addi	a0,a0,124
	call	mutex_lock
	lw	a5,-92(s0)
	lw	a0,0(s9)
	beq	a5,s6,.L669
	sw	zero,120(a0)
	addi	s7,s7,1
	addi	a0,a0,124
	call	mutex_unlock
	bne	s7,s1,.L623
.L622:
	lw	a5,0(s2)
	bleu	a5,s10,.L670
.L624:
	lw	a5,0(s9)
	lw	a4,120(a5)
	bne	a4,zero,.L570
	call	ktime_get
	lw	a5,0(s9)
	mv	s7,a0
	li	a2,0
	lw	a0,144(a5)
	mv	s6,a1
	li	a1,200
	call	CdcMessageQueueWaitMessage
	call	ktime_get
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L626
	lw	a5,0(s9)
	j	.L570
.L613:
	call	ktime_get
	mv	s11,a0
	mv	a0,s7
	sw	a1,-100(s0)
	call	encodeOneFrame_new
	mv	s7,a0
	call	ktime_get
	lw	a3,0(s2)
	bne	s7,zero,.L611
	bleu	a3,s10,.L614
	addi	s6,s6,1
	beq	s6,s1,.L619
	lw	a5,0(s9)
	slli	a4,s6,2
	add	a5,a5,a4
	lw	s7,0(a5)
	bne	s7,zero,.L616
	j	.L611
.L665:
	lw	a5,0(s2)
	li	s1,3
	bleu	a5,s1,.L671
.L607:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L672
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
	li	a0,0
	addi	sp,sp,112
	jr	ra
.L576:
	lw	a5,0(s9)
	lw	s6,-84(s0)
	sw	zero,96(a5)
	lw	a5,0(s2)
	bgtu	a5,s10,.L599
	j	.L662
.L577:
	lw	a5,0(s9)
	lw	s6,-84(s0)
	sw	zero,72(a5)
	lw	a5,0(s2)
	bgtu	a5,s10,.L599
	j	.L662
.L578:
	li	a5,4096
	add	a5,s7,a5
	lw	a0,-648(a5)
	beq	a0,zero,.L594
	lw	a4,-836(a5)
	li	a5,3
	bne	a4,a5,.L673
.L594:
	lw	a2,0(s9)
	li	a3,16
	mv	a5,a2
	lw	a4,0(a5)
	beq	a4,s7,.L674
.L595:
	addi	s6,s6,1
	addi	a5,a5,4
	beq	s6,a3,.L573
	lw	a4,0(a5)
	bne	a4,s7,.L595
.L674:
	li	a5,4096
	add	a5,s7,a5
	lw	a4,-1396(a5)
	li	a5,1
	beq	a4,a5,.L675
.L596:
	slli	a5,s6,2
	add	a5,a2,a5
	sw	zero,0(a5)
	lw	a5,68(a2)
	lw	s6,-84(s0)
	addi	a5,a5,-1
	sw	a5,68(a2)
	lw	a5,0(s2)
	bgtu	a5,s10,.L599
	j	.L662
.L579:
	lw	a5,-76(s0)
	beq	a5,zero,.L676
	li	a4,1
	beq	a5,a4,.L677
	li	a4,2
	bne	a5,a4,.L573
	mv	a0,s7
	li	s6,4096
	call	flushInputBuffer
	add	s6,s7,s6
	lw	a5,-1480(s6)
	lw	a0,-1476(s6)
	lw	a5,48(a5)
	jalr	a5
	mv	a5,a0
	beq	a0,zero,.L658
	lw	a3,0(s2)
	li	a4,6
	bleu	a3,a4,.L678
.L591:
	lw	s6,-84(s0)
	beq	s6,zero,.L572
	j	.L663
.L581:
	li	a5,4096
	add	a5,s7,a5
	lw	a0,-648(a5)
	beq	a0,zero,.L586
	li	a1,0
	call	vcsStart
.L586:
	li	a5,4096
	add	a5,s7,a5
	li	a4,3
	sw	a4,-836(a5)
	lw	a5,0(s2)
	lw	s6,-84(s0)
	bgtu	a5,s10,.L599
	j	.L662
.L582:
	lw	a4,0(s9)
	li	a5,1
	lw	a4,156(a4)
	bne	a4,a5,.L584
	li	a5,4096
	add	a5,s7,a5
	lw	a4,-920(a5)
	lw	a0,-916(a5)
	lw	a5,72(a4)
	jalr	a5
	lw	a5,0(s9)
	sw	zero,156(a5)
.L584:
	li	a5,4096
	add	a5,s7,a5
	lw	a0,-648(a5)
	beq	a0,zero,.L585
	li	a1,1
	call	vcsStart
.L585:
	li	a5,4096
	add	a5,s7,a5
	li	a4,2
	sw	a4,-836(a5)
	lw	a5,0(s2)
	lw	s6,-84(s0)
	bgtu	a5,s10,.L599
	j	.L662
.L583:
	li	a5,4096
	add	a5,s7,a5
	li	a4,1
	sw	a4,-836(a5)
	lw	a5,0(s2)
	lw	s6,-84(s0)
	bgtu	a5,s10,.L599
	j	.L662
.L574:
	lw	a5,0(s9)
	li	a4,1
	lw	s6,-84(s0)
	sw	a4,120(a5)
	lw	a5,0(s2)
	bgtu	a5,s10,.L599
	j	.L662
.L669:
	sw	s6,120(a0)
	addi	a0,a0,124
	call	mutex_unlock
	j	.L622
.L673:
	li	a1,0
	call	vcsStart
	j	.L594
.L675:
	sw	zero,152(a2)
	j	.L596
.L676:
	mv	a0,s7
	call	flushInputBuffer
	lw	a5,0(s2)
	lw	s6,-84(s0)
	bgtu	a5,s10,.L599
	j	.L662
.L677:
	li	s6,4096
	add	s6,s7,s6
	lw	a5,-1480(s6)
	lw	a0,-1476(s6)
	lw	a5,48(a5)
	jalr	a5
	mv	a5,a0
	beq	a0,zero,.L658
	lw	a3,0(s2)
	li	a4,6
	bgtu	a3,a4,.L591
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-1805
	lla	a3,__FUNCTION__.3
	lla	a2,.LC0
	lla	a0,.LC75
	call	_printk
	j	.L573
.L672:
	call	__stack_chk_fail
.L670:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1591
	lla	a3,.LANCHOR0+396
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	a5,0(s9)
	lla	a0,.LC83
	lw	a1,120(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L624
.L668:
	lla	s6,CDC_LOG_LEVEL_NAME
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,-1294
	lla	a3,.LANCHOR0+372
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	a1,0(s9)
	lla	a0,.LC81
	lw	a5,176(a1)
	lw	a6,180(a1)
	lw	a4,172(a1)
	lw	a3,168(a1)
	lw	a2,164(a1)
	lw	a1,160(a1)
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s10,.L619
	lw	a1,8(s6)
	li	a4,4096
	addi	a4,a4,-1290
	lla	a3,.LANCHOR0+372
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	a1,0(s9)
	lla	a0,.LC82
	lw	a2,184(a1)
	addi	a1,a1,76
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L619
.L661:
	lla	a7,online_thread_num.5
	lw	a5,0(a7)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	mv	a6,a0
	addi	t1,a5,1
	addi	a4,a4,-1415
	lla	a3,.LANCHOR0+372
	lla	a2,.LC0
	lla	a0,.LC74
	sw	t1,0(a7)
	call	_printk
	j	.L569
.L614:
	sw	a0,-104(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	sw	a1,-108(s0)
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1299
	lla	a3,.LANCHOR0+372
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	a6,-108(s0)
	lw	a7,-104(s0)
	li	a2,1000
	mv	a1,a6
	mv	a0,a7
	li	a3,0
	call	__divdi3
	mv	a4,a1
	lw	a1,-100(s0)
	mv	a5,a0
	li	a2,1000
	mv	a0,s11
	li	a3,0
	mv	s11,a4
	mv	s7,a5
	call	__divdi3
	sub	a0,s7,a0
	sgtu	s7,a0,s7
	sub	a1,s11,a1
	li	a3,0
	sub	a1,a1,s7
	li	a2,1000
	call	__divdi3
	mv	a4,a0
	mv	a5,a1
	mv	a6,s3
	mv	a1,s6
	li	a2,0
	lla	a0,.LC80
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L659
.L671:
	lla	s3,CDC_LOG_LEVEL_NAME
	lw	a1,12(s3)
	li	a4,4096
	mv	a5,s6
	addi	a4,a4,-1321
	lla	a3,.LANCHOR0+372
	lla	a2,.LC0
	lla	a0,.LC78
	call	_printk
	lw	a5,0(s2)
	bgtu	a5,s1,.L607
	lw	a1,12(s3)
	li	a4,4096
	addi	a4,a4,-1279
	lla	a3,.LANCHOR0+372
	lla	a2,.LC0
	lla	a0,.LC85
	call	_printk
	j	.L607
.L626:
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	a5,a0
	mv	s11,a1
	mv	a0,s7
	mv	a1,s6
	li	a2,1000
	li	a3,0
	mv	s6,a5
	call	__divdi3
	lla	a5,CDC_LOG_LEVEL_NAME
	mv	a3,a1
	lw	a1,8(a5)
	sub	s7,s6,a0
	li	a4,4096
	sgtu	a5,s7,s6
	addi	a4,a4,-1585
	sub	s6,s11,a3
	lla	a2,.LC0
	lla	a3,.LANCHOR0+396
	lla	a0,.LC12
	sub	s6,s6,a5
	call	_printk
	li	a2,1000
	li	a3,0
	mv	a0,s7
	mv	a1,s6
	call	__divdi3
	mv	a4,a0
	mv	a5,a1
	mv	a2,s7
	mv	a3,s6
	lla	a0,.LC84
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	lw	a5,0(s9)
	j	.L570
.L667:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1306
	lla	a3,.LANCHOR0+372
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	mv	a2,s6
	mv	a1,s7
	lla	a0,.LC79
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L616
.L662:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1340
	lla	a3,.LANCHOR0+372
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	a3,-88(s0)
	lla	a0,.LC76
	mv	a4,s3
	mv	a2,s7
	mv	a1,s6
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	beq	s6,zero,.L572
	j	.L663
.L664:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1325
	lla	a3,.LANCHOR0+372
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	mv	a1,s6
	lla	a0,.LC77
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L604
.L678:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-1789
	lla	a3,__FUNCTION__.3
	lla	a2,.LC0
	lla	a0,.LC75
	call	_printk
	j	.L573
	.size	OnlineThreadProcess_new, .-OnlineThreadProcess_new
	.section	.rodata.str1.4
	.align	2
.LC86:
	.string	"%s: %s <%s:%u>: \033[40;31mparam is NULL\033[0m\n"
	.text
	.align	1
	.globl	VencGetValidOutputBufNum
	.type	VencGetValidOutputBufNum, @function
VencGetValidOutputBufNum:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L684
	li	a5,4096
	add	a0,a0,a5
	lw	a5,-1480(a0)
	lw	a0,-1476(a0)
	lw	a5,32(a5)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L684:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L685
	li	a0,8
.L686:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L685:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1494
	lla	a3,.LANCHOR0+424
	lla	a2,.LC0
	lla	a0,.LC86
	call	_printk
	li	a0,8
	j	.L686
	.size	VencGetValidOutputBufNum, .-VencGetValidOutputBufNum
	.align	1
	.globl	VencGetUnReadOutputBufNum
	.type	VencGetUnReadOutputBufNum, @function
VencGetUnReadOutputBufNum:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a0,a0,a5
	lw	a5,-1480(a0)
	lw	a0,-1476(a0)
	lw	a5,52(a5)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VencGetUnReadOutputBufNum, .-VencGetUnReadOutputBufNum
	.section	.rodata.str1.4
	.align	2
.LC87:
	.string	"%s: %s <%s:%u>: \033[40;31mparam is NULL venc_ctx %p pBuffer %p\033[0m\n"
	.text
	.align	1
	.globl	VencDequeueOutputBuf
	.type	VencDequeueOutputBuf, @function
VencDequeueOutputBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a6,a1
	beq	a0,zero,.L690
	beq	a1,zero,.L690
	li	a5,4096
	add	a0,a0,a5
	lw	a5,-1480(a0)
	lw	a0,-1476(a0)
	lw	a5,36(a5)
	jalr	a5
	bne	a0,zero,.L699
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L690:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L700
	li	a0,8
.L701:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L699:
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,5
	addi	sp,sp,16
	jr	ra
.L700:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1514
	mv	a5,a0
	lla	a3,.LANCHOR0+452
	lla	a2,.LC0
	lla	a0,.LC87
	call	_printk
	li	a0,8
	j	.L701
	.size	VencDequeueOutputBuf, .-VencDequeueOutputBuf
	.align	1
	.globl	VencQueueOutputBuf
	.type	VencQueueOutputBuf, @function
VencQueueOutputBuf:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	ra,60(sp)
	sw	s3,44(sp)
	addi	s0,sp,64
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	mv	s1,a0
	mv	a6,a1
	beq	a0,zero,.L703
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-1400(a5)
	bne	a5,zero,.L724
.L704:
	beq	a6,zero,.L703
	sw	s2,48(sp)
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-1480(s2)
	lw	a0,-1476(s2)
	mv	a1,a6
	lw	a5,40(a5)
	jalr	a5
	mv	s3,a0
	bne	a0,zero,.L713
	lw	a5,-1400(s2)
	beq	a5,zero,.L725
	lla	s1,pOnlineCxt
	lw	a0,0(s1)
	addi	a0,a0,100
	call	mutex_lock
	lw	a5,-1396(s2)
	li	a4,1
	lw	a0,0(s1)
	beq	a5,a4,.L726
.L710:
	addi	a0,a0,100
	call	mutex_unlock
	lw	s2,48(sp)
.L702:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L727
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	mv	a0,s3
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
.L724:
	lw	a5,pOnlineCxt
	bne	a5,zero,.L704
.L703:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L728
	li	s3,8
	j	.L702
.L725:
	li	a5,4096
	addi	a5,a5,-704
	add	s1,s1,a5
	mv	a0,s1
	call	mutex_lock
	lw	a4,-708(s2)
	li	a5,1
	beq	a4,a5,.L729
.L709:
	mv	a0,s1
	call	mutex_unlock
	lw	s2,48(sp)
	j	.L702
.L726:
	lw	a4,96(a0)
	bne	a4,a5,.L710
	lw	a0,-648(s2)
	call	vcsNotifyReadyToEncode
	lw	a0,0(s1)
	sw	zero,96(a0)
	j	.L710
.L729:
	lw	a0,-832(s2)
	li	a4,7
	addi	a1,s0,-56
	sw	zero,-52(s0)
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	sw	a4,-56(s0)
	call	CdcMessageQueuePostMessage
	sw	zero,-708(s2)
	j	.L709
.L713:
	lw	s2,48(sp)
	li	s3,-1
	j	.L702
.L727:
	sw	s2,48(sp)
	call	__stack_chk_fail
.L728:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1531
	mv	a5,s1
	lla	a3,.LANCHOR0+476
	lla	a2,.LC0
	lla	a0,.LC87
	call	_printk
	li	s3,8
	j	.L702
	.size	VencQueueOutputBuf, .-VencQueueOutputBuf
	.section	.rodata.str1.4
	.align	2
.LC88:
	.string	"%s: %s <%s:%u>: \033[40;31mvenc_ctx->pFBM == NULL, must call InitVideoEncoder firstly\033[0m\n"
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: \033[40;31mallocat inputbuffer failed\033[0m\n"
	.text
	.align	1
	.globl	VencAllocateInputBuf
	.type	VencAllocateInputBuf, @function
VencAllocateInputBuf:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L731
	beq	a1,zero,.L731
	beq	a2,zero,.L731
	li	a5,4096
	add	a0,a0,a5
	lw	a0,-1472(a0)
	beq	a0,zero,.L748
	call	VencFbmAllocateBuffer
	bne	a0,zero,.L749
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L731:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L750
	li	a0,8
.L754:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L749:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L751
	li	a0,6
.L753:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L748:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L752
	li	a0,7
.L755:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L751:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1593
	lla	a3,.LANCHOR0+496
	lla	a2,.LC0
	lla	a0,.LC89
	call	_printk
	li	a0,6
	j	.L753
.L750:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1582
	lla	a3,.LANCHOR0+496
	lla	a2,.LC0
	lla	a0,.LC86
	call	_printk
	li	a0,8
	j	.L754
.L752:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1587
	lla	a3,.LANCHOR0+496
	lla	a2,.LC0
	lla	a0,.LC88
	call	_printk
	li	a0,7
	j	.L755
	.size	VencAllocateInputBuf, .-VencAllocateInputBuf
	.section	.rodata.str1.4
	.align	2
.LC90:
	.string	"%s: %s <%s:%u>: \033[40;31mparam is NULL: pEncoder = %p, inputbuffer = %p\033[0m\n"
	.align	2
.LC91:
	.string	"AddValidBuffer failed"
	.text
	.align	1
	.globl	VencQueueInputBuf
	.type	VencQueueInputBuf, @function
VencQueueInputBuf:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s4,56(sp)
	sw	ra,76(sp)
	addi	s0,sp,80
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	mv	s1,a0
	mv	s4,a1
	beq	a0,zero,.L757
	beq	a1,zero,.L757
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-1400(a5)
	bne	a5,zero,.L795
.L758:
	sw	s2,64(sp)
	li	s2,4096
	sw	s3,60(sp)
	add	s2,s1,s2
	lw	a0,-1472(s2)
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s3)
	beq	a0,zero,.L796
	li	a4,2
	bleu	a5,a4,.L797
.L763:
	mv	a1,s4
	call	VencFbmAddValidBuffer
	mv	s4,a0
	bne	a0,zero,.L798
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-1400(s2)
	beq	a5,zero,.L799
	sw	s5,52(sp)
	sw	s6,48(sp)
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L800
.L768:
	lla	s2,pOnlineCxt
	lw	a5,0(s2)
	lw	a4,160(a5)
	addi	s5,a5,76
	sw	s5,184(a5)
	addi	a4,a4,1
	sw	a4,160(a5)
	mv	a0,s5
	call	mutex_lock
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L801
.L769:
	lw	a5,0(s2)
	li	a3,1
	lw	a4,164(a5)
	lw	s6,72(a5)
	add	a4,a4,a3
	sw	a4,164(a5)
	beq	s6,a3,.L802
.L771:
	mv	a0,s5
	call	mutex_unlock
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L803
.L773:
	lw	a4,0(s2)
	lw	a5,168(a4)
	addi	a5,a5,1
	sw	a5,168(a4)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s5,52(sp)
	lw	s6,48(sp)
.L756:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L804
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	mv	a0,s4
	lw	s4,56(sp)
	addi	sp,sp,80
	jr	ra
.L795:
	lw	a5,pOnlineCxt
	bne	a5,zero,.L758
.L757:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L805
	li	s4,8
	j	.L756
.L799:
	li	a5,4096
	addi	a5,a5,-728
	add	s1,s1,a5
	mv	a0,s1
	call	mutex_lock
	lw	a4,-732(s2)
	li	a5,1
	beq	a4,a5,.L806
.L767:
	mv	a0,s1
	call	mutex_unlock
	lw	s2,64(sp)
	lw	s3,60(sp)
	j	.L756
.L802:
	sw	s7,44(sp)
	li	s7,4096
	sw	zero,72(a5)
	add	s7,s1,s7
	lw	a0,-648(s7)
	call	vcsNotifyReadyToEncode
	lw	a5,-936(s7)
	beq	a5,s6,.L807
.L794:
	lw	s7,44(sp)
	j	.L771
.L796:
	li	a4,6
	bleu	a5,a4,.L808
.L762:
	lw	s2,64(sp)
	lw	s3,60(sp)
	li	s4,7
	j	.L756
.L806:
	lw	a0,-832(s2)
	li	a4,6
	sw	zero,-732(s2)
	addi	a1,s0,-72
	sw	zero,-68(s0)
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	sw	a4,-72(s0)
	call	CdcMessageQueuePostMessage
	j	.L767
.L807:
	lw	a5,-1480(s7)
	lw	a5,76(a5)
	beq	a5,zero,.L794
	lw	a0,-1476(s7)
	jalr	a5
	beq	a0,zero,.L794
	mv	a0,s1
	call	cbSubEnc_notifyReadyToComputeParam
	lw	s7,44(sp)
	j	.L771
.L798:
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L809
.L765:
	lw	s2,64(sp)
	lw	s3,60(sp)
	li	s4,-1
	j	.L756
.L804:
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	call	__stack_chk_fail
.L809:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1620
	lla	a3,.LANCHOR0+520
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lla	a0,.LC91
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L765
.L800:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1639
	lla	a3,.LANCHOR0+520
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lla	a0,.LC40
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L768
.L808:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1613
	lla	a3,.LANCHOR0+520
	lla	a2,.LC0
	lla	a0,.LC88
	call	_printk
	j	.L762
.L801:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1645
	lla	a3,.LANCHOR0+520
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lla	a0,.LC40
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L769
.L797:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1617
	lla	a3,.LANCHOR0+520
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lla	a0,.LC40
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	lw	a0,-1472(s2)
	j	.L763
.L805:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	mv	a6,s4
	mv	a5,s1
	li	a4,1607
	lla	a3,.LANCHOR0+520
	lla	a2,.LC0
	lla	a0,.LC90
	call	_printk
	li	s4,8
	j	.L756
.L803:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1666
	lla	a3,.LANCHOR0+520
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lla	a0,.LC40
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L773
	.size	VencQueueInputBuf, .-VencQueueInputBuf
	.align	1
	.globl	VencGetValidInputBufNum
	.type	VencGetValidInputBufNum, @function
VencGetValidInputBufNum:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L815
	li	a5,4096
	add	a0,a0,a5
	lw	a0,-1472(a0)
	call	VencFbmGetValidBufferNum
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L815:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L816
	li	a0,8
.L817:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L816:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1681
	lla	a3,.LANCHOR0+540
	lla	a2,.LC0
	lla	a0,.LC86
	call	_printk
	li	a0,8
	j	.L817
	.size	VencGetValidInputBufNum, .-VencGetValidInputBufNum
	.section	.rodata.str1.4
	.align	2
.LC92:
	.string	"%s: %s <%s:%u>: \033[40;31mparam is NULL, venc_ctx %p pIommuBuf %p\033[0m\n"
	.text
	.align	1
	.globl	VencGetVeIommuAddr
	.type	VencGetVeIommuAddr, @function
VencGetVeIommuAddr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a6,a1
	beq	a0,zero,.L819
	beq	a1,zero,.L819
	li	a5,4096
	add	a0,a0,a5
	lw	a5,-920(a0)
	lw	a0,-916(a0)
	lw	a5,88(a5)
	jalr	a5
.L818:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L819:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L818
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1693
	mv	a5,a0
	lla	a3,.LANCHOR0+564
	lla	a2,.LC0
	lla	a0,.LC92
	call	_printk
	j	.L818
	.size	VencGetVeIommuAddr, .-VencGetVeIommuAddr
	.align	1
	.globl	VencFreeVeIommuAddr
	.type	VencFreeVeIommuAddr, @function
VencFreeVeIommuAddr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a6,a1
	beq	a0,zero,.L827
	beq	a1,zero,.L827
	li	a5,4096
	add	a0,a0,a5
	lw	a5,-920(a0)
	lw	a0,-916(a0)
	lw	a5,92(a5)
	jalr	a5
.L826:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L827:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L826
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1707
	mv	a5,a0
	lla	a3,.LANCHOR0+584
	lla	a2,.LC0
	lla	a0,.LC92
	call	_printk
	j	.L826
	.size	VencFreeVeIommuAddr, .-VencFreeVeIommuAddr
	.section	.rodata.str1.4
	.align	2
.LC93:
	.string	"%s: %s <%s:%u>: \033[40;31mVideoEncoderSetFreq %d error, ret is %d\n\033[0m\n"
	.text
	.align	1
	.globl	VencSetFreq
	.type	VencSetFreq, @function
VencSetFreq:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	beq	a0,zero,.L843
	li	a5,4096
	sw	s1,20(sp)
	add	a0,a0,a5
	lw	a5,-920(a0)
	lw	a0,-916(a0)
	mv	s1,a1
	lw	a5,56(a5)
	jalr	a5
	mv	a6,a0
	blt	a0,zero,.L844
.L842:
	lw	s1,20(sp)
.L834:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,a6
	addi	sp,sp,32
	jr	ra
.L844:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L842
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1729
	mv	a5,s1
	sw	a0,-20(s0)
	lla	a3,.LANCHOR0+604
	lla	a2,.LC0
	lla	a0,.LC93
	call	_printk
	lw	a6,-20(s0)
	lw	s1,20(sp)
	j	.L834
.L843:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L845
	li	a6,8
.L846:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,a6
	addi	sp,sp,32
	jr	ra
.L845:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1722
	lla	a3,.LANCHOR0+604
	lla	a2,.LC0
	lla	a0,.LC86
	call	_printk
	li	a6,8
	j	.L846
	.size	VencSetFreq, .-VencSetFreq
	.align	1
	.globl	VencSetDdrMode
	.type	VencSetDdrMode, @function
VencSetDdrMode:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L851
	li	a5,4096
	add	a0,a0,a5
	lw	a5,-920(a0)
	lw	a0,-916(a0)
	lw	a5,52(a5)
	jalr	a5
.L847:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L851:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L847
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1740
	lla	a3,.LANCHOR0+616
	lla	a2,.LC0
	lla	a0,.LC86
	call	_printk
	j	.L847
	.size	VencSetDdrMode, .-VencSetDdrMode
	.section	.rodata.str1.4
	.align	2
.LC94:
	.string	"%s: %s <%s:%u>: \033[40;31mVencSetCallbacks, param is NULL: %p, %p\033[0m\n"
	.text
	.align	1
	.globl	VencSetCallbacks
	.type	VencSetCallbacks, @function
VencSetCallbacks:
	mv	a6,a1
	beq	a0,zero,.L853
	beq	a1,zero,.L853
	li	a5,4096
	add	a0,a0,a5
	sw	a1,-676(a0)
	sw	a2,-672(a0)
	li	a0,0
	ret
.L853:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L865
	li	a0,8
	ret
.L865:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1754
	mv	a5,a0
	lla	a3,.LANCHOR0+632
	lla	a2,.LC0
	lla	a0,.LC94
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,8
	addi	sp,sp,16
	jr	ra
	.size	VencSetCallbacks, .-VencSetCallbacks
	.align	1
	.globl	VencEncppCreate
	.type	VencEncppCreate, @function
VencEncppCreate:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	s1,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s1)
	li	a5,3
	bleu	a4,a5,.L870
.L867:
	li	a0,3
	call	cdc_log_set_level
	lw	a4,0(s1)
	li	a5,3
	bleu	a4,a5,.L871
.L868:
	call	EncppCreate
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L870:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lla	a3,.LANCHOR0+652
	li	a4,1779
	lla	a2,.LC0
	lla	a0,.LC21
	call	_printk
	j	.L867
.L871:
	call	LogVersionInfo.part.0
	j	.L868
	.size	VencEncppCreate, .-VencEncppCreate
	.align	1
	.globl	VencEncppDestroy
	.type	VencEncppDestroy, @function
VencEncppDestroy:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L876
	call	EncppDestroy
.L872:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L876:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L872
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1792
	lla	a3,.LANCHOR0+668
	lla	a2,.LC0
	lla	a0,.LC86
	call	_printk
	j	.L872
	.size	VencEncppDestroy, .-VencEncppDestroy
	.align	1
	.globl	VencAcquireVencVersion
	.type	VencAcquireVencVersion, @function
VencAcquireVencVersion:
	beq	a0,zero,.L886
	li	a5,4096
	add	a0,a0,a5
	lw	a0,-932(a0)
	ret
.L886:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L887
	li	a0,-1
	ret
.L887:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1803
	lla	a3,.LANCHOR0+688
	lla	a2,.LC0
	lla	a0,.LC86
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VencAcquireVencVersion, .-VencAcquireVencVersion
	.section	.rodata.str1.4
	.align	2
.LC95:
	.string	"%s: %s <%s:%u>: \033[40;31mparam is null, pEncpp %p pInBuffer %p pOutBuffer %p pEncppFunction %p\033[0m\n"
	.text
	.align	1
	.globl	VencEncppFunction
	.type	VencEncppFunction, @function
VencEncppFunction:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	mv	a5,a0
	mv	a6,a1
	mv	a7,a2
	mv	a4,a3
	beq	a0,zero,.L889
	beq	a1,zero,.L889
	beq	a2,zero,.L889
	beq	a3,zero,.L889
	call	EncppFunction
	mv	s1,a0
.L888:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L889:
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,6
	li	s1,8
	bgtu	a2,a3,.L888
	lla	a3,CDC_LOG_LEVEL_NAME
	lw	a1,24(a3)
	lla	a2,.LC0
	sw	a4,0(sp)
	lla	a3,.LANCHOR0+712
	li	a4,1816
	lla	a0,.LC95
	call	_printk
	j	.L888
	.size	VencEncppFunction, .-VencEncppFunction
	.section	.rodata.str1.4
	.align	2
.LC96:
	.string	"%s: %s <%s:%u>: AWCropExit has exited\n"
	.text
	.align	1
	.globl	AWCropExit
	.type	AWCropExit, @function
AWCropExit:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,0(a0)
	lw	a4,8(a0)
	mv	s1,a0
	beq	a5,zero,.L926
	beq	a4,zero,.L910
	lw	a0,12(a0)
	beq	a0,zero,.L910
.L913:
	lw	a5,4(a4)
	jalr	a5
	lw	a5,0(s1)
	bne	a5,zero,.L910
	lw	a5,4(s1)
.L907:
	mv	a0,a5
.L911:
	beq	a0,zero,.L903
.L914:
	call	EncppDestroy
.L903:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L910:
	lw	a5,8(a5)
	jalr	a5
	lw	a0,4(s1)
	bne	a0,zero,.L914
	j	.L903
.L926:
	lw	a5,4(a0)
	mv	a0,a5
	beq	a5,zero,.L927
	beq	a4,zero,.L914
.L906:
	lw	a0,12(s1)
	bne	a0,zero,.L913
	mv	a0,a5
	j	.L911
.L927:
	bne	a4,zero,.L906
	lw	a4,12(s1)
	bne	a4,zero,.L907
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bgtu	a4,a5,.L903
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1891
	lla	a3,.LANCHOR0+732
	lla	a2,.LC0
	lla	a0,.LC96
	call	_printk
	j	.L903
	.size	AWCropExit, .-AWCropExit
	.section	.rodata.str1.4
	.align	2
.LC97:
	.string	"%s: %s <%s:%u>: AWCrop has inited\n"
	.align	2
.LC98:
	.string	"%s: %s <%s:%u>: \033[40;31mMemAdapterGetOpsS failed\033[0m\n"
	.align	2
.LC99:
	.string	"%s: %s <%s:%u>: \033[40;31mVideoEncIspCreate failed\033[0m\n"
	.text
	.align	1
	.globl	AWCropInit
	.type	AWCropInit, @function
AWCropInit:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	ra,76(sp)
	addi	s0,sp,80
	lw	a5,0(a0)
	lw	a4, 736(tp)
	sw	a4, -20(s0)
	li	a4, 0
	mv	s1,a0
	beq	a5,zero,.L929
	lw	a5,4(a0)
	beq	a5,zero,.L929
	lw	a5,8(a0)
	beq	a5,zero,.L929
	lw	a5,12(a0)
	beq	a5,zero,.L929
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L930
.L932:
	li	a0,0
	j	.L928
.L929:
	call	MemAdapterGetOpsS
	sw	a0,0(s1)
	beq	a0,zero,.L954
	lw	a5,0(a0)
	jalr	a5
	li	a0,0
	call	GetVeOpsS
	sw	a0,8(s1)
	mv	a5,a0
	beq	a0,zero,.L955
	lw	a3,0(s1)
	sw	zero,-68(s0)
	li	a4,1
	sw	a3,-40(s0)
	sw	a4,-64(s0)
	sw	zero,-60(s0)
	sw	zero,-56(s0)
	sw	zero,-52(s0)
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-36(s0)
	sw	zero,-32(s0)
	sw	zero,-28(s0)
	sw	zero,-24(s0)
	lw	a5,0(a5)
	addi	a0,s0,-68
	jalr	a5
	sw	a0,12(s1)
	beq	a0,zero,.L956
	call	EncppCreate
	sw	a0,4(s1)
	bne	a0,zero,.L932
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L957
.L935:
	mv	a0,s1
	call	AWCropExit
	li	a0,-1
.L928:
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L958
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	addi	sp,sp,80
	jr	ra
.L954:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L935
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1841
	lla	a3,.LANCHOR0+744
	lla	a2,.LC0
	lla	a0,.LC98
	call	_printk
	j	.L935
.L955:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L935
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1851
	li	a5,0
	lla	a3,.LANCHOR0+744
	lla	a2,.LC0
	lla	a0,.LC24
	call	_printk
	j	.L935
.L956:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L935
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1867
	lla	a3,.LANCHOR0+744
	lla	a2,.LC0
	lla	a0,.LC25
	call	_printk
	j	.L935
.L958:
	call	__stack_chk_fail
.L930:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1835
	lla	a3,.LANCHOR0+744
	lla	a2,.LC0
	lla	a0,.LC97
	call	_printk
	li	a0,0
	j	.L928
.L957:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1874
	lla	a3,.LANCHOR0+744
	lla	a2,.LC0
	lla	a0,.LC99
	call	_printk
	j	.L935
	.size	AWCropInit, .-AWCropInit
	.section	.rodata.str1.4
	.align	2
.LC100:
	.string	"%s: %s <%s:%u>: pInBuffer->pAddrVirY=%p, pOutBuffer->pAddrVirY=%p\n"
	.align	2
.LC101:
	.string	"bsp/drivers/ve/cedar-ve/codecb/libcedarc/include/sc_interface.h"
	.align	2
.LC102:
	.string	"%s: %s <%s:%u>: \033[40;31mpalloc failed , size = %d\033[0m\n"
	.align	2
.LC103:
	.string	"Input:nWidth=%d, nHeight=%d, colorFormat=%d, Y=%p, C0=%p, C1=%p, output:nWidth=%d, nHeight=%d, colorFormat=%d, Y=%p, C0=%p, C1=%p"
	.text
	.align	1
	.globl	AWCropYuv
	.type	AWCropYuv, @function
AWCropYuv:
	addi	sp,sp,-240
	sw	s0,232(sp)
	sw	s2,224(sp)
	addi	s0,sp,240
	sw	s3,220(sp)
	sw	s4,216(sp)
	sw	s5,212(sp)
	sw	ra,236(sp)
	lw	a5,12(a1)
	addi	s2,s0,-192
	addi	s3,s0,-160
	mv	s4,a1
	lw	a1, 736(tp)
	sw	a1, -68(s0)
	li	a1, 0
	sw	zero,-192(s0)
	sw	zero,-160(s0)
	li	a1,1023
	sw	zero,4(s2)
	sw	zero,8(s2)
	sw	zero,12(s2)
	sw	zero,16(s2)
	sw	zero,20(s2)
	sw	zero,24(s2)
	sw	zero,28(s2)
	sw	zero,4(s3)
	sw	zero,8(s3)
	sw	zero,12(s3)
	sw	zero,16(s3)
	sw	zero,20(s3)
	sw	zero,24(s3)
	sw	zero,28(s3)
	mv	s5,a3
	bleu	a5,a1,.L960
	sw	s8,200(sp)
	mv	s8,a4
	lw	a4,12(a3)
	bleu	a4,a1,.L1001
	sw	s1,228(sp)
	sw	s6,208(sp)
	sw	s7,204(sp)
	lw	a5,20(s4)
	lw	a3,24(s4)
	lw	a4,0(a0)
	mv	s7,a2
	mul	a5,a5,a3
	lw	a1,8(a0)
	lw	a2,12(a0)
	mv	s1,a0
	slli	s6,a5,1
	add	s6,s6,a5
	srli	s6,s6,1
	beq	a4,zero,.L1002
.L964:
	lw	a5,16(a4)
	mv	a0,s6
	jalr	a5
	sw	a0,-180(s0)
	beq	a0,zero,.L1003
	sw	s9,196(sp)
	sw	s10,192(sp)
	lw	a2,20(s4)
	lw	a3,24(s4)
	lw	a1,28(s4)
	lw	a4,0(s1)
	mul	a5,a2,a3
	sw	a2,-172(s0)
	sw	a3,-168(s0)
	sw	a1,-164(s0)
	add	a5,a0,a5
	sw	a5,-176(s0)
	beq	a4,zero,.L1004
.L968:
	lw	a5,40(a4)
	jalr	a5
	lw	a1,-168(s0)
	lw	a5,-172(s0)
	lw	a2,24(s5)
	lw	a3,20(s5)
	mul	a5,a5,a1
	addi	a6,a2,15
	addi	a4,a3,15
	sw	a0,-192(s0)
	andi	a4,a4,-16
	andi	a6,a6,-16
	lw	a7,0(s1)
	lw	a1,8(s1)
	add	a0,a0,a5
	srli	a5,a5,2
	add	a5,a0,a5
	mul	a3,a3,a2
	sw	a5,-184(s0)
	sw	a0,-188(s0)
	lw	a2,12(s1)
	mul	a5,a4,a6
	slli	s10,a3,1
	add	s10,s10,a3
	srli	s10,s10,1
	slli	s9,a5,1
	add	s9,s9,a5
	srli	s9,s9,1
	beq	a7,zero,.L1005
.L969:
	lw	a5,16(a7)
	mv	a0,s9
	jalr	a5
	sw	a0,-148(s0)
	beq	a0,zero,.L1006
	sw	s11,188(sp)
	lw	a4,20(s5)
	lw	a5,24(s5)
	lw	a1,28(s5)
	addi	a4,a4,15
	addi	a5,a5,15
	andi	a5,a5,-16
	andi	a4,a4,-16
	mul	a3,a4,a5
	lw	a2,0(s1)
	sw	a5,-136(s0)
	sw	a4,-140(s0)
	sw	a1,-132(s0)
	add	a5,a0,a3
	sw	a5,-144(s0)
	beq	a2,zero,.L1007
.L973:
	lw	a5,40(a2)
	li	s11,2
	jalr	a5
	lw	a3,-136(s0)
	lw	a5,-140(s0)
	lw	a4,0(s7)
	lw	a1,4(s7)
	mul	a5,a5,a3
	sw	a0,-160(s0)
	lw	a2,8(s7)
	lw	a3,12(s7)
	lla	t1,CDC_GLOBAL_LOG_LEVEL
	sw	a4,-208(s0)
	sw	a1,-204(s0)
	lw	a4,0(t1)
	li	a1,1
	sw	zero,-128(s0)
	add	a0,a0,a5
	srli	a5,a5,2
	add	a5,a0,a5
	sw	a5,-152(s0)
	addi	a5,s0,-208
	sw	a5,-100(s0)
	sw	a1,-108(s0)
	sw	a0,-156(s0)
	sw	a2,-200(s0)
	sw	a3,-196(s0)
	sw	zero,-124(s0)
	sw	zero,-120(s0)
	sw	zero,-116(s0)
	sw	zero,-112(s0)
	sw	zero,-104(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	addi	s7,s0,-128
	bleu	a4,s11,.L1008
.L975:
	lw	a1,12(s4)
	lw	a0,-180(s0)
	mv	a2,s6
	call	memcpy
	lw	a5,0(s1)
	lw	a0,-180(s0)
	beq	a5,zero,.L1009
.L977:
	lw	a5,36(a5)
	mv	a1,s6
	li	a2,4
	jalr	a5
	lw	a0,4(s1)
	mv	a3,s7
	mv	a2,s3
	mv	a1,s2
	call	VencEncppFunction
	lw	a5,0(s1)
	lw	a0,-148(s0)
	beq	a5,zero,.L1010
.L978:
	lw	a5,36(a5)
	mv	a1,s10
	li	a2,0
	jalr	a5
	lw	a0,12(s5)
	lw	a1,-148(s0)
	beq	s8,zero,.L979
	mv	a2,s9
	call	memcpy
	lw	a5,0(s1)
	lw	a0,12(s5)
	beq	a5,zero,.L1000
.L982:
.L972:
	lw	a5,36(a5)
	mv	a1,s9
	li	a2,4
	jalr	a5
	lw	a1,8(s1)
	lw	s9,196(sp)
	lw	s10,192(sp)
	lw	s11,188(sp)
	li	s2,0
	beq	a1,zero,.L999
.L1013:
	lw	a5,0(s1)
	beq	a5,zero,.L999
	lw	a0,-180(s0)
	beq	a0,zero,.L985
	lw	a5,28(a5)
	lw	a2,12(s1)
	jalr	a5
	lw	a0,-148(s0)
	beq	a0,zero,.L999
	lw	a5,0(s1)
	lw	a1,8(s1)
	lw	a2,12(s1)
	beq	a5,zero,.L1011
.L986:
	lw	a5,28(a5)
	jalr	a5
	lw	s1,228(sp)
	lw	s6,208(sp)
	lw	s7,204(sp)
	lw	s8,200(sp)
	j	.L959
.L1006:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L1012
	lw	s9,196(sp)
	lw	s10,192(sp)
.L967:
	li	s2,-1
.L1015:
	lw	a1,8(s1)
	bne	a1,zero,.L1013
.L999:
	lw	s1,228(sp)
	lw	s6,208(sp)
	lw	s7,204(sp)
	lw	s8,200(sp)
.L959:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L1014
	lw	ra,236(sp)
	lw	s0,232(sp)
	lw	s3,220(sp)
	lw	s4,216(sp)
	lw	s5,212(sp)
	mv	a0,s2
	lw	s2,224(sp)
	addi	sp,sp,240
	jr	ra
.L1003:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bgtu	a4,a5,.L967
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1933
	mv	a5,s6
	lla	a3,.LANCHOR0+756
	lla	a2,.LC0
	lla	a0,.LC102
	call	_printk
	li	s2,-1
	j	.L1015
.L979:
	li	s3,1431654400
	slli	a5,s10,1
	addi	s3,s3,1366
	mulh	s3,a5,s3
	srai	a5,a5,31
	li	s2,-1431654400
	addi	s2,s2,-1365
	sub	s3,s3,a5
	mv	a2,s3
	call	memcpy
	mulhu	a2,s10,s2
	lw	a0,12(s5)
	lw	a1,-144(s0)
	add	a0,a0,s3
	srli	s3,a2,2
	mv	a2,s3
	call	memcpy
	slli	a5,s10,2
	li	a4,715829248
	add	a5,a5,s10
	addi	a4,a4,-1365
	srai	a3,a5,31
	mulhu	s2,s9,s2
	lw	a1,-144(s0)
	lw	a0,12(s5)
	mv	a2,s3
	mulh	a5,a5,a4
	srli	s2,s2,2
	add	a1,a1,s2
	sub	a5,a5,a3
	add	a0,a0,a5
	call	memcpy
	lw	a5,0(s1)
	lw	a0,12(s5)
	bne	a5,zero,.L982
.L1000:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L982
.L985:
	lw	a0,-148(s0)
	beq	a0,zero,.L999
	lw	a2,12(s1)
	j	.L986
.L1002:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L964
.L1005:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L969
.L1004:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L968
.L1010:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L978
.L1007:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L973
.L1009:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L977
.L1001:
	lw	s8,200(sp)
.L960:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,3
	bleu	a3,a4,.L1016
	li	s2,-1
	j	.L959
.L1011:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L986
.L1014:
	sw	s1,228(sp)
	sw	s6,208(sp)
	sw	s7,204(sp)
	sw	s8,200(sp)
	sw	s9,196(sp)
	sw	s10,192(sp)
	sw	s11,188(sp)
	call	__stack_chk_fail
.L1016:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a6,12(s5)
	li	a4,1922
	lla	a3,.LANCHOR0+756
	lla	a2,.LC0
	lla	a0,.LC100
	call	_printk
	li	s2,-1
	j	.L959
.L1008:
	lla	t3,CDC_LOG_LEVEL_NAME
	lw	a1,8(t3)
	li	a4,1986
	lla	a3,.LANCHOR0+756
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	a3,8(s5)
	lw	a2,4(s5)
	lw	a1,0(s5)
	lw	a5,4(s4)
	lw	t4,28(s5)
	lw	a0,24(s5)
	lw	a7,20(s5)
	lw	a6,8(s4)
	lw	a4,0(s4)
	sw	a3,16(sp)
	lw	a3,28(s4)
	sw	a2,12(sp)
	lw	a2,24(s4)
	sw	a1,8(sp)
	lw	a1,20(s4)
	sw	t4,4(sp)
	sw	a0,0(sp)
	lla	a0,.LC103
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	lla	t1,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(t1)
	lla	t3,CDC_LOG_LEVEL_NAME
	bgtu	a5,s11,.L975
	lw	a1,8(t3)
	li	a4,1993
	lla	a3,.LANCHOR0+756
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	lw	a3,-152(s0)
	lw	a2,-156(s0)
	lw	a1,-160(s0)
	lw	a0,-136(s0)
	lw	t1,-132(s0)
	lw	a7,-140(s0)
	lw	a6,-184(s0)
	lw	a5,-188(s0)
	lw	a4,-192(s0)
	sw	a3,16(sp)
	sw	a2,12(sp)
	lw	a3,-164(s0)
	lw	a2,-168(s0)
	sw	a1,8(sp)
	lw	a1,-172(s0)
	sw	t1,4(sp)
	sw	a0,0(sp)
	lla	a0,.LC103
	call	PRINTK_FLOAT
	lla	a0,.LC14
	call	_printk
	j	.L975
.L1012:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1958
	mv	a5,s10
	lla	a3,.LANCHOR0+756
	lla	a2,.LC0
	lla	a0,.LC102
	call	_printk
	lw	s9,196(sp)
	lw	s10,192(sp)
	li	s2,-1
	j	.L1015
	.size	AWCropYuv, .-AWCropYuv
	.globl	video_encoder_devices
	.globl	OnlineMutex
	.globl	gVencoderRegCnt
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC71:
	.word	1232348160
	.align	2
.LC73:
	.word	1148846080
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	video_encoder_devices, @object
	.size	video_encoder_devices, 20
video_encoder_devices:
	.word	0
	.word	video_encoder_jpeg
	.word	video_encoder_h264_ver2
	.word	video_encoder_h265
	.word	0
	.type	OnlineMutex, @object
	.size	OnlineMutex, 20
OnlineMutex:
	.word	0
	.word	0
	.zero	4
	.word	OnlineMutex+12
	.word	OnlineMutex+12
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.35, @object
	.size	__FUNCTION__.35, 31
__FUNCTION__.35:
	.string	"cbVcs_check_bs_exceed_vbv_info"
	.zero	1
	.type	__FUNCTION__.38, @object
	.size	__FUNCTION__.38, 17
__FUNCTION__.38:
	.string	"flushInputBuffer"
	.zero	3
	.type	__FUNCTION__.41, @object
	.size	__FUNCTION__.41, 15
__FUNCTION__.41:
	.string	"LogVersionInfo"
	.zero	1
	.type	__FUNCTION__.36, @object
	.size	__FUNCTION__.36, 20
__FUNCTION__.36:
	.string	"cbVcs_inc_input_ref"
	.type	__FUNCTION__.33, @object
	.size	__FUNCTION__.33, 22
__FUNCTION__.33:
	.string	"cbVcs_inputBufferDone"
	.zero	2
	.type	__FUNCTION__.39, @object
	.size	__FUNCTION__.39, 19
__FUNCTION__.39:
	.string	"postMessgaeAndWait"
	.zero	1
	.type	__FUNCTION__.28, @object
	.size	__FUNCTION__.28, 13
__FUNCTION__.28:
	.string	"SetVeSuspend"
	.zero	3
	.type	__FUNCTION__.27, @object
	.size	__FUNCTION__.27, 12
__FUNCTION__.27:
	.string	"SetVeResume"
	.type	__FUNCTION__.34, @object
	.size	__FUNCTION__.34, 29
__FUNCTION__.34:
	.string	"cbVcs_checkIsReadyToDoEncode"
	.zero	3
	.type	__FUNCTION__.42, @object
	.size	__FUNCTION__.42, 11
__FUNCTION__.42:
	.string	"VencCreate"
	.zero	1
	.type	__FUNCTION__.40, @object
	.size	__FUNCTION__.40, 12
__FUNCTION__.40:
	.string	"VencDestroy"
	.type	__FUNCTION__.37, @object
	.size	__FUNCTION__.37, 9
__FUNCTION__.37:
	.string	"VencInit"
	.zero	3
	.type	__FUNCTION__.32, @object
	.size	__FUNCTION__.32, 10
__FUNCTION__.32:
	.string	"VencStart"
	.zero	2
	.type	__FUNCTION__.31, @object
	.size	__FUNCTION__.31, 10
__FUNCTION__.31:
	.string	"VencPause"
	.zero	2
	.type	__FUNCTION__.30, @object
	.size	__FUNCTION__.30, 10
__FUNCTION__.30:
	.string	"VencReset"
	.zero	2
	.type	__FUNCTION__.29, @object
	.size	__FUNCTION__.29, 10
__FUNCTION__.29:
	.string	"VencFlush"
	.zero	2
	.type	__FUNCTION__.26, @object
	.size	__FUNCTION__.26, 17
__FUNCTION__.26:
	.string	"VencGetParameter"
	.zero	3
	.type	__FUNCTION__.25, @object
	.size	__FUNCTION__.25, 17
__FUNCTION__.25:
	.string	"VencSetParameter"
	.zero	3
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 19
__FUNCTION__.24:
	.string	"updateOverlayParam"
	.zero	1
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 19
__FUNCTION__.2:
	.string	"encodeOneFrame_new"
	.zero	1
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 16
__FUNCTION__.1:
	.string	"updateSpeedInfo"
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 24
__FUNCTION__.4:
	.string	"OnlineThreadProcess_new"
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 25
__FUNCTION__.0:
	.string	"checkIsReadyOfAllChannel"
	.zero	3
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 25
__FUNCTION__.23:
	.string	"VencGetValidOutputBufNum"
	.zero	3
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 21
__FUNCTION__.22:
	.string	"VencDequeueOutputBuf"
	.zero	3
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 19
__FUNCTION__.21:
	.string	"VencQueueOutputBuf"
	.zero	1
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 21
__FUNCTION__.20:
	.string	"VencAllocateInputBuf"
	.zero	3
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 18
__FUNCTION__.19:
	.string	"VencQueueInputBuf"
	.zero	2
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 24
__FUNCTION__.18:
	.string	"VencGetValidInputBufNum"
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 19
__FUNCTION__.17:
	.string	"VencGetVeIommuAddr"
	.zero	1
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 20
__FUNCTION__.16:
	.string	"VencFreeVeIommuAddr"
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 12
__FUNCTION__.15:
	.string	"VencSetFreq"
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 15
__FUNCTION__.14:
	.string	"VencSetDdrMode"
	.zero	1
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 17
__FUNCTION__.13:
	.string	"VencSetCallbacks"
	.zero	3
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 16
__FUNCTION__.12:
	.string	"VencEncppCreate"
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 17
__FUNCTION__.11:
	.string	"VencEncppDestroy"
	.zero	3
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 23
__FUNCTION__.10:
	.string	"VencAcquireVencVersion"
	.zero	1
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 18
__FUNCTION__.9:
	.string	"VencEncppFunction"
	.zero	2
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 11
__FUNCTION__.7:
	.string	"AWCropExit"
	.zero	1
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 11
__FUNCTION__.8:
	.string	"AWCropInit"
	.zero	1
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 10
__FUNCTION__.6:
	.string	"AWCropYuv"
	.section	.discard.addressable,"aw"
	.align	2
	.type	__UNIQUE_ID___addressable_SetVeResume238, @object
	.size	__UNIQUE_ID___addressable_SetVeResume238, 4
__UNIQUE_ID___addressable_SetVeResume238:
	.word	SetVeResume
	.type	__UNIQUE_ID___addressable_SetVeSuspend237, @object
	.size	__UNIQUE_ID___addressable_SetVeSuspend237, 4
__UNIQUE_ID___addressable_SetVeSuspend237:
	.word	SetVeSuspend
	.section	.sbss,"aw",@nobits
	.align	2
	.type	online_thread_num.5, @object
	.size	online_thread_num.5, 4
online_thread_num.5:
	.zero	4
	.type	pOnlineCxt, @object
	.size	pOnlineCxt, 4
pOnlineCxt:
	.zero	4
	.section	.sdata,"aw"
	.align	2
	.type	gVencoderRegCnt, @object
	.size	gVencoderRegCnt, 4
gVencoderRegCnt:
	.word	-1
	.section	.srodata,"a"
	.align	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 8
__FUNCTION__.3:
	.string	"doFlush"
	.globl	__extendsfdf2
	.globl	__divsf3
	.globl	__floatdisf
	.globl	__divdi3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
