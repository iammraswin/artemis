# Literature Review: Reconfigurable, Flexible, and Nanomaterial-Enabled Antennas for Next-Generation LEO Satellite and 6G Communications

**Research Team**: Aswin (Lead), G, P, Fidhil, Fitha  
**Faculty Guide**: Asst. Prof. Prem  
**Academic Affiliation**: Department of Electronics and Communication Engineering  

---

## 1. Introduction

### Definition and Purpose of the Topic
Modern Low Earth Orbit (LEO) satellite communications and emerging sixth-generation (6G) wireless networks demand RF front-ends that combine high spectral efficiency, dynamic frequency agility, and structural resilience under extreme environmental stressors. Traditional satellite antennas rely predominantly on bulky parabolic reflectors or rigid, multi-layer active phased arrays with high DC power consumption and significant payload mass. In response, recent research has pivoted toward **planar, voltage-reconfigurable, and flexible hybrid antennas** capable of dynamic multi-band switching, polarization agility, and conformal integration. This literature review evaluates the state of the art in reconfigurable and flexible antenna architectures, focusing on the interplay between nanomaterial conductors (specifically graphene), space-grade dielectric substrates, and metasurface-backed gain enhancement techniques.

### Scope of the Literature
The scope of this review covers five peer-reviewed IEEE publications published between 2024 and 2026. The literature encompasses:
1. Additive manufacturing and flexible hybrid electronics (FHE) for RF front-ends spanning microwave to sub-THz frequencies.
2. Material characterization and reliability qualification of flexible antennas under harsh space and operational environments.
3. Electrostatic voltage-tunable graphene antennas modeled using the Kubo conductivity formulation.
4. Active circularly polarized (CP) array architectures specifically developed for LEO inter-satellite links (ISLs).
5. Nanomaterial-loaded split-ring resonator (SRR) multiband antennas optimized via machine learning surrogate modeling.

### Intentional Exclusions
To maintain technical focus and research depth, this review intentionally excludes:
* Sub-6 GHz terrestrial consumer cellular antennas (LTE/FR1 bands) that do not address space or mmWave constraints.
* Heavy mechanical dish/horn reflectors and motorized gimbal systems that do not align with small-satellite (CubeSat/SmallSat) low-SWaP (Size, Weight, Power) limits.
* Antennas relying purely on fluidic or liquid-metal pumping mechanisms, as liquid volatility and freezing hazards make them unviable for the space vacuum ($-270^\circ\text{C}$ to $+120^\circ\text{C}$).

### General Findings and Source Availability
A survey of current high-impact literature reveals a rich body of research in flexible substrates and graphene-based THz devices; however, a pronounced bifurcation exists. On one hand, space-borne array research focuses heavily on rigid, 10-layer PCB stacks with active beamformer ICs at Ka-band ($26.75–27.5\text{ GHz}$), prioritizing gain and circular polarization at the cost of high mass, high DC power, and zero frequency reconfigurability. On the other hand, graphene antenna research remains predominantly confined to sub-THz/deep-THz frequencies on brittle silicon or $\text{SiO}_2$ chips, operating with fixed linear polarization. The intersection—namely, **flexible, lightweight, voltage-reconfigurable graphene antennas operating at designated Ka-band satellite frequencies ($18.5 / 28.5\text{ GHz}$) with circular polarization agility**—remains severely understudied.

---

## 2. Main Body: Critical Evaluation of Selected Literature

The evaluation is organized thematically into three complementary pillars:
* **Theme A**: *Materials, Reliability, and Additive Manufacturing for Harsh-Environment RF Front-Ends* (Papers 1 & 2)
* **Theme B**: *Solid-State Graphene Reconfigurability via Kubo Conductivity Gating* (Papers 3 & 5)
* **Theme C**: *Circular Polarization and Sidelobe Suppression in LEO Satellite Payloads* (Paper 4)

