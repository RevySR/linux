	.option nopic
	.option verbatim
	.option cmodel_medany
	.text
	.globl	__gtsf2
	.globl	__ltsf2
	.align	1
	.type	clipFloatVal, @function
clipFloatVal:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	sw	ra,28(sp)
	mv	s1,a0
	lw	s2,0(a2)
	mv	a0,s2
	mv	s4,a1
	mv	s3,a2
	call	__gtsf2
	bgt	a0,zero,.L3
	mv	a1,s1
	mv	a0,s2
	call	__ltsf2
	blt	a0,zero,.L2
	mv	s1,s2
	.align	1
.L2:
	lw	ra,28(sp)
	lw	s0,24(sp)
	sw	s1,0(s3)
	lw	s2,16(sp)
	lw	s1,20(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L3:
	mv	s1,s4
	j	.L2
	.size	clipFloatVal, .-clipFloatVal
	.globl	__floatsisf
	.globl	__mulsf3
	.section	.srodata.cst4,"aM",@progbits,4
	.align	2
.LC14:
	.word	1048576000
	.align	2
.LC15:
	.word	1059481190
	.align	2
.LC16:
	.word	1050253722
	.align	2
.LC17:
	.word	1056964608
	.align	2
.LC18:
	.word	1069547520
	.align	2
.LC19:
	.word	1065353216
	.align	2
.LC20:
	.word	1066192077
	.align	2
.LC21:
	.word	981467136
	.align	2
.LC22:
	.word	1063675494
	.align	2
.LC23:
	.word	1061997773
	.align	2
.LC24:
	.word	1073741824
	.align	2
.LC25:
	.word	1071225242
	.align	2
.LC26:
	.word	1075838976
	.text
	.align	1
	.type	setVbrOptKeyParamDefaultVal, @function
setVbrOptKeyParamDefaultVal:
	addi	sp,sp,-304
	sw	ra,300(sp)
	sw	s0,296(sp)
	sw	s1,292(sp)
	addi	s0,sp,304
	sw	s2,288(sp)
	sw	s3,284(sp)
	sw	s5,276(sp)
	sw	s6,272(sp)
	sw	s8,264(sp)
	lui	a1,%hi(.LANCHOR0)
	sw	s4,280(sp)
	sw	s7,268(sp)
	mv	s1,a0
	addi	s2,a1,%lo(.LANCHOR0)
	li	a2,32
	addi	a1,a1,%lo(.LANCHOR0)
	addi	a0,s0,-272
	call	memcpy
	addi	a1,s2,32
	li	a2,12
	addi	a0,s0,-296
	call	memcpy
	addi	a1,s2,44
	li	a2,12
	addi	a0,s0,-284
	call	memcpy
	addi	a1,s2,56
	li	a2,64
	addi	a0,s0,-240
	call	memcpy
	addi	a1,s2,120
	li	a2,64
	addi	a0,s0,-176
	call	memcpy
	addi	a1,s2,184
	li	a2,64
	addi	a0,s0,-112
	call	memcpy
	addi	a5,s1,1024
	li	s3,1
	lw	s8,208(s1)
	sw	s3,56(a5)
	sw	zero,1084(s1)
	sw	zero,1088(s1)
	sw	zero,1092(s1)
	li	a4,25
	sw	a4,16(a5)
	li	a4,8
	sw	a4,76(a5)
	li	a4,42
	sw	a4,80(a5)
	li	a4,35
	sw	a4,84(a5)
	li	a3,4
	li	a4,7
	sw	a3,20(a5)
	sw	a3,72(a5)
	sw	a4,88(a5)
	addi	a4,s1,896
	sw	a3,68(a4)
	li	a2,6
	li	a3,10
	li	s5,5
	sw	a3,72(a4)
	sw	a2,60(a4)
	sw	s5,64(a4)
	li	s6,3
	sw	a2,96(a5)
	sw	s6,92(a5)
	li	a5,128
	li	a2,32
	addi	a1,s0,-272
	sw	a5,1156(s1)
	addi	a0,s1,1124
	li	a5,11
	sw	a5,1160(s1)
	sw	zero,1728(s1)
	sw	zero,1732(s1)
	call	memcpy
	lui	a5,%hi(.LC14)
	lw	a5,%lo(.LC14)(a5)
	sw	a5,1176(s1)
	lui	a5,%hi(.LC15)
	lw	a5,%lo(.LC15)(a5)
	sw	a5,1180(s1)
	lui	a5,%hi(.LC16)
	lw	a5,%lo(.LC16)(a5)
	sw	a5,1184(s1)
	lui	a5,%hi(.LC17)
	lw	a5,%lo(.LC17)(a5)
	sw	a5,1188(s1)
	sw	a5,1200(s1)
	lui	a5,%hi(.LC19)
	lw	a5,%lo(.LC19)(a5)
	lui	a4,%hi(.LC18)
	sw	a5,1204(s1)
	lui	a5,%hi(.LC20)
	lw	a4,%lo(.LC18)(a4)
	lw	a5,%lo(.LC20)(a5)
	li	a2,12
	addi	a1,s0,-296
	addi	a0,s1,972
	sw	a4,1192(s1)
	sw	a4,1196(s1)
	sw	a5,1208(s1)
	sw	a5,1212(s1)
	call	memcpy
	li	a2,12
	addi	a1,s0,-284
	addi	a0,s1,984
	call	memcpy
	li	a2,64
	addi	a1,s0,-240
	addi	a0,s1,1216
	call	memcpy
	li	a2,64
	addi	a1,s0,-176
	addi	a0,s1,1280
	call	memcpy
	li	a2,64
	addi	a1,s0,-112
	addi	a0,s1,1344
	li	s2,4096
	call	memcpy
	add	s2,s1,s2
	sw	s3,164(s1)
	sw	s3,1168(s1)
	sw	s6,1172(s1)
	sw	zero,-1116(s2)
	sw	zero,-1124(s2)
	sw	zero,-1128(s2)
	sw	zero,-1132(s2)
	sw	zero,-1136(s2)
	lw	a5,644(s1)
	li	a4,2
	bgtu	a5,a4,.L6
	beq	a5,zero,.L24
	li	a5,20
	sw	a5,1040(s1)
	li	a5,45
	sw	a5,1104(s1)
	li	a5,38
	sw	a5,1108(s1)
	j	.L5
	.align	1
.L6:
	addi	a5,a5,-3
	bleu	a5,s6,.L25
	.align	1
.L5:
	lw	ra,300(sp)
	lw	s0,296(sp)
	lw	s1,292(sp)
	lw	s2,288(sp)
	lw	s3,284(sp)
	lw	s4,280(sp)
	lw	s5,276(sp)
	lw	s6,272(sp)
	lw	s7,268(sp)
	lw	s8,264(sp)
	addi	sp,sp,304
	jr	ra
	.align	1
.L24:
	mv	a0,s8
	call	__floatsisf
	lui	s6,%hi(.LC21)
	lw	a1,%lo(.LC21)(s6)
	call	__mulsf3
	lw	a1,%lo(.LC21)(s6)
	call	__mulsf3
	li	a5,20
	sw	a5,1040(s1)
	li	a5,40
	sw	a5,1104(s1)
	lui	a5,%hi(.LC22)
	mv	s6,a0
	lw	a1,%lo(.LC22)(a5)
	call	__ltsf2
	bge	a0,zero,.L26
	li	a5,30
	sw	a5,1040(s1)
	lui	a5,%hi(.LC23)
	lw	a5,%lo(.LC23)(a5)
	sw	a5,1188(s1)
	lui	a5,%hi(.LC24)
	lw	a5,%lo(.LC24)(a5)
	sw	a5,1196(s1)
	li	a5,819200
	sw	a5,-1112(s2)
	sw	s3,1044(s1)
	.align	1
.L13:
	lw	a4,1968(s1)
	li	a5,348
	addi	a3,a4,-601
	bleu	a3,a5,.L5
	lw	a5,1040(s1)
	addi	a5,a5,-2
	sw	a5,1040(s1)
	bgt	a4,zero,.L5
	li	a5,4096
	add	s1,s1,a5
	addi	s1,s1,-1152
	li	a5,15
	sw	a5,28(s1)
	sw	a5,24(s1)
	li	a5,16
	sw	a5,20(s1)
	sw	a5,16(s1)
	j	.L5
	.align	1
.L26:
	lui	s3,%hi(.LC25)
	mv	a0,s6
	li	s4,32
	lw	a1,%lo(.LC25)(s3)
	call	__ltsf2
	bge	a0,zero,.L27
	li	a5,18
	sw	a5,1040(s1)
	li	a5,38
	sw	a5,1104(s1)
	sw	s4,1108(s1)
	li	a5,901120
	sw	a5,-1112(s2)
	lw	a5,0(s1)
	bnec	a5,3,.L16
	li	a5,16
	sw	a5,1040(s1)
	sw	s5,1116(s1)
	.align	1
.L16:
	li	a5,2
	sw	a5,1044(s1)
	j	.L13
	.align	1
.L27:
	lui	a5,%hi(.LC26)
	mv	a0,s6
	lw	a1,%lo(.LC26)(a5)
	call	__ltsf2
	bge	a0,zero,.L13
	li	a5,17
	sw	a5,1040(s1)
	li	a5,38
	sw	a5,1104(s1)
	sw	s4,1108(s1)
	lw	a5,0(s1)
	bnec	a5,3,.L18
	li	a5,16
	sw	a5,1040(s1)
	.align	1
.L18:
	lw	a5,%lo(.LC25)(s3)
	sw	a5,1208(s1)
	sw	a5,1212(s1)
	li	a5,4096
	add	a5,s1,a5
	li	a4,1228800
	sw	a4,-1112(a5)
	j	.L13
	.align	1
.L25:
	li	a5,15
	sw	a5,1040(s1)
	j	.L5
	.size	setVbrOptKeyParamDefaultVal, .-setVbrOptKeyParamDefaultVal
	.section	.rodata.str1.4,"aMS",@progbits,1
	.align	2
.LC29:
	.string	"cedarc"
	.align	2
.LC30:
	.string	"%s: %s <%s:%u>: "
	.align	2
.LC31:
	.string	"scale before bits = %d, curIAllocBits = %d, curPAllocBits = %d\n"
	.align	2
.LC32:
	.string	"\n"
	.globl	__subsf3
	.globl	__extendsfdf2
	.globl	__muldf3
	.globl	__adddf3
	.globl	__truncdfsf2
	.align	2
.LC37:
	.string	"scaleRatio = %f\n"
	.align	2
.LC38:
	.string	"uMethodSelect = %d\n"
	.globl	__divsf3
	.globl	__addsf3
	.align	2
.LC39:
	.string	"add minRatio %f\n"
	.globl	__fixsfsi
	.align	2
.LC40:
	.string	"avgMovingLevel = %f\n"
	.align	2
.LC41:
	.string	"isIFrame = %d, avgqp = %d\n"
	.align	2
.LC42:
	.string	"minRatio = %f, maxRatio = %f, scaleRatio = %f\n"
	.align	2
.LC43:
	.string	"isIFrame = %d, bits = %d\n"
	.section	.srodata.cst4
	.align	2
.LC27:
	.word	1101004800
	.align	2
.LC28:
	.word	1092616192
	.align	2
.LC33:
	.word	1080033280
	.align	2
.LC34:
	.word	1073741824
	.section	.srodata.cst8,"aM",@progbits,8
	.align	3
.LC35:
	.word	0
	.word	1074266112
	.align	3
.LC36:
	.word	0
	.word	1071644672
	.text
	.align	1
	.type	rcGetVbvOneFrameBits, @function
rcGetVbvOneFrameBits:
	addi	sp,sp,-96
	sw	s0,88(sp)
	sw	s1,84(sp)
	sw	ra,92(sp)
	sw	s2,80(sp)
	sw	s3,76(sp)
	sw	s4,72(sp)
	sw	s5,68(sp)
	sw	s6,64(sp)
	sw	s7,60(sp)
	sw	s8,56(sp)
	sw	s9,52(sp)
	sw	s10,48(sp)
	sw	s11,44(sp)
	addi	s0,sp,96
	lbu	s6,148(a0)
	mv	s1,a0
	bnec	s6,2,.L30
	lw	s9,420(a0)
	.align	1
.L31:
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L32
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+248)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	li	a4,1406
	addi	a3,a3,%lo(.LANCHOR0+248)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lw	a3,424(s1)
	lw	a2,420(s1)
	lui	a0,%hi(.LC31)
	addi	a0,a0,%lo(.LC31)
	mv	a1,s9
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L32:
	lw	a3,1108(s1)
	lbu	s8,148(s1)
	sw	a3,-72(s0)
	addi	a3,s8,-2
	snez	a5,a3
	lea.w	a5,s1,a5
	sw	a3,-88(s0)
	lw	a4,1208(a5)
	lw	a3,1200(a5)
	sw	a4,-84(s0)
	sw	a3,-80(s0)
	lw	s10,1104(s1)
	lw	s7,436(s1)
	lw	s4,1184(a5)
	lw	s3,1192(a5)
	lw	a0,440(s1)
	bnec	s8,2,.L33
	lui	a5,%hi(.LC33)
	lw	a1,%lo(.LC33)(a5)
	call	__mulsf3
	lui	a5,%hi(.LC34)
	mv	a1,a0
	lw	a0,%lo(.LC34)(a5)
	call	__subsf3
	.align	1
.L69:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	t3,2
	mv	s5,a0
	bgtu	a5,t3,.L36
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a6,%hi(.LANCHOR0+272)
	addi	a6,a6,%lo(.LANCHOR0+272)
	lui	t1,%hi(.LC29)
	lui	a7,%hi(.LC30)
	lw	a1,8(a5)
	mv	a3,a6
	addi	a2,t1,%lo(.LC29)
	li	a4,1361
	addi	a0,a7,%lo(.LC30)
	call	printk
	mv	a0,s5
	call	__extendsfdf2
	mv	a2,a0
	lui	a0,%hi(.LC37)
	mv	a3,a1
	addi	a0,a0,%lo(.LC37)
	call	PRINTK_FLOAT
	lui	s11,%hi(.LC32)
	addi	a0,s11,%lo(.LC32)
	call	printk
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lui	a2,%hi(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+272)
	li	t3,2
	lui	a7,%hi(.LC30)
	addi	a5,a2,%lo(CDC_LOG_LEVEL_NAME)
	lui	t1,%hi(.LC29)
	addi	a6,a3,%lo(.LANCHOR0+272)
	bgtu	a4,t3,.L36
	lw	a1,8(a5)
	li	a4,1362
	mv	a3,a6
	addi	a2,t1,%lo(.LC29)
	addi	a0,a7,%lo(.LC30)
	call	printk
	lw	a1,1452(s1)
	lui	a0,%hi(.LC38)
	addi	a0,a0,%lo(.LC38)
	call	PRINTK_FLOAT
	addi	a0,s11,%lo(.LC32)
	call	printk
	.align	1
.L36:
	bgt	s10,s7,.L38
	beqc	s8,2,.L52
	lui	a5,%hi(.LC28)
	lw	a1,%lo(.LC28)(a5)
	.align	1
.L39:
	sub	a0,s7,s10
	sw	a1,-92(s0)
	call	__floatsisf
	lw	a1,-92(s0)
	call	__divsf3
	mv	a1,a0
	mv	a0,s4
	call	__addsf3
	lw	a5,1064(s1)
	mv	s4,a0
	beq	a5,zero,.L40
	lw	s10,1452(s1)
	bnec	s10,2,.L40
	lw	a5,888(s1)
	beq	a5,zero,.L40
	beqc	s8,2,.L40
	lw	a1,1468(s1)
	sw	a1,-92(s0)
	call	__addsf3
	mv	s4,a0
	mv	a0,s3
	lw	a1,-92(s0)
	call	__addsf3
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	mv	s3,a0
	bgtu	a5,s10,.L40
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+272)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	li	a4,1374
	addi	a3,a3,%lo(.LANCHOR0+272)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lw	a0,1468(s1)
	call	__extendsfdf2
	mv	a2,a0
	lui	a0,%hi(.LC39)
	addi	a0,a0,%lo(.LC39)
	mv	a3,a1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L40:
	mv	a1,s4
	lw	a0,-80(s0)
	call	__ltsf2
	bge	a0,zero,.L38
	lw	s4,-80(s0)
	.align	1
.L38:
	lw	a3,-72(s0)
	blt	a3,s7,.L41
	sub	a0,a3,s7
	call	__floatsisf
	lui	a5,%hi(.LC28)
	lw	a1,%lo(.LC28)(a5)
	call	__divsf3
	mv	a1,a0
	mv	a0,s3
	call	__subsf3
	mv	a1,a0
	mv	s3,a0
	lw	a0,-84(s0)
	call	__gtsf2
	ble	a0,zero,.L41
	lw	s3,-84(s0)
	.align	1
.L41:
	mv	a1,s4
	mv	a0,s5
	call	__ltsf2
	bge	a0,zero,.L42
	mv	s5,s4
	.align	1
.L42:
	mv	a1,s3
	mv	a0,s5
	call	__ltsf2
	blt	a0,zero,.L43
	mv	s5,s3
	.align	1
.L43:
	mv	a0,s9
	call	__floatsisf
	mv	a1,s5
	call	__mulsf3
	call	__fixsfsi
	li	a5,256
	mv	s8,a0
	bge	a0,a5,.L45
	li	s8,256
	.align	1
.L45:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a7,2
	bgtu	a5,a7,.L51
	lui	s9,%hi(CDC_LOG_LEVEL_NAME)
	lui	s11,%hi(.LANCHOR0+272)
	addi	s9,s9,%lo(CDC_LOG_LEVEL_NAME)
	lui	a6,%hi(.LC29)
	lui	a5,%hi(.LC30)
	lw	a1,8(s9)
	addi	s11,s11,%lo(.LANCHOR0+272)
	addi	a2,a6,%lo(.LC29)
	li	a4,1388
	addi	a0,a5,%lo(.LC30)
	mv	a3,s11
	call	printk
	lw	a0,440(s1)
	call	__extendsfdf2
	mv	a2,a0
	lui	a0,%hi(.LC40)
	mv	a3,a1
	addi	a0,a0,%lo(.LC40)
	call	PRINTK_FLOAT
	lui	s10,%hi(.LC32)
	addi	a0,s10,%lo(.LC32)
	call	printk
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a7,2
	lui	a5,%hi(.LC30)
	lui	a6,%hi(.LC29)
	bgtu	a4,a7,.L51
	lw	a1,8(s9)
	addi	a2,a6,%lo(.LC29)
	addi	a0,a5,%lo(.LC30)
	mv	a3,s11
	li	a4,1389
	call	printk
	lw	a4,-88(s0)
	lui	a0,%hi(.LC41)
	seqz	a1,a4
	mv	a2,s7
	addi	a0,a0,%lo(.LC41)
	call	PRINTK_FLOAT
	addi	a0,s10,%lo(.LC32)
	call	printk
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a7,2
	lui	a5,%hi(.LC30)
	lui	a6,%hi(.LC29)
	bgtu	a4,a7,.L51
	lw	a1,8(s9)
	addi	a2,a6,%lo(.LC29)
	li	a4,1390
	mv	a3,s11
	addi	a0,a5,%lo(.LC30)
	call	printk
	mv	a0,s5
	call	__extendsfdf2
	sw	a0,-80(s0)
	mv	a0,s3
	sw	a1,-76(s0)
	call	__extendsfdf2
	sw	a0,-72(s0)
	mv	a0,s4
	sw	a1,-68(s0)
	call	__extendsfdf2
	lw	a6,-80(s0)
	mv	a2,a0
	lw	a7,-76(s0)
	lw	a4,-72(s0)
	lw	a5,-68(s0)
	lui	a0,%hi(.LC42)
	addi	a0,a0,%lo(.LC42)
	mv	a3,a1
	call	PRINTK_FLOAT
	addi	a0,s10,%lo(.LC32)
	call	printk
	.align	1
.L51:
	li	a5,4096
	add	s1,s1,a5
	lw	a5,-1116(s1)
	beq	a5,zero,.L48
	bnec	s6,2,.L48
	lw	a5,-1112(s1)
	ble	s8,a5,.L48
	mv	s8,a5
	.align	1
.L48:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	bgtu	a4,a5,.L29
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+248)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	li	a4,1414
	addi	a3,a3,%lo(.LANCHOR0+248)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	addi	a1,s6,-2
	lui	a0,%hi(.LC43)
	addi	a0,a0,%lo(.LC43)
	mv	a2,s8
	seqz	a1,a1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L29:
	lw	ra,92(sp)
	lw	s0,88(sp)
	lw	s1,84(sp)
	lw	s2,80(sp)
	lw	s3,76(sp)
	lw	s4,72(sp)
	lw	s5,68(sp)
	lw	s6,64(sp)
	lw	s7,60(sp)
	lw	s9,52(sp)
	lw	s10,48(sp)
	lw	s11,44(sp)
	mv	a0,s8
	lw	s8,56(sp)
	addi	sp,sp,96
	jr	ra
	.align	1
.L30:
	lw	s9,424(a0)
	j	.L31
	.align	1
.L33:
	call	__extendsfdf2
	lui	a5,%hi(.LC35)
	lw	a2,%lo(.LC35)(a5)
	lw	a3,%lo(.LC35+4)(a5)
	call	__muldf3
	lui	a5,%hi(.LC36)
	lw	a2,%lo(.LC36)(a5)
	lw	a3,%lo(.LC36+4)(a5)
	call	__adddf3
	call	__truncdfsf2
	j	.L69
	.align	1
.L52:
	lui	a5,%hi(.LC27)
	lw	a1,%lo(.LC27)(a5)
	j	.L39
	.size	rcGetVbvOneFrameBits, .-rcGetVbvOneFrameBits
	.section	.rodata.str1.4
	.align	2
.LC44:
	.string	"fixMoveToStaticQp join\n"
	.align	2
.LC45:
	.string	"nRencodelevel = %d,  curr_frm_idx = %d\n"
	.align	2
.LC46:
	.string	"pEnc->pCurRc->prev[0]->move_status = %d\n"
	.text
	.align	1
	.type	fixMoveToStaticQp, @function
fixMoveToStaticQp:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	addi	s0,sp,48
	sw	ra,44(sp)
	sw	s2,32(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	lui	s7,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	li	s6,2
	mv	s1,a0
	bgtu	a5,s6,.L79
	lui	s2,%hi(CDC_LOG_LEVEL_NAME)
	addi	s2,s2,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s2)
	lui	a3,%hi(.LANCHOR0+288)
	lui	s5,%hi(.LC29)
	lui	s4,%hi(.LC30)
	addi	a3,a3,%lo(.LANCHOR0+288)
	li	a4,35
	addi	a2,s5,%lo(.LC29)
	addi	a0,s4,%lo(.LC30)
	call	printk
	lui	a0,%hi(.LC44)
	addi	a0,a0,%lo(.LC44)
	call	PRINTK_FLOAT
	lui	s3,%hi(.LC32)
	addi	a0,s3,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	lui	a1,%hi(.LANCHOR0+288)
	addi	a3,a1,%lo(.LANCHOR0+288)
	bgtu	a5,s6,.L79
	lw	a1,8(s2)
	li	a4,36
	addi	a2,s5,%lo(.LC29)
	addi	a0,s4,%lo(.LC30)
	call	printk
	lw	a1,752(s1)
	lw	a2,152(s1)
	lui	a0,%hi(.LC45)
	addi	a0,a0,%lo(.LC45)
	call	PRINTK_FLOAT
	addi	a0,s3,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s7)
	lui	a1,%hi(.LANCHOR0+288)
	addi	a3,a1,%lo(.LANCHOR0+288)
	bgtu	a5,s6,.L79
	lw	a1,8(s2)
	li	a4,37
	addi	a2,s5,%lo(.LC29)
	addi	a0,s4,%lo(.LC30)
	call	printk
	lw	a5,696(s1)
	lui	a0,%hi(.LC46)
	lw	a5,20(a5)
	addi	a0,a0,%lo(.LC46)
	lw	a5,0(a5)
	lbu	a1,2(a5)
	call	PRINTK_FLOAT
	addi	a0,s3,%lo(.LC32)
	call	printk
	.align	1
.L79:
	lw	a3,752(s1)
	blt	a3,zero,.L70
	lw	a5,696(s1)
	lw	a2,712(s1)
	lw	a5,20(a5)
	lw	a4,0(a5)
	lbu	a4,2(a4)
	bgeu	a2,a4,.L70
	lw	a2,204(s1)
	lw	a4,156(s1)
	rem	a4,a4,a2
	li	a2,3
	ble	a4,a2,.L70
	addi	a1,a5,12
	li	a4,0
	.align	1
.L74:
	lw	a2,4(a5)
	lw	a0,0(a5)
	lbu	a2,2(a2)
	lbu	a0,2(a0)
	sub	a2,a2,a0
	bgt	a2,zero,.L70
	addi	a5,a5,4
	add	a4,a4,a2
	bne	a1,a5,.L74
	li	a5,-1
	blt	a4,a5,.L77
	beq	a4,a5,.L76
	.align	1
.L70:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L77:
	addi	a3,a3,-2
	sw	a3,752(s1)
	.align	1
.L76:
	lw	a5,752(s1)
	addi	a5,a5,-1
	sw	a5,752(s1)
	j	.L70
	.size	fixMoveToStaticQp, .-fixMoveToStaticQp
	.globl	__ltdf2
	.globl	__gedf2
	.globl	__lesf2
	.globl	__gesf2
	.section	.srodata.cst8
	.align	3
.LC47:
	.word	-1717986918
	.word	1068079513
	.align	3
.LC48:
	.word	-1717986918
	.word	1070176665
	.section	.srodata.cst4
	.align	2
.LC49:
	.word	1056964608
	.align	2
.LC50:
	.word	1069547520
	.align	2
.LC51:
	.word	1073741824
	.text
	.align	1
	.type	fixStaticMbQpLevel, @function
fixStaticMbQpLevel:
	addi	sp,sp,-48
	sw	ra,44(sp)
	sw	s0,40(sp)
	sw	s1,36(sp)
	addi	s0,sp,48
	sw	s2,32(sp)
	sw	s4,24(sp)
	sw	s5,20(sp)
	sw	s3,28(sp)
	sw	s6,16(sp)
	sw	s7,12(sp)
	mv	s1,a0
	mv	a0,a1
	mv	s2,a1
	call	__extendsfdf2
	lui	a5,%hi(.LC47)
	lw	a2,%lo(.LC47)(a5)
	lw	a3,%lo(.LC47+4)(a5)
	mv	s4,a0
	mv	s5,a1
	call	__ltdf2
	li	a5,-2
	blt	a0,zero,.L113
	lui	a5,%hi(.LC48)
	lw	s6,%lo(.LC48)(a5)
	lw	s7,%lo(.LC48+4)(a5)
	mv	a2,s6
	mv	a3,s7
	mv	a0,s4
	mv	a1,s5
	call	__ltdf2
	bge	a0,zero,.L110
	.align	1
.L115:
	li	a5,-1
	.align	1
.L113:
	sw	a5,752(s1)
	j	.L87
	.align	1
.L110:
	mv	a2,s6
	mv	a3,s7
	mv	a0,s4
	mv	a1,s5
	lui	s3,%hi(.LC49)
	call	__gedf2
	blt	a0,zero,.L90
	mv	a0,s2
	lw	a1,%lo(.LC49)(s3)
	call	__lesf2
	bgt	a0,zero,.L90
	lw	a5,228(s1)
	ble	a5,zero,.L93
	addi	a5,a5,-1
	.align	1
.L114:
	sw	a5,228(s1)
	j	.L112
	.align	1
.L93:
	li	a5,2
	sw	a5,228(s1)
	j	.L115
	.align	1
.L90:
	mv	a0,s2
	lw	a1,%lo(.LC49)(s3)
	lui	s3,%hi(.LC50)
	call	__gtsf2
	ble	a0,zero,.L94
	mv	a0,s2
	lw	a1,%lo(.LC50)(s3)
	call	__ltsf2
	bge	a0,zero,.L94
	.align	1
.L112:
	sw	zero,752(s1)
	.align	1
