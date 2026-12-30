# Balanced Mock Case for Vim script

Use Vim with `rand()` support. From this directory, load [`mock_case.vim`](mock_case.vim) and
call the function in command mode.

```vim
:source mock_case.vim
:echo MockCase("Are you sure?")
```

The shell launcher requires Unix, `/dev/stdout` and [emit.vim](emit.vim). It starts a separate
Vim process for each line. For large buffers, call the function inside Vim instead.

## Terminal

Run [`mock-vim`](mock-vim) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
sh mock-vim "Are you sure?"
printf '%s\n' "First" "Second" | sh mock-vim

# Let the shell read and write files. Use different paths to keep the input.
sh mock-vim < input.txt > output.txt
```

For keyboard input, run `sh mock-vim` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `sh mock-vim --help` prints usage. The short form is `-h`.
- `sh mock-vim --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `sh mock-vim -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
