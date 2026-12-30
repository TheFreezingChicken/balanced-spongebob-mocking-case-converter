# Balanced Mock Case for PowerShell

Import [`MockCase.psm1`](MockCase.psm1) into a PowerShell 7 session from this directory. The
module exports one command that accepts a string through `-Text`.

```powershell
Import-Module ./MockCase.psm1
ConvertTo-MockCase -Text "Are you sure?"
```

## PowerShell terminal

Run [mock.ps1](mock.ps1) from PowerShell. A native pipeline passes one object at a time.
The launcher converts each object to a string. Use Get-Content for line-by-line file input.

```powershell
./mock.ps1 "Are you sure?"
"First", "Second" | ./mock.ps1
Get-Content -LiteralPath ./input.txt | ./mock.ps1 | Set-Content -LiteralPath ./output.txt
./mock.ps1 '--' '--help'
```

For keyboard input, run `./mock.ps1` alone. Press Enter after each line and send EOF to finish.
Use `-i`, `--stdin` or `-` for explicit standard input and `-h` or `--help` for usage.
Quote the literal marker as shown above to pass it through PowerShell.
From a different shell, start the script with `pwsh -File mock.ps1`.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