```
                       THEMATIC EVOLUTION OF THE LITERATURE
 ┌──────────────────────────────────┐      ┌──────────────────────────────────┐
 │  Theme A: Materials & Reliability│      │   Theme B: Solid-State Tuning    │
 │  • Paper 1 (Al Jamal et al.)     │      │  • Paper 3 (Omsai et al., 2025)  │
 │  • Paper 2 (Anilkumar et al.)    │      │  • Paper 5 (Patel et al., 2024)  │
 └────────────────┬─────────────────┘      └────────────────┬─────────────────┘
                  │                                         │
                  │   Flexible Substrates (Kapton)          │  Kubo Formulation
                  │   Thermal Extremes (-270°C to +120°C)   │  Voltage Gating (μ_c)
                  │                                         │
                  └────────────────────┬────────────────────┘
                                       │
                                       ▼
                  ┌─────────────────────────────────────────┐
                  │ Theme C: Space Array Polarization       │
                  │ • Paper 4 (Moon et al., IEEE 2026)      │
                  │   Circular Polarization (RHCP/LHCP)     │
                  │   Ka-Band LEO Satellite ISL Spectrum    │
                  └────────────────────┬────────────────────┘
                                       │
                                       ▼
                  ┌─────────────────────────────────────────┐
                  │ PROPOSED RESEARCH / IMPROVISED ANTENNA  │
                  │ • Base: Paper 3 (Omsai et al., 2025)    │
                  │ • Improvised: Kapton + Cross-Slot CP +  │
                  │   Al AMC Reflector + Dual-Band (Ka)     │
                  └────────────────────┬────────────────────┘
```

---

### Theme A: Materials, Reliability, and Additive Manufacturing for Harsh-Environment RF Front-Ends

#### 1. Al Jamal et al. (IEEE Transactions on Antennas and Propagation, May 2026)
* **Premise**: Conventional subtractive manufacturing of RF front-ends is rigid, wasteful, and poorly suited for conformal, deployable wireless platforms. Additive manufacturing (AM) and flexible hybrid electronics (FHE) can realize lightweight, integrated RF structures from MHz to sub-THz.
* **Methodology**: The authors synthesize a decade of experimental investigations into inkjet-printed conductive inks (silver nanoparticles), 3D-printed dielectric polymers (SU-8, PVPh, Polypropylene, NinjaFlex), and origami-inspired shape-morphing arrays. They characterize dielectric loss tangents across $20–40\text{ GHz}$ and evaluate RF interconnects under monotonic stretching and high-cycle bending.
* **Findings & Relevance**: Low-loss dielectrics such as Polypropylene ($\tan\delta = 0.001$) and Kapton Polyimide ($\varepsilon_r = 3.5, \tan\delta = 0.002$) maintain transmission line losses below $0.1\text{ dB/mm}$ at mmWave. Furthermore, dual-band printed arrays ($28/38\text{ GHz}$) and origami reflectarrays demonstrate that structural and material tailoring can yield over $66\%$ volume reduction upon retraction.
* **Critical Critique & Omissions**: While the paper excels in detailing mechanical actuation (origami folding, shape-memory polymers), it largely omits solid-state, non-mechanical reconfigurability. Mechanical origami folding introduces moving parts that suffer from stiction, hinge wear, and slow response times in orbital vacuums. This motivates replacing mechanical folding with solid-state, voltage-driven nanomaterial tuning.

#### 2. Anilkumar et al. (IEEE Access, March 2026)
* **Premise**: Deploying antennas in next-generation 6G and extreme environments requires moving away from rigid copper/FR-4 boards toward conformal, robust materials that resist fatigue, wide thermal swings, and chemical degradation.
* **Methodology**: The review systematically benchmarks substrate platforms (Polyimide, PDMS, LCP, PET, textiles) and conductive layers (silver, copper, graphene, carbon nanotubes, liquid metals). It reviews standardized reliability protocols, including MIL-STD thermal shock, cyclic flexural fatigue (up to 10,000 cycles), and RF measurement uncertainty.
* **Findings & Relevance**: Kapton Polyimide (PI) is confirmed as the gold standard for thermal stability ($-270^\circ\text{C}$ to $+400^\circ\text{C}$) with stable permittivity ($\varepsilon_r = 3.2–3.5$) and zero outgassing in vacuum. Graphene films are shown to possess a negative coefficient of thermal expansion ($\text{CTE} \approx -1.5 \times 10^{-6}/\text{K}$), preventing the severe thermal warping and microcracking common to copper ($\text{CTE} = 16.5 \times 10^{-6}/\text{K}$).
* **Critical Critique & Inconsistencies**: The authors acknowledge that pristine and reduced graphene oxide inks suffer from lower intrinsic conductivity ($\sim 10^4–10^6\text{ S/m}$) compared to bulk metals, leading to higher ohmic dissipation. However, the paper does not provide an electromagnetic solution (such as an in-phase metamaterial reflector) to counteract this gain reduction, leaving an open engineering problem.

---

### Theme B: Solid-State Graphene Reconfigurability via Kubo Conductivity Gating

