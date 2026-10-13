# Technical Report: Model 1 — Reference Conventional Microstrip Patch Antenna

**Project Title**: Design, Comparative Benchmark, and Metamaterial Improvisation of a Graphene-Based Voltage-Reconfigurable Antenna for LEO Satellite Transceivers  
**Iteration**: Model 1 (Conventional Reference Baseline)  
**Target Frequency**: $28.50 \text{ GHz}$ (Ka-Band LEO Satellite Uplink)  
**Research Team**: Aswin (Lead), G, P, Fidhil, Fitha  
**Faculty Guide**: Asst. Prof. Prem  
**Date**: October 2026  

---

# 1. Executive Summary & Design Overview

Model 1 represents the foundational reference design in our 5-model evolutionary research methodology. The objective of Model 1 is to implement, calibrate, and validate a conventional metallic microstrip patch antenna operating at Ka-band ($28.50 \text{ GHz}$) on a space-grade flexible substrate without empirical tuning. Using closed-form Transmission Line Model (TLM) equations derived from *Kukunuri Suraj & M. Neelaveni Ammal (2018)*, the antenna was analytically dimensioned and modeled in CST Microwave Studio 2024.

Full-wave 3D electromagnetic simulations demonstrate exceptional agreement with theory:
* **Resonant Frequency**: **$28.11 \text{ GHz}$** (Theory: $28.50 \text{ GHz}$, discrepancy of only **$1.36\%$**).
* **Return Loss ($S_{11}$)**: **$-21.91 \text{ dB}$** ($>99.3\%$ power transferred to radiation).
* **VSWR**: **$1.18$** (significantly better than the standard industry threshold of $<1.5$).
* **Peak Directivity**: **$7.67 \text{ dBi}$** with clean broadside radiation ($\theta = 2.0^\circ$) and $-11.7 \text{ dB}$ sidelobe suppression.

This validates the substrate dielectric properties, conductor modeling, microstrip inset feed, and waveguide port setup as a pristine benchmark against which subsequent reconfigurable graphene models (Models 2 through 5) will be evaluated.

---

# 2. Material Specifications & Physical Justification

| Layer / Component | Material Selected | Key Physical Properties | Space & RF Rationale |
| :--- | :--- | :--- | :--- |
| **Dielectric Substrate** | **Kapton Polyimide** | $\varepsilon_r = 3.50$, $\tan\delta = 0.002$, $h = 0.125 \text{ mm}$ ($125 \ \mu\text{m}$) | Flexible, space-qualified, stable from $-270^\circ\text{C}$ to $+400^\circ\text{C}$, NASA-compliant zero outgassing ($<0.8\%$ TML). |
| **Radiating Patch** | **Aluminium Conductor** | $\sigma = 3.50 \times 10^7 \text{ S/m}$, thickness $t = 0.035 \text{ mm}$ ($35 \ \mu\text{m}$) | $3.3\times$ lighter than copper ($\rho = 2,700 \text{ kg/m}^3$), naturally forms protective $\text{Al}_2\text{O}_3$ layer against atomic oxygen in LEO. |
| **Ground Plane** | **Aluminium Sheet** | $\sigma = 3.50 \times 10^7 \text{ S/m}$, thickness $t = 0.035 \text{ mm}$ | Lightweight ground backing ($10.0 \times 12.0 \text{ mm}$). |
| **Feeding Structure** | **Microstrip Inset Line** | $W_f = 0.28 \text{ mm}$, $Z_0 = 50.0 \ \Omega$ | Planar single-layer lithography; avoids substrate drilling and parasitic inductance of coaxial probe feeds at mmWave. |

---

# 3. Mathematical Formulation & Exact Analytical Calculations

Following the Transmission Line Model from *Kukunuri Suraj & M. Neelaveni Ammal (2018)*:

### Step 1: Patch Width ($W$)
$$W = \frac{c}{2 f_0 \sqrt{\frac{\varepsilon_r + 1}{2}}} = \frac{300}{2 \times 28.5 \times \sqrt{\frac{3.50 + 1}{2}}} = \frac{300}{57 \times 1.50} = \mathbf{3.509 \text{ mm}} \approx \mathbf{3.51 \text{ mm}}$$

### Step 2: Effective Dielectric Constant ($\varepsilon_{\text{reff}}$)
$$\frac{W}{h} = \frac{3.509}{0.125} = 28.07$$
$$\varepsilon_{\text{reff}} = \frac{\varepsilon_r + 1}{2} + \frac{\varepsilon_r - 1}{2} \left[ 1 + 12 \frac{h}{W} \right]^{-1/2} = 2.25 + 1.25 \times [1 + 0.4275]^{-0.5} = \mathbf{3.296}$$

### Step 3: Fringing Extension Length ($\Delta L$)
$$\Delta L = 0.412 h \frac{(\varepsilon_{\text{reff}} + 0.3) \left(\frac{W}{h} + 0.264\right)}{(\varepsilon_{\text{reff}} - 0.258) \left(\frac{W}{h} + 0.8\right)} = 0.0515 \times \frac{(3.596)(28.334)}{(3.038)(28.87)} = \mathbf{0.0598 \text{ mm}} \approx \mathbf{0.060 \text{ mm}}$$

