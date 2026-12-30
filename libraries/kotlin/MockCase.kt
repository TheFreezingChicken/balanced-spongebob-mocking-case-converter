// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

import kotlin.random.Random

/** Return text with balanced random capitalization. */
fun mockCase(text: String): String {
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    var up = false
    var p = 0.5
    val result = StringBuilder()

    // Read one character at a time and compare its two case forms.
    for (point in text.codePoints().toArray()) {
        val c = String(Character.toChars(point))
        val lo = c.lowercase()
        val hi = c.uppercase()
        // Keep punctuation and spaces without consuming a random draw.
        if (lo == hi) { result.append(lo); continue }

        // A repeat halves the odds again. A switch starts a new streak at 25%.
        if (Random.nextDouble() < p) {
            p *= 0.5
        } else {
            up = !up
            p = 0.25
        }

        // Append the chosen form while preserving the original order.
        result.append(if (up) hi else lo)
    }

    return result.toString()
}
