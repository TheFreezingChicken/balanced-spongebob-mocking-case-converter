// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

using System;
using System.Text;

public static class MockCase
{
    /// <summary>Return text with balanced random capitalization.</summary>
    public static string Convert(string text)
    {
        // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
        bool up = false;
        double p = 0.5;
        var result = new StringBuilder();

        // Read one character at a time and compare its two case forms.
        foreach (var c in text.EnumerateRunes()) {
            var lo = Rune.ToLowerInvariant(c);
            var hi = Rune.ToUpperInvariant(c);
            // Keep punctuation and spaces without consuming a random draw.
            if (lo == hi) { result.Append(lo); continue; }

            // A repeat halves the odds again. A switch starts a new streak at 25%.
            if (Random.Shared.NextDouble() < p) {
                p *= 0.5;
            } else {
                up = !up;
                p = 0.25;
            }

            // Append the chosen form while preserving the original order.
            result.Append(up ? hi : lo);
        }

        return result.ToString();
    }
}
