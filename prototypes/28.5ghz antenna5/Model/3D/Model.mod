'# MWS Version: Version 2021.1 - Nov 10 2020 - ACIS 30.0.1 -

'# length = mm
'# frequency = GHz
'# time = ns
'# frequency range: fmin = 15 fmax = 32
'# created = '[VERSION]2021.1|30.0.1|20201110[/VERSION]


'@ use template: 18.5;28.5GHz.cfg

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
'set the units
With Units
    .Geometry "mm"
    .Frequency "GHz"
    .Voltage "V"
    .Resistance "Ohm"
    .Inductance "NanoH"
    .TemperatureUnit  "Kelvin"
    .Time "ns"
    .Current "A"
    .Conductance "Siemens"
    .Capacitance "PikoF"
End With

'----------------------------------------------------------------------------

'set the frequency range
Solver.FrequencyRange "15", "32"

'----------------------------------------------------------------------------

Plot.DrawBox True

With Background
     .Type "Normal"
     .Epsilon "1.0"
     .Mu "1.0"
     .XminSpace "0.0"
     .XmaxSpace "0.0"
     .YminSpace "0.0"
     .YmaxSpace "0.0"
     .ZminSpace "0.0"
     .ZmaxSpace "0.0"
End With

With Boundary
     .Xmin "expanded open"
     .Xmax "expanded open"
     .Ymin "expanded open"
     .Ymax "expanded open"
     .Zmin "expanded open"
     .Zmax "expanded open"
     .Xsymmetry "none"
     .Ysymmetry "none"
     .Zsymmetry "none"
End With

' optimize mesh settings for planar structures

With Mesh
     .MergeThinPECLayerFixpoints "True"
     .RatioLimit "20"
     .AutomeshRefineAtPecLines "True", "6"
     .FPBAAvoidNonRegUnite "True"
     .ConsiderSpaceForLowerMeshLimit "False"
     .MinimumStepNumber "5"
     .AnisotropicCurvatureRefinement "True"
     .AnisotropicCurvatureRefinementFSM "True"
End With

With MeshSettings
     .SetMeshType "Hex"
     .Set "RatioLimitGeometry", "20"
     .Set "EdgeRefinementOn", "1"
     .Set "EdgeRefinementRatio", "6"
End With

With MeshSettings
     .SetMeshType "HexTLM"
     .Set "RatioLimitGeometry", "20"
End With

With MeshSettings
     .SetMeshType "Tet"
     .Set "VolMeshGradation", "1.5"
     .Set "SrfMeshGradation", "1.5"
End With

' change mesh adaption scheme to energy
' 		(planar structures tend to store high energy
'     	 locally at edges rather than globally in volume)

MeshAdaption3D.SetAdaptionStrategy "Energy"

' switch on FD-TET setting for accurate farfields

FDSolver.ExtrudeOpenBC "True"

PostProcess1D.ActivateOperation "vswr", "true"
PostProcess1D.ActivateOperation "yz-matrices", "true"

With FarfieldPlot
	.ClearCuts ' lateral=phi, polar=theta
	.AddCut "lateral", "0", "1"
	.AddCut "lateral", "90", "1"
	.AddCut "polar", "90", "1"
End With

'----------------------------------------------------------------------------

Dim sDefineAt As String
sDefineAt = "18.5;28.5"
Dim sDefineAtName As String
sDefineAtName = "18.5;28.5"
Dim sDefineAtToken As String
sDefineAtToken = "f="
Dim aFreq() As String
aFreq = Split(sDefineAt, ";")
Dim aNames() As String
aNames = Split(sDefineAtName, ";")

Dim nIndex As Integer
For nIndex = LBound(aFreq) To UBound(aFreq)

Dim zz_val As String
zz_val = aFreq (nIndex)
Dim zz_name As String
zz_name = sDefineAtToken & aNames (nIndex)

' Define E-Field Monitors
With Monitor
    .Reset
    .Name "e-field ("& zz_name &")"
    .Dimension "Volume"
    .Domain "Frequency"
    .FieldType "Efield"
    .MonitorValue  zz_val
    .Create
End With

' Define H-Field Monitors
With Monitor
    .Reset
    .Name "h-field ("& zz_name &")"
    .Dimension "Volume"
    .Domain "Frequency"
    .FieldType "Hfield"
    .MonitorValue  zz_val
    .Create
End With

' Define Power flow Monitors
With Monitor
    .Reset
    .Name "power ("& zz_name &")"
    .Dimension "Volume"
    .Domain "Frequency"
    .FieldType "Powerflow"
    .MonitorValue  zz_val
    .Create
End With

' Define Power loss Monitors
With Monitor
    .Reset
    .Name "loss ("& zz_name &")"
    .Dimension "Volume"
    .Domain "Frequency"
    .FieldType "Powerloss"
    .MonitorValue  zz_val
    .Create
End With

' Define Farfield Monitors
With Monitor
    .Reset
    .Name "farfield ("& zz_name &")"
    .Domain "Frequency"
    .FieldType "Farfield"
    .MonitorValue  zz_val
    .ExportFarfieldSource "False"
    .Create
End With

Next

'----------------------------------------------------------------------------

With MeshSettings
     .SetMeshType "Hex"
     .Set "Version", 1%
End With

With Mesh
     .MeshType "PBA"
End With

'set the solver type
ChangeSolverType("HF Time Domain")

'----------------------------------------------------------------------------

'@ switch working plane

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Plot.DrawWorkplane "false"

'@ define material: Folder1/Kapton_Polyimide

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Material 
     .Reset 
     .Name "Kapton_Polyimide"
     .Folder "Folder1"
     .Rho "0.0"
     .ThermalType "Normal"
     .ThermalConductivity "0"
     .SpecificHeat "0", "J/K/kg"
     .DynamicViscosity "0"
     .Emissivity "0"
     .MetabolicRate "0.0"
     .VoxelConvection "0.0"
     .BloodFlow "0"
     .MechanicsType "Unused"
     .FrqType "all"
     .Type "Normal"
     .MaterialUnit "Frequency", "GHz"
     .MaterialUnit "Geometry", "mm"
     .MaterialUnit "Time", "ns"
     .MaterialUnit "Temperature", "Kelvin"
     .Epsilon "3.5"
     .Mu "1"
     .Sigma "0.0"
     .TanD "0.002"
     .TanDFreq "0.0"
     .TanDGiven "True"
     .TanDModel "ConstTanD"
     .SetConstTanDStrategyEps "AutomaticOrder"
     .ConstTanDModelOrderEps "3"
     .DjordjevicSarkarUpperFreqEps "0"
     .SetElParametricConductivity "False"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
     .SigmaM "0"
     .TanDM "0.0"
     .TanDMFreq "0.0"
     .TanDMGiven "False"
     .TanDMModel "ConstTanD"
     .SetConstTanDStrategyMu "AutomaticOrder"
     .ConstTanDModelOrderMu "3"
     .DjordjevicSarkarUpperFreqMu "0"
     .SetMagParametricConductivity "False"
     .DispModelEps "None"
     .DispModelMu "None"
     .DispersiveFittingSchemeEps "Nth Order"
     .MaximalOrderNthModelFitEps "10"
     .ErrorLimitNthModelFitEps "0.1"
     .UseOnlyDataInSimFreqRangeNthModelEps "False"
     .DispersiveFittingSchemeMu "Nth Order"
     .MaximalOrderNthModelFitMu "10"
     .ErrorLimitNthModelFitMu "0.1"
     .UseOnlyDataInSimFreqRangeNthModelMu "False"
     .UseGeneralDispersionEps "False"
     .UseGeneralDispersionMu "False"
     .NLAnisotropy "False"
     .NLAStackingFactor "1"
     .NLADirectionX "1"
     .NLADirectionY "0"
     .NLADirectionZ "0"
     .Colour "0.615686", "0.309804", "0" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "20" 
     .Create
End With

