// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

class MockCase {
    /** Return text with balanced random capitalization. */
    public static function convert(text:String):String {
        // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
        var up = false;
        var p = 0.5;
        var result = new StringBuf();

        // Read one character at a time and compare its two case forms.
        for (i in 0...text.length) {
            var c = text.charAt(i);
            var lo = c.toLowerCase();
            var hi = c.toUpperCase();
            // Keep punctuation and spaces without consuming a random draw.
            if (lo == hi) { result.add(lo); continue; }

            // A repeat halves the odds again. A switch starts a new streak at 25%.
            if (Math.random() < p) {
                p *= 0.5;
            } else {
                up = !up;
                p = 0.25;
            }

            // Append the chosen form while preserving the original order.
            result.add(up ? hi : lo);
        }

        return result.toString();
    }
}
