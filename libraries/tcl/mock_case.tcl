# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Return a randomized copy of text.
proc mock_case {text} {
    # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    set up 0
    set p 0.5
    set result ""

    # Read one character at a time and compare its two case forms.
    foreach c [split $text ""] {
        set lo [string tolower $c]
        set hi [string toupper $c]
        # Keep punctuation and spaces without consuming a random draw.
        if {$lo eq $hi} { append result $c; continue }

        # A repeat halves the odds again. A switch starts a new streak at 25%.
        if {rand() < $p} {
            set p [expr {$p * 0.5}]
        } else {
            set up [expr {!$up}]
            set p 0.25
        }

        # Append the chosen form while preserving the original order.
        append result [expr {$up ? $hi : $lo}]
    }

    return $result
}
