# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Print a single converted argument without adding a newline.
function mock_case --argument-names text
    # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    set -l up 0
    set -l p 16384
    set -l result ""

    # Read one character at a time and compare its two case forms.
    for i in (seq (string length -- "$text"))
        set -l c (string sub -s $i -l 1 -- "$text" | string collect)
        set -l lo (string lower -- "$c" | string collect)
        set -l hi (string upper -- "$c" | string collect)
        # Keep punctuation and spaces without consuming a random draw.
        if test "$lo" = "$hi"
            set result "$result$c"
            continue
        end

        # A repeat halves the odds again. A switch starts a new streak at 25%.
        if test (random) -lt $p
            set p (math "floor($p / 2)")
        else
            set up (math "1 - $up")
            set p 8192
        end

        # Append the chosen form while preserving the original order.
        if test $up = 1
            set result "$result$hi"
        else
            set result "$result$lo"
        end
    end

    printf '%s' "$result"
end
