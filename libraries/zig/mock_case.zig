// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

const std = @import("std");

/// Convert ASCII letters in place using the random generator provided by the caller.
pub fn convert(text: []u8, random: std.Random) void {
    // The first draw chooses between the two cases with equal probability.
    var up = false;
    var p: f64 = 0.5;

    for (text) |*c| {
        // Preserve non-ASCII bytes, including every byte of UTF-8 sequences.
        if (!std.ascii.isAlphabetic(c.*)) continue;

        // A repeat halves the next chance. A switch resets it to one quarter.
        if (random.float(f64) < p) {
            p *= 0.5;
        } else {
            up = !up;
            p = 0.25;
        }
        c.* = if (up) std.ascii.toUpper(c.*) else std.ascii.toLower(c.*);
    }
}
