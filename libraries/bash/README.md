# Balanced Mock Case for Bash

Use Bash 4 or newer for [`mock_case.bash`](mock_case.bash). Source it from this directory to
define the shell function in the current session.

```bash
source ./mock_case.bash
result=$(mock_case "Are you sure?")
printf '%s\n' "$result"
```

The function writes the result without a newline. The launcher adds one per record. Run both
with Bash because the case expansions are Bash-specific.

## Terminal

Run [`mock.bash`](mock.bash) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
bash mock.bash "Are you sure?"
printf '%s\n' "First" "Second" | bash mock.bash

# Let the shell read and write files. Use different paths to keep the input.
bash mock.bash < input.txt > output.txt
```

For keyboard input, run `bash mock.bash` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `bash mock.bash --help` prints usage. The short form is `-h`.
- `bash mock.bash --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `bash mock.bash -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
