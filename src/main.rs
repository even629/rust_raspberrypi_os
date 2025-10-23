#![no_main]
#![no_std]

mod bsp;
mod console;
mod cpu;
mod panic_wait;
mod print;

// Early init code.
unsafe fn kernel_init() -> ! {
    println!("Hello RasberryPi !");
    panic!()
}
