defmodule Majincafe.Users do
  alias Majincafe.Repo
  alias Majincafe.Accounts.User

 def authenticate_user(email, password) do
    user = Repo.get_by(User, email: email)
    cond do
      user && Bcrypt.verify_pass(password, user.password) ->
        {:ok, user}

      user ->
        {:error, :invalid_password}

      true ->
        {:error, :user_not_found}
    end
  end
end
