	.option nopic
	.text
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.string	"cdc"
	.align	2
.LC1:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC2:
	.string	"lbcmode:%u"
	.align	2
.LC3:
	.string	"\n"
	.align	2
.LC4:
	.string	"cal 0x90 0x%x 0x94 0x%x"
	.text
	.align	1
	.globl	VeFastGetLbcParameter
	.type	VeFastGetLbcParameter, @function
VeFastGetLbcParameter:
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
	lw	a6,0(s7)
	lw	a0, 736(tp)
	sw	a0, -52(s0)
	li	a0, 0
	li	a0,2
	mv	s1,a1
	mv	s4,a2
	mv	s5,a3
	mv	s3,a4
	mv	s2,a5
	bleu	a6,a0,.L10
.L2:
	bne	s1,zero,.L11
.L4:
	lw	a4, -52(s0)
	lw	a5, 736(tp)
	xor	a5, a4, a5
	li	a4, 0
	bne	a5,zero,.L12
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
.L11:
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
	bleu	a4,a5,.L13
	lw	s6,144(sp)
	j	.L4
.L12:
	sw	s6,144(sp)
	call	__stack_chk_fail
.L10:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,60
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	mv	a1,s1
	lla	a0,.LC2
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	j	.L2
.L13:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,84
	lla	a3,.LANCHOR0
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lw	a2,0(s2)
	lw	a1,0(s3)
	lla	a0,.LC4
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	s6,144(sp)
	j	.L4
	.size	VeFastGetLbcParameter, .-VeFastGetLbcParameter
	.section	.rodata.str1.4
	.align	2
.LC5:
	.string	"%s: %s <%s:%u>: \033[40;31mMALLOC for vecontext failed\033[0m\n"
	.align	2
.LC6:
	.string	"/dev/rt-media"
	.align	2
.LC7:
	.string	"%s: %s <%s:%u>: open %s fd = %d\n"
	.text
	.align	1
	.globl	VeFastInitialize
	.type	VeFastInitialize, @function
VeFastInitialize:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a0,kmalloc_caches+12
	li	a1,4096
	addi	a1,a1,-576
	li	a2,4
	call	kmalloc_trace
	mv	s1,a0
	beq	a0,zero,.L20
	lla	a0,.LC6
	call	veaw_open
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	a0,0(s1)
	li	a5,4
	bleu	a4,a5,.L21
.L14:
	lw	ra,12(sp)
	lw	s0,8(sp)
	mv	a0,s1
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L20:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L14
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,96
	lla	a3,.LANCHOR0+24
	lla	a2,.LC0
	lla	a0,.LC5
	call	_printk
	j	.L14
.L21:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,16(a5)
	mv	a6,a0
	lla	a5,.LC6
	li	a4,106
	lla	a3,.LANCHOR0+24
	lla	a2,.LC0
	lla	a0,.LC7
	call	_printk
	j	.L14
	.size	VeFastInitialize, .-VeFastInitialize
	.align	1
	.globl	VeFastRelease
	.type	VeFastRelease, @function
VeFastRelease:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	lw	a0,0(a0)
	call	veaw_close
	li	a5,-1
	sw	a5,0(s1)
	beq	s1,zero,.L22
	mv	a0,s1
	call	kfree
.L22:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFastRelease, .-VeFastRelease
	.section	.rodata.str1.4
	.align	2
.LC8:
	.string	"not implement"
	.text
	.align	1
	.globl	VeFastLock
	.type	VeFastLock, @function
VeFastLock:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L34
	li	a0,0
	ret
.L34:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,169
	lla	a3,.LANCHOR0+44
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VeFastLock, .-VeFastLock
	.align	1
	.globl	VeFastUnLock
	.type	VeFastUnLock, @function
VeFastUnLock:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L41
	li	a0,0
	ret
.L41:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,175
	lla	a3,.LANCHOR0+56
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VeFastUnLock, .-VeFastUnLock
	.align	1
	.globl	VeFastReset
	.type	VeFastReset, @function
VeFastReset:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L48
	ret
