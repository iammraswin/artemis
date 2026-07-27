# Review: Nanostructured Conformable Patch Antenna Array

## Review basis

This review evaluates the four-page paper as a simulation study of a flexible CNT/cotton antenna array. It focuses on material realism, geometric reproducibility, bending analysis, internal consistency, and whether the results support wearable, space, and defense claims.

## Summary of the contribution

The paper presents a FEKO method-of-moments model of a four-patch array wrapped around a cylinder with a 10 mm radius. Each square patch is reported as 40.49 × 40.49 mm on a 1.57 mm cotton substrate assigned εᵣ = 2.2. The patch and ground use a 0.1 mm CNT layer assigned conductivity (10^9) S/m; cotton is assigned (10^{-3}) S/m. The bent array exhibits simulated (S₁₁) minima near 2.06, 2.38, and 2.49 GHz, with reported efficiencies of 35%, 12%, and 65%. A far-field pattern and an approximately 2.5 dB gain pattern are shown near 2.45 GHz.

## Overall assessment

The subject—conformal textile antennas using printable conductors—is important, and modeling a strongly curved four-element geometry is potentially useful. The paper also discloses that the CNT conductivity is an upper-bound assumption. However, that assumption is so optimistic and disconnected from an effective printed CNT film that it limits the practical meaning of the results. The cotton model is similarly idealized, the array/feed geometry is not documented, no flat or copper baseline is provided, and the text repeatedly describes simulations as measurements or constructed antennas. The application claims are therefore much stronger than the evidence.

## Strengths

- The work considers a genuinely curved array rather than only a flat textile patch.
- The assumed CNT and cotton conductivities, layer thickness, substrate thickness, and dielectric constant are stated.
- Multiple resonances, (S₁₁), VSWR, impedance, efficiency, and radiation patterns are reported.
- The authors recognize bending, stretching, compression, and moisture as relevant textile-antenna issues.
- The FEKO geometry provides a useful conceptual illustration of a conformal four-patch configuration.

## Major concerns

### 1. The CNT conductivity assumption is not representative of a printable film

The model assigns (10^9) S/m to a 0.1 mm thick CNT conductor—well above bulk copper conductivity—and calls it a ballistic upper bound for pure metallic tubes. A macroscopic CNT ink or composite includes tube–tube junction resistance, semiconducting tubes, binder, porosity, finite alignment, contact resistance, and frequency dependence. Its effective sheet conductivity cannot be inferred from an ideal individual nanotube. The paper needs measured or literature-supported sheet resistance for the proposed ink at GHz frequencies and a sensitivity sweep over realistic values.

### 2. The cotton substrate model is oversimplified and internally inconsistent

The introduction states typical fabric permittivity around 1.1–1.7, but the model assigns cotton εᵣ = 2.2 “same as RT Duroid.” Cotton is not electromagnetically equivalent to RT/Duroid; weave, compression, air fraction, moisture, anisotropy, and loss tangent matter. No dielectric loss is supplied. Measurements of the intended fabric or, at minimum, sensitivity to εᵣ, loss tangent, thickness, and moisture are required.

### 3. The four-element array is not reproducible

Only one patch length/width and substrate thickness/permittivity are tabulated. The overall substrate size, element spacing, curvature-axis orientation, ground geometry, feed network, line widths, power division, port, phase excitation, and inter-element connections are omitted. These parameters determine the three resonances and pattern. A complete dimensioned drawing and excitation description are essential.

### 4. There is no baseline that isolates the effect of bending or CNT material

The paper does not compare the bent array with the same array when flat, with a realistic CNT conductivity, or with copper/silver textile conductors. Consequently, frequency detuning cannot be quantified and the claim of performance comparable to conventional metal patches is unsupported. The study should report flat-versus-bent results across multiple radii and CNT-versus-metal results using equal geometry.

### 5. Efficiency is incorrectly linked to return-loss “measurements”

The manuscript says operating frequency, bandwidth, and efficiency were obtained from return-loss measurements, although the work is presented as FEKO simulation and radiation efficiency cannot be derived from (S₁₁) alone. The calculation method for the tabulated 12–65% efficiencies must be stated. Accepted, radiated, conductor-loss, and dielectric-loss power should be reported separately.

### 6. The application and performance claims are overstated

One resonance has only 12% reported efficiency, and the displayed gain near 2.45 GHz is roughly 2.5 dB. No design requirement is defined, so the statement that all parameters meet the target criteria is unverifiable. The paper also does not establish that all three resonances correspond to intended ISM allocations or useful channels. Space, defense, and wearable suitability additionally require mechanical cycling, environmental stability, feeding/connector analysis, and—in body-worn use—detuning and specific absorption rate evaluation.

### 7. Fabrication and validation are described ambiguously

The conclusion says several antennas “were constructed,” while the paper provides no prototype photograph, fabrication protocol, sheet-resistance measurement, vector-network-analyzer data, chamber measurement, or uncertainty. Figure 2 is a CAD model. The manuscript must consistently identify results as simulated unless measurements are added.

### 8. The extreme bend deserves mechanical and electromagnetic justification

A 10 mm radius is small relative to a 40.49 mm patch dimension, implying substantial wrapping and strain. The analysis assumes unchanged thickness, permittivity, conductivity, and interface quality. In practice, curvature can compress the substrate, crack or delaminate ink, alter sheet resistance, and change patch spacing. A realistic mechanical mapping or measured bent sample is needed.

## Minor comments

- Distinguish current-carrying capacity of an individual CNT from effective RF conductivity of a film.
- Resolve the duplicated Figure 5 numbering; the 2D gain plot should be Figure 6.
- Report exact −10 dB bandwidths rather than only resonant points.
- Clarify whether the reported impedance values are complex or only resistance at resonance.
- Add cross-polarization, front-to-back ratio, realized gain, and element/array efficiency.
- Correct grammar, affiliation artifacts, and statements implying fabrication when only simulation is shown.
- Explain why a design nominally centered at 2.45 GHz has three resonances and identify the associated modes/current distributions.

## Required revision path

1. Replace the ballistic CNT assumption with measured or realistic frequency-dependent sheet properties and sensitivity analysis.
2. Characterize the cotton substrate, including loss and moisture/tolerance ranges.
3. Fully document the array and feed geometry.
4. Add flat/bent, radius-sweep, and metal/CNT control comparisons.
5. Report a rigorous power balance, bandwidth, realized gain, and mode/current analysis.
6. Fabricate and measure at least one flat and one bent prototype before making application-readiness claims.

## Recommendation

**Major revision / weak reject.** The conformal-array concept is relevant, but idealized material properties, missing geometry, absent controls, and ambiguous simulation-versus-measurement language prevent the current results from validating the proposed CNT textile antenna.

**Reviewer confidence:** High.