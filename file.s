#NO_APP
	.file	"file.c"
	.text
#APP
	dc.b 0x4e, 0xF9
	dc.l 0x400 + _start
	dc.b 0x55, 0xAA, 0x01, 0x80
	dc.b 'D', 'E', 'F', 'E', 'N', 'D', 'E', 'R' 
	dc.l _start
	dc.l _bss_end
	dc.b 0x01
	dc.b 0x01
	dc.b 0x00, 0x00
	dc.l 0x00
	.globl	__modsi3
#NO_APP
	.align	2
	.type	getRandom, @function
getRandom:
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	lea (prev:w,%pc),%a3
	move.l (%a3),%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	lea (__modsi3:w,%pc),%a2
	pea 5003.w
	pea (%a0,%d1.l)
	jsr (%a2)
	addq.l #8,%sp
	move.l %d0,(%a3)
	pea 100.w
	move.l %d0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	lea (result:w,%pc),%a0
	move.l %d0,%d1
	subq.l #1,%d1
	move.l %d1,(%a0)
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	rts
	.size	getRandom, .-getRandom
	.align	2
	.type	GDP_DRAWTO, @function
GDP_DRAWTO:
	movem.l #14336,-(%sp)
#APP
| 264 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b -270.w,%d2
	move.b -272.w,%d0
#APP
| 267 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b -266.w,%d1
	and.l #255,%d0
	lsl.l #8,%d0
	and.l #255,%d2
	add.l %d2,%d0
	move.l 16(%sp),%d2
	sub.l %d0,%d2
	move.l %d2,%d0
	and.l #255,%d1
	move.l 20(%sp),%d4
	sub.l %d1,%d4
	move.l %d4,%d1
	cmp.l #255,%d2
	jgt .L3
	cmp.l #255,%d4
	jle .L11
.L3:
	move.l %d0,%d0
	jpl .L14
	addq.l #1,%d0
.L14:
	asr.l #1,%d0
	move.l %d1,%d1
	jpl .L15
	addq.l #1,%d1
.L15:
	asr.l #1,%d1
	move.w #2,%a0
.L4:
	move.b %d0,%d3
	neg.b %d3
	move.b %d1,%d2
	neg.b %d2
	jra .L9
.L12:
	move.w #1,%a0
.L9:
	move.w #-278,%a1
	tst.l %d0
	jle .L5
	tst.l %d1
	jle .L6
#APP
| 281 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,(%a1)
#APP
| 283 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d1,-274.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #17,-288.w
.L7:
	moveq #1,%d4
	cmp.l %a0,%d4
	jne .L12
	movem.l (%sp)+,#28
	rts
.L6:
#APP
| 287 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,(%a1)
#APP
| 289 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d2,-274.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #21,-288.w
	jra .L7
.L5:
	tst.l %d1
	jle .L8
#APP
| 295 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d3,(%a1)
#APP
| 297 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d1,-274.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #19,-288.w
	jra .L7
.L8:
#APP
| 301 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d3,(%a1)
#APP
| 303 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d2,-274.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #23,-288.w
	jra .L7
.L11:
	move.w #1,%a0
	jra .L4
	.size	GDP_DRAWTO, .-GDP_DRAWTO
	.align	2
	.type	CMDPRINT3, @function
CMDPRINT3:
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	move.l 12(%sp),%d0
	move.l 16(%sp),%d1
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d0
	move.b %d0,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d1,-266.w
	move.l 20(%sp),%a2
	lea (getRandom:w,%pc),%a3
.L17:
	move.b (%a2),%d0
	jne .L22
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	rts
.L22:
	cmp.b #-128,%d0
	jne .L18
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-192.w
.L18:
	cmp.b #-127,(%a2)
	jne .L19
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #4,-192.w
.L19:
	cmp.b #-123,(%a2)
	jne .L20
	jsr (%a3)
	and.l #-2147483633,%d0
	jge .L21
	subq.l #1,%d0
	moveq #-16,%d1
	or.l %d1,%d0
	addq.l #1,%d0
.L21:
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-192.w
.L20:
	move.b (%a2)+,%d0
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-288.w
	jra .L17
	.size	CMDPRINT3, .-CMDPRINT3
	.align	2
	.type	initGraphics, @function
initGraphics:
	lea (NKClib_page:w,%pc),%a0
	clr.l (%a0)
	move.b #17,-282.w
#APP
| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.w #-284,%a0
	move.b #0,(%a0)
#APP
| 552 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b (%a0),%d0
	and.b #-5,%d0
	move.b %d0,(%a0)
#APP
| 562 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b (%a0),%d0
	and.b #-33,%d0
	move.b %d0,(%a0)
	move.b #0,-318.w
#APP
| 664 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-184.w
#APP
| 665 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.w #-182,%a1
	move.b #0,(%a1)
#APP
| 665 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.w #-180,%a0
	move.b #0,(%a0)
#APP
| 667 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,(%a1)
#APP
| 667 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-1,(%a0)
#APP
| 669 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,(%a1)
#APP
| 669 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-8,(%a0)
#APP
| 671 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,(%a1)
#APP
| 671 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #56,(%a0)
#APP
| 673 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,(%a1)
#APP
| 673 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-64,(%a0)
#APP
| 675 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,(%a1)
#APP
| 675 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #7,(%a0)
#APP
| 677 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,(%a1)
#APP
| 677 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-57,(%a0)
#APP
| 679 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,(%a1)
#APP
| 679 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #63,(%a0)
#APP
| 681 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,(%a1)
#APP
| 681 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-110,(%a0)
#APP
| 683 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,(%a1)
#APP
| 683 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #36,(%a0)
#APP
| 685 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,(%a1)
#APP
| 685 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-40,(%a0)
#APP
| 687 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,(%a1)
#APP
| 687 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #24,(%a0)
#APP
| 689 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,(%a1)
#APP
| 689 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-64,(%a0)
#APP
| 691 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,(%a1)
#APP
| 691 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #3,(%a0)
#APP
| 693 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,(%a1)
#APP
| 693 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-61,(%a0)
#APP
| 695 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,(%a1)
#APP
| 695 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #27,(%a0)
#APP
| 697 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-190.w
#APP
| 698 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-192.w
	rts
	.size	initGraphics, .-initGraphics
	.globl	__umodsi3
	.globl	__udivsi3
	.globl	__divsi3
	.align	2
	.type	DebugPrintPos, @function
DebugPrintPos:
	lea (-108,%sp),%sp
	movem.l #16186,-(%sp)
	move.l 152(%sp),%d2
	move.l 160(%sp),%a4
	move.l 164(%sp),%d5
	move.l 168(%sp),%a0
	lea (consoleArgs:w,%pc),%a2
	move.l %d2,(%a2)
	move.l 156(%sp),4(%a2)
	clr.l 8(%a2)
	moveq #0,%d0
	lea (48,%sp),%a3
.L25:
	clr.b (%a3,%d0.l)
	addq.l #1,%d0
	moveq #10,%d1
	cmp.l %d0,%d1
	jne .L25
	moveq #1,%d0
	cmp.l %a0,%d0
	jeq .L46
	moveq #2,%d1
	cmp.l %a0,%d1
	jne .L47
.L32:
	move.b -282.w,%d3
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d2,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d2
	move.b %d2,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b 159(%sp),-266.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-288.w
	moveq #0,%d2
	lea (strlen:w,%pc),%a0
	move.l %a0,%d4
	move.l %a0,%a6
.L27:
	move.l %a4,-(%sp)
	move.l %d4,%a0
	jsr (%a0)
	addq.l #4,%sp
	cmp.l %d0,%d2
	jcs .L33
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #10,-288.w
	moveq #0,%d2
.L34:
	move.l %a4,-(%sp)
	jsr (%a6)
	addq.l #4,%sp
	cmp.l %d0,%d2
	jcs .L35
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-288.w
	move.l (consoleArgs+4:w,%pc),%d1
	move.l (%a2),%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d0
	move.b %d0,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d1,-266.w
	moveq #0,%d2
.L36:
	move.l %a4,-(%sp)
	jsr (%a6)
	addq.l #4,%sp
	cmp.l %d2,%d0
	jhi .L39
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #32,-288.w
	moveq #0,%d2
.L40:
	move.l %a3,-(%sp)
	jsr (%a6)
	addq.l #4,%sp
	cmp.l %d2,%d0
	jhi .L43
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d3,-282.w
	move.l 4(%a2),%d0
	subq.l #8,%d0
	jmi .L44
	move.l %d0,4(%a2)
.L24:
	movem.l (%sp)+,#23804
	lea (108,%sp),%sp
	rts
.L46:
	moveq #16,%d3
.L26:
	tst.l %d5
	jge .L48
	move.b #45,48(%sp)
	neg.l %d5
	moveq #1,%d6
.L28:
	and.l #255,%d3
	lea (47,%sp),%a1
	move.l %a1,44(%sp)
	lea (digits:w,%pc),%a0
	move.l %a0,%d7
	lea (__modsi3:w,%pc),%a0
	lea (__divsi3:w,%pc),%a6
.L29:
	move.l %d6,%d4
	addq.l #1,%d4
	move.l %d3,-(%sp)
	move.l %d5,-(%sp)
	move.l %a0,48(%sp)
	jsr (%a0)
	addq.l #8,%sp
	move.l %d7,%a1
	move.b (%a1,%d0.l),47(%sp,%d4.l)
	move.l %d3,-(%sp)
	move.l %d5,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,%d5
	move.l 40(%sp),%a0
	jne .L49
	clr.b 48(%sp,%d4.l)
	move.l %a3,%a6
	lea (%a3,%d6.l),%a0
.L30:
	move.l %d6,%d0
	sub.l %d5,%d0
	cmp.l %d0,%d5
	jge .L32
	move.b (%a6),%d0
	move.b (%a0),(%a6)+
	move.b %d0,(%a0)
	addq.l #1,%d5
	subq.l #1,%a0
	jra .L30
.L47:
	moveq #10,%d3
	jra .L26
.L48:
	moveq #0,%d6
	jra .L28
.L49:
	move.l %d4,%d6
	jra .L29
.L33:
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #10,-288.w
	addq.l #1,%d2
	jra .L27
.L35:
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #10,-288.w
	addq.l #1,%d2
	jra .L34
.L39:
	move.b (%a4,%d2.l),%d0
	move.b %d0,%d1
	add.b #-32,%d1
	cmp.b #95,%d1
	jhi .L37
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-288.w
.L38:
	addq.l #1,%d2
	jra .L36
.L37:
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #8,-288.w
	jra .L38
.L43:
	move.b (%a3,%d2.l),%d0
	move.b %d0,%d1
	add.b #-32,%d1
	cmp.b #95,%d1
	jhi .L41
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-288.w
.L42:
	addq.l #1,%d2
	jra .L40
.L41:
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #8,-288.w
	jra .L42
.L44:
	move.l #248,4(%a2)
	moveq #36,%d0
	add.l %d0,(%a2)
	jra .L24
	.size	DebugPrintPos, .-DebugPrintPos
	.align	2
	.globl	get_pc
	.type	get_pc, @function
get_pc:
#APP
| 149 "C:\src\NKC-SMEDLIBS-master\NKC_UTIL.h" 1
	lea get_pc,%a0
| 0 "" 2
| 150 "C:\src\NKC-SMEDLIBS-master\NKC_UTIL.h" 1
	movel %a0,%d0
| 0 "" 2
#NO_APP
	rts
	.size	get_pc, .-get_pc
	.align	2
	.globl	initRandomSeedCache
	.type	initRandomSeedCache, @function
initRandomSeedCache:
	movem.l #56,-(%sp)
	lea (gArray:w,%pc),%a3
	move.l #232000,%a2
	lea (__modsi3:w,%pc),%a4
.L53:
	pea 5003.w
	move.l %a2,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	pea 100.w
	move.l %d0,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.l %d0,(%a3)+
	lea (29,%a2),%a2
	cmp.l #246500,%a2
	jne .L53
	lea (result:w,%pc),%a0
	subq.l #1,%d0
	move.l %d0,(%a0)
	movem.l (%sp)+,#7168
	rts
	.size	initRandomSeedCache, .-initRandomSeedCache
	.align	2
	.globl	getRandomSeedCached
	.type	getRandomSeedCached, @function
