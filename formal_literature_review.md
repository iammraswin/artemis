# Master Literature Review & Evolutionary Research Route
## From Base Paper (Merad et al., IEEE RAST 2026) to Project Artemis Models (Models 1 – 4)

**Project Title**: Design, Comparative Benchmark, and Metamaterial Improvisation of a Graphene-Based Voltage-Reconfigurable Antenna for Satellite Communications  
**Research Team**: Aswin (Lead), G, P, Fidhil, Fitha  
**Faculty Guide**: Asst. Prof. Prem  
**Academic Affiliation**: Department of Electronics and Communication Engineering  
**Date**: October 2026  

---

## 1. Selected Base Paper & Justification

### **Primary Base Paper**
* **Title**: *"A Comparative Simulation Study of a Reconfigurable Graphene-Based Patch Antenna for Ku-Band Space Applications"*
* **Authors**: Faiza Merad (Algerian Space Agency), Ahmed-Ali Kanoun (USTHB), Mohammed Amin Rabah (Hassiba Benbouali University)
* **Conference / Index**: **2026 11th International Conference on Recent Advances in Air and Space Technologies (RAST)**, IEEE Xplore
* **DOI**: `10.1109/RAST69551.2026.11672600` | **Date**: 2026
* **Key Specifications**:
  * **Target Application**: Small Satellites (CubeSats / NanoSats) Telemetry & Telecommand.
  * **Operating Frequency**: $11.45 \text{ GHz}$ (Ku-Band, $10 - 15 \text{ GHz}$ sweep).
  * **Core Concept**: Microstrip patch antenna comparing conventional **Copper** vs **Multilayer Graphene** ($4\text{ layers} \approx 1.36\text{ nm}$).
  * **Reconfiguration Mechanism**: Electrostatic gating controlling chemical potential $\mu_c = 0.2\text{ eV} \leftrightarrow 1.0\text{ eV}$ via Kubo model.
  * **Substrate**: FR-4 ($\varepsilon_r = 4.03, \tan\delta = 0.0027, h = 1.524\text{ mm}$).
  * **Reported Results**: Graphene achieves $S_{11} = -28.5\text{ dB}$ at $\mu_c = 1.0\text{ eV}$ (versus $-25\text{ dB}$ for copper), VSWR $< 2$, and continuous frequency shifting of $\sim 200\text{ MHz}$.

### **Why Merad et al. (2026) is the Perfect Base Paper**
1. **Direct Benchmark Foundation**: It directly compares a metallic patch against a graphene patch with identical geometry.
2. **Space Application**: It is formulated specifically for satellite links (CubeSats/NanoSats).
3. **Identical Reconfiguration Physics**: It relies on the Kubo formula where DC bias tunes $\mu_c$, which is the exact physical mechanism used in Artemis.
4. **Authentic 2026 IEEE Publication**: Represents the current 2026 state of the art in microwave graphene antenna engineering.

---

## 2. The 4 Complementary Papers (The Evolutionary Route)

To establish a clear academic route from Merad et al.'s single-band Ku-band antenna to our high-performance Ka-band, lightweight, circularly polarized, reconfigurable satellite antenna, 4 complementary peer-reviewed papers are integrated into the literature review:

```
                          EVOLUTIONARY RESEARCH ROUTE
                          
  ┌────────────────────────────────────────────────────────────────────────┐
  │ 1. BASE PAPER: Merad et al. (IEEE RAST 2026)                           │
  │ • Microstrip patch antenna for satellite communications                │
  │ • Copper vs Graphene comparative benchmark                             │
  │ • Kubo formula voltage-tuning: μ_c = 0.2 eV to 1.0 eV                  │
  │ • Frequency: 11.45 GHz (Ku-band), Substrate: FR-4                      │
  └───────────────────────────────────┬────────────────────────────────────┘
                                      │
                     RESEARCH GAP: Heavy Substrate & Metal Mass
                                      │
                                      ▼
  ┌────────────────────────────────────────────────────────────────────────┐
  │ 2. MATERIALS & SPACE QUALIFICATION: Anilkumar et al. (IEEE Access 2026)│
  │ • Flexible Kapton Polyimide substrate (NASA-grade, -270°C to +400°C)   │
  │ • Negative CTE of Graphene prevents orbital thermal cracking           │
  │ • Lightweight Aluminium metallization replacing heavy Copper           │
  └───────────────────────────────────┬────────────────────────────────────┘
                                      │
                     RESEARCH GAP: Monolithic Graphene Loss & Frequency
                                      │
                                      ▼
  ┌────────────────────────────────────────────────────────────────────────┐
  │ 3. SCALING & FABRICATION: Al Jamal et al. (IEEE TAP 2026)              │
  │ • Scaling from Ku-band (11.45 GHz) to Ka-band (28.5 GHz / 38 GHz)      │
  │ • Additive manufacturing & Flexible Hybrid Electronics (FHE)           │
  │ • Quantifies mmWave dielectric loss tangents on polyimide              │
  └───────────────────────────────────┬────────────────────────────────────┘
                                      │
                     RESEARCH GAP: Linear Polarization Fading in Orbit
                                      │
                                      ▼
  ┌────────────────────────────────────────────────────────────────────────┐
  │ 4. POLARIZATION AGILITY: Moon et al. (IEEE Access 2026)                │
  │ • LEO Satellite Inter-Satellite Links (ISL) at Ka-Band (26.75-28.5 GHz)│
  │ • Necessity of Circular Polarization (RHCP/LHCP) against Faraday tilt  │
  │ • Cross-slot & parasitic geometries for axial ratio (AR < 1.15 dB)     │
  └───────────────────────────────────┬────────────────────────────────────┘
                                      │
                     RESEARCH GAP: Multi-band Reconfigurability
                                      │
                                      ▼
  ┌────────────────────────────────────────────────────────────────────────┐
  │ 5. RECONFIGURABLE RESONATORS: Patel et al. (IEEE ATC 2024)             │
  │ • Localized Graphene switches embedded in resonant slots / SRRs        │
  │ • Proves >98% graphene area reduction restores radiation efficiency    │
  │ • Multi-band frequency hopping without complex PIN diodes              │
  └───────────────────────────────────┬────────────────────────────────────┘
                                      │
                                      ▼
  ┌────────────────────────────────────────────────────────────────────────┐
  │ PROJECT ARTEMIS DELIVERABLES: Complete Implemented Architecture        │
  │ • Model 1: Calibrated Conventional Reference Patch (28.11 GHz, Al)     │
  │ • Model 2: Base Paper Replication (Monolithic Graphene Loss Benchmark) │
  │ • Model 3: Hybrid Cross-Slot Graphene Reconfigurable Antenna           │
  │            (State 1: 18.5 GHz Downlink | State 2: 28.5 GHz Uplink)     │
  │ • Model 4: Circular Polarization Agility (RHCP/LHCP for LEO Orbit)     │
  │ • Model 5: Aluminium AMC Metasurface Backing (Gain & Efficiency Boost) │
  └────────────────────────────────────────────────────────────────────────┘
```

---

## 3. Detailed Summary of the 4 Supplementary Route Papers

### **Paper 2: Anilkumar et al. (IEEE Access, March 2026)**
* **Full Citation**: A. T. Anilkumar, Z. Hassan, S. Shila, R. E. Zannat, and P. Sekhar, *"Flexible Antennas for 6G Communication and Harsh Environments: Design, Materials, Fabrication, Testing, and AI/ML Integration,"* IEEE Access, vol. 14, pp. 36126–36157, Feb. 2026.
* **Role in Artemis**: **Substrate & Thermal Upgrade (Model 1 & 2)**
* **How it connects**: Merad et al. used rigid, lossy FR-4 ($1.524\text{ mm}$, $\tan\delta = 0.025$). Anilkumar et al. proves that for space applications, **Kapton Polyimide** ($\varepsilon_r = 3.50, \tan\delta = 0.002, h = 0.125\text{ mm}$) withstands orbital thermal cycling ($-270^\circ\text{C}$ to $+400^\circ\text{C}$) with NASA-compliant zero outgassing ($<0.8\%$ TML). Furthermore, graphene's negative thermal expansion ($\text{CTE} = -1.5 \times 10^{-6}/\text{K}$) eliminates microcracking. This led us to upgrade from FR-4 to Kapton and transition from Copper to lightweight Aluminium.

### **Paper 3: Al Jamal et al. (IEEE Trans. Antennas Propag., May 2026)**
* **Full Citation**: H. Al Jamal, T. W. Callis, A. Eid, K. Hu, G. Soto-Valle, M. Joshi, J. G. D. Hester, and M. M. Tentzeris, *"Additively Manufactured FHE-Enabled Antennas and Reconfigurable/Phased Antenna Arrays for Communications, Sensing, and Energy Harvesting,"* IEEE Trans. Antennas Propag., vol. 74, no. 5, pp. 3881–3896, May 2026.
* **Role in Artemis**: **Frequency Scaling to Ka-Band (28.5 GHz)**
* **How it connects**: Merad et al. operated at $11.45\text{ GHz}$ (Ku-band). Al Jamal et al. benchmarks flexible printed antennas up to Ka-band ($28/38\text{ GHz}$) and demonstrates that thin-film planar structures maintain low insertion losses ($<0.1\text{ dB/mm}$) at mmWave. This justifies transitioning the baseline from Ku-band to Ka-band ($28.5\text{ GHz}$), meeting high-throughput satellite standards.

