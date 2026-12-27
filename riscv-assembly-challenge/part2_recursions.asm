
.data

# Store results for fib(0) to fib(20)
cache: .word -1, -1, -1, -1, -1, -1, -1
       .word -1, -1, -1, -1, -1, -1, -1
       .word -1, -1, -1, -1, -1, -1, -1

msg1: .string "fib(10) = "
msg2: .string "\nfib(15) = "
msg3: .string "\nfib(20) = "

.text
.globl main

main:
    # Calculate fib(10)
    la a0, msg1
    addi a7, zero, 4
    ecall

    addi a0, zero, 10
    jal ra, fib

    addi a7, zero, 1
    ecall

    # Calculate fib(15)
    la a0, msg2
    addi a7, zero, 4
    ecall

    addi a0, zero, 15
    jal ra, fib

    addi a7, zero, 1
    ecall

    # Calculate fib(20)
    la a0, msg3
    addi a7, zero, 4
    ecall

    addi a0, zero, 20
    jal ra, fib

    addi a7, zero, 1
    ecall

    # Exit
    addi a7, zero, 10
    ecall


# Recursive Fibonacci function
fib:
    # Check base cases
    beq a0, zero, zero_case

    addi t0, zero, 1
    beq a0, t0, one_case

    # Find cache address
    slli t0, a0, 2
    la t1, cache
    add t1, t1, t0

    # Check if result is already calculated
    lw t2, 0(t1)
    addi t3, zero, -1
    bne t2, t3, cached

    # Save original values on stack
    addi sp, sp, -16
    sw ra, 12(sp)
    sw a0, 8(sp)

    # Calculate fib(n-1)
    addi a0, a0, -1
    jal ra, fib

    # Save first result
    sw a0, 4(sp)

    # Calculate fib(n-2)
    lw a0, 8(sp)
    addi a0, a0, -2
    jal ra, fib

    # Add fib(n-1) and fib(n-2)
    lw t0, 4(sp)
    add a0, a0, t0

    # Store calculated result in cache
    lw t1, 8(sp)
    slli t1, t1, 2
    la t2, cache
    add t2, t2, t1
    sw a0, 0(t2)

    # Restore return address and stack
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

cached:
    # Return previously calculated result
    addi a0, t2, 0
    ret

zero_case:
    addi a0, zero, 0
    ret

one_case:
    addi a0, zero, 1
    ret
