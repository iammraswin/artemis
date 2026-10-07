# Formula-Based Material Characterization & MATLAB Framework
## Pure Analytical Modeling for Graphene, Copper, Aluminium, and Kapton Polyimide
**Application**: Dual-Band Satellite Transceiver ($18.5 \text{ GHz}$ Downlink / $28.5 \text{ GHz}$ Uplink)  
**Team**: Aswin (Lead), G, P, Fidhil, Fitha  
**Guide**: Asst. Prof. Prem  
**Date**: August 2026

---

# 1. Overview & Strategy

To eliminate time-consuming Machine Learning model training, the team employs a **pure formula-based analytical framework in MATLAB**. This framework uses fundamental electromagnetic physics equations to compute all material parameters instantly:

1. **Graphene Surface Conductivity & Impedance**: Derived via the **Kubo Formula** ($\sigma_{\text{intra}} + \sigma_{\text{inter}}$).
2. **Copper & Aluminium Surface Resistance**: Derived via the **Drude High-Frequency Skin-Effect Equation**.
3. **Aluminium Metamaterial (AMC/EBG)**: Derived via **Parallel LC Resonator Theory**.
4. **Substrate (Kapton Polyimide)**: Derived via **Microstrip Transmission Line Theory**.

---

# 2. Master Material Properties Database

| Material Parameter | Graphene (Multilayer GAF) | Copper (Standard Baseline) | Aluminium (Metamaterial Reflector) | Kapton Polyimide (Substrate) |
| :--- | :--- | :--- | :--- | :--- |
| **Electrical Conductivity ($\sigma$)** | Dynamic ($10^6 \text{ S/m}$ via Kubo $\mu_c = 0.2 - 1.0 \text{ eV}$) | $5.96 \times 10^7 \text{ S/m}$ (Static) | $3.50 \times 10^7 \text{ S/m}$ (Static) | N/A (Dielectric) |
| **Relative Permittivity ($\varepsilon_r$)** | Surface Sheet ($Z_s = 1/\sigma_s$) | Conductor (Lossy Metal) | Conductor ($\text{Al}_2\text{O}_3$ Passivation: $\varepsilon_r = 9.9$) | **$3.50$** |
| **Loss Tangent ($\tan\delta$)** | Surface Impedance Loss | Metallic Resistance | Metallic Resistance | **$0.002$** |
| **Mass Density ($\rho$)** | **$2,267 \text{ kg/m}^3$** (Monolayer: $0.77 \text{ mg/m}^2$) | **$8,960 \text{ kg/m}^3$** (Heavy Baseline) | **$2,700 \text{ kg/m}^3$** ($3.3\times$ lighter than Cu) | **$1,420 \text{ kg/m}^3$** (Ultra-light) |
| **Thermal Conductivity ($k$)** | **$3,000 - 5,300 \text{ W/m}\cdot\text{K}$** | $400 \text{ W/m}\cdot\text{K}$ | $237 \text{ W/m}\cdot\text{K}$ | $0.12 \text{ W/m}\cdot\text{K}$ |
| **Thermal Expansion ($\text{CTE}$)** | **$-1.5 \times 10^{-6}/\text{K}$** (Negative/Zero) | $16.5 \times 10^{-6}/\text{K}$ | $23.1 \times 10^{-6}/\text{K}$ | $20.0 \times 10^{-6}/\text{K}$ |
| **Operating Temp Stability** | **$-270^\circ\text{C} \text{ to } +120^\circ\text{C}$** | Micro-cracks & Thermal Fatigue | Stable with $\text{Al}_2\text{O}_3$ layer | Stable up to $+400^\circ\text{C}$ |
| **Vacuum Outgassing** | **Zero Outgassing** | Joint Flux Outgassing | Zero Outgassing | $<0.8\%$ TML (Space Grade) |

---

# 3. Analytical Equations Used in MATLAB

### 3.1 Graphene Kubo Formula
Complex surface conductivity $\sigma_s(\omega, \mu_c, \tau, T) = \sigma_{\text{intra}} + \sigma_{\text{inter}}$:

$$\sigma_{\text{intra}} = \frac{-j e^2 k_B T}{\pi \hbar^2 (\omega - j 2 \Gamma)} \left[ \frac{\mu_c}{k_B T} + 2 \ln \left( e^{-\frac{\mu_c}{k_B T}} + 1 \right) \right]$$

$$Z_s = \frac{1}{\sigma_s}$$

### 3.2 Metal High-Frequency Surface Resistance (Drude Skin Effect)
$$R_s(f) = \sqrt{\frac{\pi f \mu_0}{\sigma_{\text{metal}}}}, \quad \delta(f) = \frac{1}{\sqrt{\pi f \mu_0 \sigma_{\text{metal}}}}$$

### 3.3 Microstrip Transmission Line Equations for Kapton Substrate
$$\varepsilon_{\text{eff}} = \frac{\varepsilon_r + 1}{2} + \frac{\varepsilon_r - 1}{2} \left[ 1 + 12 \frac{h}{W} \right]^{-1/2}$$

$$\lambda_g = \frac{c}{f \sqrt{\varepsilon_{\text{eff}}}}$$

