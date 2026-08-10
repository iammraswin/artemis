'# MWS Version: Version 2019.0 - Sep 20 2018 - ACIS 28.0.2 -

'# length = mm
'# frequency = GHz
'# time = us
'# frequency range: fmin = 2 fmax = 7
'# created = '[VERSION]2019.0|28.0.2|20180920[/VERSION]


'@ use template: Antenna - Planar_2.cfg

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
Solver.FrequencyRange "2", "5"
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
sDefineAt = "2;3.5;5"
Dim sDefineAtName As String
sDefineAtName = "2;3.5;5"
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

'@ define material: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Material 
     .Reset 
     .Name "textile_conductor"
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
     .Type "Lossy metal"
     .MaterialUnit "Frequency", "GHz"
     .MaterialUnit "Geometry", "mm"
     .MaterialUnit "Time", "us"
     .MaterialUnit "Temperature", "Kelvin"
     .Mu "1"
     .Sigma "1e5 "
     .LossyMetalSIRoughness "0.0"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
     .NLAnisotropy "False"
     .NLAStackingFactor "1"
     .NLADirectionX "1"
     .NLADirectionY "0"
     .NLADirectionZ "0"
     .Colour "0", "1", "1" 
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

'@ define brick: component1:substrate

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "substrate" 
     .Component "component1" 
     .Material "textile_conductor" 
     .Xrange "-Lg/2", "Lg/2" 
     .Yrange "-wg/2", "wg/2" 
     .Zrange "0", "hg" 
     .Create
End With

'@ define material: PF4 foam

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Material 
     .Reset 
     .Name "PF4 foam"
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
     .Epsilon "1.06"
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
     .Colour "0", "1", "1" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ define brick: component1:substratee

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "substratee" 
     .Component "component1" 
     .Material "PF4 foam" 
     .Xrange "-Ls/2", "Ls/2" 
     .Yrange "-ws/2", "ws/2" 
     .Zrange "hg", "hg+hs/2" 
     .Create
End With

'@ rename block: component1:substrate to: component1:ground

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Rename "component1:substrate", "ground"

'@ change material and color: component1:ground to: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.SetUseIndividualColor "component1:ground", 1
Solid.ChangeIndividualColor "component1:ground", "255", "255", "128"

'@ define brick: component1:patch1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "patch1" 
     .Component "component1" 
     .Material "textile_conductor" 
     .Xrange "-Lp/2", "Lp/2" 
     .Yrange "-wp/2", "wp/2" 
     .Zrange "hg+hs+hp", "hg+hs+hp+hp" 
     .Create
End With

'@ change material and color: component1:ground to: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.SetUseIndividualColor "component1:ground", 1
Solid.ChangeIndividualColor "component1:ground", "0", "255", "255"

'@ change material and color: component1:patch1 to: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.SetUseIndividualColor "component1:patch1", 1
Solid.ChangeIndividualColor "component1:patch1", "255", "255", "128"

'@ change material and color: component1:ground to: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.SetUseIndividualColor "component1:ground", 1
Solid.ChangeIndividualColor "component1:ground", "255", "255", "128"

'@ define brick: component1:patch2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "patch2" 
     .Component "component1" 
     .Material "textile_conductor" 
     .Xrange "Lp/2+0.5", "Lp/2+0.5+6" 
     .Yrange "-wp/2", "wp/2" 
     .Zrange "hs+hg+hp", "hs+hg+hp+hp" 
     .Create
End With

'@ change material and color: component1:patch2 to: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.SetUseIndividualColor "component1:patch2", 1
Solid.ChangeIndividualColor "component1:patch2", "255", "255", "128"

'@ define cylinder: component1:solid1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Cylinder 
     .Reset 
     .Name "solid1" 
     .Component "component1" 
     .Material "textile_conductor" 
     .OuterRadius "x" 
     .InnerRadius "0" 
     .Axis "z" 
     .Zrange "0", "hs+hg+hp" 
     .Xcenter "Lp/2+4" 
     .Ycenter "0" 
     .Segments "0" 
     .Create 
