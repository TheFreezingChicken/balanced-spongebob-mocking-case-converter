# Balanced Mock Case for Visual Basic .NET

Add [`MockCase.vb`](MockCase.vb) to a Visual Basic project targeting .NET 6 or newer. The public
module exposes the conversion function directly.

```vb
Module Program
    Sub Main()
        System.Console.WriteLine(MockCase.Convert("Are you sure?"))
    End Sub
End Module
```

Casing uses invariant UTF-16 character operations. The returned string is independent of the input.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
