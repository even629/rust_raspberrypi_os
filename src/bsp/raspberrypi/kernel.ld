/* SPDX-License-Identifier: MIT OR Apache-2.0
 *
 * Copyright (c) 2018-2022 Andre Richter <andre.o.richter@gmail.com>
 */

/* dram start address */
__rpi_phys_dram_start_addr = 0;
/* The physical address at which the the kernel binary will be loaded by the Raspberry's firmware */
__rpi_phys_binary_load_addr = 0x80000;


ENTRY(__rpi_phys_binary_load_addr)


/* 
程序段（Program Headers）
PT_LOAD → 表示这是要加载到内存的段
FLAGS: 4 == R, 5 == RX, 6 == RW
 */
 
PHDRS
{
    segment_boot_core_stack PT_LOAD FLAGS(6);
    segment_data            PT_LOAD FLAGS(6);
    segment_rodata          PT_LOAD FLAGS(4);
    segment_code            PT_LOAD FLAGS(5);
}

SECTIONS
{
    . =  __rpi_phys_binary_load_addr;

    /* 定义启动核的栈,从0x80000向前增长*/
    /* NOLOAD 表示这段不会写进 binary，而是在运行时使用 */
    .boot_core_stack (NOLOAD) :
    {
                                               /*   ^             */
                                               /*   | stack       */
        . += __rpi_phys_binary_load_addr;      /*   | growth      */
                                               /*   | direction   */
        __boot_core_stack_end_exclusive = .;   /*   |             */
    } :segment_boot_core_stack


    .text :
    {
    /*默认情况下，链接器会 删除没有被引用的代码段（叫 "dead code elimination"）。
如果 _start 不被某个函数显式调用（比如 Rust 的入口是 main），链接器可能认为 _start 没用，把它删了*/
        KEEP(*(.text._start))
        *(.text._start_arguments) /* Constants (or statics in Rust speak) read by _start(). */
        *(.text._start_rust)
        *(.text*)
    } :segment_code

    .rodata : ALIGN(8) {
        *(.rodata*)
    } :segment_rodata
    
    /* bss段的作用是为了减少最终可执行文件大小。.bss 数据全是默认 0，无需存储在文件中，运行时系统自动分配并清零即可 */
    /* 存不占空间的占空间数据——运行时占内存，编译后不占文件大小。一般用来存储未初始化或初始化为0的全局变量/静态变量*/
    /* ARM64 ABI: at any point at which memory is accessed via SP, the hardware requires that
     SP mod 16 = 0. The stack must be quad-word aligned. */
    .bss (NOLOAD) : ALIGN(16)
    {
        __bss_start = .;
        *(.bss*)
        . = ALIGN(16);
        __bss_end_exclusive = .;
    } :segment_data
    /* 全局偏移表，用于动态链接 */
    .got : {
        *(.got*)
    }
    /* 裸机不支持动态链接，因此必须确保链接时没有 .got */
    ASSERT(SIZEOF(.got) == 0, "Relocation support not expected")

    /DISCARD/ : { *(.comment*) }
}
