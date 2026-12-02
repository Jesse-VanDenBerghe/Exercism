defmodule Prime do
  @doc """
  Generates the nth prime.
  """
  @spec nth(non_neg_integer) :: non_neg_integer
  def nth(count) when count < 1 do
    raise ArgumentError, "There is no zeroth prime"
  end

  def nth(count) do
    prime(count, [], 2)
  end

  def prime(count, primes, iterator) do
    if Enum.any?(primes, fn x -> rem(iterator, x) == 0 end) do
      prime(count, primes, iterator + 1)
    else
      if length(primes) + 1 == count do
        iterator
      else
        prime(count, primes ++ [iterator], iterator + 1)
      end
    end
  end

end
