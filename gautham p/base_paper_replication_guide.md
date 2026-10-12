# Standard Operating Procedure (SOP): Replication of Base Paper Antenna (Merad et al., IEEE RAST 2026) in CST Microwave Studio

**Reference Paper**: Faiza Merad, Ahmed-Ali Kanoun, Mohammed Amin Rabah, *"A Comparative Simulation Study of a Reconfigurable Graphene-Based Patch Antenna for Ku-Band Space Applications,"* IEEE RAST 2026.  
**Objective**: Build, simulate, and benchmark the exact Ku-band antenna from the paper in CST Microwave Studio—first with standard Copper, then with Multilayer Graphene across chemical potentials ($\mu_c = 0.2\text{ eV} \text{ to } 1.0\text{ eV}$)—to replicate the paper's reported results.  
**Target Frequency**: $11.45 \text{ GHz}$ (Ku-Band)  
**Assigned Team Members**: Project Artemis Engineering Team  

---

## Task Breakdown for Team Members

| Member | Assigned Duty | Deliverable |
| :--- | :--- | :--- |
| **Member 1 (Material Engineer)** | Generate Graphene Kubo data in MATLAB & import into CST | `Graphene_Kubo_KuBand.txt` & CST materials created |
| **Member 2 (CAD Modeler)** | Model Substrate, Ground, Patch, and Microstrip Feed in CST | Geometric model `Ku_Base_Paper.cst` |
| **Member 3 (Simulation Lead)** | Setup Waveguide Port, Boundary Box, and Frequency Sweep | S-parameter ($S_{11}$) & VSWR curves for Copper |
| **Member 4 (Graphene Benchmark)**| Re-assign patch to Graphene ($\mu_c = 0.2, 0.6, 0.8, 1.0\text{ eV}$) | Parameter sweep & comparison curves ($S_{11}$, Gain) |
| **Member 5 (Report & Validation)**| Extract plots, compare against Merad et al., document findings | Comparison report & validation table |

---

## Step 1: Analytical Calculations & Geometric Parameters

According to Merad et al. (IEEE RAST 2026) and microstrip transmission line equations:

### Substrate Parameters:
* **Material**: FR-4 (Lossy)
* **Dielectric Constant ($\varepsilon_r$)**: $4.03$
* **Loss Tangent ($\tan\delta$)**: $0.0027$ (Low-loss grade cited in paper)
* **Thickness ($h$)**: $1.524 \text{ mm}$

### Analytical Dimensions at $f_0 = 11.45\text{ GHz}$:
1. **Patch Width ($W_p$)**:
   $$W_p = \frac{c}{2 f_0 \sqrt{\frac{\varepsilon_r + 1}{2}}} = \frac{300}{2 \times 11.45 \times \sqrt{\frac{4.03 + 1}{2}}} = \mathbf{8.26 \text{ mm}}$$
2. **Effective Dielectric Constant ($\varepsilon_{\text{reff}}$)**:
   $$\varepsilon_{\text{reff}} = \frac{4.03 + 1}{2} + \frac{4.03 - 1}{2}\left(1 + 12 \frac{1.524}{8.26}\right)^{-0.5} \approx \mathbf{3.36}$$
3. **Fringing Length Extension ($\Delta L$)**:
   $$\Delta L = 0.412 \times 1.524 \times \frac{(3.36 + 0.3)\left(\frac{8.26}{1.524} + 0.264\right)}{(3.36 - 0.258)\left(\frac{8.26}{1.524} + 0.8\right)} \approx \mathbf{0.68 \text{ mm}}$$
4. **Physical Patch Length ($L_p$)**:
   $$L_{\text{eff}} = \frac{c}{2 f_0 \sqrt{\varepsilon_{\text{reff}}}} = \frac{300}{2 \times 11.45 \times \sqrt{3.36}} = 7.15 \text{ mm}$$
   $$L_p = L_{\text{eff}} - 2\Delta L = 7.15 - 2(0.68) = \mathbf{5.80 \text{ mm}}$$
5. **$50\,\Omega$ Microstrip Feed Line**:
   * Width ($W_f$): **$3.10 \text{ mm}$** (provides $Z_0 \approx 50\,\Omega$ on $1.524\text{ mm}$ FR-4)
   * Length ($L_f$): **$7.00 \text{ mm}$**
6. **Substrate & Ground Size**:
   * Substrate Width ($W_{\text{sub}}$): **$22.0 \text{ mm}$**
   * Substrate Length ($L_{\text{sub}}$): **$22.0 \text{ mm}$**
   * Thickness: $1.524\text{ mm}$

---

## Step 2: Graphene Kubo Formulation & Material Setup

### 2.1 Physics of the Graphene Layer
In Merad et al., the graphene radiator consists of **$4\text{ atomic layers}$** ($t_{\text{eff}} \approx 1.36\text{ nm}$).  
Its surface conductivity $\sigma_s$ is controlled by the gate chemical potential $\mu_c$:
$$\sigma(\omega) = \frac{-i e^2 k_B T}{\pi \hbar^2 (\omega - i/\tau)} \left[ \frac{\mu_c}{k_B T} + 2 \ln\left( e^{-\mu_c / (k_B T)} + 1 \right) \right]$$

