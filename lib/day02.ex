defmodule CodeAdvent2026.Day02 do

  def rotLeftTill(pattern, target, count) do
    if String.at(pattern,0) == target do
      if count == 0 do
        %{pattern: pattern, target: target, count: String.length(pattern)}
      else
        %{pattern: pattern, target: target, count: count}
      end

    else
      {first, rest} = String.split_at(pattern, 1)
      rotLeftTill(rest <> first, target, count + 1)
    end
  end

  def part1(input) do
    input
    |> String.graphemes()
    |> Enum.reduce(%{pattern: "roygbv", count: 0}, fn target, acc ->
      result = rotLeftTill(acc.pattern, target, 0)
      %{pattern: result.pattern, count: acc.count + result.count}
    end)
    |> Map.get(:count)
  end

  def sort_by_order(input) do
    order = "rvbgyo"

    input
    |> String.graphemes()
    |> Enum.sort_by(fn char ->
      case :binary.match(order, char) do
        {index, _length} -> index
        :nomatch -> :infinity
      end
    end)
    |> Enum.join()
  end

  def part2(input) do
    input |> sort_by_order() |> part1()
  end
end
