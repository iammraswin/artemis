# Project Artemis — Phase 2 Team Work Split (5 Members — Off-Chip Ground Station Focus)

**Team:** Aswin V A (Lead), Fidhil Ashraf, Fathima Fitha, Gautham G Kumar, Gautham P Sankar  
**Application Focus:** 244–280 GHz 6G & Future LEO Ground Station / ESIM Terminal **Off-Chip** Antenna Element (Fused Silica / Quartz $\varepsilon_r = 3.78$, $\tan\delta = 0.0004$, $h = 100\ \mu\text{m}$ + Rogers 5880 AMC Backing + Ground-Rx Array-Scaled Link Budget)  
**Architecture Shift:** Upgraded from Phase 1 **On-Chip HR-Si** ($\varepsilon_r = 11.9$, $200\ \mu\text{m}$) to Phase 2 **Off-Chip Fused Silica / Quartz** ($\varepsilon_r = 3.78$, $100\ \mu\text{m}$) for higher efficiency ($\ge 75\%$), wider bandwidth, and optical-grade graphene/$\text{HfO}_2$ compatibility.  
**Sprint Schedule:** Kickoff Dec 14, 2026 | Mid-Sprint Dec 21, 2026 | Stage 1 Due Dec 28, 2026 | **Final Sign-Off Jan 4, 2027**

---

## Parallel Work Allocation

| Member | Role & Track | Primary CST / Code Artifacts | Target KPIs & Deliverables |
| :--- | :--- | :--- | :--- |
| **Aswin V A** *(Lead)* | **System Integration, Automation & Final Co-Simulation** | `scripts/cst_driver.py`, `scripts/kubo_graphene.py`, `Phase-II/01_Aswin_VA/models/05_artemis_phase2_final.cst` | • Maintain CST Python/VBA automation & Kubo material tables<br>• Enforce shared **Off-Chip Quartz** coordinate/stack-up interface (`3.0 × 3.0 × 0.10 mm`, $\varepsilon_r = 3.78$)<br>• Merge DGS+AMC, CP gating, beam-steering & bias into final model<br>• Run full multi-state sweep & compile Phase 1 (On-Chip) vs. Phase 2 (Off-Chip) benchmarks |
| **Fidhil Ashraf** | **DGS & AMC Metasurface Backing** *(Objective 3)* | `Phase-II/02_Fidhil_Ashraf/models/01_amc_unitcell.cst`, `02_dgs_amc_antenna.cst` | • Design periodic AMC unit cell ($0^\circ \pm 90^\circ$ reflection phase across 244–280 GHz on Rogers 5880 or Quartz)<br>• Design DGS slots beneath the $100\ \mu\text{m}$ Quartz substrate to suppress residual substrate modes & block $-Z$ ground thermal noise<br>• Verify **Radiation Efficiency $\ge 75\%$**, **Peak Gain $> 10.5\text{ dBi}$**, **FTBR $> 15\text{ dB}$** |
| **Fathima Fitha** | **Dynamic Circular Polarization (CP)** *(Objective 1)* | `Phase-II/03_Fathima_Fitha/models/03_cp_asymmetric_gate.cst` | • Segment graphene patch on $100\ \mu\text{m}$ Quartz into independently gated regions ($\mu_{cx}, \mu_{cy}$)<br>• Optimize asymmetric Kubo conductivity states for $90^\circ$ $TM_{10}/TM_{01}$ quadrature<br>• Verify ground-station **LP / LHCP / RHCP** switching for multi-satellite & Faraday immunity with **Axial Ratio $< 3\text{ dB}$** & $S_{11} < -10\text{ dB}$ |
| **Gautham G Kumar** | **Parasitic Graphene Beam-Steering** *(Objective 2)* | `Phase-II/04_Gautham_G_Kumar/models/04_beam_steering.cst` | • Add lateral sub-wavelength parasitic graphene strips alongside main patch on Quartz (`Z = 0.10 mm`)<br>• Sweep director ($\mu_c = 0.0\text{ eV}$) vs. reflector ($\mu_c = 1.0\text{ eV}$) states<br>• Verify electronic ground-station LEO pass tracking of **$\pm 30^\circ$ to $\pm 40^\circ$** with preserved $S_{11} < -10\text{ dB}$ |
| **Gautham P Sankar** | **$\text{HfO}_2$ Bias Network & Ground-Rx Link Budget** *(Objective 4)* | `Phase-II/05_Gautham_P_Sankar/models/04b_bias_network_test.cst`, `leo_link_budget.py`, `M5_link_budget_analysis.csv` | • Model $20\text{ nm}$ ALD $\text{HfO}_2$ ($\varepsilon_r = 25$) gate oxide + high-$\rho$ polysilicon RF-choke bias lines ($R_{\text{sheet}} > 50\text{ k}\Omega/\Box$) on smooth optical-grade Quartz<br>• Verify **$V_g < 3.3\text{ V}$** tuning with $<0.3\text{ dB}$ loss & $<2\%$ freq shift<br>• Model **Ground Station Rx** link budget ($T_{\text{sys}}$, tropospheric $\text{H}_2\text{O}$/rain fade, Faraday margin) for single element ($>10.5\text{ dBi}$) + $4\times4/8\times8$ ground array scaling |

---

## Synchronization & Handoff Schedule

1. **Stage 1 (Parallel Independent Design on Off-Chip Quartz Stack):**
   - **Fidhil** builds & optimizes `01_amc_unitcell.cst` $\rightarrow$ `02_dgs_amc_antenna.cst`.
   - **Fathima** builds & optimizes `03_cp_asymmetric_gate.cst` on the $100\ \mu\text{m}$ Quartz stack.
   - **Gautham G Kumar** builds & optimizes `04_beam_steering.cst` on the $100\ \mu\text{m}$ Quartz stack.
   - **Gautham P Sankar** validates the $\text{HfO}_2$ + polysilicon choke geometry in `04b_bias_network_test.cst` on Quartz and sets up the LEO link-budget script.
   - **Aswin** supports all 4 tracks with `cst_driver.py` / `kubo_graphene.py` and locks the shared **Off-Chip Quartz** parameters (`W_sub=3.0`, `L_sub=3.0`, `h_sub=0.10`, `eps_sub=3.78`, `W_feed=0.20`, `g_cpw=0.015`, `L_gnd=1.15`).

2. **Stage 2 (Sequential Integration into `05_artemis_phase2_final.cst`):**
   - Step 2A: **Aswin + Fidhil** lock the DGS + AMC backing into the master off-chip model.
   - Step 2B: **Aswin + Fathima** merge the dual-gate CP patch onto the Quartz DGS+AMC stack and re-tune $(\mu_{cx}, \mu_{cy})$.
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