getRandomSeedCached:
	pea 500.w
	move.l 8(%sp),-(%sp)
	lea (__modsi3:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	lsl.l #2,%d0
	lea (gArray:w,%pc),%a0
	move.l (%a0,%d0.l),%d0
	rts
	.size	getRandomSeedCached, .-getRandomSeedCached
	.align	2
	.globl	getRandomS
	.type	getRandomS, @function
getRandomS:
	move.l %a2,-(%sp)
	move.l 8(%sp),%d1
	move.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	add.l %d0,%a0
	lea (__modsi3:w,%pc),%a2
	pea 5003.w
	pea (%a0,%d1.l)
	jsr (%a2)
	addq.l #8,%sp
	pea 100.w
	move.l %d0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	lea (result:w,%pc),%a0
	move.l %d0,%d1
	subq.l #1,%d1
	move.l %d1,(%a0)
	move.l (%sp)+,%a2
	rts
	.size	getRandomS, .-getRandomS
	.align	2
	.globl	__divsi3
	.type	__divsi3, @function
__divsi3:
#APP
| 4 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	movel %d2,%sp@-
| 0 "" 2
| 5 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	moveq #1,%d2
| 0 "" 2
| 6 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	movel %sp@(12),%d1
| 0 "" 2
| 7 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	bpls L1
| 0 "" 2
| 8 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	negl %d1
| 0 "" 2
| 9 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	negb %d2
| 0 "" 2
| 12 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	L1:movel %sp@(8),%d0
| 0 "" 2
| 13 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	bpls L2
| 0 "" 2
| 14 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	negl %d0
| 0 "" 2
| 15 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	negb %d2
| 0 "" 2
| 18 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	L2:movel %d1,%sp@-
| 0 "" 2
| 19 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	movel %d0,%sp@-
| 0 "" 2
| 22 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	jsr __udivsi3
| 0 "" 2
| 24 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	addql #8,%sp
| 0 "" 2
| 25 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	tstb %d2
| 0 "" 2
| 26 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	bpls L3
| 0 "" 2
| 27 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	negl %d0
| 0 "" 2
| 30 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	L3:movel %sp@+,%d2
| 0 "" 2
| 31 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	rts
| 0 "" 2
| 35 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	__udivsi3:movel %d2,%sp@-
| 0 "" 2
| 36 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	movel %sp@(12),%d1
| 0 "" 2
| 37 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	movel %sp@(8),%d0
| 0 "" 2
| 38 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	cmpil #65536,%d1
| 0 "" 2
| 39 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	bccs L3u
| 0 "" 2
| 40 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	movel %d0,%d2
| 0 "" 2
| 41 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	clrw %d2
| 0 "" 2
| 42 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	swap %d2
| 0 "" 2
| 43 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	divuw %d1,%d2
| 0 "" 2
| 44 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	movew %d2,%d0
| 0 "" 2
| 45 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	swap %d0
| 0 "" 2
| 46 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	movew %sp@(10),%d2
| 0 "" 2
| 47 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	divuw %d1,%d2
| 0 "" 2
| 48 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	movew %d2,%d0
| 0 "" 2
| 49 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	bras L6u
| 0 "" 2
| 52 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	L3u:movel %d1,%d2
| 0 "" 2
| 55 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	L4u:lsrl #1,%d1
| 0 "" 2
| 56 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	lsrl #1,%d0
| 0 "" 2
| 57 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	cmpil #65536,%d1
| 0 "" 2
| 58 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	bccs L4u
| 0 "" 2
| 59 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	divuw %d1,%d0
| 0 "" 2
| 60 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	andil #65535,%d0
| 0 "" 2
| 61 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	movel %d2,%d1
| 0 "" 2
| 62 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	muluw %d0,%d1
| 0 "" 2
| 63 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	swap %d2
| 0 "" 2
| 64 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	muluw %d0,%d2
| 0 "" 2
| 65 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	swap %d2
| 0 "" 2
| 66 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	tstw %d2
| 0 "" 2
| 67 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	bnes L5u
| 0 "" 2
| 68 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	addl %d2,%d1
| 0 "" 2
| 69 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	bcss L5u
| 0 "" 2
| 70 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	cmpl %sp@(8),%d1
| 0 "" 2
| 71 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	blss L6u
| 0 "" 2
| 74 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	L5u:subql #1,%d0
| 0 "" 2
| 77 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
	L6u:movel %sp@+,%d2
| 0 "" 2
#NO_APP
	rts
	.size	__divsi3, .-__divsi3
	.align	2
	.globl	__umodsi3
	.type	__umodsi3, @function
__umodsi3:
#APP
| 4 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %sp@(8),%d1
| 0 "" 2
| 5 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %sp@(4),%d0
| 0 "" 2
| 6 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %d1,%sp@-
| 0 "" 2
| 7 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %d0,%sp@-
| 0 "" 2
| 8 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	jsr __udivsi3
| 0 "" 2
| 9 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	addql #8,%sp
| 0 "" 2
| 10 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %sp@(8),%d1
| 0 "" 2
| 11 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %d1,%sp@-
| 0 "" 2
| 12 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %d0,%sp@-
| 0 "" 2
| 13 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	jsr __mulsi3
| 0 "" 2
| 14 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	addql #8,%sp
| 0 "" 2
| 15 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %sp@(4),%d1
| 0 "" 2
| 16 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	subl %d0,%d1
| 0 "" 2
| 17 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %d1,%d0
| 0 "" 2
#NO_APP
	rts
	.size	__umodsi3, .-__umodsi3
	.align	2
	.globl	__modsi3
	.type	__modsi3, @function
__modsi3:
#APP
| 24 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %sp@(8),%d1
| 0 "" 2
| 25 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %sp@(4),%d0
| 0 "" 2
| 26 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %d1,%sp@-
| 0 "" 2
| 27 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %d0,%sp@-
| 0 "" 2
| 28 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	jsr __divsi3
| 0 "" 2
| 29 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	addql #8,%sp
| 0 "" 2
| 30 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %sp@(8),%d1
| 0 "" 2
| 31 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %d1,%sp@-
| 0 "" 2
| 32 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %d0,%sp@-
| 0 "" 2
| 33 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	jsr __mulsi3
| 0 "" 2
| 34 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	addql #8,%sp
| 0 "" 2
| 35 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %sp@(4),%d1
| 0 "" 2
| 36 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	subl %d0,%d1
| 0 "" 2
| 37 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
	movel %d1,%d0
| 0 "" 2
#NO_APP
	rts
	.size	__modsi3, .-__modsi3
	.align	2
	.globl	__mulsi3
	.type	__mulsi3, @function
__mulsi3:
#APP
| 4 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
	movew %sp@(4),%d0
| 0 "" 2
| 5 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
	muluw %sp@(10),%d0
| 0 "" 2
| 6 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
	movew %sp@(6),%d1
| 0 "" 2
| 7 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
	muluw %sp@(8),%d1
| 0 "" 2
| 8 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
	addw %d1,%d0
| 0 "" 2
| 9 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
	swap %d0
| 0 "" 2
| 10 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
	clrw %d0
| 0 "" 2
| 11 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
	movew %sp@(6),%d1
| 0 "" 2
| 12 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
	muluw %sp@(10),%d1
| 0 "" 2
| 13 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
	addl %d1,%d0
| 0 "" 2
#NO_APP
	rts
	.size	__mulsi3, .-__mulsi3
	.align	2
	.globl	Timer_run
	.type	Timer_run, @function
Timer_run:
	move.w #-24,%a0
	move.b (%a0),%d0
	and.b #-65,%d0
	move.b %d0,(%a0)
	move.b (%a0),%d0
	or.b #1,%d0
	move.b %d0,(%a0)
	rts
	.size	Timer_run, .-Timer_run
	.align	2
	.globl	Timer_stop
	.type	Timer_stop, @function
Timer_stop:
	move.w #-24,%a0
	move.b (%a0),%d0
	and.b #-2,%d0
	move.b %d0,(%a0)
	rts
	.size	Timer_stop, .-Timer_stop
	.align	2
	.globl	Timer_enable_interrupt
	.type	Timer_enable_interrupt, @function
Timer_enable_interrupt:
	tst.b 7(%sp)
	jeq .L64
	move.b -24.w,%d0
	or.b #-128,%d0
.L66:
	move.b %d0,-24.w
	rts
.L64:
	move.b -24.w,%d0
	and.b #127,%d0
	jra .L66
	.size	Timer_enable_interrupt, .-Timer_enable_interrupt
	.align	2
	.globl	Timer_load
	.type	Timer_load, @function
Timer_load:
	move.l 4(%sp),%d0
	move.w %d0,%d1
	asr.w #8,%d1
	move.b %d1,-22.w
	move.b %d0,-20.w
	move.b #2,-24.w
	rts
	.size	Timer_load, .-Timer_load
	.align	2
	.globl	Timer_read
	.type	Timer_read, @function
Timer_read:
	move.b -22.w,%d1
	move.b -20.w,%d0
	and.l #255,%d1
	lsl.l #8,%d1
	and.l #255,%d0
	add.l %d1,%d0
	rts
	.size	Timer_read, .-Timer_read
	.align	2
	.globl	Timer_clear_overrun
	.type	Timer_clear_overrun, @function
Timer_clear_overrun:
	move.w #-24,%a0
	move.b (%a0),%d0
	and.b #-65,%d0
	move.b %d0,(%a0)
	rts
	.size	Timer_clear_overrun, .-Timer_clear_overrun
	.align	2
	.globl	Timer_read_ctrl
	.type	Timer_read_ctrl, @function
Timer_read_ctrl:
	move.b -24.w,%d0
	rts
	.size	Timer_read_ctrl, .-Timer_read_ctrl
	.align	2
	.globl	Timer_lap
	.type	Timer_lap, @function
Timer_lap:
	move.l %d2,-(%sp)
	move.b -22.w,%d2
	move.b -20.w,%d0
	and.l #255,%d2
	lsl.l #8,%d2
	and.l #255,%d0
	add.l %d0,%d2
	move.b -24.w,%d0
	btst #6,%d0
	jne .L72
	moveq #0,%d0
	not.w %d0
.L74:
	sub.l %d2,%d0
	move.l %d0,%d2
	pea -1.w
	lea (Timer_load:w,%pc),%a0
	jsr (%a0)
	lea (Timer_run:w,%pc),%a0
	jsr (%a0)
	addq.l #4,%sp
	move.l %d2,%d0
	move.l (%sp)+,%d2
	rts
.L72:
	move.l #131070,%d0
	jra .L74
	.size	Timer_lap, .-Timer_lap
	.align	2
	.globl	Timer_test_interrupt
	.type	Timer_test_interrupt, @function
Timer_test_interrupt:
	move.l %a2,-(%sp)
	pea -1.w
	lea (Timer_load:w,%pc),%a0
	jsr (%a0)
	pea 1.w
	lea (Timer_enable_interrupt:w,%pc),%a0
	jsr (%a0)
	lea (Timer_run:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	lea (Timer_clear_overrun:w,%pc),%a2
.L76:
	jsr (%a2)
	jra .L76
	.size	Timer_test_interrupt, .-Timer_test_interrupt
	.align	2
	.globl	printDebug
	.type	printDebug, @function
printDebug:
	rts
	.size	printDebug, .-printDebug
	.align	2
	.globl	debugCheck
	.type	debugCheck, @function
debugCheck:
	rts
	.size	debugCheck, .-debugCheck
	.align	2
	.globl	pointInDynOby
	.type	pointInDynOby, @function
pointInDynOby:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.l 12(%sp),%d2
	move.l 16(%sp),%d1
	move.l 20(%sp),%a1
	moveq #0,%d0
	move.b 10(%a1),%d0
	lsl.l #8,%d0
	or.b 11(%a1),%d0
	move.w %d0,%a0
	lea (-16,%a0),%a2
	cmp.l %a2,%d2
	jlt .L83
	lea (16,%a0),%a0
	moveq #0,%d0
	cmp.l %a0,%d2
	jgt .L79
	move.b 12(%a1),%d0
	lsl.l #8,%d0
	or.b 13(%a1),%d0
	move.w %d0,%a0
	lea (-10,%a0),%a1
	cmp.l %d1,%a1
	jgt .L83
	lea (10,%a0),%a0
	cmp.l %d1,%a0
	sge %d0
	ext.w %d0
	ext.l %d0
	neg.l %d0
.L79:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L83:
	moveq #0,%d0
	jra .L79
	.size	pointInDynOby, .-pointInDynOby
	.align	2
	.globl	movePlayer
	.type	movePlayer, @function
movePlayer:
	movem.l #8250,-(%sp)
	move.l 24(%sp),%d1
	move.l 28(%sp),%d0
	move.b %d1,%d2
	ext.w %d1
	move.w %d1,%a0
	lea (gXPosWorld:w,%pc),%a1
	move.l (%a1),%a2
	tst.b %d2
	jge .L85
	move.l %a2,%d1
	sub.l %a0,%d1
	cmp.l #8032,%d1
	jgt .L86
.L98:
	clr.b %d2
	jra .L86
.L85:
	add.l %a2,%a0
	cmp.w #11487,%a0
	jgt .L98
.L86:
	move.b %d2,%d1
	ext.w %d1
	move.w %d1,%a0
	add.l %a0,%a2
	move.l %a2,(%a1)
	tst.b %d2
	jeq .L87
	lea (gTerrainIsDirty:w,%pc),%a1
	moveq #1,%d1
	move.l %d1,(%a1)
.L87:
	lea (gXPosPlayer:w,%pc),%a2
	move.l (%a2),%d1
	sub.l %a0,%d1
	move.l %d1,(%a2)
	lea (gYPosPlayer:w,%pc),%a0
	ext.w %d0
	move.w %d0,%a1
	move.l %a1,%d0
	add.l (%a0),%d0
	move.l %d0,(%a0)
	move.l (gPlayer:w,%pc),%a6
	move.l (gPlayerThrustRight:w,%pc),%a4
	move.l (NKClib_page:w,%pc),%d2
	move.l (gPlayerThrustLeft:w,%pc),%a3
	move.l %a2,%a1
	lea (gDirection:w,%pc),%a2
	tst.l (%a2)
	jne .L88
	clr.b 28(%a6)
	clr.b 28(%a4)
	move.b #1,6(%a4,%d2.l)
	move.b #1,28(%a3)
.L99:
	move.b #1,6(%a3,%d2.l)
	cmp.l #150,%d1
	jgt .L90
	move.l #150,(%a1)
.L91:
	moveq #20,%d1
	cmp.l %d0,%d1
	jlt .L92
	move.l %d1,(%a0)
.L93:
	move.l (%a1),%d0
	move.w %d0,%d1
	add.w #18,%d1
	move.w %d1,%d2
	lsr.w #8,%d2
	move.b %d2,10(%a3)
	move.b %d1,11(%a3)
	add.w #-18,%d0
	move.w %d0,%d1
	lsr.w #8,%d1
	move.b %d1,10(%a4)
	move.b %d0,11(%a4)
	move.l (%a0),%d0
	moveq #0,%d1
	move.b 2(%a0),%d1
	move.b %d1,12(%a4)
	and.l #255,%d0
	move.b %d0,13(%a4)
	move.b %d1,12(%a3)
	move.b %d0,13(%a3)
	pea 10.w
	move.l (gTick:w,%pc),-(%sp)
	lea (__modsi3:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	tst.l %d0
	jne .L84
	lea (gSpaceshipSpeed:w,%pc),%a0
	move.l (%a0),%d0
	lea (gMaxSpaceshipSpeed:w,%pc),%a1
	cmp.l (%a1),%d0
	jge .L84
	addq.l #2,%d0
	move.l %d0,(%a0)
.L84:
	movem.l (%sp)+,#23556
	rts
.L88:
	move.b #1,28(%a6)
	move.b #1,28(%a4)
	move.b #1,6(%a4,%d2.l)
	clr.b 28(%a3)
	jra .L99
.L90:
	cmp.l #361,%d1
	jle .L91
	move.l #362,(%a1)
	jra .L91
.L92:
	cmp.l #215,%d0
	jle .L93
	move.l #216,(%a0)
	jra .L93
	.size	movePlayer, .-movePlayer
	.align	2
	.globl	doJoystickUp
	.type	doJoystickUp, @function
doJoystickUp:
	move.l (gSpaceshipSpeed:w,%pc),%d0
	ext.w %d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	clr.l -(%sp)
	lea (movePlayer:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	rts
	.size	doJoystickUp, .-doJoystickUp
	.align	2
	.globl	doJoystickDown
	.type	doJoystickDown, @function
doJoystickDown:
	move.l (gSpaceshipSpeed:w,%pc),%d0
	neg.b %d0
	ext.w %d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	clr.l -(%sp)
	lea (movePlayer:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	rts
	.size	doJoystickDown, .-doJoystickDown
	.align	2
	.globl	doJoystickRight
	.type	doJoystickRight, @function
doJoystickRight:
	lea (gDirection:w,%pc),%a0
	clr.l (%a0)
	clr.l -(%sp)
	move.l (gSpaceshipSpeed:w,%pc),%d0
	add.b %d0,%d0
	ext.w %d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	lea (movePlayer:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	rts
	.size	doJoystickRight, .-doJoystickRight
	.align	2
	.globl	doJoystickLeft
	.type	doJoystickLeft, @function
doJoystickLeft:
	lea (gDirection:w,%pc),%a0
	moveq #1,%d0
	move.l %d0,(%a0)
	clr.l -(%sp)
	move.l (gSpaceshipSpeed:w,%pc),%d0
	neg.b %d0
	add.b %d0,%d0
	ext.w %d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	lea (movePlayer:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	rts
	.size	doJoystickLeft, .-doJoystickLeft
	.align	2
	.globl	doJoystickUpLeft
	.type	doJoystickUpLeft, @function
doJoystickUpLeft:
	lea (gDirection:w,%pc),%a0
	moveq #1,%d0
	move.l %d0,(%a0)
	move.l (gSpaceshipSpeed:w,%pc),%d0
	move.b %d0,%d1
	ext.w %d1
	move.w %d1,%a0
	move.l %a0,-(%sp)
	neg.b %d0
	add.b %d0,%d0
	ext.w %d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	lea (movePlayer:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	rts
	.size	doJoystickUpLeft, .-doJoystickUpLeft
	.align	2
	.globl	doJoystickUpRight
	.type	doJoystickUpRight, @function
doJoystickUpRight:
	lea (gDirection:w,%pc),%a0
	clr.l (%a0)
	move.l (gSpaceshipSpeed:w,%pc),%d0
	move.b %d0,%d1
	ext.w %d1
	move.w %d1,%a0
	move.l %a0,-(%sp)
	add.b %d0,%d0
	ext.w %d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	lea (movePlayer:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	rts
	.size	doJoystickUpRight, .-doJoystickUpRight
	.align	2
	.globl	doJoystickDownLeft
	.type	doJoystickDownLeft, @function
doJoystickDownLeft:
	lea (gDirection:w,%pc),%a0
	moveq #1,%d0
	move.l %d0,(%a0)
	move.b (gSpaceshipSpeed+3:w,%pc),%d0
	neg.b %d0
	move.b %d0,%d1
	ext.w %d1
	move.w %d1,%a0
	move.l %a0,-(%sp)
	add.b %d0,%d0
	ext.w %d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	lea (movePlayer:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	rts
	.size	doJoystickDownLeft, .-doJoystickDownLeft
	.align	2
	.globl	doJoystickDownRight
	.type	doJoystickDownRight, @function
doJoystickDownRight:
	lea (gDirection:w,%pc),%a0
	clr.l (%a0)
	move.b (gSpaceshipSpeed+3:w,%pc),%d0
	move.b %d0,%d1
	neg.b %d1
	ext.w %d1
	move.w %d1,%a0
	move.l %a0,-(%sp)
	add.b %d0,%d0
	ext.w %d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	lea (movePlayer:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	rts
	.size	doJoystickDownRight, .-doJoystickDownRight
	.align	2
	.globl	doJoystickNothing
	.type	doJoystickNothing, @function
doJoystickNothing:
	pea 5.w
	move.l (gTick:w,%pc),-(%sp)
	lea (__modsi3:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	tst.l %d0
	jne .L109
	lea (gSpaceshipSpeed:w,%pc),%a0
	move.l (%a0),%d0
	moveq #2,%d1
	cmp.l %d0,%d1
	jge .L109
	subq.l #1,%d0
	move.l %d0,(%a0)
.L109:
	move.l (gPlayerThrustRight:w,%pc),%a0
	move.b #1,28(%a0)
	move.l (NKClib_page:w,%pc),%d0
	move.b #1,6(%a0,%d0.l)
	move.l (gPlayerThrustLeft:w,%pc),%a0
	move.b #1,28(%a0)
	move.b #1,6(%a0,%d0.l)
	rts
	.size	doJoystickNothing, .-doJoystickNothing
	.align	2
	.globl	waitForJoystickOrKeyboardFire
	.type	waitForJoystickOrKeyboardFire, @function
waitForJoystickOrKeyboardFire:
.L115:
	move.b -416.w,%d0
	move.b -414.w,%d1
	move.b -304.w,%d1
	cmp.b #-128,%d1
	jhi .L111
	move.b -302.w,%d1
.L111:
	move.b -304.w,%d1
	cmp.b #-128,%d1
	jhi .L112
	move.b -302.w,%d1
.L113:
	btst #4,%d0
	jne .L115
	jra .L110
.L112:
	cmp.b #-96,%d1
	jne .L113
.L110:
	rts
	.size	waitForJoystickOrKeyboardFire, .-waitForJoystickOrKeyboardFire
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"text sta : $"
.LC1:
	.string	"text end : $"
.LC2:
	.string	"text size:"
.LC3:
	.string	"data sta : $"
.LC4:
	.string	"data end : $"
.LC5:
	.string	"data size:"
.LC6:
	.string	"bss sta : $"
.LC7:
	.string	"bss end : $"
.LC8:
	.string	"bss size:"
	.text
	.align	2
	.globl	initMemory2
	.type	initMemory2, @function
initMemory2:
	subq.l #4,%sp
	movem.l #14392,-(%sp)
	lea (_bss_end:w,%pc),%a0
	lea (_bss_sta:w,%pc),%a3
	move.l %a0,%d2
	move.l %a0,%d3
	sub.l %a3,%d3
	move.l %d3,%d0
	asr.l #2,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l %a3,-(%sp)
	lea (memset:w,%pc),%a0
	jsr (%a0)
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #17,-282.w
	lea (_text_sta:w,%pc),%a0
	lea (_text_end:w,%pc),%a4
	move.l %a4,%d4
	sub.l %a0,%d4
	pea 1.w
	move.l %a0,-(%sp)
	pea (.LC0:w,%pc)
	pea 16.w
	clr.l -(%sp)
	lea (DebugPrintPos:w,%pc),%a2
	jsr (%a2)
	lea (32,%sp),%sp
	pea 1.w
	move.l %a4,-(%sp)
	pea (.LC1:w,%pc)
	pea 8.w
	clr.l -(%sp)
	jsr (%a2)
	clr.l -(%sp)
	move.l %d4,-(%sp)
	pea (.LC2:w,%pc)
	clr.l -(%sp)
	clr.l -(%sp)
	jsr (%a2)
	lea (_data_sta:w,%pc),%a0
	lea (_data_end:w,%pc),%a4
	move.l %a4,%d4
	sub.l %a0,%d4
	lea (40,%sp),%sp
	pea 1.w
	move.l %a0,-(%sp)
	pea (.LC3:w,%pc)
	pea 48.w
	clr.l -(%sp)
	jsr (%a2)
	pea 1.w
	move.l %a4,-(%sp)
	pea (.LC4:w,%pc)
	pea 40.w
	clr.l -(%sp)
	jsr (%a2)
	lea (36,%sp),%sp
	clr.l (%sp)
	move.l %d4,-(%sp)
	pea (.LC5:w,%pc)
	pea 32.w
	clr.l -(%sp)
	jsr (%a2)
	pea 1.w
	move.l %a3,-(%sp)
	pea (.LC6:w,%pc)
	pea 80.w
	clr.l -(%sp)
	jsr (%a2)
	lea (40,%sp),%sp
	pea 1.w
	move.l %d2,-(%sp)
	pea (.LC7:w,%pc)
	pea 72.w
	clr.l -(%sp)
	jsr (%a2)
	clr.l -(%sp)
	move.l %d3,-(%sp)
	pea (.LC8:w,%pc)
	pea 64.w
	clr.l -(%sp)
	jsr (%a2)
	lea (40,%sp),%sp
	moveq #55,%d0
	not.b %d0
	clr.w %d1
.L121:
#APP
| 726 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	1:addi #1, %d1
	btst.b #1, 0xFFFFFEE0
	bne.s 1b
	2:addi #1, %d1
	btst.b #1, 0xFFFFFEE0
	beq.s 2b
	3:addi #1, %d1
	btst.b #1, 0xFFFFFEE0
	bne.s 3b
	movel %d1, 24(%sp)
	
| 0 "" 2
#NO_APP
	subq.l #1,%d0
	jne .L121
	movem.l (%sp)+,#7196
	addq.l #4,%sp
	rts
	.size	initMemory2, .-initMemory2
	.globl	__mulsi3
	.section	.rodata.str1.1
.LC9:
	.string	"Level"
	.text
	.align	2
	.globl	drawStaticGraphics
	.type	drawStaticGraphics, @function
drawStaticGraphics:
	lea (-24,%sp),%sp
	movem.l #16186,-(%sp)
	moveq #2,%d0
	move.l %d0,56(%sp)
	lea (__divsi3:w,%pc),%a0
	move.l %a0,%d6
	lea (CMDPRINT3:w,%pc),%a1
	move.l %a1,60(%sp)
.L135:
	lea (NKClib_page:w,%pc),%a6
	moveq #1,%d0
	cmp.l (%a6),%d0
	jne .L124
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a6)
.L125:
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #5,-192.w
	lea (gRadarScreenPosY:w,%pc),%a2
	move.w 2(%a2),%d0
	subq.w #1,%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l #-270,%d5
	move.b #1,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l #-272,%d4
	move.b #0,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l #-266,%d3
	move.l %d3,%a0
	move.b %d0,(%a0)
	move.l (%a2),%d0
	subq.l #1,%d0
	move.l %d0,-(%sp)
	pea 512.w
	lea (GDP_DRAWTO:w,%pc),%a0
	move.l %a0,%d2
	jsr (%a0)
	lea (gRadarScreenSizeY:w,%pc),%a4
	move.w 2(%a2),%d1
	add.w 2(%a4),%d1
	lea (gRadarScreenPosX:w,%pc),%a3
	move.w 2(%a3),%d0
	subq.w #1,%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d5,%a1
	move.b %d0,(%a1)
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d0
	move.l %d4,%a0
	move.b %d0,(%a0)
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d3,%a1
	move.b %d1,(%a1)
	move.l (%a2),%d0
	add.l (%a4),%d0
	move.l %d0,-(%sp)
	lea (gRadarScreenSizeX:w,%pc),%a0
	move.l %a0,%d7
	move.l (%a3),%a0
	move.l %d7,%a1
	add.l (%a1),%a0
	pea 1(%a0)
	move.l %d2,%a0
	jsr (%a0)
	move.l (%a2),%d1
	move.w 2(%a3),%d0
	subq.w #1,%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d5,%a1
	move.b %d0,(%a1)
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d0
	move.l %d4,%a0
	move.b %d0,(%a0)
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d3,%a1
	move.b %d1,(%a1)
	move.l (%a2),%d0
	add.l (%a4),%d0
	move.l %d0,-(%sp)
	move.l (%a3),%d0
	subq.l #1,%d0
	move.l %d0,-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	move.l (%a2),%d1
	move.w 2(%a3),%d0
	subq.w #2,%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d5,%a1
	move.b %d0,(%a1)
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d0
	move.l %d4,%a0
	move.b %d0,(%a0)
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d3,%a1
	move.b %d1,(%a1)
	move.l (%a2),%d0
	add.l (%a4),%d0
	move.l %d0,-(%sp)
	move.l (%a3),%d0
	subq.l #2,%d0
	move.l %d0,-(%sp)
	move.l %d2,%a0
	jsr (%a0)
	move.l (%a2),%d1
	move.w 2(%a3),%d0
	move.l %d7,%a1
	add.w 2(%a1),%d0
	addq.w #1,%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d5,%a0
	move.b %d0,(%a0)
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d0
	move.l %d4,%a1
	move.b %d0,(%a1)
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d3,%a0
	move.b %d1,(%a0)
	lea (32,%sp),%sp
	move.l (%a2),%d0
	add.l (%a4),%d0
	move.l %d0,-(%sp)
	move.l (%a3),%a0
	move.l %d7,%a1
	add.l (%a1),%a0
	pea 1(%a0)
	move.l %d2,%a0
	jsr (%a0)
	move.l (%a2),%d1
	move.w 2(%a3),%d0
	move.l %d7,%a1
	add.w 2(%a1),%d0
	addq.w #2,%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d5,%a0
	move.b %d0,(%a0)
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d0
	move.l %d4,%a1
	move.b %d0,(%a1)
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d3,%a0
	move.b %d1,(%a0)
	move.l (%a2),%d0
	add.l (%a4),%d0
	move.l %d0,-(%sp)
	move.l (%a3),%a0
	move.l %d7,%a1
	add.l (%a1),%a0
	pea 2(%a0)
	move.l %d2,%a0
	jsr (%a0)
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-192.w
	move.l (%a3),%d1
	move.l %d1,-(%sp)
	lea (getRandomS:w,%pc),%a1
	move.l %d1,72(%sp)
	move.l %a1,68(%sp)
	jsr (%a1)
	asr.l #2,%d0
	lea (__mulsi3:w,%pc),%a0
	move.l %a0,60(%sp)
	move.l (%a4),-(%sp)
	move.l %d0,%a0
	pea 15(%a0)
	move.l 68(%sp),%a0
	jsr (%a0)
	addq.l #8,%sp
	pea 100.w
	move.l %d0,-(%sp)
	move.l %d6,%a0
	jsr (%a0)
	add.l (%a2),%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l 80(%sp),%d1
	move.l %d5,%a0
	move.b %d1,(%a0)
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d1
	move.l %d4,%a0
	move.b %d1,(%a0)
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d3,%a0
	move.b %d0,(%a0)
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #2,-192.w
	lea (28,%sp),%sp
	move.l #8000,%d3
	move.l 48(%sp),%a1
	move.l %a1,%d4
	move.l 40(%sp),%d5
.L126:
	move.l %d3,-(%sp)
	move.l %d4,%a1
	jsr (%a1)
	asr.l #2,%d0
	move.l (%a4),-(%sp)
	move.l %d0,%a0
	pea 15(%a0)
	move.l %d5,%a1
	jsr (%a1)
	addq.l #8,%sp
	pea 100.w
	move.l %d0,-(%sp)
	move.l %d6,%a0
	jsr (%a0)
	addq.l #8,%sp
	add.l (%a2),%d0
	move.l %d0,-(%sp)
	move.l %d7,%a1
	move.l (%a1),-(%sp)
	move.l %d3,%a0
	pea -8000(%a0)
	move.l %d5,%a1
	jsr (%a1)
	addq.l #8,%sp
	pea 4000.w
	move.l %d0,-(%sp)
	move.l %d6,%a0
	jsr (%a0)
	addq.l #8,%sp
	add.l (%a3),%d0
	move.l %d0,-(%sp)
	move.l %d2,%a1
	jsr (%a1)
	moveq #64,%d0
	add.l %d0,%d3
	lea (12,%sp),%sp
	cmp.l #12032,%d3
	jne .L126
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-192.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-288.w
	move.w #2,%a0
	lea (gNoOfLivesSpaceshipXPos:w,%pc),%a4
	move.l %a4,%a3
.L129:
	moveq #1,%d0
	cmp.l (%a6),%d0
	jne .L127
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a6)
.L128:
	move.w 2(%a2),%d1
	addq.w #1,%d1
	move.w 2(%a4),%d0
	add.w #-14,%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d0
	move.b %d0,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.w #-266,%a1
	move.b %d1,(%a1)
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #99,-282.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #10,-288.w
	move.w 2(%a2),%d0
	addq.w #8,%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-46,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,(%a1)
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #49,-282.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #10,-288.w
	moveq #1,%d0
	cmp.l %a0,%d0
	jne .L136
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #17,-282.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-288.w
	moveq #2,%d2
	lea (gGameStats:w,%pc),%a0
	move.l %a0,%d3
	lea (DebugPrintPos:w,%pc),%a4
.L134:
	moveq #1,%d0
	cmp.l (%a6),%d0
	jne .L130
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a6)
.L131:
	clr.w %d5
	moveq #0,%d4
.L132:
	move.l (%a2),%a0
	move.l %d3,%a1
	moveq #0,%d7
	move.b (%a1),%d7
	lsl.w #8,%d7
	swap %d7
	clr.w %d7
	moveq #0,%d0
	move.b (gGameStats+1:w,%pc),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d7
	moveq #0,%d0
	move.b (gGameStats+2:w,%pc),%d0
	lsl.l #8,%d0
	or.l %d7,%d0
	moveq #0,%d1
	move.b (gGameStats+3:w,%pc),%d1
	or.l %d1,%d0
	cmp.l %d0,%d4
	jlt .L133
	clr.l -(%sp)
	moveq #0,%d1
	move.b (gGameStats+4:w,%pc),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d0
	move.b (gGameStats+5:w,%pc),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d1
	moveq #0,%d0
	move.b (gGameStats+6:w,%pc),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	moveq #0,%d1
	move.b (gGameStats+7:w,%pc),%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	pea (.LC9:w,%pc)
	pea 8(%a0)
	pea 430.w
	jsr (%a4)
	lea (20,%sp),%sp
	moveq #1,%d0
	cmp.l %d2,%d0
	jne .L137
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-288.w
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #17,-282.w
	cmp.l 56(%sp),%d0
	jne .L138
	movem.l (%sp)+,#23804
	lea (24,%sp),%sp
	rts
.L138:
	moveq #1,%d0
	move.l %d0,56(%sp)
	jra .L135
.L124:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a6)
	jra .L125
.L136:
	move.w #1,%a0
	jra .L129
.L127:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a6)
	jra .L128
.L137:
	moveq #1,%d2
	jra .L134
.L130:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a6)
	jra .L131
.L133:
	pea (SPRITE_SPACESHIP_RIGHT:w,%pc)
	addq.w #2,%a0
	add.w %d5,%a0
	move.w %a0,%a0
	move.l %a0,-(%sp)
	move.w 2(%a3),%a0
	move.l %a0,-(%sp)
	move.l 72(%sp),%a1
	jsr (%a1)
	addq.l #1,%d4
	addq.w #6,%d5
	lea (12,%sp),%sp
	jra .L132
	.size	drawStaticGraphics, .-drawStaticGraphics
	.align	2
	.globl	initObj
	.type	initObj, @function
initObj:
	movem.l #15408,-(%sp)
	lea (listDynDefender:w,%pc),%a1
	moveq #0,%d2
	move.l %a1,%a2
	lea (emptyList:w,%pc),%a0
	move.l %a0,%d1
	move.l %a0,%d5
	clr.w %d5
	swap %d5
	lsr.w #8,%d5
	move.l %a0,%d4
	clr.w %d4
	swap %d4
	moveq #0,%d0
	not.b %d0
	and.l %d0,%d4
	move.l %a0,%d3
	lsr.l #8,%d3
	and.l %d0,%d3
	and.l %d0,%d1
.L141:
	clr.b (%a1)
	clr.b 5(%a1)
	clr.b 6(%a1)
	clr.b 7(%a1)
	clr.b 8(%a1)
	clr.b 9(%a1)
	move.l %d2,%a0
	add.l %d2,%a0
	add.l %a0,%a0
	move.l %a0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	sub.l %d2,%a0
	add.l %a0,%a0
	lea (%a2,%a0.l),%a0
	lea (10,%a0),%a3
	clr.b (%a3)
	clr.b 11(%a0)
	lea (12,%a0),%a3
	clr.b (%a3)
	clr.b 13(%a0)
	lea (58,%a0),%a3
	clr.b (%a3)
	clr.b 59(%a0)
	lea (62,%a0),%a3
	clr.b (%a3)
	clr.b 63(%a0)
	lea (60,%a0),%a3
	clr.b (%a3)
	clr.b 61(%a0)
	lea (64,%a0),%a3
	clr.b (%a3)
	clr.b 65(%a0)
	lea (14,%a0),%a3
	clr.b (%a3)
	clr.b 15(%a0)
	lea (16,%a0),%a3
	clr.b (%a3)
	clr.b 17(%a0)
	clr.b 23(%a1)
	lea (24,%a0),%a3
	clr.b (%a3)
	clr.b 25(%a0)
	lea (26,%a0),%a3
	clr.b (%a3)
	clr.b 27(%a0)
	clr.b 21(%a1)
	clr.b 28(%a1)
	lea (66,%a0),%a3
	move.b %d5,(%a3)
	move.b %d4,67(%a0)
	move.b %d3,68(%a0)
	move.b %d1,69(%a0)
	lea (70,%a0),%a0
	move.b %d5,(%a0)
	move.b %d4,1(%a0)
	move.b %d3,2(%a0)
	move.b %d1,3(%a0)
	addq.l #1,%d2
	lea (78,%a1),%a1
	cmp.l #150,%d2
	jne .L141
	move.b %d5,29(%a2)
	move.b %d4,30(%a2)
	move.b %d3,31(%a2)
	move.b %d1,32(%a2)
	move.b %d5,111(%a2)
	move.b %d4,112(%a2)
	move.b %d3,113(%a2)
	move.b %d1,114(%a2)
	lea (gNoOfDynObj:w,%pc),%a0
	clr.l (%a0)
	movem.l (%sp)+,#3132
	rts
	.size	initObj, .-initObj
	.align	2
	.globl	getNoOfEnemies
	.type	getNoOfEnemies, @function
getNoOfEnemies:
	move.l (gNoOfDynObj:w,%pc),%a1
	lea (listDynDefender:w,%pc),%a0
	moveq #0,%d1
	moveq #0,%d0
.L144:
	cmp.l %a1,%d1
	jlt .L146
	rts
.L146:
	cmp.b #4,(%a0)
	jne .L145
	addq.l #1,%d0
.L145:
	addq.l #1,%d1
	lea (78,%a0),%a0
	jra .L144
	.size	getNoOfEnemies, .-getNoOfEnemies
	.align	2
	.globl	consolidateDynObj
	.type	consolidateDynObj, @function
consolidateDynObj:
	movem.l #15930,-(%sp)
	lea (gNoOfDynObj:w,%pc),%a3
	move.l (%a3),%d3
	lea (listDynDefender:w,%pc),%a2
	moveq #0,%d5
	move.l %a2,%d6
	move.l %d3,%d4
	subq.l #1,%d4
	lea (memcpy:w,%pc),%a6
	lea (memset:w,%pc),%a4
.L148:
	cmp.l %d4,%d5
	jge .L153
	addq.l #1,%d5
	tst.b (%a2)
	jne .L150
	move.l %d5,%d0
	jra .L149
.L152:
	addq.l #1,%d0
.L149:
	move.l %d0,%d2
	add.l %d0,%d2
	add.l %d2,%d2
	add.l %d0,%d2
	lsl.l #3,%d2
	sub.l %d0,%d2
	add.l %d2,%d2
	move.l %d6,%a0
	tst.b (%a0,%d2.l)
	jne .L151
	cmp.l %d0,%d3
	jge .L152
.L153:
	lea (listDynDefender+11700:w,%pc),%a0
	clr.b %d1
	moveq #105,%d0
	not.b %d0
.L155:
	move.l %d0,%a1
	subq.l #1,%a1
	lea (-78,%a0),%a0
	tst.b 78(%a0)
	jeq .L158
	tst.b %d1
	jeq .L147
	move.l %d3,(%a3)
.L147:
	movem.l (%sp)+,#23676
	rts
.L151:
	cmp.l %d0,%d3
	jle .L153
	add.l %d6,%d2
	pea 78.w
	move.l %d2,-(%sp)
	move.l %a2,-(%sp)
	jsr (%a6)
	pea 78.w
	clr.l -(%sp)
	move.l %d2,-(%sp)
	jsr (%a4)
	lea (24,%sp),%sp
.L150:
	lea (78,%a2),%a2
	jra .L148
.L158:
	moveq #1,%d1
	move.l %d0,%d3
	move.l %a1,%d0
	jra .L155
	.size	consolidateDynObj, .-consolidateDynObj
	.section	.rodata.str1.1
.LC10:
	.string	"ERROR: MAX"
	.text
	.align	2
	.globl	addDynObj
	.type	addDynObj, @function
addDynObj:
	movem.l #16184,-(%sp)
	move.l 40(%sp),%a2
	move.l 44(%sp),%d7
	move.l 48(%sp),%d6
	move.l 52(%sp),%d5
	move.l 56(%sp),%d4
	move.l 60(%sp),%d3
	lea (listDynDefender:w,%pc),%a0
	sub.l %a4,%a4
	move.l %a0,%a3
.L164:
	tst.b (%a0)
	jeq .L163
	addq.l #1,%a4
	lea (78,%a0),%a0
	cmp.w #150,%a4
	jne .L164
.L163:
	lea (gNoOfDynObj:w,%pc),%a0
	cmp.l (%a0),%a4
	jlt .L165
	lea (1,%a4),%a1
	move.l %a1,(%a0)
.L165:
	cmp.l #150,(%a0)
	jne .L166
	pea 2.w
	clr.l -(%sp)
	pea (.LC10:w,%pc)
	pea 100.w
	pea 200.w
	lea (DebugPrintPos:w,%pc),%a0
	jsr (%a0)
	lea (20,%sp),%sp
.L166:
	move.l %a4,%d2
	add.l %a4,%d2
	add.l %d2,%d2
	add.l %a4,%d2
	lsl.l #3,%d2
	sub.l %a4,%d2
	add.l %d2,%d2
	lea (%a3,%d2.l),%a4
	pea 78.w
	clr.l -(%sp)
	move.l %a4,-(%sp)
	lea (memset:w,%pc),%a0
	jsr (%a0)
	move.w %a2,%d0
	move.b %d0,(%a3,%d2.l)
	lea (10,%a4),%a0
	move.w %d7,%d0
	lsr.w #8,%d0
	move.b %d0,(%a0)
	move.b %d7,11(%a4)
	lea (12,%a4),%a0
	move.w %d6,%d0
	lsr.w #8,%d0
	move.b %d0,(%a0)
	move.b %d6,13(%a4)
	move.l %d3,%d0
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,29(%a4)
	move.l %d3,%d0
	clr.w %d0
	swap %d0
	move.b %d0,30(%a4)
	move.l %d3,%d0
	lsr.l #8,%d0
	move.b %d0,31(%a4)
	move.b %d3,32(%a4)
	lea (14,%a4),%a0
	move.w %d5,%d0
	lsr.w #8,%d0
	move.b %d0,(%a0)
	move.b %d5,15(%a4)
	lea (16,%a4),%a0
	move.w %d4,%d0
	lsr.w #8,%d0
	move.b %d0,(%a0)
	move.b %d4,17(%a4)
	move.b (gTick:w,%pc),1(%a3,%d2.l)
	move.b (gTick+1:w,%pc),2(%a3,%d2.l)
	move.b (gTick+2:w,%pc),3(%a3,%d2.l)
	move.b (gTick+3:w,%pc),4(%a3,%d2.l)
	clr.b 21(%a4)
	clr.b 23(%a4)
	lea (70,%a4),%a0
	lea (SPRITE_EMPTY:w,%pc),%a1
	move.l %a1,%d0
	move.l %a1,%d3
	clr.w %d3
	swap %d3
	lsr.w #8,%d3
	move.b %d3,(%a0)
	move.l %a1,%d2
	clr.w %d2
	swap %d2
	moveq #0,%d1
	not.b %d1
	and.l %d1,%d2
	move.b %d2,71(%a4)
	move.l %a1,%d1
	lsr.l #8,%d1
	moveq #0,%d4
	not.b %d4
	and.l %d4,%d1
	move.b %d1,72(%a4)
	and.l %d4,%d0
	move.b %d0,73(%a4)
	lea (66,%a4),%a0
	move.b %d3,(%a0)
	move.b %d2,67(%a4)
	move.b %d1,68(%a4)
	move.b %d0,69(%a4)
	move.b #1,7(%a4)
	move.b #1,6(%a4)
	move.b #1,9(%a4)
	move.b #1,8(%a4)
	lea (12,%sp),%sp
	move.l %a4,%d0
	movem.l (%sp)+,#7420
	rts
	.size	addDynObj, .-addDynObj
	.align	2
	.globl	getTerrainY
	.type	getTerrainY, @function
getTerrainY:
	movem.l #15408,-(%sp)
	move.l 28(%sp),%d0
	moveq #63,%d5
	and.l %d0,%d5
	move.l %d0,%d2
	sub.l %d5,%d2
	lea (gArray:w,%pc),%a2
	lea (__modsi3:w,%pc),%a3
	pea 500.w
	move.l %d2,-(%sp)
	jsr (%a3)
	addq.l #8,%sp
	lsl.l #2,%d0
	move.l (%a2,%d0.l),%d3
	move.w (FPMM:w,%pc),%d4
	ext.l %d4
	pea 500.w
	move.l %d2,%a0
	pea 64(%a0)
	jsr (%a3)
	addq.l #8,%sp
	lsl.l #2,%d0
	move.l %d3,%d1
	sub.l (%a2,%d0.l),%d1
	move.l %d1,%d0
	lsl.l %d4,%d0
	tst.l %d0
	jge .L169
	moveq #63,%d1
	add.l %d1,%d0
.L169:
	asr.l #6,%d0
	move.l %d5,-(%sp)
	move.l %d0,-(%sp)
	lea (__mulsi3:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	asr.l %d4,%d0
	sub.l %d0,%d3
	move.l %d3,%d0
	movem.l (%sp)+,#3132
	rts
	.size	getTerrainY, .-getTerrainY
	.align	2
	.globl	doMovements
	.type	doMovements, @function
doMovements:
	lea (-12,%sp),%sp
	movem.l #16186,-(%sp)
	move.l (gDirection:w,%pc),%d0
	moveq #1,%d1
	cmp.l %d0,%d1
	jcs .L172
	jne .L209
	moveq #-1,%d0
.L173:
	move.l (gLastMoveFrame:w,%pc),%d1
	move.l (gFrame:w,%pc),%a0
	cmp.l %d1,%a0
	jle .L172
	add.l (gMaxSlideFrames:w,%pc),%d1
	cmp.l %a0,%d1
	jle .L172
	clr.l -(%sp)
	lea (gSpaceshipSpeed:w,%pc),%a2
	muls.w 2(%a2),%d0
	move.b %d0,%d1
	add.b %d0,%d1
	add.b %d1,%d0
	ext.w %d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	lea (movePlayer:w,%pc),%a0
	jsr (%a0)
	move.l (gPlayerThrustRight:w,%pc),%a0
	move.b #1,28(%a0)
	move.l (NKClib_page:w,%pc),%d0
	move.b #1,6(%a0,%d0.l)
	move.l (gPlayerThrustLeft:w,%pc),%a0
	move.b #1,28(%a0)
	move.b #1,6(%a0,%d0.l)
	move.l (%a2),%d0
	addq.l #8,%sp
	lea (gMinSpaceShipSpeed:w,%pc),%a0
	cmp.l (%a0),%d0
	jle .L172
	subq.l #1,%d0
	move.l %d0,(%a2)
.L172:
	lea (listDynDefender:w,%pc),%a3
	moveq #0,%d2
	move.l %a3,%a2
	lea (gNoOfDynObj:w,%pc),%a1
	move.l %a1,40(%sp)
	lea (NKClib_page:w,%pc),%a4
	lea (.L186:w,%pc),%a6
	move.l %a6,44(%sp)
	lea (gFrame:w,%pc),%a0
	move.l %a0,48(%sp)
	lea (gFireFrequencyFrame:w,%pc),%a1
	move.l %a1,%d5
.L175:
	move.l 40(%sp),%a0
	move.l (%a0),%d6
	cmp.l %d6,%d2
	jlt .L208
	movem.l (%sp)+,#23804
	lea (12,%sp),%sp
	rts
.L209:
	moveq #1,%d0
	jra .L173
.L208:
	move.b 21(%a3),%d0
	jeq .L177
	subq.b #1,%d0
	move.b %d0,21(%a3)
	jne .L177
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	lea (%a2,%d0.l),%a0
	add.l (%a4),%a0
	clr.b 8(%a0)
	move.b #1,6(%a3)
	move.b #1,7(%a3)
.L177:
	cmp.b #1,23(%a3)
	jne .L180
	move.l %d2,%d0
	add.l %d2,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d2,%d1
	lsl.l #3,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	lea (%a2,%d1.l),%a0
	lea (24,%a0),%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	or.b 25(%a0),%d1
	addq.w #1,%d1
	move.w %d1,%d7
	lsr.w #8,%d7
	move.b %d7,(%a1)
	move.b %d1,25(%a0)
	lea (26,%a0),%a0
	moveq #0,%d7
	move.b (%a0),%d7
	lsl.l #8,%d7
	or.b 1(%a0),%d7
	cmp.w %d1,%d7
	jge .L180
	clr.b (%a1)
	clr.b 1(%a1)
	move.b 28(%a3),%d1
	addq.b #1,%d1
	cmp.b #1,%d1
	jhi .L182
	move.b %d1,28(%a3)
.L183:
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	lea (%a2,%d0.l),%a0
	add.l (%a4),%a0
	move.b #1,6(%a0)
.L180:
	move.b (%a3),%d0
	subq.b #1,%d0
	cmp.b #6,%d0
	jhi .L184
	and.l #255,%d0
	add.l %d0,%d0
	move.l 44(%sp),%a6
	move.w (%a6,%d0.l),%d0
	jmp %pc@(2,%d0:w)
	.balignw 2,0x284c
	.swbeg	&7
.L186:
	.word .L191-.L186
	.word .L184-.L186
	.word .L190-.L186
	.word .L189-.L186
	.word .L185-.L186
	.word .L187-.L186
	.word .L185-.L186
.L182:
	clr.b 28(%a3)
	jra .L183
.L191:
	move.l %d2,%a0
	add.l %d2,%a0
	add.l %a0,%a0
	move.l %a0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	sub.l %d2,%a0
	add.l %a0,%a0
	lea (%a2,%a0.l),%a0
	lea (10,%a0),%a1
	move.b (gXPosPlayer+2:w,%pc),(%a1)
	move.b (gXPosPlayer+3:w,%pc),11(%a0)
	lea (12,%a0),%a1
	move.b (gYPosPlayer+2:w,%pc),(%a1)
	move.b (gYPosPlayer+3:w,%pc),13(%a0)
.L212:
	add.l (%a4),%a0
	move.b #1,6(%a0)
.L184:
	addq.l #1,%d2
	lea (78,%a3),%a3
	jra .L175
.L190:
	move.l %d2,%a0
	add.l %d2,%a0
	add.l %a0,%a0
	move.l %a0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	sub.l %d2,%a0
	add.l %a0,%a0
	lea (%a2,%a0.l),%a0
	lea (10,%a0),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	move.l %d0,%d1
	or.b 11(%a0),%d1
	lea (14,%a0),%a6
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 15(%a0),%d0
	add.w %d1,%d0
	move.w %d0,%d1
	lsr.w #8,%d1
	move.b %d1,(%a1)
	move.b %d0,11(%a0)
	jra .L212
.L187:
	move.l %d2,%d0
	add.l %d2,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d2,%d1
	lsl.l #3,%d1
	cmp.b #6,53(%a3)
	jne .L192
	sub.l %d2,%d1
	add.l %d1,%d1
	lea (%a2,%d1.l),%a0
	lea (10,%a0),%a1
	move.w (gXPosWorld+2:w,%pc),%d6
	add.w (gXPosPlayer+2:w,%pc),%d6
	addq.w #5,%d6
	move.w %d6,%d1
	lsr.w #8,%d1
	move.b %d1,(%a1)
	move.b %d6,11(%a0)
	lea (12,%a0),%a0
	move.l (gYPosPlayer:w,%pc),%d1
	subq.w #2,%d1
	move.w %d1,%d6
	lsr.w #8,%d6
	move.b %d6,(%a0)
	move.b %d1,1(%a0)
.L193:
	add.l %d0,%d0
.L213:
	add.l %d2,%d0
	lsl.l #3,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	lea (%a2,%d0.l),%a0
	jra .L212
.L192:
	move.l %d1,%a0
	sub.l %d2,%a0
	add.l %a0,%a0
	lea (%a2,%a0.l),%a0
	lea (12,%a0),%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	move.l %d1,%d6
	or.b 13(%a0),%d6
	lea (16,%a0),%a0
	moveq #0,%d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	add.w %d6,%d1
	move.w %d1,%d6
	lsr.w #8,%d6
	move.b %d6,(%a1)
	move.b %d1,1(%a1)
	jra .L193
.L189:
	move.l %d5,%a0
	move.l (%a0),-(%sp)
	move.l 52(%sp),%a1
	move.l (%a1),-(%sp)
	lea (__modsi3:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	tst.l %d0
	jne .L195
	lea (getRandom:w,%pc),%a6
	move.l %a6,%d4
	jsr (%a6)
	move.l %d6,-(%sp)
	move.l %d0,-(%sp)
	lea (__mulsi3:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	lea (__divsi3:w,%pc),%a0
	move.l %a0,%d7
	pea 100.w
	move.l %d0,-(%sp)
	jsr (%a0)
	addq.l #8,%sp
	move.l %d0,%d6
	move.l %d0,%a6
	add.l %d0,%a6
	move.l %a6,%d0
	add.l %a6,%d0
	add.l %d6,%d0
	lsl.l #3,%d0
	sub.l %d6,%d0
	add.l %d0,%d0
	cmp.b #4,(%a2,%d0.l)
	jne .L195
	move.l %d4,%a1
	jsr (%a1)
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	lsl.l #3,%d0
	pea 100.w
	move.l %d0,-(%sp)
	move.l %d7,%a0
	jsr (%a0)
	addq.l #8,%sp
	moveq #-20,%d3
	add.l %d0,%d3
	move.l %d4,%a1
	jsr (%a1)
	move.l %d0,%a1
	add.l %d0,%a1
	add.l %a1,%a1
	add.l %a1,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	pea 100.w
	move.l %d0,-(%sp)
	move.l %d7,%a0
	jsr (%a0)
	addq.l #8,%sp
	moveq #-10,%d1
	add.l %d1,%d0
	tst.l %d3
	jne .L197
	moveq #1,%d3
.L197:
	tst.l %d0
	jne .L198
	moveq #-1,%d0
.L198:
	pea (SPRITE_FIRE:w,%pc)
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.w %d3,%a1
	move.l %a1,-(%sp)
	move.l %a6,%d0
	add.l %a6,%d0
	add.l %d6,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	sub.l %d6,%a0
	add.l %a0,%a0
	lea (%a2,%a0.l),%a0
	lea (12,%a0),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 13(%a0),%d0
	move.w %d0,%a6
	move.l %a6,-(%sp)
	lea (10,%a0),%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	pea 7.w
	lea (addDynObj:w,%pc),%a0
	jsr (%a0)
	lea (24,%sp),%sp
.L195:
	move.l %d2,%d6
	add.l %d2,%d6
	move.l %d6,%d0
	add.l %d6,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	sub.l %d2,%a0
	add.l %a0,%a0
	lea (%a2,%a0.l),%a0
	lea (10,%a0),%a6
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	ext.l %d0
	tst.b 53(%a3)
	jeq .L199
	lea (14,%a0),%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	or.b 15(%a0),%d1
	add.w %d1,%d0
	move.w %d0,%d1
	lsr.w #8,%d1
	move.b %d1,(%a6)
	move.b %d0,1(%a6)
	lea (12,%a0),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	move.l %d0,%d1
	or.b 13(%a0),%d1
	lea (16,%a0),%a6
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 17(%a0),%d0
	add.w %d1,%d0
	move.w %d0,%d1
	lsr.w #8,%d1
	move.b %d1,(%a1)
	move.b %d0,13(%a0)
	add.l (%a4),%a0
	move.b #1,6(%a0)
.L200:
	move.l %d6,%d0
	add.l %d6,%d0
	jra .L213
.L199:
	lea (gXPosPlayer:w,%pc),%a0
	move.l (%a0),%d1
	add.l (gXPosWorld:w,%pc),%d1
	lea (getRandom:w,%pc),%a1
	move.l %a1,%d7
	cmp.l %d1,%d0
	jge .L201
	jsr (%a1)
	moveq #95,%d1
	cmp.l %d0,%d1
	jge .L203
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	addq.w #2,%d0
.L210:
	move.w %d0,%d1
	lsr.w #8,%d1
	move.b %d1,(%a6)
	move.b %d0,1(%a6)
.L203:
	move.l %d6,%d0
	add.l %d6,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	lea 12(%a2,%d0.l),%a6
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	move.w %d0,%a1
	lea (gYPosPlayer:w,%pc),%a0
	cmp.l (%a0),%a1
	jge .L205
	move.l %d7,%a0
	jsr (%a0)
	moveq #95,%d1
	cmp.l %d0,%d1
	jge .L200
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	addq.w #2,%d0
.L211:
	move.w %d0,%d1
	lsr.w #8,%d1
	move.b %d1,(%a6)
	move.b %d0,1(%a6)
	jra .L200
.L201:
	jsr (%a1)
	moveq #95,%d1
	cmp.l %d0,%d1
	jge .L203
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	subq.w #2,%d0
	jra .L210
.L205:
	move.l %d7,%a0
	jsr (%a0)
	moveq #95,%d1
	cmp.l %d0,%d1
	jge .L200
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	subq.w #2,%d0
	jra .L211
.L185:
	move.l %d2,%a0
	add.l %d2,%a0
	add.l %a0,%a0
	move.l %a0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	sub.l %d2,%a0
	add.l %a0,%a0
	lea (%a2,%a0.l),%a0
	lea (10,%a0),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	move.l %d0,%d1
	or.b 11(%a0),%d1
	moveq #14,%d6
	lea (%a0,%d6.l),%a6
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	add.w %d1,%d0
	move.w %d0,%d1
	lsr.w #8,%d1
	move.b %d1,(%a1)
	move.b %d0,11(%a0)
	lea (12,%a0),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	move.l %d0,%d1
	or.b 13(%a0),%d1
	moveq #16,%d6
	lea (%a0,%d6.l),%a6
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	add.w %d1,%d0
	move.w %d0,%d1
	lsr.w #8,%d1
	move.b %d1,(%a1)
	move.b %d0,13(%a0)
	jra .L212
	.size	doMovements, .-doMovements
	.align	2
	.globl	drawDynObj
	.type	drawDynObj, @function
drawDynObj:
	lea (-28,%sp),%sp
	movem.l #16186,-(%sp)
	lea (listDynDefender:w,%pc),%a3
	moveq #0,%d4
	move.l %a3,%a2
	lea (gNoOfDynObj:w,%pc),%a0
	move.l %a0,64(%sp)
	lea (NKClib_page:w,%pc),%a1
	move.l %a1,52(%sp)
	lea (GDP_DRAWTO:w,%pc),%a4
	move.l %a4,48(%sp)
	lea (gXPosWorld:w,%pc),%a0
	move.l %a0,56(%sp)
	lea (CMDPRINT3:w,%pc),%a1
	move.l %a1,60(%sp)
.L215:
	move.l 64(%sp),%a1
	cmp.l (%a1),%d4
	jlt .L222
	movem.l (%sp)+,#23804
	lea (28,%sp),%sp
	rts
.L222:
	move.b (%a3),%d5
	jeq .L216
	move.l 52(%sp),%a4
	move.l (%a4),%a6
	move.l %d4,%d2
	add.l %d4,%d2
	move.l %d2,%d3
	add.l %d2,%d3
	add.l %d4,%d3
	lsl.l #3,%d3
	sub.l %d4,%d3
	move.l %d3,%d1
	add.l %d3,%d1
	lea (%a2,%d1.l),%a4
	lea (%a4,%a6.l),%a0
	cmp.b #1,8(%a0)
	jne .L216
	cmp.b #1,6(%a0)
	jne .L216
	moveq #10,%d7
	add.l %a4,%d7
	move.l %d7,%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.w %d0,%a1
	move.l %a1,40(%sp)
	cmp.b #3,%d5
	jeq .L217
	moveq #0,%d0
	move.b 28(%a3),%d0
	addq.l #7,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	moveq #0,%d1
	move.b 1(%a2,%d0.l),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d6
	move.b 2(%a2,%d0.l),%d6
	swap %d6
	clr.w %d6
	or.l %d1,%d6
	moveq #0,%d1
	move.b 3(%a2,%d0.l),%d1
	lsl.l #8,%d1
	or.l %d6,%d1
	or.b 4(%a2,%d0.l),%d1
	move.w %a1,%d0
	ext.l %d0
	cmp.b #4,%d5
	jeq .L218
	subq.b #6,%d5
	cmp.b #1,%d5
	jhi .L219
.L218:
	move.l 56(%sp),%a4
	move.l (%a4),%a1
	lea (-59,%a1),%a4
	cmp.l %a4,%d0
	jlt .L220
	move.l %a1,%d3
	add.l #571,%d3
	cmp.l %d3,%d0
	jgt .L220
	move.l %d1,-(%sp)
	move.l %d2,%d3
	add.l %d2,%d3
	add.l %d4,%d3
	lsl.l #3,%d3
	sub.l %d4,%d3
	move.l %d3,%d5
	add.l %d3,%d5
	add.l %a2,%d5
	move.w #12,%a4
	add.l %d5,%a4
	moveq #0,%d0
	move.b (%a4),%d0
	lsl.l #8,%d0
	or.b 1(%a4),%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.w 50(%sp),%a0
	sub.w %a1,%a0
	move.w %a0,%a0
	move.l %a0,-(%sp)
	move.l 72(%sp),%a1
	jsr (%a1)
	lea (%a6,%d3.l),%a0
	lea (29,%a0),%a1
	move.l %a1,%d1
	add.l %a1,%d1
	move.w #10,%a1
	add.l %d5,%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	move.l 68(%sp),%a1
	move.l (%a1),56(%sp)
	sub.w 58(%sp),%d0
	move.w %d0,%d3
	lsr.w #8,%d3
.L230:
	move.b %d3,(%a2,%d1.l)
	move.b %d0,1(%a2,%d1.l)
	lea (31,%a0),%a0
	move.l %a0,%d3
	add.l %a0,%d3
	moveq #0,%d0
	move.b (%a4),%d0
	lsl.l #8,%d0
	or.b 1(%a4),%d0
	move.l %d0,%d1
	lsr.l #8,%d1
	move.b %d1,(%a2,%d3.l)
	move.b %d0,1(%a2,%d3.l)
	lea (12,%sp),%sp
.L220:
	move.l %a6,%d0
	add.l %a6,%d0
	add.l %d0,%d0
	add.l %d2,%d2
	add.l %d4,%d2
	lsl.l #3,%d2
	sub.l %d4,%d2
	add.l %d2,%d2
	add.l %d2,%d0
	lea 66(%a2,%d0.l),%a0
	moveq #0,%d0
	move.b 28(%a3),%d0
	addq.l #7,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	moveq #0,%d5
	move.b 1(%a2,%d0.l),%d5
	lsl.w #8,%d5
	swap %d5
	clr.w %d5
	moveq #0,%d1
	move.b 2(%a2,%d0.l),%d1
	swap %d1
	clr.w %d1
	or.l %d1,%d5
	moveq #0,%d1
	move.b 3(%a2,%d0.l),%d1
	lsl.l #8,%d1
	or.l %d5,%d1
	or.b 4(%a2,%d0.l),%d1
	move.l %d1,%d0
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,(%a0)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.b %d1,1(%a0)
	move.l %d0,%d1
	lsr.l #8,%d1
	move.b %d1,2(%a0)
	move.b %d0,3(%a0)
	lea (%a2,%d2.l),%a0
	clr.b 6(%a6,%a0.l)
.L216:
	addq.l #1,%d4
	lea (78,%a3),%a3
	jra .L215
.L219:
	move.l %d1,-(%sp)
	lea (12,%a4),%a4
	moveq #0,%d1
	move.b (%a4),%d1
	lsl.l #8,%d1
	or.b 1(%a4),%d1
	move.w %d1,%a0
	move.l %a0,-(%sp)
	move.l %d0,-(%sp)
	move.l 72(%sp),%a1
	jsr (%a1)
	lea (%a6,%d3.l),%a0
	lea (29,%a0),%a1
	move.l %a1,%d1
	add.l %a1,%d1
	move.l %d7,%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	move.l %d0,%d3
	lsr.l #8,%d3
	jra .L230
.L217:
	cmp.b #1,19(%a3)
	jne .L223
	moveq #-1,%d3
.L221:
	add.l %d2,%d2
	add.l %d4,%d2
	lsl.l #3,%d2
	sub.l %d4,%d2
	move.l %d2,%d7
	add.l %d2,%d7
	add.l %a2,%d7
	move.w #12,%a6
	add.l %d7,%a6
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	ext.l %d0
	move.w %d3,%d1
	lsl.w #4,%d1
	move.w %d3,%a4
	sub.w %d1,%a4
	move.w %a4,%d1
	add.w 42(%sp),%d1
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d1,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d1
	move.b %d1,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-266.w
#APP
| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-284.w
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.w #10,%a4
	add.l %d7,%a4
	moveq #0,%d0
	move.b (%a4),%d0
	lsl.l #8,%d0
	or.b 1(%a4),%d0
	move.l %d3,%d1
	lsl.l #4,%d1
	sub.l %d3,%d1
	ext.l %d0
	move.l %d1,%a1
	pea (%a1,%d0.l)
	move.l 56(%sp),%a0
	jsr (%a0)
#APP
| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #3,-284.w
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	move.w %d0,%a1
	move.l %a1,-(%sp)
	moveq #0,%d0
	move.b (%a4),%d0
	lsl.l #8,%d0
	or.b 1(%a4),%d0
	move.l %d3,%d6
	add.l %d3,%d6
	move.l %d6,%d5
	add.l %d3,%d5
	move.l %d5,%d1
	lsl.l #4,%d1
	sub.l %d5,%d1
	ext.l %d0
	move.l %d1,%a0
	pea (%a0,%d0.l)
	move.l 64(%sp),%a1
	jsr (%a1)
#APP
| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #2,-284.w
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	moveq #0,%d0
	move.b (%a4),%d0
	lsl.l #8,%d0
	or.b 1(%a4),%d0
	move.l %d3,%d1
	lsl.l #6,%d1
	add.l %d3,%d1
	ext.l %d0
	move.l %d1,%a1
	pea (%a1,%d0.l)
	move.l 72(%sp),%a0
	jsr (%a0)
#APP
| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-284.w
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	move.w %d0,%a1
	move.l %a1,-(%sp)
	moveq #0,%d0
	move.b (%a4),%d0
	lsl.l #8,%d0
	or.b 1(%a4),%d0
	add.l %d6,%d6
	add.l %d6,%d3
	move.l %d3,%d6
	lsl.l #4,%d6
	add.l %d6,%d3
	ext.l %d0
	move.l %d3,%a0
	pea (%a0,%d0.l)
	move.l 80(%sp),%a1
	jsr (%a1)
	move.l 84(%sp),%a0
	move.l (%a0),%a1
	lea (%a1,%d2.l),%a0
	moveq #29,%d1
	add.l %a0,%d1
	add.l %d1,%d1
	moveq #0,%d0
	move.b (%a4),%d0
	lsl.l #8,%d0
	or.b 1(%a4),%d0
	move.l %d0,%d2
	lsr.l #8,%d2
	move.b %d2,(%a2,%d1.l)
	move.b %d0,1(%a2,%d1.l)
	lea (31,%a0),%a0
	move.l %a0,%d2
	add.l %a0,%d2
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 1(%a6),%d0
	move.l %d0,%d1
	lsr.l #8,%d1
	move.b %d1,(%a2,%d2.l)
	move.b %d0,1(%a2,%d2.l)
	clr.b 6(%a1,%d7.l)
	lea (32,%sp),%sp
	jra .L216
.L223:
	moveq #1,%d3
	jra .L221
	.size	drawDynObj, .-drawDynObj
	.align	2
	.globl	clearDynObj
	.type	clearDynObj, @function
clearDynObj:
	subq.l #8,%sp
	movem.l #16186,-(%sp)
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-288.w
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #97,-282.w
	lea (listDynDefender:w,%pc),%a3
	moveq #0,%d6
	move.l %a3,%a2
	lea (gNoOfDynObj:w,%pc),%a0
	move.l %a0,40(%sp)
	lea (NKClib_page:w,%pc),%a4
	lea (GDP_DRAWTO:w,%pc),%a1
	move.l %a1,44(%sp)
	lea (memset:w,%pc),%a6
	lea (gXPosWorld:w,%pc),%a0
	move.l %a0,%d5
.L232:
	move.l 40(%sp),%a1
	cmp.l (%a1),%d6
	jlt .L243
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #17,-282.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-288.w
	movem.l (%sp)+,#23804
	addq.l #8,%sp
	rts
.L243:
	move.b (%a3),%d1
	jeq .L234
	move.l (%a4),%a0
	move.l %d6,%d2
	add.l %d6,%d2
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d6,%d0
	lsl.l #3,%d0
	sub.l %d6,%d0
	move.l %d0,%a1
	add.l %d0,%a1
	lea (%a2,%a1.l),%a1
	cmp.b #1,6(%a0,%a1.l)
	jne .L236
	cmp.b #3,%d1
	jeq .L237
	cmp.b #4,%d1
	jeq .L238
	subq.b #6,%d1
	cmp.b #1,%d1
	jls .L238
	add.l %d0,%a0
	moveq #31,%d0
	add.l %a0,%d0
	add.l %d0,%d0
	moveq #0,%d1
	move.b (%a2,%d0.l),%d1
	lsl.l #8,%d1
	or.b 1(%a2,%d0.l),%d1
	ext.l %d1
	lea (29,%a0),%a0
	add.l %a0,%a0
	moveq #0,%d0
	move.b (%a2,%a0.l),%d0
	lsl.l #8,%d0
	or.b 1(%a2,%a0.l),%d0
	add.w #-14,%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d0
	move.b %d0,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d1,-266.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #10,-288.w
	move.l (%a4),%a0
	tst.b 8(%a0,%a1.l)
	jne .L236
	cmp.w #0,%a0
	seq %d0
	ext.w %d0
	move.w %d0,%a0
	sub.l %a0,%a1
	tst.b 8(%a1)
	jne .L236
.L248:
	pea 78.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	jra .L249
.L238:
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d6,%d0
	lsl.l #3,%d0
	sub.l %d6,%d0
	move.l %d0,%d4
	add.l %d0,%d4
	move.l %a2,%d3
	add.l %d4,%d3
	tst.b 8(%a0,%d3.l)
	jne .L240
	cmp.w #0,%a0
	seq %d1
	ext.w %d1
	ext.l %d1
	sub.l %d1,%d3
	move.l %d3,%a1
	tst.b 8(%a1)
	jne .L240
	move.l %a0,%d1
	add.l %a0,%d1
	add.l %d1,%d1
	add.l %d4,%d1
	lea 66(%a2,%d1.l),%a1
	moveq #0,%d7
	move.b (%a1),%d7
	lsl.w #8,%d7
	swap %d7
	clr.w %d7
	moveq #0,%d1
	move.b 1(%a1),%d1
	swap %d1
	clr.w %d1
	or.l %d1,%d7
	moveq #0,%d1
	move.b 2(%a1),%d1
	lsl.l #8,%d1
	or.l %d7,%d1
	or.b 3(%a1),%d1
	move.l %d1,-(%sp)
	add.l %d0,%a0
	lea (31,%a0),%a1
	move.l %a1,%d1
	add.l %a1,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a2,%d1.l),%d0
	move.w %d0,%a1
	move.l %a1,-(%sp)
	lea (29,%a0),%a0
	add.l %a0,%a0
	moveq #0,%d0
	move.b (%a2,%a0.l),%d0
	lsl.l #8,%d0
	or.b 1(%a2,%a0.l),%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	lea (CMDPRINT3:w,%pc),%a0
	jsr (%a0)
	pea 78.w
	clr.l -(%sp)
	move.l %a3,-(%sp)
	jsr (%a6)
	lea (24,%sp),%sp
.L236:
	move.l (%a4),%a1
	add.l %d2,%d2
	add.l %d6,%d2
	lsl.l #3,%d2
	move.l %d2,%a0
	sub.l %d6,%a0
	add.l %a0,%a0
	lea (%a2,%a0.l),%a0
	tst.b 8(%a1,%a0.l)
	jne .L234
	cmp.w #0,%a1
	seq %d0
	ext.w %d0
	move.w %d0,%a1
	sub.l %a1,%a0
	clr.b 8(%a0)
.L234:
	addq.l #1,%d6
	lea (78,%a3),%a3
	jra .L232
.L240:
	move.l %d5,%a1
	move.l (%a1),%d3
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d6,%d0
	lsl.l #3,%d0
	sub.l %d6,%d0
	move.l %d0,%d7
	add.l %d0,%d7
	lea 10(%a2,%d7.l),%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	or.b 1(%a1),%d1
	move.w %d1,%a1
	moveq #-99,%d1
	add.l %d3,%d1
	cmp.l %d1,%a1
	jlt .L236
	add.l #611,%d3
	cmp.l %a1,%d3
	jlt .L236
	move.l %a0,%d1
	add.l %a0,%d1
	add.l %d1,%d1
	add.l %d1,%d7
	lea 66(%a2,%d7.l),%a1
	moveq #0,%d7
	move.b (%a1),%d7
	lsl.w #8,%d7
	swap %d7
	clr.w %d7
	moveq #0,%d1
	move.b 1(%a1),%d1
	swap %d1
	clr.w %d1
	or.l %d1,%d7
	moveq #0,%d1
	move.b 2(%a1),%d1
	lsl.l #8,%d1
	or.l %d7,%d1
	or.b 3(%a1),%d1
	move.l %d1,-(%sp)
	add.l %d0,%a0
	lea (31,%a0),%a1
	move.l %a1,%d1
	add.l %a1,%d1
	moveq #0,%d0
	move.b (%a2,%d1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a2,%d1.l),%d0
	move.w %d0,%a1
	move.l %a1,-(%sp)
	lea (29,%a0),%a0
	add.l %a0,%a0
	moveq #0,%d0
	move.b (%a2,%a0.l),%d0
	lsl.l #8,%d0
	or.b 1(%a2,%a0.l),%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	lea (CMDPRINT3:w,%pc),%a0
	jsr (%a0)
.L249:
	lea (12,%sp),%sp
	jra .L236
.L237:
	cmp.b #1,19(%a3)
	jne .L244
	moveq #-1,%d1
.L241:
	move.l %d2,%d3
	add.l %d2,%d3
	add.l %d6,%d3
	lsl.l #3,%d3
	sub.l %d6,%d3
	add.l %d3,%a0
	lea (31,%a0),%a1
	add.l %a1,%a1
	moveq #0,%d0
	move.b (%a2,%a1.l),%d0
	lsl.l #8,%d0
	or.b 1(%a2,%a1.l),%d0
	ext.l %d0
	lea (29,%a0),%a0
	add.l %a0,%a0
	moveq #0,%d7
	move.b (%a2,%a0.l),%d7
	lsl.l #8,%d7
	move.l %d7,%d4
	or.b 1(%a2,%a0.l),%d4
	move.w %d1,%d7
	lsl.w #4,%d7
	move.w %d1,%a1
	sub.w %d7,%a1
	move.w %a1,%d7
	add.w %d4,%d7
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d7,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d7
	move.b %d7,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-266.w
	move.l (%a4),%d4
	move.l %d3,%a0
	add.l %d4,%a0
	lea (31,%a0),%a1
	move.l %a1,%d7
	add.l %a1,%d7
	moveq #0,%d0
	move.b (%a2,%d7.l),%d0
	lsl.l #8,%d0
	or.b 1(%a2,%d7.l),%d0
	move.w %d0,%a1
	move.l %a1,-(%sp)
	lea (29,%a0),%a0
	add.l %a0,%a0
	moveq #0,%d7
	move.b (%a2,%a0.l),%d7
	lsl.l #8,%d7
	or.b 1(%a2,%a0.l),%d7
	move.l %d7,%a1
	move.l %d1,%d0
	add.l %d1,%d0
	add.l %d1,%d0
	move.l %d0,%d7
	lsl.l #5,%d7
	move.l %d7,%a0
	add.l %d0,%a0
	add.l %d1,%a0
	move.w %a1,%a1
	pea (%a1,%a0.l)
	move.l 52(%sp),%a0
	jsr (%a0)
	add.l %d3,%d3
	lea (%a2,%d3.l),%a0
	addq.l #8,%sp
	tst.b 8(%a0,%d4.l)
	jne .L236
	tst.l %d4
	seq %d0
	ext.w %d0
	move.w %d0,%a1
	sub.l %a1,%a0
	tst.b 8(%a0)
	jne .L236
	jra .L248
.L244:
	moveq #1,%d1
	jra .L241
	.size	clearDynObj, .-clearDynObj
	.align	2
	.globl	laser
	.type	laser, @function
laser:
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	move.l (gLaserbeamSpeed:w,%pc),%d1
	move.w (gYPosPlayer+2:w,%pc),%a2
	move.w (gXPosPlayer+2:w,%pc),%a1
	lea (addDynObj:w,%pc),%a0
	lea (gDirection:w,%pc),%a3
	tst.l (%a3)
	jne .L251
	clr.l -(%sp)
	clr.l -(%sp)
	move.w %d1,%a3
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a1,-(%sp)
	pea 3.w
	jsr (%a0)
	move.l %d0,%a0
	clr.b 19(%a0)
.L253:
	lea (24,%sp),%sp
	move.l (%sp)+,%a2
	move.l (%sp)+,%a3
	rts
.L251:
	clr.l -(%sp)
	clr.l -(%sp)
	neg.w %d1
	move.w %d1,%a3
	move.l %a3,-(%sp)
	move.l %a2,-(%sp)
	move.l %a1,-(%sp)
	pea 3.w
	jsr (%a0)
	move.l %d0,%a0
	move.b #1,19(%a0)
	jra .L253
	.size	laser, .-laser
	.align	2
	.globl	doJoystickFire
	.type	doJoystickFire, @function
doJoystickFire:
	lea (laser:w,%pc),%a1
	jmp (%a1)
	.size	doJoystickFire, .-doJoystickFire
	.align	2
	.globl	processJoystick
	.type	processJoystick, @function
processJoystick:
	move.l %a2,-(%sp)
	move.l %d2,-(%sp)
	move.b -416.w,%d0
	move.b -414.w,%d2
	lsl.w #8,%d2
	and.w #255,%d0
	add.w %d0,%d2
	move.b %d2,%d0
	or.b #16,%d2
	lea (withFire:w,%pc),%a0
	clr.l (%a0)
	lea (joystickFireAllowed:w,%pc),%a2
	cmp.b #-1,%d0
	jne .L256
	lea (joystickRamp:w,%pc),%a0
	clr.l (%a0)
	lea (joystickAccel:w,%pc),%a0
	move.l (minJoystickAccel:w,%pc),(%a0)
	moveq #1,%d0
	move.l %d0,(%a2)
	lea (doJoystickNothing:w,%pc),%a1
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	jmp (%a1)
.L256:
	btst #4,%d0
	jne .L257
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L258
	lea (laser:w,%pc),%a0
	jsr (%a0)
	lea (gLastTickFired:w,%pc),%a0
	move.l (gTick:w,%pc),(%a0)
	clr.l (%a2)
.L258:
	lea (doJoystickLeft:w,%pc),%a0
	cmp.b #-2,%d2
	jeq .L267
	lea (doJoystickRight:w,%pc),%a0
	cmp.b #-3,%d2
	jeq .L267
	lea (doJoystickUp:w,%pc),%a0
	cmp.b #-5,%d2
	jeq .L267
	lea (doJoystickDown:w,%pc),%a0
	cmp.b #-9,%d2
	jeq .L267
	lea (doJoystickUpLeft:w,%pc),%a0
	cmp.b #-6,%d2
	jeq .L267
	lea (doJoystickUpRight:w,%pc),%a0
	cmp.b #-7,%d2
	jeq .L267
	lea (doJoystickDownLeft:w,%pc),%a0
	cmp.b #-10,%d2
	jeq .L267
	cmp.b #-11,%d2
	jne .L255
	lea (doJoystickDownRight:w,%pc),%a0
.L267:
	jsr (%a0)
	lea (gLastMoveFrame:w,%pc),%a0
	move.l (gFrame:w,%pc),(%a0)
.L255:
	move.l (%sp)+,%d2
	move.l (%sp)+,%a2
	rts
.L257:
	moveq #1,%d0
	move.l %d0,(%a2)
	jra .L258
	.size	processJoystick, .-processJoystick
	.section	.rodata.str1.1
.LC11:
	.string	"   "
.LC12:
	.string	""
	.text
	.align	2
	.globl	processKeyboard
	.type	processKeyboard, @function
processKeyboard:
	movem.l #12336,-(%sp)
	move.b -304.w,%d3
	move.b -302.w,%d0
	lea (NKClib_page:w,%pc),%a2
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L269
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L270:
	pea 2.w
	clr.l -(%sp)
	pea (.LC11:w,%pc)
	pea 200.w
	pea 10.w
	lea (DebugPrintPos:w,%pc),%a3
	jsr (%a3)
	lea (20,%sp),%sp
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L271
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L272:
	pea 2.w
	clr.l -(%sp)
	pea (.LC11:w,%pc)
	pea 200.w
	pea 10.w
	jsr (%a3)
	lea (20,%sp),%sp
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L273
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L274:
	moveq #0,%d2
	move.b %d3,%d2
	pea 1.w
	move.l %d2,-(%sp)
	pea (.LC12:w,%pc)
	pea 200.w
	pea 10.w
	jsr (%a3)
	lea (20,%sp),%sp
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L275
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L276:
	pea 1.w
	move.l %d2,-(%sp)
	pea (.LC12:w,%pc)
	pea 200.w
	pea 10.w
	jsr (%a3)
	lea (20,%sp),%sp
	cmp.b #112,%d3
	jne .L277
.L278:
	clr.l -(%sp)
	lea (exit:w,%pc),%a0
	jsr (%a0)
.L269:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a2)
	jra .L270
.L271:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a2)
	jra .L272
.L273:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a2)
	jra .L274
.L275:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a2)
	jra .L276
.L277:
	cmp.b #-101,%d3
	jeq .L278
	tst.b %d3
	jne .L268
	move.b -304.w,%d2
	cmp.b #-128,%d2
	jhi .L280
	move.b -302.w,%d0
.L280:
	add.b #-128,%d2
	cmp.b #100,%d2
	jeq .L281
	cmp.b #-124,%d2
	jne .L282
.L281:
	lea (doJoystickRight:w,%pc),%a0
	jsr (%a0)
	moveq #1,%d3
.L282:
	cmp.b #115,%d2
	jne .L283
	lea (doJoystickLeft:w,%pc),%a2
	jsr (%a2)
	jsr (%a2)
.L284:
	lea (gLastMoveFrame:w,%pc),%a0
	move.l (gFrame:w,%pc),(%a0)
.L268:
	movem.l (%sp)+,#3084
	rts
.L300:
	cmp.b #120,%d2
	jne .L285
	lea (doJoystickDown:w,%pc),%a0
	jra .L301
.L285:
	cmp.b #32,%d2
	jne .L286
	lea (laser:w,%pc),%a0
	jsr (%a0)
.L287:
	lea (doJoystickNothing:w,%pc),%a1
	movem.l (%sp)+,#3084
	jmp (%a1)
.L286:
	cmp.b #113,%d2
	jne .L288
	lea (gGameState:w,%pc),%a0
	moveq #5,%d0
	move.l %d0,(%a0)
	jra .L284
.L288:
	tst.b %d3
	jeq .L287
	jra .L284
.L283:
	cmp.b #101,%d2
	jne .L300
	lea (doJoystickUp:w,%pc),%a0
.L301:
	jsr (%a0)
	jra .L284
	.size	processKeyboard, .-processKeyboard
	.align	2
	.globl	destroySpaceship
	.type	destroySpaceship, @function
destroySpaceship:
	movem.l #14394,-(%sp)
	move.l (gNoOfDynObj:w,%pc),%d1
	lea (listDynDefender:w,%pc),%a0
	add.l (NKClib_page:w,%pc),%a0
	moveq #0,%d0
.L303:
	lea (78,%a0),%a0
	cmp.l %d1,%d0
	jlt .L304
	moveq #50,%d3
	lea (getRandom:w,%pc),%a3
	lea (__divsi3:w,%pc),%a2
	lea (gYPosPlayer:w,%pc),%a0
	move.l %a0,%d2
	lea (gXPosPlayer:w,%pc),%a6
	lea (addDynObj:w,%pc),%a4
.L305:
	jsr (%a3)
	move.l %d0,%d4
	jsr (%a3)
	pea (SPRITE_DEBRIS_SMALL:w,%pc)
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d1,%d1
	add.l %d1,%d0
	add.l %d0,%d0
	pea 100.w
	move.l %d0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	subq.l #5,%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.l %d4,%d0
	add.l %d4,%d0
	add.l %d0,%d0
	add.l %d4,%d0
	add.l %d0,%d0
	add.l %d0,%d0
	pea 100.w
	move.l %d0,-(%sp)
	jsr (%a2)
	addq.l #8,%sp
	moveq #-10,%d1
	add.l %d1,%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.l %d2,%a0
	move.w 2(%a0),%a0
	move.l %a0,-(%sp)
	move.w 2(%a6),%a0
	move.l %a0,-(%sp)
	pea 5.w
	jsr (%a4)
	move.l %d0,%d4
	jsr (%a3)
	move.l %d0,%d1
	lsl.l #4,%d1
	sub.l %d0,%d1
	move.l %d1,%d0
	add.l %d1,%d0
	pea 100.w
	move.l %d0,-(%sp)
	jsr (%a2)
	add.b #10,%d0
	move.l %d4,%a0
	move.b %d0,21(%a0)
	subq.l #1,%d3
	lea (32,%sp),%sp
	jne .L305
	lea (gNoOfMournFrames:w,%pc),%a0
	moveq #40,%d0
	move.l %d0,(%a0)
	lea (gGameState:w,%pc),%a0
	moveq #3,%d1
	move.l %d1,(%a0)
	lea (gGameStats:w,%pc),%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b (gGameStats+1:w,%pc),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b (gGameStats+2:w,%pc),%d0
	lsl.l #8,%d0
	or.l %d0,%d1
	moveq #0,%d0
	move.b (gGameStats+3:w,%pc),%d0
	or.l %d1,%d0
	subq.l #1,%d0
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,(%a0)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.b %d1,1(%a0)
	move.l %d0,%d1
	lsr.l #8,%d1
	move.b %d1,2(%a0)
	move.b %d0,3(%a0)
	move.b #1,20(%a0)
	movem.l (%sp)+,#23580
	rts
.L304:
	clr.b -70(%a0)
	move.b #1,-72(%a0)
	addq.l #1,%d0
	jra .L303
	.size	destroySpaceship, .-destroySpaceship
	.align	2
	.globl	doCollisionsShort
	.type	doCollisionsShort, @function
doCollisionsShort:
	movem.l #14384,-(%sp)
	move.l (gNoOfDynObj:w,%pc),%d2
	moveq #14,%d3
	not.b %d3
	sub.l (gRadarScreenSizeY:w,%pc),%d3
	move.l (NKClib_page:w,%pc),%a2
	lea (listDynDefender:w,%pc),%a1
	moveq #0,%d1
	move.l %a1,%d4
.L308:
	cmp.l %d2,%d1
	jlt .L311
	movem.l (%sp)+,#3100
	rts
.L311:
	cmp.b #5,(%a1)
	jne .L309
	move.l %d1,%a0
	add.l %d1,%a0
	add.l %a0,%a0
	move.l %a0,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	sub.l %d1,%a0
	add.l %a0,%a0
	add.l %d4,%a0
	lea (10,%a0),%a3
	moveq #0,%d0
	move.b (%a3),%d0
	lsl.l #8,%d0
	or.b 11(%a0),%d0
	subq.w #1,%d0
	cmp.w #510,%d0
	jhi .L310
	lea (12,%a0),%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.w %d0,%a0
	cmp.l %a0,%d3
	jgt .L309
.L310:
	clr.b 8(%a1,%a2.l)
.L309:
	addq.l #1,%d1
	lea (78,%a1),%a1
	jra .L308
	.size	doCollisionsShort, .-doCollisionsShort
	.align	2
	.globl	doCollisions
	.type	doCollisions, @function
doCollisions:
	lea (-40,%sp),%sp
	movem.l #16186,-(%sp)
	lea (listDynDefender:w,%pc),%a4
	move.l %a4,%a2
	moveq #0,%d2
	lea (gNoOfDynObj:w,%pc),%a0
	move.l %a0,64(%sp)
	move.l %a4,%a3
	lea (gXPosWorld:w,%pc),%a6
	lea (pointInDynOby:w,%pc),%a1
	move.l %a1,50(%sp)
.L313:
	move.l 64(%sp),%a0
	cmp.l (%a0),%d2
	jlt .L343
.L312:
	movem.l (%sp)+,#23804
	lea (40,%sp),%sp
	rts
.L343:
	move.b (%a2),%d0
	cmp.b #7,%d0
	jne .L314
	move.l %d2,%d0
	add.l %d2,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d2,%d1
	lsl.l #3,%d1
	sub.l %d2,%d1
	add.l %d1,%d1
	lea (%a3,%d1.l),%a1
	lea (12,%a1),%a0
	moveq #0,%d3
	move.b (%a0),%d3
	lsl.l #8,%d3
	or.b 13(%a1),%d3
	move.w %d3,%a0
	move.w %a0,%d1
	moveq #9,%d3
	not.b %d3
	sub.l (gRadarScreenSizeY:w,%pc),%d3
	cmp.l %a0,%d3
	jle .L319
	cmp.w #20,%d1
	jle .L319
	lea (10,%a1),%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	or.b 1(%a1),%d1
	add.w #-8001,%d1
	cmp.w #3998,%d1
	jls .L316
.L319:
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	lea (%a4,%d0.l),%a0
	add.l (NKClib_page:w,%pc),%a0
	clr.b 8(%a0)
	jra .L324
.L316:
	move.l %a2,-(%sp)
	moveq #0,%d1
	move.b (listDynDefender+12:w,%pc),%d1
	lsl.l #8,%d1
	moveq #0,%d0
	move.b (listDynDefender+13:w,%pc),%d0
	or.l %d1,%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	moveq #0,%d1
	move.b (listDynDefender+10:w,%pc),%d1
	lsl.l #8,%d1
	moveq #0,%d0
	move.b (listDynDefender+11:w,%pc),%d0
	or.l %d1,%d0
	move.w %d0,%a0
	add.l (%a6),%a0
	move.l %a0,-(%sp)
	move.l 62(%sp),%a1
	jsr (%a1)
	lea (12,%sp),%sp
	tst.l %d0
	jeq .L324
	lea (destroySpaceship:w,%pc),%a1
	movem.l (%sp)+,#23804
	lea (40,%sp),%sp
	jmp (%a1)
.L314:
	cmp.b #5,%d0
	jne .L318
	move.l %d2,%d0
	add.l %d2,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d2,%d1
	lsl.l #3,%d1
	move.l %d1,%a0
	sub.l %d2,%a0
	add.l %a0,%a0
	lea (%a3,%a0.l),%a0
	lea (10,%a0),%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	or.b 11(%a0),%d1
	subq.w #1,%d1
	cmp.w #510,%d1
	jhi .L319
	lea (12,%a0),%a0
	moveq #0,%d1
	move.b (%a0),%d1
	lsl.l #8,%d1
	or.b 1(%a0),%d1
	move.w %d1,%a0
	move.w %a0,%d1
	move.w #231,%a1
	sub.l (gRadarScreenSizeY:w,%pc),%a1
	cmp.l %a0,%a1
	jle .L319
	cmp.w #20,%d1
	jle .L319
.L324:
	move.b (%a2),%d0
	move.l 64(%sp),%a1
	move.l (%a1),60(%sp)
	cmp.b #1,%d0
	jne .L328
	move.l %d2,%a0
	add.l %d2,%a0
	add.l %a0,%a0
	move.l %a0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	sub.l %d2,%a0
	add.l %a0,%a0
	lea 74(%a3,%a0.l),%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d0
	move.b 1(%a1),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d1
	moveq #0,%d0
	move.b 2(%a1),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a1),%d0
	tst.l %d0
	jne .L330
	move.l (%a6),%d4
	move.l %a4,%d3
	moveq #0,%d7
	lea (%a4,%a0.l),%a0
	moveq #12,%d5
	add.l %a0,%d5
	moveq #10,%d6
	add.l %a0,%d6
	lea (74,%a0),%a0
.L331:
	cmp.l 60(%sp),%d7
	jlt .L333
.L330:
	addq.l #1,%d2
	lea (78,%a2),%a2
	jra .L313
.L318:
	cmp.b #6,%d0
	jne .L321
	move.b 53(%a2),%d0
	cmp.b #5,%d0
	jeq .L322
	cmp.b #6,%d0
	jne .L324
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	lea 12(%a3,%d0.l),%a0
	moveq #0,%d3
	move.b (%a0),%d3
	lsl.l #8,%d3
	or.b 1(%a0),%d3
	ext.l %d3
	move.l %d3,-(%sp)
	lea (getTerrainY:w,%pc),%a0
	jsr (%a0)
	addq.l #4,%sp
	move.w (gTerrainOffsetY:w,%pc),%a0
	move.l %d0,%d0
	jpl .L361
	addq.l #1,%d0
.L361:
	asr.l #1,%d0
	add.l %d0,%a0
	cmp.l %d3,%a0
	jlt .L324
	jra .L359
.L322:
	move.l %d2,%a0
	add.l %d2,%a0
	add.l %a0,%a0
	move.l %a0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	sub.l %d2,%a0
	add.l %a0,%a0
	lea (%a3,%a0.l),%a0
	lea (12,%a0),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 13(%a0),%d0
	lea (56,%a0),%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	or.b 57(%a0),%d1
	cmp.w %d1,%d0
	jgt .L324
	add.l (NKClib_page:w,%pc),%a0
	clr.b 8(%a0)
.L359:
	clr.b 53(%a2)
	lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
	subq.l #1,(%a0)
	lea (gLastAbductionFrame:w,%pc),%a0
	move.l (gFrame:w,%pc),(%a0)
	jra .L324
.L321:
	cmp.b #4,%d0
	jne .L324
	move.l %a2,-(%sp)
	moveq #0,%d1
	move.b (listDynDefender+12:w,%pc),%d1
	lsl.l #8,%d1
	moveq #0,%d0
	move.b (listDynDefender+13:w,%pc),%d0
	or.l %d1,%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	moveq #0,%d1
	move.b (listDynDefender+10:w,%pc),%d1
	lsl.l #8,%d1
	moveq #0,%d0
	move.b (listDynDefender+11:w,%pc),%d0
	or.l %d1,%d0
	move.w %d0,%a0
	add.l (%a6),%a0
	move.l %a0,-(%sp)
	move.l 62(%sp),%a1
	jsr (%a1)
	lea (12,%sp),%sp
	tst.l %d0
	jne .L312
	move.b 53(%a2),%d0
	cmp.b #2,%d0
	jeq .L326
	cmp.b #3,%d0
	jeq .L327
	cmp.b #1,%d0
	jne .L324
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	lea (12,%a0),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 13(%a0),%d0
	ext.l %d0
	moveq #56,%d4
	add.l %a0,%d4
	move.l %d4,%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	or.b 1(%a1),%d1
	move.w %d1,%d7
	ext.l %d7
	moveq #16,%d3
	add.l %a0,%d3
	move.l %d3,%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	or.b 1(%a1),%d1
	move.w %d1,%d5
	moveq #15,%d6
	lsr.w %d6,%d5
	add.w %d5,%d1
	asr.w #1,%d1
	move.l %d7,%a1
	sub.w %d1,%a1
	cmp.l %d0,%a1
	jlt .L324
	lea (54,%a0),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 55(%a0),%d0
	move.w %d0,%a1
	move.l %a1,-(%sp)
	lea (getTerrainY:w,%pc),%a1
	move.l %a0,46(%sp)
	jsr (%a1)
	addq.l #4,%sp
	move.l %d0,%d0
	jpl .L362
	addq.l #1,%d0
.L362:
	asr.l #1,%d0
	lea (gTerrainOffsetY:w,%pc),%a1
	add.w (%a1),%d0
	move.w %d0,%d1
	lsr.w #8,%d1
	move.l %d4,%a1
	move.b %d1,(%a1)
	move.b %d0,1(%a1)
	move.l 42(%sp),%a0
	lea (14,%a0),%a0
	clr.b (%a0)
	clr.b 1(%a0)
	move.l %d3,%a0
	st (%a0)
	st 1(%a0)
	move.b #2,53(%a2)
	jra .L324
.L326:
	move.l %d2,%a0
	add.l %d2,%a0
	add.l %a0,%a0
	move.l %a0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	sub.l %d2,%a0
	add.l %a0,%a0
	lea (%a3,%a0.l),%a0
	lea (12,%a0),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 13(%a0),%d0
	lea (56,%a0),%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	or.b 57(%a0),%d1
	cmp.w %d1,%d0
	jgt .L324
	clr.w %d1
	move.b 18(%a2),%d1
	move.l (gRadarScreenPosY:w,%pc),%d0
	sub.w %d1,%d0
	move.w %d0,%d1
	lsr.w #8,%d1
	move.b %d1,(%a1)
	move.b %d0,57(%a0)
	lea (14,%a0),%a1
	clr.b (%a1)
	clr.b 15(%a0)
	lea (16,%a0),%a1
	moveq #0,%d3
	move.b (gUpSpeed+2:w,%pc),%d3
	move.b %d3,(%a1)
	moveq #0,%d1
	move.b (gUpSpeed+3:w,%pc),%d1
	move.b %d1,17(%a0)
	move.b #3,53(%a2)
	lea (74,%a0),%a0
	moveq #0,%d4
	move.b (%a0),%d4
	lsl.w #8,%d4
	swap %d4
	clr.w %d4
	moveq #0,%d0
	move.b 1(%a0),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d4
	moveq #0,%d0
	move.b 2(%a0),%d0
	lsl.l #8,%d0
	or.l %d4,%d0
	or.b 3(%a0),%d0
	move.l %d0,%a0
	move.b #3,53(%a0)
	move.b %d3,16(%a0)
	move.b %d1,17(%a0)
	jra .L324
.L327:
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	lea (12,%a0),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 13(%a0),%d0
	lea (56,%a0),%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	or.b 57(%a0),%d1
	cmp.w %d1,%d0
	jlt .L324
	move.b #4,53(%a2)
	move.l (NKClib_page:w,%pc),%a1
	clr.b 8(%a1,%a0.l)
	lea (74,%a0),%a0
	moveq #0,%d1
	move.b (%a0),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d0
	move.b 1(%a0),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d1
	moveq #0,%d0
	move.b 2(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a0),%d0
	move.l %d0,%a0
	move.b #4,53(%a0)
	clr.b 8(%a1,%d0.l)
	lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
	subq.l #1,(%a0)
	lea (gLastAbductionFrame:w,%pc),%a0
	move.l (gFrame:w,%pc),(%a0)
	lea (gGameStats:w,%pc),%a0
	moveq #0,%d0
	move.b (gGameStats+16:w,%pc),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b (gGameStats+17:w,%pc),%d1
	swap %d1
	clr.w %d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b (gGameStats+18:w,%pc),%d0
	lsl.l #8,%d0
	or.l %d0,%d1
	moveq #0,%d0
	move.b (gGameStats+19:w,%pc),%d0
	or.l %d1,%d0
	subq.l #1,%d0
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,16(%a0)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.b %d1,17(%a0)
	move.l %d0,%d1
	lsr.l #8,%d1
	move.b %d1,18(%a0)
	move.b %d0,19(%a0)
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-112,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-11,-266.w
	jra .L324
.L333:
	move.l %d3,%a1
	cmp.b #6,(%a1)
	jne .L332
	cmp.b #5,53(%a1)
	jne .L332
	move.l %d3,-(%sp)
	move.l %d5,%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	move.w %d0,%a1
	move.l %a1,-(%sp)
	move.l %d6,%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	ext.l %d0
	move.l %d4,%a1
	pea (%a1,%d0.l)
	move.l %a0,54(%sp)
	move.l 62(%sp),%a1
	jsr (%a1)
	lea (12,%sp),%sp
	move.l 42(%sp),%a0
	tst.l %d0
	jeq .L332
	move.l %d3,%d0
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,(%a0)
	move.l %d3,%d0
	clr.w %d0
	swap %d0
	move.b %d0,1(%a0)
	move.l %d3,%d0
	lsr.l #8,%d0
	move.b %d0,2(%a0)
	move.b %d3,3(%a0)
	move.l %d7,%d0
	add.l %d7,%d0
	add.l %d0,%d0
	add.l %d7,%d0
	lsl.l #3,%d0
	sub.l %d7,%d0
	add.l %d0,%d0
	lea 16(%a4,%d0.l),%a1
	clr.b (%a1)
	clr.b 1(%a1)
	move.b #6,53(%a2)
	move.l %d3,%a1
	move.b #6,53(%a1)
	lea (gNoOfEnemiesOnAbduction:w,%pc),%a1
	subq.l #1,(%a1)
.L332:
	addq.l #1,%d7
	moveq #78,%d0
	add.l %d0,%d3
	jra .L331
.L328:
	cmp.b #3,%d0
	jne .L330
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d0,%d0
	add.l %d2,%d0
	lsl.l #3,%d0
	sub.l %d2,%d0
	add.l %d0,%d0
	lea (%a3,%d0.l),%a0
	lea (10,%a0),%a1
	moveq #0,%d1
	move.b (%a1),%d1
	lsl.l #8,%d1
	or.b 11(%a0),%d1
	move.w %d1,%d7
	move.l (NKClib_page:w,%pc),46(%sp)
	tst.b 19(%a2)
	jne .L335
	cmp.w #500,%d1
	jle .L336
.L360:
	move.l 46(%sp),%a1
	clr.b 8(%a1,%a0.l)
	jra .L336
.L335:
	cmp.w #89,%d1
	jle .L360
.L336:
	move.l (%a6),76(%sp)
	moveq #0,%d0
	move.b (gGameStats+8:w,%pc),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d1
	move.b (gGameStats+9:w,%pc),%d1
	swap %d1
	clr.w %d1
	or.l %d1,%d0
	moveq #0,%d1
	move.b (gGameStats+10:w,%pc),%d1
	lsl.l #8,%d1
	or.l %d0,%d1
	moveq #0,%d0
	move.b (gGameStats+11:w,%pc),%d0
	or.l %d0,%d1
	move.b (gGameStats+20:w,%pc),58(%sp)
	moveq #0,%d4
	move.b (gGameStats+16:w,%pc),%d4
	lsl.w #8,%d4
	swap %d4
	clr.w %d4
	moveq #0,%d0
	move.b (gGameStats+17:w,%pc),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d4
	moveq #0,%d0
	move.b (gGameStats+18:w,%pc),%d0
	lsl.l #8,%d0
	or.l %d4,%d0
	moveq #0,%d3
	move.b (gGameStats+19:w,%pc),%d3
	or.l %d3,%d0
	move.l %a4,%d6
	clr.b 59(%sp)
	moveq #0,%d3
	move.l %d2,%a0
	add.l %d2,%a0
	add.l %a0,%a0
	move.l %a0,%d4
	add.l %d2,%d4
	lsl.l #3,%d4
	move.l %d4,%a0
	sub.l %d2,%a0
	add.l %a0,%a0
	add.l %a3,%a0
	move.l %a0,68(%sp)
	move.w #12,%a1
	add.l %a0,%a1
	move.l %a1,72(%sp)
.L337:
	cmp.l 60(%sp),%d3
	jlt .L342
	tst.b 59(%sp)
	jeq .L330
	lea (gGameStats:w,%pc),%a0
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	lsr.w #8,%d3
	move.b %d3,8(%a0)
	move.l %d1,%d3
	clr.w %d3
	swap %d3
	move.b %d3,9(%a0)
	move.l %d1,%d3
	lsr.l #8,%d3
	move.b %d3,10(%a0)
	move.b %d1,11(%a0)
	move.b 58(%sp),20(%a0)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,16(%a0)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.b %d1,17(%a0)
	move.l %d0,%d1
	lsr.l #8,%d1
	move.b %d1,18(%a0)
	move.b %d0,19(%a0)
	jra .L330
.L342:
	move.l %d6,%a0
	cmp.b #4,(%a0)
	jne .L338
	move.l %d3,%a0
	add.l %d3,%a0
	add.l %a0,%a0
	move.l %a0,%d4
	add.l %d3,%d4
	lsl.l #3,%d4
	move.l %d4,%a0
	sub.l %d3,%a0
	add.l %a0,%a0
	lea (%a3,%a0.l),%a0
	lea (10,%a0),%a1
	moveq #0,%d4
	move.b (%a1),%d4
	lsl.l #8,%d4
	or.b 11(%a0),%d4
	move.w %d4,%a1
	sub.l 76(%sp),%a1
	move.w %d7,%d4
	ext.l %d4
	cmp.l %a1,%d4
	jgt .L338
	moveq #100,%d5
	add.l %d5,%d4
	cmp.l %a1,%d4
	jlt .L338
	move.l %d6,%a1
	moveq #0,%d4
	move.b 18(%a1),%d4
	move.l %d4,54(%sp)
	move.l 72(%sp),%a1
	moveq #0,%d5
	move.b (%a1),%d5
	lsl.l #8,%d5
	or.b 1(%a1),%d5
	ext.l %d5
	lea (12,%a0),%a1
	move.b (%a1),%d4
	lsl.l #8,%d4
	or.b 13(%a0),%d4
	move.w %d4,%a1
	move.l %a1,%d4
	sub.l 54(%sp),%d4
	cmp.l %d5,%d4
	jgt .L338
	add.l 54(%sp),%a1
	cmp.l %d5,%a1
	jlt .L338
	move.l 68(%sp),%a1
	add.l 46(%sp),%a1
	clr.b 8(%a1)
	move.b #1,6(%a1)
	move.l %d6,%a1
	move.b 22(%a1),%d4
	addq.b #1,%d4
	move.b %d4,22(%a1)
	moveq #0,%d5
	move.b 5(%a1),%d5
	add.l %d5,%d1
	subq.l #1,%d0
	tst.b %d4
	jeq .L344
	lea (gGameStats:w,%pc),%a1
	move.l %d1,%d4
	clr.w %d4
	swap %d4
	lsr.w #8,%d4
	move.b %d4,8(%a1)
	move.l %d1,%d4
	clr.w %d4
	swap %d4
	move.b %d4,9(%a1)
	move.l %d1,%d4
	lsr.l #8,%d4
	move.b %d4,10(%a1)
	move.b %d1,11(%a1)
	move.b #1,20(%a1)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,16(%a1)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.b %d1,17(%a1)
	move.l %d0,%d1
	lsr.l #8,%d1
	move.b %d1,18(%a1)
	move.b %d0,19(%a1)
	move.l 46(%sp),%a1
	add.l %a0,%a1
	clr.b 8(%a1)
	move.b #1,6(%a1)
	move.b #4,53(%a0)
	lea (74,%a0),%a0
	moveq #0,%d1
	move.b (%a0),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d0
	move.b 1(%a0),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d1
	moveq #0,%d0
	move.b 2(%a0),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	or.b 3(%a0),%d0
	move.l %d0,%a0
	tst.l %d0
	jeq .L339
	move.b #5,53(%a0)
	move.b (gFallSpeed+2:w,%pc),16(%a0)
	move.b (gFallSpeed+3:w,%pc),17(%a0)
	moveq #0,%d0
	move.b 54(%a0),%d0
	lsl.l #8,%d0
	or.b 55(%a0),%d0
	move.w %d0,%a1
	move.l %a1,-(%sp)
	lea (getTerrainY:w,%pc),%a1
	move.l %a0,46(%sp)
	jsr (%a1)
	addq.l #4,%sp
	move.w %d0,%d1
	lsr.w #8,%d1
	move.l 42(%sp),%a0
	move.b %d1,56(%a0)
	move.b %d0,57(%a0)
.L339:
	move.l %d3,%d0
	add.l %d3,%d0
	move.l %d0,%d1
	add.l %d0,%d1
	add.l %d3,%d1
	lsl.l #3,%d1
	sub.l %d3,%d1
	add.l %d1,%d1
	tst.b 20(%a3,%d1.l)
	jeq .L345
	moveq #10,%d7
.L340:
	moveq #0,%d4
	add.l %d0,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	sub.l %d3,%d0
	move.l %d0,%d3
	add.l %d0,%d3
	lea (%a4,%d3.l),%a0
	moveq #12,%d6
	add.l %a0,%d6
	moveq #10,%d3
	add.l %a0,%d3
.L341:
	lea (getRandom:w,%pc),%a0
	move.l %a0,42(%sp)
	jsr (%a0)
	move.l %d0,%d5
	move.l 42(%sp),%a0
	jsr (%a0)
	pea (SPRITE_DEBRIS_SMALL:w,%pc)
	moveq #-50,%d1
	add.l %d1,%d0
	move.l %d0,%d0
	jpl .L363
	addq.l #1,%d0
.L363:
	asr.l #1,%d0
	addq.l #1,%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.w #-49,%a0
	add.l %d5,%a0
	move.w %a0,%a0
	move.l %a0,-(%sp)
	move.l %d6,%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.l %d3,%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	sub.w 2(%a6),%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	pea 5.w
	lea (addDynObj:w,%pc),%a0
	jsr (%a0)
	move.l %d0,%a1
	move.b %d7,21(%a1)
	addq.l #1,%d4
	lea (24,%sp),%sp
	cmp.l %d7,%d4
	jne .L341
	jra .L330
.L345:
	moveq #6,%d7
	jra .L340
.L344:
	move.b #1,58(%sp)
	move.b #1,59(%sp)
.L338:
	addq.l #1,%d3
	moveq #78,%d4
	add.l %d4,%d6
	jra .L337
	.size	doCollisions, .-doCollisions
	.section	.rodata.str1.1
.LC13:
	.string	"e"
	.text
	.align	2
	.globl	updateRadar
	.type	updateRadar, @function
updateRadar:
	lea (-32,%sp),%sp
	movem.l #16186,-(%sp)
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-288.w
	lea (gRadarScreenPosY:w,%pc),%a2
	lea (gRadarScreenSizeY:w,%pc),%a3
	move.l (%a2),%d0
	add.l (%a3),%d0
	subq.l #3,%d0
	lea (gRadarScreenPosX:w,%pc),%a0
	move.l %a0,48(%sp)
	lea (gRadarScreenSizeX:w,%pc),%a1
	move.l %a1,%d2
.L365:
	move.l (%a2),%a0
	add.l (%a3),%a0
	cmp.l %a0,%d0
	jle .L366
	moveq #-12,%d0
	add.l %a0,%d0
.L367:
	move.l (%a2),%d1
	move.l %d1,%a0
	add.l (%a3),%a0
	subq.l #2,%a0
	cmp.l %a0,%d0
	jlt .L368
.L369:
	move.l (%a2),%d0
	addq.l #1,%d0
	cmp.l %d0,%d1
	jle .L370
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-288.w
	move.l 48(%sp),%a0
	move.l (%a0),%d3
	move.l %d2,%a1
	move.l (%a1),%d5
	lea (gXPosWorld:w,%pc),%a1
	lea (__mulsi3:w,%pc),%a4
	move.l %d5,-(%sp)
	move.l %a1,60(%sp)
	move.l (%a1),%d0
	add.l #-8000,%d0
	move.l %d0,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.l %d0,%d6
	lea (__divsi3:w,%pc),%a6
	pea 4000.w
	move.l %d0,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,%d4
	add.l %d3,%d4
	moveq #9,%d0
	lsl.l %d0,%d5
	pea 4000.w
	move.l %d5,%a0
	pea (%a0,%d6.l)
	jsr (%a6)
	addq.l #8,%sp
	add.l %d0,%d3
	move.w 2(%a2),%d1
	add.w 2(%a3),%d1
	subq.w #1,%d1
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.w #-270,%a1
	move.b %d4,(%a1)
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.w %d4,%d5
	asr.w #8,%d5
	move.l #-272,%d7
	move.l %d7,%a0
	move.b %d5,(%a0)
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l #-266,%d6
	move.l %d6,%a1
	move.b %d1,(%a1)
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-44,-288.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-46,-288.w
	move.l (%a2),%a0
	add.l (%a3),%a0
	pea -1(%a0)
	move.l %d3,-(%sp)
	lea (GDP_DRAWTO:w,%pc),%a0
	move.l %a0,52(%sp)
	jsr (%a0)
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-44,-288.w
	move.l (%a2),%d1
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.w #-270,%a1
	move.b %d4,(%a1)
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d7,%a1
	move.b %d5,(%a1)
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.l %d6,%a1
	move.b %d1,(%a1)
	move.l (%a2),-(%sp)
	move.l %d3,-(%sp)
	move.l 60(%sp),%a0
	jsr (%a0)
	lea (listDynDefender:w,%pc),%a0
	move.l %a0,%d5
	lea (16,%sp),%sp
	moveq #0,%d3
	move.l %a0,60(%sp)
	lea (gNoOfDynObj:w,%pc),%a1
	move.l %a1,52(%sp)
	move.l %a0,64(%sp)
	lea (DebugPrintPos:w,%pc),%a0
	move.l %a0,68(%sp)
.L371:
	move.l 52(%sp),%a0
	cmp.l (%a0),%d3
	jlt .L379
	movem.l (%sp)+,#23804
	lea (32,%sp),%sp
	rts
.L366:
	move.l 48(%sp),%a0
	move.l (%a0),%d1
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d1,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d1
	move.b %d1,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-266.w
	move.l %d2,%a1
	move.l (%a1),%d1
#APP
| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d1,-278.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-288.w
	addq.l #1,%d0
	jra .L365
.L368:
	move.l 48(%sp),%a0
	move.l (%a0),%d1
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d1,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d1
	move.b %d1,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-266.w
	move.l %d2,%a1
	move.l (%a1),%d1
#APP
| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d1,-278.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-288.w
	addq.l #1,%d0
	jra .L367
.L370:
	move.l 48(%sp),%a0
	move.l (%a0),%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d0
	move.b %d0,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d1,-266.w
	move.l %d2,%a1
	move.l (%a1),%d0
#APP
| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-278.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-288.w
	addq.l #1,%d1
	jra .L369
.L379:
	move.l %d5,%a1
	move.b (%a1),%d0
	cmp.b #1,%d0
	jeq .L372
	cmp.b #4,%d0
	jne .L373
	move.l 48(%sp),%a0
	move.l (%a0),%d6
	move.l %d3,%d4
	add.l %d3,%d4
	add.l %d4,%d4
	add.l %d3,%d4
	lsl.l #3,%d4
	sub.l %d3,%d4
	add.l %d4,%d4
	add.l 64(%sp),%d4
	move.w #10,%a0
	add.l %d4,%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.w %d0,%a0
	move.l %d2,%a1
	move.l (%a1),-(%sp)
	pea -8000(%a0)
	jsr (%a4)
	addq.l #8,%sp
	pea 4000.w
	move.l %d0,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,%d7
	add.l %d6,%d7
	move.w #12,%a0
	add.l %d4,%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.l (%a3),%d0
	subq.l #5,%d0
	move.l %d0,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	tst.l %d0
	jge .L374
	add.l #255,%d0
.L374:
	asr.l #8,%d0
	move.l (%a2),%d4
	addq.l #5,%d4
	add.l %d0,%d4
	cmp.l %d6,%d7
	jge .L375
	clr.l -(%sp)
	move.l %d7,-(%sp)
	pea (.LC13:w,%pc)
	pea 210.w
	clr.l -(%sp)
	move.l 88(%sp),%a0
	jsr (%a0)
	lea (20,%sp),%sp
.L375:
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d7,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d7
	move.b %d7,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d4,-266.w
	move.l %d5,%a1
	tst.b 53(%a1)
	jeq .L376
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #4,-192.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-7,-288.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-2,-288.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-3,-288.w
.L377:
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-192.w
.L373:
	addq.l #1,%d3
	moveq #78,%d0
	add.l %d0,%d5
	jra .L371
.L376:
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-192.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-88,-288.w
	jra .L377
.L372:
	move.l %d3,%d6
	add.l %d3,%d6
	add.l %d6,%d6
	add.l %d3,%d6
	lsl.l #3,%d6
	sub.l %d3,%d6
	add.l %d6,%d6
	add.l 60(%sp),%d6
	move.w #10,%a0
	add.l %d6,%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.w %d0,%a0
	move.l 56(%sp),%a1
	add.l (%a1),%a0
	move.l %d2,%a1
	move.l (%a1),-(%sp)
	pea -8000(%a0)
	jsr (%a4)
	addq.l #8,%sp
	pea 4000.w
	move.l %d0,-(%sp)
	jsr (%a6)
	addq.l #8,%sp
	move.l %d0,%d4
	move.l 48(%sp),%a0
	add.l (%a0),%d4
	move.w #12,%a0
	add.l %d6,%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.w %d0,%a1
	move.l %a1,-(%sp)
	move.l (%a3),%d0
	subq.l #5,%d0
	move.l %d0,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	tst.l %d0
	jge .L378
	add.l #255,%d0
.L378:
	asr.l #8,%d0
	move.l (%a2),%d1
	addq.l #5,%d1
	add.l %d1,%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d4,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	asr.w #8,%d4
	move.b %d4,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-266.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-86,-288.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-88,-288.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-84,-288.w
	jra .L373
	.size	updateRadar, .-updateRadar
	.align	2
	.globl	prep
	.type	prep, @function
prep:
	subq.l #4,%sp
	move.l %a2,-(%sp)
	lea (_bss_sta:w,%pc),%a0
	lea (_bss_end:w,%pc),%a1
	move.l %a1,%d0
	sub.l %a0,%d0
	asr.l #2,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l %a0,-(%sp)
	lea (memset:w,%pc),%a0
	jsr (%a0)
	lea (initRandomSeedCache:w,%pc),%a0
	jsr (%a0)
	lea (initGraphics:w,%pc),%a0
	jsr (%a0)
	lea (12,%sp),%sp
	lea (NKClib_page:w,%pc),%a2
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L381
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L382:
	lea (gGameStats:w,%pc),%a0
	clr.b (%a0)
	clr.b 1(%a0)
	clr.b 2(%a0)
	move.b #3,3(%a0)
	clr.b 4(%a0)
	clr.b 5(%a0)
	clr.b 6(%a0)
	move.b #1,7(%a0)
	clr.b 8(%a0)
	clr.b 9(%a0)
	clr.b 10(%a0)
	clr.b 11(%a0)
	clr.b 12(%a0)
	clr.b 13(%a0)
	clr.b 14(%a0)
	clr.b 15(%a0)
	clr.b 16(%a0)
	clr.b 17(%a0)
	clr.b 18(%a0)
	clr.b 19(%a0)
	move.b #1,20(%a0)
	lea (text_score:w,%pc),%a0
	move.b #48,(%a0)
	move.b #48,1(%a0)
	move.b #48,2(%a0)
	move.b #48,3(%a0)
	clr.b 4(%a0)
	lea (gTick:w,%pc),%a0
	clr.l (%a0)
	lea (gFrame:w,%pc),%a0
	moveq #1,%d0
	move.l %d0,(%a0)
	lea (initObj:w,%pc),%a0
	jsr (%a0)
#APP
| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #6,-288.w
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L383
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L384:
#APP
| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #6,-288.w
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L385
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L386:
	lea (drawStaticGraphics:w,%pc),%a0
	jsr (%a0)
	clr.w %d0
#APP
| 726 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	1:addi #1, %d0
	btst.b #1, 0xFFFFFEE0
	bne.s 1b
	2:addi #1, %d0
	btst.b #1, 0xFFFFFEE0
	beq.s 2b
	3:addi #1, %d0
	btst.b #1, 0xFFFFFEE0
	bne.s 3b
	movel %d0, 4(%sp)
	
| 0 "" 2
#NO_APP
	lea (gXPosPlayer:w,%pc),%a0
	moveq #56,%d0
	move.l %d0,(%a0)
	lea (gYPosPlayer:w,%pc),%a0
	moveq #120,%d0
	move.l %d0,(%a0)
	lea (gDirection:w,%pc),%a0
	clr.l (%a0)
	move.l (%sp)+,%a2
	addq.l #4,%sp
	rts
.L381:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a2)
	jra .L382
.L383:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a2)
	jra .L384
.L385:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a2)
	jra .L386
	.size	prep, .-prep
	.align	2
	.globl	prep2
	.type	prep2, @function
