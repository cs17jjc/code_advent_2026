defmodule CodeAdvent2026.Input do
  def read(name), do: File.read!("test/resources/#{name}.txt")
end
