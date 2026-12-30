# Balanced Mock Case for Ruby

Load [`mock_case.rb`](mock_case.rb) relative to the calling Ruby file. The module method returns
a new string and leaves its argument intact.

```ruby
require_relative "mock_case"
puts MockCase.convert("Are you sure?")
```

The launcher uses STDIN directly. Ruby will not treat positional arguments as filenames.

## Terminal

Run [`mock.rb`](mock.rb) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
ruby mock.rb "Are you sure?"
printf '%s\n' "First" "Second" | ruby mock.rb

# Let the shell read and write files. Use different paths to keep the input.
ruby mock.rb < input.txt > output.txt
```

For keyboard input, run `ruby mock.rb` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `ruby mock.rb --help` prints usage. The short form is `-h`.
- `ruby mock.rb --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `ruby mock.rb -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
