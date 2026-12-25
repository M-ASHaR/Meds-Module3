.data
positive_msg: .string "Number is Positive."
negative_msg: .string "Number is Negative."
zero_msg: .string "Number is zero."
.text
.global main
main:
addi a7, zero, 5
ecall
mv t0, a0

#check for N<0
blt t0, zero, negative
#check for N>0
blt zero, t0, positive
#check for N=0
la a0, zero_msg
li a7,4
ecall
jal zero, exit

negative:
la a0, negative_msg
li a7, 4
ecall
jal zero, exit

positive:
la a0, positive_msg
li a7, 4
ecall
jal zero, exit

exit:
li a7, 10
ecall
