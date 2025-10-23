use crate::bsp;

pub mod interface {

    // `core::fmt::Write` is exactly what we need for now. Re-export it here because
    // implementing `console::Write` gives a better hint to the reader about the
    // intention.
    pub use core::fmt::Write;
}

pub fn console() -> impl interface::Write {
    bsp::console::console()
}
