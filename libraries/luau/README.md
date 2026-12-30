# Balanced Mock Case for Luau

In Roblox Studio, create a ModuleScript named `MockCase` using [`MockCase.luau`](MockCase.luau).
Put the calling script beside that ModuleScript in the Explorer hierarchy.

```lua
local mockCase = require(script.Parent.MockCase)
print(mockCase("Are you sure?"))
```

The module returns a function directly. It changes ASCII letters and leaves other bytes untouched.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
