# Task 4: Document Timing and Results (Digital Controller)

Simulated practice project. All data is synthetic.

## 1. Objective
Document the waveforms, timing assumptions and simulation results of the controller.
No physical timing signoff was performed.

## 2. Files
| File | Type | Purpose |
|---|---|---|
| practice-data.csv | input | 16 supplied cases |
| controller.v | design | Verilog source |
| controller_tb.v | testbench | stimulus and checks |
| simulation_log.png | output | simulator log |
| waveform.png | output | EPWave screenshot |
| validation-template.csv | output | validation record |

## 3. Tools and steps
Icarus Verilog on EDA Playground, waveforms in EPWave.
Put the testbench and design in their panes, tick "Open EPWave after run", click Run.

## 4. Design
`y = ~reset & enable & input_a & input_b`, registered on the rising edge of `clk`.

## 5. Timing assumptions
- Clock period 10 ns (100 MHz), a simulation choice and not a verified maximum frequency.
- Rising edges occur at 5, 15, 25 ns and so on.
- Inputs change on the falling edge, 5 ns before the sampling edge.
- The testbench checks y 1 ns after the rising edge.
- Reset is synchronous and active-high.
- The model has no gate or wire delays, so y changes at the clock edge.

## 6. Expected waveform behaviour
Times are calculated from the testbench; compare them with waveform.png.

| Time | Event |
|---|---|
| before 15 ns | y unknown (x) |
| 15 ns | first case sampled, y = 0 |
| 80 ns | inputs 0111 applied |
| 85 to 95 ns | y = 1 (case T08) |
| 175 ns | normal case, y = 1 |
| 185 ns | input_a unknown, y = x |
| 195 ns | reset and enable both 1, y = 0 |
| 196 ns | simulation ends |

## 7. Results
All 16 practice cases passed (see simulation_log.png).

| ID | Case | Expected | Observed | Result | Evidence |
|---|---|---|---|---|---|
| V1 | normal, 0111 | 1 | 1 | PASS | simulation_log.png |
| V2 | input_a unknown, 01x1 | x | x | PASS | simulation_log.png |
| V3 | reset and enable, 1111 | 0 | 0 | PASS | simulation_log.png |

The log shows a time precision warning because controller.v has no timescale directive.
The results were not affected.

## 8. Decisions
| Decision | Reason |
|---|---|
| Synchronous reset | output changes only on the clock edge |
| Reset has priority over enable | gives a safe, known output of 0 |
| Registered output | y does not follow input changes between edges |
| Drive inputs on the falling edge | avoids a race with the sampling edge |
| Keep unknown inputs as x | missing values are not silently replaced |

Only the supplied practice-data.csv (synthetic) was used as input data. The missing-input case is a
labelled synthetic test created for validation.

## 9. Limitations
- Functional (zero-delay) simulation only.
- No synthesis, static timing analysis, setup/hold checks or physical signoff.
- The testbench holds the expected values itself; it does not read the CSV.
