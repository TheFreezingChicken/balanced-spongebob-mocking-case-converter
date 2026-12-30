# Balanced Mock Case for Dart

Import [`mock_case.dart`](mock_case.dart) from a neighboring Dart file. This library uses only
the Dart SDK and iterates over Unicode runes.

```dart
import 'mock_case.dart';

void main() {
  print(mockCase('Are you sure?'));
}
```

The launcher uses dart:io and decodes UTF-8 before splitting the stream into lines. Only the
library is suitable for a browser target.

## Terminal

Run [`mock.dart`](mock.dart) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
dart mock.dart "Are you sure?"
printf '%s\n' "First" "Second" | dart mock.dart

# Let the shell read and write files. Use different paths to keep the input.
dart mock.dart < input.txt > output.txt
```

For keyboard input, run `dart mock.dart` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `dart mock.dart --help` prints usage. The short form is `-h`.
- `dart mock.dart --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `dart mock.dart -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
