# Full Adder – Verilog Design and Verification

A full adder is a combinational logic circuit that performs the addition of three 1-bit binary inputs and produces a Sum and Carry output.

This project covers RTL design using Verilog, exhaustive functional verification through a self-checking testbench, waveform analysis, and mutation testing to validate the effectiveness of the testbench.

![Platform](https://img.shields.io/badge/Platform-PC-lightgrey)
![HDL](https://img.shields.io/badge/HDL-Verilog--2001-blue)
![Simulator](https://img.shields.io/badge/Simulator-Icarus_Verilog-orange)
![Waveform Viewer](https://img.shields.io/badge/Waveform-GTKWave-green)
![RTL Visualization](https://img.shields.io/badge/RTL%20Visualization-RapidRTL-purple)
![Editor](https://img.shields.io/badge/Editor-VS_Code-blue)
![Version Control](https://img.shields.io/badge/Version_Control-GitHub-black)

---

## Table of Contents

- [Overview](#overview)
- [Theory](#theory)
- [Design Notes](#design-notes)
- [Gate-Level Schematic](#gate-level-schematic)
- [Testbench Architecture](#testbench-architecture)
- [Test Sequence](#test-sequence)
- [Simulation Results](#simulation-results)
- [Mutation Testing](#mutation-testing)
- [Waveform Analysis](#waveform-analysis)
- [How to Run](#how-to-run)
- [Key Learnings](#key-learnings)
- [Future Work](#future-work)
- [License](#license)
- [Author](#author)

---

## Overview

The full adder has three 1-bit inputs:

- `a` – First input bit
- `b` – Second input bit
- `c` – Carry-in

It produces two outputs:

- `sum` – Sum output
- `cout` – Carry-out

The circuit performs binary addition:

\[
a+b+c = 2 \times cout + sum
\]

## Theory

The Boolean expressions for a full adder are:

**Sum:**

\[
sum = a \oplus b \oplus c
\]

**Carry-out:**

\[
cout = ab + bc + ca
\]

### Truth Table

| a | b | c | sum | cout |
|---|---|---|-----|------|
| 0 | 0 | 0 |  0  |  0   |
| 0 | 0 | 1 |  1  |  0   |
| 0 | 1 | 0 |  1  |  0   |
| 0 | 1 | 1 |  0  |  1   |
| 1 | 0 | 0 |  1  |  0   |
| 1 | 0 | 1 |  0  |  1   |
| 1 | 1 | 0 |  0  |  1   |
| 1 | 1 | 1 |  1  |  1   |

## Design Notes

The full adder is implemented using **behavioral Verilog**.

- Combinational logic is described using `always @(*)`.
- XOR operations generate the Sum.
- AND and OR operations generate the Carry-out.
- The outputs are declared as `reg` because they are assigned inside an `always` block.

**RTL Source:** [full_adder.v](full_adder.v)

## Gate-Level Schematic

The schematic represents the logic implementation of the full adder using XOR, AND, and OR gates.

[View Full Adder Gate-Level Schematic](images/schematic.png)

## Testbench Architecture

A self-checking testbench was developed to verify the functionality of the full adder.

The testbench includes:

- Exhaustive testing of all 8 possible input combinations.
- Expected Sum and Carry-out values for each input combination.
- Comparison of actual outputs with expected outputs.
- PASS/FAIL messages for each test case.
- `$monitor` for observing signal changes.
- `$dumpfile` and `$dumpvars` for generating a VCD waveform file.

**Testbench Source:** [full_adder_tb.v](full_adder_tb.v)

### Testbench Workflow

1. Apply an input combination.
2. Allow time for the outputs to settle.
3. Compare actual outputs with expected outputs.
4. Display the test result.
5. Repeat for all 8 input combinations.
6. Finish the simulation.

## Test Sequence

All 8 input combinations are tested.

| Test Case | a | b | c | Expected Sum | Expected Carry |
|-----------|---|---|---|--------------|----------------|
| 1 | 0 | 0 | 0 | 0 | 0 |
| 2 | 0 | 0 | 1 | 1 | 0 |
| 3 | 0 | 1 | 0 | 1 | 0 |
| 4 | 0 | 1 | 1 | 0 | 1 |
| 5 | 1 | 0 | 0 | 1 | 0 |
| 6 | 1 | 0 | 1 | 0 | 1 |
| 7 | 1 | 1 | 0 | 0 | 1 |
| 8 | 1 | 1 | 1 | 1 | 1 |

The input combinations are applied at 6-time-unit intervals, with the outputs checked after a short settling delay.

## Simulation Results

The testbench was simulated using Icarus Verilog.

All 8 test cases passed successfully.

| Parameter | Result |
|-----------|--------|
| Total test cases | 8 |
| Passed | 8 |
| Failed | 0 |
| Overall result | PASS |

[View Passing Simulation Output](images/sim_pass.png)

## Mutation Testing

Mutation testing was performed to check whether the testbench could detect an intentional error in the RTL design.

The original Sum expression:

`sum = a ^ b ^ c;`

was modified to:

`sum = a ^ b;`

This intentionally ignores the carry-in input `c`.

The modified design was simulated using the same testbench.

### Mutation Test Results

| Parameter | Result |
|-----------|--------|
| Total test cases | 8 |
| Passed | 4 |
| Failed | 4 |
| Overall result | FAIL |

The testbench successfully detected the incorrect Sum output whenever the carry-in affected the expected result.

**Mutation RTL:** [full_adder_bug.v](mutation/full_adder_bug.v)

[View Mutation Test Output](images/sim_fail.png)

## Waveform Analysis

The simulation waveform was generated in VCD format and viewed using GTKWave.

The waveform shows:

- All three input signals (`a`, `b`, and `c`).
- Sum and Carry-out outputs.
- Changes in outputs corresponding to the applied input combinations.
- Correct combinational response of the full adder.

[View Full Adder Simulation Waveform](images/waveform.png)

## How to Run

### 1. Compile the design and testbench

```bash
iverilog -o full_adder_sim full_adder.v full_adder_tb.v
```

### 2. Run the simulation

```bash
vvp full_adder_sim
```

### 3. View the waveform

```bash
gtkwave full_adder_tb.vcd
```

### 4. Run the mutation test

```bash
iverilog -o full_adder_bug_sim mutation/full_adder_bug.v full_adder_tb.v
vvp full_adder_bug_sim
```

**Note:** The design does not specify a `timescale` directive. Simulation time units and precision therefore depend on the simulator defaults.

## Key Learnings

- Understanding combinational logic design using Verilog.
- Implementing Boolean expressions in RTL.
- Writing self-checking Verilog testbenches.
- Applying exhaustive test vectors.
- Using Icarus Verilog for compilation and simulation.
- Generating and analysing VCD waveforms using GTKWave.
- Understanding the importance of verification through mutation testing.
- Organising RTL design and verification files in GitHub.

## Future Work

- Implement a full adder using structural Verilog.
- Design a 4-bit ripple-carry adder using multiple full adders.
- Explore different testbench approaches.
- Extend verification to larger combinational circuits.

---

## License

This project is licensed under the [MIT License](../../../LICENSE).

---

## Author

**Ojasvi Rawat**

B.Tech – Electronics and Communication Engineering  
Manipal Institute of Technology, Manipal

Interested in Digital Design, RTL Design, FPGA and VLSI.
