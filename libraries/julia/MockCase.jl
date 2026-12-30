# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

module MockCase
    """Return text with balanced random capitalization."""
    function convert_text(text::AbstractString)
        # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
        up = false
        p = 0.5
        result = IOBuffer()

        # Read one character at a time and compare its two case forms.
        for c in text
            lo, hi = lowercase(c), uppercase(c)
            # Keep punctuation and spaces without consuming a random draw.
            if lo == hi
                print(result, c)
                continue
            end

            # A repeat halves the odds again. A switch starts a new streak at 25%.
            if rand() < p
                p *= 0.5
            else
                up = !up
                p = 0.25
            end

            # Append the chosen form while preserving the original order.
            print(result, up ? hi : lo)
        end

        return String(take!(result))
    end
end
