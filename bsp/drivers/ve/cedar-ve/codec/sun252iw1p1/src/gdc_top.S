	.option nopic
	.text
	.align	1
	.type	InitImageHeader.constprop.0, @function
InitImageHeader.constprop.0:
	slli	a6,a3,16
	srli	a6,a6,16
	slli	a1,a1,16
	slli	a2,a2,16
	srli	a2,a2,16
	srli	a1,a1,16
	addi	a3,a6,-1
	add	a3,a2,a3
	addi	a5,a1,15
	neg	a6,a6
	addi	sp,sp,-16
	andi	a5,a5,-16
	and	a3,a3,a6
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	slli	a5,a5,16
	slli	a3,a3,16
	srli	a5,a5,16
	srli	a3,a3,16
	sh	a2,2(a0)
	sh	a1,0(a0)
	sh	a5,4(a0)
	sw	a4,36(a0)
	sh	a3,6(a0)
	li	a2,1
	bleu	a4,a2,.L7
	addi	a1,a4,-2
	bleu	a1,a2,.L8
	li	a2,4
	bne	a4,a2,.L1
	mul	a5,a5,a3
	lw	ra,12(sp)
	lw	s0,8(sp)
	slli	a4,a5,1
	add	a5,a4,a5
	sw	a5,32(a0)
	addi	sp,sp,16
	jr	ra
.L8:
	mul	a5,a5,a3
	slli	a5,a5,1
	sw	a5,32(a0)
.L1:
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L7:
	mul	a5,a5,a3
	lw	ra,12(sp)
	lw	s0,8(sp)
	slli	a4,a5,1
	add	a5,a4,a5
	srli	a5,a5,1
	sw	a5,32(a0)
	addi	sp,sp,16
	jr	ra
	.size	InitImageHeader.constprop.0, .-InitImageHeader.constprop.0
	.align	1
	.globl	ParaCheck
	.type	ParaCheck, @function
ParaCheck:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a5,1520(a0)
	bne	a5,zero,.L10
	lw	a4,1488(a0)
	lw	a5,1492(a0)
	sw	zero,1524(a0)
	sw	zero,1528(a0)
	sw	a4,1532(a0)
	sw	a5,1536(a0)
.L11:
	li	a4,4096
	add	a4,a0,a4
	lw	a5,-1788(a4)
	ble	a5,zero,.L12
	li	a5,1
	li	a3,4096
	sw	a5,-1788(a4)
	add	a0,a0,a3
	lw	a5,-1776(a0)
	ble	a5,zero,.L14
