# Comprehensive Guide: Defining Project Artemis Materials in CST Studio Suite

**Project Title**: Design, Comparative Benchmark, and Metamaterial Improvisation of a Graphene-Based Voltage-Reconfigurable Antenna for LEO Satellite Transceivers  
**Target Spectrum**: Ka-Band ($18.50 \text{ GHz}$ Downlink / $28.50 \text{ GHz}$ Uplink; Sweep Range: $15.0 - 35.0 \text{ GHz}$)  
**Research Team**: Aswin (Lead), G, P, Fidhil, Fitha | **Faculty Guide**: Asst. Prof. Prem  
**Target Environment**: CST Studio Suite (CST Microwave Studio 2022 / 2023 / 2024 / 2025)  

---

## 1. Master Material Specifications Summary

The Artemis satellite transceiver antenna architecture employs five primary materials across its conventional baseline (Model 1), baseline graphene radiator (Model 2), and advanced metamaterial/cross-slot models (Models 3–5).

| Material Name | CST Material Type | Electromagnetic Parameters | Density ($\rho$) | Space & RF Function |
| :--- | :--- | :--- | :--- | :--- |
| **Kapton_Polyimide** | **Normal** (Dielectric) | $\varepsilon_r = 3.50$, $\tan\delta = 0.002$ | $1,420 \text{ kg/m}^3$ | Ultra-light flexible substrate ($h = 125 \ \mu\text{m}$); NASA low-outgassing ($<0.8\%$ TML). |
| **Aluminium** (`Aluminium_ground`) | **Lossy metal** | $\sigma = 3.50 \times 10^7 \text{ S/m}$, $\mu_r = 1.0$ | $2,700 \text{ kg/m}^3$ | Lightweight ground plane ($35 \ \mu\text{m}$), $50\,\Omega$ feed line, and AMC reflector ($3.3\times$ lighter than Cu). |
| **Graphene_0.8eV** | **Lossy metal** (Tabulated Surface Impedance) | Dynamic Kubo model ($R_s \approx 21.22 \ \Omega/\text{sq}$ at $28.5 \text{ GHz}$, $\mu_c = 0.8 \text{ eV}$) | $2,267 \text{ kg/m}^3$ | Reconfigurable radiating patch, cross-slot radiator; zero outgassing, negative CTE. |
| **Copper** (Baseline) | **Lossy metal** | $\sigma = 5.96 \times 10^7 \text{ S/m}$, $\mu_r = 1.0$ | $8,960 \text{ kg/m}^3$ | Model 1 reference baseline patch ($35 \ \mu\text{m}$). |
| **Alumina_Oxide** ($\text{Al}_2\text{O}_3$) | **Normal** (Dielectric) | $\varepsilon_r = 9.90$, $\tan\delta = 0.0001$ | $3,950 \text{ kg/m}^3$ | Aluminium natural passivation layer against atomic oxygen; AMC dielectric spacer. |

---

## 2. Prerequisites & Global Project Setup in CST

Before creating materials, ensure the global units and frequency ranges in CST match the analytical MATLAB framework:

1. **Verify Project Units**:
   * Go to **Home** $\rightarrow$ **Units** (or **Settings** $\rightarrow$ **Units**).
   * **Dimensions / Length**: `mm`
   * **Frequency**: `GHz`
   * **Time**: `ns`
   * **Temperature**: `degC`
   * **Voltage / Current**: `V` / `A`
   * **Resistance / Conductance**: `Ohm` / `S`
   * Click **OK**.
2. **Set Simulation Frequency Range**:
   * Go to **Home** $\rightarrow$ **Frequency**.
   * **Fmin**: `15.0` $\text{GHz}$ (or `25.0` $\text{GHz}$ for focused Ka-band sweep).
   * **Fmax**: `35.0` $\text{GHz}$ (or `32.0` $\text{GHz}$).
   * Click **OK**.

