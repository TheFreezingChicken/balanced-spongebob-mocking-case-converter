#!/usr/bin/env node
// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

import { createInterface } from "node:readline";
import { mockCase } from "./mock-case.mjs";

// A leading switch selects the input source. Later words are plain text.
const args = process.argv.slice(2);
const first = args[0];
if (first === "-h" || first === "--help") {
    console.log("Usage: mock.mjs [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]");
} else if (!args.length || ["-", "-i", "--stdin"].includes(first)) {
    // Split CRLF and LF without adding prompts to piped output.
    const lines = createInterface({ input: process.stdin, crlfDelay: Infinity, terminal: false });
    lines.on("line", (line) => console.log(mockCase(line)));
} else {
    console.log(mockCase((first === "--" ? args.slice(1) : args).join(" ")));
}
