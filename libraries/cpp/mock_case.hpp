// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

#pragma once
#include <random>
#include <string>

/// Randomize ASCII letters and preserve every other byte.
inline std::string mock_case(std::string text) {
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    thread_local std::mt19937 rng{std::random_device{}()};
    std::uniform_real_distribution<double> draw;
    bool up = false;
    double p = 0.5;

    // Read one character at a time and compare its two case forms.
    for (char& c : text) {
        char lo = (c >= 'A' && c <= 'Z') ? c + 32 : c;
        char hi = (lo >= 'a' && lo <= 'z') ? lo - 32 : lo;
        // Keep punctuation and spaces without consuming a random draw.
        if (lo == hi) continue;

        // A repeat halves the odds again. A switch starts a new streak at 25%.
        if (draw(rng) < p) {
            p *= 0.5;
        } else {
            up = !up;
            p = 0.25;
        }

        // Append the chosen form while preserving the original order.
        c = up ? hi : lo;
    }

    return text;
}
