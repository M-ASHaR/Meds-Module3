.data
array: .word 10, 20, 30, 40, 50

.text
.globl main

main:
    la s0, array
    # Left index
    addi t0, zero, 0    
    # Right index  
    addi t1, zero, 4      

loop:
    bge t0, t1, print

    # Calculate left address
    slli t2, t0, 2
    add t2, s0, t2

    # Calculate right address
    slli t3, t1, 2
    add t3, s0, t3

    # Swap values
    lw t4, 0(t2)
    lw t5, 0(t3)
    sw t5, 0(t2)
    sw t4, 0(t3)

    # Move indexes
    addi t0, t0, 1
    addi t1, t1, -1

    jal zero, loop

print:
    addi t0, zero, 0

print_loop:
    addi t1, zero, 5
    bge t0, t1, exit

    slli t2, t0, 2
    add t2, s0, t2
    lw a0, 0(t2)

    addi a7, zero, 1
    ecall

    addi a0, zero, 32
    addi a7, zero, 11
    ecall

    addi t0, t0, 1
    jal zero, print_loop

exit:
    addi a7, zero, 10
    ecall