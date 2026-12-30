# Balanced Mock Case for Erlang

Start `erl` here and compile [`mock_case.erl`](mock_case.erl) in the Erlang shell. The function
accepts Unicode character data and returns a UTF-8 binary.

```erlang
c(mock_case).
io:format("~ts~n", [mock_case:convert("Are you sure?")]).
```

The escript launcher compiles the sibling source in memory. It needs the Erlang compiler
installed and does not create a beam file.

## Terminal

Run [`mock.escript`](mock.escript) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
escript mock.escript "Are you sure?"
printf '%s\n' "First" "Second" | escript mock.escript

# Let the shell read and write files. Use different paths to keep the input.
escript mock.escript < input.txt > output.txt
```

For keyboard input, run `escript mock.escript` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `escript mock.escript --help` prints usage. The short form is `-h`.
- `escript mock.escript --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `escript mock.escript -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
