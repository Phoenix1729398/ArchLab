.data
msg1:   .asciiz "Enter n1: "
msg2:   .asciiz "Enter n2: "
result: .asciiz "Sum is: "

.text
.globl main

main:
    # Prompt for n1
    li $v0, 4
    la $a0, msg1
    syscall

    li $v0, 5
    syscall
    move $t0, $v0      # n1 ? $t0

    # Prompt for n2
    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 5
    syscall
    move $t1, $v0      # n2 ? $t1

    # Initialize sum = 0
    li $t2, 0          # sum

loop:
    bgt $t0, $t1, done   # if n1 > n2 ? stop

    add $t2, $t2, $t0    # sum += current value
    addi $t0, $t0, 1     # n1++

    j loop

done:
    # Print result message
    li $v0, 4
    la $a0, result
    syscall

    # Print sum
    li $v0, 1
    move $a0, $t2
    syscall

    # Exit
    li $v0, 10
    syscall