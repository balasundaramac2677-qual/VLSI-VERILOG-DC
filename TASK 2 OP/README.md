# Task 2: Write Verilog (Digital Controller)

Simulated practice project. All data is synthetic.

## Files
- `controller.v`: synthesizable Verilog source
- `controller_tb.v`: testbench
- `practice-data.csv`: supplied input (16 cases)

## Logic
`y = ~reset & enable & input_a & input_b`, registered on the rising edge of `clk`.

## Workflow
practice-data.csv -> Task 1 truth table -> controller.v -> controller_tb.v -> simulation log

## How to run
EDA Playground: put `controller_tb.v` in the testbench pane and `controller.v` in the design pane,
select Icarus Verilog and click Run.

Or locally: `iverilog -o sim controller.v controller_tb.v && vvp sim`

## Assumptions
- `clk` is added by the design; it is not in the CSV.
- Reset is synchronous, active-high and has priority over enable.
- When enable = 0, y becomes 0.
- The testbench encodes the expected values from the CSV; it does not read the file.

## Validation cases
- V1: normal input, expected 1
- V2: input_a unknown (x), expected x, because a missing input must not be silently replaced
- V3: reset and enable both 1, expected 0, because reset has priority

## Limitations
- Functional simulation only: no synthesis or timing analysis.

## Results
Simulated with Icarus Verilog on EDA Playground: 16/16 practice cases passed, and all three validation cases passed.
See `simulation_log.png` and `validation-template.csv`. The log also shows a time precision warning
about `controller.v`, which has no timescale directive; the results were not affected.