.L87:
	mv	a0,s1
	call	fixMoveToStaticQp
	lw	a5,752(s1)
	lw	ra,44(sp)
	lw	s0,40(sp)
	snez	a5,a5
	sw	a5,756(s1)
	lw	s2,32(sp)
	lw	s1,36(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	lw	s7,12(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L94:
	mv	a0,s2
	lw	a1,%lo(.LC50)(s3)
	call	__gesf2
	blt	a0,zero,.L97
	lui	a5,%hi(.LC51)
	mv	a0,s2
	lw	a1,%lo(.LC51)(a5)
	call	__lesf2
	bgt	a0,zero,.L97
	lw	a5,228(s1)
	li	a4,1
	bgt	a5,a4,.L100
	addi	a5,a5,1
	j	.L114
	.align	1
.L100:
	sw	zero,228(s1)
	sw	a4,752(s1)
	j	.L87
	.align	1
.L97:
	li	a5,1
	j	.L113
	.size	fixStaticMbQpLevel, .-fixStaticMbQpLevel
	.section	.rodata.str1.4
	.align	2
.LC53:
	.string	"F%d sliceType:%d, nRencodelevel:%d, bAeStatus:%d, bMoveStatus:%d, nLastIQp:%d, nLastPQp:%d, MinTh:%d, MaxTh:%d, target_qp:%d\n"
	.align	2
.LC54:
	.string	"F%d maxKeyItl: %d, InstantaneousBitRate:%3.2f, oldSliceQp:%d, target_qp:%d, enable_instaneousBR:%d, tmpMaxBitRate:%3.2f\n"
	.section	.srodata.cst4
	.align	2
.LC52:
	.word	1065353216
	.text
	.align	1
	.type	rEncoderConfigVbr.constprop.0, @function
rEncoderConfigVbr.constprop.0:
	addi	sp,sp,-112
	sw	s0,104(sp)
	sw	s1,100(sp)
	sw	s9,68(sp)
	sw	ra,108(sp)
	sw	s2,96(sp)
	sw	s3,92(sp)
	sw	s4,88(sp)
	sw	s5,84(sp)
	sw	s6,80(sp)
	sw	s7,76(sp)
	sw	s8,72(sp)
	sw	s10,64(sp)
	sw	s11,60(sp)
	addi	s0,sp,112
	lbu	s10,148(a0)
	mv	s9,a0
	mv	s1,a1
	bne	s10,zero,.L117
	lw	s3,200(a0)
	lw	s2,192(a0)
	.align	1
.L118:
	lw	a0,300(s9)
	lui	s4,%hi(.LC52)
	call	__floatsisf
	mv	s6,a0
	lw	a0,304(s9)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	lw	a1,%lo(.LC52)(s4)
	call	__subsf3
	lw	s5,696(s9)
	lw	a2,308(s9)
	mv	s7,a0
	lw	a0,12(s5)
	sw	a2,-68(s0)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	lw	a1,%lo(.LC52)(s4)
	call	__subsf3
	lw	a5,20(s5)
	mv	a1,zero
	lw	a4,0(a5)
	lw	a5,4(a5)
	lw	s11,12(a4)
	lw	a2,12(a5)
	mv	s8,a0
	sw	a2,-80(s0)
	call	__gesf2
	bge	a0,zero,.L119
	li	a5,-2147483648
	xor	s8,a5,s8
	.align	1
.L119:
	mv	a1,s8
	lw	s5,352(s9)
	mv	a0,s5
	li	s8,1
	call	__lesf2
	ble	a0,zero,.L120
	mv	a0,s11
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	lw	a1,%lo(.LC52)(s4)
	call	__subsf3
	mv	a1,zero
	mv	s8,a0
	call	__gesf2
	bge	a0,zero,.L121
	li	a5,-2147483648
	xor	s8,a5,s8
	.align	1
.L121:
	mv	a1,s8
	mv	a0,s5
	li	s8,1
	call	__lesf2
	ble	a0,zero,.L120
	lw	a0,-80(s0)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	lw	a1,%lo(.LC52)(s4)
	call	__subsf3
	mv	a1,zero
	mv	s8,a0
	call	__gesf2
	bge	a0,zero,.L122
	li	a5,-2147483648
	xor	s8,a5,s8
	.align	1
.L122:
	mv	a1,s8
	mv	a0,s5
	call	__lesf2
	slti	s8,a0,1
	.align	1
.L120:
	mv	a1,zero
	mv	a0,s7
	call	__gesf2
	bge	a0,zero,.L124
	li	a5,-2147483648
	xor	s7,a5,s7
	.align	1
.L124:
	mv	a1,s7
	mv	a0,s5
	li	s7,1
	call	__lesf2
	ble	a0,zero,.L125
	lw	a0,-68(s0)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	lw	a1,%lo(.LC52)(s4)
	call	__subsf3
	mv	a1,zero
	mv	s4,a0
	call	__gesf2
	bge	a0,zero,.L126
	li	a5,-2147483648
	xor	s4,a5,s4
	.align	1
.L126:
	mv	a1,s4
	mv	a0,s5
	call	__lesf2
	slti	s7,a0,1
	.align	1
.L125:
	lw	a1,1560(s9)
	lw	a0,732(s9)
	call	__mulsf3
	mv	s6,a0
	bne	s10,zero,.L128
	lw	a5,284(s9)
	bnec	a5,1,.L129
	lw	a5,152(s9)
	lw	a4,296(s9)
	lw	a3,324(s9)
	sub	a4,a5,a4
	ble	a4,a3,.L193
	lw	a4,292(s9)
	sub	a5,a5,a4
	lw	a4,328(s9)
	addi	a4,a4,1
	rem	a5,a5,a4
	bne	a5,zero,.L193
	lw	a5,288(s9)
	addi	a5,a5,-2
	andi	a5,a5,-3
	beq	a5,zero,.L193
	lw	s3,332(s9)
	lw	s2,336(s9)
	.align	1
.L193:
	lw	a5,0(s1)
	lw	a4,752(s9)
	add	a5,a5,a4
	sw	a5,0(s1)
	j	.L131
	.align	1
.L117:
	lw	s3,196(a0)
	lw	s2,188(a0)
	j	.L118
	.align	1
.L129:
	addi	a5,a5,-2
	andi	a5,a5,-3
	bne	a5,zero,.L193
	lw	s3,340(s9)
	lw	s2,344(s9)
	j	.L193
	.align	1
.L128:
	bnec	s10,2,.L131
	lw	a5,752(s9)
	blt	a5,zero,.L193
	.align	1
.L131:
	lbu	a5,148(s9)
	lw	s4,0(s1)
	bne	a5,zero,.L132
	lw	a4,152(s9)
	li	a5,1
	ble	a4,a5,.L203
	lbu	a4,745(s9)
	lw	a5,384(s9)
	beq	a4,zero,.L134
	.align	1
.L222:
	bge	a5,s4,.L138
	mv	a5,s4
	.align	1
.L138:
	sw	a5,0(s1)
	.align	1
.L136:
	lbu	a3,745(s9)
	lw	a5,372(s9)
	lw	a4,0(s1)
	beq	a3,zero,.L147
	.align	1
.L153:
	bge	a5,a4,.L155
	mv	a5,a4
	.align	1
.L155:
	sw	a5,0(s1)
	.align	1
.L203:
	mv	s5,s2
	mv	s4,s3
	j	.L133
	.align	1
.L134:
	beq	s8,zero,.L137
	addi	a5,a5,-2
	j	.L222
	.align	1
.L137:
	lw	a4,712(s9)
	li	a3,2
	bgtu	a4,a3,.L139
	addi	a4,a5,-2
	bge	a4,s4,.L140
	mv	a4,s4
	.align	1
.L140:
	addi	a5,a5,2
	.align	1
.L224:
	ble	a4,a5,.L146
	mv	a4,a5
	.align	1
.L146:
	sw	a4,0(s1)
	j	.L136
	.align	1
.L139:
	bnec	a4,3,.L142
	addi	a4,a5,-3
	bge	a4,s4,.L143
	mv	a4,s4
	.align	1
.L143:
	addi	a5,a5,3
	j	.L224
	.align	1
.L142:
	addi	a4,a5,-4
	bge	a4,s4,.L145
	mv	a4,s4
	.align	1
.L145:
	addi	a5,a5,6
	j	.L224
	.align	1
.L147:
	lw	a1,152(s9)
	lw	a2,204(s9)
	lw	a3,712(s9)
	blt	a1,a2,.L149
	beq	s7,zero,.L150
	.align	1
.L149:
	li	a2,1
	bgtu	a3,a2,.L151
	addi	a5,a5,-1
	j	.L153
	.align	1
.L151:
	bnec	a3,2,.L153
	addi	a5,a5,-2
	j	.L153
	.align	1
.L150:
	li	a2,29
	ble	a5,a2,.L198
	li	a2,34
	ble	a5,a2,.L199
	li	a2,39
	bgt	a5,a2,.L156
	li	s7,2
	.align	1
.L156:
	li	a2,1
	add	a5,s7,a5
	bgtu	a3,a2,.L157
	addi	a3,a5,-3
	bge	a3,a4,.L158
	mv	a3,a4
	.align	1
.L158:
	addi	a5,a5,2
	.align	1
.L228:
	mv	a4,a3
	ble	a3,a5,.L164
	mv	a4,a5
	.align	1
.L164:
	sw	a4,0(s1)
	j	.L203
	.align	1
.L198:
	li	s7,6
	j	.L156
	.align	1
.L199:
	li	s7,4
	j	.L156
	.align	1
.L157:
	bnec	a3,2,.L160
	addi	a3,a5,-4
	bge	a3,a4,.L161
	mv	a3,a4
	.align	1
.L161:
	addi	a5,a5,4
	j	.L228
	.align	1
.L160:
	addi	a3,a5,-2
	bge	a3,a4,.L163
	mv	a3,a4
	.align	1
.L163:
	addi	a5,a5,6
	j	.L228
	.align	1
.L132:
	bnec	a5,2,.L203
	lw	a5,152(s9)
	ble	a5,zero,.L203
	lw	a5,284(s9)
	lw	s7,384(s9)
	beq	a5,zero,.L165
	bnec	a5,3,.L166
	.align	1
.L165:
	lbu	a5,764(s9)
	lw	s8,712(s9)
	beq	a5,zero,.L167
	lw	a1,280(s9)
	lw	a0,232(s9)
	call	__gesf2
	blt	a0,zero,.L167
	li	a5,1
	bgtu	s8,a5,.L169
	lw	a5,372(s9)
	addi	s4,s7,-1
	addi	a4,a5,-1
	ble	s4,a4,.L170
	mv	s4,a4
	.align	1
.L170:
	addi	a5,a5,1
	addi	s5,s7,1
	bge	s5,a5,.L133
	.align	1
.L219:
	mv	s5,a5
	j	.L133
	.align	1
.L169:
	lw	a5,1116(s9)
	add	s4,s4,a5
	bnec	s8,2,.L172
	blt	s4,s7,.L203
	addi	s4,s7,-2
	addi	s5,s7,3
	.align	1
.L133:
	lw	a5,0(s1)
	bge	a5,s4,.L181
	mv	a5,s4
	.align	1
.L181:
	ble	a5,s5,.L182
	mv	a5,s5
	.align	1
.L182:
	bge	a5,s3,.L183
	mv	a5,s3
	.align	1
.L183:
	ble	a5,s2,.L184
	mv	a5,s2
	.align	1
.L184:
	sw	a5,0(s1)
	lw	a4,156(s9)
	lw	a3,204(s9)
	rem	a4,a4,a3
	bnec	a4,1,.L185
	lw	a4,780(s9)
	lw	a3,1116(s9)
	sub	a4,a4,a3
	bge	a5,a4,.L185
	sw	a4,0(s1)
	.align	1
.L185:
	lbu	a5,148(s9)
	bne	a5,zero,.L186
	lbu	a5,1048(s9)
	beq	a5,zero,.L186
	mv	a0,s6
	lw	a1,1768(s9)
	call	__ltsf2
	bge	a0,zero,.L186
	lw	a5,160(s9)
	sw	a5,0(s1)
	.align	1
.L186:
	lw	a5,156(s9)
	lw	a4,204(s9)
	rem	a5,a5,a4
	bne	a5,zero,.L189
	lui	t3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(t3)
	li	s11,2
	bgtu	a5,s11,.L189
	lui	s7,%hi(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LANCHOR0+308)
	addi	s7,s7,%lo(CDC_LOG_LEVEL_NAME)
	lui	t1,%hi(.LC30)
	lw	a1,8(s7)
	addi	s8,s8,%lo(.LANCHOR0+308)
	lui	s10,%hi(.LC29)
	addi	a0,t1,%lo(.LC30)
	li	a4,1821
	mv	a3,s8
	addi	a2,s10,%lo(.LC29)
	call	printk
	lw	a5,0(s1)
	addi	a4,s9,256
	addi	a3,s9,640
	sw	s4,0(sp)
	sw	a5,8(sp)
	sw	s5,4(sp)
	lw	a7,384(s9)
	lw	a5,72(a3)
	lw	a6,116(a4)
	lw	a3,112(a3)
	lw	a4,28(a4)
	lbu	a2,148(s9)
	lw	a1,152(s9)
	lui	a0,%hi(.LC53)
	addi	a0,a0,%lo(.LC53)
	call	PRINTK_FLOAT
	lui	s4,%hi(.LC32)
	addi	a0,s4,%lo(.LC32)
	call	printk
	lui	t3,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(t3)
	lui	t1,%hi(.LC30)
	bgtu	a5,s11,.L189
	lw	a1,8(s7)
	li	a4,1824
	mv	a3,s8
	addi	a0,t1,%lo(.LC30)
	addi	a2,s10,%lo(.LC29)
	call	printk
	lw	a7,0(s1)
	lw	a6,160(s9)
	sw	a7,-84(s0)
	sw	a6,-72(s0)
	lw	a0,1768(s9)
	call	__extendsfdf2
	lw	a2,204(s9)
	sw	a0,-80(s0)
	mv	a0,s6
	lw	s5,152(s9)
	sw	a2,-68(s0)
	sw	a1,-76(s0)
	call	__extendsfdf2
	lbu	a3,1048(s9)
	sw	a0,8(sp)
	lw	a7,-84(s0)
	lw	a6,-72(s0)
	lw	a4,-80(s0)
	lw	a5,-76(s0)
	lw	a2,-68(s0)
	lui	a0,%hi(.LC54)
	addi	a0,a0,%lo(.LC54)
	sw	a1,12(sp)
	mv	a1,s5
	sw	a3,0(sp)
	call	PRINTK_FLOAT
	addi	a0,s4,%lo(.LC32)
	call	printk
	.align	1
.L189:
	lw	a5,0(s1)
	bge	a5,s3,.L191
	mv	a5,s3
	.align	1
.L191:
	ble	a5,s2,.L192
	mv	a5,s2
	.align	1
.L192:
	lw	ra,108(sp)
	lw	s0,104(sp)
	sw	a5,0(s1)
	lw	s2,96(sp)
	lw	s1,100(sp)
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
	.align	1
.L172:
	blt	s4,s7,.L203
	.align	1
.L166:
	lw	a5,372(s9)
	addi	s4,s7,-3
	addi	a4,a5,-2
	bge	s4,a4,.L179
	mv	s4,a4
	.align	1
.L179:
	addi	a5,a5,2
	addi	s5,s7,3
	j	.L220
	.align	1
.L167:
	bne	s8,zero,.L175
	addi	s4,s7,-1
	addi	s5,s7,2
	j	.L133
	.align	1
.L175:
	addi	s5,s7,3
	addi	s4,s7,-2
	beqc	s8,1,.L133
	lw	a5,372(s9)
	addi	s4,s7,-3
	addi	a4,a5,-2
	bge	s4,a4,.L177
	mv	s4,a4
	.align	1
.L177:
	addi	a5,a5,2
	.align	1
.L220:
	ble	s5,a5,.L133
	j	.L219
	.size	rEncoderConfigVbr.constprop.0, .-rEncoderConfigVbr.constprop.0
	.section	.rodata.str1.4
	.align	2
.LC55:
	.string	"\t\017\031#(\377\377\377\377\377\377\377"
	.text
	.align	1
	.globl	setClassfiyParaDefaultVal
	.type	setClassfiyParaDefaultVal, @function
setClassfiyParaDefaultVal:
	addi	sp,sp,-64
	sw	ra,60(sp)
	sw	s0,56(sp)
	sw	s1,52(sp)
	addi	s0,sp,64
	lui	a1,%hi(.LC55)
	mv	s1,a0
	li	a2,12
	addi	a1,a1,%lo(.LC55)
	addi	a0,s0,-52
	call	memcpy
	lui	a1,%hi(.LANCHOR0+328)
	li	a2,24
	addi	a1,a1,%lo(.LANCHOR0+328)
	addi	a0,s0,-40
	call	memcpy
	addi	a1,s0,-52
	li	a2,12
	addi	a0,s1,1420
	sw	zero,1696(s1)
	sw	zero,1700(s1)
	call	memcpy
	addi	a1,s0,-52
	li	a2,12
	addi	a0,s1,1432
	call	memcpy
	addi	a1,s0,-40
	addi	a0,s1,1704
	li	a2,24
	call	memcpy
	lw	ra,60(sp)
	lw	s0,56(sp)
	lw	s1,52(sp)
	addi	sp,sp,64
	jr	ra
	.size	setClassfiyParaDefaultVal, .-setClassfiyParaDefaultVal
	.align	1
	.globl	UpdateMvStInfo
	.type	UpdateMvStInfo, @function
UpdateMvStInfo:
	addi	sp,sp,-16
	sw	s0,12(sp)
	addi	s0,sp,16
	lw	a5,0(a3)
	lw	a3,4(a3)
	srai	a6,a5,31
	srai	a7,a3,31
	xor	a5,a6,a5
	xor	a3,a7,a3
	sub	a3,a3,a7
	sub	a5,a5,a6
	bge	a5,a3,.L232
	mv	a5,a3
	.align	1
.L232:
	li	a3,0
	.align	1
.L233:
	slli	a6,a3,2
	blt	a3,a2,.L235
	.align	1
.L234:
	add	a0,a0,a6
	lw	a5,0(a0)
	lea.d	a4,a5,a4
	sw	a4,0(a0)
	lw	s0,12(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L235:
	add	a7,a1,a6
	lw	a7,0(a7)
	bge	a7,a5,.L234
	addi	a3,a3,1
	j	.L233
	.size	UpdateMvStInfo, .-UpdateMvStInfo
	.section	.rodata.str1.4
	.align	2
.LC56:
	.string	"%s: %s <%s:%u>: \033[40;31mp_enc->ctu_info_output_addr_vir Palloc failed\033[0m\n"
	.text
	.align	1
	.globl	LoadQpMadSseInfo
	.type	LoadQpMadSseInfo, @function
LoadQpMadSseInfo:
	addi	sp,sp,-32
	sw	s0,24(sp)
	sw	s1,20(sp)
	sw	ra,28(sp)
	sw	s2,16(sp)
	sw	s3,12(sp)
	sw	s4,8(sp)
	addi	s0,sp,32
	lw	a5,776(a0)
	lw	s2,4(a0)
	mv	s1,a0
	bne	a5,zero,.L238
	addi	a4,a0,128
	lw	a1,4(a4)
	li	a5,268435456
	addi	a1,a1,127
	addi	a5,a5,-8
	srli	a1,a1,4
	and	a1,a1,a5
	lw	a5,12(a4)
	li	s3,6
	mul	a1,a1,a5
	lw	a2,52(a0)
	lw	a3,56(a0)
	mul	a1,a1,s3
	sw	a1,768(a0)
	mv	a0,s2
	call	__EncAdapterMemPalloc
	sw	a0,776(s1)
	mv	a1,a0
	bne	a0,zero,.L239
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	bgtu	a5,s3,.L237
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+352)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC56)
	lw	a1,24(a5)
	li	a4,1328
	addi	a3,a3,%lo(.LANCHOR0+352)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC56)
	call	printk
	.align	1
.L237:
	lw	ra,28(sp)
	lw	s0,24(sp)
	lw	s1,20(sp)
	lw	s2,16(sp)
	lw	s3,12(sp)
	lw	s4,8(sp)
	addi	sp,sp,32
	jr	ra
	.align	1
.L239:
	lw	a2,768(s1)
	mv	a0,s2
	call	__EncAdapterMemFlushCache
	lw	a1,776(s1)
	mv	a0,s2
	call	__EncAdapterMemGetPhysicAddress
	srli	a0,a0,8
	sw	a0,772(s1)
	.align	1
.L238:
	lw	a5,128(s1)
	addi	s1,s1,768
	lw	a4,4(s1)
	mv	a0,s2
	sw	a4,60(a5)
	lw	a2,0(s1)
	lw	a1,8(s1)
	call	__EncAdapterMemFlushCache
	j	.L237
	.size	LoadQpMadSseInfo, .-LoadQpMadSseInfo
	.section	.srodata.cst4
	.align	2
.LC57:
	.word	1056964608
	.align	2
.LC58:
	.word	1065353216
	.align	2
.LC59:
	.word	1077936128
	.align	2
.LC60:
	.word	1132462080
	.align	2
.LC61:
	.word	1088421888
	.align	2
.LC62:
	.word	1077097267
	.align	2
.LC63:
	.word	1084227584
	.align	2
.LC64:
	.word	1036831949
	.align	2
.LC65:
	.word	1106247680
	.text
	.align	1
	.globl	clipVbrOptParamRange
	.type	clipVbrOptParamRange, @function
