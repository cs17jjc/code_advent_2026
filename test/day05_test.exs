defmodule CodeAdvent2026.Day05Test do
  use ExUnit.Case
  import CodeAdvent2026.Input
  alias CodeAdvent2026.Day05

  test "part 1 example" do
    assert Day05.doThing(["[9]","[*9]","[/2]","[1->9]","[oct]","[bksp]"]) == 4268
  end

  @tag :input
  test "part 1" do
    assert Day05.part1(read("day05")) |> IO.inspect(label: "day 05 part 1") == 22118
  end

  @tag :input
  test "part 2" do
    assert Day05.part2(read("day05")) |> IO.inspect(label: "day 05 part 2") == 43595896
  end
end
