#!/bin/elixir

Code.require_file(Path.expand("../utils/utils.exs", __DIR__))

# {exp, text} = AoC.load_test("test1_1.txt")
# {exp, text} = AoC.load_test("test1_2.txt")
# {exp, text} = AoC.load_test("test1_3.txt")
# {exp, text} = AoC.load_test("test1_4.txt")
# {exp, text} = AoC.load_test("test1_5.txt")
# {exp, text} = AoC.load_test("test1_6.txt")
# {exp, text} = AoC.load_test("test1_7.txt")
# {exp, text} = AoC.load_test("test1_8.txt")
# {exp, text} = AoC.load_test("test1_9.txt")
# {exp, text} = AoC.load_test("test1_10.txt")
{:ok, text} = File.read("input.txt")

map = text |> String.split("\n") |> Enum.map(&String.graphemes/1)

h = Enum.count(map)
w = Enum.count(hd(map))

for {row, y} <- map |> Enum.with_index() do
  for {c, x} <- row |> Enum.with_index() do
    if x < w - 1 and y < h - 1 and c == "#" do
      for d <- 1..(min(w - x, h - y) - 1), reduce: 0 do
        acc ->
          acc +
            if AoC.get_2d(map, x + d, y) == "#" and AoC.get_2d(map, x, y + d) == "#" and
                 AoC.get_2d(map, x + d, y + d) == "#", do: 1, else: 0
      end
    else
      0
    end
  end
end
|> Enum.map(&Enum.sum/1)
|> Enum.sum()
|> IO.puts()
