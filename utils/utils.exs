defmodule AoC do
  @spec load_test(Path.t()) :: {pos_integer(), String.t()}
  def load_test(path \\ "test.txt") do
    {:ok, test} = File.read(path)
    [exp, text] = test |> String.split("\n", parts: 2)
    {String.to_integer(exp), text}
  end

  @spec get_2d([[any()]], non_neg_integer(), non_neg_integer()) :: any()
  def get_2d(map, x, y), do: map |> Enum.at(y) |> Enum.at(x)
end
