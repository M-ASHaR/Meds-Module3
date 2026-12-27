
.data

# Store the six machine-code instructions
instructions:
    .word 0x007302B3
    .word 0x00A30293
    .word 0x00742623
    .word 0x00628863
    .word 0x123452B7
    .word 0x010000EF

# Print column headings
heading: .string "Opcode\trd\trs1\tfunct3\n"

.text
.globl main

main:
    # Print headings
    la a0, heading
    addi a7, zero, 4
    ecall

    # Load instruction array address
    la s0, instructions

    # Set instruction count to 6
    addi s1, zero, 6

decode_loop:
    # Load current instruction
    lw t0, 0(s0)

    # Extract opcode
    andi t1, t0, 127

    # Print opcode
    addi a0, t1, 0
    addi a7, zero, 1
    ecall

    # Print tab
    addi a0, zero, 9
    addi a7, zero, 11
    ecall

    # Extract rd
    srli t1, t0, 7
    andi t1, t1, 31

    # Print rd
    addi a0, t1, 0
    addi a7, zero, 1
    ecall

    # Print tab
    addi a0, zero, 9
    addi a7, zero, 11
    ecall

    # Extract rs1
    srli t1, t0, 15
    andi t1, t1, 31

    # Print rs1
    addi a0, t1, 0
    addi a7, zero, 1
    ecall

    # Print tab
    addi a0, zero, 9
    addi a7, zero, 11
    ecall

    # Extract funct3
    srli t1, t0, 12
    andi t1, t1, 7

    # Print funct3
    addi a0, t1, 0
    addi a7, zero, 1
    ecall

    # Move to next line
    addi a0, zero, 10
    addi a7, zero, 11
    ecall

    # Move to next instruction
    addi s0, s0, 4
    addi s1, s1, -1

    # Repeat until all six instructions are decoded
    bne s1, zero, decode_loop

    # Exit program
    addi a7, zero, 10
    ecall
