pub mod console;
pub mod cpu;


#[inline(always)]
pub fn board_name() -> &'static str {
    #[cfg(feature = "bsp_raspi4b")]
    {
        "Raspberry Pi 4b"
    }

    #[cfg(feature = "bsp_raspi3b")]
    {
        "Raspberry Pi 3b"
    }
}
