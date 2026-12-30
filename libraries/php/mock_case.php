<?php
// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

/** Return UTF-8 text with balanced random capitalization. */
function mock_case(string $text): string {
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    $up = false;
    $p = 0.5;
    $result = '';

    // Read one character at a time and compare its two case forms.
    foreach (mb_str_split($text, 1, 'UTF-8') as $c) {
        $lo = mb_strtolower($c, 'UTF-8');
        $hi = mb_strtoupper($c, 'UTF-8');
        // Keep punctuation and spaces without consuming a random draw.
        if ($lo === $hi) { $result .= $c; continue; }

        // A repeat halves the odds again. A switch starts a new streak at 25%.
        if (mt_rand() / (mt_getrandmax() + 1.0) < $p) {
            $p *= 0.5;
        } else {
            $up = !$up;
            $p = 0.25;
        }

        // Append the chosen form while preserving the original order.
        $result .= ($up ? $hi : $lo);
    }

    return $result;
}
