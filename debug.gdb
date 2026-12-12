target extended-remote | openocd -f openocd.cfg -c "gdb_port pipe; log_output /dev/stderr"
monitor reset halt
load
set $msp = (unsigned int)&stack_top
set $xpsr = 0x01000000
set $pc = (unsigned int)&reset_handler & ~1
set {unsigned int}0xe000ed08 = (unsigned int)&vector_table
display/i $pc
frame
