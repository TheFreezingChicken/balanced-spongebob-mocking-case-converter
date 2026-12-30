# Balanced Mock Case for OCaml

Compile [`mock_case.ml`](mock_case.ml) before your calling module, for example with
`ocamlc mock_case.ml demo.ml -o demo`. Initialize the random state once.

```ocaml
let () =
  Random.self_init ();
  print_endline (Mock_case.convert "Are you sure?")
```

Only ASCII letters change. The launcher uses the OCaml toplevel’s `#mod_use` directive, so start
it inside this directory.

## Terminal

Run [`mock.ml`](mock.ml) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
ocaml mock.ml "Are you sure?"
printf '%s\n' "First" "Second" | ocaml mock.ml

# Let the shell read and write files. Use different paths to keep the input.
ocaml mock.ml < input.txt > output.txt
```

For keyboard input, run `ocaml mock.ml` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `ocaml mock.ml --help` prints usage. The short form is `-h`.
- `ocaml mock.ml --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `ocaml mock.ml -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
