defmodule CodeAdvent2026.Day02Test do
  use ExUnit.Case
  import CodeAdvent2026.Input
  alias CodeAdvent2026.Day02

  test "part 1 example" do
    assert Day02.part1(read("day02_example")) == 16
  end

  test "part 2 example" do
    assert Day02.part2("rybryb") == 32
  end

  test "part 2 example long" do
    assert Day02.part2("roygbvroygbvroygbv") == 103
  end

  @tag :input
  test "part 1" do
    assert Day02.part1(read("day02")) |> IO.inspect(label: "day 02 part 1") == 3577
  end

  @tag :input
  test "part 2" do
    assert Day02.part2(read("day02")) |> IO.inspect(label: "day 02 part 2") == 5947
  end
end
