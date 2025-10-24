#![no_main]
#![no_std]

mod bsp;
mod console;
mod cpu;
mod panic_wait;
mod print;
mod synchronization;

unsafe fn kernel_init() -> ! {
    let val = console::console().chars_written();
    assert!(val == 0);
    print!("[0] Hello from Rust!, init chars written: {}\n", val);

    let val = console::console().chars_written();
    assert!(val == 22);

    print!("[1] Chars written: {}\n", val);

    print!("[2] Stopping here.\n");

    cpu::wait_forever()
}
