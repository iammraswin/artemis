# Research Roadmap: Nanoparticle (Graphene)-Based Reconfigurable Antennas
## Space, 6G & Wearable Applications — Comparative Study with Copper & Aluminium Metamaterials

**Team**: Aswin (Lead), G, P, Fidhil, Fitha (Collaborative - All Members Involved Across All Tasks)  
**Guide**: Asst. Prof. Prem  
**Date**: August 2026

---

# 1. Project Overview

### Problem Statement
Conventional metallic antennas (copper and aluminium) face rigid physical limitations in next-generation wireless systems:
1. **Lack of Dynamic Reconfigurability**: Metallic antennas rely on external RF switches (PIN diodes, varactors, MEMS), which introduce insertion losses, discrete tuning states, mechanical failure points, and parasitic capacitance at high frequencies.
2. **Mass and Rigidity Limitations**: High mass density in copper ($8,960 \text{ kg/m}^3$) imposes severe weight penalties on space payloads, while rigid metallic structures cannot conform to human skin or flexible e-textiles.
3. **High High-Frequency Losses**: Conduction losses and skin-depth limitations severely degrade performance at sub-THz/6G frequencies.

**Graphene nanoparticle and metasurface-based antennas** offer continuous voltage-controlled surface conductivity, sub-wavelength surface plasmon polariton (SPP) wave compression, extreme mechanical flexibility, and ultra-lightweight profiles to overcome these limitations.

### 5 Core Research Objectives
1. **Comparative Material Characterization**: Systematically quantify the electromagnetic, thermal, and mechanical properties of Graphene, Copper, and Aluminium across microwave, mmWave, and sub-THz frequencies.
2. **Kubo-Based Surface Conductivity Modeling**: Implement and validate the Kubo formula in numerical simulators to model voltage-controlled dynamic surface conductivity ($\sigma_s$) and surface impedance ($Z_s$).
3. **Antenna Parameter Enhancement Evaluation**: Benchmark how graphene improves directivity, gain, operating bandwidth, reconfigurability speed, size miniaturization, and Specific Absorption Rate (SAR) reduction.
4. **Multi-Domain Antenna Architecture Design**: Develop and simulate optimized reconfigurable antenna structures tailored for Space Communications (Ka/V-band), 6G Communications (Sub-THz/THz), and Wearable IoT/Health Monitoring (Sub-6 GHz).
5. **Unified Comparative Benchmarking**: Synthesize a comprehensive performance matrix comparing single/multilayer graphene against copper baselines and aluminium metasurface-backed designs for peer-reviewed journal publication.

---

# 2. Material Properties Study

### 2.1 Fundamental Material Properties Comparison

