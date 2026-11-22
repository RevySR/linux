	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__divdi3
	.align	1
	.type	getCurrentTime, @function
getCurrentTime:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	addi	s0,sp,16
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	getCurrentTime, .-getCurrentTime
	.align	1
	.type	cbSubEnc_notifyReadyToComputeParam, @function
cbSubEnc_notifyReadyToComputeParam:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	lui	s1,%hi(pOnlineCxt)
	lw	a0,%lo(pOnlineCxt)(s1)
	addi	a0,a0,108
	call	mutex_lock
	lw	a5,%lo(pOnlineCxt)(s1)
	lw	a4,104(a5)
	bne	a4,zero,.L4
	lw	a0,120(a5)
	li	a4,8
	addi	a1,s0,-36
	sw	a4,-36(s0)
	sw	zero,-32(s0)
	sw	zero,-28(s0)
	sw	zero,-24(s0)
	sw	zero,-20(s0)
	call	CdcMessageQueuePostMessage
	lw	a5,%lo(pOnlineCxt)(s1)
	li	a4,1
	sw	a4,104(a5)
	.align	1
.L4:
	lw	a0,%lo(pOnlineCxt)(s1)
	addi	a0,a0,108
	call	mutex_unlock
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	li	a0,0
	addi	sp,sp,48
	jr	ra
	.size	cbSubEnc_notifyReadyToComputeParam, .-cbSubEnc_notifyReadyToComputeParam
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cedarc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: no inputbuffer break!\n"
	.text
	.align	1
	.type	flushInputBuffer, @function
flushInputBuffer:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	sw	s4,24(sp)
	li	s1,4096
	add	s3,a0,s1
	lw	a5,-1420(s3)
	sw	zero,-40(s0)
	sw	zero,-36(s0)
	mv	s2,a0
	bne	a5,zero,.L8
	addi	s1,s1,-1352
	add	s1,a0,s1
	li	s4,11
	.align	1
.L11:
	lw	a0,-1480(s3)
	call	VencFbmGetValidBufferNum
	beq	a0,zero,.L8
	lw	a0,-1480(s3)
	mv	a1,s1
	call	VencFbmRequestValidBuffer
	beq	a0,zero,.L9
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L8
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC1)
	lw	a1,20(a5)
	li	a4,682
	addi	a3,a3,%lo(.LANCHOR0)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC1)
	call	printk
	.align	1
.L8:
	li	a5,4096
	add	s2,s2,a5
	lw	a0,-1480(s2)
	call	VencFbmReset
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L9:
	lw	a0,-1480(s3)
	mv	a1,s1
	call	VencFbmReturnValidBuffer
	lw	a5,-776(s3)
	lw	a4,4(a5)
	beq	a4,zero,.L11
	sw	s1,-36(s0)
	lw	a1,-772(s3)
	lw	a5,4(a5)
	addi	a2,s0,-40
	mv	a0,s2
	sw	s4,-40(s0)
	jalr	a5
	j	.L11
	.size	flushInputBuffer, .-flushInputBuffer
	.section	.rodata.str1.4
	.align	2
.LC2:
	.string	"cb6c372d494ef3a6dca58883d89588db95f9f555"
	.align	2
.LC3:
	.string	"tina-v821-dev-v2.0"
	.align	2
.LC4:
	.string	"ipc-v821-tina-v1.1"
	.align	2
.LC5:
	.ascii	"%s: %"
	.string	"s <%s:%u>: \n>>>>>>>>>>>>>>>>>>>>>>>>>>>>> Cedar Codec <<<<<<<<<<<<<<<<<<<<<<<<<<<<\ntag   : %s\nbranch: %s\ncommit: %s\ndate  : %s\nauthor: %s\nchange-id : %s\nrelease_author : %s\npatch : %s\n----------------------------------------------------------------------\n\n"
	.align	2
.LC6:
	.string	""
	.align	2
.LC7:
	.string	"zhangyuanjing"
	.align	2
.LC8:
	.string	"Ib9c984697952cbd9da4f6a72f2c2e784e9673d2a"
	.align	2
.LC9:
	.string	"2025-09-16 13:09:00 +0800"
	.section	.text.unlikely,"ax",@progbits
	.align	1
	.type	LogVersionInfo.part.0, @function
LogVersionInfo.part.0:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	lui	a5,%hi(.LC6)
	addi	a5,a5,%lo(.LC6)
	sw	a5,16(sp)
	lui	a5,%hi(.LC7)
	addi	a5,a5,%lo(.LC7)
	sw	a5,12(sp)
	sw	a5,4(sp)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a4,%hi(.LC8)
	lui	a5,%hi(.LC9)
	addi	a4,a4,%lo(.LC8)
	addi	a5,a5,%lo(.LC9)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a4,8(sp)
	sw	a5,0(sp)
	lui	a7,%hi(.LC2)
	lw	a1,12(a1)
	lui	a6,%hi(.LC3)
	lui	a5,%hi(.LC4)
	lui	a3,%hi(.LANCHOR0+20)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC5)
	addi	a7,a7,%lo(.LC2)
	addi	a6,a6,%lo(.LC3)
	addi	a5,a5,%lo(.LC4)
	li	a4,33
	addi	a3,a3,%lo(.LANCHOR0+20)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC5)
	call	printk
	lw	ra,44(sp)
	lw	s0,40(sp)
	addi	sp,sp,48
	jr	ra
	.size	LogVersionInfo.part.0, .-LogVersionInfo.part.0
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"%s: %s <%s:%u>: the venc_ctx->pCallbacks->InputBufferDone is null\n"
	.text
	.align	1
	.type	cbVcs_inputBufferDone, @function
cbVcs_inputBufferDone:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	li	a5,4096
	add	a5,a0,a5
	lw	a4,-776(a5)
	sw	zero,-24(s0)
	sw	zero,-20(s0)
	beq	a4,zero,.L20
	lw	a3,4(a4)
	beq	a3,zero,.L20
	sw	a2,-20(s0)
	sw	a1,-24(s0)
	lw	a4,4(a4)
	lw	a1,-772(a5)
	addi	a2,s0,-24
	li	s1,0
	jalr	a4
	.align	1
.L19:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L20:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	li	s1,-1
	bgtu	a4,a5,.L19
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a5)
	lui	a3,%hi(.LANCHOR0+36)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC10)
	li	a4,733
	addi	a3,a3,%lo(.LANCHOR0+36)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC10)
	call	printk
	j	.L19
	.size	cbVcs_inputBufferDone, .-cbVcs_inputBufferDone
	.align	1
	.type	kmalloc_array.constprop.0, @function
kmalloc_array.constprop.0:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a1,4096
	addi	a1,a1,-576
	call	__kmalloc
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	kmalloc_array.constprop.0, .-kmalloc_array.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC12:
	.string	"********* cmd = %d, wait reply start"
	.align	2
.LC13:
	.string	"\n"
	.align	2
.LC14:
	.string	"********* cmd = %d, wait reply finish"
	.text
	.align	1
	.type	postMessgaeAndWait.constprop.0.isra.0, @function
postMessgaeAndWait.constprop.0.isra.0:
	addi	sp,sp,-64
	sw	s1,52(sp)
	li	s1,12
	mul	s1,a1,s1
	li	a5,4096
	sw	s0,56(sp)
	sw	s2,48(sp)
	addi	s0,sp,64
	addi	a4,a5,-892
	sw	ra,60(sp)
	sw	s3,44(sp)
	add	s1,s1,a4
	add	s1,a0,s1
	sw	a0,-44(s0)
	add	a0,a0,a5
	lw	a5,-1424(a0)
	sw	a1,-52(s0)
	sw	s1,-48(s0)
	sw	a2,-40(s0)
	sw	zero,-36(s0)
	mv	s2,a1
	bne	a5,zero,.L33
	lw	a0,-896(a0)
	addi	a1,s0,-52
	.align	1
.L38:
	call	CdcMessageQueuePostMessage
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a4,2
	mv	s3,a5
	bgtu	a3,a4,.L35
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+60)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	li	a4,259
	addi	a3,a3,%lo(.LANCHOR0+60)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC12)
	addi	a0,a0,%lo(.LC12)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L35:
	li	a1,-1
	li	a2,-1
	mv	a0,s1
	call	CdcSemTimedWait
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	bgtu	a4,a5,.L32
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+60)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	li	a4,261
	addi	a3,a3,%lo(.LANCHOR0+60)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC14)
	addi	a0,a0,%lo(.LC14)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L32:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L33:
	lui	a5,%hi(pOnlineCxt)
	lw	a5,%lo(pOnlineCxt)(a5)
	addi	a1,s0,-52
	lw	a0,120(a5)
	j	.L38
	.size	postMessgaeAndWait.constprop.0.isra.0, .-postMessgaeAndWait.constprop.0.isra.0
	.section	.rodata.str1.4
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: SetVeSuspend\n"
	.text
	.align	1
	.globl	SetVeSuspend
	.type	SetVeSuspend, @function
SetVeSuspend:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	sw	s2,0(sp)
	lui	a5,%hi(pOnlineCxt)
	lw	a4,%lo(pOnlineCxt)(a5)
	li	s1,-1
	beq	a4,zero,.L39
	mv	s2,a5
	li	s1,0
	sw	zero,132(a4)
	.align	1
.L42:
	lw	a5,%lo(pOnlineCxt)(s2)
	lea.w	a5,a5,s1
	lw	a0,0(a5)
	beq	a0,zero,.L41
	li	a2,0
	li	a1,2
	call	postMessgaeAndWait.constprop.0.isra.0
	.align	1
.L41:
	addi	s1,s1,1
	bnec	s1,16,.L42
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	li	s1,0
	bgtu	a4,a5,.L39
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+80)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC15)
	lw	a1,12(a5)
	li	a4,1379
	addi	a3,a3,%lo(.LANCHOR0+80)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC15)
	call	printk
	.align	1
.L39:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	SetVeSuspend, .-SetVeSuspend
	.section	.rodata.str1.4
	.align	2
.LC16:
	.string	"%s: %s <%s:%u>: SetVeResume\n"
	.text
	.align	1
	.globl	SetVeResume
	.type	SetVeResume, @function
SetVeResume:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	sw	s2,0(sp)
	lui	a5,%hi(pOnlineCxt)
	lw	a4,%lo(pOnlineCxt)(a5)
	li	s1,-1
	beq	a4,zero,.L50
	mv	s2,a5
	li	s1,0
	li	a5,1
	sw	a5,132(a4)
	.align	1
.L53:
	lw	a5,%lo(pOnlineCxt)(s2)
	lea.w	a5,a5,s1
	lw	a0,0(a5)
	beq	a0,zero,.L52
	li	a2,0
	li	a1,1
	call	postMessgaeAndWait.constprop.0.isra.0
	.align	1
.L52:
	addi	s1,s1,1
	bnec	s1,16,.L53
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	li	s1,0
	bgtu	a4,a5,.L50
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+96)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC16)
	lw	a1,12(a5)
	li	a4,1396
	addi	a3,a3,%lo(.LANCHOR0+96)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC16)
	call	printk
	.align	1
.L50:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s2,0(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	SetVeResume, .-SetVeResume
	.section	.rodata.str1.4
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: \033[40;31mflush output buffer failed as caller not return all output buffer to vencoder, nOutputUnReturnNum = %d\033[0m\n"
	.text
	.align	1
	.type	doFlush.isra.0, @function
doFlush.isra.0:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	sw	s2,0(sp)
	bne	a1,zero,.L62
	call	flushInputBuffer
	.align	1
.L61:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L62:
	mv	s1,a0
	bnec	a1,1,.L64
	li	s2,4096
	add	s1,a0,s2
	lw	a5,-1488(s1)
	lw	a0,-1484(s1)
	lw	a5,48(a5)
	jalr	a5
	mv	a5,a0
	bne	a0,zero,.L65
	.align	1
.L70:
	lw	a5,-1488(s1)
	lw	a0,-1484(s1)
	lw	a5,44(a5)
	jalr	a5
	j	.L61
	.align	1
.L65:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L61
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a4,s2,-1794
	.align	1
.L71:
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a1)
	lui	a3,%hi(__FUNCTION__.6)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC17)
	addi	a3,a3,%lo(__FUNCTION__.6)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC17)
	call	printk
	j	.L61
	.align	1
.L64:
	bnec	a1,2,.L61
	li	s2,4096
	call	flushInputBuffer
	add	s1,s1,s2
	lw	a5,-1488(s1)
	lw	a0,-1484(s1)
	lw	a5,48(a5)
	jalr	a5
	mv	a5,a0
	beq	a0,zero,.L70
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L61
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a4,s2,-1778
	j	.L71
	.size	doFlush.isra.0, .-doFlush.isra.0
	.align	1
	.type	doReset.isra.0, @function
doReset.isra.0:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	s1,4096
	add	s1,a0,s1
	lw	a0,-1480(s1)
	call	VencFbmReset
	bne	a0,zero,.L72
	lw	a5,-1488(s1)
	lw	a0,-1484(s1)
	lw	a5,44(a5)
	jalr	a5
	.align	1
.L72:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	doReset.isra.0, .-doReset.isra.0
	.globl	__floatdisf
	.globl	__divsf3
	.globl	__extendsfdf2
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>:  hardware_speed = %0.2f fps, real_speed = %0.2f fps, maxTime = %0.2f ms, minTime = %0.2f ms\n"
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC18:
	.word	1232348160
	.align	2
.LC20:
	.word	1148846080
	.text
	.align	1
	.type	updateSpeedInfo.isra.0, @function
updateSpeedInfo.isra.0:
	addi	sp,sp,-96
	sw	ra,92(sp)
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s3,76(sp)
	sw	s2,80(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	addi	s0,sp,96
	li	s3,4096
	add	s3,a0,s3
	lw	a5,-928(s3)
	lw	a3,-924(s3)
	addi	a4,a5,1
	sltu	a5,a4,a5
	add	a5,a5,a3
	sw	a4,-928(s3)
	sw	a5,-924(s3)
	mv	s1,a0
	call	getCurrentTime
	sw	a0,-960(s3)
	sw	a1,-956(s3)
	call	getCurrentTime
	lw	a2,-960(s3)
	lw	a4,-968(s3)
	lw	a5,-956(s3)
	mv	a3,a1
	sw	a1,-940(s3)
	lw	a1,-964(s3)
	sub	a4,a2,a4
	lw	a6,-936(s3)
	sgtu	a2,a4,a2
	sub	a5,a5,a1
	lw	a1,-932(s3)
	sub	a5,a5,a2
	add	a6,a4,a6
	sltu	a2,a6,a4
	add	a1,a5,a1
	add	a1,a2,a1
	lw	a7,-916(s3)
	sw	a0,-944(s3)
	sw	a6,-936(s3)
	sw	a1,-932(s3)
	lw	a2,-920(s3)
	bgt	a5,a7,.L76
	bne	a5,a7,.L85
	bgtu	a4,a2,.L76
	.align	1
.L85:
	or	a2,a2,a7
	bne	a2,zero,.L78
	.align	1
.L76:
	li	a2,4096
	add	a2,s1,a2
	sw	a4,-920(a2)
	sw	a5,-916(a2)
	.align	1
.L78:
	li	a7,4096
	add	a7,s1,a7
	lw	a2,-912(a7)
	lw	a7,-908(a7)
	bgt	a7,a5,.L79
	bne	a7,a5,.L86
	bgtu	a2,a4,.L79
	.align	1
.L86:
	or	a2,a2,a7
	bne	a2,zero,.L81
	.align	1
.L79:
	li	a2,4096
	add	a2,s1,a2
	sw	a4,-912(a2)
	sw	a5,-908(a2)
	.align	1
.L81:
	li	a5,4096
	add	a5,s1,a5
	lw	s3,-952(a5)
	lw	s2,-948(a5)
	sub	s3,a0,s3
	sgtu	a0,s3,a0
	sub	a3,a3,s2
	sub	s2,a3,a0
	bgt	s2,zero,.L87
	bne	s2,zero,.L75
	li	a5,999424
	addi	a5,a5,576
	bleu	s3,a5,.L75
	.align	1
.L87:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	bgtu	a4,a5,.L84
	li	s4,4096
	add	s4,s1,s4
	lw	s6,-928(s4)
	lw	s7,-924(s4)
	mv	a0,a6
	mv	a2,s6
	mv	a3,s7
	call	__divdi3
	lui	s5,%hi(.LC18)
	call	__floatdisf
	mv	a1,a0
	lw	a0,%lo(.LC18)(s5)
	call	__divsf3
	call	__extendsfdf2
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	sw	a0,-56(s0)
	sw	a1,-52(s0)
	lw	a0,-912(s4)
	lw	a1,-908(s4)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	s9,12(a5)
	lui	s8,%hi(.LC20)
	call	__floatdisf
	lw	a1,%lo(.LC20)(s8)
	call	__divsf3
	call	__extendsfdf2
	sw	a0,16(sp)
	sw	a1,20(sp)
	lw	a1,-916(s4)
	lw	a0,-920(s4)
	lui	s10,%hi(.LANCHOR0+108)
	call	__floatdisf
	lw	a1,%lo(.LC20)(s8)
	call	__divsf3
	call	__extendsfdf2
	mv	a2,s6
	mv	a3,s7
	sw	a0,8(sp)
	sw	a1,12(sp)
	mv	a0,s3
	mv	a1,s2
	call	__divdi3
	call	__floatdisf
	mv	a1,a0
	lw	a0,%lo(.LC18)(s5)
	call	__divsf3
	call	__extendsfdf2
	lui	a2,%hi(.LC0)
	sw	a0,0(sp)
	lw	a6,-56(s0)
	lui	a0,%hi(.LC19)
	lw	a7,-52(s0)
	sw	a1,4(sp)
	li	a4,328
	addi	a3,s10,%lo(.LANCHOR0+108)
	addi	a2,a2,%lo(.LC0)
	mv	a1,s9
	addi	a0,a0,%lo(.LC19)
	call	printk
	.align	1
.L84:
	li	a0,4096
	add	a0,s1,a0
	li	a3,0
	li	a4,0
	sw	a3,-968(a0)
	sw	a4,-964(a0)
	sw	a3,-960(a0)
	sw	a4,-956(a0)
	sw	a3,-952(a0)
	sw	a4,-948(a0)
	sw	a3,-944(a0)
	sw	a4,-940(a0)
	sw	a3,-936(a0)
	sw	a4,-932(a0)
	sw	a3,-928(a0)
	sw	a4,-924(a0)
	sw	a3,-920(a0)
	sw	a4,-916(a0)
	sw	a3,-912(a0)
	sw	a4,-908(a0)
	.align	1
.L75:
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
	lw	s10,48(sp)
	addi	sp,sp,96
	jr	ra
	.size	updateSpeedInfo.isra.0, .-updateSpeedInfo.isra.0
	.align	1
	.globl	CdcGetConfigParamterInt
	.type	CdcGetConfigParamterInt, @function
CdcGetConfigParamterInt:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcGetConfigParamterInt, .-CdcGetConfigParamterInt
	.align	1
	.globl	VEncoderRegister
	.type	VEncoderRegister, @function
VEncoderRegister:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VEncoderRegister, .-VEncoderRegister
	.align	1
	.globl	CdcGetConfigParamterString
	.type	CdcGetConfigParamterString, @function
CdcGetConfigParamterString:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	CdcGetConfigParamterString, .-CdcGetConfigParamterString
	.align	1
	.globl	CdcGetSpecifyFilePathLogLevel
	.type	CdcGetSpecifyFilePathLogLevel, @function
CdcGetSpecifyFilePathLogLevel:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	s0,12(sp)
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
	sw	s5,68(sp)
	sw	s6,64(sp)
	addi	s0,sp,96
	sw	ra,92(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s7,60(sp)
	lui	s5,%hi(gVencoderRegCnt)
	lw	a4,%lo(gVencoderRegCnt)(s5)
	li	a5,-1
	mv	s6,a0
	bne	a4,a5,.L98
	sw	zero,%lo(gVencoderRegCnt)(s5)
	.align	1
.L98:
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	s1,3
	bgtu	a5,s1,.L100
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a1)
	lui	a3,%hi(.LANCHOR0+124)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC21)
	li	a5,3
	li	a4,824
	addi	a3,a3,%lo(.LANCHOR0+124)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC21)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a5,s1,.L100
	call	LogVersionInfo.part.0
	.align	1
