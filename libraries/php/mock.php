#!/usr/bin/env php
<?php
// SPDX-FileCopyrightText: 2026 The Freezing Chicken
// SPDX-License-Identifier: AGPL-3.0-only

require_once __DIR__ . '/mock_case.php';

// Only the first argument selects the input source.
$first = $argv[1] ?? '-';
if (in_array($first, ['-h', '--help'], true)) {
    echo "Usage: mock.php [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]\n";
} elseif (in_array($first, ['-', '-i', '--stdin'], true)) {
    // Test strictly so a line containing only zero is still converted.
    while (($line = fgets(STDIN)) !== false) {
        echo mock_case(rtrim($line, "\r\n")), "\n";
    }
} else {
    echo mock_case(implode(' ', array_slice($argv, $first === '--' ? 2 : 1))), "\n";
}
