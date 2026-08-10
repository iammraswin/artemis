'# MWS Version: Version 2024.1 - Oct 16 2023 - ACIS 33.0.1 -

'# length = mm
'# frequency = GHz
'# time = us
'# frequency range: fmin = 0 fmax = 2
'# created = '[VERSION]2019.0|28.0.2|20180920[/VERSION]


'@ use template: Antenna - Planar_8.cfg

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
'set the units
With Units
    .Geometry "mm"
    .Frequency "GHz"
    .Voltage "V"
    .Resistance "Ohm"
    .Inductance "H"
    .TemperatureUnit  "Kelvin"
    .Time "us"
    .Current "A"
    .Conductance "Siemens"
    .Capacitance "F"
End With
'----------------------------------------------------------------------------
'set the frequency range
Solver.FrequencyRange "0", "2"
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
sDefineAt = "1;2"
Dim sDefineAtName As String
sDefineAtName = "1;2"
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

'@ switch bounding box

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Plot.DrawBox "False"

'@ define material: Copper (annealed)

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Material
     .Reset
     .Name "Copper (annealed)"
     .Folder ""
.FrqType "static"
.Type "Normal"
.SetMaterialUnit "Hz", "mm"
.Epsilon "1"
.Mu "1.0"
.Kappa "5.8e+007"
.TanD "0.0"
.TanDFreq "0.0"
.TanDGiven "False"
.TanDModel "ConstTanD"
.KappaM "0"
.TanDM "0.0"
.TanDMFreq "0.0"
.TanDMGiven "False"
.TanDMModel "ConstTanD"
.DispModelEps "None"
.DispModelMu "None"
.DispersiveFittingSchemeEps "Nth Order"
.DispersiveFittingSchemeMu "Nth Order"
.UseGeneralDispersionEps "False"
.UseGeneralDispersionMu "False"
.FrqType "all"
.Type "Lossy metal"
.SetMaterialUnit "GHz", "mm"
.Mu "1.0"
.Kappa "5.8e+007"
.Rho "8930.0"
.ThermalType "Normal"
.ThermalConductivity "401.0"
.HeatCapacity "0.39"
.MetabolicRate "0"
.BloodFlow "0"
.VoxelConvection "0"
.MechanicsType "Isotropic"
.YoungsModulus "120"
.PoissonsRatio "0.33"
.ThermalExpansionRate "17"
.Colour "1", "1", "0"
.Wireframe "False"
.Reflection "False"
.Allowoutline "True"
.Transparentoutline "False"
.Transparency "0"
.Create
End With

'@ new component: component1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Component.New "component1"

'@ define brick: component1:ground

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "ground" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "-wg/2", "wg/2" 
     .Yrange "-lg/2", "lg/2" 
     .Zrange "0", "hg" 
     .Create
End With

'@ define material: FR-4 (lossy)

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Material
     .Reset
     .Name "FR-4 (lossy)"
     .Folder ""
.FrqType "all"
.Type "Normal"
.SetMaterialUnit "GHz", "mm"
.Epsilon "4.3"
.Mu "1.0"
.Kappa "0.0"
.TanD "0.025"
.TanDFreq "10.0"
.TanDGiven "True"
.TanDModel "ConstTanD"
.KappaM "0.0"
.TanDM "0.0"
.TanDMFreq "0.0"
.TanDMGiven "False"
.TanDMModel "ConstKappa"
.DispModelEps "None"
.DispModelMu "None"
.DispersiveFittingSchemeEps "General 1st"
.DispersiveFittingSchemeMu "General 1st"
.UseGeneralDispersionEps "False"
.UseGeneralDispersionMu "False"
.Rho "0.0"
.ThermalType "Normal"
.ThermalConductivity "0.3"
.SetActiveMaterial "all"
.Colour "0.94", "0.82", "0.76"
.Wireframe "False"
.Transparency "0"
.Create
End With