.L100:
	li	s3,4096
	addi	a0,s3,-744
	call	vmalloc
	mv	s1,a0
	bne	a0,zero,.L102
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L97
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+124)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC22)
	lw	a1,24(a5)
	li	a4,838
	addi	a3,a3,%lo(.LANCHOR0+124)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC22)
	call	printk
	.align	1
.L97:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	mv	a0,s1
	lw	s1,84(sp)
	addi	sp,sp,96
	jr	ra
	.align	1
.L102:
	addi	a2,s3,-744
	li	a1,0
	call	memset
	addi	a0,s3,-816
	add	s4,s1,s3
	add	a0,s1,a0
	sw	s6,-1000(s4)
	call	kernel_mutex_init
	beq	a0,zero,.L104
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L133
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,849
	.align	1
.L135:
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+124)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC23)
	lw	a1,24(a5)
	addi	a3,a3,%lo(.LANCHOR0+124)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC23)
	.align	1
.L134:
	call	printk
	j	.L133
	.align	1
.L104:
	addi	a0,s3,-800
	add	a0,s1,a0
	call	kernel_mutex_init
	beq	a0,zero,.L106
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L133
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,855
	j	.L135
	.align	1
.L106:
	addi	a0,s3,-1504
	add	a0,s1,a0
	call	kernel_mutex_init
	beq	a0,zero,.L108
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L133
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,861
	j	.L135
	.align	1
.L108:
	call	GetVeOpsS
	sw	a0,-984(s4)
	mv	s7,a0
	bne	a0,zero,.L110
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L133
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+124)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC24)
	lw	a1,24(a1)
	li	a5,0
	li	a4,870
	addi	a3,a3,%lo(.LANCHOR0+124)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC24)
	call	printk
	.align	1
.L133:
	mv	a0,s1
	call	kfree
	li	s1,0
	j	.L97
	.align	1
.L110:
	li	a2,36
	li	a1,0
	addi	a0,s0,-84
	call	memset
	li	a5,1
	sw	a5,-80(s0)
	sw	s6,-76(s0)
	lw	a5,0(s7)
	addi	a0,s0,-84
	jalr	a5
	sw	a0,-980(s4)
	bne	a0,zero,.L112
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L113
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+124)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC25)
	lw	a1,24(a5)
	li	a4,886
	addi	a3,a3,%lo(.LANCHOR0+124)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC25)
	call	printk
	.align	1
.L113:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-984(a5)
	lw	a0,-980(a5)
	lw	a4,4(a4)
	jalr	a4
	j	.L133
	.align	1
.L112:
	lw	a5,-984(s4)
	li	a1,0
	lw	a5,44(a5)
	jalr	a5
	lw	a5,-984(s4)
	lw	a0,-980(s4)
	lw	a5,40(a5)
	jalr	a5
	bfoz	a0,a0,23,0
	sw	a0,-996(s4)
	bne	s6,zero,.L114
	addi	s3,s3,1799
	bleu	a0,s3,.L114
	li	s6,2
	.align	1
.L114:
	lui	a5,%hi(kmalloc_caches)
	addi	a5,a5,%lo(kmalloc_caches)
	li	s3,4096
	lw	a0,28(a5)
	addi	a1,s3,-832
	call	kmem_cache_alloc
	add	s4,s1,s3
	mv	s7,a0
	bne	a0,zero,.L115
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	sw	zero,-1488(s4)
	bgtu	a4,a5,.L133
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+124)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC26)
	lw	a1,24(a5)
	li	a4,905
	addi	a3,a3,%lo(.LANCHOR0+124)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC26)
	j	.L134
	.align	1
.L115:
	lui	a5,%hi(.LANCHOR1)
	addi	a5,a5,%lo(.LANCHOR1)
	lea.w	s6,a5,s6
	lw	a1,0(s6)
	li	a2,76
	call	memcpy
	sw	s7,-1488(s4)
	call	MemAdapterGetOpsS
	sw	a0,-988(s4)
	bne	a0,zero,.L131
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L133
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+124)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC27)
	lw	a1,24(a5)
	li	a4,913
	addi	a3,a3,%lo(.LANCHOR0+124)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC27)
	j	.L134
	.align	1
.L131:
	call	EncAdapterInitializeMem
	beq	a0,zero,.L121
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L133
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+124)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC28)
	lw	a1,24(a5)
	li	a4,920
	addi	a3,a3,%lo(.LANCHOR0+124)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC28)
	j	.L134
	.align	1
.L121:
	addi	a5,s4,-1024
	lw	a4,40(a5)
	addi	a0,s3,-1476
	sw	a4,-1440(s4)
	lw	a4,44(a5)
	add	a0,s1,a0
	sw	a4,-1436(s4)
	lw	a4,36(a5)
	sw	a4,-1444(s4)
	lw	a4,-1488(s4)
	lw	a1,28(a5)
	lw	a4,4(a4)
	jalr	a4
	sw	a0,-1484(s4)
	bne	a0,zero,.L123
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,3
	bgtu	a4,a5,.L124
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+124)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC29)
	lw	a1,12(a5)
	li	a4,933
	addi	a3,a3,%lo(.LANCHOR0+124)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC29)
	call	printk
	.align	1
.L124:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-1488(a5)
	beq	a0,zero,.L125
	call	kfree
	.align	1
.L125:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1488(a5)
	j	.L133
	.align	1
.L123:
	lui	a1,%hi(.LC30)
	addi	a1,a1,%lo(.LC30)
	li	a0,16
	call	CdcMessageQueueCreate
	addi	a5,s3,-888
	addi	s3,s3,-816
	add	a5,s1,a5
	add	s3,s1,s3
	sw	a0,-896(s4)
	.align	1
.L126:
	sw	zero,-4(a5)
	sw	a5,0(a5)
	sw	a5,4(a5)
	addi	a5,a5,12
	bne	a5,s3,.L126
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-900(a5)
	lw	a5,%lo(gVencoderRegCnt)(s5)
	addi	a5,a5,1
	sw	a5,%lo(gVencoderRegCnt)(s5)
	j	.L97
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
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	bne	a0,zero,.L137
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L136
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+136)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC31)
	lw	a1,24(a5)
	li	a4,964
	addi	a3,a3,%lo(.LANCHOR0+136)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC31)
	call	printk
	.align	1
.L136:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L137:
	li	s2,4096
	add	s2,a0,s2
	lw	a5,-900(s2)
	mv	s1,a0
	beq	a5,zero,.L139
	lw	a5,-1424(s2)
	bne	a5,zero,.L140
	li	a2,0
	li	a1,5
	call	postMessgaeAndWait.constprop.0.isra.0
	lw	a0,-904(s2)
	call	kthread_stop
	.align	1
.L141:
	li	s3,4096
	add	s2,s1,s3
	lw	a5,-1488(s2)
	lw	a0,-1484(s2)
	lw	a5,12(a5)
	jalr	a5
	lw	a4,-996(s2)
	addi	a5,s3,1593
	bne	a4,a5,.L151
	lw	a5,-1440(s2)
	lw	a3,-1464(s2)
	addi	a4,s3,-257
	lw	a0,-1436(s2)
	lw	a5,88(a5)
	bgtu	a3,a4,.L152
	lw	a4,-1460(s2)
	addi	s3,s3,-1937
	bleu	a4,s3,.L153
	.align	1
.L152:
	li	a1,1
	jalr	a5
	.align	1
.L151:
	mv	a0,s1
	li	s2,4096
	add	s2,s1,s2
	call	flushInputBuffer
	lw	a0,-1480(s2)
	beq	a0,zero,.L155
	call	VencFbmDestroy
	sw	zero,-1480(s2)
	.align	1
.L155:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-900(a5)
	.align	1
.L139:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-896(a5)
	beq	a0,zero,.L156
	call	CdcMessageQueueDestroy
	.align	1
.L156:
	lw	a0,8(s1)
	beq	a0,zero,.L157
	call	vfree
	sw	zero,8(s1)
	.align	1
.L157:
	li	s2,4096
	add	s2,s1,s2
	lw	a5,-1488(s2)
	beq	a5,zero,.L158
	lw	a0,-1484(s2)
	lw	a5,16(a5)
	jalr	a5
	lw	a0,-1488(s2)
	beq	a0,zero,.L159
	call	kfree
	.align	1
.L159:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1488(a5)
	sw	zero,-1484(a5)
	.align	1
.L158:
	li	s2,4096
	add	s2,s1,s2
	lw	a0,-988(s2)
	call	EncAdpaterRelease
	lw	a5,-984(s2)
	beq	a5,zero,.L160
	lw	a4,-1420(s2)
	beq	a4,zero,.L161
	lw	a5,136(a5)
	lw	a0,-980(s2)
	li	a1,0
	jalr	a5
	.align	1
.L161:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-984(a5)
	lw	a0,-980(a5)
	lw	a4,4(a4)
	jalr	a4
	.align	1
.L160:
	lui	a4,%hi(gVencoderRegCnt)
	lw	a5,%lo(gVencoderRegCnt)(a4)
	mv	a0,s1
	addi	a5,a5,-1
	sw	a5,%lo(gVencoderRegCnt)(a4)
	call	vfree
	j	.L136
	.align	1
.L140:
	lui	a0,%hi(.LANCHOR1+20)
	addi	a0,a0,%lo(.LANCHOR1+20)
	lui	s2,%hi(pOnlineCxt)
	call	mutex_lock
	lw	a5,%lo(pOnlineCxt)(s2)
	lui	s4,%hi(.LANCHOR1+20)
	beq	a5,zero,.L143
	li	a2,0
	li	a1,5
	mv	a0,s1
	call	postMessgaeAndWait.constprop.0.isra.0
	lw	a4,%lo(pOnlineCxt)(s2)
	li	s3,0
	addi	a5,a4,64
	.align	1
.L145:
	lw	a3,0(a4)
	beq	a3,zero,.L144
	addi	s3,s3,1
	.align	1
.L144:
	addi	a4,a4,4
	bne	a5,a4,.L145
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	bgtu	a4,a5,.L146
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+136)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC32)
	lw	a1,12(a1)
	mv	a5,s3
	li	a4,992
	addi	a3,a3,%lo(.LANCHOR0+136)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L146:
	bne	s3,zero,.L143
	lw	a5,%lo(pOnlineCxt)(s2)
	lw	a0,64(a5)
	call	kthread_stop
	lw	a5,%lo(pOnlineCxt)(s2)
	lw	a0,120(a5)
	beq	a0,zero,.L148
	call	CdcMessageQueueDestroy
	.align	1
.L148:
	lw	a0,%lo(pOnlineCxt)(s2)
	beq	a0,zero,.L149
	call	kfree
	.align	1
.L149:
	sw	zero,%lo(pOnlineCxt)(s2)
	.align	1
.L143:
	addi	a0,s4,%lo(.LANCHOR1+20)
	call	mutex_unlock
	j	.L141
	.align	1
.L153:
	li	a1,0
	jalr	a5
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,3
	bgtu	a4,a5,.L151
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a5)
	lui	a3,%hi(.LANCHOR0+136)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC33)
	li	a4,1022
	addi	a3,a3,%lo(.LANCHOR0+136)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC33)
	call	printk
	j	.L151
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
	.string	"%s: %s <%s:%u>: bOnlineMode = %d, bOnlineChannel = %d, sensorId = %d, bkId = %d\n"
	.align	2
.LC37:
	.string	"%s: %s <%s:%u>: lbc2.5 = %d, 2.0 = %d, 1.5 = %d, format = %d\n"
	.align	2
.LC38:
	.string	"%s: %s <%s:%u>: \033[40;31mvenc_ctx->pFBM == NULL\033[0m\n"
	.align	2
.LC39:
	.string	"%s: %s <%s:%u>: VeInitEncoderPerformance\n"
	.align	2
.LC40:
	.string	"%s: %s <%s:%u>: \033[40;31mvenc_init_fail\033[0m\n"
	.align	2
.LC41:
	.string	"%s: %s <%s:%u>: \033[40;31mthe venc_ctx->pVEncDevice->SetCallback is null, please implement it\033[0m\n"
	.align	2
.LC42:
	.string	"%s: %s <%s:%u>: \033[40;31mthe venc_ctx->pVcS is null\033[0m\n"
	.align	2
.LC43:
	.string	"%s: %s <%s:%u>: \033[40;31mCALLOC failed, size = %d\033[0m\n"
	.align	2
.LC44:
	.string	"vencOn_thread"
	.align	2
.LC45:
	.string	"%s: %s <%s:%u>: pOnlineCxt[%d] nValidChannelNum(%d) nOnlineChannelIndex(%d)\n"
	.align	2
.LC46:
	.string	"%s: %s <%s:%u>: \033[40;31mcannot find empty pVencCxt: %d\033[0m\n"
	.align	2
.LC47:
	.string	"%s: %s <%s:%u>: pOnlineCxt->eOnlineBufNum = %d\n"
	.align	2
.LC48:
	.string	"OnlineVenc"
	.align	2
.LC49:
	.string	"OfflineVencChn"
	.text
	.align	1
	.globl	VencInit
	.type	VencInit, @function
VencInit:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s4,40(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	beq	a0,zero,.L198
	mv	s1,a1
	beq	a1,zero,.L198
	li	a5,4096
	add	a5,a0,a5
	lw	s6,-992(a5)
	mv	s2,a0
	beq	s6,zero,.L199
	.align	1
.L198:
	li	a5,6
	li	s5,8
	bgtu	a4,a5,.L197
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC34)
	lw	a1,24(a5)
	li	a4,1088
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC34)
	.align	1
.L269:
	call	printk
	j	.L197
	.align	1
.L199:
	lw	a5,-900(a5)
	beq	a5,zero,.L201
	li	a3,5
	bleu	a4,a3,.L202
	.align	1
.L270:
	li	s5,-1
	.align	1
.L197:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	mv	a0,s5
	lw	s5,36(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L202:
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC35)
	lw	a1,20(a1)
	li	a4,1093
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC35)
	.align	1