End With

'@ rename block: component1:solid1 to: component1:connecting wall

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Rename "component1:solid1", "connecting wall"

'@ delete shape: component1:connecting wall

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:connecting wall"

'@ define brick: component1:connecting wall

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "connecting wall" 
     .Component "component1" 
     .Material "textile_conductor" 
     .Xrange "Lp/2+0.5+6-0.6", "Lp/2+0.1+6" 
     .Yrange "-wp/2", "wp/2" 
     .Zrange "0", "hs+hg+hp+hp" 
     .Create
End With

'@ change material and color: component1:connecting wall to: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.SetUseIndividualColor "component1:connecting wall", 1
Solid.ChangeIndividualColor "component1:connecting wall", "255", "255", "128"

'@ pick edge

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEdgeFromId "component1:patch2", "3", "3"

'@ pick edge

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickEdgeFromId "component1:patch1", "5", "5"

'@ define lumped face element: Folder1:varactor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With LumpedFaceElement
     .Reset 
     .SetName "varactor" 
     .Folder "Folder1" 
     .SetType "RLCSerial" 
     .SetR  "0" 
     .SetL  "0" 
     .SetC  "Cv" 
     .SetGs "0" 
     .SetI0 "1e-14" 
     .SetT  "300" 
     .SetP1 "True", "12.5", "0", "3.31" 
     .SetP2 "True", "12", "0", "3.3" 
     .SetInvert "False" 
     .SetMonitor "True" 
     .UseProjection "False" 
     .ReverseProjection "False" 
     .CircuitFileName "" 
     .CircuitId "1" 
     .UseCopyOnly "True" 
     .UseRelativePath "False" 
     .Create
End With

'@ define brick: component1:feedline

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "feedline" 
     .Component "component1" 
     .Material "textile_conductor" 
     .Xrange "-Ls/2", "-Ls/2+17" 
     .Yrange "-3.75", "3.75" 
     .Zrange "hg+hs/2", "hg+hs/2+hp" 
     .Create
End With

'@ change material and color: component1:feedline to: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.SetUseIndividualColor "component1:feedline", 1
Solid.ChangeIndividualColor "component1:feedline", "255", "255", "128"

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feedline", "4"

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
  .XrangeAdd "0", "0"
  .YrangeAdd "3.2*9.45", "3.2*9.45"
  .ZrangeAdd "3.2", "3.2*9.45"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feedline", "4"

'@ define brick: component1:substrate 2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "substrate 2" 
     .Component "component1" 
     .Material "textile_conductor" 
     .Xrange "-Ls/2", "Ls/2" 
     .Yrange "-ws/2", "ws/2" 
     .Zrange "hg+hs/2+hp", "hp+hg+hs/2+hs/2" 
     .Create
End With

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
  .XrangeAdd "0", "0"
  .YrangeAdd "1.6*10.86", "1.6*10.86"
  .ZrangeAdd "1.6", "1.6*10.86"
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

'@ delete lumped element: Folder1:varactor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
LumpedElement.Delete "Folder1:varactor"

'@ pick mid point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickMidpointFromId "component1:connecting wall", "1"

'@ pick mid point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickMidpointFromId "component1:patch1", "1"

'@ define lumped element: Folder1:varactor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With LumpedElement
     .Reset 
     .SetName "varactor" 
     .Folder "Folder1" 
     .SetType "RLCSerial" 
     .SetR  "0" 
     .SetL  "0" 
     .SetC  "1.3e-12" 
     .SetGs "0" 
     .SetI0 "1e-14" 
     .SetT  "300" 
     .SetP1 "True", "12.6", "0", "3.31" 
     .SetP2 "True", "12", "0", "3.31" 
     .SetInvert "False" 
     .SetMonitor "True" 
     .SetRadius "0.0" 
     .Wire "" 
     .Position "end1" 
     .CircuitFileName "" 
     .CircuitId "1" 
     .UseCopyOnly "True" 
     .UseRelativePath "False" 
     .Create
