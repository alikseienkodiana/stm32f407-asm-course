.syntax unified
.cpu cortex-m4
.thumb
.global main

@ Lab 04, variant 1
@ positive_sum   = sum of values > 0
@ negative_count = number of values < 0   (zero is skipped)
@ result         = positive_sum + negative_count * 4
@ R0 pointer, R1 counter, R2 value, R3 sum/result, R4 count, R5 temp

.data
values:
    .byte 13, -10, 0, 14, -18, -9, 12, -19, 16

.text
.type main, %function
.thumb_func
main:
    ldr r0, =values       @ R0 = pointer to the first signed byte
    mov r1, #9            @ 9 elements to check
    mov r3, #0            @ positive_sum = 0
    mov r4, #0            @ negative_count = 0

walk:
    ldrsb r2, [r0]        @ signed byte -> 32-bit value (0xF6 -> 0xFFFFFFF6)
    cmp r2, #0            @ flags from R2 - 0
    blt neg_found         @ R2 < 0 (signed): go count it
    beq step              @ R2 == 0: nothing to do
    add r3, r3, r2        @ R2 > 0: positive_sum += R2
    b step
neg_found:
    add r4, r4, #1        @ negative_count += 1
step:
    add r0, r0, #1        @ next byte
    subs r1, r1, #1       @ one element less, sets Z at the end
    bne walk
    @ here R3 = 55 (positive_sum), R4 = 4 (negative_count)

    lsl r5, r4, #2        @ R5 = negative_count * 4 = 16
    add r3, r3, r5        @ R3 = 55 + 16 = 71 (0x47)

stop:
    nop
    b stop
.size main, .-main