clipVbrOptParamRange:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	s1,52(sp)
	sw	ra,60(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	sw	s11,12(sp)
	addi	s0,sp,64
	addi	a5,a0,128
	lw	a3,56(a5)
	lw	a4,52(a5)
	addi	a5,a0,1024
	lw	a2,56(a5)
	mv	s1,a0
	snez	a2,a2
	sw	a2,56(a5)
	lw	a2,60(a5)
	snez	a2,a2
	sw	a2,60(a5)
	lw	a2,64(a5)
	snez	a2,a2
	sw	a2,64(a5)
	lw	a5,16(a5)
	bgt	a5,zero,.L243
	li	a5,1
	.align	1
.L243:
	li	a2,4096
	blt	a5,a2,.L244
	addi	a5,a2,-1
	.align	1
.L244:
	sw	a5,1040(s1)
	lw	a5,1044(s1)
	bgt	a5,zero,.L245
	li	a5,1
	.align	1
.L245:
	li	a2,10
	ble	a5,a2,.L246
	li	a5,10
	.align	1
.L246:
	sw	a5,1044(s1)
	lw	a5,1096(s1)
	bgt	a5,zero,.L247
	li	a5,1
	.align	1
.L247:
	li	a2,16
	ble	a5,a2,.L248
	li	a5,16
	.align	1
.L248:
	sw	a5,1096(s1)
	lw	a5,1100(s1)
	bgt	a5,zero,.L249
	li	a5,1
	.align	1
.L249:
	li	a2,16
	ble	a5,a2,.L250
	li	a5,16
	.align	1
.L250:
	sw	a5,1100(s1)
	lw	a5,1104(s1)
	bge	a5,a3,.L251
	mv	a5,a3
	.align	1
.L251:
	ble	a5,a4,.L252
	mv	a5,a4
	.align	1
.L252:
	sw	a5,1104(s1)
	lw	a5,1108(s1)
	bge	a5,a3,.L253
	mv	a5,a3
	.align	1
.L253:
	ble	a5,a4,.L254
	mv	a5,a4
	.align	1
.L254:
	sw	a5,1108(s1)
	lw	a5,1112(s1)
	bgt	a5,zero,.L255
	li	a5,1
	.align	1
.L255:
	li	a4,8
	ble	a5,a4,.L256
	li	a5,8
	.align	1
.L256:
	sw	a5,1112(s1)
	lw	a5,1116(s1)
	bgt	a5,zero,.L257
	li	a5,1
	.align	1
.L257:
	li	a4,15
	ble	a5,a4,.L258
	li	a5,15
	.align	1
.L258:
	sw	a5,1116(s1)
	lw	a5,1120(s1)
	bgt	a5,zero,.L259
	li	a5,1
	.align	1
.L259:
	li	a4,7
	ble	a5,a4,.L260
	li	a5,7
	.align	1
.L260:
	sw	a5,1120(s1)
	lw	a5,1156(s1)
	bgt	a5,zero,.L261
	li	a5,1
	.align	1
.L261:
	li	a4,1024
	ble	a5,a4,.L262
	li	a5,1024
	.align	1
.L262:
	sw	a5,1156(s1)
	lw	a5,1160(s1)
	bgt	a5,zero,.L263
	li	a5,1
	.align	1
.L263:
	li	a4,16
	ble	a5,a4,.L264
	li	a5,16
	.align	1
.L264:
	addi	a4,s1,1124
	addi	a3,s1,1156
	li	a2,128
	sw	a5,1160(s1)
	.align	1
.L267:
	lw	a5,0(a4)
	bge	a5,zero,.L265
	li	a5,0
	.align	1
.L265:
	ble	a5,a2,.L266
	li	a5,128
	.align	1
.L266:
	sw	a5,0(a4)
	addi	a4,a4,4
	bne	a4,a3,.L267
	addi	a2,s1,1176
	mv	a0,zero
	lui	s3,%hi(.LC57)
	lui	s5,%hi(.LC58)
	lw	a1,%lo(.LC57)(s3)
	call	clipFloatVal
	addi	a2,s1,1180
	mv	a0,zero
	lw	s8,%lo(.LC58)(s5)
	mv	a1,s8
	call	clipFloatVal
	lui	s4,%hi(.LC59)
	lw	s2,%lo(.LC59)(s4)
	addi	a2,s1,1184
	mv	a1,s2
	mv	a0,zero
	call	clipFloatVal
	mv	a1,s2
	addi	a2,s1,1192
	mv	a0,zero
	call	clipFloatVal
	mv	a1,s2
	addi	a2,s1,1200
	mv	a0,zero
	call	clipFloatVal
	mv	a1,s2
	addi	a2,s1,1208
	mv	a0,zero
	call	clipFloatVal
	mv	a1,s2
	addi	a2,s1,1188
	mv	a0,zero
	call	clipFloatVal
	mv	a1,s2
	addi	a2,s1,1196
	mv	a0,zero
	call	clipFloatVal
	mv	a1,s2
	addi	a2,s1,1204
	mv	a0,zero
	call	clipFloatVal
	mv	a1,s2
	addi	a2,s1,1212
	mv	a0,zero
	call	clipFloatVal
	lui	a5,%hi(.LC60)
	lw	s10,%lo(.LC60)(a5)
	addi	s9,s1,64
	lui	a5,%hi(.LC61)
	mv	s6,s1
	mv	s2,s5
	lw	s11,%lo(.LC61)(a5)
	.align	1
.L268:
	mv	s5,s6
	li	s7,0
	.align	1
.L269:
	addi	a2,s5,1216
	mv	a1,s10
	mv	a0,zero
	call	clipFloatVal
	addi	a2,s5,1280
	mv	a1,s8
	mv	a0,zero
	call	clipFloatVal
	addi	a2,s5,1344
	mv	a1,s11
	mv	a0,zero
	addi	s7,s7,1
	addi	s5,s5,4
	call	clipFloatVal
	bnec	s7,8,.L269
	addi	s6,s6,32
	bne	s6,s9,.L268
	addi	a5,s1,128
	lw	a4,36(a5)
	li	a3,1
	sgt	a4,a4,zero
	sw	a4,36(a5)
	addi	a4,s1,1152
	sw	a3,16(a4)
	lw	a4,20(a4)
	lw	a5,76(a5)
	addi	a5,a5,-1
	bgt	a4,zero,.L271
	li	a4,1
	.align	1
.L271:
	ble	a5,a4,.L272
	mv	a5,a4
	.align	1
.L272:
	sw	a5,1172(s1)
	lbu	a5,1048(s1)
	li	a4,106496
	snez	a5,a5
	sb	a5,1048(s1)
	lbu	a5,1060(s1)
	addi	a4,a4,-1639
	snez	a5,a5
	sb	a5,1060(s1)
	lw	a5,1052(s1)
	bgeu	a5,a4,.L273
	mv	a5,a4
	.align	1
.L273:
	li	a4,104857600
	bleu	a5,a4,.L274
	li	a5,104857600
	.align	1
.L274:
	sw	a5,1052(s1)
	lw	a5,1056(s1)
	li	a4,10
	bgeu	a5,a4,.L275
	li	a5,10
	.align	1
.L275:
	li	a4,120
	bleu	a5,a4,.L276
	li	a5,120
	.align	1
.L276:
	addi	a2,s1,1560
	mv	a0,zero
	sw	a5,1056(s1)
	lui	a5,%hi(.LC62)
	lw	a1,%lo(.LC62)(a5)
	call	clipFloatVal
	addi	a2,s1,1564
	mv	a0,zero
	lw	a1,%lo(.LC59)(s4)
	call	clipFloatVal
	addi	a2,s1,1568
	lui	a1,%hi(.LC59)
	mv	a0,zero
	lw	a1,%lo(.LC59)(a1)
	call	clipFloatVal
	lw	a5,1556(s1)
	bgt	a5,zero,.L277
	li	a5,1
	.align	1
.L277:
	li	a4,8
	ble	a5,a4,.L278
	li	a5,8
	.align	1
.L278:
	addi	s5,s1,1572
	li	s6,0
	lw	s7,%lo(.LC59)(s4)
	sw	a5,1556(s1)
	lw	s4,%lo(.LC58)(s2)
	.align	1
.L279:
	mv	a2,s5
	mv	a1,s7
	mv	a0,zero
	call	clipFloatVal
	addi	a2,s5,32
	mv	a1,s4
	mv	a0,zero
	call	clipFloatVal
	lw	a5,1556(s1)
	addi	s6,s6,1
	addi	s5,s5,4
	blt	s6,a5,.L279
	lbu	a5,1636(s1)
	li	a4,20
	snez	a5,a5
	sb	a5,1636(s1)
	lbu	a5,1637(s1)
	andi	a3,a5,0xff
	bgeu	a3,a4,.L280
	li	a5,20
	.align	1
.L280:
	andi	a3,a5,0xff
	li	a4,51
	bleu	a3,a4,.L281
	li	a5,51
	.align	1
.L281:
	sb	a5,1637(s1)
	lbu	a5,1638(s1)
	li	a4,2
	andi	a3,a5,0xff
	bleu	a3,a4,.L282
	li	a5,2
	.align	1
.L282:
	sb	a5,1638(s1)
	lhu	a5,1640(s1)
	li	a4,4
	bfoz	a3,a5,15,0
	bgeu	a3,a4,.L283
	li	a5,4
	.align	1
.L283:
	bfoz	a3,a5,15,0
	li	a4,512
	bleu	a3,a4,.L284
	li	a5,512
	.align	1
.L284:
	sh	a5,1640(s1)
	lhu	a5,1642(s1)
	bfoz	a4,a5,15,0
	bne	a4,zero,.L285
	li	a5,1
	.align	1
.L285:
	bfoz	a3,a5,15,0
	li	a4,1023
	bleu	a3,a4,.L286
	li	a5,1023
	.align	1
.L286:
	sh	a5,1642(s1)
	lui	a5,%hi(.LC63)
	lw	a1,%lo(.LC63)(a5)
	addi	a2,s1,1644
	lui	a5,%hi(.LC64)
	lw	a0,%lo(.LC64)(a5)
	call	clipFloatVal
	lui	a0,%hi(.LC63)
	addi	a2,s1,1648
	lw	a1,%lo(.LC63)(a0)
	lui	a0,%hi(.LC64)
	lw	a0,%lo(.LC64)(a0)
	call	clipFloatVal
	addi	a5,s1,128
	addi	a2,s1,1024
	lw	a3,52(a5)
	lw	a4,56(a5)
	lw	a5,44(a2)
	snez	a5,a5
	sw	a5,44(a2)
	lw	a5,1164(s1)
	bge	a5,zero,.L287
	li	a5,0
	.align	1
.L287:
	li	a2,10
	ble	a5,a2,.L288
	li	a5,10
	.align	1
.L288:
	sw	a5,1164(s1)
	lw	a5,820(s1)
	bgeu	a5,a3,.L289
	mv	a5,a3
	.align	1
.L289:
	bleu	a5,a4,.L290
	mv	a5,a4
	.align	1
.L290:
	sw	a5,820(s1)
	addi	a5,s1,1408
	mv	a2,a5
	mv	a0,zero
	lw	a1,%lo(.LC57)(s3)
	mv	s3,a5
	call	clipFloatVal
	lui	a0,%hi(.LC57)
	lw	a1,%lo(.LC57)(a0)
	addi	a2,s1,1412
	mv	a0,zero
	call	clipFloatVal
	lui	a5,%hi(.LC65)
	addi	a2,s1,1416
	lw	a1,%lo(.LC65)(a5)
	lw	a0,%lo(.LC58)(s2)
	call	clipFloatVal
	addi	a4,s1,1024
	lw	a5,40(a4)
	li	a3,2
	snez	a5,a5
	sw	a5,40(a4)
	lw	a5,204(s1)
	lw	a4,36(s3)
	addi	a5,a5,-1
	bgeu	a4,a3,.L291
	li	a4,2
	.align	1
.L291:
	bleu	a4,a5,.L292
	mv	a4,a5
	.align	1
.L292:
	sw	a4,1444(s1)
	lw	a4,1448(s1)
	bne	a4,zero,.L293
	li	a4,1
	.align	1
.L293:
	bleu	a4,a5,.L294
	mv	a4,a5
	.align	1
.L294:
	sw	a4,1448(s1)
	lw	a4,1452(s1)
	li	a3,2
	bleu	a4,a3,.L295
	li	a4,2
	.align	1
.L295:
	sw	a4,1452(s1)
	lw	a4,1464(s1)
	li	a3,-10
	bge	a4,a3,.L296
	li	a4,-10
	.align	1
.L296:
	li	a3,10
	ble	a4,a3,.L297
	li	a4,10
	.align	1
.L297:
	sw	a4,1464(s1)
	lw	a4,1456(s1)
	bne	a4,zero,.L298
	li	a4,1
	.align	1
.L298:
	bleu	a4,a5,.L299
	mv	a4,a5
	.align	1
.L299:
	sw	a4,1456(s1)
	lw	a5,1460(s1)
	lw	a4,184(s1)
	bgeu	a5,a4,.L300
	mv	a5,a4
	.align	1
.L300:
	lw	a4,180(s1)
	bleu	a5,a4,.L301
	mv	a5,a4
	.align	1
.L301:
	sw	a5,1460(s1)
	addi	a2,s1,1468
	lui	a5,%hi(.LC59)
	mv	a0,zero
	lw	a1,%lo(.LC59)(a5)
	call	clipFloatVal
	lw	a5,1076(s1)
	addi	s2,s1,1524
	snez	a5,a5
	sw	a5,1076(s1)
	addi	s3,s1,1556
	lui	a5,%hi(.LC58)
	li	s5,-10
	li	s6,10
	lw	s4,%lo(.LC58)(a5)
	.align	1
.L304:
	mv	a2,s2
	mv	a1,s4
	mv	a0,zero
	call	clipFloatVal
	lw	a5,-48(s2)
	bge	a5,s5,.L302
	li	a5,-10
	.align	1
.L302:
	ble	a5,s6,.L303
	li	a5,10
	.align	1
.L303:
	sw	a5,-48(s2)
	addi	s2,s2,4
	bne	s2,s3,.L304
	lw	a4,204(s1)
	addi	a5,s1,1508
	addi	a4,a4,-1
	bltu	a5,a4,.L306
	mv	a5,a4
	.align	1
.L306:
	addi	a3,s1,1408
	sw	a5,100(a3)
	sw	a5,104(a3)
	sw	a5,108(a3)
	sw	a5,112(a3)
	lw	a5,64(a3)
	bne	a5,zero,.L307
	li	a5,1
	.align	1
.L307:
	bleu	a5,a4,.L308
	mv	a5,a4
	.align	1
.L308:
	sw	a5,1472(s1)
	lw	a5,1072(s1)
	addi	a1,s1,1431
	snez	a5,a5
	sw	a5,1072(s1)
	addi	a5,s1,1420
	mv	a4,a5
	.align	1
.L311:
	lbu	a2,0(a4)
	lbu	a3,1(a4)
	andi	a0,a2,0xff
	andi	a6,a3,0xff
	bgeu	a6,a0,.L309
	mv	a3,a2
	.align	1
.L309:
	lbu	a2,12(a4)
	sb	a3,1(a4)
	lbu	a3,13(a4)
	andi	a0,a2,0xff
	andi	a6,a3,0xff
	bgeu	a6,a0,.L310
	mv	a3,a2
	.align	1
.L310:
	sb	a3,13(a4)
	addi	a4,a4,1
	bne	a1,a4,.L311
	lbu	a4,1652(s1)
	li	a3,4
	snez	a4,a4
	sb	a4,1652(s1)
	lbu	a4,1653(s1)
	andi	a2,a4,0xff
	bleu	a2,a3,.L312
	li	a4,4
	.align	1
.L312:
	sb	a4,1653(s1)
	lw	a4,1656(s1)
	li	a3,-6
	snez	a4,a4
	sw	a4,1656(s1)
	lw	a4,1660(s1)
	bge	a4,a3,.L313
	li	a4,-6
	.align	1
.L313:
	li	a3,10
	ble	a4,a3,.L314
	li	a4,10
	.align	1
.L314:
	sw	a4,1660(s1)
	lw	a4,1664(s1)
	li	a3,50
	bleu	a4,a3,.L315
	li	a4,50
	.align	1
.L315:
	sw	a4,1664(s1)
	lbu	a4,1668(s1)
	snez	a4,a4
	sb	a4,1668(s1)
	lw	a4,1676(s1)
	bge	a4,zero,.L316
	li	a4,0
	.align	1
.L316:
	li	a3,5
	ble	a4,a3,.L317
	li	a4,5
	.align	1
.L317:
	sw	a4,1676(s1)
	lw	a4,1680(s1)
	bge	a4,zero,.L318
	li	a4,0
	.align	1
.L318:
	li	a3,10
	ble	a4,a3,.L319
	li	a4,10
	.align	1
.L319:
	sw	a4,1680(s1)
	lw	a4,1684(s1)
	bge	a4,zero,.L320
	li	a4,0
	.align	1
.L320:
	li	a3,200
	ble	a4,a3,.L321
	li	a4,200
	.align	1
.L321:
	sw	a4,1684(s1)
	lbu	a4,1669(s1)
	li	a3,3
	andi	a2,a4,0xff
	bleu	a2,a3,.L322
	li	a4,3
	.align	1
.L322:
	sb	a4,1669(s1)
	lbu	a4,1692(s1)
	li	a3,100
	snez	a4,a4
	sb	a4,1692(s1)
	lw	a4,1688(s1)
	bge	a4,a3,.L323
	li	a4,100
	.align	1
.L323:
	li	a3,300
	ble	a4,a3,.L324
	li	a4,300
	.align	1
.L324:
	sw	a4,1688(s1)
	lbu	a4,1693(s1)
	li	a3,51
	andi	a2,a4,0xff
	bleu	a2,a3,.L325
	li	a4,51
	.align	1
.L325:
	sb	a4,1693(s1)
	lbu	a4,1694(s1)
	li	a3,51
	andi	a2,a4,0xff
	bleu	a2,a3,.L326
	li	a4,51
	.align	1
.L326:
	sb	a4,1694(s1)
	lbu	a4,1695(s1)
	li	a3,100
	andi	a2,a4,0xff
	bleu	a2,a3,.L327
	li	a4,100
	.align	1
.L327:
	sb	a4,1695(s1)
	lw	a4,1696(s1)
	li	a3,2
	bleu	a4,a3,.L328
	li	a4,2
	.align	1
.L328:
	sw	a4,1696(s1)
	lw	a4,1700(s1)
	li	a3,1
	snez	a4,a4
	sw	a4,1700(s1)
	li	a1,6
	addi	s1,s1,1704
	li	a0,-7
	li	a6,7
	.align	1
.L334:
	lbu	a2,0(a5)
	lbu	a4,1(a5)
	andi	a7,a2,0xff
	andi	t1,a4,0xff
	bgeu	t1,a7,.L329
	mv	a4,a2
	.align	1
.L329:
	lbu	a2,12(a5)
	sb	a4,1(a5)
	lbu	a4,13(a5)
	andi	a7,a2,0xff
	andi	t1,a4,0xff
	bgeu	t1,a7,.L330
	mv	a4,a2
	.align	1
.L330:
	sb	a4,13(a5)
	bgt	a3,a1,.L331
	lw	a4,0(s1)
	bge	a4,a0,.L332
	li	a4,-7
	.align	1
.L332:
	ble	a4,a6,.L333
	li	a4,7
	.align	1
.L333:
	sw	a4,0(s1)
	.align	1
.L331:
	addi	a3,a3,1
	addi	a5,a5,1
	addi	s1,s1,4
	bnec	a3,12,.L334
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
	lw	s11,12(sp)
	addi	sp,sp,64
	jr	ra
	.size	clipVbrOptParamRange, .-clipVbrOptParamRange
	.section	.rodata.str1.4
	.align	2
.LC66:
	.string	"idx = %d, actBits = %d\n"
	.globl	__floatunsisf
	.globl	__gtdf2
	.align	2
.LC73:
	.string	"actBits=%d,BitRateExceedNum[0]=%d, BitRateExceedNum[1]=%d\n"
	.align	2
.LC74:
	.string	"sumBit=%d,InstantaneousBitRate=%3.2f\n"
	.section	.srodata.cst4
	.align	2
.LC67:
	.word	981467136
	.align	2
.LC68:
	.word	1040187392
	.section	.srodata.cst8
	.align	3
.LC69:
	.word	0
	.word	1062207488
	.align	3
.LC70:
	.word	858993459
	.word	1072902963
	.align	3
.LC71:
	.word	0
	.word	1073217536
	.section	.srodata.cst4
	.align	2
.LC72:
	.word	1135738880
	.text
	.align	1
	.globl	CalcRealInsBitRate
	.type	CalcRealInsBitRate, @function
CalcRealInsBitRate:
	addi	sp,sp,-64
	sw	s0,56(sp)
	sw	ra,60(sp)
	sw	s1,52(sp)
	sw	s2,48(sp)
	sw	s3,44(sp)
	sw	s4,40(sp)
	sw	s5,36(sp)
	sw	s6,32(sp)
	sw	s7,28(sp)
	sw	s8,24(sp)
	sw	s9,20(sp)
	sw	s10,16(sp)
	sw	s11,12(sp)
	addi	s0,sp,64
	mv	a3,zero
	lw	a4,152(a0)
	sw	a3,1768(a0)
	beq	a4,zero,.L343
	.align	1
.L347:
	addi	a5,a0,384
	lw	a4,80(a5)
	li	s5,20
	mul	a4,s5,a4
	lw	s5,64(a5)
	add	s5,s5,a4
	lw	a4,220(a0)
	slli	a4,a4,3
	sw	a4,12(s5)
	lw	a5,80(a5)
	lw	a4,1056(a0)
	addi	a5,a5,1
	bgeu	a5,a4,.L360
	.align	1
.L344:
	sw	a5,464(a0)
	lw	a5,152(a0)
	addi	a4,a4,-1
	bgeu	a5,a4,.L361
	.align	1
.L342:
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
	lw	s11,12(sp)
	addi	sp,sp,64
	jr	ra
	.align	1
.L343:
	lw	a5,448(a0)
	sw	zero,464(a0)
	addi	a5,a5,12
	.align	1
.L345:
	lw	a3,1056(a0)
	bleu	a3,a4,.L347
	sw	zero,0(a5)
	addi	a4,a4,1
	addi	a5,a5,20
	j	.L345
	.align	1
.L360:
	li	a5,0
	j	.L344
	.align	1
.L351:
	li	s4,20
	mul	s4,s2,s4
	lw	a5,448(s1)
	add	a5,a5,s4
	lw	a5,12(a5)
	add	s3,s3,a5
	li	a5,2
	bgtu	s7,a5,.L350
	lw	a1,8(s9)
	lui	a0,%hi(.LC30)
	li	a4,2002
	mv	a3,s8
	addi	a2,s11,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lw	a5,448(s1)
	lui	a0,%hi(.LC66)
	add	s4,a5,s4
	lw	a2,12(s4)
	addi	a0,a0,%lo(.LC66)
	mv	a1,s2
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L350:
	addi	s2,s2,1
	.align	1
.L348:
	lw	s4,1056(s1)
	lw	s7,%lo(CDC_GLOBAL_LOG_LEVEL)(s10)
	bgtu	s4,s2,.L351
	mv	a0,s3
	call	__floatunsisf
	mv	s8,a0
	mv	a0,s4
	call	__floatunsisf
	mv	s2,a0
	lw	a0,212(s1)
	li	a5,1000
	div	a0,a0,a5
	lui	s4,%hi(.LC67)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	mv	a1,a0
	mv	a0,s8
	call	__divsf3
	lw	a1,%lo(.LC67)(s4)
	call	__mulsf3
	lw	a1,%lo(.LC67)(s4)
	call	__mulsf3
	lui	a5,%hi(.LC68)
	mv	s2,a0
	mv	a0,s8
	lw	a1,%lo(.LC68)(a5)
	call	__mulsf3
	lw	a1,%lo(.LC67)(s4)
	call	__mulsf3
	mv	a1,s2
	sw	a0,1784(s1)
	lw	s4,1780(s1)
	mv	a0,s4
	sw	s2,1768(s1)
	call	__gtsf2
	bgt	a0,zero,.L352
	mv	s4,s2
	.align	1
.L352:
	mv	a0,s2
	sw	s4,1780(s1)
	call	__extendsfdf2
	mv	s8,a0
	lw	a0,208(s1)
	lui	s2,%hi(.LC69)
	mv	s9,a1
	call	__floatsisf
	call	__extendsfdf2
	lw	a2,%lo(.LC69)(s2)
	lw	a3,%lo(.LC69+4)(s2)
	call	__muldf3
	lw	a2,%lo(.LC69)(s2)
	lw	a3,%lo(.LC69+4)(s2)
	call	__muldf3
	lui	a5,%hi(.LC70)
	lw	a2,%lo(.LC70)(a5)
	lw	a3,%lo(.LC70+4)(a5)
	mv	s10,a0
	mv	s11,a1
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s9
	call	__gtdf2
	ble	a0,zero,.L354
	lw	a5,1736(s1)
	addi	a5,a5,1
	sw	a5,1736(s1)
	.align	1
.L354:
	lui	a5,%hi(.LC71)
	lw	a2,%lo(.LC71)(a5)
	lw	a3,%lo(.LC71+4)(a5)
	mv	a0,s10
	mv	a1,s11
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s9
	call	__gtdf2
	ble	a0,zero,.L356
	lw	a5,1740(s1)
	addi	a5,a5,1
	sw	a5,1740(s1)
	.align	1
.L356:
	lw	a4,152(s1)
	li	a5,395
	bne	a4,a5,.L358
	lw	a0,1736(s1)
	lui	s2,%hi(.LC72)
	call	__floatunsisf
	lw	a1,%lo(.LC72)(s2)
	call	__divsf3
	sw	a0,1772(s1)
	lw	a0,1740(s1)
	call	__floatunsisf
	lw	a1,%lo(.LC72)(s2)
	call	__divsf3
	sw	a0,1776(s1)
	.align	1
.L358:
	li	s9,2
	bgtu	s7,s9,.L342
	lui	s2,%hi(CDC_LOG_LEVEL_NAME)
	lui	s4,%hi(.LANCHOR0+372)
	addi	s2,s2,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s2)
	addi	s4,s4,%lo(.LANCHOR0+372)
	lui	s8,%hi(.LC29)
	lui	s7,%hi(.LC30)
	li	a4,2019
	mv	a3,s4
	addi	a2,s8,%lo(.LC29)
	addi	a0,s7,%lo(.LC30)
	call	printk
	lw	a1,12(s5)
	lw	a3,1740(s1)
	lw	a2,1736(s1)
	lui	a0,%hi(.LC73)
	addi	a0,a0,%lo(.LC73)
	call	PRINTK_FLOAT
	lui	s5,%hi(.LC32)
	addi	a0,s5,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s6)
	bgtu	a5,s9,.L342
	lw	a1,8(s2)
	li	a4,2020
	mv	a3,s4
	addi	a2,s8,%lo(.LC29)
	addi	a0,s7,%lo(.LC30)
	call	printk
	lw	a0,1768(s1)
	call	__extendsfdf2
	mv	a2,a0
	lui	a0,%hi(.LC74)
	mv	a3,a1
	addi	a0,a0,%lo(.LC74)
	mv	a1,s3
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC32)
	call	printk
	j	.L342
	.align	1
.L361:
	lui	s10,%hi(CDC_GLOBAL_LOG_LEVEL)
	lui	s8,%hi(.LANCHOR0+372)
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	mv	s1,a0
	li	s2,0
	li	s3,0
	mv	s6,s10
	addi	s8,s8,%lo(.LANCHOR0+372)
	addi	s9,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	s11,%hi(.LC29)
	j	.L348
	.size	CalcRealInsBitRate, .-CalcRealInsBitRate
	.globl	__subdf3
	.section	.rodata.str1.4
	.align	2
.LC86:
	.string	"tmpRate = %3.2f, max_instaneousBR = %3.2f, peroid_instaneousBR= %d\n"
	.align	2
.LC87:
	.string	"instaneousBR->ExceedTarBrRatio = %3.2f, instaneousBR->SmallTarBrRatio = %3.2f, instaneousBR->recodeExceedTarBrRatio = %3.2f\n"
	.globl	__floatunsidf
	.globl	__fixunsdfsi
	.align	2
.LC94:
	.string	"bitRate:%d, maxKeyItl:%d, frameRate:%d, idrPerByte:%d, IFrameSizeTh:%d"
	.section	.srodata.cst8
	.align	3
.LC75:
	.word	0
	.word	1075052544
	.section	.srodata.cst4
	.align	2
.LC76:
	.word	981467136
	.align	2
.LC77:
	.word	1060320051
	.align	2
.LC78:
	.word	1065353216
	.align	2
.LC79:
	.word	1067030938
	.section	.srodata.cst8
	.align	3
.LC80:
	.word	-858993459
	.word	1072483532
	.align	3
.LC81:
	.word	858993459
	.word	1073427251
	.section	.srodata.cst4
	.align	2
.LC82:
	.word	1063675494
	.align	2
.LC83:
	.word	1075838976
	.align	2
.LC84:
	.word	1067869799
	.section	.srodata.cst8
	.align	3
.LC85:
	.word	-1717986918
	.word	1069128089
	.section	.srodata.cst4
	.align	2
.LC88:
	.word	1051931443
	.align	2
.LC89:
	.word	1041865114
	.align	2
.LC90:
	.word	1092616192
	.align	2
.LC91:
	.word	1056964608
	.align	2
.LC92:
	.word	1071225242
	.section	.srodata.cst8
	.align	3
.LC93:
	.word	1717986918
	.word	1072064102
	.text
	.align	1
	.globl	VbrOptSetDefault
	.type	VbrOptSetDefault, @function
VbrOptSetDefault:
	addi	sp,sp,-176
	sw	ra,172(sp)
	sw	s0,168(sp)
	sw	s1,164(sp)
	addi	s0,sp,176
	sw	s2,160(sp)
	sw	s3,156(sp)
	sw	s4,152(sp)
	sw	s6,144(sp)
	sw	s5,148(sp)
	sw	s7,140(sp)
	sw	s8,136(sp)
	sw	s9,132(sp)
	sw	s10,128(sp)
	sw	s11,124(sp)
	lui	s2,%hi(.LANCHOR0)
	mv	s1,a0
	addi	s3,s2,%lo(.LANCHOR0)
	call	setVbrOptKeyParamDefaultVal
	addi	a1,s3,392
	li	a2,32
	addi	a0,s0,-144
	call	memcpy
	li	a2,32
	addi	a1,s3,424
	addi	a0,s0,-112
	call	memcpy
	lw	s3,208(s1)
	lui	s4,%hi(.LC76)
	mv	a0,s3
	call	__floatsisf
	lw	a1,%lo(.LC76)(s4)
	call	__mulsf3
	lw	a1,%lo(.LC76)(s4)
	call	__mulsf3
	li	a5,1
	sb	a5,1048(s1)
	sb	a5,1060(s1)
	li	a5,401408
	addi	a5,a5,-1408
	mv	s6,a0
	addi	s2,s2,%lo(.LANCHOR0)
	bgt	s3,a5,.L367
	li	a5,299008
	addi	a5,a5,992
	.align	1
.L436:
	sw	a5,1052(s1)
	.align	1
.L368:
	lw	a0,1052(s1)
	li	s8,2
	call	__floatunsisf
	lw	a1,%lo(.LC76)(s4)
	call	__mulsf3
	lw	a1,%lo(.LC76)(s4)
	call	__mulsf3
	li	a4,1048576
	addi	a5,s1,1536
	sw	a0,732(s1)
	addi	a4,a4,32
	sw	a4,104(a5)
	lui	a4,%hi(.LC77)
	lw	a4,%lo(.LC77)(a4)
	sw	a4,1644(s1)
	lui	a4,%hi(.LC78)
	lw	s5,%lo(.LC78)(a4)
	li	a4,12288
	addi	a4,a4,-768
	lui	s7,%hi(.LC79)
	lw	s3,%lo(.LC79)(s7)
	sh	a4,1636(s1)
	li	a2,16
	li	a4,4
	addi	a1,s0,-144
	sw	s5,1648(s1)
	sb	s8,1638(s1)
	sw	s3,1560(s1)
	sw	s3,1564(s1)
	sw	s3,1568(s1)
	addi	a0,s1,1572
	sw	a4,20(a5)
	call	memcpy
	li	a2,16
	addi	a1,s0,-112
	addi	a0,s1,1604
	call	memcpy
	lw	a5,204(s1)
	sw	a5,1056(s1)
	lw	a5,644(s1)
	bleu	a5,s8,.L373
	addi	a5,a5,-3
	li	a4,3
	bleu	a5,a4,.L426
	.align	1
.L374:
	lui	s5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	s11,2
	bgtu	a5,s11,.L384
	lui	s3,%hi(CDC_LOG_LEVEL_NAME)
	addi	s3,s3,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s3)
	addi	s10,s2,456
	lui	s9,%hi(.LC29)
	lui	s8,%hi(.LC30)
	li	a4,792
	mv	a3,s10
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a6,1056(s1)
	lw	a0,732(s1)
	sw	a6,-176(s0)
	call	__extendsfdf2
	sw	a0,-168(s0)
	mv	a0,s6
	sw	a1,-164(s0)
	call	__extendsfdf2
	lw	a5,-164(s0)
	mv	a2,a0
	lw	a6,-176(s0)
	lw	a4,-168(s0)
	lui	a0,%hi(.LC86)
	mv	a3,a1
	addi	a0,a0,%lo(.LC86)
	call	PRINTK_FLOAT
	lui	s6,%hi(.LC32)
	addi	a0,s6,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	bgtu	a5,s11,.L384
	lw	a1,8(s3)
	li	a4,794
	mv	a3,s10
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a0,1568(s1)
	call	__extendsfdf2
	sw	a0,-176(s0)
	sw	a1,-172(s0)
	lw	a0,1564(s1)
	call	__extendsfdf2
	sw	a0,-168(s0)
	sw	a1,-164(s0)
	lw	a0,1560(s1)
	call	__extendsfdf2
	lw	a6,-176(s0)
	mv	a2,a0
	lw	a7,-172(s0)
	lw	a4,-168(s0)
	lw	a5,-164(s0)
	lui	a0,%hi(.LC87)
	addi	a0,a0,%lo(.LC87)
	mv	a3,a1
	call	PRINTK_FLOAT
	addi	a0,s6,%lo(.LC32)
	call	printk
	.align	1
.L384:
	li	a2,40
	li	a1,0
	addi	a0,s0,-112
	call	memset
	li	a5,255
	sw	a5,-72(s0)
	sw	a5,-68(s0)
	li	a5,3
	sw	a5,1164(s1)
	sw	zero,1068(s1)
	addi	a5,s1,768
	li	a4,48
	li	s3,1
	li	a2,48
	addi	a1,s0,-112
	addi	a0,s1,824
	sw	s3,48(a5)
	sw	a4,52(a5)
	call	memcpy
	lui	a5,%hi(.LC88)
	lw	a5,%lo(.LC88)(a5)
	sw	a5,1408(s1)
	lui	a5,%hi(.LC89)
	lw	a5,%lo(.LC89)(a5)
	lw	s9,644(s1)
	sw	a5,1412(s1)
	lui	a5,%hi(.LC90)
	lw	a5,%lo(.LC90)(a5)
	addi	s8,s9,-1
	sw	a5,1416(s1)
	bgtu	s8,s3,.L386
	lw	a5,180(s1)
	sw	s3,1068(s1)
	addi	a5,a5,-3
	sw	a5,820(s1)
	.align	1