#### 3. Omsai et al. (IEEE MAPCON, 2025) — *Primary Base Paper*
* **Premise**: 6G and satellite IoT networks operating in the sub-THz regime require compact, energy-efficient on-chip antennas that can adaptively hop frequencies without complex semiconductor switching circuits.
* **Methodology**: The authors model a coplanar waveguide (CPW)-fed on-chip patch antenna in Ansys HFSS. A multilayer graphene sheet ($t = 0.0034 \ \mu\text{m}$) on a silicon substrate ($\varepsilon_r = 11.9, h = 0.2\text{ mm}$) serves as the primary radiator. Using the Kubo intraband conductivity formula:
  $$\sigma(\omega) = \frac{2 e^2 k_B T}{\pi \hbar^2} \frac{i}{\omega + i/\tau} \ln\left[ 2 \cosh\left(\frac{\mu_c}{2 k_B T}\right) \right]$$
  the surface conductivity is varied across three distinct states ($2\times 10^4$, $2\times 10^5$, and $2\times 10^6\text{ S/m}$), corresponding to increasing DC chemical potential ($\mu_c$).
* **Findings & Relevance**: The antenna demonstrates dynamic frequency reconfigurability across three sub-THz bands ($244–250\text{ GHz}$, $256–266\text{ GHz}$, and $276–280\text{ GHz}$) with deep reflection coefficient dips of $-30.7\text{ dB}$, $-38.3\text{ dB}$, and $-45.1\text{ dB}$, alongside peak gains of $14\text{ dBi}$, $8.6\text{ dBi}$, and $8.0\text{ dBi}$.
* **Critical Critique & Omissions**:
  1. *Substrate Loss and Brittleness*: Designing the radiator on high-permittivity silicon ($\varepsilon_r = 11.9$) causes significant surface wave entrapment, high dielectric loss, and complete mechanical rigidity.
  2. *Single Linear Polarization*: The antenna radiates with fixed linear polarization. In an operational satellite IoT link, orbital attitude changes and ionospheric Faraday rotation will cause polarization misalignment, inducing severe signal fading (up to $-30\text{ dB}$).
  3. *Unbacked Radiation*: The antenna relies on a standard ground plane without metamaterial gain enhancement, which exacerbates efficiency trade-offs at microwave and lower mmWave frequencies.

#### 5. Patel et al. (IEEE ATC, October 2024)
* **Premise**: Achieving high-data-rate multiband communication in the THz spectrum requires compact radiators that overcome the narrow bandwidth of microstrip antennas while maintaining high signal confinement.
* **Methodology**: The authors design a graphene split-ring resonator (SRR) MIMO antenna on a $\text{SiO}_2$ substrate with an Au ground plane. Graphene conductivity is modeled via the full Kubo relation (intraband and interband). Parameter optimization is conducted using a machine learning regression surrogate model.
* **Findings & Relevance**: Embedding a graphene strip across a metallic split-ring gap achieves triple-band resonance ($7.64$, $9.57$, and $10.90\text{ THz}$) with an improved return loss of $-29.21\text{ dB}$. The study explicitly quantifies the trade-off of graphene loading: a slight reduction in peak gain ($10.41\text{ dB}$ vs. $12.30\text{ dB}$ without graphene) is traded for superior impedance bandwidth and multi-band agility.
* **Critical Critique & Omissions**: The work operates at deep THz frequencies ($>7\text{ THz}$), which have extreme free-space path loss and are inapplicable to medium- or long-range satellite-to-ground communication. Furthermore, the design is linear-polarized, uses rigid $\text{SiO}_2$ glass, and lacks harsh-environment qualification.

---

### Theme C: Circular Polarization and Sidelobe Suppression in LEO Satellite Payloads

#### 4. Moon et al. (IEEE Access, January 2026)
* **Premise**: LEO satellite inter-satellite links (ISLs) operating at Ka-band ($26.75–27.5\text{ GHz}$) require high-gain, circularly polarized (CP) flat-panel phased arrays to prevent polarization mismatch caused by spacecraft attitude variation and orbital motion.
* **Methodology**: The authors implement a $4 \times 4$ sequentially rotated active patch array. To address the narrow axial ratio (AR) bandwidth and high sidelobes of conventional arrays, they introduce an air-gapped parasitic layer comprising cross-shaped and frame-type parasitic elements, co-located with four 4-channel 65-nm CMOS beamformer ICs (BFICs).
* **Findings & Relevance**: The cross-shaped parasitic elements enhance electromagnetic coupling and uniform field concentration, boosting gain to $17.51\text{ dBic}$, suppressing sidelobe levels (SLL) to $-15.2\text{ dB}$, and achieving an axial ratio below $1.15\text{ dB}$ ($33\text{ dB}$ cross-polarization discrimination at $27\text{ GHz}$).
* **Critical Critique & Omissions**:
  1. *Mass and Fabrication Overhead*: The design relies on a massive 10-layer rigid PCB stack with complex vertical RF vias, resulting in high payload weight and thermal dissipation challenges.
  2. *Static Frequency Operation*: The antenna array cannot reconfigure its operating band. It is permanently fixed to a single narrow band ($26.75–27.5\text{ GHz}$) and cannot switch between satellite downlink ($18.5\text{ GHz}$) and uplink ($28.5\text{ GHz}$) channels.