### **Paper 4: Moon et al. (IEEE Access, January 2026)**
* **Full Citation**: S.-M. Moon, S.-S. Han, D.-P. Chang, and H. L. Lee, *"High-Gain Circularly Polarized Active Integrated Antenna Array for LEO Inter-Satellite Link Applications,"* IEEE Access, vol. 14, pp. 11476–11487, Jan. 2026.
* **Role in Artemis**: **Polarization Transformation (Model 4)**
* **How it connects**: Merad et al. designed a strictly linearly polarized (LP) patch. Moon et al. proves that in real-world LEO satellite constellations, tumbling and ionospheric Faraday rotation cause polarization mismatch that degrades link margins by up to $-30\text{ dB}$. Circular Polarization (CP) is an operational necessity. This directly motivated our **Model 4 (Circular Polarization Agile Antenna)** with cross-slot excitation.

### **Paper 5: Patel et al. (IEEE ATC, October 2024)**
* **Full Citation**: S. K. Patel, D. Agravat, T. D. Nguyen, T. T. K. Nguyen, and T. K. Nguyen, *"Reconfigurable and Multiband Graphene THz Antenna Design Optimized using Machine Learning,"* Proc. IEEE ATC, pp. 135–139, 2024.
* **Role in Artemis**: **The Hybrid Solution to the Graphene Dilemma (Model 3)**
* **How it connects**: When replicating Merad et al.'s concept at high frequencies, a monolithic graphene sheet produces severe resistive damping ($\eta_{\text{rad}} = 0.61\%$). Patel et al. demonstrates that graphene is best deployed not as the entire radiating aperture, but as a **localized voltage-gated switch inside an etched slot or ring resonator**. By reducing graphene area by $>98\%$, we preserve the high radiation efficiency of the metal while achieving full frequency reconfigurability ($18.5\text{ GHz} \leftrightarrow 28.5\text{ GHz}$).

---

## 4. Comprehensive Literature Benchmark Matrix

| Feature / Metric | Base Paper: Merad et al. (2026) | Anilkumar et al. (2026) | Al Jamal et al. (2026) | Moon et al. (2026) | Patel et al. (2024) | Project Artemis (Our Models) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Operating Frequency** | $11.45\text{ GHz}$ (Ku-Band) | mmWave / 6G | $28 / 38\text{ GHz}$ (mmWave) | $26.75 - 27.5\text{ GHz}$ | $7.6 - 10.9\text{ THz}$ | **Dual-Band: $18.5$ & $28.5\text{ GHz}$** |
| **Substrate Material** | FR-4 ($h=1.524\text{ mm}$, Rigid) | Kapton / LCP (Flexible) | Polyimide / PP (Flexible) | Rigid 10-layer PCB | $\text{SiO}_2$ Glass | **Kapton Polyimide ($125\ \mu\text{m}$, Flexible)** |
| **Primary Metallization**| Copper ($35\ \mu\text{m}$) | Graphene / Ag Inks | Printed Ag Nanoparticles| Copper / Gold | Gold | **Aluminium ($3.3\times$ lighter than Cu)** |
| **Graphene Integration** | Monolithic Patch ($4\text{ layers}$) | Thin film | None (Metallic) | None | Embedded Slot Strip | **Hybrid: Localized Bridge ($>98\%$ reduction)**|
| **Reconfigurability** | Gating ($\mu_c = 0.2 - 1\text{ eV}$)| Static | Mechanical Origami | Static / Beamformer IC | Gating ($\mu_c$) | **Solid-state Gating ($\mu_c = 0.2 \leftrightarrow 0.8\text{ eV}$)**|
| **Polarization** | Linear Only | Linear | Linear | **Circular (LHCP, AR $<1.15\text{ dB}$)** | Linear | **Agile: LP $\leftrightarrow$ Circular (RHCP)** |
| **Satellite Mission** | CubeSat Telemetry | Harsh Environments | Wearables / Sensing | LEO Inter-Satellite Link| Nano-Sensors | **LEO Satellite Uplink / Downlink Transceiver**|
| **Metamaterial Backing** | None | None | Passive Reflector | Parasitic Stack | Split-Ring Resonator | **Aluminium AMC Metasurface ($+3.5\text{ dB}$ gain)** |
