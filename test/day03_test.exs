defmodule CodeAdvent2026.Day03Test do
  use ExUnit.Case
  import CodeAdvent2026.Input
  alias CodeAdvent2026.Day03

  test "part 1 example" do
    assert Day03.part1(read("day03_example")) == 2
  end

  test "part 2 example" do
    assert Day03.part2(read("day03_example")) == nil
  end

  @tag :input
  test "part 1" do
    assert Day03.part1(read("day03")) |> IO.inspect(label: "day 03 part 1") == 374
  end

  @tag :input
  test "part 2" do
    assert Day03.part2(read("day03")) |> IO.inspect(label: "day 03 part 2") == 1920
  end
end
