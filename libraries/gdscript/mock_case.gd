# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

class_name MockCase
extends RefCounted

## Return text with balanced random capitalization.
static func convert(text: String) -> String:
    # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    var up := false
    var p := 0.5
    var result := ""

    # Read one character at a time and compare its two case forms.
    for c in text:
        var lo = c.to_lower()
        var hi = c.to_upper()
        # Keep punctuation and spaces without consuming a random draw.
        if lo == hi:
            result += c
            continue

        # A repeat halves the odds again. A switch starts a new streak at 25%.
        if randf() < p:
            p *= 0.5
        else:
            up = not up
            p = 0.25

        # Append the chosen form while preserving the original order.
        result += hi if up else lo

    return result
