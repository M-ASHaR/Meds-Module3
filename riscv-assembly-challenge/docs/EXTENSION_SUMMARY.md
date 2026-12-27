# RISC-V C Extension (Compressed Instructions)

## Introduction

The RISC-V C Extension is used to make programs smaller. Normally, RISC-V instructions are 32 bits long, but this extension allows some instructions to be written in 16 bits. This helps save memory space.

## What Does It Add?

The C Extension provides shorter versions of some commonly used RISC-V instructions. These instructions perform the same basic operations but use less space.

Some examples are:

- `C.ADDI`: Adds a value to a register.
- `C.LW`: Loads a word from memory.
- `C.SW`: Stores a word in memory.
- `C.J`: Jumps to another location in the program.
- `C.BEQZ`: Jumps if a register contains zero.
- `C.LI`: Loads a value into a register.

## Practical Applications

This extension is useful in small devices where memory is limited. For example, it can be used in embedded systems, microcontrollers, and IoT devices. Since instructions take less space, programs can use less memory.

## Conclusion

The main purpose of the RISC-V C Extension is to reduce program size. It does this by using 16-bit instructions instead of the normal 32-bit instructions for supported operations. This makes it useful for systems where saving memory is important.
