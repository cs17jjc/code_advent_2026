defmodule CodeAdvent2026.Day05 do

  defmodule Permutations do
    def of(_, 0), do: [[]]
    def of(list, n) when n > 0 do
      for head <- list,
          tail <- of(list, n - 1),
          do: [head | tail]
    end
  end

  defmodule Calculator do
      @doc """
      Applies a calculator instruction (either a raw string like "[*11]" or a tuple like {:mul, 11})
      to the current integer `value`. If the result has more than 4 digits (> 9999), returns `value` unchanged.
      """
      def apply_op(value, raw_instruction) when is_integer(value) and is_binary(raw_instruction) do
        apply_op(value, parse(raw_instruction))
      end

      def apply_op(value, instruction) when is_integer(value) do
        result = do_op(value, instruction)

        if abs(result) > 9999 do
          value
        else
          result
        end
      end

      # Individual operation implementations
      defp do_op(value, {:append, a}) when is_integer(a) do
        if value == 0, do: a, else: String.to_integer("#{value}#{a}")
      end

      defp do_op(value, {:mul, a}) when is_integer(a) do
        value * a
      end

      defp do_op(value, {:div, a}) when is_integer(a) and a != 0 do
        div(value, a)
      end

      defp do_op(value, {:replace, a, b}) do
        value
        |> Integer.to_string()
        |> String.replace(to_string(a), to_string(b))
        |> String.to_integer()
      end

      defp do_op(value, :oct) do
        value
        |> Integer.to_string(8)
        |> String.to_integer()
      end

      defp do_op(value, :bksp) do
        div(value, 10)
      end

      @doc """
      Parses a raw button string (e.g., "[1->8]", "[oct]") into an instruction tuple or atom.
      """
      def parse("[oct]"), do: :oct
      def parse("[bksp]"), do: :bksp

      def parse(str) when is_binary(str) do
        inner =
          str
          |> String.trim_leading("[")
          |> String.trim_trailing("]")

        cond do
          String.starts_with?(inner, "*") ->
            {:mul, inner |> String.trim_leading("*") |> String.to_integer()}

          String.starts_with?(inner, "/") ->
            {:div, inner |> String.trim_leading("/") |> String.to_integer()}

          String.contains?(inner, "->") ->
            [a, b] = String.split(inner, "->")
            {:replace, a, b}

          true ->
            {:append, String.to_integer(inner)}
        end
      end
    end

  defp stepUntilComputed(valueButtonSet) do
    case Enum.at(valueButtonSet, 0) do
      [_value, _button | _rest] ->
        stepUntilComputed(valueButtonSet |> Enum.map(fn [val, button | rest] -> [Calculator.apply_op(val,button) | rest] end) |> MapSet.new())
      _done ->
        valueButtonSet
    end
  end

  def doThing(buttonsList) do
    Permutations.of(buttonsList,3)
    |> Enum.map(fn x -> [0 | x] end)
    |> MapSet.new()
    |> stepUntilComputed()
    |> Enum.sum_by(&hd/1)
  end

  def part1(input) do
    input |> String.split(" ") |> doThing()
  end

  def allReachable(buttons_list, start_value \\ 0) do
    # Pre-parse buttons once so we don't re-parse strings thousands of times
    parsed_ops = Enum.map(buttons_list, &Calculator.parse/1)
    initial_set = MapSet.new([start_value])

    expand(initial_set, initial_set, parsed_ops)
  end

  defp expand(seen, frontier, ops) do
    next_frontier =
      for val <- frontier,
          op <- ops,
          next_val = Calculator.apply_op(val, op),
          not MapSet.member?(seen, next_val),
          into: MapSet.new() do
        next_val
      end

    if MapSet.size(next_frontier) == 0 do
      seen
    else
      expand(MapSet.union(seen, next_frontier), next_frontier, ops)
    end
  end

  def part2(input) do
    input |> String.split(" ") |> allReachable() |> Enum.sum()
  end
end
