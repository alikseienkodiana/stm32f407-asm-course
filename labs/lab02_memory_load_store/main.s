.syntax unified
.cpu cortex-m4
.thumb
.global main

@ Lab 02, variant 1: X = 42, Y = 15
@ Plan: X -> A, Y -> B, then read A and B back
@ from RAM, add them and put the sum into C.

.data
.balign 4
A:
    .space 4            @ word for X
B:
    .space 4            @ word for Y
C:
    .space 4            @ word for the sum

.text
.type main, %function
.thumb_func
main:
    @ pointers to the three variables
    ldr r4, =A          @ R4 holds the address of A
    ldr r5, =B          @ R5 holds the address of B
    ldr r6, =C          @ R6 holds the address of C

    @ step 1: write the inputs into RAM
    mov r0, #42         @ X
    str r0, [r4]        @ mem[A] = 42 -> bytes 2A 00 00 00
    mov r1, #15         @ Y
    str r1, [r5]        @ mem[B] = 15 -> bytes 0F 00 00 00

    @ step 2: read them back, the sum is built from RAM values only
    ldr r2, [r4]        @ R2 = mem[A]
    ldr r3, [r5]        @ R3 = mem[B]
    add r7, r2, r3      @ R7 = 42 + 15 = 57 (0x39)

    @ step 3: save the sum
    str r7, [r6]        @ mem[C] = 57 -> bytes 39 00 00 00

stop:
    nop
    b stop
.size main, .-main
