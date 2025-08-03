defmodule Majincafe.Repo do
  use Ecto.Repo,
    otp_app: :majincafe,
    adapter: Ecto.Adapters.Postgres
end