End With

'@ delete lumped element: Folder1:varactor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
LumpedElement.Delete "Folder1:varactor"

'@ pick mid point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickMidpointFromId "component1:connecting wall", "1"

'@ pick mid point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickMidpointFromId "component1:patch1", "1"

'@ define lumped element: Folder1:varactor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With LumpedElement
     .Reset 
     .SetName "varactor" 
     .Folder "Folder1" 
     .SetType "RLCSerial" 
     .SetR  "0" 
     .SetL  "0" 
     .SetC  "Cv" 
     .SetGs "0" 
     .SetI0 "1e-14" 
     .SetT  "300" 
     .SetP1 "True", "12.6", "0", "3.31" 
     .SetP2 "True", "12", "0", "3.31" 
     .SetInvert "False" 
     .SetMonitor "True" 
     .SetRadius "0.0" 
     .Wire "" 
     .Position "end1" 
     .CircuitFileName "" 
     .CircuitId "1" 
     .UseCopyOnly "True" 
     .UseRelativePath "False" 
     .Create
End With

'@ change material: component1:substrate 2 to: PF4 foam

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:substrate 2", "PF4 foam"

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ delete lumped element: Folder1:varactor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
LumpedElement.Delete "Folder1:varactor"

'@ pick mid point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickMidpointFromId "component1:patch2", "3"

'@ pick mid point

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickMidpointFromId "component1:patch1", "1"

'@ define lumped element: Folder1:varactor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With LumpedElement
     .Reset 
     .SetName "varactor" 
     .Folder "Folder1" 
     .SetType "RLCSerial" 
     .SetR  "0" 
     .SetL  "0" 
     .SetC  "Cv" 
     .SetGs "0" 
     .SetI0 "1e-14" 
     .SetT  "300" 
     .SetP1 "True", "12.5", "0", "3.37" 
     .SetP2 "True", "12", "0", "3.37" 
     .SetInvert "False" 
     .SetMonitor "True" 
     .SetRadius "0.0" 
     .Wire "" 
     .Position "end1" 
     .CircuitFileName "" 
     .CircuitId "1" 
     .UseCopyOnly "True" 
     .UseRelativePath "False" 
     .Create
End With

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feedline", "4"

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
  .XrangeAdd "0", "0"
  .YrangeAdd "1.6175*1.06", "1.6175*1.06"
  .ZrangeAdd "1.6", "1.6"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feedline", "4"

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
  .XrangeAdd "0", "0"
  .YrangeAdd "1.6175*1.13", "1.6175*1.13"
  .ZrangeAdd "1.6", "1.6"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feedline", "4"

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
  .XrangeAdd "0", "0"
  .YrangeAdd "1.6175*1.06", "1.6175*1.06"
  .ZrangeAdd "1.6", "1.6"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ define frequency range

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solver.FrequencyRange "2", "7"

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
     .Colour "0.501961", "0.501961", "0.501961" 
     .Wireframe "False" 
     .Reflection "False" 
     .Allowoutline "True" 
     .Transparentoutline "False" 
     .Transparency "0" 
     .Create
End With

'@ change material and color: component1:substrate 2 to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:substrate 2", "graphene" 
Solid.SetUseIndividualColor "component1:substrate 2", 1
Solid.ChangeIndividualColor "component1:substrate 2", "128", "128", "128"

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feedline", "4"

'@ change material and color: component1:substrate 2 to: PF4 foam

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:substrate 2", "PF4 foam" 
Solid.SetUseIndividualColor "component1:substrate 2", 1
Solid.ChangeIndividualColor "component1:substrate 2", "0", "255", "255"

