# Balanced Mock Case for Julia

In the Julia REPL, include [`MockCase.jl`](MockCase.jl) from this directory. The module exposes
the function under its own name.

```julia
include("MockCase.jl")
println(MockCase.convert_text("Are you sure?"))
```

The launcher locates the module using `@__DIR__` and flushes stdout after each input line.

## Terminal

Run [`mock.jl`](mock.jl) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
julia mock.jl "Are you sure?"
printf '%s\n' "First" "Second" | julia mock.jl

# Let the shell read and write files. Use different paths to keep the input.
julia mock.jl < input.txt > output.txt
```

For keyboard input, run `julia mock.jl` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `julia mock.jl --help` prints usage. The short form is `-h`.
- `julia mock.jl --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `julia mock.jl -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
