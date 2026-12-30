// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

/// Return text with balanced random capitalization.
public func mockCase(_ text: String) -> String {
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    var up = false
    var p = 0.5
    var result = ""

    // Read one character at a time and compare its two case forms.
    for c in text {
        let lo = c.lowercased()
        let hi = c.uppercased()
        // Keep punctuation and spaces without consuming a random draw.
        if lo == hi { result += lo; continue }

        // A repeat halves the odds again. A switch starts a new streak at 25%.
        if Double.random(in: 0..<1) < p {
            p *= 0.5
        } else {
            up = !up
            p = 0.25
        }

        // Append the chosen form while preserving the original order.
        result += up ? hi : lo
    }

    return result
}
