# Project Artemis — Phase 2 Engineering Roadmap (Off-Chip Ground Station Focus)
**Project:** Multi-Reconfigurable Off-Chip Graphene Antenna with Metasurface Backing for 6G & Future Sub-THz LEO Ground Station / ESIM Terminals (244–280 GHz)  
**Architecture Shift:** Transition from Phase 1 **On-Chip HR-Si** ($\varepsilon_r = 11.9$, $h = 200\ \mu\text{m}$) to Phase 2 **Off-Chip Fused Silica / Quartz** ($\varepsilon_r = 3.78$, $\tan\delta = 0.0004$, $h = 100\ \mu\text{m}$) — smooth optical-grade surface compatible with CVD graphene transfer and 20 nm ALD $\text{HfO}_2$ gate dielectric, backed by a low-$\varepsilon_r$ Rogers RT/duroid 5880 AMC metasurface.  
**Phase 1 Baseline Reference (Untouched):** `prototypes/basepaper.cst` (On-Chip HR-Si: 246.5 / 268.5 / 270.5 GHz, LP, Fixed Beam, Gain ~3.35–5.00 dBi, Efficiency 45.7–58.0%)

---

## Target Performance Matrix (Phase 1 On-Chip Baseline vs. Phase 2 Off-Chip Goals)

| Metric | Phase 1 Baseline (On-Chip HR-Si) | Phase 2 Target (Off-Chip Quartz + AMC) | Primary Mechanism |
| :--- | :--- | :--- | :--- |
| **Substrate** | HR-Si ($\varepsilon_r = 11.9$, $h = 200\ \mu\text{m}$) | **Fused Silica / Quartz** ($\varepsilon_r = 3.78$, $\tan\delta = 0.0004$, $h = 100\ \mu\text{m}$) | Eliminates heavy silicon surface-wave trapping; graphene-compatible smooth surface |
| **Operating Band** | 244–280 GHz | **244–280 GHz** (Sweep 220–290 GHz) | Sub-THz 6G & low-absorption LEO window |
| **Frequency Tuning** | 3 discrete $\sigma$ states | Continuous $\mu_c = 0.0\text{–}1.0\text{ eV}$ | Kubo surface conductivity modulation |
| **Polarization** | Linear (LP) only | **LP / LHCP / RHCP** ($\text{AR} < 3\text{ dB}$) | Asymmetric dual-gate electrostatic perturbation |
| **Beam Pattern** | Fixed Broadside ($0^\circ$ / tilted) | **Steerable $\pm 35^\circ$** | Parasitic graphene director/reflector strips |
| **Radiation Efficiency** | 45.7–58.0% | **$\ge 75\%$** | Low-$\varepsilon_r$ Quartz + DGS + AMC metasurface backing |
| **Peak Realized Gain** | $3.35\text{–}5.00\text{ dBi}$ | **$> 10.5\text{ dBi}$** | Trapped-mode reflection + parasitic focusing |
| **Biasing** | Idealized bulk $\sigma$ | **$< 3.3\text{ V}$ CMOS-compatible** | $20\text{ nm}$ ALD $\text{HfO}_2$ ($\varepsilon_r = 25$) + high-$\rho$ polysilicon RF chokes |

---

## Locked Off-Chip Stack-Up & Coordinate Contract

- **Primary Substrate (`component1:substrate`):** Fused Silica / Quartz ($\varepsilon_r = 3.78$, $\tan\delta = 0.0004$ @ 250 GHz), **`3.0 × 3.0 × 0.10 mm`** (`X: -1.5..1.5`, `Y: -1.5..1.5`, `Z: 0..0.10 mm`).
- **CPW Signal Feed (`component1:feed`):** Starting nominal **`W_feed = 0.20 mm`, `g_cpw = 0.015 mm`** ($Z_0 \approx 49.5\ \Omega$, $\varepsilon_{\text{eff}} = 2.19$; alt: `0.24 / 0.020 mm` $\approx 51.4\ \Omega$), `L_feed = 1.25 mm` (`Y: -1.5..-0.25 mm`).
- **CPW Ground Planes:** `L_gnd = 1.15 mm` ($\ge 100\ \mu\text{m}$ clearance gap to patch — never short patch to CPW ground).
- **Graphene Patch (`component1:patch`):** Starting nominal **`W_patch = 0.37 mm`, `L_patch = 0.24 mm`** at `Z = 0.10..0.102 mm` (re-tune in CST for graphene kinetic inductance $X_s > 0$ at 244–280 GHz).
- **Waveguide Port 1:** `Y = -1.5 mm`, 50 Ω auto-normalized, `NumberOfModes = 2`.

---

## Workspace Layout

