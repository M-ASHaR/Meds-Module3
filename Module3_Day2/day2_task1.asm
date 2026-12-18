.text
.globl main
main:
	addi t0, zero, 12
	addi t1, zero, 64
	slli a1, t0, 3
	srli a2, t1, 2
	sub t2, a1, a2
	
	addi a7, zero, 1
	mv a0, t2
	ecall
	
	addi a7, zero, 10
	ecall
	
	