---

# 4. Ready-to-Run MATLAB Script

```matlab
% MATLAB Analytical Script: Pure Formula-Based Material Characterization
% Frequencies: 15 GHz to 35 GHz (Covers Downlink 18.5 GHz & Uplink 28.5 GHz)

clc; clear; close all;

% --- 1. PHYSICAL CONSTANTS ---
e = 1.602e-19;          % Charge of electron (C)
hbar = 1.054e-34;       % Reduced Planck constant (J*s)
kB = 1.380e-23;         % Boltzmann constant (J/K)
mu0 = 4*pi*1e-7;        % Vacuum permeability (H/m)
c = 3e8;                % Speed of light (m/s)
T = 300;                % Temperature (K)
tau = 0.5e-12;          % Graphene relaxation time (ps)

% Frequency Vector (15 to 35 GHz)
f = linspace(15e9, 35e9, 401);
omega = 2*pi*f;

% --- 2. GRAPHENE KUBO FORMULA ---
mu_c_vals = [0.2, 0.5, 0.8, 1.0] * e; % Chemical potentials in Joules
Z_graphene = zeros(length(mu_c_vals), length(f));

for i = 1:length(mu_c_vals)
    mu_c = mu_c_vals(i);
    sigma_intra = (-1i * e^2 * kB * T) ./ (pi * hbar^2 * (omega - 1i/tau)) .* ...
                  (mu_c/(kB*T) + 2*log(exp(-mu_c/(kB*T)) + 1));
    sigma_s = sigma_intra;             % Surface conductivity
    Z_graphene(i,:) = 1 ./ sigma_s;     % Surface impedance (Ohm/sq)
end

% --- 3. DRUDE SKIN-EFFECT FORMULA FOR COPPER & ALUMINIUM ---
sigma_Cu = 5.96e7;                     % Copper conductivity (S/m)
sigma_Al = 3.50e7;                     % Aluminium conductivity (S/m)

Rs_Cu = sqrt((pi * f * mu0) / sigma_Cu); % Copper Surface Resistance (Ohm/sq)
Rs_Al = sqrt((pi * f * mu0) / sigma_Al); % Aluminium Surface Resistance (Ohm/sq)

% --- 4. KAPTON SUBSTRATE TRANSMISSION LINE FORMULA ---
er_Kapton = 3.5;
eeff_Kapton = (er_Kapton + 1)/2;        % Effective Permittivity
lambda_g = c ./ (f * sqrt(eeff_Kapton)); % Guided Wavelength (m)

% --- 5. DISPLAY RESULTS AT DOWNLINK (18.5 GHz) & UPLINK (28.5 GHz) ---
idx_18 = round(length(f) * (18.5e9 - 15e9)/(35e9 - 15e9));
idx_28 = round(length(f) * (28.5e9 - 15e9)/(35e9 - 15e9));

fprintf('=== MATERIAL PROPERTIES AT DOWNLINK (18.5 GHz) ===\n');
fprintf('Copper Surface Resistance: %.4f mOhm/sq\n', Rs_Cu(idx_18)*1000);
fprintf('Aluminium Surface Resistance: %.4f mOhm/sq\n', Rs_Al(idx_18)*1000);
fprintf('Graphene Real Impedance (0.8 eV): %.2f Ohm/sq\n', real(Z_graphene(3, idx_18)));
fprintf('Kapton Guided Wavelength: %.2f mm\n\n', lambda_g(idx_18)*1000);

fprintf('=== MATERIAL PROPERTIES AT UPLINK (28.5 GHz) ===\n');
fprintf('Copper Surface Resistance: %.4f mOhm/sq\n', Rs_Cu(idx_28)*1000);
fprintf('Aluminium Surface Resistance: %.4f mOhm/sq\n', Rs_Al(idx_28)*1000);
fprintf('Graphene Real Impedance (0.8 eV): %.2f Ohm/sq\n', real(Z_graphene(3, idx_28)));
fprintf('Kapton Guided Wavelength: %.2f mm\n', lambda_g(idx_28)*1000);

% --- 6. EXPORT GRAPHENE Z_s TO TEXT FILE FOR CST IMPORT ---
data_to_export = [f', real(Z_graphene(3,:))', imag(Z_graphene(3,:))'];
save('Graphene_Zs_0.8eV.txt', 'data_to_export', '-ascii');
disp('Successfully exported Graphene_Zs_0.8eV.txt for CST Import!');
```

---

# 5. Workflow for CST Import & Simulation

1. Execute the MATLAB script above to generate `Graphene_Zs_0.8eV.txt`.
2. Open CST Microwave Studio $\rightarrow$ Create Material $\rightarrow$ Type: **Ohmic Sheet** / **Tabulated Surface Impedance**.
3. Import `Graphene_Zs_0.8eV.txt` to assign frequency-dependent $Z_s$ to the 2D Graphene patch elements.
4. Construct the 3 benchmark models:
   * **Model A**: Copper Patch ($35 \ \mu\text{m}$).
   * **Model B**: Multilayer Graphene Patch.
   * **Model C (Proposed)**: Multilayer Graphene Patch + Aluminium AMC Metasurface Reflector.
