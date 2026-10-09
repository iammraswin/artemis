# Comprehensive Literature Review, Problem Statement & Antenna Improvisation Blueprint

**Project Title**: Design, Comparative Benchmark, and Metamaterial Improvisation of a Graphene-Based Voltage-Reconfigurable Antenna for LEO Satellite Transceivers  
**Target Spectrum**: Ka-Band LEO Satellite Downlink ($18.5 \text{ GHz}$) & Uplink ($28.5 \text{ GHz}$)  
**Research Team**: Aswin (Lead), G, P, Fidhil, Fitha  
**Faculty Guide**: Asst. Prof. Prem  
**Date**: October 2026  

---

# 1. Executive Summary

This document presents a rigorous academic literature review of five recently published IEEE papers spanning additively manufactured antennas, flexible harsh-environment RF materials, graphene-based reconfigurable antennas, and satellite arrays. Based on a comparative research gap analysis, **Paper 3 (Omsai et al., IEEE MAPCON 2025)** is selected as the **Base Paper**. A formal **Problem Statement** is articulated, followed by a concrete **Improvisation Blueprint** that upgrades the base design from a rigid, linear-polarized sub-THz on-chip patch to an ultra-lightweight, flexible, dual-band ($18.5 / 28.5 \text{ GHz}$), circularly polarized (RHCP) antenna backed by an Aluminium Artificial Magnetic Conductor (AMC) metasurface reflector for Low Earth Orbit (LEO) satellite communications.

---

# 2. Detailed Literature Review of the 5 Selected Papers

### Paper 1: Al Jamal et al. (IEEE Transactions on Antennas and Propagation, Vol. 74, No. 5, May 2026)
* **Full Citation**: H. Al Jamal, T. W. Callis, A. Eid, K. Hu, G. Soto-Valle, M. Joshi, J. G. D. Hester, and M. M. Tentzeris, *"Additively Manufactured FHE-Enabled Antennas and Reconfigurable/Phased Antenna Arrays for Communications, Sensing, and Energy Harvesting,"* IEEE Trans. Antennas Propag., vol. 74, no. 5, pp. 3881–3896, May 2026.
* **Scope & Methodology**: A comprehensive review from Georgia Tech detailing a decade of progress in Additive Manufacturing (AM) and Flexible Hybrid Electronics (FHE) for RF systems operating from MHz to sub-THz. Examines printed dielectrics (SU-8, PVPh, NinjaFlex, Polypropylene, Kapton), conductive nanoparticle inks, and 4D origami-inspired morphing antennas.
* **Key Findings & Merits**:
  * Demonstrated that flexible low-loss dielectrics such as Polypropylene ($\tan\delta = 0.001$) and Polyimide/Kapton ($\varepsilon_r = 3.5, \tan\delta = 0.002$) sustain low insertion losses ($<0.1\text{ dB/mm}$) at mmWave frequencies up to $40\text{ GHz}$.
  * Showcased dual-band ($28/38\text{ GHz}$) printed patch arrays and origami eggbox structures achieving $360^\circ$ spatial beam control and dynamic stopband tuning.
* **Critical Research Gaps / Limitations**:
  * Relies heavily on mechanical folding and microfluidic actuation for reconfiguration, which introduces mechanical fatigue, slow response times (seconds to minutes), and moving components that are prone to mechanical failure and stiction under space vacuum and thermal cycling.

---

### Paper 2: Anilkumar et al. (IEEE Access, Vol. 14, pp. 36126–36157, March 2026)
* **Full Citation**: A. T. Anilkumar, Z. Hassan, S. Shila, R. E. Zannat, and P. Sekhar, *"Flexible Antennas for 6G Communication and Harsh Environments: Design, Materials, Fabrication, Testing, and AI/ML Integration,"* IEEE Access, vol. 14, pp. 36126–36157, Feb. 2026.
* **Scope & Methodology**: Investigates flexible antennas subjected to severe operational environments, including thermal cycling, repeated mechanical deformation, and chemical exposure. Evaluates substrate platforms (Polyimide, PDMS, LCP, PET) and conductive materials (copper, silver nanoparticle inks, carbon nanotubes, liquid metals, graphene films).
* **Key Findings & Merits**:
  * Establishes Kapton Polyimide (PI) as the premier substrate for extreme temperature resilience, demonstrating thermal stability from $-270^\circ\text{C}$ up to $+400^\circ\text{C}$ with a low loss tangent ($\tan\delta = 0.002–0.005$).
  * Demonstrates that graphene films provide negative thermal expansion coefficients (near-zero CTE), preventing microcracking and delamination under the violent thermal swings experienced by space payloads ($-270^\circ\text{C} \leftrightarrow +120^\circ\text{C}$).
