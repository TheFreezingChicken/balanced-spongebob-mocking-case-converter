# Balanced Mock Case for MATLAB / Octave

In MATLAB or GNU Octave, make this folder the current directory or add it to your search path.
Call [`mock_case.m`](mock_case.m) with a single character row.

```matlab
result = mock_case('Are you sure?');
disp(result);
```

The result is a character vector. The terminal script uses GNU Octave’s `argv()` and `stdin`. In
MATLAB, use the function directly from the Command Window.

## Terminal

Run [`mock.m`](mock.m) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
octave -qf mock.m "Are you sure?"
printf '%s\n' "First" "Second" | octave -qf mock.m

# Let the shell read and write files. Use different paths to keep the input.
octave -qf mock.m < input.txt > output.txt
```

For keyboard input, run `octave -qf mock.m` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `octave -qf mock.m --help` prints usage. The short form is `-h`.
- `octave -qf mock.m --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `octave -qf mock.m -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
