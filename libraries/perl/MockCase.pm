# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

package MockCase;
use strict;
use warnings;
use feature "unicode_strings";

# Return a randomized copy of a decoded Perl string.
sub convert {
    # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    my ($text) = @_;
    my ($up, $p, $result) = (0, 0.5, "");

    # Read one character at a time and compare its two case forms.
    for my $c (split //, $text) {
        my ($lo, $hi) = (lc $c, uc $c);
        # Keep punctuation and spaces without consuming a random draw.
        if ($lo eq $hi) { $result .= $c; next; }

        # A repeat halves the odds again. A switch starts a new streak at 25%.
        if (rand() < $p) {
            $p *= 0.5;
        } else {
            $up = !$up;
            $p = 0.25;
        }

        # Append the chosen form while preserving the original order.
        $result .= ($up ? $hi : $lo);
    }

    return $result;
}

1;