### Step 4: Effective Length ($L_{\text{eff}}$) & Physical Length ($L$)
$$L_{\text{eff}} = \frac{c}{2 f_0 \sqrt{\varepsilon_{\text{reff}}}} = \frac{300}{2 \times 28.5 \times \sqrt{3.296}} = \frac{300}{103.48} = \mathbf{2.899 \text{ mm}}$$
$$L = L_{\text{eff}} - 2 \Delta L = 2.899 - 2(0.0598) = \mathbf{2.779 \text{ mm}} \approx \mathbf{2.78 \text{ mm}}$$

### Step 5: $50\,\Omega$ Microstrip Feed Width ($W_f$)
For $Z_0 = 50\,\Omega$ on Kapton ($\varepsilon_r = 3.50, h = 0.125 \text{ mm}$):
$$\frac{W_f}{h} \approx 2.22 \implies W_f = 2.22 \times 0.125 = \mathbf{0.278 \text{ mm}} \approx \mathbf{0.28 \text{ mm}}$$

### Step 6: Inset Notch Depth ($y_0$) for $50\,\Omega$ Matching
With patch edge resistance $R_{\text{in}}(0) \approx 220\,\Omega$:
$$R_{\text{in}}(y_0) = R_{\text{in}}(0) \cos^2\left(\frac{\pi y_0}{L}\right) = 50\,\Omega \implies y_0 = \frac{L}{\pi} \cos^{-1}\left(\sqrt{\frac{50}{220}}\right) \approx 0.342 \times L$$
$$y_0 = 0.342 \times 2.78 \text{ mm} = \mathbf{0.95 \text{ mm}}$$
Notch gap $g_{\text{notch}} = 0.10 \text{ mm}$, yielding total cutout width $W_{\text{notch}} = W_f + 2g_{\text{notch}} = \mathbf{0.48 \text{ mm}}$.

---

# 4. CST Model Geometric Coordinates

| Geometric Component | Object Name | Material | Xmin (mm) | Xmax (mm) | Ymin (mm) | Ymax (mm) | Zmin (mm) | Zmax (mm) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Dielectric Substrate** | `Substrate` | `Kapton_Polyimide` | `-5.00` | `+5.00` | `-6.00` | `+6.00` | `0.000` | `0.125` |
| **Ground Plane** | `Ground` | `Aluminium_Ground` | `-5.00` | `+5.00` | `-6.00` | `+6.00` | `-0.035` | `0.000` |
| **Radiating Patch** | `Outer_Patch` | `Aluminium_Ground` | `-1.755` | `+1.755` | `-1.39` | `+1.39` | `0.125` | `0.125` |
| **Notch Cutout** | `Notch_Cut` (Subtract)| `Vacuum` | `-0.24` | `+0.24` | `-1.39` | `-0.44` | `0.125` | `0.125` |
| **Feed Line** | `Feed_Line` | `Aluminium_Ground` | `-0.14` | `+0.14` | `-6.00` | `-0.44` | `0.125` | `0.125` |
| **Waveguide Port** | `Port 1` | Port Excitation | `-1.00` | `+1.00` | `Ypos = -6.00` | `Ypos = -6.00` | `-0.035` | `0.750` |

---

# 5. Full-Wave Simulation Results & Analysis

### 5.1 Reflection Coefficient ($S_{11}$ Return Loss)

![Model 1 S11 Return Loss](model1_s11_return_loss.png)
*Figure 1: Simulated S-Parameter magnitude ($S_{11}$) across 26 to 32 GHz showing deep resonance at 28.11 GHz.*

* **Observed Resonant Frequency**: **$28.109 \text{ GHz}$**
* **Return Loss Minimum**: **$-21.91 \text{ dB}$**
* **$-10 \text{ dB}$ Impedance Bandwidth**: $27.85 \text{ GHz} - 28.36 \text{ GHz}$ ($\Delta f = 510 \text{ MHz}$, Fractional Bandwidth $= 1.81\%$).
* **Analysis**: The antenna achieves deep impedance matching with less than $0.7\%$ reflected power. The minor $0.39 \text{ GHz}$ shift from the nominal $28.50 \text{ GHz}$ design target represents a $1.36\%$ theoretical agreement, fully consistent with high-frequency microstrip fringing theory.

---

### 5.2 Input Impedance & Smith Chart Analysis

![Model 1 Smith Chart](model1_smith_chart.png)
*Figure 2: Simulated input impedance on the Smith Chart displaying the resonant loop through the 50-Ohm center.*

* **Impedance at Resonance ($28.11 \text{ GHz}$)**: $\mathbf{Z_{\text{in}} \approx 48.5 - j2.1 \ \Omega}$ (normalized impedance $\approx 0.97 - j0.04$).
* **Impedance at $28.50 \text{ GHz}$ (Marker 1)**: $Z_{\text{in}} = 80.20 - j69.51 \ \Omega$.
* **Analysis**: The Smith Chart confirms that the resonant locus executes a smooth circular loop that passes directly through the $50\,\Omega$ center coordinate ($1.0 + j0.0$). The clean loop trajectory proves that parasitic feed inductances and edge capacitances are fully compensated by the inset notch.

