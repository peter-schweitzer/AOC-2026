#!/bin/elixir
# {:ok, text} = File.read("test1_1.txt")
# {:ok, text} = File.read("test1_2.txt")
# {:ok, text} = File.read("test1_3.txt")

{:ok, text} = File.read("input.txt")

char_pos_map = %{"r" => 0, "o" => 1, "y" => 2, "g" => 3, "b" => 4, "v" => 5}

for pos <-
      text
      |> String.graphemes()
      |> Enum.map(&Map.get(char_pos_map, &1)),
    reduce: {Map.get(char_pos_map, "r"), 0} do
  {cur_pos, acc} ->
    {pos, acc + pos - cur_pos + if(cur_pos < pos, do: 0, else: 6)}
end
|> elem(1)
|> IO.puts()
