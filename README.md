# STM32F411 Black Pill blink

`blink.s` toggles the onboard active-low PC13 LED using the reset clock and a
busy-wait loop. No C, startup library, or IDE. It uses GNU Arm Embedded
binutils/GDB, Make, and OpenOCD with an ST-Link over SWD.

```sh
make debug
```

This builds the ELF with assembly line info, loads it into RAM, and stops at
the first instruction in `blink.s`. It leaves the existing flash untouched.

At the GDB prompt:

- `list` — show the assembly source.
- `si` — execute one instruction and show the next source line. Press Enter to repeat.
- `tbreak *led_off`, then `continue` — run through the delay and stop at the LED-off instruction. Use `si` to execute it.
- `continue` — let it blink. Press Ctrl-C to halt it and `quit` to exit.

Reset or power-cycle to boot the existing firmware again. To install blink
permanently, run `make flash` after quitting GDB. This replaces the existing
boot firmware.
