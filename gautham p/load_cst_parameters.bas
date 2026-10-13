' CST STUDIO SUITE VBA MACRO: IMPORT PARAMETERS
' Base Paper: Merad et al. (IEEE RAST 2026) - Ku-Band (11.45 GHz)

Sub Main ()
    ' Define all antenna parameters directly into CST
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

    ' Rebuild to update parameter view
    Rebuild

    MsgBox "All 18 parameters successfully created in CST Parameter List!", vbInformation, "Artemis Setup"
End Sub
