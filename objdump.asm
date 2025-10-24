
target/aarch64-unknown-none-softfloat/debug/kernel:     file format elf64-littleaarch64


Disassembly of section .text:

0000000000100000 <_start>:
  100000:	d53800a0 	mrs	x0, mpidr_el1
  100004:	92401c00 	and	x0, x0, #0xff
  100008:	58000241 	ldr	x1, 100050 <BOOT_CORE_ID>
  10000c:	eb01001f 	cmp	x0, x1
  100010:	540001a1 	b.ne	100044 <proc_hang>  // b.any
  100014:	d503201f 	nop
  100018:	10017cc0 	adr	x0, 102fb0 <_ZN6kernel10panic_wait21panic_prevent_reenter17PANIC_IN_PROGRESS17h7177847a5918c680E>
  10001c:	d503201f 	nop
  100020:	10017d01 	adr	x1, 102fc0 <__bss_end_exclusive>

0000000000100024 <.clear_bss_loop>:
  100024:	eb01001f 	cmp	x0, x1
  100028:	54000060 	b.eq	100034 <.prepare_rust>  // b.none
  10002c:	a8817c1f 	stp	xzr, xzr, [x0], #16
  100030:	17fffffd 	b	100024 <.clear_bss_loop>

0000000000100034 <.prepare_rust>:
  100034:	d503201f 	nop
  100038:	10fffe40 	adr	x0, 100000 <_start>
  10003c:	9100001f 	mov	sp, x0
  100040:	14000008 	b	100060 <_start_rust>

0000000000100044 <proc_hang>:
  100044:	d503205f 	wfe
  100048:	17ffffff 	b	100044 <proc_hang>
  10004c:	00000000 	udf	#0

0000000000100050 <BOOT_CORE_ID>:
	...

0000000000100060 <_start_rust>:
  100060:	94000154 	bl	1005b0 <_ZN6kernel11kernel_init17h77a8270c2e17b1f1E>
	...

