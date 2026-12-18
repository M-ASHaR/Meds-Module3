.text
.globl main
main:
    addi a7, zero, 5
    ecall
    mv t0, a0

    addi a7, zero, 5
    ecall 
    mv t1, a0
    
    add t2, t1, t0
    mv a0, t2
    
    addi a7, zero, 1
    ecall
    
    addi a7, zero, 10
    ecall	    

    