.L271:
	call	printk
	j	.L270
	.align	1
.L201:
	li	s7,3
	bgtu	a4,s7,.L204
	lw	a5,72(a1)
	lui	s3,%hi(CDC_LOG_LEVEL_NAME)
	addi	s3,s3,%lo(CDC_LOG_LEVEL_NAME)
	sw	a5,0(sp)
	lui	a3,%hi(.LANCHOR0+148)
	lw	a5,52(a1)
	lw	a7,68(a1)
	lw	a6,56(a1)
	lui	s5,%hi(.LC0)
	lw	a1,12(s3)
	lui	a0,%hi(.LC36)
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,s5,%lo(.LC0)
	li	a4,1097
	addi	a0,a0,%lo(.LC36)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	lui	a2,%hi(.LANCHOR0+148)
	addi	a3,a2,%lo(.LANCHOR0+148)
	bgtu	a5,s7,.L204
	lw	a5,24(s1)
	lui	a0,%hi(.LC37)
	sw	a5,0(sp)
	lbu	a7,45(s1)
	lbu	a6,46(s1)
	lbu	a5,47(s1)
	lw	a1,12(s3)
	li	a4,1100
	addi	a2,s5,%lo(.LC0)
	addi	a0,a0,%lo(.LC37)
	call	printk
	.align	1
.L204:
	li	s3,4096
	add	s5,s2,s3
	addi	a5,s5,-1024
	lw	a1,36(a5)
	li	a0,32
	sw	a1,32(s1)
	lw	a4,40(a5)
	sw	a4,36(s1)
	lw	a3,44(a5)
	sw	a3,40(s1)
	lw	a2,40(a5)
	call	VencFbmCreate
	sw	a0,-1480(s5)
	bne	a0,zero,.L206
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	s5,6
	bgtu	a5,s5,.L197
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC38)
	lw	a1,24(a5)
	li	a4,1114
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC38)
	j	.L269
	.align	1
.L206:
	lw	a4,-996(s5)
	addi	a5,s3,1593
	bne	a4,a5,.L208
	lw	a5,36(s1)
	lw	a3,12(s1)
	addi	a4,s3,-257
	lw	a0,40(s1)
	lw	a5,84(a5)
	bgtu	a3,a4,.L209
	lw	a4,16(s1)
	addi	s3,s3,-1937
	bleu	a4,s3,.L210
	.align	1
.L209:
	li	a1,1
	jalr	a5
	.align	1
.L208:
	li	s3,4096
	addi	a4,s3,-1476
	add	a4,s2,a4
	li	a2,112
	mv	a1,s1
	mv	a0,a4
	call	memcpy
	add	s3,s2,s3
	addi	a3,s3,-1024
	li	s7,1
	sw	s7,-1392(s3)
	lw	a2,40(a3)
	addi	a5,s3,-1536
	sw	a2,96(a5)
	lw	a3,44(a3)
	mv	a1,a0
	sw	a3,100(a5)
	lw	a3,48(a5)
	lw	a0,52(a5)
	lw	a3,8(a3)
	jalr	a3
	mv	s5,a0
	bne	a0,zero,.L212
	sw	s7,-992(s3)
	.align	1
.L213:
	li	a1,4096
	lui	a4,%hi(cbSubEnc_notifyReadyToComputeParam)
	add	a5,s2,a1
	addi	a4,a4,%lo(cbSubEnc_notifyReadyToComputeParam)
	sw	a4,-764(a5)
	lw	a4,-1488(a5)
	lw	a4,56(a4)
	beq	a4,zero,.L214
	addi	a1,a1,-764
	lw	a0,-1484(a5)
	mv	a2,s2
	add	a1,s2,a1
	jalr	a4
	.align	1
.L215:
	li	s3,4096
	add	s3,s2,s3
	lw	a5,-1488(s3)
	lw	a0,-1484(s3)
	lw	a5,60(a5)
	jalr	a5
	sw	a0,-752(s3)
	bne	a0,zero,.L216
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L216
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC42)
	lw	a1,24(a5)
	li	a4,1162
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC42)
	call	printk
	.align	1
.L216:
	li	a1,4096
	lui	a5,%hi(cbVcs_inputBufferDone)
	add	s3,s2,a1
	addi	a5,a5,%lo(cbVcs_inputBufferDone)
	sw	a5,-760(s3)
	lw	a0,-752(s3)
	lui	a5,%hi(cbVcs_checkIsReadyToDoEncode)
	addi	a1,a1,-760
	addi	a5,a5,%lo(cbVcs_checkIsReadyToDoEncode)
	mv	a2,s2
	add	a1,s2,a1
	sw	a5,-756(s3)
	call	vcsSetCallbackEnc
	lw	a1,-1480(s3)
	lw	a0,-752(s3)
	call	vcsSetFbm
	lw	a5,-1488(s3)
	lw	a1,-1480(s3)
	lw	a5,64(a5)
	lw	a0,-1484(s3)
	jalr	a5
	lw	a5,52(s1)
	bnec	a5,1,.L217
	lui	a0,%hi(.LANCHOR1+20)
	addi	a0,a0,%lo(.LANCHOR1+20)
	lui	s3,%hi(pOnlineCxt)
	call	mutex_lock
	lw	a5,%lo(pOnlineCxt)(s3)
	lui	s7,%hi(.LANCHOR1+20)
	addi	s7,s7,%lo(.LANCHOR1+20)
	li	s8,0
	bne	a5,zero,.L218
	li	a0,136
	call	kmalloc_array.constprop.0
	sw	a0,%lo(pOnlineCxt)(s3)
	bne	a0,zero,.L219
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L219
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC43)
	lw	a1,24(a1)
	li	a5,136
	li	a4,1181
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC43)
	call	printk
	.align	1
.L219:
	lw	s8,%lo(pOnlineCxt)(s3)
	lui	a1,%hi(.LC44)
	li	a5,-1
	addi	a1,a1,%lo(.LC44)
	li	a0,32
	sw	a5,124(s8)
	sw	zero,128(s8)
	call	CdcMessageQueueCreate
	sw	a0,120(s8)
	lw	a0,%lo(pOnlineCxt)(s3)
	addi	a0,a0,76
	call	kernel_mutex_init
	beq	a0,zero,.L220
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L221
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,1190
	.align	1
.L274:
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC23)
	lw	a1,24(a5)
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC23)
	call	printk
	.align	1
.L221:
	lw	a0,%lo(pOnlineCxt)(s3)
	beq	a0,zero,.L223
	call	kfree
	sw	zero,%lo(pOnlineCxt)(s3)
	.align	1
.L223:
	mv	a0,s7
	call	mutex_unlock
	j	.L270
	.align	1
.L210:
	li	a1,0
	jalr	a5
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,3
	bgtu	a4,a5,.L208
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a5)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC39)
	li	a4,1129
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC39)
	call	printk
	j	.L208
	.align	1
.L212:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L213
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC40)
	li	a4,1150
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC40)
	call	printk
	j	.L213
	.align	1
.L214:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L215
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC41)
	li	a4,1158
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC41)
	call	printk
	j	.L215
	.align	1
.L220:
	lw	a0,%lo(pOnlineCxt)(s3)
	addi	a0,a0,92
	call	kernel_mutex_init
	beq	a0,zero,.L224
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L221
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,1197
	j	.L274
	.align	1
.L224:
	lw	a0,%lo(pOnlineCxt)(s3)
	li	s8,1
	addi	a0,a0,108
	call	kernel_mutex_init
	beq	a0,zero,.L218
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L221
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	a4,1205
	j	.L274
	.align	1
.L218:
	lw	a5,%lo(pOnlineCxt)(s3)
	beq	a5,zero,.L231
	.align	1
.L232:
	lea.w	a4,a5,s6
	lw	a3,0(a4)
	bne	a3,zero,.L229
	sw	s6,4(s2)
	sw	s2,0(a4)
	lw	a6,68(a5)
	li	a4,4096
	addi	a6,a6,1
	add	a4,s2,a4
	sw	a6,68(a5)
	lw	a4,-1420(a4)
	bnec	a4,1,.L230
	sw	s6,124(a5)
	.align	1
.L230:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a4,3
	bgtu	a3,a4,.L231
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a7,124(a5)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC45)
	lw	a1,12(a1)
	mv	a5,s6
	li	a4,1226
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC45)
	call	printk
	.align	1
.L231:
	lw	a5,56(s1)
	beq	a5,zero,.L235
	lw	a5,60(s1)
	bnec	a5,1,.L236
	lw	a4,%lo(pOnlineCxt)(s3)
	sw	a5,128(a4)
	.align	1
.L236:
	lw	a5,60(s1)
	bnec	a5,2,.L235
	lw	a4,%lo(pOnlineCxt)(s3)
	sw	a5,128(a4)
	.align	1
.L235:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,3
	bgtu	a4,a5,.L238
	lw	a5,%lo(pOnlineCxt)(s3)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC47)
	lw	a5,128(a5)
	lw	a1,12(a1)
	li	a4,1245
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC47)
	call	printk
	.align	1
.L238:
	bnec	s8,1,.L239
	lui	a3,%hi(.LC48)
	lui	a0,%hi(OnlineThreadProcess_new)
	addi	a3,a3,%lo(.LC48)
	li	a2,-1
	mv	a1,s2
	addi	a0,a0,%lo(OnlineThreadProcess_new)
	call	kthread_create_on_node
	li	a5,-4096
	mv	s1,a0
	bgtu	a0,a5,.L240
	call	wake_up_process
	.align	1
.L240:
	lw	a5,%lo(pOnlineCxt)(s3)
	sw	s1,64(a5)
	.align	1
.L239:
	mv	a0,s7
	call	mutex_unlock
	.align	1
.L241:
	li	a2,0
	li	a1,0
	mv	a0,s2
	call	postMessgaeAndWait.constprop.0.isra.0
	j	.L197
	.align	1
.L229:
	addi	s6,s6,1
	bnec	s6,16,.L232
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,6
	bgtu	a4,a5,.L270
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+148)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC46)
	lw	a1,24(a1)
	li	a5,16
	li	a4,1233
	addi	a3,a3,%lo(.LANCHOR0+148)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC46)
	j	.L271
	.align	1
.L217:
	lui	a3,%hi(.LC49)
	lui	a0,%hi(OfflineThreadProcess)
	addi	a3,a3,%lo(.LC49)
	li	a2,-1
	mv	a1,s2
	addi	a0,a0,%lo(OfflineThreadProcess)
	call	kthread_create_on_node
	li	a5,-4096
	mv	s1,a0
	bgtu	a0,a5,.L242
	call	wake_up_process
	.align	1
.L242:
	li	a5,4096
	add	a5,s2,a5
	sw	s1,-904(a5)
	j	.L241
	.size	VencInit, .-VencInit
	.section	.rodata.str1.4
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: \033[40;31mVencoderStart, param is NULL\033[0m\n"
	.align	2
.LC51:
	.string	"%s: %s <%s:%u>: Be careful! VeChn[%d] same state\n"
	.align	2
.LC52:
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
	sw	s1,4(sp)
	bne	a0,zero,.L276
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,8
	bgtu	a4,a5,.L275
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+160)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC50)
	lw	a1,24(a5)
	li	a4,1279
	addi	a3,a3,%lo(.LANCHOR0+160)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC50)
	call	printk
	.align	1
.L275:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L276:
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-900(a5)
	bnec	a5,2,.L278
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	li	s1,0
	bgtu	a3,a5,.L275
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a5,4(a0)
	lui	a3,%hi(.LANCHOR0+160)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC51)
	lw	a1,20(a1)
	li	a4,1284
	addi	a3,a3,%lo(.LANCHOR0+160)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC51)
	.align	1
.L284:
	call	printk
	j	.L275
	.align	1
.L278:
	andi	a4,a5,-3
	beqc	a4,1,.L279
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,5
	li	s1,-1
	bgtu	a3,a4,.L275
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+160)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC52)
	lw	a1,20(a1)
	li	a4,1289
	addi	a3,a3,%lo(.LANCHOR0+160)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC52)
	j	.L284
	.align	1
.L279:
	li	a2,0
	li	a1,1
	li	s1,0
	call	postMessgaeAndWait.constprop.0.isra.0
	j	.L275
	.size	VencStart, .-VencStart
	.section	.rodata.str1.4
	.align	2
.LC53:
	.string	"%s: %s <%s:%u>: \033[40;31mVencoderPause, param is NULL\033[0m\n"
	.align	2
.LC54:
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
	sw	s1,4(sp)
	bne	a0,zero,.L286
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,8
	bgtu	a4,a5,.L285
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+172)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC53)
	lw	a1,24(a5)
	li	a4,1304
	addi	a3,a3,%lo(.LANCHOR0+172)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC53)
	call	printk
	.align	1
.L285:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L286:
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-900(a5)
	bnec	a5,3,.L288
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	li	s1,0
	bgtu	a3,a5,.L285
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a5,4(a0)
	lui	a3,%hi(.LANCHOR0+172)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC51)
	lw	a1,20(a1)
	li	a4,1309
	addi	a3,a3,%lo(.LANCHOR0+172)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC51)
	.align	1
.L294:
	call	printk
	j	.L285
	.align	1
.L288:
	beqc	a5,2,.L289
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,5
	li	s1,-1
	bgtu	a3,a4,.L285
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+172)
	lui	a2,%hi(.LC0)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC54)
	lw	a1,20(a1)
	li	a4,1314
	addi	a3,a3,%lo(.LANCHOR0+172)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC54)
	j	.L294
	.align	1
.L289:
	li	a2,0
	li	a1,2
	li	s1,0
	call	postMessgaeAndWait.constprop.0.isra.0
	j	.L285
	.size	VencPause, .-VencPause
	.section	.rodata.str1.4
	.align	2
.LC55:
	.string	"%s: %s <%s:%u>: \033[40;31mVencReset, param is NULL\033[0m\n"
	.align	2
.LC56:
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
	sw	s1,4(sp)
	bne	a0,zero,.L296
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,8
	bgtu	a4,a5,.L295
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+184)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC55)
	lw	a1,24(a5)
	li	a4,1329
	addi	a3,a3,%lo(.LANCHOR0+184)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC55)
	call	printk
	.align	1
.L295:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L296:
	li	a4,4096
	add	a5,a0,a4
	lw	a5,-900(a5)
	li	a4,1
	addi	a3,a5,-2
	bleu	a3,a4,.L298
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,5
	li	s1,-1
	bgtu	a3,a4,.L295
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,20(a1)
	lui	a3,%hi(.LANCHOR0+184)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC56)
	li	a4,1335
	addi	a3,a3,%lo(.LANCHOR0+184)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC56)
	call	printk
	j	.L295
	.align	1
.L298:
	li	a2,0
	li	a1,3
	li	s1,0
	call	postMessgaeAndWait.constprop.0.isra.0
	j	.L295
	.size	VencReset, .-VencReset
	.section	.rodata.str1.4
	.align	2
.LC57:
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
	sw	s1,4(sp)
	bne	a0,zero,.L303
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,8
	bgtu	a4,a5,.L302
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+196)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC55)
	lw	a1,24(a5)
	li	a4,1350
	addi	a3,a3,%lo(.LANCHOR0+196)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC55)
	.align	1
.L309:
	call	printk
	.align	1
.L302:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L303:
	li	a4,4096
	add	a5,a0,a4
	lw	a5,-900(a5)
	bne	a5,zero,.L305
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	li	s1,-1
	bgtu	a4,a5,.L302
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+196)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC57)
	lw	a1,20(a5)
	li	a4,1356
	addi	a3,a3,%lo(.LANCHOR0+196)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC57)
	j	.L309
	.align	1
.L305:
	mv	a2,a1
	li	a1,4
	li	s1,0
	call	postMessgaeAndWait.constprop.0.isra.0
	j	.L302
	.size	VencFlush, .-VencFlush
	.section	.rodata.str1.4
	.align	2
.LC58:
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
	sw	s1,4(sp)
	mv	a5,a1
	bne	a0,zero,.L311
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	li	s1,-1
	bgtu	a3,a4,.L310
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+208)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC58)
	lw	a1,24(a1)
	li	a4,1453
	addi	a3,a3,%lo(.LANCHOR0+208)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC58)
	call	printk
	.align	1
.L310:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L311:
	li	a3,1338
	bne	a1,a3,.L313
	li	a5,4096
	add	a0,a0,a5
	lw	a0,-752(a0)
	mv	a1,a2
	call	vcsDebug_GetRegInfoData
	.align	1
.L316:
	mv	s1,a0
	j	.L310
	.align	1
.L313:
	li	a5,4096
	add	a0,a0,a5
	lw	a5,-1488(a0)
	lw	a0,-1484(a0)
	lw	a5,24(a5)
	jalr	a5
	j	.L316
	.size	VencGetParameter, .-VencGetParameter
	.section	.rodata.str1.4
	.align	2
.LC59:
	.string	"%s: %s <%s:%u>: venc_ctx invailed\n"
	.align	2
