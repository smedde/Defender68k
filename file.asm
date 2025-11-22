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
  10 0024 2F0A      		dc.l _end
  11 0026 47FA 0000 		dc.b 0x01
  12 002a 2213      		dc.b 0x01
  13 002c 2001      		dc.b 0x00, 0x00
  14 002e E788      		dc.l 0x00
  15 0030 9081      		.globl	__modsi3
  16 0032 D080      	#NO_APP
  17 0034 2040      		.align	2
  19 0038 45FA 0000 	getRandom:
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
 205 0268 4210      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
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
 279 03b2 0839 0002 		clr.b (%a0)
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
 306 0430 0839 0002 	| 666 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 306      FFFF FEE0 
 306      67F6 
 307 043a 12BC 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 308               	| 0 "" 2
 309 043e 0839 0002 	#NO_APP
 309      FFFF FEE0 
 309      67F6 
 310 0448 10BC 0003 		move.b #0,-184.w
 311               	#APP
 312 044c 0839 0002 	| 667 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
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
 319 0472 12BC 0000 	| 667 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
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
 326               	| 669 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 327 0494 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 327      FFFF FEE0 
 327      67F6 
 328 049e 11FC 0001 	| 0 "" 2
 328      FF40 
68K GAS  file.s 			page 9


 329 04a4 4E75      	#NO_APP
 330               		move.b #1,(%a1)
 331               	#APP
 332               	| 669 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 333               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 334               	| 0 "" 2
 335               	#NO_APP
 336               		move.b #-1,(%a0)
 337 04a6 4FEF FF98 	#APP
 338 04aa 48E7 3F3A 	| 671 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 339 04ae 286F 0094 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 340 04b2 242F 0098 	| 0 "" 2
 341 04b6 202F 009C 	#NO_APP
 342 04ba 45FA 0000 		move.b #1,(%a1)
 343 04be 7203      	#APP
 344 04c0 B280      	| 671 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 345 04c2 6700 0136 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 346 04c6 42AA 0008 	| 0 "" 2
 347               	#NO_APP
 348 04ca 7200      		move.b #-8,(%a0)
 349 04cc 47EF 002C 	#APP
 350               	| 673 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 351 04d0 4233 1800 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 352 04d4 5281      	| 0 "" 2
 353 04d6 760A      	#NO_APP
 354 04d8 B681      		move.b #0,(%a1)
 355 04da 66F4      	#APP
 356 04dc 7201      	| 673 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 357 04de B280      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 358 04e0 6700 0124 	| 0 "" 2
 359 04e4 5580      	#NO_APP
 360 04e6 6600 0192 		move.b #56,(%a0)
 361               	#APP
 362 04ea 1638 FEE6 	| 675 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 363 04ee 223A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 364 04f2 2012      	| 0 "" 2
 365               	#NO_APP
 366 04f4 0839 0002 		move.b #1,(%a1)
 366      FFFF FEE0 
 366      67F6 
 367 04fe 11C0 FEF2 	#APP
 368               	| 675 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 369 0502 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 369      FFFF FEE0 
 369      67F6 
 370 050c E040      	| 0 "" 2
 371 050e 11C0 FEF0 	#NO_APP
 372               		move.b #-64,(%a0)
 373 0512 0839 0002 	#APP
 373      FFFF FEE0 
 373      67F6 
 374 051c 11C1 FEF6 	| 677 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 375               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 376 0520 0839 0002 	| 0 "" 2
 376      FFFF FEE0 
 376      67F6 
 377 052a 11FC 0001 	#NO_APP
68K GAS  file.s 			page 10


 377      FEE0 
 378 0530 7400      		move.b #0,(%a1)
 379 0532 41FA 0000 	#APP
 380 0536 2808      	| 677 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 381 0538 2C48      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 382               	| 0 "" 2
 383 053a 2F0C      	#NO_APP
 384 053c 2044      		move.b #7,(%a0)
 385 053e 4E90      	#APP
 386 0540 588F      	| 679 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 387 0542 B480      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 388 0544 6500 0140 	| 0 "" 2
 389               	#NO_APP
 390 0548 0839 0002 		move.b #1,(%a1)
 390      FFFF FEE0 
 390      67F6 
 391 0552 11FC 000A 	#APP
 391      FEE0 
 392 0558 7400      	| 679 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 393               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 394 055a 2F0C      	| 0 "" 2
 395 055c 4E96      	#NO_APP
 396 055e 588F      		move.b #-57,(%a0)
 397 0560 B082      	#APP
 398 0562 6200 0138 	| 681 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 399               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 400 0566 0839 0002 	| 0 "" 2
 400      FFFF FEE0 
 400      67F6 
 401 0570 11FC 0000 	#NO_APP
 401      FEE0 
 402 0576 223A 0000 		move.b #0,(%a1)
 403 057a 2012      	#APP
 404               	| 681 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 405 057c 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 405      FFFF FEE0 
 405      67F6 
 406 0586 11C0 FEF2 	| 0 "" 2
 407               	#NO_APP
 408 058a 0839 0002 		move.b #63,(%a0)
 408      FFFF FEE0 
 408      67F6 
 409 0594 E040      	#APP
 410 0596 11C0 FEF0 	| 683 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 411               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 412 059a 0839 0002 	| 0 "" 2
 412      FFFF FEE0 
 412      67F6 
 413 05a4 11C1 FEF6 	#NO_APP
 414 05a8 7400      		move.b #0,(%a1)
 415               	#APP
 416 05aa 2F0C      	| 683 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 417 05ac 4E96      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 418 05ae 588F      	| 0 "" 2
 419 05b0 B480      	#NO_APP
 420 05b2 6500 00FE 		move.b #-110,(%a0)
 421               	#APP
68K GAS  file.s 			page 11


 422 05b6 0839 0002 	| 685 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 422      FFFF FEE0 
 422      67F6 
 423 05c0 11FC 0020 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 423      FEE0 
 424 05c6 7400      	| 0 "" 2
 425               	#NO_APP
 426 05c8 2F0B      		move.b #1,(%a1)
 427 05ca 4E96      	#APP
 428 05cc 588F      	| 685 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 429 05ce B082      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 430 05d0 6200 0116 	| 0 "" 2
 431               	#NO_APP
 432 05d4 0839 0002 		move.b #36,(%a0)
 432      FFFF FEE0 
 432      67F6 
 433 05de 11C3 FEE6 	#APP
 434 05e2 202A 0004 	| 687 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 435 05e6 5180      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 436 05e8 6B00 0134 	| 0 "" 2
 437 05ec 2540 0004 	#NO_APP
 438               		move.b #0,(%a1)
 439 05f0 4CDF 5CFC 	#APP
 440 05f4 4FEF 0068 	| 687 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 441 05f8 4E75      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 442               	| 0 "" 2
 443 05fa 7601      	#NO_APP
 444 05fc 2543 0008 		move.b #-40,(%a0)
 445 0600 7000      	#APP
 446 0602 6000 FEC6 	| 689 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 447               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 448 0606 7810      	| 0 "" 2
 449               	#NO_APP
 450 0608 4A82      		move.b #0,(%a1)
 451 060a 6C72      	#APP
 452 060c 1F7C 002D 	| 689 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 452      002C 
 453 0612 4482      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 454 0614 7601      	| 0 "" 2
 455               	#NO_APP
 456 0616 0284 0000 		move.b #24,(%a0)
 456      00FF 
 457 061c 7C2B      	#APP
 458 061e DC8F      	| 691 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 459 0620 43FA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 460 0624 2E09      	| 0 "" 2
 461 0626 41FA 0000 	#NO_APP
 462 062a 43FA 0000 		move.b #0,(%a1)
 463 062e 2A09      	#APP
 464               	| 691 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 465 0630 2C43      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 466 0632 528E      	| 0 "" 2
 467 0634 2F04      	#NO_APP
 468 0636 2F02      		move.b #-64,(%a0)
 469 0638 2F48 0030 	#APP
 470 063c 4E90      	| 693 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 471 063e 508F      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
68K GAS  file.s 			page 12


 472 0640 2247      	| 0 "" 2
 473 0642 1DB1 0800 	#NO_APP
 473      6800 
 474 0648 2F04      		move.b #0,(%a1)
 475 064a 2F02      	#APP
 476 064c 2245      	| 693 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 477 064e 4E91      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 478 0650 508F      	| 0 "" 2
 479 0652 2400      	#NO_APP
 480 0654 206F 0028 		move.b #3,(%a0)
 481 0658 6628      	#APP
 482 065a 4237 E82C 	| 695 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 483 065e 224B      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 484 0660 41F3 3800 	| 0 "" 2
 485               	#NO_APP
 486 0664 2003      		move.b #0,(%a1)
 487 0666 9082      	#APP
 488 0668 B082      	| 695 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 489 066a 6F00 FE7E 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 490 066e 1011      	| 0 "" 2
 491 0670 12D0      	#NO_APP
 492 0672 1080      		move.b #-61,(%a0)
 493 0674 5282      	#APP
 494 0676 5388      	| 697 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 495 0678 60EA      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 496               	| 0 "" 2
 497 067a 780A      	#NO_APP
 498 067c 608A      		move.b #0,(%a1)
 499               	#APP
 500 067e 7600      	| 697 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 501 0680 6094      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 502               	| 0 "" 2
 503 0682 260E      	#NO_APP
 504 0684 60AA      		move.b #27,(%a0)
 505               	#APP
 506               	| 699 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 507 0686 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 507      FFFF FEE0 
 507      67F6 
 508 0690 11FC 000A 	| 0 "" 2
 508      FEE0 
 509 0696 5282      	#NO_APP
 510 0698 6000 FEA0 		move.b #0,-190.w
 511               	#APP
 512               	| 700 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 513 069c 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 513      FFFF FEE0 
 513      67F6 
 514 06a6 11FC 000A 	| 0 "" 2
 514      FEE0 
 515 06ac 5282      	#NO_APP
 516 06ae 6000 FEAA 		move.b #1,-192.w
 517               		rts
 519 06b6 1200      		.globl	__umodsi3
 520 06b8 0601 FFE0 		.globl	__udivsi3
 521 06bc 0C01 005F 		.globl	__divsi3
 522 06c0 6214      		.align	2
68K GAS  file.s 			page 13


 524 06c2 0839 0002 	DebugPrint:
 524      FFFF FEE0 
 524      67F6 
 525 06cc 11C0 FEE0 		lea (-104,%sp),%sp
 526               		movem.l #16186,-(%sp)
 527 06d0 5282      		move.l 148(%sp),%a4
 528 06d2 6000 FED6 		move.l 152(%sp),%d2
 529               		move.l 156(%sp),%d0
 530               		lea (consoleArgs:w,%pc),%a2
 531 06d6 0839 0002 		moveq #3,%d1
 531      FFFF FEE0 
 531      67F6 
 532 06e0 11FC 0008 		cmp.l %d0,%d1
 532      FEE0 
 533 06e6 60E8      		jeq .L25
 534               		clr.l 8(%a2)
 535 06e8 1033 2800 	.L26:
 536 06ec 1200      		moveq #0,%d1
 537 06ee 0601 FFE0 		lea (44,%sp),%a3
 538 06f2 0C01 005F 	.L27:
 539 06f6 6214      		clr.b (%a3,%d1.l)
 540               		addq.l #1,%d1
 541 06f8 0839 0002 		moveq #10,%d3
 541      FFFF FEE0 
 541      67F6 
 542 0702 11C0 FEE0 		cmp.l %d1,%d3
 543               		jne .L27
 544 0706 5282      		moveq #1,%d1
 545 0708 6000 FEBE 		cmp.l %d0,%d1
 546               		jeq .L48
 547               		subq.l #2,%d0
 548 070c 0839 0002 		jne .L49
 548      FFFF FEE0 
 548      67F6 
 549 0716 11FC 0008 	.L34:
 549      FEE0 
 550 071c 60E8      		move.b -282.w,%d3
 551               		move.l (consoleArgs+4:w,%pc),%d1
 552 071e 257C 0000 		move.l (%a2),%d0
 552      00F8 0004 
 553 0726 7024      	#APP
 554 0728 D192      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 555 072a 6000 FEC4 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 556               	| 0 "" 2
 557               	#NO_APP
 558               		move.b %d0,-270.w
 559               	#APP
 560               	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 561               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 562 072e 41FA FFFE 	| 0 "" 2
 562      2008 
 563 0734 4E75      	#NO_APP
 564               		asr.w #8,%d0
 565               		move.b %d0,-272.w
 566               	#APP
 567               	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 568               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
68K GAS  file.s 			page 14


 569 0736 48E7 0038 	| 0 "" 2
 570 073a 47FA 0000 	#NO_APP
 571 073e 247C 0003 		move.b %d1,-266.w
 571      8A40 
 572 0744 49FA 0000 	#APP
 573               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 574 0748 4878 138B 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 575 074c 2F0A      	| 0 "" 2
 576 074e 4E94      	#NO_APP
 577 0750 508F      		move.b #1,-288.w
 578 0752 4878 0064 		moveq #0,%d2
 579 0756 2F00      		lea (strlen:w,%pc),%a0
 580 0758 4E94      		move.l %a0,%d4
 581 075a 508F      		move.l %a0,%a6
 582 075c 26C0      	.L29:
 583 075e 45EA 001D 		move.l %a4,-(%sp)
 584 0762 B5FC 0003 		move.l %d4,%a0
 584      C2E4 
 585 0768 66DE      		jsr (%a0)
 586 076a 41FA 0000 		addq.l #4,%sp
 587 076e 5380      		cmp.l %d0,%d2
 588 0770 2080      		jcs .L35
 589 0772 4CDF 1C00 	#APP
 590 0776 4E75      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 591               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 592               	| 0 "" 2
 593               	#NO_APP
 594               		move.b #10,-288.w
 595               		moveq #0,%d2
 596 0778 4878 01F4 	.L36:
 597 077c 2F2F 0008 		move.l %a4,-(%sp)
 598 0780 41FA 0000 		jsr (%a6)
 599 0784 4E90      		addq.l #4,%sp
 600 0786 508F      		cmp.l %d2,%d0
 601 0788 E588      		jhi .L37
 602 078a 41FA 0000 	#APP
 603 078e 2030 0800 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 604 0792 4E75      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 605               	| 0 "" 2
 606               	#NO_APP
 607               		move.b #0,-288.w
 608               		move.l (consoleArgs+4:w,%pc),%d1
 609               		move.l (%a2),%d0
 610 0794 2F0A      	#APP
 611 0796 222F 0008 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 612 079a 2001      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 613 079c E788      	| 0 "" 2
 614 079e 9081      	#NO_APP
 615 07a0 D080      		move.b %d0,-270.w
 616 07a2 2040      	#APP
 617 07a4 D1C0      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 618 07a6 45FA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 619 07aa 4878 138B 	| 0 "" 2
 620 07ae 4870 1800 	#NO_APP
 621 07b2 4E92      		asr.w #8,%d0
 622 07b4 508F      		move.b %d0,-272.w
 623 07b6 4878 0064 	#APP
68K GAS  file.s 			page 15


 624 07ba 2F00      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 625 07bc 4E92      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 626 07be 508F      	| 0 "" 2
 627 07c0 41FA 0000 	#NO_APP
 628 07c4 2200      		move.b %d1,-266.w
 629 07c6 5381      		moveq #0,%d2
 630 07c8 2081      	.L38:
 631 07ca 245F      		move.l %a4,-(%sp)
 632 07cc 4E75      		jsr (%a6)
 633               		addq.l #4,%sp
 634               		cmp.l %d0,%d2
 635               		jcs .L41
 636               	#APP
 637               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 638 07ce 307C FFE8 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 639 07d2 1010      	| 0 "" 2
 640 07d4 0200 FFBF 	#NO_APP
 641 07d8 1080      		move.b #32,-288.w
 642 07da 1010      		moveq #0,%d2
 643 07dc 0000 0001 	.L42:
 644 07e0 1080      		move.l %a3,-(%sp)
 645 07e2 4E75      		jsr (%a6)
 646               		addq.l #4,%sp
 647               		cmp.l %d2,%d0
 648               		jhi .L45
 649               	#APP
 650               	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 651 07e4 307C FFE8 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 652 07e8 1010      	| 0 "" 2
 653 07ea 0200 FFFE 	#NO_APP
 654 07ee 1080      		move.b %d3,-282.w
 655 07f0 4E75      		move.l 4(%a2),%d0
 656               		subq.l #8,%d0
 657               		jmi .L46
 658               		move.l %d0,4(%a2)
 659               	.L24:
 660               		movem.l (%sp)+,#23804
 661 07f2 4A2F 0007 		lea (104,%sp),%sp
 662 07f6 670E      		rts
 663 07f8 1038 FFE8 	.L25:
 664 07fc 0000 FF80 		moveq #1,%d3
 665               		move.l %d3,8(%a2)
 666 0800 11C0 FFE8 		moveq #0,%d0
 667 0804 4E75      		jra .L26
 668               	.L48:
 669 0806 1038 FFE8 		moveq #16,%d4
 670 080a 0200 007F 	.L28:
 671 080e 60F0      		tst.l %d2
 672               		jge .L50
 673               		move.b #45,44(%sp)
 674               		neg.l %d2
 675               		moveq #1,%d3
 676               	.L30:
 677 0810 202F 0004 		and.l #255,%d4
 678 0814 3200      		moveq #43,%d6
 679 0816 E041      		add.l %sp,%d6
 680 0818 11C1 FFEA 		lea (digits:w,%pc),%a1
68K GAS  file.s 			page 16


 681 081c 11C0 FFEC 		move.l %a1,%d7
 682 0820 11FC 0002 		lea (__modsi3:w,%pc),%a0
 682      FFE8 
 683 0826 4E75      		lea (__divsi3:w,%pc),%a1
 684               		move.l %a1,%d5
 685               	.L31:
 686               		move.l %d3,%a6
 687               		addq.l #1,%a6
 688               		move.l %d4,-(%sp)
 689 0828 1238 FFEA 		move.l %d2,-(%sp)
 690 082c 1038 FFEC 		move.l %a0,48(%sp)
 691 0830 0281 0000 		jsr (%a0)
 691      00FF 
 692 0836 E189      		addq.l #8,%sp
 693 0838 0280 0000 		move.l %d7,%a1
 693      00FF 
 694 083e D081      		move.b (%a1,%d0.l),(%a6,%d6.l)
 695 0840 4E75      		move.l %d4,-(%sp)
 696               		move.l %d2,-(%sp)
 697               		move.l %d5,%a1
 698               		jsr (%a1)
 699               		addq.l #8,%sp
 700               		move.l %d0,%d2
 701 0842 307C FFE8 		move.l 40(%sp),%a0
 702 0846 1010      		jne .L51
 703 0848 0200 FFBF 		clr.b 44(%sp,%a6.l)
 704 084c 1080      		move.l %a3,%a1
 705 084e 4E75      		lea (%a3,%d3.l),%a0
 706               	.L32:
 707               		move.l %d3,%d0
 708               		sub.l %d2,%d0
 709               		cmp.l %d2,%d0
 710               		jle .L34
 711 0850 1038 FFE8 		move.b (%a1),%d0
 712 0854 4E75      		move.b (%a0),(%a1)+
 713               		move.b %d0,(%a0)
 714               		addq.l #1,%d2
 715               		subq.l #1,%a0
 716               		jra .L32
 717               	.L49:
 718 0856 2F02      		moveq #10,%d4
 719 0858 1438 FFEA 		jra .L28
 720 085c 1038 FFEC 	.L50:
 721 0860 0282 0000 		moveq #0,%d3
 721      00FF 
 722 0866 E18A      		jra .L30
 723 0868 0280 0000 	.L51:
 723      00FF 
 724 086e D480      		move.l %a6,%d3
 725 0870 1038 FFE8 		jra .L31
 726 0874 0800 0006 	.L35:
 727 0878 6620      	#APP
 728 087a 7000      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 729 087c 4640      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 730               	| 0 "" 2
 731 087e 9082      	#NO_APP
 732 0880 2400      		move.b #10,-288.w
68K GAS  file.s 			page 17


 733 0882 4878 FFFF 		addq.l #1,%d2
 734 0886 41FA FF88 		jra .L29
 735 088a 4E90      	.L37:
 736 088c 41FA FF40 	#APP
 737 0890 4E90      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 738 0892 588F      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 739 0894 2002      	| 0 "" 2
 740 0896 241F      	#NO_APP
 741 0898 4E75      		move.b #10,-288.w
 742               		addq.l #1,%d2
 743 089a 203C 0001 		jra .L36
 743      FFFE 
 744 08a0 60DC      	.L41:
 745               		move.b (%a4,%d2.l),%d0
 746               		move.b %d0,%d1
 747               		add.b #-32,%d1
 748               		cmp.b #95,%d1
 749               		jhi .L39
 750 08a2 2F0A      	#APP
 751 08a4 4878 FFFF 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 752 08a8 41FA FF66 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 753 08ac 4E90      	| 0 "" 2
 754 08ae 4878 0001 	#NO_APP
 755 08b2 41FA FF3E 		move.b %d0,-288.w
 756 08b6 4E90      	.L40:
 757 08b8 41FA FF14 		addq.l #1,%d2
 758 08bc 4E90      		jra .L38
 759 08be 508F      	.L39:
 760 08c0 45FA FF80 	#APP
 761               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 762 08c4 4E92      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 763 08c6 60FC      	| 0 "" 2
 764               	#NO_APP
 765               		move.b #8,-288.w
 766               		jra .L40
 767               	.L45:
 768               		move.b (%a3,%d2.l),%d0
 769 08c8 48E7 203A 		move.b %d0,%d1
 770 08cc 222F 0018 		add.b #-32,%d1
 771 08d0 202F 001C 		cmp.b #95,%d1
 772 08d4 1401      		jhi .L43
 773 08d6 4881      	#APP
 774 08d8 3041      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 775 08da 43FA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 776 08de 2451      	| 0 "" 2
 777 08e0 4A02      	#NO_APP
 778 08e2 6C16      		move.b %d0,-288.w
 779 08e4 264A      	.L44:
 780 08e6 97C8      		addq.l #1,%d2
 781 08e8 204B      		jra .L42
 782 08ea 47FA 0000 	.L43:
 783 08ee 7220      	#APP
 784 08f0 D293      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 785 08f2 B288      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 786 08f4 6D16      	| 0 "" 2
 787               	#NO_APP
 788 08f6 4202      		move.b #8,-288.w
68K GAS  file.s 			page 18


 789 08f8 6012      		jra .L44
 790               	.L46:
 791 08fa D1CA      		move.l #248,4(%a2)
 792 08fc 47FA 0000 		moveq #36,%d0
 793 0900 2213      		add.l %d0,(%a2)
 794 0902 0681 FFFF 		jra .L24
 794      FE00 
 796 090a 6FEA      		.align	2
 797               		.globl	get_pc
 799 090e 4881      	get_pc:
 800 0910 3041      	#APP
 801 0912 D5C8      	| 152 "C:\src\NKC-SMEDLIBS-master\NKC_UTIL.h" 1
 802 0914 228A      		lea get_pc,%a0
 803 0916 4A02      	| 0 "" 2
 804 0918 6708      	| 153 "C:\src\NKC-SMEDLIBS-master\NKC_UTIL.h" 1
 805 091a 43FA 0000 		movel %a0,%d0
 806 091e 7201      	| 0 "" 2
 807 0920 2281      	#NO_APP
 808               		rts
 810 0926 2212      		.align	2
 811 0928 9288      		.globl	initRandomSeedCache
 813 092c 41FA 0000 	initRandomSeedCache:
 814 0930 4880      		movem.l #56,-(%sp)
 815 0932 3240      		lea (gArray:w,%pc),%a3
 816 0934 2009      		move.l #232000,%a2
 817 0936 D090      		lea (__modsi3:w,%pc),%a4
 818 0938 2080      	.L55:
 819 093a 2C7A 0000 		pea 5003.w
 820 093e 287A 0000 		move.l %a2,-(%sp)
 821 0942 7400      		jsr (%a4)
 822 0944 143A 0000 		addq.l #8,%sp
 823 0948 267A 0000 		pea 100.w
 824 094c 224A      		move.l %d0,-(%sp)
 825 094e 45FA 0000 		jsr (%a4)
 826 0952 4A92      		addq.l #8,%sp
 827 0954 6600 00A4 		move.l %d0,(%a3)+
 828 0958 422E 0021 		lea (29,%a2),%a2
 829 095c 422C 0021 		cmp.l #246500,%a2
 830 0960 19BC 0001 		jne .L55
 830      2806 
 831 0966 177C 0001 		lea (result:w,%pc),%a0
 831      0021 
 832               		subq.l #1,%d0
 833 096c 17BC 0001 		move.l %d0,(%a0)
 833      2806 
 834 0972 0C81 0000 		movem.l (%sp)+,#7168
 834      0096 
 835 0978 6E00 009A 		rts
 837               		.align	2
 838 0982 7214      		.globl	getRandomSeedCached
 840 0986 6D00 00A0 	getRandomSeedCached:
 841 098a 2081      		pea 500.w
 842               		move.l 8(%sp),-(%sp)
 843 098c 2011      		lea (__modsi3:w,%pc),%a0
 844 098e 3200      		jsr (%a0)
 845 0990 0641 0012 		addq.l #8,%sp
 846 0994 3401      		lsl.l #2,%d0
68K GAS  file.s 			page 19


 847 0996 E04A      		lea (gArray:w,%pc),%a0
 848 0998 1742 000A 		move.l (%a0,%d0.l),%d0
 849 099c 1741 000B 		rts
 851 09a4 3200      		.align	2
 852 09a6 E049      		.globl	getRandomS
 854 09ac 1940 000B 	getRandomS:
 855 09b0 2010      		move.l %a2,-(%sp)
 856 09b2 7200      		move.l 8(%sp),%d1
 857 09b4 1228 0002 		move.l %d1,%d0
 858 09b8 1941 000C 		lsl.l #3,%d0
 859 09bc 0280 0000 		sub.l %d1,%d0
 859      00FF 
 860 09c2 1940 000D 		add.l %d0,%d0
 861 09c6 1741 000C 		move.l %d0,%a0
 862 09ca 1740 000D 		add.l %d0,%a0
 863 09ce 4878 000A 		lea (__modsi3:w,%pc),%a2
 864 09d2 2F3A 0000 		pea 5003.w
 865 09d6 41FA 0000 		pea (%a0,%d1.l)
 866 09da 4E90      		jsr (%a2)
 867 09dc 508F      		addq.l #8,%sp
 868 09de 4A80      		pea 100.w
 869 09e0 6612      		move.l %d0,-(%sp)
 870 09e2 41FA 0000 		jsr (%a2)
 871 09e6 2010      		addq.l #8,%sp
 872 09e8 43FA 0000 		lea (result:w,%pc),%a0
 873 09ec B091      		move.l %d0,%d1
 874 09ee 6C04      		subq.l #1,%d1
 875 09f0 5480      		move.l %d1,(%a0)
 876 09f2 2080      		move.l (%sp)+,%a2
 877               		rts
 879 09f8 4E75      		.align	2
 880               		.globl	Timer_run
 882 0a00 197C 0001 	Timer_run:
 882      0021 
 883 0a06 19BC 0001 		move.w #-24,%a0
 883      2806 
 884 0a0c 422B 0021 		move.b (%a0),%d0
 885 0a10 6000 FF5A 		and.b #-65,%d0
 886               		move.b %d0,(%a0)
 887 0a14 0C81 0000 		move.b (%a0),%d0
 887      0169 
 888 0a1a 6F00 FF66 		or.b #1,%d0
 889 0a1e 22BC 0000 		move.b %d0,(%a0)
 889      016A 
 890 0a24 6000 FF5C 		rts
 892 0a28 0C80 0000 		.align	2
 892      00D7 
 893 0a2e 6F00 FF5C 		.globl	Timer_stop
 895 0a38 6000 FF52 	Timer_stop:
 896               		move.w #-24,%a0
 897               		move.b (%a0),%d0
 898               		and.b #-2,%d0
 899               		move.b %d0,(%a0)
 900               		rts
 902               		.align	2
 903               		.globl	Timer_enable_interrupt
 905               	Timer_enable_interrupt:
68K GAS  file.s 			page 20


 906               		tst.b 7(%sp)
 907 0a3e 4E75      		jeq .L62
 908               		move.b -24.w,%d0
 909               		or.b #-128,%d0
 910               	.L64:
 911               		move.b %d0,-24.w
 912               		rts
 913 0a40 2F0A      	.L62:
 914 0a42 203C 0000 		move.b -24.w,%d0
 914      2EE0 
 915 0a48 90AF 0008 		and.b #127,%d0
 916 0a4c 720A      		jra .L64
 918 0a50 45FA 0000 		.align	2
 919 0a54 4878 0FA0 		.globl	Timer_load
 921 0a5a 4E92      	Timer_load:
 922 0a5c 508F      		move.l 4(%sp),%d0
 923 0a5e 0280 8000 		move.w %d0,%d1
 923      00FF 
 924 0a64 6C0A      		asr.w #8,%d1
 925 0a66 5380      		move.b %d1,-22.w
 926 0a68 72FF      		move.b %d0,-20.w
 927 0a6a 4601      		move.b #2,-24.w
 928 0a6c 8081      		rts
 930               		.align	2
 931 0a70 D080      		.globl	Timer_read
 933 0a74 41FA 0000 	Timer_read:
 934 0a78 2030 0800 		move.b -22.w,%d1
 935 0a7c 2200      		move.b -20.w,%d0
 936 0a7e D280      		and.l #255,%d1
 937 0a80 D281      		lsl.l #8,%d1
 938 0a82 D280      		and.l #255,%d0
 939 0a84 E989      		add.l %d1,%d0
 940 0a86 4878 03E8 		rts
 942 0a8c 4E92      		.align	2
 943 0a8e 508F      		.globl	Timer_clear_overrun
 945 0a96 245F      	Timer_clear_overrun:
 946 0a98 4E75      		move.w #-24,%a0
 947               		move.b (%a0),%d0
 948               		and.b #-65,%d0
 949               		move.b %d0,(%a0)
 950               		rts
 952 0a9a 2F0A      		.align	2
 953 0a9c 2F02      		.globl	Timer_read_ctrl
 955 0aa2 222F 0010 	Timer_read_ctrl:
 956 0aa6 226F 0014 		move.b -24.w,%d0
 957 0aaa 7000      		rts
 959 0ab0 E188      		.align	2
 960 0ab2 8029 000B 		.globl	Timer_lap
 962 0ab8 45E8 FFF0 	Timer_lap:
 963 0abc B48A      		move.l %d2,-(%sp)
 964 0abe 6D32      		move.b -22.w,%d2
 965 0ac0 41E8 0010 		move.b -20.w,%d0
 966 0ac4 7000      		and.l #255,%d2
 967 0ac6 B488      		lsl.l #8,%d2
 968 0ac8 6E22      		and.l #255,%d0
 969 0aca 1029 000C 		add.l %d0,%d2
 970 0ace E188      		move.b -24.w,%d0
68K GAS  file.s 			page 21


 971 0ad0 8029 000D 		btst #6,%d0
 972 0ad4 3040      		jne .L70
 973 0ad6 43E8 FFF6 		moveq #0,%d0
 974 0ada B3C1      		not.w %d0
 975 0adc 6E14      	.L72:
 976 0ade 41E8 000A 		sub.l %d2,%d0
 977 0ae2 B1C1      		move.l %d0,%d2
 978 0ae4 5CC0      		pea -1.w
 979 0ae6 4880      		lea (Timer_load:w,%pc),%a0
 980 0ae8 48C0      		jsr (%a0)
 981 0aea 4480      		lea (Timer_run:w,%pc),%a0
 982               		jsr (%a0)
 983 0aec 241F      		addq.l #4,%sp
 984 0aee 245F      		move.l %d2,%d0
 985 0af0 4E75      		move.l (%sp)+,%d2
 986               		rts
 987 0af2 7000      	.L70:
 988 0af4 60F6      		move.l #131070,%d0
 989               		jra .L72
 991               		.align	2
 992               		.globl	Timer_test_interrupt
 994 0af6 203A 0000 	Timer_test_interrupt:
 995 0afa 4880      		move.l %a2,-(%sp)
 996 0afc 3040      		pea -1.w
 997 0afe 2F08      		lea (Timer_load:w,%pc),%a0
 998 0b00 42A7      		jsr (%a0)
 999 0b02 41FA FDC4 		pea 1.w
 1000 0b06 4E90      		lea (Timer_enable_interrupt:w,%pc),%a0
 1001 0b08 508F      		jsr (%a0)
 1002 0b0a 4E75      		lea (Timer_run:w,%pc),%a0
 1003               		jsr (%a0)
 1004               		addq.l #8,%sp
 1005               		lea (Timer_clear_overrun:w,%pc),%a2
 1006               	.L74:
 1007               		jsr (%a2)
 1008 0b0c 203A 0000 		jra .L74
 1010 0b12 4880      		.align	2
 1011 0b14 3040      		.globl	movePlayer
 1013 0b18 42A7      	movePlayer:
 1014 0b1a 41FA FDAC 		movem.l #8250,-(%sp)
 1015 0b1e 4E90      		move.l 24(%sp),%d1
 1016 0b20 508F      		move.l 28(%sp),%d0
 1017 0b22 4E75      		move.b %d1,%d2
 1018               		ext.w %d1
 1019               		move.w %d1,%a0
 1020               		lea (gXPosWorld:w,%pc),%a1
 1021               		move.l (%a1),%a2
 1022               		tst.b %d2
 1023 0b24 41FA 0000 		jge .L76
 1024 0b28 4290      		move.l %a2,%a3
 1025 0b2a 42A7      		sub.l %a0,%a3
 1026 0b2c 203A 0000 		move.l %a3,%a0
 1027 0b30 D000      		lea (gXPosWorldMin:w,%pc),%a3
 1028 0b32 4880      		moveq #32,%d1
 1029 0b34 3040      		add.l (%a3),%d1
 1030 0b36 2F08      		cmp.l %a0,%d1
 1031 0b38 41FA FD8E 		jlt .L77
68K GAS  file.s 			page 22


 1032 0b3c 4E90      	.L89:
 1033 0b3e 508F      		clr.b %d2
 1034 0b40 4E75      		jra .L77
 1035               	.L76:
 1036               		add.l %a2,%a0
 1037               		lea (gXPosWorldMax:w,%pc),%a3
 1038               		move.l (%a3),%d1
 1039               		add.l #-512,%d1
 1040 0b42 41FA 0000 		cmp.l %a0,%d1
 1041 0b46 7001      		jle .L89
 1042 0b48 2080      	.L77:
 1043 0b4a 42A7      		move.b %d2,%d1
 1044 0b4c 203A 0000 		ext.w %d1
 1045 0b50 4400      		move.w %d1,%a0
 1046 0b52 D000      		add.l %a0,%a2
 1047 0b54 4880      		move.l %a2,(%a1)
 1048 0b56 3040      		tst.b %d2
 1049 0b58 2F08      		jeq .L78
 1050 0b5a 41FA FD6C 		lea (gTerrainIsDirty:w,%pc),%a1
 1051 0b5e 4E90      		moveq #1,%d1
 1052 0b60 508F      		move.l %d1,(%a1)
 1053 0b62 4E75      	.L78:
 1054               		lea (gXPosPlayer:w,%pc),%a2
 1055               		move.l (%a2),%d1
 1056               		sub.l %a0,%d1
 1057               		move.l %d1,(%a2)
 1058               		lea (gYPosPlayer:w,%pc),%a0
 1059 0b64 41FA 0000 		ext.w %d0
 1060 0b68 7001      		move.w %d0,%a1
 1061 0b6a 2080      		move.l %a1,%d0
 1062 0b6c 203A 0000 		add.l (%a0),%d0
 1063 0b70 1200      		move.l %d0,(%a0)
 1064 0b72 4881      		move.l (gPlayer:w,%pc),%a6
 1065 0b74 3041      		move.l (gPlayerThrustRight:w,%pc),%a4
 1066 0b76 2F08      		moveq #0,%d2
 1067 0b78 4400      		move.b (NKClib_page:w,%pc),%d2
 1068 0b7a D000      		move.l (gPlayerThrustLeft:w,%pc),%a3
 1069 0b7c 4880      		move.l %a2,%a1
 1070 0b7e 3040      		lea (gDirection:w,%pc),%a2
 1071 0b80 2F08      		tst.l (%a2)
 1072 0b82 41FA FD44 		jne .L79
 1073 0b86 4E90      		clr.b 33(%a6)
 1074 0b88 508F      		clr.b 33(%a4)
 1075 0b8a 4E75      		move.b #1,6(%a4,%d2.l)
 1076               		move.b #1,33(%a3)
 1077               	.L90:
 1078               		move.b #1,6(%a3,%d2.l)
 1079               		cmp.l #150,%d1
 1080               		jgt .L81
 1081 0b8c 41FA 0000 		move.l #150,(%a1)
 1082 0b90 4290      	.L82:
 1083 0b92 203A 0000 		moveq #20,%d1
 1084 0b96 1200      		cmp.l %d0,%d1
 1085 0b98 4881      		jlt .L83
 1086 0b9a 3041      		move.l %d1,(%a0)
 1087 0b9c 2F08      	.L84:
 1088 0b9e D000      		move.l (%a1),%d0
68K GAS  file.s 			page 23


 1089 0ba0 4880      		move.w %d0,%d1
 1090 0ba2 3040      		add.w #18,%d1
 1091 0ba4 2F08      		move.w %d1,%d2
 1092 0ba6 41FA FD20 		lsr.w #8,%d2
 1093 0baa 4E90      		move.b %d2,10(%a3)
 1094 0bac 508F      		move.b %d1,11(%a3)
 1095 0bae 4E75      		add.w #-18,%d0
 1096               		move.w %d0,%d1
 1097               		lsr.w #8,%d1
 1098               		move.b %d1,10(%a4)
 1099               		move.b %d0,11(%a4)
 1100               		move.l (%a0),%d0
 1101 0bb0 41FA 0000 		moveq #0,%d1
 1102 0bb4 7001      		move.b 2(%a0),%d1
 1103 0bb6 2080      		move.b %d1,12(%a4)
 1104 0bb8 103A 0000 		and.l #255,%d0
 1105 0bbc 4400      		move.b %d0,13(%a4)
 1106 0bbe 1200      		move.b %d1,12(%a3)
 1107 0bc0 4881      		move.b %d0,13(%a3)
 1108 0bc2 3041      		pea 10.w
 1109 0bc4 2F08      		move.l (gTick:w,%pc),-(%sp)
 1110 0bc6 D000      		lea (__modsi3:w,%pc),%a0
 1111 0bc8 4880      		jsr (%a0)
 1112 0bca 3040      		addq.l #8,%sp
 1113 0bcc 2F08      		tst.l %d0
 1114 0bce 41FA FCF8 		jne .L75
 1115 0bd2 4E90      		lea (gSpaceshipSpeed:w,%pc),%a0
 1116 0bd4 508F      		move.l (%a0),%d0
 1117 0bd6 4E75      		lea (gMaxSpaceshipSpeed:w,%pc),%a1
 1118               		cmp.l (%a1),%d0
 1119               		jge .L75
 1120               		addq.l #2,%d0
 1121               		move.l %d0,(%a0)
 1122               	.L75:
 1123 0bd8 41FA 0000 		movem.l (%sp)+,#23556
 1124 0bdc 4290      		rts
 1125 0bde 103A 0000 	.L79:
 1126 0be2 1200      		move.b #1,33(%a6)
 1127 0be4 4401      		move.b #1,33(%a4)
 1128 0be6 4881      		move.b #1,6(%a4,%d2.l)
 1129 0be8 3041      		clr.b 33(%a3)
 1130 0bea 2F08      		jra .L90
 1131 0bec D000      	.L81:
 1132 0bee 4880      		cmp.l #361,%d1
 1133 0bf0 3040      		jle .L82
 1134 0bf2 2F08      		move.l #362,(%a1)
 1135 0bf4 41FA FCD2 		jra .L82
 1136 0bf8 4E90      	.L83:
 1137 0bfa 508F      		cmp.l #215,%d0
 1138 0bfc 4E75      		jle .L84
 1139               		move.l #216,(%a0)
 1140               		jra .L84
 1142               		.align	2
 1143               		.globl	printDebug
 1145 0c02 2F3A 0000 	printDebug:
 1146 0c06 41FA 0000 		rts
 1148 0c0c 508F      		.align	2
68K GAS  file.s 			page 24


 1149 0c0e 4A80      		.globl	debugCheck
 1151 0c12 41FA 0000 	debugCheck:
 1152 0c16 2010      		rts
 1154 0c1a B280      		.align	2
 1155 0c1c 6C04      		.globl	getSinPathY
 1157 0c20 2080      	getSinPathY:
 1158               		move.l %a2,-(%sp)
 1159 0c22 207A 0000 		move.l #12000,%d0
 1160 0c26 117C 0001 		sub.l 8(%sp),%d0
 1160      0021 
 1161 0c2c 7000      		moveq #10,%d1
 1162 0c2e 103A 0000 		lsl.l %d1,%d0
 1163 0c32 11BC 0001 		lea (__divsi3:w,%pc),%a2
 1163      0806 
 1164 0c38 207A 0000 		pea 4000.w
 1165 0c3c 117C 0001 		move.l %d0,-(%sp)
 1165      0021 
 1166 0c42 11BC 0001 		jsr (%a2)
 1166      0806 
 1167 0c48 4E75      		addq.l #8,%sp
 1168               		and.l #-2147483393,%d0
 1169               		jge .L94
 1170               		subq.l #1,%d0
 1171               		moveq #-1,%d1
 1172               		not.b %d1
 1173               		or.l %d1,%d0
 1174 0c4a 1038 FE60 		addq.l #1,%d0
 1175 0c4e 1238 FE62 	.L94:
 1176 0c52 1238 FED0 		add.l %d0,%d0
 1177 0c56 0C01 FF80 		add.l %d0,%d0
 1178 0c5a 6204      		lea (sine_table:w,%pc),%a0
 1179 0c5c 1238 FED2 		move.l (%a0,%d0.l),%d0
 1180               		move.l %d0,%d1
 1181 0c60 1238 FED0 		add.l %d0,%d1
 1182 0c64 0C01 FF80 		add.l %d1,%d1
 1183 0c68 620C      		add.l %d0,%d1
 1184 0c6a 1238 FED2 		lsl.l #4,%d1
 1185               		pea 1000.w
 1186 0c6e 0800 0004 		move.l %d1,-(%sp)
 1187 0c72 66D6      		jsr (%a2)
 1188 0c74 6006      		addq.l #8,%sp
 1189               		add.l #128,%d0
 1190 0c76 0C01 FFA0 		move.l (%sp)+,%a2
 1191 0c7a 66F2      		rts
 1193 0c7c 4E75      		.align	2
 1194               		.globl	pointInDynOby
 1196               	pointInDynOby:
 1197               		move.l %a2,-(%sp)
 1198 0000 4C65 7665 		move.l %d2,-(%sp)
 1198      6C00 
 1199               		move.l 12(%sp),%d2
 1200               		move.l 16(%sp),%d1
 1201               		move.l 20(%sp),%a1
 1202               		moveq #0,%d0
 1203               		move.b 10(%a1),%d0
 1204 0c7e 4FEF FFEC 		lsl.l #8,%d0
 1205 0c82 48E7 3F3A 		or.b 11(%a1),%d0
68K GAS  file.s 			page 25


 1206 0c86 7202      		move.w %d0,%a0
 1207 0c88 2F41 0034 		lea (-16,%a0),%a2
 1208 0c8c 41FA 0000 		cmp.l %a2,%d2
 1209 0c90 2F48 0030 		jlt .L99
 1210 0c94 41FA 0000 		lea (16,%a0),%a0
 1211 0c98 2A08      		moveq #0,%d0
 1212 0c9a 41FA 0000 		cmp.l %a0,%d2
 1213 0c9e 2F48 0038 		jgt .L95
 1214               		move.b 12(%a1),%d0
 1215               		lsl.l #8,%d0
 1216 0ca2 0839 0002 		or.b 13(%a1),%d0
 1216      FFFF FEE0 
 1216      67F6 
 1217 0cac 11FC 0005 		move.w %d0,%a0
 1217      FF40 
 1218 0cb2 45FA 0000 		lea (-10,%a0),%a1
 1219 0cb6 302A 0002 		cmp.l %d1,%a1
 1220 0cba 5340      		jgt .L99
 1221               		lea (10,%a0),%a0
 1222 0cbc 0839 0002 		cmp.l %d1,%a0
 1222      FFFF FEE0 
 1222      67F6 
 1223 0cc6 2C3C FFFF 		sge %d0
 1223      FEF2 
 1224 0ccc 11FC 0001 		ext.w %d0
 1224      FEF2 
 1225               		ext.l %d0
 1226 0cd2 0839 0002 		neg.l %d0
 1226      FFFF FEE0 
 1226      67F6 
 1227 0cdc 263C FFFF 	.L95:
 1227      FEF0 
 1228 0ce2 11FC 0000 		move.l (%sp)+,%d2
 1228      FEF0 
 1229               		move.l (%sp)+,%a2
 1230 0ce8 0839 0002 		rts
 1230      FFFF FEE0 
 1230      67F6 
 1231 0cf2 283C FFFF 	.L99:
 1231      FEF6 
 1232 0cf8 2044      		moveq #0,%d0
 1233 0cfa 1080      		jra .L95
 1235 0cfe 5380      		.align	2
 1236 0d00 2F00      		.globl	doJoystickUp
 1238 0d06 4DFA F35C 	doJoystickUp:
 1239 0d0a 4E96      		move.l (gSpaceshipSpeed:w,%pc),%d0
 1240 0d0c 49FA 0000 		ext.w %d0
 1241 0d10 322A 0002 		move.w %d0,%a0
 1242 0d14 D26C 0002 		move.l %a0,-(%sp)
 1243 0d18 47FA 0000 		clr.l -(%sp)
 1244 0d1c 302B 0002 		lea (movePlayer:w,%pc),%a0
 1245 0d20 5340      		jsr (%a0)
 1246               		addq.l #8,%sp
 1247 0d22 0839 0002 		rts
 1247      FFFF FEE0 
 1247      67F6 
 1249 0d2e 1080      		.align	2
68K GAS  file.s 			page 26


 1250               		.globl	doJoystickDown
 1252 0d3a E040      	doJoystickDown:
 1253 0d3c 2043      		move.l (gSpaceshipSpeed:w,%pc),%d0
 1254 0d3e 1080      		neg.b %d0
 1255               		ext.w %d0
 1256 0d40 0839 0002 		move.w %d0,%a0
 1256      FFFF FEE0 
 1256      67F6 
 1257 0d4a 2044      		move.l %a0,-(%sp)
 1258 0d4c 1081      		clr.l -(%sp)
 1259 0d4e 2012      		lea (movePlayer:w,%pc),%a0
 1260 0d50 D094      		jsr (%a0)
 1261 0d52 2F00      		addq.l #8,%sp
 1262 0d54 41FA 0000 		rts
 1264 0d5a 2253      		.align	2
 1265 0d5c D3D0      		.globl	doJoystickRight
 1267 0d62 4E96      	doJoystickRight:
 1268 0d64 2212      		lea (gDirection:w,%pc),%a0
 1269 0d66 302B 0002 		clr.l (%a0)
 1270 0d6a 5340      		clr.l -(%sp)
 1271               		move.l (gSpaceshipSpeed:w,%pc),%d0
 1272 0d6c 0839 0002 		add.b %d0,%d0
 1272      FFFF FEE0 
 1272      67F6 
 1273 0d76 2046      		ext.w %d0
 1274 0d78 1080      		move.w %d0,%a0
 1275               		move.l %a0,-(%sp)
 1276 0d7a 0839 0002 		lea (movePlayer:w,%pc),%a0
 1276      FFFF FEE0 
 1276      67F6 
 1277 0d84 E040      		jsr (%a0)
 1278 0d86 2043      		addq.l #8,%sp
 1279 0d88 1080      		rts
 1281 0d8a 0839 0002 		.align	2
 1281      FFFF FEE0 
 1281      67F6 
 1282 0d94 2044      		.globl	doJoystickLeft
 1284 0d98 2012      	doJoystickLeft:
 1285 0d9a D094      		lea (gDirection:w,%pc),%a0
 1286 0d9c 2F00      		moveq #1,%d0
 1287 0d9e 2213      		move.l %d0,(%a0)
 1288 0da0 5381      		clr.l -(%sp)
 1289 0da2 2F01      		move.l (gSpaceshipSpeed:w,%pc),%d0
 1290 0da4 4E96      		neg.b %d0
 1291 0da6 2212      		add.b %d0,%d0
 1292 0da8 302B 0002 		ext.w %d0
 1293 0dac 5540      		move.w %d0,%a0
 1294               		move.l %a0,-(%sp)
 1295 0dae 0839 0002 		lea (movePlayer:w,%pc),%a0
 1295      FFFF FEE0 
 1295      67F6 
 1296 0db8 2046      		jsr (%a0)
 1297 0dba 1080      		addq.l #8,%sp
 1298               		rts
 1300 0dc6 E040      		.align	2
 1301 0dc8 2043      		.globl	doJoystickUpLeft
 1303               	doJoystickUpLeft:
68K GAS  file.s 			page 27


 1304 0dcc 0839 0002 		lea (gDirection:w,%pc),%a0
 1304      FFFF FEE0 
 1304      67F6 
 1305 0dd6 2044      		moveq #1,%d0
 1306 0dd8 1081      		move.l %d0,(%a0)
 1307 0dda 2012      		move.l (gSpaceshipSpeed:w,%pc),%d0
 1308 0ddc D094      		move.b %d0,%d1
 1309 0dde 2F00      		ext.w %d1
 1310 0de0 2213      		move.w %d1,%a0
 1311 0de2 5581      		move.l %a0,-(%sp)
 1312 0de4 2F01      		neg.b %d0
 1313 0de6 4E96      		add.b %d0,%d0
 1314 0de8 2212      		ext.w %d0
 1315 0dea 302B 0002 		move.w %d0,%a0
 1316 0dee 2042      		move.l %a0,-(%sp)
 1317 0df0 D068 0002 		lea (movePlayer:w,%pc),%a0
 1318 0df4 5240      		jsr (%a0)
 1319               		addq.l #8,%sp
 1320 0df6 0839 0002 		rts
 1320      FFFF FEE0 
 1320      67F6 
 1322 0e02 1080      		.align	2
 1323               		.globl	doJoystickUpRight
 1325 0e0e E040      	doJoystickUpRight:
 1326 0e10 2043      		lea (gDirection:w,%pc),%a0
 1327 0e12 1080      		clr.l (%a0)
 1328               		move.l (gSpaceshipSpeed:w,%pc),%d0
 1329 0e14 0839 0002 		move.b %d0,%d1
 1329      FFFF FEE0 
 1329      67F6 
 1330 0e1e 2044      		ext.w %d1
 1331 0e20 1081      		move.w %d1,%a0
 1332 0e22 4FEF 0020 		move.l %a0,-(%sp)
 1333 0e26 2012      		add.b %d0,%d0
 1334 0e28 D094      		ext.w %d0
 1335 0e2a 2F00      		move.w %d0,%a0
 1336 0e2c 2253      		move.l %a0,-(%sp)
 1337 0e2e 2042      		lea (movePlayer:w,%pc),%a0
 1338 0e30 D3D0      		jsr (%a0)
 1339 0e32 4869 0001 		addq.l #8,%sp
 1340 0e36 4E96      		rts
 1342 0e3a 302B 0002 		.align	2
 1343 0e3e 2042      		.globl	doJoystickDownLeft
 1345 0e44 5440      	doJoystickDownLeft:
 1346               		lea (gDirection:w,%pc),%a0
 1347 0e46 0839 0002 		moveq #1,%d0
 1347      FFFF FEE0 
 1347      67F6 
 1348 0e50 2046      		move.l %d0,(%a0)
 1349 0e52 1080      		move.b (gSpaceshipSpeed+3:w,%pc),%d0
 1350               		neg.b %d0
 1351 0e54 0839 0002 		move.b %d0,%d1
 1351      FFFF FEE0 
 1351      67F6 
 1352 0e5e E040      		ext.w %d1
 1353 0e60 2043      		move.w %d1,%a0
 1354 0e62 1080      		move.l %a0,-(%sp)
68K GAS  file.s 			page 28


 1355               		add.b %d0,%d0
 1356 0e64 0839 0002 		ext.w %d0
 1356      FFFF FEE0 
 1356      67F6 
 1357 0e6e 2044      		move.w %d0,%a0
 1358 0e70 1081      		move.l %a0,-(%sp)
 1359 0e72 2012      		lea (movePlayer:w,%pc),%a0
 1360 0e74 D094      		jsr (%a0)
 1361 0e76 2F00      		addq.l #8,%sp
 1362 0e78 2253      		rts
 1364 0e7c D3D0      		.align	2
 1365 0e7e 4869 0002 		.globl	doJoystickDownRight
 1367               	doJoystickDownRight:
 1368 0e84 0839 0002 		lea (gDirection:w,%pc),%a0
 1368      FFFF FEE0 
 1368      67F6 
 1369 0e8e 11FC 0001 		clr.l (%a0)
 1369      FF40 
 1370 0e94 2213      		move.b (gSpaceshipSpeed+3:w,%pc),%d0
 1371 0e96 2F01      		move.b %d0,%d1
 1372 0e98 41FA F8FA 		neg.b %d1
 1373 0e9c 2E08      		ext.w %d1
 1374 0e9e 2F41 0040 		move.w %d1,%a0
 1375 0ea2 4E90      		move.l %a0,-(%sp)
 1376 0ea4 E480      		add.b %d0,%d0
 1377 0ea6 2F14      		ext.w %d0
 1378 0ea8 2040      		move.w %d0,%a0
 1379 0eaa 4868 000F 		move.l %a0,-(%sp)
 1380 0eae 206F 004C 		lea (movePlayer:w,%pc),%a0
 1381 0eb2 4E90      		jsr (%a0)
 1382 0eb4 508F      		addq.l #8,%sp
 1383 0eb6 4878 0064 		rts
 1385 0ebc 2045      		.align	2
 1386 0ebe 4E90      		.globl	doJoystickNothing
 1388               	doJoystickNothing:
 1389 0ec2 0839 0002 		pea 5.w
 1389      FFFF FEE0 
 1389      67F6 
 1390 0ecc 222F 0048 		move.l (gTick:w,%pc),-(%sp)
 1391 0ed0 2046      		lea (__modsi3:w,%pc),%a0
 1392 0ed2 1081      		jsr (%a0)
 1393               		addq.l #8,%sp
 1394 0ed4 0839 0002 		tst.l %d0
 1394      FFFF FEE0 
 1394      67F6 
 1395 0ede E041      		jne .L109
 1396 0ee0 2043      		lea (gSpaceshipSpeed:w,%pc),%a0
 1397 0ee2 1081      		move.l (%a0),%d0
 1398               		moveq #2,%d1
 1399 0ee4 0839 0002 		cmp.l %d0,%d1
 1399      FFFF FEE0 
 1399      67F6 
 1400 0eee 2044      		jge .L109
 1401 0ef0 1080      		subq.l #1,%d0
 1402               		move.l %d0,(%a0)
 1403 0ef2 0839 0002 	.L109:
 1403      FFFF FEE0 
68K GAS  file.s 			page 29


 1403      67F6 
 1404 0efc 11FC 0002 		move.l (gPlayerThrustRight:w,%pc),%a0
 1404      FF40 
 1405 0f02 206F 0054 		move.b #1,33(%a0)
 1406 0f06 2610      		moveq #0,%d0
 1407 0f08 4FEF 001C 		move.b (NKClib_page:w,%pc),%d0
 1408 0f0c 280B      		move.b #1,6(%a0,%d0.l)
 1409 0f0e 47FA 0000 		move.l (gPlayerThrustLeft:w,%pc),%a0
 1410               		move.b #1,33(%a0)
 1411 0f12 B693      		move.b #1,6(%a0,%d0.l)
 1412 0f14 6F00 012E 		rts
 1414 0f18 0839 0002 		.align	2
 1414      FFFF FEE0 
 1414      67F6 
 1415 0f22 11FC 0001 		.globl	waitForJoystickOrKeyboardFire
 1415      FF40 
 1417 0f28 0839 0002 	waitForJoystickOrKeyboardFire:
 1417      FFFF FEE0 
 1417      67F6 
 1418 0f32 11FC 0001 	.L115:
 1418      FEE0 
 1419 0f38 307C 0002 		move.b -416.w,%d0
 1420 0f3c 47FA 0000 		move.b -414.w,%d1
 1421 0f40 2C4B      		move.b -304.w,%d1
 1422               		cmp.b #-128,%d1
 1423 0f42 322A 0002 		jhi .L111
 1424 0f46 5241      		move.b -302.w,%d1
 1425 0f48 302B 0002 	.L111:
 1426 0f4c 0640 FFF2 		move.b -304.w,%d1
 1427               		cmp.b #-128,%d1
 1428 0f50 0839 0002 		jhi .L112
 1428      FFFF FEE0 
 1428      67F6 
 1429 0f5a 11C0 FEF2 		move.b -302.w,%d1
 1430               	.L113:
 1431 0f5e 0839 0002 		btst #4,%d0
 1431      FFFF FEE0 
 1431      67F6 
 1432 0f68 E040      		jne .L115
 1433 0f6a 11C0 FEF0 		jra .L110
 1434               	.L112:
 1435 0f6e 0839 0002 		cmp.b #-96,%d1
 1435      FFFF FEE0 
 1435      67F6 
 1436 0f78 327C FEF6 		jne .L113
 1437 0f7c 1281      	.L110:
 1438               		rts
 1440 0f88 11FC 0063 		.globl	__mulsi3
 1440      FEE6 
 1441               		.section	.rodata.str1.1,"aMS",@progbits,1
 1442 0f8e 0839 0002 	.LC0:
 1442      FFFF FEE0 
 1442      67F6 
 1443 0f98 11FC 000A 		.string	"Level"
 1443      FEE0 
 1444 0f9e 302A 0002 		.text
 1445 0fa2 5040      		.align	2
68K GAS  file.s 			page 30


 1446               		.globl	drawStaticGraphics
 1448 0fae 11FC FFD2 	drawStaticGraphics:
 1448      FEF2 
 1449               		lea (-20,%sp),%sp
 1450 0fb4 0839 0002 		movem.l #16186,-(%sp)
 1450      FFFF FEE0 
 1450      67F6 
 1451 0fbe 11FC 0001 		moveq #2,%d1
 1451      FEF0 
 1452               		move.l %d1,52(%sp)
 1453 0fc4 0839 0002 		lea (__mulsi3:w,%pc),%a0
 1453      FFFF FEE0 
 1453      67F6 
 1454 0fce 1280      		move.l %a0,48(%sp)
 1455               		lea (__divsi3:w,%pc),%a0
 1456 0fd0 0839 0002 		move.l %a0,%d5
 1456      FFFF FEE0 
 1456      67F6 
 1457 0fda 11FC 0031 		lea (gXPosWorldMin:w,%pc),%a0
 1457      FEE6 
 1458               		move.l %a0,56(%sp)
 1459 0fe0 0839 0002 	.L128:
 1459      FFFF FEE0 
 1459      67F6 
 1460 0fea 11FC 000A 	#APP
 1460      FEE0 
 1461 0ff0 7201      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1462 0ff2 B288      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1463 0ff4 6600 00B0 	| 0 "" 2
 1464               	#NO_APP
 1465 0ff8 0839 0002 		move.b #5,-192.w
 1465      FFFF FEE0 
 1465      67F6 
 1466 1002 11FC 0011 		lea (gRadarScreenPosY:w,%pc),%a2
 1466      FEE6 
 1467               		move.w 2(%a2),%d0
 1468 1008 0839 0002 		subq.w #1,%d0
 1468      FFFF FEE0 
 1468      67F6 
 1469 1012 11FC 0000 	#APP
 1469      FEE0 
 1470 1018 7402      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1471 101a 2F42 0028 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1472 101e 47FA 0000 	| 0 "" 2
 1473 1022 41FA F192 	#NO_APP
 1474 1026 2808      		move.l #-270,%d6
 1475 1028 41FA 0000 		move.b #1,-270.w
 1476 102c 2C08      	#APP
 1477 102e 49FA F476 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1478               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1479 1032 4243      	| 0 "" 2
 1480 1034 7E00      	#NO_APP
 1481 1036 6000 0094 		move.l #-272,%d3
 1482               		move.b #0,-272.w
 1483 103a 7201      	#APP
 1484 103c 2F41 0034 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1485 1040 6000 FC60 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
68K GAS  file.s 			page 31


 1486               	| 0 "" 2
 1487 1044 2F03      	#NO_APP
 1488 1046 2047      		move.l #-266,%d4
 1489 1048 4E90      		move.l %d4,%a0
 1490 104a 206F 003C 		move.b %d0,(%a0)
 1491 104e 2C10      		move.l (%a2),%d0
 1492 1050 E480      		subq.l #1,%d0
 1493 1052 2F14      		move.l %d0,-(%sp)
 1494 1054 2040      		pea 512.w
 1495 1056 4868 000F 		lea (GDP_DRAWTO:w,%pc),%a6
 1496 105a 206F 003C 		jsr (%a6)
 1497 105e 4E90      		lea (gRadarScreenSizeY:w,%pc),%a4
 1498 1060 508F      		move.w 2(%a2),%d1
 1499 1062 4878 0064 		add.w 2(%a4),%d1
 1500 1066 2F00      		lea (gRadarScreenPosX:w,%pc),%a3
 1501 1068 2045      		move.w 2(%a3),%d0
 1502 106a 4E90      		subq.w #1,%d0
 1503 106c 508F      	#APP
 1504 106e D092      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1505 1070 2F00      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1506 1072 2042      	| 0 "" 2
 1507 1074 2F10      	#NO_APP
 1508 1076 2003      		move.l %d6,%a0
 1509 1078 9086      		move.b %d0,(%a0)
 1510 107a 2F00      	#APP
 1511 107c 206F 0040 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1512 1080 4E90      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1513 1082 508F      	| 0 "" 2
 1514 1084 2213      	#NO_APP
 1515 1086 9286      		asr.w #8,%d0
 1516 1088 2F01      		move.l %d3,%a0
 1517 108a 2F00      		move.b %d0,(%a0)
 1518 108c 2045      	#APP
 1519 108e 4E90      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1520 1090 508F      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1521 1092 2044      	| 0 "" 2
 1522 1094 D090      	#NO_APP
 1523 1096 2F00      		move.l %d4,%a0
 1524 1098 4E96      		move.b %d1,(%a0)
 1525 109a 7040      		move.l (%a2),%d0
 1526 109c D680      		add.l (%a4),%d0
 1527 109e 4FEF 000C 		move.l %d0,-(%sp)
 1528 10a2 6000 FE6E 		lea (gRadarScreenSizeX:w,%pc),%a0
 1529               		move.l %a0,%d2
 1530 10a6 307C 0001 		move.l (%a3),%a1
 1531 10aa 6000 FE96 		add.l (%a0),%a1
 1532               		pea 1(%a1)
 1533 10ae 487A 0000 		jsr (%a6)
 1534 10b2 5440      		move.l (%a2),%d1
 1535 10b4 D043      		move.w 2(%a3),%d0
 1536 10b6 3040      		subq.w #1,%d0
 1537 10b8 2F08      	#APP
 1538 10ba 306E 0002 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1539 10be 2F08      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1540 10c0 2044      	| 0 "" 2
 1541 10c2 4E90      	#NO_APP
 1542 10c4 5287      		move.l %d6,%a0
68K GAS  file.s 			page 32


 1543 10c6 5C43      		move.b %d0,(%a0)
 1544 10c8 4FEF 000C 	#APP
 1545               	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1546 10cc 2012      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1547 10ce 7200      	| 0 "" 2
 1548 10d0 1213      	#NO_APP
 1549 10d2 E149      		asr.w #8,%d0
 1550 10d4 4841      		move.l %d3,%a0
 1551 10d6 4241      		move.b %d0,(%a0)
 1552 10d8 7400      	#APP
 1553 10da 143A 0000 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1554 10de 4842      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1555 10e0 4242      	| 0 "" 2
 1556 10e2 8481      	#NO_APP
 1557 10e4 7200      		move.l %d4,%a0
 1558 10e6 123A 0000 		move.b %d1,(%a0)
 1559 10ea E189      		move.l (%a2),%d0
 1560 10ec 8282      		add.l (%a4),%d0
 1561 10ee 7400      		move.l %d0,-(%sp)
 1562 10f0 143A 0000 		move.l (%a3),%d1
 1563 10f4 8282      		subq.l #1,%d1
 1564 10f6 BE81      		move.l %d1,-(%sp)
 1565 10f8 6DB4      		jsr (%a6)
 1566 10fa 7E00      		move.l (%a2),%d1
 1567 10fc 1E3A 0000 		move.w 2(%a3),%d0
 1568 1100 E14F      		subq.w #2,%d0
 1569 1102 4847      	#APP
 1570 1104 4247      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1571 1106 7200      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1572 1108 123A 0000 	| 0 "" 2
 1573 110c 4841      	#NO_APP
 1574 110e 4241      		move.l %d6,%a0
 1575 1110 8E81      		move.b %d0,(%a0)
 1576 1112 7200      	#APP
 1577 1114 123A 0000 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1578 1118 E189      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1579 111a 8287      	| 0 "" 2
 1580 111c 7E00      	#NO_APP
 1581 111e 1E3A 0000 		asr.w #8,%d0
 1582 1122 2046      		move.l %d3,%a0
 1583 1124 20BC 0000 		move.b %d0,(%a0)
 1583      01AE 
 1584 112a 5080      	#APP
 1585 112c 2140 0004 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1586 1130 42A8 0008 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1587 1134 42A7      	| 0 "" 2
 1588 1136 8E81      	#NO_APP
 1589 1138 2F07      		move.l %d4,%a0
 1590 113a 487A 0000 		move.b %d1,(%a0)
 1591 113e 4E94      		move.l (%a2),%d0
 1592 1140 4FEF 000C 		add.l (%a4),%d0
 1593 1144 7001      		move.l %d0,-(%sp)
 1594 1146 B0AF 0028 		move.l (%a3),%d1
 1595 114a 670A      		subq.l #2,%d1
 1596 114c 7201      		move.l %d1,-(%sp)
 1597 114e 2F41 0028 		jsr (%a6)
 1598 1152 6000 FEDE 		move.l (%a2),%d1
68K GAS  file.s 			page 33


 1599               		move.w 2(%a3),%d0
 1600               		move.l %d2,%a0
 1601 1156 0839 0002 		add.w 2(%a0),%d0
 1601      FFFF FEE0 
 1601      67F6 
 1602 1160 11FC 0000 		addq.w #1,%d0
 1602      FEE0 
 1603               	#APP
 1604 1166 0839 0002 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1604      FFFF FEE0 
 1604      67F6 
 1605 1170 11FC 0011 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1605      FEE6 
 1606 1176 7401      	| 0 "" 2
 1607 1178 B4AF 0034 	#NO_APP
 1608 117c 6600 FEBC 		move.l %d6,%a0
 1609 1180 4CDF 5CFC 		move.b %d0,(%a0)
 1610 1184 4FEF 0014 	#APP
 1611 1188 4E75      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1612               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1613               	| 0 "" 2
 1614               	#NO_APP
 1615               		asr.w #8,%d0
 1616               		move.l %d3,%a0
 1617 118a 48E7 3C30 		move.b %d0,(%a0)
 1618 118e 43FA 0000 	#APP
 1619 1192 7400      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1620 1194 2449      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1621 1196 41FA 0000 	| 0 "" 2
 1622 119a 2208      	#NO_APP
 1623 119c 2A08      		move.l %d4,%a0
 1624 119e 4245      		move.b %d1,(%a0)
 1625 11a0 4845      		lea (32,%sp),%sp
 1626 11a2 E04D      		move.l (%a2),%d0
 1627 11a4 2808      		add.l (%a4),%d0
 1628 11a6 4244      		move.l %d0,-(%sp)
 1629 11a8 4844      		move.l (%a3),%a1
 1630 11aa 7000      		move.l %d2,%a0
 1631 11ac 4600      		add.l (%a0),%a1
 1632 11ae C880      		pea 1(%a1)
 1633 11b0 2608      		jsr (%a6)
 1634 11b2 E08B      		move.l (%a2),%d1
 1635 11b4 C680      		move.w 2(%a3),%d0
 1636 11b6 C280      		move.l %d2,%a0
 1637               		add.w 2(%a0),%d0
 1638 11b8 4211      		addq.w #2,%d0
 1639 11ba 4229 0005 	#APP
 1640 11be 4229 0006 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1641 11c2 4229 0007 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1642 11c6 4229 0008 	| 0 "" 2
 1643 11ca 4229 0009 	#NO_APP
 1644 11ce 2042      		move.l %d6,%a0
 1645 11d0 D1C2      		move.b %d0,(%a0)
 1646 11d2 D1C8      	#APP
 1647 11d4 2008      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1648 11d6 D082      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1649 11d8 E788      	| 0 "" 2
68K GAS  file.s 			page 34


 1650 11da 2040      	#NO_APP
 1651 11dc D1C2      		asr.w #8,%d0
 1652 11de D1C8      		move.l %d3,%a0
 1653 11e0 D1C2      		move.b %d0,(%a0)
 1654 11e2 41F2 8800 	#APP
 1655 11e6 47E8 000A 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1656 11ea 4213      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1657 11ec 4228 000B 	| 0 "" 2
 1658 11f0 47E8 000C 	#NO_APP
 1659 11f4 4213      		move.l %d4,%a0
 1660 11f6 4228 000D 		move.b %d1,(%a0)
 1661 11fa 4228 003F 		move.l (%a2),%d0
 1662 11fe 4228 0040 		add.l (%a4),%d0
 1663 1202 4228 0043 		move.l %d0,-(%sp)
 1664 1206 4228 0044 		move.l (%a3),%a1
 1665 120a 4228 0041 		move.l %d2,%a0
 1666 120e 4228 0042 		add.l (%a0),%a1
 1667 1212 4228 0045 		pea 2(%a1)
 1668 1216 4228 0046 		jsr (%a6)
 1669 121a 47E8 000E 	#APP
 1670 121e 4213      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1671 1220 4228 000F 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1672 1224 47E8 0010 	| 0 "" 2
 1673 1228 4213      	#NO_APP
 1674 122a 4228 0011 		move.b #1,-192.w
 1675 122e 4229 001C 		move.l (%a3),%d1
 1676 1232 4228 001D 		move.l %d1,-(%sp)
 1677 1236 4228 001E 		lea (getRandomS:w,%pc),%a0
 1678 123a 4228 001F 		move.l %a0,%d7
 1679 123e 4228 0020 		move.l %d1,64(%sp)
 1680 1242 4229 001A 		jsr (%a0)
 1681 1246 4229 0021 		asr.l #2,%d0
 1682 124a 1145 0047 		move.l (%a4),-(%sp)
 1683 124e 1144 0048 		move.l %d0,%a0
 1684 1252 1143 0049 		pea 15(%a0)
 1685 1256 1141 004A 		move.l 76(%sp),%a0
 1686 125a 1145 004B 		jsr (%a0)
 1687 125e 1144 004C 		addq.l #8,%sp
 1688 1262 1143 004D 		pea 100.w
 1689 1266 1141 004E 		move.l %d0,-(%sp)
 1690 126a 5282      		move.l %d5,%a0
 1691 126c 43E9 0053 		jsr (%a0)
 1692 1270 0C82 0000 		add.l (%a2),%d0
 1692      0096 
 1693 1276 6600 FF40 	#APP
 1694 127a 1545 0022 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1695 127e 1544 0023 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1696 1282 1543 0024 	| 0 "" 2
 1697 1286 1541 0025 	#NO_APP
 1698 128a 1545 0079 		move.l 72(%sp),%d1
 1699 128e 1544 007A 		move.l %d6,%a0
 1700 1292 1543 007B 		move.b %d1,(%a0)
 1701 1296 1541 007C 	#APP
 1702 129a 41FA 0000 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1703 129e 4290      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1704 12a0 4CDF 0C3C 	| 0 "" 2
 1705 12a4 4E75      	#NO_APP
68K GAS  file.s 			page 35


 1706               		asr.w #8,%d1
 1707               		move.l %d3,%a0
 1708               		move.b %d1,(%a0)
 1709               	#APP
 1710               	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1711 12a6 227A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1712 12aa 41FA 0000 	| 0 "" 2
 1713 12ae 7200      	#NO_APP
 1714 12b0 7000      		move.l %d4,%a0
 1715               		move.b %d0,(%a0)
 1716 12b2 B289      	#APP
 1717 12b4 6D02      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1718 12b6 4E75      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1719               	| 0 "" 2
 1720 12b8 0C10 0004 	#NO_APP
 1721 12bc 6602      		move.b #2,-192.w
 1722 12be 5280      		move.l 84(%sp),%a0
 1723               		move.l (%a0),%d3
 1724 12c0 5281      		lea (28,%sp),%sp
 1725 12c2 41E8 0053 		move.l %a3,%d4
 1726 12c6 60EA      		lea (gXPosWorldMax:w,%pc),%a3
 1727               	.L121:
 1728               		cmp.l (%a3),%d3
 1729               		jle .L122
 1730               	#APP
 1731               	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1732 12c8 48E7 3E3A 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1733 12cc 47FA 0000 	| 0 "" 2
 1734 12d0 2613      	#NO_APP
 1735 12d2 45FA 0000 		move.b #1,-192.w
 1736 12d6 7A00      	#APP
 1737 12d8 2C0A      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1738 12da 2803      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1739 12dc 5384      	| 0 "" 2
 1740 12de 4DFA 0000 	#NO_APP
 1741 12e2 49FA 0000 		move.b #1,-288.w
 1742               		move.w #2,%a0
 1743 12e6 BA84      		lea (gNoOfLivesSpaceshipXPos:w,%pc),%a3
 1744 12e8 6C28      		move.l %a3,%a6
 1745 12ea 5285      	.L123:
 1746 12ec 4A12      		move.w 2(%a2),%d1
 1747 12ee 6664      		addq.w #1,%d1
 1748 12f0 2005      		move.w 2(%a3),%d0
 1749 12f2 6002      		add.w #-14,%d0
 1750               	#APP
 1751 12f4 5280      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1752               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1753 12f6 2400      	| 0 "" 2
 1754 12f8 D480      	#NO_APP
 1755 12fa D482      		move.b %d0,-270.w
 1756 12fc D480      	#APP
 1757 12fe E78A      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1758 1300 D480      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1759 1302 D482      	| 0 "" 2
 1760 1304 D480      	#NO_APP
 1761 1306 2046      		asr.w #8,%d0
 1762 1308 4A30 2800 		move.b %d0,-272.w
68K GAS  file.s 			page 36


 1763 130c 6628      	#APP
 1764 130e B680      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1765 1310 6CE2      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1766               	| 0 "" 2
 1767 1312 41FA 0000 	#NO_APP
 1768 1316 4201      		move.w #-266,%a1
 1769 1318 706A      		move.b %d1,(%a1)
 1770 131a 4600      	#APP
 1771               	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1772 131c 2240      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1773 131e 5389      	| 0 "" 2
 1774 1320 41E8 FFAD 	#NO_APP
 1775 1324 4A28 0053 		move.b #99,-282.w
 1776 1328 6730      	#APP
 1777 132a 4A01      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1778 132c 6702      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1779 132e 2683      	| 0 "" 2
 1780               	#NO_APP
 1781 1330 4CDF 5C7C 		move.b #10,-288.w
 1782 1334 4E75      		move.w 2(%a2),%d0
 1783               		addq.w #8,%d0
 1784 1336 B680      	#APP
 1785 1338 6FD8      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1786 133a D486      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1787 133c 4878 0053 	| 0 "" 2
 1788 1340 2F02      	#NO_APP
 1789 1342 2F0A      		move.b #-46,-270.w
 1790 1344 4E96      	#APP
 1791 1346 4878 0053 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1792 134a 42A7      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1793 134c 2F02      	| 0 "" 2
 1794 134e 4E94      	#NO_APP
 1795 1350 4FEF 0018 		move.b #1,-272.w
 1796               	#APP
 1797 1354 45EA 0053 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1798 1358 608C      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1799               	| 0 "" 2
 1800 135a 7201      	#NO_APP
 1801 135c 2600      		move.b %d0,(%a1)
 1802 135e 2009      	#APP
 1803 1360 60BA      	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1804               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1805               	| 0 "" 2
 1806               	#NO_APP
 1807 0006 4552 524F 		move.b #49,-282.w
 1807      523A 204D 
 1807      4158 00
 1808               	#APP
 1809               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1810               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1811               	| 0 "" 2
 1812               	#NO_APP
 1813 1362 48E7 3F38 		move.b #10,-288.w
 1814 1366 246F 0028 		moveq #1,%d1
 1815 136a 2E2F 002C 		cmp.l %a0,%d1
 1816 136e 2C2F 0030 		jne .L129
 1817 1372 2A2F 0034 	#APP
68K GAS  file.s 			page 37


 1818 1376 282F 0038 	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1819 137a 262F 003C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1820 137e 41FA 0000 	| 0 "" 2
 1821 1382 99CC      	#NO_APP
 1822 1384 2648      		move.b #17,-282.w
 1823               	#APP
 1824 1386 4A10      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1825 1388 670C      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1826 138a 528C      	| 0 "" 2
 1827 138c 41E8 0053 	#NO_APP
 1828 1390 B8FC 0096 		move.b #0,-288.w
 1829 1394 66F0      		moveq #2,%d2
 1830               		move.l %d2,40(%sp)
 1831 1396 41FA 0000 		lea (gGameStats:w,%pc),%a3
 1832 139a B9D0      		lea (CMDPRINT3:w,%pc),%a0
 1833 139c 6D06      		move.l %a0,%d4
 1834 139e 43EC 0001 		lea (consoleArgs:w,%pc),%a0
 1835 13a2 2089      		move.l %a0,%d6
 1836               		lea (DebugPrint:w,%pc),%a4
 1837 13a4 0C90 0000 	.L124:
 1837      0095 
 1838 13aa 6F28      		clr.w %d3
 1839 13ac 41FA 0000 		moveq #0,%d7
 1840 13b0 20BC 0000 		jra .L127
 1840      00C8 
 1841 13b6 7064      	.L130:
 1842 13b8 2140 0004 		moveq #1,%d1
 1843 13bc 42A8 0008 		move.l %d1,52(%sp)
 1844 13c0 4878 0002 		jra .L128
 1845 13c4 42A7      	.L122:
 1846 13c6 487A 0000 		move.l %d3,-(%sp)
 1847 13ca 41FA F0DA 		move.l %d7,%a0
 1848 13ce 4E90      		jsr (%a0)
 1849 13d0 4FEF 000C 		move.l 60(%sp),%a0
 1850               		move.l (%a0),%d6
 1851 13d4 200C      		asr.l #2,%d0
 1852 13d6 D08C      		move.l (%a4),-(%sp)
 1853 13d8 2400      		move.l %d0,%a0
 1854 13da D480      		pea 15(%a0)
 1855 13dc D48C      		move.l 60(%sp),%a0
 1856 13de E78A      		jsr (%a0)
 1857 13e0 D48C      		addq.l #8,%sp
 1858 13e2 D482      		pea 100.w
 1859 13e4 D48C      		move.l %d0,-(%sp)
 1860 13e6 49F3 2800 		move.l %d5,%a0
 1861 13ea 4878 0053 		jsr (%a0)
 1862 13ee 42A7      		addq.l #8,%sp
 1863 13f0 2F0C      		add.l (%a2),%d0
 1864 13f2 41FA 0000 		move.l %d0,-(%sp)
 1865 13f6 4E90      		move.l %d2,%a0
 1866 13f8 320A      		move.l (%a0),-(%sp)
 1867 13fa 1781 2800 		move.l %d3,%d0
 1868 13fe 41EC 000A 		sub.l %d6,%d0
 1869 1402 3007      		move.l %d0,-(%sp)
 1870 1404 E048      		move.l 64(%sp),%a0
 1871 1406 1080      		jsr (%a0)
 1872 1408 1947 000B 		addq.l #8,%sp
68K GAS  file.s 			page 38


 1873 140c 41EC 000C 		move.l (%a3),%d1
 1874 1410 3006      		sub.l %d6,%d1
 1875 1412 E048      		move.l %d1,-(%sp)
 1876 1414 1080      		move.l %d0,-(%sp)
 1877 1416 1946 000D 		move.l %d5,%a0
 1878 141a 41EC 0022 		jsr (%a0)
 1879 141e 2003      		addq.l #8,%sp
 1880 1420 4240      		move.l %d4,%a0
 1881 1422 4840      		add.l (%a0),%d0
 1882 1424 E048      		move.l %d0,-(%sp)
 1883 1426 1080      		jsr (%a6)
 1884 1428 2003      		moveq #64,%d0
 1885 142a 4240      		add.l %d0,%d3
 1886 142c 4840      		lea (12,%sp),%sp
 1887 142e 1940 0023 		jra .L121
 1888 1432 2003      	.L129:
 1889 1434 E088      		move.w #1,%a0
 1890 1436 1940 0024 		jra .L123
 1891 143a 1943 0025 	.L125:
 1892 143e 41EC 000E 		pea (SPRITE_SPACESHIP_RIGHT:w,%pc)
 1893 1442 3005      		addq.w #2,%d0
 1894 1444 E048      		add.w %d3,%d0
 1895 1446 1080      		move.w %d0,%a0
 1896 1448 1945 000F 		move.l %a0,-(%sp)
 1897 144c 41EC 0010 		move.w 2(%a6),%a0
 1898 1450 3004      		move.l %a0,-(%sp)
 1899 1452 E048      		move.l %d4,%a0
 1900 1454 1080      		jsr (%a0)
 1901 1456 1944 0011 		addq.l #1,%d7
 1902 145a 17BA 0000 		addq.w #6,%d3
 1902      2801 
 1903 1460 17BA 0000 		lea (12,%sp),%sp
 1903      2802 
 1904 1466 17BA 0000 	.L127:
 1904      2803 
 1905 146c 17BA 0000 		move.l (%a2),%d0
 1905      2804 
 1906 1472 422C 001A 		moveq #0,%d1
 1907 1476 422C 001C 		move.b (%a3),%d1
 1908 147a 43FA 0000 		lsl.w #8,%d1
 1909 147e 2009      		swap %d1
 1910 1480 2609      		clr.w %d1
 1911 1482 4243      		moveq #0,%d2
 1912 1484 4843      		move.b (gGameStats+1:w,%pc),%d2
 1913 1486 E04B      		swap %d2
 1914 1488 1943 004B 		clr.w %d2
 1915 148c 2409      		or.l %d1,%d2
 1916 148e 4242      		moveq #0,%d1
 1917 1490 4842      		move.b (gGameStats+2:w,%pc),%d1
 1918 1492 7200      		lsl.l #8,%d1
 1919 1494 4601      		or.l %d2,%d1
 1920 1496 C481      		moveq #0,%d2
 1921 1498 1942 004C 		move.b (gGameStats+3:w,%pc),%d2
 1922 149c 2209      		or.l %d2,%d1
 1923 149e E089      		cmp.l %d1,%d7
 1924 14a0 7800      		jlt .L125
 1925 14a2 4604      		moveq #0,%d7
68K GAS  file.s 			page 39


 1926 14a4 C284      		move.b (gGameStats+4:w,%pc),%d7
 1927 14a6 1941 004D 		lsl.w #8,%d7
 1928 14aa C084      		swap %d7
 1929 14ac 1940 004E 		clr.w %d7
 1930 14b0 1943 0047 		moveq #0,%d1
 1931 14b4 1942 0048 		move.b (gGameStats+5:w,%pc),%d1
 1932 14b8 1941 0049 		swap %d1
 1933 14bc 1940 004A 		clr.w %d1
 1934 14c0 197C 0001 		or.l %d1,%d7
 1934      0007 
 1935 14c6 197C 0001 		moveq #0,%d1
 1935      0006 
 1936 14cc 197C 0001 		move.b (gGameStats+6:w,%pc),%d1
 1936      0009 
 1937 14d2 197C 0001 		lsl.l #8,%d1
 1937      0008 
 1938 14d8 4FEF 000C 		or.l %d7,%d1
 1939 14dc 200C      		moveq #0,%d7
 1940 14de 4CDF 1CFC 		move.b (gGameStats+7:w,%pc),%d7
 1941 14e2 4E75      		move.l %d6,%a0
 1942               		move.l #430,(%a0)
 1943               		addq.l #8,%d0
 1944               		move.l %d0,4(%a0)
 1945               		clr.l 8(%a0)
 1946               		clr.l -(%sp)
 1947 14e4 48E7 3C30 		or.l %d1,%d7
 1948 14e8 202F 001C 		move.l %d7,-(%sp)
 1949 14ec 7A3F      		pea (.LC0:w,%pc)
 1950 14ee CA80      		jsr (%a4)
 1951 14f0 2400      		lea (12,%sp),%sp
 1952 14f2 9485      		moveq #1,%d0
 1953 14f4 45FA 0000 		cmp.l 40(%sp),%d0
 1954 14f8 47FA 0000 		jeq .L126
 1955 14fc 4878 01F4 		moveq #1,%d1
 1956 1500 2F02      		move.l %d1,40(%sp)
 1957 1502 4E93      		jra .L124
 1958 1504 508F      	.L126:
 1959 1506 E588      	#APP
 1960 1508 2632 0800 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1961 150c 383A 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1962 1510 48C4      	| 0 "" 2
 1963 1512 4878 01F4 	#NO_APP
 1964 1516 2042      		move.b #0,-288.w
 1965 1518 4868 0040 	#APP
 1966 151c 4E93      	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 1967 151e 508F      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 1968 1520 E588      	| 0 "" 2
 1969 1522 2203      	#NO_APP
 1970 1524 92B2 0800 		move.b #17,-282.w
 1971 1528 2001      		moveq #1,%d2
 1972 152a E9A8      		cmp.l 52(%sp),%d2
 1973 152c 4A80      		jne .L130
 1974 152e 6C04      		movem.l (%sp)+,#23804
 1975 1530 723F      		lea (20,%sp),%sp
 1976 1532 D081      		rts
 1978 1534 EC80      		.align	2
 1979 1536 2F05      		.globl	initObj
68K GAS  file.s 			page 40


 1981 153a 41FA 0000 	initObj:
 1982 153e 4E90      		movem.l #15408,-(%sp)
 1983 1540 508F      		lea (listDynDefender:w,%pc),%a1
 1984 1542 E8A0      		moveq #0,%d2
 1985 1544 9680      		move.l %a1,%a2
 1986 1546 2003      		lea (emptyList:w,%pc),%a0
 1987 1548 4CDF 0C3C 		move.l %a0,%d1
 1988 154c 4E75      		move.l %a0,%d5
 1989               		clr.w %d5
 1990               		swap %d5
 1991               		lsr.w #8,%d5
 1992               		move.l %a0,%d4
 1993               		clr.w %d4
 1994 154e 4FEF FFF4 		swap %d4
 1995 1552 48E7 3F3A 		moveq #0,%d0
 1996 1556 203A 0000 		not.b %d0
 1997 155a 7201      		and.l %d0,%d4
 1998 155c B280      		move.l %a0,%d3
 1999 155e 656C      		lsr.l #8,%d3
 2000 1560 6600 00A8 		and.l %d0,%d3
 2001 1564 70FF      		and.l %d0,%d1
 2002               	.L132:
 2003 1566 223A 0000 		clr.b (%a1)
 2004 156a 207A 0000 		clr.b 5(%a1)
 2005 156e B1C1      		clr.b 6(%a1)
 2006 1570 6F5A      		clr.b 7(%a1)
 2007 1572 D2BA 0000 		clr.b 8(%a1)
 2008 1576 B288      		clr.b 9(%a1)
 2009 1578 6F52      		move.l %d2,%a0
 2010 157a 42A7      		add.l %d2,%a0
 2011 157c 45FA 0000 		add.l %a0,%a0
 2012 1580 C1EA 0002 		move.l %a0,%d0
 2013 1584 1200      		add.l %d2,%d0
 2014 1586 D200      		lsl.l #3,%d0
 2015 1588 D001      		move.l %d0,%a0
 2016 158a 4880      		add.l %d2,%a0
 2017 158c 3040      		add.l %a0,%a0
 2018 158e 2F08      		add.l %d2,%a0
 2019 1590 41FA F336 		lea (%a2,%a0.l),%a0
 2020 1594 4E90      		lea (10,%a0),%a3
 2021 1596 207A 0000 		clr.b (%a3)
 2022 159a 117C 0001 		clr.b 11(%a0)
 2022      0021 
 2023 15a0 7000      		lea (12,%a0),%a3
 2024 15a2 103A 0000 		clr.b (%a3)
 2025 15a6 11BC 0001 		clr.b 13(%a0)
 2025      0806 
 2026 15ac 207A 0000 		clr.b 63(%a0)
 2027 15b0 117C 0001 		clr.b 64(%a0)
 2027      0021 
 2028 15b6 11BC 0001 		clr.b 67(%a0)
 2028      0806 
 2029 15bc 2012      		clr.b 68(%a0)
 2030 15be 508F      		clr.b 65(%a0)
 2031 15c0 41FA 0000 		clr.b 66(%a0)
 2032 15c4 B090      		clr.b 69(%a0)
 2033 15c6 6F04      		clr.b 70(%a0)
68K GAS  file.s 			page 41


 2034 15c8 5380      		lea (14,%a0),%a3
 2035 15ca 2480      		clr.b (%a3)
 2036               		clr.b 15(%a0)
 2037 15cc 45FA 0000 		lea (16,%a0),%a3
 2038 15d0 7400      		clr.b (%a3)
 2039 15d2 264A      		clr.b 17(%a0)
 2040 15d4 43FA 0000 		clr.b 28(%a1)
 2041 15d8 2F49 0028 		clr.b 29(%a0)
 2042 15dc 49FA 0000 		clr.b 30(%a0)
 2043 15e0 4DFA 0106 		clr.b 31(%a0)
 2044 15e4 2F4E 002C 		clr.b 32(%a0)
 2045 15e8 41FA 0000 		clr.b 26(%a1)
 2046 15ec 2F48 0030 		clr.b 33(%a1)
 2047 15f0 43FA 0000 		move.b %d5,71(%a0)
 2048 15f4 2809      		move.b %d4,72(%a0)
 2049               		move.b %d3,73(%a0)
 2050 15f6 206F 0028 		move.b %d1,74(%a0)
 2051 15fa 2610      		move.b %d5,75(%a0)
 2052 15fc B483      		move.b %d4,76(%a0)
 2053 15fe 6D10      		move.b %d3,77(%a0)
 2054 1600 4CDF 5CFC 		move.b %d1,78(%a0)
 2055 1604 4FEF 000C 		addq.l #1,%d2
 2056 1608 4E75      		lea (83,%a1),%a1
 2057               		cmp.l #150,%d2
 2058 160a 7001      		jne .L132
 2059 160c 6000 FF58 		move.b %d5,34(%a2)
 2060               		move.b %d4,35(%a2)
 2061 1610 102A 001A 		move.b %d3,36(%a2)
 2062 1614 6732      		move.b %d1,37(%a2)
 2063 1616 5300      		move.b %d5,121(%a2)
 2064 1618 1540 001A 		move.b %d4,122(%a2)
 2065 161c 662A      		move.b %d3,123(%a2)
 2066 161e 7200      		move.b %d1,124(%a2)
 2067 1620 1214      		lea (gNoOfDynObj:w,%pc),%a0
 2068 1622 2002      		clr.l (%a0)
 2069 1624 D082      		movem.l (%sp)+,#3132
 2070 1626 D080      		rts
 2072 162a E788      		.align	2
 2073 162c D082      		.globl	getNoOfEnemies
 2075 1630 2040      	getNoOfEnemies:
 2076 1632 D1C2      		move.l (gNoOfDynObj:w,%pc),%a1
 2077 1634 41F3 8800 		lea (listDynDefender:w,%pc),%a0
 2078 1638 4230 1808 		moveq #0,%d1
 2079 163c 157C 0001 		moveq #0,%d0
 2079      0006 
 2080 1642 157C 0001 	.L135:
 2080      0007 
 2081               		cmp.l %a1,%d1
 2082 1648 0C2A 0001 		jlt .L137
 2082      001C 
 2083 164e 6678      		rts
 2084 1650 2002      	.L137:
 2085 1652 D082      		cmp.b #4,(%a0)
 2086 1654 2200      		jne .L136
 2087 1656 D280      		addq.l #1,%d0
 2088 1658 D282      	.L136:
 2089 165a E789      		addq.l #1,%d1
68K GAS  file.s 			page 42


 2090 165c D282      		lea (83,%a0),%a0
 2091 165e D281      		jra .L135
 2093 1662 41F3 1800 		.align	2
 2094 1666 43E8 001C 		.globl	consolidateDynObj
 2096 166c 1228 001D 	consolidateDynObj:
 2097 1670 E189      		movem.l #15930,-(%sp)
 2098 1672 8228 001E 		lea (gNoOfDynObj:w,%pc),%a3
 2099 1676 5241      		move.l (%a3),%d3
 2100 1678 3A01      		lea (listDynDefender:w,%pc),%a2
 2101 167a E04D      		moveq #0,%d5
 2102 167c 1145 001D 		move.l %a2,%d6
 2103 1680 1141 001E 		move.l %d3,%d4
 2104 1684 7A00      		subq.l #1,%d4
 2105 1686 1A28 001F 		lea (memcpy:w,%pc),%a6
 2106 168a E18D      		lea (memset:w,%pc),%a4
 2107 168c 8A28 0020 	.L139:
 2108 1690 BA41      		cmp.l %d4,%d5
 2109 1692 6C34      		jge .L144
 2110 1694 4229 0001 		addq.l #1,%d5
 2111 1698 4229 0002 		tst.b (%a2)
 2112 169c 122A 0021 		jne .L141
 2113 16a0 5201      		move.l %d5,%d0
 2114 16a2 0C01 0001 		jra .L140
 2115 16a6 624E      	.L143:
 2116 16a8 1541 0021 		addq.l #1,%d0
 2117               	.L140:
 2118 16ac 7200      		move.l %d0,%d2
 2119 16ae 1214      		add.l %d0,%d2
 2120 16b0 D080      		add.l %d2,%d2
 2121 16b2 D082      		add.l %d0,%d2
 2122 16b4 E788      		lsl.l #3,%d2
 2123 16b6 D082      		add.l %d0,%d2
 2124 16b8 D080      		add.l %d2,%d2
 2125 16ba 2040      		add.l %d0,%d2
 2126 16bc D1C2      		move.l %d6,%a0
 2127 16be 41F3 8800 		tst.b (%a0,%d2.l)
 2128 16c2 11BC 0001 		jne .L142
 2128      1806 
 2129               		cmp.l %d0,%d3
 2130 16c8 1012      		jge .L143
 2131 16ca 5300      	.L144:
 2132 16cc 0C00 0006 		lea (listDynDefender+12367:w,%pc),%a0
 2133 16d0 6200 0116 		clr.b %d1
 2134 16d4 0280 0000 		moveq #106,%d0
 2134      00FF 
 2135 16da D080      		not.b %d0
 2136 16dc 2C6F 002C 	.L146:
 2137 16e0 3036 0800 		move.l %d0,%a1
 2138 16e4 4EFB 0002 		subq.l #1,%a1
 2139               		lea (-83,%a0),%a0
 2140               		tst.b 83(%a0)
 2141               		jeq .L149
 2142 16e8 0014      		tst.b %d1
 2143 16ea 0100      		jeq .L138
 2144 16ec 0056      		move.l %d3,(%a3)
 2145 16ee 0142      	.L138:
 2146 16f0 0304      		movem.l (%sp)+,#23676
68K GAS  file.s 			page 43


 2147 16f2 009A      		rts
 2148 16f4 0304      	.L142:
 2149               		cmp.l %d0,%d3
 2150 16f6 422A 0021 		jle .L144
 2151 16fa 60B0      		add.l %d6,%d2
 2152               		pea 83.w
 2153 16fc 2042      		move.l %d2,-(%sp)
 2154 16fe D1C2      		move.l %a2,-(%sp)
 2155 1700 D1C8      		jsr (%a6)
 2156 1702 2008      		pea 83.w
 2157 1704 D082      		clr.l -(%sp)
 2158 1706 E788      		move.l %d2,-(%sp)
 2159 1708 2040      		jsr (%a4)
 2160 170a D1C2      		lea (24,%sp),%sp
 2161 170c D1C8      	.L141:
 2162 170e D1C2      		lea (83,%a2),%a2
 2163 1710 41F3 8800 		jra .L139
 2164 1714 43E8 000A 	.L149:
 2165 1718 12BA 0000 		moveq #1,%d1
 2166 171c 117A 0000 		move.l %d0,%d3
 2166      000B 
 2167 1722 43E8 000C 		move.l %a1,%d0
 2168 1726 12BA 0000 		jra .L146
 2170               		.section	.rodata.str1.1
 2171 1730 7000      	.LC1:
 2172 1732 1014      		.string	"ERROR: MAX"
 2173 1734 11BC 0001 		.text
 2173      0806 
 2174 173a 6000 00AC 		.align	2
 2175               		.globl	addDynObj
 2177 1740 D1C2      	addDynObj:
 2178 1742 D1C8      		movem.l #16184,-(%sp)
 2179 1744 2008      		move.l 40(%sp),%a2
 2180 1746 D082      		move.l 44(%sp),%d7
 2181 1748 E788      		move.l 48(%sp),%d6
 2182 174a 2040      		move.l 52(%sp),%d5
 2183 174c D1C2      		move.l 56(%sp),%d4
 2184 174e D1C8      		move.l 60(%sp),%d3
 2185 1750 D1C2      		lea (listDynDefender:w,%pc),%a0
 2186 1752 41F3 8800 		sub.l %a4,%a4
 2187 1756 43E8 000A 		move.l %a0,%a3
 2188 175a 7000      	.L155:
 2189 175c 1011      		tst.b (%a0)
 2190 175e E188      		jeq .L154
 2191 1760 2200      		addq.l #1,%a4
 2192 1762 8228 000B 		lea (83,%a0),%a0
 2193 1766 4DE8 000E 		cmp.w #150,%a4
 2194 176a 7000      		jne .L155
 2195 176c 1016      	.L154:
 2196 176e E188      		lea (gNoOfDynObj:w,%pc),%a0
 2197 1770 8028 000F 		cmp.l (%a0),%a4
 2198 1774 D041      		jlt .L156
 2199 1776 3200      		lea (1,%a4),%a1
 2200 1778 E049      		move.l %a1,(%a0)
 2201 177a 1281      	.L156:
 2202 177c 1140 000B 		cmp.l #149,(%a0)
 2203 1780 60AE      		jle .L157
68K GAS  file.s 			page 44


 2204               		lea (consoleArgs:w,%pc),%a0
 2205 1782 2002      		move.l #200,(%a0)
 2206 1784 D082      		moveq #100,%d0
 2207 1786 2200      		move.l %d0,4(%a0)
 2208 1788 D280      		clr.l 8(%a0)
 2209 178a D282      		pea 2.w
 2210 178c E789      		clr.l -(%sp)
 2211 178e 0C2A 0006 		pea (.LC1:w,%pc)
 2211      003A 
 2212 1794 665C      		lea (DebugPrint:w,%pc),%a0
 2213 1796 D282      		jsr (%a0)
 2214 1798 D281      		lea (12,%sp),%sp
 2215 179a D282      	.L157:
 2216 179c 41F3 1800 		move.l %a4,%d0
 2217 17a0 43E8 000A 		add.l %a4,%d0
 2218 17a4 363A 0000 		move.l %d0,%d2
 2219 17a8 D67A 0000 		add.l %d0,%d2
 2220 17ac 5A43      		add.l %a4,%d2
 2221 17ae 3203      		lsl.l #3,%d2
 2222 17b0 E049      		add.l %a4,%d2
 2223 17b2 1281      		add.l %d2,%d2
 2224 17b4 1143 000B 		add.l %a4,%d2
 2225 17b8 41E8 000C 		lea (%a3,%d2.l),%a4
 2226 17bc 223A 0000 		pea 83.w
 2227 17c0 5541      		clr.l -(%sp)
 2228 17c2 3601      		move.l %a4,-(%sp)
 2229 17c4 E04B      		lea (memset:w,%pc),%a0
 2230 17c6 1083      		jsr (%a0)
 2231 17c8 1141 0001 		move.w %a2,%d1
 2232               		move.b %d1,(%a3,%d2.l)
 2233 17cc 7200      		lea (10,%a4),%a0
 2234 17ce 1214      		move.w %d7,%d0
 2235 17d0 D080      		lsr.w #8,%d0
 2236 17d2 D082      		move.b %d0,(%a0)
 2237 17d4 E788      		move.b %d7,11(%a4)
 2238 17d6 D082      		lea (12,%a4),%a0
 2239 17d8 D080      		move.w %d6,%d0
 2240 17da 2040      		lsr.w #8,%d0
 2241 17dc D1C2      		move.b %d0,(%a0)
 2242 17de 41F3 8800 		move.b %d6,13(%a4)
 2243 17e2 11BC 0001 		lea (34,%a4),%a0
 2243      1806 
 2244               		move.l %d3,%d0
 2245 17e8 5282      		clr.w %d0
 2246 17ea 45EA 0053 		swap %d0
 2247 17ee 6000 FE06 		lsr.w #8,%d0
 2248               		move.b %d0,(%a0)
 2249 17f2 2041      		move.l %d3,%d0
 2250 17f4 D1C2      		clr.w %d0
 2251 17f6 D1C8      		swap %d0
 2252 17f8 D1C2      		move.b %d0,35(%a4)
 2253 17fa 41F3 8800 		move.l %d3,%d0
 2254 17fe 43E8 000C 		lsr.l #8,%d0
 2255 1802 7200      		move.b %d0,36(%a4)
 2256 1804 1211      		move.b %d3,37(%a4)
 2257 1806 E189      		lea (14,%a4),%a0
 2258 1808 2601      		move.w %d5,%d0
68K GAS  file.s 			page 45


 2259 180a 8628 000D 		lsr.w #8,%d0
 2260 180e 41E8 0010 		move.b %d0,(%a0)
 2261 1812 7200      		move.b %d5,15(%a4)
 2262 1814 1210      		lea (16,%a4),%a0
 2263 1816 E189      		move.w %d4,%d0
 2264 1818 8228 0001 		lsr.w #8,%d0
 2265 181c D243      		move.b %d0,(%a0)
 2266 181e 3601      		move.b %d4,17(%a4)
 2267 1820 E04B      		move.b (gTick:w,%pc),1(%a3,%d2.l)
 2268 1822 1283      		move.b (gTick+1:w,%pc),2(%a3,%d2.l)
 2269 1824 1341 0001 		move.b (gTick+2:w,%pc),3(%a3,%d2.l)
 2270 1828 60A2      		move.b (gTick+3:w,%pc),4(%a3,%d2.l)
 2271               		clr.b 26(%a4)
 2272 182a 2044      		clr.b 28(%a4)
 2273 182c 2F10      		lea (SPRITE_EMPTY:w,%pc),%a1
 2274 182e 226F 0034 		move.l %a1,%d0
 2275 1832 2F11      		move.l %a1,%d3
 2276 1834 41FA 0000 		clr.w %d3
 2277 1838 4E90      		swap %d3
 2278 183a 508F      		lsr.w #8,%d3
 2279 183c 4A80      		move.b %d3,75(%a4)
 2280 183e 663C      		move.l %a1,%d2
 2281 1840 4DFA E7E0 		clr.w %d2
 2282 1844 4E96      		swap %d2
 2283 1846 2F03      		moveq #0,%d1
 2284 1848 2F00      		not.b %d1
 2285 184a 41FA 0000 		and.l %d1,%d2
 2286 184e 4E90      		move.b %d2,76(%a4)
 2287 1850 508F      		move.l %a1,%d1
 2288 1852 4878 0064 		lsr.l #8,%d1
 2289 1856 2F00      		moveq #0,%d4
 2290 1858 41FA 0000 		not.b %d4
 2291 185c 4E90      		and.l %d4,%d1
 2292 185e 508F      		move.b %d1,77(%a4)
 2293 1860 2200      		and.l %d4,%d0
 2294 1862 D280      		move.b %d0,78(%a4)
 2295 1864 D281      		move.b %d3,71(%a4)
 2296 1866 D280      		move.b %d2,72(%a4)
 2297 1868 E789      		move.b %d1,73(%a4)
 2298 186a D280      		move.b %d0,74(%a4)
 2299 186c D281      		move.b #1,7(%a4)
 2300 186e D280      		move.b #1,6(%a4)
 2301 1870 0C33 0004 		move.b #1,9(%a4)
 2301      1800 
 2302 1876 6604      		move.b #1,8(%a4)
 2303 1878 4E96      		lea (12,%sp),%sp
 2304 187a 4E96      		move.l %a4,%d0
 2305               		movem.l (%sp)+,#7420
 2306 187c 7C00      		rts
 2308 1880 2602      		.align	2
 2309 1882 D682      		.globl	getTerrainY
 2311 1886 D083      	getTerrainY:
 2312 1888 D082      		movem.l #15408,-(%sp)
 2313 188a E788      		move.l 28(%sp),%d0
 2314 188c 2040      		moveq #63,%d5
 2315 188e D1C2      		and.l %d0,%d5
 2316 1890 D1C8      		move.l %d0,%d2
68K GAS  file.s 			page 46


 2317 1892 D1C2      		sub.l %d5,%d2
 2318 1894 41F3 8800 		lea (gArray:w,%pc),%a2
 2319 1898 43E8 000A 		lea (__modsi3:w,%pc),%a3
 2320 189c 7000      		pea 500.w
 2321 189e 1011      		move.l %d2,-(%sp)
 2322 18a0 E188      		jsr (%a3)
 2323 18a2 8029 0001 		addq.l #8,%sp
 2324 18a6 3200      		lsl.l #2,%d0
 2325 18a8 48C1      		move.l (%a2,%d0.l),%d3
 2326 18aa 7A0C      		move.w (FPMM:w,%pc),%d4
 2327 18ac DA88      		ext.l %d4
 2328 18ae 4A2A 003A 		pea 500.w
 2329 18b2 6700 00DE 		move.l %d2,%a0
 2330 18b6 7E0E      		pea 64(%a0)
 2331 18b8 4DF0 7800 		jsr (%a3)
 2332 18bc 7000      		addq.l #8,%sp
 2333 18be 1016      		lsl.l #2,%d0
 2334 18c0 E188      		move.l %d3,%d1
 2335 18c2 802E 0001 		sub.l (%a2,%d0.l),%d1
 2336 18c6 D041      		move.l %d1,%d0
 2337 18c8 3E00      		lsl.l %d4,%d0
 2338 18ca E04F      		tst.l %d0
 2339 18cc 1287      		jge .L160
 2340 18ce 1340 0001 		moveq #63,%d1
 2341 18d2 2245      		add.l %d1,%d0
 2342 18d4 7200      	.L160:
 2343 18d6 1211      		asr.l #6,%d0
 2344 18d8 E189      		move.l %d5,-(%sp)
 2345 18da 8229 0001 		move.l %d0,-(%sp)
 2346 18de 43E8 0010 		lea (__mulsi3:w,%pc),%a0
 2347 18e2 7000      		jsr (%a0)
 2348 18e4 1011      		addq.l #8,%sp
 2349 18e6 E188      		asr.l %d4,%d0
 2350 18e8 8028 0011 		sub.l %d0,%d3
 2351 18ec D240      		move.l %d3,%d0
 2352 18ee 3001      		movem.l (%sp)+,#3132
 2353 18f0 E048      		rts
 2355 18f4 1C80      		.align	2
 2356 18f6 1D41 0001 		.globl	doMovements
 2358               	doMovements:
 2359 1900 2003      		lea (-12,%sp),%sp
 2360 1902 D083      		movem.l #16186,-(%sp)
 2361 1904 D082      		move.l (gDirection:w,%pc),%d0
 2362 1906 E788      		moveq #1,%d1
 2363 1908 2040      		cmp.l %d0,%d1
 2364 190a D1C2      		jcs .L163
 2365 190c D1C8      		jne .L192
 2366 190e D1C2      		moveq #-1,%d0
 2367 1910 41F3 8800 	.L164:
 2368 1914 43E8 000A 		move.l (gLastMoveFrame:w,%pc),%d1
 2369 1918 7000      		move.l (gFrame:w,%pc),%a0
 2370 191a 1011      		cmp.l %d1,%a0
 2371 191c E188      		jle .L163
 2372 191e 8028 000B 		add.l (gMaxSlideFrames:w,%pc),%d1
 2373 1922 0640 DFF8 		cmp.l %a0,%d1
 2374 1926 0C40 0E10 		jle .L163
 2375 192a 634A      		clr.l -(%sp)
68K GAS  file.s 			page 47


 2376 192c 7200      		lea (gSpaceshipSpeed:w,%pc),%a2
 2377 192e 1228 0013 		muls.w 2(%a2),%d0
 2378 1932 E149      		move.b %d0,%d1
 2379 1934 4841      		add.b %d0,%d1
 2380 1936 4241      		add.b %d1,%d0
 2381 1938 7000      		ext.w %d0
 2382 193a 1028 0014 		move.w %d0,%a0
 2383 193e 4840      		move.l %a0,-(%sp)
 2384 1940 4240      		lea (movePlayer:w,%pc),%a0
 2385 1942 8280      		jsr (%a0)
 2386 1944 7000      		move.l (gPlayerThrustRight:w,%pc),%a0
 2387 1946 1028 0015 		move.b #1,33(%a0)
 2388 194a E188      		moveq #0,%d0
 2389 194c 8081      		move.b (NKClib_page:w,%pc),%d0
 2390 194e 8028 0016 		move.b #1,6(%a0,%d0.l)
 2391 1952 4480      		move.l (gPlayerThrustLeft:w,%pc),%a0
 2392 1954 2200      		move.b #1,33(%a0)
 2393 1956 4241      		move.b #1,6(%a0,%d0.l)
 2394 1958 4841      		move.l (%a2),%d0
 2395 195a E049      		addq.l #8,%sp
 2396 195c 1141 0013 		lea (gMinSpaceShipSpeed:w,%pc),%a0
 2397 1960 2200      		cmp.l (%a0),%d0
 2398 1962 4241      		jle .L163
 2399 1964 4841      		subq.l #1,%d0
 2400 1966 1141 0014 		move.l %d0,(%a2)
 2401 196a 2200      	.L163:
 2402 196c E089      		lea (listDynDefender:w,%pc),%a2
 2403 196e 1141 0015 		moveq #0,%d2
 2404 1972 1140 0016 		move.l %a2,%a3
 2405               		lea (gNoOfDynObj:w,%pc),%a1
 2406 1976 D683      		move.l %a1,40(%sp)
 2407 1978 D682      		lea (NKClib_page:w,%pc),%a4
 2408 197a E78B      		lea (.L177:w,%pc),%a6
 2409 197c D682      		move.l %a6,44(%sp)
 2410 197e D683      		lea (gFrame:w,%pc),%a0
 2411 1980 2043      		move.l %a0,48(%sp)
 2412 1982 D1C2      		lea (gFireFrequencyFrame:w,%pc),%a1
 2413 1984 41F3 8800 		move.l %a1,%d4
 2414 1988 11BC 0001 	.L166:
 2414      6806 
 2415 198e 6000 FE58 		move.l 40(%sp),%a0
 2416               		move.l (%a0),%d3
 2417 1992 7000      		cmp.l %d3,%d2
 2418 1994 1028 0013 		jlt .L191
 2419 1998 E148      		movem.l (%sp)+,#23804
 2420 199a 4840      		lea (12,%sp),%sp
 2421 199c 4240      		rts
 2422 199e 7E00      	.L192:
 2423 19a0 1E28 0014 		moveq #1,%d0
 2424 19a4 4847      		jra .L164
 2425 19a6 4247      	.L191:
 2426 19a8 8E80      		move.b 26(%a2),%d0
 2427 19aa 7000      		jeq .L168
 2428 19ac 1028 0015 		subq.b #1,%d0
 2429 19b0 E188      		move.b %d0,26(%a2)
 2430 19b2 8087      		jne .L168
 2431 19b4 8028 0016 		moveq #0,%d1
68K GAS  file.s 			page 48


 2432 19b8 9240      		move.b (%a4),%d1
 2433 19ba 3001      		move.l %d2,%d0
 2434 19bc 3E01      		add.l %d2,%d0
 2435 19be E04F      		add.l %d0,%d0
 2436 19c0 1287      		add.l %d2,%d0
 2437 19c2 1341 0001 		lsl.l #3,%d0
 2438 19c6 7200      		add.l %d2,%d0
 2439 19c8 122A 0017 		add.l %d0,%d0
 2440 19cc 3240      		move.l %d0,%a0
 2441 19ce 2041      		add.l %d2,%a0
 2442 19d0 4871 8800 		lea (%a3,%a0.l),%a0
 2443 19d4 41FA F06A 		clr.b 8(%a0,%d1.l)
 2444 19d8 4E90      		move.b #1,6(%a2)
 2445 19da 588F      		move.b #1,7(%a2)
 2446 19dc 3200      	.L168:
 2447 19de E049      		cmp.b #1,28(%a2)
 2448 19e0 2C45      		jne .L171
 2449 19e2 1C81      		move.l %d2,%d0
 2450 19e4 1D40 0001 		add.l %d2,%d0
 2451 19e8 6000 FF16 		move.l %d0,%d1
 2452               		add.l %d0,%d1
 2453 19ec 2002      		add.l %d2,%d1
 2454 19ee D082      		lsl.l #3,%d1
 2455 19f0 D080      		add.l %d2,%d1
 2456 19f2 D082      		add.l %d1,%d1
 2457 19f4 E788      		add.l %d2,%d1
 2458 19f6 D082      		lea (%a3,%d1.l),%a0
 2459 19f8 D080      		lea (28,%a0),%a1
 2460 19fa D082      		moveq #0,%d1
 2461 19fc 41F3 0800 		move.b 29(%a0),%d1
 2462 1a00 43E8 000A 		lsl.l #8,%d1
 2463 1a04 7000      		or.b 30(%a0),%d1
 2464 1a06 1011      		addq.w #1,%d1
 2465 1a08 E188      		move.w %d1,%d5
 2466 1a0a 2200      		lsr.w #8,%d5
 2467 1a0c 8228 000B 		move.b %d5,29(%a0)
 2468 1a10 760E      		move.b %d1,30(%a0)
 2469 1a12 4DF0 3800 		moveq #0,%d5
 2470 1a16 7000      		move.b 31(%a0),%d5
 2471 1a18 1016      		lsl.l #8,%d5
 2472 1a1a E188      		or.b 32(%a0),%d5
 2473 1a1c 802E 0001 		cmp.w %d1,%d5
 2474 1a20 D041      		jge .L171
 2475 1a22 3200      		clr.b 1(%a1)
 2476 1a24 E049      		clr.b 2(%a1)
 2477 1a26 1281      		move.b 33(%a2),%d1
 2478 1a28 1140 000B 		addq.b #1,%d1
 2479 1a2c 43E8 000C 		cmp.b #1,%d1
 2480 1a30 7000      		jhi .L173
 2481 1a32 1011      		move.b %d1,33(%a2)
 2482 1a34 E188      	.L174:
 2483 1a36 2200      		moveq #0,%d1
 2484 1a38 8228 000D 		move.b (%a4),%d1
 2485 1a3c 7610      		add.l %d0,%d0
 2486 1a3e 4DF0 3800 		add.l %d2,%d0
 2487 1a42 7000      		lsl.l #3,%d0
 2488 1a44 1016      		add.l %d2,%d0
68K GAS  file.s 			page 49


 2489 1a46 E188      		add.l %d0,%d0
 2490 1a48 802E 0001 		move.l %d0,%a0
 2491 1a4c D041      		add.l %d2,%a0
 2492 1a4e 3200      		lea (%a3,%a0.l),%a0
 2493 1a50 E049      		move.b #1,6(%a0,%d1.l)
 2494 1a52 1281      	.L171:
 2495 1a54 1140 000D 		move.b (%a2),%d0
 2496 1a58 6000 FCD6 		subq.b #1,%d0
 2497               		cmp.b #6,%d0
 2498               		jhi .L175
 2499               		and.l #255,%d0
 2500               		add.l %d0,%d0
 2501               		move.l 44(%sp),%a6
 2502 1a5c 4FEF FFE4 		move.w (%a6,%d0.l),%d0
 2503 1a60 48E7 3F3A 		jmp %pc@(2,%d0:w)
 2504 1a64 49FA 0000 		.balignw 2,0x284c
 2505 1a68 7600      		.swbeg	&7
 2506 1a6a 244C      	.L177:
 2507 1a6c 41FA 0000 		.word .L182-.L177
 2508 1a70 2F48 0040 		.word .L175-.L177
 2509 1a74 43FA 0000 		.word .L181-.L177
 2510 1a78 2F49 0034 		.word .L180-.L177
 2511 1a7c 4DFA E5E6 		.word .L176-.L177
 2512 1a80 2F4E 0030 		.word .L178-.L177
 2513 1a84 41FA 0000 		.word .L176-.L177
 2514 1a88 2F48 0038 	.L173:
 2515 1a8c 43FA E728 		clr.b 33(%a2)
 2516 1a90 2F49 003C 		jra .L174
 2517               	.L182:
 2518 1a94 2C6F 0040 		move.l %d2,%a0
 2519 1a98 B696      		add.l %d2,%a0
 2520 1a9a 6D0A      		add.l %a0,%a0
 2521 1a9c 4CDF 5CFC 		move.l %a0,%d0
 2522 1aa0 4FEF 001C 		add.l %d2,%d0
 2523 1aa4 4E75      		lsl.l #3,%d0
 2524               		move.l %d0,%a0
 2525 1aa6 1214      		add.l %d2,%a0
 2526 1aa8 6700 01C2 		add.l %a0,%a0
 2527 1aac 206F 0034 		add.l %d2,%a0
 2528 1ab0 7000      		lea (%a3,%a0.l),%a0
 2529 1ab2 1010      		lea (10,%a0),%a1
 2530 1ab4 2640      		move.b (gXPosPlayer+2:w,%pc),(%a1)
 2531 1ab6 2403      		move.b (gXPosPlayer+3:w,%pc),11(%a0)
 2532 1ab8 D483      		lea (12,%a0),%a1
 2533 1aba 2802      		move.b (gYPosPlayer+2:w,%pc),(%a1)
 2534 1abc D882      		move.b (gYPosPlayer+3:w,%pc),13(%a0)
 2535 1abe D883      	.L193:
 2536 1ac0 E78C      		moveq #0,%d0
 2537 1ac2 D883      		move.b (%a4),%d0
 2538 1ac4 D884      		move.b #1,6(%a0,%d0.l)
 2539 1ac6 D883      		jra .L175
 2540 1ac8 4DF2 4800 	.L181:
 2541 1acc 41F6 B800 		move.l %d2,%a0
 2542 1ad0 0C28 0001 		add.l %d2,%a0
 2542      0008 
 2543 1ad6 6600 0194 		add.l %a0,%a0
 2544 1ada 0C28 0001 		move.l %a0,%d0
68K GAS  file.s 			page 50


 2544      0006 
 2545 1ae0 6600 018A 		add.l %d2,%d0
 2546 1ae4 7C0A      		lsl.l #3,%d0
 2547 1ae6 DC8E      		move.l %d0,%a0
 2548 1ae8 2246      		add.l %d2,%a0
 2549 1aea 7000      		add.l %a0,%a0
 2550 1aec 1011      		add.l %d2,%a0
 2551 1aee E188      		lea (%a3,%a0.l),%a0
 2552 1af0 8029 0001 		lea (10,%a0),%a1
 2553 1af4 3040      		moveq #0,%d0
 2554 1af6 2F48 0028 		move.b (%a1),%d0
 2555 1afa 0C01 0003 		lsl.l #8,%d0
 2556 1afe 6700 01B8 		move.l %d0,%d1
 2557 1b02 7000      		or.b 11(%a0),%d1
 2558 1b04 102C 0021 		lea (14,%a0),%a6
 2559 1b08 D080      		moveq #0,%d0
 2560 1b0a D080      		move.b (%a6),%d0
 2561 1b0c D084      		lsl.l #8,%d0
 2562 1b0e 43F2 0822 		or.b 15(%a0),%d0
 2563 1b12 7000      		add.w %d1,%d0
 2564 1b14 1011      		move.w %d0,%d1
 2565 1b16 E148      		lsr.w #8,%d1
 2566 1b18 4840      		move.b %d1,(%a1)
 2567 1b1a 4240      		move.b %d0,11(%a0)
 2568 1b1c 7A00      		jra .L193
 2569 1b1e 1A29 0001 	.L178:
 2570 1b22 4845      		move.l %d2,%d0
 2571 1b24 4245      		add.l %d2,%d0
 2572 1b26 8A80      		move.l %d0,%d1
 2573 1b28 7000      		add.l %d0,%d1
 2574 1b2a 1029 0002 		add.l %d2,%d1
 2575 1b2e E188      		lsl.l #3,%d1
 2576 1b30 8085      		cmp.b #6,58(%a2)
 2577 1b32 8029 0003 		jne .L183
 2578 1b36 3A08      		add.l %d2,%d1
 2579 1b38 48C5      		add.l %d1,%d1
 2580 1b3a 0C01 0004 		add.l %d2,%d1
 2581 1b3e 670A      		lea (%a3,%d1.l),%a0
 2582 1b40 5D01      		lea (10,%a0),%a1
 2583 1b42 0C01 0001 		move.w (gXPosWorld+2:w,%pc),%d3
 2584 1b46 6200 012E 		add.w (gXPosPlayer+2:w,%pc),%d3
 2585               		addq.w #5,%d3
 2586 1b4a 2C6F 0038 		move.w %d3,%d1
 2587 1b4e 2256      		lsr.w #8,%d1
 2588 1b50 4DE9 FFC5 		move.b %d1,(%a1)
 2589 1b54 BA8E      		move.b %d3,11(%a0)
 2590 1b56 6D00 009C 		lea (12,%a0),%a0
 2591 1b5a 2209      		move.l (gYPosPlayer:w,%pc),%d1
 2592 1b5c 0681 0000 		subq.w #2,%d1
 2592      023B 
 2593 1b62 BA81      		move.w %d1,%d3
 2594 1b64 6E00 008E 		lsr.w #8,%d3
 2595 1b68 2F00      		move.b %d3,(%a0)
 2596 1b6a 2802      		move.b %d1,1(%a0)
 2597 1b6c D882      	.L184:
 2598 1b6e D883      		moveq #0,%d1
 2599 1b70 E78C      		move.b (%a4),%d1
68K GAS  file.s 			page 51


 2600 1b72 D883      		add.l %d0,%d0
 2601 1b74 D884      		add.l %d2,%d0
 2602 1b76 D883      		lsl.l #3,%d0
 2603 1b78 2A0A      		add.l %d2,%d0
 2604 1b7a DA84      		add.l %d0,%d0
 2605 1b7c 3C7C 000C 		move.l %d0,%a0
 2606 1b80 DDC5      		add.l %d2,%a0
 2607 1b82 7000      		lea (%a3,%a0.l),%a0
 2608 1b84 1016      		move.b #1,6(%a0,%d1.l)
 2609 1b86 E188      	.L175:
 2610 1b88 802E 0001 		addq.l #1,%d2
 2611 1b8c 3040      		lea (83,%a2),%a2
 2612 1b8e 2F08      		jra .L166
 2613 1b90 306F 0032 	.L183:
 2614 1b94 90C9      		move.l %d1,%a0
 2615 1b96 3048      		add.l %d2,%a0
 2616 1b98 2F08      		add.l %a0,%a0
 2617 1b9a 226F 0048 		add.l %d2,%a0
 2618 1b9e 4E91      		lea (%a3,%a0.l),%a0
 2619 1ba0 41EB 001F 		lea (12,%a0),%a1
 2620 1ba4 D1C8      		moveq #0,%d1
 2621 1ba6 2208      		move.b (%a1),%d1
 2622 1ba8 D284      		lsl.l #8,%d1
 2623 1baa 307C 000A 		move.l %d1,%d3
 2624 1bae D1C5      		or.b 13(%a0),%d3
 2625 1bb0 7000      		lea (16,%a0),%a0
 2626 1bb2 1010      		moveq #0,%d1
 2627 1bb4 E188      		move.b (%a0),%d1
 2628 1bb6 8028 0001 		lsl.l #8,%d1
 2629 1bba 206F 0044 		or.b 1(%a0),%d1
 2630 1bbe 2F50 0038 		add.w %d3,%d1
 2631 1bc2 906F 003A 		move.w %d1,%d3
 2632 1bc6 3A00      		lsr.w #8,%d3
 2633 1bc8 E04D      		move.b %d3,(%a1)
 2634 1bca 1585 1801 		move.b %d1,1(%a1)
 2635 1bce 1580 1802 		jra .L184
 2636               	.L180:
 2637 1bd2 41EB 0021 		move.l %d4,%a0
 2638 1bd6 D1C8      		move.l (%a0),-(%sp)
 2639 1bd8 D888      		move.l 52(%sp),%a1
 2640 1bda 7000      		move.l (%a1),-(%sp)
 2641 1bdc 1016      		lea (__modsi3:w,%pc),%a0
 2642 1bde E188      		jsr (%a0)
 2643 1be0 802E 0001 		addq.l #8,%sp
 2644 1be4 2200      		tst.l %d0
 2645 1be6 E089      		jne .L186
 2646 1be8 1581 4801 		lea (getRandom:w,%pc),%a6
 2647 1bec 1580 4802 		jsr (%a6)
 2648 1bf0 4FEF 000C 		move.l %d3,-(%sp)
 2649               		move.l %d0,-(%sp)
 2650 1bf4 220B      		lea (__mulsi3:w,%pc),%a0
 2651 1bf6 D28B      		jsr (%a0)
 2652 1bf8 D281      		addq.l #8,%sp
 2653 1bfa 2002      		pea 100.w
 2654 1bfc D082      		move.l %d0,-(%sp)
 2655 1bfe D083      		lea (__divsi3:w,%pc),%a0
 2656 1c00 E788      		jsr (%a0)
68K GAS  file.s 			page 52


 2657 1c02 D083      		addq.l #8,%sp
 2658 1c04 D080      		move.l %d0,%d1
 2659 1c06 D083      		add.l %d0,%d1
 2660 1c08 D280      		add.l %d1,%d1
 2661 1c0a 41F2 1846 		add.l %d0,%d1
 2662 1c0e 7200      		lsl.l #3,%d1
 2663 1c10 122C 0021 		add.l %d0,%d1
 2664 1c14 D281      		add.l %d1,%d1
 2665 1c16 D281      		add.l %d0,%d1
 2666 1c18 D280      		cmp.b #4,(%a3,%d1.l)
 2667 1c1a 43F2 1822 		jne .L186
 2668 1c1e 7800      		jsr (%a6)
 2669 1c20 1811      		jsr (%a6)
 2670 1c22 E14C      	.L186:
 2671 1c24 4844      		moveq #0,%d6
 2672 1c26 4244      		move.b (%a4),%d6
 2673 1c28 7200      		move.l %d2,%d3
 2674 1c2a 1229 0001 		add.l %d2,%d3
 2675 1c2e 4841      		move.l %d3,%d0
 2676 1c30 4241      		add.l %d3,%d0
 2677 1c32 8881      		add.l %d2,%d0
 2678 1c34 7200      		lsl.l #3,%d0
 2679 1c36 1229 0002 		move.l %d0,%a0
 2680 1c3a E189      		add.l %d2,%a0
 2681 1c3c 8284      		add.l %a0,%a0
 2682 1c3e 8229 0003 		add.l %d2,%a0
 2683 1c42 2401      		lea (%a3,%a0.l),%a0
 2684 1c44 4242      		lea (10,%a0),%a1
 2685 1c46 4842      		moveq #0,%d0
 2686 1c48 E04A      		move.b (%a1),%d0
 2687 1c4a 1142 0001 		lsl.l #8,%d0
 2688 1c4e 2401      		or.b 1(%a1),%d0
 2689 1c50 4242      		move.w %d0,%d1
 2690 1c52 4842      		ext.l %d1
 2691 1c54 1142 0002 		moveq #12,%d5
 2692 1c58 2401      		add.l %a0,%d5
 2693 1c5a E08A      		tst.b 58(%a2)
 2694 1c5c 1142 0003 		jeq .L188
 2695 1c60 1141 0004 		moveq #14,%d7
 2696 1c64 41F2 0800 		lea (%a0,%d7.l),%a6
 2697 1c68 4233 8806 		moveq #0,%d0
 2698               		move.b (%a6),%d0
 2699 1c6c 5283      		lsl.l #8,%d0
 2700 1c6e 49EC 0053 		or.b 1(%a6),%d0
 2701 1c72 6000 FE20 		add.w %d1,%d0
 2702               		move.w %d0,%d7
 2703 1c76 2F00      		lsr.w #8,%d7
 2704 1c78 4DEE 000C 		move.b %d7,(%a1)
 2705 1c7c 7000      		move.b %d0,1(%a1)
 2706 1c7e 1016      		move.l %d5,%a1
 2707 1c80 E188      		moveq #0,%d1
 2708 1c82 802E 0001 		move.b (%a1),%d1
 2709 1c86 3240      		lsl.l #8,%d1
 2710 1c88 2F09      		or.b 1(%a1),%d1
 2711 1c8a 2F05      		lea (16,%a0),%a1
 2712 1c8c 206F 0048 		moveq #0,%d0
 2713 1c90 4E90      		move.b (%a1),%d0
68K GAS  file.s 			page 53


 2714 1c92 41EB 001F 		lsl.l #8,%d0
 2715 1c96 D1C8      		or.b 17(%a0),%d0
 2716 1c98 2008      		add.w %d0,%d1
 2717 1c9a D084      		move.w %d1,%d0
 2718 1c9c 2246      		lsr.w #8,%d0
 2719 1c9e 7200      		move.l %d5,%a6
 2720 1ca0 1211      		move.b %d0,(%a6)
 2721 1ca2 E189      		move.b %d1,1(%a6)
 2722 1ca4 8229 0001 		move.b #1,6(%a0,%d6.l)
 2723 1ca8 2A01      	.L189:
 2724 1caa E08D      		move.l %d3,%d0
 2725 1cac 1585 0801 		add.l %d3,%d0
 2726 1cb0 1581 0802 		add.l %d2,%d0
 2727 1cb4 6000 FF1C 		lsl.l #3,%d0
 2728               		move.l %d0,%a0
 2729 1cb8 0C2C 0001 		add.l %d2,%a0
 2729      0018 
 2730 1cbe 6600 01B6 		add.l %a0,%a0
 2731 1cc2 78FF      		add.l %d2,%a0
 2732               		lea (%a3,%a0.l),%a0
 2733 1cc4 D482      		lea (10,%a0),%a1
 2734 1cc6 D483      		moveq #0,%d0
 2735 1cc8 E78A      		move.b (%a1),%d0
 2736 1cca D483      		lsl.l #8,%d0
 2737 1ccc D482      		or.b 11(%a0),%d0
 2738 1cce D483      		add.w #-8200,%d0
 2739 1cd0 2E0A      		cmp.w #3600,%d0
 2740 1cd2 DE82      		jls .L190
 2741 1cd4 367C 000C 		moveq #0,%d1
 2742 1cd8 D7C7      		move.b 19(%a0),%d1
 2743 1cda 7000      		lsl.w #8,%d1
 2744 1cdc 1013      		swap %d1
 2745 1cde E188      		clr.w %d1
 2746 1ce0 802B 0001 		moveq #0,%d0
 2747 1ce4 48C0      		move.b 20(%a0),%d0
 2748 1ce6 3204      		swap %d0
 2749 1ce8 E949      		clr.w %d0
 2750 1cea 3C44      		or.l %d0,%d1
 2751 1cec 9CC1      		moveq #0,%d0
 2752 1cee 320E      		move.b 21(%a0),%d0
 2753 1cf0 D26F 002A 		lsl.l #8,%d0
 2754               		or.l %d1,%d0
 2755 1cf4 0839 0002 		or.b 22(%a0),%d0
 2755      FFFF FEE0 
 2755      67F6 
 2756 1cfe 11C1 FEF2 		neg.l %d0
 2757               		move.l %d0,%d1
 2758 1d02 0839 0002 		clr.w %d1
 2758      FFFF FEE0 
 2758      67F6 
 2759 1d0c E041      		swap %d1
 2760 1d0e 11C1 FEF0 		lsr.w #8,%d1
 2761               		move.b %d1,19(%a0)
 2762 1d12 0839 0002 		move.l %d0,%d1
 2762      FFFF FEE0 
 2762      67F6 
 2763 1d1c 11C0 FEF6 		clr.w %d1
68K GAS  file.s 			page 54


 2764               		swap %d1
 2765 1d20 0839 0002 		move.b %d1,20(%a0)
 2765      FFFF FEE0 
 2765      67F6 
 2766 1d2a 11FC 0001 		move.l %d0,%d1
 2766      FEE4 
 2767 1d30 7000      		lsr.l #8,%d1
 2768 1d32 1013      		move.b %d1,21(%a0)
 2769 1d34 E188      		move.b %d0,22(%a0)
 2770 1d36 802B 0001 	.L190:
 2771 1d3a 3040      		add.l %d3,%d3
 2772 1d3c 2F08      		add.l %d2,%d3
 2773 1d3e 3C7C 000A 		lsl.l #3,%d3
 2774 1d42 DDC7      		add.l %d2,%d3
 2775 1d44 7000      		add.l %d3,%d3
 2776 1d46 1016      		move.l %d3,%a0
 2777 1d48 E188      		add.l %d2,%a0
 2778 1d4a 802E 0001 		lea (%a3,%a0.l),%a0
 2779 1d4e 2204      		move.b #1,6(%a0,%d6.l)
 2780 1d50 E989      		jra .L175
 2781 1d52 9284      	.L188:
 2782 1d54 48C0      		moveq #0,%d0
 2783 1d56 2241      		move.b 19(%a0),%d0
 2784 1d58 4871 0800 		lsl.w #8,%d0
 2785 1d5c 206F 0038 		swap %d0
 2786 1d60 4E90      		clr.w %d0
 2787               		moveq #0,%d7
 2788 1d62 0839 0002 		move.b 20(%a0),%d7
 2788      FFFF FEE0 
 2788      67F6 
 2789 1d6c 11FC 0003 		swap %d7
 2789      FEE4 
 2790 1d72 7000      		clr.w %d7
 2791 1d74 1013      		or.l %d0,%d7
 2792 1d76 E188      		moveq #0,%d0
 2793 1d78 802B 0001 		move.b 21(%a0),%d0
 2794 1d7c 3240      		lsl.l #8,%d0
 2795 1d7e 2F09      		or.l %d7,%d0
 2796 1d80 7000      		or.b 22(%a0),%d0
 2797 1d82 1016      		sub.w %d0,%d1
 2798 1d84 E188      		move.w %d1,%d0
 2799 1d86 802E 0001 		move.w %d1,%d7
 2800 1d8a 2C04      		lsr.w #8,%d7
 2801 1d8c DC84      		move.b %d7,(%a1)
 2802 1d8e 2A06      		move.b %d1,1(%a1)
 2803 1d90 DA84      		moveq #0,%d1
 2804 1d92 2205      		move.b 23(%a2),%d1
 2805 1d94 E989      		move.w %d0,%a1
 2806 1d96 9285      		move.l %d1,%a0
 2807 1d98 48C0      		pea (%a1,%a0.l)
 2808 1d9a 2041      		lea (getSinPathY:w,%pc),%a0
 2809 1d9c 4870 0800 		jsr (%a0)
 2810 1da0 226F 0040 		addq.l #4,%sp
 2811 1da4 4E91      		move.w %d0,%d1
 2812               		lsr.w #8,%d1
 2813 1da6 0839 0002 		move.l %d5,%a6
 2813      FFFF FEE0 
68K GAS  file.s 			page 55


 2813      67F6 
 2814 1db0 11FC 0002 		move.b %d1,(%a6)
 2814      FEE4 
 2815 1db6 7000      		move.b %d0,1(%a6)
 2816 1db8 1013      		jra .L189
 2817 1dba E188      	.L176:
 2818 1dbc 802B 0001 		move.l %d2,%d0
 2819 1dc0 3040      		add.l %d2,%d0
 2820 1dc2 2F08      		add.l %d0,%d0
 2821 1dc4 7000      		add.l %d2,%d0
 2822 1dc6 1016      		lsl.l #3,%d0
 2823 1dc8 E188      		add.l %d2,%d0
 2824 1dca 802E 0001 		add.l %d0,%d0
 2825 1dce 2204      		add.l %d2,%d0
 2826 1dd0 ED89      		lea (%a3,%d0.l),%a0
 2827 1dd2 D284      		lea (10,%a0),%a1
 2828 1dd4 48C0      		moveq #0,%d0
 2829 1dd6 2241      		move.b (%a1),%d0
 2830 1dd8 4871 0800 		lsl.l #8,%d0
 2831 1ddc 206F 0048 		move.l %d0,%d1
 2832 1de0 4E90      		or.b 11(%a0),%d1
 2833               		moveq #14,%d3
 2834 1de2 0839 0002 		lea (%a0,%d3.l),%a6
 2834      FFFF FEE0 
 2834      67F6 
 2835 1dec 11FC 0000 		moveq #0,%d0
 2835      FEE4 
 2836 1df2 7000      		move.b (%a6),%d0
 2837 1df4 1013      		lsl.l #8,%d0
 2838 1df6 E188      		or.b 1(%a6),%d0
 2839 1df8 802B 0001 		add.w %d1,%d0
 2840 1dfc 3240      		move.w %d0,%d1
 2841 1dfe 2F09      		lsr.w #8,%d1
 2842 1e00 7000      		move.b %d1,(%a1)
 2843 1e02 1016      		move.b %d0,11(%a0)
 2844 1e04 E188      		lea (12,%a0),%a1
 2845 1e06 802E 0001 		moveq #0,%d0
 2846 1e0a DC86      		move.b (%a1),%d0
 2847 1e0c D886      		lsl.l #8,%d0
 2848 1e0e 2C04      		move.l %d0,%d1
 2849 1e10 E98E      		or.b 13(%a0),%d1
 2850 1e12 D886      		moveq #16,%d3
 2851 1e14 48C0      		lea (%a0,%d3.l),%a6
 2852 1e16 2044      		moveq #0,%d0
 2853 1e18 4870 0800 		move.b (%a6),%d0
 2854 1e1c 226F 0050 		lsl.l #8,%d0
 2855 1e20 4E91      		or.b 1(%a6),%d0
 2856 1e22 226F 0054 		add.w %d1,%d0
 2857 1e26 7000      		move.w %d0,%d1
 2858 1e28 1011      		lsr.w #8,%d1
 2859 1e2a 2040      		move.b %d1,(%a1)
 2860 1e2c 43E8 001F 		move.b %d0,13(%a0)
 2861 1e30 D3C9      		jra .L193
 2863 1e34 D082      		.align	2
 2864 1e36 7200      		.globl	drawDynObj
 2866 1e3a E189      	drawDynObj:
 2867 1e3c 822E 0001 		lea (-28,%sp),%sp
68K GAS  file.s 			page 56


 2868 1e40 2801      		movem.l #16186,-(%sp)
 2869 1e42 E08C      		lea (listDynDefender:w,%pc),%a4
 2870 1e44 1584 0801 		moveq #0,%d3
 2871 1e48 1581 0802 		move.l %a4,%a2
 2872 1e4c 43E8 0021 		lea (gNoOfDynObj:w,%pc),%a0
 2873 1e50 D3C9      		move.l %a0,64(%sp)
 2874 1e52 D489      		lea (NKClib_page:w,%pc),%a1
 2875 1e54 7000      		move.l %a1,52(%sp)
 2876 1e56 1013      		lea (GDP_DRAWTO:w,%pc),%a6
 2877 1e58 E188      		move.l %a6,48(%sp)
 2878 1e5a 802B 0001 		lea (gXPosWorld:w,%pc),%a0
 2879 1e5e 2200      		move.l %a0,56(%sp)
 2880 1e60 E089      		lea (CMDPRINT3:w,%pc),%a1
 2881 1e62 1581 2801 		move.l %a1,60(%sp)
 2882 1e66 1580 2802 	.L195:
 2883 1e6a 4230 7806 		move.l 64(%sp),%a6
 2884 1e6e 4FEF 0020 		cmp.l (%a6),%d3
 2885 1e72 6000 FDF8 		jlt .L202
 2886               		movem.l (%sp)+,#23804
 2887 1e76 7801      		lea (28,%sp),%sp
 2888 1e78 6000 FE4A 		rts
 2889               	.L202:
 2890               		move.b (%a4),%d1
 2891               		jeq .L196
 2892               		move.l 52(%sp),%a0
 2893               		moveq #0,%d0
 2894 1e7c 4FEF FFF4 		move.b (%a0),%d0
 2895 1e80 48E7 3F3A 		move.l %d0,%a3
 2896               		move.l %d3,%d2
 2897 1e84 0839 0002 		add.l %d3,%d2
 2897      FFFF FEE0 
 2897      67F6 
 2898 1e8e 11FC 0001 		move.l %d2,%d4
 2898      FEE0 
 2899               		add.l %d2,%d4
 2900 1e94 0839 0002 		add.l %d3,%d4
 2900      FFFF FEE0 
 2900      67F6 
 2901 1e9e 11FC 0061 		lsl.l #3,%d4
 2901      FEE6 
 2902 1ea4 47FA 0000 		add.l %d3,%d4
 2903 1ea8 7800      		add.l %d4,%d4
 2904 1eaa 244B      		add.l %d3,%d4
 2905 1eac 41FA 0000 		lea (%a2,%d4.l),%a6
 2906 1eb0 2F48 0028 		lea (%a6,%a3.l),%a0
 2907 1eb4 49FA 0000 		cmp.b #1,8(%a0)
 2908 1eb8 43FA E1AA 		jne .L196
 2909 1ebc 2F49 002C 		cmp.b #1,6(%a0)
 2910 1ec0 4DFA 0000 		jne .L196
 2911 1ec4 41FA 0000 		moveq #10,%d6
 2912 1ec8 2F48 0030 		add.l %a6,%d6
 2913               		move.l %d6,%a1
 2914 1ecc 226F 0028 		moveq #0,%d0
 2915 1ed0 B891      		move.b (%a1),%d0
 2916 1ed2 6D2A      		lsl.l #8,%d0
 2917               		or.b 1(%a1),%d0
 2918 1ed4 0839 0002 		move.w %d0,%a0
68K GAS  file.s 			page 57


 2918      FFFF FEE0 
 2918      67F6 
 2919 1ede 11FC 0011 		move.l %a0,40(%sp)
 2919      FEE6 
 2920               		cmp.b #3,%d1
 2921 1ee4 0839 0002 		jeq .L197
 2921      FFFF FEE0 
 2921      67F6 
 2922 1eee 11FC 0000 		moveq #0,%d0
 2922      FEE0 
 2923 1ef4 4CDF 5CFC 		move.b 33(%a4),%d0
 2924 1ef8 4FEF 000C 		add.l %d0,%d0
 2925 1efc 4E75      		add.l %d0,%d0
 2926               		add.l %d4,%d0
 2927 1efe 1613      		lea 34(%a2,%d0.l),%a1
 2928 1f00 6700 01B0 		moveq #0,%d0
 2929 1f04 1214      		move.b (%a1),%d0
 2930 1f06 7000      		lsl.w #8,%d0
 2931 1f08 1001      		swap %d0
 2932 1f0a 2040      		clr.w %d0
 2933 1f0c 2404      		moveq #0,%d5
 2934 1f0e D484      		move.b 1(%a1),%d5
 2935 1f10 2002      		swap %d5
 2936 1f12 D082      		clr.w %d5
 2937 1f14 D084      		or.l %d0,%d5
 2938 1f16 E788      		moveq #0,%d0
 2939 1f18 D084      		move.b 2(%a1),%d0
 2940 1f1a D080      		lsl.l #8,%d0
 2941 1f1c D084      		or.l %d5,%d0
 2942 1f1e 43F2 0800 		or.b 3(%a1),%d0
 2943 1f22 0C30 0001 		move.w %a0,%d5
 2943      9806 
 2944 1f28 6600 015C 		ext.l %d5
 2945 1f2c 0C03 0003 		cmp.b #4,%d1
 2946 1f30 6700 0234 		jeq .L198
 2947 1f34 0C03 0004 		subq.b #6,%d1
 2948 1f38 6700 00A4 		cmp.b #1,%d1
 2949 1f3c 5D03      		jhi .L199
 2950 1f3e 0C03 0001 	.L198:
 2951 1f42 6300 009A 		move.l 56(%sp),%a6
 2952 1f46 7621      		move.l (%a6),%a1
 2953 1f48 D688      		lea (-59,%a1),%a6
 2954 1f4a D683      		cmp.l %a6,%d5
 2955 1f4c D680      		jlt .L200
 2956 1f4e 7200      		move.l %a1,%d1
 2957 1f50 1232 3801 		add.l #571,%d1
 2958 1f54 E189      		cmp.l %d1,%d5
 2959 1f56 8232 3802 		jgt .L200
 2960 1f5a 48C1      		move.l %d0,-(%sp)
 2961 1f5c 41E8 001F 		move.l %d2,%d4
 2962 1f60 D1C8      		add.l %d2,%d4
 2963 1f62 D1C0      		add.l %d3,%d4
 2964 1f64 7000      		lsl.l #3,%d4
 2965 1f66 1032 8801 		add.l %d3,%d4
 2966 1f6a E188      		add.l %d4,%d4
 2967 1f6c 8032 8802 		add.l %d3,%d4
 2968 1f70 0640 FFF2 		move.l %a2,%d5
68K GAS  file.s 			page 58


 2969               		add.l %d4,%d5
 2970 1f74 0839 0002 		move.w #12,%a6
 2970      FFFF FEE0 
 2970      67F6 
 2971 1f7e 11C0 FEF2 		add.l %d5,%a6
 2972               		moveq #0,%d0
 2973 1f82 0839 0002 		move.b (%a6),%d0
 2973      FFFF FEE0 
 2973      67F6 
 2974 1f8c E040      		lsl.l #8,%d0
 2975 1f8e 11C0 FEF0 		or.b 1(%a6),%d0
 2976               		move.w %d0,%a0
 2977 1f92 0839 0002 		move.l %a0,-(%sp)
 2977      FFFF FEE0 
 2977      67F6 
 2978 1f9c 11C1 FEF6 		move.w 50(%sp),%a0
 2979               		sub.w %a1,%a0
 2980 1fa0 0839 0002 		move.w %a0,%a0
 2980      FFFF FEE0 
 2980      67F6 
 2981 1faa 11FC 000A 		move.l %a0,-(%sp)
 2981      FEE0 
 2982 1fb0 1014      		move.l 72(%sp),%a1
 2983 1fb2 7200      		jsr (%a1)
 2984 1fb4 1200      		lea (31,%a3),%a0
 2985 1fb6 4A31 1808 		add.l %a0,%a0
 2986 1fba 6600 00CA 		move.l %a0,%d1
 2987 1fbe 4A00      		add.l %d4,%d1
 2988 1fc0 57C0      		move.w #10,%a0
 2989               		add.l %d5,%a0
 2990 1fc2 4880      		moveq #0,%d0
 2991 1fc4 3040      		move.b (%a0),%d0
 2992 1fc6 93C8      		lsl.l #8,%d0
 2993 1fc8 4A29 0008 		or.b 1(%a0),%d0
 2994 1fcc 6600 00B8 		move.l 68(%sp),%a0
 2995 1fd0 4878 0053 		move.l (%a0),56(%sp)
 2996 1fd4 42A7      		sub.w 58(%sp),%d0
 2997 1fd6 2F0B      		move.w %d0,%d5
 2998 1fd8 4E96      		lsr.w #8,%d5
 2999 1fda 6000 0182 		move.b %d5,1(%a2,%d1.l)
 3000               		move.b %d0,2(%a2,%d1.l)
 3001 1fde 2002      	.L210:
 3002 1fe0 D082      		lea (33,%a3),%a0
 3003 1fe2 D084      		add.l %a0,%a0
 3004 1fe4 E788      		add.l %a0,%d4
 3005 1fe6 D084      		moveq #0,%d0
 3006 1fe8 D080      		move.b (%a6),%d0
 3007 1fea D084      		lsl.l #8,%d0
 3008 1fec 260A      		or.b 1(%a6),%d0
 3009 1fee D680      		move.l %d0,%d1
 3010 1ff0 4A30 3808 		lsr.l #8,%d1
 3011 1ff4 6600 00C6 		move.b %d1,1(%a2,%d4.l)
 3012 1ff8 4A01      		move.b %d0,2(%a2,%d4.l)
 3013 1ffa 57C1      		lea (12,%sp),%sp
 3014 1ffc 4881      	.L200:
 3015 1ffe 3241      		move.l %a3,%d1
 3016 2000 9689      		add.l %a3,%d1
68K GAS  file.s 			page 59


 3017 2002 2243      		add.l %d1,%d1
 3018 2004 4A29 0008 		move.l %d2,%d0
 3019 2008 6600 00B2 		add.l %d2,%d0
 3020 200c 2208      		add.l %d3,%d0
 3021 200e D288      		lsl.l #3,%d0
 3022 2010 D281      		add.l %d3,%d0
 3023 2012 D280      		add.l %d0,%d0
 3024 2014 43F2 1846 		add.l %d3,%d0
 3025 2018 7C00      		add.l %d0,%d1
 3026 201a 1C29 0001 		lea 70(%a2,%d1.l),%a0
 3027 201e E14E      		moveq #0,%d1
 3028 2020 4846      		move.b 33(%a4),%d1
 3029 2022 4246      		add.l %d1,%d1
 3030 2024 7200      		add.l %d1,%d1
 3031 2026 1229 0002 		add.l %d0,%d1
 3032 202a 4841      		lea 34(%a2,%d1.l),%a1
 3033 202c 4241      		moveq #0,%d4
 3034 202e 8C81      		move.b (%a1),%d4
 3035 2030 7200      		lsl.w #8,%d4
 3036 2032 1229 0003 		swap %d4
 3037 2036 E189      		clr.w %d4
 3038 2038 8286      		moveq #0,%d1
 3039 203a 8229 0004 		move.b 1(%a1),%d1
 3040 203e 2F01      		swap %d1
 3041 2040 43E8 0021 		clr.w %d1
 3042 2044 D3C9      		or.l %d1,%d4
 3043 2046 2209      		moveq #0,%d1
 3044 2048 D280      		move.b 2(%a1),%d1
 3045 204a 7600      		lsl.l #8,%d1
 3046 204c 1632 1801 		or.l %d4,%d1
 3047 2050 E18B      		or.b 3(%a1),%d1
 3048 2052 8632 1802 		move.l %d1,%d2
 3049 2056 3243      		clr.w %d2
 3050 2058 2F09      		swap %d2
 3051 205a 41E8 001F 		lsr.w #8,%d2
 3052 205e D1C8      		move.b %d2,1(%a0)
 3053 2060 D088      		move.l %d1,%d2
 3054 2062 7200      		clr.w %d2
 3055 2064 1232 0801 		swap %d2
 3056 2068 E189      		move.b %d2,2(%a0)
 3057 206a 8232 0802 		move.l %d1,%d2
 3058 206e 3041      		lsr.l #8,%d2
 3059 2070 2F08      		move.b %d2,3(%a0)
 3060 2072 41FA E142 		move.b %d1,4(%a0)
 3061 2076 4E90      		lea (%a2,%d0.l),%a0
 3062 2078 4878 0053 		clr.b 6(%a3,%a0.l)
 3063 207c 42A7      	.L196:
 3064 207e 2F0B      		addq.l #1,%d3
 3065 2080 4E96      		lea (83,%a4),%a4
 3066 2082 4FEF 0018 		jra .L195
 3067               	.L199:
 3068 2086 1014      		move.l %d0,-(%sp)
 3069 2088 7200      		lea (12,%a6),%a6
 3070 208a 1200      		moveq #0,%d0
 3071 208c D482      		move.b (%a6),%d0
 3072 208e D484      		lsl.l #8,%d0
 3073 2090 E78A      		or.b 1(%a6),%d0
68K GAS  file.s 			page 60


 3074 2092 2042      		move.w %d0,%a1
 3075 2094 D1C4      		move.l %a1,-(%sp)
 3076 2096 D1C8      		move.l %d5,-(%sp)
 3077 2098 D1C4      		move.l 72(%sp),%a0
 3078 209a 41F2 8800 		jsr (%a0)
 3079 209e 4A30 1808 		lea (31,%a3),%a0
 3080 20a2 660E      		add.l %a0,%a0
 3081 20a4 4A00      		move.l %a0,%d0
 3082 20a6 57C0      		add.l %d4,%d0
 3083 20a8 4880      		move.l %d6,%a1
 3084 20aa 3240      		moveq #0,%d1
 3085 20ac 91C9      		move.b (%a1),%d1
 3086 20ae 4228 0008 		lsl.l #8,%d1
 3087               		or.b 1(%a1),%d1
 3088 20b2 5284      		move.l %d1,%d5
 3089 20b4 47EB 0053 		lsr.l #8,%d5
 3090 20b8 6000 FE12 		move.b %d5,1(%a2,%d0.l)
 3091               		move.b %d1,2(%a2,%d0.l)
 3092 20bc 226F 0030 		jra .L210
 3093 20c0 2A11      	.L197:
 3094 20c2 2002      		cmp.b #1,24(%a4)
 3095 20c4 D082      		jne .L203
 3096 20c6 D084      		moveq #-1,%d4
 3097 20c8 E788      	.L201:
 3098 20ca D084      		add.l %d2,%d2
 3099 20cc D080      		add.l %d3,%d2
 3100 20ce D084      		lsl.l #3,%d2
 3101 20d0 43F2 080A 		add.l %d3,%d2
 3102 20d4 7200      		add.l %d2,%d2
 3103 20d6 1211      		add.l %d3,%d2
 3104 20d8 E189      		move.l %a2,%d7
 3105 20da 8229 0001 		add.l %d2,%d7
 3106 20de 48C1      		move.w #12,%a3
 3107 20e0 769D      		add.l %d7,%a3
 3108 20e2 D685      		moveq #0,%d0
 3109 20e4 B283      		move.b (%a3),%d0
 3110 20e6 6D9E      		lsl.l #8,%d0
 3111 20e8 2245      		or.b 1(%a3),%d0
 3112 20ea 43E9 0263 		ext.l %d0
 3113 20ee B3C1      		move.w %d4,%d1
 3114 20f0 6D94      		lsl.w #4,%d1
 3115 20f2 2208      		move.w %d4,%a6
 3116 20f4 D288      		sub.w %d1,%a6
 3117 20f6 D281      		move.w %a6,%d1
 3118 20f8 D280      		add.w 42(%sp),%d1
 3119 20fa 43F2 1846 	#APP
 3120 20fe 7C00      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3121 2100 1C29 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3122 2104 E14E      	| 0 "" 2
 3123 2106 4846      	#NO_APP
 3124 2108 4246      		move.b %d1,-270.w
 3125 210a 7200      	#APP
 3126 210c 1229 0002 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3127 2110 4841      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3128 2112 4241      	| 0 "" 2
 3129 2114 8C81      	#NO_APP
 3130 2116 7200      		asr.w #8,%d1
68K GAS  file.s 			page 61


 3131 2118 1229 0003 		move.b %d1,-272.w
 3132 211c E189      	#APP
 3133 211e 8286      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3134 2120 8229 0004 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3135 2124 2F01      	| 0 "" 2
 3136 2126 43E8 0021 	#NO_APP
 3137 212a D3C9      		move.b %d0,-266.w
 3138 212c 2209      	#APP
 3139 212e D280      	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3140 2130 7600      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3141 2132 1632 1801 	| 0 "" 2
 3142 2136 E18B      	#NO_APP
 3143 2138 8632 1802 		move.b #1,-284.w
 3144 213c 3243      		moveq #0,%d0
 3145 213e 2F09      		move.b (%a3),%d0
 3146 2140 41E8 001F 		lsl.l #8,%d0
 3147 2144 D1C8      		or.b 1(%a3),%d0
 3148 2146 D088      		move.w %d0,%a0
 3149 2148 7200      		move.l %a0,-(%sp)
 3150 214a 1232 0801 		move.w #10,%a6
 3151 214e E189      		add.l %d7,%a6
 3152 2150 8232 0802 		moveq #0,%d0
 3153 2154 3041      		move.b (%a6),%d0
 3154 2156 2F08      		lsl.l #8,%d0
 3155 2158 41FA E05C 		or.b 1(%a6),%d0
 3156 215c 4E90      		move.l %d4,%d1
 3157               		lsl.l #4,%d1
 3158 215e 4FEF 000C 		sub.l %d4,%d1
 3159 2162 6000 FF22 		ext.l %d0
 3160               		move.l %d1,%a1
 3161 2166 0C2B 0001 		pea (%a1,%d0.l)
 3161      0018 
 3162 216c 6600 00E8 		move.l 56(%sp),%a0
 3163 2170 72FF      		jsr (%a0)
 3164               	#APP
 3165 2172 43E8 0021 	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3166 2176 2009      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3167 2178 D089      	| 0 "" 2
 3168 217a 2602      	#NO_APP
 3169 217c D682      		move.b #3,-284.w
 3170 217e D684      		moveq #0,%d0
 3171 2180 E78B      		move.b (%a3),%d0
 3172 2182 D684      		lsl.l #8,%d0
 3173 2184 D683      		or.b 1(%a3),%d0
 3174 2186 D684      		move.w %d0,%a1
 3175 2188 2240      		move.l %a1,-(%sp)
 3176 218a D3C3      		moveq #0,%d0
 3177 218c 7000      		move.b (%a6),%d0
 3178 218e 1032 9801 		lsl.l #8,%d0
 3179 2192 E188      		or.b 1(%a6),%d0
 3180 2194 8032 9802 		move.l %d4,%d6
 3181 2198 48C0      		add.l %d4,%d6
 3182 219a 41E8 001F 		move.l %d6,%d5
 3183 219e D1C8      		add.l %d4,%d5
 3184 21a0 D1C3      		move.l %d5,%d1
 3185 21a2 7C00      		lsl.l #4,%d1
 3186 21a4 1C32 8801 		sub.l %d5,%d1
68K GAS  file.s 			page 62


 3187 21a8 E18E      		ext.l %d0
 3188 21aa 2E06      		move.l %d1,%a0
 3189 21ac 8E32 8802 		pea (%a0,%d0.l)
 3190 21b0 3C01      		move.l 64(%sp),%a1
 3191 21b2 E94E      		jsr (%a1)
 3192 21b4 3241      	#APP
 3193 21b6 92C6      	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3194 21b8 3C09      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3195 21ba DC47      	| 0 "" 2
 3196               	#NO_APP
 3197 21bc 0839 0002 		move.b #2,-284.w
 3197      FFFF FEE0 
 3197      67F6 
 3198 21c6 11C6 FEF2 		moveq #0,%d0
 3199               		move.b (%a3),%d0
 3200 21ca 0839 0002 		lsl.l #8,%d0
 3200      FFFF FEE0 
 3200      67F6 
 3201 21d4 E046      		or.b 1(%a3),%d0
 3202 21d6 11C6 FEF0 		move.w %d0,%a0
 3203               		move.l %a0,-(%sp)
 3204 21da 0839 0002 		moveq #0,%d0
 3204      FFFF FEE0 
 3204      67F6 
 3205 21e4 11C0 FEF6 		move.b (%a6),%d0
 3206 21e8 1E14      		lsl.l #8,%d0
 3207 21ea 7A00      		or.b 1(%a6),%d0
 3208 21ec 1A07      		move.l %d4,%d1
 3209 21ee 327C 0021 		lsl.l #6,%d1
 3210 21f2 D3C5      		add.l %d4,%d1
 3211 21f4 D3C9      		ext.l %d0
 3212 21f6 2009      		move.l %d1,%a1
 3213 21f8 D083      		pea (%a1,%d0.l)
 3214 21fa 7C00      		move.l 72(%sp),%a0
 3215 21fc 1C32 0801 		jsr (%a0)
 3216 2200 E18E      	#APP
 3217 2202 8C32 0802 	| 535 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3218 2206 3046      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3219 2208 2F08      	| 0 "" 2
 3220 220a 327C 001F 	#NO_APP
 3221 220e D3C5      		move.b #0,-284.w
 3222 2210 D3C9      		moveq #0,%d0
 3223 2212 2009      		move.b (%a3),%d0
 3224 2214 D083      		lsl.l #8,%d0
 3225 2216 7C00      		or.b 1(%a3),%d0
 3226 2218 1C32 0801 		move.w %d0,%a1
 3227 221c E18E      		move.l %a1,-(%sp)
 3228 221e 8C32 0802 		moveq #0,%d0
 3229 2222 2046      		move.b (%a6),%d0
 3230 2224 2001      		lsl.l #8,%d0
 3231 2226 D081      		or.b 1(%a6),%d0
 3232 2228 D081      		add.l %d6,%d6
 3233 222a 2C00      		add.l %d6,%d4
 3234 222c EB8E      		move.l %d4,%d6
 3235 222e D086      		lsl.l #4,%d6
 3236 2230 2240      		add.l %d6,%d4
 3237 2232 D3C1      		ext.l %d0
68K GAS  file.s 			page 63


 3238 2234 3048      		move.l %d4,%a0
 3239 2236 4870 9800 		pea (%a0,%d0.l)
 3240 223a 206F 0034 		move.l 80(%sp),%a1
 3241 223e 4E90      		jsr (%a1)
 3242 2240 43F2 3800 		move.l 84(%sp),%a1
 3243 2244 508F      		moveq #0,%d0
 3244 2246 4A31 5808 		move.b (%a1),%d0
 3245 224a 6600 FE3A 		move.l %d0,%a0
 3246 224e 4A07      		lea (31,%a0),%a1
 3247 2250 57C0      		add.l %a1,%a1
 3248 2252 6000 FD6E 		move.l %a1,%d0
 3249               		add.l %d2,%d0
 3250 2256 7201      		moveq #0,%d1
 3251 2258 6000 FF18 		move.b (%a6),%d1
 3252               		lsl.l #8,%d1
 3253               		or.b 1(%a6),%d1
 3254               		move.l %d1,%d4
 3255               		lsr.l #8,%d4
 3256               		move.b %d4,1(%a2,%d0.l)
 3257 225c 2F0B      		move.b %d1,2(%a2,%d0.l)
 3258 225e 2F0A      		lea (33,%a0),%a1
 3259 2260 223A 0000 		add.l %a1,%a1
 3260 2264 347A 0000 		add.l %a1,%d2
 3261 2268 327A 0000 		moveq #0,%d0
 3262 226c 41FA F0F4 		move.b (%a3),%d0
 3263 2270 47FA 0000 		lsl.l #8,%d0
 3264 2274 4A93      		or.b 1(%a3),%d0
 3265 2276 6622      		move.l %d0,%d1
 3266 2278 42A7      		lsr.l #8,%d1
 3267 227a 42A7      		move.b %d1,1(%a2,%d2.l)
 3268 227c 3641      		move.b %d0,2(%a2,%d2.l)
 3269 227e 2F0B      		clr.b 6(%a0,%d7.l)
 3270 2280 2F0A      		lea (32,%sp),%sp
 3271 2282 2F09      		jra .L196
 3272 2284 4878 0003 	.L203:
 3273 2288 4E90      		moveq #1,%d4
 3274 228a 2040      		jra .L201
 3276               		.align	2
 3277 2290 4FEF 0018 		.globl	clearDynObj
 3279 2296 265F      	clearDynObj:
 3280 2298 4E75      		lea (-12,%sp),%sp
 3281               		movem.l #16186,-(%sp)
 3282 229a 42A7      	#APP
 3283 229c 42A7      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3284 229e 4441      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3285 22a0 3641      	| 0 "" 2
 3286 22a2 2F0B      	#NO_APP
 3287 22a4 2F0A      		move.b #1,-288.w
 3288 22a6 2F09      	#APP
 3289 22a8 4878 0003 	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3290 22ac 4E90      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3291 22ae 2040      	| 0 "" 2
 3292 22b0 117C 0001 	#NO_APP
 3292      0018 
 3293 22b6 60D8      		move.b #97,-282.w
 3294               		lea (listDynDefender:w,%pc),%a3
 3295               		moveq #0,%d4
68K GAS  file.s 			page 64


 3296               		move.l %a3,%a2
 3297               		lea (gNoOfDynObj:w,%pc),%a0
 3298               		move.l %a0,40(%sp)
 3299 22b8 43FA FFA2 		lea (NKClib_page:w,%pc),%a4
 3300 22bc 4ED1      		lea (GDP_DRAWTO:w,%pc),%a1
 3301               		move.l %a1,44(%sp)
 3302               		lea (memset:w,%pc),%a6
 3303               		lea (gXPosWorld:w,%pc),%a0
 3304               		move.l %a0,48(%sp)
 3305               	.L212:
 3306 22be 2F0A      		move.l 40(%sp),%a1
 3307 22c0 2F02      		cmp.l (%a1),%d4
 3308 22c2 1038 FE60 		jlt .L223
 3309 22c6 1438 FE62 	#APP
 3310 22ca E14A      	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3311 22cc 0240 00FF 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3312 22d0 D440      	| 0 "" 2
 3313 22d2 1002      	#NO_APP
 3314 22d4 0002 0010 		move.b #17,-282.w
 3315 22d8 41FA 0000 	#APP
 3316 22dc 4290      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3317 22de 45FA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3318 22e2 0C00 FFFF 	| 0 "" 2
 3319 22e6 661C      	#NO_APP
 3320 22e8 41FA 0000 		move.b #0,-288.w
 3321 22ec 4290      		movem.l (%sp)+,#23804
 3322 22ee 41FA 0000 		lea (12,%sp),%sp
 3323 22f2 20BA 0000 		rts
 3324 22f6 7001      	.L223:
 3325 22f8 2480      		move.b (%a3),%d3
 3326 22fa 43FA E902 		jeq .L214
 3327 22fe 241F      		move.b (%a4),%d1
 3328 2300 245F      		moveq #0,%d0
 3329 2302 4ED1      		move.b %d1,%d0
 3330               		move.l %d0,%a0
 3331 2304 0800 0004 		move.l %d4,%d2
 3332 2308 6676      		add.l %d4,%d2
 3333 230a 7001      		move.l %d2,%d0
 3334 230c B092      		add.l %d2,%d0
 3335 230e 6610      		add.l %d4,%d0
 3336 2310 41FA FF4A 		lsl.l #3,%d0
 3337 2314 4E90      		add.l %d4,%d0
 3338 2316 41FA 0000 		add.l %d0,%d0
 3339 231a 20BA 0000 		add.l %d4,%d0
 3340 231e 4292      		lea (%a2,%d0.l),%a1
 3341               		cmp.b #1,6(%a0,%a1.l)
 3342 2320 41FA E820 		jne .L216
 3343 2324 0C02 FFFE 		cmp.b #3,%d3
 3344 2328 6746      		jeq .L217
 3345 232a 41FA E7F8 		cmp.b #4,%d3
 3346 232e 0C02 FFFD 		jeq .L218
 3347 2332 673C      		subq.b #6,%d3
 3348 2334 41FA E7C0 		cmp.b #1,%d3
 3349 2338 0C02 FFFB 		jls .L218
 3350 233c 6732      		moveq #33,%d3
 3351 233e 41FA E7CC 		add.l %a0,%d3
 3352 2342 0C02 FFF7 		add.l %d3,%d3
68K GAS  file.s 			page 65


 3353 2346 6728      		add.l %d0,%d3
 3354 2348 41FA E81A 		moveq #0,%d1
 3355 234c 0C02 FFFA 		move.b 1(%a2,%d3.l),%d1
 3356 2350 671E      		lsl.l #8,%d1
 3357 2352 41FA E838 		or.b 2(%a2,%d3.l),%d1
 3358 2356 0C02 FFF9 		ext.l %d1
 3359 235a 6714      		lea (31,%a0),%a0
 3360 235c 41FA E852 		add.l %a0,%a0
 3361 2360 0C02 FFF6 		add.l %d0,%a0
 3362 2364 670A      		moveq #0,%d0
 3363 2366 0C02 FFF5 		move.b 1(%a2,%a0.l),%d0
 3364 236a 660E      		lsl.l #8,%d0
 3365 236c 41FA E86A 		or.b 2(%a2,%a0.l),%d0
 3366               		add.w #-14,%d0
 3367 2370 4E90      	#APP
 3368 2372 41FA 0000 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3369 2376 20BA 0000 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3370               	| 0 "" 2
 3371 237a 241F      	#NO_APP
 3372 237c 245F      		move.b %d0,-270.w
 3373 237e 4E75      	#APP
 3374               	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3375 2380 7001      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3376 2382 2480      	| 0 "" 2
 3377 2384 609A      	#NO_APP
 3378               		asr.w #8,%d0
 3379               		move.b %d0,-272.w
 3380               	#APP
 3381 0011 2020 2000 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3382               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3383 0015 00        	| 0 "" 2
 3384               	#NO_APP
 3385               		move.b %d1,-266.w
 3386               	#APP
 3387               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3388               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3389 2386 48E7 303A 	| 0 "" 2
 3390 238a 3C7C FED0 	#NO_APP
 3391 238e 1616      		move.b #10,-288.w
 3392 2390 387C FED2 		move.b (%a4),%d0
 3393 2394 1014      		moveq #0,%d1
 3394 2396 45FA 0000 		move.b %d0,%d1
 3395 239a 700A      		tst.b 8(%a1,%d1.l)
 3396 239c 2480      		jne .L216
 3397 239e 257C 0000 		tst.b %d0
 3397      00C8 0004 
 3398 23a6 42AA 0008 		seq %d0
 3399 23aa 4878 0002 	.L231:
 3400 23ae 42A7      		ext.w %d0
 3401 23b0 487A 0000 		move.w %d0,%a0
 3402 23b4 47FA E0F0 		sub.l %a0,%a1
 3403 23b8 4E93      		tst.b 8(%a1)
 3404 23ba 700A      		jne .L216
 3405 23bc 2480      		pea 83.w
 3406 23be 257C 0000 		clr.l -(%sp)
 3406      00C8 0004 
 3407 23c6 42AA 0008 		move.l %a3,-(%sp)
68K GAS  file.s 			page 66


 3408 23ca 4878 0002 		jsr (%a6)
 3409 23ce 42A7      		jra .L229
 3410 23d0 487A 0000 	.L218:
 3411 23d4 4E93      		move.l %d2,%d0
 3412 23d6 7400      		add.l %d2,%d0
 3413 23d8 1403      		add.l %d4,%d0
 3414 23da 700A      		lsl.l #3,%d0
 3415 23dc 2480      		add.l %d4,%d0
 3416 23de 257C 0000 		add.l %d0,%d0
 3416      00C8 0004 
 3417 23e6 42AA 0008 		add.l %d4,%d0
 3418 23ea 4878 0001 		move.l %a2,%d3
 3419 23ee 2F02      		add.l %d0,%d3
 3420 23f0 487A 0000 		tst.b 8(%a0,%d3.l)
 3421 23f4 4E93      		jne .L220
 3422 23f6 700A      		tst.b %d1
 3423 23f8 2480      		seq %d1
 3424 23fa 257C 0000 		ext.w %d1
 3424      00C8 0004 
 3425 2402 42AA 0008 		move.w %d1,%a1
 3426 2406 4FEF 0024 		sub.l %a1,%d3
 3427 240a 4878 0001 		move.l %d3,%a1
 3428 240e 2F02      		tst.b 8(%a1)
 3429 2410 487A 0000 		jne .L220
 3430 2414 4E93      		move.l %a0,%d1
 3431 2416 4FEF 000C 		add.l %a0,%d1
 3432 241a 0C03 0070 		add.l %d1,%d1
 3433 241e 6608      		add.l %d0,%d1
 3434               		lea 70(%a2,%d1.l),%a1
 3435 2420 42A7      		moveq #0,%d6
 3436 2422 41FA 0000 		move.b 1(%a1),%d6
 3437 2426 4E90      		lsl.w #8,%d6
 3438               		swap %d6
 3439 2428 0C03 FF9B 		clr.w %d6
 3440 242c 67F2      		moveq #0,%d1
 3441 242e 4A03      		move.b 2(%a1),%d1
 3442 2430 6638      		swap %d1
 3443 2432 1416      		clr.w %d1
 3444 2434 0C02 FF80 		or.l %d1,%d6
 3445 2438 6202      		moveq #0,%d1
 3446 243a 1014      		move.b 3(%a1),%d1
 3447               		lsl.l #8,%d1
 3448 243c 0602 FF80 		or.l %d6,%d1
 3449 2440 0C02 0064 		or.b 4(%a1),%d1
 3450 2444 6706      		move.l %d1,-(%sp)
 3451 2446 0C02 FF84 		lea (33,%a0),%a1
 3452 244a 6608      		add.l %a1,%a1
 3453               		move.l %a1,%d1
 3454 244c 41FA E6D6 		add.l %d0,%d1
 3455 2450 4E90      		moveq #0,%d3
 3456 2452 7601      		move.b 1(%a2,%d1.l),%d3
 3457               		lsl.l #8,%d3
 3458 2454 0C02 0073 		or.b 2(%a2,%d1.l),%d3
 3459 2458 664E      		move.w %d3,%a1
 3460 245a 45FA E6E6 		move.l %a1,-(%sp)
 3461 245e 4E92      		lea (31,%a0),%a0
 3462 2460 4E92      		add.l %a0,%a0
68K GAS  file.s 			page 67


 3463               		add.l %a0,%d0
 3464 2462 41FA 0000 		moveq #0,%d1
 3465 2466 20BA 0000 		move.b 1(%a2,%d0.l),%d1
 3466               		lsl.l #8,%d1
 3467 246a 4CDF 5C0C 		or.b 2(%a2,%d0.l),%d1
 3468 246e 4E75      		move.w %d1,%a0
 3469               		move.l %a0,-(%sp)
 3470 2470 0C02 0078 		lea (CMDPRINT3:w,%pc),%a0
 3471 2474 6606      		jsr (%a0)
 3472 2476 41FA E694 		pea 83.w
 3473 247a 6036      		clr.l -(%sp)
 3474               		move.l %a3,-(%sp)
 3475 247c 0C02 0020 		jsr (%a6)
 3476 2480 6610      		lea (24,%sp),%sp
 3477 2482 41FA FDD8 	.L216:
 3478 2486 4E90      		move.b (%a4),%d0
 3479               		moveq #0,%d1
 3480 2488 43FA E774 		move.b %d0,%d1
 3481 248c 4CDF 5C0C 		add.l %d2,%d2
 3482 2490 4ED1      		add.l %d4,%d2
 3483               		lsl.l #3,%d2
 3484 2492 0C02 0071 		move.l %d2,%a0
 3485 2496 660A      		add.l %d4,%a0
 3486 2498 41FA 0000 		add.l %a0,%a0
 3487 249c 7005      		add.l %d4,%a0
 3488 249e 2080      		lea (%a2,%a0.l),%a0
 3489 24a0 60C0      		tst.b 8(%a0,%d1.l)
 3490               		jne .L214
 3491 24a2 4A03      		tst.b %d0
 3492 24a4 67E2      		seq %d0
 3493 24a6 60BA      		ext.w %d0
 3494               		move.w %d0,%a1
 3495 24a8 0C02 0065 		sub.l %a1,%a0
 3496 24ac 66C2      		clr.b 8(%a0)
 3497 24ae 41FA E646 	.L214:
 3498               		addq.l #1,%d4
 3499 24b2 4E90      		lea (83,%a3),%a3
 3500 24b4 60AC      		jra .L212
 3501               	.L220:
 3502               		move.l 48(%sp),%a1
 3503               		move.l (%a1),%d5
 3504               		move.l %d2,%d0
 3505               		add.l %d2,%d0
 3506 24b6 48E7 383A 		add.l %d4,%d0
 3507 24ba 223A 0000 		lsl.l #3,%d0
 3508 24be 7000      		add.l %d4,%d0
 3509 24c0 103A 0000 		add.l %d0,%d0
 3510 24c4 41FA 0000 		add.l %d4,%d0
 3511 24c8 D1C0      		lea 10(%a2,%d0.l),%a1
 3512 24ca 7000      		moveq #0,%d1
 3513               		move.b (%a1),%d1
 3514 24cc 41E8 0053 		lsl.l #8,%d1
 3515 24d0 B081      		or.b 1(%a1),%d1
 3516 24d2 6D00 0102 		ext.l %d1
 3517 24d6 7632      		moveq #-99,%d3
 3518 24d8 47FA DB48 		add.l %d5,%d3
 3519 24dc 45FA 0000 		cmp.l %d3,%d1
68K GAS  file.s 			page 68


 3520 24e0 41FA 0000 		jlt .L216
 3521 24e4 2408      		move.l %d5,%a1
 3522 24e6 4DFA 0000 		lea (611,%a1),%a1
 3523 24ea 49FA EE76 		cmp.l %d1,%a1
 3524               		jlt .L216
 3525 24ee 4E93      		move.l %a0,%d1
 3526 24f0 2800      		add.l %a0,%d1
 3527 24f2 4E93      		add.l %d1,%d1
 3528 24f4 487A 0000 		add.l %d0,%d1
 3529 24f8 2200      		lea 70(%a2,%d1.l),%a1
 3530 24fa D280      		moveq #0,%d6
 3531 24fc D281      		move.b 1(%a1),%d6
 3532 24fe D081      		lsl.w #8,%d6
 3533 2500 D080      		swap %d6
 3534 2502 4878 0064 		clr.w %d6
 3535 2506 2F00      		moveq #0,%d1
 3536 2508 4E92      		move.b 2(%a1),%d1
 3537 250a 508F      		swap %d1
 3538 250c 5B80      		clr.w %d1
 3539 250e 3040      		or.l %d1,%d6
 3540 2510 2F08      		moveq #0,%d1
 3541 2512 2004      		move.b 3(%a1),%d1
 3542 2514 D084      		lsl.l #8,%d1
 3543 2516 D080      		or.l %d6,%d1
 3544 2518 D084      		or.b 4(%a1),%d1
 3545 251a D080      		move.l %d1,-(%sp)
 3546 251c D080      		lea (33,%a0),%a1
 3547 251e 4878 0064 		add.l %a1,%a1
 3548 2522 2F00      		move.l %a1,%d1
 3549 2524 4E92      		add.l %d0,%d1
 3550 2526 508F      		moveq #0,%d3
 3551 2528 72F6      		move.b 1(%a2,%d1.l),%d3
 3552 252a D081      		lsl.l #8,%d3
 3553 252c 3040      		or.b 2(%a2,%d1.l),%d3
 3554 252e 2F08      		move.w %d3,%a1
 3555 2530 2042      		move.l %a1,-(%sp)
 3556 2532 3068 0002 		lea (31,%a0),%a0
 3557 2536 2F08      		add.l %a0,%a0
 3558 2538 306E 0002 		add.l %a0,%d0
 3559 253c 2F08      		moveq #0,%d1
 3560 253e 4878 0005 		move.b 1(%a2,%d0.l),%d1
 3561 2542 4E94      		lsl.l #8,%d1
 3562 2544 2800      		or.b 2(%a2,%d0.l),%d1
 3563 2546 4E93      		move.w %d1,%a0
 3564 2548 2200      		move.l %a0,-(%sp)
 3565 254a E989      		lea (CMDPRINT3:w,%pc),%a0
 3566 254c 9280      		jsr (%a0)
 3567 254e 2001      	.L229:
 3568 2550 D081      		lea (12,%sp),%sp
 3569 2552 4878 0064 		jra .L216
 3570 2556 2F00      	.L217:
 3571 2558 4E92      		cmp.b #1,24(%a3)
 3572 255a 0600 000A 		jne .L224
 3573 255e 2044      		moveq #-1,%d1
 3574 2560 1140 001A 	.L221:
 3575 2564 5383      		lea (33,%a0),%a1
 3576 2566 4FEF 0020 		move.l %a1,%d0
68K GAS  file.s 			page 69


 3577 256a 6682      		add.l %a1,%d0
 3578 256c 41FA 0000 		move.l %d2,%d3
 3579 2570 7028      		add.l %d2,%d3
 3580 2572 2080      		add.l %d4,%d3
 3581 2574 41FA 0000 		lsl.l #3,%d3
 3582 2578 7203      		add.l %d4,%d3
 3583 257a 2081      		add.l %d3,%d3
 3584 257c 41FA 0000 		add.l %d4,%d3
 3585 2580 7000      		move.l %d0,%a1
 3586 2582 1010      		add.l %d3,%a1
 3587 2584 E148      		moveq #0,%d0
 3588 2586 4840      		move.b 1(%a2,%a1.l),%d0
 3589 2588 4240      		lsl.l #8,%d0
 3590 258a 7200      		or.b 2(%a2,%a1.l),%d0
 3591 258c 123A 0000 		ext.l %d0
 3592 2590 4841      		lea (31,%a0),%a0
 3593 2592 4241      		add.l %a0,%a0
 3594 2594 8280      		add.l %d3,%a0
 3595 2596 7000      		moveq #0,%d6
 3596 2598 103A 0000 		move.b 1(%a2,%a0.l),%d6
 3597 259c E188      		lsl.l #8,%d6
 3598 259e 8280      		move.l %d6,%d7
 3599 25a0 7000      		or.b 2(%a2,%a0.l),%d7
 3600 25a2 103A 0000 		move.w %d1,%d6
 3601 25a6 8081      		lsl.w #4,%d6
 3602 25a8 5380      		move.w %d1,%a1
 3603 25aa 2200      		sub.w %d6,%a1
 3604 25ac 4241      		move.w %a1,%d6
 3605 25ae 4841      		add.w %d7,%d6
 3606 25b0 E049      	#APP
 3607 25b2 1081      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3608 25b4 2200      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3609 25b6 4241      	| 0 "" 2
 3610 25b8 4841      	#NO_APP
 3611 25ba 1141 0001 		move.b %d6,-270.w
 3612 25be 2200      	#APP
 3613 25c0 E089      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3614 25c2 1141 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3615 25c6 1140 0003 	| 0 "" 2
 3616 25ca 117C 0001 	#NO_APP
 3616      0014 
 3617 25d0 4CDF 5C1C 		asr.w #8,%d6
 3618 25d4 4E75      		move.b %d6,-272.w
 3619               	#APP
 3620 25d6 4228 FFB5 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 3621 25da 117C 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 3621      FFB3 
 3622 25e0 5280      	| 0 "" 2
 3623 25e2 6000 FEE8 	#NO_APP
 3624               		move.b %d0,-266.w
 3625               		move.b (%a4),%d7
 3626               		moveq #0,%d5
 3627               		move.b %d7,%d5
 3628               		move.w #33,%a1
 3629 25e6 48E7 3C20 		add.l %d5,%a1
 3630 25ea 243A 0000 		add.l %a1,%a1
 3631 25ee 760E      		move.l %a1,%d0
68K GAS  file.s 			page 70


 3632 25f0 4603      		add.l %d3,%d0
 3633 25f2 96BA 0000 		moveq #0,%d6
 3634 25f6 43FA 0000 		move.b 1(%a2,%d0.l),%d6
 3635 25fa 7200      		lsl.l #8,%d6
 3636 25fc 2809      		or.b 2(%a2,%d0.l),%d6
 3637 25fe 7A00      		move.w %d6,%a0
 3638 2600 1A3A 0000 		move.l %a0,-(%sp)
 3639               		move.w #31,%a1
 3640 2604 B282      		add.l %d5,%a1
 3641 2606 6D06      		add.l %a1,%a1
 3642 2608 4CDF 043C 		move.l %a1,%d0
 3643 260c 4E75      		add.l %d3,%d0
 3644               		moveq #0,%d6
 3645 260e 0C11 0005 		move.b 1(%a2,%d0.l),%d6
 3646 2612 6644      		lsl.l #8,%d6
 3647 2614 2041      		or.b 2(%a2,%d0.l),%d6
 3648 2616 D1C1      		move.l %d6,%a0
 3649 2618 D1C8      		move.l %d1,%d0
 3650 261a 2008      		add.l %d1,%d0
 3651 261c D081      		add.l %d1,%d0
 3652 261e E788      		move.l %d0,%d6
 3653 2620 2040      		lsl.l #5,%d6
 3654 2622 D1C1      		add.l %d6,%d0
 3655 2624 D1C8      		move.l %d0,%a1
 3656 2626 D1C1      		add.l %d1,%a1
 3657 2628 D1C4      		move.w %a0,%a0
 3658 262a 45E8 000A 		pea (%a0,%a1.l)
 3659 262e 7000      		move.l 52(%sp),%a0
 3660 2630 1012      		jsr (%a0)
 3661 2632 E188      		lea (%a2,%d3.l),%a1
 3662 2634 8028 000B 		addq.l #8,%sp
 3663 2638 5340      		tst.b 8(%a1,%d5.l)
 3664 263a 0C40 01FE 		jne .L216
 3665 263e 6214      		tst.b %d7
 3666 2640 41E8 000C 		seq %d0
 3667 2644 7000      		jra .L231
 3668 2646 1010      	.L224:
 3669 2648 E188      		moveq #1,%d1
 3670 264a 8028 0001 		jra .L221
 3672 2650 B688      		.align	2
 3673 2652 6E04      		.globl	laser
 3675 2654 4231 5808 	laser:
 3676               		move.l %a3,-(%sp)
 3677 2658 5281      		move.l %a2,-(%sp)
 3678 265a 43E9 0053 		move.l (gLaserbeamSpeed:w,%pc),%d1
 3679 265e 60A4      		move.w (gYPosPlayer+2:w,%pc),%a2
 3680               		move.w (gXPosPlayer+2:w,%pc),%a1
 3681               		lea (addDynObj:w,%pc),%a0
 3682               		lea (gDirection:w,%pc),%a3
 3683               		tst.l (%a3)
 3684               		jne .L233
 3685 2660 4FEF FFDC 		clr.l -(%sp)
 3686 2664 48E7 3F3A 		clr.l -(%sp)
 3687 2668 47FA 0000 		move.w %d1,%a3
 3688 266c 244B      		move.l %a3,-(%sp)
 3689 266e 7400      		move.l %a2,-(%sp)
 3690 2670 41FA 0000 		move.l %a1,-(%sp)
68K GAS  file.s 			page 71


 3691 2674 2F48 0040 		pea 3.w
 3692 2678 284B      		jsr (%a0)
 3693 267a 4DFA 0000 		move.l %d0,%a0
 3694 267e 43FA E41A 		clr.b 24(%a0)
 3695 2682 2F49 0032 	.L235:
 3696               		lea (24,%sp),%sp
 3697 2686 206F 0040 		move.l (%sp)+,%a2
 3698 268a B490      		move.l (%sp)+,%a3
 3699 268c 6D0A      		rts
 3700 268e 4CDF 5CFC 	.L233:
 3701 2692 4FEF 0024 		clr.l -(%sp)
 3702 2696 4E75      		clr.l -(%sp)
 3703               		neg.w %d1
 3704 2698 1012      		move.w %d1,%a3
 3705 269a 0C00 0007 		move.l %a3,-(%sp)
 3706 269e 6600 00BC 		move.l %a2,-(%sp)
 3707 26a2 2002      		move.l %a1,-(%sp)
 3708 26a4 D082      		pea 3.w
 3709 26a6 2200      		jsr (%a0)
 3710 26a8 D280      		move.l %d0,%a0
 3711 26aa D282      		move.b #1,24(%a0)
 3712 26ac E789      		jra .L235
 3714 26b0 D281      		.align	2
 3715 26b2 D282      		.globl	doJoystickFire
 3717 26b8 41E9 000C 	doJoystickFire:
 3718 26bc 7600      		lea (laser:w,%pc),%a1
 3719 26be 1610      		jmp (%a1)
 3721 26c2 8629 000D 		.align	2
 3722 26c6 3043      		.globl	processJoystick
 3724 26ca 7609      	processJoystick:
 3725 26cc 4603      		move.l %a2,-(%sp)
 3726 26ce 96BA 0000 		move.l %d2,-(%sp)
 3727 26d2 B688      		move.b -416.w,%d0
 3728 26d4 6F1E      		move.b -414.w,%d2
 3729 26d6 0C41 0014 		lsl.w #8,%d2
 3730 26da 6F18      		and.w #255,%d0
 3731 26dc 43E9 000A 		add.w %d0,%d2
 3732 26e0 7200      		move.b %d2,%d0
 3733 26e2 1211      		or.b #16,%d2
 3734 26e4 E189      		lea (withFire:w,%pc),%a0
 3735 26e6 8229 0001 		clr.l (%a0)
 3736 26ea 0641 E0BF 		lea (joystickFireAllowed:w,%pc),%a2
 3737 26ee 0C41 0F9E 		cmp.b #-1,%d0
 3738 26f2 6320      		jne .L238
 3739               		lea (joystickRamp:w,%pc),%a0
 3740 26f4 7200      		clr.l (%a0)
 3741 26f6 123A 0000 		lea (joystickAccel:w,%pc),%a0
 3742 26fa D080      		move.l (minJoystickAccel:w,%pc),(%a0)
 3743 26fc D082      		moveq #1,%d0
 3744 26fe E788      		move.l %d0,(%a2)
 3745 2700 D082      		lea (doJoystickNothing:w,%pc),%a1
 3746 2702 D080      		move.l (%sp)+,%d2
 3747 2704 2040      		move.l (%sp)+,%a2
 3748 2706 D1C2      		jmp (%a1)
 3749 2708 41F3 8800 	.L238:
 3750 270c 4230 1808 		btst #4,%d0
 3751 2710 6000 00AA 		jne .L239
68K GAS  file.s 			page 72


 3752               		moveq #1,%d0
 3753 2714 2F0A      		cmp.l (%a2),%d0
 3754 2716 7200      		jne .L240
 3755 2718 123A 0000 		lea (laser:w,%pc),%a0
 3756 271c E189      		jsr (%a0)
 3757 271e 7000      		lea (gLastTickFired:w,%pc),%a0
 3758 2720 103A 0000 		move.l (gTick:w,%pc),(%a0)
 3759 2724 8081      		clr.l (%a2)
 3760 2726 3040      	.L240:
 3761 2728 2F08      		lea (doJoystickLeft:w,%pc),%a0
 3762 272a 7200      		cmp.b #-2,%d2
 3763 272c 123A 0000 		jeq .L249
 3764 2730 E189      		lea (doJoystickRight:w,%pc),%a0
 3765 2732 7000      		cmp.b #-3,%d2
 3766 2734 103A 0000 		jeq .L249
 3767 2738 8081      		lea (doJoystickUp:w,%pc),%a0
 3768 273a 3040      		cmp.b #-5,%d2
 3769 273c D1D6      		jeq .L249
 3770 273e 2F08      		lea (doJoystickDown:w,%pc),%a0
 3771 2740 226F 003E 		cmp.b #-9,%d2
 3772 2744 4E91      		jeq .L249
 3773 2746 4FEF 000C 		lea (doJoystickUpLeft:w,%pc),%a0
 3774 274a 4A80      		cmp.b #-6,%d2
 3775 274c 676E      		jeq .L249
 3776               		lea (doJoystickUpRight:w,%pc),%a0
 3777 274e 43FA FD66 		cmp.b #-7,%d2
 3778 2752 4CDF 5CFC 		jeq .L249
 3779 2756 4FEF 0024 		lea (doJoystickDownLeft:w,%pc),%a0
 3780 275a 4ED1      		cmp.b #-10,%d2
 3781               		jeq .L249
 3782 275c 0C00 0005 		cmp.b #-11,%d2
 3783 2760 6600 00CE 		jne .L237
 3784 2764 2002      		lea (doJoystickDownRight:w,%pc),%a0
 3785 2766 D082      	.L249:
 3786 2768 2200      		jsr (%a0)
 3787 276a D280      		lea (gLastMoveFrame:w,%pc),%a0
 3788 276c D282      		move.l (gFrame:w,%pc),(%a0)
 3789 276e E789      	.L237:
 3790 2770 2041      		move.l (%sp)+,%d2
 3791 2772 D1C2      		move.l (%sp)+,%a2
 3792 2774 D1C8      		rts
 3793 2776 D1C2      	.L239:
 3794 2778 41F4 8800 		moveq #1,%d0
 3795 277c 43E8 000A 		move.l %d0,(%a2)
 3796 2780 7200      		jra .L240
 3798 2784 E189      		.section	.rodata.str1.1
 3799 2786 8228 000B 	.LC2:
 3800 278a 5341      		.string	"   "
 3801 278c 0C41 01FE 	.LC3:
 3802 2790 6200 FF62 		.string	""
 3803 2794 41E8 000C 		.text
 3804 2798 7200      		.align	2
 3805 279a 1210      		.globl	processKeyboard
 3807 279e 8228 0001 	processKeyboard:
 3808 27a2 3041      		movem.l #12346,-(%sp)
 3809 27a4 3208      		move.w #-304,%a6
 3810 27a6 327C 00E7 		move.b (%a6),%d3
68K GAS  file.s 			page 73


 3811 27aa 93FA 0000 		move.w #-302,%a4
 3812 27ae B3C8      		move.b (%a4),%d0
 3813 27b0 6F00 FF42 		lea (consoleArgs:w,%pc),%a2
 3814 27b4 0C41 0014 		moveq #10,%d0
 3815 27b8 6F00 FF3A 		move.l %d0,(%a2)
 3816               		move.l #200,4(%a2)
 3817 27bc 1012      		clr.l 8(%a2)
 3818 27be 206F 0040 		pea 2.w
 3819 27c2 2F50 003C 		clr.l -(%sp)
 3820 27c6 0C00 0001 		pea (.LC2:w,%pc)
 3821 27ca 6600 04C0 		lea (DebugPrint:w,%pc),%a3
 3822 27ce 2602      		jsr (%a3)
 3823 27d0 D682      		moveq #10,%d0
 3824 27d2 D683      		move.l %d0,(%a2)
 3825 27d4 D682      		move.l #200,4(%a2)
 3826 27d6 E78B      		clr.l 8(%a2)
 3827 27d8 D682      		pea 2.w
 3828 27da D683      		clr.l -(%sp)
 3829 27dc D682      		pea (.LC2:w,%pc)
 3830 27de 41F4 384E 		jsr (%a3)
 3831 27e2 7200      		moveq #0,%d2
 3832 27e4 1228 0001 		move.b %d3,%d2
 3833 27e8 E149      		moveq #10,%d0
 3834 27ea 4841      		move.l %d0,(%a2)
 3835 27ec 4241      		move.l #200,4(%a2)
 3836 27ee 7000      		clr.l 8(%a2)
 3837 27f0 1028 0002 		pea 1.w
 3838 27f4 4840      		move.l %d2,-(%sp)
 3839 27f6 4240      		pea (.LC3:w,%pc)
 3840 27f8 8280      		jsr (%a3)
 3841 27fa 7000      		moveq #10,%d0
 3842 27fc 1028 0003 		move.l %d0,(%a2)
 3843 2800 E188      		move.l #200,4(%a2)
 3844 2802 8081      		clr.l 8(%a2)
 3845 2804 8028 0004 		lea (36,%sp),%sp
 3846 2808 4A80      		pea 1.w
 3847 280a 661A      		move.l %d2,-(%sp)
 3848 280c 2C16      		pea (.LC3:w,%pc)
 3849 280e 280B      		jsr (%a3)
 3850 2810 7A00      		lea (12,%sp),%sp
 3851 2812 D68B      		cmp.b #112,%d3
 3852 2814 7E0C      		jne .L251
 3853 2816 DE83      	.L252:
 3854 2818 307C 000A 		clr.l -(%sp)
 3855 281c D1C3      		lea (exit:w,%pc),%a0
 3856               		jsr (%a0)
 3857 281e BAAF 003C 	.L251:
 3858 2822 6D00 03BA 		cmp.b #-101,%d3
 3859               		jeq .L252
 3860 2826 5282      		tst.b %d3
 3861 2828 45EA 0053 		jne .L250
 3862 282c 6000 FE58 		move.b (%a6),%d2
 3863               		cmp.b #-128,%d2
 3864 2830 0C00 0006 		jhi .L254
 3865 2834 6600 00AC 		move.b (%a4),%d0
 3866 2838 102A 003A 	.L254:
 3867 283c 0C00 0005 		add.b #-128,%d2
68K GAS  file.s 			page 74


 3868 2840 6748      		cmp.b #100,%d2
 3869 2842 0C00 0006 		jeq .L255
 3870 2846 6600 FF74 		cmp.b #-124,%d2
 3871 284a 2002      		jne .L256
 3872 284c D082      	.L255:
 3873 284e D080      		lea (doJoystickRight:w,%pc),%a0
 3874 2850 D082      		jsr (%a0)
 3875 2852 E788      		moveq #1,%d3
 3876 2854 D082      	.L256:
 3877 2856 D080      		cmp.b #115,%d2
 3878 2858 D082      		jne .L257
 3879 285a 41F4 080C 		lea (doJoystickLeft:w,%pc),%a2
 3880 285e 7600      		jsr (%a2)
 3881 2860 1610      		jsr (%a2)
 3882 2862 E18B      	.L258:
 3883 2864 8628 0001 		lea (gLastMoveFrame:w,%pc),%a0
 3884 2868 48C3      		move.l (gFrame:w,%pc),(%a0)
 3885 286a 2F03      	.L250:
 3886 286c 41FA EC76 		movem.l (%sp)+,#23564
 3887 2870 4E90      		rts
 3888 2872 588F      	.L274:
 3889 2874 307A 0000 		cmp.b #120,%d2
 3890 2878 2000      		jne .L259
 3891 287a 6A02      		lea (doJoystickDown:w,%pc),%a0
 3892 287c 5280      		jra .L275
 3893               	.L259:
 3894 287e E280      		cmp.b #32,%d2
 3895 2880 D1C0      		jne .L260
 3896 2882 B1C3      		lea (laser:w,%pc),%a0
 3897 2884 6D00 FF36 		jsr (%a0)
 3898 2888 6042      	.L261:
 3899               		lea (doJoystickNothing:w,%pc),%a1
 3900 288a 2042      		movem.l (%sp)+,#23564
 3901 288c D1C2      		jmp (%a1)
 3902 288e D1C8      	.L260:
 3903 2890 2008      		cmp.b #113,%d2
 3904 2892 D082      		jne .L262
 3905 2894 E788      		lea (gGameState:w,%pc),%a0
 3906 2896 2040      		moveq #5,%d0
 3907 2898 D1C2      		move.l %d0,(%a0)
 3908 289a D1C8      		jra .L258
 3909 289c D1C2      	.L262:
 3910 289e 41F4 8800 		tst.b %d3
 3911 28a2 43E8 000C 		jeq .L261
 3912 28a6 7000      		jra .L258
 3913 28a8 1011      	.L257:
 3914 28aa E188      		cmp.b #101,%d2
 3915 28ac 8028 000D 		jne .L274
 3916 28b0 7200      		lea (doJoystickUp:w,%pc),%a0
 3917 28b2 1228 003D 	.L275:
 3918 28b6 E189      		jsr (%a0)
 3919 28b8 8228 003E 		jra .L258
 3921 28be 6E00 FEFC 		.align	2
 3922 28c2 7000      		.globl	destroySpaceship
 3924 28c8 4230 0808 	destroySpaceship:
 3925               		movem.l #14394,-(%sp)
 3926 28cc 422A 003A 		move.l (gNoOfDynObj:w,%pc),%d1
68K GAS  file.s 			page 75


 3927 28d0 41FA 0000 		moveq #0,%d0
 3928 28d4 5390      		move.b (NKClib_page:w,%pc),%d0
 3929 28d6 41FA 0000 		lea (listDynDefender:w,%pc),%a0
 3930 28da 20BA 0000 		add.l %d0,%a0
 3931 28de 6000 FEDC 		moveq #0,%d0
 3932               	.L277:
 3933 28e2 0C00 0004 		lea (83,%a0),%a0
 3934 28e6 6600 FED4 		cmp.l %d1,%d0
 3935 28ea 2F0A      		jlt .L278
 3936 28ec 7200      		moveq #50,%d3
 3937 28ee 123A 0000 		lea (getRandom:w,%pc),%a3
 3938 28f2 E189      		lea (__divsi3:w,%pc),%a2
 3939 28f4 7000      		lea (gYPosPlayer:w,%pc),%a0
 3940 28f6 103A 0000 		move.l %a0,%d2
 3941 28fa 8081      		lea (gXPosPlayer:w,%pc),%a6
 3942 28fc 3040      		lea (addDynObj:w,%pc),%a4
 3943 28fe 2F08      	.L279:
 3944 2900 7200      		jsr (%a3)
 3945 2902 123A 0000 		move.l %d0,%d4
 3946 2906 E189      		jsr (%a3)
 3947 2908 7000      		pea (SPRITE_DEBRIS_SMALL:w,%pc)
 3948 290a 103A 0000 		move.l %d0,%d1
 3949 290e 8081      		add.l %d0,%d1
 3950 2910 3040      		add.l %d1,%d1
 3951 2912 D1D6      		add.l %d1,%d0
 3952 2914 2F08      		add.l %d0,%d0
 3953 2916 226F 003E 		pea 100.w
 3954 291a 4E91      		move.l %d0,-(%sp)
 3955 291c 4FEF 000C 		jsr (%a2)
 3956 2920 4A80      		addq.l #8,%sp
 3957 2922 6600 FE2A 		subq.l #5,%d0
 3958 2926 2002      		move.w %d0,%a0
 3959 2928 D082      		move.l %a0,-(%sp)
 3960 292a 2200      		move.l %d4,%d0
 3961 292c D280      		add.l %d4,%d0
 3962 292e D282      		add.l %d0,%d0
 3963 2930 E789      		add.l %d4,%d0
 3964 2932 2041      		add.l %d0,%d0
 3965 2934 D1C2      		add.l %d0,%d0
 3966 2936 D1C8      		pea 100.w
 3967 2938 D1C2      		move.l %d0,-(%sp)
 3968 293a 41F4 8800 		jsr (%a2)
 3969 293e 43E8 000A 		addq.l #8,%sp
 3970 2942 7200      		moveq #-10,%d1
 3971 2944 1211      		add.l %d1,%d0
 3972 2946 E189      		move.w %d0,%a0
 3973 2948 8228 000B 		move.l %a0,-(%sp)
 3974 294c 0C41 1F3F 		move.l %d2,%a0
 3975 2950 6E0A      		move.w 2(%a0),%a0
 3976 2952 7200      		move.l %a0,-(%sp)
 3977 2954 123A 0000 		move.w 2(%a6),%a0
 3978 2958 4230 1808 		move.l %a0,-(%sp)
 3979               		pea 5.w
 3980 295c 122A 003A 		jsr (%a4)
 3981 2960 0C01 0002 		move.l %d0,%d4
 3982 2964 6700 00C6 		jsr (%a3)
 3983 2968 0C01 0003 		move.l %d0,%d1
68K GAS  file.s 			page 76


 3984 296c 6700 0168 		lsl.l #4,%d1
 3985 2970 0C01 0001 		sub.l %d0,%d1
 3986 2974 6600 FE46 		move.l %d1,%d0
 3987 2978 D080      		add.l %d1,%d0
 3988 297a D082      		pea 100.w
 3989 297c E788      		move.l %d0,-(%sp)
 3990 297e 2040      		jsr (%a2)
 3991 2980 D1C2      		add.b #10,%d0
 3992 2982 D1C8      		move.l %d4,%a0
 3993 2984 D1C2      		move.b %d0,26(%a0)
 3994 2986 41F3 8800 		subq.l #1,%d3
 3995 298a 43E8 000C 		lea (32,%sp),%sp
 3996 298e 7000      		jne .L279
 3997 2990 1011      		lea (gNoOfMournFrames:w,%pc),%a0
 3998 2992 E188      		moveq #40,%d0
 3999 2994 8028 000D 		move.l %d0,(%a0)
 4000 2998 48C0      		lea (gGameState:w,%pc),%a0
 4001 299a 783C      		moveq #3,%d1
 4002 299c D888      		move.l %d1,(%a0)
 4003 299e 2244      		lea (gGameStats:w,%pc),%a0
 4004 29a0 7200      		moveq #0,%d0
 4005 29a2 1229 0001 		move.b (%a0),%d0
 4006 29a6 E189      		lsl.w #8,%d0
 4007 29a8 8229 0002 		swap %d0
 4008 29ac 3E01      		clr.w %d0
 4009 29ae 48C7      		moveq #0,%d1
 4010 29b0 7610      		move.b (gGameStats+1:w,%pc),%d1
 4011 29b2 D688      		swap %d1
 4012 29b4 2243      		clr.w %d1
 4013 29b6 7200      		or.l %d0,%d1
 4014 29b8 1211      		moveq #0,%d0
 4015 29ba E189      		move.b (gGameStats+2:w,%pc),%d0
 4016 29bc 8229 0001 		lsl.l #8,%d0
 4017 29c0 3A01      		or.l %d0,%d1
 4018 29c2 7C0F      		moveq #0,%d0
 4019 29c4 EC6D      		move.b (gGameStats+3:w,%pc),%d0
 4020 29c6 D245      		or.l %d1,%d0
 4021 29c8 E241      		subq.l #1,%d0
 4022 29ca 2247      		move.l %d0,%d1
 4023 29cc 92C1      		clr.w %d1
 4024 29ce B3C0      		swap %d1
 4025 29d0 6D00 FDEA 		lsr.w #8,%d1
 4026 29d4 7000      		move.b %d1,(%a0)
 4027 29d6 1028 003B 		move.l %d0,%d1
 4028 29da E188      		clr.w %d1
 4029 29dc 8028 003C 		swap %d1
 4030 29e0 3240      		move.b %d1,1(%a0)
 4031 29e2 2F09      		move.l %d0,%d1
 4032 29e4 43FA EAFE 		lsr.l #8,%d1
 4033 29e8 2F48 002E 		move.b %d1,2(%a0)
 4034 29ec 4E91      		move.b %d0,3(%a0)
 4035 29ee 588F      		move.b #1,20(%a0)
 4036 29f0 2000      		movem.l (%sp)+,#23580
 4037 29f2 6A02      		rts
 4038 29f4 5280      	.L278:
 4039               		clr.b -75(%a0)
 4040 29f6 E280      		move.b #1,-77(%a0)
68K GAS  file.s 			page 77


 4041 29f8 43FA 0000 		addq.l #1,%d0
 4042 29fc D051      		jra .L277
 4044 2a00 E049      		.align	2
 4045 2a02 2244      		.globl	doCollisionsShort
 4047 2a08 1340 0002 	doCollisionsShort:
 4048 2a0c 206F 002A 		movem.l #15392,-(%sp)
 4049 2a10 41E8 000E 		move.l (gNoOfDynObj:w,%pc),%d2
 4050 2a14 4210      		moveq #14,%d3
 4051 2a16 4228 0001 		not.b %d3
 4052 2a1a 2043      		sub.l (gRadarScreenSizeY:w,%pc),%d3
 4053 2a1c 50D0      		lea (listDynDefender:w,%pc),%a1
 4054 2a1e 50E8 0001 		moveq #0,%d1
 4055 2a22 157C 0002 		move.l %a1,%d4
 4055      003A 
 4056 2a28 6000 FD92 		moveq #0,%d5
 4057               		move.b (NKClib_page:w,%pc),%d5
 4058 2a2c D080      	.L282:
 4059 2a2e D082      		cmp.l %d2,%d1
 4060 2a30 E788      		jlt .L285
 4061 2a32 2040      		movem.l (%sp)+,#1084
 4062 2a34 D1C2      		rts
 4063 2a36 D1C8      	.L285:
 4064 2a38 D1C2      		cmp.b #5,(%a1)
 4065 2a3a 41F3 8800 		jne .L283
 4066 2a3e 43E8 000C 		move.l %d1,%a0
 4067 2a42 7000      		add.l %d1,%a0
 4068 2a44 1011      		add.l %a0,%a0
 4069 2a46 E188      		move.l %a0,%d0
 4070 2a48 8028 000D 		add.l %d1,%d0
 4071 2a4c 7200      		lsl.l #3,%d0
 4072 2a4e 1228 003D 		move.l %d0,%a0
 4073 2a52 E189      		add.l %d1,%a0
 4074 2a54 8228 003E 		add.l %a0,%a0
 4075 2a58 B041      		add.l %d1,%a0
 4076 2a5a 6E00 FD60 		add.l %d4,%a0
 4077 2a5e 4241      		lea (10,%a0),%a2
 4078 2a60 122A 0012 		moveq #0,%d0
 4079 2a64 203A 0000 		move.b (%a2),%d0
 4080 2a68 9041      		lsl.l #8,%d0
 4081 2a6a 3200      		or.b 11(%a0),%d0
 4082 2a6c E049      		subq.w #1,%d0
 4083 2a6e 1141 003D 		cmp.w #510,%d0
 4084 2a72 1140 003E 		jhi .L284
 4085 2a76 43E8 000E 		lea (12,%a0),%a0
 4086 2a7a 4211      		moveq #0,%d0
 4087 2a7c 4228 000F 		move.b (%a0),%d0
 4088 2a80 43E8 0010 		lsl.l #8,%d0
 4089 2a84 7600      		or.b 1(%a0),%d0
 4090 2a86 163A 0000 		move.w %d0,%a0
 4091 2a8a 1283      		cmp.l %a0,%d3
 4092 2a8c 7200      		jgt .L283
 4093 2a8e 123A 0000 	.L284:
 4094 2a92 1141 0011 		clr.b 8(%a1,%d5.l)
 4095 2a96 157C 0003 	.L283:
 4095      003A 
 4096 2a9c 7800      		addq.l #1,%d1
 4097 2a9e 1828 004F 		lea (83,%a1),%a1
68K GAS  file.s 			page 78


 4098 2aa2 E14C      		jra .L282
 4100 2aa6 4244      		.align	2
 4101 2aa8 7000      		.globl	doCollisions
 4103 2aae 4840      	doCollisions:
 4104 2ab0 4240      		lea (-36,%sp),%sp
 4105 2ab2 8880      		movem.l #16186,-(%sp)
 4106 2ab4 7000      		lea (listDynDefender:w,%pc),%a3
 4107 2ab6 1028 0051 		move.l %a3,%a2
 4108 2aba E188      		moveq #0,%d2
 4109 2abc 8084      		lea (gNoOfDynObj:w,%pc),%a0
 4110 2abe 8028 0052 		move.l %a0,64(%sp)
 4111 2ac2 2040      		move.l %a3,%a4
 4112 2ac4 117C 0003 		lea (gXPosWorld:w,%pc),%a6
 4112      003A 
 4113 2aca 1143 0010 		lea (pointInDynOby:w,%pc),%a1
 4114 2ace 1141 0011 		move.l %a1,50(%sp)
 4115 2ad2 6000 FCE8 	.L287:
 4116               		move.l 64(%sp),%a0
 4117 2ad6 D080      		cmp.l (%a0),%d2
 4118 2ad8 D082      		jlt .L318
 4119 2ada E788      		movem.l (%sp)+,#23804
 4120 2adc 2040      		lea (36,%sp),%sp
 4121 2ade D1C2      		rts
 4122 2ae0 D1C8      	.L318:
 4123 2ae2 D1C2      		move.b (%a2),%d0
 4124 2ae4 41F3 8800 		cmp.b #7,%d0
 4125 2ae8 43E8 000C 		jne .L288
 4126 2aec 7000      		move.l %d2,%d0
 4127 2aee 1011      		add.l %d2,%d0
 4128 2af0 E188      		move.l %d0,%d1
 4129 2af2 8028 000D 		add.l %d0,%d1
 4130 2af6 7200      		add.l %d2,%d1
 4131 2af8 1228 003D 		lsl.l #3,%d1
 4132 2afc E189      		add.l %d2,%d1
 4133 2afe 8228 003E 		add.l %d1,%d1
 4134 2b02 B041      		add.l %d2,%d1
 4135 2b04 6D00 FCB6 		lea (%a4,%d1.l),%a1
 4136 2b08 157C 0004 		lea (12,%a1),%a0
 4136      003A 
 4137 2b0e 7200      		moveq #0,%d3
 4138 2b10 123A 0000 		move.b (%a0),%d3
 4139 2b14 4230 1808 		lsl.l #8,%d3
 4140 2b18 7600      		or.b 13(%a1),%d3
 4141 2b1a 1628 004F 		move.w %d3,%a0
 4142 2b1e E14B      		move.w %a0,%d1
 4143 2b20 4843      		moveq #9,%d3
 4144 2b22 4243      		not.b %d3
 4145 2b24 7000      		sub.l (gRadarScreenSizeY:w,%pc),%d3
 4146 2b26 1028 0050 		cmp.l %a0,%d3
 4147 2b2a 4840      		jle .L293
 4148 2b2c 4240      		cmp.w #20,%d1
 4149 2b2e 8680      		jle .L293
 4150 2b30 7000      		lea (10,%a1),%a1
 4151 2b32 1028 0051 		moveq #0,%d1
 4152 2b36 E188      		move.b (%a1),%d1
 4153 2b38 8083      		lsl.l #8,%d1
 4154 2b3a 8028 0052 		or.b 1(%a1),%d1
68K GAS  file.s 			page 79


 4155 2b3e 2240      		add.w #-8001,%d1
 4156 2b40 137C 0004 		cmp.w #3998,%d1
 4156      003A 
 4157 2b46 4231 1808 		jls .L290
 4158 2b4a 41FA 0000 	.L293:
 4159 2b4e 5390      		moveq #0,%d1
 4160 2b50 41FA 0000 		move.b (NKClib_page:w,%pc),%d1
 4161 2b54 20BA 0000 		add.l %d0,%d0
 4162 2b58 41FA 0000 		add.l %d2,%d0
 4163 2b5c 7000      		lsl.l #3,%d0
 4164 2b5e 103A 0000 		add.l %d2,%d0
 4165 2b62 E148      		add.l %d0,%d0
 4166 2b64 4840      		move.l %d0,%a0
 4167 2b66 4240      		add.l %d2,%a0
 4168 2b68 7200      		lea (%a3,%a0.l),%a0
 4169 2b6a 123A 0000 		clr.b 8(%a0,%d1.l)
 4170 2b6e 4841      		jra .L298
 4171 2b70 4241      	.L290:
 4172 2b72 8280      		move.l %a2,-(%sp)
 4173 2b74 7000      		moveq #0,%d1
 4174 2b76 103A 0000 		move.b (listDynDefender+12:w,%pc),%d1
 4175 2b7a E188      		lsl.l #8,%d1
 4176 2b7c 8280      		moveq #0,%d0
 4177 2b7e 7000      		move.b (listDynDefender+13:w,%pc),%d0
 4178 2b80 103A 0000 		or.l %d1,%d0
 4179 2b84 8081      		move.w %d0,%a0
 4180 2b86 5380      		move.l %a0,-(%sp)
 4181 2b88 2200      		moveq #0,%d1
 4182 2b8a 4241      		move.b (listDynDefender+10:w,%pc),%d1
 4183 2b8c 4841      		lsl.l #8,%d1
 4184 2b8e E049      		moveq #0,%d0
 4185 2b90 1141 0010 		move.b (listDynDefender+11:w,%pc),%d0
 4186 2b94 2200      		or.l %d1,%d0
 4187 2b96 4241      		move.w %d0,%a0
 4188 2b98 4841      		add.l (%a6),%a0
 4189 2b9a 1141 0011 		move.l %a0,-(%sp)
 4190 2b9e 2200      		move.l 62(%sp),%a1
 4191 2ba0 E089      		jsr (%a1)
 4192 2ba2 1141 0012 		lea (12,%sp),%sp
 4193 2ba6 1140 0013 		tst.l %d0
 4194               		jeq .L298
 4195 2baa 0839 0002 	.L299:
 4195      FFFF FEE0 
 4195      67F6 
 4196 2bb4 11FC FF90 		lea (destroySpaceship:w,%pc),%a1
 4196      FEF2 
 4197               		movem.l (%sp)+,#23804
 4198 2bba 0839 0002 		lea (36,%sp),%sp
 4198      FFFF FEE0 
 4198      67F6 
 4199 2bc4 11FC 0001 		jmp (%a1)
 4199      FEF0 
 4200               	.L288:
 4201 2bca 0839 0002 		cmp.b #5,%d0
 4201      FFFF FEE0 
 4201      67F6 
 4202 2bd4 11FC FFF5 		jne .L292
68K GAS  file.s 			page 80


 4202      FEF6 
 4203 2bda 6000 FBE0 		move.l %d2,%d0
 4204               		add.l %d2,%d0
 4205 2bde 2244      		move.l %d0,%d1
 4206 2be0 0C11 0006 		add.l %d0,%d1
 4207 2be4 6600 009C 		add.l %d2,%d1
 4208 2be8 0C29 0005 		lsl.l #3,%d1
 4208      003A 
 4209 2bee 6600 0092 		move.l %d1,%a0
 4210 2bf2 2F04      		add.l %d2,%a0
 4211 2bf4 2247      		add.l %a0,%a0
 4212 2bf6 7000      		add.l %d2,%a0
 4213 2bf8 1011      		lea (%a4,%a0.l),%a0
 4214 2bfa E188      		lea (10,%a0),%a1
 4215 2bfc 8029 0001 		moveq #0,%d1
 4216 2c00 3240      		move.b (%a1),%d1
 4217 2c02 2F09      		lsl.l #8,%d1
 4218 2c04 7000      		or.b 11(%a0),%d1
 4219 2c06 1010      		subq.w #1,%d1
 4220 2c08 E188      		cmp.w #510,%d1
 4221 2c0a 8028 0001 		jhi .L293
 4222 2c0e 48C0      		lea (12,%a0),%a0
 4223 2c10 2246      		moveq #0,%d1
 4224 2c12 4871 0800 		move.b (%a0),%d1
 4225 2c16 2F48 0036 		lsl.l #8,%d1
 4226 2c1a 226F 003E 		or.b 1(%a0),%d1
 4227 2c1e 4E91      		move.w %d1,%a0
 4228 2c20 4FEF 000C 		move.w %a0,%d1
 4229 2c24 206F 002A 		move.w #231,%a1
 4230 2c28 4A80      		sub.l (gRadarScreenSizeY:w,%pc),%a1
 4231 2c2a 6756      		cmp.l %a0,%a1
 4232 2c2c 2004      		jle .L293
 4233 2c2e 4240      		cmp.w #20,%d1
 4234 2c30 4840      		jle .L293
 4235 2c32 E048      	.L298:
 4236 2c34 327C 004E 		move.b (%a2),%d0
 4237 2c38 D3C3      		move.l 64(%sp),%a0
 4238 2c3a 1340 0001 		move.l (%a0),60(%sp)
 4239 2c3e 2004      		cmp.b #1,%d0
 4240 2c40 4240      		jne .L303
 4241 2c42 4840      		move.l %d2,%d3
 4242 2c44 1340 0002 		add.l %d2,%d3
 4243 2c48 2004      		add.l %d3,%d3
 4244 2c4a E088      		add.l %d2,%d3
 4245 2c4c 1340 0003 		lsl.l #3,%d3
 4246 2c50 1344 0004 		add.l %d2,%d3
 4247 2c54 2005      		add.l %d3,%d3
 4248 2c56 D085      		add.l %d2,%d3
 4249 2c58 D080      		lea 78(%a4,%d3.l),%a0
 4250 2c5a D085      		moveq #0,%d1
 4251 2c5c E788      		move.b 1(%a0),%d1
 4252 2c5e D085      		lsl.w #8,%d1
 4253 2c60 D080      		swap %d1
 4254 2c62 D085      		clr.w %d1
 4255 2c64 43F3 0810 		moveq #0,%d0
 4256 2c68 4211      		move.b 2(%a0),%d0
 4257 2c6a 4229 0001 		swap %d0
68K GAS  file.s 			page 81


 4258 2c6e 157C 0006 		clr.w %d0
 4258      003A 
 4259 2c74 2244      		or.l %d0,%d1
 4260 2c76 137C 0006 		moveq #0,%d0
 4260      003A 
 4261 2c7c 43FA 0000 		move.b 3(%a0),%d0
 4262 2c80 5391      		lsl.l #8,%d0
 4263               		or.l %d1,%d0
 4264 2c82 5285      		or.b 4(%a0),%d0
 4265 2c84 7053      		tst.l %d0
 4266 2c86 D880      		jne .L305
 4267 2c88 6000 FB94 		move.l (%a6),%d6
 4268               		move.l %a3,%d4
 4269 2c8c 0C00 0003 		moveq #0,%d5
 4270 2c90 6600 FB94 		add.l %a3,%d3
 4271 2c94 2042      		moveq #12,%d7
 4272 2c96 D1C2      		add.l %d3,%d7
 4273 2c98 D1C8      		move.w #10,%a0
 4274 2c9a 2008      		add.l %d3,%a0
 4275 2c9c D082      	.L306:
 4276 2c9e E788      		cmp.l 60(%sp),%d5
 4277 2ca0 2040      		jlt .L308
 4278 2ca2 D1C2      	.L305:
 4279 2ca4 D1C8      		addq.l #1,%d2
 4280 2ca6 D1C2      		lea (83,%a2),%a2
 4281 2ca8 41F4 8800 		jra .L287
 4282 2cac 43E8 000A 	.L292:
 4283 2cb0 7000      		cmp.b #6,%d0
 4284 2cb2 1011      		jne .L295
 4285 2cb4 E188      		move.b 58(%a2),%d0
 4286 2cb6 8028 000B 		cmp.b #5,%d0
 4287 2cba 3E00      		jeq .L296
 4288 2cbc 7200      		cmp.b #6,%d0
 4289 2cbe 123A 0000 		jne .L298
 4290 2cc2 2F41 002E 		move.l %d2,%d0
 4291 2cc6 4A2A 0018 		add.l %d2,%d0
 4292 2cca 6600 00EE 		add.l %d0,%d0
 4293 2cce 0C40 01F4 		add.l %d2,%d0
 4294 2cd2 6F06      		lsl.l #3,%d0
 4295 2cd4 2241      		add.l %d2,%d0
 4296               		add.l %d0,%d0
 4297 2cd6 4231 8808 		add.l %d2,%d0
 4298               		lea 12(%a4,%d0.l),%a0
 4299 2cda 2F56 0048 		moveq #0,%d3
 4300 2cde 7000      		move.b (%a0),%d3
 4301 2ce0 103A 0000 		lsl.l #8,%d3
 4302 2ce4 E148      		or.b 1(%a0),%d3
 4303 2ce6 4840      		ext.l %d3
 4304 2ce8 4240      		move.l %d3,-(%sp)
 4305 2cea 7200      		lea (getTerrainY:w,%pc),%a0
 4306 2cec 123A 0000 		jsr (%a0)
 4307 2cf0 4841      		addq.l #4,%sp
 4308 2cf2 4241      		move.w (gTerrainOffsetY:w,%pc),%a0
 4309 2cf4 8081      		move.l %d0,%d0
 4310 2cf6 7200      		jpl .L336
 4311 2cf8 123A 0000 		addq.l #1,%d0
 4312 2cfc E189      	.L336:
68K GAS  file.s 			page 82


 4313 2cfe 8280      		asr.l #1,%d0
 4314 2d00 7000      		add.l %d0,%a0
 4315 2d02 103A 0000 		cmp.l %d3,%a0
 4316 2d06 8280      		jlt .L298
 4317 2d08 1F7A 0000 		jra .L334
 4317      003A 
 4318 2d0e 7800      	.L296:
 4319 2d10 183A 0000 		move.l %d2,%a0
 4320 2d14 E14C      		add.l %d2,%a0
 4321 2d16 4844      		add.l %a0,%a0
 4322 2d18 4244      		move.l %a0,%d0
 4323 2d1a 7000      		add.l %d2,%d0
 4324 2d1c 103A 0000 		lsl.l #3,%d0
 4325 2d20 4840      		move.l %d0,%a0
 4326 2d22 4240      		add.l %d2,%a0
 4327 2d24 8880      		add.l %a0,%a0
 4328 2d26 7000      		add.l %d2,%a0
 4329 2d28 103A 0000 		lea (%a4,%a0.l),%a0
 4330 2d2c E188      		lea (12,%a0),%a1
 4331 2d2e 8084      		moveq #0,%d0
 4332 2d30 7600      		move.b (%a1),%d0
 4333 2d32 163A 0000 		lsl.l #8,%d0
 4334 2d36 8083      		or.b 13(%a0),%d0
 4335 2d38 2C0B      		moveq #0,%d1
 4336 2d3a 422F 003B 		move.b 61(%a0),%d1
 4337 2d3e 7600      		lsl.l #8,%d1
 4338 2d40 2042      		or.b 62(%a0),%d1
 4339 2d42 D1C2      		cmp.w %d1,%d0
 4340 2d44 D1C8      		jgt .L298
 4341 2d46 2808      		moveq #0,%d0
 4342 2d48 D882      		move.b (NKClib_page:w,%pc),%d0
 4343 2d4a E78C      		clr.b 8(%a0,%d0.l)
 4344 2d4c 2044      	.L334:
 4345 2d4e D1C2      		clr.b 58(%a2)
 4346 2d50 D1C8      		lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
 4347 2d52 D1C2      		subq.l #1,(%a0)
 4348 2d54 D1CC      		lea (gLastAbductionFrame:w,%pc),%a0
 4349 2d56 2F48 0044 		move.l (gFrame:w,%pc),(%a0)
 4350               		jra .L298
 4351 2d5a B6AF 003C 	.L295:
 4352 2d5e 6D6A      		cmp.b #4,%d0
 4353 2d60 4A2F 003B 		jne .L298
 4354 2d64 6700 FAC0 		move.l %a2,-(%sp)
 4355 2d68 41FA 0000 		moveq #0,%d1
 4356 2d6c 2601      		move.b (listDynDefender+12:w,%pc),%d1
 4357 2d6e 4243      		lsl.l #8,%d1
 4358 2d70 4843      		moveq #0,%d0
 4359 2d72 E04B      		move.b (listDynDefender+13:w,%pc),%d0
 4360 2d74 1143 0008 		or.l %d1,%d0
 4361 2d78 2601      		move.w %d0,%a0
 4362 2d7a 4243      		move.l %a0,-(%sp)
 4363 2d7c 4843      		moveq #0,%d1
 4364 2d7e 1143 0009 		move.b (listDynDefender+10:w,%pc),%d1
 4365 2d82 2601      		lsl.l #8,%d1
 4366 2d84 E08B      		moveq #0,%d0
 4367 2d86 1143 000A 		move.b (listDynDefender+11:w,%pc),%d0
 4368 2d8a 1141 000B 		or.l %d1,%d0
68K GAS  file.s 			page 83


 4369 2d8e 116F 003A 		move.w %d0,%a0
 4369      0014 
 4370 2d94 2200      		add.l (%a6),%a0
 4371 2d96 4241      		move.l %a0,-(%sp)
 4372 2d98 4841      		move.l 62(%sp),%a1
 4373 2d9a E049      		jsr (%a1)
 4374 2d9c 1141 0010 		lea (12,%sp),%sp
 4375 2da0 2200      		tst.l %d0
 4376 2da2 4241      		jne .L299
 4377 2da4 4841      		move.l %d2,%d0
 4378 2da6 1141 0011 		add.l %d2,%d0
 4379 2daa 2200      		move.l %d0,%d1
 4380 2dac E089      		add.l %d0,%d1
 4381 2dae 1141 0012 		add.l %d2,%d1
 4382 2db2 1140 0013 		lsl.l #3,%d1
 4383 2db6 6000 FA6E 		move.l %d1,%a0
 4384               		add.l %d2,%a0
 4385 2dba 0C40 0059 		add.l %a0,%a0
 4386 2dbe 6E00 FF1A 		add.l %d2,%a0
 4387 2dc2 226F 002E 		lea (%a4,%a0.l),%a0
 4388 2dc6 6000 FF0E 		lea (10,%a0),%a1
 4389               		moveq #0,%d1
 4390 2dca 2046      		move.b (%a1),%d1
 4391 2dcc 0C10 0004 		lsl.l #8,%d1
 4392 2dd0 6600 0240 		or.b 11(%a0),%d1
 4393 2dd4 2043      		cmp.w #7999,%d1
 4394 2dd6 D1C3      		jgt .L300
 4395 2dd8 D1C8      		moveq #0,%d1
 4396 2dda 2808      		move.b (NKClib_page:w,%pc),%d1
 4397 2ddc D883      		clr.b 8(%a0,%d1.l)
 4398 2dde E78C      	.L300:
 4399 2de0 2044      		move.b 58(%a2),%d1
 4400 2de2 D1C3      		cmp.b #2,%d1
 4401 2de4 D1C8      		jeq .L301
 4402 2de6 D1C3      		cmp.b #3,%d1
 4403 2de8 41F4 8800 		jeq .L302
 4404 2dec 43E8 000A 		cmp.b #1,%d1
 4405 2df0 7800      		jne .L298
 4406 2df2 1811      		add.l %d0,%d0
 4407 2df4 E18C      		add.l %d2,%d0
 4408 2df6 8828 000B 		lsl.l #3,%d0
 4409 2dfa 3244      		move.l %d0,%a0
 4410 2dfc 93EF 0048 		add.l %d2,%a0
 4411 2e00 3807      		add.l %a0,%a0
 4412 2e02 48C4      		add.l %d2,%a0
 4413 2e04 B889      		lea (%a3,%a0.l),%a0
 4414 2e06 6E00 020A 		lea (12,%a0),%a1
 4415 2e0a 7A64      		moveq #0,%d0
 4416 2e0c D885      		move.b (%a1),%d0
 4417 2e0e B889      		lsl.l #8,%d0
 4418 2e10 6D00 0200 		or.b 13(%a0),%d0
 4419 2e14 2246      		ext.l %d0
 4420 2e16 7800      		moveq #60,%d4
 4421 2e18 1829 0012 		add.l %a0,%d4
 4422 2e1c 2F44 0036 		move.l %d4,%a1
 4423 2e20 327C 000C 		moveq #0,%d1
 4424 2e24 D3EF 0044 		move.b 1(%a1),%d1
68K GAS  file.s 			page 84


 4425 2e28 7A00      		lsl.l #8,%d1
 4426 2e2a 1A11      		or.b 2(%a1),%d1
 4427 2e2c E18D      		move.w %d1,%d7
 4428 2e2e 8A29 0001 		ext.l %d7
 4429 2e32 48C5      		moveq #16,%d3
 4430 2e34 43E8 000C 		add.l %a0,%d3
 4431 2e38 1811      		move.l %d3,%a1
 4432 2e3a E18C      		moveq #0,%d1
 4433 2e3c 8828 000D 		move.b (%a1),%d1
 4434 2e40 3244      		lsl.l #8,%d1
 4435 2e42 2809      		or.b 1(%a1),%d1
 4436 2e44 98AF 0036 		move.w %d1,%d5
 4437 2e48 B885      		moveq #15,%d6
 4438 2e4a 6E00 01C6 		lsr.w %d6,%d5
 4439 2e4e D3EF 0036 		add.w %d5,%d1
 4440 2e52 B3C5      		asr.w #1,%d1
 4441 2e54 6D00 01BC 		move.l %d7,%a1
 4442 2e58 226F 0044 		sub.w %d1,%a1
 4443 2e5c D3EF 002E 		cmp.l %d0,%a1
 4444 2e60 4229 0008 		jlt .L298
 4445 2e64 137C 0001 		moveq #0,%d0
 4445      0006 
 4446 2e6a 2246      		move.b 59(%a0),%d0
 4447 2e6c 1829 001B 		lsl.l #8,%d0
 4448 2e70 5204      		or.b 60(%a0),%d0
 4449 2e72 1344 001B 		move.w %d0,%a1
 4450 2e76 7A00      		move.l %a1,-(%sp)
 4451 2e78 1A29 0005 		lea (getTerrainY:w,%pc),%a1
 4452 2e7c D285      		move.l %a0,46(%sp)
 4453 2e7e 5380      		jsr (%a1)
 4454 2e80 4A04      		addq.l #4,%sp
 4455 2e82 6700 0182 		move.l %d0,%d0
 4456 2e86 43FA 0000 		jpl .L337
 4457 2e8a 2801      		addq.l #1,%d0
 4458 2e8c 4244      	.L337:
 4459 2e8e 4844      		asr.l #1,%d0
 4460 2e90 E04C      		lea (gTerrainOffsetY:w,%pc),%a1
 4461 2e92 1344 0008 		add.w (%a1),%d0
 4462 2e96 2801      		move.w %d0,%d1
 4463 2e98 4244      		lsr.w #8,%d1
 4464 2e9a 4844      		move.l %d4,%a1
 4465 2e9c 1344 0009 		move.b %d1,1(%a1)
 4466 2ea0 2801      		move.b %d0,2(%a1)
 4467 2ea2 E08C      		move.l 42(%sp),%a0
 4468 2ea4 1344 000A 		lea (14,%a0),%a0
 4469 2ea8 1341 000B 		clr.b (%a0)
 4470 2eac 137C 0001 		clr.b 1(%a0)
 4470      0014 
 4471 2eb2 2200      		move.l %d3,%a0
 4472 2eb4 4241      		st (%a0)
 4473 2eb6 4841      		st 1(%a0)
 4474 2eb8 E049      		move.b #2,58(%a2)
 4475 2eba 1341 0010 		jra .L298
 4476 2ebe 2200      	.L301:
 4477 2ec0 4241      		add.l %d0,%d0
 4478 2ec2 4841      		add.l %d2,%d0
 4479 2ec4 1341 0011 		lsl.l #3,%d0
68K GAS  file.s 			page 85


 4480 2ec8 2200      		move.l %d0,%a0
 4481 2eca E089      		add.l %d2,%a0
 4482 2ecc 1341 0012 		add.l %a0,%a0
 4483 2ed0 1340 0013 		add.l %d2,%a0
 4484 2ed4 226F 002E 		lea (%a3,%a0.l),%a0
 4485 2ed8 D3C8      		lea (12,%a0),%a1
 4486 2eda 4229 0008 		moveq #0,%d0
 4487 2ede 137C 0001 		move.b (%a1),%d0
 4487      0006 
 4488 2ee4 117C 0004 		lsl.l #8,%d0
 4488      003A 
 4489 2eea 7200      		or.b 13(%a0),%d0
 4490 2eec 1228 004F 		moveq #0,%d1
 4491 2ef0 E149      		move.b 61(%a0),%d1
 4492 2ef2 4841      		lsl.l #8,%d1
 4493 2ef4 4241      		or.b 62(%a0),%d1
 4494 2ef6 7000      		cmp.w %d1,%d0
 4495 2ef8 1028 0050 		jgt .L298
 4496 2efc 4840      		clr.w %d1
 4497 2efe 4240      		move.b 18(%a2),%d1
 4498 2f00 8280      		move.l (gRadarScreenPosY:w,%pc),%d0
 4499 2f02 7000      		sub.w %d1,%d0
 4500 2f04 1028 0051 		move.w %d0,%d1
 4501 2f08 E188      		lsr.w #8,%d1
 4502 2f0a 8081      		move.b %d1,61(%a0)
 4503 2f0c 8028 0052 		move.b %d0,62(%a0)
 4504 2f10 2040      		lea (14,%a0),%a1
 4505 2f12 4A80      		clr.b (%a1)
 4506 2f14 673E      		clr.b 15(%a0)
 4507 2f16 117C 0005 		lea (16,%a0),%a1
 4507      003A 
 4508 2f1c 117A 0000 		moveq #0,%d3
 4508      0010 
 4509 2f22 117A 0000 		move.b (gUpSpeed+2:w,%pc),%d3
 4509      0011 
 4510 2f28 7000      		move.b %d3,(%a1)
 4511 2f2a 1028 003B 		moveq #0,%d1
 4512 2f2e E188      		move.b (gUpSpeed+3:w,%pc),%d1
 4513 2f30 8028 003C 		move.b %d1,17(%a0)
 4514 2f34 3240      		move.b #3,58(%a2)
 4515 2f36 2F09      		moveq #0,%d4
 4516 2f38 43FA E5AA 		move.b 79(%a0),%d4
 4517 2f3c 2F48 002E 		lsl.w #8,%d4
 4518 2f40 4E91      		swap %d4
 4519 2f42 588F      		clr.w %d4
 4520 2f44 3200      		moveq #0,%d0
 4521 2f46 E049      		move.b 80(%a0),%d0
 4522 2f48 206F 002A 		swap %d0
 4523 2f4c 1141 003D 		clr.w %d0
 4524 2f50 1140 003E 		or.l %d0,%d4
 4525               		moveq #0,%d0
 4526 2f54 2003      		move.b 81(%a0),%d0
 4527 2f56 D083      		lsl.l #8,%d0
 4528 2f58 2200      		or.l %d4,%d0
 4529 2f5a D280      		or.b 82(%a0),%d0
 4530 2f5c D283      		move.l %d0,%a0
 4531 2f5e E789      		move.b #3,58(%a0)
68K GAS  file.s 			page 86


 4532 2f60 D283      		move.b %d3,16(%a0)
 4533 2f62 D281      		move.b %d1,17(%a0)
 4534 2f64 D283      		jra .L298
 4535 2f66 4A34 1819 	.L302:
 4536 2f6a 6700 0094 		add.l %d0,%d0
 4537 2f6e 7E0A      		add.l %d2,%d0
 4538               		lsl.l #3,%d0
 4539 2f70 7800      		move.l %d0,%a0
 4540 2f72 D080      		add.l %d2,%a0
 4541 2f74 D083      		add.l %a0,%a0
 4542 2f76 E788      		add.l %d2,%a0
 4543 2f78 2040      		lea (%a3,%a0.l),%a0
 4544 2f7a D1C3      		lea (12,%a0),%a1
 4545 2f7c D1C8      		moveq #0,%d0
 4546 2f7e D688      		move.b (%a1),%d0
 4547 2f80 41F3 3800 		lsl.l #8,%d0
 4548 2f84 7C0C      		or.b 13(%a0),%d0
 4549 2f86 DC88      		moveq #0,%d1
 4550 2f88 760A      		move.b 61(%a0),%d1
 4551 2f8a D688      		lsl.l #8,%d1
 4552               		or.b 62(%a0),%d1
 4553 2f8c 41FA D094 		cmp.w %d1,%d0
 4554 2f90 2F48 002A 		jlt .L298
 4555 2f94 4E90      		move.b #4,58(%a2)
 4556 2f96 2A00      		moveq #0,%d1
 4557 2f98 206F 002A 		move.b (NKClib_page:w,%pc),%d1
 4558 2f9c 4E90      		clr.b 8(%a0,%d1.l)
 4559 2f9e 487A 0000 		moveq #0,%d3
 4560 2fa2 72CE      		move.b 79(%a0),%d3
 4561 2fa4 D081      		lsl.w #8,%d3
 4562 2fa6 2000      		swap %d3
 4563 2fa8 6A02      		clr.w %d3
 4564 2faa 5280      		moveq #0,%d0
 4565               		move.b 80(%a0),%d0
 4566 2fac E280      		swap %d0
 4567 2fae 5280      		clr.w %d0
 4568 2fb0 3040      		or.l %d0,%d3
 4569 2fb2 2F08      		moveq #0,%d0
 4570 2fb4 307C FFCF 		move.b 81(%a0),%d0
 4571 2fb8 D1C5      		lsl.l #8,%d0
 4572 2fba 3048      		or.l %d3,%d0
 4573 2fbc 2F08      		or.b 82(%a0),%d0
 4574 2fbe 2246      		move.l %d0,%a1
 4575 2fc0 7000      		move.b #4,58(%a1)
 4576 2fc2 1011      		clr.b 8(%a1,%d1.l)
 4577 2fc4 E188      		lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
 4578 2fc6 8029 0001 		subq.l #1,(%a0)
 4579 2fca 3040      		lea (gLastAbductionFrame:w,%pc),%a0
 4580 2fcc 2F08      		move.l (gFrame:w,%pc),(%a0)
 4581 2fce 2243      		lea (gGameStats:w,%pc),%a0
 4582 2fd0 7000      		moveq #0,%d0
 4583 2fd2 1011      		move.b (gGameStats+16:w,%pc),%d0
 4584 2fd4 E188      		lsl.w #8,%d0
 4585 2fd6 8029 0001 		swap %d0
 4586 2fda 906E 0002 		clr.w %d0
 4587 2fde 3040      		moveq #0,%d1
 4588 2fe0 2F08      		move.b (gGameStats+17:w,%pc),%d1
68K GAS  file.s 			page 87


 4589 2fe2 4878 0005 		swap %d1
 4590 2fe6 41FA E37A 		clr.w %d1
 4591 2fea 4E90      		or.l %d0,%d1
 4592 2fec 2240      		moveq #0,%d0
 4593 2fee 1347 001A 		move.b (gGameStats+18:w,%pc),%d0
 4594 2ff2 5284      		lsl.l #8,%d0
 4595 2ff4 4FEF 0018 		or.l %d0,%d1
 4596 2ff8 B887      		moveq #0,%d0
 4597 2ffa 6690      		move.b (gGameStats+19:w,%pc),%d0
 4598 2ffc 6000 F828 		or.l %d1,%d0
 4599               		subq.l #1,%d0
 4600 3000 7E06      		move.l %d0,%d1
 4601 3002 6000 FF6C 		clr.w %d1
 4602               		swap %d1
 4603 3006 1F7C 0001 		lsr.w #8,%d1
 4603      003A 
 4604 300c 1F7C 0001 		move.b %d1,16(%a0)
 4604      003B 
 4605               		move.l %d0,%d1
 4606 3012 5283      		clr.w %d1
 4607 3014 7853      		swap %d1
 4608 3016 DC84      		move.b %d1,17(%a0)
 4609 3018 6000 FD40 		move.l %d0,%d1
 4610               		lsr.l #8,%d1
 4611               		move.b %d1,18(%a0)
 4612               		move.b %d0,19(%a0)
 4613 0016 6500      	#APP
 4614               	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4615               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4616               	| 0 "" 2
 4617               	#NO_APP
 4618               		move.b #-112,-270.w
 4619 301c 4FEF FFD4 	#APP
 4620 3020 48E7 3F3A 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4621               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4622 3024 0839 0002 	| 0 "" 2
 4622      FFFF FEE0 
 4622      67F6 
 4623 302e 11FC 0001 	#NO_APP
 4623      FEE0 
 4624 3034 41FA 0000 		move.b #1,-272.w
 4625 3038 43FA 0000 	#APP
 4626 303c 2010      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 4627 303e D091      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 4628 3040 5780      	| 0 "" 2
 4629 3042 2848      	#NO_APP
 4630 3044 2F49 0034 		move.b #-11,-266.w
 4631 3048 41FA 0000 		jra .L298
 4632 304c 2F48 0038 	.L308:
 4633 3050 43FA 0000 		move.l %d4,%a1
 4634 3054 2F49 003C 		cmp.b #6,(%a1)
 4635               		jne .L307
 4636 3058 2054      		cmp.b #5,58(%a1)
 4637 305a 226F 0034 		jne .L307
 4638 305e D1D1      		move.l %d4,-(%sp)
 4639 3060 B088      		move.l %d7,%a1
 4640 3062 6F00 01A2 		moveq #0,%d0
68K GAS  file.s 			page 88


 4641 3066 70F4      		move.b (%a1),%d0
 4642 3068 D088      		lsl.l #8,%d0
 4643               		or.b 1(%a1),%d0
 4644 306a 2214      		move.w %d0,%a1
 4645 306c 2041      		move.l %a1,-(%sp)
 4646 306e 226F 0034 		moveq #0,%d0
 4647 3072 D1D1      		move.b (%a0),%d0
 4648 3074 5588      		lsl.l #8,%d0
 4649 3076 B088      		or.b 1(%a0),%d0
 4650 3078 6D00 01E8 		ext.l %d0
 4651               		move.l %d6,%a1
 4652 307c 2014      		pea (%a1,%d0.l)
 4653 307e 5280      		move.l %a0,54(%sp)
 4654 3080 B280      		move.l 62(%sp),%a1
 4655 3082 6F00 023A 		jsr (%a1)
 4656               		lea (12,%sp),%sp
 4657 3086 0839 0002 		move.l 42(%sp),%a0
 4657      FFFF FEE0 
 4657      67F6 
 4658 3090 11FC 0000 		tst.l %d0
 4658      FEE0 
 4659 3096 206F 0038 		jeq .L307
 4660 309a 2410      		move.l %d4,%d0
 4661 309c 226F 003C 		clr.w %d0
 4662 30a0 2211      		swap %d0
 4663 30a2 41FA 0000 		lsr.w #8,%d0
 4664 30a6 2E08      		move.w #78,%a1
 4665 30a8 2A10      		add.l %d3,%a1
 4666 30aa 4DFA 0000 		move.b %d0,1(%a1)
 4667 30ae 2616      		move.l %d4,%d0
 4668 30b0 43FA 0000 		clr.w %d0
 4669 30b4 2F49 0040 		swap %d0
 4670 30b8 2C11      		move.b %d0,2(%a1)
 4671 30ba 9C85      		move.l %d4,%d0
 4672 30bc 45FA 0000 		lsr.l #8,%d0
 4673 30c0 2F01      		move.b %d0,3(%a1)
 4674 30c2 2003      		move.b %d4,4(%a1)
 4675 30c4 9085      		move.l %d5,%d0
 4676 30c6 2F00      		add.l %d5,%d0
 4677 30c8 2F41 0034 		add.l %d0,%d0
 4678 30cc 4E92      		add.l %d5,%d0
 4679 30ce 508F      		lsl.l #3,%d0
 4680 30d0 47FA 0000 		add.l %d5,%d0
 4681 30d4 2F06      		add.l %d0,%d0
 4682 30d6 2F00      		add.l %d5,%d0
 4683 30d8 4E93      		lea 16(%a3,%d0.l),%a1
 4684 30da 508F      		clr.b (%a1)
 4685 30dc 2800      		clr.b 1(%a1)
 4686 30de D882      		move.b #6,58(%a2)
 4687 30e0 0683 0000 		move.l %d4,%a1
 4687      0200 
 4688 30e6 222F 002C 		move.b #6,58(%a1)
 4689 30ea 2F01      		lea (gNoOfEnemiesOnAbduction:w,%pc),%a1
 4690 30ec 9685      		subq.l #1,(%a1)
 4691 30ee 2F03      	.L307:
 4692 30f0 4E92      		addq.l #1,%d5
 4693 30f2 588F      		moveq #83,%d0
68K GAS  file.s 			page 89


 4694 30f4 2E86      		add.l %d0,%d4
 4695 30f6 2F00      		jra .L306
 4696 30f8 4E93      	.L303:
 4697 30fa 508F      		cmp.b #3,%d0
 4698 30fc D480      		jne .L305
 4699 30fe 206F 0034 		move.l %d2,%a0
 4700 3102 2F50 0030 		add.l %d2,%a0
 4701 3106 322C 0002 		add.l %a0,%a0
 4702 310a D26F 0032 		move.l %a0,%d0
 4703 310e 5341      		add.l %d2,%d0
 4704               		lsl.l #3,%d0
 4705 3110 0839 0002 		move.l %d0,%a0
 4705      FFFF FEE0 
 4705      67F6 
 4706 311a 307C FEF2 		add.l %d2,%a0
 4707 311e 1084      		add.l %a0,%a0
 4708               		add.l %d2,%a0
 4709 3120 0839 0002 		lea (%a4,%a0.l),%a0
 4709      FFFF FEE0 
 4709      67F6 
 4710 312a 3604      		lea (10,%a0),%a1
 4711 312c E043      		moveq #0,%d0
 4712 312e 2C3C FFFF 		move.b (%a1),%d0
 4712      FEF0 
 4713 3134 2246      		lsl.l #8,%d0
 4714 3136 1283      		or.b 11(%a0),%d0
 4715               		move.w %d0,%d7
 4716 3138 0839 0002 		moveq #0,%d1
 4716      FFFF FEE0 
 4716      67F6 
 4717 3142 2A3C FFFF 		move.b (NKClib_page:w,%pc),%d1
 4717      FEF6 
 4718 3148 2245      		move.l %d1,46(%sp)
 4719 314a 1281      		tst.b 24(%a2)
 4720               		jne .L310
 4721 314c 0839 0002 		cmp.w #500,%d0
 4721      FFFF FEE0 
 4721      67F6 
 4722 3156 11FC FFD4 		jle .L311
 4722      FEE0 
 4723               		move.l %d1,%a1
 4724 315c 0839 0002 	.L335:
 4724      FFFF FEE0 
 4724      67F6 
 4725 3166 11FC FFD2 		clr.b 8(%a1,%a0.l)
 4725      FEE0 
 4726 316c 2014      	.L311:
 4727 316e 226F 0034 		move.l (%a6),72(%sp)
 4728 3172 D091      		moveq #0,%d0
 4729 3174 2240      		move.b (gGameStats+8:w,%pc),%d0
 4730 3176 4869 FFFF 		lsl.w #8,%d0
 4731 317a 2F02      		swap %d0
 4732 317c 43FA CEE6 		clr.w %d0
 4733 3180 2F48 0034 		moveq #0,%d1
 4734 3184 2F49 0030 		move.b (gGameStats+9:w,%pc),%d1
 4735 3188 4E91      		swap %d1
 4736               		clr.w %d1
68K GAS  file.s 			page 90


 4737 318a 0839 0002 		or.l %d1,%d0
 4737      FFFF FEE0 
 4737      67F6 
 4738 3194 11FC FFD4 		moveq #0,%d1
 4738      FEE0 
 4739 319a 2214      		move.b (gGameStats+10:w,%pc),%d1
 4740               		lsl.l #8,%d1
 4741 319c 0839 0002 		or.l %d0,%d1
 4741      FFFF FEE0 
 4741      67F6 
 4742 31a6 206F 0034 		moveq #0,%d0
 4743 31aa 1084      		move.b (gGameStats+11:w,%pc),%d0
 4744               		or.l %d0,%d1
 4745 31ac 0839 0002 		move.b (gGameStats+20:w,%pc),58(%sp)
 4745      FFFF FEE0 
 4745      67F6 
 4746 31b6 2046      		moveq #0,%d4
 4747 31b8 1083      		move.b (gGameStats+16:w,%pc),%d4
 4748               		lsl.w #8,%d4
 4749 31ba 0839 0002 		swap %d4
 4749      FFFF FEE0 
 4749      67F6 
 4750 31c4 2045      		clr.w %d4
 4751 31c6 1081      		moveq #0,%d0
 4752 31c8 2F14      		move.b (gGameStats+17:w,%pc),%d0
 4753 31ca 2F02      		swap %d0
 4754 31cc 226F 0038 		clr.w %d0
 4755 31d0 4E91      		or.l %d0,%d4
 4756 31d2 43FA 0000 		moveq #0,%d0
 4757 31d6 2809      		move.b (gGameStats+18:w,%pc),%d0
 4758 31d8 4FEF 0010 		lsl.l #8,%d0
 4759 31dc 7400      		or.l %d4,%d0
 4760 31de 2F4E 0048 		moveq #0,%d3
 4761 31e2 2F49 004C 		move.b (gGameStats+19:w,%pc),%d3
 4762 31e6 41FA 0000 		or.l %d3,%d0
 4763 31ea 2F48 0044 		move.l %a3,%d6
 4764 31ee 2F49 0050 		clr.b 59(%sp)
 4765               		moveq #0,%d3
 4766 31f2 206F 0044 		move.l %d2,%a0
 4767 31f6 B490      		add.l %d2,%a0
 4768 31f8 6D00 0120 		add.l %a0,%a0
 4769 31fc 4CDF 5CFC 		move.l %a0,%d4
 4770 3200 4FEF 002C 		add.l %d2,%d4
 4771 3204 4E75      		lsl.l #3,%d4
 4772               		move.l %d4,%a0
 4773 3206 206F 0038 		add.l %d2,%a0
 4774 320a 2210      		add.l %a0,%a0
 4775               		add.l %d2,%a0
 4776 320c 0839 0002 		add.l %a4,%a0
 4776      FFFF FEE0 
 4776      67F6 
 4777 3216 11C1 FEF2 		move.l %a0,68(%sp)
 4778               	.L312:
 4779 321a 0839 0002 		cmp.l 60(%sp),%d3
 4779      FFFF FEE0 
 4779      67F6 
 4780 3224 E041      		jlt .L317
68K GAS  file.s 			page 91


 4781 3226 11C1 FEF0 		tst.b 59(%sp)
 4782               		jeq .L305
 4783 322a 0839 0002 		lea (gGameStats:w,%pc),%a0
 4783      FFFF FEE0 
 4783      67F6 
 4784 3234 11C0 FEF6 		move.l %d1,%d3
 4785 3238 226F 003C 		clr.w %d3
 4786 323c 2211      		swap %d3
 4787               		lsr.w #8,%d3
 4788 323e 0839 0002 		move.b %d3,8(%a0)
 4788      FFFF FEE0 
 4788      67F6 
 4789 3248 11C1 FEEA 		move.l %d1,%d3
 4790               		clr.w %d3
 4791 324c 0839 0002 		swap %d3
 4791      FFFF FEE0 
 4791      67F6 
 4792 3256 11FC 0010 		move.b %d3,9(%a0)
 4792      FEE0 
 4793 325c 5280      		move.l %d1,%d3
 4794 325e 6000 FDF8 		lsr.l #8,%d3
 4795               		move.b %d3,10(%a0)
 4796 3262 206F 0038 		move.b %d1,11(%a0)
 4797 3266 2210      		move.b 58(%sp),20(%a0)
 4798               		move.l %d0,%d1
 4799 3268 0839 0002 		clr.w %d1
 4799      FFFF FEE0 
 4799      67F6 
 4800 3272 11C1 FEF2 		swap %d1
 4801               		lsr.w #8,%d1
 4802 3276 0839 0002 		move.b %d1,16(%a0)
 4802      FFFF FEE0 
 4802      67F6 
 4803 3280 E041      		move.l %d0,%d1
 4804 3282 11C1 FEF0 		clr.w %d1
 4805               		swap %d1
 4806 3286 0839 0002 		move.b %d1,17(%a0)
 4806      FFFF FEE0 
 4806      67F6 
 4807 3290 11C0 FEF6 		move.l %d0,%d1
 4808 3294 226F 003C 		lsr.l #8,%d1
 4809 3298 2211      		move.b %d1,18(%a0)
 4810               		move.b %d0,19(%a0)
 4811 329a 0839 0002 		jra .L305
 4811      FFFF FEE0 
 4811      67F6 
 4812 32a4 11C1 FEEA 	.L310:
 4813               		cmp.w #89,%d0
 4814 32a8 0839 0002 		jgt .L311
 4814      FFFF FEE0 
 4814      67F6 
 4815 32b2 11FC 0010 		move.l 46(%sp),%a1
 4815      FEE0 
 4816 32b8 5280      		jra .L335
 4817 32ba 6000 FDAE 	.L317:
 4818               		move.l %d6,%a0
 4819 32be 206F 0038 		cmp.b #4,(%a0)
68K GAS  file.s 			page 92


 4820 32c2 2010      		jne .L313
 4821               		move.l %d3,%a0
 4822 32c4 0839 0002 		add.l %d3,%a0
 4822      FFFF FEE0 
 4822      67F6 
 4823 32ce 11C0 FEF2 		add.l %a0,%a0
 4824               		move.l %a0,%d4
 4825 32d2 0839 0002 		add.l %d3,%d4
 4825      FFFF FEE0 
 4825      67F6 
 4826 32dc E040      		lsl.l #3,%d4
 4827 32de 11C0 FEF0 		move.l %d4,%a0
 4828               		add.l %d3,%a0
 4829 32e2 0839 0002 		add.l %a0,%a0
 4829      FFFF FEE0 
 4829      67F6 
 4830 32ec 11C1 FEF6 		add.l %d3,%a0
 4831 32f0 226F 003C 		lea (%a4,%a0.l),%a0
 4832 32f4 2011      		lea (10,%a0),%a1
 4833               		moveq #0,%d4
 4834 32f6 0839 0002 		move.b (%a1),%d4
 4834      FFFF FEE0 
 4834      67F6 
 4835 3300 11C0 FEEA 		lsl.l #8,%d4
 4836               		or.b 11(%a0),%d4
 4837 3304 0839 0002 		move.w %d4,%a1
 4837      FFFF FEE0 
 4837      67F6 
 4838 330e 11FC 0010 		sub.l 72(%sp),%a1
 4838      FEE0 
 4839 3314 5281      		move.w %d7,%d4
 4840 3316 6000 FD64 		ext.l %d4
 4841               		cmp.l %a1,%d4
 4842 331a 2244      		jgt .L313
 4843 331c 1011      		moveq #100,%d5
 4844 331e 0C00 0001 		add.l %d5,%d4
 4845 3322 6700 0168 		cmp.l %a1,%d4
 4846 3326 0C00 0004 		jlt .L313
 4847 332a 6600 0134 		move.l %d6,%a1
 4848 332e 206F 0038 		moveq #0,%d4
 4849 3332 2A10      		move.b 18(%a1),%d4
 4850 3334 2247      		move.l %d4,54(%sp)
 4851 3336 2611      		move.w #12,%a1
 4852 3338 2C42      		add.l 68(%sp),%a1
 4853 333a DDC2      		moveq #0,%d5
 4854 333c DDCE      		move.b (%a1),%d5
 4855 333e 200E      		lsl.l #8,%d5
 4856 3340 D082      		or.b 1(%a1),%d5
 4857 3342 E788      		ext.l %d5
 4858 3344 2C40      		lea (12,%a0),%a1
 4859 3346 DDC2      		move.b (%a1),%d4
 4860 3348 DDCE      		lsl.l #8,%d4
 4861 334a DDC2      		or.b 13(%a0),%d4
 4862 334c DDEF 0050 		move.w %d4,%a1
 4863 3350 41EE 000A 		move.l %a1,%d4
 4864 3354 7000      		sub.l 54(%sp),%d4
 4865 3356 1010      		cmp.l %d5,%d4
68K GAS  file.s 			page 93


 4866 3358 E188      		jgt .L313
 4867 335a 802E 000B 		add.l 54(%sp),%a1
 4868 335e 3040      		cmp.l %d5,%a1
 4869 3360 226F 003C 		jlt .L313
 4870 3364 2F11      		move.l 68(%sp),%a1
 4871 3366 91C3      		add.l 46(%sp),%a1
 4872 3368 2F08      		clr.b 8(%a1)
 4873 336a 4E92      		move.b #1,6(%a1)
 4874 336c 508F      		move.l %d6,%a1
 4875 336e 206F 0040 		move.b 27(%a1),%d4
 4876 3372 2210      		addq.b #1,%d4
 4877 3374 9283      		move.b %d4,27(%a1)
 4878 3376 2F01      		moveq #0,%d5
 4879 3378 2F00      		move.b 5(%a1),%d5
 4880 337a 4E93      		add.l %d5,%d1
 4881 337c 508F      		subq.l #1,%d0
 4882 337e 2C00      		tst.b %d4
 4883 3380 DC85      		jeq .L319
 4884 3382 4DEE 000C 		lea (gGameStats:w,%pc),%a1
 4885 3386 7000      		move.l %d1,%d4
 4886 3388 1016      		clr.w %d4
 4887 338a E188      		swap %d4
 4888 338c 802E 0001 		lsr.w #8,%d4
 4889 3390 3240      		move.b %d4,8(%a1)
 4890 3392 2F09      		move.l %d1,%d4
 4891 3394 206F 0038 		clr.w %d4
 4892 3398 2010      		swap %d4
 4893 339a 5B80      		move.b %d4,9(%a1)
 4894 339c 2F00      		move.l %d1,%d4
 4895 339e 4E92      		lsr.l #8,%d4
 4896 33a0 508F      		move.b %d4,10(%a1)
 4897 33a2 4A80      		move.b %d1,11(%a1)
 4898 33a4 6C06      		move.b #1,20(%a1)
 4899 33a6 0680 0000 		move.l %d0,%d1
 4899      00FF 
 4900               		clr.w %d1
 4901 33ac E080      		swap %d1
 4902 33ae 2614      		lsr.w #8,%d1
 4903 33b0 5A83      		move.b %d1,16(%a1)
 4904 33b2 D680      		move.l %d0,%d1
 4905 33b4 BC85      		clr.w %d1
 4906 33b6 6C24      		swap %d1
 4907 33b8 41FA 0000 		move.b %d1,17(%a1)
 4908 33bc 4290      		move.l %d0,%d1
 4909 33be 217C 0000 		lsr.l #8,%d1
 4909      00D2 0004 
 4910 33c6 42A8 0008 		move.b %d1,18(%a1)
 4911 33ca 42A7      		move.b %d0,19(%a1)
 4912 33cc 2F06      		move.l 46(%sp),%a1
 4913 33ce 487A 0000 		add.l %a0,%a1
 4914 33d2 41FA D0D2 		clr.b 8(%a1)
 4915 33d6 4E90      		move.b #1,6(%a1)
 4916 33d8 4FEF 000C 		move.b #4,58(%a0)
 4917               		moveq #0,%d1
 4918               		move.b 79(%a0),%d1
 4919 33dc 0839 0002 		lsl.w #8,%d1
 4919      FFFF FEE0 
68K GAS  file.s 			page 94


 4919      67F6 
 4920 33e6 11C6 FEF2 		swap %d1
 4921               		clr.w %d1
 4922 33ea 0839 0002 		moveq #0,%d0
 4922      FFFF FEE0 
 4922      67F6 
 4923 33f4 E046      		move.b 80(%a0),%d0
 4924 33f6 11C6 FEF0 		swap %d0
 4925               		clr.w %d0
 4926 33fa 0839 0002 		or.l %d0,%d1
 4926      FFFF FEE0 
 4926      67F6 
 4927 3404 11C3 FEF6 		moveq #0,%d0
 4928 3408 2244      		move.b 81(%a0),%d0
 4929 340a 4A29 003A 		lsl.l #8,%d0
 4930 340e 675A      		or.l %d1,%d0
 4931               		or.b 82(%a0),%d0
 4932 3410 0839 0002 		move.l %d0,%a0
 4932      FFFF FEE0 
 4932      67F6 
 4933 341a 11FC 0004 		tst.l %d0
 4933      FF40 
 4934               		jeq .L314
 4935 3420 0839 0002 		move.b #5,58(%a0)
 4935      FFFF FEE0 
 4935      67F6 
 4936 342a 11FC FFF9 		move.b (gFallSpeed+2:w,%pc),16(%a0)
 4936      FEE0 
 4937               		move.b (gFallSpeed+3:w,%pc),17(%a0)
 4938 3430 0839 0002 		moveq #0,%d0
 4938      FFFF FEE0 
 4938      67F6 
 4939 343a 11FC FFFE 		move.b 59(%a0),%d0
 4939      FEE0 
 4940               		lsl.l #8,%d0
 4941 3440 0839 0002 		or.b 60(%a0),%d0
 4941      FFFF FEE0 
 4941      67F6 
 4942 344a 11FC FFFD 		move.w %d0,%a1
 4942      FEE0 
 4943               		move.l %a1,-(%sp)
 4944               		lea (getTerrainY:w,%pc),%a1
 4945 3450 0839 0002 		move.l %a0,46(%sp)
 4945      FFFF FEE0 
 4945      67F6 
 4946 345a 11FC 0001 		jsr (%a1)
 4946      FF40 
 4947               		addq.l #4,%sp
 4948 3460 5282      		move.w %d0,%d1
 4949 3462 7053      		lsr.w #8,%d1
 4950 3464 D880      		move.l 42(%sp),%a0
 4951 3466 6000 FD8A 		move.b %d1,61(%a0)
 4952               		move.b %d0,62(%a0)
 4953               	.L314:
 4954 346a 0839 0002 		move.l %d3,%d0
 4954      FFFF FEE0 
 4954      67F6 
68K GAS  file.s 			page 95


 4955 3474 11FC 0001 		add.l %d3,%d0
 4955      FF40 
 4956               		move.l %d0,%d1
 4957 347a 0839 0002 		add.l %d0,%d1
 4957      FFFF FEE0 
 4957      67F6 
 4958 3484 11FC FFA8 		add.l %d3,%d1
 4958      FEE0 
 4959 348a 60C4      		lsl.l #3,%d1
 4960               		add.l %d3,%d1
 4961 348c 2047      		add.l %d1,%d1
 4962 348e 2610      		add.l %d3,%d1
 4963 3490 2C42      		tst.b 25(%a4,%d1.l)
 4964 3492 DDC2      		jeq .L320
 4965 3494 DDCE      		moveq #10,%d7
 4966 3496 200E      	.L315:
 4967 3498 D082      		moveq #0,%d4
 4968 349a E788      		add.l %d0,%d0
 4969 349c 2C40      		add.l %d3,%d0
 4970 349e DDC2      		lsl.l #3,%d0
 4971 34a0 DDCE      		move.l %d0,%a0
 4972 34a2 DDC2      		add.l %d3,%a0
 4973 34a4 DDEF 004C 		add.l %a0,%a0
 4974 34a8 41EE 000A 		add.l %a0,%d3
 4975 34ac 7000      		lea (%a3,%d3.l),%a0
 4976 34ae 1010      		moveq #12,%d6
 4977 34b0 E188      		add.l %a0,%d6
 4978 34b2 802E 000B 		moveq #10,%d3
 4979 34b6 3040      		add.l %a0,%d3
 4980 34b8 2008      	.L316:
 4981 34ba 226F 0048 		lea (getRandom:w,%pc),%a0
 4982 34be D091      		move.l %a0,42(%sp)
 4983 34c0 206F 003C 		jsr (%a0)
 4984 34c4 2F10      		move.l %d0,%d5
 4985 34c6 9083      		move.l 42(%sp),%a0
 4986 34c8 2F00      		jsr (%a0)
 4987 34ca 4E92      		pea (SPRITE_DEBRIS_SMALL:w,%pc)
 4988 34cc 508F      		moveq #-50,%d1
 4989 34ce 206F 0040 		add.l %d1,%d0
 4990 34d2 2210      		move.l %d0,%d0
 4991 34d4 9283      		jpl .L338
 4992 34d6 2F01      		addq.l #1,%d0
 4993 34d8 2F00      	.L338:
 4994 34da 4E93      		asr.l #1,%d0
 4995 34dc 508F      		addq.l #1,%d0
 4996 34de 2600      		move.w %d0,%a0
 4997 34e0 226F 0038 		move.l %a0,-(%sp)
 4998 34e4 D691      		move.w #-49,%a0
 4999 34e6 4DEE 000C 		add.l %d5,%a0
 5000 34ea 7000      		move.w %a0,%a0
 5001 34ec 1016      		move.l %a0,-(%sp)
 5002 34ee E188      		move.l %d6,%a1
 5003 34f0 802E 0001 		moveq #0,%d0
 5004 34f4 3040      		move.b (%a1),%d0
 5005 34f6 2F08      		lsl.l #8,%d0
 5006 34f8 206F 0038 		or.b 1(%a1),%d0
 5007 34fc 2010      		move.w %d0,%a0
68K GAS  file.s 			page 96


 5008 34fe 5B80      		move.l %a0,-(%sp)
 5009 3500 2F00      		move.l %d3,%a1
 5010 3502 4E92      		moveq #0,%d0
 5011 3504 508F      		move.b (%a1),%d0
 5012 3506 4A80      		lsl.l #8,%d0
 5013 3508 6C06      		or.b 1(%a1),%d0
 5014 350a 0680 0000 		sub.w 2(%a6),%d0
 5014      00FF 
 5015               		move.w %d0,%a0
 5016 3510 E080      		move.l %a0,-(%sp)
 5017 3512 2214      		pea 5.w
 5018 3514 5A81      		lea (addDynObj:w,%pc),%a0
 5019 3516 D081      		jsr (%a0)
 5020               		move.l %d0,%a1
 5021 3518 0839 0002 		move.b %d7,26(%a1)
 5021      FFFF FEE0 
 5021      67F6 
 5022 3522 11C3 FEF2 		addq.l #1,%d4
 5023               		lea (24,%sp),%sp
 5024 3526 0839 0002 		cmp.l %d7,%d4
 5024      FFFF FEE0 
 5024      67F6 
 5025 3530 E043      		jne .L316
 5026 3532 11C3 FEF0 		jra .L305
 5027               	.L320:
 5028 3536 0839 0002 		moveq #6,%d7
 5028      FFFF FEE0 
 5028      67F6 
 5029 3540 11C0 FEF6 		jra .L315
 5030               	.L319:
 5031 3544 0839 0002 		move.b #1,58(%sp)
 5031      FFFF FEE0 
 5031      67F6 
 5032 354e 11FC FFAA 		move.b #1,59(%sp)
 5032      FEE0 
 5033               	.L313:
 5034 3554 0839 0002 		addq.l #1,%d3
 5034      FFFF FEE0 
 5034      67F6 
 5035 355e 11FC FFA8 		moveq #83,%d4
 5035      FEE0 
 5036               		add.l %d4,%d6
 5037 3564 0839 0002 		jra .L312
 5037      FFFF FEE0 
 5037      67F6 
 5039 3574 6000 FEEA 		.section	.rodata.str1.1
 5040               	.LC4:
 5041               		.string	"e"
 5042               		.text
 5043               		.align	2
 5044               		.globl	updateRadar
 5046 357a 41FA D1BA 	updateRadar:
 5047 357e 4E90      		lea (-44,%sp),%sp
 5048 3580 41FA CCE2 		movem.l #16186,-(%sp)
 5049 3584 4E90      	#APP
 5050 3586 41FA 0000 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5051 358a 4210      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
68K GAS  file.s 			page 97


 5052 358c 4228 0001 	| 0 "" 2
 5053 3590 4228 0002 	#NO_APP
 5054 3594 117C 0003 		move.b #1,-288.w
 5054      0003 
 5055 359a 4228 0004 		lea (gRadarScreenPosY:w,%pc),%a0
 5056 359e 4228 0005 		lea (gRadarScreenSizeY:w,%pc),%a1
 5057 35a2 4228 0006 		move.l (%a0),%d0
 5058 35a6 117C 0001 		add.l (%a1),%d0
 5058      0007 
 5059 35ac 4228 0008 		subq.l #3,%d0
 5060 35b0 4228 0009 		move.l %a0,%a4
 5061 35b4 4228 000A 		move.l %a1,52(%sp)
 5062 35b8 4228 000B 		lea (gRadarScreenPosX:w,%pc),%a0
 5063 35bc 4228 000C 		move.l %a0,56(%sp)
 5064 35c0 4228 000D 		lea (gRadarScreenSizeX:w,%pc),%a1
 5065 35c4 4228 000E 		move.l %a1,60(%sp)
 5066 35c8 4228 000F 	.L340:
 5067 35cc 4228 0010 		move.l (%a4),%a0
 5068 35d0 4228 0011 		move.l 52(%sp),%a1
 5069 35d4 4228 0012 		add.l (%a1),%a0
 5070 35d8 4228 0013 		cmp.l %a0,%d0
 5071 35dc 117C 0001 		jle .L341
 5071      0014 
 5072 35e2 41FA 0000 		moveq #-12,%d0
 5073 35e6 10BC 0030 		add.l %a0,%d0
 5074 35ea 117C 0030 	.L342:
 5074      0001 
 5075 35f0 117C 0030 		move.l (%a4),%d1
 5075      0002 
 5076 35f6 117C 0030 		move.l %d1,%a0
 5076      0003 
 5077 35fc 4228 0004 		move.l 52(%sp),%a1
 5078 3600 41FA 0000 		add.l (%a1),%a0
 5079 3604 4290      		subq.l #2,%a0
 5080 3606 41FA 0000 		cmp.l %a0,%d0
 5081 360a 7001      		jlt .L343
 5082 360c 2080      	.L344:
 5083 360e 41FA DB7A 		move.l (%a4),%d0
 5084 3612 4E90      		addq.l #1,%d0
 5085               		cmp.l %d0,%d1
 5086 3614 0839 0002 		jle .L345
 5086      FFFF FEE0 
 5086      67F6 0839 
 5086      0002 FFFF 
 5086      FEE0 67F6 
 5087 3628 307C FEE0 	#APP
 5088 362c 10BC 0006 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5089               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5090 3630 0839 0002 	| 0 "" 2
 5090      FFFF FEE0 
 5090      67F6 0839 
 5090      0002 FFFF 
 5090      FEE0 67F6 
 5091 3644 10BC 0006 	#NO_APP
 5092 3648 41FA D634 		move.b #0,-288.w
 5093 364c 4E90      		move.l 56(%sp),%a0
 5094 364e 4240      		move.l (%a0),%d2
68K GAS  file.s 			page 98


 5095               		move.l 60(%sp),%a1
 5096 3650 0640 0001 		move.l (%a1),%d1
 5096      0838 0001 
 5096      FEE0 66F4 
 5096      0640 0001 
 5096      0838 0001 
 5097 3676 41FA 0000 		lea (gXPosWorldMin:w,%pc),%a0
 5098 367a 7038      		move.l %a0,%d7
 5099 367c 2080      		move.l (%a0),%d5
 5100 367e 41FA 0000 		lea (gXPosWorld:w,%pc),%a6
 5101 3682 7078      		move.l (%a6),%d3
 5102 3684 2080      		lea (gXPosWorldMax:w,%pc),%a1
 5103 3686 41FA 0000 		move.l %a1,64(%sp)
 5104 368a 4290      		move.l (%a1),%d6
 5105 368c 588F      		sub.l %d5,%d6
 5106 368e 4E75      		lea (__mulsi3:w,%pc),%a2
 5107               		move.l %d1,-(%sp)
 5108               		move.l %d3,%d0
 5109               		sub.l %d5,%d0
 5110               		move.l %d0,-(%sp)
 5111               		move.l %d1,52(%sp)
 5112 3690 41FA DAF8 		jsr (%a2)
 5113 3694 4E90      		addq.l #8,%sp
 5114 3696 41FA CBCC 		lea (__divsi3:w,%pc),%a3
 5115 369a 4E90      		move.l %d6,-(%sp)
 5116               		move.l %d0,-(%sp)
 5117 369c 0839 0002 		jsr (%a3)
 5117      FFFF FEE0 
 5117      67F6 
 5118 36a6 11FC 0011 		addq.l #8,%sp
 5118      FEE6 
 5119 36ac 4E75      		move.l %d0,%d4
 5120               		add.l %d2,%d4
 5121               		add.l #512,%d3
 5122               		move.l 44(%sp),%d1
 5123 0018 4420 4520 		move.l %d1,-(%sp)
 5123      4620 4520 
 5123      4E20 4420 
 5123      4520 5200 
 5124               		sub.l %d5,%d3
 5125               		move.l %d3,-(%sp)
 5126               		jsr (%a2)
 5127               		addq.l #4,%sp
 5128               		move.l %d6,(%sp)
 5129 36ae 41FA 0000 		move.l %d0,-(%sp)
 5130 36b2 20BC 0000 		jsr (%a3)
 5130      00B0 
 5131 36b8 217C 0000 		addq.l #8,%sp
 5131      0080 0004 
 5132 36c0 42A8 0008 		add.l %d0,%d2
 5133 36c4 4878 0002 		move.l 52(%sp),%a0
 5134 36c8 42A7      		move.l (%a0),48(%sp)
 5135 36ca 487A 0000 		move.w 2(%a4),%d1
 5136 36ce 41FA CDD6 		add.w 50(%sp),%d1
 5137 36d2 4E90      		subq.w #1,%d1
 5138 36d4 41FA C94C 	#APP
 5139 36d8 4E90      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
68K GAS  file.s 			page 99


 5140 36da 4FEF 000C 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5141 36de 43FA D56A 	| 0 "" 2
 5142 36e2 4ED1      	#NO_APP
 5143               		move.w #-270,%a0
 5144               		move.b %d4,(%a0)
 5145               	#APP
 5146               	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5147               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5148 36e4 43FA C93C 	| 0 "" 2
 5149 36e8 4ED1      	#NO_APP
 5150               		move.w %d4,%d3
 5151               		asr.w #8,%d3
 5152               		move.l #-272,%d6
 5153               		move.l %d6,%a1
 5154               		move.b %d3,(%a1)
 5155 36ea 48E7 383A 	#APP
 5156 36ee 262F 0020 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5157 36f2 2F03      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5158 36f4 41FA DDEE 	| 0 "" 2
 5159 36f8 4E90      	#NO_APP
 5160 36fa 588F      		move.l #-266,%d5
 5161 36fc E280      		move.l %d5,%a1
 5162 36fe 47FA 0000 		move.b %d1,(%a1)
 5163 3702 D053      	#APP
 5164               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5165 3704 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5165      FFFF FEE0 
 5165      67F6 
 5166 370e 11FC 0000 	| 0 "" 2
 5166      FEF2 
 5167               	#NO_APP
 5168 3714 0839 0002 		move.b #-44,-288.w
 5168      FFFF FEE0 
 5168      67F6 
 5169 371e 11FC 0000 	#APP
 5169      FEF0 
 5170               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5171 3724 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5171      FFFF FEE0 
 5171      67F6 
 5172 372e 11C0 FEF6 	| 0 "" 2
 5173 3732 743F      	#NO_APP
 5174 3734 C483      		move.b #-46,-288.w
 5175 3736 7040      		move.l (%a4),%d0
 5176 3738 9042      		move.l 52(%sp),%a1
 5177 373a 3400      		add.l (%a1),%d0
 5178 373c 4DFA 0000 		move.l %d0,%a1
 5179 3740 41FA 0000 		pea -1(%a1)
 5180 3744 2808      		move.l %d2,-(%sp)
 5181 3746 49FA C91C 		lea (GDP_DRAWTO:w,%pc),%a1
 5182               		move.l %a0,52(%sp)
 5183 374a 3442      		move.l %a1,48(%sp)
 5184 374c 4878 01F4 		jsr (%a1)
 5185 3750 4872 3800 	#APP
 5186 3754 2044      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5187 3756 4E90      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5188 3758 508F      	| 0 "" 2
68K GAS  file.s 			page 100


 5189 375a E588      	#NO_APP
 5190 375c 2036 0800 		move.b #-44,-288.w
 5191 3760 E240      		move.l (%a4),%d1
 5192 3762 3053      	#APP
 5193 3764 4870 0000 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5194 3768 2F0A      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5195 376a 4E94      	| 0 "" 2
 5196 376c 0642 0040 	#NO_APP
 5197 3770 508F      		move.l 52(%sp),%a0
 5198 3772 0C42 023F 		move.b %d4,(%a0)
 5199 3776 6FD2      	#APP
 5200               	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5201 3778 0839 0002 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5201      FFFF FEE0 
 5201      67F6 
 5202 3782 11FC 0001 	| 0 "" 2
 5202      FF40 
 5203 3788 4CDF 5C1C 	#NO_APP
 5204 378c 4E75      		move.l %d6,%a0
 5205               		move.b %d3,(%a0)
 5206               	#APP
 5207               	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5208               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5209               	| 0 "" 2
 5210 378e 48E7 3C3A 	#NO_APP
 5211 3792 487A 0000 		move.l %d5,%a0
 5212 3796 42A7      		move.b %d1,(%a0)
 5213 3798 4878 0001 		move.l (%a4),-(%sp)
 5214 379c 49FA 0000 		move.l %d2,-(%sp)
 5215 37a0 306C 0002 		move.l 56(%sp),%a1
 5216 37a4 2F08      		jsr (%a1)
 5217 37a6 47FA 0000 		lea (listDynDefender:w,%pc),%a1
 5218 37aa 326B 0002 		move.l %a1,%d4
 5219 37ae 2F09      		lea (16,%sp),%sp
 5220 37b0 4878 0001 		moveq #0,%d2
 5221 37b4 45FA DBAC 		move.l %a6,72(%sp)
 5222 37b8 4E92      		move.l %a1,76(%sp)
 5223 37ba 2040      		lea (gNoOfDynObj:w,%pc),%a0
 5224 37bc 43FA 0000 		move.l %a0,68(%sp)
 5225 37c0 2280      		move.l %a1,80(%sp)
 5226 37c2 43FA 0000 	.L346:
 5227 37c6 2009      		move.l 68(%sp),%a0
 5228 37c8 2209      		cmp.l (%a0),%d2
 5229 37ca 4241      		jlt .L354
 5230 37cc 4841      		movem.l (%sp)+,#23804
 5231 37ce E049      		lea (44,%sp),%sp
 5232 37d0 1141 0022 		rts
 5233 37d4 2209      	.L341:
 5234 37d6 4241      		move.l 56(%sp),%a0
 5235 37d8 4841      		move.l (%a0),%d1
 5236 37da 1141 0023 	#APP
 5237 37de 2209      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5238 37e0 E089      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5239 37e2 1141 0024 	| 0 "" 2
 5240 37e6 1140 0025 	#NO_APP
 5241 37ea 43FA 0000 		move.b %d1,-270.w
 5242 37ee 2009      	#APP
68K GAS  file.s 			page 101


 5243 37f0 2209      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5244 37f2 4241      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5245 37f4 4841      	| 0 "" 2
 5246 37f6 E049      	#NO_APP
 5247 37f8 1141 0026 		asr.w #8,%d1
 5248 37fc 2209      		move.b %d1,-272.w
 5249 37fe 4241      	#APP
 5250 3800 4841      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5251 3802 1141 0027 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5252 3806 2209      	| 0 "" 2
 5253 3808 E089      	#NO_APP
 5254 380a 1141 0028 		move.b %d0,-266.w
 5255 380e 1140 0029 		move.l 60(%sp),%a1
 5256 3812 4228 0021 		move.l (%a1),%d1
 5257 3816 487A 0000 	#APP
 5258 381a 42A7      	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5259 381c 4878 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5260 3820 302C 0002 	| 0 "" 2
 5261 3824 0640 FFEC 	#NO_APP
 5262 3828 3040      		move.b %d1,-278.w
 5263 382a 2F08      	#APP
 5264 382c 326B 0002 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5265 3830 2F09      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5266 3832 4878 0002 	| 0 "" 2
 5267 3836 4E92      	#NO_APP
 5268 3838 2040      		move.b #16,-288.w
 5269 383a 43FA 0000 		addq.l #1,%d0
 5270 383e 2280      		jra .L340
 5271 3840 43FA 0000 	.L343:
 5272 3844 2009      		move.l 56(%sp),%a0
 5273 3846 2209      		move.l (%a0),%d1
 5274 3848 4241      	#APP
 5275 384a 4841      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5276 384c E049      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5277 384e 1141 0022 	| 0 "" 2
 5278 3852 2209      	#NO_APP
 5279 3854 4241      		move.b %d1,-270.w
 5280 3856 4841      	#APP
 5281 3858 1141 0023 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5282 385c 2209      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5283 385e E089      	| 0 "" 2
 5284 3860 1141 0024 	#NO_APP
 5285 3864 1140 0025 		asr.w #8,%d1
 5286 3868 43FA 0000 		move.b %d1,-272.w
 5287 386c 2409      	#APP
 5288 386e 2A09      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5289 3870 4245      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5290 3872 4845      	| 0 "" 2
 5291 3874 E04D      	#NO_APP
 5292 3876 1145 0026 		move.b %d0,-266.w
 5293 387a 2809      		move.l 60(%sp),%a1
 5294 387c 4244      		move.l (%a1),%d1
 5295 387e 4844      	#APP
 5296 3880 7000      	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5297 3882 4600      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5298 3884 C880      	| 0 "" 2
 5299 3886 1144 0027 	#NO_APP
68K GAS  file.s 			page 102


 5300 388a 2609      		move.b %d1,-278.w
 5301 388c E08B      	#APP
 5302 388e C680      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5303 3890 1143 0028 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5304 3894 C480      	| 0 "" 2
 5305 3896 1142 0029 	#NO_APP
 5306 389a 4228 0001 		move.b #16,-288.w
 5307 389e 4228 0002 		addq.l #1,%d0
 5308 38a2 4228 0003 		jra .L342
 5309 38a6 117C 0002 	.L345:
 5309      0004 
 5310 38ac 4FEF 0030 		move.l 56(%sp),%a0
 5311 38b0 487A 0000 		move.l (%a0),%d0
 5312 38b4 42A7      	#APP
 5313 38b6 4878 0001 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5314 38ba 2014      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5315 38bc 0640 FFEC 	| 0 "" 2
 5316 38c0 3040      	#NO_APP
 5317 38c2 2F08      		move.b %d0,-270.w
 5318 38c4 2013      	#APP
 5319 38c6 3240      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5320 38c8 2F09      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5321 38ca 4878 0002 	| 0 "" 2
 5322 38ce 4E92      	#NO_APP
 5323 38d0 2040      		asr.w #8,%d0
 5324 38d2 43FA 0000 		move.b %d0,-272.w
 5325 38d6 2280      	#APP
 5326 38d8 43FA 0000 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5327 38dc 2009      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5328 38de 2209      	| 0 "" 2
 5329 38e0 4241      	#NO_APP
 5330 38e2 4841      		move.b %d1,-266.w
 5331 38e4 E049      		move.l 60(%sp),%a1
 5332 38e6 1141 0022 		move.l (%a1),%d0
 5333 38ea 2209      	#APP
 5334 38ec 4241      	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5335 38ee 4841      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5336 38f0 1141 0023 	| 0 "" 2
 5337 38f4 2209      	#NO_APP
 5338 38f6 E089      		move.b %d0,-278.w
 5339 38f8 1141 0024 	#APP
 5340 38fc 1140 0025 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5341 3900 1145 0026 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5342 3904 1144 0027 	| 0 "" 2
 5343 3908 1143 0028 	#NO_APP
 5344 390c 1142 0029 		move.b #16,-288.w
 5345 3910 4228 0001 		addq.l #1,%d1
 5346 3914 4228 0002 		jra .L344
 5347 3918 4228 0003 	.L354:
 5348 391c 117C 0001 		move.l %d4,%a1
 5348      0004 
 5349 3922 41FA 0000 		move.b (%a1),%d0
 5350 3926 4290      		cmp.b #1,%d0
 5351 3928 41FA 0000 		jeq .L347
 5352 392c 20BC FFFF 		cmp.b #4,%d0
 5352      FC19 
 5353 3932 41FA 0000 		jne .L348
68K GAS  file.s 			page 103


 5354 3936 7000      		move.l 56(%sp),%a0
 5355 3938 103A 0000 		move.l (%a0),%d5
 5356 393c E148      		move.l %d7,%a1
 5357 393e 4840      		move.l (%a1),%d3
 5358 3940 4240      		move.l %d2,%a6
 5359 3942 7200      		add.l %d2,%a6
 5360 3944 123A 0000 		add.l %a6,%a6
 5361 3948 4841      		move.l %a6,%d0
 5362 394a 4241      		add.l %d2,%d0
 5363 394c 8280      		lsl.l #3,%d0
 5364 394e 7000      		move.l %d0,%a6
 5365 3950 103A 0000 		add.l %d2,%a6
 5366 3954 E188      		add.l %a6,%a6
 5367 3956 8280      		add.l %d2,%a6
 5368 3958 7000      		add.l 80(%sp),%a6
 5369 395a 103A 0000 		lea (10,%a6),%a0
 5370 395e 8081      		moveq #0,%d0
 5371 3960 2240      		move.b (%a0),%d0
 5372 3962 D3C0      		lsl.l #8,%d0
 5373 3964 43F1 080A 		or.b 11(%a6),%d0
 5374 3968 2409      		move.w %d0,%a0
 5375 396a 2009      		move.l 60(%sp),%a1
 5376 396c 4240      		move.l (%a1),-(%sp)
 5377 396e 4840      		sub.l %d3,%a0
 5378 3970 E048      		move.l %a0,-(%sp)
 5379 3972 1140 0010 		jsr (%a2)
 5380 3976 2009      		addq.l #8,%sp
 5381 3978 4240      		move.l 64(%sp),%a0
 5382 397a 4840      		move.l (%a0),%d1
 5383 397c 1140 0011 		sub.l %d3,%d1
 5384 3980 2009      		move.l %d1,-(%sp)
 5385 3982 E088      		move.l %d0,-(%sp)
 5386 3984 1140 0012 		jsr (%a3)
 5387 3988 1142 0013 		addq.l #8,%sp
 5388 398c 4FEF 0018 		move.l %d0,%d6
 5389 3990 7800      		add.l %d5,%d6
 5390 3992 47FA C68E 		lea (12,%a6),%a6
 5391 3996 4DFA 0000 		moveq #0,%d0
 5392               		move.b (%a6),%d0
 5393 399a B882      		lsl.l #8,%d0
 5394 399c 6D00 0084 		or.b 1(%a6),%d0
 5395 39a0 7632      		move.w %d0,%a1
 5396 39a2 4DFA DB40 		move.l %a1,-(%sp)
 5397 39a6 49FA 0000 		move.l 56(%sp),%a0
 5398               		move.l (%a0),%d0
 5399 39aa 4E93      		subq.l #5,%d0
 5400 39ac 2400      		move.l %d0,-(%sp)
 5401 39ae D480      		jsr (%a2)
 5402 39b0 D482      		addq.l #8,%sp
 5403 39b2 D480      		tst.l %d0
 5404 39b4 D482      		jge .L349
 5405 39b6 D482      		add.l #255,%d0
 5406 39b8 9480      	.L349:
 5407 39ba D482      		asr.l #8,%d0
 5408 39bc 0682 0000 		move.l (%a4),%d3
 5408      1FA4 
 5409 39c2 2F02      		addq.l #5,%d3
68K GAS  file.s 			page 104


 5410 39c4 4E96      		add.l %d0,%d3
 5411 39c6 588F      		cmp.l %d5,%d6
 5412 39c8 487A 0000 		jge .L350
 5413 39cc 42A7      		lea (consoleArgs:w,%pc),%a0
 5414 39ce 42A7      		clr.l (%a0)
 5415 39d0 3214      		move.l #210,4(%a0)
 5416 39d2 0641 FFF6 		clr.l 8(%a0)
 5417 39d6 E280      		clr.l -(%sp)
 5418 39d8 D240      		move.l %d6,-(%sp)
 5419 39da 3241      		pea (.LC4:w,%pc)
 5420 39dc 2F09      		lea (DebugPrint:w,%pc),%a0
 5421 39de 3042      		jsr (%a0)
 5422 39e0 2F08      		lea (12,%sp),%sp
 5423 39e2 4878 0006 	.L350:
 5424 39e6 4E92      	#APP
 5425 39e8 2040      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5426 39ea 2003      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5427 39ec 4240      	| 0 "" 2
 5428 39ee 4840      	#NO_APP
 5429 39f0 E048      		move.b %d6,-270.w
 5430 39f2 1140 0001 	#APP
 5431 39f6 2003      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5432 39f8 4240      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5433 39fa 4840      	| 0 "" 2
 5434 39fc 1140 0002 	#NO_APP
 5435 3a00 2003      		asr.w #8,%d6
 5436 3a02 E088      		move.b %d6,-272.w
 5437 3a04 1140 0003 	#APP
 5438 3a08 1143 0004 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5439 3a0c 5283      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5440 3a0e 4FEF 0018 	| 0 "" 2
 5441 3a12 703C      	#NO_APP
 5442 3a14 B083      		move.b %d3,-266.w
 5443 3a16 6692      		move.l %d4,%a1
 5444 3a18 43FA D264 		tst.b 58(%a1)
 5445 3a1c 4CDF 5C3C 		jeq .L351
 5446 3a20 4ED1      	#APP
 5447               	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5448 3a22 4E93      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5449 3a24 2600      	| 0 "" 2
 5450 3a26 4E93      	#NO_APP
 5451 3a28 2A00      		move.b #4,-192.w
 5452 3a2a 487A 0000 	#APP
 5453 3a2e 42A7      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5454 3a30 42A7      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5455 3a32 4878 0062 	| 0 "" 2
 5456 3a36 0683 0000 	#NO_APP
 5456      055F 
 5457 3a3c E78B      		move.b #-7,-288.w
 5458 3a3e 3043      	#APP
 5459 3a40 2F08      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5460 3a42 4878 0004 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5461 3a46 4E92      	| 0 "" 2
 5462 3a48 2840      	#NO_APP
 5463 3a4a 197C 0007 		move.b #-2,-288.w
 5463      0012 
 5464 3a50 2005      	#APP
68K GAS  file.s 			page 105


 5465 3a52 D085      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5466 3a54 D080      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5467 3a56 D085      	| 0 "" 2
 5468 3a58 D080      	#NO_APP
 5469 3a5a 1940 0017 		move.b #-3,-288.w
 5470 3a5e 4E93      	.L352:
 5471 3a60 4878 000A 	#APP
 5472 3a64 2F00      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5473 3a66 4E96      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5474 3a68 5280      	| 0 "" 2
 5475 3a6a 2200      	#NO_APP
 5476 3a6c 4241      		move.b #1,-192.w
 5477 3a6e 4841      	.L348:
 5478 3a70 E049      		addq.l #1,%d2
 5479 3a72 1941 0013 		moveq #83,%d0
 5480 3a76 2200      		add.l %d0,%d4
 5481 3a78 4241      		jra .L346
 5482 3a7a 4841      	.L351:
 5483 3a7c 1941 0014 	#APP
 5484 3a80 2200      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5485 3a82 E089      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5486 3a84 1941 0015 	| 0 "" 2
 5487 3a88 1940 0016 	#NO_APP
 5488 3a8c 197C 0001 		move.b #1,-192.w
 5488      0019 
 5489 3a92 197C FFFA 	#APP
 5489      0005 
 5490 3a98 5284      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5491 3a9a 4FEF 0020 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5492 3a9e 6000 FEFA 	| 0 "" 2
 5493               	#NO_APP
 5494               		move.b #-88,-288.w
 5495               		jra .L352
 5496               	.L347:
 5497               		move.l %d7,%a0
 5498 3aa2 598F      		move.l (%a0),%d3
 5499 3aa4 48E7 3F3A 		move.l %d2,%a6
 5500 3aa8 41FA 0000 		add.l %d2,%a6
 5501 3aac 7031      		add.l %a6,%a6
 5502 3aae B090      		move.l %a6,%d0
 5503 3ab0 6C00 0190 		add.l %d2,%d0
 5504 3ab4 45FA 0000 		lsl.l #3,%d0
 5505 3ab8 41FA 0000 		move.l %d0,%a6
 5506 3abc 2652      		add.l %d2,%a6
 5507 3abe B7D0      		add.l %a6,%a6
 5508 3ac0 6C00 0180 		add.l %d2,%a6
 5509 3ac4 41FA 0000 		add.l 76(%sp),%a6
 5510 3ac8 2010      		lea (10,%a6),%a0
 5511 3aca D0BA 0000 		moveq #0,%d0
 5512 3ace 41FA 0000 		move.b (%a0),%d0
 5513 3ad2 B090      		lsl.l #8,%d0
 5514 3ad4 6C00 016C 		or.b 11(%a6),%d0
 5515 3ad8 4DFA 0000 		move.w %d0,%a0
 5516 3adc 2416      		move.l %a0,%d0
 5517 3ade 41FA C542 		move.l 72(%sp),%a1
 5518 3ae2 4E90      		add.l (%a1),%d0
 5519 3ae4 2F00      		move.l 60(%sp),%a0
68K GAS  file.s 			page 106


 5520 3ae6 2F02      		move.l (%a0),-(%sp)
 5521 3ae8 41FA 0000 		sub.l %d3,%d0
 5522 3aec 4E90      		move.l %d0,-(%sp)
 5523 3aee 508F      		jsr (%a2)
 5524 3af0 47FA 0000 		addq.l #8,%sp
 5525 3af4 4878 0064 		move.l 64(%sp),%a0
 5526 3af8 2F00      		move.l (%a0),%d1
 5527 3afa 4E93      		sub.l %d3,%d1
 5528 3afc 508F      		move.l %d1,-(%sp)
 5529 3afe 2600      		move.l %d0,-(%sp)
 5530 3b00 2400      		jsr (%a3)
 5531 3b02 D480      		addq.l #8,%sp
 5532 3b04 2002      		move.l %d0,%d3
 5533 3b06 D082      		move.l 56(%sp),%a1
 5534 3b08 D083      		add.l (%a1),%d3
 5535 3b0a E788      		lea (12,%a6),%a6
 5536 3b0c 2040      		moveq #0,%d0
 5537 3b0e D1C3      		move.b (%a6),%d0
 5538 3b10 D1C8      		lsl.l #8,%d0
 5539 3b12 D1C3      		or.b 1(%a6),%d0
 5540 3b14 2F4B 0028 		move.w %d0,%a0
 5541 3b18 49FA 0000 		move.l %a0,-(%sp)
 5542 3b1c 0C30 0004 		move.l 56(%sp),%a0
 5542      C800 
 5543 3b22 6600 011E 		move.l (%a0),%d0
 5544 3b26 41F4 8800 		subq.l #5,%d0
 5545 3b2a 4A28 003A 		move.l %d0,-(%sp)
 5546 3b2e 6600 0112 		jsr (%a2)
 5547 3b32 2A16      		addq.l #8,%sp
 5548 3b34 2C4C      		tst.l %d0
 5549 3b36 93C9      		jge .L353
 5550 3b38 72FF      		add.l #255,%d0
 5551 3b3a 283C 000F 	.L353:
 5551      423F 
 5552 3b40 41E8 000A 		asr.l #8,%d0
 5553               		move.l (%a4),%d1
 5554 3b44 B3C5      		addq.l #5,%d1
 5555 3b46 6D00 0102 		add.l %d1,%d0
 5556 3b4a 2002      	#APP
 5557 3b4c D082      	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5558 3b4e D083      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5559 3b50 E788      	| 0 "" 2
 5560 3b52 2240      	#NO_APP
 5561 3b54 D3C3      		move.b %d3,-270.w
 5562 3b56 D3C9      	#APP
 5563 3b58 D3C3      	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5564 3b5a 43F4 9800 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5565 3b5e 2001      	| 0 "" 2
 5566 3b60 D081      	#NO_APP
 5567 3b62 D080      		asr.w #8,%d3
 5568 3b64 D081      		move.b %d3,-272.w
 5569 3b66 E788      	#APP
 5570 3b68 D081      	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5571 3b6a D080      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5572 3b6c D081      	| 0 "" 2
 5573 3b6e D08C      	#NO_APP
 5574 3b70 2800      		move.b %d0,-266.w
68K GAS  file.s 			page 107


 5575 3b72 4244      	#APP
 5576 3b74 4844      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5577 3b76 E04C      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5578 3b78 1344 004F 	| 0 "" 2
 5579 3b7c 2800      	#NO_APP
 5580 3b7e 4244      		move.b #-86,-288.w
 5581 3b80 4844      	#APP
 5582 3b82 1344 0050 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5583 3b86 2800      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5584 3b88 E08C      	| 0 "" 2
 5585 3b8a 1344 0051 	#NO_APP
 5586 3b8e 1340 0052 		move.b #-88,-288.w
 5587 3b92 307C 000A 	#APP
 5588 3b96 D1C0      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5589 3b98 7000      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5590 3b9a 1010      	| 0 "" 2
 5591 3b9c E188      	#NO_APP
 5592 3b9e 8028 0001 		move.b #-84,-288.w
 5593 3ba2 3040      		jra .L348
 5595 3ba6 1340 003B 		.align	2
 5596 3baa 3008      		.globl	prep
 5598 3bb0 283A 0000 	prep:
 5599 3bb4 0644 001E 		subq.l #4,%sp
 5600 3bb8 3004      		lea (initRandomSeedCache:w,%pc),%a0
 5601 3bba E048      		jsr (%a0)
 5602 3bbc 1340 003D 		lea (initGraphics:w,%pc),%a0
 5603 3bc0 1344 003E 		jsr (%a0)
 5604 3bc4 5281      		lea (gGameStats:w,%pc),%a0
 5605 3bc6 677A      		clr.b (%a0)
 5606 3bc8 4DE9 000A 		clr.b 1(%a0)
 5607 3bcc 7000      		clr.b 2(%a0)
 5608 3bce 1016      		move.b #3,3(%a0)
 5609 3bd0 E188      		clr.b 4(%a0)
 5610 3bd2 8029 000B 		clr.b 5(%a0)
 5611 3bd6 3C40      		clr.b 6(%a0)
 5612 3bd8 9DC8      		move.b #1,7(%a0)
 5613 3bda 41E9 000C 		clr.b 8(%a0)
 5614 3bde 7000      		clr.b 9(%a0)
 5615 3be0 1010      		clr.b 10(%a0)
 5616 3be2 E188      		clr.b 11(%a0)
 5617 3be4 8029 000D 		clr.b 12(%a0)
 5618 3be8 3040      		clr.b 13(%a0)
 5619 3bea 90C4      		clr.b 14(%a0)
 5620 3bec 43E9 0010 		clr.b 15(%a0)
 5621 3bf0 50D1      		clr.b 16(%a0)
 5622 3bf2 137C FFFD 		clr.b 17(%a0)
 5622      0001 
 5623 3bf8 4878 FFFD 		clr.b 18(%a0)
 5624 3bfc 4868 0001 		clr.b 19(%a0)
 5625 3c00 206F 0030 		move.b #1,20(%a0)
 5626 3c04 4E90      		lea (text_score:w,%pc),%a0
 5627 3c06 508F      		move.b #48,(%a0)
 5628 3c08 4A80      		move.b #48,1(%a0)
 5629 3c0a 6602      		move.b #48,2(%a0)
 5630 3c0c 7001      		move.b #48,3(%a0)
 5631               		clr.b 4(%a0)
 5632 3c0e D482      		lea (gTick:w,%pc),%a0
68K GAS  file.s 			page 108


 5633 3c10 D483      		clr.l (%a0)
 5634 3c12 E78A      		lea (gFrame:w,%pc),%a0
 5635 3c14 D483      		moveq #1,%d0
 5636 3c16 D482      		move.l %d0,(%a0)
 5637 3c18 D682      		lea (initObj:w,%pc),%a0
 5638 3c1a D9C3      		jsr (%a0)
 5639 3c1c 740E      	#APP
 5640 3c1e 2F00      	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5641 3c20 486E 0001 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5642 3c24 266F 0030 	| 0 "" 2
 5643 3c28 4E93      	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5644 3c2a 508F      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5645 3c2c 3200      	| 0 "" 2
 5646 3c2e E049      	#NO_APP
 5647 3c30 41F4 2800 		move.w #-288,%a0
 5648 3c34 1081      		move.b #6,(%a0)
 5649 3c36 1140 0001 	#APP
 5650 3c3a 197C 0001 	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5650      003A 
 5651 3c40 5292      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5652               	| 0 "" 2
 5653 3c42 4CDF 5CFC 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5654 3c46 588F      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5655 3c48 4E75      	| 0 "" 2
 5656               	#NO_APP
 5657 3c4a 0C16 0006 		move.b #6,(%a0)
 5658 3c4e 6642      		lea (drawStaticGraphics:w,%pc),%a0
 5659 3c50 4A2E 003A 		jsr (%a0)
 5660 3c54 663C      		clr.w %d0
 5661 3c56 7C00      	#APP
 5662 3c58 1C10      	| 728 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5663 3c5a E18E      		1:addi #1, %d0
 5664 3c5c 8C28 0001 		btst.b #1, 0xFFFFFEE0
 5665 3c60 48C6      		bne.s 1b
 5666 3c62 2009      		2:addi #1, %d0
 5667 3c64 D089      		btst.b #1, 0xFFFFFEE0
 5668 3c66 D080      		beq.s 2b
 5669 3c68 D089      		3:addi #1, %d0
 5670 3c6a E788      		btst.b #1, 0xFFFFFEE0
 5671 3c6c D089      		bne.s 3b
 5672 3c6e D080      		movel %d0, (%sp)
 5673 3c70 D089      		
 5674 3c72 47F4 080A 	| 0 "" 2
 5675 3c76 7000      	#NO_APP
 5676 3c78 1013      		lea (gXPosPlayer:w,%pc),%a0
 5677 3c7a E188      		moveq #56,%d0
 5678 3c7c 802B 0001 		move.l %d0,(%a0)
 5679 3c80 2646      		lea (gYPosPlayer:w,%pc),%a0
 5680 3c82 96C0      		moveq #120,%d0
 5681 3c84 2C0B      		move.l %d0,(%a0)
 5682 3c86 6C02      		lea (gDirection:w,%pc),%a0
 5683 3c88 4486      		clr.l (%a0)
 5684               		addq.l #4,%sp
 5685 3c8a B886      		rts
 5687 3c8e 2209      		.align	2
 5688 3c90 2806      		.globl	prep2
 5690 3c92 5289      	prep2:
68K GAS  file.s 			page 109


 5691 3c94 4DEE 0053 		lea (initObj:w,%pc),%a0
 5692 3c98 6000 FEAA 		jsr (%a0)
 5693               		lea (initGraphics:w,%pc),%a0
 5694               		jsr (%a0)
 5695               	#APP
 5696 0028 4720 4120 	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5696      4D20 4520 
 5696      2020 4F20 
 5696      5620 4520 
 5696      5200 
 5697               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5698 003a 4154 5441 	| 0 "" 2
 5698      434B 2057 
 5698      4156 4500 
 5699               	#NO_APP
 5700 0046 2043 4F4D 		move.b #17,-282.w
 5700      504C 4554 
 5700      4544 00
 5701               		rts
 5703               		.section	.rodata.str1.1
 5704 005c 7570 6461 	.LC5:
 5704      7465 5261 
 5704      6461 7200 
 5705               		.string	"D E F E N D E R"
 5706 0068 6472 6177 		.text
 5706      5465 7272 
 5706      6169 6E00 
 5707               		.align	2
 5708               		.globl	showSplashScreen
 5710               	showSplashScreen:
 5711               		lea (consoleArgs:w,%pc),%a0
 5712 3c9c 518F      		move.l #176,(%a0)
 5713 3c9e 48E7 3F3A 		move.l #128,4(%a0)
 5714 3ca2 41FA E6E2 		clr.l 8(%a0)
 5715 3ca6 4E90      		pea 2.w
 5716 3ca8 1038 FEE0 		clr.l -(%sp)
 5717 3cac 0200 0002 		pea (.LC5:w,%pc)
 5718 3cb0 41FA 0000 		lea (DebugPrint:w,%pc),%a0
 5719 3cb4 7201      		jsr (%a0)
 5720 3cb6 B290      		lea (getRandom:w,%pc),%a0
 5721 3cb8 666A      		jsr (%a0)
 5722 3cba 4A00      		lea (12,%sp),%sp
 5723 3cbc 6608      		lea (waitForJoystickOrKeyboardFire:w,%pc),%a1
 5724 3cbe 43FA 0000 		jmp (%a1)
 5726 3cc4 4290      		.align	2
 5727               		.globl	iterate2
 5729 3cca 41FA CB44 	iterate2:
 5730 3cce 4E90      		lea (getRandom:w,%pc),%a1
 5731 3cd0 41FA CAFC 		jmp (%a1)
 5733 3cd6 41FA E5E6 		.align	2
 5734 3cda 4E90      		.globl	drawTerrain
 5736 3ce0 2014      	drawTerrain:
 5737 3ce2 588F      		movem.l #14394,-(%sp)
 5738 3ce4 264C      		move.l 32(%sp),%d3
 5739 3ce6 7203      		move.l %d3,-(%sp)
 5740 3ce8 B280      		lea (getTerrainY:w,%pc),%a0
 5741 3cea 6600 01E0 		jsr (%a0)
68K GAS  file.s 			page 110


 5742 3cee 45FA 0000 		addq.l #4,%sp
 5743 3cf2 4A92      		asr.l #1,%d0
 5744 3cf4 6D38      		lea (gTerrainOffsetY:w,%pc),%a3
 5745 3cf6 41FA D856 		add.w (%a3),%d0
 5746 3cfa 4E90      	#APP
 5747 3cfc 41FA E8E8 	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5748 3d00 4E90      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5749 3d02 41FA E178 	| 0 "" 2
 5750 3d06 4E90      	#NO_APP
 5751 3d08 41FA DD52 		move.b #0,-270.w
 5752 3d0c 4E90      	#APP
 5753 3d0e 41FA 0000 	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5754 3d12 5290      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5755 3d14 41FA 0000 	| 0 "" 2
 5756 3d18 5290      	#NO_APP
 5757 3d1a 5392      		move.b #0,-272.w
 5758               	#APP
 5759 3d1c 4CDF 5CFC 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5760 3d20 508F      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5761 3d22 4E75      	| 0 "" 2
 5762               	#NO_APP
 5763 3d24 4A00      		move.b %d0,-266.w
 5764 3d26 679E      		moveq #63,%d2
 5765 3d28 7401      		and.l %d3,%d2
 5766 3d2a 2082      		moveq #64,%d0
 5767 3d2c 6098      		sub.w %d2,%d0
 5768               		move.w %d0,%d2
 5769 3d2e 45FA 0000 		lea (gArray:w,%pc),%a6
 5770 3d32 4A12      		lea (__modsi3:w,%pc),%a0
 5771 3d34 6D00 00B8 		move.l %a0,%d4
 5772               		lea (GDP_DRAWTO:w,%pc),%a4
 5773 3d38 0839 0002 	.L360:
 5773      FFFF FEE0 
 5773      67F6 0839 
 5773      0002 FFFF 
 5773      FEE0 67F6 
 5774 3d4c 11FC 0006 		move.w %d2,%a2
 5774      FEE0 
 5775               		pea 500.w
 5776 3d52 0839 0002 		pea (%a2,%d3.l)
 5776      FFFF FEE0 
 5776      67F6 0839 
 5776      0002 FFFF 
 5776      FEE0 67F6 
 5777 3d66 11FC 0006 		move.l %d4,%a0
 5777      FEE0 
 5778 3d6c 41FA D41C 		jsr (%a0)
 5779 3d70 4E90      		addq.l #8,%sp
 5780 3d72 7200      		lsl.l #2,%d0
 5781 3d74 123A 0000 		move.l (%a6,%d0.l),%d0
 5782 3d78 E149      		asr.w #1,%d0
 5783 3d7a 4841      		move.w (%a3),%a0
 5784 3d7c 4241      		pea (%a0,%d0.w)
 5785 3d7e 7000      		move.l %a2,-(%sp)
 5786 3d80 103A 0000 		jsr (%a4)
 5787 3d84 4840      		add.w #64,%d2
 5788 3d86 4240      		addq.l #8,%sp
68K GAS  file.s 			page 111


 5789 3d88 8280      		cmp.w #575,%d2
 5790 3d8a 7000      		jle .L360
 5791 3d8c 103A 0000 	#APP
 5792 3d90 E188      	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 5793 3d92 8081      		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 5794 3d94 7200      	| 0 "" 2
 5795 3d96 123A 0000 	#NO_APP
 5796 3d9a 8280      		move.b #1,-192.w
 5797 3d9c 2F01      		movem.l (%sp)+,#23580
 5798 3d9e 7200      		rts
 5800 3da2 E149      		.align	2
 5801 3da4 4841      		.globl	initLevel
 5803 3da8 7000      	initLevel:
 5804 3daa 103A 0000 		movem.l #15418,-(%sp)
 5805 3dae 4840      		pea (SPRITE_SPACESHIP_RIGHT:w,%pc)
 5806 3db0 4240      		clr.l -(%sp)
 5807 3db2 8280      		pea 1.w
 5808 3db4 7000      		lea (gYPosPlayer:w,%pc),%a4
 5809 3db6 103A 0000 		move.w 2(%a4),%a0
 5810 3dba E188      		move.l %a0,-(%sp)
 5811 3dbc 8081      		lea (gXPosPlayer:w,%pc),%a3
 5812 3dbe 7200      		move.w 2(%a3),%a1
 5813 3dc0 123A 0000 		move.l %a1,-(%sp)
 5814 3dc4 8280      		pea 1.w
 5815 3dc6 2F01      		lea (addDynObj:w,%pc),%a2
 5816 3dc8 41FA F9C4 		jsr (%a2)
 5817 3dcc 4E90      		move.l %d0,%a0
 5818 3dce 41FA 0000 		lea (gPlayer:w,%pc),%a1
 5819 3dd2 7438      		move.l %d0,(%a1)
 5820 3dd4 2082      		lea (SPRITE_SPACESHIP_RIGHT:w,%pc),%a1
 5821 3dd6 41FA 0000 		move.l %a1,%d0
 5822 3dda 7078      		move.l %a1,%d1
 5823 3ddc 2080      		clr.w %d1
 5824 3dde 41FA 0000 		swap %d1
 5825 3de2 4290      		lsr.w #8,%d1
 5826 3de4 7202      		move.b %d1,34(%a0)
 5827 3de6 2881      		move.l %a1,%d1
 5828               		clr.w %d1
 5829 3de8 508F      		swap %d1
 5830 3dea 6000 FF30 		move.b %d1,35(%a0)
 5831               		move.l %a1,%d1
 5832               		lsr.l #8,%d1
 5833 3dee 0839 0002 		move.b %d1,36(%a0)
 5833      FFFF FEE0 
 5833      67F6 
 5834 3df8 11FC 0042 		move.b %d0,37(%a0)
 5834      FEE6 
 5835               		lea (SPRITE_SPACESHIP_LEFT:w,%pc),%a1
 5836 3dfe 0839 0002 		move.l %a1,%d0
 5836      FFFF FEE0 
 5836      67F6 
 5837 3e08 11FC 0004 		move.l %a1,%d1
 5837      FF40 
 5838 3e0e 45FA 0000 		clr.w %d1
 5839 3e12 7434      		swap %d1
 5840 3e14 2482      		lsr.w #8,%d1
 5841 3e16 257C 0000 		move.b %d1,38(%a0)
68K GAS  file.s 			page 112


 5841      0080 0004 
 5842 3e1e 42AA 0008 		move.l %a1,%d1
 5843 3e22 4878 0002 		clr.w %d1
 5844 3e26 42A7      		swap %d1
 5845 3e28 487A 0000 		move.b %d1,39(%a0)
 5846 3e2c 49FA C678 		move.l %a1,%d1
 5847 3e30 4E94      		lsr.l #8,%d1
 5848 3e32 2482      		move.b %d1,40(%a0)
 5849 3e34 257C 0000 		move.b %d0,41(%a0)
 5849      0080 0004 
 5850 3e3c 42AA 0008 		clr.b 33(%a0)
 5851 3e40 4878 0002 		pea (SPRITE_THRUST_RIGHT:w,%pc)
 5852 3e44 42A7      		clr.l -(%sp)
 5853 3e46 487A 0000 		pea 1.w
 5854 3e4a 4E94      		move.w 2(%a4),%d0
 5855 3e4c 4FEF 0018 		add.w #-20,%d0
 5856 3e50 7064      		move.w %d0,%a0
 5857 3e52 4241      		move.l %a0,-(%sp)
 5858               		move.w 2(%a3),%a1
 5859               		move.l %a1,-(%sp)
 5860 3e54 0641 0001 		pea 2.w
 5860      0838 0001 
 5860      FEE0 66F4 
 5860      0641 0001 
 5860      0838 0001 
 5861 3e7c 5380      		jsr (%a2)
 5862 3e7e 66D4      		move.l %d0,%a0
 5863               		lea (gPlayerThrustRight:w,%pc),%a1
 5864 3e80 0839 0002 		move.l %d0,(%a1)
 5864      FFFF FEE0 
 5864      67F6 0839 
 5864      0002 FFFF 
 5864      FEE0 67F6 
 5865 3e94 11FC 0006 		lea (SPRITE_THRUST_RIGHT:w,%pc),%a1
 5865      FEE0 
 5866               		move.l %a1,%d0
 5867 3e9a 0839 0002 		move.l %a1,%d1
 5867      FFFF FEE0 
 5867      67F6 0839 
 5867      0002 FFFF 
 5867      FEE0 67F6 
 5868 3eae 11FC 0006 		clr.w %d1
 5868      FEE0 
 5869               		swap %d1
 5870 3eb4 0839 0002 		lsr.w #8,%d1
 5870      FFFF FEE0 
 5870      67F6 
 5871 3ebe 11FC 0001 		move.b %d1,34(%a0)
 5871      FF40 
 5872 3ec4 7005      		move.l %a1,%d1
 5873 3ec6 2680      		clr.w %d1
 5874 3ec8 6000 FE52 		swap %d1
 5875               		move.b %d1,35(%a0)
 5876 3ecc 41FA 0000 		move.l %a1,%d1
 5877 3ed0 2A08      		lsr.l #8,%d1
 5878 3ed2 5380      		move.b %d1,36(%a0)
 5879 3ed4 6600 0252 		move.b %d0,37(%a0)
68K GAS  file.s 			page 113


 5880 3ed8 1210      		lea (emptyList:w,%pc),%a1
 5881 3eda 57C0      		move.l %a1,%d2
 5882 3edc 4400      		move.l %a1,%d5
 5883 3ede 0281 0000 		clr.w %d5
 5883      00FF 
 5884 3ee4 41FA 0000 		swap %d5
 5885 3ee8 41F0 1806 		lsr.w #8,%d5
 5886 3eec 93C9      		move.b %d5,38(%a0)
 5887 3eee 0280 0000 		move.l %a1,%d4
 5887      00FF 
 5888               		clr.w %d4
 5889 3ef4 4228 0002 		swap %d4
 5890 3ef8 10BC 0001 		moveq #0,%d0
 5891 3efc 2448      		not.b %d0
 5892 3efe 95C1      		and.l %d0,%d4
 5893 3f00 15BC 0001 		move.b %d4,39(%a0)
 5893      0800 
 5894 3f06 5289      		move.l %a1,%d3
 5895 3f08 41E8 0053 		lsr.l #8,%d3
 5896 3f0c B2FC 0096 		and.l %d0,%d3
 5897 3f10 66E2      		move.b %d3,40(%a0)
 5898 3f12 45FA DF68 		and.l %d0,%d2
 5899 3f16 4E92      		move.b %d2,41(%a0)
 5900 3f18 4E92      		clr.b 1(%a0)
 5901               		clr.b 2(%a0)
 5902 3f1a 0839 0002 		clr.b 3(%a0)
 5902      FFFF FEE0 
 5902      67F6 
 5903 3f24 11FC 0000 		move.b #2,4(%a0)
 5903      FEE0 
 5904               		lea (48,%sp),%sp
 5905 3f2a 0839 0002 		pea (SPRITE_THRUST_LEFT:w,%pc)
 5905      FFFF FEE0 
 5905      67F6 
 5906 3f34 11FC 0042 		clr.l -(%sp)
 5906      FEE6 
 5907 3f3a 7200      		pea 1.w
 5908 3f3c 123A 0000 		move.l (%a4),%d0
 5909 3f40 E149      		add.w #-20,%d0
 5910 3f42 4841      		move.w %d0,%a0
 5911 3f44 4241      		move.l %a0,-(%sp)
 5912 3f46 7000      		move.l (%a3),%d0
 5913 3f48 103A 0000 		move.w %d0,%a1
 5914 3f4c 4840      		move.l %a1,-(%sp)
 5915 3f4e 4240      		pea 2.w
 5916 3f50 8280      		jsr (%a2)
 5917 3f52 7000      		move.l %d0,%a0
 5918 3f54 103A 0000 		lea (gPlayerThrustLeft:w,%pc),%a1
 5919 3f58 E188      		move.l %d0,(%a1)
 5920 3f5a 8081      		lea (SPRITE_THRUST_LEFT:w,%pc),%a1
 5921 3f5c 7200      		move.l %a1,%d0
 5922 3f5e 123A 0000 		move.l %a1,%d1
 5923 3f62 45FA 0000 		clr.w %d1
 5924 3f66 746E      		swap %d1
 5925 3f68 2482      		lsr.w #8,%d1
 5926 3f6a 257C 0000 		move.b %d1,34(%a0)
 5926      0087 0004 
68K GAS  file.s 			page 114


 5927 3f72 42AA 0008 		move.l %a1,%d1
 5928 3f76 42A7      		clr.w %d1
 5929 3f78 8280      		swap %d1
 5930 3f7a 2F01      		move.b %d1,35(%a0)
 5931 3f7c 487A 0000 		move.l %a1,%d1
 5932 3f80 49FA C524 		lsr.l #8,%d1
 5933 3f84 4E94      		move.b %d1,36(%a0)
 5934 3f86 2482      		move.b %d0,37(%a0)
 5935 3f88 7064      		move.b %d5,38(%a0)
 5936 3f8a 2540 0004 		move.b %d4,39(%a0)
 5937 3f8e 42AA 0008 		move.b %d3,40(%a0)
 5938 3f92 4878 0002 		move.b %d2,41(%a0)
 5939 3f96 42A7      		clr.b 1(%a0)
 5940 3f98 487A 0000 		clr.b 2(%a0)
 5941 3f9c 4E94      		clr.b 3(%a0)
 5942 3f9e 4FEF 0018 		move.b #1,4(%a0)
 5943 3fa2 704B      		lea (gNoOfEnemiesOnAbduction:w,%pc),%a0
 5944 3fa4 4241      		clr.l (%a0)
 5945               		lea (gLastAbductionFrame:w,%pc),%a0
 5946               		move.l #-999,(%a0)
 5947 3fa6 0641 0001 		lea (gGameStats:w,%pc),%a0
 5947      0838 0001 
 5947      FEE0 66F4 
 5947      0641 0001 
 5947      0838 0001 
 5948 3fce 5380      		moveq #0,%d0
 5949 3fd0 66D4      		move.b (gGameStats+4:w,%pc),%d0
 5950               		lsl.w #8,%d0
 5951 3fd2 0839 0002 		swap %d0
 5951      FFFF FEE0 
 5951      67F6 
 5952 3fdc 11FC 0001 		clr.w %d0
 5952      FEE0 
 5953 3fe2 7064      		moveq #0,%d1
 5954               		move.b (gGameStats+5:w,%pc),%d1
 5955               		swap %d1
 5956 3fe4 0839 0002 		clr.w %d1
 5956      FFFF FEE0 
 5956      67F6 
 5957 3fee 11FC 0000 		or.l %d0,%d1
 5957      FEF2 
 5958               		moveq #0,%d0
 5959 3ff4 0839 0002 		move.b (gGameStats+6:w,%pc),%d0
 5959      FFFF FEE0 
 5959      67F6 
 5960 3ffe 11FC 0000 		lsl.l #8,%d0
 5960      FEF0 
 5961               		or.l %d0,%d1
 5962 4004 0839 0002 		moveq #0,%d0
 5962      FFFF FEE0 
 5962      67F6 
 5963 400e 11C0 FEF6 		move.b (gGameStats+7:w,%pc),%d0
 5964               		or.l %d1,%d0
 5965 4012 0839 0002 		move.l %d0,%a1
 5965      FFFF FEE0 
 5965      67F6 
 5966 401c 11FC FFFF 		add.l %d0,%a1
68K GAS  file.s 			page 115


 5966      FEEA 
 5967               		lea 10(%a1,%d0.l),%a1
 5968 4022 0839 0002 		move.l %a1,%d2
 5968      FFFF FEE0 
 5968      67F6 
 5969 402c 11FC 0010 		move.l %a1,%d0
 5969      FEE0 
 5970               		clr.w %d0
 5971 4032 0839 0002 		swap %d0
 5971      FFFF FEE0 
 5971      67F6 
 5972 403c 11FC FFFF 		lsr.w #8,%d0
 5972      FEEA 
 5973               		move.b %d0,16(%a0)
 5974 4042 0839 0002 		move.l %a1,%d0
 5974      FFFF FEE0 
 5974      67F6 
 5975 404c 11FC 0010 		clr.w %d0
 5975      FEE0 
 5976 4052 5200      		swap %d0
 5977 4054 0C00 FFA7 		move.b %d0,17(%a0)
 5978 4058 668A      		move.l %a1,%d0
 5979               		lsr.l #8,%d0
 5980 405a 0839 0002 		move.b %d0,18(%a0)
 5980      FFFF FEE0 
 5980      67F6 
 5981 4064 11FC 0000 		move.b %d2,19(%a0)
 5981      FEE0 
 5982               		lea (24,%sp),%sp
 5983 406a 0839 0002 		moveq #0,%d4
 5983      FFFF FEE0 
 5983      67F6 
 5984 4074 11FC 0011 		lea (getRandom:w,%pc),%a3
 5984      FEE6 
 5985 407a 45FA 0000 		lea (__divsi3:w,%pc),%a6
 5986 407e 7400      	.L363:
 5987 4080 143A 0000 		cmp.l %d2,%d4
 5988 4084 E14A      		jlt .L364
 5989 4086 4842      		moveq #50,%d3
 5990 4088 4242      		lea (getTerrainY:w,%pc),%a6
 5991 408a 7000      		lea (gTerrainOffsetY:w,%pc),%a4
 5992 408c 103A 0000 	.L365:
 5993 4090 4840      		jsr (%a3)
 5994 4092 4240      		move.l %d0,%d2
 5995 4094 8082      		add.l %d0,%d2
 5996 4096 7400      		add.l %d2,%d2
 5997 4098 143A 0000 		add.l %d0,%d2
 5998 409c E18A      		add.l %d2,%d2
 5999 409e 8082      		add.l %d2,%d2
 6000 40a0 7400      		sub.l %d0,%d2
 6001 40a2 143A 0000 		add.l %d2,%d2
 6002 40a6 8480      		add.l #8100,%d2
 6003 40a8 5282      		move.l %d2,-(%sp)
 6004 40aa 2002      		jsr (%a6)
 6005 40ac 4240      		addq.l #4,%sp
 6006 40ae 4840      		pea (SPRITE_PEOPLE:w,%pc)
 6007 40b0 E048      		clr.l -(%sp)
68K GAS  file.s 			page 116


 6008 40b2 1540 0004 		clr.l -(%sp)
 6009 40b6 2002      		move.w (%a4),%d1
 6010 40b8 4240      		add.w #-10,%d1
 6011 40ba 4840      		asr.l #1,%d0
 6012 40bc 1540 0005 		add.w %d0,%d1
 6013 40c0 2002      		move.w %d1,%a1
 6014 40c2 E088      		move.l %a1,-(%sp)
 6015 40c4 1540 0006 		move.w %d2,%a0
 6016 40c8 1542 0007 		move.l %a0,-(%sp)
 6017 40cc 157C 0001 		pea 6.w
 6017      0014 
 6018 40d2 41FA D0B6 		jsr (%a2)
 6019 40d6 4E90      		move.l %d0,%a0
 6020 40d8 2F02      		move.l %d3,%d0
 6021 40da 7200      		clr.w %d0
 6022 40dc 1212      		swap %d0
 6023 40de E149      		lsr.w #8,%d0
 6024 40e0 4841      		move.b %d0,1(%a0)
 6025 40e2 4241      		move.l %d3,%d0
 6026 40e4 7000      		clr.w %d0
 6027 40e6 103A 0000 		swap %d0
 6028 40ea 4840      		move.b %d0,2(%a0)
 6029 40ec 4240      		move.l %d3,%d0
 6030 40ee 8280      		lsr.l #8,%d0
 6031 40f0 7000      		move.b %d0,3(%a0)
 6032 40f2 103A 0000 		move.b %d3,4(%a0)
 6033 40f6 E188      		addq.l #1,%d3
 6034 40f8 8081      		lea (24,%sp),%sp
 6035 40fa 7200      		moveq #60,%d0
 6036 40fc 123A 0000 		cmp.l %d3,%d0
 6037 4100 8280      		jne .L365
 6038 4102 2F01      		lea (drawStaticGraphics:w,%pc),%a1
 6039 4104 41FA F688 		movem.l (%sp)+,#23612
 6040 4108 4E90      		jmp (%a1)
 6041 410a 41FA 0000 	.L364:
 6042 410e 7238      		jsr (%a3)
 6043 4110 2081      		move.l %d0,%d3
 6044 4112 41FA 0000 		jsr (%a3)
 6045 4116 7478      		move.l %d0,%d5
 6046 4118 2082      		pea (SPRITE_ENEMYSHIP_FINAL:w,%pc)
 6047 411a 41FA 0000 		clr.l -(%sp)
 6048 411e 4290      		clr.l -(%sp)
 6049 4120 7002      		pea 98.w
 6050 4122 2680      		add.l #1375,%d3
 6051 4124 6000 FCC2 		lsl.l #3,%d3
 6052               		move.w %d3,%a0
 6053 4128 45FA 0000 		move.l %a0,-(%sp)
 6054 412c 4292      		pea 4.w
 6055 412e 487A 0000 		jsr (%a2)
 6056 4132 487A 0000 		move.l %d0,%a4
 6057 4136 41FA 0000 		move.b #7,18(%a4)
 6058 413a 2808      		move.l %d5,%d0
 6059 413c 4E90      		add.l %d5,%d0
 6060 413e 43FA C716 		add.l %d0,%d0
 6061 4142 2609      		add.l %d5,%d0
 6062 4144 4E91      		add.l %d0,%d0
 6063 4146 41FA 0000 		move.b %d0,23(%a4)
68K GAS  file.s 			page 117


 6064 414a 2408      		jsr (%a3)
 6065 414c 2080      		pea 10.w
 6066 414e 47FA 0000 		move.l %d0,-(%sp)
 6067 4152 2012      		jsr (%a6)
 6068 4154 D080      		addq.l #1,%d0
 6069 4156 D080      		move.l %d0,%d1
 6070 4158 4DFA 0000 		clr.w %d1
 6071 415c 2796 0800 		swap %d1
 6072 4160 4296      		lsr.w #8,%d1
 6073 4162 41FA D3EA 		move.b %d1,19(%a4)
 6074 4166 4E90      		move.l %d0,%d1
 6075 4168 41FA E4F6 		clr.w %d1
 6076 416c 4E90      		swap %d1
 6077 416e 41FA EEAC 		move.b %d1,20(%a4)
 6078 4172 4E90      		move.l %d0,%d1
 6079 4174 7001      		lsr.l #8,%d1
 6080 4176 2480      		move.b %d1,21(%a4)
 6081 4178 487A 0000 		move.b %d0,22(%a4)
 6082 417c 487A 0000 		move.b #1,25(%a4)
 6083 4180 2044      		move.b #-6,5(%a4)
 6084 4182 4E90      		addq.l #1,%d4
 6085 4184 2243      		lea (32,%sp),%sp
 6086 4186 4E91      		jra .L363
 6088 418a 2140 0004 		.align	2
 6089 418e 2012      		.globl	doAbduction
 6091 4192 D080      	doAbduction:
 6092 4194 42B3 0800 		subq.l #4,%sp
 6093 4198 43FA 0000 		movem.l #16186,-(%sp)
 6094 419c 2C09      		lea (gTick:w,%pc),%a0
 6095 419e 7001      		moveq #49,%d0
 6096 41a0 2280      		cmp.l (%a0),%d0
 6097               		jge .L367
 6098 41a2 0839 0002 		lea (gNoOfEnemiesOnAbduction:w,%pc),%a2
 6098      FFFF FEE0 
 6098      67F6 
 6099 41ac 11FC 0001 		lea (gMaxEnemiesOnAbduction:w,%pc),%a0
 6099      FEE0 
 6100 41b2 41FA 0000 		move.l (%a2),%a3
 6101 41b6 2245      		cmp.l (%a0),%a3
 6102 41b8 7000      		jge .L367
 6103 41ba 1011      		lea (gLastAbductionFrame:w,%pc),%a0
 6104 41bc D080      		move.l (%a0),%d0
 6105 41be D080      		add.l (gNoOfAbductionFramePause:w,%pc),%d0
 6106 41c0 2E08      		lea (gFrame:w,%pc),%a0
 6107 41c2 2040      		cmp.l (%a0),%d0
 6108 41c4 2F30 7800 		jge .L367
 6109 41c8 43FA F520 		lea (gNoOfDynObj:w,%pc),%a6
 6110 41cc 2F49 003C 		move.l (%a6),%d2
 6111 41d0 4E91      		lea (getRandom:w,%pc),%a0
 6112               		jsr (%a0)
 6113 41d2 0839 0002 		move.l %d0,-(%sp)
 6113      FFFF FEE0 
 6113      67F6 
 6114 41dc 11FC 0000 		move.l %d2,-(%sp)
 6114      FEE0 
 6115 41e2 41FA 0000 		lea (__mulsi3:w,%pc),%a0
 6116 41e6 2F10      		jsr (%a0)
68K GAS  file.s 			page 118


 6117 41e8 226F 0040 		addq.l #8,%sp
 6118 41ec 2F48 0040 		lea (__divsi3:w,%pc),%a3
 6119 41f0 4E91      		pea 100.w
 6120 41f2 2245      		move.l %d0,-(%sp)
 6121 41f4 7000      		jsr (%a3)
 6122 41f6 1011      		addq.l #8,%sp
 6123 41f8 D080      		move.l %d0,%d3
 6124 41fa D080      		move.l %d0,%d2
 6125 41fc 206F 0040 		add.l %d0,%d2
 6126 4200 2240      		move.l %d2,%d0
 6127 4202 2390 7800 		add.l %d2,%d0
 6128 4206 2046      		add.l %d3,%d0
 6129 4208 4290      		lsl.l #3,%d0
 6130 420a 7002      		move.l %d0,%a0
 6131 420c 2480      		add.l %d3,%a0
 6132 420e 487A 0000 		add.l %a0,%a0
 6133 4212 487A 0000 		add.l %d3,%a0
 6134 4216 2044      		move.l %a3,40(%sp)
 6135 4218 4E90      		lea (listDynDefender:w,%pc),%a4
 6136 421a 4FEF 0020 		cmp.b #4,(%a0,%a4.l)
 6137 421e 2243      		jne .L367
 6138 4220 4E91      		lea (%a4,%a0.l),%a0
 6139 4222 2042      		tst.b 58(%a0)
 6140 4224 2140 0008 		jne .L367
 6141 4228 2012      		move.l (%a6),%d5
 6142 422a D080      		move.l %a4,%a6
 6143 422c D080      		sub.l %a1,%a1
 6144 422e 2796 0800 		moveq #-1,%d1
 6145 4232 4296      		move.l #999999,%d4
 6146 4234 41FA DC46 		lea (10,%a0),%a0
 6147 4238 4E90      	.L371:
 6148 423a 41FA D06A 		cmp.l %d5,%a1
 6149 423e 4E90      		jlt .L374
 6150 4240 41FA 0000 		move.l %d2,%d0
 6151 4244 2200      		add.l %d2,%d0
 6152 4246 4241      		add.l %d3,%d0
 6153 4248 4841      		lsl.l #3,%d0
 6154 424a E049      		move.l %d0,%a1
 6155 424c 1141 0010 		add.l %d3,%a1
 6156 4250 2200      		add.l %a1,%a1
 6157 4252 4241      		add.l %d3,%a1
 6158 4254 4841      		lea (%a4,%a1.l),%a1
 6159 4256 1141 0011 		move.l %d1,%d0
 6160 425a 2200      		add.l %d1,%d0
 6161 425c E089      		add.l %d0,%d0
 6162 425e 1141 0012 		add.l %d1,%d0
 6163 4262 1140 0013 		lsl.l #3,%d0
 6164 4266 41FA 0000 		add.l %d1,%d0
 6165 426a B090      		add.l %d0,%d0
 6166 426c 6E04      		add.l %d1,%d0
 6167 426e 7001      		add.l %a4,%d0
 6168 4270 2880      		move.l %d0,%d4
 6169               		clr.w %d4
 6170 4272 41FA 0000 		swap %d4
 6171 4276 5290      		lsr.w #8,%d4
 6172 4278 41FA 0000 		move.b %d4,79(%a1)
 6173 427c 5290      		move.l %d0,%d4
68K GAS  file.s 			page 119


 6174 427e 6000 FA9C 		clr.w %d4
 6175               		swap %d4
 6176               		move.b %d4,80(%a1)
 6177               		move.l %d0,%d4
 6178               		lsr.l #8,%d4
 6179               		move.b %d4,81(%a1)
 6180               		move.b %d0,82(%a1)
 6181 0000 48E7 0038 		move.w #10,%a0
 6182               		add.l %d0,%a0
 6183 0004 0839 0002 		moveq #0,%d0
 6183      FFFF FEE0 
 6183      67F6 
 6184 000e 11FC 0011 		move.b (%a0),%d0
 6184      FEE6 
 6185 0014 41FA 0000 		lsl.l #8,%d0
 6186 0018 4E90      		or.b 1(%a0),%d0
 6187 001a 4878 0001 		move.w %d0,%a0
 6188 001e 4878 0003 		lsr.l #8,%d0
 6189 0022 41FA 0000 		move.b %d0,59(%a1)
 6190 0026 4E90      		move.w %a0,%d0
 6191 0028 508F      		move.b %d0,60(%a1)
 6192 002a 45FA 0000 		move.l (gHooverDistance:w,%pc),%d4
 6193 002e 47FA 0000 		add.w #30,%d4
 6194 0032 49FA 0000 		move.w %d4,%d0
 6195               		lsr.w #8,%d0
 6196 0036 7005      		move.b %d0,61(%a1)
 6197 0038 B092      		move.b %d4,62(%a1)
 6198 003a 6608      		addq.l #1,%d1
 6199 003c 7000      		jeq .L367
 6200 003e 4CDF 1C00 		lea (10,%a1),%a6
 6201 0042 4E75      		moveq #0,%d0
 6202               		move.b (%a6),%d0
 6203 0044 4293      		lsl.l #8,%d0
 6204 0046 4E94      		or.b 11(%a1),%d0
 6205 0048 60EC      		move.w %d0,%a6
 6206               		sub.l %a0,%a6
 6207               		lea (12,%a1),%a0
 6208               		moveq #0,%d0
 6209               		move.b (%a0),%d0
 6210               		lsl.l #8,%d0
 6211               		or.b 13(%a1),%d0
 6212               		move.w %d0,%a0
 6213 0000 0000 0005 		sub.w %d4,%a0
 6214               		lea (16,%a1),%a1
 6215               		st (%a1)
 6216               		move.b #-3,1(%a1)
 6217               		pea -3.w
 6218               		pea 1(%a0)
 6219               		move.l 48(%sp),%a0
 6220 0000 0000 0000 		jsr (%a0)
 6221               		addq.l #8,%sp
 6222               		tst.l %d0
 6223               		jne .L375
 6224               		moveq #1,%d0
 6225               	.L375:
 6226 0004 0000 0000 		add.l %d2,%d2
 6227               		add.l %d3,%d2
68K GAS  file.s 			page 120


 6228               		lsl.l #3,%d2
 6229               		add.l %d3,%d2
 6230               		add.l %d2,%d2
 6231               		add.l %d2,%d3
 6232               		add.l %d3,%a4
 6233 0004 0000 0001 		moveq #14,%d2
 6234               		move.l %d0,-(%sp)
 6235               		pea 1(%a6)
 6236               		move.l 48(%sp),%a3
 6237               		jsr (%a3)
 6238               		addq.l #8,%sp
 6239 0008 0000 0001 		move.w %d0,%d1
 6240               		lsr.w #8,%d1
 6241               		lea (%a4,%d2.l),%a0
 6242               		move.b %d1,(%a0)
 6243               		move.b %d0,1(%a0)
 6244               		move.b #1,58(%a4)
 6245 000c 0000 0001 		addq.l #1,(%a2)
 6246               	.L367:
 6247               		movem.l (%sp)+,#23804
 6248               		addq.l #4,%sp
 6249               		rts
 6250               	.L374:
 6251 0010 0000 0001 		cmp.b #6,(%a6)
 6252               		jne .L372
 6253               		tst.b 58(%a6)
 6254               		jne .L372
 6255               		moveq #0,%d6
 6256               		move.b (%a0),%d6
 6257               		lsl.l #8,%d6
 6258 0008 0000 0000 		or.b 1(%a0),%d6
 6259               		ext.l %d6
 6260               		move.l %a1,%d0
 6261               		add.l %a1,%d0
 6262               		add.l %d0,%d0
 6263               		add.l %a1,%d0
 6264               		lsl.l #3,%d0
 6265 0014 FFFF FFFF 		add.l %a1,%d0
 6266               		add.l %d0,%d0
 6267               		add.l %a1,%d0
 6268               		lea 10(%a4,%d0.l),%a3
 6269               		moveq #0,%d0
 6270               		move.b (%a3),%d0
 6271 0018 0000 0000 		lsl.l #8,%d0
 6272 001c 0000 0019 		or.b 1(%a3),%d0
 6273 0020 0000 0032 		move.l %d6,%a3
 6274 0024 0000 004A 		sub.w %d0,%a3
 6275 0028 0000 0063 		move.l %a3,%d6
 6276 002c 0000 007C 		jge .L373
 6277 0030 0000 0094 		neg.l %d6
 6278 0034 0000 00AD 	.L373:
 6279 0038 0000 00C5 		cmp.l %d6,%d4
 6280 003c 0000 00DE 		jle .L372
 6281 0040 0000 00F6 		move.l %a1,%d1
 6282 0044 0000 010E 		move.l %d6,%d4
 6283 0048 0000 0126 	.L372:
 6284 004c 0000 013E 		addq.l #1,%a1
68K GAS  file.s 			page 121


 6285 0050 0000 0156 		lea (83,%a6),%a6
 6286 0054 0000 016E 		jra .L371
 6288 005c 0000 019D 		.section	.rodata.str1.1
 6289 0060 0000 01B4 	.LC6:
 6290 0064 0000 01CB 		.string	"G A M E   O V E R"
 6291 0068 0000 01E2 	.LC7:
 6292 006c 0000 01F9 		.string	"ATTACK WAVE"
 6293 0070 0000 020F 	.LC8:
 6294 0074 0000 0225 		.string	" COMPLETED"
 6295 0078 0000 023B 	.LC9:
 6296 007c 0000 0251 		.string	"doJoystick"
 6297 0080 0000 0267 	.LC10:
 6298 0084 0000 027C 		.string	"updateRadar"
 6299 0088 0000 0291 	.LC11:
 6300 008c 0000 02A6 		.string	"drawTerrain"
 6301 0090 0000 02BA 		.text
 6302 0094 0000 02CE 		.align	2
 6303 0098 0000 02E2 		.globl	iterate
 6305 00a0 0000 0308 	iterate:
 6306 00a4 0000 031B 		subq.l #8,%sp
 6307 00a8 0000 032D 		movem.l #16186,-(%sp)
 6308 00ac 0000 033F 		lea (processKeyboard:w,%pc),%a0
 6309 00b0 0000 0350 		jsr (%a0)
 6310 00b4 0000 0361 		move.b -288.w,%d0
 6311 00b8 0000 0372 		and.b #2,%d0
 6312 00bc 0000 0382 		lea (syncIsUp:w,%pc),%a0
 6313 00c0 0000 0391 		moveq #1,%d1
 6314 00c4 0000 03A1 		cmp.l (%a0),%d1
 6315 00c8 0000 03AF 		jne .L380
 6316 00cc 0000 03BD 		tst.b %d0
 6317 00d0 0000 03CB 		jne .L381
 6318 00d4 0000 03D8 		lea (syncCounter:w,%pc),%a1
 6319 00d8 0000 03E4 		addq.l #1,(%a1)
 6320 00dc 0000 03F0 		clr.l (%a0)
 6321 00e0 0000 03FB 	.L381:
 6322 00e4 0000 0405 		pea -1.w
 6323 00e8 0000 040F 		lea (Timer_load:w,%pc),%a0
 6324 00ec 0000 0419 		jsr (%a0)
 6325 00f0 0000 0422 		lea (Timer_run:w,%pc),%a0
 6326 00f4 0000 042A 		jsr (%a0)
 6327 00f8 0000 0432 		lea (processJoystick:w,%pc),%a0
 6328 00fc 0000 0439 		jsr (%a0)
 6329 0100 0000 043F 		lea (gGameState:w,%pc),%a4
 6330 0104 0000 0445 		move.l (%a4),%d0
 6331 0108 0000 044A 		addq.l #4,%sp
 6332 010c 0000 044F 		move.l %a4,%a3
 6333 0110 0000 0452 		moveq #3,%d1
 6334 0114 0000 0456 		cmp.l %d0,%d1
 6335 0118 0000 0458 		jne .L382
 6336 011c 0000 045A 		lea (gNoOfMournFrames:w,%pc),%a2
 6337 0120 0000 045B 		tst.l (%a2)
 6338 0124 0000 045B 		jlt .L383
 6339 0128 0000 045B 		lea (doMovements:w,%pc),%a0
 6340 012c 0000 045A 		jsr (%a0)
 6341 0130 0000 0458 		lea (doCollisionsShort:w,%pc),%a0
 6342 0134 0000 0456 		jsr (%a0)
 6343 0138 0000 0452 		lea (clearDynObj:w,%pc),%a0
68K GAS  file.s 			page 122


 6344 013c 0000 044F 		jsr (%a0)
 6345 0140 0000 044A 		lea (drawDynObj:w,%pc),%a0
 6346 0144 0000 0445 		jsr (%a0)
 6347 0148 0000 043F 		lea (gTick:w,%pc),%a0
 6348 014c 0000 0439 		addq.l #1,(%a0)
 6349 0150 0000 0432 		lea (gFrame:w,%pc),%a0
 6350 0154 0000 042A 		addq.l #1,(%a0)
 6351 0158 0000 0422 		subq.l #1,(%a2)
 6352 015c 0000 0419 	.L379:
 6353 0160 0000 040F 		movem.l (%sp)+,#23804
 6354 0164 0000 0405 		addq.l #8,%sp
 6355 0168 0000 03FB 		rts
 6356 016c 0000 03F0 	.L380:
 6357 0170 0000 03E4 		tst.b %d0
 6358 0174 0000 03D8 		jeq .L381
 6359 0178 0000 03CB 		moveq #1,%d2
 6360 017c 0000 03BD 		move.l %d2,(%a0)
 6361 0180 0000 03AF 		jra .L381
 6362 0184 0000 03A1 	.L383:
 6363 0188 0000 0391 		lea (gGameStats:w,%pc),%a2
 6364 018c 0000 0382 		tst.b (%a2)
 6365 0190 0000 0372 		jlt .L385
 6366 0194 0000 0361 	#APP
 6367 0198 0000 0350 	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6368 019c 0000 033F 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6369 01a0 0000 032D 	| 0 "" 2
 6370 01a4 0000 031B 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6371 01a8 0000 0308 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6372 01ac 0000 02F5 	| 0 "" 2
 6373 01b0 0000 02E2 	#NO_APP
 6374 01b4 0000 02CE 		move.b #6,-288.w
 6375 01b8 0000 02BA 	#APP
 6376 01bc 0000 02A6 	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6377 01c0 0000 0291 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6378 01c4 0000 027C 	| 0 "" 2
 6379 01c8 0000 0267 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6380 01cc 0000 0251 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6381 01d0 0000 023B 	| 0 "" 2
 6382 01d4 0000 0225 	#NO_APP
 6383 01d8 0000 020F 		move.b #6,-288.w
 6384 01dc 0000 01F9 		lea (initObj:w,%pc),%a0
 6385 01e0 0000 01E2 		jsr (%a0)
 6386 01e4 0000 01CB 		moveq #0,%d1
 6387 01e8 0000 01B4 		move.b (gGameStats+4:w,%pc),%d1
 6388 01ec 0000 019D 		lsl.w #8,%d1
 6389 01f0 0000 0185 		swap %d1
 6390 01f4 0000 016E 		clr.w %d1
 6391 01f8 0000 0156 		moveq #0,%d0
 6392 01fc 0000 013E 		move.b (gGameStats+5:w,%pc),%d0
 6393 0200 0000 0126 		swap %d0
 6394 0204 0000 010E 		clr.w %d0
 6395 0208 0000 00F6 		or.l %d0,%d1
 6396 020c 0000 00DE 		moveq #0,%d0
 6397 0210 0000 00C5 		move.b (gGameStats+6:w,%pc),%d0
 6398 0214 0000 00AD 		lsl.l #8,%d0
 6399 0218 0000 0094 		or.l %d1,%d0
 6400 021c 0000 007C 		moveq #0,%d1
68K GAS  file.s 			page 123


 6401 0220 0000 0063 		move.b (gGameStats+7:w,%pc),%d1
 6402 0224 0000 004A 		or.l %d0,%d1
 6403 0228 0000 0032 		move.l %d1,-(%sp)
 6404 022c 0000 0019 		moveq #0,%d1
 6405 0230 0000 0000 		move.b (%a2),%d1
 6406 0234 FFFF FFE7 		lsl.w #8,%d1
 6407 0238 FFFF FFCE 		swap %d1
 6408 023c FFFF FFB6 		clr.w %d1
 6409 0240 FFFF FF9D 		moveq #0,%d0
 6410 0244 FFFF FF84 		move.b (gGameStats+1:w,%pc),%d0
 6411 0248 FFFF FF6C 		swap %d0
 6412 024c FFFF FF53 		clr.w %d0
 6413 0250 FFFF FF3B 		or.l %d0,%d1
 6414 0254 FFFF FF22 		moveq #0,%d0
 6415 0258 FFFF FF0A 		move.b (gGameStats+2:w,%pc),%d0
 6416 025c FFFF FEF2 		lsl.l #8,%d0
 6417 0260 FFFF FEDA 		or.l %d1,%d0
 6418 0264 FFFF FEC2 		moveq #0,%d1
 6419 0268 FFFF FEAA 		move.b (gGameStats+3:w,%pc),%d1
 6420 026c FFFF FE92 		or.l %d0,%d1
 6421 0270 FFFF FE7B 		move.l %d1,-(%sp)
 6422 0274 FFFF FE63 		lea (initLevel:w,%pc),%a0
 6423 0278 FFFF FE4C 		jsr (%a0)
 6424 027c FFFF FE35 		lea (gXPosPlayer:w,%pc),%a0
 6425 0280 FFFF FE1E 		moveq #56,%d2
 6426 0284 FFFF FE07 		move.l %d2,(%a0)
 6427 0288 FFFF FDF1 		lea (gYPosPlayer:w,%pc),%a0
 6428 028c FFFF FDDB 		moveq #120,%d0
 6429 0290 FFFF FDC5 		move.l %d0,(%a0)
 6430 0294 FFFF FDAF 		lea (gDirection:w,%pc),%a0
 6431 0298 FFFF FD99 		clr.l (%a0)
 6432 029c FFFF FD84 		moveq #2,%d1
 6433 02a0 FFFF FD6F 		move.l %d1,(%a4)
 6434 02a4 FFFF FD5A 	.L399:
 6435 02a8 FFFF FD46 		addq.l #8,%sp
 6436 02ac FFFF FD32 		jra .L379
 6437 02b0 FFFF FD1E 	.L385:
 6438 02b4 FFFF FD0B 	#APP
 6439 02b8 FFFF FCF8 	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6440 02bc FFFF FCE5 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6441 02c0 FFFF FCD3 	| 0 "" 2
 6442 02c4 FFFF FCC1 	#NO_APP
 6443 02c8 FFFF FCB0 		move.b #66,-282.w
 6444 02cc FFFF FC9F 	#APP
 6445 02d0 FFFF FC8E 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6446 02d4 FFFF FC7E 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6447 02d8 FFFF FC6F 	| 0 "" 2
 6448 02dc FFFF FC5F 	#NO_APP
 6449 02e0 FFFF FC51 		move.b #4,-192.w
 6450 02e4 FFFF FC43 		lea (consoleArgs:w,%pc),%a2
 6451 02e8 FFFF FC35 		moveq #52,%d2
 6452 02ec FFFF FC28 		move.l %d2,(%a2)
 6453 02f0 FFFF FC1C 		move.l #128,4(%a2)
 6454 02f4 FFFF FC10 		clr.l 8(%a2)
 6455 02f8 FFFF FC05 		pea 2.w
 6456 02fc FFFF FBFB 		clr.l -(%sp)
 6457 0300 FFFF FBF1 		pea (.LC6:w,%pc)
68K GAS  file.s 			page 124


 6458 0304 FFFF FBE7 		lea (DebugPrint:w,%pc),%a4
 6459 0308 FFFF FBDE 		jsr (%a4)
 6460 030c FFFF FBD6 		move.l %d2,(%a2)
 6461 0310 FFFF FBCE 		move.l #128,4(%a2)
 6462 0314 FFFF FBC7 		clr.l 8(%a2)
 6463 0318 FFFF FBC1 		pea 2.w
 6464 031c FFFF FBBB 		clr.l -(%sp)
 6465 0320 FFFF FBB6 		pea (.LC6:w,%pc)
 6466 0324 FFFF FBB1 		jsr (%a4)
 6467 0328 FFFF FBAE 		lea (24,%sp),%sp
 6468 032c FFFF FBAA 		moveq #100,%d0
 6469 0330 FFFF FBA8 		clr.w %d1
 6470 0334 FFFF FBA6 	.L386:
 6471 0338 FFFF FBA5 	#APP
 6472 033c FFFF FBA5 	| 728 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6473 0340 FFFF FBA5 		1:addi #1, %d1
 6474 0344 FFFF FBA6 		btst.b #1, 0xFFFFFEE0
 6475 0348 FFFF FBA8 		bne.s 1b
 6476 034c FFFF FBAA 		2:addi #1, %d1
 6477 0350 FFFF FBAE 		btst.b #1, 0xFFFFFEE0
 6478 0354 FFFF FBB1 		beq.s 2b
 6479 0358 FFFF FBB6 		3:addi #1, %d1
 6480 035c FFFF FBBB 		btst.b #1, 0xFFFFFEE0
 6481 0360 FFFF FBC1 		bne.s 3b
 6482 0364 FFFF FBC7 		movel %d1, 44(%sp)
 6483 0368 FFFF FBCE 		
 6484 036c FFFF FBD6 	| 0 "" 2
 6485 0370 FFFF FBDE 	#NO_APP
 6486 0374 FFFF FBE7 		subq.l #1,%d0
 6487 0378 FFFF FBF1 		jne .L386
 6488 037c FFFF FBFB 	#APP
 6489 0380 FFFF FC05 	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6490 0384 FFFF FC10 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6491 0388 FFFF FC1C 	| 0 "" 2
 6492 038c FFFF FC28 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6493 0390 FFFF FC35 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6494 0394 FFFF FC43 	| 0 "" 2
 6495 0398 FFFF FC51 	#NO_APP
 6496 039c FFFF FC5F 		move.b #6,-288.w
 6497 03a0 FFFF FC6F 	#APP
 6498 03a4 FFFF FC7E 	| 227 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6499 03a8 FFFF FC8E 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6500 03ac FFFF FC9F 	| 0 "" 2
 6501 03b0 FFFF FCB0 	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6502 03b4 FFFF FCC1 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6503 03b8 FFFF FCD3 	| 0 "" 2
 6504 03bc FFFF FCE5 	#NO_APP
 6505 03c0 FFFF FCF8 		move.b #6,-288.w
 6506 03c4 FFFF FD0B 	#APP
 6507 03c8 FFFF FD1E 	| 434 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6508 03cc FFFF FD32 		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6509 03d0 FFFF FD46 	| 0 "" 2
 6510 03d4 FFFF FD5A 	#NO_APP
 6511 03d8 FFFF FD6F 		move.b #1,-192.w
 6512 03dc FFFF FD84 		moveq #5,%d0
 6513 03e0 FFFF FD99 		move.l %d0,(%a3)
 6514 03e4 FFFF FDAF 		jra .L379
68K GAS  file.s 			page 125


 6515 03e8 FFFF FDC5 	.L382:
 6516 03ec FFFF FDDB 		lea (NKClib_page:w,%pc),%a0
 6517 03f0 FFFF FDF1 		move.l %a0,%d5
 6518 03f4 FFFF FE07 		subq.l #1,%d0
 6519 03f8 FFFF FE1E 		jne .L387
 6520 03fc FFFF FE35 		move.b (%a0),%d1
 6521 0400 FFFF FE4C 		seq %d0
 6522 0404 FFFF FE63 		neg.b %d0
 6523 0408 FFFF FE7B 		and.l #255,%d1
 6524 040c FFFF FE92 		lea (listDynDefender:w,%pc),%a0
 6525 0410 FFFF FEAA 		lea 6(%a0,%d1.l),%a0
 6526 0414 FFFF FEC2 		sub.l %a1,%a1
 6527               		and.l #255,%d0
 6528               	.L388:
 6529               		clr.b 2(%a0)
 6530               		move.b #1,(%a0)
 6531               		move.l %a0,%a2
 6532               		sub.l %d1,%a2
 6533 0418 0000 0000 		move.b #1,(%a2,%d0.l)
 6534               		addq.l #1,%a1
 6535               		lea (83,%a0),%a0
 6536               		cmp.w #150,%a1
 6537               		jne .L388
 6538               		lea (clearDynObj:w,%pc),%a2
 6539 041c 0000 0000 		jsr (%a2)
 6540               		jsr (%a2)
 6541               	#APP
 6542               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6543               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6544               	| 0 "" 2
 6545 0420 0000 0000 	#NO_APP
 6546               		move.b #0,-288.w
 6547               	#APP
 6548               	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6549               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6550               	| 0 "" 2
 6551 0424 FA        	#NO_APP
 6552 0425 F8        		move.b #66,-282.w
 6553 0426 FC        		moveq #0,%d1
 6554 0427 FC        		move.b (gGameStats+4:w,%pc),%d1
 6555 0428 FE        		lsl.w #8,%d1
 6556 0429 FA        		swap %d1
 6557 042a 00        		clr.w %d1
 6558 042b 0000 00   		moveq #0,%d0
 6559               		move.b (gGameStats+5:w,%pc),%d0
 6560               		swap %d0
 6561               		clr.w %d0
 6562               		or.l %d0,%d1
 6563 042e 81        		moveq #0,%d0
 6564 042f 03        		move.b (gGameStats+6:w,%pc),%d0
 6565 0430 D2        		lsl.l #8,%d0
 6566 0431 D2        		or.l %d1,%d0
 6567 0432 02        		moveq #0,%d1
 6568 0433 A8        		move.b (gGameStats+7:w,%pc),%d1
 6569 0434 AD        		lea (consoleArgs:w,%pc),%a2
 6570 0435 A8        		moveq #110,%d2
 6571 0436 AD        		move.l %d2,(%a2)
68K GAS  file.s 			page 126


 6572 0437 A8        		move.l #135,4(%a2)
 6573 0438 AD        		clr.l 8(%a2)
 6574 0439 A8        		clr.l -(%sp)
 6575 043a AD        		or.l %d0,%d1
 6576 043b A8        		move.l %d1,-(%sp)
 6577 043c AE        		pea (.LC7:w,%pc)
 6578 043d AF        		lea (DebugPrint:w,%pc),%a4
 6579 043e AE        		jsr (%a4)
 6580 043f AF        		move.l %d2,(%a2)
 6581 0440 AE        		moveq #100,%d0
 6582 0441 AF        		move.l %d0,4(%a2)
 6583 0442 AE        		clr.l 8(%a2)
 6584 0443 AF        		pea 2.w
 6585 0444 AE        		clr.l -(%sp)
 6586 0445 AB        		pea (.LC8:w,%pc)
 6587 0446 AE        		jsr (%a4)
 6588 0447 AB        		lea (24,%sp),%sp
 6589 0448 AE        		moveq #75,%d0
 6590 0449 AB        		clr.w %d1
 6591 044a AE        	.L389:
 6592 044b AB        	#APP
 6593 044c AE        	| 728 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6594 044d A8        		1:addi #1, %d1
 6595 044e A9        		btst.b #1, 0xFFFFFEE0
 6596 044f A8        		bne.s 1b
 6597 0450 A9        		2:addi #1, %d1
 6598 0451 A8        		btst.b #1, 0xFFFFFEE0
 6599 0452 A9        		beq.s 2b
 6600 0453 A8        		3:addi #1, %d1
 6601 0454 80        		btst.b #1, 0xFFFFFEE0
 6602 0455 00        		bne.s 3b
 6603 0456 0000 0000 		movel %d1, 44(%sp)
 6603      0000 0000 
 6603      0000 0000 
 6603      0000 0000 
 6603      0000 0000 
 6604               		
 6605               	| 0 "" 2
 6606               	#NO_APP
 6607               		subq.l #1,%d0
 6608 046a 81        		jne .L389
 6609 046b 03        	#APP
 6610 046c D4        	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6611 046d FE        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6612 046e FE        	| 0 "" 2
 6613 046f 02        	#NO_APP
 6614 0470 FA        		move.b #1,-288.w
 6615 0471 FA        		moveq #100,%d0
 6616 0472 F8        	.L390:
 6617 0473 F8        	#APP
 6618 0474 F8        	| 233 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6619 0475 F8        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6620 0476 A8        	| 0 "" 2
 6621 0477 FC        	#NO_APP
 6622 0478 FC        		move.b #0,-270.w
 6623 0479 AE        	#APP
 6624 047a FE        	| 235 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
68K GAS  file.s 			page 127


 6625 047b FE        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6626 047c FE        	| 0 "" 2
 6627 047d FE        	#NO_APP
 6628 047e 80        		move.b #0,-272.w
 6629 047f 00        	#APP
 6630 0480 0000 0000 	| 237 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6630      0000 0000 
 6630      0000 0000 
 6630      0000 0000 
 6630      0000 0000 
 6631               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6632               	| 0 "" 2
 6633               	#NO_APP
 6634               		move.b %d0,-266.w
 6635 04a6 81        	#APP
 6636 04a7 02        	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6637 04a8 FA        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6638 04a9 FA        	| 0 "" 2
 6639 04aa F8        	#NO_APP
 6640 04ab F8        		move.b #-1,-278.w
 6641 04ac F8        	#APP
 6642 04ad F8        	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6643 04ae FC        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6644 04af FC        	| 0 "" 2
 6645 04b0 FE        	#NO_APP
 6646 04b1 FE        		move.b #16,-288.w
 6647 04b2 FE        	#APP
 6648 04b3 FE        	| 476 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6649 04b4 FC        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6650 04b5 FC        	| 0 "" 2
 6651 04b6 F8        	#NO_APP
 6652 04b7 F8        		move.b #-1,-278.w
 6653 04b8 F8        	#APP
 6654 04b9 F8        	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6655 04ba FA        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6656 04bb FA        	| 0 "" 2
 6657 04bc FE        	#NO_APP
 6658 04bd FE        		move.b #16,-288.w
 6659 04be FE        		addq.b #1,%d0
 6660 04bf FE        		cmp.b #-89,%d0
 6661 04c0 FA        		jne .L390
 6662 04c1 FA        	#APP
 6663 04c2 FE        	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6664 04c3 FE        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6665 04c4 FE        	| 0 "" 2
 6666 04c5 FE        	#NO_APP
 6667 04c6 FC        		move.b #0,-288.w
 6668 04c7 FC        	#APP
 6669 04c8 F8        	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6670 04c9 F8        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6671 04ca F8        	| 0 "" 2
 6672 04cb F8        	#NO_APP
 6673 04cc FC        		move.b #17,-282.w
 6674 04cd FC        		lea (gGameStats:w,%pc),%a2
 6675 04ce FE        		moveq #0,%d2
 6676 04cf FE        		move.b (gGameStats+4:w,%pc),%d2
 6677 04d0 FE        		lsl.w #8,%d2
68K GAS  file.s 			page 128


 6678 04d1 FE        		swap %d2
 6679 04d2 FA        		clr.w %d2
 6680 04d3 FA        		moveq #0,%d0
 6681 04d4 80        		move.b (gGameStats+5:w,%pc),%d0
 6682 04d5 00        		swap %d0
 6683 04d6 0000 0000 		clr.w %d0
 6683      0000 0000 
 6683      0000 0000 
 6684               		or.l %d2,%d0
 6685               		moveq #0,%d2
 6686               		move.b (gGameStats+6:w,%pc),%d2
 6687               		lsl.l #8,%d2
 6688 04e2 FC        		or.l %d2,%d0
 6689 04e3 A8        		moveq #0,%d2
 6690 04e4 FA        		move.b (gGameStats+7:w,%pc),%d2
 6691 04e5 FA        		or.l %d0,%d2
 6692 04e6 F8        		addq.l #1,%d2
 6693 04e7 A8        		move.l %d2,%d0
 6694 04e8 AC        		clr.w %d0
 6695 04e9 D0        		swap %d0
 6696 04ea AF        		lsr.w #8,%d0
 6697 04eb AE        		move.b %d0,4(%a2)
 6698 04ec F8        		move.l %d2,%d0
 6699 04ed AF        		clr.w %d0
 6700 04ee FE        		swap %d0
 6701 04ef D6        		move.b %d0,5(%a2)
 6702 04f0 AC        		move.l %d2,%d0
 6703 04f1 F8        		lsr.l #8,%d0
 6704 04f2 AF        		move.b %d0,6(%a2)
 6705 04f3 AE        		move.b %d2,7(%a2)
 6706 04f4 A8        		move.b #1,20(%a2)
 6707 04f5 AD        		lea (initObj:w,%pc),%a0
 6708 04f6 A8        		jsr (%a0)
 6709 04f7 AD        		move.l %d2,-(%sp)
 6710 04f8 A8        		moveq #0,%d1
 6711 04f9 03        		move.b (%a2),%d1
 6712 04fa FE        		lsl.w #8,%d1
 6713 04fb FE        		swap %d1
 6714 04fc FE        		clr.w %d1
 6715 04fd FE        		moveq #0,%d0
 6716 04fe D6        		move.b (gGameStats+1:w,%pc),%d0
 6717 04ff 02        		swap %d0
 6718 0500 AE        		clr.w %d0
 6719 0501 A8        		or.l %d0,%d1
 6720 0502 A9        		moveq #0,%d0
 6721 0503 A8        		move.b (gGameStats+2:w,%pc),%d0
 6722 0504 A9        		lsl.l #8,%d0
 6723 0505 A8        		or.l %d1,%d0
 6724 0506 A9        		moveq #0,%d1
 6725 0507 FE        		move.b (gGameStats+3:w,%pc),%d1
 6726 0508 AE        		or.l %d0,%d1
 6727 0509 AB        		move.l %d1,-(%sp)
 6728 050a F8        		lea (initLevel:w,%pc),%a0
 6729 050b D0        		jsr (%a0)
 6730 050c A9        		lea (gXPosPlayer:w,%pc),%a0
 6731 050d D2        		moveq #56,%d1
 6732 050e FE        		move.l %d1,(%a0)
68K GAS  file.s 			page 129


 6733 050f AE        		lea (gYPosPlayer:w,%pc),%a0
 6734 0510 D4        		moveq #120,%d2
 6735 0511 FE        		move.l %d2,(%a0)
 6736 0512 A9        		lea (gDirection:w,%pc),%a0
 6737 0513 A8        		clr.l (%a0)
 6738 0514 00        		moveq #2,%d0
 6739 0515 0000 0000 		move.l %d0,(%a3)
 6739      0000 0000 
 6739      00
 6740               		jra .L399
 6741               	.L387:
 6742               		lea (benchmark_i:w,%pc),%a2
 6743               		clr.l (%a2)
 6744 051e FA        		pea (.LC9:w,%pc)
 6745 051f AA        		pea (benchmark_txt:w,%pc)
 6746 0520 AE        		lea (strcpy:w,%pc),%a0
 6747 0521 FC        		move.l %a0,%d4
 6748 0522 FC        		jsr (%a0)
 6749 0523 D4        		lea (Timer_lap:w,%pc),%a1
 6750 0524 A8        		move.l %a1,%d3
 6751 0525 FA        		jsr (%a1)
 6752 0526 A8        		lea (benchmark_us:w,%pc),%a0
 6753 0527 AD        		move.l %a0,%d2
 6754 0528 A8        		move.l %d0,(%a0)
 6755 0529 AD        		lea (benchmark_count:w,%pc),%a3
 6756 052a A8        		move.l (%a2),%d0
 6757 052b AD        		add.l %d0,%d0
 6758 052c A8        		add.l %d0,%d0
 6759 052d 03        		lea (count:w,%pc),%a6
 6760 052e FE        		move.l (%a6),(%a3,%d0.l)
 6761 052f FE        		clr.l (%a6)
 6762 0530 FE        		lea (doMovements:w,%pc),%a0
 6763 0531 FE        		jsr (%a0)
 6764 0532 D6        		lea (doCollisions:w,%pc),%a0
 6765 0533 02        		jsr (%a0)
 6766 0534 AE        		lea (updateRadar:w,%pc),%a0
 6767 0535 D0        		jsr (%a0)
 6768 0536 AA        		moveq #1,%d0
 6769 0537 A8        		move.l %d0,(%a2)
 6770 0538 A9        		pea (.LC10:w,%pc)
 6771 0539 A8        		pea (benchmark_txt+25:w,%pc)
 6772 053a AB        		move.l %d4,%a0
 6773 053b D0        		jsr (%a0)
 6774 053c AA        		move.l %d3,%a1
 6775 053d FE        		jsr (%a1)
 6776 053e AB        		move.l %d2,%a0
 6777 053f D0        		move.l %d0,4(%a0)
 6778 0540 AB        		move.l (%a2),%d0
 6779 0541 A8        		add.l %d0,%d0
 6780 0542 AA        		add.l %d0,%d0
 6781 0543 D0        		clr.l (%a3,%d0.l)
 6782 0544 AB        		lea (gTerrainIsDirty:w,%pc),%a1
 6783 0545 F8        		move.l %a1,%d6
 6784 0546 D0        		moveq #1,%d0
 6785 0547 AF        		move.l %d0,(%a1)
 6786 0548 D0        	#APP
 6787 0549 AC        	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
68K GAS  file.s 			page 130


 6788 054a A8        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6789 054b AF        	| 0 "" 2
 6790 054c D0        	#NO_APP
 6791 054d AF        		move.b #1,-288.w
 6792 054e FE        		lea (gXPosWorldPrev:w,%pc),%a0
 6793 054f AD        		move.l %d5,%a1
 6794 0550 A8        		moveq #0,%d0
 6795 0551 00        		move.b (%a1),%d0
 6796 0552 0000 0000 		add.l %d0,%d0
 6796      0000 0000 
 6797               		add.l %d0,%d0
 6798               		move.l %a0,%d7
 6799               		move.l %d0,%a0
 6800               		move.l (%a0,%d7.l),-(%sp)
 6801               		lea (drawTerrain:w,%pc),%a1
 6802 000c 0000      		move.l %a1,60(%sp)
 6803               		jsr (%a1)
 6804               	#APP
 6805               	| 177 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6806               		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6807               	| 0 "" 2
 6808 055a 00        	#NO_APP
 6809 055b FF        		move.b #0,-288.w
 6810               		lea (gXPosWorld:w,%pc),%a0
 6811               		move.l (%a0),-(%sp)
 6812               		move.l 64(%sp),%a1
 6813               		move.l %a0,64(%sp)
 6814 055c F8        		jsr (%a1)
 6815 055d 00        		move.l %d5,%a1
 6816               		moveq #0,%d0
 6817               		move.b (%a1),%d0
 6818               		add.l %d0,%d0
 6819               		add.l %d0,%d0
 6820 055e A8        		move.l 64(%sp),%a0
 6821 055f 00        		move.l %d0,%a1
 6822 0560 0000      		move.l (%a0),(%a1,%d7.l)
 6823               		move.l %d6,%a0
 6824               		clr.l (%a0)
 6825               		moveq #2,%d0
 6826               		move.l %d0,(%a2)
 6827 0562 F8        		pea (.LC11:w,%pc)
 6828 0563 F8        		pea (benchmark_txt+50:w,%pc)
 6829 0564 F8        		move.l %d4,%a0
 6830 0565 FB        		jsr (%a0)
 6831 0566 00        		lea (32,%sp),%sp
 6832 0567 0000 00   		move.l %d3,%a1
 6833               		jsr (%a1)
 6834               		move.l %d2,%a0
 6835               		move.l %d0,8(%a0)
 6836               		move.l (%a2),%d0
 6837 056a FE        		add.l %d0,%d0
 6838 056b FE        		add.l %d0,%d0
 6839 056c FE        		move.l (%a6),(%a3,%d0.l)
 6840 056d F9        		clr.l (%a6)
 6841 056e 00        		lea (clearDynObj:w,%pc),%a0
 6842 056f 0000 00   		jsr (%a0)
 6843               		lea (getNoOfEnemies:w,%pc),%a0
68K GAS  file.s 			page 131


 6844               		jsr (%a0)
 6845               		lea (gGameStats:w,%pc),%a0
 6846               		move.l %d0,%d1
 6847 0572 F8        		clr.w %d1
 6848 0573 F8        		swap %d1
 6849 0574 F8        		lsr.w #8,%d1
 6850 0575 F8        		move.b %d1,16(%a0)
 6851 0576 F8        		move.l %d0,%d1
 6852 0577 AB        		clr.w %d1
 6853 0578 A9        		swap %d1
 6854 0579 AE        		move.b %d1,17(%a0)
 6855 057a AA        		move.l %d0,%d1
 6856 057b AE        		lsr.l #8,%d1
 6857 057c D4        		move.b %d1,18(%a0)
 6858 057d AE        		move.b %d0,19(%a0)
 6859 057e FA        		lea (gNoOfMonstersForLevelChange:w,%pc),%a0
 6860 057f AE        		cmp.l (%a0),%d0
 6861 0580 FC        		jgt .L391
 6862 0581 AE        		moveq #1,%d0
 6863 0582 FA        		move.l %d0,(%a4)
 6864 0583 AE        	.L391:
 6865 0584 FC        		lea (gTick:w,%pc),%a0
 6866 0585 AE        		addq.l #1,(%a0)
 6867 0586 D2        		lea (gFrame:w,%pc),%a0
 6868 0587 AE        		addq.l #1,(%a0)
 6869 0588 D4        		jra .L379
 6871 058a AA        		.section	.text.startup,"ax",@progbits
 6872 058b AE        		.align	2
 6873 058c AC        		.globl	main
 6875 058e FE        	main:
 6876 058f D6        		movem.l #56,-(%sp)
 6877 0590 AF        	#APP
 6878 0591 AB        	| 222 "C:\src\NKC-SMEDLIBS-master\NKC_GDP64.h" 1
 6879 0592 AF        		dc.w 0x0839, 0x0002, 0xFFFF, 0xFEE0, 0x67F6
 6880 0593 AB        	| 0 "" 2
 6881 0594 AE        	#NO_APP
 6882 0595 AF        		move.b #17,-282.w
 6883 0596 AE        		lea (prep:w,%pc),%a0
 6884 0597 AB        		jsr (%a0)
 6885 0598 AE        		pea 1.w
 6886 0599 AB        		pea 3.w
 6887 059a AE        		lea (initLevel:w,%pc),%a0
 6888 059b 03        		jsr (%a0)
 6889 059c F8        		addq.l #8,%sp
 6890 059d F8        		lea (gGameState:w,%pc),%a2
 6891 059e 02        		lea (count:w,%pc),%a3
 6892 059f F8        		lea (iterate:w,%pc),%a4
 6893 05a0 F8        	.L401:
 6894 05a1 F8        		moveq #5,%d0
 6895 05a2 00        		cmp.l (%a2),%d0
 6896 05a3 0000 0000 		jne .L402
 6896      0000 0000 
 6896      0000 0000 
 6896      0000 0000 
 6896      0000 0000 
 6897               		moveq #0,%d0
 6898               		movem.l (%sp)+,#7168
68K GAS  file.s 			page 132


 6899               		rts
 6900               	.L402:
 6901 05c2 FE        		clr.l (%a3)
 6902 05c3 FE        		jsr (%a4)
 6903 05c4 FE        		jra .L401
 6905 05c6 D6        		.globl	dauerfeuerprevent
 6906 05c7 A9        		.data
 6907 05c8 AB        		.align	2
 6910 05cb A9        	dauerfeuerprevent:
 6911 05cc D4        		.long	5
 6912 05cd A8        		.globl	withFire
 6913 05ce FA        		.section	.bss
 6914 05cf A8        		.align	2
 6917 05d2 FA        	withFire:
 6918 05d3 A8        		.zero	4
 6919 05d4 FC        		.globl	joystickRamp
 6920 05d5 A8        		.align	2
 6923 05d8 D4        	joystickRamp:
 6924 05d9 A8        		.zero	4
 6925 05da AA        		.globl	joystickFireAllowed
 6926 05db A8        		.data
 6927 05dc AC        		.align	2
 6930 05df D0        	joystickFireAllowed:
 6931 05e0 03        		.long	1
 6932 05e1 A8        		.globl	maxJoystickAccel
 6933 05e2 02        		.align	2
 6936 05e5 A8        	maxJoystickAccel:
 6937 05e6 02        		.long	1
 6938 05e7 D0        		.globl	minJoystickAccel
 6939 05e8 AD        		.align	2
 6942 05eb 02        	minJoystickAccel:
 6943 05ec A8        		.long	1
 6944 05ed 03        		.globl	joystickAccelInc
 6945 05ee A8        		.align	2
 6948 05f1 D6        	joystickAccelInc:
 6949 05f2 03        		.long	1
 6950 05f3 AE        		.globl	joystickAccel
 6951 05f4 02        		.section	.bss
 6952 05f5 AE        		.align	2
 6955 05f8 02        	joystickAccel:
 6956 05f9 FE        		.zero	4
 6957 05fa FE        		.globl	gLastTickFired
 6958 05fb FE        		.data
 6959 05fc AE        		.align	2
 6962               	gLastTickFired:
 6963               		.long	-1
 6964               		.globl	sine_table
 6965               		.align	2
 6968 0614 32        	sine_table:
 6969 0615 33        		.long	0
 6970 0616 34        		.long	25
 6971 0617 35        		.long	50
 6972 0618 36        		.long	74
 6973 0619 37        		.long	99
 6974 061a 38        		.long	124
 6975 061b 39        		.long	148
 6976 061c 40        		.long	173
68K GAS  file.s 			page 133


 6977 061d 00        		.long	197
 6978 061e 0000 0000 		.long	222
 6978      0000 0000 
 6978      0000 
 6979               		.long	246
 6980               		.long	270
 6981               		.long	294
 6982               		.long	318
 6983 0628 30        		.long	342
 6984 0629 00        		.long	366
 6985 062a 31        		.long	389
 6986 062b 00        		.long	413
 6987 062c 32        		.long	436
 6988 062d 00        		.long	459
 6989 062e 33        		.long	482
 6990 062f 00        		.long	505
 6991 0630 34        		.long	527
 6992 0631 00        		.long	549
 6993 0632 35        		.long	571
 6994 0633 00        		.long	593
 6995 0634 36        		.long	615
 6996 0635 00        		.long	636
 6997 0636 37        		.long	657
 6998 0637 00        		.long	678
 6999 0638 38        		.long	698
 7000 0639 00        		.long	718
 7001 063a 39        		.long	738
 7002 063b 00        		.long	757
 7003 063c 40        		.long	776
 7004 063d 00        		.long	795
 7005               		.long	813
 7006               		.long	831
 7007               		.long	848
 7008               		.long	865
 7009 063e 0A        		.long	882
 7010 063f 0A        		.long	898
 7011 0640 0A        		.long	913
 7012 0641 0A        		.long	929
 7013 0642 0A        		.long	943
 7014 0643 00        		.long	957
 7015               		.long	971
 7016               		.long	984
 7017               		.long	996
 7018               		.long	1008
 7019 0644 30        		.long	1019
 7020 0645 30        		.long	1029
 7021 0646 30        		.long	1039
 7022 0647 30        		.long	1049
 7023 0648 30        		.long	1058
 7024 0649 00        		.long	1066
 7025               		.long	1074
 7026               		.long	1081
 7027               		.long	1087
 7028               		.long	1093
 7029 064a 30        		.long	1098
 7030 064b 30        		.long	1103
 7031 064c 30        		.long	1106
68K GAS  file.s 			page 134


 7032 064d 30        		.long	1110
 7033 064e 30        		.long	1112
 7034 064f 00        		.long	1114
 7035               		.long	1115
 7036               		.long	1115
 7037               		.long	1115
 7038               		.long	1114
 7039               		.long	1112
 7040 0650 0000 0001 		.long	1110
 7041               		.long	1106
 7042               		.long	1103
 7043               		.long	1098
 7044               		.long	1093
 7045               		.long	1087
 7046 0654 0000 0014 		.long	1081
 7047               		.long	1074
 7048               		.long	1066
 7049               		.long	1058
 7050               		.long	1049
 7051               		.long	1039
 7052 0658 0000 00AA 		.long	1029
 7053               		.long	1019
 7054               		.long	1008
 7055               		.long	996
 7056               		.long	984
 7057               		.long	971
 7058 065c 0000 00EB 		.long	957
 7059               		.long	943
 7060               		.long	929
 7061               		.long	913
 7062               		.long	898
 7063               		.long	882
 7064 0660 0000 00AA 		.long	865
 7065               		.long	848
 7066               		.long	831
 7067               		.long	813
 7068               		.long	795
 7069               		.long	776
 7070 0664 0032      		.long	757
 7071               		.long	738
 7072               		.long	718
 7073               		.long	698
 7074               		.long	678
 7075               		.long	657
 7076 0666 0000 2EE0 		.long	636
 7077               		.long	615
 7078               		.long	593
 7079               		.long	571
 7080               		.long	549
 7081               		.long	527
 7082 066a 0000 1F40 		.long	505
 7083               		.long	482
 7084               		.long	459
 7085               		.long	436
 7086               		.long	413
 7087               		.long	389
 7088 066e 0000 2710 		.long	366
68K GAS  file.s 			page 135


 7089 0672 0000 2710 		.long	342
 7090               		.long	318
 7091               		.long	294
 7092               		.long	270
 7093               		.long	246
 7094               		.long	222
 7095 0676 0000 2710 		.long	197
 7096               		.long	173
 7097               		.long	148
 7098               		.long	124
 7099               		.long	99
 7100               		.long	74
 7101 067a 0000 0FA0 		.long	50
 7102               		.long	25
 7103               		.long	0
 7104               		.long	-25
 7105               		.long	-50
 7106               		.long	-74
 7107               		.long	-99
 7108               		.long	-124
 7109 067e 0000 0014 		.long	-148
 7110               		.long	-173
 7111               		.long	-197
 7112               		.long	-222
 7113               		.long	-246
 7114               		.long	-270
 7115 0682 0000 0002 		.long	-294
 7116               		.long	-318
 7117               		.long	-342
 7118               		.long	-366
 7119               		.long	-389
 7120               		.long	-413
 7121 0686 0000 0064 		.long	-436
 7122               		.long	-459
 7123               		.long	-482
 7124               		.long	-505
 7125               		.long	-527
 7126               		.long	-549
 7127               		.long	-571
 7128 000e 0000 0000 		.long	-593
 7129               		.long	-615
 7130               		.long	-636
 7131               		.long	-657
 7132               		.long	-678
 7133               		.long	-698
 7134               		.long	-718
 7135 068a 0000 0001 		.long	-738
 7136               		.long	-757
 7137               		.long	-776
 7138               		.long	-795
 7139               		.long	-813
 7140               		.long	-831
 7141               		.long	-848
 7142 0012 0000 0000 		.long	-865
 7143               		.long	-882
 7144               		.long	-898
 7145               		.long	-913
68K GAS  file.s 			page 136


 7146               		.long	-929
 7147               		.long	-943
 7148               		.long	-957
 7149 068e 0000 0050 		.long	-971
 7150               		.long	-984
 7151               		.long	-996
 7152               		.long	-1008
 7153               		.long	-1019
 7154               		.long	-1029
 7155 0692 0000 008C 		.long	-1039
 7156               		.long	-1049
 7157               		.long	-1058
 7158               		.long	-1066
 7159               		.long	-1074
 7160               		.long	-1081
 7161 0696 0000 0001 		.long	-1087
 7162               		.long	-1093
 7163               		.long	-1098
 7164               		.long	-1103
 7165               		.long	-1106
 7166               		.long	-1110
 7167 069a 0000 000A 		.long	-1112
 7168               		.long	-1114
 7169               		.long	-1115
 7170               		.long	-1115
 7171               		.long	-1115
 7172               		.long	-1114
 7173               		.long	-1112
 7174 0016 0000 0000 		.long	-1110
 7175               		.long	-1106
 7176               		.long	-1103
 7177               		.long	-1098
 7178               		.long	-1093
 7179               		.long	-1087
 7180 001a 0000 0000 		.long	-1081
 7181               		.long	-1074
 7182               		.long	-1066
 7183               		.long	-1058
 7184               		.long	-1049
 7185               		.long	-1039
 7186 001e 0000 0000 		.long	-1029
 7187               		.long	-1019
 7188               		.long	-1008
 7189               		.long	-996
 7190               		.long	-984
 7191               		.long	-971
 7192               		.long	-957
 7193 069e 0000 0001 		.long	-943
 7194               		.long	-929
 7195               		.long	-913
 7196               		.long	-898
 7197               		.long	-882
 7198               		.long	-865
 7199               		.long	-848
 7200 0022 0000 0000 		.long	-831
 7201               		.long	-813
 7202               		.long	-795
68K GAS  file.s 			page 137


 7203               		.long	-776
 7204               		.long	-757
 7205               		.long	-738
 7206               		.long	-718
 7207 06a2 FFFF FFFF 		.long	-698
 7208               		.long	-678
 7209               		.long	-657
 7210               		.long	-636
 7211               		.long	-615
 7212               		.long	-593
 7213 06a6 0000 0001 		.long	-571
 7214               		.long	-549
 7215               		.long	-527
 7216               		.long	-505
 7217               		.long	-482
 7218               		.long	-459
 7219 06aa 0000 0032 		.long	-436
 7220               		.long	-413
 7221               		.long	-389
 7222               		.long	-366
 7223               		.long	-342
 7224               		.long	-318
 7225 06ae 0000 0002 		.globl	gPlayerThrustLeft
 7226               		.section	.data,"aw"
 7227               		.align	2
 7230               	gPlayerThrustLeft:
 7231 06b2 0000 0005 		.zero	4
 7232               		.globl	gPlayerThrustRight
 7233               		.align	2
 7236               	gPlayerThrustRight:
 7237 06b6 0000 000A 		.zero	4
 7238               		.globl	gPlayer
 7239               		.align	2
 7242               	gPlayer:
 7243 06ba 0000 001E 		.zero	4
 7244               		.globl	SPRITE_PEOPLE
 7245               		.data
 7248               	SPRITE_PEOPLE:
 7249 06be 0000 0001 		.byte	-6
 7250               		.byte	-8
 7251               		.byte	-4
 7252               		.byte	-4
 7253               		.byte	-2
 7254               		.byte	-6
 7255               		.byte	0
 7256 0026 0000 0000 		.zero	3
 7257               		.globl	SPRITE_ENEMYSHIP_2
 7260               	SPRITE_ENEMYSHIP_2:
 7261               		.byte	-127
 7262               		.byte	3
 7263 06c2 0000 03E8 		.byte	-46
 7264               		.byte	-46
 7265               		.byte	2
 7266               		.byte	-88
 7267               		.byte	-83
 7268               		.byte	-88
 7269 06c6 0000 03E8 		.byte	-83
68K GAS  file.s 			page 138


 7270               		.byte	-88
 7271               		.byte	-83
 7272               		.byte	-88
 7273               		.byte	-83
 7274               		.byte	-88
 7275               		.byte	-82
 7276 002a 0000 0000 		.byte	-81
 7277               		.byte	-82
 7278               		.byte	-81
 7279               		.byte	-82
 7280               		.byte	-81
 7281               		.byte	-82
 7282 002e 0000 0000 		.byte	-81
 7283               		.byte	-82
 7284               		.byte	-85
 7285               		.byte	-82
 7286               		.byte	-85
 7287               		.byte	-82
 7288 0032 0000 0000 		.byte	-85
 7289               		.byte	-82
 7290               		.byte	-85
 7291               		.byte	-82
 7292               		.byte	-88
 7293               		.byte	-87
 7294               		.byte	-88
 7295               		.byte	-87
 7296               		.byte	-88
 7297               		.byte	-87
 7298 0036 0000 0000 		.byte	-88
 7299               		.byte	-128
 7300               		.byte	0
 7301               		.zero	20
 7302               		.globl	SPRITE_ENEMYSHIP_1
 7305               	SPRITE_ENEMYSHIP_1:
 7306               		.byte	-127
 7307               		.byte	3
 7308               		.byte	-44
 7309               		.byte	-2
 7310 003e 0000 0000 		.byte	-2
 7311               		.byte	2
 7312               		.byte	-6
 7313               		.byte	-6
 7314               		.byte	-8
 7315               		.byte	-8
 7316               		.byte	-8
 7317               		.byte	-8
 7318 06ca 000A      		.byte	-88
 7319               		.byte	-4
 7320               		.byte	-4
 7321               		.byte	-82
 7322               		.byte	-2
 7323               		.byte	-2
 7324 0000 3031 3233 		.byte	-2
 7324      3435 3637 
 7324      3839 4142 
 7324      4344 4546 
 7324      00
68K GAS  file.s 			page 139


 7325               		.byte	-2
 7326               		.byte	-128
 7327               		.byte	0
 7328               		.zero	38
 7329               		.globl	SPRITE_ENEMYSHIP_3
 7332               	SPRITE_ENEMYSHIP_3:
 7333               		.byte	-127
 7334               		.byte	2
 7335               		.byte	-6
 7336               		.byte	-6
 7337 0046 0000 0000 		.byte	-8
 7338               		.byte	-8
 7339               		.byte	-8
 7340               		.byte	-8
 7341               		.byte	-4
 7342               		.byte	-4
 7343 004a 0000 0000 		.byte	-2
 7344               		.byte	-2
 7345               		.byte	-2
 7346               		.byte	-2
 7347               		.byte	-4
 7348 06cc 01        		.byte	-4
 7349               		.byte	-8
 7350               		.byte	-8
 7351               		.byte	-8
 7352 06cd 00        		.byte	-8
 7353               		.byte	-6
 7354               		.byte	-6
 7355               		.byte	-2
 7356 06ce 0000 002A 		.byte	-2
 7357               		.byte	-2
 7358               		.byte	-2
 7359               		.byte	-6
 7360               		.byte	-6
 7361               		.byte	-2
 7362               		.byte	-2
 7363 004e 0000 0000 		.byte	-2
 7364               		.byte	-2
 7365               		.byte	-4
 7366               		.byte	-4
 7367               		.byte	-8
 7368               		.byte	-8
 7369               		.byte	-8
 7370 06d2 0000 002A 		.byte	-8
 7371               		.byte	-4
 7372               		.byte	-4
 7373               		.byte	-2
 7374               		.byte	-2
 7375               		.byte	-2
 7376               		.byte	-2
 7377 0052 0000 0000 		.byte	-6
 7378               		.byte	-6
 7379               		.byte	-128
 7380               		.byte	0
 7381               		.zero	12
 7382               		.globl	SPRITE_ENEMYSHIP_FINAL
 7385 0057 00        	SPRITE_ENEMYSHIP_FINAL:
68K GAS  file.s 			page 140


 7386               		.byte	-4
 7387               		.byte	-88
 7388               		.byte	-6
 7389 0058 0000 0000 		.byte	-6
 7390               		.byte	-8
 7391               		.byte	-88
 7392               		.byte	-84
68K GAS  file.s 			page 141


DEFINED SYMBOLS
                            *ABS*:00000000 file.c
              file.s:8      .text:00000022 getRandom
              file.s:7369   .data:000006d2 prev
              file.s:7376   .bss:00000052 result
              file.s:39     .text:00000064 GDP_DRAWTO
              file.s:145    .text:000001b6 CMDPRINT3
              file.s:203    .text:00000264 initGraphics
              file.s:7347   .data:000006cc NKClib_page
              file.s:336    .text:000004a6 DebugPrint
                            *COM*:0000000c consoleArgs
              file.s:7323   .rodata:00000000 digits
              file.s:560    .text:0000072e get_pc
              file.s:568    .text:00000736 initRandomSeedCache
                            *COM*:000007d0 gArray
              file.s:595    .text:00000778 getRandomSeedCached
              file.s:609    .text:00000794 getRandomS
              file.s:637    .text:000007ce Timer_run
              file.s:650    .text:000007e4 Timer_stop
              file.s:660    .text:000007f2 Timer_enable_interrupt
              file.s:676    .text:00000810 Timer_load
              file.s:688    .text:00000828 Timer_read
              file.s:700    .text:00000842 Timer_clear_overrun
              file.s:710    .text:00000850 Timer_read_ctrl
              file.s:717    .text:00000856 Timer_lap
              file.s:749    .text:000008a2 Timer_test_interrupt
              file.s:768    .text:000008c8 movePlayer
              file.s:7094   .data:00000676 gXPosWorld
              file.s:7081   .data:0000066a gXPosWorldMin
              file.s:7075   .data:00000666 gXPosWorldMax
              file.s:7039   .data:00000650 gTerrainIsDirty
              file.s:7281   .bss:0000002e gXPosPlayer
              file.s:7275   .bss:0000002a gYPosPlayer
              file.s:6544   .data:00000420 gPlayer
              file.s:6538   .data:0000041c gPlayerThrustRight
              file.s:6532   .data:00000418 gPlayerThrustLeft
              file.s:7255   .bss:00000026 gDirection
              file.s:7199   .bss:00000022 gTick
              file.s:7248   .data:000006be gSpaceshipSpeed
              file.s:7236   .data:000006b6 gMaxSpaceshipSpeed
              file.s:900    .text:00000a3c printDebug
              file.s:906    .text:00000a3e debugCheck
              file.s:912    .text:00000a40 getSinPathY
              file.s:6270   .data:00000018 sine_table
              file.s:951    .text:00000a9a pointInDynOby
              file.s:993    .text:00000af6 doJoystickUp
              file.s:1007   .text:00000b0c doJoystickDown
              file.s:1022   .text:00000b24 doJoystickRight
              file.s:1039   .text:00000b42 doJoystickLeft
              file.s:1058   .text:00000b64 doJoystickUpLeft
              file.s:1080   .text:00000b8c doJoystickUpRight
              file.s:1100   .text:00000bb0 doJoystickDownLeft
              file.s:1122   .text:00000bd8 doJoystickDownRight
              file.s:1143   .text:00000bfe doJoystickNothing
              file.s:1172   .text:00000c4a waitForJoystickOrKeyboardFire
              file.s:1203   .text:00000c7e drawStaticGraphics
              file.s:7057   .data:0000065c gRadarScreenPosY
68K GAS  file.s 			page 142


              file.s:7045   .data:00000654 gRadarScreenSizeY
              file.s:7063   .data:00000660 gRadarScreenPosX
              file.s:7051   .data:00000658 gRadarScreenSizeX
              file.s:7154   .data:00000692 gNoOfLivesSpaceshipXPos
                             .bss:0000005c gGameStats
              file.s:6900   .data:000005c2 SPRITE_SPACESHIP_RIGHT
              file.s:1616   .text:0000118a initObj
                            *COM*:000030a2 listDynDefender
              file.s:6801   .bss:0000000c emptyList
              file.s:7179   .bss:0000001a gNoOfDynObj
              file.s:1710   .text:000012a6 getNoOfEnemies
              file.s:1731   .text:000012c8 consolidateDynObj
              file.s:1812   .text:00001362 addDynObj
              file.s:6807   .data:0000055a SPRITE_EMPTY
              file.s:1946   .text:000014e4 getTerrainY
              file.s:7317   .data:000006ca FPMM
              file.s:1993   .text:0000154e doMovements
              file.s:7185   .bss:0000001e gLastMoveFrame
              file.s:7192   .data:0000069e gFrame
              file.s:7242   .data:000006ba gMaxSlideFrames
              file.s:7224   .data:000006ae gMinSpaceShipSpeed
              file.s:7108   .data:0000067e gFireFrequencyFrame
              file.s:2501   .text:00001a5c drawDynObj
              file.s:2893   .text:00001e7c clearDynObj
              file.s:3256   .text:0000225c laser
              file.s:7218   .data:000006aa gLaserbeamSpeed
              file.s:3298   .text:000022b8 doJoystickFire
              file.s:3305   .text:000022be processJoystick
              file.s:6219   .bss:00000000 withFire
              file.s:6232   .data:00000004 joystickFireAllowed
              file.s:6225   .bss:00000004 joystickRamp
              file.s:6257   .bss:00000008 joystickAccel
              file.s:6244   .data:0000000c minJoystickAccel
              file.s:6264   .data:00000014 gLastTickFired
              file.s:3388   .text:00002386 processKeyboard
              file.s:7287   .bss:00000032 gGameState
              file.s:3505   .text:000024b6 destroySpaceship
              file.s:6819   .data:0000055e SPRITE_DEBRIS_SMALL
              file.s:7166   .data:0000069a gNoOfMournFrames
              file.s:3628   .text:000025e6 doCollisionsShort
              file.s:3684   .text:00002660 doCollisions
              file.s:7069   .data:00000664 gTerrainOffsetY
              file.s:7141   .bss:00000012 gNoOfEnemiesOnAbduction
              file.s:7127   .bss:0000000e gLastAbductionFrame
              file.s:7212   .data:000006a6 gUpSpeed
              file.s:7206   .data:000006a2 gFallSpeed
              file.s:4618   .text:0000301c updateRadar
              file.s:5044   .text:00003578 prep
              file.s:7028   .data:0000064a text_score
              file.s:5111   .text:00003690 prep2
              file.s:5128   .text:000036ae showSplashScreen
              file.s:5147   .text:000036e4 iterate2
              file.s:5154   .text:000036ea drawTerrain
              file.s:5209   .text:0000378e initLevel
              file.s:6846   .data:00000572 SPRITE_SPACESHIP_LEFT
              file.s:6836   .data:0000056a SPRITE_THRUST_RIGHT
              file.s:6826   .data:00000562 SPRITE_THRUST_LEFT
68K GAS  file.s 			page 143


              file.s:6550   .data:00000424 SPRITE_PEOPLE
              file.s:6687   .data:000004e2 SPRITE_ENEMYSHIP_FINAL
              file.s:5497   .text:00003aa2 doAbduction
              file.s:7134   .data:0000068a gMaxEnemiesOnAbduction
              file.s:7120   .data:00000686 gNoOfAbductionFramePause
              file.s:7148   .data:0000068e gHooverDistance
              file.s:5711   .text:00003c9c iterate
              file.s:7330   .bss:00000042 syncIsUp
              file.s:7336   .bss:00000046 syncCounter
              file.s:7297   .bss:00000036 benchmark_i
                            *COM*:000000fa benchmark_txt
                            *COM*:00000028 benchmark_us
                            *COM*:00000028 benchmark_count
              file.s:7391   .bss:00000072 count
              file.s:7087   .data:0000066e gXPosWorldPrev
              file.s:7114   .data:00000682 gNoOfMonstersForLevelChange
              file.s:6180   .text.startup:00000000 main
              file.s:6212   .data:00000000 dauerfeuerprevent
              file.s:6238   .data:00000008 maxJoystickAccel
              file.s:6250   .data:00000010 joystickAccelInc
              file.s:6562   .data:0000042e SPRITE_ENEMYSHIP_2
              file.s:6607   .data:0000046a SPRITE_ENEMYSHIP_1
              file.s:6634   .data:000004a6 SPRITE_ENEMYSHIP_3
              file.s:6743   .data:0000051e SPRITE_ENEMYSHIP_FINAL2
              file.s:6813   .data:0000055c SPRITE_FIRE
              file.s:6965   .data:00000612 numbers2
              file.s:6982   .data:00000628 numbers
              file.s:7008   .data:0000063e text_score_blanks
              file.s:7018   .data:00000644 text_highScore
              file.s:7100   .data:0000067a gXWorldSize
              file.s:7160   .data:00000696 gLevel
              file.s:7173   .bss:00000016 gNoOfDynUNDEFObj
              file.s:7230   .data:000006b2 gMaxGravity
              file.s:7262   .data:000006c2 gMouseY
              file.s:7268   .data:000006c6 gMouseX
                            *COM*:00000028 benchmark_p
              file.s:7303   .bss:0000003a sum_c
              file.s:7309   .bss:0000003e sum_us
              file.s:7342   .bss:0000004a NKClib_frame
                            *COM*:00000004 COLOR
              file.s:7355   .data:000006ce static_prev
              file.s:7362   .bss:0000004e static_result
              file.s:7382   .bss:00000056 flic
              file.s:7388   .bss:00000058 ticks

UNDEFINED SYMBOLS
_start
_end
__modsi3
__umodsi3
__udivsi3
__divsi3
strlen
__mulsi3
memcpy
memset
exit
68K GAS  file.s 			page 144


strcpy
