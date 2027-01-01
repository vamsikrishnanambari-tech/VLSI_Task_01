# SWYNEX VLSI Internship – Task 01: Specify Logic

## Function
A one-bit synchronous controller. At each rising edge of `clk`, `output_y`
is cleared when `reset=1`; otherwise it captures `enable AND input_a AND input_b`.

Boolean rule: `Y(next) = 0` when reset is 1; otherwise
`Y(next) = enable · input_a · input_b`.

## Interface

| Signal | Direction | Width | Description |
|---|---|---:|---|
| clk | Input | 1 | Rising-edge clock |
| reset | Input | 1 | Active-high synchronous reset |
| enable | Input | 1 | Enable condition |
| input_a | Input | 1 | Data input A |
| input_b | Input | 1 | Data input B |
| output_y | Output | 1 | Registered output |

## Assumptions
- Reset is active-high and synchronous, sampled only at `posedge clk`.
- Reset has priority over enable and data inputs.
- All inputs are single-bit binary signals.
- The testbench clock period is 10 ns for simulation convenience, not a
  specified hardware frequency or timing constraint.

## Supplied dataset
`data/practice-data.csv` contains 16 records (T01–T16) and six columns.
`data/data-dictionary.csv` documents all six fields. All values are binary,
case IDs are unique, and the Boolean rule matches all 16 expected outputs.
T08 is the only row with expected output 1.

Run the independent check:
```bash
python scripts/validate_csv.py
```
Expected: `PASS: 16 records checked; 0 mismatches.`

## Run in Vivado 2018.2
1. Add `rtl/digital_controller.v` as a Design Source.
2. Add `testbench/tb_digital_controller.v` as a Simulation Source.
3. Set `tb_digital_controller` as the simulation top.
4. Run **Run Simulation → Run Behavioral Simulation**.
5. Check the Tcl Console for `ALL 16 TEST CASES PASSED`.
6. Save the waveform configuration and put fresh screenshots in `evidence/`.

Confirm that the FPGA part selected in Vivado matches your actual target board.
The screenshot previously shared showed `xc7a12ticsg325-1L`; verify this part
against the board documentation before implementation.

## Representative cases
- T08: reset=0, enable=1, A=1, B=1 → Y=1.
- T16: reset=1, enable=1, A=1, B=1 → Y=0 (reset priority).
- T05: reset=0, enable=1, A=0, B=0 → Y=0.

## Scope limitation
This package supports functional simulation and dataset verification. It does
not claim FPGA hardware testing, timing closure, pin assignment, bitstream
generation, or board-level validation. Those require the actual board and
constraints.