.LC60:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC failed, size = %d\033[0m\n"
	.align	2
.LC61:
	.string	"%s: %s <%s:%u>: The encoder has been initialized, Please use this interface before initialization.\n"
	.align	2
.LC62:
	.string	"indexType = %d, gdcIndex = %d"
	.text
	.align	1
	.globl	VencSetParameter
	.type	VencSetParameter, @function
VencSetParameter:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	s6,0(sp)
	bne	a0,zero,.L318
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,4
	li	s1,-1
	bgtu	a4,a5,.L317
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC59)
	lw	a1,16(a5)
	li	a4,1473
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC59)
	.align	1
.L352:
	call	printk
	j	.L317
	.align	1
.L318:
	li	a5,256
	mv	s1,a0
	mv	s3,a1
	mv	s2,a2
	bne	a1,a5,.L320
	lw	a4,88(a2)
	.align	1
.L351:
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-788(a5)
	.align	1
.L321:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L337
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	li	a4,1520
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC62)
	addi	a0,a0,%lo(.LC62)
	li	a2,1297
	mv	a1,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L337:
	li	a5,4096
	add	s1,s1,a5
	lw	a5,-1488(s1)
	lw	a0,-1484(s1)
	lw	a5,28(a5)
	mv	a2,s2
	mv	a1,s3
	jalr	a5
	j	.L353
	.align	1
.L320:
	li	a5,768
	bne	a1,a5,.L322
	lw	a4,60(a2)
	j	.L351
	.align	1
.L322:
	li	a5,781
	bne	a1,a5,.L324
	lw	a5,0(a2)
	beq	a5,zero,.L321
	lw	a5,4(a2)
	beq	a5,zero,.L321
	li	a5,4096
	add	a5,a0,a5
	li	a4,1
	sw	a4,-784(a5)
	j	.L321
	.align	1
.L324:
	li	a5,1300
	bne	a1,a5,.L325
	lw	a4,0(a2)
	li	a5,4096
	add	a5,a0,a5
	sw	a4,-780(a5)
	j	.L321
	.align	1
.L325:
	li	a5,1327
	bne	a1,a5,.L326
	li	a5,4096
	add	a5,a0,a5
	li	a4,1
	sw	a4,-768(a5)
	j	.L321
	.align	1
.L326:
	li	a5,1337
	bne	a1,a5,.L327
	li	a5,4096
	add	s1,a0,a5
	lw	a0,-752(s1)
	mv	a1,a2
	call	vcsDebug_SetupDumpRegInfo
	.align	1
.L353:
	mv	s1,a0
	j	.L317
	.align	1
.L327:
	li	a5,1028
	bne	a1,a5,.L328
	li	s3,4096
	add	s3,a0,s3
	addi	s3,s3,-1504
	mv	a0,s3
	call	mutex_lock
	lbu	a3,0(s2)
	addi	a4,s2,32
	li	s4,0
	li	a5,0
	.align	1
.L329:
	blt	a5,a3,.L330
	lw	a5,12(s1)
	bgeu	a5,s4,.L331
	lw	a0,8(s1)
	beq	a0,zero,.L332
	call	vfree
	sw	zero,8(s1)
	.align	1
.L332:
	mv	a0,s4
	call	vmalloc
	sw	a0,8(s1)
	bne	a0,zero,.L333
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L334
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+248)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC60)
	lw	a1,24(a1)
	mv	a5,s4
	li	a4,1423
	addi	a3,a3,%lo(.LANCHOR0+248)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC60)
	call	printk
	.align	1
.L334:
	mv	a0,s3
	li	s1,-1
	call	mutex_unlock
	.align	1
.L317:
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
.L330:
	lw	a2,0(a4)
	addi	a5,a5,1
	add	s4,s4,a2
	addi	a4,a4,40
	j	.L329
	.align	1
.L333:
	mv	a2,s4
	li	a1,0
	call	memset
	sw	s4,12(s1)
	.align	1
.L331:
	li	a2,4096
	addi	a2,a2,-1520
	mv	a1,s2
	addi	a0,s1,16
	call	memcpy
	lw	a5,8(s1)
	addi	s4,s2,28
	addi	s5,s1,44
	li	s6,0
	.align	1
.L335:
	lbu	a4,0(s2)
	blt	s6,a4,.L336
	li	a5,4096
	add	s1,s1,a5
	mv	a0,s3
	li	a5,1
	sw	a5,-1492(s1)
	li	s1,0
	call	mutex_unlock
	j	.L317
	.align	1
.L336:
	lw	a2,4(s4)
	lw	a1,0(s4)
	mv	a0,a5
	call	memcpy
	sw	a0,0(s5)
	lw	a4,4(s4)
	addi	s6,s6,1
	sw	a4,4(s5)
	add	a5,a0,a4
	addi	s4,s4,40
	addi	s5,s5,40
	j	.L335
	.align	1
.L328:
	li	a5,1313
	bne	a1,a5,.L321
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-992(a5)
	bnec	a5,1,.L321
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	li	s1,0
	bgtu	a4,a5,.L317
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+228)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC61)
	lw	a1,20(a5)
	li	a4,1516
	addi	a3,a3,%lo(.LANCHOR0+228)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC61)
	j	.L352
	.size	VencSetParameter, .-VencSetParameter
	.section	.rodata.str1.4
	.align	2
.LC63:
	.string	"%s: %s <%s:%u>: bitstream empty buffer is full: id = %d\n"
	.align	2
.LC64:
	.string	"%s: %s <%s:%u>: bitstream empty buffer is enough: id = %d\n"
	.align	2
.LC65:
	.string	"%s: %s <%s:%u>: online-mode and lbc-format are not support crop function, online = %d, inputformat = %d\n"
	.align	2
.LC66:
	.string	"pAddrPhyY = %p, pAddrPhyC = %p"
	.text
	.align	1
	.globl	encodeOneFrame
	.type	encodeOneFrame, @function
encodeOneFrame:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s3,44(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	zero,-52(s0)
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	sw	zero,-36(s0)
	sw	zero,-56(s0)
	li	s3,-1
	beq	a0,zero,.L354
	li	s2,4096
	addi	s3,s2,-1504
	add	s3,a0,s3
	mv	s1,a0
	mv	a0,s3
	add	s2,s1,s2
	call	mutex_lock
	lw	a5,-1492(s2)
	beq	a5,zero,.L356
	lw	a5,-1488(s2)
	lw	a0,-1484(s2)
	lw	a5,28(a5)
	addi	a2,s1,16
	li	a1,1028
	jalr	a5
	sw	zero,-1492(s2)
	.align	1
.L356:
	mv	a0,s3
	li	s2,4096
	add	s3,s1,s2
	call	mutex_unlock
	lw	a0,-1444(s3)
	addi	s2,s2,-1352
	call	__EncAdapterMemGetVeAddrOffset
	lw	a5,-1420(s3)
	mv	s4,a0
	add	s2,s1,s2
	bne	a5,zero,.L357
	lw	a0,-1480(s3)
	mv	a1,s2
	li	s3,1
	call	VencFbmRequestValidBuffer
	beq	a0,zero,.L358
	.align	1
.L354:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	mv	a0,s3
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L357:
	li	a2,352
	li	a1,0
	mv	a0,s2
	call	memset
	.align	1
.L358:
	addi	a2,s0,-56
	li	a1,1296
	mv	a0,s1
	call	VencGetParameter
	lw	a4,-56(s0)
	lw	a5,0(s1)
	bnec	a4,1,.L359
	bne	a5,zero,.L360
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L360
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+268)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC63)
	lw	a5,4(s1)
	lw	a1,20(a1)
	li	a4,390
	addi	a3,a3,%lo(.LANCHOR0+268)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC63)
	call	printk
	.align	1
.L360:
	lw	a5,0(s1)
	addi	a5,a5,1
	sw	a5,0(s1)
	.align	1
.L361:
	lw	a5,-56(s0)
	bnec	a5,1,.L362
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1420(a5)
	bne	a4,zero,.L364
	lw	a0,-1480(a5)
	mv	a1,s2
	call	VencFbmReturnValidBuffer
	.align	1
.L364:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-776(a5)
	li	s3,0
	lw	a3,4(a4)
	beq	a3,zero,.L354
	sw	s2,-48(s0)
	lw	a1,-772(a5)
	lw	a4,4(a4)
	li	a3,2
	addi	a2,s0,-52
	mv	a0,s1
	sw	a3,-52(s0)
	li	s3,2
	jalr	a4
	j	.L354
	.align	1
.L359:
	beq	a5,zero,.L362
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,5
	bgtu	a4,a5,.L363
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+268)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC64)
	lw	a5,4(s1)
	lw	a1,20(a1)
	li	a4,396
	addi	a3,a3,%lo(.LANCHOR0+268)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC64)
	call	printk
	.align	1
.L363:
	sw	zero,0(s1)
	j	.L361
	.align	1
.L362:
	li	s3,4096
	add	s3,s1,s3
	addi	a5,s3,-1408
	lw	a4,76(a5)
	lw	a0,80(a5)
	sub	a4,a4,s4
	sub	a0,a0,s4
	sw	a4,76(a5)
	sw	a0,80(a5)
	lw	a5,-976(s3)
	bnec	a5,1,.L366
	call	getCurrentTime
	lw	a5,-952(s3)
	lw	a4,-948(s3)
	sw	a0,-968(s3)
	or	a5,a5,a4
	sw	a1,-964(s3)
	bne	a5,zero,.L366
	call	getCurrentTime
	sw	a0,-952(s3)
	sw	a1,-948(s3)
	.align	1
.L366:
	li	a4,4096
	add	a4,s1,a4
	lw	a5,-1316(a4)
	lui	s5,%hi(CDC_GLOBAL_LOG_LEVEL)
	bnec	a5,1,.L368
	lw	a5,-1420(a4)
	beqc	a5,1,.L369
	lw	a4,-1452(a4)
	bnec	a4,19,.L368
	.align	1
.L369:
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a4,5
	bgtu	a3,a4,.L370
	li	a4,4096
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	add	a4,s1,a4
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a6,-1452(a4)
	lui	a3,%hi(.LANCHOR0+268)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC65)
	lw	a1,20(a1)
	li	a4,430
	addi	a3,a3,%lo(.LANCHOR0+268)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC65)
	call	printk
	.align	1
.L370:
	li	a5,4096
	add	a5,s1,a5
	sw	zero,-1316(a5)
	.align	1
.L368:
	li	a0,4096
	add	s4,s1,a0
	lw	a5,-776(s4)
	lw	a5,0(a5)
	beq	a5,zero,.L371
	addi	a0,a0,64
	call	kmalloc_array.constprop.0
	lw	a5,-776(s4)
	lw	a1,-772(s4)
	lw	a6,0(a5)
	mv	s3,a0
	mv	a5,a0
	li	a4,0
	li	a3,0
	li	a2,3
	mv	a0,s1
	jalr	a6
	bne	a0,zero,.L373
	mv	a2,s3
	li	a1,1307
	mv	a0,s1
	call	VencSetParameter
	addi	a2,s3,4
	li	a1,1305
	mv	a0,s1
	call	VencSetParameter
	addi	a2,s3,8
	li	a1,1306
	mv	a0,s1
	call	VencSetParameter
	addi	a2,s3,380
	li	a1,1311
	mv	a0,s1
	call	VencSetParameter
	lw	a5,-780(s4)
	bnec	a5,1,.L373
	addi	a2,s3,12
	li	a1,1298
	mv	a0,s1
	call	VencSetParameter
	.align	1
.L373:
	beq	s3,zero,.L375
	mv	a0,s3
	call	kfree
	.align	1
.L375:
	li	a1,4096
	add	a1,s1,a1
	lw	a5,-788(a1)
	bnec	a5,3,.L377
	lw	a5,-776(a1)
	lw	a1,-772(a1)
	lw	a6,0(a5)
	li	a4,0
	addi	a5,s0,-44
	li	a3,0
	li	a2,1
	mv	a0,s1
	jalr	a6
	lbu	a5,-44(s0)
	bnec	a5,1,.L377
	addi	a2,s0,-44
	li	a1,779
	mv	a0,s1
	call	VencSetParameter
	.align	1
.L377:
	li	a1,4096
	add	a1,s1,a1
	lw	a5,-776(a1)
	lw	a1,-772(a1)
	lw	a6,0(a5)
	li	a4,0
	li	a5,0
	li	a3,0
	li	a2,4
	mv	a0,s1
	jalr	a6
	.align	1
.L371:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,2
	bgtu	a4,a5,.L379
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+268)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	li	a4,466
	addi	a3,a3,%lo(.LANCHOR0+268)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	li	a5,4096
	add	a5,s1,a5
	lw	a2,-1328(a5)
	lw	a1,-1332(a5)
	lui	a0,%hi(.LC66)
	addi	a0,a0,%lo(.LC66)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L379:
	li	s4,4096
	add	s4,s1,s4
	lw	a5,-1488(s4)
	lw	a0,-1484(s4)
	lw	a5,20(a5)
	mv	a1,s2
	jalr	a5
	lw	a5,-776(s4)
	mv	s3,a0
	lw	a6,0(a5)
	beq	a6,zero,.L381
	lw	a5,-784(s4)
	bnec	a5,1,.L382
	lw	a1,-772(s4)
	li	a5,0
	li	a4,0
	li	a3,0
	li	a2,2
	mv	a0,s1
	jalr	a6
	.align	1
.L382:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1000(a5)
	beqc	a5,3,.L383
	bne	a5,zero,.L381
	.align	1
.L383:
	li	a0,980
	li	s4,4096
	call	kmalloc_array.constprop.0
	add	s4,s1,s4
	lw	a5,-1488(s4)
	mv	s5,a0
	mv	a2,a0
	lw	a5,24(a5)
	lw	a0,-1484(s4)
	li	a1,1304
	jalr	a5
	bne	a0,zero,.L385
	lw	a5,-776(s4)
	lw	a1,-772(s4)
	lw	a6,0(a5)
	li	a4,0
	mv	a5,s5
	li	a3,0
	li	a2,5
	mv	a0,s1
	jalr	a6
	.align	1
.L385:
	beq	s5,zero,.L381
	mv	a0,s5
	call	kfree
	.align	1
.L381:
	li	s4,4096
	add	s4,s1,s4
	lw	a5,-1420(s4)
	bne	a5,zero,.L386
	lw	a0,-1480(s4)
	mv	a1,s2
	call	VencFbmReturnValidBuffer
	lw	a5,-776(s4)
	sw	s3,-52(s0)
	sw	s2,-48(s0)
	.align	1
.L418:
	lw	a5,4(a5)
	lw	a1,-772(s4)
	addi	a2,s0,-52
	mv	a0,s1
	jalr	a5
	.align	1
.L387:
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-976(a5)
	bnec	a5,1,.L354
	bne	s3,zero,.L354
	mv	a0,s1
	call	updateSpeedInfo.isra.0
	j	.L354
	.align	1
.L386:
	lw	a5,-776(s4)
	beq	a5,zero,.L387
	lw	a4,4(a5)
	beq	a4,zero,.L387
	sw	s3,-52(s0)
	sw	s2,-48(s0)
	j	.L418
	.size	encodeOneFrame, .-encodeOneFrame
	.section	.rodata.str1.4
	.align	2
.LC67:
	.string	"%s: %s <%s:%u>: offline thread start\n"
	.align	2
.LC68:
	.string	"pReplySem = %p, cmd = %d"
	.align	2
.LC69:
	.string	"%s: %s <%s:%u>: exit the loop process\n"
	.align	2
.LC70:
	.string	"%s: %s <%s:%u>: exit the thread\n"
	.text
	.align	1
	.globl	OfflineThreadProcess
	.type	OfflineThreadProcess, @function
OfflineThreadProcess:
	addi	sp,sp,-432
	sw	s0,424(sp)
	sw	s1,420(sp)
	addi	s0,sp,432
	sw	s3,412(sp)
	sw	ra,428(sp)
	sw	s2,416(sp)
	sw	s4,408(sp)
	sw	s5,404(sp)
	sw	s6,400(sp)
	sw	s7,396(sp)
	sw	s8,392(sp)
	sw	s9,388(sp)
	mv	s1,a0
	li	a2,352
	li	a1,0
	addi	a0,s0,-400
	call	memset
	lui	s3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,3
	sw	zero,-420(s0)
	sw	zero,-416(s0)
	sw	zero,-412(s0)
	sw	zero,-408(s0)
	sw	zero,-404(s0)
	bgtu	a4,a5,.L420
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+284)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC67)
	lw	a1,12(a5)
	addi	a4,a4,-1100
	addi	a3,a3,%lo(.LANCHOR0+284)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC67)
	call	printk
	.align	1
.L420:
	li	s2,4096
	lui	s7,%hi(.LANCHOR0+284)
	lui	s8,%hi(CDC_LOG_LEVEL_NAME)
	addi	s6,s2,-800
	addi	s7,s7,%lo(.LANCHOR0+284)
	addi	s8,s8,%lo(CDC_LOG_LEVEL_NAME)
	add	s6,s1,s6
	.align	1
.L421:
	add	s4,s1,s2
	lw	a0,-896(s4)
	li	a2,0
	li	a3,0
	addi	a1,s0,-420
	call	CdcMessageQueueTryGetMessage
	mv	s5,a0
	bne	a0,zero,.L422
	lw	a5,-420(s0)
	bne	a5,zero,.L423
	li	a5,1
	.align	1
