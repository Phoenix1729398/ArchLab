.data
msg: .asciiz "Result: "

.text
.globl main

# Macro definition
.macro ADD_TWO ($reg1, $reg2, $result)
    add $result, $reg1, $reg2
.end_macro

main:
    li $t0, 5
    li $t1, 7

    # Using macro
    ADD_TWO ($t0, $t1, $t2)

    # Print string
    li $v0, 4
    la $a0, msg
    syscall

    # Print integer
    li $v0, 1
    move $a0, $t2
    syscall

    # Exit
    li $v0, 10
    syscall