'@ define material: Folder1/Aluminium_ground

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Material 
     .Reset 
     .Name "Aluminium_ground"
     .Folder "Folder1"
     .Rho "0.0"
     .ThermalType "Normal"
     .ThermalConductivity "0"
     .SpecificHeat "0", "J/K/kg"
     .DynamicViscosity "0"
     .Emissivity "0"
     .MetabolicRate "0.0"
     .VoxelConvection "0.0"
     .BloodFlow "0"
     .MechanicsType "Unused"
     .FrqType "all"
     .Type "Lossy metal"
     .MaterialUnit "Frequency", "GHz"
     .MaterialUnit "Geometry", "mm"
     .MaterialUnit "Time", "ns"
     .MaterialUnit "Temperature", "Kelvin"
     .Mu "1"
     .Sigma "3.5e7"
     .LossyMetalSIRoughness "0.0"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
     .NLAnisotropy "False"
     .NLAStackingFactor "1"
     .NLADirectionX "1"
     .NLADirectionY "0"
     .NLADirectionZ "0"
     .Colour "0.662745", "0.67451", "0.713726" 
     .Wireframe "False" 
     .Reflection "True" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ define material: Folder1/Graphene_0.8eV

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Material 
     .Reset 
     .Name "Graphene_0.8eV"
     .Folder "Folder1"
     .Rho "0.0"
     .ThermalType "Normal"
     .ThermalConductivity "0"
     .SpecificHeat "0", "J/K/kg"
     .DynamicViscosity "0"
     .Emissivity "0"
     .MetabolicRate "0.0"
     .VoxelConvection "0.0"
     .BloodFlow "0"
     .MechanicsType "Unused"
     .FrqType "all"
     .Type "Lossy metal"
     .MaterialUnit "Frequency", "GHz"
     .MaterialUnit "Geometry", "mm"
     .MaterialUnit "Time", "ns"
     .MaterialUnit "Temperature", "Kelvin"
     .SetTabulatedSurfaceImpedanceModel "Opaque"
     .AddTabulatedSurfaceImpedanceFittingValue "15", "2.1221866e+01", "1.0000569e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.05", "2.1221866e+01", "1.0033904e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.1", "2.1221866e+01", "1.0067239e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.15", "2.1221866e+01", "1.0100574e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.2", "2.1221866e+01", "1.0133910e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.25", "2.1221866e+01", "1.0167245e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.3", "2.1221866e+01", "1.0200580e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.35", "2.1221866e+01", "1.0233915e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.4", "2.1221866e+01", "1.0267251e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.45", "2.1221866e+01", "1.0300586e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.5", "2.1221866e+01", "1.0333921e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.55", "2.1221866e+01", "1.0367256e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.6", "2.1221866e+01", "1.0400591e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.65", "2.1221866e+01", "1.0433927e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.7", "2.1221866e+01", "1.0467262e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.75", "2.1221866e+01", "1.0500597e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.8", "2.1221866e+01", "1.0533932e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.85", "2.1221866e+01", "1.0567268e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.9", "2.1221866e+01", "1.0600603e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "15.95", "2.1221866e+01", "1.0633938e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16", "2.1221866e+01", "1.0667273e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.05", "2.1221866e+01", "1.0700609e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.1", "2.1221866e+01", "1.0733944e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.15", "2.1221866e+01", "1.0767279e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.2", "2.1221866e+01", "1.0800614e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.25", "2.1221866e+01", "1.0833949e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.3", "2.1221866e+01", "1.0867285e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.35", "2.1221866e+01", "1.0900620e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.4", "2.1221866e+01", "1.0933955e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.45", "2.1221866e+01", "1.0967290e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.5", "2.1221866e+01", "1.1000626e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.55", "2.1221866e+01", "1.1033961e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.6", "2.1221866e+01", "1.1067296e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.65", "2.1221866e+01", "1.1100631e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.7", "2.1221866e+01", "1.1133967e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.75", "2.1221866e+01", "1.1167302e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.8", "2.1221866e+01", "1.1200637e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.85", "2.1221866e+01", "1.1233972e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.9", "2.1221866e+01", "1.1267307e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "16.95", "2.1221866e+01", "1.1300643e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17", "2.1221866e+01", "1.1333978e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.05", "2.1221866e+01", "1.1367313e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.1", "2.1221866e+01", "1.1400648e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.15", "2.1221866e+01", "1.1433984e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.2", "2.1221866e+01", "1.1467319e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.25", "2.1221866e+01", "1.1500654e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.3", "2.1221866e+01", "1.1533989e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.35", "2.1221866e+01", "1.1567325e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.4", "2.1221866e+01", "1.1600660e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.45", "2.1221866e+01", "1.1633995e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.5", "2.1221866e+01", "1.1667330e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.55", "2.1221866e+01", "1.1700665e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.6", "2.1221866e+01", "1.1734001e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.65", "2.1221866e+01", "1.1767336e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.7", "2.1221866e+01", "1.1800671e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.75", "2.1221866e+01", "1.1834006e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.8", "2.1221866e+01", "1.1867342e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.85", "2.1221866e+01", "1.1900677e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.9", "2.1221866e+01", "1.1934012e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "17.95", "2.1221866e+01", "1.1967347e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18", "2.1221866e+01", "1.2000682e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.05", "2.1221866e+01", "1.2034018e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.1", "2.1221866e+01", "1.2067353e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.15", "2.1221866e+01", "1.2100688e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.2", "2.1221866e+01", "1.2134023e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.25", "2.1221866e+01", "1.2167359e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.3", "2.1221866e+01", "1.2200694e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.35", "2.1221866e+01", "1.2234029e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.4", "2.1221866e+01", "1.2267364e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.45", "2.1221866e+01", "1.2300700e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.5", "2.1221866e+01", "1.2334035e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.55", "2.1221866e+01", "1.2367370e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.6", "2.1221866e+01", "1.2400705e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.65", "2.1221866e+01", "1.2434040e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.7", "2.1221866e+01", "1.2467376e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.75", "2.1221866e+01", "1.2500711e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.8", "2.1221866e+01", "1.2534046e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.85", "2.1221866e+01", "1.2567381e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.9", "2.1221866e+01", "1.2600717e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "18.95", "2.1221866e+01", "1.2634052e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19", "2.1221866e+01", "1.2667387e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.05", "2.1221866e+01", "1.2700722e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.1", "2.1221866e+01", "1.2734058e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.15", "2.1221866e+01", "1.2767393e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.2", "2.1221866e+01", "1.2800728e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.25", "2.1221866e+01", "1.2834063e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.3", "2.1221866e+01", "1.2867398e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.35", "2.1221866e+01", "1.2900734e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.4", "2.1221866e+01", "1.2934069e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.45", "2.1221866e+01", "1.2967404e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.5", "2.1221866e+01", "1.3000739e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.55", "2.1221866e+01", "1.3034075e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.6", "2.1221866e+01", "1.3067410e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.65", "2.1221866e+01", "1.3100745e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.7", "2.1221866e+01", "1.3134080e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.75", "2.1221866e+01", "1.3167416e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.8", "2.1221866e+01", "1.3200751e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.85", "2.1221866e+01", "1.3234086e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.9", "2.1221866e+01", "1.3267421e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "19.95", "2.1221866e+01", "1.3300756e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20", "2.1221866e+01", "1.3334092e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.05", "2.1221866e+01", "1.3367427e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.1", "2.1221866e+01", "1.3400762e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.15", "2.1221866e+01", "1.3434097e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.2", "2.1221866e+01", "1.3467433e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.25", "2.1221866e+01", "1.3500768e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.3", "2.1221866e+01", "1.3534103e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.35", "2.1221866e+01", "1.3567438e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.4", "2.1221866e+01", "1.3600773e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.45", "2.1221866e+01", "1.3634109e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.5", "2.1221866e+01", "1.3667444e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.55", "2.1221866e+01", "1.3700779e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.6", "2.1221866e+01", "1.3734114e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.65", "2.1221866e+01", "1.3767450e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.7", "2.1221866e+01", "1.3800785e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.75", "2.1221866e+01", "1.3834120e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.8", "2.1221866e+01", "1.3867455e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.85", "2.1221866e+01", "1.3900791e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.9", "2.1221866e+01", "1.3934126e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "20.95", "2.1221866e+01", "1.3967461e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21", "2.1221866e+01", "1.4000796e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.05", "2.1221866e+01", "1.4034131e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.1", "2.1221866e+01", "1.4067467e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.15", "2.1221866e+01", "1.4100802e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.2", "2.1221866e+01", "1.4134137e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.25", "2.1221866e+01", "1.4167472e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.3", "2.1221866e+01", "1.4200808e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.35", "2.1221866e+01", "1.4234143e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.4", "2.1221866e+01", "1.4267478e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.45", "2.1221866e+01", "1.4300813e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.5", "2.1221866e+01", "1.4334149e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.55", "2.1221866e+01", "1.4367484e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.6", "2.1221866e+01", "1.4400819e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.65", "2.1221866e+01", "1.4434154e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.7", "2.1221866e+01", "1.4467489e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.75", "2.1221866e+01", "1.4500825e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.8", "2.1221866e+01", "1.4534160e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.85", "2.1221866e+01", "1.4567495e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.9", "2.1221866e+01", "1.4600830e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "21.95", "2.1221866e+01", "1.4634166e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22", "2.1221866e+01", "1.4667501e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.05", "2.1221866e+01", "1.4700836e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.1", "2.1221866e+01", "1.4734171e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.15", "2.1221866e+01", "1.4767507e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.2", "2.1221866e+01", "1.4800842e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.25", "2.1221866e+01", "1.4834177e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.3", "2.1221866e+01", "1.4867512e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.35", "2.1221866e+01", "1.4900847e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.4", "2.1221866e+01", "1.4934183e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.45", "2.1221866e+01", "1.4967518e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.5", "2.1221866e+01", "1.5000853e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.55", "2.1221866e+01", "1.5034188e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.6", "2.1221866e+01", "1.5067524e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.65", "2.1221866e+01", "1.5100859e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.7", "2.1221866e+01", "1.5134194e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.75", "2.1221866e+01", "1.5167529e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.8", "2.1221866e+01", "1.5200864e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.85", "2.1221866e+01", "1.5234200e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.9", "2.1221866e+01", "1.5267535e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "22.95", "2.1221866e+01", "1.5300870e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23", "2.1221866e+01", "1.5334205e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.05", "2.1221866e+01", "1.5367541e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.1", "2.1221866e+01", "1.5400876e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.15", "2.1221866e+01", "1.5434211e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.2", "2.1221866e+01", "1.5467546e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.25", "2.1221866e+01", "1.5500882e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.3", "2.1221866e+01", "1.5534217e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.35", "2.1221866e+01", "1.5567552e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.4", "2.1221866e+01", "1.5600887e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.45", "2.1221866e+01", "1.5634222e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.5", "2.1221866e+01", "1.5667558e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.55", "2.1221866e+01", "1.5700893e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.6", "2.1221866e+01", "1.5734228e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.65", "2.1221866e+01", "1.5767563e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.7", "2.1221866e+01", "1.5800899e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.75", "2.1221866e+01", "1.5834234e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.8", "2.1221866e+01", "1.5867569e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.85", "2.1221866e+01", "1.5900904e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.9", "2.1221866e+01", "1.5934240e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "23.95", "2.1221866e+01", "1.5967575e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24", "2.1221866e+01", "1.6000910e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.05", "2.1221866e+01", "1.6034245e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.1", "2.1221866e+01", "1.6067580e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.15", "2.1221866e+01", "1.6100916e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.2", "2.1221866e+01", "1.6134251e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.25", "2.1221866e+01", "1.6167586e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.3", "2.1221866e+01", "1.6200921e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.35", "2.1221866e+01", "1.6234257e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.4", "2.1221866e+01", "1.6267592e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.45", "2.1221866e+01", "1.6300927e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.5", "2.1221866e+01", "1.6334262e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.55", "2.1221866e+01", "1.6367598e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.6", "2.1221866e+01", "1.6400933e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.65", "2.1221866e+01", "1.6434268e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.7", "2.1221866e+01", "1.6467603e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.75", "2.1221866e+01", "1.6500938e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.8", "2.1221866e+01", "1.6534274e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.85", "2.1221866e+01", "1.6567609e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.9", "2.1221866e+01", "1.6600944e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "24.95", "2.1221866e+01", "1.6634279e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25", "2.1221866e+01", "1.6667615e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.05", "2.1221866e+01", "1.6700950e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.1", "2.1221866e+01", "1.6734285e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.15", "2.1221866e+01", "1.6767620e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.2", "2.1221866e+01", "1.6800955e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.25", "2.1221866e+01", "1.6834291e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.3", "2.1221866e+01", "1.6867626e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.35", "2.1221866e+01", "1.6900961e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.4", "2.1221866e+01", "1.6934296e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.45", "2.1221866e+01", "1.6967632e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.5", "2.1221866e+01", "1.7000967e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.55", "2.1221866e+01", "1.7034302e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.6", "2.1221866e+01", "1.7067637e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.65", "2.1221866e+01", "1.7100973e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.7", "2.1221866e+01", "1.7134308e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.75", "2.1221866e+01", "1.7167643e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.8", "2.1221866e+01", "1.7200978e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.85", "2.1221866e+01", "1.7234313e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.9", "2.1221866e+01", "1.7267649e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "25.95", "2.1221866e+01", "1.7300984e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26", "2.1221866e+01", "1.7334319e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.05", "2.1221866e+01", "1.7367654e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.1", "2.1221866e+01", "1.7400990e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.15", "2.1221866e+01", "1.7434325e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.2", "2.1221866e+01", "1.7467660e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.25", "2.1221866e+01", "1.7500995e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.3", "2.1221866e+01", "1.7534331e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.35", "2.1221866e+01", "1.7567666e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.4", "2.1221866e+01", "1.7601001e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.45", "2.1221866e+01", "1.7634336e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.5", "2.1221866e+01", "1.7667671e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.55", "2.1221866e+01", "1.7701007e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.6", "2.1221866e+01", "1.7734342e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.65", "2.1221866e+01", "1.7767677e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.7", "2.1221866e+01", "1.7801012e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.75", "2.1221866e+01", "1.7834348e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.8", "2.1221866e+01", "1.7867683e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.85", "2.1221866e+01", "1.7901018e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.9", "2.1221866e+01", "1.7934353e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "26.95", "2.1221866e+01", "1.7967689e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27", "2.1221866e+01", "1.8001024e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.05", "2.1221866e+01", "1.8034359e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.1", "2.1221866e+01", "1.8067694e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.15", "2.1221866e+01", "1.8101029e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.2", "2.1221866e+01", "1.8134365e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.25", "2.1221866e+01", "1.8167700e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.3", "2.1221866e+01", "1.8201035e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.35", "2.1221866e+01", "1.8234370e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.4", "2.1221866e+01", "1.8267706e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.45", "2.1221866e+01", "1.8301041e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.5", "2.1221866e+01", "1.8334376e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.55", "2.1221866e+01", "1.8367711e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.6", "2.1221866e+01", "1.8401046e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.65", "2.1221866e+01", "1.8434382e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.7", "2.1221866e+01", "1.8467717e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.75", "2.1221866e+01", "1.8501052e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.8", "2.1221866e+01", "1.8534387e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.85", "2.1221866e+01", "1.8567723e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.9", "2.1221866e+01", "1.8601058e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "27.95", "2.1221866e+01", "1.8634393e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28", "2.1221866e+01", "1.8667728e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.05", "2.1221866e+01", "1.8701064e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.1", "2.1221866e+01", "1.8734399e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.15", "2.1221866e+01", "1.8767734e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.2", "2.1221866e+01", "1.8801069e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.25", "2.1221866e+01", "1.8834404e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.3", "2.1221866e+01", "1.8867740e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.35", "2.1221866e+01", "1.8901075e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.4", "2.1221866e+01", "1.8934410e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.45", "2.1221866e+01", "1.8967745e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.5", "2.1221866e+01", "1.9001081e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.55", "2.1221866e+01", "1.9034416e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.6", "2.1221866e+01", "1.9067751e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.65", "2.1221866e+01", "1.9101086e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.7", "2.1221866e+01", "1.9134422e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.75", "2.1221866e+01", "1.9167757e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.8", "2.1221866e+01", "1.9201092e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.85", "2.1221866e+01", "1.9234427e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.9", "2.1221866e+01", "1.9267762e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "28.95", "2.1221866e+01", "1.9301098e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29", "2.1221866e+01", "1.9334433e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.05", "2.1221866e+01", "1.9367768e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.1", "2.1221866e+01", "1.9401103e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.15", "2.1221866e+01", "1.9434439e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.2", "2.1221866e+01", "1.9467774e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.25", "2.1221866e+01", "1.9501109e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.3", "2.1221866e+01", "1.9534444e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.35", "2.1221866e+01", "1.9567780e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.4", "2.1221866e+01", "1.9601115e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.45", "2.1221866e+01", "1.9634450e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.5", "2.1221866e+01", "1.9667785e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.55", "2.1221866e+01", "1.9701120e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.6", "2.1221866e+01", "1.9734456e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.65", "2.1221866e+01", "1.9767791e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.7", "2.1221866e+01", "1.9801126e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.75", "2.1221866e+01", "1.9834461e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.8", "2.1221866e+01", "1.9867797e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.85", "2.1221866e+01", "1.9901132e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.9", "2.1221866e+01", "1.9934467e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "29.95", "2.1221866e+01", "1.9967802e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30", "2.1221866e+01", "2.0001137e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.05", "2.1221866e+01", "2.0034473e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.1", "2.1221866e+01", "2.0067808e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.15", "2.1221866e+01", "2.0101143e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.2", "2.1221866e+01", "2.0134478e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.25", "2.1221866e+01", "2.0167814e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.3", "2.1221866e+01", "2.0201149e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.35", "2.1221866e+01", "2.0234484e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.4", "2.1221866e+01", "2.0267819e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.45", "2.1221866e+01", "2.0301155e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.5", "2.1221866e+01", "2.0334490e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.55", "2.1221866e+01", "2.0367825e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.6", "2.1221866e+01", "2.0401160e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.65", "2.1221866e+01", "2.0434495e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.7", "2.1221866e+01", "2.0467831e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.75", "2.1221866e+01", "2.0501166e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.8", "2.1221866e+01", "2.0534501e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.85", "2.1221866e+01", "2.0567836e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.9", "2.1221866e+01", "2.0601172e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "30.95", "2.1221866e+01", "2.0634507e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31", "2.1221866e+01", "2.0667842e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.05", "2.1221866e+01", "2.0701177e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.1", "2.1221866e+01", "2.0734513e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.15", "2.1221866e+01", "2.0767848e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.2", "2.1221866e+01", "2.0801183e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.25", "2.1221866e+01", "2.0834518e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.3", "2.1221866e+01", "2.0867853e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.35", "2.1221866e+01", "2.0901189e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.4", "2.1221866e+01", "2.0934524e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.45", "2.1221866e+01", "2.0967859e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.5", "2.1221866e+01", "2.1001194e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.55", "2.1221866e+01", "2.1034530e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.6", "2.1221866e+01", "2.1067865e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.65", "2.1221866e+01", "2.1101200e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.7", "2.1221866e+01", "2.1134535e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.75", "2.1221866e+01", "2.1167871e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.8", "2.1221866e+01", "2.1201206e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.85", "2.1221866e+01", "2.1234541e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.9", "2.1221866e+01", "2.1267876e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "31.95", "2.1221866e+01", "2.1301211e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32", "2.1221866e+01", "2.1334547e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.05", "2.1221866e+01", "2.1367882e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.1", "2.1221866e+01", "2.1401217e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.15", "2.1221866e+01", "2.1434552e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.2", "2.1221866e+01", "2.1467888e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.25", "2.1221866e+01", "2.1501223e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.3", "2.1221866e+01", "2.1534558e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.35", "2.1221866e+01", "2.1567893e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.4", "2.1221866e+01", "2.1601228e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.45", "2.1221866e+01", "2.1634564e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.5", "2.1221866e+01", "2.1667899e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.55", "2.1221866e+01", "2.1701234e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.6", "2.1221866e+01", "2.1734569e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.65", "2.1221866e+01", "2.1767905e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.7", "2.1221866e+01", "2.1801240e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.75", "2.1221866e+01", "2.1834575e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.8", "2.1221866e+01", "2.1867910e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.85", "2.1221866e+01", "2.1901246e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.9", "2.1221866e+01", "2.1934581e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "32.95", "2.1221866e+01", "2.1967916e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33", "2.1221866e+01", "2.2001251e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.05", "2.1221866e+01", "2.2034586e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.1", "2.1221866e+01", "2.2067922e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.15", "2.1221866e+01", "2.2101257e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.2", "2.1221866e+01", "2.2134592e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.25", "2.1221866e+01", "2.2167927e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.3", "2.1221866e+01", "2.2201263e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.35", "2.1221866e+01", "2.2234598e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.4", "2.1221866e+01", "2.2267933e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.45", "2.1221866e+01", "2.2301268e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.5", "2.1221866e+01", "2.2334604e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.55", "2.1221866e+01", "2.2367939e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.6", "2.1221866e+01", "2.2401274e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.65", "2.1221866e+01", "2.2434609e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.7", "2.1221866e+01", "2.2467944e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.75", "2.1221866e+01", "2.2501280e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.8", "2.1221866e+01", "2.2534615e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.85", "2.1221866e+01", "2.2567950e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.9", "2.1221866e+01", "2.2601285e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "33.95", "2.1221866e+01", "2.2634621e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34", "2.1221866e+01", "2.2667956e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.05", "2.1221866e+01", "2.2701291e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.1", "2.1221866e+01", "2.2734626e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.15", "2.1221866e+01", "2.2767962e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.2", "2.1221866e+01", "2.2801297e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.25", "2.1221866e+01", "2.2834632e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.3", "2.1221866e+01", "2.2867967e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.35", "2.1221866e+01", "2.2901302e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.4", "2.1221866e+01", "2.2934638e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.45", "2.1221866e+01", "2.2967973e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.5", "2.1221866e+01", "2.3001308e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.55", "2.1221866e+01", "2.3034643e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.6", "2.1221866e+01", "2.3067979e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.65", "2.1221866e+01", "2.3101314e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.7", "2.1221866e+01", "2.3134649e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.75", "2.1221866e+01", "2.3167984e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.8", "2.1221866e+01", "2.3201319e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.85", "2.1221866e+01", "2.3234655e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.9", "2.1221866e+01", "2.3267990e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "34.95", "2.1221866e+01", "2.3301325e+00", "1.0"
     .AddTabulatedSurfaceImpedanceFittingValue "35", "2.1221866e+01", "2.3334660e+00", "1.0"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
     .DispersiveFittingSchemeTabSI "Nth Order"
     .MaximalOrderNthModelFitTabSI "10"
     .ErrorLimitNthModelFitTabSI "0.1"
     .UseOnlyDataInSimFreqRangeNthModelTabSI "False"
     .NLAnisotropy "False"
     .NLAStackingFactor "1"
     .NLADirectionX "1"
     .NLADirectionY "0"
     .NLADirectionZ "0"
     .Colour "0.423529", "0.423529", "0.423529" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ new component: component1

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Component.New "component1"

