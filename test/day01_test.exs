defmodule CodeAdvent2026.Day01Test do
  use ExUnit.Case
  import CodeAdvent2026.Input
  alias CodeAdvent2026.Day01

  test "part 1 example" do
    assert Day01.part1(read("day01_example")) == 186276
  end

  test "part 1 example intermediate" do
    assert Day01.getNCommon(Day01.parse(read("day01_example")),3) == MapSet.new([76, 57, 43])
  end

  @tag :input
  test "part 1" do
    assert Day01.part1(read("day01")) |> IO.inspect(label: "day 01 part 1") == 26547168
  end

  @tag :input
  test "part 2" do
    assert Day01.part2(read("day01")) |> IO.inspect(label: "day 01 part 2") == 44242704
  end
end
