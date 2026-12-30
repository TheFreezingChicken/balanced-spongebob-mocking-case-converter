# Balanced Mock Case for Common Lisp

Load [`mock-case.lisp`](mock-case.lisp) in a Common Lisp session with this directory as its
working directory. The function is defined in the current package.

```lisp
(load "mock-case.lisp")
(write-line (mock-case "Are you sure?"))
```

The launcher targets SBCL and creates a fresh random state at startup. Other Common Lisp
implementations can load the library directly.

## Terminal

Run [`mock.lisp`](mock.lisp) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
sbcl --script mock.lisp "Are you sure?"
printf '%s\n' "First" "Second" | sbcl --script mock.lisp

# Let the shell read and write files. Use different paths to keep the input.
sbcl --script mock.lisp < input.txt > output.txt
```

For keyboard input, run `sbcl --script mock.lisp` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `sbcl --script mock.lisp --help` prints usage. The short form is `-h`.
- `sbcl --script mock.lisp --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `sbcl --script mock.lisp -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