| Property | Graphene (Monolayer / Multilayer) | Copper (Conventional) | Aluminium (Meta / Conventional) |
| :--- | :--- | :--- | :--- |
| **Electrical Conductivity ($\sigma$)** | Tunable via Kubo formula; $\sim 10^6 \text{ S/m}$ (multilayer/GAF) | $5.96 \times 10^7 \text{ S/m}$ | $3.50 \times 10^7 \text{ S/m}$ |
| **Sheet Resistance ($R_s$)** | $30 - 1000 \ \Omega/\text{sq}$ (monolayer/doped) | $\sim 0.5 \text{ m}\Omega/\text{sq}$ ($35 \ \mu\text{m}$ foil) | $\sim 0.8 \text{ m}\Omega/\text{sq}$ ($35 \ \mu\text{m}$ foil) |
| **Conductivity Tunability** | **Yes** (Continuous via electrostatic gate voltage / chemical potential) | **No** (Static) | **No** (Static) |
| **Mass Density ($\rho$)** | $2,267 \text{ kg/m}^3$ (Monolayer: $0.77 \text{ mg/m}^2$) | $8,960 \text{ kg/m}^3$ | $2,700 \text{ kg/m}^3$ |
| **Thermal Conductivity ($k$)** | $3,000 - 5,300 \text{ W/m}\cdot\text{K}$ (in-plane) | $\sim 400 \text{ W/m}\cdot\text{K}$ | $\sim 237 \text{ W/m}\cdot\text{K}$ |
| **Young's Modulus ($E$)** | $\sim 1.0 \text{ TPa}$ ($1,000 \text{ GPa}$) | $\sim 110 - 128 \text{ GPa}$ | $\sim 69 \text{ GPa}$ |
| **Flexibility / Mechanical Strain** | Extreme ($>20-25\%$ strain tolerance, skin-conformal) | Rigid (fails under cyclic bending) | Semi-rigid (limited flexibility) |
| **Oxidation / Environmental** | Highly inert (no oxidation at room temp) | Prone to oxidation ($\text{CuO}/\text{Cu}_2\text{O}$) | Forms self-passivating $\text{Al}_2\text{O}_3$ layer ($2-4 \text{ nm}$) |
| **Biocompatibility** | Biocompatible (non-toxic for skin contact) | Toxic on prolonged skin contact | Safe when passivated by oxide |
| **Optical Transparency** | $\sim 97.7\%$ per monolayer | Opaque | Opaque |
| **Technology Readiness Level** | TRL 3–5 (Emerging) | TRL 9 (Mature) | TRL 9 (Mature) |

---

### 2.2 Skin Depth ($\delta$) & Electromagnetic Behavior

The classical skin depth is calculated as $\delta = \sqrt{\frac{2}{\omega \mu \sigma}}$. 

For **Graphene**, because it is an atomically thin 2D material ($\approx 0.34 \text{ nm}$ per layer), classical bulk skin depth does not apply. Graphene is instead characterized by its **surface impedance** $Z_s = \frac{1}{\sigma_s}$, acting as an infinitesimally thin conductive boundary sheet.

| Frequency | Copper Skin Depth ($\delta_{\text{Cu}}$) | Aluminium Skin Depth ($\delta_{\text{Al}}$) | Graphene Interaction Mechanism |
| :--- | :--- | :--- | :--- |
| **2.4 GHz (Sub-6)** | $1.33 \ \mu\text{m}$ | $1.73 \ \mu\text{m}$ | Surface impedance governed by intraband conductivity |
| **28 GHz (5G mmWave)** | $0.39 \ \mu\text{m}$ | $0.51 \ \mu\text{m}$ | Intraband conductivity dominates; low surface reactance |
| **60 GHz (WiGig)** | $0.27 \ \mu\text{m}$ | $0.35 \ \mu\text{m}$ | Transition regime; gate-tunable surface resistance |
| **100 GHz (Sub-THz)** | $0.21 \ \mu\text{m}$ | $0.27 \ \mu\text{m}$ | Surface Plasmon Polariton (SPP) wave excitation begins |
| **300 GHz (6G Band)** | $0.12 \ \mu\text{m}$ | $0.16 \ \mu\text{m}$ | Strong SPP confinement; wavelength compression ($\lambda_{\text{SPP}} \ll \lambda_0$) |
| **1.0 THz (THz Band)** | $0.066 \ \mu\text{m}$ ($66 \text{ nm}$) | $0.086 \ \mu\text{m}$ ($86 \text{ nm}$) | Optimal regime for graphene plasmonic nano-antennas |

---

### 2.3 Sheet Resistance Breakdown

* **Pristine Monolayer Graphene**: $500 - 6,000 \ \Omega/\text{sq}$ (High resistance at microwave frequencies)
* **Doped Monolayer Graphene ($\mu_c = 0.5 - 1.0 \text{ eV}$)**: $30 - 500 \ \Omega/\text{sq}$
* **Multilayer Graphene / GAF (Graphene Assembled Film)**: $0.028 - 10 \ \Omega/\text{sq}$ (Approach metallic conductivity for microwave antennas)
* **Laser-Induced Graphene (LIG)**: $5 - 50 \ \Omega/\text{sq}$ (Ideal for low-cost flexible wearable arrays)
* **Copper Foil ($35 \ \mu\text{m}$ PCB)**: $\sim 0.5 \text{ m}\Omega/\text{sq}$
* **Aluminium Foil ($35 \ \mu\text{m}$)**: $\sim 0.8 \text{ m}\Omega/\text{sq}$