'@ change material and color: component1:substrate 2 to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:substrate 2", "graphene" 
Solid.SetUseIndividualColor "component1:substrate 2", 1
Solid.ChangeIndividualColor "component1:substrate 2", "128", "128", "128"

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ change material and color: component1:substratee to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:substratee", "graphene" 
Solid.SetUseIndividualColor "component1:substratee", 1
Solid.ChangeIndividualColor "component1:substratee", "128", "128", "128"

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
  .XrangeAdd "0", "0"
  .YrangeAdd "1.6175*1.09", "1.6175*1.09"
  .ZrangeAdd "1.6", "1.6"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feedline", "4"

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
  .XrangeAdd "0", "0"
  .YrangeAdd "1.6175*1.29", "1.6175*1.29"
  .ZrangeAdd "1.6", "1.6"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ change material and color: component1:substrate 2 to: PF4 foam

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:substrate 2", "PF4 foam" 
Solid.SetUseIndividualColor "component1:substrate 2", 1
Solid.ChangeIndividualColor "component1:substrate 2", "0", "255", "255"

'@ change material and color: component1:substratee to: PF4 foam

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:substratee", "PF4 foam" 
Solid.SetUseIndividualColor "component1:substratee", 1
Solid.ChangeIndividualColor "component1:substratee", "0", "255", "255"

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ change material and color: component1:feedline to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:feedline", "graphene" 
Solid.SetUseIndividualColor "component1:feedline", 1
Solid.ChangeIndividualColor "component1:feedline", "128", "128", "128"

'@ clear picks

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.ClearAllPicks

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feedline", "4"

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
  .XrangeAdd "0", "0"
  .YrangeAdd "1.6175*1.06", "1.6175*1.06"
  .ZrangeAdd "1.6", "1.6"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ change material and color: component1:feedline to: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:feedline", "textile_conductor" 
Solid.SetUseIndividualColor "component1:feedline", 1
Solid.ChangeIndividualColor "component1:feedline", "255", "255", "128"

'@ define brick: component1:plates

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Brick
     .Reset 
     .Name "plates" 
     .Component "component1" 
     .Material "graphene" 
     .Xrange "-Ls/2+1", "-Ls/2+1+2" 
     .Yrange "-3.75", "3.75" 
     .Zrange "hs/2+hg+hp", "hg+hs/2+hp+hp" 
     .Create
End With

'@ transform: translate component1:plates

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:plates" 
     .Vector "3", "0", "0" 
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

'@ transform: translate component1:plates_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:plates_1" 
     .Vector "3", "0", "0" 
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

'@ transform: translate component1:plates_1_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:plates_1_1" 
     .Vector "3", "0", "0" 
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

'@ transform: translate component1:plates_1_1_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Transform 
     .Reset 
     .Name "component1:plates_1_1_1" 
     .Vector "3", "0", "0" 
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

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feedline", "4"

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
  .XrangeAdd "0", "0"
  .YrangeAdd "1.6175*1.06", "1.6175*1.06"
  .ZrangeAdd "1.6", "1.6"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ change material and color: component1:substratee to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:substratee", "graphene" 
Solid.SetUseIndividualColor "component1:substratee", 1
Solid.ChangeIndividualColor "component1:substratee", "128", "128", "128"

'@ change material and color: component1:substrate 2 to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:substrate 2", "graphene" 
Solid.SetUseIndividualColor "component1:substrate 2", 1
Solid.ChangeIndividualColor "component1:substrate 2", "128", "128", "128"

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feedline", "4"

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
  .XrangeAdd "0", "0"
  .YrangeAdd "1.6175*1.29", "1.6175*1.29"
  .ZrangeAdd "1.6", "1.6"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ delete port: port1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Port.Delete "1"

'@ change material and color: component1:substrate 2 to: PF4 foam

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:substrate 2", "PF4 foam" 
Solid.SetUseIndividualColor "component1:substrate 2", 1
Solid.ChangeIndividualColor "component1:substrate 2", "0", "255", "255"

'@ change material and color: component1:substratee to: PF4 foam

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:substratee", "PF4 foam" 
Solid.SetUseIndividualColor "component1:substratee", 1
Solid.ChangeIndividualColor "component1:substratee", "0", "255", "255"

