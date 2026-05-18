# Hack Math Procedures - Multiplication, Division & Square

Stack-based math routines for the Hack computer architecture, written in macro-assembly (`.masm` / `.mh`). Implements integer multiplication, integer division, and squaring as reusable procedures using a custom stack-frame calling convention.

---

## Overview

The Hack CPU has no multiply or divide instructions - all arithmetic must be built from addition, subtraction, and comparison. These programs implement those operations as callable procedures using a macro-assembly layer (`$pushFrame`, `$procedureCall`, `$return`, etc.) that generates standard Hack assembly. Each procedure follows a consistent stack-based calling convention with explicit argument and local variable management.

---

## Procedures

### `Multiplication.mh` - `MULT(x, y) → product`

Multiplies two integers using repeated addition.

```
product = 0
cnt = 0
while cnt < y:
    product = product + x
    cnt++
return product
```

**Arguments:** `MULT.x` (index 0), `MULT.y` (index 1)  
**Locals:** `MULT.product` (index 0), `MULT.cnt` (index 1)  
**Stack frame:** 2 args, 2 locals

**Test cases (`Multiplication.cmp`):**

| R6 (x) | R7 (y) | R8 (result) |
|--------|--------|-------------|
| 0 | 0 | 0 |
| 1 | 0 | 0 |
| 0 | 2 | 0 |
| 3 | 1 | 3 |
| 2 | 4 | 8 |
| 6 | 7 | 42 |

---

### `Division.mh` - `DIV(x, y) → quotient`

Divides two integers using repeated subtraction (skeleton - implementation in progress).

```
quotient = 0
track = x
while track > y:
    track = track - y
    quotient++
return quotient
```

**Arguments:** x, y  
**Returns:** quotient (integer division, no remainder)

**Test cases (`Division.cmp` / `Division.tst`):**

| R6 (x) | R7 (y) | R8 (result) |
|--------|--------|-------------|
| 0 | 2 | 0 |
| 3 | 1 | 3 |
| 2 | 4 | 0 |
| 42 | 7 | 6 |

---

### `Square.masm` - `square(x) → x²`

Squares a single integer by calling `MULT(x, x)` from `Multiplication.mh`.

**Test cases (`Square.cmp`):**

| R6 (x) | R8 (result) |
|--------|-------------|
| 0 | 0 |
| 1 | 1 |
| 2 | 4 |
| 3 | 9 |
| 6 | 36 |

---

## Calling Convention

All procedures use a stack-based frame convention provided by `Procedure.mh` macros:

```
$pushFrame <num_args> <num_locals>   // set up stack frame on entry
$getArgument <index>                 // load arg into D
$setArgument <index>                 // store D into arg slot
$getLocal <name>                     // load local into D
$setLocal <name>                     // store D into local slot
$popFrame <num_args> <num_locals>    // tear down frame on return
$return                              // jump back to call site
```

Procedures are invoked from `.masm` driver files:

```asm
@R6
D=M
$pushD              // push arg 1

@R7
D=M
$pushD              // push arg 2

$procedureCall 2 MULT   // call MULT with 2 args

$popAD
@R8
M=D                 // store result in R8
$halt
```

---

## File Types

| Extension | Purpose |
|-----------|---------|
| `.masm` | Top-level macro-assembly driver - sets up arguments, calls procedure, stores result |
| `.mh` | Macro-assembly header - contains the procedure body (included by `.masm`) |
| `.tst` | CPU Emulator test script - loads `.hack`, sets RAM inputs, runs cycles, outputs results |
| `.cmp` | Expected output file - the CPU Emulator compares `.out` against this to pass/fail |

---

## Project Structure

```
hack-math-procedures/
│
├── multiplication/
│   ├── Multiplication.masm   # Driver: pushes R6, R7 → calls MULT → stores in R8
│   ├── Multiplication.mh     # Procedure: MULT(x, y) via repeated addition
│   ├── Multiplication.tst    # Test: 6 cases including 0×0, 6×7=42
│   └── Multiplication.cmp    # Expected output
│
├── division/
│   ├── Division.masm         # Driver: calls DIV
│   ├── Division.mh           # Procedure: DIV(x, y) via repeated subtraction
│   ├── Division.tst          # Test: 4 cases including 42÷7=6
│   └── Division.cmp          # Expected output (see Math.cmp)
│
├── square/
│   ├── Square.masm           # Driver: calls MULT(x, x) → stores in R8
│   ├── Square.tst            # Test: 5 cases including 6²=36
│   └── Square.cmp            # Expected output
│
└── Math.cmp                  # Combined expected output for full math test suite
```

---

## Testing

Tests are run in the nand2tetris CPU Emulator. Each `.tst` script:
1. Loads the compiled `.hack` file
2. Sets `RAM[0]` (SP) to 1023 and `RAM[1]` to 0
3. Places input values in `RAM[6]` and `RAM[7]`
4. Initializes `RAM[8]` to `-1` to confirm the program sets it (not left from a previous run)
5. Runs 5000 clock cycles
6. Compares `RAM[8]` output against the `.cmp` file

To run a test:
1. Compile `.masm` → `.hack` using the macro assembler
2. Open the CPU Emulator
3. Load and run the `.tst` script - a pass/fail comparison is shown automatically

---

## Background

This project is part of the nand2tetris curriculum (*The Elements of Computing Systems* by Nisan & Schocken). The Hack ALU supports only addition, bitwise AND/OR, and negation. All higher-level math must be constructed by the programmer - multiplication and division are intentionally absent from the hardware, making their implementation a core learning exercise.

---

## Author

**Christina Barefoot**
B.S. Cybersecurity and Operations | Mississippi State University