---

## 3. Step-by-Step Material Definitions (GUI Method)

### Material 1: Kapton Polyimide Substrate (`Kapton_Polyimide`)

* **Role**: Flexible, radiation-hard dielectric carrier ($h = 0.125 \text{ mm}$).

#### Step-by-Step GUI Setup:
1. Open the Ribbon and navigate to **Modeling** $\rightarrow$ **Materials** $\rightarrow$ click the **New Material** dropdown $\rightarrow$ **New Material...**.
2. **General Tab**:
   * **Material name**: `Kapton_Polyimide`
   * **Folder**: `Folder1` (or leave root)
   * **Type**: Select **`Normal`** from the dropdown.
3. **Eps / Mue Tab**:
   * **Epsilon ($\varepsilon$)**: Enter `3.5`
   * **Mue ($\mu$)**: Enter `1.0`
4. **Conductivity / Dispersion Tab**:
   * Set **Electric conductivity ($\sigma$)**: `0.0` $\text{S/m}$.
   * Under **Dielectric Loss**:
     * Check **`Loss angle / tan delta`**.
     * **TanD**: Enter `0.002`.
     * **at Frequency**: Enter `0.0` (or `28.5` $\text{GHz}$; setting $0$ maintains constant $\tan\delta$ via the automatic model).
     * **Dispersion model**: Select **`ConstTanD`** (or automatic order).
5. **Appearance Tab**:
   * Set color to **Amber / Kapton Gold** (RGB: `Red = 157`, `Green = 79`, `Blue = 0` or `#9D4F00`).
   * **Transparency**: `20%` (optional, helps see ground through substrate).
6. Click **OK** to save.

---

### Material 2: Aluminium Conductor (`Aluminium_ground`)

* **Role**: Low-mass ground plane, inset microstrip feed line, and AMC metasurface ground.

#### Step-by-Step GUI Setup:
1. Navigate to **Modeling** $\rightarrow$ **Materials** $\rightarrow$ **New Material...**.
2. **General Tab**:
   * **Material name**: `Aluminium_ground` (or `Aluminium`)
   * **Folder**: `Folder1`
   * **Type**: Select **`Lossy metal`** from the dropdown.
3. **Conductivity Tab**:
   * **Electric conductivity ($\sigma$)**: Enter `3.5e7` $\text{S/m}$ ($3.50 \times 10^7$).
   * **Mue ($\mu$)**: Enter `1.0`.
   * **Surface roughness**: Enter `0.0` $\mu\text{m}$ (ideal skin depth modeling).
4. **Appearance Tab**:
   * Set color to **Cyan / Bright Metallic** (RGB: `Red = 0`, `Green = 255`, `Blue = 255` or `#00FFFF`).
5. Click **OK** to save.

---

### Material 3: Copper Reference Baseline (`Copper`)

* **Role**: Model 1 conventional reference antenna ($35 \ \mu\text{m}$ rolled annealed foil).

#### Option A: Load from CST Built-in Material Library
1. Navigate to **Modeling** $\rightarrow$ **Materials** $\rightarrow$ **Load from Material Library...**.
2. In the search filter, type `Copper`.
3. Select **`Copper (annealed)`** ($\sigma = 5.8 \times 10^7 \text{ S/m}$, $\mu_r = 1.0$).
4. Click **Load**.

#### Option B: Define Custom Theoretical Copper ($5.96 \times 10^7 \text{ S/m}$)
1. Navigate to **Modeling** $\rightarrow$ **Materials** $\rightarrow$ **New Material...**.
2. **Material name**: `Copper_Baseline`
3. **Type**: **`Lossy metal`**
4. **Electric conductivity ($\sigma$)**: Enter `5.96e7` $\text{S/m}$.
5. **Appearance Tab**: Set color to **Copper Orange** (RGB: `Red = 184`, `Green = 115`, `Blue = 51`).
6. Click **OK**.

