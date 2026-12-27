# Instruction Encoding Worksheet

## 1. R-Type Instruction

**Instruction:** `add x5, x6, x7`

R-type format:

| Field | Value | Binary |
|---|---|---|
| funct7 | 0 | `0000000` |
| rs2 | x7 | `00111` |
| rs1 | x6 | `00110` |
| funct3 | 0 | `000` |
| rd | x5 | `00101` |
| opcode | ADD | `0110011` |

**Combine all fields:**

```text
0000000 00111 00110 000 00101 0110011
```

**Final hexadecimal encoding:**

```text
0x007302B3
```

---

## 2. I-Type Instruction

**Instruction:** `addi x5, x6, 10`

I-type format:

| Field | Value | Binary |
|---|---|---|
| Immediate | 10 | `000000001010` |
| rs1 | x6 | `00110` |
| funct3 | 0 | `000` |
| rd | x5 | `00101` |
| opcode | ADDI | `0010011` |

**Combine all fields:**

```text
000000001010 00110 000 00101 0010011
```

**Final hexadecimal encoding:**

```text
0x00A30293
```

---

## 3. S-Type Instruction

**Instruction:** `sw x7, 12(x8)`

S-type format:

The immediate is divided into two parts.

Immediate = 12

Binary (12 bits):

```text
000000001100
```

| Field | Value | Binary |
|---|---|---|
| imm[11:5] | Upper 7 bits | `0000000` |
| rs2 | x7 | `00111` |
| rs1 | x8 | `01000` |
| funct3 | 2 | `010` |
| imm[4:0] | Lower 5 bits | `01100` |
| opcode | SW | `0100011` |

**Combine all fields:**

```text
0000000 00111 01000 010 01100 0100011
```

**Final hexadecimal encoding:**

```text
0x00742623
```

---

## 4. B-Type Instruction

**Instruction:** `beq x5, x6, 16`

B-type format:

Branch offset = 16

The immediate is arranged in different bit positions:

| Field | Value | Binary |
|---|---|---|
| imm[12] | 0 | `0` |
| imm[10:5] | 0 | `000000` |
| rs2 | x6 | `00110` |
| rs1 | x5 | `00101` |
| funct3 | 0 | `000` |
| imm[4:1] | 8 | `1000` |
| imm[11] | 0 | `0` |
| opcode | BEQ | `1100011` |

**Combine all fields:**

```text
0 000000 00110 00101 000 1000 0 1100011
```

**Final hexadecimal encoding:**

```text
0x00628863
```

---

## 5. U-Type Instruction

**Instruction:** `lui x5, 0x12345`

U-type format:

The immediate is 20 bits.

Immediate:

```text
0x12345 = 00010010001101000101
```

| Field | Value | Binary |
|---|---|---|
| imm[31:12] | 0x12345 | `00010010001101000101` |
| rd | x5 | `00101` |
| opcode | LUI | `0110111` |

**Combine all fields:**

```text
00010010001101000101 00101 0110111
```

**Final hexadecimal encoding:**

```text
0x123452B7
```

---

## 6. J-Type Instruction

**Instruction:** `jal x1, 16`

J-type format:

Jump offset = 16

The immediate is arranged in the following order:

| Field | Value | Binary |
|---|---|---|
| imm[20] | 0 | `0` |
| imm[10:1] | 8 | `0000001000` |
| imm[11] | 0 | `0` |
| imm[19:12] | 0 | `00000000` |
| rd | x1 | `00001` |
| opcode | JAL | `1101111` |

**Combine all fields:**

```text
0 0000001000 0 00000000 00001 1101111
```

**Final hexadecimal encoding:**

```text
0x010000EF
```

---

## 7. Summary

| Format | Instruction | Hexadecimal Encoding |
|---|---|---|
| R | `add x5, x6, x7` | `0x007302B3` |
| I | `addi x5, x6, 10` | `0x00A30293` |
| S | `sw x7, 12(x8)` | `0x00742623` |
| B | `beq x5, x6, 16` | `0x00628863` |
| U | `lui x5, 0x12345` | `0x123452B7` |
| J | `jal x1, 16` | `0x010000EF` |

All six instructions were encoded using their respective RISC-V instruction formats. The resulting hexadecimal values were used in `part3_encoding.s` to test the instruction decoder in RARS.
