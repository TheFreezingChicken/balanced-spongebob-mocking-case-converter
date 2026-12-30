// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

#ifndef MOCK_CASE_H
#define MOCK_CASE_H
#include <stdlib.h>

/// Change ASCII letters in a writable, null-terminated buffer and return it.
static inline char *mock_case(char *text) {
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    int up = 0;
    double p = 0.5;

    // Read one character at a time and compare its two case forms.
    for (char *c = text; *c; ++c) {
        char lo = (*c >= 'A' && *c <= 'Z') ? *c + 32 : *c;
        char hi = (lo >= 'a' && lo <= 'z') ? lo - 32 : lo;
        // Keep punctuation and spaces without consuming a random draw.
        if (lo == hi) continue;

        // A repeat halves the odds again. A switch starts a new streak at 25%.
        if (rand() / (RAND_MAX + 1.0) < p) {
            p *= 0.5;
        } else {
            up = !up;
            p = 0.25;
        }

        // Append the chosen form while preserving the original order.
        *c = up ? hi : lo;
    }

    return text;
}
#endif
