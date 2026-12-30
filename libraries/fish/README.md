# Balanced Mock Case for Fish

Source [`mock_case.fish`](mock_case.fish) from a Fish shell. Command substitution captures the
function’s output without adding a trailing newline.

```fish
source ./mock_case.fish
set result (mock_case "Are you sure?")
printf '%s\n' "$result"
```

The function takes a single line. Use the launcher to read multiple lines, each with a fresh
case streak.

## Terminal

Run [`mock.fish`](mock.fish) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
fish mock.fish "Are you sure?"
printf '%s\n' "First" "Second" | fish mock.fish

# Let the shell read and write files. Use different paths to keep the input.
fish mock.fish < input.txt > output.txt
```

For keyboard input, run `fish mock.fish` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `fish mock.fish --help` prints usage. The short form is `-h`.
- `fish mock.fish --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `fish mock.fish -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