---

### 2.4 Graphene Surface Conductivity — The Kubo Formula

Graphene’s complex surface conductivity $\sigma_s(\omega, \mu_c, \tau, T) = \sigma_{\text{intra}} + \sigma_{\text{inter}}$ is computed as:

$$\sigma_{\text{intra}} = \frac{-j e^2 k_B T}{\pi \hbar^2 (\omega - j 2 \Gamma)} \left[ \frac{\mu_c}{k_B T} + 2 \ln \left( e^{-\frac{\mu_c}{k_B T}} + 1 \right) \right]$$

$$\sigma_{\text{inter}} = \frac{-j e^2}{4 \pi \hbar} \ln \left[ \frac{2 |\mu_c| - (\omega - j 2 \Gamma)\hbar}{2 |\mu_c| + (\omega - j 2 \Gamma)\hbar} \right]$$

Where:
* $\mu_c$: Chemical potential / Fermi level ($0.0 \text{ eV}$ to $1.0 \text{ eV}$, controlled by DC electrostatic gate bias $V_{\text{DC}}$)
* $\tau$: Carrier relaxation time ($0.1 - 1.0 \text{ ps}$), $\Gamma = \frac{1}{2\tau}$ (scattering rate)
* $T$: Temperature ($300 \text{ K}$)
* $e, \hbar, k_B$: Elementary charge, reduced Planck constant, Boltzmann constant

**Key Operational Principle**:
* **Microwave/mmWave Range**: Intraband scattering ($\sigma_{\text{intra}}$) dominates, yielding Drude-like metallic behavior. Increasing $\mu_c$ lowers surface impedance ($Z_s$), improving antenna radiation efficiency.
* **THz Range**: SPP wave propagation occurs when $\text{Im}(\sigma_s) > 0$, enabling sub-wavelength antenna miniaturization.

---

# 3. Antenna Parameter Enhancement with Graphene

| Antenna Parameter | Graphene Contribution | Copper Baseline | Aluminium Metamaterial Contribution |
| :--- | :--- | :--- | :--- |
| **Directivity** | Dynamic beam scanning via gate-voltage tunable phase gradients and leaky-wave structures | Fixed beam pattern; requires mechanical rotators | High fixed directivity via metasurface lens superstrates ($+3 \text{ to } +10 \text{ dBi}$) |
| **Realized Gain** | High at THz; moderate at microwave (enhanced using multilayer GAF or hybrid metal-graphene) | Highest at microwave/RF due to low metal loss | High gain achieved via low-loss metasurface focusing |
| **Bandwidth** | Ultra-wide operational frequency tuning by sweeping $\mu_c$ across bands | Fixed fractional bandwidth ($\sim 5-15\%$) | Expanded bandwidth via metamaterial reactive loading |
| **Reconfigurability** | **Continuous**, ps-speed, voltage-controlled; no lumped RF switches needed | Requires lossy PIN diodes, varactors, or MEMS | Fixed metasurface geometry once fabricated |
| **Miniaturization** | **$10\times - 100\times$ size reduction** at THz via Surface Plasmon Polariton (SPP) compression | Constrained by physical free-space wavelength ($\lambda_0/2$) | Compact dimensions achieved through high-index metamaterials |
| **SAR Reduction** | Substantial SAR reduction when paired with Artificial Magnetic Conductor (AMC) ground planes | High back-radiation toward human tissue without heavy shielding | Effective SAR reduction via EBG surface wave suppression |

---

# 4. Application Domains & Design Requirements

