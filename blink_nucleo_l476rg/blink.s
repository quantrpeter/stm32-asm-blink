.syntax unified
.cpu cortex-m4
.thumb

.equ RCC_AHB2ENR, 0x4002104C
.equ GPIOA,       0x48000000
.equ MODER,       0x00
.equ BSRR,        0x18
.equ LED,         (1 << 5)
.equ DELAY_COUNT, 250000

.section .vectors, "a", %progbits
.word stack_top
.word reset_handler
.rept 14
    .word fault
.endr

.text
.global reset_handler
.thumb_func
reset_handler:
    ldr  r0, =RCC_AHB2ENR
    ldr  r1, [r0]
    orr  r1, r1, #(1 << 0)         @ Enable GPIOA's clock (Bit 0).
    str  r1, [r0]
    ldr  r1, [r0]                  @ Allow the clock enable to take effect.

    ldr  r0, =GPIOA
    movw r3, #LED                  @ Assumes LED = (1 << 5) = 0x0020
    lsl  r4, r3, #16               @ BSRR upper half drives the pin low.
    str  r4, [r0, #BSRR]           @ Drive PA5 low (LED off) before output mode.
    ldr  r1, [r0, #MODER]
    bic  r1, r1, #(3 << 10)        @ Clear MODER5[11:10]
    orr  r1, r1, #(1 << 10)        @ PA5 mode = 01 (output).
    str  r1, [r0, #MODER]

led_on:
    str  r3, [r0, #BSRR]           @ PA5 high: LED on.
    bl   delay
led_off:
    str  r4, [r0, #BSRR]           @ PA5 low: LED off.
    bl   delay
    b    led_on

.thumb_func
delay:
    ldr  r2, =DELAY_COUNT
1:
    subs r2, r2, #1
    bne  1b
    bx   lr

.thumb_func
fault:
    b    fault

.data
    .ascii "peter1"
    .balign 4,0xf4
    .ascii "peter2"
    .balign 4
    .asciz "peter3"
    .balign 4
    .asciz "peter4"
    