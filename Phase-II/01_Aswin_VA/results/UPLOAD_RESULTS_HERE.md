# Upload Results Here — Aswin V A (M1)

Save and upload ALL simulation CSVs, labeled PNG screenshots/plots, and scripts listed below into this `results/` directory.
Do NOT upload S11-only results; every deliverable row below is required before Stage 2 integration.

| Deliverable | Target Filename / Path | Acceptance Criteria |
| :--- | :--- | :--- |
| Automated Baseline Extraction | `baseline_s11.csv + baseline_metrics.csv` | Exact match with Phase 1 reported resonances (246.5, 268.5, 270.5 GHz) |
| Unified Co-Simulated CST Model | `05_artemis_phase2_final.cst` | Zero port glitches, zero ground shorts, mesh converged (<0.01 delta S) |
| Multi-State Performance Matrix | `final_state_matrix.csv` | Covers Freq x Pol (LP/LHCP/RHCP) x Scan (-35/0/+35 deg): S11 < -10 dB, AR < 3 dB, Gain > 10.5 dBi, eta_rad >= 65% |
| Phase 1 vs. Phase 2 Benchmark Plots | `fig_comparison_*.png` | Overlaid S11, Gain vs Freq, Efficiency vs Freq, AR vs Freq, and Polar Steering Cuts |
