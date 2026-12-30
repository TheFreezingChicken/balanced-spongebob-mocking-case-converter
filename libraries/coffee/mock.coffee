#!/usr/bin/env coffee
# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

readline = require "node:readline"
mockCase = require "./mock-case.coffee"

# Select argument mode or stream one record at a time.
args = process.argv.slice 2
switch args[0]
    when "-h", "--help" then console.log "Usage: mock.coffee [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]"
    when undefined, "-", "-i", "--stdin"
        lines = readline.createInterface input: process.stdin, crlfDelay: Infinity, terminal: false
        lines.on "line", (line) -> console.log mockCase(line)
    else
        # Protect text that starts with an option.
        args.shift() if args[0] is "--"
        console.log mockCase(args.join(" "))