'@ define brick: component1:substrate

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "substrate" 
     .Component "component1" 
     .Material "FR-4 (lossy)" 
     .Xrange "-ws/2", "ws/2" 
     .Yrange "-ls/2", "ls/2" 
     .Zrange "hg", "hg+hs" 
     .Create
End With

'@ define brick: component1:PATCH

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "PATCH" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "-wp/2", "wp/2" 
     .Yrange "-lp/2", "lp/2" 
     .Zrange "hs+hg", "hs+hg+hp" 
     .Create
End With

'@ define brick: component1:feed

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "feed" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "-wff/2", "wff/2" 
     .Yrange "-lp/2+30", "-lp/2+30-x" 
     .Zrange "hs+hg", "hs+hg+hp" 
     .Create
End With

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:feed", "2"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:feed", "1"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "0"
    .SetOrientation "Smart Mode"
    .SetDistance "6.705154"
    .SetViewVector "-0.000000", "-0.000040", "-1.000000"
    .SetConnectedElement1 "component1:feed"
    .SetConnectedElement2 "component1:feed"
    .Create
End With
Pick.ClearAllPicks

'@ pick edge

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEdgeFromId "component1:feed", "1", "1"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "1"
    .SetOrientation "Smart Mode"
    .SetDistance "5.245939"
    .SetViewVector "0.000000", "-0.000026", "-1.000000"
    .SetConnectedElement1 "component1:feed"
    .SetConnectedElement2 "component1:feed"
    .Create
End With
Pick.ClearAllPicks

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:feed", "2"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:feed", "1"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "2"
    .SetOrientation "Smart Mode"
    .SetDistance "3.571950"
    .SetViewVector "0.000000", "-0.000032", "-1.000000"
    .SetConnectedElement1 "component1:feed"
    .SetConnectedElement2 "component1:feed"
    .Create
End With
Pick.ClearAllPicks

'@ define brick: component1:cut

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "cut" 
     .Component "component1" 
     .Material "PEC" 
     .Xrange "-wc-wf/2", "-wf/2" 
     .Yrange "-lp/2", "-lp/2+30" 
     .Zrange "hs+hg", "hs+hg+hp" 
     .Create
End With

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:cut", "4"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:cut", "1"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "3"
    .SetOrientation "Smart Mode"
    .SetDistance "2.735841"
    .SetViewVector "-0.062732", "-0.173016", "-0.982919"
    .SetConnectedElement1 "component1:cut"
    .SetConnectedElement2 "component1:cut"
    .Create
End With
Pick.ClearAllPicks

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:cut", "4"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:cut", "1"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "4"
    .SetOrientation "Smart Mode"
    .SetDistance "2.372861"
    .SetViewVector "-0.041732", "0.312653", "-0.948950"
    .SetConnectedElement1 "component1:cut"
    .SetConnectedElement2 "component1:cut"
    .Create
End With
Pick.ClearAllPicks

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:cut", "4"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:cut", "1"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "5"
    .SetOrientation "Smart Mode"
    .SetDistance "0.647055"
    .SetViewVector "-0.041732", "0.312653", "-0.948950"
    .SetConnectedElement1 "component1:cut"
    .SetConnectedElement2 "component1:cut"
    .Create
End With
Pick.ClearAllPicks

'@ transform: mirror component1:cut

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:cut" 
     .Origin "Free" 
     .Center "0", "0", "0" 
     .PlaneNormal "1", "0", "0" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Mirror" 
End With

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:cut", "4"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:cut", "1"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "6"
    .SetOrientation "Smart Mode"
    .SetDistance "2.581376"
    .SetViewVector "0.000000", "-0.000021", "-1.000000"
    .SetConnectedElement1 "component1:cut"
    .SetConnectedElement2 "component1:cut"
    .Create
End With
Pick.ClearAllPicks

'@ boolean subtract shapes: component1:PATCH, component1:cut

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Subtract "component1:PATCH", "component1:cut"

'@ delete dimension 3

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .RemoveDimension "3"
End With

