68K GAS  file.s 			page 1


   1               	#NO_APP
   2               		.file	"file.c"
   3               		.text
   4               	#APP
   5 0000 4EF9 0000 		dc.b 0x4e, 0xF9
   5      0000 55AA 
   5      0180 4445 
   5      4645 4E44 
   5      4552 0000 
   6               		dc.l 0x400 + _start
   7               		dc.b 0x55, 0xAA, 0x01, 0x80
   8               		dc.b 'D', 'E', 'F', 'E', 'N', 'D', 'E', 'R' 
   9 0022 2F0B      		dc.l _start
  10 0024 2F0A      		dc.l _bss_end
  11 0026 47FA 0000 		dc.b 0x01
  12 002a 2213      		dc.b 0x01
  13 002c 2001      		dc.b 0x00, 0x00
  14 002e E788      		dc.l 0x00
  15 0030 9081      		.globl	__modsi3
  16 0032 D080      	#NO_APP
  17 0034 2040      		.align	2
  19 0038 45FA 083C 	getRandom:
  20 003c 4878 138B 		move.l %a3,-(%sp)
  21 0040 4870 1800 		move.l %a2,-(%sp)
  22 0044 4E92      		lea (prev:w,%pc),%a3
  23 0046 508F      		move.l (%a3),%d1
  24 0048 2680      		move.l %d1,%d0
  25 004a 4878 0064 		lsl.l #3,%d0
  26 004e 2F00      		sub.l %d1,%d0
  27 0050 4E92      		add.l %d0,%d0
  28 0052 508F      		move.l %d0,%a0
  29 0054 41FA 0000 		add.l %d0,%a0
  30 0058 2200      		lea (__modsi3:w,%pc),%a2
  31 005a 5381      		pea 5003.w
  32 005c 2081      		pea (%a0,%d1.l)
  33 005e 245F      		jsr (%a2)
  34 0060 265F      		addq.l #8,%sp
  35 0062 4E75      		move.l %d0,(%a3)
  36               		pea 100.w
  37               		move.l %d0,-(%sp)
  38               		jsr (%a2)
  39               		addq.l #8,%sp
  40 0064 48E7 3800 		lea (result:w,%pc),%a0
  41               		move.l %d0,%d1
  42 0068 0839 0002 		subq.l #1,%d1
  42      FFFF FEE0 
  42      67F6 
  43 0072 1438 FEF2 		move.l %d1,(%a0)
  44 0076 1038 FEF0 		move.l (%sp)+,%a2
  45               		move.l (%sp)+,%a3
  46 007a 0839 0002 		rts
  46      FFFF FEE0 
  46      67F6 
  48 0088 0280 0000 		.align	2
  48      00FF 
  50 0090 0282 0000 	GDP_DRAWTO:
  50      00FF 
68K GAS  file.s 			page 2


  51 0096 D082      		movem.l #14336,-(%sp)
  52 0098 242F 0010 	#APP
  53 009c 9480      	| 264 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
  54 009e 2002      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
  55 00a0 0281 0000 	| 0 "" 2
  55      00FF 
  56 00a6 282F 0014 	#NO_APP
  57 00aa 9881      		move.b -270.w,%d2
  58 00ac 2204      		move.b -272.w,%d0
  59 00ae 0C82 0000 	#APP
  59      00FF 
  60 00b4 6E0A      	| 267 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
  61 00b6 0C84 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
  61      00FF 
  62 00bc 6F00 00F0 	| 0 "" 2
  63               	#NO_APP
  64 00c0 2000      		move.b -266.w,%d1
  65 00c2 6A02      		and.l #255,%d0
  66 00c4 5280      		lsl.l #8,%d0
  67               		and.l #255,%d2
  68 00c6 E280      		add.l %d2,%d0
  69 00c8 2201      		move.l 16(%sp),%d2
  70 00ca 6A02      		sub.l %d0,%d2
  71 00cc 5281      		move.l %d2,%d0
  72               		and.l #255,%d1
  73 00ce E281      		move.l 20(%sp),%d4
  74 00d0 307C 0002 		sub.l %d1,%d4
  75               		move.l %d4,%d1
  76 00d4 1600      		cmp.l #255,%d2
  77 00d6 4403      		jgt .L3
  78 00d8 1401      		cmp.l #255,%d4
  79 00da 4402      		jle .L11
  80 00dc 6004      	.L3:
  81               		move.l %d0,%d0
  82 00de 307C 0001 		jpl .L14
  83               		addq.l #1,%d0
  84 00e2 327C FEEA 	.L14:
  85 00e6 4A80      		asr.l #1,%d0
  86 00e8 6F66      		move.l %d1,%d1
  87 00ea 4A81      		jpl .L15
  88 00ec 6F36      		addq.l #1,%d1
  89               	.L15:
  90 00ee 0839 0002 		asr.l #1,%d1
  90      FFFF FEE0 
  90      67F6 
  91 00f8 1280      		move.w #2,%a0
  92               	.L4:
  93 00fa 0839 0002 		move.b %d0,%d3
  93      FFFF FEE0 
  93      67F6 
  94 0104 11C1 FEEE 		neg.b %d3
  95               		move.b %d1,%d2
  96 0108 0839 0002 		neg.b %d2
  96      FFFF FEE0 
  96      67F6 
  97 0112 11FC 0011 		jra .L9
  97      FEE0 
68K GAS  file.s 			page 3


  98               	.L12:
  99 0118 7801      		move.w #1,%a0
 100 011a B888      	.L9:
 101 011c 66C0      		move.w #-278,%a1
 102 011e 4CDF 001C 		tst.l %d0
 103 0122 4E75      		jle .L5
 104               		tst.l %d1
 105               		jle .L6
 106 0124 0839 0002 	#APP
 106      FFFF FEE0 
 106      67F6 
 107 012e 1280      	| 281 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 108               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 109 0130 0839 0002 	| 0 "" 2
 109      FFFF FEE0 
 109      67F6 
 110 013a 11C2 FEEE 	#NO_APP
 111               		move.b %d0,(%a1)
 112 013e 0839 0002 	#APP
 112      FFFF FEE0 
 112      67F6 
 113 0148 11FC 0015 	| 283 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 113      FEE0 
 114 014e 60C8      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 115               	| 0 "" 2
 116 0150 4A81      	#NO_APP
 117 0152 6F2C      		move.b %d1,-274.w
 118               	#APP
 119 0154 0839 0002 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 119      FFFF FEE0 
 119      67F6 
 120 015e 1283      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 121               	| 0 "" 2
 122 0160 0839 0002 	#NO_APP
 122      FFFF FEE0 
 122      67F6 
 123 016a 11C1 FEEE 		move.b #17,-288.w
 124               	.L7:
 125 016e 0839 0002 		moveq #1,%d4
 125      FFFF FEE0 
 125      67F6 
 126 0178 11FC 0013 		cmp.l %a0,%d4
 126      FEE0 
 127 017e 6098      		jne .L12
 128               		movem.l (%sp)+,#28
 129               		rts
 130 0180 0839 0002 	.L6:
 130      FFFF FEE0 
 130      67F6 
 131 018a 1283      	#APP
 132               	| 287 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 133 018c 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 133      FFFF FEE0 
 133      67F6 
 134 0196 11C2 FEEE 	| 0 "" 2
 135               	#NO_APP
 136 019a 0839 0002 		move.b %d0,(%a1)
68K GAS  file.s 			page 4


 136      FFFF FEE0 
 136      67F6 
 137 01a4 11FC 0017 	#APP
 137      FEE0 
 138 01aa 6000 FF6C 	| 289 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 139               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 140 01ae 307C 0001 	| 0 "" 2
 141 01b2 6000 FF20 	#NO_APP
 142               		move.b %d2,-274.w
 143               	#APP
 144               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 145               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 146 01b6 2F0B      	| 0 "" 2
 147 01b8 2F0A      	#NO_APP
 148 01ba 202F 000C 		move.b #21,-288.w
 149 01be 222F 0010 		jra .L7
 150               	.L5:
 151 01c2 0839 0002 		tst.l %d1
 151      FFFF FEE0 
 151      67F6 
 152 01cc 11C0 FEF2 		jle .L8
 153               	#APP
 154 01d0 0839 0002 	| 295 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 154      FFFF FEE0 
 154      67F6 
 155 01da E040      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 156 01dc 11C0 FEF0 	| 0 "" 2
 157               	#NO_APP
 158 01e0 0839 0002 		move.b %d3,(%a1)
 158      FFFF FEE0 
 158      67F6 
 159 01ea 11C1 FEF6 	#APP
 160 01ee 246F 0014 	| 297 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 161 01f2 47FA FE2E 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 162               	| 0 "" 2
 163 01f6 1012      	#NO_APP
 164 01f8 6606      		move.b %d1,-274.w
 165 01fa 245F      	#APP
 166 01fc 265F      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 167 01fe 4E75      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 168               	| 0 "" 2
 169 0200 0C00 FF80 	#NO_APP
 170 0204 6610      		move.b #19,-288.w
 171               		jra .L7
 172 0206 0839 0002 	.L8:
 172      FFFF FEE0 
 172      67F6 
 173 0210 11FC 0001 	#APP
 173      FF40 
 174               	| 301 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 175 0216 0C12 FF81 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 176 021a 6610      	| 0 "" 2
 177               	#NO_APP
 178 021c 0839 0002 		move.b %d3,(%a1)
 178      FFFF FEE0 
 178      67F6 
 179 0226 11FC 0004 	#APP
68K GAS  file.s 			page 5


 179      FF40 
 180               	| 303 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 181 022c 0C12 FF85 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 182 0230 6620      	| 0 "" 2
 183 0232 4E93      	#NO_APP
 184 0234 0280 8000 		move.b %d2,-274.w
 184      000F 
 185 023a 6C08      	#APP
 186 023c 5380      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 187 023e 72F0      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 188 0240 8081      	| 0 "" 2
 189 0242 5280      	#NO_APP
 190               		move.b #23,-288.w
 191               		jra .L7
 192 0244 0839 0002 	.L11:
 192      FFFF FEE0 
 192      67F6 
 193 024e 11C0 FF40 		move.w #1,%a0
 194               		jra .L4
 196               		.align	2
 198 025e 11C0 FEE0 	CMDPRINT3:
 199 0262 6092      		move.l %a3,-(%sp)
 200               		move.l %a2,-(%sp)
 201               		move.l 12(%sp),%d0
 202               		move.l 16(%sp),%d1
 203               	#APP
 204 0264 41FA 0000 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 205 0268 4290      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 206 026a 11FC 0011 	| 0 "" 2
 206      FEE6 
 207               	#NO_APP
 208 0270 0839 0002 		move.b %d0,-270.w
 208      FFFF FEE0 
 208      67F6 
 209 027a 307C FEE4 	#APP
 210 027e 10BC 0000 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 211               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 212 0282 0839 0002 	| 0 "" 2
 212      FFFF FEE0 
 212      67F6 
 213 028c 1010      	#NO_APP
 214 028e 0200 FFFB 		asr.w #8,%d0
 215 0292 1080      		move.b %d0,-272.w
 216               	#APP
 217 0294 0839 0002 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 217      FFFF FEE0 
 217      67F6 
 218 029e 1010      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 219 02a0 0200 FFDF 	| 0 "" 2
 220 02a4 1080      	#NO_APP
 221 02a6 11FC 0000 		move.b %d1,-266.w
 221      FEC2 
 222               		move.l 20(%sp),%a2
 223 02ac 0839 0002 		lea (getRandom:w,%pc),%a3
 223      FFFF FEE0 
 223      67F6 
 224 02b6 11FC 0000 	.L17:
68K GAS  file.s 			page 6


 224      FF48 
 225               		move.b (%a2),%d0
 226 02bc 0839 0002 		jne .L22
 226      FFFF FEE0 
 226      67F6 
 227 02c6 327C FF4A 		move.l (%sp)+,%a2
 228 02ca 12BC 0000 		move.l (%sp)+,%a3
 229               		rts
 230 02ce 0839 0002 	.L22:
 230      FFFF FEE0 
 230      67F6 
 231 02d8 307C FF4C 		cmp.b #-128,%d0
 232 02dc 10BC 0000 		jne .L18
 233               	#APP
 234 02e0 0839 0002 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 234      FFFF FEE0 
 234      67F6 
 235 02ea 12BC 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 236               	| 0 "" 2
 237 02ee 0839 0002 	#NO_APP
 237      FFFF FEE0 
 237      67F6 
 238 02f8 10BC FFFF 		move.b #1,-192.w
 239               	.L18:
 240 02fc 0839 0002 		cmp.b #-127,(%a2)
 240      FFFF FEE0 
 240      67F6 
 241 0306 12BC 0001 		jne .L19
 242               	#APP
 243 030a 0839 0002 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 243      FFFF FEE0 
 243      67F6 
 244 0314 10BC FFF8 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 245               	| 0 "" 2
 246 0318 0839 0002 	#NO_APP
 246      FFFF FEE0 
 246      67F6 
 247 0322 12BC 0000 		move.b #4,-192.w
 248               	.L19:
 249 0326 0839 0002 		cmp.b #-123,(%a2)
 249      FFFF FEE0 
 249      67F6 
 250 0330 10BC 0038 		jne .L20
 251               		jsr (%a3)
 252 0334 0839 0002 		and.l #-2147483633,%d0
 252      FFFF FEE0 
 252      67F6 
 253 033e 12BC 0001 		jge .L21
 254               		subq.l #1,%d0
 255 0342 0839 0002 		moveq #-16,%d1
 255      FFFF FEE0 
 255      67F6 
 256 034c 10BC FFC0 		or.l %d1,%d0
 257               		addq.l #1,%d0
 258 0350 0839 0002 	.L21:
 258      FFFF FEE0 
 258      67F6 
68K GAS  file.s 			page 7


 259 035a 12BC 0000 	#APP
 260               	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 261 035e 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 261      FFFF FEE0 
 261      67F6 
 262 0368 10BC 0007 	| 0 "" 2
 263               	#NO_APP
 264 036c 0839 0002 		move.b %d0,-192.w
 264      FFFF FEE0 
 264      67F6 
 265 0376 12BC 0001 	.L20:
 266               		move.b (%a2)+,%d0
 267 037a 0839 0002 	#APP
 267      FFFF FEE0 
 267      67F6 
 268 0384 10BC FFC7 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 269               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 270 0388 0839 0002 	| 0 "" 2
 270      FFFF FEE0 
 270      67F6 
 271 0392 12BC 0000 	#NO_APP
 272               		move.b %d0,-288.w
 273 0396 0839 0002 		jra .L17
 273      FFFF FEE0 
 273      67F6 
 275               		.align	2
 277 03ae 12BC 0000 	initGraphics:
 278               		lea (NKClib_page:w,%pc),%a0
 279 03b2 0839 0002 		clr.l (%a0)
 279      FFFF FEE0 
 279      67F6 
 280 03bc 10BC FF92 		move.b #17,-282.w
 281               	#APP
 282 03c0 0839 0002 	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 282      FFFF FEE0 
 282      67F6 
 283 03ca 12BC 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 284               	| 0 "" 2
 285 03ce 0839 0002 	#NO_APP
 285      FFFF FEE0 
 285      67F6 
 286 03d8 10BC 0024 		move.w #-284,%a0
 287               		move.b #0,(%a0)
 288 03dc 0839 0002 	#APP
 288      FFFF FEE0 
 288      67F6 
 289 03e6 12BC 0000 	| 552 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 290               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 291 03ea 0839 0002 	| 0 "" 2
 291      FFFF FEE0 
 291      67F6 
 292 03f4 10BC FFD8 	#NO_APP
 293               		move.b (%a0),%d0
 294 03f8 0839 0002 		and.b #-5,%d0
 294      FFFF FEE0 
 294      67F6 
 295 0402 12BC 0000 		move.b %d0,(%a0)
68K GAS  file.s 			page 8


 296               	#APP
 297 0406 0839 0002 	| 562 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 297      FFFF FEE0 
 297      67F6 
 298 0410 10BC 0018 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 299               	| 0 "" 2
 300 0414 0839 0002 	#NO_APP
 300      FFFF FEE0 
 300      67F6 
 301 041e 12BC 0000 		move.b (%a0),%d0
 302               		and.b #-33,%d0
 303 0422 0839 0002 		move.b %d0,(%a0)
 303      FFFF FEE0 
 303      67F6 
 304 042c 10BC FFC0 		move.b #0,-318.w
 305               	#APP
 306 0430 0839 0002 	| 664 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 306      FFFF FEE0 
 306      67F6 
 307 043a 12BC 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 308               	| 0 "" 2
 309 043e 0839 0002 	#NO_APP
 309      FFFF FEE0 
 309      67F6 
 310 0448 10BC 0003 		move.b #0,-184.w
 311               	#APP
 312 044c 0839 0002 	| 665 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 312      FFFF FEE0 
 312      67F6 
 313 0456 12BC 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 314               	| 0 "" 2
 315 045a 0839 0002 	#NO_APP
 315      FFFF FEE0 
 315      67F6 
 316 0464 10BC FFC3 		move.w #-182,%a1
 317               		move.b #0,(%a1)
 318 0468 0839 0002 	#APP
 318      FFFF FEE0 
 318      67F6 
 319 0472 12BC 0000 	| 665 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 320               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 321 0476 0839 0002 	| 0 "" 2
 321      FFFF FEE0 
 321      67F6 
 322 0480 10BC 001B 	#NO_APP
 323               		move.w #-180,%a0
 324 0484 0839 0002 		move.b #0,(%a0)
 324      FFFF FEE0 
 324      67F6 
 325 048e 11FC 0000 	#APP
 325      FF42 
 326               	| 667 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 327 0494 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 327      FFFF FEE0 
 327      67F6 
 328 049e 11FC 0001 	| 0 "" 2
 328      FF40 
68K GAS  file.s 			page 9


 329 04a4 4E75      	#NO_APP
 330               		move.b #1,(%a1)
 331               	#APP
 332               	| 667 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 333               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 334               	| 0 "" 2
 335               	#NO_APP
 336               		move.b #-1,(%a0)
 337 04a6 4FEF FF94 	#APP
 338 04aa 48E7 3F3A 	| 669 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 339 04ae 242F 0098 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 340 04b2 286F 00A0 	| 0 "" 2
 341 04b6 2A2F 00A4 	#NO_APP
 342 04ba 206F 00A8 		move.b #1,(%a1)
 343 04be 45FA 0000 	#APP
 344 04c2 2482      	| 669 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 345 04c4 256F 009C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 345      0004 
 346 04ca 42AA 0008 	| 0 "" 2
 347 04ce 7000      	#NO_APP
 348 04d0 47EF 0030 		move.b #-8,(%a0)
 349               	#APP
 350 04d4 4233 0800 	| 671 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 351 04d8 5280      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 352 04da 720A      	| 0 "" 2
 353 04dc B280      	#NO_APP
 354 04de 66F4      		move.b #0,(%a1)
 355 04e0 7001      	#APP
 356 04e2 B088      	| 671 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 357 04e4 6700 0116 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 358 04e8 7202      	| 0 "" 2
 359 04ea B288      	#NO_APP
 360 04ec 6600 0182 		move.b #56,(%a0)
 361               	#APP
 362 04f0 1638 FEE6 	| 673 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 363               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 364 04f4 0839 0002 	| 0 "" 2
 364      FFFF FEE0 
 364      67F6 
 365 04fe 11C2 FEF2 	#NO_APP
 366               		move.b #1,(%a1)
 367 0502 0839 0002 	#APP
 367      FFFF FEE0 
 367      67F6 
 368 050c E042      	| 673 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 369 050e 11C2 FEF0 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 370               	| 0 "" 2
 371 0512 0839 0002 	#NO_APP
 371      FFFF FEE0 
 371      67F6 
 372 051c 11EF 009F 		move.b #-64,(%a0)
 372      FEF6 
 373               	#APP
 374 0522 0839 0002 	| 675 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 374      FFFF FEE0 
 374      67F6 
 375 052c 11FC 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
68K GAS  file.s 			page 10


 375      FEE0 
 376 0532 7400      	| 0 "" 2
 377 0534 41FA 0000 	#NO_APP
 378 0538 2808      		move.b #0,(%a1)
 379 053a 2C48      	#APP
 380               	| 675 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 381 053c 2F0C      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 382 053e 2044      	| 0 "" 2
 383 0540 4E90      	#NO_APP
 384 0542 588F      		move.b #7,(%a0)
 385 0544 B480      	#APP
 386 0546 6500 0134 	| 677 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 387               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 388 054a 0839 0002 	| 0 "" 2
 388      FFFF FEE0 
 388      67F6 
 389 0554 11FC 000A 	#NO_APP
 389      FEE0 
 390 055a 7400      		move.b #1,(%a1)
 391               	#APP
 392 055c 2F0C      	| 677 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 393 055e 4E96      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 394 0560 588F      	| 0 "" 2
 395 0562 B480      	#NO_APP
 396 0564 6500 012C 		move.b #-57,(%a0)
 397               	#APP
 398 0568 0839 0002 	| 679 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 398      FFFF FEE0 
 398      67F6 
 399 0572 11FC 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 399      FEE0 
 400 0578 223A 0000 	| 0 "" 2
 401 057c 2012      	#NO_APP
 402               		move.b #0,(%a1)
 403 057e 0839 0002 	#APP
 403      FFFF FEE0 
 403      67F6 
 404 0588 11C0 FEF2 	| 679 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 405               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 406 058c 0839 0002 	| 0 "" 2
 406      FFFF FEE0 
 406      67F6 
 407 0596 E040      	#NO_APP
 408 0598 11C0 FEF0 		move.b #63,(%a0)
 409               	#APP
 410 059c 0839 0002 	| 681 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 410      FFFF FEE0 
 410      67F6 
 411 05a6 11C1 FEF6 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 412 05aa 7400      	| 0 "" 2
 413               	#NO_APP
 414 05ac 2F0C      		move.b #0,(%a1)
 415 05ae 4E96      	#APP
 416 05b0 588F      	| 681 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 417 05b2 B082      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 418 05b4 6200 00F2 	| 0 "" 2
 419               	#NO_APP
68K GAS  file.s 			page 11


 420 05b8 0839 0002 		move.b #-110,(%a0)
 420      FFFF FEE0 
 420      67F6 
 421 05c2 11FC 0020 	#APP
 421      FEE0 
 422 05c8 7400      	| 683 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 423               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 424 05ca 2F0B      	| 0 "" 2
 425 05cc 4E96      	#NO_APP
 426 05ce 588F      		move.b #1,(%a1)
 427 05d0 B082      	#APP
 428 05d2 6200 010A 	| 683 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 429               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 430 05d6 0839 0002 	| 0 "" 2
 430      FFFF FEE0 
 430      67F6 
 431 05e0 11C3 FEE6 	#NO_APP
 432 05e4 202A 0004 		move.b #36,(%a0)
 433 05e8 5180      	#APP
 434 05ea 6B00 0128 	| 685 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 435 05ee 2540 0004 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 436               	| 0 "" 2
 437 05f2 4CDF 5CFC 	#NO_APP
 438 05f6 4FEF 006C 		move.b #0,(%a1)
 439 05fa 4E75      	#APP
 440               	| 685 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 441 05fc 7610      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 442               	| 0 "" 2
 443 05fe 4A85      	#NO_APP
 444 0600 6C72      		move.b #-40,(%a0)
 445 0602 1F7C 002D 	#APP
 445      0030 
 446 0608 4485      	| 687 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 447 060a 7C01      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 448               	| 0 "" 2
 449 060c 0283 0000 	#NO_APP
 449      00FF 
 450 0612 43EF 002F 		move.b #0,(%a1)
 451 0616 2F49 002C 	#APP
 452 061a 41FA 0000 	| 687 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 453 061e 2E08      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 454 0620 41FA 0254 	| 0 "" 2
 455 0624 4DFA 019E 	#NO_APP
 456               		move.b #24,(%a0)
 457 0628 2806      	#APP
 458 062a 5284      	| 689 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 459 062c 2F03      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 460 062e 2F05      	| 0 "" 2
 461 0630 2F48 0030 	#NO_APP
 462 0634 4E90      		move.b #0,(%a1)
 463 0636 508F      	#APP
 464 0638 2247      	| 689 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 465 063a 1FB1 0800 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 465      482F 
 466 0640 2F03      	| 0 "" 2
 467 0642 2F05      	#NO_APP
 468 0644 4E96      		move.b #-64,(%a0)
68K GAS  file.s 			page 12


 469 0646 508F      	#APP
 470 0648 2A00      	| 691 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 471 064a 206F 0028 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 472 064e 6628      	| 0 "" 2
 473 0650 4237 4830 	#NO_APP
 474 0654 2C4B      		move.b #0,(%a1)
 475 0656 41F3 6800 	#APP
 476               	| 691 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 477 065a 2006      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 478 065c 9085      	| 0 "" 2
 479 065e BA80      	#NO_APP
 480 0660 6C00 FE8E 		move.b #3,(%a0)
 481 0664 1016      	#APP
 482 0666 1CD0      	| 693 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 483 0668 1080      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 484 066a 5285      	| 0 "" 2
 485 066c 5388      	#NO_APP
 486 066e 60EA      		move.b #0,(%a1)
 487               	#APP
 488 0670 760A      	| 693 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 489 0672 608A      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 490               	| 0 "" 2
 491 0674 7C00      	#NO_APP
 492 0676 6094      		move.b #-61,(%a0)
 493               	#APP
 494 0678 2C04      	| 695 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 495 067a 60AC      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 496               	| 0 "" 2
 497               	#NO_APP
 498 067c 0839 0002 		move.b #0,(%a1)
 498      FFFF FEE0 
 498      67F6 
 499 0686 11FC 000A 	#APP
 499      FEE0 
 500 068c 5282      	| 695 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 501 068e 6000 FEAC 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 502               	| 0 "" 2
 503               	#NO_APP
 504 0692 0839 0002 		move.b #27,(%a0)
 504      FFFF FEE0 
 504      67F6 
 505 069c 11FC 000A 	#APP
 505      FEE0 
 506 06a2 5282      	| 697 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 507 06a4 6000 FEB6 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 508               	| 0 "" 2
 509 06a8 1034 2800 	#NO_APP
 510 06ac 1200      		move.b #0,-190.w
 511 06ae 0601 FFE0 	#APP
 512 06b2 0C01 005F 	| 698 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 513 06b6 6214      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 514               	| 0 "" 2
 515 06b8 0839 0002 	#NO_APP
 515      FFFF FEE0 
 515      67F6 
 516 06c2 11C0 FEE0 		move.b #1,-192.w
 517               		rts
68K GAS  file.s 			page 13


 519 06c8 6000 FEE2 		.globl	__umodsi3
 520               		.globl	__udivsi3
 521               		.globl	__divsi3
 522 06cc 0839 0002 		.align	2
 522      FFFF FEE0 
 522      67F6 
 524 06dc 60E8      	DebugPrintPos:
 525               		lea (-108,%sp),%sp
 526 06de 1033 2800 		movem.l #16186,-(%sp)
 527 06e2 1200      		move.l 152(%sp),%d2
 528 06e4 0601 FFE0 		move.l 160(%sp),%a4
 529 06e8 0C01 005F 		move.l 164(%sp),%d5
 530 06ec 6214      		move.l 168(%sp),%a0
 531               		lea (consoleArgs:w,%pc),%a2
 532 06ee 0839 0002 		move.l %d2,(%a2)
 532      FFFF FEE0 
 532      67F6 
 533 06f8 11C0 FEE0 		move.l 156(%sp),4(%a2)
 534               		clr.l 8(%a2)
 535 06fc 5282      		moveq #0,%d0
 536 06fe 6000 FECA 		lea (48,%sp),%a3
 537               	.L25:
 538               		clr.b (%a3,%d0.l)
 539 0702 0839 0002 		addq.l #1,%d0
 539      FFFF FEE0 
 539      67F6 
 540 070c 11FC 0008 		moveq #10,%d1
 540      FEE0 
 541 0712 60E8      		cmp.l %d0,%d1
 542               		jne .L25
 543 0714 257C 0000 		moveq #1,%d0
 543      00F8 0004 
 544 071c 7024      		cmp.l %a0,%d0
 545 071e D192      		jeq .L46
 546 0720 6000 FED0 		moveq #2,%d1
 547               		cmp.l %a0,%d1
 548               		jne .L47
 549               	.L32:
 550               		move.b -282.w,%d3
 551               	#APP
 552               	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 553 0724 41FA FFFE 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 553      2008 
 554 072a 4E75      	| 0 "" 2
 555               	#NO_APP
 556               		move.b %d2,-270.w
 557               	#APP
 558               	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 559               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 560 072c 48E7 0038 	| 0 "" 2
 561 0730 47FA 0000 	#NO_APP
 562 0734 247C 0003 		asr.w #8,%d2
 562      8A40 
 563 073a 49FA 013A 		move.b %d2,-272.w
 564               	#APP
 565 073e 4878 138B 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 566 0742 2F0A      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
68K GAS  file.s 			page 14


 567 0744 4E94      	| 0 "" 2
 568 0746 508F      	#NO_APP
 569 0748 4878 0064 		move.b 159(%sp),-266.w
 570 074c 2F00      	#APP
 571 074e 4E94      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 572 0750 508F      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 573 0752 26C0      	| 0 "" 2
 574 0754 45EA 001D 	#NO_APP
 575 0758 B5FC 0003 		move.b #1,-288.w
 575      C2E4 
 576 075e 66DE      		moveq #0,%d2
 577 0760 41FA 0000 		lea (strlen:w,%pc),%a0
 578 0764 5380      		move.l %a0,%d4
 579 0766 2080      		move.l %a0,%a6
 580 0768 4CDF 1C00 	.L27:
 581 076c 4E75      		move.l %a4,-(%sp)
 582               		move.l %d4,%a0
 583               		jsr (%a0)
 584               		addq.l #4,%sp
 585               		cmp.l %d0,%d2
 586               		jcs .L33
 587 076e 4878 01F4 	#APP
 588 0772 2F2F 0008 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 589 0776 41FA 00FE 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 590 077a 4E90      	| 0 "" 2
 591 077c 508F      	#NO_APP
 592 077e E588      		move.b #10,-288.w
 593 0780 41FA 0000 		moveq #0,%d2
 594 0784 2030 0800 	.L34:
 595 0788 4E75      		move.l %a4,-(%sp)
 596               		jsr (%a6)
 597               		addq.l #4,%sp
 598               		cmp.l %d0,%d2
 599               		jcs .L35
 600               	#APP
 601 078a 2F0A      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 602 078c 222F 0008 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 603 0790 2001      	| 0 "" 2
 604 0792 E788      	#NO_APP
 605 0794 9081      		move.b #0,-288.w
 606 0796 D080      		move.l (consoleArgs+4:w,%pc),%d1
 607 0798 2040      		move.l (%a2),%d0
 608 079a D1C0      	#APP
 609 079c 45FA 00D8 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 610 07a0 4878 138B 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 611 07a4 4870 1800 	| 0 "" 2
 612 07a8 4E92      	#NO_APP
 613 07aa 508F      		move.b %d0,-270.w
 614 07ac 4878 0064 	#APP
 615 07b0 2F00      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 616 07b2 4E92      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 617 07b4 508F      	| 0 "" 2
 618 07b6 41FA 0000 	#NO_APP
 619 07ba 2200      		asr.w #8,%d0
 620 07bc 5381      		move.b %d0,-272.w
 621 07be 2081      	#APP
 622 07c0 245F      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
68K GAS  file.s 			page 15


 623 07c2 4E75      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 624               	| 0 "" 2
 625               	#NO_APP
 626               		move.b %d1,-266.w
 627               		moveq #0,%d2
 628               	.L36:
 629               		move.l %a4,-(%sp)
 630 07c4 2F02 7401 		jsr (%a6)
 630      222F 000C 
 630      6A04 4481 
 630      4402 202F 
 630      0008 6A04 
 631 084a 4E75      		addq.l #4,%sp
 632               		cmp.l %d2,%d0
 633               		jhi .L39
 634               	#APP
 635               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 636               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 637               	| 0 "" 2
 638 084c 222F 0008 	#NO_APP
 638      202F 0004 
 638      2F01 2F00 
 638      4EBA FF96 
 638      508F 222F 
 639 0874 4E75      		move.b #32,-288.w
 640               		moveq #0,%d2
 641               	.L40:
 642               		move.l %a3,-(%sp)
 643               		jsr (%a6)
 644               		addq.l #4,%sp
 645               		cmp.l %d2,%d0
 646 0876 222F 0008 		jhi .L43
 646      202F 0004 
 646      2F01 2F00 
 646      4EBA FF40 
 646      508F 222F 
 647 089e 4E75      	#APP
 648               	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 649               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 650               	| 0 "" 2
 651               	#NO_APP
 652               		move.b %d3,-282.w
 653               		move.l 4(%a2),%d0
 654 08a0 302F 0004 		subq.l #8,%d0
 654      C0EF 000A 
 654      322F 0006 
 654      C2EF 0008 
 654      D041 4840 
 655 08c0 4E75      		jmi .L44
 656               		move.l %d0,4(%a2)
 657               	.L24:
 658               		movem.l (%sp)+,#23804
 659               		lea (108,%sp),%sp
 660               		rts
 661 08c2 307C FFE8 	.L46:
 662 08c6 1010      		moveq #16,%d3
 663 08c8 0200 FFBF 	.L26:
68K GAS  file.s 			page 16


 664 08cc 1080      		tst.l %d5
 665 08ce 1010      		jge .L48
 666 08d0 0000 0001 		move.b #45,48(%sp)
 667 08d4 1080      		neg.l %d5
 668 08d6 4E75      		moveq #1,%d6
 669               	.L28:
 670               		and.l #255,%d3
 671               		lea (47,%sp),%a1
 672               		move.l %a1,44(%sp)
 673               		lea (digits:w,%pc),%a0
 674 08d8 307C FFE8 		move.l %a0,%d7
 675 08dc 1010      		lea (__modsi3:w,%pc),%a0
 676 08de 0200 FFFE 		lea (__divsi3:w,%pc),%a6
 677 08e2 1080      	.L29:
 678 08e4 4E75      		move.l %d6,%d4
 679               		addq.l #1,%d4
 680               		move.l %d3,-(%sp)
 681               		move.l %d5,-(%sp)
 682               		move.l %a0,48(%sp)
 683               		jsr (%a0)
 684 08e6 4A2F 0007 		addq.l #8,%sp
 685 08ea 670E      		move.l %d7,%a1
 686 08ec 1038 FFE8 		move.b (%a1,%d0.l),47(%sp,%d4.l)
 687 08f0 0000 FF80 		move.l %d3,-(%sp)
 688               		move.l %d5,-(%sp)
 689 08f4 11C0 FFE8 		jsr (%a6)
 690 08f8 4E75      		addq.l #8,%sp
 691               		move.l %d0,%d5
 692 08fa 1038 FFE8 		move.l 40(%sp),%a0
 693 08fe 0200 007F 		jne .L49
 694 0902 60F0      		clr.b 48(%sp,%d4.l)
 695               		move.l %a3,%a6
 696               		lea (%a3,%d6.l),%a0
 697               	.L30:
 698               		move.l %d6,%d0
 699               		sub.l %d5,%d0
 700 0904 202F 0004 		cmp.l %d0,%d5
 701 0908 3200      		jge .L32
 702 090a E041      		move.b (%a6),%d0
 703 090c 11C1 FFEA 		move.b (%a0),(%a6)+
 704 0910 11C0 FFEC 		move.b %d0,(%a0)
 705 0914 11FC 0002 		addq.l #1,%d5
 705      FFE8 
 706 091a 4E75      		subq.l #1,%a0
 707               		jra .L30
 708               	.L47:
 709               		moveq #10,%d3
 710               		jra .L26
 711               	.L48:
 712 091c 1238 FFEA 		moveq #0,%d6
 713 0920 1038 FFEC 		jra .L28
 714 0924 0281 0000 	.L49:
 714      00FF 
 715 092a E189      		move.l %d4,%d6
 716 092c 0280 0000 		jra .L29
 716      00FF 
 717 0932 D081      	.L33:
68K GAS  file.s 			page 17


 718 0934 4E75      	#APP
 719               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 720               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 721               	| 0 "" 2
 722               	#NO_APP
 723               		move.b #10,-288.w
 724 0936 307C FFE8 		addq.l #1,%d2
 725 093a 1010      		jra .L27
 726 093c 0200 FFBF 	.L35:
 727 0940 1080      	#APP
 728 0942 4E75      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 729               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 730               	| 0 "" 2
 731               	#NO_APP
 732               		move.b #10,-288.w
 733               		addq.l #1,%d2
 734 0944 1038 FFE8 		jra .L34
 735 0948 4E75      	.L39:
 736               		move.b (%a4,%d2.l),%d0
 737               		move.b %d0,%d1
 738               		add.b #-32,%d1
 739               		cmp.b #95,%d1
 740               		jhi .L37
 741 094a 2F02      	#APP
 742 094c 1438 FFEA 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 743 0950 1038 FFEC 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 744 0954 0282 0000 	| 0 "" 2
 744      00FF 
 745 095a E18A      	#NO_APP
 746 095c 0280 0000 		move.b %d0,-288.w
 746      00FF 
 747 0962 D480      	.L38:
 748 0964 1038 FFE8 		addq.l #1,%d2
 749 0968 0800 0006 		jra .L36
 750 096c 6620      	.L37:
 751 096e 7000      	#APP
 752 0970 4640      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 753               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 754 0972 9082      	| 0 "" 2
 755 0974 2400      	#NO_APP
 756 0976 4878 FFFF 		move.b #8,-288.w
 757 097a 41FA FF88 		jra .L38
 758 097e 4E90      	.L43:
 759 0980 41FA FF40 		move.b (%a3,%d2.l),%d0
 760 0984 4E90      		move.b %d0,%d1
 761 0986 588F      		add.b #-32,%d1
 762 0988 2002      		cmp.b #95,%d1
 763 098a 241F      		jhi .L41
 764 098c 4E75      	#APP
 765               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 766 098e 203C 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 766      FFFE 
 767 0994 60DC      	| 0 "" 2
 768               	#NO_APP
 769               		move.b %d0,-288.w
 770               	.L42:
 771               		addq.l #1,%d2
68K GAS  file.s 			page 18


 772               		jra .L40
 773 0996 2F0A      	.L41:
 774 0998 4878 FFFF 	#APP
 775 099c 41FA FF66 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 776 09a0 4E90      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 777 09a2 4878 0001 	| 0 "" 2
 778 09a6 41FA FF3E 	#NO_APP
 779 09aa 4E90      		move.b #8,-288.w
 780 09ac 41FA FF14 		jra .L42
 781 09b0 4E90      	.L44:
 782 09b2 508F      		move.l #248,4(%a2)
 783 09b4 45FA FF80 		moveq #36,%d0
 784               		add.l %d0,(%a2)
 785 09b8 4E92      		jra .L24
 787               		.align	2
 788               		.globl	get_pc
 790               	get_pc:
 791               	#APP
 792 09bc 4E75      	| 149 "C:\src\NKC-SMEDLIBS-master\NKC_UTIL.h" 1
 793               		lea get_pc,%a0
 794               	| 0 "" 2
 795               	| 150 "C:\src\NKC-SMEDLIBS-master\NKC_UTIL.h" 1
 796               		movel %a0,%d0
 797               	| 0 "" 2
 798 09be 4E75      	#NO_APP
 799               		rts
 801               		.align	2
 802               		.globl	initRandomSeedCache
 804 09c0 2F0A      	initRandomSeedCache:
 805 09c2 2F02      		movem.l #56,-(%sp)
 806 09c4 242F 000C 		lea (gArray:w,%pc),%a3
 807 09c8 222F 0010 		move.l #232000,%a2
 808 09cc 226F 0014 		lea (__modsi3:w,%pc),%a4
 809 09d0 7000      	.L53:
 810 09d2 1029 000A 		pea 5003.w
 811 09d6 E188      		move.l %a2,-(%sp)
 812 09d8 8029 000B 		jsr (%a4)
 813 09dc 3040      		addq.l #8,%sp
 814 09de 45E8 FFF0 		pea 100.w
 815 09e2 B48A      		move.l %d0,-(%sp)
 816 09e4 6D32      		jsr (%a4)
 817 09e6 41E8 0010 		addq.l #8,%sp
 818 09ea 7000      		move.l %d0,(%a3)+
 819 09ec B488      		lea (29,%a2),%a2
 820 09ee 6E22      		cmp.l #246500,%a2
 821 09f0 1029 000C 		jne .L53
 822 09f4 E188      		lea (result:w,%pc),%a0
 823 09f6 8029 000D 		subq.l #1,%d0
 824 09fa 3040      		move.l %d0,(%a0)
 825 09fc 43E8 FFF6 		movem.l (%sp)+,#7168
 826 0a00 B3C1      		rts
 828 0a04 41E8 000A 		.align	2
 829 0a08 B1C1      		.globl	getRandomSeedCached
 831 0a0c 4880      	getRandomSeedCached:
 832 0a0e 48C0      		pea 500.w
 833 0a10 4480      		move.l 8(%sp),-(%sp)
 834               		lea (__modsi3:w,%pc),%a0
68K GAS  file.s 			page 19


 835 0a12 241F      		jsr (%a0)
 836 0a14 245F      		addq.l #8,%sp
 837 0a16 4E75      		lsl.l #2,%d0
 838               		lea (gArray:w,%pc),%a0
 839 0a18 7000      		move.l (%a0,%d0.l),%d0
 840 0a1a 60F6      		rts
 842               		.align	2
 843               		.globl	getRandomS
 845               	getRandomS:
 846 0a1c 48E7 203A 		move.l %a2,-(%sp)
 847 0a20 222F 0018 		move.l 8(%sp),%d1
 848 0a24 202F 001C 		move.l %d1,%d0
 849 0a28 1401      		lsl.l #3,%d0
 850 0a2a 4881      		sub.l %d1,%d0
 851 0a2c 3041      		add.l %d0,%d0
 852 0a2e 43FA 0000 		move.l %d0,%a0
 853 0a32 2451      		add.l %d0,%a0
 854 0a34 4A02      		lea (__modsi3:w,%pc),%a2
 855 0a36 6C10      		pea 5003.w
 856 0a38 220A      		pea (%a0,%d1.l)
 857 0a3a 9288      		jsr (%a2)
 858 0a3c 0C81 0000 		addq.l #8,%sp
 858      1F60 
 859 0a42 6E0C      		pea 100.w
 860               		move.l %d0,-(%sp)
 861 0a44 4202      		jsr (%a2)
 862 0a46 6008      		addq.l #8,%sp
 863               		lea (result:w,%pc),%a0
 864 0a48 D1CA      		move.l %d0,%d1
 865 0a4a B0FC 2CDF 		subq.l #1,%d1
 866 0a4e 6EF4      		move.l %d1,(%a0)
 867               		move.l (%sp)+,%a2
 868 0a50 1202      		rts
 870 0a54 3041      		.align	2
 871 0a56 D5C8      		.globl	__divsi3
 873 0a5a 4A02      	__divsi3:
 874 0a5c 6708      	#APP
 875 0a5e 43FA 0000 	| 4 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 876 0a62 7201      		movel %d2,%sp@-
 877 0a64 2281      	| 0 "" 2
 878               	| 5 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 879 0a66 45FA 0000 		moveq #1,%d2
 880 0a6a 2212      	| 0 "" 2
 881 0a6c 9288      	| 6 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 882 0a6e 2481      		movel %sp@(12),%d1
 883 0a70 41FA 0000 	| 0 "" 2
 884 0a74 4880      	| 7 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 885 0a76 3240      		bpls L1
 886 0a78 2009      	| 0 "" 2
 887 0a7a D090      	| 8 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 888 0a7c 2080      		negl %d1
 889 0a7e 2C7A 0000 	| 0 "" 2
 890 0a82 287A 0000 	| 9 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 891 0a86 243A 0000 		negb %d2
 892 0a8a 267A 0000 	| 0 "" 2
 893 0a8e 224A      	| 12 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 894 0a90 45FA 0000 		L1:movel %sp@(8),%d0
68K GAS  file.s 			page 20


 895 0a94 4A92      	| 0 "" 2
 896 0a96 6600 00A4 	| 13 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 897 0a9a 422E 001C 		bpls L2
 898 0a9e 422C 001C 	| 0 "" 2
 899 0aa2 19BC 0001 	| 14 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 899      2806 
 900 0aa8 177C 0001 		negl %d0
 900      001C 
 901               	| 0 "" 2
 902 0aae 17BC 0001 	| 15 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 902      2806 
 903 0ab4 0C81 0000 		negb %d2
 903      0096 
 904 0aba 6E00 009A 	| 0 "" 2
 905 0abe 22BC 0000 	| 18 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 905      0096 
 906               		L2:movel %d1,%sp@-
 907 0ac4 7214      	| 0 "" 2
 908 0ac6 B280      	| 19 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 909 0ac8 6D00 00A0 		movel %d0,%sp@-
 910 0acc 2081      	| 0 "" 2
 911               	| 22 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 912 0ace 2011      		jsr __udivsi3
 913 0ad0 3200      	| 0 "" 2
 914 0ad2 0641 0012 	| 24 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 915 0ad6 3401      		addql #8,%sp
 916 0ad8 E04A      	| 0 "" 2
 917 0ada 1742 000A 	| 25 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 918 0ade 1741 000B 		tstb %d2
 919 0ae2 0640 FFEE 	| 0 "" 2
 920 0ae6 3200      	| 26 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 921 0ae8 E049      		bpls L3
 922 0aea 1941 000A 	| 0 "" 2
 923 0aee 1940 000B 	| 27 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 924 0af2 2010      		negl %d0
 925 0af4 7200      	| 0 "" 2
 926 0af6 1228 0002 	| 30 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 927 0afa 1941 000C 		L3:movel %sp@+,%d2
 928 0afe 0280 0000 	| 0 "" 2
 928      00FF 
 929 0b04 1940 000D 	| 31 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 930 0b08 1741 000C 		rts
 931 0b0c 1740 000D 	| 0 "" 2
 932 0b10 4878 000A 	| 35 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 933 0b14 2F3A 0000 		__udivsi3:movel %d2,%sp@-
 934 0b18 41FA FD5C 	| 0 "" 2
 935 0b1c 4E90      	| 36 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 936 0b1e 508F      		movel %sp@(12),%d1
 937 0b20 4A80      	| 0 "" 2
 938 0b22 6612      	| 37 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 939 0b24 41FA 0000 		movel %sp@(8),%d0
 940 0b28 2010      	| 0 "" 2
 941 0b2a 43FA 0000 	| 38 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 942 0b2e B091      		cmpil #65536,%d1
 943 0b30 6C04      	| 0 "" 2
 944 0b32 5480      	| 39 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 945 0b34 2080      		bccs L3u
68K GAS  file.s 			page 21


 946               	| 0 "" 2
 947 0b36 4CDF 5C04 	| 40 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 948 0b3a 4E75      		movel %d0,%d2
 949               	| 0 "" 2
 950 0b3c 1D7C 0001 	| 41 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 950      001C 
 951 0b42 197C 0001 		clrw %d2
 951      001C 
 952 0b48 19BC 0001 	| 0 "" 2
 952      2806 
 953 0b4e 422B 001C 	| 42 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 954 0b52 6000 FF5A 		swap %d2
 955               	| 0 "" 2
 956 0b56 0C81 0000 	| 43 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 956      0169 
 957 0b5c 6F00 FF66 		divuw %d1,%d2
 958 0b60 22BC 0000 	| 0 "" 2
 958      016A 
 959 0b66 6000 FF5C 	| 44 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 960               		movew %d2,%d0
 961 0b6a 0C80 0000 	| 0 "" 2
 961      00D7 
 962 0b70 6F00 FF5C 	| 45 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 963 0b74 20BC 0000 		swap %d0
 963      00D8 
 964 0b7a 6000 FF52 	| 0 "" 2
 965               	| 46 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 966               		movew %sp@(10),%d2
 967               	| 0 "" 2
 968               	| 47 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 969               		divuw %d1,%d2
 970 0b7e 203A 0000 	| 0 "" 2
 971 0b82 4880      	| 48 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 972 0b84 3040      		movew %d2,%d0
 973 0b86 2F08      	| 0 "" 2
 974 0b88 42A7      	| 49 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 975 0b8a 41FA FE90 		bras L6u
 976 0b8e 4E90      	| 0 "" 2
 977 0b90 508F      	| 52 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 978 0b92 4E75      		L3u:movel %d1,%d2
 979               	| 0 "" 2
 980               	| 55 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 981               		L4u:lsrl #1,%d1
 982               	| 0 "" 2
 983               	| 56 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 984 0b94 203A 0000 		lsrl #1,%d0
 985 0b98 4400      	| 0 "" 2
 986 0b9a 4880      	| 57 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 987 0b9c 3040      		cmpil #65536,%d1
 988 0b9e 2F08      	| 0 "" 2
 989 0ba0 42A7      	| 58 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 990 0ba2 41FA FE78 		bccs L4u
 991 0ba6 4E90      	| 0 "" 2
 992 0ba8 508F      	| 59 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 993 0baa 4E75      		divuw %d1,%d0
 994               	| 0 "" 2
 995               	| 60 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
68K GAS  file.s 			page 22


 996               		andil #65535,%d0
 997               	| 0 "" 2
 998               	| 61 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 999 0bac 41FA 0000 		movel %d2,%d1
 1000 0bb0 4290      	| 0 "" 2
 1001 0bb2 42A7      	| 62 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1002 0bb4 203A 0000 		muluw %d0,%d1
 1003 0bb8 D000      	| 0 "" 2
 1004 0bba 4880      	| 63 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1005 0bbc 3040      		swap %d2
 1006 0bbe 2F08      	| 0 "" 2
 1007 0bc0 41FA FE5A 	| 64 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1008 0bc4 4E90      		muluw %d0,%d2
 1009 0bc6 508F      	| 0 "" 2
 1010 0bc8 4E75      	| 65 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1011               		swap %d2
 1012               	| 0 "" 2
 1013               	| 66 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1014               		tstw %d2
 1015               	| 0 "" 2
 1016 0bca 41FA 0000 	| 67 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1017 0bce 7001      		bnes L5u
 1018 0bd0 2080      	| 0 "" 2
 1019 0bd2 42A7      	| 68 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1020 0bd4 203A 0000 		addl %d2,%d1
 1021 0bd8 4400      	| 0 "" 2
 1022 0bda D000      	| 69 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1023 0bdc 4880      		bcss L5u
 1024 0bde 3040      	| 0 "" 2
 1025 0be0 2F08      	| 70 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1026 0be2 41FA FE38 		cmpl %sp@(8),%d1
 1027 0be6 4E90      	| 0 "" 2
 1028 0be8 508F      	| 71 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1029 0bea 4E75      		blss L6u
 1030               	| 0 "" 2
 1031               	| 74 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1032               		L5u:subql #1,%d0
 1033               	| 0 "" 2
 1034               	| 77 "C:\src\NKC-SMEDLIBS-master\libc\divsi3.h" 1
 1035 0bec 41FA 0000 		L6u:movel %sp@+,%d2
 1036 0bf0 7001      	| 0 "" 2
 1037 0bf2 2080      	#NO_APP
 1038 0bf4 203A 0000 		rts
 1040 0bfa 4881      		.align	2
 1041 0bfc 3041      		.globl	__umodsi3
 1043 0c00 4400      	__umodsi3:
 1044 0c02 D000      	#APP
 1045 0c04 4880      	| 4 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1046 0c06 3040      		movel %sp@(8),%d1
 1047 0c08 2F08      	| 0 "" 2
 1048 0c0a 41FA FE10 	| 5 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1049 0c0e 4E90      		movel %sp@(4),%d0
 1050 0c10 508F      	| 0 "" 2
 1051 0c12 4E75      	| 6 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1052               		movel %d1,%sp@-
 1053               	| 0 "" 2
 1054               	| 7 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
68K GAS  file.s 			page 23


 1055               		movel %d0,%sp@-
 1056               	| 0 "" 2
 1057 0c14 41FA 0000 	| 8 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1058 0c18 4290      		jsr __udivsi3
 1059 0c1a 203A 0000 	| 0 "" 2
 1060 0c1e 1200      	| 9 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1061 0c20 4881      		addql #8,%sp
 1062 0c22 3041      	| 0 "" 2
 1063 0c24 2F08      	| 10 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1064 0c26 D000      		movel %sp@(8),%d1
 1065 0c28 4880      	| 0 "" 2
 1066 0c2a 3040      	| 11 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1067 0c2c 2F08      		movel %d1,%sp@-
 1068 0c2e 41FA FDEC 	| 0 "" 2
 1069 0c32 4E90      	| 12 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1070 0c34 508F      		movel %d0,%sp@-
 1071 0c36 4E75      	| 0 "" 2
 1072               	| 13 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1073               		jsr __mulsi3
 1074               	| 0 "" 2
 1075               	| 14 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1076               		addql #8,%sp
 1077 0c38 41FA 0000 	| 0 "" 2
 1078 0c3c 7001      	| 15 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1079 0c3e 2080      		movel %sp@(4),%d1
 1080 0c40 103A 0000 	| 0 "" 2
 1081 0c44 4400      	| 16 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1082 0c46 1200      		subl %d0,%d1
 1083 0c48 4881      	| 0 "" 2
 1084 0c4a 3041      	| 17 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1085 0c4c 2F08      		movel %d1,%d0
 1086 0c4e D000      	| 0 "" 2
 1087 0c50 4880      	#NO_APP
 1088 0c52 3040      		rts
 1090 0c56 41FA FDC4 		.align	2
 1091 0c5a 4E90      		.globl	__modsi3
 1093 0c5e 4E75      	__modsi3:
 1094               	#APP
 1095               	| 24 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1096               		movel %sp@(8),%d1
 1097               	| 0 "" 2
 1098               	| 25 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1099 0c60 41FA 0000 		movel %sp@(4),%d0
 1100 0c64 4290      	| 0 "" 2
 1101 0c66 103A 0000 	| 26 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1102 0c6a 1200      		movel %d1,%sp@-
 1103 0c6c 4401      	| 0 "" 2
 1104 0c6e 4881      	| 27 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1105 0c70 3041      		movel %d0,%sp@-
 1106 0c72 2F08      	| 0 "" 2
 1107 0c74 D000      	| 28 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1108 0c76 4880      		jsr __divsi3
 1109 0c78 3040      	| 0 "" 2
 1110 0c7a 2F08      	| 29 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1111 0c7c 41FA FD9E 		addql #8,%sp
 1112 0c80 4E90      	| 0 "" 2
 1113 0c82 508F      	| 30 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
68K GAS  file.s 			page 24


 1114 0c84 4E75      		movel %sp@(8),%d1
 1115               	| 0 "" 2
 1116               	| 31 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1117               		movel %d1,%sp@-
 1118               	| 0 "" 2
 1119               	| 32 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1120 0c86 4878 0005 		movel %d0,%sp@-
 1121 0c8a 2F3A 0000 	| 0 "" 2
 1122 0c8e 41FA FBE6 	| 33 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1123 0c92 4E90      		jsr __mulsi3
 1124 0c94 508F      	| 0 "" 2
 1125 0c96 4A80      	| 34 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1126 0c98 6610      		addql #8,%sp
 1127 0c9a 41FA 0000 	| 0 "" 2
 1128 0c9e 2010      	| 35 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1129 0ca0 7202      		movel %sp@(4),%d1
 1130 0ca2 B280      	| 0 "" 2
 1131 0ca4 6C04      	| 36 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1132 0ca6 5380      		subl %d0,%d1
 1133 0ca8 2080      	| 0 "" 2
 1134               	| 37 "C:\src\NKC-SMEDLIBS-master\libc\umodsi3.h" 1
 1135 0caa 207A 0000 		movel %d1,%d0
 1136 0cae 117C 0001 	| 0 "" 2
 1136      001C 
 1137 0cb4 203A 0000 	#NO_APP
 1138 0cb8 11BC 0001 		rts
 1138      0806 
 1140 0cc2 117C 0001 		.align	2
 1140      001C 
 1141 0cc8 11BC 0001 		.globl	__mulsi3
 1141      0806 
 1143               	__mulsi3:
 1144               	#APP
 1145               	| 4 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
 1146               		movew %sp@(4),%d0
 1147               	| 0 "" 2
 1148               	| 5 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
 1149 0cd0 1038 FE60 		muluw %sp@(10),%d0
 1150 0cd4 1238 FE62 	| 0 "" 2
 1151 0cd8 1238 FED0 	| 6 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
 1152 0cdc 0C01 FF80 		movew %sp@(6),%d1
 1153 0ce0 6204      	| 0 "" 2
 1154 0ce2 1238 FED2 	| 7 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
 1155               		muluw %sp@(8),%d1
 1156 0ce6 1238 FED0 	| 0 "" 2
 1157 0cea 0C01 FF80 	| 8 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
 1158 0cee 620C      		addw %d1,%d0
 1159 0cf0 1238 FED2 	| 0 "" 2
 1160               	| 9 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
 1161 0cf4 0800 0004 		swap %d0
 1162 0cf8 66D6      	| 0 "" 2
 1163 0cfa 6006      	| 10 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
 1164               		clrw %d0
 1165 0cfc 0C01 FFA0 	| 0 "" 2
 1166 0d00 66F2      	| 11 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
 1167               		movew %sp@(6),%d1
 1168 0d02 4E75      	| 0 "" 2
68K GAS  file.s 			page 25


 1169               	| 12 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
 1170               		muluw %sp@(10),%d1
 1171               	| 0 "" 2
 1172 0000 7465 7874 	| 13 "C:\src\NKC-SMEDLIBS-master\libc\mulsi3.h" 1
 1172      2073 7461 
 1172      203A 2024 
 1172      00
 1173               		addl %d1,%d0
 1174 000d 7465 7874 	| 0 "" 2
 1174      2065 6E64 
 1174      203A 2024 
 1174      00
 1175               	#NO_APP
 1176 001a 7465 7874 		rts
 1176      2073 697A 
 1176      653A 00
 1178 0025 6461 7461 		.align	2
 1178      2073 7461 
 1178      203A 2024 
 1178      00
 1179               		.globl	Timer_run
 1181               	Timer_run:
 1182 003f 6461 7461 		move.w #-24,%a0
 1182      2073 697A 
 1182      653A 00
 1183               		move.b (%a0),%d0
 1184 004a 6273 7320 		and.b #-65,%d0
 1184      7374 6120 
 1184      3A20 2400 
 1185               		move.b %d0,(%a0)
 1186 0056 6273 7320 		move.b (%a0),%d0
 1186      656E 6420 
 1186      3A20 2400 
 1187               		or.b #1,%d0
 1188 0062 6273 7320 		move.b %d0,(%a0)
 1188      7369 7A65 
 1188      3A00 
 1189               		rts
 1191               		.align	2
 1192               		.globl	Timer_stop
 1194 0d04 598F      	Timer_stop:
 1195 0d06 48E7 3838 		move.w #-24,%a0
 1196 0d0a 41FA 0000 		move.b (%a0),%d0
 1197 0d0e 47FA 0000 		and.b #-2,%d0
 1198 0d12 2408      		move.b %d0,(%a0)
 1199 0d14 2608      		rts
 1201 0d18 2003      		.align	2
 1202 0d1a E480      		.globl	Timer_enable_interrupt
 1204 0d1e 42A7      	Timer_enable_interrupt:
 1205 0d20 2F0B      		tst.b 7(%sp)
 1206 0d22 41FA 0000 		jeq .L64
 1207 0d26 4E90      		move.b -24.w,%d0
 1208               		or.b #-128,%d0
 1209 0d28 0839 0002 	.L66:
 1209      FFFF FEE0 
 1209      67F6 
 1210 0d32 11FC 0011 		move.b %d0,-24.w
68K GAS  file.s 			page 26


 1210      FEE6 
 1211 0d38 41FA 0000 		rts
 1212 0d3c 49FA 0000 	.L64:
 1213 0d40 280C      		move.b -24.w,%d0
 1214 0d42 9888      		and.b #127,%d0
 1215 0d44 4878 0001 		jra .L66
 1217 0d4a 487A 0000 		.align	2
 1218 0d4e 4878 0010 		.globl	Timer_load
 1220 0d54 45FA F750 	Timer_load:
 1221 0d58 4E92      		move.l 4(%sp),%d0
 1222 0d5a 4FEF 0020 		move.w %d0,%d1
 1223 0d5e 4878 0001 		asr.w #8,%d1
 1224 0d62 2F0C      		move.b %d1,-22.w
 1225 0d64 487A 0000 		move.b %d0,-20.w
 1226 0d68 4878 0008 		move.b #2,-24.w
 1227 0d6c 42A7      		rts
 1229 0d70 42A7      		.align	2
 1230 0d72 2F04      		.globl	Timer_read
 1232 0d78 42A7      	Timer_read:
 1233 0d7a 42A7      		move.b -22.w,%d1
 1234 0d7c 4E92      		move.b -20.w,%d0
 1235 0d7e 41FA 0000 		and.l #255,%d1
 1236 0d82 49FA 0000 		lsl.l #8,%d1
 1237 0d86 280C      		and.l #255,%d0
 1238 0d88 9888      		add.l %d1,%d0
 1239 0d8a 4FEF 0028 		rts
 1241 0d92 2F08      		.align	2
 1242 0d94 487A 0000 		.globl	Timer_clear_overrun
 1244 0d9c 42A7      	Timer_clear_overrun:
 1245 0d9e 4E92      		move.w #-24,%a0
 1246 0da0 4878 0001 		move.b (%a0),%d0
 1247 0da4 2F0C      		and.b #-65,%d0
 1248 0da6 487A 0000 		move.b %d0,(%a0)
 1249 0daa 4878 0028 		rts
 1251 0db0 4E92      		.align	2
 1252 0db2 4FEF 0024 		.globl	Timer_read_ctrl
 1254 0db8 2F04      	Timer_read_ctrl:
 1255 0dba 487A 0000 		move.b -24.w,%d0
 1256 0dbe 4878 0020 		rts
 1258 0dc4 4E92      		.align	2
 1259 0dc6 4878 0001 		.globl	Timer_lap
 1261 0dcc 487A 0000 	Timer_lap:
 1262 0dd0 4878 0050 		move.l %d2,-(%sp)
 1263 0dd4 42A7      		move.b -22.w,%d2
 1264 0dd6 4E92      		move.b -20.w,%d0
 1265 0dd8 4FEF 0028 		and.l #255,%d2
 1266 0ddc 4878 0001 		lsl.l #8,%d2
 1267 0de0 2F02      		and.l #255,%d0
 1268 0de2 487A 0000 		add.l %d0,%d2
 1269 0de6 4878 0048 		move.b -24.w,%d0
 1270 0dea 42A7      		btst #6,%d0
 1271 0dec 4E92      		jne .L72
 1272 0dee 42A7      		moveq #0,%d0
 1273 0df0 2F03      		not.w %d0
 1274 0df2 487A 0000 	.L74:
 1275 0df6 4878 0040 		sub.l %d2,%d0
 1276 0dfa 42A7      		move.l %d0,%d2
68K GAS  file.s 			page 27


 1277 0dfc 4E92      		pea -1.w
 1278 0dfe 4FEF 0028 		lea (Timer_load:w,%pc),%a0
 1279 0e02 7037      		jsr (%a0)
 1280 0e04 4600      		lea (Timer_run:w,%pc),%a0
 1281 0e06 4241      		jsr (%a0)
 1282               		addq.l #4,%sp
 1283               		move.l %d2,%d0
 1284 0e08 0641 0001 		move.l (%sp)+,%d2
 1284      0838 0001 
 1284      FEE0 66F4 
 1284      0641 0001 
 1284      0838 0001 
 1285 0e30 5380      		rts
 1286 0e32 66D4      	.L72:
 1287 0e34 4CDF 1C1C 		move.l #131070,%d0
 1288 0e38 588F      		jra .L74
 1290               		.align	2
 1291               		.globl	Timer_test_interrupt
 1293               	Timer_test_interrupt:
 1294 006c 4C65 7665 		move.l %a2,-(%sp)
 1294      6C00 
 1295               		pea -1.w
 1296               		lea (Timer_load:w,%pc),%a0
 1297               		jsr (%a0)
 1298               		pea 1.w
 1299               		lea (Timer_enable_interrupt:w,%pc),%a0
 1300 0e3c 4FEF FFE8 		jsr (%a0)
 1301 0e40 48E7 3F3A 		lea (Timer_run:w,%pc),%a0
 1302 0e44 7002      		jsr (%a0)
 1303 0e46 2F40 0038 		addq.l #8,%sp
 1304 0e4a 41FA F978 		lea (Timer_clear_overrun:w,%pc),%a2
 1305 0e4e 2C08      	.L76:
 1306 0e50 43FA F364 		jsr (%a2)
 1307 0e54 2F49 003C 		jra .L76
 1309 0e58 4DFA 0000 		.align	2
 1310 0e5c 7001      		.globl	printDebug
 1312 0e60 6600 04F0 	printDebug:
 1313               		rts
 1315 0e6e 11FC 0040 		.align	2
 1315      FEC0 
 1316 0e74 4296      		.globl	debugCheck
 1318               	debugCheck:
 1319 0e76 0839 0002 		rts
 1319      FFFF FEE0 
 1319      67F6 
 1321 0e86 45FA 0000 		.align	2
 1322 0e8a 302A 0002 		.globl	pointInDynOby
 1324               	pointInDynOby:
 1325 0e90 0839 0002 		move.l %a2,-(%sp)
 1325      FFFF FEE0 
 1325      67F6 
 1326 0e9a 2A3C FFFF 		move.l %d2,-(%sp)
 1326      FEF2 
 1327 0ea0 11FC 0001 		move.l 12(%sp),%d2
 1327      FEF2 
 1328               		move.l 16(%sp),%d1
 1329 0ea6 0839 0002 		move.l 20(%sp),%a1
68K GAS  file.s 			page 28


 1329      FFFF FEE0 
 1329      67F6 
 1330 0eb0 283C FFFF 		moveq #0,%d0
 1330      FEF0 
 1331 0eb6 11FC 0000 		move.b 10(%a1),%d0
 1331      FEF0 
 1332               		lsl.l #8,%d0
 1333 0ebc 0839 0002 		or.b 11(%a1),%d0
 1333      FFFF FEE0 
 1333      67F6 
 1334 0ec6 263C FFFF 		move.w %d0,%a0
 1334      FEF6 
 1335 0ecc 2043      		lea (-16,%a0),%a2
 1336 0ece 1080      		cmp.l %a2,%d2
 1337 0ed0 2012      		jlt .L83
 1338 0ed2 5380      		lea (16,%a0),%a0
 1339 0ed4 2F00      		moveq #0,%d0
 1340 0ed6 4878 0200 		cmp.l %a0,%d2
 1341 0eda 41FA F188 		jgt .L79
 1342 0ede 2408      		move.b 12(%a1),%d0
 1343 0ee0 4E90      		lsl.l #8,%d0
 1344 0ee2 49FA 0000 		or.b 13(%a1),%d0
 1345 0ee6 322A 0002 		move.w %d0,%a0
 1346 0eea D26C 0002 		lea (-10,%a0),%a1
 1347 0eee 47FA 0000 		cmp.l %d1,%a1
 1348 0ef2 302B 0002 		jgt .L83
 1349 0ef6 5340      		lea (10,%a0),%a0
 1350               		cmp.l %d1,%a0
 1351 0ef8 0839 0002 		sge %d0
 1351      FFFF FEE0 
 1351      67F6 
 1352 0f02 2245      		ext.w %d0
 1353 0f04 1280      		ext.l %d0
 1354               		neg.l %d0
 1355 0f06 0839 0002 	.L79:
 1355      FFFF FEE0 
 1355      67F6 
 1356 0f10 E040      		move.l (%sp)+,%d2
 1357 0f12 2044      		move.l (%sp)+,%a2
 1358 0f14 1080      		rts
 1359               	.L83:
 1360 0f16 0839 0002 		moveq #0,%d0
 1360      FFFF FEE0 
 1360      67F6 
 1361 0f20 2243      		jra .L79
 1363 0f24 2012      		.align	2
 1364 0f26 D094      		.globl	movePlayer
 1366 0f2a 41FA 0000 	movePlayer:
 1367 0f2e 2E08      		movem.l #8250,-(%sp)
 1368 0f30 2053      		move.l 24(%sp),%d1
 1369 0f32 2247      		move.l 28(%sp),%d0
 1370 0f34 D1D1      		move.b %d1,%d2
 1371 0f36 4868 0001 		ext.w %d1
 1372 0f3a 2042      		move.w %d1,%a0
 1373 0f3c 4E90      		lea (gXPosWorld:w,%pc),%a1
 1374 0f3e 2212      		move.l (%a1),%a2
 1375 0f40 302B 0002 		tst.b %d2
68K GAS  file.s 			page 29


 1376 0f44 5340      		jge .L85
 1377               		move.l %a2,%d1
 1378 0f46 0839 0002 		sub.l %a0,%d1
 1378      FFFF FEE0 
 1378      67F6 
 1379 0f50 2245      		cmp.l #8032,%d1
 1380 0f52 1280      		jgt .L86
 1381               	.L98:
 1382 0f54 0839 0002 		clr.b %d2
 1382      FFFF FEE0 
 1382      67F6 
 1383 0f5e E040      		jra .L86
 1384 0f60 2044      	.L85:
 1385 0f62 1080      		add.l %a2,%a0
 1386               		cmp.w #11487,%a0
 1387 0f64 0839 0002 		jgt .L98
 1387      FFFF FEE0 
 1387      67F6 
 1388 0f6e 2243      	.L86:
 1389 0f70 1281      		move.b %d2,%d1
 1390 0f72 2012      		ext.w %d1
 1391 0f74 D094      		move.w %d1,%a0
 1392 0f76 2F00      		add.l %a0,%a2
 1393 0f78 2013      		move.l %a2,(%a1)
 1394 0f7a 5380      		tst.b %d2
 1395 0f7c 2F00      		jeq .L87
 1396 0f7e 2042      		lea (gTerrainIsDirty:w,%pc),%a1
 1397 0f80 4E90      		moveq #1,%d1
 1398 0f82 2212      		move.l %d1,(%a1)
 1399 0f84 302B 0002 	.L87:
 1400 0f88 5540      		lea (gXPosPlayer:w,%pc),%a2
 1401               		move.l (%a2),%d1
 1402 0f8a 0839 0002 		sub.l %a0,%d1
 1402      FFFF FEE0 
 1402      67F6 
 1403 0f94 2245      		move.l %d1,(%a2)
 1404 0f96 1280      		lea (gYPosPlayer:w,%pc),%a0
 1405               		ext.w %d0
 1406 0f98 0839 0002 		move.w %d0,%a1
 1406      FFFF FEE0 
 1406      67F6 
 1407 0fa2 E040      		move.l %a1,%d0
 1408 0fa4 2044      		add.l (%a0),%d0
 1409 0fa6 1080      		move.l %d0,(%a0)
 1410               		move.l (gPlayer:w,%pc),%a6
 1411 0fa8 0839 0002 		move.l (gPlayerThrustRight:w,%pc),%a4
 1411      FFFF FEE0 
 1411      67F6 
 1412 0fb2 2243      		move.l (NKClib_page:w,%pc),%d2
 1413 0fb4 1281      		move.l (gPlayerThrustLeft:w,%pc),%a3
 1414 0fb6 2012      		move.l %a2,%a1
 1415 0fb8 D094      		lea (gDirection:w,%pc),%a2
 1416 0fba 2F00      		tst.l (%a2)
 1417 0fbc 2013      		jne .L88
 1418 0fbe 5580      		clr.b 28(%a6)
 1419 0fc0 2F00      		clr.b 28(%a4)
 1420 0fc2 2042      		move.b #1,6(%a4,%d2.l)
68K GAS  file.s 			page 30


 1421 0fc4 4E90      		move.b #1,28(%a3)
 1422 0fc6 2212      	.L99:
 1423 0fc8 302B 0002 		move.b #1,6(%a3,%d2.l)
 1424 0fcc 2247      		cmp.l #150,%d1
 1425 0fce D069 0002 		jgt .L90
 1426 0fd2 5240      		move.l #150,(%a1)
 1427               	.L91:
 1428 0fd4 0839 0002 		moveq #20,%d1
 1428      FFFF FEE0 
 1428      67F6 
 1429 0fde 2045      		cmp.l %d0,%d1
 1430 0fe0 1080      		jlt .L92
 1431               		move.l %d1,(%a0)
 1432 0fe2 0839 0002 	.L93:
 1432      FFFF FEE0 
 1432      67F6 
 1433 0fec E040      		move.l (%a1),%d0
 1434 0fee 2244      		move.w %d0,%d1
 1435 0ff0 1280      		add.w #18,%d1
 1436               		move.w %d1,%d2
 1437 0ff2 0839 0002 		lsr.w #8,%d2
 1437      FFFF FEE0 
 1437      67F6 
 1438 0ffc 2043      		move.b %d2,10(%a3)
 1439 0ffe 1081      		move.b %d1,11(%a3)
 1440 1000 4FEF 0020 		add.w #-18,%d0
 1441 1004 2012      		move.w %d0,%d1
 1442 1006 D094      		lsr.w #8,%d1
 1443 1008 2F00      		move.b %d1,10(%a4)
 1444 100a 2053      		move.b %d0,11(%a4)
 1445 100c 2247      		move.l (%a0),%d0
 1446 100e D1D1      		moveq #0,%d1
 1447 1010 4868 0001 		move.b 2(%a0),%d1
 1448 1014 2042      		move.b %d1,12(%a4)
 1449 1016 4E90      		and.l #255,%d0
 1450 1018 2212      		move.b %d0,13(%a4)
 1451 101a 302B 0002 		move.b %d1,12(%a3)
 1452 101e 2247      		move.b %d0,13(%a3)
 1453 1020 D069 0002 		pea 10.w
 1454 1024 5440      		move.l (gTick:w,%pc),-(%sp)
 1455               		lea (__modsi3:w,%pc),%a0
 1456 1026 0839 0002 		jsr (%a0)
 1456      FFFF FEE0 
 1456      67F6 
 1457 1030 2045      		addq.l #8,%sp
 1458 1032 1080      		tst.l %d0
 1459               		jne .L84
 1460 1034 0839 0002 		lea (gSpaceshipSpeed:w,%pc),%a0
 1460      FFFF FEE0 
 1460      67F6 
 1461 103e E040      		move.l (%a0),%d0
 1462 1040 2244      		lea (gMaxSpaceshipSpeed:w,%pc),%a1
 1463 1042 1280      		cmp.l (%a1),%d0
 1464               		jge .L84
 1465 1044 0839 0002 		addq.l #2,%d0
 1465      FFFF FEE0 
 1465      67F6 
68K GAS  file.s 			page 31


 1466 104e 2043      		move.l %d0,(%a0)
 1467 1050 1081      	.L84:
 1468 1052 2012      		movem.l (%sp)+,#23556
 1469 1054 D094      		rts
 1470 1056 2F00      	.L88:
 1471 1058 2053      		move.b #1,28(%a6)
 1472 105a 2247      		move.b #1,28(%a4)
 1473 105c D1D1      		move.b #1,6(%a4,%d2.l)
 1474 105e 4868 0002 		clr.b 28(%a3)
 1475 1062 2042      		jra .L99
 1476 1064 4E90      	.L90:
 1477               		cmp.l #361,%d1
 1478 1066 0839 0002 		jle .L91
 1478      FFFF FEE0 
 1478      67F6 
 1479 1070 11FC 0001 		move.l #362,(%a1)
 1479      FF40 
 1480 1076 2213      		jra .L91
 1481 1078 2F01      	.L92:
 1482 107a 43FA F70E 		cmp.l #215,%d0
 1483 107e 2F41 0048 		jle .L93
 1484 1082 2F49 0044 		move.l #216,(%a0)
 1485 1086 4E91      		jra .L93
 1487 108a 41FA F814 		.align	2
 1488 108e 2F48 003C 		.globl	doJoystickUp
 1490 1094 2040      	doJoystickUp:
 1491 1096 4868 000F 		move.l (gSpaceshipSpeed:w,%pc),%d0
 1492 109a 206F 0044 		ext.w %d0
 1493 109e 4E90      		move.w %d0,%a0
 1494 10a0 508F      		move.l %a0,-(%sp)
 1495 10a2 4878 0064 		clr.l -(%sp)
 1496 10a6 2F00      		lea (movePlayer:w,%pc),%a0
 1497 10a8 2046      		jsr (%a0)
 1498 10aa 4E90      		addq.l #8,%sp
 1499 10ac D092      		rts
 1501 10ae 0839 0002 		.align	2
 1501      FFFF FEE0 
 1501      67F6 
 1502 10b8 222F 0050 		.globl	doJoystickDown
 1504 10be 1081      	doJoystickDown:
 1505               		move.l (gSpaceshipSpeed:w,%pc),%d0
 1506 10c0 0839 0002 		neg.b %d0
 1506      FFFF FEE0 
 1506      67F6 
 1507 10ca E041      		ext.w %d0
 1508 10cc 2044      		move.w %d0,%a0
 1509 10ce 1081      		move.l %a0,-(%sp)
 1510               		clr.l -(%sp)
 1511 10d0 0839 0002 		lea (movePlayer:w,%pc),%a0
 1511      FFFF FEE0 
 1511      67F6 
 1512 10da 2043      		jsr (%a0)
 1513 10dc 1080      		addq.l #8,%sp
 1514               		rts
 1516 10e8 11FC 0002 		.align	2
 1516      FF40 
 1517 10ee 4FEF 001C 		.globl	doJoystickRight
68K GAS  file.s 			page 32


 1519 10f8 226F 0030 	doJoystickRight:
 1520 10fc 2809      		lea (gDirection:w,%pc),%a0
 1521 10fe 2A2F 0028 		clr.l (%a0)
 1522               		clr.l -(%sp)
 1523 1102 2F03      		move.l (gSpaceshipSpeed:w,%pc),%d0
 1524 1104 2244      		add.b %d0,%d0
 1525 1106 4E91      		ext.w %d0
 1526 1108 E480      		move.w %d0,%a0
 1527 110a 2F14      		move.l %a0,-(%sp)
 1528 110c 2040      		lea (movePlayer:w,%pc),%a0
 1529 110e 4868 000F 		jsr (%a0)
 1530 1112 2245      		addq.l #8,%sp
 1531 1114 4E91      		rts
 1533 1118 4878 0064 		.align	2
 1534 111c 2F00      		.globl	doJoystickLeft
 1536 1120 4E90      	doJoystickLeft:
 1537 1122 508F      		lea (gDirection:w,%pc),%a0
 1538 1124 D092      		moveq #1,%d0
 1539 1126 2F00      		move.l %d0,(%a0)
 1540 1128 2247      		clr.l -(%sp)
 1541 112a 2F11      		move.l (gSpaceshipSpeed:w,%pc),%d0
 1542 112c 2043      		neg.b %d0
 1543 112e 4868 E0C0 		add.b %d0,%d0
 1544 1132 2245      		ext.w %d0
 1545 1134 4E91      		move.w %d0,%a0
 1546 1136 508F      		move.l %a0,-(%sp)
 1547 1138 4878 0FA0 		lea (movePlayer:w,%pc),%a0
 1548 113c 2F00      		jsr (%a0)
 1549 113e 2046      		addq.l #8,%sp
 1550 1140 4E90      		rts
 1552 1144 D093      		.align	2
 1553 1146 2F00      		.globl	doJoystickUpLeft
 1555 114a 4E91      	doJoystickUpLeft:
 1556 114c 7040      		lea (gDirection:w,%pc),%a0
 1557 114e D680      		moveq #1,%d0
 1558 1150 4FEF 000C 		move.l %d0,(%a0)
 1559 1154 0C83 0000 		move.l (gSpaceshipSpeed:w,%pc),%d0
 1559      2F00 
 1560 115a 66A6      		move.b %d0,%d1
 1561               		ext.w %d1
 1562 115c 0839 0002 		move.w %d1,%a0
 1562      FFFF FEE0 
 1562      67F6 
 1563 1166 11FC 0001 		move.l %a0,-(%sp)
 1563      FF40 
 1564               		neg.b %d0
 1565 116c 0839 0002 		add.b %d0,%d0
 1565      FFFF FEE0 
 1565      67F6 
 1566 1176 11FC 0001 		ext.w %d0
 1566      FEE0 
 1567 117c 307C 0002 		move.w %d0,%a0
 1568 1180 49FA 0000 		move.l %a0,-(%sp)
 1569 1184 264C      		lea (movePlayer:w,%pc),%a0
 1570               		jsr (%a0)
 1571 1186 7001      		addq.l #8,%sp
 1572 1188 B096      		rts
68K GAS  file.s 			page 33


 1574               		.align	2
 1575 118e 0839 0002 		.globl	doJoystickUpRight
 1575      FFFF FEE0 
 1575      67F6 
 1577 119e 4296      	doJoystickUpRight:
 1578               		lea (gDirection:w,%pc),%a0
 1579 11a0 322A 0002 		clr.l (%a0)
 1580 11a4 5241      		move.l (gSpaceshipSpeed:w,%pc),%d0
 1581 11a6 302C 0002 		move.b %d0,%d1
 1582 11aa 0640 FFF2 		ext.w %d1
 1583               		move.w %d1,%a0
 1584 11ae 0839 0002 		move.l %a0,-(%sp)
 1584      FFFF FEE0 
 1584      67F6 
 1585 11b8 11C0 FEF2 		add.b %d0,%d0
 1586               		ext.w %d0
 1587 11bc 0839 0002 		move.w %d0,%a0
 1587      FFFF FEE0 
 1587      67F6 
 1588 11c6 E040      		move.l %a0,-(%sp)
 1589 11c8 11C0 FEF0 		lea (movePlayer:w,%pc),%a0
 1590               		jsr (%a0)
 1591 11cc 0839 0002 		addq.l #8,%sp
 1591      FFFF FEE0 
 1591      67F6 
 1592 11d6 327C FEF6 		rts
 1594               		.align	2
 1595 11dc 0839 0002 		.globl	doJoystickDownLeft
 1595      FFFF FEE0 
 1595      67F6 
 1597               	doJoystickDownLeft:
 1598 11ec 0839 0002 		lea (gDirection:w,%pc),%a0
 1598      FFFF FEE0 
 1598      67F6 
 1599 11f6 11FC 000A 		moveq #1,%d0
 1599      FEE0 
 1600 11fc 302A 0002 		move.l %d0,(%a0)
 1601 1200 5040      		move.b (gSpaceshipSpeed+3:w,%pc),%d0
 1602               		neg.b %d0
 1603 1202 0839 0002 		move.b %d0,%d1
 1603      FFFF FEE0 
 1603      67F6 
 1604 120c 11FC FFD2 		ext.w %d1
 1604      FEF2 
 1605               		move.w %d1,%a0
 1606 1212 0839 0002 		move.l %a0,-(%sp)
 1606      FFFF FEE0 
 1606      67F6 
 1607 121c 11FC 0001 		add.b %d0,%d0
 1607      FEF0 
 1608               		ext.w %d0
 1609 1222 0839 0002 		move.w %d0,%a0
 1609      FFFF FEE0 
 1609      67F6 
 1610 122c 1280      		move.l %a0,-(%sp)
 1611               		lea (movePlayer:w,%pc),%a0
 1612 122e 0839 0002 		jsr (%a0)
68K GAS  file.s 			page 34


 1612      FFFF FEE0 
 1612      67F6 
 1613 1238 11FC 0031 		addq.l #8,%sp
 1613      FEE6 
 1614               		rts
 1616 1248 11FC 000A 		.align	2
 1616      FEE0 
 1617 124e 7001      		.globl	doJoystickDownRight
 1619 1252 6600 0116 	doJoystickDownRight:
 1620               		lea (gDirection:w,%pc),%a0
 1621 1256 0839 0002 		clr.l (%a0)
 1621      FFFF FEE0 
 1621      67F6 
 1622 1260 11FC 0011 		move.b (gSpaceshipSpeed+3:w,%pc),%d0
 1622      FEE6 
 1623               		move.b %d0,%d1
 1624 1266 0839 0002 		neg.b %d1
 1624      FFFF FEE0 
 1624      67F6 
 1625 1270 11FC 0000 		ext.w %d1
 1625      FEE0 
 1626 1276 7402      		move.w %d1,%a0
 1627 1278 41FA 0000 		move.l %a0,-(%sp)
 1628 127c 2608      		add.b %d0,%d0
 1629 127e 49FA F226 		ext.w %d0
 1630               		move.w %d0,%a0
 1631 1282 7001      		move.l %a0,-(%sp)
 1632 1284 B096      		lea (movePlayer:w,%pc),%a0
 1633 1286 6600 0108 		jsr (%a0)
 1634               		addq.l #8,%sp
 1635 128a 0839 0002 		rts
 1635      FFFF FEE0 
 1635      67F6 
 1637 129a 4296      		.align	2
 1638               		.globl	doJoystickNothing
 1640 129e 7800      	doJoystickNothing:
 1641               		pea 5.w
 1642 12a0 2052      		move.l (gTick:w,%pc),-(%sp)
 1643 12a2 2243      		lea (__modsi3:w,%pc),%a0
 1644 12a4 7E00      		jsr (%a0)
 1645 12a6 1E11      		addq.l #8,%sp
 1646 12a8 E14F      		tst.l %d0
 1647 12aa 4847      		jne .L109
 1648 12ac 4247      		lea (gSpaceshipSpeed:w,%pc),%a0
 1649 12ae 7000      		move.l (%a0),%d0
 1650 12b0 103A 0000 		moveq #2,%d1
 1651 12b4 4840      		cmp.l %d0,%d1
 1652 12b6 4240      		jge .L109
 1653 12b8 8E80      		subq.l #1,%d0
 1654 12ba 7000      		move.l %d0,(%a0)
 1655 12bc 103A 0000 	.L109:
 1656 12c0 E188      		move.l (gPlayerThrustRight:w,%pc),%a0
 1657 12c2 8087      		move.b #1,28(%a0)
 1658 12c4 7200      		move.l (NKClib_page:w,%pc),%d0
 1659 12c6 123A 0000 		move.b #1,6(%a0,%d0.l)
 1660 12ca 8081      		move.l (gPlayerThrustLeft:w,%pc),%a0
 1661 12cc B880      		move.b #1,28(%a0)
68K GAS  file.s 			page 35


 1662 12ce 6D00 00D8 		move.b #1,6(%a0,%d0.l)
 1663 12d2 42A7      		rts
 1665 12d6 123A 0000 		.align	2
 1666 12da E149      		.globl	waitForJoystickOrKeyboardFire
 1668 12de 4241      	waitForJoystickOrKeyboardFire:
 1669 12e0 7000      	.L115:
 1670 12e2 103A 0000 		move.b -416.w,%d0
 1671 12e6 4840      		move.b -414.w,%d1
 1672 12e8 4240      		move.b -304.w,%d1
 1673 12ea 8280      		cmp.b #-128,%d1
 1674 12ec 7000      		jhi .L111
 1675 12ee 103A 0000 		move.b -302.w,%d1
 1676 12f2 E188      	.L111:
 1677 12f4 8081      		move.b -304.w,%d1
 1678 12f6 7200      		cmp.b #-128,%d1
 1679 12f8 123A 0000 		jhi .L112
 1680 12fc 8280      		move.b -302.w,%d1
 1681 12fe 2F01      	.L113:
 1682 1300 487A 0000 		btst #4,%d0
 1683 1304 4868 0008 		jne .L115
 1684 1308 4878 01AE 		jra .L110
 1685 130c 4E94      	.L112:
 1686 130e 4FEF 0014 		cmp.b #-96,%d1
 1687 1312 7001      		jne .L113
 1688 1314 B082      	.L110:
 1689 1316 6672      		rts
 1691 1318 0839 0002 		.section	.rodata.str1.1,"aMS",@progbits,1
 1691      FFFF FEE0 
 1691      67F6 
 1692 1322 11FC 0000 	.LC0:
 1692      FEE0 
 1693               		.string	"text sta : $"
 1694 1328 0839 0002 	.LC1:
 1694      FFFF FEE0 
 1694      67F6 
 1695 1332 11FC 0011 		.string	"text end : $"
 1695      FEE6 
 1696 1338 B0AF 0038 	.LC2:
 1697 133c 660A      		.string	"text size:"
 1698 133e 4CDF 5CFC 	.LC3:
 1699 1342 4FEF 0018 		.string	"data sta : $"
 1700 1346 4E75      	.LC4:
 1701               		.string	"data end : $"
 1702 1348 7001      	.LC5:
 1703 134a 2F40 0038 		.string	"data size:"
 1704 134e 6000 FB08 	.LC6:
 1705               		.string	"bss sta : $"
 1706               	.LC7:
 1707 1352 0839 0002 		.string	"bss end : $"
 1707      FFFF FEE0 
 1707      67F6 
 1708 135c 11FC 0010 	.LC8:
 1708      FEC0 
 1709 1362 7001      		.string	"bss size:"
 1710 1364 2C80      		.text
 1711 1366 6000 FB0E 		.align	2
 1712               		.globl	initMemory2
68K GAS  file.s 			page 36


 1714 136e 6000 FE16 	initMemory2:
 1715               		subq.l #4,%sp
 1716               		movem.l #14392,-(%sp)
 1717 1372 0839 0002 		lea (_bss_end:w,%pc),%a0
 1717      FFFF FEE0 
 1717      67F6 
 1718 137c 11FC 0010 		lea (_bss_sta:w,%pc),%a3
 1718      FEC0 
 1719 1382 7001      		move.l %a0,%d2
 1720 1384 2C80      		move.l %a0,%d3
 1721 1386 6000 FE18 		sub.l %a3,%d3
 1722               		move.l %d3,%d0
 1723 138a 7401      		asr.l #2,%d0
 1724 138c 6000 FEF4 		move.l %d0,-(%sp)
 1725               		clr.l -(%sp)
 1726               		move.l %a3,-(%sp)
 1727 1390 0839 0002 		lea (memset:w,%pc),%a0
 1727      FFFF FEE0 
 1727      67F6 
 1728 139a 11FC 0010 		jsr (%a0)
 1728      FEC0 
 1729 13a0 7001      	#APP
 1730 13a2 2C80      	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1731 13a4 6000 FEF6 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1732               	| 0 "" 2
 1733 13a8 487A 0000 	#NO_APP
 1734 13ac 5448      		move.b #17,-282.w
 1735 13ae D0C5      		lea (_text_sta:w,%pc),%a0
 1736 13b0 3048      		lea (_text_end:w,%pc),%a4
 1737 13b2 2F08      		move.l %a4,%d4
 1738 13b4 306B 0002 		sub.l %a0,%d4
 1739 13b8 2F08      		pea 1.w
 1740 13ba 226F 0048 		move.l %a0,-(%sp)
 1741 13be 4E91      		pea (.LC0:w,%pc)
 1742 13c0 5284      		pea 16.w
 1743 13c2 5C45      		clr.l -(%sp)
 1744 13c4 4FEF 000C 		lea (DebugPrintPos:w,%pc),%a2
 1745 13c8 6000 FED6 		jsr (%a2)
 1746               		lea (32,%sp),%sp
 1747               		pea 1.w
 1748               		move.l %a4,-(%sp)
 1749               		pea (.LC1:w,%pc)
 1750               		pea 8.w
 1751 13cc 48E7 3C30 		clr.l -(%sp)
 1752 13d0 43FA 0000 		jsr (%a2)
 1753 13d4 7400      		clr.l -(%sp)
 1754 13d6 2449      		move.l %d4,-(%sp)
 1755 13d8 41FA 0000 		pea (.LC2:w,%pc)
 1756 13dc 2208      		clr.l -(%sp)
 1757 13de 2A08      		clr.l -(%sp)
 1758 13e0 4245      		jsr (%a2)
 1759 13e2 4845      		lea (_data_sta:w,%pc),%a0
 1760 13e4 E04D      		lea (_data_end:w,%pc),%a4
 1761 13e6 2808      		move.l %a4,%d4
 1762 13e8 4244      		sub.l %a0,%d4
 1763 13ea 4844      		lea (40,%sp),%sp
 1764 13ec 7000      		pea 1.w
68K GAS  file.s 			page 37


 1765 13ee 4600      		move.l %a0,-(%sp)
 1766 13f0 C880      		pea (.LC3:w,%pc)
 1767 13f2 2608      		pea 48.w
 1768 13f4 E08B      		clr.l -(%sp)
 1769 13f6 C680      		jsr (%a2)
 1770 13f8 C280      		pea 1.w
 1771               		move.l %a4,-(%sp)
 1772 13fa 4211      		pea (.LC4:w,%pc)
 1773 13fc 4229 0005 		pea 40.w
 1774 1400 4229 0006 		clr.l -(%sp)
 1775 1404 4229 0007 		jsr (%a2)
 1776 1408 4229 0008 		lea (36,%sp),%sp
 1777 140c 4229 0009 		clr.l (%sp)
 1778 1410 2042      		move.l %d4,-(%sp)
 1779 1412 D1C2      		pea (.LC5:w,%pc)
 1780 1414 D1C8      		pea 32.w
 1781 1416 2008      		clr.l -(%sp)
 1782 1418 D082      		jsr (%a2)
 1783 141a E788      		pea 1.w
 1784 141c 2040      		move.l %a3,-(%sp)
 1785 141e 91C2      		pea (.LC6:w,%pc)
 1786 1420 D1C8      		pea 80.w
 1787 1422 41F2 8800 		clr.l -(%sp)
 1788 1426 47E8 000A 		jsr (%a2)
 1789 142a 4213      		lea (40,%sp),%sp
 1790 142c 4228 000B 		pea 1.w
 1791 1430 47E8 000C 		move.l %d2,-(%sp)
 1792 1434 4213      		pea (.LC7:w,%pc)
 1793 1436 4228 000D 		pea 72.w
 1794 143a 47E8 003A 		clr.l -(%sp)
 1795 143e 4213      		jsr (%a2)
 1796 1440 4228 003B 		clr.l -(%sp)
 1797 1444 47E8 003E 		move.l %d3,-(%sp)
 1798 1448 4213      		pea (.LC8:w,%pc)
 1799 144a 4228 003F 		pea 64.w
 1800 144e 47E8 003C 		clr.l -(%sp)
 1801 1452 4213      		jsr (%a2)
 1802 1454 4228 003D 		lea (40,%sp),%sp
 1803 1458 47E8 0040 		moveq #55,%d0
 1804 145c 4213      		not.b %d0
 1805 145e 4228 0041 		clr.w %d1
 1806 1462 47E8 000E 	.L121:
 1807 1466 4213      	#APP
 1808 1468 4228 000F 	| 726 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1809 146c 47E8 0010 		1:addi #1, %d1
 1810 1470 4213      		btst.b #1, 0xFFFFFEE0
 1811 1472 4228 0011 		bne.s 1b
 1812 1476 4229 0017 		2:addi #1, %d1
 1813 147a 47E8 0018 		btst.b #1, 0xFFFFFEE0
 1814 147e 4213      		beq.s 2b
 1815 1480 4228 0019 		3:addi #1, %d1
 1816 1484 47E8 001A 		btst.b #1, 0xFFFFFEE0
 1817 1488 4213      		bne.s 3b
 1818 148a 4228 001B 		movel %d1, 24(%sp)
 1819 148e 4229 0015 		
 1820 1492 4229 001C 	| 0 "" 2
 1821 1496 47E8 0042 	#NO_APP
68K GAS  file.s 			page 38


 1822 149a 1685      		subq.l #1,%d0
 1823 149c 1144 0043 		jne .L121
 1824 14a0 1143 0044 		movem.l (%sp)+,#7196
 1825 14a4 1141 0045 		addq.l #4,%sp
 1826 14a8 41E8 0046 		rts
 1828 14ae 1144 0001 		.globl	__mulsi3
 1829 14b2 1143 0002 		.section	.rodata.str1.1
 1830 14b6 1141 0003 	.LC9:
 1831 14ba 5282      		.string	"Level"
 1832 14bc 43E9 004E 		.text
 1833 14c0 0C82 0000 		.align	2
 1833      0096 
 1834 14c6 6600 FF32 		.globl	drawStaticGraphics
 1836 14ce 1544 001E 	drawStaticGraphics:
 1837 14d2 1543 001F 		lea (-24,%sp),%sp
 1838 14d6 1541 0020 		movem.l #16186,-(%sp)
 1839 14da 1545 006F 		moveq #2,%d0
 1840 14de 1544 0070 		move.l %d0,56(%sp)
 1841 14e2 1543 0071 		lea (__divsi3:w,%pc),%a0
 1842 14e6 1541 0072 		move.l %a0,%d6
 1843 14ea 41FA 0000 		lea (CMDPRINT3:w,%pc),%a1
 1844 14ee 4290      		move.l %a1,60(%sp)
 1845 14f0 4CDF 0C3C 	.L135:
 1846 14f4 4E75      		lea (NKClib_page:w,%pc),%a6
 1847               		moveq #1,%d0
 1848               		cmp.l (%a6),%d0
 1849               		jne .L124
 1850               	#APP
 1851               	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1852 14f6 227A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1853 14fa 41FA 0000 	| 0 "" 2
 1854 14fe 7200      	#NO_APP
 1855 1500 7000      		move.b #64,-320.w
 1856               		clr.l (%a6)
 1857 1502 B289      	.L125:
 1858 1504 6D02      	#APP
 1859 1506 4E75      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1860               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1861 1508 0C10 0004 	| 0 "" 2
 1862 150c 6602      	#NO_APP
 1863 150e 5280      		move.b #5,-192.w
 1864               		lea (gRadarScreenPosY:w,%pc),%a2
 1865 1510 5281      		move.w 2(%a2),%d0
 1866 1512 41E8 004E 		subq.w #1,%d0
 1867 1516 60EA      	#APP
 1868               	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1869               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1870               	| 0 "" 2
 1871               	#NO_APP
 1872               		move.l #-270,%d5
 1873 1518 48E7 3E3A 		move.b #1,-270.w
 1874 151c 47FA 0000 	#APP
 1875 1520 2613      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1876 1522 45FA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1877 1526 7A00      	| 0 "" 2
 1878 1528 2C0A      	#NO_APP
 1879 152a 2803      		move.l #-272,%d4
68K GAS  file.s 			page 39


 1880 152c 5384      		move.b #0,-272.w
 1881 152e 4DFA 0000 	#APP
 1882 1532 49FA 0000 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1883               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1884 1536 BA84      	| 0 "" 2
 1885 1538 6C26      	#NO_APP
 1886 153a 5285      		move.l #-266,%d3
 1887 153c 4A12      		move.l %d3,%a0
 1888 153e 6662      		move.b %d0,(%a0)
 1889 1540 2005      		move.l (%a2),%d0
 1890 1542 6002      		subq.l #1,%d0
 1891               		move.l %d0,-(%sp)
 1892 1544 5280      		pea 512.w
 1893               		lea (GDP_DRAWTO:w,%pc),%a0
 1894 1546 2400      		move.l %a0,%d2
 1895 1548 D480      		jsr (%a0)
 1896 154a D482      		lea (gRadarScreenSizeY:w,%pc),%a4
 1897 154c D480      		move.w 2(%a2),%d1
 1898 154e E78A      		add.w 2(%a4),%d1
 1899 1550 9480      		lea (gRadarScreenPosX:w,%pc),%a3
 1900 1552 D482      		move.w 2(%a3),%d0
 1901 1554 2046      		subq.w #1,%d0
 1902 1556 4A30 2800 	#APP
 1903 155a 6628      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1904 155c B680      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1905 155e 6CE4      	| 0 "" 2
 1906               	#NO_APP
 1907 1560 41FA 0000 		move.l %d5,%a1
 1908 1564 4201      		move.b %d0,(%a1)
 1909 1566 7069      	#APP
 1910 1568 4600      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1911               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1912 156a 2240      	| 0 "" 2
 1913 156c 5389      	#NO_APP
 1914 156e 41E8 FFB2 		asr.w #8,%d0
 1915 1572 4A28 004E 		move.l %d4,%a0
 1916 1576 6730      		move.b %d0,(%a0)
 1917 1578 4A01      	#APP
 1918 157a 6702      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1919 157c 2683      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1920               	| 0 "" 2
 1921 157e 4CDF 5C7C 	#NO_APP
 1922 1582 4E75      		move.l %d3,%a1
 1923               		move.b %d1,(%a1)
 1924 1584 B680      		move.l (%a2),%d0
 1925 1586 6FD8      		add.l (%a4),%d0
 1926 1588 D486      		move.l %d0,-(%sp)
 1927 158a 4878 004E 		lea (gRadarScreenSizeX:w,%pc),%a0
 1928 158e 2F02      		move.l %a0,%d7
 1929 1590 2F0A      		move.l (%a3),%a0
 1930 1592 4E96      		move.l %d7,%a1
 1931 1594 4878 004E 		add.l (%a1),%a0
 1932 1598 42A7      		pea 1(%a0)
 1933 159a 2F02      		move.l %d2,%a0
 1934 159c 4E94      		jsr (%a0)
 1935 159e 4FEF 0018 		move.l (%a2),%d1
 1936               		move.w 2(%a3),%d0
68K GAS  file.s 			page 40


 1937 15a2 45EA 004E 		subq.w #1,%d0
 1938 15a6 608E      	#APP
 1939               	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1940 15a8 7201      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1941 15aa 2600      	| 0 "" 2
 1942 15ac 2009      	#NO_APP
 1943 15ae 60BA      		move.l %d5,%a1
 1944               		move.b %d0,(%a1)
 1945               	#APP
 1946               	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1947 0072 4552 524F 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1947      523A 204D 
 1947      4158 00
 1948               	| 0 "" 2
 1949               	#NO_APP
 1950               		asr.w #8,%d0
 1951               		move.l %d4,%a0
 1952               		move.b %d0,(%a0)
 1953 15b0 48E7 3F38 	#APP
 1954 15b4 246F 0028 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1955 15b8 2E2F 002C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1956 15bc 2C2F 0030 	| 0 "" 2
 1957 15c0 2A2F 0034 	#NO_APP
 1958 15c4 282F 0038 		move.l %d3,%a1
 1959 15c8 262F 003C 		move.b %d1,(%a1)
 1960 15cc 41FA 0000 		move.l (%a2),%d0
 1961 15d0 99CC      		add.l (%a4),%d0
 1962 15d2 2648      		move.l %d0,-(%sp)
 1963               		move.l (%a3),%d0
 1964 15d4 4A10      		subq.l #1,%d0
 1965 15d6 670C      		move.l %d0,-(%sp)
 1966 15d8 528C      		move.l %d2,%a0
 1967 15da 41E8 004E 		jsr (%a0)
 1968 15de B8FC 0096 		move.l (%a2),%d1
 1969 15e2 66F0      		move.w 2(%a3),%d0
 1970               		subq.w #2,%d0
 1971 15e4 41FA 0000 	#APP
 1972 15e8 B9D0      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1973 15ea 6D06      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1974 15ec 43EC 0001 	| 0 "" 2
 1975 15f0 2089      	#NO_APP
 1976               		move.l %d5,%a1
 1977 15f2 0C90 0000 		move.b %d0,(%a1)
 1977      0096 
 1978 15f8 661C      	#APP
 1979 15fa 4878 0002 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1980 15fe 42A7      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1981 1600 487A 0000 	| 0 "" 2
 1982 1604 4878 0064 	#NO_APP
 1983 1608 4878 00C8 		asr.w #8,%d0
 1984 160c 41FA EE98 		move.l %d4,%a0
 1985 1610 4E90      		move.b %d0,(%a0)
 1986 1612 4FEF 0014 	#APP
 1987               	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1988 1616 240C      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1989 1618 D48C      	| 0 "" 2
 1990 161a D482      	#NO_APP
68K GAS  file.s 			page 41


 1991 161c D48C      		move.l %d3,%a1
 1992 161e E78A      		move.b %d1,(%a1)
 1993 1620 948C      		move.l (%a2),%d0
 1994 1622 D482      		add.l (%a4),%d0
 1995 1624 49F3 2800 		move.l %d0,-(%sp)
 1996 1628 4878 004E 		move.l (%a3),%d0
 1997 162c 42A7      		subq.l #2,%d0
 1998 162e 2F0C      		move.l %d0,-(%sp)
 1999 1630 41FA 0000 		move.l %d2,%a0
 2000 1634 4E90      		jsr (%a0)
 2001 1636 300A      		move.l (%a2),%d1
 2002 1638 1780 2800 		move.w 2(%a3),%d0
 2003 163c 41EC 000A 		move.l %d7,%a1
 2004 1640 3007      		add.w 2(%a1),%d0
 2005 1642 E048      		addq.w #1,%d0
 2006 1644 1080      	#APP
 2007 1646 1947 000B 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2008 164a 41EC 000C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2009 164e 3006      	| 0 "" 2
 2010 1650 E048      	#NO_APP
 2011 1652 1080      		move.l %d5,%a0
 2012 1654 1946 000D 		move.b %d0,(%a0)
 2013 1658 2003      	#APP
 2014 165a 4240      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2015 165c 4840      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2016 165e E048      	| 0 "" 2
 2017 1660 1940 001D 	#NO_APP
 2018 1664 2003      		asr.w #8,%d0
 2019 1666 4240      		move.l %d4,%a1
 2020 1668 4840      		move.b %d0,(%a1)
 2021 166a 1940 001E 	#APP
 2022 166e 2003      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2023 1670 E088      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2024 1672 1940 001F 	| 0 "" 2
 2025 1676 1943 0020 	#NO_APP
 2026 167a 41EC 000E 		move.l %d3,%a0
 2027 167e 3005      		move.b %d1,(%a0)
 2028 1680 E048      		lea (32,%sp),%sp
 2029 1682 1080      		move.l (%a2),%d0
 2030 1684 1945 000F 		add.l (%a4),%d0
 2031 1688 41EC 0010 		move.l %d0,-(%sp)
 2032 168c 3004      		move.l (%a3),%a0
 2033 168e E048      		move.l %d7,%a1
 2034 1690 1080      		add.l (%a1),%a0
 2035 1692 1944 0011 		pea 1(%a0)
 2036 1696 17BA 0000 		move.l %d2,%a0
 2036      2801 
 2037 169c 17BA 0000 		jsr (%a0)
 2037      2802 
 2038 16a2 17BA 0000 		move.l (%a2),%d1
 2038      2803 
 2039 16a8 17BA 0000 		move.w 2(%a3),%d0
 2039      2804 
 2040 16ae 422C 0015 		move.l %d7,%a1
 2041 16b2 422C 0017 		add.w 2(%a1),%d0
 2042 16b6 41EC 0046 		addq.w #2,%d0
 2043 16ba 43FA 0000 	#APP
68K GAS  file.s 			page 42


 2044 16be 2009      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2045 16c0 2609      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2046 16c2 4243      	| 0 "" 2
 2047 16c4 4843      	#NO_APP
 2048 16c6 E04B      		move.l %d5,%a0
 2049 16c8 1083      		move.b %d0,(%a0)
 2050 16ca 2409      	#APP
 2051 16cc 4242      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2052 16ce 4842      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2053 16d0 7200      	| 0 "" 2
 2054 16d2 4601      	#NO_APP
 2055 16d4 C481      		asr.w #8,%d0
 2056 16d6 1942 0047 		move.l %d4,%a1
 2057 16da 2209      		move.b %d0,(%a1)
 2058 16dc E089      	#APP
 2059 16de 7800      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2060 16e0 4604      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2061 16e2 C284      	| 0 "" 2
 2062 16e4 1941 0048 	#NO_APP
 2063 16e8 C084      		move.l %d3,%a0
 2064 16ea 1940 0049 		move.b %d1,(%a0)
 2065 16ee 41EC 0042 		move.l (%a2),%d0
 2066 16f2 1083      		add.l (%a4),%d0
 2067 16f4 1942 0043 		move.l %d0,-(%sp)
 2068 16f8 1941 0044 		move.l (%a3),%a0
 2069 16fc 1940 0045 		move.l %d7,%a1
 2070 1700 197C 0001 		add.l (%a1),%a0
 2070      0007 
 2071 1706 197C 0001 		pea 2(%a0)
 2071      0006 
 2072 170c 197C 0001 		move.l %d2,%a0
 2072      0009 
 2073 1712 197C 0001 		jsr (%a0)
 2073      0008 
 2074 1718 4FEF 000C 	#APP
 2075 171c 200C      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2076 171e 4CDF 1CFC 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2077 1722 4E75      	| 0 "" 2
 2078               	#NO_APP
 2079               		move.b #1,-192.w
 2080               		move.l (%a3),%d1
 2081               		move.l %d1,-(%sp)
 2082               		lea (getRandomS:w,%pc),%a1
 2083 1724 48E7 3C30 		move.l %d1,72(%sp)
 2084 1728 202F 001C 		move.l %a1,68(%sp)
 2085 172c 7A3F      		jsr (%a1)
 2086 172e CA80      		asr.l #2,%d0
 2087 1730 2400      		lea (__mulsi3:w,%pc),%a0
 2088 1732 9485      		move.l %a0,60(%sp)
 2089 1734 45FA 0000 		move.l (%a4),-(%sp)
 2090 1738 47FA F13C 		move.l %d0,%a0
 2091 173c 4878 01F4 		pea 15(%a0)
 2092 1740 2F02      		move.l 68(%sp),%a0
 2093 1742 4E93      		jsr (%a0)
 2094 1744 508F      		addq.l #8,%sp
 2095 1746 E588      		pea 100.w
 2096 1748 2632 0800 		move.l %d0,-(%sp)
68K GAS  file.s 			page 43


 2097 174c 383A 0000 		move.l %d6,%a0
 2098 1750 48C4      		jsr (%a0)
 2099 1752 4878 01F4 		add.l (%a2),%d0
 2100 1756 2042      	#APP
 2101 1758 4868 0040 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2102 175c 4E93      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2103 175e 508F      	| 0 "" 2
 2104 1760 E588      	#NO_APP
 2105 1762 2203      		move.l 80(%sp),%d1
 2106 1764 92B2 0800 		move.l %d5,%a0
 2107 1768 2001      		move.b %d1,(%a0)
 2108 176a E9A8      	#APP
 2109 176c 4A80      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2110 176e 6C04      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2111 1770 723F      	| 0 "" 2
 2112 1772 D081      	#NO_APP
 2113               		asr.w #8,%d1
 2114 1774 EC80      		move.l %d4,%a0
 2115 1776 2F05      		move.b %d1,(%a0)
 2116 1778 2F00      	#APP
 2117 177a 41FA F124 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2118 177e 4E90      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2119 1780 508F      	| 0 "" 2
 2120 1782 E8A0      	#NO_APP
 2121 1784 9680      		move.l %d3,%a0
 2122 1786 2003      		move.b %d0,(%a0)
 2123 1788 4CDF 0C3C 	#APP
 2124 178c 4E75      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2125               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2126               	| 0 "" 2
 2127               	#NO_APP
 2128               		move.b #2,-192.w
 2129               		lea (28,%sp),%sp
 2130 178e 4FEF FFF4 		move.l #8000,%d3
 2131 1792 48E7 3F3A 		move.l 48(%sp),%a1
 2132 1796 203A 0000 		move.l %a1,%d4
 2133 179a 7201      		move.l 40(%sp),%d5
 2134 179c B280      	.L126:
 2135 179e 656A      		move.l %d3,-(%sp)
 2136 17a0 6600 00A6 		move.l %d4,%a1
 2137 17a4 70FF      		jsr (%a1)
 2138               		asr.l #2,%d0
 2139 17a6 223A 0000 		move.l (%a4),-(%sp)
 2140 17aa 207A 0000 		move.l %d0,%a0
 2141 17ae B1C1      		pea 15(%a0)
 2142 17b0 6F58      		move.l %d5,%a1
 2143 17b2 D2BA 0000 		jsr (%a1)
 2144 17b6 B288      		addq.l #8,%sp
 2145 17b8 6F50      		pea 100.w
 2146 17ba 42A7      		move.l %d0,-(%sp)
 2147 17bc 45FA 0000 		move.l %d6,%a0
 2148 17c0 C1EA 0002 		jsr (%a0)
 2149 17c4 1200      		addq.l #8,%sp
 2150 17c6 D200      		add.l (%a2),%d0
 2151 17c8 D001      		move.l %d0,-(%sp)
 2152 17ca 4880      		move.l %d7,%a1
 2153 17cc 3040      		move.l (%a1),-(%sp)
68K GAS  file.s 			page 44


 2154 17ce 2F08      		move.l %d3,%a0
 2155 17d0 41FA F24A 		pea -8000(%a0)
 2156 17d4 4E90      		move.l %d5,%a1
 2157 17d6 207A 0000 		jsr (%a1)
 2158 17da 117C 0001 		addq.l #8,%sp
 2158      001C 
 2159 17e0 203A 0000 		pea 4000.w
 2160 17e4 11BC 0001 		move.l %d0,-(%sp)
 2160      0806 
 2161 17ea 207A 0000 		move.l %d6,%a0
 2162 17ee 117C 0001 		jsr (%a0)
 2162      001C 
 2163 17f4 11BC 0001 		addq.l #8,%sp
 2163      0806 
 2164 17fa 2012      		add.l (%a3),%d0
 2165 17fc 508F      		move.l %d0,-(%sp)
 2166 17fe 41FA 0000 		move.l %d2,%a1
 2167 1802 B090      		jsr (%a1)
 2168 1804 6F04      		moveq #64,%d0
 2169 1806 5380      		add.l %d0,%d3
 2170 1808 2480      		lea (12,%sp),%sp
 2171               		cmp.l #12032,%d3
 2172 180a 47FA 0000 		jne .L126
 2173 180e 7400      	#APP
 2174 1810 244B      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2175 1812 43FA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2176 1816 2F49 0028 	| 0 "" 2
 2177 181a 49FA 0000 	#NO_APP
 2178 181e 4DFA 00F4 		move.b #1,-192.w
 2179 1822 2F4E 002C 	#APP
 2180 1826 41FA 0000 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2181 182a 2F48 0030 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2182 182e 43FA 0000 	| 0 "" 2
 2183 1832 2A09      	#NO_APP
 2184               		move.b #1,-288.w
 2185 1834 206F 0028 		move.w #2,%a0
 2186 1838 2C10      		lea (gNoOfLivesSpaceshipXPos:w,%pc),%a4
 2187 183a B486      		move.l %a4,%a3
 2188 183c 6D10      	.L129:
 2189 183e 4CDF 5CFC 		moveq #1,%d0
 2190 1842 4FEF 000C 		cmp.l (%a6),%d0
 2191 1846 4E75      		jne .L127
 2192               	#APP
 2193 1848 7001      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2194 184a 6000 FF5A 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2195               	| 0 "" 2
 2196 184e 102B 0015 	#NO_APP
 2197 1852 672C      		move.b #64,-320.w
 2198 1854 5300      		clr.l (%a6)
 2199 1856 1740 0015 	.L128:
 2200 185a 6624      		move.w 2(%a2),%d1
 2201 185c 2002      		addq.w #1,%d1
 2202 185e D082      		move.w 2(%a4),%d0
 2203 1860 D080      		add.w #-14,%d0
 2204 1862 D082      	#APP
 2205 1864 E788      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2206 1866 9082      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
68K GAS  file.s 			page 45


 2207 1868 D080      	| 0 "" 2
 2208 186a 41F2 0800 	#NO_APP
 2209 186e D1D4      		move.b %d0,-270.w
 2210 1870 4228 0008 	#APP
 2211 1874 177C 0001 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2211      0006 
 2212 187a 177C 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2212      0007 
 2213               	| 0 "" 2
 2214 1880 0C2B 0001 	#NO_APP
 2214      0017 
 2215 1886 666E      		asr.w #8,%d0
 2216 1888 2002      		move.b %d0,-272.w
 2217 188a D082      	#APP
 2218 188c 2200      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2219 188e D280      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2220 1890 D282      	| 0 "" 2
 2221 1892 E789      	#NO_APP
 2222 1894 9282      		move.w #-266,%a1
 2223 1896 D281      		move.b %d1,(%a1)
 2224 1898 41F2 1800 	#APP
 2225 189c 43E8 0018 	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2226 18a0 7200      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2227 18a2 1211      	| 0 "" 2
 2228 18a4 E189      	#NO_APP
 2229 18a6 8228 0019 		move.b #99,-282.w
 2230 18aa 5241      	#APP
 2231 18ac 3E01      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2232 18ae E04F      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2233 18b0 1287      	| 0 "" 2
 2234 18b2 1141 0019 	#NO_APP
 2235 18b6 41E8 001A 		move.b #10,-288.w
 2236 18ba 7E00      		move.w 2(%a2),%d0
 2237 18bc 1E10      		addq.w #8,%d0
 2238 18be E18F      	#APP
 2239 18c0 8E28 0001 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2240 18c4 BE41      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2241 18c6 6C2E      	| 0 "" 2
 2242 18c8 4211      	#NO_APP
 2243 18ca 4229 0001 		move.b #-46,-270.w
 2244 18ce 122B 001C 	#APP
 2245 18d2 5201      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2246 18d4 0C01 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2247 18d8 6200 0048 	| 0 "" 2
 2248 18dc 1741 001C 	#NO_APP
 2249               		move.b #1,-272.w
 2250 18e0 D080      	#APP
 2251 18e2 D082      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2252 18e4 E788      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2253 18e6 9082      	| 0 "" 2
 2254 18e8 D080      	#NO_APP
 2255 18ea 41F2 0800 		move.b %d0,(%a1)
 2256 18ee D1D4      	#APP
 2257 18f0 117C 0001 	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2257      0006 
 2258               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2259 18f6 1013      	| 0 "" 2
68K GAS  file.s 			page 46


 2260 18f8 5300      	#NO_APP
 2261 18fa 0C00 0006 		move.b #49,-282.w
 2262 18fe 6262      	#APP
 2263 1900 0280 0000 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2263      00FF 
 2264 1906 D080      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2265 1908 2C6F 002C 	| 0 "" 2
 2266 190c 3036 0800 	#NO_APP
 2267 1910 4EFB 0002 		move.b #10,-288.w
 2268               		moveq #1,%d0
 2269               		cmp.l %a0,%d0
 2270               		jne .L136
 2271 1914 0014      	#APP
 2272 1916 004E      	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2273 1918 0058      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2274 191a 012A      	| 0 "" 2
 2275 191c 0344      	#NO_APP
 2276 191e 009A      		move.b #17,-282.w
 2277 1920 0344      	#APP
 2278               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2279 1922 422B 001C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2280 1926 60B8      	| 0 "" 2
 2281               	#NO_APP
 2282 1928 2042      		move.b #0,-288.w
 2283 192a D1C2      		moveq #2,%d2
 2284 192c D1C8      		lea (gGameStats:w,%pc),%a0
 2285 192e 2008      		move.l %a0,%d3
 2286 1930 D082      		lea (DebugPrintPos:w,%pc),%a4
 2287 1932 E788      	.L134:
 2288 1934 2040      		moveq #1,%d0
 2289 1936 91C2      		cmp.l (%a6),%d0
 2290 1938 D1C8      		jne .L130
 2291 193a 41F2 8800 	#APP
 2292 193e 43E8 000A 	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2293 1942 12BA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2294 1946 117A 0000 	| 0 "" 2
 2294      000B 
 2295 194c 43E8 000C 	#NO_APP
 2296 1950 12BA 0000 		move.b #64,-320.w
 2297 1954 117A 0000 		clr.l (%a6)
 2297      000D 
 2298               	.L131:
 2299 195a D1D4      		clr.w %d5
 2300 195c 117C 0001 		moveq #0,%d4
 2300      0006 
 2301               	.L132:
 2302 1962 5282      		move.l (%a2),%a0
 2303 1964 47EB 004E 		move.l %d3,%a1
 2304 1968 6000 FECA 		moveq #0,%d7
 2305               		move.b (%a1),%d7
 2306 196c 2042      		lsl.w #8,%d7
 2307 196e D1C2      		swap %d7
 2308 1970 D1C8      		clr.w %d7
 2309 1972 2008      		moveq #0,%d0
 2310 1974 D082      		move.b (gGameStats+1:w,%pc),%d0
 2311 1976 E788      		swap %d0
 2312 1978 2040      		clr.w %d0
68K GAS  file.s 			page 47


 2313 197a 91C2      		or.l %d0,%d7
 2314 197c D1C8      		moveq #0,%d0
 2315 197e 41F2 8800 		move.b (gGameStats+2:w,%pc),%d0
 2316 1982 43E8 000A 		lsl.l #8,%d0
 2317 1986 7000      		or.l %d7,%d0
 2318 1988 1011      		moveq #0,%d1
 2319 198a E188      		move.b (gGameStats+3:w,%pc),%d1
 2320 198c 2200      		or.l %d1,%d0
 2321 198e 8228 000B 		cmp.l %d0,%d4
 2322 1992 4DE8 000E 		jlt .L133
 2323 1996 7000      		clr.l -(%sp)
 2324 1998 1016      		moveq #0,%d1
 2325 199a E188      		move.b (gGameStats+4:w,%pc),%d1
 2326 199c 8028 000F 		lsl.w #8,%d1
 2327 19a0 D041      		swap %d1
 2328 19a2 3200      		clr.w %d1
 2329 19a4 E049      		moveq #0,%d0
 2330 19a6 1281      		move.b (gGameStats+5:w,%pc),%d0
 2331 19a8 1140 000B 		swap %d0
 2332 19ac 60AC      		clr.w %d0
 2333               		or.l %d0,%d1
 2334 19ae 2002      		moveq #0,%d0
 2335 19b0 D082      		move.b (gGameStats+6:w,%pc),%d0
 2336 19b2 2200      		lsl.l #8,%d0
 2337 19b4 D280      		or.l %d1,%d0
 2338 19b6 D282      		moveq #0,%d1
 2339 19b8 E789      		move.b (gGameStats+7:w,%pc),%d1
 2340 19ba 0C2B 0006 		or.l %d0,%d1
 2340      0035 
 2341 19c0 6646      		move.l %d1,-(%sp)
 2342 19c2 9282      		pea (.LC9:w,%pc)
 2343 19c4 D281      		pea 8(%a0)
 2344 19c6 41F2 1800 		pea 430.w
 2345 19ca 43E8 000A 		jsr (%a4)
 2346 19ce 3C3A 0000 		lea (20,%sp),%sp
 2347 19d2 DC7A 0000 		moveq #1,%d0
 2348 19d6 5A46      		cmp.l %d2,%d0
 2349 19d8 3206      		jne .L137
 2350 19da E049      	#APP
 2351 19dc 1281      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2352 19de 1146 000B 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2353 19e2 41E8 000C 	| 0 "" 2
 2354 19e6 223A 0000 	#NO_APP
 2355 19ea 5541      		move.b #0,-288.w
 2356 19ec 3C01      	#APP
 2357 19ee E04E      	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2358 19f0 1086      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2359 19f2 1141 0001 	| 0 "" 2
 2360               	#NO_APP
 2361 19f6 D080      		move.b #17,-282.w
 2362               		cmp.l 56(%sp),%d0
 2363 19f8 D082      		jne .L138
 2364 19fa E788      		movem.l (%sp)+,#23804
 2365 19fc 9082      		lea (24,%sp),%sp
 2366 19fe D080      		rts
 2367 1a00 41F2 0800 	.L138:
 2368 1a04 6000 FF54 		moveq #1,%d0
68K GAS  file.s 			page 48


 2369               		move.l %d0,56(%sp)
 2370 1a08 2041      		jra .L135
 2371 1a0a 91C2      	.L124:
 2372 1a0c D1C8      	#APP
 2373 1a0e 41F2 8800 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2374 1a12 43E8 000C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2375 1a16 7200      	| 0 "" 2
 2376 1a18 1211      	#NO_APP
 2377 1a1a E189      		move.b #16,-320.w
 2378 1a1c 2C01      		moveq #1,%d0
 2379 1a1e 8C28 000D 		move.l %d0,(%a6)
 2380 1a22 41E8 0010 		jra .L125
 2381 1a26 7200      	.L136:
 2382 1a28 1210      		move.w #1,%a0
 2383 1a2a E189      		jra .L129
 2384 1a2c 8228 0001 	.L127:
 2385 1a30 D246      	#APP
 2386 1a32 3C01      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2387 1a34 E04E      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2388 1a36 1286      	| 0 "" 2
 2389 1a38 1341 0001 	#NO_APP
 2390 1a3c 60B8      		move.b #16,-320.w
 2391               		moveq #1,%d0
 2392 1a3e 2045      		move.l %d0,(%a6)
 2393 1a40 2F10      		jra .L128
 2394 1a42 226F 0034 	.L137:
 2395 1a46 2F11      		moveq #1,%d2
 2396 1a48 41FA EE2C 		jra .L134
 2397 1a4c 4E90      	.L130:
 2398 1a4e 508F      	#APP
 2399 1a50 4A80      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2400 1a52 6600 00DC 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2401 1a56 4DFA E5CA 	| 0 "" 2
 2402 1a5a 280E      	#NO_APP
 2403 1a5c 4E96      		move.b #16,-320.w
 2404 1a5e 2F06      		moveq #1,%d0
 2405 1a60 2F00      		move.l %d0,(%a6)
 2406 1a62 41FA EE3C 		jra .L131
 2407 1a66 4E90      	.L133:
 2408 1a68 508F      		pea (SPRITE_SPACESHIP_RIGHT:w,%pc)
 2409 1a6a 41FA ED58 		addq.w #2,%a0
 2410 1a6e 2E08      		add.w %d5,%a0
 2411 1a70 4878 0064 		move.w %a0,%a0
 2412 1a74 2F00      		move.l %a0,-(%sp)
 2413 1a76 4E90      		move.w 2(%a3),%a0
 2414 1a78 508F      		move.l %a0,-(%sp)
 2415 1a7a 2C00      		move.l 72(%sp),%a1
 2416 1a7c 2C40      		jsr (%a1)
 2417 1a7e DDC0      		addq.l #1,%d4
 2418 1a80 200E      		addq.w #6,%d5
 2419 1a82 D08E      		lea (12,%sp),%sp
 2420 1a84 D086      		jra .L132
 2422 1a88 9086      		.align	2
 2423 1a8a D080      		.globl	initObj
 2425 1a92 6600 009C 	initObj:
 2426 1a96 2244      		movem.l #15408,-(%sp)
 2427 1a98 4E91      		lea (listDynDefender:w,%pc),%a1
68K GAS  file.s 			page 49


 2428 1a9a 2200      		moveq #0,%d2
 2429 1a9c D280      		move.l %a1,%a2
 2430 1a9e D281      		lea (emptyList:w,%pc),%a0
 2431 1aa0 D081      		move.l %a0,%d1
 2432 1aa2 E788      		move.l %a0,%d5
 2433 1aa4 4878 0064 		clr.w %d5
 2434 1aa8 2F00      		swap %d5
 2435 1aaa 2047      		lsr.w #8,%d5
 2436 1aac 4E90      		move.l %a0,%d4
 2437 1aae 508F      		clr.w %d4
 2438 1ab0 76EC      		swap %d4
 2439 1ab2 D680      		moveq #0,%d0
 2440 1ab4 2244      		not.b %d0
 2441 1ab6 4E91      		and.l %d0,%d4
 2442 1ab8 2240      		move.l %a0,%d3
 2443 1aba D3C0      		lsr.l #8,%d3
 2444 1abc D3C9      		and.l %d0,%d3
 2445 1abe D089      		and.l %d0,%d1
 2446 1ac0 D080      	.L141:
 2447 1ac2 D080      		clr.b (%a1)
 2448 1ac4 4878 0064 		clr.b 5(%a1)
 2449 1ac8 2F00      		clr.b 6(%a1)
 2450 1aca 2047      		clr.b 7(%a1)
 2451 1acc 4E90      		clr.b 8(%a1)
 2452 1ace 508F      		clr.b 9(%a1)
 2453 1ad0 72F6      		move.l %d2,%a0
 2454 1ad2 D081      		add.l %d2,%a0
 2455 1ad4 4A83      		add.l %a0,%a0
 2456 1ad6 6602      		move.l %a0,%d0
 2457 1ad8 7601      		add.l %d2,%d0
 2458               		lsl.l #3,%d0
 2459 1ada 4A80      		move.l %d0,%a0
 2460 1adc 6602      		sub.l %d2,%a0
 2461 1ade 70FF      		add.l %a0,%a0
 2462               		lea (%a2,%a0.l),%a0
 2463 1ae0 487A 0000 		lea (10,%a0),%a3
 2464 1ae4 3040      		clr.b (%a3)
 2465 1ae6 2F08      		clr.b 11(%a0)
 2466 1ae8 3243      		lea (12,%a0),%a3
 2467 1aea 2F09      		clr.b (%a3)
 2468 1aec 200E      		clr.b 13(%a0)
 2469 1aee D08E      		lea (58,%a0),%a3
 2470 1af0 D086      		clr.b (%a3)
 2471 1af2 E788      		clr.b 59(%a0)
 2472 1af4 2040      		lea (62,%a0),%a3
 2473 1af6 91C6      		clr.b (%a3)
 2474 1af8 D1C8      		clr.b 63(%a0)
 2475 1afa 41F2 8800 		lea (60,%a0),%a3
 2476 1afe 43E8 000C 		clr.b (%a3)
 2477 1b02 7000      		clr.b 61(%a0)
 2478 1b04 1011      		lea (64,%a0),%a3
 2479 1b06 E188      		clr.b (%a3)
 2480 1b08 8028 000D 		clr.b 65(%a0)
 2481 1b0c 3C40      		lea (14,%a0),%a3
 2482 1b0e 2F0E      		clr.b (%a3)
 2483 1b10 41E8 000A 		clr.b 15(%a0)
 2484 1b14 7000      		lea (16,%a0),%a3
68K GAS  file.s 			page 50


 2485 1b16 1010      		clr.b (%a3)
 2486 1b18 E188      		clr.b 17(%a0)
 2487 1b1a 8028 0001 		clr.b 23(%a1)
 2488 1b1e 3040      		lea (24,%a0),%a3
 2489 1b20 2F08      		clr.b (%a3)
 2490 1b22 4878 0007 		clr.b 25(%a0)
 2491 1b26 41FA FA88 		lea (26,%a0),%a3
 2492 1b2a 4E90      		clr.b (%a3)
 2493 1b2c 4FEF 0018 		clr.b 27(%a0)
 2494               		clr.b 21(%a1)
 2495 1b30 2C02      		clr.b 28(%a1)
 2496 1b32 DC82      		lea (66,%a0),%a3
 2497 1b34 2006      		move.b %d5,(%a3)
 2498 1b36 D086      		move.b %d4,67(%a0)
 2499 1b38 D082      		move.b %d3,68(%a0)
 2500 1b3a E788      		move.b %d1,69(%a0)
 2501 1b3c 2040      		lea (70,%a0),%a0
 2502 1b3e 91C2      		move.b %d5,(%a0)
 2503 1b40 D1C8      		move.b %d4,1(%a0)
 2504 1b42 41F2 8800 		move.b %d3,2(%a0)
 2505 1b46 4DE8 000A 		move.b %d1,3(%a0)
 2506 1b4a 7000      		addq.l #1,%d2
 2507 1b4c 1016      		lea (78,%a1),%a1
 2508 1b4e E188      		cmp.l #150,%d2
 2509 1b50 802E 0001 		jne .L141
 2510 1b54 48C0      		move.b %d5,29(%a2)
 2511 1b56 4A2B 0035 		move.b %d4,30(%a2)
 2512 1b5a 6754      		move.b %d3,31(%a2)
 2513 1b5c 43E8 000E 		move.b %d1,32(%a2)
 2514 1b60 7200      		move.b %d5,111(%a2)
 2515 1b62 1211      		move.b %d4,112(%a2)
 2516 1b64 E189      		move.b %d3,113(%a2)
 2517 1b66 8228 000F 		move.b %d1,114(%a2)
 2518 1b6a D041      		lea (gNoOfDynObj:w,%pc),%a0
 2519 1b6c 3200      		clr.l (%a0)
 2520 1b6e E049      		movem.l (%sp)+,#3132
 2521 1b70 1C81      		rts
 2523 1b76 43E8 000C 		.align	2
 2524 1b7a 7000      		.globl	getNoOfEnemies
 2526 1b7e E188      	getNoOfEnemies:
 2527 1b80 2200      		move.l (gNoOfDynObj:w,%pc),%a1
 2528 1b82 8228 000D 		lea (listDynDefender:w,%pc),%a0
 2529 1b86 4DE8 0010 		moveq #0,%d1
 2530 1b8a 7000      		moveq #0,%d0
 2531 1b8c 1016      	.L144:
 2532 1b8e E188      		cmp.l %a1,%d1
 2533 1b90 8028 0011 		jlt .L146
 2534 1b94 D041      		rts
 2535 1b96 3200      	.L146:
 2536 1b98 E049      		cmp.b #4,(%a0)
 2537 1b9a 1281      		jne .L145
 2538 1b9c 1140 000D 		addq.l #1,%d0
 2539 1ba0 D1D4      	.L145:
 2540 1ba2 117C 0001 		addq.l #1,%d1
 2540      0006 
 2541               		lea (78,%a0),%a0
 2542 1ba8 2006      		jra .L144
68K GAS  file.s 			page 51


 2544 1bac 6000 FE4A 		.align	2
 2545               		.globl	consolidateDynObj
 2547 1bb4 2210      	consolidateDynObj:
 2548 1bb6 D2BA 0000 		movem.l #15930,-(%sp)
 2549 1bba 43FA E466 		lea (gNoOfDynObj:w,%pc),%a3
 2550 1bbe 2E09      		move.l (%a3),%d3
 2551 1bc0 B081      		lea (listDynDefender:w,%pc),%a2
 2552 1bc2 6C64      		moveq #0,%d5
 2553 1bc4 4E91      		move.l %a2,%d6
 2554 1bc6 725F      		move.l %d3,%d4
 2555 1bc8 B280      		subq.l #1,%d4
 2556 1bca 6C16      		lea (memcpy:w,%pc),%a6
 2557 1bcc 7000      		lea (memset:w,%pc),%a4
 2558 1bce 1016      	.L148:
 2559 1bd0 E188      		cmp.l %d4,%d5
 2560 1bd2 802E 0001 		jge .L153
 2561 1bd6 5440      		addq.l #1,%d5
 2562               		tst.b (%a2)
 2563 1bd8 3200      		jne .L150
 2564 1bda E049      		move.l %d5,%d0
 2565 1bdc 1C81      		jra .L149
 2566 1bde 1D40 0001 	.L152:
 2567               		addq.l #1,%d0
 2568 1be2 2006      	.L149:
 2569 1be4 D086      		move.l %d0,%d2
 2570 1be6 D082      		add.l %d0,%d2
 2571 1be8 E788      		add.l %d2,%d2
 2572 1bea 9082      		add.l %d0,%d2
 2573 1bec D080      		lsl.l #3,%d2
 2574 1bee 4DF2 080C 		sub.l %d0,%d2
 2575 1bf2 7000      		add.l %d2,%d2
 2576 1bf4 1016      		move.l %d6,%a0
 2577 1bf6 E188      		tst.b (%a0,%d2.l)
 2578 1bf8 802E 0001 		jne .L151
 2579 1bfc 3240      		cmp.l %d0,%d3
 2580 1bfe 41FA 0000 		jge .L152
 2581 1c02 B3D0      	.L153:
 2582 1c04 6C38      		lea (listDynDefender+11700:w,%pc),%a0
 2583 1c06 2047      		clr.b %d1
 2584 1c08 4E90      		moveq #105,%d0
 2585 1c0a 725F      		not.b %d0
 2586 1c0c B280      	.L155:
 2587 1c0e 6C98      		move.l %d0,%a1
 2588 1c10 7000      		subq.l #1,%a1
 2589 1c12 1016      		lea (-78,%a0),%a0
 2590 1c14 E188      		tst.b 78(%a0)
 2591 1c16 802E 0001 		jeq .L158
 2592 1c1a 5440      		tst.b %d1
 2593               		jeq .L147
 2594 1c1c 3200      		move.l %d3,(%a3)
 2595 1c1e E049      	.L147:
 2596 1c20 1C81      		movem.l (%sp)+,#23676
 2597 1c22 1D40 0001 		rts
 2598 1c26 6080      	.L151:
 2599               		cmp.l %d0,%d3
 2600 1c28 4E91      		jle .L153
 2601 1c2a 725F      		add.l %d6,%d2
68K GAS  file.s 			page 52


 2602 1c2c B280      		pea 78.w
 2603 1c2e 6CB2      		move.l %d2,-(%sp)
 2604 1c30 7000      		move.l %a2,-(%sp)
 2605 1c32 1016      		jsr (%a6)
 2606 1c34 E188      		pea 78.w
 2607 1c36 802E 0001 		clr.l -(%sp)
 2608 1c3a 5540      		move.l %d2,-(%sp)
 2609 1c3c 609A      		jsr (%a4)
 2610               		lea (24,%sp),%sp
 2611 1c3e 2047      	.L150:
 2612 1c40 4E90      		lea (78,%a2),%a2
 2613 1c42 725F      		jra .L148
 2614 1c44 B280      	.L158:
 2615 1c46 6C00 FF60 		moveq #1,%d1
 2616 1c4a 7000      		move.l %d0,%d3
 2617 1c4c 1016      		move.l %a1,%d0
 2618 1c4e E188      		jra .L155
 2620 1c54 5540      		.section	.rodata.str1.1
 2621 1c56 60C4      	.LC10:
 2622               		.string	"ERROR: MAX"
 2623 1c58 2042      		.text
 2624 1c5a D1C2      		.align	2
 2625 1c5c D1C8      		.globl	addDynObj
 2627 1c60 D082      	addDynObj:
 2628 1c62 E788      		movem.l #16184,-(%sp)
 2629 1c64 2040      		move.l 40(%sp),%a2
 2630 1c66 91C2      		move.l 44(%sp),%d7
 2631 1c68 D1C8      		move.l 48(%sp),%d6
 2632 1c6a 41F2 8800 		move.l 52(%sp),%d5
 2633 1c6e 43E8 000A 		move.l 56(%sp),%d4
 2634 1c72 7000      		move.l 60(%sp),%d3
 2635 1c74 1011      		lea (listDynDefender:w,%pc),%a0
 2636 1c76 E188      		sub.l %a4,%a4
 2637 1c78 2200      		move.l %a0,%a3
 2638 1c7a 8228 000B 	.L164:
 2639 1c7e 7C0E      		tst.b (%a0)
 2640 1c80 4DF0 6800 		jeq .L163
 2641 1c84 7000      		addq.l #1,%a4
 2642 1c86 1016      		lea (78,%a0),%a0
 2643 1c88 E188      		cmp.w #150,%a4
 2644 1c8a 802E 0001 		jne .L164
 2645 1c8e D041      	.L163:
 2646 1c90 3200      		lea (gNoOfDynObj:w,%pc),%a0
 2647 1c92 E049      		cmp.l (%a0),%a4
 2648 1c94 1281      		jlt .L165
 2649 1c96 1140 000B 		lea (1,%a4),%a1
 2650 1c9a 43E8 000C 		move.l %a1,(%a0)
 2651 1c9e 7000      	.L165:
 2652 1ca0 1011      		cmp.l #150,(%a0)
 2653 1ca2 E188      		jne .L166
 2654 1ca4 2200      		pea 2.w
 2655 1ca6 8228 000D 		clr.l -(%sp)
 2656 1caa 7C10      		pea (.LC10:w,%pc)
 2657 1cac 4DF0 6800 		pea 100.w
 2658 1cb0 7000      		pea 200.w
 2659 1cb2 1016      		lea (DebugPrintPos:w,%pc),%a0
 2660 1cb4 E188      		jsr (%a0)
68K GAS  file.s 			page 53


 2661 1cb6 802E 0001 		lea (20,%sp),%sp
 2662 1cba D041      	.L166:
 2663 1cbc 3200      		move.l %a4,%d2
 2664 1cbe E049      		add.l %a4,%d2
 2665 1cc0 1281      		add.l %d2,%d2
 2666 1cc2 1140 000D 		add.l %a4,%d2
 2667 1cc6 6000 FC92 		lsl.l #3,%d2
 2668               		sub.l %a4,%d2
 2669               		add.l %d2,%d2
 2670               		lea (%a3,%d2.l),%a4
 2671               		pea 78.w
 2672               		clr.l -(%sp)
 2673 1cca 4FEF FFE4 		move.l %a4,-(%sp)
 2674 1cce 48E7 3F3A 		lea (memset:w,%pc),%a0
 2675 1cd2 47FA 0000 		jsr (%a0)
 2676 1cd6 7800      		move.w %a2,%d0
 2677 1cd8 244B      		move.b %d0,(%a3,%d2.l)
 2678 1cda 41FA 0000 		lea (10,%a4),%a0
 2679 1cde 2F48 0040 		move.w %d7,%d0
 2680 1ce2 43FA 0000 		lsr.w #8,%d0
 2681 1ce6 2F49 0034 		move.b %d0,(%a0)
 2682 1cea 49FA E378 		move.b %d7,11(%a4)
 2683 1cee 2F4C 0030 		lea (12,%a4),%a0
 2684 1cf2 41FA 0000 		move.w %d6,%d0
 2685 1cf6 2F48 0038 		lsr.w #8,%d0
 2686 1cfa 43FA E4BA 		move.b %d0,(%a0)
 2687 1cfe 2F49 003C 		move.b %d6,13(%a4)
 2688               		move.l %d3,%d0
 2689 1d02 226F 0040 		clr.w %d0
 2690 1d06 B891      		swap %d0
 2691 1d08 6D0A      		lsr.w #8,%d0
 2692 1d0a 4CDF 5CFC 		move.b %d0,29(%a4)
 2693 1d0e 4FEF 001C 		move.l %d3,%d0
 2694 1d12 4E75      		clr.w %d0
 2695               		swap %d0
 2696 1d14 1A13      		move.b %d0,30(%a4)
 2697 1d16 6700 01B8 		move.l %d3,%d0
 2698 1d1a 286F 0034 		lsr.l #8,%d0
 2699 1d1e 2C54      		move.b %d0,31(%a4)
 2700 1d20 2404      		move.b %d3,32(%a4)
 2701 1d22 D484      		lea (14,%a4),%a0
 2702 1d24 2602      		move.w %d5,%d0
 2703 1d26 D682      		lsr.w #8,%d0
 2704 1d28 D684      		move.b %d0,(%a0)
 2705 1d2a E78B      		move.b %d5,15(%a4)
 2706 1d2c 9684      		lea (16,%a4),%a0
 2707 1d2e 2203      		move.w %d4,%d0
 2708 1d30 D283      		lsr.w #8,%d0
 2709 1d32 49F2 1800 		move.b %d0,(%a0)
 2710 1d36 41F4 E800 		move.b %d4,17(%a4)
 2711 1d3a 0C28 0001 		move.b (gTick:w,%pc),1(%a3,%d2.l)
 2711      0008 
 2712 1d40 6600 018E 		move.b (gTick+1:w,%pc),2(%a3,%d2.l)
 2713 1d44 0C28 0001 		move.b (gTick+2:w,%pc),3(%a3,%d2.l)
 2713      0006 
 2714 1d4a 6600 0184 		move.b (gTick+3:w,%pc),4(%a3,%d2.l)
 2715 1d4e 7E0A      		clr.b 21(%a4)
68K GAS  file.s 			page 54


 2716 1d50 DE8C      		clr.b 23(%a4)
 2717 1d52 2047      		lea (70,%a4),%a0
 2718 1d54 7000      		lea (SPRITE_EMPTY:w,%pc),%a1
 2719 1d56 1010      		move.l %a1,%d0
 2720 1d58 E188      		move.l %a1,%d3
 2721 1d5a 8028 0001 		clr.w %d3
 2722 1d5e 3240      		swap %d3
 2723 1d60 2F49 0028 		lsr.w #8,%d3
 2724 1d64 0C05 0003 		move.b %d3,(%a0)
 2725 1d68 6700 01AC 		move.l %a1,%d2
 2726 1d6c 7000      		clr.w %d2
 2727 1d6e 102B 001C 		swap %d2
 2728 1d72 5E80      		moveq #0,%d1
 2729 1d74 D080      		not.b %d1
 2730 1d76 D080      		and.l %d1,%d2
 2731 1d78 D081      		move.b %d2,71(%a4)
 2732 1d7a 7200      		move.l %a1,%d1
 2733 1d7c 1232 0801 		lsr.l #8,%d1
 2734 1d80 E149      		moveq #0,%d4
 2735 1d82 4841      		not.b %d4
 2736 1d84 4241      		and.l %d4,%d1
 2737 1d86 7C00      		move.b %d1,72(%a4)
 2738 1d88 1C32 0802 		and.l %d4,%d0
 2739 1d8c 4846      		move.b %d0,73(%a4)
 2740 1d8e 4246      		lea (66,%a4),%a0
 2741 1d90 8C81      		move.b %d3,(%a0)
 2742 1d92 7200      		move.b %d2,67(%a4)
 2743 1d94 1232 0803 		move.b %d1,68(%a4)
 2744 1d98 E189      		move.b %d0,69(%a4)
 2745 1d9a 8286      		move.b #1,7(%a4)
 2746 1d9c 8232 0804 		move.b #1,6(%a4)
 2747 1da0 3009      		move.b #1,9(%a4)
 2748 1da2 48C0      		move.b #1,8(%a4)
 2749 1da4 0C05 0004 		lea (12,%sp),%sp
 2750 1da8 670A      		move.l %a4,%d0
 2751 1daa 5D05      		movem.l (%sp)+,#7420
 2752 1dac 0C05 0001 		rts
 2754               		.align	2
 2755 1db4 286F 0038 		.globl	getTerrainY
 2757 1dba 49E9 FFC5 	getTerrainY:
 2758 1dbe B08C      		movem.l #15408,-(%sp)
 2759 1dc0 6D00 009C 		move.l 28(%sp),%d0
 2760 1dc4 2609      		moveq #63,%d5
 2761 1dc6 0683 0000 		and.l %d0,%d5
 2761      023B 
 2762 1dcc B083      		move.l %d0,%d2
 2763 1dce 6E00 008E 		sub.l %d5,%d2
 2764 1dd2 2F01      		lea (gArray:w,%pc),%a2
 2765 1dd4 2602      		lea (__modsi3:w,%pc),%a3
 2766 1dd6 D682      		pea 500.w
 2767 1dd8 D684      		move.l %d2,-(%sp)
 2768 1dda E78B      		jsr (%a3)
 2769 1ddc 9684      		addq.l #8,%sp
 2770 1dde 2A03      		lsl.l #2,%d0
 2771 1de0 DA83      		move.l (%a2,%d0.l),%d3
 2772 1de2 DA8A      		move.w (FPMM:w,%pc),%d4
 2773 1de4 387C 000C 		ext.l %d4
68K GAS  file.s 			page 55


 2774 1de8 D9C5      		pea 500.w
 2775 1dea 7000      		move.l %d2,%a0
 2776 1dec 1014      		pea 64(%a0)
 2777 1dee E188      		jsr (%a3)
 2778 1df0 802C 0001 		addq.l #8,%sp
 2779 1df4 3040      		lsl.l #2,%d0
 2780 1df6 2F08      		move.l %d3,%d1
 2781 1df8 306F 0032 		sub.l (%a2,%d0.l),%d1
 2782 1dfc 90C9      		move.l %d1,%d0
 2783 1dfe 3048      		lsl.l %d4,%d0
 2784 1e00 2F08      		tst.l %d0
 2785 1e02 226F 0048 		jge .L169
 2786 1e06 4E91      		moveq #63,%d1
 2787 1e08 41F6 3800 		add.l %d1,%d0
 2788 1e0c 43E8 001D 	.L169:
 2789 1e10 2209      		asr.l #6,%d0
 2790 1e12 D289      		move.l %d5,-(%sp)
 2791 1e14 327C 000A 		move.l %d0,-(%sp)
 2792 1e18 D3C5      		lea (__mulsi3:w,%pc),%a0
 2793 1e1a 7000      		jsr (%a0)
 2794 1e1c 1011      		addq.l #8,%sp
 2795 1e1e E188      		asr.l %d4,%d0
 2796 1e20 8029 0001 		sub.l %d0,%d3
 2797 1e24 226F 0044 		move.l %d3,%d0
 2798 1e28 2F51 0038 		movem.l (%sp)+,#3132
 2799 1e2c 906F 003A 		rts
 2801 1e32 E04B      		.align	2
 2802               		.globl	doMovements
 2804 1e38 1580 1801 	doMovements:
 2805 1e3c 41E8 001F 		lea (-12,%sp),%sp
 2806 1e40 2608      		movem.l #16186,-(%sp)
 2807 1e42 D688      		move.l (gDirection:w,%pc),%d0
 2808 1e44 7000      		moveq #1,%d1
 2809 1e46 1014      		cmp.l %d0,%d1
 2810 1e48 E188      		jcs .L172
 2811 1e4a 802C 0001 		jne .L209
 2812 1e4e 2200      		moveq #-1,%d0
 2813 1e50 E089      	.L173:
 2814 1e52 1581 3800 		move.l (gLastMoveFrame:w,%pc),%d1
 2815 1e56 1580 3801 		move.l (gFrame:w,%pc),%a0
 2816 1e5a 4FEF 000C 		cmp.l %d1,%a0
 2817               		jle .L172
 2818 1e5e 200E      		add.l (gMaxSlideFrames:w,%pc),%d1
 2819 1e60 D08E      		cmp.l %a0,%d1
 2820 1e62 D080      		jle .L172
 2821 1e64 D482      		clr.l -(%sp)
 2822 1e66 D484      		lea (gSpaceshipSpeed:w,%pc),%a2
 2823 1e68 E78A      		muls.w 2(%a2),%d0
 2824 1e6a 9484      		move.b %d0,%d1
 2825 1e6c D482      		add.b %d0,%d1
 2826 1e6e D082      		add.b %d1,%d0
 2827 1e70 41F2 0842 		ext.w %d0
 2828 1e74 7000      		move.w %d0,%a0
 2829 1e76 102B 001C 		move.l %a0,-(%sp)
 2830 1e7a 5E80      		lea (movePlayer:w,%pc),%a0
 2831 1e7c D080      		jsr (%a0)
 2832 1e7e D080      		move.l (gPlayerThrustRight:w,%pc),%a0
68K GAS  file.s 			page 56


 2833 1e80 D082      		move.b #1,28(%a0)
 2834 1e82 7A00      		move.l (NKClib_page:w,%pc),%d0
 2835 1e84 1A32 0801 		move.b #1,6(%a0,%d0.l)
 2836 1e88 E14D      		move.l (gPlayerThrustLeft:w,%pc),%a0
 2837 1e8a 4845      		move.b #1,28(%a0)
 2838 1e8c 4245      		move.b #1,6(%a0,%d0.l)
 2839 1e8e 7200      		move.l (%a2),%d0
 2840 1e90 1232 0802 		addq.l #8,%sp
 2841 1e94 4841      		lea (gMinSpaceShipSpeed:w,%pc),%a0
 2842 1e96 4241      		cmp.l (%a0),%d0
 2843 1e98 8A81      		jle .L172
 2844 1e9a 7200      		subq.l #1,%d0
 2845 1e9c 1232 0803 		move.l %d0,(%a2)
 2846 1ea0 E189      	.L172:
 2847 1ea2 8285      		lea (listDynDefender:w,%pc),%a3
 2848 1ea4 8232 0804 		moveq #0,%d2
 2849 1ea8 2001      		move.l %a3,%a2
 2850 1eaa 4241      		lea (gNoOfDynObj:w,%pc),%a1
 2851 1eac 4841      		move.l %a1,40(%sp)
 2852 1eae E049      		lea (NKClib_page:w,%pc),%a4
 2853 1eb0 1081      		lea (.L186:w,%pc),%a6
 2854 1eb2 2200      		move.l %a6,44(%sp)
 2855 1eb4 4241      		lea (gFrame:w,%pc),%a0
 2856 1eb6 4841      		move.l %a0,48(%sp)
 2857 1eb8 1141 0001 		lea (gFireFrequencyFrame:w,%pc),%a1
 2858 1ebc 2200      		move.l %a1,%d5
 2859 1ebe E089      	.L175:
 2860 1ec0 1141 0002 		move.l 40(%sp),%a0
 2861 1ec4 1140 0003 		move.l (%a0),%d6
 2862 1ec8 41F2 2800 		cmp.l %d6,%d2
 2863 1ecc 4236 8806 		jlt .L208
 2864               		movem.l (%sp)+,#23804
 2865 1ed0 5284      		lea (12,%sp),%sp
 2866 1ed2 47EB 004E 		rts
 2867 1ed6 6000 FE2A 	.L209:
 2868               		moveq #1,%d0
 2869 1eda 2F01      		jra .L173
 2870 1edc 49EC 000C 	.L208:
 2871 1ee0 7200      		move.b 21(%a3),%d0
 2872 1ee2 1214      		jeq .L177
 2873 1ee4 E189      		subq.b #1,%d0
 2874 1ee6 822C 0001 		move.b %d0,21(%a3)
 2875 1eea 3041      		jne .L177
 2876 1eec 2F08      		move.l %d2,%d0
 2877 1eee 2F00      		add.l %d2,%d0
 2878 1ef0 226F 0048 		add.l %d0,%d0
 2879 1ef4 4E91      		add.l %d2,%d0
 2880 1ef6 41F6 3800 		lsl.l #3,%d0
 2881 1efa 43E8 001D 		sub.l %d2,%d0
 2882 1efe 2209      		add.l %d0,%d0
 2883 1f00 D289      		lea (%a2,%d0.l),%a0
 2884 1f02 2247      		add.l (%a4),%a0
 2885 1f04 7000      		clr.b 8(%a0)
 2886 1f06 1011      		move.b #1,6(%a3)
 2887 1f08 E188      		move.b #1,7(%a3)
 2888 1f0a 8029 0001 	.L177:
 2889 1f0e 2600      		cmp.b #1,23(%a3)
68K GAS  file.s 			page 57


 2890 1f10 E08B      		jne .L180
 2891 1f12 6000 FF20 		move.l %d2,%d0
 2892               		add.l %d2,%d0
 2893 1f16 0C2B 0001 		move.l %d0,%d1
 2893      0013 
 2894 1f1c 6600 01B0 		add.l %d0,%d1
 2895 1f20 76FF      		add.l %d2,%d1
 2896               		lsl.l #3,%d1
 2897 1f22 D482      		sub.l %d2,%d1
 2898 1f24 D484      		add.l %d1,%d1
 2899 1f26 E78A      		lea (%a2,%d1.l),%a0
 2900 1f28 9484      		lea (24,%a0),%a1
 2901 1f2a 2E02      		moveq #0,%d1
 2902 1f2c DE82      		move.b (%a1),%d1
 2903 1f2e DE8A      		lsl.l #8,%d1
 2904 1f30 3C7C 000C 		or.b 25(%a0),%d1
 2905 1f34 DDC7      		addq.w #1,%d1
 2906 1f36 7000      		move.w %d1,%d7
 2907 1f38 1016      		lsr.w #8,%d7
 2908 1f3a E188      		move.b %d7,(%a1)
 2909 1f3c 802E 0001 		move.b %d1,25(%a0)
 2910 1f40 48C0      		lea (26,%a0),%a0
 2911 1f42 3203      		moveq #0,%d7
 2912 1f44 E949      		move.b (%a0),%d7
 2913 1f46 3843      		lsl.l #8,%d7
 2914 1f48 98C1      		or.b 1(%a0),%d7
 2915 1f4a 320C      		cmp.w %d1,%d7
 2916 1f4c D26F 002A 		jge .L180
 2917               		clr.b (%a1)
 2918 1f50 0839 0002 		clr.b 1(%a1)
 2918      FFFF FEE0 
 2918      67F6 
 2919 1f5a 11C1 FEF2 		move.b 28(%a3),%d1
 2920               		addq.b #1,%d1
 2921 1f5e 0839 0002 		cmp.b #1,%d1
 2921      FFFF FEE0 
 2921      67F6 
 2922 1f68 E041      		jhi .L182
 2923 1f6a 11C1 FEF0 		move.b %d1,28(%a3)
 2924               	.L183:
 2925 1f6e 0839 0002 		add.l %d0,%d0
 2925      FFFF FEE0 
 2925      67F6 
 2926 1f78 11C0 FEF6 		add.l %d2,%d0
 2927               		lsl.l #3,%d0
 2928 1f7c 0839 0002 		sub.l %d2,%d0
 2928      FFFF FEE0 
 2928      67F6 
 2929 1f86 11FC 0001 		add.l %d0,%d0
 2929      FEE4 
 2930 1f8c 7000      		lea (%a2,%d0.l),%a0
 2931 1f8e 1016      		add.l (%a4),%a0
 2932 1f90 E188      		move.b #1,6(%a0)
 2933 1f92 802E 0001 	.L180:
 2934 1f96 3040      		move.b (%a3),%d0
 2935 1f98 2F08      		subq.b #1,%d0
 2936 1f9a 387C 000A 		cmp.b #6,%d0
68K GAS  file.s 			page 58


 2937 1f9e D9C7      		jhi .L184
 2938 1fa0 7000      		and.l #255,%d0
 2939 1fa2 1014      		add.l %d0,%d0
 2940 1fa4 E188      		move.l 44(%sp),%a6
 2941 1fa6 802C 0001 		move.w (%a6,%d0.l),%d0
 2942 1faa 2203      		jmp %pc@(2,%d0:w)
 2943 1fac E989      		.balignw 2,0x284c
 2944 1fae 9283      		.swbeg	&7
 2945 1fb0 48C0      	.L186:
 2946 1fb2 2241      		.word .L191-.L186
 2947 1fb4 4871 0800 		.word .L184-.L186
 2948 1fb8 206F 0038 		.word .L190-.L186
 2949 1fbc 4E90      		.word .L189-.L186
 2950               		.word .L185-.L186
 2951 1fbe 0839 0002 		.word .L187-.L186
 2951      FFFF FEE0 
 2951      67F6 
 2952 1fc8 11FC 0003 		.word .L185-.L186
 2952      FEE4 
 2953 1fce 7000      	.L182:
 2954 1fd0 1016      		clr.b 28(%a3)
 2955 1fd2 E188      		jra .L183
 2956 1fd4 802E 0001 	.L191:
 2957 1fd8 3240      		move.l %d2,%a0
 2958 1fda 2F09      		add.l %d2,%a0
 2959 1fdc 7000      		add.l %a0,%a0
 2960 1fde 1014      		move.l %a0,%d0
 2961 1fe0 E188      		add.l %d2,%d0
 2962 1fe2 802C 0001 		lsl.l #3,%d0
 2963 1fe6 2C03      		move.l %d0,%a0
 2964 1fe8 DC83      		sub.l %d2,%a0
 2965 1fea 2A06      		add.l %a0,%a0
 2966 1fec DA83      		lea (%a2,%a0.l),%a0
 2967 1fee 2205      		lea (10,%a0),%a1
 2968 1ff0 E989      		move.b (gXPosPlayer+2:w,%pc),(%a1)
 2969 1ff2 9285      		move.b (gXPosPlayer+3:w,%pc),11(%a0)
 2970 1ff4 48C0      		lea (12,%a0),%a1
 2971 1ff6 2041      		move.b (gYPosPlayer+2:w,%pc),(%a1)
 2972 1ff8 4870 0800 		move.b (gYPosPlayer+3:w,%pc),13(%a0)
 2973 1ffc 226F 0040 	.L212:
 2974 2000 4E91      		add.l (%a4),%a0
 2975               		move.b #1,6(%a0)
 2976 2002 0839 0002 	.L184:
 2976      FFFF FEE0 
 2976      67F6 
 2977 200c 11FC 0002 		addq.l #1,%d2
 2977      FEE4 
 2978 2012 7000      		lea (78,%a3),%a3
 2979 2014 1016      		jra .L175
 2980 2016 E188      	.L190:
 2981 2018 802E 0001 		move.l %d2,%a0
 2982 201c 3040      		add.l %d2,%a0
 2983 201e 2F08      		add.l %a0,%a0
 2984 2020 7000      		move.l %a0,%d0
 2985 2022 1014      		add.l %d2,%d0
 2986 2024 E188      		lsl.l #3,%d0
 2987 2026 802C 0001 		move.l %d0,%a0
68K GAS  file.s 			page 59


 2988 202a 2203      		sub.l %d2,%a0
 2989 202c ED89      		add.l %a0,%a0
 2990 202e D283      		lea (%a2,%a0.l),%a0
 2991 2030 48C0      		lea (10,%a0),%a1
 2992 2032 2241      		moveq #0,%d0
 2993 2034 4871 0800 		move.b (%a1),%d0
 2994 2038 206F 0048 		lsl.l #8,%d0
 2995 203c 4E90      		move.l %d0,%d1
 2996               		or.b 11(%a0),%d1
 2997 203e 0839 0002 		lea (14,%a0),%a6
 2997      FFFF FEE0 
 2997      67F6 
 2998 2048 11FC 0000 		moveq #0,%d0
 2998      FEE4 
 2999 204e 7000      		move.b (%a6),%d0
 3000 2050 1016      		lsl.l #8,%d0
 3001 2052 E188      		or.b 15(%a0),%d0
 3002 2054 802E 0001 		add.w %d1,%d0
 3003 2058 3240      		move.w %d0,%d1
 3004 205a 2F09      		lsr.w #8,%d1
 3005 205c 7000      		move.b %d1,(%a1)
 3006 205e 1014      		move.b %d0,11(%a0)
 3007 2060 E188      		jra .L212
 3008 2062 802C 0001 	.L187:
 3009 2066 DC86      		move.l %d2,%d0
 3010 2068 D686      		add.l %d2,%d0
 3011 206a 2C03      		move.l %d0,%d1
 3012 206c E98E      		add.l %d0,%d1
 3013 206e D686      		add.l %d2,%d1
 3014 2070 48C0      		lsl.l #3,%d1
 3015 2072 2043      		cmp.b #6,53(%a3)
 3016 2074 4870 0800 		jne .L192
 3017 2078 226F 0050 		sub.l %d2,%d1
 3018 207c 4E91      		add.l %d1,%d1
 3019 207e 206F 0054 		lea (%a2,%d1.l),%a0
 3020 2082 2250      		lea (10,%a0),%a1
 3021 2084 41F1 2800 		move.w (gXPosWorld+2:w,%pc),%d6
 3022 2088 721D      		add.w (gXPosPlayer+2:w,%pc),%d6
 3023 208a D288      		addq.w #5,%d6
 3024 208c D281      		move.w %d6,%d1
 3025 208e 7000      		lsr.w #8,%d1
 3026 2090 1014      		move.b %d1,(%a1)
 3027 2092 E188      		move.b %d6,11(%a0)
 3028 2094 802C 0001 		lea (12,%a0),%a0
 3029 2098 2400      		move.l (gYPosPlayer:w,%pc),%d1
 3030 209a E08A      		subq.w #2,%d1
 3031 209c 1582 1800 		move.w %d1,%d6
 3032 20a0 1580 1801 		lsr.w #8,%d6
 3033 20a4 41E8 001F 		move.b %d6,(%a0)
 3034 20a8 2408      		move.b %d1,1(%a0)
 3035 20aa D488      	.L193:
 3036 20ac 7000      		add.l %d0,%d0
 3037 20ae 1016      	.L213:
 3038 20b0 E188      		add.l %d2,%d0
 3039 20b2 802E 0001 		lsl.l #3,%d0
 3040 20b6 2200      		sub.l %d2,%d0
 3041 20b8 E089      		add.l %d0,%d0
68K GAS  file.s 			page 60


 3042 20ba 1581 2800 		lea (%a2,%d0.l),%a0
 3043 20be 1580 2801 		jra .L212
 3044 20c2 4231 7806 	.L192:
 3045 20c6 4FEF 0020 		move.l %d1,%a0
 3046 20ca 6000 FE04 		sub.l %d2,%a0
 3047               		add.l %a0,%a0
 3048 20ce 7601      		lea (%a2,%a0.l),%a0
 3049 20d0 6000 FE50 		lea (12,%a0),%a1
 3050               		moveq #0,%d1
 3051               		move.b (%a1),%d1
 3052               		lsl.l #8,%d1
 3053               		move.l %d1,%d6
 3054               		or.b 13(%a0),%d6
 3055 20d4 518F      		lea (16,%a0),%a0
 3056 20d6 48E7 3F3A 		moveq #0,%d1
 3057               		move.b (%a0),%d1
 3058 20da 0839 0002 		lsl.l #8,%d1
 3058      FFFF FEE0 
 3058      67F6 
 3059 20e4 11FC 0001 		or.b 1(%a0),%d1
 3059      FEE0 
 3060               		add.w %d6,%d1
 3061 20ea 0839 0002 		move.w %d1,%d6
 3061      FFFF FEE0 
 3061      67F6 
 3062 20f4 11FC 0061 		lsr.w #8,%d6
 3062      FEE6 
 3063 20fa 47FA 0000 		move.b %d6,(%a1)
 3064 20fe 7C00      		move.b %d1,1(%a1)
 3065 2100 244B      		jra .L193
 3066 2102 41FA 0000 	.L189:
 3067 2106 2F48 0028 		move.l %d5,%a0
 3068 210a 49FA 0000 		move.l (%a0),-(%sp)
 3069 210e 43FA DF54 		move.l 52(%sp),%a1
 3070 2112 2F49 002C 		move.l (%a1),-(%sp)
 3071 2116 4DFA 0000 		lea (__modsi3:w,%pc),%a0
 3072 211a 41FA 0000 		jsr (%a0)
 3073 211e 2A08      		addq.l #8,%sp
 3074               		tst.l %d0
 3075 2120 226F 0028 		jne .L195
 3076 2124 BC91      		lea (getRandom:w,%pc),%a6
 3077 2126 6D28      		move.l %a6,%d4
 3078               		jsr (%a6)
 3079 2128 0839 0002 		move.l %d6,-(%sp)
 3079      FFFF FEE0 
 3079      67F6 
 3080 2132 11FC 0011 		move.l %d0,-(%sp)
 3080      FEE6 
 3081               		lea (__mulsi3:w,%pc),%a0
 3082 2138 0839 0002 		jsr (%a0)
 3082      FFFF FEE0 
 3082      67F6 
 3083 2142 11FC 0000 		addq.l #8,%sp
 3083      FEE0 
 3084 2148 4CDF 5CFC 		lea (__divsi3:w,%pc),%a0
 3085 214c 508F      		move.l %a0,%d7
 3086 214e 4E75      		pea 100.w
68K GAS  file.s 			page 61


 3087               		move.l %d0,-(%sp)
 3088 2150 1213      		jsr (%a0)
 3089 2152 6700 01A0 		addq.l #8,%sp
 3090 2156 2054      		move.l %d0,%d6
 3091 2158 2406      		move.l %d0,%a6
 3092 215a D486      		add.l %d0,%a6
 3093 215c 2002      		move.l %a6,%d0
 3094 215e D082      		add.l %a6,%d0
 3095 2160 D086      		add.l %d6,%d0
 3096 2162 E788      		lsl.l #3,%d0
 3097 2164 9086      		sub.l %d6,%d0
 3098 2166 2240      		add.l %d0,%d0
 3099 2168 D3C0      		cmp.b #4,(%a2,%d0.l)
 3100 216a 43F2 9800 		jne .L195
 3101 216e 0C30 0001 		move.l %d4,%a1
 3101      9806 
 3102 2174 6600 0156 		jsr (%a1)
 3103 2178 0C01 0003 		move.l %d0,%d1
 3104 217c 6700 0224 		add.l %d0,%d1
 3105 2180 0C01 0004 		add.l %d1,%d1
 3106 2184 6700 00A0 		add.l %d1,%d0
 3107 2188 5D01      		lsl.l #3,%d0
 3108 218a 0C01 0001 		pea 100.w
 3109 218e 6300 0096 		move.l %d0,-(%sp)
 3110 2192 D1C0      		move.l %d7,%a0
 3111 2194 701F      		jsr (%a0)
 3112 2196 D088      		addq.l #8,%sp
 3113 2198 D080      		moveq #-20,%d3
 3114 219a 7200      		add.l %d0,%d3
 3115 219c 1232 0800 		move.l %d4,%a1
 3116 21a0 E189      		jsr (%a1)
 3117 21a2 8232 0801 		move.l %d0,%a1
 3118 21a6 48C1      		add.l %d0,%a1
 3119 21a8 41E8 001D 		add.l %a1,%a1
 3120 21ac D1C8      		add.l %a1,%d0
 3121 21ae 7000      		add.l %d0,%d0
 3122 21b0 1032 8800 		add.l %d0,%d0
 3123 21b4 E188      		pea 100.w
 3124 21b6 8032 8801 		move.l %d0,-(%sp)
 3125 21ba 0640 FFF2 		move.l %d7,%a0
 3126               		jsr (%a0)
 3127 21be 0839 0002 		addq.l #8,%sp
 3127      FFFF FEE0 
 3127      67F6 
 3128 21c8 11C0 FEF2 		moveq #-10,%d1
 3129               		add.l %d1,%d0
 3130 21cc 0839 0002 		tst.l %d3
 3130      FFFF FEE0 
 3130      67F6 
 3131 21d6 E040      		jne .L197
 3132 21d8 11C0 FEF0 		moveq #1,%d3
 3133               	.L197:
 3134 21dc 0839 0002 		tst.l %d0
 3134      FFFF FEE0 
 3134      67F6 
 3135 21e6 11C1 FEF6 		jne .L198
 3136               		moveq #-1,%d0
68K GAS  file.s 			page 62


 3137 21ea 0839 0002 	.L198:
 3137      FFFF FEE0 
 3137      67F6 
 3138 21f4 11FC 000A 		pea (SPRITE_FIRE:w,%pc)
 3138      FEE0 
 3139 21fa 2054      		move.w %d0,%a0
 3140 21fc 4A30 9808 		move.l %a0,-(%sp)
 3141 2200 6600 00CA 		move.w %d3,%a1
 3142 2204 B0FC 0000 		move.l %a1,-(%sp)
 3143 2208 57C0      		move.l %a6,%d0
 3144 220a 4880      		add.l %a6,%d0
 3145 220c 3040      		add.l %d6,%d0
 3146 220e 93C8      		lsl.l #3,%d0
 3147 2210 4A29 0008 		move.l %d0,%a0
 3148 2214 6600 00B6 		sub.l %d6,%a0
 3149               		add.l %a0,%a0
 3150 2218 4878 004E 		lea (%a2,%a0.l),%a0
 3151 221c 42A7      		lea (12,%a0),%a1
 3152 221e 2F0B      		moveq #0,%d0
 3153 2220 4E96      		move.b (%a1),%d0
 3154 2222 6000 0176 		lsl.l #8,%d0
 3155               		or.b 13(%a0),%d0
 3156 2226 2002      		move.w %d0,%a6
 3157 2228 D082      		move.l %a6,-(%sp)
 3158 222a D086      		lea (10,%a0),%a0
 3159 222c E788      		moveq #0,%d0
 3160 222e 9086      		move.b (%a0),%d0
 3161 2230 2800      		lsl.l #8,%d0
 3162 2232 D880      		or.b 1(%a0),%d0
 3163 2234 260A      		move.w %d0,%a0
 3164 2236 D684      		move.l %a0,-(%sp)
 3165 2238 4A30 3808 		pea 7.w
 3166 223c 6600 00C0 		lea (addDynObj:w,%pc),%a0
 3167 2240 B0FC 0000 		jsr (%a0)
 3168 2244 57C1      		lea (24,%sp),%sp
 3169 2246 4881      	.L195:
 3170 2248 48C1      		move.l %d2,%d6
 3171 224a 9681      		add.l %d2,%d6
 3172 224c 2243      		move.l %d6,%d0
 3173 224e 4A29 0008 		add.l %d6,%d0
 3174 2252 6600 00AA 		add.l %d2,%d0
 3175 2256 2208      		lsl.l #3,%d0
 3176 2258 D288      		move.l %d0,%a0
 3177 225a D281      		sub.l %d2,%a0
 3178 225c D284      		add.l %a0,%a0
 3179 225e 43F2 1842 		lea (%a2,%a0.l),%a0
 3180 2262 7E00      		lea (10,%a0),%a6
 3181 2264 1E11      		moveq #0,%d0
 3182 2266 E14F      		move.b (%a6),%d0
 3183 2268 4847      		lsl.l #8,%d0
 3184 226a 4247      		or.b 1(%a6),%d0
 3185 226c 7200      		ext.l %d0
 3186 226e 1229 0001 		tst.b 53(%a3)
 3187 2272 4841      		jeq .L199
 3188 2274 4241      		lea (14,%a0),%a1
 3189 2276 8E81      		moveq #0,%d1
 3190 2278 7200      		move.b (%a1),%d1
68K GAS  file.s 			page 63


 3191 227a 1229 0002 		lsl.l #8,%d1
 3192 227e E189      		or.b 15(%a0),%d1
 3193 2280 8287      		add.w %d1,%d0
 3194 2282 8229 0003 		move.w %d0,%d1
 3195 2286 2F01      		lsr.w #8,%d1
 3196 2288 D1C0      		move.b %d1,(%a6)
 3197 228a 43E8 001F 		move.b %d0,1(%a6)
 3198 228e 2209      		lea (12,%a0),%a1
 3199 2290 D289      		moveq #0,%d0
 3200 2292 7000      		move.b (%a1),%d0
 3201 2294 1032 1800 		lsl.l #8,%d0
 3202 2298 E188      		move.l %d0,%d1
 3203 229a 8032 1801 		or.b 13(%a0),%d1
 3204 229e 3240      		lea (16,%a0),%a6
 3205 22a0 2F09      		moveq #0,%d0
 3206 22a2 41E8 001D 		move.b (%a6),%d0
 3207 22a6 D1C8      		lsl.l #8,%d0
 3208 22a8 7000      		or.b 17(%a0),%d0
 3209 22aa 1032 8800 		add.w %d1,%d0
 3210 22ae E188      		move.w %d0,%d1
 3211 22b0 8032 8801 		lsr.w #8,%d1
 3212 22b4 3040      		move.b %d1,(%a1)
 3213 22b6 2F08      		move.b %d0,13(%a0)
 3214 22b8 41FA DEFC 		add.l (%a4),%a0
 3215 22bc 4E90      		move.b #1,6(%a0)
 3216 22be 4878 004E 	.L200:
 3217 22c2 42A7      		move.l %d6,%d0
 3218 22c4 2F0B      		add.l %d6,%d0
 3219 22c6 4E96      		jra .L213
 3220 22c8 4FEF 0018 	.L199:
 3221               		lea (gXPosPlayer:w,%pc),%a0
 3222 22cc 2254      		move.l (%a0),%d1
 3223 22ce D482      		add.l (gXPosWorld:w,%pc),%d1
 3224 22d0 D486      		lea (getRandom:w,%pc),%a1
 3225 22d2 E78A      		move.l %a1,%d7
 3226 22d4 2042      		cmp.l %d1,%d0
 3227 22d6 91C6      		jge .L201
 3228 22d8 D1C8      		jsr (%a1)
 3229 22da 41F2 8800 		moveq #95,%d1
 3230 22de 4A31 8808 		cmp.l %d0,%d1
 3231 22e2 6610      		jge .L203
 3232 22e4 B2FC 0000 		moveq #0,%d0
 3233 22e8 57C0      		move.b (%a6),%d0
 3234 22ea 4880      		lsl.l #8,%d0
 3235 22ec 3240      		or.b 1(%a6),%d0
 3236 22ee 91C9      		addq.w #2,%d0
 3237 22f0 4228 0008 	.L210:
 3238               		move.w %d0,%d1
 3239 22f4 5286      		lsr.w #8,%d1
 3240 22f6 47EB 004E 		move.b %d1,(%a6)
 3241 22fa 6000 FE24 		move.b %d0,1(%a6)
 3242               	.L203:
 3243 22fe 2245      		move.l %d6,%d0
 3244 2300 2611      		add.l %d6,%d0
 3245 2302 2002      		add.l %d2,%d0
 3246 2304 D082      		lsl.l #3,%d0
 3247 2306 D086      		sub.l %d2,%d0
68K GAS  file.s 			page 64


 3248 2308 E788      		add.l %d0,%d0
 3249 230a 9086      		lea 12(%a2,%d0.l),%a6
 3250 230c 2E00      		moveq #0,%d0
 3251 230e DE80      		move.b (%a6),%d0
 3252 2310 43F2 780A 		lsl.l #8,%d0
 3253 2314 7200      		or.b 1(%a6),%d0
 3254 2316 1211      		move.w %d0,%a1
 3255 2318 E189      		lea (gYPosPlayer:w,%pc),%a0
 3256 231a 8229 0001 		cmp.l (%a0),%a1
 3257 231e 3241      		jge .L205
 3258 2320 729D      		move.l %d7,%a0
 3259 2322 D283      		jsr (%a0)
 3260 2324 B3C1      		moveq #95,%d1
 3261 2326 6DA4      		cmp.l %d0,%d1
 3262 2328 0683 0000 		jge .L200
 3262      0263 
 3263 232e B689      		moveq #0,%d0
 3264 2330 6D9A      		move.b (%a6),%d0
 3265 2332 2208      		lsl.l #8,%d0
 3266 2334 D288      		or.b 1(%a6),%d0
 3267 2336 D281      		addq.w #2,%d0
 3268 2338 DE81      	.L211:
 3269 233a 43F2 7842 		move.w %d0,%d1
 3270 233e 7E00      		lsr.w #8,%d1
 3271 2340 1E11      		move.b %d1,(%a6)
 3272 2342 E14F      		move.b %d0,1(%a6)
 3273 2344 4847      		jra .L200
 3274 2346 4247      	.L201:
 3275 2348 7200      		jsr (%a1)
 3276 234a 1229 0001 		moveq #95,%d1
 3277 234e 4841      		cmp.l %d0,%d1
 3278 2350 4241      		jge .L203
 3279 2352 8E81      		moveq #0,%d0
 3280 2354 7200      		move.b (%a6),%d0
 3281 2356 1229 0002 		lsl.l #8,%d0
 3282 235a E189      		or.b 1(%a6),%d0
 3283 235c 8287      		subq.w #2,%d0
 3284 235e 8229 0003 		jra .L210
 3285 2362 2F01      	.L205:
 3286 2364 D1C0      		move.l %d7,%a0
 3287 2366 43E8 001F 		jsr (%a0)
 3288 236a 2209      		moveq #95,%d1
 3289 236c D289      		cmp.l %d0,%d1
 3290 236e 7000      		jge .L200
 3291 2370 1032 1800 		moveq #0,%d0
 3292 2374 E188      		move.b (%a6),%d0
 3293 2376 8032 1801 		lsl.l #8,%d0
 3294 237a 3240      		or.b 1(%a6),%d0
 3295 237c 2F09      		subq.w #2,%d0
 3296 237e 41E8 001D 		jra .L211
 3297 2382 D1C8      	.L185:
 3298 2384 7000      		move.l %d2,%a0
 3299 2386 1032 8800 		add.l %d2,%a0
 3300 238a E188      		add.l %a0,%a0
 3301 238c 8032 8801 		move.l %a0,%d0
 3302 2390 3040      		add.l %d2,%d0
 3303 2392 2F08      		lsl.l #3,%d0
68K GAS  file.s 			page 65


 3304 2394 41FA DE20 		move.l %d0,%a0
 3305 2398 4E90      		sub.l %d2,%a0
 3306               		add.l %a0,%a0
 3307 239a 4FEF 000C 		lea (%a2,%a0.l),%a0
 3308 239e 6000 FF2C 		lea (10,%a0),%a1
 3309               		moveq #0,%d0
 3310 23a2 0C2B 0001 		move.b (%a1),%d0
 3310      0013 
 3311 23a8 6600 00E4 		lsl.l #8,%d0
 3312 23ac 72FF      		move.l %d0,%d1
 3313               		or.b 11(%a0),%d1
 3314 23ae 2602      		moveq #14,%d6
 3315 23b0 D682      		lea (%a0,%d6.l),%a6
 3316 23b2 D686      		moveq #0,%d0
 3317 23b4 E78B      		move.b (%a6),%d0
 3318 23b6 9686      		lsl.l #8,%d0
 3319 23b8 D1C3      		or.b 1(%a6),%d0
 3320 23ba 43E8 001F 		add.w %d1,%d0
 3321 23be D3C9      		move.w %d0,%d1
 3322 23c0 7000      		lsr.w #8,%d1
 3323 23c2 1032 9800 		move.b %d1,(%a1)
 3324 23c6 E188      		move.b %d0,11(%a0)
 3325 23c8 8032 9801 		lea (12,%a0),%a1
 3326 23cc 48C0      		moveq #0,%d0
 3327 23ce 41E8 001D 		move.b (%a1),%d0
 3328 23d2 D1C8      		lsl.l #8,%d0
 3329 23d4 7E00      		move.l %d0,%d1
 3330 23d6 1E32 8800 		or.b 13(%a0),%d1
 3331 23da E18F      		moveq #16,%d6
 3332 23dc 2807      		lea (%a0,%d6.l),%a6
 3333 23de 8832 8801 		moveq #0,%d0
 3334 23e2 3E01      		move.b (%a6),%d0
 3335 23e4 E94F      		lsl.l #8,%d0
 3336 23e6 3241      		or.b 1(%a6),%d0
 3337 23e8 92C7      		add.w %d1,%d0
 3338 23ea 3E09      		move.w %d0,%d1
 3339 23ec DE44      		lsr.w #8,%d1
 3340               		move.b %d1,(%a1)
 3341 23ee 0839 0002 		move.b %d0,13(%a0)
 3341      FFFF FEE0 
 3341      67F6 
 3342 23f8 11C7 FEF2 		jra .L212
 3344 23fc 0839 0002 		.align	2
 3344      FFFF FEE0 
 3344      67F6 
 3345 2406 E047      		.globl	drawDynObj
 3347               	drawDynObj:
 3348 240c 0839 0002 		lea (-28,%sp),%sp
 3348      FFFF FEE0 
 3348      67F6 
 3349 2416 11C0 FEF6 		movem.l #16186,-(%sp)
 3350 241a 2814      		lea (listDynDefender:w,%pc),%a3
 3351 241c 2043      		moveq #0,%d4
 3352 241e D1C4      		move.l %a3,%a2
 3353 2420 43E8 001F 		lea (gNoOfDynObj:w,%pc),%a0
 3354 2424 2E09      		move.l %a0,64(%sp)
 3355 2426 DE89      		lea (NKClib_page:w,%pc),%a1
68K GAS  file.s 			page 66


 3356 2428 7000      		move.l %a1,52(%sp)
 3357 242a 1032 7800 		lea (GDP_DRAWTO:w,%pc),%a4
 3358 242e E188      		move.l %a4,48(%sp)
 3359 2430 8032 7801 		lea (gXPosWorld:w,%pc),%a0
 3360 2434 3240      		move.l %a0,56(%sp)
 3361 2436 2F09      		lea (CMDPRINT3:w,%pc),%a1
 3362 2438 41E8 001D 		move.l %a1,60(%sp)
 3363 243c D1C8      	.L215:
 3364 243e 7E00      		move.l 64(%sp),%a1
 3365 2440 1E32 8800 		cmp.l (%a1),%d4
 3366 2444 E18F      		jlt .L222
 3367 2446 8E32 8801 		movem.l (%sp)+,#23804
 3368 244a 2247      		lea (28,%sp),%sp
 3369 244c 2001      		rts
 3370 244e D081      	.L222:
 3371 2450 D081      		move.b (%a3),%d5
 3372 2452 2E00      		jeq .L216
 3373 2454 EB8F      		move.l 52(%sp),%a4
 3374 2456 2047      		move.l (%a4),%a6
 3375 2458 D1C0      		move.l %d4,%d2
 3376 245a D1C1      		add.l %d4,%d2
 3377 245c 3249      		move.l %d2,%d3
 3378 245e 4871 8800 		add.l %d2,%d3
 3379 2462 206F 0034 		add.l %d4,%d3
 3380 2466 4E90      		lsl.l #3,%d3
 3381 2468 D683      		sub.l %d4,%d3
 3382 246a 41F2 3800 		move.l %d3,%d1
 3383 246e 508F      		add.l %d3,%d1
 3384 2470 4A30 4808 		lea (%a2,%d1.l),%a4
 3385 2474 6600 FE56 		lea (%a4,%a6.l),%a0
 3386 2478 4A84      		cmp.b #1,8(%a0)
 3387 247a 57C0      		jne .L216
 3388 247c 4880      		cmp.b #1,6(%a0)
 3389 247e 3240      		jne .L216
 3390 2480 91C9      		moveq #10,%d7
 3391 2482 4A28 0008 		add.l %a4,%d7
 3392 2486 6600 FE44 		move.l %d7,%a0
 3393 248a 6000 FD8C 		moveq #0,%d0
 3394               		move.b (%a0),%d0
 3395 248e 7201      		lsl.l #8,%d0
 3396 2490 6000 FF1C 		or.b 1(%a0),%d0
 3397               		move.w %d0,%a1
 3398               		move.l %a1,40(%sp)
 3399               		cmp.b #3,%d5
 3400               		jeq .L217
 3401               		moveq #0,%d0
 3402 2494 2F0B      		move.b 28(%a3),%d0
 3403 2496 2F0A      		addq.l #7,%d0
 3404 2498 223A 0000 		add.l %d0,%d0
 3405 249c 347A 0000 		add.l %d0,%d0
 3406 24a0 327A 0000 		add.l %d1,%d0
 3407 24a4 41FA F10A 		moveq #0,%d1
 3408 24a8 47FA 0000 		move.b 1(%a2,%d0.l),%d1
 3409 24ac 4A93      		lsl.w #8,%d1
 3410 24ae 6622      		swap %d1
 3411 24b0 42A7      		clr.w %d1
 3412 24b2 42A7      		moveq #0,%d6
68K GAS  file.s 			page 67


 3413 24b4 3641      		move.b 2(%a2,%d0.l),%d6
 3414 24b6 2F0B      		swap %d6
 3415 24b8 2F0A      		clr.w %d6
 3416 24ba 2F09      		or.l %d1,%d6
 3417 24bc 4878 0003 		moveq #0,%d1
 3418 24c0 4E90      		move.b 3(%a2,%d0.l),%d1
 3419 24c2 2040      		lsl.l #8,%d1
 3420 24c4 4228 0013 		or.l %d6,%d1
 3421               		or.b 4(%a2,%d0.l),%d1
 3422 24c8 4FEF 0018 		move.w %a1,%d0
 3423 24cc 245F      		ext.l %d0
 3424 24ce 265F      		cmp.b #4,%d5
 3425 24d0 4E75      		jeq .L218
 3426               		subq.b #6,%d5
 3427 24d2 42A7      		cmp.b #1,%d5
 3428 24d4 42A7      		jhi .L219
 3429 24d6 4441      	.L218:
 3430 24d8 3641      		move.l 56(%sp),%a4
 3431 24da 2F0B      		move.l (%a4),%a1
 3432 24dc 2F0A      		lea (-59,%a1),%a4
 3433 24de 2F09      		cmp.l %a4,%d0
 3434 24e0 4878 0003 		jlt .L220
 3435 24e4 4E90      		move.l %a1,%d3
 3436 24e6 2040      		add.l #571,%d3
 3437 24e8 117C 0001 		cmp.l %d3,%d0
 3437      0013 
 3438 24ee 60D8      		jgt .L220
 3439               		move.l %d1,-(%sp)
 3440               		move.l %d2,%d3
 3441               		add.l %d2,%d3
 3442               		add.l %d4,%d3
 3443               		lsl.l #3,%d3
 3444 24f0 43FA FFA2 		sub.l %d4,%d3
 3445 24f4 4ED1      		move.l %d3,%d5
 3446               		add.l %d3,%d5
 3447               		add.l %a2,%d5
 3448               		move.w #12,%a4
 3449               		add.l %d5,%a4
 3450               		moveq #0,%d0
 3451 24f6 2F0A      		move.b (%a4),%d0
 3452 24f8 2F02      		lsl.l #8,%d0
 3453 24fa 1038 FE60 		or.b 1(%a4),%d0
 3454 24fe 1438 FE62 		move.w %d0,%a0
 3455 2502 E14A      		move.l %a0,-(%sp)
 3456 2504 0240 00FF 		move.w 50(%sp),%a0
 3457 2508 D440      		sub.w %a1,%a0
 3458 250a 1002      		move.w %a0,%a0
 3459 250c 0002 0010 		move.l %a0,-(%sp)
 3460 2510 41FA 0000 		move.l 72(%sp),%a1
 3461 2514 4290      		jsr (%a1)
 3462 2516 45FA 0000 		lea (%a6,%d3.l),%a0
 3463 251a 0C00 FFFF 		lea (29,%a0),%a1
 3464 251e 661C      		move.l %a1,%d1
 3465 2520 41FA 0000 		add.l %a1,%d1
 3466 2524 4290      		move.w #10,%a1
 3467 2526 41FA 0000 		add.l %d5,%a1
 3468 252a 20BA 0000 		moveq #0,%d0
68K GAS  file.s 			page 68


 3469 252e 7001      		move.b (%a1),%d0
 3470 2530 2480      		lsl.l #8,%d0
 3471 2532 43FA E752 		or.b 1(%a1),%d0
 3472 2536 241F      		move.l 68(%sp),%a1
 3473 2538 245F      		move.l (%a1),56(%sp)
 3474 253a 4ED1      		sub.w 58(%sp),%d0
 3475               		move.w %d0,%d3
 3476 253c 0800 0004 		lsr.w #8,%d3
 3477 2540 6676      	.L230:
 3478 2542 7001      		move.b %d3,(%a2,%d1.l)
 3479 2544 B092      		move.b %d0,1(%a2,%d1.l)
 3480 2546 6610      		lea (31,%a0),%a0
 3481 2548 41FA FF4A 		move.l %a0,%d3
 3482 254c 4E90      		add.l %a0,%d3
 3483 254e 41FA 0000 		moveq #0,%d0
 3484 2552 20BA 0000 		move.b (%a4),%d0
 3485 2556 4292      		lsl.l #8,%d0
 3486               		or.b 1(%a4),%d0
 3487 2558 41FA E670 		move.l %d0,%d1
 3488 255c 0C02 FFFE 		lsr.l #8,%d1
 3489 2560 6746      		move.b %d1,(%a2,%d3.l)
 3490 2562 41FA E648 		move.b %d0,1(%a2,%d3.l)
 3491 2566 0C02 FFFD 		lea (12,%sp),%sp
 3492 256a 673C      	.L220:
 3493 256c 41FA E610 		move.l %a6,%d0
 3494 2570 0C02 FFFB 		add.l %a6,%d0
 3495 2574 6732      		add.l %d0,%d0
 3496 2576 41FA E61C 		add.l %d2,%d2
 3497 257a 0C02 FFF7 		add.l %d4,%d2
 3498 257e 6728      		lsl.l #3,%d2
 3499 2580 41FA E66A 		sub.l %d4,%d2
 3500 2584 0C02 FFFA 		add.l %d2,%d2
 3501 2588 671E      		add.l %d2,%d0
 3502 258a 41FA E688 		lea 66(%a2,%d0.l),%a0
 3503 258e 0C02 FFF9 		moveq #0,%d0
 3504 2592 6714      		move.b 28(%a3),%d0
 3505 2594 41FA E6A2 		addq.l #7,%d0
 3506 2598 0C02 FFF6 		add.l %d0,%d0
 3507 259c 670A      		add.l %d0,%d0
 3508 259e 0C02 FFF5 		add.l %d2,%d0
 3509 25a2 660E      		moveq #0,%d5
 3510 25a4 41FA E6BA 		move.b 1(%a2,%d0.l),%d5
 3511               		lsl.w #8,%d5
 3512 25a8 4E90      		swap %d5
 3513 25aa 41FA 0000 		clr.w %d5
 3514 25ae 20BA 0000 		moveq #0,%d1
 3515               		move.b 2(%a2,%d0.l),%d1
 3516 25b2 241F      		swap %d1
 3517 25b4 245F      		clr.w %d1
 3518 25b6 4E75      		or.l %d1,%d5
 3519               		moveq #0,%d1
 3520 25b8 7001      		move.b 3(%a2,%d0.l),%d1
 3521 25ba 2480      		lsl.l #8,%d1
 3522 25bc 609A      		or.l %d5,%d1
 3523               		or.b 4(%a2,%d0.l),%d1
 3524               		move.l %d1,%d0
 3525               		clr.w %d1
68K GAS  file.s 			page 69


 3526 007d 2020 2000 		swap %d1
 3527               		lsr.w #8,%d1
 3528 0081 00        		move.b %d1,(%a0)
 3529               		move.l %d0,%d1
 3530               		clr.w %d1
 3531               		swap %d1
 3532               		move.b %d1,1(%a0)
 3533               		move.l %d0,%d1
 3534 25be 48E7 3030 		lsr.l #8,%d1
 3535 25c2 1638 FED0 		move.b %d1,2(%a0)
 3536 25c6 1038 FED2 		move.b %d0,3(%a0)
 3537 25ca 45FA 0000 		lea (%a2,%d2.l),%a0
 3538 25ce 7001      		clr.b 6(%a6,%a0.l)
 3539 25d0 B092      	.L216:
 3540 25d2 6600 00D8 		addq.l #1,%d4
 3541               		lea (78,%a3),%a3
 3542 25d6 0839 0002 		jra .L215
 3542      FFFF FEE0 
 3542      67F6 
 3543 25e0 11FC 0040 	.L219:
 3543      FEC0 
 3544 25e6 4292      		move.l %d1,-(%sp)
 3545               		lea (12,%a4),%a4
 3546 25e8 4878 0002 		moveq #0,%d1
 3547 25ec 42A7      		move.b (%a4),%d1
 3548 25ee 487A 0000 		lsl.l #8,%d1
 3549 25f2 4878 00C8 		or.b 1(%a4),%d1
 3550 25f6 4878 000A 		move.w %d1,%a0
 3551 25fa 47FA DEAA 		move.l %a0,-(%sp)
 3552 25fe 4E93      		move.l %d0,-(%sp)
 3553 2600 4FEF 0014 		move.l 72(%sp),%a1
 3554 2604 7001      		jsr (%a1)
 3555 2606 B092      		lea (%a6,%d3.l),%a0
 3556 2608 6600 00BA 		lea (29,%a0),%a1
 3557               		move.l %a1,%d1
 3558 260c 0839 0002 		add.l %a1,%d1
 3558      FFFF FEE0 
 3558      67F6 
 3559 2616 11FC 0040 		move.l %d7,%a1
 3559      FEC0 
 3560 261c 4292      		moveq #0,%d0
 3561               		move.b (%a1),%d0
 3562 261e 4878 0002 		lsl.l #8,%d0
 3563 2622 42A7      		or.b 1(%a1),%d0
 3564 2624 487A 0000 		move.l %d0,%d3
 3565 2628 4878 00C8 		lsr.l #8,%d3
 3566 262c 4878 000A 		jra .L230
 3567 2630 4E93      	.L217:
 3568 2632 4FEF 0014 		cmp.b #1,19(%a3)
 3569 2636 7001      		jne .L223
 3570 2638 B092      		moveq #-1,%d3
 3571 263a 6600 00A0 	.L221:
 3572               		add.l %d2,%d2
 3573 263e 0839 0002 		add.l %d4,%d2
 3573      FFFF FEE0 
 3573      67F6 
 3574 2648 11FC 0040 		lsl.l #3,%d2
68K GAS  file.s 			page 70


 3574      FEC0 
 3575 264e 4292      		sub.l %d4,%d2
 3576               		move.l %d2,%d7
 3577 2650 7400      		add.l %d2,%d7
 3578 2652 1403      		add.l %a2,%d7
 3579 2654 4878 0001 		move.w #12,%a6
 3580 2658 2F02      		add.l %d7,%a6
 3581 265a 487A 0000 		moveq #0,%d0
 3582 265e 4878 00C8 		move.b (%a6),%d0
 3583 2662 4878 000A 		lsl.l #8,%d0
 3584 2666 4E93      		or.b 1(%a6),%d0
 3585 2668 4FEF 0014 		ext.l %d0
 3586 266c 7001      		move.w %d3,%d1
 3587 266e B092      		lsl.w #4,%d1
 3588 2670 6600 0082 		move.w %d3,%a4
 3589               		sub.w %d1,%a4
 3590 2674 0839 0002 		move.w %a4,%d1
 3590      FFFF FEE0 
 3590      67F6 
 3591 267e 11FC 0040 		add.w 42(%sp),%d1
 3591      FEC0 
 3592 2684 4292      	#APP
 3593               	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3594 2686 4878 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3595 268a 2F02      	| 0 "" 2
 3596 268c 487A 0000 	#NO_APP
 3597 2690 4878 00C8 		move.b %d1,-270.w
 3598 2694 4878 000A 	#APP
 3599 2698 4E93      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3600 269a 4FEF 0014 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3601 269e 0C03 0070 	| 0 "" 2
 3602 26a2 6668      	#NO_APP
 3603               		asr.w #8,%d1
 3604 26a4 42A7      		move.b %d1,-272.w
 3605 26a6 41FA 0000 	#APP
 3606 26aa 4E90      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3607               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3608               	| 0 "" 2
 3609 26ac 0839 0002 	#NO_APP
 3609      FFFF FEE0 
 3609      67F6 
 3610 26b6 11FC 0010 		move.b %d0,-266.w
 3610      FEC0 
 3611 26bc 7001      	#APP
 3612 26be 2480      	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3613 26c0 6000 FF26 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3614               	| 0 "" 2
 3615               	#NO_APP
 3616 26c4 0839 0002 		move.b #1,-284.w
 3616      FFFF FEE0 
 3616      67F6 
 3617 26ce 11FC 0010 		moveq #0,%d0
 3617      FEC0 
 3618 26d4 7001      		move.b (%a6),%d0
 3619 26d6 2480      		lsl.l #8,%d0
 3620 26d8 6000 FF44 		or.b 1(%a6),%d0
 3621               		move.w %d0,%a0
68K GAS  file.s 			page 71


 3622               		move.l %a0,-(%sp)
 3623 26dc 0839 0002 		move.w #10,%a4
 3623      FFFF FEE0 
 3623      67F6 
 3624 26e6 11FC 0010 		add.l %d7,%a4
 3624      FEC0 
 3625 26ec 7001      		moveq #0,%d0
 3626 26ee 2480      		move.b (%a4),%d0
 3627 26f0 6000 FF5E 		lsl.l #8,%d0
 3628               		or.b 1(%a4),%d0
 3629               		move.l %d3,%d1
 3630 26f4 0839 0002 		lsl.l #4,%d1
 3630      FFFF FEE0 
 3630      67F6 
 3631 26fe 11FC 0010 		sub.l %d3,%d1
 3631      FEC0 
 3632 2704 7001      		ext.l %d0
 3633 2706 2480      		move.l %d1,%a1
 3634 2708 6000 FF7C 		pea (%a1,%d0.l)
 3635               		move.l 56(%sp),%a0
 3636 270c 0C03 FF9B 		jsr (%a0)
 3637 2710 6792      	#APP
 3638 2712 4A03      	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3639 2714 663C      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3640 2716 1438 FED0 	| 0 "" 2
 3641 271a 0C02 FF80 	#NO_APP
 3642 271e 6204      		move.b #3,-284.w
 3643 2720 1038 FED2 		moveq #0,%d0
 3644               		move.b (%a6),%d0
 3645 2724 0602 FF80 		lsl.l #8,%d0
 3646 2728 0C02 0064 		or.b 1(%a6),%d0
 3647 272c 6706      		move.w %d0,%a1
 3648 272e 0C02 FF84 		move.l %a1,-(%sp)
 3649 2732 6608      		moveq #0,%d0
 3650               		move.b (%a4),%d0
 3651 2734 41FA E476 		lsl.l #8,%d0
 3652 2738 4E90      		or.b 1(%a4),%d0
 3653 273a 7601      		move.l %d3,%d6
 3654               		add.l %d3,%d6
 3655 273c 0C02 0073 		move.l %d6,%d5
 3656 2740 664E      		add.l %d3,%d5
 3657 2742 45FA E486 		move.l %d5,%d1
 3658 2746 4E92      		lsl.l #4,%d1
 3659 2748 4E92      		sub.l %d5,%d1
 3660               		ext.l %d0
 3661 274a 41FA 0000 		move.l %d1,%a0
 3662 274e 20BA 0000 		pea (%a0,%d0.l)
 3663               		move.l 64(%sp),%a1
 3664 2752 4CDF 0C0C 		jsr (%a1)
 3665 2756 4E75      	#APP
 3666               	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3667 2758 0C02 0078 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3668 275c 6606      	| 0 "" 2
 3669 275e 41FA E434 	#NO_APP
 3670 2762 6036      		move.b #2,-284.w
 3671               		moveq #0,%d0
 3672 2764 0C02 0020 		move.b (%a6),%d0
68K GAS  file.s 			page 72


 3673 2768 6610      		lsl.l #8,%d0
 3674 276a 41FA FD28 		or.b 1(%a6),%d0
 3675 276e 4E90      		move.w %d0,%a0
 3676               		move.l %a0,-(%sp)
 3677 2770 43FA E514 		moveq #0,%d0
 3678 2774 4CDF 0C0C 		move.b (%a4),%d0
 3679 2778 4ED1      		lsl.l #8,%d0
 3680               		or.b 1(%a4),%d0
 3681 277a 0C02 0071 		move.l %d3,%d1
 3682 277e 660A      		lsl.l #6,%d1
 3683 2780 41FA 0000 		add.l %d3,%d1
 3684 2784 7005      		ext.l %d0
 3685 2786 2080      		move.l %d1,%a1
 3686 2788 60C0      		pea (%a1,%d0.l)
 3687               		move.l 72(%sp),%a0
 3688 278a 4A03      		jsr (%a0)
 3689 278c 67E2      	#APP
 3690 278e 60BA      	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3691               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3692 2790 0C02 0065 	| 0 "" 2
 3693 2794 66C2      	#NO_APP
 3694 2796 41FA E3E6 		move.b #0,-284.w
 3695               		moveq #0,%d0
 3696 279a 4E90      		move.b (%a6),%d0
 3697 279c 60AC      		lsl.l #8,%d0
 3698               		or.b 1(%a6),%d0
 3699               		move.w %d0,%a1
 3700               		move.l %a1,-(%sp)
 3701               		moveq #0,%d0
 3702               		move.b (%a4),%d0
 3703 279e 48E7 383A 		lsl.l #8,%d0
 3704 27a2 223A 0000 		or.b 1(%a4),%d0
 3705 27a6 41FA 0000 		add.l %d6,%d6
 3706 27aa D1FA 0000 		add.l %d6,%d3
 3707 27ae 7000      		move.l %d3,%d6
 3708               		lsl.l #4,%d6
 3709 27b0 41E8 004E 		add.l %d6,%d3
 3710 27b4 B081      		ext.l %d0
 3711 27b6 6D00 0102 		move.l %d3,%a0
 3712 27ba 7632      		pea (%a0,%d0.l)
 3713 27bc 47FA D864 		move.l 80(%sp),%a1
 3714 27c0 45FA E002 		jsr (%a1)
 3715 27c4 41FA 0000 		move.l 84(%sp),%a0
 3716 27c8 2408      		move.l (%a0),%a1
 3717 27ca 4DFA 0000 		lea (%a1,%d2.l),%a0
 3718 27ce 49FA EDE0 		moveq #29,%d1
 3719               		add.l %a0,%d1
 3720 27d2 4E93      		add.l %d1,%d1
 3721 27d4 2800      		moveq #0,%d0
 3722 27d6 4E93      		move.b (%a4),%d0
 3723 27d8 487A 0000 		lsl.l #8,%d0
 3724 27dc 2200      		or.b 1(%a4),%d0
 3725 27de D280      		move.l %d0,%d2
 3726 27e0 D281      		lsr.l #8,%d2
 3727 27e2 D081      		move.b %d2,(%a2,%d1.l)
 3728 27e4 D080      		move.b %d0,1(%a2,%d1.l)
 3729 27e6 4878 0064 		lea (31,%a0),%a0
68K GAS  file.s 			page 73


 3730 27ea 2F00      		move.l %a0,%d2
 3731 27ec 4E92      		add.l %a0,%d2
 3732 27ee 508F      		moveq #0,%d0
 3733 27f0 5B80      		move.b (%a6),%d0
 3734 27f2 3040      		lsl.l #8,%d0
 3735 27f4 2F08      		or.b 1(%a6),%d0
 3736 27f6 2004      		move.l %d0,%d1
 3737 27f8 D084      		lsr.l #8,%d1
 3738 27fa D080      		move.b %d1,(%a2,%d2.l)
 3739 27fc D084      		move.b %d0,1(%a2,%d2.l)
 3740 27fe D080      		clr.b 6(%a1,%d7.l)
 3741 2800 D080      		lea (32,%sp),%sp
 3742 2802 4878 0064 		jra .L216
 3743 2806 2F00      	.L223:
 3744 2808 4E92      		moveq #1,%d3
 3745 280a 508F      		jra .L221
 3747 280e D081      		.align	2
 3748 2810 3040      		.globl	clearDynObj
 3750 2814 2042      	clearDynObj:
 3751 2816 3068 0002 		subq.l #8,%sp
 3752 281a 2F08      		movem.l #16186,-(%sp)
 3753 281c 306E 0002 	#APP
 3754 2820 2F08      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3755 2822 4878 0005 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3756 2826 4E94      	| 0 "" 2
 3757 2828 2800      	#NO_APP
 3758 282a 4E93      		move.b #1,-288.w
 3759 282c 2200      	#APP
 3760 282e E989      	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3761 2830 9280      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3762 2832 2001      	| 0 "" 2
 3763 2834 D081      	#NO_APP
 3764 2836 4878 0064 		move.b #97,-282.w
 3765 283a 2F00      		lea (listDynDefender:w,%pc),%a3
 3766 283c 4E92      		moveq #0,%d6
 3767 283e 0600 000A 		move.l %a3,%a2
 3768 2842 2044      		lea (gNoOfDynObj:w,%pc),%a0
 3769 2844 1140 0015 		move.l %a0,40(%sp)
 3770 2848 5383      		lea (NKClib_page:w,%pc),%a4
 3771 284a 4FEF 0020 		lea (GDP_DRAWTO:w,%pc),%a1
 3772 284e 6682      		move.l %a1,44(%sp)
 3773 2850 41FA 0000 		lea (memset:w,%pc),%a6
 3774 2854 7028      		lea (gXPosWorld:w,%pc),%a0
 3775 2856 2080      		move.l %a0,%d5
 3776 2858 41FA 0000 	.L232:
 3777 285c 7203      		move.l 40(%sp),%a1
 3778 285e 2081      		cmp.l (%a1),%d6
 3779 2860 41FA 0000 		jlt .L243
 3780 2864 7000      	#APP
 3781 2866 1010      	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3782 2868 E148      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3783 286a 4840      	| 0 "" 2
 3784 286c 4240      	#NO_APP
 3785 286e 7200      		move.b #17,-282.w
 3786 2870 123A 0000 	#APP
 3787 2874 4841      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3788 2876 4241      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
68K GAS  file.s 			page 74


 3789 2878 8280      	| 0 "" 2
 3790 287a 7000      	#NO_APP
 3791 287c 103A 0000 		move.b #0,-288.w
 3792 2880 E188      		movem.l (%sp)+,#23804
 3793 2882 8280      		addq.l #8,%sp
 3794 2884 7000      		rts
 3795 2886 103A 0000 	.L243:
 3796 288a 8081      		move.b (%a3),%d1
 3797 288c 5380      		jeq .L234
 3798 288e 2200      		move.l (%a4),%a0
 3799 2890 4241      		move.l %d6,%d2
 3800 2892 4841      		add.l %d6,%d2
 3801 2894 E049      		move.l %d2,%d0
 3802 2896 1081      		add.l %d2,%d0
 3803 2898 2200      		add.l %d6,%d0
 3804 289a 4241      		lsl.l #3,%d0
 3805 289c 4841      		sub.l %d6,%d0
 3806 289e 1141 0001 		move.l %d0,%a1
 3807 28a2 2200      		add.l %d0,%a1
 3808 28a4 E089      		lea (%a2,%a1.l),%a1
 3809 28a6 1141 0002 		cmp.b #1,6(%a0,%a1.l)
 3810 28aa 1140 0003 		jne .L236
 3811 28ae 117C 0001 		cmp.b #3,%d1
 3811      0014 
 3812 28b4 4CDF 5C1C 		jeq .L237
 3813 28b8 4E75      		cmp.b #4,%d1
 3814               		jeq .L238
 3815 28ba 4228 FFBA 		subq.b #6,%d1
 3816 28be 117C 0001 		cmp.b #1,%d1
 3816      FFB8 
 3817 28c4 5280      		jls .L238
 3818 28c6 6000 FEE8 		add.l %d0,%a0
 3819               		moveq #31,%d0
 3820               		add.l %a0,%d0
 3821               		add.l %d0,%d0
 3822               		moveq #0,%d1
 3823               		move.b (%a2,%d0.l),%d1
 3824 28ca 48E7 3830 		lsl.l #8,%d1
 3825 28ce 243A 0000 		or.b 1(%a2,%d0.l),%d1
 3826 28d2 760E      		ext.l %d1
 3827 28d4 4603      		lea (29,%a0),%a0
 3828 28d6 96BA 0000 		add.l %a0,%a0
 3829 28da 247A 0000 		moveq #0,%d0
 3830 28de 43FA 0000 		move.b (%a2,%a0.l),%d0
 3831 28e2 7200      		lsl.l #8,%d0
 3832 28e4 2809      		or.b 1(%a2,%a0.l),%d0
 3833               		add.w #-14,%d0
 3834 28e6 B282      	#APP
 3835 28e8 6D06      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3836 28ea 4CDF 0C1C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3837 28ee 4E75      	| 0 "" 2
 3838               	#NO_APP
 3839 28f0 0C11 0005 		move.b %d0,-270.w
 3840 28f4 6642      	#APP
 3841 28f6 2041      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3842 28f8 D1C1      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3843 28fa D1C8      	| 0 "" 2
68K GAS  file.s 			page 75


 3844 28fc 2008      	#NO_APP
 3845 28fe D081      		asr.w #8,%d0
 3846 2900 E788      		move.b %d0,-272.w
 3847 2902 2040      	#APP
 3848 2904 91C1      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3849 2906 D1C8      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3850 2908 D1C4      	| 0 "" 2
 3851 290a 47E8 000A 	#NO_APP
 3852 290e 7000      		move.b %d1,-266.w
 3853 2910 1013      	#APP
 3854 2912 E188      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3855 2914 8028 000B 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3856 2918 5340      	| 0 "" 2
 3857 291a 0C40 01FE 	#NO_APP
 3858 291e 6214      		move.b #10,-288.w
 3859 2920 41E8 000C 		move.l (%a4),%a0
 3860 2924 7000      		tst.b 8(%a0,%a1.l)
 3861 2926 1010      		jne .L236
 3862 2928 E188      		cmp.w #0,%a0
 3863 292a 8028 0001 		seq %d0
 3864 292e 3040      		ext.w %d0
 3865 2930 B688      		move.w %d0,%a0
 3866 2932 6E04      		sub.l %a0,%a1
 3867               		tst.b 8(%a1)
 3868 2934 4231 A808 		jne .L236
 3869               	.L248:
 3870 2938 5281      		pea 78.w
 3871 293a 43E9 004E 		clr.l -(%sp)
 3872 293e 60A6      		move.l %a3,-(%sp)
 3873               		jsr (%a6)
 3874               		jra .L249
 3875               	.L238:
 3876               		move.l %d2,%d0
 3877               		add.l %d2,%d0
 3878 2940 4FEF FFD8 		add.l %d6,%d0
 3879 2944 48E7 3F3A 		lsl.l #3,%d0
 3880 2948 49FA 0000 		sub.l %d6,%d0
 3881 294c 244C      		move.l %d0,%d4
 3882 294e 7400      		add.l %d0,%d4
 3883 2950 41FA 0000 		move.l %a2,%d3
 3884 2954 2F48 0040 		add.l %d4,%d3
 3885 2958 264C      		tst.b 8(%a0,%d3.l)
 3886 295a 4DFA 0000 		jne .L240
 3887 295e 43FA E060 		cmp.w #0,%a0
 3888 2962 2F49 0032 		seq %d1
 3889               		ext.w %d1
 3890 2966 206F 0040 		ext.l %d1
 3891 296a B490      		sub.l %d1,%d3
 3892 296c 6D0A      		move.l %d3,%a1
 3893               		tst.b 8(%a1)
 3894 296e 4CDF 5CFC 		jne .L240
 3895 2972 4FEF 0028 		move.l %a0,%d1
 3896 2976 4E75      		add.l %a0,%d1
 3897               		add.l %d1,%d1
 3898 2978 1012      		add.l %d4,%d1
 3899 297a 0C00 0007 		lea 66(%a2,%d1.l),%a1
 3900 297e 6600 00B4 		moveq #0,%d7
68K GAS  file.s 			page 76


 3901 2982 2002      		move.b (%a1),%d7
 3902 2984 D082      		lsl.w #8,%d7
 3903 2986 2200      		swap %d7
 3904 2988 D280      		clr.w %d7
 3905 298a D282      		moveq #0,%d1
 3906 298c E789      		move.b 1(%a1),%d1
 3907 298e 9282      		swap %d1
 3908 2990 D281      		clr.w %d1
 3909 2992 43F3 1800 		or.l %d1,%d7
 3910 2996 41E9 000C 		moveq #0,%d1
 3911 299a 7600      		move.b 2(%a1),%d1
 3912 299c 1610      		lsl.l #8,%d1
 3913 299e E18B      		or.l %d7,%d1
 3914 29a0 8629 000D 		or.b 3(%a1),%d1
 3915 29a4 3043      		move.l %d1,-(%sp)
 3916 29a6 3208      		add.l %d0,%a0
 3917 29a8 7609      		lea (31,%a0),%a1
 3918 29aa 4603      		move.l %a1,%d1
 3919 29ac 96BA 0000 		add.l %a1,%d1
 3920 29b0 B688      		moveq #0,%d0
 3921 29b2 6F1E      		move.b (%a2,%d1.l),%d0
 3922 29b4 0C41 0014 		lsl.l #8,%d0
 3923 29b8 6F18      		or.b 1(%a2,%d1.l),%d0
 3924 29ba 43E9 000A 		move.w %d0,%a1
 3925 29be 7200      		move.l %a1,-(%sp)
 3926 29c0 1211      		lea (29,%a0),%a0
 3927 29c2 E189      		add.l %a0,%a0
 3928 29c4 8229 0001 		moveq #0,%d0
 3929 29c8 0641 E0BF 		move.b (%a2,%a0.l),%d0
 3930 29cc 0C41 0F9E 		lsl.l #8,%d0
 3931 29d0 631A      		or.b 1(%a2,%a0.l),%d0
 3932               		move.w %d0,%a0
 3933 29d2 D080      		move.l %a0,-(%sp)
 3934 29d4 D082      		lea (CMDPRINT3:w,%pc),%a0
 3935 29d6 E788      		jsr (%a0)
 3936 29d8 9082      		pea 78.w
 3937 29da D080      		clr.l -(%sp)
 3938 29dc 41F4 0800 		move.l %a3,-(%sp)
 3939 29e0 D1FA 0000 		jsr (%a6)
 3940 29e4 4228 0008 		lea (24,%sp),%sp
 3941 29e8 6000 00A8 	.L236:
 3942               		move.l (%a4),%a1
 3943 29ec 2F0A      		add.l %d2,%d2
 3944 29ee 7200      		add.l %d6,%d2
 3945 29f0 123A 0000 		lsl.l #3,%d2
 3946 29f4 E189      		move.l %d2,%a0
 3947 29f6 7000      		sub.l %d6,%a0
 3948 29f8 103A 0000 		add.l %a0,%a0
 3949 29fc 8081      		lea (%a2,%a0.l),%a0
 3950 29fe 3040      		tst.b 8(%a1,%a0.l)
 3951 2a00 2F08      		jne .L234
 3952 2a02 7200      		cmp.w #0,%a1
 3953 2a04 123A 0000 		seq %d0
 3954 2a08 E189      		ext.w %d0
 3955 2a0a 7000      		move.w %d0,%a1
 3956 2a0c 103A 0000 		sub.l %a1,%a0
 3957 2a10 8081      		clr.b 8(%a0)
68K GAS  file.s 			page 77


 3958 2a12 3040      	.L234:
 3959 2a14 D1D6      		addq.l #1,%d6
 3960 2a16 2F08      		lea (78,%a3),%a3
 3961 2a18 226F 003E 		jra .L232
 3962 2a1c 4E91      	.L240:
 3963 2a1e 4FEF 000C 		move.l %d5,%a1
 3964 2a22 4A80      		move.l (%a1),%d3
 3965 2a24 676C      		move.l %d2,%d0
 3966 2a26 43FA FD76 		add.l %d2,%d0
 3967 2a2a 4CDF 5CFC 		add.l %d6,%d0
 3968 2a2e 4FEF 0028 		lsl.l #3,%d0
 3969 2a32 4ED1      		sub.l %d6,%d0
 3970               		move.l %d0,%d7
 3971 2a34 0C00 0005 		add.l %d0,%d7
 3972 2a38 6600 00D0 		lea 10(%a2,%d7.l),%a1
 3973 2a3c 2002      		moveq #0,%d1
 3974 2a3e D082      		move.b (%a1),%d1
 3975 2a40 2200      		lsl.l #8,%d1
 3976 2a42 D280      		or.b 1(%a1),%d1
 3977 2a44 D282      		move.w %d1,%a1
 3978 2a46 E789      		moveq #-99,%d1
 3979 2a48 2041      		add.l %d3,%d1
 3980 2a4a 91C2      		cmp.l %d1,%a1
 3981 2a4c D1C8      		jlt .L236
 3982 2a4e 41F3 8800 		add.l #611,%d3
 3983 2a52 43E8 000A 		cmp.l %a1,%d3
 3984 2a56 7200      		jlt .L236
 3985 2a58 1211      		move.l %a0,%d1
 3986 2a5a E189      		add.l %a0,%d1
 3987 2a5c 8228 000B 		add.l %d1,%d1
 3988 2a60 5341      		add.l %d1,%d7
 3989 2a62 0C41 01FE 		lea 66(%a2,%d7.l),%a1
 3990 2a66 6200 FF6A 		moveq #0,%d7
 3991 2a6a 41E8 000C 		move.b (%a1),%d7
 3992 2a6e 7200      		lsl.w #8,%d7
 3993 2a70 1210      		swap %d7
 3994 2a72 E189      		clr.w %d7
 3995 2a74 8228 0001 		moveq #0,%d1
 3996 2a78 3041      		move.b 1(%a1),%d1
 3997 2a7a 3208      		swap %d1
 3998 2a7c 327C 00E7 		clr.w %d1
 3999 2a80 93FA 0000 		or.l %d1,%d7
 4000 2a84 B3C8      		moveq #0,%d1
 4001 2a86 6F00 FF4A 		move.b 2(%a1),%d1
 4002 2a8a 0C41 0014 		lsl.l #8,%d1
 4003 2a8e 6F00 FF42 		or.l %d7,%d1
 4004               		or.b 3(%a1),%d1
 4005 2a92 1012      		move.l %d1,-(%sp)
 4006 2a94 226F 0040 		add.l %d0,%a0
 4007 2a98 2F51 003C 		lea (31,%a0),%a1
 4008 2a9c 0C00 0001 		move.l %a1,%d1
 4009 2aa0 6600 0488 		add.l %a1,%d1
 4010 2aa4 2042      		moveq #0,%d0
 4011 2aa6 D1C2      		move.b (%a2,%d1.l),%d0
 4012 2aa8 D1C8      		lsl.l #8,%d0
 4013 2aaa 2008      		or.b 1(%a2,%d1.l),%d0
 4014 2aac D082      		move.w %d0,%a1
68K GAS  file.s 			page 78


 4015 2aae E788      		move.l %a1,-(%sp)
 4016 2ab0 2040      		lea (29,%a0),%a0
 4017 2ab2 91C2      		add.l %a0,%a0
 4018 2ab4 D1C8      		moveq #0,%d0
 4019 2ab6 43F3 884A 		move.b (%a2,%a0.l),%d0
 4020 2aba 7200      		lsl.l #8,%d0
 4021 2abc 1211      		or.b 1(%a2,%a0.l),%d0
 4022 2abe E149      		move.w %d0,%a0
 4023 2ac0 4841      		move.l %a0,-(%sp)
 4024 2ac2 4241      		lea (CMDPRINT3:w,%pc),%a0
 4025 2ac4 7000      		jsr (%a0)
 4026 2ac6 1029 0001 	.L249:
 4027 2aca 4840      		lea (12,%sp),%sp
 4028 2acc 4240      		jra .L236
 4029 2ace 8280      	.L237:
 4030 2ad0 7000      		cmp.b #1,19(%a3)
 4031 2ad2 1029 0002 		jne .L244
 4032 2ad6 E188      		moveq #-1,%d1
 4033 2ad8 8081      	.L241:
 4034 2ada 8029 0003 		move.l %d2,%d3
 4035 2ade 4A80      		add.l %d2,%d3
 4036 2ae0 661E      		add.l %d6,%d3
 4037 2ae2 2816      		lsl.l #3,%d3
 4038 2ae4 260C      		sub.l %d6,%d3
 4039 2ae6 7E00      		add.l %d3,%a0
 4040 2ae8 41F4 8800 		lea (31,%a0),%a1
 4041 2aec 7A0C      		add.l %a1,%a1
 4042 2aee DA88      		moveq #0,%d0
 4043 2af0 7C0A      		move.b (%a2,%a1.l),%d0
 4044 2af2 DC88      		lsl.l #8,%d0
 4045 2af4 41E8 004A 		or.b 1(%a2,%a1.l),%d0
 4046               		ext.l %d0
 4047 2af8 BEAF 003C 		lea (29,%a0),%a0
 4048 2afc 6D00 0386 		add.l %a0,%a0
 4049               		moveq #0,%d7
 4050 2b00 5282      		move.b (%a2,%a0.l),%d7
 4051 2b02 45EA 004E 		lsl.l #8,%d7
 4052 2b06 6000 FE5E 		move.l %d7,%d4
 4053               		or.b 1(%a2,%a0.l),%d4
 4054 2b0a 0C00 0006 		move.w %d1,%d7
 4055 2b0e 6600 00A8 		lsl.w #4,%d7
 4056 2b12 102A 0035 		move.w %d1,%a1
 4057 2b16 0C00 0005 		sub.w %d7,%a1
 4058 2b1a 6746      		move.w %a1,%d7
 4059 2b1c 0C00 0006 		add.w %d4,%d7
 4060 2b20 6600 FF70 	#APP
 4061 2b24 2002      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4062 2b26 D082      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4063 2b28 D080      	| 0 "" 2
 4064 2b2a D082      	#NO_APP
 4065 2b2c E788      		move.b %d7,-270.w
 4066 2b2e 9082      	#APP
 4067 2b30 D080      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4068 2b32 41F3 080C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4069 2b36 7600      	| 0 "" 2
 4070 2b38 1610      	#NO_APP
 4071 2b3a E18B      		asr.w #8,%d7
68K GAS  file.s 			page 79


 4072 2b3c 8628 0001 		move.b %d7,-272.w
 4073 2b40 48C3      	#APP
 4074 2b42 2F03      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4075 2b44 41FA EBDE 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4076 2b48 4E90      	| 0 "" 2
 4077 2b4a 588F      	#NO_APP
 4078 2b4c 307A 0000 		move.b %d0,-266.w
 4079 2b50 2000      		move.l (%a4),%d4
 4080 2b52 6A02      		move.l %d3,%a0
 4081 2b54 5280      		add.l %d4,%a0
 4082               		lea (31,%a0),%a1
 4083 2b56 E280      		move.l %a1,%d7
 4084 2b58 D1C0      		add.l %a1,%d7
 4085 2b5a B1C3      		moveq #0,%d0
 4086 2b5c 6D00 FF34 		move.b (%a2,%d7.l),%d0
 4087 2b60 6040      		lsl.l #8,%d0
 4088               		or.b 1(%a2,%d7.l),%d0
 4089 2b62 2042      		move.w %d0,%a1
 4090 2b64 D1C2      		move.l %a1,-(%sp)
 4091 2b66 D1C8      		lea (29,%a0),%a0
 4092 2b68 2008      		add.l %a0,%a0
 4093 2b6a D082      		moveq #0,%d7
 4094 2b6c E788      		move.b (%a2,%a0.l),%d7
 4095 2b6e 2040      		lsl.l #8,%d7
 4096 2b70 91C2      		or.b 1(%a2,%a0.l),%d7
 4097 2b72 D1C8      		move.l %d7,%a1
 4098 2b74 41F3 8800 		move.l %d1,%d0
 4099 2b78 43E8 000C 		add.l %d1,%d0
 4100 2b7c 7000      		add.l %d1,%d0
 4101 2b7e 1011      		move.l %d0,%d7
 4102 2b80 E188      		lsl.l #5,%d7
 4103 2b82 8028 000D 		move.l %d7,%a0
 4104 2b86 43E8 0038 		add.l %d0,%a0
 4105 2b8a 7200      		add.l %d1,%a0
 4106 2b8c 1211      		move.w %a1,%a1
 4107 2b8e E189      		pea (%a1,%a0.l)
 4108 2b90 8228 0039 		move.l 52(%sp),%a0
 4109 2b94 B041      		jsr (%a0)
 4110 2b96 6E00 FEFA 		add.l %d3,%d3
 4111 2b9a D1FA 0000 		lea (%a2,%d3.l),%a0
 4112 2b9e 4228 0008 		addq.l #8,%sp
 4113               		tst.b 8(%a0,%d4.l)
 4114 2ba2 422A 0035 		jne .L236
 4115 2ba6 41FA 0000 		tst.l %d4
 4116 2baa 5390      		seq %d0
 4117 2bac 41FA 0000 		ext.w %d0
 4118 2bb0 20BA 0000 		move.w %d0,%a1
 4119 2bb4 6000 FEDC 		sub.l %a1,%a0
 4120               		tst.b 8(%a0)
 4121 2bb8 0C00 0004 		jne .L236
 4122 2bbc 6600 FED4 		jra .L248
 4123 2bc0 2F0A      	.L244:
 4124 2bc2 7200      		moveq #1,%d1
 4125 2bc4 123A 0000 		jra .L241
 4127 2bca 7000      		.align	2
 4128 2bcc 103A 0000 		.globl	laser
 4130 2bd2 3040      	laser:
68K GAS  file.s 			page 80


 4131 2bd4 2F08      		move.l %a3,-(%sp)
 4132 2bd6 7200      		move.l %a2,-(%sp)
 4133 2bd8 123A 0000 		move.l (gLaserbeamSpeed:w,%pc),%d1
 4134 2bdc E189      		move.w (gYPosPlayer+2:w,%pc),%a2
 4135 2bde 7000      		move.w (gXPosPlayer+2:w,%pc),%a1
 4136 2be0 103A 0000 		lea (addDynObj:w,%pc),%a0
 4137 2be4 8081      		lea (gDirection:w,%pc),%a3
 4138 2be6 3040      		tst.l (%a3)
 4139 2be8 D1D6      		jne .L251
 4140 2bea 2F08      		clr.l -(%sp)
 4141 2bec 226F 003E 		clr.l -(%sp)
 4142 2bf0 4E91      		move.w %d1,%a3
 4143 2bf2 4FEF 000C 		move.l %a3,-(%sp)
 4144 2bf6 4A80      		move.l %a2,-(%sp)
 4145 2bf8 6600 FD74 		move.l %a1,-(%sp)
 4146 2bfc 102A 0035 		pea 3.w
 4147 2c00 0C00 0002 		jsr (%a0)
 4148 2c04 6700 00C4 		move.l %d0,%a0
 4149 2c08 0C00 0003 		clr.b 19(%a0)
 4150 2c0c 6700 016C 	.L253:
 4151 2c10 0C00 0001 		lea (24,%sp),%sp
 4152 2c14 6600 FE7C 		move.l (%sp)+,%a2
 4153 2c18 2002      		move.l (%sp)+,%a3
 4154 2c1a D082      		rts
 4155 2c1c D080      	.L251:
 4156 2c1e D082      		clr.l -(%sp)
 4157 2c20 E788      		clr.l -(%sp)
 4158 2c22 9082      		neg.w %d1
 4159 2c24 D080      		move.w %d1,%a3
 4160 2c26 41F3 0800 		move.l %a3,-(%sp)
 4161 2c2a 43E8 000C 		move.l %a2,-(%sp)
 4162 2c2e 7000      		move.l %a1,-(%sp)
 4163 2c30 1011      		pea 3.w
 4164 2c32 E188      		jsr (%a0)
 4165 2c34 8028 000D 		move.l %d0,%a0
 4166 2c38 48C0      		move.b #1,19(%a0)
 4167 2c3a 7838      		jra .L253
 4169 2c3e 2244      		.align	2
 4170 2c40 7200      		.globl	doJoystickFire
 4172 2c44 E189      	doJoystickFire:
 4173 2c46 8229 0001 		lea (laser:w,%pc),%a1
 4174 2c4a 3E01      		jmp (%a1)
 4176 2c4e 7610      		.align	2
 4177 2c50 D688      		.globl	processJoystick
 4179 2c54 7200      	processJoystick:
 4180 2c56 1211      		move.l %a2,-(%sp)
 4181 2c58 E189      		move.l %d2,-(%sp)
 4182 2c5a 8229 0001 		move.b -416.w,%d0
 4183 2c5e 3A01      		move.b -414.w,%d2
 4184 2c60 7C0F      		lsl.w #8,%d2
 4185 2c62 EC6D      		and.w #255,%d0
 4186 2c64 D245      		add.w %d0,%d2
 4187 2c66 E241      		move.b %d2,%d0
 4188 2c68 2247      		or.b #16,%d2
 4189 2c6a 92C1      		lea (withFire:w,%pc),%a0
 4190 2c6c B3C0      		clr.l (%a0)
 4191 2c6e 6D00 FE22 		lea (joystickFireAllowed:w,%pc),%a2
68K GAS  file.s 			page 81


 4192 2c72 43E8 0036 		cmp.b #-1,%d0
 4193 2c76 7000      		jne .L256
 4194 2c78 1011      		lea (joystickRamp:w,%pc),%a0
 4195 2c7a E188      		clr.l (%a0)
 4196 2c7c 8028 0037 		lea (joystickAccel:w,%pc),%a0
 4197 2c80 3240      		move.l (minJoystickAccel:w,%pc),(%a0)
 4198 2c82 2F09      		moveq #1,%d0
 4199 2c84 43FA EA9E 		move.l %d0,(%a2)
 4200 2c88 2F48 002E 		lea (doJoystickNothing:w,%pc),%a1
 4201 2c8c 4E91      		move.l (%sp)+,%d2
 4202 2c8e 588F      		move.l (%sp)+,%a2
 4203 2c90 2000      		jmp (%a1)
 4204 2c92 6A02      	.L256:
 4205 2c94 5280      		btst #4,%d0
 4206               		jne .L257
 4207 2c96 E280      		moveq #1,%d0
 4208 2c98 43FA 0000 		cmp.l (%a2),%d0
 4209 2c9c D051      		jne .L258
 4210 2c9e 3200      		lea (laser:w,%pc),%a0
 4211 2ca0 E049      		jsr (%a0)
 4212 2ca2 2244      		lea (gLastTickFired:w,%pc),%a0
 4213 2ca4 1281      		move.l (gTick:w,%pc),(%a0)
 4214 2ca6 1340 0001 		clr.l (%a2)
 4215 2caa 206F 002A 	.L258:
 4216 2cae 41E8 000E 		lea (doJoystickLeft:w,%pc),%a0
 4217 2cb2 4210      		cmp.b #-2,%d2
 4218 2cb4 4228 0001 		jeq .L267
 4219 2cb8 2043      		lea (doJoystickRight:w,%pc),%a0
 4220 2cba 50D0      		cmp.b #-3,%d2
 4221 2cbc 50E8 0001 		jeq .L267
 4222 2cc0 157C 0002 		lea (doJoystickUp:w,%pc),%a0
 4222      0035 
 4223 2cc6 6000 FDCA 		cmp.b #-5,%d2
 4224               		jeq .L267
 4225 2cca 2042      		lea (doJoystickDown:w,%pc),%a0
 4226 2ccc D1C2      		cmp.b #-9,%d2
 4227 2cce D1C8      		jeq .L267
 4228 2cd0 2008      		lea (doJoystickUpLeft:w,%pc),%a0
 4229 2cd2 D082      		cmp.b #-6,%d2
 4230 2cd4 E788      		jeq .L267
 4231 2cd6 2040      		lea (doJoystickUpRight:w,%pc),%a0
 4232 2cd8 91C2      		cmp.b #-7,%d2
 4233 2cda D1C8      		jeq .L267
 4234 2cdc 41F3 8800 		lea (doJoystickDownLeft:w,%pc),%a0
 4235 2ce0 43E8 000C 		cmp.b #-10,%d2
 4236 2ce4 7000      		jeq .L267
 4237 2ce6 1011      		cmp.b #-11,%d2
 4238 2ce8 E188      		jne .L255
 4239 2cea 8028 000D 		lea (doJoystickDownRight:w,%pc),%a0
 4240 2cee 43E8 0038 	.L267:
 4241 2cf2 7200      		jsr (%a0)
 4242 2cf4 1211      		lea (gLastMoveFrame:w,%pc),%a0
 4243 2cf6 E189      		move.l (gFrame:w,%pc),(%a0)
 4244 2cf8 8228 0039 	.L255:
 4245 2cfc B041      		move.l (%sp)+,%d2
 4246 2cfe 6E00 FD92 		move.l (%sp)+,%a2
 4247 2d02 4241      		rts
68K GAS  file.s 			page 82


 4248 2d04 122A 0012 	.L257:
 4249 2d08 203A 0000 		moveq #1,%d0
 4250 2d0c 9041      		move.l %d0,(%a2)
 4251 2d0e 3200      		jra .L258
 4253 2d12 1281      		.section	.rodata.str1.1
 4254 2d14 1140 0039 	.LC11:
 4255 2d18 43E8 000E 		.string	"   "
 4256 2d1c 4211      	.LC12:
 4257 2d1e 4228 000F 		.string	""
 4258 2d22 43E8 0010 		.text
 4259 2d26 7600      		.align	2
 4260 2d28 163A 0000 		.globl	processKeyboard
 4262 2d2e 7200      	processKeyboard:
 4263 2d30 123A 0000 		movem.l #12336,-(%sp)
 4264 2d34 1141 0011 		move.b -304.w,%d3
 4265 2d38 157C 0003 		move.b -302.w,%d0
 4265      0035 
 4266 2d3e 41E8 004A 		lea (NKClib_page:w,%pc),%a2
 4267 2d42 7800      		moveq #1,%d0
 4268 2d44 1810      		cmp.l (%a2),%d0
 4269 2d46 E14C      		jne .L269
 4270 2d48 4844      	#APP
 4271 2d4a 4244      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4272 2d4c 7000      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4273 2d4e 1028 0001 	| 0 "" 2
 4274 2d52 4840      	#NO_APP
 4275 2d54 4240      		move.b #64,-320.w
 4276 2d56 8880      		clr.l (%a2)
 4277 2d58 7000      	.L270:
 4278 2d5a 1028 0002 		pea 2.w
 4279 2d5e E188      		clr.l -(%sp)
 4280 2d60 8084      		pea (.LC11:w,%pc)
 4281 2d62 8028 0003 		pea 200.w
 4282 2d66 2040      		pea 10.w
 4283 2d68 117C 0003 		lea (DebugPrintPos:w,%pc),%a3
 4283      0035 
 4284 2d6e 1143 0010 		jsr (%a3)
 4285 2d72 1141 0011 		lea (20,%sp),%sp
 4286 2d76 6000 FD1A 		moveq #1,%d0
 4287               		cmp.l (%a2),%d0
 4288 2d7a 2002      		jne .L271
 4289 2d7c D082      	#APP
 4290 2d7e D080      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4291 2d80 D082      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4292 2d82 E788      	| 0 "" 2
 4293 2d84 9082      	#NO_APP
 4294 2d86 D080      		move.b #64,-320.w
 4295 2d88 41F3 0800 		clr.l (%a2)
 4296 2d8c 43E8 000C 	.L272:
 4297 2d90 7000      		pea 2.w
 4298 2d92 1011      		clr.l -(%sp)
 4299 2d94 E188      		pea (.LC11:w,%pc)
 4300 2d96 8028 000D 		pea 200.w
 4301 2d9a 43E8 0038 		pea 10.w
 4302 2d9e 7200      		jsr (%a3)
 4303 2da0 1211      		lea (20,%sp),%sp
 4304 2da2 E189      		moveq #1,%d0
68K GAS  file.s 			page 83


 4305 2da4 8228 0039 		cmp.l (%a2),%d0
 4306 2da8 B041      		jne .L273
 4307 2daa 6D00 FCE6 	#APP
 4308 2dae 157C 0004 	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4308      0035 
 4309 2db4 227A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4310 2db8 4231 8808 	| 0 "" 2
 4311 2dbc 41E8 004A 	#NO_APP
 4312 2dc0 7200      		move.b #64,-320.w
 4313 2dc2 1210      		clr.l (%a2)
 4314 2dc4 E149      	.L274:
 4315 2dc6 4841      		moveq #0,%d2
 4316 2dc8 4241      		move.b %d3,%d2
 4317 2dca 7000      		pea 1.w
 4318 2dcc 1028 0001 		move.l %d2,-(%sp)
 4319 2dd0 4840      		pea (.LC12:w,%pc)
 4320 2dd2 4240      		pea 200.w
 4321 2dd4 8280      		pea 10.w
 4322 2dd6 7000      		jsr (%a3)
 4323 2dd8 1028 0002 		lea (20,%sp),%sp
 4324 2ddc E188      		moveq #1,%d0
 4325 2dde 8081      		cmp.l (%a2),%d0
 4326 2de0 8028 0003 		jne .L275
 4327 2de4 2040      	#APP
 4328 2de6 117C 0004 	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4328      0035 
 4329 2dec 4231 0808 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4330 2df0 41FA 0000 	| 0 "" 2
 4331 2df4 5390      	#NO_APP
 4332 2df6 41FA 0000 		move.b #64,-320.w
 4333 2dfa 20BA 0000 		clr.l (%a2)
 4334 2dfe 41FA 0000 	.L276:
 4335 2e02 7000      		pea 1.w
 4336 2e04 103A 0000 		move.l %d2,-(%sp)
 4337 2e08 E148      		pea (.LC12:w,%pc)
 4338 2e0a 4840      		pea 200.w
 4339 2e0c 4240      		pea 10.w
 4340 2e0e 7200      		jsr (%a3)
 4341 2e10 123A 0000 		lea (20,%sp),%sp
 4342 2e14 4841      		cmp.b #112,%d3
 4343 2e16 4241      		jne .L277
 4344 2e18 8280      	.L278:
 4345 2e1a 7000      		clr.l -(%sp)
 4346 2e1c 103A 0000 		lea (exit:w,%pc),%a0
 4347 2e20 E188      		jsr (%a0)
 4348 2e22 8280      	.L269:
 4349 2e24 7000      	#APP
 4350 2e26 103A 0000 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4351 2e2a 8081      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4352 2e2c 5380      	| 0 "" 2
 4353 2e2e 2200      	#NO_APP
 4354 2e30 4241      		move.b #16,-320.w
 4355 2e32 4841      		moveq #1,%d0
 4356 2e34 E049      		move.l %d0,(%a2)
 4357 2e36 1141 0010 		jra .L270
 4358 2e3a 2200      	.L271:
 4359 2e3c 4241      	#APP
68K GAS  file.s 			page 84


 4360 2e3e 4841      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4361 2e40 1141 0011 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4362 2e44 2200      	| 0 "" 2
 4363 2e46 E089      	#NO_APP
 4364 2e48 1141 0012 		move.b #16,-320.w
 4365 2e4c 1140 0013 		moveq #1,%d0
 4366               		move.l %d0,(%a2)
 4367 2e50 0839 0002 		jra .L272
 4367      FFFF FEE0 
 4367      67F6 
 4368 2e5a 11FC FF90 	.L273:
 4368      FEF2 
 4369               	#APP
 4370 2e60 0839 0002 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4370      FFFF FEE0 
 4370      67F6 
 4371 2e6a 11FC 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4371      FEF0 
 4372               	| 0 "" 2
 4373 2e70 0839 0002 	#NO_APP
 4373      FFFF FEE0 
 4373      67F6 
 4374 2e7a 11FC FFF5 		move.b #16,-320.w
 4374      FEF6 
 4375 2e80 6000 FC10 		moveq #1,%d0
 4376               		move.l %d0,(%a2)
 4377 2e84 2243      		jra .L274
 4378 2e86 0C11 0006 	.L275:
 4379 2e8a 6600 0094 	#APP
 4380 2e8e 0C29 0005 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4380      0035 
 4381 2e94 6600 008A 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4382 2e98 2F03      	| 0 "" 2
 4383 2e9a 2245      	#NO_APP
 4384 2e9c 7000      		move.b #16,-320.w
 4385 2e9e 1011      		moveq #1,%d0
 4386 2ea0 E188      		move.l %d0,(%a2)
 4387 2ea2 8029 0001 		jra .L276
 4388 2ea6 3240      	.L277:
 4389 2ea8 2F09      		cmp.b #-101,%d3
 4390 2eaa 2246      		jeq .L278
 4391 2eac 7000      		tst.b %d3
 4392 2eae 1011      		jne .L268
 4393 2eb0 E188      		move.b -304.w,%d2
 4394 2eb2 8029 0001 		cmp.b #-128,%d2
 4395 2eb6 48C0      		jhi .L280
 4396 2eb8 2244      		move.b -302.w,%d0
 4397 2eba 4871 0800 	.L280:
 4398 2ebe 2F48 0036 		add.b #-128,%d2
 4399 2ec2 226F 003E 		cmp.b #100,%d2
 4400 2ec6 4E91      		jeq .L281
 4401 2ec8 4FEF 000C 		cmp.b #-124,%d2
 4402 2ecc 206F 002A 		jne .L282
 4403 2ed0 4A80      	.L281:
 4404 2ed2 674C      		lea (doJoystickRight:w,%pc),%a0
 4405 2ed4 2003      		jsr (%a0)
 4406 2ed6 4240      		moveq #1,%d3
68K GAS  file.s 			page 85


 4407 2ed8 4840      	.L282:
 4408 2eda E048      		cmp.b #115,%d2
 4409 2edc 1080      		jne .L283
 4410 2ede 2003      		lea (doJoystickLeft:w,%pc),%a2
 4411 2ee0 4240      		jsr (%a2)
 4412 2ee2 4840      		jsr (%a2)
 4413 2ee4 1140 0001 	.L284:
 4414 2ee8 2003      		lea (gLastMoveFrame:w,%pc),%a0
 4415 2eea E088      		move.l (gFrame:w,%pc),(%a0)
 4416 2eec 1140 0002 	.L268:
 4417 2ef0 1143 0003 		movem.l (%sp)+,#3084
 4418 2ef4 2007      		rts
 4419 2ef6 D087      	.L300:
 4420 2ef8 D080      		cmp.b #120,%d2
 4421 2efa D087      		jne .L285
 4422 2efc E788      		lea (doJoystickDown:w,%pc),%a0
 4423 2efe 9087      		jra .L301
 4424 2f00 D080      	.L285:
 4425 2f02 43F4 0810 		cmp.b #32,%d2
 4426 2f06 4211      		jne .L286
 4427 2f08 4229 0001 		lea (laser:w,%pc),%a0
 4428 2f0c 157C 0006 		jsr (%a0)
 4428      0035 
 4429 2f12 2243      	.L287:
 4430 2f14 137C 0006 		lea (doJoystickNothing:w,%pc),%a1
 4430      0035 
 4431 2f1a 43FA 0000 		movem.l (%sp)+,#3084
 4432 2f1e 5391      		jmp (%a1)
 4433               	.L286:
 4434 2f20 5287      		cmp.b #113,%d2
 4435 2f22 704E      		jne .L288
 4436 2f24 D680      		lea (gGameState:w,%pc),%a0
 4437 2f26 6000 FBD0 		moveq #5,%d0
 4438               		move.l %d0,(%a0)
 4439 2f2a 0C00 0003 		jra .L284
 4440 2f2e 6600 FBD0 	.L288:
 4441 2f32 2002      		tst.b %d3
 4442 2f34 D082      		jeq .L287
 4443 2f36 D080      		jra .L284
 4444 2f38 D082      	.L283:
 4445 2f3a E788      		cmp.b #101,%d2
 4446 2f3c 9082      		jne .L300
 4447 2f3e D080      		lea (doJoystickUp:w,%pc),%a0
 4448 2f40 41F3 0800 	.L301:
 4449 2f44 43E8 000A 		jsr (%a0)
 4450 2f48 7200      		jra .L284
 4452 2f4c E189      		.align	2
 4453 2f4e 8228 000B 		.globl	destroySpaceship
 4455 2f54 2F7A 0000 	destroySpaceship:
 4455      002E 
 4456 2f5a 4A2A 0013 		movem.l #14394,-(%sp)
 4457 2f5e 6610      		move.l (gNoOfDynObj:w,%pc),%d1
 4458 2f60 0C41 01F4 		lea (listDynDefender:w,%pc),%a0
 4459 2f64 6F10      		add.l (NKClib_page:w,%pc),%a0
 4460               		moveq #0,%d0
 4461 2f66 226F 002E 	.L303:
 4462 2f6a 4231 8808 		lea (78,%a0),%a0
68K GAS  file.s 			page 86


 4463 2f6e 6006      		cmp.l %d1,%d0
 4464               		jlt .L304
 4465 2f70 0C41 0059 		moveq #50,%d3
 4466 2f74 6FF0      		lea (getRandom:w,%pc),%a3
 4467               		lea (__divsi3:w,%pc),%a2
 4468 2f76 2F56 004C 		lea (gYPosPlayer:w,%pc),%a0
 4469 2f7a 7000      		move.l %a0,%d2
 4470 2f7c 103A 0000 		lea (gXPosPlayer:w,%pc),%a6
 4471 2f80 E148      		lea (addDynObj:w,%pc),%a4
 4472 2f82 4840      	.L305:
 4473 2f84 4240      		jsr (%a3)
 4474 2f86 7200      		move.l %d0,%d4
 4475 2f88 123A 0000 		jsr (%a3)
 4476 2f8c 4841      		pea (SPRITE_DEBRIS_SMALL:w,%pc)
 4477 2f8e 4241      		move.l %d0,%d1
 4478 2f90 8081      		add.l %d0,%d1
 4479 2f92 7200      		add.l %d1,%d1
 4480 2f94 123A 0000 		add.l %d1,%d0
 4481 2f98 E189      		add.l %d0,%d0
 4482 2f9a 8280      		pea 100.w
 4483 2f9c 7000      		move.l %d0,-(%sp)
 4484 2f9e 103A 0000 		jsr (%a2)
 4485 2fa2 8280      		addq.l #8,%sp
 4486 2fa4 1F7A 0000 		subq.l #5,%d0
 4486      003A 
 4487 2faa 7800      		move.w %d0,%a0
 4488 2fac 183A 0000 		move.l %a0,-(%sp)
 4489 2fb0 E14C      		move.l %d4,%d0
 4490 2fb2 4844      		add.l %d4,%d0
 4491 2fb4 4244      		add.l %d0,%d0
 4492 2fb6 7000      		add.l %d4,%d0
 4493 2fb8 103A 0000 		add.l %d0,%d0
 4494 2fbc 4840      		add.l %d0,%d0
 4495 2fbe 4240      		pea 100.w
 4496 2fc0 8880      		move.l %d0,-(%sp)
 4497 2fc2 7000      		jsr (%a2)
 4498 2fc4 103A 0000 		addq.l #8,%sp
 4499 2fc8 E188      		moveq #-10,%d1
 4500 2fca 8084      		add.l %d1,%d0
 4501 2fcc 7600      		move.w %d0,%a0
 4502 2fce 163A 0000 		move.l %a0,-(%sp)
 4503 2fd2 8083      		move.l %d2,%a0
 4504 2fd4 2C0C      		move.w 2(%a0),%a0
 4505 2fd6 422F 003B 		move.l %a0,-(%sp)
 4506 2fda 7600      		move.w 2(%a6),%a0
 4507 2fdc 2042      		move.l %a0,-(%sp)
 4508 2fde D1C2      		pea 5.w
 4509 2fe0 D1C8      		jsr (%a4)
 4510 2fe2 2808      		move.l %d0,%d4
 4511 2fe4 D882      		jsr (%a3)
 4512 2fe6 E78C      		move.l %d0,%d1
 4513 2fe8 2044      		lsl.l #4,%d1
 4514 2fea 91C2      		sub.l %d0,%d1
 4515 2fec D1C8      		move.l %d1,%d0
 4516 2fee D1CB      		add.l %d1,%d0
 4517 2ff0 2F48 0044 		pea 100.w
 4518 2ff4 327C 000C 		move.l %d0,-(%sp)
68K GAS  file.s 			page 87


 4519 2ff8 D3C8      		jsr (%a2)
 4520 2ffa 2F49 0048 		add.b #10,%d0
 4521               		move.l %d4,%a0
 4522 2ffe B6AF 003C 		move.b %d0,21(%a0)
 4523 3002 6D5A      		subq.l #1,%d3
 4524 3004 4A2F 003B 		lea (32,%sp),%sp
 4525 3008 6700 FAF6 		jne .L305
 4526 300c 41FA 0000 		lea (gNoOfMournFrames:w,%pc),%a0
 4527 3010 2601      		moveq #40,%d0
 4528 3012 4243      		move.l %d0,(%a0)
 4529 3014 4843      		lea (gGameState:w,%pc),%a0
 4530 3016 E04B      		moveq #3,%d1
 4531 3018 1143 0008 		move.l %d1,(%a0)
 4532 301c 2601      		lea (gGameStats:w,%pc),%a0
 4533 301e 4243      		moveq #0,%d0
 4534 3020 4843      		move.b (%a0),%d0
 4535 3022 1143 0009 		lsl.w #8,%d0
 4536 3026 2601      		swap %d0
 4537 3028 E08B      		clr.w %d0
 4538 302a 1143 000A 		moveq #0,%d1
 4539 302e 1141 000B 		move.b (gGameStats+1:w,%pc),%d1
 4540 3032 116F 003A 		swap %d1
 4540      0014 
 4541 3038 2200      		clr.w %d1
 4542 303a 4241      		or.l %d0,%d1
 4543 303c 4841      		moveq #0,%d0
 4544 303e E049      		move.b (gGameStats+2:w,%pc),%d0
 4545 3040 1141 0010 		lsl.l #8,%d0
 4546 3044 2200      		or.l %d0,%d1
 4547 3046 4241      		moveq #0,%d0
 4548 3048 4841      		move.b (gGameStats+3:w,%pc),%d0
 4549 304a 1141 0011 		or.l %d1,%d0
 4550 304e 2200      		subq.l #1,%d0
 4551 3050 E089      		move.l %d0,%d1
 4552 3052 1141 0012 		clr.w %d1
 4553 3056 1140 0013 		swap %d1
 4554 305a 6000 FAA4 		lsr.w #8,%d1
 4555               		move.b %d1,(%a0)
 4556 305e 2046      		move.l %d0,%d1
 4557 3060 0C10 0004 		clr.w %d1
 4558 3064 6600 0238 		swap %d1
 4559 3068 2043      		move.b %d1,1(%a0)
 4560 306a D1C3      		move.l %d0,%d1
 4561 306c D1C8      		lsr.l #8,%d1
 4562 306e 2808      		move.b %d1,2(%a0)
 4563 3070 D883      		move.b %d0,3(%a0)
 4564 3072 E78C      		move.b #1,20(%a0)
 4565 3074 2044      		movem.l (%sp)+,#23580
 4566 3076 91C3      		rts
 4567 3078 D1C8      	.L304:
 4568 307a 41F3 8800 		clr.b -70(%a0)
 4569 307e 43E8 000A 		move.b #1,-72(%a0)
 4570 3082 7800      		addq.l #1,%d0
 4571 3084 1811      		jra .L303
 4573 3088 8828 000B 		.align	2
 4574 308c 3244      		.globl	doCollisionsShort
 4576 3092 3807      	doCollisionsShort:
68K GAS  file.s 			page 88


 4577 3094 48C4      		movem.l #14384,-(%sp)
 4578 3096 B889      		move.l (gNoOfDynObj:w,%pc),%d2
 4579 3098 6E00 0204 		moveq #14,%d3
 4580 309c 7A64      		not.b %d3
 4581 309e D885      		sub.l (gRadarScreenSizeY:w,%pc),%d3
 4582 30a0 B889      		move.l (NKClib_page:w,%pc),%a2
 4583 30a2 6D00 01FA 		lea (listDynDefender:w,%pc),%a1
 4584 30a6 2246      		moveq #0,%d1
 4585 30a8 7800      		move.l %a1,%d4
 4586 30aa 1829 0012 	.L308:
 4587 30ae 2F44 0036 		cmp.l %d2,%d1
 4588 30b2 226F 0048 		jlt .L311
 4589 30b6 7A00      		movem.l (%sp)+,#3100
 4590 30b8 1A11      		rts
 4591 30ba E18D      	.L311:
 4592 30bc 8A29 0001 		cmp.b #5,(%a1)
 4593 30c0 48C5      		jne .L309
 4594 30c2 43E8 000C 		move.l %d1,%a0
 4595 30c6 1811      		add.l %d1,%a0
 4596 30c8 E18C      		add.l %a0,%a0
 4597 30ca 8828 000D 		move.l %a0,%d0
 4598 30ce 3244      		add.l %d1,%d0
 4599 30d0 2809      		lsl.l #3,%d0
 4600 30d2 98AF 0036 		move.l %d0,%a0
 4601 30d6 B885      		sub.l %d1,%a0
 4602 30d8 6E00 01C4 		add.l %a0,%a0
 4603 30dc D3EF 0036 		add.l %d4,%a0
 4604 30e0 B3C5      		lea (10,%a0),%a3
 4605 30e2 6D00 01BA 		moveq #0,%d0
 4606 30e6 226F 0044 		move.b (%a3),%d0
 4607 30ea D3EF 002E 		lsl.l #8,%d0
 4608 30ee 4229 0008 		or.b 11(%a0),%d0
 4609 30f2 137C 0001 		subq.w #1,%d0
 4609      0006 
 4610 30f8 2246      		cmp.w #510,%d0
 4611 30fa 1829 0016 		jhi .L310
 4612 30fe 5204      		lea (12,%a0),%a0
 4613 3100 1344 0016 		moveq #0,%d0
 4614 3104 7A00      		move.b (%a0),%d0
 4615 3106 1A29 0005 		lsl.l #8,%d0
 4616 310a D285      		or.b 1(%a0),%d0
 4617 310c 5380      		move.w %d0,%a0
 4618 310e 4A04      		cmp.l %a0,%d3
 4619 3110 6700 0180 		jgt .L309
 4620 3114 43FA 0000 	.L310:
 4621 3118 2801      		clr.b 8(%a1,%a2.l)
 4622 311a 4244      	.L309:
 4623 311c 4844      		addq.l #1,%d1
 4624 311e E04C      		lea (78,%a1),%a1
 4625 3120 1344 0008 		jra .L308
 4627 3126 4244      		.align	2
 4628 3128 4844      		.globl	doCollisions
 4630 312e 2801      	doCollisions:
 4631 3130 E08C      		lea (-40,%sp),%sp
 4632 3132 1344 000A 		movem.l #16186,-(%sp)
 4633 3136 1341 000B 		lea (listDynDefender:w,%pc),%a4
 4634 313a 137C 0001 		move.l %a4,%a2
68K GAS  file.s 			page 89


 4634      0014 
 4635 3140 2200      		moveq #0,%d2
 4636 3142 4241      		lea (gNoOfDynObj:w,%pc),%a0
 4637 3144 4841      		move.l %a0,64(%sp)
 4638 3146 E049      		move.l %a4,%a3
 4639 3148 1341 0010 		lea (gXPosWorld:w,%pc),%a6
 4640 314c 2200      		lea (pointInDynOby:w,%pc),%a1
 4641 314e 4241      		move.l %a1,50(%sp)
 4642 3150 4841      	.L313:
 4643 3152 1341 0011 		move.l 64(%sp),%a0
 4644 3156 2200      		cmp.l (%a0),%d2
 4645 3158 E089      		jlt .L343
 4646 315a 1341 0012 	.L312:
 4647 315e 1340 0013 		movem.l (%sp)+,#23804
 4648 3162 226F 002E 		lea (40,%sp),%sp
 4649 3166 D3C8      		rts
 4650 3168 4229 0008 	.L343:
 4651 316c 137C 0001 		move.b (%a2),%d0
 4651      0006 
 4652 3172 117C 0004 		cmp.b #7,%d0
 4652      0035 
 4653 3178 41E8 004A 		jne .L314
 4654 317c 7200      		move.l %d2,%d0
 4655 317e 1210      		add.l %d2,%d0
 4656 3180 E149      		move.l %d0,%d1
 4657 3182 4841      		add.l %d0,%d1
 4658 3184 4241      		add.l %d2,%d1
 4659 3186 7000      		lsl.l #3,%d1
 4660 3188 1028 0001 		sub.l %d2,%d1
 4661 318c 4840      		add.l %d1,%d1
 4662 318e 4240      		lea (%a3,%d1.l),%a1
 4663 3190 8280      		lea (12,%a1),%a0
 4664 3192 7000      		moveq #0,%d3
 4665 3194 1028 0002 		move.b (%a0),%d3
 4666 3198 E188      		lsl.l #8,%d3
 4667 319a 8081      		or.b 13(%a1),%d3
 4668 319c 8028 0003 		move.w %d3,%a0
 4669 31a0 2040      		move.w %a0,%d1
 4670 31a2 4A80      		moveq #9,%d3
 4671 31a4 673E      		not.b %d3
 4672 31a6 117C 0005 		sub.l (gRadarScreenSizeY:w,%pc),%d3
 4672      0035 
 4673 31ac 117A 0000 		cmp.l %a0,%d3
 4673      0010 
 4674 31b2 117A 0000 		jle .L319
 4674      0011 
 4675 31b8 7000      		cmp.w #20,%d1
 4676 31ba 1028 0036 		jle .L319
 4677 31be E188      		lea (10,%a1),%a1
 4678 31c0 8028 0037 		moveq #0,%d1
 4679 31c4 3240      		move.b (%a1),%d1
 4680 31c6 2F09      		lsl.l #8,%d1
 4681 31c8 43FA E55A 		or.b 1(%a1),%d1
 4682 31cc 2F48 002E 		add.w #-8001,%d1
 4683 31d0 4E91      		cmp.w #3998,%d1
 4684 31d2 588F      		jls .L316
 4685 31d4 3200      	.L319:
68K GAS  file.s 			page 90


 4686 31d6 E049      		add.l %d0,%d0
 4687 31d8 206F 002A 		add.l %d2,%d0
 4688 31dc 1141 0038 		lsl.l #3,%d0
 4689 31e0 1140 0039 		sub.l %d2,%d0
 4690               		add.l %d0,%d0
 4691 31e4 2003      		lea (%a4,%d0.l),%a0
 4692 31e6 D083      		add.l (NKClib_page:w,%pc),%a0
 4693 31e8 2200      		clr.b 8(%a0)
 4694 31ea D280      		jra .L324
 4695 31ec D283      	.L316:
 4696 31ee E789      		move.l %a2,-(%sp)
 4697 31f0 9283      		moveq #0,%d1
 4698 31f2 D281      		move.b (listDynDefender+12:w,%pc),%d1
 4699 31f4 4A33 1814 		lsl.l #8,%d1
 4700 31f8 6700 0092 		moveq #0,%d0
 4701 31fc 7E0A      		move.b (listDynDefender+13:w,%pc),%d0
 4702               		or.l %d1,%d0
 4703 31fe 7800      		move.w %d0,%a0
 4704 3200 D080      		move.l %a0,-(%sp)
 4705 3202 D083      		moveq #0,%d1
 4706 3204 E788      		move.b (listDynDefender+10:w,%pc),%d1
 4707 3206 9083      		lsl.l #8,%d1
 4708 3208 2600      		moveq #0,%d0
 4709 320a D680      		move.b (listDynDefender+11:w,%pc),%d0
 4710 320c 41F4 3800 		or.l %d1,%d0
 4711 3210 7C0C      		move.w %d0,%a0
 4712 3212 DC88      		add.l (%a6),%a0
 4713 3214 760A      		move.l %a0,-(%sp)
 4714 3216 D688      		move.l 62(%sp),%a1
 4715               		jsr (%a1)
 4716 3218 41FA CE08 		lea (12,%sp),%sp
 4717 321c 2F48 002A 		tst.l %d0
 4718 3220 4E90      		jeq .L324
 4719 3222 2A00      		lea (destroySpaceship:w,%pc),%a1
 4720 3224 206F 002A 		movem.l (%sp)+,#23804
 4721 3228 4E90      		lea (40,%sp),%sp
 4722 322a 487A 0000 		jmp (%a1)
 4723 322e 72CE      	.L314:
 4724 3230 D081      		cmp.b #5,%d0
 4725 3232 2000      		jne .L318
 4726 3234 6A02      		move.l %d2,%d0
 4727 3236 5280      		add.l %d2,%d0
 4728               		move.l %d0,%d1
 4729 3238 E280      		add.l %d0,%d1
 4730 323a 5280      		add.l %d2,%d1
 4731 323c 3040      		lsl.l #3,%d1
 4732 323e 2F08      		move.l %d1,%a0
 4733 3240 307C FFCF 		sub.l %d2,%a0
 4734 3244 D1C5      		add.l %a0,%a0
 4735 3246 3048      		lea (%a3,%a0.l),%a0
 4736 3248 2F08      		lea (10,%a0),%a1
 4737 324a 2246      		moveq #0,%d1
 4738 324c 7000      		move.b (%a1),%d1
 4739 324e 1011      		lsl.l #8,%d1
 4740 3250 E188      		or.b 11(%a0),%d1
 4741 3252 8029 0001 		subq.w #1,%d1
 4742 3256 3040      		cmp.w #510,%d1
68K GAS  file.s 			page 91


 4743 3258 2F08      		jhi .L319
 4744 325a 2243      		lea (12,%a0),%a0
 4745 325c 7000      		moveq #0,%d1
 4746 325e 1011      		move.b (%a0),%d1
 4747 3260 E188      		lsl.l #8,%d1
 4748 3262 8029 0001 		or.b 1(%a0),%d1
 4749 3266 906E 0002 		move.w %d1,%a0
 4750 326a 3040      		move.w %a0,%d1
 4751 326c 2F08      		move.w #231,%a1
 4752 326e 4878 0005 		sub.l (gRadarScreenSizeY:w,%pc),%a1
 4753 3272 41FA E33C 		cmp.l %a0,%a1
 4754 3276 4E90      		jle .L319
 4755 3278 2240      		cmp.w #20,%d1
 4756 327a 1347 0015 		jle .L319
 4757 327e 5284      	.L324:
 4758 3280 4FEF 0018 		move.b (%a2),%d0
 4759 3284 B887      		move.l 64(%sp),%a1
 4760 3286 6690      		move.l (%a1),60(%sp)
 4761 3288 6000 F876 		cmp.b #1,%d0
 4762               		jne .L328
 4763 328c 7E06      		move.l %d2,%a0
 4764 328e 6000 FF6E 		add.l %d2,%a0
 4765               		add.l %a0,%a0
 4766 3292 1F7C 0001 		move.l %a0,%d0
 4766      003A 
 4767 3298 1F7C 0001 		add.l %d2,%d0
 4767      003B 
 4768               		lsl.l #3,%d0
 4769 329e 5283      		move.l %d0,%a0
 4770 32a0 784E      		sub.l %d2,%a0
 4771 32a2 DC84      		add.l %a0,%a0
 4772 32a4 6000 FD58 		lea 74(%a3,%a0.l),%a1
 4773               		moveq #0,%d1
 4774               		move.b (%a1),%d1
 4775               		lsl.w #8,%d1
 4776 0082 6500      		swap %d1
 4777               		clr.w %d1
 4778               		moveq #0,%d0
 4779               		move.b 1(%a1),%d0
 4780               		swap %d0
 4781               		clr.w %d0
 4782 32a8 4FEF FFE0 		or.l %d0,%d1
 4783 32ac 48E7 3F3A 		moveq #0,%d0
 4784               		move.b 2(%a1),%d0
 4785 32b0 0839 0002 		lsl.l #8,%d0
 4785      FFFF FEE0 
 4785      67F6 
 4786 32ba 11FC 0001 		or.l %d1,%d0
 4786      FEE0 
 4787 32c0 45FA 0000 		or.b 3(%a1),%d0
 4788 32c4 47FA 0000 		tst.l %d0
 4789 32c8 2012      		jne .L330
 4790 32ca D093      		move.l (%a6),%d4
 4791 32cc 5780      		move.l %a4,%d3
 4792 32ce 41FA 0000 		moveq #0,%d7
 4793 32d2 2F48 0030 		lea (%a4,%a0.l),%a0
 4794 32d6 43FA 0000 		moveq #12,%d5
68K GAS  file.s 			page 92


 4795 32da 2409      		add.l %a0,%d5
 4796               		moveq #10,%d6
 4797 32dc 2052      		add.l %a0,%d6
 4798 32de D1D3      		lea (74,%a0),%a0
 4799 32e0 B088      	.L331:
 4800 32e2 6F00 0176 		cmp.l 60(%sp),%d7
 4801 32e6 70F4      		jlt .L333
 4802 32e8 D088      	.L330:
 4803               		addq.l #1,%d2
 4804 32ea 2212      		lea (78,%a2),%a2
 4805 32ec 2041      		jra .L313
 4806 32ee D1D3      	.L318:
 4807 32f0 5588      		cmp.b #6,%d0
 4808 32f2 B088      		jne .L321
 4809 32f4 6D00 01BE 		move.b 53(%a2),%d0
 4810               		cmp.b #5,%d0
 4811 32f8 2012      		jeq .L322
 4812 32fa 5280      		cmp.b #6,%d0
 4813 32fc B280      		jne .L324
 4814 32fe 6F00 020E 		move.l %d2,%d0
 4815               		add.l %d2,%d0
 4816 3302 0839 0002 		add.l %d0,%d0
 4816      FFFF FEE0 
 4816      67F6 
 4817 330c 11FC 0000 		add.l %d2,%d0
 4817      FEE0 
 4818 3312 206F 0030 		lsl.l #3,%d0
 4819 3316 2610      		sub.l %d2,%d0
 4820 3318 2242      		add.l %d0,%d0
 4821 331a 2A11      		lea 12(%a3,%d0.l),%a0
 4822 331c 43FA 0000 		moveq #0,%d3
 4823 3320 49FA D57E 		move.b (%a0),%d3
 4824 3324 2F05      		lsl.l #8,%d3
 4825 3326 2F49 003C 		or.b 1(%a0),%d3
 4826 332a 2011      		ext.l %d3
 4827 332c 0680 FFFF 		move.l %d3,-(%sp)
 4827      E0C0 
 4828 3332 2F00      		lea (getTerrainY:w,%pc),%a0
 4829 3334 4E94      		jsr (%a0)
 4830 3336 508F      		addq.l #4,%sp
 4831 3338 2C00      		move.w (gTerrainOffsetY:w,%pc),%a0
 4832 333a 4DFA D488 		move.l %d0,%d0
 4833 333e 4878 0FA0 		jpl .L361
 4834 3342 2F00      		addq.l #1,%d0
 4835 3344 4E96      	.L361:
 4836 3346 508F      		asr.l #1,%d0
 4837 3348 2800      		add.l %d0,%a0
 4838 334a D883      		cmp.l %d3,%a0
 4839 334c 7009      		jlt .L324
 4840 334e E1AD      		jra .L359
 4841 3350 4878 0FA0 	.L322:
 4842 3354 2045      		move.l %d2,%a0
 4843 3356 4870 6800 		add.l %d2,%a0
 4844 335a 4E96      		add.l %a0,%a0
 4845 335c 508F      		move.l %a0,%d0
 4846 335e D680      		add.l %d2,%d0
 4847 3360 322A 0002 		lsl.l #3,%d0
68K GAS  file.s 			page 93


 4848 3364 D26B 0002 		move.l %d0,%a0
 4849 3368 5341      		sub.l %d2,%a0
 4850               		add.l %a0,%a0
 4851 336a 0839 0002 		lea (%a3,%a0.l),%a0
 4851      FFFF FEE0 
 4851      67F6 
 4852 3374 327C FEF2 		lea (12,%a0),%a1
 4853 3378 1284      		moveq #0,%d0
 4854               		move.b (%a1),%d0
 4855 337a 0839 0002 		lsl.l #8,%d0
 4855      FFFF FEE0 
 4855      67F6 
 4856 3384 3A04      		or.b 13(%a0),%d0
 4857 3386 E045      		lea (56,%a0),%a1
 4858 3388 2E3C FFFF 		moveq #0,%d1
 4858      FEF0 
 4859 338e 2047      		move.b (%a1),%d1
 4860 3390 1085      		lsl.l #8,%d1
 4861               		or.b 57(%a0),%d1
 4862 3392 0839 0002 		cmp.w %d1,%d0
 4862      FFFF FEE0 
 4862      67F6 
 4863 339c 2C3C FFFF 		jgt .L324
 4863      FEF6 
 4864 33a2 2246      		add.l (NKClib_page:w,%pc),%a0
 4865 33a4 1281      		clr.b 8(%a0)
 4866               	.L359:
 4867 33a6 0839 0002 		clr.b 53(%a2)
 4867      FFFF FEE0 
 4867      67F6 
 4868 33b0 11FC FFD4 		lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
 4868      FEE0 
 4869               		subq.l #1,(%a0)
 4870 33b6 0839 0002 		lea (gLastAbductionFrame:w,%pc),%a0
 4870      FFFF FEE0 
 4870      67F6 
 4871 33c0 11FC FFD2 		move.l (gFrame:w,%pc),(%a0)
 4871      FEE0 
 4872 33c6 2052      		jra .L324
 4873 33c8 D1D3      	.L321:
 4874 33ca 4868 FFFF 		cmp.b #4,%d0
 4875 33ce 2F03      		jne .L324
 4876 33d0 41FA CC92 		move.l %a2,-(%sp)
 4877 33d4 2F48 0034 		moveq #0,%d1
 4878 33d8 4E90      		move.b (listDynDefender+12:w,%pc),%d1
 4879               		lsl.l #8,%d1
 4880 33da 0839 0002 		moveq #0,%d0
 4880      FFFF FEE0 
 4880      67F6 
 4881 33e4 11FC FFD4 		move.b (listDynDefender+13:w,%pc),%d0
 4881      FEE0 
 4882 33ea 2212      		or.l %d1,%d0
 4883               		move.w %d0,%a0
 4884 33ec 0839 0002 		move.l %a0,-(%sp)
 4884      FFFF FEE0 
 4884      67F6 
 4885 33f6 327C FEF2 		moveq #0,%d1
68K GAS  file.s 			page 94


 4886 33fa 1284      		move.b (listDynDefender+10:w,%pc),%d1
 4887               		lsl.l #8,%d1
 4888 33fc 0839 0002 		moveq #0,%d0
 4888      FFFF FEE0 
 4888      67F6 
 4889 3406 2247      		move.b (listDynDefender+11:w,%pc),%d0
 4890 3408 1285      		or.l %d1,%d0
 4891               		move.w %d0,%a0
 4892 340a 0839 0002 		add.l (%a6),%a0
 4892      FFFF FEE0 
 4892      67F6 
 4893 3414 2246      		move.l %a0,-(%sp)
 4894 3416 1281      		move.l 62(%sp),%a1
 4895 3418 2F12      		jsr (%a1)
 4896 341a 2F03      		lea (12,%sp),%sp
 4897 341c 206F 003C 		tst.l %d0
 4898 3420 4E90      		jne .L312
 4899 3422 41FA 0000 		move.b 53(%a2),%d0
 4900 3426 2A08      		cmp.b #2,%d0
 4901 3428 4FEF 0010 		jeq .L326
 4902 342c 7600      		cmp.b #3,%d0
 4903 342e 2F48 003C 		jeq .L327
 4904 3432 43FA 0000 		cmp.b #1,%d0
 4905 3436 2F49 0034 		jne .L324
 4906 343a 2F48 0040 		move.l %d2,%d0
 4907 343e 41FA D066 		add.l %d2,%d0
 4908 3442 2F48 0044 		add.l %d0,%d0
 4909               		add.l %d2,%d0
 4910 3446 206F 0034 		lsl.l #3,%d0
 4911 344a B690      		sub.l %d2,%d0
 4912 344c 6D00 011A 		add.l %d0,%d0
 4913 3450 4CDF 5CFC 		lea (%a3,%d0.l),%a0
 4914 3454 4FEF 0020 		lea (12,%a0),%a1
 4915 3458 4E75      		moveq #0,%d0
 4916               		move.b (%a1),%d0
 4917 345a 206F 0030 		lsl.l #8,%d0
 4918 345e 2210      		or.b 13(%a0),%d0
 4919               		ext.l %d0
 4920 3460 0839 0002 		moveq #56,%d4
 4920      FFFF FEE0 
 4920      67F6 
 4921 346a 11C1 FEF2 		add.l %a0,%d4
 4922               		move.l %d4,%a1
 4923 346e 0839 0002 		moveq #0,%d1
 4923      FFFF FEE0 
 4923      67F6 
 4924 3478 E041      		move.b (%a1),%d1
 4925 347a 11C1 FEF0 		lsl.l #8,%d1
 4926               		or.b 1(%a1),%d1
 4927 347e 0839 0002 		move.w %d1,%d7
 4927      FFFF FEE0 
 4927      67F6 
 4928 3488 11C0 FEF6 		ext.l %d7
 4929 348c 2242      		moveq #16,%d3
 4930 348e 2211      		add.l %a0,%d3
 4931               		move.l %d3,%a1
 4932 3490 0839 0002 		moveq #0,%d1
68K GAS  file.s 			page 95


 4932      FFFF FEE0 
 4932      67F6 
 4933 349a 11C1 FEEA 		move.b (%a1),%d1
 4934               		lsl.l #8,%d1
 4935 349e 0839 0002 		or.b 1(%a1),%d1
 4935      FFFF FEE0 
 4935      67F6 
 4936 34a8 11FC 0010 		move.w %d1,%d5
 4936      FEE0 
 4937 34ae 5280      		moveq #15,%d6
 4938 34b0 6000 FE2A 		lsr.w %d6,%d5
 4939               		add.w %d5,%d1
 4940 34b4 206F 0030 		asr.w #1,%d1
 4941 34b8 2210      		move.l %d7,%a1
 4942               		sub.w %d1,%a1
 4943 34ba 0839 0002 		cmp.l %d0,%a1
 4943      FFFF FEE0 
 4943      67F6 
 4944 34c4 11C1 FEF2 		jlt .L324
 4945               		lea (54,%a0),%a1
 4946 34c8 0839 0002 		moveq #0,%d0
 4946      FFFF FEE0 
 4946      67F6 
 4947 34d2 E041      		move.b (%a1),%d0
 4948 34d4 11C1 FEF0 		lsl.l #8,%d0
 4949               		or.b 55(%a0),%d0
 4950 34d8 0839 0002 		move.w %d0,%a1
 4950      FFFF FEE0 
 4950      67F6 
 4951 34e2 11C0 FEF6 		move.l %a1,-(%sp)
 4952 34e6 2242      		lea (getTerrainY:w,%pc),%a1
 4953 34e8 2211      		move.l %a0,46(%sp)
 4954               		jsr (%a1)
 4955 34ea 0839 0002 		addq.l #4,%sp
 4955      FFFF FEE0 
 4955      67F6 
 4956 34f4 11C1 FEEA 		move.l %d0,%d0
 4957               		jpl .L362
 4958 34f8 0839 0002 		addq.l #1,%d0
 4958      FFFF FEE0 
 4958      67F6 
 4959 3502 11FC 0010 	.L362:
 4959      FEE0 
 4960 3508 5280      		asr.l #1,%d0
 4961 350a 6000 FDDE 		lea (gTerrainOffsetY:w,%pc),%a1
 4962               		add.w (%a1),%d0
 4963 350e 206F 0030 		move.w %d0,%d1
 4964 3512 2010      		lsr.w #8,%d1
 4965               		move.l %d4,%a1
 4966 3514 0839 0002 		move.b %d1,(%a1)
 4966      FFFF FEE0 
 4966      67F6 
 4967 351e 11C0 FEF2 		move.b %d0,1(%a1)
 4968               		move.l 42(%sp),%a0
 4969 3522 0839 0002 		lea (14,%a0),%a0
 4969      FFFF FEE0 
 4969      67F6 
68K GAS  file.s 			page 96


 4970 352c E040      		clr.b (%a0)
 4971 352e 11C0 FEF0 		clr.b 1(%a0)
 4972               		move.l %d3,%a0
 4973 3532 0839 0002 		st (%a0)
 4973      FFFF FEE0 
 4973      67F6 
 4974 353c 11C1 FEF6 		st 1(%a0)
 4975 3540 2242      		move.b #2,53(%a2)
 4976 3542 2011      		jra .L324
 4977               	.L326:
 4978 3544 0839 0002 		move.l %d2,%a0
 4978      FFFF FEE0 
 4978      67F6 
 4979 354e 11C0 FEEA 		add.l %d2,%a0
 4980               		add.l %a0,%a0
 4981 3552 0839 0002 		move.l %a0,%d0
 4981      FFFF FEE0 
 4981      67F6 
 4982 355c 11FC 0010 		add.l %d2,%d0
 4982      FEE0 
 4983 3562 5281      		lsl.l #3,%d0
 4984 3564 6000 FD92 		move.l %d0,%a0
 4985               		sub.l %d2,%a0
 4986 3568 2245      		add.l %a0,%a0
 4987 356a 1011      		lea (%a3,%a0.l),%a0
 4988 356c 0C00 0001 		lea (12,%a0),%a1
 4989 3570 6700 014A 		moveq #0,%d0
 4990 3574 0C00 0004 		move.b (%a1),%d0
 4991 3578 6600 0116 		lsl.l #8,%d0
 4992 357c 206F 0030 		or.b 13(%a0),%d0
 4993 3580 2C10      		lea (56,%a0),%a1
 4994 3582 2803      		moveq #0,%d1
 4995 3584 D883      		move.b (%a1),%d1
 4996 3586 D884      		lsl.l #8,%d1
 4997 3588 D883      		or.b 57(%a0),%d1
 4998 358a E78C      		cmp.w %d1,%d0
 4999 358c 9883      		jgt .L324
 5000 358e D884      		clr.w %d1
 5001 3590 D8AF 0040 		move.b 18(%a2),%d1
 5002 3594 307C 000A 		move.l (gRadarScreenPosY:w,%pc),%d0
 5003 3598 D1C4      		sub.w %d1,%d0
 5004 359a 7000      		move.w %d0,%d1
 5005 359c 1010      		lsr.w #8,%d1
 5006 359e E188      		move.b %d1,(%a1)
 5007 35a0 8028 0001 		move.b %d0,57(%a0)
 5008 35a4 3040      		lea (14,%a0),%a1
 5009 35a6 2242      		clr.b (%a1)
 5010 35a8 2F11      		clr.b 15(%a0)
 5011 35aa 4868 E0C0 		lea (16,%a0),%a1
 5012 35ae 4E94      		moveq #0,%d3
 5013 35b0 508F      		move.b (gUpSpeed+2:w,%pc),%d3
 5014 35b2 4878 0FA0 		move.b %d3,(%a1)
 5015 35b6 2F00      		moveq #0,%d1
 5016 35b8 4E96      		move.b (gUpSpeed+3:w,%pc),%d1
 5017 35ba 508F      		move.b %d1,17(%a0)
 5018 35bc 2E00      		move.b #3,53(%a2)
 5019 35be DE86      		lea (74,%a0),%a0
68K GAS  file.s 			page 97


 5020 35c0 307C 000C 		moveq #0,%d4
 5021 35c4 D1C4      		move.b (%a0),%d4
 5022 35c6 7000      		lsl.w #8,%d4
 5023 35c8 1010      		swap %d4
 5024 35ca E188      		clr.w %d4
 5025 35cc 8028 0001 		moveq #0,%d0
 5026 35d0 3040      		move.b 1(%a0),%d0
 5027 35d2 2F08      		swap %d0
 5028 35d4 2013      		clr.w %d0
 5029 35d6 5B80      		or.l %d0,%d4
 5030 35d8 2F00      		moveq #0,%d0
 5031 35da 4E94      		move.b 2(%a0),%d0
 5032 35dc 508F      		lsl.l #8,%d0
 5033 35de 4A80      		or.l %d4,%d0
 5034 35e0 6C06      		or.b 3(%a0),%d0
 5035 35e2 0680 0000 		move.l %d0,%a0
 5035      00FF 
 5036               		move.b #3,53(%a0)
 5037 35e8 E080      		move.b %d3,16(%a0)
 5038 35ea 2812      		move.b %d1,17(%a0)
 5039 35ec 5A84      		jra .L324
 5040 35ee D880      	.L327:
 5041 35f0 BE86      		move.l %d2,%d0
 5042 35f2 6C18      		add.l %d2,%d0
 5043 35f4 42A7      		add.l %d0,%d0
 5044 35f6 2F07      		add.l %d2,%d0
 5045 35f8 487A 0000 		lsl.l #3,%d0
 5046 35fc 4878 00D2 		sub.l %d2,%d0
 5047 3600 42A7      		add.l %d0,%d0
 5048 3602 206F 0058 		lea (%a3,%d0.l),%a0
 5049 3606 4E90      		lea (12,%a0),%a1
 5050 3608 4FEF 0014 		moveq #0,%d0
 5051               		move.b (%a1),%d0
 5052               		lsl.l #8,%d0
 5053 360c 0839 0002 		or.b 13(%a0),%d0
 5053      FFFF FEE0 
 5053      67F6 
 5054 3616 11C7 FEF2 		lea (56,%a0),%a1
 5055               		moveq #0,%d1
 5056 361a 0839 0002 		move.b (%a1),%d1
 5056      FFFF FEE0 
 5056      67F6 
 5057 3624 E047      		lsl.l #8,%d1
 5058 3626 11C7 FEF0 		or.b 57(%a0),%d1
 5059               		cmp.w %d1,%d0
 5060 362a 0839 0002 		jlt .L324
 5060      FFFF FEE0 
 5060      67F6 
 5061 3634 11C4 FEF6 		move.b #4,53(%a2)
 5062 3638 2245      		move.l (NKClib_page:w,%pc),%a1
 5063 363a 4A29 0035 		clr.b 8(%a1,%a0.l)
 5064 363e 675A      		lea (74,%a0),%a0
 5065               		moveq #0,%d1
 5066 3640 0839 0002 		move.b (%a0),%d1
 5066      FFFF FEE0 
 5066      67F6 
 5067 364a 11FC 0004 		lsl.w #8,%d1
68K GAS  file.s 			page 98


 5067      FF40 
 5068               		swap %d1
 5069 3650 0839 0002 		clr.w %d1
 5069      FFFF FEE0 
 5069      67F6 
 5070 365a 11FC FFF9 		moveq #0,%d0
 5070      FEE0 
 5071               		move.b 1(%a0),%d0
 5072 3660 0839 0002 		swap %d0
 5072      FFFF FEE0 
 5072      67F6 
 5073 366a 11FC FFFE 		clr.w %d0
 5073      FEE0 
 5074               		or.l %d0,%d1
 5075 3670 0839 0002 		moveq #0,%d0
 5075      FFFF FEE0 
 5075      67F6 
 5076 367a 11FC FFFD 		move.b 2(%a0),%d0
 5076      FEE0 
 5077               		lsl.l #8,%d0
 5078               		or.l %d1,%d0
 5079 3680 0839 0002 		or.b 3(%a0),%d0
 5079      FFFF FEE0 
 5079      67F6 
 5080 368a 11FC 0001 		move.l %d0,%a0
 5080      FF40 
 5081               		move.b #4,53(%a0)
 5082 3690 5283      		clr.b 8(%a1,%d0.l)
 5083 3692 704E      		lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
 5084 3694 DA80      		subq.l #1,(%a0)
 5085 3696 6000 FDAE 		lea (gLastAbductionFrame:w,%pc),%a0
 5086               		move.l (gFrame:w,%pc),(%a0)
 5087               		lea (gGameStats:w,%pc),%a0
 5088 369a 0839 0002 		moveq #0,%d0
 5088      FFFF FEE0 
 5088      67F6 
 5089 36a4 11FC 0001 		move.b (gGameStats+16:w,%pc),%d0
 5089      FF40 
 5090               		lsl.w #8,%d0
 5091 36aa 0839 0002 		swap %d0
 5091      FFFF FEE0 
 5091      67F6 
 5092 36b4 11FC FFA8 		clr.w %d0
 5092      FEE0 
 5093 36ba 60C4      		moveq #0,%d1
 5094               		move.b (gGameStats+17:w,%pc),%d1
 5095 36bc 2C03      		swap %d1
 5096 36be DC83      		clr.w %d1
 5097 36c0 DC86      		or.l %d0,%d1
 5098 36c2 DC83      		moveq #0,%d0
 5099 36c4 E78E      		move.b (gGameStats+18:w,%pc),%d0
 5100 36c6 9C83      		lsl.l #8,%d0
 5101 36c8 DC86      		or.l %d0,%d1
 5102 36ca DCAF 003C 		moveq #0,%d0
 5103 36ce 307C 000A 		move.b (gGameStats+19:w,%pc),%d0
 5104 36d2 D1C6      		or.l %d1,%d0
 5105 36d4 7000      		subq.l #1,%d0
68K GAS  file.s 			page 99


 5106 36d6 1010      		move.l %d0,%d1
 5107 36d8 E188      		clr.w %d1
 5108 36da 8028 0001 		swap %d1
 5109 36de 3040      		lsr.w #8,%d1
 5110 36e0 226F 0038 		move.b %d1,16(%a0)
 5111 36e4 D1D1      		move.l %d0,%d1
 5112 36e6 2242      		clr.w %d1
 5113 36e8 2F11      		swap %d1
 5114 36ea 4868 E0C0 		move.b %d1,17(%a0)
 5115 36ee 4E94      		move.l %d0,%d1
 5116 36f0 508F      		lsr.l #8,%d1
 5117 36f2 4878 0FA0 		move.b %d1,18(%a0)
 5118 36f6 2F00      		move.b %d0,19(%a0)
 5119 36f8 4E96      	#APP
 5120 36fa 508F      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5121 36fc 2800      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5122 36fe 206F 0030 	| 0 "" 2
 5123 3702 D890      	#NO_APP
 5124 3704 307C 000C 		move.b #-112,-270.w
 5125 3708 D1C6      	#APP
 5126 370a 7000      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5127 370c 1010      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5128 370e E188      	| 0 "" 2
 5129 3710 8028 0001 	#NO_APP
 5130 3714 3240      		move.b #1,-272.w
 5131 3716 2F09      	#APP
 5132 3718 2013      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5133 371a 5B80      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5134 371c 2F00      	| 0 "" 2
 5135 371e 4E94      	#NO_APP
 5136 3720 508F      		move.b #-11,-266.w
 5137 3722 4A80      		jra .L324
 5138 3724 6C06      	.L333:
 5139 3726 0680 0000 		move.l %d3,%a1
 5139      00FF 
 5140               		cmp.b #6,(%a1)
 5141 372c E080      		jne .L332
 5142 372e 2212      		cmp.b #5,53(%a1)
 5143 3730 5A81      		jne .L332
 5144 3732 D081      		move.l %d3,-(%sp)
 5145               		move.l %d5,%a1
 5146 3734 0839 0002 		moveq #0,%d0
 5146      FFFF FEE0 
 5146      67F6 
 5147 373e 11C4 FEF2 		move.b (%a1),%d0
 5148               		lsl.l #8,%d0
 5149 3742 0839 0002 		or.b 1(%a1),%d0
 5149      FFFF FEE0 
 5149      67F6 
 5150 374c E044      		move.w %d0,%a1
 5151 374e 11C4 FEF0 		move.l %a1,-(%sp)
 5152               		move.l %d6,%a1
 5153 3752 0839 0002 		moveq #0,%d0
 5153      FFFF FEE0 
 5153      67F6 
 5154 375c 11C0 FEF6 		move.b (%a1),%d0
 5155               		lsl.l #8,%d0
68K GAS  file.s 			page 100


 5156 3760 0839 0002 		or.b 1(%a1),%d0
 5156      FFFF FEE0 
 5156      67F6 
 5157 376a 11FC FFAA 		ext.l %d0
 5157      FEE0 
 5158               		move.l %d4,%a1
 5159 3770 0839 0002 		pea (%a1,%d0.l)
 5159      FFFF FEE0 
 5159      67F6 
 5160 377a 11FC FFA8 		move.l %a0,54(%sp)
 5160      FEE0 
 5161               		move.l 62(%sp),%a1
 5162 3780 0839 0002 		jsr (%a1)
 5162      FFFF FEE0 
 5162      67F6 
 5163 378a 11FC FFAC 		lea (12,%sp),%sp
 5163      FEE0 
 5164 3790 6000 FEFE 		move.l 42(%sp),%a0
 5165               		tst.l %d0
 5166               		jeq .L332
 5167               		move.l %d3,%d0
 5168               		clr.w %d0
 5169               		swap %d0
 5170 3794 598F      		lsr.w #8,%d0
 5171 3796 2F0A      		move.b %d0,(%a0)
 5172 3798 41FA 0000 		move.l %d3,%d0
 5173 379c 43FA 0000 		clr.w %d0
 5174 37a0 2009      		swap %d0
 5175 37a2 9088      		move.b %d0,1(%a0)
 5176 37a4 E480      		move.l %d3,%d0
 5177 37a6 2F00      		lsr.l #8,%d0
 5178 37a8 42A7      		move.b %d0,2(%a0)
 5179 37aa 2F08      		move.b %d3,3(%a0)
 5180 37ac 41FA 0000 		move.l %d7,%d0
 5181 37b0 4E90      		add.l %d7,%d0
 5182 37b2 41FA CF78 		add.l %d0,%d0
 5183 37b6 4E90      		add.l %d7,%d0
 5184 37b8 41FA CAAA 		lsl.l #3,%d0
 5185 37bc 4E90      		sub.l %d7,%d0
 5186 37be 4FEF 000C 		add.l %d0,%d0
 5187 37c2 45FA 0000 		lea 16(%a4,%d0.l),%a1
 5188 37c6 7001      		clr.b (%a1)
 5189 37c8 B092      		clr.b 1(%a1)
 5190 37ca 6600 0156 		move.b #6,53(%a2)
 5191               		move.l %d3,%a1
 5192 37ce 0839 0002 		move.b #6,53(%a1)
 5192      FFFF FEE0 
 5192      67F6 
 5193 37d8 11FC 0040 		lea (gNoOfEnemiesOnAbduction:w,%pc),%a1
 5193      FEC0 
 5194 37de 4292      		subq.l #1,(%a1)
 5195               	.L332:
 5196 37e0 41FA 0000 		addq.l #1,%d7
 5197 37e4 4210      		moveq #78,%d0
 5198 37e6 4228 0001 		add.l %d0,%d3
 5199 37ea 4228 0002 		jra .L331
 5200 37ee 117C 0003 	.L328:
68K GAS  file.s 			page 101


 5200      0003 
 5201 37f4 4228 0004 		cmp.b #3,%d0
 5202 37f8 4228 0005 		jne .L330
 5203 37fc 4228 0006 		move.l %d2,%d0
 5204 3800 117C 0001 		add.l %d2,%d0
 5204      0007 
 5205 3806 4228 0008 		add.l %d0,%d0
 5206 380a 4228 0009 		add.l %d2,%d0
 5207 380e 4228 000A 		lsl.l #3,%d0
 5208 3812 4228 000B 		sub.l %d2,%d0
 5209 3816 4228 000C 		add.l %d0,%d0
 5210 381a 4228 000D 		lea (%a3,%d0.l),%a0
 5211 381e 4228 000E 		lea (10,%a0),%a1
 5212 3822 4228 000F 		moveq #0,%d1
 5213 3826 4228 0010 		move.b (%a1),%d1
 5214 382a 4228 0011 		lsl.l #8,%d1
 5215 382e 4228 0012 		or.b 11(%a0),%d1
 5216 3832 4228 0013 		move.w %d1,%d7
 5217 3836 117C 0001 		move.l (NKClib_page:w,%pc),46(%sp)
 5217      0014 
 5218 383c 41FA 0000 		tst.b 19(%a2)
 5219 3840 10BC 0030 		jne .L335
 5220 3844 117C 0030 		cmp.w #500,%d1
 5220      0001 
 5221 384a 117C 0030 		jle .L336
 5221      0002 
 5222 3850 117C 0030 	.L360:
 5222      0003 
 5223 3856 4228 0004 		move.l 46(%sp),%a1
 5224 385a 41FA 0000 		clr.b 8(%a1,%a0.l)
 5225 385e 4290      		jra .L336
 5226 3860 41FA 0000 	.L335:
 5227 3864 7001      		cmp.w #89,%d1
 5228 3866 2080      		jle .L360
 5229 3868 41FA DB62 	.L336:
 5230 386c 4E90      		move.l (%a6),76(%sp)
 5231               		moveq #0,%d0
 5232 386e 0839 0002 		move.b (gGameStats+8:w,%pc),%d0
 5232      FFFF FEE0 
 5232      67F6 0839 
 5232      0002 FFFF 
 5232      FEE0 67F6 
 5233 3882 11FC 0006 		lsl.w #8,%d0
 5233      FEE0 
 5234 3888 7001      		swap %d0
 5235 388a B092      		clr.w %d0
 5236 388c 6600 00AC 		moveq #0,%d1
 5237               		move.b (gGameStats+9:w,%pc),%d1
 5238 3890 0839 0002 		swap %d1
 5238      FFFF FEE0 
 5238      67F6 
 5239 389a 11FC 0040 		clr.w %d1
 5239      FEC0 
 5240 38a0 4292      		or.l %d1,%d0
 5241               		moveq #0,%d1
 5242               		move.b (gGameStats+10:w,%pc),%d1
 5243 38a2 0839 0002 		lsl.l #8,%d1
68K GAS  file.s 			page 102


 5243      FFFF FEE0 
 5243      67F6 0839 
 5243      0002 FFFF 
 5243      FEE0 67F6 
 5244 38b6 11FC 0006 		or.l %d0,%d1
 5244      FEE0 
 5245 38bc 7001      		moveq #0,%d0
 5246 38be B092      		move.b (gGameStats+11:w,%pc),%d0
 5247 38c0 6600 0090 		or.l %d0,%d1
 5248               		move.b (gGameStats+20:w,%pc),58(%sp)
 5249 38c4 0839 0002 		moveq #0,%d4
 5249      FFFF FEE0 
 5249      67F6 
 5250 38ce 11FC 0040 		move.b (gGameStats+16:w,%pc),%d4
 5250      FEC0 
 5251 38d4 4292      		lsl.w #8,%d4
 5252               		swap %d4
 5253 38d6 41FA D564 		clr.w %d4
 5254 38da 4E90      		moveq #0,%d0
 5255 38dc 4240      		move.b (gGameStats+17:w,%pc),%d0
 5256               		swap %d0
 5257 38de 0640 0001 		clr.w %d0
 5257      0838 0001 
 5257      FEE0 66F4 
 5257      0640 0001 
 5257      0838 0001 
 5258 3906 41FA 0000 		or.l %d0,%d4
 5259 390a 7038      		moveq #0,%d0
 5260 390c 2080      		move.b (gGameStats+18:w,%pc),%d0
 5261 390e 41FA 0000 		lsl.l #8,%d0
 5262 3912 7078      		or.l %d4,%d0
 5263 3914 2080      		moveq #0,%d3
 5264 3916 41FA 0000 		move.b (gGameStats+19:w,%pc),%d3
 5265 391a 4290      		or.l %d3,%d0
 5266 391c 245F      		move.l %a4,%d6
 5267 391e 588F      		clr.b 59(%sp)
 5268 3920 4E75      		moveq #0,%d3
 5269               		move.l %d2,%a0
 5270               		add.l %d2,%a0
 5271 3922 0839 0002 		add.l %a0,%a0
 5271      FFFF FEE0 
 5271      67F6 
 5272 392c 11FC 0010 		move.l %a0,%d4
 5272      FEC0 
 5273 3932 7001      		add.l %d2,%d4
 5274 3934 2480      		lsl.l #3,%d4
 5275 3936 6000 FEA8 		move.l %d4,%a0
 5276               		sub.l %d2,%a0
 5277               		add.l %a0,%a0
 5278 393a 0839 0002 		add.l %a3,%a0
 5278      FFFF FEE0 
 5278      67F6 
 5279 3944 11FC 0010 		move.l %a0,68(%sp)
 5279      FEC0 
 5280 394a 7001      		move.w #12,%a1
 5281 394c 2480      		add.l %a0,%a1
 5282 394e 6000 FF52 		move.l %a1,72(%sp)
68K GAS  file.s 			page 103


 5283               	.L337:
 5284               		cmp.l 60(%sp),%d3
 5285 3952 0839 0002 		jlt .L342
 5285      FFFF FEE0 
 5285      67F6 
 5286 395c 11FC 0010 		tst.b 59(%sp)
 5286      FEC0 
 5287 3962 7001      		jeq .L330
 5288 3964 2480      		lea (gGameStats:w,%pc),%a0
 5289 3966 6000 FF6E 		move.l %d1,%d3
 5290               		clr.w %d3
 5291               		swap %d3
 5292               		lsr.w #8,%d3
 5293               		move.b %d3,8(%a0)
 5294               		move.l %d1,%d3
 5295 396a 41FA 0000 		clr.w %d3
 5296 396e 43FA 0000 		swap %d3
 5297 3972 2009      		move.b %d3,9(%a0)
 5298 3974 9088      		move.l %d1,%d3
 5299 3976 E480      		lsr.l #8,%d3
 5300 3978 2F00      		move.b %d3,10(%a0)
 5301 397a 42A7      		move.b %d1,11(%a0)
 5302 397c 2F08      		move.b 58(%sp),20(%a0)
 5303 397e 41FA 0000 		move.l %d0,%d1
 5304 3982 4E90      		clr.w %d1
 5305 3984 41FA DA46 		swap %d1
 5306 3988 4E90      		lsr.w #8,%d1
 5307 398a 41FA C8D8 		move.b %d1,16(%a0)
 5308 398e 4E90      		move.l %d0,%d1
 5309               		clr.w %d1
 5310 3990 0839 0002 		swap %d1
 5310      FFFF FEE0 
 5310      67F6 
 5311 399a 11FC 0011 		move.b %d1,17(%a0)
 5311      FEE6 
 5312 39a0 4FEF 000C 		move.l %d0,%d1
 5313 39a4 4E75      		lsr.l #8,%d1
 5314               		move.b %d1,18(%a0)
 5315               		move.b %d0,19(%a0)
 5316               		jra .L330
 5317 0084 4420 4520 	.L342:
 5317      4620 4520 
 5317      4E20 4420 
 5317      4520 5200 
 5318               		move.l %d6,%a0
 5319               		cmp.b #4,(%a0)
 5320               		jne .L338
 5321               		move.l %d3,%a0
 5322               		add.l %d3,%a0
 5323 39a6 4878 0002 		add.l %a0,%a0
 5324 39aa 42A7      		move.l %a0,%d4
 5325 39ac 487A 0000 		add.l %d3,%d4
 5326 39b0 4878 0080 		lsl.l #3,%d4
 5327 39b4 4878 00B0 		move.l %d4,%a0
 5328 39b8 41FA CAEC 		sub.l %d3,%a0
 5329 39bc 4E90      		add.l %a0,%a0
 5330 39be 41FA C662 		lea (%a3,%a0.l),%a0
68K GAS  file.s 			page 104


 5331 39c2 4E90      		lea (10,%a0),%a1
 5332 39c4 4FEF 0014 		moveq #0,%d4
 5333 39c8 43FA D306 		move.b (%a1),%d4
 5334 39cc 4ED1      		lsl.l #8,%d4
 5335               		or.b 11(%a0),%d4
 5336               		move.w %d4,%a1
 5337               		sub.l 76(%sp),%a1
 5338               		move.w %d7,%d4
 5339               		ext.l %d4
 5340 39ce 43FA C652 		cmp.l %a1,%d4
 5341 39d2 4ED1      		jgt .L338
 5342               		moveq #100,%d5
 5343               		add.l %d5,%d4
 5344               		cmp.l %a1,%d4
 5345               		jlt .L338
 5346               		move.l %d6,%a1
 5347 39d4 48E7 383A 		moveq #0,%d4
 5348 39d8 262F 0020 		move.b 18(%a1),%d4
 5349 39dc 2F03      		move.l %d4,54(%sp)
 5350 39de 41FA DD44 		move.l 72(%sp),%a1
 5351 39e2 4E90      		moveq #0,%d5
 5352 39e4 588F      		move.b (%a1),%d5
 5353 39e6 E280      		lsl.l #8,%d5
 5354 39e8 47FA 0000 		or.b 1(%a1),%d5
 5355 39ec D053      		ext.l %d5
 5356               		lea (12,%a0),%a1
 5357 39ee 0839 0002 		move.b (%a1),%d4
 5357      FFFF FEE0 
 5357      67F6 
 5358 39f8 11FC 0000 		lsl.l #8,%d4
 5358      FEF2 
 5359               		or.b 13(%a0),%d4
 5360 39fe 0839 0002 		move.w %d4,%a1
 5360      FFFF FEE0 
 5360      67F6 
 5361 3a08 11FC 0000 		move.l %a1,%d4
 5361      FEF0 
 5362               		sub.l 54(%sp),%d4
 5363 3a0e 0839 0002 		cmp.l %d5,%d4
 5363      FFFF FEE0 
 5363      67F6 
 5364 3a18 11C0 FEF6 		jgt .L338
 5365 3a1c 743F      		add.l 54(%sp),%a1
 5366 3a1e C483      		cmp.l %d5,%a1
 5367 3a20 7040      		jlt .L338
 5368 3a22 9042      		move.l 68(%sp),%a1
 5369 3a24 3400      		add.l 46(%sp),%a1
 5370 3a26 4DFA 0000 		clr.b 8(%a1)
 5371 3a2a 41FA CE4A 		move.b #1,6(%a1)
 5372 3a2e 2808      		move.l %d6,%a1
 5373 3a30 49FA C632 		move.b 22(%a1),%d4
 5374               		addq.b #1,%d4
 5375 3a34 3442      		move.b %d4,22(%a1)
 5376 3a36 4878 01F4 		moveq #0,%d5
 5377 3a3a 4872 3800 		move.b 5(%a1),%d5
 5378 3a3e 2044      		add.l %d5,%d1
 5379 3a40 4E90      		subq.l #1,%d0
68K GAS  file.s 			page 105


 5380 3a42 508F      		tst.b %d4
 5381 3a44 E588      		jeq .L344
 5382 3a46 2036 0800 		lea (gGameStats:w,%pc),%a1
 5383 3a4a E240      		move.l %d1,%d4
 5384 3a4c 3053      		clr.w %d4
 5385 3a4e 4870 0000 		swap %d4
 5386 3a52 2F0A      		lsr.w #8,%d4
 5387 3a54 4E94      		move.b %d4,8(%a1)
 5388 3a56 0642 0040 		move.l %d1,%d4
 5389 3a5a 508F      		clr.w %d4
 5390 3a5c 0C42 023F 		swap %d4
 5391 3a60 6FD2      		move.b %d4,9(%a1)
 5392               		move.l %d1,%d4
 5393 3a62 0839 0002 		lsr.l #8,%d4
 5393      FFFF FEE0 
 5393      67F6 
 5394 3a6c 11FC 0001 		move.b %d4,10(%a1)
 5394      FF40 
 5395 3a72 4CDF 5C1C 		move.b %d1,11(%a1)
 5396 3a76 4E75      		move.b #1,20(%a1)
 5397               		move.l %d0,%d1
 5398               		clr.w %d1
 5399               		swap %d1
 5400               		lsr.w #8,%d1
 5401               		move.b %d1,16(%a1)
 5402 3a78 48E7 3C3A 		move.l %d0,%d1
 5403 3a7c 487A 0000 		clr.w %d1
 5404 3a80 42A7      		swap %d1
 5405 3a82 4878 0001 		move.b %d1,17(%a1)
 5406 3a86 49FA 0000 		move.l %d0,%d1
 5407 3a8a 306C 0002 		lsr.l #8,%d1
 5408 3a8e 2F08      		move.b %d1,18(%a1)
 5409 3a90 47FA 0000 		move.b %d0,19(%a1)
 5410 3a94 326B 0002 		move.l 46(%sp),%a1
 5411 3a98 2F09      		add.l %a0,%a1
 5412 3a9a 4878 0001 		clr.b 8(%a1)
 5413 3a9e 45FA DB10 		move.b #1,6(%a1)
 5414 3aa2 4E92      		move.b #4,53(%a0)
 5415 3aa4 2040      		lea (74,%a0),%a0
 5416 3aa6 43FA 0000 		moveq #0,%d1
 5417 3aaa 2280      		move.b (%a0),%d1
 5418 3aac 43FA 0000 		lsl.w #8,%d1
 5419 3ab0 2009      		swap %d1
 5420 3ab2 2209      		clr.w %d1
 5421 3ab4 4241      		moveq #0,%d0
 5422 3ab6 4841      		move.b 1(%a0),%d0
 5423 3ab8 E049      		swap %d0
 5424 3aba 1141 001D 		clr.w %d0
 5425 3abe 2209      		or.l %d0,%d1
 5426 3ac0 4241      		moveq #0,%d0
 5427 3ac2 4841      		move.b 2(%a0),%d0
 5428 3ac4 1141 001E 		lsl.l #8,%d0
 5429 3ac8 2209      		or.l %d1,%d0
 5430 3aca E089      		or.b 3(%a0),%d0
 5431 3acc 1141 001F 		move.l %d0,%a0
 5432 3ad0 1140 0020 		tst.l %d0
 5433 3ad4 43FA 0000 		jeq .L339
68K GAS  file.s 			page 106


 5434 3ad8 2009      		move.b #5,53(%a0)
 5435 3ada 2209      		move.b (gFallSpeed+2:w,%pc),16(%a0)
 5436 3adc 4241      		move.b (gFallSpeed+3:w,%pc),17(%a0)
 5437 3ade 4841      		moveq #0,%d0
 5438 3ae0 E049      		move.b 54(%a0),%d0
 5439 3ae2 1141 0021 		lsl.l #8,%d0
 5440 3ae6 2209      		or.b 55(%a0),%d0
 5441 3ae8 4241      		move.w %d0,%a1
 5442 3aea 4841      		move.l %a1,-(%sp)
 5443 3aec 1141 0022 		lea (getTerrainY:w,%pc),%a1
 5444 3af0 2209      		move.l %a0,46(%sp)
 5445 3af2 E089      		jsr (%a1)
 5446 3af4 1141 0023 		addq.l #4,%sp
 5447 3af8 1140 0024 		move.w %d0,%d1
 5448 3afc 4228 001C 		lsr.w #8,%d1
 5449 3b00 487A 0000 		move.l 42(%sp),%a0
 5450 3b04 42A7      		move.b %d1,56(%a0)
 5451 3b06 4878 0001 		move.b %d0,57(%a0)
 5452 3b0a 302C 0002 	.L339:
 5453 3b0e 0640 FFEC 		move.l %d3,%d0
 5454 3b12 3040      		add.l %d3,%d0
 5455 3b14 2F08      		move.l %d0,%d1
 5456 3b16 326B 0002 		add.l %d0,%d1
 5457 3b1a 2F09      		add.l %d3,%d1
 5458 3b1c 4878 0002 		lsl.l #3,%d1
 5459 3b20 4E92      		sub.l %d3,%d1
 5460 3b22 2040      		add.l %d1,%d1
 5461 3b24 43FA 0000 		tst.b 20(%a3,%d1.l)
 5462 3b28 2280      		jeq .L345
 5463 3b2a 43FA 0000 		moveq #10,%d7
 5464 3b2e 2009      	.L340:
 5465 3b30 2209      		moveq #0,%d4
 5466 3b32 4241      		add.l %d0,%d0
 5467 3b34 4841      		add.l %d3,%d0
 5468 3b36 E049      		lsl.l #3,%d0
 5469 3b38 1141 001D 		sub.l %d3,%d0
 5470 3b3c 2209      		move.l %d0,%d3
 5471 3b3e 4241      		add.l %d0,%d3
 5472 3b40 4841      		lea (%a4,%d3.l),%a0
 5473 3b42 1141 001E 		moveq #12,%d6
 5474 3b46 2209      		add.l %a0,%d6
 5475 3b48 E089      		moveq #10,%d3
 5476 3b4a 1141 001F 		add.l %a0,%d3
 5477 3b4e 1140 0020 	.L341:
 5478 3b52 43FA 0000 		lea (getRandom:w,%pc),%a0
 5479 3b56 2409      		move.l %a0,42(%sp)
 5480 3b58 2A09      		jsr (%a0)
 5481 3b5a 4245      		move.l %d0,%d5
 5482 3b5c 4845      		move.l 42(%sp),%a0
 5483 3b5e E04D      		jsr (%a0)
 5484 3b60 1145 0021 		pea (SPRITE_DEBRIS_SMALL:w,%pc)
 5485 3b64 2809      		moveq #-50,%d1
 5486 3b66 4244      		add.l %d1,%d0
 5487 3b68 4844      		move.l %d0,%d0
 5488 3b6a 7000      		jpl .L363
 5489 3b6c 4600      		addq.l #1,%d0
 5490 3b6e C880      	.L363:
68K GAS  file.s 			page 107


 5491 3b70 1144 0022 		asr.l #1,%d0
 5492 3b74 2609      		addq.l #1,%d0
 5493 3b76 E08B      		move.w %d0,%a0
 5494 3b78 C680      		move.l %a0,-(%sp)
 5495 3b7a 1143 0023 		move.w #-49,%a0
 5496 3b7e C480      		add.l %d5,%a0
 5497 3b80 1142 0024 		move.w %a0,%a0
 5498 3b84 4228 0001 		move.l %a0,-(%sp)
 5499 3b88 4228 0002 		move.l %d6,%a1
 5500 3b8c 4228 0003 		moveq #0,%d0
 5501 3b90 117C 0002 		move.b (%a1),%d0
 5501      0004 
 5502 3b96 4FEF 0030 		lsl.l #8,%d0
 5503 3b9a 487A 0000 		or.b 1(%a1),%d0
 5504 3b9e 42A7      		move.w %d0,%a0
 5505 3ba0 4878 0001 		move.l %a0,-(%sp)
 5506 3ba4 2014      		move.l %d3,%a1
 5507 3ba6 0640 FFEC 		moveq #0,%d0
 5508 3baa 3040      		move.b (%a1),%d0
 5509 3bac 2F08      		lsl.l #8,%d0
 5510 3bae 2013      		or.b 1(%a1),%d0
 5511 3bb0 3240      		sub.w 2(%a6),%d0
 5512 3bb2 2F09      		move.w %d0,%a0
 5513 3bb4 4878 0002 		move.l %a0,-(%sp)
 5514 3bb8 4E92      		pea 5.w
 5515 3bba 2040      		lea (addDynObj:w,%pc),%a0
 5516 3bbc 43FA 0000 		jsr (%a0)
 5517 3bc0 2280      		move.l %d0,%a1
 5518 3bc2 43FA 0000 		move.b %d7,21(%a1)
 5519 3bc6 2009      		addq.l #1,%d4
 5520 3bc8 2209      		lea (24,%sp),%sp
 5521 3bca 4241      		cmp.l %d7,%d4
 5522 3bcc 4841      		jne .L341
 5523 3bce E049      		jra .L330
 5524 3bd0 1141 001D 	.L345:
 5525 3bd4 2209      		moveq #6,%d7
 5526 3bd6 4241      		jra .L340
 5527 3bd8 4841      	.L344:
 5528 3bda 1141 001E 		move.b #1,58(%sp)
 5529 3bde 2209      		move.b #1,59(%sp)
 5530 3be0 E089      	.L338:
 5531 3be2 1141 001F 		addq.l #1,%d3
 5532 3be6 1140 0020 		moveq #78,%d4
 5533 3bea 1145 0021 		add.l %d4,%d6
 5534 3bee 1144 0022 		jra .L337
 5536 3bf6 1142 0024 		.section	.rodata.str1.1
 5537 3bfa 4228 0001 	.LC13:
 5538 3bfe 4228 0002 		.string	"e"
 5539 3c02 4228 0003 		.text
 5540 3c06 117C 0001 		.align	2
 5540      0004 
 5541 3c0c 41FA 0000 		.globl	updateRadar
 5543 3c12 41FA 0000 	updateRadar:
 5544 3c16 20BC FFFF 		lea (-32,%sp),%sp
 5544      FC19 
 5545 3c1c 41FA 0000 		movem.l #16186,-(%sp)
 5546 3c20 7000      	#APP
68K GAS  file.s 			page 108


 5547 3c22 103A 0000 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5548 3c26 E148      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5549 3c28 4840      	| 0 "" 2
 5550 3c2a 4240      	#NO_APP
 5551 3c2c 7400      		move.b #1,-288.w
 5552 3c2e 143A 0000 		lea (gRadarScreenPosY:w,%pc),%a2
 5553 3c32 4842      		lea (gRadarScreenSizeY:w,%pc),%a3
 5554 3c34 4242      		move.l (%a2),%d0
 5555 3c36 8082      		add.l (%a3),%d0
 5556 3c38 7400      		subq.l #3,%d0
 5557 3c3a 143A 0000 		lea (gRadarScreenPosX:w,%pc),%a0
 5558 3c3e E18A      		move.l %a0,48(%sp)
 5559 3c40 8480      		lea (gRadarScreenSizeX:w,%pc),%a1
 5560 3c42 7000      		move.l %a1,%d2
 5561 3c44 103A 0000 	.L365:
 5562 3c48 8480      		move.l (%a2),%a0
 5563 3c4a D482      		add.l (%a3),%a0
 5564 3c4c 2602      		cmp.l %a0,%d0
 5565 3c4e 5A83      		jle .L366
 5566 3c50 2003      		moveq #-12,%d0
 5567 3c52 4240      		add.l %a0,%d0
 5568 3c54 4840      	.L367:
 5569 3c56 E048      		move.l (%a2),%d1
 5570 3c58 1140 0010 		move.l %d1,%a0
 5571 3c5c 2003      		add.l (%a3),%a0
 5572 3c5e 4240      		subq.l #2,%a0
 5573 3c60 4840      		cmp.l %a0,%d0
 5574 3c62 1140 0011 		jlt .L368
 5575 3c66 2003      	.L369:
 5576 3c68 E088      		move.l (%a2),%d0
 5577 3c6a 1140 0012 		addq.l #1,%d0
 5578 3c6e 1143 0013 		cmp.l %d0,%d1
 5579 3c72 4FEF 0018 		jle .L370
 5580 3c76 7800      	#APP
 5581 3c78 2848      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5582 3c7a 47FA C3A6 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5583               	| 0 "" 2
 5584 3c7e B883      	#NO_APP
 5585 3c80 6D00 00DA 		move.b #0,-288.w
 5586 3c84 487A 0000 		move.l 48(%sp),%a0
 5587 3c88 42A7      		move.l (%a0),%d3
 5588 3c8a 42A7      		move.l %d2,%a1
 5589 3c8c 4878 0078 		move.l (%a1),%d5
 5590 3c90 4878 26C4 		lea (gXPosWorld:w,%pc),%a1
 5591 3c94 4878 0004 		lea (__mulsi3:w,%pc),%a4
 5592 3c98 4E92      		move.l %d5,-(%sp)
 5593 3c9a 2040      		move.l %a1,60(%sp)
 5594 3c9c 117C 0007 		move.l (%a1),%d0
 5594      0012 
 5595 3ca2 117C 0001 		add.l #-8000,%d0
 5595      0014 
 5596 3ca8 117C FFFA 		move.l %d0,-(%sp)
 5596      0005 
 5597 3cae 2002      		jsr (%a4)
 5598 3cb0 5C80      		addq.l #8,%sp
 5599 3cb2 D080      		move.l %d0,%d6
 5600 3cb4 2200      		lea (__divsi3:w,%pc),%a6
68K GAS  file.s 			page 109


 5601 3cb6 4241      		pea 4000.w
 5602 3cb8 4841      		move.l %d0,-(%sp)
 5603 3cba E049      		jsr (%a6)
 5604 3cbc 1941 0010 		addq.l #8,%sp
 5605 3cc0 2200      		move.l %d0,%d4
 5606 3cc2 4241      		add.l %d3,%d4
 5607 3cc4 4841      		moveq #9,%d0
 5608 3cc6 1941 0011 		lsl.l %d0,%d5
 5609 3cca 2200      		pea 4000.w
 5610 3ccc E089      		move.l %d5,%a0
 5611 3cce 1941 0012 		pea (%a0,%d6.l)
 5612 3cd2 1940 0013 		jsr (%a6)
 5613 3cd6 4FEF 0018 		addq.l #8,%sp
 5614 3cda 7632      		add.l %d0,%d3
 5615 3cdc 4DFA DA46 		move.w 2(%a2),%d1
 5616 3ce0 49FA 0000 		add.w 2(%a3),%d1
 5617               		subq.w #1,%d1
 5618 3ce4 4E93      	#APP
 5619 3ce6 2400      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5620 3ce8 D480      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5621 3cea D482      	| 0 "" 2
 5622 3cec D480      	#NO_APP
 5623 3cee D482      		move.w #-270,%a1
 5624 3cf0 D482      		move.b %d4,(%a1)
 5625 3cf2 9480      	#APP
 5626 3cf4 D482      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5627 3cf6 0682 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5627      1FA4 
 5628 3cfc 2F02      	| 0 "" 2
 5629 3cfe 4E96      	#NO_APP
 5630 3d00 588F      		move.w %d4,%d5
 5631 3d02 487A 0000 		asr.w #8,%d5
 5632 3d06 42A7      		move.l #-272,%d7
 5633 3d08 42A7      		move.l %d7,%a0
 5634 3d0a 3214      		move.b %d5,(%a0)
 5635 3d0c 0641 FFF6 	#APP
 5636 3d10 E280      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5637 3d12 D240      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5638 3d14 3241      	| 0 "" 2
 5639 3d16 2F09      	#NO_APP
 5640 3d18 3042      		move.l #-266,%d6
 5641 3d1a 2F08      		move.l %d6,%a1
 5642 3d1c 4878 0006 		move.b %d1,(%a1)
 5643 3d20 4E92      	#APP
 5644 3d22 2040      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5645 3d24 2003      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5646 3d26 4240      	| 0 "" 2
 5647 3d28 4840      	#NO_APP
 5648 3d2a E048      		move.b #-44,-288.w
 5649 3d2c 1140 0001 	#APP
 5650 3d30 2003      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5651 3d32 4240      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5652 3d34 4840      	| 0 "" 2
 5653 3d36 1140 0002 	#NO_APP
 5654 3d3a 2003      		move.b #-46,-288.w
 5655 3d3c E088      		move.l (%a2),%a0
 5656 3d3e 1140 0003 		add.l (%a3),%a0
68K GAS  file.s 			page 110


 5657 3d42 1143 0004 		pea -1(%a0)
 5658 3d46 5283      		move.l %d3,-(%sp)
 5659 3d48 4FEF 0018 		lea (GDP_DRAWTO:w,%pc),%a0
 5660 3d4c 703C      		move.l %a0,52(%sp)
 5661 3d4e B083      		jsr (%a0)
 5662 3d50 6692      	#APP
 5663 3d52 43FA D0E8 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5664 3d56 4CDF 5C3C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5665 3d5a 4ED1      	| 0 "" 2
 5666               	#NO_APP
 5667 3d5c 4E93      		move.b #-44,-288.w
 5668 3d5e 487A 0000 		move.l (%a2),%d1
 5669 3d62 42A7      	#APP
 5670 3d64 42A7      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5671 3d66 4878 0062 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5672 3d6a C1FC 0026 	| 0 "" 2
 5673 3d6e 0640 1F40 	#NO_APP
 5674 3d72 3040      		move.w #-270,%a1
 5675 3d74 2F08      		move.b %d4,(%a1)
 5676 3d76 4878 0004 	#APP
 5677 3d7a 4E92      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5678 3d7c 2040      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5679 3d7e 117C 0007 	| 0 "" 2
 5679      0012 
 5680 3d84 117C 0001 	#NO_APP
 5680      0014 
 5681 3d8a 117C FFFA 		move.l %d7,%a1
 5681      0005 
 5682 3d90 5284      		move.b %d5,(%a1)
 5683 3d92 4FEF 0018 	#APP
 5684 3d96 6000 FEE6 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5685               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5686               	| 0 "" 2
 5687               	#NO_APP
 5688               		move.l %d6,%a1
 5689               		move.b %d1,(%a1)
 5690 3d9a 598F      		move.l (%a2),-(%sp)
 5691 3d9c 48E7 3F3A 		move.l %d3,-(%sp)
 5692 3da0 41FA 0000 		move.l 60(%sp),%a0
 5693 3da4 7031      		jsr (%a0)
 5694 3da6 B090      		lea (listDynDefender:w,%pc),%a0
 5695 3da8 6C00 0184 		move.l %a0,%d5
 5696 3dac 45FA 0000 		lea (16,%sp),%sp
 5697 3db0 41FA 0000 		moveq #0,%d3
 5698 3db4 2252      		move.l %a0,60(%sp)
 5699 3db6 B3D0      		lea (gNoOfDynObj:w,%pc),%a1
 5700 3db8 6C00 0174 		move.l %a1,52(%sp)
 5701 3dbc 41FA 0000 		move.l %a0,64(%sp)
 5702 3dc0 2010      		lea (DebugPrintPos:w,%pc),%a0
 5703 3dc2 D0BA 0000 		move.l %a0,68(%sp)
 5704 3dc6 41FA 0000 	.L371:
 5705 3dca B090      		move.l 52(%sp),%a0
 5706 3dcc 6C00 0160 		cmp.l (%a0),%d3
 5707 3dd0 4DFA 0000 		jlt .L379
 5708 3dd4 2416      		movem.l (%sp)+,#23804
 5709 3dd6 41FA C24A 		lea (32,%sp),%sp
 5710 3dda 4E90      		rts
68K GAS  file.s 			page 111


 5711 3ddc 2F00      	.L366:
 5712 3dde 2F02      		move.l 48(%sp),%a0
 5713 3de0 41FA CABE 		move.l (%a0),%d1
 5714 3de4 4E90      	#APP
 5715 3de6 508F      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5716 3de8 49FA C9DA 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5717 3dec 4878 0064 	| 0 "" 2
 5718 3df0 2F00      	#NO_APP
 5719 3df2 4E94      		move.b %d1,-270.w
 5720 3df4 508F      	#APP
 5721 3df6 2600      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5722 3df8 2400      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5723 3dfa D480      	| 0 "" 2
 5724 3dfc 2042      	#NO_APP
 5725 3dfe D1C2      		asr.w #8,%d1
 5726 3e00 2008      		move.b %d1,-272.w
 5727 3e02 D083      	#APP
 5728 3e04 E788      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5729 3e06 2040      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5730 3e08 91C3      	| 0 "" 2
 5731 3e0a D1C8      	#NO_APP
 5732 3e0c 47FA 0000 		move.b %d0,-266.w
 5733 3e10 0C30 0004 		move.l %d2,%a1
 5733      B800 
 5734 3e16 6600 0116 		move.l (%a1),%d1
 5735 3e1a 41F3 8800 	#APP
 5736 3e1e 4A28 0035 	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5737 3e22 6600 010A 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5738 3e26 2C16      	| 0 "" 2
 5739 3e28 2C4B      	#NO_APP
 5740 3e2a 7800      		move.b %d1,-278.w
 5741 3e2c 72FF      	#APP
 5742 3e2e 2A3C 000F 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5742      423F 
 5743 3e34 41E8 000A 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5744               	| 0 "" 2
 5745 3e38 B886      	#NO_APP
 5746 3e3a 6D00 00FA 		move.b #16,-288.w
 5747 3e3e 2002      		addq.l #1,%d0
 5748 3e40 D082      		jra .L365
 5749 3e42 D083      	.L368:
 5750 3e44 E788      		move.l 48(%sp),%a0
 5751 3e46 2240      		move.l (%a0),%d1
 5752 3e48 93C3      	#APP
 5753 3e4a D3C9      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5754 3e4c 43F3 9800 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5755 3e50 41E9 004A 	| 0 "" 2
 5756 3e54 2001      	#NO_APP
 5757 3e56 D081      		move.b %d1,-270.w
 5758 3e58 D080      	#APP
 5759 3e5a D081      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5760 3e5c E788      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5761 3e5e 9081      	| 0 "" 2
 5762 3e60 D080      	#NO_APP
 5763 3e62 D08B      		asr.w #8,%d1
 5764 3e64 2800      		move.b %d1,-272.w
 5765 3e66 4244      	#APP
68K GAS  file.s 			page 112


 5766 3e68 4844      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5767 3e6a E04C      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5768 3e6c 1084      	| 0 "" 2
 5769 3e6e 2800      	#NO_APP
 5770 3e70 4244      		move.b %d0,-266.w
 5771 3e72 4844      		move.l %d2,%a1
 5772 3e74 1344 004B 		move.l (%a1),%d1
 5773 3e78 2800      	#APP
 5774 3e7a E08C      	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5775 3e7c 1344 004C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5776 3e80 1340 004D 	| 0 "" 2
 5777 3e84 307C 000A 	#NO_APP
 5778 3e88 D1C0      		move.b %d1,-278.w
 5779 3e8a 7000      	#APP
 5780 3e8c 1010      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5781 3e8e E188      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5782 3e90 8028 0001 	| 0 "" 2
 5783 3e94 4DE9 0036 	#NO_APP
 5784 3e98 3040      		move.b #16,-288.w
 5785 3e9a E088      		addq.l #1,%d0
 5786 3e9c 1C80      		jra .L367
 5787 3e9e 3008      	.L370:
 5788 3ea0 1340 0037 		move.l 48(%sp),%a0
 5789 3ea4 283A 0000 		move.l (%a0),%d0
 5790 3ea8 0644 001E 	#APP
 5791 3eac 4DE9 0038 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5792 3eb0 3004      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5793 3eb2 E048      	| 0 "" 2
 5794 3eb4 1C80      	#NO_APP
 5795 3eb6 1344 0039 		move.b %d0,-270.w
 5796 3eba 5281      	#APP
 5797 3ebc 6770      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5798 3ebe 4DE9 000A 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5799 3ec2 7000      	| 0 "" 2
 5800 3ec4 1016      	#NO_APP
 5801 3ec6 E188      		asr.w #8,%d0
 5802 3ec8 8029 000B 		move.b %d0,-272.w
 5803 3ecc 3C40      	#APP
 5804 3ece 9DC8      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5805 3ed0 41E9 000C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5806 3ed4 7000      	| 0 "" 2
 5807 3ed6 1010      	#NO_APP
 5808 3ed8 E188      		move.b %d1,-266.w
 5809 3eda 8029 000D 		move.l %d2,%a1
 5810 3ede 3040      		move.l (%a1),%d0
 5811 3ee0 90C4      	#APP
 5812 3ee2 43E9 0010 	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5813 3ee6 50D1      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5814 3ee8 137C FFFD 	| 0 "" 2
 5814      0001 
 5815 3eee 4878 FFFD 	#NO_APP
 5816 3ef2 4868 0001 		move.b %d0,-278.w
 5817 3ef6 4E94      	#APP
 5818 3ef8 508F      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5819 3efa 4A80      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5820 3efc 6602      	| 0 "" 2
 5821 3efe 7001      	#NO_APP
68K GAS  file.s 			page 113


 5822               		move.b #16,-288.w
 5823 3f00 D482      		addq.l #1,%d1
 5824 3f02 D483      		jra .L369
 5825 3f04 E78A      	.L379:
 5826 3f06 9483      		move.l %d5,%a1
 5827 3f08 D482      		move.b (%a1),%d0
 5828 3f0a D7C2      		cmp.b #1,%d0
 5829 3f0c 740E      		jeq .L372
 5830 3f0e 2F00      		cmp.b #4,%d0
 5831 3f10 486E 0001 		jne .L373
 5832 3f14 4E94      		move.l 48(%sp),%a0
 5833 3f16 508F      		move.l (%a0),%d6
 5834 3f18 3200      		move.l %d3,%d4
 5835 3f1a E049      		add.l %d3,%d4
 5836 3f1c 41F3 2800 		add.l %d4,%d4
 5837 3f20 1081      		add.l %d3,%d4
 5838 3f22 1140 0001 		lsl.l #3,%d4
 5839 3f26 177C 0001 		sub.l %d3,%d4
 5839      0035 
 5840 3f2c 5292      		add.l %d4,%d4
 5841               		add.l 64(%sp),%d4
 5842 3f2e 4CDF 5CFC 		move.w #10,%a0
 5843 3f32 588F      		add.l %d4,%a0
 5844 3f34 4E75      		moveq #0,%d0
 5845               		move.b (%a0),%d0
 5846 3f36 0C16 0006 		lsl.l #8,%d0
 5847 3f3a 6646      		or.b 1(%a0),%d0
 5848 3f3c 4A2E 0035 		move.w %d0,%a0
 5849 3f40 6640      		move.l %d2,%a1
 5850 3f42 7000      		move.l (%a1),-(%sp)
 5851 3f44 1010      		pea -8000(%a0)
 5852 3f46 E188      		jsr (%a4)
 5853 3f48 8028 0001 		addq.l #8,%sp
 5854 3f4c 3240      		pea 4000.w
 5855 3f4e 2F49 0028 		move.l %d0,-(%sp)
 5856 3f52 2004      		jsr (%a6)
 5857 3f54 D084      		addq.l #8,%sp
 5858 3f56 D080      		move.l %d0,%d7
 5859 3f58 D084      		add.l %d6,%d7
 5860 3f5a E788      		move.w #12,%a0
 5861 3f5c 9084      		add.l %d4,%a0
 5862 3f5e D080      		moveq #0,%d0
 5863 3f60 43F3 080A 		move.b (%a0),%d0
 5864 3f64 7000      		lsl.l #8,%d0
 5865 3f66 1011      		or.b 1(%a0),%d0
 5866 3f68 E188      		move.w %d0,%a0
 5867 3f6a 8029 0001 		move.l %a0,-(%sp)
 5868 3f6e 226F 0028 		move.l (%a3),%d0
 5869 3f72 92C0      		subq.l #5,%d0
 5870 3f74 2009      		move.l %d0,-(%sp)
 5871 3f76 6C02      		jsr (%a4)
 5872 3f78 4480      		addq.l #8,%sp
 5873               		tst.l %d0
 5874 3f7a BA80      		jge .L374
 5875 3f7c 6F04      		add.l #255,%d0
 5876 3f7e 2204      	.L374:
 5877 3f80 2A00      		asr.l #8,%d0
68K GAS  file.s 			page 114


 5878               		move.l (%a2),%d4
 5879 3f82 5284      		addq.l #5,%d4
 5880 3f84 4DEE 004E 		add.l %d0,%d4
 5881 3f88 6000 FEAE 		cmp.l %d6,%d7
 5882               		jge .L375
 5883               		clr.l -(%sp)
 5884               		move.l %d7,-(%sp)
 5885 0094 4720 4120 		pea (.LC13:w,%pc)
 5885      4D20 4520 
 5885      2020 4F20 
 5885      5620 4520 
 5885      5200 
 5886               		pea 210.w
 5887 00a6 4154 5441 		clr.l -(%sp)
 5887      434B 2057 
 5887      4156 4500 
 5888               		move.l 88(%sp),%a0
 5889 00b2 2043 4F4D 		jsr (%a0)
 5889      504C 4554 
 5889      4544 00
 5890               		lea (20,%sp),%sp
 5891 00bd 646F 4A6F 	.L375:
 5891      7973 7469 
 5891      636B 00
 5892               	#APP
 5893 00c8 7570 6461 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5893      7465 5261 
 5893      6461 7200 
 5894               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5895 00d4 6472 6177 	| 0 "" 2
 5895      5465 7272 
 5895      6169 6E00 
 5896               	#NO_APP
 5897 00e0 636C 6561 		move.b %d7,-270.w
 5897      7244 796E 
 5897      4F62 6A00 
 5898               	#APP
 5899 00ec 6472 6177 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5899      4479 6E4F 
 5899      626A 00
 5900               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5901               	| 0 "" 2
 5902               	#NO_APP
 5903               		asr.w #8,%d7
 5904               		move.b %d7,-272.w
 5905 3f8c 4FEF FFF0 	#APP
 5906 3f90 48E7 3F3A 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5907 3f94 41FA E628 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5908 3f98 4E90      	| 0 "" 2
 5909 3f9a 1038 FEE0 	#NO_APP
 5910 3f9e 0200 0002 		move.b %d4,-266.w
 5911 3fa2 41FA 0000 		move.l %d5,%a1
 5912 3fa6 7201      		tst.b 53(%a1)
 5913 3fa8 B290      		jeq .L376
 5914 3faa 6600 008C 	#APP
 5915 3fae 4A00      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5916 3fb0 6608      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
68K GAS  file.s 			page 115


 5917 3fb2 43FA 0000 	| 0 "" 2
 5918 3fb6 5291      	#NO_APP
 5919 3fb8 4290      		move.b #4,-192.w
 5920               	#APP
 5921 3fba 4878 FFFF 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5922 3fbe 41FA C944 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5923 3fc2 4E90      	| 0 "" 2
 5924 3fc4 41FA C8FC 	#NO_APP
 5925 3fc8 4E90      		move.b #-7,-288.w
 5926 3fca 41FA E52A 	#APP
 5927 3fce 4E90      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5928 3fd0 41FA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5929 3fd4 2808      	| 0 "" 2
 5930 3fd6 2010      	#NO_APP
 5931 3fd8 588F      		move.b #-2,-288.w
 5932 3fda 2648      	#APP
 5933 3fdc 45FA 0000 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5934 3fe0 7203      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5935 3fe2 B280      	| 0 "" 2
 5936 3fe4 6600 0298 	#NO_APP
 5937 3fe8 49FA 0000 		move.b #-3,-288.w
 5938 3fec 4A94      	.L377:
 5939 3fee 6D6C      	#APP
 5940 3ff0 41FA D79C 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5941 3ff4 4E90      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5942 3ff6 41FA E8D2 	| 0 "" 2
 5943 3ffa 4E90      	#NO_APP
 5944 3ffc 41FA E0D6 		move.b #1,-192.w
 5945 4000 4E90      	.L373:
 5946 4002 41FA DCC6 		addq.l #1,%d3
 5947 4006 4E90      		moveq #78,%d0
 5948 4008 7001      		add.l %d0,%d5
 5949 400a B092      		jra .L371
 5950 400c 6638      	.L376:
 5951               	#APP
 5952 400e 0839 0002 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5952      FFFF FEE0 
 5952      67F6 
 5953 4018 11FC 0040 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5953      FEC0 
 5954 401e 4292      	| 0 "" 2
 5955               	#NO_APP
 5956 4020 41FA 0000 		move.b #1,-192.w
 5957 4024 5290      	#APP
 5958 4026 41FA 0000 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5959 402a 5290      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5960 402c 5394      	| 0 "" 2
 5961               	#NO_APP
 5962 402e 4CDF 5CFC 		move.b #-88,-288.w
 5963 4032 4FEF 0010 		jra .L377
 5964 4036 4E75      	.L372:
 5965               		move.l %d3,%d6
 5966 4038 4A00      		add.l %d3,%d6
 5967 403a 6700 FF7E 		add.l %d6,%d6
 5968 403e 7001      		add.l %d3,%d6
 5969 4040 2080      		lsl.l #3,%d6
 5970 4042 6000 FF76 		sub.l %d3,%d6
68K GAS  file.s 			page 116


 5971               		add.l %d6,%d6
 5972               		add.l 60(%sp),%d6
 5973 4046 0839 0002 		move.w #10,%a0
 5973      FFFF FEE0 
 5973      67F6 
 5974 4050 11FC 0010 		add.l %d6,%a0
 5974      FEC0 
 5975 4056 7201      		moveq #0,%d0
 5976 4058 2481      		move.b (%a0),%d0
 5977 405a 60C4      		lsl.l #8,%d0
 5978               		or.b 1(%a0),%d0
 5979 405c 49FA 0000 		move.w %d0,%a0
 5980 4060 4A14      		move.l 56(%sp),%a1
 5981 4062 6D00 00EA 		add.l (%a1),%a0
 5982               		move.l %d2,%a1
 5983 4066 0839 0002 		move.l (%a1),-(%sp)
 5983      FFFF FEE0 
 5983      67F6 0839 
 5983      0002 FFFF 
 5983      FEE0 67F6 
 5984 407a 11FC 0006 		pea -8000(%a0)
 5984      FEE0 
 5985 4080 7001      		jsr (%a4)
 5986 4082 B092      		addq.l #8,%sp
 5987 4084 6600 00B0 		pea 4000.w
 5988               		move.l %d0,-(%sp)
 5989 4088 0839 0002 		jsr (%a6)
 5989      FFFF FEE0 
 5989      67F6 
 5990 4092 11FC 0040 		addq.l #8,%sp
 5990      FEC0 
 5991 4098 4292      		move.l %d0,%d4
 5992               		move.l 48(%sp),%a0
 5993               		add.l (%a0),%d4
 5994 409a 0839 0002 		move.w #12,%a0
 5994      FFFF FEE0 
 5994      67F6 0839 
 5994      0002 FFFF 
 5994      FEE0 67F6 
 5995 40ae 11FC 0006 		add.l %d6,%a0
 5995      FEE0 
 5996 40b4 41FA D316 		moveq #0,%d0
 5997 40b8 4E90      		move.b (%a0),%d0
 5998 40ba 7200      		lsl.l #8,%d0
 5999 40bc 123A 0000 		or.b 1(%a0),%d0
 6000 40c0 E149      		move.w %d0,%a1
 6001 40c2 4841      		move.l %a1,-(%sp)
 6002 40c4 4241      		move.l (%a3),%d0
 6003 40c6 7000      		subq.l #5,%d0
 6004 40c8 103A 0000 		move.l %d0,-(%sp)
 6005 40cc 4840      		jsr (%a4)
 6006 40ce 4240      		addq.l #8,%sp
 6007 40d0 8280      		tst.l %d0
 6008 40d2 7000      		jge .L378
 6009 40d4 103A 0000 		add.l #255,%d0
 6010 40d8 E188      	.L378:
 6011 40da 8081      		asr.l #8,%d0
68K GAS  file.s 			page 117


 6012 40dc 7200      		move.l (%a2),%d1
 6013 40de 123A 0000 		addq.l #5,%d1
 6014 40e2 8280      		add.l %d1,%d0
 6015 40e4 2F01      	#APP
 6016 40e6 7200      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6017 40e8 1214      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6018               	| 0 "" 2
 6019 40ea E149      	#NO_APP
 6020 40ec 4841      		move.b %d4,-270.w
 6021 40ee 4241      	#APP
 6022 40f0 7000      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6023 40f2 103A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6024 40f6 4840      	| 0 "" 2
 6025 40f8 4240      	#NO_APP
 6026 40fa 8280      		asr.w #8,%d4
 6027 40fc 7000      		move.b %d4,-272.w
 6028 40fe 103A 0000 	#APP
 6029 4102 E188      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6030 4104 8081      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6031 4106 7200      	| 0 "" 2
 6032 4108 123A 0000 	#NO_APP
 6033 410c 8280      		move.b %d0,-266.w
 6034 410e 2F01      	#APP
 6035 4110 41FA F966 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6036 4114 4E90      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6037 4116 41FA 0000 	| 0 "" 2
 6038 411a 7038      	#NO_APP
 6039 411c 2080      		move.b #-86,-288.w
 6040 411e 41FA 0000 	#APP
 6041 4122 7278      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6042 4124 2081      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6043 4126 41FA 0000 	| 0 "" 2
 6044 412a 4290      	#NO_APP
 6045 412c 7002      		move.b #-88,-288.w
 6046 412e 2680      	#APP
 6047 4130 508F      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6048 4132 6000 FEFA 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6049               	| 0 "" 2
 6050               	#NO_APP
 6051 4136 0839 0002 		move.b #-84,-288.w
 6051      FFFF FEE0 
 6051      67F6 
 6052 4140 11FC 0010 		jra .L373
 6052      FEC0 
 6054 4148 2481      		.align	2
 6055 414a 6000 FF4E 		.globl	prep
 6057               	prep:
 6058 414e 0839 0002 		subq.l #4,%sp
 6058      FFFF FEE0 
 6058      67F6 
 6059 4158 11FC 0042 		move.l %a2,-(%sp)
 6059      FEE6 
 6060               		lea (_bss_sta:w,%pc),%a0
 6061 415e 0839 0002 		lea (_bss_end:w,%pc),%a1
 6061      FFFF FEE0 
 6061      67F6 
 6062 4168 11FC 0004 		move.l %a1,%d0
68K GAS  file.s 			page 118


 6062      FF40 
 6063 416e 4878 0002 		sub.l %a0,%d0
 6064 4172 42A7      		asr.l #2,%d0
 6065 4174 487A 0000 		move.l %d0,-(%sp)
 6066 4178 4878 0080 		clr.l -(%sp)
 6067 417c 4878 0034 		move.l %a0,-(%sp)
 6068 4180 49FA C324 		lea (memset:w,%pc),%a0
 6069 4184 4E94      		jsr (%a0)
 6070 4186 4FEF 0014 		lea (initRandomSeedCache:w,%pc),%a0
 6071 418a 7201      		jsr (%a0)
 6072 418c B292      		lea (initGraphics:w,%pc),%a0
 6073 418e 6600 00C0 		jsr (%a0)
 6074               		lea (12,%sp),%sp
 6075 4192 0839 0002 		lea (NKClib_page:w,%pc),%a2
 6075      FFFF FEE0 
 6075      67F6 
 6076 419c 11FC 0040 		moveq #1,%d0
 6076      FEC0 
 6077 41a2 4292      		cmp.l (%a2),%d0
 6078               		jne .L381
 6079 41a4 4878 0002 	#APP
 6080 41a8 42A7      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6081 41aa 487A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6082 41ae 4878 0080 	| 0 "" 2
 6083 41b2 4878 0034 	#NO_APP
 6084 41b6 4E94      		move.b #64,-320.w
 6085 41b8 4FEF 0014 		clr.l (%a2)
 6086 41bc 7064      	.L382:
 6087 41be 4241      		lea (gGameStats:w,%pc),%a0
 6088               		clr.b (%a0)
 6089               		clr.b 1(%a0)
 6090 41c0 0641 0001 		clr.b 2(%a0)
 6090      0838 0001 
 6090      FEE0 66F4 
 6090      0641 0001 
 6090      0838 0001 
 6091 41e8 5380      		move.b #3,3(%a0)
 6092 41ea 66D4      		clr.b 4(%a0)
 6093               		clr.b 5(%a0)
 6094 41ec 0839 0002 		clr.b 6(%a0)
 6094      FFFF FEE0 
 6094      67F6 0839 
 6094      0002 FFFF 
 6094      FEE0 67F6 
 6095 4200 11FC 0006 		move.b #1,7(%a0)
 6095      FEE0 
 6096 4206 7201      		clr.b 8(%a0)
 6097 4208 B292      		clr.b 9(%a0)
 6098 420a 665C      		clr.b 10(%a0)
 6099               		clr.b 11(%a0)
 6100 420c 0839 0002 		clr.b 12(%a0)
 6100      FFFF FEE0 
 6100      67F6 
 6101 4216 11FC 0040 		clr.b 13(%a0)
 6101      FEC0 
 6102 421c 4292      		clr.b 14(%a0)
 6103               		clr.b 15(%a0)
68K GAS  file.s 			page 119


 6104               		clr.b 16(%a0)
 6105 421e 0839 0002 		clr.b 17(%a0)
 6105      FFFF FEE0 
 6105      67F6 0839 
 6105      0002 FFFF 
 6105      FEE0 67F6 
 6106 4232 11FC 0006 		clr.b 18(%a0)
 6106      FEE0 
 6107               		clr.b 19(%a0)
 6108 4238 0839 0002 		move.b #1,20(%a0)
 6108      FFFF FEE0 
 6108      67F6 
 6109 4242 11FC 0001 		lea (text_score:w,%pc),%a0
 6109      FF40 
 6110 4248 7205      		move.b #48,(%a0)
 6111 424a 2681      		move.b #48,1(%a0)
 6112 424c 6000 FDE0 		move.b #48,2(%a0)
 6113               		move.b #48,3(%a0)
 6114               		clr.b 4(%a0)
 6115 4250 0839 0002 		lea (gTick:w,%pc),%a0
 6115      FFFF FEE0 
 6115      67F6 
 6116 425a 11FC 0010 		clr.l (%a0)
 6116      FEC0 
 6117 4260 7001      		lea (gFrame:w,%pc),%a0
 6118 4262 2480      		moveq #1,%d0
 6119 4264 6000 FF3E 		move.l %d0,(%a0)
 6120               		lea (initObj:w,%pc),%a0
 6121               		jsr (%a0)
 6122 4268 0839 0002 	#APP
 6122      FFFF FEE0 
 6122      67F6 
 6123 4272 11FC 0010 	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6123      FEC0 
 6124 4278 7001      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6125 427a 2480      	| 0 "" 2
 6126 427c 60A0      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6127               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6128 427e 5380      	| 0 "" 2
 6129 4280 6600 028C 	#NO_APP
 6130 4284 2412      		move.b #6,-288.w
 6131 4286 57C0      		moveq #1,%d0
 6132 4288 4400      		cmp.l (%a2),%d0
 6133 428a 41FA 0000 		jne .L383
 6134 428e 41F0 2806 	#APP
 6135 4292 7200      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6136 4294 0280 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6136      00FF 
 6137               	| 0 "" 2
 6138 429a 4228 0002 	#NO_APP
 6139 429e 10BC 0001 		move.b #64,-320.w
 6140 42a2 2248      		clr.l (%a2)
 6141 42a4 93C2      	.L384:
 6142 42a6 13BC 0001 	#APP
 6142      0800 
 6143 42ac 5281      	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6144 42ae 41E8 004E 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
68K GAS  file.s 			page 120


 6145 42b2 0C81 0000 	| 0 "" 2
 6145      0096 
 6146 42b8 66E0      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6147 42ba 49FA DE18 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6148 42be 4E94      	| 0 "" 2
 6149 42c0 5382      	#NO_APP
 6150 42c2 6600 0202 		move.b #6,-288.w
 6151               		moveq #1,%d0
 6152 42c6 0839 0002 		cmp.l (%a2),%d0
 6152      FFFF FEE0 
 6152      67F6 
 6153 42d0 11FC 0040 		jne .L385
 6153      FEC0 
 6154 42d6 4292      	#APP
 6155               	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6156 42d8 4E94      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6157               	| 0 "" 2
 6158 42da 0839 0002 	#NO_APP
 6158      FFFF FEE0 
 6158      67F6 
 6159 42e4 11FC 0000 		move.b #64,-320.w
 6159      FEE0 
 6160               		clr.l (%a2)
 6161 42ea 0839 0002 	.L386:
 6161      FFFF FEE0 
 6161      67F6 
 6162 42f4 11FC 0042 		lea (drawStaticGraphics:w,%pc),%a0
 6162      FEE6 
 6163 42fa 42A7      		jsr (%a0)
 6164 42fc 7200      		clr.w %d0
 6165 42fe 123A 0000 	#APP
 6166 4302 E149      	| 726 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6167 4304 4841      		1:addi #1, %d0
 6168 4306 4241      		btst.b #1, 0xFFFFFEE0
 6169 4308 7000      		bne.s 1b
 6170 430a 103A 0000 		2:addi #1, %d0
 6171 430e 4840      		btst.b #1, 0xFFFFFEE0
 6172 4310 4240      		beq.s 2b
 6173 4312 8280      		3:addi #1, %d0
 6174 4314 7000      		btst.b #1, 0xFFFFFEE0
 6175 4316 103A 0000 		bne.s 3b
 6176 431a E188      		movel %d0, 4(%sp)
 6177 431c 8081      		
 6178 431e 7200      	| 0 "" 2
 6179 4320 123A 0000 	#NO_APP
 6180 4324 8280      		lea (gXPosPlayer:w,%pc),%a0
 6181 4326 2F01      		moveq #56,%d0
 6182 4328 487A 0000 		move.l %d0,(%a0)
 6183 432c 4878 0087 		lea (gYPosPlayer:w,%pc),%a0
 6184 4330 4878 006E 		moveq #120,%d0
 6185 4334 49FA C170 		move.l %d0,(%a0)
 6186 4338 4E94      		lea (gDirection:w,%pc),%a0
 6187 433a 4878 0002 		clr.l (%a0)
 6188 433e 42A7      		move.l (%sp)+,%a2
 6189 4340 487A 0000 		addq.l #4,%sp
 6190 4344 4878 0064 		rts
 6191 4348 4878 006E 	.L381:
68K GAS  file.s 			page 121


 6192 434c 4E94      	#APP
 6193 434e 4FEF 0028 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6194 4352 7001      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6195 4354 B092      	| 0 "" 2
 6196 4356 6600 0186 	#NO_APP
 6197               		move.b #16,-320.w
 6198 435a 0839 0002 		moveq #1,%d0
 6198      FFFF FEE0 
 6198      67F6 
 6199 4364 11FC 0040 		move.l %d0,(%a2)
 6199      FEC0 
 6200 436a 4292      		jra .L382
 6201               	.L383:
 6202 436c 704B      	#APP
 6203 436e 4241      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6204               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6205               	| 0 "" 2
 6206 4370 0641 0001 	#NO_APP
 6206      0838 0001 
 6206      FEE0 66F4 
 6206      0641 0001 
 6206      0838 0001 
 6207 4398 5380      		move.b #16,-320.w
 6208 439a 66D4      		moveq #1,%d0
 6209 439c 7001      		move.l %d0,(%a2)
 6210 439e B092      		jra .L384
 6211 43a0 6600 0154 	.L385:
 6212               	#APP
 6213 43a4 0839 0002 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6213      FFFF FEE0 
 6213      67F6 
 6214 43ae 11FC 0040 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6214      FEC0 
 6215 43b4 4292      	| 0 "" 2
 6216               	#NO_APP
 6217               		move.b #16,-320.w
 6218 43b6 0839 0002 		moveq #1,%d0
 6218      FFFF FEE0 
 6218      67F6 
 6219 43c0 11FC 0001 		move.l %d0,(%a2)
 6219      FEE0 
 6220 43c6 7064      		jra .L386
 6222               		.align	2
 6223 43c8 0839 0002 		.globl	prep2
 6223      FFFF FEE0 
 6223      67F6 
 6225               	prep2:
 6226 43d8 0839 0002 		lea (_bss_sta:w,%pc),%a0
 6226      FFFF FEE0 
 6226      67F6 
 6227 43e2 11FC 0000 		lea (_bss_end:w,%pc),%a1
 6227      FEF0 
 6228               		move.l %a1,%d0
 6229 43e8 0839 0002 		sub.l %a0,%d0
 6229      FFFF FEE0 
 6229      67F6 
 6230 43f2 11C0 FEF6 		asr.l #2,%d0
68K GAS  file.s 			page 122


 6231               		move.l %d0,-(%sp)
 6232 43f6 0839 0002 		clr.l -(%sp)
 6232      FFFF FEE0 
 6232      67F6 
 6233 4400 11FC FFFF 		move.l %a0,-(%sp)
 6233      FEEA 
 6234               		lea (memset:w,%pc),%a0
 6235 4406 0839 0002 		jsr (%a0)
 6235      FFFF FEE0 
 6235      67F6 
 6236 4410 11FC 0010 		lea (initObj:w,%pc),%a0
 6236      FEE0 
 6237               		jsr (%a0)
 6238 4416 0839 0002 		lea (initGraphics:w,%pc),%a0
 6238      FFFF FEE0 
 6238      67F6 
 6239 4420 11FC FFFF 		jsr (%a0)
 6239      FEEA 
 6240               	#APP
 6241 4426 0839 0002 	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6241      FFFF FEE0 
 6241      67F6 
 6242 4430 11FC 0010 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6242      FEE0 
 6243 4436 5200      	| 0 "" 2
 6244 4438 0C00 FFA7 	#NO_APP
 6245 443c 668A      		move.b #17,-282.w
 6246               		lea (12,%sp),%sp
 6247 443e 0839 0002 		rts
 6247      FFFF FEE0 
 6247      67F6 
 6249               		.section	.rodata.str1.1
 6250 444e 0839 0002 	.LC14:
 6250      FFFF FEE0 
 6250      67F6 
 6251 4458 11FC 0011 		.string	"D E F E N D E R"
 6251      FEE6 
 6252 445e 45FA 0000 		.text
 6253 4462 7400      		.align	2
 6254 4464 143A 0000 		.globl	showSplashScreen
 6256 446a 4842      	showSplashScreen:
 6257 446c 4242      		pea 2.w
 6258 446e 7000      		clr.l -(%sp)
 6259 4470 103A 0000 		pea (.LC14:w,%pc)
 6260 4474 4840      		pea 128.w
 6261 4476 4240      		pea 176.w
 6262 4478 8082      		lea (DebugPrintPos:w,%pc),%a0
 6263 447a 7400      		jsr (%a0)
 6264 447c 143A 0000 		lea (getRandom:w,%pc),%a0
 6265 4480 E18A      		jsr (%a0)
 6266 4482 8082      		lea (20,%sp),%sp
 6267 4484 7400      		lea (waitForJoystickOrKeyboardFire:w,%pc),%a1
 6268 4486 143A 0000 		jmp (%a1)
 6270 448c 5282      		.align	2
 6271 448e 2002      		.globl	iterate2
 6273 4492 4840      	iterate2:
 6274 4494 E048      		lea (getRandom:w,%pc),%a1
68K GAS  file.s 			page 123


 6275 4496 1540 0004 		jmp (%a1)
 6277 449c 4240      		.align	2
 6278 449e 4840      		.globl	drawTerrain
 6280 44a4 2002      	drawTerrain:
 6281 44a6 E088      		movem.l #14394,-(%sp)
 6282 44a8 1540 0006 		move.l 32(%sp),%d3
 6283 44ac 1542 0007 		move.l %d3,-(%sp)
 6284 44b0 157C 0001 		lea (getTerrainY:w,%pc),%a0
 6284      0014 
 6285 44b6 41FA CF14 		jsr (%a0)
 6286 44ba 4E90      		addq.l #4,%sp
 6287 44bc 2F02      		asr.l #1,%d0
 6288 44be 7200      		lea (gTerrainOffsetY:w,%pc),%a3
 6289 44c0 1212      		add.w (%a3),%d0
 6290 44c2 6000 FC26 	#APP
 6291               	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6292               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6293 44c6 0839 0002 	| 0 "" 2
 6293      FFFF FEE0 
 6293      67F6 
 6294 44d0 11FC 0010 	#NO_APP
 6294      FEC0 
 6295 44d6 7201      		move.b #0,-270.w
 6296 44d8 2481      	#APP
 6297 44da 6000 FDFC 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6298               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6299               	| 0 "" 2
 6300 44de 0839 0002 	#NO_APP
 6300      FFFF FEE0 
 6300      67F6 
 6301 44e8 11FC 0010 		move.b #0,-272.w
 6301      FEC0 
 6302 44ee 7201      	#APP
 6303 44f0 2481      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6304 44f2 6000 FE78 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6305               	| 0 "" 2
 6306               	#NO_APP
 6307 44f6 0839 0002 		move.b %d0,-266.w
 6307      FFFF FEE0 
 6307      67F6 
 6308 4500 11FC 0010 		moveq #63,%d2
 6308      FEC0 
 6309 4506 7201      		and.l %d3,%d2
 6310 4508 2481      		moveq #64,%d0
 6311 450a 6000 FEAA 		sub.w %d2,%d0
 6312               		move.w %d0,%d2
 6313 450e 47FA 0000 		lea (gArray:w,%pc),%a6
 6314 4512 4293      		lea (__modsi3:w,%pc),%a0
 6315 4514 487A 0000 		move.l %a0,%d4
 6316 4518 487A 0000 		lea (GDP_DRAWTO:w,%pc),%a4
 6317 451c 41FA 0000 	.L391:
 6318 4520 2608      		move.w %d2,%a2
 6319 4522 4E90      		pea 500.w
 6320 4524 43FA C424 		pea (%a2,%d3.l)
 6321 4528 2409      		move.l %d4,%a0
 6322 452a 4E91      		jsr (%a0)
 6323 452c 4DFA 0000 		addq.l #8,%sp
68K GAS  file.s 			page 124


 6324 4530 2C80      		lsl.l #2,%d0
 6325 4532 49FA 0000 		move.l (%a6,%d0.l),%d0
 6326 4536 2013      		asr.w #1,%d0
 6327 4538 D080      		move.w (%a3),%a0
 6328 453a D080      		pea (%a0,%d0.w)
 6329 453c 41FA 0000 		move.l %a2,-(%sp)
 6330 4540 2208      		jsr (%a4)
 6331 4542 2990 0800 		add.w #64,%d2
 6332 4546 4290      		addq.l #8,%sp
 6333 4548 41FA D244 		cmp.w #575,%d2
 6334 454c 2F41 0038 		jle .L391
 6335 4550 4E90      	#APP
 6336 4552 41FA E3EC 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6337 4556 4E90      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6338 4558 41FA ED4E 	| 0 "" 2
 6339 455c 4E90      	#NO_APP
 6340 455e 7001      		move.b #1,-192.w
 6341 4560 2680      		movem.l (%sp)+,#23580
 6342 4562 487A 0000 		rts
 6344 456a 2043      		.align	2
 6345 456c 4E90      		.globl	initLevel
 6347 4570 4E91      	initLevel:
 6348 4572 2D40 0004 		movem.l #15418,-(%sp)
 6349 4576 2013      		pea (SPRITE_SPACESHIP_RIGHT:w,%pc)
 6350 4578 D080      		clr.l -(%sp)
 6351 457a D080      		pea 1.w
 6352 457c 42B4 0800 		lea (gYPosPlayer:w,%pc),%a4
 6353 4580 41FA 0000 		move.w 2(%a4),%a0
 6354 4584 2C08      		move.l %a0,-(%sp)
 6355 4586 7001      		lea (gXPosPlayer:w,%pc),%a3
 6356 4588 2080      		move.w 2(%a3),%a1
 6357               		move.l %a1,-(%sp)
 6358 458a 0839 0002 		pea 1.w
 6358      FFFF FEE0 
 6358      67F6 
 6359 4594 11FC 0001 		lea (addDynObj:w,%pc),%a2
 6359      FEE0 
 6360 459a 41FA 0000 		jsr (%a2)
 6361 459e 2012      		move.l %d0,%a0
 6362 45a0 D080      		lea (gPlayer:w,%pc),%a1
 6363 45a2 D080      		move.l %d0,(%a1)
 6364 45a4 2E08      		lea (SPRITE_SPACESHIP_RIGHT:w,%pc),%a1
 6365 45a6 2040      		move.l %a1,%d0
 6366 45a8 2F30 7800 		move.l %a1,%d1
 6367 45ac 43FA F426 		clr.w %d1
 6368 45b0 2A09      		swap %d1
 6369 45b2 4E91      		lsr.w #8,%d1
 6370               		move.b %d1,29(%a0)
 6371 45b4 0839 0002 		move.l %a1,%d1
 6371      FFFF FEE0 
 6371      67F6 
 6372 45be 11FC 0000 		clr.w %d1
 6372      FEE0 
 6373 45c4 41FA 0000 		swap %d1
 6374 45c8 2F48 003C 		move.b %d1,30(%a0)
 6375 45cc 2F10      		move.l %a1,%d1
 6376 45ce 2245      		lsr.l #8,%d1
68K GAS  file.s 			page 125


 6377 45d0 4E91      		move.b %d1,31(%a0)
 6378 45d2 2A12      		move.b %d0,32(%a0)
 6379 45d4 2005      		lea (SPRITE_SPACESHIP_LEFT:w,%pc),%a1
 6380 45d6 D085      		move.l %a1,%d0
 6381 45d8 D080      		move.l %a1,%d1
 6382 45da 2040      		clr.w %d1
 6383 45dc 226F 0040 		swap %d1
 6384 45e0 2191 7800 		lsr.w #8,%d1
 6385 45e4 2046      		move.b %d1,33(%a0)
 6386 45e6 4290      		move.l %a1,%d1
 6387 45e8 7002      		clr.w %d1
 6388 45ea 2680      		swap %d1
 6389 45ec 487A 0000 		move.b %d1,34(%a0)
 6390 45f0 487A 0000 		move.l %a1,%d1
 6391 45f4 2043      		lsr.l #8,%d1
 6392 45f6 4E90      		move.b %d1,35(%a0)
 6393 45f8 4FEF 0020 		move.b %d0,36(%a0)
 6394 45fc 2242      		clr.b 28(%a0)
 6395 45fe 4E91      		pea (SPRITE_THRUST_RIGHT:w,%pc)
 6396 4600 2D40 0008 		clr.l -(%sp)
 6397 4604 2013      		pea 1.w
 6398 4606 D080      		move.w 2(%a4),%d0
 6399 4608 D080      		add.w #-20,%d0
 6400 460a 222F 0030 		move.w %d0,%a0
 6401 460e 2041      		move.l %a0,-(%sp)
 6402 4610 2990 0800 		move.w 2(%a3),%a1
 6403 4614 4290      		move.l %a1,-(%sp)
 6404 4616 41FA DABC 		pea 2.w
 6405 461a 4E90      		jsr (%a2)
 6406 461c 7003      		move.l %d0,%a0
 6407 461e 2680      		lea (gPlayerThrustRight:w,%pc),%a1
 6408 4620 487A 0000 		move.l %d0,(%a1)
 6409 4624 487A 0000 		lea (SPRITE_THRUST_RIGHT:w,%pc),%a1
 6410 4628 2043      		move.l %a1,%d0
 6411 462a 4E90      		move.l %a1,%d1
 6412 462c 2242      		clr.w %d1
 6413 462e 4E91      		swap %d1
 6414 4630 2D40 000C 		lsr.w #8,%d1
 6415 4634 2013      		move.b %d1,29(%a0)
 6416 4636 D080      		move.l %a1,%d1
 6417 4638 D080      		clr.w %d1
 6418 463a 42B4 0800 		swap %d1
 6419 463e 41FA D68A 		move.b %d1,30(%a0)
 6420 4642 4E90      		move.l %a1,%d1
 6421 4644 7004      		lsr.l #8,%d1
 6422 4646 2680      		move.b %d1,31(%a0)
 6423 4648 487A 0000 		move.b %d0,32(%a0)
 6424 464c 487A 0000 		lea (emptyList:w,%pc),%a1
 6425 4650 2043      		move.l %a1,%d2
 6426 4652 4E90      		move.l %a1,%d5
 6427 4654 2242      		clr.w %d5
 6428 4656 4E91      		swap %d5
 6429 4658 2D40 0010 		lsr.w #8,%d5
 6430 465c 2013      		move.b %d5,33(%a0)
 6431 465e D080      		move.l %a1,%d4
 6432 4660 D080      		clr.w %d4
 6433 4662 42B4 0800 		swap %d4
68K GAS  file.s 			page 126


 6434 4666 41FA CE8E 		moveq #0,%d0
 6435 466a 4E90      		not.b %d0
 6436 466c 41FA 0000 		and.l %d0,%d4
 6437 4670 2200      		move.b %d4,34(%a0)
 6438 4672 4241      		move.l %a1,%d3
 6439 4674 4841      		lsr.l #8,%d3
 6440 4676 E049      		and.l %d0,%d3
 6441 4678 1141 0010 		move.b %d3,35(%a0)
 6442 467c 2200      		and.l %d0,%d2
 6443 467e 4241      		move.b %d2,36(%a0)
 6444 4680 4841      		clr.b 1(%a0)
 6445 4682 1141 0011 		clr.b 2(%a0)
 6446 4686 2200      		clr.b 3(%a0)
 6447 4688 E089      		move.b #2,4(%a0)
 6448 468a 1141 0012 		lea (48,%sp),%sp
 6449 468e 1140 0013 		pea (SPRITE_THRUST_LEFT:w,%pc)
 6450 4692 4FEF 0010 		clr.l -(%sp)
 6451 4696 41FA 0000 		pea 1.w
 6452 469a B090      		move.l (%a4),%d0
 6453 469c 6E06      		add.w #-20,%d0
 6454 469e 7001      		move.w %d0,%a0
 6455 46a0 2044      		move.l %a0,-(%sp)
 6456 46a2 2080      		move.l (%a3),%d0
 6457               		move.w %d0,%a1
 6458 46a4 5385      		move.l %a1,-(%sp)
 6459 46a6 6622      		pea 2.w
 6460               		jsr (%a2)
 6461 46a8 0839 0002 		move.l %d0,%a0
 6461      FFFF FEE0 
 6461      67F6 
 6462 46b2 11FC 0040 		lea (gPlayerThrustLeft:w,%pc),%a1
 6462      FEC0 
 6463 46b8 4292      		move.l %d0,(%a1)
 6464               		lea (SPRITE_THRUST_LEFT:w,%pc),%a1
 6465 46ba 41FA 0000 		move.l %a1,%d0
 6466 46be 5290      		move.l %a1,%d1
 6467 46c0 41FA 0000 		clr.w %d1
 6468 46c4 5290      		swap %d1
 6469 46c6 6000 F966 		lsr.w #8,%d1
 6470               		move.b %d1,29(%a0)
 6471               		move.l %a1,%d1
 6472 46ca 0839 0002 		clr.w %d1
 6472      FFFF FEE0 
 6472      67F6 
 6473 46d4 11FC 0010 		swap %d1
 6473      FEC0 
 6474 46da 7201      		move.b %d1,30(%a0)
 6475 46dc 2481      		move.l %a1,%d1
 6476 46de 60DA      		lsr.l #8,%d1
 6477               		move.b %d1,31(%a0)
 6478               		move.b %d0,32(%a0)
 6479               		move.b %d5,33(%a0)
 6480               		move.b %d4,34(%a0)
 6481               		move.b %d3,35(%a0)
 6482 46e0 48E7 0038 		move.b %d2,36(%a0)
 6483               		clr.b 1(%a0)
 6484 46e4 0839 0002 		clr.b 2(%a0)
68K GAS  file.s 			page 127


 6484      FFFF FEE0 
 6484      67F6 
 6485 46ee 11FC 0011 		clr.b 3(%a0)
 6485      FEE6 
 6486 46f4 41FA F09E 		move.b #1,4(%a0)
 6487 46f8 4E90      		lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
 6488 46fa 4878 0001 		clr.l (%a0)
 6489 46fe 4878 0003 		lea (gLastAbductionFrame:w,%pc),%a0
 6490 4702 41FA F374 		move.l #-999,(%a0)
 6491 4706 4E90      		lea (gGameStats:w,%pc),%a0
 6492 4708 508F      		moveq #0,%d0
 6493 470a 45FA 0000 		move.b (gGameStats+4:w,%pc),%d0
 6494 470e 47FA 0000 		lsl.w #8,%d0
 6495 4712 49FA F878 		swap %d0
 6496               		clr.w %d0
 6497 4716 7005      		moveq #0,%d2
 6498 4718 B092      		move.b (gGameStats+5:w,%pc),%d2
 6499 471a 6606      		swap %d2
 6500 471c 4CDF 1C00 		clr.w %d2
 6501 4720 4E75      		or.l %d2,%d0
 6502               		moveq #0,%d2
 6503 4722 4293      		move.b (gGameStats+6:w,%pc),%d2
 6504 4724 4E94      		lsl.l #8,%d2
 6505 4726 60EE      		or.l %d0,%d2
 6506               		moveq #0,%d0
 6507               		move.b (gGameStats+7:w,%pc),%d0
 6508               		or.l %d0,%d2
 6509               		add.l %d2,%d2
 6510               		move.l %d2,%d3
 6511               		addq.l #5,%d3
 6512               		move.l %d3,%d0
 6513 0000 0000 0005 		clr.w %d0
 6514               		swap %d0
 6515               		lsr.w #8,%d0
 6516               		move.b %d0,16(%a0)
 6517               		move.l %d3,%d0
 6518               		clr.w %d0
 6519               		swap %d0
 6520 0000 0000 0000 		move.b %d0,17(%a0)
 6521               		move.l %d3,%d0
 6522               		lsr.l #8,%d0
 6523               		move.b %d0,18(%a0)
 6524               		move.b %d3,19(%a0)
 6525               		lea (24,%sp),%sp
 6526 0004 0000 0000 		moveq #0,%d4
 6527               		move.l %a0,%a4
 6528               		lea (getRandom:w,%pc),%a3
 6529               	.L394:
 6530               		cmp.l %d3,%d4
 6531               		jlt .L395
 6532               		pea (SPRITE_ENEMYSHIP_FINAL:w,%pc)
 6533 0004 0000 0001 		clr.l -(%sp)
 6534               		clr.l -(%sp)
 6535               		pea 120.w
 6536               		pea 9924.w
 6537               		pea 4.w
 6538               		jsr (%a2)
68K GAS  file.s 			page 128


 6539 0008 0000 0001 		move.l %d0,%a0
 6540               		move.b #7,18(%a0)
 6541               		move.b #1,20(%a0)
 6542               		move.b #-6,5(%a0)
 6543               		move.l %d2,%d0
 6544               		addq.l #6,%d0
 6545 000c 0000 0001 		add.l %d0,%d0
 6546               		move.l %d0,%d1
 6547               		clr.w %d1
 6548               		swap %d1
 6549               		lsr.w #8,%d1
 6550               		move.b %d1,16(%a4)
 6551 0010 0000 0001 		move.l %d0,%d1
 6552               		clr.w %d1
 6553               		swap %d1
 6554               		move.b %d1,17(%a4)
 6555               		move.l %d0,%d1
 6556               		lsr.l #8,%d1
 6557               		move.b %d1,18(%a4)
 6558 0008 0000 0000 		move.b %d0,19(%a4)
 6559               		lea (24,%sp),%sp
 6560               		moveq #50,%d3
 6561               		lea (getTerrainY:w,%pc),%a6
 6562               		lea (gTerrainOffsetY:w,%pc),%a4
 6563               	.L396:
 6564               		jsr (%a3)
 6565 0014 FFFF FFFF 		move.l %d0,%d2
 6566               		add.l %d0,%d2
 6567               		add.l %d2,%d2
 6568               		add.l %d0,%d2
 6569               		add.l %d2,%d2
 6570               		add.l %d2,%d2
 6571               		sub.l %d0,%d2
 6572               		add.l %d2,%d2
 6573 0018 FA        		add.l #8100,%d2
 6574 0019 F8        		move.l %d2,-(%sp)
 6575 001a FC        		jsr (%a6)
 6576 001b FC        		addq.l #4,%sp
 6577 001c FE        		pea (SPRITE_PEOPLE:w,%pc)
 6578 001d FA        		clr.l -(%sp)
 6579 001e 00        		clr.l -(%sp)
 6580 001f 0000 00   		move.w (%a4),%d1
 6581               		add.w #-10,%d1
 6582               		asr.l #1,%d0
 6583               		add.w %d0,%d1
 6584               		move.w %d1,%a1
 6585 0022 81        		move.l %a1,-(%sp)
 6586 0023 03        		move.w %d2,%a0
 6587 0024 D2        		move.l %a0,-(%sp)
 6588 0025 D2        		pea 6.w
 6589 0026 02        		jsr (%a2)
 6590 0027 A8        		move.l %d0,%a0
 6591 0028 AD        		move.l %d3,%d0
 6592 0029 A8        		clr.w %d0
 6593 002a AD        		swap %d0
 6594 002b A8        		lsr.w #8,%d0
 6595 002c AD        		move.b %d0,1(%a0)
68K GAS  file.s 			page 129


 6596 002d A8        		move.l %d3,%d0
 6597 002e AD        		clr.w %d0
 6598 002f A8        		swap %d0
 6599 0030 AE        		move.b %d0,2(%a0)
 6600 0031 AF        		move.l %d3,%d0
 6601 0032 AE        		lsr.l #8,%d0
 6602 0033 AF        		move.b %d0,3(%a0)
 6603 0034 AE        		move.b %d3,4(%a0)
 6604 0035 AF        		addq.l #1,%d3
 6605 0036 AE        		lea (24,%sp),%sp
 6606 0037 AF        		moveq #60,%d0
 6607 0038 AE        		cmp.l %d3,%d0
 6608 0039 AB        		jne .L396
 6609 003a AE        		lea (drawStaticGraphics:w,%pc),%a1
 6610 003b AB        		movem.l (%sp)+,#23612
 6611 003c AE        		jmp (%a1)
 6612 003d AB        	.L395:
 6613 003e AE        		jsr (%a3)
 6614 003f AB        		pea (SPRITE_ENEMYSHIP_FINAL:w,%pc)
 6615 0040 AE        		clr.l -(%sp)
 6616 0041 A8        		clr.l -(%sp)
 6617 0042 A9        		pea 98.w
 6618 0043 A8        		muls.w #38,%d0
 6619 0044 A9        		add.w #8000,%d0
 6620 0045 A8        		move.w %d0,%a0
 6621 0046 A9        		move.l %a0,-(%sp)
 6622 0047 A8        		pea 4.w
 6623 0048 80        		jsr (%a2)
 6624 0049 00        		move.l %d0,%a0
 6625 004a 0000 0000 		move.b #7,18(%a0)
 6625      0000 0000 
 6625      0000 0000 
 6625      0000 0000 
 6625      0000 0000 
 6626               		move.b #1,20(%a0)
 6627               		move.b #-6,5(%a0)
 6628               		addq.l #1,%d4
 6629               		lea (24,%sp),%sp
 6630 005e 81        		jra .L394
 6632 0060 D4        		.align	2
 6633 0061 FE        		.globl	doAbduction
 6635 0063 02        	doAbduction:
 6636 0064 FA        		subq.l #4,%sp
 6637 0065 FA        		movem.l #16186,-(%sp)
 6638 0066 F8        		lea (gTick:w,%pc),%a0
 6639 0067 F8        		moveq #49,%d0
 6640 0068 F8        		cmp.l (%a0),%d0
 6641 0069 F8        		jge .L398
 6642 006a A8        		lea (gNoOfEnemiesOnAbduction:w,%pc),%a2
 6643 006b FC        		lea (gMaxEnemiesOnAbduction:w,%pc),%a0
 6644 006c FC        		move.l (%a2),%a1
 6645 006d AE        		cmp.l (%a0),%a1
 6646 006e FE        		jge .L398
 6647 006f FE        		lea (gLastAbductionFrame:w,%pc),%a0
 6648 0070 FE        		move.l (%a0),%d0
 6649 0071 FE        		add.l (gNoOfAbductionFramePause:w,%pc),%d0
 6650 0072 80        		lea (gFrame:w,%pc),%a0
68K GAS  file.s 			page 130


 6651 0073 00        		cmp.l (%a0),%d0
 6652 0074 0000 0000 		jge .L398
 6652      0000 0000 
 6652      0000 0000 
 6652      0000 0000 
 6652      0000 0000 
 6653               		lea (gNoOfDynObj:w,%pc),%a6
 6654               		move.l (%a6),%d2
 6655               		lea (getRandom:w,%pc),%a0
 6656               		jsr (%a0)
 6657 009a 81        		move.l %d0,-(%sp)
 6658 009b 02        		move.l %d2,-(%sp)
 6659 009c FA        		lea (__mulsi3:w,%pc),%a0
 6660 009d FA        		jsr (%a0)
 6661 009e F8        		addq.l #8,%sp
 6662 009f F8        		lea (__divsi3:w,%pc),%a4
 6663 00a0 F8        		pea 100.w
 6664 00a1 F8        		move.l %d0,-(%sp)
 6665 00a2 FC        		jsr (%a4)
 6666 00a3 FC        		addq.l #8,%sp
 6667 00a4 FE        		move.l %d0,%d3
 6668 00a5 FE        		move.l %d0,%d2
 6669 00a6 FE        		add.l %d0,%d2
 6670 00a7 FE        		move.l %d2,%a0
 6671 00a8 FC        		add.l %d2,%a0
 6672 00a9 FC        		move.l %a0,%d0
 6673 00aa F8        		add.l %d3,%d0
 6674 00ab F8        		lsl.l #3,%d0
 6675 00ac F8        		move.l %d0,%a0
 6676 00ad F8        		sub.l %d3,%a0
 6677 00ae FA        		add.l %a0,%a0
 6678 00af FA        		lea (listDynDefender:w,%pc),%a3
 6679 00b0 FE        		cmp.b #4,(%a0,%a3.l)
 6680 00b1 FE        		jne .L398
 6681 00b2 FE        		lea (%a3,%a0.l),%a0
 6682 00b3 FE        		tst.b 53(%a0)
 6683 00b4 FA        		jne .L398
 6684 00b5 FA        		move.l (%a6),%d6
 6685 00b6 FE        		move.l %a3,%a6
 6686 00b7 FE        		moveq #0,%d4
 6687 00b8 FE        		moveq #-1,%d1
 6688 00b9 FE        		move.l #999999,%d5
 6689 00ba FC        		lea (10,%a0),%a0
 6690 00bb FC        	.L402:
 6691 00bc F8        		cmp.l %d6,%d4
 6692 00bd F8        		jlt .L405
 6693 00be F8        		move.l %d2,%d0
 6694 00bf F8        		add.l %d2,%d0
 6695 00c0 FC        		add.l %d3,%d0
 6696 00c1 FC        		lsl.l #3,%d0
 6697 00c2 FE        		move.l %d0,%a1
 6698 00c3 FE        		sub.l %d3,%a1
 6699 00c4 FE        		add.l %a1,%a1
 6700 00c5 FE        		lea (%a3,%a1.l),%a1
 6701 00c6 FA        		lea (74,%a1),%a0
 6702 00c7 FA        		move.l %d1,%d0
 6703 00c8 80        		add.l %d1,%d0
68K GAS  file.s 			page 131


 6704 00c9 00        		add.l %d0,%d0
 6705 00ca 0000 0000 		add.l %d1,%d0
 6705      0000 0000 
 6705      0000 0000 
 6706               		lsl.l #3,%d0
 6707               		sub.l %d1,%d0
 6708               		add.l %d0,%d0
 6709               		add.l %a3,%d0
 6710 00d6 FC        		move.l %d0,%d4
 6711 00d7 A8        		clr.w %d4
 6712 00d8 FA        		swap %d4
 6713 00d9 FA        		lsr.w #8,%d4
 6714 00da F8        		move.b %d4,(%a0)
 6715 00db A8        		move.l %d0,%d4
 6716 00dc AC        		clr.w %d4
 6717 00dd D0        		swap %d4
 6718 00de AF        		move.b %d4,75(%a1)
 6719 00df AE        		move.l %d0,%d4
 6720 00e0 F8        		lsr.l #8,%d4
 6721 00e1 AF        		move.b %d4,76(%a1)
 6722 00e2 FE        		move.b %d0,77(%a1)
 6723 00e3 D6        		move.w #10,%a0
 6724 00e4 AC        		add.l %d0,%a0
 6725 00e5 F8        		moveq #0,%d0
 6726 00e6 AF        		move.b (%a0),%d0
 6727 00e7 AE        		lsl.l #8,%d0
 6728 00e8 A8        		or.b 1(%a0),%d0
 6729 00e9 AD        		lea (54,%a1),%a6
 6730 00ea A8        		move.w %d0,%a0
 6731 00eb AD        		lsr.l #8,%d0
 6732 00ec A8        		move.b %d0,(%a6)
 6733 00ed 03        		move.w %a0,%d0
 6734 00ee FE        		move.b %d0,55(%a1)
 6735 00ef FE        		move.l (gHooverDistance:w,%pc),%d4
 6736 00f0 FE        		add.w #30,%d4
 6737 00f1 FE        		lea (56,%a1),%a6
 6738 00f2 D6        		move.w %d4,%d0
 6739 00f3 02        		lsr.w #8,%d0
 6740 00f4 AE        		move.b %d0,(%a6)
 6741 00f5 A8        		move.b %d4,57(%a1)
 6742 00f6 A9        		addq.l #1,%d1
 6743 00f7 A8        		jeq .L398
 6744 00f8 A9        		lea (10,%a1),%a6
 6745 00f9 A8        		moveq #0,%d0
 6746 00fa A9        		move.b (%a6),%d0
 6747 00fb FE        		lsl.l #8,%d0
 6748 00fc AE        		or.b 11(%a1),%d0
 6749 00fd AB        		move.w %d0,%a6
 6750 00fe F8        		sub.l %a0,%a6
 6751 00ff D0        		lea (12,%a1),%a0
 6752 0100 A9        		moveq #0,%d0
 6753 0101 D2        		move.b (%a0),%d0
 6754 0102 FE        		lsl.l #8,%d0
 6755 0103 AE        		or.b 13(%a1),%d0
 6756 0104 D4        		move.w %d0,%a0
 6757 0105 FE        		sub.w %d4,%a0
 6758 0106 A9        		lea (16,%a1),%a1
68K GAS  file.s 			page 132


 6759 0107 A8        		st (%a1)
 6760 0108 00        		move.b #-3,1(%a1)
 6761 0109 0000 0000 		pea -3.w
 6761      0000 0000 
 6761      00
 6762               		pea 1(%a0)
 6763               		jsr (%a4)
 6764               		addq.l #8,%sp
 6765               		tst.l %d0
 6766 0112 FA        		jne .L406
 6767 0113 AA        		moveq #1,%d0
 6768 0114 AE        	.L406:
 6769 0115 FC        		add.l %d2,%d2
 6770 0116 FC        		add.l %d3,%d2
 6771 0117 D4        		lsl.l #3,%d2
 6772 0118 A8        		sub.l %d3,%d2
 6773 0119 FA        		add.l %d2,%d2
 6774 011a A8        		add.l %d2,%a3
 6775 011b AD        		moveq #14,%d2
 6776 011c A8        		move.l %d0,-(%sp)
 6777 011d AD        		pea 1(%a6)
 6778 011e A8        		jsr (%a4)
 6779 011f AD        		addq.l #8,%sp
 6780 0120 A8        		move.w %d0,%d1
 6781 0121 03        		lsr.w #8,%d1
 6782 0122 FE        		lea (%a3,%d2.l),%a0
 6783 0123 FE        		move.b %d1,(%a0)
 6784 0124 FE        		move.b %d0,1(%a0)
 6785 0125 FE        		move.b #1,53(%a3)
 6786 0126 D6        		addq.l #1,(%a2)
 6787 0127 02        	.L398:
 6788 0128 AE        		movem.l (%sp)+,#23804
 6789 0129 D0        		addq.l #4,%sp
 6790 012a AA        		rts
 6791 012b A8        	.L405:
 6792 012c A9        		cmp.b #6,(%a6)
 6793 012d A8        		jne .L403
 6794 012e AB        		tst.b 53(%a6)
 6795 012f D0        		jne .L403
 6796 0130 AA        		moveq #0,%d0
 6797 0131 FE        		move.b (%a0),%d0
 6798 0132 AB        		lsl.l #8,%d0
 6799 0133 D0        		or.b 1(%a0),%d0
 6800 0134 AB        		move.w %d0,%a1
 6801 0135 A8        		move.l %a1,40(%sp)
 6802 0136 AA        		move.l %d4,%d0
 6803 0137 D0        		add.l %d4,%d0
 6804 0138 AB        		add.l %d0,%d0
 6805 0139 F8        		add.l %d4,%d0
 6806 013a D0        		lsl.l #3,%d0
 6807 013b AF        		sub.l %d4,%d0
 6808 013c D0        		add.l %d0,%d0
 6809 013d AC        		lea 10(%a3,%d0.l),%a1
 6810 013e A8        		moveq #0,%d0
 6811 013f AF        		move.b (%a1),%d0
 6812 0140 D0        		lsl.l #8,%d0
 6813 0141 AF        		or.b 1(%a1),%d0
68K GAS  file.s 			page 133


 6814 0142 FE        		move.l 40(%sp),%a1
 6815 0143 AD        		sub.w %d0,%a1
 6816 0144 A8        		move.l %a1,%d0
 6817 0145 00        		jge .L404
 6818 0146 0000 0000 		neg.l %d0
 6818      0000 0000 
 6819               	.L404:
 6820               		cmp.l %d0,%d5
 6821               		jle .L403
 6822               		move.l %d4,%d1
 6823               		move.l %d0,%d5
 6824 000c 0000      	.L403:
 6825               		addq.l #1,%d4
 6826               		lea (78,%a6),%a6
 6827               		jra .L402
 6829               		.section	.rodata.str1.1
 6830 014e 00        	.LC15:
 6831 014f FF        		.string	"G A M E   O V E R"
 6832               	.LC16:
 6833               		.string	"ATTACK WAVE"
 6834               	.LC17:
 6835               		.string	" COMPLETED"
 6836 0150 F8        	.LC18:
 6837 0151 00        		.string	"doJoystick"
 6838               	.LC19:
 6839               		.string	"updateRadar"
 6840               	.LC20:
 6841               		.string	"drawTerrain"
 6842 0152 A8        	.LC21:
 6843 0153 00        		.string	"clearDynObj"
 6844 0154 0000      	.LC22:
 6845               		.string	"drawDynObj"
 6846               		.text
 6847               		.align	2
 6848               		.globl	iterate
 6850 0157 F8        	iterate:
 6851 0158 F8        		lea (-16,%sp),%sp
 6852 0159 FB        		movem.l #16186,-(%sp)
 6853 015a 00        		lea (processKeyboard:w,%pc),%a0
 6854 015b 0000 00   		jsr (%a0)
 6855               		move.b -288.w,%d0
 6856               		and.b #2,%d0
 6857               		lea (syncIsUp:w,%pc),%a0
 6858               		moveq #1,%d1
 6859 015e FE        		cmp.l (%a0),%d1
 6860 015f FE        		jne .L411
 6861 0160 FE        		tst.b %d0
 6862 0161 F9        		jne .L412
 6863 0162 00        		lea (syncCounter:w,%pc),%a1
 6864 0163 0000 00   		addq.l #1,(%a1)
 6865               		clr.l (%a0)
 6866               	.L412:
 6867               		pea -1.w
 6868               		lea (Timer_load:w,%pc),%a0
 6869 0166 F8        		jsr (%a0)
 6870 0167 F8        		lea (Timer_run:w,%pc),%a0
 6871 0168 F8        		jsr (%a0)
68K GAS  file.s 			page 134


 6872 0169 F8        		lea (processJoystick:w,%pc),%a0
 6873 016a F8        		jsr (%a0)
 6874 016b AB        		lea (gGameState:w,%pc),%a0
 6875 016c A9        		move.l %a0,%d4
 6876 016d AE        		move.l (%a0),%d0
 6877 016e AA        		addq.l #4,%sp
 6878 016f AE        		move.l %a0,%a3
 6879 0170 D4        		lea (NKClib_page:w,%pc),%a2
 6880 0171 AE        		moveq #3,%d1
 6881 0172 FA        		cmp.l %d0,%d1
 6882 0173 AE        		jne .L413
 6883 0174 FC        		lea (gNoOfMournFrames:w,%pc),%a4
 6884 0175 AE        		tst.l (%a4)
 6885 0176 FA        		jlt .L414
 6886 0177 AE        		lea (doMovements:w,%pc),%a0
 6887 0178 FC        		jsr (%a0)
 6888 0179 AE        		lea (doCollisionsShort:w,%pc),%a0
 6889 017a D2        		jsr (%a0)
 6890 017b AE        		lea (clearDynObj:w,%pc),%a0
 6891 017c D4        		jsr (%a0)
 6892 017d AE        		lea (drawDynObj:w,%pc),%a0
 6893 017e AA        		jsr (%a0)
 6894 017f AE        		moveq #1,%d0
 6895 0180 AC        		cmp.l (%a2),%d0
 6896 0181 FE        		jne .L415
 6897 0182 FE        	#APP
 6898 0183 D6        	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6899 0184 AF        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6900 0185 AB        	| 0 "" 2
 6901 0186 AF        	#NO_APP
 6902 0187 AB        		move.b #64,-320.w
 6903 0188 AE        		clr.l (%a2)
 6904 0189 AF        	.L416:
 6905 018a AE        		lea (gTick:w,%pc),%a0
 6906 018b AB        		addq.l #1,(%a0)
 6907 018c AE        		lea (gFrame:w,%pc),%a0
 6908 018d AB        		addq.l #1,(%a0)
 6909 018e AE        		subq.l #1,(%a4)
 6910 018f 03        	.L410:
 6911 0190 F8        		movem.l (%sp)+,#23804
 6912 0191 F8        		lea (16,%sp),%sp
 6913 0192 02        		rts
 6914 0193 F8        	.L411:
 6915 0194 F8        		tst.b %d0
 6916 0195 F8        		jeq .L412
 6917 0196 00        		moveq #1,%d0
 6918 0197 0000 0000 		move.l %d0,(%a0)
 6918      0000 0000 
 6918      0000 0000 
 6918      0000 0000 
 6918      0000 0000 
 6919               		jra .L412
 6920               	.L415:
 6921               	#APP
 6922               	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6923 01b6 FE        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6924 01b7 FE        	| 0 "" 2
68K GAS  file.s 			page 135


 6925 01b8 FE        	#NO_APP
 6926 01b9 FE        		move.b #16,-320.w
 6927 01ba D6        		moveq #1,%d1
 6928 01bb A9        		move.l %d1,(%a2)
 6929 01bc AB        		jra .L416
 6930 01bd A9        	.L414:
 6931 01be AC        		lea (gGameStats:w,%pc),%a4
 6932 01bf A9        		tst.b (%a4)
 6933 01c0 D4        		jlt .L418
 6934 01c1 A8        	#APP
 6935 01c2 FA        	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6936 01c3 A8        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6937 01c4 FC        	| 0 "" 2
 6938 01c5 A8        	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6939 01c6 FA        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6940 01c7 A8        	| 0 "" 2
 6941 01c8 FC        	#NO_APP
 6942 01c9 A8        		move.b #6,-288.w
 6943 01ca D2        		moveq #1,%d0
 6944 01cb A8        		cmp.l (%a2),%d0
 6945 01cc D4        		jne .L419
 6946 01cd A8        	#APP
 6947 01ce AA        	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6948 01cf A8        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6949 01d0 AC        	| 0 "" 2
 6950 01d1 F8        	#NO_APP
 6951 01d2 F8        		move.b #64,-320.w
 6952 01d3 D0        		clr.l (%a2)
 6953 01d4 03        	.L420:
 6954 01d5 A8        	#APP
 6955 01d6 02        	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6956 01d7 A8        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6957 01d8 03        	| 0 "" 2
 6958 01d9 A8        	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6959 01da 02        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6960 01db D0        	| 0 "" 2
 6961 01dc AD        	#NO_APP
 6962 01dd 03        		move.b #6,-288.w
 6963 01de A8        		lea (initObj:w,%pc),%a0
 6964 01df 02        		jsr (%a0)
 6965 01e0 A8        		moveq #0,%d1
 6966 01e1 03        		move.b (gGameStats+4:w,%pc),%d1
 6967 01e2 A8        		lsl.w #8,%d1
 6968 01e3 02        		swap %d1
 6969 01e4 D0        		clr.w %d1
 6970 01e5 D6        		moveq #0,%d0
 6971 01e6 03        		move.b (gGameStats+5:w,%pc),%d0
 6972 01e7 AE        		swap %d0
 6973 01e8 02        		clr.w %d0
 6974 01e9 AE        		or.l %d0,%d1
 6975 01ea 03        		moveq #0,%d0
 6976 01eb AE        		move.b (gGameStats+6:w,%pc),%d0
 6977 01ec 02        		lsl.l #8,%d0
 6978 01ed FE        		or.l %d1,%d0
 6979 01ee FE        		moveq #0,%d1
 6980 01ef FE        		move.b (gGameStats+7:w,%pc),%d1
 6981 01f0 AE        		or.l %d0,%d1
68K GAS  file.s 			page 136


 6982 01f1 00        		move.l %d1,-(%sp)
 6983 01f2 0000 0000 		moveq #0,%d1
 6983      0000 0000 
 6983      0000 0000 
 6983      0000 0000 
 6983      0000 0000 
 6984               		move.b (%a4),%d1
 6985               	.L446:
 6986               		lsl.w #8,%d1
 6987               		swap %d1
 6988 0206 30        		clr.w %d1
 6989 0207 31        		moveq #0,%d0
 6990 0208 32        		move.b (gGameStats+1:w,%pc),%d0
 6991 0209 33        		swap %d0
 6992 020a 34        		clr.w %d0
 6993 020b 35        		or.l %d0,%d1
 6994 020c 36        		moveq #0,%d0
 6995 020d 37        		move.b (gGameStats+2:w,%pc),%d0
 6996 020e 38        		lsl.l #8,%d0
 6997 020f 39        		or.l %d1,%d0
 6998 0210 40        		moveq #0,%d1
 6999 0211 00        		move.b (gGameStats+3:w,%pc),%d1
 7000 0212 0000 0000 		or.l %d0,%d1
 7000      0000 0000 
 7000      0000 
 7001               		move.l %d1,-(%sp)
 7002               		lea (initLevel:w,%pc),%a0
 7003               		jsr (%a0)
 7004               		lea (gXPosPlayer:w,%pc),%a0
 7005 021c 30        		moveq #56,%d0
 7006 021d 00        		move.l %d0,(%a0)
 7007 021e 31        		lea (gYPosPlayer:w,%pc),%a0
 7008 021f 00        		moveq #120,%d1
 7009 0220 32        		move.l %d1,(%a0)
 7010 0221 00        		lea (gDirection:w,%pc),%a0
 7011 0222 33        		clr.l (%a0)
 7012 0223 00        		moveq #2,%d0
 7013 0224 34        		move.l %d0,(%a3)
 7014 0225 00        		addq.l #8,%sp
 7015 0226 35        		jra .L410
 7016 0227 00        	.L419:
 7017 0228 36        	#APP
 7018 0229 00        	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7019 022a 37        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7020 022b 00        	| 0 "" 2
 7021 022c 38        	#NO_APP
 7022 022d 00        		move.b #16,-320.w
 7023 022e 39        		moveq #1,%d1
 7024 022f 00        		move.l %d1,(%a2)
 7025 0230 40        		jra .L420
 7026 0231 00        	.L418:
 7027               	#APP
 7028               	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7029               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7030               	| 0 "" 2
 7031 0232 0A        	#NO_APP
 7032 0233 0A        		move.b #66,-282.w
68K GAS  file.s 			page 137


 7033 0234 0A        	#APP
 7034 0235 0A        	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7035 0236 0A        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7036 0237 00        	| 0 "" 2
 7037               	#NO_APP
 7038               		move.b #4,-192.w
 7039               		pea 2.w
 7040               		clr.l -(%sp)
 7041 0238 30        		pea (.LC15:w,%pc)
 7042 0239 30        		pea 128.w
 7043 023a 30        		pea 52.w
 7044 023b 30        		lea (DebugPrintPos:w,%pc),%a4
 7045 023c 30        		jsr (%a4)
 7046 023d 00        		lea (20,%sp),%sp
 7047               		moveq #1,%d1
 7048               		cmp.l (%a2),%d1
 7049               		jne .L421
 7050               	#APP
 7051 023e 30        	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7052 023f 30        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7053 0240 30        	| 0 "" 2
 7054 0241 30        	#NO_APP
 7055 0242 30        		move.b #64,-320.w
 7056 0243 00        		clr.l (%a2)
 7057               	.L422:
 7058               		pea 2.w
 7059               		clr.l -(%sp)
 7060               		pea (.LC15:w,%pc)
 7061               		pea 128.w
 7062 0244 0000 0001 		pea 52.w
 7063               		jsr (%a4)
 7064               		lea (20,%sp),%sp
 7065               		moveq #100,%d0
 7066               		clr.w %d1
 7067               	.L423:
 7068 0248 0000 0014 	#APP
 7069               	| 726 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7070               		1:addi #1, %d1
 7071               		btst.b #1, 0xFFFFFEE0
 7072               		bne.s 1b
 7073               		2:addi #1, %d1
 7074 024c 0000 00AA 		btst.b #1, 0xFFFFFEE0
 7075               		beq.s 2b
 7076               		3:addi #1, %d1
 7077               		btst.b #1, 0xFFFFFEE0
 7078               		bne.s 3b
 7079               		movel %d1, 52(%sp)
 7080 0250 0000 00EB 		
 7081               	| 0 "" 2
 7082               	#NO_APP
 7083               		subq.l #1,%d0
 7084               		jne .L423
 7085               	#APP
 7086 0254 0000 00AA 	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7087               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7088               	| 0 "" 2
 7089               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
68K GAS  file.s 			page 138


 7090               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7091               	| 0 "" 2
 7092 0258 0032      	#NO_APP
 7093               		move.b #6,-288.w
 7094               		moveq #1,%d1
 7095               		cmp.l (%a2),%d1
 7096               		jne .L424
 7097               	#APP
 7098               	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7099 0000 0000 2EE0 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7100               	| 0 "" 2
 7101               	#NO_APP
 7102               		move.b #64,-320.w
 7103               		clr.l (%a2)
 7104               	.L425:
 7105 0004 0000 1F40 	#APP
 7106               	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7107               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7108               	| 0 "" 2
 7109               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7110               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7111               	| 0 "" 2
 7112 025a 0000 2710 	#NO_APP
 7113 025e 0000 2710 		move.b #6,-288.w
 7114               	#APP
 7115               	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7116               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7117               	| 0 "" 2
 7118               	#NO_APP
 7119 0262 0000 2710 		move.b #1,-192.w
 7120               		moveq #5,%d1
 7121               		move.l %d1,(%a3)
 7122               		jra .L410
 7123               	.L421:
 7124               	#APP
 7125               	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7126 0008 0000 0FA0 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7127               	| 0 "" 2
 7128               	#NO_APP
 7129               		move.b #16,-320.w
 7130               		moveq #1,%d0
 7131               		move.l %d0,(%a2)
 7132               		jra .L422
 7133               	.L424:
 7134               	#APP
 7135 0266 0000 0014 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7136               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7137               	| 0 "" 2
 7138               	#NO_APP
 7139               		move.b #16,-320.w
 7140               		moveq #1,%d0
 7141 026a 0000 0002 		move.l %d0,(%a2)
 7142               		jra .L425
 7143               	.L413:
 7144               		subq.l #1,%d0
 7145               		jne .L426
 7146               		move.l (%a2),%d2
68K GAS  file.s 			page 139


 7147 026e 0000 0064 		seq %d0
 7148               		neg.b %d0
 7149               		lea (listDynDefender:w,%pc),%a0
 7150               		lea 6(%a0,%d2.l),%a0
 7151               		moveq #0,%d1
 7152               		and.l #255,%d0
 7153               	.L427:
 7154 000e 0000 0000 		clr.b 2(%a0)
 7155               		move.b #1,(%a0)
 7156               		move.l %a0,%a1
 7157               		sub.l %d2,%a1
 7158               		move.b #1,(%a1,%d0.l)
 7159               		addq.l #1,%d1
 7160               		lea (78,%a0),%a0
 7161 0272 0000 0001 		cmp.l #150,%d1
 7162               		jne .L427
 7163               		lea (clearDynObj:w,%pc),%a4
 7164               		jsr (%a4)
 7165               		subq.l #1,%d2
 7166               		jne .L428
 7167               	#APP
 7168 0012 0000 0000 	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7169               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7170               	| 0 "" 2
 7171               	#NO_APP
 7172               		move.b #64,-320.w
 7173               		clr.l (%a2)
 7174               	.L429:
 7175 0276 0000 0050 		jsr (%a4)
 7176               	#APP
 7177               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7178               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7179               	| 0 "" 2
 7180               	#NO_APP
 7181 027a 0000 008C 		move.b #0,-288.w
 7182               	#APP
 7183               	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7184               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7185               	| 0 "" 2
 7186               	#NO_APP
 7187 027e 0000 0001 		move.b #66,-282.w
 7188               		clr.l -(%sp)
 7189               		moveq #0,%d1
 7190               		move.b (gGameStats+4:w,%pc),%d1
 7191               		lsl.w #8,%d1
 7192               		swap %d1
 7193 0282 0000 000A 		clr.w %d1
 7194               		moveq #0,%d0
 7195               		move.b (gGameStats+5:w,%pc),%d0
 7196               		swap %d0
 7197               		clr.w %d0
 7198               		or.l %d0,%d1
 7199               		moveq #0,%d0
 7200 0016 0000 0000 		move.b (gGameStats+6:w,%pc),%d0
 7201               		lsl.l #8,%d0
 7202               		or.l %d1,%d0
 7203               		moveq #0,%d1
68K GAS  file.s 			page 140


 7204               		move.b (gGameStats+7:w,%pc),%d1
 7205               		or.l %d0,%d1
 7206 001a 0000 0000 		move.l %d1,-(%sp)
 7207               		pea (.LC16:w,%pc)
 7208               		pea 135.w
 7209               		pea 110.w
 7210               		lea (DebugPrintPos:w,%pc),%a4
 7211               		jsr (%a4)
 7212 001e 0000 0000 		pea 2.w
 7213               		clr.l -(%sp)
 7214               		pea (.LC17:w,%pc)
 7215               		pea 100.w
 7216               		pea 110.w
 7217               		jsr (%a4)
 7218               		lea (40,%sp),%sp
 7219 0286 0000 0001 		moveq #1,%d0
 7220               		cmp.l (%a2),%d0
 7221               		jne .L430
 7222               	#APP
 7223               	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7224               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7225               	| 0 "" 2
 7226 0022 0000 0000 	#NO_APP
 7227               		move.b #64,-320.w
 7228               		clr.l (%a2)
 7229               	.L431:
 7230               		moveq #75,%d0
 7231               		clr.w %d1
 7232               	.L432:
 7233 028a FFFF FFFF 	#APP
 7234               	| 726 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7235               		1:addi #1, %d1
 7236               		btst.b #1, 0xFFFFFEE0
 7237               		bne.s 1b
 7238               		2:addi #1, %d1
 7239 028e 0000 0001 		btst.b #1, 0xFFFFFEE0
 7240               		beq.s 2b
 7241               		3:addi #1, %d1
 7242               		btst.b #1, 0xFFFFFEE0
 7243               		bne.s 3b
 7244               		movel %d1, 52(%sp)
 7245 0292 0000 0032 		
 7246               	| 0 "" 2
 7247               	#NO_APP
 7248               		subq.l #1,%d0
 7249               		jne .L432
 7250               		moveq #1,%d0
 7251 0296 0000 0002 		cmp.l (%a2),%d0
 7252               		jne .L433
 7253               	#APP
 7254               	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7255               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7256               	| 0 "" 2
 7257 029a 0000 0005 	#NO_APP
 7258               		move.b #64,-320.w
 7259               		clr.l (%a2)
 7260               	.L434:
68K GAS  file.s 			page 141


 7261               	#APP
 7262               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7263 029e 0000 000A 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7264               	| 0 "" 2
 7265               	#NO_APP
 7266               		move.b #1,-288.w
 7267               		moveq #100,%d0
 7268               	.L435:
 7269 02a2 0000 001E 	#APP
 7270               	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7271               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7272               	| 0 "" 2
 7273               	#NO_APP
 7274               		move.b #0,-270.w
 7275 02a6 0000 0001 	#APP
 7276               	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7277               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7278               	| 0 "" 2
 7279               	#NO_APP
 7280               		move.b #0,-272.w
 7281               	#APP
 7282 0026 0000 0000 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7283               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7284               	| 0 "" 2
 7285               	#NO_APP
 7286               		move.b %d0,-266.w
 7287               	#APP
 7288               	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7289 02aa 0000 03E8 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7290               	| 0 "" 2
 7291               	#NO_APP
 7292               		move.b #-1,-278.w
 7293               	#APP
 7294               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7295 02ae 0000 03E8 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7296               	| 0 "" 2
 7297               	#NO_APP
 7298               		move.b #16,-288.w
 7299               	#APP
 7300               	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7301               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7302 002a 0000 0000 	| 0 "" 2
 7303               	#NO_APP
 7304               		move.b #-1,-278.w
 7305               	#APP
 7306               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7307               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7308 002e 0000 0000 	| 0 "" 2
 7309               	#NO_APP
 7310               		move.b #16,-288.w
 7311               		addq.b #1,%d0
 7312               		cmp.b #-89,%d0
 7313               		jne .L435
 7314 0032 0000 0000 	#APP
 7315               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7316               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7317               	| 0 "" 2
68K GAS  file.s 			page 142


 7318               	#NO_APP
 7319               		move.b #0,-288.w
 7320               	#APP
 7321               	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7322               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7323               	| 0 "" 2
 7324 0036 0000 0000 	#NO_APP
 7325               		move.b #17,-282.w
 7326               		lea (gGameStats:w,%pc),%a2
 7327               		moveq #0,%d2
 7328               		move.b (gGameStats+4:w,%pc),%d2
 7329               		lsl.w #8,%d2
 7330 003a 0000 0000 		swap %d2
 7331               		clr.w %d2
 7332               		moveq #0,%d0
 7333               		move.b (gGameStats+5:w,%pc),%d0
 7334               		swap %d0
 7335               		clr.w %d0
 7336 003e 0000 0000 		or.l %d2,%d0
 7337               		moveq #0,%d2
 7338               		move.b (gGameStats+6:w,%pc),%d2
 7339               		lsl.l #8,%d2
 7340               		or.l %d2,%d0
 7341               		moveq #0,%d2
 7342               		move.b (gGameStats+7:w,%pc),%d2
 7343               		or.l %d0,%d2
 7344 02b2 000A      		addq.l #1,%d2
 7345               		move.l %d2,%d0
 7346               		clr.w %d0
 7347               		swap %d0
 7348               		lsr.w #8,%d0
 7349               		move.b %d0,4(%a2)
 7350 000c 3031 3233 		move.l %d2,%d0
 7350      3435 3637 
 7350      3839 4142 
 7350      4344 4546 
 7350      00
 7351               		clr.w %d0
 7352               		swap %d0
 7353               		move.b %d0,5(%a2)
 7354               		move.l %d2,%d0
 7355               		lsr.l #8,%d0
 7356               		move.b %d0,6(%a2)
 7357 0042 0000 0000 		move.b %d2,7(%a2)
 7358               		move.b #1,20(%a2)
 7359               		lea (initObj:w,%pc),%a0
 7360               		jsr (%a0)
 7361               		move.l %d2,-(%sp)
 7362               		moveq #0,%d1
 7363 0046 0000 0000 		move.b (%a2),%d1
 7364               		jra .L446
 7365               	.L428:
 7366               	#APP
 7367               	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7368               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7369 004a 0000 0000 	| 0 "" 2
 7370               	#NO_APP
68K GAS  file.s 			page 143


 7371               		move.b #16,-320.w
 7372               		moveq #1,%d1
 7373               		move.l %d1,(%a2)
 7374               		jra .L429
 7375 02b4 0000 0001 	.L430:
 7376               	#APP
 7377               	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7378               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7379               	| 0 "" 2
 7380               	#NO_APP
 7381               		move.b #16,-320.w
 7382               		moveq #1,%d1
 7383 02b8 0000 002A 		move.l %d1,(%a2)
 7384               		jra .L431
 7385               	.L433:
 7386               	#APP
 7387               	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7388               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7389               	| 0 "" 2
 7390 004e 0000 0000 	#NO_APP
 7391               		move.b #16,-320.w
 7392               		moveq #1,%d1
 7393               		move.l %d1,(%a2)
 7394               		jra .L434
 7395               	.L426:
 7396               		lea (benchmark_i:w,%pc),%a3
 7397 02bc 0000 002A 		clr.l (%a3)
 7398               		pea (.LC18:w,%pc)
 7399               		pea (benchmark_txt:w,%pc)
 7400               		lea (strcpy:w,%pc),%a0
 7401               		move.l %a0,%d3
 7402               		jsr (%a0)
 7403               		lea (Timer_lap:w,%pc),%a1
 7404 0052 0000 0000 		move.l %a1,%d2
 7405               		jsr (%a1)
 7406               		lea (benchmark_us:w,%pc),%a6
 7407               		move.l %d0,(%a6)
 7408               		lea (benchmark_count:w,%pc),%a4
 7409               		move.l (%a3),%d0
 7410 0056 00        		add.l %d0,%d0
 7411               		add.l %d0,%d0
 7412 0057 00        		lea (count:w,%pc),%a0
 7413               		move.l %a0,%d1
 7414               		move.l (%a0),(%a4,%d0.l)
 7415               		clr.l (%a0)
 7416 0058 0000 0000 		lea (doMovements:w,%pc),%a0
 7417               		move.l %d1,56(%sp)
 7418               		jsr (%a0)
 7419               		lea (doCollisions:w,%pc),%a0
68K GAS  file.s 			page 144


DEFINED SYMBOLS
                            *ABS*:00000000 file.c
              file.s:6481   .text:000046e0 _start
              file.s:644    .text:00000876 __modsi3
              file.s:8      .text:00000022 getRandom
              file.s:7396   .data:000002bc prev
              file.s:7403   .bss:00000052 result
              file.s:39     .text:00000064 GDP_DRAWTO
              file.s:145    .text:000001b6 CMDPRINT3
              file.s:203    .text:00000264 initGraphics
              file.s:7374   .data:000002b4 NKClib_page
              file.s:636    .text:0000084c __umodsi3
              file.s:630    .text:000007f0 __udivsi3
              file.s:628    .text:000007c4 __divsi3
              file.s:336    .text:000004a6 DebugPrintPos
                            *COM*:0000000c consoleArgs
              file.s:7349   .rodata:0000000c digits
              file.s:551    .text:00000724 get_pc
              file.s:559    .text:0000072c initRandomSeedCache
                            *COM*:000007d0 gArray
              file.s:586    .text:0000076e getRandomSeedCached
              file.s:600    .text:0000078a getRandomS
              file.s:630    .text:000007d2 L1
              file.s:630    .text:000007dc L2
              file.s:630    .text:000007ec L3
              file.s:630    .text:00000818 L3u
              file.s:630    .text:00000848 L6u
              file.s:630    .text:0000081a L4u
              file.s:630    .text:00000846 L5u
              file.s:652    .text:000008a0 __mulsi3
              file.s:660    .text:000008c2 Timer_run
              file.s:673    .text:000008d8 Timer_stop
              file.s:683    .text:000008e6 Timer_enable_interrupt
              file.s:699    .text:00000904 Timer_load
              file.s:711    .text:0000091c Timer_read
              file.s:723    .text:00000936 Timer_clear_overrun
              file.s:733    .text:00000944 Timer_read_ctrl
              file.s:740    .text:0000094a Timer_lap
              file.s:772    .text:00000996 Timer_test_interrupt
              file.s:791    .text:000009bc printDebug
              file.s:797    .text:000009be debugCheck
              file.s:803    .text:000009c0 pointInDynOby
              file.s:845    .text:00000a1c movePlayer
              file.s:7118   .data:00000262 gXPosWorld
              file.s:7061   .data:00000244 gTerrainIsDirty
              file.s:7307   .bss:0000002e gXPosPlayer
              file.s:7301   .bss:0000002a gYPosPlayer
                            *COM*:00000004 gPlayer
                            *COM*:00000004 gPlayerThrustRight
                            *COM*:00000004 gPlayerThrustLeft
              file.s:7281   .bss:00000026 gDirection
              file.s:7225   .bss:00000022 gTick
              file.s:7274   .data:000002a6 gSpaceshipSpeed
              file.s:7262   .data:0000029e gMaxSpaceshipSpeed
              file.s:969    .text:00000b7e doJoystickUp
              file.s:983    .text:00000b94 doJoystickDown
              file.s:998    .text:00000bac doJoystickRight
68K GAS  file.s 			page 145


              file.s:1015   .text:00000bca doJoystickLeft
              file.s:1034   .text:00000bec doJoystickUpLeft
              file.s:1056   .text:00000c14 doJoystickUpRight
              file.s:1076   .text:00000c38 doJoystickDownLeft
              file.s:1098   .text:00000c60 doJoystickDownRight
              file.s:1119   .text:00000c86 doJoystickNothing
              file.s:1147   .text:00000cd0 waitForJoystickOrKeyboardFire
              file.s:1193   .text:00000d04 initMemory2
              file.s:1299   .text:00000e3c drawStaticGraphics
              file.s:7079   .data:00000250 gRadarScreenPosY
              file.s:7067   .data:00000248 gRadarScreenSizeY
              file.s:7085   .data:00000254 gRadarScreenPosX
              file.s:7073   .data:0000024c gRadarScreenSizeX
              file.s:7180   .data:0000027a gNoOfLivesSpaceshipXPos
                             .bss:0000005c gGameStats
              file.s:6922   .data:000001b6 SPRITE_SPACESHIP_RIGHT
              file.s:1750   .text:000013cc initObj
                            *COM*:00002db4 listDynDefender
              file.s:6823   .bss:0000000c emptyList
              file.s:7205   .bss:0000001a gNoOfDynObj
              file.s:1851   .text:000014f6 getNoOfEnemies
              file.s:1872   .text:00001518 consolidateDynObj
              file.s:1952   .text:000015b0 addDynObj
              file.s:6829   .data:0000014e SPRITE_EMPTY
              file.s:2082   .text:00001724 getTerrainY
              file.s:7343   .data:000002b2 FPMM
              file.s:2129   .text:0000178e doMovements
              file.s:7211   .bss:0000001e gLastMoveFrame
              file.s:7218   .data:00000286 gFrame
              file.s:7268   .data:000002a2 gMaxSlideFrames
              file.s:7250   .data:00000296 gMinSpaceShipSpeed
              file.s:7134   .data:00000266 gFireFrequencyFrame
              file.s:6835   .data:00000150 SPRITE_FIRE
              file.s:2672   .text:00001cca drawDynObj
              file.s:3054   .text:000020d4 clearDynObj
              file.s:3401   .text:00002494 laser
              file.s:7244   .data:00000292 gLaserbeamSpeed
              file.s:3443   .text:000024f0 doJoystickFire
              file.s:3450   .text:000024f6 processJoystick
              file.s:6519   .bss:00000000 withFire
              file.s:6532   .data:00000004 joystickFireAllowed
              file.s:6525   .bss:00000004 joystickRamp
              file.s:6557   .bss:00000008 joystickAccel
              file.s:6544   .data:0000000c minJoystickAccel
              file.s:6564   .data:00000014 gLastTickFired
              file.s:3533   .text:000025be processKeyboard
              file.s:7313   .bss:00000032 gGameState
              file.s:3702   .text:0000279e destroySpaceship
              file.s:6841   .data:00000152 SPRITE_DEBRIS_SMALL
              file.s:7192   .data:00000282 gNoOfMournFrames
              file.s:3823   .text:000028ca doCollisionsShort
              file.s:3877   .text:00002940 doCollisions
              file.s:7091   .data:00000258 gTerrainOffsetY
              file.s:7167   .bss:00000012 gNoOfEnemiesOnAbduction
              file.s:7153   .bss:0000000e gLastAbductionFrame
              file.s:7238   .data:0000028e gUpSpeed
              file.s:7232   .data:0000028a gFallSpeed
68K GAS  file.s 			page 146


              file.s:4781   .text:000032a8 updateRadar
              file.s:5169   .text:00003794 prep
              file.s:7050   .data:0000023e text_score
              file.s:5294   .text:0000396a prep2
              file.s:5322   .text:000039a6 showSplashScreen
              file.s:5339   .text:000039ce iterate2
              file.s:5346   .text:000039d4 drawTerrain
              file.s:5401   .text:00003a78 initLevel
              file.s:6868   .data:00000166 SPRITE_SPACESHIP_LEFT
              file.s:6858   .data:0000015e SPRITE_THRUST_RIGHT
              file.s:6848   .data:00000156 SPRITE_THRUST_LEFT
              file.s:6709   .data:000000d6 SPRITE_ENEMYSHIP_FINAL
              file.s:6572   .data:00000018 SPRITE_PEOPLE
              file.s:5689   .text:00003d9a doAbduction
              file.s:7160   .data:00000272 gMaxEnemiesOnAbduction
              file.s:7146   .data:0000026e gNoOfAbductionFramePause
              file.s:7174   .data:00000276 gHooverDistance
              file.s:5904   .text:00003f8c iterate
              file.s:7356   .bss:00000042 syncIsUp
              file.s:7362   .bss:00000046 syncCounter
              file.s:7323   .bss:00000036 benchmark_i
                            *COM*:000000fa benchmark_txt
                            *COM*:00000028 benchmark_us
                            *COM*:00000028 benchmark_count
              file.s:7418   .bss:00000072 count
              file.s:7111   .data:0000025a gXPosWorldPrev
              file.s:7140   .data:0000026a gNoOfMonstersForLevelChange
              file.s:6512   .data:00000000 dauerfeuerprevent
              file.s:6538   .data:00000008 maxJoystickAccel
              file.s:6550   .data:00000010 joystickAccelInc
              file.s:6584   .data:00000022 SPRITE_ENEMYSHIP_2
              file.s:6629   .data:0000005e SPRITE_ENEMYSHIP_1
              file.s:6656   .data:0000009a SPRITE_ENEMYSHIP_3
              file.s:6765   .data:00000112 SPRITE_ENEMYSHIP_FINAL2
              file.s:6987   .data:00000206 numbers2
              file.s:7004   .data:0000021c numbers
              file.s:7030   .data:00000232 text_score_blanks
              file.s:7040   .data:00000238 text_highScore
              file.s:7098   .rodata:00000000 gXPosWorldMax
              file.s:7104   .rodata:00000004 gXPosWorldMin
              file.s:7125   .rodata:00000008 gXWorldSize
              file.s:7186   .data:0000027e gLevel
              file.s:7199   .bss:00000016 gNoOfDynUNDEFObj
              file.s:7256   .data:0000029a gMaxGravity
              file.s:7288   .data:000002aa gMouseY
              file.s:7294   .data:000002ae gMouseX
                            *COM*:00000028 benchmark_p
              file.s:7329   .bss:0000003a sum_c
              file.s:7335   .bss:0000003e sum_us
              file.s:7368   .bss:0000004a NKClib_frame
                            *COM*:00000004 COLOR
              file.s:7382   .data:000002b8 static_prev
              file.s:7389   .bss:0000004e static_result
              file.s:7409   .bss:00000056 flic
              file.s:7415   .bss:00000058 ticks

UNDEFINED SYMBOLS
68K GAS  file.s 			page 147


_bss_end
strlen
_bss_sta
memset
_text_sta
_text_end
_data_sta
_data_end
memcpy
exit
strcpy
