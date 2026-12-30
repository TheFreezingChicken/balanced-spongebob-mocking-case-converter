# Balanced Mock Case for Emacs Lisp

Evaluate the following in Emacs with this folder as `default-directory`. Loading
[`mock-case.el`](mock-case.el) defines the function and provides the feature `mock-case`.

```elisp
(load-file "mock-case.el")
(message "%s" (mock-case "Are you sure?"))
```

The batch launcher runs with a clean Emacs configuration. Its arguments follow the `-l mock.el`
option so the script can consume them.

## Terminal

Run [`mock.el`](mock.el) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
emacs -Q --batch -l mock.el "Are you sure?"
printf '%s\n' "First" "Second" | emacs -Q --batch -l mock.el

# Let the shell read and write files. Use different paths to keep the input.
emacs -Q --batch -l mock.el < input.txt > output.txt
```

For keyboard input, run `emacs -Q --batch -l mock.el` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `emacs -Q --batch -l mock.el --help` prints usage. The short form is `-h`.
- `emacs -Q --batch -l mock.el --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `emacs -Q --batch -l mock.el -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
