#!/usr/bin/env pwsh
# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

Import-Module "$PSScriptRoot/MockCase.psm1"

# PowerShell pipelines pass objects. External pipes and keyboard input use Console.In.
if ($args[0] -in '-h', '--help') {
    'Usage: mock.ps1 [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]'
} elseif (!$args.Count -or $args[0] -in '-', '-i', '--stdin') {
    if ($MyInvocation.ExpectingInput) {
        $input | ForEach-Object { ConvertTo-MockCase -Text ([string]$_) }
    } else {
        while ($null -ne ($line = [Console]::ReadLine())) {
            ConvertTo-MockCase -Text $line
        }
    }
} else {
    # Keep option-like text when the literal marker was supplied.
    $words = if ($args[0] -eq '--') { $args | Select-Object -Skip 1 } else { $args }
    ConvertTo-MockCase -Text ($words -join ' ')
}
