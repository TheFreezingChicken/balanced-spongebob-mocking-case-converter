# Balanced Mock Case for Lua

Load [`mock_case.lua`](mock_case.lua) from the current directory. The file returns the converter
function directly.

```lua
local convert = dofile("mock_case.lua")
print(convert("Are you sure?"))
```

Only ASCII letters change. The script reads lines with `io.lines()`. When embedding in older Lua
versions, seed the random generator once at startup.

## Terminal

Run [`mock.lua`](mock.lua) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
lua mock.lua "Are you sure?"
printf '%s\n' "First" "Second" | lua mock.lua

# Let the shell read and write files. Use different paths to keep the input.
lua mock.lua < input.txt > output.txt
```

For keyboard input, run `lua mock.lua` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `lua mock.lua --help` prints usage. The short form is `-h`.
- `lua mock.lua --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `lua mock.lua -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
