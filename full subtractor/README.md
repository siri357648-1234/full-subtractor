# Full Subtractor using Verilog

## Overview

A **Full Subtractor** is a combinational logic circuit that subtracts two 1-bit binary numbers along with a borrow input. It produces:

- **Difference**
- **Borrow Out**

### Inputs
- `A` – Minuend
- `B` – Subtrahend
- `Bin` – Borrow Input

### Outputs
- `Difference`
- `Borrow`

## Logic Equations

Difference = A ⊕ B ⊕ Bin

Borrow = (~A & B) | (~A & Bin) | (B & Bin)

## Truth Table

| A | B | Bin | Difference | Borrow |
|---|---|-----|------------|--------|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 1 |

## Files

```
full_subtractor.v
full_subtractor_tb.v
README.md
```

## Simulation

Compile:

```bash
iverilog -o fs full_subtractor.v full_subtractor_tb.v
```

Run:

```bash
vvp fs
```

## Applications

- Arithmetic Logic Units (ALUs)
- Binary subtraction circuits
- Digital processors
- Embedded systems
- FPGA and ASIC design