'@ delete dimension 4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .RemoveDimension "4"
End With

'@ delete dimension 5

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .RemoveDimension "5"
End With

'@ delete dimension 6

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .RemoveDimension "6"
End With

'@ boolean subtract shapes: component1:PATCH, component1:cut_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Subtract "component1:PATCH", "component1:cut_1"

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feed", "3"

'@ define port:1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
' Port constructed by macro Solver -> Ports -> Calculate port extension coefficient
With Port
  .Reset
  .PortNumber "1"
  .NumberOfModes "1"
  .AdjustPolarization False
  .PolarizationAngle "0.0"
  .ReferencePlaneDistance "0"
  .TextSize "50"
  .Coordinates "Picks"
  .Orientation "Positive"
  .PortOnBound "True"
  .ClipPickedPortToBound "False"
  .XrangeAdd "1.6*7.07", "1.6*7.07"
  .YrangeAdd "0", "0"
  .ZrangeAdd "1.6", "1.6*7.07"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ define time domain solver parameters

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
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

'@ delete monitor: farfield (f=1)

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Monitor 
     .Delete "farfield (f=1)" 
End With

'@ define farfield monitor: farfield (broadband)

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Monitor 
     .Reset 
     .Name "farfield (broadband)" 
     .Domain "Time" 
     .Accuracy "1e-3" 
     .Samples "21" 
     .FieldType "Farfield" 
     .TransientFarfield "False" 
     .ExportFarfieldSource "False" 
     .Create 
End With

'@ define frequency range

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solver.FrequencyRange "0", "3"

'@ pick edge

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEdgeFromId "component1:feed", "4", "4"

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feed", "3"

'@ define port:1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
' Port constructed by macro Solver -> Ports -> Calculate port extension coefficient
With Port
  .Reset
  .PortNumber "1"
  .NumberOfModes "1"
  .AdjustPolarization False
  .PolarizationAngle "0.0"
  .ReferencePlaneDistance "0"
  .TextSize "50"
  .Coordinates "Picks"
  .Orientation "Positive"
  .PortOnBound "True"
  .ClipPickedPortToBound "False"
  .XrangeAdd "1.6*7.07", "1.6*7.07"
  .YrangeAdd "0", "0"
  .ZrangeAdd "1.6", "1.6*7.07"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ define frequency range

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solver.FrequencyRange "0", "2"

'@ transform: translate component1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1" 
     .Vector "270", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ pick edge

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEdgeFromId "component1:substrate", "1", "1"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "7"
    .SetOrientation "Smart Mode"
    .SetDistance "85.063560"
    .SetViewVector "0.000000", "-0.000039", "-1.000000"
    .SetConnectedElement1 "component1:substrate"
    .SetConnectedElement2 "component1:substrate"
    .Create
End With
Pick.ClearAllPicks

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:substrate", "2"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:substrate_1", "3"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "8"
    .SetOrientation "Smart Mode"
    .SetDistance "-21.159618"
    .SetViewVector "0.000000", "-0.000052", "-1.000000"
    .SetConnectedElement1 "component1:substrate"
    .SetConnectedElement2 "component1:substrate_1"
    .Create
End With
Pick.ClearAllPicks

'@ clear picks

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.ClearAllPicks

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ pick edge

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEdgeFromId "component1:ground_1", "3", "3"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "9"
    .SetOrientation "Smart Mode"
    .SetDistance "-4.887259"
    .SetViewVector "0.000000", "-0.000011", "-1.000000"
    .SetConnectedElement1 "component1:ground_1"
    .SetConnectedElement2 "component1:ground_1"
    .Create
End With
Pick.ClearAllPicks

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:ground_1", "4"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:ground", "1"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "10"
    .SetOrientation "Smart Mode"
    .SetDistance "-15.971339"
    .SetViewVector "0.000000", "-0.000034", "-1.000000"
    .SetConnectedElement1 "component1:ground_1"
    .SetConnectedElement2 "component1:ground"
    .Create