prep2:
	lea (_bss_sta:w,%pc),%a0
	lea (_bss_end:w,%pc),%a1
	move.l %a1,%d0
	sub.l %a0,%d0
	asr.l #2,%d0
	move.l %d0,-(%sp)
	clr.l -(%sp)
	move.l %a0,-(%sp)
	lea (memset:w,%pc),%a0
	jsr (%a0)
	lea (initObj:w,%pc),%a0
	jsr (%a0)
	lea (initGraphics:w,%pc),%a0
	jsr (%a0)
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #17,-282.w
	lea (12,%sp),%sp
	rts
	.size	prep2, .-prep2
	.section	.rodata.str1.1
.LC14:
	.string	"D E F E N D E R"
	.text
	.align	2
	.globl	showSplashScreen
	.type	showSplashScreen, @function
showSplashScreen:
	pea 2.w
	clr.l -(%sp)
	pea (.LC14:w,%pc)
	pea 128.w
	pea 176.w
	lea (DebugPrintPos:w,%pc),%a0
	jsr (%a0)
	lea (getRandom:w,%pc),%a0
	jsr (%a0)
	lea (20,%sp),%sp
	lea (waitForJoystickOrKeyboardFire:w,%pc),%a1
	jmp (%a1)
	.size	showSplashScreen, .-showSplashScreen
	.align	2
	.globl	iterate2
	.type	iterate2, @function
