# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

import std/[random, unicode]

proc mockCase*(text: string): string =
    ## Return UTF-8 text with balanced random capitalization.
    # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    var up = false
    var p = 0.5

    # Read one character at a time and compare its two case forms.
    for c in text.runes:
        let lo = c.toLower
        let hi = c.toUpper
        # Keep punctuation and spaces without consuming a random draw.
        if lo == hi:
            result.add($c)
            continue

        # A repeat halves the odds again. A switch starts a new streak at 25%.
        if rand(1.0) < p:
            p *= 0.5
        else:
            up = not up
            p = 0.25

        # Append the chosen form while preserving the original order.
        result.add(if up: $hi else: $lo)
