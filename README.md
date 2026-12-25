KAN Hardware Accelerator

Algorithm–Hardware Co-Design for Energy-Efficient AI Acceleration

Project Overview

This research-oriented project explores the hardware acceleration of Kolmogorov–Arnold Networks (KANs), focusing on fixed-point computation, activation-function optimization, parameter representation, and RTL implementation and verification.

The objective is to investigate how KAN models can be translated into hardware-efficient architectures for resource-constrained and energy-efficient AI applications.

The project combines Python-based model analysis with fixed-point numerical experiments, Verilog RTL development, functional verification, and generic logic synthesis.

Research Objectives

- Study the computational structure and parameter requirements of KAN models.
- Investigate fixed-point representations for hardware implementation.
- Develop efficient activation-function lookup-table architectures.
- Explore algorithm–hardware co-design strategies.
- Evaluate RTL functionality and generic synthesis characteristics.

Implemented Work

1. KAN Model Development

- Implemented a KAN model using the PyKAN framework.
- Model architecture: 1–5–1.
- Dataset: synthetic nonlinear function.
- Training using LBFGS optimization.
- Evaluated model prediction accuracy.

Experimental result:

Metric| Result
Total parameters| 256
Trainable parameters| 140
Training samples| 100
Evaluation MSE| 0.00010047
Parameter storage (FP32)| 1024 bytes

Note: Evaluation used the same dataset as training; this result is not an independent generalization measurement.

2. Fixed-Point Parameter Analysis

Investigated Q4.12 fixed-point representation for KAN parameters.

- 16-bit signed representation.
- 12 fractional bits.
- Parameter quantization and numerical error analysis.
- Exported spline coefficients and scaling factors.
- Generated hexadecimal coefficient files for RTL-oriented use.

3. SiLU Activation LUT Implementation

Developed a hardware-oriented SiLU activation lookup table.

Implementation details:

- Q4.12 fixed-point format.
- 129 lookup-table entries.
- Input range: −4 to +4.
- Linear interpolation between adjacent LUT entries.
- Signed 16-bit input and output.
- Saturation outside the supported input range.

4. Verilog RTL Verification

Implemented the SiLU LUT module in Verilog and verified its functionality using Icarus Verilog.

Verification results:

Metric| Result
Test vectors| 1001
Passed vectors| 1001
Failed vectors| 0
Maximum error| 0 LSB against integer reference

The integer reference implementation was separately evaluated against the quantized floating-point SiLU reference, with a maximum error of 1 LSB.

5. Generic Logic Synthesis

Performed generic synthesis using Yosys 0.33.

Metric| Result
Generic logic cells| 2229
Multiplexer cells| 388
XOR cells| 360
Inferred latches| 0
Design check problems| 0

The lookup table was mapped into generic combinational logic during synthesis. These results are not technology-specific FPGA or ASIC area, timing, or power measurements.

Repository Structure

KAN-Hardware-Accelerator/
│
├── RTL/
│   ├── activation/
│   │   ├── silu_lut.v
│   │   ├── silu_lut.mem
│   │   └── KAN_SiLU_LUT.csv
│   │
│   └── coefficients/
│       ├── layer0_coeff.mem
│       └── layer1_coeff.mem
│
├── TESTBENCH/
│   ├── tb_silu_lut.v
│   └── tb_silu_lut_full.v
│
├── Parameters/
│   ├── KAN_Spline_Grids.csv
│   ├── KAN_Remaining_Parameters.csv
│   └── KAN_Q412_Scaling_Factors.csv
│
├── test_vectors/
│   └── KAN_Verification_TestVectors.csv
│
├── reports/
│   ├── KAN_Experiment_01_Report.md
│   └── SiLU_RTL_Verification_Report.md
│
└── KAN_Hardware_Accelerator.ipynb

Tools and Technologies

- Python
- PyTorch
- PyKAN
- NumPy and Pandas
- Google Colab
- Verilog HDL
- Icarus Verilog
- Yosys
- Fixed-point arithmetic
- Git and GitHub

Current Development Status

Completed:

- KAN software model development and analysis.
- Fixed-point parameter quantization.
- SiLU LUT generation.
- SiLU Verilog RTL implementation.
- 1001-point functional verification.
- Generic Yosys synthesis without inferred latches.

Future Research Directions:

- Hardware implementation of KAN spline basis functions.
- Complete KAN accelerator architecture.
- Resource-aware hardware optimization.
- FPGA implementation and validation.
- Hardware performance, latency, and power evaluation.

Research Motivation

This project is motivated by the growing need for efficient AI hardware architectures. KANs provide an interesting alternative to conventional neural network structures through learnable activation functions and spline-based representations.

The long-term research direction is to investigate algorithm–hardware co-design approaches for efficient KAN acceleration, particularly for resource-constrained and neuromorphic computing environments.

Author

Electronics and Communication Engineering
M.Tech in VLSI and Embedded Systems
Research Interests: KAN Hardware Acceleration, VLSI Design, AI Hardware, Neuromorphic Computing, and Energy-Efficient Architectures.

GitHub: https://github.com/Aeliswa
