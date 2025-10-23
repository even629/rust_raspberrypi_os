BSP ?= raspi4b

ifeq ($(BSP),raspi3b)
TARGET = aarch64-unknown-none-softfloat
KERNEL_BIN = kernel8.img
QEMU_MACHINE = raspi3b
CPU = cortex-a53
else ifeq ($(BSP),raspi4b)
TARGET = aarch64-unknown-none-softfloat
KERNEL_BIN = kernel8.img
QEMU_MACHINE = raspi4b
CPU = cortex-a72
endif

KERNEL_ELF = target/$(TARGET)/release/kernel
READELF_BINARY    = aarch64-none-elf-readelf
LD_SCRIPT = src/bsp/raspberrypi/kernel.ld
FEATURES = --features bsp_$(BSP)

RUSTFLAGS=-C link-arg=--script=$(LD_SCRIPT) -C target-cpu=$(CPU)
RUSTFLAGS_PEDANTIC = $(RUSTFLAGS) \
    # -D warnings                   \
    # -D missing_docs

LD_SCRIPT_PATH    = $(shell pwd)/src/bsp/raspberrypi
# export for build.rs
export LD_SCRIPT_PATH


.PHONY: all clean qemu

all: clean $(KERNEL_BIN)

$(KERNEL_ELF):
	@RUSTFLAGS="$(RUSTFLAGS_PEDANTIC)" cargo build --release --target $(TARGET) $(FEATURES)

$(KERNEL_BIN): $(KERNEL_ELF)
	rust-objcopy --strip-all -O binary $(KERNEL_ELF) $(KERNEL_BIN)
	@du -h $(KERNEL_BIN)

qemu: $(KERNEL_BIN)
	qemu-system-aarch64 -M $(QEMU_MACHINE) -cpu $(CPU) -kernel $(KERNEL_BIN) -display none -serial stdio

qemu-asm: $(KERNEL_BIN)
	qemu-system-aarch64 -M $(QEMU_MACHINE) -cpu $(CPU) -kernel $(KERNEL_BIN) -display none -d in_asm

debug:
	qemu-system-aarch64 -M $(QEMU_MACHINE) -cpu $(CPU) -kernel $(KERNEL_BIN) -display none -serial stdio -s -S

clean:
	cargo clean
	rm -f $(KERNEL_BIN)

readelf: $(KERNEL_ELF)
	@$(READELF_BINARY) --headers $(KERNEL_ELF)