- `Phase-II/Phase_2_Roadmap.md` — This engineering plan and milestone tracker
- `prototypes/phase2/` — Isolated Phase 2 CST Studio Suite projects (Phase 1 `prototypes/basepaper.cst` remains untouched as the on-chip reference)
- `scripts/` — Python & CST automation tools:
  - `kubo_graphene.py` — Kubo conductivity ($\sigma_{\text{intra}} + \sigma_{\text{inter}}$), surface impedance $Z_s$, Drude parameters, and $\text{HfO}_2$ gate-voltage ($V_g \leftrightarrow \mu_c$) calculator
  - `cst_driver.py` — CST Studio Suite 2021 automation wrapper (runs via CST's bundled Python 3.6 `cst.interface` / `cst.results`)
- `Results/Phase-2/` — Exported S-parameters, Axial Ratio, 3D Gain, efficiency CSVs, and plots

---

## Execution Milestones

### Milestone 0: Foundation & Automation
- [x] Verify CST Studio Suite 2021 Python interface (`C:\Program Files (x86)\CST Studio Suite 2021\AMD64\python\python.exe`)
- [x] Create Phase 2 workspace folders & roadmap
- [x] Upgrade `scripts/cst_driver.py` with `list-runs`, `export-series`, and `export-bundle`
- [x] Export Phase 1 on-chip baseline CSVs (`baseline_s11.csv`, `baseline_metrics.csv`) to `Phase-II/01_Aswin_VA/results/`
- [ ] Update starter `.cst` models to **Off-Chip Fused Silica / Quartz** (`3.0 × 3.0 × 0.10 mm`, $\varepsilon_r = 3.78$, $\tan\delta = 0.0004$) and verify single-state baseline solve

### Milestone 1: DGS + AMC Metasurface Backing (`01_amc_unitcell.cst`, `02_dgs_amc_antenna.cst`)
1. Design and simulate a sub-THz **AMC unit cell** (periodic Floquet/unit-cell boundary in CST) targeting $0^\circ$ reflection phase ($\pm 90^\circ$ AMC bandwidth) across **244–280 GHz** on Rogers RT/duroid 5880 ($\varepsilon_r = 2.20$, $\tan\delta = 0.0009$, $h = 100\ \mu\text{m}$) or Fused Quartz ($\varepsilon_r = 3.78$).
2. Add periodic **Defected Ground Structure (DGS)** slots beneath the $100\ \mu\text{m}$ off-chip Quartz substrate to suppress residual substrate modes and block $-Z$ ground thermal noise.
3. Integrate the AMC array beneath the DGS ground plane and verify radiation efficiency ($\ge 75\%$), FTBR $> 15\text{ dB}$, and broadside gain ($> 10.5\text{ dBi}$).

### Milestone 2: Dynamic Circular Polarization via Asymmetric Gating (`03_cp_asymmetric_gate.cst`)
1. Segment/partition the graphene radiator on the $100\ \mu\text{m}$ Quartz substrate into independently gated regions ($\mu_{cx}, \mu_{cy}$) separated by sub-wavelength capacitive gaps ($\ge 5\text{–}10\ \mu\text{m}$).
2. Tune $(\mu_{cx}, \mu_{cy})$ pairs to excite orthogonal $TM_{10} / TM_{01}$ modes with $90^\circ$ phase quadrature.
3. Verify switching between **LP**, **LHCP**, and **RHCP** with **Axial Ratio $< 3\text{ dB}$** and $S_{11} < -10\text{ dB}$ in 244–280 GHz.

### Milestone 3: Parasitic Graphene Beam-Steering (`04_beam_steering.cst`)
1. Place two sub-wavelength parasitic graphene strips laterally adjacent to the main patch on Quartz (`Z = 0.10 mm`).
2. Sweep left/right strip states between $\mu_c = 0\text{ eV}$ (director) and $\mu_c = 1.0\text{ eV}$ (reflector).
3. Verify main-lobe steering of $\pm 30^\circ$ to $\pm 40^\circ$ while preserving $S_{11} < -10\text{ dB}$ and gain $> 9\text{ dBi}$.

### Milestone 4: CMOS-Compatible Bias Network, Ground-Rx Link Budget & Full Integration (`05_artemis_phase2_final.cst`)
1. Model the $20\text{ nm}$ ALD $\text{HfO}_2$ ($\varepsilon_r = 25$) gate dielectric and high-resistivity polysilicon bias lines ($R_{\text{sheet}} > 50\text{ k}\Omega/\Box$) on the smooth Quartz surface for $<3.3\text{ V}$ electrostatic control.
2. Build `leo_link_budget.py` with the Phase 2 off-chip antenna positioned as the **Ground Station Receiver (Rx)** (modeling $T_{\text{sys}}$, tropospheric $\text{H}_2\text{O}$/rain fade, Faraday immunity, and $4\times 4 / 8\times 8$ array-gain scaling over 600 km LEO slant paths).
3. Co-simulate all 4 innovations together across key operating states (Frequency $\times$ Polarization $\times$ Beam Angle).
4. Export full Phase 2 verification plots and comparative **Phase 1 (On-Chip HR-Si) vs. Phase 2 (Off-Chip Quartz + AMC)** metrics to `Results/Phase-2/`.
