' SPDX-FileCopyrightText: 2026 The Freezing Chicken
' SPDX-License-Identifier: AGPL-3.0-only

Imports System.Text

Public Module MockCase
    Public Function Convert(text As String) As String
        ' Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
        Dim up As Boolean = False
        Dim p As Double = 0.5
        Dim result As New StringBuilder()

        ' Read one character at a time and compare its two case forms.
        For Each c As Char In text
            Dim lo = Char.ToLowerInvariant(c)
            Dim hi = Char.ToUpperInvariant(c)
            ' Keep punctuation and spaces without consuming a random draw.
            If lo = hi Then
                result.Append(c)
                Continue For
            End If

            ' A repeat halves the odds again. A switch starts a new streak at 25%.
            If System.Random.Shared.NextDouble() < p Then
                p *= 0.5
            Else
                up = Not up
                p = 0.25
            End If

            ' Append the chosen form while preserving the original order.
            result.Append(If(up, hi, lo))
        Next

        Return result.ToString()
    End Function
End Module
