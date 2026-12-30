#!/usr/bin/env elixir
# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

Code.require_file("./mock_case.ex", __DIR__)

# Use IO.stream to avoid loading the entire pipe into memory.
case System.argv() do
  [flag | _] when flag in ["-h", "--help"] ->
    IO.puts("Usage: mock.exs [-h|--help] [-i|--stdin|-- TEXT|TEXT ...]")

  args when args == [] or hd(args) in ["-", "-i", "--stdin"] ->
    for line <- IO.stream(:stdio, :line) do
      line |> String.trim_trailing("\n") |> MockCase.convert() |> IO.puts()
    end

  args ->
    words = if hd(args) == "--", do: tl(args), else: args
    words |> Enum.join(" ") |> MockCase.convert() |> IO.puts()
end