.L386:
	lw	s3,208(s1)
	li	s6,3
	mv	a0,s3
	call	__floatsisf
	lw	a1,%lo(.LC76)(s4)
	call	__mulsf3
	lw	a1,%lo(.LC76)(s4)
	call	__mulsf3
	li	a4,1
	sw	a4,1064(s1)
	addi	a5,s1,1408
	sw	zero,872(s1)
	sw	zero,880(s1)
	sw	zero,884(s1)
	sw	s6,916(s1)
	sw	a4,44(a5)
	li	a4,-6
	sw	a4,56(a5)
	li	a3,6
	li	a4,36
	sw	a4,52(a5)
	sw	a3,36(a5)
	lui	a4,%hi(.LC91)
	sw	s6,40(a5)
	sw	s6,48(a5)
	lw	a4,%lo(.LC91)(a4)
	sw	a4,1468(s1)
	mv	s4,a0
	beq	s9,zero,.L387
	li	a4,5
	bleu	s8,a4,.L428
	.align	1
.L388:
	li	a2,32
	addi	a1,s2,492
	addi	a0,s0,-144
	call	memcpy
	li	a2,32
	addi	a1,s2,524
	addi	a0,s0,-112
	call	memcpy
	li	a2,16
	addi	a1,s2,556
	addi	a0,s0,-160
	call	memcpy
	li	s6,1
	li	a2,32
	addi	a1,s0,-144
	addi	a0,s1,1524
	sw	s6,1076(s1)
	call	memcpy
	li	a2,32
	addi	a1,s0,-112
	addi	a0,s1,1476
	call	memcpy
	li	a2,16
	addi	a1,s0,-160
	addi	a0,s1,1508
	call	memcpy
	li	a5,10
	li	a2,24
	addi	a1,s2,572
	addi	a0,s0,-112
	sw	a5,1472(s1)
	call	memcpy
	li	a2,12
	addi	a1,s0,-112
	addi	a0,s1,1420
	sw	s6,1072(s1)
	call	memcpy
	li	a2,12
	addi	a1,s0,-100
	addi	a0,s1,1432
	call	memcpy
	li	a5,513
	sh	a5,1652(s1)
	li	a4,2
	addi	a5,s1,1536
	sw	s6,120(a5)
	sw	a4,124(a5)
	li	a5,45
	sw	a5,1664(s1)
	beq	s9,zero,.L397
	li	a5,5
	bleu	s8,a5,.L431
	.align	1
.L398:
	li	a5,8
	slli	s3,s3,1
	div	s3,s3,a5
	li	a5,3
	sw	a5,1680(s1)
	li	a5,20
	sw	a5,1684(s1)
	li	a5,256
	sh	a5,1668(s1)
	sw	zero,1676(s1)
	lui	s4,%hi(.LC75)
	mv	a0,s3
	call	__floatunsidf
	lui	a5,%hi(.LC93)
	lw	a2,%lo(.LC93)(a5)
	lw	a3,%lo(.LC93+4)(a5)
	call	__muldf3
	lw	s7,%lo(.LC75)(s4)
	lw	s6,%lo(.LC75+4)(s4)
	mv	a2,s7
	mv	a3,s6
	mv	s9,a0
	mv	s8,a1
	call	__ltdf2
	blt	a0,zero,.L410
	mv	s7,s9
	mv	s6,s8
	.align	1
.L410:
	addi	s10,s3,-20
	mv	a0,s10
	call	__floatunsidf
	mv	a2,s7
	mv	a3,s6
	call	__gtdf2
	ble	a0,zero,.L411
	lw	a2,%lo(.LC75)(s4)
	lw	a3,%lo(.LC75+4)(s4)
	mv	a0,s9
	mv	a1,s8
	li	s10,5
	call	__ltdf2
	blt	a0,zero,.L411
	mv	a0,s9
	mv	a1,s8
	call	__fixunsdfsi
	mv	s10,a0
	.align	1
.L411:
	li	a5,130
	sw	a5,1688(s1)
	li	a5,2826240
	addi	a5,a5,1792
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	sw	a5,1692(s1)
	sw	s10,1672(s1)
	li	a5,2
	bgtu	a4,a5,.L413
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	li	a4,676
	addi	a3,s2,596
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	addi	a1,s1,128
	lw	a3,84(a1)
	lw	a2,76(a1)
	lw	a5,1672(s1)
	lw	a1,80(a1)
	lui	a0,%hi(.LC94)
	addi	a0,a0,%lo(.LC94)
	mv	a4,s3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L413:
	mv	a0,s1
	call	setClassfiyParaDefaultVal
	mv	a0,s1
	call	clipVbrOptParamRange
	lw	ra,172(sp)
	lw	s0,168(sp)
	lw	s1,164(sp)
	lw	s2,160(sp)
	lw	s3,156(sp)
	lw	s4,152(sp)
	lw	s5,148(sp)
	lw	s6,144(sp)
	lw	s7,140(sp)
	lw	s8,136(sp)
	lw	s9,132(sp)
	lw	s10,128(sp)
	lw	s11,124(sp)
	addi	sp,sp,176
	jr	ra
	.align	1
.L367:
	li	a5,798720
	addi	a5,a5,1280
	bgt	s3,a5,.L369
	li	a5,733184
	.align	1
.L437:
	addi	a5,a5,819
	j	.L436
	.align	1
.L369:
	li	a5,1200128
	addi	a5,a5,-128
	bgt	s3,a5,.L370
	li	a5,942080
	addi	a5,a5,1638
	j	.L436
	.align	1
.L370:
	li	a5,1601536
	addi	a5,a5,-1536
	bgt	s3,a5,.L371
	li	a5,1257472
	j	.L437
	.align	1
.L371:
	li	a5,2301952
	addi	a5,a5,-1952
	bgt	s3,a5,.L372
	li	a5,1781760
	j	.L437
	.align	1
.L372:
	li	a5,-299008
	addi	a5,a5,-992
	add	s3,s3,a5
	sw	s3,1052(s1)
	j	.L368
	.align	1
.L373:
	mv	a0,s6
	call	__extendsfdf2
	lui	a5,%hi(.LC80)
	lw	a2,%lo(.LC80)(a5)
	lw	a3,%lo(.LC80+4)(a5)
	mv	s8,a0
	mv	s9,a1
	call	__ltdf2
	blt	a0,zero,.L378
	lui	a5,%hi(.LC81)
	lw	a2,%lo(.LC81)(a5)
	lw	a3,%lo(.LC81+4)(a5)
	mv	a0,s8
	mv	a1,s9
	call	__ltdf2
	bge	a0,zero,.L427
	lui	a5,%hi(.LC82)
	lw	a5,%lo(.LC82)(a5)
	sw	a5,1564(s1)
	.align	1
.L378:
	lw	a5,1968(s1)
	li	a4,348
	addi	a5,a5,-601
	bleu	a5,a4,.L374
	lui	s3,%hi(.LC85)
	lw	a0,1560(s1)
	call	__extendsfdf2
	lw	a2,%lo(.LC85)(s3)
	lw	a3,%lo(.LC85+4)(s3)
	call	__subdf3
	call	__truncdfsf2
	sw	a0,1560(s1)
	lw	a0,1564(s1)
	call	__extendsfdf2
	lw	a2,%lo(.LC85)(s3)
	lw	a3,%lo(.LC85+4)(s3)
	call	__subdf3
	call	__truncdfsf2
	sw	a0,1564(s1)
	lw	a0,1568(s1)
	call	__extendsfdf2
	lw	a2,%lo(.LC85)(s3)
	lw	a3,%lo(.LC85+4)(s3)
	call	__subdf3
	call	__truncdfsf2
	sw	a0,1568(s1)
	j	.L374
	.align	1
.L427:
	lui	a5,%hi(.LC83)
	mv	a0,s6
	lw	a1,%lo(.LC83)(a5)
	call	__ltsf2
	bge	a0,zero,.L378
	lui	a5,%hi(.LC82)
	lw	a5,%lo(.LC82)(a5)
	sw	s5,1568(s1)
	sw	a5,1564(s1)
	lw	a5,0(s1)
	bnec	a5,3,.L378
	lui	a5,%hi(.LC84)
	lw	a5,%lo(.LC84)(a5)
	sw	s3,1568(s1)
	sw	a5,1560(s1)
	j	.L378
	.align	1
.L426:
	lui	a5,%hi(.LC82)
	lw	a5,%lo(.LC82)(a5)
	sw	s5,1560(s1)
	sw	a5,1564(s1)
	sw	a5,1568(s1)
	j	.L374
	.align	1
.L387:
	lui	a5,%hi(.LC82)
	lw	a1,%lo(.LC82)(a5)
	call	__ltsf2
	bge	a0,zero,.L429
	li	a5,40
	sw	a5,1460(s1)
	li	a5,5
	.align	1
.L438:
	sw	a5,1456(s1)
	j	.L388
	.align	1
.L429:
	lui	a5,%hi(.LC92)
	mv	a0,s4
	lw	a1,%lo(.LC92)(a5)
	call	__ltsf2
	bge	a0,zero,.L430
	li	a5,-4
	sw	a5,1464(s1)
	li	a5,37
	sw	a5,1460(s1)
	sw	s6,1444(s1)
	lw	a5,0(s1)
	bnec	a5,3,.L388
	li	a5,10
	sw	zero,1464(s1)
	j	.L438
	.align	1
.L430:
	lui	a5,%hi(.LC83)
	mv	a0,s4
	lw	a1,%lo(.LC83)(a5)
	call	__ltsf2
	bge	a0,zero,.L388
	li	a5,2
	li	a4,-3
	sw	a5,1444(s1)
	sw	a5,1456(s1)
	sw	a4,1464(s1)
	lw	a5,0(s1)
	bnec	a5,3,.L388
	li	a4,-5
	sw	a5,1444(s1)
	sw	a4,1464(s1)
	j	.L438
	.align	1
.L428:
	sw	a4,36(a5)
	li	a4,-4
	sw	a4,56(a5)
	li	a4,40
	sw	a4,52(a5)
	li	a4,8
	sw	a4,48(a5)
	j	.L388
	.align	1
.L397:
	lw	a5,136(s1)
	li	a4,2000
	slli	a5,a5,4
	mv	a0,s4
	lw	a1,%lo(.LC79)(s7)
	bgtu	a5,a4,.L400
	call	__ltsf2
	bge	a0,zero,.L432
	sw	zero,1660(s1)
	j	.L398
	.align	1
.L432:
	lui	a5,%hi(.LC92)
	mv	a0,s4
	lw	a1,%lo(.LC92)(a5)
	call	__ltsf2
	bge	a0,zero,.L433
	li	a5,-1
	sw	a5,1660(s1)
	lw	a5,0(s1)
	bnec	a5,3,.L398
	li	a5,-4
	sw	a5,1660(s1)
	li	a5,44
	.align	1
.L439:
	sw	a5,1664(s1)
	j	.L398
	.align	1
.L433:
	lui	a5,%hi(.LC83)
	mv	a0,s4
	lw	a1,%lo(.LC83)(a5)
	call	__ltsf2
	bge	a0,zero,.L398
	li	a5,-2
	sw	a5,1660(s1)
	li	a5,42
	sw	a5,1664(s1)
	lw	a5,0(s1)
	bnec	a5,3,.L398
	li	a5,40
	sw	zero,1660(s1)
	j	.L439
	.align	1
.L400:
	call	__ltsf2
	li	a5,43
	sw	s6,1660(s1)
	sw	a5,1664(s1)
	blt	a0,zero,.L398
	lw	a5,0(s1)
	bnec	a5,3,.L398
	li	a5,42
	j	.L439
	.align	1
.L431:
	sw	zero,1656(s1)
	j	.L398
	.size	VbrOptSetDefault, .-VbrOptSetDefault
	.globl	__floatsidf
	.globl	__divdf3
	.globl	__fixdfsi
	.section	.rodata.str1.4
	.align	2
.LC96:
	.string	"onePeriodBits = %d, IPRatio = %d, fps = %d, avgMovingLevel = %f\n"
	.align	2
.LC97:
	.string	"intraPeriodNum = %d, vbvIFrameBits = %d, vbvPFrameBits = %d, avgQp = %d\n"
	.section	.srodata.cst4
	.align	2
.LC95:
	.word	1065353216
	.text
	.align	1
	.globl	VbrOptRcInitVbv
	.type	VbrOptRcInitVbv, @function
VbrOptRcInitVbv:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s9,36(sp)
	sw	s10,32(sp)
	sw	s8,40(sp)
	sw	s11,28(sp)
	addi	s0,sp,80
	addi	a5,a0,128
	lw	s11,84(a5)
	li	a3,1000
	div	s10,s11,a3
	mv	s1,a0
	lw	a0,80(a5)
	lw	s8,76(a5)
	call	__floatsidf
	mv	s6,a0
	mv	a0,s8
	mv	s7,a1
	call	__floatsidf
	mv	s4,a0
	mv	s5,a1
	mv	a0,s10
	call	__floatsidf
	lbu	a5,151(s1)
	lw	s9,1040(s1)
	mv	s2,a0
	mv	s3,a1
	bne	a5,zero,.L441
	mv	a2,s4
	mv	a3,s5
	mv	a0,s6
	mv	a1,s7
	call	__muldf3
	mv	a2,s2
	mv	a3,s3
	.align	1
.L450:
	call	__divdf3
	call	__fixdfsi
	lw	s3,1044(s1)
	mv	s4,a0
	mul	a0,a0,s3
	li	s5,4096
	sw	s3,408(s1)
	add	s5,s1,s5
	call	__floatunsisf
	lw	a1,-1108(s5)
	mul	s3,s3,s8
	call	__mulsf3
	call	__fixsfsi
	sw	a0,400(s1)
	mv	s6,a0
	mv	a0,s4
	sw	s3,404(s1)
	sw	s8,432(s1)
	sw	s9,428(s1)
	call	__floatsisf
	mv	s7,a0
	add	a0,s8,s9
	addi	a0,a0,-1
	call	__floatsisf
	mv	s8,a0
	mv	a0,s9
	call	__floatsisf
	mv	a1,s8
	call	__divsf3
	mv	a1,s7
	call	__mulsf3
	call	__fixsfsi
	lui	a5,%hi(.LC95)
	mv	a1,s8
	mv	s3,a0
	sw	a0,412(s1)
	lw	a0,%lo(.LC95)(a5)
	call	__divsf3
	mv	a1,s7
	call	__mulsf3
	call	__fixsfsi
	lw	a5,152(s1)
	sw	a0,416(s1)
	sw	s3,420(s1)
	sw	a0,424(s1)
	bne	a5,zero,.L444
	lw	a5,1176(s1)
	sw	a5,440(s1)
	lw	a5,168(s1)
	sw	a5,436(s1)
	sw	s6,-1104(s5)
	.align	1
.L444:
	lui	s9,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s9)
	li	s8,2
	bgtu	a5,s8,.L440
	lui	s2,%hi(CDC_LOG_LEVEL_NAME)
	lui	s3,%hi(.LANCHOR0+624)
	addi	s2,s2,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s2)
	addi	s3,s3,%lo(.LANCHOR0+624)
	li	s7,4096
	lui	s6,%hi(.LC29)
	lui	s5,%hi(.LC30)
	addi	a4,s7,-2022
	mv	a3,s3
	addi	a2,s6,%lo(.LC29)
	addi	a0,s5,%lo(.LC30)
	call	printk
	lw	a0,440(s1)
	call	__extendsfdf2
	lw	a2,428(s1)
	mv	a4,a0
	lui	a0,%hi(.LC96)
	mv	a5,a1
	mv	a3,s10
	mv	a1,s4
	addi	a0,a0,%lo(.LC96)
	call	PRINTK_FLOAT
	lui	s4,%hi(.LC32)
	addi	a0,s4,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s9)
	bgtu	a5,s8,.L440
	lw	a1,8(s2)
	addi	a4,s7,-2020
	mv	a3,s3
	addi	a2,s6,%lo(.LC29)
	addi	a0,s5,%lo(.LC30)
	call	printk
	addi	s1,s1,384
	lw	a4,52(s1)
	lw	a3,32(s1)
	lw	a2,28(s1)
	lw	a1,24(s1)
	lui	a0,%hi(.LC97)
	addi	a0,a0,%lo(.LC97)
	call	PRINTK_FLOAT
	addi	a0,s4,%lo(.LC32)
	call	printk
	.align	1
.L440:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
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
	addi	sp,sp,80
	jr	ra
	.align	1
.L441:
	lw	a0,216(s1)
	li	a2,-999
	sub	a0,s11,a0
	li	a4,0
	li	a5,0
	blt	a0,a2,.L443
	li	a3,1000
	div	a0,a0,a3
	call	__floatsidf
	mv	a4,a0
	mv	a5,a1
	.align	1
.L443:
	mv	a2,a4
	mv	a3,a5
	mv	a0,s4
	mv	a1,s5
	sw	a4,-72(s0)
	sw	a5,-68(s0)
	call	__muldf3
	mv	a2,s2
	mv	a3,s3
	call	__divdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s5
	call	__subdf3
	mv	a2,s6
	mv	a3,s7
	call	__muldf3
	lw	a4,-72(s0)
	lw	a5,-68(s0)
	mv	s4,a0
	mv	s5,a1
	mv	a2,a4
	mv	a3,a5
	mv	a0,s2
	mv	a1,s3
	call	__subdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s4
	mv	a1,s5
	j	.L450
	.size	VbrOptRcInitVbv, .-VbrOptRcInitVbv
	.section	.rodata.str1.4
	.align	2
.LC98:
	.string	"width:%d, height:%d\n"
	.text
	.align	1
	.globl	VbrOptRcInitVbrInfo
	.type	VbrOptRcInitVbrInfo, @function
VbrOptRcInitVbrInfo:
	addi	a4,a0,1024
	lw	a1,72(a4)
	lw	a2,76(a4)
	addi	a5,a0,384
	add	a6,a1,a2
	lw	a7,168(a0)
	lw	a3,64(a5)
	lw	a4,60(a5)
	addi	a6,a6,1
	li	a5,0
	.align	1
.L452:
	bgt	a6,a5,.L453
	addi	a4,a3,12
	li	a5,0
	.align	1
.L454:
	lw	a3,1056(a0)
	bgtu	a3,a5,.L455
	li	a3,20
	addi	a4,a0,384
	mul	a1,a1,a3
	sw	zero,464(a0)
	sw	zero,472(a0)
	sw	zero,468(a0)
	sw	zero,480(a0)
	sw	zero,476(a0)
	sw	zero,484(a0)
	mul	a2,a2,a3
	lw	a5,60(a4)
	addi	a3,a0,128
	sw	a5,68(a4)
	add	a5,a5,a1
	sw	a5,72(a4)
	add	a5,a5,a2
	sw	a5,76(a4)
	lw	a5,8(a3)
	slli	a5,a5,4
	sw	a5,104(a4)
	lw	a5,12(a3)
	slli	a5,a5,4
	sw	a5,108(a4)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L458
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	mv	s1,a0
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+640)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	addi	a4,a4,-1977
	addi	a3,a3,%lo(.LANCHOR0+640)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lw	a2,492(s1)
	lw	a1,488(s1)
	lui	a0,%hi(.LC98)
	addi	a0,a0,%lo(.LC98)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L453:
	sw	zero,0(a4)
	lw	t1,412(a0)
	addi	a5,a5,1
	sw	t1,12(a4)
	lw	t1,412(a0)
	sw	t1,8(a4)
	lw	t1,1176(a0)
	sw	a7,4(a4)
	sw	t1,16(a4)
	addi	a4,a4,20
	j	.L452
	.align	1
.L455:
	sw	zero,0(a4)
	addi	a5,a5,1
	addi	a4,a4,20
	j	.L454
	.align	1
.L458:
	ret
	.size	VbrOptRcInitVbrInfo, .-VbrOptRcInitVbrInfo
	.section	.rodata.str1.4
	.align	2
.LC103:
	.string	"%s: %s <%s:%u>: RcPriority level is error, will be forced change to VENC_RC_RPQ_BALANCE_Q\n"
	.align	2
.LC106:
	.string	"curFrameIdx: %d, RcPriority: %d, VbvFreshLevel: %d, VbvFreshSpeed: %d, VbvBitPoolRatio: %d%%, curVbvBit: %d, VbvBitPoolOri: %d"
	.section	.srodata.cst4
	.align	2
.LC99:
	.word	1048576000
	.align	2
.LC100:
	.word	1061158912
	.align	2
.LC101:
	.word	1056964608
	.align	2
.LC102:
	.word	1065353216
	.align	2
.LC104:
	.word	1077936128
	.align	2
.LC105:
	.word	1120403456
	.text
	.align	1
	.globl	VbrOptRcVbvBitPoolUpdate
	.type	VbrOptRcVbvBitPoolUpdate, @function
VbrOptRcVbvBitPoolUpdate:
	addi	sp,sp,-48
	sw	s0,40(sp)
	sw	s1,36(sp)
	sw	s3,28(sp)
	sw	s4,24(sp)
	sw	ra,44(sp)
	sw	s2,32(sp)
	sw	s5,20(sp)
	sw	s6,16(sp)
	addi	s0,sp,48
	li	a4,4096
	lui	s3,%hi(.LC102)
	lw	a3,%lo(.LC102)(s3)
	add	a5,a0,a4
	lw	s2,204(a0)
	sw	a3,-1108(a5)
	lw	a3,152(a0)
	mv	s1,a0
	lui	s4,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a3,zero,.L462
	lw	a5,1044(a0)
	mul	s2,s2,a5
	lw	a5,1068(a0)
	beq	a5,zero,.L463
	li	a5,3
	sw	a5,1728(a0)
	.align	1
.L464:
	lw	a5,1728(s1)
	bne	a5,zero,.L466
	lw	a4,204(s1)
	li	a3,10
	mul	a4,a4,a3
	li	a5,4096
	add	a5,s1,a5
	sw	a4,-1100(a5)
	sw	zero,-1088(a5)
	.align	1
.L467:
	li	a5,4096
	lw	a3,1732(s1)
	add	a5,s1,a5
	lw	a4,-1100(a5)
	bne	a3,zero,.L470
	srli	a4,a4,1
	sw	a4,-1100(a5)
	li	a4,2
	sw	a4,-1088(a5)
	.align	1
.L471:
	li	a5,4096
	add	a5,s1,a5
	lw	a4,-1100(a5)
	li	a5,1
	bltu	a4,s2,.L472
	divu	a5,a4,s2
	.align	1
.L472:
	mul	a5,a5,s2
	li	a4,4096
	add	a4,s1,a4
	sw	a5,-1100(a4)
	.align	1
.L473:
	li	s2,4096
	addi	a2,s2,-1108
	lui	a5,%hi(.LC104)
	add	a2,s1,a2
	lw	a1,%lo(.LC104)(a5)
	lw	a0,%lo(.LC102)(s3)
	call	clipFloatVal
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,2
	bgtu	a4,a5,.L461
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+660)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	addi	a4,s2,-1919
	addi	a3,a3,%lo(.LANCHOR0+660)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	add	s2,s1,s2
	lw	a7,-1104(s2)
	lw	a6,400(s1)
	lui	a5,%hi(.LC105)
	lw	a1,%lo(.LC105)(a5)
	sw	a7,-40(s0)
	sw	a6,-36(s0)
	lw	a0,-1108(s2)
	call	__mulsf3
	call	__fixsfsi
	lw	a7,-40(s0)
	mv	a5,a0
	lw	a6,-36(s0)
	lw	a4,-1100(s2)
	lw	a3,-1088(s2)
	lw	a2,1728(s1)
	lw	a1,152(s1)
	lui	a0,%hi(.LC106)
	addi	a0,a0,%lo(.LC106)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L461:
	lw	ra,44(sp)
	lw	s0,40(sp)
	lw	s1,36(sp)
	lw	s2,32(sp)
	lw	s3,28(sp)
	lw	s4,24(sp)
	lw	s5,20(sp)
	lw	s6,16(sp)
	addi	sp,sp,48
	jr	ra
	.align	1
.L463:
	lw	a3,1728(a0)
	li	a5,3
	bleu	a3,a5,.L464
	lw	a3,%lo(CDC_GLOBAL_LOG_LEVEL)(s4)
	li	a5,5
	bgtu	a3,a5,.L465
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	a3,%hi(.LANCHOR0+660)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC103)
	lw	a1,20(a5)
	addi	a4,a4,-1958
	addi	a3,a3,%lo(.LANCHOR0+660)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC103)
	call	printk
	.align	1
.L465:
	sw	zero,1728(s1)
	j	.L464
	.align	1
.L466:
	bnec	a5,1,.L468
	.align	1
.L482:
	lw	a3,204(s1)
	li	a2,10
	mul	a3,a3,a2
	li	a4,4096
	add	a4,s1,a4
	sw	a3,-1100(a4)
	sw	a5,-1088(a4)
	j	.L467
	.align	1
.L468:
	beqc	a5,2,.L482
	bnec	a5,3,.L467
	lw	a4,204(s1)
	li	a5,4096
	add	a5,s1,a5
	slli	a4,a4,2
	sw	a4,-1100(a5)
	li	a4,2
	sw	a4,-1088(a5)
	j	.L467
	.align	1
.L470:
	bnec	a3,1,.L471
	srli	a4,a4,1
	sw	a4,-1100(a5)
	sw	a3,-1088(a5)
	j	.L471
	.align	1
.L462:
	lw	a4,-1100(a5)
	remu	a3,a3,a4
	bne	a3,zero,.L473
	lbu	a4,148(a0)
	bnec	a4,2,.L473
	lw	a0,400(a0)
	lw	s5,-1104(a5)
	bgeu	a0,s5,.L476
	sw	a4,-1088(a5)
	.align	1
.L476:
	li	a5,4096
	add	a5,s1,a5
	lw	s2,-1088(a5)
	li	a5,1
	bgtu	s2,a5,.L473
	call	__floatsisf
	mv	s6,a0
	mv	a0,s5
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s6
	call	__divsf3
	mv	a1,a0
	beq	s2,zero,.L480
	lui	a5,%hi(.LC101)
	lw	s5,%lo(.LC101)(a5)
	mv	a0,s5
	.align	1
.L477:
	call	__mulsf3
	li	s2,4096
	add	s2,s1,s2
	mv	a1,s5
	call	__addsf3
	sw	a0,-1108(s2)
	j	.L473
	.align	1
.L480:
	lui	a5,%hi(.LC99)
	lw	s5,%lo(.LC99)(a5)
	lui	a5,%hi(.LC100)
	lw	a0,%lo(.LC100)(a5)
	j	.L477
	.size	VbrOptRcVbvBitPoolUpdate, .-VbrOptRcVbvBitPoolUpdate
	.section	.rodata.str1.4
	.align	2
.LC111:
	.string	"isIFrame = %d, clip before targetbits = %d,"
	.align	2
.LC113:
	.string	"InstantaneousBitRate = %3.2f, max_instaneousBR = %3.2f,"
	.align	2
.LC114:
	.string	"clip targetbits = %d, deltaRatio = %3.2f, scaleFactor = %3.2f\n"
	.align	2
.LC115:
	.string	"isIFrame = %d,historyIdx = %d, isVaild = %d, node->qp = %d, node->actBits = %d\n"
	.align	2
.LC116:
	.string	"maxFrameNum = %d, lastIdx = %d\n"
	.align	2
.LC117:
	.string	"getLastQpAndBits frameNum = %d, qpSum = %d, bitSum = %d\n"
	.align	2
.LC118:
	.string	"rcGetVbvSliceQp: targetBits = %d, lastQp = %d, lastBits = %d, getLastInfo = %d\n"
	.align	2
.LC119:
	.string	"width = %d, height = %d, minQp = %d, maxQp = %d\n"
	.align	2
.LC120:
	.string	"LastFramefluctuation = %3.2f, curBpp = %f, deltaRatio = %f, BppcurBppLevel = %d, deltaQp = %d\n"
	.align	2
.LC123:
	.string	"ISliceQpAdjustFlag = %d\n"
	.align	2
.LC124:
	.string	"lastMoveToStaticFrameIdx = %d, avg_psnr = %3.2f, sliceQp = %d, lastIsliceQp = %d\n"
	.align	2
.LC125:
	.string	"target_qp = %d, actual_bits = %d, isIFrame = %d\n"
	.align	2
.LC126:
	.string	"real_bitrate = %3.2f, BitrateRatio = %3.2f, StreamRate = %3.2f, sliceType = %d,bMoveStatus = %d\n"
	.align	2
.LC127:
	.string	"en_tight_mb_qp = %d, is_tight_mb_qp_case = %d, mb_level_idx = %d, nRencodeFlag = %d\n"
	.align	2
.LC128:
	.string	"sliceQp = %d, nLastPQp = %d\n"
	.align	2
.LC131:
	.string	"F%d bitrate_ratio:%f, bits_ratio:%f"
	.align	2
.LC136:
	.string	"nIdrAccuBits:%d,frameRate:%d,maxKeyItl:%d,bitRate:%d\n"
	.align	2
.LC137:
	.string	"StreamRate:%3.2f,real_bitrate:%3.2f,BitrateRatio:%3.2f\n"
	.align	2
