// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

import 'dart:math';

/// Return text with balanced random capitalization.
String mockCase(String text) {
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    var up = false;
    var p = 0.5;
    final rng = Random();
    final out = StringBuffer();

    // Read one character at a time and compare its two case forms.
    for (final point in text.runes) {
        final c = String.fromCharCode(point);
        final lo = c.toLowerCase();
        final hi = c.toUpperCase();
        // Keep punctuation and spaces without consuming a random draw.
        if (lo == hi) { out.write(lo); continue; }

        // A repeat halves the odds again. A switch starts a new streak at 25%.
        if (rng.nextDouble() < p) {
            p *= 0.5;
        } else {
            up = !up;
            p = 0.25;
        }

        // Append the chosen form while preserving the original order.
        out.write(up ? hi : lo);
    }

    return out.toString();
}
