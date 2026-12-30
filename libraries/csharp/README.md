# Balanced Mock Case for C#

Include [`MockCase.cs`](MockCase.cs) in a .NET 6 or newer project. In a console project, put
this top-level statement in `Program.cs`.

```csharp
System.Console.WriteLine(MockCase.Convert("Are you sure?"));
```

The static method iterates over Unicode runes and uses invariant casing.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
