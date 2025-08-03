defmodule Majincafe.AccountsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Majincafe.Accounts` context.
  """

  @doc """
  Generate a user.
  """
  def user_fixture(attrs \\ %{}) do
    {:ok, user} =
      attrs
      |> Enum.into(%{
        email: "some email",
        is_active: true,
        name: "some name",
        password_hash: "some password_hash",
        phone_number: "some phone_number",
        role: "some role"
      })
      |> Majincafe.Accounts.create_user()

    user
  end
end
