# Balanced Mock Case for TypeScript

Use the named export from [`mock-case.ts`](mock-case.ts). This example uses a runtime that
supports explicit TypeScript extensions, such as Node.js 22.18+ with type stripping enabled.

```typescript
import { mockCase } from "./mock-case.ts";
const result: string = mockCase("Are you sure?");
console.log(result);
```

For a compiled project, use the import extension required by your compiler and module resolution
settings. The terminal script imports the .ts file directly.

## Terminal

Run [`mock.mts`](mock.mts) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
node mock.mts "Are you sure?"
printf '%s\n' "First" "Second" | node mock.mts

# Let the shell read and write files. Use different paths to keep the input.
node mock.mts < input.txt > output.txt
```

For keyboard input, run `node mock.mts` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `node mock.mts --help` prints usage. The short form is `-h`.
- `node mock.mts --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `node mock.mts -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
