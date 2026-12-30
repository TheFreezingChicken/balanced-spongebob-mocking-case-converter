#!/usr/bin/env ruby
# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

require_relative "./mock_case"

# Use STDIN directly so arguments are never interpreted as filenames.
$stdout.sync = true
case ARGV.first
when "-h", "--help"
  puts "Usage: mock.rb [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]"
when nil, "-", "-i", "--stdin"
  STDIN.each_line { |line| puts MockCase.convert(line.chomp) }
else
  # Treat everything after -- as literal text.
  ARGV.shift if ARGV.first == "--"
  puts MockCase.convert(ARGV.join(" "))
end
