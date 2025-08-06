defmodule MajincafeWeb.Plugs.Authenticate do
  import Plug.Conn

  alias Majincafe.Token
  alias Majincafe.Accounts.User
  alias Majincafe.Repo

  def init(opts), do: opts

  def call(conn, _opts) do
    api_secret = System.get_env("JWT_SECRET_KEY") || "default_secret"
    signer = Joken.Signer.create("HS256", api_secret)

    with ["Bearer " <> token] <- get_req_header(conn, "authorization"),
         {:ok, claims} <- Token.verify_and_validate(token, signer),
          user <- Repo.get(User, claims["sub"]),
          user <- Repo.preload(user, :staff) do

      conn
      |> assign(:claims, claims)
      |> assign(:current_user, user)

    else
      _ ->
        conn
        |> send_resp(401, ~s({"error":"Unauthorized"}))
        |> halt()
    end
  end
end