'@ define brick: component1:substrate

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Brick
     .Reset 
     .Name "substrate" 
     .Component "component1" 
     .Material "Folder1/Kapton_Polyimide" 
     .Xrange "-5", "5" 
     .Yrange "-6", "6" 
     .Zrange "0", ".125" 
     .Create
End With

'@ define brick: component1:ground

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Brick
     .Reset 
     .Name "ground" 
     .Component "component1" 
     .Material "Folder1/Aluminium_ground" 
     .Xrange "-5", "5" 
     .Yrange "-6", "6" 
     .Zrange "-0.160", "-0.125" 
     .Create
End With

'@ define brick: component1:patch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Brick
     .Reset 
     .Name "patch" 
     .Component "component1" 
     .Material "Folder1/Aluminium_ground" 
     .Xrange "-1.755", "1.755" 
     .Yrange "-1.39", "1.39" 
     .Zrange ".125", ".125" 
     .Create
End With

'@ define brick: component1:feed

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Brick
     .Reset 
     .Name "feed" 
     .Component "component1" 
     .Material "Folder1/Aluminium_ground" 
     .Xrange "-.14", ".14" 
     .Yrange "-6", "-.44" 
     .Zrange ".125", ".125" 
     .Create
End With

'@ define port: 1

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Port 
     .Reset 
     .PortNumber "1" 
     .Label ""
     .Folder ""
     .NumberOfModes "1"
     .AdjustPolarization "False"
     .PolarizationAngle "0.0"
     .ReferencePlaneDistance "0"
     .TextSize "50"
     .TextMaxLimit "1"
     .Coordinates "Free"
     .Orientation "ymin"
     .PortOnBound "False"
     .ClipPickedPortToBound "False"
     .Xrange "-1", "1"
     .Yrange "-6", "-6"
     .Zrange "-.035", ".75"
     .XrangeAdd "0.0", "0.0"
     .YrangeAdd "0.0", "0.0"
     .ZrangeAdd "0.0", "0.0"
     .SingleEnded "False"
     .WaveguideMonitor "False"
     .Create 