* Relaxation time: $\tau = 1.0 \times 10^{-13}\text{ s}$ ($0.1\text{ ps}$, corresponding to $\Gamma = 0.1\text{ meV}$)
* Temperature: $T = 300\text{ K}$
* Number of layers: $N = 4$ ($\sigma_{4\text{-layer}} = 4 \times \sigma_{\text{single}}$)

### 2.2 Calculated Surface Impedance at $11.45\text{ GHz}$:

| Chemical Potential ($\mu_c$) | Bias Description | Surface Resistance $R_s = \text{Re}(Z_s)$ | Surface Reactance $X_s = \text{Im}(Z_s)$ | Effective Bulk Conductivity $\sigma$ |
| :--- | :--- | :--- | :--- | :--- |
| **$0.2 \text{ eV}$** | Low Bias (Poor Matching) | **$106.10 \ \Omega/\text{sq}$** | $+0.76 \ \Omega/\text{sq}$ | $6.93 \times 10^6 \text{ S/m}$ |
| **$0.4 \text{ eV}$** | Medium-Low Bias | **$53.05 \ \Omega/\text{sq}$** | $+0.38 \ \Omega/\text{sq}$ | $1.39 \times 10^7 \text{ S/m}$ |
| **$0.6 \text{ eV}$** | Moderate Bias | **$35.37 \ \Omega/\text{sq}$** | $+0.25 \ \Omega/\text{sq}$ | $2.08 \times 10^7 \text{ S/m}$ |
| **$0.8 \text{ eV}$** | **Optimal Bias** | **$26.53 \ \Omega/\text{sq}$** | $+0.19 \ \Omega/\text{sq}$ | $2.77 \times 10^7 \text{ S/m}$ |
| **$1.0 \text{ eV}$** | High Bias (Peak Matching)| **$21.22 \ \Omega/\text{sq}$** | $+0.15 \ \Omega/\text{sq}$ | $3.46 \times 10^7 \text{ S/m}$ |

### 2.3 Generating the Graphene Material Files
Run this script in MATLAB or Python to create the tabulated surface impedance files:

```python
# generate_graphene_kubo.py
import numpy as np

e = 1.602e-19
hbar = 1.054e-34
kB = 1.380e-23
T = 300.0
tau = 1e-13
freqs = np.linspace(10e9, 15e9, 101)  # 10 to 15 GHz
omega = 2 * np.pi * freqs

for mu_c_ev in [0.2, 0.6, 0.8, 1.0]:
  mu_c = mu_c_ev * e
  term1 = (-1j * e**2 * kB * T) / (np.pi * hbar**2 * (omega - 1j / tau))
  term2 = mu_c / (kB * T) + 2 * np.log(np.exp(-mu_c / (kB * T)) + 1)
  sigma_4layer = 4 * (term1 * term2)
  Zs = 1.0 / sigma_4layer

  filename = f'Graphene_Ku_{mu_c_ev}eV.txt'
  with open(filename, 'w') as f:
    for f_hz, z in zip(freqs, Zs):
      f.write(f'{f_hz / 1e9:.4f} {z.real:.6f} {z.imag:.6f}\n')
  print(f'Saved {filename}')
```

---

## Step 3: CST Microwave Studio Model Construction

### 3.1 Global Settings:
1. Open CST Microwave Studio $\rightarrow$ **New Template** $\rightarrow$ **MW & RF & Optical** $\rightarrow$ **Antennas (Planar)**.
2. Solver: **Time Domain Solver**.
3. Units: Dimensions = **mm**, Frequency = **GHz**, Time = **ns**.
4. Frequency Range: **Fmin = $10.0\text{ GHz}$**, **Fmax = $15.0\text{ GHz}$**.

### 3.2 Define Materials in CST:
1. **`Substrate_FR4`**:
   * Type: `Normal`
   * Epsilon ($\varepsilon_r$): `4.03`
   * Mue ($\mu_r$): `1.0`
   * Tan Delta: `0.0027` at $11.45\text{ GHz}$.
2. **`Copper_Annealed`**:
   * Use CST Built-in library: `Copper (annealed)` ($\sigma = 5.8 \times 10^7\text{ S/m}$).
3. **`Graphene_Patch_0.8eV`**:
   * Type: `Lossy metal` (or `Opaque Surface Impedance`).
   * Import `Graphene_Ku_0.8eV.txt` (Frequency in GHz, Re(Zs) in Ohm, Im(Zs) in Ohm).
   * Fitting Order: $4$th to $6$th order.

### 3.3 Create CAD Geometry:
1. **Ground Plane**:
   * Brick: `Ground`
   * X: `[-11.0, 11.0]`, Y: `[-11.0, 11.0]`, Z: `[-0.035, 0.0]`
   * Material: `Copper (annealed)`
