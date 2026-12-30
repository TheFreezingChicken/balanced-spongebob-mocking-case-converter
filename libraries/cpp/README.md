# Balanced Mock Case for C++

Include [`mock_case.hpp`](mock_case.hpp) from a C++11 or newer translation unit. The function
takes a string by value and returns its converted copy.

```cpp
#include "mock_case.hpp"
#include <iostream>

int main() {
    const std::string original = "Are you sure?";
    std::cout << mock_case(original) << std::endl;
}
```

The header maintains a random generator per thread. Only ASCII letters change.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
