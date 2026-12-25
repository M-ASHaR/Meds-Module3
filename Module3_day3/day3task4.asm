.data
array: .word 10, 20, 30, 40, 50, 70

.text
.globl main

main:
    la s0, array
    addi s1, zero, 55      # Number to search
    addi t0, zero, 0       # Low
    addi t1, zero, 5       # High

loop:
    blt t1, t0, not_found
    # mid = (low + high) / 2
    add t2, t0, t1
    srli t2, t2, 1
    # Load array[mid]
    slli t3, t2, 2
    add t3, s0, t3
    lw t4, 0(t3)
    # Check if found
    beq t4, s1, found
    # Search right half
    blt t4, s1, right
    # Search left half
    addi t1, t2, -1
    jal zero, loop
right:
    addi t0, t2, 1
    jal zero, loop
found:
    addi a0, t2, 0
    jal zero, print
not_found:
    addi a0, zero, -1
print:
    addi a7, zero, 1
    ecall
    addi a7, zero, 10
    ecall
