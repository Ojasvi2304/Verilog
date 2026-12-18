# 3-to-8 Decoder – Verilog Design and Verification

A 3-to-8 decoder is a combinational logic circuit that converts a 3-bit binary input into one of eight active-high output lines. For every input combination, exactly one output bit is HIGH while all remaining outputs are LOW.

This project covers RTL design using Verilog, exhaustive functional verification through a self-checking testbench, and waveform analysis using GTKWave.

![Platform](https://img.shields.io/badge/Platform-PC-lightgrey)
![HDL](https://img.shields.io/badge/HDL-Verilog--2001-blue)
![Simulator](https://img.shields.io/badge/Simulator-Icarus_Verilog-orange)
![Waveform Viewer](https://img.shields.io/badge/Waveform-GTKWave-green)
![Editor](https://img.shields.io/badge/Editor-VS_Code-blue)
![Version Control](https://img.shields.io/badge/Version_Control-GitHub-black)

---

## Table of Contents

- [Overview](#overview)
- [Theory](#theory)
- [Truth Table](#truth-table)
- [Design Notes](#design-notes)
- [Testbench Architecture](#testbench-architecture)
- [Test Sequence](#test-sequence)
- [Simulation Results](#simulation-results)
- [Waveform Analysis](#waveform-analysis)
- [How to Run](#how-to-run)
- [Key Learnings](#key-learnings)
- [Future Work](#future-work)
- [License](#license)
- [Author](#author)

---

## Overview

The 3-to-8 decoder has:

**Inputs:**
- `in[2:0]` – 3-bit binary input.

**Outputs:**
- `out[7:0]` – 8-bit one-hot output.

For every valid 3-bit input, the corresponding output bit is set to HIGH.

For example:

- Input `000` produces output `00000001`.
- Input `001` produces output `00000010`.
- Input `111` produces output `10000000`.

The decoder implements the mapping of all eight possible input combinations to their corresponding output lines.

## Theory

A decoder with n input bits can generate up to \(2^n\) unique output combinations.

For a 3-to-8 decoder:

\[
2^3 = 8 \text{ outputs}
\]

The output is active-high and follows a one-hot encoding pattern, meaning exactly one output bit is HIGH for every valid input combination.

## Truth Table

| Input | Output |
|---|---|
| 000 | 00000001 |
| 001 | 00000010 |
| 010 | 00000100 |
| 011 | 00001000 |
| 100 | 00010000 |
| 101 | 00100000 |
| 110 | 01000000 |
| 111 | 10000000 |

## Design Notes

The decoder is implemented using **behavioral Verilog**.

- Combinational logic is described using `always @(*)`.
- A `case` statement maps each input combination to its corresponding output.
- The output is declared as `reg [7:0]` because it is assigned inside an `always` block.
- A default assignment of `8'bxxxxxxxx` is included for completeness.

**RTL Source:** [decoder_3to8.v](decoder_3to8.v)

## Testbench Architecture

A self-checking testbench was developed to verify the functionality of the decoder.

The testbench includes:

- Exhaustive testing of all 8 possible input combinations.
- Expected output generation using a left shift operation.
- Comparison of actual outputs with expected outputs using case inequality (`!==`).
- PASS/FAIL messages for individual test cases.
- Pass and fail counters to track verification results.
- `$dumpfile` and `$dumpvars` for generating a VCD waveform file.

**Testbench Source:** [decoder_3to8_tb.v](decoder_3to8_tb.v)

### Testbench Workflow

1. Initialize the pass and fail counters.
2. Apply an input combination.
3. Wait for 10 simulation time units.
4. Generate the expected output using a left shift operation.
5. Compare the actual output with the expected output.
6. Display the PASS or FAIL result.
7. Repeat for all eight input combinations.
8. Display the final verification summary and finish the simulation.

## Test Sequence

All eight possible input combinations are tested exhaustively.

| Test Case | Input | Expected Output |
|---|---|---|
| 1 | 000 | 00000001 |
| 2 | 001 | 00000010 |
| 3 | 010 | 00000100 |
| 4 | 011 | 00001000 |
| 5 | 100 | 00010000 |
| 6 | 101 | 00100000 |
| 7 | 110 | 01000000 |
| 8 | 111 | 10000000 |

## Simulation Results

The design was compiled and simulated using **Icarus Verilog**.

All eight test cases passed successfully.

| Parameter | Result |
|---|---|
| Total test cases | 8 |
| Passed | 8 |
| Failed | 0 |
| Overall result | PASS |

**Simulation Output:**

[![Decoder Simulation Output](screenshots/decoder_simulation_output.png)](screenshots/decoder_simulation_output.png)

[Click here to view the full simulation output](screenshots/decoder_simulation_output.png)

## Waveform Analysis

The simulation waveform was generated in VCD format and viewed using GTKWave.

The waveform shows:

- The 3-bit input signal (`in_tb[2:0]`).
- The 8-bit decoder output (`out_tb[7:0]`).
- The expected output (`expected[7:0]`).
- The pass and fail counters.
- The corresponding output transition for each input combination.

The waveform confirms that the decoder produces the correct one-hot output for all eight input combinations.

**Simulation Waveform:**

[![Decoder Waveform](screenshots/decoder_waveform.png)](screenshots/decoder_waveform.png)

[Click here to view the full decoder waveform](screenshots/decoder_waveform.png)

## How to Run

### 1. Compile the design and testbench

```bash
iverilog -o decoder_sim -s decoder_3to8_tb decoder_3to8.v decoder_3to8_tb.v
```

### 2. Run the simulation

```bash
vvp decoder_sim
```

### 3. View the waveform

```bash
gtkwave decoder.vcd
```

**Note:** The testbench generates `decoder.vcd` using `$dumpfile` and `$dumpvars`. The VCD file is a simulation output and does not need to be included in the GitHub repository.

## Key Learnings

- Understanding combinational logic design using Verilog.
- Implementing decoders using behavioral modelling.
- Understanding one-hot output representation.
- Using `case` statements for combinational logic.
- Writing self-checking Verilog testbenches.
- Applying exhaustive test vectors.
- Using Icarus Verilog for compilation and simulation.
- Generating and analysing VCD waveforms using GTKWave.
- Organising RTL design and verification files in GitHub.

## Future Work

- Implement a 2-to-4 decoder.
- Design a 4-to-16 decoder.
- Explore structural modelling of decoder circuits.
- Implement decoder-based combinational circuits.

---

## License

This project is licensed under the [MIT License](../../LICENSE).

---

## Author

**Ojasvi Rawat**

B.Tech – Electronics and Communication Engineering  
Manipal Institute of Technology, Manipal

Interested in Digital Design, RTL Design, FPGA and VLSI.