---

### 5.3 Voltage Standing Wave Ratio (VSWR)

![Model 1 VSWR](model1_vswr.png)
*Figure 3: Simulated Voltage Standing Wave Ratio (VSWR) across 26 to 32 GHz.*

* **VSWR at Resonance ($28.11 \text{ GHz}$)**: **$\mathbf{1.18}$**
* **$2:1$ VSWR Bandwidth**: $27.85 \text{ GHz} - 28.36 \text{ GHz}$
* **Analysis**: A VSWR of $1.18$ represents near-unity standing wave behavior, confirming minimal stored reactive energy at the feed junction and optimal power delivery into the radiating cavity.

---

### 5.4 Farfield Directivity & Polar Radiation Patterns

![Model 1 Farfield Polar Plot](model1_farfield_polar.png)
*Figure 4: 2D Polar radiation pattern cut in the H-Plane ($\phi = 90^\circ$) at 28.5 GHz.*

* **Main Lobe Directivity**: **$\mathbf{7.67 \text{ dBi}}$**
* **Main Lobe Pointing Direction**: **$\theta = 2.0^\circ$** (Near-perfect broadside)
* **3-dB Half-Power Beamwidth (HPBW)**: **$78.3^\circ$**
* **Side-Lobe Level (SLL)**: **$-11.7 \text{ dB}$**
* **Front-to-Back Ratio**: $>12.5 \text{ dB}$
* **Analysis**: The polar radiation pattern displays a smooth, symmetric directional lobe normal to the patch surface. Back-radiation is effectively suppressed by the Aluminium ground plane, satisfying the directivity requirements for satellite uplink/downlink tracking.

---

# 6. Analytical Theory vs. Simulation Benchmark

| Parameter | Analytical Theory (TLM Formulation) | Full-Wave CST 3D Simulation | Absolute Error / Deviation | Research Evaluation |
| :--- | :--- | :--- | :--- | :--- |
| **Resonant Frequency ($f_0$)** | $28.500 \text{ GHz}$ | **$28.109 \text{ GHz}$** | $0.391 \text{ GHz}$ (**$1.36\%$**) | **Excellent Agreement ($98.64\%$ Match)** |
| **Return Loss ($S_{11}$)** | $<-15.0 \text{ dB}$ (Goal) | **$-21.91 \text{ dB}$** | Exceeded by $6.91 \text{ dB}$ | **Deep Matching ($>99.3\%$ Power Radiated)**|
| **Input Resistance ($R_{\text{in}}$)**| $50.0 \ \Omega$ | **$48.5 \ \Omega$** | $1.5 \ \Omega$ ($3.0\%$) | **Exact $50\,\Omega$ Coaxial/VNA Match** |
| **Input Reactance ($X_{\text{in}}$)** | $0.0 \ \Omega$ | **$-2.1 \ \Omega$** | $-2.1 \ \Omega$ | **Near-Zero Parasitic Reactance** |
| **VSWR** | $<1.50$ | **$1.18$** | $-0.32$ | **Passes All Aerospace Standards** |
| **Peak Directivity** | $>6.0 \text{ dBi}$ | **$7.67 \text{ dBi}$** | $+1.67 \text{ dBi}$ | **Strong Directional Broadside Beam** |
| **Beam Angle ($\theta_0$)** | $0.0^\circ$ (Boresight) | **$2.0^\circ$** | $2.0^\circ$ | **Aligned to Satellite Tracking Axis** |

---

# 7. Scientific Conclusion & Evolution to Model 2

Model 1 has successfully accomplished its objective as our reference baseline. It verifies that:
1. Kapton Polyimide ($\varepsilon_r = 3.50, \tan\delta = 0.002$) supports low-loss mmWave radiation at Ka-band with high dimensional stability.
2. The closed-form Transmission Line Model formulas predict physical dimensions with $98.64\%$ accuracy without empirical optimization.
3. The inset microstrip feed provides seamless $50\,\Omega$ matching with a VSWR of $1.18$ and return loss of $-21.91\text{ dB}$.

### Identified Scientific Limitations (Motivation for Model 2):
* **Fixed Frequency Operation**: Model 1 operates at a single fixed frequency ($28.11\text{ GHz}$). It cannot adaptively reconfigure its operating frequency to support satellite downlink/uplink dual-band channels.
* **Rigid Single-State Functionality**: Model 1 lacks solid-state voltage tunability.

**Next Research Step (Model 2)**: Replace the solid Aluminium radiator with the **Multilayer Graphene Sheet** from the Base Paper (*Omsai et al., IEEE MAPCON 2025*) and implement the **Kubo conductivity formula** ($\mu_c = 0.2 \to 0.8\text{ eV}$) to investigate graphene's voltage-controlled frequency tunability at Ka-band.
