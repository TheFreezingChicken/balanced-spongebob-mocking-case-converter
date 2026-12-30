#!/usr/bin/env fish
# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Resolve the converter relative to this file.
source (status dirname)/mock_case.fish; or exit 1

# Use stdin when the caller supplied no arguments.
if not set -q argv[1]
    set argv -
end
switch "$argv[1]"
    case -h --help
        echo 'Usage: mock.fish [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]'
    case - -i --stdin
        # Each line starts its own case streak.
        while read -l line
            mock_case "$line"
            printf '\n'
        end
    case '*'
        if test "$argv[1]" = --
            set -e argv[1]
        end
        mock_case "$argv"
        printf '\n'
end
