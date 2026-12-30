# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Return one character string with balanced random capitalization.
mock_case <- function(text) {
    # Start with equal odds. Repeating the initial lowercase choice halves 50% to 25%.
    up <- FALSE
    p <- 0.5
    result <- strsplit(text, "", fixed = TRUE)[[1]]

    # Read one character at a time and compare its two case forms.
    for (i in seq_along(result)) {
        lo <- tolower(result[i])
        hi <- toupper(result[i])
        # Keep punctuation and spaces without consuming a random draw.
        if (lo == hi) next

        # A repeat halves the odds again. A switch starts a new streak at 25%.
        if (runif(1) < p) {
            p <- p * 0.5
        } else {
            up <- !up
            p <- 0.25
        }

        # Append the chosen form while preserving the original order.
        result[i] <- if (up) hi else lo
    }

    paste0(result, collapse = "")
}
