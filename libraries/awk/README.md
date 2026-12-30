# Balanced Mock Case for AWK

Define your own rules in `app.awk` and load [`mock_case.awk`](mock_case.awk) first with
`awk -f mock_case.awk -f app.awk input.txt`. Seed the generator once per process.

```awk
BEGIN { srand() }
{ print mock_case($0) }
```

The shell launcher also needs [argument.awk](argument.awk) and [stream.awk](stream.awk).
Argument mode passes the text via the environment. For large inputs, use the stream mode.

## Terminal

Run [`mock-awk`](mock-awk) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
sh mock-awk "Are you sure?"
printf '%s\n' "First" "Second" | sh mock-awk

# Let the shell read and write files. Use different paths to keep the input.
sh mock-awk < input.txt > output.txt
```

For keyboard input, run `sh mock-awk` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `sh mock-awk --help` prints usage. The short form is `-h`.
- `sh mock-awk --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `sh mock-awk -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
