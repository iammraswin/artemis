# Review: Nano-sized Slotted Microstrip Patch Antenna for X Band Operation

## Review basis

This review evaluates the six-page simulation paper and its tabulated/graphical results. It focuses on numerical plausibility, internal consistency, reproducibility, and whether the nanoslot study supports the stated performance improvements.

## Summary of the contribution

The paper simulates a 9 × 12 mm inset-fed copper patch on 1.575 mm RT/Duroid 5880 for a resonance near 9.9 GHz. Square 100 × 100 nm slots are placed in five arrangements: one corner, all corners in square patterns, all corners in L patterns, the patch center, and concentric rings. Up to 100 slots are used in most layouts and more than 1,500 in the concentric-ring case. The reported best result changes (S₁₁) from approximately −22.84 dB for the unslotted patch to −24 dB, with reported bandwidths of 400–600 MHz. Gain and directivity generally change by only a few tenths of a decibel.

## Overall assessment

The paper asks a clear parametric question and compares several layouts under a common nominal geometry. However, the claimed effect is not physically or numerically validated. At 10 GHz, a 100 nm feature is extraordinarily small relative to both wavelength and the millimeter-scale model. Even 1,500 such square slots remove only about (1.5×10^{-11}) m² from a (1.08×10^{-4}) m² patch—approximately (1.4×10^{-7}) of its area. A roughly 1 dB change in return loss with no resonant-frequency shift could readily be mesh/adaptive-solver variation rather than a nanoslot effect. The absence of mesh-convergence evidence is therefore fatal to the main conclusion. Multiple table entries also violate or conflict with standard antenna relationships.

## Strengths

- A common baseline geometry is used across five slot-placement strategies.
- The authors report (S₁₁), VSWR, gain, directivity, resonance, and bandwidth rather than only one metric.
- Intermediate slot counts are tabulated, which exposes non-monotonic behavior.
- The paper acknowledges that gain often decreases when slots are added.
- The layouts are illustrated clearly enough to understand the intended comparison.

## Major concerns

### 1. The nanoscale features are not shown to be resolved by HFSS

The model spans roughly 22 mm while the slot edges are 100 nm, a scale ratio above (2×10^5). No local mesh size, element count, adaptive pass history, convergence criterion, surface approximation, or computational resource is reported. A conventional volumetric mesh capable of resolving every slot would be enormous. If the slots are not explicitly resolved, the simulation does not represent the proposed geometry; if they are resolved, the paper must document the meshing method and convergence. At least three mesh refinements and a no-slot remesh control are required.

### 2. The reported changes are too small to distinguish from numerical uncertainty

All resonances remain at 9.9 GHz, and the best (S₁₁) improvement is only about 1.16 dB. Gain and directivity changes are similarly small and frequently negative. Without confidence bounds or convergence histories, these differences cannot be attributed to the nanostructures. The correct null hypothesis is that the changes are numerical variation until demonstrated otherwise.

### 3. Gain and directivity values are internally problematic

Many rows report gain larger than directivity—for example, the baseline gain is 8.22 dB while directivity is 8.006 dB. For values referring to the same direction and definition, gain cannot exceed directivity because efficiency cannot exceed unity. The manuscript must specify whether each quantity is peak, realized, total, or sampled at a particular angle and must provide radiation and total efficiency. If the quantities are intended to be corresponding peak metrics, the data are inconsistent.

### 4. Several (S₁₁) and VSWR pairs do not agree

For a one-port antenna, Γ derived from (S₁₁) fixes the VSWR. A baseline (S₁₁) near −22.84 dB corresponds to VSWR near 1.16, not 1.254–1.26 as repeatedly reported. Likewise, (S₁₁=-24) dB corresponds to VSWR about 1.13, not 1.09. The discrepancies suggest that values were taken at different frequencies, from different simulation runs, or transcribed incorrectly. All metrics must be evaluated at the same identified resonance and recomputed.

### 5. The manuscript overstates improvement and monotonicity

The tables show strongly non-monotonic results. Center slots, for example, worsen (S₁₁) to −21.25 dB at 25 slots before returning to −23.11 dB at 36 slots. Several layouts reduce gain and directivity. The conclusion that increasing the number of slots improves performance is therefore not generally supported. The practical improvement in matching is also minor because the baseline is already well below −10 dB.

### 6. The bandwidth claims are not verifiable

Bandwidth values of 400–600 MHz are stated for the maximum-slot cases, but the tables do not include lower and upper −10 dB frequencies, fractional bandwidth, or a baseline bandwidth. Figure 7 is not sufficient to verify all claims. The paper must use one threshold and report comparable bandwidths for the unslotted antenna and every selected design.

### 7. The curve-fitting section is incomplete and unjustified

The exponential expression is supplied without fitted values for (A_1), (t_1), and (y_0), without units, confidence intervals, goodness-of-fit, residual analysis, or a physical basis. The underlying trends are non-monotonic and sparsely sampled, making extrapolation to larger slot counts unreliable. This section should be removed or replaced with a validated model.

### 8. The fabrication and material implications are absent

No method is proposed for patterning more than 1,500 isolated 100 nm openings over a millimeter-scale microwave patch while preserving copper conductivity and surface quality. At 10 GHz, process roughness, oxidation, slot-edge connectivity, and effective sheet resistance may dominate any intended electromagnetic perturbation. A fabricated control or at least a tolerance study is needed.

## Minor comments

- The abstract says slots are cut in the substrate, while the body and figures imply slots in the metal patch; correct this throughout.
- Replace “measured results” with “simulated results” unless hardware measurements are added.
- Give the copper thickness and conductivity, substrate loss tangent, feed-port definition, boundary setup, and solver convergence settings.
- Explain why the designed 10 GHz antenna consistently resonates at 9.9 GHz.
- Correct the repeated phrase “low return loss” when the intended meaning is a more negative (S₁₁) or higher positive return loss.
- Compare against conventional millimeter/micrometer slot dimensions to show whether nanoscale patterning offers a unique benefit.

## Required revision path

1. Demonstrate explicit feature resolution and mesh convergence, including remeshed controls.
2. Recompute mutually consistent (S₁₁), VSWR, gain, directivity, and efficiency at identified frequencies.
3. Report baseline and modified −10 dB bandwidths and uncertainty.
4. Remove unsupported monotonic and curve-fit claims.
5. Add fabrication tolerances and preferably measurements.
6. Show that the nanoscale design outperforms a manufacturable larger-slot control.

## Recommendation

**Reject in the present form / major technical redevelopment required.** The central nanoslot effect is not separated from numerical uncertainty, and the reported antenna metrics contain fundamental inconsistencies.

**Reviewer confidence:** High.