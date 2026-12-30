# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Return text with balanced random capitalization. Variables after text are local.
function mock_case(text,    up,p,i,c,lo,hi,result) {
    # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    up = 0
    p = 0.5
    result = ""

    # Read one character at a time and compare its two case forms.
    for (i = 1; i <= length(text); i++) {
        c = substr(text, i, 1)
        lo = tolower(c)
        hi = toupper(c)
        # Keep punctuation and spaces without consuming a random draw.
        if (lo == hi) { result = result c; continue }

        # A repeat halves the odds again. A switch starts a new streak at 25%.
        if (rand() < p) {
            p *= 0.5
        } else {
            up = !up
            p = 0.25
        }

        # Append the chosen form while preserving the original order.
        result = result (up ? hi : lo)
    }

    return result
}
