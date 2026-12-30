# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

require "./mock_case"

# Stream stdin records or convert all supplied words as one string.
case ARGV.first?
when "-h", "--help"
  puts "Usage: mock.cr [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]"
when nil, "-", "-i", "--stdin"
  STDIN.each_line { |line| puts mock_case(line) }
else
  ARGV.shift if ARGV.first? == "--"
  puts mock_case(ARGV.join(" "))
end
