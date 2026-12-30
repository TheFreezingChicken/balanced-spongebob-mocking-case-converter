# Balanced Mock Case for R

In an R session, set the working directory to this folder and source
[`mock_case.R`](mock_case.R). Supply one character string per call.

```r
source("mock_case.R")
print(mock_case("Are you sure?"))
```

To convert a character vector, use `vapply(lines, mock_case, character(1))`. The Rscript
launcher reads from the stdin connection one line at a time.

## Terminal

Run [`mock.R`](mock.R) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
Rscript mock.R "Are you sure?"
printf '%s\n' "First" "Second" | Rscript mock.R

# Let the shell read and write files. Use different paths to keep the input.
Rscript mock.R < input.txt > output.txt
```

For keyboard input, run `Rscript mock.R` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `Rscript mock.R --help` prints usage. The short form is `-h`.
- `Rscript mock.R --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `Rscript mock.R -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
