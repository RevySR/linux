	.option nopic
	.text
	.align	1
	.globl	VeGetChipId
	.type	VeGetChipId, @function
VeGetChipId:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a0,112(a0)
	addi	sp,sp,16
	jr	ra
	.size	VeGetChipId, .-VeGetChipId
	.align	1
	.globl	VeGetIcVeVersion
	.type	VeGetIcVeVersion, @function
VeGetIcVeVersion:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a1,108(a0)
	lw	a0,104(a0)
	addi	sp,sp,16
	jr	ra
	.size	VeGetIcVeVersion, .-VeGetIcVeVersion
	.align	1
	.globl	VeGetDramType
	.type	VeGetDramType, @function
VeGetDramType:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a0,124(a0)
	addi	sp,sp,16
	jr	ra
	.size	VeGetDramType, .-VeGetDramType
	.align	1
	.globl	VeGetPhyOffset
	.type	VeGetPhyOffset, @function
VeGetPhyOffset:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a0,128(a0)
	addi	sp,sp,16
	jr	ra
	.size	VeGetPhyOffset, .-VeGetPhyOffset
	.align	1
	.type	VeGetEncoderVersion, @function
VeGetEncoderVersion:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a0,76(a0)
	addi	sp,sp,16
	jr	ra
	.size	VeGetEncoderVersion, .-VeGetEncoderVersion
	.align	1
	.type	ve_get_int_ret, @function
ve_get_int_ret:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	a0,888(a0)
	addi	sp,sp,16
	jr	ra
	.size	ve_get_int_ret, .-ve_get_int_ret
	.align	1
	.type	ve_need_more_timeout_time, @function
ve_need_more_timeout_time:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	sw	a1,vcu_wait_time_s,a5
	addi	sp,sp,16
	jr	ra
	.size	ve_need_more_timeout_time, .-ve_need_more_timeout_time
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: **** VeSetEnableAfbcFlag: %d\n"
	.text
	.align	1
	.globl	VeSetEnableAfbcFlag
	.type	VeSetEnableAfbcFlag, @function
VeSetEnableAfbcFlag:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,3
	mv	s1,a0
	mv	a5,a1
	bleu	a3,a4,.L19
