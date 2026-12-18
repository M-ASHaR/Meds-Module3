.text
.globl main
main:
addi a0, zero, 42
addi a1, zero, 58
add a3, a0, a1
addi a0, zero, 1
mv a1, a3
ecall
addi a0, zero, 10
ecall