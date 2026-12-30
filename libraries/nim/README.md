# Balanced Mock Case for Nim

Place [`mock_case.nim`](mock_case.nim) beside your Nim source file. Initialize the standard
random generator once before the first call.

```nim
import std/random
import mock_case

randomize()
echo mockCase("Are you sure?")
```

The exported procedure accepts a UTF-8 string and processes it rune by rune.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
