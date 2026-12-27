.data
array: .word 1, -5, 2, -15, 3, 6, -2, 40, 12, -10, 41, 18

sum_msg: .string "Array Sum: "
min_msg: .string "\nMinimum: "
max_msg: .string "\nMaximum: "
neg_msg: .string "\nNegative Count: "

.text
.globl main

main:
    # Print the sum label
    la a0, sum_msg
    addi a7, zero, 4
    ecall

    # Call sum_array
    la a0, array
    addi a1, zero, 12
    jal ra, sum_array

    # Print the sum
    addi a7, zero, 1
    ecall

    # Print the minimum label
    la a0, min_msg
    addi a7, zero, 4
    ecall

    # Call find_min
    la a0, array
    addi a1, zero, 12
    jal ra, find_min

    # Print the minimum
    addi a7, zero, 1
    ecall

    # Print the maximum label
    la a0, max_msg
    addi a7, zero, 4
    ecall

    # Call find_max
    la a0, array
    addi a1, zero, 12
    jal ra, find_max

    # Print the maximum
    addi a7, zero, 1
    ecall

    # Print the negative count label
    la a0, neg_msg
    addi a7, zero, 4
    ecall

    # Call count_negative
    la a0, array
    addi a1, zero, 12
    jal ra, count_negative

    # Print the negative count
    addi a7, zero, 1
    ecall

    # Exit the program
    addi a7, zero, 10
    ecall


# Function 1: Calculate array sum
sum_array:
    addi t0, a0, 0
    addi t1, a1, 0
    addi t2, zero, 0

sum_loop:
    beq t1, zero, sum_done

    lw t3, 0(t0)
    add t2, t2, t3

    addi t0, t0, 4
    addi t1, t1, -1

    jal zero, sum_loop

sum_done:
    addi a0, t2, 0
    ret


# Function 2: Find smallest number
find_min:
    lw t2, 0(a0)

    addi t0, a0, 4
    addi t1, a1, -1

min_loop:
    beq t1, zero, min_done

    lw t3, 0(t0)

    blt t2, t3, min_skip
    addi t2, t3, 0

min_skip:
    addi t0, t0, 4
    addi t1, t1, -1

    jal zero, min_loop

min_done:
    addi a0, t2, 0
    ret


# Function 3: Find largest number
find_max:
    lw t2, 0(a0)

    addi t0, a0, 4
    addi t1, a1, -1

max_loop:
    beq t1, zero, max_done

    lw t3, 0(t0)

    blt t3, t2, max_skip
    addi t2, t3, 0

max_skip:
    addi t0, t0, 4
    addi t1, t1, -1

    jal zero, max_loop

max_done:
    addi a0, t2, 0
    ret


# Function 4: Count negative numbers
count_negative:
    addi t0, a0, 0
    addi t1, a1, 0
    addi t2, zero, 0

neg_loop:
    beq t1, zero, neg_done

    lw t3, 0(t0)

    bge t3, zero, neg_skip
    addi t2, t2, 1

neg_skip:
    addi t0, t0, 4
    addi t1, t1, -1

    jal zero, neg_loop

neg_done:
    addi a0, t2, 0
    ret
