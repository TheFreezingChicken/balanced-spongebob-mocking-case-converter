# Balanced Mock Case for Go

Copy the entire [`mockcase/`](mockcase/) directory containing
[`mockcase/mockcase.go`](mockcase/mockcase.go) to your Go module root. The package uses Go 1.22
or newer. Replace `example.com/app` with the module path in your `go.mod`.

```go
package main

import (
    "fmt"
    "example.com/app/mockcase"
)

func main() {
    fmt.Println(mockcase.Convert("Are you sure?"))
}
```

Run `go run .` from the directory containing your main package. The converter walks Unicode runes.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
