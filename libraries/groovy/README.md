# Balanced Mock Case for Groovy

Place [`MockCase.groovy`](MockCase.groovy) on the Groovy classpath. From a neighboring script
run with `groovy -cp . demo.groovy`, call the static method directly.

```groovy
println MockCase.convert("Are you sure?")
```

The launcher resolves the sibling class from its own location and reads standard input as UTF-8.

## Terminal

Run [`mock.groovy`](mock.groovy) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
groovy mock.groovy "Are you sure?"
printf '%s\n' "First" "Second" | groovy mock.groovy

# Let the shell read and write files. Use different paths to keep the input.
groovy mock.groovy < input.txt > output.txt
```

For keyboard input, run `groovy mock.groovy` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `groovy mock.groovy --help` prints usage. The short form is `-h`.
- `groovy mock.groovy --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `groovy mock.groovy -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