2. **Substrate**:
   * Brick: `Substrate`
   * X: `[-11.0, 11.0]`, Y: `[-11.0, 11.0]`, Z: `[0.0, 1.524]`
   * Material: `Substrate_FR4`
3. **Radiating Patch**:
   * Brick: `Patch`
   * X: `[-4.13, 4.13]` ($W_p = 8.26\text{ mm}$)
   * Y: `[0.0, 5.80]` ($L_p = 5.80\text{ mm}$)
   * Z: `[1.524, 1.559]` (for Copper, $t = 35\ \mu\text{m}$) OR `[1.524, 1.524]` (for Graphene surface sheet)
   * Material: First assign `Copper (annealed)` (Experiment 1).
4. **Microstrip Feed Line**:
   * Brick: `Feedline`
   * X: `[-1.55, 1.55]` ($W_f = 3.10\text{ mm}$)
   * Y: `[-11.0, 0.0]` ($L_f = 11.0\text{ mm}$)
   * Z: `[1.524, 1.559]`
   * Material: `Copper (annealed)`
   * Boolean Add: Merge `Feedline` with `Patch` if using Copper.

### 3.4 Waveguide Port Setup:
* Position: Face at $Y = -11.0\text{ mm}$.
* Port Coordinates:
  * X: `[-3 * W_f, +3 * W_f]` = `[-9.3, +9.3] mm`
  * Z: `[-0.035, 5 * h]` = `[-0.035, 7.62] mm`
* Excitation: Quasi-TEM mode ($50\,\Omega$).

### 3.5 Field Monitors:
* E-Field & H-Field at $11.45\text{ GHz}$.
* Farfield at $11.45\text{ GHz}$ and $12.0\text{ GHz}$.

---

## Step 4: Step-by-Step Simulation & Experiment Execution

### **Experiment A: Reference Copper Antenna Benchmark**
1. Ensure the patch material is set to `Copper (annealed)`.
2. Run the **Time Domain Solver** with accuracy `-40 dB`.
3. Record:
   * Resonance Frequency ($f_0$): should be near **$11.45\text{ GHz}$**.
   * Return Loss ($S_{11}$): Paper reports **$-25.0\text{ dB}$**.
   * VSWR: Paper reports **$< 1.2$**.
   * Realized Gain / Directivity: Broadside pattern ($+Z$).

### **Experiment B: Graphene Patch Implementation & Thickness Convergence**
1. Change patch material to `Graphene_4layers` at fixed $\mu_c = 0.6\text{ eV}$.
2. Run simulation.
3. Observe how 1, 2, 3, vs 4 layers affect $S_{11}$ (confirm that $< 2$ layers gives poor matching $S_{11} > -10\text{ dB}$, while $\ge 3$ layers stabilizes).

### **Experiment C: Electrical Voltage Reconfigurability ($\mu_c$ Tuning)**
1. Keep 4 layers and perform parameter sweeps for $\mu_c$:
   * Run 1: $\mu_c = 0.2\text{ eV}$
   * Run 2: $\mu_c = 0.6\text{ eV}$
   * Run 3: $\mu_c = 0.8\text{ eV}$
   * Run 4: $\mu_c = 1.0\text{ eV}$
2. Overlay the $S_{11}$ curves:
   * At $\mu_c = 0.8\text{ eV}$, verify resonance locks at **$11.45\text{ GHz}$**.
   * At $\mu_c = 1.0\text{ eV}$, verify $S_{11}$ deepens to **$-28.5\text{ dB}$** (surpassing copper by $3.5\text{ dB}$).
   * Verify the dynamic resonance frequency tuning range of **$\approx 200\text{ MHz}$**.

---

## Step 5: Data Extraction & Validation Checklist

The team must verify that the simulation produces the following exact trends published in Merad et al. (IEEE RAST 2026):

| Check Item | Parameter in Paper | Target Value in Simulation | Verified? (Yes/No) |
| :--- | :--- | :--- | :--- |
| 1 | Substrate Material | FR-4 ($\varepsilon_r = 4.03, h = 1.524\text{ mm}$) | [ ] |
| 2 | Reference Copper $S_{11}$ | $\approx -25.0 \text{ dB}$ at $11.45\text{ GHz}$ | [ ] |
| 3 | Graphene $S_{11}$ ($\mu_c = 0.8\text{ eV}$) | Center frequency exactly $11.45\text{ GHz}$ | [ ] |
| 4 | Graphene $S_{11}$ ($\mu_c = 1.0\text{ eV}$) | $\approx -28.5 \text{ dB}$ ($3.5\text{ dB}$ deeper than Cu) | [ ] |
| 5 | VSWR at $11.45\text{ GHz}$ | $\text{VSWR} < 1.2$ for both Cu and Graphene | [ ] |
| 6 | Voltage Tuning Range | $\Delta f \approx 200 \text{ MHz}$ ($0.2\text{ eV} \rightarrow 1.0\text{ eV}$) | [ ] |
| 7 | Radiation Pattern | Broadside directional ($+Z$), identical beam shape | [ ] |
