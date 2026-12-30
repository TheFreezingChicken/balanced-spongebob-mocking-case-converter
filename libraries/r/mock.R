#!/usr/bin/env Rscript
# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Rscript supplies the script path separately from user arguments.
file_arg <- grep("^--file=", commandArgs(), value = TRUE)[1]
folder <- dirname(normalizePath(sub("^--file=", "", file_arg)))
source(file.path(folder, "mock_case.R"))

# Read the actual stdin connection, leaving the script source untouched.
args <- commandArgs(trailingOnly = TRUE)
mode <- if (length(args)) args[1] else "-"
if (mode %in% c("-h", "--help")) {
    message_text <- "Usage: mock.R [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]"
    cat(message_text, "\n", sep = "")
} else if (mode %in% c("-", "-i", "--stdin")) {
    input <- file("stdin", open = "r")
    repeat {
        line <- readLines(input, n = 1, warn = FALSE)
        if (!length(line)) break
        cat(mock_case(line), "\n", sep = "")
        flush(stdout())
    }
    close(input)
} else {
    if (mode == "--") args <- args[-1]
    cat(mock_case(paste(args, collapse = " ")), "\n", sep = "")
}
