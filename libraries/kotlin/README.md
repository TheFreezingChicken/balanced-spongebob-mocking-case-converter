# Balanced Mock Case for Kotlin

Add [`MockCase.kt`](MockCase.kt) to a Kotlin/JVM 1.5+ source set. Call the top-level function
from another file in the same package.

```kotlin
fun main() {
    println(mockCase("Are you sure?"))
}
```

The implementation uses the JVM string code point API. If you move it into a named package,
import the function from that package.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
