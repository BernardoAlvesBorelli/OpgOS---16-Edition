# Variáveis
ASM = nasm
BOOT_DIR = boot
BIN_DIR = .
BOOT_SRC = $(BOOT_DIR)/bootloader.asm
BOOT_BIN = $(BIN_DIR)/bootloader.bin

all: $(BOOT_BIN)

$(BOOT_BIN): $(BOOT_SRC)
	$(ASM) -f bin $(BOOT_SRC) -o $(BOOT_BIN)

clean:
	rm -f $(BOOT_BIN)