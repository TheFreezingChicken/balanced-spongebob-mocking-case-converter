// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

import java.util.Locale;
import java.util.concurrent.ThreadLocalRandom;

/** Balanced capitalization for Unicode strings. */
public final class MockCase {
    /** Return a randomized copy of text without changing its spacing. */
    public static String convert(String text) {
        // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
        boolean up = false;
        double p = 0.5;
        StringBuilder out = new StringBuilder();

        // Read one character at a time and compare its two case forms.
        for (int i = 0; i < text.length();) {
            int point = text.codePointAt(i);
            i += Character.charCount(point);
            String c = new String(Character.toChars(point));
            String lo = c.toLowerCase(Locale.ROOT);
            String hi = c.toUpperCase(Locale.ROOT);
            // Keep punctuation and spaces without consuming a random draw.
            if (lo.equals(hi)) { out.append(lo); continue; }

            // A repeat halves the odds again. A switch starts a new streak at 25%.
            if (ThreadLocalRandom.current().nextDouble() < p) {
                p *= 0.5;
            } else {
                up = !up;
                p = 0.25;
            }

            // Append the chosen form while preserving the original order.
            out.append(up ? hi : lo);
        }

        return out.toString();
    }
}