End With
Pick.ClearAllPicks

'@ boolean add shapes: component1:ground, component1:ground_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:ground", "component1:ground_1"

'@ boolean add shapes: component1:substrate, component1:substrate_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:substrate", "component1:substrate_1"

'@ boolean add shapes: component1:PATCH, component1:feed

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:PATCH", "component1:feed"

'@ boolean add shapes: component1:PATCH_1, component1:feed_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:PATCH_1", "component1:feed_1"

'@ define brick: component1:connector

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "connector" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "-wff/2", "wff/2" 
     .Yrange "-101.5", "-92" 
     .Zrange "hg+hs", "hg+hs+hp" 
     .Create
End With

'@ clear picks

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.ClearAllPicks

'@ define curve rectangle: curve1:rectangle1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Rectangle
     .Reset 
     .Name "rectangle1" 
     .Curve "curve1" 
     .Xrange "8.5", "12.5" 
     .Yrange "-98.5", "-96.5" 
     .Create
End With

'@ delete curve item: curve1:rectangle1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Curve.DeleteCurveItem "curve1", "rectangle1"

'@ pick edge

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEdgeFromId "component1:connector", "9", "4"

'@ blend edges of: component1:connector

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.BlendEdge "5"

'@ transform: translate component1:connector

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:connector" 
     .Vector "0", "-0.5", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ transform: mirror component1:connector

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:connector" 
     .Origin "Free" 
     .Center "0", "0", "0" 
     .PlaneNormal "1", "0", "0" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Mirror" 
End With

'@ transform: translate component1:connector_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:connector_1" 
     .Vector "270", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ define brick: component1:solid1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "solid1" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "wff/2", "wff/2+TL3" 
     .Yrange "-101.5", "-92" 
     .Zrange "hs+hg", "hs+hg+hp" 
     .Create
End With

'@ transform: translate component1:solid1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1" 
     .Vector "0", "-0.5", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1" 
     .Vector "187.5", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:solid1", "2"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:solid1_1", "3"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "11"
    .SetOrientation "Smart Mode"
    .SetDistance "7.129510"
    .SetViewVector "0.000000", "-0.000028", "-1.000000"
    .SetConnectedElement1 "component1:solid1"
    .SetConnectedElement2 "component1:solid1_1"
    .Create
End With
Pick.ClearAllPicks

'@ define cylinder: component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Cylinder 
     .Reset 
     .Name "solid2" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .OuterRadius "32.5" 
     .InnerRadius "25" 
     .Axis "z" 
     .Zrange "0", "0" 
     .Xcenter "wff/2+TL3" 
     .Ycenter "0" 
     .Segments "0" 
     .Create 
End With

'@ define brick: component1:solid3

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "-52", "66" 
     .Yrange "-36", "-0" 
     .Zrange "0", "959.896229" 
     .Create
End With

'@ boolean subtract shapes: component1:solid2, component1:solid3

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Subtract "component1:solid2", "component1:solid3"

'@ delete shape: component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:solid2"

'@ define cylinder: component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Cylinder 
     .Reset 
     .Name "solid2" 
     .Component "component1" 
     .Material "FR-4 (lossy)" 
     .OuterRadius "34.5" 
     .InnerRadius "25" 
     .Axis "z" 
     .Zrange "hg+hs", "hg+hs+hp" 
     .Xcenter "90" 
     .Ycenter "-110.5" 
     .Segments "0" 
     .Create 
End With

'@ define brick: component1:solid3

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "FR-4 (lossy)" 
     .Xrange "-10", "220" 
     .Yrange "-180", "-120" 
     .Zrange "hs+hg", "hs+hg+hp" 
     .Create
End With

'@ boolean subtract shapes: component1:solid2, component1:solid3

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Subtract "component1:solid2", "component1:solid3"

'@ transform: rotate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Origin "CommonCenter" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "-90" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Rotate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "-12", "hg+hs+hp" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "5", "-11.25", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "1", "-1", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ change material: component1:solid2 to: Copper (annealed)

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:solid2", "Copper (annealed)"

