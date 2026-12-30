#!/usr/bin/env lua
-- SPDX-FileCopyrightText: 2026 The Freezing Chicken
-- SPDX-License-Identifier: AGPL-3.0-only

-- Load only the sibling converter. Older Lua runtimes need an explicit random seed.
local dir = arg[0]:match("^(.*[/\\])") or "./"
local convert = dofile(dir .. "./mock_case.lua")
if _VERSION ~= "Lua 5.4" then math.randomseed(os.time()) end

-- Flush each result so pipelines and interactive sessions behave alike.
io.stdout:setvbuf("line")
local first = arg[1] or "-"
if first == "-h" or first == "--help" then
    print("Usage: mock.lua [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]")
elseif first == "-" or first == "-i" or first == "--stdin" then
    for line in io.lines() do print(convert(line)) end
else
    print(convert(table.concat(arg, " ", first == "--" and 2 or 1)))
end
