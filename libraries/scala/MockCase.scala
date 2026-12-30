// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

object MockCase {
    /** Return text with balanced random capitalization. */
    def convert(text: String): String = {
        // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
        var up = false
        var p = 0.5
        val result = new StringBuilder

        // Read one character at a time and compare its two case forms.
        for (c <- text) {
            val lo = c.toLower
            val hi = c.toUpper
            // Keep punctuation and spaces without consuming a random draw.
            if (lo != hi) {

            // A repeat halves the odds again. A switch starts a new streak at 25%.
                if (scala.util.Random.nextDouble() < p) {
                    p *= 0.5
                } else {
                    up = !up
                    p = 0.25
                }
            }

            // Append the chosen form while preserving the original order.
            result.append(if (up) hi else lo)
        }

        result.toString
    }
}
