.data
word: .word 0xDEADBEEF
.text
.globl main
main:
    la s0, word
    # Load complete 32-bit word
    lw t0, 0(s0)
    # Load first half-word (offset 0)
    lh t1, 0(s0)
    # Load second half-word (offset 2)
    lh t2, 2(s0)
    # Load first byte (offset 0)
    lb t3, 0(s0)
    # Print LW
    li a7, 1
    mv a0, t0
    ecall
    # Newline
    li a7, 11
    li a0, 10
    ecall
    # Print LH offset 0
    li a7, 1
    mv a0, t1
    ecall
    # Newline
    li a7, 11
    li a0, 10
    ecall
    # Print LH offset 2
    li a7, 1
    mv a0, t2
    ecall
    #Newline
    li a7, 11
    li a0, 10
    ecall
    # Print LB offset 0
    li a7, 1
    mv a0, t3
    ecall
    # Exit
    li a7, 10
    ecall