.L17:
	sw	a5,16(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L19:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	addi	a4,a4,-1553
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	sw	a5,-20(s0)
	call	_printk
	lw	a5,-20(s0)
	j	.L17
	.size	VeSetEnableAfbcFlag, .-VeSetEnableAfbcFlag
	.section	.rodata.str1.4
	.align	2
.LC2:
	.string	"%s: %s <%s:%u>: **** VeSetAdjustDramSpeedFlag: %d\n"
	.text
	.align	1
	.globl	VeSetAdjustDramSpeedFlag
	.type	VeSetAdjustDramSpeedFlag, @function
VeSetAdjustDramSpeedFlag:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,3
	mv	s1,a0
	mv	a5,a1
	bleu	a3,a4,.L23
.L21:
	sw	a5,144(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L23:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	li	a4,4096
	addi	a4,a4,-1544
	lla	a3,.LANCHOR0+20
	lla	a2,.LC0
	lla	a0,.LC2
	sw	a5,-20(s0)
	call	_printk
	lw	a5,-20(s0)
	j	.L21
	.size	VeSetAdjustDramSpeedFlag, .-VeSetAdjustDramSpeedFlag
	.align	1
	.type	enableEncoder, @function
enableEncoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	lw	a0,68(a0)
	call	mutex_lock
	lw	a3,104(s1)
	li	a5,4096
	addi	a5,a5,1571
	andi	a2,a3,-65
	lw	a4,84(s1)
	lw	a1,108(s1)
	beq	a2,a5,.L34
.L30:
	li	a5,4096
	addi	a5,a5,1573
	beq	a3,a5,.L35
.L31:
	li	a5,4096
	addi	a5,a5,1617
	beq	a3,a5,.L36
.L28:
	lw	a5,0(a4)
	ori	a5,a5,64
	sw	a5,0(a4)
	lw	a5,32(s1)
	bne	a5,zero,.L29
	lw	a5,0(a4)
	ori	a5,a5,128
	sw	a5,0(a4)
.L29:
	lw	a0,68(s1)
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L35:
	bne	a1,zero,.L31
.L25:
	lw	a5,0(a4)
	andi	a5,a5,-16
	ori	a5,a5,11
	sw	a5,0(a4)
.L37:
	lw	a0,68(s1)
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L34:
	bne	a1,zero,.L30
	lw	a5,0(a4)
	andi	a5,a5,-16
	ori	a5,a5,11
	sw	a5,0(a4)
	j	.L37
.L36:
	bne	a1,zero,.L28
	j	.L25
	.size	enableEncoder, .-enableEncoder
	.align	1
	.globl	VeUnLock
	.type	VeUnLock, @function
VeUnLock:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,88(a0)
	li	a5,1
	li	s2,0
	beq	a4,a5,.L38
	sw	s1,4(sp)
	lw	a5,4(a0)
	mv	s1,a0
	bne	a5,zero,.L48
	lw	a5,0(a0)
	li	s2,-1
	bne	a5,zero,.L49
.L42:
	mv	a0,s1
	li	a1,0
	call	veEnvDynamicClk
	lw	s1,4(sp)
.L38:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s2
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L49:
	lw	a5,120(a0)
	beq	a5,zero,.L43
	lw	a0,168(a0)
	li	s2,0
	call	mutex_unlock
	j	.L42
.L48:
	lw	a0,164(a0)
	li	s2,0
	call	mutex_unlock
	j	.L42
.L43:
	lw	a0,160(a0)
	li	s2,0
	call	mutex_unlock
	j	.L42
	.size	VeUnLock, .-VeUnLock
	.section	.rodata.str1.4
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC4:
	.string	"*************** nGroupSize = %d nGroupId %d**************"
	.align	2
.LC5:
	.string	"\n"
	.align	2
.LC6:
	.string	"%s: %s <%s:%u>: \033[40;31mmatch nGroupId and register addr failed, id = %d\033[0m\n"
	.text
	.align	1
	.type	getGroupRegAddr_fromRegMap, @function
getGroupRegAddr_fromRegMap:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	lw	a5,80(a0)
	li	a4,3
	lw	s3,56(a0)
	mv	s1,a1
	beq	a5,a4,.L77
	li	a4,2
	beq	a5,a4,.L58
	li	a3,0
	lla	a4,.LANCHOR0+692
	li	a5,0
	li	a2,11
	beq	a3,s1,.L65
.L78:
	addi	a5,a5,1
	beq	a5,a2,.L66
	lw	a3,0(a4)
	addi	a4,a4,28
	bne	a3,s1,.L78
.L65:
	slli	a4,a5,3
	sub	a5,a4,a5
	slli	a5,a5,2
	lla	a4,.LANCHOR0
	add	a5,a4,a5
	lw	a5,688(a5)
	add	a0,s3,a5
.L50:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L58:
	sw	s4,8(sp)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	bleu	a4,a5,.L79
.L60:
	li	a3,0
	lla	a4,.LANCHOR0+1000
	li	a5,0
	li	a2,23
	beq	a3,s1,.L61
.L80:
	addi	a5,a5,1
	beq	a5,a2,.L62
	lw	a3,0(a4)
	addi	a4,a4,28
	bne	a3,s1,.L80
.L61:
	slli	a4,a5,3
	sub	a5,a4,a5
	slli	a5,a5,2
	lla	a4,.LANCHOR0
	add	a5,a4,a5
	lw	a5,996(a5)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s4,8(sp)
	lw	s1,20(sp)
	add	a0,s3,a5
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L77:
	sw	s2,16(sp)
	sw	s4,8(sp)
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,2
	mv	s2,a0
	bleu	a4,a5,.L81
	bne	s1,zero,.L53
.L86:
	lw	a5,0(s2)
	li	s1,20
	bne	a5,zero,.L53
	lw	s1,4(s2)
	beq	s1,zero,.L53
	li	s1,21
.L53:
	li	a3,20
	lla	a4,.LANCHOR0+104
	li	a5,0
	li	a2,21
	beq	s1,a3,.L54
.L82:
	addi	a5,a5,1
	beq	a5,a2,.L55
	lw	a3,0(a4)
	addi	a4,a4,28
	bne	s1,a3,.L82
.L54:
	slli	a4,a5,3
	sub	a5,a4,a5
	slli	a5,a5,2
	lla	a4,.LANCHOR0
	add	a5,a4,a5
	lw	a5,100(a5)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
	lw	s1,20(sp)
	add	a0,s3,a5
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L66:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L83
	li	a0,0
	j	.L50
.L55:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L84
	lw	s2,16(sp)
	lw	s4,8(sp)
	li	a0,0
	j	.L50
.L62:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L85
	lw	s4,8(sp)
	li	a0,0
	j	.L50
.L83:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1825
	mv	a5,s1
	lla	a3,.LANCHOR0+48
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	li	a0,0
	j	.L50
.L81:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1777
	lla	a3,.LANCHOR0+48
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC4
	mv	a2,s1
	li	a1,21
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	bne	s1,zero,.L53
	j	.L86
.L84:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1789
	mv	a5,s1
	lla	a3,.LANCHOR0+48
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	lw	s2,16(sp)
	lw	s4,8(sp)
	li	a0,0
	j	.L50
.L79:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1800
	lla	a3,.LANCHOR0+48
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s1
	li	a1,23
	lla	a0,.LC4
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L60
.L85:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1808
	mv	a5,s1
	lla	a3,.LANCHOR0+48
	lla	a2,.LC0
	lla	a0,.LC6
	call	_printk
	lw	s4,8(sp)
	li	a0,0
	j	.L50
	.size	getGroupRegAddr_fromRegMap, .-getGroupRegAddr_fromRegMap
	.section	.rodata.str1.4
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: \033[40;31m[dbytest]nGroupId %d, addr 0x%lx\033[0m\n"
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: \033[40;31mvir buffer pRegBuf is NULL\033[0m\n"
	.text
	.align	1
	.globl	VeGetGroupRegAddr
	.type	VeGetGroupRegAddr, @function
VeGetGroupRegAddr:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	li	a3,1
	mv	s1,a1
	beq	a2,a3,.L121
	li	a5,24
	mv	a4,a0
	bgtu	a1,a5,.L91
	li	a5,17035264
	addi	a5,a5,1316
	srl	a5,a5,a1
	andi	a5,a5,1
	lw	a2,88(a0)
	beq	a5,zero,.L92
	beq	a2,a3,.L122
.L91:
	mv	a1,s1
	mv	a0,a4
	call	getGroupRegAddr_fromRegMap
	mv	a6,a0
.L87:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	mv	a0,a6
	addi	sp,sp,32
	jr	ra
.L92:
	lw	a1,104(a0)
	li	a5,135168
	addi	a5,a5,800
	bne	a1,a5,.L91
	lw	a1,108(a0)
	li	a5,208896
	addi	a5,a5,784
	bne	a1,a5,.L91
	bne	s1,zero,.L91
	bne	a2,a3,.L91
	lw	a5,0(a0)
	bne	a5,a2,.L91
	lw	a5,92(a0)
	addi	a6,a5,128
	bne	a5,zero,.L87
.L95:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L123
.L114:
	li	a6,0
.L125:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	mv	a0,a6
	addi	sp,sp,32
	jr	ra
.L122:
	lw	a6,92(a0)
	beq	a6,zero,.L95
	li	a5,8
	ble	a1,a5,.L124
	addi	s1,a1,-10
	li	a5,14
	bgtu	s1,a5,.L114
	lla	a4,.L104
	slli	s1,s1,2
	add	s1,s1,a4
	lw	a5,0(s1)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L104:
	.word	.L109-.L104
	.word	.L114-.L104
	.word	.L87-.L104
	.word	.L107-.L104
	.word	.L107-.L104
	.word	.L107-.L104
	.word	.L109-.L104
	.word	.L109-.L104
	.word	.L114-.L104
	.word	.L114-.L104
	.word	.L114-.L104
	.word	.L114-.L104
	.word	.L114-.L104
	.word	.L105-.L104
	.word	.L103-.L104
	.text
.L109:
	addi	a6,a6,640
	j	.L87
.L121:
	call	getGroupRegAddr_fromRegMap
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	mv	a6,a0
	bgtu	a4,a5,.L87
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	sw	a0,-20(s0)
	mv	a5,s1
	addi	a4,a4,-1808
	lla	a3,.LANCHOR0+1616
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	a6,-20(s0)
	j	.L87
.L124:
	ble	a1,a2,.L114
	li	a5,292
	srl	a5,a5,a1
	andi	a5,a5,1
	addi	a6,a6,384
	neg	a5,a5
	and	a6,a6,a5
	j	.L87
.L107:
	addi	a6,a6,384
	j	.L87
.L105:
	addi	a6,a6,896
	j	.L87
.L103:
	addi	a6,a6,1152
	j	.L87
.L123:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1717
	lla	a3,.LANCHOR0+1636
	lla	a2,.LC0
	lla	a0,.LC8
	call	_printk
	li	a6,0
	j	.L125
	.size	VeGetGroupRegAddr, .-VeGetGroupRegAddr
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"afbc_flag = %d, nEnableAfbcFlag = %d"
	.text
	.align	1
	.type	enableDecoder, @function
enableDecoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	lw	a0,68(a0)
	call	mutex_lock
	lw	a5,8(s1)
	li	a4,23
	lw	s2,84(s1)
	addi	a5,a5,-257
	bgtu	a5,a4,.L127
	lla	a4,.L129
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L129:
	.word	.L137-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L127-.L129
	.word	.L136-.L129
	.word	.L127-.L129
	.word	.L130-.L129
	.word	.L134-.L129
	.word	.L133-.L129
	.word	.L130-.L129
	.word	.L134-.L129
	.word	.L130-.L129
	.word	.L134-.L129
	.text
.L134:
	lw	a5,0(s2)
	andi	a5,a5,-16
	ori	a5,a5,4
	sw	a5,0(s2)
.L138:
	lw	a4,16(s1)
	li	a5,1
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	beq	a4,a5,.L183
.L140:
	li	a5,2
	bleu	a3,a5,.L184
.L156:
	lw	a0,68(s1)
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L130:
	lw	a5,0(s2)
	andi	a5,a5,-16
	ori	a5,a5,1
	sw	a5,0(s2)
	lw	a4,16(s1)
	li	a5,1
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	bne	a4,a5,.L140
.L183:
	lw	a4,104(s1)
	li	a5,73728
	addi	a5,a5,17
	lw	a2,108(s1)
	beq	a4,a5,.L185
.L161:
	li	a5,208896
	addi	a5,a5,272
	bgtu	a2,a5,.L143
	beq	a2,a5,.L186
.L162:
	li	a5,73728
	addi	a5,a5,16
	beq	a4,a5,.L187
.L163:
	li	a5,73728
	addi	a5,a5,17
	beq	a4,a5,.L188
.L164:
	li	a5,73728
	addi	a5,a5,16
	bne	a4,a5,.L140
	li	a5,196608
	addi	a5,a5,528
	bne	a2,a5,.L140
	lw	a5,8(s1)
	li	a4,1
	addi	a5,a5,-277
	bgtu	a5,a4,.L140
.L157:
	li	a5,2
	bleu	a3,a5,.L159
.L160:
	lw	a5,0(s2)
	li	a4,536870912
	li	a2,4096
	ori	a5,a5,16
	sw	a5,0(s2)
	lw	a5,0(s2)
	li	a3,-67108864
	addi	a3,a3,-1
	or	a5,a5,a4
	sw	a5,0(s2)
	lw	a5,0(s2)
	li	a4,-134217728
	addi	a4,a4,-1
	or	a5,a5,a2
	sw	a5,0(s2)
	lw	a5,0(s2)
	and	a5,a5,a3
	sw	a5,0(s2)
	lw	a5,0(s2)
	and	a5,a5,a4
	sw	a5,0(s2)
	j	.L156
.L127:
	lw	a5,0(s2)
	andi	a5,a5,-16
	sw	a5,0(s2)
	j	.L138
.L186:
	li	a5,73728
	addi	a5,a5,17
	bleu	a4,a5,.L162
.L143:
	li	a5,73728
	addi	a5,a5,17
	beq	a4,a5,.L189
.L165:
	li	a5,73728
	addi	a5,a5,17
	bne	a4,a5,.L140
	li	a5,208896
	addi	a5,a5,784
	bne	a2,a5,.L140
.L169:
	lw	a5,8(s1)
	li	a4,1
	addi	a2,a5,-277
	bleu	a2,a4,.L157
	li	a4,275
	bne	a5,a4,.L140
	j	.L157
.L133:
	lw	a5,0(s2)
	andi	a5,a5,-16
	ori	a5,a5,3
	sw	a5,0(s2)
	j	.L138
.L137:
	lw	a5,116(s1)
	beq	a5,zero,.L127
	lw	a5,0(s2)
	ori	a5,a5,32
	sw	a5,0(s2)
	j	.L138
.L136:
	lw	a5,0(s2)
	andi	a5,a5,-16
	ori	a5,a5,2
	sw	a5,0(s2)
	j	.L138
.L187:
	li	a5,200704
	addi	a5,a5,16
	bne	a2,a5,.L163
	lw	a4,8(s1)
	li	a5,278
	bne	a4,a5,.L140
	j	.L157
.L189:
	li	a5,208896
	addi	a5,a5,528
	bne	a2,a5,.L165
	j	.L169
.L188:
	li	a5,208896
	addi	a5,a5,16
	bne	a2,a5,.L164
.L141:
	lw	a5,8(s1)
	li	a4,5
	addi	a5,a5,-275
	bgtu	a5,a4,.L140
	li	a4,45
	srl	a5,a4,a5
	andi	a5,a5,1
	bne	a5,zero,.L157
	j	.L140
.L185:
	li	a5,208896
	addi	a5,a5,272
	bne	a2,a5,.L161
	j	.L141
.L184:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1135
	lla	a3,.LANCHOR0+1664
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a2,16(s1)
	li	a1,0
	lla	a0,.LC9
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L156
.L159:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1135
	lla	a3,.LANCHOR0+1664
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a2,16(s1)
	li	a1,1
	lla	a0,.LC9
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L160
	.size	enableDecoder, .-enableDecoder
	.section	.rodata.str1.4
	.align	2
.LC10:
	.string	"here, pVeContext->nDdrMode = %d"
	.text
	.align	1
	.globl	VeSetDramType
	.type	VeSetDramType, @function
VeSetDramType:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s2,a0
	lw	a0,68(a0)
	call	mutex_lock
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	lw	s1,84(s2)
	bleu	a4,a5,.L210
.L191:
	lw	a5,124(s2)
	li	a4,6
	bgtu	a5,a4,.L192
	lla	a4,.L194
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L194:
	.word	.L199-.L194
	.word	.L198-.L194
	.word	.L198-.L194
	.word	.L202-.L194
	.word	.L196-.L194
	.word	.L195-.L194
	.word	.L193-.L194
	.text
.L196:
	lw	a4,104(s2)
	li	a5,135168
	addi	a5,a5,272
	lw	a3,108(s2)
	beq	a4,a5,.L211
.L207:
	li	a5,135168
	addi	a5,a5,528
	beq	a4,a5,.L212
.L202:
	lw	a5,0(s1)
	li	a4,-196608
	addi	a4,a4,-1
	and	a5,a5,a4
	li	a4,131072
	or	a5,a5,a4
	sw	a5,0(s1)
.L192:
	lw	a5,0(s1)
	li	a4,-196608
	addi	a4,a4,-1
	and	a5,a5,a4
	li	a4,65536
	or	a5,a5,a4
	sw	a5,0(s1)
	lw	a5,0(s1)
	li	a3,-1048576
	addi	a3,a3,-1
	slli	a5,a5,1
	srli	a5,a5,1
	sw	a5,0(s1)
	lw	a5,0(s1)
	li	a4,-1073741824
	addi	a4,a4,-1
	and	a5,a5,a3
	sw	a5,0(s1)
	lw	a5,0(s1)
	and	a5,a5,a4
	sw	a5,0(s1)
	lw	a0,68(s2)
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L198:
	lw	a5,0(s1)
	li	a4,-196608
	addi	a4,a4,-1
	and	a5,a5,a4
	li	a4,65536
	or	a5,a5,a4
	sw	a5,0(s1)
	j	.L192
.L195:
	lw	a4,104(s2)
	li	a5,135168
	addi	a5,a5,272
	lw	a3,108(s2)
	beq	a4,a5,.L213
.L208:
	li	a5,135168
	addi	a5,a5,528
	beq	a4,a5,.L214
.L205:
	lw	a5,0(s1)
	li	a4,196608
	or	a5,a5,a4
	sw	a5,0(s1)
.L206:
	lw	a5,0(s1)
	li	a4,1048576
	or	a5,a5,a4
	sw	a5,0(s1)
	j	.L192
.L193:
	lw	a5,0(s1)
	li	a3,196608
	li	a4,1048576
	or	a5,a5,a3
	sw	a5,0(s1)
	lw	a5,0(s1)
	or	a5,a5,a4
	sw	a5,0(s1)
	j	.L192
.L199:
	lw	a5,0(s1)
	li	a4,-196608
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,0(s1)
	j	.L192
.L212:
	li	a5,135168
	addi	a5,a5,272
	bne	a3,a5,.L202
.L200:
	lw	a5,0(s1)
	li	a4,196608
	or	a5,a5,a4
	sw	a5,0(s1)
	j	.L192
.L211:
	li	a5,196608
	addi	a5,a5,273
	bne	a3,a5,.L207
	j	.L200
.L213:
	li	a5,196608
	addi	a5,a5,273
	bne	a3,a5,.L208
.L203:
	lw	a5,0(s1)
	li	a4,-196608
	addi	a4,a4,-1
	and	a5,a5,a4
	li	a4,131072
	or	a5,a5,a4
	sw	a5,0(s1)
	j	.L206
.L214:
	li	a5,135168
	addi	a5,a5,272
	bne	a3,a5,.L205
	j	.L203
.L210:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1746
	lla	a3,.LANCHOR0+1680
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a1,124(s2)
	lla	a0,.LC10
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L191
	.size	VeSetDramType, .-VeSetDramType
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: \033[40;31mthe set ddr mode %d is unknow\n\033[0m\n"
	.text
	.align	1
	.globl	VeSetDdrMode
	.type	VeSetDdrMode, @function
VeSetDdrMode:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	sw	a1,124(a0)
	li	a4,10
	mv	s1,a0
	bleu	a1,a4,.L216
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L219
.L217:
	li	a5,5
	sw	a5,124(s1)
.L216:
	mv	a0,s1
	call	VeSetDramType
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L219:
	lla	a4,CDC_LOG_LEVEL_NAME
	mv	a5,a1
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-1688
	lla	a3,.LANCHOR0+1696
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	j	.L217
	.size	VeSetDdrMode, .-VeSetDdrMode
	.align	1
	.globl	VeGetIommuAddr
	.type	VeGetIommuAddr, @function
VeGetIommuAddr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,48(a0)
	mv	a2,a1
	li	a1,1282
	call	rt_cedardev_ioctl
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeGetIommuAddr, .-VeGetIommuAddr
	.align	1
	.globl	VeFreeIommuAddr
	.type	VeFreeIommuAddr, @function
VeFreeIommuAddr:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,48(a0)
	mv	a2,a1
	li	a1,1283
	call	rt_cedardev_ioctl
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFreeIommuAddr, .-VeFreeIommuAddr
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"DEV->CPU"
	.align	2
.LC13:
	.string	"CPU->DEV"
	.align	2
.LC14:
	.string	"flush cache: %p ~ %p (size=%d), dir=%s\n"
	.align	2
.LC15:
	.string	"%s: %s <%s:%u>: \033[40;31mioctl flush cache failed, cmd=0x%x, ret=%d\033[0m\n"
	.text
	.align	1
	.globl	VeFlushCache
	.type	VeFlushCache, @function
VeFlushCache:
	addi	sp,sp,-64
	sw	s1,52(sp)
	mv	s1,a2
	srai	a6,a1,31
	add	a2,a2,a1
	srai	a4,s1,31
	sw	s0,56(sp)
	sw	s3,44(sp)
	addi	s0,sp,64
	sw	s4,40(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	add	a4,a4,a6
	sltu	a5,a2,s1
	add	a5,a5,a4
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4, 736(tp)
	sw	a4, -36(s0)
	li	a4, 0
	sw	a5,-44(s0)
	sw	a1,-56(s0)
	sw	a6,-52(s0)
	sw	a2,-48(s0)
	lw	a5,0(s4)
	mv	s3,a0
	bne	a3,zero,.L238
	li	a4,2
	bleu	a5,a4,.L229
	li	s2,4096
	addi	s2,s2,-1776
.L230:
	lw	a0,48(s3)
	addi	a2,s0,-56
	mv	a1,s2
	call	rt_cedardev_ioctl
	beq	a0,zero,.L224
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L239
.L224:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L240
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	lw	s4,40(sp)
	addi	sp,sp,64
	jr	ra
.L238:
	li	a4,2
	bleu	a5,a4,.L231
	li	s2,4096
	addi	s2,s2,-1775
	j	.L230
.L240:
	call	__stack_chk_fail
.L239:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a6,a0
	mv	a5,s2
	addi	a4,a4,-1356
	lla	a3,.LANCHOR0+1712
	lla	a2,.LC0
	lla	a0,.LC15
	call	_printk
	j	.L224
.L229:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1362
	lla	a2,.LC0
	lla	a3,.LANCHOR0+1712
	lla	a0,.LC3
	call	_printk
	lw	a1,-56(s0)
	lw	a2,-48(s0)
	li	s2,4096
	addi	s2,s2,-1776
	lla	a4,.LC12
.L228:
	mv	a3,s1
	lla	a0,.LC14
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L230
.L231:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1362
	lla	a2,.LC0
	lla	a3,.LANCHOR0+1712
	lla	a0,.LC3
	call	_printk
	li	s2,4096
	lw	a1,-56(s0)
	lw	a2,-48(s0)
	addi	s2,s2,-1775
	lla	a4,.LC13
	j	.L228
	.size	VeFlushCache, .-VeFlushCache
	.section	.rodata.str1.4
	.align	2
.LC16:
	.string	"** base_data = %p, base_size = %d, advance_data = %p, advance_size = %d, id = %d"
	.align	2
.LC17:
	.string	"%s: %s <%s:%u>: \033[40;31mset ve proc info error.\n\033[0m\n"
	.text
	.align	1
	.globl	VeSetProcInfo
	.type	VeSetProcInfo, @function
VeSetProcInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s2)
	li	a5,2
	mv	s1,a1
	bleu	a4,a5,.L246
.L242:
	lw	a0,.LANCHOR1+4
	mv	a2,s1
	li	a1,1287
	call	rt_cedardev_ioctl
	blt	a0,zero,.L247
.L241:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L247:
	lw	a4,0(s2)
	li	a5,6
	bleu	a4,a5,.L248
	li	a0,-1
	j	.L241
.L248:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1340
	lla	a3,.LANCHOR0+1728
	lla	a2,.LC0
	lla	a0,.LC17
	call	_printk
	li	a0,-1
	j	.L241
.L246:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1347
	lla	a3,.LANCHOR0+1728
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a5,16(s1)
	lw	a4,12(s1)
	lw	a3,8(s1)
	lw	a2,4(s1)
	lw	a1,0(s1)
	lla	a0,.LC16
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L242
	.size	VeSetProcInfo, .-VeSetProcInfo
	.align	1
	.globl	VeGetViDropFrame
	.type	VeGetViDropFrame, @function
VeGetViDropFrame:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	ra,44(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	lw	a5, 736(tp)
	sw	a5, -36(s0)
	li	a5, 0
	sw	zero,-48(s0)
	sw	zero,-44(s0)
	sw	zero,-40(s0)
	beq	a3,zero,.L253
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	mv	s1,a0
	lw	a0,64(a0)
	mv	s2,a2
	mv	s4,a1
	mv	s3,a3
	call	mutex_lock
	lw	a0,48(s1)
	addi	s5,s0,-48
	li	a1,4096
	mv	a2,s5
	addi	a1,a1,-1773
	sw	s2,-44(s0)
	sw	s4,-48(s0)
	call	rt_cedardev_ioctl
	mv	s2,a0
	beq	a0,zero,.L255
.L251:
	lw	a0,64(s1)
	call	mutex_unlock
	lw	s1,36(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
.L249:
	lw	a4, -36(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L256
	lw	ra,44(sp)
	lw	s0,40(sp)
	mv	a0,s2
	lw	s2,32(sp)
	addi	sp,sp,48
	jr	ra
.L255:
	lw	a5,-40(s0)
	sw	a5,0(s3)
	j	.L251
.L253:
	li	s2,-1
	j	.L249
.L256:
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	call	__stack_chk_fail
	.size	VeGetViDropFrame, .-VeGetViDropFrame
	.section	.rodata.str1.4
	.align	2
.LC18:
	.string	"*call VeGetVcuDebugInfo"
	.text
	.align	1
	.type	VeGetVcuDebugInfo, @function
VeGetVcuDebugInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	s2,0(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	mv	s2,a0
	mv	s1,a1
	bleu	a4,a5,.L260
.L258:
	lw	a0,48(s2)
	li	a1,4096
	mv	a2,s1
	addi	a1,a1,-1760
	call	rt_cedardev_ioctl
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
.L260:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1025
	lla	a3,.LANCHOR0+1744
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC18
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L258
	.size	VeGetVcuDebugInfo, .-VeGetVcuDebugInfo
	.align	1
	.type	VeForceWakeUp, @function
VeForceWakeUp:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,48(a0)
	mv	a2,a1
	li	a1,4096
	addi	a1,a1,-1767
	call	rt_cedardev_ioctl
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeForceWakeUp, .-VeForceWakeUp
	.align	1
	.type	ve_user_enc_stop, @function
ve_user_enc_stop:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	lw	a0,48(a0)
	li	a1,4096
	addi	a1,a1,-1790
	li	a2,0
	call	rt_cedardev_ioctl
	li	a5,1
	sw	a5,876(s1)
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	ve_user_enc_stop, .-ve_user_enc_stop
	.section	.rodata.str1.4
	.align	2
.LC19:
	.string	"%s: %s <%s:%u>: \033[40;31mnot support the coreIndex[%d]\033[0m\n"
	.align	2
.LC20:
	.string	"%s: %s <%s:%u>: Just waiting in vain, nothing.\n"
	.align	2
.LC21:
	.string	"only setting soft timeout reach, nothing, ret = %d"
	.align	2
.LC22:
	.string	"%s: %s <%s:%u>: ve driver vcuenc_irq_flag is 0 but have interrup occur, why? ret = %d\n"
	.align	2
.LC23:
	.string	"%s: %s <%s:%u>: \033[40;31mgroupNum = %d, it is larger than MAX_GROUP_NUM!\033[0m\n"
	.align	2
.LC24:
	.string	"%s: %s <%s:%u>: \033[40;31mgroup_num had pending, maybe not deal, groupNum = %d\033[0m\n"
	.align	2
.LC25:
	.string	"%s: %s <%s:%u>: not enought to sava err info\n"
	.align	2
.LC26:
	.string	"%s: %s <%s:%u>: irq_cnt %d ahb0_00_size 0x%x ahb0_1c_ve_sta 0x%x vcu_sta0 0x%x vcu_sta1 0x%x\n"
	.text
	.align	1
	.type	VeWaitInterruptVcu_V2, @function
VeWaitInterruptVcu_V2:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	s2,80(sp)
	addi	s0,sp,96
	sw	ra,92(sp)
	lw	a3,0(a0)
	lw	a5, 736(tp)
	sw	a5, -20(s0)
	li	a5, 0
	addi	s2,s0,-60
	sw	zero,-60(s0)
	li	a4,1
	sw	zero,4(s2)
	sw	zero,8(s2)
	sw	zero,12(s2)
	sw	zero,16(s2)
	sw	zero,20(s2)
	sw	zero,24(s2)
	sw	zero,28(s2)
	sw	zero,32(s2)
	sw	zero,36(s2)
	mv	s1,a0
	mv	a5,a1
	beq	a3,a4,.L300
.L266:
	lw	a4,vcu_wait_time_s
	sw	zero,-56(s0)
	sw	a4,-60(s0)
	beq	a5,zero,.L301
	li	a4,1
	bne	a5,a4,.L270
.L299:
.L268:
	addi	a4,s1,884
		amoadd.w zero, a5, 0(a4)
	lw	a0,48(s1)
	li	a1,4096
	mv	a2,s2
	addi	a1,a1,-2047
	call	rt_cedardev_ioctl
	mv	a5,a0
	li	a4,-1
	addi	a3,s1,884
		amoadd.w zero, a4, 0(a3)
	ble	a5,zero,.L302
.L273:
	lw	a0,-52(s0)
	li	a4,7
	bleu	a0,a4,.L278
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L303
.L279:
	lw	a5,-40(s0)
	beq	a5,zero,.L282
	addi	a4,s1,576
	li	a5,0
	li	a2,8
.L286:
	lw	a3,0(a4)
	beq	a3,zero,.L304
	addi	a5,a5,1
	addi	a4,a4,40
	bne	a5,a2,.L286
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a5,0(s2)
	li	a4,4
	bleu	a5,a4,.L287
.L288:
	li	a4,5
	bleu	a5,a4,.L305
.L282:
	sw	zero,888(s1)
	addi	a0,s1,232
	j	.L265
.L278:
	lw	a4,-56(s0)
	beq	a4,zero,.L279
	slli	a4,a0,2
	add	a3,a4,a0
	slli	a3,a3,3
	add	a3,s1,a3
	lw	a3,240(a3)
	beq	a3,zero,.L280
	lw	a2,CDC_GLOBAL_LOG_LEVEL
	li	a3,6
	bleu	a2,a3,.L306
.L280:
	add	a0,a4,a0
	slli	a0,a0,3
	addi	a0,a0,236
	add	a0,s1,a0
	li	a2,40
	mv	a1,s2
	call	memcpy
	li	a5,1
	sw	a5,232(s1)
	j	.L279
.L270:
	lw	a3,CDC_GLOBAL_LOG_LEVEL
	li	a4,6
	bleu	a3,a4,.L307
.L272:
	li	a0,0
.L265:
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L308
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	addi	sp,sp,96
	jr	ra
.L300:
	lw	a3,104(a0)
	li	a4,135168
	addi	a4,a4,1040
	bne	a3,a4,.L290
	lw	a3,108(a0)
	li	a4,65536
	addi	a4,a4,16
	beq	a3,a4,.L266
.L290:
	lw	a0,48(s1)
	li	a1,4096
	addi	a1,a1,-2043
	li	a2,3
	call	rt_cedardev_ioctl
	mv	a5,a0
	bgt	a5,zero,.L273
.L302:
	lw	a3,876(s1)
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	beq	a3,zero,.L274
	sw	zero,876(s1)
	li	a5,3
	bgtu	a4,a5,.L272
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-986
	lla	a3,.LANCHOR0+1764
	lla	a2,.LC0
	lla	a0,.LC20
	call	_printk
	j	.L272
.L301:
	li	a5,1
	j	.L299
.L304:
	slli	a0,a5,2
	add	a0,a0,a5
	slli	a0,a0,3
	addi	a0,a0,556
	mv	a1,s2
	add	a0,s1,a0
	li	a2,40
	call	memcpy
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,4
	bgtu	a4,a5,.L282
	lw	a2,-44(s0)
	lw	a3,-48(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,16(a5)
	lw	a7,-32(s0)
	lw	a6,-36(s0)
	lw	a5,-28(s0)
	li	a4,4096
	sw	a2,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,-956
	lla	a3,.LANCHOR0+1764
	lla	a2,.LC0
	lla	a0,.LC26
	call	_printk
	j	.L282
.L274:
	li	a3,-1
	beq	a5,a3,.L309
	li	a3,-2
	sw	a3,888(s1)
	li	a3,5
	bgtu	a4,a3,.L272
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,20(a4)
	li	a4,4096
	addi	a4,a4,-979
	lla	a3,.LANCHOR0+1764
	lla	a2,.LC0
	lla	a0,.LC22
	call	_printk
	j	.L272
.L309:
	sw	a5,888(s1)
	li	a3,2
	bgtu	a4,a3,.L272
	sw	a5,-68(s0)
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,8(a4)
	li	a4,4096
	addi	a4,a4,-982
	lla	a3,.LANCHOR0+1764
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a5,-68(s0)
	lla	a0,.LC21
	mv	a1,a5
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L272
.L308:
	call	__stack_chk_fail
.L306:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	mv	a5,a0
	addi	a4,a4,-968
	lla	a3,.LANCHOR0+1764
	lla	a2,.LC0
	lla	a0,.LC24
	call	_printk
	lw	a0,-52(s0)
	slli	a4,a0,2
	j	.L280
.L305:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-952
	lla	a3,.LANCHOR0+1764
	lla	a2,.LC0
	lla	a0,.LC25
	call	_printk
	j	.L282
.L287:
	lw	a2,-44(s0)
	lw	a3,-48(s0)
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,16(a5)
	lw	a7,-32(s0)
	lw	a5,-28(s0)
	lw	a6,-36(s0)
	li	a4,4096
	sw	a2,4(sp)
	sw	a3,0(sp)
	addi	a4,a4,-956
	lla	a3,.LANCHOR0+1764
	lla	a2,.LC0
	lla	a0,.LC26
	call	_printk
	lw	a5,0(s2)
	j	.L288
.L307:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	addi	a4,a4,-994
	lla	a3,.LANCHOR0+1764
	lla	a2,.LC0
	lla	a0,.LC19
	call	_printk
	j	.L272
.L303:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	li	a4,4096
	mv	a5,a0
	addi	a4,a4,-971
	lla	a3,.LANCHOR0+1764
	lla	a2,.LC0
	lla	a0,.LC23
	call	_printk
	j	.L279
	.size	VeWaitInterruptVcu_V2, .-VeWaitInterruptVcu_V2
	.section	.rodata.str1.4
	.align	2
.LC27:
	.string	"lbcmode:%u veBaseAddress 0x%lx"
	.align	2
.LC28:
	.string	"cal 0x90 0x%x 0x94 0x%x"
	.text
	.align	1
	.globl	VeGetLbcParameter
	.type	VeGetLbcParameter, @function
VeGetLbcParameter:
	addi	sp,sp,-176
	sw	s0,168(sp)
	sw	s1,164(sp)
	sw	s2,160(sp)
	sw	s3,156(sp)
	sw	s4,152(sp)
	sw	s5,148(sp)
	sw	s7,140(sp)
	sw	ra,172(sp)
	addi	s0,sp,176
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lw	t1,0(s7)
	lw	a6, 736(tp)
	sw	a6, -52(s0)
	li	a6, 0
	li	a7,2
	mv	s1,a1
	mv	s4,a2
	mv	s5,a3
	mv	s3,a4
	mv	s2,a5
	bleu	t1,a7,.L318
.L311:
	bne	s1,zero,.L319
.L313:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L320
	lw	ra,172(sp)
	lw	s0,168(sp)
	lw	s1,164(sp)
	lw	s2,160(sp)
	lw	s3,156(sp)
	lw	s4,152(sp)
	lw	s5,148(sp)
	lw	s7,140(sp)
	li	a0,0
	addi	sp,sp,176
	jr	ra
.L319:
	li	a2,76
	li	a1,0
	addi	a0,s0,-128
	sw	s6,144(sp)
	sw	zero,-164(s0)
	addi	s6,s0,-164
	sw	zero,-152(s0)
	sw	zero,-148(s0)
	sw	zero,-144(s0)
	sw	zero,-140(s0)
	sw	zero,-136(s0)
	call	memset
	li	a5,256
	mv	a2,s5
	addi	a1,s0,-128
	mv	a0,s6
	sw	a5,-132(s0)
	sw	s1,-160(s0)
	sw	s4,-156(s0)
	call	ComputeLbcParameter
	lw	a3,-100(s0)
	lw	a5,-96(s0)
	lbu	a4,0(s3)
	andi	a3,a3,1
	andi	a5,a5,1
	slli	a5,a5,3
	slli	a3,a3,4
	or	a3,a3,a5
	andi	a5,a4,-29
	or	a3,a3,a5
	sb	a3,0(s3)
	lw	a5,0(s2)
	lw	a4,-112(s0)
	lw	a3,-108(s0)
	slli	a5,a5,9
	srli	a4,a4,3
	slli	a4,a4,23
	srli	a5,a5,9
	or	a5,a5,a4
	sw	a5,0(s2)
	srli	a5,a3,3
	sh	a5,0(s2)
	lw	a4,0(s7)
	li	a5,2
	bleu	a4,a5,.L321
	lw	s6,144(sp)
	j	.L313
.L320:
	sw	s6,144(sp)
	call	__stack_chk_fail
.L318:
	sw	s6,144(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	mv	a6,a0
	lw	a1,8(a5)
	lw	s6,84(a6)
	li	a4,4096
	addi	a4,a4,-879
	lla	a3,.LANCHOR0+1788
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s6
	mv	a1,s1
	lla	a0,.LC27
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s6,144(sp)
	j	.L311
.L321:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-855
	lla	a3,.LANCHOR0+1788
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a2,0(s2)
	lw	a1,0(s3)
	lla	a0,.LC28
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s6,144(sp)
	j	.L313
	.size	VeGetLbcParameter, .-VeGetLbcParameter
	.section	.rodata.str1.4
	.align	2
.LC29:
	.string	"%s: %s <%s:%u>: had enable vcu, not re-enable\n"
	.align	2
.LC30:
	.string	"nDecoderFlag = %d, nEncoderFlag = %d"
	.text
	.align	1
	.type	enableVcuFunc, @function
enableVcuFunc:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	lw	a0,64(a0)
	call	mutex_lock
	lla	a5,.LANCHOR1
	lw	a3,96(a5)
	li	a4,1
	beq	a3,a4,.L338
	sw	a4,96(a5)
	lw	a0,64(s1)
	call	mutex_unlock
	lw	a0,68(s1)
	call	mutex_lock
	lw	a4,104(s1)
	li	a5,135168
	addi	a5,a5,802
	lw	a3,108(s1)
	beq	a4,a5,.L339
.L326:
	li	a5,135168
	addi	a5,a5,1040
	beq	a4,a5,.L340
.L327:
	li	a5,135168
	addi	a5,a5,800
	bne	a4,a5,.L331
	li	a5,208896
	addi	a5,a5,784
	bne	a3,a5,.L331
	lw	a5,84(s1)
	li	a3,-458752
	addi	a3,a3,-1
	lw	a4,92(a5)
	li	a2,1
	and	a4,a4,a3
	sw	a4,92(a5)
	lw	a4,92(a5)
	ori	a4,a4,16
	sw	a4,92(a5)
	lw	a4,92(a5)
	ori	a4,a4,8
	sw	a4,92(a5)
	lw	a4,0(s1)
	beq	a4,a2,.L341
	lw	a4,4(s1)
	bne	a4,a2,.L322
.L335:
	lw	a4,92(a5)
	ori	a4,a4,1
	sw	a4,92(a5)
	lw	a0,68(s1)
	call	mutex_unlock
.L337:
	mv	a0,s1
	call	enableEncoder
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L331:
	lw	a0,68(s1)
	call	mutex_unlock
.L322:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L338:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L342
.L324:
	lw	a0,64(s1)
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L340:
	li	a5,65536
	addi	a5,a5,16
	bne	a3,a5,.L327
	lw	a5,84(s1)
	sw	zero,-20(s0)
	li	a4,785
	sw	a4,92(a5)
	lw	a5,84(s1)
	lw	a0,68(s1)
	lw	a5,92(a5)
	sw	a5,-20(s0)
	call	mutex_unlock
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L343
.L328:
	lw	a4,0(s1)
	li	a5,1
	beq	a4,a5,.L336
	lw	a4,4(s1)
	bne	a4,a5,.L322
	j	.L337
.L339:
	li	a5,65536
	addi	a5,a5,16
	bne	a3,a5,.L326
	lw	a5,84(s1)
	li	a3,-458752
	addi	a3,a3,-1
	lw	a4,92(a5)
	andi	a4,a4,-3
	sw	a4,92(a5)
	lw	a4,92(a5)
	and	a4,a4,a3
	sw	a4,92(a5)
	j	.L335
.L341:
	lw	a4,92(a5)
	ori	a4,a4,4
	sw	a4,92(a5)
	lw	a0,68(s1)
	call	mutex_unlock
.L336:
	mv	a0,s1
	call	enableDecoder
	j	.L322
.L342:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1633
	lla	a3,.LANCHOR0+1808
	lla	a2,.LC0
	lla	a0,.LC29
	call	_printk
	j	.L324
.L343:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1670
	lla	a3,.LANCHOR0+1808
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a2,4(s1)
	lw	a1,0(s1)
	lla	a0,.LC30
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L328
	.size	enableVcuFunc, .-enableVcuFunc
	.section	.rodata.str1.4
	.align	2
.LC31:
	.string	"%s: %s <%s:%u>: \033[40;31mset ve mode error.\n\033[0m\n"
	.align	2
.LC32:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC for pRegBuf failed\033[0m\n"
	.text
	.align	1
	.type	VeSetMode_V2, @function
VeSetMode_V2:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	mv	s1,a0
	lw	a0,48(a0)
	mv	s2,a1
	li	a1,4096
	mv	a2,s2
	addi	a1,a1,-2048
	call	rt_cedardev_ioctl
	blt	a0,zero,.L372
	addi	s2,s2,-3
	li	a5,1
	mv	s3,a0
	bgtu	s2,a5,.L373
	lw	a4,104(s1)
	li	a5,135168
	addi	a5,a5,784
	lw	a3,108(s1)
	beq	a4,a5,.L374
.L363:
	li	a5,135168
	addi	a5,a5,802
	beq	a4,a5,.L375
.L364:
	li	a5,135168
	addi	a5,a5,800
	beq	a4,a5,.L376
.L365:
	li	a5,135168
	addi	a5,a5,1040
	beq	a4,a5,.L377
.L357:
	lw	a4,88(s1)
	li	a5,1
	beq	a4,a5,.L354
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L373:
	sw	zero,88(s1)
.L344:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L374:
	li	a5,208896
	addi	a5,a5,528
	bne	a3,a5,.L363
.L349:
	lw	a5,92(s1)
	li	a4,1
	sw	a4,88(s1)
	beq	a5,zero,.L378
.L354:
	mv	a0,s1
	call	enableVcuFunc
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L376:
	li	a5,208896
	addi	a5,a5,784
	bne	a3,a5,.L365
	j	.L349
.L375:
	li	a5,65536
	addi	a5,a5,16
	bne	a3,a5,.L364
	j	.L349
.L378:
	li	a2,4096
	lw	a0,kmalloc_caches+48
	mv	a1,a2
	addi	a1,a1,-576
	addi	a2,a2,-1920
	call	kmalloc_trace
	sw	a0,92(s1)
	mv	s2,a0
	beq	a0,zero,.L379
	li	a2,4096
	addi	a2,a2,-1920
	li	a1,0
	call	memset
	mv	a4,s2
	lla	a5,.LANCHOR0+1840
	lla	a3,.LANCHOR0+2096
.L359:
	lw	a6,0(a5)
	lw	a0,4(a5)
	lw	a1,8(a5)
	lw	a2,12(a5)
	sw	a6,0(a4)
	sw	a0,4(a4)
	sw	a1,8(a4)
	sw	a2,12(a4)
	addi	a5,a5,16
	addi	a4,a4,16
	bne	a5,a3,.L359
	lla	a5,.LANCHOR2-2000
	addi	a4,s2,384
	lla	a3,.LANCHOR2-1744
.L360:
	lw	a6,0(a5)
	lw	a0,4(a5)
	lw	a1,8(a5)
	lw	a2,12(a5)
	sw	a6,0(a4)
	sw	a0,4(a4)
	sw	a1,8(a4)
	sw	a2,12(a4)
	addi	a5,a5,16
	addi	a4,a4,16
	bne	a5,a3,.L360
	lla	a5,.LANCHOR2-1744
	addi	a4,s2,640
	lla	a3,.LANCHOR2-1488
.L361:
	lw	a6,0(a5)
	lw	a0,4(a5)
	lw	a1,8(a5)
	lw	a2,12(a5)
	sw	a6,0(a4)
	sw	a0,4(a4)
	sw	a1,8(a4)
	sw	a2,12(a4)
	addi	a5,a5,16
	addi	a4,a4,16
	bne	a5,a3,.L361
	addi	s2,s2,896
	lla	a5,.LANCHOR2-1488
	lla	a4,.LANCHOR2-1232
.L362:
	lw	a0,0(a5)
	lw	a1,4(a5)
	lw	a2,8(a5)
	lw	a3,12(a5)
	sw	a0,0(s2)
	sw	a1,4(s2)
	sw	a2,8(s2)
	sw	a3,12(s2)
	addi	a5,a5,16
	addi	s2,s2,16
	bne	a5,a4,.L362
	j	.L357
.L377:
	li	a5,65536
	addi	a5,a5,16
	bne	a3,a5,.L357
	j	.L349
.L372:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L380
	li	s3,-1
	j	.L344
.L379:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L356
	li	s3,-1
	j	.L357
.L380:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-937
	lla	a3,.LANCHOR0+1824
	lla	a2,.LC0
	lla	a0,.LC31
	call	_printk
	li	s3,-1
	j	.L344
.L356:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-912
	lla	a3,.LANCHOR0+1824
	lla	a2,.LC0
	lla	a0,.LC32
	call	_printk
	li	s3,-1
	j	.L357
	.size	VeSetMode_V2, .-VeSetMode_V2
	.section	.rodata.str1.4
	.align	2
.LC33:
	.string	"%s: %s <%s:%u>: *force reset the whole ve\n"
	.align	2
.LC34:
	.string	"reset encoder here"
	.align	2
.LC35:
	.string	"bEnableVcuFuncFlag = %d"
	.align	2
.LC36:
	.string	"clean vcu enc irq cnt when reset ve"
	.text
	.align	1
	.globl	VeForceReset
	.type	VeForceReset, @function
VeForceReset:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	addi	s0,sp,48
	lla	s3,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s3)
	li	a5,5
	mv	s1,a0
	bleu	a4,a5,.L392
.L382:
	lw	a0,68(s1)
	call	mutex_lock
	lw	a5,84(s1)
	li	a2,2
	li	a1,1010
	lw	a4,0(a5)
	li	a0,1000
	andi	a4,a4,-33
	sw	a4,0(a5)
	lw	a4,0(a5)
	andi	a4,a4,-129
	sw	a4,0(a5)
	lw	a4,0(a5)
	andi	a4,a4,-65
	sw	a4,0(a5)
	lw	a5,84(s1)
	sw	zero,-36(s0)
	sw	zero,92(a5)
	lw	a5,84(s1)
	sw	zero,124(a5)
	lw	s2,84(s1)
	lw	a5,4(s2)
	ori	a5,a5,1
	sw	a5,4(s2)
	call	usleep_range_state
	lw	a5,4(s2)
	li	a2,2
	li	a1,1010
	andi	a5,a5,-2
	sw	a5,4(s2)
	li	a0,1000
	call	usleep_range_state
	lw	a0,68(s1)
	call	mutex_unlock
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L393
.L383:
	lw	a0,64(s1)
	call	mutex_lock
	sw	zero,.LANCHOR1+96,a5
	sw	zero,.LANCHOR1+92,a5
	lw	a0,64(s1)
	call	mutex_unlock
	mv	a0,s1
	call	VeSetDramType
	lw	a4,0(s3)
	li	a5,2
	bleu	a4,a5,.L394
	lw	a4,88(s1)
	li	a5,1
	beq	a4,a5,.L388
.L387:
	lw	a0,48(s1)
	li	a1,4096
	addi	a1,a1,-1770
	li	a2,0
	call	rt_cedardev_ioctl
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	addi	sp,sp,48
	jr	ra
.L394:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1864
	lla	a3,.LANCHOR2-1232
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a1,88(s1)
	lla	a0,.LC35
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a4,88(s1)
	li	a5,1
	bne	a4,a5,.L385
.L388:
	mv	a0,s1
	call	enableVcuFunc
.L385:
	lw	a4,0(s3)
	li	a5,2
	bgtu	a4,a5,.L387
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1860
	lla	a3,.LANCHOR2-1232
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC36
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L387
.L393:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1875
	lla	a3,.LANCHOR2-1232
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC34
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L383
.L392:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1905
	lla	a3,.LANCHOR2-1232
	lla	a2,.LC0
	lla	a0,.LC33
	call	_printk
	j	.L382
	.size	VeForceReset, .-VeForceReset
	.align	1
	.globl	VeInitEncoderPerformance
	.type	VeInitEncoderPerformance, @function
VeInitEncoderPerformance:
	lw	a4,104(a0)
	li	a5,4096
	addi	a5,a5,1593
	beq	a4,a5,.L405
	ret
.L405:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a5,108(a0)
	mv	s1,a0
	beq	a5,zero,.L406
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L406:
	sw	s2,16(sp)
	lw	a0,160(a0)
	sw	a1,-20(s0)
	lla	s2,.LANCHOR1
	call	mutex_lock
	lw	a0,164(s1)
	call	mutex_lock
	lw	a1,-20(s0)
	lw	a5,64(s2)
	beq	a1,zero,.L407
	beq	a5,zero,.L408
.L400:
	addi	a5,a5,1
	sw	a5,64(s2)
.L399:
	lw	a0,164(s1)
	call	mutex_unlock
	lw	a0,160(s1)
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L407:
	lw	a4,60(s2)
	or	a5,a4,a5
	beq	a5,zero,.L409
.L398:
	addi	a4,a4,1
	sw	a4,60(s2)
	j	.L399
.L408:
	lw	a0,48(s1)
	li	a2,960
	li	a1,1024
	call	rt_cedardev_ioctl
	lw	a0,48(s1)
	li	a2,480
	li	a1,263
	call	rt_cedardev_ioctl
	lw	a5,64(s2)
	j	.L400
.L409:
	lw	a0,48(s1)
	li	a2,450
	li	a1,263
	call	rt_cedardev_ioctl
	lw	a4,60(s2)
	j	.L398
	.size	VeInitEncoderPerformance, .-VeInitEncoderPerformance
	.align	1
	.globl	VeUninitEncoderPerformance
	.type	VeUninitEncoderPerformance, @function
VeUninitEncoderPerformance:
	lw	a4,104(a0)
	li	a5,4096
	addi	a5,a5,1593
	beq	a4,a5,.L421
	ret
.L421:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a5,108(a0)
	mv	s1,a0
	beq	a5,zero,.L422
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L422:
	sw	s2,16(sp)
	lw	a0,160(a0)
	sw	a1,-20(s0)
	lla	s2,.LANCHOR1
	call	mutex_lock
	lw	a0,164(s1)
	call	mutex_lock
	lw	a1,-20(s0)
	lw	a5,64(s2)
	beq	a1,zero,.L423
	addi	a5,a5,-1
	sw	a5,64(s2)
	beq	a5,zero,.L424
.L414:
	lw	a0,164(s1)
	call	mutex_unlock
	lw	a0,160(s1)
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s1,20(sp)
	addi	sp,sp,32
	jr	ra
.L423:
	lw	a4,60(s2)
	addi	a4,a4,-1
	sw	a4,60(s2)
	or	a4,a4,a5
	bne	a4,zero,.L414
	lw	a0,48(s1)
	li	a2,600
	li	a1,263
	call	rt_cedardev_ioctl
	j	.L414
.L424:
	lw	a0,48(s1)
	li	a2,900
	li	a1,1024
	call	rt_cedardev_ioctl
	lw	a5,60(s2)
	lw	a0,48(s1)
	bne	a5,zero,.L416
	li	a2,600
	li	a1,263
	call	rt_cedardev_ioctl
	j	.L414
.L416:
	li	a2,450
	li	a1,263
	call	rt_cedardev_ioctl
	j	.L414
	.size	VeUninitEncoderPerformance, .-VeUninitEncoderPerformance
	.section	.rodata.str1.4
	.align	2
.LC37:
	.string	"stop ve proc info error.\n"
	.text
	.align	1
	.globl	VeStopProcInfo
	.type	VeStopProcInfo, @function
VeStopProcInfo:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,48(a0)
	mv	a2,a1
	li	a1,1288
	call	rt_cedardev_ioctl
	blt	a0,zero,.L429
.L425:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L429:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L430
	li	a0,-1
	j	.L425
.L430:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1325
	lla	a3,.LANCHOR2-1216
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC37
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	li	a0,-1
	j	.L425
	.size	VeStopProcInfo, .-VeStopProcInfo
	.section	.rodata.str1.4
	.align	2
.LC38:
	.string	"procInfoAddData, pData = %p, size= %d"
	.align	2
.LC39:
	.string	"pVeContext->mDebugInfo.pData = %p"
	.align	2
.LC40:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC for debug_info failed\033[0m\n"
	.text
	.align	1
	.type	procInfoAddData.isra.0, @function
procInfoAddData.isra.0:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lla	s4,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s4)
	li	a5,2
	mv	s1,a0
	mv	s3,a1
	mv	s2,a2
	bleu	a4,a5,.L445
.L432:
	beq	s3,zero,.L431
	ble	s2,zero,.L431
	lw	a4,0(s4)
	li	a5,2
	bleu	a4,a5,.L446
.L436:
	lw	a5,184(s1)
	beq	a5,zero,.L447
	sw	s5,4(sp)
	lw	a0,180(s1)
	li	a1,4096
	addi	a1,a1,-576
	add	a0,s2,a0
	call	__kmalloc
	mv	s5,a0
	beq	a0,zero,.L448
	sw	s6,0(sp)
	lw	s6,184(s1)
	lw	s4,180(s1)
	mv	a1,s6
	mv	a2,s4
	call	memcpy
	mv	a2,s2
	mv	a1,s3
	add	a0,s5,s4
	call	memcpy
	beq	s6,zero,.L439
	mv	a0,s6
	call	kfree
	lw	s4,180(s1)
.L439:
	add	s4,s4,s2
	sw	s4,180(s1)
	sw	s5,184(s1)
	lw	s5,4(sp)
	lw	s6,0(sp)
.L431:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L447:
	li	a1,4096
	addi	a1,a1,-576
	mv	a0,s2
	call	__kmalloc
	mv	a2,s2
	sw	s2,180(s1)
	mv	a1,s3
	sw	a0,184(s1)
	call	memcpy
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
.L448:
	lw	a4,0(s4)
	li	a5,6
	bleu	a4,a5,.L449
	lw	s5,4(sp)
	j	.L431
.L445:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1296
	lla	a3,.LANCHOR2-1200
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s2
	mv	a1,s3
	lla	a0,.LC38
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L432
.L446:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1293
	lla	a3,.LANCHOR2-1200
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a1,184(s1)
	lla	a0,.LC39
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L436
.L449:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1281
	lla	a3,.LANCHOR2-1200
	lla	a2,.LC0
	lla	a0,.LC40
	call	_printk
	lw	s5,4(sp)
	j	.L431
	.size	procInfoAddData.isra.0, .-procInfoAddData.isra.0
	.section	.rodata.str1.4
	.align	2
.LC41:
	.string	"VeProcInfoReset"
	.align	2
.LC42:
	.string	"\n*** %s [ pid = %d, tid = %d ]***\n"
	.text
	.align	1
	.globl	VeProcInfoReset
	.type	VeProcInfoReset, @function
VeProcInfoReset:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	ra,92(sp)
	sw	s2,80(sp)
	addi	s0,sp,96
	mv	s1,a0
	lw	a0,64(a0)
	lw	a5, 736(tp)
	sw	a5, -20(s0)
	li	a5, 0
	call	mutex_lock
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L461
.L451:
	lw	a0,184(s1)
	beq	a0,zero,.L452
	call	kfree
	sw	zero,184(s1)
.L452:
	lw	a4,0(s1)
	sw	zero,180(s1)
	sh	zero,-88(s0)
	li	a5,1
	beq	a4,a5,.L462
	li	a4,1868787712
	addi	a4,a4,-411
.L460:
	li	a5,7495680
	addi	a5,a5,1380
	sw	a4,-96(s0)
	li	a2,64
	li	a1,0
	addi	a0,s0,-84
	sw	a5,-92(s0)
	call	memset
	lw	a4,176(s1)
	lw	a3,172(s1)
	addi	s2,s0,-96
	mv	a2,s2
	lla	a1,.LC42
	addi	a0,s0,-84
	call	sprintf
	mv	a2,a0
	addi	a1,s0,-84
	mv	a0,s1
	call	procInfoAddData.isra.0
	lw	a0,64(s1)
	call	mutex_unlock
	lw	a4, -20(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L463
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	li	a0,0
	addi	sp,sp,96
	jr	ra
.L462:
	li	a4,1868783616
	addi	a4,a4,1380
	j	.L460
.L463:
	call	__stack_chk_fail
.L461:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1206
	lla	a3,.LANCHOR2-1184
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC41
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L451
	.size	VeProcInfoReset, .-VeProcInfoReset
	.section	.rodata.str1.4
	.align	2
.LC43:
	.string	"VeProcInfoUpdate, bFinishFlag = %d"
	.align	2
.LC44:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC for pTmpBuf failed\033[0m\n"
	.align	2
.LC45:
	.string	"bsp/drivers/ve/cedar-ve/codecb/libcedarc/include/sc_interface.h"
	.align	2
.LC46:
	.string	"size of debug_head: %d"
	.text
	.align	1
	.globl	VeProcInfoUpdate
	.type	VeProcInfoUpdate, @function
VeProcInfoUpdate:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lla	s5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s5)
	li	a5,2
	mv	s1,a0
	mv	s3,a1
	mv	s4,a2
	mv	s2,a3
	bleu	a4,a5,.L482
.L465:
	lw	a0,64(s1)
	call	mutex_lock
	mv	a2,s4
	mv	a1,s3
	mv	a0,s1
	call	procInfoAddData.isra.0
	li	a5,1
	beq	s2,a5,.L483
.L466:
	lw	a0,64(s1)
	call	mutex_unlock
	li	a0,0
.L464:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	addi	sp,sp,32
	jr	ra
.L483:
	li	a2,4096
	lw	a0,kmalloc_caches+44
	mv	a1,a2
	addi	a1,a1,-576
	addi	a2,a2,-2048
	call	kmalloc_trace
	mv	s2,a0
	beq	a0,zero,.L484
	li	a2,4096
	addi	a2,a2,-2048
	li	a1,0
	call	memset
	lw	a5,28(s1)
	beq	a5,zero,.L485
.L470:
	lw	a5,84(a5)
	li	a1,4096
	addi	a1,a1,-2048
	mv	a0,s2
	jalr	a5
	bgt	a0,zero,.L486
.L471:
	mv	a0,s2
	call	kfree
	lw	a4,0(s5)
	li	a5,2
	bleu	a4,a5,.L487
.L472:
	lw	a0,180(s1)
	li	a1,4096
	addi	a1,a1,-576
	addi	a0,a0,12
	call	__kmalloc
	mv	s2,a0
	beq	a0,zero,.L488
	lbu	a0,179(s1)
	lbu	a1,180(s1)
	lw	s3,184(s1)
	lbu	t6,172(s1)
	lbu	t5,173(s1)
	lbu	t4,174(s1)
	lbu	t3,175(s1)
	lbu	t1,176(s1)
	lbu	a7,177(s1)
	lbu	a6,178(s1)
	lbu	a3,181(s1)
	lbu	a4,182(s1)
	lbu	a5,183(s1)
	lw	a2,180(s1)
	sb	a0,7(s2)
	sb	a1,8(s2)
	sb	t6,0(s2)
	sb	t5,1(s2)
	sb	t4,2(s2)
	sb	t3,3(s2)
	sb	t1,4(s2)
	sb	a7,5(s2)
	sb	a6,6(s2)
	sb	a3,9(s2)
	sb	a4,10(s2)
	sb	a5,11(s2)
	mv	a1,s3
	addi	a0,s2,12
	call	memcpy
	beq	s3,zero,.L476
	mv	a0,s3
	call	kfree
.L476:
	sw	s2,184(s1)
.L475:
	lw	a0,48(s1)
	mv	a2,s2
	li	a1,1552
	call	rt_cedardev_ioctl
	li	a5,1
	sw	a5,188(s1)
	j	.L466
.L486:
	mv	a2,a0
	mv	a1,s2
	mv	a0,s1
	call	procInfoAddData.isra.0
	j	.L471
.L485:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L470
.L484:
	lw	a4,0(s5)
	li	a5,6
	bleu	a4,a5,.L489
	li	a0,-1
	j	.L464
.L488:
	lw	a4,0(s5)
	li	a5,6
	bleu	a4,a5,.L474
	lw	s2,184(s1)
	j	.L475
.L474:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1310
	lla	a3,.LANCHOR2-1148
	lla	a2,.LC0
	lla	a0,.LC40
	call	_printk
	lw	s2,184(s1)
	j	.L475
.L489:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1249
	lla	a3,.LANCHOR2-1168
	lla	a2,.LC0
	lla	a0,.LC44
	call	_printk
	li	a0,-1
	j	.L464
.L482:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1261
	lla	a3,.LANCHOR2-1168
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a1,s2
	lla	a0,.LC43
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L465
.L487:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1315
	lla	a3,.LANCHOR2-1148
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	li	a1,12
	lla	a0,.LC46
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L472
	.size	VeProcInfoUpdate, .-VeProcInfoUpdate
	.section	.rodata.str1.4
	.align	2
.LC47:
	.string	"pVeContext->lock_jdec != NULL"
	.align	2
.LC48:
	.string	"%s: %s <%s:%u>: \033[40;31mcheck (%s) failed:Invalid Opration.\033[0m\n"
	.align	2
.LC49:
	.string	"bsp/drivers/ve/cedar-ve/codecb/libcedarc/ve/veAw/veAw.c"
	.text
	.align	1
	.type	lockJpegDecoder.isra.0, @function
lockJpegDecoder.isra.0:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	lw	a0,168(a0)
	beq	a0,zero,.L494
	call	mutex_lock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L494:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L495
.L492:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	call	mutex_lock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L495:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,534
	lla	a5,.LC47
	lla	a3,.LANCHOR2-1128
	lla	a2,.LC0
	lla	a0,.LC48
	call	_printk
	lw	a0,168(s1)
	j	.L492
	.size	lockJpegDecoder.isra.0, .-lockJpegDecoder.isra.0
	.section	.rodata.str1.4
	.align	2
.LC50:
	.string	"%s: %s <%s:%u>: had setup ve freq, not re-setup\n"
	.align	2
.LC51:
	.string	"/dev/sunxi_soc_info"
	.align	2
.LC52:
	.string	"%s: %s <%s:%u>: \033[40;31mIOCTL err!\n\033[0m\n"
	.align	2
.LC53:
	.string	"%x"
	.align	2
.LC54:
	.string	"the_123, **value = 0x%x, buf = %s"
	.align	2
.LC55:
	.string	"%s: %s <%s:%u>: *** set ve freq to %d Mhz ***\n"
	.text
	.align	1
	.globl	VeSetSpeed
	.type	VeSetSpeed, @function
VeSetSpeed:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s4,56(sp)
	sw	ra,76(sp)
	sw	s6,48(sp)
	addi	s0,sp,80
	mv	s1,a0
	lw	a0,64(a0)
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	mv	s4,a1
	call	mutex_lock
	lla	a5,.LANCHOR1
	lw	a3,88(a5)
	li	a4,1
	beq	a3,a4,.L536
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s5,52(sp)
	sw	s7,44(sp)
	sw	a4,88(a5)
	lw	a0,64(s1)
	call	mutex_unlock
	lw	a4,104(s1)
	li	a5,135168
	addi	a5,a5,1040
	lw	a3,108(s1)
	beq	a4,a5,.L537
.L500:
	li	a5,135168
	addi	a5,a5,272
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lla	s3,policy_list
	beq	a4,a5,.L538
.L501:
	lw	s5,140(s1)
	lw	a0,160(s1)
	slli	s2,s5,1
	call	mutex_lock
	add	a5,s2,s5
	slli	a5,a5,4
	add	a5,s3,a5
	lw	a5,8(a5)
	bne	a5,zero,.L539
.L508:
	add	a5,s2,s5
	slli	a5,a5,4
	add	a5,s3,a5
	lw	a5,12(a5)
	bne	a5,zero,.L540
.L509:
	lw	a0,48(s1)
	mv	a2,s4
	li	a1,263
	call	rt_cedardev_ioctl
	mv	s6,a0
	lw	a0,160(s1)
	call	mutex_unlock
	add	a5,s2,s5
	slli	a5,a5,4
	add	a5,s3,a5
	lw	a5,8(a5)
	bne	a5,zero,.L541
.L510:
	add	s2,s2,s5
	slli	s2,s2,4
	add	s3,s3,s2
	lw	a5,12(s3)
	bne	a5,zero,.L542
.L511:
	lw	a4,0(s7)
	li	a5,3
	bleu	a4,a5,.L543
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s5,52(sp)
	lw	s7,44(sp)
.L496:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L544
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s4,56(sp)
	mv	a0,s6
	lw	s6,48(sp)
	addi	sp,sp,80
	jr	ra
.L537:
	li	a5,65536
	addi	a5,a5,16
	bne	a3,a5,.L500
	li	a5,614
	beq	s4,a5,.L514
.L535:
	lla	s7,CDC_GLOBAL_LOG_LEVEL
	lla	s3,policy_list
	j	.L501
.L536:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L545
.L498:
	lw	a0,64(s1)
	li	s6,0
	call	mutex_unlock
	j	.L496
.L542:
	lw	a0,168(s1)
	call	mutex_unlock
	j	.L511
.L541:
	lw	a0,164(s1)
	call	mutex_unlock
	j	.L510
.L540:
	mv	a0,s1
	call	lockJpegDecoder.isra.0
	j	.L509
.L539:
	lw	a0,164(s1)
	call	mutex_lock
	j	.L508
.L514:
	li	s4,615
	j	.L535
.L538:
	li	a5,196608
	addi	a5,a5,273
	bne	a3,a5,.L501
	lla	a0,.LC51
	sw	zero,-64(s0)
	sw	zero,-60(s0)
	sb	zero,-56(s0)
	sw	zero,-68(s0)
	call	veaw_open
	addi	a2,s0,-64
	li	a1,5
	mv	s2,a0
	call	rt_cedardev_ioctl
	blt	a0,zero,.L546
.L502:
	addi	a2,s0,-68
	lla	a1,.LC53
	addi	a0,s0,-64
	call	sscanf
	lw	a4,0(s7)
	li	a5,2
	bleu	a4,a5,.L547
.L504:
	mv	a0,s2
	call	veaw_close
	lw	a5,-68(s0)
	lla	s3,policy_list
	andi	a5,a5,64
	beq	a5,zero,.L501
	lw	a4,24(s1)
	li	a5,510
	bleu	a4,a5,.L506
	sw	a5,24(s1)
.L506:
	lw	a3,140(s1)
	lla	s3,policy_list
	li	a4,510
	slli	a5,a3,1
	add	a5,a5,a3
	slli	a5,a5,4
	add	a5,s3,a5
	sw	a4,40(a5)
	bleu	s4,a4,.L501
	mv	s4,a4
	j	.L501
.L546:
	lw	a4,0(s7)
	li	a5,6
	bleu	a4,a5,.L548
.L503:
	mv	a0,s2
	call	veaw_close
	j	.L502
.L544:
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s5,52(sp)
	sw	s7,44(sp)
	call	__stack_chk_fail
.L547:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1634
	lla	a3,.LANCHOR2-1112
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a1,-68(s0)
	addi	a2,s0,-64
	lla	a0,.LC54
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L504
.L548:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1638
	lla	a3,.LANCHOR2-1112
	lla	a2,.LC0
	lla	a0,.LC52
	call	_printk
	j	.L503
.L543:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	mv	a5,s4
	addi	a4,a4,-1598
	lla	a3,.LANCHOR2-1112
	lla	a2,.LC0
	lla	a0,.LC55
	call	_printk
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s5,52(sp)
	lw	s7,44(sp)
	j	.L496
.L545:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-1668
	lla	a3,.LANCHOR2-1112
	lla	a2,.LC0
	lla	a0,.LC50
	call	_printk
	j	.L498
	.size	VeSetSpeed, .-VeSetSpeed
	.section	.rodata.str1.4
	.align	2
.LC56:
	.string	"stop proc info: pid = %d, tid = %d\n"
	.align	2
.LC57:
	.string	"%s: %s <%s:%u>: \033[40;31minvalid status, veRefCount=%d at AdpaterRelease\033[0m\n"
	.align	2
.LC58:
	.string	"%s: %s <%s:%u>: ve release ok\n"
	.text
	.align	1
	.globl	VeRelease
	.type	VeRelease, @function
VeRelease:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	mv	s1,a0
	lw	a0,64(a0)
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	call	mutex_lock
	lw	a4,188(s1)
	li	a5,1
	beq	a4,a5,.L600
	lw	a5,52(s1)
	lw	a5,0(a5)
	ble	a5,zero,.L601
.L552:
	lw	a4,220(s1)
	li	a5,1
	beq	a4,a5,.L602
.L556:
	lw	a0,64(s1)
	call	mutex_unlock
	mv	a1,s1
	lla	a0,.LANCHOR1
	call	veEnvExit
	lw	a5,148(s1)
	beq	a5,zero,.L561
	sw	zero,148(s1)
.L561:
	lw	a5,152(s1)
	beq	a5,zero,.L562
	sw	zero,152(s1)
.L562:
	lw	a5,156(s1)
	beq	a5,zero,.L563
	sw	zero,156(s1)
.L563:
	lw	a0,184(s1)
	beq	a0,zero,.L564
	call	kfree
	sw	zero,184(s1)
.L564:
	lw	a0,92(s1)
	beq	a0,zero,.L565
	call	kfree
	sw	zero,92(s1)
.L565:
	beq	s1,zero,.L566
	mv	a0,s1
	call	kfree
.L566:
	lw	a4,0(s2)
	li	a5,3
	bleu	a4,a5,.L603
.L549:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L602:
	lw	a4,48(s1)
	li	a5,-1
	beq	a4,a5,.L556
	sw	s3,12(sp)
	lw	a0,160(s1)
	lla	s3,policy_list
	call	mutex_lock
	lw	a3,140(s1)
	slli	a5,a3,1
	add	a4,a5,a3
	slli	a4,a4,4
	add	a4,s3,a4
	lw	a4,8(a4)
	bne	a4,zero,.L604
.L558:
	add	a5,a5,a3
	slli	a5,a5,4
	add	a5,s3,a5
	lw	a5,12(a5)
	bne	a5,zero,.L605
.L559:
	lw	a0,48(s1)
	li	a5,1
	sw	a5,212(s1)
	addi	a2,s1,196
	li	a1,1809
	call	rt_cedardev_ioctl
	lw	a0,160(s1)
	call	mutex_unlock
	lw	a3,140(s1)
	slli	a5,a3,1
	add	a4,a5,a3
	slli	a4,a4,4
	add	a4,s3,a4
	lw	a4,8(a4)
	bne	a4,zero,.L606
.L560:
	add	a5,a5,a3
	slli	a5,a5,4
	add	s3,s3,a5
	lw	a5,12(s3)
	bne	a5,zero,.L607
	lw	s3,12(sp)
	j	.L556
.L600:
	lw	a4,0(s2)
	li	a5,2
	bleu	a4,a5,.L608
.L551:
	lw	a0,48(s1)
	addi	a2,s1,172
	li	a1,1553
	call	rt_cedardev_ioctl
	lw	a5,52(s1)
	lw	a5,0(a5)
	bgt	a5,zero,.L552
.L601:
	lw	a3,0(s2)
	li	a4,6
	bleu	a3,a4,.L609
.L553:
	lw	a0,64(s1)
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L604:
	lw	a0,164(s1)
	call	mutex_lock
	lw	a3,140(s1)
	slli	a5,a3,1
	j	.L558
.L607:
	lw	a0,168(s1)
	call	mutex_unlock
	lw	s3,12(sp)
	j	.L556
.L606:
	lw	a0,164(s1)
	call	mutex_unlock
	lw	a3,140(s1)
	slli	a5,a3,1
	j	.L560
.L605:
	mv	a0,s1
	call	lockJpegDecoder.isra.0
	j	.L559
.L603:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-2006
	lla	a3,.LANCHOR2-1100
	lla	a2,.LC0
	lla	a0,.LC58
	call	_printk
	j	.L549
.L608:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,2029
	lla	a3,.LANCHOR2-1100
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a2,176(s1)
	lw	a1,172(s1)
	lla	a0,.LC56
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L551
.L609:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lla	a3,.LANCHOR2-1100
	li	a4,2038
	lla	a2,.LC0
	lla	a0,.LC57
	call	_printk
	j	.L553
	.size	VeRelease, .-VeRelease
	.section	.rodata.str1.4
	.align	2
.LC59:
	.string	"%s: %s <%s:%u>: VeUpdateCaseLoad, bSupportVeDvfs = %d\n"
	.align	2
.LC60:
	.string	"not support setup case load"
	.align	2
.LC61:
	.string	"%s: %s <%s:%u>: nDecoderFlag and nEncoderFlag is 0\n"
	.text
	.align	1
	.globl	VeUpdateCaseLoad
	.type	VeUpdateCaseLoad, @function
VeUpdateCaseLoad:
	addi	sp,sp,-80
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	ra,76(sp)
	addi	s0,sp,80
	lla	s8,CDC_GLOBAL_LOG_LEVEL
	lw	a6,0(s8)
	lw	a5, 736(tp)
	sw	a5, -52(s0)
	li	a5, 0
	addi	s2,s0,-76
	sw	zero,-76(s0)
	mv	s1,a0
	sw	zero,4(s2)
	li	a0,3
	sw	zero,8(s2)
	sw	zero,12(s2)
	sw	zero,16(s2)
	sw	zero,20(s2)
	lw	a5,228(s1)
	mv	s3,a1
	mv	s4,a2
	mv	s6,a3
	mv	s7,a4
	bleu	a6,a0,.L656
	beq	a5,zero,.L614
	sw	s5,52(sp)
.L612:
	addi	s5,s1,196
	mv	a1,s5
	li	a2,24
	mv	a0,s2
	call	memcpy
	ble	s3,zero,.L657
	ble	s4,zero,.L658
.L616:
	bgt	s6,zero,.L617
	lw	s6,-68(s0)
.L617:
	lw	a4,0(s1)
	li	a5,1
	beq	a4,a5,.L659
	lw	a4,4(s1)
	beq	a4,a5,.L660
	lw	a4,0(s8)
	li	a5,5
	lw	s8,-64(s0)
	bleu	a4,a5,.L661
.L619:
	lw	a5,196(s1)
	bne	s3,a5,.L623
	lw	a5,200(s1)
	beq	a5,s4,.L662
.L623:
	mv	a1,s2
	li	a2,24
	mv	a0,s5
	sw	s3,-76(s0)
	sw	s4,-72(s0)
	sw	s6,-68(s0)
	sw	s8,-64(s0)
	call	memcpy
	lw	a0,160(s1)
	sw	zero,212(s1)
	lla	s2,policy_list
	call	mutex_lock
	lw	a3,140(s1)
	slli	a5,a3,1
	add	a4,a5,a3
	slli	a4,a4,4
	add	a4,s2,a4
	lw	a4,8(a4)
	bne	a4,zero,.L663
.L625:
	add	a5,a5,a3
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a5,12(a5)
	bne	a5,zero,.L664
.L626:
	lw	a0,48(s1)
	mv	a2,s5
	li	a1,1809
	call	rt_cedardev_ioctl
	lw	a0,160(s1)
	li	a5,1
	sw	a5,220(s1)
	call	mutex_unlock
	lw	a3,140(s1)
	slli	a5,a3,1
	add	a4,a5,a3
	slli	a4,a4,4
	add	a4,s2,a4
	lw	a4,8(a4)
	bne	a4,zero,.L665
.L627:
	add	a5,a5,a3
	slli	a5,a5,4
	add	s2,s2,a5
	lw	a5,12(s2)
	bne	a5,zero,.L666
.L629:
	lw	s5,52(sp)
	li	a0,0
.L610:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L667
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
	lw	s2,64(sp)
	lw	s3,60(sp)
	lw	s4,56(sp)
	lw	s6,48(sp)
	lw	s7,44(sp)
	lw	s8,40(sp)
	addi	sp,sp,80
	jr	ra
.L658:
	lw	s4,-72(s0)
	j	.L616
.L657:
	lw	s3,-76(s0)
	bgt	s4,zero,.L616
	j	.L658
.L660:
	lw	a5,32(s1)
	li	s8,258
	beq	a5,a4,.L619
	li	s8,260
	beq	s7,a4,.L619
	addi	s8,s7,-3
	seqz	s8,s8
	addi	s8,s8,258
	j	.L619
.L659:
	li	a5,277
	beq	s7,a5,.L632
	li	a5,278
	li	s8,3
	beq	s7,a5,.L619
	addi	s8,s7,-275
	snez	s8,s8
	addi	s8,s8,4
	j	.L619
.L666:
	lw	a0,168(s1)
	call	mutex_unlock
	j	.L629
.L665:
	lw	a0,164(s1)
	call	mutex_unlock
	lw	a3,140(s1)
	slli	a5,a3,1
	j	.L627
.L664:
	mv	a0,s1
	call	lockJpegDecoder.isra.0
	j	.L626
.L663:
	lw	a0,164(s1)
	call	mutex_lock
	lw	a3,140(s1)
	slli	a5,a3,1
	j	.L625
.L662:
	lw	a5,204(s1)
	bne	a5,s6,.L623
	lw	a5,208(s1)
	bne	a5,s8,.L623
	lw	a4,-56(s0)
	lw	a5,216(s1)
	bne	a4,a5,.L623
	j	.L629
.L632:
	li	s8,2
	j	.L619
.L656:
	sw	s5,52(sp)
	lla	s5,CDC_LOG_LEVEL_NAME
	lw	a1,12(s5)
	li	a4,4096
	addi	a4,a4,-1172
	lla	a3,.LANCHOR2-1088
	lla	a2,.LC0
	lla	a0,.LC59
	call	_printk
	lw	a5,228(s1)
	bne	a5,zero,.L612
	lw	a4,0(s8)
	li	a5,2
	bgtu	a4,a5,.L654
	lw	a1,8(s5)
	li	a4,4096
	addi	a4,a4,-1169
	lla	a3,.LANCHOR2-1088
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC60
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s5,52(sp)
.L614:
	li	a0,-1
	j	.L610
.L667:
	sw	s5,52(sp)
	call	__stack_chk_fail
.L661:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,4096
	addi	a4,a4,-1093
	lla	a3,.LANCHOR2-1088
	lla	a2,.LC0
	lla	a0,.LC61
	call	_printk
	j	.L619
.L654:
	lw	s5,52(sp)
	li	a0,-1
	j	.L610
	.size	VeUpdateCaseLoad, .-VeUpdateCaseLoad
	.section	.rodata.str1.4
	.align	2
.LC62:
	.string	"%s: %s <%s:%u>: \033[40;31mhad not setup ve freq, not get Speed\033[0m\n"
	.align	2
.LC63:
	.string	"%s: %s <%s:%u>: ***  ve get freq to %d Mhz ***\n"
	.text
	.align	1
	.globl	VeGetSpeed
	.type	VeGetSpeed, @function
VeGetSpeed:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	mv	s1,a0
	lw	a0,64(a0)
	call	mutex_lock
	lw	a4,.LANCHOR1+88
	li	a5,1
	beq	a4,a5,.L669
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L691
.L670:
	lw	a0,64(s1)
	li	s3,0
	call	mutex_unlock
.L668:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L669:
	sw	s2,16(sp)
	sw	s4,8(sp)
	sw	s5,4(sp)
	lw	a0,64(s1)
	lla	s4,policy_list
	call	mutex_unlock
	lw	a0,160(s1)
	lw	s5,140(s1)
	call	mutex_lock
	slli	s2,s5,1
	add	a5,s2,s5
	slli	a5,a5,4
	add	a5,s4,a5
	lw	a5,8(a5)
	bne	a5,zero,.L692
	add	a5,s2,s5
	slli	a5,a5,4
	add	a5,s4,a5
	lw	a5,12(a5)
	bne	a5,zero,.L693
.L673:
	lw	a0,48(s1)
	li	a1,4096
	addi	a1,a1,-1774
	li	a2,0
	call	rt_cedardev_ioctl
	mv	s3,a0
	lw	a0,160(s1)
	call	mutex_unlock
	add	a5,s2,s5
	slli	a5,a5,4
	add	a5,s4,a5
	lw	a5,8(a5)
	bne	a5,zero,.L694
.L674:
	add	s2,s2,s5
	slli	s2,s2,4
	add	s4,s4,s2
	lw	a5,12(s4)
	bne	a5,zero,.L695
.L675:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,3
	bleu	a4,a5,.L696
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s2,16(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	lw	s1,20(sp)
	mv	a0,s3
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L692:
	lw	a0,164(s1)
	call	mutex_lock
	add	a5,s2,s5
	slli	a5,a5,4
	add	a5,s4,a5
	lw	a5,12(a5)
	beq	a5,zero,.L673
.L693:
	mv	a0,s1
	call	lockJpegDecoder.isra.0
	j	.L673
.L695:
	lw	a0,168(s1)
	call	mutex_unlock
	j	.L675
.L694:
	lw	a0,164(s1)
	call	mutex_unlock
	j	.L674
.L691:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	addi	a4,a4,-1585
	lla	a3,.LANCHOR2-1068
	lla	a2,.LC0
	lla	a0,.LC62
	call	_printk
	j	.L670
.L696:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,4096
	addi	a4,a4,-1559
	mv	a5,s3
	lla	a3,.LANCHOR2-1068
	lla	a2,.LC0
	lla	a0,.LC63
	call	_printk
	lw	s2,16(sp)
	lw	s4,8(sp)
	lw	s5,4(sp)
	j	.L668
	.size	VeGetSpeed, .-VeGetSpeed
	.align	1
	.globl	VeLock
	.type	VeLock, @function
VeLock:
	lw	a5,88(a0)
	li	a1,1
	beq	a5,a1,.L704
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	call	veEnvDynamicClk
	lw	a5,4(s1)
	bne	a5,zero,.L707
	lw	a5,0(s1)
	beq	a5,zero,.L702
	lw	a5,120(s1)
	beq	a5,zero,.L701
	mv	a0,s1
	call	lockJpegDecoder.isra.0
.L698:
	li	a0,0
.L697:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L707:
	lw	a0,164(s1)
	call	mutex_lock
	j	.L698
.L704:
	li	a0,0
	ret
.L701:
	lw	a0,160(s1)
	call	mutex_lock
	j	.L698
.L702:
	li	a0,-1
	j	.L697
	.size	VeLock, .-VeLock
	.section	.rodata.str1.4
	.align	2
.LC64:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC for vecontext failed\033[0m\n"
	.align	2
.LC65:
	.string	"%s: %s <%s:%u>: \033[40;31mveEnvInit failed\033[0m\n"
	.align	2
.LC66:
	.string	"%s: %s <%s:%u>: \033[40;31mveEnvDynamicClk failed\033[0m\n"
	.align	2
.LC67:
	.string	"%s: %s <%s:%u>: bEnableVcuFuncFlag = %d, nEncoderFlag = %d\n"
	.align	2
.LC68:
	.string	"%s: %s <%s:%u>: address_macc = 0x%lx, address_vetop = 0x%lx\n"
	.align	2
.LC69:
	.string	"i = %d, soc_str = %s, data = %s"
	.align	2
.LC70:
	.string	"i < policy_size"
	.align	2
.LC71:
	.string	"%s: %s <%s:%u>: \033[40;31mcheck (%s) failed:You should know ic version!\033[0m\n"
	.align	2
.LC72:
	.string	"%s: %s <%s:%u>: ve_default_freq = %d\n"
	.align	2
.LC73:
	.string	"policy index:%d size:%d soc id:%d, veFre = %d, i = %d, policy_size = %d"
	.align	2
.LC74:
	.string	"%s: %s <%s:%u>: *** ic_version = 0x%llx\n"
	.align	2
.LC75:
	.string	"pVeContext->ve_list_num >= 0"
	.align	2
.LC76:
	.string	"%s: %s <%s:%u>: *** nPhyOffset = 0x%x\n"
	.align	2
.LC77:
	.string	"nFormat %d %d %d"
	.align	2
.LC78:
	.string	"ve_mjpeg_freq %d"
	.align	2
.LC79:
	.string	"%s: %s <%s:%u>: *** set ve mjpeg clk parent success. ***\n"
	.align	2
.LC80:
	.string	"%s: %s <%s:%u>: mjpeg change_clk_parent failed! use default freq\n"
	.align	2
.LC81:
	.string	"%s: %s <%s:%u>: mjpeg change_clk_parent success!\n"
	.align	2
.LC82:
	.string	"%s: %s <%s:%u>: *** ve_check_clk_parent success. ***\n"
	.align	2
.LC83:
	.string	"ve init ok\n"
	.align	2
.LC84:
	.string	"i = %d, policy_size = %d"
	.text
	.align	1
	.globl	VeInitialize
	.type	VeInitialize, @function
VeInitialize:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s2,80(sp)
	sw	s11,44(sp)
	sw	ra,92(sp)
	sw	s1,84(sp)
	addi	s0,sp,96
	lla	s11,kmalloc_caches
	mv	s2,a0
	lw	a0,40(s11)
	li	a1,4096
	addi	a1,a1,-576
	li	a2,896
	lw	a5, 736(tp)
	sw	a5, -68(s0)
	li	a5, 0
	call	kmalloc_trace
	beq	a0,zero,.L919
	li	a2,896
	li	a1,0
	mv	s1,a0
	call	memset
	mv	a1,s2
	mv	a0,s1
	li	a2,48
	call	memcpy
	lla	a4,nThreadChannelIdCnt
	lw	a5,0(a4)
	li	a3,-268435456
	addi	a5,a5,1
	bgeu	a5,a3,.L831
	mv	a2,a5
	mv	a3,a5
	sw	a5,192(s1)
	sw	a2,216(s1)
	mv	a1,s1
	lla	a0,.LANCHOR1
	sw	a3,0(a4)
	call	veEnvInit
	bne	a0,zero,.L920
.L712:
	sw	s9,52(sp)
	lw	a0,64(s1)
	call	mutex_lock
	mv	a0,s1
	li	a1,1
	call	veEnvDynamicClk
	mv	s9,a0
	bne	a0,zero,.L921
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s10,48(sp)
	lw	a4,104(s1)
	li	a5,73728
	addi	a5,a5,17
	lw	a3,108(s1)
	beq	a4,a5,.L922
.L717:
	li	a5,135168
	sw	zero,228(s1)
	addi	a5,a5,802
	beq	a4,a5,.L923
.L840:
	li	a5,135168
	addi	a5,a5,1040
	beq	a4,a5,.L924
.L721:
	li	a5,135168
	sw	zero,224(s1)
	addi	a5,a5,800
	bne	a4,a5,.L841
	li	a5,208896
	addi	a5,a5,784
	bne	a3,a5,.L841
	lw	a5,40(s1)
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s10)
	li	a2,2
	li	a4,3
	sw	a5,88(s1)
	sw	a2,76(s1)
	sw	a4,80(s1)
	bleu	a3,a4,.L925
.L727:
	li	a1,0
	mv	a0,s1
	call	getGroupRegAddr_fromRegMap
	lw	s5,0(s10)
	sw	a0,84(s1)
	li	a5,3
	bleu	s5,a5,.L926
.L729:
	lla	s8,policy_list+16
	sw	zero,-88(s0)
	sw	zero,-84(s0)
	sw	zero,-80(s0)
	sw	zero,-76(s0)
	sw	zero,-72(s0)
	mv	s2,s8
	li	s3,0
	li	s6,2
	li	s7,52
.L735:
	bleu	s5,s6,.L927
.L730:
	lw	s4,104(s1)
	lw	a5,-16(s2)
	beq	s4,a5,.L928
.L731:
	addi	s3,s3,1
	addi	s2,s2,48
	bne	s3,s7,.L735
	li	a5,808464384
	addi	a5,a5,48
	sb	zero,-80(s0)
	sw	a5,-88(s0)
	sw	a5,-84(s0)
	li	s2,2
	li	s3,52
.L739:
	bleu	s5,s2,.L929
.L736:
	lw	a5,-16(s8)
	beq	s4,a5,.L930
.L737:
	addi	s9,s9,1
	addi	s8,s8,48
	bne	s9,s3,.L739
	li	a5,2
	bleu	s5,a5,.L740
.L829:
	li	a5,6
	bleu	s5,a5,.L931
.L741:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
.L828:
	lw	a4,224(s1)
	li	a5,1
	mv	s3,s9
	beq	a4,a5,.L742
	lw	a4,0(s10)
	lla	s2,policy_list
.L743:
	li	a5,2
	bgtu	a4,a5,.L747
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1410
	lla	a3,.LANCHOR2-1020
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	li	a3,48
	mul	a3,s3,a3
	lw	a1,140(s1)
	li	a6,52
	mv	a5,s3
	mv	a2,a6
	lla	a0,.LC73
	add	a3,s2,a3
	lw	a4,40(a3)
	lw	a3,36(a3)
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	a4,0(s10)
	j	.L747
.L831:
	li	a2,0
	li	a5,0
	li	a3,0
	sw	a5,192(s1)
	sw	a2,216(s1)
	mv	a1,s1
	lla	a0,.LANCHOR1
	sw	a3,0(a4)
	call	veEnvInit
	beq	a0,zero,.L712
.L920:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L932
.L713:
	mv	a0,s1
	call	kfree
.L710:
	li	s1,0
.L708:
	lw	a4, -68(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L933
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s2,80(sp)
	lw	s11,44(sp)
	mv	a0,s1
	lw	s1,84(sp)
	addi	sp,sp,96
	jr	ra
.L921:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L934
.L716:
	mv	a0,s1
	call	kfree
	lw	a0,64(zero)
	call	mutex_unlock
	lw	s9,52(sp)
	j	.L710
.L924:
	li	a5,65536
	addi	a5,a5,16
	bne	a3,a5,.L721
.L719:
	li	a5,1
	sw	a5,224(s1)
.L722:
	lw	a5,40(s1)
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	lw	a3,0(s10)
	li	a4,2
	sw	a4,76(s1)
	sw	a4,80(s1)
	sw	a5,88(s1)
	li	a4,3
	bgtu	a3,a4,.L727
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a6,4(s1)
	li	a4,1611
	lla	a3,.LANCHOR2-1040
	lla	a2,.LC0
	lla	a0,.LC67
	call	_printk
	j	.L727
.L841:
	li	a5,135168
	addi	a5,a5,784
	beq	a4,a5,.L935
.L718:
	li	a5,1
	sw	a5,76(s1)
	sw	a5,80(s1)
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	j	.L727
.L928:
	lw	a4,108(s1)
	lw	a5,-12(s2)
	bne	a4,a5,.L731
	mv	a1,s2
	addi	a0,s0,-88
	call	strcmp
	beq	a0,zero,.L732
	li	a2,8
	mv	a1,s2
	addi	a0,s0,-88
	call	strncmp
	bne	a0,zero,.L731
.L732:
	sw	s3,140(s1)
	li	a5,2
	bleu	s5,a5,.L936
.L734:
	lw	a4,224(s1)
	li	a5,1
	beq	a4,a5,.L742
	lw	a4,0(s10)
	lla	s2,policy_list
.L747:
	slli	a5,s3,1
	add	a5,a5,s3
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a3,36(a5)
	li	a5,3
	sw	a3,112(s1)
	bleu	a4,a5,.L937
.L748:
	lw	s4,140(s1)
	blt	s4,zero,.L938
.L749:
	lla	s3,.LANCHOR1
	lw	a4,52(s3)
	lw	a5,56(s3)
	lw	a0,48(s3)
	sw	a4,152(s1)
	sw	a5,156(s1)
	sw	a0,148(s1)
	call	kernel_mutex_init
	lw	a0,152(s1)
	call	kernel_mutex_init
	lw	a0,156(s1)
	call	kernel_mutex_init
	slli	a5,s4,1
	add	a4,a5,s4
	slli	a4,a4,4
	lw	a3,148(s1)
	add	a4,s2,a4
	lw	a4,8(a4)
	sw	a3,160(s1)
	beq	a4,zero,.L751
	lw	a3,152(s1)
.L751:
	add	a5,a5,s4
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a4,12(a5)
	sw	a3,164(s1)
	li	a5,0
	beq	a4,zero,.L752
	lw	a5,156(s1)
.L752:
	lw	a3,8(s1)
	sw	a5,168(s1)
	li	a4,257
	lw	s4,104(s1)
	lw	a5,108(s1)
	beq	a3,a4,.L939
.L753:
	li	a4,73728
	addi	a4,a4,16
	beq	s4,a4,.L940
.L842:
	li	a4,73728
	addi	a4,a4,17
	beq	s4,a4,.L941
.L843:
	li	a4,65536
	addi	a4,a4,528
	beq	s4,a4,.L942
.L844:
	li	a4,135168
	addi	a4,a4,272
	bne	s4,a4,.L845
	li	a4,196608
	addi	a4,a4,273
	bne	a5,a4,.L845
	li	a3,4
	j	.L758
.L930:
	lw	a4,108(s1)
	lw	a5,-12(s8)
	bne	a4,a5,.L737
	mv	a1,s8
	addi	a0,s0,-88
	call	strcmp
	beq	a0,zero,.L738
	li	a2,8
	mv	a1,s8
	addi	a0,s0,-88
	call	strncmp
	bne	a0,zero,.L737
.L738:
	sw	s9,140(s1)
	li	a5,2
	bleu	s5,a5,.L733
	mv	s3,s9
	j	.L734
.L938:
	lw	a4,0(s10)
	li	a5,6
	bleu	a4,a5,.L943
.L750:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L749
.L922:
	li	a5,208896
	addi	a5,a5,528
	bne	a3,a5,.L717
	li	a5,1
	sw	a5,228(s1)
	sw	a5,224(s1)
	li	a5,1
	sw	a5,76(s1)
	sw	a5,80(s1)
	lla	s10,CDC_GLOBAL_LOG_LEVEL
	j	.L727
.L940:
	li	a4,200704
	addi	a4,a4,16
	bne	a5,a4,.L842
.L907:
	li	a3,3
.L758:
	lw	a4,92(s3)
	sw	a3,124(s1)
	bne	a4,zero,.L770
.L826:
	mv	a0,s1
	call	VeSetDramType
	lw	a5,108(s1)
	lw	s4,104(s1)
	li	a4,1
	sw	a4,92(s3)
.L764:
	li	a4,4096
	addi	a4,a4,1593
	lw	a3,0(s10)
	mv	a2,s4
	mv	a1,a5
	beq	s4,a4,.L944
	bne	a5,zero,.L770
	li	a4,4096
	addi	a4,a4,1816
	bgtu	s4,a4,.L770
	li	a5,1073741824
	sw	a5,128(s1)
	li	a5,3
	bleu	a3,a5,.L772
	li	a5,4096
	addi	a5,a5,1587
	bne	s4,a5,.L945
.L776:
	li	a5,1
	sw	a5,132(s1)
.L780:
	li	a5,1
	sw	a5,136(s1)
.L786:
	li	a2,0
	li	a1,1
	mv	a0,tp
	call	__task_pid_nr_ns
	sw	a0,172(s1)
	li	a2,0
	mv	a0,tp
	li	a1,0
	call	__task_pid_nr_ns
	lw	a4,88(s1)
	sw	zero,180(s1)
	sw	zero,184(s1)
	sw	a0,176(s1)
	li	a5,1
	beq	a4,a5,.L946
.L788:
	li	a1,0
	mv	a0,s1
	call	veEnvDynamicClk
	lw	a0,64(s1)
	call	mutex_unlock
	lw	a5,36(s1)
	beq	a5,zero,.L947
.L791:
	lw	a4,0(s10)
	sw	zero,884(s1)
	li	a5,2
	bleu	a4,a5,.L948
.L914:
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s8,56(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	j	.L708
.L939:
	lw	a2,140(s1)
	li	a3,135168
	addi	a3,a3,1040
	slli	a4,a2,1
	add	a4,a4,a2
	slli	a4,a4,4
	add	a4,s2,a4
	lw	a4,12(a4)
	beq	s4,a3,.L949
.L754:
	beq	a4,zero,.L753
	li	a4,1
	sw	a4,116(s1)
	sw	a4,120(s1)
	j	.L753
.L949:
	li	a3,65536
	addi	a3,a3,16
	bne	a5,a3,.L754
	li	a3,1
	sw	zero,120(s1)
	sw	a3,116(s1)
	beq	a4,zero,.L755
	sw	a3,120(s1)
.L756:
	lw	a4,92(s3)
	li	a3,5
	sw	a3,124(s1)
	bne	a4,zero,.L764
	j	.L826
.L946:
	lw	a5,92(s1)
	bne	a5,zero,.L788
	li	a2,4096
	lw	a0,48(s11)
	mv	a1,a2
	addi	a1,a1,-576
	addi	a2,a2,-1920
	call	kmalloc_trace
	sw	a0,92(s1)
	bne	a0,zero,.L788
	lw	a4,0(s10)
	li	a5,6
	bgtu	a4,a5,.L788
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1998
	lla	a3,.LANCHOR2-1056
	lla	a2,.LC0
	lla	a0,.LC32
	call	_printk
	j	.L788
.L944:
	bne	a5,zero,.L770
	li	a5,536870912
	sw	a5,128(s1)
	li	a5,3
	bleu	a3,a5,.L772
	sw	zero,132(s1)
	j	.L786
.L755:
	lw	a4,92(s3)
	li	a3,5
	sw	a3,124(s1)
	beq	a4,zero,.L826
.L770:
	lw	a3,0(s10)
	sw	zero,128(s1)
	li	a4,3
	mv	a2,s4
	mv	a1,a5
	bleu	a3,a4,.L772
.L825:
	li	a5,73728
	addi	a5,a5,16
	beq	a2,a5,.L950
.L778:
	li	a5,1
	sw	a5,132(s1)
	bne	a1,zero,.L786
	li	a5,4096
	addi	a5,a5,1817
	bgtu	a2,a5,.L786
	j	.L780
.L947:
	lw	a1,24(s1)
	li	a5,899
	addi	a4,a1,-1
	bleu	a4,a5,.L915
	lw	a5,112(s1)
	li	a4,24
	beq	a5,a4,.L793
	bgt	a5,a4,.L794
	li	a4,17
	beq	a5,a4,.L795
	li	a4,22
	bne	a5,a4,.L797
	lw	a5,8(s1)
	li	a4,5
	addi	a5,a5,-275
	bgtu	a5,a4,.L799
	li	a4,41
	srl	a5,a4,a5
	andi	a5,a5,1
	beq	a5,zero,.L799
.L797:
	lw	a4,140(s1)
	mv	a0,s1
	slli	a5,a4,1
	add	a5,a5,a4
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a1,40(a5)
	call	VeSetSpeed
	j	.L791
.L941:
	li	a4,208896
	addi	a4,a4,16
	bne	a5,a4,.L843
	j	.L907
.L923:
	li	a5,65536
	addi	a5,a5,16
	bne	a3,a5,.L840
	j	.L719
.L742:
	lw	a0,48(s1)
	li	a2,0
	li	a1,1808
	call	rt_cedardev_ioctl
	lw	a4,0(s10)
	li	a5,3
	mv	s4,a0
	addi	s2,a0,-1
	bleu	a4,a5,.L951
	li	a5,998
	bgtu	s2,a5,.L952
	slli	a5,s3,1
	add	a5,a5,s3
	slli	a5,a5,4
	lla	s2,policy_list
	add	a5,s2,a5
	lw	a4,36(a5)
	sw	a0,40(a5)
	sw	a4,112(s1)
	j	.L748
.L942:
	li	a4,77824
	addi	a4,a4,16
	bne	a5,a4,.L844
	j	.L907
.L945:
	li	a5,4096
	addi	a5,a5,1616
	beq	s4,a5,.L776
	li	a5,4096
	addi	a5,a5,1638
	bgtu	s4,a5,.L778
	sw	zero,132(s1)
	j	.L786
.L952:
	slli	a5,s3,1
	add	a5,a5,s3
	slli	a5,a5,4
	lla	s2,policy_list
	add	a5,s2,a5
	lw	a5,36(a5)
	sw	a5,112(s1)
	j	.L748
.L845:
	li	a4,135168
	addi	a4,a4,528
	bne	s4,a4,.L756
	li	a4,135168
	addi	a4,a4,272
	bne	a5,a4,.L756
	li	a3,4
	j	.L758
.L795:
	lw	a5,8(s1)
	li	a4,275
	beq	a5,a4,.L800
	li	a4,278
	bne	a5,a4,.L797
.L800:
	li	a1,648
	mv	a0,s1
	call	VeSetSpeed
	j	.L791
.L935:
	li	a5,208896
	addi	a5,a5,528
	bne	a3,a5,.L718
	j	.L722
.L793:
	lw	a4,8(s1)
	li	a5,278
	bne	a4,a5,.L797
	li	a1,564
.L915:
	mv	a0,s1
	call	VeSetSpeed
	j	.L791
.L794:
	li	a4,43
	bne	a5,a4,.L797
	lw	a4,0(s10)
	li	a5,2
	bleu	a4,a5,.L953
.L803:
	lw	a0,48(s1)
	li	a1,4096
	addi	a1,a1,-1768
	li	a2,0
	call	rt_cedardev_ioctl
	lw	a4,0(s10)
	li	a5,2
	mv	s4,a0
	bleu	a4,a5,.L954
.L804:
	lw	a4,8(s1)
	li	a5,257
	lw	a0,64(s1)
	bne	a4,a5,.L805
	lw	a5,44(s1)
	beq	a5,zero,.L805
	bne	s4,zero,.L955
.L805:
	call	mutex_lock
	lw	a4,88(s3)
	li	a5,1
	beq	a4,a5,.L956
	lw	a0,64(s1)
	call	mutex_unlock
	lw	a0,160(s1)
	lw	s4,140(s1)
	call	mutex_lock
	slli	s3,s4,1
	add	a5,s3,s4
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a5,8(a5)
	bne	a5,zero,.L957
.L819:
	add	a5,s3,s4
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a5,12(a5)
	bne	a5,zero,.L958
.L820:
	lw	a0,48(s1)
	li	a1,4096
	addi	a1,a1,-1771
	li	a2,0
	call	rt_cedardev_ioctl
	lw	a0,160(s1)
	call	mutex_unlock
	add	a5,s3,s4
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a5,8(a5)
	bne	a5,zero,.L959
.L821:
	add	a5,s3,s4
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a5,12(a5)
	bne	a5,zero,.L960
.L822:
	lw	a4,0(s10)
	li	a5,3
	bgtu	a4,a5,.L797
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1499
	lla	a3,.LANCHOR2-948
	lla	a2,.LC0
	lla	a0,.LC82
	call	_printk
	j	.L797
.L950:
	li	a5,200704
	addi	a5,a5,16
	bne	a1,a5,.L778
	sw	zero,132(s1)
	j	.L786
.L799:
	li	a1,576
	mv	a0,s1
	call	VeSetSpeed
	j	.L791
.L956:
	lw	a4,0(s10)
	li	a5,3
	bleu	a4,a5,.L961
.L817:
	lw	a0,64(s1)
	call	mutex_unlock
	j	.L797
.L957:
	lw	a0,164(s1)
	call	mutex_lock
	j	.L819
.L960:
	lw	a0,168(s1)
	call	mutex_unlock
	j	.L822
.L959:
	lw	a0,164(s1)
	call	mutex_unlock
	j	.L821
.L958:
	mv	a0,s1
	call	lockJpegDecoder.isra.0
	j	.L820
.L955:
	call	mutex_lock
	lw	a4,88(s3)
	li	a5,1
	beq	a4,a5,.L962
	lw	a0,64(s1)
	call	mutex_unlock
	lw	a0,160(s1)
	lw	s5,140(s1)
	call	mutex_lock
	slli	s3,s5,1
	add	a5,s3,s5
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a5,8(a5)
	bne	a5,zero,.L963
.L809:
	add	a5,s3,s5
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a5,12(a5)
	bne	a5,zero,.L964
.L810:
	lw	a0,48(s1)
	li	a1,4096
	addi	a1,a1,-1772
	li	a2,0
	call	rt_cedardev_ioctl
	mv	s6,a0
	lw	a0,160(s1)
	call	mutex_unlock
	add	a5,s3,s5
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a5,8(a5)
	bne	a5,zero,.L965
.L811:
	add	a5,s3,s5
	slli	a5,a5,4
	add	a5,s2,a5
	lw	a5,12(a5)
	bne	a5,zero,.L966
.L812:
	lw	a4,0(s10)
	li	a5,3
	bleu	a4,a5,.L967
.L813:
	beq	s6,zero,.L808
	lw	a4,0(s10)
	li	a5,5
	bgtu	a4,a5,.L797
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,1557
	lla	a3,.LANCHOR2-996
	lla	a2,.LC0
	lla	a0,.LC80
	call	_printk
	j	.L797
.L962:
	lw	a4,0(s10)
	li	a5,3
	bleu	a4,a5,.L968
.L807:
	lw	a0,64(s1)
	call	mutex_unlock
.L808:
	mv	a1,s4
	mv	a0,s1
	call	VeSetSpeed
	lw	a4,0(s10)
	li	a5,3
	bgtu	a4,a5,.L791
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1561
	lla	a3,.LANCHOR2-996
	lla	a2,.LC0
	lla	a0,.LC81
	call	_printk
	j	.L791
.L933:
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	call	__stack_chk_fail
.L966:
	lw	a0,168(s1)
	call	mutex_unlock
	j	.L812
.L965:
	lw	a0,164(s1)
	call	mutex_unlock
	j	.L811
.L964:
	mv	a0,s1
	call	lockJpegDecoder.isra.0
	j	.L810
.L963:
	lw	a0,164(s1)
	call	mutex_lock
	j	.L809
.L919:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L710
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1854
	lla	a3,.LANCHOR2-1056
	lla	a2,.LC0
	lla	a0,.LC64
	call	_printk
	j	.L710
.L932:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1867
	lla	a3,.LANCHOR2-1056
	lla	a2,.LC0
	lla	a0,.LC65
	call	_printk
	j	.L713
.L961:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1477
	lla	a3,.LANCHOR2-948
	lla	a2,.LC0
	lla	a0,.LC50
	call	_printk
	j	.L817
.L954:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1553
	lla	a3,.LANCHOR2-996
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a1,s4
	lla	a0,.LC78
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L804
.L929:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1385
	lla	a3,.LANCHOR2-1020
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a3,s8
	addi	a2,s0,-88
	mv	a1,s9
	lla	a0,.LC69
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s5,0(s10)
	lw	s4,104(s1)
	j	.L736
.L931:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1398
	lla	a5,.LC70
	lla	a3,.LANCHOR2-1020
	lla	a2,.LC0
	lla	a0,.LC71
	call	_printk
	j	.L741
.L740:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1396
	lla	a3,.LANCHOR2-1020
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a2,s9
	mv	a1,s9
	lla	a0,.LC84
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s5,0(s10)
	j	.L829
.L967:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1466
	lla	a3,.LANCHOR2-976
	lla	a2,.LC0
	lla	a0,.LC79
	call	_printk
	j	.L813
.L953:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1551
	lla	a3,.LANCHOR2-996
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lw	a5,140(s1)
	li	a4,48
	lw	a2,44(s1)
	mul	a5,a5,a4
	lw	a1,8(s1)
	lla	a0,.LC77
	add	a5,s2,a5
	lw	a3,40(a5)
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L803
.L968:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1444
	lla	a3,.LANCHOR2-976
	lla	a2,.LC0
	lla	a0,.LC50
	call	_printk
	j	.L807
.L927:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1369
	lla	a3,.LANCHOR2-1020
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a3,s2
	addi	a2,s0,-88
	mv	a1,s3
	lla	a0,.LC69
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s5,0(s10)
	j	.L730
.L926:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,56(s1)
	mv	a6,a0
	li	a4,1884
	lla	a3,.LANCHOR2-1056
	lla	a2,.LC0
	lla	a0,.LC68
	call	_printk
	lw	s5,0(s10)
	j	.L729
.L925:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,12(a4)
	lw	a6,4(s1)
	li	a4,1599
	lla	a3,.LANCHOR2-1040
	lla	a2,.LC0
	lla	a0,.LC67
	call	_printk
	j	.L727
.L934:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,1875
	lla	a3,.LANCHOR2-1056
	lla	a2,.LC0
	lla	a0,.LC66
	call	_printk
	j	.L716
.L951:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	li	a4,1405
	mv	a5,a0
	lla	a3,.LANCHOR2-1020
	lla	a2,.LC0
	lla	a0,.LC72
	call	_printk
	li	a5,998
	lw	a4,0(s10)
	bgtu	s2,a5,.L969
	li	a5,48
	mul	a5,s3,a5
	lla	s2,policy_list
	add	a5,s2,a5
	sw	s4,40(a5)
	j	.L743
.L937:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a6,104(s1)
	lw	a7,108(s1)
	li	a4,1887
	lla	a3,.LANCHOR2-1056
	lla	a2,.LC0
	lla	a0,.LC74
	call	_printk
	j	.L748
.L936:
	mv	s9,s3
.L733:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,1396
	lla	a3,.LANCHOR2-1020
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	mv	a1,s9
	li	a2,52
	lla	a0,.LC84
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L828
.L969:
	lla	s2,policy_list
	j	.L743
.L948:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,2017
	lla	a3,.LANCHOR2-1056
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC83
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L914
.L772:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,12(a5)
	lw	a5,128(s1)
	lla	a2,.LC0
	li	a4,1944
	lla	a3,.LANCHOR2-1056
	lla	a0,.LC76
	call	_printk
	lw	a2,104(s1)
	li	a5,4096
	addi	a5,a5,1587
	lw	a1,108(s1)
	bne	a2,a5,.L769
	beq	a1,zero,.L776
.L769:
	li	a5,4096
	addi	a5,a5,1616
	bne	a2,a5,.L781
	beq	a1,zero,.L776
	j	.L825
.L943:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,297
	lla	a5,.LC75
	lla	a3,.LANCHOR2-1008
	lla	a2,.LC0
	lla	a0,.LC71
	call	_printk
	lw	s4,140(s1)
	j	.L750
.L781:
	bne	a1,zero,.L825
	li	a5,4096
	addi	a5,a5,1638
	bgtu	a2,a5,.L825
	sw	zero,132(s1)
	j	.L786
	.size	VeInitialize, .-VeInitialize
	.section	.rodata.str1.4
	.align	2
.LC85:
	.string	"%s: %s <%s:%u>: try to sync idle in loop!\n"
	.align	2
.LC86:
	.string	"%s: %s <%s:%u>: \033[40;31mwait ve mem sync idle bit too long, reset anyway after 10 ms.\033[0m\n"
	.text
	.align	1
	.type	veInquireIdle, @function
veInquireIdle:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	ra,60(sp)
	addi	s0,sp,64
	sw	zero,-56(s0)
	li	a5,2
	lw	a4,84(a1)
	mv	s3,a1
	mv	s2,a0
	beq	a0,a5,.L971
	li	a5,3
	beq	a0,a5,.L972
	lw	a5,4(a4)
	srli	a5,a5,9
	andi	a5,a5,1
	sw	a5,-56(s0)
.L973:
	lw	a5,-56(s0)
	beq	a5,zero,.L991
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
.L991:
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s9,20(sp)
	sw	s1,52(sp)
	sw	s4,40(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	lla	s9,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s9)
	li	a5,5
	mv	s5,a0
	mv	s6,a1
	bleu	a4,a5,.L992
.L975:
	li	s4,4194304
	addi	s4,s4,1
	li	s1,0
	li	s7,2
	li	s8,3
	j	.L986
.L994:
	srli	a5,a5,9
	andi	a5,a5,1
	sw	a5,-52(s0)
.L985:
	lw	a5,-52(s0)
	bne	a5,zero,.L990
.L986:
	call	ktime_get
	li	a2,1000
	li	a3,0
	call	__divdi3
	mv	a4,a0
	mv	a5,a1
	sub	a3,a4,s5
	sgtu	a4,a3,a4
	sub	a5,a5,s6
	addi	s1,s1,1
	li	a2,2
	li	a1,30
	li	a0,20
	sub	a5,a5,a4
	beq	s1,s4,.L979
	bgt	a5,zero,.L979
	beq	a5,zero,.L993
.L981:
	call	usleep_range_state
	lw	a5,84(s3)
	sw	zero,-52(s0)
	lw	a5,4(a5)
	beq	s2,s7,.L983
	bne	s2,s8,.L994
	srli	a5,a5,11
	andi	a5,a5,1
	sw	a5,-52(s0)
	lw	a5,-52(s0)
	beq	a5,zero,.L986
.L990:
	lw	s1,52(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
.L996:
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s2,48(sp)
	lw	s3,44(sp)
	addi	sp,sp,64
	jr	ra
.L983:
	srli	a5,a5,10
	andi	a5,a5,1
	sw	a5,-52(s0)
	j	.L985
.L993:
	li	a5,98304
	addi	a5,a5,1696
	bleu	a3,a5,.L981
.L979:
	lw	a4,0(s9)
	li	a5,6
	bleu	a4,a5,.L995
.L978:
	li	a1,8192
	mv	a0,a1
	addi	a0,a0,1808
	addi	a1,a1,1818
	li	a2,2
	call	usleep_range_state
	lw	s1,52(sp)
	lw	s4,40(sp)
	lw	s5,36(sp)
	lw	s6,32(sp)
	lw	s7,28(sp)
	lw	s8,24(sp)
	lw	s9,20(sp)
	j	.L996
.L972:
	lw	a5,4(a4)
	srli	a5,a5,11
	andi	a5,a5,1
	sw	a5,-56(s0)
	j	.L973
.L971:
	lw	a5,4(a4)
	srli	a5,a5,10
	andi	a5,a5,1
	sw	a5,-56(s0)
	j	.L973
.L992:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,409
	lla	a3,.LANCHOR2-928
	lla	a2,.LC0
	lla	a0,.LC85
	call	_printk
	j	.L975
.L995:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,419
	lla	a3,.LANCHOR2-928
	lla	a2,.LC0
	lla	a0,.LC86
	call	_printk
	j	.L978
	.size	veInquireIdle, .-veInquireIdle
	.section	.rodata.str1.4
	.align	2
.LC87:
	.string	"%s: %s <%s:%u>: wait jepg decoder interrupt timeout.\n"
	.align	2
.LC88:
	.string	"%s: %s <%s:%u>: wait ve interrupt timeout. ret = %d\n"
	.text
	.align	1
	.globl	VeWaitInterrupt
	.type	VeWaitInterrupt, @function
VeWaitInterrupt:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,4(a0)
	mv	s1,a0
	bne	a5,zero,.L1022
	lw	a5,0(a0)
	beq	a5,zero,.L1010
	lw	a5,116(a0)
	li	a2,1
	lw	a0,48(a0)
	beq	a5,zero,.L1008
	li	a1,1280
	call	rt_cedardev_ioctl
	ble	a0,zero,.L1023
	lw	a5,132(s1)
	beq	a5,zero,.L1002
	lw	a4,104(s1)
	li	a3,-4096
	addi	a3,a3,-1
	li	a5,131072
	and	a4,a4,a3
	addi	a5,a5,16
	lw	a3,108(s1)
	beq	a4,a5,.L1024
.L1006:
	mv	a1,s1
	li	a0,0
	call	veInquireIdle
.L1002:
	li	a0,0
.L997:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1008:
	li	a1,258
	call	rt_cedardev_ioctl
	ble	a0,zero,.L1025
	lw	a5,132(s1)
	beq	a5,zero,.L1002
	j	.L1006
.L1022:
	lw	a0,48(a0)
	li	a2,1
	li	a1,259
	call	rt_cedardev_ioctl
	ble	a0,zero,.L1010
	lw	a5,132(s1)
	beq	a5,zero,.L1002
	lw	a3,104(s1)
	li	a5,-4096
	addi	a5,a5,-1
	li	a4,131072
	and	a5,a3,a5
	addi	a4,a4,16
	lw	a2,108(s1)
	beq	a5,a4,.L1026
.L1013:
	li	a5,135168
	addi	a5,a5,272
	beq	a3,a5,.L1027
.L1014:
	li	a5,135168
	addi	a5,a5,528
	bne	a3,a5,.L1006
	li	a5,135168
	addi	a5,a5,272
	bne	a2,a5,.L1006
.L1003:
	mv	a1,s1
	li	a0,2
	call	veInquireIdle
	j	.L1002
.L1026:
	li	a5,196608
	addi	a5,a5,273
	bne	a2,a5,.L1013
	j	.L1003
.L1024:
	li	a5,196608
	addi	a5,a5,273
	bne	a3,a5,.L1006
	mv	a1,s1
	li	a0,3
	call	veInquireIdle
	j	.L1002
.L1027:
	li	a5,196608
	addi	a5,a5,273
	bne	a2,a5,.L1014
	j	.L1003
.L1023:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bleu	a4,a5,.L1028
.L1010:
	li	a0,-1
	j	.L997
.L1025:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,5
	bgtu	a4,a5,.L1010
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,902
	mv	a5,a0
	lla	a3,.LANCHOR2-888
	lla	a2,.LC0
	lla	a0,.LC88
	call	_printk
	li	a0,-1
	j	.L997
.L1028:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,20(a5)
	li	a4,945
	lla	a3,.LANCHOR2-912
	lla	a2,.LC0
	lla	a0,.LC87
	call	_printk
	li	a0,-1
	j	.L997
	.size	VeWaitInterrupt, .-VeWaitInterrupt
	.section	.rodata.str1.4
	.align	2
.LC89:
	.string	"vcu mode: no need enable"
	.text
	.align	1
	.globl	VeEnableVe
	.type	VeEnableVe, @function
VeEnableVe:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a2,144(a0)
	li	a5,1
	mv	s1,a0
	beq	a2,a5,.L1040
.L1030:
	lw	a4,88(s1)
	li	a5,1
	beq	a4,a5,.L1041
	lw	a5,4(s1)
	bne	a5,zero,.L1042
	lw	a5,0(s1)
	beq	a5,zero,.L1029
	lw	a5,116(s1)
	beq	a5,zero,.L1034
	lw	a0,68(s1)
	call	mutex_lock
	lw	a5,84(s1)
	li	a4,135168
	addi	a4,a4,802
	lw	a3,0(a5)
	ori	a3,a3,32
	sw	a3,0(a5)
	lw	a3,104(s1)
	beq	a3,a4,.L1043
.L1035:
	lw	a0,68(s1)
	call	mutex_unlock
.L1029:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1042:
	mv	a0,s1
	call	enableEncoder
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1041:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L1029
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1527
	lla	a3,.LANCHOR2-864
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC89
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L1029
.L1040:
	lw	a0,48(a0)
	li	a1,1536
	call	rt_cedardev_ioctl
	j	.L1030
.L1034:
	mv	a0,s1
	call	enableDecoder
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1043:
	lw	a3,108(s1)
	li	a4,65536
	addi	a4,a4,16
	bne	a3,a4,.L1035
	lw	a4,0(a5)
	li	a3,4096
	addi	a3,a3,-2048
	ori	a4,a4,128
	sw	a4,0(a5)
	lw	a4,0(a5)
	or	a4,a4,a3
	sw	a4,0(a5)
	j	.L1035
	.size	VeEnableVe, .-VeEnableVe
	.section	.rodata.str1.4
	.align	2
.LC90:
	.string	"vcu mode: no need disable"
	.text
	.align	1
	.globl	VeDisableVe
	.type	VeDisableVe, @function
VeDisableVe:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,144(a0)
	li	a5,1
	mv	s1,a0
	beq	a4,a5,.L1075
.L1045:
	lw	a4,88(s1)
	li	a5,1
	beq	a4,a5,.L1076
	lw	a5,4(s1)
	bne	a5,zero,.L1077
	lw	a5,0(s1)
	beq	a5,zero,.L1044
	lw	a5,116(s1)
	lw	a0,68(s1)
	beq	a5,zero,.L1055
	call	mutex_lock
	lw	a5,136(s1)
	bne	a5,zero,.L1078
.L1056:
	lw	a4,84(s1)
	lw	a5,0(a4)
	andi	a5,a5,-33
	sw	a5,0(a4)
	lw	a0,68(s1)
	call	mutex_unlock
.L1044:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1077:
	lw	a0,68(s1)
	call	mutex_lock
	lw	a5,136(s1)
	bne	a5,zero,.L1079
.L1049:
	lw	a3,104(s1)
	li	a5,4096
	addi	a5,a5,1571
	andi	a2,a3,-65
	lw	a4,84(s1)
	lw	a1,108(s1)
	beq	a2,a5,.L1080
.L1058:
	li	a5,4096
	addi	a5,a5,1573
	beq	a3,a5,.L1081
.L1059:
	li	a5,4096
	addi	a5,a5,1617
	beq	a3,a5,.L1082
.L1053:
	lw	a5,0(a4)
	andi	a5,a5,-65
	sw	a5,0(a4)
	lw	a5,32(s1)
	bne	a5,zero,.L1073
	lw	a5,0(a4)
	andi	a5,a5,-129
	sw	a5,0(a4)
	j	.L1073
.L1076:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L1044
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1492
	lla	a3,.LANCHOR2-852
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC90
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L1044
.L1075:
	lw	a0,48(a0)
	li	a2,0
	li	a1,1536
	call	rt_cedardev_ioctl
	j	.L1045
.L1055:
	call	mutex_lock
	lw	a5,136(s1)
	bne	a5,zero,.L1083
.L1057:
	lw	a4,84(s1)
.L1074:
	lw	a5,0(a4)
	andi	a5,a5,-16
	ori	a5,a5,7
	sw	a5,0(a4)
.L1073:
	lw	a0,68(s1)
	call	mutex_unlock
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L1080:
	bne	a1,zero,.L1058
	j	.L1074
.L1079:
	mv	a1,s1
	li	a0,0
	call	veInquireIdle
	j	.L1049
.L1081:
	bne	a1,zero,.L1059
	j	.L1074
.L1083:
	mv	a1,s1
	li	a0,0
	call	veInquireIdle
	j	.L1057
.L1078:
	mv	a1,s1
	li	a0,0
	call	veInquireIdle
	j	.L1056
.L1082:
	bne	a1,zero,.L1053
	j	.L1074
	.size	VeDisableVe, .-VeDisableVe
	.align	1
	.globl	setTopRegistersJpeg
	.type	setTopRegistersJpeg, @function
setTopRegistersJpeg:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	li	a1,0
	mv	s1,a0
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	call	getGroupRegAddr_fromRegMap
	lw	a4,0(s2)
	li	a5,6
	mv	a6,a0
	bleu	a4,a5,.L1092
.L1085:
	lw	a4,28(a6)
	li	a5,4096
	addi	a5,a5,1561
	andi	a4,a4,-257
	sw	a4,28(a6)
	lw	a4,104(s1)
	beq	a4,a5,.L1093
.L1086:
	lw	a0,68(s1)
	call	mutex_lock
	mv	a0,s1
	li	a1,0
	call	getGroupRegAddr_fromRegMap
	lw	a4,0(s2)
	li	a5,6
	mv	s2,a0
	bleu	a4,a5,.L1094
.L1087:
	lw	a5,12(s1)
	li	a4,4096
	blt	a5,a4,.L1088
	lw	a5,0(s2)
	li	a3,2097152
	li	a4,4194304
	or	a5,a5,a3
	sw	a5,0(s2)
	lw	a5,0(s2)
	or	a5,a5,a4
	sw	a5,0(s2)
.L1089:
	lw	a0,68(s1)
	call	mutex_unlock
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	addi	sp,sp,32
	jr	ra
.L1088:
	li	a4,2047
	ble	a5,a4,.L1090
	lw	a5,0(s2)
	li	a3,2097152
	li	a4,-4194304
	or	a5,a5,a3
	sw	a5,0(s2)
	lw	a5,0(s2)
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,0(s2)
	j	.L1089
.L1090:
	lw	a5,0(s2)
	li	a4,-2097152
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,0(s2)
	lw	a5,0(s2)
	li	a4,-4194304
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,0(s2)
	j	.L1089
.L1093:
	lw	a5,108(s1)
	bne	a5,zero,.L1086
	lw	a5,28(a6)
	andi	a5,a5,-1025
	sw	a5,28(a6)
	j	.L1086
.L1094:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a6,a0
	addi	a4,a4,-1808
	li	a5,0
	lla	a3,.LANCHOR0+1616
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	j	.L1087
.L1092:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	sw	a0,-20(s0)
	addi	a4,a4,-1808
	li	a5,0
	lla	a3,.LANCHOR0+1616
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	a6,-20(s0)
	j	.L1085
	.size	setTopRegistersJpeg, .-setTopRegistersJpeg
	.section	.rodata.str1.4
	.align	2
.LC91:
	.string	"vcu mode: no need reset"
	.text
	.align	1
	.globl	VeReset
	.type	VeReset, @function
VeReset:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	ra,28(sp)
	addi	s0,sp,32
	lw	a4,88(a0)
	li	a5,1
	beq	a4,a5,.L1169
	sw	s1,20(sp)
	lw	a5,4(a0)
	mv	s1,a0
	bne	a5,zero,.L1170
	lw	a5,0(a0)
	bne	a5,zero,.L1171
.L1168:
	lw	s1,20(sp)
.L1095:
	lw	ra,28(sp)
	lw	s0,24(sp)
	addi	sp,sp,32
	jr	ra
.L1171:
	lw	a5,104(a0)
	lw	a4,116(a0)
	lw	a2,108(a0)
	andi	a3,a5,-257
	beq	a4,zero,.L1104
	li	a4,135168
	addi	a4,a4,16
	beq	a3,a4,.L1172
.L1136:
	li	a4,135168
	addi	a4,a4,528
	beq	a5,a4,.L1173
.L1137:
	li	a4,135168
	addi	a4,a4,802
	beq	a5,a4,.L1174
.L1138:
	li	a4,135168
	addi	a4,a4,1040
	beq	a5,a4,.L1175
.L1139:
	lw	a0,68(s1)
	call	mutex_lock
	lw	a5,136(s1)
	bne	a5,zero,.L1176
.L1109:
	lw	a4,84(s1)
	lw	a5,0(a4)
	andi	a5,a5,-33
	sw	a5,0(a4)
	lw	a0,68(s1)
	call	mutex_unlock
	lw	a0,68(s1)
	call	mutex_lock
	lw	a5,84(s1)
	lw	a4,44(a5)
	ori	a4,a4,1
	sw	a4,44(a5)
	lw	a4,44(a5)
	andi	a4,a4,-2
	sw	a4,44(a5)
	lw	a0,68(s1)
	call	mutex_unlock
	lw	a0,68(s1)
	call	mutex_lock
	lw	a5,84(s1)
	li	a4,135168
	addi	a4,a4,802
	lw	a3,0(a5)
	ori	a3,a3,32
	sw	a3,0(a5)
	lw	a3,104(s1)
	beq	a3,a4,.L1177
.L1110:
	lw	a0,68(s1)
	call	mutex_unlock
	mv	a0,s1
	call	setTopRegistersJpeg
	lw	s1,20(sp)
	j	.L1095
.L1170:
	lw	a3,140(a0)
	lla	a4,policy_list
	slli	a5,a3,1
	add	a5,a5,a3
	slli	a5,a5,4
	add	a5,a4,a5
	lw	a4,8(a5)
	bne	a4,zero,.L1100
	lw	a5,12(a5)
	bne	a5,zero,.L1100
	lw	a0,48(a0)
	li	a2,0
	li	a1,260
	call	rt_cedardev_ioctl
	lw	a4,104(s1)
	li	a5,4096
	addi	a5,a5,1635
	bne	a4,a5,.L1135
	lw	a5,108(s1)
	beq	a5,zero,.L1168
.L1135:
	mv	a0,s1
	call	VeSetDramType
	lw	s1,20(sp)
	j	.L1095
.L1100:
	lw	a0,68(s1)
	call	mutex_lock
	lw	a5,84(s1)
	li	a2,16777216
	li	a3,-16777216
	lw	a4,4(a5)
	addi	a3,a3,-1
	or	a4,a4,a2
	sw	a4,4(a5)
	lw	a4,4(a5)
	and	a4,a4,a3
	sw	a4,4(a5)
	lw	a0,68(s1)
	call	mutex_unlock
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L1168
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,886
	lla	a3,.LANCHOR2-840
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC34
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	lw	s1,20(sp)
	j	.L1095
.L1169:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bgtu	a4,a5,.L1095
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,4096
	addi	a4,a4,-1936
	lla	a3,__FUNCTION__.37
	lla	a2,.LC0
	lla	a0,.LC3
	call	_printk
	lla	a0,.LC91
	call	PRINTK_FLOAT
	lla	a0,.LC5
	call	_printk
	j	.L1095
.L1104:
	li	a4,135168
	addi	a4,a4,16
	beq	a3,a4,.L1178
.L1140:
	li	a4,135168
	addi	a4,a4,528
	beq	a5,a4,.L1179
.L1141:
	li	a4,135168
	addi	a4,a4,802
	beq	a5,a4,.L1180
.L1142:
	li	a4,135168
	addi	a4,a4,1040
	beq	a5,a4,.L1181
.L1143:
	sw	s2,16(sp)
	lw	a0,68(s1)
	call	mutex_lock
	lw	a5,136(s1)
	bne	a5,zero,.L1182
.L1115:
	lw	a4,84(s1)
	lw	a5,0(a4)
	andi	a5,a5,-16
	ori	a5,a5,7
	sw	a5,0(a4)
	lw	a0,68(s1)
	call	mutex_unlock
	lw	a5,20(s1)
	bne	a5,zero,.L1116
	lw	a3,140(s1)
	lla	a4,policy_list
	slli	a5,a3,1
	add	a5,a5,a3
	slli	a5,a5,4
	add	a5,a4,a5
	lw	a4,8(a5)
	bne	a4,zero,.L1117
	lw	a5,12(a5)
	beq	a5,zero,.L1118
.L1117:
	lw	a0,68(s1)
	call	mutex_lock
	lw	a5,84(s1)
	li	a2,65536
	li	a3,-65536
	lw	a4,4(a5)
	addi	a3,a3,-1
	or	a4,a4,a2
	sw	a4,4(a5)
	lw	a4,4(a5)
	and	a4,a4,a3
	sw	a4,4(a5)
	lw	a0,68(s1)
	call	mutex_unlock
.L1119:
	lw	a4,88(s1)
	li	a5,1
	mv	a0,s1
	beq	a4,a5,.L1183
	call	enableDecoder
.L1123:
	li	a1,0
	mv	a0,s1
	call	getGroupRegAddr_fromRegMap
	lla	s2,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(s2)
	li	a5,6
	mv	a6,a0
	bleu	a4,a5,.L1184
.L1124:
	lw	a4,28(a6)
	li	a5,4096
	addi	a5,a5,1561
	andi	a4,a4,-257
	sw	a4,28(a6)
	lw	a4,104(s1)
	beq	a4,a5,.L1185
.L1125:
	sw	zero,196(a6)
	sh	zero,200(a6)
	sh	zero,202(a6)
	sh	zero,204(a6)
	sh	zero,206(a6)
	lw	a5,232(a6)
	li	a4,-536870912
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,232(a6)
	lw	a5,232(a6)
	li	a4,-268435456
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,232(a6)
	lw	a5,232(a6)
	li	a4,-268435456
	slli	a5,a5,2
	srli	a5,a5,2
	sw	a5,232(a6)
	lw	a5,232(a6)
	and	a5,a5,a4
	sw	a5,232(a6)
	lw	a5,236(a6)
	andi	a5,a5,-113
	sw	a5,236(a6)
	lw	a5,236(a6)
	andi	a5,a5,-8
	sw	a5,236(a6)
	lw	a5,80(a6)
	andi	a5,a5,-4
	sw	a5,80(a6)
	lw	a5,80(a6)
	andi	a5,a5,-13
	sw	a5,80(a6)
	sw	zero,84(a6)
	lw	a0,68(s1)
	call	mutex_lock
	mv	a0,s1
	li	a1,0
	call	getGroupRegAddr_fromRegMap
	lw	a4,0(s2)
	li	a5,6
	mv	s2,a0
	bleu	a4,a5,.L1186
.L1126:
	lw	a5,0(s2)
	li	a4,4096
	ori	a5,a5,1024
	sw	a5,0(s2)
	lw	a5,12(s1)
	blt	a5,a4,.L1127
	lw	a5,0(s2)
	li	a3,2097152
	li	a4,4194304
	or	a5,a5,a3
	sw	a5,0(s2)
	lw	a5,0(s2)
	or	a5,a5,a4
	sw	a5,0(s2)
.L1128:
	lw	a5,124(s1)
	li	a4,4
	bgt	a5,a4,.L1130
	li	a4,2
	bgt	a5,a4,.L1131
	beq	a5,zero,.L1132
	addi	a5,a5,-1
	li	a4,1
	bgtu	a5,a4,.L1133
	lw	a5,0(s2)
	li	a4,-196608
	addi	a4,a4,-1
	and	a5,a5,a4
	li	a4,65536
	or	a5,a5,a4
	sw	a5,0(s2)
.L1133:
	lw	a0,68(s1)
	call	mutex_unlock
	lw	s1,20(sp)
	lw	s2,16(sp)
	j	.L1095
.L1175:
	li	a5,65536
	addi	a5,a5,16
	bne	a2,a5,.L1139
	j	.L1168
.L1181:
	li	a5,65536
	addi	a5,a5,16
	bne	a2,a5,.L1143
	j	.L1168
.L1178:
	li	a4,196608
	addi	a4,a4,273
	bne	a2,a4,.L1140
	j	.L1168
.L1172:
	li	a4,196608
	addi	a4,a4,273
	bne	a2,a4,.L1136
	j	.L1168
.L1173:
	li	a4,135168
	addi	a4,a4,272
	bne	a2,a4,.L1137
	j	.L1168
.L1179:
	li	a4,135168
	addi	a4,a4,272
	bne	a2,a4,.L1141
	j	.L1168
.L1127:
	li	a4,4096
	addi	a4,a4,-2048
	ble	a5,a4,.L1129
	lw	a5,0(s2)
	li	a3,2097152
	li	a4,-4194304
	or	a5,a5,a3
	sw	a5,0(s2)
	lw	a5,0(s2)
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,0(s2)
	j	.L1128
.L1116:
	li	a4,1
	bne	a5,a4,.L1119
.L1118:
	lw	a0,48(s1)
	li	a2,0
	li	a1,260
	call	rt_cedardev_ioctl
	lw	a4,104(s1)
	li	a5,4096
	addi	a5,a5,1635
	bne	a4,a5,.L1120
	lw	a5,108(s1)
	beq	a5,zero,.L1119
.L1120:
	mv	a0,s1
	call	VeSetDramType
	j	.L1119
.L1174:
	li	a4,65536
	addi	a4,a4,16
	bne	a2,a4,.L1138
	j	.L1168
.L1180:
	li	a4,65536
	addi	a4,a4,16
	bne	a2,a4,.L1142
	j	.L1168
.L1177:
	lw	a3,108(s1)
	li	a4,65536
	addi	a4,a4,16
	bne	a3,a4,.L1110
	lw	a4,0(a5)
	li	a3,4096
	addi	a3,a3,-2048
	ori	a4,a4,128
	sw	a4,0(a5)
	lw	a4,0(a5)
	or	a4,a4,a3
	sw	a4,0(a5)
	j	.L1110
.L1185:
	lw	a5,108(s1)
	bne	a5,zero,.L1125
	lw	a5,28(a6)
	andi	a5,a5,-1025
	sw	a5,28(a6)
	j	.L1125
.L1183:
	call	enableVcuFunc
	j	.L1123
.L1182:
	mv	a1,s1
	li	a0,0
	call	veInquireIdle
	j	.L1115
.L1176:
	mv	a1,s1
	li	a0,0
	call	veInquireIdle
	j	.L1109
.L1130:
	addi	a5,a5,-5
	li	a4,1
	bgtu	a5,a4,.L1133
	lw	a5,0(s2)
	li	a3,196608
	li	a4,1048576
	or	a5,a5,a3
	sw	a5,0(s2)
	lw	a5,0(s2)
	or	a5,a5,a4
	sw	a5,0(s2)
	j	.L1133
.L1129:
	lw	a5,0(s2)
	li	a4,-2097152
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,0(s2)
	lw	a5,0(s2)
	li	a4,-4194304
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,0(s2)
	j	.L1128
.L1132:
	lw	a5,0(s2)
	li	a4,-196608
	addi	a4,a4,-1
	and	a5,a5,a4
	sw	a5,0(s2)
	j	.L1133
.L1131:
	lw	a5,0(s2)
	li	a4,-196608
	addi	a4,a4,-1
	and	a5,a5,a4
	li	a4,131072
	or	a5,a5,a4
	sw	a5,0(s2)
	j	.L1133
.L1186:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	mv	a6,a0
	addi	a4,a4,-1808
	li	a5,0
	lla	a3,.LANCHOR0+1616
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	j	.L1126
.L1184:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,4096
	sw	a0,-20(s0)
	addi	a4,a4,-1808
	li	a5,0
	lla	a3,.LANCHOR0+1616
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	lw	a6,-20(s0)
	j	.L1124
	.size	VeReset, .-VeReset
	.align	1
	.globl	getVeAwOpsS
	.type	getVeAwOpsS, @function
getVeAwOpsS:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lla	a0,.LANCHOR1+104
	addi	sp,sp,16
	jr	ra
	.size	getVeAwOpsS, .-getVeAwOpsS
	.globl	_veAwOpsS
	.globl	g_Ve2RegisterMutex
	.globl	g_Ve2Mutex
	.globl	gjdecMutex
	.globl	gencMutex
	.globl	gdecMutex
	.globl	gVeRegisterMutex
	.globl	gVeMutex
	.globl	vcu_wait_time_s
	.data
	.align	3
	.set	.LANCHOR1,. + 0
	.type	gVeEnvironmentInfo, @object
	.size	gVeEnvironmentInfo, 104
gVeEnvironmentInfo:
	.word	0
	.word	-1
	.word	0
	.word	-1
	.word	0
	.word	0
	.zero	8
	.word	gVeMutex
	.word	gVeRegisterMutex
	.word	g_Ve2Mutex
	.word	g_Ve2RegisterMutex
	.word	gdecMutex
	.word	gencMutex
	.word	gjdecMutex
	.word	0
	.word	0
	.word	0
	.word	0
	.zero	4
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.zero	4
	.type	_veAwOpsS, @object
	.size	_veAwOpsS, 172
_veAwOpsS:
	.word	VeInitialize
	.word	VeRelease
	.word	VeLock
	.word	VeUnLock
	.word	VeReset
	.word	VeForceReset
	.word	VeWaitInterrupt
	.word	VeGetChipId
	.word	VeGetIcVeVersion
	.word	VeGetGroupRegAddr
	.word	VeGetDramType
	.word	VeGetPhyOffset
	.word	VeSetDramType
	.word	VeSetDdrMode
	.word	VeSetSpeed
	.word	VeGetSpeed
	.word	VeSetEnableAfbcFlag
	.word	VeSetAdjustDramSpeedFlag
	.word	VeEnableVe
	.word	VeDisableVe
	.word	VeInitEncoderPerformance
	.word	VeUninitEncoderPerformance
	.word	VeGetIommuAddr
	.word	VeFreeIommuAddr
	.word	VeFlushCache
	.word	VeSetProcInfo
	.word	VeStopProcInfo
	.word	VeProcInfoUpdate
	.word	VeProcInfoReset
	.word	VeUpdateCaseLoad
	.word	VeGetEncoderVersion
	.word	VeWaitInterruptVcu_V2
	.word	VeSetMode_V2
	.word	VeGetLbcParameter
	.word	ve_user_enc_stop
	.word	VeGetViDropFrame
	.word	ve_need_more_timeout_time
	.word	VeForceWakeUp
	.zero	12
	.word	ve_get_int_ret
	.word	VeGetVcuDebugInfo
	.type	g_Ve2RegisterMutex, @object
	.size	g_Ve2RegisterMutex, 20
g_Ve2RegisterMutex:
	.word	0
	.word	0
	.zero	4
	.word	g_Ve2RegisterMutex+12
	.word	g_Ve2RegisterMutex+12
	.type	g_Ve2Mutex, @object
	.size	g_Ve2Mutex, 20
g_Ve2Mutex:
	.word	0
	.word	0
	.zero	4
	.word	g_Ve2Mutex+12
	.word	g_Ve2Mutex+12
	.type	gjdecMutex, @object
	.size	gjdecMutex, 20
gjdecMutex:
	.word	0
	.word	0
	.zero	4
	.word	gjdecMutex+12
	.word	gjdecMutex+12
	.type	gencMutex, @object
	.size	gencMutex, 20
gencMutex:
	.word	0
	.word	0
	.zero	4
	.word	gencMutex+12
	.word	gencMutex+12
	.type	gdecMutex, @object
	.size	gdecMutex, 20
gdecMutex:
	.word	0
	.word	0
	.zero	4
	.word	gdecMutex+12
	.word	gdecMutex+12
	.type	gVeRegisterMutex, @object
	.size	gVeRegisterMutex, 20
gVeRegisterMutex:
	.word	0
	.word	0
	.zero	4
	.word	gVeRegisterMutex+12
	.word	gVeRegisterMutex+12
	.type	gVeMutex, @object
	.size	gVeMutex, 20
gVeMutex:
	.word	0
	.word	0
	.zero	4
	.word	gVeMutex+12
	.word	gVeMutex+12
	.type	policy_list, @object
	.size	policy_list, 2496
policy_list:
	.word	5667
	.word	0
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	0
	.word	300
	.zero	4
	.word	5669
	.word	0
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	1
	.word	300
	.zero	4
	.word	5683
	.word	0
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	2
	.word	300
	.zero	4
	.word	5689
	.word	0
	.word	1
	.word	0
	.string	"00000000"
	.zero	11
	.word	3
	.word	300
	.zero	4
	.word	5712
	.word	0
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	4
	.word	300
	.zero	4
	.word	5731
	.word	0
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	5
	.word	300
	.zero	4
	.word	5735
	.word	0
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	14
	.word	300
	.zero	4
	.word	5747
	.word	0
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	6
	.word	360
	.zero	4
	.word	5760
	.word	0
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	7
	.word	420
	.zero	4
	.word	5760
	.word	0
	.word	0
	.word	0
	.string	"00000081"
	.zero	11
	.word	7
	.word	420
	.zero	4
	.word	5760
	.word	0
	.word	0
	.word	0
	.string	"00000042"
	.zero	11
	.word	8
	.word	420
	.zero	4
	.word	5760
	.word	0
	.word	0
	.word	0
	.string	"00000083"
	.zero	11
	.word	8
	.word	420
	.zero	4
	.word	5760
	.word	0
	.word	0
	.word	0
	.string	"H2"
	.zero	17
	.word	9
	.word	420
	.zero	4
	.word	5760
	.word	0
	.word	0
	.word	0
	.string	"H3s"
	.zero	16
	.word	10
	.word	420
	.zero	4
	.word	5761
	.word	0
	.word	0
	.word	1
	.string	"00000000"
	.zero	11
	.word	11
	.word	360
	.zero	4
	.word	5769
	.word	0
	.word	0
	.word	1
	.string	"00000000"
	.zero	11
	.word	12
	.word	360
	.zero	4
	.word	5889
	.word	0
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	13
	.word	360
	.zero	4
	.word	5895
	.word	0
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	15
	.word	360
	.zero	4
	.word	5912
	.word	0
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	16
	.word	360
	.zero	4
	.word	73744
	.word	200720
	.word	0
	.word	0
	.string	"00000003"
	.zero	11
	.word	17
	.word	552
	.zero	4
	.word	73744
	.word	200720
	.word	0
	.word	0
	.string	"00000004"
	.zero	11
	.word	17
	.word	552
	.zero	4
	.word	73744
	.word	200720
	.word	0
	.word	0
	.string	"00000008"
	.zero	11
	.word	17
	.word	552
	.zero	4
	.word	131088
	.word	196881
	.word	1
	.word	1
	.string	"00000000"
	.zero	11
	.word	18
	.word	300
	.zero	4
	.word	135184
	.word	196881
	.word	1
	.word	1
	.string	"00000000"
	.zero	11
	.word	19
	.word	600
	.zero	4
	.word	73744
	.word	196881
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	20
	.word	540
	.zero	4
	.word	135440
	.word	196881
	.word	1
	.word	1
	.string	"00000000"
	.zero	11
	.word	21
	.word	600
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00000003"
	.zero	11
	.word	22
	.word	624
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00000004"
	.zero	11
	.word	22
	.word	624
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00000008"
	.zero	11
	.word	22
	.word	624
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00005000"
	.zero	11
	.word	23
	.word	624
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00005400"
	.zero	11
	.word	23
	.word	624
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00006c00"
	.zero	11
	.word	23
	.word	624
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00002000"
	.zero	11
	.word	34
	.word	648
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00002100"
	.zero	11
	.word	37
	.word	648
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00005c00"
	.zero	11
	.word	24
	.word	624
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00007c00"
	.zero	11
	.word	25
	.word	624
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00002c00"
	.zero	11
	.word	26
	.word	624
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00007400"
	.zero	11
	.word	27
	.word	624
	.zero	4
	.word	73745
	.word	208912
	.word	0
	.word	0
	.string	"00002400"
	.zero	11
	.word	28
	.word	624
	.zero	4
	.word	73744
	.word	197136
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	29
	.word	600
	.zero	4
	.word	73744
	.word	197136
	.word	0
	.word	0
	.string	"00001c00"
	.zero	11
	.word	30
	.word	600
	.zero	4
	.word	73744
	.word	197136
	.word	0
	.word	0
	.string	"00001400"
	.zero	11
	.word	31
	.word	600
	.zero	4
	.word	66064
	.word	77840
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	32
	.word	576
	.zero	4
	.word	66064
	.word	77840
	.word	0
	.word	0
	.string	"00003400"
	.zero	11
	.word	35
	.word	576
	.zero	4
	.word	73745
	.word	209168
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	33
	.word	576
	.zero	4
	.word	73745
	.word	209424
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	36
	.word	498
	.zero	4
	.word	73745
	.word	209424
	.word	0
	.word	0
	.string	"00005f10"
	.zero	11
	.word	39
	.word	498
	.zero	4
	.word	73745
	.word	209424
	.word	0
	.word	0
	.string	"00005f30"
	.zero	11
	.word	38
	.word	498
	.zero	4
	.word	135952
	.word	209424
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	40
	.word	300
	.zero	4
	.word	135970
	.word	65552
	.word	0
	.word	1
	.string	"00000000"
	.zero	11
	.word	41
	.word	456
	.zero	4
	.word	135968
	.word	209680
	.word	1
	.word	0
	.string	"00000000"
	.zero	11
	.word	42
	.word	560
	.zero	4
	.word	136208
	.word	65552
	.word	0
	.word	0
	.string	"00000000"
	.zero	11
	.word	43
	.word	512
	.zero	4
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.set	.LANCHOR2,. + 4096
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 20
__FUNCTION__.16:
	.string	"VeSetEnableAfbcFlag"
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 25
__FUNCTION__.15:
	.string	"VeSetAdjustDramSpeedFlag"
	.zero	3
	.type	__FUNCTION__.45, @object
	.size	__FUNCTION__.45, 27
__FUNCTION__.45:
	.string	"getGroupRegAddr_fromRegMap"
	.zero	1
	.type	mVeRegisterGroupMap3, @object
	.size	mVeRegisterGroupMap3, 588
mVeRegisterGroupMap3:
	.word	20
	.string	"DEC/Top Level"
	.zero	6
	.word	0
	.word	1
	.string	"DEC/Mpeg 1/2/4"
	.zero	5
	.word	256
	.word	2
	.string	"DEC/H264"
	.zero	11
	.word	512
	.word	3
	.string	"DEC/VC-1"
	.zero	11
	.word	768
	.word	4
	.string	"DEC/RV"
	.zero	13
	.word	1024
	.word	5
	.string	"DEC/H265"
	.zero	11
	.word	1280
	.word	19
	.string	"DEC/VCU"
	.zero	12
	.word	1536
	.word	6
	.string	"DEC/JPEG"
	.zero	11
	.word	3584
	.word	7
	.string	"DEC/AVS"
	.zero	12
	.word	512
	.word	8
	.string	"DEC/VP9"
	.zero	12
	.word	1280
	.word	9
	.string	"DEC/AVS2"
	.zero	11
	.word	1280
	.word	10
	.string	"VE/Top1 Level"
	.zero	6
	.word	3840
	.word	21
	.string	"ENC/Top Level"
	.zero	6
	.word	2048
	.word	11
	.string	"ENC/VCU"
	.zero	12
	.word	2304
	.word	12
	.string	"ENC/ENCPP"
	.zero	10
	.word	2560
	.word	13
	.string	"ENC/JPEG"
	.zero	11
	.word	2816
	.word	14
	.string	"ENC/JPEG"
	.zero	11
	.word	2816
	.word	15
	.string	"ENC/JPEG"
	.zero	11
	.word	2816
	.word	16
	.string	"ENC/H265_EXT"
	.zero	7
	.word	3072
	.word	17
	.string	"ENC/H264_EXT"
	.zero	7
	.word	3072
	.word	18
	.string	"VE/Top Level bak"
	.zero	3
	.word	3328
	.type	mVeRegisterGroupMap, @object
	.size	mVeRegisterGroupMap, 308
mVeRegisterGroupMap:
	.word	0
	.string	"VE/Top Level"
	.zero	7
	.word	0
	.word	1
	.string	"DEC/Mpeg 1/2/4"
	.zero	5
	.word	256
	.word	2
	.string	"DEC/H264"
	.zero	11
	.word	512
	.word	3
	.string	"DEC/VC-1"
	.zero	11
	.word	768
	.word	4
	.string	"DEC/RV"
	.zero	13
	.word	1024
	.word	5
	.string	"DEC/H265"
	.zero	11
	.word	1280
	.word	6
	.string	"DEC/JPEG"
	.zero	11
	.word	3584
	.word	7
	.string	"DEC/AVS"
	.zero	12
	.word	512
	.word	9
	.string	"DEC/AVS2"
	.zero	11
	.word	1280
	.word	8
	.string	"DEC/VP9"
	.zero	12
	.word	1280
	.word	10
	.string	"VE/Top1 Level"
	.zero	6
	.word	3840
	.type	mVeRegisterGroupMap2, @object
	.size	mVeRegisterGroupMap2, 644
mVeRegisterGroupMap2:
	.word	0
	.string	"VE/Top Level"
	.zero	7
	.word	2048
	.word	1
	.string	"DEC/Mpeg 1/2/4"
	.zero	5
	.word	256
	.word	2
	.string	"DEC/H264"
	.zero	11
	.word	512
	.word	3
	.string	"DEC/VC-1"
	.zero	11
	.word	768
	.word	4
	.string	"DEC/RV"
	.zero	13
	.word	1024
	.word	5
	.string	"DEC/H265"
	.zero	11
	.word	1280
	.word	19
	.string	"DEC/VCU"
	.zero	12
	.word	1536
	.word	6
	.string	"DEC/JPEG"
	.zero	11
	.word	3584
	.word	7
	.string	"DEC/AVS"
	.zero	12
	.word	512
	.word	8
	.string	"DEC/VP9"
	.zero	12
	.word	1280
	.word	9
	.string	"DEC/AVS2"
	.zero	11
	.word	1280
	.word	10
	.string	"VE/Top1 Level"
	.zero	6
	.word	3840
	.word	11
	.string	"ENC/VCU"
	.zero	12
	.word	2304
	.word	12
	.string	"ENC/ENCPP"
	.zero	10
	.word	2560
	.word	13
	.string	"ENC/JPEG"
	.zero	11
	.word	2816
	.word	14
	.string	"ENC/JPEG"
	.zero	11
	.word	2816
	.word	15
	.string	"ENC/JPEG"
	.zero	11
	.word	2816
	.word	17
	.string	"ENC/H264_EXT"
	.zero	7
	.word	3072
	.word	16
	.string	"ENC/H265_EXT"
	.zero	7
	.word	3072
	.word	18
	.string	"VE/Top Level bak"
	.zero	3
	.word	3328
	.word	23
	.string	"ENC/H264_EXT"
	.zero	7
	.word	3840
	.word	22
	.string	"ENC/H265_EXT"
	.zero	7
	.word	3840
	.word	24
	.string	"ENC/ISPBE"
	.zero	10
	.word	4096
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 18
__FUNCTION__.22:
	.string	"VeGetGroupRegAddr"
	.zero	2
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 27
__FUNCTION__.21:
	.string	"getGroupRegAddr_fromVirBuf"
	.zero	1
	.type	__FUNCTION__.27, @object
	.size	__FUNCTION__.27, 14
__FUNCTION__.27:
	.string	"enableDecoder"
	.zero	2
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 14
__FUNCTION__.20:
	.string	"VeSetDramType"
	.zero	2
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 13
__FUNCTION__.19:
	.string	"VeSetDdrMode"
	.zero	3
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 13
__FUNCTION__.11:
	.string	"VeFlushCache"
	.zero	3
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 14
__FUNCTION__.10:
	.string	"VeSetProcInfo"
	.zero	2
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 18
__FUNCTION__.2:
	.string	"VeGetVcuDebugInfo"
	.zero	2
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 22
__FUNCTION__.0:
	.string	"VeWaitInterruptVcu_V2"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 18
__FUNCTION__.3:
	.string	"VeGetLbcParameter"
	.zero	2
	.type	__FUNCTION__.29, @object
	.size	__FUNCTION__.29, 14
__FUNCTION__.29:
	.string	"enableVcuFunc"
	.zero	2
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 13
__FUNCTION__.1:
	.string	"VeSetMode_V2"
	.zero	3
	.type	gEncppDefVal, @object
	.size	gEncppDefVal, 256
gEncppDefVal:
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	32
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	4
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	67044351
	.word	33951761
	.word	8388676
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	512
	.word	0
	.word	0
	.word	0
	.type	gEncoder0DefVal, @object
	.size	gEncoder0DefVal, 256
gEncoder0DefVal:
	.word	0
	.word	0
	.word	30
	.word	0
	.word	64
	.word	0
	.word	0
	.word	512
	.word	0
	.word	0
	.word	0
	.word	0
	.word	201917955
	.word	403968527
	.word	909125150
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	1346912828
	.word	0
	.word	0
	.word	0
	.word	-1
	.word	0
	.word	-65536
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.type	gEncoder1DefVal, @object
	.size	gEncoder1DefVal, 256
gEncoder1DefVal:
	.word	7680
	.word	1052688
	.word	1052688
	.word	0
	.word	16909060
	.word	84281096
	.word	134678021
	.word	67305985
	.word	13056
	.word	16912
	.word	264208
	.word	1052688
	.word	1052688
	.word	2105376
	.word	50529027
	.word	2097184
	.word	0
	.word	0
	.word	269492256
	.word	42076832
	.word	1755
	.word	133152
	.word	0
	.word	68165896
	.word	0
	.word	0
	.word	0
	.word	0
	.word	4161
	.word	0
	.word	0
	.word	0
	.word	0
	.word	268566560
	.word	0
	.word	0
	.word	0
	.word	268566560
	.word	0
	.word	0
	.word	0
	.word	268566560
	.word	0
	.word	0
	.word	0
	.word	268566560
	.word	0
	.word	0
	.word	0
	.word	268566560
	.word	0
	.word	0
	.word	0
	.word	268566560
	.word	0
	.word	0
	.word	0
	.word	1108361744
	.word	143132808
	.word	1052688
	.word	1052688
	.word	1052688
	.word	0
	.word	0
	.type	gEncoder2DefVal, @object
	.size	gEncoder2DefVal, 256
gEncoder2DefVal:
	.word	0
	.word	0
	.word	268566560
	.word	0
	.word	2850816
	.word	119308368
	.word	538543773
	.word	336529925
	.word	605753865
	.word	807671820
	.word	2105376
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	2162688
	.word	1445380
	.word	0
	.word	4604700
	.word	1251401984
	.word	336530182
	.word	84148994
	.word	16781328
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	256
	.word	16794096
	.word	16793616
	.word	807671820
	.word	826361437
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.word	0
	.type	__FUNCTION__.25, @object
	.size	__FUNCTION__.25, 13
__FUNCTION__.25:
	.string	"VeForceReset"
	.zero	3
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 15
__FUNCTION__.9:
	.string	"VeStopProcInfo"
	.zero	1
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 16
__FUNCTION__.7:
	.string	"procInfoAddData"
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 16
__FUNCTION__.5:
	.string	"VeProcInfoReset"
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 17
__FUNCTION__.8:
	.string	"VeProcInfoUpdate"
	.zero	3
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 20
__FUNCTION__.6:
	.string	"procInfoAddHeadInfo"
	.type	__FUNCTION__.40, @object
	.size	__FUNCTION__.40, 16
__FUNCTION__.40:
	.string	"lockJpegDecoder"
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 11
__FUNCTION__.18:
	.string	"VeSetSpeed"
	.zero	1
	.type	__FUNCTION__.38, @object
	.size	__FUNCTION__.38, 10
__FUNCTION__.38:
	.string	"VeRelease"
	.zero	2
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 17
__FUNCTION__.4:
	.string	"VeUpdateCaseLoad"
	.zero	3
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 11
__FUNCTION__.17:
	.string	"VeGetSpeed"
	.zero	1
	.type	__FUNCTION__.47, @object
	.size	__FUNCTION__.47, 13
__FUNCTION__.47:
	.string	"VeInitialize"
	.zero	3
	.type	__FUNCTION__.46, @object
	.size	__FUNCTION__.46, 20
__FUNCTION__.46:
	.string	"checkFeatureSupport"
	.type	__FUNCTION__.44, @object
	.size	__FUNCTION__.44, 11
__FUNCTION__.44:
	.string	"getSocInfo"
	.zero	1
	.type	__FUNCTION__.43, @object
	.size	__FUNCTION__.43, 12
__FUNCTION__.43:
	.string	"initVELocks"
	.type	__FUNCTION__.42, @object
	.size	__FUNCTION__.42, 19
__FUNCTION__.42:
	.string	"setDefaultIcVeFreq"
	.zero	1
	.type	__FUNCTION__.41, @object
	.size	__FUNCTION__.41, 27
__FUNCTION__.41:
	.string	"ve_mjpeg_change_clk_parent"
	.zero	1
	.type	__FUNCTION__.39, @object
	.size	__FUNCTION__.39, 20
__FUNCTION__.39:
	.string	"ve_check_clk_parent"
	.type	__FUNCTION__.33, @object
	.size	__FUNCTION__.33, 14
__FUNCTION__.33:
	.string	"veInquireIdle"
	.zero	2
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 24
__FUNCTION__.24:
	.string	"waitInterruptJpegDecode"
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 21
__FUNCTION__.23:
	.string	"waitInterruptDecoder"
	.zero	3
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 11
__FUNCTION__.14:
	.string	"VeEnableVe"
	.zero	1
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 12
__FUNCTION__.13:
	.string	"VeDisableVe"
	.type	__FUNCTION__.36, @object
	.size	__FUNCTION__.36, 13
__FUNCTION__.36:
	.string	"resetEncoder"
	.section	.sbss,"aw",@nobits
	.align	2
	.type	nThreadChannelIdCnt, @object
	.size	nThreadChannelIdCnt, 4
nThreadChannelIdCnt:
	.zero	4
	.section	.sdata,"aw"
	.align	2
	.type	vcu_wait_time_s, @object
	.size	vcu_wait_time_s, 4
vcu_wait_time_s:
	.word	1
	.section	.srodata,"a"
	.align	2
	.type	__FUNCTION__.37, @object
	.size	__FUNCTION__.37, 8
__FUNCTION__.37:
	.string	"VeReset"
	.globl	__divdi3
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
