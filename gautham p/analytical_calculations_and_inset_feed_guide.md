# Complete Mathematical Formulation & Inset Feed Modeling Guide
## Target Resonance: 11.45 GHz | FR-4 Substrate ($h = 1.524\text{ mm}, \varepsilon_r = 4.03$)

---

## 1. Why the previous direct-edge model failed to match $S_{11} = -25\text{ dB}$

When a microstrip line connects directly to the edge of a patch without an inset notch:
* The radiation resistance at the patch edge ($y = 0$) is:
  $$R_{\text{in}}(0) \approx 280\,\Omega \text{ to } 290\,\Omega$$
* Connecting a $50\,\Omega$ feedline directly to a $288\,\Omega$ impedance gives a reflection coefficient of:
  $$|\Gamma| = \left|\frac{288 - 50}{288 + 50}\right| = \frac{238}{338} \approx 0.704 \implies S_{11} = 20\log_{10}(0.704) \approx \mathbf{-3.05 \text{ dB}}$$
* **Conclusion**: Without an inset notch to reach the $50\,\Omega$ point, more than $50\%$ of the incident power is immediately reflected at the boundary. An **inset feed notch** is mathematically mandatory to achieve the paper's reported **$S_{11} = -25\text{ dB}$**.

---

## 2. Rigorous Analytical Calculations for 11.45 GHz

### Step 1: Patch Width ($W_p$)
To maximize radiation conductance without exciting higher-order modes:
$$W_p = \frac{c}{2 f_0 \sqrt{\frac{\varepsilon_r + 1}{2}}} = \frac{3 \times 10^8}{2 \times (11.45 \times 10^9) \times \sqrt{\frac{4.03 + 1}{2}}} = \frac{300}{22.90 \times \sqrt{2.515}} = \mathbf{8.261 \text{ mm}} \approx \mathbf{8.26 \text{ mm}}$$

### Step 2: Effective Permittivity ($\varepsilon_{\text{reff}}$)
Using Hammerstad's formula for $W/h = 8.261 / 1.524 = 5.42$:
$$\varepsilon_{\text{reff}} = \frac{\varepsilon_r + 1}{2} + \frac{\varepsilon_r - 1}{2}\left[1 + 12\frac{h}{W_p}\right]^{-0.5} = \frac{5.03}{2} + \frac{3.03}{2}\left[1 + 12(0.1845)\right]^{-0.5} = \mathbf{3.3601}$$

### Step 3: Fringing Field Extension ($\Delta L$)
$$\Delta L = 0.412 \cdot h \cdot \frac{(\varepsilon_{\text{reff}} + 0.3)\left(\frac{W_p}{h} + 0.264\right)}{(\varepsilon_{\text{reff}} - 0.258)\left(\frac{W_p}{h} + 0.8\right)} = 0.412 \times 1.524 \times \frac{(3.660)(5.684)}{(3.102)(6.220)} = \mathbf{0.677 \text{ mm}}$$

### Step 4: Physical Patch Length ($L_p$)
$$L_{\text{eff}} = \frac{c}{2 f_0 \sqrt{\varepsilon_{\text{reff}}}} = \frac{300}{2 \times 11.45 \times \sqrt{3.3601}} = \mathbf{7.147 \text{ mm}}$$
$$L_p = L_{\text{eff}} - 2\Delta L = 7.147 - 2(0.677) = \mathbf{5.793 \text{ mm}} \approx \mathbf{5.80 \text{ mm}}$$

### Step 5: $50\,\Omega$ Feedline Width ($W_f$)
For $Z_0 = 50.0\,\Omega$ on FR-4 ($\varepsilon_r = 4.03, h = 1.524\text{ mm}$):
$$\frac{W_f}{h} \approx 2.057 \implies W_f = 2.057 \times 1.524 = \mathbf{3.135 \text{ mm}} \approx \mathbf{3.13 \text{ mm}}$$

### Step 6: Inset Notch Depth ($y_0$) for $50\,\Omega$ Matching
The input resistance varies across the patch length according to the cavity model:
$$R_{\text{in}}(y) = R_{\text{in}}(0) \cos^2\left(\frac{\pi y}{L_p}\right)$$
Given radiation edge resistance $R_{\text{in}}(0) \approx 287.8\,\Omega$:
$$\cos^2\left(\frac{\pi y_0}{L_p}\right) = \frac{50.0}{287.8} = 0.1737 \implies \cos\left(\frac{\pi y_0}{L_p}\right) = 0.4168$$
$$\frac{\pi y_0}{L_p} = \arccos(0.4168) = 1.1406 \text{ rad} \implies y_0 = \frac{1.1406 \times 5.793}{\pi} = \mathbf{2.10 \text{ mm}} \ (\text{Optimal range: } 2.00 - 2.10\text{ mm})$$

