# Balanced Mock Case for CoffeeScript

Install CoffeeScript for Node.js so the `coffee` command is available. Require
[`mock-case.coffee`](mock-case.coffee) from a neighboring CoffeeScript file.

```coffeescript
mockCase = require "./mock-case.coffee"
console.log mockCase("Are you sure?")
```

The CommonJS export is the function itself. The launcher uses Node’s readline interface to
process piped input.

## Terminal

Run [`mock.coffee`](mock.coffee) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
coffee mock.coffee "Are you sure?"
printf '%s\n' "First" "Second" | coffee mock.coffee

# Let the shell read and write files. Use different paths to keep the input.
coffee mock.coffee < input.txt > output.txt
```

For keyboard input, run `coffee mock.coffee` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `coffee mock.coffee --help` prints usage. The short form is `-h`.
- `coffee mock.coffee --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `coffee mock.coffee -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
