# SPDX-FileCopyrightText: 2026 The Freezing Chicken
# SPDX-License-Identifier: AGPL-3.0-only

defmodule MockCase do
  @doc "Return text with balanced random capitalization."
  def convert(text) do
    # Carry the previous case and repeat probability between code points.
    {parts, _} = Enum.map_reduce(String.codepoints(text), {false, 0.5}, &step/2)
    IO.iodata_to_binary(parts)
  end

  # Preserve uncased characters. A repeat halves the odds and a switch resets them.
  defp step(c, {up, p} = state) do
    lo = String.downcase(c)
    hi = String.upcase(c)

    cond do
      lo == hi -> {c, state}
      :rand.uniform() <= p -> {if(up, do: hi, else: lo), {up, p / 2}}
      true -> {if(up, do: lo, else: hi), {not up, 0.25}}
    end
  end
end