End With

'@ define time domain solver parameters

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Mesh.SetCreator "High Frequency" 

With Solver 
     .Method "Hexahedral"
     .CalculationType "TD-S"
     .StimulationPort "All"
     .StimulationMode "All"
     .SteadyStateLimit "-40"
     .MeshAdaption "False"
     .AutoNormImpedance "False"
     .NormingImpedance "50"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With

'@ define monitors (using arbitrary values)

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Monitor
          .Reset 
          .Domain "Frequency"
          .FieldType "Farfield"
          .ExportFarfieldSource "False" 
          .UseSubvolume "False" 
          .Coordinates "Structure" 
          .SetSubvolume "-5", "5", "-6", "6", "-0.035", "0.75" 
          .SetSubvolumeOffset "10", "10", "10", "10", "10", "10" 
          .SetSubvolumeInflateWithOffset "False" 
          .SetSubvolumeOffsetType "FractionOfWavelength" 
          .EnableNearfieldCalculation "True" 
          .CreateUsingArbitraryValues "18.5;28.5"
End With

'@ farfield plot options

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With FarfieldPlot 
     .Plottype "3D" 
     .Vary "angle1" 
     .Theta "90" 
     .Phi "90" 
     .Step "5" 
     .Step2 "5" 
     .SetLockSteps "True" 
     .SetPlotRangeOnly "False" 
     .SetThetaStart "0" 
     .SetThetaEnd "180" 
     .SetPhiStart "0" 
     .SetPhiEnd "360" 
     .SetTheta360 "False" 
     .SymmetricRange "False" 
     .SetTimeDomainFF "False" 
     .SetFrequency "-1" 
     .SetTime "0" 
     .SetColorByValue "True" 
     .DrawStepLines "False" 
     .DrawIsoLongitudeLatitudeLines "False" 
     .ShowStructure "True" 
     .ShowStructureProfile "True" 
     .SetStructureTransparent "False" 
     .SetFarfieldTransparent "False" 
     .AspectRatio "Free" 
     .ShowGridlines "True" 
     .SetSpecials "enablepolarextralines" 
     .SetPlotMode "Directivity" 
     .Distance "1" 
     .UseFarfieldApproximation "True" 
     .IncludeUnitCellSidewalls "True" 
     .SetScaleLinear "False" 
     .SetLogRange "40" 
     .SetLogNorm "0" 
     .DBUnit "0" 
     .SetMaxReferenceMode "abs" 
     .EnableFixPlotMaximum "False" 
     .SetFixPlotMaximumValue "1" 
     .SetInverseAxialRatio "False" 
     .SetAxesType "user" 
     .SetAntennaType "unknown" 
     .Phistart "1.000000e+00", "0.000000e+00", "0.000000e+00" 
     .Thetastart "0.000000e+00", "0.000000e+00", "1.000000e+00" 
     .PolarizationVector "0.000000e+00", "1.000000e+00", "0.000000e+00" 
     .SetCoordinateSystemType "spherical" 
     .SetAutomaticCoordinateSystem "True" 
     .SetPolarizationType "Linear" 
     .SlantAngle 0.000000e+00 
     .Origin "bbox" 
     .Userorigin "0.000000e+00", "0.000000e+00", "0.000000e+00" 
     .SetUserDecouplingPlane "False" 
     .UseDecouplingPlane "False" 
     .DecouplingPlaneAxis "X" 
     .DecouplingPlanePosition "0.000000e+00" 
     .LossyGround "False" 
     .GroundEpsilon "1" 
     .GroundKappa "0" 
     .EnablePhaseCenterCalculation "False" 
     .SetPhaseCenterAngularLimit "3.000000e+01" 
     .SetPhaseCenterComponent "boresight" 
     .SetPhaseCenterPlane "both" 
     .ShowPhaseCenter "True" 
     .ClearCuts 
     .AddCut "lateral", "0", "1"  
     .AddCut "lateral", "90", "1"  
     .AddCut "polar", "90", "1"  

     .StoreSettings