.LC138:
	.string	"act_bits:%d,tar_bits:%d\n"
	.align	2
.LC139:
	.string	"nRencodelevel:%d,sliceQp:%d,nLastPQp:%d\n"
	.align	2
.LC140:
	.string	"%s: %s <%s:%u>: DropFrameNum: %d, nDiscardFrameFlag: %d, superFrameFlag: %d, DropFrameSliceQp: %d, sliceQp: %d\n\n"
	.align	2
.LC141:
	.string	"curfrmIdx: %d, sliceqp add + %d = %d, InstantaneousBitRate: %3.2f"
	.align	2
.LC144:
	.string	"enable_instaneousBR = %d, max_instaneousBR = %3.2f,peroid_instaneousBR = %d\n"
	.align	2
.LC145:
	.string	"sliceQp = %d, targetBits = %d\n"
	.align	2
.LC146:
	.string	"uLastAdjustSliceQpNum = %d, uAdjustSliceQpPeriod = %d\n"
	.align	2
.LC147:
	.string	"uSliceQpLimitTh = %d, InstantaneousBitRate = %3.2f\n"
	.align	2
.LC148:
	.string	"nMosAicSliceDeltaQp = %d\n"
	.align	2
.LC149:
	.string	"uMethodSelect = %d, uConstantLargeMoveNum = %d\n"
	.align	2
.LC150:
	.string	"uConstantLargeMoveNumTh = %d, uDelayNum = %d\n"
	.align	2
.LC151:
	.string	"SliceQpAdjustFlag = %d, uMoveToStaticFlag = %d\n"
	.section	.srodata.cst4
	.align	2
.LC107:
	.word	1067030938
	.align	2
.LC108:
	.word	1063675494
	.align	2
.LC109:
	.word	1092616192
	.align	2
.LC110:
	.word	1084227584
	.align	2
.LC112:
	.word	1065353216
	.section	.srodata.cst8
	.align	3
.LC121:
	.word	0
	.word	1077477376
	.section	.srodata.cst4
	.align	2
.LC122:
	.word	981467136
	.align	2
.LC129:
	.word	1069547520
	.section	.srodata.cst8
	.align	3
.LC130:
	.word	858993459
	.word	1072902963
	.align	3
.LC132:
	.word	1717986918
	.word	1072588390
	.align	3
.LC133:
	.word	-1717986918
	.word	1072798105
	.align	3
.LC134:
	.word	-858993459
	.word	1072483532
	.align	3
.LC135:
	.word	0
	.word	1072693248
	.section	.srodata.cst4
	.align	2
.LC142:
	.word	1149239296
	.align	2
.LC143:
	.word	1120403456
	.text
	.align	1
	.globl	VbrOptGetTargetBitsAndQp
	.type	VbrOptGetTargetBitsAndQp, @function
VbrOptGetTargetBitsAndQp:
	addi	sp,sp,-240
	sw	s0,232(sp)
	sw	s10,192(sp)
	addi	s0,sp,240
	sw	ra,236(sp)
	sw	s1,228(sp)
	sw	s2,224(sp)
	sw	s3,220(sp)
	sw	s4,216(sp)
	sw	s5,212(sp)
	sw	s6,208(sp)
	sw	s7,204(sp)
	sw	s8,200(sp)
	sw	s9,196(sp)
	sw	s11,188(sp)
	lbu	s1,148(a0)
	mv	s10,a0
	addi	a5,s1,-2
	sw	s1,-156(s0)
	seqz	s1,a5
	sw	s1,-196(s0)
	call	rcGetVbvOneFrameBits
	sw	a0,-148(s0)
	lw	s1,-156(s0)
	bnec	s1,2,.L484
	lw	a5,372(s10)
	.align	1
.L485:
	sw	a5,-132(s0)
	lw	s1,-156(s0)
	bnec	s1,2,.L486
	lw	a2,188(s10)
	lw	s1,196(s10)
	sw	a2,-160(s0)
	.align	1
.L772:
	lw	a5,152(s10)
	sw	s1,-152(s0)
	sw	zero,788(s10)
	bne	a5,zero,.L488
	sw	zero,920(s10)
	sw	zero,952(s10)
	.align	1
.L488:
	lbu	a4,1638(s10)
	li	a5,1
	bgtu	a4,a5,.L670
	lw	a2,1644(s10)
	lw	s1,1648(s10)
	sw	a2,-188(s0)
	sw	s1,-192(s0)
	.align	1
.L489:
	lbu	a5,1048(s10)
	beq	a5,zero,.L490
	lw	s3,732(s10)
	mv	a0,s3
	lw	a1,1560(s10)
	call	__mulsf3
	lw	s2,1768(s10)
	mv	a1,a0
	mv	a0,s2
	call	__gtsf2
	ble	a0,zero,.L490
	li	a2,32
	li	a1,0
	addi	a0,s0,-128
	lbu	s4,148(s10)
	lw	s1,1556(s10)
	call	memset
	li	a2,32
	li	a1,0
	addi	a0,s0,-96
	call	memset
	mv	a1,s3
	mv	a0,s2
	call	__subsf3
	mv	a1,s3
	call	__divsf3
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	a5,2
	mv	s5,a0
	bgtu	a4,a5,.L492
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+688)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	li	a4,1439
	addi	a3,a3,%lo(.LANCHOR0+688)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lw	a2,-148(s0)
	addi	a1,s4,-2
	lui	a0,%hi(.LC111)
	addi	a0,a0,%lo(.LC111)
	seqz	a1,a1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L492:
	slli	a2,s1,2
	addi	a1,s10,1572
	addi	a0,s0,-128
	sw	a2,-168(s0)
	call	memcpy
	lw	a2,-168(s0)
	addi	a1,s10,1604
	addi	a0,s0,-96
	addi	s4,s0,-128
	li	s6,0
	call	memcpy
	.align	1
.L493:
	bgt	s1,s6,.L495
	.align	1
.L494:
	addi	s1,s1,-1
	ble	s1,s6,.L496
	mv	s1,s6
	.align	1
.L496:
	lw	a0,-148(s0)
	addi	a2,s0,-64
	lea.w	s1,a2,s1
	call	__floatsisf
	lui	a5,%hi(.LC112)
	lw	s1,-32(s1)
	mv	a1,s1
	mv	s4,a0
	lw	a0,%lo(.LC112)(a5)
	call	__subsf3
	mv	a1,a0
	mv	a0,s4
	call	__mulsf3
	call	__fixsfsi
	li	a5,256
	sw	a0,-148(s0)
	bge	a0,a5,.L497
	li	a2,256
	sw	a2,-148(s0)
	.align	1
.L497:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	s9,2
	bgtu	a5,s9,.L490
	lui	s4,%hi(CDC_LOG_LEVEL_NAME)
	lui	s6,%hi(.LANCHOR0+688)
	addi	s4,s4,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s4)
	addi	s6,s6,%lo(.LANCHOR0+688)
	lui	s8,%hi(.LC29)
	lui	s7,%hi(.LC30)
	li	a4,1455
	mv	a3,s6
	addi	a2,s8,%lo(.LC29)
	addi	a0,s7,%lo(.LC30)
	call	printk
	mv	a0,s3
	call	__extendsfdf2
	sw	a0,-168(s0)
	sw	a1,-164(s0)
	lw	a0,1768(s10)
	call	__extendsfdf2
	lw	a5,-164(s0)
	mv	a2,a0
	lw	a4,-168(s0)
	lui	a0,%hi(.LC113)
	mv	a3,a1
	addi	a0,a0,%lo(.LC113)
	call	PRINTK_FLOAT
	lui	s3,%hi(.LC32)
	addi	a0,s3,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a5,s9,.L490
	lw	a1,8(s4)
	li	a4,1456
	mv	a3,s6
	addi	a2,s8,%lo(.LC29)
	addi	a0,s7,%lo(.LC30)
	call	printk
	mv	a0,s1
	call	__extendsfdf2
	sw	a0,-168(s0)
	mv	a0,s5
	sw	a1,-164(s0)
	call	__extendsfdf2
	lw	a4,-168(s0)
	mv	a2,a0
	mv	a3,a1
	lw	a5,-164(s0)
	lw	a1,-148(s0)
	lui	a0,%hi(.LC114)
	addi	a0,a0,%lo(.LC114)
	call	PRINTK_FLOAT
	addi	a0,s3,%lo(.LC32)
	call	printk
	.align	1
.L490:
	lbu	s1,148(s10)
	sw	s1,-168(s0)
	bnec	s1,2,.L501
	lw	a3,188(s10)
	lw	a2,196(s10)
	sw	a3,-176(s0)
	sw	a2,-184(s0)
	.align	1
.L502:
	lw	a5,460(s10)
	lw	a4,484(s10)
	lw	s11,4(a5)
	li	a5,1
	ble	a4,a5,.L503
	lw	a2,-168(s0)
	addi	a5,a2,-2
	seqz	s1,a5
	sw	s1,-200(s0)
	addi	a5,s10,384
	bnec	a2,2,.L504
	lw	s7,68(a5)
	lw	s8,1096(s10)
	lw	s5,84(a5)
	lw	t3,1168(s10)
	.align	1
.L505:
	lw	a2,1112(s10)
	lui	t0,%hi(.LANCHOR0+716)
	lui	t6,%hi(CDC_LOG_LEVEL_NAME)
	mv	s3,s5
	li	a6,0
	li	s1,0
	li	s4,0
	lui	s9,%hi(CDC_GLOBAL_LOG_LEVEL)
	addi	t0,t0,%lo(.LANCHOR0+716)
	addi	t6,t6,%lo(CDC_LOG_LEVEL_NAME)
	lui	t5,%hi(.LC29)
	lui	t4,%hi(.LC30)
	sw	a2,-208(s0)
	.align	1
.L506:
	sub	a5,s5,s3
	bgt	t3,a5,.L510
	beq	a6,zero,.L671
	div	s1,s1,a6
	div	s11,s4,a6
	li	s4,1
	.align	1
.L511:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s9)
	li	s8,2
	bgtu	a5,s8,.L667
	lui	s3,%hi(CDC_LOG_LEVEL_NAME)
	lui	s2,%hi(.LANCHOR0)
	addi	s3,s3,%lo(CDC_LOG_LEVEL_NAME)
	sw	a6,-200(s0)
	sw	t3,-212(s0)
	addi	s2,s2,%lo(.LANCHOR0)
	lw	a1,8(s3)
	lui	s7,%hi(.LC29)
	lui	s6,%hi(.LC30)
	addi	a3,s2,716
	li	a4,1503
	addi	a2,s7,%lo(.LC29)
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	t3,-212(s0)
	lui	a0,%hi(.LC116)
	mv	a2,s5
	mv	a1,t3
	addi	a0,a0,%lo(.LC116)
	call	PRINTK_FLOAT
	lui	s5,%hi(.LC32)
	addi	a0,s5,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s9)
	lui	a2,%hi(.LANCHOR0+716)
	addi	a3,a2,%lo(.LANCHOR0+716)
	bgtu	a5,s8,.L667
	lw	a1,8(s3)
	li	a4,1504
	addi	a2,s7,%lo(.LC29)
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	a6,-200(s0)
	lui	a0,%hi(.LC117)
	mv	a3,s1
	mv	a2,s11
	mv	a1,a6
	addi	a0,a0,%lo(.LC117)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s9)
	bgtu	a5,s8,.L667
	lw	a1,8(s3)
	addi	s2,s2,736
	li	a4,1539
	mv	a3,s2
	addi	a2,s7,%lo(.LC29)
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	a1,-148(s0)
	lui	a0,%hi(.LC118)
	mv	a4,s4
	mv	a3,s1
	mv	a2,s11
	addi	a0,a0,%lo(.LC118)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s9)
	bgtu	a5,s8,.L667
	lw	a1,8(s3)
	li	a4,1540
	mv	a3,s2
	addi	a2,s7,%lo(.LC29)
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	a4,-176(s0)
	lw	a3,-184(s0)
	lw	a2,492(s10)
	lw	a1,488(s10)
	lui	a0,%hi(.LC119)
	addi	a0,a0,%lo(.LC119)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC32)
	call	printk
	.align	1
.L667:
	beq	s4,zero,.L672
	lw	a0,-148(s0)
	bge	a0,s1,.L515
	mv	a0,s1
	.align	1
.L515:
	call	__floatsisf
	lw	a5,492(s10)
	mv	s2,a0
	lw	a0,488(s10)
	mul	a0,a0,a5
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a2,-148(s0)
	mv	s3,a0
	sub	a5,a2,s1
	srai	a0,a5,31
	xor	a5,a0,a5
	sub	a0,a5,a0
	call	__floatsisf
	mv	a1,s2
	call	__divsf3
	lw	a3,-148(s0)
	mv	s5,a0
	ble	a3,s1,.L516
	li	s4,-1
	.align	1
.L516:
	lw	s1,-168(s0)
	addi	s2,s10,1080
	addi	s9,s1,-2
	snez	s9,s9
	addi	s9,s9,4
	slli	s9,s9,5
	addi	s1,s9,8
	li	s6,0
	.align	1
.L517:
	lw	a2,-208(s0)
	bgt	a2,s6,.L519
	.align	1
.L518:
	lw	s1,-208(s0)
	addi	s1,s1,-1
	ble	s1,s6,.L520
	mv	s1,s6
	.align	1
.L520:
	add	s2,s2,s9
	lea.w	a5,s2,s1
	slli	s6,s1,2
	mv	s8,s5
	li	s7,0
	lw	s9,72(a5)
	.align	1
.L521:
	mv	a1,s9
	mv	a0,s8
	call	__gtsf2
	bgt	a0,zero,.L522
	mv	a0,s7
	call	__floatsisf
	add	s2,s2,s6
	lw	s2,136(s2)
	mv	a1,s2
	mv	s7,a0
	call	__gtsf2
	ble	a0,zero,.L767
	mv	a0,s2
	.align	1
.L773:
	call	__fixsfsi
	lw	a5,1068(s10)
	mul	s4,s4,a0
	beq	a5,zero,.L526
	lbu	a5,148(s10)
	bne	a5,zero,.L526
	lw	a5,156(s10)
	lw	a4,204(s10)
	rem	a5,a5,a4
	beqc	a5,1,.L526
	lw	a1,1416(s10)
	lw	a0,1788(s10)
	call	__gtsf2
	ble	a0,zero,.L526
	lw	s4,1164(s10)
	.align	1
.L526:
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	add	s2,s4,s11
	bgtu	a4,a5,.L528
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+736)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	li	a4,1575
	addi	a3,a3,%lo(.LANCHOR0+736)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	mv	a0,s5
	call	__extendsfdf2
	sw	a0,-208(s0)
	mv	a0,s3
	sw	a1,-204(s0)
	call	__extendsfdf2
	sw	a0,-168(s0)
	sw	a1,-164(s0)
	lw	a0,1788(s10)
	call	__extendsfdf2
	lw	a6,-208(s0)
	mv	a2,a0
	lw	a7,-204(s0)
	lw	a4,-168(s0)
	lw	a5,-164(s0)
	lui	a0,%hi(.LC120)
	addi	a0,a0,%lo(.LC120)
	mv	a3,a1
	sw	s4,4(sp)
	sw	s1,0(sp)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L528:
	lw	a5,156(s10)
	lw	a4,204(s10)
	rem	a5,a5,a4
	bnec	a5,1,.L529
	lw	a5,780(s10)
	lw	a4,1116(s10)
	sub	a5,a5,a4
	bge	s2,a5,.L529
	mv	s2,a5
	.align	1
.L529:
	lw	s11,-184(s0)
	bge	s11,s2,.L531
	mv	s11,s2
	.align	1
.L531:
	lw	s1,-176(s0)
	ble	s11,s1,.L503
	mv	s11,s1
	.align	1
.L503:
	lbu	a5,1048(s10)
	sw	zero,1748(s10)
	beq	a5,zero,.L533
	lw	a3,-156(s0)
	beqc	a3,2,.L533
	lw	a4,1732(s10)
	li	a5,1
	bleu	a4,a5,.L533
	mv	a0,s10
	call	rcGetVbvOneFrameBits
	lw	a5,1452(s10)
	bne	a5,zero,.L534
	lw	a4,872(s10)
	beq	a4,zero,.L679
	lw	a3,1444(s10)
	li	s2,1
	beq	a4,a3,.L775
	.align	1
.L679:
	li	s2,0
	j	.L775
	.align	1
.L484:
	lw	a5,384(s10)
	j	.L485
	.align	1
.L486:
	lw	a2,192(s10)
	lw	s1,200(s10)
	sw	a2,-160(s0)
	j	.L772
	.align	1
.L670:
	lui	a5,%hi(.LC107)
	lw	a2,%lo(.LC107)(a5)
	lui	a5,%hi(.LC108)
	lw	s1,%lo(.LC108)(a5)
	sw	a2,-192(s0)
	sw	s1,-188(s0)
	j	.L489
	.align	1
.L495:
	mv	a0,s5
	addi	s4,s4,4
	lw	a1,-4(s4)
	call	__ltsf2
	blt	a0,zero,.L494
	addi	s6,s6,1
	j	.L493
	.align	1
.L501:
	lw	s1,192(s10)
	lw	a3,200(s10)
	sw	s1,-176(s0)
	sw	a3,-184(s0)
	j	.L502
	.align	1
.L504:
	lw	s7,72(a5)
	lw	s8,1100(s10)
	lw	s5,92(a5)
	lw	t3,1172(s10)
	j	.L505
	.align	1
.L510:
	mv	s6,s3
	bge	s3,zero,.L507
	add	s6,s8,s3
	.align	1
.L507:
	li	s2,20
	mul	s2,s6,s2
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s9)
	li	a5,2
	add	s2,s7,s2
	bgtu	a4,a5,.L508
	lw	a1,8(t6)
	mv	a3,t0
	addi	a2,t5,%lo(.LC29)
	addi	a0,t4,%lo(.LC30)
	li	a4,1485
	sw	t3,-216(s0)
	sw	a6,-212(s0)
	call	printk
	lw	a3,0(s2)
	lw	a5,12(s2)
	lw	a4,4(s2)
	lw	a1,-200(s0)
	lui	a0,%hi(.LC115)
	mv	a2,s6
	addi	a0,a0,%lo(.LC115)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	lui	a3,%hi(.LANCHOR0+716)
	lui	a2,%hi(CDC_LOG_LEVEL_NAME)
	lw	t3,-216(s0)
	lw	a6,-212(s0)
	addi	t0,a3,%lo(.LANCHOR0+716)
	lui	t5,%hi(.LC29)
	addi	t6,a2,%lo(CDC_LOG_LEVEL_NAME)
	lui	t4,%hi(.LC30)
	.align	1
.L508:
	lw	a5,0(s2)
	beq	a5,zero,.L509
	lw	a5,4(s2)
	addi	a6,a6,1
	add	s4,s4,a5
	lw	a5,12(s2)
	add	s1,s1,a5
	.align	1
.L509:
	addi	s3,s3,-1
	j	.L506
	.align	1
.L671:
	lw	s1,-148(s0)
	li	s4,0
	j	.L511
	.align	1
.L519:
	lea.w	a5,s1,s6
	add	a5,s2,a5
	mv	a0,s3
	lw	a1,0(a5)
	call	__ltsf2
	blt	a0,zero,.L518
	addi	s6,s6,1
	j	.L517
	.align	1
.L522:
	mv	a0,s8
	mv	a1,s9
	call	__subsf3
	addi	s7,s7,1
	mv	s8,a0
	j	.L521
	.align	1
.L767:
	mv	a0,s7
	j	.L773
	.align	1
.L672:
	li	s11,35
	j	.L503
	.align	1
.L534:
	bnec	a5,1,.L537
	lw	a4,872(s10)
	beq	a4,zero,.L679
	lw	a3,1444(s10)
	li	s2,0
	remu	a4,a4,a3
	li	s3,1
	beq	a4,zero,.L774
	.align	1
.L775:
	li	s3,0
	.align	1
.L774:
	li	s1,0
	j	.L535
	.align	1
.L537:
	bnec	a5,2,.L679
	lw	s1,872(s10)
	beq	s1,zero,.L679
	lw	a4,1444(s10)
	li	s2,0
	sgtu	s1,s1,a4
	li	s3,0
	.align	1
.L535:
	lw	a4,1068(s10)
	beq	a4,zero,.L538
	lw	a1,1408(s10)
	lw	a0,1868(s10)
	call	__gtsf2
	ble	a0,zero,.L533
	lw	a1,1416(s10)
	lw	a0,1788(s10)
	call	__gtsf2
	ble	a0,zero,.L533
	lw	a1,732(s10)
	lw	a0,1768(s10)
	call	__gtsf2
	ble	a0,zero,.L533
	lw	a5,820(s10)
	bgeu	s11,a5,.L533
	mv	s11,a5
	.align	1
.L533:
	sw	zero,1744(s10)
	lw	a2,-156(s0)
	bnec	a2,2,.L549
	lw	a5,152(s10)
	beq	a5,zero,.L549
	lw	a4,952(s10)
	sub	a5,a5,a4
	li	a4,5
	bgt	a5,a4,.L550
	li	a5,39
	ble	s11,a5,.L550
	lui	a5,%hi(.LC121)
	lw	a2,%lo(.LC121)(a5)
	lw	a3,%lo(.LC121+4)(a5)
	lw	a0,680(s10)
	lw	a1,684(s10)
	call	__ltdf2
	bge	a0,zero,.L550
	lw	a5,780(s10)
	bgt	a5,s11,.L550
	lw	a4,904(s10)
	addi	s11,a5,-2
	bne	a4,zero,.L553
	addi	s11,a5,-1
	.align	1
.L553:
	li	a5,1
	sw	a5,1744(s10)
	.align	1
.L550:
	lw	s2,1568(s10)
	mv	a0,s2
	lw	a1,732(s10)
	call	__mulsf3
	lw	s1,1768(s10)
	mv	a1,a0
	mv	a0,s1
	call	__ltsf2
	bge	a0,zero,.L549
	lw	a0,208(s10)
	lui	s3,%hi(.LC122)
	call	__floatsisf
	lw	a1,%lo(.LC122)(s3)
	call	__mulsf3
	lw	a1,%lo(.LC122)(s3)
	call	__mulsf3
	mv	a1,s2
	call	__mulsf3
	mv	a1,a0
	mv	a0,s1
	call	__ltsf2
	bge	a0,zero,.L768
	lw	a5,780(s10)
	bge	a5,s11,.L768
	addi	s11,a5,-1
	.align	1
.L557:
	li	a5,1
	sw	a5,1744(s10)
	.align	1
.L549:
	li	a5,4096
	add	a5,s10,a5
	lw	a4,-1116(a5)
	lw	s6,-148(s0)
	beq	a4,zero,.L558
	lw	s1,-156(s0)
	bnec	s1,2,.L559
	mv	a4,s6
	bge	s6,zero,.L560
	li	a4,0
	.align	1
.L560:
	lw	s6,-1112(a5)
	ble	s6,a4,.L562
	mv	s6,a4
	.align	1
.L562:
	lw	s1,-148(s0)
	sw	s1,716(s10)
	.align	1
.L563:
	addi	a4,s10,640
	lw	a3,76(a4)
	addi	a5,s10,384
	sw	a3,4(a5)
	lw	a4,80(a4)
	sw	a4,8(a5)
	lbu	a5,148(s10)
	sw	s11,160(s10)
	bne	a5,zero,.L564
	lw	a5,384(s10)
	lw	a2,376(s10)
	sw	a5,-132(s0)
	sw	a2,-168(s0)
	.align	1
.L565:
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	s9,2
	bgtu	a5,s9,.L666
	lui	s3,%hi(CDC_LOG_LEVEL_NAME)
	lui	s4,%hi(.LANCHOR0+752)
	addi	s3,s3,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s3)
	addi	s4,s4,%lo(.LANCHOR0+752)
	li	s8,4096
	lui	s7,%hi(.LC29)
	lui	s5,%hi(.LC30)
	addi	a4,s8,-1815
	mv	a3,s4
	addi	a2,s7,%lo(.LC29)
	addi	a0,s5,%lo(.LC30)
	call	printk
	lw	a1,1744(s10)
	lui	a0,%hi(.LC123)
	addi	a0,a0,%lo(.LC123)
	call	PRINTK_FLOAT
	lui	s1,%hi(.LC32)
	addi	a0,s1,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a5,s9,.L666
	lw	a1,8(s3)
	addi	a4,s8,-1814
	mv	a3,s4
	addi	a2,s7,%lo(.LC29)
	addi	a0,s5,%lo(.LC30)
	call	printk
	lw	a5,780(s10)
	lw	a2,680(s10)
	lw	a3,684(s10)
	lw	a1,952(s10)
	lui	a0,%hi(.LC124)
	mv	a4,s11
	addi	a0,a0,%lo(.LC124)
	call	PRINTK_FLOAT
	addi	a0,s1,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a5,s9,.L666
	lw	a1,8(s3)
	addi	a4,s8,-1812
	mv	a3,s4
	addi	a2,s7,%lo(.LC29)
	addi	a0,s5,%lo(.LC30)
	call	printk
	lw	a3,-196(s0)
	lw	a2,-168(s0)
	lw	a1,-132(s0)
	lui	a0,%hi(.LC125)
	addi	a0,a0,%lo(.LC125)
	call	PRINTK_FLOAT
	addi	a0,s1,%lo(.LC32)
	call	printk
	.align	1
.L666:
	lw	a4,152(s10)
	li	a5,1
	ble	a4,a5,.L568
	lw	a5,740(s10)
	bne	a5,zero,.L568
	lbu	a5,744(s10)
	bne	a5,zero,.L568
	addi	s1,s10,128
	lw	a5,84(s1)
	li	a0,1000
	div	a5,a5,a0
	lw	a0,96(s1)
	lw	s3,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	mul	a5,a5,a0
	lw	a0,76(s1)
	div	a0,a5,a0
	call	__floatsisf
	sw	a0,-176(s0)
	lw	a0,80(s1)
	call	__floatsisf
	mv	a1,a0
	lw	a0,-176(s0)
	call	__divsf3
	mv	s4,a0
	lw	a0,-168(s0)
	call	__floatunsisf
	mv	s1,a0
	mv	a0,s6
	call	__floatunsisf
	mv	a1,a0
	mv	a0,s1
	call	__divsf3
	li	t1,2
	sw	zero,756(s10)
	sw	zero,752(s10)
	mv	s1,a0
	bgtu	s3,t1,.L665
	lui	s3,%hi(CDC_LOG_LEVEL_NAME)
	lui	s5,%hi(.LANCHOR0+780)
	addi	s3,s3,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s3)
	addi	s5,s5,%lo(.LANCHOR0+780)
	lui	s9,%hi(.LC29)
	lui	s8,%hi(.LC30)
	li	a4,212
	mv	a3,s5
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	mv	a0,s1
	call	__extendsfdf2
	sw	a0,-208(s0)
	mv	a0,s4
	sw	a1,-204(s0)
	call	__extendsfdf2
	sw	a0,-184(s0)
	sw	a1,-180(s0)
	lw	a0,-176(s0)
	call	__extendsfdf2
	lw	a3,712(s10)
	lw	a5,-180(s0)
	sw	a3,4(sp)
	lbu	a3,148(s10)
	mv	a2,a0
	lw	a6,-208(s0)
	lw	a7,-204(s0)
	lw	a4,-184(s0)
	lui	a0,%hi(.LC126)
	addi	a0,a0,%lo(.LC126)
	sw	a3,0(sp)
	mv	a3,a1
	call	PRINTK_FLOAT
	lui	s7,%hi(.LC32)
	addi	a0,s7,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	t1,2
	bgtu	a5,t1,.L665
	lw	a1,8(s3)
	li	a4,214
	mv	a3,s5
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a4,756(s10)
	lw	a3,228(s10)
	lbu	a2,150(s10)
	lbu	a1,149(s10)
	lui	a0,%hi(.LC127)
	addi	a0,a0,%lo(.LC127)
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	t1,2
	bgtu	a5,t1,.L665
	lw	a1,8(s3)
	li	a4,216
	mv	a3,s5
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a2,384(s10)
	lw	a1,160(s10)
	lui	a0,%hi(.LC128)
	addi	a0,a0,%lo(.LC128)
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC32)
	call	printk
	.align	1
