use crate::console;
use crate::synchronization::{interface::Mutex, NullLock};
use core::fmt;

#[cfg(feature = "bsp_raspi4b")]
const UART_BASE: u64 = 0xfe20_1000;

#[cfg(feature = "bsp_raspi3b")]
const UART_BASE: u64 = 0x3f20_1000;

struct QemuOutputInner {
    chars_written: usize,
}

struct QemuOutput {
    inner: NullLock<QemuOutputInner>,
}

static QEMU_OUTPUT: QemuOutput = QemuOutput::new();

impl QemuOutputInner {
    const fn new() -> QemuOutputInner {
        QemuOutputInner { chars_written: 0 }
    }

    /// Send a character.
    fn write_char(&mut self, c: char) {
        unsafe {
            core::ptr::write_volatile(UART_BASE as *mut u8, c as u8);
        }

        self.chars_written += 1;
    }
}

impl fmt::Write for QemuOutputInner {
    fn write_str(&mut self, s: &str) -> fmt::Result {
        for c in s.chars() {
            // Convert newline to carrige return + newline.
            if c == '\n' {
                self.write_char('\r')
            }

            self.write_char(c);
        }

        Ok(())
    }
}

impl QemuOutput {
    /// Create a new instance.
    pub const fn new() -> QemuOutput {
        QemuOutput {
            inner: NullLock::new(QemuOutputInner::new()),
        }
    }
}

/// Passthrough of `args` to the `core::fmt::Write` implementation, but guarded by a Mutex to
/// serialize access.
impl console::interface::Write for QemuOutput {
    fn write_fmt(&self, args: core::fmt::Arguments) -> fmt::Result {
        // Fully qualified syntax for the call to `core::fmt::Write::write_fmt()` to increase
        // readability.
        // core::fmt::Write::write_fmt trait的完全限定语法
        self.inner.lock(|inner| fmt::Write::write_fmt(inner, args))
    }
}

impl console::interface::Statistics for QemuOutput {
    fn chars_written(&self) -> usize {
        self.inner.lock(|inner| inner.chars_written)
    }
}

impl console::interface::All for QemuOutput {}

pub fn console() -> &'static dyn console::interface::All {
    &QEMU_OUTPUT
}
