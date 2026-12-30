# Balanced Mock Case for Perl

Add the script directory to Perl’s module search path before loading
[`MockCase.pm`](MockCase.pm). Pass decoded Perl strings.

```perl
use FindBin;
use lib "$FindBin::Bin";
use MockCase;

print MockCase::convert("Are you sure?"), "\n";
```

The launcher decodes arguments and standard input as UTF-8. It reads STDIN explicitly, so an
argument that looks like a path is treated as text.

## Terminal

Run [`mock.pl`](mock.pl) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
perl mock.pl "Are you sure?"
printf '%s\n' "First" "Second" | perl mock.pl

# Let the shell read and write files. Use different paths to keep the input.
perl mock.pl < input.txt > output.txt
```

For keyboard input, run `perl mock.pl` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `perl mock.pl --help` prints usage. The short form is `-h`.
- `perl mock.pl --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `perl mock.pl -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