.L20:
	li	a5,1
	sw	a5,-1776(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L12:
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	li	a3,4096
	sw	a5,-1788(a4)
	add	a0,a0,a3
	lw	a5,-1776(a0)
	bgt	a5,zero,.L20
.L14:
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	sw	a5,-1776(a0)
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
.L10:
	lw	a5,1540(a0)
	beq	a5,zero,.L11
	sw	zero,1524(a0)
	sw	zero,1528(a0)
	j	.L11
	.size	ParaCheck, .-ParaCheck
	.align	1
	.globl	GDC_Config
	.type	GDC_Config, @function
GDC_Config:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	addi	s0,sp,32
	mv	s1,a0
	bne	a1,zero,.L58
.L22:
	lw	a5,1520(s1)
	bne	a5,zero,.L23
	lw	a4,1488(s1)
	lw	a5,1492(s1)
	sw	zero,1524(s1)
	sw	zero,1528(s1)
	sw	a4,1532(s1)
	sw	a5,1536(s1)
.L24:
	li	a3,4096
	add	a3,s1,a3
	lw	a5,-1788(a3)
	ble	a5,zero,.L25
	li	a5,1
.L26:
	li	a4,4096
	sw	a5,-1788(a3)
	add	a4,s1,a4
	lw	a5,-1776(a4)
	ble	a5,zero,.L27
	li	a5,1
.L28:
	sw	a5,-1776(a4)
	lw	a3,1548(s1)
	lw	a5,1472(s1)
	lw	a4,1468(s1)
	sw	a3,432(s1)
	beq	a5,zero,.L29
	addi	s3,a4,-2
	andi	s3,s3,-3
	beq	s3,zero,.L30
.L29:
	sw	zero,1472(s1)
	mv	s3,a4
.L30:
	lw	a2,1484(s1)
	lw	a1,1480(s1)
	li	a3,8
	mv	a0,s1
	call	InitImageHeader.constprop.0
	lw	a2,1536(s1)
	lw	a1,1532(s1)
	addi	s2,s1,40
	mv	a4,s3
	mv	a0,s2
	li	a3,16
	call	InitImageHeader.constprop.0
	mv	a2,s2
	addi	a3,s1,956
	mv	a1,s1
	addi	a0,s1,120
	call	GDC_InitLutHeader
	lw	a5,432(s1)
	beq	a5,zero,.L31
	lw	a3,1508(s1)
	li	a4,1
	beq	a3,a4,.L59
.L32:
	li	a4,9
	bgtu	a5,a4,.L33
	lla	a4,.L35
	slli	a5,a5,2
	add	a5,a5,a4
	lw	a5,0(a5)
	add	a5,a5,a4
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L35:
	.word	.L33-.L35
	.word	.L33-.L35
	.word	.L41-.L35
	.word	.L40-.L35
	.word	.L39-.L35
	.word	.L38-.L35
	.word	.L37-.L35
	.word	.L33-.L35
	.word	.L36-.L35
	.word	.L34-.L35
	.text
.L59:
	lw	a4,1544(s1)
	bne	a4,zero,.L32
.L31:
	mv	a0,s1
	call	GDC_SetLDCParams
.L33:
	lw	a0,556(s1)
	call	__floatsisf
	mv	a1,a0
	lw	a0,.LC0
	call	__divsf3
	mv	a5,a0
	lw	a0,560(s1)
	sw	a5,564(s1)
	call	__floatsisf
	mv	a1,a0
	lw	a0,.LC0
	call	__divsf3
	sw	a0,568(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L27:
	not	a3,a5
	srai	a3,a3,31
	and	a5,a5,a3
	j	.L28
.L25:
	not	a4,a5
	srai	a4,a4,31
	and	a5,a5,a4
	j	.L26
.L23:
	lw	a5,1540(s1)
	beq	a5,zero,.L24
	sw	zero,1524(s1)
	sw	zero,1528(s1)
	j	.L24
.L58:
	call	GDC_LDC_K_Adjust
	j	.L22
.L41:
	mv	a0,s1
	call	GDC_SetPano180Params
	j	.L33
.L40:
	mv	a0,s1
	call	GDC_SetPano360Params
	j	.L33
.L39:
	mv	a0,s1
	call	GDC_SetNormalFishEyeParams
	j	.L33
.L38:
	mv	a0,s1
	call	GDC_SetFish2WideParams
	j	.L33
.L37:
	mv	a0,s1
	call	GDC_SetPerspectiveProjParams
	j	.L33
.L36:
	mv	a0,s1
	call	GDC_SetUserParams
	j	.L33
.L34:
	mv	a0,s1
	call	GDC_SetZoomParams
	j	.L33
	.size	GDC_Config, .-GDC_Config
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC1:
	.string	"bsp/drivers/ve/cedar-ve/codecb/libcedarc/include/sc_interface.h"
	.align	2
.LC2:
	.string	"cdc"
	.align	2
.LC3:
	.string	"%s: %s <%s:%u>: \033[40;31mpalloc failed, size = %d\033[0m\n"
	.align	2
.LC4:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC5:
	.string	"lut_undist pdata %p pdata_phy %p size %d"
	.align	2
.LC6:
	.string	"\n"
	.align	2
.LC7:
	.string	"lut_birdsEye pdata %p pdata_phy %p size %d"
	.align	2
.LC8:
	.string	"%s: %s <%s:%u>: \033[40;31mpalloc failed, size_LR_blk_offset = %d\033[0m\n"
	.align	2
.LC9:
	.string	"lut_undist pdata_LR_blk_offset %p pdata_phy %p size_LR_blk_offset %d"
	.text
	.align	1
	.globl	GDC_AllocMemory
	.type	GDC_AllocMemory, @function
GDC_AllocMemory:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	mv	s1,a0
	lw	a0,172(a0)
	beq	a0,zero,.L62
	lw	a5,176(s1)
	beq	a5,zero,.L84
.L62:
	lw	a0,328(s1)
	beq	a0,zero,.L70
	lw	a5,332(s1)
	beq	a5,zero,.L85
.L70:
	lw	a0,184(s1)
	beq	a0,zero,.L82
	lw	a5,188(s1)
	beq	a5,zero,.L86
.L82:
	li	a0,0
	j	.L60
.L84:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1128(a5)
	lw	a1,-1136(a5)
	lw	a2,-1132(a5)
	beq	a4,zero,.L87
.L64:
	lw	a5,16(a4)
	jalr	a5
	sw	a0,176(s1)
	beq	a0,zero,.L88
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1128(a5)
	beq	a5,zero,.L89
.L68:
	lw	a5,40(a5)
	jalr	a5
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	a0,180(s1)
	li	a5,2
	bgtu	a4,a5,.L62
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,330
	lla	a3,.LANCHOR0
	lla	a2,.LC2
	lla	a0,.LC4
	call	_printk
	lw	a3,172(s1)
	lw	a2,180(s1)
	lw	a1,176(s1)
	lla	a0,.LC5
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L62
.L85:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1128(a5)
	lw	a1,-1136(a5)
	lw	a2,-1132(a5)
	beq	a4,zero,.L90
.L72:
	lw	a5,16(a4)
	jalr	a5
	sw	a0,332(s1)
	beq	a0,zero,.L91
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1128(a5)
	beq	a5,zero,.L92
.L75:
	lw	a5,40(a5)
	jalr	a5
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	a0,336(s1)
	li	a5,2
	bgtu	a4,a5,.L70
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,341
	lla	a3,.LANCHOR0
	lla	a2,.LC2
	lla	a0,.LC4
	call	_printk
	lw	a3,328(s1)
	lw	a2,336(s1)
	lw	a1,332(s1)
	lla	a0,.LC7
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	j	.L70
.L86:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1128(a5)
	lw	a1,-1136(a5)
	lw	a2,-1132(a5)
	beq	a4,zero,.L93
.L79:
	lw	a5,16(a4)
	jalr	a5
	sw	a0,188(s1)
	beq	a0,zero,.L94
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1128(a5)
	beq	a5,zero,.L95
.L81:
	lw	a5,40(a5)
	jalr	a5
	lw	a4,CDC_GLOBAL_LOG_LEVEL
	sw	a0,192(s1)
	li	a5,2
	bgtu	a4,a5,.L82
	lla	a5,CDC_LOG_LEVEL_NAME
	lw	a1,8(a5)
	li	a4,352
	lla	a3,.LANCHOR0
	lla	a2,.LC2
	lla	a0,.LC4
	call	_printk
	lw	a3,184(s1)
	lw	a2,180(s1)
	lw	a1,188(s1)
	lla	a0,.LC9
	call	PRINTK_FLOAT
	lla	a0,.LC6
	call	_printk
	li	a0,0
	j	.L60
.L87:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L64
.L93:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L79
.L90:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L72
.L92:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L75
.L89:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L68
.L95:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L81
.L94:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bleu	a4,a5,.L96
.L67:
	li	a0,-1
.L60:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L91:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L67
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,328(s1)
	li	a4,337
	lla	a3,.LANCHOR0
	lla	a2,.LC2
	lla	a0,.LC3
	call	_printk
	j	.L67
.L88:
	lla	a5,CDC_GLOBAL_LOG_LEVEL
	lw	a4,0(a5)
	li	a5,6
	bgtu	a4,a5,.L67
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,172(s1)
	li	a4,326
	lla	a3,.LANCHOR0
	lla	a2,.LC2
	lla	a0,.LC3
	call	_printk
	j	.L67
.L96:
	lla	a4,CDC_LOG_LEVEL_NAME
	lw	a1,24(a4)
	lw	a5,184(s1)
	li	a4,348
	lla	a3,.LANCHOR0
	lla	a2,.LC2
	lla	a0,.LC8
	call	_printk
	j	.L67
	.size	GDC_AllocMemory, .-GDC_AllocMemory
	.align	1
	.globl	GDC_ReleaseMemory
	.type	GDC_ReleaseMemory, @function
GDC_ReleaseMemory:
	addi	sp,sp,-16
	sw	s2,0(sp)
	li	s2,4096
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	s2,a0,s2
	mv	s1,a0
	lw	a0,-1756(s2)
	beq	a0,zero,.L98
	call	kfree
	sw	zero,-1756(s2)
.L98:
	li	s2,4096
	add	s2,s1,s2
	lw	a0,-1768(s2)
	beq	a0,zero,.L99
	li	a1,0
	call	filp_close
	sw	zero,-1768(s2)
.L99:
	li	s2,4096
	add	s2,s1,s2
	lw	a0,-1764(s2)
	beq	a0,zero,.L100
	li	a1,0
	call	filp_close
	sw	zero,-1764(s2)
.L100:
	li	a5,4096
	add	s1,s1,a5
	lw	a0,-1760(s1)
	beq	a0,zero,.L97
	li	a1,0
	call	filp_close
	sw	zero,-1760(s1)
.L97:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	lw	s2,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	GDC_ReleaseMemory, .-GDC_ReleaseMemory
	.align	1
	.globl	GDC_SaveImage
	.type	GDC_SaveImage, @function
GDC_SaveImage:
	addi	sp,sp,-16
	li	a5,4096
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	add	a5,a0,a5
	mv	s1,a0
	lw	a0,-1764(a5)
	beq	a0,zero,.L116
	lw	a2,72(s1)
	lw	a1,48(s1)
	addi	a3,a0,40
	call	kernel_write
.L116:
	li	a5,4096
	add	a5,s1,a5
	lw	a0,-1760(a5)
	beq	a0,zero,.L115
	lw	a4,432(s1)
	li	a5,7
	beq	a4,a5,.L125
.L115:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L125:
	lw	a2,112(s1)
	lw	a1,88(s1)
	addi	a3,a0,40
	call	kernel_write
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.size	GDC_SaveImage, .-GDC_SaveImage
	.align	1
	.globl	GDC_InitLUT
	.type	GDC_InitLUT, @function
GDC_InitLUT:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	s1,4(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	a4,144(a0)
	mv	s1,a0
	bne	a4,zero,.L127
	mv	a5,a1
	lbu	a1,952(a0)
	li	a4,1
	beq	a1,a4,.L141
	lbu	a4,156(a0)
	lw	a1,432(a0)
	beq	a4,zero,.L129
	call	GDC_CalLUT_LBCMode
.L127:
	lw	a0,176(s1)
	beq	a0,zero,.L130
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1128(a5)
	lw	a1,172(s1)
	beq	a5,zero,.L142
.L131:
	lw	a5,36(a5)
	li	a2,4
	jalr	a5
.L130:
	lw	a0,188(s1)
	beq	a0,zero,.L126
	li	a5,4096
	add	a5,s1,a5
	lw	a5,-1128(a5)
	lw	a1,184(s1)
	beq	a5,zero,.L143
.L133:
	lw	a5,36(a5)
	li	a2,4
	jalr	a5
.L126:
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
.L129:
	mv	a3,a2
	mv	a2,a5
	call	GDC_CalLUT
	j	.L127
.L141:
	mv	a1,a3
	call	GDC_CalLUT_EIS
	j	.L127
.L142:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L131
.L143:
	1:
	ebreak
.pushsection __bug_table,"aw"
	2:
	.word 1b
	.half 2305
	.org 2b + 8
	.popsection
	j	.L133
	.size	GDC_InitLUT, .-GDC_InitLUT
	.align	1
	.globl	GDC_RectifyImage
	.type	GDC_RectifyImage, @function
GDC_RectifyImage:
	addi	sp,sp,-16
	sw	s0,8(sp)
	sw	ra,12(sp)
	addi	s0,sp,16
	lw	ra,12(sp)
	lw	s0,8(sp)
	addi	sp,sp,16
	jr	ra
	.size	GDC_RectifyImage, .-GDC_RectifyImage
	.align	1
	.globl	GDC_Params_Random
	.type	GDC_Params_Random, @function
GDC_Params_Random:
	addi	sp,sp,-32
	sw	ra,28(sp)
	sw	s0,24(sp)
	sw	s1,20(sp)
	addi	s0,sp,32
	sw	s2,16(sp)
	sw	s3,12(sp)
	li	s2,1431654400
	mv	s1,a0
	addi	s2,s2,1366
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	sw	zero,1472(s1)
	sub	a5,a5,a4
	slli	a4,a5,1
	add	a5,a4,a5
	sub	a0,a0,a5
	addi	a0,a0,-2
	seqz	a0,a0
	sw	a0,1540(s1)
	call	get_random_number
	mulh	s2,a0,s2
	srai	a5,a0,31
	sub	s2,s2,a5
	slli	a5,s2,1
	add	a5,a5,s2
	sub	a0,a0,a5
	andi	a0,a0,0xff
	seqz	a0,a0
	sw	a0,1508(s1)
	call	get_random_number
	srli	a5,a0,31
	add	a0,a0,a5
	andi	a0,a0,1
	sub	a0,a0,a5
	sw	a0,1512(s1)
	li	s2,715829248
	call	get_random_number
	addi	s2,s2,-1365
	mulh	a4,a0,s2
	srai	a5,a0,31
	lw	s3,1508(s1)
	sub	a4,a4,a5
	slli	a5,a4,1
	add	a5,a5,a4
	slli	a5,a5,1
	sub	a0,a0,a5
	andi	a0,a0,0xff
	sltiu	a0,a0,4
	seqz	a0,a0
	sw	a0,1544(s1)
	beq	s3,zero,.L201
	sw	zero,1504(s1)
	li	s3,0
.L149:
	sw	s3,1500(s1)
	li	s2,1676083200
	call	get_random_number
	addi	s2,s2,1599
	mulh	a4,a0,s2
	srai	a5,a0,31
	srai	a4,a4,4
	sub	a4,a4,a5
	slli	a5,a4,2
	add	a5,a5,a4
	slli	a5,a5,3
	add	a5,a5,a4
	sub	a0,a0,a5
	addi	a0,a0,80
	sw	a0,1924(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	lw	a3,1508(s1)
	srai	a5,a5,4
	sub	a5,a5,a4
	slli	a4,a5,2
	add	a4,a4,a5
	slli	a4,a4,3
	add	a5,a4,a5
	sub	a0,a0,a5
	addi	a0,a0,80
	sw	a0,1928(s1)
	bne	a3,zero,.L195
	lw	a5,1544(s1)
	beq	a5,zero,.L202
.L195:
	sw	s4,8(sp)
.L196:
	sw	s5,4(sp)
	li	a5,1
	sw	a5,1552(s1)
	sw	zero,1548(s1)
	call	get_random_number
	lw	a5,1480(s1)
	li	s3,1717985280
	addi	s3,s3,1639
	mulh	s3,a5,s3
	srli	a4,a0,31
	add	a0,a0,a4
	andi	a0,a0,1
	sub	a0,a0,a4
	srai	a5,a5,31
	sw	a0,1852(s1)
	srai	s3,s3,1
	sub	s3,s3,a5
	call	get_random_number
	slli	a5,s3,1
	addi	a5,a5,1
	rem	a0,a0,a5
	lw	a5,1508(s1)
	lw	s2,1480(s1)
	sub	a0,a0,s3
	sw	a0,1892(s1)
	bne	a5,zero,.L203
	call	get_random_number
	mv	s5,a0
	lw	s3,1484(s1)
	call	get_random_number
	mv	s4,a0
	call	get_random_number
	li	a5,-2147483648
	addi	a5,a5,3
	and	a0,a0,a5
	li	a5,3
	lw	a3,1484(s1)
	beq	a0,a5,.L170
	srli	a4,s2,31
	srli	a5,s3,31
	add	a4,a4,s2
	add	a5,a5,s3
	slli	s2,s2,2
	slli	s3,s3,2
	srai	a4,a4,1
	srai	a5,a5,1
	addi	s2,s2,1
	addi	s3,s3,1
	sub	s2,s2,a4
	sub	s3,s3,a5
	addi	a2,a4,7
	rem	a0,s5,s2
	addi	a4,a5,7
	rem	a5,s4,s3
	add	a0,a0,a2
	andi	a0,a0,-8
	add	a5,a5,a4
	andi	a5,a5,-8
.L171:
	li	s2,1717985280
	addi	s2,s2,1639
	mulh	s2,a3,s2
	sw	a5,1492(s1)
	srai	a3,a3,31
	sw	a0,1488(s1)
	srai	s2,s2,1
	sub	s2,s2,a3
	call	get_random_number
	slli	a5,s2,1
	addi	a5,a5,1
	rem	a4,a0,a5
	lw	a5,1488(s1)
	lw	a0,1492(s1)
	sub	a4,a4,s2
	sw	a4,1896(s1)
	lw	s4,8(sp)
	lw	s5,4(sp)
.L158:
	li	a4,4096
	ble	a5,a4,.L172
	mv	a5,a4
.L172:
	li	a4,64
	bge	a5,a4,.L173
	mv	a5,a4
.L173:
	sw	a5,1488(s1)
	li	a5,4096
	ble	a0,a5,.L174
	mv	a0,a5
.L174:
	li	a5,64
	bge	a0,a5,.L175
	mv	a0,a5
.L175:
	lw	a5,1508(s1)
	sw	a0,1492(s1)
	bne	a5,zero,.L176
	li	s2,-2143281152
	call	get_random_number
	addi	s2,s2,17
	mulh	a5,a0,s2
	srai	a4,a0,31
	add	a5,a5,a0
	srai	a5,a5,8
	sub	a5,a5,a4
	slli	a4,a5,9
	sub	a5,a4,a5
	sub	a0,a0,a5
	addi	a0,a0,-255
	sw	a0,1912(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	add	a5,a5,a0
	srai	a5,a5,8
	sub	a5,a5,a4
	slli	a4,a5,9
	sub	a5,a4,a5
	sub	a0,a0,a5
	addi	a0,a0,-255
	sw	a0,1908(s1)
	call	get_random_number
	mulh	s2,a0,s2
	srai	a5,a0,31
	add	s2,s2,a0
	srai	s2,s2,8
	sub	s2,s2,a5
	slli	a5,s2,9
	sub	a5,a5,s2
	sub	a0,a0,a5
	addi	a5,a0,-255
.L177:
	sw	a5,1904(s1)
	li	s2,780902400
	call	get_random_number
	addi	s2,s2,745
	mulh	a4,a0,s2
	srai	a5,a0,31
	li	s3,4096
	add	s3,s1,s3
	srai	a4,a4,1
	sub	a4,a4,a5
	slli	a5,a4,1
	add	a5,a5,a4
	slli	a5,a5,2
	sub	a5,a5,a4
	sub	a0,a0,a5
	slti	a0,a0,8
	sw	a0,-1820(s3)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,1
	sub	a5,a5,a4
	slli	a4,a5,1
	add	a4,a4,a5
	slli	a4,a4,2
	sub	a5,a4,a5
	sub	a0,a0,a5
	slti	a0,a0,8
	sw	a0,-1816(s3)
	call	get_random_number
	li	a5,680390656
	addi	a5,a5,203
	mulh	a5,a0,a5
	srai	a2,a0,31
	li	a3,101
	li	a4,63
	srai	a5,a5,4
	sub	a5,a5,a2
	mul	a5,a5,a3
	sub	a5,a0,a5
	ble	a5,a4,.L178
	andi	a5,a5,7
	addi	a5,a5,12
.L178:
	li	a4,4096
	add	a4,s1,a4
	sw	a5,-1812(a4)
	call	get_random_number
	li	a5,818089984
	addi	a5,a5,-975
	mulh	a5,a0,a5
	srai	a4,a0,31
	li	a3,15
	srai	a5,a5,2
	sub	a5,a5,a4
	slli	a4,a5,2
	add	a4,a4,a5
	slli	a4,a4,2
	add	a5,a4,a5
	sub	a5,a0,a5
	ble	a5,a3,.L179
	andi	a5,a5,7
	addi	a5,a5,5
.L179:
	li	a4,4096
	add	a4,s1,a4
	sw	a5,-1808(a4)
	call	get_random_number
	li	a5,818089984
	addi	a5,a5,-975
	mulh	a5,a0,a5
	srai	a4,a0,31
	li	a3,15
	srai	a5,a5,2
	sub	a5,a5,a4
	slli	a4,a5,2
	add	a4,a4,a5
	slli	a4,a4,2
	add	a5,a4,a5
	sub	a5,a0,a5
	ble	a5,a3,.L180
	andi	a5,a5,7
	addi	a5,a5,1
.L180:
	li	a4,4096
	add	a4,s1,a4
	sw	a5,-1804(a4)
	lw	a4,1480(s1)
	lw	a5,1488(s1)
	bne	a4,a5,.L181
	lw	a4,1484(s1)
	lw	a5,1492(s1)
	beq	a4,a5,.L182
.L181:
	call	get_random_number
	li	a5,1717985280
	addi	a5,a5,1639
	mulh	a5,a0,a5
	srai	a4,a0,31
	srai	a5,a5,1
	sub	a5,a5,a4
	slli	a4,a5,2
	add	a5,a4,a5
	sub	a0,a0,a5
	addi	a0,a0,-4
	snez	a0,a0
	sw	a0,1516(s1)
.L182:
	lw	a5,1540(s1)
	beq	a5,zero,.L183
	lw	a5,1544(s1)
	bne	a5,zero,.L183
	sw	zero,1520(s1)
	sw	zero,1524(s1)
	sw	zero,1528(s1)
	li	a4,0
.L184:
	sw	a4,1532(s1)
	sw	a5,1536(s1)
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	addi	sp,sp,32
	jr	ra
.L203:
	call	get_random_number
	addi	a5,s2,1
	rem	a0,a0,a5
	lw	s5,1484(s1)
	lw	s4,1480(s1)
	add	s2,a0,s2
	call	get_random_number
	mv	s3,a0
	call	get_random_number
	li	a5,1431654400
	addi	a5,a5,1366
	mulh	a5,a0,a5
	srai	a4,a0,31
	addi	a0,a0,-2
	sub	a5,a5,a4
	slli	a4,a5,1
	add	a5,a4,a5
	beq	a0,a5,.L166
	mv	a0,s5
	call	__floatsisf
	mv	s3,a0
	mv	a0,s4
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	mv	s3,a0
	mv	a0,s2
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__mulsf3
	call	__fixsfsi
	mv	s3,a0
.L167:
	call	get_random_number
	li	a5,-2147483648
	addi	a5,a5,3
	and	a0,a0,a5
	li	a5,3
	beq	a0,a5,.L168
	addi	a5,s2,7
	addi	a0,s3,7
	andi	a5,a5,-8
	andi	a0,a0,-8
.L169:
	li	a4,100
	sw	zero,1896(s1)
	sw	a4,1928(s1)
	lw	s4,8(sp)
	lw	s5,4(sp)
	j	.L158
.L202:
	call	get_random_number
	li	a5,954437632
	addi	s3,a5,-455
	mulh	s3,a0,s3
	srai	a5,a0,31
	li	a4,2
	srai	s3,s3,1
	sub	s3,s3,a5
	slli	a5,s3,3
	add	a5,a5,s3
	sub	s3,a0,a5
	beq	s3,a4,.L151
	bgt	s3,a4,.L152
	beq	s3,zero,.L153
	sw	s4,8(sp)
	li	a5,1
	bne	s3,a5,.L196
	call	get_random_number
	srli	a4,a0,31
	add	a5,a0,a4
	andi	a5,a5,1
	sub	a5,a5,a4
	slli	a5,a5,1
	li	s3,3
	sw	a5,1552(s1)
	sw	s3,1548(s1)
	call	get_random_number
	li	a5,1522868224
	addi	a5,a5,1067
	mulh	a5,a0,a5
	srai	a3,a0,31
	li	a4,361
	li	s2,759332864
	addi	s2,s2,-1629
	li	s4,181
	srai	a5,a5,7
	sub	a5,a5,a3
	mul	a5,a5,a4
	sub	a0,a0,a5
	sw	a0,1916(s1)
	call	get_random_number
	li	a5,818089984
	addi	a5,a5,-975
	mulh	a5,a0,a5
	srai	a4,a0,31
	srai	a5,a5,2
	sub	a5,a5,a4
	slli	a4,a5,2
	add	a4,a4,a5
	slli	a4,a4,2
	add	a5,a4,a5
	sub	a0,a0,a5
	addi	a0,a0,-10
	sw	a0,1920(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s4
	sub	a0,a0,a5
	addi	a0,a0,-90
	call	__floatsisf
	sw	a0,1940(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s4
	sub	a0,a0,a5
	addi	a0,a0,-90
	call	__floatsisf
	sw	a0,1944(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s4
	sub	a0,a0,a5
	addi	a0,a0,-90
	call	__floatsisf
	sw	a0,1948(s1)
	lw	s4,1480(s1)
	call	get_random_number
	mv	s2,a0
	call	get_random_number
	li	a5,-2147483648
	add	a5,a5,s3
	and	a0,a0,a5
	bne	a0,s3,.L198
	lw	a5,1480(s1)
	slli	a5,a5,1
	j	.L164
.L183:
	call	get_random_number
	li	a5,715829248
	addi	a5,a5,-1365
	mulh	a5,a0,a5
	srai	a4,a0,31
	lw	s2,1488(s1)
	addi	s2,s2,-63
	sub	a5,a5,a4
	slli	a4,a5,1
	add	a5,a4,a5
	slli	a5,a5,1
	sub	a0,a0,a5
	slti	a0,a0,4
	seqz	a0,a0
	sw	a0,1520(s1)
	call	get_random_number
	rem	a0,a0,s2
	lw	s2,1492(s1)
	addi	s2,s2,-63
	addi	a0,a0,64
	sw	a0,1532(s1)
	call	get_random_number
	rem	a5,a0,s2
	lw	a4,1532(s1)
	lw	s2,1488(s1)
	li	a0,0
	sub	s2,s2,a4
	addi	a4,s2,-1
	addi	a5,a5,64
	sw	a5,1536(s1)
	blt	a4,zero,.L185
	call	get_random_number
	rem	a0,a0,s2
	lw	a5,1536(s1)
.L185:
	lw	s2,1492(s1)
	sw	a0,1524(s1)
	li	a0,0
	sub	s2,s2,a5
	addi	a4,s2,-1
	blt	a4,zero,.L186
	call	get_random_number
	lw	a5,1536(s1)
	rem	a0,a0,s2
.L186:
	lw	a4,1532(s1)
	addi	a5,a5,7
	andi	a5,a5,-8
	addi	a4,a4,7
	sw	a0,1528(s1)
	andi	a4,a4,-8
	j	.L184
.L176:
	sw	zero,1912(s1)
	call	get_random_number
	li	a4,266354688
	addi	a4,a4,-127
	mulh	a4,a0,a4
	srai	a3,a0,31
	li	a5,0
	srai	a4,a4,3
	sub	a4,a4,a3
	slli	a3,a4,7
	add	a4,a3,a4
	sub	a0,a0,a4
	addi	a0,a0,-64
	sw	a0,1908(s1)
	j	.L177
.L201:
	call	get_random_number
	srli	a5,a0,31
	add	a0,a0,a5
	andi	a0,a0,1
	sub	a0,a0,a5
	andi	a0,a0,255
	sw	a0,1504(s1)
	call	get_random_number
	mulh	s2,a0,s2
	srai	a5,a0,31
	sub	s2,s2,a5
	slli	a5,s2,1
	add	a5,a5,s2
	slli	a5,a5,1
	sub	s2,a0,a5
	slli	a5,s2,16
	srli	a5,a5,18
	bne	a5,zero,.L149
	mv	s3,s2
	j	.L149
.L168:
	lw	a5,1480(s1)
	lw	a0,1484(s1)
	j	.L169
.L166:
	addi	a5,s5,1
	rem	s3,s3,a5
	add	s3,s3,s5
	j	.L167
.L170:
	lw	a0,1480(s1)
	mv	a5,a3
	j	.L171
.L152:
	sw	s4,8(sp)
	li	a5,3
	bne	s3,a5,.L196
	li	a4,5
	li	a5,1
	sw	a4,1548(s1)
	sw	a5,1552(s1)
	call	get_random_number
	li	a5,-2078208000
	addi	a5,a5,-1981
	mulh	a5,a0,a5
	srai	a4,a0,31
	li	s2,-1274331136
	addi	s2,s2,181
	li	s4,91
	add	a5,a5,a0
	srai	a5,a5,4
	sub	a5,a5,a4
	slli	a4,a5,5
	sub	a5,a4,a5
	sub	a0,a0,a5
	addi	a0,a0,-15
	sw	a0,1916(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	add	a5,a5,a0
	srai	a5,a5,6
	sub	a5,a5,a4
	mul	a5,a5,s4
	sub	a0,a0,a5
	addi	a0,a0,-45
	sw	a0,1920(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	add	a5,a5,a0
	srai	a5,a5,6
	sub	a5,a5,a4
	mul	a5,a5,s4
	sub	a0,a0,a5
	addi	a0,a0,-45
	call	__floatsisf
	sw	a0,1940(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	add	a5,a5,a0
	srai	a5,a5,6
	sub	a5,a5,a4
	mul	a5,a5,s4
	sub	a0,a0,a5
	addi	a0,a0,-45
	call	__floatsisf
	sw	a0,1944(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	add	a5,a5,a0
	srai	a5,a5,6
	sub	a5,a5,a4
	mul	a5,a5,s4
	sub	a0,a0,a5
	addi	a0,a0,-45
	call	__floatsisf
	sw	a0,1948(s1)
	lw	s4,1480(s1)
	call	get_random_number
	mv	s2,a0
	call	get_random_number
	li	a5,-2147483648
	addi	a5,a5,3
	and	a0,a0,a5
	beq	a0,s3,.L163
.L198:
	srli	a4,s4,31
	add	a4,a4,s4
	slli	a5,s4,2
	srai	a4,a4,1
	addi	a5,a5,1
	sub	a5,a5,a4
	rem	a5,s2,a5
	addi	a4,a4,7
	add	a5,a5,a4
	andi	a5,a5,-8
.L164:
	srli	a0,a5,31
	add	a0,a0,a5
	srai	a0,a0,1
	addi	a0,a0,7
	lw	s4,8(sp)
	andi	a0,a0,-8
	j	.L158
.L151:
	call	get_random_number
	li	a5,1431654400
	addi	a5,a5,1366
	mulh	a5,a0,a5
	srai	a4,a0,31
	li	a3,4
	sw	a3,1548(s1)
	li	s2,759332864
	addi	s2,s2,-1629
	li	s3,181
	sub	a5,a5,a4
	slli	a4,a5,1
	add	a5,a4,a5
	sub	a0,a0,a5
	sw	a0,1552(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s3
	sub	a0,a0,a5
	addi	a0,a0,-90
	sw	a0,1916(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s3
	sub	a0,a0,a5
	addi	a0,a0,-90
	sw	a0,1920(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s3
	sub	a0,a0,a5
	addi	a0,a0,-90
	call	__floatsisf
	sw	a0,1940(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s3
	sub	a0,a0,a5
	addi	a0,a0,-90
	call	__floatsisf
	sw	a0,1944(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s3
	sub	a0,a0,a5
	addi	a0,a0,-90
	call	__floatsisf
	sw	a0,1948(s1)
	call	get_random_number
	li	a5,1126547456
	addi	a5,a5,1343
	mulh	a5,a0,a5
	srai	a4,a0,31
	srai	a5,a5,4
	sub	a5,a5,a4
	slli	a4,a5,4
	sub	a4,a4,a5
	slli	a4,a4,2
	add	a5,a4,a5
	sub	a0,a0,a5
	addi	a0,a0,40
	sw	a0,1924(s1)
	call	get_random_number
	li	a5,818089984
	addi	a5,a5,-975
	mulh	a5,a0,a5
	srai	a4,a0,31
	lw	s3,1480(s1)
	srai	a5,a5,2
	sub	a5,a5,a4
	slli	a4,a5,2
	add	a4,a4,a5
	slli	a4,a4,2
	add	a5,a4,a5
	sub	a0,a0,a5
	addi	a0,a0,80
	sw	a0,1928(s1)
.L200:
	call	get_random_number
	mv	s2,a0
	call	get_random_number
	li	a5,-2147483648
	addi	a5,a5,3
	and	a0,a0,a5
	li	a5,3
	beq	a0,a5,.L161
	srli	a4,s3,31
	add	a4,a4,s3
	slli	a5,s3,2
	srai	a4,a4,1
	addi	a5,a5,1
	sub	a5,a5,a4
	rem	a5,s2,a5
	addi	a4,a4,7
	add	a5,a5,a4
	andi	a5,a5,-8
	mv	a0,a5
	j	.L158
.L153:
	li	a5,1
	sw	a4,1548(s1)
	sw	a5,1552(s1)
	call	get_random_number
	li	a5,-2078208000
	addi	a5,a5,-1981
	mulh	a5,a0,a5
	srai	a4,a0,31
	li	s2,759332864
	addi	s2,s2,-1629
	li	s3,181
	add	a5,a5,a0
	srai	a5,a5,4
	sub	a5,a5,a4
	slli	a4,a5,5
	sub	a5,a4,a5
	sub	a0,a0,a5
	addi	a0,a0,-15
	sw	a0,1916(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s3
	sub	a0,a0,a5
	addi	a0,a0,-90
	sw	a0,1920(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s3
	sub	a0,a0,a5
	addi	a0,a0,-90
	call	__floatsisf
	sw	a0,1940(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s3
	sub	a0,a0,a5
	addi	a0,a0,-90
	call	__floatsisf
	sw	a0,1944(s1)
	call	get_random_number
	mulh	a5,a0,s2
	srai	a4,a0,31
	srai	a5,a5,5
	sub	a5,a5,a4
	mul	a5,a5,s3
	sub	a0,a0,a5
	addi	a0,a0,-90
	call	__floatsisf
	sw	a0,1948(s1)
	lw	s3,1480(s1)
	j	.L200
.L161:
	lw	a5,1480(s1)
	mv	a0,a5
	j	.L158
.L163:
	lw	a5,1480(s1)
	j	.L164
	.size	GDC_Params_Random, .-GDC_Params_Random
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC0:
	.word	1120403456
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 16
__FUNCTION__.0:
	.string	"GDC_AllocMemory"
	.globl	__fixsfsi
	.globl	__mulsf3
	.globl	__divsf3
	.globl	__floatsisf
	.ident	"GCC: (Xuantie-900 linux-6.6.36 glibc gcc Toolchain V3.3.0 B-20260204) 14.3.0"
	.section	.note.GNU-stack,"",@progbits
