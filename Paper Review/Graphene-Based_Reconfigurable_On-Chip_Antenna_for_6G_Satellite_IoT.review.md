# Review: Graphene-Based Reconfigurable On-Chip Antenna for 6G/Satellite IoT

## Review basis

This review evaluates the four-page paper and its plotted results as supplied. It focuses on internal consistency, electromagnetic modeling, reproducibility, and whether the evidence supports the claimed applications. No independent simulation or external novelty search was performed.

## Summary of the contribution

The manuscript proposes a CPW-fed graphene patch on a 3 × 3 × 0.2 mm silicon substrate for operation between 224 and 280 GHz. A 0.5 × 0.6 mm patch with a stated thickness of 0.0034 µm is assigned three scalar conductivity values—(2×10^4), (2×10^5), and (2×10^6) S/m—to produce resonances near 246.7, 260.1, and 277.0 GHz. The paper reports strong matching and frequency-dependent gain and presents the conductivity change as voltage-controlled reconfiguration based on the Kubo model.

## Overall assessment

Electrical tuning of a graphene radiator in the sub-THz range is relevant, and the paper communicates a straightforward simulation concept. The frequency shift across the three material states is visible in the HFSS plots. Nevertheless, the physical mapping from bias voltage to graphene conductivity is not implemented or documented, no bias structure is included, and the use of constant bulk conductivity values is not reconciled with the surface, complex, and dispersive nature of graphene. The performance discussion also contains substantial numerical and definitional inconsistencies. The current evidence supports a parametric HFSS material sweep, not a validated reconfigurable on-chip antenna for satellite IoT or 6G.

## Strengths

- The geometry and principal dimensions are clearly tabulated.
- Three conductivity states are simulated over a defined frequency range.
- The resonance moves monotonically upward with assigned conductivity, providing a clear qualitative tuning result.
- The paper gives the intraband Kubo expression and a conceptual relation between gate voltage, chemical potential, and resonance.
- A CPW-fed topology and silicon substrate are relevant to integrated implementations.

## Major concerns

### 1. The graphene implementation is physically under-specified

The patch is described as multilayer graphene but modeled using constant bulk conductivities in S/m. A graphene model normally requires complex, frequency-dependent surface conductivity or surface impedance. The manuscript does not state temperature, chemical potential, relaxation/scattering rate, mobility, layer count, interlayer treatment, or how the 3.4 nm thickness converts the Kubo sheet conductivity into the assigned bulk values. It also does not show that (2×10^4)–(2×10^6) S/m are attainable for the proposed stack at the stated frequencies. A direct plot of real and imaginary conductivity versus frequency for each state is required.

### 2. No realizable electrical reconfiguration mechanism is modeled

The paper relates μₜ to gate voltage but never specifies (V_g), gate capacitance, gate dielectric, electrode geometry, contact resistance, isolation, bias line, or power consumption. The simulated geometry contains no gating structure. Thus, the study changes a material property manually rather than simulating a reconfigurable device. Bias-network parasitics can be substantial at 250–280 GHz and must be included before on-chip reconfigurability is established.

### 3. Reported (S₁₁), return loss, bandwidth, and gain values are inconsistent

The plots show (dB(S₁₁)) minima of approximately −30.74, −38.33, and −45.15 dB. The abstract and prose report these as positive “reflection coefficient minima” or positive return loss, mixing two conventions. More seriously, the abstract lists peak gains of 14, 8.6, and 8 dBi, while the body describes approximately 18, 12, and 8.5 dBi and the plotted low-band curve reaches about 19 dB. Values at resonance are not clearly distinguished from maxima elsewhere in each sweep. The bandwidths are asserted as the plotted frequency windows rather than calculated consistently using a stated (S₁₁) threshold. A single table should report resonant frequency, (S₁₁), −10 dB bandwidth, peak realized gain at resonance, directivity, and efficiency for each state.

### 4. Good matching is incorrectly treated as proof of high efficiency

The paper repeatedly infers efficient energy transfer and high antenna efficiency from deep (S₁₁) minima. Matching only describes accepted power; it does not show how much accepted power is radiated rather than dissipated in graphene, silicon, contacts, or the feed. No radiation efficiency, total efficiency, loss decomposition, or radiation patterns are provided. These quantities are essential, particularly for lossy silicon and graphene at sub-THz frequencies.

### 5. The unusually high directional gain is not substantiated

The reported low-state gain approaches 19 dB in a fixed plotted direction, but no 2D/3D pattern, beamwidth, directivity, aperture explanation, or efficiency accompanies it. The graph is labeled `dB(GainTotal)` for a specified angular cut, so it is not evidently the global peak realized gain. The paper must show angular patterns at each resonance, define the gain quantity, and demonstrate mesh and energy convergence. Surface-wave or substrate-mode radiation should also be investigated on the high-permittivity silicon substrate.

### 6. “On-chip,” “6G,” and “satellite IoT” suitability is asserted rather than tested

The 3 × 3 mm substrate is several free-space wavelengths across near 250 GHz, and no comparison with a chip process, keep-out area, metal stack, package, or transceiver interface is made. The work supplies no link budget, propagation/channel model, polarization study, array strategy, or satellite/IoT power constraint. Suitability for these systems cannot be inferred from resonance and gain alone.

### 7. Simulation details are inadequate for reproduction

The manuscript does not give silicon loss tangent/resistivity, CPW line dimensions and target impedance, graphene contact model, metal thickness/conductivity, air-box spacing, radiation-boundary distance, mesh density near the 3.4 nm layer, adaptive convergence criterion, port calibration, or de-embedding. Modeling a nanometer-scale layer inside a millimeter-scale domain requires an explicit meshing or sheet-boundary strategy.

## Minor comments

- Reconcile the table value (0.0000034) mm with the text value 0.0034 µm and state the intended number of graphene layers.
- Explain why the studied range begins at 224 GHz while the reported operating states begin at 244 GHz.
- Avoid calling the entire plotted interval a bandwidth unless the chosen matching threshold is satisfied throughout it.
- Correct “return loss minimum of +35 dB” to either return loss (=35) dB or (S₁₁=-35) dB.
- State whether gain is gain, realized gain, or directivity and use dBi consistently.
- Add a baseline metal antenna and a non-tunable graphene state to quantify the benefit of the proposed approach.

## Required revision path

1. Implement a complete dispersive surface-conductivity model and map each simulated state to a realizable gate voltage.
2. Add the gate stack, contacts, and bias network to the electromagnetic model.
3. Report consistent resonance, bandwidth, efficiency, directivity, realized gain, and radiation-pattern data.
4. Provide solver, material, port, mesh, convergence, and loss details.
5. Benchmark against copper/metal and prior on-chip antennas under controlled conditions.
6. Narrow the application claims or add system-level evidence for on-chip 6G and satellite-IoT use.

## Recommendation

**Major revision / weak reject.** The qualitative conductivity-driven frequency shift is potentially useful, but physical reconfigurability, efficiency, gain, and application readiness are not yet demonstrated.

**Reviewer confidence:** High.