iterate2:
	lea (getRandom:w,%pc),%a1
	jmp (%a1)
	.size	iterate2, .-iterate2
	.align	2
	.globl	drawTerrain
	.type	drawTerrain, @function
drawTerrain:
	movem.l #14394,-(%sp)
	move.l 32(%sp),%d3
	move.l %d3,-(%sp)
	lea (getTerrainY:w,%pc),%a0
	jsr (%a0)
	addq.l #4,%sp
	asr.l #1,%d0
	lea (gTerrainOffsetY:w,%pc),%a3
	add.w (%a3),%d0
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-266.w
	moveq #63,%d2
	and.l %d3,%d2
	moveq #64,%d0
	sub.w %d2,%d0
	move.w %d0,%d2
	lea (gArray:w,%pc),%a6
	lea (__modsi3:w,%pc),%a0
	move.l %a0,%d4
	lea (GDP_DRAWTO:w,%pc),%a4
.L391:
	move.w %d2,%a2
	pea 500.w
	pea (%a2,%d3.l)
	move.l %d4,%a0
	jsr (%a0)
	addq.l #8,%sp
	lsl.l #2,%d0
	move.l (%a6,%d0.l),%d0
	asr.w #1,%d0
	move.w (%a3),%a0
	pea (%a0,%d0.w)
	move.l %a2,-(%sp)
	jsr (%a4)
	add.w #64,%d2
	addq.l #8,%sp
	cmp.w #575,%d2
	jle .L391
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-192.w
	movem.l (%sp)+,#23580
	rts
	.size	drawTerrain, .-drawTerrain
	.align	2
	.globl	initLevel
	.type	initLevel, @function
