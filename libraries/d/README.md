# Balanced Mock Case for D

Place [`mock_case.d`](mock_case.d) beside `app.d` and compile both modules together, for example
with `dmd app.d mock_case.d`.

```d
import mock_case : mockCase;
import std.stdio : writeln;

void main() {
    writeln(mockCase("Are you sure?"));
}
```

The function reads Unicode code points and returns a new D string.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
