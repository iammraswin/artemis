# Review: Graphene-based Terahertz Antennas for Area-Constrained Applications

## Review basis

This review assesses the four-page 2017 conference paper as a compact review/position contribution rather than as a full experimental antenna paper. It evaluates the clarity of the synthesis, the adequacy of the quantitative examples, and the support for the proposed application directions.

## Summary of the contribution

The paper reviews the conductivity model and design tradeoffs of plasmonic graphene antennas and motivates their use in area-constrained systems. It uses a graphene dipole example to study antenna length, chemical potential, relaxation time, layer stack, and source technology. It then discusses Wireless Nanosensor Networks, Software-Defined Metamaterials (SDMs), and Wireless Networks-on-Chip (WNoCs), emphasizing that each application weights miniaturization, tunability, efficiency, and data rate differently. The quantitative examples show very low efficiency for a basic low-chemical-potential dipole, improved performance with higher chemical potential or relaxation time, and a miniaturization/tunability penalty for hybrid graphene–dielectric stacks that improve propagation.

## Overall assessment

This is a strong short perspective paper. Its most valuable feature is that it does not present graphene as uniformly superior: it explicitly identifies radiation-efficiency limitations and frames antenna design as an application-dependent tradeoff. The Kubo/Drude model and parameter sweeps give the discussion technical substance, while the SDM and WNoC sections broaden the research agenda beyond conventional nanosensor examples. The principal limitations are the absence of measurement, incomplete simulation detail, and a largely qualitative treatment of the two proposed systems. Those limitations are acceptable for a short review/position paper if the scope is stated more explicitly and several assumptions are clarified.

## Strengths

- The paper gives a physically motivated conductivity model and explains the roles of chemical potential and relaxation time.
- It quantifies the core graphene tradeoff rather than claiming miniaturization without acknowledging loss.
- The dipole studies separate the effects of length, chemical potential, and relaxation time.
- It identifies practical source and impedance-matching issues, including photomixers, photoconductive sources, and HEMT-based concepts.
- It considers graphene as both a radiator and an auxiliary tunable element, which makes the review more balanced.
- The SDM and WNoC comparison links antenna properties to node area, range, and data-rate requirements.
- The conclusion correctly argues that the “best” stack depends on whether the application prioritizes size, tuning, or efficiency.

## Major comments

### 1. Clarify the paper’s original contribution versus its review content

The manuscript combines literature review, simulations apparently performed for this paper, and results summarized from earlier work. The boundary among these elements should be explicit. Each figure should state whether it is newly generated, reproduced, or adapted, and the methods for new simulations should be summarized sufficiently for reproduction.

### 2. Provide essential simulation and normalization details

The CST examples identify geometry, substrate permittivity, chemical potential, and relaxation time, but omit port/source definition, graphene boundary implementation, mesh/convergence settings, substrate thickness, domain boundaries, and the exact definitions of gain and efficiency. The use of normalized SPP propagation length as an efficiency-related stack metric should not be conflated with full antenna radiation efficiency. These details would make the quantitative tradeoffs more reliable.

### 3. Discuss the feasibility and cost of electrical tuning more fully

Higher chemical potential materially improves efficiency and shifts resonance, but the required gate stack, bias voltage, contacts, dielectric breakdown limit, and tuning energy are absent. In area-constrained systems, the control circuitry and bias network may consume more area and energy than the graphene radiator. This overhead is central to the application thesis and should be included.

### 4. Strengthen the system-level analysis of SDM and WNoC

The SDM and WNoC sections identify plausible constraints but remain conceptual. A simple link budget or scaling example would substantially improve the argument. For WNoC, the paper should connect 10–100 Gbps targets to bandwidth, transmit power, receiver sensitivity, package loss, interference, and antenna count. For SDMs, it should discuss coupling to the host metamaterial, near-field operation, addressing density, and whether communication waves disturb the electromagnetic function being programmed.

### 5. Address fabrication variability and environmental sensitivity

The assumed relaxation times and chemical potentials strongly control performance. The manuscript acknowledges graphene quality but should go further by considering spatial nonuniformity, contact resistance, wrinkles/grain boundaries, substrate phonons, multilayer variation, temperature, and process tolerances. A sensitivity range would help readers understand whether the proposed application tradeoffs survive realistic fabrication variation.

### 6. Better qualify the antenna-source co-design discussion

The source section is valuable, but a direct comparison is difficult because photoconductive and transistor sources have different excitation and efficiency definitions. A common end-to-end metric—radiated energy per bit, available power delivered to the antenna, or link efficiency—would prevent source impedance matching from being mistaken for total system efficiency.

## Minor comments

- State explicitly when the intraband-only conductivity approximation is expected to remain valid.
- Define whether quoted gains are realized gains and whether efficiencies include mismatch.
- Add citations or derivation notes for the broad ranges in the application-comparison table.
- Harmonize node-area units and explain whether the ranges refer to a controller, antenna, complete node, or available footprint.
- The phrase “metals act as lossy non-plasmonic conductors” should be bounded to the relevant frequency/material regime.
- A final design-selection table mapping application priorities to recommended graphene stacks would sharpen the conclusion.

## Suggested revision path

1. Label review material, prior results, and new simulations unambiguously.
2. Add compact solver and metric definitions for the quantitative examples.
3. Include tuning-circuit overhead and fabrication sensitivity in the tradeoff discussion.
4. Add one system-level calculation for each of SDM and WNoC.
5. Distinguish guided-wave propagation metrics, antenna radiation efficiency, and end-to-end link efficiency.

## Recommendation

**Accept with minor-to-moderate revisions.** The paper offers a technically grounded and appropriately cautious perspective whose main contribution is a useful application-dependent tradeoff framework. The missing experimental validation is not disqualifying for a review/position paper, but scope and methodology should be clarified.

**Reviewer confidence:** High.