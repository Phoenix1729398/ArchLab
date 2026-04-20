.data
.text
.globl main

# MIDI note macro (MARS only)
.macro note %pitch %duration
    li $v0, 31
    li $a0, %pitch
    li $a1, %duration
    li $a2, 0
    li $a3, 100
    syscall
.end_macro

main:

    note 60 400
    note 62 400
    note 64 400
    note 60 400

    note 60 400
    note 62 400
    note 64 400
    note 60 400

    note 64 400
    note 65 400
    note 67 800

    note 64 400
    note 65 400
    note 67 800

    note 67 300
    note 69 300
    note 67 300
    note 65 300
    note 64 800

    li $v0, 10
    syscall
