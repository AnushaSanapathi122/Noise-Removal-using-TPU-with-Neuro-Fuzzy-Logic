# Noise-Removal-using-TPU-with-Neuro-Fuzzy-Logic
## What is Neuro-Fuzzy Logic?

Neuro-fuzzy logic is a hybrid approach that combines:

* **Fuzzy Logic** → handles uncertainty using degrees instead of strict values
* **Neural Logic** → uses weighted sums to make decisions

Instead of treating noise as simply “present” or “absent”, the system measures **how much noise exists** and reacts accordingly.

## Fuzzy Membership Unit

The membership unit classifies the noise level into three fuzzy categories:

* **Low noise**
* **Medium noise**
* **High noise**

Each category produces a membership value between **0 and 255**.
This allows smooth transitions between noise levels instead of sharp thresholds.


## Rule Evaluation Unit

The rule evaluation unit applies **weights** to each fuzzy membership:

* Low noise → small correction
* Medium noise → moderate correction
* High noise → strong correction

These weighted values are summed to generate a **rule output**, similar to a neural network weighted sum.

## TPU-Style Compute Unit

A **Tensor Processing Unit (TPU)** is designed to efficiently perform:

* Multiplication
* Accumulation
* Scaling operations

In this project, the TPU compute unit:

* Scales the fuzzy rule output
* Calculates a correction value
* Subtracts the correction from the noisy signal
* Prevents negative output values

Although this is not a real TPU, the arithmetic behavior closely resembles TPU-style computation used in machine learning accelerators.

**Noise Removal Process**

1. Noise level is analyzed using fuzzy membership functions

2. Weighted fuzzy rules compute how much noise should be removed

3. A correction value is generated and scaled

4. The correction is subtracted from the noisy signal

5. The final clean signal is produced safely without underflow

This process removes noise **adaptively** based on its intensity.
### Output

The final output:

* Preserves useful signal information
* Suppresses noise smoothly
* Avoids abrupt changes or distortion

**Simulation using GTKWave**
<img width="1888" height="710" alt="Screenshot 2025-12-16 121618" src="https://github.com/user-attachments/assets/c0ea16ef-6efb-4a6c-9bfc-6c6c4ae9720c" />

### Summary

* **Neuro-fuzzy logic** enables intelligent, adaptive noise filtering.
* **TPU-style computation** provides efficient weighted processing.
* The design is fully hardware-based and suitable for FPGA or ASIC implementation.
* The system effectively removes noise while maintaining signal quality.

