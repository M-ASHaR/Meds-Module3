.text
.globl main
main:
    li t0, 0xDEADBEEF
    # Extracting loweest byte
    andi t1, t0, 0xFF
    addi a7, zero, 1
    mv a0, t1
    ecall
    # New line
    addi a7, zero, 11
    addi a0, zero, 10
    ecall    
    # Extracting second byte
    srli t2, t0, 8
    andi t2, t2, 0xFF
    addi a7, zero, 1
    mv a0, t2
    ecall
    # New line
    addi a7, zero, 11
    addi a0, zero, 10
    ecall 
    # Extracting DEAD
    srli t3, t0, 16
    addi a7, zero, 1
    mv a0, t3
    ecall
    
    addi a7, zero, 10
    ecall
    