'@ pick face

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Pick.PickFaceFromId "component1:feedline", "4"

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
  .XrangeAdd "0", "0"
  .YrangeAdd "1.6175*1.06", "1.6175*1.06"
  .ZrangeAdd "1.6", "1.6"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With

'@ change material: component1:ground to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:ground", "graphene"

'@ change material and color: component1:ground to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.SetUseIndividualColor "component1:ground", 1
Solid.ChangeIndividualColor "component1:ground", "128", "128", "128"

'@ delete monitor: farfield (f=2)

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Monitor 
     .Delete "farfield (f=2)" 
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

'@ farfield plot options

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With FarfieldPlot 
     .Plottype "Cartesian" 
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
     .SetFrequency "3.5" 
     .SetTime "0" 
     .SetColorByValue "True" 
     .DrawStepLines "False" 
     .DrawIsoLongitudeLatitudeLines "False" 
     .ShowStructure "False" 
     .ShowStructureProfile "False" 
     .SetStructureTransparent "False" 
     .SetFarfieldTransparent "False" 
     .SetSpecials "enablepolarextralines" 
     .SetPlotMode "Directivity" 
     .Distance "1" 
     .UseFarfieldApproximation "True" 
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

'@ change material and color: component1:ground to: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:ground", "textile_conductor" 
Solid.SetUseIndividualColor "component1:ground", 1
Solid.ChangeIndividualColor "component1:ground", "255", "255", "128"

'@ define material: graphene1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Material 
     .Reset 
     .Name "graphene1"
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
     .Type "Lossy metal"
     .MaterialUnit "Frequency", "GHz"
     .MaterialUnit "Geometry", "mm"
     .MaterialUnit "Time", "us"
     .MaterialUnit "Temperature", "Kelvin"
     .Mu "1"
     .Sigma "5e4"
     .LossyMetalSIRoughness "0.0"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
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

'@ change material and color: component1:plates to: graphene1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates", "graphene1" 
Solid.SetUseIndividualColor "component1:plates", 1
Solid.ChangeIndividualColor "component1:plates", "0", "0", "0"

'@ change material and color: component1:plates_1 to: graphene1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1", "graphene1" 
Solid.SetUseIndividualColor "component1:plates_1", 1
Solid.ChangeIndividualColor "component1:plates_1", "128", "128", "128"

'@ change material and color: component1:plates_1_1 to: graphene1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1", "graphene1" 
Solid.SetUseIndividualColor "component1:plates_1_1", 1
Solid.ChangeIndividualColor "component1:plates_1_1", "128", "128", "128"

'@ change material and color: component1:plates_1_1_1 to: graphene1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1_1", "graphene1" 
Solid.SetUseIndividualColor "component1:plates_1_1_1", 1
Solid.ChangeIndividualColor "component1:plates_1_1_1", "128", "128", "128"

'@ change material and color: component1:plates_1_1_1_1 to: graphene1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1_1_1", "graphene1" 
Solid.SetUseIndividualColor "component1:plates_1_1_1_1", 1
Solid.ChangeIndividualColor "component1:plates_1_1_1_1", "128", "128", "128"

