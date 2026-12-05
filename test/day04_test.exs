defmodule CodeAdvent2026.Day04Test do
  use ExUnit.Case
  import CodeAdvent2026.Input
  alias CodeAdvent2026.Day04

  test "part 1 test 1" do
    assert Day04.findMinimalSplitLen("o??v???y",1) == 5
  end

  test "part 1 test 2" do
    assert Day04.findMinimalSplitLen("??bg?v??",1) == 4
  end

  @tag :input
  test "part 1" do
    assert Day04.part1(read("day04")) |> IO.inspect(label: "day 04 part 1") == 8027
  end

  @tag :input
  test "part 2" do
    assert Day04.part2(read("day04")) |> IO.inspect(label: "day 04 part 2") == 1696
  end
end
