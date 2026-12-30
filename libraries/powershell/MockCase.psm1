# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Return text with balanced random capitalization.
function ConvertTo-MockCase {
    param([string]$Text)
    # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
     $up = $false
    $p = 0.5
    $rng = [Random]::new()
    $result = [Text.StringBuilder]::new()

    # Read one character at a time and compare its two case forms.
    foreach ($c in $Text.ToCharArray()) {
        $lo = [char]::ToLowerInvariant($c)
        $hi = [char]::ToUpperInvariant($c)
        # Keep punctuation and spaces without consuming a random draw.
        if ($lo -ceq $hi) { [void]$result.Append($c); continue }

        # A repeat halves the odds again. A switch starts a new streak at 25%.
        if ($rng.NextDouble() -lt $p) {
            $p *= 0.5
        } else {
            $up = -not $up
            $p = 0.25
        }

        # Append the chosen form while preserving the original order.
        if ($up) { [void]$result.Append($hi) } else { [void]$result.Append($lo) }
    }

    return $result.ToString()
}

Export-ModuleMember -Function ConvertTo-MockCase
