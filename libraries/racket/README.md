# Balanced Mock Case for Racket

Require [`mock-case.rkt`](mock-case.rkt) by relative module path from a neighboring Racket file.
The module provides the identifier `mock-case`.

```racket
#lang racket
(require "mock-case.rkt")
(displayln (mock-case "Are you sure?"))
```

The launcher reads the current input port with `in-lines` and flushes each result.

## Terminal

Run [`mock.rkt`](mock.rkt) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
racket mock.rkt "Are you sure?"
printf '%s\n' "First" "Second" | racket mock.rkt

# Let the shell read and write files. Use different paths to keep the input.
racket mock.rkt < input.txt > output.txt
```

For keyboard input, run `racket mock.rkt` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `racket mock.rkt --help` prints usage. The short form is `-h`.
- `racket mock.rkt --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `racket mock.rkt -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
