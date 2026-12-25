# SiLU LUT RTL Verification Report

## Design
- Module: silu_lut
- Activation: SiLU
- Fixed-point format: Signed Q4.12
- LUT entries: 129
- Interpolation: Integer linear interpolation
- Simulator: Icarus Verilog 12.0

## Verification Results

| Metric | Result |
|---|---:|
| Test vectors | 1001 |
| Passed | 1001 |
| Failed | 0 |
| Maximum error | 0 LSB |
| Pass rate | 100% |

## Conclusion

The Verilog SiLU LUT module produced outputs
matching the integer Q4.12 reference for all
1001 tested input vectors across the tested
input range of -4.0 to +4.0.

This verifies the RTL implementation against
the integer reference model. It does not yet
represent full KAN accelerator verification
or physical hardware measurements.
## Yosys Synthesis Results

Tool: Yosys 0.33

Synthesis status: Successful

- Generic logic cells: 2,229
- Multiplexers: 388
- XOR cells: 360
- ANDNOT cells: 647
- Inferred latches: 0
- Design check: 0 problems
- Memory blocks after generic synthesis: 0

The LUT memory was mapped into generic combinational logic.
These results represent generic synthesis statistics, not
technology-specific FPGA or ASIC area, timing, or power measurements.

## Final Verification Status

- 1001 RTL test vectors passed.
- Maximum error: 0 LSB against the integer reference.
- No failed test vectors.
- No inferred latches.
- Yosys synthesis completed successfully.
