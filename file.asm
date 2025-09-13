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
 1852 14f6 48E7 3E3A 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1853 14fa 47FA 0000 	| 0 "" 2
 1854 14fe 2613      	#NO_APP
 1855 1500 45FA 0000 		move.b #64,-320.w
 1856 1504 7A00      		clr.l (%a6)
 1857 1506 2C0A      	.L125:
 1858 1508 2803      	#APP
 1859 150a 5384      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1860 150c 4DFA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1861 1510 49FA 0000 	| 0 "" 2
 1862               	#NO_APP
 1863 1514 BA84      		move.b #5,-192.w
 1864 1516 6C26      		lea (gRadarScreenPosY:w,%pc),%a2
 1865 1518 5285      		move.w 2(%a2),%d0
 1866 151a 4A12      		subq.w #1,%d0
 1867 151c 6662      	#APP
 1868 151e 2005      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1869 1520 6002      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1870               	| 0 "" 2
 1871 1522 5280      	#NO_APP
 1872               		move.l #-270,%d5
 1873 1524 2400      		move.b #1,-270.w
 1874 1526 D480      	#APP
 1875 1528 D482      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1876 152a D480      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1877 152c E78A      	| 0 "" 2
 1878 152e 9480      	#NO_APP
 1879 1530 D482      		move.l #-272,%d4
68K GAS  file.s 			page 39


 1880 1532 2046      		move.b #0,-272.w
 1881 1534 4A30 2800 	#APP
 1882 1538 6628      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1883 153a B680      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1884 153c 6CE4      	| 0 "" 2
 1885               	#NO_APP
 1886 153e 41FA 0000 		move.l #-266,%d3
 1887 1542 4201      		move.l %d3,%a0
 1888 1544 7069      		move.b %d0,(%a0)
 1889 1546 4600      		move.l (%a2),%d0
 1890               		subq.l #1,%d0
 1891 1548 2240      		move.l %d0,-(%sp)
 1892 154a 5389      		pea 512.w
 1893 154c 41E8 FFB2 		lea (GDP_DRAWTO:w,%pc),%a0
 1894 1550 4A28 004E 		move.l %a0,%d2
 1895 1554 6730      		jsr (%a0)
 1896 1556 4A01      		lea (gRadarScreenSizeY:w,%pc),%a4
 1897 1558 6702      		move.w 2(%a2),%d1
 1898 155a 2683      		add.w 2(%a4),%d1
 1899               		lea (gRadarScreenPosX:w,%pc),%a3
 1900 155c 4CDF 5C7C 		move.w 2(%a3),%d0
 1901 1560 4E75      		subq.w #1,%d0
 1902               	#APP
 1903 1562 B680      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1904 1564 6FD8      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1905 1566 D486      	| 0 "" 2
 1906 1568 4878 004E 	#NO_APP
 1907 156c 2F02      		move.l %d5,%a1
 1908 156e 2F0A      		move.b %d0,(%a1)
 1909 1570 4E96      	#APP
 1910 1572 4878 004E 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1911 1576 42A7      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1912 1578 2F02      	| 0 "" 2
 1913 157a 4E94      	#NO_APP
 1914 157c 4FEF 0018 		asr.w #8,%d0
 1915               		move.l %d4,%a0
 1916 1580 45EA 004E 		move.b %d0,(%a0)
 1917 1584 608E      	#APP
 1918               	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1919 1586 7201      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1920 1588 2600      	| 0 "" 2
 1921 158a 2009      	#NO_APP
 1922 158c 60BA      		move.l %d3,%a1
 1923               		move.b %d1,(%a1)
 1924               		move.l (%a2),%d0
 1925               		add.l (%a4),%d0
 1926 0072 4552 524F 		move.l %d0,-(%sp)
 1926      523A 204D 
 1926      4158 00
 1927               		lea (gRadarScreenSizeX:w,%pc),%a0
 1928               		move.l %a0,%d7
 1929               		move.l (%a3),%a0
 1930               		move.l %d7,%a1
 1931               		add.l (%a1),%a0
 1932 158e 48E7 3F38 		pea 1(%a0)
 1933 1592 246F 0028 		move.l %d2,%a0
 1934 1596 2E2F 002C 		jsr (%a0)
68K GAS  file.s 			page 40


 1935 159a 2C2F 0030 		move.l (%a2),%d1
 1936 159e 2A2F 0034 		move.w 2(%a3),%d0
 1937 15a2 282F 0038 		subq.w #1,%d0
 1938 15a6 262F 003C 	#APP
 1939 15aa 41FA 0000 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1940 15ae 99CC      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1941 15b0 2648      	| 0 "" 2
 1942               	#NO_APP
 1943 15b2 4A10      		move.l %d5,%a1
 1944 15b4 670C      		move.b %d0,(%a1)
 1945 15b6 528C      	#APP
 1946 15b8 41E8 004E 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1947 15bc B8FC 0096 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1948 15c0 66F0      	| 0 "" 2
 1949               	#NO_APP
 1950 15c2 41FA 0000 		asr.w #8,%d0
 1951 15c6 B9D0      		move.l %d4,%a0
 1952 15c8 6D06      		move.b %d0,(%a0)
 1953 15ca 43EC 0001 	#APP
 1954 15ce 2089      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1955               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1956 15d0 0C90 0000 	| 0 "" 2
 1956      0096 
 1957 15d6 661C      	#NO_APP
 1958 15d8 4878 0002 		move.l %d3,%a1
 1959 15dc 42A7      		move.b %d1,(%a1)
 1960 15de 487A 0000 		move.l (%a2),%d0
 1961 15e2 4878 0064 		add.l (%a4),%d0
 1962 15e6 4878 00C8 		move.l %d0,-(%sp)
 1963 15ea 41FA EEBA 		move.l (%a3),%d0
 1964 15ee 4E90      		subq.l #1,%d0
 1965 15f0 4FEF 0014 		move.l %d0,-(%sp)
 1966               		move.l %d2,%a0
 1967 15f4 240C      		jsr (%a0)
 1968 15f6 D48C      		move.l (%a2),%d1
 1969 15f8 D482      		move.w 2(%a3),%d0
 1970 15fa D48C      		subq.w #2,%d0
 1971 15fc E78A      	#APP
 1972 15fe 948C      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1973 1600 D482      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1974 1602 49F3 2800 	| 0 "" 2
 1975 1606 4878 004E 	#NO_APP
 1976 160a 42A7      		move.l %d5,%a1
 1977 160c 2F0C      		move.b %d0,(%a1)
 1978 160e 41FA 0000 	#APP
 1979 1612 4E90      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1980 1614 300A      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1981 1616 1780 2800 	| 0 "" 2
 1982 161a 41EC 000A 	#NO_APP
 1983 161e 3007      		asr.w #8,%d0
 1984 1620 E048      		move.l %d4,%a0
 1985 1622 1080      		move.b %d0,(%a0)
 1986 1624 1947 000B 	#APP
 1987 1628 41EC 000C 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1988 162c 3006      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1989 162e E048      	| 0 "" 2
 1990 1630 1080      	#NO_APP
68K GAS  file.s 			page 41


 1991 1632 1946 000D 		move.l %d3,%a1
 1992 1636 2003      		move.b %d1,(%a1)
 1993 1638 4240      		move.l (%a2),%d0
 1994 163a 4840      		add.l (%a4),%d0
 1995 163c E048      		move.l %d0,-(%sp)
 1996 163e 1940 001D 		move.l (%a3),%d0
 1997 1642 2003      		subq.l #2,%d0
 1998 1644 4240      		move.l %d0,-(%sp)
 1999 1646 4840      		move.l %d2,%a0
 2000 1648 1940 001E 		jsr (%a0)
 2001 164c 2003      		move.l (%a2),%d1
 2002 164e E088      		move.w 2(%a3),%d0
 2003 1650 1940 001F 		move.l %d7,%a1
 2004 1654 1943 0020 		add.w 2(%a1),%d0
 2005 1658 41EC 000E 		addq.w #1,%d0
 2006 165c 3005      	#APP
 2007 165e E048      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2008 1660 1080      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2009 1662 1945 000F 	| 0 "" 2
 2010 1666 41EC 0010 	#NO_APP
 2011 166a 3004      		move.l %d5,%a0
 2012 166c E048      		move.b %d0,(%a0)
 2013 166e 1080      	#APP
 2014 1670 1944 0011 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2015 1674 17BA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2015      2801 
 2016 167a 17BA 0000 	| 0 "" 2
 2016      2802 
 2017 1680 17BA 0000 	#NO_APP
 2017      2803 
 2018 1686 17BA 0000 		asr.w #8,%d0
 2018      2804 
 2019 168c 422C 0015 		move.l %d4,%a1
 2020 1690 422C 0017 		move.b %d0,(%a1)
 2021 1694 41EC 0046 	#APP
 2022 1698 43FA 0000 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2023 169c 2009      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2024 169e 2609      	| 0 "" 2
 2025 16a0 4243      	#NO_APP
 2026 16a2 4843      		move.l %d3,%a0
 2027 16a4 E04B      		move.b %d1,(%a0)
 2028 16a6 1083      		lea (32,%sp),%sp
 2029 16a8 2409      		move.l (%a2),%d0
 2030 16aa 4242      		add.l (%a4),%d0
 2031 16ac 4842      		move.l %d0,-(%sp)
 2032 16ae 7200      		move.l (%a3),%a0
 2033 16b0 4601      		move.l %d7,%a1
 2034 16b2 C481      		add.l (%a1),%a0
 2035 16b4 1942 0047 		pea 1(%a0)
 2036 16b8 2209      		move.l %d2,%a0
 2037 16ba E089      		jsr (%a0)
 2038 16bc 7800      		move.l (%a2),%d1
 2039 16be 4604      		move.w 2(%a3),%d0
 2040 16c0 C284      		move.l %d7,%a1
 2041 16c2 1941 0048 		add.w 2(%a1),%d0
 2042 16c6 C084      		addq.w #2,%d0
 2043 16c8 1940 0049 	#APP
68K GAS  file.s 			page 42


 2044 16cc 41EC 0042 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2045 16d0 1083      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2046 16d2 1942 0043 	| 0 "" 2
 2047 16d6 1941 0044 	#NO_APP
 2048 16da 1940 0045 		move.l %d5,%a0
 2049 16de 197C 0001 		move.b %d0,(%a0)
 2049      0007 
 2050 16e4 197C 0001 	#APP
 2050      0006 
 2051 16ea 197C 0001 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2051      0009 
 2052 16f0 197C 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2052      0008 
 2053 16f6 4FEF 000C 	| 0 "" 2
 2054 16fa 200C      	#NO_APP
 2055 16fc 4CDF 1CFC 		asr.w #8,%d0
 2056 1700 4E75      		move.l %d4,%a1
 2057               		move.b %d0,(%a1)
 2058               	#APP
 2059               	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2060               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2061               	| 0 "" 2
 2062 1702 48E7 3C30 	#NO_APP
 2063 1706 202F 001C 		move.l %d3,%a0
 2064 170a 7A3F      		move.b %d1,(%a0)
 2065 170c CA80      		move.l (%a2),%d0
 2066 170e 2400      		add.l (%a4),%d0
 2067 1710 9485      		move.l %d0,-(%sp)
 2068 1712 45FA 0000 		move.l (%a3),%a0
 2069 1716 47FA F15E 		move.l %d7,%a1
 2070 171a 4878 01F4 		add.l (%a1),%a0
 2071 171e 2F02      		pea 2(%a0)
 2072 1720 4E93      		move.l %d2,%a0
 2073 1722 508F      		jsr (%a0)
 2074 1724 E588      	#APP
 2075 1726 2632 0800 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2076 172a 383A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2077 172e 48C4      	| 0 "" 2
 2078 1730 4878 01F4 	#NO_APP
 2079 1734 2042      		move.b #1,-192.w
 2080 1736 4868 0040 		move.l (%a3),%d1
 2081 173a 4E93      		move.l %d1,-(%sp)
 2082 173c 508F      		lea (getRandomS:w,%pc),%a1
 2083 173e E588      		move.l %d1,72(%sp)
 2084 1740 2203      		move.l %a1,68(%sp)
 2085 1742 92B2 0800 		jsr (%a1)
 2086 1746 2001      		asr.l #2,%d0
 2087 1748 E9A8      		lea (__mulsi3:w,%pc),%a0
 2088 174a 4A80      		move.l %a0,60(%sp)
 2089 174c 6C04      		move.l (%a4),-(%sp)
 2090 174e 723F      		move.l %d0,%a0
 2091 1750 D081      		pea 15(%a0)
 2092               		move.l 68(%sp),%a0
 2093 1752 EC80      		jsr (%a0)
 2094 1754 2F05      		addq.l #8,%sp
 2095 1756 2F00      		pea 100.w
 2096 1758 41FA F146 		move.l %d0,-(%sp)
68K GAS  file.s 			page 43


 2097 175c 4E90      		move.l %d6,%a0
 2098 175e 508F      		jsr (%a0)
 2099 1760 E8A0      		add.l (%a2),%d0
 2100 1762 9680      	#APP
 2101 1764 2003      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2102 1766 4CDF 0C3C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2103 176a 4E75      	| 0 "" 2
 2104               	#NO_APP
 2105               		move.l 80(%sp),%d1
 2106               		move.l %d5,%a0
 2107               		move.b %d1,(%a0)
 2108               	#APP
 2109 176c 4FEF FFF4 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2110 1770 48E7 3F3A 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2111 1774 203A 0000 	| 0 "" 2
 2112 1778 7201      	#NO_APP
 2113 177a B280      		asr.w #8,%d1
 2114 177c 656A      		move.l %d4,%a0
 2115 177e 6600 00A6 		move.b %d1,(%a0)
 2116 1782 70FF      	#APP
 2117               	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2118 1784 223A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2119 1788 207A 0000 	| 0 "" 2
 2120 178c B1C1      	#NO_APP
 2121 178e 6F58      		move.l %d3,%a0
 2122 1790 D2BA 0000 		move.b %d0,(%a0)
 2123 1794 B288      	#APP
 2124 1796 6F50      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2125 1798 42A7      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2126 179a 45FA 0000 	| 0 "" 2
 2127 179e C1EA 0002 	#NO_APP
 2128 17a2 1200      		move.b #2,-192.w
 2129 17a4 D200      		lea (28,%sp),%sp
 2130 17a6 D001      		move.l #8000,%d3
 2131 17a8 4880      		move.l 48(%sp),%a1
 2132 17aa 3040      		move.l %a1,%d4
 2133 17ac 2F08      		move.l 40(%sp),%d5
 2134 17ae 41FA F26C 	.L126:
 2135 17b2 4E90      		move.l %d3,-(%sp)
 2136 17b4 207A 0000 		move.l %d4,%a1
 2137 17b8 117C 0001 		jsr (%a1)
 2137      001C 
 2138 17be 203A 0000 		asr.l #2,%d0
 2139 17c2 11BC 0001 		move.l (%a4),-(%sp)
 2139      0806 
 2140 17c8 207A 0000 		move.l %d0,%a0
 2141 17cc 117C 0001 		pea 15(%a0)
 2141      001C 
 2142 17d2 11BC 0001 		move.l %d5,%a1
 2142      0806 
 2143 17d8 2012      		jsr (%a1)
 2144 17da 508F      		addq.l #8,%sp
 2145 17dc 41FA 0000 		pea 100.w
 2146 17e0 B090      		move.l %d0,-(%sp)
 2147 17e2 6F04      		move.l %d6,%a0
 2148 17e4 5380      		jsr (%a0)
 2149 17e6 2480      		addq.l #8,%sp
68K GAS  file.s 			page 44


 2150               		add.l (%a2),%d0
 2151 17e8 47FA 0000 		move.l %d0,-(%sp)
 2152 17ec 7400      		move.l %d7,%a1
 2153 17ee 244B      		move.l (%a1),-(%sp)
 2154 17f0 43FA 0000 		move.l %d3,%a0
 2155 17f4 2F49 0028 		pea -8000(%a0)
 2156 17f8 49FA 0000 		move.l %d5,%a1
 2157 17fc 4DFA 00F4 		jsr (%a1)
 2158 1800 2F4E 002C 		addq.l #8,%sp
 2159 1804 41FA 0000 		pea 4000.w
 2160 1808 2F48 0030 		move.l %d0,-(%sp)
 2161 180c 43FA 0000 		move.l %d6,%a0
 2162 1810 2A09      		jsr (%a0)
 2163               		addq.l #8,%sp
 2164 1812 206F 0028 		add.l (%a3),%d0
 2165 1816 2C10      		move.l %d0,-(%sp)
 2166 1818 B486      		move.l %d2,%a1
 2167 181a 6D10      		jsr (%a1)
 2168 181c 4CDF 5CFC 		moveq #64,%d0
 2169 1820 4FEF 000C 		add.l %d0,%d3
 2170 1824 4E75      		lea (12,%sp),%sp
 2171               		cmp.l #12032,%d3
 2172 1826 7001      		jne .L126
 2173 1828 6000 FF5A 	#APP
 2174               	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2175 182c 102B 0015 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2176 1830 672C      	| 0 "" 2
 2177 1832 5300      	#NO_APP
 2178 1834 1740 0015 		move.b #1,-192.w
 2179 1838 6624      	#APP
 2180 183a 2002      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2181 183c D082      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2182 183e D080      	| 0 "" 2
 2183 1840 D082      	#NO_APP
 2184 1842 E788      		move.b #1,-288.w
 2185 1844 9082      		move.w #2,%a0
 2186 1846 D080      		lea (gNoOfLivesSpaceshipXPos:w,%pc),%a4
 2187 1848 41F2 0800 		move.l %a4,%a3
 2188 184c D1D4      	.L129:
 2189 184e 4228 0008 		moveq #1,%d0
 2190 1852 177C 0001 		cmp.l (%a6),%d0
 2190      0006 
 2191 1858 177C 0001 		jne .L127
 2191      0007 
 2192               	#APP
 2193 185e 0C2B 0001 	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2193      0017 
 2194 1864 666E      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2195 1866 2002      	| 0 "" 2
 2196 1868 D082      	#NO_APP
 2197 186a 2200      		move.b #64,-320.w
 2198 186c D280      		clr.l (%a6)
 2199 186e D282      	.L128:
 2200 1870 E789      		move.w 2(%a2),%d1
 2201 1872 9282      		addq.w #1,%d1
 2202 1874 D281      		move.w 2(%a4),%d0
 2203 1876 41F2 1800 		add.w #-14,%d0
68K GAS  file.s 			page 45


 2204 187a 43E8 0018 	#APP
 2205 187e 7200      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2206 1880 1211      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2207 1882 E189      	| 0 "" 2
 2208 1884 8228 0019 	#NO_APP
 2209 1888 5241      		move.b %d0,-270.w
 2210 188a 3E01      	#APP
 2211 188c E04F      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2212 188e 1287      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2213 1890 1141 0019 	| 0 "" 2
 2214 1894 41E8 001A 	#NO_APP
 2215 1898 7E00      		asr.w #8,%d0
 2216 189a 1E10      		move.b %d0,-272.w
 2217 189c E18F      	#APP
 2218 189e 8E28 0001 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2219 18a2 BE41      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2220 18a4 6C2E      	| 0 "" 2
 2221 18a6 4211      	#NO_APP
 2222 18a8 4229 0001 		move.w #-266,%a1
 2223 18ac 122B 001C 		move.b %d1,(%a1)
 2224 18b0 5201      	#APP
 2225 18b2 0C01 0001 	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2226 18b6 6200 0048 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2227 18ba 1741 001C 	| 0 "" 2
 2228               	#NO_APP
 2229 18be D080      		move.b #99,-282.w
 2230 18c0 D082      	#APP
 2231 18c2 E788      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2232 18c4 9082      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2233 18c6 D080      	| 0 "" 2
 2234 18c8 41F2 0800 	#NO_APP
 2235 18cc D1D4      		move.b #10,-288.w
 2236 18ce 117C 0001 		move.w 2(%a2),%d0
 2236      0006 
 2237               		addq.w #8,%d0
 2238 18d4 1013      	#APP
 2239 18d6 5300      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2240 18d8 0C00 0006 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2241 18dc 6262      	| 0 "" 2
 2242 18de 0280 0000 	#NO_APP
 2242      00FF 
 2243 18e4 D080      		move.b #-46,-270.w
 2244 18e6 2C6F 002C 	#APP
 2245 18ea 3036 0800 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2246 18ee 4EFB 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2247               	| 0 "" 2
 2248               	#NO_APP
 2249               		move.b #1,-272.w
 2250 18f2 0014      	#APP
 2251 18f4 004E      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2252 18f6 0058      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2253 18f8 012A      	| 0 "" 2
 2254 18fa 0344      	#NO_APP
 2255 18fc 009A      		move.b %d0,(%a1)
 2256 18fe 0344      	#APP
 2257               	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2258 1900 422B 001C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
68K GAS  file.s 			page 46


 2259 1904 60B8      	| 0 "" 2
 2260               	#NO_APP
 2261 1906 2042      		move.b #49,-282.w
 2262 1908 D1C2      	#APP
 2263 190a D1C8      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2264 190c 2008      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2265 190e D082      	| 0 "" 2
 2266 1910 E788      	#NO_APP
 2267 1912 2040      		move.b #10,-288.w
 2268 1914 91C2      		moveq #1,%d0
 2269 1916 D1C8      		cmp.l %a0,%d0
 2270 1918 41F2 8800 		jne .L136
 2271 191c 43E8 000A 	#APP
 2272 1920 12BA 0000 	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2273 1924 117A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2273      000B 
 2274 192a 43E8 000C 	| 0 "" 2
 2275 192e 12BA 0000 	#NO_APP
 2276 1932 117A 0000 		move.b #17,-282.w
 2276      000D 
 2277               	#APP
 2278 1938 D1D4      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2279 193a 117C 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2279      0006 
 2280               	| 0 "" 2
 2281 1940 5282      	#NO_APP
 2282 1942 47EB 004E 		move.b #0,-288.w
 2283 1946 6000 FECA 		moveq #2,%d2
 2284               		lea (gGameStats:w,%pc),%a0
 2285 194a 2042      		move.l %a0,%d3
 2286 194c D1C2      		lea (DebugPrintPos:w,%pc),%a4
 2287 194e D1C8      	.L134:
 2288 1950 2008      		moveq #1,%d0
 2289 1952 D082      		cmp.l (%a6),%d0
 2290 1954 E788      		jne .L130
 2291 1956 2040      	#APP
 2292 1958 91C2      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2293 195a D1C8      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2294 195c 41F2 8800 	| 0 "" 2
 2295 1960 43E8 000A 	#NO_APP
 2296 1964 7000      		move.b #64,-320.w
 2297 1966 1011      		clr.l (%a6)
 2298 1968 E188      	.L131:
 2299 196a 2200      		clr.w %d5
 2300 196c 8228 000B 		moveq #0,%d4
 2301 1970 4DE8 000E 	.L132:
 2302 1974 7000      		move.l (%a2),%a0
 2303 1976 1016      		move.l %d3,%a1
 2304 1978 E188      		moveq #0,%d7
 2305 197a 8028 000F 		move.b (%a1),%d7
 2306 197e D041      		lsl.w #8,%d7
 2307 1980 3200      		swap %d7
 2308 1982 E049      		clr.w %d7
 2309 1984 1281      		moveq #0,%d0
 2310 1986 1140 000B 		move.b (gGameStats+1:w,%pc),%d0
 2311 198a 60AC      		swap %d0
 2312               		clr.w %d0
68K GAS  file.s 			page 47


 2313 198c 2002      		or.l %d0,%d7
 2314 198e D082      		moveq #0,%d0
 2315 1990 2200      		move.b (gGameStats+2:w,%pc),%d0
 2316 1992 D280      		lsl.l #8,%d0
 2317 1994 D282      		or.l %d7,%d0
 2318 1996 E789      		moveq #0,%d1
 2319 1998 0C2B 0006 		move.b (gGameStats+3:w,%pc),%d1
 2319      0035 
 2320 199e 6646      		or.l %d1,%d0
 2321 19a0 9282      		cmp.l %d0,%d4
 2322 19a2 D281      		jlt .L133
 2323 19a4 41F2 1800 		clr.l -(%sp)
 2324 19a8 43E8 000A 		moveq #0,%d1
 2325 19ac 3C3A 0000 		move.b (gGameStats+4:w,%pc),%d1
 2326 19b0 DC7A 0000 		lsl.w #8,%d1
 2327 19b4 5A46      		swap %d1
 2328 19b6 3206      		clr.w %d1
 2329 19b8 E049      		moveq #0,%d0
 2330 19ba 1281      		move.b (gGameStats+5:w,%pc),%d0
 2331 19bc 1146 000B 		swap %d0
 2332 19c0 41E8 000C 		clr.w %d0
 2333 19c4 223A 0000 		or.l %d0,%d1
 2334 19c8 5541      		moveq #0,%d0
 2335 19ca 3C01      		move.b (gGameStats+6:w,%pc),%d0
 2336 19cc E04E      		lsl.l #8,%d0
 2337 19ce 1086      		or.l %d1,%d0
 2338 19d0 1141 0001 		moveq #0,%d1
 2339               		move.b (gGameStats+7:w,%pc),%d1
 2340 19d4 D080      		or.l %d0,%d1
 2341               		move.l %d1,-(%sp)
 2342 19d6 D082      		pea (.LC9:w,%pc)
 2343 19d8 E788      		pea 8(%a0)
 2344 19da 9082      		pea 430.w
 2345 19dc D080      		jsr (%a4)
 2346 19de 41F2 0800 		lea (20,%sp),%sp
 2347 19e2 6000 FF54 		moveq #1,%d0
 2348               		cmp.l %d2,%d0
 2349 19e6 2041      		jne .L137
 2350 19e8 91C2      	#APP
 2351 19ea D1C8      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2352 19ec 41F2 8800 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2353 19f0 43E8 000C 	| 0 "" 2
 2354 19f4 7200      	#NO_APP
 2355 19f6 1211      		move.b #0,-288.w
 2356 19f8 E189      	#APP
 2357 19fa 2C01      	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2358 19fc 8C28 000D 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2359 1a00 41E8 0010 	| 0 "" 2
 2360 1a04 7200      	#NO_APP
 2361 1a06 1210      		move.b #17,-282.w
 2362 1a08 E189      		cmp.l 56(%sp),%d0
 2363 1a0a 8228 0001 		jne .L138
 2364 1a0e D246      		movem.l (%sp)+,#23804
 2365 1a10 3C01      		lea (24,%sp),%sp
 2366 1a12 E04E      		rts
 2367 1a14 1286      	.L138:
 2368 1a16 1341 0001 		moveq #1,%d0
68K GAS  file.s 			page 48


 2369 1a1a 60B8      		move.l %d0,56(%sp)
 2370               		jra .L135
 2371 1a1c 2045      	.L124:
 2372 1a1e 2F10      	#APP
 2373 1a20 226F 0034 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2374 1a24 2F11      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2375 1a26 41FA EE4E 	| 0 "" 2
 2376 1a2a 4E90      	#NO_APP
 2377 1a2c 508F      		move.b #16,-320.w
 2378 1a2e 4A80      		moveq #1,%d0
 2379 1a30 6600 00DC 		move.l %d0,(%a6)
 2380 1a34 4DFA E5EC 		jra .L125
 2381 1a38 280E      	.L136:
 2382 1a3a 4E96      		move.w #1,%a0
 2383 1a3c 2F06      		jra .L129
 2384 1a3e 2F00      	.L127:
 2385 1a40 41FA EE5E 	#APP
 2386 1a44 4E90      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2387 1a46 508F      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2388 1a48 41FA ED7A 	| 0 "" 2
 2389 1a4c 2E08      	#NO_APP
 2390 1a4e 4878 0064 		move.b #16,-320.w
 2391 1a52 2F00      		moveq #1,%d0
 2392 1a54 4E90      		move.l %d0,(%a6)
 2393 1a56 508F      		jra .L128
 2394 1a58 2C00      	.L137:
 2395 1a5a 2C40      		moveq #1,%d2
 2396 1a5c DDC0      		jra .L134
 2397 1a5e 200E      	.L130:
 2398 1a60 D08E      	#APP
 2399 1a62 D086      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 2400 1a64 E788      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 2401 1a66 9086      	| 0 "" 2
 2402 1a68 D080      	#NO_APP
 2403 1a6a 0C32 0004 		move.b #16,-320.w
 2403      0800 
 2404 1a70 6600 009C 		moveq #1,%d0
 2405 1a74 2244      		move.l %d0,(%a6)
 2406 1a76 4E91      		jra .L131
 2407 1a78 2200      	.L133:
 2408 1a7a D280      		pea (SPRITE_SPACESHIP_RIGHT:w,%pc)
 2409 1a7c D281      		addq.w #2,%a0
 2410 1a7e D081      		add.w %d5,%a0
 2411 1a80 E788      		move.w %a0,%a0
 2412 1a82 4878 0064 		move.l %a0,-(%sp)
 2413 1a86 2F00      		move.w 2(%a3),%a0
 2414 1a88 2047      		move.l %a0,-(%sp)
 2415 1a8a 4E90      		move.l 72(%sp),%a1
 2416 1a8c 508F      		jsr (%a1)
 2417 1a8e 76EC      		addq.l #1,%d4
 2418 1a90 D680      		addq.w #6,%d5
 2419 1a92 2244      		lea (12,%sp),%sp
 2420 1a94 4E91      		jra .L132
 2422 1a98 D3C0      		.align	2
 2423 1a9a D3C9      		.globl	initObj
 2425 1a9e D080      	initObj:
 2426 1aa0 D080      		movem.l #15408,-(%sp)
68K GAS  file.s 			page 49


 2427 1aa2 4878 0064 		lea (listDynDefender:w,%pc),%a1
 2428 1aa6 2F00      		moveq #0,%d2
 2429 1aa8 2047      		move.l %a1,%a2
 2430 1aaa 4E90      		lea (emptyList:w,%pc),%a0
 2431 1aac 508F      		move.l %a0,%d1
 2432 1aae 72F6      		move.l %a0,%d5
 2433 1ab0 D081      		clr.w %d5
 2434 1ab2 4A83      		swap %d5
 2435 1ab4 6602      		lsr.w #8,%d5
 2436 1ab6 7601      		move.l %a0,%d4
 2437               		clr.w %d4
 2438 1ab8 4A80      		swap %d4
 2439 1aba 6602      		moveq #0,%d0
 2440 1abc 70FF      		not.b %d0
 2441               		and.l %d0,%d4
 2442 1abe 487A 0000 		move.l %a0,%d3
 2443 1ac2 3040      		lsr.l #8,%d3
 2444 1ac4 2F08      		and.l %d0,%d3
 2445 1ac6 3243      		and.l %d0,%d1
 2446 1ac8 2F09      	.L141:
 2447 1aca 200E      		clr.b (%a1)
 2448 1acc D08E      		clr.b 5(%a1)
 2449 1ace D086      		clr.b 6(%a1)
 2450 1ad0 E788      		clr.b 7(%a1)
 2451 1ad2 2040      		clr.b 8(%a1)
 2452 1ad4 91C6      		clr.b 9(%a1)
 2453 1ad6 D1C8      		move.l %d2,%a0
 2454 1ad8 41F2 8800 		add.l %d2,%a0
 2455 1adc 43E8 000C 		add.l %a0,%a0
 2456 1ae0 7000      		move.l %a0,%d0
 2457 1ae2 1011      		add.l %d2,%d0
 2458 1ae4 E188      		lsl.l #3,%d0
 2459 1ae6 8028 000D 		move.l %d0,%a0
 2460 1aea 3C40      		sub.l %d2,%a0
 2461 1aec 2F0E      		add.l %a0,%a0
 2462 1aee 41E8 000A 		lea (%a2,%a0.l),%a0
 2463 1af2 7000      		lea (10,%a0),%a3
 2464 1af4 1010      		clr.b (%a3)
 2465 1af6 E188      		clr.b 11(%a0)
 2466 1af8 8028 0001 		lea (12,%a0),%a3
 2467 1afc 3040      		clr.b (%a3)
 2468 1afe 2F08      		clr.b 13(%a0)
 2469 1b00 4878 0007 		lea (58,%a0),%a3
 2470 1b04 41FA FA88 		clr.b (%a3)
 2471 1b08 4E90      		clr.b 59(%a0)
 2472 1b0a 4FEF 0018 		lea (62,%a0),%a3
 2473               		clr.b (%a3)
 2474 1b0e 2C02      		clr.b 63(%a0)
 2475 1b10 DC82      		lea (60,%a0),%a3
 2476 1b12 2006      		clr.b (%a3)
 2477 1b14 D086      		clr.b 61(%a0)
 2478 1b16 D082      		lea (64,%a0),%a3
 2479 1b18 E788      		clr.b (%a3)
 2480 1b1a 2040      		clr.b 65(%a0)
 2481 1b1c 91C2      		lea (14,%a0),%a3
 2482 1b1e D1C8      		clr.b (%a3)
 2483 1b20 41F2 8800 		clr.b 15(%a0)
68K GAS  file.s 			page 50


 2484 1b24 4DE8 000A 		lea (16,%a0),%a3
 2485 1b28 7000      		clr.b (%a3)
 2486 1b2a 1016      		clr.b 17(%a0)
 2487 1b2c E188      		clr.b 23(%a1)
 2488 1b2e 802E 0001 		lea (24,%a0),%a3
 2489 1b32 48C0      		clr.b (%a3)
 2490 1b34 4A2B 0035 		clr.b 25(%a0)
 2491 1b38 6754      		lea (26,%a0),%a3
 2492 1b3a 43E8 000E 		clr.b (%a3)
 2493 1b3e 7200      		clr.b 27(%a0)
 2494 1b40 1211      		clr.b 21(%a1)
 2495 1b42 E189      		clr.b 28(%a1)
 2496 1b44 8228 000F 		lea (66,%a0),%a3
 2497 1b48 D041      		move.b %d5,(%a3)
 2498 1b4a 3200      		move.b %d4,67(%a0)
 2499 1b4c E049      		move.b %d3,68(%a0)
 2500 1b4e 1C81      		move.b %d1,69(%a0)
 2501 1b50 1D40 0001 		lea (70,%a0),%a0
 2502 1b54 43E8 000C 		move.b %d5,(%a0)
 2503 1b58 7000      		move.b %d4,1(%a0)
 2504 1b5a 1011      		move.b %d3,2(%a0)
 2505 1b5c E188      		move.b %d1,3(%a0)
 2506 1b5e 2200      		addq.l #1,%d2
 2507 1b60 8228 000D 		lea (78,%a1),%a1
 2508 1b64 4DE8 0010 		cmp.l #150,%d2
 2509 1b68 7000      		jne .L141
 2510 1b6a 1016      		move.b %d5,29(%a2)
 2511 1b6c E188      		move.b %d4,30(%a2)
 2512 1b6e 8028 0011 		move.b %d3,31(%a2)
 2513 1b72 D041      		move.b %d1,32(%a2)
 2514 1b74 3200      		move.b %d5,111(%a2)
 2515 1b76 E049      		move.b %d4,112(%a2)
 2516 1b78 1281      		move.b %d3,113(%a2)
 2517 1b7a 1140 000D 		move.b %d1,114(%a2)
 2518 1b7e D1D4      		lea (gNoOfDynObj:w,%pc),%a0
 2519 1b80 117C 0001 		clr.l (%a0)
 2519      0006 
 2520               		movem.l (%sp)+,#3132
 2521 1b86 2006      		rts
 2523 1b8a 6000 FE4A 		.align	2
 2524               		.globl	consolidateDynObj
 2526 1b92 2210      	consolidateDynObj:
 2527 1b94 D2BA 0000 		movem.l #15930,-(%sp)
 2528 1b98 43FA E488 		lea (gNoOfDynObj:w,%pc),%a3
 2529 1b9c 2E09      		move.l (%a3),%d3
 2530 1b9e B081      		lea (listDynDefender:w,%pc),%a2
 2531 1ba0 6C64      		moveq #0,%d5
 2532 1ba2 4E91      		move.l %a2,%d6
 2533 1ba4 725F      		move.l %d3,%d4
 2534 1ba6 B280      		subq.l #1,%d4
 2535 1ba8 6C16      		lea (memcpy:w,%pc),%a6
 2536 1baa 7000      		lea (memset:w,%pc),%a4
 2537 1bac 1016      	.L144:
 2538 1bae E188      		cmp.l %d4,%d5
 2539 1bb0 802E 0001 		jge .L149
 2540 1bb4 5440      		addq.l #1,%d5
 2541               		tst.b (%a2)
68K GAS  file.s 			page 51


 2542 1bb6 3200      		jne .L146
 2543 1bb8 E049      		move.l %d5,%d0
 2544 1bba 1C81      		jra .L145
 2545 1bbc 1D40 0001 	.L148:
 2546               		addq.l #1,%d0
 2547 1bc0 2006      	.L145:
 2548 1bc2 D086      		move.l %d0,%d2
 2549 1bc4 D082      		add.l %d0,%d2
 2550 1bc6 E788      		add.l %d2,%d2
 2551 1bc8 9082      		add.l %d0,%d2
 2552 1bca D080      		lsl.l #3,%d2
 2553 1bcc 4DF2 080C 		sub.l %d0,%d2
 2554 1bd0 7000      		add.l %d2,%d2
 2555 1bd2 1016      		move.l %d6,%a0
 2556 1bd4 E188      		tst.b (%a0,%d2.l)
 2557 1bd6 802E 0001 		jne .L147
 2558 1bda 3240      		cmp.l %d0,%d3
 2559 1bdc 41FA 0000 		jge .L148
 2560 1be0 B3D0      	.L149:
 2561 1be2 6C38      		lea (listDynDefender+11700:w,%pc),%a0
 2562 1be4 2047      		clr.b %d1
 2563 1be6 4E90      		moveq #105,%d0
 2564 1be8 725F      		not.b %d0
 2565 1bea B280      	.L151:
 2566 1bec 6C98      		move.l %d0,%a1
 2567 1bee 7000      		subq.l #1,%a1
 2568 1bf0 1016      		lea (-78,%a0),%a0
 2569 1bf2 E188      		tst.b 78(%a0)
 2570 1bf4 802E 0001 		jeq .L154
 2571 1bf8 5440      		tst.b %d1
 2572               		jeq .L143
 2573 1bfa 3200      		move.l %d3,(%a3)
 2574 1bfc E049      	.L143:
 2575 1bfe 1C81      		movem.l (%sp)+,#23676
 2576 1c00 1D40 0001 		rts
 2577 1c04 6080      	.L147:
 2578               		cmp.l %d0,%d3
 2579 1c06 4E91      		jle .L149
 2580 1c08 725F      		add.l %d6,%d2
 2581 1c0a B280      		pea 78.w
 2582 1c0c 6CB2      		move.l %d2,-(%sp)
 2583 1c0e 7000      		move.l %a2,-(%sp)
 2584 1c10 1016      		jsr (%a6)
 2585 1c12 E188      		pea 78.w
 2586 1c14 802E 0001 		clr.l -(%sp)
 2587 1c18 5540      		move.l %d2,-(%sp)
 2588 1c1a 609A      		jsr (%a4)
 2589               		lea (24,%sp),%sp
 2590 1c1c 2047      	.L146:
 2591 1c1e 4E90      		lea (78,%a2),%a2
 2592 1c20 725F      		jra .L144
 2593 1c22 B280      	.L154:
 2594 1c24 6C00 FF60 		moveq #1,%d1
 2595 1c28 7000      		move.l %d0,%d3
 2596 1c2a 1016      		move.l %a1,%d0
 2597 1c2c E188      		jra .L151
 2599 1c32 5540      		.section	.rodata.str1.1
68K GAS  file.s 			page 52


 2600 1c34 60C4      	.LC10:
 2601               		.string	"ERROR: MAX"
 2602 1c36 2042      		.text
 2603 1c38 D1C2      		.align	2
 2604 1c3a D1C8      		.globl	addDynObj
 2606 1c3e D082      	addDynObj:
 2607 1c40 E788      		movem.l #16184,-(%sp)
 2608 1c42 2040      		move.l 40(%sp),%a2
 2609 1c44 91C2      		move.l 44(%sp),%d7
 2610 1c46 D1C8      		move.l 48(%sp),%d6
 2611 1c48 41F2 8800 		move.l 52(%sp),%d5
 2612 1c4c 43E8 000A 		move.l 56(%sp),%d4
 2613 1c50 7000      		move.l 60(%sp),%d3
 2614 1c52 1011      		lea (listDynDefender:w,%pc),%a0
 2615 1c54 E188      		sub.l %a4,%a4
 2616 1c56 2200      		move.l %a0,%a3
 2617 1c58 8228 000B 	.L160:
 2618 1c5c 7C0E      		tst.b (%a0)
 2619 1c5e 4DF0 6800 		jeq .L159
 2620 1c62 7000      		addq.l #1,%a4
 2621 1c64 1016      		lea (78,%a0),%a0
 2622 1c66 E188      		cmp.w #150,%a4
 2623 1c68 802E 0001 		jne .L160
 2624 1c6c D041      	.L159:
 2625 1c6e 3200      		lea (gNoOfDynObj:w,%pc),%a0
 2626 1c70 E049      		cmp.l (%a0),%a4
 2627 1c72 1281      		jlt .L161
 2628 1c74 1140 000B 		lea (1,%a4),%a1
 2629 1c78 43E8 000C 		move.l %a1,(%a0)
 2630 1c7c 7000      	.L161:
 2631 1c7e 1011      		cmp.l #150,(%a0)
 2632 1c80 E188      		jne .L162
 2633 1c82 2200      		pea 2.w
 2634 1c84 8228 000D 		clr.l -(%sp)
 2635 1c88 7C10      		pea (.LC10:w,%pc)
 2636 1c8a 4DF0 6800 		pea 100.w
 2637 1c8e 7000      		pea 200.w
 2638 1c90 1016      		lea (DebugPrintPos:w,%pc),%a0
 2639 1c92 E188      		jsr (%a0)
 2640 1c94 802E 0001 		lea (20,%sp),%sp
 2641 1c98 D041      	.L162:
 2642 1c9a 3200      		move.l %a4,%d2
 2643 1c9c E049      		add.l %a4,%d2
 2644 1c9e 1281      		add.l %d2,%d2
 2645 1ca0 1140 000D 		add.l %a4,%d2
 2646 1ca4 6000 FC92 		lsl.l #3,%d2
 2647               		sub.l %a4,%d2
 2648               		add.l %d2,%d2
 2649               		lea (%a3,%d2.l),%a4
 2650               		pea 78.w
 2651               		clr.l -(%sp)
 2652 1ca8 4FEF FFE4 		move.l %a4,-(%sp)
 2653 1cac 48E7 3F3A 		lea (memset:w,%pc),%a0
 2654 1cb0 47FA 0000 		jsr (%a0)
 2655 1cb4 7800      		move.w %a2,%d0
 2656 1cb6 244B      		move.b %d0,(%a3,%d2.l)
 2657 1cb8 41FA 0000 		lea (10,%a4),%a0
68K GAS  file.s 			page 53


 2658 1cbc 2F48 0040 		move.w %d7,%d0
 2659 1cc0 43FA 0000 		lsr.w #8,%d0
 2660 1cc4 2F49 0034 		move.b %d0,(%a0)
 2661 1cc8 49FA E39A 		move.b %d7,11(%a4)
 2662 1ccc 2F4C 0030 		lea (12,%a4),%a0
 2663 1cd0 41FA 0000 		move.w %d6,%d0
 2664 1cd4 2F48 0038 		lsr.w #8,%d0
 2665 1cd8 43FA E4DC 		move.b %d0,(%a0)
 2666 1cdc 2F49 003C 		move.b %d6,13(%a4)
 2667               		move.l %d3,%d0
 2668 1ce0 226F 0040 		clr.w %d0
 2669 1ce4 B891      		swap %d0
 2670 1ce6 6D0A      		lsr.w #8,%d0
 2671 1ce8 4CDF 5CFC 		move.b %d0,29(%a4)
 2672 1cec 4FEF 001C 		move.l %d3,%d0
 2673 1cf0 4E75      		clr.w %d0
 2674               		swap %d0
 2675 1cf2 1A13      		move.b %d0,30(%a4)
 2676 1cf4 6700 01B8 		move.l %d3,%d0
 2677 1cf8 286F 0034 		lsr.l #8,%d0
 2678 1cfc 2C54      		move.b %d0,31(%a4)
 2679 1cfe 2404      		move.b %d3,32(%a4)
 2680 1d00 D484      		lea (14,%a4),%a0
 2681 1d02 2602      		move.w %d5,%d0
 2682 1d04 D682      		lsr.w #8,%d0
 2683 1d06 D684      		move.b %d0,(%a0)
 2684 1d08 E78B      		move.b %d5,15(%a4)
 2685 1d0a 9684      		lea (16,%a4),%a0
 2686 1d0c 2203      		move.w %d4,%d0
 2687 1d0e D283      		lsr.w #8,%d0
 2688 1d10 49F2 1800 		move.b %d0,(%a0)
 2689 1d14 41F4 E800 		move.b %d4,17(%a4)
 2690 1d18 0C28 0001 		move.b (gTick:w,%pc),1(%a3,%d2.l)
 2690      0008 
 2691 1d1e 6600 018E 		move.b (gTick+1:w,%pc),2(%a3,%d2.l)
 2692 1d22 0C28 0001 		move.b (gTick+2:w,%pc),3(%a3,%d2.l)
 2692      0006 
 2693 1d28 6600 0184 		move.b (gTick+3:w,%pc),4(%a3,%d2.l)
 2694 1d2c 7E0A      		clr.b 21(%a4)
 2695 1d2e DE8C      		clr.b 23(%a4)
 2696 1d30 2047      		lea (70,%a4),%a0
 2697 1d32 7000      		lea (SPRITE_EMPTY:w,%pc),%a1
 2698 1d34 1010      		move.l %a1,%d0
 2699 1d36 E188      		move.l %a1,%d3
 2700 1d38 8028 0001 		clr.w %d3
 2701 1d3c 3240      		swap %d3
 2702 1d3e 2F49 0028 		lsr.w #8,%d3
 2703 1d42 0C05 0003 		move.b %d3,(%a0)
 2704 1d46 6700 01AC 		move.l %a1,%d2
 2705 1d4a 7000      		clr.w %d2
 2706 1d4c 102B 001C 		swap %d2
 2707 1d50 5E80      		moveq #0,%d1
 2708 1d52 D080      		not.b %d1
 2709 1d54 D080      		and.l %d1,%d2
 2710 1d56 D081      		move.b %d2,71(%a4)
 2711 1d58 7200      		move.l %a1,%d1
 2712 1d5a 1232 0801 		lsr.l #8,%d1
68K GAS  file.s 			page 54


 2713 1d5e E149      		moveq #0,%d4
 2714 1d60 4841      		not.b %d4
 2715 1d62 4241      		and.l %d4,%d1
 2716 1d64 7C00      		move.b %d1,72(%a4)
 2717 1d66 1C32 0802 		and.l %d4,%d0
 2718 1d6a 4846      		move.b %d0,73(%a4)
 2719 1d6c 4246      		lea (66,%a4),%a0
 2720 1d6e 8C81      		move.b %d3,(%a0)
 2721 1d70 7200      		move.b %d2,67(%a4)
 2722 1d72 1232 0803 		move.b %d1,68(%a4)
 2723 1d76 E189      		move.b %d0,69(%a4)
 2724 1d78 8286      		move.b #1,7(%a4)
 2725 1d7a 8232 0804 		move.b #1,6(%a4)
 2726 1d7e 3009      		move.b #1,9(%a4)
 2727 1d80 48C0      		move.b #1,8(%a4)
 2728 1d82 0C05 0004 		lea (12,%sp),%sp
 2729 1d86 670A      		move.l %a4,%d0
 2730 1d88 5D05      		movem.l (%sp)+,#7420
 2731 1d8a 0C05 0001 		rts
 2733               		.align	2
 2734 1d92 286F 0038 		.globl	getTerrainY
 2736 1d98 49E9 FFC5 	getTerrainY:
 2737 1d9c B08C      		movem.l #15408,-(%sp)
 2738 1d9e 6D00 009C 		move.l 28(%sp),%d0
 2739 1da2 2609      		moveq #63,%d5
 2740 1da4 0683 0000 		and.l %d0,%d5
 2740      023B 
 2741 1daa B083      		move.l %d0,%d2
 2742 1dac 6E00 008E 		sub.l %d5,%d2
 2743 1db0 2F01      		lea (gArray:w,%pc),%a2
 2744 1db2 2602      		lea (__modsi3:w,%pc),%a3
 2745 1db4 D682      		pea 500.w
 2746 1db6 D684      		move.l %d2,-(%sp)
 2747 1db8 E78B      		jsr (%a3)
 2748 1dba 9684      		addq.l #8,%sp
 2749 1dbc 2A03      		lsl.l #2,%d0
 2750 1dbe DA83      		move.l (%a2,%d0.l),%d3
 2751 1dc0 DA8A      		move.w (FPMM:w,%pc),%d4
 2752 1dc2 387C 000C 		ext.l %d4
 2753 1dc6 D9C5      		pea 500.w
 2754 1dc8 7000      		move.l %d2,%a0
 2755 1dca 1014      		pea 64(%a0)
 2756 1dcc E188      		jsr (%a3)
 2757 1dce 802C 0001 		addq.l #8,%sp
 2758 1dd2 3040      		lsl.l #2,%d0
 2759 1dd4 2F08      		move.l %d3,%d1
 2760 1dd6 306F 0032 		sub.l (%a2,%d0.l),%d1
 2761 1dda 90C9      		move.l %d1,%d0
 2762 1ddc 3048      		lsl.l %d4,%d0
 2763 1dde 2F08      		tst.l %d0
 2764 1de0 226F 0048 		jge .L165
 2765 1de4 4E91      		moveq #63,%d1
 2766 1de6 41F6 3800 		add.l %d1,%d0
 2767 1dea 43E8 001D 	.L165:
 2768 1dee 2209      		asr.l #6,%d0
 2769 1df0 D289      		move.l %d5,-(%sp)
 2770 1df2 327C 000A 		move.l %d0,-(%sp)
68K GAS  file.s 			page 55


 2771 1df6 D3C5      		lea (__mulsi3:w,%pc),%a0
 2772 1df8 7000      		jsr (%a0)
 2773 1dfa 1011      		addq.l #8,%sp
 2774 1dfc E188      		asr.l %d4,%d0
 2775 1dfe 8029 0001 		sub.l %d0,%d3
 2776 1e02 226F 0044 		move.l %d3,%d0
 2777 1e06 2F51 0038 		movem.l (%sp)+,#3132
 2778 1e0a 906F 003A 		rts
 2780 1e10 E04B      		.align	2
 2781               		.globl	doMovements
 2783 1e16 1580 1801 	doMovements:
 2784 1e1a 41E8 001F 		lea (-12,%sp),%sp
 2785 1e1e 2608      		movem.l #16186,-(%sp)
 2786 1e20 D688      		move.l (gDirection:w,%pc),%d0
 2787 1e22 7000      		moveq #1,%d1
 2788 1e24 1014      		cmp.l %d0,%d1
 2789 1e26 E188      		jcs .L168
 2790 1e28 802C 0001 		jne .L205
 2791 1e2c 2200      		moveq #-1,%d0
 2792 1e2e E089      	.L169:
 2793 1e30 1581 3800 		move.l (gLastMoveFrame:w,%pc),%d1
 2794 1e34 1580 3801 		move.l (gFrame:w,%pc),%a0
 2795 1e38 4FEF 000C 		cmp.l %d1,%a0
 2796               		jle .L168
 2797 1e3c 200E      		add.l (gMaxSlideFrames:w,%pc),%d1
 2798 1e3e D08E      		cmp.l %a0,%d1
 2799 1e40 D080      		jle .L168
 2800 1e42 D482      		clr.l -(%sp)
 2801 1e44 D484      		lea (gSpaceshipSpeed:w,%pc),%a2
 2802 1e46 E78A      		muls.w 2(%a2),%d0
 2803 1e48 9484      		move.b %d0,%d1
 2804 1e4a D482      		add.b %d0,%d1
 2805 1e4c D082      		add.b %d1,%d0
 2806 1e4e 41F2 0842 		ext.w %d0
 2807 1e52 7000      		move.w %d0,%a0
 2808 1e54 102B 001C 		move.l %a0,-(%sp)
 2809 1e58 5E80      		lea (movePlayer:w,%pc),%a0
 2810 1e5a D080      		jsr (%a0)
 2811 1e5c D080      		move.l (gPlayerThrustRight:w,%pc),%a0
 2812 1e5e D082      		move.b #1,28(%a0)
 2813 1e60 7A00      		move.l (NKClib_page:w,%pc),%d0
 2814 1e62 1A32 0801 		move.b #1,6(%a0,%d0.l)
 2815 1e66 E14D      		move.l (gPlayerThrustLeft:w,%pc),%a0
 2816 1e68 4845      		move.b #1,28(%a0)
 2817 1e6a 4245      		move.b #1,6(%a0,%d0.l)
 2818 1e6c 7200      		move.l (%a2),%d0
 2819 1e6e 1232 0802 		addq.l #8,%sp
 2820 1e72 4841      		lea (gMinSpaceShipSpeed:w,%pc),%a0
 2821 1e74 4241      		cmp.l (%a0),%d0
 2822 1e76 8A81      		jle .L168
 2823 1e78 7200      		subq.l #1,%d0
 2824 1e7a 1232 0803 		move.l %d0,(%a2)
 2825 1e7e E189      	.L168:
 2826 1e80 8285      		lea (listDynDefender:w,%pc),%a3
 2827 1e82 8232 0804 		moveq #0,%d2
 2828 1e86 2001      		move.l %a3,%a2
 2829 1e88 4241      		lea (gNoOfDynObj:w,%pc),%a1
68K GAS  file.s 			page 56


 2830 1e8a 4841      		move.l %a1,40(%sp)
 2831 1e8c E049      		lea (NKClib_page:w,%pc),%a4
 2832 1e8e 1081      		lea (.L182:w,%pc),%a6
 2833 1e90 2200      		move.l %a6,44(%sp)
 2834 1e92 4241      		lea (gFrame:w,%pc),%a0
 2835 1e94 4841      		move.l %a0,48(%sp)
 2836 1e96 1141 0001 		lea (gFireFrequencyFrame:w,%pc),%a1
 2837 1e9a 2200      		move.l %a1,%d5
 2838 1e9c E089      	.L171:
 2839 1e9e 1141 0002 		move.l 40(%sp),%a0
 2840 1ea2 1140 0003 		move.l (%a0),%d6
 2841 1ea6 41F2 2800 		cmp.l %d6,%d2
 2842 1eaa 4236 8806 		jlt .L204
 2843               		movem.l (%sp)+,#23804
 2844 1eae 5284      		lea (12,%sp),%sp
 2845 1eb0 47EB 004E 		rts
 2846 1eb4 6000 FE2A 	.L205:
 2847               		moveq #1,%d0
 2848 1eb8 2F01      		jra .L169
 2849 1eba 49EC 000C 	.L204:
 2850 1ebe 7200      		move.b 21(%a3),%d0
 2851 1ec0 1214      		jeq .L173
 2852 1ec2 E189      		subq.b #1,%d0
 2853 1ec4 822C 0001 		move.b %d0,21(%a3)
 2854 1ec8 3041      		jne .L173
 2855 1eca 2F08      		move.l %d2,%d0
 2856 1ecc 2F00      		add.l %d2,%d0
 2857 1ece 226F 0048 		add.l %d0,%d0
 2858 1ed2 4E91      		add.l %d2,%d0
 2859 1ed4 41F6 3800 		lsl.l #3,%d0
 2860 1ed8 43E8 001D 		sub.l %d2,%d0
 2861 1edc 2209      		add.l %d0,%d0
 2862 1ede D289      		lea (%a2,%d0.l),%a0
 2863 1ee0 2247      		add.l (%a4),%a0
 2864 1ee2 7000      		clr.b 8(%a0)
 2865 1ee4 1011      		move.b #1,6(%a3)
 2866 1ee6 E188      		move.b #1,7(%a3)
 2867 1ee8 8029 0001 	.L173:
 2868 1eec 2600      		cmp.b #1,23(%a3)
 2869 1eee E08B      		jne .L176
 2870 1ef0 6000 FF20 		move.l %d2,%d0
 2871               		add.l %d2,%d0
 2872 1ef4 0C2B 0001 		move.l %d0,%d1
 2872      0013 
 2873 1efa 6600 01B0 		add.l %d0,%d1
 2874 1efe 76FF      		add.l %d2,%d1
 2875               		lsl.l #3,%d1
 2876 1f00 D482      		sub.l %d2,%d1
 2877 1f02 D484      		add.l %d1,%d1
 2878 1f04 E78A      		lea (%a2,%d1.l),%a0
 2879 1f06 9484      		lea (24,%a0),%a1
 2880 1f08 2E02      		moveq #0,%d1
 2881 1f0a DE82      		move.b (%a1),%d1
 2882 1f0c DE8A      		lsl.l #8,%d1
 2883 1f0e 3C7C 000C 		or.b 25(%a0),%d1
 2884 1f12 DDC7      		addq.w #1,%d1
 2885 1f14 7000      		move.w %d1,%d7
68K GAS  file.s 			page 57


 2886 1f16 1016      		lsr.w #8,%d7
 2887 1f18 E188      		move.b %d7,(%a1)
 2888 1f1a 802E 0001 		move.b %d1,25(%a0)
 2889 1f1e 48C0      		lea (26,%a0),%a0
 2890 1f20 3203      		moveq #0,%d7
 2891 1f22 E949      		move.b (%a0),%d7
 2892 1f24 3843      		lsl.l #8,%d7
 2893 1f26 98C1      		or.b 1(%a0),%d7
 2894 1f28 320C      		cmp.w %d1,%d7
 2895 1f2a D26F 002A 		jge .L176
 2896               		clr.b (%a1)
 2897 1f2e 0839 0002 		clr.b 1(%a1)
 2897      FFFF FEE0 
 2897      67F6 
 2898 1f38 11C1 FEF2 		move.b 28(%a3),%d1
 2899               		addq.b #1,%d1
 2900 1f3c 0839 0002 		cmp.b #1,%d1
 2900      FFFF FEE0 
 2900      67F6 
 2901 1f46 E041      		jhi .L178
 2902 1f48 11C1 FEF0 		move.b %d1,28(%a3)
 2903               	.L179:
 2904 1f4c 0839 0002 		add.l %d0,%d0
 2904      FFFF FEE0 
 2904      67F6 
 2905 1f56 11C0 FEF6 		add.l %d2,%d0
 2906               		lsl.l #3,%d0
 2907 1f5a 0839 0002 		sub.l %d2,%d0
 2907      FFFF FEE0 
 2907      67F6 
 2908 1f64 11FC 0001 		add.l %d0,%d0
 2908      FEE4 
 2909 1f6a 7000      		lea (%a2,%d0.l),%a0
 2910 1f6c 1016      		add.l (%a4),%a0
 2911 1f6e E188      		move.b #1,6(%a0)
 2912 1f70 802E 0001 	.L176:
 2913 1f74 3040      		move.b (%a3),%d0
 2914 1f76 2F08      		subq.b #1,%d0
 2915 1f78 387C 000A 		cmp.b #6,%d0
 2916 1f7c D9C7      		jhi .L180
 2917 1f7e 7000      		and.l #255,%d0
 2918 1f80 1014      		add.l %d0,%d0
 2919 1f82 E188      		move.l 44(%sp),%a6
 2920 1f84 802C 0001 		move.w (%a6,%d0.l),%d0
 2921 1f88 2203      		jmp %pc@(2,%d0:w)
 2922 1f8a E989      		.balignw 2,0x284c
 2923 1f8c 9283      		.swbeg	&7
 2924 1f8e 48C0      	.L182:
 2925 1f90 2241      		.word .L187-.L182
 2926 1f92 4871 0800 		.word .L180-.L182
 2927 1f96 206F 0038 		.word .L186-.L182
 2928 1f9a 4E90      		.word .L185-.L182
 2929               		.word .L181-.L182
 2930 1f9c 0839 0002 		.word .L183-.L182
 2930      FFFF FEE0 
 2930      67F6 
 2931 1fa6 11FC 0003 		.word .L181-.L182
68K GAS  file.s 			page 58


 2931      FEE4 
 2932 1fac 7000      	.L178:
 2933 1fae 1016      		clr.b 28(%a3)
 2934 1fb0 E188      		jra .L179
 2935 1fb2 802E 0001 	.L187:
 2936 1fb6 3240      		move.l %d2,%a0
 2937 1fb8 2F09      		add.l %d2,%a0
 2938 1fba 7000      		add.l %a0,%a0
 2939 1fbc 1014      		move.l %a0,%d0
 2940 1fbe E188      		add.l %d2,%d0
 2941 1fc0 802C 0001 		lsl.l #3,%d0
 2942 1fc4 2C03      		move.l %d0,%a0
 2943 1fc6 DC83      		sub.l %d2,%a0
 2944 1fc8 2A06      		add.l %a0,%a0
 2945 1fca DA83      		lea (%a2,%a0.l),%a0
 2946 1fcc 2205      		lea (10,%a0),%a1
 2947 1fce E989      		move.b (gXPosPlayer+2:w,%pc),(%a1)
 2948 1fd0 9285      		move.b (gXPosPlayer+3:w,%pc),11(%a0)
 2949 1fd2 48C0      		lea (12,%a0),%a1
 2950 1fd4 2041      		move.b (gYPosPlayer+2:w,%pc),(%a1)
 2951 1fd6 4870 0800 		move.b (gYPosPlayer+3:w,%pc),13(%a0)
 2952 1fda 226F 0040 	.L208:
 2953 1fde 4E91      		add.l (%a4),%a0
 2954               		move.b #1,6(%a0)
 2955 1fe0 0839 0002 	.L180:
 2955      FFFF FEE0 
 2955      67F6 
 2956 1fea 11FC 0002 		addq.l #1,%d2
 2956      FEE4 
 2957 1ff0 7000      		lea (78,%a3),%a3
 2958 1ff2 1016      		jra .L171
 2959 1ff4 E188      	.L186:
 2960 1ff6 802E 0001 		move.l %d2,%a0
 2961 1ffa 3040      		add.l %d2,%a0
 2962 1ffc 2F08      		add.l %a0,%a0
 2963 1ffe 7000      		move.l %a0,%d0
 2964 2000 1014      		add.l %d2,%d0
 2965 2002 E188      		lsl.l #3,%d0
 2966 2004 802C 0001 		move.l %d0,%a0
 2967 2008 2203      		sub.l %d2,%a0
 2968 200a ED89      		add.l %a0,%a0
 2969 200c D283      		lea (%a2,%a0.l),%a0
 2970 200e 48C0      		lea (10,%a0),%a1
 2971 2010 2241      		moveq #0,%d0
 2972 2012 4871 0800 		move.b (%a1),%d0
 2973 2016 206F 0048 		lsl.l #8,%d0
 2974 201a 4E90      		move.l %d0,%d1
 2975               		or.b 11(%a0),%d1
 2976 201c 0839 0002 		lea (14,%a0),%a6
 2976      FFFF FEE0 
 2976      67F6 
 2977 2026 11FC 0000 		moveq #0,%d0
 2977      FEE4 
 2978 202c 7000      		move.b (%a6),%d0
 2979 202e 1016      		lsl.l #8,%d0
 2980 2030 E188      		or.b 15(%a0),%d0
 2981 2032 802E 0001 		add.w %d1,%d0
68K GAS  file.s 			page 59


 2982 2036 3240      		move.w %d0,%d1
 2983 2038 2F09      		lsr.w #8,%d1
 2984 203a 7000      		move.b %d1,(%a1)
 2985 203c 1014      		move.b %d0,11(%a0)
 2986 203e E188      		jra .L208
 2987 2040 802C 0001 	.L183:
 2988 2044 DC86      		move.l %d2,%d0
 2989 2046 D686      		add.l %d2,%d0
 2990 2048 2C03      		move.l %d0,%d1
 2991 204a E98E      		add.l %d0,%d1
 2992 204c D686      		add.l %d2,%d1
 2993 204e 48C0      		lsl.l #3,%d1
 2994 2050 2043      		cmp.b #6,53(%a3)
 2995 2052 4870 0800 		jne .L188
 2996 2056 226F 0050 		sub.l %d2,%d1
 2997 205a 4E91      		add.l %d1,%d1
 2998 205c 206F 0054 		lea (%a2,%d1.l),%a0
 2999 2060 2250      		lea (10,%a0),%a1
 3000 2062 41F1 2800 		move.w (gXPosWorld+2:w,%pc),%d6
 3001 2066 721D      		add.w (gXPosPlayer+2:w,%pc),%d6
 3002 2068 D288      		addq.w #5,%d6
 3003 206a D281      		move.w %d6,%d1
 3004 206c 7000      		lsr.w #8,%d1
 3005 206e 1014      		move.b %d1,(%a1)
 3006 2070 E188      		move.b %d6,11(%a0)
 3007 2072 802C 0001 		lea (12,%a0),%a0
 3008 2076 2400      		move.l (gYPosPlayer:w,%pc),%d1
 3009 2078 E08A      		subq.w #2,%d1
 3010 207a 1582 1800 		move.w %d1,%d6
 3011 207e 1580 1801 		lsr.w #8,%d6
 3012 2082 41E8 001F 		move.b %d6,(%a0)
 3013 2086 2408      		move.b %d1,1(%a0)
 3014 2088 D488      	.L189:
 3015 208a 7000      		add.l %d0,%d0
 3016 208c 1016      	.L209:
 3017 208e E188      		add.l %d2,%d0
 3018 2090 802E 0001 		lsl.l #3,%d0
 3019 2094 2200      		sub.l %d2,%d0
 3020 2096 E089      		add.l %d0,%d0
 3021 2098 1581 2800 		lea (%a2,%d0.l),%a0
 3022 209c 1580 2801 		jra .L208
 3023 20a0 4231 7806 	.L188:
 3024 20a4 4FEF 0020 		move.l %d1,%a0
 3025 20a8 6000 FE04 		sub.l %d2,%a0
 3026               		add.l %a0,%a0
 3027 20ac 7601      		lea (%a2,%a0.l),%a0
 3028 20ae 6000 FE50 		lea (12,%a0),%a1
 3029               		moveq #0,%d1
 3030               		move.b (%a1),%d1
 3031               		lsl.l #8,%d1
 3032               		move.l %d1,%d6
 3033               		or.b 13(%a0),%d6
 3034 20b2 518F      		lea (16,%a0),%a0
 3035 20b4 48E7 3F3A 		moveq #0,%d1
 3036               		move.b (%a0),%d1
 3037 20b8 0839 0002 		lsl.l #8,%d1
 3037      FFFF FEE0 
68K GAS  file.s 			page 60


 3037      67F6 
 3038 20c2 11FC 0001 		or.b 1(%a0),%d1
 3038      FEE0 
 3039               		add.w %d6,%d1
 3040 20c8 0839 0002 		move.w %d1,%d6
 3040      FFFF FEE0 
 3040      67F6 
 3041 20d2 11FC 0061 		lsr.w #8,%d6
 3041      FEE6 
 3042 20d8 47FA 0000 		move.b %d6,(%a1)
 3043 20dc 7C00      		move.b %d1,1(%a1)
 3044 20de 244B      		jra .L189
 3045 20e0 41FA 0000 	.L185:
 3046 20e4 2F48 0028 		move.l %d5,%a0
 3047 20e8 49FA 0000 		move.l (%a0),-(%sp)
 3048 20ec 43FA DF76 		move.l 52(%sp),%a1
 3049 20f0 2F49 002C 		move.l (%a1),-(%sp)
 3050 20f4 4DFA 0000 		lea (__modsi3:w,%pc),%a0
 3051 20f8 41FA 0000 		jsr (%a0)
 3052 20fc 2A08      		addq.l #8,%sp
 3053               		tst.l %d0
 3054 20fe 226F 0028 		jne .L191
 3055 2102 BC91      		lea (getRandom:w,%pc),%a6
 3056 2104 6D28      		move.l %a6,%d4
 3057               		jsr (%a6)
 3058 2106 0839 0002 		move.l %d6,-(%sp)
 3058      FFFF FEE0 
 3058      67F6 
 3059 2110 11FC 0011 		move.l %d0,-(%sp)
 3059      FEE6 
 3060               		lea (__mulsi3:w,%pc),%a0
 3061 2116 0839 0002 		jsr (%a0)
 3061      FFFF FEE0 
 3061      67F6 
 3062 2120 11FC 0000 		addq.l #8,%sp
 3062      FEE0 
 3063 2126 4CDF 5CFC 		lea (__divsi3:w,%pc),%a0
 3064 212a 508F      		move.l %a0,%d7
 3065 212c 4E75      		pea 100.w
 3066               		move.l %d0,-(%sp)
 3067 212e 1213      		jsr (%a0)
 3068 2130 6700 01A0 		addq.l #8,%sp
 3069 2134 2054      		move.l %d0,%d6
 3070 2136 2406      		move.l %d0,%a6
 3071 2138 D486      		add.l %d0,%a6
 3072 213a 2002      		move.l %a6,%d0
 3073 213c D082      		add.l %a6,%d0
 3074 213e D086      		add.l %d6,%d0
 3075 2140 E788      		lsl.l #3,%d0
 3076 2142 9086      		sub.l %d6,%d0
 3077 2144 2240      		add.l %d0,%d0
 3078 2146 D3C0      		cmp.b #4,(%a2,%d0.l)
 3079 2148 43F2 9800 		jne .L191
 3080 214c 0C30 0001 		move.l %d4,%a1
 3080      9806 
 3081 2152 6600 0156 		jsr (%a1)
 3082 2156 0C01 0003 		move.l %d0,%d1
68K GAS  file.s 			page 61


 3083 215a 6700 0224 		add.l %d0,%d1
 3084 215e 0C01 0004 		add.l %d1,%d1
 3085 2162 6700 00A0 		add.l %d1,%d0
 3086 2166 5D01      		lsl.l #3,%d0
 3087 2168 0C01 0001 		pea 100.w
 3088 216c 6300 0096 		move.l %d0,-(%sp)
 3089 2170 D1C0      		move.l %d7,%a0
 3090 2172 701F      		jsr (%a0)
 3091 2174 D088      		addq.l #8,%sp
 3092 2176 D080      		moveq #-20,%d3
 3093 2178 7200      		add.l %d0,%d3
 3094 217a 1232 0800 		move.l %d4,%a1
 3095 217e E189      		jsr (%a1)
 3096 2180 8232 0801 		move.l %d0,%a1
 3097 2184 48C1      		add.l %d0,%a1
 3098 2186 41E8 001D 		add.l %a1,%a1
 3099 218a D1C8      		add.l %a1,%d0
 3100 218c 7000      		add.l %d0,%d0
 3101 218e 1032 8800 		add.l %d0,%d0
 3102 2192 E188      		pea 100.w
 3103 2194 8032 8801 		move.l %d0,-(%sp)
 3104 2198 0640 FFF2 		move.l %d7,%a0
 3105               		jsr (%a0)
 3106 219c 0839 0002 		addq.l #8,%sp
 3106      FFFF FEE0 
 3106      67F6 
 3107 21a6 11C0 FEF2 		moveq #-10,%d1
 3108               		add.l %d1,%d0
 3109 21aa 0839 0002 		tst.l %d3
 3109      FFFF FEE0 
 3109      67F6 
 3110 21b4 E040      		jne .L193
 3111 21b6 11C0 FEF0 		moveq #1,%d3
 3112               	.L193:
 3113 21ba 0839 0002 		tst.l %d0
 3113      FFFF FEE0 
 3113      67F6 
 3114 21c4 11C1 FEF6 		jne .L194
 3115               		moveq #-1,%d0
 3116 21c8 0839 0002 	.L194:
 3116      FFFF FEE0 
 3116      67F6 
 3117 21d2 11FC 000A 		pea (SPRITE_FIRE:w,%pc)
 3117      FEE0 
 3118 21d8 2054      		move.w %d0,%a0
 3119 21da 4A30 9808 		move.l %a0,-(%sp)
 3120 21de 6600 00CA 		move.w %d3,%a1
 3121 21e2 B0FC 0000 		move.l %a1,-(%sp)
 3122 21e6 57C0      		move.l %a6,%d0
 3123 21e8 4880      		add.l %a6,%d0
 3124 21ea 3040      		add.l %d6,%d0
 3125 21ec 93C8      		lsl.l #3,%d0
 3126 21ee 4A29 0008 		move.l %d0,%a0
 3127 21f2 6600 00B6 		sub.l %d6,%a0
 3128               		add.l %a0,%a0
 3129 21f6 4878 004E 		lea (%a2,%a0.l),%a0
 3130 21fa 42A7      		lea (12,%a0),%a1
68K GAS  file.s 			page 62


 3131 21fc 2F0B      		moveq #0,%d0
 3132 21fe 4E96      		move.b (%a1),%d0
 3133 2200 6000 0176 		lsl.l #8,%d0
 3134               		or.b 13(%a0),%d0
 3135 2204 2002      		move.w %d0,%a6
 3136 2206 D082      		move.l %a6,-(%sp)
 3137 2208 D086      		lea (10,%a0),%a0
 3138 220a E788      		moveq #0,%d0
 3139 220c 9086      		move.b (%a0),%d0
 3140 220e 2800      		lsl.l #8,%d0
 3141 2210 D880      		or.b 1(%a0),%d0
 3142 2212 260A      		move.w %d0,%a0
 3143 2214 D684      		move.l %a0,-(%sp)
 3144 2216 4A30 3808 		pea 7.w
 3145 221a 6600 00C0 		lea (addDynObj:w,%pc),%a0
 3146 221e B0FC 0000 		jsr (%a0)
 3147 2222 57C1      		lea (24,%sp),%sp
 3148 2224 4881      	.L191:
 3149 2226 48C1      		move.l %d2,%d6
 3150 2228 9681      		add.l %d2,%d6
 3151 222a 2243      		move.l %d6,%d0
 3152 222c 4A29 0008 		add.l %d6,%d0
 3153 2230 6600 00AA 		add.l %d2,%d0
 3154 2234 2208      		lsl.l #3,%d0
 3155 2236 D288      		move.l %d0,%a0
 3156 2238 D281      		sub.l %d2,%a0
 3157 223a D284      		add.l %a0,%a0
 3158 223c 43F2 1842 		lea (%a2,%a0.l),%a0
 3159 2240 7E00      		lea (10,%a0),%a6
 3160 2242 1E11      		moveq #0,%d0
 3161 2244 E14F      		move.b (%a6),%d0
 3162 2246 4847      		lsl.l #8,%d0
 3163 2248 4247      		or.b 1(%a6),%d0
 3164 224a 7200      		ext.l %d0
 3165 224c 1229 0001 		tst.b 53(%a3)
 3166 2250 4841      		jeq .L195
 3167 2252 4241      		lea (14,%a0),%a1
 3168 2254 8E81      		moveq #0,%d1
 3169 2256 7200      		move.b (%a1),%d1
 3170 2258 1229 0002 		lsl.l #8,%d1
 3171 225c E189      		or.b 15(%a0),%d1
 3172 225e 8287      		add.w %d1,%d0
 3173 2260 8229 0003 		move.w %d0,%d1
 3174 2264 2F01      		lsr.w #8,%d1
 3175 2266 D1C0      		move.b %d1,(%a6)
 3176 2268 43E8 001F 		move.b %d0,1(%a6)
 3177 226c 2209      		lea (12,%a0),%a1
 3178 226e D289      		moveq #0,%d0
 3179 2270 7000      		move.b (%a1),%d0
 3180 2272 1032 1800 		lsl.l #8,%d0
 3181 2276 E188      		move.l %d0,%d1
 3182 2278 8032 1801 		or.b 13(%a0),%d1
 3183 227c 3240      		lea (16,%a0),%a6
 3184 227e 2F09      		moveq #0,%d0
 3185 2280 41E8 001D 		move.b (%a6),%d0
 3186 2284 D1C8      		lsl.l #8,%d0
 3187 2286 7000      		or.b 17(%a0),%d0
68K GAS  file.s 			page 63


 3188 2288 1032 8800 		add.w %d1,%d0
 3189 228c E188      		move.w %d0,%d1
 3190 228e 8032 8801 		lsr.w #8,%d1
 3191 2292 3040      		move.b %d1,(%a1)
 3192 2294 2F08      		move.b %d0,13(%a0)
 3193 2296 41FA DF1E 		add.l (%a4),%a0
 3194 229a 4E90      		move.b #1,6(%a0)
 3195 229c 4878 004E 	.L196:
 3196 22a0 42A7      		move.l %d6,%d0
 3197 22a2 2F0B      		add.l %d6,%d0
 3198 22a4 4E96      		jra .L209
 3199 22a6 4FEF 0018 	.L195:
 3200               		lea (gXPosPlayer:w,%pc),%a0
 3201 22aa 2254      		move.l (%a0),%d1
 3202 22ac D482      		add.l (gXPosWorld:w,%pc),%d1
 3203 22ae D486      		lea (getRandom:w,%pc),%a1
 3204 22b0 E78A      		move.l %a1,%d7
 3205 22b2 2042      		cmp.l %d1,%d0
 3206 22b4 91C6      		jge .L197
 3207 22b6 D1C8      		jsr (%a1)
 3208 22b8 41F2 8800 		moveq #95,%d1
 3209 22bc 4A31 8808 		cmp.l %d0,%d1
 3210 22c0 6610      		jge .L199
 3211 22c2 B2FC 0000 		moveq #0,%d0
 3212 22c6 57C0      		move.b (%a6),%d0
 3213 22c8 4880      		lsl.l #8,%d0
 3214 22ca 3240      		or.b 1(%a6),%d0
 3215 22cc 91C9      		addq.w #2,%d0
 3216 22ce 4228 0008 	.L206:
 3217               		move.w %d0,%d1
 3218 22d2 5286      		lsr.w #8,%d1
 3219 22d4 47EB 004E 		move.b %d1,(%a6)
 3220 22d8 6000 FE24 		move.b %d0,1(%a6)
 3221               	.L199:
 3222 22dc 2245      		move.l %d6,%d0
 3223 22de 2611      		add.l %d6,%d0
 3224 22e0 2002      		add.l %d2,%d0
 3225 22e2 D082      		lsl.l #3,%d0
 3226 22e4 D086      		sub.l %d2,%d0
 3227 22e6 E788      		add.l %d0,%d0
 3228 22e8 9086      		lea 12(%a2,%d0.l),%a6
 3229 22ea 2E00      		moveq #0,%d0
 3230 22ec DE80      		move.b (%a6),%d0
 3231 22ee 43F2 780A 		lsl.l #8,%d0
 3232 22f2 7200      		or.b 1(%a6),%d0
 3233 22f4 1211      		move.w %d0,%a1
 3234 22f6 E189      		lea (gYPosPlayer:w,%pc),%a0
 3235 22f8 8229 0001 		cmp.l (%a0),%a1
 3236 22fc 3241      		jge .L201
 3237 22fe 729D      		move.l %d7,%a0
 3238 2300 D283      		jsr (%a0)
 3239 2302 B3C1      		moveq #95,%d1
 3240 2304 6DA4      		cmp.l %d0,%d1
 3241 2306 0683 0000 		jge .L196
 3241      0263 
 3242 230c B689      		moveq #0,%d0
 3243 230e 6D9A      		move.b (%a6),%d0
68K GAS  file.s 			page 64


 3244 2310 2208      		lsl.l #8,%d0
 3245 2312 D288      		or.b 1(%a6),%d0
 3246 2314 D281      		addq.w #2,%d0
 3247 2316 DE81      	.L207:
 3248 2318 43F2 7842 		move.w %d0,%d1
 3249 231c 7E00      		lsr.w #8,%d1
 3250 231e 1E11      		move.b %d1,(%a6)
 3251 2320 E14F      		move.b %d0,1(%a6)
 3252 2322 4847      		jra .L196
 3253 2324 4247      	.L197:
 3254 2326 7200      		jsr (%a1)
 3255 2328 1229 0001 		moveq #95,%d1
 3256 232c 4841      		cmp.l %d0,%d1
 3257 232e 4241      		jge .L199
 3258 2330 8E81      		moveq #0,%d0
 3259 2332 7200      		move.b (%a6),%d0
 3260 2334 1229 0002 		lsl.l #8,%d0
 3261 2338 E189      		or.b 1(%a6),%d0
 3262 233a 8287      		subq.w #2,%d0
 3263 233c 8229 0003 		jra .L206
 3264 2340 2F01      	.L201:
 3265 2342 D1C0      		move.l %d7,%a0
 3266 2344 43E8 001F 		jsr (%a0)
 3267 2348 2209      		moveq #95,%d1
 3268 234a D289      		cmp.l %d0,%d1
 3269 234c 7000      		jge .L196
 3270 234e 1032 1800 		moveq #0,%d0
 3271 2352 E188      		move.b (%a6),%d0
 3272 2354 8032 1801 		lsl.l #8,%d0
 3273 2358 3240      		or.b 1(%a6),%d0
 3274 235a 2F09      		subq.w #2,%d0
 3275 235c 41E8 001D 		jra .L207
 3276 2360 D1C8      	.L181:
 3277 2362 7000      		move.l %d2,%a0
 3278 2364 1032 8800 		add.l %d2,%a0
 3279 2368 E188      		add.l %a0,%a0
 3280 236a 8032 8801 		move.l %a0,%d0
 3281 236e 3040      		add.l %d2,%d0
 3282 2370 2F08      		lsl.l #3,%d0
 3283 2372 41FA DE42 		move.l %d0,%a0
 3284 2376 4E90      		sub.l %d2,%a0
 3285               		add.l %a0,%a0
 3286 2378 4FEF 000C 		lea (%a2,%a0.l),%a0
 3287 237c 6000 FF2C 		lea (10,%a0),%a1
 3288               		moveq #0,%d0
 3289 2380 0C2B 0001 		move.b (%a1),%d0
 3289      0013 
 3290 2386 6600 00E4 		lsl.l #8,%d0
 3291 238a 72FF      		move.l %d0,%d1
 3292               		or.b 11(%a0),%d1
 3293 238c 2602      		moveq #14,%d6
 3294 238e D682      		lea (%a0,%d6.l),%a6
 3295 2390 D686      		moveq #0,%d0
 3296 2392 E78B      		move.b (%a6),%d0
 3297 2394 9686      		lsl.l #8,%d0
 3298 2396 D1C3      		or.b 1(%a6),%d0
 3299 2398 43E8 001F 		add.w %d1,%d0
68K GAS  file.s 			page 65


 3300 239c D3C9      		move.w %d0,%d1
 3301 239e 7000      		lsr.w #8,%d1
 3302 23a0 1032 9800 		move.b %d1,(%a1)
 3303 23a4 E188      		move.b %d0,11(%a0)
 3304 23a6 8032 9801 		lea (12,%a0),%a1
 3305 23aa 48C0      		moveq #0,%d0
 3306 23ac 41E8 001D 		move.b (%a1),%d0
 3307 23b0 D1C8      		lsl.l #8,%d0
 3308 23b2 7E00      		move.l %d0,%d1
 3309 23b4 1E32 8800 		or.b 13(%a0),%d1
 3310 23b8 E18F      		moveq #16,%d6
 3311 23ba 2807      		lea (%a0,%d6.l),%a6
 3312 23bc 8832 8801 		moveq #0,%d0
 3313 23c0 3E01      		move.b (%a6),%d0
 3314 23c2 E94F      		lsl.l #8,%d0
 3315 23c4 3241      		or.b 1(%a6),%d0
 3316 23c6 92C7      		add.w %d1,%d0
 3317 23c8 3E09      		move.w %d0,%d1
 3318 23ca DE44      		lsr.w #8,%d1
 3319               		move.b %d1,(%a1)
 3320 23cc 0839 0002 		move.b %d0,13(%a0)
 3320      FFFF FEE0 
 3320      67F6 
 3321 23d6 11C7 FEF2 		jra .L208
 3323 23da 0839 0002 		.align	2
 3323      FFFF FEE0 
 3323      67F6 
 3324 23e4 E047      		.globl	drawDynObj
 3326               	drawDynObj:
 3327 23ea 0839 0002 		lea (-28,%sp),%sp
 3327      FFFF FEE0 
 3327      67F6 
 3328 23f4 11C0 FEF6 		movem.l #16186,-(%sp)
 3329 23f8 2814      		lea (listDynDefender:w,%pc),%a3
 3330 23fa 2043      		moveq #0,%d4
 3331 23fc D1C4      		move.l %a3,%a2
 3332 23fe 43E8 001F 		lea (gNoOfDynObj:w,%pc),%a0
 3333 2402 2E09      		move.l %a0,64(%sp)
 3334 2404 DE89      		lea (NKClib_page:w,%pc),%a1
 3335 2406 7000      		move.l %a1,52(%sp)
 3336 2408 1032 7800 		lea (GDP_DRAWTO:w,%pc),%a4
 3337 240c E188      		move.l %a4,48(%sp)
 3338 240e 8032 7801 		lea (gXPosWorld:w,%pc),%a0
 3339 2412 3240      		move.l %a0,56(%sp)
 3340 2414 2F09      		lea (CMDPRINT3:w,%pc),%a1
 3341 2416 41E8 001D 		move.l %a1,60(%sp)
 3342 241a D1C8      	.L211:
 3343 241c 7E00      		move.l 64(%sp),%a1
 3344 241e 1E32 8800 		cmp.l (%a1),%d4
 3345 2422 E18F      		jlt .L218
 3346 2424 8E32 8801 		movem.l (%sp)+,#23804
 3347 2428 2247      		lea (28,%sp),%sp
 3348 242a 2001      		rts
 3349 242c D081      	.L218:
 3350 242e D081      		move.b (%a3),%d5
 3351 2430 2E00      		jeq .L212
 3352 2432 EB8F      		move.l 52(%sp),%a4
68K GAS  file.s 			page 66


 3353 2434 2047      		move.l (%a4),%a6
 3354 2436 D1C0      		move.l %d4,%d2
 3355 2438 D1C1      		add.l %d4,%d2
 3356 243a 3249      		move.l %d2,%d3
 3357 243c 4871 8800 		add.l %d2,%d3
 3358 2440 206F 0034 		add.l %d4,%d3
 3359 2444 4E90      		lsl.l #3,%d3
 3360 2446 D683      		sub.l %d4,%d3
 3361 2448 41F2 3800 		move.l %d3,%d1
 3362 244c 508F      		add.l %d3,%d1
 3363 244e 4A30 4808 		lea (%a2,%d1.l),%a4
 3364 2452 6600 FE56 		lea (%a4,%a6.l),%a0
 3365 2456 4A84      		cmp.b #1,8(%a0)
 3366 2458 57C0      		jne .L212
 3367 245a 4880      		cmp.b #1,6(%a0)
 3368 245c 3240      		jne .L212
 3369 245e 91C9      		moveq #10,%d7
 3370 2460 4A28 0008 		add.l %a4,%d7
 3371 2464 6600 FE44 		move.l %d7,%a0
 3372 2468 6000 FD8C 		moveq #0,%d0
 3373               		move.b (%a0),%d0
 3374 246c 7201      		lsl.l #8,%d0
 3375 246e 6000 FF1C 		or.b 1(%a0),%d0
 3376               		move.w %d0,%a1
 3377               		move.l %a1,40(%sp)
 3378               		cmp.b #3,%d5
 3379               		jeq .L213
 3380               		moveq #0,%d0
 3381 2472 2F0B      		move.b 28(%a3),%d0
 3382 2474 2F0A      		addq.l #7,%d0
 3383 2476 223A 0000 		add.l %d0,%d0
 3384 247a 347A 0000 		add.l %d0,%d0
 3385 247e 327A 0000 		add.l %d1,%d0
 3386 2482 41FA F10A 		moveq #0,%d1
 3387 2486 47FA 0000 		move.b 1(%a2,%d0.l),%d1
 3388 248a 4A93      		lsl.w #8,%d1
 3389 248c 6622      		swap %d1
 3390 248e 42A7      		clr.w %d1
 3391 2490 42A7      		moveq #0,%d6
 3392 2492 3641      		move.b 2(%a2,%d0.l),%d6
 3393 2494 2F0B      		swap %d6
 3394 2496 2F0A      		clr.w %d6
 3395 2498 2F09      		or.l %d1,%d6
 3396 249a 4878 0003 		moveq #0,%d1
 3397 249e 4E90      		move.b 3(%a2,%d0.l),%d1
 3398 24a0 2040      		lsl.l #8,%d1
 3399 24a2 4228 0013 		or.l %d6,%d1
 3400               		or.b 4(%a2,%d0.l),%d1
 3401 24a6 4FEF 0018 		move.w %a1,%d0
 3402 24aa 245F      		ext.l %d0
 3403 24ac 265F      		cmp.b #4,%d5
 3404 24ae 4E75      		jeq .L214
 3405               		subq.b #6,%d5
 3406 24b0 42A7      		cmp.b #1,%d5
 3407 24b2 42A7      		jhi .L215
 3408 24b4 4441      	.L214:
 3409 24b6 3641      		move.l 56(%sp),%a4
68K GAS  file.s 			page 67


 3410 24b8 2F0B      		move.l (%a4),%a1
 3411 24ba 2F0A      		lea (-59,%a1),%a4
 3412 24bc 2F09      		cmp.l %a4,%d0
 3413 24be 4878 0003 		jlt .L216
 3414 24c2 4E90      		move.l %a1,%d3
 3415 24c4 2040      		add.l #571,%d3
 3416 24c6 117C 0001 		cmp.l %d3,%d0
 3416      0013 
 3417 24cc 60D8      		jgt .L216
 3418               		move.l %d1,-(%sp)
 3419               		move.l %d2,%d3
 3420               		add.l %d2,%d3
 3421               		add.l %d4,%d3
 3422               		lsl.l #3,%d3
 3423 24ce 43FA FFA2 		sub.l %d4,%d3
 3424 24d2 4ED1      		move.l %d3,%d5
 3425               		add.l %d3,%d5
 3426               		add.l %a2,%d5
 3427               		move.w #12,%a4
 3428               		add.l %d5,%a4
 3429               		moveq #0,%d0
 3430 24d4 2F0A      		move.b (%a4),%d0
 3431 24d6 2F02      		lsl.l #8,%d0
 3432 24d8 1038 FE60 		or.b 1(%a4),%d0
 3433 24dc 1438 FE62 		move.w %d0,%a0
 3434 24e0 E14A      		move.l %a0,-(%sp)
 3435 24e2 0240 00FF 		move.w 50(%sp),%a0
 3436 24e6 D440      		sub.w %a1,%a0
 3437 24e8 1002      		move.w %a0,%a0
 3438 24ea 0002 0010 		move.l %a0,-(%sp)
 3439 24ee 41FA 0000 		move.l 72(%sp),%a1
 3440 24f2 4290      		jsr (%a1)
 3441 24f4 45FA 0000 		lea (%a6,%d3.l),%a0
 3442 24f8 0C00 FFFF 		lea (29,%a0),%a1
 3443 24fc 661C      		move.l %a1,%d1
 3444 24fe 41FA 0000 		add.l %a1,%d1
 3445 2502 4290      		move.w #10,%a1
 3446 2504 41FA 0000 		add.l %d5,%a1
 3447 2508 20BA 0000 		moveq #0,%d0
 3448 250c 7001      		move.b (%a1),%d0
 3449 250e 2480      		lsl.l #8,%d0
 3450 2510 43FA E774 		or.b 1(%a1),%d0
 3451 2514 241F      		move.l 68(%sp),%a1
 3452 2516 245F      		move.l (%a1),56(%sp)
 3453 2518 4ED1      		sub.w 58(%sp),%d0
 3454               		move.w %d0,%d3
 3455 251a 0800 0004 		lsr.w #8,%d3
 3456 251e 6676      	.L226:
 3457 2520 7001      		move.b %d3,(%a2,%d1.l)
 3458 2522 B092      		move.b %d0,1(%a2,%d1.l)
 3459 2524 6610      		lea (31,%a0),%a0
 3460 2526 41FA FF4A 		move.l %a0,%d3
 3461 252a 4E90      		add.l %a0,%d3
 3462 252c 41FA 0000 		moveq #0,%d0
 3463 2530 20BA 0000 		move.b (%a4),%d0
 3464 2534 4292      		lsl.l #8,%d0
 3465               		or.b 1(%a4),%d0
68K GAS  file.s 			page 68


 3466 2536 41FA E692 		move.l %d0,%d1
 3467 253a 0C02 FFFE 		lsr.l #8,%d1
 3468 253e 6746      		move.b %d1,(%a2,%d3.l)
 3469 2540 41FA E66A 		move.b %d0,1(%a2,%d3.l)
 3470 2544 0C02 FFFD 		lea (12,%sp),%sp
 3471 2548 673C      	.L216:
 3472 254a 41FA E632 		move.l %a6,%d0
 3473 254e 0C02 FFFB 		add.l %a6,%d0
 3474 2552 6732      		add.l %d0,%d0
 3475 2554 41FA E63E 		add.l %d2,%d2
 3476 2558 0C02 FFF7 		add.l %d4,%d2
 3477 255c 6728      		lsl.l #3,%d2
 3478 255e 41FA E68C 		sub.l %d4,%d2
 3479 2562 0C02 FFFA 		add.l %d2,%d2
 3480 2566 671E      		add.l %d2,%d0
 3481 2568 41FA E6AA 		lea 66(%a2,%d0.l),%a0
 3482 256c 0C02 FFF9 		moveq #0,%d0
 3483 2570 6714      		move.b 28(%a3),%d0
 3484 2572 41FA E6C4 		addq.l #7,%d0
 3485 2576 0C02 FFF6 		add.l %d0,%d0
 3486 257a 670A      		add.l %d0,%d0
 3487 257c 0C02 FFF5 		add.l %d2,%d0
 3488 2580 660E      		moveq #0,%d5
 3489 2582 41FA E6DC 		move.b 1(%a2,%d0.l),%d5
 3490               		lsl.w #8,%d5
 3491 2586 4E90      		swap %d5
 3492 2588 41FA 0000 		clr.w %d5
 3493 258c 20BA 0000 		moveq #0,%d1
 3494               		move.b 2(%a2,%d0.l),%d1
 3495 2590 241F      		swap %d1
 3496 2592 245F      		clr.w %d1
 3497 2594 4E75      		or.l %d1,%d5
 3498               		moveq #0,%d1
 3499 2596 7001      		move.b 3(%a2,%d0.l),%d1
 3500 2598 2480      		lsl.l #8,%d1
 3501 259a 609A      		or.l %d5,%d1
 3502               		or.b 4(%a2,%d0.l),%d1
 3503               		move.l %d1,%d0
 3504               		clr.w %d1
 3505 007d 2020 2000 		swap %d1
 3506               		lsr.w #8,%d1
 3507 0081 00        		move.b %d1,(%a0)
 3508               		move.l %d0,%d1
 3509 0082 2020 2020 		clr.w %d1
 3509      2020 2000 
 3510               		swap %d1
 3511 008a 783A 2000 		move.b %d1,1(%a0)
 3512               		move.l %d0,%d1
 3513 008e 793A 2000 		lsr.l #8,%d1
 3514               		move.b %d1,2(%a0)
 3515               		move.b %d0,3(%a0)
 3516               		lea (%a2,%d2.l),%a0
 3517               		clr.b 6(%a6,%a0.l)
 3518               	.L212:
 3519 259c 48E7 393A 		addq.l #1,%d4
 3520 25a0 1638 FED0 		lea (78,%a3),%a3
 3521 25a4 1038 FED2 		jra .L211
68K GAS  file.s 			page 69


 3522 25a8 45FA 0000 	.L215:
 3523 25ac 7001      		move.l %d1,-(%sp)
 3524 25ae B092      		lea (12,%a4),%a4
 3525 25b0 6600 00D8 		moveq #0,%d1
 3526               		move.b (%a4),%d1
 3527 25b4 0839 0002 		lsl.l #8,%d1
 3527      FFFF FEE0 
 3527      67F6 
 3528 25be 11FC 0040 		or.b 1(%a4),%d1
 3528      FEC0 
 3529 25c4 4292      		move.w %d1,%a0
 3530               		move.l %a0,-(%sp)
 3531 25c6 4878 0002 		move.l %d0,-(%sp)
 3532 25ca 42A7      		move.l 72(%sp),%a1
 3533 25cc 487A 0000 		jsr (%a1)
 3534 25d0 4878 00C8 		lea (%a6,%d3.l),%a0
 3535 25d4 4878 000A 		lea (29,%a0),%a1
 3536 25d8 47FA DECC 		move.l %a1,%d1
 3537 25dc 4E93      		add.l %a1,%d1
 3538 25de 4FEF 0014 		move.l %d7,%a1
 3539 25e2 7001      		moveq #0,%d0
 3540 25e4 B092      		move.b (%a1),%d0
 3541 25e6 6600 00BA 		lsl.l #8,%d0
 3542               		or.b 1(%a1),%d0
 3543 25ea 0839 0002 		move.l %d0,%d3
 3543      FFFF FEE0 
 3543      67F6 
 3544 25f4 11FC 0040 		lsr.l #8,%d3
 3544      FEC0 
 3545 25fa 4292      		jra .L226
 3546               	.L213:
 3547 25fc 4878 0002 		cmp.b #1,19(%a3)
 3548 2600 42A7      		jne .L219
 3549 2602 487A 0000 		moveq #-1,%d3
 3550 2606 4878 00C8 	.L217:
 3551 260a 4878 000A 		add.l %d2,%d2
 3552 260e 4E93      		add.l %d4,%d2
 3553 2610 4FEF 0014 		lsl.l #3,%d2
 3554 2614 7001      		sub.l %d4,%d2
 3555 2616 B092      		move.l %d2,%d7
 3556 2618 6600 00A0 		add.l %d2,%d7
 3557               		add.l %a2,%d7
 3558 261c 0839 0002 		move.w #12,%a6
 3558      FFFF FEE0 
 3558      67F6 
 3559 2626 11FC 0040 		add.l %d7,%a6
 3559      FEC0 
 3560 262c 4292      		moveq #0,%d0
 3561               		move.b (%a6),%d0
 3562 262e 7400      		lsl.l #8,%d0
 3563 2630 1403      		or.b 1(%a6),%d0
 3564 2632 4878 0001 		ext.l %d0
 3565 2636 2F02      		move.w %d3,%d1
 3566 2638 487A 0000 		lsl.w #4,%d1
 3567 263c 4878 00C8 		move.w %d3,%a4
 3568 2640 4878 000A 		sub.w %d1,%a4
 3569 2644 4E93      		move.w %a4,%d1
68K GAS  file.s 			page 70


 3570 2646 4FEF 0014 		add.w 42(%sp),%d1
 3571 264a 7001      	#APP
 3572 264c B092      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3573 264e 6600 0082 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3574               	| 0 "" 2
 3575 2652 0839 0002 	#NO_APP
 3575      FFFF FEE0 
 3575      67F6 
 3576 265c 11FC 0040 		move.b %d1,-270.w
 3576      FEC0 
 3577 2662 4292      	#APP
 3578               	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3579 2664 4878 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3580 2668 2F02      	| 0 "" 2
 3581 266a 487A 0000 	#NO_APP
 3582 266e 4878 00C8 		asr.w #8,%d1
 3583 2672 4878 000A 		move.b %d1,-272.w
 3584 2676 4E93      	#APP
 3585 2678 4FEF 0014 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3586 267c 0C03 0070 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3587 2680 6668      	| 0 "" 2
 3588               	#NO_APP
 3589 2682 42A7      		move.b %d0,-266.w
 3590 2684 41FA 0000 	#APP
 3591 2688 4E90      	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3592               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3593               	| 0 "" 2
 3594 268a 0839 0002 	#NO_APP
 3594      FFFF FEE0 
 3594      67F6 
 3595 2694 11FC 0010 		move.b #1,-284.w
 3595      FEC0 
 3596 269a 7001      		moveq #0,%d0
 3597 269c 2480      		move.b (%a6),%d0
 3598 269e 6000 FF26 		lsl.l #8,%d0
 3599               		or.b 1(%a6),%d0
 3600               		move.w %d0,%a0
 3601 26a2 0839 0002 		move.l %a0,-(%sp)
 3601      FFFF FEE0 
 3601      67F6 
 3602 26ac 11FC 0010 		move.w #10,%a4
 3602      FEC0 
 3603 26b2 7001      		add.l %d7,%a4
 3604 26b4 2480      		moveq #0,%d0
 3605 26b6 6000 FF44 		move.b (%a4),%d0
 3606               		lsl.l #8,%d0
 3607               		or.b 1(%a4),%d0
 3608 26ba 0839 0002 		move.l %d3,%d1
 3608      FFFF FEE0 
 3608      67F6 
 3609 26c4 11FC 0010 		lsl.l #4,%d1
 3609      FEC0 
 3610 26ca 7001      		sub.l %d3,%d1
 3611 26cc 2480      		ext.l %d0
 3612 26ce 6000 FF5E 		move.l %d1,%a1
 3613               		pea (%a1,%d0.l)
 3614               		move.l 56(%sp),%a0
68K GAS  file.s 			page 71


 3615 26d2 0839 0002 		jsr (%a0)
 3615      FFFF FEE0 
 3615      67F6 
 3616 26dc 11FC 0010 	#APP
 3616      FEC0 
 3617 26e2 7001      	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3618 26e4 2480      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3619 26e6 6000 FF7C 	| 0 "" 2
 3620               	#NO_APP
 3621 26ea 0C03 FF9B 		move.b #3,-284.w
 3622 26ee 6792      		moveq #0,%d0
 3623 26f0 4A03      		move.b (%a6),%d0
 3624 26f2 663E      		lsl.l #8,%d0
 3625 26f4 1438 FED0 		or.b 1(%a6),%d0
 3626 26f8 0C02 FF80 		move.w %d0,%a1
 3627 26fc 6204      		move.l %a1,-(%sp)
 3628 26fe 1038 FED2 		moveq #0,%d0
 3629               		move.b (%a4),%d0
 3630 2702 0602 FF80 		lsl.l #8,%d0
 3631 2706 0C02 0064 		or.b 1(%a4),%d0
 3632 270a 6706      		move.l %d3,%d6
 3633 270c 0C02 FF84 		add.l %d3,%d6
 3634 2710 6608      		move.l %d6,%d5
 3635               		add.l %d3,%d5
 3636 2712 41FA E498 		move.l %d5,%d1
 3637 2716 4E90      		lsl.l #4,%d1
 3638 2718 7601      		sub.l %d5,%d1
 3639               		ext.l %d0
 3640 271a 0C02 0073 		move.l %d1,%a0
 3641 271e 6600 01A2 		pea (%a0,%d0.l)
 3642 2722 49FA E4A6 		move.l 64(%sp),%a1
 3643 2726 4E94      		jsr (%a1)
 3644 2728 4E94      	#APP
 3645               	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3646 272a 41FA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3647 272e 20BA 0000 	| 0 "" 2
 3648               	#NO_APP
 3649               		move.b #2,-284.w
 3650 2732 7E7D 7000 		moveq #0,%d0
 3650      48E7 0006 
 3650      4E41 4CDF 
 3650      6000 1000 
 3650      3801 3602 
 3651 2746 4DFA 0000 		move.b (%a6),%d0
 3652 274a D996      		lsl.l #8,%d0
 3653 274c 49FA 0000 		or.b 1(%a6),%d0
 3654 2750 D794      		move.w %d0,%a0
 3655 2752 7001      		move.l %a0,-(%sp)
 3656 2754 B092      		moveq #0,%d0
 3657 2756 6600 010A 		move.b (%a4),%d0
 3658               		lsl.l #8,%d0
 3659 275a 0839 0002 		or.b 1(%a4),%d0
 3659      FFFF FEE0 
 3659      67F6 
 3660 2764 11FC 0040 		move.l %d3,%d1
 3660      FEC0 
 3661 276a 4292      		lsl.l #6,%d1
68K GAS  file.s 			page 72


 3662               		add.l %d3,%d1
 3663 276c 4878 0002 		ext.l %d0
 3664 2770 42A7      		move.l %d1,%a1
 3665 2772 487A 0000 		pea (%a1,%d0.l)
 3666 2776 4878 0096 		move.l 72(%sp),%a0
 3667 277a 4878 000A 		jsr (%a0)
 3668 277e 4E93      	#APP
 3669 2780 4FEF 0014 	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3670 2784 7001      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3671 2786 B092      	| 0 "" 2
 3672 2788 6600 00F0 	#NO_APP
 3673               		move.b #0,-284.w
 3674 278c 0839 0002 		moveq #0,%d0
 3674      FFFF FEE0 
 3674      67F6 
 3675 2796 11FC 0040 		move.b (%a6),%d0
 3675      FEC0 
 3676 279c 4292      		lsl.l #8,%d0
 3677               		or.b 1(%a6),%d0
 3678 279e 4878 0002 		move.w %d0,%a1
 3679 27a2 42A7      		move.l %a1,-(%sp)
 3680 27a4 487A 0000 		moveq #0,%d0
 3681 27a8 4878 0082 		move.b (%a4),%d0
 3682 27ac 4878 000A 		lsl.l #8,%d0
 3683 27b0 4E93      		or.b 1(%a4),%d0
 3684 27b2 4FEF 0014 		add.l %d6,%d6
 3685 27b6 7001      		add.l %d6,%d3
 3686 27b8 B092      		move.l %d3,%d6
 3687 27ba 6600 00D6 		lsl.l #4,%d6
 3688               		add.l %d6,%d3
 3689 27be 0839 0002 		ext.l %d0
 3689      FFFF FEE0 
 3689      67F6 
 3690 27c8 11FC 0040 		move.l %d3,%a0
 3690      FEC0 
 3691 27ce 4292      		pea (%a0,%d0.l)
 3692               		move.l 80(%sp),%a1
 3693 27d0 42A7      		jsr (%a1)
 3694 27d2 2F16      		move.l 84(%sp),%a0
 3695 27d4 487A 0000 		move.l (%a0),%a1
 3696 27d8 4878 0096 		lea (%a1,%d2.l),%a0
 3697 27dc 4878 000A 		moveq #29,%d1
 3698 27e0 4E93      		add.l %a0,%d1
 3699 27e2 4FEF 0014 		add.l %d1,%d1
 3700 27e6 7001      		moveq #0,%d0
 3701 27e8 B092      		move.b (%a4),%d0
 3702 27ea 6600 00BE 		lsl.l #8,%d0
 3703               		or.b 1(%a4),%d0
 3704 27ee 0839 0002 		move.l %d0,%d2
 3704      FFFF FEE0 
 3704      67F6 
 3705 27f8 11FC 0040 		lsr.l #8,%d2
 3705      FEC0 
 3706 27fe 4292      		move.b %d2,(%a2,%d1.l)
 3707               		move.b %d0,1(%a2,%d1.l)
 3708 2800 42A7      		lea (31,%a0),%a0
 3709 2802 2F14      		move.l %a0,%d2
68K GAS  file.s 			page 73


 3710 2804 487A 0000 		add.l %a0,%d2
 3711 2808 4878 0082 		moveq #0,%d0
 3712 280c 4878 000A 		move.b (%a6),%d0
 3713 2810 4E93      		lsl.l #8,%d0
 3714 2812 4FEF 0014 		or.b 1(%a6),%d0
 3715 2816 4CDF 5C9C 		move.l %d0,%d1
 3716 281a 4E75      		lsr.l #8,%d1
 3717               		move.b %d1,(%a2,%d2.l)
 3718 281c 0C02 0078 		move.b %d0,1(%a2,%d2.l)
 3719 2820 6608      		clr.b 6(%a1,%d7.l)
 3720 2822 41FA E370 		lea (32,%sp),%sp
 3721 2826 6000 00A6 		jra .L212
 3722               	.L219:
 3723 282a 0C02 0020 		moveq #1,%d3
 3724 282e 6610      		jra .L217
 3726 2834 4E90      		.align	2
 3727               		.globl	clearDynObj
 3729 283a 4E90      	clearDynObj:
 3730 283c 6000 FEF4 		subq.l #8,%sp
 3731               		movem.l #16186,-(%sp)
 3732 2840 0C02 0071 	#APP
 3733 2844 660C      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3734 2846 41FA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3735 284a 7005      	| 0 "" 2
 3736 284c 2080      	#NO_APP
 3737 284e 6000 FEDA 		move.b #1,-288.w
 3738               	#APP
 3739 2852 0C02 0070 	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3740 2856 6700 FED2 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3741 285a 4A03      	| 0 "" 2
 3742 285c 67D8      	#NO_APP
 3743 285e 6000 FECA 		move.b #97,-282.w
 3744               		lea (listDynDefender:w,%pc),%a3
 3745               		moveq #0,%d6
 3746 2862 0839 0002 		move.l %a3,%a2
 3746      FFFF FEE0 
 3746      67F6 
 3747 286c 11FC 0010 		lea (gNoOfDynObj:w,%pc),%a0
 3747      FEC0 
 3748 2872 7001      		move.l %a0,40(%sp)
 3749 2874 2480      		lea (NKClib_page:w,%pc),%a4
 3750 2876 6000 FEF4 		lea (GDP_DRAWTO:w,%pc),%a1
 3751               		move.l %a1,44(%sp)
 3752               		lea (memset:w,%pc),%a6
 3753 287a 0839 0002 		lea (gXPosWorld:w,%pc),%a0
 3753      FFFF FEE0 
 3753      67F6 
 3754 2884 11FC 0010 		move.l %a0,%d5
 3754      FEC0 
 3755 288a 7001      	.L228:
 3756 288c 2480      		move.l 40(%sp),%a1
 3757 288e 6000 FF0E 		cmp.l (%a1),%d6
 3758               		jlt .L239
 3759               	#APP
 3760 2892 0839 0002 	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3760      FFFF FEE0 
 3760      67F6 
68K GAS  file.s 			page 74


 3761 289c 11FC 0010 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3761      FEC0 
 3762 28a2 7001      	| 0 "" 2
 3763 28a4 2480      	#NO_APP
 3764 28a6 6000 FF28 		move.b #17,-282.w
 3765               	#APP
 3766               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3767 28aa 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3767      FFFF FEE0 
 3767      67F6 
 3768 28b4 11FC 0010 	| 0 "" 2
 3768      FEC0 
 3769 28ba 7001      	#NO_APP
 3770 28bc 2480      		move.b #0,-288.w
 3771 28be 6000 FF40 		movem.l (%sp)+,#23804
 3772               		addq.l #8,%sp
 3773 28c2 0C02 0065 		rts
 3774 28c6 6600 FF54 	.L239:
 3775 28ca 41FA E2B2 		move.b (%a3),%d1
 3776               		jeq .L230
 3777 28ce 4E90      		move.l (%a4),%a0
 3778 28d0 6000 FE58 		move.l %d6,%d2
 3779               		add.l %d6,%d2
 3780               		move.l %d2,%d0
 3781               		add.l %d2,%d0
 3782               		add.l %d6,%d0
 3783               		lsl.l #3,%d0
 3784 28d4 48E7 383A 		sub.l %d6,%d0
 3785 28d8 223A 0000 		move.l %d0,%a1
 3786 28dc 41FA 0000 		add.l %d0,%a1
 3787 28e0 D1FA 0000 		lea (%a2,%a1.l),%a1
 3788 28e4 7000      		cmp.b #1,6(%a0,%a1.l)
 3789               		jne .L232
 3790 28e6 41E8 004E 		cmp.b #3,%d1
 3791 28ea B081      		jeq .L233
 3792 28ec 6D00 0102 		cmp.b #4,%d1
 3793 28f0 7632      		jeq .L234
 3794 28f2 47FA D72E 		subq.b #6,%d1
 3795 28f6 45FA DECC 		cmp.b #1,%d1
 3796 28fa 41FA 0000 		jls .L234
 3797 28fe 2408      		add.l %d0,%a0
 3798 2900 4DFA 0000 		moveq #31,%d0
 3799 2904 49FA EC88 		add.l %a0,%d0
 3800               		add.l %d0,%d0
 3801 2908 4E93      		moveq #0,%d1
 3802 290a 2800      		move.b (%a2,%d0.l),%d1
 3803 290c 4E93      		lsl.l #8,%d1
 3804 290e 487A 0000 		or.b 1(%a2,%d0.l),%d1
 3805 2912 2200      		ext.l %d1
 3806 2914 D280      		lea (29,%a0),%a0
 3807 2916 D281      		add.l %a0,%a0
 3808 2918 D081      		moveq #0,%d0
 3809 291a D080      		move.b (%a2,%a0.l),%d0
 3810 291c 4878 0064 		lsl.l #8,%d0
 3811 2920 2F00      		or.b 1(%a2,%a0.l),%d0
 3812 2922 4E92      		add.w #-14,%d0
 3813 2924 508F      	#APP
68K GAS  file.s 			page 75


 3814 2926 5B80      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3815 2928 3040      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3816 292a 2F08      	| 0 "" 2
 3817 292c 2004      	#NO_APP
 3818 292e D084      		move.b %d0,-270.w
 3819 2930 D080      	#APP
 3820 2932 D084      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3821 2934 D080      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3822 2936 D080      	| 0 "" 2
 3823 2938 4878 0064 	#NO_APP
 3824 293c 2F00      		asr.w #8,%d0
 3825 293e 4E92      		move.b %d0,-272.w
 3826 2940 508F      	#APP
 3827 2942 72F6      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3828 2944 D081      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3829 2946 3040      	| 0 "" 2
 3830 2948 2F08      	#NO_APP
 3831 294a 2042      		move.b %d1,-266.w
 3832 294c 3068 0002 	#APP
 3833 2950 2F08      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3834 2952 306E 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3835 2956 2F08      	| 0 "" 2
 3836 2958 4878 0005 	#NO_APP
 3837 295c 4E94      		move.b #10,-288.w
 3838 295e 2800      		move.l (%a4),%a0
 3839 2960 4E93      		tst.b 8(%a0,%a1.l)
 3840 2962 2200      		jne .L232
 3841 2964 E989      		cmp.w #0,%a0
 3842 2966 9280      		seq %d0
 3843 2968 2001      		ext.w %d0
 3844 296a D081      		move.w %d0,%a0
 3845 296c 4878 0064 		sub.l %a0,%a1
 3846 2970 2F00      		tst.b 8(%a1)
 3847 2972 4E92      		jne .L232
 3848 2974 0600 000A 	.L244:
 3849 2978 2044      		pea 78.w
 3850 297a 1140 0015 		clr.l -(%sp)
 3851 297e 5383      		move.l %a3,-(%sp)
 3852 2980 4FEF 0020 		jsr (%a6)
 3853 2984 6682      		jra .L245
 3854 2986 41FA 0000 	.L234:
 3855 298a 7028      		move.l %d2,%d0
 3856 298c 2080      		add.l %d2,%d0
 3857 298e 41FA 0000 		add.l %d6,%d0
 3858 2992 7203      		lsl.l #3,%d0
 3859 2994 2081      		sub.l %d6,%d0
 3860 2996 41FA 0000 		move.l %d0,%d4
 3861 299a 7000      		add.l %d0,%d4
 3862 299c 1010      		move.l %a2,%d3
 3863 299e E148      		add.l %d4,%d3
 3864 29a0 4840      		tst.b 8(%a0,%d3.l)
 3865 29a2 4240      		jne .L236
 3866 29a4 7200      		cmp.w #0,%a0
 3867 29a6 123A 0000 		seq %d1
 3868 29aa 4841      		ext.w %d1
 3869 29ac 4241      		ext.l %d1
 3870 29ae 8280      		sub.l %d1,%d3
68K GAS  file.s 			page 76


 3871 29b0 7000      		move.l %d3,%a1
 3872 29b2 103A 0000 		tst.b 8(%a1)
 3873 29b6 E188      		jne .L236
 3874 29b8 8280      		move.l %a0,%d1
 3875 29ba 7000      		add.l %a0,%d1
 3876 29bc 103A 0000 		add.l %d1,%d1
 3877 29c0 8081      		add.l %d4,%d1
 3878 29c2 5380      		lea 66(%a2,%d1.l),%a1
 3879 29c4 2200      		moveq #0,%d7
 3880 29c6 4241      		move.b (%a1),%d7
 3881 29c8 4841      		lsl.w #8,%d7
 3882 29ca E049      		swap %d7
 3883 29cc 1081      		clr.w %d7
 3884 29ce 2200      		moveq #0,%d1
 3885 29d0 4241      		move.b 1(%a1),%d1
 3886 29d2 4841      		swap %d1
 3887 29d4 1141 0001 		clr.w %d1
 3888 29d8 2200      		or.l %d1,%d7
 3889 29da E089      		moveq #0,%d1
 3890 29dc 1141 0002 		move.b 2(%a1),%d1
 3891 29e0 1140 0003 		lsl.l #8,%d1
 3892 29e4 117C 0001 		or.l %d7,%d1
 3892      0014 
 3893 29ea 4CDF 5C1C 		or.b 3(%a1),%d1
 3894 29ee 4E75      		move.l %d1,-(%sp)
 3895               		add.l %d0,%a0
 3896 29f0 4228 FFBA 		lea (31,%a0),%a1
 3897 29f4 117C 0001 		move.l %a1,%d1
 3897      FFB8 
 3898 29fa 5280      		add.l %a1,%d1
 3899 29fc 6000 FEE8 		moveq #0,%d0
 3900               		move.b (%a2,%d1.l),%d0
 3901               		lsl.l #8,%d0
 3902               		or.b 1(%a2,%d1.l),%d0
 3903               		move.w %d0,%a1
 3904               		move.l %a1,-(%sp)
 3905 2a00 48E7 3830 		lea (29,%a0),%a0
 3906 2a04 243A 0000 		add.l %a0,%a0
 3907 2a08 760E      		moveq #0,%d0
 3908 2a0a 4603      		move.b (%a2,%a0.l),%d0
 3909 2a0c 96BA 0000 		lsl.l #8,%d0
 3910 2a10 247A 0000 		or.b 1(%a2,%a0.l),%d0
 3911 2a14 43FA 0000 		move.w %d0,%a0
 3912 2a18 7200      		move.l %a0,-(%sp)
 3913 2a1a 2809      		lea (CMDPRINT3:w,%pc),%a0
 3914               		jsr (%a0)
 3915 2a1c B282      		pea 78.w
 3916 2a1e 6D06      		clr.l -(%sp)
 3917 2a20 4CDF 0C1C 		move.l %a3,-(%sp)
 3918 2a24 4E75      		jsr (%a6)
 3919               		lea (24,%sp),%sp
 3920 2a26 0C11 0005 	.L232:
 3921 2a2a 6642      		move.l (%a4),%a1
 3922 2a2c 2041      		add.l %d2,%d2
 3923 2a2e D1C1      		add.l %d6,%d2
 3924 2a30 D1C8      		lsl.l #3,%d2
 3925 2a32 2008      		move.l %d2,%a0
68K GAS  file.s 			page 77


 3926 2a34 D081      		sub.l %d6,%a0
 3927 2a36 E788      		add.l %a0,%a0
 3928 2a38 2040      		lea (%a2,%a0.l),%a0
 3929 2a3a 91C1      		tst.b 8(%a1,%a0.l)
 3930 2a3c D1C8      		jne .L230
 3931 2a3e D1C4      		cmp.w #0,%a1
 3932 2a40 47E8 000A 		seq %d0
 3933 2a44 7000      		ext.w %d0
 3934 2a46 1013      		move.w %d0,%a1
 3935 2a48 E188      		sub.l %a1,%a0
 3936 2a4a 8028 000B 		clr.b 8(%a0)
 3937 2a4e 5340      	.L230:
 3938 2a50 0C40 01FE 		addq.l #1,%d6
 3939 2a54 6214      		lea (78,%a3),%a3
 3940 2a56 41E8 000C 		jra .L228
 3941 2a5a 7000      	.L236:
 3942 2a5c 1010      		move.l %d5,%a1
 3943 2a5e E188      		move.l (%a1),%d3
 3944 2a60 8028 0001 		move.l %d2,%d0
 3945 2a64 3040      		add.l %d2,%d0
 3946 2a66 B688      		add.l %d6,%d0
 3947 2a68 6E04      		lsl.l #3,%d0
 3948               		sub.l %d6,%d0
 3949 2a6a 4231 A808 		move.l %d0,%d7
 3950               		add.l %d0,%d7
 3951 2a6e 5281      		lea 10(%a2,%d7.l),%a1
 3952 2a70 43E9 004E 		moveq #0,%d1
 3953 2a74 60A6      		move.b (%a1),%d1
 3954               		lsl.l #8,%d1
 3955               		or.b 1(%a1),%d1
 3956               		move.w %d1,%a1
 3957               		moveq #-99,%d1
 3958               		add.l %d3,%d1
 3959 2a76 4FEF FFD8 		cmp.l %d1,%a1
 3960 2a7a 48E7 3F3A 		jlt .L232
 3961 2a7e 49FA 0000 		add.l #611,%d3
 3962 2a82 244C      		cmp.l %a1,%d3
 3963 2a84 7400      		jlt .L232
 3964 2a86 41FA 0000 		move.l %a0,%d1
 3965 2a8a 2F48 0040 		add.l %a0,%d1
 3966 2a8e 264C      		add.l %d1,%d1
 3967 2a90 4DFA 0000 		add.l %d1,%d7
 3968 2a94 43FA DF2A 		lea 66(%a2,%d7.l),%a1
 3969 2a98 2F49 0032 		moveq #0,%d7
 3970               		move.b (%a1),%d7
 3971 2a9c 206F 0040 		lsl.w #8,%d7
 3972 2aa0 B490      		swap %d7
 3973 2aa2 6D0A      		clr.w %d7
 3974               		moveq #0,%d1
 3975 2aa4 4CDF 5CFC 		move.b 1(%a1),%d1
 3976 2aa8 4FEF 0028 		swap %d1
 3977 2aac 4E75      		clr.w %d1
 3978               		or.l %d1,%d7
 3979 2aae 1012      		moveq #0,%d1
 3980 2ab0 0C00 0007 		move.b 2(%a1),%d1
 3981 2ab4 6600 00B4 		lsl.l #8,%d1
 3982 2ab8 2002      		or.l %d7,%d1
68K GAS  file.s 			page 78


 3983 2aba D082      		or.b 3(%a1),%d1
 3984 2abc 2200      		move.l %d1,-(%sp)
 3985 2abe D280      		add.l %d0,%a0
 3986 2ac0 D282      		lea (31,%a0),%a1
 3987 2ac2 E789      		move.l %a1,%d1
 3988 2ac4 9282      		add.l %a1,%d1
 3989 2ac6 D281      		moveq #0,%d0
 3990 2ac8 43F3 1800 		move.b (%a2,%d1.l),%d0
 3991 2acc 41E9 000C 		lsl.l #8,%d0
 3992 2ad0 7600      		or.b 1(%a2,%d1.l),%d0
 3993 2ad2 1610      		move.w %d0,%a1
 3994 2ad4 E18B      		move.l %a1,-(%sp)
 3995 2ad6 8629 000D 		lea (29,%a0),%a0
 3996 2ada 3043      		add.l %a0,%a0
 3997 2adc 3208      		moveq #0,%d0
 3998 2ade 7609      		move.b (%a2,%a0.l),%d0
 3999 2ae0 4603      		lsl.l #8,%d0
 4000 2ae2 96BA 0000 		or.b 1(%a2,%a0.l),%d0
 4001 2ae6 B688      		move.w %d0,%a0
 4002 2ae8 6F1E      		move.l %a0,-(%sp)
 4003 2aea 0C41 0014 		lea (CMDPRINT3:w,%pc),%a0
 4004 2aee 6F18      		jsr (%a0)
 4005 2af0 43E9 000A 	.L245:
 4006 2af4 7200      		lea (12,%sp),%sp
 4007 2af6 1211      		jra .L232
 4008 2af8 E189      	.L233:
 4009 2afa 8229 0001 		cmp.b #1,19(%a3)
 4010 2afe 0641 E0BF 		jne .L240
 4011 2b02 0C41 0F9E 		moveq #-1,%d1
 4012 2b06 631A      	.L237:
 4013               		move.l %d2,%d3
 4014 2b08 D080      		add.l %d2,%d3
 4015 2b0a D082      		add.l %d6,%d3
 4016 2b0c E788      		lsl.l #3,%d3
 4017 2b0e 9082      		sub.l %d6,%d3
 4018 2b10 D080      		add.l %d3,%a0
 4019 2b12 41F4 0800 		lea (31,%a0),%a1
 4020 2b16 D1FA 0000 		add.l %a1,%a1
 4021 2b1a 4228 0008 		moveq #0,%d0
 4022 2b1e 6000 00A8 		move.b (%a2,%a1.l),%d0
 4023               		lsl.l #8,%d0
 4024 2b22 2F0A      		or.b 1(%a2,%a1.l),%d0
 4025 2b24 7200      		ext.l %d0
 4026 2b26 123A 0000 		lea (29,%a0),%a0
 4027 2b2a E189      		add.l %a0,%a0
 4028 2b2c 7000      		moveq #0,%d7
 4029 2b2e 103A 0000 		move.b (%a2,%a0.l),%d7
 4030 2b32 8081      		lsl.l #8,%d7
 4031 2b34 3040      		move.l %d7,%d4
 4032 2b36 2F08      		or.b 1(%a2,%a0.l),%d4
 4033 2b38 7200      		move.w %d1,%d7
 4034 2b3a 123A 0000 		lsl.w #4,%d7
 4035 2b3e E189      		move.w %d1,%a1
 4036 2b40 7000      		sub.w %d7,%a1
 4037 2b42 103A 0000 		move.w %a1,%d7
 4038 2b46 8081      		add.w %d4,%d7
 4039 2b48 3040      	#APP
68K GAS  file.s 			page 79


 4040 2b4a D1D6      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4041 2b4c 2F08      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4042 2b4e 226F 003E 	| 0 "" 2
 4043 2b52 4E91      	#NO_APP
 4044 2b54 4FEF 000C 		move.b %d7,-270.w
 4045 2b58 4A80      	#APP
 4046 2b5a 676C      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4047 2b5c 43FA FD76 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4048 2b60 4CDF 5CFC 	| 0 "" 2
 4049 2b64 4FEF 0028 	#NO_APP
 4050 2b68 4ED1      		asr.w #8,%d7
 4051               		move.b %d7,-272.w
 4052 2b6a 0C00 0005 	#APP
 4053 2b6e 6600 00D0 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4054 2b72 2002      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4055 2b74 D082      	| 0 "" 2
 4056 2b76 2200      	#NO_APP
 4057 2b78 D280      		move.b %d0,-266.w
 4058 2b7a D282      		move.l (%a4),%d4
 4059 2b7c E789      		move.l %d3,%a0
 4060 2b7e 2041      		add.l %d4,%a0
 4061 2b80 91C2      		lea (31,%a0),%a1
 4062 2b82 D1C8      		move.l %a1,%d7
 4063 2b84 41F3 8800 		add.l %a1,%d7
 4064 2b88 43E8 000A 		moveq #0,%d0
 4065 2b8c 7200      		move.b (%a2,%d7.l),%d0
 4066 2b8e 1211      		lsl.l #8,%d0
 4067 2b90 E189      		or.b 1(%a2,%d7.l),%d0
 4068 2b92 8228 000B 		move.w %d0,%a1
 4069 2b96 5341      		move.l %a1,-(%sp)
 4070 2b98 0C41 01FE 		lea (29,%a0),%a0
 4071 2b9c 6200 FF6A 		add.l %a0,%a0
 4072 2ba0 41E8 000C 		moveq #0,%d7
 4073 2ba4 7200      		move.b (%a2,%a0.l),%d7
 4074 2ba6 1210      		lsl.l #8,%d7
 4075 2ba8 E189      		or.b 1(%a2,%a0.l),%d7
 4076 2baa 8228 0001 		move.l %d7,%a1
 4077 2bae 3041      		move.l %d1,%d0
 4078 2bb0 3208      		add.l %d1,%d0
 4079 2bb2 327C 00E7 		add.l %d1,%d0
 4080 2bb6 93FA 0000 		move.l %d0,%d7
 4081 2bba B3C8      		lsl.l #5,%d7
 4082 2bbc 6F00 FF4A 		move.l %d7,%a0
 4083 2bc0 0C41 0014 		add.l %d0,%a0
 4084 2bc4 6F00 FF42 		add.l %d1,%a0
 4085               		move.w %a1,%a1
 4086 2bc8 1012      		pea (%a1,%a0.l)
 4087 2bca 226F 0040 		move.l 52(%sp),%a0
 4088 2bce 2F51 003C 		jsr (%a0)
 4089 2bd2 0C00 0001 		add.l %d3,%d3
 4090 2bd6 6600 0488 		lea (%a2,%d3.l),%a0
 4091 2bda 2042      		addq.l #8,%sp
 4092 2bdc D1C2      		tst.b 8(%a0,%d4.l)
 4093 2bde D1C8      		jne .L232
 4094 2be0 2008      		tst.l %d4
 4095 2be2 D082      		seq %d0
 4096 2be4 E788      		ext.w %d0
68K GAS  file.s 			page 80


 4097 2be6 2040      		move.w %d0,%a1
 4098 2be8 91C2      		sub.l %a1,%a0
 4099 2bea D1C8      		tst.b 8(%a0)
 4100 2bec 43F3 884A 		jne .L232
 4101 2bf0 7200      		jra .L244
 4102 2bf2 1211      	.L240:
 4103 2bf4 E149      		moveq #1,%d1
 4104 2bf6 4841      		jra .L237
 4106 2bfa 7000      		.align	2
 4107 2bfc 1029 0001 		.globl	laser
 4109 2c02 4240      	laser:
 4110 2c04 8280      		move.l %a3,-(%sp)
 4111 2c06 7000      		move.l %a2,-(%sp)
 4112 2c08 1029 0002 		move.l (gLaserbeamSpeed:w,%pc),%d1
 4113 2c0c E188      		move.w (gYPosPlayer+2:w,%pc),%a2
 4114 2c0e 8081      		move.w (gXPosPlayer+2:w,%pc),%a1
 4115 2c10 8029 0003 		lea (addDynObj:w,%pc),%a0
 4116 2c14 4A80      		lea (gDirection:w,%pc),%a3
 4117 2c16 661E      		tst.l (%a3)
 4118 2c18 2816      		jne .L247
 4119 2c1a 260C      		clr.l -(%sp)
 4120 2c1c 7E00      		clr.l -(%sp)
 4121 2c1e 41F4 8800 		move.w %d1,%a3
 4122 2c22 7A0C      		move.l %a3,-(%sp)
 4123 2c24 DA88      		move.l %a2,-(%sp)
 4124 2c26 7C0A      		move.l %a1,-(%sp)
 4125 2c28 DC88      		pea 3.w
 4126 2c2a 41E8 004A 		jsr (%a0)
 4127               		move.l %d0,%a0
 4128 2c2e BEAF 003C 		clr.b 19(%a0)
 4129 2c32 6D00 0386 	.L249:
 4130               		lea (24,%sp),%sp
 4131 2c36 5282      		move.l (%sp)+,%a2
 4132 2c38 45EA 004E 		move.l (%sp)+,%a3
 4133 2c3c 6000 FE5E 		rts
 4134               	.L247:
 4135 2c40 0C00 0006 		clr.l -(%sp)
 4136 2c44 6600 00A8 		clr.l -(%sp)
 4137 2c48 102A 0035 		neg.w %d1
 4138 2c4c 0C00 0005 		move.w %d1,%a3
 4139 2c50 6746      		move.l %a3,-(%sp)
 4140 2c52 0C00 0006 		move.l %a2,-(%sp)
 4141 2c56 6600 FF70 		move.l %a1,-(%sp)
 4142 2c5a 2002      		pea 3.w
 4143 2c5c D082      		jsr (%a0)
 4144 2c5e D080      		move.l %d0,%a0
 4145 2c60 D082      		move.b #1,19(%a0)
 4146 2c62 E788      		jra .L249
 4148 2c66 D080      		.align	2
 4149 2c68 41F3 080C 		.globl	doJoystickFire
 4151 2c6e 1610      	doJoystickFire:
 4152 2c70 E18B      		lea (laser:w,%pc),%a1
 4153 2c72 8628 0001 		jmp (%a1)
 4155 2c78 2F03      		.align	2
 4156 2c7a 41FA EA86 		.globl	processJoystick
 4158 2c80 588F      	processJoystick:
 4159 2c82 307A 0000 		move.l %a2,-(%sp)
68K GAS  file.s 			page 81


 4160 2c86 2000      		move.l %d2,-(%sp)
 4161 2c88 6A02      		move.b -416.w,%d0
 4162 2c8a 5280      		move.b -414.w,%d2
 4163               		lsl.w #8,%d2
 4164 2c8c E280      		and.w #255,%d0
 4165 2c8e D1C0      		add.w %d0,%d2
 4166 2c90 B1C3      		move.b %d2,%d0
 4167 2c92 6D00 FF34 		or.b #16,%d2
 4168 2c96 6040      		lea (withFire:w,%pc),%a0
 4169               		clr.l (%a0)
 4170 2c98 2042      		lea (joystickFireAllowed:w,%pc),%a2
 4171 2c9a D1C2      		cmp.b #-1,%d0
 4172 2c9c D1C8      		jne .L252
 4173 2c9e 2008      		lea (joystickRamp:w,%pc),%a0
 4174 2ca0 D082      		clr.l (%a0)
 4175 2ca2 E788      		lea (joystickAccel:w,%pc),%a0
 4176 2ca4 2040      		move.l (minJoystickAccel:w,%pc),(%a0)
 4177 2ca6 91C2      		moveq #1,%d0
 4178 2ca8 D1C8      		move.l %d0,(%a2)
 4179 2caa 41F3 8800 		lea (doJoystickNothing:w,%pc),%a1
 4180 2cae 43E8 000C 		move.l (%sp)+,%d2
 4181 2cb2 7000      		move.l (%sp)+,%a2
 4182 2cb4 1011      		jmp (%a1)
 4183 2cb6 E188      	.L252:
 4184 2cb8 8028 000D 		btst #4,%d0
 4185 2cbc 43E8 0038 		jne .L253
 4186 2cc0 7200      		moveq #1,%d0
 4187 2cc2 1211      		cmp.l (%a2),%d0
 4188 2cc4 E189      		jne .L254
 4189 2cc6 8228 0039 		lea (laser:w,%pc),%a0
 4190 2cca B041      		jsr (%a0)
 4191 2ccc 6E00 FEFA 		lea (gLastTickFired:w,%pc),%a0
 4192 2cd0 D1FA 0000 		move.l (gTick:w,%pc),(%a0)
 4193 2cd4 4228 0008 		clr.l (%a2)
 4194               	.L254:
 4195 2cd8 422A 0035 		lea (doJoystickLeft:w,%pc),%a0
 4196 2cdc 41FA 0000 		cmp.b #-2,%d2
 4197 2ce0 5390      		jeq .L263
 4198 2ce2 41FA 0000 		lea (doJoystickRight:w,%pc),%a0
 4199 2ce6 20BA 0000 		cmp.b #-3,%d2
 4200 2cea 6000 FEDC 		jeq .L263
 4201               		lea (doJoystickUp:w,%pc),%a0
 4202 2cee 0C00 0004 		cmp.b #-5,%d2
 4203 2cf2 6600 FED4 		jeq .L263
 4204 2cf6 2F0A      		lea (doJoystickDown:w,%pc),%a0
 4205 2cf8 7200      		cmp.b #-9,%d2
 4206 2cfa 123A 0000 		jeq .L263
 4207 2cfe E189      		lea (doJoystickUpLeft:w,%pc),%a0
 4208 2d00 7000      		cmp.b #-6,%d2
 4209 2d02 103A 0000 		jeq .L263
 4210 2d06 8081      		lea (doJoystickUpRight:w,%pc),%a0
 4211 2d08 3040      		cmp.b #-7,%d2
 4212 2d0a 2F08      		jeq .L263
 4213 2d0c 7200      		lea (doJoystickDownLeft:w,%pc),%a0
 4214 2d0e 123A 0000 		cmp.b #-10,%d2
 4215 2d12 E189      		jeq .L263
 4216 2d14 7000      		cmp.b #-11,%d2
68K GAS  file.s 			page 82


 4217 2d16 103A 0000 		jne .L251
 4218 2d1a 8081      		lea (doJoystickDownRight:w,%pc),%a0
 4219 2d1c 3040      	.L263:
 4220 2d1e D1D6      		jsr (%a0)
 4221 2d20 2F08      		lea (gLastMoveFrame:w,%pc),%a0
 4222 2d22 226F 003E 		move.l (gFrame:w,%pc),(%a0)
 4223 2d26 4E91      	.L251:
 4224 2d28 4FEF 000C 		move.l (%sp)+,%d2
 4225 2d2c 4A80      		move.l (%sp)+,%a2
 4226 2d2e 6600 FD74 		rts
 4227 2d32 102A 0035 	.L253:
 4228 2d36 0C00 0002 		moveq #1,%d0
 4229 2d3a 6700 00C4 		move.l %d0,(%a2)
 4230 2d3e 0C00 0003 		jra .L254
 4232 2d46 0C00 0001 		.section	.rodata.str1.1
 4233 2d4a 6600 FE7C 	.LC11:
 4234 2d4e 2002      		.string	"   "
 4235 2d50 D082      	.LC12:
 4236 2d52 D080      		.string	""
 4237 2d54 D082      	.LC13:
 4238 2d56 E788      		.string	"       "
 4239 2d58 9082      	.LC14:
 4240 2d5a D080      		.string	"x: "
 4241 2d5c 41F3 0800 	.LC15:
 4242 2d60 43E8 000C 		.string	"y: "
 4243 2d64 7000      		.text
 4244 2d66 1011      		.align	2
 4245 2d68 E188      		.globl	processKeyboard
 4247 2d6e 48C0      	processKeyboard:
 4248 2d70 7838      		movem.l #14650,-(%sp)
 4249 2d72 D888      		move.b -304.w,%d3
 4250 2d74 2244      		move.b -302.w,%d0
 4251 2d76 7200      		lea (NKClib_page:w,%pc),%a2
 4252 2d78 1211      		moveq #1,%d0
 4253 2d7a E189      		cmp.l (%a2),%d0
 4254 2d7c 8229 0001 		jne .L265
 4255 2d80 3E01      	#APP
 4256 2d82 48C7      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4257 2d84 7610      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4258 2d86 D688      	| 0 "" 2
 4259 2d88 2243      	#NO_APP
 4260 2d8a 7200      		move.b #64,-320.w
 4261 2d8c 1211      		clr.l (%a2)
 4262 2d8e E189      	.L266:
 4263 2d90 8229 0001 		pea 2.w
 4264 2d94 3A01      		clr.l -(%sp)
 4265 2d96 7C0F      		pea (.LC11:w,%pc)
 4266 2d98 EC6D      		pea 200.w
 4267 2d9a D245      		pea 10.w
 4268 2d9c E241      		lea (DebugPrintPos:w,%pc),%a3
 4269 2d9e 2247      		jsr (%a3)
 4270 2da0 92C1      		lea (20,%sp),%sp
 4271 2da2 B3C0      		moveq #1,%d0
 4272 2da4 6D00 FE22 		cmp.l (%a2),%d0
 4273 2da8 43E8 0036 		jne .L267
 4274 2dac 7000      	#APP
 4275 2dae 1011      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
68K GAS  file.s 			page 83


 4276 2db0 E188      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4277 2db2 8028 0037 	| 0 "" 2
 4278 2db6 3240      	#NO_APP
 4279 2db8 2F09      		move.b #64,-320.w
 4280 2dba 43FA E946 		clr.l (%a2)
 4281 2dbe 2F48 002E 	.L268:
 4282 2dc2 4E91      		pea 2.w
 4283 2dc4 588F      		clr.l -(%sp)
 4284 2dc6 2000      		pea (.LC11:w,%pc)
 4285 2dc8 6A02      		pea 200.w
 4286 2dca 5280      		pea 10.w
 4287               		jsr (%a3)
 4288 2dcc E280      		lea (20,%sp),%sp
 4289 2dce 43FA 0000 		moveq #1,%d0
 4290 2dd2 D051      		cmp.l (%a2),%d0
 4291 2dd4 3200      		jne .L269
 4292 2dd6 E049      	#APP
 4293 2dd8 2244      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4294 2dda 1281      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4295 2ddc 1340 0001 	| 0 "" 2
 4296 2de0 206F 002A 	#NO_APP
 4297 2de4 41E8 000E 		move.b #64,-320.w
 4298 2de8 4210      		clr.l (%a2)
 4299 2dea 4228 0001 	.L270:
 4300 2dee 2043      		moveq #0,%d2
 4301 2df0 50D0      		move.b %d3,%d2
 4302 2df2 50E8 0001 		pea 1.w
 4303 2df6 157C 0002 		move.l %d2,-(%sp)
 4303      0035 
 4304 2dfc 6000 FDCA 		pea (.LC12:w,%pc)
 4305               		pea 200.w
 4306 2e00 2042      		pea 10.w
 4307 2e02 D1C2      		jsr (%a3)
 4308 2e04 D1C8      		lea (20,%sp),%sp
 4309 2e06 2008      		moveq #1,%d0
 4310 2e08 D082      		cmp.l (%a2),%d0
 4311 2e0a E788      		jne .L271
 4312 2e0c 2040      	#APP
 4313 2e0e 91C2      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4314 2e10 D1C8      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4315 2e12 41F3 8800 	| 0 "" 2
 4316 2e16 43E8 000C 	#NO_APP
 4317 2e1a 7000      		move.b #64,-320.w
 4318 2e1c 1011      		clr.l (%a2)
 4319 2e1e E188      	.L272:
 4320 2e20 8028 000D 		pea 1.w
 4321 2e24 43E8 0038 		move.l %d2,-(%sp)
 4322 2e28 7200      		pea (.LC12:w,%pc)
 4323 2e2a 1211      		pea 200.w
 4324 2e2c E189      		pea 10.w
 4325 2e2e 8228 0039 		jsr (%a3)
 4326 2e32 B041      		lea (20,%sp),%sp
 4327 2e34 6E00 FD92 		cmp.b #112,%d3
 4328 2e38 4241      		jne .L273
 4329 2e3a 122A 0012 	.L274:
 4330 2e3e 203A 0000 		clr.l -(%sp)
 4331 2e42 9041      		lea (exit:w,%pc),%a0
68K GAS  file.s 			page 84


 4332 2e44 3200      		jsr (%a0)
 4333 2e46 E049      	.L265:
 4334 2e48 1281      	#APP
 4335 2e4a 1140 0039 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4336 2e4e 43E8 000E 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4337 2e52 4211      	| 0 "" 2
 4338 2e54 4228 000F 	#NO_APP
 4339 2e58 43E8 0010 		move.b #16,-320.w
 4340 2e5c 7600      		moveq #1,%d0
 4341 2e5e 163A 0000 		move.l %d0,(%a2)
 4342 2e62 1283      		jra .L266
 4343 2e64 7200      	.L267:
 4344 2e66 123A 0000 	#APP
 4345 2e6a 1141 0011 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4346 2e6e 157C 0003 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4346      0035 
 4347 2e74 41E8 004A 	| 0 "" 2
 4348 2e78 7800      	#NO_APP
 4349 2e7a 1810      		move.b #16,-320.w
 4350 2e7c E14C      		moveq #1,%d0
 4351 2e7e 4844      		move.l %d0,(%a2)
 4352 2e80 4244      		jra .L268
 4353 2e82 7000      	.L269:
 4354 2e84 1028 0001 	#APP
 4355 2e88 4840      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4356 2e8a 4240      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4357 2e8c 8880      	| 0 "" 2
 4358 2e8e 7000      	#NO_APP
 4359 2e90 1028 0002 		move.b #16,-320.w
 4360 2e94 E188      		moveq #1,%d0
 4361 2e96 8084      		move.l %d0,(%a2)
 4362 2e98 8028 0003 		jra .L270
 4363 2e9c 2040      	.L271:
 4364 2e9e 117C 0003 	#APP
 4364      0035 
 4365 2ea4 1143 0010 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4366 2ea8 1141 0011 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4367 2eac 6000 FD1A 	| 0 "" 2
 4368               	#NO_APP
 4369 2eb0 2002      		move.b #16,-320.w
 4370 2eb2 D082      		moveq #1,%d0
 4371 2eb4 D080      		move.l %d0,(%a2)
 4372 2eb6 D082      		jra .L272
 4373 2eb8 E788      	.L273:
 4374 2eba 9082      		cmp.b #-101,%d3
 4375 2ebc D080      		jeq .L274
 4376 2ebe 41F3 0800 		tst.b %d3
 4377 2ec2 43E8 000C 		jne .L275
 4378 2ec6 7000      		move.b -304.w,%d2
 4379 2ec8 1011      		cmp.b #-128,%d2
 4380 2eca E188      		jhi .L276
 4381 2ecc 8028 000D 		move.b -302.w,%d0
 4382 2ed0 43E8 0038 	.L276:
 4383 2ed4 7200      		add.b #-128,%d2
 4384 2ed6 1211      		cmp.b #100,%d2
 4385 2ed8 E189      		jeq .L277
 4386 2eda 8228 0039 		cmp.b #-124,%d2
68K GAS  file.s 			page 85


 4387 2ede B041      		jne .L278
 4388 2ee0 6D00 FCE6 	.L277:
 4389 2ee4 157C 0004 		lea (doJoystickRight:w,%pc),%a0
 4389      0035 
 4390 2eea 227A 0000 		jsr (%a0)
 4391 2eee 4231 8808 		moveq #1,%d3
 4392 2ef2 41E8 004A 	.L278:
 4393 2ef6 7200      		cmp.b #115,%d2
 4394 2ef8 1210      		jne .L279
 4395 2efa E149      		lea (doJoystickLeft:w,%pc),%a4
 4396 2efc 4841      		jsr (%a4)
 4397 2efe 4241      		jsr (%a4)
 4398 2f00 7000      	.L281:
 4399 2f02 1028 0001 		lea (gLastMoveFrame:w,%pc),%a0
 4400 2f06 4840      		move.l (gFrame:w,%pc),(%a0)
 4401 2f08 4240      	.L275:
 4402 2f0a 8280      	#APP
 4403 2f0c 7000      	| 967 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4404 2f0e 1028 0002 		# asm
 4405 2f12 E188      		moveq #125,%d7
 4406 2f14 8081      		moveq #0,%d0
 4407 2f16 8028 0003 		movem.l %a5-%a6,-(%sp)
 4408 2f1a 2040      		trap #1
 4409 2f1c 117C 0004 		movem.l (%sp)+, %a5-%a6
 4409      0035 
 4410 2f22 4231 0808 		moveb %d0,%d0
 4411 2f26 41FA 0000 		movew %d1,%d4
 4412 2f2a 5390      		movew %d2,%d3
 4413 2f2c 41FA 0000 		
 4414 2f30 20BA 0000 	| 0 "" 2
 4415 2f34 41FA 0000 	#NO_APP
 4416 2f38 7000      		lea (gMouseX:w,%pc),%a6
 4417 2f3a 103A 0000 		add.l %d4,(%a6)
 4418 2f3e E148      		lea (gMouseY:w,%pc),%a4
 4419 2f40 4840      		add.l %d3,(%a4)
 4420 2f42 4240      		moveq #1,%d0
 4421 2f44 7200      		cmp.l (%a2),%d0
 4422 2f46 123A 0000 		jne .L285
 4423 2f4a 4841      	#APP
 4424 2f4c 4241      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4425 2f4e 8280      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4426 2f50 7000      	| 0 "" 2
 4427 2f52 103A 0000 	#NO_APP
 4428 2f56 E188      		move.b #64,-320.w
 4429 2f58 8280      		clr.l (%a2)
 4430 2f5a 7000      	.L286:
 4431 2f5c 103A 0000 		pea 2.w
 4432 2f60 8081      		clr.l -(%sp)
 4433 2f62 5380      		pea (.LC13:w,%pc)
 4434 2f64 2200      		pea 150.w
 4435 2f66 4241      		pea 10.w
 4436 2f68 4841      		jsr (%a3)
 4437 2f6a E049      		lea (20,%sp),%sp
 4438 2f6c 1141 0010 		moveq #1,%d0
 4439 2f70 2200      		cmp.l (%a2),%d0
 4440 2f72 4241      		jne .L287
 4441 2f74 4841      	#APP
68K GAS  file.s 			page 86


 4442 2f76 1141 0011 	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4443 2f7a 2200      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4444 2f7c E089      	| 0 "" 2
 4445 2f7e 1141 0012 	#NO_APP
 4446 2f82 1140 0013 		move.b #64,-320.w
 4447               		clr.l (%a2)
 4448 2f86 0839 0002 	.L288:
 4448      FFFF FEE0 
 4448      67F6 
 4449 2f90 11FC FF90 		pea 2.w
 4449      FEF2 
 4450               		clr.l -(%sp)
 4451 2f96 0839 0002 		pea (.LC13:w,%pc)
 4451      FFFF FEE0 
 4451      67F6 
 4452 2fa0 11FC 0001 		pea 130.w
 4452      FEF0 
 4453               		pea 10.w
 4454 2fa6 0839 0002 		jsr (%a3)
 4454      FFFF FEE0 
 4454      67F6 
 4455 2fb0 11FC FFF5 		lea (20,%sp),%sp
 4455      FEF6 
 4456 2fb6 6000 FC10 		moveq #1,%d0
 4457               		cmp.l (%a2),%d0
 4458 2fba 2243      		jne .L289
 4459 2fbc 0C11 0006 	#APP
 4460 2fc0 6600 0094 	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4461 2fc4 0C29 0005 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4461      0035 
 4462 2fca 6600 008A 	| 0 "" 2
 4463 2fce 2F03      	#NO_APP
 4464 2fd0 2245      		move.b #64,-320.w
 4465 2fd2 7000      		clr.l (%a2)
 4466 2fd4 1011      	.L290:
 4467 2fd6 E188      		clr.l -(%sp)
 4468 2fd8 8029 0001 		move.l (%a6),-(%sp)
 4469 2fdc 3240      		pea (.LC14:w,%pc)
 4470 2fde 2F09      		pea 150.w
 4471 2fe0 2246      		pea 10.w
 4472 2fe2 7000      		jsr (%a3)
 4473 2fe4 1011      		lea (20,%sp),%sp
 4474 2fe6 E188      		moveq #1,%d0
 4475 2fe8 8029 0001 		cmp.l (%a2),%d0
 4476 2fec 48C0      		jne .L291
 4477 2fee 2244      	#APP
 4478 2ff0 4871 0800 	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4479 2ff4 2F48 0036 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4480 2ff8 226F 003E 	| 0 "" 2
 4481 2ffc 4E91      	#NO_APP
 4482 2ffe 4FEF 000C 		move.b #64,-320.w
 4483 3002 206F 002A 		clr.l (%a2)
 4484 3006 4A80      	.L292:
 4485 3008 674C      		clr.l -(%sp)
 4486 300a 2003      		move.l (%a4),-(%sp)
 4487 300c 4240      		pea (.LC15:w,%pc)
 4488 300e 4840      		pea 130.w
68K GAS  file.s 			page 87


 4489 3010 E048      		pea 10.w
 4490 3012 1080      		jsr (%a3)
 4491 3014 2003      		lea (20,%sp),%sp
 4492 3016 4240      		movem.l (%sp)+,#23708
 4493 3018 4840      		rts
 4494 301a 1140 0001 	.L308:
 4495 301e 2003      		cmp.b #120,%d2
 4496 3020 E088      		jne .L282
 4497 3022 1140 0002 		lea (doJoystickDown:w,%pc),%a0
 4498 3026 1143 0003 		jra .L309
 4499 302a 2007      	.L282:
 4500 302c D087      		cmp.b #32,%d2
 4501 302e D080      		jne .L283
 4502 3030 D087      		lea (laser:w,%pc),%a0
 4503 3032 E788      		jsr (%a0)
 4504 3034 9087      	.L284:
 4505 3036 D080      		lea (doJoystickNothing:w,%pc),%a0
 4506 3038 43F4 0810 		jsr (%a0)
 4507 303c 4211      		jra .L275
 4508 303e 4229 0001 	.L283:
 4509 3042 157C 0006 		cmp.b #113,%d2
 4509      0035 
 4510 3048 2243      		jne .L280
 4511 304a 137C 0006 		lea (gGameState:w,%pc),%a0
 4511      0035 
 4512 3050 43FA 0000 		moveq #5,%d0
 4513 3054 5391      		move.l %d0,(%a0)
 4514               		jra .L281
 4515 3056 5287      	.L280:
 4516 3058 704E      		cmp.b #112,%d2
 4517 305a D680      		jeq .L281
 4518 305c 6000 FBD0 		tst.b %d3
 4519               		jeq .L284
 4520 3060 0C00 0003 		jra .L281
 4521 3064 6600 FBD0 	.L285:
 4522 3068 2002      	#APP
 4523 306a D082      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4524 306c D080      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4525 306e D082      	| 0 "" 2
 4526 3070 E788      	#NO_APP
 4527 3072 9082      		move.b #16,-320.w
 4528 3074 D080      		moveq #1,%d0
 4529 3076 41F3 0800 		move.l %d0,(%a2)
 4530 307a 43E8 000A 		jra .L286
 4531 307e 7200      	.L287:
 4532 3080 1211      	#APP
 4533 3082 E189      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4534 3084 8228 000B 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4535 3088 3E01      	| 0 "" 2
 4536 308a 2F7A 0000 	#NO_APP
 4536      002E 
 4537 3090 4A2A 0013 		move.b #16,-320.w
 4538 3094 6610      		moveq #1,%d0
 4539 3096 0C41 01F4 		move.l %d0,(%a2)
 4540 309a 6F10      		jra .L288
 4541               	.L289:
 4542 309c 226F 002E 	#APP
68K GAS  file.s 			page 88


 4543 30a0 4231 8808 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4544 30a4 6006      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4545               	| 0 "" 2
 4546 30a6 0C41 0059 	#NO_APP
 4547 30aa 6FF0      		move.b #16,-320.w
 4548               		moveq #1,%d0
 4549 30ac 2F56 004C 		move.l %d0,(%a2)
 4550 30b0 7000      		jra .L290
 4551 30b2 103A 0000 	.L291:
 4552 30b6 E148      	#APP
 4553 30b8 4840      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4554 30ba 4240      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4555 30bc 7200      	| 0 "" 2
 4556 30be 123A 0000 	#NO_APP
 4557 30c2 4841      		move.b #16,-320.w
 4558 30c4 4241      		moveq #1,%d0
 4559 30c6 8081      		move.l %d0,(%a2)
 4560 30c8 7200      		jra .L292
 4561 30ca 123A 0000 	.L279:
 4562 30ce E189      		cmp.b #101,%d2
 4563 30d0 8280      		jne .L308
 4564 30d2 7000      		lea (doJoystickUp:w,%pc),%a0
 4565 30d4 103A 0000 	.L309:
 4566 30d8 8280      		jsr (%a0)
 4567 30da 1F7A 0000 		jra .L281
 4567      003A 
 4569 30e2 183A 0000 		.align	2
 4570 30e6 E14C      		.globl	destroySpaceship
 4572 30ea 4244      	destroySpaceship:
 4573 30ec 7000      		movem.l #14394,-(%sp)
 4574 30ee 103A 0000 		move.l (gNoOfDynObj:w,%pc),%d1
 4575 30f2 4840      		lea (listDynDefender:w,%pc),%a0
 4576 30f4 4240      		add.l (NKClib_page:w,%pc),%a0
 4577 30f6 8880      		moveq #0,%d0
 4578 30f8 7000      	.L311:
 4579 30fa 103A 0000 		lea (78,%a0),%a0
 4580 30fe E188      		cmp.l %d1,%d0
 4581 3100 8084      		jlt .L312
 4582 3102 7600      		moveq #50,%d3
 4583 3104 163A 0000 		lea (getRandom:w,%pc),%a3
 4584 3108 8083      		lea (__divsi3:w,%pc),%a2
 4585 310a 2C0C      		lea (gYPosPlayer:w,%pc),%a0
 4586 310c 422F 003B 		move.l %a0,%d2
 4587 3110 7600      		lea (gXPosPlayer:w,%pc),%a6
 4588 3112 2042      		lea (addDynObj:w,%pc),%a4
 4589 3114 D1C2      	.L313:
 4590 3116 D1C8      		jsr (%a3)
 4591 3118 2808      		move.l %d0,%d4
 4592 311a D882      		jsr (%a3)
 4593 311c E78C      		pea (SPRITE_DEBRIS_SMALL:w,%pc)
 4594 311e 2044      		move.l %d0,%d1
 4595 3120 91C2      		add.l %d0,%d1
 4596 3122 D1C8      		add.l %d1,%d1
 4597 3124 D1CB      		add.l %d1,%d0
 4598 3126 2F48 0044 		add.l %d0,%d0
 4599 312a 327C 000C 		pea 100.w
 4600 312e D3C8      		move.l %d0,-(%sp)
68K GAS  file.s 			page 89


 4601 3130 2F49 0048 		jsr (%a2)
 4602               		addq.l #8,%sp
 4603 3134 B6AF 003C 		subq.l #5,%d0
 4604 3138 6D5A      		move.w %d0,%a0
 4605 313a 4A2F 003B 		move.l %a0,-(%sp)
 4606 313e 6700 FAF6 		move.l %d4,%d0
 4607 3142 41FA 0000 		add.l %d4,%d0
 4608 3146 2601      		add.l %d0,%d0
 4609 3148 4243      		add.l %d4,%d0
 4610 314a 4843      		add.l %d0,%d0
 4611 314c E04B      		add.l %d0,%d0
 4612 314e 1143 0008 		pea 100.w
 4613 3152 2601      		move.l %d0,-(%sp)
 4614 3154 4243      		jsr (%a2)
 4615 3156 4843      		addq.l #8,%sp
 4616 3158 1143 0009 		moveq #-10,%d1
 4617 315c 2601      		add.l %d1,%d0
 4618 315e E08B      		move.w %d0,%a0
 4619 3160 1143 000A 		move.l %a0,-(%sp)
 4620 3164 1141 000B 		move.l %d2,%a0
 4621 3168 116F 003A 		move.w 2(%a0),%a0
 4621      0014 
 4622 316e 2200      		move.l %a0,-(%sp)
 4623 3170 4241      		move.w 2(%a6),%a0
 4624 3172 4841      		move.l %a0,-(%sp)
 4625 3174 E049      		pea 5.w
 4626 3176 1141 0010 		jsr (%a4)
 4627 317a 2200      		move.l %d0,%d4
 4628 317c 4241      		jsr (%a3)
 4629 317e 4841      		move.l %d0,%d1
 4630 3180 1141 0011 		lsl.l #4,%d1
 4631 3184 2200      		sub.l %d0,%d1
 4632 3186 E089      		move.l %d1,%d0
 4633 3188 1141 0012 		add.l %d1,%d0
 4634 318c 1140 0013 		pea 100.w
 4635 3190 6000 FAA4 		move.l %d0,-(%sp)
 4636               		jsr (%a2)
 4637 3194 2046      		add.b #10,%d0
 4638 3196 0C10 0004 		move.l %d4,%a0
 4639 319a 6600 0238 		move.b %d0,21(%a0)
 4640 319e 2043      		subq.l #1,%d3
 4641 31a0 D1C3      		lea (32,%sp),%sp
 4642 31a2 D1C8      		jne .L313
 4643 31a4 2808      		lea (gNoOfMournFrames:w,%pc),%a0
 4644 31a6 D883      		moveq #40,%d0
 4645 31a8 E78C      		move.l %d0,(%a0)
 4646 31aa 2044      		lea (gGameState:w,%pc),%a0
 4647 31ac 91C3      		moveq #3,%d1
 4648 31ae D1C8      		move.l %d1,(%a0)
 4649 31b0 41F3 8800 		lea (gGameStats:w,%pc),%a0
 4650 31b4 43E8 000A 		moveq #0,%d0
 4651 31b8 7800      		move.b (%a0),%d0
 4652 31ba 1811      		lsl.w #8,%d0
 4653 31bc E18C      		swap %d0
 4654 31be 8828 000B 		clr.w %d0
 4655 31c2 3244      		moveq #0,%d1
 4656 31c4 93EF 004C 		move.b (gGameStats+1:w,%pc),%d1
68K GAS  file.s 			page 90


 4657 31c8 3807      		swap %d1
 4658 31ca 48C4      		clr.w %d1
 4659 31cc B889      		or.l %d0,%d1
 4660 31ce 6E00 0204 		moveq #0,%d0
 4661 31d2 7A64      		move.b (gGameStats+2:w,%pc),%d0
 4662 31d4 D885      		lsl.l #8,%d0
 4663 31d6 B889      		or.l %d0,%d1
 4664 31d8 6D00 01FA 		moveq #0,%d0
 4665 31dc 2246      		move.b (gGameStats+3:w,%pc),%d0
 4666 31de 7800      		or.l %d1,%d0
 4667 31e0 1829 0012 		subq.l #1,%d0
 4668 31e4 2F44 0036 		move.l %d0,%d1
 4669 31e8 226F 0048 		clr.w %d1
 4670 31ec 7A00      		swap %d1
 4671 31ee 1A11      		lsr.w #8,%d1
 4672 31f0 E18D      		move.b %d1,(%a0)
 4673 31f2 8A29 0001 		move.l %d0,%d1
 4674 31f6 48C5      		clr.w %d1
 4675 31f8 43E8 000C 		swap %d1
 4676 31fc 1811      		move.b %d1,1(%a0)
 4677 31fe E18C      		move.l %d0,%d1
 4678 3200 8828 000D 		lsr.l #8,%d1
 4679 3204 3244      		move.b %d1,2(%a0)
 4680 3206 2809      		move.b %d0,3(%a0)
 4681 3208 98AF 0036 		move.b #1,20(%a0)
 4682 320c B885      		movem.l (%sp)+,#23580
 4683 320e 6E00 01C4 		rts
 4684 3212 D3EF 0036 	.L312:
 4685 3216 B3C5      		clr.b -70(%a0)
 4686 3218 6D00 01BA 		move.b #1,-72(%a0)
 4687 321c 226F 0044 		addq.l #1,%d0
 4688 3220 D3EF 002E 		jra .L311
 4690 3228 137C 0001 		.align	2
 4690      0006 
 4691 322e 2246      		.globl	doCollisionsShort
 4693 3234 5204      	doCollisionsShort:
 4694 3236 1344 0016 		movem.l #14384,-(%sp)
 4695 323a 7A00      		move.l (gNoOfDynObj:w,%pc),%d2
 4696 323c 1A29 0005 		moveq #14,%d3
 4697 3240 D285      		not.b %d3
 4698 3242 5380      		sub.l (gRadarScreenSizeY:w,%pc),%d3
 4699 3244 4A04      		move.l (NKClib_page:w,%pc),%a2
 4700 3246 6700 0180 		lea (listDynDefender:w,%pc),%a1
 4701 324a 43FA 0000 		moveq #0,%d1
 4702 324e 2801      		move.l %a1,%d4
 4703 3250 4244      	.L316:
 4704 3252 4844      		cmp.l %d2,%d1
 4705 3254 E04C      		jlt .L319
 4706 3256 1344 0008 		movem.l (%sp)+,#3100
 4707 325a 2801      		rts
 4708 325c 4244      	.L319:
 4709 325e 4844      		cmp.b #5,(%a1)
 4710 3260 1344 0009 		jne .L317
 4711 3264 2801      		move.l %d1,%a0
 4712 3266 E08C      		add.l %d1,%a0
 4713 3268 1344 000A 		add.l %a0,%a0
 4714 326c 1341 000B 		move.l %a0,%d0
68K GAS  file.s 			page 91


 4715 3270 137C 0001 		add.l %d1,%d0
 4715      0014 
 4716 3276 2200      		lsl.l #3,%d0
 4717 3278 4241      		move.l %d0,%a0
 4718 327a 4841      		sub.l %d1,%a0
 4719 327c E049      		add.l %a0,%a0
 4720 327e 1341 0010 		add.l %d4,%a0
 4721 3282 2200      		lea (10,%a0),%a3
 4722 3284 4241      		moveq #0,%d0
 4723 3286 4841      		move.b (%a3),%d0
 4724 3288 1341 0011 		lsl.l #8,%d0
 4725 328c 2200      		or.b 11(%a0),%d0
 4726 328e E089      		subq.w #1,%d0
 4727 3290 1341 0012 		cmp.w #510,%d0
 4728 3294 1340 0013 		jhi .L318
 4729 3298 226F 002E 		lea (12,%a0),%a0
 4730 329c D3C8      		moveq #0,%d0
 4731 329e 4229 0008 		move.b (%a0),%d0
 4732 32a2 137C 0001 		lsl.l #8,%d0
 4732      0006 
 4733 32a8 117C 0004 		or.b 1(%a0),%d0
 4733      0035 
 4734 32ae 41E8 004A 		move.w %d0,%a0
 4735 32b2 7200      		cmp.l %a0,%d3
 4736 32b4 1210      		jgt .L317
 4737 32b6 E149      	.L318:
 4738 32b8 4841      		clr.b 8(%a1,%a2.l)
 4739 32ba 4241      	.L317:
 4740 32bc 7000      		addq.l #1,%d1
 4741 32be 1028 0001 		lea (78,%a1),%a1
 4742 32c2 4840      		jra .L316
 4744 32c6 8280      		.align	2
 4745 32c8 7000      		.globl	doCollisions
 4747 32ce E188      	doCollisions:
 4748 32d0 8081      		lea (-40,%sp),%sp
 4749 32d2 8028 0003 		movem.l #16186,-(%sp)
 4750 32d6 2040      		lea (listDynDefender:w,%pc),%a4
 4751 32d8 4A80      		move.l %a4,%a2
 4752 32da 673E      		moveq #0,%d2
 4753 32dc 117C 0005 		lea (gNoOfDynObj:w,%pc),%a0
 4753      0035 
 4754 32e2 117A 0000 		move.l %a0,64(%sp)
 4754      0010 
 4755 32e8 117A 0000 		move.l %a4,%a3
 4755      0011 
 4756 32ee 7000      		lea (gXPosWorld:w,%pc),%a6
 4757 32f0 1028 0036 		lea (pointInDynOby:w,%pc),%a1
 4758 32f4 E188      		move.l %a1,50(%sp)
 4759 32f6 8028 0037 	.L321:
 4760 32fa 3240      		move.l 64(%sp),%a0
 4761 32fc 2F09      		cmp.l (%a0),%d2
 4762 32fe 43FA E402 		jlt .L351
 4763 3302 2F48 002E 	.L320:
 4764 3306 4E91      		movem.l (%sp)+,#23804
 4765 3308 588F      		lea (40,%sp),%sp
 4766 330a 3200      		rts
 4767 330c E049      	.L351:
68K GAS  file.s 			page 92


 4768 330e 206F 002A 		move.b (%a2),%d0
 4769 3312 1141 0038 		cmp.b #7,%d0
 4770 3316 1140 0039 		jne .L322
 4771               		move.l %d2,%d0
 4772 331a 2003      		add.l %d2,%d0
 4773 331c D083      		move.l %d0,%d1
 4774 331e 2200      		add.l %d0,%d1
 4775 3320 D280      		add.l %d2,%d1
 4776 3322 D283      		lsl.l #3,%d1
 4777 3324 E789      		sub.l %d2,%d1
 4778 3326 9283      		add.l %d1,%d1
 4779 3328 D281      		lea (%a3,%d1.l),%a1
 4780 332a 4A33 1814 		lea (12,%a1),%a0
 4781 332e 6700 0092 		moveq #0,%d3
 4782 3332 7E0A      		move.b (%a0),%d3
 4783               		lsl.l #8,%d3
 4784 3334 7800      		or.b 13(%a1),%d3
 4785 3336 D080      		move.w %d3,%a0
 4786 3338 D083      		move.w %a0,%d1
 4787 333a E788      		moveq #9,%d3
 4788 333c 9083      		not.b %d3
 4789 333e 2600      		sub.l (gRadarScreenSizeY:w,%pc),%d3
 4790 3340 D680      		cmp.l %a0,%d3
 4791 3342 41F4 3800 		jle .L327
 4792 3346 7C0C      		cmp.w #20,%d1
 4793 3348 DC88      		jle .L327
 4794 334a 760A      		lea (10,%a1),%a1
 4795 334c D688      		moveq #0,%d1
 4796               		move.b (%a1),%d1
 4797 334e 41FA CCD2 		lsl.l #8,%d1
 4798 3352 2F48 002A 		or.b 1(%a1),%d1
 4799 3356 4E90      		add.w #-8001,%d1
 4800 3358 2A00      		cmp.w #3998,%d1
 4801 335a 206F 002A 		jls .L324
 4802 335e 4E90      	.L327:
 4803 3360 487A 0000 		add.l %d0,%d0
 4804 3364 72CE      		add.l %d2,%d0
 4805 3366 D081      		lsl.l #3,%d0
 4806 3368 2000      		sub.l %d2,%d0
 4807 336a 6A02      		add.l %d0,%d0
 4808 336c 5280      		lea (%a4,%d0.l),%a0
 4809               		add.l (NKClib_page:w,%pc),%a0
 4810 336e E280      		clr.b 8(%a0)
 4811 3370 5280      		jra .L332
 4812 3372 3040      	.L324:
 4813 3374 2F08      		move.l %a2,-(%sp)
 4814 3376 307C FFCF 		moveq #0,%d1
 4815 337a D1C5      		move.b (listDynDefender+12:w,%pc),%d1
 4816 337c 3048      		lsl.l #8,%d1
 4817 337e 2F08      		moveq #0,%d0
 4818 3380 2246      		move.b (listDynDefender+13:w,%pc),%d0
 4819 3382 7000      		or.l %d1,%d0
 4820 3384 1011      		move.w %d0,%a0
 4821 3386 E188      		move.l %a0,-(%sp)
 4822 3388 8029 0001 		moveq #0,%d1
 4823 338c 3040      		move.b (listDynDefender+10:w,%pc),%d1
 4824 338e 2F08      		lsl.l #8,%d1
68K GAS  file.s 			page 93


 4825 3390 2243      		moveq #0,%d0
 4826 3392 7000      		move.b (listDynDefender+11:w,%pc),%d0
 4827 3394 1011      		or.l %d1,%d0
 4828 3396 E188      		move.w %d0,%a0
 4829 3398 8029 0001 		add.l (%a6),%a0
 4830 339c 906E 0002 		move.l %a0,-(%sp)
 4831 33a0 3040      		move.l 62(%sp),%a1
 4832 33a2 2F08      		jsr (%a1)
 4833 33a4 4878 0005 		lea (12,%sp),%sp
 4834 33a8 41FA E1E4 		tst.l %d0
 4835 33ac 4E90      		jeq .L332
 4836 33ae 2240      		lea (destroySpaceship:w,%pc),%a1
 4837 33b0 1347 0015 		movem.l (%sp)+,#23804
 4838 33b4 5284      		lea (40,%sp),%sp
 4839 33b6 4FEF 0018 		jmp (%a1)
 4840 33ba B887      	.L322:
 4841 33bc 6690      		cmp.b #5,%d0
 4842 33be 6000 F876 		jne .L326
 4843               		move.l %d2,%d0
 4844 33c2 7E06      		add.l %d2,%d0
 4845 33c4 6000 FF6E 		move.l %d0,%d1
 4846               		add.l %d0,%d1
 4847 33c8 1F7C 0001 		add.l %d2,%d1
 4847      003A 
 4848 33ce 1F7C 0001 		lsl.l #3,%d1
 4848      003B 
 4849               		move.l %d1,%a0
 4850 33d4 5283      		sub.l %d2,%a0
 4851 33d6 784E      		add.l %a0,%a0
 4852 33d8 DC84      		lea (%a3,%a0.l),%a0
 4853 33da 6000 FD58 		lea (10,%a0),%a1
 4854               		moveq #0,%d1
 4855               		move.b (%a1),%d1
 4856               		lsl.l #8,%d1
 4857 0092 6500      		or.b 11(%a0),%d1
 4858               		subq.w #1,%d1
 4859               		cmp.w #510,%d1
 4860               		jhi .L327
 4861               		lea (12,%a0),%a0
 4862               		moveq #0,%d1
 4863 33de 4FEF FFE0 		move.b (%a0),%d1
 4864 33e2 48E7 3F3A 		lsl.l #8,%d1
 4865               		or.b 1(%a0),%d1
 4866 33e6 0839 0002 		move.w %d1,%a0
 4866      FFFF FEE0 
 4866      67F6 
 4867 33f0 11FC 0001 		move.w %a0,%d1
 4867      FEE0 
 4868 33f6 45FA 0000 		move.w #231,%a1
 4869 33fa 47FA 0000 		sub.l (gRadarScreenSizeY:w,%pc),%a1
 4870 33fe 2012      		cmp.l %a0,%a1
 4871 3400 D093      		jle .L327
 4872 3402 5780      		cmp.w #20,%d1
 4873 3404 41FA 0000 		jle .L327
 4874 3408 2F48 0030 	.L332:
 4875 340c 43FA 0000 		move.b (%a2),%d0
 4876 3410 2409      		move.l 64(%sp),%a1
68K GAS  file.s 			page 94


 4877               		move.l (%a1),60(%sp)
 4878 3412 2052      		cmp.b #1,%d0
 4879 3414 D1D3      		jne .L336
 4880 3416 B088      		move.l %d2,%a0
 4881 3418 6F00 0176 		add.l %d2,%a0
 4882 341c 70F4      		add.l %a0,%a0
 4883 341e D088      		move.l %a0,%d0
 4884               		add.l %d2,%d0
 4885 3420 2212      		lsl.l #3,%d0
 4886 3422 2041      		move.l %d0,%a0
 4887 3424 D1D3      		sub.l %d2,%a0
 4888 3426 5588      		add.l %a0,%a0
 4889 3428 B088      		lea 74(%a3,%a0.l),%a1
 4890 342a 6D00 01BE 		moveq #0,%d1
 4891               		move.b (%a1),%d1
 4892 342e 2012      		lsl.w #8,%d1
 4893 3430 5280      		swap %d1
 4894 3432 B280      		clr.w %d1
 4895 3434 6F00 020E 		moveq #0,%d0
 4896               		move.b 1(%a1),%d0
 4897 3438 0839 0002 		swap %d0
 4897      FFFF FEE0 
 4897      67F6 
 4898 3442 11FC 0000 		clr.w %d0
 4898      FEE0 
 4899 3448 206F 0030 		or.l %d0,%d1
 4900 344c 2610      		moveq #0,%d0
 4901 344e 2242      		move.b 2(%a1),%d0
 4902 3450 2A11      		lsl.l #8,%d0
 4903 3452 43FA 0000 		or.l %d1,%d0
 4904 3456 49FA D448 		or.b 3(%a1),%d0
 4905 345a 2F05      		tst.l %d0
 4906 345c 2F49 003C 		jne .L338
 4907 3460 2011      		move.l (%a6),%d4
 4908 3462 0680 FFFF 		move.l %a4,%d3
 4908      E0C0 
 4909 3468 2F00      		moveq #0,%d7
 4910 346a 4E94      		lea (%a4,%a0.l),%a0
 4911 346c 508F      		moveq #12,%d5
 4912 346e 2C00      		add.l %a0,%d5
 4913 3470 4DFA D352 		moveq #10,%d6
 4914 3474 4878 0FA0 		add.l %a0,%d6
 4915 3478 2F00      		lea (74,%a0),%a0
 4916 347a 4E96      	.L339:
 4917 347c 508F      		cmp.l 60(%sp),%d7
 4918 347e 2800      		jlt .L341
 4919 3480 D883      	.L338:
 4920 3482 7009      		addq.l #1,%d2
 4921 3484 E1AD      		lea (78,%a2),%a2
 4922 3486 4878 0FA0 		jra .L321
 4923 348a 2045      	.L326:
 4924 348c 4870 6800 		cmp.b #6,%d0
 4925 3490 4E96      		jne .L329
 4926 3492 508F      		move.b 53(%a2),%d0
 4927 3494 D680      		cmp.b #5,%d0
 4928 3496 322A 0002 		jeq .L330
 4929 349a D26B 0002 		cmp.b #6,%d0
68K GAS  file.s 			page 95


 4930 349e 5341      		jne .L332
 4931               		move.l %d2,%d0
 4932 34a0 0839 0002 		add.l %d2,%d0
 4932      FFFF FEE0 
 4932      67F6 
 4933 34aa 327C FEF2 		add.l %d0,%d0
 4934 34ae 1284      		add.l %d2,%d0
 4935               		lsl.l #3,%d0
 4936 34b0 0839 0002 		sub.l %d2,%d0
 4936      FFFF FEE0 
 4936      67F6 
 4937 34ba 3A04      		add.l %d0,%d0
 4938 34bc E045      		lea 12(%a3,%d0.l),%a0
 4939 34be 2E3C FFFF 		moveq #0,%d3
 4939      FEF0 
 4940 34c4 2047      		move.b (%a0),%d3
 4941 34c6 1085      		lsl.l #8,%d3
 4942               		or.b 1(%a0),%d3
 4943 34c8 0839 0002 		ext.l %d3
 4943      FFFF FEE0 
 4943      67F6 
 4944 34d2 2C3C FFFF 		move.l %d3,-(%sp)
 4944      FEF6 
 4945 34d8 2246      		lea (getTerrainY:w,%pc),%a0
 4946 34da 1281      		jsr (%a0)
 4947               		addq.l #4,%sp
 4948 34dc 0839 0002 		move.w (gTerrainOffsetY:w,%pc),%a0
 4948      FFFF FEE0 
 4948      67F6 
 4949 34e6 11FC FFD4 		move.l %d0,%d0
 4949      FEE0 
 4950               		jpl .L369
 4951 34ec 0839 0002 		addq.l #1,%d0
 4951      FFFF FEE0 
 4951      67F6 
 4952 34f6 11FC FFD2 	.L369:
 4952      FEE0 
 4953 34fc 2052      		asr.l #1,%d0
 4954 34fe D1D3      		add.l %d0,%a0
 4955 3500 4868 FFFF 		cmp.l %d3,%a0
 4956 3504 2F03      		jlt .L332
 4957 3506 41FA CB5C 		jra .L367
 4958 350a 2F48 0034 	.L330:
 4959 350e 4E90      		move.l %d2,%a0
 4960               		add.l %d2,%a0
 4961 3510 0839 0002 		add.l %a0,%a0
 4961      FFFF FEE0 
 4961      67F6 
 4962 351a 11FC FFD4 		move.l %a0,%d0
 4962      FEE0 
 4963 3520 2212      		add.l %d2,%d0
 4964               		lsl.l #3,%d0
 4965 3522 0839 0002 		move.l %d0,%a0
 4965      FFFF FEE0 
 4965      67F6 
 4966 352c 327C FEF2 		sub.l %d2,%a0
 4967 3530 1284      		add.l %a0,%a0
68K GAS  file.s 			page 96


 4968               		lea (%a3,%a0.l),%a0
 4969 3532 0839 0002 		lea (12,%a0),%a1
 4969      FFFF FEE0 
 4969      67F6 
 4970 353c 2247      		moveq #0,%d0
 4971 353e 1285      		move.b (%a1),%d0
 4972               		lsl.l #8,%d0
 4973 3540 0839 0002 		or.b 13(%a0),%d0
 4973      FFFF FEE0 
 4973      67F6 
 4974 354a 2246      		lea (56,%a0),%a1
 4975 354c 1281      		moveq #0,%d1
 4976 354e 2F12      		move.b (%a1),%d1
 4977 3550 2F03      		lsl.l #8,%d1
 4978 3552 206F 003C 		or.b 57(%a0),%d1
 4979 3556 4E90      		cmp.w %d1,%d0
 4980 3558 41FA 0000 		jgt .L332
 4981 355c 2A08      		add.l (NKClib_page:w,%pc),%a0
 4982 355e 4FEF 0010 		clr.b 8(%a0)
 4983 3562 7600      	.L367:
 4984 3564 2F48 003C 		clr.b 53(%a2)
 4985 3568 43FA 0000 		lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
 4986 356c 2F49 0034 		subq.l #1,(%a0)
 4987 3570 2F48 0040 		lea (gLastAbductionFrame:w,%pc),%a0
 4988 3574 41FA CF30 		move.l (gFrame:w,%pc),(%a0)
 4989 3578 2F48 0044 		jra .L332
 4990               	.L329:
 4991 357c 206F 0034 		cmp.b #4,%d0
 4992 3580 B690      		jne .L332
 4993 3582 6D00 011A 		move.l %a2,-(%sp)
 4994 3586 4CDF 5CFC 		moveq #0,%d1
 4995 358a 4FEF 0020 		move.b (listDynDefender+12:w,%pc),%d1
 4996 358e 4E75      		lsl.l #8,%d1
 4997               		moveq #0,%d0
 4998 3590 206F 0030 		move.b (listDynDefender+13:w,%pc),%d0
 4999 3594 2210      		or.l %d1,%d0
 5000               		move.w %d0,%a0
 5001 3596 0839 0002 		move.l %a0,-(%sp)
 5001      FFFF FEE0 
 5001      67F6 
 5002 35a0 11C1 FEF2 		moveq #0,%d1
 5003               		move.b (listDynDefender+10:w,%pc),%d1
 5004 35a4 0839 0002 		lsl.l #8,%d1
 5004      FFFF FEE0 
 5004      67F6 
 5005 35ae E041      		moveq #0,%d0
 5006 35b0 11C1 FEF0 		move.b (listDynDefender+11:w,%pc),%d0
 5007               		or.l %d1,%d0
 5008 35b4 0839 0002 		move.w %d0,%a0
 5008      FFFF FEE0 
 5008      67F6 
 5009 35be 11C0 FEF6 		add.l (%a6),%a0
 5010 35c2 2242      		move.l %a0,-(%sp)
 5011 35c4 2211      		move.l 62(%sp),%a1
 5012               		jsr (%a1)
 5013 35c6 0839 0002 		lea (12,%sp),%sp
 5013      FFFF FEE0 
68K GAS  file.s 			page 97


 5013      67F6 
 5014 35d0 11C1 FEEA 		tst.l %d0
 5015               		jne .L320
 5016 35d4 0839 0002 		move.b 53(%a2),%d0
 5016      FFFF FEE0 
 5016      67F6 
 5017 35de 11FC 0010 		cmp.b #2,%d0
 5017      FEE0 
 5018 35e4 5280      		jeq .L334
 5019 35e6 6000 FE2A 		cmp.b #3,%d0
 5020               		jeq .L335
 5021 35ea 206F 0030 		cmp.b #1,%d0
 5022 35ee 2210      		jne .L332
 5023               		move.l %d2,%d0
 5024 35f0 0839 0002 		add.l %d2,%d0
 5024      FFFF FEE0 
 5024      67F6 
 5025 35fa 11C1 FEF2 		add.l %d0,%d0
 5026               		add.l %d2,%d0
 5027 35fe 0839 0002 		lsl.l #3,%d0
 5027      FFFF FEE0 
 5027      67F6 
 5028 3608 E041      		sub.l %d2,%d0
 5029 360a 11C1 FEF0 		add.l %d0,%d0
 5030               		lea (%a3,%d0.l),%a0
 5031 360e 0839 0002 		lea (12,%a0),%a1
 5031      FFFF FEE0 
 5031      67F6 
 5032 3618 11C0 FEF6 		moveq #0,%d0
 5033 361c 2242      		move.b (%a1),%d0
 5034 361e 2211      		lsl.l #8,%d0
 5035               		or.b 13(%a0),%d0
 5036 3620 0839 0002 		ext.l %d0
 5036      FFFF FEE0 
 5036      67F6 
 5037 362a 11C1 FEEA 		moveq #56,%d4
 5038               		add.l %a0,%d4
 5039 362e 0839 0002 		move.l %d4,%a1
 5039      FFFF FEE0 
 5039      67F6 
 5040 3638 11FC 0010 		moveq #0,%d1
 5040      FEE0 
 5041 363e 5280      		move.b (%a1),%d1
 5042 3640 6000 FDDE 		lsl.l #8,%d1
 5043               		or.b 1(%a1),%d1
 5044 3644 206F 0030 		move.w %d1,%d7
 5045 3648 2010      		ext.l %d7
 5046               		moveq #16,%d3
 5047 364a 0839 0002 		add.l %a0,%d3
 5047      FFFF FEE0 
 5047      67F6 
 5048 3654 11C0 FEF2 		move.l %d3,%a1
 5049               		moveq #0,%d1
 5050 3658 0839 0002 		move.b (%a1),%d1
 5050      FFFF FEE0 
 5050      67F6 
 5051 3662 E040      		lsl.l #8,%d1
68K GAS  file.s 			page 98


 5052 3664 11C0 FEF0 		or.b 1(%a1),%d1
 5053               		move.w %d1,%d5
 5054 3668 0839 0002 		moveq #15,%d6
 5054      FFFF FEE0 
 5054      67F6 
 5055 3672 11C1 FEF6 		lsr.w %d6,%d5
 5056 3676 2242      		add.w %d5,%d1
 5057 3678 2011      		asr.w #1,%d1
 5058               		move.l %d7,%a1
 5059 367a 0839 0002 		sub.w %d1,%a1
 5059      FFFF FEE0 
 5059      67F6 
 5060 3684 11C0 FEEA 		cmp.l %d0,%a1
 5061               		jlt .L332
 5062 3688 0839 0002 		lea (54,%a0),%a1
 5062      FFFF FEE0 
 5062      67F6 
 5063 3692 11FC 0010 		moveq #0,%d0
 5063      FEE0 
 5064 3698 5281      		move.b (%a1),%d0
 5065 369a 6000 FD92 		lsl.l #8,%d0
 5066               		or.b 55(%a0),%d0
 5067 369e 2245      		move.w %d0,%a1
 5068 36a0 1011      		move.l %a1,-(%sp)
 5069 36a2 0C00 0001 		lea (getTerrainY:w,%pc),%a1
 5070 36a6 6700 014A 		move.l %a0,46(%sp)
 5071 36aa 0C00 0004 		jsr (%a1)
 5072 36ae 6600 0116 		addq.l #4,%sp
 5073 36b2 206F 0030 		move.l %d0,%d0
 5074 36b6 2C10      		jpl .L370
 5075 36b8 2803      		addq.l #1,%d0
 5076 36ba D883      	.L370:
 5077 36bc D884      		asr.l #1,%d0
 5078 36be D883      		lea (gTerrainOffsetY:w,%pc),%a1
 5079 36c0 E78C      		add.w (%a1),%d0
 5080 36c2 9883      		move.w %d0,%d1
 5081 36c4 D884      		lsr.w #8,%d1
 5082 36c6 D8AF 0040 		move.l %d4,%a1
 5083 36ca 307C 000A 		move.b %d1,(%a1)
 5084 36ce D1C4      		move.b %d0,1(%a1)
 5085 36d0 7000      		move.l 42(%sp),%a0
 5086 36d2 1010      		lea (14,%a0),%a0
 5087 36d4 E188      		clr.b (%a0)
 5088 36d6 8028 0001 		clr.b 1(%a0)
 5089 36da 3040      		move.l %d3,%a0
 5090 36dc 2242      		st (%a0)
 5091 36de 2F11      		st 1(%a0)
 5092 36e0 4868 E0C0 		move.b #2,53(%a2)
 5093 36e4 4E94      		jra .L332
 5094 36e6 508F      	.L334:
 5095 36e8 4878 0FA0 		move.l %d2,%a0
 5096 36ec 2F00      		add.l %d2,%a0
 5097 36ee 4E96      		add.l %a0,%a0
 5098 36f0 508F      		move.l %a0,%d0
 5099 36f2 2E00      		add.l %d2,%d0
 5100 36f4 DE86      		lsl.l #3,%d0
 5101 36f6 307C 000C 		move.l %d0,%a0
68K GAS  file.s 			page 99


 5102 36fa D1C4      		sub.l %d2,%a0
 5103 36fc 7000      		add.l %a0,%a0
 5104 36fe 1010      		lea (%a3,%a0.l),%a0
 5105 3700 E188      		lea (12,%a0),%a1
 5106 3702 8028 0001 		moveq #0,%d0
 5107 3706 3040      		move.b (%a1),%d0
 5108 3708 2F08      		lsl.l #8,%d0
 5109 370a 2013      		or.b 13(%a0),%d0
 5110 370c 5B80      		lea (56,%a0),%a1
 5111 370e 2F00      		moveq #0,%d1
 5112 3710 4E94      		move.b (%a1),%d1
 5113 3712 508F      		lsl.l #8,%d1
 5114 3714 4A80      		or.b 57(%a0),%d1
 5115 3716 6C06      		cmp.w %d1,%d0
 5116 3718 0680 0000 		jgt .L332
 5116      00FF 
 5117               		clr.w %d1
 5118 371e E080      		move.b 18(%a2),%d1
 5119 3720 2812      		move.l (gRadarScreenPosY:w,%pc),%d0
 5120 3722 5A84      		sub.w %d1,%d0
 5121 3724 D880      		move.w %d0,%d1
 5122 3726 BE86      		lsr.w #8,%d1
 5123 3728 6C18      		move.b %d1,(%a1)
 5124 372a 42A7      		move.b %d0,57(%a0)
 5125 372c 2F07      		lea (14,%a0),%a1
 5126 372e 487A 0000 		clr.b (%a1)
 5127 3732 4878 00D2 		clr.b 15(%a0)
 5128 3736 42A7      		lea (16,%a0),%a1
 5129 3738 206F 0058 		moveq #0,%d3
 5130 373c 4E90      		move.b (gUpSpeed+2:w,%pc),%d3
 5131 373e 4FEF 0014 		move.b %d3,(%a1)
 5132               		moveq #0,%d1
 5133               		move.b (gUpSpeed+3:w,%pc),%d1
 5134 3742 0839 0002 		move.b %d1,17(%a0)
 5134      FFFF FEE0 
 5134      67F6 
 5135 374c 11C7 FEF2 		move.b #3,53(%a2)
 5136               		lea (74,%a0),%a0
 5137 3750 0839 0002 		moveq #0,%d4
 5137      FFFF FEE0 
 5137      67F6 
 5138 375a E047      		move.b (%a0),%d4
 5139 375c 11C7 FEF0 		lsl.w #8,%d4
 5140               		swap %d4
 5141 3760 0839 0002 		clr.w %d4
 5141      FFFF FEE0 
 5141      67F6 
 5142 376a 11C4 FEF6 		moveq #0,%d0
 5143 376e 2245      		move.b 1(%a0),%d0
 5144 3770 4A29 0035 		swap %d0
 5145 3774 675A      		clr.w %d0
 5146               		or.l %d0,%d4
 5147 3776 0839 0002 		moveq #0,%d0
 5147      FFFF FEE0 
 5147      67F6 
 5148 3780 11FC 0004 		move.b 2(%a0),%d0
 5148      FF40 
68K GAS  file.s 			page 100


 5149               		lsl.l #8,%d0
 5150 3786 0839 0002 		or.l %d4,%d0
 5150      FFFF FEE0 
 5150      67F6 
 5151 3790 11FC FFF9 		or.b 3(%a0),%d0
 5151      FEE0 
 5152               		move.l %d0,%a0
 5153 3796 0839 0002 		move.b #3,53(%a0)
 5153      FFFF FEE0 
 5153      67F6 
 5154 37a0 11FC FFFE 		move.b %d3,16(%a0)
 5154      FEE0 
 5155               		move.b %d1,17(%a0)
 5156 37a6 0839 0002 		jra .L332
 5156      FFFF FEE0 
 5156      67F6 
 5157 37b0 11FC FFFD 	.L335:
 5157      FEE0 
 5158               		move.l %d2,%d0
 5159               		add.l %d2,%d0
 5160 37b6 0839 0002 		add.l %d0,%d0
 5160      FFFF FEE0 
 5160      67F6 
 5161 37c0 11FC 0001 		add.l %d2,%d0
 5161      FF40 
 5162               		lsl.l #3,%d0
 5163 37c6 5283      		sub.l %d2,%d0
 5164 37c8 704E      		add.l %d0,%d0
 5165 37ca DA80      		lea (%a3,%d0.l),%a0
 5166 37cc 6000 FDAE 		lea (12,%a0),%a1
 5167               		moveq #0,%d0
 5168               		move.b (%a1),%d0
 5169 37d0 0839 0002 		lsl.l #8,%d0
 5169      FFFF FEE0 
 5169      67F6 
 5170 37da 11FC 0001 		or.b 13(%a0),%d0
 5170      FF40 
 5171               		lea (56,%a0),%a1
 5172 37e0 0839 0002 		moveq #0,%d1
 5172      FFFF FEE0 
 5172      67F6 
 5173 37ea 11FC FFA8 		move.b (%a1),%d1
 5173      FEE0 
 5174 37f0 60C4      		lsl.l #8,%d1
 5175               		or.b 57(%a0),%d1
 5176 37f2 2C03      		cmp.w %d1,%d0
 5177 37f4 DC83      		jlt .L332
 5178 37f6 DC86      		move.b #4,53(%a2)
 5179 37f8 DC83      		move.l (NKClib_page:w,%pc),%a1
 5180 37fa E78E      		clr.b 8(%a1,%a0.l)
 5181 37fc 9C83      		lea (74,%a0),%a0
 5182 37fe DC86      		moveq #0,%d1
 5183 3800 DCAF 003C 		move.b (%a0),%d1
 5184 3804 307C 000A 		lsl.w #8,%d1
 5185 3808 D1C6      		swap %d1
 5186 380a 7000      		clr.w %d1
 5187 380c 1010      		moveq #0,%d0
68K GAS  file.s 			page 101


 5188 380e E188      		move.b 1(%a0),%d0
 5189 3810 8028 0001 		swap %d0
 5190 3814 3040      		clr.w %d0
 5191 3816 226F 0038 		or.l %d0,%d1
 5192 381a D1D1      		moveq #0,%d0
 5193 381c 2242      		move.b 2(%a0),%d0
 5194 381e 2F11      		lsl.l #8,%d0
 5195 3820 4868 E0C0 		or.l %d1,%d0
 5196 3824 4E94      		or.b 3(%a0),%d0
 5197 3826 508F      		move.l %d0,%a0
 5198 3828 4878 0FA0 		move.b #4,53(%a0)
 5199 382c 2F00      		clr.b 8(%a1,%d0.l)
 5200 382e 4E96      		lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
 5201 3830 508F      		subq.l #1,(%a0)
 5202 3832 2800      		lea (gLastAbductionFrame:w,%pc),%a0
 5203 3834 206F 0030 		move.l (gFrame:w,%pc),(%a0)
 5204 3838 D890      		lea (gGameStats:w,%pc),%a0
 5205 383a 307C 000C 		moveq #0,%d0
 5206 383e D1C6      		move.b (gGameStats+16:w,%pc),%d0
 5207 3840 7000      		lsl.w #8,%d0
 5208 3842 1010      		swap %d0
 5209 3844 E188      		clr.w %d0
 5210 3846 8028 0001 		moveq #0,%d1
 5211 384a 3240      		move.b (gGameStats+17:w,%pc),%d1
 5212 384c 2F09      		swap %d1
 5213 384e 2013      		clr.w %d1
 5214 3850 5B80      		or.l %d0,%d1
 5215 3852 2F00      		moveq #0,%d0
 5216 3854 4E94      		move.b (gGameStats+18:w,%pc),%d0
 5217 3856 508F      		lsl.l #8,%d0
 5218 3858 4A80      		or.l %d0,%d1
 5219 385a 6C06      		moveq #0,%d0
 5220 385c 0680 0000 		move.b (gGameStats+19:w,%pc),%d0
 5220      00FF 
 5221               		or.l %d1,%d0
 5222 3862 E080      		subq.l #1,%d0
 5223 3864 2212      		move.l %d0,%d1
 5224 3866 5A81      		clr.w %d1
 5225 3868 D081      		swap %d1
 5226               		lsr.w #8,%d1
 5227 386a 0839 0002 		move.b %d1,16(%a0)
 5227      FFFF FEE0 
 5227      67F6 
 5228 3874 11C4 FEF2 		move.l %d0,%d1
 5229               		clr.w %d1
 5230 3878 0839 0002 		swap %d1
 5230      FFFF FEE0 
 5230      67F6 
 5231 3882 E044      		move.b %d1,17(%a0)
 5232 3884 11C4 FEF0 		move.l %d0,%d1
 5233               		lsr.l #8,%d1
 5234 3888 0839 0002 		move.b %d1,18(%a0)
 5234      FFFF FEE0 
 5234      67F6 
 5235 3892 11C0 FEF6 		move.b %d0,19(%a0)
 5236               	#APP
 5237 3896 0839 0002 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
68K GAS  file.s 			page 102


 5237      FFFF FEE0 
 5237      67F6 
 5238 38a0 11FC FFAA 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5238      FEE0 
 5239               	| 0 "" 2
 5240 38a6 0839 0002 	#NO_APP
 5240      FFFF FEE0 
 5240      67F6 
 5241 38b0 11FC FFA8 		move.b #-112,-270.w
 5241      FEE0 
 5242               	#APP
 5243 38b6 0839 0002 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5243      FFFF FEE0 
 5243      67F6 
 5244 38c0 11FC FFAC 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5244      FEE0 
 5245 38c6 6000 FEFE 	| 0 "" 2
 5246               	#NO_APP
 5247               		move.b #1,-272.w
 5248               	#APP
 5249               	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5250               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5251 38ca 598F      	| 0 "" 2
 5252 38cc 2F0A      	#NO_APP
 5253 38ce 41FA 0000 		move.b #-11,-266.w
 5254 38d2 43FA 0000 		jra .L332
 5255 38d6 2009      	.L341:
 5256 38d8 9088      		move.l %d3,%a1
 5257 38da E480      		cmp.b #6,(%a1)
 5258 38dc 2F00      		jne .L340
 5259 38de 42A7      		cmp.b #5,53(%a1)
 5260 38e0 2F08      		jne .L340
 5261 38e2 41FA 0000 		move.l %d3,-(%sp)
 5262 38e6 4E90      		move.l %d5,%a1
 5263 38e8 41FA CE42 		moveq #0,%d0
 5264 38ec 4E90      		move.b (%a1),%d0
 5265 38ee 41FA C974 		lsl.l #8,%d0
 5266 38f2 4E90      		or.b 1(%a1),%d0
 5267 38f4 4FEF 000C 		move.w %d0,%a1
 5268 38f8 45FA 0000 		move.l %a1,-(%sp)
 5269 38fc 7001      		move.l %d6,%a1
 5270 38fe B092      		moveq #0,%d0
 5271 3900 6600 0156 		move.b (%a1),%d0
 5272               		lsl.l #8,%d0
 5273 3904 0839 0002 		or.b 1(%a1),%d0
 5273      FFFF FEE0 
 5273      67F6 
 5274 390e 11FC 0040 		ext.l %d0
 5274      FEC0 
 5275 3914 4292      		move.l %d4,%a1
 5276               		pea (%a1,%d0.l)
 5277 3916 41FA 0000 		move.l %a0,54(%sp)
 5278 391a 4210      		move.l 62(%sp),%a1
 5279 391c 4228 0001 		jsr (%a1)
 5280 3920 4228 0002 		lea (12,%sp),%sp
 5281 3924 117C 0003 		move.l 42(%sp),%a0
 5281      0003 
68K GAS  file.s 			page 103


 5282 392a 4228 0004 		tst.l %d0
 5283 392e 4228 0005 		jeq .L340
 5284 3932 4228 0006 		move.l %d3,%d0
 5285 3936 117C 0001 		clr.w %d0
 5285      0007 
 5286 393c 4228 0008 		swap %d0
 5287 3940 4228 0009 		lsr.w #8,%d0
 5288 3944 4228 000A 		move.b %d0,(%a0)
 5289 3948 4228 000B 		move.l %d3,%d0
 5290 394c 4228 000C 		clr.w %d0
 5291 3950 4228 000D 		swap %d0
 5292 3954 4228 000E 		move.b %d0,1(%a0)
 5293 3958 4228 000F 		move.l %d3,%d0
 5294 395c 4228 0010 		lsr.l #8,%d0
 5295 3960 4228 0011 		move.b %d0,2(%a0)
 5296 3964 4228 0012 		move.b %d3,3(%a0)
 5297 3968 4228 0013 		move.l %d7,%d0
 5298 396c 117C 0001 		add.l %d7,%d0
 5298      0014 
 5299 3972 41FA 0000 		add.l %d0,%d0
 5300 3976 10BC 0030 		add.l %d7,%d0
 5301 397a 117C 0030 		lsl.l #3,%d0
 5301      0001 
 5302 3980 117C 0030 		sub.l %d7,%d0
 5302      0002 
 5303 3986 117C 0030 		add.l %d0,%d0
 5303      0003 
 5304 398c 4228 0004 		lea 16(%a4,%d0.l),%a1
 5305 3990 41FA 0000 		clr.b (%a1)
 5306 3994 4290      		clr.b 1(%a1)
 5307 3996 41FA 0000 		move.b #6,53(%a2)
 5308 399a 7001      		move.l %d3,%a1
 5309 399c 2080      		move.b #6,53(%a1)
 5310 399e 41FA DA2C 		lea (gNoOfEnemiesOnAbduction:w,%pc),%a1
 5311 39a2 4E90      		subq.l #1,(%a1)
 5312               	.L340:
 5313 39a4 0839 0002 		addq.l #1,%d7
 5313      FFFF FEE0 
 5313      67F6 0839 
 5313      0002 FFFF 
 5313      FEE0 67F6 
 5314 39b8 11FC 0006 		moveq #78,%d0
 5314      FEE0 
 5315 39be 7001      		add.l %d0,%d3
 5316 39c0 B092      		jra .L339
 5317 39c2 6600 00AC 	.L336:
 5318               		cmp.b #3,%d0
 5319 39c6 0839 0002 		jne .L338
 5319      FFFF FEE0 
 5319      67F6 
 5320 39d0 11FC 0040 		move.l %d2,%d0
 5320      FEC0 
 5321 39d6 4292      		add.l %d2,%d0
 5322               		add.l %d0,%d0
 5323               		add.l %d2,%d0
 5324 39d8 0839 0002 		lsl.l #3,%d0
 5324      FFFF FEE0 
68K GAS  file.s 			page 104


 5324      67F6 0839 
 5324      0002 FFFF 
 5324      FEE0 67F6 
 5325 39ec 11FC 0006 		sub.l %d2,%d0
 5325      FEE0 
 5326 39f2 7001      		add.l %d0,%d0
 5327 39f4 B092      		lea (%a3,%d0.l),%a0
 5328 39f6 6600 0090 		lea (10,%a0),%a1
 5329               		moveq #0,%d1
 5330 39fa 0839 0002 		move.b (%a1),%d1
 5330      FFFF FEE0 
 5330      67F6 
 5331 3a04 11FC 0040 		lsl.l #8,%d1
 5331      FEC0 
 5332 3a0a 4292      		or.b 11(%a0),%d1
 5333               		move.w %d1,%d7
 5334 3a0c 41FA D42E 		move.l (NKClib_page:w,%pc),46(%sp)
 5335 3a10 4E90      		tst.b 19(%a2)
 5336 3a12 4240      		jne .L343
 5337               		cmp.w #500,%d1
 5338 3a14 0640 0001 		jle .L344
 5338      0838 0001 
 5338      FEE0 66F4 
 5338      0640 0001 
 5338      0838 0001 
 5339 3a3c 41FA 0000 	.L368:
 5340 3a40 7038      		move.l 46(%sp),%a1
 5341 3a42 2080      		clr.b 8(%a1,%a0.l)
 5342 3a44 41FA 0000 		jra .L344
 5343 3a48 7078      	.L343:
 5344 3a4a 2080      		cmp.w #89,%d1
 5345 3a4c 41FA 0000 		jle .L368
 5346 3a50 4290      	.L344:
 5347 3a52 245F      		move.l (%a6),76(%sp)
 5348 3a54 588F      		moveq #0,%d0
 5349 3a56 4E75      		move.b (gGameStats+8:w,%pc),%d0
 5350               		lsl.w #8,%d0
 5351               		swap %d0
 5352 3a58 0839 0002 		clr.w %d0
 5352      FFFF FEE0 
 5352      67F6 
 5353 3a62 11FC 0010 		moveq #0,%d1
 5353      FEC0 
 5354 3a68 7001      		move.b (gGameStats+9:w,%pc),%d1
 5355 3a6a 2480      		swap %d1
 5356 3a6c 6000 FEA8 		clr.w %d1
 5357               		or.l %d1,%d0
 5358               		moveq #0,%d1
 5359 3a70 0839 0002 		move.b (gGameStats+10:w,%pc),%d1
 5359      FFFF FEE0 
 5359      67F6 
 5360 3a7a 11FC 0010 		lsl.l #8,%d1
 5360      FEC0 
 5361 3a80 7001      		or.l %d0,%d1
 5362 3a82 2480      		moveq #0,%d0
 5363 3a84 6000 FF52 		move.b (gGameStats+11:w,%pc),%d0
 5364               		or.l %d0,%d1
68K GAS  file.s 			page 105


 5365               		move.b (gGameStats+20:w,%pc),58(%sp)
 5366 3a88 0839 0002 		moveq #0,%d4
 5366      FFFF FEE0 
 5366      67F6 
 5367 3a92 11FC 0010 		move.b (gGameStats+16:w,%pc),%d4
 5367      FEC0 
 5368 3a98 7001      		lsl.w #8,%d4
 5369 3a9a 2480      		swap %d4
 5370 3a9c 6000 FF6E 		clr.w %d4
 5371               		moveq #0,%d0
 5372               		move.b (gGameStats+17:w,%pc),%d0
 5373               		swap %d0
 5374               		clr.w %d0
 5375               		or.l %d0,%d4
 5376 3aa0 41FA 0000 		moveq #0,%d0
 5377 3aa4 43FA 0000 		move.b (gGameStats+18:w,%pc),%d0
 5378 3aa8 2009      		lsl.l #8,%d0
 5379 3aaa 9088      		or.l %d4,%d0
 5380 3aac E480      		moveq #0,%d3
 5381 3aae 2F00      		move.b (gGameStats+19:w,%pc),%d3
 5382 3ab0 42A7      		or.l %d3,%d0
 5383 3ab2 2F08      		move.l %a4,%d6
 5384 3ab4 41FA 0000 		clr.b 59(%sp)
 5385 3ab8 4E90      		moveq #0,%d3
 5386 3aba 41FA D910 		move.l %d2,%a0
 5387 3abe 4E90      		add.l %d2,%a0
 5388 3ac0 41FA C7A2 		add.l %a0,%a0
 5389 3ac4 4E90      		move.l %a0,%d4
 5390               		add.l %d2,%d4
 5391 3ac6 0839 0002 		lsl.l #3,%d4
 5391      FFFF FEE0 
 5391      67F6 
 5392 3ad0 11FC 0011 		move.l %d4,%a0
 5392      FEE6 
 5393 3ad6 4FEF 000C 		sub.l %d2,%a0
 5394 3ada 4E75      		add.l %a0,%a0
 5395               		add.l %a3,%a0
 5396               		move.l %a0,68(%sp)
 5397               		move.w #12,%a1
 5398 0094 4420 4520 		add.l %a0,%a1
 5398      4620 4520 
 5398      4E20 4420 
 5398      4520 5200 
 5399               		move.l %a1,72(%sp)
 5400               	.L345:
 5401               		cmp.l 60(%sp),%d3
 5402               		jlt .L350
 5403               		tst.b 59(%sp)
 5404 3adc 4878 0002 		jeq .L338
 5405 3ae0 42A7      		lea (gGameStats:w,%pc),%a0
 5406 3ae2 487A 0000 		move.l %d1,%d3
 5407 3ae6 4878 0080 		clr.w %d3
 5408 3aea 4878 00B0 		swap %d3
 5409 3aee 41FA C9B6 		lsr.w #8,%d3
 5410 3af2 4E90      		move.b %d3,8(%a0)
 5411 3af4 41FA C52C 		move.l %d1,%d3
 5412 3af8 4E90      		clr.w %d3
68K GAS  file.s 			page 106


 5413 3afa 4FEF 0014 		swap %d3
 5414 3afe 43FA D1D0 		move.b %d3,9(%a0)
 5415 3b02 4ED1      		move.l %d1,%d3
 5416               		lsr.l #8,%d3
 5417               		move.b %d3,10(%a0)
 5418               		move.b %d1,11(%a0)
 5419               		move.b 58(%sp),20(%a0)
 5420               		move.l %d0,%d1
 5421 3b04 43FA C51C 		clr.w %d1
 5422 3b08 4ED1      		swap %d1
 5423               		lsr.w #8,%d1
 5424               		move.b %d1,16(%a0)
 5425               		move.l %d0,%d1
 5426               		clr.w %d1
 5427               		swap %d1
 5428 3b0a 48E7 383A 		move.b %d1,17(%a0)
 5429 3b0e 262F 0020 		move.l %d0,%d1
 5430 3b12 2F03      		lsr.l #8,%d1
 5431 3b14 41FA DBEC 		move.b %d1,18(%a0)
 5432 3b18 4E90      		move.b %d0,19(%a0)
 5433 3b1a 588F      		jra .L338
 5434 3b1c E280      	.L350:
 5435 3b1e 47FA 0000 		move.l %d6,%a0
 5436 3b22 D053      		cmp.b #4,(%a0)
 5437               		jne .L346
 5438 3b24 0839 0002 		move.l %d3,%a0
 5438      FFFF FEE0 
 5438      67F6 
 5439 3b2e 11FC 0000 		add.l %d3,%a0
 5439      FEF2 
 5440               		add.l %a0,%a0
 5441 3b34 0839 0002 		move.l %a0,%d4
 5441      FFFF FEE0 
 5441      67F6 
 5442 3b3e 11FC 0000 		add.l %d3,%d4
 5442      FEF0 
 5443               		lsl.l #3,%d4
 5444 3b44 0839 0002 		move.l %d4,%a0
 5444      FFFF FEE0 
 5444      67F6 
 5445 3b4e 11C0 FEF6 		sub.l %d3,%a0
 5446 3b52 743F      		add.l %a0,%a0
 5447 3b54 C483      		lea (%a3,%a0.l),%a0
 5448 3b56 7040      		lea (10,%a0),%a1
 5449 3b58 9042      		moveq #0,%d4
 5450 3b5a 3400      		move.b (%a1),%d4
 5451 3b5c 4DFA 0000 		lsl.l #8,%d4
 5452 3b60 41FA CD14 		or.b 11(%a0),%d4
 5453 3b64 2808      		move.w %d4,%a1
 5454 3b66 49FA C4FC 		sub.l 76(%sp),%a1
 5455               		move.w %d7,%d4
 5456 3b6a 3442      		ext.l %d4
 5457 3b6c 4878 01F4 		cmp.l %a1,%d4
 5458 3b70 4872 3800 		jgt .L346
 5459 3b74 2044      		moveq #100,%d5
 5460 3b76 4E90      		add.l %d5,%d4
 5461 3b78 508F      		cmp.l %a1,%d4
68K GAS  file.s 			page 107


 5462 3b7a E588      		jlt .L346
 5463 3b7c 2036 0800 		move.l %d6,%a1
 5464 3b80 E240      		moveq #0,%d4
 5465 3b82 3053      		move.b 18(%a1),%d4
 5466 3b84 4870 0000 		move.l %d4,54(%sp)
 5467 3b88 2F0A      		move.l 72(%sp),%a1
 5468 3b8a 4E94      		moveq #0,%d5
 5469 3b8c 0642 0040 		move.b (%a1),%d5
 5470 3b90 508F      		lsl.l #8,%d5
 5471 3b92 0C42 023F 		or.b 1(%a1),%d5
 5472 3b96 6FD2      		ext.l %d5
 5473               		lea (12,%a0),%a1
 5474 3b98 0839 0002 		move.b (%a1),%d4
 5474      FFFF FEE0 
 5474      67F6 
 5475 3ba2 11FC 0001 		lsl.l #8,%d4
 5475      FF40 
 5476 3ba8 4CDF 5C1C 		or.b 13(%a0),%d4
 5477 3bac 4E75      		move.w %d4,%a1
 5478               		move.l %a1,%d4
 5479               		sub.l 54(%sp),%d4
 5480               		cmp.l %d5,%d4
 5481               		jgt .L346
 5482               		add.l 54(%sp),%a1
 5483 3bae 48E7 3C3A 		cmp.l %d5,%a1
 5484 3bb2 487A 0000 		jlt .L346
 5485 3bb6 42A7      		move.l 68(%sp),%a1
 5486 3bb8 4878 0001 		add.l 46(%sp),%a1
 5487 3bbc 49FA 0000 		clr.b 8(%a1)
 5488 3bc0 306C 0002 		move.b #1,6(%a1)
 5489 3bc4 2F08      		move.l %d6,%a1
 5490 3bc6 47FA 0000 		move.b 22(%a1),%d4
 5491 3bca 326B 0002 		addq.b #1,%d4
 5492 3bce 2F09      		move.b %d4,22(%a1)
 5493 3bd0 4878 0001 		moveq #0,%d5
 5494 3bd4 45FA D9B8 		move.b 5(%a1),%d5
 5495 3bd8 4E92      		add.l %d5,%d1
 5496 3bda 2040      		subq.l #1,%d0
 5497 3bdc 43FA 0000 		tst.b %d4
 5498 3be0 2280      		jeq .L352
 5499 3be2 43FA 0000 		lea (gGameStats:w,%pc),%a1
 5500 3be6 2009      		move.l %d1,%d4
 5501 3be8 2209      		clr.w %d4
 5502 3bea 4241      		swap %d4
 5503 3bec 4841      		lsr.w #8,%d4
 5504 3bee E049      		move.b %d4,8(%a1)
 5505 3bf0 1141 001D 		move.l %d1,%d4
 5506 3bf4 2209      		clr.w %d4
 5507 3bf6 4241      		swap %d4
 5508 3bf8 4841      		move.b %d4,9(%a1)
 5509 3bfa 1141 001E 		move.l %d1,%d4
 5510 3bfe 2209      		lsr.l #8,%d4
 5511 3c00 E089      		move.b %d4,10(%a1)
 5512 3c02 1141 001F 		move.b %d1,11(%a1)
 5513 3c06 1140 0020 		move.b #1,20(%a1)
 5514 3c0a 43FA 0000 		move.l %d0,%d1
 5515 3c0e 2009      		clr.w %d1
68K GAS  file.s 			page 108


 5516 3c10 2209      		swap %d1
 5517 3c12 4241      		lsr.w #8,%d1
 5518 3c14 4841      		move.b %d1,16(%a1)
 5519 3c16 E049      		move.l %d0,%d1
 5520 3c18 1141 0021 		clr.w %d1
 5521 3c1c 2209      		swap %d1
 5522 3c1e 4241      		move.b %d1,17(%a1)
 5523 3c20 4841      		move.l %d0,%d1
 5524 3c22 1141 0022 		lsr.l #8,%d1
 5525 3c26 2209      		move.b %d1,18(%a1)
 5526 3c28 E089      		move.b %d0,19(%a1)
 5527 3c2a 1141 0023 		move.l 46(%sp),%a1
 5528 3c2e 1140 0024 		add.l %a0,%a1
 5529 3c32 4228 001C 		clr.b 8(%a1)
 5530 3c36 487A 0000 		move.b #1,6(%a1)
 5531 3c3a 42A7      		move.b #4,53(%a0)
 5532 3c3c 4878 0001 		lea (74,%a0),%a0
 5533 3c40 302C 0002 		moveq #0,%d1
 5534 3c44 0640 FFEC 		move.b (%a0),%d1
 5535 3c48 3040      		lsl.w #8,%d1
 5536 3c4a 2F08      		swap %d1
 5537 3c4c 326B 0002 		clr.w %d1
 5538 3c50 2F09      		moveq #0,%d0
 5539 3c52 4878 0002 		move.b 1(%a0),%d0
 5540 3c56 4E92      		swap %d0
 5541 3c58 2040      		clr.w %d0
 5542 3c5a 43FA 0000 		or.l %d0,%d1
 5543 3c5e 2280      		moveq #0,%d0
 5544 3c60 43FA 0000 		move.b 2(%a0),%d0
 5545 3c64 2009      		lsl.l #8,%d0
 5546 3c66 2209      		or.l %d1,%d0
 5547 3c68 4241      		or.b 3(%a0),%d0
 5548 3c6a 4841      		move.l %d0,%a0
 5549 3c6c E049      		tst.l %d0
 5550 3c6e 1141 001D 		jeq .L347
 5551 3c72 2209      		move.b #5,53(%a0)
 5552 3c74 4241      		move.b (gFallSpeed+2:w,%pc),16(%a0)
 5553 3c76 4841      		move.b (gFallSpeed+3:w,%pc),17(%a0)
 5554 3c78 1141 001E 		moveq #0,%d0
 5555 3c7c 2209      		move.b 54(%a0),%d0
 5556 3c7e E089      		lsl.l #8,%d0
 5557 3c80 1141 001F 		or.b 55(%a0),%d0
 5558 3c84 1140 0020 		move.w %d0,%a1
 5559 3c88 43FA 0000 		move.l %a1,-(%sp)
 5560 3c8c 2409      		lea (getTerrainY:w,%pc),%a1
 5561 3c8e 2A09      		move.l %a0,46(%sp)
 5562 3c90 4245      		jsr (%a1)
 5563 3c92 4845      		addq.l #4,%sp
 5564 3c94 E04D      		move.w %d0,%d1
 5565 3c96 1145 0021 		lsr.w #8,%d1
 5566 3c9a 2809      		move.l 42(%sp),%a0
 5567 3c9c 4244      		move.b %d1,56(%a0)
 5568 3c9e 4844      		move.b %d0,57(%a0)
 5569 3ca0 7000      	.L347:
 5570 3ca2 4600      		move.l %d3,%d0
 5571 3ca4 C880      		add.l %d3,%d0
 5572 3ca6 1144 0022 		move.l %d0,%d1
68K GAS  file.s 			page 109


 5573 3caa 2609      		add.l %d0,%d1
 5574 3cac E08B      		add.l %d3,%d1
 5575 3cae C680      		lsl.l #3,%d1
 5576 3cb0 1143 0023 		sub.l %d3,%d1
 5577 3cb4 C480      		add.l %d1,%d1
 5578 3cb6 1142 0024 		tst.b 20(%a3,%d1.l)
 5579 3cba 4228 0001 		jeq .L353
 5580 3cbe 4228 0002 		moveq #10,%d7
 5581 3cc2 4228 0003 	.L348:
 5582 3cc6 117C 0002 		moveq #0,%d4
 5582      0004 
 5583 3ccc 4FEF 0030 		add.l %d0,%d0
 5584 3cd0 487A 0000 		add.l %d3,%d0
 5585 3cd4 42A7      		lsl.l #3,%d0
 5586 3cd6 4878 0001 		sub.l %d3,%d0
 5587 3cda 2014      		move.l %d0,%d3
 5588 3cdc 0640 FFEC 		add.l %d0,%d3
 5589 3ce0 3040      		lea (%a4,%d3.l),%a0
 5590 3ce2 2F08      		moveq #12,%d6
 5591 3ce4 2013      		add.l %a0,%d6
 5592 3ce6 3240      		moveq #10,%d3
 5593 3ce8 2F09      		add.l %a0,%d3
 5594 3cea 4878 0002 	.L349:
 5595 3cee 4E92      		lea (getRandom:w,%pc),%a0
 5596 3cf0 2040      		move.l %a0,42(%sp)
 5597 3cf2 43FA 0000 		jsr (%a0)
 5598 3cf6 2280      		move.l %d0,%d5
 5599 3cf8 43FA 0000 		move.l 42(%sp),%a0
 5600 3cfc 2009      		jsr (%a0)
 5601 3cfe 2209      		pea (SPRITE_DEBRIS_SMALL:w,%pc)
 5602 3d00 4241      		moveq #-50,%d1
 5603 3d02 4841      		add.l %d1,%d0
 5604 3d04 E049      		move.l %d0,%d0
 5605 3d06 1141 001D 		jpl .L371
 5606 3d0a 2209      		addq.l #1,%d0
 5607 3d0c 4241      	.L371:
 5608 3d0e 4841      		asr.l #1,%d0
 5609 3d10 1141 001E 		addq.l #1,%d0
 5610 3d14 2209      		move.w %d0,%a0
 5611 3d16 E089      		move.l %a0,-(%sp)
 5612 3d18 1141 001F 		move.w #-49,%a0
 5613 3d1c 1140 0020 		add.l %d5,%a0
 5614 3d20 1145 0021 		move.w %a0,%a0
 5615 3d24 1144 0022 		move.l %a0,-(%sp)
 5616 3d28 1143 0023 		move.l %d6,%a1
 5617 3d2c 1142 0024 		moveq #0,%d0
 5618 3d30 4228 0001 		move.b (%a1),%d0
 5619 3d34 4228 0002 		lsl.l #8,%d0
 5620 3d38 4228 0003 		or.b 1(%a1),%d0
 5621 3d3c 117C 0001 		move.w %d0,%a0
 5621      0004 
 5622 3d42 41FA 0000 		move.l %a0,-(%sp)
 5623 3d46 4290      		move.l %d3,%a1
 5624 3d48 41FA 0000 		moveq #0,%d0
 5625 3d4c 20BC FFFF 		move.b (%a1),%d0
 5625      FC19 
 5626 3d52 41FA 0000 		lsl.l #8,%d0
68K GAS  file.s 			page 110


 5627 3d56 7400      		or.b 1(%a1),%d0
 5628 3d58 143A 0000 		sub.w 2(%a6),%d0
 5629 3d5c E14A      		move.w %d0,%a0
 5630 3d5e 4842      		move.l %a0,-(%sp)
 5631 3d60 4242      		pea 5.w
 5632 3d62 7000      		lea (addDynObj:w,%pc),%a0
 5633 3d64 103A 0000 		jsr (%a0)
 5634 3d68 4840      		move.l %d0,%a1
 5635 3d6a 4240      		move.b %d7,21(%a1)
 5636 3d6c 8480      		addq.l #1,%d4
 5637 3d6e 7000      		lea (24,%sp),%sp
 5638 3d70 103A 0000 		cmp.l %d7,%d4
 5639 3d74 E188      		jne .L349
 5640 3d76 8082      		jra .L338
 5641 3d78 7400      	.L353:
 5642 3d7a 143A 0000 		moveq #6,%d7
 5643 3d7e 8480      		jra .L348
 5644 3d80 D482      	.L352:
 5645 3d82 2602      		move.b #1,58(%sp)
 5646 3d84 5A83      		move.b #1,59(%sp)
 5647 3d86 2003      	.L346:
 5648 3d88 4240      		addq.l #1,%d3
 5649 3d8a 4840      		moveq #78,%d4
 5650 3d8c E048      		add.l %d4,%d6
 5651 3d8e 1140 0010 		jra .L345
 5653 3d94 4240      		.section	.rodata.str1.1
 5654 3d96 4840      	.LC16:
 5655 3d98 1140 0011 		.string	"e"
 5656 3d9c 2003      		.text
 5657 3d9e E088      		.align	2
 5658 3da0 1140 0012 		.globl	updateRadar
 5660 3da8 4FEF 0018 	updateRadar:
 5661 3dac 7800      		lea (-32,%sp),%sp
 5662 3dae 2848      		movem.l #16186,-(%sp)
 5663 3db0 47FA C270 	#APP
 5664               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5665 3db4 B883      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5666 3db6 6D00 00D6 	| 0 "" 2
 5667 3dba 5C82      	#NO_APP
 5668 3dbc 2202      		move.b #1,-288.w
 5669 3dbe 4241      		lea (gRadarScreenPosY:w,%pc),%a2
 5670 3dc0 4841      		lea (gRadarScreenSizeY:w,%pc),%a3
 5671 3dc2 E049      		move.l (%a2),%d0
 5672 3dc4 1941 0010 		add.l (%a3),%d0
 5673 3dc8 2202      		subq.l #3,%d0
 5674 3dca 4241      		lea (gRadarScreenPosX:w,%pc),%a0
 5675 3dcc 4841      		move.l %a0,48(%sp)
 5676 3dce 1941 0011 		lea (gRadarScreenSizeX:w,%pc),%a1
 5677 3dd2 2202      		move.l %a1,%d2
 5678 3dd4 E089      	.L373:
 5679 3dd6 1941 0012 		move.l (%a2),%a0
 5680 3dda 1942 0013 		add.l (%a3),%a0
 5681 3dde 487A 0000 		cmp.l %a0,%d0
 5682 3de2 42A7      		jle .L374
 5683 3de4 42A7      		moveq #-12,%d0
 5684 3de6 4878 0078 		add.l %a0,%d0
 5685 3dea 4878 26C4 	.L375:
68K GAS  file.s 			page 111


 5686 3dee 4878 0004 		move.l (%a2),%d1
 5687 3df2 4E92      		move.l %d1,%a0
 5688 3df4 2040      		add.l (%a3),%a0
 5689 3df6 117C 0007 		subq.l #2,%a0
 5689      0012 
 5690 3dfc 117C 0001 		cmp.l %a0,%d0
 5690      0014 
 5691 3e02 117C FFFA 		jlt .L376
 5691      0005 
 5692 3e08 4FEF 0018 	.L377:
 5693 3e0c 7632      		move.l (%a2),%d0
 5694 3e0e 4DFA D8F2 		addq.l #1,%d0
 5695 3e12 49FA 0000 		cmp.l %d0,%d1
 5696               		jle .L378
 5697 3e16 4E93      	#APP
 5698 3e18 2400      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5699 3e1a D480      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5700 3e1c D482      	| 0 "" 2
 5701 3e1e D480      	#NO_APP
 5702 3e20 D482      		move.b #0,-288.w
 5703 3e22 D482      		move.l 48(%sp),%a0
 5704 3e24 9480      		move.l (%a0),%d3
 5705 3e26 D482      		move.l %d2,%a1
 5706 3e28 0682 0000 		move.l (%a1),%d5
 5706      1FA4 
 5707 3e2e 2F02      		lea (gXPosWorld:w,%pc),%a1
 5708 3e30 4E96      		lea (__mulsi3:w,%pc),%a4
 5709 3e32 588F      		move.l %d5,-(%sp)
 5710 3e34 487A 0000 		move.l %a1,60(%sp)
 5711 3e38 42A7      		move.l (%a1),%d0
 5712 3e3a 42A7      		add.l #-8000,%d0
 5713 3e3c 3214      		move.l %d0,-(%sp)
 5714 3e3e 0641 FFF6 		jsr (%a4)
 5715 3e42 E280      		addq.l #8,%sp
 5716 3e44 D240      		move.l %d0,%d6
 5717 3e46 3241      		lea (__divsi3:w,%pc),%a6
 5718 3e48 2F09      		pea 4000.w
 5719 3e4a 3042      		move.l %d0,-(%sp)
 5720 3e4c 2F08      		jsr (%a6)
 5721 3e4e 4878 0006 		addq.l #8,%sp
 5722 3e52 4E92      		move.l %d0,%d4
 5723 3e54 2040      		add.l %d3,%d4
 5724 3e56 2003      		moveq #9,%d0
 5725 3e58 4240      		lsl.l %d0,%d5
 5726 3e5a 4840      		pea 4000.w
 5727 3e5c E048      		move.l %d5,%a0
 5728 3e5e 1140 0001 		pea (%a0,%d6.l)
 5729 3e62 2003      		jsr (%a6)
 5730 3e64 4240      		addq.l #8,%sp
 5731 3e66 4840      		add.l %d0,%d3
 5732 3e68 1140 0002 		move.w 2(%a2),%d1
 5733 3e6c 2003      		add.w 2(%a3),%d1
 5734 3e6e E088      		subq.w #1,%d1
 5735 3e70 1140 0003 	#APP
 5736 3e74 1143 0004 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5737 3e78 5283      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5738 3e7a 4FEF 0018 	| 0 "" 2
68K GAS  file.s 			page 112


 5739 3e7e 703C      	#NO_APP
 5740 3e80 B083      		move.w #-270,%a1
 5741 3e82 6692      		move.b %d4,(%a1)
 5742 3e84 43FA CFB6 	#APP
 5743 3e88 4CDF 5C3C 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5744 3e8c 4ED1      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5745               	| 0 "" 2
 5746 3e8e 4E93      	#NO_APP
 5747 3e90 487A 0000 		move.w %d4,%d5
 5748 3e94 42A7      		asr.w #8,%d5
 5749 3e96 42A7      		move.l #-272,%d7
 5750 3e98 4878 0062 		move.l %d7,%a0
 5751 3e9c C1FC 0026 		move.b %d5,(%a0)
 5752 3ea0 0640 1F40 	#APP
 5753 3ea4 3040      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5754 3ea6 2F08      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5755 3ea8 4878 0004 	| 0 "" 2
 5756 3eac 4E92      	#NO_APP
 5757 3eae 2040      		move.l #-266,%d6
 5758 3eb0 117C 0007 		move.l %d6,%a1
 5758      0012 
 5759 3eb6 117C 0001 		move.b %d1,(%a1)
 5759      0014 
 5760 3ebc 117C FFFA 	#APP
 5760      0005 
 5761 3ec2 5284      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5762 3ec4 4FEF 0018 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5763 3ec8 6000 FEEA 	| 0 "" 2
 5764               	#NO_APP
 5765               		move.b #-44,-288.w
 5766               	#APP
 5767               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5768               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5769 3ecc 598F      	| 0 "" 2
 5770 3ece 48E7 3F3A 	#NO_APP
 5771 3ed2 41FA 0000 		move.b #-46,-288.w
 5772 3ed6 7031      		move.l (%a2),%a0
 5773 3ed8 B090      		add.l (%a3),%a0
 5774 3eda 6C00 0184 		pea -1(%a0)
 5775 3ede 45FA 0000 		move.l %d3,-(%sp)
 5776 3ee2 41FA 0000 		lea (GDP_DRAWTO:w,%pc),%a0
 5777 3ee6 2252      		move.l %a0,52(%sp)
 5778 3ee8 B3D0      		jsr (%a0)
 5779 3eea 6C00 0174 	#APP
 5780 3eee 41FA 0000 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5781 3ef2 2010      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5782 3ef4 D0BA 0000 	| 0 "" 2
 5783 3ef8 41FA 0000 	#NO_APP
 5784 3efc B090      		move.b #-44,-288.w
 5785 3efe 6C00 0160 		move.l (%a2),%d1
 5786 3f02 4DFA 0000 	#APP
 5787 3f06 2416      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5788 3f08 41FA C118 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5789 3f0c 4E90      	| 0 "" 2
 5790 3f0e 2F00      	#NO_APP
 5791 3f10 2F02      		move.w #-270,%a1
 5792 3f12 41FA C98C 		move.b %d4,(%a1)
68K GAS  file.s 			page 113


 5793 3f16 4E90      	#APP
 5794 3f18 508F      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5795 3f1a 49FA C8A8 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5796 3f1e 4878 0064 	| 0 "" 2
 5797 3f22 2F00      	#NO_APP
 5798 3f24 4E94      		move.l %d7,%a1
 5799 3f26 508F      		move.b %d5,(%a1)
 5800 3f28 2600      	#APP
 5801 3f2a 2400      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5802 3f2c D480      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5803 3f2e 2042      	| 0 "" 2
 5804 3f30 D1C2      	#NO_APP
 5805 3f32 2008      		move.l %d6,%a1
 5806 3f34 D083      		move.b %d1,(%a1)
 5807 3f36 E788      		move.l (%a2),-(%sp)
 5808 3f38 2040      		move.l %d3,-(%sp)
 5809 3f3a 91C3      		move.l 60(%sp),%a0
 5810 3f3c D1C8      		jsr (%a0)
 5811 3f3e 47FA 0000 		lea (listDynDefender:w,%pc),%a0
 5812 3f42 0C30 0004 		move.l %a0,%d5
 5812      B800 
 5813 3f48 6600 0116 		lea (16,%sp),%sp
 5814 3f4c 41F3 8800 		moveq #0,%d3
 5815 3f50 4A28 0035 		move.l %a0,60(%sp)
 5816 3f54 6600 010A 		lea (gNoOfDynObj:w,%pc),%a1
 5817 3f58 2C16      		move.l %a1,52(%sp)
 5818 3f5a 2C4B      		move.l %a0,64(%sp)
 5819 3f5c 7800      		lea (DebugPrintPos:w,%pc),%a0
 5820 3f5e 72FF      		move.l %a0,68(%sp)
 5821 3f60 2A3C 000F 	.L379:
 5821      423F 
 5822 3f66 41E8 000A 		move.l 52(%sp),%a0
 5823               		cmp.l (%a0),%d3
 5824 3f6a B886      		jlt .L387
 5825 3f6c 6D00 00FA 		movem.l (%sp)+,#23804
 5826 3f70 2002      		lea (32,%sp),%sp
 5827 3f72 D082      		rts
 5828 3f74 D083      	.L374:
 5829 3f76 E788      		move.l 48(%sp),%a0
 5830 3f78 2240      		move.l (%a0),%d1
 5831 3f7a 93C3      	#APP
 5832 3f7c D3C9      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5833 3f7e 43F3 9800 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5834 3f82 41E9 004A 	| 0 "" 2
 5835 3f86 2001      	#NO_APP
 5836 3f88 D081      		move.b %d1,-270.w
 5837 3f8a D080      	#APP
 5838 3f8c D081      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5839 3f8e E788      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5840 3f90 9081      	| 0 "" 2
 5841 3f92 D080      	#NO_APP
 5842 3f94 D08B      		asr.w #8,%d1
 5843 3f96 2800      		move.b %d1,-272.w
 5844 3f98 4244      	#APP
 5845 3f9a 4844      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5846 3f9c E04C      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5847 3f9e 1084      	| 0 "" 2
68K GAS  file.s 			page 114


 5848 3fa0 2800      	#NO_APP
 5849 3fa2 4244      		move.b %d0,-266.w
 5850 3fa4 4844      		move.l %d2,%a1
 5851 3fa6 1344 004B 		move.l (%a1),%d1
 5852 3faa 2800      	#APP
 5853 3fac E08C      	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5854 3fae 1344 004C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5855 3fb2 1340 004D 	| 0 "" 2
 5856 3fb6 307C 000A 	#NO_APP
 5857 3fba D1C0      		move.b %d1,-278.w
 5858 3fbc 7000      	#APP
 5859 3fbe 1010      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5860 3fc0 E188      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5861 3fc2 8028 0001 	| 0 "" 2
 5862 3fc6 4DE9 0036 	#NO_APP
 5863 3fca 3040      		move.b #16,-288.w
 5864 3fcc E088      		addq.l #1,%d0
 5865 3fce 1C80      		jra .L373
 5866 3fd0 3008      	.L376:
 5867 3fd2 1340 0037 		move.l 48(%sp),%a0
 5868 3fd6 283A 0000 		move.l (%a0),%d1
 5869 3fda 0644 001E 	#APP
 5870 3fde 4DE9 0038 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5871 3fe2 3004      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5872 3fe4 E048      	| 0 "" 2
 5873 3fe6 1C80      	#NO_APP
 5874 3fe8 1344 0039 		move.b %d1,-270.w
 5875 3fec 5281      	#APP
 5876 3fee 6770      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5877 3ff0 4DE9 000A 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5878 3ff4 7000      	| 0 "" 2
 5879 3ff6 1016      	#NO_APP
 5880 3ff8 E188      		asr.w #8,%d1
 5881 3ffa 8029 000B 		move.b %d1,-272.w
 5882 3ffe 3C40      	#APP
 5883 4000 9DC8      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5884 4002 41E9 000C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5885 4006 7000      	| 0 "" 2
 5886 4008 1010      	#NO_APP
 5887 400a E188      		move.b %d0,-266.w
 5888 400c 8029 000D 		move.l %d2,%a1
 5889 4010 3040      		move.l (%a1),%d1
 5890 4012 90C4      	#APP
 5891 4014 43E9 0010 	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5892 4018 50D1      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5893 401a 137C FFFD 	| 0 "" 2
 5893      0001 
 5894 4020 4878 FFFD 	#NO_APP
 5895 4024 4868 0001 		move.b %d1,-278.w
 5896 4028 4E94      	#APP
 5897 402a 508F      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5898 402c 4A80      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5899 402e 6602      	| 0 "" 2
 5900 4030 7001      	#NO_APP
 5901               		move.b #16,-288.w
 5902 4032 D482      		addq.l #1,%d0
 5903 4034 D483      		jra .L375
68K GAS  file.s 			page 115


 5904 4036 E78A      	.L378:
 5905 4038 9483      		move.l 48(%sp),%a0
 5906 403a D482      		move.l (%a0),%d0
 5907 403c D7C2      	#APP
 5908 403e 740E      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5909 4040 2F00      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5910 4042 486E 0001 	| 0 "" 2
 5911 4046 4E94      	#NO_APP
 5912 4048 508F      		move.b %d0,-270.w
 5913 404a 3200      	#APP
 5914 404c E049      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5915 404e 41F3 2800 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5916 4052 1081      	| 0 "" 2
 5917 4054 1140 0001 	#NO_APP
 5918 4058 177C 0001 		asr.w #8,%d0
 5918      0035 
 5919 405e 5292      		move.b %d0,-272.w
 5920               	#APP
 5921 4060 4CDF 5CFC 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5922 4064 588F      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5923 4066 4E75      	| 0 "" 2
 5924               	#NO_APP
 5925 4068 0C16 0006 		move.b %d1,-266.w
 5926 406c 6646      		move.l %d2,%a1
 5927 406e 4A2E 0035 		move.l (%a1),%d0
 5928 4072 6640      	#APP
 5929 4074 7000      	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5930 4076 1010      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5931 4078 E188      	| 0 "" 2
 5932 407a 8028 0001 	#NO_APP
 5933 407e 3240      		move.b %d0,-278.w
 5934 4080 2F49 0028 	#APP
 5935 4084 2004      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5936 4086 D084      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5937 4088 D080      	| 0 "" 2
 5938 408a D084      	#NO_APP
 5939 408c E788      		move.b #16,-288.w
 5940 408e 9084      		addq.l #1,%d1
 5941 4090 D080      		jra .L377
 5942 4092 43F3 080A 	.L387:
 5943 4096 7000      		move.l %d5,%a1
 5944 4098 1011      		move.b (%a1),%d0
 5945 409a E188      		cmp.b #1,%d0
 5946 409c 8029 0001 		jeq .L380
 5947 40a0 226F 0028 		cmp.b #4,%d0
 5948 40a4 92C0      		jne .L381
 5949 40a6 2009      		move.l 48(%sp),%a0
 5950 40a8 6C02      		move.l (%a0),%d6
 5951 40aa 4480      		move.l %d3,%d4
 5952               		add.l %d3,%d4
 5953 40ac BA80      		add.l %d4,%d4
 5954 40ae 6F04      		add.l %d3,%d4
 5955 40b0 2204      		lsl.l #3,%d4
 5956 40b2 2A00      		sub.l %d3,%d4
 5957               		add.l %d4,%d4
 5958 40b4 5284      		add.l 64(%sp),%d4
 5959 40b6 4DEE 004E 		move.w #10,%a0
68K GAS  file.s 			page 116


 5960 40ba 6000 FEAE 		add.l %d4,%a0
 5961               		moveq #0,%d0
 5962               		move.b (%a0),%d0
 5963               		lsl.l #8,%d0
 5964 00a4 4720 4120 		or.b 1(%a0),%d0
 5964      4D20 4520 
 5964      2020 4F20 
 5964      5620 4520 
 5964      5200 
 5965               		move.w %d0,%a0
 5966 00b6 646F 4A6F 		move.l %d2,%a1
 5966      7973 7469 
 5966      636B 00
 5967               		move.l (%a1),-(%sp)
 5968 00c1 7570 6461 		pea -8000(%a0)
 5968      7465 5261 
 5968      6461 7200 
 5969               		jsr (%a4)
 5970 00cd 6472 6177 		addq.l #8,%sp
 5970      5465 7272 
 5970      6169 6E00 
 5971               		pea 4000.w
 5972 00d9 636C 6561 		move.l %d0,-(%sp)
 5972      7244 796E 
 5972      4F62 6A00 
 5973               		jsr (%a6)
 5974 00e5 6472 6177 		addq.l #8,%sp
 5974      4479 6E4F 
 5974      626A 00
 5975               		move.l %d0,%d7
 5976 00f0 4154 5441 		add.l %d6,%d7
 5976      434B 2057 
 5976      4156 4500 
 5977               		move.w #12,%a0
 5978 00fc 2043 4F4D 		add.l %d4,%a0
 5978      504C 4554 
 5978      4544 00
 5979               		moveq #0,%d0
 5980               		move.b (%a0),%d0
 5981               		lsl.l #8,%d0
 5982               		or.b 1(%a0),%d0
 5983               		move.w %d0,%a0
 5984 40be 4FEF FFF0 		move.l %a0,-(%sp)
 5985 40c2 48E7 3F3A 		move.l (%a3),%d0
 5986 40c6 41FA E4D4 		subq.l #5,%d0
 5987 40ca 4E90      		move.l %d0,-(%sp)
 5988 40cc 1038 FEE0 		jsr (%a4)
 5989 40d0 0200 0002 		addq.l #8,%sp
 5990 40d4 41FA 0000 		tst.l %d0
 5991 40d8 7201      		jge .L382
 5992 40da B290      		add.l #255,%d0
 5993 40dc 6600 0086 	.L382:
 5994 40e0 4A00      		asr.l #8,%d0
 5995 40e2 6608      		move.l (%a2),%d4
 5996 40e4 43FA 0000 		addq.l #5,%d4
 5997 40e8 5291      		add.l %d0,%d4
 5998 40ea 4290      		cmp.l %d6,%d7
68K GAS  file.s 			page 117


 5999               		jge .L383
 6000 40ec 4878 FFFF 		clr.l -(%sp)
 6001 40f0 41FA C812 		move.l %d7,-(%sp)
 6002 40f4 4E90      		pea (.LC16:w,%pc)
 6003 40f6 41FA C7CA 		pea 210.w
 6004 40fa 4E90      		clr.l -(%sp)
 6005 40fc 41FA E3D6 		move.l 88(%sp),%a0
 6006 4100 4E90      		jsr (%a0)
 6007 4102 588F      		lea (20,%sp),%sp
 6008 4104 49FA 0000 	.L383:
 6009 4108 45FA 0000 	#APP
 6010 410c 7203      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6011 410e B294      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6012 4110 6600 0296 	| 0 "" 2
 6013 4114 47FA 0000 	#NO_APP
 6014 4118 4A93      		move.b %d7,-270.w
 6015 411a 6D6A      	#APP
 6016 411c 41FA D64E 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6017 4120 4E90      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6018 4122 41FA E8DC 	| 0 "" 2
 6019 4126 4E90      	#NO_APP
 6020 4128 41FA DF88 		asr.w #8,%d7
 6021 412c 4E90      		move.b %d7,-272.w
 6022 412e 41FA DB78 	#APP
 6023 4132 4E90      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6024 4134 7001      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6025 4136 B092      	| 0 "" 2
 6026 4138 6636      	#NO_APP
 6027               		move.b %d4,-266.w
 6028 413a 0839 0002 		move.l %d5,%a1
 6028      FFFF FEE0 
 6028      67F6 
 6029 4144 11FC 0040 		tst.b 53(%a1)
 6029      FEC0 
 6030 414a 4292      		jeq .L384
 6031               	#APP
 6032 414c 41FA 0000 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6033 4150 5290      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6034 4152 41FA 0000 	| 0 "" 2
 6035 4156 5290      	#NO_APP
 6036 4158 5393      		move.b #4,-192.w
 6037               	#APP
 6038 415a 4CDF 5CFC 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6039 415e 4FEF 0010 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6040 4162 4E75      	| 0 "" 2
 6041               	#NO_APP
 6042 4164 4A00      		move.b #-7,-288.w
 6043 4166 6784      	#APP
 6044 4168 7001      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6045 416a 2080      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6046 416c 6000 FF7E 	| 0 "" 2
 6047               	#NO_APP
 6048               		move.b #-2,-288.w
 6049 4170 0839 0002 	#APP
 6049      FFFF FEE0 
 6049      67F6 
 6050 417a 11FC 0010 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
68K GAS  file.s 			page 118


 6050      FEC0 
 6051 4180 7201      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6052 4182 2481      	| 0 "" 2
 6053 4184 60C6      	#NO_APP
 6054               		move.b #-3,-288.w
 6055 4186 47FA 0000 	.L385:
 6056 418a 4A13      	#APP
 6057 418c 6D00 00EA 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6058               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6059 4190 0839 0002 	| 0 "" 2
 6059      FFFF FEE0 
 6059      67F6 0839 
 6059      0002 FFFF 
 6059      FEE0 67F6 
 6060 41a4 11FC 0006 	#NO_APP
 6060      FEE0 
 6061 41aa 7001      		move.b #1,-192.w
 6062 41ac B092      	.L381:
 6063 41ae 6600 00B0 		addq.l #1,%d3
 6064               		moveq #78,%d0
 6065 41b2 0839 0002 		add.l %d0,%d5
 6065      FFFF FEE0 
 6065      67F6 
 6066 41bc 11FC 0040 		jra .L379
 6066      FEC0 
 6067 41c2 4292      	.L384:
 6068               	#APP
 6069               	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6070 41c4 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6070      FFFF FEE0 
 6070      67F6 0839 
 6070      0002 FFFF 
 6070      FEE0 67F6 
 6071 41d8 11FC 0006 	| 0 "" 2
 6071      FEE0 
 6072 41de 41FA D1EC 	#NO_APP
 6073 41e2 4E90      		move.b #1,-192.w
 6074 41e4 7200      	#APP
 6075 41e6 123A 0000 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6076 41ea E149      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6077 41ec 4841      	| 0 "" 2
 6078 41ee 4241      	#NO_APP
 6079 41f0 7000      		move.b #-88,-288.w
 6080 41f2 103A 0000 		jra .L385
 6081 41f6 4840      	.L380:
 6082 41f8 4240      		move.l %d3,%d6
 6083 41fa 8280      		add.l %d3,%d6
 6084 41fc 7000      		add.l %d6,%d6
 6085 41fe 103A 0000 		add.l %d3,%d6
 6086 4202 E188      		lsl.l #3,%d6
 6087 4204 8081      		sub.l %d3,%d6
 6088 4206 7200      		add.l %d6,%d6
 6089 4208 123A 0000 		add.l 60(%sp),%d6
 6090 420c 8280      		move.w #10,%a0
 6091 420e 2F01      		add.l %d6,%a0
 6092 4210 7200      		moveq #0,%d0
 6093 4212 1213      		move.b (%a0),%d0
68K GAS  file.s 			page 119


 6094 4214 E149      		lsl.l #8,%d0
 6095 4216 4841      		or.b 1(%a0),%d0
 6096 4218 4241      		move.w %d0,%a0
 6097 421a 7000      		move.l 56(%sp),%a1
 6098 421c 103A 0000 		add.l (%a1),%a0
 6099 4220 4840      		move.l %d2,%a1
 6100 4222 4240      		move.l (%a1),-(%sp)
 6101 4224 8280      		pea -8000(%a0)
 6102 4226 7000      		jsr (%a4)
 6103 4228 103A 0000 		addq.l #8,%sp
 6104 422c E188      		pea 4000.w
 6105 422e 8081      		move.l %d0,-(%sp)
 6106 4230 7200      		jsr (%a6)
 6107 4232 123A 0000 		addq.l #8,%sp
 6108 4236 8280      		move.l %d0,%d4
 6109 4238 2F01      		move.l 48(%sp),%a0
 6110 423a 41FA F972 		add.l (%a0),%d4
 6111 423e 4E90      		move.w #12,%a0
 6112 4240 41FA 0000 		add.l %d6,%a0
 6113 4244 7038      		moveq #0,%d0
 6114 4246 2080      		move.b (%a0),%d0
 6115 4248 41FA 0000 		lsl.l #8,%d0
 6116 424c 7278      		or.b 1(%a0),%d0
 6117 424e 2081      		move.w %d0,%a1
 6118 4250 41FA 0000 		move.l %a1,-(%sp)
 6119 4254 4290      		move.l (%a3),%d0
 6120 4256 7002      		subq.l #5,%d0
 6121 4258 2880      		move.l %d0,-(%sp)
 6122 425a 508F      		jsr (%a4)
 6123 425c 6000 FEFC 		addq.l #8,%sp
 6124               		tst.l %d0
 6125               		jge .L386
 6126 4260 0839 0002 		add.l #255,%d0
 6126      FFFF FEE0 
 6126      67F6 
 6127 426a 11FC 0010 	.L386:
 6127      FEC0 
 6128 4270 7201      		asr.l #8,%d0
 6129 4272 2481      		move.l (%a2),%d1
 6130 4274 6000 FF4E 		addq.l #5,%d1
 6131               		add.l %d1,%d0
 6132               	#APP
 6133 4278 0839 0002 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6133      FFFF FEE0 
 6133      67F6 
 6134 4282 11FC 0042 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6134      FEE6 
 6135               	| 0 "" 2
 6136 4288 0839 0002 	#NO_APP
 6136      FFFF FEE0 
 6136      67F6 
 6137 4292 11FC 0004 		move.b %d4,-270.w
 6137      FF40 
 6138 4298 4878 0002 	#APP
 6139 429c 42A7      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6140 429e 487A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6141 42a2 4878 0080 	| 0 "" 2
68K GAS  file.s 			page 120


 6142 42a6 4878 0034 	#NO_APP
 6143 42aa 47FA C1FA 		asr.w #8,%d4
 6144 42ae 4E93      		move.b %d4,-272.w
 6145 42b0 4FEF 0014 	#APP
 6146 42b4 7201      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6147 42b6 B292      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6148 42b8 6600 00C0 	| 0 "" 2
 6149               	#NO_APP
 6150 42bc 0839 0002 		move.b %d0,-266.w
 6150      FFFF FEE0 
 6150      67F6 
 6151 42c6 11FC 0040 	#APP
 6151      FEC0 
 6152 42cc 4292      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6153               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6154 42ce 4878 0002 	| 0 "" 2
 6155 42d2 42A7      	#NO_APP
 6156 42d4 487A 0000 		move.b #-86,-288.w
 6157 42d8 4878 0080 	#APP
 6158 42dc 4878 0034 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6159 42e0 4E93      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6160 42e2 4FEF 0014 	| 0 "" 2
 6161 42e6 7064      	#NO_APP
 6162 42e8 4241      		move.b #-88,-288.w
 6163               	#APP
 6164               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6165 42ea 0641 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6165      0838 0001 
 6165      FEE0 66F4 
 6165      0641 0001 
 6165      0838 0001 
 6166 4312 5380      	| 0 "" 2
 6167 4314 66D4      	#NO_APP
 6168               		move.b #-84,-288.w
 6169 4316 0839 0002 		jra .L381
 6169      FFFF FEE0 
 6169      67F6 0839 
 6169      0002 FFFF 
 6169      FEE0 67F6 
 6171 4330 7201      		.align	2
 6172 4332 B292      		.globl	prep
 6174               	prep:
 6175 4336 0839 0002 		subq.l #4,%sp
 6175      FFFF FEE0 
 6175      67F6 
 6176 4340 11FC 0040 		move.l %a2,-(%sp)
 6176      FEC0 
 6177 4346 4292      		lea (_bss_sta:w,%pc),%a0
 6178               		lea (_bss_end:w,%pc),%a1
 6179               		move.l %a1,%d0
 6180 4348 0839 0002 		sub.l %a0,%d0
 6180      FFFF FEE0 
 6180      67F6 0839 
 6180      0002 FFFF 
 6180      FEE0 67F6 
 6181 435c 11FC 0006 		asr.l #2,%d0
 6181      FEE0 
68K GAS  file.s 			page 121


 6182               		move.l %d0,-(%sp)
 6183 4362 0839 0002 		clr.l -(%sp)
 6183      FFFF FEE0 
 6183      67F6 
 6184 436c 11FC 0001 		move.l %a0,-(%sp)
 6184      FF40 
 6185 4372 7205      		lea (memset:w,%pc),%a0
 6186 4374 2881      		jsr (%a0)
 6187 4376 6000 FDE2 		lea (initRandomSeedCache:w,%pc),%a0
 6188               		jsr (%a0)
 6189               		lea (initGraphics:w,%pc),%a0
 6190 437a 0839 0002 		jsr (%a0)
 6190      FFFF FEE0 
 6190      67F6 
 6191 4384 11FC 0010 		lea (12,%sp),%sp
 6191      FEC0 
 6192 438a 7001      		lea (NKClib_page:w,%pc),%a2
 6193 438c 2480      		moveq #1,%d0
 6194 438e 6000 FF3E 		cmp.l (%a2),%d0
 6195               		jne .L389
 6196               	#APP
 6197 4392 0839 0002 	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6197      FFFF FEE0 
 6197      67F6 
 6198 439c 11FC 0010 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6198      FEC0 
 6199 43a2 7001      	| 0 "" 2
 6200 43a4 2480      	#NO_APP
 6201 43a6 60A0      		move.b #64,-320.w
 6202               		clr.l (%a2)
 6203 43a8 47FA 0000 	.L390:
 6204 43ac 4293      		lea (gGameStats:w,%pc),%a0
 6205 43ae 487A 0000 		clr.b (%a0)
 6206 43b2 487A 0000 		clr.b 1(%a0)
 6207 43b6 41FA 0000 		clr.b 2(%a0)
 6208 43ba 2C08      		move.b #3,3(%a0)
 6209 43bc 4E90      		clr.b 4(%a0)
 6210 43be 43FA C58A 		clr.b 5(%a0)
 6211 43c2 2A09      		clr.b 6(%a0)
 6212 43c4 4E91      		move.b #1,7(%a0)
 6213 43c6 41FA 0000 		clr.b 8(%a0)
 6214 43ca 2808      		clr.b 9(%a0)
 6215 43cc 2080      		clr.b 10(%a0)
 6216 43ce 4DFA 0000 		clr.b 11(%a0)
 6217 43d2 2013      		clr.b 12(%a0)
 6218 43d4 D080      		clr.b 13(%a0)
 6219 43d6 D080      		clr.b 14(%a0)
 6220 43d8 43FA 0000 		clr.b 15(%a0)
 6221 43dc 2D91 0800 		clr.b 16(%a0)
 6222 43e0 4291      		clr.b 17(%a0)
 6223 43e2 41FA D388 		clr.b 18(%a0)
 6224 43e6 2F49 0038 		clr.b 19(%a0)
 6225 43ea 4E90      		move.b #1,20(%a0)
 6226 43ec 41FA E688 		lea (text_score:w,%pc),%a0
 6227 43f0 4E90      		move.b #48,(%a0)
 6228 43f2 41FA EFEA 		move.b #48,1(%a0)
 6229 43f6 4E90      		move.b #48,2(%a0)
68K GAS  file.s 			page 122


 6230 43f8 7001      		move.b #48,3(%a0)
 6231 43fa 2680      		clr.b 4(%a0)
 6232 43fc 487A 0000 		lea (gTick:w,%pc),%a0
 6233 4400 487A 0000 		clr.l (%a0)
 6234 4404 2046      		lea (gFrame:w,%pc),%a0
 6235 4406 4E90      		moveq #1,%d0
 6236 4408 2245      		move.l %d0,(%a0)
 6237 440a 4E91      		lea (initObj:w,%pc),%a0
 6238 440c 2044      		jsr (%a0)
 6239 440e 2140 0004 	#APP
 6240 4412 2013      	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6241 4414 D080      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6242 4416 D080      	| 0 "" 2
 6243 4418 42B6 0800 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6244 441c 43FA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6245 4420 2609      	| 0 "" 2
 6246 4422 7001      	#NO_APP
 6247 4424 2280      		move.b #6,-288.w
 6248               		moveq #1,%d0
 6249 4426 0839 0002 		cmp.l (%a2),%d0
 6249      FFFF FEE0 
 6249      67F6 
 6250 4430 11FC 0001 		jne .L391
 6250      FEE0 
 6251 4436 41FA 0000 	#APP
 6252 443a 2012      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6253 443c D080      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6254 443e D080      	| 0 "" 2
 6255 4440 2E08      	#NO_APP
 6256 4442 2040      		move.b #64,-320.w
 6257 4444 2F30 7800 		clr.l (%a2)
 6258 4448 43FA F6C0 	.L392:
 6259 444c 2409      	#APP
 6260 444e 4E91      	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6261               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6262 4450 0839 0002 	| 0 "" 2
 6262      FFFF FEE0 
 6262      67F6 
 6263 445a 11FC 0000 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6263      FEE0 
 6264 4460 41FA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6265 4464 2F48 003C 	| 0 "" 2
 6266 4468 2F10      	#NO_APP
 6267 446a 2242      		move.b #6,-288.w
 6268 446c 4E91      		moveq #1,%d0
 6269 446e 2412      		cmp.l (%a2),%d0
 6270 4470 2002      		jne .L393
 6271 4472 D082      	#APP
 6272 4474 D080      	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6273 4476 2040      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6274 4478 226F 0040 	| 0 "" 2
 6275 447c 2191 7800 	#NO_APP
 6276 4480 2043      		move.b #64,-320.w
 6277 4482 4290      		clr.l (%a2)
 6278 4484 7002      	.L394:
 6279 4486 2680      		lea (drawStaticGraphics:w,%pc),%a0
 6280 4488 487A 0000 		jsr (%a0)
68K GAS  file.s 			page 123


 6281 448c 487A 0000 		clr.w %d0
 6282 4490 2046      	#APP
 6283 4492 4E90      	| 726 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6284 4494 4FEF 0020 		1:addi #1, %d0
 6285 4498 2245      		btst.b #1, 0xFFFFFEE0
 6286 449a 4E91      		bne.s 1b
 6287 449c 2044      		2:addi #1, %d0
 6288 449e 2140 0008 		btst.b #1, 0xFFFFFEE0
 6289 44a2 2013      		beq.s 2b
 6290 44a4 D080      		3:addi #1, %d0
 6291 44a6 D080      		btst.b #1, 0xFFFFFEE0
 6292 44a8 222F 0030 		bne.s 3b
 6293 44ac 2241      		movel %d0, 4(%sp)
 6294 44ae 2D91 0800 		
 6295 44b2 4291      	| 0 "" 2
 6296 44b4 41FA DBFC 	#NO_APP
 6297 44b8 2608      		lea (gXPosPlayer:w,%pc),%a0
 6298 44ba 4E90      		moveq #56,%d0
 6299 44bc 7003      		move.l %d0,(%a0)
 6300 44be 2680      		lea (gYPosPlayer:w,%pc),%a0
 6301 44c0 487A 0000 		moveq #120,%d0
 6302 44c4 487A 0000 		move.l %d0,(%a0)
 6303 44c8 2046      		lea (gDirection:w,%pc),%a0
 6304 44ca 4E90      		clr.l (%a0)
 6305 44cc 2245      		move.l (%sp)+,%a2
 6306 44ce 4E91      		addq.l #4,%sp
 6307 44d0 2044      		rts
 6308 44d2 2140 000C 	.L389:
 6309 44d6 2013      	#APP
 6310 44d8 D080      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6311 44da D080      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6312 44dc 42B6 0800 	| 0 "" 2
 6313 44e0 41FA D7C6 	#NO_APP
 6314 44e4 4E90      		move.b #16,-320.w
 6315 44e6 7004      		moveq #1,%d0
 6316 44e8 2680      		move.l %d0,(%a2)
 6317 44ea 487A 0000 		jra .L390
 6318 44ee 487A 0000 	.L391:
 6319 44f2 2046      	#APP
 6320 44f4 4E90      	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6321 44f6 2245      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6322 44f8 4E91      	| 0 "" 2
 6323 44fa 2044      	#NO_APP
 6324 44fc 2140 0010 		move.b #16,-320.w
 6325 4500 2013      		moveq #1,%d0
 6326 4502 D080      		move.l %d0,(%a2)
 6327 4504 D080      		jra .L392
 6328 4506 42B6 0800 	.L393:
 6329 450a 7200      	#APP
 6330 450c 123A 0000 	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6331 4510 E149      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6332 4512 4841      	| 0 "" 2
 6333 4514 4241      	#NO_APP
 6334 4516 7000      		move.b #16,-320.w
 6335 4518 103A 0000 		moveq #1,%d0
 6336 451c 4840      		move.l %d0,(%a2)
 6337 451e 4240      		jra .L394
68K GAS  file.s 			page 124


 6339 4522 7000      		.align	2
 6340 4524 103A 0000 		.globl	prep2
 6342 452a 8081      	prep2:
 6343 452c 7200      		lea (_bss_sta:w,%pc),%a0
 6344 452e 123A 0000 		lea (_bss_end:w,%pc),%a1
 6345 4532 8081      		move.l %a1,%d0
 6346 4534 4FEF 0010 		sub.l %a0,%d0
 6347 4538 2643      		asr.l #2,%d0
 6348 453a 41FA 0000 		move.l %d0,-(%sp)
 6349 453e B090      		clr.l -(%sp)
 6350 4540 6E00 0294 		move.l %a0,-(%sp)
 6351 4544 41FA 0000 		lea (memset:w,%pc),%a0
 6352 4548 4DF0 2806 		jsr (%a0)
 6353 454c 7200      		lea (initObj:w,%pc),%a0
 6354 454e 2608      		jsr (%a0)
 6355               		lea (initGraphics:w,%pc),%a0
 6356 4550 422E 0002 		jsr (%a0)
 6357 4554 1CBC 0001 	#APP
 6358 4558 4A82      	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6359 455a 57C0      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6360 455c 4880      	| 0 "" 2
 6361 455e 3800      	#NO_APP
 6362 4560 48C4      		move.b #17,-282.w
 6363 4562 2001      		lea (12,%sp),%sp
 6364 4564 D081      		rts
 6366 4568 D081      		.section	.rodata.str1.1
 6367 456a E788      	.LC17:
 6368 456c 9081      		.string	"D E F E N D E R"
 6369 456e 2040      		.text
 6370 4570 D1C0      		.align	2
 6371 4572 2003      		.globl	showSplashScreen
 6373 4576 11BC 0001 	showSplashScreen:
 6373      0806 
 6374 457c 5281      		pea 2.w
 6375 457e 4DEE 004E 		clr.l -(%sp)
 6376 4582 0C81 0000 		pea (.LC17:w,%pc)
 6376      0096 
 6377 4588 66C6      		pea 128.w
 6378 458a 4E93      		pea 176.w
 6379 458c 5382      		lea (DebugPrintPos:w,%pc),%a0
 6380 458e 6600 026E 		jsr (%a0)
 6381               		lea (getRandom:w,%pc),%a0
 6382 4592 0839 0002 		jsr (%a0)
 6382      FFFF FEE0 
 6382      67F6 
 6383 459c 11FC 0040 		lea (20,%sp),%sp
 6383      FEC0 
 6384 45a2 4292      		lea (waitForJoystickOrKeyboardFire:w,%pc),%a1
 6385               		jmp (%a1)
 6387               		.align	2
 6388 45a6 0839 0002 		.globl	iterate2
 6388      FFFF FEE0 
 6388      67F6 
 6390               	iterate2:
 6391 45b6 0839 0002 		lea (getRandom:w,%pc),%a1
 6391      FFFF FEE0 
 6391      67F6 
68K GAS  file.s 			page 125


 6392 45c0 11FC 0042 		jmp (%a1)
 6392      FEE6 
 6394 45c8 7200      		.align	2
 6395 45ca 123A 0000 		.globl	drawTerrain
 6397 45d0 4841      	drawTerrain:
 6398 45d2 4241      		movem.l #14394,-(%sp)
 6399 45d4 7000      		move.l 32(%sp),%d3
 6400 45d6 103A 0000 		move.l %d3,-(%sp)
 6401 45da 4840      		lea (getTerrainY:w,%pc),%a0
 6402 45dc 4240      		jsr (%a0)
 6403 45de 8280      		addq.l #4,%sp
 6404 45e0 7000      		asr.l #1,%d0
 6405 45e2 103A 0000 		lea (gTerrainOffsetY:w,%pc),%a3
 6406 45e6 E188      		add.w (%a3),%d0
 6407 45e8 8081      	#APP
 6408 45ea 7200      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6409 45ec 123A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6410 45f0 8280      	| 0 "" 2
 6411 45f2 2F01      	#NO_APP
 6412 45f4 487A 0000 		move.b #0,-270.w
 6413 45f8 4878 0087 	#APP
 6414 45fc 4878 006E 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6415 4600 47FA BEA4 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6416 4604 4E93      	| 0 "" 2
 6417 4606 4878 0002 	#NO_APP
 6418 460a 42A7      		move.b #0,-272.w
 6419 460c 487A 0000 	#APP
 6420 4610 4878 0064 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6421 4614 4878 006E 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6422 4618 4E93      	| 0 "" 2
 6423 461a 4FEF 0028 	#NO_APP
 6424 461e 7001      		move.b %d0,-266.w
 6425 4620 B092      		moveq #63,%d2
 6426 4622 6600 01F2 		and.l %d3,%d2
 6427               		moveq #64,%d0
 6428 4626 0839 0002 		sub.w %d2,%d0
 6428      FFFF FEE0 
 6428      67F6 
 6429 4630 11FC 0040 		move.w %d0,%d2
 6429      FEC0 
 6430 4636 4292      		lea (gArray:w,%pc),%a6
 6431               		lea (__modsi3:w,%pc),%a0
 6432 4638 704B      		move.l %a0,%d4
 6433 463a 4241      		lea (GDP_DRAWTO:w,%pc),%a4
 6434               	.L399:
 6435               		move.w %d2,%a2
 6436 463c 0641 0001 		pea 500.w
 6436      0838 0001 
 6436      FEE0 66F4 
 6436      0641 0001 
 6436      0838 0001 
 6437 4664 5380      		pea (%a2,%d3.l)
 6438 4666 66D4      		move.l %d4,%a0
 6439 4668 7001      		jsr (%a0)
 6440 466a B092      		addq.l #8,%sp
 6441 466c 6600 01C0 		lsl.l #2,%d0
 6442               		move.l (%a6,%d0.l),%d0
68K GAS  file.s 			page 126


 6443 4670 0839 0002 		asr.w #1,%d0
 6443      FFFF FEE0 
 6443      67F6 
 6444 467a 11FC 0040 		move.w (%a3),%a0
 6444      FEC0 
 6445 4680 4292      		pea (%a0,%d0.w)
 6446               		move.l %a2,-(%sp)
 6447               		jsr (%a4)
 6448 4682 0839 0002 		add.w #64,%d2
 6448      FFFF FEE0 
 6448      67F6 
 6449 468c 11FC 0001 		addq.l #8,%sp
 6449      FEE0 
 6450 4692 7064      		cmp.w #575,%d2
 6451               		jle .L399
 6452               	#APP
 6453 4694 0839 0002 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6453      FFFF FEE0 
 6453      67F6 
 6454 469e 11FC 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6454      FEF2 
 6455               	| 0 "" 2
 6456 46a4 0839 0002 	#NO_APP
 6456      FFFF FEE0 
 6456      67F6 
 6457 46ae 11FC 0000 		move.b #1,-192.w
 6457      FEF0 
 6458               		movem.l (%sp)+,#23580
 6459 46b4 0839 0002 		rts
 6459      FFFF FEE0 
 6459      67F6 
 6461               		.align	2
 6462 46c2 0839 0002 		.globl	initLevel
 6462      FFFF FEE0 
 6462      67F6 
 6464               	initLevel:
 6465 46d2 0839 0002 		movem.l #15418,-(%sp)
 6465      FFFF FEE0 
 6465      67F6 
 6466 46dc 11FC 0010 		pea (SPRITE_SPACESHIP_RIGHT:w,%pc)
 6466      FEE0 
 6467               		clr.l -(%sp)
 6468 46e2 0839 0002 		pea 1.w
 6468      FFFF FEE0 
 6468      67F6 
 6469 46ec 11FC FFFF 		lea (gYPosPlayer:w,%pc),%a4
 6469      FEEA 
 6470               		move.w 2(%a4),%a0
 6471 46f2 0839 0002 		move.l %a0,-(%sp)
 6471      FFFF FEE0 
 6471      67F6 
 6472 46fc 11FC 0010 		lea (gXPosPlayer:w,%pc),%a3
 6472      FEE0 
 6473 4702 5200      		move.w 2(%a3),%a1
 6474 4704 0C00 FFA7 		move.l %a1,-(%sp)
 6475 4708 668A      		pea 1.w
 6476               		lea (addDynObj:w,%pc),%a2
68K GAS  file.s 			page 127


 6477 470a 0839 0002 		jsr (%a2)
 6477      FFFF FEE0 
 6477      67F6 
 6478 4714 11FC 0000 		move.l %d0,%a0
 6478      FEE0 
 6479               		lea (gPlayer:w,%pc),%a1
 6480 471a 0839 0002 		move.l %d0,(%a1)
 6480      FFFF FEE0 
 6480      67F6 
 6481 4724 11FC 0011 		lea (SPRITE_SPACESHIP_RIGHT:w,%pc),%a1
 6481      FEE6 
 6482 472a 47FA 0000 		move.l %a1,%d0
 6483 472e 7400      		move.l %a1,%d1
 6484 4730 143A 0000 		clr.w %d1
 6485 4734 E14A      		swap %d1
 6486 4736 4842      		lsr.w #8,%d1
 6487 4738 4242      		move.b %d1,29(%a0)
 6488 473a 7000      		move.l %a1,%d1
 6489 473c 103A 0000 		clr.w %d1
 6490 4740 4840      		swap %d1
 6491 4742 4240      		move.b %d1,30(%a0)
 6492 4744 8082      		move.l %a1,%d1
 6493 4746 7400      		lsr.l #8,%d1
 6494 4748 143A 0000 		move.b %d1,31(%a0)
 6495 474c E18A      		move.b %d0,32(%a0)
 6496 474e 8082      		lea (SPRITE_SPACESHIP_LEFT:w,%pc),%a1
 6497 4750 7400      		move.l %a1,%d0
 6498 4752 143A 0000 		move.l %a1,%d1
 6499 4756 8480      		clr.w %d1
 6500 4758 5282      		swap %d1
 6501 475a 2002      		lsr.w #8,%d1
 6502 475c 4240      		move.b %d1,33(%a0)
 6503 475e 4840      		move.l %a1,%d1
 6504 4760 E048      		clr.w %d1
 6505 4762 1740 0004 		swap %d1
 6506 4766 2002      		move.b %d1,34(%a0)
 6507 4768 4240      		move.l %a1,%d1
 6508 476a 4840      		lsr.l #8,%d1
 6509 476c 1740 0005 		move.b %d1,35(%a0)
 6510 4770 2002      		move.b %d0,36(%a0)
 6511 4772 E088      		clr.b 28(%a0)
 6512 4774 1740 0006 		pea (SPRITE_THRUST_RIGHT:w,%pc)
 6513 4778 1742 0007 		clr.l -(%sp)
 6514 477c 177C 0001 		pea 1.w
 6514      0014 
 6515 4782 41FA CC48 		move.w 2(%a4),%d0
 6516 4786 4E90      		add.w #-20,%d0
 6517 4788 2F02      		move.w %d0,%a0
 6518 478a 7200      		move.l %a0,-(%sp)
 6519 478c 1213      		move.w 2(%a3),%a1
 6520 478e E149      		move.l %a1,-(%sp)
 6521 4790 4841      		pea 2.w
 6522 4792 4241      		jsr (%a2)
 6523 4794 7000      		move.l %d0,%a0
 6524 4796 103A 0000 		lea (gPlayerThrustRight:w,%pc),%a1
 6525 479a 4840      		move.l %d0,(%a1)
 6526 479c 4240      		lea (SPRITE_THRUST_RIGHT:w,%pc),%a1
68K GAS  file.s 			page 128


 6527 479e 8280      		move.l %a1,%d0
 6528 47a0 7000      		move.l %a1,%d1
 6529 47a2 103A 0000 		clr.w %d1
 6530 47a6 E188      		swap %d1
 6531 47a8 8081      		lsr.w #8,%d1
 6532 47aa 7200      		move.b %d1,29(%a0)
 6533 47ac 123A 0000 		move.l %a1,%d1
 6534 47b0 8280      		clr.w %d1
 6535 47b2 2F01      		swap %d1
 6536 47b4 41FA F3F8 		move.b %d1,30(%a0)
 6537 47b8 4E90      		move.l %a1,%d1
 6538 47ba 41FA 0000 		lsr.l #8,%d1
 6539 47be 7038      		move.b %d1,31(%a0)
 6540 47c0 2080      		move.b %d0,32(%a0)
 6541 47c2 41FA 0000 		lea (emptyList:w,%pc),%a1
 6542 47c6 7278      		move.l %a1,%d2
 6543 47c8 2081      		move.l %a1,%d5
 6544 47ca 41FA 0000 		clr.w %d5
 6545 47ce 4290      		swap %d5
 6546 47d0 7002      		lsr.w #8,%d5
 6547 47d2 2880      		move.b %d5,33(%a0)
 6548 47d4 508F      		move.l %a1,%d4
 6549               		clr.w %d4
 6550 47d6 7201      		swap %d4
 6551 47d8 B292      		moveq #0,%d0
 6552 47da 666A      		not.b %d0
 6553               		and.l %d0,%d4
 6554 47dc 0839 0002 		move.b %d4,34(%a0)
 6554      FFFF FEE0 
 6554      67F6 
 6555 47e6 11FC 0040 		move.l %a1,%d3
 6555      FEC0 
 6556 47ec 4292      		lsr.l #8,%d3
 6557               		and.l %d0,%d3
 6558 47ee 41FA 0000 		move.b %d3,35(%a0)
 6559 47f2 5290      		and.l %d0,%d2
 6560 47f4 41FA 0000 		move.b %d2,36(%a0)
 6561 47f8 5290      		clr.b 1(%a0)
 6562 47fa 6000 F95E 		clr.b 2(%a0)
 6563               		clr.b 3(%a0)
 6564               		move.b #2,4(%a0)
 6565 47fe 0839 0002 		lea (48,%sp),%sp
 6565      FFFF FEE0 
 6565      67F6 
 6566 4808 11FC 0010 		pea (SPRITE_THRUST_LEFT:w,%pc)
 6566      FEC0 
 6567 480e 7201      		clr.l -(%sp)
 6568 4810 2481      		pea 1.w
 6569 4812 6000 FD90 		move.l (%a4),%d0
 6570               		add.w #-20,%d0
 6571               		move.w %d0,%a0
 6572 4816 0839 0002 		move.l %a0,-(%sp)
 6572      FFFF FEE0 
 6572      67F6 
 6573 4820 11FC 0010 		move.l (%a3),%d0
 6573      FEC0 
 6574 4826 7201      		move.w %d0,%a1
68K GAS  file.s 			page 129


 6575 4828 2481      		move.l %a1,-(%sp)
 6576 482a 6000 FE0C 		pea 2.w
 6577               		jsr (%a2)
 6578               		move.l %d0,%a0
 6579 482e 0839 0002 		lea (gPlayerThrustLeft:w,%pc),%a1
 6579      FFFF FEE0 
 6579      67F6 
 6580 4838 11FC 0010 		move.l %d0,(%a1)
 6580      FEC0 
 6581 483e 7201      		lea (SPRITE_THRUST_LEFT:w,%pc),%a1
 6582 4840 2481      		move.l %a1,%d0
 6583 4842 6000 FE3E 		move.l %a1,%d1
 6584               		clr.w %d1
 6585               		swap %d1
 6586 4846 0839 0002 		lsr.w #8,%d1
 6586      FFFF FEE0 
 6586      67F6 
 6587 4850 11FC 0010 		move.b %d1,29(%a0)
 6587      FEC0 
 6588 4856 7001      		move.l %a1,%d1
 6589 4858 2480      		clr.w %d1
 6590 485a 6092      		swap %d1
 6591               		move.b %d1,30(%a0)
 6592               		move.l %a1,%d1
 6593               		lsr.l #8,%d1
 6594               		move.b %d1,31(%a0)
 6595               		move.b %d0,32(%a0)
 6596 485c 48E7 0038 		move.b %d5,33(%a0)
 6597               		move.b %d4,34(%a0)
 6598 4860 0839 0002 		move.b %d3,35(%a0)
 6598      FFFF FEE0 
 6598      67F6 
 6599 486a 11FC 0011 		move.b %d2,36(%a0)
 6599      FEE6 
 6600 4870 41FA F058 		clr.b 1(%a0)
 6601 4874 4E90      		clr.b 2(%a0)
 6602 4876 4878 0001 		clr.b 3(%a0)
 6603 487a 4878 0003 		move.b #1,4(%a0)
 6604 487e 41FA F32E 		lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
 6605 4882 4E90      		clr.l (%a0)
 6606 4884 508F      		lea (gLastAbductionFrame:w,%pc),%a0
 6607 4886 45FA 0000 		move.l #-999,(%a0)
 6608 488a 47FA 0000 		lea (gGameStats:w,%pc),%a0
 6609 488e 49FA F82E 		moveq #0,%d2
 6610               		move.b (gGameStats+4:w,%pc),%d2
 6611 4892 7005      		lsl.w #8,%d2
 6612 4894 B092      		swap %d2
 6613 4896 6606      		clr.w %d2
 6614 4898 4CDF 1C00 		moveq #0,%d0
 6615 489c 4E75      		move.b (gGameStats+5:w,%pc),%d0
 6616               		swap %d0
 6617 489e 4293      		clr.w %d0
 6618 48a0 4E94      		or.l %d0,%d2
 6619 48a2 60EE      		moveq #0,%d0
 6620               		move.b (gGameStats+6:w,%pc),%d0
 6621               		lsl.l #8,%d0
 6622               		or.l %d2,%d0
68K GAS  file.s 			page 130


 6623               		moveq #0,%d2
 6624               		move.b (gGameStats+7:w,%pc),%d2
 6625               		or.l %d0,%d2
 6626               		add.l %d2,%d2
 6627 0000 0000 0005 		move.l %d2,%d3
 6628               		addq.l #5,%d3
 6629               		move.l %d3,%d0
 6630               		clr.w %d0
 6631               		swap %d0
 6632               		lsr.w #8,%d0
 6633               		move.b %d0,16(%a0)
 6634 0000 0000 0000 		move.l %d3,%d0
 6635               		clr.w %d0
 6636               		swap %d0
 6637               		move.b %d0,17(%a0)
 6638               		move.l %d3,%d0
 6639               		lsr.l #8,%d0
 6640 0004 0000 0000 		move.b %d0,18(%a0)
 6641               		move.b %d3,19(%a0)
 6642               		lea (24,%sp),%sp
 6643               		moveq #0,%d4
 6644               		move.l %a0,%a4
 6645               		lea (getRandom:w,%pc),%a3
 6646               	.L402:
 6647 0004 0000 0001 		cmp.l %d3,%d4
 6648               		jlt .L403
 6649               		addq.l #6,%d2
 6650               		move.l %d2,%d1
 6651               		clr.w %d1
 6652               		swap %d1
 6653 0008 0000 0001 		lsr.w #8,%d1
 6654               		move.b %d1,16(%a4)
 6655               		move.l %d2,%d1
 6656               		clr.w %d1
 6657               		swap %d1
 6658               		move.b %d1,17(%a4)
 6659 000c 0000 0001 		move.l %d2,%d1
 6660               		lsr.l #8,%d1
 6661               		move.b %d1,18(%a4)
 6662               		move.b %d2,19(%a4)
 6663               		pea (SPRITE_ENEMYSHIP_FINAL:w,%pc)
 6664               		clr.l -(%sp)
 6665 0010 0000 0001 		clr.l -(%sp)
 6666               		pea 120.w
 6667               		pea 9924.w
 6668               		pea 4.w
 6669               		jsr (%a2)
 6670               		move.l %d0,%a0
 6671               		move.b #7,18(%a0)
 6672 0008 0000 0000 		move.b #1,20(%a0)
 6673               		move.b #-6,5(%a0)
 6674               		lea (24,%sp),%sp
 6675               		moveq #50,%d3
 6676               		lea (getTerrainY:w,%pc),%a6
 6677               		lea (gTerrainOffsetY:w,%pc),%a4
 6678               	.L404:
 6679 0014 FFFF FFFF 		jsr (%a3)
68K GAS  file.s 			page 131


 6680               		move.l %d0,%d2
 6681               		add.l %d0,%d2
 6682               		add.l %d2,%d2
 6683               		add.l %d0,%d2
 6684               		add.l %d2,%d2
 6685               		add.l %d2,%d2
 6686               		sub.l %d0,%d2
 6687 0018 FA        		add.l %d2,%d2
 6688 0019 F8        		add.l #8100,%d2
 6689 001a FC        		move.l %d2,-(%sp)
 6690 001b FC        		jsr (%a6)
 6691 001c FE        		addq.l #4,%sp
 6692 001d FA        		pea (SPRITE_PEOPLE:w,%pc)
 6693 001e 00        		clr.l -(%sp)
 6694 001f 0000 00   		clr.l -(%sp)
 6695               		move.w (%a4),%d1
 6696               		add.w #-10,%d1
 6697               		asr.l #1,%d0
 6698               		add.w %d0,%d1
 6699 0022 81        		move.w %d1,%a1
 6700 0023 03        		move.l %a1,-(%sp)
 6701 0024 D2        		move.w %d2,%a0
 6702 0025 D2        		move.l %a0,-(%sp)
 6703 0026 02        		pea 6.w
 6704 0027 A8        		jsr (%a2)
 6705 0028 AD        		move.l %d0,%a0
 6706 0029 A8        		move.l %d3,%d0
 6707 002a AD        		clr.w %d0
 6708 002b A8        		swap %d0
 6709 002c AD        		lsr.w #8,%d0
 6710 002d A8        		move.b %d0,1(%a0)
 6711 002e AD        		move.l %d3,%d0
 6712 002f A8        		clr.w %d0
 6713 0030 AE        		swap %d0
 6714 0031 AF        		move.b %d0,2(%a0)
 6715 0032 AE        		move.l %d3,%d0
 6716 0033 AF        		lsr.l #8,%d0
 6717 0034 AE        		move.b %d0,3(%a0)
 6718 0035 AF        		move.b %d3,4(%a0)
 6719 0036 AE        		addq.l #1,%d3
 6720 0037 AF        		lea (24,%sp),%sp
 6721 0038 AE        		moveq #60,%d0
 6722 0039 AB        		cmp.l %d3,%d0
 6723 003a AE        		jne .L404
 6724 003b AB        		lea (drawStaticGraphics:w,%pc),%a1
 6725 003c AE        		movem.l (%sp)+,#23612
 6726 003d AB        		jmp (%a1)
 6727 003e AE        	.L403:
 6728 003f AB        		jsr (%a3)
 6729 0040 AE        		pea (SPRITE_ENEMYSHIP_FINAL:w,%pc)
 6730 0041 A8        		clr.l -(%sp)
 6731 0042 A9        		clr.l -(%sp)
 6732 0043 A8        		pea 98.w
 6733 0044 A9        		muls.w #38,%d0
 6734 0045 A8        		add.w #8000,%d0
 6735 0046 A9        		move.w %d0,%a0
 6736 0047 A8        		move.l %a0,-(%sp)
68K GAS  file.s 			page 132


 6737 0048 80        		pea 4.w
 6738 0049 00        		jsr (%a2)
 6739 004a 0000 0000 		move.l %d0,%a0
 6739      0000 0000 
 6739      0000 0000 
 6739      0000 0000 
 6739      0000 0000 
 6740               		move.b #7,18(%a0)
 6741               		move.b #1,20(%a0)
 6742               		move.b #-6,5(%a0)
 6743               		addq.l #1,%d4
 6744 005e 81        		lea (24,%sp),%sp
 6745 005f 03        		jra .L402
 6747 0061 FE        		.align	2
 6748 0062 FE        		.globl	doAbduction
 6750 0064 FA        	doAbduction:
 6751 0065 FA        		subq.l #4,%sp
 6752 0066 F8        		movem.l #16186,-(%sp)
 6753 0067 F8        		lea (gTick:w,%pc),%a0
 6754 0068 F8        		moveq #49,%d0
 6755 0069 F8        		cmp.l (%a0),%d0
 6756 006a A8        		jge .L406
 6757 006b FC        		lea (gNoOfEnemiesOnAbduction:w,%pc),%a2
 6758 006c FC        		lea (gMaxEnemiesOnAbduction:w,%pc),%a0
 6759 006d AE        		move.l (%a2),%a1
 6760 006e FE        		cmp.l (%a0),%a1
 6761 006f FE        		jge .L406
 6762 0070 FE        		lea (gLastAbductionFrame:w,%pc),%a0
 6763 0071 FE        		move.l (%a0),%d0
 6764 0072 80        		add.l (gNoOfAbductionFramePause:w,%pc),%d0
 6765 0073 00        		lea (gFrame:w,%pc),%a0
 6766 0074 0000 0000 		cmp.l (%a0),%d0
 6766      0000 0000 
 6766      0000 0000 
 6766      0000 0000 
 6766      0000 0000 
 6767               		jge .L406
 6768               		lea (gNoOfDynObj:w,%pc),%a6
 6769               		move.l (%a6),%d2
 6770               		lea (getRandom:w,%pc),%a0
 6771 009a 81        		jsr (%a0)
 6772 009b 02        		move.l %d0,-(%sp)
 6773 009c FA        		move.l %d2,-(%sp)
 6774 009d FA        		lea (__mulsi3:w,%pc),%a0
 6775 009e F8        		jsr (%a0)
 6776 009f F8        		addq.l #8,%sp
 6777 00a0 F8        		lea (__divsi3:w,%pc),%a4
 6778 00a1 F8        		pea 100.w
 6779 00a2 FC        		move.l %d0,-(%sp)
 6780 00a3 FC        		jsr (%a4)
 6781 00a4 FE        		addq.l #8,%sp
 6782 00a5 FE        		move.l %d0,%d3
 6783 00a6 FE        		move.l %d0,%d2
 6784 00a7 FE        		add.l %d0,%d2
 6785 00a8 FC        		move.l %d2,%a0
 6786 00a9 FC        		add.l %d2,%a0
 6787 00aa F8        		move.l %a0,%d0
68K GAS  file.s 			page 133


 6788 00ab F8        		add.l %d3,%d0
 6789 00ac F8        		lsl.l #3,%d0
 6790 00ad F8        		move.l %d0,%a0
 6791 00ae FA        		sub.l %d3,%a0
 6792 00af FA        		add.l %a0,%a0
 6793 00b0 FE        		lea (listDynDefender:w,%pc),%a3
 6794 00b1 FE        		cmp.b #4,(%a0,%a3.l)
 6795 00b2 FE        		jne .L406
 6796 00b3 FE        		lea (%a3,%a0.l),%a0
 6797 00b4 FA        		tst.b 53(%a0)
 6798 00b5 FA        		jne .L406
 6799 00b6 FE        		move.l (%a6),%d6
 6800 00b7 FE        		move.l %a3,%a6
 6801 00b8 FE        		moveq #0,%d4
 6802 00b9 FE        		moveq #-1,%d1
 6803 00ba FC        		move.l #999999,%d5
 6804 00bb FC        		lea (10,%a0),%a0
 6805 00bc F8        	.L410:
 6806 00bd F8        		cmp.l %d6,%d4
 6807 00be F8        		jlt .L413
 6808 00bf F8        		move.l %d2,%d0
 6809 00c0 FC        		add.l %d2,%d0
 6810 00c1 FC        		add.l %d3,%d0
 6811 00c2 FE        		lsl.l #3,%d0
 6812 00c3 FE        		move.l %d0,%a1
 6813 00c4 FE        		sub.l %d3,%a1
 6814 00c5 FE        		add.l %a1,%a1
 6815 00c6 FA        		lea (%a3,%a1.l),%a1
 6816 00c7 FA        		lea (74,%a1),%a0
 6817 00c8 80        		move.l %d1,%d0
 6818 00c9 00        		add.l %d1,%d0
 6819 00ca 0000 0000 		add.l %d0,%d0
 6819      0000 0000 
 6819      0000 0000 
 6820               		add.l %d1,%d0
 6821               		lsl.l #3,%d0
 6822               		sub.l %d1,%d0
 6823               		add.l %d0,%d0
 6824 00d6 FC        		add.l %a3,%d0
 6825 00d7 A8        		move.l %d0,%d4
 6826 00d8 FA        		clr.w %d4
 6827 00d9 FA        		swap %d4
 6828 00da F8        		lsr.w #8,%d4
 6829 00db A8        		move.b %d4,(%a0)
 6830 00dc AC        		move.l %d0,%d4
 6831 00dd D0        		clr.w %d4
 6832 00de AF        		swap %d4
 6833 00df AE        		move.b %d4,75(%a1)
 6834 00e0 F8        		move.l %d0,%d4
 6835 00e1 AF        		lsr.l #8,%d4
 6836 00e2 FE        		move.b %d4,76(%a1)
 6837 00e3 D6        		move.b %d0,77(%a1)
 6838 00e4 AC        		move.w #10,%a0
 6839 00e5 F8        		add.l %d0,%a0
 6840 00e6 AF        		moveq #0,%d0
 6841 00e7 AE        		move.b (%a0),%d0
 6842 00e8 A8        		lsl.l #8,%d0
68K GAS  file.s 			page 134


 6843 00e9 AD        		or.b 1(%a0),%d0
 6844 00ea A8        		lea (54,%a1),%a6
 6845 00eb AD        		move.w %d0,%a0
 6846 00ec A8        		lsr.l #8,%d0
 6847 00ed 03        		move.b %d0,(%a6)
 6848 00ee FE        		move.w %a0,%d0
 6849 00ef FE        		move.b %d0,55(%a1)
 6850 00f0 FE        		move.l (gHooverDistance:w,%pc),%d4
 6851 00f1 FE        		add.w #30,%d4
 6852 00f2 D6        		lea (56,%a1),%a6
 6853 00f3 02        		move.w %d4,%d0
 6854 00f4 AE        		lsr.w #8,%d0
 6855 00f5 A8        		move.b %d0,(%a6)
 6856 00f6 A9        		move.b %d4,57(%a1)
 6857 00f7 A8        		addq.l #1,%d1
 6858 00f8 A9        		jeq .L406
 6859 00f9 A8        		lea (10,%a1),%a6
 6860 00fa A9        		moveq #0,%d0
 6861 00fb FE        		move.b (%a6),%d0
 6862 00fc AE        		lsl.l #8,%d0
 6863 00fd AB        		or.b 11(%a1),%d0
 6864 00fe F8        		move.w %d0,%a6
 6865 00ff D0        		sub.l %a0,%a6
 6866 0100 A9        		lea (12,%a1),%a0
 6867 0101 D2        		moveq #0,%d0
 6868 0102 FE        		move.b (%a0),%d0
 6869 0103 AE        		lsl.l #8,%d0
 6870 0104 D4        		or.b 13(%a1),%d0
 6871 0105 FE        		move.w %d0,%a0
 6872 0106 A9        		sub.w %d4,%a0
 6873 0107 A8        		lea (16,%a1),%a1
 6874 0108 00        		st (%a1)
 6875 0109 0000 0000 		move.b #-3,1(%a1)
 6875      0000 0000 
 6875      00
 6876               		pea -3.w
 6877               		pea 1(%a0)
 6878               		jsr (%a4)
 6879               		addq.l #8,%sp
 6880 0112 FA        		tst.l %d0
 6881 0113 AA        		jne .L414
 6882 0114 AE        		moveq #1,%d0
 6883 0115 FC        	.L414:
 6884 0116 FC        		add.l %d2,%d2
 6885 0117 D4        		add.l %d3,%d2
 6886 0118 A8        		lsl.l #3,%d2
 6887 0119 FA        		sub.l %d3,%d2
 6888 011a A8        		add.l %d2,%d2
 6889 011b AD        		add.l %d2,%a3
 6890 011c A8        		moveq #14,%d2
 6891 011d AD        		move.l %d0,-(%sp)
 6892 011e A8        		pea 1(%a6)
 6893 011f AD        		jsr (%a4)
 6894 0120 A8        		addq.l #8,%sp
 6895 0121 03        		move.w %d0,%d1
 6896 0122 FE        		lsr.w #8,%d1
 6897 0123 FE        		lea (%a3,%d2.l),%a0
68K GAS  file.s 			page 135


 6898 0124 FE        		move.b %d1,(%a0)
 6899 0125 FE        		move.b %d0,1(%a0)
 6900 0126 D6        		move.b #1,53(%a3)
 6901 0127 02        		addq.l #1,(%a2)
 6902 0128 AE        	.L406:
 6903 0129 D0        		movem.l (%sp)+,#23804
 6904 012a AA        		addq.l #4,%sp
 6905 012b A8        		rts
 6906 012c A9        	.L413:
 6907 012d A8        		cmp.b #6,(%a6)
 6908 012e AB        		jne .L411
 6909 012f D0        		tst.b 53(%a6)
 6910 0130 AA        		jne .L411
 6911 0131 FE        		moveq #0,%d0
 6912 0132 AB        		move.b (%a0),%d0
 6913 0133 D0        		lsl.l #8,%d0
 6914 0134 AB        		or.b 1(%a0),%d0
 6915 0135 A8        		move.w %d0,%a1
 6916 0136 AA        		move.l %a1,40(%sp)
 6917 0137 D0        		move.l %d4,%d0
 6918 0138 AB        		add.l %d4,%d0
 6919 0139 F8        		add.l %d0,%d0
 6920 013a D0        		add.l %d4,%d0
 6921 013b AF        		lsl.l #3,%d0
 6922 013c D0        		sub.l %d4,%d0
 6923 013d AC        		add.l %d0,%d0
 6924 013e A8        		lea 10(%a3,%d0.l),%a1
 6925 013f AF        		moveq #0,%d0
 6926 0140 D0        		move.b (%a1),%d0
 6927 0141 AF        		lsl.l #8,%d0
 6928 0142 FE        		or.b 1(%a1),%d0
 6929 0143 AD        		move.l 40(%sp),%a1
 6930 0144 A8        		sub.w %d0,%a1
 6931 0145 00        		move.l %a1,%d0
 6932 0146 0000 0000 		jge .L412
 6932      0000 0000 
 6933               		neg.l %d0
 6934               	.L412:
 6935               		cmp.l %d0,%d5
 6936               		jle .L411
 6937               		move.l %d4,%d1
 6938 000c 0000      		move.l %d0,%d5
 6939               	.L411:
 6940               		addq.l #1,%d4
 6941               		lea (78,%a6),%a6
 6942               		jra .L410
 6944 014e 00        		.section	.rodata.str1.1
 6945 014f FF        	.LC18:
 6946               		.string	"G A M E   O V E R"
 6947               	.LC19:
 6948               		.string	"doJoystick"
 6949               	.LC20:
 6950 0150 F8        		.string	"updateRadar"
 6951 0151 00        	.LC21:
 6952               		.string	"drawTerrain"
 6953               	.LC22:
 6954               		.string	"clearDynObj"
68K GAS  file.s 			page 136


 6955               	.LC23:
 6956 0152 A8        		.string	"drawDynObj"
 6957 0153 00        	.LC24:
 6958 0154 0000      		.string	"ATTACK WAVE"
 6959               	.LC25:
 6960               		.string	" COMPLETED"
 6961               		.text
 6962               		.align	2
 6963 0156 F8        		.globl	iterate
 6965 0158 F8        	iterate:
 6966 0159 FB        		lea (-16,%sp),%sp
 6967 015a 00        		movem.l #16186,-(%sp)
 6968 015b 0000 00   		lea (processKeyboard:w,%pc),%a0
 6969               		jsr (%a0)
 6970               		move.b -288.w,%d0
 6971               		and.b #2,%d0
 6972               		lea (syncIsUp:w,%pc),%a0
 6973 015e FE        		moveq #1,%d1
 6974 015f FE        		cmp.l (%a0),%d1
 6975 0160 FE        		jne .L419
 6976 0161 F9        		tst.b %d0
 6977 0162 00        		jne .L420
 6978 0163 0000 00   		lea (syncCounter:w,%pc),%a1
 6979               		addq.l #1,(%a1)
 6980               		clr.l (%a0)
 6981               	.L420:
 6982               		pea -1.w
 6983 0166 F8        		lea (Timer_load:w,%pc),%a0
 6984 0167 F8        		jsr (%a0)
 6985 0168 F8        		lea (Timer_run:w,%pc),%a0
 6986 0169 F8        		jsr (%a0)
 6987 016a F8        		lea (processJoystick:w,%pc),%a0
 6988 016b AB        		jsr (%a0)
 6989 016c A9        		addq.l #4,%sp
 6990 016d AE        		lea (gGameState:w,%pc),%a4
 6991 016e AA        		lea (NKClib_page:w,%pc),%a2
 6992 016f AE        		moveq #3,%d1
 6993 0170 D4        		cmp.l (%a4),%d1
 6994 0171 AE        		jne .L421
 6995 0172 FA        		lea (gNoOfMournFrames:w,%pc),%a3
 6996 0173 AE        		tst.l (%a3)
 6997 0174 FC        		jlt .L422
 6998 0175 AE        		lea (doMovements:w,%pc),%a0
 6999 0176 FA        		jsr (%a0)
 7000 0177 AE        		lea (doCollisionsShort:w,%pc),%a0
 7001 0178 FC        		jsr (%a0)
 7002 0179 AE        		lea (clearDynObj:w,%pc),%a0
 7003 017a D2        		jsr (%a0)
 7004 017b AE        		lea (drawDynObj:w,%pc),%a0
 7005 017c D4        		jsr (%a0)
 7006 017d AE        		moveq #1,%d0
 7007 017e AA        		cmp.l (%a2),%d0
 7008 017f AE        		jne .L423
 7009 0180 AC        	#APP
 7010 0181 FE        	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7011 0182 FE        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7012 0183 D6        	| 0 "" 2
68K GAS  file.s 			page 137


 7013 0184 AF        	#NO_APP
 7014 0185 AB        		move.b #64,-320.w
 7015 0186 AF        		clr.l (%a2)
 7016 0187 AB        	.L424:
 7017 0188 AE        		lea (gTick:w,%pc),%a0
 7018 0189 AF        		addq.l #1,(%a0)
 7019 018a AE        		lea (gFrame:w,%pc),%a0
 7020 018b AB        		addq.l #1,(%a0)
 7021 018c AE        		subq.l #1,(%a3)
 7022 018d AB        	.L418:
 7023 018e AE        		movem.l (%sp)+,#23804
 7024 018f 03        		lea (16,%sp),%sp
 7025 0190 F8        		rts
 7026 0191 F8        	.L419:
 7027 0192 02        		tst.b %d0
 7028 0193 F8        		jeq .L420
 7029 0194 F8        		moveq #1,%d0
 7030 0195 F8        		move.l %d0,(%a0)
 7031 0196 00        		jra .L420
 7032 0197 0000 0000 	.L423:
 7032      0000 0000 
 7032      0000 0000 
 7032      0000 0000 
 7032      0000 0000 
 7033               	#APP
 7034               	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7035               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7036               	| 0 "" 2
 7037 01b6 FE        	#NO_APP
 7038 01b7 FE        		move.b #16,-320.w
 7039 01b8 FE        		moveq #1,%d1
 7040 01b9 FE        		move.l %d1,(%a2)
 7041 01ba D6        		jra .L424
 7042 01bb A9        	.L422:
 7043 01bc AB        		lea (gGameStats:w,%pc),%a3
 7044 01bd A9        		tst.b (%a3)
 7045 01be AC        		jlt .L426
 7046 01bf A9        	#APP
 7047 01c0 D4        	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7048 01c1 A8        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7049 01c2 FA        	| 0 "" 2
 7050 01c3 A8        	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7051 01c4 FC        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7052 01c5 A8        	| 0 "" 2
 7053 01c6 FA        	#NO_APP
 7054 01c7 A8        		move.b #6,-288.w
 7055 01c8 FC        		moveq #1,%d0
 7056 01c9 A8        		cmp.l (%a2),%d0
 7057 01ca D2        		jne .L427
 7058 01cb A8        	#APP
 7059 01cc D4        	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7060 01cd A8        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7061 01ce AA        	| 0 "" 2
 7062 01cf A8        	#NO_APP
 7063 01d0 AC        		move.b #64,-320.w
 7064 01d1 F8        		clr.l (%a2)
 7065 01d2 F8        	.L428:
68K GAS  file.s 			page 138


 7066 01d3 D0        	#APP
 7067 01d4 03        	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7068 01d5 A8        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7069 01d6 02        	| 0 "" 2
 7070 01d7 A8        	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7071 01d8 03        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7072 01d9 A8        	| 0 "" 2
 7073 01da 02        	#NO_APP
 7074 01db D0        		move.b #6,-288.w
 7075 01dc AD        		lea (initObj:w,%pc),%a0
 7076 01dd 03        		jsr (%a0)
 7077 01de A8        		moveq #0,%d1
 7078 01df 02        		move.b (gGameStats+4:w,%pc),%d1
 7079 01e0 A8        		lsl.w #8,%d1
 7080 01e1 03        		swap %d1
 7081 01e2 A8        		clr.w %d1
 7082 01e3 02        		moveq #0,%d0
 7083 01e4 D0        		move.b (gGameStats+5:w,%pc),%d0
 7084 01e5 D6        		swap %d0
 7085 01e6 03        		clr.w %d0
 7086 01e7 AE        		or.l %d0,%d1
 7087 01e8 02        		moveq #0,%d0
 7088 01e9 AE        		move.b (gGameStats+6:w,%pc),%d0
 7089 01ea 03        		lsl.l #8,%d0
 7090 01eb AE        		or.l %d1,%d0
 7091 01ec 02        		moveq #0,%d1
 7092 01ed FE        		move.b (gGameStats+7:w,%pc),%d1
 7093 01ee FE        		or.l %d0,%d1
 7094 01ef FE        		move.l %d1,-(%sp)
 7095 01f0 AE        		moveq #0,%d1
 7096 01f1 00        		move.b (%a3),%d1
 7097 01f2 0000 0000 		lsl.w #8,%d1
 7097      0000 0000 
 7097      0000 0000 
 7097      0000 0000 
 7097      0000 0000 
 7098               		swap %d1
 7099               		clr.w %d1
 7100               		moveq #0,%d0
 7101               		move.b (gGameStats+1:w,%pc),%d0
 7102 0206 30        		swap %d0
 7103 0207 31        		clr.w %d0
 7104 0208 32        		or.l %d0,%d1
 7105 0209 33        		moveq #0,%d0
 7106 020a 34        		move.b (gGameStats+2:w,%pc),%d0
 7107 020b 35        		lsl.l #8,%d0
 7108 020c 36        		or.l %d1,%d0
 7109 020d 37        		moveq #0,%d1
 7110 020e 38        		move.b (gGameStats+3:w,%pc),%d1
 7111 020f 39        		or.l %d0,%d1
 7112 0210 40        		move.l %d1,-(%sp)
 7113 0211 00        		lea (initLevel:w,%pc),%a0
 7114 0212 0000 0000 		jsr (%a0)
 7114      0000 0000 
 7114      0000 
 7115               		lea (gXPosPlayer:w,%pc),%a0
 7116               		moveq #56,%d0
68K GAS  file.s 			page 139


 7117               		move.l %d0,(%a0)
 7118               		lea (gYPosPlayer:w,%pc),%a0
 7119 021c 30        		moveq #120,%d1
 7120 021d 00        		move.l %d1,(%a0)
 7121 021e 31        		lea (gDirection:w,%pc),%a0
 7122 021f 00        		clr.l (%a0)
 7123 0220 32        		moveq #2,%d0
 7124 0221 00        		move.l %d0,(%a4)
 7125 0222 33        		addq.l #8,%sp
 7126 0223 00        		jra .L418
 7127 0224 34        	.L427:
 7128 0225 00        	#APP
 7129 0226 35        	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7130 0227 00        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7131 0228 36        	| 0 "" 2
 7132 0229 00        	#NO_APP
 7133 022a 37        		move.b #16,-320.w
 7134 022b 00        		moveq #1,%d1
 7135 022c 38        		move.l %d1,(%a2)
 7136 022d 00        		jra .L428
 7137 022e 39        	.L426:
 7138 022f 00        	#APP
 7139 0230 40        	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7140 0231 00        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7141               	| 0 "" 2
 7142               	#NO_APP
 7143               		move.b #66,-282.w
 7144               	#APP
 7145 0232 0A        	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7146 0233 0A        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7147 0234 0A        	| 0 "" 2
 7148 0235 0A        	#NO_APP
 7149 0236 0A        		move.b #4,-192.w
 7150 0237 00        		pea 2.w
 7151               		clr.l -(%sp)
 7152               		pea (.LC18:w,%pc)
 7153               		pea 128.w
 7154               		pea 52.w
 7155 0238 30        		lea (DebugPrintPos:w,%pc),%a3
 7156 0239 30        		jsr (%a3)
 7157 023a 30        		lea (20,%sp),%sp
 7158 023b 30        		moveq #1,%d1
 7159 023c 30        		cmp.l (%a2),%d1
 7160 023d 00        		jne .L429
 7161               	#APP
 7162               	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7163               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7164               	| 0 "" 2
 7165 023e 30        	#NO_APP
 7166 023f 30        		move.b #64,-320.w
 7167 0240 30        		clr.l (%a2)
 7168 0241 30        	.L430:
 7169 0242 30        		pea 2.w
 7170 0243 00        		clr.l -(%sp)
 7171               		pea (.LC18:w,%pc)
 7172               		pea 128.w
 7173               		pea 52.w
68K GAS  file.s 			page 140


 7174               		jsr (%a3)
 7175               		lea (20,%sp),%sp
 7176 0244 0000 0001 		moveq #100,%d0
 7177               		clr.w %d1
 7178               	.L431:
 7179               	#APP
 7180               	| 726 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7181               		1:addi #1, %d1
 7182 0248 0000 0014 		btst.b #1, 0xFFFFFEE0
 7183               		bne.s 1b
 7184               		2:addi #1, %d1
 7185               		btst.b #1, 0xFFFFFEE0
 7186               		beq.s 2b
 7187               		3:addi #1, %d1
 7188 024c 0000 00AA 		btst.b #1, 0xFFFFFEE0
 7189               		bne.s 3b
 7190               		movel %d1, 52(%sp)
 7191               		
 7192               	| 0 "" 2
 7193               	#NO_APP
 7194 0250 0000 00EB 		subq.l #1,%d0
 7195               		jne .L431
 7196               	#APP
 7197               	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7198               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7199               	| 0 "" 2
 7200 0254 0000 00AA 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7201               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7202               	| 0 "" 2
 7203               	#NO_APP
 7204               		move.b #6,-288.w
 7205               		moveq #1,%d1
 7206 0258 0032      		cmp.l (%a2),%d1
 7207               		jne .L432
 7208               	#APP
 7209               	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7210               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7211               	| 0 "" 2
 7212               	#NO_APP
 7213 0000 0000 2EE0 		move.b #64,-320.w
 7214               		clr.l (%a2)
 7215               	.L433:
 7216               	#APP
 7217               	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7218               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7219 0004 0000 1F40 	| 0 "" 2
 7220               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7221               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7222               	| 0 "" 2
 7223               	#NO_APP
 7224               		move.b #6,-288.w
 7225               	#APP
 7226 025a 0000 2710 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7227 025e 0000 2710 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7228               	| 0 "" 2
 7229               	#NO_APP
 7230               		move.b #1,-192.w
68K GAS  file.s 			page 141


 7231               		moveq #5,%d1
 7232               		move.l %d1,(%a4)
 7233 0262 0000 2710 		jra .L418
 7234               	.L429:
 7235               	#APP
 7236               	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7237               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7238               	| 0 "" 2
 7239               	#NO_APP
 7240 0008 0000 0FA0 		move.b #16,-320.w
 7241               		moveq #1,%d0
 7242               		move.l %d0,(%a2)
 7243               		jra .L430
 7244               	.L432:
 7245               	#APP
 7246               	| 652 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7247               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7248               	| 0 "" 2
 7249 0266 0000 0014 	#NO_APP
 7250               		move.b #16,-320.w
 7251               		moveq #1,%d0
 7252               		move.l %d0,(%a2)
 7253               		jra .L433
 7254               	.L421:
 7255 026a 0000 0002 		lea (benchmark_i:w,%pc),%a3
 7256               		clr.l (%a3)
 7257               		pea (.LC19:w,%pc)
 7258               		pea (benchmark_txt:w,%pc)
 7259               		lea (strcpy:w,%pc),%a0
 7260               		move.l %a0,%d6
 7261 026e 0000 0064 		jsr (%a0)
 7262               		lea (Timer_lap:w,%pc),%a1
 7263               		move.l %a1,%d5
 7264               		jsr (%a1)
 7265               		lea (benchmark_us:w,%pc),%a0
 7266               		move.l %a0,%d4
 7267               		move.l %d0,(%a0)
 7268 000e 0000 0000 		lea (benchmark_count:w,%pc),%a6
 7269               		move.l (%a3),%d0
 7270               		add.l %d0,%d0
 7271               		add.l %d0,%d0
 7272               		lea (count:w,%pc),%a1
 7273               		move.l (%a1),(%a6,%d0.l)
 7274               		clr.l (%a1)
 7275 0272 0000 0001 		lea (doMovements:w,%pc),%a0
 7276               		move.l %a1,56(%sp)
 7277               		jsr (%a0)
 7278               		lea (doCollisions:w,%pc),%a0
 7279               		jsr (%a0)
 7280               		lea (updateRadar:w,%pc),%a0
 7281               		jsr (%a0)
 7282 0012 0000 0000 		moveq #1,%d0
 7283               		move.l %d0,(%a3)
 7284               		pea (.LC20:w,%pc)
 7285               		pea (benchmark_txt+25:w,%pc)
 7286               		move.l %d6,%a0
 7287               		jsr (%a0)
68K GAS  file.s 			page 142


 7288               		move.l %d5,%a1
 7289 0276 0000 0050 		jsr (%a1)
 7290               		move.l %d4,%a0
 7291               		move.l %d0,4(%a0)
 7292               		move.l (%a3),%d0
 7293               		add.l %d0,%d0
 7294               		add.l %d0,%d0
 7295 027a 0000 008C 		clr.l (%a6,%d0.l)
 7296               		lea (gTerrainIsDirty:w,%pc),%a1
 7297               		move.l %a1,%d3
 7298               		moveq #1,%d0
 7299               		move.l %d0,(%a1)
 7300               	#APP
 7301 027e 0000 0001 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7302               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7303               	| 0 "" 2
 7304               	#NO_APP
 7305               		move.b #1,-288.w
 7306               		lea (gXPosWorldPrev:w,%pc),%a0
 7307 0282 0000 000A 		move.l (%a2),%d0
 7308               		add.l %d0,%d0
 7309               		add.l %d0,%d0
 7310               		move.l %a0,%d7
 7311               		move.l %d0,%a0
 7312               		move.l (%a0,%d7.l),-(%sp)
 7313               		lea (drawTerrain:w,%pc),%a1
 7314 0016 0000 0000 		move.l %a1,%d2
 7315               		jsr (%a1)
 7316               	#APP
 7317               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7318               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7319               	| 0 "" 2
 7320 001a 0000 0000 	#NO_APP
 7321               		move.b #0,-288.w
 7322               		lea (gXPosWorld:w,%pc),%a0
 7323               		move.l %a0,60(%sp)
 7324               		move.l (%a0),-(%sp)
 7325               		move.l %d2,%a1
 7326 001e 0000 0000 		jsr (%a1)
 7327               		move.l (%a2),%d2
 7328               		move.l %d2,%d0
 7329               		add.l %d2,%d0
 7330               		add.l %d0,%d0
 7331               		move.l %d0,%a0
 7332               		move.l 64(%sp),%a1
 7333 0286 0000 0001 		move.l (%a1),(%a0,%d7.l)
 7334               		move.l %d3,%a0
 7335               		clr.l (%a0)
 7336               		moveq #2,%d0
 7337               		move.l %d0,(%a3)
 7338               		pea (.LC21:w,%pc)
 7339               		pea (benchmark_txt+50:w,%pc)
 7340 0022 0000 0000 		move.l %d6,%a0
 7341               		jsr (%a0)
 7342               		lea (32,%sp),%sp
 7343               		move.l %d5,%a1
 7344               		jsr (%a1)
68K GAS  file.s 			page 143


 7345               		move.l %d4,%a0
 7346               		move.l %d0,8(%a0)
 7347 028a FFFF FFFF 		move.l (%a3),%d0
 7348               		add.l %d0,%d0
 7349               		add.l %d0,%d0
 7350               		move.l 48(%sp),%d1
 7351               		move.l %d1,%a1
 7352               		move.l (%a1),(%a6,%d0.l)
 7353 028e 0000 0001 		clr.l (%a1)
 7354               		lea (clearDynObj:w,%pc),%a0
 7355               		move.l %a0,%d3
 7356               		jsr (%a0)
 7357               		moveq #3,%d0
 7358               		move.l %d0,(%a3)
 7359 0292 0000 0032 		pea (.LC22:w,%pc)
 7360               		pea (benchmark_txt+75:w,%pc)
 7361               		move.l %d6,%a0
 7362               		jsr (%a0)
 7363               		move.l %d5,%a1
 7364               		jsr (%a1)
 7365 0296 0000 0002 		move.l %d4,%a0
 7366               		move.l %d0,12(%a0)
 7367               		move.l (%a3),%d0
 7368               		add.l %d0,%d0
 7369               		add.l %d0,%d0
 7370               		clr.l (%a6,%d0.l)
 7371 029a 0000 0005 		lea (drawDynObj:w,%pc),%a0
 7372               		jsr (%a0)
 7373               		moveq #4,%d0
 7374               		move.l %d0,(%a3)
 7375               		pea (.LC23:w,%pc)
 7376               		pea (benchmark_txt+100:w,%pc)
 7377 029e 0000 000A 		move.l %d6,%a0
 7378               		jsr (%a0)
 7379               		move.l %d5,%a1
 7380               		jsr (%a1)
 7381               		move.l %d4,%a0
 7382               		move.l %d0,16(%a0)
 7383 02a2 0000 001E 		move.l (%a3),%d0
 7384               		add.l %d0,%d0
 7385               		add.l %d0,%d0
 7386               		clr.l (%a6,%d0.l)
 7387               		moveq #0,%d1
 7388               		move.b (gGameStats+16:w,%pc),%d1
 7389 02a6 0000 0001 		lsl.w #8,%d1
 7390               		swap %d1
 7391               		clr.w %d1
 7392               		moveq #0,%d0
 7393               		move.b (gGameStats+17:w,%pc),%d0
 7394               		swap %d0
 7395               		clr.w %d0
 7396 0026 0000 0000 		or.l %d0,%d1
 7397               		moveq #0,%d0
 7398               		move.b (gGameStats+18:w,%pc),%d0
 7399               		lsl.l #8,%d0
 7400               		or.l %d1,%d0
 7401               		moveq #0,%d1
68K GAS  file.s 			page 144


 7402               		move.b (gGameStats+19:w,%pc),%d1
 7403 02aa 0000 03E8 		or.l %d1,%d0
 7404               		lea (16,%sp),%sp
 7405               		move.l %d3,%a3
 7406               		lea (gNoOfMonstersForLevelChange:w,%pc),%a0
 7407               		cmp.l (%a0),%d0
 7408               		jgt .L434
 7409 02ae 0000 03E8 		lea (listDynDefender:w,%pc),%a0
 7410               		lea 6(%a0,%d2.l),%a6
 7411               		moveq #0,%d1
 7412               		move.l %a0,%d3
 7413               	.L435:
 7414               		clr.b 2(%a6)
 7415               		move.b #1,(%a6)
 7416 002a 0000 0000 		tst.l %d2
 7417               		seq %d0
 7418               		ext.w %d0
 7419               		move.w %d0,%d4
 7420               		ext.l %d4
 7421               		move.l %d1,%d0
 7422 002e 0000 0000 		add.l %d1,%d0
 7423               		add.l %d0,%d0
 7424               		add.l %d1,%d0
 7425               		lsl.l #3,%d0
 7426               		sub.l %d1,%d0
 7427               		move.l %d0,%a0
 7428 0032 0000 0000 		add.l %d0,%a0
 7429               		move.l %d3,%d0
 7430               		sub.l %d4,%d0
 7431               		move.b #1,6(%a0,%d0.l)
 7432               		addq.l #1,%d1
 7433               		lea (78,%a6),%a6
 7434               		cmp.l #150,%d1
 7435               		jne .L435
 7436               		jsr (%a3)
 7437               		subq.l #1,%d2
 7438 0036 0000 0000 		jne .L436
 7439               	#APP
 7440               	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7441               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7442               	| 0 "" 2
 7443               	#NO_APP
 7444 003a 0000 0000 		move.b #64,-320.w
 7445               		clr.l (%a2)
 7446               	.L437:
 7447               		jsr (%a3)
 7448               	#APP
 7449               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7450 003e 0000 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7451               	| 0 "" 2
 7452               	#NO_APP
 7453               		move.b #0,-288.w
 7454               	#APP
 7455               	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7456               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7457               	| 0 "" 2
 7458 02b2 000A      	#NO_APP
68K GAS  file.s 			page 145


 7459               		move.b #66,-282.w
 7460               		clr.l -(%sp)
 7461               		moveq #0,%d1
 7462               		move.b (gGameStats+4:w,%pc),%d1
 7463               		lsl.w #8,%d1
 7464 000c 3031 3233 		swap %d1
 7464      3435 3637 
 7464      3839 4142 
 7464      4344 4546 
 7464      00
 7465               		clr.w %d1
 7466               		moveq #0,%d0
 7467               		move.b (gGameStats+5:w,%pc),%d0
 7468               		swap %d0
 7469               		clr.w %d0
 7470               		or.l %d0,%d1
 7471 0042 0000 0000 		moveq #0,%d0
 7472               		move.b (gGameStats+6:w,%pc),%d0
 7473               		lsl.l #8,%d0
 7474               		or.l %d1,%d0
 7475               		moveq #0,%d1
 7476               		move.b (gGameStats+7:w,%pc),%d1
 7477 0046 0000 0000 		or.l %d0,%d1
 7478               		move.l %d1,-(%sp)
 7479               		pea (.LC24:w,%pc)
 7480               		pea 135.w
 7481               		pea 110.w
 7482               		lea (DebugPrintPos:w,%pc),%a3
 7483 004a 0000 0000 		jsr (%a3)
 7484               		pea 2.w
 7485               		clr.l -(%sp)
 7486               		pea (.LC25:w,%pc)
 7487               		pea 100.w
 7488               		pea 110.w
 7489 02b4 0000 0001 		jsr (%a3)
 7490               		lea (40,%sp),%sp
 7491               		moveq #1,%d0
 7492               		cmp.l (%a2),%d0
 7493               		jne .L438
 7494               	#APP
 7495               	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7496               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7497 02b8 0000 002A 	| 0 "" 2
 7498               	#NO_APP
 7499               		move.b #64,-320.w
 7500               		clr.l (%a2)
 7501               	.L439:
 7502               		moveq #75,%d0
 7503               		clr.w %d1
 7504 004e 0000 0000 	.L440:
 7505               	#APP
 7506               	| 726 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7507               		1:addi #1, %d1
 7508               		btst.b #1, 0xFFFFFEE0
 7509               		bne.s 1b
 7510               		2:addi #1, %d1
 7511 02bc 0000 002A 		btst.b #1, 0xFFFFFEE0
68K GAS  file.s 			page 146


 7512               		beq.s 2b
 7513               		3:addi #1, %d1
 7514               		btst.b #1, 0xFFFFFEE0
 7515               		bne.s 3b
 7516               		movel %d1, 52(%sp)
 7517               		
 7518 0052 0000 0000 	| 0 "" 2
 7519               	#NO_APP
 7520               		subq.l #1,%d0
 7521               		jne .L440
 7522               		moveq #1,%d0
 7523               		cmp.l (%a2),%d0
 7524 0056 00        		jne .L441
 7525               	#APP
 7526 0057 00        	| 642 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 7527               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 7528               	| 0 "" 2
 7529               	#NO_APP
 7530 0058 0000 0000 		move.b #64,-320.w
 7531               		clr.l (%a2)
 7532               	.L442:
 7533               	#APP
68K GAS  file.s 			page 147


DEFINED SYMBOLS
                            *ABS*:00000000 file.c
              file.s:6595   .text:0000485c _start
              file.s:644    .text:00000876 __modsi3
              file.s:8      .text:00000022 getRandom
              file.s:7510   .data:000002bc prev
              file.s:7517   .bss:00000052 result
              file.s:39     .text:00000064 GDP_DRAWTO
              file.s:145    .text:000001b6 CMDPRINT3
              file.s:203    .text:00000264 initGraphics
              file.s:7488   .data:000002b4 NKClib_page
              file.s:636    .text:0000084c __umodsi3
              file.s:630    .text:000007f0 __udivsi3
              file.s:628    .text:000007c4 __divsi3
              file.s:336    .text:000004a6 DebugPrintPos
                            *COM*:0000000c consoleArgs
              file.s:7463   .rodata:0000000c digits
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
              file.s:7232   .data:00000262 gXPosWorld
              file.s:7175   .data:00000244 gTerrainIsDirty
              file.s:7421   .bss:0000002e gXPosPlayer
              file.s:7415   .bss:0000002a gYPosPlayer
                            *COM*:00000004 gPlayer
                            *COM*:00000004 gPlayerThrustRight
                            *COM*:00000004 gPlayerThrustLeft
              file.s:7395   .bss:00000026 gDirection
              file.s:7339   .bss:00000022 gTick
              file.s:7388   .data:000002a6 gSpaceshipSpeed
              file.s:7376   .data:0000029e gMaxSpaceshipSpeed
              file.s:969    .text:00000b7e doJoystickUp
              file.s:983    .text:00000b94 doJoystickDown
              file.s:998    .text:00000bac doJoystickRight
68K GAS  file.s 			page 148


              file.s:1015   .text:00000bca doJoystickLeft
              file.s:1034   .text:00000bec doJoystickUpLeft
              file.s:1056   .text:00000c14 doJoystickUpRight
              file.s:1076   .text:00000c38 doJoystickDownLeft
              file.s:1098   .text:00000c60 doJoystickDownRight
              file.s:1119   .text:00000c86 doJoystickNothing
              file.s:1147   .text:00000cd0 waitForJoystickOrKeyboardFire
              file.s:1193   .text:00000d04 initMemory2
              file.s:1299   .text:00000e3c drawStaticGraphics
              file.s:7193   .data:00000250 gRadarScreenPosY
              file.s:7181   .data:00000248 gRadarScreenSizeY
              file.s:7199   .data:00000254 gRadarScreenPosX
              file.s:7187   .data:0000024c gRadarScreenSizeX
              file.s:7294   .data:0000027a gNoOfLivesSpaceshipXPos
                             .bss:0000005c gGameStats
              file.s:7036   .data:000001b6 SPRITE_SPACESHIP_RIGHT
              file.s:1750   .text:000013cc initObj
                            *COM*:00002db4 listDynDefender
              file.s:6937   .bss:0000000c emptyList
              file.s:7319   .bss:0000001a gNoOfDynObj
              file.s:1851   .text:000014f6 consolidateDynObj
              file.s:1931   .text:0000158e addDynObj
              file.s:6943   .data:0000014e SPRITE_EMPTY
              file.s:2061   .text:00001702 getTerrainY
              file.s:7457   .data:000002b2 FPMM
              file.s:2108   .text:0000176c doMovements
              file.s:7325   .bss:0000001e gLastMoveFrame
              file.s:7332   .data:00000286 gFrame
              file.s:7382   .data:000002a2 gMaxSlideFrames
              file.s:7364   .data:00000296 gMinSpaceShipSpeed
              file.s:7248   .data:00000266 gFireFrequencyFrame
              file.s:6949   .data:00000150 SPRITE_FIRE
              file.s:2651   .text:00001ca8 drawDynObj
              file.s:3033   .text:000020b2 clearDynObj
              file.s:3380   .text:00002472 laser
              file.s:7358   .data:00000292 gLaserbeamSpeed
              file.s:3422   .text:000024ce doJoystickFire
              file.s:3429   .text:000024d4 processJoystick
              file.s:6633   .bss:00000000 withFire
              file.s:6646   .data:00000004 joystickFireAllowed
              file.s:6639   .bss:00000004 joystickRamp
              file.s:6671   .bss:00000008 joystickAccel
              file.s:6658   .data:0000000c minJoystickAccel
              file.s:6678   .data:00000014 gLastTickFired
              file.s:3518   .text:0000259c processKeyboard
              file.s:7408   .data:000002ae gMouseX
              file.s:7402   .data:000002aa gMouseY
              file.s:7427   .bss:00000032 gGameState
              file.s:3783   .text:000028d4 destroySpaceship
              file.s:6955   .data:00000152 SPRITE_DEBRIS_SMALL
              file.s:7306   .data:00000282 gNoOfMournFrames
              file.s:3904   .text:00002a00 doCollisionsShort
              file.s:3958   .text:00002a76 doCollisions
              file.s:7205   .data:00000258 gTerrainOffsetY
              file.s:7281   .bss:00000012 gNoOfEnemiesOnAbduction
              file.s:7267   .bss:0000000e gLastAbductionFrame
              file.s:7352   .data:0000028e gUpSpeed
68K GAS  file.s 			page 149


              file.s:7346   .data:0000028a gFallSpeed
              file.s:4862   .text:000033de updateRadar
              file.s:5250   .text:000038ca prep
              file.s:7164   .data:0000023e text_score
              file.s:5375   .text:00003aa0 prep2
              file.s:5403   .text:00003adc showSplashScreen
              file.s:5420   .text:00003b04 iterate2
              file.s:5427   .text:00003b0a drawTerrain
              file.s:5482   .text:00003bae initLevel
              file.s:6982   .data:00000166 SPRITE_SPACESHIP_LEFT
              file.s:6972   .data:0000015e SPRITE_THRUST_RIGHT
              file.s:6962   .data:00000156 SPRITE_THRUST_LEFT
              file.s:6823   .data:000000d6 SPRITE_ENEMYSHIP_FINAL
              file.s:6686   .data:00000018 SPRITE_PEOPLE
              file.s:5768   .text:00003ecc doAbduction
              file.s:7274   .data:00000272 gMaxEnemiesOnAbduction
              file.s:7260   .data:0000026e gNoOfAbductionFramePause
              file.s:7288   .data:00000276 gHooverDistance
              file.s:5983   .text:000040be iterate
              file.s:7470   .bss:00000042 syncIsUp
              file.s:7476   .bss:00000046 syncCounter
              file.s:7437   .bss:00000036 benchmark_i
                            *COM*:000000fa benchmark_txt
                            *COM*:00000028 benchmark_us
                            *COM*:00000028 benchmark_count
              file.s:7532   .bss:00000072 count
              file.s:7225   .data:0000025a gXPosWorldPrev
              file.s:7254   .data:0000026a gNoOfMonstersForLevelChange
              file.s:6626   .data:00000000 dauerfeuerprevent
              file.s:6652   .data:00000008 maxJoystickAccel
              file.s:6664   .data:00000010 joystickAccelInc
              file.s:6698   .data:00000022 SPRITE_ENEMYSHIP_2
              file.s:6743   .data:0000005e SPRITE_ENEMYSHIP_1
              file.s:6770   .data:0000009a SPRITE_ENEMYSHIP_3
              file.s:6879   .data:00000112 SPRITE_ENEMYSHIP_FINAL2
              file.s:7101   .data:00000206 numbers2
              file.s:7118   .data:0000021c numbers
              file.s:7144   .data:00000232 text_score_blanks
              file.s:7154   .data:00000238 text_highScore
              file.s:7212   .rodata:00000000 gXPosWorldMax
              file.s:7218   .rodata:00000004 gXPosWorldMin
              file.s:7239   .rodata:00000008 gXWorldSize
              file.s:7300   .data:0000027e gLevel
              file.s:7313   .bss:00000016 gNoOfDynUNDEFObj
              file.s:7370   .data:0000029a gMaxGravity
                            *COM*:00000028 benchmark_p
              file.s:7443   .bss:0000003a sum_c
              file.s:7449   .bss:0000003e sum_us
              file.s:7482   .bss:0000004a NKClib_frame
                            *COM*:00000004 COLOR
              file.s:7496   .data:000002b8 static_prev
              file.s:7503   .bss:0000004e static_result
              file.s:7523   .bss:00000056 flic
              file.s:7529   .bss:00000058 ticks

UNDEFINED SYMBOLS
_bss_end
68K GAS  file.s 			page 150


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