.L665:
	lbu	a5,148(s10)
	lui	s5,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a5,zero,.L571
	lw	a2,712(s10)
	li	a1,1
	bgtu	a2,a1,.L572
	lbu	a4,149(s10)
	beq	a4,zero,.L573
	lw	a3,152(s10)
	li	a4,5
	ble	a3,a4,.L574
	bne	a2,zero,.L574
	lw	a4,696(s10)
	lw	a4,20(a4)
	lw	a3,0(a4)
	lbu	a3,2(a3)
	bne	a3,zero,.L574
	lw	a3,4(a4)
	lbu	a3,2(a3)
	bne	a3,zero,.L574
	lw	a5,8(a4)
	lbu	a5,2(a5)
	bne	a5,zero,.L578
	lw	a4,12(a4)
	lbu	a4,2(a4)
	bne	a4,zero,.L574
	lui	a5,%hi(.LC129)
	mv	a0,s1
	sb	a1,150(s10)
	sw	zero,228(s10)
	lw	a1,%lo(.LC129)(a5)
	call	__ltsf2
	blt	a0,zero,.L580
	li	a5,1
	sw	a5,752(s10)
	j	.L582
	.align	1
.L538:
	lw	a4,1064(s10)
	beq	a4,zero,.L533
	li	a4,2
	bgtu	a5,a4,.L533
	lw	s4,152(s10)
	lw	a5,920(s10)
	lw	a4,1456(s10)
	sub	a5,s4,a5
	bleu	a5,a4,.L533
	lw	a5,1460(s10)
	bgeu	a5,s11,.L533
	lw	a5,904(s10)
	beq	a5,zero,.L543
	lw	a1,1564(s10)
	lw	a0,732(s10)
	call	__mulsf3
	mv	a1,a0
	lw	a0,1768(s10)
	call	__ltsf2
	bge	a0,zero,.L543
	addi	s11,s11,-1
	j	.L533
	.align	1
.L543:
	lw	a5,888(s10)
	beq	a5,zero,.L545
	lea.d	a5,s10,a5
	lw	a5,1468(a5)
	.align	1
.L777:
	add	s11,s11,a5
	li	a5,1
	sw	s4,920(s10)
	sw	a5,1748(s10)
	j	.L533
	.align	1
.L545:
	beq	s3,zero,.L546
	.align	1
.L776:
	lw	a5,1464(s10)
	j	.L777
	.align	1
.L546:
	lw	a1,1560(s10)
	lw	a0,732(s10)
	call	__mulsf3
	mv	a1,a0
	lw	a0,1768(s10)
	call	__ltsf2
	bge	a0,zero,.L533
	bne	s2,zero,.L776
	beq	s1,zero,.L533
	j	.L776
	.align	1
.L768:
	addi	s11,s11,-1
	j	.L557
	.align	1
.L558:
	lw	a2,-156(s0)
	beqc	a2,2,.L562
	.align	1
.L559:
	lw	a3,-148(s0)
	sw	a3,720(s10)
	j	.L563
	.align	1
.L564:
	lw	a5,372(s10)
	lw	s1,364(s10)
	sw	a5,-132(s0)
	sw	s1,-168(s0)
	j	.L565
	.align	1
.L578:
	li	a5,0
	sb	zero,150(s10)
	.align	1
.L582:
	lw	a4,752(s10)
	snez	a4,a4
	sw	a4,756(s10)
	bne	a5,zero,.L584
	.align	1
.L573:
	mv	a1,s1
	mv	a0,s10
	call	fixStaticMbQpLevel
	.align	1
.L584:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a2,2
	bgtu	a5,a2,.L664
	lui	s2,%hi(CDC_LOG_LEVEL_NAME)
	lui	s3,%hi(.LANCHOR0+780)
	addi	s2,s2,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s2)
	addi	s3,s3,%lo(.LANCHOR0+780)
	lui	s9,%hi(.LC29)
	lui	s8,%hi(.LC30)
	li	a4,267
	mv	a3,s3
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	addi	a5,s10,128
	lw	a3,76(a5)
	lw	a4,80(a5)
	lw	a2,84(a5)
	lw	a1,96(a5)
	lui	a0,%hi(.LC136)
	addi	a0,a0,%lo(.LC136)
	call	PRINTK_FLOAT
	lui	s7,%hi(.LC32)
	addi	a0,s7,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a3,2
	bgtu	a5,a3,.L664
	lw	a1,8(s2)
	li	a4,268
	mv	a3,s3
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	mv	a0,s4
	call	__extendsfdf2
	sw	a0,-184(s0)
	sw	a1,-180(s0)
	lw	a0,-176(s0)
	call	__extendsfdf2
	sw	a0,-176(s0)
	mv	a0,s1
	sw	a1,-172(s0)
	call	__extendsfdf2
	lw	a5,-172(s0)
	mv	a2,a0
	lw	a6,-184(s0)
	lw	a7,-180(s0)
	lw	a4,-176(s0)
	lui	a0,%hi(.LC137)
	mv	a3,a1
	addi	a0,a0,%lo(.LC137)
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	s1,2
	bgtu	a5,s1,.L664
	lw	a1,8(s2)
	li	a4,269
	mv	a3,s3
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a1,-168(s0)
	lui	a0,%hi(.LC138)
	mv	a2,s6
	addi	a0,a0,%lo(.LC138)
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a2,2
	bgtu	a5,a2,.L664
	lw	a1,8(s2)
	li	a4,270
	mv	a3,s3
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a3,384(s10)
	lw	a2,160(s10)
	lw	a1,752(s10)
	lui	a0,%hi(.LC139)
	addi	a0,a0,%lo(.LC139)
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC32)
	call	printk
	.align	1
.L568:
	lui	s8,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	li	s7,2
	bgtu	a5,s7,.L664
	lui	s1,%hi(CDC_LOG_LEVEL_NAME)
	lui	s3,%hi(.LANCHOR0+752)
	addi	s1,s1,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s1)
	addi	s3,s3,%lo(.LANCHOR0+752)
	li	s6,4096
	lui	s5,%hi(.LC29)
	lui	s4,%hi(.LC30)
	addi	a4,s6,-1807
	mv	a3,s3
	addi	a2,s5,%lo(.LC29)
	addi	a0,s4,%lo(.LC30)
	call	printk
	addi	a5,s10,128
	lw	a4,80(a5)
	lw	a3,76(a5)
	lw	a2,84(a5)
	lw	a1,96(a5)
	lui	a0,%hi(.LC136)
	addi	a0,a0,%lo(.LC136)
	call	PRINTK_FLOAT
	lui	s2,%hi(.LC32)
	addi	a0,s2,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s8)
	bgtu	a5,s7,.L664
	lw	a1,8(s1)
	addi	a4,s6,-1805
	mv	a3,s3
	addi	a2,s5,%lo(.LC29)
	addi	a0,s4,%lo(.LC30)
	call	printk
	lw	a3,384(s10)
	lw	a2,160(s10)
	lw	a1,752(s10)
	lui	a0,%hi(.LC139)
	addi	a0,a0,%lo(.LC139)
	call	PRINTK_FLOAT
	addi	a0,s2,%lo(.LC32)
	call	printk
	.align	1
.L664:
	lw	a4,152(s10)
	li	a5,1
	sw	zero,944(s10)
	ble	a4,a5,.L607
	lw	a5,740(s10)
	bne	a5,zero,.L607
	lbu	a5,744(s10)
	bne	a5,zero,.L607
	lw	a5,504(s10)
	andi	a5,a5,-3
	bnec	a5,1,.L607
	lbu	s1,1060(s10)
	bnec	s1,1,.L608
	lw	a5,1744(s10)
	bne	a5,zero,.L608
	lbu	a5,148(s10)
	bnec	a5,2,.L608
	lw	a1,1568(s10)
	lw	a0,732(s10)
	call	__mulsf3
	mv	a1,a0
	lw	a0,1768(s10)
	call	__ltsf2
	bge	a0,zero,.L608
	addi	a1,s0,-132
	mv	a0,s10
	sw	s1,944(s10)
	call	rEncoderConfigVbr.constprop.0
	lw	s11,-132(s0)
	.align	1
.L608:
	lw	a5,1748(s10)
	bne	a5,zero,.L607
	lw	a5,904(s10)
	bne	a5,zero,.L607
	lbu	a5,148(s10)
	bne	a5,zero,.L607
	addi	a1,s0,-132
	mv	a0,s10
	call	rEncoderConfigVbr.constprop.0
	lw	s11,-132(s0)
	lw	s1,160(s10)
	ble	s1,s11,.L607
	lw	a1,1568(s10)
	lw	a0,732(s10)
	call	__mulsf3
	mv	a1,a0
	lw	a0,1768(s10)
	call	__gtsf2
	ble	a0,zero,.L607
	mv	s11,s1
	.align	1
.L607:
	lbu	a5,148(s10)
	bne	a5,zero,.L611
	lw	a5,780(s10)
	lw	a4,960(s10)
	sub	a5,a5,a4
	bge	s11,a5,.L611
	mv	s11,a5
	.align	1
.L611:
	lw	s1,-196(s0)
	lw	a5,736(s10)
	sub	a4,s10,s1
	addi	a4,a4,1
	lui	s1,%hi(CDC_GLOBAL_LOG_LEVEL)
	bne	a5,zero,.L613
	lw	a3,740(s10)
	bne	a3,zero,.L613
	lbu	a3,746(a4)
	beq	a3,zero,.L614
	.align	1
.L613:
	lbu	a3,748(a4)
	bge	s11,a3,.L615
	mv	s11,a3
	.align	1
.L615:
	lw	a1,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a2,3
	bgtu	a1,a2,.L614
	lui	a1,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a1,%lo(CDC_LOG_LEVEL_NAME)
	sw	a3,0(sp)
	sw	s11,4(sp)
	lui	a3,%hi(.LANCHOR0+752)
	lbu	a7,746(a4)
	lui	a2,%hi(.LC29)
	li	a4,4096
	lui	a0,%hi(.LC140)
	lw	a6,740(s10)
	lw	a1,12(a1)
	addi	a4,a4,-1774
	addi	a3,a3,%lo(.LANCHOR0+752)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC140)
	call	printk
	.align	1
.L614:
	lw	a5,1068(s10)
	beq	a5,zero,.L616
	lw	s2,384(s10)
	ble	s2,s11,.L617
	lbu	a5,148(s10)
	beq	a5,zero,.L618
	.align	1
.L617:
	lw	a5,372(s10)
	ble	a5,s11,.L616
	lbu	a5,148(s10)
	bnec	a5,2,.L616
	.align	1
.L618:
	lw	a1,1560(s10)
	lw	a0,732(s10)
	call	__mulsf3
	mv	a1,a0
	lw	a0,1768(s10)
	call	__gtsf2
	ble	a0,zero,.L616
	lw	a5,1164(s10)
	lbu	a4,148(s10)
	add	s11,s2,a5
	bnec	a4,2,.L621
	lw	a4,372(s10)
	add	s11,a5,a4
	.align	1
.L621:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	bgtu	a4,a5,.L616
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+752)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	addi	a4,a4,-1763
	addi	a3,a3,%lo(.LANCHOR0+752)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lw	a0,1768(s10)
	call	__extendsfdf2
	lw	a2,1164(s10)
	mv	a4,a0
	mv	a5,a1
	lui	a0,%hi(.LC141)
	lw	a1,152(s10)
	addi	a0,a0,%lo(.LC141)
	mv	a3,s11
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L616:
	lbu	a5,1668(s10)
	beq	a5,zero,.L622
	lbu	a5,1669(s10)
	bnec	a5,3,.L623
	.align	1
.L626:
	lbu	a5,1693(s10)
	.align	1
.L632:
	sw	a5,800(s10)
	lbu	a5,1792(s10)
	bne	a5,zero,.L633
	lw	a5,204(s10)
	lw	a4,152(s10)
	slli	a5,a5,2
	ble	a4,a5,.L633
	lw	s4,712(s10)
	li	a5,2
	bgtu	s4,a5,.L634
	lbu	a5,148(s10)
	bnec	a5,2,.L634
	lw	s2,800(s10)
	lw	s3,1676(s10)
	sub	a5,s11,s2
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	blt	a5,s3,.L634
	lui	s5,%hi(.LC142)
	lw	a1,%lo(.LC142)(s5)
	lw	a0,1768(s10)
	call	__mulsf3
	lw	a1,%lo(.LC142)(s5)
	call	__mulsf3
	mv	s5,a0
	lw	a0,1684(s10)
	call	__floatsisf
	lui	a5,%hi(.LC143)
	lw	a1,%lo(.LC143)(a5)
	call	__divsf3
	lui	a5,%hi(.LC112)
	lw	a1,%lo(.LC112)(a5)
	call	__addsf3
	mv	s6,a0
	lw	a0,208(s10)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s6
	call	__mulsf3
	mv	a1,a0
	mv	a0,s5
	call	__ltsf2
	bge	a0,zero,.L634
	bge	s2,s11,.L636
	add	s11,s2,s3
	.align	1
.L637:
	li	a5,1
	sw	a5,788(s10)
	lw	a5,784(s10)
	addi	a5,a5,1
	sw	a5,784(s10)
	.align	1
.L634:
	li	a5,2
	bgtu	s4,a5,.L633
	lbu	a5,148(s10)
	bne	a5,zero,.L633
	lw	s2,780(s10)
	lw	s3,1680(s10)
	sub	a5,s11,s2
	srai	a4,a5,31
	xor	a5,a4,a5
	sub	a5,a5,a4
	blt	a5,s3,.L633
	lui	s4,%hi(.LC142)
	lw	a1,%lo(.LC142)(s4)
	lw	a0,1768(s10)
	call	__mulsf3
	lw	a1,%lo(.LC142)(s4)
	call	__mulsf3
	mv	s4,a0
	lw	a0,1684(s10)
	call	__floatsisf
	lui	a5,%hi(.LC143)
	lw	a1,%lo(.LC143)(a5)
	call	__divsf3
	lui	a5,%hi(.LC112)
	lw	a1,%lo(.LC112)(a5)
	call	__addsf3
	mv	s5,a0
	lw	a0,208(s10)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s5
	call	__mulsf3
	mv	a1,a0
	mv	a0,s4
	call	__ltsf2
	bge	a0,zero,.L633
	bge	s2,s11,.L639
	add	s11,s2,s3
	.align	1
.L633:
	lbu	s2,1695(s10)
	beq	s2,zero,.L622
	lw	a4,712(s10)
	li	a5,1
	bleu	a4,a5,.L622
	lui	s3,%hi(.LC142)
	lw	a1,%lo(.LC142)(s3)
	lw	a0,1768(s10)
	call	__mulsf3
	lw	a1,%lo(.LC142)(s3)
	call	__mulsf3
	mv	s3,a0
	lw	a0,208(s10)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__divsf3
	lui	a5,%hi(.LC143)
	lw	a1,%lo(.LC143)(a5)
	mv	s3,a0
	call	__mulsf3
	mv	s4,a0
	lw	a0,1688(s10)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s4
	call	__gtsf2
	ble	a0,zero,.L622
	mv	a0,s2
	call	__floatsisf
	mv	a1,s3
	call	__mulsf3
	mv	s2,a0
	mv	a0,s11
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__addsf3
	call	__fixsfsi
	mv	s11,a0
	.align	1
.L622:
	lw	s4,-152(s0)
	bge	s4,s11,.L641
	mv	s4,s11
	.align	1
.L641:
	lw	a3,-160(s0)
	ble	s4,a3,.L642
	mv	s4,a3
	.align	1
.L642:
	addi	a5,s10,384
	lw	a4,76(a5)
	lw	a2,-148(s0)
	sw	s4,4(a4)
	lw	a4,76(a5)
	sw	a2,8(a4)
	sw	s4,160(s10)
	sw	s4,12(a5)
	lbu	a5,1668(s10)
	beq	a5,zero,.L644
	lw	a3,712(s10)
	li	a4,1
	lbu	a5,1669(s10)
	bgtu	a3,a4,.L645
	beq	a5,zero,.L644
	lw	a5,204(s10)
	lw	a4,152(s10)
	slli	a5,a5,2
	ble	a4,a5,.L647
	lbu	a5,148(s10)
	bnec	a5,2,.L647
	lui	s2,%hi(.LC142)
	lw	a1,%lo(.LC142)(s2)
	lw	a0,1768(s10)
	call	__mulsf3
	lw	a1,%lo(.LC142)(s2)
	call	__mulsf3
	mv	s2,a0
	lw	a0,1684(s10)
	call	__floatsisf
	lui	a5,%hi(.LC143)
	lw	a1,%lo(.LC143)(a5)
	call	__divsf3
	lui	a5,%hi(.LC112)
	lw	a1,%lo(.LC112)(a5)
	call	__addsf3
	mv	s3,a0
	lw	a0,208(s10)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s3
	call	__mulsf3
	mv	a1,a0
	mv	a0,s2
	call	__ltsf2
	bge	a0,zero,.L647
	lw	a0,356(s10)
	call	__floatunsisf
	mv	s2,a0
	lw	a0,1672(s10)
	slli	a0,a0,3
	call	__floatunsisf
	lw	a1,-192(s0)
	mv	s3,a0
	call	__mulsf3
	mv	a1,a0
	mv	a0,s2
	call	__lesf2
	ble	a0,zero,.L649
	mv	a0,s3
	lw	a1,-188(s0)
	call	__mulsf3
	mv	a1,a0
	mv	a0,s2
	call	__gesf2
	blt	a0,zero,.L647
	.align	1
.L649:
	addi	a5,s10,768
	lw	a4,24(a5)
	lw	a3,12(a5)
	add	a4,a4,a3
	sw	a4,24(a5)
	lw	a4,28(a5)
	addi	a4,a4,1
	sw	a4,28(a5)
	.align	1
.L647:
	lw	a4,796(s10)
	beq	a4,zero,.L644
	li	a5,30
	remu	a5,a4,a5
	bne	a5,zero,.L644
	lw	a5,792(s10)
	lw	a3,-152(s0)
	divu	a5,a5,a4
	bge	a5,a3,.L651
	mv	a5,a3
	.align	1
.L651:
	lw	a2,-160(s0)
	ble	a5,a2,.L652
	mv	a5,a2
	.align	1
.L652:
	sw	a5,808(s10)
	li	a5,1
	sw	a5,804(s10)
	sw	zero,796(s10)
	sw	zero,792(s10)
	j	.L644
	.align	1
.L574:
	sb	zero,150(s10)
	j	.L582
	.align	1
.L580:
	li	a5,1
	sw	zero,752(s10)
	j	.L582
	.align	1
.L572:
	addi	a3,s10,128
	sw	a1,100(a3)
	lw	a1,32(a3)
	lw	a4,384(s10)
	li	a0,1000
	sub	a4,a1,a4
	sw	a4,752(s10)
	lw	a4,84(a3)
	lw	a3,24(a3)
	slli	a4,a4,1
	div	a4,a4,a0
	blt	a3,a4,.L585
	beqc	a2,4,.L585
	lw	a4,696(s10)
	lw	a4,20(a4)
	lw	a3,0(a4)
	lbu	a3,2(a3)
	beqc	a3,4,.L585
	lw	a3,4(a4)
	lbu	a3,2(a3)
	beqc	a3,4,.L585
	lw	a3,8(a4)
	lbu	a3,2(a3)
	beqc	a3,4,.L585
	lw	a4,12(a4)
	lbu	a4,2(a4)
	beqc	a4,4,.L585
	lw	a5,284(s10)
	addi	a5,a5,-1
	snez	a5,a5
	.align	1
.L585:
	lw	a4,192(s10)
	lw	s2,1972(s10)
	addi	a4,a4,-1
	blt	a1,a4,.L586
	beq	a5,zero,.L586
	lui	s3,%hi(.LC130)
	mv	a0,s1
	call	__extendsfdf2
	lw	s8,%lo(.LC130)(s3)
	lw	s9,%lo(.LC130+4)(s3)
	mv	a2,s8
	mv	a3,s9
	call	__gedf2
	bge	a0,zero,.L587
	mv	a0,s4
	call	__extendsfdf2
	mv	a2,s8
	mv	a3,s9
	call	__gedf2
	blt	a0,zero,.L586
	.align	1
.L587:
	bge	s2,zero,.L589
	li	s2,0
	.align	1
.L589:
	addi	s2,s2,1
	li	a5,3
	sw	s2,1972(s10)
	ble	s2,a5,.L590
	mv	a0,s4
	call	__extendsfdf2
	lw	a2,%lo(.LC130)(s3)
	lw	a3,%lo(.LC130+4)(s3)
	call	__gedf2
	mv	a5,s4
	bge	a0,zero,.L591
	mv	a5,s1
	.align	1
.L591:
	sw	a5,1976(s10)
	.align	1
.L590:
	lw	a4,1972(s10)
	slti	a5,a4,-3
	xori	a5,a5,1
	sb	a5,1988(s10)
	li	a5,-3
	blt	a4,a5,.L594
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s5)
	li	a5,2
	bgtu	a4,a5,.L594
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+804)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	li	a4,191
	addi	a3,a3,%lo(.LANCHOR0+804)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	mv	a0,s1
	call	__extendsfdf2
	sw	a0,-184(s0)
	mv	a0,s4
	sw	a1,-180(s0)
	call	__extendsfdf2
	lw	a4,-184(s0)
	mv	a2,a0
	mv	a3,a1
	lw	a5,-180(s0)
	lw	a1,152(s10)
	lui	a0,%hi(.LC131)
	addi	a0,a0,%lo(.LC131)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L594:
	mv	a0,s10
	call	fixMoveToStaticQp
	lw	a5,752(s10)
	snez	a5,a5
	sw	a5,756(s10)
	j	.L584
	.align	1
.L586:
	mv	s7,s2
	ble	s2,zero,.L592
	li	s7,0
	.align	1
.L592:
	addi	a5,s7,-1
	li	a4,-3
	sw	a5,1972(s10)
	blt	a5,a4,.L593
	lw	a0,1976(s10)
	call	__extendsfdf2
	lui	a5,%hi(.LC130)
	lw	a2,%lo(.LC130)(a5)
	lw	a3,%lo(.LC130+4)(a5)
	mv	s8,a0
	mv	s9,a1
	call	__subdf3
	mv	s2,a0
	addi	a0,s7,4
	mv	s3,a1
	call	__floatsidf
	mv	a2,a0
	mv	a3,a1
	mv	a0,s2
	mv	a1,s3
	call	__divdf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s9
	call	__subdf3
	call	__truncdfsf2
	sw	a0,1976(s10)
	j	.L590
	.align	1
.L593:
	mv	a3,zero
	sw	a3,1976(s10)
	j	.L590
	.align	1
.L571:
	li	a5,1
	mv	a0,s1
	sw	a5,756(s10)
	sw	zero,752(s10)
	call	__extendsfdf2
	lui	a5,%hi(.LC132)
	lw	a2,%lo(.LC132)(a5)
	lw	a3,%lo(.LC132+4)(a5)
	mv	s2,a0
	mv	s3,a1
	call	__gtdf2
	ble	a0,zero,.L595
	lui	a5,%hi(.LC133)
	lw	a2,%lo(.LC133)(a5)
	lw	a3,%lo(.LC133+4)(a5)
	mv	a0,s2
	mv	a1,s3
	call	__ltdf2
	bge	a0,zero,.L595
	sw	zero,756(s10)
	.align	1
.L595:
	lui	a5,%hi(.LC134)
	lw	a2,%lo(.LC134)(a5)
	lw	a3,%lo(.LC134+4)(a5)
	mv	a0,s2
	mv	a1,s3
	call	__gtdf2
	ble	a0,zero,.L598
	lui	a5,%hi(.LC130)
	lw	a2,%lo(.LC130)(a5)
	lw	a3,%lo(.LC130+4)(a5)
	mv	a0,s2
	mv	a1,s3
	call	__ltdf2
	blt	a0,zero,.L584
	.align	1
.L598:
	lw	a4,712(s10)
	li	a5,1
	bgtu	a4,a5,.L584
	lui	a5,%hi(.LC112)
	mv	a0,s1
	lw	a1,%lo(.LC112)(a5)
	call	__ltsf2
	blt	a0,zero,.L681
	lui	a5,%hi(.LC110)
	lw	s7,%lo(.LC110)(a5)
	.align	1
.L601:
	lui	a5,%hi(.LC135)
	lw	a2,%lo(.LC135)(a5)
	lw	a3,%lo(.LC135+4)(a5)
	mv	a0,s2
	mv	a1,s3
	call	__subdf3
	mv	s2,a0
	mv	a0,s7
	mv	s3,a1
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	mv	a0,s2
	mv	a1,s3
	call	__muldf3
	call	__fixdfsi
	sw	a0,752(s10)
	j	.L584
	.align	1
.L681:
	lui	a5,%hi(.LC109)
	lw	s7,%lo(.LC109)(a5)
	j	.L601
	.align	1
.L623:
	bnec	a5,2,.L625
	lw	a5,804(s10)
	beq	a5,zero,.L626
	lw	a5,808(s10)
	lw	a3,-152(s0)
	bge	a5,a3,.L627
	mv	a5,a3
	.align	1
.L627:
	lbu	a4,1694(s10)
	ble	a5,a4,.L632
	mv	a5,a4
	j	.L632
	.align	1
.L625:
	beq	a5,zero,.L629
	lw	a5,804(s10)
	bne	a5,zero,.L630
	.align	1
.L629:
	lw	a5,780(s10)
	j	.L632
	.align	1
.L630:
	lw	a5,808(s10)
	lw	a2,-152(s0)
	bge	a5,a2,.L631
	mv	a5,a2
	.align	1
.L631:
	lw	a3,-160(s0)
	ble	a5,a3,.L632
	mv	a5,a3
	j	.L632
	.align	1
.L636:
	sub	s11,s2,s3
	j	.L637
	.align	1
.L639:
	sub	s11,s2,s3
	j	.L633
	.align	1
.L645:
	bne	a5,zero,.L647
	.align	1
.L644:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	s9,2
	bgtu	a5,s9,.L662
	lui	s2,%hi(CDC_LOG_LEVEL_NAME)
	lui	s3,%hi(.LANCHOR0+752)
	addi	s2,s2,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s2)
	addi	s3,s3,%lo(.LANCHOR0+752)
	li	s8,4096
	lui	s7,%hi(.LC29)
	lui	s6,%hi(.LC30)
	mv	a3,s3
	addi	a2,s7,%lo(.LC29)
	addi	a4,s8,-1697
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	a4,1056(s10)
	lw	a0,732(s10)
	sw	a4,-152(s0)
	call	__extendsfdf2
	lw	a4,-152(s0)
	mv	a2,a0
	mv	a3,a1
	lui	a0,%hi(.LC144)
	lbu	a1,1048(s10)
	addi	a0,a0,%lo(.LC144)
	call	PRINTK_FLOAT
	lui	s5,%hi(.LC32)
	addi	a0,s5,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s9,.L662
	lw	a1,8(s2)
	addi	a4,s8,-1695
	mv	a3,s3
	addi	a2,s7,%lo(.LC29)
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	a2,-148(s0)
	lui	a0,%hi(.LC145)
	mv	a1,s4
	addi	a0,a0,%lo(.LC145)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s9,.L662
	lw	a1,8(s2)
	addi	a4,s8,-1694
	mv	a3,s3
	addi	a2,s7,%lo(.LC29)
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	a2,1456(s10)
	lw	a1,920(s10)
	lui	a0,%hi(.LC146)
	addi	a0,a0,%lo(.LC146)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s9,.L662
	lw	a1,8(s2)
	addi	a4,s8,-1692
	mv	a3,s3
	addi	a2,s7,%lo(.LC29)
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	a0,1768(s10)
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	lui	a0,%hi(.LC147)
	lw	a1,1460(s10)
	addi	a0,a0,%lo(.LC147)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s9,.L662
	lw	a1,8(s2)
	addi	a4,s8,-1690
	mv	a3,s3
	addi	a2,s7,%lo(.LC29)
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	a1,1464(s10)
	lui	a0,%hi(.LC148)
	addi	a0,a0,%lo(.LC148)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s9,.L662
	lw	a1,8(s2)
	addi	a4,s8,-1689
	mv	a3,s3
	addi	a2,s7,%lo(.LC29)
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	a2,872(s10)
	lw	a1,1452(s10)
	lui	a0,%hi(.LC149)
	addi	a0,a0,%lo(.LC149)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s9,.L662
	lw	a1,8(s2)
	addi	a4,s8,-1687
	mv	a3,s3
	addi	a2,s7,%lo(.LC29)
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	a2,912(s10)
	lw	a1,1444(s10)
	lui	a0,%hi(.LC150)
	addi	a0,a0,%lo(.LC150)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s9,.L662
	lw	a1,8(s2)
	addi	a4,s8,-1685
	mv	a3,s3
	addi	a2,s7,%lo(.LC29)
	addi	a0,s6,%lo(.LC30)
	call	printk
	lw	a2,888(s10)
	lw	a1,1748(s10)
	lui	a0,%hi(.LC151)
	addi	a0,a0,%lo(.LC151)
	call	PRINTK_FLOAT
	addi	a0,s5,%lo(.LC32)
	call	printk
	.align	1
