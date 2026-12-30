// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

package mockcase

import (
    "math/rand/v2"
    "strings"
    "unicode"
)

// Convert returns text with balanced random capitalization.
func Convert(text string) string {
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    up := false
    p := 0.5
    var result strings.Builder

    // Read one character at a time and compare its two case forms.
    for _, c := range text {
        lo, hi := unicode.ToLower(c), unicode.ToUpper(c)
        // Keep punctuation and spaces without consuming a random draw.
        if lo == hi { result.WriteRune(c); continue }

        // A repeat halves the odds again. A switch starts a new streak at 25%.
        if rand.Float64() < p {
            p *= 0.5
        } else {
            up = !up
            p = 0.25
        }

        // Append the chosen form while preserving the original order.
        if up {
            result.WriteRune(hi)
        } else {
            result.WriteRune(lo)
        }
    }

    return result.String()
}
