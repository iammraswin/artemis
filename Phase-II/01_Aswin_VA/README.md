# Aswin V A (M1) — Phase 2 Workspace

**Role:** Team Lead, System Architect, Automation & Final Integration  
**Track:** Master Integration, CST Automation & Full Co-Simulation (Milestone 0 & 4)  
**Application Focus:** 244–280 GHz 6G & Future Sub-THz LEO Ground Station / ESIM **Off-Chip** Antenna Element (Fused Silica / Quartz)  
**Deadlines:** Mid-Sprint Dec 21, 2026 | **Stage 1 Due Dec 28, 2026** | **Final Sign-Off Jan 4, 2027**  
**Assignment Brief (`.docx`):** `01_Aswin_VA_Work_Assignment.docx` *(read this first & give it to your AI agent)*

## Folder Contents
- **`01_Aswin_VA_Work_Assignment.docx`**: Complete 5W+1H specification, anti-drift constraints, IN/OUT scope rules, required outputs, and copy-paste AI agent prompt.
- **`models/`**: Pre-cloned CST Studio Suite 2021 starter project(s) (`00_baseline_check.cst`, `05_artemis_phase2_final.cst`). Edit ONLY these — never touch `prototypes/basepaper.cst`.
- **`materials_and_tools/`**:
  - `kubo_graphene.py` & `kubo_graphene_260ghz.csv` (verified Kubo conductivity & 20 nm HfO2 gate voltage model)
  - `kubo_cst_tables/` (`Graphene_Zs_*eV_220_290GHz.txt` ready for CST Tabulated Surface Impedance import)
  - `cst_driver.py` (CST 2021 Python 3.6 automation helper)
  - `Phase1_Baseline_Parameters.json` & `Project_Phase_1_Detailed_Report.md`
- **`papers/`**: Curated research papers specific to your track + Base Paper.
- **`results/`**: Upload all exported CSVs and PNG plots here (see `results/UPLOAD_RESULTS_HERE.md`).

> **CRITICAL REMINDER:** Target band is strictly **244–280 GHz** (CST sweep **220–290 GHz**), on **100 um off-chip Fused Silica / Quartz** ($\varepsilon_r = 3.78$, $\tan\delta = 0.0004$), using **Kubo electrostatic graphene tuning** via 20 nm ALD $\text{HfO}_2$ (no PIN diodes/varactors).
