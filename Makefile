BSP ?= raspi4b

ifeq ($(BSP),raspi3b)
TARGET = aarch64-unknown-none-softfloat
KERNEL_BIN_RELEASE = kernel8.img
KERNEL_BIN_DEBUG   = kernel8-debug.img
QEMU_MACHINE = raspi3b
CPU = cortex-a53
else ifeq ($(BSP),raspi4b)
TARGET = aarch64-unknown-none-softfloat
KERNEL_BIN_RELEASE = kernel8.img
KERNEL_BIN_DEBUG   = kernel8-debug.img
QEMU_MACHINE = raspi4b
CPU = cortex-a72
endif

KERNEL_ELF_RELEASE = target/$(TARGET)/release/kernel
KERNEL_ELF_DEBUG   = target/$(TARGET)/debug/kernel

LD_SCRIPT = src/bsp/raspberrypi/kernel.ld
FEATURES = --features bsp_$(BSP)

RUSTFLAGS=-C link-arg=--script=$(LD_SCRIPT) -C target-cpu=$(CPU)
RUSTFLAGS_DEBUG = $(RUSTFLAGS) -C debuginfo=2 -C opt-level=0

LD_SCRIPT_PATH = $(shell pwd)/src/bsp/raspberrypi
export LD_SCRIPT_PATH

.PHONY: all clean qemu debug qemu-debug

# -----------------------
# 默认构建 release
all: clean $(KERNEL_BIN_RELEASE)

# -----------------------
# Release 构建
$(KERNEL_ELF_RELEASE):
	@RUSTFLAGS="$(RUSTFLAGS)" cargo build --release --target $(TARGET) $(FEATURES)


$(KERNEL_BIN_RELEASE): $(KERNEL_ELF_RELEASE)
	rust-objcopy --strip-all -O binary $(KERNEL_ELF_RELEASE) $(KERNEL_BIN_RELEASE)
	@du -h $(KERNEL_BIN_RELEASE)
# -----------------------
# Debug 构建 (带调试信息，禁止优化)
$(KERNEL_ELF_DEBUG):
	@RUSTFLAGS="$(RUSTFLAGS_DEBUG) -C debuginfo=2 -C opt-level=0" \
	cargo build --target $(TARGET) $(FEATURES)

$(KERNEL_BIN_DEBUG): $(KERNEL_ELF_DEBUG)
	rust-objcopy -O binary $(KERNEL_ELF_DEBUG) $(KERNEL_BIN_DEBUG)
	@du -h $(KERNEL_BIN_DEBUG)
# -----------------------
# QEMU 运行
qemu: $(KERNEL_BIN_RELEASE)
	qemu-system-aarch64 -M $(QEMU_MACHINE) -cpu $(CPU) -kernel $(KERNEL_BIN_RELEASE) -display none -serial stdio

qemu-asm: $(KERNEL_BIN_RELEASE)
	qemu-system-aarch64 -M $(QEMU_MACHINE) -cpu $(CPU) -kernel $(KERNEL_BIN_RELEASE) -display none -d in_asm

# QEMU + GDB 调试
# qemu-debug: $(KERNEL_BIN_DEBUG)
# 	qemu-system-aarch64 -M $(QEMU_MACHINE) -cpu $(CPU) -kernel $(KERNEL_BIN_DEBUG) -display none -serial stdio -s -S


# gdb: $(KERNEL_BIN_DEBUG)
# 	gdb -ex "file $(KERNEL_ELF_DEBUG)" -ex "target remote localhost:1234"

# Clean
clean:
	cargo clean
	rm -f $(KERNEL_BIN_RELEASE) $(KERNEL_BIN_DEBUG)

# -----------------------
# readelf 查看 ELF 信息
readelf: $(KERNEL_ELF_RELEASE)
	readelf --headers $(KERNEL_ELF_RELEASE)

objdump: $(KERNEL_ELF_DEBUG)
	aarch64-linux-gnu-objdump -d $(KERNEL_ELF_DEBUG) > objdump.asm
