.text
.global main
main:
addi a7, zero, 5
ecall
mv t0, a0
li t1, 1
li t2, 1

loop:
blt t0, t1, done
mul t2, t2, t1
addi t1, t1, 1
jal zero, loop

done:
li a7, 1
mv a0, t2
ecall
jal zero, exit

exit:
li a7, 10
ecall