initLevel:
	movem.l #15418,-(%sp)
	pea (SPRITE_SPACESHIP_RIGHT:w,%pc)
	clr.l -(%sp)
	pea 1.w
	lea (gYPosPlayer:w,%pc),%a4
	move.w 2(%a4),%a0
	move.l %a0,-(%sp)
	lea (gXPosPlayer:w,%pc),%a3
	move.w 2(%a3),%a1
	move.l %a1,-(%sp)
	pea 1.w
	lea (addDynObj:w,%pc),%a2
	jsr (%a2)
	move.l %d0,%a0
	lea (gPlayer:w,%pc),%a1
	move.l %d0,(%a1)
	lea (SPRITE_SPACESHIP_RIGHT:w,%pc),%a1
	move.l %a1,%d0
	move.l %a1,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,29(%a0)
	move.l %a1,%d1
	clr.w %d1
	swap %d1
	move.b %d1,30(%a0)
	move.l %a1,%d1
	lsr.l #8,%d1
	move.b %d1,31(%a0)
	move.b %d0,32(%a0)
	lea (SPRITE_SPACESHIP_LEFT:w,%pc),%a1
	move.l %a1,%d0
	move.l %a1,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,33(%a0)
	move.l %a1,%d1
	clr.w %d1
	swap %d1
	move.b %d1,34(%a0)
	move.l %a1,%d1
	lsr.l #8,%d1
	move.b %d1,35(%a0)
	move.b %d0,36(%a0)
	clr.b 28(%a0)
	pea (SPRITE_THRUST_RIGHT:w,%pc)
	clr.l -(%sp)
	pea 1.w
	move.w 2(%a4),%d0
	add.w #-20,%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.w 2(%a3),%a1
	move.l %a1,-(%sp)
	pea 2.w
	jsr (%a2)
	move.l %d0,%a0
	lea (gPlayerThrustRight:w,%pc),%a1
	move.l %d0,(%a1)
	lea (SPRITE_THRUST_RIGHT:w,%pc),%a1
	move.l %a1,%d0
	move.l %a1,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,29(%a0)
	move.l %a1,%d1
	clr.w %d1
	swap %d1
	move.b %d1,30(%a0)
	move.l %a1,%d1
	lsr.l #8,%d1
	move.b %d1,31(%a0)
	move.b %d0,32(%a0)
	lea (emptyList:w,%pc),%a1
	move.l %a1,%d2
	move.l %a1,%d5
	clr.w %d5
	swap %d5
	lsr.w #8,%d5
	move.b %d5,33(%a0)
	move.l %a1,%d4
	clr.w %d4
	swap %d4
	moveq #0,%d0
	not.b %d0
	and.l %d0,%d4
	move.b %d4,34(%a0)
	move.l %a1,%d3
	lsr.l #8,%d3
	and.l %d0,%d3
	move.b %d3,35(%a0)
	and.l %d0,%d2
	move.b %d2,36(%a0)
	clr.b 1(%a0)
	clr.b 2(%a0)
	clr.b 3(%a0)
	move.b #2,4(%a0)
	lea (48,%sp),%sp
	pea (SPRITE_THRUST_LEFT:w,%pc)
	clr.l -(%sp)
	pea 1.w
	move.l (%a4),%d0
	add.w #-20,%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	move.l (%a3),%d0
	move.w %d0,%a1
	move.l %a1,-(%sp)
	pea 2.w
	jsr (%a2)
	move.l %d0,%a0
	lea (gPlayerThrustLeft:w,%pc),%a1
	move.l %d0,(%a1)
	lea (SPRITE_THRUST_LEFT:w,%pc),%a1
	move.l %a1,%d0
	move.l %a1,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,29(%a0)
	move.l %a1,%d1
	clr.w %d1
	swap %d1
	move.b %d1,30(%a0)
	move.l %a1,%d1
	lsr.l #8,%d1
	move.b %d1,31(%a0)
	move.b %d0,32(%a0)
	move.b %d5,33(%a0)
	move.b %d4,34(%a0)
	move.b %d3,35(%a0)
	move.b %d2,36(%a0)
	clr.b 1(%a0)
	clr.b 2(%a0)
	clr.b 3(%a0)
	move.b #1,4(%a0)
	lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
	clr.l (%a0)
	lea (gLastAbductionFrame:w,%pc),%a0
	move.l #-999,(%a0)
	lea (gGameStats:w,%pc),%a0
	moveq #0,%d0
	move.b (gGameStats+4:w,%pc),%d0
	lsl.w #8,%d0
	swap %d0
	clr.w %d0
	moveq #0,%d2
	move.b (gGameStats+5:w,%pc),%d2
	swap %d2
	clr.w %d2
	or.l %d2,%d0
	moveq #0,%d2
	move.b (gGameStats+6:w,%pc),%d2
	lsl.l #8,%d2
	or.l %d0,%d2
	moveq #0,%d0
	move.b (gGameStats+7:w,%pc),%d0
	or.l %d0,%d2
	add.l %d2,%d2
	move.l %d2,%d3
	addq.l #5,%d3
	move.l %d3,%d0
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,16(%a0)
	move.l %d3,%d0
	clr.w %d0
	swap %d0
	move.b %d0,17(%a0)
	move.l %d3,%d0
	lsr.l #8,%d0
	move.b %d0,18(%a0)
	move.b %d3,19(%a0)
	lea (24,%sp),%sp
	moveq #0,%d4
	move.l %a0,%a4
	lea (getRandom:w,%pc),%a3
