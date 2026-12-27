
.data
array: .word 1, 2, 3, 4

.text
.globl main

main:
    # Call max(20, 50)
    addi a0, zero, 20
    addi a1, zero, 50
    jal ra, max

    # Print maximum
    addi a7, zero, 1
    ecall
    addi a0, zero, 10
    addi a7, zero, 11
    ecall

    # Call sum_array(array, 4)
    la a0, array
    addi a1, zero, 4
    jal ra, sum_array

    # Print array sum
    addi a7, zero, 1
    ecall

    # Exit
    addi a7, zero, 10
    ecall

max:
    blt a0, a1, second
    ret

second:
    addi a0, a1, 0
    ret

sum_array:
    addi t0, a0, 0
    addi t1, a1, 0
    addi t2, zero, 0

loop:
    beq t1, zero, done

    lw t3, 0(t0)
    add t2, t2, t3

    addi t0, t0, 4
    addi t1, t1, -1

    jal zero, loop

done:
    addi a0, t2, 0
    ret
