# MEDS Lab – Module 3: RISC-V ISA (Day 2)

## 1. Tasks

### Task 1: Arithmetic Using Shifts
Compute `(b * 8) - (c / 4)` using shift and subtraction instructions.

![Task 1 Output](Task_1.png)

### Task 2: Byte Extraction Using AND and Shifts
Extract the lower byte, second byte, and upper half-word from `0xDEADBEEF` using bitwise AND and shift instructions.

![Task 2 Output](Task_2.png)

### Task 3: Sum of an 8-Word Array
Create an array of eight words in the `.data` section and calculate their total sum using load instructions and a loop.

![Task 3 Output](Task_3.png)

### Task 4: Maximum Value in an Array
Find the maximum value in an array of ten signed integers, including negative numbers, using comparison and branch instructions.

![Task 4 Output](Task_4.png)

### Task 5: Load Instructions and Little-Endian Verification
Store `0xDEADBEEF` in memory and load it as a word, half-words at offsets 0 and 2, and a byte to verify little-endian memory representation.

![Task 5 Output](Task_5.png)

## 2. Explanation

The tasks cover RISC-V arithmetic and logical operations, bit manipulation, shift instructions, array processing, memory access using load instructions, signed comparisons, and little-endian byte ordering.

All programs were written in RISC-V assembly and executed using RARS and Venus simulators. Screenshots are included to demonstrate the execution results.

