// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

module MockCase

open System

/// Return text with balanced random capitalization.
let convert (text: string) =
    // Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    let mutable up = false
    let mutable p = 0.5
    let output = Text.StringBuilder()

    // Read one character at a time and compare its two case forms.
    for c in text do
        let lo = Char.ToLowerInvariant c
        let hi = Char.ToUpperInvariant c
        // Keep punctuation and spaces without consuming a random draw.
        if lo <> hi then

        // A repeat halves the odds again. A switch starts a new streak at 25%.
            if Random.Shared.NextDouble() < p then
                p <- p * 0.5
            else
                up <- not up
                p <- 0.25

        // Append the chosen form while preserving the original order.
        output.Append((if up then hi else lo)) |> ignore

    output.ToString()