### Step 7: Notch Width ($W_{\text{notch}}$)
To prevent capacitive shorting across the feed slot edges, a gap $g = 0.50\text{ mm}$ is set on both sides:
$$W_{\text{notch}} = W_f + 2g = 3.13 + 2(0.50) = \mathbf{4.13 \text{ mm}}$$

---

## 3. Updated Parameter Table

| Parameter Name | Value | Unit | Description |
| :--- | :--- | :--- | :--- |
| **`f0`** | `11.45` | `GHz` | Resonant center frequency |
| **`fmin`** | `10.0` | `GHz` | Sweep minimum frequency |
| **`fmax`** | `15.0` | `GHz` | Sweep maximum frequency |
| **`eps_r`** | `4.03` | — | FR-4 dielectric constant |
| **`tan_d`** | `0.0027` | — | FR-4 loss tangent |
| **`h_sub`** | `1.524` | `mm` | Substrate thickness |
| **`W_sub`** | `24.0` | `mm` | Substrate width |
| **`L_sub`** | `24.0` | `mm` | Substrate length |
| **`W_p`** | `8.26` | `mm` | Radiating patch width |
| **`L_p`** | `5.80` | `mm` | Radiating patch length |
| **`W_f`** | `3.13` | `mm` | $50\,\Omega$ microstrip line width |
| **`y0`** | `2.05` | `mm` | **Inset feed notch depth** |
| **`g_notch`** | `0.50` | `mm` | Inset notch side gap |
| **`W_notch`** | `4.13` | `mm` | Total notch cutout width ($W_f + 2g$) |
| **`t_copper`** | `0.035` | `mm` | Copper thickness ($35\ \mu\text{m}$) |
| **`t_ground`** | `0.035` | `mm` | Ground copper thickness |
| **`port_k_x`** | `3.0` | — | Port width factor ($3 \times W_f$) |
| **`port_k_z`** | `5.0` | — | Port height factor ($5 \times h$) |

---

## 4. Modeling Steps in CST with Inset Feed

### Step A: Substrate & Ground
* **`ground`**: $X \in [-12, 12]$, $Y \in [-12, 12]$, $Z \in [-0.035, 0]$ (Copper)
* **`substrate`**: $X \in [-12, 12]$, $Y \in [-12, 12]$, $Z \in [0, 1.524]$ (`Substrate_FR4`)

### Step B: The Patch with Inset Cutout
1. Create solid patch brick:
   * **Name**: `patch`
   * **X**: `[-W_p/2, W_p/2]` ($[-4.13, 4.13]$)
   * **Y**: `[0, L_p]` ($[0, 5.80]$)
   * **Z**: `[h_sub, h_sub + t_copper]`
   * **Material**: `Copper (annealed)`
2. Create notch brick:
   * **Name**: `notch`
   * **X**: `[-W_notch/2, W_notch/2]` ($[-2.065, 2.065]$)
   * **Y**: `[0, y0]` ($[0, 2.05]$)
   * **Z**: `[h_sub, h_sub + t_copper]`
   * **Material**: `Vacuum`
3. **Boolean Subtract**:
   * Select `patch` $\rightarrow$ **Boolean** $\rightarrow$ **Subtract** $\rightarrow$ click `notch` $\rightarrow$ press **Enter**.
   * The notch cutout is now formed inside the radiating patch.

### Step C: Feedline Extending into Inset
Create the microstrip feedline brick:
* **Name**: `feedline`
* **X**: `[-W_f/2, W_f/2]` ($[-1.565, 1.565]$)
* **Y**: `[-L_sub/2, y0]` ($[-12.0, 2.05]$)
* **Z**: `[h_sub, h_sub + t_copper]`
* **Material**: `Copper (annealed)`

### Step D: Boolean Add
* Select `patch` $\rightarrow$ **Boolean** $\rightarrow$ **Add** $\rightarrow$ click `feedline` $\rightarrow$ press **Enter**.
* The feedline is now connected at the $50\,\Omega$ impedance point ($y = y_0 = 2.05\text{ mm}$).

### Step E: Waveguide Port
* Normal to $Y$ at $Y = -L_{\text{sub}}/2$ ($-12\text{ mm}$)
* **X**: `[-port_k_x * W_f, +port_k_x * W_f]` ($[-9.39, +9.39]$)
* **Z**: `[-t_ground, h_sub + port_k_z * h_sub]` ($[-0.035, 9.144]$)
* Mode: 1 (Quasi-TEM, $\approx 50\,\Omega$).

---

## 5. Expected Performance
* **Resonant Frequency**: **$11.45 \text{ GHz}$**
* **$S_{11}$**: **$\mathbf{-25.0 \text{ dB}}$ to $\mathbf{-30.0 \text{ dB}}$** (matching the paper)
* **VSWR**: **$\mathbf{< 1.15}$** at $11.45\text{ GHz}$
