' CST STUDIO SUITE VBA MACRO: BUILD FULL BASE PAPER ANTENNA (11.45 GHz)
' Reference: Merad et al. (IEEE RAST 2026)

Sub Main ()

    ' --------------------------------------------------------------------------
    ' 1. STORE PARAMETERS
    ' --------------------------------------------------------------------------
    StoreParameter "f0", "11.45"
    StoreParameter "fmin", "10.0"
    StoreParameter "fmax", "15.0"
    StoreParameter "eps_r", "4.03"
    StoreParameter "tan_d", "0.0027"
    StoreParameter "h_sub", "1.524"
    StoreParameter "W_sub", "22.0"
    StoreParameter "L_sub", "22.0"
    StoreParameter "W_p", "8.26"
    StoreParameter "L_p", "5.80"
    StoreParameter "t_copper", "0.035"
    StoreParameter "t_graphene", "0.00000136"
    StoreParameter "W_f", "3.10"
    StoreParameter "L_f", "11.0"
    StoreParameter "t_ground", "0.035"
    StoreParameter "port_k_x", "3.0"
    StoreParameter "port_k_z", "5.0"
    StoreParameter "mu_c", "0.8"

    Rebuild

    ' --------------------------------------------------------------------------
    ' 2. SET UNITS & FREQUENCY RANGE
    ' --------------------------------------------------------------------------
    With Units
        .SetUnit "Length", "mm"
        .SetUnit "Frequency", "GHz"
        .SetUnit "Voltage", "V"
        .SetUnit "Resistance", "Ohm"
        .SetUnit "Time", "ns"
    End With

    Solver.FrequencyRange "10.0", "15.0"

    ' --------------------------------------------------------------------------
    ' 3. CREATE FR-4 MATERIAL
    ' --------------------------------------------------------------------------
    With Material
        .Reset
        .Name "Substrate_FR4"
        .Folder "Folder1"
        .Type "Normal"
        .MaterialUnit "Frequency", "GHz"
        .MaterialUnit "Geometry", "mm"
        .Epsilon "4.03"
        .Mu "1.0"
        .TanD "0.0027"
        .TanDFreq "11.45"
        .TanDGiven "True"
        .TanDModel "ConstTanD"
        .Colour "0.0", "0.501961", "0.25098" ' Forest Green
        .Create
    End With

    ' --------------------------------------------------------------------------
    ' 4. BUILD GROUND PLANE
    ' --------------------------------------------------------------------------
    With Brick
        .Reset
        .Name "ground"
        .Component "component1"
        .Material "Copper (annealed)"
        .Xrange "-W_sub/2", "W_sub/2"
        .Yrange "-L_sub/2", "L_sub/2"
        .Zrange "-t_ground", "0"
        .Create
    End With

    ' --------------------------------------------------------------------------
    ' 5. BUILD SUBSTRATE
    ' --------------------------------------------------------------------------
    With Brick
        .Reset
        .Name "substrate"
        .Component "component1"
        .Material "Folder1/Substrate_FR4"
        .Xrange "-W_sub/2", "W_sub/2"
        .Yrange "-L_sub/2", "L_sub/2"
        .Zrange "0", "h_sub"
        .Create
    End With

    ' --------------------------------------------------------------------------
    ' 6. BUILD 50-OHM FEEDLINE
    ' --------------------------------------------------------------------------
    With Brick
        .Reset
        .Name "feedline"
        .Component "component1"
        .Material "Copper (annealed)"
        .Xrange "-W_f/2", "W_f/2"
        .Yrange "-L_sub/2", "0"
        .Zrange "h_sub", "h_sub + t_copper"
        .Create
    End With

    ' --------------------------------------------------------------------------
    ' 7. BUILD RADIATING PATCH
    ' --------------------------------------------------------------------------
    With Brick
        .Reset
        .Name "patch"
        .Component "component1"
        .Material "Copper (annealed)"
        .Xrange "-W_p/2", "W_p/2"
        .Yrange "0", "L_p"
        .Zrange "h_sub", "h_sub + t_copper"
        .Create
    End With

    ' Merge feedline and patch for Copper baseline
    Solid.Add "component1:patch", "component1:feedline"

    ' --------------------------------------------------------------------------
    ' 8. DEFINE WAVEGUIDE PORT 1
    ' --------------------------------------------------------------------------
    With Port
        .Reset
        .PortNumber "1"
        .Label ""
        .NumberOfModes "1"
        .AdjustPolarization "False"
        .PolarizationAngle "0.0"
        .ReferencePlaneDistance "0"
        .TextSize "50"
        .Coordinates "Free"
        .Orientation "Ymin"
        .PortOnBound "False"
        .ClipPickedPortToBound "False"
        .Xrange "-port_k_x * W_f", "port_k_x * W_f"
        .Zrange "-t_ground", "h_sub + port_k_z * h_sub"
        .Yrange "-L_sub/2", "-L_sub/2"
        .Create
    End With

    ' --------------------------------------------------------------------------
    ' 9. FARFIELD MONITOR AT 11.45 GHz
    ' --------------------------------------------------------------------------
    With Monitor
        .Reset
        .Name "farfield (f=11.45)"
        .Dimension "Volume"
        .Domain "Frequency"
        .FieldType "Farfield"
        .Frequency "11.45"
        .Create
    End With

    ' Rebuild to commit entire structure
    Rebuild

    MsgBox "Complete Ku-Band Base Paper Antenna built successfully in CST!" & vbCrLf & _
           "Resonant Frequency: 11.45 GHz" & vbCrLf & _
           "Patch: 8.26 mm x 5.80 mm" & vbCrLf & _
           "Substrate: FR-4 (1.524 mm)", vbInformation, "Artemis Automation"

End Sub
