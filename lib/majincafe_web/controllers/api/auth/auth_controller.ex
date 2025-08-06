defmodule MajincafeWeb.Api.Auth.AuthController do
  use MajincafeWeb, :controller
  alias Majincafe.Accounts

  alias Majincafe.Signer
  action_fallback MajincafeWeb.FallbackController

  def refresh(conn, %{"refresh_token" => token}) do
    api_secret = System.get_env("JWT_REFRESH_SECRET_KEY") || "default_refresh"
    signer = Joken.Signer.create("HS256", api_secret)

    with {:ok, claims} <- Signer.verify_and_validate(token, signer),
        user <- Accounts.get_user_by_id(claims["sub"]),
        true <- Signer.valid_refresh_token?(token, user.id) do

      path = conn.request_path

      access_token = Signer.generate_token(path, user)
      json(conn, %{access_token: access_token})
    else
      _ ->
        conn
        |> put_status(:unauthorized)
        |> json(%{error: "Invalid refresh token"})
    end
  end
end