End With

'@ farfield plot options

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With FarfieldPlot 
     .Plottype "Polar" 
     .Vary "angle1" 
     .Theta "90" 
     .Phi "90" 
     .Step "1" 
     .Step2 "1" 
     .SetLockSteps "True" 
     .SetPlotRangeOnly "False" 
     .SetThetaStart "0" 
     .SetThetaEnd "180" 
     .SetPhiStart "0" 
     .SetPhiEnd "360" 
     .SetTheta360 "False" 
     .SymmetricRange "False" 
     .SetTimeDomainFF "False" 
     .SetFrequency "-1" 
     .SetTime "0" 
     .SetColorByValue "True" 
     .DrawStepLines "False" 
     .DrawIsoLongitudeLatitudeLines "False" 
     .ShowStructure "True" 
     .ShowStructureProfile "True" 
     .SetStructureTransparent "False" 
     .SetFarfieldTransparent "False" 
     .AspectRatio "Free" 
     .ShowGridlines "True" 
     .SetSpecials "enablepolarextralines" 
     .SetPlotMode "Directivity" 
     .Distance "1" 
     .UseFarfieldApproximation "True" 
     .IncludeUnitCellSidewalls "True" 
     .SetScaleLinear "False" 
     .SetLogRange "40" 
     .SetLogNorm "0" 
     .DBUnit "0" 
     .SetMaxReferenceMode "abs" 
     .EnableFixPlotMaximum "False" 
     .SetFixPlotMaximumValue "1" 
     .SetInverseAxialRatio "False" 
     .SetAxesType "user" 
     .SetAntennaType "unknown" 
     .Phistart "1.000000e+00", "0.000000e+00", "0.000000e+00" 
     .Thetastart "0.000000e+00", "0.000000e+00", "1.000000e+00" 
     .PolarizationVector "0.000000e+00", "1.000000e+00", "0.000000e+00" 
     .SetCoordinateSystemType "spherical" 
     .SetAutomaticCoordinateSystem "True" 
     .SetPolarizationType "Linear" 
     .SlantAngle 0.000000e+00 
     .Origin "bbox" 
     .Userorigin "0.000000e+00", "0.000000e+00", "0.000000e+00" 
     .SetUserDecouplingPlane "False" 
     .UseDecouplingPlane "False" 
     .DecouplingPlaneAxis "X" 
     .DecouplingPlanePosition "0.000000e+00" 
     .LossyGround "False" 
     .GroundEpsilon "1" 
     .GroundKappa "0" 
     .EnablePhaseCenterCalculation "False" 
     .SetPhaseCenterAngularLimit "3.000000e+01" 
     .SetPhaseCenterComponent "boresight" 
     .SetPhaseCenterPlane "both" 
     .ShowPhaseCenter "True" 
     .ClearCuts 
     .AddCut "lateral", "0", "1"  
     .AddCut "lateral", "90", "1"  
     .AddCut "polar", "90", "1"  

     .StoreSettings
End With

