# Balanced Mock Case for C

Include [`mock_case.h`](mock_case.h) in a C99 or newer source file. The function rewrites a
writable, null-terminated buffer and returns its address. Pass an array instead of a string
literal.

```c
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include "mock_case.h"

int main(void) {
    // Seed once at startup, before converting any strings.
    srand((unsigned)time(NULL));
    char text[] = "Are you sure?";
    puts(mock_case(text));
    return 0;
}
```

Only ASCII letters change. Other bytes, including UTF-8 sequences, pass through unchanged.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
