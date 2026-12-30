# Balanced Mock Case for Crystal

Require [`mock_case.cr`](mock_case.cr) from a Crystal source file in this directory. The
function returns a new String.

```crystal
require "./mock_case"
puts mock_case("Are you sure?")
```

Crystal builds the launcher before running it. Keep the first `--` after the filename so
subsequent options reach the converter.

## Terminal

Run [`mock.cr`](mock.cr) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
crystal run mock.cr -- "Are you sure?"
printf '%s\n' "First" "Second" | crystal run mock.cr --

# Let the shell read and write files. Use different paths to keep the input.
crystal run mock.cr -- < input.txt > output.txt
```

For keyboard input, run `crystal run mock.cr --` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `crystal run mock.cr -- --help` prints usage. The short form is `-h`.
- `crystal run mock.cr -- --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `crystal run mock.cr -- -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