.L451:
	sw	a5,-900(s4)
	.align	1
.L424:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	a5,2
	lw	s4,-416(s0)
	bgtu	a4,a5,.L430
	lw	a1,8(s8)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	addi	a4,s2,-1059
	mv	a3,s7
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lw	a2,-420(s0)
	lui	a0,%hi(.LC68)
	addi	a0,a0,%lo(.LC68)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L430:
	beq	s4,zero,.L431
	mv	a0,s4
	call	up
	.align	1
.L431:
	bnec	s5,1,.L422
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	li	s5,3
	bgtu	a5,s5,.L433
	lui	s1,%hi(CDC_LOG_LEVEL_NAME)
	addi	s1,s1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(s1)
	lui	a3,%hi(.LANCHOR0+284)
	li	s4,4096
	lui	s2,%hi(.LC0)
	lui	a0,%hi(.LC69)
	addi	a3,a3,%lo(.LANCHOR0+284)
	addi	a4,s4,-1052
	addi	a2,s2,%lo(.LC0)
	addi	a0,a0,%lo(.LC69)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s3)
	lui	a4,%hi(.LANCHOR0+284)
	addi	a3,a4,%lo(.LANCHOR0+284)
	bgtu	a5,s5,.L433
	lui	a0,%hi(.LC70)
	lw	a1,12(s1)
	addi	a4,s4,-997
	addi	a2,s2,%lo(.LC0)
	addi	a0,a0,%lo(.LC70)
	call	printk
	.align	1
.L433:
	lw	ra,428(sp)
	lw	s0,424(sp)
	lw	s1,420(sp)
	lw	s2,416(sp)
	lw	s3,412(sp)
	lw	s4,408(sp)
	lw	s5,404(sp)
	lw	s6,400(sp)
	lw	s7,396(sp)
	lw	s8,392(sp)
	lw	s9,388(sp)
	li	a0,0
	addi	sp,sp,432
	jr	ra
	.align	1
.L423:
	bnec	a5,1,.L425
	li	a5,2
	j	.L451
	.align	1
.L425:
	bnec	a5,2,.L426
	li	a5,3
	j	.L451
	.align	1
.L426:
	bnec	a5,3,.L427
	mv	a0,s1
	call	doReset.isra.0
	j	.L424
	.align	1
.L427:
	bnec	a5,4,.L428
	lw	a1,-408(s0)
	mv	a0,s1
	call	doFlush.isra.0
	j	.L424
	.align	1
.L428:
	beqc	a5,5,.L443
	bnec	a5,6,.L429
	sw	zero,-820(s4)
	j	.L424
	.align	1
.L429:
	bnec	a5,7,.L424
	sw	zero,-804(s4)
	j	.L424
	.align	1
.L443:
	li	s5,1
	j	.L424
	.align	1
.L422:
	add	s4,s1,s2
	lw	a5,-900(s4)
	bnec	a5,2,.L436
	mv	a0,s1
	call	encodeOneFrame
	mv	s5,a0
	bnec	a0,1,.L437
	addi	s9,s2,-816
	add	s9,s1,s9
	mv	a0,s9
	call	mutex_lock
	lw	a0,-1480(s4)
	call	VencFbmGetValidBufferNum
	bgt	a0,zero,.L444
	sw	s5,-820(s4)
	.align	1
.L438:
	mv	a0,s9
	.align	1
.L454:
	call	mutex_unlock
	bnec	s5,1,.L421
	add	a5,s1,s2
	lw	a0,-896(a5)
	li	a1,200
	li	a2,0
	.align	1
.L450:
	call	CdcMessageQueueWaitMessage
	j	.L421
	.align	1
.L444:
	li	s5,0
	j	.L438
	.align	1
.L437:
	bnec	a0,2,.L421
	mv	a0,s6
	sw	zero,-424(s0)
	call	mutex_lock
	addi	a2,s0,-424
	li	a1,1296
	mv	a0,s1
	call	VencGetParameter
	lw	s5,-424(s0)
	bnec	s5,1,.L445
	sw	s5,-804(s4)
	.align	1
.L441:
	mv	a0,s6
	j	.L454
	.align	1
.L445:
	li	s5,0
	j	.L441
	.align	1
.L436:
	lw	a0,-896(s4)
	li	a1,200
	li	a2,0
	j	.L450
	.size	OfflineThreadProcess, .-OfflineThreadProcess
	.section	.rodata.str1.4
	.align	2
.LC71:
	.string	"%s: %s <%s:%u>: online thread start(%u-%p)\n"
	.align	2
.LC72:
	.string	"pReplySem = %p, pCurVencCxt = %p, cmd = %d, cnt = %d"
	.align	2
.LC73:
	.string	"nRealValidChannelNum = %d"
	.align	2
.LC74:
	.string	"%s: %s <%s:%u>: exit the loop process, nRealValidChannelNum = %d\n"
	.align	2
.LC75:
	.string	"pCurVencCxt = %p, i  = %d"
	.align	2
.LC76:
	.string	"offline[%d] encoder, ret = %d, time = %lld ms, cnt = %d"
	.text
	.align	1
	.globl	OnlineThreadProcess_new
	.type	OnlineThreadProcess_new, @function
OnlineThreadProcess_new:
	addi	sp,sp,-128
	sw	s0,120(sp)
	sw	s4,104(sp)
	addi	s0,sp,128
	sw	ra,124(sp)
	sw	s1,116(sp)
	sw	s2,112(sp)
	sw	s3,108(sp)
	sw	s5,100(sp)
	sw	s6,96(sp)
	sw	s7,92(sp)
	sw	s8,88(sp)
	sw	s9,84(sp)
	sw	s10,80(sp)
	sw	s11,76(sp)
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,3
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	sw	zero,-68(s0)
	bgtu	a4,a5,.L456
	lui	a4,%hi(online_thread_num.8)
	lw	a5,%lo(online_thread_num.8)(a4)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a3,a5,1
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a3,%lo(online_thread_num.8)(a4)
	mv	a6,a0
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+308)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC71)
	lw	a1,12(a1)
	addi	a4,a4,-1462
	addi	a3,a3,%lo(.LANCHOR0+308)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC71)
	call	printk
	.align	1
.L456:
	lui	a5,%hi(.LANCHOR0)
	addi	a2,a5,%lo(.LANCHOR0)
	lui	s6,%hi(CDC_LOG_LEVEL_NAME)
	li	s8,0
	addi	s9,a2,308
	addi	s6,s6,%lo(CDC_LOG_LEVEL_NAME)
	li	s2,4096
	sw	a2,-116(s0)
	.align	1
.L457:
	lui	s3,%hi(pOnlineCxt)
	lw	a5,%lo(pOnlineCxt)(s3)
	li	a2,0
	lw	a0,120(a5)
	li	a3,0
	addi	a1,s0,-84
	call	CdcMessageQueueTryGetMessage
	addi	s8,s8,1
	mv	s5,a0
	bne	a0,zero,.L459
	lw	a5,-84(s0)
	lw	s1,-76(s0)
	bne	a5,zero,.L460
	add	a5,s1,s2
	li	a4,1
	.align	1
.L581:
	sw	a4,-900(a5)
	.align	1
.L461:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	lw	s5,-80(s0)
	bgtu	a4,a5,.L478
	lw	a1,8(s6)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	addi	a4,s2,-1383
	mv	a3,s9
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lw	a3,-84(s0)
	lui	a0,%hi(.LC72)
	addi	a0,a0,%lo(.LC72)
	mv	a4,s8
	mv	a2,s1
	mv	a1,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L478:
	beq	s5,zero,.L459
	mv	a0,s5
	call	up
	.align	1
.L459:
	lw	a5,%lo(pOnlineCxt)(s3)
	li	s1,0
	addi	a3,a5,64
	li	s5,0
	.align	1
.L481:
	lw	a4,0(a5)
	beq	a4,zero,.L480
	add	a4,a4,s2
	lw	a4,-900(a4)
	addi	s1,s1,1
	bnec	a4,2,.L480
	li	s5,1
	.align	1
.L480:
	addi	a5,a5,4
	bne	a3,a5,.L481
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L482
	lw	a1,8(s6)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	addi	a4,s2,-1368
	mv	a3,s9
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC73)
	addi	a0,a0,%lo(.LC73)
	mv	a1,s1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L482:
	bgt	s1,zero,.L483
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	s5,3
	bgtu	a5,s5,.L485
	lui	s2,%hi(CDC_LOG_LEVEL_NAME)
	addi	s2,s2,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,s1
	lw	a1,12(s2)
	lui	a3,%hi(.LANCHOR0+308)
	li	s3,4096
	lui	s1,%hi(.LC0)
	lui	a0,%hi(.LC74)
	addi	a3,a3,%lo(.LANCHOR0+308)
	addi	a4,s3,-1364
	addi	a2,s1,%lo(.LC0)
	addi	a0,a0,%lo(.LC74)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	lui	a3,%hi(.LANCHOR0+308)
	addi	a3,a3,%lo(.LANCHOR0+308)
	bgtu	a5,s5,.L485
	lui	a0,%hi(.LC70)
	lw	a1,12(s2)
	addi	a4,s3,-1326
	addi	a2,s1,%lo(.LC0)
	addi	a0,a0,%lo(.LC70)
	call	printk
	.align	1
.L485:
	lw	ra,124(sp)
	lw	s0,120(sp)
	lw	s1,116(sp)
	lw	s2,112(sp)
	lw	s3,108(sp)
	lw	s4,104(sp)
	lw	s5,100(sp)
	lw	s6,96(sp)
	lw	s7,92(sp)
	lw	s8,88(sp)
	lw	s9,84(sp)
	lw	s10,80(sp)
	lw	s11,76(sp)
	li	a0,0
	addi	sp,sp,128
	jr	ra
	.align	1
.L460:
	bnec	a5,1,.L462
	add	a5,s1,s2
	lw	a4,-984(a5)
	beq	a4,zero,.L463
	lw	a0,-980(a5)
	beq	a0,zero,.L463
	lw	a3,-1420(a5)
	beq	a3,zero,.L463
	lw	a5,-768(a5)
	bne	a5,zero,.L463
	lw	a5,136(a4)
	li	a1,1
	jalr	a5
	.align	1
.L463:
	lw	a5,%lo(pOnlineCxt)(s3)
	lw	a5,132(a5)
	bnec	a5,1,.L464
	add	a5,s1,s2
	lw	a4,-984(a5)
	lw	a0,-980(a5)
	lw	a4,76(a4)
	jalr	a4
	lw	a5,%lo(pOnlineCxt)(s3)
	sw	zero,132(a5)
	.align	1
.L464:
	add	a5,s1,s2
	lw	a0,-752(a5)
	beq	a0,zero,.L465
	li	a1,1
	call	vcsStart
	.align	1
.L465:
	add	a5,s1,s2
	li	a4,2
	j	.L581
	.align	1
.L462:
	bnec	a5,2,.L466
	add	a5,s1,s2
	lw	a0,-752(a5)
	beq	a0,zero,.L467
	li	a1,0
	call	vcsStart
	.align	1
.L467:
	add	a5,s1,s2
	li	a4,3
	j	.L581
	.align	1
.L466:
	bnec	a5,3,.L468
	mv	a0,s1
	call	doReset.isra.0
	j	.L461
	.align	1
.L468:
	bnec	a5,4,.L469
	lw	a1,-72(s0)
	mv	a0,s1
	call	doFlush.isra.0
	j	.L461
	.align	1
.L469:
	bnec	a5,5,.L470
	add	a5,s1,s2
	lw	a0,-752(a5)
	beq	a0,zero,.L471
	li	a1,0
	call	vcsStart
	.align	1
.L471:
	lw	a5,%lo(pOnlineCxt)(s3)
	.align	1
.L474:
	lea.w	a3,a5,s5
	lw	a3,0(a3)
	slli	a4,s5,2
	bne	a3,s1,.L472
	add	a3,s1,s2
	lw	a3,-1420(a3)
	bnec	a3,1,.L473
	sw	zero,128(a5)
	.align	1
.L473:
	add	a4,a5,a4
	sw	zero,0(a4)
	lw	a4,68(a5)
	addi	a4,a4,-1
	sw	a4,68(a5)
	j	.L461
	.align	1
.L472:
	addi	s5,s5,1
	bnec	s5,16,.L474
	j	.L461
	.align	1
.L470:
	bnec	a5,6,.L475
	lw	a5,%lo(pOnlineCxt)(s3)
	sw	zero,72(a5)
	j	.L461
	.align	1
.L475:
	bnec	a5,7,.L476
	lw	a5,%lo(pOnlineCxt)(s3)
	sw	zero,88(a5)
	j	.L461
	.align	1
.L476:
	bnec	a5,8,.L461
	lw	a5,%lo(pOnlineCxt)(s3)
	li	a4,1
	sw	a4,104(a5)
	j	.L461
	.align	1
.L483:
	bnec	s5,1,.L488
	li	s7,0
	lui	s11,%hi(.LC0)
	.align	1
.L517:
	lw	a5,%lo(pOnlineCxt)(s3)
	lea.w	a5,a5,s7
	lw	s1,0(a5)
	beq	s1,zero,.L490
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L491
	lw	a1,8(s6)
	lui	a0,%hi(.LC11)
	addi	a4,s2,-1349
	mv	a3,s9
	addi	a2,s11,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC75)
	addi	a0,a0,%lo(.LC75)
	mv	a2,s7
	mv	a1,s1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L491:
	add	s10,s1,s2
	lw	a4,-900(s10)
	bnec	a4,2,.L490
	call	getCurrentTime
	li	a2,4096
	addi	a3,a2,-1504
	add	s5,s1,a3
	sw	a0,-120(s0)
	mv	a0,s5
	sw	a1,-124(s0)
	sw	zero,-104(s0)
	sw	zero,-100(s0)
	sw	zero,-96(s0)
	sw	zero,-92(s0)
	sw	zero,-88(s0)
	call	mutex_lock
	lw	a4,-1492(s10)
	beq	a4,zero,.L493
	lw	a4,-1488(s10)
	lw	a0,-1484(s10)
	lw	a4,28(a4)
	addi	a2,s1,16
	li	a1,1028
	jalr	a4
	sw	zero,-1492(s10)
	.align	1
.L493:
	mv	a0,s5
	call	mutex_unlock
	add	s5,s1,s2
	lw	a5,-976(s5)
	bnec	a5,1,.L495
	call	getCurrentTime
	lw	a5,-952(s5)
	lw	a4,-948(s5)
	sw	a0,-968(s5)
	or	a5,a5,a4
	sw	a1,-964(s5)
	bne	a5,zero,.L495
	call	getCurrentTime
	sw	a0,-952(s5)
	sw	a1,-948(s5)
	.align	1
.L495:
	add	s10,s1,s2
	lw	a5,-776(s10)
	lw	a5,0(a5)
	beq	a5,zero,.L497
	addi	a0,s2,64
	call	kmalloc_array.constprop.0
	addi	a2,s0,-108
	mv	s5,a0
	li	a1,1336
	mv	a0,s1
	sh	zero,-108(s0)
	call	VencGetParameter
	lbu	a5,-108(s0)
	beq	a5,zero,.L499
	lw	a5,-776(s10)
	lw	a1,-772(s10)
	lw	a7,0(a5)
	li	a4,0
	mv	a5,s5
	li	a3,0
	li	a2,3
	mv	a0,s1
	jalr	a7
	bne	a0,zero,.L499
	lw	a5,-1000(s10)
	beqc	a5,3,.L501
	bne	a5,zero,.L502
	.align	1
.L501:
	mv	a2,s5
	li	a1,1307
	mv	a0,s1
	call	VencSetParameter
	addi	a2,s5,4
	li	a1,1305
	mv	a0,s1
	call	VencSetParameter
	addi	a2,s5,8
	li	a1,1306
	mv	a0,s1
	call	VencSetParameter
	addi	a2,s5,380
	li	a1,1311
	mv	a0,s1
	call	VencSetParameter
	.align	1
.L502:
	add	a5,s1,s2
	lw	a5,-780(a5)
	bnec	a5,1,.L499
	addi	a2,s5,12
	li	a1,1298
	mv	a0,s1
	call	VencSetParameter
	.align	1
.L499:
	beq	s5,zero,.L503
	mv	a0,s5
	call	kfree
	.align	1
.L503:
	add	a1,s1,s2
	lw	a5,-788(a1)
	bnec	a5,3,.L505
	lw	a5,-776(a1)
	lw	a1,-772(a1)
	lw	a6,0(a5)
	li	a4,0
	addi	a5,s0,-96
	li	a3,0
	li	a2,1
	mv	a0,s1
	jalr	a6
	lbu	a5,-96(s0)
	bnec	a5,1,.L505
	addi	a2,s0,-96
	li	a1,779
	mv	a0,s1
	call	VencSetParameter
	.align	1
.L505:
	add	a1,s1,s2
	lw	a5,-776(a1)
	lw	a1,-772(a1)
	lw	a6,0(a5)
	li	a4,0
	li	a5,0
	li	a3,0
	li	a2,4
	mv	a0,s1
	jalr	a6
	.align	1
