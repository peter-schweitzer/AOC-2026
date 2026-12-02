#!/bin/elixir
# {:ok, text} = File.read("test2_1.txt")
# {:ok, text} = File.read("test2_2.txt")
# {:ok, text} = File.read("test2_3.txt")
# {:ok, text} = File.read("test2_4.txt")

{:ok, text} = File.read("input.txt")

char_pos_map = %{"r" => 0, "o" => 1, "y" => 2, "g" => 3, "b" => 4, "v" => 5}

instructions =
  text
  |> String.graphemes()
  |> Enum.map(&Map.get(char_pos_map, &1))
  |> Enum.sort(&if(&1 == 0, do: true, else: if(&2 == 0, do: false, else: &2 < &1)))

for pos <- instructions, reduce: {Map.get(char_pos_map, "r"), 0} do
  {cur_pos, acc} ->
    {pos, acc + pos - cur_pos + if(cur_pos < pos, do: 0, else: 6)}
end
|> elem(1)
|> IO.puts()
