# MEDS Module 3 – Grand Assignment

## Introduction

This repository contains my work for the MEDS Module 3 Grand Assignment. The assignment covers RISC-V assembly programming, recursive algorithms, instruction encoding, and some basic concepts of the RISC-V architecture.

The programs were written and tested using **RARS (RISC-V Assembler and Runtime Simulator)**.

## Part 1 – Array Operations

In this part, I worked with an array of 12 signed integers, including positive and negative values.

The program contains four functions:

- `sum_array`: Calculates the sum of all array elements.
- `find_min`: Finds the smallest element.
- `find_max`: Finds the largest element.
- `count_negative`: Counts the negative numbers in the array.

### Output Screenshot

![Part 1 – Array Operations](screenshots/part1/array_ops.png)

## Part 2 – Recursive Algorithm

For this part, I implemented the Fibonacci sequence using recursion and memoization.

Memoization stores previously calculated results so that the same calculations do not need to be repeated.

The program calculates:

- Fibonacci of 10 = 55
- Fibonacci of 15 = 610
- Fibonacci of 20 = 6765

### Output Screenshot

![Part 2 – Fibonacci](screenshots/part2/fib_series.png)

## Part 3 – Instruction Encoding

In this part, I studied and manually encoded six RISC-V instructions, covering all six basic instruction formats:

- R-Type
- I-Type
- S-Type
- B-Type
- U-Type
- J-Type

I also created a small program that extracts and displays the opcode, rd, rs1, and funct3 fields from the encoded instructions.

**Note:** Some instruction formats do not contain actual `rd`, `rs1`, or `funct3` fields. In those cases, the program simply extracts the corresponding bit positions.

The manual calculations are available in `docs/ENCODING_WORKSHEET.MD`.

### Output Screenshot

![Part 3 – Instruction Encoding](screenshots/part3/encoding.png)

## Additional Documentation

The `docs` folder contains the following summaries:

- **ENCODING_WORKSHEET.MD:** Manual encoding calculations for six instructions.
- **PRIVILEGED_SUMMARY.md:** Summary of RISC-V privilege levels, CSRs, exceptions, interrupts, and trap handling.
- **EXTENSION_SUMMARY.md:** Summary of the RISC-V C Extension and its uses.

## Directory Structure

```text
Grand_assignment/
├── README.md
├── docs/
│   ├── ENCODING_WORKSHEET.MD
│   ├── PRIVILEGED_SUMMARY.md
│   └── EXTENSION_SUMMARY.md
└── screenshots/
    ├── part1/
    │   └── array_ops.png
    ├── part2/
    │   └── fib_series.png
    └── part3/
        └── encoding.png
```

## Tools Used

- RARS – RISC-V assembly programming and simulation.
- Git – Version control.
- GitHub – Repository hosting.