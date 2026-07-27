# Review: GA-Optimized Graphene & Copper THz Antennas for 6G & Explosive Detection

## Review basis

This review evaluates the five-page manuscript and its figures as provided. It assesses internal technical validity, reproducibility, evidentiary support, and presentation. It does not independently reproduce the electromagnetic simulations or conduct a full external novelty search.

## Summary of the contribution

The paper presents three simulated microstrip-patch configurations: a conventional graphene-based design (CGBD), a genetic-algorithm-optimized graphene design (OGBD), and an all-copper design (ECBD). The optimized graphene and copper designs are tuned to 5.2 THz, a frequency the authors associate with PETN and naproxen sodium detection as well as future 6G communication. The main reported result is that OGBD, with a 24 × 24 µm footprint, achieves (S₁₁=-44.24) dB, VSWR 1.012, gain 6.89 dB, directivity 7.03 dBi, and radiation efficiency 96.74%. The genetic algorithm uses a population of 55, 35 generations, and a 50% mutation rate while optimizing matching and efficiency.

## Overall assessment

The topic is relevant, and comparing graphene and copper at terahertz frequencies could be useful. The compact numerical results are easy to locate, and the paper attempts to connect optimization, material choice, and an application. However, the central explosive-detection claim is not demonstrated. The paper shows only an antenna resonance at a frequency associated with target materials; it does not model an analyte, a sensing layer, transmission through a sample, a change in antenna response caused by PETN or naproxen, or a classification/detection experiment. Important graphene and simulation parameters are also absent, and the comparison is confounded by different antenna dimensions. These are foundational issues rather than editorial defects.

## Strengths

- The manuscript reports dimensions and the principal antenna metrics in compact tables.
- It compares conventional graphene, optimized graphene, and copper configurations rather than reporting a single optimized structure in isolation.
- It identifies the GA population size, generation count, and mutation rate.
- It includes matching, efficiency, gain, directivity, beamwidth, and radiation-pattern information rather than relying on (S₁₁) alone.
- The optimized graphene design is smaller than the copper design in the presented configurations and has the highest reported radiation efficiency.

## Major concerns

### 1. Resonance at 5.2 THz does not establish explosive or drug detection

The manuscript repeatedly states that the antennas can detect PETN and naproxen sodium because they resonate at 5.2 THz. This is not a sensor demonstration. A credible detection study must show how the presence, concentration, thickness, distance, orientation, and dielectric spectrum of a target sample alter a measurable quantity. At minimum, the model should include the target material and compare (S)-parameters or a spectroscopic observable with and without the analyte. Sensitivity, selectivity, limit of detection, false responses from interferents, and robustness to environmental variation are not addressed. The present results support only an antenna tuned to 5.2 THz.

### 2. The graphene model is not reproducible

No Kubo-model formulation or equivalent dispersive surface-impedance model is specified. Chemical potential, relaxation time, temperature, number of layers, sheet thickness, bias condition, and frequency-dependent complex conductivity are omitted. At THz frequencies these choices directly determine loss, plasmonic confinement, resonant length, and efficiency. Treating graphene as an unspecified high-conductivity material would not be sufficient. The paper must give the complete complex material model and explain how it was implemented in the solver.

### 3. The copper-versus-graphene comparison is not controlled

The three designs use different patch, substrate, ground, and feed dimensions. ECBD has a 33 × 33 µm footprint, OGBD 24 × 24 µm, and CGBD approximately 26 × 25.5 µm. Consequently, performance differences cannot be attributed cleanly to material choice or optimization. A defensible study should include, at minimum, geometry-controlled copper and graphene pairs and size-controlled optimized designs. The same substrate, port, boundaries, meshing criteria, and optimization budget should be used.

### 4. The optimization procedure is insufficiently defined and validated

The paper does not report the parameter bounds, parameter encoding, initialization seed, selection and crossover operators, convergence history, stopping criterion in operational terms, or repeated-run variability. A 50% mutation rate is stated without justification. Equations (1)–(5) are difficult to interpret and do not fully define how (S₁₁) and efficiency across 4–7 THz are aggregated, normalized, or weighted. It is also unclear why an objective over 4–7 THz is suitable for a nominally single-band 5.2 THz antenna. Multiple independent GA runs and a comparison with a deterministic or random-search baseline are needed.

### 5. Simulation credibility and numerical convergence are not demonstrated

The solver, graphene implementation, port definition, conductor model, boundary conditions, mesh strategy, smallest cell, convergence threshold, and computational uncertainty are not reported. Efficiencies of 95–97% for a plasmonic graphene radiator require especially careful substantiation. Mesh-convergence and energy-balance checks should be supplied, together with accepted-power, radiated-power, and loss breakdowns. No fabrication or measurement is provided.

### 6. Several comparisons and interpretations are overstated or inconsistent

Table V states that the proposal surpasses prior work, but the table itself includes prior return losses of −50 and −55 dB, better than −44.24 dB, and a prior gain of 7.895 dB, higher than 6.89 dB. The studies also operate at different frequencies, geometries, substrates, and likely material assumptions, making direct ranking inappropriate. In Table IV, ECBD has higher directivity but much lower efficiency and gain; the explanation alternates between copper having lower surface resistance and insufficient surface current without providing loss or current-density evidence. The manuscript should replace global superiority claims with metric-specific, controlled comparisons.

### 7. The 6G applicability claim is not evaluated at system level

Operation at a THz frequency alone does not demonstrate suitability for 6G. The paper provides no impedance bandwidth tied to a communication requirement, data-rate or link-budget analysis, atmospheric/channel-loss treatment, modulation implications, array/integration strategy, feeding loss, or packaging discussion. The application claim should be narrowed or supported by a system-level analysis.

## Minor comments

- Use (S₁₁) in dB consistently and include units for gain (dBi if referenced to isotropic radiation).
- The text alternates between “explosive drugs,” “drugs,” and explosive substances; naproxen sodium is not an explosive. Separate security-screening claims from pharmaceutical spectroscopy.
- Report the exact resonant frequency and −10 dB impedance bandwidth for every design.
- Explain the statement that OGBD has “minimal back lobe” quantitatively using front-to-back ratio or cross-polarization levels.
- Correct grammar, spacing, equation typography, and duplicated/awkward figure-caption prose.
- Clarify whether efficiencies are radiation or total efficiencies and whether gain is realized gain.

## Required revision path

1. Recast the work as an antenna-design paper unless an analyte-inclusive sensing experiment or simulation is added.
2. Fully specify the dispersive graphene and copper models, solver configuration, ports, boundaries, and convergence tests.
3. Add geometry-controlled and size-controlled comparisons.
4. Define the GA mathematically and operationally, report convergence and repeated-run statistics, and compare against baselines.
5. Validate all power, efficiency, and gain results and temper the literature comparison.
6. If explosive detection remains in the title, demonstrate sensitivity and selectivity with PETN and relevant interferents.

## Recommendation

**Reject in the present form / reconsider only after fundamental redesign.** The reported antenna optimization may be a useful starting point, but the principal sensing claim, material model, comparison design, and numerical validation are not adequate for the conclusions.

**Reviewer confidence:** High.