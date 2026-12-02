Function main
    Integer j
    Integer k

    ' Definisi Pallet
    Pallet 1, pointA, pointB, pointC, 2, 4
    Pallet 2, pointG, pointH, pointI, 2, 2
    Pallet 3, pointD, pointE, pointF, 2, 4

    Call program

    Do
        Jump standby
        Off LampRed
        On LampOrange
        Off Buzzer
        Wait Sw(0) = Off
        Wait Sw(0) = On

        ' ===== TAHAP 1: Pallet 1 (3,4,5,6) -> Pallet 2 (1,2,3,4) =====
        For j = 3 To 6
            k = j - 2  ' 3->1, 4->2, 5->3, 6->4
            Jump Pallet(1, j)
            Call GripClosee
            Wait 0.5
            Jump Pallet(2, k)
            Call GrippOpen
            Wait 0.5
        Next j

        ' ===== TAHAP 2: Pallet 3 (3,4,5,6) -> Pallet 1 (3,4,5,6) =====
        For j = 3 To 6
            Jump Pallet(3, j)
            Call GripClosee
            Wait 0.5
            Jump Pallet(1, j)
            Call GrippOpen
            Wait 0.5
        Next j

        Jump standby
        Off LampOrange
        On LampRed
        On Buzzer
        Wait 1
        Off Buzzer

        If Sw(7) = On Then
            Exit Do
        EndIf
    Loop
Fend

Function program
    Motor On
    Power High
    Speed 30
    Accel 30, 30
    Call GrippOpen
    Jump standby
    Wait 1
Fend

Function GrippOpen
    On GripOpen
    Off GripClose
    Wait 0.5
Fend

Function GripClosee
    On GripClose
    Off GripOpen
    Wait 0.5
Fend
