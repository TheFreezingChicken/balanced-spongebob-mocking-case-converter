# Balanced Mock Case for Python

Place [`mock_case.py`](mock_case.py) beside your Python 3 script or on the Python import path.
Importing the function has no terminal side effects.

```python
from mock_case import mock_case

print(mock_case("Are you sure?"))
```

The function accepts and returns a string. Passing a multiline string to the function keeps one
streak across line breaks. The launcher starts over on each input line.

## Terminal

Run [`mock.py`](mock.py) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
python3 mock.py "Are you sure?"
printf '%s\n' "First" "Second" | python3 mock.py

# Let the shell read and write files. Use different paths to keep the input.
python3 mock.py < input.txt > output.txt
```

For keyboard input, run `python3 mock.py` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `python3 mock.py --help` prints usage. The short form is `-h`.
- `python3 mock.py --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `python3 mock.py -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
