CROSS_COMPILE ?= arm-none-eabi-

.PHONY: all debug flash clean
all: build/blink-ram.elf

build:
	mkdir -p $@

build/blink.o: blink.s | build
	$(CROSS_COMPILE)as -mcpu=cortex-m4 -mthumb --gdwarf-4 -o $@ $<

build/blink-ram.elf: IMAGE_BASE = 0x20000000
build/blink-flash.elf: IMAGE_BASE = 0x08000000
build/blink-ram.elf build/blink-flash.elf: build/blink.o blink.ld
	$(CROSS_COMPILE)ld --defsym=image_base=$(IMAGE_BASE) -T blink.ld -o $@ $<

debug: build/blink-ram.elf
	$(CROSS_COMPILE)gdb -q -x debug.gdb $<

flash: build/blink-flash.elf
	openocd -f openocd.cfg -c "gdb_port disabled" -c "program $< verify reset exit"

clean:
	rm -rf build
