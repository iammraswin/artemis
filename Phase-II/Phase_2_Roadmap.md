# Project Artemis — Phase 2 Engineering Roadmap (Ground Station Focus)
**Project:** Multi-Reconfigurable Graphene Antenna with Metasurface Backing for Sub-Terahertz LEO Ground Station / ESIM Terminals (244–280 GHz)  
**Application Focus (Guide Direction):** Ground-Station / Earth-Station-in-Motion (ESIM) Sub-THz Receiver/Transceiver Unit Element (with array-scaling link budget for 600 km LEO downlinks)  
**Baseline Reference:** `prototypes/basepaper.cst` (Phase 1 Replicated Model: 246.5 / 268.5 / 270.5 GHz, LP, Fixed Broadside, Gain ~3.35–5.00 dBi, Efficiency 45.7–58.0%)

---

## Target Performance Matrix (Phase 1 Baseline vs. Phase 2 Goals)

| Metric | Phase 1 Baseline | Phase 2 Target | Primary Mechanism |
| :--- | :--- | :--- | :--- |
| **Operating Band** | 244–280 GHz | 244–280 GHz | Sub-THz low-absorption atmospheric window |
| **Frequency Tuning** | 3 discrete $\sigma$ states | Continuous $\mu_c = 0.0\text{–}1.0\text{ eV}$ | Kubo surface conductivity modulation |
| **Polarization** | Linear (LP) only | **LP / LHCP / RHCP** ($\text{AR} < 3\text{ dB}$) | Asymmetric dual-gate electrostatic perturbation |
| **Beam Pattern** | Fixed Broadside ($0^\circ$) | **Steerable $\pm 35^\circ$** | Parasitic graphene director/reflector strips |
| **Radiation Efficiency** | $\le 28\%$ | **$\ge 65\%$** | DGS + AMC metasurface surface-wave suppression |
| **Peak Realized Gain** | $4.1\text{–}6.3\text{ dBi}$ | **$> 10.5\text{ dBi}$** | Trapped-mode reflection + parasitic focusing |
| **Biasing** | Idealized bulk $\sigma$ | **$< 3.3\text{ V}$ CMOS-compatible** | $20\text{ nm}$ ALD $\text{HfO}_2$ ($\varepsilon_r = 25$) + high-$\rho$ bias lines |

---

## Workspace Layout

- `Phase-II/Phase_2_Roadmap.md` — This engineering plan and milestone tracker
- `prototypes/phase2/` — Isolated Phase 2 CST Studio Suite projects (Phase 1 `prototypes/basepaper.cst` remains untouched)
- `scripts/` — Python & CST automation tools:
  - `kubo_graphene.py` — Kubo conductivity ($\sigma_{\text{intra}} + \sigma_{\text{inter}}$), surface impedance $Z_s$, Drude parameters, and $\text{HfO}_2$ gate-voltage ($V_g \leftrightarrow \mu_c$) calculator
  - `cst_driver.py` — CST Studio Suite 2021 automation wrapper (runs via CST's bundled Python 3.6 `cst.interface` + VBA macro injection)
- `Results/Phase-2/` — Exported S-parameters, Axial Ratio, 3D Gain, efficiency CSVs, and plots

---

## Execution Milestones

### Milestone 0: Foundation & Automation (Current)
- [x] Verify CST Studio Suite 2021 Python interface (`C:\Program Files (x86)\CST Studio Suite 2021\AMD64\python\python.exe`)
- [x] Create Phase 2 workspace folders & roadmap
- [ ] Implement and verify `scripts/kubo_graphene.py` (tabulate $\sigma(\omega, \mu_c)$ across 220–290 GHz for $\mu_c \in [0.0, 1.0]\text{ eV}$ and compute $V_g$ for $20\text{ nm}$ $\text{HfO}_2$)
- [ ] Verify `scripts/cst_driver.py` by cloning `prototypes/basepaper.cst` to `prototypes/phase2/00_baseline_check.cst` and reading parameters/results

### Milestone 1: DGS + AMC Metasurface Backing (`01_amc_unitcell.cst`, `02_dgs_amc_antenna.cst`)
1. Design and simulate a sub-THz **AMC unit cell** (periodic Floquet/unit-cell boundary in CST) targeting $0^\circ$ reflection phase ($\pm 90^\circ$ AMC bandwidth) across **244–280 GHz** on Rogers RT/duroid 5880 ($\varepsilon_r = 2.20$, $\tan\delta = 0.0009$, $h = 100\ \mu\text{m}$) or silicon/$\text{SiO}_2$ stack.
2. Add periodic **Defected Ground Structure (DGS)** slots to the ground plane to suppress $TM_0$ surface waves in the $200\ \mu\text{m}$ high-resistivity silicon substrate ($\varepsilon_r = 11.9$).
3. Integrate the AMC array beneath the DGS ground plane and verify radiation efficiency ($\ge 65\%$) and broadside gain ($> 10.5\text{ dBi}$).

### Milestone 2: Dynamic Circular Polarization via Asymmetric Gating (`03_cp_asymmetric_gate.cst`)
1. Segment/partition the graphene radiator into independently gated regions ($\mu_{cx}, \mu_{cy}$) separated by sub-wavelength capacitive gaps.
2. Tune $(\mu_{cx}, \mu_{cy})$ pairs to excite orthogonal $TM_{10} / TM_{01}$ modes with $90^\circ$ phase quadrature.
3. Verify switching between **LP**, **LHCP**, and **RHCP** with **Axial Ratio $< 3\text{ dB}$** and $S_{11} < -10\text{ dB}$ in 244–280 GHz.

### Milestone 3: Parasitic Graphene Beam-Steering (`04_beam_steering.cst`)
1. Place two sub-wavelength parasitic graphene strips laterally adjacent to the main patch.
2. Sweep left/right strip states between $\mu_c = 0\text{ eV}$ (director) and $\mu_c = 1.0\text{ eV}$ (reflector).
3. Verify main-lobe steering of $\pm 30^\circ$ to $\pm 40^\circ$ while preserving $S_{11} < -10\text{ dB}$ and gain $> 9\text{ dBi}$.

### Milestone 4: CMOS-Compatible Bias Network, Ground-Rx Link Budget & Full Integration (`05_artemis_phase2_final.cst`)
1. Model the $20\text{ nm}$ ALD $\text{HfO}_2$ ($\varepsilon_r = 25$) gate dielectric and high-resistivity polysilicon bias lines ($R_{\text{sheet}} > 50\text{ k}\Omega/\Box$) for $<3.3\text{ V}$ ground-terminal CMOS control.
2. Build `leo_link_budget.py` with the Phase 2 antenna positioned as the **Ground Station Receiver (Rx)** (modeling $T_{\text{sys}}$, tropospheric $\text{H}_2\text{O}$/rain fade, Faraday immunity, and $4\times 4 / 8\times 8$ array-gain scaling over 600 km LEO slant paths).
3. Co-simulate all 4 innovations together across key operating states (Frequency $\times$ Polarization $\times$ Beam Angle).
4. Export full Phase 2 verification plots and comparative metrics to `Results/Phase-2/`.