'@ farfield plot options

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With FarfieldPlot 
     .Plottype "3D" 
     .Vary "angle1" 
     .Theta "90" 
     .Phi "90" 
     .Step "5" 
     .Step2 "5" 
     .SetLockSteps "True" 
     .SetPlotRangeOnly "False" 
     .SetThetaStart "0" 
     .SetThetaEnd "180" 
     .SetPhiStart "0" 
     .SetPhiEnd "360" 
     .SetTheta360 "False" 
     .SymmetricRange "False" 
     .SetTimeDomainFF "False" 
     .SetFrequency "-1" 
     .SetTime "0" 
     .SetColorByValue "True" 
     .DrawStepLines "False" 
     .DrawIsoLongitudeLatitudeLines "False" 
     .ShowStructure "True" 
     .ShowStructureProfile "True" 
     .SetStructureTransparent "False" 
     .SetFarfieldTransparent "False" 
     .AspectRatio "Free" 
     .ShowGridlines "True" 
     .SetSpecials "enablepolarextralines" 
     .SetPlotMode "Directivity" 
     .Distance "1" 
     .UseFarfieldApproximation "True" 
     .IncludeUnitCellSidewalls "True" 
     .SetScaleLinear "False" 
     .SetLogRange "40" 
     .SetLogNorm "0" 
     .DBUnit "0" 
     .SetMaxReferenceMode "abs" 
     .EnableFixPlotMaximum "False" 
     .SetFixPlotMaximumValue "1" 
     .SetInverseAxialRatio "False" 
     .SetAxesType "user" 
     .SetAntennaType "unknown" 
     .Phistart "1.000000e+00", "0.000000e+00", "0.000000e+00" 
     .Thetastart "0.000000e+00", "0.000000e+00", "1.000000e+00" 
     .PolarizationVector "0.000000e+00", "1.000000e+00", "0.000000e+00" 
     .SetCoordinateSystemType "spherical" 
     .SetAutomaticCoordinateSystem "True" 
     .SetPolarizationType "Linear" 
     .SlantAngle 0.000000e+00 
     .Origin "bbox" 
     .Userorigin "0.000000e+00", "0.000000e+00", "0.000000e+00" 
     .SetUserDecouplingPlane "False" 
     .UseDecouplingPlane "False" 
     .DecouplingPlaneAxis "X" 
     .DecouplingPlanePosition "0.000000e+00" 
     .LossyGround "False" 
     .GroundEpsilon "1" 
     .GroundKappa "0" 
     .EnablePhaseCenterCalculation "False" 
     .SetPhaseCenterAngularLimit "3.000000e+01" 
     .SetPhaseCenterComponent "boresight" 
     .SetPhaseCenterPlane "both" 
     .ShowPhaseCenter "True" 
     .ClearCuts 
     .AddCut "lateral", "0", "1"  
     .AddCut "lateral", "90", "1"  
     .AddCut "polar", "90", "1"  

     .StoreSettings
End With

'@ farfield plot options

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With FarfieldPlot 
     .Plottype "Polar" 
     .Vary "angle1" 
     .Theta "90" 
     .Phi "90" 
     .Step "1" 
     .Step2 "1" 
     .SetLockSteps "True" 
     .SetPlotRangeOnly "False" 
     .SetThetaStart "0" 
     .SetThetaEnd "180" 
     .SetPhiStart "0" 
     .SetPhiEnd "360" 
     .SetTheta360 "False" 
     .SymmetricRange "False" 
     .SetTimeDomainFF "False" 
     .SetFrequency "-1" 
     .SetTime "0" 
     .SetColorByValue "True" 
     .DrawStepLines "False" 
     .DrawIsoLongitudeLatitudeLines "False" 
     .ShowStructure "True" 
     .ShowStructureProfile "True" 
     .SetStructureTransparent "False" 
     .SetFarfieldTransparent "True" 
     .AspectRatio "Free" 
     .ShowGridlines "True" 
     .SetSpecials "enablepolarextralines" 
     .SetPlotMode "Directivity" 
     .Distance "1" 
     .UseFarfieldApproximation "True" 
     .IncludeUnitCellSidewalls "True" 
     .SetScaleLinear "False" 
     .SetLogRange "40" 
     .SetLogNorm "0" 
     .DBUnit "0" 
     .SetMaxReferenceMode "abs" 
     .EnableFixPlotMaximum "False" 
     .SetFixPlotMaximumValue "1" 
     .SetInverseAxialRatio "False" 
     .SetAxesType "user" 
     .SetAntennaType "unknown" 
     .Phistart "1.000000e+00", "0.000000e+00", "0.000000e+00" 
     .Thetastart "0.000000e+00", "0.000000e+00", "1.000000e+00" 
     .PolarizationVector "0.000000e+00", "1.000000e+00", "0.000000e+00" 
     .SetCoordinateSystemType "spherical" 
     .SetAutomaticCoordinateSystem "True" 
     .SetPolarizationType "Linear" 
     .SlantAngle 0.000000e+00 
     .Origin "bbox" 
     .Userorigin "0.000000e+00", "0.000000e+00", "0.000000e+00" 
     .SetUserDecouplingPlane "False" 
     .UseDecouplingPlane "False" 
     .DecouplingPlaneAxis "X" 
     .DecouplingPlanePosition "0.000000e+00" 
     .LossyGround "False" 
     .GroundEpsilon "1" 
     .GroundKappa "0" 
     .EnablePhaseCenterCalculation "False" 
     .SetPhaseCenterAngularLimit "3.000000e+01" 
     .SetPhaseCenterComponent "boresight" 
     .SetPhaseCenterPlane "both" 
     .ShowPhaseCenter "True" 
     .ClearCuts 
     .AddCut "lateral", "0", "1"  
     .AddCut "lateral", "90", "1"  
     .AddCut "polar", "90", "1"  

     .StoreSettings
End With

'@ define farfield monitor: farfield (f=29.5)

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Monitor 
     .Reset 
     .Name "farfield (f=29.5)" 
     .Domain "Frequency" 
     .FieldType "Farfield" 
     .MonitorValue "29.5" 
     .ExportFarfieldSource "False" 
     .UseSubvolume "False" 
     .Coordinates "Structure" 
     .SetSubvolume "-5", "5", "-6", "6", "-0.035", "0.75" 
     .SetSubvolumeOffset "10", "10", "10", "10", "10", "10" 
     .SetSubvolumeInflateWithOffset "False" 
     .SetSubvolumeOffsetType "FractionOfWavelength" 
     .EnableNearfieldCalculation "True" 
     .Create 
End With

'@ farfield plot options

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With FarfieldPlot 
     .Plottype "3D" 
     .Vary "angle1" 
     .Theta "90" 
     .Phi "90" 
     .Step "5" 
     .Step2 "5" 
     .SetLockSteps "True" 
     .SetPlotRangeOnly "False" 
     .SetThetaStart "0" 
     .SetThetaEnd "180" 
     .SetPhiStart "0" 
     .SetPhiEnd "360" 
     .SetTheta360 "False" 
     .SymmetricRange "False" 
     .SetTimeDomainFF "False" 
     .SetFrequency "28.5" 
     .SetTime "0" 
     .SetColorByValue "True" 
     .DrawStepLines "False" 
     .DrawIsoLongitudeLatitudeLines "False" 
     .ShowStructure "True" 
     .ShowStructureProfile "True" 
     .SetStructureTransparent "False" 
     .SetFarfieldTransparent "True" 
     .AspectRatio "Free" 
     .ShowGridlines "True" 
     .SetSpecials "enablepolarextralines" 
     .SetPlotMode "Directivity" 
     .Distance "1" 
     .UseFarfieldApproximation "True" 
     .IncludeUnitCellSidewalls "True" 
     .SetScaleLinear "False" 
     .SetLogRange "40" 
     .SetLogNorm "0" 
     .DBUnit "0" 
     .SetMaxReferenceMode "abs" 
     .EnableFixPlotMaximum "False" 
     .SetFixPlotMaximumValue "1" 
     .SetInverseAxialRatio "False" 
     .SetAxesType "user" 
     .SetAntennaType "directional_circular" 
     .Phistart "1.000000e+00", "0.000000e+00", "0.000000e+00" 
     .Thetastart "0.000000e+00", "0.000000e+00", "1.000000e+00" 
     .PolarizationVector "0.000000e+00", "1.000000e+00", "0.000000e+00" 
     .SetCoordinateSystemType "ludwig3" 
     .SetAutomaticCoordinateSystem "True" 
     .SetPolarizationType "Circular" 
     .SlantAngle 0.000000e+00 
     .Origin "bbox" 
     .Userorigin "0.000000e+00", "0.000000e+00", "0.000000e+00" 
     .SetUserDecouplingPlane "False" 
     .UseDecouplingPlane "False" 
     .DecouplingPlaneAxis "X" 
     .DecouplingPlanePosition "0.000000e+00" 
     .LossyGround "False" 
     .GroundEpsilon "1" 
     .GroundKappa "0" 
     .EnablePhaseCenterCalculation "False" 
     .SetPhaseCenterAngularLimit "3.000000e+01" 
     .SetPhaseCenterComponent "boresight" 
     .SetPhaseCenterPlane "both" 
     .ShowPhaseCenter "True" 
     .ClearCuts 
     .AddCut "lateral", "0", "1"  
     .AddCut "lateral", "90", "1"  
     .AddCut "polar", "90", "1"  

     .StoreSettings
