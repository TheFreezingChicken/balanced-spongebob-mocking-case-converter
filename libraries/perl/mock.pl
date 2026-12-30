#!/usr/bin/env perl
# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

use strict;
use warnings;
use FindBin;
use lib "$FindBin::Bin";
use MockCase;
use Encode qw(decode);
use open qw(:std :encoding(UTF-8));

# Decode both terminal arguments and stdin as UTF-8. Flush each converted line.
$| = 1;
my $first = $ARGV[0] // '-';
if ($first eq '-h' || $first eq '--help') {
    print "Usage: mock.pl [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]\n";
} elsif ($first eq '-' || $first eq '-i' || $first eq '--stdin') {
    while (my $line = <STDIN>) {
        $line =~ s/\r?\n\z//;
        print MockCase::convert($line), "\n";
    }
} else {
    # Never use the filename-reading diamond operator for user text.
    shift @ARGV if $first eq '--';
    print MockCase::convert(decode('UTF-8', join(' ', @ARGV))), "\n";
}
