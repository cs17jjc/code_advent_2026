defmodule CodeAdvent2026.Day04 do
  #Find the smallest length sequence then when repeated puts known characters in their correct positions

  def getSplits(input, splitSize) do
    input
    |> String.graphemes()
    |> Enum.chunk_every(splitSize, splitSize, List.duplicate("?", splitSize))
    |> Enum.map(&Enum.join/1)
  end

  def isValidSplit(splits) do
    splits
    |> Enum.map(&String.graphemes/1)
    |> Enum.zip()
    |> Enum.all?(fn column ->
      column
      |> Tuple.to_list()
      |> Enum.reject(&(&1 == "?"))
      |> Enum.uniq()
      |> length() <= 1
    end)
  end

  def findMinimalSplitLen(input, splitSize \\ 1) do
    if getSplits(input, splitSize) |> isValidSplit() do
      splitSize
    else
      findMinimalSplitLen(input,splitSize+1)
    end
  end

  def part1(input) do
    #Split input into X equal length chunks, for each split check chars align between them all?
    #allowed to pad the last split with ? to fit
    #Each col only allowed to have a single unqiue char, excluding ?
    input
    |> String.split(["\r\n", "\n"], trim: true)
    |> Enum.sum_by(&findMinimalSplitLen/1)
  end

  def part2(input) do
    input
    |> String.replace(["\r\n", "\n"], "")
    |> findMinimalSplitLen()
  end
end
