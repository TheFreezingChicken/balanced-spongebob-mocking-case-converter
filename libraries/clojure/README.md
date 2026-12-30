# Balanced Mock Case for Clojure

Put [`mock_case.clj`](mock_case.clj) on the classpath. The underscore in the filename
corresponds to the hyphen in the namespace. In a REPL started in this directory, load it
directly.

```clojure
(load-file "mock_case.clj")
(require '[mock-case :as mc])
(println (mc/convert "Are you sure?"))
```

The script loads the namespace relative to its own file. It reads a lazy sequence of lines and
flushes each result.

## Terminal

Run [`mock.clj`](mock.clj) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
clojure mock.clj "Are you sure?"
printf '%s\n' "First" "Second" | clojure mock.clj

# Let the shell read and write files. Use different paths to keep the input.
clojure mock.clj < input.txt > output.txt
```

For keyboard input, run `clojure mock.clj` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `clojure mock.clj --help` prints usage. The short form is `-h`.
- `clojure mock.clj --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `clojure mock.clj -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