* **Critical Research Gaps / Limitations**:
  * Highlights that purely carbon/graphene conductors exhibit lower intrinsic electrical conductivity than bulk copper, which can degrade radiation efficiency unless compensated by hybrid metallization or high-impedance metasurface ground reflectors.

---

### Paper 3: Omsai et al. (IEEE MAPCON, pp. 1–4, 2025) — ⭐ *BASE PAPER*
* **Full Citation**: P. Omsai, N. Bhavesh, M. Praveen, G. Srinivas, B. R. S. Reddy, and R. Deshpande, *"Graphene-Based Reconfigurable On-Chip Antenna For 6G/Satellite IoT,"* in Proc. IEEE Microwaves, Antennas, and Propagation Conference (MAPCON), 2025, pp. 1–4.
* **Scope & Methodology**: Proposes a coplanar waveguide (CPW)-fed on-chip patch antenna using a multilayer graphene radiating patch ($t = 0.0034 \ \mu\text{m}$) on a high-resistivity silicon substrate ($\varepsilon_r = 11.9, h = 0.2\text{ mm}$) for sub-THz satellite IoT (224–280 GHz). Employs the Kubo formula to model voltage-dependent surface conductivity across three states ($2\times 10^4, 2\times 10^5, 2\times 10^6\text{ S/m}$).
* **Key Findings & Merits**:
  * Achieves dynamic frequency switching across three separate sub-THz bands: $244–250\text{ GHz}$, $256–266\text{ GHz}$, and $276–280\text{ GHz}$ with reflection coefficient dips of $-30.7\text{ dB}$, $-38.3\text{ dB}$, and $-45.1\text{ dB}$.
  * Demonstrates that electrostatic gating of graphene provides near-instantaneous, solid-state frequency reconfigurability without moving parts or bulky PIN diode biasing networks.
* **Critical Research Gaps / Limitations**:
  1. **Rigid, High-Loss Substrate**: High-permittivity Silicon ($\varepsilon_r = 11.9$) generates strong substrate surface wave modes and dielectric absorption, and cannot conform to flexible satellite panels.
  2. **Fixed Linear Polarization Only**: The antenna is strictly linearly polarized. In real-world satellite links, satellite tumbling, orbital attitude variations, and ionospheric Faraday rotation cause polarization mismatch, leading to catastrophic signal drops (up to $-30\text{ dB}$).
  3. **Absence of Metamaterial Gain Backing**: The design uses a conventional ground plane, limiting gain and aperture efficiency in low-conductivity graphene states.
  4. **Sub-THz Atmospheric Loss**: Sub-THz frequencies suffer severe free-space and atmospheric path loss, making them less suitable for long-range orbital ground links than standard Ka-band transceivers.

---

### Paper 4: Moon et al. (IEEE Access, Vol. 14, pp. 11476–11487, January 2026)
* **Full Citation**: S.-M. Moon, S.-S. Han, D.-P. Chang, and H. L. Lee, *"High-Gain Circularly Polarized Active Integrated Antenna Array for LEO Inter-Satellite Link Applications,"* IEEE Access, vol. 14, pp. 11476–11487, Jan. 2026.
* **Scope & Methodology**: Implements a high-gain, circularly polarized (CP) active integrated array for LEO inter-satellite links (ISLs) at Ka-band ($26.75–27.5\text{ GHz}$). Utilizes a $4 \times 4$ sequentially rotated patch array integrated with an air-gapped stacked parasitic layer featuring cross-shaped and frame-type parasitic elements.
* **Key Findings & Merits**:
  * Demonstrates that cross-shaped parasitic elements optimize near-field electromagnetic coupling, suppress sidelobes to $-15.2\text{ dB}$, and achieve an exceptional axial ratio ($\text{AR} < 1.15\text{ dB}$) with high realized gain ($17.5\text{ dBic}$).
  * Validates the operational necessity of Circular Polarization (Left-Hand / Right-Hand CP) to maintain continuous orbital communication during satellite attitude variation.