0000000000100070 <_ZN6kernel7console7console17h7b9c3115d254047fE>:
  100070:	f81f0ffe 	str	x30, [sp, #-16]!
  100074:	940000bb 	bl	100360 <_ZN6kernel3bsp11raspberrypi7console7console17h3149403d7ee3ffb9E>
  100078:	f84107fe 	ldr	x30, [sp], #16
  10007c:	d65f03c0 	ret

0000000000100080 <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E>:
  100080:	d101c3ff 	sub	sp, sp, #0x70
  100084:	f90033fe 	str	x30, [sp, #96]
  100088:	f90007e2 	str	x2, [sp, #8]
  10008c:	f9000be1 	str	x1, [sp, #16]
  100090:	b9001fe0 	str	w0, [sp, #28]
  100094:	b9002fe0 	str	w0, [sp, #44]
  100098:	f9001be1 	str	x1, [sp, #48]
  10009c:	f9001fe2 	str	x2, [sp, #56]
  1000a0:	71020008 	subs	w8, w0, #0x80
  1000a4:	540000c3 	b.cc	1000bc <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0x3c>  // b.lo, b.ul, b.last
  1000a8:	14000001 	b	1000ac <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0x2c>
  1000ac:	b9401fe8 	ldr	w8, [sp, #28]
  1000b0:	71200108 	subs	w8, w8, #0x800
  1000b4:	54000123 	b.cc	1000d8 <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0x58>  // b.lo, b.ul, b.last
  1000b8:	14000004 	b	1000c8 <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0x48>
  1000bc:	52800028 	mov	w8, #0x1                   	// #1
  1000c0:	f90013e8 	str	x8, [sp, #32]
  1000c4:	1400000e 	b	1000fc <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0x7c>
  1000c8:	b9401fe8 	ldr	w8, [sp, #28]
  1000cc:	71404108 	subs	w8, w8, #0x10, lsl #12
  1000d0:	54000103 	b.cc	1000f0 <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0x70>  // b.lo, b.ul, b.last
  1000d4:	14000004 	b	1000e4 <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0x64>
  1000d8:	52800048 	mov	w8, #0x2                   	// #2
  1000dc:	f90013e8 	str	x8, [sp, #32]
  1000e0:	14000007 	b	1000fc <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0x7c>
  1000e4:	52800088 	mov	w8, #0x4                   	// #4
  1000e8:	f90013e8 	str	x8, [sp, #32]
  1000ec:	14000004 	b	1000fc <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0x7c>
  1000f0:	52800068 	mov	w8, #0x3                   	// #3
  1000f4:	f90013e8 	str	x8, [sp, #32]
  1000f8:	14000001 	b	1000fc <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0x7c>
  1000fc:	f94007e8 	ldr	x8, [sp, #8]
  100100:	f90023e8 	str	x8, [sp, #64]
  100104:	f94013e9 	ldr	x9, [sp, #32]
  100108:	eb090108 	subs	x8, x8, x9
  10010c:	54000183 	b.cc	10013c <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0xbc>  // b.lo, b.ul, b.last
  100110:	14000001 	b	100114 <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0x94>
  100114:	f9400be1 	ldr	x1, [sp, #16]
  100118:	b9401fe0 	ldr	w0, [sp, #28]
  10011c:	9400001d 	bl	100190 <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE>
  100120:	f9400be8 	ldr	x8, [sp, #16]
  100124:	f90027e8 	str	x8, [sp, #72]
  100128:	f94013e8 	ldr	x8, [sp, #32]
  10012c:	aa0803e0 	mov	x0, x8
  100130:	f90003e0 	str	x0, [sp]
  100134:	f9002be8 	str	x8, [sp, #80]
  100138:	14000008 	b	100158 <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0xd8>
  10013c:	f94007e2 	ldr	x2, [sp, #8]
  100140:	b9401fe0 	ldr	w0, [sp, #28]
  100144:	f94013e1 	ldr	x1, [sp, #32]
  100148:	f9002fe1 	str	x1, [sp, #88]
  10014c:	d503201f 	nop
  100150:	10013083 	adr	x3, 102760 <memcpy+0x340>
  100154:	940007bb 	bl	102040 <_ZN4core4char7methods15encode_utf8_raw8do_panic7runtime17h15535588a9d75ee7E>
  100158:	f94003e3 	ldr	x3, [sp]
  10015c:	f9400be0 	ldr	x0, [sp, #16]
  100160:	d503201f 	nop
  100164:	10012f24 	adr	x4, 102748 <memcpy+0x328>
  100168:	52800028 	mov	w8, #0x1                   	// #1
  10016c:	2a0803e2 	mov	w2, w8
  100170:	aa0203e1 	mov	x1, x2
  100174:	9400032f 	bl	100e30 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE>
  100178:	14000001 	b	10017c <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E+0xfc>
  10017c:	f94003e1 	ldr	x1, [sp]
  100180:	f9400be0 	ldr	x0, [sp, #16]
  100184:	f94033fe 	ldr	x30, [sp, #96]
  100188:	9101c3ff 	add	sp, sp, #0x70
  10018c:	d65f03c0 	ret

0000000000100190 <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE>:
  100190:	d10183ff 	sub	sp, sp, #0x60
  100194:	f90007e1 	str	x1, [sp, #8]
  100198:	b90017e0 	str	w0, [sp, #20]
  10019c:	b90027e0 	str	w0, [sp, #36]
  1001a0:	f90017e1 	str	x1, [sp, #40]
  1001a4:	52800028 	mov	w8, #0x1                   	// #1
  1001a8:	f9001be8 	str	x8, [sp, #48]
  1001ac:	f9001fe8 	str	x8, [sp, #56]
  1001b0:	f90023e8 	str	x8, [sp, #64]
  1001b4:	52800048 	mov	w8, #0x2                   	// #2
  1001b8:	f90027e8 	str	x8, [sp, #72]
  1001bc:	f9002be8 	str	x8, [sp, #80]
  1001c0:	52800068 	mov	w8, #0x3                   	// #3
  1001c4:	f9002fe8 	str	x8, [sp, #88]
  1001c8:	71020008 	subs	w8, w0, #0x80
  1001cc:	540000c3 	b.cc	1001e4 <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE+0x54>  // b.lo, b.ul, b.last
  1001d0:	14000001 	b	1001d4 <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE+0x44>
  1001d4:	b94017e8 	ldr	w8, [sp, #20]
  1001d8:	71200108 	subs	w8, w8, #0x800
  1001dc:	54000183 	b.cc	10020c <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE+0x7c>  // b.lo, b.ul, b.last
  1001e0:	14000007 	b	1001fc <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE+0x6c>
  1001e4:	b94017e8 	ldr	w8, [sp, #20]
  1001e8:	f94007e9 	ldr	x9, [sp, #8]
  1001ec:	5280002a 	mov	w10, #0x1                   	// #1
  1001f0:	f9000fea 	str	x10, [sp, #24]
  1001f4:	39000128 	strb	w8, [x9]
  1001f8:	1400002f 	b	1002b4 <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE+0x124>
  1001fc:	b94017e8 	ldr	w8, [sp, #20]
  100200:	71404108 	subs	w8, w8, #0x10, lsl #12
  100204:	540003c3 	b.cc	10027c <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE+0xec>  // b.lo, b.ul, b.last
  100208:	1400000c 	b	100238 <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE+0xa8>
  10020c:	f94007e9 	ldr	x9, [sp, #8]
  100210:	b94017ea 	ldr	w10, [sp, #20]
  100214:	52800048 	mov	w8, #0x2                   	// #2
  100218:	f9000fe8 	str	x8, [sp, #24]
  10021c:	52801808 	mov	w8, #0xc0                  	// #192
  100220:	33062948 	bfxil	w8, w10, #6, #5
  100224:	39000128 	strb	w8, [x9]
  100228:	52801008 	mov	w8, #0x80                  	// #128
  10022c:	33001548 	bfxil	w8, w10, #0, #6
  100230:	39000528 	strb	w8, [x9, #1]
  100234:	14000020 	b	1002b4 <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE+0x124>
  100238:	f94007e9 	ldr	x9, [sp, #8]
  10023c:	b94017ea 	ldr	w10, [sp, #20]
  100240:	52800088 	mov	w8, #0x4                   	// #4
  100244:	f9000fe8 	str	x8, [sp, #24]
  100248:	52801e08 	mov	w8, #0xf0                  	// #240
  10024c:	33125148 	bfxil	w8, w10, #18, #3
  100250:	39000128 	strb	w8, [x9]
  100254:	52801008 	mov	w8, #0x80                  	// #128
  100258:	2a0803eb 	mov	w11, w8
  10025c:	330c454b 	bfxil	w11, w10, #12, #6
  100260:	3900052b 	strb	w11, [x9, #1]
  100264:	2a0803eb 	mov	w11, w8
  100268:	33062d4b 	bfxil	w11, w10, #6, #6
  10026c:	3900092b 	strb	w11, [x9, #2]
  100270:	33001548 	bfxil	w8, w10, #0, #6
  100274:	39000d28 	strb	w8, [x9, #3]
  100278:	1400000f 	b	1002b4 <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE+0x124>
  10027c:	f94007e9 	ldr	x9, [sp, #8]
  100280:	b94017ea 	ldr	w10, [sp, #20]
  100284:	52800068 	mov	w8, #0x3                   	// #3
  100288:	f9000fe8 	str	x8, [sp, #24]
  10028c:	52801c08 	mov	w8, #0xe0                  	// #224
  100290:	330c3d48 	bfxil	w8, w10, #12, #4
  100294:	39000128 	strb	w8, [x9]
  100298:	52801008 	mov	w8, #0x80                  	// #128
  10029c:	2a0803eb 	mov	w11, w8
  1002a0:	33062d4b 	bfxil	w11, w10, #6, #6
  1002a4:	3900052b 	strb	w11, [x9, #1]
  1002a8:	33001548 	bfxil	w8, w10, #0, #6
  1002ac:	39000928 	strb	w8, [x9, #2]
  1002b0:	14000001 	b	1002b4 <_ZN4core4char7methods25encode_utf8_raw_unchecked17h8de67aac94dce1cfE+0x124>
  1002b4:	910183ff 	add	sp, sp, #0x60
  1002b8:	d65f03c0 	ret
  1002bc:	00000000 	udf	#0

00000000001002c0 <_ZN82_$LT$kernel..bsp..raspberrypi..console..QemuOutput$u20$as$u20$core..fmt..Write$GT$9write_str17h00db1fbb5690429fE>:
  1002c0:	d101c3ff 	sub	sp, sp, #0x70
  1002c4:	f90033fe 	str	x30, [sp, #96]
  1002c8:	f90007e2 	str	x2, [sp, #8]
  1002cc:	aa0103e8 	mov	x8, x1
  1002d0:	f94007e1 	ldr	x1, [sp, #8]
  1002d4:	f9000be8 	str	x8, [sp, #16]
  1002d8:	aa0003e8 	mov	x8, x0
  1002dc:	f9400be0 	ldr	x0, [sp, #16]
  1002e0:	f9001be8 	str	x8, [sp, #48]
  1002e4:	f9001fe0 	str	x0, [sp, #56]
  1002e8:	f90023e1 	str	x1, [sp, #64]
  1002ec:	f9002be0 	str	x0, [sp, #80]
  1002f0:	f9002fe1 	str	x1, [sp, #88]
  1002f4:	94000123 	bl	100780 <_ZN4core5slice4iter87_$LT$impl$u20$core..iter..traits..collect..IntoIterator$u20$for$u20$$RF$$u5b$T$u5d$$GT$9into_iter17h7f6d83970b3f90b8E>
  1002f8:	f9000fe0 	str	x0, [sp, #24]
  1002fc:	f90013e1 	str	x1, [sp, #32]
  100300:	14000001 	b	100304 <_ZN82_$LT$kernel..bsp..raspberrypi..console..QemuOutput$u20$as$u20$core..fmt..Write$GT$9write_str17h00db1fbb5690429fE+0x44>
  100304:	910063e0 	add	x0, sp, #0x18
  100308:	94000132 	bl	1007d0 <_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17hc0f1ddbeebd88d57E>
  10030c:	f90017e0 	str	x0, [sp, #40]
  100310:	f94017e8 	ldr	x8, [sp, #40]
  100314:	b4000188 	cbz	x8, 100344 <_ZN82_$LT$kernel..bsp..raspberrypi..console..QemuOutput$u20$as$u20$core..fmt..Write$GT$9write_str17h00db1fbb5690429fE+0x84>
  100318:	14000001 	b	10031c <_ZN82_$LT$kernel..bsp..raspberrypi..console..QemuOutput$u20$as$u20$core..fmt..Write$GT$9write_str17h00db1fbb5690429fE+0x5c>
  10031c:	f94017e8 	ldr	x8, [sp, #40]
  100320:	39400101 	ldrb	w1, [x8]
  100324:	39013fe1 	strb	w1, [sp, #79]
  100328:	d503201f 	nop
  10032c:	10012262 	adr	x2, 102778 <memcpy+0x358>
  100330:	52820008 	mov	w8, #0x1000                	// #4096
  100334:	72bfc408 	movk	w8, #0xfe20, lsl #16
  100338:	2a0803e0 	mov	w0, w8
  10033c:	940000d9 	bl	1006a0 <_ZN4core3ptr14write_volatile17h657540de37370e83E>
  100340:	17fffff1 	b	100304 <_ZN82_$LT$kernel..bsp..raspberrypi..console..QemuOutput$u20$as$u20$core..fmt..Write$GT$9write_str17h00db1fbb5690429fE+0x44>
  100344:	2a1f03e0 	mov	w0, wzr
  100348:	f94033fe 	ldr	x30, [sp, #96]
  10034c:	9101c3ff 	add	sp, sp, #0x70
  100350:	d65f03c0 	ret
	...

0000000000100360 <_ZN6kernel3bsp11raspberrypi7console7console17h3149403d7ee3ffb9E>:
  100360:	d65f03c0 	ret
	...

0000000000100370 <_ZN4core5panic8location8Location4file17h638d9a74d0019978E>:
  100370:	d10043ff 	sub	sp, sp, #0x10
  100374:	aa0003e8 	mov	x8, x0
  100378:	f90007e8 	str	x8, [sp, #8]
  10037c:	f9400100 	ldr	x0, [x8]
  100380:	f9400501 	ldr	x1, [x8, #8]
  100384:	910043ff 	add	sp, sp, #0x10
  100388:	d65f03c0 	ret
  10038c:	00000000 	udf	#0

0000000000100390 <_ZN4core5panic8location8Location4line17h6f4468dddfdce4ddE>:
  100390:	d10043ff 	sub	sp, sp, #0x10
  100394:	f90007e0 	str	x0, [sp, #8]
  100398:	b9401000 	ldr	w0, [x0, #16]
  10039c:	910043ff 	add	sp, sp, #0x10
  1003a0:	d65f03c0 	ret
	...

00000000001003b0 <_ZN4core5panic8location8Location6column17h3812856e5a3a7a8bE>:
  1003b0:	d10043ff 	sub	sp, sp, #0x10
  1003b4:	f90007e0 	str	x0, [sp, #8]
  1003b8:	b9401400 	ldr	w0, [x0, #20]
  1003bc:	910043ff 	add	sp, sp, #0x10
  1003c0:	d65f03c0 	ret
	...

00000000001003d0 <_ZN6kernel10panic_wait21panic_prevent_reenter17h833e04976e629d78E>:
  1003d0:	f81f0ffe 	str	x30, [sp, #-16]!
  1003d4:	d503201f 	nop
  1003d8:	10015ec0 	adr	x0, 102fb0 <_ZN6kernel10panic_wait21panic_prevent_reenter17PANIC_IN_PROGRESS17h7177847a5918c680E>
  1003dc:	2a1f03e1 	mov	w1, wzr
  1003e0:	94000228 	bl	100c80 <_ZN4core4sync6atomic10AtomicBool4load17hb13cf2a42cb0b89aE>
  1003e4:	37000120 	tbnz	w0, #0, 100408 <_ZN6kernel10panic_wait21panic_prevent_reenter17h833e04976e629d78E+0x38>
  1003e8:	14000001 	b	1003ec <_ZN6kernel10panic_wait21panic_prevent_reenter17h833e04976e629d78E+0x1c>
  1003ec:	d503201f 	nop
  1003f0:	10015e00 	adr	x0, 102fb0 <_ZN6kernel10panic_wait21panic_prevent_reenter17PANIC_IN_PROGRESS17h7177847a5918c680E>
  1003f4:	52800021 	mov	w1, #0x1                   	// #1
  1003f8:	2a1f03e2 	mov	w2, wzr
  1003fc:	9400022d 	bl	100cb0 <_ZN4core4sync6atomic10AtomicBool5store17h7aa90eab02b742ecE>
  100400:	f84107fe 	ldr	x30, [sp], #16
  100404:	d65f03c0 	ret
  100408:	14000001 	b	10040c <_ZN6kernel10panic_wait21panic_prevent_reenter17h833e04976e629d78E+0x3c>
  10040c:	d503205f 	wfe
  100410:	17ffffff 	b	10040c <_ZN6kernel10panic_wait21panic_prevent_reenter17h833e04976e629d78E+0x3c>
	...

0000000000100420 <_RNvCsj4CZ6flxxfE_7___rustc17rust_begin_unwind>:
  100420:	d10583ff 	sub	sp, sp, #0x160
  100424:	a9157bfd 	stp	x29, x30, [sp, #336]
  100428:	f90017e0 	str	x0, [sp, #40]
  10042c:	f900a3e0 	str	x0, [sp, #320]
  100430:	97ffffe8 	bl	1003d0 <_ZN6kernel10panic_wait21panic_prevent_reenter17h833e04976e629d78E>
  100434:	f94017e0 	ldr	x0, [sp, #40]
  100438:	940001f6 	bl	100c10 <_ZN4core5panic10panic_info9PanicInfo8location17hcc32ca8b683da1a0E>
  10043c:	f90033e0 	str	x0, [sp, #96]
  100440:	f94033e8 	ldr	x8, [sp, #96]
  100444:	b40002e8 	cbz	x8, 1004a0 <_RNvCsj4CZ6flxxfE_7___rustc17rust_begin_unwind+0x80>
  100448:	14000001 	b	10044c <_RNvCsj4CZ6flxxfE_7___rustc17rust_begin_unwind+0x2c>
  10044c:	f94033e0 	ldr	x0, [sp, #96]
  100450:	f90007e0 	str	x0, [sp, #8]
  100454:	f900a7e0 	str	x0, [sp, #328]
  100458:	97ffffc6 	bl	100370 <_ZN4core5panic8location8Location4file17h638d9a74d0019978E>
  10045c:	aa0003e8 	mov	x8, x0
  100460:	f94007e0 	ldr	x0, [sp, #8]
  100464:	f9000be8 	str	x8, [sp, #16]
  100468:	f9000fe1 	str	x1, [sp, #24]
  10046c:	97ffffc9 	bl	100390 <_ZN4core5panic8location8Location4line17h6f4468dddfdce4ddE>
  100470:	2a0003e8 	mov	w8, w0
  100474:	f94007e0 	ldr	x0, [sp, #8]
  100478:	b90027e8 	str	w8, [sp, #36]
  10047c:	97ffffcd 	bl	1003b0 <_ZN4core5panic8location8Location6column17h3812856e5a3a7a8bE>
  100480:	f9400be9 	ldr	x9, [sp, #16]
  100484:	f9400fe1 	ldr	x1, [sp, #24]
  100488:	b94027e8 	ldr	w8, [sp, #36]
  10048c:	f90027e9 	str	x9, [sp, #72]
  100490:	f9002be1 	str	x1, [sp, #80]
  100494:	b9005be8 	str	w8, [sp, #88]
  100498:	b9005fe0 	str	w0, [sp, #92]
  10049c:	1400000a 	b	1004c4 <_RNvCsj4CZ6flxxfE_7___rustc17rust_begin_unwind+0xa4>
  1004a0:	d503201f 	nop
  1004a4:	10011768 	adr	x8, 102790 <memcpy+0x370>
  1004a8:	f90027e8 	str	x8, [sp, #72]
  1004ac:	52800068 	mov	w8, #0x3                   	// #3
  1004b0:	f9002be8 	str	x8, [sp, #80]
  1004b4:	2a1f03e8 	mov	w8, wzr
  1004b8:	b9005be8 	str	w8, [sp, #88]
  1004bc:	b9005fe8 	str	w8, [sp, #92]
  1004c0:	14000001 	b	1004c4 <_RNvCsj4CZ6flxxfE_7___rustc17rust_begin_unwind+0xa4>
  1004c4:	f94017e0 	ldr	x0, [sp, #40]
  1004c8:	f94027e9 	ldr	x9, [sp, #72]
  1004cc:	f9402be8 	ldr	x8, [sp, #80]
  1004d0:	f9001be9 	str	x9, [sp, #48]
  1004d4:	f9001fe8 	str	x8, [sp, #56]
  1004d8:	b9405be8 	ldr	w8, [sp, #88]
  1004dc:	b90043e8 	str	w8, [sp, #64]
  1004e0:	b9405fe8 	ldr	w8, [sp, #92]
  1004e4:	b90047e8 	str	w8, [sp, #68]
  1004e8:	940001c2 	bl	100bf0 <_ZN4core5panic10panic_info9PanicInfo7message17h1cecc4a7055a520dE>
  1004ec:	f9005fe0 	str	x0, [sp, #184]
  1004f0:	9100c3e8 	add	x8, sp, #0x30
  1004f4:	f9004fe8 	str	x8, [sp, #152]
  1004f8:	910103e8 	add	x8, sp, #0x40
  1004fc:	f90053e8 	str	x8, [sp, #160]
  100500:	910113e8 	add	x8, sp, #0x44
  100504:	f90057e8 	str	x8, [sp, #168]
  100508:	9102e3e8 	add	x8, sp, #0xb8
  10050c:	f9005be8 	str	x8, [sp, #176]
  100510:	f9404fe0 	ldr	x0, [sp, #152]
  100514:	910403e8 	add	x8, sp, #0x100
  100518:	94000196 	bl	100b70 <_ZN4core3fmt2rt8Argument11new_display17hcc96690f4d5faa00E>
  10051c:	f94053e0 	ldr	x0, [sp, #160]
  100520:	910443e8 	add	x8, sp, #0x110
  100524:	94000183 	bl	100b30 <_ZN4core3fmt2rt8Argument11new_display17h36e2d2965d44359cE>
  100528:	f94057e0 	ldr	x0, [sp, #168]
  10052c:	910483e8 	add	x8, sp, #0x120
  100530:	94000180 	bl	100b30 <_ZN4core3fmt2rt8Argument11new_display17h36e2d2965d44359cE>
  100534:	f9405be0 	ldr	x0, [sp, #176]
  100538:	9104c3e8 	add	x8, sp, #0x130
  10053c:	9400019d 	bl	100bb0 <_ZN4core3fmt2rt8Argument11new_display17hdc61416f59108bccE>
  100540:	f94083e8 	ldr	x8, [sp, #256]
  100544:	f94087e9 	ldr	x9, [sp, #264]
  100548:	f90067e9 	str	x9, [sp, #200]
  10054c:	f90063e8 	str	x8, [sp, #192]
  100550:	f9408be8 	ldr	x8, [sp, #272]
  100554:	f9408fe9 	ldr	x9, [sp, #280]
  100558:	f9006fe9 	str	x9, [sp, #216]
  10055c:	f9006be8 	str	x8, [sp, #208]
  100560:	f94093e8 	ldr	x8, [sp, #288]
  100564:	f94097e9 	ldr	x9, [sp, #296]
  100568:	f90077e9 	str	x9, [sp, #232]
  10056c:	f90073e8 	str	x8, [sp, #224]
  100570:	f9409be8 	ldr	x8, [sp, #304]
  100574:	f9409fe9 	ldr	x9, [sp, #312]
  100578:	f9007fe9 	str	x9, [sp, #248]
  10057c:	f9007be8 	str	x8, [sp, #240]
  100580:	d503201f 	nop
  100584:	100112a0 	adr	x0, 1027d8 <memcpy+0x3b8>
  100588:	9101a3e8 	add	x8, sp, #0x68
  10058c:	f90003e8 	str	x8, [sp]
  100590:	910303e1 	add	x1, sp, #0xc0
  100594:	940002af 	bl	101050 <_ZN4core3fmt2rt38_$LT$impl$u20$core..fmt..Arguments$GT$6new_v117h14894ab28573ab08E>
  100598:	f94003e0 	ldr	x0, [sp]
  10059c:	94000059 	bl	100700 <_ZN6kernel5print6_print17h8e54c67b9c3a9897E>
  1005a0:	14000001 	b	1005a4 <_RNvCsj4CZ6flxxfE_7___rustc17rust_begin_unwind+0x184>
  1005a4:	d503205f 	wfe
  1005a8:	17ffffff 	b	1005a4 <_RNvCsj4CZ6flxxfE_7___rustc17rust_begin_unwind+0x184>
  1005ac:	00000000 	udf	#0

00000000001005b0 <_ZN6kernel11kernel_init17h77a8270c2e17b1f1E>:
  1005b0:	d10443ff 	sub	sp, sp, #0x110
  1005b4:	a9107bfd 	stp	x29, x30, [sp, #256]
  1005b8:	d503201f 	nop
  1005bc:	10011368 	adr	x8, 102828 <memcpy+0x408>
  1005c0:	f9000fe8 	str	x8, [sp, #24]
  1005c4:	f9006be8 	str	x8, [sp, #208]
  1005c8:	52800228 	mov	w8, #0x11                  	// #17
  1005cc:	f90013e8 	str	x8, [sp, #32]
  1005d0:	f9006fe8 	str	x8, [sp, #216]
  1005d4:	d503201f 	nop
  1005d8:	100113c0 	adr	x0, 102850 <memcpy+0x430>
  1005dc:	9100a3e8 	add	x8, sp, #0x28
  1005e0:	f9000be8 	str	x8, [sp, #16]
  1005e4:	940002af 	bl	1010a0 <_ZN4core3fmt2rt38_$LT$impl$u20$core..fmt..Arguments$GT$9new_const17h5b12ba5f590e1555E>
  1005e8:	f9400be0 	ldr	x0, [sp, #16]
  1005ec:	94000045 	bl	100700 <_ZN6kernel5print6_print17h8e54c67b9c3a9897E>
  1005f0:	f9400fe0 	ldr	x0, [sp, #24]
  1005f4:	f94013e1 	ldr	x1, [sp, #32]
  1005f8:	52820008 	mov	w8, #0x1000                	// #4096
  1005fc:	72bfc408 	movk	w8, #0xfe20, lsl #16
  100600:	f90073e8 	str	x8, [sp, #224]
  100604:	f9007be0 	str	x0, [sp, #240]
  100608:	f9007fe1 	str	x1, [sp, #248]
  10060c:	9400005d 	bl	100780 <_ZN4core5slice4iter87_$LT$impl$u20$core..iter..traits..collect..IntoIterator$u20$for$u20$$RF$$u5b$T$u5d$$GT$9into_iter17h7f6d83970b3f90b8E>
  100610:	f9002fe0 	str	x0, [sp, #88]
  100614:	f90033e1 	str	x1, [sp, #96]
  100618:	14000001 	b	10061c <_ZN6kernel11kernel_init17h77a8270c2e17b1f1E+0x6c>
  10061c:	910163e0 	add	x0, sp, #0x58
  100620:	9400006c 	bl	1007d0 <_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17hc0f1ddbeebd88d57E>
  100624:	f90037e0 	str	x0, [sp, #104]
  100628:	f94037e8 	ldr	x8, [sp, #104]
  10062c:	b4000188 	cbz	x8, 10065c <_ZN6kernel11kernel_init17h77a8270c2e17b1f1E+0xac>
  100630:	14000001 	b	100634 <_ZN6kernel11kernel_init17h77a8270c2e17b1f1E+0x84>
  100634:	f94037e8 	ldr	x8, [sp, #104]
  100638:	39400101 	ldrb	w1, [x8]
  10063c:	3903bfe1 	strb	w1, [sp, #239]
  100640:	d503201f 	nop
  100644:	10011362 	adr	x2, 1028b0 <memcpy+0x490>
  100648:	52820008 	mov	w8, #0x1000                	// #4096
  10064c:	72bfc408 	movk	w8, #0xfe20, lsl #16
  100650:	2a0803e0 	mov	w0, w8
  100654:	94000013 	bl	1006a0 <_ZN4core3ptr14write_volatile17h657540de37370e83E>
  100658:	17fffff1 	b	10061c <_ZN6kernel11kernel_init17h77a8270c2e17b1f1E+0x6c>
  10065c:	d503201f 	nop
  100660:	10011040 	adr	x0, 102868 <memcpy+0x448>
  100664:	9101c3e8 	add	x8, sp, #0x70
  100668:	f90003e8 	str	x8, [sp]
  10066c:	9400028d 	bl	1010a0 <_ZN4core3fmt2rt38_$LT$impl$u20$core..fmt..Arguments$GT$9new_const17h5b12ba5f590e1555E>
  100670:	f94003e0 	ldr	x0, [sp]
  100674:	94000023 	bl	100700 <_ZN6kernel5print6_print17h8e54c67b9c3a9897E>
  100678:	d503201f 	nop
  10067c:	10011060 	adr	x0, 102888 <memcpy+0x468>
  100680:	910283e8 	add	x8, sp, #0xa0
  100684:	f90007e8 	str	x8, [sp, #8]
  100688:	94000286 	bl	1010a0 <_ZN4core3fmt2rt38_$LT$impl$u20$core..fmt..Arguments$GT$9new_const17h5b12ba5f590e1555E>
  10068c:	f94007e0 	ldr	x0, [sp, #8]
  100690:	d503201f 	nop
  100694:	10011021 	adr	x1, 102898 <memcpy+0x478>
  100698:	94000379 	bl	10147c <_ZN4core9panicking9panic_fmt17he0abcd7b553f82a4E>
  10069c:	00000000 	udf	#0

00000000001006a0 <_ZN4core3ptr14write_volatile17h657540de37370e83E>:
  1006a0:	d10103ff 	sub	sp, sp, #0x40
  1006a4:	f9001bfe 	str	x30, [sp, #48]
  1006a8:	f90007e2 	str	x2, [sp, #8]
  1006ac:	f9000be0 	str	x0, [sp, #16]
  1006b0:	2a0103e8 	mov	w8, w1
  1006b4:	b9001fe8 	str	w8, [sp, #28]
  1006b8:	f90013e0 	str	x0, [sp, #32]
  1006bc:	3900bfe1 	strb	w1, [sp, #47]
  1006c0:	14000001 	b	1006c4 <_ZN4core3ptr14write_volatile17h657540de37370e83E+0x24>
  1006c4:	f94007e2 	ldr	x2, [sp, #8]
  1006c8:	f9400be0 	ldr	x0, [sp, #16]
  1006cc:	52800028 	mov	w8, #0x1                   	// #1
  1006d0:	2a0803e1 	mov	w1, w8
  1006d4:	94000183 	bl	100ce0 <_ZN4core3ptr14write_volatile18precondition_check17hd64ba5632a82572dE>
  1006d8:	14000001 	b	1006dc <_ZN4core3ptr14write_volatile17h657540de37370e83E+0x3c>
  1006dc:	b9401fe8 	ldr	w8, [sp, #28]
  1006e0:	f9400be9 	ldr	x9, [sp, #16]
  1006e4:	39000128 	strb	w8, [x9]
  1006e8:	f9401bfe 	ldr	x30, [sp, #48]
  1006ec:	910103ff 	add	sp, sp, #0x40
  1006f0:	d65f03c0 	ret
	...

0000000000100700 <_ZN6kernel5print6_print17h8e54c67b9c3a9897E>:
  100700:	d10183ff 	sub	sp, sp, #0x60
  100704:	f9002bfe 	str	x30, [sp, #80]
  100708:	f90003e0 	str	x0, [sp]
  10070c:	97fffe59 	bl	100070 <_ZN6kernel7console7console17h7b9c3115d254047fE>
  100710:	f94003e1 	ldr	x1, [sp]
  100714:	52800608 	mov	w8, #0x30                  	// #48
  100718:	2a0803e2 	mov	w2, w8
  10071c:	910063e0 	add	x0, sp, #0x18
  100720:	f90007e0 	str	x0, [sp, #8]
  100724:	9400073f 	bl	102420 <memcpy>
  100728:	f94007e1 	ldr	x1, [sp, #8]
  10072c:	91005fe0 	add	x0, sp, #0x17
  100730:	9400028c 	bl	101160 <_ZN4core3fmt5Write9write_fmt17hc3b32fa11bfef9e3E>
  100734:	39013be0 	strb	w0, [sp, #78]
  100738:	39413be8 	ldrb	w8, [sp, #78]
  10073c:	36000188 	tbz	w8, #0, 10076c <_ZN6kernel5print6_print17h8e54c67b9c3a9897E+0x6c>
  100740:	14000001 	b	100744 <_ZN6kernel5print6_print17h8e54c67b9c3a9897E+0x44>
  100744:	d503201f 	nop
  100748:	10010d00 	adr	x0, 1028e8 <memcpy+0x4c8>
  10074c:	d503201f 	nop
  100750:	10010bc3 	adr	x3, 1028c8 <memcpy+0x4a8>
  100754:	d503201f 	nop
  100758:	10010e04 	adr	x4, 102918 <memcpy+0x4f8>
  10075c:	52800568 	mov	w8, #0x2b                  	// #43
  100760:	2a0803e1 	mov	w1, w8
  100764:	91013fe2 	add	x2, sp, #0x4f
  100768:	9400035e 	bl	1014e0 <_ZN4core6result13unwrap_failed17h47f3573da30e25caE>
  10076c:	f9402bfe 	ldr	x30, [sp, #80]
  100770:	910183ff 	add	sp, sp, #0x60
  100774:	d65f03c0 	ret
	...

0000000000100780 <_ZN4core5slice4iter87_$LT$impl$u20$core..iter..traits..collect..IntoIterator$u20$for$u20$$RF$$u5b$T$u5d$$GT$9into_iter17h7f6d83970b3f90b8E>:
  100780:	d10143ff 	sub	sp, sp, #0x50
  100784:	f90003e1 	str	x1, [sp]
  100788:	f90007e0 	str	x0, [sp, #8]
  10078c:	f9000fe0 	str	x0, [sp, #24]
  100790:	f90013e1 	str	x1, [sp, #32]
  100794:	f90017e1 	str	x1, [sp, #40]
  100798:	f9001be0 	str	x0, [sp, #48]
  10079c:	f9001fe1 	str	x1, [sp, #56]
  1007a0:	f90023e0 	str	x0, [sp, #64]
  1007a4:	14000001 	b	1007a8 <_ZN4core5slice4iter87_$LT$impl$u20$core..iter..traits..collect..IntoIterator$u20$for$u20$$RF$$u5b$T$u5d$$GT$9into_iter17h7f6d83970b3f90b8E+0x28>
  1007a8:	f94007e8 	ldr	x8, [sp, #8]
  1007ac:	f94003e9 	ldr	x9, [sp]
  1007b0:	f90027e8 	str	x8, [sp, #72]
  1007b4:	8b090108 	add	x8, x8, x9
  1007b8:	f9000be8 	str	x8, [sp, #16]
  1007bc:	14000001 	b	1007c0 <_ZN4core5slice4iter87_$LT$impl$u20$core..iter..traits..collect..IntoIterator$u20$for$u20$$RF$$u5b$T$u5d$$GT$9into_iter17h7f6d83970b3f90b8E+0x40>
  1007c0:	f94007e0 	ldr	x0, [sp, #8]
  1007c4:	f9400be1 	ldr	x1, [sp, #16]
  1007c8:	910143ff 	add	sp, sp, #0x50
  1007cc:	d65f03c0 	ret

00000000001007d0 <_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17hc0f1ddbeebd88d57E>:
  1007d0:	d101c3ff 	sub	sp, sp, #0x70
  1007d4:	f90007e0 	str	x0, [sp, #8]
  1007d8:	f9001fe0 	str	x0, [sp, #56]
  1007dc:	52800028 	mov	w8, #0x1                   	// #1
  1007e0:	f90023e8 	str	x8, [sp, #64]
  1007e4:	f90027e8 	str	x8, [sp, #72]
  1007e8:	f9400008 	ldr	x8, [x0]
  1007ec:	f90013e8 	str	x8, [sp, #32]
  1007f0:	f9400408 	ldr	x8, [x0, #8]
  1007f4:	aa0803e9 	mov	x9, x8
  1007f8:	f9000be9 	str	x9, [sp, #16]
  1007fc:	f9002be8 	str	x8, [sp, #80]
  100800:	14000001 	b	100804 <_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17hc0f1ddbeebd88d57E+0x34>
  100804:	f9400be8 	ldr	x8, [sp, #16]
  100808:	910083e9 	add	x9, sp, #0x20
  10080c:	f9002fe9 	str	x9, [sp, #88]
  100810:	f90017e8 	str	x8, [sp, #40]
  100814:	9100a3e8 	add	x8, sp, #0x28
  100818:	f90033e8 	str	x8, [sp, #96]
  10081c:	f94013e8 	ldr	x8, [sp, #32]
  100820:	f94017e9 	ldr	x9, [sp, #40]
  100824:	eb090108 	subs	x8, x8, x9
  100828:	540000e0 	b.eq	100844 <_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17hc0f1ddbeebd88d57E+0x74>  // b.none
  10082c:	14000001 	b	100830 <_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17hc0f1ddbeebd88d57E+0x60>
  100830:	f94007e9 	ldr	x9, [sp, #8]
  100834:	f94013e8 	ldr	x8, [sp, #32]
  100838:	91000508 	add	x8, x8, #0x1
  10083c:	f9000128 	str	x8, [x9]
  100840:	14000004 	b	100850 <_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17hc0f1ddbeebd88d57E+0x80>
  100844:	aa1f03e8 	mov	x8, xzr
  100848:	f9000fe8 	str	x8, [sp, #24]
  10084c:	1400000b 	b	100878 <_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17hc0f1ddbeebd88d57E+0xa8>
  100850:	f94013e8 	ldr	x8, [sp, #32]
  100854:	f9001be8 	str	x8, [sp, #48]
  100858:	9100c3e8 	add	x8, sp, #0x30
  10085c:	f90037e8 	str	x8, [sp, #104]
  100860:	f94013e8 	ldr	x8, [sp, #32]
  100864:	f9000fe8 	str	x8, [sp, #24]
  100868:	14000001 	b	10086c <_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17hc0f1ddbeebd88d57E+0x9c>
  10086c:	f9400fe0 	ldr	x0, [sp, #24]
  100870:	9101c3ff 	add	sp, sp, #0x70
  100874:	d65f03c0 	ret
  100878:	17fffffd 	b	10086c <_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17hc0f1ddbeebd88d57E+0x9c>
  10087c:	00000000 	udf	#0

0000000000100880 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE>:
  100880:	d10283ff 	sub	sp, sp, #0xa0
  100884:	f90007e0 	str	x0, [sp, #8]
  100888:	12001c28 	and	w8, w1, #0xff
  10088c:	f90043e0 	str	x0, [sp, #128]
  100890:	39023fe1 	strb	w1, [sp, #143]
  100894:	d503201f 	nop
  100898:	10010689 	adr	x9, 102968 <memcpy+0x548>
  10089c:	f9004be9 	str	x9, [sp, #144]
  1008a0:	d503201f 	nop
  1008a4:	100107e9 	adr	x9, 1029a0 <memcpy+0x580>
  1008a8:	f9004fe9 	str	x9, [sp, #152]
  1008ac:	2a0103e9 	mov	w9, w1
  1008b0:	92401d29 	and	x9, x9, #0xff
  1008b4:	f9000be9 	str	x9, [sp, #16]
  1008b8:	34000208 	cbz	w8, 1008f8 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0x78>
  1008bc:	14000001 	b	1008c0 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0x40>
  1008c0:	f9400be8 	ldr	x8, [sp, #16]
  1008c4:	f1000508 	subs	x8, x8, #0x1
  1008c8:	54000200 	b.eq	100908 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0x88>  // b.none
  1008cc:	14000001 	b	1008d0 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0x50>
  1008d0:	f9400be8 	ldr	x8, [sp, #16]
  1008d4:	f1000908 	subs	x8, x8, #0x2
  1008d8:	540003e0 	b.eq	100954 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0xd4>  // b.none
  1008dc:	14000001 	b	1008e0 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0x60>
  1008e0:	f9400be8 	ldr	x8, [sp, #16]
  1008e4:	f1000d08 	subs	x8, x8, #0x3
  1008e8:	540003e0 	b.eq	100964 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0xe4>  // b.none
  1008ec:	14000001 	b	1008f0 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0x70>
  1008f0:	14000030 	b	1009b0 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0x130>
  1008f4:	d4200020 	brk	#0x1
  1008f8:	f94007e8 	ldr	x8, [sp, #8]
  1008fc:	39400108 	ldrb	w8, [x8]
  100900:	39007fe8 	strb	w8, [sp, #31]
  100904:	1400002f 	b	1009c0 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0x140>
  100908:	d503201f 	nop
  10090c:	100104a8 	adr	x8, 1029a0 <memcpy+0x580>
  100910:	f90013e8 	str	x8, [sp, #32]
  100914:	52800028 	mov	w8, #0x1                   	// #1
  100918:	f90017e8 	str	x8, [sp, #40]
  10091c:	d503201f 	nop
  100920:	10010488 	adr	x8, 1029b0 <memcpy+0x590>
  100924:	f9400109 	ldr	x9, [x8]
  100928:	f9400508 	ldr	x8, [x8, #8]
  10092c:	f90023e9 	str	x9, [sp, #64]
  100930:	f90027e8 	str	x8, [sp, #72]
  100934:	52800108 	mov	w8, #0x8                   	// #8
  100938:	f9001be8 	str	x8, [sp, #48]
  10093c:	aa1f03e8 	mov	x8, xzr
  100940:	f9001fe8 	str	x8, [sp, #56]
  100944:	d503201f 	nop
  100948:	100103c1 	adr	x1, 1029c0 <memcpy+0x5a0>
  10094c:	910083e0 	add	x0, sp, #0x20
  100950:	940002cb 	bl	10147c <_ZN4core9panicking9panic_fmt17he0abcd7b553f82a4E>
  100954:	f94007e8 	ldr	x8, [sp, #8]
  100958:	08dffd08 	ldarb	w8, [x8]
  10095c:	39007fe8 	strb	w8, [sp, #31]
  100960:	14000018 	b	1009c0 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0x140>
  100964:	d503201f 	nop
  100968:	10010008 	adr	x8, 102968 <memcpy+0x548>
  10096c:	f9002be8 	str	x8, [sp, #80]
  100970:	52800028 	mov	w8, #0x1                   	// #1
  100974:	f9002fe8 	str	x8, [sp, #88]
  100978:	d503201f 	nop
  10097c:	100101a8 	adr	x8, 1029b0 <memcpy+0x590>
  100980:	f9400109 	ldr	x9, [x8]
  100984:	f9400508 	ldr	x8, [x8, #8]
  100988:	f9003be9 	str	x9, [sp, #112]
  10098c:	f9003fe8 	str	x8, [sp, #120]
  100990:	52800108 	mov	w8, #0x8                   	// #8
  100994:	f90033e8 	str	x8, [sp, #96]
  100998:	aa1f03e8 	mov	x8, xzr
  10099c:	f90037e8 	str	x8, [sp, #104]
  1009a0:	d503201f 	nop
  1009a4:	100101a1 	adr	x1, 1029d8 <memcpy+0x5b8>
  1009a8:	910143e0 	add	x0, sp, #0x50
  1009ac:	940002b4 	bl	10147c <_ZN4core9panicking9panic_fmt17he0abcd7b553f82a4E>
  1009b0:	f94007e8 	ldr	x8, [sp, #8]
  1009b4:	08dffd08 	ldarb	w8, [x8]
  1009b8:	39007fe8 	strb	w8, [sp, #31]
  1009bc:	14000001 	b	1009c0 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE+0x140>
  1009c0:	39407fe0 	ldrb	w0, [sp, #31]
  1009c4:	910283ff 	add	sp, sp, #0xa0
  1009c8:	d65f03c0 	ret
  1009cc:	00000000 	udf	#0

00000000001009d0 <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE>:
  1009d0:	d10283ff 	sub	sp, sp, #0xa0
  1009d4:	f90007e0 	str	x0, [sp, #8]
  1009d8:	12001c48 	and	w8, w2, #0xff
  1009dc:	2a0103e9 	mov	w9, w1
  1009e0:	b90017e9 	str	w9, [sp, #20]
  1009e4:	f90043e0 	str	x0, [sp, #128]
  1009e8:	39023be1 	strb	w1, [sp, #142]
  1009ec:	39023fe2 	strb	w2, [sp, #143]
  1009f0:	d503201f 	nop
  1009f4:	100101a9 	adr	x9, 102a28 <memcpy+0x608>
  1009f8:	f9004be9 	str	x9, [sp, #144]
  1009fc:	d503201f 	nop
  100a00:	10010349 	adr	x9, 102a68 <memcpy+0x648>
  100a04:	f9004fe9 	str	x9, [sp, #152]
  100a08:	2a0203e9 	mov	w9, w2
  100a0c:	92401d29 	and	x9, x9, #0xff
  100a10:	f9000fe9 	str	x9, [sp, #24]
  100a14:	34000208 	cbz	w8, 100a54 <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0x84>
  100a18:	14000001 	b	100a1c <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0x4c>
  100a1c:	f9400fe8 	ldr	x8, [sp, #24]
  100a20:	f1000508 	subs	x8, x8, #0x1
  100a24:	54000200 	b.eq	100a64 <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0x94>  // b.none
  100a28:	14000001 	b	100a2c <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0x5c>
  100a2c:	f9400fe8 	ldr	x8, [sp, #24]
  100a30:	f1000908 	subs	x8, x8, #0x2
  100a34:	54000200 	b.eq	100a74 <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0xa4>  // b.none
  100a38:	14000001 	b	100a3c <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0x6c>
  100a3c:	f9400fe8 	ldr	x8, [sp, #24]
  100a40:	f1000d08 	subs	x8, x8, #0x3
  100a44:	540003e0 	b.eq	100ac0 <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0xf0>  // b.none
  100a48:	14000001 	b	100a4c <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0x7c>
  100a4c:	14000030 	b	100b0c <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0x13c>
  100a50:	d4200020 	brk	#0x1
  100a54:	b94017e8 	ldr	w8, [sp, #20]
  100a58:	f94007e9 	ldr	x9, [sp, #8]
  100a5c:	39000128 	strb	w8, [x9]
  100a60:	1400002f 	b	100b1c <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0x14c>
  100a64:	b94017e8 	ldr	w8, [sp, #20]
  100a68:	f94007e9 	ldr	x9, [sp, #8]
  100a6c:	089ffd28 	stlrb	w8, [x9]
  100a70:	1400002b 	b	100b1c <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0x14c>
  100a74:	d503201f 	nop
  100a78:	1000ff88 	adr	x8, 102a68 <memcpy+0x648>
  100a7c:	f90013e8 	str	x8, [sp, #32]
  100a80:	52800028 	mov	w8, #0x1                   	// #1
  100a84:	f90017e8 	str	x8, [sp, #40]
  100a88:	d503201f 	nop
  100a8c:	1000f928 	adr	x8, 1029b0 <memcpy+0x590>
  100a90:	f9400109 	ldr	x9, [x8]
  100a94:	f9400508 	ldr	x8, [x8, #8]
  100a98:	f90023e9 	str	x9, [sp, #64]
  100a9c:	f90027e8 	str	x8, [sp, #72]
  100aa0:	52800108 	mov	w8, #0x8                   	// #8
  100aa4:	f9001be8 	str	x8, [sp, #48]
  100aa8:	aa1f03e8 	mov	x8, xzr
  100aac:	f9001fe8 	str	x8, [sp, #56]
  100ab0:	d503201f 	nop
  100ab4:	1000fe21 	adr	x1, 102a78 <memcpy+0x658>
  100ab8:	910083e0 	add	x0, sp, #0x20
  100abc:	94000270 	bl	10147c <_ZN4core9panicking9panic_fmt17he0abcd7b553f82a4E>
  100ac0:	d503201f 	nop
  100ac4:	1000fb28 	adr	x8, 102a28 <memcpy+0x608>
  100ac8:	f9002be8 	str	x8, [sp, #80]
  100acc:	52800028 	mov	w8, #0x1                   	// #1
  100ad0:	f9002fe8 	str	x8, [sp, #88]
  100ad4:	d503201f 	nop
  100ad8:	1000f6c8 	adr	x8, 1029b0 <memcpy+0x590>
  100adc:	f9400109 	ldr	x9, [x8]
  100ae0:	f9400508 	ldr	x8, [x8, #8]
  100ae4:	f9003be9 	str	x9, [sp, #112]
  100ae8:	f9003fe8 	str	x8, [sp, #120]
  100aec:	52800108 	mov	w8, #0x8                   	// #8
  100af0:	f90033e8 	str	x8, [sp, #96]
  100af4:	aa1f03e8 	mov	x8, xzr
  100af8:	f90037e8 	str	x8, [sp, #104]
  100afc:	d503201f 	nop
  100b00:	1000fc81 	adr	x1, 102a90 <memcpy+0x670>
  100b04:	910143e0 	add	x0, sp, #0x50
  100b08:	9400025d 	bl	10147c <_ZN4core9panicking9panic_fmt17he0abcd7b553f82a4E>
  100b0c:	b94017e8 	ldr	w8, [sp, #20]
  100b10:	f94007e9 	ldr	x9, [sp, #8]
  100b14:	089ffd28 	stlrb	w8, [x9]
  100b18:	14000001 	b	100b1c <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE+0x14c>
  100b1c:	910283ff 	add	sp, sp, #0xa0
  100b20:	d65f03c0 	ret
	...

0000000000100b30 <_ZN4core3fmt2rt8Argument11new_display17h36e2d2965d44359cE>:
  100b30:	d10083ff 	sub	sp, sp, #0x20
  100b34:	aa0803e9 	mov	x9, x8
  100b38:	f9000fe0 	str	x0, [sp, #24]
  100b3c:	f90007e0 	str	x0, [sp, #8]
  100b40:	d503201f 	nop
  100b44:	1000b0e8 	adr	x8, 102160 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$3fmt17h47588a46960d8abdE>
  100b48:	f9000be8 	str	x8, [sp, #16]
  100b4c:	f94007e8 	ldr	x8, [sp, #8]
  100b50:	f9400bea 	ldr	x10, [sp, #16]
  100b54:	f900052a 	str	x10, [x9, #8]
  100b58:	f9000128 	str	x8, [x9]
  100b5c:	910083ff 	add	sp, sp, #0x20
  100b60:	d65f03c0 	ret
	...

0000000000100b70 <_ZN4core3fmt2rt8Argument11new_display17hcc96690f4d5faa00E>:
  100b70:	d10083ff 	sub	sp, sp, #0x20
  100b74:	aa0803e9 	mov	x9, x8
  100b78:	f9000fe0 	str	x0, [sp, #24]
  100b7c:	f90007e0 	str	x0, [sp, #8]
  100b80:	d503201f 	nop
  100b84:	100024e8 	adr	x8, 101020 <_ZN44_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$3fmt17hd1a74e52649a4ba4E>
  100b88:	f9000be8 	str	x8, [sp, #16]
  100b8c:	f94007e8 	ldr	x8, [sp, #8]
  100b90:	f9400bea 	ldr	x10, [sp, #16]
  100b94:	f900052a 	str	x10, [x9, #8]
  100b98:	f9000128 	str	x8, [x9]
  100b9c:	910083ff 	add	sp, sp, #0x20
  100ba0:	d65f03c0 	ret
	...

0000000000100bb0 <_ZN4core3fmt2rt8Argument11new_display17hdc61416f59108bccE>:
  100bb0:	d10083ff 	sub	sp, sp, #0x20
  100bb4:	aa0803e9 	mov	x9, x8
  100bb8:	f9000fe0 	str	x0, [sp, #24]
  100bbc:	f90007e0 	str	x0, [sp, #8]
  100bc0:	d503201f 	nop
  100bc4:	10000368 	adr	x8, 100c30 <_ZN76_$LT$core..panic..panic_info..PanicMessage$u20$as$u20$core..fmt..Display$GT$3fmt17h23176e130d3b6ba5E>
  100bc8:	f9000be8 	str	x8, [sp, #16]
  100bcc:	f94007e8 	ldr	x8, [sp, #8]
  100bd0:	f9400bea 	ldr	x10, [sp, #16]
  100bd4:	f900052a 	str	x10, [x9, #8]
  100bd8:	f9000128 	str	x8, [x9]
  100bdc:	910083ff 	add	sp, sp, #0x20
  100be0:	d65f03c0 	ret
	...

0000000000100bf0 <_ZN4core5panic10panic_info9PanicInfo7message17h1cecc4a7055a520dE>:
  100bf0:	d10043ff 	sub	sp, sp, #0x10
  100bf4:	f90007e0 	str	x0, [sp, #8]
  100bf8:	f9400000 	ldr	x0, [x0]
  100bfc:	910043ff 	add	sp, sp, #0x10
  100c00:	d65f03c0 	ret
	...

0000000000100c10 <_ZN4core5panic10panic_info9PanicInfo8location17hcc32ca8b683da1a0E>:
  100c10:	d10043ff 	sub	sp, sp, #0x10
  100c14:	f90007e0 	str	x0, [sp, #8]
  100c18:	f9400400 	ldr	x0, [x0, #8]
  100c1c:	910043ff 	add	sp, sp, #0x10
  100c20:	d65f03c0 	ret
	...

0000000000100c30 <_ZN76_$LT$core..panic..panic_info..PanicMessage$u20$as$u20$core..fmt..Display$GT$3fmt17h23176e130d3b6ba5E>:
  100c30:	d10183ff 	sub	sp, sp, #0x60
  100c34:	f9002bfe 	str	x30, [sp, #80]
  100c38:	f90007e1 	str	x1, [sp, #8]
  100c3c:	f90023e0 	str	x0, [sp, #64]
  100c40:	f90027e1 	str	x1, [sp, #72]
  100c44:	f9400001 	ldr	x1, [x0]
  100c48:	52800608 	mov	w8, #0x30                  	// #48
  100c4c:	2a0803e2 	mov	w2, w8
  100c50:	910043e0 	add	x0, sp, #0x10
  100c54:	f90003e0 	str	x0, [sp]
  100c58:	940005f2 	bl	102420 <memcpy>
  100c5c:	f94003e1 	ldr	x1, [sp]
  100c60:	f94007e0 	ldr	x0, [sp, #8]
  100c64:	9400019b 	bl	1012d0 <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E>
  100c68:	f9402bfe 	ldr	x30, [sp, #80]
  100c6c:	910183ff 	add	sp, sp, #0x60
  100c70:	d65f03c0 	ret
	...

0000000000100c80 <_ZN4core4sync6atomic10AtomicBool4load17hb13cf2a42cb0b89aE>:
  100c80:	d100c3ff 	sub	sp, sp, #0x30
  100c84:	f90013fe 	str	x30, [sp, #32]
  100c88:	f90007e0 	str	x0, [sp, #8]
  100c8c:	39005fe1 	strb	w1, [sp, #23]
  100c90:	f9000fe0 	str	x0, [sp, #24]
  100c94:	97fffefb 	bl	100880 <_ZN4core4sync6atomic11atomic_load17h1699060093bb3fcfE>
  100c98:	72001c08 	ands	w8, w0, #0xff
  100c9c:	1a9f07e0 	cset	w0, ne	// ne = any
  100ca0:	f94013fe 	ldr	x30, [sp, #32]
  100ca4:	9100c3ff 	add	sp, sp, #0x30
  100ca8:	d65f03c0 	ret
  100cac:	00000000 	udf	#0

0000000000100cb0 <_ZN4core4sync6atomic10AtomicBool5store17h7aa90eab02b742ecE>:
  100cb0:	d100c3ff 	sub	sp, sp, #0x30
  100cb4:	f90013fe 	str	x30, [sp, #32]
  100cb8:	f90007e0 	str	x0, [sp, #8]
  100cbc:	39005be1 	strb	w1, [sp, #22]
  100cc0:	39005fe2 	strb	w2, [sp, #23]
  100cc4:	f9000fe0 	str	x0, [sp, #24]
  100cc8:	97ffff42 	bl	1009d0 <_ZN4core4sync6atomic12atomic_store17h1270fd9e202bee7fE>
  100ccc:	f94013fe 	ldr	x30, [sp, #32]
  100cd0:	9100c3ff 	add	sp, sp, #0x30
  100cd4:	d65f03c0 	ret
	...

0000000000100ce0 <_ZN4core3ptr14write_volatile18precondition_check17hd64ba5632a82572dE>:
  100ce0:	d10343ff 	sub	sp, sp, #0xd0
  100ce4:	f90007e2 	str	x2, [sp, #8]
  100ce8:	f9000be1 	str	x1, [sp, #16]
  100cec:	f9000fe0 	str	x0, [sp, #24]
  100cf0:	f9004be0 	str	x0, [sp, #144]
  100cf4:	f9004fe1 	str	x1, [sp, #152]
  100cf8:	d503201f 	nop
  100cfc:	1000ed68 	adr	x8, 102aa8 <memcpy+0x688>
  100d00:	f90053e8 	str	x8, [sp, #160]
  100d04:	52801ae8 	mov	w8, #0xd7                  	// #215
  100d08:	f90057e8 	str	x8, [sp, #168]
  100d0c:	d503201f 	nop
  100d10:	1000f508 	adr	x8, 102bb0 <memcpy+0x790>
  100d14:	f9005be8 	str	x8, [sp, #176]
  100d18:	f9005fe0 	str	x0, [sp, #184]
  100d1c:	d341fc28 	lsr	x8, x1, #1
  100d20:	9200f108 	and	x8, x8, #0x5555555555555555
  100d24:	eb080029 	subs	x9, x1, x8
  100d28:	9200e528 	and	x8, x9, #0x3333333333333333
  100d2c:	d342fd29 	lsr	x9, x9, #2
  100d30:	9200e529 	and	x9, x9, #0x3333333333333333
  100d34:	8b090108 	add	x8, x8, x9
  100d38:	8b481108 	add	x8, x8, x8, lsr #4
  100d3c:	9200cd08 	and	x8, x8, #0xf0f0f0f0f0f0f0f
  100d40:	b200c3e9 	mov	x9, #0x101010101010101     	// #72340172838076673
  100d44:	9b097d08 	mul	x8, x8, x9
  100d48:	d378fd08 	lsr	x8, x8, #56
  100d4c:	b900c7e8 	str	w8, [sp, #196]
  100d50:	b940c7e8 	ldr	w8, [sp, #196]
  100d54:	71000508 	subs	w8, w8, #0x1
  100d58:	54000101 	b.ne	100d78 <_ZN4core3ptr14write_volatile18precondition_check17hd64ba5632a82572dE+0x98>  // b.any
  100d5c:	14000001 	b	100d60 <_ZN4core3ptr14write_volatile18precondition_check17hd64ba5632a82572dE+0x80>
  100d60:	f9400fe8 	ldr	x8, [sp, #24]
  100d64:	f9400be9 	ldr	x9, [sp, #16]
  100d68:	f1000529 	subs	x9, x9, #0x1
  100d6c:	8a090108 	and	x8, x8, x9
  100d70:	b40002a8 	cbz	x8, 100dc4 <_ZN4core3ptr14write_volatile18precondition_check17hd64ba5632a82572dE+0xe4>
  100d74:	14000016 	b	100dcc <_ZN4core3ptr14write_volatile18precondition_check17hd64ba5632a82572dE+0xec>
  100d78:	d503201f 	nop
  100d7c:	1000f1a8 	adr	x8, 102bb0 <memcpy+0x790>
  100d80:	f90033e8 	str	x8, [sp, #96]
  100d84:	52800028 	mov	w8, #0x1                   	// #1
  100d88:	f90037e8 	str	x8, [sp, #104]
  100d8c:	d503201f 	nop
  100d90:	1000e108 	adr	x8, 1029b0 <memcpy+0x590>
  100d94:	f9400109 	ldr	x9, [x8]
  100d98:	f9400508 	ldr	x8, [x8, #8]
  100d9c:	f90043e9 	str	x9, [sp, #128]
  100da0:	f90047e8 	str	x8, [sp, #136]
  100da4:	52800108 	mov	w8, #0x8                   	// #8
  100da8:	f9003be8 	str	x8, [sp, #112]
  100dac:	aa1f03e8 	mov	x8, xzr
  100db0:	f9003fe8 	str	x8, [sp, #120]
  100db4:	d503201f 	nop
  100db8:	1000f041 	adr	x1, 102bc0 <memcpy+0x7a0>
  100dbc:	910183e0 	add	x0, sp, #0x60
  100dc0:	940001af 	bl	10147c <_ZN4core9panicking9panic_fmt17he0abcd7b553f82a4E>
  100dc4:	910343ff 	add	sp, sp, #0xd0
  100dc8:	d65f03c0 	ret
  100dcc:	f94007e2 	ldr	x2, [sp, #8]
  100dd0:	d503201f 	nop
  100dd4:	1000e6a8 	adr	x8, 102aa8 <memcpy+0x688>
  100dd8:	f9002be8 	str	x8, [sp, #80]
  100ddc:	52801ae8 	mov	w8, #0xd7                  	// #215
  100de0:	f9002fe8 	str	x8, [sp, #88]
  100de4:	910143e8 	add	x8, sp, #0x50
  100de8:	f90067e8 	str	x8, [sp, #200]
  100dec:	f90013e8 	str	x8, [sp, #32]
  100df0:	52800028 	mov	w8, #0x1                   	// #1
  100df4:	f90017e8 	str	x8, [sp, #40]
  100df8:	d503201f 	nop
  100dfc:	1000dda8 	adr	x8, 1029b0 <memcpy+0x590>
  100e00:	f9400109 	ldr	x9, [x8]
  100e04:	f9400508 	ldr	x8, [x8, #8]
  100e08:	f90023e9 	str	x9, [sp, #64]
  100e0c:	f90027e8 	str	x8, [sp, #72]
  100e10:	52800108 	mov	w8, #0x8                   	// #8
  100e14:	f9001be8 	str	x8, [sp, #48]
  100e18:	aa1f03e8 	mov	x8, xzr
  100e1c:	f9001fe8 	str	x8, [sp, #56]
  100e20:	910083e0 	add	x0, sp, #0x20
  100e24:	2a1f03e1 	mov	w1, wzr
  100e28:	9400019d 	bl	10149c <_ZN4core9panicking18panic_nounwind_fmt17h691add17a756e4a8E>
  100e2c:	00000000 	udf	#0

0000000000100e30 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE>:
  100e30:	d10483ff 	sub	sp, sp, #0x120
  100e34:	f9008bfd 	str	x29, [sp, #272]
  100e38:	f9000fe4 	str	x4, [sp, #24]
  100e3c:	f90013e3 	str	x3, [sp, #32]
  100e40:	f90017e2 	str	x2, [sp, #40]
  100e44:	f9001be1 	str	x1, [sp, #48]
  100e48:	f9001fe0 	str	x0, [sp, #56]
  100e4c:	f9005fe0 	str	x0, [sp, #184]
  100e50:	f90063e1 	str	x1, [sp, #192]
  100e54:	f90067e2 	str	x2, [sp, #200]
  100e58:	f9006be3 	str	x3, [sp, #208]
  100e5c:	d503201f 	nop
  100e60:	1000ebc8 	adr	x8, 102bd8 <memcpy+0x7b8>
  100e64:	f9006fe8 	str	x8, [sp, #216]
  100e68:	52802368 	mov	w8, #0x11b                 	// #283
  100e6c:	f90073e8 	str	x8, [sp, #224]
  100e70:	2a1f03e8 	mov	w8, wzr
  100e74:	3903bfe8 	strb	w8, [sp, #239]
  100e78:	d503201f 	nop
  100e7c:	1000f528 	adr	x8, 102d20 <memcpy+0x900>
  100e80:	f9007be8 	str	x8, [sp, #240]
  100e84:	f9007fe0 	str	x0, [sp, #248]
  100e88:	d341fc48 	lsr	x8, x2, #1
  100e8c:	9200f108 	and	x8, x8, #0x5555555555555555
  100e90:	eb080049 	subs	x9, x2, x8
  100e94:	9200e528 	and	x8, x9, #0x3333333333333333
  100e98:	d342fd29 	lsr	x9, x9, #2
  100e9c:	9200e529 	and	x9, x9, #0x3333333333333333
  100ea0:	8b090108 	add	x8, x8, x9
  100ea4:	8b481108 	add	x8, x8, x8, lsr #4
  100ea8:	9200cd08 	and	x8, x8, #0xf0f0f0f0f0f0f0f
  100eac:	b200c3e9 	mov	x9, #0x101010101010101     	// #72340172838076673
  100eb0:	9b097d08 	mul	x8, x8, x9
  100eb4:	d378fd08 	lsr	x8, x8, #56
  100eb8:	b90107e8 	str	w8, [sp, #260]
  100ebc:	b94107e8 	ldr	w8, [sp, #260]
  100ec0:	71000508 	subs	w8, w8, #0x1
  100ec4:	54000141 	b.ne	100eec <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0xbc>  // b.any
  100ec8:	14000001 	b	100ecc <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x9c>
  100ecc:	f9401fe8 	ldr	x8, [sp, #56]
  100ed0:	f94017e9 	ldr	x9, [sp, #40]
  100ed4:	aa0803ea 	mov	x10, x8
  100ed8:	f9000bea 	str	x10, [sp, #16]
  100edc:	f1000529 	subs	x9, x9, #0x1
  100ee0:	8a090108 	and	x8, x8, x9
  100ee4:	b40002a8 	cbz	x8, 100f38 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x108>
  100ee8:	14000017 	b	100f44 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x114>
  100eec:	d503201f 	nop
  100ef0:	1000f188 	adr	x8, 102d20 <memcpy+0x900>
  100ef4:	f90043e8 	str	x8, [sp, #128]
  100ef8:	52800028 	mov	w8, #0x1                   	// #1
  100efc:	f90047e8 	str	x8, [sp, #136]
  100f00:	d503201f 	nop
  100f04:	1000d568 	adr	x8, 1029b0 <memcpy+0x590>
  100f08:	f9400109 	ldr	x9, [x8]
  100f0c:	f9400508 	ldr	x8, [x8, #8]
  100f10:	f90053e9 	str	x9, [sp, #160]
  100f14:	f90057e8 	str	x8, [sp, #168]
  100f18:	52800108 	mov	w8, #0x8                   	// #8
  100f1c:	f9004be8 	str	x8, [sp, #144]
  100f20:	aa1f03e8 	mov	x8, xzr
  100f24:	f9004fe8 	str	x8, [sp, #152]
  100f28:	d503201f 	nop
  100f2c:	1000f0e1 	adr	x1, 102d48 <memcpy+0x928>
  100f30:	910203e0 	add	x0, sp, #0x80
  100f34:	94000152 	bl	10147c <_ZN4core9panicking9panic_fmt17he0abcd7b553f82a4E>
  100f38:	f9400be8 	ldr	x8, [sp, #16]
  100f3c:	b5000088 	cbnz	x8, 100f4c <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x11c>
  100f40:	14000002 	b	100f48 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x118>
  100f44:	14000001 	b	100f48 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x118>
  100f48:	1400001e 	b	100fc0 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x190>
  100f4c:	f9401be8 	ldr	x8, [sp, #48]
  100f50:	f1000109 	subs	x9, x8, #0x0
  100f54:	1a9f17e9 	cset	w9, eq	// eq = none
  100f58:	b9000fe9 	str	w9, [sp, #12]
  100f5c:	b50000a8 	cbnz	x8, 100f70 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x140>
  100f60:	14000001 	b	100f64 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x134>
  100f64:	92800008 	mov	x8, #0xffffffffffffffff    	// #-1
  100f68:	f9005be8 	str	x8, [sp, #176]
  100f6c:	14000004 	b	100f7c <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x14c>
  100f70:	b9400fe8 	ldr	w8, [sp, #12]
  100f74:	37000188 	tbnz	w8, #0, 100fa4 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x174>
  100f78:	14000006 	b	100f90 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x160>
  100f7c:	f94013e8 	ldr	x8, [sp, #32]
  100f80:	f9405be9 	ldr	x9, [sp, #176]
  100f84:	eb090108 	subs	x8, x8, x9
  100f88:	54000169 	b.ls	100fb4 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x184>  // b.plast
  100f8c:	14000009 	b	100fb0 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x180>
  100f90:	f9401be9 	ldr	x9, [sp, #48]
  100f94:	92f00008 	mov	x8, #0x7fffffffffffffff    	// #9223372036854775807
  100f98:	9ac90908 	udiv	x8, x8, x9
  100f9c:	f9005be8 	str	x8, [sp, #176]
  100fa0:	17fffff7 	b	100f7c <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x14c>
  100fa4:	d503201f 	nop
  100fa8:	1000ec40 	adr	x0, 102d30 <memcpy+0x910>
  100fac:	94000440 	bl	1020ac <_ZN4core9panicking11panic_const23panic_const_div_by_zero17h158efd72086473c9E>
  100fb0:	14000004 	b	100fc0 <_ZN4core5slice3raw18from_raw_parts_mut18precondition_check17hd2c8b60a491b24faE+0x190>
  100fb4:	f9408bfd 	ldr	x29, [sp, #272]
  100fb8:	910483ff 	add	sp, sp, #0x120
  100fbc:	d65f03c0 	ret
  100fc0:	f9400fe2 	ldr	x2, [sp, #24]
  100fc4:	d503201f 	nop
  100fc8:	1000e088 	adr	x8, 102bd8 <memcpy+0x7b8>
  100fcc:	f9003be8 	str	x8, [sp, #112]
  100fd0:	52802368 	mov	w8, #0x11b                 	// #283
  100fd4:	f9003fe8 	str	x8, [sp, #120]
  100fd8:	9101c3e8 	add	x8, sp, #0x70
  100fdc:	f90087e8 	str	x8, [sp, #264]
  100fe0:	f90023e8 	str	x8, [sp, #64]
  100fe4:	52800028 	mov	w8, #0x1                   	// #1
  100fe8:	f90027e8 	str	x8, [sp, #72]
  100fec:	d503201f 	nop
  100ff0:	1000ce08 	adr	x8, 1029b0 <memcpy+0x590>
  100ff4:	f9400109 	ldr	x9, [x8]
  100ff8:	f9400508 	ldr	x8, [x8, #8]
  100ffc:	f90033e9 	str	x9, [sp, #96]
  101000:	f90037e8 	str	x8, [sp, #104]
  101004:	52800108 	mov	w8, #0x8                   	// #8
  101008:	f9002be8 	str	x8, [sp, #80]
  10100c:	aa1f03e8 	mov	x8, xzr
  101010:	f9002fe8 	str	x8, [sp, #88]
  101014:	910103e0 	add	x0, sp, #0x40
  101018:	2a1f03e1 	mov	w1, wzr
  10101c:	94000120 	bl	10149c <_ZN4core9panicking18panic_nounwind_fmt17h691add17a756e4a8E>

0000000000101020 <_ZN44_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$3fmt17hd1a74e52649a4ba4E>:
  101020:	d10083ff 	sub	sp, sp, #0x20
  101024:	f9000bfe 	str	x30, [sp, #16]
  101028:	aa0103e2 	mov	x2, x1
  10102c:	aa0003e8 	mov	x8, x0
  101030:	f90003e8 	str	x8, [sp]
  101034:	f90007e2 	str	x2, [sp, #8]
  101038:	f9400100 	ldr	x0, [x8]
  10103c:	f9400501 	ldr	x1, [x8, #8]
  101040:	94000334 	bl	101d10 <_ZN42_$LT$str$u20$as$u20$core..fmt..Display$GT$3fmt17he7f1f5558b013409E>
  101044:	f9400bfe 	ldr	x30, [sp, #16]
  101048:	910083ff 	add	sp, sp, #0x20
  10104c:	d65f03c0 	ret

0000000000101050 <_ZN4core3fmt2rt38_$LT$impl$u20$core..fmt..Arguments$GT$6new_v117h14894ab28573ab08E>:
  101050:	d10043ff 	sub	sp, sp, #0x10
  101054:	aa0803e9 	mov	x9, x8
  101058:	f90003e0 	str	x0, [sp]
  10105c:	f90007e1 	str	x1, [sp, #8]
  101060:	f9000120 	str	x0, [x9]
  101064:	528000a8 	mov	w8, #0x5                   	// #5
  101068:	f9000528 	str	x8, [x9, #8]
  10106c:	d503201f 	nop
  101070:	1000ca08 	adr	x8, 1029b0 <memcpy+0x590>
  101074:	f940010a 	ldr	x10, [x8]
  101078:	f9400508 	ldr	x8, [x8, #8]
  10107c:	f900112a 	str	x10, [x9, #32]
  101080:	f9001528 	str	x8, [x9, #40]
  101084:	f9000921 	str	x1, [x9, #16]
  101088:	52800088 	mov	w8, #0x4                   	// #4
  10108c:	f9000d28 	str	x8, [x9, #24]
  101090:	910043ff 	add	sp, sp, #0x10
  101094:	d65f03c0 	ret
	...

00000000001010a0 <_ZN4core3fmt2rt38_$LT$impl$u20$core..fmt..Arguments$GT$9new_const17h5b12ba5f590e1555E>:
  1010a0:	d10043ff 	sub	sp, sp, #0x10
  1010a4:	aa0803e9 	mov	x9, x8
  1010a8:	f90007e0 	str	x0, [sp, #8]
  1010ac:	f9000120 	str	x0, [x9]
  1010b0:	52800028 	mov	w8, #0x1                   	// #1
  1010b4:	f9000528 	str	x8, [x9, #8]
  1010b8:	d503201f 	nop
  1010bc:	1000c7a8 	adr	x8, 1029b0 <memcpy+0x590>
  1010c0:	f940010a 	ldr	x10, [x8]
  1010c4:	f9400508 	ldr	x8, [x8, #8]
  1010c8:	f900112a 	str	x10, [x9, #32]
  1010cc:	f9001528 	str	x8, [x9, #40]
  1010d0:	52800108 	mov	w8, #0x8                   	// #8
  1010d4:	f9000928 	str	x8, [x9, #16]
  1010d8:	aa1f03e8 	mov	x8, xzr
  1010dc:	f9000d28 	str	x8, [x9, #24]
  1010e0:	910043ff 	add	sp, sp, #0x10
  1010e4:	d65f03c0 	ret
	...

00000000001010f0 <_ZN4core3fmt5Write10write_char17h86d3b6b784771c6bE>:
  1010f0:	d10183ff 	sub	sp, sp, #0x60
  1010f4:	f9002bfe 	str	x30, [sp, #80]
  1010f8:	b90007e1 	str	w1, [sp, #4]
  1010fc:	aa0003e8 	mov	x8, x0
  101100:	b94007e0 	ldr	w0, [sp, #4]
  101104:	f90007e8 	str	x8, [sp, #8]
  101108:	f90013e8 	str	x8, [sp, #32]
  10110c:	b9002fe0 	str	w0, [sp, #44]
  101110:	2a1f03e8 	mov	w8, wzr
  101114:	b9001fe8 	str	w8, [sp, #28]
  101118:	910073e1 	add	x1, sp, #0x1c
  10111c:	f9001be1 	str	x1, [sp, #48]
  101120:	52800088 	mov	w8, #0x4                   	// #4
  101124:	2a0803e2 	mov	w2, w8
  101128:	f9001fe2 	str	x2, [sp, #56]
  10112c:	97fffbd5 	bl	100080 <_ZN4core4char7methods15encode_utf8_raw17hcfc350df0b892e66E>
  101130:	aa0003e8 	mov	x8, x0
  101134:	f94007e0 	ldr	x0, [sp, #8]
  101138:	f9000be8 	str	x8, [sp, #16]
  10113c:	aa0103e2 	mov	x2, x1
  101140:	f9400be1 	ldr	x1, [sp, #16]
  101144:	f90023e1 	str	x1, [sp, #64]
  101148:	f90027e2 	str	x2, [sp, #72]
  10114c:	97fffc5d 	bl	1002c0 <_ZN82_$LT$kernel..bsp..raspberrypi..console..QemuOutput$u20$as$u20$core..fmt..Write$GT$9write_str17h00db1fbb5690429fE>
  101150:	f9402bfe 	ldr	x30, [sp, #80]
  101154:	910183ff 	add	sp, sp, #0x60
  101158:	d65f03c0 	ret
  10115c:	00000000 	udf	#0

0000000000101160 <_ZN4core3fmt5Write9write_fmt17hc3b32fa11bfef9e3E>:
  101160:	d10083ff 	sub	sp, sp, #0x20
  101164:	f9000bfe 	str	x30, [sp, #16]
  101168:	f90007e0 	str	x0, [sp, #8]
  10116c:	94000005 	bl	101180 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E>
  101170:	f9400bfe 	ldr	x30, [sp, #16]
  101174:	910083ff 	add	sp, sp, #0x20
  101178:	d65f03c0 	ret
  10117c:	00000000 	udf	#0

0000000000101180 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E>:
  101180:	d10343ff 	sub	sp, sp, #0xd0
  101184:	f90063fe 	str	x30, [sp, #192]
  101188:	f90007e1 	str	x1, [sp, #8]
  10118c:	f9000be0 	str	x0, [sp, #16]
  101190:	f9002fe0 	str	x0, [sp, #88]
  101194:	f90033e1 	str	x1, [sp, #96]
  101198:	f9400028 	ldr	x8, [x1]
  10119c:	f9000fe8 	str	x8, [sp, #24]
  1011a0:	f9400428 	ldr	x8, [x1, #8]
  1011a4:	aa0803e9 	mov	x9, x8
  1011a8:	f90013e9 	str	x9, [sp, #32]
  1011ac:	f9400c29 	ldr	x9, [x1, #24]
  1011b0:	f90017e9 	str	x9, [sp, #40]
  1011b4:	b50000a8 	cbnz	x8, 1011c8 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x48>
  1011b8:	14000001 	b	1011bc <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x3c>
  1011bc:	f94017e8 	ldr	x8, [sp, #40]
  1011c0:	b40000c8 	cbz	x8, 1011d8 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x58>
  1011c4:	1400000a 	b	1011ec <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x6c>
  1011c8:	f94013e8 	ldr	x8, [sp, #32]
  1011cc:	f1000508 	subs	x8, x8, #0x1
  1011d0:	540002a0 	b.eq	101224 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0xa4>  // b.none
  1011d4:	14000006 	b	1011ec <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x6c>
  1011d8:	52800028 	mov	w8, #0x1                   	// #1
  1011dc:	f90027e8 	str	x8, [sp, #72]
  1011e0:	aa1f03e8 	mov	x8, xzr
  1011e4:	f9002be8 	str	x8, [sp, #80]
  1011e8:	14000008 	b	101208 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x88>
  1011ec:	d503201f 	nop
  1011f0:	1000be08 	adr	x8, 1029b0 <memcpy+0x590>
  1011f4:	f9400109 	ldr	x9, [x8]
  1011f8:	f9400508 	ldr	x8, [x8, #8]
  1011fc:	f90027e9 	str	x9, [sp, #72]
  101200:	f9002be8 	str	x8, [sp, #80]
  101204:	14000001 	b	101208 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x88>
  101208:	910123e8 	add	x8, sp, #0x48
  10120c:	f9003be8 	str	x8, [sp, #112]
  101210:	2a1f03e8 	mov	w8, wzr
  101214:	3901ffe8 	strb	w8, [sp, #127]
  101218:	3941ffe8 	ldrb	w8, [sp, #127]
  10121c:	370001a8 	tbnz	w8, #0, 101250 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0xd0>
  101220:	1400000b 	b	10124c <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0xcc>
  101224:	f94017e8 	ldr	x8, [sp, #40]
  101228:	b5fffe28 	cbnz	x8, 1011ec <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x6c>
  10122c:	14000001 	b	101230 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0xb0>
  101230:	f9400fe8 	ldr	x8, [sp, #24]
  101234:	f90037e8 	str	x8, [sp, #104]
  101238:	f9400109 	ldr	x9, [x8]
  10123c:	f9400508 	ldr	x8, [x8, #8]
  101240:	f90027e9 	str	x9, [sp, #72]
  101244:	f9002be8 	str	x8, [sp, #80]
  101248:	17fffff0 	b	101208 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x88>
  10124c:	14000008 	b	10126c <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0xec>
  101250:	f94027e9 	ldr	x9, [sp, #72]
  101254:	f9402be8 	ldr	x8, [sp, #80]
  101258:	f9001fe9 	str	x9, [sp, #56]
  10125c:	f90023e8 	str	x8, [sp, #64]
  101260:	f9401fe8 	ldr	x8, [sp, #56]
  101264:	b50001e8 	cbnz	x8, 1012a0 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x120>
  101268:	14000001 	b	10126c <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0xec>
  10126c:	f94007e1 	ldr	x1, [sp, #8]
  101270:	52800608 	mov	w8, #0x30                  	// #48
  101274:	2a0803e2 	mov	w2, w8
  101278:	910243e0 	add	x0, sp, #0x90
  10127c:	f90003e0 	str	x0, [sp]
  101280:	94000468 	bl	102420 <memcpy>
  101284:	f94003e2 	ldr	x2, [sp]
  101288:	f9400be0 	ldr	x0, [sp, #16]
  10128c:	d503201f 	nop
  101290:	1000d681 	adr	x1, 102d60 <memcpy+0x940>
  101294:	940000aa 	bl	10153c <_ZN4core3fmt5write17h33d8470311ce68ceE>
  101298:	3900dfe0 	strb	w0, [sp, #55]
  10129c:	14000009 	b	1012c0 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x140>
  1012a0:	f9400be0 	ldr	x0, [sp, #16]
  1012a4:	f9401fe1 	ldr	x1, [sp, #56]
  1012a8:	f94023e2 	ldr	x2, [sp, #64]
  1012ac:	f90043e1 	str	x1, [sp, #128]
  1012b0:	f90047e2 	str	x2, [sp, #136]
  1012b4:	97fffc03 	bl	1002c0 <_ZN82_$LT$kernel..bsp..raspberrypi..console..QemuOutput$u20$as$u20$core..fmt..Write$GT$9write_str17h00db1fbb5690429fE>
  1012b8:	3900dfe0 	strb	w0, [sp, #55]
  1012bc:	14000001 	b	1012c0 <_ZN75_$LT$$RF$mut$u20$W$u20$as$u20$core..fmt..Write..write_fmt..SpecWriteFmt$GT$14spec_write_fmt17h6736d3297d515283E+0x140>
  1012c0:	3940dfe0 	ldrb	w0, [sp, #55]
  1012c4:	f94063fe 	ldr	x30, [sp, #192]
  1012c8:	910343ff 	add	sp, sp, #0xd0
  1012cc:	d65f03c0 	ret

00000000001012d0 <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E>:
  1012d0:	d10383ff 	sub	sp, sp, #0xe0
  1012d4:	f9006bfe 	str	x30, [sp, #208]
  1012d8:	f9000fe1 	str	x1, [sp, #24]
  1012dc:	f90013e0 	str	x0, [sp, #32]
  1012e0:	f90037e0 	str	x0, [sp, #104]
  1012e4:	f9003be1 	str	x1, [sp, #112]
  1012e8:	f9400028 	ldr	x8, [x1]
  1012ec:	f90017e8 	str	x8, [sp, #40]
  1012f0:	f9400428 	ldr	x8, [x1, #8]
  1012f4:	aa0803e9 	mov	x9, x8
  1012f8:	f9001be9 	str	x9, [sp, #48]
  1012fc:	f9400c29 	ldr	x9, [x1, #24]
  101300:	f9001fe9 	str	x9, [sp, #56]
  101304:	b50000a8 	cbnz	x8, 101318 <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x48>
  101308:	14000001 	b	10130c <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x3c>
  10130c:	f9401fe8 	ldr	x8, [sp, #56]
  101310:	b40000c8 	cbz	x8, 101328 <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x58>
  101314:	1400000a 	b	10133c <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x6c>
  101318:	f9401be8 	ldr	x8, [sp, #48]
  10131c:	f1000508 	subs	x8, x8, #0x1
  101320:	540002a0 	b.eq	101374 <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0xa4>  // b.none
  101324:	14000006 	b	10133c <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x6c>
  101328:	52800028 	mov	w8, #0x1                   	// #1
  10132c:	f9002fe8 	str	x8, [sp, #88]
  101330:	aa1f03e8 	mov	x8, xzr
  101334:	f90033e8 	str	x8, [sp, #96]
  101338:	14000008 	b	101358 <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x88>
  10133c:	d503201f 	nop
  101340:	1000b388 	adr	x8, 1029b0 <memcpy+0x590>
  101344:	f9400109 	ldr	x9, [x8]
  101348:	f9400508 	ldr	x8, [x8, #8]
  10134c:	f9002fe9 	str	x9, [sp, #88]
  101350:	f90033e8 	str	x8, [sp, #96]
  101354:	14000001 	b	101358 <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x88>
  101358:	910163e8 	add	x8, sp, #0x58
  10135c:	f90043e8 	str	x8, [sp, #128]
  101360:	2a1f03e8 	mov	w8, wzr
  101364:	39023fe8 	strb	w8, [sp, #143]
  101368:	39423fe8 	ldrb	w8, [sp, #143]
  10136c:	370001a8 	tbnz	w8, #0, 1013a0 <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0xd0>
  101370:	1400000b 	b	10139c <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0xcc>
  101374:	f9401fe8 	ldr	x8, [sp, #56]
  101378:	b5fffe28 	cbnz	x8, 10133c <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x6c>
  10137c:	14000001 	b	101380 <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0xb0>
  101380:	f94017e8 	ldr	x8, [sp, #40]
  101384:	f9003fe8 	str	x8, [sp, #120]
  101388:	f9400109 	ldr	x9, [x8]
  10138c:	f9400508 	ldr	x8, [x8, #8]
  101390:	f9002fe9 	str	x9, [sp, #88]
  101394:	f90033e8 	str	x8, [sp, #96]
  101398:	17fffff0 	b	101358 <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x88>
  10139c:	14000008 	b	1013bc <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0xec>
  1013a0:	f9402fe9 	ldr	x9, [sp, #88]
  1013a4:	f94033e8 	ldr	x8, [sp, #96]
  1013a8:	f90027e9 	str	x9, [sp, #72]
  1013ac:	f9002be8 	str	x8, [sp, #80]
  1013b0:	f94027e8 	ldr	x8, [sp, #72]
  1013b4:	b5000268 	cbnz	x8, 101400 <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x130>
  1013b8:	14000001 	b	1013bc <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0xec>
  1013bc:	f9400fe1 	ldr	x1, [sp, #24]
  1013c0:	f94013e8 	ldr	x8, [sp, #32]
  1013c4:	f9400109 	ldr	x9, [x8]
  1013c8:	f9000be9 	str	x9, [sp, #16]
  1013cc:	f9400508 	ldr	x8, [x8, #8]
  1013d0:	f90003e8 	str	x8, [sp]
  1013d4:	52800608 	mov	w8, #0x30                  	// #48
  1013d8:	2a0803e2 	mov	w2, w8
  1013dc:	910283e0 	add	x0, sp, #0xa0
  1013e0:	f90007e0 	str	x0, [sp, #8]
  1013e4:	9400040f 	bl	102420 <memcpy>
  1013e8:	f94003e1 	ldr	x1, [sp]
  1013ec:	f94007e2 	ldr	x2, [sp, #8]
  1013f0:	f9400be0 	ldr	x0, [sp, #16]
  1013f4:	94000052 	bl	10153c <_ZN4core3fmt5write17h33d8470311ce68ceE>
  1013f8:	39011fe0 	strb	w0, [sp, #71]
  1013fc:	1400000c 	b	10142c <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x15c>
  101400:	f94013e8 	ldr	x8, [sp, #32]
  101404:	f94027e1 	ldr	x1, [sp, #72]
  101408:	f9402be2 	ldr	x2, [sp, #80]
  10140c:	f9004be1 	str	x1, [sp, #144]
  101410:	f9004fe2 	str	x2, [sp, #152]
  101414:	f9400100 	ldr	x0, [x8]
  101418:	f9400508 	ldr	x8, [x8, #8]
  10141c:	f9400d08 	ldr	x8, [x8, #24]
  101420:	d63f0100 	blr	x8
  101424:	39011fe0 	strb	w0, [sp, #71]
  101428:	14000001 	b	10142c <_ZN4core3fmt9Formatter9write_fmt17hb2d290290bde1596E+0x15c>
  10142c:	39411fe0 	ldrb	w0, [sp, #71]
  101430:	f9406bfe 	ldr	x30, [sp, #208]
  101434:	910383ff 	add	sp, sp, #0xe0
  101438:	d65f03c0 	ret
  10143c:	00000000 	udf	#0

0000000000101440 <_ZN53_$LT$core..fmt..Error$u20$as$u20$core..fmt..Debug$GT$3fmt17h1e867145ab8c53e0E>:
  101440:	d100c3ff 	sub	sp, sp, #0x30
  101444:	f90013fe 	str	x30, [sp, #32]
  101448:	f90007e1 	str	x1, [sp, #8]
  10144c:	aa0003e8 	mov	x8, x0
  101450:	f94007e0 	ldr	x0, [sp, #8]
  101454:	f9000be8 	str	x8, [sp, #16]
  101458:	f9000fe0 	str	x0, [sp, #24]
  10145c:	d503201f 	nop
  101460:	1000c981 	adr	x1, 102d90 <memcpy+0x970>
  101464:	528000a8 	mov	w8, #0x5                   	// #5
  101468:	2a0803e2 	mov	w2, w8
  10146c:	94000226 	bl	101d04 <_ZN4core3fmt9Formatter9write_str17h0083978d40754e78E>
  101470:	f94013fe 	ldr	x30, [sp, #32]
  101474:	9100c3ff 	add	sp, sp, #0x30
  101478:	d65f03c0 	ret

000000000010147c <_ZN4core9panicking9panic_fmt17he0abcd7b553f82a4E>:
  10147c:	d100c3ff 	sub	sp, sp, #0x30
  101480:	a9027bfd 	stp	x29, x30, [sp, #32]
  101484:	910083fd 	add	x29, sp, #0x20
  101488:	52800028 	mov	w8, #0x1                   	// #1
  10148c:	a90087e0 	stp	x0, x1, [sp, #8]
  101490:	910023e0 	add	x0, sp, #0x8
  101494:	790033e8 	strh	w8, [sp, #24]
  101498:	97fffbe2 	bl	100420 <_RNvCsj4CZ6flxxfE_7___rustc17rust_begin_unwind>

000000000010149c <_ZN4core9panicking18panic_nounwind_fmt17h691add17a756e4a8E>:
  10149c:	d10203ff 	sub	sp, sp, #0x80
  1014a0:	a9057bfd 	stp	x29, x30, [sp, #80]
  1014a4:	f90033f5 	str	x21, [sp, #96]
  1014a8:	a9074ff4 	stp	x20, x19, [sp, #112]
  1014ac:	910143fd 	add	x29, sp, #0x50
  1014b0:	aa0203f3 	mov	x19, x2
  1014b4:	2a0103f4 	mov	w20, w1
  1014b8:	aa0003e1 	mov	x1, x0
  1014bc:	910023e0 	add	x0, sp, #0x8
  1014c0:	52800602 	mov	w2, #0x30                  	// #48
  1014c4:	910023f5 	add	x21, sp, #0x8
  1014c8:	940003d6 	bl	102420 <memcpy>
  1014cc:	d10063a0 	sub	x0, x29, #0x18
  1014d0:	a93ecfb5 	stp	x21, x19, [x29, #-24]
  1014d4:	381f83bf 	sturb	wzr, [x29, #-8]
  1014d8:	381f93b4 	sturb	w20, [x29, #-7]
  1014dc:	97fffbd1 	bl	100420 <_RNvCsj4CZ6flxxfE_7___rustc17rust_begin_unwind>

00000000001014e0 <_ZN4core6result13unwrap_failed17h47f3573da30e25caE>:
  1014e0:	d10203ff 	sub	sp, sp, #0x80
  1014e4:	a9077bfd 	stp	x29, x30, [sp, #112]
  1014e8:	9101c3fd 	add	x29, sp, #0x70
  1014ec:	910003e8 	mov	x8, sp
  1014f0:	d503201f 	nop
  1014f4:	100078e9 	adr	x9, 102410 <_ZN44_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$3fmt17ha89dd6fd5c1ce793E>
  1014f8:	a93e27a8 	stp	x8, x9, [x29, #-32]
  1014fc:	910043e8 	add	x8, sp, #0x10
  101500:	d503201f 	nop
  101504:	10007809 	adr	x9, 102404 <_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h82b915f1c5142418E>
  101508:	a9008be1 	stp	x1, x2, [sp, #8]
  10150c:	aa0403e1 	mov	x1, x4
  101510:	a93f27a8 	stp	x8, x9, [x29, #-16]
  101514:	d503201f 	nop
  101518:	1000c408 	adr	x8, 102d98 <memcpy+0x978>
  10151c:	f90003e0 	str	x0, [sp]
  101520:	52800049 	mov	w9, #0x2                   	// #2
  101524:	910083e0 	add	x0, sp, #0x20
  101528:	a901a3e3 	stp	x3, x8, [sp, #24]
  10152c:	d10083a8 	sub	x8, x29, #0x20
  101530:	a903ffe9 	stp	x9, xzr, [sp, #56]
  101534:	a902a3e9 	stp	x9, x8, [sp, #40]
  101538:	97ffffd1 	bl	10147c <_ZN4core9panicking9panic_fmt17he0abcd7b553f82a4E>

000000000010153c <_ZN4core3fmt5write17h33d8470311ce68ceE>:
  10153c:	d10183ff 	sub	sp, sp, #0x60
  101540:	a9027bfd 	stp	x29, x30, [sp, #32]
  101544:	a9035ff8 	stp	x24, x23, [sp, #48]
  101548:	a90457f6 	stp	x22, x21, [sp, #64]
  10154c:	a9054ff4 	stp	x20, x19, [sp, #80]
  101550:	910083fd 	add	x29, sp, #0x20
  101554:	52800408 	mov	w8, #0x20                  	// #32
  101558:	aa0203f3 	mov	x19, x2
  10155c:	f90007e0 	str	x0, [sp, #8]
  101560:	72bc0008 	movk	w8, #0xe000, lsl #16
  101564:	a90123e1 	stp	x1, x8, [sp, #16]
  101568:	f9401048 	ldr	x8, [x2, #32]
  10156c:	b40007c8 	cbz	x8, 101664 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x128>
  101570:	f9401669 	ldr	x9, [x19, #40]
  101574:	b4000b09 	cbz	x9, 1016d4 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x198>
  101578:	8b09052a 	add	x10, x9, x9, lsl #1
  10157c:	f940026b 	ldr	x11, [x19]
  101580:	d1000529 	sub	x9, x9, #0x1
  101584:	f9400a75 	ldr	x21, [x19, #16]
  101588:	9240ed29 	and	x9, x9, #0xfffffffffffffff
  10158c:	91006118 	add	x24, x8, #0x18
  101590:	d37ced56 	lsl	x22, x10, #4
  101594:	91000534 	add	x20, x9, #0x1
  101598:	91002177 	add	x23, x11, #0x8
  10159c:	f94002e2 	ldr	x2, [x23]
  1015a0:	b40000c2 	cbz	x2, 1015b8 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x7c>
  1015a4:	a940a3e0 	ldp	x0, x8, [sp, #8]
  1015a8:	f85f82e1 	ldur	x1, [x23, #-8]
  1015ac:	f9400d08 	ldr	x8, [x8, #24]
  1015b0:	d63f0100 	blr	x8
  1015b4:	37000a60 	tbnz	w0, #0, 101700 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x1c4>
  1015b8:	785f8308 	ldurh	w8, [x24, #-8]
  1015bc:	340001e8 	cbz	w8, 1015f8 <_ZN4core3fmt5write17h33d8470311ce68ceE+0xbc>
  1015c0:	7100051f 	cmp	w8, #0x1
  1015c4:	54000261 	b.ne	101610 <_ZN4core3fmt5write17h33d8470311ce68ceE+0xd4>  // b.any
  1015c8:	f9400308 	ldr	x8, [x24]
  1015cc:	8b0812a8 	add	x8, x21, x8, lsl #4
  1015d0:	79401108 	ldrh	w8, [x8, #8]
  1015d4:	785e8309 	ldurh	w9, [x24, #-24]
  1015d8:	7100093f 	cmp	w9, #0x2
  1015dc:	54000160 	b.eq	101608 <_ZN4core3fmt5write17h33d8470311ce68ceE+0xcc>  // b.none
  1015e0:	7100053f 	cmp	w9, #0x1
  1015e4:	54000201 	b.ne	101624 <_ZN4core3fmt5write17h33d8470311ce68ceE+0xe8>  // b.any
  1015e8:	f85f0309 	ldur	x9, [x24, #-16]
  1015ec:	8b0912a9 	add	x9, x21, x9, lsl #4
  1015f0:	79401129 	ldrh	w9, [x9, #8]
  1015f4:	1400000d 	b	101628 <_ZN4core3fmt5write17h33d8470311ce68ceE+0xec>
  1015f8:	785fa308 	ldurh	w8, [x24, #-6]
  1015fc:	785e8309 	ldurh	w9, [x24, #-24]
  101600:	7100093f 	cmp	w9, #0x2
  101604:	54fffee1 	b.ne	1015e0 <_ZN4core3fmt5write17h33d8470311ce68ceE+0xa4>  // b.any
  101608:	2a1f03e9 	mov	w9, wzr
  10160c:	14000007 	b	101628 <_ZN4core3fmt5write17h33d8470311ce68ceE+0xec>
  101610:	2a1f03e8 	mov	w8, wzr
  101614:	785e8309 	ldurh	w9, [x24, #-24]
  101618:	7100093f 	cmp	w9, #0x2
  10161c:	54fffe21 	b.ne	1015e0 <_ZN4core3fmt5write17h33d8470311ce68ceE+0xa4>  // b.any
  101620:	17fffffa 	b	101608 <_ZN4core3fmt5write17h33d8470311ce68ceE+0xcc>
  101624:	785ea309 	ldurh	w9, [x24, #-22]
  101628:	f940070a 	ldr	x10, [x24, #8]
  10162c:	79003be8 	strh	w8, [sp, #28]
  101630:	910023e1 	add	x1, sp, #0x8
  101634:	b940130b 	ldr	w11, [x24, #16]
  101638:	79003fe9 	strh	w9, [sp, #30]
  10163c:	8b0a12aa 	add	x10, x21, x10, lsl #4
  101640:	b9001beb 	str	w11, [sp, #24]
  101644:	a9402140 	ldp	x0, x8, [x10]
  101648:	d63f0100 	blr	x8
  10164c:	370005a0 	tbnz	w0, #0, 101700 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x1c4>
  101650:	f100c2d6 	subs	x22, x22, #0x30
  101654:	910042f7 	add	x23, x23, #0x10
  101658:	9100c318 	add	x24, x24, #0x30
  10165c:	54fffa01 	b.ne	10159c <_ZN4core3fmt5write17h33d8470311ce68ceE+0x60>  // b.any
  101660:	14000019 	b	1016c4 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x188>
  101664:	f9400e68 	ldr	x8, [x19, #24]
  101668:	b4000368 	cbz	x8, 1016d4 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x198>
  10166c:	f9400a75 	ldr	x21, [x19, #16]
  101670:	f9400269 	ldr	x9, [x19]
  101674:	d100050a 	sub	x10, x8, #0x1
  101678:	8b0812b6 	add	x22, x21, x8, lsl #4
  10167c:	9240ed48 	and	x8, x10, #0xfffffffffffffff
  101680:	91002137 	add	x23, x9, #0x8
  101684:	91000514 	add	x20, x8, #0x1
  101688:	f94002e2 	ldr	x2, [x23]
  10168c:	b40000c2 	cbz	x2, 1016a4 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x168>
  101690:	a940a3e0 	ldp	x0, x8, [sp, #8]
  101694:	f85f82e1 	ldur	x1, [x23, #-8]
  101698:	f9400d08 	ldr	x8, [x8, #24]
  10169c:	d63f0100 	blr	x8
  1016a0:	37000300 	tbnz	w0, #0, 101700 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x1c4>
  1016a4:	a94022a0 	ldp	x0, x8, [x21]
  1016a8:	910023e1 	add	x1, sp, #0x8
  1016ac:	d63f0100 	blr	x8
  1016b0:	37000280 	tbnz	w0, #0, 101700 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x1c4>
  1016b4:	910042b5 	add	x21, x21, #0x10
  1016b8:	910042f7 	add	x23, x23, #0x10
  1016bc:	eb1602bf 	cmp	x21, x22
  1016c0:	54fffe41 	b.ne	101688 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x14c>  // b.any
  1016c4:	f9400668 	ldr	x8, [x19, #8]
  1016c8:	eb08029f 	cmp	x20, x8
  1016cc:	540000c3 	b.cc	1016e4 <_ZN4core3fmt5write17h33d8470311ce68ceE+0x1a8>  // b.lo, b.ul, b.last
  1016d0:	14000013 	b	10171c <_ZN4core3fmt5write17h33d8470311ce68ceE+0x1e0>
  1016d4:	aa1f03f4 	mov	x20, xzr
  1016d8:	f9400668 	ldr	x8, [x19, #8]
  1016dc:	eb0803ff 	cmp	xzr, x8
  1016e0:	540001e2 	b.cs	10171c <_ZN4core3fmt5write17h33d8470311ce68ceE+0x1e0>  // b.hs, b.nlast
  1016e4:	f9400268 	ldr	x8, [x19]
  1016e8:	a940a7e0 	ldp	x0, x9, [sp, #8]
  1016ec:	8b141108 	add	x8, x8, x20, lsl #4
  1016f0:	a9400901 	ldp	x1, x2, [x8]
  1016f4:	f9400d28 	ldr	x8, [x9, #24]
  1016f8:	d63f0100 	blr	x8
  1016fc:	36000100 	tbz	w0, #0, 10171c <_ZN4core3fmt5write17h33d8470311ce68ceE+0x1e0>
  101700:	52800020 	mov	w0, #0x1                   	// #1
  101704:	a9454ff4 	ldp	x20, x19, [sp, #80]
  101708:	a94457f6 	ldp	x22, x21, [sp, #64]
  10170c:	a9435ff8 	ldp	x24, x23, [sp, #48]
  101710:	a9427bfd 	ldp	x29, x30, [sp, #32]
  101714:	910183ff 	add	sp, sp, #0x60
  101718:	d65f03c0 	ret
  10171c:	2a1f03e0 	mov	w0, wzr
  101720:	a9454ff4 	ldp	x20, x19, [sp, #80]
  101724:	a94457f6 	ldp	x22, x21, [sp, #64]
  101728:	a9435ff8 	ldp	x24, x23, [sp, #48]
  10172c:	a9427bfd 	ldp	x29, x30, [sp, #32]
  101730:	910183ff 	add	sp, sp, #0x60
  101734:	d65f03c0 	ret

0000000000101738 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE>:
  101738:	d101c3ff 	sub	sp, sp, #0x70
  10173c:	a9017bfd 	stp	x29, x30, [sp, #16]
  101740:	a9026ffc 	stp	x28, x27, [sp, #32]
  101744:	a90367fa 	stp	x26, x25, [sp, #48]
  101748:	a9045ff8 	stp	x24, x23, [sp, #64]
  10174c:	a90557f6 	stp	x22, x21, [sp, #80]
  101750:	a9064ff4 	stp	x20, x19, [sp, #96]
  101754:	910043fd 	add	x29, sp, #0x10
  101758:	aa0503f3 	mov	x19, x5
  10175c:	aa0403fc 	mov	x28, x4
  101760:	aa0303f6 	mov	x22, x3
  101764:	aa0203f7 	mov	x23, x2
  101768:	aa0003f5 	mov	x21, x0
  10176c:	36000241 	tbz	w1, #0, 1017b4 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x7c>
  101770:	b94012ba 	ldr	w26, [x21, #16]
  101774:	52800569 	mov	w9, #0x2b                  	// #43
  101778:	52a0022a 	mov	w10, #0x110000              	// #1114112
  10177c:	926b0348 	and	x8, x26, #0x200000
  101780:	7100011f 	cmp	w8, #0x0
  101784:	8b48567b 	add	x27, x19, x8, lsr #21
  101788:	1a890158 	csel	w24, w10, w9, eq	// eq = none
  10178c:	36b801da 	tbz	w26, #23, 1017c4 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x8c>
  101790:	f10082df 	cmp	x22, #0x20
  101794:	54000482 	b.cs	101824 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0xec>  // b.hs, b.nlast
  101798:	aa1603e0 	mov	x0, x22
  10179c:	b40007d6 	cbz	x22, 101894 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x15c>
  1017a0:	f10006df 	cmp	x22, #0x1
  1017a4:	54000481 	b.ne	101834 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0xfc>  // b.any
  1017a8:	aa1f03e0 	mov	x0, xzr
  1017ac:	aa1f03e8 	mov	x8, xzr
  1017b0:	14000032 	b	101878 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x140>
  1017b4:	b94012ba 	ldr	w26, [x21, #16]
  1017b8:	9100067b 	add	x27, x19, #0x1
  1017bc:	528005b8 	mov	w24, #0x2d                  	// #45
  1017c0:	37bffe9a 	tbnz	w26, #23, 101790 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x58>
  1017c4:	aa1f03f7 	mov	x23, xzr
  1017c8:	79402ab4 	ldrh	w20, [x21, #20]
  1017cc:	eb14037f 	cmp	x27, x20
  1017d0:	540006a3 	b.cc	1018a4 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x16c>  // b.lo, b.ul, b.last
  1017d4:	a94056b9 	ldp	x25, x21, [x21]
  1017d8:	2a1803e2 	mov	w2, w24
  1017dc:	aa1703e3 	mov	x3, x23
  1017e0:	aa1603e4 	mov	x4, x22
  1017e4:	aa1903e0 	mov	x0, x25
  1017e8:	aa1503e1 	mov	x1, x21
  1017ec:	94000091 	bl	101a30 <_ZN4core3fmt9Formatter12pad_integral12write_prefix17heeac446ab44ef7cdE>
  1017f0:	37000f20 	tbnz	w0, #0, 1019d4 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x29c>
  1017f4:	f9400ea3 	ldr	x3, [x21, #24]
  1017f8:	aa1903e0 	mov	x0, x25
  1017fc:	aa1c03e1 	mov	x1, x28
  101800:	aa1303e2 	mov	x2, x19
  101804:	a9464ff4 	ldp	x20, x19, [sp, #96]
  101808:	a94557f6 	ldp	x22, x21, [sp, #80]
  10180c:	a9445ff8 	ldp	x24, x23, [sp, #64]
  101810:	a94367fa 	ldp	x26, x25, [sp, #48]
  101814:	a9426ffc 	ldp	x28, x27, [sp, #32]
  101818:	a9417bfd 	ldp	x29, x30, [sp, #16]
  10181c:	9101c3ff 	add	sp, sp, #0x70
  101820:	d61f0060 	br	x3
  101824:	aa1703e0 	mov	x0, x23
  101828:	aa1603e1 	mov	x1, x22
  10182c:	9400013e 	bl	101d24 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE>
  101830:	14000019 	b	101894 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x15c>
  101834:	927f0ec8 	and	x8, x22, #0x1e
  101838:	aa1f03e9 	mov	x9, xzr
  10183c:	aa1f03ea 	mov	x10, xzr
  101840:	910006eb 	add	x11, x23, #0x1
  101844:	aa0803ec 	mov	x12, x8
  101848:	38dff16d 	ldursb	w13, [x11, #-1]
  10184c:	39c0016e 	ldrsb	w14, [x11]
  101850:	9100096b 	add	x11, x11, #0x2
  101854:	310105bf 	cmn	w13, #0x41
  101858:	9a89d529 	cinc	x9, x9, gt
  10185c:	310105df 	cmn	w14, #0x41
  101860:	9a8ad54a 	cinc	x10, x10, gt
  101864:	f100098c 	subs	x12, x12, #0x2
  101868:	54ffff01 	b.ne	101848 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x110>  // b.any
  10186c:	eb0802df 	cmp	x22, x8
  101870:	8b090140 	add	x0, x10, x9
  101874:	54000100 	b.eq	101894 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x15c>  // b.none
  101878:	cb0802c9 	sub	x9, x22, x8
  10187c:	8b0802e8 	add	x8, x23, x8
  101880:	38c0150a 	ldrsb	w10, [x8], #1
  101884:	3101055f 	cmn	w10, #0x41
  101888:	9a80d400 	cinc	x0, x0, gt
  10188c:	f1000529 	subs	x9, x9, #0x1
  101890:	54ffff81 	b.ne	101880 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x148>  // b.any
  101894:	8b1b001b 	add	x27, x0, x27
  101898:	79402ab4 	ldrh	w20, [x21, #20]
  10189c:	eb14037f 	cmp	x27, x20
  1018a0:	54fff9a2 	b.cs	1017d4 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x9c>  // b.hs, b.nlast
  1018a4:	f90007fc 	str	x28, [sp, #8]
  1018a8:	37c0011a 	tbnz	w26, #24, 1018c8 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x190>
  1018ac:	531d7b48 	ubfx	w8, w26, #29, #2
  1018b0:	4b1b029b 	sub	w27, w20, w27
  1018b4:	7100051f 	cmp	w8, #0x1
  1018b8:	540003ec 	b.gt	101934 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x1fc>
  1018bc:	35000588 	cbnz	w8, 10196c <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x234>
  1018c0:	2a1f03fc 	mov	w28, wzr
  1018c4:	1400002b 	b	101970 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x238>
  1018c8:	a940f2ba 	ldp	x26, x28, [x21, #8]
  1018cc:	52b3fc08 	mov	w8, #0x9fe00000            	// #-1612709888
  1018d0:	52800609 	mov	w9, #0x30                  	// #48
  1018d4:	f94002b9 	ldr	x25, [x21]
  1018d8:	2a1803e2 	mov	w2, w24
  1018dc:	72a40009 	movk	w9, #0x2000, lsl #16
  1018e0:	aa1703e3 	mov	x3, x23
  1018e4:	aa1603e4 	mov	x4, x22
  1018e8:	0a080388 	and	w8, w28, w8
  1018ec:	aa1903e0 	mov	x0, x25
  1018f0:	aa1a03e1 	mov	x1, x26
  1018f4:	2a090108 	orr	w8, w8, w9
  1018f8:	b90012a8 	str	w8, [x21, #16]
  1018fc:	9400004d 	bl	101a30 <_ZN4core3fmt9Formatter12pad_integral12write_prefix17heeac446ab44ef7cdE>
  101900:	370006a0 	tbnz	w0, #0, 1019d4 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x29c>
  101904:	2a1f03f6 	mov	w22, wzr
  101908:	4b1b0294 	sub	w20, w20, w27
  10190c:	12003ec8 	and	w8, w22, #0xffff
  101910:	6b34211f 	cmp	w8, w20, uxth
  101914:	540001a2 	b.cs	101948 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x210>  // b.hs, b.nlast
  101918:	f9401348 	ldr	x8, [x26, #32]
  10191c:	aa1903e0 	mov	x0, x25
  101920:	52800601 	mov	w1, #0x30                  	// #48
  101924:	110006d6 	add	w22, w22, #0x1
  101928:	d63f0100 	blr	x8
  10192c:	3607ff00 	tbz	w0, #0, 10190c <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x1d4>
  101930:	14000029 	b	1019d4 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x29c>
  101934:	7100091f 	cmp	w8, #0x2
  101938:	2a1b03fc 	mov	w28, w27
  10193c:	540001a1 	b.ne	101970 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x238>  // b.any
  101940:	53013f7c 	ubfx	w28, w27, #1, #15
  101944:	1400000b 	b	101970 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x238>
  101948:	f9400f48 	ldr	x8, [x26, #24]
  10194c:	f94007e1 	ldr	x1, [sp, #8]
  101950:	aa1903e0 	mov	x0, x25
  101954:	aa1303e2 	mov	x2, x19
  101958:	d63f0100 	blr	x8
  10195c:	370003c0 	tbnz	w0, #0, 1019d4 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x29c>
  101960:	2a1f03f3 	mov	w19, wzr
  101964:	f9000abc 	str	x28, [x21, #16]
  101968:	1400001c 	b	1019d8 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x2a0>
  10196c:	2a1b03fc 	mov	w28, w27
  101970:	a94056b9 	ldp	x25, x21, [x21]
  101974:	2a1f03f4 	mov	w20, wzr
  101978:	12003e88 	and	w8, w20, #0xffff
  10197c:	6b3c211f 	cmp	w8, w28, uxth
  101980:	54000102 	b.cs	1019a0 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x268>  // b.hs, b.nlast
  101984:	f94012a8 	ldr	x8, [x21, #32]
  101988:	12005341 	and	w1, w26, #0x1fffff
  10198c:	aa1903e0 	mov	x0, x25
  101990:	11000694 	add	w20, w20, #0x1
  101994:	d63f0100 	blr	x8
  101998:	3607ff00 	tbz	w0, #0, 101978 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x240>
  10199c:	1400000e 	b	1019d4 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x29c>
  1019a0:	aa1903e0 	mov	x0, x25
  1019a4:	aa1503e1 	mov	x1, x21
  1019a8:	2a1803e2 	mov	w2, w24
  1019ac:	aa1703e3 	mov	x3, x23
  1019b0:	aa1603e4 	mov	x4, x22
  1019b4:	9400001f 	bl	101a30 <_ZN4core3fmt9Formatter12pad_integral12write_prefix17heeac446ab44ef7cdE>
  1019b8:	370000e0 	tbnz	w0, #0, 1019d4 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x29c>
  1019bc:	f9400ea8 	ldr	x8, [x21, #24]
  1019c0:	f94007e1 	ldr	x1, [sp, #8]
  1019c4:	aa1903e0 	mov	x0, x25
  1019c8:	aa1303e2 	mov	x2, x19
  1019cc:	d63f0100 	blr	x8
  1019d0:	36000160 	tbz	w0, #0, 1019fc <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x2c4>
  1019d4:	52800033 	mov	w19, #0x1                   	// #1
  1019d8:	2a1303e0 	mov	w0, w19
  1019dc:	a9464ff4 	ldp	x20, x19, [sp, #96]
  1019e0:	a94557f6 	ldp	x22, x21, [sp, #80]
  1019e4:	a9445ff8 	ldp	x24, x23, [sp, #64]
  1019e8:	a94367fa 	ldp	x26, x25, [sp, #48]
  1019ec:	a9426ffc 	ldp	x28, x27, [sp, #32]
  1019f0:	a9417bfd 	ldp	x29, x30, [sp, #16]
  1019f4:	9101c3ff 	add	sp, sp, #0x70
  1019f8:	d65f03c0 	ret
  1019fc:	2a1f03f4 	mov	w20, wzr
  101a00:	4b1c0376 	sub	w22, w27, w28
  101a04:	12003e88 	and	w8, w20, #0xffff
  101a08:	6b36211f 	cmp	w8, w22, uxth
  101a0c:	1a9f27f3 	cset	w19, cc	// cc = lo, ul, last
  101a10:	54fffe42 	b.cs	1019d8 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x2a0>  // b.hs, b.nlast
  101a14:	f94012a8 	ldr	x8, [x21, #32]
  101a18:	12005341 	and	w1, w26, #0x1fffff
  101a1c:	aa1903e0 	mov	x0, x25
  101a20:	11000694 	add	w20, w20, #0x1
  101a24:	d63f0100 	blr	x8
  101a28:	3607fee0 	tbz	w0, #0, 101a04 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x2cc>
  101a2c:	17ffffeb 	b	1019d8 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE+0x2a0>

0000000000101a30 <_ZN4core3fmt9Formatter12pad_integral12write_prefix17heeac446ab44ef7cdE>:
  101a30:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
  101a34:	a90157f6 	stp	x22, x21, [sp, #16]
  101a38:	a9024ff4 	stp	x20, x19, [sp, #32]
  101a3c:	910003fd 	mov	x29, sp
  101a40:	aa0403f3 	mov	x19, x4
  101a44:	aa0303f4 	mov	x20, x3
  101a48:	aa0103f5 	mov	x21, x1
  101a4c:	7144405f 	cmp	w2, #0x110, lsl #12
  101a50:	540001a0 	b.eq	101a84 <_ZN4core3fmt9Formatter12pad_integral12write_prefix17heeac446ab44ef7cdE+0x54>  // b.none
  101a54:	f94012a8 	ldr	x8, [x21, #32]
  101a58:	2a0203e1 	mov	w1, w2
  101a5c:	aa0003f6 	mov	x22, x0
  101a60:	d63f0100 	blr	x8
  101a64:	2a0003e8 	mov	w8, w0
  101a68:	aa1603e0 	mov	x0, x22
  101a6c:	360000c8 	tbz	w8, #0, 101a84 <_ZN4core3fmt9Formatter12pad_integral12write_prefix17heeac446ab44ef7cdE+0x54>
  101a70:	52800020 	mov	w0, #0x1                   	// #1
  101a74:	a9424ff4 	ldp	x20, x19, [sp, #32]
  101a78:	a94157f6 	ldp	x22, x21, [sp, #16]
  101a7c:	a8c37bfd 	ldp	x29, x30, [sp], #48
  101a80:	d65f03c0 	ret
  101a84:	b4000114 	cbz	x20, 101aa4 <_ZN4core3fmt9Formatter12pad_integral12write_prefix17heeac446ab44ef7cdE+0x74>
  101a88:	f9400ea3 	ldr	x3, [x21, #24]
  101a8c:	aa1403e1 	mov	x1, x20
  101a90:	aa1303e2 	mov	x2, x19
  101a94:	a9424ff4 	ldp	x20, x19, [sp, #32]
  101a98:	a94157f6 	ldp	x22, x21, [sp, #16]
  101a9c:	a8c37bfd 	ldp	x29, x30, [sp], #48
  101aa0:	d61f0060 	br	x3
  101aa4:	2a1f03e0 	mov	w0, wzr
  101aa8:	a9424ff4 	ldp	x20, x19, [sp, #32]
  101aac:	a94157f6 	ldp	x22, x21, [sp, #16]
  101ab0:	a8c37bfd 	ldp	x29, x30, [sp], #48
  101ab4:	d65f03c0 	ret

0000000000101ab8 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E>:
  101ab8:	a9bb7bfd 	stp	x29, x30, [sp, #-80]!
  101abc:	a90167fa 	stp	x26, x25, [sp, #16]
  101ac0:	a9025ff8 	stp	x24, x23, [sp, #32]
  101ac4:	a90357f6 	stp	x22, x21, [sp, #48]
  101ac8:	a9044ff4 	stp	x20, x19, [sp, #64]
  101acc:	910003fd 	mov	x29, sp
  101ad0:	b9401016 	ldr	w22, [x0, #16]
  101ad4:	aa0203f4 	mov	x20, x2
  101ad8:	aa0103f3 	mov	x19, x1
  101adc:	720506df 	tst	w22, #0x18000000
  101ae0:	54000aa0 	b.eq	101c34 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x17c>  // b.none
  101ae4:	37e00116 	tbnz	w22, #28, 101b04 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x4c>
  101ae8:	f100829f 	cmp	x20, #0x20
  101aec:	54000462 	b.cs	101b78 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0xc0>  // b.hs, b.nlast
  101af0:	f100069f 	cmp	x20, #0x1
  101af4:	54000560 	b.eq	101ba0 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0xe8>  // b.none
  101af8:	b50005b4 	cbnz	x20, 101bac <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0xf4>
  101afc:	aa1403e8 	mov	x8, x20
  101b00:	14000042 	b	101c08 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x150>
  101b04:	79402c08 	ldrh	w8, [x0, #22]
  101b08:	b4000468 	cbz	x8, 101b94 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0xdc>
  101b0c:	8b14026a 	add	x10, x19, x20
  101b10:	aa1303eb 	mov	x11, x19
  101b14:	aa0803e9 	mov	x9, x8
  101b18:	aa1f03f4 	mov	x20, xzr
  101b1c:	14000007 	b	101b38 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x80>
  101b20:	9100096c 	add	x12, x11, #0x2
  101b24:	cb0b018b 	sub	x11, x12, x11
  101b28:	f1000529 	subs	x9, x9, #0x1
  101b2c:	8b140174 	add	x20, x11, x20
  101b30:	aa0c03eb 	mov	x11, x12
  101b34:	540001e0 	b.eq	101b70 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0xb8>  // b.none
  101b38:	eb0a017f 	cmp	x11, x10
  101b3c:	540001a0 	b.eq	101b70 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0xb8>  // b.none
  101b40:	aa0b03ec 	mov	x12, x11
  101b44:	38c0158d 	ldrsb	w13, [x12], #1
  101b48:	36fffeed 	tbz	w13, #31, 101b24 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x6c>
  101b4c:	12001dac 	and	w12, w13, #0xff
  101b50:	7103819f 	cmp	w12, #0xe0
  101b54:	54fffe63 	b.cc	101b20 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x68>  // b.lo, b.ul, b.last
  101b58:	7103c19f 	cmp	w12, #0xf0
  101b5c:	54000063 	b.cc	101b68 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0xb0>  // b.lo, b.ul, b.last
  101b60:	9100116c 	add	x12, x11, #0x4
  101b64:	17fffff0 	b	101b24 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x6c>
  101b68:	91000d6c 	add	x12, x11, #0x3
  101b6c:	17ffffee 	b	101b24 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x6c>
  101b70:	cb090108 	sub	x8, x8, x9
  101b74:	14000025 	b	101c08 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x150>
  101b78:	aa0003f5 	mov	x21, x0
  101b7c:	aa1303e0 	mov	x0, x19
  101b80:	aa1403e1 	mov	x1, x20
  101b84:	94000068 	bl	101d24 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE>
  101b88:	aa0003e8 	mov	x8, x0
  101b8c:	aa1503e0 	mov	x0, x21
  101b90:	1400001e 	b	101c08 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x150>
  101b94:	aa1f03f4 	mov	x20, xzr
  101b98:	cb1f0108 	sub	x8, x8, xzr
  101b9c:	1400001b 	b	101c08 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x150>
  101ba0:	aa1f03e8 	mov	x8, xzr
  101ba4:	aa1f03e9 	mov	x9, xzr
  101ba8:	14000012 	b	101bf0 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x138>
  101bac:	927f0e89 	and	x9, x20, #0x1e
  101bb0:	aa1f03e8 	mov	x8, xzr
  101bb4:	aa1f03ea 	mov	x10, xzr
  101bb8:	9100066b 	add	x11, x19, #0x1
  101bbc:	aa0903ec 	mov	x12, x9
  101bc0:	38dff16d 	ldursb	w13, [x11, #-1]
  101bc4:	39c0016e 	ldrsb	w14, [x11]
  101bc8:	9100096b 	add	x11, x11, #0x2
  101bcc:	310105bf 	cmn	w13, #0x41
  101bd0:	9a88d508 	cinc	x8, x8, gt
  101bd4:	310105df 	cmn	w14, #0x41
  101bd8:	9a8ad54a 	cinc	x10, x10, gt
  101bdc:	f100098c 	subs	x12, x12, #0x2
  101be0:	54ffff01 	b.ne	101bc0 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x108>  // b.any
  101be4:	eb09029f 	cmp	x20, x9
  101be8:	8b080148 	add	x8, x10, x8
  101bec:	540000e0 	b.eq	101c08 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x150>  // b.none
  101bf0:	38e96a6a 	ldrsb	w10, [x19, x9]
  101bf4:	91000529 	add	x9, x9, #0x1
  101bf8:	3101055f 	cmn	w10, #0x41
  101bfc:	9a88d508 	cinc	x8, x8, gt
  101c00:	eb09029f 	cmp	x20, x9
  101c04:	54ffff61 	b.ne	101bf0 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x138>  // b.any
  101c08:	79402809 	ldrh	w9, [x0, #20]
  101c0c:	eb09011f 	cmp	x8, x9
  101c10:	54000122 	b.cs	101c34 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x17c>  // b.hs, b.nlast
  101c14:	531d7aca 	ubfx	w10, w22, #29, #2
  101c18:	2a1f03f7 	mov	w23, wzr
  101c1c:	4b080139 	sub	w25, w9, w8
  101c20:	7100055f 	cmp	w10, #0x1
  101c24:	540001cc 	b.gt	101c5c <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x1a4>
  101c28:	3400020a 	cbz	w10, 101c68 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x1b0>
  101c2c:	2a1903f7 	mov	w23, w25
  101c30:	1400000e 	b	101c68 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x1b0>
  101c34:	a9402000 	ldp	x0, x8, [x0]
  101c38:	aa1303e1 	mov	x1, x19
  101c3c:	aa1403e2 	mov	x2, x20
  101c40:	a9444ff4 	ldp	x20, x19, [sp, #64]
  101c44:	a94357f6 	ldp	x22, x21, [sp, #48]
  101c48:	a9425ff8 	ldp	x24, x23, [sp, #32]
  101c4c:	f9400d03 	ldr	x3, [x8, #24]
  101c50:	a94167fa 	ldp	x26, x25, [sp, #16]
  101c54:	a8c57bfd 	ldp	x29, x30, [sp], #80
  101c58:	d61f0060 	br	x3
  101c5c:	7100095f 	cmp	w10, #0x2
  101c60:	54000041 	b.ne	101c68 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x1b0>  // b.any
  101c64:	53013f37 	ubfx	w23, w25, #1, #15
  101c68:	a9406015 	ldp	x21, x24, [x0]
  101c6c:	2a1f03fa 	mov	w26, wzr
  101c70:	12003f48 	and	w8, w26, #0xffff
  101c74:	6b37211f 	cmp	w8, w23, uxth
  101c78:	54000102 	b.cs	101c98 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x1e0>  // b.hs, b.nlast
  101c7c:	f9401308 	ldr	x8, [x24, #32]
  101c80:	120052c1 	and	w1, w22, #0x1fffff
  101c84:	aa1503e0 	mov	x0, x21
  101c88:	1100075a 	add	w26, w26, #0x1
  101c8c:	d63f0100 	blr	x8
  101c90:	3607ff00 	tbz	w0, #0, 101c70 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x1b8>
  101c94:	14000007 	b	101cb0 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x1f8>
  101c98:	f9400f08 	ldr	x8, [x24, #24]
  101c9c:	aa1503e0 	mov	x0, x21
  101ca0:	aa1303e1 	mov	x1, x19
  101ca4:	aa1403e2 	mov	x2, x20
  101ca8:	d63f0100 	blr	x8
  101cac:	36000120 	tbz	w0, #0, 101cd0 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x218>
  101cb0:	52800033 	mov	w19, #0x1                   	// #1
  101cb4:	2a1303e0 	mov	w0, w19
  101cb8:	a9444ff4 	ldp	x20, x19, [sp, #64]
  101cbc:	a94357f6 	ldp	x22, x21, [sp, #48]
  101cc0:	a9425ff8 	ldp	x24, x23, [sp, #32]
  101cc4:	a94167fa 	ldp	x26, x25, [sp, #16]
  101cc8:	a8c57bfd 	ldp	x29, x30, [sp], #80
  101ccc:	d65f03c0 	ret
  101cd0:	2a1f03f4 	mov	w20, wzr
  101cd4:	4b170337 	sub	w23, w25, w23
  101cd8:	12003e88 	and	w8, w20, #0xffff
  101cdc:	6b37211f 	cmp	w8, w23, uxth
  101ce0:	1a9f27f3 	cset	w19, cc	// cc = lo, ul, last
  101ce4:	54fffe82 	b.cs	101cb4 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x1fc>  // b.hs, b.nlast
  101ce8:	f9401308 	ldr	x8, [x24, #32]
  101cec:	120052c1 	and	w1, w22, #0x1fffff
  101cf0:	aa1503e0 	mov	x0, x21
  101cf4:	11000694 	add	w20, w20, #0x1
  101cf8:	d63f0100 	blr	x8
  101cfc:	3607fee0 	tbz	w0, #0, 101cd8 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x220>
  101d00:	17ffffed 	b	101cb4 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E+0x1fc>

0000000000101d04 <_ZN4core3fmt9Formatter9write_str17h0083978d40754e78E>:
  101d04:	a9402000 	ldp	x0, x8, [x0]
  101d08:	f9400d03 	ldr	x3, [x8, #24]
  101d0c:	d61f0060 	br	x3

0000000000101d10 <_ZN42_$LT$str$u20$as$u20$core..fmt..Display$GT$3fmt17he7f1f5558b013409E>:
  101d10:	aa0103e8 	mov	x8, x1
  101d14:	aa0003e1 	mov	x1, x0
  101d18:	aa0203e0 	mov	x0, x2
  101d1c:	aa0803e2 	mov	x2, x8
  101d20:	17ffff66 	b	101ab8 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E>

0000000000101d24 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE>:
  101d24:	91001c08 	add	x8, x0, #0x7
  101d28:	927df108 	and	x8, x8, #0xfffffffffffffff8
  101d2c:	cb00010c 	sub	x12, x8, x0
  101d30:	eb0c002b 	subs	x11, x1, x12
  101d34:	54000102 	b.cs	101d54 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x30>  // b.hs, b.nlast
  101d38:	b4000261 	cbz	x1, 101d84 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x60>
  101d3c:	f100043f 	cmp	x1, #0x1
  101d40:	54000261 	b.ne	101d8c <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x68>  // b.any
  101d44:	aa0003e8 	mov	x8, x0
  101d48:	aa1f03e0 	mov	x0, xzr
  101d4c:	aa1f03e9 	mov	x9, xzr
  101d50:	14000021 	b	101dd4 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0xb0>
  101d54:	f100217f 	cmp	x11, #0x8
  101d58:	54ffff03 	b.cc	101d38 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x14>  // b.lo, b.ul, b.last
  101d5c:	eb00011f 	cmp	x8, x0
  101d60:	92400969 	and	x9, x11, #0x7
  101d64:	54000061 	b.ne	101d70 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x4c>  // b.any
  101d68:	aa1f03ea 	mov	x10, xzr
  101d6c:	1400003b 	b	101e58 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x134>
  101d70:	f100099f 	cmp	x12, #0x2
  101d74:	54000402 	b.cs	101df4 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0xd0>  // b.hs, b.nlast
  101d78:	aa1f03ea 	mov	x10, xzr
  101d7c:	aa1f03ed 	mov	x13, xzr
  101d80:	1400002e 	b	101e38 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x114>
  101d84:	aa0103e0 	mov	x0, x1
  101d88:	d65f03c0 	ret
  101d8c:	927ff829 	and	x9, x1, #0xfffffffffffffffe
  101d90:	aa1f03ea 	mov	x10, xzr
  101d94:	aa1f03eb 	mov	x11, xzr
  101d98:	aa0003e8 	mov	x8, x0
  101d9c:	9100040c 	add	x12, x0, #0x1
  101da0:	aa0903ed 	mov	x13, x9
  101da4:	38dff18e 	ldursb	w14, [x12, #-1]
  101da8:	39c0018f 	ldrsb	w15, [x12]
  101dac:	9100098c 	add	x12, x12, #0x2
  101db0:	310105df 	cmn	w14, #0x41
  101db4:	9a8ad54a 	cinc	x10, x10, gt
  101db8:	310105ff 	cmn	w15, #0x41
  101dbc:	9a8bd56b 	cinc	x11, x11, gt
  101dc0:	f10009ad 	subs	x13, x13, #0x2
  101dc4:	54ffff01 	b.ne	101da4 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x80>  // b.any
  101dc8:	eb09003f 	cmp	x1, x9
  101dcc:	8b0a0160 	add	x0, x11, x10
  101dd0:	54000100 	b.eq	101df0 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0xcc>  // b.none
  101dd4:	cb09002a 	sub	x10, x1, x9
  101dd8:	8b090108 	add	x8, x8, x9
  101ddc:	38c01509 	ldrsb	w9, [x8], #1
  101de0:	3101053f 	cmn	w9, #0x41
  101de4:	9a80d400 	cinc	x0, x0, gt
  101de8:	f100054a 	subs	x10, x10, #0x1
  101dec:	54ffff81 	b.ne	101ddc <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0xb8>  // b.any
  101df0:	d65f03c0 	ret
  101df4:	927f058d 	and	x13, x12, #0x6
  101df8:	aa1f03ea 	mov	x10, xzr
  101dfc:	aa1f03ee 	mov	x14, xzr
  101e00:	9100040f 	add	x15, x0, #0x1
  101e04:	aa0d03f0 	mov	x16, x13
  101e08:	38dff1f1 	ldursb	w17, [x15, #-1]
  101e0c:	39c001f2 	ldrsb	w18, [x15]
  101e10:	910009ef 	add	x15, x15, #0x2
  101e14:	3101063f 	cmn	w17, #0x41
  101e18:	9a8ad54a 	cinc	x10, x10, gt
  101e1c:	3101065f 	cmn	w18, #0x41
  101e20:	9a8ed5ce 	cinc	x14, x14, gt
  101e24:	f1000a10 	subs	x16, x16, #0x2
  101e28:	54ffff01 	b.ne	101e08 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0xe4>  // b.any
  101e2c:	eb0d019f 	cmp	x12, x13
  101e30:	8b0a01ca 	add	x10, x14, x10
  101e34:	54000120 	b.eq	101e58 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x134>  // b.none
  101e38:	cb0d0108 	sub	x8, x8, x13
  101e3c:	8b0d000d 	add	x13, x0, x13
  101e40:	cb000108 	sub	x8, x8, x0
  101e44:	38c015ae 	ldrsb	w14, [x13], #1
  101e48:	310105df 	cmn	w14, #0x41
  101e4c:	9a8ad54a 	cinc	x10, x10, gt
  101e50:	f1000508 	subs	x8, x8, #0x1
  101e54:	54ffff81 	b.ne	101e44 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x120>  // b.any
  101e58:	d343fd68 	lsr	x8, x11, #3
  101e5c:	8b0c000d 	add	x13, x0, x12
  101e60:	b40004a9 	cbz	x9, 101ef4 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x1d0>
  101e64:	927df16b 	and	x11, x11, #0xfffffffffffffff8
  101e68:	8b0b01ac 	add	x12, x13, x11
  101e6c:	39c0018b 	ldrsb	w11, [x12]
  101e70:	3101057f 	cmn	w11, #0x41
  101e74:	1a9fd7eb 	cset	w11, gt
  101e78:	f100053f 	cmp	x9, #0x1
  101e7c:	540003e0 	b.eq	101ef8 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x1d4>  // b.none
  101e80:	39c0058e 	ldrsb	w14, [x12, #1]
  101e84:	310105df 	cmn	w14, #0x41
  101e88:	9a8bd56b 	cinc	x11, x11, gt
  101e8c:	f100093f 	cmp	x9, #0x2
  101e90:	54000340 	b.eq	101ef8 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x1d4>  // b.none
  101e94:	39c0098e 	ldrsb	w14, [x12, #2]
  101e98:	310105df 	cmn	w14, #0x41
  101e9c:	9a8bd56b 	cinc	x11, x11, gt
  101ea0:	f1000d3f 	cmp	x9, #0x3
  101ea4:	540002a0 	b.eq	101ef8 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x1d4>  // b.none
  101ea8:	39c00d8e 	ldrsb	w14, [x12, #3]
  101eac:	310105df 	cmn	w14, #0x41
  101eb0:	9a8bd56b 	cinc	x11, x11, gt
  101eb4:	f100113f 	cmp	x9, #0x4
  101eb8:	54000200 	b.eq	101ef8 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x1d4>  // b.none
  101ebc:	39c0118e 	ldrsb	w14, [x12, #4]
  101ec0:	310105df 	cmn	w14, #0x41
  101ec4:	9a8bd56b 	cinc	x11, x11, gt
  101ec8:	f100153f 	cmp	x9, #0x5
  101ecc:	54000160 	b.eq	101ef8 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x1d4>  // b.none
  101ed0:	39c0158e 	ldrsb	w14, [x12, #5]
  101ed4:	310105df 	cmn	w14, #0x41
  101ed8:	9a8bd56b 	cinc	x11, x11, gt
  101edc:	f100193f 	cmp	x9, #0x6
  101ee0:	540000c0 	b.eq	101ef8 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x1d4>  // b.none
  101ee4:	39c01989 	ldrsb	w9, [x12, #6]
  101ee8:	3101053f 	cmn	w9, #0x41
  101eec:	9a8bd56b 	cinc	x11, x11, gt
  101ef0:	14000002 	b	101ef8 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x1d4>
  101ef4:	aa1f03eb 	mov	x11, xzr
  101ef8:	8b0a0160 	add	x0, x11, x10
  101efc:	52801809 	mov	w9, #0xc0                  	// #192
  101f00:	b20083ea 	mov	x10, #0x1000100010001       	// #281479271743489
  101f04:	1400000b 	b	101f30 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x20c>
  101f08:	d348fdcf 	lsr	x15, x14, #8
  101f0c:	92009dce 	and	x14, x14, #0xff00ff00ff00ff
  101f10:	8b0d016d 	add	x13, x11, x13
  101f14:	cb0c0108 	sub	x8, x8, x12
  101f18:	92009def 	and	x15, x15, #0xff00ff00ff00ff
  101f1c:	8b0e01ee 	add	x14, x15, x14
  101f20:	9b0a7dcf 	mul	x15, x14, x10
  101f24:	9240058e 	and	x14, x12, #0x3
  101f28:	8b4fc000 	add	x0, x0, x15, lsr #48
  101f2c:	b50004ce 	cbnz	x14, 101fc4 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x2a0>
  101f30:	b4fff608 	cbz	x8, 101df0 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0xcc>
  101f34:	f103011f 	cmp	x8, #0xc0
  101f38:	aa0d03eb 	mov	x11, x13
  101f3c:	aa1f03ee 	mov	x14, xzr
  101f40:	9a89310c 	csel	x12, x8, x9, cc	// cc = lo, ul, last
  101f44:	f100111f 	cmp	x8, #0x4
  101f48:	d37df18d 	lsl	x13, x12, #3
  101f4c:	54fffde3 	b.cc	101f08 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x1e4>  // b.lo, b.ul, b.last
  101f50:	927b15af 	and	x15, x13, #0x7e0
  101f54:	aa0b03f0 	mov	x16, x11
  101f58:	8b0f016f 	add	x15, x11, x15
  101f5c:	a9404a11 	ldp	x17, x18, [x16]
  101f60:	a9410a01 	ldp	x1, x2, [x16, #16]
  101f64:	91008210 	add	x16, x16, #0x20
  101f68:	eb0f021f 	cmp	x16, x15
  101f6c:	aa3103e3 	mvn	x3, x17
  101f70:	aa3203e4 	mvn	x4, x18
  101f74:	aa2103e5 	mvn	x5, x1
  101f78:	d347fc63 	lsr	x3, x3, #7
  101f7c:	d347fc84 	lsr	x4, x4, #7
  101f80:	d347fca5 	lsr	x5, x5, #7
  101f84:	aa2203e6 	mvn	x6, x2
  101f88:	d347fcc6 	lsr	x6, x6, #7
  101f8c:	aa511871 	orr	x17, x3, x17, lsr #6
  101f90:	aa521892 	orr	x18, x4, x18, lsr #6
  101f94:	aa4118a1 	orr	x1, x5, x1, lsr #6
  101f98:	aa4218c2 	orr	x2, x6, x2, lsr #6
  101f9c:	9200c231 	and	x17, x17, #0x101010101010101
  101fa0:	9200c252 	and	x18, x18, #0x101010101010101
  101fa4:	9200c021 	and	x1, x1, #0x101010101010101
  101fa8:	8b0e022e 	add	x14, x17, x14
  101fac:	8b120031 	add	x17, x1, x18
  101fb0:	8b0e022e 	add	x14, x17, x14
  101fb4:	9200c051 	and	x17, x2, #0x101010101010101
  101fb8:	8b0e022e 	add	x14, x17, x14
  101fbc:	54fffd01 	b.ne	101f5c <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x238>  // b.any
  101fc0:	17ffffd2 	b	101f08 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x1e4>
  101fc4:	927e1588 	and	x8, x12, #0xfc
  101fc8:	f10005df 	cmp	x14, #0x1
  101fcc:	8b080d69 	add	x9, x11, x8, lsl #3
  101fd0:	f9400128 	ldr	x8, [x9]
  101fd4:	aa2803ea 	mvn	x10, x8
  101fd8:	d347fd4a 	lsr	x10, x10, #7
  101fdc:	aa481948 	orr	x8, x10, x8, lsr #6
  101fe0:	9200c108 	and	x8, x8, #0x101010101010101
  101fe4:	540001e0 	b.eq	102020 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x2fc>  // b.none
  101fe8:	f940052a 	ldr	x10, [x9, #8]
  101fec:	f10009df 	cmp	x14, #0x2
  101ff0:	aa2a03eb 	mvn	x11, x10
  101ff4:	d347fd6b 	lsr	x11, x11, #7
  101ff8:	aa4a196a 	orr	x10, x11, x10, lsr #6
  101ffc:	9200c14a 	and	x10, x10, #0x101010101010101
  102000:	8b080148 	add	x8, x10, x8
  102004:	540000e0 	b.eq	102020 <_ZN4core3str5count14do_count_chars17hda498fbab545edddE+0x2fc>  // b.none
  102008:	f9400929 	ldr	x9, [x9, #16]
  10200c:	aa2903ea 	mvn	x10, x9
  102010:	d347fd4a 	lsr	x10, x10, #7
  102014:	aa491949 	orr	x9, x10, x9, lsr #6
  102018:	9200c129 	and	x9, x9, #0x101010101010101
  10201c:	8b080128 	add	x8, x9, x8
  102020:	d348fd09 	lsr	x9, x8, #8
  102024:	92009d08 	and	x8, x8, #0xff00ff00ff00ff
  102028:	92009d29 	and	x9, x9, #0xff00ff00ff00ff
  10202c:	8b080128 	add	x8, x9, x8
  102030:	b20083e9 	mov	x9, #0x1000100010001       	// #281479271743489
  102034:	9b097d08 	mul	x8, x8, x9
  102038:	8b48c000 	add	x0, x0, x8, lsr #48
  10203c:	d65f03c0 	ret

0000000000102040 <_ZN4core4char7methods15encode_utf8_raw8do_panic7runtime17h15535588a9d75ee7E>:
  102040:	d10243ff 	sub	sp, sp, #0x90
  102044:	a9087bfd 	stp	x29, x30, [sp, #128]
  102048:	910203fd 	add	x29, sp, #0x80
  10204c:	910043e8 	add	x8, sp, #0x10
  102050:	d503201f 	nop
  102054:	100012c9 	adr	x9, 1022ac <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u64$GT$3fmt17h773cf0d3b1224a66E>
  102058:	a93d27a8 	stp	x8, x9, [x29, #-48]
  10205c:	910033e8 	add	x8, sp, #0xc
  102060:	d503201f 	nop
  102064:	100003ea 	adr	x10, 1020e0 <_ZN4core3fmt3num53_$LT$impl$u20$core..fmt..UpperHex$u20$for$u20$i32$GT$3fmt17h03a41f26c39f9d4fE>
  102068:	a9010be1 	stp	x1, x2, [sp, #16]
  10206c:	aa0303e1 	mov	x1, x3
  102070:	a93e2ba8 	stp	x8, x10, [x29, #-32]
  102074:	910063e8 	add	x8, sp, #0x18
  102078:	a93f27a8 	stp	x8, x9, [x29, #-16]
  10207c:	d503201f 	nop
  102080:	10007208 	adr	x8, 102ec0 <memcpy+0xaa0>
  102084:	52800069 	mov	w9, #0x3                   	// #3
  102088:	b9000fe0 	str	w0, [sp, #12]
  10208c:	910083e0 	add	x0, sp, #0x20
  102090:	a90227e8 	stp	x8, x9, [sp, #32]
  102094:	d503201f 	nop
  102098:	100072c8 	adr	x8, 102ef0 <memcpy+0xad0>
  10209c:	a90427e8 	stp	x8, x9, [sp, #64]
  1020a0:	d100c3a8 	sub	x8, x29, #0x30
  1020a4:	a90327e8 	stp	x8, x9, [sp, #48]
  1020a8:	97fffcf5 	bl	10147c <_ZN4core9panicking9panic_fmt17he0abcd7b553f82a4E>

00000000001020ac <_ZN4core9panicking11panic_const23panic_const_div_by_zero17h158efd72086473c9E>:
  1020ac:	d10103ff 	sub	sp, sp, #0x40
  1020b0:	a9037bfd 	stp	x29, x30, [sp, #48]
  1020b4:	9100c3fd 	add	x29, sp, #0x30
  1020b8:	d503201f 	nop
  1020bc:	10007728 	adr	x8, 102fa0 <memcpy+0xb80>
  1020c0:	52800029 	mov	w9, #0x1                   	// #1
  1020c4:	aa0003e1 	mov	x1, x0
  1020c8:	a90027e8 	stp	x8, x9, [sp]
  1020cc:	52800108 	mov	w8, #0x8                   	// #8
  1020d0:	910003e0 	mov	x0, sp
  1020d4:	a901ffff 	stp	xzr, xzr, [sp, #24]
  1020d8:	f9000be8 	str	x8, [sp, #16]
  1020dc:	97fffce8 	bl	10147c <_ZN4core9panicking9panic_fmt17he0abcd7b553f82a4E>

00000000001020e0 <_ZN4core3fmt3num53_$LT$impl$u20$core..fmt..UpperHex$u20$for$u20$i32$GT$3fmt17h03a41f26c39f9d4fE>:
  1020e0:	d10243ff 	sub	sp, sp, #0x90
  1020e4:	a9087bfd 	stp	x29, x30, [sp, #128]
  1020e8:	910203fd 	add	x29, sp, #0x80
  1020ec:	b940000a 	ldr	w10, [x0]
  1020f0:	aa1f03e8 	mov	x8, xzr
  1020f4:	910003e9 	mov	x9, sp
  1020f8:	5280060b 	mov	w11, #0x30                  	// #48
  1020fc:	12000d4c 	and	w12, w10, #0xf
  102100:	53047d4d 	lsr	w13, w10, #4
  102104:	33000d4b 	bfxil	w11, w10, #0, #4
  102108:	1100dd8e 	add	w14, w12, #0x37
  10210c:	7100299f 	cmp	w12, #0xa
  102110:	1a8e316b 	csel	w11, w11, w14, cc	// cc = lo, ul, last
  102114:	71003d5f 	cmp	w10, #0xf
  102118:	8b08012a 	add	x10, x9, x8
  10211c:	3901fd4b 	strb	w11, [x10, #127]
  102120:	d1000508 	sub	x8, x8, #0x1
  102124:	2a0d03ea 	mov	w10, w13
  102128:	54fffe88 	b.hi	1020f8 <_ZN4core3fmt3num53_$LT$impl$u20$core..fmt..UpperHex$u20$for$u20$i32$GT$3fmt17h03a41f26c39f9d4fE+0x18>  // b.pmore
  10212c:	910003e9 	mov	x9, sp
  102130:	cb0803e5 	neg	x5, x8
  102134:	d503201f 	nop
  102138:	10006402 	adr	x2, 102db8 <memcpy+0x998>
  10213c:	8b080129 	add	x9, x9, x8
  102140:	aa0103e0 	mov	x0, x1
  102144:	91020124 	add	x4, x9, #0x80
  102148:	52800021 	mov	w1, #0x1                   	// #1
  10214c:	52800043 	mov	w3, #0x2                   	// #2
  102150:	97fffd7a 	bl	101738 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE>
  102154:	a9487bfd 	ldp	x29, x30, [sp, #128]
  102158:	910243ff 	add	sp, sp, #0x90
  10215c:	d65f03c0 	ret

0000000000102160 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$3fmt17h47588a46960d8abdE>:
  102160:	d10083ff 	sub	sp, sp, #0x20
  102164:	a9017bfd 	stp	x29, x30, [sp, #16]
  102168:	910043fd 	add	x29, sp, #0x10
  10216c:	b940000a 	ldr	w10, [x0]
  102170:	d503201f 	nop
  102174:	50006229 	adr	x9, 102dba <memcpy+0x99a>
  102178:	710fa15f 	cmp	w10, #0x3e8
  10217c:	540008e3 	b.cc	102298 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$3fmt17h47588a46960d8abdE+0x138>  // b.lo, b.ul, b.last
  102180:	91001beb 	add	x11, sp, #0x6
  102184:	5282eb2c 	mov	w12, #0x1759                	// #5977
  102188:	5292cff1 	mov	w17, #0x967f                	// #38527
  10218c:	52800148 	mov	w8, #0xa                   	// #10
  102190:	72ba36ec 	movk	w12, #0xd1b7, lsl #16
  102194:	5284e20d 	mov	w13, #0x2710                	// #10000
  102198:	52828f6e 	mov	w14, #0x147b                	// #5243
  10219c:	9100256f 	add	x15, x11, #0x9
  1021a0:	52800c90 	mov	w16, #0x64                  	// #100
  1021a4:	72a01311 	movk	w17, #0x98, lsl #16
  1021a8:	2a0a03f2 	mov	w18, w10
  1021ac:	9bac7e4b 	umull	x11, w18, w12
  1021b0:	d1001108 	sub	x8, x8, #0x4
  1021b4:	6b11025f 	cmp	w18, w17
  1021b8:	d36dfd6b 	lsr	x11, x11, #45
  1021bc:	1b0dc960 	msub	w0, w11, w13, w18
  1021c0:	2a0b03f2 	mov	w18, w11
  1021c4:	53023c02 	ubfx	w2, w0, #2, #14
  1021c8:	1b0e7c42 	mul	w2, w2, w14
  1021cc:	53117c42 	lsr	w2, w2, #17
  1021d0:	1b108040 	msub	w0, w2, w16, w0
  1021d4:	8b224522 	add	x2, x9, w2, uxtw #1
  1021d8:	39400043 	ldrb	w3, [x2]
  1021dc:	39400442 	ldrb	w2, [x2, #1]
  1021e0:	8b202520 	add	x0, x9, w0, uxth #1
  1021e4:	381fd1e3 	sturb	w3, [x15, #-3]
  1021e8:	39400003 	ldrb	w3, [x0]
  1021ec:	39400400 	ldrb	w0, [x0, #1]
  1021f0:	381fe1e2 	sturb	w2, [x15, #-2]
  1021f4:	381ff1e3 	sturb	w3, [x15, #-1]
  1021f8:	381fc5e0 	strb	w0, [x15], #-4
  1021fc:	54fffd88 	b.hi	1021ac <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$3fmt17h47588a46960d8abdE+0x4c>  // b.pmore
  102200:	7100257f 	cmp	w11, #0x9
  102204:	54000229 	b.ls	102248 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$3fmt17h47588a46960d8abdE+0xe8>  // b.plast
  102208:	53023d6c 	ubfx	w12, w11, #2, #14
  10220c:	52828f6d 	mov	w13, #0x147b                	// #5243
  102210:	91001bef 	add	x15, sp, #0x6
  102214:	1b0d7d8c 	mul	w12, w12, w13
  102218:	52800c8d 	mov	w13, #0x64                  	// #100
  10221c:	53117d8c 	lsr	w12, w12, #17
  102220:	1b0dad8b 	msub	w11, w12, w13, w11
  102224:	d100090d 	sub	x13, x8, #0x2
  102228:	8b0801e8 	add	x8, x15, x8
  10222c:	8b2b252b 	add	x11, x9, w11, uxth #1
  102230:	3940016e 	ldrb	w14, [x11]
  102234:	3940056b 	ldrb	w11, [x11, #1]
  102238:	382d69ee 	strb	w14, [x15, x13]
  10223c:	381ff10b 	sturb	w11, [x8, #-1]
  102240:	2a0c03eb 	mov	w11, w12
  102244:	aa0d03e8 	mov	x8, x13
  102248:	3400004a 	cbz	w10, 102250 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$3fmt17h47588a46960d8abdE+0xf0>
  10224c:	340000eb 	cbz	w11, 102268 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$3fmt17h47588a46960d8abdE+0x108>
  102250:	531f0d6a 	ubfiz	w10, w11, #1, #4
  102254:	d1000508 	sub	x8, x8, #0x1
  102258:	8b0a0129 	add	x9, x9, x10
  10225c:	91001bea 	add	x10, sp, #0x6
  102260:	39400529 	ldrb	w9, [x9, #1]
  102264:	38286949 	strb	w9, [x10, x8]
  102268:	52800149 	mov	w9, #0xa                   	// #10
  10226c:	aa0103e0 	mov	x0, x1
  102270:	52800021 	mov	w1, #0x1                   	// #1
  102274:	cb080125 	sub	x5, x9, x8
  102278:	91001be9 	add	x9, sp, #0x6
  10227c:	52800022 	mov	w2, #0x1                   	// #1
  102280:	8b080124 	add	x4, x9, x8
  102284:	aa1f03e3 	mov	x3, xzr
  102288:	97fffd2c 	bl	101738 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE>
  10228c:	a9417bfd 	ldp	x29, x30, [sp, #16]
  102290:	910083ff 	add	sp, sp, #0x20
  102294:	d65f03c0 	ret
  102298:	52800148 	mov	w8, #0xa                   	// #10
  10229c:	2a0a03eb 	mov	w11, w10
  1022a0:	7100257f 	cmp	w11, #0x9
  1022a4:	54fffb28 	b.hi	102208 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$3fmt17h47588a46960d8abdE+0xa8>  // b.pmore
  1022a8:	17ffffe8 	b	102248 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u32$GT$3fmt17h47588a46960d8abdE+0xe8>

00000000001022ac <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u64$GT$3fmt17h773cf0d3b1224a66E>:
  1022ac:	d100c3ff 	sub	sp, sp, #0x30
  1022b0:	a9027bfd 	stp	x29, x30, [sp, #32]
  1022b4:	910083fd 	add	x29, sp, #0x20
  1022b8:	f9400009 	ldr	x9, [x0]
  1022bc:	d503201f 	nop
  1022c0:	500057c8 	adr	x8, 102dba <memcpy+0x99a>
  1022c4:	f10fa13f 	cmp	x9, #0x3e8
  1022c8:	540004e3 	b.cc	102364 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u64$GT$3fmt17h773cf0d3b1224a66E+0xb8>  // b.lo, b.ul, b.last
  1022cc:	d28b296c 	mov	x12, #0x594b                	// #22859
  1022d0:	910033ea 	add	x10, sp, #0xc
  1022d4:	5292cff1 	mov	w17, #0x967f                	// #38527
  1022d8:	f2a710cc 	movk	x12, #0x3886, lsl #16
  1022dc:	9280026b 	mov	x11, #0xffffffffffffffec    	// #-20
  1022e0:	5284e20d 	mov	w13, #0x2710                	// #10000
  1022e4:	f2d8bacc 	movk	x12, #0xc5d6, lsl #32
  1022e8:	52828f6e 	mov	w14, #0x147b                	// #5243
  1022ec:	91004d4f 	add	x15, x10, #0x13
  1022f0:	f2e68dac 	movk	x12, #0x346d, lsl #48
  1022f4:	52800c90 	mov	w16, #0x64                  	// #100
  1022f8:	72a01311 	movk	w17, #0x98, lsl #16
  1022fc:	aa0903ea 	mov	x10, x9
  102300:	aa0a03f2 	mov	x18, x10
  102304:	9bcc7d4a 	umulh	x10, x10, x12
  102308:	9100116b 	add	x11, x11, #0x4
  10230c:	eb11025f 	cmp	x18, x17
  102310:	d34bfd4a 	lsr	x10, x10, #11
  102314:	1b0dc940 	msub	w0, w10, w13, w18
  102318:	53023c02 	ubfx	w2, w0, #2, #14
  10231c:	1b0e7c42 	mul	w2, w2, w14
  102320:	53117c42 	lsr	w2, w2, #17
  102324:	1b108040 	msub	w0, w2, w16, w0
  102328:	8b224502 	add	x2, x8, w2, uxtw #1
  10232c:	39400043 	ldrb	w3, [x2]
  102330:	39400442 	ldrb	w2, [x2, #1]
  102334:	8b202500 	add	x0, x8, w0, uxth #1
  102338:	381fd1e3 	sturb	w3, [x15, #-3]
  10233c:	39400003 	ldrb	w3, [x0]
  102340:	39400400 	ldrb	w0, [x0, #1]
  102344:	381fe1e2 	sturb	w2, [x15, #-2]
  102348:	381ff1e3 	sturb	w3, [x15, #-1]
  10234c:	381fc5e0 	strb	w0, [x15], #-4
  102350:	54fffd88 	b.hi	102300 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u64$GT$3fmt17h773cf0d3b1224a66E+0x54>  // b.pmore
  102354:	cb0b03eb 	neg	x11, x11
  102358:	f100255f 	cmp	x10, #0x9
  10235c:	540000c8 	b.hi	102374 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u64$GT$3fmt17h773cf0d3b1224a66E+0xc8>  // b.pmore
  102360:	14000015 	b	1023b4 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u64$GT$3fmt17h773cf0d3b1224a66E+0x108>
  102364:	5280028b 	mov	w11, #0x14                  	// #20
  102368:	aa0903ea 	mov	x10, x9
  10236c:	f100253f 	cmp	x9, #0x9
  102370:	54000229 	b.ls	1023b4 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u64$GT$3fmt17h773cf0d3b1224a66E+0x108>  // b.plast
  102374:	53023d4c 	ubfx	w12, w10, #2, #14
  102378:	52828f6d 	mov	w13, #0x147b                	// #5243
  10237c:	910033ef 	add	x15, sp, #0xc
  102380:	1b0d7d8c 	mul	w12, w12, w13
  102384:	52800c8d 	mov	w13, #0x64                  	// #100
  102388:	53117d8c 	lsr	w12, w12, #17
  10238c:	1b0da98a 	msub	w10, w12, w13, w10
  102390:	d100096d 	sub	x13, x11, #0x2
  102394:	8b0b01eb 	add	x11, x15, x11
  102398:	8b2a250a 	add	x10, x8, w10, uxth #1
  10239c:	3940014e 	ldrb	w14, [x10]
  1023a0:	3940054a 	ldrb	w10, [x10, #1]
  1023a4:	382d69ee 	strb	w14, [x15, x13]
  1023a8:	381ff16a 	sturb	w10, [x11, #-1]
  1023ac:	aa0c03ea 	mov	x10, x12
  1023b0:	aa0d03eb 	mov	x11, x13
  1023b4:	b4000049 	cbz	x9, 1023bc <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u64$GT$3fmt17h773cf0d3b1224a66E+0x110>
  1023b8:	b40000ea 	cbz	x10, 1023d4 <_ZN4core3fmt3num3imp52_$LT$impl$u20$core..fmt..Display$u20$for$u20$u64$GT$3fmt17h773cf0d3b1224a66E+0x128>
  1023bc:	d37f0d49 	ubfiz	x9, x10, #1, #4
  1023c0:	d100056b 	sub	x11, x11, #0x1
  1023c4:	8b090108 	add	x8, x8, x9
  1023c8:	910033e9 	add	x9, sp, #0xc
  1023cc:	39400508 	ldrb	w8, [x8, #1]
  1023d0:	382b6928 	strb	w8, [x9, x11]
  1023d4:	52800288 	mov	w8, #0x14                  	// #20
  1023d8:	aa0103e0 	mov	x0, x1
  1023dc:	52800021 	mov	w1, #0x1                   	// #1
  1023e0:	cb0b0105 	sub	x5, x8, x11
  1023e4:	910033e8 	add	x8, sp, #0xc
  1023e8:	52800022 	mov	w2, #0x1                   	// #1
  1023ec:	8b0b0104 	add	x4, x8, x11
  1023f0:	aa1f03e3 	mov	x3, xzr
  1023f4:	97fffcd1 	bl	101738 <_ZN4core3fmt9Formatter12pad_integral17hb52d745070dbb74fE>
  1023f8:	a9427bfd 	ldp	x29, x30, [sp, #32]
  1023fc:	9100c3ff 	add	sp, sp, #0x30
  102400:	d65f03c0 	ret

0000000000102404 <_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h82b915f1c5142418E>:
  102404:	a9402000 	ldp	x0, x8, [x0]
  102408:	f9400d02 	ldr	x2, [x8, #24]
  10240c:	d61f0040 	br	x2

0000000000102410 <_ZN44_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$3fmt17ha89dd6fd5c1ce793E>:
  102410:	a9400808 	ldp	x8, x2, [x0]
  102414:	aa0103e0 	mov	x0, x1
  102418:	aa0803e1 	mov	x1, x8
  10241c:	17fffda7 	b	101ab8 <_ZN4core3fmt9Formatter3pad17hed78c8872b413f84E>

0000000000102420 <memcpy>:
  102420:	f100405f 	cmp	x2, #0x10
  102424:	54000403 	b.cc	1024a4 <memcpy+0x84>  // b.lo, b.ul, b.last
  102428:	4b0003e8 	neg	w8, w0
  10242c:	92400908 	and	x8, x8, #0x7
  102430:	8b080009 	add	x9, x0, x8
  102434:	eb09001f 	cmp	x0, x9
  102438:	54000102 	b.cs	102458 <memcpy+0x38>  // b.hs, b.nlast
  10243c:	aa0803ea 	mov	x10, x8
  102440:	aa0003eb 	mov	x11, x0
  102444:	aa0103ec 	mov	x12, x1
  102448:	3840158d 	ldrb	w13, [x12], #1
  10244c:	f100054a 	subs	x10, x10, #0x1
  102450:	3800156d 	strb	w13, [x11], #1
  102454:	54ffffa1 	b.ne	102448 <memcpy+0x28>  // b.any
  102458:	cb08004b 	sub	x11, x2, x8
  10245c:	8b08002a 	add	x10, x1, x8
  102460:	927df16c 	and	x12, x11, #0xfffffffffffffff8
  102464:	f240095f 	tst	x10, #0x7
  102468:	8b0c0128 	add	x8, x9, x12
  10246c:	540002e1 	b.ne	1024c8 <memcpy+0xa8>  // b.any
  102470:	eb08013f 	cmp	x9, x8
  102474:	540000c2 	b.cs	10248c <memcpy+0x6c>  // b.hs, b.nlast
  102478:	aa0a03ed 	mov	x13, x10
  10247c:	f84085ae 	ldr	x14, [x13], #8
  102480:	f800852e 	str	x14, [x9], #8
  102484:	eb08013f 	cmp	x9, x8
  102488:	54ffffa3 	b.cc	10247c <memcpy+0x5c>  // b.lo, b.ul, b.last
  10248c:	8b0c0141 	add	x1, x10, x12
  102490:	92400962 	and	x2, x11, #0x7
  102494:	8b020109 	add	x9, x8, x2
  102498:	eb09011f 	cmp	x8, x9
  10249c:	540000c3 	b.cc	1024b4 <memcpy+0x94>  // b.lo, b.ul, b.last
  1024a0:	14000009 	b	1024c4 <memcpy+0xa4>
  1024a4:	aa0003e8 	mov	x8, x0
  1024a8:	8b020009 	add	x9, x0, x2
  1024ac:	eb09001f 	cmp	x0, x9
  1024b0:	540000a2 	b.cs	1024c4 <memcpy+0xa4>  // b.hs, b.nlast
  1024b4:	38401429 	ldrb	w9, [x1], #1
  1024b8:	f1000442 	subs	x2, x2, #0x1
  1024bc:	38001509 	strb	w9, [x8], #1
  1024c0:	54ffffa1 	b.ne	1024b4 <memcpy+0x94>  // b.any
  1024c4:	d65f03c0 	ret
  1024c8:	eb08013f 	cmp	x9, x8
  1024cc:	54fffe02 	b.cs	10248c <memcpy+0x6c>  // b.hs, b.nlast
  1024d0:	aa0a03ed 	mov	x13, x10
  1024d4:	aa0d03f0 	mov	x16, x13
  1024d8:	394009af 	ldrb	w15, [x13, #2]
  1024dc:	394005ae 	ldrb	w14, [x13, #1]
  1024e0:	38404e11 	ldrb	w17, [x16, #4]!
  1024e4:	39400a12 	ldrb	w18, [x16, #2]
  1024e8:	394001a1 	ldrb	w1, [x13]
  1024ec:	39400da2 	ldrb	w2, [x13, #3]
  1024f0:	d370bdef 	lsl	x15, x15, #16
  1024f4:	394015a3 	ldrb	w3, [x13, #5]
  1024f8:	39400e10 	ldrb	w16, [x16, #3]
  1024fc:	53103e52 	lsl	w18, w18, #16
  102500:	aa0e202e 	orr	x14, x1, x14, lsl #8
  102504:	aa0261ef 	orr	x15, x15, x2, lsl #24
  102508:	910021ad 	add	x13, x13, #0x8
  10250c:	2a032231 	orr	w17, w17, w3, lsl #8
  102510:	2a106250 	orr	w16, w18, w16, lsl #24
  102514:	aa0e01ee 	orr	x14, x15, x14
  102518:	2a11020f 	orr	w15, w16, w17
  10251c:	aa0f81ce 	orr	x14, x14, x15, lsl #32
  102520:	f800852e 	str	x14, [x9], #8
  102524:	eb08013f 	cmp	x9, x8
  102528:	54fffd63 	b.cc	1024d4 <memcpy+0xb4>  // b.lo, b.ul, b.last
  10252c:	17ffffd8 	b	10248c <memcpy+0x6c>