'@ define material: Graphene2

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Dim dFMin As Double, dFMax As Double
Dim nSamples As Long
dFMin = Evaluate(0.002*1e12)
dFMax = Evaluate(0.006*1e12)
nSamples = Evaluate(1000)
Dim dTemperature As Double, dChemicalPotential As Double, dRelaxationTime As Double
dTemperature = Graphene2_temperature
dChemicalPotential = Graphene2_chemPotential
dRelaxationTime = Graphene2_relaxTime
MakeSureParameterExists ( "Graphene2_thickness", Graphene2_thickness)
MakeSureParameterExists ( "Graphene2_temperature", Graphene2_temperature)
MakeSureParameterExists ( "Graphene2_chemPotential", Graphene2_chemPotential)
MakeSureParameterExists ( "Graphene2_relaxTime", Graphene2_relaxTime)
Const dQElectron = 1.602176487e-19
Const dPlanckBar = 1.0545717253363e-34
Const dkBoltzmann = 1.3806504e-23
Dim dSigmaIntraRe As Double, dSigmaIntraIm As Double
Dim dSigmaInterRe As Double, dSigmaInterIm As Double
Dim dSigmaRe As Double, dSigmaIm As Double, dGeomUnit As Double, dTauInv As Double
Dim dSurfaceImpRe As Double, dSurfaceImpIm As Double
Dim dFrequency As Double, dOmega As Double, dDeltaFrequency As Double
Dim preFactor1 As Double, preFactor2 As Double, dd As Double
Dim i As Long, j As Long, k As Long
Dim surfaceConductivityObj As Object
Set surfaceConductivityObj =Result1DComplex("")
dGeomUnit = Evaluate(Units.GetGeometryUnitToSI)
' Falkovsky paper uses units 'K' for potential and omega, '1/K' for relaxation time
dChemicalPotential = dChemicalPotential*dQElectron / dkBoltzmann
dTauInv = dPlanckBar / (dkBoltzmann*dRelaxationTime*1e-12)
With Material
     .Reset
     .Name "Graphene2"
     .Folder ""
     .Type "Lossy metal"
     .MaterialUnit "Frequency", "THz"
     .SetTabulatedSurfaceImpedanceModel "Transparent"
     .DispersiveFittingSchemeTabSI "Nth Order"
     .MaximalOrderNthModelFitTabSI "10"
     .ErrorLimitNthModelFitTabSI "0.001"
     .UseOnlyDataInSimFreqRangeNthModelTabSI "True"
     ' prepare integration for inter band contribution
     Dim w As Double, dw As Double, numerator As Double, denominator As Double, x As Double, y As Double, integration As Double
     Dim yfirst As Double, ylast As Double, GGw2 As Double, intAnalytic As Double
     Dim b As Double, c As Double, cosh1 As Double, cosh2 As Double
     Dim intDataPre(100000,1) As Double ' should be big enough
     Dim count As Long
     dd = 0.
     w = 0.
     dw = 2*Pi*0.1e12*dPlanckBar/dkBoltzmann
     count = 0
     While (dd < 1.-1e-14) Or (w < 0.5001 * 2*Pi*dFMax*dPlanckBar/dkBoltzmann) Or ( (count Mod 2) = 0 )
         dd = 1 / (Exp((-w-dChemicalPotential)/dTemperature)+1) - 1 / (Exp((w-dChemicalPotential)/dTemperature)+1)
         intDataPre(count,0) = w
         intDataPre(count,1) = dd
         w = w + dw
         count = count + 1
     Wend
     dd = (Exp(dChemicalPotential/(2*dTemperature))+Exp(-dChemicalPotential/(2*dTemperature)))/2
     preFactor1 = 2*dTemperature*dQElectron^2/(Pi*dPlanckBar)*Log(2*dd)
     preFactor2 = dQElectron^2/(4*dPlanckBar)
     dDeltaFrequency = (dFMax-dFMin)/(nSamples-1)
     For i = 0 To nSamples-1
         dFrequency = dFMin + i*dDeltaFrequency
         dOmega = 2*Pi*dFrequency*dPlanckBar/dkBoltzmann
         dSigmaIntraRe = preFactor1*dTauInv/(dOmega^2+dTauInv^2)
         dSigmaIntraIm = -preFactor1*dOmega/(dOmega^2+dTauInv^2)
         ' inter band contribution
         integration = 0
         GGw2 = ( 1 / (Exp((-(dOmega/2)-dChemicalPotential)/dTemperature)+1) - 1 / (Exp(((dOmega/2)-dChemicalPotential)/dTemperature)+1) )
         For j = 0 To count-1
             denominator = dOmega^2 - 4 * intDataPre(j,0)^2
             If Abs(denominator) > 1e-12 Then
                 numerator = intDataPre(j,1) - GGw2
                 y = numerator / denominator
                 If j=0 Then
                     yfirst = y
                 ElseIf j=count-1 Then
                     ylast = y
                 End If
             Else
                 ' analytic limit
                 b = Exp(dChemicalPotential / dTemperature)
                 c = Exp(dOmega/2/dTemperature)
                 cosh1 = ( b + 1/b ) / 2
                 cosh2 = ( c + 1/c ) / 2
                 y = -((1+cosh1*cosh2)/dTemperature) / (4*dOmega*(cosh1+cosh2)^2)
                 If j=0 Then
                     yfirst = y
                 ElseIf j=count-1 Then
                     ylast = y
                 End If
             End If
             ' numerical integration, simpson rule
             integration = integration + 2*(1+(j Mod 2))*y 
         Next
         integration = (integration - yfirst - ylast) * (2*dw / 6)
         intAnalytic = (1 - GGw2) * ( Log(2*intDataPre(count-1,0) - dOmega) - Log(2*intDataPre(count-1,0) + dOmega) ) / (4*dOmega)
         dSigmaInterRe = preFactor2 * GGw2
         dSigmaInterIm = -preFactor2 * 4*dOmega* ( integration + intAnalytic ) / Pi
         dSigmaRe = dSigmaIntraRe + dSigmaInterRe
         dSigmaIm = dSigmaIntraIm + dSigmaInterIm
         surfaceConductivityObj.AppendXYDouble( dFrequency * Units.GetFrequencySIToUnit, dSigmaRe, dSigmaIm )
         dSurfaceImpRe = dSigmaRe/(dSigmaRe^2+dSigmaIm^2)
         dSurfaceImpIm = -dSigmaIm/(dSigmaRe^2+dSigmaIm^2)
         .AddTabulatedSurfaceImpedanceFittingValue CStr(dFrequency/1e12), CStr(dSurfaceImpRe), CStr(dSurfaceImpIm), CStr(1.0)
     Next
     .Colour "0.2", "0.2", "0.2"
     .Create
