# Digital Controller (Simulated) — Verilog Project

## 1. Assignment and scope
This project implements the small synthesizable logic module requested in the supplied VLSI Design Internship Task 02 brief. The case is fictional and uses only the supplied practice CSV as input. No real client data, credentials, or personal information are used.

## 2. Supplied inputs
- `input/practice-data.csv` — the 16 supplied practice vectors and expected outputs.
- `input/data-dictionary.csv` — definitions of the supplied fields.
- `input/validation-template.csv` — original validation template.
- `validation/validation-template-completed.csv` — completed three-case summary.
- `validation/validation-results.csv` — all 16 practice vectors checked.

The input CSV contains binary values for reset, enable, input_a, input_b and expected_output. No rows contain missing values.

## 3. Logic decision and assumptions
Inspection of all 16 supplied rows shows that the output is 1 only for T08, where reset=0, enable=1, input_a=1 and input_b=1. Every other supplied row expects 0.

Therefore the implemented Boolean function is:

    controller_out = (~reset) & enable & input_a & input_b

Decisions:
- Reset is active-high and dominant: reset=1 forces output low.
- Enable is active-high: enable=0 forces output low.
- Both data inputs must be high for an asserted output.
- The supplied data has no clock field and describes a truth-table relationship. The implementation is therefore combinational, with no clock or stored state.
- Inputs are treated as known binary 0/1 values. Four-state unknown ('X'/'Z') behavior is not specified by the supplied dataset.

No additional synthetic input rows were added. The template's “Missing or empty input” example is not represented in the supplied data, so the completed template uses a second meaningful supplied-data case (disabled controller) instead. This is documented rather than inventing a missing-data policy.

## 4. Files
- `rtl/digital_controller.v` — synthesizable Verilog module.
- `testbench/tb_digital_controller.v` — self-checking testbench for all 16 supplied vectors.
- `input/` — original supplied CSV inputs and dictionary.
- `validation/` — detailed 16-row validation and completed summary template.
- `evidence/` — simulation output (if executed in this environment) and expected transcript.

## 5. Reproduce the simulation
Install Icarus Verilog, then open a terminal in this project folder and run:

    iverilog -o controller_sim rtl/digital_controller.v testbench/tb_digital_controller.v
    vvp controller_sim

Expected final lines:

    SUMMARY: passed=16 failed=0 total=16
    RESULT: ALL TESTS PASSED

You can also open the two Verilog files in Vivado or another Verilog simulator. Add `rtl/digital_controller.v` as the design source and `testbench/tb_digital_controller.v` as the simulation source; set `tb_digital_controller` as the simulation top.

## 6. Original-to-output workflow
1. Read the supplied task brief, practice CSV and data dictionary.
2. Preserve the original practice rows in `input/practice-data.csv`.
3. Infer the simplest Boolean function that matches every expected output.
4. Implement that function in synthesizable RTL.
5. Drive all 16 original rows through the self-checking testbench.
6. Compare observed outputs against the CSV expected outputs and record PASS/FAIL in `validation/validation-results.csv`.
7. Retain the completed three-case summary and simulation evidence for review.

## 7. Validation and limitations
The three summary cases cover the asserted output, disabled operation and reset-dominant operation. The detailed validation checks all 16 rows. A PASS means the RTL output equals the supplied expected output for that vector.

This is a small combinational demonstration, not a complete clocked controller or a physical hardware implementation. No FPGA pin constraints, timing constraints, board I/O, debounce logic, or clock/reset sequencing are required by the supplied brief. The design has not been claimed as hardware-tested.
