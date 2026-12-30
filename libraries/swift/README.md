# Balanced Mock Case for Swift

Include [`MockCase.swift`](MockCase.swift) in the same Swift target as your caller. In a
command-line project, place this example in `main.swift`.

```swift
let original = "Are you sure?"
print(mockCase(original))
```

Compile both files with `swiftc MockCase.swift main.swift -o demo`. The converter iterates over
Swift Character values.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
