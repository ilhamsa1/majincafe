defmodule MajincafeWeb.Api.Cafe.CafeController do
  use MajincafeWeb, :controller
  # alias MajincafeWeb.Cafes
  alias Majincafe.Users
  action_fallback MajincafeWeb.FallbackController

  def login(conn, %{"email" => email, "password" => password}) do
    case Users.authenticate_user(email, password) do
      {:ok, user} ->
        path = conn.request_path
        # IO.inspect('token', label: "tokesn")
        access_token = Majincafe.Signer.generate_token(path, user)
        # IO.inspect(token, label: "token")
        refresh_token = Majincafe.Signer.generate_refresh_token(user)
        conn
        |> put_status(:ok)
        |> json(%{
          message: "Login successful",
          access_token: access_token,
          refresh_token: refresh_token,
          user: %{id: user.id, email: user.email}
        })

        {:error, :invalid_password} ->
        conn
        |> put_status(:unauthorized)
        |> json(%{error: "Invalid email or password"})

        {:error, _reason} ->
        conn
        |> put_status(:unauthorized)
        |> json(%{error: "Invalid credentials"})
    end
  end
end