.L662:
	lw	s1,-156(s0)
	bnec	s1,2,.L660
	lw	a5,160(s10)
	sw	a5,780(s10)
	.align	1
.L660:
	lw	a5,460(s10)
	lw	ra,236(sp)
	lw	a5,8(a5)
	lw	s0,232(sp)
	sw	a5,360(s10)
	lw	s1,228(sp)
	lw	s2,224(sp)
	lw	s3,220(sp)
	lw	s4,216(sp)
	lw	s5,212(sp)
	lw	s6,208(sp)
	lw	s7,204(sp)
	lw	s8,200(sp)
	lw	s9,196(sp)
	lw	s10,192(sp)
	lw	s11,188(sp)
	addi	sp,sp,240
	jr	ra
	.size	VbrOptGetTargetBitsAndQp, .-VbrOptGetTargetBitsAndQp
	.section	.rodata.str1.4
	.align	2
.LC154:
	.string	"iAvgMvx = %d, iAvgMvy = %d, fAvgMvFactor = %f, fMovingLevel = %f\n"
	.align	2
.LC155:
	.string	"FrameNum =%d, "
	.align	2
.LC156:
	.string	"mvLevelRatio[%d] = %3.2f, "
	.align	2
.LC159:
	.string	"fMovingLevelM1 = %f, fMovingLevelM2 = %f\n"
	.align	2
.LC160:
	.string	"intraMbRatio = %f, movingLevel = %f\n"
	.align	2
.LC161:
	.string	"intra_mb_num = %d, intra_mb_rate = %f\n"
	.align	2
.LC162:
	.string	"skipMbRatio = %f\n"
	.section	.srodata.cst4
	.align	2
.LC152:
	.word	1056964608
	.align	2
.LC153:
	.word	1065353216
	.align	2
.LC157:
	.word	1036831949
	.align	2
.LC158:
	.word	1028443341
	.text
	.align	1
	.globl	VbrOptFrameMovingLevelStat
	.type	VbrOptFrameMovingLevelStat, @function
VbrOptFrameMovingLevelStat:
	lbu	a5,148(a0)
	bnec	a5,2,.L779
	sw	zero,1796(a0)
	ret
	.align	1
.L779:
	addi	sp,sp,-80
	sw	ra,76(sp)
	sw	s0,72(sp)
	sw	s1,68(sp)
	addi	s0,sp,80
	sw	s2,64(sp)
	sw	s3,60(sp)
	sw	s4,56(sp)
	sw	s5,52(sp)
	sw	s10,32(sp)
	sw	s11,28(sp)
	sw	s6,48(sp)
	sw	s7,44(sp)
	sw	s8,40(sp)
	sw	s9,36(sp)
	li	a4,1
	addi	a5,a0,1792
	sw	a4,4(a5)
	mv	s1,a0
	lw	a0,32(a5)
	lw	a5,36(a5)
	lui	s3,%hi(.LC153)
	add	a0,a0,a5
	call	__floatsisf
	mv	s2,a0
	lw	a0,1156(s1)
	li	s5,2
	call	__floatsisf
	mv	a1,a0
	mv	a0,s2
	call	__divsf3
	lw	a1,1832(s1)
	mv	s11,a0
	lw	a0,%lo(.LC153)(s3)
	call	__subsf3
	lw	s2,1856(s1)
	mv	a1,s2
	mv	s4,a0
	lw	a0,%lo(.LC153)(s3)
	call	__subsf3
	mv	a1,a0
	mv	a0,s4
	call	__mulsf3
	mv	a1,s2
	call	__addsf3
	lui	s2,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	mv	s10,a0
	bgtu	a5,s5,.L782
	lui	s4,%hi(CDC_LOG_LEVEL_NAME)
	addi	s4,s4,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s4)
	lui	a3,%hi(.LANCHOR0+820)
	li	s9,4096
	lui	s8,%hi(.LC29)
	lui	s7,%hi(.LC30)
	addi	a3,a3,%lo(.LANCHOR0+820)
	addi	a4,s9,-1656
	addi	a2,s8,%lo(.LC29)
	addi	a0,s7,%lo(.LC30)
	call	printk
	mv	a0,s10
	call	__extendsfdf2
	sw	a0,-72(s0)
	mv	a0,s11
	sw	a1,-68(s0)
	call	__extendsfdf2
	lw	a2,1828(s1)
	mv	a5,a1
	mv	a4,a0
	lw	a6,-72(s0)
	lw	a7,-68(s0)
	lw	a1,1824(s1)
	lui	a0,%hi(.LC154)
	addi	a0,a0,%lo(.LC154)
	call	PRINTK_FLOAT
	lui	s6,%hi(.LC32)
	addi	a0,s6,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	lui	a2,%hi(.LANCHOR0+820)
	addi	a3,a2,%lo(.LANCHOR0+820)
	bgtu	a5,s5,.L782
	lw	a1,8(s4)
	addi	a4,s9,-1655
	addi	a2,s8,%lo(.LC29)
	addi	a0,s7,%lo(.LC30)
	call	printk
	lw	a1,152(s1)
	lui	a0,%hi(.LC155)
	addi	a0,a0,%lo(.LC155)
	call	PRINTK_FLOAT
	addi	a0,s6,%lo(.LC32)
	call	printk
	.align	1
.L782:
	lui	s6,%hi(.LANCHOR0+820)
	lui	s7,%hi(CDC_LOG_LEVEL_NAME)
	addi	s5,s1,1832
	li	s4,0
	addi	s6,s6,%lo(.LANCHOR0+820)
	addi	s7,s7,%lo(CDC_LOG_LEVEL_NAME)
	lui	s9,%hi(.LC29)
	lui	a6,%hi(.LC30)
	lui	s8,%hi(.LC156)
	.align	1
.L784:
	lw	a4,1120(s1)
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgt	a4,s4,.L786
	li	a4,2
	bgtu	a5,a4,.L787
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+820)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	addi	a4,a4,-1652
	addi	a3,a3,%lo(.LANCHOR0+820)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	lui	s4,%hi(.LC32)
	call	printk
	addi	a0,s4,%lo(.LC32)
	call	PRINTK_FLOAT
	addi	a0,s4,%lo(.LC32)
	call	printk
	.align	1
.L787:
	lw	s5,1856(s1)
	mv	a1,s5
	lw	a0,%lo(.LC153)(s3)
	call	__subsf3
	lw	s4,1864(s1)
	mv	a1,s4
	call	__subsf3
	lw	a1,1832(s1)
	mv	s6,a0
	lw	a0,%lo(.LC153)(s3)
	call	__subsf3
	mv	a1,a0
	mv	a0,s6
	call	__mulsf3
	mv	a1,s5
	call	__addsf3
	mv	a1,s4
	mv	s5,a0
	lw	a0,%lo(.LC153)(s3)
	lui	s3,%hi(.LC157)
	call	__subsf3
	lw	a1,%lo(.LC157)(s3)
	call	__mulsf3
	mv	a1,s5
	call	__addsf3
	mv	s4,a0
	lw	a0,712(s1)
	call	__floatunsisf
	lui	a5,%hi(.LC158)
	lw	a1,%lo(.LC158)(a5)
	call	__mulsf3
	mv	a1,s4
	call	__addsf3
	mv	a1,zero
	mv	s9,a0
	call	__ltsf2
	sw	s3,-72(s0)
	mv	a1,zero
	blt	a0,zero,.L788
	lui	a5,%hi(.LC152)
	mv	a0,s9
	lw	a1,%lo(.LC152)(a5)
	call	__gtsf2
	lui	a3,%hi(.LC152)
	lw	a1,%lo(.LC152)(a3)
	bgt	a0,zero,.L788
	mv	a1,s9
	.align	1
.L788:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	li	s8,2
	sw	a1,1860(s1)
	sw	a1,1868(s1)
	bgtu	a5,s8,.L778
	lui	s3,%hi(CDC_LOG_LEVEL_NAME)
	lui	s4,%hi(.LANCHOR0+820)
	addi	s3,s3,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s3)
	addi	s4,s4,%lo(.LANCHOR0+820)
	li	s7,4096
	lui	s6,%hi(.LC29)
	lui	s5,%hi(.LC30)
	addi	a4,s7,-1640
	mv	a3,s4
	addi	a2,s6,%lo(.LC29)
	addi	a0,s5,%lo(.LC30)
	call	printk
	mv	a0,s9
	call	__extendsfdf2
	lw	a2,-72(s0)
	sw	a0,-80(s0)
	mv	a0,s11
	sw	a1,-76(s0)
	lw	a1,%lo(.LC157)(a2)
	call	__mulsf3
	mv	a1,s10
	call	__addsf3
	call	__extendsfdf2
	lw	a5,-76(s0)
	mv	a2,a0
	lw	a4,-80(s0)
	lui	a0,%hi(.LC159)
	mv	a3,a1
	addi	a0,a0,%lo(.LC159)
	call	PRINTK_FLOAT
	lui	s9,%hi(.LC32)
	addi	a0,s9,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a5,s8,.L778
	lw	a1,8(s3)
	addi	a4,s7,-1639
	mv	a3,s4
	addi	a2,s6,%lo(.LC29)
	addi	a0,s5,%lo(.LC30)
	call	printk
	lw	a0,1860(s1)
	call	__extendsfdf2
	sw	a0,-72(s0)
	sw	a1,-68(s0)
	lw	a0,1856(s1)
	call	__extendsfdf2
	lw	a5,-68(s0)
	mv	a2,a0
	lw	a4,-72(s0)
	lui	a0,%hi(.LC160)
	mv	a3,a1
	addi	a0,a0,%lo(.LC160)
	call	PRINTK_FLOAT
	addi	a0,s9,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a5,s8,.L778
	lw	a1,8(s3)
	addi	a4,s7,-1638
	mv	a3,s4
	addi	a2,s6,%lo(.LC29)
	addi	a0,s5,%lo(.LC30)
	call	printk
	lw	a0,728(s1)
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	lui	a0,%hi(.LC161)
	lw	a1,724(s1)
	addi	a0,a0,%lo(.LC161)
	call	PRINTK_FLOAT
	addi	a0,s9,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s2)
	bgtu	a5,s8,.L778
	lw	a1,8(s3)
	addi	a4,s7,-1637
	mv	a3,s4
	addi	a2,s6,%lo(.LC29)
	addi	a0,s5,%lo(.LC30)
	call	printk
	lw	a0,1864(s1)
	call	__extendsfdf2
	mv	a2,a0
	lui	a0,%hi(.LC162)
	addi	a0,a0,%lo(.LC162)
	mv	a3,a1
	call	PRINTK_FLOAT
	addi	a0,s9,%lo(.LC32)
	call	printk
	.align	1
.L778:
	lw	ra,76(sp)
	lw	s0,72(sp)
	lw	s1,68(sp)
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
	addi	sp,sp,80
	jr	ra
	.align	1
.L786:
	li	a4,2
	bgtu	a5,a4,.L785
	lw	a1,8(s7)
	li	a4,4096
	addi	a0,a6,%lo(.LC30)
	addi	a4,a4,-1653
	mv	a3,s6
	addi	a2,s9,%lo(.LC29)
	call	printk
	lw	a0,0(s5)
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	addi	a0,s8,%lo(.LC156)
	mv	a1,s4
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	lui	a6,%hi(.LC30)
	.align	1
.L785:
	addi	s4,s4,1
	addi	s5,s5,4
	j	.L784
	.size	VbrOptFrameMovingLevelStat, .-VbrOptFrameMovingLevelStat
	.section	.rodata.str1.4
	.align	2
.LC164:
	.string	"bits = %d, vbvBufferBits = %d, totalR = %d, minBits = %d\n"
	.align	2
.LC166:
	.string	"curIAllocBits = %d, curPAllocBits = %d, Iratio = %d, Pratio = %d\n"
	.align	2
.LC167:
	.string	"cur_frm_idx = %d, periodInfoIdx = %d, PeriodFrameInfoList[%d] = %d\n"
	.align	2
.LC168:
	.string	"rcUpdateMovingLevel: movingLevel = %3.2f\n"
	.align	2
.LC169:
	.string	"rcUpdateMovingLevel: avgMoveLevelRatio = %3.2f\n"
	.align	2
.LC170:
	.string	"rcUpdateSliceQp: avgQpRatio = %d\n"
	.align	2
.LC171:
	.string	"%s: %s <%s:%u>: %3d,\n"
	.align	2
.LC172:
	.string	"%s: %s <%s:%u>: sliceType = %c,\n"
	.align	2
.LC173:
	.string	"%s: %s <%s:%u>: targetBits = %d,\n"
	.align	2
.LC174:
	.string	"%s: %s <%s:%u>: actBits = %d,\n"
	.align	2
.LC175:
	.string	"%s: %s <%s:%u>: fluctuation = %4.2f,\n"
	.align	2
.LC176:
	.string	"%s: %s <%s:%u>: qp = %d\n\n"
	.align	2
.LC179:
	.string	"LastFrameMoveLevel: %d\n"
	.align	2
.LC180:
	.string	"MoveToStaticFlag: %d\n"
	.align	2
.LC181:
	.string	"FrameMvLevelTh: [%3.2f,%3.2f,%3.2f,%3.2f,%3.2f,%3.2f,%3.2f,%3.2f]\n"
	.align	2
.LC182:
	.string	"cur_frm_idx: %d, movingLevel: %3.2f\n"
	.align	2
.LC183:
	.string	"CurFrameMoveLevel: %d, LastFrameMoveLevel: %d\n"
	.align	2
.LC184:
	.string	"ConstantLargeMoveNum: %d, ConstantLargeMoveNumTh: %d\n"
	.align	2
.LC189:
	.string	"curr_frm_idx = %d, sumBit = %d, maxInstantaneousBitRate = %3.2f\n"
	.align	2
.LC190:
	.string	"max_instaneousBR  %3.2f * pShBitRate->SmallTarBrRatio %3.2f = %3.2f\n"
	.align	2
.LC191:
	.string	"uConstantLargeMoveNum: %d\n"
	.align	2
.LC192:
	.string	"frameMvLevel: %3.2f, fStaticFrameLevelTh:%3.2f\n"
	.align	2
.LC193:
	.string	"uConstantStaticNum: %d\n"
	.align	2
.LC194:
	.string	"InstantaneousBitRate: %3.2f\n"
	.section	.srodata.cst4
	.align	2
.LC163:
	.word	1045220557
	.align	2
.LC165:
	.word	1065353216
	.align	2
.LC177:
	.word	981467136
	.align	2
.LC178:
	.word	1040187392
	.section	.srodata.cst8
	.align	3
.LC185:
	.word	0
	.word	1062207488
	.align	3
.LC186:
	.word	858993459
	.word	1072902963
	.align	3
.LC187:
	.word	0
	.word	1073217536
	.section	.srodata.cst4
	.align	2
.LC188:
	.word	1135738880
	.text
	.align	1
	.globl	VbrOptUpdataInfo
	.type	VbrOptUpdataInfo, @function
VbrOptUpdataInfo:
	addi	sp,sp,-160
	sw	s0,152(sp)
	sw	s2,144(sp)
	sw	s3,140(sp)
	sw	ra,156(sp)
	sw	s1,148(sp)
	sw	s4,136(sp)
	sw	s5,132(sp)
	sw	s6,128(sp)
	sw	s7,124(sp)
	sw	s8,120(sp)
	sw	s9,116(sp)
	sw	s10,112(sp)
	sw	s11,108(sp)
	addi	s0,sp,160
	lbu	s1,148(a0)
	li	a5,4096
	add	a5,a0,a5
	sw	s1,-72(s0)
	lw	s1,176(a0)
	lw	s4,460(a0)
	sh	zero,-1084(a5)
	lw	a5,1732(a0)
	sw	s1,-68(s0)
	mv	s3,a0
	li	s2,32
	beq	a5,zero,.L798
	mv	s2,s1
	bnec	a5,1,.L798
	li	s2,30
	.align	1
.L798:
	lbu	a3,1638(s3)
	li	a4,1
	bgtu	a3,a4,.L799
	lbu	a4,1636(s3)
	beq	a4,zero,.L799
	bne	a5,zero,.L799
	lbu	a5,1668(s3)
	beq	a5,zero,.L800
	lw	s2,808(s3)
	.align	1
.L941:
	lw	s1,-68(s0)
	bge	s2,s1,.L799
	mv	s2,s1
	.align	1
.L799:
	addi	a5,s3,384
	lw	s6,44(a5)
	lw	s5,48(a5)
	lw	a4,24(a5)
	add	s5,s6,s5
	addi	s5,s5,-1
	lw	s1,172(s3)
	mul	s5,s5,a4
	sw	s1,-84(s0)
	lw	s7,356(s3)
	lw	a5,16(a5)
	lw	s1,-72(s0)
	slli	s8,s5,8
	bnec	s1,2,.L803
	lw	a4,412(s3)
	.align	1
.L804:
	lui	s1,%hi(CDC_GLOBAL_LOG_LEVEL)
	add	a5,a5,a4
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	sw	a5,400(s3)
	li	a5,2
	bgtu	a4,a5,.L805
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+848)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	li	a4,1017
	addi	a3,a3,%lo(.LANCHOR0+848)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lw	a2,400(s3)
	lui	a0,%hi(.LC164)
	addi	a0,a0,%lo(.LC164)
	mv	a4,s8
	mv	a3,s5
	mv	a1,s7
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L805:
	lw	a0,400(s3)
	sub	a0,a0,s7
	bge	a0,s8,.L806
	mv	a0,s8
	.align	1
.L806:
	sw	a0,400(s3)
	call	__floatsisf
	mv	s7,a0
	mv	a0,s5
	call	__floatsisf
	mv	s8,a0
	mv	a0,s6
	call	__floatsisf
	mv	a1,s8
	call	__divsf3
	mv	a1,s7
	call	__mulsf3
	call	__fixsfsi
	mv	a1,s8
	lui	s5,%hi(.LC165)
	sw	a0,420(s3)
	lw	a0,%lo(.LC165)(s5)
	call	__divsf3
	mv	a1,s7
	call	__mulsf3
	call	__fixsfsi
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	sw	a0,424(s3)
	bgtu	a4,a5,.L807
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+848)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	li	a4,1026
	addi	a3,a3,%lo(.LANCHOR0+848)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lw	a3,428(s3)
	lw	a2,424(s3)
	lw	a1,420(s3)
	lui	a0,%hi(.LC166)
	addi	a0,a0,%lo(.LC166)
	li	a4,1
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L807:
	lbu	a5,148(s3)
	bnec	a5,2,.L808
	lw	a4,452(s3)
	.align	1
.L809:
	lw	a1,356(s3)
	bnec	a5,2,.L810
	lw	s7,1096(s3)
	lw	a5,472(s3)
	addi	s6,s3,472
	addi	s8,s3,468
	.align	1
.L811:
	addi	a2,s3,384
	li	a3,20
	mul	a5,a5,a3
	lw	a0,80(a2)
	mul	a3,a3,a0
	add	a4,a4,a5
	lw	a5,76(a2)
	lw	a2,64(a2)
	sw	a1,12(a5)
	add	a3,a2,a3
	lw	a2,1796(s3)
	beq	a2,zero,.L901
	lw	a2,1860(s3)
	.align	1
.L812:
	sw	a2,16(a5)
	li	a2,1
	sw	a2,0(a5)
	sw	a1,12(a4)
	lw	a2,8(a5)
	sw	a2,8(a4)
	lw	a2,0(a5)
	sw	a2,0(a4)
	lw	a2,4(a5)
	sw	a2,4(a4)
	lw	a2,16(a5)
	sw	a2,16(a4)
	lw	a0,12(a5)
	sw	a0,12(a3)
	lw	s9,8(a5)
	sub	a0,a0,s9
	call	__floatsisf
	mv	s10,a0
	mv	a0,s9
	call	__floatsisf
	mv	a1,a0
	mv	a0,s10
	call	__divsf3
	sw	a0,1788(s3)
	lw	a5,0(s6)
	sw	a5,0(s8)
	addi	a5,a5,1
	blt	a5,s7,.L813
	li	a5,0
	.align	1
.L813:
	sw	a5,0(s6)
	lw	a5,464(s3)
	lw	a4,1056(s3)
	addi	a5,a5,1
	bltu	a5,a4,.L814
	li	a5,0
	.align	1
.L814:
	sw	a5,464(s3)
	lw	a5,484(s3)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	addi	a5,a5,1
	sw	a5,484(s3)
	li	a5,2
	bgtu	a4,a5,.L815
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+860)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	li	a4,1071
	addi	a3,a3,%lo(.LANCHOR0+860)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lw	a5,464(s3)
	li	a2,20
	addi	a3,a5,-1
	mul	a5,a5,a2
	lw	a4,448(s3)
	lw	a1,152(s3)
	add	a5,a4,a5
	lw	a4,-8(a5)
	lui	a0,%hi(.LC167)
	addi	a0,a0,%lo(.LC167)
	mv	a2,a3
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L815:
	lw	s6,1180(s3)
	mv	a1,s6
	lw	a0,%lo(.LC165)(s5)
	call	__subsf3
	lw	s7,460(s3)
	lw	a1,16(s7)
	call	__mulsf3
	mv	s5,a0
	mv	a0,s6
	lw	a1,440(s3)
	call	__mulsf3
	mv	a1,a0
	mv	a0,s5
	call	__addsf3
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	s11,2
	sw	a0,440(s3)
	bgtu	a5,s11,.L817
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	lui	s8,%hi(.LANCHOR0+884)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s5)
	addi	s8,s8,%lo(.LANCHOR0+884)
	lui	s10,%hi(.LC29)
	lui	s9,%hi(.LC30)
	li	a4,1091
	mv	a3,s8
	addi	a2,s10,%lo(.LC29)
	addi	a0,s9,%lo(.LC30)
	call	printk
	lw	a0,16(s7)
	call	__extendsfdf2
	mv	a2,a0
	lui	a0,%hi(.LC168)
	mv	a3,a1
	addi	a0,a0,%lo(.LC168)
	call	PRINTK_FLOAT
	lui	s7,%hi(.LC32)
	addi	a0,s7,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s11,.L817
	lw	a1,8(s5)
	li	a4,1092
	mv	a3,s8
	addi	a2,s10,%lo(.LC29)
	addi	a0,s9,%lo(.LC30)
	call	printk
	mv	a0,s6
	call	__extendsfdf2
	mv	a2,a0
	lui	a0,%hi(.LC169)
	addi	a0,a0,%lo(.LC169)
	mv	a3,a1
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC32)
	call	printk
	.align	1
.L817:
	addi	a3,s3,384
	lw	a4,76(a3)
	lw	s5,1160(s3)
	lw	a4,4(a4)
	li	a5,16
	sub	a5,a5,s5
	mul	a5,a5,a4
	lw	a4,52(a3)
	mul	a4,s5,a4
	addi	a4,a4,8
	add	a5,a5,a4
	srli	a5,a5,4
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	sw	a5,52(a3)
	li	a5,2
	bgtu	a4,a5,.L819
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(a5)
	lui	a3,%hi(.LANCHOR0+904)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	li	a4,1108
	addi	a3,a3,%lo(.LANCHOR0+904)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lui	a0,%hi(.LC170)
	addi	a0,a0,%lo(.LC170)
	mv	a1,s5
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	.align	1
.L819:
	lw	a5,1088(s3)
	beq	a5,zero,.L898
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	s8,3
	bgtu	a5,s8,.L898
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	lw	a5,484(s3)
	addi	a1,s5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,12(a1)
	lui	a3,%hi(.LANCHOR0+920)
	lui	s6,%hi(.LC29)
	lui	a0,%hi(.LC171)
	addi	a5,a5,-1
	li	a4,1880
	addi	a3,a3,%lo(.LANCHOR0+920)
	addi	a2,s6,%lo(.LC29)
	addi	a0,a0,%lo(.LC171)
	lw	s7,460(s3)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	lui	s9,%hi(.LANCHOR0+920)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	addi	s9,s9,%lo(.LANCHOR0+920)
	bgtu	a5,s8,.L898
	lw	a1,12(s5)
	lbu	a4,148(s3)
	li	a5,73
	beqc	a4,2,.L822
	li	a5,80
	.align	1
.L822:
	lui	a0,%hi(.LC172)
	li	a4,1881
	mv	a3,s9
	addi	a2,s6,%lo(.LC29)
	addi	a0,a0,%lo(.LC172)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	s8,3
	bgtu	a5,s8,.L898
	lw	a5,8(s7)
	lw	a1,12(s5)
	lui	a0,%hi(.LC173)
	li	a4,1882
	mv	a3,s9
	addi	a2,s6,%lo(.LC29)
	addi	a0,a0,%lo(.LC173)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s8,.L898
	lw	a5,12(s7)
	lw	a1,12(s5)
	lui	a0,%hi(.LC174)
	li	a4,1883
	mv	a3,s9
	addi	a2,s6,%lo(.LC29)
	addi	a0,a0,%lo(.LC174)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s8,.L898
	lw	s10,8(s7)
	lw	a0,12(s7)
	sub	a0,a0,s10
	call	__floatsisf
	mv	s11,a0
	mv	a0,s10
	call	__floatsisf
	mv	a1,a0
	mv	a0,s11
	call	__divsf3
	call	__extendsfdf2
	mv	a6,a0
	mv	a7,a1
	lui	a0,%hi(.LC175)
	lw	a1,12(s5)
	li	a4,1884
	mv	a3,s9
	addi	a2,s6,%lo(.LC29)
	addi	a0,a0,%lo(.LC175)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s8,.L898
	lui	a0,%hi(.LC176)
	lw	a5,4(s7)
	lw	a1,12(s5)
	li	a4,1885
	mv	a3,s9
	addi	a2,s6,%lo(.LC29)
	addi	a0,a0,%lo(.LC176)
	call	printk
	.align	1
.L898:
	mv	a3,zero
	lw	a4,152(s3)
	sw	a3,1768(s3)
	bne	a4,zero,.L826
	sw	a3,1784(s3)
	sw	a3,1780(s3)
	sw	a3,1764(s3)
	sw	zero,872(s3)
	sw	zero,880(s3)
	sw	zero,888(s3)
	sw	zero,904(s3)
	sw	zero,876(s3)
	sw	zero,900(s3)
	sw	zero,912(s3)
	.align	1
.L826:
	lbu	a5,148(s3)
	bnec	a5,2,.L827
	sw	zero,908(s3)
	.align	1
.L827:
	lw	a5,1056(s3)
	addi	a5,a5,-1
	bgeu	a4,a5,.L905
	li	s7,0
	mv	s5,zero
	.align	1
.L829:
	lw	s6,1780(s3)
	mv	a1,s5
	mv	a0,s6
	call	__gtsf2
	ble	a0,zero,.L863
	mv	s5,s6
	.align	1
.L863:
	sw	s5,1780(s3)
	lw	a0,1768(s3)
	call	__extendsfdf2
	mv	s8,a0
	lw	a0,208(s3)
	lui	s5,%hi(.LC185)
	mv	s9,a1
	call	__floatsisf
	call	__extendsfdf2
	lw	a2,%lo(.LC185)(s5)
	lw	a3,%lo(.LC185+4)(s5)
	call	__muldf3
	lw	a2,%lo(.LC185)(s5)
	lw	a3,%lo(.LC185+4)(s5)
	call	__muldf3
	lui	a5,%hi(.LC186)
	lw	a2,%lo(.LC186)(a5)
	lw	a3,%lo(.LC186+4)(a5)
	mv	s10,a0
	mv	s11,a1
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s9
	call	__gtdf2
	ble	a0,zero,.L865
	lw	a5,1736(s3)
	addi	a5,a5,1
	sw	a5,1736(s3)
	.align	1
.L865:
	lui	a5,%hi(.LC187)
	lw	a2,%lo(.LC187)(a5)
	lw	a3,%lo(.LC187+4)(a5)
	mv	a0,s10
	mv	a1,s11
	call	__muldf3
	mv	a2,a0
	mv	a3,a1
	mv	a0,s8
	mv	a1,s9
	call	__gtdf2
	ble	a0,zero,.L867
	lw	a5,1740(s3)
	addi	a5,a5,1
	sw	a5,1740(s3)
	.align	1