'@ paste structure data: 1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With SAT 
     .Reset 
     .FileName "*1.cby" 
     .SubProjectScaleFactor "0.001" 
     .ImportToActiveCoordinateSystem "True" 
     .ScaleToUnit "True" 
     .Curves "False" 
     .Read 
End With 
With MeshSettings
     With .ItemMeshSettings ("solid$component1:solid2_1")
          .SetMeshType "All" 
          .Set "Transform", "0", "1", "0", "-1", "0", "0", "0", "0", "1" 
     End With
End With

'@ transform: rotate component1:solid2_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2_1" 
     .Origin "CommonCenter" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "180" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Rotate" 
End With

'@ transform: translate component1:solid2_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2_1" 
     .Vector "78", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ paste structure data: 2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With SAT 
     .Reset 
     .FileName "*2.cby" 
     .SubProjectScaleFactor "0.001" 
     .ImportToActiveCoordinateSystem "True" 
     .ScaleToUnit "True" 
     .Curves "False" 
     .Read 
End With 
With MeshSettings
     With .ItemMeshSettings ("solid$component1:solid2_1_1")
          .SetMeshType "All" 
          .Set "Transform", "0", "1", "0", "-1", "0", "0", "0", "0", "1" 
     End With
End With

'@ transform: translate component1:solid2_1_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2_1_1" 
     .Vector "-112.5", "-59.5", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ paste structure data: 3

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With SAT 
     .Reset 
     .FileName "*3.cby" 
     .SubProjectScaleFactor "0.001" 
     .ImportToActiveCoordinateSystem "True" 
     .ScaleToUnit "True" 
     .Curves "False" 
     .Read 
End With 
With MeshSettings
     With .ItemMeshSettings ("solid$component1:solid2_2")
          .SetMeshType "All" 
          .Set "Transform", "0", "1", "0", "-1", "0", "0", "0", "0", "1" 
     End With
End With

'@ transform: translate component1:solid2_2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2_2" 
     .Vector "112.5", "-59.5", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ define brick: component1:solid3

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "solid3" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "78.75", "191.25" 
     .Yrange "-221", "-211.5" 
     .Zrange "hg+hs", "hg+hs+hp" 
     .Create
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "-17.5", "17.3", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ define brick: component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "41", "80" 
     .Yrange "-169.5", "-91.5" 
     .Zrange "0", "206" 
     .Create
End With

'@ boolean subtract shapes: component1:solid2, component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Subtract "component1:solid2", "component1:solid4"

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "-2", "-0.2", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ boolean add shapes: component1:solid1, component1:solid1_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:solid1", "component1:solid1_1"

'@ delete dimension 11

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .RemoveDimension "11"
End With

'@ boolean add shapes: component1:solid2, component1:solid2_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:solid2", "component1:solid2_1"

'@ delete shape: component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:solid2"

'@ define cylinder: component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Cylinder 
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .OuterRadius "34.5" 
     .InnerRadius "25" 
     .Axis "z" 
     .Zrange "hg+hs", "hg+hs+hp" 
     .Xcenter "0" 
     .Ycenter "0" 
     .Segments "0" 
     .Create 
End With

'@ transform: translate component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4" 
     .Vector "78.8", "-127.4", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ define brick: component1:solid5

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "solid5" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "33", "74.4" 
     .Yrange "-216", "-88.2" 
     .Zrange "hs+hg", "hs+hg+hp" 
     .Create
End With

'@ transform: translate component1:solid5

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid5" 
     .Vector "3", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ boolean subtract shapes: component1:solid4, component1:solid5

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Subtract "component1:solid4", "component1:solid5"

'@ transform: translate component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4" 
     .Vector "1", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4" 
     .Vector "1.2", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4" 
     .Vector "-0.8", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4" 
     .Vector "0", "0.2", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ delete shape: component1:solid2_1_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:solid2_1_1"

