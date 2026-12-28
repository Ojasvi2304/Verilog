# 4-Bit ALU – Verilog Design and Verification

A 4-bit Arithmetic Logic Unit (ALU) designed using Verilog HDL. The ALU performs arithmetic, logical, and shift operations based on a 3-bit opcode and generates Zero, Carry, and Overflow flags.

The design is verified using an exhaustive self-checking testbench covering all possible input combinations and all eight opcode values.

![Platform](https://img.shields.io/badge/Platform-PC-lightgrey)
![HDL](https://img.shields.io/badge/HDL-Verilog--2001-blue)
![Simulator](https://img.shields.io/badge/Simulator-Icarus_Verilog-orange)
![Waveform Viewer](https://img.shields.io/badge/Waveform-GTKWave-green)
![RTL Visualization](https://img.shields.io/badge/RTL%20Visualization-RapidRTL-purple)
![Editor](https://img.shields.io/badge/Editor-VS_Code-blue)
![Version Control](https://img.shields.io/badge/Version_Control-GitHub-black)

---

## Table of Contents

1. [Overview](#1-overview)
2. [ALU Operations](#2-alu-operations)
3. [Status Flags](#3-status-flags)
4. [Design Architecture](#4-design-architecture)
5. [Logic Diagram](#5-logic-diagram)
6. [Testbench Architecture](#6-testbench-architecture)
7. [Verification Strategy](#7-verification-strategy)
8. [Simulation Results](#8-simulation-results)
9. [Waveform Analysis](#9-waveform-analysis)
10. [How to Run](#10-how-to-run)
11. [Key Learnings](#11-key-learnings)
12. [Future Improvements](#12-future-improvements)
13. [Tools and Platforms](#13-tools-and-platforms)
14. [License](#14-license)
15. [Author](#15-author)

---

## 1. Overview

An Arithmetic Logic Unit (ALU) is a fundamental component of a processor responsible for performing arithmetic and logical operations.

This project implements a 4-bit combinational ALU with:

- Two 4-bit input operands (`A` and `B`).
- A 3-bit opcode for operation selection.
- A 4-bit result output.
- Three status flags: Zero (`Z`), Carry (`C`), and Overflow (`V`).

The ALU supports arithmetic operations, bitwise logical operations, and shift operations. A `case` statement is used to decode the opcode and select the corresponding operation.

**Design Specifications**

| Parameter            | Specification |
| -------------------- | ------------- |
| Input operands       | 4-bit A and B |
| Opcode               | 3 bits        |
| Result               | 4 bits        |
| Status flags         | Z, C, V       |
| Design type          | Combinational |
| Number of operations | 7             |
| Default opcode       | 111           |

---

## 2. ALU Operations

The ALU supports seven operations selected using the 3-bit opcode.

| Opcode | Operation   | Description |
| ------ | ----------- | ----------- |
| `000`  | Addition    | A + B       |
| `001`  | Subtraction | A - B       |
| `010`  | AND         | A & B       |
| `011`  | OR          | A \| B      |
| `100`  | XOR         | A ^ B       |
| `101`  | Left Shift  | A << 1      |
| `110`  | Right Shift | A >> 1      |
| `111`  | Default     | Result = 0  |

### Arithmetic Operations

**Addition (`000`)**

Performs 4-bit binary addition of operands A and B.

A 5-bit temporary register is used to retain the carry-out generated during addition.

**Subtraction (`001`)**

Subtraction is implemented using the 2's complement method:

A - B = A + (\~B) + 1

The carry-out is retained to indicate the absence of a borrow.

### Logical Operations

- **AND (`010`):** Performs bitwise AND between A and B.
- **OR (`011`):** Performs bitwise OR between A and B.
- **XOR (`100`):** Performs bitwise exclusive OR between A and B.

### Shift Operations

- **Left Shift (`101`):** Shifts operand A one position to the left. The most significant bit shifted out is stored in the Carry flag.
- **Right Shift (`110`):** Shifts operand A one position to the right. The least significant bit shifted out is stored in the Carry flag.

Both shift operations are logical shifts.

For opcode `111`, the ALU produces a default result of zero with all flags cleared except the Zero flag.

---

## 3. Status Flags

The ALU generates three status flags to indicate the outcome of an operation.

| Flag | Name     | Function                               |
| ---- | -------- | -------------------------------------- |
| Z    | Zero     | Set when the result is zero            |
| C    | Carry    | Indicates carry-out or shifted-out bit |
| V    | Overflow | Indicates signed arithmetic overflow   |

### Zero Flag (Z)

The Zero flag is asserted when the 4-bit result is zero.

[
Z = 1 \quad \text{if Result} = 0000
]

Otherwise, Z = 0.

### Carry Flag (C)

The Carry flag depends on the selected operation:

- Addition: Carry-out from the 5-bit addition.
- Subtraction: Carry-out from the 2's complement subtraction (1 indicates no borrow).
- Left Shift: Original MSB of A.
- Right Shift: Original LSB of A.
- Logical operations: C = 0.

### Overflow Flag (V)

The Overflow flag indicates signed arithmetic overflow.

For addition:

[
V = \overline{(A_3 \oplus B_3)} \cdot (A_3 \oplus Result_3)
]

For subtraction:

[
V = (A_3 \oplus B_3) \cdot (A_3 \oplus Result_3)
]

For logical and shift operations, V = 0.

---

## 4. Design Architecture

The ALU is implemented as a single combinational module using an `always @(*)` block and a `case` statement.

**Main design components:**

1. Opcode Decoder – Selects the required operation.
2. Arithmetic Unit – Performs addition and subtraction.
3. Logical Unit – Performs AND, OR, and XOR operations.
4. Shift Unit – Performs logical left and right shifts.
5. Flag Generation – Computes Zero, Carry, and Overflow flags.

A 5-bit temporary register is used for arithmetic operations to preserve the carry-out.

Default assignments are provided at the beginning of the combinational block to ensure defined outputs for every opcode and avoid unintended latch inference.

---

## 5. Logic Diagram

The following diagram illustrates the generated logic structure of the 4-bit ALU, including the arithmetic and logical operations, opcode selection, multiplexing, and flag-generation paths.

[**View 4-Bit ALU Logic Diagram**](diagrams/alu_4bit_logic_diagram.png.png)

---

## 6. Testbench Architecture

A self-checking Verilog testbench was developed to verify the functionality of the ALU.

The testbench instantiates the ALU module and compares its actual outputs against independently calculated expected values.

### Testbench Components

- **Input Generation:** Three nested loops generate all combinations of opcode, A, and B.
- **Expected Output Calculation:** A separate reference model calculates the expected result and flags.
- **Output Comparison:** Case inequality (`!==`) is used to compare actual and expected outputs, including detection of unknown values.
- **Pass/Fail Counters:** Successful and unsuccessful test cases are counted separately.
- **Waveform Generation:** `$dumpfile` and `$dumpvars` generate a VCD file for waveform analysis.

### Testbench Verification Flow

1. Initialize pass and fail counters.
2. Iterate through all eight opcode values.
3. Iterate through all 16 possible values of operand A.
4. Iterate through all 16 possible values of operand B.
5. Apply inputs and allow the combinational circuit to settle.
6. Calculate expected outputs and flags.
7. Compare actual outputs against expected outputs.
8. Update pass/fail counters.
9. Display the final verification summary.

---

## 7. Verification Strategy

The testbench performs exhaustive verification of the ALU.

Since the design has two 4-bit inputs and one 3-bit opcode, the total number of possible input combinations is:

[
N = 2^3 \times 2^4 \times 2^4
]

[
\boxed{N = 2048}
]

### Verification Coverage

| Parameter              | Coverage |
| ---------------------- | -------: |
| Opcode combinations    |        8 |
| Operand A combinations |       16 |
| Operand B combinations |       16 |
| Total test cases       |     2048 |

Every opcode is tested with every possible combination of the two operands.

The verification includes:

- Arithmetic result verification.
- Carry generation verification.
- Signed overflow verification.
- Zero flag verification.
- Logical operation verification.
- Shift operation verification.
- Default opcode verification.

This exhaustive approach ensures that every possible input combination is checked against the expected output.

---

## 8. Simulation Results

The design was simulated using Icarus Verilog.

The self-checking testbench completed all 2048 test cases successfully.

### Final Verification Summary

| Metric           | Result |
| ---------------- | -----: |
| Total Test Cases |   2048 |
| Passed           |   2048 |
| Failed           |      0 |
| Pass Percentage  |   100% |

[**View Simulation Result**](screenshots/ALU_simulation_result.png)

\<details> \<summary>Simulation output\</summary>

```text
Total Test Cases : 2048
Passed           : 2048
Failed           : 0
```

\</details>

The simulation confirms that the ALU produces the expected result and status flags for every tested input combination.

---

## 9. Waveform Analysis

The generated VCD file was opened using GTKWave to inspect the input and output signals.

The following signals were observed:

- `A_tb[3:0]` – First input operand.
- `B_tb[3:0]` – Second input operand.
- `Opcode_tb[2:0]` – Operation selector.
- `Result_tb[3:0]` – ALU output.
- `Z_tb` – Zero flag.
- `C_tb` – Carry flag.
- `V_tb` – Overflow flag.

The waveform demonstrates how the ALU output changes with the input operands and selected opcode.

[**View ALU Simulation Waveform**](screenshots/ALU_waveform.png)

The displayed waveform is a representative portion of the exhaustive simulation. The complete verification is confirmed by the testbench summary of 2048 passing cases.

---

## 10. How to Run

### Prerequisites

- Icarus Verilog
- GTKWave (for waveform analysis)

### Step 1: Compile the Design

```bash
iverilog -o sim.out alu_4bit.v alu_4bit_tb.v
```

### Step 2: Run the Simulation

```bash
vvp sim.out
```

The terminal displays the total number of test cases, passed cases, and failed cases.

### Step 3: Open the Waveform

```bash
gtkwave alu_4bit.vcd
```

The waveform can be used to inspect the input operands, opcode, result, and status flags.

---

## 11. Key Learnings

Through this project, I gained practical experience in:

- Designing a combinational ALU using Verilog HDL.
- Implementing arithmetic operations using binary arithmetic and 2's complement.
- Understanding carry and signed overflow generation.
- Implementing bitwise logical and shift operations.
- Designing opcode-based operation selection.
- Generating and interpreting status flags.
- Writing self-checking Verilog testbenches.
- Performing exhaustive functional verification.
- Analyzing simulation waveforms using GTKWave.
- Understanding the logic structure of an ALU through RapidRTL.

---

## 12. Future Improvements

Possible extensions to this project include:

- Expanding the ALU to support additional arithmetic and logical operations.
- Increasing the operand width to 8 or 16 bits.
- Adding comparison operations.
- Implementing additional status flags.
- Integrating the ALU into a simple processor datapath.

---

## 13. Tools and Platforms

| Tool / Platform | Purpose |
|---|---|
| Verilog HDL | Hardware description and ALU design |
| Icarus Verilog | Compilation and simulation |
| GTKWave | Waveform generation and analysis |
| RapidRTL | RTL schematic visualization |
| Visual Studio Code | Code development and editing |
| GitHub | Version control and project documentation |

---

## 14. License

This project is licensed under the MIT License.

See the [MIT License](../../LICENSE) file for details.

---

## 15. Author

**Ojasvi Rawat**

B.Tech – Electronics and Communication Engineering

Manipal Institute of Technology, Manipal

GitHub: [Ojasvi2304](https://github.com/Ojasvi2304)

---

*This project is part of my ongoing journey of learning Digital Electronics, Verilog HDL, and RTL design.*