End With

'@ delete monitors

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Monitor.Delete "e-field (f=24.11)" 
Monitor.Delete "e-field (f=29.11)" 
Monitor.Delete "farfield (f=24.11)" 
Monitor.Delete "farfield (f=28.9)" 
Monitor.Delete "farfield (f=29.11)" 
Monitor.Delete "farfield (f=29.23)" 
Monitor.Delete "farfield (f=29.5)"

'@ define brick: component1:notch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Brick
     .Reset 
     .Name "notch" 
     .Component "component1" 
     .Material "Vacuum" 
     .Xrange "-.24", ".24" 
     .Yrange "-1.39", "-.44" 
     .Zrange ".125", ".125" 
     .Create
End With

'@ boolean subtract shapes: component1:patch, component1:notch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Solid.Subtract "component1:patch", "component1:notch"

'@ define brick: component1:spacer

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Brick
     .Reset 
     .Name "spacer" 
     .Component "component1" 
     .Material "Folder1/Kapton_Polyimide" 
     .Xrange "-5", "5" 
     .Yrange "-6", "6" 
     .Zrange "-.125", "0" 
     .Create
End With

'@ define brick: component1:amc_patch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Brick
     .Reset 
     .Name "amc_patch" 
     .Component "component1" 
     .Material "Folder1/Aluminium_ground" 
     .Xrange "-4.85", "-2.65" 
     .Yrange "-4.85", "-2.65" 
     .Zrange "0", "0" 
     .Create
End With

'@ transform: translate component1:amc_patch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch" 
     .Vector "2.5", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "3" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch" 
     .Vector "0", "2.5", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "3" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_1

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_1" 
     .Vector "0", "2.5", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "3" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_2

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_2" 
     .Vector "0", "2.5", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "3" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_3

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_3" 
     .Vector "0", "2.5", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "3" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ modify port: 1

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Port 
     .Reset 
     .LoadContentForModify "1" 
     .Label ""
     .Folder ""
     .NumberOfModes "1"
     .AdjustPolarization "False"
     .PolarizationAngle "0.0"
     .ReferencePlaneDistance "0"
     .TextSize "50"
     .TextMaxLimit "1"
     .Coordinates "Free"
     .Orientation "ymin"
     .PortOnBound "False"
     .ClipPickedPortToBound "False"
     .Xrange "-1", "1"
     .Yrange "-6", "-6"
     .Zrange "-.160", ".75"
     .XrangeAdd "0.0", "0.0"
     .YrangeAdd "0.0", "0.0"
     .ZrangeAdd "0.0", "0.0"
     .SingleEnded "False"
     .Shield "none"
     .WaveguideMonitor "False"
     .Modify 
End With

'@ farfield plot options

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With FarfieldPlot 
     .Plottype "3D" 
     .Vary "angle1" 
     .Theta "90" 
     .Phi "90" 
     .Step "5" 
     .Step2 "5" 
     .SetLockSteps "True" 
     .SetPlotRangeOnly "False" 
     .SetThetaStart "0" 
     .SetThetaEnd "180" 
     .SetPhiStart "0" 
     .SetPhiEnd "360" 
     .SetTheta360 "False" 
     .SymmetricRange "False" 
     .SetTimeDomainFF "False" 
     .SetFrequency "28.5" 
     .SetTime "0" 
     .SetColorByValue "True" 
     .DrawStepLines "False" 
     .DrawIsoLongitudeLatitudeLines "False" 
     .ShowStructure "True" 
     .ShowStructureProfile "True" 
     .SetStructureTransparent "False" 
     .SetFarfieldTransparent "True" 
     .AspectRatio "Free" 
     .ShowGridlines "True" 
     .SetSpecials "enablepolarextralines" 
     .SetPlotMode "Directivity" 
     .Distance "1" 
     .UseFarfieldApproximation "True" 
     .IncludeUnitCellSidewalls "True" 
     .SetScaleLinear "False" 
     .SetLogRange "40" 
     .SetLogNorm "0" 
     .DBUnit "0" 
     .SetMaxReferenceMode "abs" 
     .EnableFixPlotMaximum "False" 
     .SetFixPlotMaximumValue "1" 
     .SetInverseAxialRatio "False" 
     .SetAxesType "user" 
     .SetAntennaType "unknown" 
     .Phistart "1.000000e+00", "0.000000e+00", "0.000000e+00" 
     .Thetastart "0.000000e+00", "0.000000e+00", "1.000000e+00" 
     .PolarizationVector "0.000000e+00", "1.000000e+00", "0.000000e+00" 
     .SetCoordinateSystemType "spherical" 
     .SetAutomaticCoordinateSystem "True" 
     .SetPolarizationType "Linear" 
     .SlantAngle 0.000000e+00 
     .Origin "bbox" 
     .Userorigin "0.000000e+00", "0.000000e+00", "0.000000e+00" 
     .SetUserDecouplingPlane "False" 
     .UseDecouplingPlane "False" 
     .DecouplingPlaneAxis "X" 
     .DecouplingPlanePosition "0.000000e+00" 
     .LossyGround "False" 
     .GroundEpsilon "1" 
     .GroundKappa "0" 
     .EnablePhaseCenterCalculation "False" 
     .SetPhaseCenterAngularLimit "3.000000e+01" 
     .SetPhaseCenterComponent "boresight" 
     .SetPhaseCenterPlane "both" 
     .ShowPhaseCenter "True" 
     .ClearCuts 
     .AddCut "lateral", "0", "1"  
     .AddCut "lateral", "90", "1"  
     .AddCut "polar", "90", "1"  

     .StoreSettings
End With

'@ define farfield monitor: farfield (f=21.7)

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Monitor 
     .Reset 
     .Name "farfield (f=21.7)" 
     .Domain "Frequency" 
     .FieldType "Farfield" 
     .MonitorValue "21.7" 
     .ExportFarfieldSource "False" 
     .UseSubvolume "False" 
     .Coordinates "Structure" 
     .SetSubvolume "-5", "5", "-6", "6", "-0.16", "0.75" 
     .SetSubvolumeOffset "10", "10", "10", "10", "10", "10" 
     .SetSubvolumeInflateWithOffset "False" 
     .SetSubvolumeOffsetType "FractionOfWavelength" 
     .EnableNearfieldCalculation "True" 
     .Create 
End With

'@ delete shapes

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Solid.Delete "component1:amc_patch" 
Solid.Delete "component1:amc_patch_1" 
Solid.Delete "component1:amc_patch_1_1" 
Solid.Delete "component1:amc_patch_1_2" 
Solid.Delete "component1:amc_patch_1_3" 
Solid.Delete "component1:amc_patch_2" 
Solid.Delete "component1:amc_patch_2_1" 
Solid.Delete "component1:amc_patch_2_2" 
Solid.Delete "component1:amc_patch_2_3" 
Solid.Delete "component1:amc_patch_3" 
Solid.Delete "component1:amc_patch_3_1" 
Solid.Delete "component1:amc_patch_3_2" 
Solid.Delete "component1:amc_patch_3_3" 
Solid.Delete "component1:amc_patch_4" 
Solid.Delete "component1:amc_patch_5" 
Solid.Delete "component1:amc_patch_6"

