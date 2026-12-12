# STM32F411 Black Pill blink

`blink.s` toggles the onboard active-low PC13 LED using the reset clock and a
busy-wait loop. No C or startup library. It uses GNU Arm Embedded
binutils/GDB, Make, and OpenOCD with an ST-Link over SWD.

## Debug in VS Code

Install [Cortex-Debug](https://marketplace.visualstudio.com/items?itemName=marus25.cortex-debug),
open this folder in VS Code, and connect the ST-Link. In Run and Debug,
select **Debug blink in RAM (ST-Link)** and press **F5**. This builds the
RAM image and stops at the first instruction in `blink.s` without programming
flash.

Use **F11** (Step Into) to step into calls or **F10** (Step Over) to run a call
as one step. For instruction-level stepping, right-click the paused source,
choose **Open Disassembly View**, and step from there.

## Debug in a terminal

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
