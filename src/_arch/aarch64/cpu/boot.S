.section .text._start


_start:
	      mrs	x0, mpidr_el1
        // Check processor id
        // CONST_CORE_ID_MASK provided by _arch/aarch64/cpu/boot.rs
        and	x0, x0, {CONST_CORE_ID_MASK}
        // BOOT_CORE_ID provided by bsp/raspberrypi/cpu.rs
        // it is linked in .text._start_argument
        ldr     x1, BOOT_CORE_ID
        cmp	x0, x1
        // Hang for all non-primary CPU
        b.ne       proc_hang

        // clear bss
        adrp    x0, __bss_start
        add     x0, x0, #:lo12:__bss_start
        adrp    x1, __bss_end_exclusive
        add     x1, x1, #:lo12:__bss_end_exclusive
.clear_bss_loop:
        cmp     x0, x1
        b.eq    .prepare_rust
        stp     xzr, xzr, [x0], #16
        b .clear_bss_loop

.prepare_rust:
        adrp    x0, __boot_core_stack_end_exclusive
        add     x0, x0, #:lo12:__boot_core_stack_end_exclusive
        mov     sp, x0
        b       _start_rust

.size	_start, . - _start
.type	_start, function
.global	_start


proc_hang:
1:
	wfe
	b 1b
