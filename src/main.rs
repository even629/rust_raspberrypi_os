#![no_main]
#![no_std]

mod bsp;
mod console;
mod cpu;
mod driver;
mod panic_wait;
mod print;
mod synchronization;

unsafe fn kernel_init() -> ! {
    // driver init
    
    kernel_main();
}

fn kernel_main() ->!{
    let val = console::console().chars_written();

    println!("[0] Hello from Rust!, init chars written {}", val);

    let val = console::console().chars_written();

    println!("[1] Chars written: {}", val);

    println!("[2] Stopping here.");

    cpu::wait_forever();
}
