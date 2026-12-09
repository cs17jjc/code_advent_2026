defmodule CodeAdvent2026.Day06Test do
  use ExUnit.Case
  import CodeAdvent2026.Input
  alias CodeAdvent2026.Day06

  test "test parse line" do
    assert Day06.parseLine("5-7,6,2") == MapSet.new([{5, 2}, {5, 6}, {5, 7}])
  end

  test "part 1 example" do
    assert Day06.part1(read("day06_example")) == 6
  end

  @tag :skip
  test "part 2 example" do
    assert Day06.part2(read("day06_example")) == nil
  end

  @tag :input
  test "part 1" do
    assert Day06.part1(read("day06")) |> IO.inspect(label: "day 06 part 1") == 1072
  end

  @tag :input
  test "part 2" do
    assert Day06.part2(read("day06")) |> IO.inspect(label: "day 06 part 2") == nil
  end
end
