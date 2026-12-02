defmodule LineUp do
  @doc """
  Formats a full ticket sentence for the given name and number, including
  the person's name, the ordinal form of the number, and fixed descriptive text.
  """
  @spec format(name :: String.t(), number :: pos_integer()) :: String.t()
  def format(name, number) do
    "#{name}, you are the #{format_number(number)} customer we serve today. Thank you!"
  end

  defp format_number(number) when rem(number, 100) in [11, 12, 13], do: "#{number}th"
  defp format_number(number) when rem(number, 10) == 1, do: "#{number}st"
  defp format_number(number) when rem(number, 10) == 2, do: "#{number}nd"
  defp format_number(number) when rem(number, 10) == 3, do: "#{number}rd"
  defp format_number(number), do: "#{number}th"
  
end
