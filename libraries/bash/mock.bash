#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Load the conversion function relative to this script, not the current directory.
source "$(dirname -- "$0")/mock_case.bash" || exit 1

# Read raw lines so backslashes, indentation and an unterminated last line survive.
case ${1--} in
    -h|--help) printf '%s\n' 'Usage: mock.bash [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]' ;;
    -|-i|--stdin)
        while IFS= read -r line || [[ -n $line ]]; do
            mock_case "$line"
            printf '\n'
        done
        ;;
    *)
        # Remove the literal marker before joining the remaining arguments.
        if [[ $1 == -- ]]; then shift; fi
        mock_case "$*"
        printf '\n'
        ;;
esac
