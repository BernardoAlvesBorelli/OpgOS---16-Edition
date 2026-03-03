ASM = nasm
BOOT_SRC = boot/bootloader.asm
KERNEL_SRC = kernel/kernel.asm
DRIVERS = drivers/video.asm drivers/keyboard.asm kernel/syscalls.asm libs/string.asm kernel/shell.asm
IMG = OpgOS.bin

all: $(IMG)

$(IMG): bootloader.bin kernel.bin
	cat bootloader.bin kernel.bin > $(IMG)
	truncate -s 10240 $(IMG)

bootloader.bin: $(BOOT_SRC) boot/print.asm
	$(ASM) -f bin $(BOOT_SRC) -o bootloader.bin

kernel.bin: $(KERNEL_SRC) $(DRIVERS)
	$(ASM) -f bin -I./ $(KERNEL_SRC) -o kernel.bin

clean:
	rm -f *.bin $(IMG)