### 4.1 Space Communications (Ka/V-Band)
* **Mass Payload Reduction**: Replacing copper patch arrays with multilayer graphene reduces antenna mass by $>70\%$, directly reducing satellite launch costs ($/\text{kg}$).
* **Environmental Stability**: Carbon lattice exhibits superior atomic oxygen (ATOX) resistance, thermal stability across $-270^\circ\text{C}$ to $+120^\circ\text{C}$ in LEO, and high proton/electron radiation tolerance.
* **Multi-Mission Agility**: A single voltage-tunable graphene reflectarray can dynamically switch between Ka-band ($26.5-40 \text{ GHz}$) and V-band ($40-75 \text{ GHz}$) links.

### 4.2 6G Wireless Communications (Sub-THz / THz)
* **Sub-THz Plasmonics**: Operates in the $0.1 - 1.0 \text{ THz}$ spectrum where copper suffers extreme skin-effect losses.
* **Massive MIMO & RIS**: Enables thousands of independently tunable sub-wavelength elements on a single chip to construct dynamic Reconfigurable Intelligent Surfaces (RIS).
* **Ultrafast Beam Steering**: Adjusting $\mu_c$ across array elements provides full-space electronic beamforming without phase shifters.

### 4.3 Wearable IoT & Biomedical Communications (Sub-6 GHz)
* **Conformality & Stretchability**: Graphene on PET, Kapton, or e-textiles withstands cyclic mechanical bending without fracturing.
* **Biocompatibility & Washability**: Non-allergenic contact with skin; withstands humidity and sweat.
* **Low SAR Compliance**: Integration with flexible EBG/AMC backing suppresses back-radiation into body tissue, keeping SAR well below FCC limits ($<1.6 \text{ W/kg}$).

---

# 5. 18-Week Joint Team Timeline

All 5 team members (**Aswin, G, P, Fidhil, Fitha**) will collaboratively participate in every phase of the project:

```
Weeks  1-4  : [Phase 1: Literature Survey, Kubo Code Setup & Parameter Formulation]
Weeks  5-8  : [Phase 2: Baseline Modeling (Cu/Al) & Graphene CST/HFSS Integration]
Weeks  9-14 : [Phase 3: Multi-Domain Antenna Design & Comparative Benchmarking]
Weeks 15-18 : [Phase 4: Synthesis, Validation, Documentation & Manuscript Writing]
```

* **Phase 1 (Weeks 1–4)**: Joint review of literature, formulation of material parameters, and setting up the MATLAB Kubo solver script.
* **Phase 2 (Weeks 5–8)**: Building baseline copper/aluminium simulation models in CST/HFSS and integrating graphene surface impedance boundary conditions.
* **Phase 3 (Weeks 9–14)**: Co-designing reconfigurable graphene antennas for space, 6G, and wearable domains; conducting parametric sweeps ($\mu_c$, layers, substrates).
* **Phase 4 (Weeks 15–18)**: Data synthesis, cross-verification across CST and HFSS, drafting figures, and co-authoring the final paper with Asst. Prof. Prem.

---

# 6. Literature Survey Strategy

### 6.1 Target Databases
* **IEEE Xplore** (*IEEE TAP, IEEE AWPL, IEEE Access, IEEE MTT-S*)
* **Elsevier / ScienceDirect** (*Nano Communication Networks, Carbon, Composites Part B*)
* **SpringerLink / Nature** (*Scientific Reports, Wireless Personal Communications*)
* **MDPI** (*Nanomaterials, Sensors, Electronics*)
* **ACS Publications** (*ACS Nano, ACS Photonics*)

### 6.2 Key Boolean Search Queries
* `"graphene antenna" AND "reconfigurable" AND ("space" OR "satellite")`
* `"graphene surface conductivity" AND "Kubo formula" AND "CST Microwave Studio"`
* `"graphene MIMO antenna" AND "sub-6 GHz" AND "wearable" AND "SAR"`
* `"graphene plasmonic nanoantenna" AND "6G" AND "THz"`
* `"metamaterial antenna" AND "aluminium" AND "copper comparison"`

