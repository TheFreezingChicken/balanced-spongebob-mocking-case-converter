#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

"""Convert arguments or stream one line at a time through the Python module."""
import sys

# Import the adjacent converter without leaving a cache in the portable folder.
sys.dont_write_bytecode = True
from mock_case import mock_case

# Only the first argument selects a mode. Everything after -- is literal.
args = sys.argv[1:]
if args[:1] in (["-h"], ["--help"]):
    print("Usage: mock.py [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]")
elif not args or args[0] in ("-", "-i", "--stdin"):
    # Iterating over stdin also handles a final line without a newline.
    for line in sys.stdin:
        print(mock_case(line.rstrip("\n")), flush=True)
else:
    print(mock_case(" ".join(args[1:] if args[0] == "--" else args)))