.L497:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L507
	lw	a3,-116(s0)
	lw	a1,8(s6)
	lui	a0,%hi(.LC11)
	li	a4,591
	addi	a3,a3,332
	addi	a2,s11,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	add	a5,s1,s2
	lw	a2,-1328(a5)
	lw	a1,-1332(a5)
	lui	a0,%hi(.LC66)
	addi	a0,a0,%lo(.LC66)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L507:
	add	s10,s1,s2
	lw	a5,-1488(s10)
	lw	a0,-1484(s10)
	lw	a5,68(a5)
	jalr	a5
	mv	s5,a0
	bne	a0,zero,.L508
	lw	a5,-1488(s10)
	lw	a0,-1484(s10)
	lw	a5,20(a5)
	addi	a1,s2,-1352
	add	a1,s1,a1
	jalr	a5
	lw	a5,-776(s10)
	mv	s5,a0
	lw	a7,0(a5)
	beq	a7,zero,.L509
	lw	a5,-784(s10)
	bnec	a5,1,.L509
	lw	a1,-772(s10)
	li	a5,0
	li	a4,0
	li	a3,0
	li	a2,2
	mv	a0,s1
	jalr	a7
	.align	1
.L509:
	add	a5,s1,s2
	lw	a4,-1488(a5)
	lw	a0,-1484(a5)
	lw	a4,72(a4)
	jalr	a4
	.align	1
.L508:
	add	a5,s1,s2
	lw	a4,-776(a5)
	lw	a4,0(a4)
	beq	a4,zero,.L510
	lw	a5,-1000(a5)
	beqc	a5,3,.L511
	li	a4,1
	bgtu	a5,a4,.L510
	.align	1
.L511:
	li	a0,980
	call	kmalloc_array.constprop.0
	addi	a2,s0,-108
	mv	s10,a0
	li	a1,1336
	mv	a0,s1
	sh	zero,-108(s0)
	call	VencGetParameter
	lbu	a4,-107(s0)
	beq	a4,zero,.L513
	add	a6,s1,s2
	lw	a4,-1488(a6)
	lw	a0,-1484(a6)
	lw	a4,24(a4)
	mv	a2,s10
	li	a1,1304
	sw	a6,-128(s0)
	jalr	a4
	bne	a0,zero,.L513
	lw	a6,-128(s0)
	mv	a5,s10
	lw	a4,-776(a6)
	lw	a1,-772(a6)
	lw	a7,0(a4)
	li	a3,0
	li	a4,0
	li	a2,5
	mv	a0,s1
	jalr	a7
	.align	1
.L513:
	beq	s10,zero,.L510
	mv	a0,s10
	call	kfree
	.align	1
.L510:
	add	a5,s1,s2
	lw	a5,-976(a5)
	bnec	a5,1,.L516
	bne	s5,zero,.L516
	mv	a0,s1
	call	updateSpeedInfo.isra.0
	.align	1
.L516:
	call	getCurrentTime
	mv	s1,a0
	bne	s5,zero,.L490
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a4,2
	bgtu	a3,a4,.L490
	sw	a1,-128(s0)
	lui	a0,%hi(.LC11)
	lw	a1,8(s6)
	addi	a4,s2,-1342
	mv	a3,s9
	addi	a2,s11,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lw	a3,-120(s0)
	lw	a5,-128(s0)
	lw	a2,-124(s0)
	sub	a0,s1,a3
	sub	a1,a5,a2
	sgtu	s1,a0,s1
	li	a2,1000
	li	a3,0
	sub	a1,a1,s1
	call	__divdi3
	mv	a4,a0
	lui	a0,%hi(.LC76)
	mv	a5,a1
	addi	a0,a0,%lo(.LC76)
	mv	a6,s8
	li	a2,0
	mv	a1,s7
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L490:
	addi	s7,s7,1
	bnec	s7,16,.L517
	li	s1,0
	sw	zero,-96(s0)
	.align	1
.L521:
	lw	a5,%lo(pOnlineCxt)(s3)
	lea.w	a5,a5,s1
	lw	a0,0(a5)
	beq	a0,zero,.L518
	add	a5,a0,s2
	lw	a5,-900(a5)
	bnec	a5,2,.L518
	addi	a2,s0,-96
	li	a1,1331
	sw	zero,-96(s0)
	call	VencGetParameter
	lw	a0,%lo(pOnlineCxt)(s3)
	addi	a0,a0,108
	call	mutex_lock
	lw	a5,-96(s0)
	lw	a0,%lo(pOnlineCxt)(s3)
	bnec	a5,1,.L519
	sw	a5,104(a0)
	addi	a0,a0,108
	call	mutex_unlock
	.align	1
.L520:
	lw	a5,%lo(pOnlineCxt)(s3)
	lw	a4,104(a5)
	bne	a4,zero,.L457
	.align	1
.L580:
	lw	a0,120(a5)
	li	a1,200
	li	a2,0
	call	CdcMessageQueueWaitMessage
	j	.L457
	.align	1
.L519:
	sw	zero,104(a0)
	addi	a0,a0,108
	call	mutex_unlock
	.align	1
.L518:
	addi	s1,s1,1
	bnec	s1,16,.L521
	j	.L520
	.align	1
.L488:
	lw	a5,%lo(pOnlineCxt)(s3)
	j	.L580
	.size	OnlineThreadProcess_new, .-OnlineThreadProcess_new
	.section	.rodata.str1.4
	.align	2
.LC77:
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
	sw	s1,4(sp)
	bne	a0,zero,.L583
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,8
	bgtu	a4,a5,.L582
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+352)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC77)
	lw	a1,24(a5)
	li	a4,1542
	addi	a3,a3,%lo(.LANCHOR0+352)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC77)
	call	printk
	.align	1
.L582:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L583:
	li	a5,4096
	add	a0,a0,a5
	lw	a5,-1488(a0)
	lw	a0,-1484(a0)
	lw	a5,32(a5)
	jalr	a5
	mv	s1,a0
	j	.L582
	.size	VencGetValidOutputBufNum, .-VencGetValidOutputBufNum
	.align	1
	.globl	VencGetUnReadOutputBufNum
	.type	VencGetUnReadOutputBufNum, @function
VencGetUnReadOutputBufNum:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	li	a5,4096
	add	a0,a0,a5
	lw	a5,-1488(a0)
	lw	a0,-1484(a0)
	lw	a5,52(a5)
	jalr	a5
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VencGetUnReadOutputBufNum, .-VencGetUnReadOutputBufNum
	.section	.rodata.str1.4
	.align	2
.LC78:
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
	sw	s1,4(sp)
	mv	a5,a0
	mv	a6,a1
	beq	a0,zero,.L590
	bne	a1,zero,.L591
	.align	1
.L590:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	li	s1,8
	bgtu	a3,a4,.L589
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+380)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC78)
	lw	a1,24(a1)
	li	a4,1562
	addi	a3,a3,%lo(.LANCHOR0+380)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC78)
	call	printk
	.align	1
.L589:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L591:
	li	a0,4096
	add	a5,a5,a0
	lw	a4,-1488(a5)
	lw	a0,-1484(a5)
	lw	a4,36(a4)
	jalr	a4
	mv	s1,a0
	beq	a0,zero,.L589
	li	s1,5
	j	.L589
	.size	VencDequeueOutputBuf, .-VencDequeueOutputBuf
	.align	1
	.globl	VencQueueOutputBuf
	.type	VencQueueOutputBuf, @function
VencQueueOutputBuf:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	ra,76(sp)
	addi	s0,sp,80
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	mv	a5,a0
	beq	a0,zero,.L602
	li	a4,4096
	add	a4,a0,a4
	lw	a4,-1424(a4)
	beq	a4,zero,.L603
	lui	a4,%hi(pOnlineCxt)
	lw	a4,%lo(pOnlineCxt)(a4)
	beq	a4,zero,.L602
	.align	1
.L603:
	bne	a1,zero,.L604
	.align	1
.L602:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	li	s3,8
	bgtu	a3,a4,.L601
	lui	a0,%hi(CDC_LOG_LEVEL_NAME)
	addi	a0,a0,%lo(CDC_LOG_LEVEL_NAME)
	mv	a6,a1
	lui	a3,%hi(.LANCHOR0+404)
	lw	a1,24(a0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC78)
	li	a4,1579
	addi	a3,a3,%lo(.LANCHOR0+404)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC78)
	call	printk
	.align	1
.L601:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	mv	a0,s3
	lw	s3,60(sp)
	addi	sp,sp,80
	jr	ra
	.align	1
.L604:
	li	s2,4096
	add	s1,a5,s2
	lw	a4,-1488(s1)
	lw	a0,-1484(s1)
	lw	a4,40(a4)
	sw	a5,-68(s0)
	jalr	a4
	mv	s3,a0
	bne	a0,zero,.L610
	lw	a4,-1424(s1)
	bne	a4,zero,.L606
	lw	a5,-68(s0)
	addi	s2,s2,-800
	add	s2,a5,s2
	mv	a0,s2
	call	mutex_lock
	lw	a5,-804(s1)
	bnec	a5,1,.L607
	lw	a0,-896(s1)
	li	a5,7
	addi	a1,s0,-52
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	sw	zero,-36(s0)
	sw	a5,-52(s0)
	call	CdcMessageQueuePostMessage
	sw	zero,-804(s1)
	.align	1
.L607:
	mv	a0,s2
	.align	1
.L621:
	call	mutex_unlock
	j	.L601
	.align	1
.L606:
	lui	s2,%hi(pOnlineCxt)
	lw	a0,%lo(pOnlineCxt)(s2)
	addi	a0,a0,92
	call	mutex_lock
	lw	a5,-1420(s1)
	bnec	a5,1,.L608
	lw	a5,%lo(pOnlineCxt)(s2)
	lw	a5,88(a5)
	bnec	a5,1,.L608
	lw	a0,-752(s1)
	call	vcsNotifyReadyToEncode
	lw	a5,%lo(pOnlineCxt)(s2)
	sw	zero,88(a5)
	.align	1
.L608:
	lw	a0,%lo(pOnlineCxt)(s2)
	addi	a0,a0,92
	j	.L621
	.align	1
.L610:
	li	s3,-1
	j	.L601
	.size	VencQueueOutputBuf, .-VencQueueOutputBuf
	.section	.rodata.str1.4
	.align	2
.LC79:
	.string	"%s: %s <%s:%u>: \033[40;31mvenc_ctx->pFBM == NULL, must call InitVideoEncoder firstly\033[0m\n"
	.align	2
.LC80:
	.string	"%s: %s <%s:%u>: func = %s, line = %d\n"
	.align	2
.LC81:
	.string	"%s: %s <%s:%u>: \033[40;31mallocat inputbuffer failed\033[0m\n"
	.text
	.align	1
	.globl	VencAllocateInputBuf
	.type	VencAllocateInputBuf, @function
VencAllocateInputBuf:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	beq	a0,zero,.L623
	mv	s2,a1
	beq	a1,zero,.L623
	mv	s3,a2
	bne	a2,zero,.L624
	.align	1
.L623:
	li	a4,6
	li	s1,8
	bgtu	a5,a4,.L622
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+424)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC77)
	lw	a1,24(a5)
	li	a4,1630
	addi	a3,a3,%lo(.LANCHOR0+424)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC77)
	.align	1
.L641:
	call	printk
	.align	1
.L622:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L624:
	mv	s4,a4
	li	a4,4096
	add	a4,a0,a4
	lw	a4,-1480(a4)
	mv	s1,a0
	bne	a4,zero,.L626
	li	a4,6
	li	s1,7
	bgtu	a5,a4,.L622
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+424)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC79)
	lw	a1,24(a5)
	li	a4,1635
	addi	a3,a3,%lo(.LANCHOR0+424)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC79)
	j	.L641
	.align	1
.L626:
	li	a4,3
	bgtu	a5,a4,.L627
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	lui	a5,%hi(.LANCHOR0+424)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(.LANCHOR0+424)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC80)
	lw	a1,12(a1)
	li	a6,1638
	li	a4,1638
	mv	a3,a5
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC80)
	call	printk
	.align	1
.L627:
	li	a5,4096
	add	s1,s1,a5
	lw	a0,-1480(s1)
	mv	a2,s3
	mv	a1,s2
	call	VencFbmAllocateBuffer
	mv	s1,a0
	beq	a0,zero,.L622
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	s1,6
	bgtu	a5,s1,.L622
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+424)
	lui	a2,%hi(.LC0)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a0,%hi(.LC81)
	lw	a1,24(a5)
	li	a4,1642
	addi	a3,a3,%lo(.LANCHOR0+424)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC81)
	j	.L641
	.size	VencAllocateInputBuf, .-VencAllocateInputBuf
	.section	.rodata.str1.4
	.align	2
.LC82:
	.string	"%s: %s <%s:%u>: \033[40;31mparam is NULL: pEncoder = %p, inputbuffer = %p\033[0m\n"
	.align	2
.LC83:
	.string	"AddValidBuffer failed"
	.text
	.align	1
	.globl	VencQueueInputBuf
	.type	VencQueueInputBuf, @function
VencQueueInputBuf:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	mv	s1,a0
	beq	a0,zero,.L643
	beq	a1,zero,.L643
	li	a5,4096
	add	a5,a0,a5
	lw	a5,-1424(a5)
	beq	a5,zero,.L644
	lui	a5,%hi(pOnlineCxt)
	lw	a5,%lo(pOnlineCxt)(a5)
	bne	a5,zero,.L644
	.align	1
.L643:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s4,8
	bgtu	a4,a5,.L642
	lui	a0,%hi(CDC_LOG_LEVEL_NAME)
	addi	a0,a0,%lo(CDC_LOG_LEVEL_NAME)
	mv	a6,a1
	lui	a3,%hi(.LANCHOR0+448)
	lw	a1,24(a0)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC82)
	mv	a5,s1
	li	a4,1656
	addi	a3,a3,%lo(.LANCHOR0+448)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC82)
	call	printk
	.align	1
.L642:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	mv	a0,s4
	lw	s4,40(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L644:
	li	s2,4096
	add	s3,s1,s2
	lw	a0,-1480(s3)
	bne	a0,zero,.L646
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s4,7
	bgtu	a4,a5,.L642
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,24(a5)
	lui	a3,%hi(.LANCHOR0+448)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC79)
	li	a4,1662
	addi	a3,a3,%lo(.LANCHOR0+448)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC79)
	call	printk
	j	.L642
	.align	1
.L646:
	call	VencFbmAddValidBuffer
	mv	s4,a0
	beq	a0,zero,.L647
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	li	s4,-1
	bgtu	a4,a5,.L642
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+448)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	li	a4,1668
	addi	a3,a3,%lo(.LANCHOR0+448)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC83)
	addi	a0,a0,%lo(.LC83)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	j	.L642
	.align	1
.L647:
	lw	a5,-1424(s3)
	bne	a5,zero,.L648
	addi	s2,s2,-816
	add	s1,s1,s2
	mv	a0,s1
	call	mutex_lock
	lw	a5,-820(s3)
	bnec	a5,1,.L649
	lw	a0,-896(s3)
	li	a5,6
	addi	a1,s0,-52
	sw	zero,-820(s3)
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	sw	zero,-36(s0)
	sw	a5,-52(s0)
	call	CdcMessageQueuePostMessage
	.align	1
.L649:
	mv	a0,s1
	.align	1
.L665:
	call	mutex_unlock
	j	.L642
	.align	1
.L648:
	lui	s2,%hi(pOnlineCxt)
	lw	a0,%lo(pOnlineCxt)(s2)
	addi	a0,a0,76
	call	mutex_lock
	lw	a5,%lo(pOnlineCxt)(s2)
	lw	a4,72(a5)
	bnec	a4,1,.L650
	sw	zero,72(a5)
	lw	a0,-752(s3)
	call	vcsNotifyReadyToEncode
	.align	1
.L650:
	li	a5,4096
	add	s1,s1,a5
	lw	a5,-1000(s1)
	bnec	a5,1,.L651
	lw	a5,-1420(s1)
	bne	a5,zero,.L651
	lw	a5,%lo(pOnlineCxt)(s2)
	li	a4,6
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	sw	zero,-36(s0)
	sw	a4,-52(s0)
	lw	a0,120(a5)
	addi	a1,s0,-52
	call	CdcMessageQueuePostMessage
	.align	1
.L651:
	lw	a0,%lo(pOnlineCxt)(s2)
	addi	a0,a0,76
	j	.L665
	.size	VencQueueInputBuf, .-VencQueueInputBuf
	.align	1
	.globl	VencGetValidInputBufNum
	.type	VencGetValidInputBufNum, @function
VencGetValidInputBufNum:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	bne	a0,zero,.L667
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,8
	bgtu	a4,a5,.L666
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+468)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC77)
	lw	a1,24(a5)
	li	a4,1721
	addi	a3,a3,%lo(.LANCHOR0+468)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC77)
	call	printk
	.align	1
.L666:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L667:
	li	a5,4096
	add	a0,a0,a5
	lw	a0,-1480(a0)
	call	VencFbmGetValidBufferNum
	mv	s1,a0
	j	.L666
	.size	VencGetValidInputBufNum, .-VencGetValidInputBufNum
	.section	.rodata.str1.4
	.align	2