---

### Material 4: Multilayer Graphene Sheet (`Graphene_0.8eV`)

* **Role**: Macroscopic reconfigurable radiator with gate chemical potential $\mu_c = 0.8 \text{ eV}$.
* **Data Origin**: Calculated analytically via the **Kubo Formula** in MATLAB and exported to ASCII format.

#### Step 4.1: Verify MATLAB Data Export
Ensure the impedance table file exists at:
`Materials/MATLAB/Graphene_Zs_0.8eV.txt`

The file structure is ASCII with 3 columns:
* **Column 1**: Frequency ($15.0 \times 10^9$ to $35.0 \times 10^9 \text{ Hz}$, or $15.0$ to $35.0 \text{ GHz}$)
* **Column 2**: $\text{Re}(Z_s)$ in $\Omega/\text{sq}$ ($\approx 21.22 \ \Omega/\text{sq}$)
* **Column 3**: $\text{Im}(Z_s)$ in $\Omega/\text{sq}$ ($+1.00$ to $+2.33 \ \Omega/\text{sq}$)

> [!TIP]
> If your CST frequency units are set to **GHz**, verify whether the text file uses `GHz` or `Hz`. CST Microwave Studio provides a frequency unit selector during table import. If importing raw Hz, select **Hz** in the unit dropdown so CST automatically converts values into project units.

#### Step 4.2: Step-by-Step GUI Setup in CST
1. Navigate to **Modeling** $\rightarrow$ **Materials** $\rightarrow$ **New Material...**.
2. **General Tab**:
   * **Material name**: `Graphene_0.8eV`
   * **Folder**: `Folder1`
   * **Type**: Select **`Lossy metal`**.
3. **Surface Impedance Model Configuration**:
   * In the material properties window, find the **Tabulated Surface Impedance** or **Surface Impedance** section.
   * Under **Model Type**, select **`Opaque`** (representing a single-sided boundary impedance where back radiation is absorbed/grounded) or **`Thin Panel / Tabulated SI`**.
   * Click **Import...** (or **Load Curve / Data**).
   * Browse to `c:\Users\Aswin\Local Drive\artemis\Materials\MATLAB\Graphene_Zs_0.8eV.txt`.
   * Set:
     * **Column 1**: Frequency (Select Unit: **`Hz`** or **`GHz`** matching your file).
     * **Column 2**: Real Surface Impedance ($\text{Re}\{Z_s\}$ in $\Omega$).
     * **Column 3**: Imaginary Surface Impedance ($\text{Im}\{Z_s\}$ in $\Omega$).
   * Click **OK** to load all points into the table.
4. **Dispersion Fitting Settings**:
   * In the fitting section, select **Dispersive Fitting Scheme**: **`Nth Order Model Fit`**.
   * **Maximal Order ($N$)**: Set to `10`.
   * **Error Limit**: Set to `0.1%` (or `0.01`).
   * Click **Fit** / **Show Model** to preview the fitted dispersion curve. CST will plot fitted lines on top of the imported Kubo points, confirming perfect numerical stability.
5. **Appearance Tab**:
   * Set color to **Dark Graphite / Charcoal** (RGB: `Red = 108`, `Green = 108`, `Blue = 108` or `#6C6C6C`).
6. Click **OK** to save.

---

### Material 5: Aluminium Oxide Passivation Layer (`Alumina_Oxide` / $\text{Al}_2\text{O}_3$)

* **Role**: Natural passivation oxide formed in LEO vacuum; AMC metasurface dielectric spacer.

#### Step-by-Step GUI Setup:
1. Navigate to **Modeling** $\rightarrow$ **Materials** $\rightarrow$ **New Material...**.
2. **General Tab**:
   * **Material name**: `Alumina_Oxide`
   * **Folder**: `Folder1`
   * **Type**: Select **`Normal`**.
