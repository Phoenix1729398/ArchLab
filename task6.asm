.data
A:  .word 1,2,3,4,5,6,7,8,9,10   # example array

.text
.globl main

main:
    la   $s7, A        # base address of A
    li   $s0, 0        # i = 0
    li   $s1, 0        # t = 0
    li   $s6, 10       # loop limit (i < 10)

loop:
    bge  $s0, $s6, done   # if i >= 10 ? exit

    sll  $t0, $s0, 2      # offset = i * 4
    add  $t0, $t0, $s7    # address of A[i]

    lw   $a0, 0($t0)      # A[i]
    lw   $a1, 4($t0)      # A[i+1]

    jal  addfun           # call function

    add  $s1, $s1, $v0    # t += result

    addi $s0, $s0, 2      # i += 2
    j    loop

done:
    li   $v0, 10
    syscall

# function: addfun(int a, int b)
addfun:
    add  $v0, $a0, $a1    # res = a + b
    jr   $ra