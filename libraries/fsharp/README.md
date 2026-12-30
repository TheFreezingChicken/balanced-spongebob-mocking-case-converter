# Balanced Mock Case for F#

Use .NET 6 or newer. In an F# script beside [`MockCase.fs`](MockCase.fs), load the module before
calling it.

```fsharp
#load "MockCase.fs"
printfn "%s" (MockCase.convert "Are you sure?")
```

In an F# project, compile the module before its callers. For F# Interactive the first `--`
separates runtime options from script arguments.

## Terminal

Run [`mock.fsx`](mock.fsx) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
dotnet fsi mock.fsx -- "Are you sure?"
printf '%s\n' "First" "Second" | dotnet fsi mock.fsx --

# Let the shell read and write files. Use different paths to keep the input.
dotnet fsi mock.fsx -- < input.txt > output.txt
```

For keyboard input, run `dotnet fsi mock.fsx --` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `dotnet fsi mock.fsx -- --help` prints usage. The short form is `-h`.
- `dotnet fsi mock.fsx -- --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `dotnet fsi mock.fsx -- -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