3. **Eps / Mue Tab**:
   * **Epsilon ($\varepsilon$)**: `9.9`
   * **Mue ($\mu$)**: `1.0`
4. **Dielectric Loss Tab**:
   * Check **`Loss angle / tan delta`**: `0.0001` at `28.5` $\text{GHz}$.
5. **Appearance Tab**:
   * Set color to **Porcelain White / Light Gray** (RGB: `Red = 240`, `Green = 240`, `Blue = 240`).
6. Click **OK**.

---

## 4. Automated Setup: Complete CST VBA Macro

To eliminate manual entry and guarantee 100% parameter accuracy, use CST's built-in Visual Basic for Applications (VBA) macro system.

### How to Execute the Macro in CST:
1. In CST Studio Suite, open your project (`.cst`).
2. Go to Ribbon: **Home** $\rightarrow$ **Macros** $\rightarrow$ select **Make VBA Macro** (or press shortcut **F7** / open the **History Tree** $\rightarrow$ **New Step**).
3. Delete any default text in the editor window and paste the script below:

```vb
' ==============================================================================
' CST STUDIO SUITE VBA MACRO: ARTEMIS SATELLITE TRANSCEIVER MATERIAL DEFINITION
' Materials: Kapton Polyimide, Aluminium, Graphene (0.8eV), Copper, Al2O3
' Research Team: Aswin (Lead), G, P, Fidhil, Fitha | Guide: Asst. Prof. Prem
' ==============================================================================

Sub Main ()

    ' --------------------------------------------------------------------------
    ' 1. DEFINE MATERIAL: Folder1/Kapton_Polyimide
    ' --------------------------------------------------------------------------
    With Material
        .Reset
        .Name "Kapton_Polyimide"
        .Folder "Folder1"
        .Rho "1420"
        .ThermalType "Normal"
        .ThermalConductivity "0.12"
        .Type "Normal"
        .MaterialUnit "Frequency", "GHz"
        .MaterialUnit "Geometry", "mm"
        .MaterialUnit "Time", "ns"
        .MaterialUnit "Temperature", "degC"
        .Epsilon "3.5"
        .Mu "1.0"
        .Sigma "0.0"
        .TanD "0.002"
        .TanDFreq "0.0"
        .TanDGiven "True"
        .TanDModel "ConstTanD"
        .SetConstTanDStrategyEps "AutomaticOrder"
        .ConstTanDModelOrderEps "3"
        .Colour "0.615686", "0.309804", "0.0" ' Amber Golden Brown
        .Wireframe "False"
        .Transparency "0"
        .Create
    End With

    ' --------------------------------------------------------------------------
    ' 2. DEFINE MATERIAL: Folder1/Aluminium_ground
    ' --------------------------------------------------------------------------
    With Material
        .Reset
        .Name "Aluminium_ground"
        .Folder "Folder1"
        .Rho "2700"
        .ThermalType "Normal"
        .ThermalConductivity "237"
        .Type "Lossy metal"
        .MaterialUnit "Frequency", "GHz"
        .MaterialUnit "Geometry", "mm"
        .MaterialUnit "Time", "ns"
        .MaterialUnit "Temperature", "degC"
        .Mu "1.0"
        .Sigma "3.5e7"
        .LossyMetalSIRoughness "0.0"
        .Colour "0.0", "1.0", "1.0" ' Cyan
        .Wireframe "False"
        .Transparency "0"
        .Create
    End With

    ' --------------------------------------------------------------------------
    ' 3. DEFINE MATERIAL: Folder1/Copper_Baseline
    ' --------------------------------------------------------------------------
    With Material
        .Reset
        .Name "Copper_Baseline"
        .Folder "Folder1"
        .Rho "8960"
        .ThermalType "Normal"
        .ThermalConductivity "400"
        .Type "Lossy metal"
        .MaterialUnit "Frequency", "GHz"
        .MaterialUnit "Geometry", "mm"
        .MaterialUnit "Time", "ns"
        .MaterialUnit "Temperature", "degC"
        .Mu "1.0"
        .Sigma "5.96e7"
        .LossyMetalSIRoughness "0.0"
        .Colour "0.72", "0.45", "0.20" ' Copper Metallic
        .Wireframe "False"
        .Transparency "0"
        .Create
    End With

    ' --------------------------------------------------------------------------
    ' 4. DEFINE MATERIAL: Folder1/Alumina_Oxide (Passivation & AMC Spacer)
    ' --------------------------------------------------------------------------
    With Material
        .Reset
        .Name "Alumina_Oxide"
        .Folder "Folder1"
        .Rho "3950"
        .ThermalType "Normal"
        .ThermalConductivity "30"
        .Type "Normal"
        .MaterialUnit "Frequency", "GHz"
        .MaterialUnit "Geometry", "mm"
        .MaterialUnit "Time", "ns"
        .MaterialUnit "Temperature", "degC"
        .Epsilon "9.9"
        .Mu "1.0"
        .Sigma "0.0"
        .TanD "0.0001"
        .TanDFreq "28.5"
        .TanDGiven "True"
        .TanDModel "ConstTanD"
        .Colour "0.94", "0.94", "0.94" ' Off-White
        .Wireframe "False"
        .Transparency "0"
        .Create
    End With

    ' --------------------------------------------------------------------------
    ' 5. DEFINE MATERIAL: Folder1/Graphene_0.8eV (Tabulated Surface Impedance)
    ' --------------------------------------------------------------------------
    With Material
        .Reset
        .Name "Graphene_0.8eV"
        .Folder "Folder1"
        .Rho "2267"
        .ThermalType "Normal"
        .ThermalConductivity "3000"
        .Type "Lossy metal"
        .MaterialUnit "Frequency", "GHz"
        .MaterialUnit "Geometry", "mm"
        .MaterialUnit "Time", "ns"
        .MaterialUnit "Temperature", "degC"
        .SetTabulatedSurfaceImpedanceModel "Opaque"
        
        ' Dynamic insertion of Kubo surface impedance fitting values (15 to 35 GHz)
        Dim f_ghz As Double
        Dim rs_val As Double
        Dim xs_val As Double
        
        ' Baseline analytical values across sweep:
        ' Re(Zs) = ~21.22 Ohm/sq (Kubo at mu_c = 0.8 eV)
        ' Im(Zs) = omega * L_kin = 2 * pi * f * (hbar^2 / (e^2 * mu_c))
        For f_ghz = 15.0 To 35.0 Step 0.5
            rs_val = 21.221866
            xs_val = 1.0000569 + ((f_ghz - 15.0) / 20.0) * (2.333466 - 1.0000569)
            .AddTabulatedSurfaceImpedanceFittingValue CStr(f_ghz), CStr(rs_val), CStr(xs_val), "1.0"
        Next f_ghz
        
        .DispersiveFittingSchemeTabSI "Nth Order"
        .MaximalOrderNthModelFitTabSI "10"
        .ErrorLimitNthModelFitTabSI "0.1"
        .Colour "0.423529", "0.423529", "0.423529" ' Charcoal Gray
        .Wireframe "False"
        .Transparency "0"
        .Create
    End With

    MsgBox "All Artemis Materials Created Successfully in Folder1!", vbInformation, "CST Material Setup"

End Sub
```

