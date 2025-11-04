use crate::{cpu, print};
use core::panic::PanicInfo;

// Stop immediately if called a second time.
// 防止panic时又触发了一次panic
fn panic_prevent_reenter() {
    use core::sync::atomic::{AtomicBool, Ordering};
    static PANIC_IN_PROGRESS: AtomicBool = AtomicBool::new(false);

    if !PANIC_IN_PROGRESS.load(Ordering::Relaxed) {
        PANIC_IN_PROGRESS.store(true, Ordering::Relaxed);

        return;
    }

    cpu::wait_forever()
}


#[cfg(not(test))]
#[panic_handler]
fn panic(info: &PanicInfo) -> ! {
    // Protect against panic infinite loops if any of the following code panics itself.
    panic_prevent_reenter();

    let (location, line, column) = match info.location() {
        Some(loc) => (loc.file(), loc.line(), loc.column()),
        _ => ("???", 0, 0),
    };

    print!(
        "Kernel panic!\n\n\
        Panic location:\n      File '{}', line {}, column {}\n\n\
        {}\n",
        location,
        line,
        column,
        info.message()
    );

    cpu::wait_forever()
}
