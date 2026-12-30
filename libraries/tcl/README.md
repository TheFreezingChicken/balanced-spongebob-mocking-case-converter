# Balanced Mock Case for Tcl

From a Tcl 8.6 shell in this folder, source [`mock_case.tcl`](mock_case.tcl) to register the
procedure. Braces preserve the spaces in a literal argument.

```tcl
source ./mock_case.tcl
puts [mock_case {Are you sure?}]
```

The launcher uses line-buffered stdout. Empty input lines are distinct from end-of-file.

## Terminal

Run [`mock.tcl`](mock.tcl) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
tclsh mock.tcl "Are you sure?"
printf '%s\n' "First" "Second" | tclsh mock.tcl

# Let the shell read and write files. Use different paths to keep the input.
tclsh mock.tcl < input.txt > output.txt
```

For keyboard input, run `tclsh mock.tcl` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `tclsh mock.tcl --help` prints usage. The short form is `-h`.
- `tclsh mock.tcl --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `tclsh mock.tcl -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