4. Click **Run** (or press **F5**).
5. All five materials will immediately populate under `Materials/Folder1` in the CST Navigation Tree.

---

## 5. How to Assign Materials to Antenna Components

Once materials are defined, assign them to your 3D solids using either of the methods below:

### Method A: During Initial Geometry Creation
When creating a 3D brick or extrusion:
* In the **Brick Creation Dialog**, locate the **Material** dropdown.
* Select `Folder1/Kapton_Polyimide` for the substrate slab.
* Select `Folder1/Aluminium_ground` for the ground plane.
* Select `Folder1/Aluminium_ground` (Model 1) or `Folder1/Graphene_0.8eV` (Model 2/3) for the radiating patch.

### Method B: Modifying Existing Antenna Geometry
If your geometry has already been constructed:
1. In the **Navigation Tree** (left panel), expand **Components** $\rightarrow$ **component1**.
2. Select the solid (e.g. `patch`, `substrate`, or `ground`).
3. Right-click the solid name $\rightarrow$ select **Change Material and Color...**.
4. In the material selection window, choose the desired material from the list.
5. Click **OK**. The structure will immediately update its electromagnetic properties and color in the 3D viewer.

---

## 6. Verification & Troubleshooting Checklist

| Checkpoint | What to Look For | Corrective Action |
| :--- | :--- | :--- |
| **Material Dispersion Curve** | Right-click `Graphene_0.8eV` $\rightarrow$ **Show Properties** $\rightarrow$ **Dispersion** $\rightarrow$ check curve. | Ensure $\text{Re}(Z_s)$ stays at $\approx 21.22 \ \Omega/\text{sq}$ and $\text{Im}(Z_s)$ increases monotonically with frequency without negative dips or poles. |
| **Frequency Unit Mismatch** | Surface impedance displays flat zero or unrealistic numbers. | Check whether the imported text file has frequencies in $\text{Hz}$ ($1.5 \times 10^{10}$) while CST units are $\text{GHz}$ ($15.0$). Use the unit scaling factor in the CST import dialog. |
| **Ground Plane Conductivity** | Solver warns about "PEC default assignment". | Confirm the ground plane solid is assigned to `Folder1/Aluminium_ground` and not `PEC`. |
| **Substrate Thickness Modeling** | Port impedance calculation mismatch. | Ensure Kapton substrate thickness $h = 0.125 \text{ mm}$ ($125 \ \mu\text{m}$) exactly matches the analytical $W_f = 0.28 \text{ mm}$ for $50\,\Omega$ characteristic impedance. |
| **Mesh Edge Refinement** | Patch boundary discontinuities at $28.5 \text{ GHz}$. | In **Mesh Settings** $\rightarrow$ check **Edge Refinement Ratio = 6** to ensure fine mesh discretization across thin graphene and aluminium sheets. |