.L48:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,181
	lla	a3,.LANCHOR0+72
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFastReset, .-VeFastReset
	.align	1
	.globl	VeFastForceReset
	.type	VeFastForceReset, @function
VeFastForceReset:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L55
	li	a0,0
	ret
.L55:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,187
	lla	a3,.LANCHOR0+84
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VeFastForceReset, .-VeFastForceReset
	.align	1
	.globl	VeFastWaitInterrupt
	.type	VeFastWaitInterrupt, @function
VeFastWaitInterrupt:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L62
	li	a0,1
	ret
.L62:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,193
	lla	a3,.LANCHOR0+104
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,1
	addi	sp,sp,16
	jr	ra
	.size	VeFastWaitInterrupt, .-VeFastWaitInterrupt
	.align	1
	.globl	VeFastGetChipId
	.type	VeFastGetChipId, @function
VeFastGetChipId:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L69
	li	a0,1
	ret
.L69:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,199
	lla	a3,.LANCHOR0+124
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,1
	addi	sp,sp,16
	jr	ra
	.size	VeFastGetChipId, .-VeFastGetChipId
	.section	.rodata.str1.4
	.align	2
.LC9:
	.string	"forced return 0x1001000021410 for v861"
	.text
	.align	1
	.globl	VeFastGetIcVeVersion
	.type	VeFastGetIcVeVersion, @function
VeFastGetIcVeVersion:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L76
	lla	a5,.LC10
	lw	a0,0(a5)
	lw	a1,4(a5)
	ret
.L76:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,205
	lla	a3,.LANCHOR0+140
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC9
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	lla	a5,.LC10
	lw	a0,0(a5)
	lw	a1,4(a5)
	addi	sp,sp,16
	jr	ra
	.size	VeFastGetIcVeVersion, .-VeFastGetIcVeVersion
	.align	1
	.globl	VeFastGetGroupRegAddr
	.type	VeFastGetGroupRegAddr, @function
VeFastGetGroupRegAddr:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L83
	li	a0,0
	ret
.L83:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,211
	lla	a3,.LANCHOR0+164
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VeFastGetGroupRegAddr, .-VeFastGetGroupRegAddr
	.align	1
	.globl	VeFastGetDramType
	.type	VeFastGetDramType, @function
VeFastGetDramType:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L90
	li	a0,-1
	ret
.L90:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,217
	lla	a3,.LANCHOR0+188
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastGetDramType, .-VeFastGetDramType
	.align	1
	.globl	VeFastGetPhyOffset
	.type	VeFastGetPhyOffset, @function
VeFastGetPhyOffset:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L97
	li	a0,0
	ret
.L97:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,223
	lla	a3,.LANCHOR0+208
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VeFastGetPhyOffset, .-VeFastGetPhyOffset
	.align	1
	.globl	VeFastSetDramType
	.type	VeFastSetDramType, @function
VeFastSetDramType:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L104
	ret
.L104:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,229
	lla	a3,.LANCHOR0+228
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFastSetDramType, .-VeFastSetDramType
	.align	1
	.globl	VeFastSetDdrMode
	.type	VeFastSetDdrMode, @function
VeFastSetDdrMode:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L111
	ret
.L111:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,235
	lla	a3,.LANCHOR0+248
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFastSetDdrMode, .-VeFastSetDdrMode
	.align	1
	.globl	VeFastSetSpeed
	.type	VeFastSetSpeed, @function
VeFastSetSpeed:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L118
	li	a0,-1
	ret
.L118:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,241
	lla	a3,.LANCHOR0+268
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastSetSpeed, .-VeFastSetSpeed
	.align	1
	.globl	VeFastGetSpeed
	.type	VeFastGetSpeed, @function
VeFastGetSpeed:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L125
	li	a0,-1
	ret
.L125:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,247
	lla	a3,.LANCHOR0+284
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastGetSpeed, .-VeFastGetSpeed
	.align	1
	.globl	VeFastSetEnableAfbcFlag
	.type	VeFastSetEnableAfbcFlag, @function
VeFastSetEnableAfbcFlag:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L132
	ret
