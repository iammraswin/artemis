# CST Microwave Studio Parameter List & Import Files
## Base Paper: Merad et al. (IEEE RAST 2026) — Ku-Band ($11.45\text{ GHz}$) Antenna

This document provides the parameter list for creating the base paper antenna model in CST Microwave Studio.

---

## 1. Quick Master Parameter Table

| Parameter Name | Value | Unit | Description / Formula |
| :--- | :--- | :--- | :--- |
| **`f0`** | `11.45` | `GHz` | Resonant center frequency |
| **`fmin`** | `10.0` | `GHz` | Sweep minimum frequency |
| **`fmax`** | `15.0` | `GHz` | Sweep maximum frequency |
| **`eps_r`** | `4.03` | — | Relative permittivity of FR-4 substrate |
| **`tan_d`** | `0.0027` | — | Dielectric loss tangent of FR-4 |
| **`h_sub`** | `1.524` | `mm` | Substrate thickness ($60\text{ mils}$) |
| **`W_sub`** | `22.0` | `mm` | Substrate width ($X$-span: $-11$ to $+11$) |
| **`L_sub`** | `22.0` | `mm` | Substrate length ($Y$-span: $-11$ to $+11$) |
| **`W_p`** | `8.26` | `mm` | Radiating patch width |
| **`L_p`** | `5.80` | `mm` | Radiating patch length |
| **`t_copper`** | `0.035` | `mm` | Copper foil thickness ($35\ \mu\text{m}$) |
| **`t_graphene`** | `0.00000136` | `mm` | 4-layer graphene thickness ($1.36\text{ nm}$) |
| **`W_f`** | `3.10` | `mm` | $50\,\Omega$ microstrip line width |
| **`L_f`** | `11.0` | `mm` | Feedline length from edge to patch |
| **`t_ground`** | `0.035` | `mm` | Ground plane thickness |
| **`port_k_x`** | `3.0` | — | Waveguide port horizontal multiplier ($3 \times W_f$) |
| **`port_k_z`** | `5.0` | — | Waveguide port vertical multiplier ($5 \times h_{\text{sub}}$) |
| **`mu_c`** | `0.8` | `eV` | Graphene chemical potential state ($0.2 - 1.0$) |

---

## 2. Brick Geometry Coordinates in CST

When creating the 3D shapes (bricks) in CST, use these coordinate definitions:

### 1. Ground Plane (`Ground`)
* **Material**: `Copper (annealed)`
* **Xmin**: `-W_sub/2` | **Xmax**: `W_sub/2`
* **Ymin**: `-L_sub/2` | **Ymax**: `L_sub/2`
* **Zmin**: `-t_ground` | **Zmax**: `0`

### 2. Substrate (`Substrate`)
* **Material**: `Substrate_FR4` ($\varepsilon_r = 4.03, \tan\delta = 0.0027$)
* **Xmin**: `-W_sub/2` | **Xmax**: `W_sub/2`
* **Ymin**: `-L_sub/2` | **Ymax**: `L_sub/2`
* **Zmin**: `0` | **Zmax**: `h_sub`

### 3. $50\,\Omega$ Microstrip Feed Line (`Feedline`)
* **Material**: `Copper (annealed)`
* **Xmin**: `-W_f/2` | **Xmax**: `W_f/2`
* **Ymin**: `-L_sub/2` | **Ymax**: `0`
* **Zmin**: `h_sub` | **Zmax**: `h_sub + t_copper`

### 4. Radiating Patch (`Patch`)
* **For Copper Benchmark (Experiment A)**:
  * Material: `Copper (annealed)`
  * **Xmin**: `-W_p/2` | **Xmax**: `W_p/2`
  * **Ymin**: `0` | **Ymax**: `L_p`
  * **Zmin**: `h_sub` | **Zmax**: `h_sub + t_copper`
  * *Tip: Boolean Add (`Feedline` + `Patch`)*
* **For Graphene Benchmark (Experiment B & C)**:
  * Material: `Graphene_Patch_0.8eV` (Tabulated Surface Impedance)
  * **Xmin**: `-W_p/2` | **Xmax**: `W_p/2`
  * **Ymin**: `0` | **Ymax**: `L_p`
  * **Zmin**: `h_sub` | **Zmax**: `h_sub` (Zero thickness sheet) or `h_sub + t_graphene`

### 5. Waveguide Port (`Port 1`)
* **Plane**: Normal to $Y$ (at $Y = -L_{\text{sub}}/2$)
* **Xmin**: `-port_k_x * W_f` | **Xmax**: `port_k_x * W_f` ($[-9.3, +9.3]\text{ mm}$)
* **Zmin**: `-t_ground` | **Zmax**: `h_sub + port_k_z * h_sub` ($[-0.035, +9.144]\text{ mm}$)

---

## 3. How to Load Automatically into CST (Two Easy Methods)

### Method A: One-Click VBA Macro (Fastest)
1. Open CST Studio Suite and create your planar antenna project.
2. In the top ribbon, go to **Home** $\rightarrow$ **Macros** $\rightarrow$ **Open Macro...** (or press `Alt + F11`).
3. Browse and select:
   `c:\Users\Aswin\Local Drive\artemis\gautham p\load_cst_parameters.bas`
4. Click **Run**.
5. All 17 parameters will appear in your **Parameter List** window.

### Method B: Manual Copy-Paste
1. Look at the **Parameter List** dock window at the bottom of CST.
2. Click on the first row under **Name**, type the parameter name, and enter the value.
