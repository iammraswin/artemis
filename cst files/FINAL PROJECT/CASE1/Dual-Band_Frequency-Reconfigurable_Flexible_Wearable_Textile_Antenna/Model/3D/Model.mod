'# MWS Version: Version 2019.0 - Sep 20 2018 - ACIS 28.0.2 -

'# length = mm
'# frequency = GHz
'# time = us
'# frequency range: fmin = 2 fmax = 6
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
     .Yrange "-FEEDWIDTH/2", "FEEDWIDTH/2" 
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
     .Zrange "hs/2+hg+hp", "hg+hs/2+hp+0.035" 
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

'@ delete shape: component1:plates_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:plates_1"

'@ delete shape: component1:plates_1_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:plates_1_1"

'@ delete shape: component1:plates_1_1_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:plates_1_1_1"

'@ delete shape: component1:plates_1_1_1_1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:plates_1_1_1_1"

'@ delete shape: component1:plates

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.Delete "component1:plates"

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

'@ change material: component1:feedline to: Copper (annealed)

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:feedline", "Copper (annealed)"

'@ change material: component1:feedline to: textile_conductor

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solid.ChangeMaterial "component1:feedline", "textile_conductor"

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

'@ modify port: 1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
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
     .Coordinates "Picks" 
     .Orientation "positive" 
     .PortOnBound "True" 
     .ClipPickedPortToBound "False" 
     .Xrange "-20", "-20" 
     .Yrange "-3.75", "3.75" 
     .Zrange "1.7", "1.735" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "1.6175*1.06", "1.6175*1.06" 
     .ZrangeAdd "1.7", "1.6" 
     .SingleEnded "False" 
     .Shield "PEC" 
     .WaveguideMonitor "False" 
     .Modify 
End With

'@ define frequency range

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solver.FrequencyRange "2.3", "3"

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
     .SetFrequency "2.65" 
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

'@ define frequency range

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
Solver.FrequencyRange "2", "6"

'@ modify port: 1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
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
     .Orientation "xmin" 
     .PortOnBound "False" 
     .ClipPickedPortToBound "False" 
     .Xrange "-20", "-20" 
     .Yrange "-9", "9" 
     .Zrange "0.08", "4" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "1.6175*1.06", "1.6175*1.06" 
     .ZrangeAdd "1.7", "1.6" 
     .SingleEnded "False" 
     .Shield "PEC" 
     .WaveguideMonitor "False" 
     .Modify 
End With

'@ modify port: 1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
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
     .Orientation "xmin" 
     .PortOnBound "False" 
     .ClipPickedPortToBound "False" 
     .Xrange "-19.99836", "-19.99836" 
     .Yrange "-9", "9" 
     .Zrange "0.08", "4" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "0.0", "0.0" 
     .ZrangeAdd "0.0", "0.0" 
     .SingleEnded "False" 
     .Shield "PEC" 
     .WaveguideMonitor "False" 
     .Modify 
End With

'@ modify port: 1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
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
     .Orientation "xmin" 
     .PortOnBound "False" 
     .ClipPickedPortToBound "False" 
     .Xrange "-19.99836", "-19.99836" 
     .Yrange "-13.9", "13.9" 
     .Zrange "0.08", "4" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "0.0", "0.0" 
     .ZrangeAdd "0.0", "0.0" 
     .SingleEnded "False" 
     .Shield "PEC" 
     .WaveguideMonitor "False" 
     .Modify 
End With

'@ modify port: 1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Port 
     .Reset 
     .LoadContentForModify "1" 
     .Label "" 
     .Folder "5" 
     .NumberOfModes "1" 
     .AdjustPolarization "False" 
     .PolarizationAngle "0.0" 
     .ReferencePlaneDistance "0" 
     .TextSize "50" 
     .TextMaxLimit "1" 
     .Coordinates "Free" 
     .Orientation "xmin" 
     .PortOnBound "False" 
     .ClipPickedPortToBound "False" 
     .Xrange "-19.9999999", "-19.9999999" 
     .Yrange "-13.9", "13.9" 
     .Zrange "0.08", "4" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "0.0", "0.0" 
     .ZrangeAdd "0.0", "0.0" 
     .SingleEnded "False" 
     .Shield "PEC" 
     .WaveguideMonitor "False" 
     .Modify 
End With

'@ modify port: 1

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Port 
     .Reset 
     .LoadContentForModify "1" 
     .Label "" 
     .Folder "5" 
     .NumberOfModes "1" 
     .AdjustPolarization "False" 
     .PolarizationAngle "0.0" 
     .ReferencePlaneDistance "0" 
     .TextSize "50" 
     .TextMaxLimit "1" 
     .Coordinates "Free" 
     .Orientation "xmin" 
     .PortOnBound "False" 
     .ClipPickedPortToBound "False" 
     .Xrange "-20", "-20" 
     .Yrange "-13.9", "13.9" 
     .Zrange "0.08", "4" 
     .XrangeAdd "0.0", "0.0" 
     .YrangeAdd "0.0", "0.0" 
     .ZrangeAdd "0.0", "0.0" 
     .SingleEnded "False" 
     .Shield "PEC" 
     .WaveguideMonitor "False" 
     .Modify 
End With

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
     .SetFrequency "2.65" 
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

'@ delete monitor: farfield (f=5)

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Monitor 
     .Delete "farfield (f=5)" 
End With

'@ define farfield monitor: farfield (f=5.612)

'[VERSION]2019.0|28.0.2|20180920[/VERSION]
With Monitor 
     .Reset 
     .Name "farfield (f=5.612)" 
     .Domain "Frequency" 
     .FieldType "Farfield" 
     .MonitorValue "5.612" 
     .ExportFarfieldSource "False" 
     .UseSubvolume "False" 
     .Coordinates "Free" 
     .SetSubvolume "0.0", "0.0", "0.0", "0.0", "0.0", "0.0" 
     .SetSubvolumeOffset "0.0", "0.0", "0.0", "0.0", "0.0", "0.0" 
     .SetSubvolumeInflateWithOffset "False" 
     .SetSubvolumeOffsetType "Absolute" 
     .Create 
End With 

