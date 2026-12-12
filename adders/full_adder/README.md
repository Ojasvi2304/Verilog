# Full Adder: RTL Design, Self-Checking Testbench & Mutation Verification

A 1-bit **full adder** implemented in behavioral Verilog, verified using an exhaustive self-checking testbench, simulated with **Icarus Verilog**, and inspected using **GTKWave**.

The testbench is additionally validated through a mutation test (a deliberately injected bug) to demonstrate that it can detect design faults.

|                        |                                                |
| ---------------------- | ---------------------------------------------- |
| **Language**           | Verilog-2001                                   |
| **Simulator**          | Icarus Verilog (`iverilog` / `vvp`)            |
| **Waveform Viewer**    | GTKWave                                        |
| **RTL Visualization**  | RapidRTL                                       |
| **Verification Style** | Exhaustive, directed, self-checking            |
| **Coverage**           | 8 / 8 input combinations (100% of input space) |

---

## Table of Contents

1. Overview
2. Theory of Operation
3. Design (RTL)
4. Gate-Level Schematic
5. Testbench Architecture
6. Simulation Results
7. Mutation Test: Proving the Testbench Works
8. Waveform Analysis
9. Tools & Platforms
10. How to Run
11. Key Learnings
12. Future Work
13. License
14. Author

---

## 1. Overview

A full adder adds three single-bit inputs: two operands (`a`, `b`) and a carry-in (`c`). It produces a single-bit **sum** and a **carry-out** (`cout`).

**Goals of this project**

- Implement a full adder using synthesizable behavioral Verilog.
- Build a self-checking testbench with explicit expected values.
- Verify all 2³ = 8 input combinations.
- Demonstrate verification quality by introducing a deliberate fault and confirming that the testbench detects it.
- Document the RTL design, simulation and verification workflow.

**Source files**

- [Full Adder RTL Design](full_adder.v)
- [Full Adder Testbench](full_adder_tb.v)

**Ports**

| Port   | Direction | Width | Description |
| ------ | --------- | ----- | ----------- |
| `a`    | Input     | 1     | Operand A   |
| `b`    | Input     | 1     | Operand B   |
| `c`    | Input     | 1     | Carry-in    |
| `sum`  | Output    | 1     | Sum bit     |
| `cout` | Output    | 1     | Carry-out   |

---

## 2. Theory of Operation

### Boolean equations

\[
sum = a \oplus b \oplus c
\]

\[
cout = ab + bc + ca
\]

- **Sum** is the odd-parity function of the three inputs: it is `1` when an odd number of inputs are `1`.
- **Carry-out** is the majority function: it is `1` when at least two inputs are `1`.

### Truth table

| a | b | c | sum | cout |
| - | - | - | --- | ---- |
| 0 | 0 | 0 | 0   | 0    |
| 0 | 0 | 1 | 1   | 0    |
| 0 | 1 | 0 | 1   | 0    |
| 0 | 1 | 1 | 0   | 1    |
| 1 | 0 | 0 | 1   | 0    |
| 1 | 0 | 1 | 0   | 1    |
| 1 | 1 | 0 | 0   | 1    |
| 1 | 1 | 1 | 1   | 1    |

---

## 3. Design (RTL)

**Source:** [full_adder.v](full_adder.v)

The full adder is implemented using a behavioral `always @(*)` block.

**Design notes**

- **Purely combinational:** The `always @(*)` block automatically responds to changes in its input signals.
- **`output reg`:** A Verilog language requirement for signals assigned inside an `always` block. It does not imply a flip-flop; both outputs synthesize to combinational logic.
- **Blocking assignments:** Used for combinational logic.
- Every output is assigned on every path, so no latches are inferred.

---

## 4. Gate-Level Schematic

The schematic visualizes the logic implementation of the full adder, generated using **RapidRTL**.

[![Full Adder Gate-Level Schematic](images/schematic.png)](images/schematic.png)

---

## 5. Testbench Architecture

**Source:** [full_adder_tb.v](full_adder_tb.v)

The testbench is **directed, exhaustive and self-checking**. It applies every possible input combination, compares the DUT outputs against predefined expected values and reports the result without requiring manual waveform inspection.

### Testbench workflow

- **Stimulus generation:** Applies all eight input combinations.
- **Expected values:** Stores the correct sum and carry-out for each test vector.
- **Settling delay:** Allows combinational logic to settle before checking outputs.
- **Comparison:** Compares actual outputs against expected outputs.
- **Pass/Fail reporting:** Displays the result for every test vector.
- **Waveform generation:** Generates a VCD file for GTKWave inspection.

### Test sequence

| Test | a | b | c | Expected sum | Expected cout | Applied at |
| ---- | - | - | - | ------------ | ------------- | ---------- |
| 1    | 0 | 0 | 0 | 0            | 0             | t = 5      |
| 2    | 0 | 0 | 1 | 1            | 0             | t = 11     |
| 3    | 0 | 1 | 0 | 1