'@ delete shape: component1:solid2_2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:solid2_2"

'@ delete shape: component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:solid4"

'@ define cylinder: component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Cylinder 
     .Reset 
     .Name "solid4" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .OuterRadius "34.5" 
     .InnerRadius "25" 
     .Axis "z" 
     .Zrange "hs+hg", "hs+hg+hp" 
     .Xcenter "-10" 
     .Ycenter "-120" 
     .Segments "0" 
     .Create 
End With

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:solid3", "4"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:solid3", "7"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "12"
    .SetOrientation "Smart Mode"
    .SetDistance "0.075875"
    .SetViewVector "-0.087025", "0.994912", "-0.050770"
    .SetConnectedElement1 "component1:solid3"
    .SetConnectedElement2 "component1:solid3"
    .Create
End With
Pick.ClearAllPicks

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:solid3", "4"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:solid3", "7"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "13"
    .SetOrientation "Smart Mode"
    .SetDistance "0.046521"
    .SetViewVector "-0.087025", "0.994912", "-0.050770"
    .SetConnectedElement1 "component1:solid3"
    .SetConnectedElement2 "component1:solid3"
    .Create
End With
Pick.ClearAllPicks

'@ pick edge

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEdgeFromId "component1:solid3", "3", "3"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "14"
    .SetOrientation "Smart Mode"
    .SetDistance "-0.085862"
    .SetViewVector "0.965936", "0.229740", "-0.119113"
    .SetConnectedElement1 "component1:solid3"
    .SetConnectedElement2 "component1:solid3"
    .Create
End With
Pick.ClearAllPicks

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:solid3", "4"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:solid3", "7"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "15"
    .SetOrientation "Smart Mode"
    .SetDistance "0.241974"
    .SetViewVector "0.965936", "0.229740", "-0.119113"
    .SetConnectedElement1 "component1:solid3"
    .SetConnectedElement2 "component1:solid3"
    .Create
End With
Pick.ClearAllPicks

'@ define brick: component1:solid5

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "solid5" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "-47", "-10" 
     .Yrange "-163", "-78" 
     .Zrange "hs+hg", "hs+hg+hp" 
     .Create
End With

'@ boolean subtract shapes: component1:solid4, component1:solid5

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Subtract "component1:solid4", "component1:solid5"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:solid4", "6"

'@ pick end point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEndpointFromId "component1:solid4", "5"

'@ define distance dimension

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Dimension
    .Reset
    .CreationType "picks"
    .SetType "Distance"
    .SetID "16"
    .SetOrientation "Smart Mode"
    .SetDistance "0.162493"
    .SetViewVector "0.064114", "0.997569", "-0.027290"
    .SetConnectedElement1 "component1:solid4"
    .SetConnectedElement2 "component1:solid4"
    .Create
End With
Pick.ClearAllPicks

'@ transform: translate component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4" 
     .Vector "88.75", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4" 
     .Vector "0", "-7", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ transform: rotate component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4" 
     .Origin "CommonCenter" 
     .Center "0", "0", "0" 
     .Angle "0", "0", "180" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Rotate" 
End With

'@ transform: translate component1:solid4_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4_1" 
     .Vector "78", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid4_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4_1" 
     .Vector "-112.5", "-59.5", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid4" 
     .Vector "112.5", "-59.5", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid3

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Vector "0", "0.05", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid3

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid3" 
     .Vector "0", "-0.05", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ boolean add shapes: component1:solid4_2, component1:solid3

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:solid4_2", "component1:solid3"

'@ boolean add shapes: component1:solid4_1_1, component1:solid4_2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:solid4_1_1", "component1:solid4_2"

'@ boolean add shapes: component1:solid4_1_1, component1:solid4_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:solid4_1_1", "component1:solid4_1"

'@ boolean add shapes: component1:solid4_1_1, component1:solid4

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:solid4_1_1", "component1:solid4"

'@ boolean add shapes: component1:connector, component1:PATCH

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:connector", "component1:PATCH"

