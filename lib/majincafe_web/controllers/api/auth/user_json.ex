defmodule MajincafeWeb.Api.Auth.UserJSON do
  alias Majincafe.Accounts.User

  @doc """
  Renders a list of users.
  """
  def index(%{users: users}) do
    %{data: for(user <- users, do: data(user))}
  end

  @doc """
  Renders a single user.
  """
  def show(%{user: user}) do
    %{data: data(user)}
  end

  defp data(%User{} = user) do
    %{
      id: user.id,
      name: user.name,
      email: user.email,
      phone_number: user.phone_number,
      password_hash: user.password_hash,
      role: user.role,
      is_active: user.is_active
    }
  end
end
