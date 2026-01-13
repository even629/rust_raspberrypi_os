// SPDX-License-Identifier: MIT OR Apache-2.0
//
// Copyright (c) 2018-2023 Andre Richter <andre.o.richter@gmail.com>

//! Conditional reexporting of Board Support Packages.
mod device_driver;

#[cfg(any(feature = "bsp_raspi3b", feature = "bsp_raspi4b"))]
mod raspberrypi;

#[cfg(any(feature = "bsp_raspi3b", feature = "bsp_raspi4b"))]
pub use raspberrypi::*;
