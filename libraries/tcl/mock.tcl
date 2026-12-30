#!/usr/bin/env tclsh
# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

# Resolve the library relative to this script.
source [file join [file dirname [info script]] mock_case.tcl]
fconfigure stdout -buffering line

# Distinguish an empty argument from an empty argument list.
set first [lindex $argv 0]
if {$first in {-h --help}} {
    puts {Usage: mock.tcl [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]}
} elseif {!$argc || $first in {- -i --stdin}} {
    while {[gets stdin line] >= 0} {
        puts [mock_case $line]
    }
} else {
    if {$first eq "--"} {set argv [lrange $argv 1 end]}
    puts [mock_case [join $argv " "]]
}
