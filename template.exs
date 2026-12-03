#!/bin/elixir

Code.require_file(Path.expand("../utils/utils.exs", __DIR__))
exp = 0

# {exp, text} = AoC.load_test()
{:ok, text} = File.read("input.txt")

# TODO: impl solution

IO.puts(exp)