* **Critical Research Gaps / Limitations**:
  * Requires a complex, heavy 10-layer rigid PCB stack (alternating TLY-5, RO4450F, and RO4350B) with through-vias and 4 active CMOS beamforming ICs (BFICs), adding considerable mass, DC power consumption, and launch cost.
  * The operating frequency is completely fixed; it lacks dynamic frequency reconfigurability between Downlink and Uplink bands.

---

### Paper 5: Patel et al. (IEEE ATC, pp. 135–139, October 2024)
* **Full Citation**: S. K. Patel, D. Agravat, T. D. Nguyen, T. T. K. Nguyen, and T. K. Nguyen, *"Reconfigurable and Multiband Graphene THz Antenna Design Optimized using Machine Learning,"* in Proc. IEEE International Conference on Advanced Technologies for Communications (ATC), 2024, pp. 135–139.
* **Scope & Methodology**: Designs a multiband split-ring resonator (SRR) MIMO antenna incorporating a graphene tuning strip on a $\text{SiO}_2$ substrate with a gold ground plane, operating at $7.64$, $9.57$, and $10.90\text{ THz}$. Evaluates surface conductivity using both intraband and interband Kubo formulations and utilizes regression-based machine learning for parameter optimization ($R^2 = 0.9966$).
* **Key Findings & Merits**:
  * Proves that integrating a graphene tuning element directly into a resonant slot significantly improves impedance matching ($S_{11} = -29.21\text{ dB}$) with high signal confinement.
  * Highlights that while graphene introduces a minor resistive trade-off ($\sim 1.89\text{ dB}$ gain reduction compared to pure gold), its voltage agility provides superior operational flexibility.
* **Critical Research Gaps / Limitations**:
  * Operates at deep THz frequencies ($>7\text{ THz}$), which are impractical for long-range space links. Lacks circular polarization, uses expensive gold metallization, and lacks harsh-environment qualification.

---

# 3. Comprehensive Comparative Literature Matrix

| Performance Metric / Attribute | Paper 1 (Al Jamal et al., 2026) | Paper 2 (Anilkumar et al., 2026) | Paper 3 (Omsai et al., 2025) [BASE] | Paper 4 (Moon et al., 2026) | Paper 5 (Patel et al., 2024) | **Our Proposed Antenna (Improvised)** |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Operating Frequency** | mmWave (28 / 38 GHz) | mmWave / 6G | Sub-THz (244–280 GHz) | Ka-Band (26.75–27.5 GHz) | Deep THz (7.6–10.9 THz) | **Dual-Band Ka (18.5 & 28.5 GHz)** |
| **Target Application** | 5G Wearables / IoT | 6G Harsh Environments | **Satellite IoT / 6G** | **LEO Satellite ISL** | 6G Nano-sensors | **LEO Satellite Transceivers** |
| **Substrate Platform** | Flexible PP / Elastomer | Flexible Kapton / LCP | **Rigid Silicon ($\varepsilon_r=11.9$)** | Rigid 10-layer PCB Stack | Rigid $\text{SiO}_2$ Glass | **Flexible Kapton ($\varepsilon_r=3.5, \tan\delta=0.002$)** |
| **Conductive Material** | Inkjet Silver Inks | Graphene / Nanocarbon | **Multilayer Graphene (GAF)** | Copper / Plated Gold | Gold + Graphene Strip | **Hybrid Multilayer Graphene + Aluminium** |
| **Reconfiguration Mechanism** | Mechanical Folding (Origami) | Strain / Material tuning | **Electrostatic Gating ($\mu_c$)** | Static / Phase shifters | Electrostatic Gating ($\mu_c$) | **Electrostatic Gating (Kubo $\mu_c = 0.2 \leftrightarrow 0.8\text{ eV}$)** |
| **Polarization Agility** | Linear / Elliptical | Linear | **Linear Only (Zero CP)** | **Circular (LHCP, AR < 1.15 dB)** | Linear Only | **Agile: Linear (LP) $\leftrightarrow$ Circular (RHCP)** |
| **Gain Boosting Mechanism** | Passive Reflector | None | None | Air-gapped Parasitic Layers | Split-Ring Metamaterial | **Aluminium AMC Metasurface Reflector** |
| **Payload Mass Profile** | Moderate | Lightweight | Heavy (Silicon bulk) | Very Heavy (10-layer + BFIC) | Micro-scale | **Ultra-Lightweight ($>75\%$ savings vs Cu)** |
| **Thermal Vacuum Survivability**| Moderate (Elastomers degrade)| High (Kapton validated) | Moderate (Silicon brittle) | Moderate (Multi-PCB fatigue) | Unaddressed | **High ($-270^\circ\text{C} \text{ to } +120^\circ\text{C}$, Zero Outgassing)** |