.L132:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,253
	lla	a3,.LANCHOR0+300
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFastSetEnableAfbcFlag, .-VeFastSetEnableAfbcFlag
	.align	1
	.globl	VeFastSetAdjustDramSpeedFlag
	.type	VeFastSetAdjustDramSpeedFlag, @function
VeFastSetAdjustDramSpeedFlag:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L139
	ret
.L139:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,259
	lla	a3,.LANCHOR0+324
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFastSetAdjustDramSpeedFlag, .-VeFastSetAdjustDramSpeedFlag
	.align	1
	.globl	VeFastEnableVe
	.type	VeFastEnableVe, @function
VeFastEnableVe:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L146
	ret
.L146:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,265
	lla	a3,.LANCHOR0+356
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFastEnableVe, .-VeFastEnableVe
	.align	1
	.globl	VeFastDisableVe
	.type	VeFastDisableVe, @function
VeFastDisableVe:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L153
	ret
.L153:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,271
	lla	a3,.LANCHOR0+372
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFastDisableVe, .-VeFastDisableVe
	.align	1
	.globl	VeFastInitEncoderPerformance
	.type	VeFastInitEncoderPerformance, @function
VeFastInitEncoderPerformance:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L160
	ret
.L160:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,277
	lla	a3,.LANCHOR0+388
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFastInitEncoderPerformance, .-VeFastInitEncoderPerformance
	.align	1
	.globl	VeFastUninitEncoderPerformance
	.type	VeFastUninitEncoderPerformance, @function
VeFastUninitEncoderPerformance:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L167
	ret
.L167:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,283
	lla	a3,.LANCHOR0+420
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFastUninitEncoderPerformance, .-VeFastUninitEncoderPerformance
	.align	1
	.globl	VeFastGetIommuAddr
	.type	VeFastGetIommuAddr, @function
VeFastGetIommuAddr:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L174
	li	a0,-1
	ret
.L174:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,289
	lla	a3,.LANCHOR0+452
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastGetIommuAddr, .-VeFastGetIommuAddr
	.align	1
	.globl	VeFastFreeIommuAddr
	.type	VeFastFreeIommuAddr, @function
VeFastFreeIommuAddr:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L181
	li	a0,-1
	ret
.L181:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,295
	lla	a3,.LANCHOR0+472
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastFreeIommuAddr, .-VeFastFreeIommuAddr
	.align	1
	.globl	VeFastFlushCache
	.type	VeFastFlushCache, @function
VeFastFlushCache:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L188
	ret
.L188:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,301
	lla	a3,.LANCHOR0+492
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFastFlushCache, .-VeFastFlushCache
	.align	1
	.globl	VeFastSetProcInfo
	.type	VeFastSetProcInfo, @function
VeFastSetProcInfo:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L195
	li	a0,-1
	ret
.L195:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,307
	lla	a3,.LANCHOR0+512
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastSetProcInfo, .-VeFastSetProcInfo
	.align	1
	.globl	VeFastStopProcInfo
	.type	VeFastStopProcInfo, @function
VeFastStopProcInfo:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L202
	li	a0,-1
	ret
.L202:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,313
	lla	a3,.LANCHOR0+532
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastStopProcInfo, .-VeFastStopProcInfo
	.align	1
	.globl	VeFastProcInfoUpdate
	.type	VeFastProcInfoUpdate, @function
VeFastProcInfoUpdate:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L209
	li	a0,-1
	ret
.L209:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,319
	lla	a3,.LANCHOR0+552
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastProcInfoUpdate, .-VeFastProcInfoUpdate
	.align	1
	.globl	VeFastProcInfoReset
	.type	VeFastProcInfoReset, @function
VeFastProcInfoReset:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L216
	li	a0,-1
	ret
.L216:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,325
	lla	a3,.LANCHOR0+576
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastProcInfoReset, .-VeFastProcInfoReset
	.align	1
	.globl	VeFastUpdateCaseLoad
	.type	VeFastUpdateCaseLoad, @function
VeFastUpdateCaseLoad:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L223
	li	a0,-1
	ret
