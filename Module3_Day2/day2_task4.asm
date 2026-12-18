.data
    array: .word 12, -5, 30, -20, 45, 8, -10, 67, -78, -2
.text
.globl main
main:
    la s0, array       # Base address
    li s1, 10          # Array size
    lw s2, 0(s0)       # max = first element
    li t0, 1           # Start from index 1
loop:
    bge t0, s1, done   # If index >= 10, exit
    slli t1, t0, 2     # Calculate offset = index * 4 because a word is 4 bytes
    add t2, s0, t1     # Calculate current element address
    lw t3, 0(t2)       # Load current element
    blt s2, t3, update # If max < current, update max
next:
    addi t0, t0, 1     # current element index ++
    j loop
update:
    mv s2, t3          # max is now equal to current element
    j next
done:
    li a7, 1
    mv a0, s2
    ecall
    li a7, 10
    ecall
