.data
# Input array b
b: .word 1, 2, 3, 4, 5, 6

# Output array a (same size as b)
a: .space 24              # 6 integers × 4 bytes

.text
.globl main

main:
    la   $a0, a            # base address of a
    la   $a1, b            # base address of b
    li   $a2, 6            # n = 6

    li   $t0, 0            # i = 0

    beq  $a2, $zero, exit

loop:
    lw   $t1, 0($a1)       # t1 = b[i]

    slti $t4, $t0, 3       # if i < 3
    bne  $t4, $zero, else

    # i > 2
    lw   $t2, -8($a0)      # a[i-2]
    lw   $t3, -4($a0)      # a[i-1]
    addu $t2, $t2, $t3
    addu $t1, $t2, $t1

else:
    sw   $t1, 0($a0)       # a[i] = value

    addiu $a0, $a0, 4
    addiu $a1, $a1, 4
    addiu $t0, $t0, 1

    bne  $t0, $a2, loop

exit:
    li $v0, 10
    syscall