.LC84:
	.string	"bIsReadyToEncode = %d, bHadInFrame = %d, bHadOutFrame = %d, i = %d"
	.align	2
.LC85:
	.string	"** need wait for inputframe"
	.text
	.align	1
	.type	cbVcs_checkIsReadyToDoEncode, @function
cbVcs_checkIsReadyToDoEncode:
	addi	sp,sp,-64
	sw	ra,60(sp)
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	addi	s0,sp,64
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s10,16(sp)
	lui	s1,%hi(pOnlineCxt)
	lw	a0,%lo(pOnlineCxt)(s1)
	sw	zero,-52(s0)
	sw	zero,88(a0)
	sw	zero,72(a0)
	addi	a0,a0,76
	call	mutex_lock
	lw	a0,%lo(pOnlineCxt)(s1)
	lui	s5,%hi(.LANCHOR0+492)
	lui	s6,%hi(CDC_LOG_LEVEL_NAME)
	addi	a0,a0,92
	li	s2,0
	lui	s7,%hi(CDC_GLOBAL_LOG_LEVEL)
	addi	s5,s5,%lo(.LANCHOR0+492)
	addi	s6,s6,%lo(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LC0)
	lui	s9,%hi(.LC11)
	call	mutex_lock
	.align	1
.L679:
	lw	a5,%lo(pOnlineCxt)(s1)
	lea.w	a5,a5,s2
	lw	s3,0(a5)
	beq	s3,zero,.L673
	li	s4,4096
	add	s4,s3,s4
	lw	a5,-900(s4)
	bnec	a5,2,.L673
	addi	a2,s0,-52
	li	a1,1296
	mv	a0,s3
	call	VencGetParameter
	lw	s4,-1420(s4)
	lw	s10,-52(s0)
	beq	s4,zero,.L675
	.align	1
.L678:
	beq	s10,zero,.L683
	li	s4,1
	.align	1
.L677:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	li	a5,2
	bgtu	a4,a5,.L673
	lw	a1,8(s6)
	li	a4,787
	mv	a3,s5
	addi	a2,s8,%lo(.LC0)
	addi	a0,s9,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC84)
	addi	a0,a0,%lo(.LC84)
	mv	a4,s2
	seqz	a3,s10
	mv	a2,s4
	li	a1,0
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L673:
	addi	s2,s2,1
	bnec	s2,16,.L679
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L682
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+492)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	li	a4,794
	addi	a3,a3,%lo(.LANCHOR0+492)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC85)
	addi	a0,a0,%lo(.LC85)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L682:
	lw	a5,%lo(pOnlineCxt)(s1)
	li	a4,1
	li	s2,0
	sw	a4,72(a5)
	sw	a4,88(a5)
	.align	1
.L676:
	lw	a0,%lo(pOnlineCxt)(s1)
	addi	a0,a0,92
	call	mutex_unlock
	lw	a0,%lo(pOnlineCxt)(s1)
	addi	a0,a0,76
	call	mutex_unlock
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	lw	s10,16(sp)
	mv	a0,s2
	lw	s2,48(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L675:
	mv	a0,s3
	call	VencGetValidInputBufNum
	bgt	a0,zero,.L678
	j	.L677
	.align	1
.L683:
	li	s2,1
	j	.L676
	.size	cbVcs_checkIsReadyToDoEncode, .-cbVcs_checkIsReadyToDoEncode
	.section	.rodata.str1.4
	.align	2
.LC86:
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
	mv	a5,a0
	mv	a6,a1
	beq	a0,zero,.L689
	bne	a1,zero,.L690
	.align	1
.L689:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L688
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+524)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC86)
	lw	a1,24(a1)
	li	a4,1733
	addi	a3,a3,%lo(.LANCHOR0+524)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC86)
	call	printk
	.align	1
.L688:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L690:
	li	a0,4096
	add	a5,a5,a0
	lw	a4,-984(a5)
	lw	a0,-980(a5)
	lw	a4,92(a4)
	jalr	a4
	j	.L688
	.size	VencGetVeIommuAddr, .-VencGetVeIommuAddr
	.align	1
	.globl	VencFreeVeIommuAddr
	.type	VencFreeVeIommuAddr, @function
VencFreeVeIommuAddr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a5,a0
	mv	a6,a1
	beq	a0,zero,.L697
	bne	a1,zero,.L698
	.align	1
.L697:
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	bgtu	a3,a4,.L696
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+544)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC86)
	lw	a1,24(a1)
	li	a4,1747
	addi	a3,a3,%lo(.LANCHOR0+544)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC86)
	call	printk
	.align	1
.L696:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L698:
	li	a0,4096
	add	a5,a5,a0
	lw	a4,-984(a5)
	lw	a0,-980(a5)
	lw	a4,96(a4)
	jalr	a4
	j	.L696
	.size	VencFreeVeIommuAddr, .-VencFreeVeIommuAddr
	.section	.rodata.str1.4
	.align	2
.LC87:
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
	sw	s1,20(sp)
	bne	a0,zero,.L705
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,8
	bgtu	a4,a5,.L704
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+564)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC77)
	lw	a1,24(a5)
	li	a4,1762
	addi	a3,a3,%lo(.LANCHOR0+564)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC77)
	call	printk
	.align	1
.L704:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L705:
	li	a4,4096
	add	a0,a0,a4
	lw	a4,-984(a0)
	lw	a0,-980(a0)
	lw	a4,64(a4)
	sw	a1,-20(s0)
	jalr	a4
	mv	s1,a0
	bge	a0,zero,.L704
	lui	a4,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a4)
	li	a4,6
	lw	a5,-20(s0)
	bgtu	a3,a4,.L704
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a6,a0
	lw	a1,24(a1)
	lui	a3,%hi(.LANCHOR0+564)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC87)
	li	a4,1769
	addi	a3,a3,%lo(.LANCHOR0+564)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC87)
	call	printk
	j	.L704
	.size	VencSetFreq, .-VencSetFreq
	.align	1
	.globl	VencSetDdrMode
	.type	VencSetDdrMode, @function
VencSetDdrMode:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	bne	a0,zero,.L710
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L709
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+576)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC77)
	lw	a1,24(a5)
	li	a4,1780
	addi	a3,a3,%lo(.LANCHOR0+576)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC77)
	call	printk
	.align	1
.L709:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L710:
	li	a5,4096
	add	a0,a0,a5
	lw	a5,-984(a0)
	lw	a0,-980(a0)
	lw	a5,60(a5)
	jalr	a5
	j	.L709
	.size	VencSetDdrMode, .-VencSetDdrMode
	.section	.rodata.str1.4
	.align	2
.LC88:
	.string	"%s: %s <%s:%u>: \033[40;31mVencSetCallbacks, param is NULL: %p, %p\033[0m\n"
	.text
	.align	1
	.globl	VencSetCallbacks
	.type	VencSetCallbacks, @function
VencSetCallbacks:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	beq	a0,zero,.L714
	bne	a1,zero,.L715
	.align	1
.L714:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,8
	bgtu	a4,a5,.L713
	mv	a6,a1
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	mv	a5,a0
	lui	a3,%hi(.LANCHOR0+592)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC88)
	lw	a1,24(a1)
	li	a4,1794
	addi	a3,a3,%lo(.LANCHOR0+592)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC88)
	call	printk
	.align	1
.L713:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L715:
	li	a5,4096
	add	a0,a0,a5
	li	s1,0
	sw	a1,-776(a0)
	sw	a2,-772(a0)
	j	.L713
	.size	VencSetCallbacks, .-VencSetCallbacks
	.align	1
	.globl	VencEncppCreate
	.type	VencEncppCreate, @function
VencEncppCreate:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	sw	ra,12(sp)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a4,3
	mv	s1,a5
	bgtu	a3,a4,.L723
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+612)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC21)
	lw	a1,12(a1)
	li	a5,3
	li	a4,2031
	addi	a3,a3,%lo(.LANCHOR0+612)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC21)
	call	printk
	.align	1
.L723:
	li	a0,3
	call	cdc_log_set_level
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,3
	bgtu	a4,a5,.L724
	call	LogVersionInfo.part.0
	.align	1
.L724:
	call	EncppCreate
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	VencEncppCreate, .-VencEncppCreate
	.align	1
	.globl	VencEncppDestroy
	.type	VencEncppDestroy, @function
VencEncppDestroy:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	bne	a0,zero,.L727
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	bgtu	a4,a5,.L726
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+628)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC77)
	lw	a1,24(a5)
	li	a4,2044
	addi	a3,a3,%lo(.LANCHOR0+628)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC77)
	call	printk
	.align	1
.L726:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L727:
	call	EncppDestroy
	j	.L726
	.size	VencEncppDestroy, .-VencEncppDestroy
	.align	1
	.globl	VencAcquireVencVersion
	.type	VencAcquireVencVersion, @function
VencAcquireVencVersion:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	s1,4(sp)
	bne	a0,zero,.L731
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,6
	li	s1,-1
	bgtu	a4,a5,.L730
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+648)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC77)
	lw	a1,24(a5)
	addi	a4,a4,-2041
	addi	a3,a3,%lo(.LANCHOR0+648)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC77)
	call	printk
	.align	1
.L730:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L731:
	li	a5,4096
	add	a0,a0,a5
	lw	s1,-996(a0)
	j	.L730
	.size	VencAcquireVencVersion, .-VencAcquireVencVersion
	.section	.rodata.str1.4
	.align	2
.LC89:
	.string	"%s: %s <%s:%u>: \033[40;31mparam is null, pEncpp %p pInBuffer %p pOutBuffer %p pEncppFunction %p\033[0m\n"
	.text
	.align	1
	.globl	VencEncppFunction
	.type	VencEncppFunction, @function
VencEncppFunction:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	sw	s1,20(sp)
	mv	a5,a0
	mv	a6,a1
	mv	a7,a2
	mv	a4,a3
	beq	a0,zero,.L736
	beq	a1,zero,.L736
	beq	a2,zero,.L736
	bne	a3,zero,.L737
	.align	1
.L736:
	lui	a3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(a3)
	li	a3,6
	li	s1,8
	bgtu	a2,a3,.L735
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a4,0(sp)
	lui	a3,%hi(.LANCHOR0+672)
	li	a4,4096
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC89)
	lw	a1,24(a1)
	addi	a4,a4,-2028
	addi	a3,a3,%lo(.LANCHOR0+672)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC89)
	call	printk
	.align	1
.L735:
	lw	ra,28(sp)
	lw	s0,24(sp)
	mv	a0,s1
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L737:
	call	EncppFunction
	mv	s1,a0
	j	.L735
	.size	VencEncppFunction, .-VencEncppFunction
	.section	.rodata.str1.4
	.align	2
.LC90:
	.string	"%s: %s <%s:%u>: loop do encode cnt exceed maxCnt[10]\n"
	.align	2
.LC91:
	.string	"online[%d] encoder, ret = %d, time = %lld ms, cnt = %d, "
	.align	2
.LC92:
	.string	"pOnlineCxt->eOnlineBufNum = %d"
	.align	2
.LC93:
	.string	"bNeedContinueDoEncode = %d, bHadInFrame = %d, bHadOutFrame = %d, i = %d"
	.align	2
.LC94:
	.string	"%s: %s <%s:%u>: \033[40;31meOnlineBufNum[%d] is error\033[0m\n"
	.text
	.align	1
	.globl	OnlineThreadProcess
	.type	OnlineThreadProcess, @function
OnlineThreadProcess:
	addi	sp,sp,-480
	sw	s0,472(sp)
	sw	s2,464(sp)
	addi	s0,sp,480
	sw	ra,476(sp)
	sw	s1,468(sp)
	sw	s3,460(sp)
	sw	s4,456(sp)
	sw	s5,452(sp)
	sw	s6,448(sp)
	sw	s7,444(sp)
	sw	s8,440(sp)
	sw	s9,436(sp)
	sw	s10,432(sp)
	sw	s11,428(sp)
	sw	a0,-452(s0)
	li	a2,352
	li	a1,0
	addi	a0,s0,-416
	call	memset
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,3
	sw	zero,-436(s0)
	sw	zero,-432(s0)
	sw	zero,-428(s0)
	sw	zero,-424(s0)
	sw	zero,-420(s0)
	lw	a6,-452(s0)
	bgtu	a4,a5,.L751
	lui	a4,%hi(online_thread_num.4)
	lw	a5,%lo(online_thread_num.4)(a4)
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a3,a5,1
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a3,%lo(online_thread_num.4)(a4)
	lui	a2,%hi(.LC0)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+692)
	lui	a0,%hi(.LC71)
	lw	a1,12(a1)
	addi	a4,a4,-1292
	addi	a3,a3,%lo(.LANCHOR0+692)
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC71)
	call	printk
	.align	1
.L751:
	lui	s7,%hi(.LANCHOR0)
	addi	s7,s7,%lo(.LANCHOR0)
	lui	s3,%hi(CDC_LOG_LEVEL_NAME)
	li	s6,0
	lui	s1,%hi(pOnlineCxt)
	addi	s4,s7,692
	addi	s3,s3,%lo(CDC_LOG_LEVEL_NAME)
	.align	1
.L752:
	lw	a5,%lo(pOnlineCxt)(s1)
	li	a2,0
	lw	a0,120(a5)
	li	a3,0
	addi	a1,s0,-436
	addi	s6,s6,1
	call	CdcMessageQueueTryGetMessage
	bne	a0,zero,.L754
	lw	a5,-436(s0)
	lw	s5,-428(s0)
	bne	a5,zero,.L755
	li	a5,4096
	add	a5,s5,a5
	li	a4,1
	.align	1
.L856:
	sw	a4,-900(a5)
	.align	1
.L756:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	lw	s8,-432(s0)
	bgtu	a4,a5,.L767
	lw	a1,8(s3)
	li	a4,4096
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	addi	a4,a4,-1228
	mv	a3,s4
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lw	a3,-436(s0)
	lui	a0,%hi(.LC72)
	addi	a0,a0,%lo(.LC72)
	mv	a4,s6
	mv	a2,s5
	mv	a1,s8
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L767:
	beq	s8,zero,.L754
	mv	a0,s8
	call	up
	.align	1
.L754:
	lw	a5,%lo(pOnlineCxt)(s1)
	li	s5,0
	addi	a3,a5,64
	li	s8,0
	li	a2,4096
	.align	1
.L770:
	lw	a4,0(a5)
	beq	a4,zero,.L769
	add	a4,a4,a2
	lw	a4,-900(a4)
	addi	s5,s5,1
	bnec	a4,2,.L769
	li	s8,1
	.align	1
.L769:
	addi	a5,a5,4
	bne	a3,a5,.L770
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L771
	lw	a1,8(s3)
	li	a4,4096
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	addi	a4,a4,-1213
	mv	a3,s4
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC73)
	addi	a0,a0,%lo(.LC73)
	mv	a1,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L771:
	bgt	s5,zero,.L772
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	s6,3
	bgtu	a5,s6,.L774
	lui	s1,%hi(CDC_LOG_LEVEL_NAME)
	addi	s1,s1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(s1)
	lui	a3,%hi(.LANCHOR0+692)
	li	s4,4096
	lui	s3,%hi(.LC0)
	lui	a0,%hi(.LC74)
	addi	a3,a3,%lo(.LANCHOR0+692)
	mv	a5,s5
	addi	a4,s4,-1209
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC74)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lui	a1,%hi(.LANCHOR0+692)
	addi	a3,a1,%lo(.LANCHOR0+692)
	bgtu	a5,s6,.L774
	lui	a0,%hi(.LC70)
	lw	a1,12(s1)
	addi	a4,s4,-1120
	addi	a2,s3,%lo(.LC0)
	addi	a0,a0,%lo(.LC70)
	call	printk
	.align	1
.L774:
	lw	ra,476(sp)
	lw	s0,472(sp)
	lw	s1,468(sp)
	lw	s2,464(sp)
	lw	s3,460(sp)
	lw	s4,456(sp)
	lw	s5,452(sp)
	lw	s6,448(sp)
	lw	s7,444(sp)
	lw	s8,440(sp)
	lw	s9,436(sp)
	lw	s10,432(sp)
	lw	s11,428(sp)
	li	a0,0
	addi	sp,sp,480
	jr	ra
	.align	1
.L755:
	bnec	a5,1,.L757
	li	a5,4096
	add	a5,s5,a5
	lw	a4,-984(a5)
	beq	a4,zero,.L758
	lw	a0,-980(a5)
	beq	a0,zero,.L758
	lw	a3,-1420(a5)
	beq	a3,zero,.L758
	lw	a5,-768(a5)
	bne	a5,zero,.L758
	lw	a5,136(a4)
	li	a1,1
	jalr	a5
	.align	1
.L758:
	li	a5,4096
	add	a5,s5,a5
	li	a4,2
	j	.L856
	.align	1
.L757:
	bnec	a5,2,.L759
	li	a5,4096
	add	a5,s5,a5
	li	a4,3
	j	.L856
	.align	1
.L759:
	bnec	a5,3,.L760
	mv	a0,s5
	call	doReset.isra.0
	j	.L756
	.align	1
.L760:
	bnec	a5,4,.L761
	lw	a1,-424(s0)
	mv	a0,s5
	call	doFlush.isra.0
	j	.L756
	.align	1
