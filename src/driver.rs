use crate::{
    println,
    synchronization::{NullLock, interface::Mutex},
};

const NUM_DRIVERS: usize = 5;

pub mod interface {
    pub trait DeviceDriver {
        fn compatible(&self) -> &'static str;

        unsafe fn init(&self) -> Result<(), &'static str> {
            Ok(())
        }
    }
}

pub type DeviceDriverPostInitCallback = unsafe fn() -> Result<(), &'static str>;

#[derive(Clone, Copy)]
pub struct DeviceDriverDescriptor {
    device_driver: &'static (dyn interface::DeviceDriver + Sync),
    post_init_callback: Option<DeviceDriverPostInitCallback>,
}

struct DriverManagerInner {
    next_index: usize,
    descriptors: [Option<DeviceDriverDescriptor>; NUM_DRIVERS],
}

// 驱动manager
pub struct DriverManager {
    inner: NullLock<DriverManagerInner>,
}

// DeviceDriverDescriptor
impl DeviceDriverDescriptor {
    pub fn new(
        device_driver: &'static (dyn interface::DeviceDriver + Sync),
        post_init_callback: Option<DeviceDriverPostInitCallback>,
    ) -> Self {
        Self {
            device_driver,
            post_init_callback,
        }
    }
}
// DriverManagerInner
impl DriverManagerInner {
    pub const fn new() -> Self {
        Self {
            next_index: 0,
            descriptors: [None; NUM_DRIVERS],
        }
    }
}

impl DriverManager {
    pub const fn new() -> Self {
        Self {
            inner: NullLock::new(DriverManagerInner::new()),
        }
    }
    pub fn register_driver(&self, descripter: DeviceDriverDescriptor) {
        self.inner.lock(|inner| {
            inner.descriptors[inner.next_index] = Some(descripter);
            inner.next_index += 1;
        })
    }
    pub fn for_each_descriptor(&self, f: impl FnMut(&DeviceDriverDescriptor)) {
        self.inner.lock(|inner| {
            inner
                .descriptors
                .iter()
                .filter_map(|x| x.as_ref())
                .for_each(f);
        })
    }
    pub unsafe fn init_drivers(&self) {
        self.for_each_descriptor(|descriptor| {
            if let Err(err) = descriptor.device_driver.init() {
                // init
                panic!(
                    "Error occurs while initializing driver: {}: {}",
                    descriptor.device_driver.compatible(),
                    err
                );
            }
            // post init
            if let Some(callback) = descriptor.post_init_callback {
                if let Err(err) = callback() {
                    panic!(
                        "Error occurs while post-initializing driver: {}: {}",
                        descriptor.device_driver.compatible(),
                        err
                    );
                }
            }
        });
    }
    pub fn enumerate(&self) {
        let mut i = 1_usize;
        self.for_each_descriptor(|descriptor| {
            println!("[{}]: {}", i, descriptor.device_driver.compatible());
            i += 1;
        });
    }
}
// DriverManager::new must be const fn
static DRIVER_MANAGER: DriverManager = DriverManager::new();

pub fn driver_manager() -> &'static DriverManager {
    &DRIVER_MANAGER
}
