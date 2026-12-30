# Balanced Mock Case for JavaScript

Import the named export from [`mock-case.mjs`](mock-case.mjs) in an ES module. The Node.js
launcher uses this same file.

```javascript
import { mockCase } from "./mock-case.mjs";
console.log(mockCase("Are you sure?"));
```

## CommonJS

In a CommonJS project, load [mock-case.cjs](mock-case.cjs) instead.

```js
const { mockCase } = require("./mock-case.cjs");
console.log(mockCase("Are you sure?"));
```

## Browser

Load [mock-case.js](mock-case.js) before the calling script to make the function available
globally.

```html
<script src="./mock-case.js"></script>
<script>
  console.log(mockCase("Are you sure?"));
</script>
```

For terminal use, keep the launcher and the ES module together. The browser and CommonJS files
are optional.

## Terminal

Run [`mock.mjs`](mock.mjs) from this folder. These examples use a Unix shell.

```sh
# Convert one sentence, then two separate lines from a pipe.
node mock.mjs "Are you sure?"
printf '%s\n' "First" "Second" | node mock.mjs

# Let the shell read and write files. Use different paths to keep the input.
node mock.mjs < input.txt > output.txt
```

For keyboard input, run `node mock.mjs` by itself. Press Enter to convert each line
and Ctrl+D on an empty line to finish. Each input line starts a new streak.

- `node mock.mjs --help` prints usage. The short form is `-h`.
- `node mock.mjs --stdin` reads standard input explicitly. The aliases are `-` and `-i`.
- `node mock.mjs -- "--help"` converts the literal text `--help`.

Quote a sentence to preserve spacing. Separate words are joined with one space.
A positional filename is treated as text. Use the shell redirection shown above for file contents.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