.L761:
	bnec	a5,5,.L762
	lw	a5,%lo(pOnlineCxt)(s1)
	.align	1
.L765:
	lea.w	a3,a5,a0
	lw	a3,0(a3)
	slli	a4,a0,2
	bne	a3,s5,.L763
	li	a3,4096
	add	a3,s5,a3
	lw	a3,-1420(a3)
	bnec	a3,1,.L764
	sw	zero,128(a5)
	.align	1
.L764:
	add	a4,a5,a4
	sw	zero,0(a4)
	lw	a4,68(a5)
	addi	a4,a4,-1
	sw	a4,68(a5)
	j	.L756
	.align	1
.L763:
	addi	a0,a0,1
	bnec	a0,16,.L765
	j	.L756
	.align	1
.L762:
	bnec	a5,6,.L766
	lw	a5,%lo(pOnlineCxt)(s1)
	sw	zero,72(a5)
	j	.L756
	.align	1
.L766:
	bnec	a5,7,.L756
	lw	a5,%lo(pOnlineCxt)(s1)
	sw	zero,88(a5)
	j	.L756
	.align	1
.L772:
	bnec	s8,1,.L777
	li	s5,0
	lui	s9,%hi(.LC0)
	.align	1
.L785:
	lw	a5,%lo(pOnlineCxt)(s1)
	lw	a4,124(a5)
	beq	a4,s5,.L779
	lea.w	a5,a5,s5
	lw	s8,0(a5)
	beq	s8,zero,.L779
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L781
	lw	a1,8(s3)
	li	a4,4096
	lui	a0,%hi(.LC11)
	addi	a4,a4,-1191
	mv	a3,s4
	addi	a2,s9,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC75)
	addi	a0,a0,%lo(.LC75)
	mv	a2,s5
	mv	a1,s8
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L781:
	li	a4,4096
	add	a5,s8,a4
	lw	a3,-900(a5)
	bnec	a3,2,.L779
	lw	a5,%lo(pOnlineCxt)(s1)
	sw	a3,-456(s0)
	lw	a5,128(a5)
	bne	a5,zero,.L813
	call	getCurrentTime
	mv	s10,a0
	mv	a0,s8
	mv	s11,a1
	call	encodeOneFrame
	sw	a0,-452(s0)
	call	getCurrentTime
	lw	a2,-452(s0)
	mv	s8,a0
	bne	a2,zero,.L779
	lw	a2,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lw	a3,-456(s0)
	li	a4,4096
	bgtu	a2,a3,.L779
	sw	a1,-452(s0)
	lui	a0,%hi(.LC11)
	lw	a1,8(s3)
	addi	a4,a4,-1182
	mv	a3,s4
	addi	a2,s9,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lw	a5,-452(s0)
	sub	a0,s8,s10
	sub	a1,a5,s11
	sgtu	s8,a0,s8
	li	a2,1000
	li	a3,0
	sub	a1,a1,s8
	call	__divdi3
	mv	a4,a0
	lui	a0,%hi(.LC76)
	mv	a5,a1
	addi	a0,a0,%lo(.LC76)
	mv	a6,s6
	li	a2,0
	mv	a1,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L779:
	addi	s5,s5,1
	bnec	s5,16,.L785
	lw	a4,%lo(pOnlineCxt)(s1)
	lw	a5,124(a4)
	blt	a5,zero,.L787
	lea.w	a5,a4,a5
	lw	s5,0(a5)
	beq	s5,zero,.L787
	li	s11,4096
	add	a5,s5,s11
	lw	a5,-900(a5)
	bnec	a5,2,.L787
	sw	a5,-456(s0)
	call	getCurrentTime
	mv	s8,a0
	mv	a0,s5
	mv	s9,a1
	call	encodeOneFrame
	sw	a0,-452(s0)
	call	getCurrentTime
	lw	a4,-452(s0)
	mv	s5,a0
	mv	s10,a1
	bne	a4,zero,.L787
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lw	a5,-456(s0)
	bgtu	a4,a5,.L790
	lw	a1,8(s3)
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	addi	a4,s11,-1142
	mv	a3,s4
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	sub	a0,s5,s8
	sgtu	s5,a0,s5
	sub	a1,s10,s9
	li	a2,1000
	li	a3,0
	sub	a1,a1,s5
	call	__divdi3
	lw	a3,%lo(pOnlineCxt)(s1)
	mv	a4,a0
	mv	a5,a1
	lui	a0,%hi(.LC91)
	lw	a1,124(a3)
	addi	a0,a0,%lo(.LC91)
	mv	a6,s6
	li	a2,0
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L787:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L790
	lw	a1,8(s3)
	li	a4,4096
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	addi	a4,a4,-1135
	mv	a3,s4
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lw	a5,%lo(pOnlineCxt)(s1)
	lui	a0,%hi(.LC92)
	lw	a1,128(a5)
	addi	a0,a0,%lo(.LC92)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L790:
	lw	a0,%lo(pOnlineCxt)(s1)
	lw	s5,128(a0)
	bnec	s5,1,.L792
	sw	zero,-440(s0)
	sw	zero,88(a0)
	sw	zero,72(a0)
	addi	a0,a0,76
	call	mutex_lock
	lw	a0,%lo(pOnlineCxt)(s1)
	li	s10,0
	addi	a0,a0,92
	li	s8,0
	li	s9,0
	li	s11,4096
	call	mutex_lock
	.align	1
.L795:
	lw	a5,%lo(pOnlineCxt)(s1)
	lea.w	a5,a5,s9
	lw	a0,0(a5)
	beq	a0,zero,.L793
	add	a5,a0,s11
	lw	a4,-900(a5)
	bnec	a4,2,.L793
	lw	a5,-1420(a5)
	bne	a5,zero,.L794
	call	VencGetValidInputBufNum
	ble	a0,zero,.L793
	li	s8,1
	.align	1
.L793:
	addi	s9,s9,1
	bnec	s9,16,.L795
	or	s8,s8,s10
	bne	s8,zero,.L814
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L797
	lw	a1,8(s3)
	li	a4,4096
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	addi	a4,a4,-1627
	addi	a3,s7,712
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC85)
	addi	a0,a0,%lo(.LC85)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L797:
	lw	a5,%lo(pOnlineCxt)(s1)
	li	a4,1
	sw	a4,72(a5)
	sw	a4,88(a5)
	.align	1
.L796:
	lw	a0,%lo(pOnlineCxt)(s1)
	addi	a0,a0,92
	call	mutex_unlock
	lw	a0,%lo(pOnlineCxt)(s1)
	addi	a0,a0,76
	call	mutex_unlock
	bnec	s5,1,.L752
	.align	1
.L777:
	lw	a5,%lo(pOnlineCxt)(s1)
	li	a1,200
	lw	a0,120(a5)
	li	a2,0
	call	CdcMessageQueueWaitMessage
	j	.L752
	.align	1
.L813:
	li	s10,10
	.align	1
.L782:
	call	getCurrentTime
	sw	a0,-452(s0)
	mv	a0,s8
	sw	a1,-456(s0)
	call	encodeOneFrame
	mv	s11,a0
	call	getCurrentTime
	bne	s11,zero,.L783
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a4,2
	bgtu	a3,a4,.L783
	lui	a5,%hi(.LC11)
	sw	a0,-460(s0)
	sw	a1,-464(s0)
	li	a4,4096
	lw	a1,8(s3)
	addi	a4,a4,-1168
	mv	a3,s4
	addi	a2,s9,%lo(.LC0)
	addi	a0,a5,%lo(.LC11)
	call	printk
	lw	a3,-452(s0)
	lw	a5,-460(s0)
	lw	a6,-464(s0)
	lw	a2,-456(s0)
	sub	a0,a5,a3
	sub	a1,a6,a2
	sgtu	a5,a0,a5
	li	a2,1000
	li	a3,0
	sub	a1,a1,a5
	call	__divdi3
	lui	a3,%hi(.LC76)
	mv	a4,a0
	mv	a5,a1
	addi	a0,a3,%lo(.LC76)
	mv	a6,s6
	li	a2,0
	mv	a1,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L783:
	addi	s10,s10,-1
	bne	s10,zero,.L784
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,5
	bgtu	a4,a5,.L779
	lw	a1,20(s3)
	li	a4,4096
	lui	a0,%hi(.LC90)
	addi	a4,a4,-1164
	mv	a3,s4
	addi	a2,s9,%lo(.LC0)
	addi	a0,a0,%lo(.LC90)
	call	printk
	j	.L779
	.align	1
.L784:
	beq	s11,zero,.L782
	j	.L779
	.align	1
.L794:
	addi	a2,s0,-440
	li	a1,1296
	call	VencGetParameter
	lw	a5,-440(s0)
	bne	a5,zero,.L793
	li	s10,1
	j	.L793
	.align	1
.L814:
	li	s5,0
	j	.L796
	.align	1
.L792:
	andi	a5,s5,-3
	bne	a5,zero,.L800
	sw	zero,-440(s0)
	sw	zero,88(a0)
	sw	zero,72(a0)
	addi	a0,a0,76
	sw	zero,-444(s0)
	call	mutex_lock
	lw	a0,%lo(pOnlineCxt)(s1)
	li	s5,0
	addi	a0,a0,92
	call	mutex_lock
	addi	a1,s7,736
	li	s9,0
	li	s10,0
	li	s8,0
	sw	zero,-456(s0)
	sw	a1,-460(s0)
	.align	1
.L807:
	lw	a5,%lo(pOnlineCxt)(s1)
	lea.w	a5,a5,s8
	lw	a5,0(a5)
	beq	a5,zero,.L801
	li	a4,4096
	add	a4,a5,a4
	lw	a3,-900(a4)
	bnec	a3,2,.L801
	li	a1,1296
	mv	a0,a5
	addi	a2,s0,-440
	sw	a4,-468(s0)
	sw	a5,-464(s0)
	call	VencGetParameter
	lw	a4,-468(s0)
	lw	a1,-440(s0)
	lw	s11,-1420(a4)
	sw	a1,-452(s0)
	lw	a5,-464(s0)
	bne	s11,zero,.L802
	mv	a0,a5
	addi	s10,s10,1
	call	VencGetValidInputBufNum
	bgt	a0,zero,.L803
	.align	1
.L804:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L801
	lui	a1,%hi(.LC0)
	addi	a2,a1,%lo(.LC0)
	lui	a5,%hi(.LC11)
	lw	a3,-460(s0)
	lw	a1,8(s3)
	li	a4,4096
	addi	a4,a4,-1709
	addi	a0,a5,%lo(.LC11)
	call	printk
	lw	a3,-452(s0)
	lui	a5,%hi(.LC93)
	addi	a0,a5,%lo(.LC93)
	mv	a4,s8
	seqz	a3,a3
	mv	a2,s11
	mv	a1,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L801:
	addi	s8,s8,1
	bnec	s8,16,.L807
	bne	s10,zero,.L808
	bnec	s9,1,.L808
	bne	s5,zero,.L809
	lw	a2,-456(s0)
	li	s5,1
	bnec	a2,1,.L810
	.align	1
.L809:
	lw	a0,%lo(pOnlineCxt)(s1)
	addi	a0,a0,92
	call	mutex_unlock
	lw	a0,%lo(pOnlineCxt)(s1)
	addi	a0,a0,76
	call	mutex_unlock
	bne	s5,zero,.L752
	j	.L777
	.align	1
.L802:
	lw	a4,-1000(a4)
	addi	s9,s9,1
	beqc	a4,1,.L805
	addi	a2,s0,-444
	li	a1,1302
	mv	a0,a5
	call	VencGetParameter
	.align	1
.L805:
	lw	a4,-440(s0)
	lw	a5,-444(s0)
	bne	a4,zero,.L806
	li	a3,1
	sw	a3,-456(s0)
	.align	1
.L806:
	li	s11,0
	bnec	a5,1,.L804
	.align	1
.L803:
	lw	a2,-452(s0)
	li	s11,1
	bne	a2,zero,.L804
	li	s5,1
	j	.L804
	.align	1
.L808:
	bne	s5,zero,.L809
	.align	1
.L810:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L811
	lw	a1,8(s3)
	li	a4,4096
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC11)
	addi	a4,a4,-1687
	addi	a3,s7,736
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC11)
	call	printk
	lui	a0,%hi(.LC85)
	addi	a0,a0,%lo(.LC85)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC13)
	addi	a0,a0,%lo(.LC13)
	call	printk
	.align	1
.L811:
	lw	a5,%lo(pOnlineCxt)(s1)
	li	a4,1
	li	s5,0
	sw	a4,72(a5)
	sw	a4,88(a5)
	j	.L809
	.align	1
.L800:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,6
	bgtu	a4,a5,.L752
	lw	a1,24(s3)
	li	a4,4096
	lui	a2,%hi(.LC0)
	lui	a0,%hi(.LC94)
	mv	a5,s5
	addi	a4,a4,-1129
	mv	a3,s4
	addi	a2,a2,%lo(.LC0)
	addi	a0,a0,%lo(.LC94)
	call	printk
	j	.L752
	.size	OnlineThreadProcess, .-OnlineThreadProcess
	.globl	video_encoder_devices
	.globl	OnlineMutex
	.globl	gVencoderRegCnt
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.36, @object
	.size	__FUNCTION__.36, 17
__FUNCTION__.36:
	.string	"flushInputBuffer"
	.zero	3
	.type	__FUNCTION__.39, @object
	.size	__FUNCTION__.39, 15
__FUNCTION__.39:
	.string	"LogVersionInfo"
	.zero	1
	.type	__FUNCTION__.33, @object
	.size	__FUNCTION__.33, 22
__FUNCTION__.33:
	.string	"cbVcs_inputBufferDone"
	.zero	2
	.type	__FUNCTION__.37, @object
	.size	__FUNCTION__.37, 19
__FUNCTION__.37:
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
	.type	__FUNCTION__.41, @object
	.size	__FUNCTION__.41, 16
__FUNCTION__.41:
	.string	"updateSpeedInfo"
	.type	__FUNCTION__.40, @object
	.size	__FUNCTION__.40, 11
__FUNCTION__.40:
	.string	"VencCreate"
	.zero	1
	.type	__FUNCTION__.38, @object
	.size	__FUNCTION__.38, 12
__FUNCTION__.38:
	.string	"VencDestroy"
	.type	__FUNCTION__.35, @object
	.size	__FUNCTION__.35, 9
__FUNCTION__.35:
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
	.type	__FUNCTION__.42, @object
	.size	__FUNCTION__.42, 15
__FUNCTION__.42:
	.string	"encodeOneFrame"
	.zero	1
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 21
__FUNCTION__.0:
	.string	"OfflineThreadProcess"
	.zero	3
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 24
__FUNCTION__.7:
	.string	"OnlineThreadProcess_new"
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 19
__FUNCTION__.5:
	.string	"encodeOneFrame_new"
	.zero	1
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
	.type	__FUNCTION__.34, @object
	.size	__FUNCTION__.34, 29
__FUNCTION__.34:
	.string	"cbVcs_checkIsReadyToDoEncode"
	.zero	3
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
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 20
__FUNCTION__.3:
	.string	"OnlineThreadProcess"
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 24
__FUNCTION__.2:
	.string	"checkIsReady_online1Buf"
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 24
__FUNCTION__.1:
	.string	"checkIsReady_online2Buf"
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	video_encoder_devices, @object
	.size	video_encoder_devices, 20
video_encoder_devices:
	.word	video_encoder_h264_ver2
	.word	video_encoder_jpeg
	.word	video_encoder_h264_ver2
	.word	0
	.word	0
	.type	OnlineMutex, @object
	.size	OnlineMutex, 12
OnlineMutex:
	.word	0
	.word	OnlineMutex+4
	.word	OnlineMutex+4
	.section	.sbss,"aw",@nobits
	.align	2
	.type	online_thread_num.4, @object
	.size	online_thread_num.4, 4
online_thread_num.4:
	.zero	4
	.type	online_thread_num.8, @object
	.size	online_thread_num.8, 4
online_thread_num.8:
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
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 8
__FUNCTION__.6:
	.string	"doFlush"
	.section	___ksymtab+SetVeResume,"a"
	.align	2
	.type	__ksymtab_SetVeResume, @object
	.size	__ksymtab_SetVeResume, 12
__ksymtab_SetVeResume:
	.word	SetVeResume
	.word	__kstrtab_SetVeResume
	.word	0
	.section	___ksymtab+SetVeSuspend,"a"
	.align	2
	.type	__ksymtab_SetVeSuspend, @object
	.size	__ksymtab_SetVeSuspend, 12
__ksymtab_SetVeSuspend:
	.word	SetVeSuspend
	.word	__kstrtab_SetVeSuspend
	.word	0
	.section	__ksymtab_strings,"a"
	.type	__kstrtab_SetVeResume, @object
	.size	__kstrtab_SetVeResume, 12
__kstrtab_SetVeResume:
	.string	"SetVeResume"
	.type	__kstrtab_SetVeSuspend, @object
	.size	__kstrtab_SetVeSuspend, 13
__kstrtab_SetVeSuspend:
	.string	"SetVeSuspend"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
