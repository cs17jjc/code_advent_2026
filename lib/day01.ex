defmodule CodeAdvent2026.Day01 do

  def parse(input), do: input |> String.split() |> Enum.map(&String.to_integer/1)

  def getNCommon(listOfNumbers,take) do
    List.foldl(listOfNumbers, %{}, fn x, acc -> Map.update(acc, x, 1, fn total -> total + 1 end) end) |> Enum.sort_by(fn {_key, count} -> count end, :desc) |> Enum.take(take) |> MapSet.new(fn {key,_} -> key end)
  end

  def part1(input) do
    parse(input) |> getNCommon(3) |> Enum.reduce(fn x,acc -> x*acc end)
  end

  def part2(input) do
    parse(input) |> getNCommon(-3) |> Enum.reduce(fn x,acc -> x*acc end)
  end
end