.L223:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,331
	lla	a3,.LANCHOR0+596
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastUpdateCaseLoad, .-VeFastUpdateCaseLoad
	.align	1
	.globl	VeFastGetViDropFrame
	.type	VeFastGetViDropFrame, @function
VeFastGetViDropFrame:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L230
	li	a0,-1
	ret
.L230:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,367
	lla	a3,.LANCHOR0+620
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastGetViDropFrame, .-VeFastGetViDropFrame
	.align	1
	.type	VeFast_ve_get_int_sta, @function
VeFast_ve_get_int_sta:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L237
	li	a0,0
	ret
.L237:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,355
	lla	a3,.LANCHOR0+644
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VeFast_ve_get_int_sta, .-VeFast_ve_get_int_sta
	.align	1
	.type	VeFast_user_enc_stop, @function
VeFast_user_enc_stop:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L244
	ret
.L244:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,361
	lla	a3,.LANCHOR0+668
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	VeFast_user_enc_stop, .-VeFast_user_enc_stop
	.align	1
	.type	VeFastSetMode_V2, @function
VeFastSetMode_V2:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L251
	li	a0,-1
	ret
.L251:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,349
	lla	a3,.LANCHOR0+692
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastSetMode_V2, .-VeFastSetMode_V2
	.align	1
	.type	VeFastWaitInterruptVcu_V2, @function
VeFastWaitInterruptVcu_V2:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L258
	li	a0,0
	ret
.L258:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,343
	lla	a3,.LANCHOR0+712
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,0
	addi	sp,sp,16
	jr	ra
	.size	VeFastWaitInterruptVcu_V2, .-VeFastWaitInterruptVcu_V2
	.align	1
	.type	VeFastGetEncoderVersion, @function
VeFastGetEncoderVersion:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,2
	bleu	a4,a5,.L265
	li	a0,-1
	ret
.L265:
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	lla	a5,CDC_LOG_LEVEL_NAME
	addi	s0,sp,16
	lw	a1,8(a5)
	li	a4,337
	lla	a3,.LANCHOR0+740
	lla	a2,.LC0
	lla	a0,.LC1
	call	_printk
	lla	a0,.LC8
	call	PRINTK_FLOAT
	lla	a0,.LC3
	call	_printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	li	a0,-1
	addi	sp,sp,16
	jr	ra
	.size	VeFastGetEncoderVersion, .-VeFastGetEncoderVersion
	.section	.rodata.str1.4
	.align	2
.LC11:
	.string	"%s: %s <%s:%u>: \033[40;31merror param: %p, %p\033[0m\n"
	.text
	.align	1
	.globl	VeFastConfigDecoder
	.type	VeFastConfigDecoder, @function
VeFastConfigDecoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a2,a1
	beq	a0,zero,.L267
	beq	a1,zero,.L267
	lw	a0,0(a0)
	li	a1,1074810880
	addi	a1,a1,-568
	call	rt_cedardev_ioctl
	li	a0,0
.L266:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L267:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L275
	li	a0,-1
	j	.L266
.L275:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	mv	a6,a2
	mv	a5,a0
	li	a4,130
	lla	a3,.LANCHOR0+764
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	li	a0,-1
	j	.L266
	.size	VeFastConfigDecoder, .-VeFastConfigDecoder
	.align	1
	.globl	VeFastDoDecoder
	.type	VeFastDoDecoder, @function
VeFastDoDecoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	a2,a1
	beq	a0,zero,.L277
	beq	a1,zero,.L277
	lw	a0,0(a0)
	li	a1,1074286592
	addi	a1,a1,-567
	call	rt_cedardev_ioctl
	li	a0,0
.L276:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L277:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L285
	li	a0,-1
	j	.L276
.L285:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	mv	a6,a2
	mv	a5,a0
	li	a4,144
	lla	a3,.LANCHOR0+784
	lla	a2,.LC0
	lla	a0,.LC11
	call	_printk
	li	a0,-1
	j	.L276
	.size	VeFastDoDecoder, .-VeFastDoDecoder
	.section	.rodata.str1.4
	.align	2
