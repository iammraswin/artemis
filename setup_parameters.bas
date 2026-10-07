' =========================================================================
' CST MICROWAVE STUDIO VBA MACRO: AUTOMATIC PARAMETER INJECTION
' Project: Graphene Cross-Slot Reconfigurable Satellite Antenna
' Team: Aswin (Lead), G, P, Fidhil, Fitha | Guide: Asst. Prof. Prem
' =========================================================================

Sub Main
    ' Substrate & Ground Dimensions
    StoreParameter "W_sub", "15.0"
    StoreParameter "L_sub", "18.0"
    StoreParameter "h_sub", "0.125"
    StoreParameter "h_gnd", "0.035"

    ' Patch Dimensions
    StoreParameter "W_patch", "5.4"
    StoreParameter "L_patch", "4.7"

    ' Cross-Slot Dimensions
    StoreParameter "W_slot_h", "2.64"
    StoreParameter "t_slot_h", "0.50"
    StoreParameter "L_slot_v", "2.40"
    StoreParameter "t_slot_v", "0.50"

    ' Microstrip Feed & Matching
    StoreParameter "W_feed", "0.28"
    StoreParameter "g_notch", "0.10"
    StoreParameter "W_notch", "W_feed + 2*g_notch"
    StoreParameter "y_inset", "0.45"

    ' Automatically Rebuild Model
    Rebuild
    MsgBox "All Antenna Parameters Successfully Injected into CST!", vbInformation, "Success"
End Sub
