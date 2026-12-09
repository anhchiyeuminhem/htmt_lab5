        .data
classA: .word 72, 55, 90, 48, 63, 85, 39, 77, 60, 94
mFail:  .asciiz "failed\n"
mPass:  .asciiz "passed\n"
        .text
        .globl main
main:
    la   $s0, classA
    addi $s1, $zero, 5
    addi $s2, $zero, 59
    lw   $t1, 4($s0)
    add  $t2, $t1, $s1
    sw   $t2, 4($s0)
    slt  $t3, $t2, $s2
    beq  $t3, $zero, passed
    la   $a0, mFail
    j    print
passed:
    la   $a0, mPass
print:
    li   $v0, 4
    syscall
    li   $v0, 10
    syscall