### 6.3 Target Journals & Conferences
* **Primary Journals**: *IEEE Transactions on Antennas and Propagation*, *IEEE Antennas and Wireless Propagation Letters*, *ACS Applied Electronic Materials*.
* **Conferences**: *IEEE AP-S/URSI International Symposium*, *European Conference on Antennas and Propagation (EuCAP)*.

---

# 7. Simulation Methodology

### 7.1 Software Tools
* **MATLAB**: Used to write the script for computing the complex surface conductivity $\sigma_s(\omega, \mu_c)$ and surface impedance $Z_s(\omega, \mu_c)$ using the Kubo formula.
* **CST Microwave Studio**: Primary full-wave time-domain solver. Graphene is implemented using an **Ohmic Sheet** or **Tabulated Surface Impedance Boundary Condition** importing MATLAB $Z_s$ values.
* **ANSYS HFSS**: Frequency-domain FEM solver used to cross-validate CST simulation results using **Impedance Boundary Conditions**.
* **COMSOL Multiphysics** (Optional): Used for coupled thermal-electromagnetic analysis under high power or space temperature extremes.

### 7.2 Co-Simulation Workflow

```
[1. MATLAB Kubo Script] 
     │ (Calculates complex Z_s vs. Frequency & Chemical Potential μ_c)
     ▼
[2. Surface Impedance Import]
     │ (Imports Z_s tables into CST Microwave Studio / HFSS Boundary Conditions)
     ▼
[3. Full-Wave Antenna Simulation]
     │ (Applies boundary to Graphene Radiating Elements / Metasurfaces)
     ▼
[4. Parameter Extraction]
     │ (S-Parameters, S11, VSWR, Realized Gain, Directivity, Radiation Patterns, SAR)
     ▼
[5. Benchmark Comparison]
     └──► Compare Graphene vs. Copper Baseline vs. Aluminium Metamaterial
```

---

# 8. Deliverables & Milestones

| # | Key Project Deliverables | Target Timeline | Verification Criteria |
| :--- | :--- | :--- | :--- |
| **D1** | Comprehensive Annotated Literature Matrix | Week 4 | $50+$ peer-reviewed paper summaries indexed |
| **D2** | MATLAB Kubo Conductivity Calculation Code | Week 5 | Analytical $\sigma_s(\omega, \mu_c)$ matches published literature curves |
| **D3** | Baseline Metallic Antenna Models (Cu & Al) | Week 7 | Verified S-parameter convergence in CST & HFSS |
| **D4** | Validated Graphene Surface Impedance Models | Week 8 | Successful $Z_s$ table boundary import into full-wave solvers |
| **D5** | Space Antenna Design (Ka/V-Band Reconfigurable) | Week 11 | Beam scanning & frequency tuning demonstrated |
| **D6** | 6G Sub-THz Plasmonic Array Design | Week 12 | SPP wave compression & array gain verified |
| **D7** | Wearable Sub-6 GHz MIMO Antenna Design | Week 13 | Flexible bending stability & SAR $< 1.6 \text{ W/kg}$ verified |
| **D8** | Research Manuscript for Journal Submission | Week 18 | Fully drafted paper ready for submission under Asst. Prof. Prem |

---

# 9. Collaboration Tools & Strategy

* **Team Coordination**: Everyone participates across all steps (no isolated individual silos).
* **Document & Data Storage**: Shared cloud repository (Google Drive / OneDrive) for simulation `.cst`, `.aedt`, and `.m` files.
* **Code & Script Management**: GitHub repository for MATLAB Kubo solver scripts and parametric data post-processing.
* **Reference Management**: Shared Zotero library for collecting and formatting references in IEEE style.
* **Meeting Rhythm**:
  * **Weekly Internal Team Sync**: Review simulation progress, resolve design issues, share literature insights.
  * **Bi-Weekly Review with Asst. Prof. Prem**: Present compiled simulation results, validate technical direction, and receive feedback on paper drafts.