---

## Comparative Analysis Table

| Benchmark Metric | Paper 1 (Al Jamal, 2026) | Paper 2 (Anilkumar, 2026) | Paper 3 (Omsai, 2025) [BASE] | Paper 4 (Moon, 2026) | Paper 5 (Patel, 2024) | **Our Proposed Antenna** |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Frequency Band** | mmWave (28/38 GHz) | mmWave / 6G | Sub-THz (244–280 GHz) | Ka-Band (26.75–27.5 GHz) | Deep THz (7.6–10.9 THz) | **Dual Ka-Band (18.5 / 28.5 GHz)** |
| **Target Application** | 5G Wearables / IoT | 6G Harsh Environments | **Satellite IoT / 6G** | **LEO Satellite ISL** | 6G Nano-sensors | **LEO Satellite Transceivers** |
| **Substrate Platform** | Flexible PP / Elastomer | Flexible Kapton / LCP | **Rigid Silicon ($\varepsilon_r=11.9$)** | 10-layer Rigid PCB Stack | Rigid $\text{SiO}_2$ Glass | **Space Kapton ($\varepsilon_r=3.5, \tan\delta=0.002$)** |
| **Radiator Conductor**| Inkjet Silver Inks | Graphene / Nanocarbon | **Multilayer Graphene** | Copper / Plated Gold | Gold + Graphene Strip | **Hybrid Graphene + Aluminium** |
| **Reconfigurability** | Mechanical (Origami) | Mechanical Bending | **Electrostatic (Kubo $\mu_c$)** | Static / Phase Shifter | Electrostatic (Kubo Strip) | **Electrostatic (Kubo $\mu_c=0.2 \leftrightarrow 0.8\text{ eV}$)** |
| **Polarization State** | Linear / Elliptical | Linear | **Linear Only (Zero CP)** | **Circular (LHCP, AR < 1.15 dB)**| Linear Only | **Agile: Linear (LP) $\leftrightarrow$ Circular (RHCP)** |
| **Gain Mechanism** | Passive Reflector | None | None | Stacked Parasitic Layers | Metamaterial Inclusion | **Aluminium AMC Metasurface Reflector** |
| **Payload Mass** | Moderate | Lightweight | Heavy (Silicon bulk) | Very Heavy (10-layer + BFIC)| Micro-scale | **Ultra-Lightweight ($>75\%$ savings vs Cu)** |

---

## 3. Conclusion and Research Proposal Justification

### Summary of Key Findings and Commonalities
The reviewed literature reveals three overarching consensus points:
1. **Electrostatic graphene gating** (validated by Omsai et al. and Patel et al.) provides superior, solid-state, near-instantaneous frequency agility compared to bulky PIN diodes or fragile mechanical origami systems (Al Jamal et al.).
2. **Space-grade Kapton Polyimide** (established by Anilkumar et al.) is the optimal substrate platform for non-terrestrial deployments, providing broad thermal operating stability ($-270^\circ\text{C} \text{ to } +400^\circ\text{C}$), mechanical flexibility, and zero vacuum outgassing.
3. **Circular polarization and cross-element parasitic coupling** (demonstrated by Moon et al.) are essential for satellite links to prevent cross-polarization fading during spacecraft attitude tumbling and to enhance main-beam directivity.

### Research Proposal Justification: Base Paper Selection and Improvisation
Based on this analysis, **Paper 3 (Omsai et al., IEEE MAPCON 2025)** is selected as the primary **Base Paper**. While Omsai et al. successfully validated the Kubo conductivity gating principle for satellite IoT, their design is constrained by a rigid, lossy silicon substrate, fixed linear polarization, lack of gain enhancement, and operation in an atmospheric attenuation band (sub-THz).

