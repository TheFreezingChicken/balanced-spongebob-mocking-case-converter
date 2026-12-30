# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Return text with balanced random capitalization.
module.exports = (text) ->
    # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    up = false
    p = 0.5
    output = ""

    # Read one character at a time and compare its two case forms.
    for c in text
        lo = c.toLowerCase()
        hi = c.toUpperCase()
        # Keep punctuation and spaces without consuming a random draw.
        if lo is hi
            output += c
            continue

        # A repeat halves the odds again. A switch starts a new streak at 25%.
        if Math.random() < p
            p *= 0.5
        else
            up = not up
            p = 0.25

        # Append the chosen form while preserving the original order.
        output += (if up then hi else lo)

    output
