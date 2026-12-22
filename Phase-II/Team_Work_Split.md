# Project Artemis — Phase 2 Team Work Split (5 Members — Ground Station Focus)

**Team:** Aswin V A (Lead), Fidhil Ashraf, Fathima Fitha, Gautham G Kumar, Gautham P Sankar  
**Application Focus:** 244–280 GHz LEO Ground Station / ESIM Terminal Antenna Element (Option 1: Single-Element Reconfigurable CST Core + Ground-Rx Array-Scaled Link Budget)  
**Sprint Schedule:** Kickoff Dec 14, 2026 | Mid-Sprint Dec 21, 2026 | **Stage 1 Due Dec 28, 2026** | **Final Sign-Off Jan 4, 2027**

---

## Parallel Work Allocation

| Member | Role & Track | Primary CST / Code Artifacts | Target KPIs & Deliverables |
| :--- | :--- | :--- | :--- |
| **Aswin V A** *(Lead)* | **System Integration, Automation & Final Co-Simulation** | `scripts/cst_driver.py`, `scripts/kubo_graphene.py`, `prototypes/phase2/05_artemis_phase2_final.cst` | • Maintain CST Python/VBA automation & Kubo material tables<br>• Define shared coordinate/stack-up interface for all tracks<br>• Merge DGS+AMC, CP gating, beam-steering & bias into final model<br>• Run full multi-state sweep & compile comparative Phase 1 vs. Phase 2 benchmarks |
| **Fidhil Ashraf** | **DGS & AMC Metasurface Backing** *(Objective 3)* | `prototypes/phase2/01_amc_unitcell.cst`, `prototypes/phase2/02_dgs_amc_antenna.cst` | • Design periodic AMC unit cell ($0^\circ \pm 90^\circ$ reflection phase across 244–280 GHz)<br>• Design DGS slots in ground plane to suppress $TM_0$ silicon surface waves & block $-Z$ ground thermal noise<br>• Verify **Radiation Efficiency $\ge 65\%$**, **Peak Gain $> 10.5\text{ dBi}$**, **FTBR $> 15\text{ dB}$** |
| **Fathima Fitha** | **Dynamic Circular Polarization (CP)** *(Objective 1)* | `prototypes/phase2/03_cp_asymmetric_gate.cst` | • Segment graphene patch into independently gated regions ($\mu_{cx}, \mu_{cy}$)<br>• Optimize asymmetric Kubo conductivity states for $90^\circ$ $TM_{10}/TM_{01}$ quadrature<br>• Verify ground-station **LP / LHCP / RHCP** switching for multi-satellite & Faraday immunity with **Axial Ratio $< 3\text{ dB}$** & $S_{11} < -10\text{ dB}$ |
| **Gautham G Kumar** | **Parasitic Graphene Beam-Steering** *(Objective 2)* | `prototypes/phase2/04_beam_steering.cst` | • Add lateral sub-wavelength parasitic graphene strips alongside main patch<br>• Sweep director ($\mu_c = 0.0\text{ eV}$) vs. reflector ($\mu_c = 1.0\text{ eV}$) states<br>• Verify electronic ground-station LEO pass tracking of **$\pm 30^\circ$ to $\pm 40^\circ$** with preserved $S_{11} < -10\text{ dB}$ |
| **Gautham P Sankar** | **CMOS Bias Network & Ground-Rx Link Budget** *(Objective 4)* | `prototypes/phase2/04b_bias_network_test.cst`, `leo_link_budget.py`, `M5_link_budget_analysis.csv` | • Model $20\text{ nm}$ ALD $\text{HfO}_2$ ($\varepsilon_r = 25$) gate oxide + high-$\rho$ polysilicon RF-choke bias lines ($R_{\text{sheet}} > 50\text{ k}\Omega/\Box$)<br>• Verify **$V_g < 3.3\text{ V}$** tuning with $<0.3\text{ dB}$ loss & $<2\%$ freq shift<br>• Model **Ground Station Rx** link budget ($T_{\text{sys}}$, tropospheric $\text{H}_2\text{O}$/rain fade, Faraday margin) for single element ($>10.5\text{ dBi}$) + $4\times4/8\times8$ ground array scaling |

---

## Synchronization & Handoff Schedule

1. **Stage 1 (Parallel Independent Design):**
   - **Fidhil** builds & optimizes `01_amc_unitcell.cst` $\rightarrow$ `02_dgs_amc_antenna.cst`.
   - **Fathima** builds & optimizes `03_cp_asymmetric_gate.cst` on the cloned baseline stack.
   - **Gautham G Kumar** builds & optimizes `04_beam_steering.cst` on the cloned baseline stack.
   - **Gautham P Sankar** validates the $\text{HfO}_2$ + polysilicon choke geometry in `04b_bias_network_test.cst` and sets up the LEO link-budget script.
   - **Aswin** supports all 4 tracks with `cst_driver.py` / `kubo_graphene.py` and locks the shared dimensional parameters (`W_sub`, `L_sub`, `h_sub`, `W_patch`, `L_patch`).

2. **Stage 2 (Sequential Integration into `05_artemis_phase2_final.cst`):**
   - Step 2A: **Aswin + Fidhil** lock the DGS + AMC backing into the master model.
   - Step 2B: **Aswin + Fathima** merge the dual-gate CP patch onto the DGS+AMC stack and re-tune $(\mu_{cx}, \mu_{cy})$.
   - Step 2C: **Aswin + Gautham G Kumar** add the parasitic steering strips and verify beam tilt + AR preservation.
   - Step 2D: **Aswin + Gautham P Sankar** add the $\text{HfO}_2$ + polysilicon bias pads/lines and run final full-wave verification + link budget.

---

## Self-Contained Member Workspaces & Assignment Briefs (`.docx`)

- **Master Brief (All 5 Members):** `Phase-II/Phase2_Master_Work_Assignment_All_Members.docx`
- **Aswin V A:** `Phase-II/01_Aswin_VA/` (`01_Aswin_VA_Work_Assignment.docx`, `models/`, `materials_and_tools/`, `papers/`, `results/`)
- **Fidhil Ashraf:** `Phase-II/02_Fidhil_Ashraf/` (`02_Fidhil_Ashraf_Work_Assignment.docx`, `models/`, `materials_and_tools/`, `papers/`, `results/`)
- **Fathima Fitha:** `Phase-II/03_Fathima_Fitha/` (`03_Fathima_Fitha_Work_Assignment.docx`, `models/`, `materials_and_tools/`, `papers/`, `results/`)
- **Gautham G Kumar:** `Phase-II/04_Gautham_G_Kumar/` (`04_Gautham_G_Kumar_Work_Assignment.docx`, `models/`, `materials_and_tools/`, `papers/`, `results/`)
- **Gautham P Sankar:** `Phase-II/05_Gautham_P_Sankar/` (`05_Gautham_P_Sankar_Work_Assignment.docx`, `models/`, `materials_and_tools/`, `papers/`, `results/`)