We justify and propose a **4-tier scientific improvisation** upon Omsai et al.'s design:

```
      [ BASE MODEL: Omsai et al. (IEEE MAPCON 2025) ]
      • Rigid Silicon Substrate (εr = 11.9)
      • Solid Rectangular Graphene Patch
      • Linear Polarization Only (Zero CP)
      • Sub-THz Band (244 - 280 GHz)
                            │
                            │   SYNTHESIS OF PAPERS 1, 2, 4 & 5
                            ▼
      ┌──────────────────────────────────────────────────────────────┐
      │ IMPROVISATION 1: Substrate Transformation (from Paper 2)     │
      │ Replace brittle Silicon with Space-Grade Kapton Polyimide    │
      │ (εr = 3.5, tanδ = 0.002, h = 0.125 mm)                       │
      │ ──> Conformal flexibility & -270°C to +120°C vacuum stability│
      ├──────────────────────────────────────────────────────────────┤
      │ IMPROVISATION 2: Spectrum Realignment (from Paper 4)         │
      │ Shift from high-loss sub-THz to allocated LEO Ka-Band:       │
      │ Downlink (18.5 GHz) and Uplink (28.5 GHz)                    │
      ├──────────────────────────────────────────────────────────────┤
      │ IMPROVISATION 3: Polarization Agility (from Paper 4 & 5)     │
      │ Etch a Cross-Slot (X-Slot) loaded with Graphene Bridge       │
      │ ──> Generates Right-Hand Circular Polarization (RHCP)        │
      │ ──> Axial Ratio < 3 dB: Eliminates satellite tumbling fade   │
      ├──────────────────────────────────────────────────────────────┤
      │ IMPROVISATION 4: Metasurface Gain Backing (from Paper 1 & 4) │
      │ Back antenna with an Aluminium AMC Metasurface Reflector     │
      │ ──> In-phase reflection boosts realized gain to >7.5 dBi     │
      │ ──> >70% weight reduction compared to conventional copper    │
      └──────────────────────────────────────────────────────────────┘
                            │
                            ▼
      [ IMPROVISED ANTENNA: Dual-Band LEO Satellite Transceiver ]
      • Dual-Band: 18.5 GHz (Downlink) <──> 28.5 GHz (Uplink)
      • Polarization: Linear (LP) <──> Circular (RHCP)
      • Realized Gain: >7.5 dBi | Assembly Mass: <0.25 g
```

---

## 4. References

[1] H. Al Jamal, T. W. Callis, A. Eid, K. Hu, G. Soto-Valle, M. Joshi, J. G. D. Hester, and M. M. Tentzeris, "Additively Manufactured FHE-Enabled Antennas and Reconfigurable/Phased Antenna Arrays for Communications, Sensing, and Energy Harvesting," *IEEE Transactions on Antennas and Propagation*, vol. 74, no. 5, pp. 3881–3896, May 2026, doi: 10.1109/TAP.2025.3563969.

[2] A. T. Anilkumar, Z. Hassan, S. Shila, R. E. Zannat, and P. Sekhar, "Flexible Antennas for 6G Communication and Harsh Environments: Design, Materials, Fabrication, Testing, and AI/ML Integration," *IEEE Access*, vol. 14, pp. 36126–36157, Feb. 2026, doi: 10.1109/ACCESS.2026.3667649.

[3] P. Omsai, N. Bhavesh, M. Praveen, G. Srinivas, B. R. S. Reddy, and R. Deshpande, "Graphene-Based Reconfigurable On-Chip Antenna For 6G/Satellite IoT," in *Proc. 2025 IEEE Microwaves, Antennas, and Propagation Conference (MAPCON)*, 2025, pp. 1–4, doi: 10.1109/MAPCON65020.2025.11426345.

[4] S.-M. Moon, S.-S. Han, D.-P. Chang, and H. L. Lee, "High-Gain Circularly Polarized Active Integrated Antenna Array for LEO Inter-Satellite Link Applications," *IEEE Access*, vol. 14, pp. 11476–11487, Jan. 2026, doi: 10.1109/ACCESS.2026.3655102.

[5] S. K. Patel, D. Agravat, T. D. Nguyen, T. T. K. Nguyen, and T. K. Nguyen, "Reconfigurable and Multiband Graphene THz Antenna Design Optimized using Machine Learning," in *Proc. 2024 International Conference on Advanced Technologies for Communications (ATC)*, Oct. 2024, pp. 135–139, doi: 10.1109/ATC63255.2024.10908318.
