use crate::console;

struct QemuOutput;

#[cfg(feature = "bsp_raspi4b")]
const UART_BASE: u64 = 0xfe20_1000;

#[cfg(feature = "bsp_raspi3b")]
const UART_BASE: u64 = 0x3f20_1000;

impl console::interface::Write for QemuOutput {
    fn write_str(&mut self, s: &str) -> core::fmt::Result {
        for ch in s.chars() {
            unsafe {
                core::ptr::write_volatile(UART_BASE as *mut u8, ch as u8);
            }
        }
        Ok(())
    }
}

pub fn console() -> impl console::interface::Write {
    QemuOutput {}
}
