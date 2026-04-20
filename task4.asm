.data
A: .space 400     # array of 100 integers

.text
.globl main

main:
    add  $t0, $zero, $zero     # i = 0
    addi $t1, $zero, 100       # limit = 100
    la   $t2, A                # base address of array

LOOP:
    slt  $t5, $t0, $t1         # if i < 100
    beq  $t5, $zero, END       # exit if false

    sll  $t3, $t0, 2           # offset = i * 4
    add  $t4, $t2, $t3         # address of A[i]
    sw   $t0, 0($t4)           # A[i] = i

    addi $t0, $t0, 1           # i++

    j LOOP

END:
    li $v0, 10
    syscall