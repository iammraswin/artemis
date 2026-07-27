# Review: Nanomaterial-Based Antenna Study for mmWave Applications

## Review basis

This review evaluates the four-page paper as a combined literature survey and simulation comparison. It assesses the physical material model, numerical reproducibility, consistency of the reported metrics, and support for the copper-versus-graphene conclusion.

## Summary of the contribution

The paper surveys CNT-, graphene-, and metallic-nanomaterial antennas and then compares two nominally identical 28 GHz microstrip patch antennas, one using copper and one using graphene for the patch and feed line. The patch dimensions are reported as 3.333 × 4.232 mm on a 0.437 mm substrate. At 28 GHz, the plotted results show (S₁₁≈-24.87) dB for copper and −25.83 dB for graphene, far-field directivity values of approximately 6.952 and 6.960 dBi, and radiation efficiencies of approximately 0.973 and 0.987. The authors conclude that graphene provides slightly better impedance matching, directivity, and efficiency.

## Overall assessment

A controlled same-geometry comparison at 28 GHz could be useful, and the paper appropriately describes the improvement as marginal in parts of the text. However, the graphene model is not specified at all, so the comparison cannot be interpreted or reproduced. The plotted “gain” is actually labeled directivity, the claimed improvement is numerically misstated, and the efficiency plot exceeds unity away from the design frequency. The paper also omits the substrate properties, feed details, solver setup, bandwidth, and any measurement. The reported differences are sufficiently small that they may be numerical rather than material effects.

## Strengths

- The literature survey recognizes three distinct nanomaterial categories and summarizes a broad frequency range.
- Copper and graphene are compared with nominally the same patch dimensions.
- The paper reports matching, a far-field quantity, and radiation efficiency.
- The plotted 28 GHz (S₁₁) values indicate that both simulated designs are reasonably matched.
- The conclusion acknowledges synthesis and integration as practical challenges.

## Major concerns

### 1. The graphene electromagnetic model is entirely missing

The manuscript does not state graphene thickness, number of layers, sheet resistance, chemical potential, relaxation time, temperature, mobility, bias, or complex frequency-dependent conductivity. It is unclear whether graphene was represented as a bulk isotropic conductor, a resistive sheet, or a Kubo-model surface. This choice determines the result. A quoted conductivity as high as (4.9×10^8) S/m cannot simply be assigned to a graphene patch without explaining its provenance and conversion from sheet to bulk properties. The paper must provide the full material definition used by the solver.

### 2. The claimed gain improvement is both mislabeled and miscalculated

Figure 3 is labeled “Farfield Directivity Abs,” yet the prose calls the values antenna gain. The plotted values are about 6.9521 dBi for copper and 6.9602 dBi for graphene, a difference of roughly 0.008 dB—not the claimed 0.1 dB. Even if rounded to the textual 6.95 and 6.96, the difference is 0.01 dB. This is far below what can be interpreted without a convergence and uncertainty analysis.

### 3. The efficiency plot contains nonphysical values

Figure 4 rises above 1.0 at portions of the 26–30 GHz sweep, reaching roughly 1.06. Radiation efficiency cannot exceed unity. At 28 GHz, the plotted values are approximately 0.9727 and 0.9874, but the unphysical surrounding curve indicates a solver setup, normalization, interpolation, port, or plotting problem that must be resolved. An accepted/radiated/dissipated power balance and mesh-convergence study are required.

### 4. The reported differences are not shown to exceed numerical uncertainty

At 28 GHz the directivity difference is about 0.008 dB and the efficiency difference about 1.47 percentage points. No adaptive-pass convergence, mesh refinement, independent rerun, or uncertainty is reported. The meshes visible in the geometry screenshots do not establish convergence. The authors should perform matched mesh studies and compare changes against the variation caused by refinement and port placement.

### 5. The antenna design is not reproducible

The substrate material, dielectric constant, loss tangent, conductor thickness, feed width/length, inset or matching method, port type, boundary conditions, air-box size, solver, frequency sampling, and convergence target are absent. The ground dimensions also appear inconsistent with the stated design equations and patch/substrate dimensions. Equations (6) and (7) are self-referential as printed and likely intend (L_s=L_p+6t_s) and (W_s=W_p+6t_s). All dimensions and symbols must be corrected and shown in a complete geometry table.

### 6. The comparison does not establish a nanomaterial advantage

The same footprint is used, so the paper does not demonstrate the claimed size reduction. The matching improvement is less than 1 dB, the directivity change is negligible, and no bandwidth, gain, total efficiency, loss, surface current, or fabrication comparison is provided. A useful study would compare graphene with copper under physically realistic material models and include tunability, flexibility, thickness, or integration benefits that copper does not offer.

### 7. The literature survey lacks a consistent comparison framework

Table I mixes operating frequency, frequency range, dimensions, gain, bandwidth, and VSWR with inconsistent units and incomplete entries. Some rows appear to place dimensions in the frequency column or combine several antenna types without clear mapping. The survey should normalize frequency units, define bandwidth consistently, identify measured versus simulated studies, and separate graphene used as radiator, feed, substrate, or loading element.

## Minor comments

- Correct the statement that a 6.96 dB result is 0.1 dB above 6.95 dB.
- Use dBi for directivity/gain referenced to isotropic radiation.
- State whether the reported efficiencies are radiation or total efficiencies.
- Report the −10 dB bandwidth and resonant-frequency shift for both materials.
- Correct equation typography and all self-referential dimension equations.
- Distinguish nanomaterials used in optical nanoantennas from conductive materials used in microwave/mmWave patches.
- Remove generic claims about polarization enhancement unless supported by the presented design.

## Required revision path

1. Fully specify a physically defensible dispersive graphene model.
2. Correct the gain/directivity terminology and numerical difference.
3. Resolve efficiencies above unity and provide power-balance and mesh-convergence evidence.
4. Supply all geometry, substrate, feed, port, boundary, and solver details.
5. Add bandwidth, realized gain, surface-current, and loss comparisons with uncertainty.
6. Rebuild the survey table using consistent fields and units.

## Recommendation

**Reject in the present form / major technical revision required.** The central comparison is not reproducible, and the very small claimed benefit is undermined by metric mislabeling, arithmetic error, and a nonphysical efficiency plot.

**Reviewer confidence:** High.