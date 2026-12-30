// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

/// Return text with balanced random capitalization.
pub fn convert(text: &str) -> String {
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    let mut up = false;
    let mut p = 0.5;
    let mut result = String::new();

    // Read one character at a time and compare its two case forms.
    for c in text.chars() {
        let lo = c.to_lowercase().to_string();
        let hi = c.to_uppercase().to_string();
        // Keep punctuation and spaces without consuming a random draw.
        if lo == hi { result.push(c); continue; }

        // A repeat halves the odds again. A switch starts a new streak at 25%.
        if rand::random::<f64>() < p {
            p *= 0.5;
        } else {
            up = !up;
            p = 0.25;
        }

        // Append the chosen form while preserving the original order.
        result.push_str(if up { &hi } else { &lo });
    }

    result
}
