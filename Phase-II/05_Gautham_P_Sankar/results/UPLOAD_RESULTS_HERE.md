# Upload Results Here — Gautham P Sankar (M5)

Save and upload ALL simulation CSVs, labeled PNG screenshots/plots, and scripts listed below into this `results/` directory.
Do NOT upload S11-only results; every deliverable row below is required before Stage 2 integration.

| Deliverable | Target Filename / Path | Acceptance Criteria |
| :--- | :--- | :--- |
| HfO2 Gate Voltage & Power Curve | `M5_vg_vs_muc.csv & .png` | Proves Vg <= 3.3 V achieves mu_c >= 0.5 eV (vs >35 V for SiO2); static power < 1 uW |
| RF Isolation / Perturbation Proof | `M5_bias_rf_comparison.csv & .png` | Overlay of S11 & Gain (Without vs. With Bias Lines): delta f_r < 2%, delta Gain < 0.3 dB |
| Bias Line Current Suppression | `M5_bias_surface_current.png` | Surface current visual confirming RF chokes block 260 GHz leakage to DC pads |
| LEO 6G Link-Budget Script & CSV | `leo_link_budget.py & M5_link_budget_analysis.csv` | Quantitative link margin at 600 km (FSPL > 156 dB), comparing Phase 1 LP vs Phase 2 CP + Steering |
