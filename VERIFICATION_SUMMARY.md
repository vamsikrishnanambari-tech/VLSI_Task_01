# Task 01 – Verification Summary

- Practice dataset: 16 records, six columns, unique IDs T01–T16.
- All signal and expected-output fields contain only 0 or 1.
- Data dictionary: six field definitions, matching the practice-data columns.
- Boolean comparison: 16/16 expected outputs match
  `Y = NOT(reset) AND enable AND input_a AND input_b`.
- T08 is the only row whose expected output is 1.
- RTL interpretation: positive-edge-triggered, active-high synchronous reset,
  reset priority, registered output.
- The previously shared Vivado console screenshot reports
  `ALL 16 TEST CASES PASSED`; run the included testbench again in Vivado and
  retain fresh evidence in the evidence folder.

This does not establish FPGA hardware operation, timing closure, or pin-level
validation. Those require the actual target board and constraints.