End With
surfaceConductivityObj.XLabel("Frequency / " + Units.GetFrequencyUnit )
surfaceConductivityObj.YLabel("Conductivity / (Ohm)^(-1)")
If "" <> " " Then
    surfaceConductivityObj.Save GetProjectBaseName() + GetProjectBaseNameSeparator() + "surfaceConductivity__Graphene2.sig"
Else
    surfaceConductivityObj.Save GetProjectBaseName() + GetProjectBaseNameSeparator() + "surfaceConductivity_Graphene2.sig"
End If
surfaceConductivityObj.AddToTree "1D Results\Dispersive Materials Information\Graphene2\Surface Conductivity"
With Material
    .Reset
    .Name "Graphene2_Eps"
    .Folder ""
    .Type "Normal"
    .MaterialUnit "Frequency", "THz"
    .DispersiveFittingFormatEps "Real_Imag"
    .DispModelEps "None"
    .DispModelMu "None"
    .DispersiveFittingSchemeEps "Nth Order"
    .MaximalOrderNthModelFitEps "10"
    .ErrorLimitNthModelFitEps "0.001"
    .UseOnlyDataInSimFreqRangeNthModelEps "True"
    .DispersiveFittingSchemeEps "Nth Order"
    .UseGeneralDispersionEps "True"
    For i = 0 To nSamples-1
        dFrequency = surfaceConductivityObj.GetX(i) * Units.GetFrequencyUnitToSI
        dSigmaRe = surfaceConductivityObj.GetYRe(i)
        dSigmaIm = surfaceConductivityObj.GetYIm(i)
        .AddDispersionFittingValueEps Cstr(dFrequency/1e12), CStr(1 + dSigmaIm / (2*pi*dFrequency*Eps0*Graphene2_thickness*dGeomUnit) ), CStr( dSigmaRe / (2*pi*dFrequency*Eps0*Graphene2_thickness*dGeomUnit) ), "1.0"
    Next i
    .Colour "0.25", "0.25", "0.25"
    .Create
End With

'@ change material: component1:plates to: Graphene2_Eps

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates", "Graphene2_Eps"

'@ change material: component1:plates_1 to: Graphene2_Eps

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1", "Graphene2_Eps"

