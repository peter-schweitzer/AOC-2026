#!/bin/elixir

# {:ok, text} = File.read("test.txt")
{:ok, text} = File.read("input.txt")

text
|> String.split("\n")
|> Enum.map(&String.to_integer/1)
|> Enum.frequencies()
|> Map.to_list()
|> Enum.sort_by(&elem(&1, 1), :desc)
|> Enum.slice(0..2)
|> Enum.map(&elem(&1, 0))
|> Enum.product()
|> IO.puts()
