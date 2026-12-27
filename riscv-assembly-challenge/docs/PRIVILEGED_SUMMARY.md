# RISC-V Privileged Architecture Summary

## 1. Introduction

The RISC-V Privileged Architecture describes how a processor manages system resources, handles interrupts and exceptions, and controls access to hardware. It uses different privilege levels to provide protection between applications and system software.

## 2. Privilege Levels

RISC-V has three main privilege levels:

- **Machine Mode (M-mode):** The highest privilege level. It has access to all processor resources and is used for low-level system operations.
- **Supervisor Mode (S-mode):** Used mainly by operating systems to manage system resources.
- **User Mode (U-mode):** The least privileged level. It is used by normal applications and has limited access to system resources.

Machine Mode is required in RISC-V, while Supervisor and User Modes are optional.

## 3. Important Control and Status Registers (CSRs)

CSRs are special registers that store information about processor status and system operations.

Some important machine-level CSRs are:

| CSR | Purpose |
|---|---|
| `mstatus` | Stores the current processor status. |
| `mtvec` | Stores the address of the trap handler. |
| `mepc` | Stores the address where the processor should return after a trap. |
| `mcause` | Stores the reason for a trap. |
| `mtval` | Stores additional information about a trap, when available. |
| `mie` | Controls which interrupts are enabled. |
| `mip` | Shows which interrupts are pending. |
| `mscratch` | Provides temporary storage for the trap handler. |

## 4. Exceptions and Interrupts

The processor can encounter two types of events:

- **Exception:** An event caused by an instruction, such as an illegal instruction or an `ECALL` instruction.
- **Interrupt:** An event that occurs independently of the current instruction, such as a timer interrupt.

Both events can cause the processor to stop its normal execution temporarily and handle the event.

## 5. Trap Handling

A trap occurs when an exception or interrupt needs to be handled.

The basic trap-handling process is:

1. The processor detects an exception or interrupt.
2. It saves the current program counter in `mepc`.
3. It records the reason in `mcause`.
4. It transfers control to the trap handler using the address in `mtvec`.
5. The trap handler handles the event.
6. The `MRET` instruction returns the processor to its previous execution.

The processor also updates `mstatus` during trap entry and return to manage privilege and interrupt information.

## 6. Important Privileged Instructions

Some important privileged instructions are:

- **ECALL:** Requests a service from the execution environment and generates an exception.
- **EBREAK:** Generates a breakpoint exception, mainly used for debugging.
- **MRET:** Returns from a machine-mode trap handler.
- **WFI:** Allows the processor to wait for an interrupt.

## 7. Reset Behaviour

When a RISC-V processor starts after a reset, it begins execution in Machine Mode. The processor's initial state and starting address are determined by the platform.

## Conclusion

The RISC-V Privileged Architecture helps manage processor operations through privilege levels, special registers, and trap handling. These features provide protection and allow the processor to handle interrupts and exceptions properly.
