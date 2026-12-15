.syntax unified
.cpu cortex-m4
.thumb
.global main

@ Lab 03, variant 1 - swap elements 1 and 3
@ in a word array and in a byte array.
@ before: [10, 20, 30, 40, 50]
@ after:  [10, 40, 30, 20, 50]  (both arrays)

.data
bytes:
    .byte 10, 20, 30, 40, 50    @ 5 elements x 1 byte
.balign 4                       @ word array must start at a multiple of 4
numbers:
    .word 10, 20, 30, 40, 50    @ 5 elements x 4 bytes

.text
.type main, %function
.thumb_func
main:
    ldr r0, =numbers    @ R0 = base of the word array
    ldr r1, =bytes      @ R1 = base of the byte array

    @ words: offset = index * 4
    ldr r2, [r0, #4]    @ R2 = numbers[1] = 20 (saved before any write)
    ldr r3, [r0, #12]   @ R3 = numbers[3] = 40 (saved before any write)
    str r3, [r0, #4]    @ numbers[1] = 40
    str r2, [r0, #12]   @ numbers[3] = 20

    @ bytes: offset = index * 1
    ldrb r4, [r1, #1]   @ R4 = bytes[1] = 20
    ldrb r5, [r1, #3]   @ R5 = bytes[3] = 40
    strb r5, [r1, #1]   @ bytes[1] = 40
    strb r4, [r1, #3]   @ bytes[3] = 20

stop:
    nop
    b stop
.size main, .-main
