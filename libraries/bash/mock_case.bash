# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Write the converted first argument without adding a newline.
mock_case() {
    # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    local text=$1 result="" c lo hi
    local -i i up=0 threshold=16384

    # Read one character at a time and compare its two case forms.
    for ((i=0; i<${#text}; i++)); do
        c=${text:i:1}
        lo=${c,,}
        hi=${c^^}
        # Keep punctuation and spaces without consuming a random draw.
        if [[ $lo == "$hi" ]]; then result+=$c; continue; fi

        # A repeat halves the odds again. A switch starts a new streak at 25%.
        if (( RANDOM < threshold )); then
            threshold=$((threshold / 2))
        else
            up=$((1 - up))
            threshold=8192
        fi

        # Append the chosen form while preserving the original order.
        if (( up )); then result+=$hi; else result+=$lo; fi
    done

    printf '%s' "$result"
}
