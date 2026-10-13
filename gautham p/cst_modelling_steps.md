# Step-by-Step CST Modelling Guide: Ku-Band Base Paper Antenna (11.45 GHz)
## Reference: Merad et al. (IEEE RAST 2026)

Now that your parameters are loaded in CST, follow these exact step-by-step instructions to model the antenna.

---

## Step 0: Set Frequency Range & Units

1. **Units**: Go to **Home** $\rightarrow$ **Units** $\rightarrow$ Confirm:
   * Dimensions: **`mm`**
   * Frequency: **`GHz`**
   * Time: **`ns`**
2. **Frequency Range**:
   * Go to **Home** $\rightarrow$ **Frequency**.
   * Set **Fmin**: `fmin` (or `10.0`)
   * Set **Fmax**: `fmax` (or `15.0`)
   * Click **OK**.

---

## Step 1: Create FR-4 Substrate Material

1. Go to **Modeling** $\rightarrow$ **Materials** $\rightarrow$ **New Material...**
2. In the dialog:
   * **Material name**: `Substrate_FR4`
   * **Type**: `Normal`
   * **Epsilon ($\varepsilon$)**: `eps_r` (or `4.03`)
   * **Mue ($\mu$)**: `1.0`
   * Check **Loss angle / tan delta**:
     * Value: `tan_d` (or `0.0027`)
     * at Frequency: `f0` (or `11.45`)
   * Appearance color: Choose **Green**
3. Click **OK**.

---

## Step 2: Model the Ground Plane (Brick 1)

1. Go to **Modeling** $\rightarrow$ click **Brick** (or press shortcut **B**), press **Esc** to open the numerical entry dialog.
2. Enter the parameters:
   * **Name**: `ground`
   * **Component**: `component1`
   * **Material**: Select **`Copper (annealed)`** from the material dropdown
   * **Xmin**: `-W_sub/2`
   * **Xmax**: `W_sub/2`
   * **Ymin**: `-L_sub/2`
   * **Ymax**: `L_sub/2`
   * **Zmin**: `-t_ground`
   * **Zmax**: `0`
3. Click **Preview**, verify the flat rectangle, then click **OK**.

---

## Step 3: Model the Substrate (Brick 2)

1. Click **Brick** (or press **B**), press **Esc**.
2. Enter the parameters:
   * **Name**: `substrate`
   * **Component**: `component1`
   * **Material**: Select **`Substrate_FR4`**
   * **Xmin**: `-W_sub/2`
   * **Xmax**: `W_sub/2`
   * **Ymin**: `-L_sub/2`
   * **Ymax**: `L_sub/2`
   * **Zmin**: `0`
   * **Zmax**: `h_sub`
3. Click **Preview**, then click **OK**.

---

## Step 4: Model the $50\,\Omega$ Microstrip Feedline (Brick 3)

1. Click **Brick** (or press **B**), press **Esc**.
2. Enter the parameters:
   * **Name**: `feedline`
   * **Component**: `component1`
   * **Material**: Select **`Copper (annealed)`**
   * **Xmin**: `-W_f/2`
   * **Xmax**: `W_f/2`
   * **Ymin**: `-L_sub/2`
   * **Ymax**: `0`
   * **Zmin**: `h_sub`
   * **Zmax**: `h_sub + t_copper`
3. Click **Preview**, then click **OK**.

---

## Step 5: Model the Radiating Patch (Brick 4 - Copper Reference)

1. Click **Brick** (or press **B**), press **Esc**.
2. Enter the parameters:
   * **Name**: `patch`
   * **Component**: `component1`
   * **Material**: Select **`Copper (annealed)`**
   * **Xmin**: `-W_p/2`
   * **Xmax**: `W_p/2`
   * **Ymin**: `0`
   * **Ymax**: `L_p`
   * **Zmin**: `h_sub`
   * **Zmax**: `h_sub + t_copper`
3. Click **Preview**, then click **OK**.

### Merge Feedline and Patch (Boolean Add):
1. In the Navigation Tree under **Components** $\rightarrow$ **component1**, select **`patch`**.
2. Go to **Modeling** $\rightarrow$ **Boolean** $\rightarrow$ click **Add** (or press **+**).
3. Click on **`feedline`** in the 3D window (or select it in the tree) and press **Enter**.
4. Both are now merged into a single copper conductor.

---

## Step 6: Create Waveguide Port (Port 1)

1. Go to **Simulation** $\rightarrow$ **Waveguide Port** (or click **Port**).
2. Set Port parameters:
   * **Orientation**: Select **`Ymin`** (or Normal to Y, negative direction).
   * **Coordinates**: Select **Free** (or enter bounding box coordinates):
     * **Xmin**: `-port_k_x * W_f` (evaluates to $-9.3\text{ mm}$)
     * **Xmax**: `port_k_x * W_f` (evaluates to $+9.3\text{ mm}$)
     * **Zmin**: `-t_ground` (evaluates to $-0.035\text{ mm}$)
     * **Zmax**: `h_sub + port_k_z * h_sub` (evaluates to $+9.144\text{ mm}$)
     * **Y position**: `-L_sub/2` (evaluates to $-11.0\text{ mm}$)
   * **Number of Modes**: `1`
3. Click **Preview** $\rightarrow$ Confirm that the red port rectangle covers the feedline cross-section on the bottom edge $\rightarrow$ Click **OK**.

---

## Step 7: Define Field Monitors

1. Go to **Simulation** $\rightarrow$ **Field Monitor**.
2. **Monitor 1 (Farfield)**:
   * Type: Select **`Farfield / RCS`**
   * Frequency: `11.45` $\text{GHz}$
   * Click **Apply**.
3. **Monitor 2 (E-Field)**:
   * Type: Select **`E-Field`**
   * Frequency: `11.45` $\text{GHz}$
   * Click **OK**.

---

## Step 8: Run Simulation (Experiment A: Copper Reference)

1. Go to **Simulation** $\rightarrow$ **Setup Solver** (Time Domain Solver).
2. Set **Accuracy**: `-40 dB`.
3. Check **Source type**: `Port 1`.
4. Click **Start**.

### Results to Check in Navigation Tree after solve finishes:
* **`1D Results` $\rightarrow$ `S-Parameters` $\rightarrow$ `S1,1`**:
  * Verify resonance dip at **$\approx 11.45\text{ GHz}$** with **$S_{11} \approx -25\text{ dB}$**.
* **`1D Results` $\rightarrow$ `VSWR` $\rightarrow$ `VSWR1`**:
  * Verify **$\text{VSWR} < 1.2$** at $11.45\text{ GHz}$.
* **`Farfield` $\rightarrow$ `farfield (f=11.45)`**:
  * Verify broadside directional radiation pattern ($+Z$).

---

## Step 9: Reconfigure to Graphene (Experiment B & C)

Once the Copper baseline is validated:
1. Create a new material named `Graphene_0.8eV`:
   * Type: **`Lossy metal`** (or **`Opaque Surface Impedance`**).
   * Import the table: `Graphene_Ku_0.8eV.txt` (from the `gautham p` folder).
2. Change the patch material from `Copper (annealed)` to `Graphene_0.8eV`.
3. Re-run the solver $\rightarrow$ Observe that at $\mu_c = 0.8\text{ eV}$, resonance locks onto $11.45\text{ GHz}$.
4. Repeat with `Graphene_Ku_1.0eV.txt` $\rightarrow$ verify that $S_{11}$ improves to **$-28.5\text{ dB}$** ($3.5\text{ dB}$ deeper than Copper, as reported in the paper).
