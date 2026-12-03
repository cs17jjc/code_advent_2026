defmodule CodeAdvent2026.Day03 do

  def parseToMap(inputStr) do
    inputStr
    |> String.split(["\r\n", "\n"], trim: true)
    |> Enum.with_index()
    |> Enum.reduce(%{}, fn {line, row}, acc ->
      line
      |> String.graphemes()
      |> Enum.with_index()
      |> Enum.reduce(acc, fn {char, col}, inner_acc ->
        Map.put(inner_acc, {row, col}, char)
      end)
    end)
  end

  def countSquares(map, {r,c} = topLeftVertex, squareCount \\ 0, size \\ 1) do
    #check valid square (if square with top left vertex and size doesnt go out of bounds)
    #if it is then just return with count
    #else check if all corners of square with top left vertex and size are a hashtag
    #if so then incriment count
    #recurse with size += 1

    bottomRightVertex = {r + size, c + size}
    if not Map.has_key?(map, bottomRightVertex) do
      squareCount
    else
      corners = [topLeftVertex, {r, c + size}, {r + size, c}, bottomRightVertex]

      if Enum.all?(corners, fn x -> map[x] == "#" end) do
        countSquares(map, topLeftVertex, squareCount + 1, size + 1)
      else
        countSquares(map, topLeftVertex, squareCount, size + 1)
      end
    end
  end

  def part1(input) do
    gridMap = parseToMap(input)
    Enum.reduce(gridMap, 0, fn
      {coord, "#"}, acc -> acc + countSquares(gridMap, coord)
      _, acc -> acc
    end)
  end

  def part2(input) do
    gridMap = parseToMap(input)
    hashtags =
    gridMap
    |> Enum.filter(fn {_coord, val} -> val == "#" end)
    |> Enum.map(fn {coord, _val} -> coord end)
    |> MapSet.new()

    for {r1, c1} = a <- hashtags,
        {r2, c2} = b <- hashtags,
        a != b,
        dr = r2 - r1,
        dc = c2 - c1,
        c = {r2 - dc, c2 + dr},
        d = {r1 - dc, c1 + dr},
        MapSet.member?(hashtags, c) and MapSet.member?(hashtags, d),
        reduce: 0 do
      acc -> acc + 1
    end
    |> div(4)
  end
end
