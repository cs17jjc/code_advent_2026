defmodule CodeAdvent2026.Day06 do

  def parseLine(line) do
    [first | rest] = Regex.scan(~r/\d+/, line) |> Enum.map(fn [num] -> String.to_integer(num) end)
    MapSet.new(Enum.map(rest, &{first, &1}))
  end

  def parseMap(input) do
    input
    |> String.split(["\r\n", "\n"], trim: true)
    |> List.foldl(MapSet.new(),fn x, acc -> MapSet.union(acc, parseLine(x)) end)
  end

  def stripOuterUntil(inputMap) do
    degreeCount = Enum.reduce(inputMap, %{}, fn {u,v},acc -> acc |> Map.update(u, 1, &(&1 + 1)) |> Map.update(v, 1, &(&1 + 1)) end)
    innerNodes = degreeCount |> Enum.filter(fn {_node, count} -> count >= 4 end) |> MapSet.new(fn {node, _count} -> node end)

    if MapSet.size(innerNodes) <= 1 do
      innerNodes |> MapSet.to_list() |> List.first!()
    else
      onlyInnerEdges = MapSet.filter(inputMap, fn {u, v} -> MapSet.member?(innerNodes, u) and MapSet.member?(innerNodes, v) end)
      stripOuterUntil(onlyInnerEdges)
    end

  end

  def part1(input) do
    input |> parseMap() |> stripOuterUntil()
  end

  def adjacencyMap(edges) do
    Enum.reduce(edges, %{}, fn {u, v}, acc -> acc |> Map.update(u, MapSet.new([v]), &MapSet.put(&1, v)) |> Map.update(v, MapSet.new([u]), &MapSet.put(&1, u)) end)
  end

  def part2(input) do
    edges = parseMap(input)
    adj = adjacencyMap(edges)
    seeds = %{1 => {47, 30}, 2 => {29, 59}, 3 => {56, 35}}

    # 1. BFS distances from the 3 seeds
    seed_dists = Map.new(seeds, fn {id, _} -> {id, bfs_distances(adj, id)} end)

    # 2. Find the 4 corners (degree == 2) and get their trilateration candidates
    corners =
      adj
      |> Enum.filter(fn {_node, nbrs} -> MapSet.size(nbrs) == 2 end)
      |> Enum.map(fn {node, _} -> node end)

    corner_cands = Map.new(corners, fn c -> {c, MapSet.new(trilaterate(c, seed_dists, seeds))} end)

    # 3. Find the unique rectangle {min_x, max_x, min_y, max_y} formed by one candidate from each corner
    all_points = corner_cands |> Map.values() |> Enum.reduce(&MapSet.union/2)
    xs = all_points |> Enum.map(&elem(&1, 0)) |> Enum.uniq()
    ys = all_points |> Enum.map(&elem(&1, 1)) |> Enum.uniq()

    total_nodes = map_size(adj)

    [{min_x, max_x, min_y, max_y}] =
      for x1 <- xs,
          x2 <- xs,
          x1 < x2,
          y1 <- ys,
          y2 <- ys,
          y1 < y2,
          (x2 - x1 + 1) * (y2 - y1 + 1) == total_nodes,
          Enum.all?(seeds, fn {_id, {sx, sy}} -> sx in x1..x2 and sy in y1..y2 end),
          rect = MapSet.new([{x1, y1}, {x2, y1}, {x1, y2}, {x2, y2}]),
          Enum.all?(corner_cands, fn {_c, cands} -> not MapSet.disjoint?(cands, rect) end),
          MapSet.subset?(rect, all_points) do
        {x1, x2, y1, y2}
      end

    # Assign each corner its exact {x, y}
    exact_corners =
      Map.new(corner_cands, fn {c, cands} ->
        [pt] = Enum.filter(cands, fn {x, y} -> x in [min_x, max_x] and y in [min_y, max_y] end)
        {c, pt}
      end)

    # 4. Identify top-left {min_x, min_y} and top-right {max_x, min_y} corner nodes
    {tl_node, _} = Enum.find(exact_corners, fn {_c, pt} -> pt == {min_x, min_y} end)
    {tr_node, _} = Enum.find(exact_corners, fn {_c, pt} -> pt == {max_x, min_y} end)

    d_tl = bfs_distances(adj, tl_node)
    d_tr = bfs_distances(adj, tr_node)
    width = max_x - min_x

    # 5. Exact closed-form coordinate for node 2026
    x = min_x + div(d_tl[2026] - d_tr[2026] + width, 2)
    y = min_y + div(d_tl[2026] + d_tr[2026] - width, 2)

    {x, y}
  end

  defp trilaterate(target, dists, seeds) do
    d1 = dists[1][target]
    d2 = dists[2][target]
    d3 = dists[3][target]

    {x1, y1} = seeds[1]
    {x2, y2} = seeds[2]
    {x3, y3} = seeds[3]

    for dx <- -d1..d1,
        dy_abs = d1 - abs(dx),
        dy <- Enum.uniq([-dy_abs, dy_abs]),
        x = x1 + dx,
        y = y1 + dy,
        abs(x - x2) + abs(y - y2) == d2,
        abs(x - x3) + abs(y - y3) == d3 do
      {x, y}
    end
  end


defp bfs_distances(adj, start) do
  queue = :queue.from_list([{start, 0}])
  do_bfs(queue, adj, %{start => 0})
end

defp do_bfs(queue, adj, visited) do
  case :queue.out(queue) do
    {{:value, {curr, dist}}, rest} ->
      neighbors = Map.get(adj, curr, [])

      {next_q, next_vis} =
        Enum.reduce(neighbors, {rest, visited}, fn nxt, {q, vis} ->
          if Map.has_key?(vis, nxt) do
            {q, vis}
          else
            {:queue.in({nxt, dist + 1}, q), Map.put(vis, nxt, dist + 1)}
          end
        end)

      do_bfs(next_q, adj, next_vis)

    {:empty, _} ->
      visited
  end
end

end
