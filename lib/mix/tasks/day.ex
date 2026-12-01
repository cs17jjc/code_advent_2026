defmodule Mix.Tasks.Day do
  use Mix.Task

  @shortdoc "Scaffolds a day and fetches its inputs: mix day 1"
  def run([n]) do
    d = String.pad_leading(n, 2, "0")

    new("lib/day#{d}.ex", """
    defmodule CodeAdvent2026.Day#{d} do
      def part1(input) do
        input
      end

      def part2(input) do
        input
      end
    end
    """)

    new("test/day#{d}_test.exs", """
    defmodule CodeAdvent2026.Day#{d}Test do
      use ExUnit.Case
      import CodeAdvent2026.Input
      alias CodeAdvent2026.Day#{d}

      test "part 1 example" do
        assert Day#{d}.part1(read("day#{d}_example")) == nil
      end

      test "part 2 example" do
        assert Day#{d}.part2(read("day#{d}_example")) == nil
      end

      @tag :input
      test "part 1" do
        assert Day#{d}.part1(read("day#{d}")) |> IO.inspect(label: "day #{d} part 1") == nil
      end

      @tag :input
      test "part 2" do
        assert Day#{d}.part2(read("day#{d}")) |> IO.inspect(label: "day #{d} part 2") == nil
      end
    end
    """)

    new("test/resources/day#{d}_example.txt", "")
    new("test/resources/day#{d}.txt", fn -> get("#{n}/input") end)
  end

  # Never overwrites an existing file.
  defp new(path, content) do
    unless File.exists?(path) do
      content = if is_function(content), do: content.(), else: content
      Mix.Generator.create_file(path, content)
    end
  end

  defp get(path) do
    Application.ensure_all_started([:inets, :ssl])

    session =
      System.get_env("AOC_SESSION") ||
        Mix.raise("Set AOC_SESSION to your adventofcode.com session cookie")

    headers = [{~c"cookie", ~c"session=#{session}"}, {~c"user-agent", ~c"personal mix task"}]

    ssl = [
      verify: :verify_peer,
      cacerts: :public_key.cacerts_get(),
      customize_hostname_check: [match_fun: :public_key.pkix_verify_hostname_match_fun(:https)]
    ]

    url = ~c"https://adventofcode.com/2026/day/#{path}"

    case :httpc.request(:get, {url, headers}, [ssl: ssl], body_format: :binary) do
      {:ok, {{_, 200, _}, _, body}} -> body
      other -> Mix.raise("Fetching #{url} failed: #{inspect(other)}")
    end
  end
end