.L867:
	lw	a4,152(s3)
	li	a5,395
	bne	a4,a5,.L869
	lw	a0,1736(s3)
	lui	s5,%hi(.LC188)
	call	__floatunsisf
	lw	a1,%lo(.LC188)(s5)
	call	__divsf3
	sw	a0,1772(s3)
	lw	a0,1740(s3)
	call	__floatunsisf
	lw	a1,%lo(.LC188)(s5)
	call	__divsf3
	sw	a0,1776(s3)
	.align	1
.L869:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	s10,2
	bgtu	a5,s10,.L895
	lui	s5,%hi(CDC_LOG_LEVEL_NAME)
	lui	s6,%hi(.LANCHOR0+936)
	addi	s5,s5,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s5)
	addi	s6,s6,%lo(.LANCHOR0+936)
	lui	s9,%hi(.LC29)
	lui	s8,%hi(.LC30)
	mv	a3,s6
	li	a4,1300
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a0,1780(s3)
	call	__extendsfdf2
	mv	a5,a1
	mv	a4,a0
	lw	a1,152(s3)
	lui	a0,%hi(.LC189)
	mv	a2,s7
	addi	a0,a0,%lo(.LC189)
	call	PRINTK_FLOAT
	lui	s7,%hi(.LC32)
	addi	a0,s7,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s10,.L895
	lw	a1,8(s5)
	li	a4,1302
	mv	a3,s6
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a5,1564(s3)
	lw	s11,732(s3)
	mv	a1,a5
	mv	a0,s11
	sw	a5,-80(s0)
	call	__mulsf3
	call	__extendsfdf2
	lw	a5,-80(s0)
	sw	a0,-96(s0)
	mv	a0,a5
	sw	a1,-92(s0)
	call	__extendsfdf2
	sw	a0,-80(s0)
	mv	a0,s11
	sw	a1,-76(s0)
	call	__extendsfdf2
	lw	a5,-76(s0)
	mv	a2,a0
	lw	a6,-96(s0)
	lw	a7,-92(s0)
	lw	a4,-80(s0)
	lui	a0,%hi(.LC190)
	mv	a3,a1
	addi	a0,a0,%lo(.LC190)
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s10,.L895
	lw	a1,8(s5)
	li	a4,1305
	mv	a3,s6
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a1,872(s3)
	lui	a0,%hi(.LC191)
	addi	a0,a0,%lo(.LC191)
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s10,.L895
	lw	a1,8(s5)
	li	a4,1306
	mv	a3,s6
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a0,1412(s3)
	call	__extendsfdf2
	sw	a0,-80(s0)
	sw	a1,-76(s0)
	lw	a0,1868(s3)
	call	__extendsfdf2
	lw	a5,-76(s0)
	mv	a2,a0
	lw	a4,-80(s0)
	lui	a0,%hi(.LC192)
	mv	a3,a1
	addi	a0,a0,%lo(.LC192)
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s10,.L895
	lw	a1,8(s5)
	li	a4,1307
	mv	a3,s6
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a1,880(s3)
	lui	a0,%hi(.LC193)
	addi	a0,a0,%lo(.LC193)
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s10,.L895
	lw	a1,8(s5)
	li	a4,1308
	mv	a3,s6
	addi	a2,s9,%lo(.LC29)
	addi	a0,s8,%lo(.LC30)
	call	printk
	lw	a0,1768(s3)
	call	__extendsfdf2
	mv	a2,a0
	lui	a0,%hi(.LC194)
	addi	a0,a0,%lo(.LC194)
	mv	a3,a1
	call	PRINTK_FLOAT
	addi	a0,s7,%lo(.LC32)
	call	printk
	.align	1
.L895:
	lw	a5,4(s4)
	lw	s1,-72(s0)
	bnec	s1,2,.L875
	sw	a5,372(s3)
	lw	a5,12(s4)
	sw	a5,364(s3)
	.align	1
.L876:
	lw	a5,16(s4)
	lw	a4,1052(s3)
	sw	a5,996(s3)
	li	a5,1601536
	addi	a5,a5,-1537
	bgtu	a4,a5,.L797
	lw	a4,1732(s3)
	li	a5,1
	bgtu	a4,a5,.L797
	lw	s1,-68(s0)
	bge	s2,s1,.L878
	mv	s2,s1
	.align	1
.L878:
	lw	a5,-84(s0)
	ble	a5,s2,.L879
	mv	a5,s2
	.align	1
.L879:
	lw	a3,176(s3)
	mv	a1,a3
	ble	a3,a5,.L880
	mv	a1,a5
	.align	1
.L880:
	bge	a3,a5,.L881
	mv	a3,a5
	.align	1
.L881:
	lw	a4,184(s3)
	mv	a2,a4
	ble	a4,a5,.L882
	mv	a2,a5
	.align	1
.L882:
	bge	a4,a5,.L883
	mv	a4,a5
	.align	1
.L883:
	lbu	a5,148(s3)
	bnec	a5,2,.L884
	li	a5,4096
	add	a5,s3,a5
	lw	a6,356(s3)
	lw	a0,-1096(a5)
	bleu	a6,a0,.L886
	lbu	a6,1638(s3)
	li	a0,1
	bgtu	a6,a0,.L887
	sb	a0,-1084(a5)
	.align	1
.L887:
	lw	a5,196(s3)
	lw	a0,4(s4)
	bge	a5,a0,.L886
	add	a5,a5,a0
	srai	a5,a5,1
	sw	a5,196(s3)
	.align	1
.L886:
	lw	a0,1448(s3)
	lw	a5,204(s3)
	divu	a5,a5,a0
	lw	a0,908(s3)
	srli	a5,a5,1
	bleu	a0,a5,.L890
	addi	a5,s3,128
	lw	a0,72(a5)
	lw	a6,68(a5)
	addi	a0,a0,1
	addi	a6,a6,1
	sw	a6,68(a5)
	sw	a0,72(a5)
	.align	1
.L890:
	lw	a5,196(s3)
	bge	a5,a1,.L891
	mv	a5,a1
	.align	1
.L891:
	ble	a5,a3,.L892
	mv	a5,a3
	.align	1
.L892:
	sw	a5,196(s3)
	lw	a5,200(s3)
	bge	a5,a2,.L893
	mv	a5,a2
	.align	1
.L893:
	ble	a5,a4,.L894
	mv	a5,a4
	.align	1
.L894:
	sw	a5,200(s3)
	.align	1
.L797:
	lw	ra,156(sp)
	lw	s0,152(sp)
	lw	s1,148(sp)
	lw	s2,144(sp)
	lw	s3,140(sp)
	lw	s4,136(sp)
	lw	s5,132(sp)
	lw	s6,128(sp)
	lw	s7,124(sp)
	lw	s8,120(sp)
	lw	s9,116(sp)
	lw	s10,112(sp)
	lw	s11,108(sp)
	addi	sp,sp,160
	jr	ra
	.align	1
.L800:
	lbu	s2,1637(s3)
	j	.L941
	.align	1
.L803:
	lw	a4,416(s3)
	j	.L804
	.align	1
.L808:
	lw	a4,456(s3)
	j	.L809
	.align	1
.L810:
	lw	s7,1100(s3)
	lw	a5,480(s3)
	addi	s6,s3,480
	addi	s8,s3,476
	j	.L811
	.align	1
.L901:
	lui	a2,%hi(.LC163)
	lw	a2,%lo(.LC163)(a2)
	j	.L812
	.align	1
.L831:
	li	s5,20
	mul	s5,s8,s5
	lw	a5,448(s3)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	add	a5,a5,s5
	lw	a5,12(a5)
	add	s7,s7,a5
	li	a5,2
	bgtu	a4,a5,.L830
	lw	a1,8(s10)
	addi	a0,a6,%lo(.LC30)
	li	a4,1238
	mv	a3,s9
	addi	a2,s11,%lo(.LC29)
	call	printk
	lw	a5,448(s3)
	mv	a1,s8
	add	s5,a5,s5
	lw	a2,12(s5)
	addi	a0,s6,%lo(.LC66)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	lui	a6,%hi(.LC30)
	.align	1
.L830:
	addi	s8,s8,1
	.align	1
.L828:
	lw	s5,1056(s3)
	bgtu	s5,s8,.L831
	mv	a0,s7
	call	__floatunsisf
	mv	s8,a0
	mv	a0,s5
	call	__floatunsisf
	mv	s5,a0
	lw	a0,212(s3)
	li	a5,1000
	div	a0,a0,a5
	lui	s6,%hi(.LC177)
	call	__floatsisf
	mv	a1,a0
	mv	a0,s5
	call	__divsf3
	mv	a1,a0
	mv	a0,s8
	call	__divsf3
	lw	a1,%lo(.LC177)(s6)
	call	__mulsf3
	lw	a1,%lo(.LC177)(s6)
	call	__mulsf3
	lui	a5,%hi(.LC178)
	mv	s5,a0
	mv	a0,s8
	lw	a1,%lo(.LC178)(a5)
	call	__mulsf3
	lw	a1,%lo(.LC177)(s6)
	call	__mulsf3
	lw	a5,1064(s3)
	sw	a0,1784(s3)
	sw	s5,1768(s3)
	beq	a5,zero,.L829
	lw	a1,1408(s3)
	lw	a0,1860(s3)
	call	__gtsf2
	ble	a0,zero,.L936
	mv	a0,s5
	lw	a1,1764(s3)
	call	__gtsf2
	ble	a0,zero,.L936
	lw	s10,872(s3)
	addi	s10,s10,1
	.align	1
.L832:
	lw	a5,1076(s3)
	sw	s10,872(s3)
	beq	a5,zero,.L836
	sw	zero,896(s3)
	sw	zero,888(s3)
	lw	s8,460(s3)
	lbu	a5,148(s3)
	bnec	a5,2,.L837
	li	a2,16
	li	a1,0
	addi	a0,s3,924
	sw	zero,892(s3)
	call	memset
	.align	1
.L836:
	lw	a5,872(s3)
	lw	s6,1768(s3)
	sw	a5,876(s3)
	lw	a1,1412(s3)
	lw	a0,1868(s3)
	call	__ltsf2
	bge	a0,zero,.L937
	lw	a5,880(s3)
	lw	a4,1448(s3)
	addi	a5,a5,1
	sw	a5,880(s3)
	bgtu	a5,a4,.L859
	lw	a5,904(s3)
	bnec	a5,1,.L861
	j	.L862
	.align	1
.L905:
	lui	s9,%hi(.LANCHOR0+936)
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	li	s8,0
	li	s7,0
	addi	s9,s9,%lo(.LANCHOR0+936)
	addi	s10,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	s11,%hi(.LC29)
	lui	a6,%hi(.LC30)
	lui	s6,%hi(.LC66)
	j	.L828
	.align	1
.L936:
	li	s10,0
	j	.L832
	.align	1
.L837:
	addi	s9,s3,1524
	li	s6,0
	.align	1
.L846:
	li	a1,2
	lw	s11,16(s8)
	bgt	s6,a1,.L838
	mv	a0,s11
	lw	a1,0(s9)
	call	__gtsf2
	ble	a0,zero,.L839
	mv	a0,s11
	lw	a1,4(s9)
	call	__ltsf2
	bge	a0,zero,.L839
	lw	a5,1444(s3)
	bleu	s10,a5,.L839
	.align	1
.L842:
	srai	s6,s6,1
	addi	s6,s6,1
	sw	s6,896(s3)
	.align	1
.L845:
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	a5,2
	bgtu	a4,a5,.L897
	lui	s9,%hi(CDC_LOG_LEVEL_NAME)
	addi	s9,s9,%lo(CDC_LOG_LEVEL_NAME)
	lw	a1,8(s9)
	lui	a3,%hi(.LANCHOR0+964)
	lui	s11,%hi(.LC29)
	lui	s10,%hi(.LC30)
	addi	a3,a3,%lo(.LANCHOR0+964)
	li	a4,1166
	addi	a2,s11,%lo(.LC29)
	addi	a0,s10,%lo(.LC30)
	call	printk
	lw	a1,892(s3)
	lui	a0,%hi(.LC179)
	addi	a0,a0,%lo(.LC179)
	call	PRINTK_FLOAT
	lui	s6,%hi(.LC32)
	addi	a0,s6,%lo(.LC32)
	call	printk
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	lui	a2,%hi(.LANCHOR0+964)
	li	a5,2
	addi	a3,a2,%lo(.LANCHOR0+964)
	bgtu	a4,a5,.L897
	lw	a1,8(s9)
	li	a4,1167
	addi	a2,s11,%lo(.LC29)
	addi	a0,s10,%lo(.LC30)
	call	printk
	lw	a1,888(s3)
	lui	a0,%hi(.LC180)
	addi	a0,a0,%lo(.LC180)
	call	PRINTK_FLOAT
	addi	a0,s6,%lo(.LC32)
	call	printk
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	lui	a2,%hi(.LANCHOR0+964)
	li	a5,2
	addi	a3,a2,%lo(.LANCHOR0+964)
	bgtu	a4,a5,.L897
	lw	a1,8(s9)
	li	a4,1168
	addi	a2,s11,%lo(.LC29)
	addi	a0,s10,%lo(.LC30)
	call	printk
	lw	a0,1532(s3)
	call	__extendsfdf2
	sw	a0,-104(s0)
	sw	a1,-100(s0)
	lw	a0,1528(s3)
	call	__extendsfdf2
	sw	a0,-96(s0)
	sw	a1,-92(s0)
	lw	a0,1524(s3)
	call	__extendsfdf2
	sw	a0,-80(s0)
	sw	a1,-76(s0)
	lw	a0,1552(s3)
	call	__extendsfdf2
	sw	a0,32(sp)
	sw	a1,36(sp)
	lw	a0,1548(s3)
	call	__extendsfdf2
	sw	a0,24(sp)
	sw	a1,28(sp)
	lw	a0,1544(s3)
	call	__extendsfdf2
	sw	a0,16(sp)
	sw	a1,20(sp)
	lw	a0,1540(s3)
	call	__extendsfdf2
	sw	a0,8(sp)
	sw	a1,12(sp)
	lw	a0,1536(s3)
	call	__extendsfdf2
	lw	a6,-104(s0)
	sw	a0,0(sp)
	lw	a7,-100(s0)
	lw	a4,-96(s0)
	lw	a5,-92(s0)
	lw	a2,-80(s0)
	lw	a3,-76(s0)
	lui	a0,%hi(.LC181)
	addi	a0,a0,%lo(.LC181)
	sw	a1,4(sp)
	call	PRINTK_FLOAT
	addi	a0,s6,%lo(.LC32)
	call	printk
	.align	1
.L897:
	lw	s6,892(s3)
	lw	s9,896(s3)
	lw	a1,1524(s3)
	lw	a0,16(s8)
	call	__ltsf2
	bge	a0,zero,.L849
	beq	s6,zero,.L849
	bne	s9,zero,.L849
	lea.w	a5,s3,s6
	lw	a3,152(s3)
	lw	a4,920(a5)
	lw	a2,1504(a5)
	sub	a4,a3,a4
	bltu	a4,a2,.L849
	sw	s6,888(s3)
	sw	a3,920(a5)
	sw	zero,892(s3)
	.align	1
.L851:
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	li	s11,2
	bgtu	a5,s11,.L896
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a1,a5,%lo(CDC_LOG_LEVEL_NAME)
	lui	s6,%hi(.LANCHOR0+964)
	sw	a1,-80(s0)
	addi	s6,s6,%lo(.LANCHOR0+964)
	lw	a1,8(a1)
	lui	s10,%hi(.LC29)
	lui	s9,%hi(.LC30)
	li	a4,1188
	mv	a3,s6
	addi	a2,s10,%lo(.LC29)
	addi	a0,s9,%lo(.LC30)
	call	printk
	lw	a0,16(s8)
	call	__extendsfdf2
	mv	a2,a0
	mv	a3,a1
	lui	a0,%hi(.LC182)
	lw	a1,152(s3)
	addi	a0,a0,%lo(.LC182)
	call	PRINTK_FLOAT
	lui	s8,%hi(.LC32)
	addi	a0,s8,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s11,.L896
	lw	a1,-80(s0)
	li	a4,1190
	lw	a1,8(a1)
	mv	a3,s6
	addi	a2,s10,%lo(.LC29)
	addi	a0,s9,%lo(.LC30)
	call	printk
	lw	a2,892(s3)
	lw	a1,896(s3)
	lui	a0,%hi(.LC183)
	addi	a0,a0,%lo(.LC183)
	call	PRINTK_FLOAT
	addi	a0,s8,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s11,.L896
	lw	a1,-80(s0)
	li	a4,1192
	lw	a1,8(a1)
	mv	a3,s6
	addi	a2,s10,%lo(.LC29)
	addi	a0,s9,%lo(.LC30)
	call	printk
	lw	a2,1444(s3)
	lw	a1,872(s3)
	lui	a0,%hi(.LC184)
	addi	a0,a0,%lo(.LC184)
	call	PRINTK_FLOAT
	addi	a0,s8,%lo(.LC32)
	call	printk
	lw	a5,%lo(CDC_GLOBAL_LOG_LEVEL)(s1)
	bgtu	a5,s11,.L896
	lw	a1,-80(s0)
	li	a4,1194
	lw	a1,8(a1)
	mv	a3,s6
	addi	a2,s10,%lo(.LC29)
	addi	a0,s9,%lo(.LC30)
	call	printk
	lw	a1,888(s3)
	lui	a0,%hi(.LC180)
	addi	a0,a0,%lo(.LC180)
	call	PRINTK_FLOAT
	addi	a0,s8,%lo(.LC32)
	call	printk
	.align	1
.L896:
	lw	a5,888(s3)
	beq	a5,zero,.L836
	lw	a5,152(s3)
	sw	a5,952(s3)
	j	.L836
	.align	1
.L838:
	mv	a0,s11
	lw	a1,0(s9)
	call	__gtsf2
	ble	a0,zero,.L839
	mv	a1,s11
	lw	a0,4(s9)
	call	__gtsf2
	bgt	a0,zero,.L842
	.align	1
.L839:
	addi	s6,s6,2
	addi	s9,s9,8
	bnec	s6,8,.L846
	j	.L845
	.align	1
.L849:
	bgeu	s6,s9,.L852
	mv	s6,s9
	.align	1
.L852:
	sw	s6,892(s3)
	j	.L851
	.align	1
.L937:
	sw	zero,880(s3)
	sw	zero,904(s3)
	.align	1
.L861:
	sw	s6,1764(s3)
	j	.L829
	.align	1
.L859:
	li	a5,1
	sw	a5,904(s3)
	sw	zero,880(s3)
	.align	1
.L862:
	lw	a5,908(s3)
	addi	a5,a5,1
	sw	a5,908(s3)
	j	.L861
	.align	1
.L875:
	sw	a5,384(s3)
	lw	a5,12(s4)
	sw	a5,376(s3)
	j	.L876
	.align	1
.L884:
	bne	a5,zero,.L886
	li	a5,4096
	add	a5,s3,a5
	lw	a6,356(s3)
	lw	a0,-1092(a5)
	bleu	a6,a0,.L886
	lbu	a6,1638(s3)
	li	a0,1
	bgtu	a6,a0,.L889
	sb	a0,-1083(a5)
	.align	1
.L889:
	lw	a5,200(s3)
	lw	a0,4(s4)
	bge	a5,a0,.L886
	add	a5,a5,a0
	srai	a5,a5,1
	sw	a5,200(s3)
	j	.L886
	.size	VbrOptUpdataInfo, .-VbrOptUpdataInfo
	.align	1
	.globl	UpdatePSkipFrameVbrNode
	.type	UpdatePSkipFrameVbrNode, @function
UpdatePSkipFrameVbrNode:
	addi	a5,a0,384
	lw	a3,80(a5)
	li	a2,20
	mul	a3,a3,a2
	lw	a4,64(a5)
	add	a4,a4,a3
	li	a3,4096
	add	a3,a0,a3
	lw	a3,-1120(a3)
	sw	a3,12(a4)
	lw	a5,80(a5)
	lw	a4,1056(a0)
	addi	a5,a5,1
	bltu	a5,a4,.L943
	li	a5,0
	.align	1
.L943:
	sw	a5,464(a0)
	lw	a5,484(a0)
	addi	a5,a5,1
	sw	a5,484(a0)
	lui	a5,%hi(CDC_GLOBAL_LOG_LEVEL)
	lw	a4,%lo(CDC_GLOBAL_LOG_LEVEL)(a5)
	li	a5,2
	bgtu	a4,a5,.L947
	addi	sp,sp,-16
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	addi	s0,sp,16
	lui	a5,%hi(CDC_LOG_LEVEL_NAME)
	addi	a5,a5,%lo(CDC_LOG_LEVEL_NAME)
	mv	s1,a0
	lw	a1,8(a5)
	li	a4,4096
	lui	a3,%hi(.LANCHOR0+988)
	lui	a2,%hi(.LC29)
	lui	a0,%hi(.LC30)
	addi	a4,a4,-1534
	addi	a3,a3,%lo(.LANCHOR0+988)
	addi	a2,a2,%lo(.LC29)
	addi	a0,a0,%lo(.LC30)
	call	printk
	lw	a5,464(s1)
	li	a2,20
	addi	a3,a5,-1
	mul	a5,a5,a2
	lw	a4,448(s1)
	lw	a1,152(s1)
	add	a5,a4,a5
	lw	a4,-8(a5)
	lui	a0,%hi(.LC167)
	mv	a2,a3
	addi	a0,a0,%lo(.LC167)
	call	PRINTK_FLOAT
	lui	a0,%hi(.LC32)
	addi	a0,a0,%lo(.LC32)
	call	printk
	lw	ra,12(sp)
	lw	s0,8(sp)
	lw	s1,4(sp)
	addi	sp,sp,16
	jr	ra
	.align	1
.L947:
	ret
	.size	UpdatePSkipFrameVbrNode, .-UpdatePSkipFrameVbrNode
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC1:
	.word	5
	.word	10
	.word	16
	.word	32
	.word	48
	.word	0
	.word	0
	.word	0
.LC2:
	.word	1064849900
	.word	1064178811
	.word	1064514355
.LC3:
	.word	1045220557
	.word	1050253722
	.word	1045220557
.LC4:
	.word	1008981770
	.word	1022739087
	.word	1028443341
	.word	1036831949
	.word	1045220557
	.word	1050253722
	.word	1132462080
	.word	0
	.word	998445679
	.word	1006834287
	.word	1015222895
	.word	1023611503
	.word	1031865893
	.word	1036831949
	.word	1132462080
	.word	0
.LC5:
	.word	1057803469
	.word	1055286886
	.word	1053609165
	.word	1051931443
	.word	1050253722
	.word	1048576000
	.word	1045220557
	.word	0
	.word	1057803469
	.word	1055286886
	.word	1050924810
	.word	1045220557
	.word	1042536202
	.word	1039516303
	.word	1036831949
	.word	0
.LC6:
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1073741824
	.word	1073741824
	.word	0
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1065353216
	.word	1073741824
	.word	1073741824
	.word	1077936128
	.word	0
	.type	__FUNCTION__.17, @object
	.size	__FUNCTION__.17, 21
__FUNCTION__.17:
	.string	"rcGetVbvOneFrameBits"
	.zero	3
	.type	__FUNCTION__.16, @object
	.size	__FUNCTION__.16, 15
__FUNCTION__.16:
	.string	"scaleFrameBits"
	.zero	1
	.type	__FUNCTION__.10, @object
	.size	__FUNCTION__.10, 18
__FUNCTION__.10:
	.string	"fixMoveToStaticQp"
	.zero	2
	.type	__FUNCTION__.9, @object
	.size	__FUNCTION__.9, 18
__FUNCTION__.9:
	.string	"rEncoderConfigVbr"
	.zero	2
.LC0:
	.word	0
	.word	-1
	.word	-2
	.word	-2
	.word	-3
	.word	-4
	.type	__FUNCTION__.25, @object
	.size	__FUNCTION__.25, 17
__FUNCTION__.25:
	.string	"LoadQpMadSseInfo"
	.zero	3
	.type	__FUNCTION__.24, @object
	.size	__FUNCTION__.24, 19
__FUNCTION__.24:
	.string	"CalcRealInsBitRate"
	.zero	1
.LC7:
	.word	1028443341
	.word	1036831949
	.word	1045220557
	.word	1056964608
	.word	0
	.word	0
	.word	0
	.word	0
.LC8:
	.word	1028443341
	.word	1036831949
	.word	1041865114
	.word	1053609165
	.word	0
	.word	0
	.word	0
	.word	0
	.type	__FUNCTION__.23, @object
	.size	__FUNCTION__.23, 33
__FUNCTION__.23:
	.string	"setVbrOptinstantaneousDefaultVal"
	.zero	3
.LC9:
	.word	1045220557
	.word	1049582633
	.word	1048576000
	.word	1050253722
	.word	1050253722
	.word	1053609165
	.word	1051931443
	.word	1060320051
.LC10:
	.word	-2
	.word	-1
	.word	-3
	.word	-2
	.word	-4
	.word	-3
	.word	-6
	.word	-4
.LC11:
	.word	1
	.word	2
	.word	6
	.word	10
.LC13:
	.string	""
	.string	""
	.string	""
	.ascii	"\036<Zx\240\310\334\360\377"
	.ascii	"\003\007\013\r\021\025!)/;O\377"
	.type	__FUNCTION__.22, @object
	.size	__FUNCTION__.22, 26
__FUNCTION__.22:
	.string	"setVbrBreathOptDefaultVal"
	.zero	2
	.type	__FUNCTION__.21, @object
	.size	__FUNCTION__.21, 16
__FUNCTION__.21:
	.string	"VbrOptRcInitVbv"
	.type	__FUNCTION__.20, @object
	.size	__FUNCTION__.20, 20
__FUNCTION__.20:
	.string	"VbrOptRcInitVbrInfo"
	.type	__FUNCTION__.19, @object
	.size	__FUNCTION__.19, 25
__FUNCTION__.19:
	.string	"VbrOptRcVbvBitPoolUpdate"
	.zero	3
	.type	__FUNCTION__.15, @object
	.size	__FUNCTION__.15, 25
__FUNCTION__.15:
	.string	"rcGetVbcClipOneFrameBits"
	.zero	3
	.type	__FUNCTION__.13, @object
	.size	__FUNCTION__.13, 17
__FUNCTION__.13:
	.string	"getLastQpAndBits"
	.zero	3
	.type	__FUNCTION__.14, @object
	.size	__FUNCTION__.14, 16
__FUNCTION__.14:
	.string	"rcGetVbvSliceQp"
	.type	__FUNCTION__.18, @object
	.size	__FUNCTION__.18, 25
__FUNCTION__.18:
	.string	"VbrOptGetTargetBitsAndQp"
	.zero	3
	.type	__FUNCTION__.12, @object
	.size	__FUNCTION__.12, 23
__FUNCTION__.12:
	.string	"checkRencodeEveryFrame"
	.zero	1
	.type	__FUNCTION__.11, @object
	.size	__FUNCTION__.11, 14
__FUNCTION__.11:
	.string	"checkOverflow"
	.zero	2
	.type	__FUNCTION__.8, @object
	.size	__FUNCTION__.8, 27
__FUNCTION__.8:
	.string	"VbrOptFrameMovingLevelStat"
	.zero	1
	.type	__FUNCTION__.7, @object
	.size	__FUNCTION__.7, 12
__FUNCTION__.7:
	.string	"rcUpdateVbv"
	.type	__FUNCTION__.6, @object
	.size	__FUNCTION__.6, 21
__FUNCTION__.6:
	.string	"rcUpdateFrameVbrNode"
	.zero	3
	.type	__FUNCTION__.5, @object
	.size	__FUNCTION__.5, 20
__FUNCTION__.5:
	.string	"rcUpdateMovingLevel"
	.type	__FUNCTION__.4, @object
	.size	__FUNCTION__.4, 16
__FUNCTION__.4:
	.string	"rcUpdateSliceQp"
	.type	__FUNCTION__.3, @object
	.size	__FUNCTION__.3, 16
__FUNCTION__.3:
	.string	"printVbrLogInfo"
	.type	__FUNCTION__.2, @object
	.size	__FUNCTION__.2, 25
__FUNCTION__.2:
	.string	"calcInstantaneousBitrate"
	.zero	3
	.type	__FUNCTION__.1, @object
	.size	__FUNCTION__.1, 22
__FUNCTION__.1:
	.string	"calcMoveToStaticLevel"
	.zero	2
	.type	__FUNCTION__.0, @object
	.size	__FUNCTION__.0, 24
__FUNCTION__.0:
	.string	"UpdatePSkipFrameVbrNode"
	.ident	"GCC: (2024-02-02_nds32le-linux-glibc-v5d-bbc31ec98) 10.4.0"
	.section	.note.GNU-stack,"",@progbits
