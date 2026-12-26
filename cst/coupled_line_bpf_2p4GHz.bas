Sub Main()
    ' ==========================================================
    ' 2.4 GHz 3rd-Order Parallel-Coupled Microstrip BPF
    ' Substrate: FR-4 (lossy), er = 4.4, tand = 0.02, h = 1.6 mm
    ' Copper thickness: t = 0.035 mm
    ' ==========================================================

    ' Set units to mm, GHz, ns
    With Units
        .Geometry "mm"
        .Frequency "GHz"
        .Time "ns"
    End With

    ' Frequency range
    Solver.FrequencyRange "1.0", "4.0"

    ' Define Parametric Variables (Easy to tune in CST Parameter List)
    StoreParameter "h", "1.6"          ' Substrate thickness
    StoreParameter "t", "0.035"        ' Copper thickness
    StoreParameter "W50", "3.06"       ' 50 ohm feedline width
    StoreParameter "L_feed", "10.0"    ' Feedline length

    ' Section 1 & 4 (Outer coupled sections)
    StoreParameter "W1", "2.12"
    StoreParameter "S1", "0.28"
    StoreParameter "L1", "16.8"

    ' Section 2 & 3 (Inner coupled sections)
    StoreParameter "W2", "2.80"
    StoreParameter "S2", "1.05"
    StoreParameter "L2", "16.5"

    ' Total board dimensions (W_sub set generously to fit staircase layout)
    StoreParameter "L_sub", "2*L_feed + 2*L1 + 2*L2"
    StoreParameter "W_sub", "45.0"

    ' Define FR-4 Material
    With Material
        .Reset
        .Name "FR4_Lossy"
        .Type "Normal"
        .Epsilon "4.4"
        .TanD "0.02"
        .TanDFreq "2.4"
        .TanDGiven "True"
        .Colour "0.2", "0.6", "0.2"
        .Create
    End With

    ' 1. Create Substrate
    With Brick
        .Reset
        .Name "Substrate"
        .Component "component1"
        .Material "FR4_Lossy"
        .Xrange "0", "L_sub"
        .Yrange "-10.0", "W_sub - 10.0"
        .Zrange "0", "h"
        .Create
    End With

    ' 2. Create Ground Plane (Bottom Face)
    With Brick
        .Reset
        .Name "Ground"
        .Component "component1"
        .Material "PEC"
        .Xrange "0", "L_sub"
        .Yrange "-10.0", "W_sub - 10.0"
        .Zrange "-t", "0"
        .Create
    End With

    ' 3. Port 1 Feedline
    With Brick
        .Reset
        .Name "Feed1"
        .Component "component1"
        .Material "PEC"
        .Xrange "0", "L_feed"
        .Yrange "-W50/2", "W50/2"
        .Zrange "h", "h+t"
        .Create
    End With

    ' 4. Section 1 (Lower half connected to Feed1)
    With Brick
        .Reset
        .Name "Sec1_A"
        .Component "component1"
        .Material "PEC"
        .Xrange "L_feed", "L_feed + L1"
        .Yrange "-W1/2", "W1/2"
        .Zrange "h", "h+t"
        .Create
    End With

    ' Section 1 (Upper half, gap S1)
    Dim y_sec1_b_min As String
    y_sec1_b_min = "W1/2 + S1"
    With Brick
        .Reset
        .Name "Sec1_B"
        .Component "component1"
        .Material "PEC"
        .Xrange "L_feed", "L_feed + L1"
        .Yrange y_sec1_b_min, y_sec1_b_min & " + W1"
        .Zrange "h", "h+t"
        .Create
    End With

    ' 5. Section 2 (Lower half connected to Sec1_B)
    With Brick
        .Reset
        .Name "Sec2_A"
        .Component "component1"
        .Material "PEC"
        .Xrange "L_feed + L1", "L_feed + L1 + L2"
        .Yrange y_sec1_b_min, y_sec1_b_min & " + W2"
        .Zrange "h", "h+t"
        .Create
    End With

    ' Section 2 (Upper half, gap S2)
    Dim y_sec2_b_min As String
    y_sec2_b_min = y_sec1_b_min & " + W2 + S2"
    With Brick
        .Reset
        .Name "Sec2_B"
        .Component "component1"
        .Material "PEC"
        .Xrange "L_feed + L1", "L_feed + L1 + L2"
        .Yrange y_sec2_b_min, y_sec2_b_min & " + W2"
        .Zrange "h", "h+t"
        .Create
    End With

    ' 6. Section 3 (Lower half connected to Sec2_B)
    With Brick
        .Reset
        .Name "Sec3_A"
        .Component "component1"
        .Material "PEC"
        .Xrange "L_feed + L1 + L2", "L_feed + L1 + 2*L2"
        .Yrange y_sec2_b_min, y_sec2_b_min & " + W2"
        .Zrange "h", "h+t"
        .Create
    End With

    ' Section 3 (Upper half, stepping up by S2)
    With Brick
        .Reset
        .Name "Sec3_B"
        .Component "component1"
        .Material "PEC"
        .Xrange "L_feed + L1 + L2", "L_feed + L1 + 2*L2"
        .Yrange y_sec2_b_min & " + W2 + S2", y_sec2_b_min & " + 2*W2 + S2"
        .Zrange "h", "h+t"
        .Create
    End With

    ' 7. Section 4 (Lower half connected to Sec3_B)
    With Brick
        .Reset
        .Name "Sec4_A"
        .Component "component1"
        .Material "PEC"
        .Xrange "L_feed + L1 + 2*L2", "L_feed + 2*L1 + 2*L2"
        .Yrange y_sec2_b_min & " + W2 + S2", y_sec2_b_min & " + W2 + S2 + W1"
        .Zrange "h", "h+t"
        .Create
    End With

    ' Section 4 (Upper half, gap S1)
    Dim y_sec4_b_min As String
    y_sec4_b_min = y_sec2_b_min & " + W2 + S2 + W1 + S1"
    With Brick
        .Reset
        .Name "Sec4_B"
        .Component "component1"
        .Material "PEC"
        .Xrange "L_feed + L1 + 2*L2", "L_feed + 2*L1 + 2*L2"
        .Yrange y_sec4_b_min, y_sec4_b_min & " + W1"
        .Zrange "h", "h+t"
        .Create
    End With

    ' 8. Port 2 Feedline
    With Brick
        .Reset
        .Name "Feed2"
        .Component "component1"
        .Material "PEC"
        .Xrange "L_feed + 2*L1 + 2*L2", "L_sub"
        .Yrange y_sec4_b_min, y_sec4_b_min & " + W50"
        .Zrange "h", "h+t"
        .Create
    End With

    ' Define Waveguide Ports (Port 1 at X=0, Port 2 at X=L_sub)
    With Port
        .Reset
        .PortNumber "1"
        .NumberOfModes "1"
        .Orientation "xmin"
        .Coordinates "Free"
        .Xrange "0", "0"
        .Yrange "-3*W50", "3*W50"
        .Zrange "0", "5*h"
        .Create
    End With

    With Port
        .Reset
        .PortNumber "2"
        .NumberOfModes "1"
        .Orientation "xmax"
        .Coordinates "Free"
        .Xrange "L_sub", "L_sub"
        .Yrange y_sec4_b_min & " - 2*W50", y_sec4_b_min & " + 3*W50"
        .Zrange "0", "5*h"
        .Create
    End With

    ' Set Open Boundary Conditions (Add Space on Zmax)
    With Boundary
        .Xmin "electric"
        .Xmax "electric"
        .Ymin "open"
        .Ymax "open"
        .Zmin "electric"
        .Zmax "open add space"
    End With

    ' Center view
    Plot.ZoomToStructure
    MsgBox "2.4 GHz 3rd-Order Coupled-Line BPF created successfully! Run the Time Domain Solver to view S11 and S21."
End Sub