.LC12:
	.string	"%s: %s <%s:%u>: \033[40;31merror param: %p\033[0m\n"
	.text
	.align	1
	.globl	VeFastDestroyDecoder
	.type	VeFastDestroyDecoder, @function
VeFastDestroyDecoder:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	beq	a0,zero,.L291
	lw	a0,0(a0)
	li	a1,20480
	addi	a1,a1,-566
	li	a2,0
	call	rt_cedardev_ioctl
	li	a0,0
.L286:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L291:
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	li	a5,6
	bleu	a4,a5,.L292
	li	a0,-1
	j	.L286
.L292:
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,24(a5)
	li	a4,158
	li	a5,0
	lla	a3,.LANCHOR0+800
	lla	a2,.LC0
	lla	a0,.LC12
	call	_printk
	li	a0,-1
	j	.L286
	.size	VeFastDestroyDecoder, .-VeFastDestroyDecoder
	.align	1
	.globl	getVeAwFastOpsS
	.type	getVeAwFastOpsS, @function
getVeAwFastOpsS:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	lla	a0,.LANCHOR1
	addi	sp,sp,16
	jr	ra
	.size	getVeAwFastOpsS, .-getVeAwFastOpsS
	.globl	_veAwFastOpsS
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC10:
	.word	136208
	.word	65552
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.38, @object
	.size	__FUNCTION__.38, 22
__FUNCTION__.38:
	.string	"VeFastGetLbcParameter"
	.zero	2
	.type	__FUNCTION__.37, @object
	.size	__FUNCTION__.37, 17
__FUNCTION__.37:
	.string	"VeFastInitialize"
	.zero	3
	.type	__FUNCTION__.33, @object
	.size	__FUNCTION__.33, 11
__FUNCTION__.33:
	.string	"VeFastLock"
	.zero	1
	.type	__FUNCTION__.32, @object
	.size	__FUNCTION__.32, 13
__FUNCTION__.32:
	.string	"VeFastUnLock"
	.zero	3
	.type	__FUNCTION__.31, @object
	.size	__FUNCTION__.31, 12
__FUNCTION__.31:
	.string	"VeFastReset"
	.type	__FUNCTION__.30, @object
	.size	__FUNCTION__.30, 17
__FUNCTION__.30:
	.string	"VeFastForceReset"
	.zero	3
	.type	__FUNCTION__.29, @object
	.size	__FUNCTION__.29, 20
__FUNCTION__.29:
	.string	"VeFastWaitInterrupt"
	.type	__FUNCTION__.28, @object
	.size	__FUNCTION__.28, 16
__FUNCTION__.28:
	.string	"VeFastGetChipId"
	.type	__FUNCTION__.27, @object
	.size	__FUNCTION__.27, 21
__FUNCTION__.27:
	.string	"VeFastGetIcVeVersion"
	.zero	3
	.type	__FUNCTION__.26, @object
	.size	__FUNCTION__.26, 22
__FUNCTION__.26:
	.string	"VeFastGetGroupRegAddr"
	.zero	2
	.type	__FUNCTION__.25, @object
	.size	__FUNCTION__.25, 18
