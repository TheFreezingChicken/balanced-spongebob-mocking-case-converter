# Balanced Mock Case for Zig

Place [`mock_case.zig`](mock_case.zig) next to `main.zig`. This example targets Zig 0.14 and
passes a random generator and a writable byte slice.

```zig
const std = @import("std");
const mock = @import("mock_case.zig");

pub fn main() void {
    var text = "Are you sure?".*;
    mock.convert(&text, std.crypto.random);
    std.debug.print("{s}\n", .{text});
}
```

Run `zig run main.zig`. The function modifies ASCII letters in place and returns void.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
