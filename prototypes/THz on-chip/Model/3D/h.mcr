' CST Studio Suite VBA Macro: Parametric Base Paper Graphene On-Chip Antenna
' Reference: P. Omsai et al., IEEE MAPCON 2025

Sub Main ()

    ' Store all dimensions in the CST Parameter List
    StoreParameter("W_sub", "3.0")
    StoreParameter("L_sub", "3.0")
    StoreParameter("h_sub", "0.2")
    StoreParameter("eps_silicon", "11.9")
    StoreParameter("tanD_silicon", "0.004")

    StoreParameter("W_patch", "0.6")
    StoreParameter("L_patch", "0.5")
    StoreParameter("t_patch", "0.0000034")

    StoreParameter("W_feed", "0.12")
    StoreParameter("g_cpw", "0.06")
    StoreParameter("L_feed", "1.25")
    StoreParameter("t_metal", "0.002")

    StoreParameter("sigma_graphene", "200000.0")

    StoreParameter("port_w", "0.24")
    StoreParameter("port_h", "0.80")
    StoreParameter("fmin", "220.0")
    StoreParameter("fmax", "290.0")

    ' Set Global Units
    With Units
        .Geometry "mm"
        .Frequency "GHz"
        .Voltage "V"
        .Resistance "Ohm"
        .Inductance "NanoH"
        .TemperatureUnit "Kelvin"
        .Time "ns"
        .Current "A"
        .Conductance "Siemens"
        .Capacitance "PikoF"
    End With

    ' Set Solver Frequency Range
    Solver.FrequencyRange "fmin", "fmax"

    ' Define Silicon Substrate Material
    With Material
        .Reset
        .Name "Silicon_HR"
        .Folder "BasePaper"
        .Type "Normal"
        .Epsilon "eps_silicon"
        .Mu "1.0"
        .TanD "tanD_silicon"
        .TanDFreq "250.0"
        .TanDGiven "True"
        .TanDModel "ConstTanD"
        .Colour "0.45", "0.45", "0.50"
        .Create
    End With

    ' Define Graphene Materials for 3 States
    With Material
        .Reset
        .Name "Graphene_State1_2e4"
        .Folder "BasePaper"
        .Type "Lossy metal"
        .Mu "1.0"
        .Sigma "20000.0"
        .Colour "0.85", "0.25", "0.20"
        .Create
    End With

    With Material
        .Reset
        .Name "Graphene_State2_2e5"
        .Folder "BasePaper"
        .Type "Lossy metal"
        .Mu "1.0"
        .Sigma "200000.0"
        .Colour "0.20", "0.80", "0.25"
        .Create
    End With

    With Material
        .Reset
        .Name "Graphene_State3_2e6"
        .Folder "BasePaper"
        .Type "Lossy metal"
        .Mu "1.0"
        .Sigma "2000000.0"
        .Colour "0.20", "0.35", "0.85"
        .Create
    End With

    With Material
        .Reset
        .Name "Graphene_Tunable"
        .Folder "BasePaper"
        .Type "Lossy metal"
        .Mu "1.0"
        .Sigma "sigma_graphene"
        .Colour "0.90", "0.55", "0.10"
        .Create
    End With

    ' Create Component Folder
    On Error Resume Next
    Component.New "Antenna_Model"
    On Error GoTo 0

    ' Build Silicon Substrate Brick
    With Brick
        .Reset
        .Name "silicon_substrate"
        .Component "Antenna_Model"
        .Material "BasePaper/Silicon_HR"
        .Xrange "-W_sub/2", "W_sub/2"
        .Yrange "-L_sub/2", "L_sub/2"
        .Zrange "0.0", "h_sub"
        .Create
    End With

    ' Build CPW Center Feed Line
    With Brick
        .Reset
        .Name "cpw_signal_feed"
        .Component "Antenna_Model"
        .Material "PEC"
        .Xrange "-W_feed/2", "W_feed/2"
        .Yrange "-L_sub/2", "-L_sub/2 + L_feed"
        .Zrange "h_sub", "h_sub + t_metal"
        .Create
    End With

    ' Build Left CPW Ground Plane
    With Brick
        .Reset
        .Name "cpw_gnd_left"
        .Component "Antenna_Model"
        .Material "PEC"
        .Xrange "-W_sub/2", "-W_feed/2 - g_cpw"
        .Yrange "-L_sub/2", "-L_sub/2 + L_feed"
        .Zrange "h_sub", "h_sub + t_metal"
        .Create
    End With

    ' Build Right CPW Ground Plane
    With Brick
        .Reset
        .Name "cpw_gnd_right"
        .Component "Antenna_Model"
        .Material "PEC"
        .Xrange "W_feed/2 + g_cpw", "W_sub/2"
        .Yrange "-L_sub/2", "-L_sub/2 + L_feed"
        .Zrange "h_sub", "h_sub + t_metal"
        .Create
    End With

    ' Build Multilayer Graphene Radiating Patch
    With Brick
        .Reset
        .Name "graphene_patch"
        .Component "Antenna_Model"
        .Material "BasePaper/Graphene_State2_2e5"
        .Xrange "-W_patch/2", "W_patch/2"
        .Yrange "-L_sub/2 + L_feed", "-L_sub/2 + L_feed + L_patch"
        .Zrange "h_sub", "h_sub + t_patch"
        .Create
    End With

    ' Define CPW Waveguide Port
    With Port
        .Reset
        .PortNumber "1"
        .Label "CPW_Port"
        .NumberOfModes "1"
        .Coordinates "Free"
        .Orientation "Ymin"
        .PortOnBound "False"
        .ClipPickedPortToBound "False"
        .Xrange "-port_w", "port_w"
        .Yrange "-L_sub/2", "-L_sub/2"
        .Zrange "0.0", "h_sub + port_h"
        .Create
    End With

    ' Define Open (PML) Boundary Conditions
    With Boundary
        .Xmin "expanded open"
        .Xmax "expanded open"
        .Ymin "expanded open"
        .Ymax "expanded open"
        .Zmin "expanded open"
        .Zmax "expanded open"
    End With

    ' Define Farfield Monitors
    With Monitor
        .Reset
        .Name "farfield_247GHz"
        .Dimension "Volume"
        .Domain "Frequency"
        .FieldType "Farfield"
        .Frequency "247.0"
        .Create
    End With

    With Monitor
        .Reset
        .Name "farfield_260GHz"
        .Dimension "Volume"
        .Domain "Frequency"
        .FieldType "Farfield"
        .Frequency "260.0"
        .Create
    End With

    With Monitor
        .Reset
        .Name "farfield_278GHz"
        .Dimension "Volume"
        .Domain "Frequency"
        .FieldType "Farfield"
        .Frequency "278.0"
        .Create
    End With

    ' Rebuild to update all 3D geometry and Parameter List
    Rebuild

    MsgBox "Antenna successfully created! All parameters are now populated in your CST Parameter List.", vbInformation, "Model Generator"

End Sub
