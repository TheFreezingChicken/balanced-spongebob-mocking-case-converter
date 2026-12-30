# Balanced Mock Case for VBA

In the VBA editor, choose **File → Import File** and select [`MockCase.bas`](MockCase.bas). The
imported module is named `BalancedCase`. Put this macro in another standard module.

```vb
Sub Demo()
    Randomize
    Debug.Print MockCase("Are you sure?")
End Sub
```

Run the macro and open the Immediate window to see the result. In Excel, you can also use
`=MockCase(A1)` in a macro-enabled workbook.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