.L394:
	cmp.l %d3,%d4
	jlt .L395
	pea (SPRITE_ENEMYSHIP_FINAL:w,%pc)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 120.w
	pea 9924.w
	pea 4.w
	jsr (%a2)
	move.l %d0,%a0
	move.b #7,18(%a0)
	move.b #1,20(%a0)
	move.b #-6,5(%a0)
	move.l %d2,%d0
	addq.l #6,%d0
	add.l %d0,%d0
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,16(%a4)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.b %d1,17(%a4)
	move.l %d0,%d1
	lsr.l #8,%d1
	move.b %d1,18(%a4)
	move.b %d0,19(%a4)
	lea (24,%sp),%sp
	moveq #50,%d3
	lea (getTerrainY:w,%pc),%a6
	lea (gTerrainOffsetY:w,%pc),%a4
.L396:
	jsr (%a3)
	move.l %d0,%d2
	add.l %d0,%d2
	add.l %d2,%d2
	add.l %d0,%d2
	add.l %d2,%d2
	add.l %d2,%d2
	sub.l %d0,%d2
	add.l %d2,%d2
	add.l #8100,%d2
	move.l %d2,-(%sp)
	jsr (%a6)
	addq.l #4,%sp
	pea (SPRITE_PEOPLE:w,%pc)
	clr.l -(%sp)
	clr.l -(%sp)
	move.w (%a4),%d1
	add.w #-10,%d1
	asr.l #1,%d0
	add.w %d0,%d1
	move.w %d1,%a1
	move.l %a1,-(%sp)
	move.w %d2,%a0
	move.l %a0,-(%sp)
	pea 6.w
	jsr (%a2)
	move.l %d0,%a0
	move.l %d3,%d0
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,1(%a0)
	move.l %d3,%d0
	clr.w %d0
	swap %d0
	move.b %d0,2(%a0)
	move.l %d3,%d0
	lsr.l #8,%d0
	move.b %d0,3(%a0)
	move.b %d3,4(%a0)
	addq.l #1,%d3
	lea (24,%sp),%sp
	moveq #60,%d0
	cmp.l %d3,%d0
	jne .L396
	lea (drawStaticGraphics:w,%pc),%a1
	movem.l (%sp)+,#23612
	jmp (%a1)
