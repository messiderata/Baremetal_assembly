
# ============================================================
# STM32WB55 - Assembly Only Project
# ============================================================

CC      = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy
OBJDUMP = arm-none-eabi-objdump
SIZE    = arm-none-eabi-size

TARGET = final
MACH   = cortex-m4

# Source files
SRC = startup.s main.s

# Object files
OBJ = startup.o main.o

# Linker script
LINKER = stm32wb55.ld

# Assembly flags
CFLAGS = -mcpu=$(MACH) -mthumb -g3 -O0 -Wall

# Linker flags
LDFLAGS = -mcpu=$(MACH) -mthumb \
          -nostdlib \
          -T $(LINKER) \
          -Wl,-Map=$(TARGET).map \
          -Wl,--gc-sections \
          -Wl,--print-memory-usage

# Default target
all: $(TARGET).elf $(TARGET).bin $(TARGET).lst

# Compile each assembly file into its own object file
%.o: %.s
	$(CC) $(CFLAGS) -c $< -o $@

# Link both object files
$(TARGET).elf: $(OBJ) $(LINKER)
	$(CC) $(LDFLAGS) -o $@ $(OBJ)

# Generate binary firmware
$(TARGET).bin: $(TARGET).elf
	$(OBJCOPY) -O binary $< $@

# Generate disassembly listing
$(TARGET).lst: $(TARGET).elf
	$(OBJDUMP) -d -S $< > $@

# Display memory usage
size: $(TARGET).elf
	$(SIZE) -A $<

# Clean generated files
clean:
	rm -f *.o *.elf *.map *.bin *.lst

# Flash through ST-LINK / OpenOCD
flash: $(TARGET).elf
	openocd -f interface/stlink.cfg \
	        -f target/stm32wbx.cfg \
	        -c "program $(TARGET).elf verify reset exit"

# Start OpenOCD for debugging
debug:
	openocd -f interface/stlink.cfg \
	        -f target/stm32wbx.cfg

# Clean generated files
clean:
	rm -f *.o *.elf *.map *.hex *.bin *.lst

.PHONY: all clean flash debug size
