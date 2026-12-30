// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

module mock_case;
import std.random : uniform01;
import std.uni : toLower, toUpper;

/// Return text with balanced random capitalization.
string mockCase(string text) {
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    bool up = false;
    double p = 0.5;
    char[] result;

    // Read one character at a time and compare its two case forms.
    foreach (dchar c; text) {
        auto lo = toLower(c);
        auto hi = toUpper(c);
        // Keep punctuation and spaces without consuming a random draw.
        if (lo == hi) { result ~= c; continue; }

        // A repeat halves the odds again. A switch starts a new streak at 25%.
        if (uniform01!double() < p) {
            p *= 0.5;
        } else {
            up = !up;
            p = 0.25;
        }

        // Append the chosen form while preserving the original order.
        result ~= up ? hi : lo;
    }

    return result.idup;
}
