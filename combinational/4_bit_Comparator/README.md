# 4-Bit Comparator – Verilog Design and Verification

A 4-bit comparator is a combinational logic circuit that compares two 4-bit binary numbers and determines their relative magnitudes.

The circuit accepts two 4-bit inputs, A and B, and produces three outputs indicating whether A is less than, equal to, or greater than B.

This project covers behavioral RTL design using Verilog, exhaustive functional verification through a self-checking testbench, waveform analysis, RapidRTL schematic visualization, and mutation testing to validate the effectiveness of the testbench.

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
- [Truth Table](#truth-table)
- [Design Notes](#design-notes)
- [RTL Logic Diagram](#rtl-logic-diagram)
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

The 4-bit comparator has two 4-bit input operands:

- `A[3:0]` – First input
- `B[3:0]` – Second input

It produces three outputs:

- `L` – Indicates whether A is less than B.
- `E` – Indicates whether A is equal to B.
- `G` – Indicates whether A is greater than B.

Only one output is HIGH at any given time.

## Theory

The comparator performs three comparisons between the input operands.

**Less Than:**

\[
L = (A < B)
\]

**Equality:**

\[
E = (A = B)
\]

**Greater Than:**

\[
G = (A > B)
\]

The outputs are mutually exclusive.

\[
L+E+G=1
\]

The greater-than condition can also be expressed as:

\[
G = \overline{L+E}
\]

## Truth Table

| Condition | L | E | G |
|---|---:|---:|---:|
| A < B | 1 | 0 | 0 |
| A = B | 0 | 1 | 0 |
| A > B | 0 | 0 | 1 |

The comparator handles all possible combinations of two 4-bit inputs.

## Design Notes

The comparator is implemented using **behavioral Verilog**.

- Combinational logic is described using `always @(*)`.
- Relational operators `<` and `==` are used for comparison.
- An `if-else` structure determines the appropriate output.
- All outputs are assigned in every branch, avoiding latch inference.
- Outputs are declared as `reg` because they are assigned inside an `always` block.

**RTL Source:** [comparator.v](comparator.v)

## RTL Logic Diagram

The schematic was generated using **RapidRTL** from the behavioral Verilog description.

It illustrates the equality and less-than comparison blocks along with the selection logic used to generate the three outputs.

[![4-Bit Comparator RapidRTL Schematic](screenshots/rapidrtl_diagram.png)](screenshots/rapidrtl_diagram.png)

[View Full RapidRTL Logic Diagram](screenshots/rapidrtl_diagram.png)

## Testbench Architecture

A self-checking testbench was developed to verify the functionality of the 4-bit comparator.

The testbench includes:

- Exhaustive testing of all 256 possible input pairs.
- Independent calculation of expected outputs.
- Comparison of actual outputs with expected outputs.
- Case inequality (`!==`) for detecting mismatches, including unknown values.
- PASS and FAIL counters.
- Detailed failure messages displaying input values, actual outputs and expected outputs.
- `$dumpfile` and `$dumpvars` for generating a VCD waveform file.

**Testbench Source:** [comparator_tb.v](comparator_tb.v)

### Testbench Workflow

1. Initialize the PASS and FAIL counters.
2. Apply an input combination.
3. Allow time for the combinational outputs to settle.
4. Calculate the expected output independently.
5. Compare actual and expected outputs.
6. Increment the appropriate counter.
7. Repeat for all 256 input combinations.
8. Display the final verification summary.
9. Finish the simulation.

## Test Sequence

Each input is 4 bits wide and can represent 16 different values (0–15).

The testbench uses nested loops to generate all possible combinations.

- The outer loop controls A.
- The inner loop controls B.
- B completes all 16 values before A increments.

\[
16 \times 16 = 256 \text{ test cases}
\]

The following are representative test cases:

| Test Case | A | B | L | E | G |
|---|---|---|---:|---:|---:|
| 1 | 0000 | 0000 | 0 | 1 | 0 |
| 2 | 0000 | 0001 | 1 | 0 | 0 |
| 3 | 0000 | 1111 | 1 | 0 | 0 |
| 4 | 0001 | 0000 | 0 | 0 | 1 |
| 5 | 0101 | 0101 | 0 | 1 | 0 |
| 6 | 1100 | 0100 | 0 | 0 | 1 |
| 7 | 1111 | 1110 | 0 | 0 | 1 |
| 8 | 1111 | 1111 | 0 | 1 | 0 |

## Simulation Results

The testbench was simulated using Icarus Verilog.

All 256 test cases passed successfully.

| Parameter | Result |
|---|---:|
| Total test cases | 256 |
| Passed | 256 |
| Failed | 0 |
| Overall result | PASS |

[![Passing Simulation Output](screenshots/simulation_pass.png)](screenshots/simulation_pass.png)

[View Passing Simulation Output](screenshots/simulation_pass.png)

## Mutation Testing

Mutation testing was performed to evaluate whether the self-checking testbench could detect deliberate errors introduced into the RTL design.

Two mutations were introduced separately while keeping the original testbench unchanged.

### Mutation 1 – Equality Condition

The original equality condition:

`A == B`

was modified to:

`A != B`

This deliberately reverses the equality condition.

**Mutation Test Results:**

| Parameter | Result |
|---|---:|
| Total test cases | 256 |
| Passed | 120 |
| Failed | 136 |
| Overall result | FAIL |

The testbench successfully detected the incorrect equality behaviour.

[![Mutation Test 1](screenshots/mutation_1.png)](screenshots/mutation_1.png)

[View Mutation Test 1 Output](screenshots/mutation_1.png)

### Mutation 2 – Less Than Condition

The original less-than condition:

`A < B`

was modified to:

`A > B`

This deliberately reverses the less-than comparison.

**Mutation Test Results:**

| Parameter | Result |
|---|---:|
| Total test cases | 256 |
| Passed | 16 |
| Failed | 240 |
| Overall result | FAIL |

The 16 passing cases correspond to equal input pairs, for which the equality condition remains unaffected.

The testbench successfully detected the incorrect comparison behaviour.

[![Mutation Test 2](screenshots/mutation_2.png)](screenshots/mutation_2.png)

[View Mutation Test 2 Output](screenshots/mutation_2.png)

Both mutations were successfully detected, demonstrating the effectiveness of the self-checking testbench.

The original RTL was restored and the final simulation was run again, confirming 256 passed and 0 failed.

## Waveform Analysis

The simulation waveform was generated in VCD format and viewed using GTKWave.

The waveform includes:

- `A_tb[3:0]` – First input operand.
- `B_tb[3:0]` – Second input operand.
- `out_tb[2:0]` – Combined output bus containing L, E and G.

The output bus mapping is:

- `out_tb[0]` – L (Less Than)
- `out_tb[1]` – E (Equal)
- `out_tb[2]` – G (Greater Than)

The waveform demonstrates the changes in the comparator outputs corresponding to the applied input combinations.

[![4-Bit Comparator Waveform](screenshots/waveform.png)](screenshots/waveform.png)

[View Full Simulation Waveform](screenshots/waveform.png)

## How to Run

### 1. Compile the design and testbench

```bash
iverilog -o comparator_sim comparator.v comparator_tb.v
```

### 2. Run the simulation

```bash
vvp comparator_sim
```

### 3. View the waveform

```bash
gtkwave comparator.vcd
```

### 4. Perform mutation testing

Temporarily introduce either of the two mutations described above in `comparator.v`.

Recompile and run the same testbench to observe whether the incorrect implementation is detected.

Restore the original RTL after mutation testing.

**Note:** The original comparator design and testbench are maintained separately. Mutation testing involves temporarily modifying the DUT.

## Key Learnings

- Understanding combinational comparator design.
- Using relational operators in Verilog.
- Implementing behavioral modelling using `always @(*)`.
- Writing self-checking Verilog testbenches.
- Applying exhaustive testing to combinational circuits.
- Understanding expected versus actual outputs.
- Using case inequality (`!==`) for robust verification.
- Performing mutation testing to evaluate testbench effectiveness.
- Generating and analysing VCD waveforms using GTKWave.
- Visualizing RTL logic using RapidRTL.
- Organising RTL design and verification projects in GitHub.

## Future Work

- Implement an 8-bit comparator.
- Design a comparator using structural Verilog.
- Explore cascading comparators for wider input operands.
- Compare behavioral and structural implementations.
- Extend verification using additional testbench techniques.

---

## License

This project is licensed under the [MIT License](../LICENSE).

---

## Author

**Ojasvi Rawat**

B.Tech – Electronics and Communication Engineering  
Manipal Institute of Technology, Manipal

Interested in Digital Design, RTL Design, FPGA and VLSI.