---

# 4. Base Paper Selection & Justification

### Selected Base Paper:
> **Paper 3: P. Omsai et al., *"Graphene-Based Reconfigurable On-Chip Antenna For 6G/Satellite IoT"*, IEEE MAPCON 2025.**

### Justification for Selection:
1. **Target Mission Alignment**: Paper 3 is specifically formulated for **Satellite IoT**, providing a directly relevant conceptual baseline.
2. **Analytical Foundation**: It rigorously validates the Kubo intraband conductivity formula for solid-state voltage tuning, providing a mathematically verified model for electrostatic gating without moving parts.
3. **Explicit, High-Impact Research Gaps**: Paper 3’s reliance on rigid, high-loss silicon, lack of circular polarization, absence of gain enhancement, and sub-THz propagation limitations provide an ideal platform for significant, publishable scientific improvisations.

---

# 5. Formal Problem Statement

> *"Recent research in graphene-based reconfigurable antennas (Omsai et al., 2025) has demonstrated the efficacy of voltage-controlled frequency tuning using the Kubo conductivity model for satellite IoT communication. However, existing implementations exhibit critical deficiencies:
> 
> 1. **Substrate Losses and Mechanical Rigidity**: Designing radiators on high-permittivity, rigid silicon ($\varepsilon_r = 11.9$) traps surface wave modes, causes severe dielectric dissipation, and prevents conformal integration onto lightweight deployable satellite panels.
> 2. **Vulnerability to Orbital Polarization Misalignment**: Monolithic linear-polarized antennas experience severe cross-polarization fading (exceeding $-30\text{ dB}$) due to satellite attitude tumbling and ionospheric Faraday rotation in Low Earth Orbit (LEO).
> 3. **Lack of High-Gain Metamaterial Backing**: Monolithic graphene radiators exhibit finite microwave surface resistance ($R_s \approx 21\,\Omega/\text{sq}$), resulting in moderate gain and efficiency that are inadequate for closing long-distance satellite link budgets without resorting to heavy, power-hungry multi-layer active beamformer arrays (Moon et al., 2026).
> 
> Therefore, a critical engineering need exists for an **ultra-lightweight, flexible, voltage-reconfigurable antenna** that transitions graphene reconfigurability to space-grade **Kapton Polyimide**, introduces **dual-band Downlink/Uplink operation ($18.5 / 28.5 \text{ GHz}$) with Circular Polarization (RHCP)**, and incorporates an **Aluminium Artificial Magnetic Conductor (AMC) metasurface reflector** to achieve high realized gain ($>7.5\text{ dBi}$) with zero vacuum outgassing and $>75\%$ payload mass reduction."*

---

# 6. The Improvisation Blueprint (How We Improve on Paper 3)

