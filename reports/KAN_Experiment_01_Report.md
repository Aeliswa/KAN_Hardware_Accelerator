KAN Hardware Accelerator
Experiment 01: Software Model and Resource Analysis
1. Model Architecture
Network: Kolmogorov-Arnold Network (KAN)
Architecture: 1-5-1
Grid size: 5
Spline order: 3
2. Training Configuration
Dataset: y = sin(2pix) + 0.5*x^2
Training samples: 100
Optimizer: LBFGS
Training steps: 30
3. Model Performance
Mean Squared Error: 0.00010047
4. Resource Analysis
Total parameters: 256
Trainable parameters: 140
Parameter memory: 1024 bytes
Parameter data type: FP32
5. Conclusion
A KAN software model was successfully implemented, trained, evaluated and analysed.
The results provide a baseline for exploring resource-aware KAN hardware implementation.
Note: No physical hardware implementation or power/timing measurement has been performed yet.