'@ boolean add shapes: component1:connector_1, component1:PATCH_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:connector_1", "component1:PATCH_1"

'@ boolean add shapes: component1:solid4_1_1, component1:solid1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:solid4_1_1", "component1:solid1"

'@ boolean add shapes: component1:connector, component1:solid4_1_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:connector", "component1:solid4_1_1"

'@ boolean add shapes: component1:connector_1, component1:connector

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Add "component1:connector_1", "component1:connector"

'@ define brick: component1:solid1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "solid1" 
     .Component "component1" 
     .Material "Copper (annealed)" 
     .Xrange "-58.175", "-58.175+z" 
     .Yrange "-221", "-231" 
     .Zrange "hg+hs", "hg+hs+hp" 
     .Create
End With

'@ transform: translate component1:solid1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid1" 
     .Vector "191.6", "0", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "False" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Transform "Shape", "Translate" 
End With

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:solid1", "3"

'@ define port:1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
' Port constructed by macro Solver -> Ports -> Calculate port extension coefficient
With Port
  .Reset
  .PortNumber "1"
  .NumberOfModes "1"
  .AdjustPolarization False
  .PolarizationAngle "0.0"
  .ReferencePlaneDistance "0"
  .TextSize "50"
  .Coordinates "Picks"
  .Orientation "Positive"
  .PortOnBound "True"
  .ClipPickedPortToBound "False"
  .XrangeAdd "1.6*7.07", "1.6*7.07"
  .YrangeAdd "0", "0"
  .ZrangeAdd "1.6", "1.6*7.07"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ define material: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Material 
     .Reset 
     .Name "graphene"
     .Folder ""
     .Rho "0.0"
     .ThermalType "Normal"
     .ThermalConductivity "0"
     .HeatCapacity "0"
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
     .MaterialUnit "Time", "us"
     .MaterialUnit "Temperature", "Kelvin"
     .Epsilon "2.5"
     .Mu "1"
     .Sigma "0"
     .TanD "0.0"
     .TanDFreq "0.0"
     .TanDGiven "False"
     .TanDModel "ConstTanD"
     .EnableUserConstTanDModelOrderEps "False"
     .ConstTanDModelOrderEps "1"
     .SetElParametricConductivity "False"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
     .SigmaM "0"
     .TanDM "0.0"
     .TanDMFreq "0.0"
     .TanDMGiven "False"
     .TanDMModel "ConstTanD"
     .EnableUserConstTanDModelOrderMu "False"
     .ConstTanDModelOrderMu "1"
     .SetMagParametricConductivity "False"
     .DispModelEps  "None"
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
     .Colour "0", "0", "0" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ define brick: component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "solid2" 
     .Component "component1" 
     .Material "graphene" 
     .Xrange "133.425", "136.425" 
     .Yrange "-231", "-229.599" 
     .Zrange "hs+hg+hp", "hs+hg+hp+hgraph" 
     .Create
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "1", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "2", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "3", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "4", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "5", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "6", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "7", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "08", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ transform: translate component1:solid2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:solid2" 
     .Vector "0", "9", "0" 
     .UsePickedPoints "False" 
     .InvertPickedPoints "False" 
     .MultipleObjects "True" 
     .GroupObjects "False" 
     .Repetitions "1" 
     .MultipleSelection "False" 
     .Destination "" 
     .Material "" 
     .Transform "Shape", "Translate" 
End With

'@ delete shape: component1:solid2_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:solid2_1"

'@ delete shape: component1:solid2_3

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:solid2_3"

'@ delete shape: component1:solid2_5

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:solid2_5"

'@ delete shape: component1:solid2_7

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:solid2_7"

'@ delete shape: component1:solid2_9

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:solid2_9"

'@ delete shapes

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:solid2" 
Solid.Delete "component1:solid2_2" 
Solid.Delete "component1:solid2_4" 
Solid.Delete "component1:solid2_6" 
Solid.Delete "component1:solid2_8" 