.L395:
	jsr (%a3)
	pea (SPRITE_ENEMYSHIP_FINAL:w,%pc)
	clr.l -(%sp)
	clr.l -(%sp)
	pea 98.w
	muls.w #38,%d0
	add.w #8000,%d0
	move.w %d0,%a0
	move.l %a0,-(%sp)
	pea 4.w
	jsr (%a2)
	move.l %d0,%a0
	move.b #7,18(%a0)
	move.b #1,20(%a0)
	move.b #-6,5(%a0)
	addq.l #1,%d4
	lea (24,%sp),%sp
	jra .L394
	.size	initLevel, .-initLevel
	.align	2
	.globl	doAbduction
	.type	doAbduction, @function
doAbduction:
	subq.l #4,%sp
	movem.l #16186,-(%sp)
	lea (gTick:w,%pc),%a0
	moveq #49,%d0
	cmp.l (%a0),%d0
	jge .L398
	lea (gNoOfEnemiesOnAbduction:w,%pc),%a2
	lea (gMaxEnemiesOnAbduction:w,%pc),%a0
	move.l (%a2),%a1
	cmp.l (%a0),%a1
	jge .L398
	lea (gLastAbductionFrame:w,%pc),%a0
	move.l (%a0),%d0
	add.l (gNoOfAbductionFramePause:w,%pc),%d0
	lea (gFrame:w,%pc),%a0
	cmp.l (%a0),%d0
	jge .L398
	lea (gNoOfDynObj:w,%pc),%a6
	move.l (%a6),%d2
	lea (getRandom:w,%pc),%a0
	jsr (%a0)
	move.l %d0,-(%sp)
	move.l %d2,-(%sp)
	lea (__mulsi3:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	lea (__divsi3:w,%pc),%a4
	pea 100.w
	move.l %d0,-(%sp)
	jsr (%a4)
	addq.l #8,%sp
	move.l %d0,%d3
	move.l %d0,%d2
	add.l %d0,%d2
	move.l %d2,%a0
	add.l %d2,%a0
	move.l %a0,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	move.l %d0,%a0
	sub.l %d3,%a0
	add.l %a0,%a0
	lea (listDynDefender:w,%pc),%a3
	cmp.b #4,(%a0,%a3.l)
	jne .L398
	lea (%a3,%a0.l),%a0
	tst.b 53(%a0)
	jne .L398
	move.l (%a6),%d6
	move.l %a3,%a6
	moveq #0,%d4
	moveq #-1,%d1
	move.l #999999,%d5
	lea (10,%a0),%a0
.L402:
	cmp.l %d6,%d4
	jlt .L405
	move.l %d2,%d0
	add.l %d2,%d0
	add.l %d3,%d0
	lsl.l #3,%d0
	move.l %d0,%a1
	sub.l %d3,%a1
	add.l %a1,%a1
	lea (%a3,%a1.l),%a1
	lea (74,%a1),%a0
	move.l %d1,%d0
	add.l %d1,%d0
	add.l %d0,%d0
	add.l %d1,%d0
	lsl.l #3,%d0
	sub.l %d1,%d0
	add.l %d0,%d0
	add.l %a3,%d0
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	lsr.w #8,%d4
	move.b %d4,(%a0)
	move.l %d0,%d4
	clr.w %d4
	swap %d4
	move.b %d4,75(%a1)
	move.l %d0,%d4
	lsr.l #8,%d4
	move.b %d4,76(%a1)
	move.b %d0,77(%a1)
	move.w #10,%a0
	add.l %d0,%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	lea (54,%a1),%a6
	move.w %d0,%a0
	lsr.l #8,%d0
	move.b %d0,(%a6)
	move.w %a0,%d0
	move.b %d0,55(%a1)
	move.l (gHooverDistance:w,%pc),%d4
	add.w #30,%d4
	lea (56,%a1),%a6
	move.w %d4,%d0
	lsr.w #8,%d0
	move.b %d0,(%a6)
	move.b %d4,57(%a1)
	addq.l #1,%d1
	jeq .L398
	lea (10,%a1),%a6
	moveq #0,%d0
	move.b (%a6),%d0
	lsl.l #8,%d0
	or.b 11(%a1),%d0
	move.w %d0,%a6
	sub.l %a0,%a6
	lea (12,%a1),%a0
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 13(%a1),%d0
	move.w %d0,%a0
	sub.w %d4,%a0
	lea (16,%a1),%a1
	st (%a1)
	move.b #-3,1(%a1)
	pea -3.w
	pea 1(%a0)
	jsr (%a4)
	addq.l #8,%sp
	tst.l %d0
	jne .L406
	moveq #1,%d0
.L406:
	add.l %d2,%d2
	add.l %d3,%d2
	lsl.l #3,%d2
	sub.l %d3,%d2
	add.l %d2,%d2
	add.l %d2,%a3
	moveq #14,%d2
	move.l %d0,-(%sp)
	pea 1(%a6)
	jsr (%a4)
	addq.l #8,%sp
	move.w %d0,%d1
	lsr.w #8,%d1
	lea (%a3,%d2.l),%a0
	move.b %d1,(%a0)
	move.b %d0,1(%a0)
	move.b #1,53(%a3)
	addq.l #1,(%a2)
.L398:
	movem.l (%sp)+,#23804
	addq.l #4,%sp
	rts
.L405:
	cmp.b #6,(%a6)
	jne .L403
	tst.b 53(%a6)
	jne .L403
	moveq #0,%d0
	move.b (%a0),%d0
	lsl.l #8,%d0
	or.b 1(%a0),%d0
	move.w %d0,%a1
	move.l %a1,40(%sp)
	move.l %d4,%d0
	add.l %d4,%d0
	add.l %d0,%d0
	add.l %d4,%d0
	lsl.l #3,%d0
	sub.l %d4,%d0
	add.l %d0,%d0
	lea 10(%a3,%d0.l),%a1
	moveq #0,%d0
	move.b (%a1),%d0
	lsl.l #8,%d0
	or.b 1(%a1),%d0
	move.l 40(%sp),%a1
	sub.w %d0,%a1
	move.l %a1,%d0
	jge .L404
	neg.l %d0
.L404:
	cmp.l %d0,%d5
	jle .L403
	move.l %d4,%d1
	move.l %d0,%d5
.L403:
	addq.l #1,%d4
	lea (78,%a6),%a6
	jra .L402
	.size	doAbduction, .-doAbduction
	.section	.rodata.str1.1
.LC15:
	.string	"G A M E   O V E R"
.LC16:
	.string	"ATTACK WAVE"
.LC17:
	.string	" COMPLETED"
.LC18:
	.string	"doJoystick"
.LC19:
	.string	"updateRadar"
.LC20:
	.string	"drawTerrain"
.LC21:
	.string	"clearDynObj"
.LC22:
	.string	"drawDynObj"
	.text
	.align	2
	.globl	iterate
	.type	iterate, @function
iterate:
	lea (-16,%sp),%sp
	movem.l #16186,-(%sp)
	lea (processKeyboard:w,%pc),%a0
	jsr (%a0)
	move.b -288.w,%d0
	and.b #2,%d0
	lea (syncIsUp:w,%pc),%a0
	moveq #1,%d1
	cmp.l (%a0),%d1
	jne .L411
	tst.b %d0
	jne .L412
	lea (syncCounter:w,%pc),%a1
	addq.l #1,(%a1)
	clr.l (%a0)
.L412:
	pea -1.w
	lea (Timer_load:w,%pc),%a0
	jsr (%a0)
	lea (Timer_run:w,%pc),%a0
	jsr (%a0)
	lea (processJoystick:w,%pc),%a0
	jsr (%a0)
	lea (gGameState:w,%pc),%a0
	move.l %a0,%d4
	move.l (%a0),%d0
	addq.l #4,%sp
	move.l %a0,%a3
	lea (NKClib_page:w,%pc),%a2
	moveq #3,%d1
	cmp.l %d0,%d1
	jne .L413
	lea (gNoOfMournFrames:w,%pc),%a4
	tst.l (%a4)
	jlt .L414
	lea (doMovements:w,%pc),%a0
	jsr (%a0)
	lea (doCollisionsShort:w,%pc),%a0
	jsr (%a0)
	lea (clearDynObj:w,%pc),%a0
	jsr (%a0)
	lea (drawDynObj:w,%pc),%a0
	jsr (%a0)
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L415
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L416:
	lea (gTick:w,%pc),%a0
	addq.l #1,(%a0)
	lea (gFrame:w,%pc),%a0
	addq.l #1,(%a0)
	subq.l #1,(%a4)
.L410:
	movem.l (%sp)+,#23804
	lea (16,%sp),%sp
	rts
.L411:
	tst.b %d0
	jeq .L412
	moveq #1,%d0
	move.l %d0,(%a0)
	jra .L412
.L415:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d1
	move.l %d1,(%a2)
	jra .L416
.L414:
	lea (gGameStats:w,%pc),%a4
	tst.b (%a4)
	jlt .L418
#APP
| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #6,-288.w
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L419
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L420:
#APP
| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #6,-288.w
	lea (initObj:w,%pc),%a0
	jsr (%a0)
	moveq #0,%d1
	move.b (gGameStats+4:w,%pc),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d0
	move.b (gGameStats+5:w,%pc),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d1
	moveq #0,%d0
	move.b (gGameStats+6:w,%pc),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	moveq #0,%d1
	move.b (gGameStats+7:w,%pc),%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	moveq #0,%d1
	move.b (%a4),%d1
.L446:
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d0
	move.b (gGameStats+1:w,%pc),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d1
	moveq #0,%d0
	move.b (gGameStats+2:w,%pc),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	moveq #0,%d1
	move.b (gGameStats+3:w,%pc),%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	lea (initLevel:w,%pc),%a0
	jsr (%a0)
	lea (gXPosPlayer:w,%pc),%a0
	moveq #56,%d0
	move.l %d0,(%a0)
	lea (gYPosPlayer:w,%pc),%a0
	moveq #120,%d1
	move.l %d1,(%a0)
	lea (gDirection:w,%pc),%a0
	clr.l (%a0)
	moveq #2,%d0
	move.l %d0,(%a3)
	addq.l #8,%sp
	jra .L410
.L419:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d1
	move.l %d1,(%a2)
	jra .L420
.L418:
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #66,-282.w
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #4,-192.w
	pea 2.w
	clr.l -(%sp)
	pea (.LC15:w,%pc)
	pea 128.w
	pea 52.w
	lea (DebugPrintPos:w,%pc),%a4
	jsr (%a4)
	lea (20,%sp),%sp
	moveq #1,%d1
	cmp.l (%a2),%d1
	jne .L421
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L422:
	pea 2.w
	clr.l -(%sp)
	pea (.LC15:w,%pc)
	pea 128.w
	pea 52.w
	jsr (%a4)
	lea (20,%sp),%sp
	moveq #100,%d0
	clr.w %d1
.L423:
#APP
| 726 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	1:addi #1, %d1
	btst.b #1, 0xFFFFFEE0
	bne.s 1b
	2:addi #1, %d1
	btst.b #1, 0xFFFFFEE0
	beq.s 2b
	3:addi #1, %d1
	btst.b #1, 0xFFFFFEE0
	bne.s 3b
	movel %d1, 52(%sp)
	
| 0 "" 2
#NO_APP
	subq.l #1,%d0
	jne .L423
#APP
| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #6,-288.w
	moveq #1,%d1
	cmp.l (%a2),%d1
	jne .L424
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L425:
#APP
| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #6,-288.w
#APP
| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-192.w
	moveq #5,%d1
	move.l %d1,(%a3)
	jra .L410
.L421:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a2)
	jra .L422
.L424:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d0
	move.l %d0,(%a2)
	jra .L425
.L413:
	subq.l #1,%d0
	jne .L426
	move.l (%a2),%d2
	seq %d0
	neg.b %d0
	lea (listDynDefender:w,%pc),%a0
	lea 6(%a0,%d2.l),%a0
	moveq #0,%d1
	and.l #255,%d0
.L427:
	clr.b 2(%a0)
	move.b #1,(%a0)
	move.l %a0,%a1
	sub.l %d2,%a1
	move.b #1,(%a1,%d0.l)
	addq.l #1,%d1
	lea (78,%a0),%a0
	cmp.l #150,%d1
	jne .L427
	lea (clearDynObj:w,%pc),%a4
	jsr (%a4)
	subq.l #1,%d2
	jne .L428
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L429:
	jsr (%a4)
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-288.w
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #66,-282.w
	clr.l -(%sp)
	moveq #0,%d1
	move.b (gGameStats+4:w,%pc),%d1
	lsl.w #8,%d1
	swap %d1
	clr.w %d1
	moveq #0,%d0
	move.b (gGameStats+5:w,%pc),%d0
	swap %d0
	clr.w %d0
	or.l %d0,%d1
	moveq #0,%d0
	move.b (gGameStats+6:w,%pc),%d0
	lsl.l #8,%d0
	or.l %d1,%d0
	moveq #0,%d1
	move.b (gGameStats+7:w,%pc),%d1
	or.l %d0,%d1
	move.l %d1,-(%sp)
	pea (.LC16:w,%pc)
	pea 135.w
	pea 110.w
	lea (DebugPrintPos:w,%pc),%a4
	jsr (%a4)
	pea 2.w
	clr.l -(%sp)
	pea (.LC17:w,%pc)
	pea 100.w
	pea 110.w
	jsr (%a4)
	lea (40,%sp),%sp
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L430
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L431:
	moveq #75,%d0
	clr.w %d1
.L432:
#APP
| 726 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	1:addi #1, %d1
	btst.b #1, 0xFFFFFEE0
	bne.s 1b
	2:addi #1, %d1
	btst.b #1, 0xFFFFFEE0
	beq.s 2b
	3:addi #1, %d1
	btst.b #1, 0xFFFFFEE0
	bne.s 3b
	movel %d1, 52(%sp)
	
| 0 "" 2
#NO_APP
	subq.l #1,%d0
	jne .L432
	moveq #1,%d0
	cmp.l (%a2),%d0
	jne .L433
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L434:
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-288.w
	moveq #100,%d0
.L435:
#APP
| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-270.w
#APP
| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-272.w
#APP
| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b %d0,-266.w
#APP
| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-1,-278.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-288.w
#APP
| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #-1,-278.w
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-288.w
	addq.b #1,%d0
	cmp.b #-89,%d0
	jne .L435
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-288.w
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #17,-282.w
	lea (gGameStats:w,%pc),%a2
	moveq #0,%d2
	move.b (gGameStats+4:w,%pc),%d2
	lsl.w #8,%d2
	swap %d2
	clr.w %d2
	moveq #0,%d0
	move.b (gGameStats+5:w,%pc),%d0
	swap %d0
	clr.w %d0
	or.l %d2,%d0
	moveq #0,%d2
	move.b (gGameStats+6:w,%pc),%d2
	lsl.l #8,%d2
	or.l %d2,%d0
	moveq #0,%d2
	move.b (gGameStats+7:w,%pc),%d2
	or.l %d0,%d2
	addq.l #1,%d2
	move.l %d2,%d0
	clr.w %d0
	swap %d0
	lsr.w #8,%d0
	move.b %d0,4(%a2)
	move.l %d2,%d0
	clr.w %d0
	swap %d0
	move.b %d0,5(%a2)
	move.l %d2,%d0
	lsr.l #8,%d0
	move.b %d0,6(%a2)
	move.b %d2,7(%a2)
	move.b #1,20(%a2)
	lea (initObj:w,%pc),%a0
	jsr (%a0)
	move.l %d2,-(%sp)
	moveq #0,%d1
	move.b (%a2),%d1
	jra .L446
.L428:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d1
	move.l %d1,(%a2)
	jra .L429
.L430:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d1
	move.l %d1,(%a2)
	jra .L431
.L433:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d1
	move.l %d1,(%a2)
	jra .L434
.L426:
	lea (benchmark_i:w,%pc),%a3
	clr.l (%a3)
	pea (.LC18:w,%pc)
	pea (benchmark_txt:w,%pc)
	lea (strcpy:w,%pc),%a0
	move.l %a0,%d3
	jsr (%a0)
	lea (Timer_lap:w,%pc),%a1
	move.l %a1,%d2
	jsr (%a1)
	lea (benchmark_us:w,%pc),%a6
	move.l %d0,(%a6)
	lea (benchmark_count:w,%pc),%a4
	move.l (%a3),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	lea (count:w,%pc),%a0
	move.l %a0,%d1
	move.l (%a0),(%a4,%d0.l)
	clr.l (%a0)
	lea (doMovements:w,%pc),%a0
	move.l %d1,56(%sp)
	jsr (%a0)
	lea (doCollisions:w,%pc),%a0
	jsr (%a0)
	lea (updateRadar:w,%pc),%a0
	jsr (%a0)
	moveq #1,%d0
	move.l %d0,(%a3)
	pea (.LC19:w,%pc)
	pea (benchmark_txt+25:w,%pc)
	move.l %d3,%a0
	jsr (%a0)
	move.l %d2,%a1
	jsr (%a1)
	move.l %d0,4(%a6)
	move.l (%a3),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	clr.l (%a4,%d0.l)
	lea (gTerrainIsDirty:w,%pc),%a0
	move.l %a0,%d6
	moveq #1,%d0
	move.l %d0,(%a0)
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #1,-288.w
	lea (gXPosWorldPrev:w,%pc),%a0
	move.l (%a2),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l %a0,%d7
	move.l %d0,%a0
	move.l (%a0,%d7.l),-(%sp)
	lea (drawTerrain:w,%pc),%a1
	move.l %a1,%d5
	jsr (%a1)
#APP
| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #0,-288.w
	lea (gXPosWorld:w,%pc),%a0
	move.l %a0,60(%sp)
	move.l (%a0),-(%sp)
	move.l %d5,%a1
	jsr (%a1)
	move.l (%a2),%d5
	move.l %d5,%d0
	add.l %d5,%d0
	add.l %d0,%d0
	move.l %d0,%a0
	move.l 64(%sp),%a1
	move.l (%a1),(%a0,%d7.l)
	move.l %d6,%a0
	clr.l (%a0)
	moveq #2,%d0
	move.l %d0,(%a3)
	pea (.LC20:w,%pc)
	pea (benchmark_txt+50:w,%pc)
	move.l %d3,%a0
	jsr (%a0)
	lea (32,%sp),%sp
	move.l %d2,%a1
	jsr (%a1)
	move.l %d0,8(%a6)
	move.l (%a3),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	move.l 48(%sp),%d1
	move.l %d1,%a0
	move.l (%a0),(%a4,%d0.l)
	clr.l (%a0)
	lea (clearDynObj:w,%pc),%a0
	jsr (%a0)
	moveq #3,%d0
	move.l %d0,(%a3)
	pea (.LC21:w,%pc)
	pea (benchmark_txt+75:w,%pc)
	move.l %d3,%a0
	jsr (%a0)
	move.l %d2,%a1
	jsr (%a1)
	move.l %d0,12(%a6)
	move.l (%a3),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	clr.l (%a4,%d0.l)
	lea (drawDynObj:w,%pc),%a0
	jsr (%a0)
	moveq #4,%d0
	move.l %d0,(%a3)
	pea (.LC22:w,%pc)
	pea (benchmark_txt+100:w,%pc)
	move.l %d3,%a0
	jsr (%a0)
	move.l %d2,%a1
	jsr (%a1)
	move.l %d0,16(%a6)
	move.l (%a3),%d0
	add.l %d0,%d0
	add.l %d0,%d0
	clr.l (%a4,%d0.l)
	lea (getNoOfEnemies:w,%pc),%a0
	jsr (%a0)
	lea (gGameStats:w,%pc),%a0
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	lsr.w #8,%d1
	move.b %d1,16(%a0)
	move.l %d0,%d1
	clr.w %d1
	swap %d1
	move.b %d1,17(%a0)
	move.l %d0,%d1
	lsr.l #8,%d1
	move.b %d1,18(%a0)
	move.b %d0,19(%a0)
	lea (16,%sp),%sp
	lea (gNoOfMonstersForLevelChange:w,%pc),%a0
	cmp.l (%a0),%d0
	jgt .L436
	moveq #1,%d0
	move.l %d4,%a0
	move.l %d0,(%a0)