'@ change material: component1:plates_1_1 to: Graphene2_Eps

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1", "Graphene2_Eps"

'@ change material: component1:plates_1_1_1 to: Graphene2_Eps

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1_1", "Graphene2_Eps"

'@ change material: component1:plates_1_1_1_1 to: Graphene2_Eps

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1_1_1", "Graphene2_Eps"

'@ define material: GRAPHENE

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Material 
     .Reset 
     .Name "GRAPHENE"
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
     .Type "Lossy metal"
     .MaterialUnit "Frequency", "GHz"
     .MaterialUnit "Geometry", "mm"
     .MaterialUnit "Time", "us"
     .MaterialUnit "Temperature", "Kelvin"
     .Mu "1"
     .Sigma "0.37e5"
     .LossyMetalSIRoughness "0.0"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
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

'@ change material: component1:plates to: GRAPHENE

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates", "GRAPHENE"

'@ change material: component1:plates_1 to: GRAPHENE

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1", "GRAPHENE"

'@ change material: component1:plates_1_1 to: GRAPHENE

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1", "GRAPHENE"

'@ change material: component1:plates_1_1_1 to: GRAPHENE

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1_1", "GRAPHENE"

'@ change material: component1:plates_1_1_1_1 to: GRAPHENE

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1_1_1", "GRAPHENE"

'@ change material: component1:ground to: GRAPHENE

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:ground", "GRAPHENE"

'@ change material: component1:ground to: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:ground", "textile_conductor"

'@ change solver type

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
ChangeSolverType "HF Time Domain"

'@ change material: component1:plates to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates", "graphene"

'@ change material: component1:plates_1 to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1", "graphene"

'@ change material: component1:plates_1_1 to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1", "graphene"

'@ change material: component1:plates_1_1_1 to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1_1", "graphene"

'@ change material: component1:plates_1_1_1_1 to: graphene

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1_1_1", "graphene"

'@ change material: component1:plates to: GRAPHENE

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates", "GRAPHENE"

'@ change material: component1:plates to: Graphene2_Eps

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates", "Graphene2_Eps"

'@ change material: component1:plates to: PEC

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates", "PEC"

'@ change material: component1:plates to: graphene1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates", "graphene1"

'@ define material: GRAPHENE NEW

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Material 
     .Reset 
     .Name "GRAPHENE NEW"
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
     .Type "Lossy metal"
     .MaterialUnit "Frequency", "GHz"
     .MaterialUnit "Geometry", "mm"
     .MaterialUnit "Time", "us"
     .MaterialUnit "Temperature", "Kelvin"
     .Mu "1"
     .Sigma "1.94e5"
     .LossyMetalSIRoughness "0.0"
     .ReferenceCoordSystem "Global"
     .CoordSystemType "Cartesian"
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

'@ change material: component1:plates to: GRAPHENE NEW

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates", "GRAPHENE NEW"

'@ change material: component1:plates_1 to: GRAPHENE NEW

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1", "GRAPHENE NEW"

'@ change material: component1:plates_1_1 to: GRAPHENE NEW

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1", "GRAPHENE NEW"

'@ change material: component1:plates_1_1_1 to: GRAPHENE NEW

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1_1", "GRAPHENE NEW"

'@ change material: component1:plates_1_1_1_1 to: GRAPHENE NEW

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:plates_1_1_1_1", "GRAPHENE NEW"

'@ farfield plot options

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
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
     .SetFrequency "3.5" 
     .SetTime "0" 
     .SetColorByValue "True" 
     .DrawStepLines "False" 
     .DrawIsoLongitudeLatitudeLines "False" 
     .ShowStructure "False" 
     .ShowStructureProfile "False" 
     .SetStructureTransparent "False" 
     .SetFarfieldTransparent "False" 
     .SetSpecials "enablepolarextralines" 
     .SetPlotMode "Directivity" 
     .Distance "1" 
     .UseFarfieldApproximation "True" 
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