---

## 7. Multi-Voltage Tunability Extension (For Future Models)

For voltage reconfiguration studies ($\mu_c = 0.2 \text{ eV}, 0.5 \text{ eV}, 0.8 \text{ eV}, 1.0 \text{ eV}$):
1. In `Materials/MATLAB/graphene_imp_table.m`, change the active index in line 92:
   * Index 1: $\mu_c = 0.2 \text{ eV}$ ($R_s \approx 84.88 \ \Omega/\text{sq}$) $\rightarrow$ Export as `Graphene_Zs_0.2eV.txt`
   * Index 2: $\mu_c = 0.5 \text{ eV}$ ($R_s \approx 33.95 \ \Omega/\text{sq}$) $\rightarrow$ Export as `Graphene_Zs_0.5eV.txt`
   * Index 3: $\mu_c = 0.8 \text{ eV}$ ($R_s \approx 21.22 \ \Omega/\text{sq}$) $\rightarrow$ Export as `Graphene_Zs_0.8eV.txt`
   * Index 4: $\mu_c = 1.0 \text{ eV}$ ($R_s \approx 16.98 \ \Omega/\text{sq}$) $\rightarrow$ Export as `Graphene_Zs_1.0eV.txt`
2. Repeat the material creation step in CST for each state (`Graphene_0.2eV`, `Graphene_0.5eV`, etc.).
3. Use CST's **Parameter Sweep** or assign materials sequentially to evaluate beam tilting, frequency reconfiguration, and loss mitigation across gate voltages.