__FUNCTION__.25:
	.string	"VeFastGetDramType"
	.zero	2
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 19
__FUNCTION__.24:
	.string	"VeFastGetPhyOffset"
	.zero	1
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 18
__FUNCTION__.23:
	.string	"VeFastSetDramType"
	.zero	2
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 17
__FUNCTION__.22:
	.string	"VeFastSetDdrMode"
	.zero	3
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 15
__FUNCTION__.21:
	.string	"VeFastSetSpeed"
	.zero	1
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 15
__FUNCTION__.20:
	.string	"VeFastGetSpeed"
	.zero	1
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 24
__FUNCTION__.19:
	.string	"VeFastSetEnableAfbcFlag"
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 29
__FUNCTION__.18:
	.string	"VeFastSetAdjustDramSpeedFlag"
	.zero	3
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 15
__FUNCTION__.17:
	.string	"VeFastEnableVe"
	.zero	1
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 16
__FUNCTION__.16:
	.string	"VeFastDisableVe"
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 29
__FUNCTION__.15:
	.string	"VeFastInitEncoderPerformance"
	.zero	3
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 31
__FUNCTION__.14:
	.string	"VeFastUninitEncoderPerformance"
	.zero	1
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 19
__FUNCTION__.13:
	.string	"VeFastGetIommuAddr"
	.zero	1
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 20
__FUNCTION__.12:
	.string	"VeFastFreeIommuAddr"
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 17
__FUNCTION__.11:
	.string	"VeFastFlushCache"
	.zero	3
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 18
__FUNCTION__.10:
	.string	"VeFastSetProcInfo"
	.zero	2
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 19
__FUNCTION__.9:
	.string	"VeFastStopProcInfo"
	.zero	1
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 21
__FUNCTION__.8:
	.string	"VeFastProcInfoUpdate"
	.zero	3
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 20
__FUNCTION__.7:
	.string	"VeFastProcInfoReset"
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 21
__FUNCTION__.6:
	.string	"VeFastUpdateCaseLoad"
	.zero	3
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 21
__FUNCTION__.5:
	.string	"VeFastGetViDropFrame"
	.zero	3
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 22
__FUNCTION__.4:
	.string	"VeFast_ve_get_int_sta"
	.zero	2
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 21
__FUNCTION__.3:
	.string	"VeFast_user_enc_stop"
	.zero	3
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 17
__FUNCTION__.2:
	.string	"VeFastSetMode_V2"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 26
__FUNCTION__.1:
	.string	"VeFastWaitInterruptVcu_V2"
	.zero	2
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 24
__FUNCTION__.0:
	.string	"VeFastGetEncoderVersion"
	.type	__FUNCTION__.36, @object
	.size	__FUNCTION__.36, 20
__FUNCTION__.36:
	.string	"VeFastConfigDecoder"
	.type	__FUNCTION__.35, @object
	.size	__FUNCTION__.35, 16
__FUNCTION__.35:
	.string	"VeFastDoDecoder"
	.type	__FUNCTION__.34, @object
	.size	__FUNCTION__.34, 21
__FUNCTION__.34:
	.string	"VeFastDestroyDecoder"
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	_veAwFastOpsS, @object
	.size	_veAwFastOpsS, 172
_veAwFastOpsS:
	.word	VeFastInitialize
	.word	VeFastRelease
	.word	VeFastLock
	.word	VeFastUnLock
	.word	VeFastReset
	.word	VeFastForceReset
	.word	VeFastWaitInterrupt
	.word	VeFastGetChipId
	.word	VeFastGetIcVeVersion
	.word	VeFastGetGroupRegAddr
	.word	VeFastGetDramType
	.word	VeFastGetPhyOffset
	.word	VeFastSetDramType
	.word	VeFastSetDdrMode
	.word	VeFastSetSpeed
	.word	VeFastGetSpeed
	.word	VeFastSetEnableAfbcFlag
	.word	VeFastSetAdjustDramSpeedFlag
	.word	VeFastEnableVe
	.word	VeFastDisableVe
	.word	VeFastInitEncoderPerformance
	.word	VeFastUninitEncoderPerformance
	.word	VeFastGetIommuAddr
	.word	VeFastFreeIommuAddr
	.word	VeFastFlushCache
	.word	VeFastSetProcInfo
	.word	VeFastStopProcInfo
	.word	VeFastProcInfoUpdate
	.word	VeFastProcInfoReset
	.word	VeFastUpdateCaseLoad
	.word	VeFastGetEncoderVersion
	.word	VeFastWaitInterruptVcu_V2
	.word	VeFastSetMode_V2
	.word	VeFastGetLbcParameter
	.word	VeFast_user_enc_stop
	.word	VeFastGetViDropFrame
	.zero	8
	.word	VeFastConfigDecoder
	.word	VeFastDoDecoder
	.word	VeFastDestroyDecoder
	.word	VeFast_ve_get_int_sta
	.zero	4
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