'@ define brick: component1:amc_patch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Brick
     .Reset 
     .Name "amc_patch" 
     .Component "component1" 
     .Material "Folder1/Aluminium_ground" 
     .Xrange "-4.2", "-3.4" 
     .Yrange "-4.2", "-3.4" 
     .Zrange "0", "0" 
     .Create
End With

'@ transform: translate component1:amc_patch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch" 
     .Vector "1.1", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "7" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch" 
     .Vector "0", "1.45", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "5" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_1

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_1" 
     .Vector "0", "1.9", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "4" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_2

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_2" 
     .Vector "0", "1.9", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "4" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_3

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_3" 
     .Vector "0", "1.9", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "4" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_4

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_4" 
     .Vector "0", "1.9", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "4" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ delete shapes

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Solid.Delete "component1:amc_patch_1_1" 
Solid.Delete "component1:amc_patch_1_2" 
Solid.Delete "component1:amc_patch_1_3" 
Solid.Delete "component1:amc_patch_1_4"

'@ delete shapes

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Solid.Delete "component1:amc_patch_2_1" 
Solid.Delete "component1:amc_patch_2_2" 
Solid.Delete "component1:amc_patch_2_3" 
Solid.Delete "component1:amc_patch_2_4"

'@ delete shapes

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Solid.Delete "component1:amc_patch_3_1" 
Solid.Delete "component1:amc_patch_3_2" 
Solid.Delete "component1:amc_patch_3_3" 
Solid.Delete "component1:amc_patch_3_4"

'@ delete shapes

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Solid.Delete "component1:amc_patch_4_1" 
Solid.Delete "component1:amc_patch_4_2" 
Solid.Delete "component1:amc_patch_4_3" 
Solid.Delete "component1:amc_patch_4_4"

'@ delete shapes

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Solid.Delete "component1:amc_patch_10" 
Solid.Delete "component1:amc_patch_6" 
Solid.Delete "component1:amc_patch_7" 
Solid.Delete "component1:amc_patch_8" 
Solid.Delete "component1:amc_patch_9"

'@ transform: translate component1:amc_patch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch" 
     .Vector "0", "1.45", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "5" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_1

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_1" 
     .Vector "0", "1.45", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "5" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_2

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_2" 
     .Vector "0", "1.45", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "5" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_3

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_3" 
     .Vector "0", "1.45", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "5" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_4

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_4" 
     .Vector "0", "1.45", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "5" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_5

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_5" 
     .Vector "0", "1.45", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "5" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ delete shapes

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Solid.Delete "component1:amc_patch_10" 
Solid.Delete "component1:amc_patch_1_1" 
Solid.Delete "component1:amc_patch_1_2" 
Solid.Delete "component1:amc_patch_1_3" 
Solid.Delete "component1:amc_patch_1_4" 
Solid.Delete "component1:amc_patch_1_5" 
Solid.Delete "component1:amc_patch_2_1" 
Solid.Delete "component1:amc_patch_2_2" 
Solid.Delete "component1:amc_patch_2_3" 
Solid.Delete "component1:amc_patch_2_4" 
Solid.Delete "component1:amc_patch_2_5" 
Solid.Delete "component1:amc_patch_3_1" 
Solid.Delete "component1:amc_patch_3_2" 
Solid.Delete "component1:amc_patch_3_3" 
Solid.Delete "component1:amc_patch_3_4" 
Solid.Delete "component1:amc_patch_3_5" 
Solid.Delete "component1:amc_patch_4_1" 
Solid.Delete "component1:amc_patch_4_2" 
Solid.Delete "component1:amc_patch_4_3" 
Solid.Delete "component1:amc_patch_4_4" 
Solid.Delete "component1:amc_patch_4_5" 
Solid.Delete "component1:amc_patch_5_1" 
Solid.Delete "component1:amc_patch_5_2" 
Solid.Delete "component1:amc_patch_5_3" 
Solid.Delete "component1:amc_patch_5_4" 
Solid.Delete "component1:amc_patch_5_5" 
Solid.Delete "component1:amc_patch_6" 
Solid.Delete "component1:amc_patch_7" 
Solid.Delete "component1:amc_patch_8" 
Solid.Delete "component1:amc_patch_9"

'@ delete shapes

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
Solid.Delete "component1:amc_patch_1" 
Solid.Delete "component1:amc_patch_11" 
Solid.Delete "component1:amc_patch_12" 
Solid.Delete "component1:amc_patch_2" 
Solid.Delete "component1:amc_patch_3" 
Solid.Delete "component1:amc_patch_4" 
Solid.Delete "component1:amc_patch_5"

'@ transform: translate component1:amc_patch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch" 
     .Vector "1.1", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "7" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch" 
     .Vector "0", "1.1", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "7" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_1

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_1" 
     .Vector "0", "1.1", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "7" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_2

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_2" 
     .Vector "0", "1.1", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "7" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_3

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_3" 
     .Vector "0", "1.1", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "7" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_4

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_4" 
     .Vector "0", "1.1", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "7" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_5

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_5" 
     .Vector "0", "1.1", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "7" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_6

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_6" 
     .Vector "0", "1.1", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "7" 
     .MultipleSelection "True" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:amc_patch_7

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With Transform 
     .Reset 
     .Name "component1:amc_patch_7" 
     .Vector "0", "1.1", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "7" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ farfield plot options

'[VERSION]2021.1|30.0.1|20201110[/VERSION]
With FarfieldPlot 
     .Plottype "Polar" 
     .Vary "angle1" 
     .Theta "90" 
     .Phi "90" 
     .Step "1" 
     .Step2 "1" 
     .SetLockSteps "True" 
     .SetPlotRangeOnly "False" 
     .SetThetaStart "0" 
     .SetThetaEnd "180" 
     .SetPhiStart "0" 
     .SetPhiEnd "360" 
     .SetTheta360 "False" 
     .SymmetricRange "False" 
     .SetTimeDomainFF "False" 
     .SetFrequency "28.5" 
     .SetTime "0" 
     .SetColorByValue "True" 
     .DrawStepLines "False" 
     .DrawIsoLongitudeLatitudeLines "False" 
     .ShowStructure "True" 
     .ShowStructureProfile "True" 
     .SetStructureTransparent "False" 
     .SetFarfieldTransparent "True" 
     .AspectRatio "Free" 
     .ShowGridlines "True" 
     .SetSpecials "enablepolarextralines" 
     .SetPlotMode "Directivity" 
     .Distance "1" 
     .UseFarfieldApproximation "True" 
     .IncludeUnitCellSidewalls "True" 
     .SetScaleLinear "False" 
     .SetLogRange "40" 
     .SetLogNorm "0" 
     .DBUnit "0" 
     .SetMaxReferenceMode "abs" 
     .EnableFixPlotMaximum "False" 
     .SetFixPlotMaximumValue "1" 
     .SetInverseAxialRatio "False" 
     .SetAxesType "user" 
     .SetAntennaType "unknown" 
     .Phistart "1.000000e+00", "0.000000e+00", "0.000000e+00" 
     .Thetastart "0.000000e+00", "0.000000e+00", "1.000000e+00" 
     .PolarizationVector "0.000000e+00", "1.000000e+00", "0.000000e+00" 
     .SetCoordinateSystemType "spherical" 
     .SetAutomaticCoordinateSystem "True" 
     .SetPolarizationType "Linear" 
     .SlantAngle 0.000000e+00 
     .Origin "bbox" 
     .Userorigin "0.000000e+00", "0.000000e+00", "0.000000e+00" 
     .SetUserDecouplingPlane "False" 
     .UseDecouplingPlane "False" 
     .DecouplingPlaneAxis "X" 
     .DecouplingPlanePosition "0.000000e+00" 
     .LossyGround "False" 
     .GroundEpsilon "1" 
     .GroundKappa "0" 
     .EnablePhaseCenterCalculation "False" 
     .SetPhaseCenterAngularLimit "3.000000e+01" 
     .SetPhaseCenterComponent "boresight" 
     .SetPhaseCenterPlane "both" 
     .ShowPhaseCenter "True" 
     .ClearCuts 
     .AddCut "lateral", "0", "1"  
     .AddCut "lateral", "90", "1"  
     .AddCut "polar", "90", "1"  

     .StoreSettings
End With