.L436:
	subq.l #1,%d5
	jne .L437
#APP
| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #64,-320.w
	clr.l (%a2)
.L438:
	lea (gTick:w,%pc),%a0
	addq.l #1,(%a0)
	lea (gFrame:w,%pc),%a0
	addq.l #1,(%a0)
	jra .L410
.L437:
#APP
| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #16,-320.w
	moveq #1,%d1
	move.l %d1,(%a2)
	jra .L438
	.size	iterate, .-iterate
	.align	2
	.globl	_start
	.type	_start, @function
_start:
	movem.l #56,-(%sp)
#APP
| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
	dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
| 0 "" 2
#NO_APP
	move.b #17,-282.w
	lea (prep:w,%pc),%a0
	jsr (%a0)
	pea 1.w
	pea 3.w
	lea (initLevel:w,%pc),%a0
	jsr (%a0)
	addq.l #8,%sp
	lea (gGameState:w,%pc),%a2
	lea (count:w,%pc),%a3
	lea (iterate:w,%pc),%a4
.L448:
	moveq #5,%d0
	cmp.l (%a2),%d0
	jne .L449
	movem.l (%sp)+,#7168
	rts
.L449:
	clr.l (%a3)
	jsr (%a4)
	jra .L448
	.size	_start, .-_start
	.globl	dauerfeuerprevent
	.data
	.align	2
	.type	dauerfeuerprevent, @object
	.size	dauerfeuerprevent, 4
dauerfeuerprevent:
	.long	5
	.globl	withFire
	.section	.bss
	.align	2
	.type	withFire, @object
	.size	withFire, 4
withFire:
	.zero	4
	.globl	joystickRamp
	.align	2
	.type	joystickRamp, @object
	.size	joystickRamp, 4
joystickRamp:
	.zero	4
	.globl	joystickFireAllowed
	.data
	.align	2
	.type	joystickFireAllowed, @object
	.size	joystickFireAllowed, 4
joystickFireAllowed:
	.long	1
	.globl	maxJoystickAccel
	.align	2
	.type	maxJoystickAccel, @object
	.size	maxJoystickAccel, 4
maxJoystickAccel:
	.long	1
	.globl	minJoystickAccel
	.align	2
	.type	minJoystickAccel, @object
	.size	minJoystickAccel, 4
minJoystickAccel:
	.long	1
	.globl	joystickAccelInc
	.align	2
	.type	joystickAccelInc, @object
	.size	joystickAccelInc, 4
joystickAccelInc:
	.long	1
	.globl	joystickAccel
	.section	.bss
	.align	2
	.type	joystickAccel, @object
	.size	joystickAccel, 4
joystickAccel:
	.zero	4
	.globl	gLastTickFired
	.data
	.align	2
	.type	gLastTickFired, @object
	.size	gLastTickFired, 4
gLastTickFired:
	.long	-1
	.comm	gPlayerThrustLeft,4,2
	.comm	gPlayerThrustRight,4,2
	.comm	gPlayer,4,2
	.globl	SPRITE_PEOPLE
	.type	SPRITE_PEOPLE, @object
	.size	SPRITE_PEOPLE, 10
SPRITE_PEOPLE:
	.byte	-6
	.byte	-8
	.byte	-4
	.byte	-4
	.byte	-2
	.byte	-6
	.byte	0
	.zero	3
	.globl	SPRITE_ENEMYSHIP_2
	.type	SPRITE_ENEMYSHIP_2, @object
	.size	SPRITE_ENEMYSHIP_2, 60
SPRITE_ENEMYSHIP_2:
	.byte	-127
	.byte	3
	.byte	-46
	.byte	-46
	.byte	2
	.byte	-88
	.byte	-83
	.byte	-88
	.byte	-83
	.byte	-88
	.byte	-83
	.byte	-88
	.byte	-83
	.byte	-88
	.byte	-82
	.byte	-81
	.byte	-82
	.byte	-81
	.byte	-82
	.byte	-81
	.byte	-82
	.byte	-81
	.byte	-82
	.byte	-85
	.byte	-82
	.byte	-85
	.byte	-82
	.byte	-85
	.byte	-82
	.byte	-85
	.byte	-82
	.byte	-88
	.byte	-87
	.byte	-88
	.byte	-87
	.byte	-88
	.byte	-87
	.byte	-88
	.byte	-128
	.byte	0
	.zero	20
	.globl	SPRITE_ENEMYSHIP_1
	.type	SPRITE_ENEMYSHIP_1, @object
	.size	SPRITE_ENEMYSHIP_1, 60
SPRITE_ENEMYSHIP_1:
	.byte	-127
	.byte	3
	.byte	-44
	.byte	-2
	.byte	-2
	.byte	2
	.byte	-6
	.byte	-6
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-88
	.byte	-4
	.byte	-4
	.byte	-82
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-128
	.byte	0
	.zero	38
	.globl	SPRITE_ENEMYSHIP_3
	.type	SPRITE_ENEMYSHIP_3, @object
	.size	SPRITE_ENEMYSHIP_3, 60
SPRITE_ENEMYSHIP_3:
	.byte	-127
	.byte	2
	.byte	-6
	.byte	-6
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-4
	.byte	-4
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-4
	.byte	-4
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-6
	.byte	-6
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-6
	.byte	-6
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-4
	.byte	-4
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-4
	.byte	-4
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-6
	.byte	-6
	.byte	-128
	.byte	0
	.zero	12
	.globl	SPRITE_ENEMYSHIP_FINAL
	.type	SPRITE_ENEMYSHIP_FINAL, @object
	.size	SPRITE_ENEMYSHIP_FINAL, 60
SPRITE_ENEMYSHIP_FINAL:
	.byte	-4
	.byte	-88
	.byte	-6
	.byte	-6
	.byte	-8
	.byte	-88
	.byte	-84
	.byte	-48
	.byte	-81
	.byte	-82
	.byte	-8
	.byte	-81
	.byte	-2
	.byte	-42
	.byte	-84
	.byte	-8
	.byte	-81
	.byte	-82
	.byte	-88
	.byte	-83
	.byte	-88
	.byte	-83
	.byte	-88
	.byte	3
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-42
	.byte	2
	.byte	-82
	.byte	-88
	.byte	-87
	.byte	-88
	.byte	-87
	.byte	-88
	.byte	-87
	.byte	-2
	.byte	-82
	.byte	-85
	.byte	-8
	.byte	-48
	.byte	-87
	.byte	-46
	.byte	-2
	.byte	-82
	.byte	-44
	.byte	-2
	.byte	-87
	.byte	-88
	.byte	0
	.zero	9
	.globl	SPRITE_ENEMYSHIP_FINAL2
	.type	SPRITE_ENEMYSHIP_FINAL2, @object
	.size	SPRITE_ENEMYSHIP_FINAL2, 60
SPRITE_ENEMYSHIP_FINAL2:
	.byte	-6
	.byte	-86
	.byte	-82
	.byte	-4
	.byte	-4
	.byte	-44
	.byte	-88
	.byte	-6
	.byte	-88
	.byte	-83
	.byte	-88
	.byte	-83
	.byte	-88
	.byte	-83
	.byte	-88
	.byte	3
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-42
	.byte	2
	.byte	-82
	.byte	-48
	.byte	-86
	.byte	-88
	.byte	-87
	.byte	-88
	.byte	-85
	.byte	-48
	.byte	-86
	.byte	-2
	.byte	-85
	.byte	-48
	.byte	-85
	.byte	-88
	.byte	-86
	.byte	-48
	.byte	-85
	.byte	-8
	.byte	-48
	.byte	-81
	.byte	-48
	.byte	-84
	.byte	-88
	.byte	-81
	.byte	-48
	.byte	-81
	.byte	-2
	.byte	-83
	.byte	-88
	.byte	0
	.zero	8
	.globl	emptyList
	.section	.bss
	.type	emptyList, @object
	.size	emptyList, 2
emptyList:
	.zero	2
	.globl	SPRITE_EMPTY
	.data
	.type	SPRITE_EMPTY, @object
	.size	SPRITE_EMPTY, 2
SPRITE_EMPTY:
	.byte	0
	.byte	-1
	.globl	SPRITE_FIRE
	.type	SPRITE_FIRE, @object
	.size	SPRITE_FIRE, 2
SPRITE_FIRE:
	.byte	-8
	.byte	0
	.globl	SPRITE_DEBRIS_SMALL
	.type	SPRITE_DEBRIS_SMALL, @object
	.size	SPRITE_DEBRIS_SMALL, 4
SPRITE_DEBRIS_SMALL:
	.byte	-88
	.byte	0
	.zero	2
	.globl	SPRITE_THRUST_LEFT
	.type	SPRITE_THRUST_LEFT, @object
	.size	SPRITE_THRUST_LEFT, 8
SPRITE_THRUST_LEFT:
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-5
	.byte	0
	.zero	3
	.globl	SPRITE_THRUST_RIGHT
	.type	SPRITE_THRUST_RIGHT, @object
	.size	SPRITE_THRUST_RIGHT, 8
SPRITE_THRUST_RIGHT:
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-7
	.byte	0
	.zero	3
	.globl	SPRITE_SPACESHIP_LEFT
	.type	SPRITE_SPACESHIP_LEFT, @object
	.size	SPRITE_SPACESHIP_LEFT, 80
SPRITE_SPACESHIP_LEFT:
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	-85
	.byte	-87
	.byte	-82
	.byte	-86
	.byte	-82
	.byte	-44
	.byte	-82
	.byte	-6
	.byte	-82
	.byte	-4
	.byte	-82
	.byte	-6
	.byte	-82
	.byte	-4
	.byte	-82
	.byte	-46
	.byte	-82
	.byte	-44
	.byte	-82
	.byte	-86
	.byte	-82
	.byte	-84
	.byte	-2
	.byte	-2
	.byte	-42
	.byte	-81
	.byte	-85
	.byte	-81
	.byte	-85
	.byte	-82
	.byte	-81
	.byte	-82
	.byte	-85
	.byte	-82
	.byte	-85
	.byte	-82
	.byte	3
	.byte	-8
	.byte	-8
	.byte	2
	.byte	-8
	.byte	-8
	.byte	-8
	.byte	0
	.zero	31
	.globl	SPRITE_SPACESHIP_RIGHT
	.type	SPRITE_SPACESHIP_RIGHT, @object
	.size	SPRITE_SPACESHIP_RIGHT, 80
SPRITE_SPACESHIP_RIGHT:
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-42
	.byte	-87
	.byte	-85
	.byte	-87
	.byte	-84
	.byte	-87
	.byte	-44
	.byte	-88
	.byte	-6
	.byte	-88
	.byte	-4
	.byte	-88
	.byte	-6
	.byte	-88
	.byte	-4
	.byte	-88
	.byte	-46
	.byte	-88
	.byte	-44
	.byte	-88
	.byte	-86
	.byte	-88
	.byte	-84
	.byte	-8
	.byte	-8
	.byte	-48
	.byte	3
	.byte	-88
	.byte	2
	.byte	-88
	.byte	3
	.byte	-88
	.byte	2
	.byte	-48
	.byte	-83
	.byte	3
	.byte	-88
	.byte	2
	.byte	-88
	.byte	3
	.byte	-88
	.byte	2
	.byte	-48
	.byte	-42
	.byte	3
	.byte	-82
	.byte	2
	.byte	-82
	.byte	3
	.byte	-82
	.byte	2
	.byte	-2
	.byte	-2
	.byte	-2
	.byte	-82
	.byte	0
	.zero	20
	.globl	numbers2
	.type	numbers2, @object
	.size	numbers2, 22
numbers2:
	.byte	48
	.byte	49
	.byte	50
	.byte	51
	.byte	52
	.byte	53
	.byte	54
	.byte	55
	.byte	56
	.byte	57
	.byte	64
	.byte	0
	.zero	10
	.globl	numbers
	.type	numbers, @object
	.size	numbers, 22
numbers:
	.byte	48
	.byte	0
	.byte	49
	.byte	0
	.byte	50
	.byte	0
	.byte	51
	.byte	0
	.byte	52
	.byte	0
	.byte	53
	.byte	0
	.byte	54
	.byte	0
	.byte	55
	.byte	0
	.byte	56
	.byte	0
	.byte	57
	.byte	0
	.byte	64
	.byte	0
	.globl	text_score_blanks
	.type	text_score_blanks, @object
	.size	text_score_blanks, 6
text_score_blanks:
	.byte	10
	.byte	10
	.byte	10
	.byte	10
	.byte	10
	.byte	0
	.globl	text_highScore
	.type	text_highScore, @object
	.size	text_highScore, 6
text_highScore:
	.byte	48
	.byte	48
	.byte	48
	.byte	48
	.byte	48
	.byte	0
	.globl	text_score
	.type	text_score, @object
	.size	text_score, 6
text_score:
	.byte	48
	.byte	48
	.byte	48
	.byte	48
	.byte	48
	.byte	0
	.globl	gTerrainIsDirty
	.align	2
	.type	gTerrainIsDirty, @object
	.size	gTerrainIsDirty, 4
gTerrainIsDirty:
	.long	1
	.globl	gRadarScreenSizeY
	.align	2
	.type	gRadarScreenSizeY, @object
	.size	gRadarScreenSizeY, 4
gRadarScreenSizeY:
	.long	20
	.globl	gRadarScreenSizeX
	.align	2
	.type	gRadarScreenSizeX, @object
	.size	gRadarScreenSizeX, 4
gRadarScreenSizeX:
	.long	170
	.globl	gRadarScreenPosY
	.align	2
	.type	gRadarScreenPosY, @object
	.size	gRadarScreenPosY, 4
gRadarScreenPosY:
	.long	235
	.globl	gRadarScreenPosX
	.align	2
	.type	gRadarScreenPosX, @object
	.size	gRadarScreenPosX, 4
gRadarScreenPosX:
	.long	170
	.globl	gTerrainOffsetY
	.align	2
	.type	gTerrainOffsetY, @object
	.size	gTerrainOffsetY, 2
gTerrainOffsetY:
	.word	50
	.globl	gXPosWorldMax
	.section	.rodata
	.align	2
	.type	gXPosWorldMax, @object
	.size	gXPosWorldMax, 4
gXPosWorldMax:
	.long	12000
	.globl	gXPosWorldMin
	.align	2
	.type	gXPosWorldMin, @object
	.size	gXPosWorldMin, 4
gXPosWorldMin:
	.long	8000
	.globl	gXPosWorldPrev
	.data
	.align	2
	.type	gXPosWorldPrev, @object
	.size	gXPosWorldPrev, 8
gXPosWorldPrev:
	.long	10000
	.long	10000
	.globl	gXPosWorld
	.align	2
	.type	gXPosWorld, @object
	.size	gXPosWorld, 4
gXPosWorld:
	.long	10000
	.globl	gXWorldSize
	.section	.rodata
	.align	2
	.type	gXWorldSize, @object
	.size	gXWorldSize, 4
gXWorldSize:
	.long	4000
	.local	gGameStats
	.comm	gGameStats,21,1
	.globl	gFireFrequencyFrame
	.data
	.align	2
	.type	gFireFrequencyFrame, @object
	.size	gFireFrequencyFrame, 4
gFireFrequencyFrame:
	.long	20
	.globl	gNoOfMonstersForLevelChange
	.align	2
	.type	gNoOfMonstersForLevelChange, @object
	.size	gNoOfMonstersForLevelChange, 4
gNoOfMonstersForLevelChange:
	.long	2
	.globl	gNoOfAbductionFramePause
	.align	2
	.type	gNoOfAbductionFramePause, @object
	.size	gNoOfAbductionFramePause, 4
gNoOfAbductionFramePause:
	.long	100
	.globl	gLastAbductionFrame
	.section	.bss
	.align	2
	.type	gLastAbductionFrame, @object
	.size	gLastAbductionFrame, 4
gLastAbductionFrame:
	.zero	4
	.globl	gMaxEnemiesOnAbduction
	.data
	.align	2
	.type	gMaxEnemiesOnAbduction, @object
	.size	gMaxEnemiesOnAbduction, 4
gMaxEnemiesOnAbduction:
	.long	1
	.globl	gNoOfEnemiesOnAbduction
	.section	.bss
	.align	2
	.type	gNoOfEnemiesOnAbduction, @object
	.size	gNoOfEnemiesOnAbduction, 4
gNoOfEnemiesOnAbduction:
	.zero	4
	.globl	gHooverDistance
	.data
	.align	2
	.type	gHooverDistance, @object
	.size	gHooverDistance, 4
gHooverDistance:
	.long	80
	.globl	gNoOfLivesSpaceshipXPos
	.align	2
	.type	gNoOfLivesSpaceshipXPos, @object
	.size	gNoOfLivesSpaceshipXPos, 4
gNoOfLivesSpaceshipXPos:
	.long	140
	.globl	gLevel
	.align	2
	.type	gLevel, @object
	.size	gLevel, 4
gLevel:
	.long	1
	.globl	gNoOfMournFrames
	.align	2
	.type	gNoOfMournFrames, @object
	.size	gNoOfMournFrames, 4
gNoOfMournFrames:
	.long	10
	.globl	gNoOfDynUNDEFObj
	.section	.bss
	.align	2
	.type	gNoOfDynUNDEFObj, @object
	.size	gNoOfDynUNDEFObj, 4
gNoOfDynUNDEFObj:
	.zero	4
	.globl	gNoOfDynObj
	.align	2
	.type	gNoOfDynObj, @object
	.size	gNoOfDynObj, 4
gNoOfDynObj:
	.zero	4
	.globl	gLastMoveFrame
	.align	2
	.type	gLastMoveFrame, @object
	.size	gLastMoveFrame, 4
gLastMoveFrame:
	.zero	4
	.globl	gFrame
	.data
	.align	2
	.type	gFrame, @object
	.size	gFrame, 4
gFrame:
	.long	1
	.globl	gTick
	.section	.bss
	.align	2
	.type	gTick, @object
	.size	gTick, 4
gTick:
	.zero	4
	.globl	gFallSpeed
	.data
	.align	2
	.type	gFallSpeed, @object
	.size	gFallSpeed, 4
gFallSpeed:
	.long	-1
	.globl	gUpSpeed
	.align	2
	.type	gUpSpeed, @object
	.size	gUpSpeed, 4
gUpSpeed:
	.long	1
	.globl	gLaserbeamSpeed
	.align	2
	.type	gLaserbeamSpeed, @object
	.size	gLaserbeamSpeed, 4
gLaserbeamSpeed:
	.long	50
	.globl	gMinSpaceShipSpeed
	.align	2
	.type	gMinSpaceShipSpeed, @object
	.size	gMinSpaceShipSpeed, 4
gMinSpaceShipSpeed:
	.long	2
	.globl	gMaxGravity
	.align	2
	.type	gMaxGravity, @object
	.size	gMaxGravity, 4
gMaxGravity:
	.long	5
	.globl	gMaxSpaceshipSpeed
	.align	2
	.type	gMaxSpaceshipSpeed, @object
	.size	gMaxSpaceshipSpeed, 4
gMaxSpaceshipSpeed:
	.long	10
	.globl	gMaxSlideFrames
	.align	2
	.type	gMaxSlideFrames, @object
	.size	gMaxSlideFrames, 4
gMaxSlideFrames:
	.long	30
	.globl	gSpaceshipSpeed
	.align	2
	.type	gSpaceshipSpeed, @object
	.size	gSpaceshipSpeed, 4
gSpaceshipSpeed:
	.long	1
	.globl	gDirection
	.section	.bss
	.align	2
	.type	gDirection, @object
	.size	gDirection, 4
gDirection:
	.zero	4
	.globl	gMouseY
	.data
	.align	2
	.type	gMouseY, @object
	.size	gMouseY, 4
gMouseY:
	.long	1000
	.globl	gMouseX
	.align	2
	.type	gMouseX, @object
	.size	gMouseX, 4
gMouseX:
	.long	1000
	.globl	gYPosPlayer
	.section	.bss
	.align	2
	.type	gYPosPlayer, @object
	.size	gYPosPlayer, 4
gYPosPlayer:
	.zero	4
	.globl	gXPosPlayer
	.align	2
	.type	gXPosPlayer, @object
	.size	gXPosPlayer, 4
gXPosPlayer:
	.zero	4
	.globl	gGameState
	.align	2
	.type	gGameState, @object
	.size	gGameState, 4
gGameState:
	.zero	4
	.comm	benchmark_txt,250,1
	.comm	benchmark_p,40,2
	.comm	benchmark_us,40,2
	.comm	benchmark_count,40,2
	.globl	benchmark_i
	.align	2
	.type	benchmark_i, @object
	.size	benchmark_i, 4
benchmark_i:
	.zero	4
	.globl	sum_c
	.align	2
	.type	sum_c, @object
	.size	sum_c, 4
sum_c:
	.zero	4
	.globl	sum_us
	.align	2
	.type	sum_us, @object
	.size	sum_us, 4
sum_us:
	.zero	4
	.comm	listDynDefender,11700,1
	.globl	FPMM
	.data
	.align	2
	.type	FPMM, @object
	.size	FPMM, 2
FPMM:
	.word	10
	.globl	digits
	.section	.rodata
	.type	digits, @object
	.size	digits, 17
digits:
	.string	"0123456789ABCDEF"
	.globl	syncIsUp
	.section	.bss
	.align	2
	.type	syncIsUp, @object
	.size	syncIsUp, 4
syncIsUp:
	.zero	4
	.globl	syncCounter
	.align	2
	.type	syncCounter, @object
	.size	syncCounter, 4
syncCounter:
	.zero	4
	.globl	NKClib_frame
	.align	2
	.type	NKClib_frame, @object
	.size	NKClib_frame, 4
NKClib_frame:
	.zero	4
	.data
	.align	2
	.type	NKClib_page, @object
	.size	NKClib_page, 4
NKClib_page:
	.long	1
	.comm	COLOR,4,2
	.comm	gArray,2000,2
	.globl	static_prev
	.align	2
	.type	static_prev, @object
	.size	static_prev, 4
static_prev:
	.long	42
	.globl	static_result
	.section	.bss
	.align	2
	.type	static_result, @object
	.size	static_result, 4
static_result:
	.zero	4
	.globl	prev
	.data
	.align	2
	.type	prev, @object
	.size	prev, 4
prev:
	.long	42
	.globl	result
	.section	.bss
	.align	2
	.type	result, @object
	.size	result, 4
result:
	.zero	4
	.comm	consoleArgs,12,2
	.globl	flic
	.type	flic, @object
	.size	flic, 1
flic:
	.zero	1
	.globl	ticks
	.align	2
	.type	ticks, @object
	.size	ticks, 4
ticks:
	.zero	4
	.local	count
	.comm	count,4,2
	.ident	"GCC: (GNU) 8.2.0"
