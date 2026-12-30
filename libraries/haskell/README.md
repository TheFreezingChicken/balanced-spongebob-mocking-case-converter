# Balanced Mock Case for Haskell

Install the `random` package for the GHC environment used by runghc. Keep
[`MockCase.hs`](MockCase.hs) next to your main module.

```haskell
import MockCase (mockCase)

main :: IO ()
main = mockCase "Are you sure?" >>= putStrLn
```

The return type is `IO String` because each call draws fresh random values. Run the launcher
from this folder so GHC can locate the module.

## Terminal

Run [`mock.hs`](mock.hs) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
runghc mock.hs "Are you sure?"
printf '%s\n' "First" "Second" | runghc mock.hs

# Let the shell read and write files. Use different paths to keep the input.
runghc mock.hs < input.txt > output.txt
```

For keyboard input, run `runghc mock.hs` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `runghc mock.hs --help` prints usage. The short form is `-h`.
- `runghc mock.hs --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `runghc mock.hs -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
