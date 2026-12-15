        .syntax unified
        .cpu cortex-m4
        .thumb

        .section .text
        .global main
        .type main, %function
        .thumb_func

@ ---------------------------------------------
@ Lab 01, variant 1
@ Input numbers: A = 42, B = 15
@ Expected: R2 = 57 (0x39), R3 = 27 (0x1B)
@ ---------------------------------------------
        .equ    NUM_A, 42
        .equ    NUM_B, 15

main:
        mov     r0, #NUM_A     @ first operand goes to R0
        mov     r1, #NUM_B     @ second operand goes to R1

        add     r2, r0, r1     @ sum:        42 + 15 = 57
        sub     r3, r0, r1     @ difference: 42 - 15 = 27

stop:
        nop
        b       stop

.size main, .-main
