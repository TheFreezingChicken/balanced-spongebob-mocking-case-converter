# Balanced Mock Case for Scala

Compile [`MockCase.scala`](MockCase.scala) with your Scala project. The singleton object exposes
the converter without requiring an instance.

```scala
object Demo extends App {
  println(MockCase.convert("Are you sure?"))
}
```

The launcher uses a Scala CLI source directive to include the adjacent file. The first `--`
sends the remaining arguments to the script.

## Terminal

Run [`mock.sc`](mock.sc) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
scala-cli run mock.sc -- "Are you sure?"
printf '%s\n' "First" "Second" | scala-cli run mock.sc --

# Let the shell read and write files. Use different paths to keep the input.
scala-cli run mock.sc -- < input.txt > output.txt
```

For keyboard input, run `scala-cli run mock.sc --` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `scala-cli run mock.sc -- --help` prints usage. The short form is `-h`.
- `scala-cli run mock.sc -- --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `scala-cli run mock.sc -- -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
