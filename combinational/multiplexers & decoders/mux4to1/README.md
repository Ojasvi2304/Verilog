# 4:1 Multiplexer – Verilog Design and Verification

A 4:1 Multiplexer (MUX) is a combinational logic circuit that selects one of four 1-bit data inputs and forwards it to a single output based on the values of two select lines.

This project covers RTL design using Verilog, exhaustive functional verification through a self-checking testbench, and RTL schematic visualization using RapidRTL.

![Platform](https://img.shields.io/badge/Platform-PC-lightgrey)
![HDL](https://img.shields.io/badge/HDL-Verilog--2001-blue)
![Simulator](https://img.shields.io/badge/Simulator-Icarus_Verilog-orange)
![RTL Visualization](https://img.shields.io/badge/RTL%20Visualization-RapidRTL-purple)
![Editor](https://img.shields.io/badge/Editor-VS_Code-blue)
![Version Control](https://img.shields.io/badge/Version_Control-GitHub-black)

---

## Table of Contents

- [Overview](#overview)
- [Theory](#theory)
- [Design Notes](#design-notes)
- [RTL Schematic](#rtl-schematic)
- [Testbench Architecture](#testbench-architecture)
- [Test Sequence](#test-sequence)
- [Simulation Results](#simulation-results)
- [How to Run](#how-to-run)
- [Key Learnings](#key-learnings)
- [Future Work](#future-work)
- [License](#license)
- [Author](#author)

---

## Overview

The 4:1 MUX has four 1-bit data inputs:

- `in[0]` – First data input
- `in[1]` – Second data input
- `in[2]` – Third data input
- `in[3]` – Fourth data input

It uses two select lines:

- `sel[0]` – Least significant select bit
- `sel[1]` – Most significant select bit

It produces one output:

- `Y` – Selected output bit

The select lines determine which input is connected to the output.

**Design Specifications:**

| Parameter | Description |
|---|---|
| Data Inputs | 4 |
| Select Lines | 2 |
| Output | 1 |
| Design Type | Combinational Logic |
| HDL | Verilog |
| Coding Style | Behavioral |

## Theory

A 4:1 MUX selects one of four input signals based on the binary value of its two select lines.

The output is described by:

\[
Y = \overline{S_1}\overline{S_0}I_0
+ \overline{S_1}S_0I_1
+ S_1\overline{S_0}I_2
+ S_1S_0I_3
\]

### Truth Table

| sel[1] | sel[0] | Selected Input | Output |
|---|---|---|---|
| 0 | 0 | `in[0]` | `in[0]` |
| 0 | 1 | `in[1]` | `in[1]` |
| 1 | 0 | `in[2]` | `in[2]` |
| 1 | 1 | `in[3]` | `in[3]` |

## Design Notes

The 4:1 MUX is implemented using **behavioral Verilog**.

- Combinational logic is described using `always @(*)`.
- A `case` statement is used to select the appropriate input.
- The two select lines determine which input bit is assigned to the output.
- The output is declared as `reg` because it is assigned inside an `always` block.
- A default assignment is included in the `case` statement.

**RTL Source:** [mux4to1.v](mux4to1.v)

## RTL Schematic

The RTL design was visualized using **RapidRTL**.

The schematic represents:

- Four data input lines.
- Two select lines.
- Selection and decoding logic.
- One output line.

[View 4:1 MUX RTL Schematic](images/schematic.png)

**Note:** The red `X` marker indicates an undefined enable (EN) input in RapidRTL's generic MUX visualization. The implemented Verilog design does not include an enable signal; selection is controlled entirely by `sel[1:0]`. This does not affect the functional simulation.

## Testbench Architecture

A self-checking testbench was developed to verify the functionality of the 4:1 MUX.

The testbench includes:

- Exhaustive testing of all 16 possible 4-bit input patterns.
- Testing of all 4 possible select-line combinations for each input pattern.
- Calculation of the expected output using `in_tb[sel_tb]`.
- Comparison of actual and expected outputs using case inequality (`!==`).
- PASS/FAIL messages for each test case.
- Separate counters for passed and failed test cases.

**Testbench Source:** [mux4to1_tb.v](mux4to1_tb.v)

### Testbench Workflow

1. Initialize the PASS and FAIL counters.
2. Apply a 4-bit input pattern.
3. Apply a 2-bit select combination.
4. Allow the output to settle using a `#10` delay.
5. Calculate the expected output using the selected input bit.
6. Compare the actual output with the expected output.
7. Display the test result and update the corresponding counter.
8. Repeat for all input and select combinations.
9. Display the final verification summary.
10. Finish the simulation.

## Test Sequence

The testbench exhaustively tests all possible combinations of the 4-bit data input and the 2-bit select input.

- Number of possible data input patterns: \(2^4 = 16\)
- Number of possible select combinations: \(2^2 = 4\)

Total test cases:

\[
16 \times 4 = 64
\]

The expected output is calculated dynamically using the selected bit of the input vector.

\[
Expected = in\_tb[sel\_tb]
\]

The actual output is compared against the expected output for every test case.

## Simulation Results

The testbench was simulated using **Icarus Verilog**.

All 64 test cases passed successfully.

### Verification Summary

| Parameter | Result |
|---|---|
| Total Test Cases | 64 |
| Passed | 64 |
| Failed | 0 |
| Overall Result | PASS |

[View Passing Simulation Output](images/sim_pass.png)

The simulation confirms that the MUX correctly selects the required input for every possible combination of data inputs and select lines.

## How to Run

### 1. Compile the design and testbench

```bash
iverilog -g2012 -s mux4to1_tb -o mux4to1_sim mux4to1.v mux4to1_tb.v
```

### 2. Run the simulation

```bash
vvp mux4to1_sim
```

The terminal displays individual PASS messages and the final verification summary.

**Note:** The design does not specify a `timescale` directive. Simulation time units and precision therefore depend on the simulator defaults.

## Key Learnings

- Understanding the operation of a 4:1 multiplexer.
- Implementing combinational logic using Verilog.
- Using `always @(*)` and `case` statements.
- Understanding select-line decoding.
- Writing self-checking Verilog testbenches.
- Applying nested loops for exhaustive verification.
- Calculating expected outputs dynamically.
- Comparing actual and expected outputs using `!==`.
- Using Icarus Verilog for compilation and simulation.
- Visualizing RTL designs using RapidRTL.
- Organizing RTL design and verification files in GitHub.

## Future Work

- Implement an 8:1 multiplexer.
- Implement a 4:1 multiplexer using structural Verilog.
- Design a 4:1 MUX using basic logic gates.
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
