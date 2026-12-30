Attribute VB_Name = "BalancedCase"
' SPDX-FileCopyrightText: 2026 The Freezing Chicken
' SPDX-License-Identifier: AGPL-3.0-only

Option Explicit

Public Function MockCase(ByVal text As String) As String
    ' Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    Dim up As Boolean, p As Double, i As Long
    Dim lo As String, hi As String
    p = 0.5

    ' Read one character at a time and compare its two case forms.
    For i = 1 To Len(text)
        lo = LCase$(Mid$(text, i, 1))
        hi = UCase$(Mid$(text, i, 1))
        ' Keep punctuation and spaces without consuming a random draw.
        If StrComp(lo, hi, vbBinaryCompare) <> 0 Then

        ' A repeat halves the odds again. A switch starts a new streak at 25%.
            If Rnd < p Then
                p = p * 0.5
            Else
                up = Not up
                p = 0.25
            End If
        End If

        ' Append the chosen form while preserving the original order.
        Mid$(text, i, 1) = IIf(up, hi, lo)
    Next i

    MockCase = text
End Function