By synthesizing insights from **Paper 1 (Al Jamal et al.)**, **Paper 2 (Anilkumar et al.)**, and **Paper 4 (Moon et al.)**, we implement four major scientific improvisations over the base design of **Paper 3 (Omsai et al.)**:

```
      [ BASE PAPER: Paper 3 (Omsai et al., IEEE MAPCON 2025) ]
      - Substrate: Rigid Silicon (εr = 11.9)
      - Frequency: Sub-THz (244 - 280 GHz)
      - Radiator: Plain Solid Graphene Patch
      - Polarization: Fixed Linear Only
      - Ground: Plain PEC / No Gain Enhancement
                         │
                         │   FOUR SCIENTIFIC IMPROVISATIONS
                         ▼
      ┌───────────────────────────────────────────────────────────────────┐
      │ 1. Substrate Transformation (from Paper 2):                       │
      │    Silicon ──> Flexible Space-Grade Kapton (εr = 3.5, tanδ = 0.002)│
      │    Achieves thermal stability (-270°C to +120°C) & zero outgassing│
      ├───────────────────────────────────────────────────────────────────┤
      │ 2. Spectrum Realignment (from Paper 4):                           │
      │    Sub-THz ──> Designated Ka-Band LEO Space Spectrum              │
      │    Downlink (18.5 GHz) and Uplink (28.5 GHz)                      │
      ├───────────────────────────────────────────────────────────────────┤
      │ 3. Polarization Agility via Cross-Slot Perturbation (Paper 4 & 5):│
      │    Solid Patch ──> Cross-Slot (X-Slot) Loaded with Graphene Bridge│
      │    Switches: Linear (LP) ──> Right-Hand Circular Polarization (RHCP)│
      │    Axial Ratio < 3 dB: Eliminates satellite tumbling signal drops │
      ├───────────────────────────────────────────────────────────────────┤
      │ 4. Lightweight Metasurface Gain Backing (from Paper 1 & 4):       │
      │    Flat Ground ──> Aluminium AMC Metasurface Reflector Layer      │
      │    Reflects back-radiation in-phase: Boosts Gain to >7.5 dBi      │
      │    Aluminium (2700 kg/m³) provides >70% weight savings vs Copper  │
      └───────────────────────────────────────────────────────────────────┘
                         │
                         ▼
      [ PROPOSED NOVEL SATELLITE ANTENNA (Our Improvised Work) ]
      - Dual-Band Agility: 18.5 GHz (Downlink) <──> 28.5 GHz (Uplink)
      - Polarization Agility: Linear (LP) <──> Circular (RHCP)
      - High Realized Gain: >7.5 dBi (vs ~3.8 dBi unbacked graphene)
      - Mass Reduction: >75% lighter than conventional satellite arrays
      - Space Survivability: NASA/ESA compliant vacuum & thermal stability
```

---

# 7. Deliverable CST Verification Targets

| Parameter / Milestone | Base Paper (Omsai 2025) | Our Improvised Antenna Target | Validation Tool |
| :--- | :--- | :--- | :--- |
| **Operating Bands** | $244–280\text{ GHz}$ (Sub-THz) | **$18.5\text{ GHz}$ (Downlink) & $28.5\text{ GHz}$ (Uplink)** | CST Time-Domain Solver |
| **Return Loss ($S_{11}$)** | $<-30\text{ dB}$ | **$<-20\text{ dB}$ across both operating states** | CST S-Parameter Analysis |
| **Polarization Purity** | Linear Only | **RHCP with Axial Ratio (AR) $< 3.0\text{ dB}$** | CST Farfield Polar Cuts |
| **Realized Gain** | $\sim 8\text{ dBi}$ (at $280\text{ GHz}$) | **$> 7.5\text{ dBi}$ at Ka-band ($28.5\text{ GHz}$)** | CST 3D Farfield Monitor |
| **Substrate Flexibility** | Rigid (Brittle Silicon) | **Conformal bending down to $R = 10\text{ mm}$** | CST Bending Simulation |
| **Antenna Assembly Mass** | Heavy on-chip silicon | **$< 0.25\text{ grams}$ per element ($>75\%$ savings)** | MATLAB Mass Budget Model |
