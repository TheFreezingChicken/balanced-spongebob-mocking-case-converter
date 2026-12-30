# Balanced Mock Case for Elixir

Load [`mock_case.ex`](mock_case.ex) from IEx in this directory, or add the source to the `lib/`
directory of a Mix project.

```elixir
Code.require_file("mock_case.ex")
IO.puts(MockCase.convert("Are you sure?"))
```

In a compiled Mix project, call the module directly. The standalone script loads the file itself
and uses IO.stream for line input.

## Terminal

Run [`mock.exs`](mock.exs) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
elixir mock.exs "Are you sure?"
printf '%s\n' "First" "Second" | elixir mock.exs

# Let the shell read and write files. Use different paths to keep the input.
elixir mock.exs < input.txt > output.txt
```

For keyboard input, run `elixir mock.exs` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `elixir mock.exs --help` prints usage. The short form is `-h`.
- `elixir mock.exs --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `elixir mock.exs -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
