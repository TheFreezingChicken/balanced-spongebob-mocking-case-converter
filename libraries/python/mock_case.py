# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

from random import random


def mock_case(text: str) -> str:
    """Return a copy of text with balanced random capitalization."""
    # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    up = False
    p = 0.5
    result = []

    # Read one character at a time and compare its two case forms.
    for c in text:
        lo, hi = c.lower(), c.upper()
        # Keep punctuation and spaces without consuming a random draw.
        if lo == hi:
            result.append(c)
            continue

        # A repeat halves the odds again. A switch starts a new streak at 25%.
        if random() < p:
            p *= 0.5
        else:
            up = not up
            p = 0.25

        # Append the chosen form while preserving the original order.
        result.append(hi if up else lo)

    return "".join(result)
