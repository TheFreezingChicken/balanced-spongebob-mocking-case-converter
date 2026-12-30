#!/usr/bin/env julia
# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

include(joinpath(@__DIR__, "MockCase.jl"))

# Stream each keyboard or pipeline line immediately, or join argument words once.
mode = isempty(ARGS) ? "-" : ARGS[1]
if mode in ("-h", "--help")
    println("Usage: mock.jl [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]")
elseif mode in ("-", "-i", "--stdin")
    for line in eachline(stdin)
        println(MockCase.convert_text(line))
        flush(stdout)
    end
else
    words = mode == "--" ? ARGS[2:end] : ARGS
    println(MockCase.convert_text(join(words, " ")))
end
