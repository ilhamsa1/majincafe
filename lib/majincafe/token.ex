# https://hexdocs.pm/joken/introduction.html
defmodule Majincafe.Token do
  @moduledoc false
  use Joken.Config

  @impl true
  def token_config do
    default_claims(skip: [:aud, :iss])
  end
end
