.text
.globl main
main:
addi a7, zero, 5
ecall
mv t2, a0

addi t0, zero, 1
addi t1, zero, 0
loop:
	blt t2, t0, done
	add t1, t1, t0
	addi t0, t0, 1
	jal zero, loop
done:
addi a7, zero, 1
mv a0, t1
ecall
addi a7, zero, 10
ecall
