defmodule Majincafe.Cafes do
  import Ecto.Query, warn: false
  alias Majincafe.Repo
  alias Majincafe.Cafes.Cafe

  def authenticate_cafe(email, password) do
    case Repo.get_by(Cafe, email: email) do
      nil ->
        {:error, :unauthorized}

      cafe ->
        if Bcrypt.verify_pass(password, cafe.password) do
          {:ok, cafe}
        else
          {:error, :unauthorized}
        end
    end
  end
end
